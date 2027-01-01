USE vetminho;

-- Os índices das chaves primárias, das chaves estrangeiras e das colunas UNIQUE
-- já são criados pelo 01_criacao.sql. Aqui ficam só os índices para as colunas
-- usadas nas condições (WHERE) das interrogações e das vistas.

-- RM5, RM6 e vw_internamentos_ativos: internamentos com data_hora_alta IS NULL
CREATE INDEX idx_internamento_alta ON Internamento (data_hora_alta);

-- RM8: lotes por intervalo de data de validade
CREATE INDEX idx_lote_validade ON Lote (data_validade);

-- RM12: consultas num intervalo de datas
CREATE INDEX idx_consulta_data ON Consulta (data_hora);

-- RM17: turnos que contêm um dado momento
CREATE INDEX idx_turno_periodo ON Turno (data_hora_inicio, data_hora_fim);

-- RM4: vacinas com a próxima dose em atraso ou nos próximos 30 dias
CREATE INDEX idx_vacinacao_proxima ON Vacinacao (data_proxima_dose);
