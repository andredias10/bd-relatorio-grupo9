
USE vetminho;

-- ===================== RONDA 1 =====================
INSERT INTO Especie (id_especie, designacao) VALUES
  (1, 'Cão'), (2, 'Gato'), (3, 'Coelho'), (4, 'Ave'), (5, 'Roedor'), (6, 'Réptil');

INSERT INTO Codigo_Postal (codigo_postal, localidade) VALUES
  ('4700-001', 'Braga'),
  ('4710-057', 'Braga'),
  ('4715-213', 'Nogueira'),
  ('4800-151', 'Guimarães'),
  ('4730-200', 'Vila Verde'),
  ('4750-110', 'Barcelos');

INSERT INTO Funcionario (id_funcionario, nome, nif, telefone, email, data_admissao, estado, funcao, cedula, especialidade) VALUES
  (1, 'Helena Faria', '201234567', '912345678', 'helena@vetminho.pt', '2015-03-02', 'ativo',   'diretora clínica',       NULL,    NULL),
  (2, 'Miguel Antunes',  '202345678', '913456789', 'miguel@vetminho.pt', '2017-09-15', 'ativo',   'veterinário',            '4521',  'Cirurgia'),
  (3, 'Joana Pires',     '203456789', '914567890', 'joana@vetminho.pt',  '2019-01-07', 'ativo',   'veterinário',            '5102',  'Medicina interna'),
  (4, 'Carlos Mendes',   '204567890', '915678901', 'carlos@vetminho.pt', '2020-06-01', 'ativo',   'enfermeiro',             NULL,    NULL),
  (5, 'Beatriz Gomes',   '205678901', '916789012', 'beatriz@vetminho.pt','2021-02-10', 'ativo',   'rececionista',           NULL,    NULL),
  (6, 'Luís Fernandes',  '206789012', '917890123', 'luis@vetminho.pt',   '2018-11-20', 'inativo', 'responsável de stock',   NULL,    NULL);

INSERT INTO Fornecedor (id_fornecedor, nome, nif, telefone, email) VALUES
  (1, 'VetFarma Lda',        '501234567', '253100200', 'encomendas@vetfarma.pt'),
  (2, 'Zoovet Distribuição', '502345678', '253200300', 'geral@zoovet.pt'),
  (3, 'Animedica SA',        '503456789', '226300400', 'vendas@animedica.pt'),
  (4, 'BioPet Portugal',     '504567890', '217400500', 'info@biopet.pt'),
  (5, 'Farmavet Norte',      '505678901', '253500600', 'norte@farmavet.pt'),
  (6, 'MedAnimal Lda',       '506789012', '229600700', 'pedidos@medanimal.pt');

INSERT INTO Medicamento (id_medicamento, nome_comercial, substancia_ativa, forma, tipo, preco_venda, taxa_iva, stock_minimo, intervalo_reforco) VALUES
  (1, 'Nobivac DHPPi',  'Vírus vivos atenuados', 'injetável',  'vacina',      25.00,  6.00, 10, 365),
  (2, 'Nobivac Rabies', 'Vírus inativado',       'injetável',  'vacina',      20.00,  6.00, 10, 365),
  (3, 'Purevax RCP',    'Vírus vivos atenuados', 'injetável',  'vacina',      28.00,  6.00,  8, 365),
  (4, 'Synulox 250mg',  'Amoxicilina',           'comprimido', 'medicamento', 12.50,  6.00, 20, NULL),
  (5, 'Metacam',        'Meloxicam',             'suspensão',  'medicamento', 18.90,  6.00, 15, NULL),
  (6, 'Milbemax',       'Milbemicina',           'comprimido', 'medicamento',  9.75,  6.00, 25, NULL);

INSERT INTO Jaula (id_jaula, tipo) VALUES
  (1, 'pequena'), (2, 'pequena'), (3, 'média'), (4, 'média'), (5, 'grande'), (6, 'isolamento');

INSERT INTO Servico (id_servico, designacao, preco, taxa_iva) VALUES
  (1, 'Consulta de rotina',        35.00, 23.00),
  (2, 'Consulta de urgência',      60.00, 23.00),
  (3, 'Consulta de controlo',      20.00, 23.00),
  (4, 'Esterilização',            150.00, 23.00),
  (5, 'Internamento (por dia)',    40.00, 23.00),
  (6, 'Análises sanguíneas',       45.00, 23.00);
-- ===================== RONDA 2 =====================
-- id_especie: 1 = Cão, 2 = Gato, 3 = Coelho...
INSERT INTO Raca (id_raca, designacao, id_especie) VALUES
  (1, 'Labrador Retriever', 1),
  (2, 'Pastor Alemão',      1),
  (3, 'Sem raça definida',  1),
  (4, 'Europeu Comum',      2),
  (5, 'Siamês',             2),
  (6, 'Anão Holandês',      3);

