-- =============================================================================
-- Testes do procedimento, da função e dos gatilhos (06_programacao.sql)
-- Correr DEPOIS de 01, 02, 03, 05, 06 e 07, numa base de dados acabada de repor.
-- Correr UMA instrução de cada vez: cursor na linha e Cmd+Enter.
-- Nos testes marcados com "ERRO ESPERADO", o erro vermelho é o resultado certo.
-- =============================================================================
USE vetminho;

-- TESTE A: transação com ROLLBACK (999 unidades de um lote com 50)
-- ERRO ESPERADO: 'Stock insuficiente no lote indicado.'
CALL sp_fechar_consulta(6, 'Teste', 6, 6, 999, '1 comprimido', 'dose única', 1);
-- Nada ficou gravado. Esperado: NULL / vazio / 50
SELECT diagnostico FROM Consulta WHERE id_consulta = 6;
SELECT * FROM Prescricao WHERE id_consulta = 6 AND id_medicamento = 6;
SELECT quantidade_disponivel FROM Lote WHERE id_lote = 6;

-- TESTE A2: fecho com um lote fora da validade (muda-se a validade só para o teste)
-- ERRO ESPERADO: 'O lote indicado está fora da validade.'
UPDATE Lote SET data_validade = '2026-12-31' WHERE id_lote = 6;
CALL sp_fechar_consulta(6, 'Teste', 6, 6, 1, '1 comprimido', 'dose única', 1);
UPDATE Lote SET data_validade = '2028-01-31' WHERE id_lote = 6;

-- TESTE B: transação com sucesso
CALL sp_fechar_consulta(6, 'Estase gastrointestinal', 6, 6, 1, '1 comprimido', 'dose única', 1);
-- Esperado: fatura 7 'emitida' / 2 linhas (urgência e Milbemax) / stock 49
SELECT * FROM Fatura WHERE id_consulta = 6;
SELECT * FROM Linha_Fatura WHERE id_fatura = 7;
SELECT quantidade_disponivel FROM Lote WHERE id_lote = 6;

-- TESTE C: consulta já fechada
-- ERRO ESPERADO: 'Esta consulta já foi fechada e faturada.'
CALL sp_fechar_consulta(6, 'Estase gastrointestinal', 6, 6, 1, '1 comprimido', 'dose única', 1);

-- TESTE D: função. Esperado: 90.75, 128.08, 233.70, 90.75, 24.60, 234.65, 84.14
SELECT id_fatura, fn_total_fatura(id_fatura) AS total FROM Fatura;

-- TESTE E: pagamento que completa a fatura 5. Esperado: estado 'paga'
INSERT INTO Pagamento VALUES (6, CURDATE(), 24.60, 'MB Way', 5);
SELECT estado FROM Fatura WHERE id_fatura = 5;

-- TESTE F: pagamento superior ao valor em dívida
-- ERRO ESPERADO: 'O pagamento excede o valor em dívida da fatura.'
INSERT INTO Pagamento VALUES (7, CURDATE(), 100.00, 'numerário', 4);

-- TESTE G: jaula ocupada (a jaula 2 tem o Floco)
-- ERRO ESPERADO: 'A jaula indicada já está ocupada.'
INSERT INTO Internamento VALUES (5, NOW(), NULL, 'Teste', 4, 2, 3, NULL);

-- TESTE H: stock numa cirurgia. Esperado: 17 (era 18)
INSERT INTO Cirurgia_Lote VALUES (5, 5, 1);
SELECT quantidade_disponivel FROM Lote WHERE id_lote = 5;

-- TESTE H2: cirurgia com um lote fora da validade (muda-se a validade só para o teste)
-- ERRO ESPERADO: 'O lote indicado está fora da validade.'
UPDATE Lote SET data_validade = '2026-12-31' WHERE id_lote = 4;
INSERT INTO Cirurgia_Lote VALUES (5, 4, 1);
UPDATE Lote SET data_validade = '2028-03-31' WHERE id_lote = 4;

-- TESTE I: vacinação. A próxima dose não é indicada: é o gatilho que a calcula
-- Esperado: 2028-01-02 / stock 39 (era 40)
INSERT INTO Vacinacao (id_vacinacao, data, id_animal, id_lote, id_funcionario)
VALUES (7, '2027-01-02', 1, 1, 3);
SELECT data_proxima_dose FROM Vacinacao WHERE id_vacinacao = 7;
SELECT quantidade_disponivel FROM Lote WHERE id_lote = 1;

-- TESTE J: vacinação com o lote fora da validade
-- ERRO ESPERADO: 'O lote indicado está fora da validade.'
INSERT INTO Vacinacao (id_vacinacao, data, id_animal, id_lote, id_funcionario)
VALUES (8, '2029-01-02', 1, 1, 3);

-- TESTE K: vacinação com um lote que não é de uma vacina (Synulox)
-- ERRO ESPERADO: 'O lote indicado não é de uma vacina.'
INSERT INTO Vacinacao (id_vacinacao, data, id_animal, id_lote, id_funcionario)
VALUES (8, '2027-01-02', 1, 4, 3);

-- TESTE L: cirurgia com um enfermeiro como responsável (4 = Carlos)
-- ERRO ESPERADO: 'O responsável da cirurgia tem de ser veterinário.'
INSERT INTO Cirurgia VALUES (6, '2027-02-01 09:00:00', 30, 'dentária', 'Teste', 'local', 'marcada', NULL, 1, 4);

-- TESTE M: rececionista a participar numa cirurgia (5 = Beatriz)
-- ERRO ESPERADO: 'Só veterinários e enfermeiros participam em cirurgias.'
INSERT INTO Cirurgia_Participante VALUES (5, 5, 'assistente');

-- TESTE N: marcação para um animal falecido (5 = Tobias)
-- ERRO ESPERADO: 'Só se podem criar marcações para animais ativos.'
INSERT INTO Marcacao VALUES (8, '2027-02-01 10:00:00', 30, 'Teste', 'marcada', 5, 3);

-- TESTE O: a mesma marcação para um animal ativo (1 = Bobi). Esperado: 1 linha
INSERT INTO Marcacao VALUES (8, '2027-02-01 10:00:00', 30, 'Teste', 'marcada', 1, 3);
SELECT * FROM Marcacao WHERE id_marcacao = 8;
