-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema vetminho
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `vetminho` ;

-- -----------------------------------------------------
-- Schema vetminho
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `vetminho` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
USE `vetminho` ;

-- -----------------------------------------------------
-- Table `vetminho`.`Especie`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Especie` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Especie` (
  `id_especie` INT NOT NULL,
  `designacao` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_especie`),
  UNIQUE INDEX `uq_especie_designacao` (`designacao` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Raca`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Raca` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Raca` (
  `id_raca` INT NOT NULL,
  `designacao` VARCHAR(50) NOT NULL,
  `id_especie` INT NOT NULL,
  PRIMARY KEY (`id_raca`),
  UNIQUE INDEX `uq_raca_especie` (`designacao` ASC, `id_especie` ASC) VISIBLE,
  INDEX `fk_raca_especie` (`id_especie` ASC) VISIBLE,
  CONSTRAINT `fk_raca_especie`
    FOREIGN KEY (`id_especie`)
    REFERENCES `vetminho`.`Especie` (`id_especie`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Codigo_Postal`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Codigo_Postal` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Codigo_Postal` (
  `codigo_postal` CHAR(8) NOT NULL,
  `localidade` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`codigo_postal`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Tutor`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Tutor` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Tutor` (
  `id_tutor` INT NOT NULL,
  `nome` VARCHAR(100) NOT NULL,
  `nif` CHAR(9) NOT NULL,
  `rua` VARCHAR(100) NOT NULL,
  `codigo_postal` CHAR(8) NOT NULL,
  `email` VARCHAR(100) NULL DEFAULT NULL,
  PRIMARY KEY (`id_tutor`),
  UNIQUE INDEX `uq_tutor_nif` (`nif` ASC) VISIBLE,
  INDEX `fk_tutor_codigo_postal` (`codigo_postal` ASC) VISIBLE,
  CONSTRAINT `fk_tutor_codigo_postal`
    FOREIGN KEY (`codigo_postal`)
    REFERENCES `vetminho`.`Codigo_Postal` (`codigo_postal`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Animal`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Animal` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Animal` (
  `id_animal` INT NOT NULL,
  `nome` VARCHAR(50) NOT NULL,
  `data_nascimento` DATE NOT NULL,
  `sexo` CHAR(1) NOT NULL,
  `microchip` CHAR(15) NULL DEFAULT NULL,
  `estado` VARCHAR(20) NOT NULL,
  `id_tutor` INT NOT NULL,
  `id_raca` INT NOT NULL,
  PRIMARY KEY (`id_animal`),
  UNIQUE INDEX `uq_animal_microchip` (`microchip` ASC) VISIBLE,
  INDEX `fk_animal_tutor` (`id_tutor` ASC) VISIBLE,
  INDEX `fk_animal_raca` (`id_raca` ASC) VISIBLE,
  CONSTRAINT `fk_animal_raca`
    FOREIGN KEY (`id_raca`)
    REFERENCES `vetminho`.`Raca` (`id_raca`),
  CONSTRAINT `fk_animal_tutor`
    FOREIGN KEY (`id_tutor`)
    REFERENCES `vetminho`.`Tutor` (`id_tutor`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Animal_Alergia`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Animal_Alergia` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Animal_Alergia` (
  `id_animal` INT NOT NULL,
  `alergia` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_animal`, `alergia`),
  CONSTRAINT `fk_animal_alergia_animal`
    FOREIGN KEY (`id_animal`)
    REFERENCES `vetminho`.`Animal` (`id_animal`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Funcionario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Funcionario` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Funcionario` (
  `id_funcionario` INT NOT NULL,
  `nome` VARCHAR(100) NOT NULL,
  `nif` CHAR(9) NOT NULL,
  `telefone` VARCHAR(15) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `data_admissao` DATE NOT NULL,
  `estado` VARCHAR(20) NOT NULL,
  `funcao` VARCHAR(30) NOT NULL,
  `cedula` VARCHAR(10) NULL DEFAULT NULL,
  `especialidade` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`id_funcionario`),
  UNIQUE INDEX `uq_funcionario_nif` (`nif` ASC) VISIBLE,
  UNIQUE INDEX `uq_funcionario_cedula` (`cedula` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Cirurgia`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Cirurgia` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Cirurgia` (
  `id_cirurgia` INT NOT NULL,
  `data_hora` DATETIME NOT NULL,
  `duracao_prevista` INT NOT NULL,
  `tipo` VARCHAR(50) NOT NULL,
  `descricao` TEXT NOT NULL,
  `tipo_anestesia` VARCHAR(50) NOT NULL,
  `estado` VARCHAR(20) NOT NULL,
  `observacoes` TEXT NULL DEFAULT NULL,
  `id_animal` INT NOT NULL,
  `id_funcionario_resp` INT NOT NULL,
  PRIMARY KEY (`id_cirurgia`),
  INDEX `fk_cirurgia_animal` (`id_animal` ASC) VISIBLE,
  INDEX `fk_cirurgia_funcionario_resp` (`id_funcionario_resp` ASC) VISIBLE,
  CONSTRAINT `fk_cirurgia_animal`
    FOREIGN KEY (`id_animal`)
    REFERENCES `vetminho`.`Animal` (`id_animal`),
  CONSTRAINT `fk_cirurgia_funcionario_resp`
    FOREIGN KEY (`id_funcionario_resp`)
    REFERENCES `vetminho`.`Funcionario` (`id_funcionario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Fornecedor`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Fornecedor` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Fornecedor` (
  `id_fornecedor` INT NOT NULL,
  `nome` VARCHAR(100) NOT NULL,
  `nif` CHAR(9) NOT NULL,
  `telefone` VARCHAR(15) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_fornecedor`),
  UNIQUE INDEX `uq_fornecedor_nif` (`nif` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Medicamento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Medicamento` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Medicamento` (
  `id_medicamento` INT NOT NULL,
  `nome_comercial` VARCHAR(100) NOT NULL,
  `substancia_ativa` VARCHAR(100) NOT NULL,
  `forma` VARCHAR(30) NOT NULL,
  `tipo` VARCHAR(20) NOT NULL,
  `preco_venda` DECIMAL(8,2) NOT NULL,
  `taxa_iva` DECIMAL(4,2) NOT NULL,
  `stock_minimo` INT NOT NULL,
  `intervalo_reforco` INT NULL DEFAULT NULL,
  PRIMARY KEY (`id_medicamento`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Lote`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Lote` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Lote` (
  `id_lote` INT NOT NULL,
  `num_lote` VARCHAR(30) NOT NULL,
  `data_validade` DATE NOT NULL,
  `data_rececao` DATE NOT NULL,
  `quantidade_disponivel` INT NOT NULL,
  `id_medicamento` INT NOT NULL,
  `id_fornecedor` INT NOT NULL,
  PRIMARY KEY (`id_lote`),
  INDEX `fk_lote_medicamento` (`id_medicamento` ASC) VISIBLE,
  INDEX `fk_lote_fornecedor` (`id_fornecedor` ASC) VISIBLE,
  CONSTRAINT `fk_lote_fornecedor`
    FOREIGN KEY (`id_fornecedor`)
    REFERENCES `vetminho`.`Fornecedor` (`id_fornecedor`),
  CONSTRAINT `fk_lote_medicamento`
    FOREIGN KEY (`id_medicamento`)
    REFERENCES `vetminho`.`Medicamento` (`id_medicamento`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Cirurgia_Lote`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Cirurgia_Lote` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Cirurgia_Lote` (
  `id_cirurgia` INT NOT NULL,
  `id_lote` INT NOT NULL,
  `quantidade` INT NOT NULL,
  PRIMARY KEY (`id_cirurgia`, `id_lote`),
  INDEX `fk_cl_lote` (`id_lote` ASC) VISIBLE,
  CONSTRAINT `fk_cl_cirurgia`
    FOREIGN KEY (`id_cirurgia`)
    REFERENCES `vetminho`.`Cirurgia` (`id_cirurgia`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_cl_lote`
    FOREIGN KEY (`id_lote`)
    REFERENCES `vetminho`.`Lote` (`id_lote`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Cirurgia_Participante`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Cirurgia_Participante` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Cirurgia_Participante` (
  `id_cirurgia` INT NOT NULL,
  `id_funcionario` INT NOT NULL,
  `funcao` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_cirurgia`, `id_funcionario`),
  INDEX `fk_cp_funcionario` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_cp_cirurgia`
    FOREIGN KEY (`id_cirurgia`)
    REFERENCES `vetminho`.`Cirurgia` (`id_cirurgia`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_cp_funcionario`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `vetminho`.`Funcionario` (`id_funcionario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Marcacao`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Marcacao` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Marcacao` (
  `id_marcacao` INT NOT NULL,
  `data_hora` DATETIME NOT NULL,
  `duracao_prevista` INT NOT NULL,
  `motivo` VARCHAR(200) NOT NULL,
  `estado` VARCHAR(20) NOT NULL,
  `id_animal` INT NOT NULL,
  `id_funcionario` INT NOT NULL,
  PRIMARY KEY (`id_marcacao`),
  INDEX `fk_marcacao_animal` (`id_animal` ASC) VISIBLE,
  INDEX `fk_marcacao_funcionario` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_marcacao_animal`
    FOREIGN KEY (`id_animal`)
    REFERENCES `vetminho`.`Animal` (`id_animal`),
  CONSTRAINT `fk_marcacao_funcionario`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `vetminho`.`Funcionario` (`id_funcionario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Consulta`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Consulta` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Consulta` (
  `id_consulta` INT NOT NULL,
  `data_hora` DATETIME NOT NULL,
  `tipo` VARCHAR(20) NOT NULL,
  `peso` DECIMAL(6,3) NOT NULL,
  `temperatura` DECIMAL(3,1) NOT NULL,
  `observacoes` TEXT NULL DEFAULT NULL,
  `diagnostico` TEXT NULL DEFAULT NULL,
  `id_animal` INT NOT NULL,
  `id_funcionario` INT NOT NULL,
  `id_marcacao` INT NULL DEFAULT NULL,
  PRIMARY KEY (`id_consulta`),
  UNIQUE INDEX `uq_consulta_marcacao` (`id_marcacao` ASC) VISIBLE,
  INDEX `fk_consulta_animal` (`id_animal` ASC) VISIBLE,
  INDEX `fk_consulta_funcionario` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_consulta_animal`
    FOREIGN KEY (`id_animal`)
    REFERENCES `vetminho`.`Animal` (`id_animal`),
  CONSTRAINT `fk_consulta_funcionario`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `vetminho`.`Funcionario` (`id_funcionario`),
  CONSTRAINT `fk_consulta_marcacao`
    FOREIGN KEY (`id_marcacao`)
    REFERENCES `vetminho`.`Marcacao` (`id_marcacao`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Fatura`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Fatura` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Fatura` (
  `id_fatura` INT NOT NULL,
  `data` DATE NOT NULL,
  `estado` VARCHAR(20) NOT NULL,
  `id_tutor` INT NOT NULL,
  `id_consulta` INT NULL DEFAULT NULL,
  PRIMARY KEY (`id_fatura`),
  INDEX `fk_fatura_tutor` (`id_tutor` ASC) VISIBLE,
  INDEX `fk_fatura_consulta` (`id_consulta` ASC) VISIBLE,
  CONSTRAINT `fk_fatura_consulta`
    FOREIGN KEY (`id_consulta`)
    REFERENCES `vetminho`.`Consulta` (`id_consulta`),
  CONSTRAINT `fk_fatura_tutor`
    FOREIGN KEY (`id_tutor`)
    REFERENCES `vetminho`.`Tutor` (`id_tutor`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Jaula`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Jaula` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Jaula` (
  `id_jaula` INT NOT NULL,
  `tipo` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_jaula`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Internamento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Internamento` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Internamento` (
  `id_internamento` INT NOT NULL,
  `data_hora_entrada` DATETIME NOT NULL,
  `data_hora_alta` DATETIME NULL DEFAULT NULL,
  `motivo` VARCHAR(200) NOT NULL,
  `id_animal` INT NOT NULL,
  `id_jaula` INT NOT NULL,
  `id_funcionario` INT NOT NULL,
  `id_cirurgia` INT NULL DEFAULT NULL,
  PRIMARY KEY (`id_internamento`),
  UNIQUE INDEX `uq_internamento_cirurgia` (`id_cirurgia` ASC) VISIBLE,
  INDEX `fk_internamento_animal` (`id_animal` ASC) VISIBLE,
  INDEX `fk_internamento_jaula` (`id_jaula` ASC) VISIBLE,
  INDEX `fk_internamento_funcionario` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_internamento_animal`
    FOREIGN KEY (`id_animal`)
    REFERENCES `vetminho`.`Animal` (`id_animal`),
  CONSTRAINT `fk_internamento_cirurgia`
    FOREIGN KEY (`id_cirurgia`)
    REFERENCES `vetminho`.`Cirurgia` (`id_cirurgia`),
  CONSTRAINT `fk_internamento_funcionario`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `vetminho`.`Funcionario` (`id_funcionario`),
  CONSTRAINT `fk_internamento_jaula`
    FOREIGN KEY (`id_jaula`)
    REFERENCES `vetminho`.`Jaula` (`id_jaula`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Servico`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Servico` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Servico` (
  `id_servico` INT NOT NULL,
  `designacao` VARCHAR(100) NOT NULL,
  `preco` DECIMAL(8,2) NOT NULL,
  `taxa_iva` DECIMAL(4,2) NOT NULL,
  PRIMARY KEY (`id_servico`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Linha_Fatura`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Linha_Fatura` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Linha_Fatura` (
  `id_fatura` INT NOT NULL,
  `num_linha` INT NOT NULL,
  `quantidade` INT NOT NULL,
  `preco_unitario` DECIMAL(8,2) NOT NULL,
  `taxa_iva` DECIMAL(4,2) NOT NULL,
  `id_servico` INT NULL DEFAULT NULL,
  `id_medicamento` INT NULL DEFAULT NULL,
  PRIMARY KEY (`id_fatura`, `num_linha`),
  INDEX `fk_linha_fatura_servico` (`id_servico` ASC) VISIBLE,
  INDEX `fk_linha_fatura_medicamento` (`id_medicamento` ASC) VISIBLE,
  CONSTRAINT `fk_linha_fatura_fatura`
    FOREIGN KEY (`id_fatura`)
    REFERENCES `vetminho`.`Fatura` (`id_fatura`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_linha_fatura_medicamento`
    FOREIGN KEY (`id_medicamento`)
    REFERENCES `vetminho`.`Medicamento` (`id_medicamento`),
  CONSTRAINT `fk_linha_fatura_servico`
    FOREIGN KEY (`id_servico`)
    REFERENCES `vetminho`.`Servico` (`id_servico`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Pagamento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Pagamento` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Pagamento` (
  `id_pagamento` INT NOT NULL,
  `data` DATE NOT NULL,
  `valor` DECIMAL(8,2) NOT NULL,
  `metodo` VARCHAR(20) NOT NULL,
  `id_fatura` INT NOT NULL,
  PRIMARY KEY (`id_pagamento`),
  INDEX `fk_pagamento_fatura` (`id_fatura` ASC) VISIBLE,
  CONSTRAINT `fk_pagamento_fatura`
    FOREIGN KEY (`id_fatura`)
    REFERENCES `vetminho`.`Fatura` (`id_fatura`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Prescricao`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Prescricao` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Prescricao` (
  `id_consulta` INT NOT NULL,
  `id_medicamento` INT NOT NULL,
  `dose` VARCHAR(50) NOT NULL,
  `frequencia` VARCHAR(50) NOT NULL,
  `duracao` INT NOT NULL,
  `quantidade` INT NULL DEFAULT NULL,
  `id_lote` INT NULL DEFAULT NULL,
  PRIMARY KEY (`id_consulta`, `id_medicamento`),
  INDEX `fk_prescricao_medicamento` (`id_medicamento` ASC) VISIBLE,
  INDEX `fk_prescricao_lote` (`id_lote` ASC) VISIBLE,
  CONSTRAINT `fk_prescricao_consulta`
    FOREIGN KEY (`id_consulta`)
    REFERENCES `vetminho`.`Consulta` (`id_consulta`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_prescricao_lote`
    FOREIGN KEY (`id_lote`)
    REFERENCES `vetminho`.`Lote` (`id_lote`),
  CONSTRAINT `fk_prescricao_medicamento`
    FOREIGN KEY (`id_medicamento`)
    REFERENCES `vetminho`.`Medicamento` (`id_medicamento`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Turno`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Turno` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Turno` (
  `id_turno` INT NOT NULL,
  `data_hora_inicio` DATETIME NOT NULL,
  `data_hora_fim` DATETIME NOT NULL,
  `id_funcionario` INT NOT NULL,
  PRIMARY KEY (`id_turno`),
  INDEX `fk_turno_funcionario` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_turno_funcionario`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `vetminho`.`Funcionario` (`id_funcionario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Tutor_Telefone`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Tutor_Telefone` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Tutor_Telefone` (
  `id_tutor` INT NOT NULL,
  `telefone` VARCHAR(15) NOT NULL,
  PRIMARY KEY (`id_tutor`, `telefone`),
  CONSTRAINT `fk_tutor_telefone_tutor`
    FOREIGN KEY (`id_tutor`)
    REFERENCES `vetminho`.`Tutor` (`id_tutor`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- Table `vetminho`.`Vacinacao`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `vetminho`.`Vacinacao` ;

CREATE TABLE IF NOT EXISTS `vetminho`.`Vacinacao` (
  `id_vacinacao` INT NOT NULL,
  `data` DATE NOT NULL,
  `data_proxima_dose` DATE NOT NULL,
  `id_animal` INT NOT NULL,
  `id_lote` INT NOT NULL,
  `id_funcionario` INT NOT NULL,
  PRIMARY KEY (`id_vacinacao`),
  INDEX `fk_vacinacao_animal` (`id_animal` ASC) VISIBLE,
  INDEX `fk_vacinacao_lote` (`id_lote` ASC) VISIBLE,
  INDEX `fk_vacinacao_funcionario` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_vacinacao_animal`
    FOREIGN KEY (`id_animal`)
    REFERENCES `vetminho`.`Animal` (`id_animal`),
  CONSTRAINT `fk_vacinacao_funcionario`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `vetminho`.`Funcionario` (`id_funcionario`),
  CONSTRAINT `fk_vacinacao_lote`
    FOREIGN KEY (`id_lote`)
    REFERENCES `vetminho`.`Lote` (`id_lote`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