-- codigo_postal tem de existir em Codigo_Postal
INSERT INTO Tutor (id_tutor, nome, nif, rua, codigo_postal, email) VALUES
  (1, 'Ana Ferreira',  '234567891', 'Rua do Souto, 12',        '4700-001', 'ana.ferreira@mail.pt'),
  (2, 'Rui Costa',     '245678912', 'Av. da Liberdade, 300',   '4710-057', NULL),
  (3, 'Sofia Martins', '256789123', 'Rua de Nogueira, 5',      '4715-213', 'sofia.m@mail.pt'),
  (4, 'Pedro Lopes',   '267891234', 'Largo do Toural, 8',      '4800-151', 'plopes@mail.pt'),
  (5, 'Inês Rocha',    '278912345', 'Rua do Comércio, 40',     '4730-200', NULL),
  (6, 'Tiago Sousa',   '289123456', 'Rua Dr. Manuel Pais, 17', '4750-110', 'tiago.sousa@mail.pt');

-- id_medicamento e id_fornecedor têm de existir
INSERT INTO Lote (id_lote, num_lote, data_validade, data_rececao, quantidade_disponivel, id_medicamento, id_fornecedor) VALUES
  (1, 'NB-2026-001', '2027-12-31', '2026-09-10', 40, 1, 1),
  (2, 'NR-2026-014', '2027-10-31', '2026-09-10', 30, 2, 1),
  (3, 'PV-2026-007', '2027-08-31', '2026-10-02', 25, 3, 2),
  (4, 'SY-2026-112', '2028-03-31', '2026-10-15', 60, 4, 3),
  (5, 'MT-2026-045', '2027-06-30', '2026-11-03', 18, 5, 4),
  (6, 'MB-2026-089', '2028-01-31', '2026-11-20', 50, 6, 5);

-- id_funcionario tem de existir
INSERT INTO Turno (id_turno, data_hora_inicio, data_hora_fim, id_funcionario) VALUES
  (1, '2026-12-01 09:00:00', '2026-12-01 17:00:00', 2),
  (2, '2026-12-01 09:00:00', '2026-12-01 17:00:00', 4),
  (3, '2026-12-01 13:00:00', '2026-12-01 21:00:00', 3),
  (4, '2026-12-01 09:00:00', '2026-12-01 18:00:00', 5),
  (5, '2026-12-02 09:00:00', '2026-12-02 17:00:00', 2),
  (6, '2026-12-02 13:00:00', '2026-12-02 21:00:00', 3);
  -- ===================== RONDA 3 =====================
INSERT INTO Animal (id_animal, nome, data_nascimento, sexo, microchip, estado, id_tutor, id_raca) VALUES
  (1, 'Bobi',   '2019-04-12', 'M', '941000012345671', 'ativo',    1, 1),  -- Labrador da Ana
  (2, 'Luna',   '2021-08-03', 'F', '941000012345672', 'ativo',    1, 4),  -- gata da Ana (tutor com 2 animais)
  (3, 'Max',    '2017-01-20', 'M', '941000012345673', 'ativo',    2, 2),  -- Pastor Alemão do Rui
  (4, 'Mia',    '2022-05-15', 'F', NULL,              'ativo',    3, 5),  -- Siamesa da Sofia, sem microchip
  (5, 'Tobias', '2010-11-02', 'M', '941000012345675', 'falecido', 4, 3),  -- cão do Pedro, já faleceu
  (6, 'Floco',  '2023-02-28', 'M', NULL,              'ativo',    5, 6);  -- coelho da Inês
  INSERT INTO Tutor_Telefone (id_tutor, telefone) VALUES
  (1, '912111222'),
  (2, '913222333'),
  (2, '253444555'),   -- o Rui tem 2 telefones (telemóvel e fixo)
  (3, '914333444'),
  (4, '915444555'),
  (5, '916555666'),
  (6, '917666777');
