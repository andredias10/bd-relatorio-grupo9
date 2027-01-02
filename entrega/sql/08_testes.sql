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
