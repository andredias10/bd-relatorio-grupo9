USE vetminho;

-- RM5: Animais atualmente internados, com jaula, data de entrada e veterinário responsável
SELECT a.nome AS animal, i.id_jaula, i.data_hora_entrada, f.nome AS veterinario
FROM Internamento i
JOIN Animal a      ON i.id_animal = a.id_animal
JOIN Funcionario f ON i.id_funcionario = f.id_funcionario
WHERE i.data_hora_alta IS NULL;
-- Esperado: Floco, jaula 2, Miguel Antunes

-- RM6: Jaulas livres de um determinado tipo
SET @tipo = 'pequena' COLLATE utf8mb4_unicode_ci;
SELECT j.id_jaula
FROM Jaula j
WHERE j.tipo = @tipo
  AND j.id_jaula NOT IN (SELECT id_jaula FROM Internamento WHERE data_hora_alta IS NULL);
-- Esperado: jaula 1 (a jaula 2 está ocupada pelo Floco)

-- RM8: Lotes que expiram nos próximos 30 dias, com a quantidade
SET @d = CURDATE();
SELECT l.id_lote, l.num_lote, m.nome_comercial, l.data_validade, l.quantidade_disponivel
FROM Lote l
JOIN Medicamento m ON l.id_medicamento = m.id_medicamento
WHERE l.data_validade BETWEEN @d AND @d + INTERVAL 30 DAY;
-- Hoje: vazio (nenhum lote expira até 30/01/2027).
-- Para testar, troca a primeira linha por: SET @d = '2027-06-15'; aparece o Metacam (lote 5)

-- RM12: Número de consultas por veterinário num dado mês
-- O mês é dado pelo seu primeiro dia. A condição usa um intervalo, e não
-- MONTH()/YEAR(), para poder usar o índice idx_consulta_data (05_indices.sql).
SET @inicio_mes = '2026-12-01';
SELECT f.id_funcionario, f.nome, COUNT(c.id_consulta) AS num_consultas
FROM Consulta c
JOIN Funcionario f ON c.id_funcionario = f.id_funcionario
WHERE c.data_hora >= @inicio_mes AND c.data_hora < @inicio_mes + INTERVAL 1 MONTH
GROUP BY f.id_funcionario, f.nome;
-- Esperado (dezembro 2026): Miguel 1, Joana 1

-- RM17: Veterinários e enfermeiros de serviço num dado momento
SET @t = '2026-12-01 14:00:00';
SELECT f.id_funcionario, f.nome, f.funcao
FROM Turno t
JOIN Funcionario f ON t.id_funcionario = f.id_funcionario
WHERE @t BETWEEN t.data_hora_inicio AND t.data_hora_fim
  AND f.funcao IN ('veterinário', 'enfermeiro');
-- Esperado: Miguel, Carlos (enfermeiro), Joana