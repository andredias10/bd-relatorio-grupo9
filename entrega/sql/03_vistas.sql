USE vetminho;

-- -----------------------------------------------------------------------------
-- V1 (RM2): Histórico clínico de todos os animais, num só formato
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_historico_clinico AS
SELECT c.id_animal, c.data_hora AS data, 'Consulta' AS evento,
       CONCAT(c.tipo, ': ', COALESCE(c.diagnostico, 'sem diagnóstico')) AS descricao,
       f.nome AS responsavel
FROM Consulta c
JOIN Funcionario f ON c.id_funcionario = f.id_funcionario
UNION ALL
SELECT ci.id_animal, ci.data_hora, 'Cirurgia',
       CONCAT(ci.tipo, ' (', ci.estado, ')'), f.nome
FROM Cirurgia ci
JOIN Funcionario f ON ci.id_funcionario_resp = f.id_funcionario
UNION ALL
SELECT v.id_animal, v.data, 'Vacinação', m.nome_comercial, f.nome
FROM Vacinacao v
JOIN Lote l        ON v.id_lote = l.id_lote
JOIN Medicamento m ON l.id_medicamento = m.id_medicamento
JOIN Funcionario f ON v.id_funcionario = f.id_funcionario
UNION ALL
SELECT i.id_animal, i.data_hora_entrada, 'Internamento', i.motivo, f.nome
FROM Internamento i
JOIN Funcionario f ON i.id_funcionario = f.id_funcionario;

-- -----------------------------------------------------------------------------
-- V2 (RM5): Animais atualmente internados
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_internamentos_ativos AS
SELECT a.id_animal, a.nome AS animal, t.nome AS tutor,
       j.id_jaula, j.tipo AS tipo_jaula,
       i.data_hora_entrada, DATEDIFF(NOW(), i.data_hora_entrada) AS dias_internado,
       f.nome AS veterinario, i.motivo
FROM Internamento i
JOIN Animal a      ON i.id_animal = a.id_animal
JOIN Tutor t       ON a.id_tutor = t.id_tutor
JOIN Jaula j       ON i.id_jaula = j.id_jaula
JOIN Funcionario f ON i.id_funcionario = f.id_funcionario
WHERE i.data_hora_alta IS NULL;

-- -----------------------------------------------------------------------------
-- V3 (RM7): Stock total de cada medicamento (só lotes dentro da validade)
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_stock_medicamento AS
SELECT m.id_medicamento, m.nome_comercial, m.tipo, m.stock_minimo,
       COALESCE(SUM(CASE WHEN l.data_validade >= CURDATE()
                         THEN l.quantidade_disponivel END), 0) AS stock_total
FROM Medicamento m
LEFT JOIN Lote l ON l.id_medicamento = m.id_medicamento
GROUP BY m.id_medicamento, m.nome_comercial, m.tipo, m.stock_minimo;

-- -----------------------------------------------------------------------------
-- V4 (RM10, RM15): Total, pago e em dívida de cada fatura
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_fatura_resumo AS
SELECT f.id_fatura, f.data, f.estado, f.id_tutor, t.nome AS tutor, t.email,
       (SELECT GROUP_CONCAT(tt.telefone SEPARATOR ', ')
          FROM Tutor_Telefone tt WHERE tt.id_tutor = t.id_tutor) AS telefones,
       tot.total,
       COALESCE(pg.pago, 0) AS pago,
       tot.total - COALESCE(pg.pago, 0) AS em_divida
FROM Fatura f
JOIN Tutor t ON f.id_tutor = t.id_tutor
JOIN (SELECT id_fatura,
             ROUND(SUM(quantidade * preco_unitario * (1 + taxa_iva / 100)), 2) AS total
      FROM Linha_Fatura GROUP BY id_fatura) tot ON tot.id_fatura = f.id_fatura
LEFT JOIN (SELECT id_fatura, SUM(valor) AS pago
           FROM Pagamento GROUP BY id_fatura) pg ON pg.id_fatura = f.id_fatura;