-- ===================== RONDA 4 =====================
INSERT INTO Animal_Alergia (id_animal, alergia) VALUES
  (1, 'Pólen'),
  (1, 'Frango'),          -- o Bobi tem 2 alergias
  (3, 'Picada de pulga'),
  (4, 'Meloxicam'),
  (6, 'Feno de alfafa');  -- os animais 2 e 5 não têm alergias
  INSERT INTO Marcacao (id_marcacao, data_hora, duracao_prevista, motivo, estado, id_animal, id_funcionario) VALUES
  (1, '2026-10-05 10:00:00', 30, 'Vacinação anual',            'realizada', 1, 3),
  (2, '2026-10-12 11:30:00', 30, 'Consulta pré-esterilização', 'realizada', 2, 2),
  (3, '2026-11-03 09:30:00', 30, 'Coxeia da pata traseira',    'realizada', 3, 2),
  (4, '2026-11-20 15:00:00', 20, 'Controlo de pele',           'realizada', 4, 3),
  (5, '2026-11-25 16:00:00', 30, 'Corte de unhas',             'falta',     6, 3),
  (6, '2026-12-10 10:30:00', 30, 'Revisão anual',              'cancelada', 3, 3),
  (7, '2027-01-15 09:00:00', 30, 'Vacinação de reforço',       'marcada',   4, 3);
  INSERT INTO Cirurgia (id_cirurgia, data_hora, duracao_prevista, tipo, descricao, tipo_anestesia, estado, observacoes, id_animal, id_funcionario_resp) VALUES
  (1, '2026-10-20 09:00:00',  60, 'esterilização', 'Ovariohisterectomia',                 'geral inalatória', 'realizada', 'Sem complicações', 2, 2),
  (2, '2026-11-10 10:00:00', 120, 'ortopedia',     'Reparação de ligamento cruzado',      'geral inalatória', 'realizada', 'Fica internado 3 dias', 3, 2),
  (3, '2026-11-28 14:00:00',  45, 'dentária',      'Destartarização e extração de dente', 'geral injetável',  'realizada', NULL, 1, 2),
  (4, '2026-12-05 09:30:00',  30, 'tecidos moles', 'Remoção de quisto cutâneo',           'local',            'cancelada', 'Tutor desmarcou', 4, 2),
  (5, '2027-01-12 09:00:00',  60, 'esterilização', 'Orquiectomia',                        'geral inalatória', 'marcada', NULL, 6, 2);
  INSERT INTO Vacinacao (id_vacinacao, data, data_proxima_dose, id_animal, id_lote, id_funcionario) VALUES
  (1, '2026-10-05', '2027-10-05', 1, 1, 3),   -- Bobi, DHPPi
  (2, '2026-10-05', '2027-10-05', 1, 2, 3),   -- Bobi, raiva (no mesmo dia)
  (3, '2026-10-12', '2027-10-12', 2, 3, 2),   -- Luna (gata), RCP
  (4, '2026-11-03', '2027-11-03', 3, 2, 2),   -- Max, raiva
  (5, '2026-01-15', '2027-01-15', 4, 3, 3),   -- Mia, RCP: reforço já marcado (marcação 7)
  (6, '2025-12-20', '2026-12-20', 3, 1, 3);   -- Max, DHPPi: reforço em atraso

-- ===================== RONDA 5 =====================
INSERT INTO Consulta (id_consulta, data_hora, tipo, peso, temperatura, observacoes, diagnostico, id_animal, id_funcionario, id_marcacao) VALUES
  (1, '2026-10-05 10:05:00', 'rotina',   32.400, 38.6, 'Vacinação anual. Desparasitado.',  'Saudável',                         1, 3, 1),
  (2, '2026-10-12 11:35:00', 'rotina',    3.800, 38.4, 'Análises pré-cirúrgicas normais.', 'Apta para esterilização',          2, 2, 2),
  (3, '2026-11-03 09:40:00', 'rotina',   36.100, 38.9, 'Dor à palpação do joelho.',        'Rotura do ligamento cruzado',      3, 2, 3),
  (4, '2026-11-20 15:05:00', 'controlo',  4.200, 38.3, NULL,                               'Dermatite em regressão',           4, 3, 4),
  (5, '2026-12-18 22:15:00', 'urgência', 31.900, 39.8, 'Vómitos desde a manhã.',           'Gastroenterite aguda',             1, 3, NULL),
  (6, '2026-12-29 18:40:00', 'urgência',  2.100, 38.1, 'Não come há 1 dia.',               NULL,                               6, 2, NULL);
