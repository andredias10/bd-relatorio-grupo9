USE vetminho;

DROP FUNCTION  IF EXISTS fn_total_fatura;
DROP PROCEDURE IF EXISTS sp_fechar_consulta;
DROP TRIGGER   IF EXISTS trg_pagamento_valida;
DROP TRIGGER   IF EXISTS trg_pagamento_estado;
DROP TRIGGER   IF EXISTS trg_internamento_jaula;
DROP TRIGGER   IF EXISTS trg_cirurgia_lote_stock;
DROP TRIGGER   IF EXISTS trg_vacinacao_lote;
DROP TRIGGER   IF EXISTS trg_cirurgia_responsavel;
DROP TRIGGER   IF EXISTS trg_cirurgia_participante;
DROP TRIGGER   IF EXISTS trg_marcacao_animal;

DELIMITER $$

-- =============================================================================
-- FUNÇÃO fn_total_fatura (RD23, RD24)
-- Valor total de uma fatura, com IVA, calculado a partir das suas linhas.
-- O total é um atributo derivado: não é guardado, calcula-se quando é preciso.
-- =============================================================================
CREATE FUNCTION fn_total_fatura (p_id_fatura INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
  RETURN (SELECT COALESCE(ROUND(SUM(quantidade * preco_unitario * (1 + taxa_iva / 100)), 2), 0)
          FROM Linha_Fatura
          WHERE id_fatura = p_id_fatura);
END$$

-- =============================================================================
-- PROCEDIMENTO sp_fechar_consulta (RM18): COM TRANSAÇÃO
-- Fecha uma consulta numa única operação: regista o diagnóstico e, se houver,
-- a prescrição; desconta do lote as unidades vendidas; e emite a fatura com a
-- linha do serviço e a do medicamento. Se algum passo falhar, é feito ROLLBACK
-- e nada fica registado.
-- =============================================================================
CREATE PROCEDURE sp_fechar_consulta (
  IN p_id_consulta    INT,
  IN p_diagnostico    TEXT,
  IN p_id_medicamento INT,          -- NULL se não houver prescrição
  IN p_id_lote        INT,          -- NULL se o tutor compra o medicamento fora
  IN p_quantidade     INT,          -- unidades vendidas pela clínica
  IN p_dose           VARCHAR(50),
  IN p_frequencia     VARCHAR(50),
  IN p_duracao        INT
)
BEGIN
  DECLARE v_id_tutor   INT;
  DECLARE v_tipo       VARCHAR(20);
  DECLARE v_id_servico INT;
  DECLARE v_id_fatura  INT;
  DECLARE v_stock      INT;
  DECLARE v_validade   DATE;

  -- Qualquer erro desfaz a transação e é devolvido a quem chamou
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  -- Dados da consulta (e bloqueio da linha até ao fim da transação)
  SELECT a.id_tutor, c.tipo INTO v_id_tutor, v_tipo
  FROM Consulta c
  JOIN Animal a ON c.id_animal = a.id_animal
  WHERE c.id_consulta = p_id_consulta
  FOR UPDATE;

  IF v_id_tutor IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A consulta indicada não existe.';
  END IF;

  IF EXISTS (SELECT 1 FROM Fatura WHERE id_consulta = p_id_consulta AND estado <> 'anulada') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Esta consulta já foi fechada e faturada.';
  END IF;

  -- 1. Diagnóstico
  UPDATE Consulta SET diagnostico = p_diagnostico WHERE id_consulta = p_id_consulta;

  -- 2. Prescrição e, se o medicamento for vendido pela clínica, desconto do stock
  IF p_id_medicamento IS NOT NULL THEN
    INSERT INTO Prescricao (id_consulta, id_medicamento, dose, frequencia, duracao, quantidade, id_lote)
    VALUES (p_id_consulta, p_id_medicamento, p_dose, p_frequencia, p_duracao,
            IF(p_id_lote IS NULL, NULL, p_quantidade), p_id_lote);

    IF p_id_lote IS NOT NULL THEN
      SELECT quantidade_disponivel, data_validade INTO v_stock, v_validade
      FROM Lote
      WHERE id_lote = p_id_lote AND id_medicamento = p_id_medicamento
      FOR UPDATE;

      IF v_stock IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O lote indicado não é deste medicamento.';
      END IF;
      IF v_validade < CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O lote indicado está fora da validade.';
      END IF;
      IF v_stock < p_quantidade THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuficiente no lote indicado.';
      END IF;

      UPDATE Lote
      SET quantidade_disponivel = quantidade_disponivel - p_quantidade
      WHERE id_lote = p_id_lote;
    END IF;
  END IF;

  -- 3. Fatura: número sequencial (RD23), linha do serviço e linha do medicamento
  SELECT id_servico INTO v_id_servico
  FROM Servico
  WHERE designacao = CONCAT('Consulta de ', v_tipo);

  SELECT COALESCE(MAX(id_fatura), 0) + 1 INTO v_id_fatura FROM Fatura FOR UPDATE;

  INSERT INTO Fatura (id_fatura, data, estado, id_tutor, id_consulta)
  VALUES (v_id_fatura, CURDATE(), 'emitida', v_id_tutor, p_id_consulta);

  INSERT INTO Linha_Fatura (id_fatura, num_linha, quantidade, preco_unitario, taxa_iva, id_servico, id_medicamento)
  SELECT v_id_fatura, 1, 1, preco, taxa_iva, id_servico, NULL
  FROM Servico
  WHERE id_servico = v_id_servico;

  IF p_id_medicamento IS NOT NULL AND p_id_lote IS NOT NULL THEN
    INSERT INTO Linha_Fatura (id_fatura, num_linha, quantidade, preco_unitario, taxa_iva, id_servico, id_medicamento)
    SELECT v_id_fatura, 2, p_quantidade, preco_venda, taxa_iva, NULL, id_medicamento
    FROM Medicamento
    WHERE id_medicamento = p_id_medicamento;
  END IF;

  COMMIT;
END$$

-- =============================================================================
-- GATILHO trg_pagamento_valida (RD35)
-- Antes de registar um pagamento: não deixa pagar faturas anuladas nem pagar
-- mais do que o valor em dívida.
-- =============================================================================
CREATE TRIGGER trg_pagamento_valida
BEFORE INSERT ON Pagamento
FOR EACH ROW
BEGIN
  DECLARE v_estado VARCHAR(20);
  DECLARE v_pago   DECIMAL(10,2);

  SELECT estado INTO v_estado FROM Fatura WHERE id_fatura = NEW.id_fatura;
  IF v_estado = 'anulada' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Não é possível pagar uma fatura anulada.';
  END IF;

  SELECT COALESCE(SUM(valor), 0) INTO v_pago FROM Pagamento WHERE id_fatura = NEW.id_fatura;
  IF v_pago + NEW.valor > fn_total_fatura(NEW.id_fatura) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O pagamento excede o valor em dívida da fatura.';
  END IF;
END$$

-- =============================================================================
-- GATILHO trg_pagamento_estado (RD35)
-- Depois de registar um pagamento: atualiza o estado da fatura para
-- 'paga' ou 'parcialmente paga'.
-- =============================================================================
CREATE TRIGGER trg_pagamento_estado
AFTER INSERT ON Pagamento
FOR EACH ROW
BEGIN
  DECLARE v_pago DECIMAL(10,2);

  SELECT SUM(valor) INTO v_pago FROM Pagamento WHERE id_fatura = NEW.id_fatura;

  UPDATE Fatura
  SET estado = IF(v_pago >= fn_total_fatura(NEW.id_fatura), 'paga', 'parcialmente paga')
  WHERE id_fatura = NEW.id_fatura;
END$$

-- =============================================================================
-- GATILHO trg_internamento_jaula (RD34)
-- Uma jaula só pode ter um internamento ativo (sem data de alta) de cada vez.
-- =============================================================================
CREATE TRIGGER trg_internamento_jaula
BEFORE INSERT ON Internamento
FOR EACH ROW
BEGIN
  IF EXISTS (SELECT 1 FROM Internamento
             WHERE id_jaula = NEW.id_jaula AND data_hora_alta IS NULL) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A jaula indicada já está ocupada.';
  END IF;
END$$

-- =============================================================================
-- GATILHO trg_cirurgia_lote_stock (RD31, RD32)
-- Quando se regista o gasto de um lote numa cirurgia, desconta essas unidades
-- do lote; se o lote estiver fora da validade na data da cirurgia ou não tiver
-- unidades suficientes, o registo é recusado.
-- =============================================================================
CREATE TRIGGER trg_cirurgia_lote_stock
BEFORE INSERT ON Cirurgia_Lote
FOR EACH ROW
BEGIN
  DECLARE v_stock    INT;
  DECLARE v_validade DATE;
  DECLARE v_data     DATE;

  SELECT quantidade_disponivel, data_validade INTO v_stock, v_validade
  FROM Lote WHERE id_lote = NEW.id_lote;
  SELECT DATE(data_hora) INTO v_data FROM Cirurgia WHERE id_cirurgia = NEW.id_cirurgia;

  IF v_validade < v_data THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O lote indicado está fora da validade.';
  END IF;
  IF v_stock < NEW.quantidade THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuficiente no lote para esta cirurgia.';
  END IF;

  UPDATE Lote
  SET quantidade_disponivel = quantidade_disponivel - NEW.quantidade
  WHERE id_lote = NEW.id_lote;
END$$

-- =============================================================================
-- GATILHO trg_vacinacao_lote (RD31, RD32, RD33)
-- Ao registar uma vacinação: recusa lotes que não sejam de vacinas, fora da
-- validade ou sem stock; calcula a data da próxima dose a partir do intervalo
-- de reforço da vacina; e desconta uma unidade do lote.
-- =============================================================================
CREATE TRIGGER trg_vacinacao_lote
BEFORE INSERT ON Vacinacao
FOR EACH ROW
BEGIN
  DECLARE v_stock     INT;
  DECLARE v_validade  DATE;
  DECLARE v_intervalo INT;

  SELECT l.quantidade_disponivel, l.data_validade, m.intervalo_reforco
  INTO v_stock, v_validade, v_intervalo
  FROM Lote l
  JOIN Medicamento m ON l.id_medicamento = m.id_medicamento
  WHERE l.id_lote = NEW.id_lote;

  IF v_intervalo IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O lote indicado não é de uma vacina.';
  END IF;
  IF v_validade < NEW.data THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O lote indicado está fora da validade.';
  END IF;
  IF v_stock < 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuficiente no lote desta vacina.';
  END IF;

  SET NEW.data_proxima_dose = NEW.data + INTERVAL v_intervalo DAY;

  UPDATE Lote SET quantidade_disponivel = quantidade_disponivel - 1
  WHERE id_lote = NEW.id_lote;
END$$

-- =============================================================================
-- GATILHOS trg_cirurgia_responsavel e trg_cirurgia_participante (RD37)
-- O responsável de uma cirurgia tem de ser veterinário; só veterinários e
-- enfermeiros podem participar.
-- =============================================================================
CREATE TRIGGER trg_cirurgia_responsavel
BEFORE INSERT ON Cirurgia
FOR EACH ROW
BEGIN
  IF (SELECT funcao FROM Funcionario
      WHERE id_funcionario = NEW.id_funcionario_resp) <> 'veterinário' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O responsável da cirurgia tem de ser veterinário.';
  END IF;
END$$

CREATE TRIGGER trg_cirurgia_participante
BEFORE INSERT ON Cirurgia_Participante
FOR EACH ROW
BEGIN
  IF (SELECT funcao FROM Funcionario
      WHERE id_funcionario = NEW.id_funcionario) NOT IN ('veterinário', 'enfermeiro') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Só veterinários e enfermeiros participam em cirurgias.';
  END IF;
END$$

-- =============================================================================
-- GATILHO trg_marcacao_animal (RD9)
-- Só se podem criar marcações para animais ativos.
-- =============================================================================
CREATE TRIGGER trg_marcacao_animal
BEFORE INSERT ON Marcacao
FOR EACH ROW
BEGIN
  IF (SELECT estado FROM Animal WHERE id_animal = NEW.id_animal) <> 'ativo' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Só se podem criar marcações para animais ativos.';
  END IF;
END$$

DELIMITER ;
