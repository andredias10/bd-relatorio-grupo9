-- =============================================================================
-- Utilizadores e permissões (RC1 a RC8)
-- Um papel (ROLE) por perfil de utilizador; cada funcionário recebe o papel
-- da sua função. Correr depois de 03_vistas.sql e 06_programacao.sql.
-- As palavras-passe são apenas de exemplo.
-- =============================================================================

DROP USER IF EXISTS 'helena'@'localhost', 'miguel'@'localhost', 'joana'@'localhost',
                    'carlos'@'localhost', 'beatriz'@'localhost', 'luis'@'localhost';
DROP ROLE IF EXISTS 'r_diretora', 'r_veterinario', 'r_enfermeiro', 'r_rececionista', 'r_stock';

CREATE ROLE 'r_diretora', 'r_veterinario', 'r_enfermeiro', 'r_rececionista', 'r_stock';

-- -----------------------------------------------------------------------------
-- Diretora clínica (RC5): consulta toda a informação; é a única que gere
-- funcionários, serviços, jaulas, turnos e o preço de venda dos medicamentos.
-- -----------------------------------------------------------------------------
GRANT SELECT ON vetminho.* TO 'r_diretora';
GRANT INSERT, UPDATE ON vetminho.Funcionario TO 'r_diretora';
GRANT INSERT, UPDATE ON vetminho.Servico     TO 'r_diretora';
GRANT INSERT, UPDATE ON vetminho.Jaula       TO 'r_diretora';
GRANT INSERT, UPDATE, DELETE ON vetminho.Turno TO 'r_diretora';
GRANT UPDATE (preco_venda, taxa_iva) ON vetminho.Medicamento TO 'r_diretora';
GRANT EXECUTE ON FUNCTION vetminho.fn_total_fatura TO 'r_diretora';

-- -----------------------------------------------------------------------------
-- Veterinário (RC1, RC2, RC3): regista consultas, diagnósticos, prescrições,
-- cirurgias, internamentos, vacinações e alergias. Fecha consultas através do
-- procedimento sp_fechar_consulta, que corre com os privilégios de quem o criou
-- (SQL SECURITY DEFINER): o veterinário emite a fatura e desconta o stock sem ter
-- permissão direta sobre as tabelas Fatura e Lote.
-- -----------------------------------------------------------------------------
GRANT SELECT ON vetminho.Tutor          TO 'r_veterinario';
GRANT SELECT ON vetminho.Tutor_Telefone TO 'r_veterinario';
GRANT SELECT ON vetminho.Animal         TO 'r_veterinario';
GRANT SELECT ON vetminho.Especie        TO 'r_veterinario';
GRANT SELECT ON vetminho.Raca           TO 'r_veterinario';
GRANT SELECT ON vetminho.Marcacao       TO 'r_veterinario';
GRANT SELECT ON vetminho.Funcionario    TO 'r_veterinario';
GRANT SELECT ON vetminho.Turno          TO 'r_veterinario';
GRANT SELECT ON vetminho.Jaula          TO 'r_veterinario';
GRANT SELECT ON vetminho.Medicamento    TO 'r_veterinario';
GRANT SELECT ON vetminho.Lote           TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE, DELETE ON vetminho.Animal_Alergia        TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Consulta              TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Prescricao            TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Cirurgia              TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Cirurgia_Lote         TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Cirurgia_Participante TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Internamento          TO 'r_veterinario';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Vacinacao             TO 'r_veterinario';
GRANT SELECT ON vetminho.vw_historico_clinico    TO 'r_veterinario';
GRANT SELECT ON vetminho.vw_internamentos_ativos TO 'r_veterinario';
GRANT SELECT ON vetminho.vw_stock_medicamento    TO 'r_veterinario';
GRANT EXECUTE ON PROCEDURE vetminho.sp_fechar_consulta TO 'r_veterinario';

-- -----------------------------------------------------------------------------
-- Enfermeiro (RC2, RC8): regista vacinações; consulta o histórico clínico, as
-- cirurgias e os internamentos, sem alterar consultas, diagnósticos nem prescrições.
-- -----------------------------------------------------------------------------
GRANT SELECT ON vetminho.Animal         TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Animal_Alergia TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Especie        TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Raca           TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Consulta       TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Prescricao     TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Cirurgia       TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Internamento   TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Jaula          TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Medicamento    TO 'r_enfermeiro';
GRANT SELECT ON vetminho.Lote           TO 'r_enfermeiro';
GRANT SELECT, INSERT, UPDATE ON vetminho.Vacinacao TO 'r_enfermeiro';
GRANT SELECT ON vetminho.vw_historico_clinico    TO 'r_enfermeiro';
GRANT SELECT ON vetminho.vw_internamentos_ativos TO 'r_enfermeiro';