INSERT INTO Cirurgia_Lote (id_cirurgia, id_lote, quantidade) VALUES
  (1, 5, 1),   -- Luna: Metacam
  (2, 4, 2),   -- Max: Synulox
  (2, 5, 1),   -- Max: Metacam (a mesma cirurgia usa 2 lotes)
  (3, 4, 1),   -- Bobi: Synulox
  (3, 5, 1);   -- Bobi: Metacam
  INSERT INTO Cirurgia_Participante (id_cirurgia, id_funcionario, funcao) VALUES
  (1, 4, 'assistente'),
  (2, 3, 'anestesista'),
  (2, 4, 'assistente'),
  (3, 4, 'assistente'),
  (5, 3, 'anestesista'),   -- cirurgia futura: equipa já definida
  (5, 4, 'assistente');
  INSERT INTO Internamento (id_internamento, data_hora_entrada, data_hora_alta, motivo, id_animal, id_jaula, id_funcionario, id_cirurgia) VALUES
  (1, '2026-10-20 11:00:00', '2026-10-21 10:00:00', 'Recuperação pós-esterilização', 2, 1, 2, 1),
  (2, '2026-11-10 13:00:00', '2026-11-13 17:00:00', 'Recuperação pós-cirurgia ortopédica', 3, 5, 2, 2),
  (3, '2026-12-18 22:45:00', '2026-12-21 12:00:00', 'Gastroenterite: fluidoterapia', 1, 3, 3, NULL),
  (4, '2026-12-29 19:00:00', NULL, 'Anorexia: em observação', 6, 2, 2, NULL);   -- o Floco ainda está internado

-- ===================== RONDA 6 =====================
INSERT INTO Fatura (id_fatura, data, estado, id_tutor, id_consulta) VALUES
  (1, '2026-10-05', 'paga',              1, 1),     -- Bobi: consulta + 2 vacinas
  (2, '2026-10-12', 'paga',              1, 2),     -- Luna: consulta + análises + vacina
  (3, '2026-10-21', 'paga',              1, NULL),  -- Luna: esterilização + internamento (sem consulta)
  (4, '2026-11-03', 'parcialmente paga', 2, 3),     -- Max
  (5, '2026-11-20', 'emitida',           3, 4),     -- Mia: ainda não pagou
  (6, '2026-12-21', 'emitida',           1, 5);     -- Bobi: urgência + 3 dias internado
  INSERT INTO Prescricao (id_consulta, id_medicamento, dose, frequencia, duracao, quantidade, id_lote) VALUES
  (3, 4, '1 comprimido', '12 em 12 horas', 7, 2,    4),     -- Max: Synulox vendido na clínica
  (3, 5, '0,1 ml/kg',    '1 vez por dia',  5, NULL, NULL),  -- Max: Metacam comprado fora
  (4, 6, '1 comprimido', 'dose única',     1, NULL, NULL),  -- Mia: Milbemax
  (5, 4, '1 comprimido', '12 em 12 horas', 5, 1,    4),     -- Bobi: Synulox vendido na clínica
  (6, 5, '0,3 ml',       '1 vez por dia',  3, NULL, NULL);  -- Floco: Metacam
-- ===================== RONDA 7 =====================
INSERT INTO Linha_Fatura (id_fatura, num_linha, quantidade, preco_unitario, taxa_iva, id_servico, id_medicamento) VALUES
  (1, 1, 1,  35.00, 23.00, 1,    NULL),  -- consulta de rotina
  (1, 2, 1,  25.00,  6.00, NULL, 1),     -- vacina DHPPi
  (1, 3, 1,  20.00,  6.00, NULL, 2),     -- vacina raiva
  (2, 1, 1,  35.00, 23.00, 1,    NULL),
  (2, 2, 1,  45.00, 23.00, 6,    NULL),  -- análises
  (2, 3, 1,  28.00,  6.00, NULL, 3),     -- Purevax
  (3, 1, 1, 150.00, 23.00, 4,    NULL),  -- esterilização
  (3, 2, 1,  40.00, 23.00, 5,    NULL),  -- 1 dia de internamento
  (4, 1, 1,  35.00, 23.00, 1,    NULL),
  (4, 2, 2,  12.50,  6.00, NULL, 4),     -- 2 Synulox (igual à prescrição)
  (4, 3, 1,  20.00,  6.00, NULL, 2),     -- vacina raiva (vacinação 4)
  (5, 1, 1,  20.00, 23.00, 3,    NULL),  -- consulta de controlo
  (6, 1, 1,  60.00, 23.00, 2,    NULL),  -- urgência
  (6, 2, 3,  40.00, 23.00, 5,    NULL),  -- 3 dias de internamento
  (6, 3, 1,  12.50,  6.00, NULL, 4);     -- 1 Synulox
  INSERT INTO Pagamento (id_pagamento, data, valor, metodo, id_fatura) VALUES
  (1, '2026-10-05',  90.75, 'multibanco', 1),   -- F1 paga
  (2, '2026-10-12', 128.08, 'MB Way',     2),   -- F2 paga
  (3, '2026-10-21', 100.00, 'numerário',  3),   -- F3 paga em 2 vezes...
  (4, '2026-11-05', 133.70, 'multibanco', 3),   -- ...100,00 + 133,70 = 233,70
  (5, '2026-11-03',  40.00, 'MB Way',     4);   -- F4 só 40 euros de 90,75: parcialmente paga