-- -----------------------------------------------------------------------------
-- Rececionista (RC3, RC6): gere tutores, animais, espécies, raças, marcações,
-- faturas e pagamentos; não altera dados clínicos. Ninguém tem DELETE sobre
-- Fatura (RC6), Animal nem Funcionario (RC7).
-- -----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE         ON vetminho.Tutor          TO 'r_rececionista';
GRANT SELECT, INSERT, UPDATE, DELETE ON vetminho.Tutor_Telefone TO 'r_rececionista';
GRANT SELECT, INSERT                 ON vetminho.Codigo_Postal  TO 'r_rececionista';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Animal         TO 'r_rececionista';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Especie        TO 'r_rececionista';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Raca           TO 'r_rececionista';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Marcacao       TO 'r_rececionista';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Fatura         TO 'r_rececionista';
GRANT SELECT, INSERT, UPDATE         ON vetminho.Linha_Fatura   TO 'r_rececionista';
GRANT SELECT, INSERT                 ON vetminho.Pagamento      TO 'r_rececionista';
GRANT SELECT ON vetminho.Funcionario TO 'r_rececionista';
GRANT SELECT ON vetminho.Turno       TO 'r_rececionista';
GRANT SELECT ON vetminho.Servico     TO 'r_rececionista';
GRANT SELECT ON vetminho.Medicamento TO 'r_rececionista';
GRANT SELECT ON vetminho.vw_fatura_resumo TO 'r_rececionista';
GRANT EXECUTE ON FUNCTION vetminho.fn_total_fatura TO 'r_rececionista';

-- -----------------------------------------------------------------------------
-- Responsável de stock (RC4, RC5): gere medicamentos, lotes e fornecedores, sem
-- acesso a dados clínicos nem a dados de tutores; não altera o preço de venda.
-- -----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON vetminho.Fornecedor TO 'r_stock';
GRANT SELECT, INSERT, UPDATE ON vetminho.Lote       TO 'r_stock';
GRANT SELECT, INSERT         ON vetminho.Medicamento TO 'r_stock';
GRANT UPDATE (nome_comercial, substancia_ativa, forma, tipo, stock_minimo, intervalo_reforco)
      ON vetminho.Medicamento TO 'r_stock';
GRANT SELECT ON vetminho.vw_stock_medicamento TO 'r_stock';

-- -----------------------------------------------------------------------------
-- Utilizadores: um por funcionário, com o papel da sua função
-- -----------------------------------------------------------------------------
CREATE USER 'helena'@'localhost'  IDENTIFIED BY 'Vetminho#Helena1';
CREATE USER 'miguel'@'localhost'  IDENTIFIED BY 'Vetminho#Miguel1';
CREATE USER 'joana'@'localhost'   IDENTIFIED BY 'Vetminho#Joana1';
CREATE USER 'carlos'@'localhost'  IDENTIFIED BY 'Vetminho#Carlos1';
CREATE USER 'beatriz'@'localhost' IDENTIFIED BY 'Vetminho#Beatriz1';
CREATE USER 'luis'@'localhost'    IDENTIFIED BY 'Vetminho#Luis1';

GRANT 'r_diretora'     TO 'helena'@'localhost';
GRANT 'r_veterinario'  TO 'miguel'@'localhost', 'joana'@'localhost';
GRANT 'r_enfermeiro'   TO 'carlos'@'localhost';
GRANT 'r_rececionista' TO 'beatriz'@'localhost';
GRANT 'r_stock'        TO 'luis'@'localhost';

-- O papel fica ativo logo que o utilizador entra
SET DEFAULT ROLE ALL TO 'helena'@'localhost', 'miguel'@'localhost', 'joana'@'localhost',
                        'carlos'@'localhost', 'beatriz'@'localhost', 'luis'@'localhost';

-- O Luís está inativo (Funcionario.estado = 'inativo'): a conta fica bloqueada
ALTER USER 'luis'@'localhost' ACCOUNT LOCK;
