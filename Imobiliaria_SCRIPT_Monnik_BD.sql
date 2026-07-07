-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema Imobiliaria
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema Imobiliaria
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `Imobiliaria` DEFAULT CHARACTER SET utf8 ;
USE `Imobiliaria` ;

-- -----------------------------------------------------
-- Table `Imobiliaria`.`Clientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Imobiliaria`.`Clientes` (
  `cpf` VARCHAR(12) NOT NULL,
  `nome` VARCHAR(45) NOT NULL,
  `endereco` VARCHAR(45) NOT NULL,
  `data_nasc` VARCHAR(45) NOT NULL,
  `telefone` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `data_cadastro` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`cpf`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Imobiliaria`.`Imoveis`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Imobiliaria`.`Imoveis` (
  `idImovel` INT NOT NULL AUTO_INCREMENT,
  `numero` INT NOT NULL,
  `endereco` VARCHAR(45) NOT NULL,
  `tipo` VARCHAR(45) NOT NULL,
  `valor_aluguel` VARCHAR(45) NOT NULL,
  `status` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idImovel`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Imobiliaria`.`Funcionarios`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Imobiliaria`.`Funcionarios` (
  `idFuncionario` INT NOT NULL AUTO_INCREMENT,
  `nome_func` VARCHAR(45) NOT NULL,
  `cargo` VARCHAR(45) NOT NULL,
  `tel_func` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `data_contratacao` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idFuncionario`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Imobiliaria`.`Contratos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Imobiliaria`.`Contratos` (
  `num_contrato` INT NOT NULL AUTO_INCREMENT,
  `data_inicio` VARCHAR(45) NOT NULL,
  `data_fim` VARCHAR(45) NOT NULL,
  `status_pag` VARCHAR(45) NOT NULL,
  `Clientes_cpf` VARCHAR(12) NOT NULL,
  `Imoveis_idImovel` INT NOT NULL,
  `Funcionarios_idFuncionario` INT NOT NULL,
  PRIMARY KEY (`num_contrato`),
  INDEX `fk_Contratos_Clientes_idx` (`Clientes_cpf` ASC) VISIBLE,
  INDEX `fk_Contratos_Imoveis1_idx` (`Imoveis_idImovel` ASC) VISIBLE,
  INDEX `fk_Contratos_Funcionarios1_idx` (`Funcionarios_idFuncionario` ASC) VISIBLE,
  CONSTRAINT `fk_Contratos_Clientes`
    FOREIGN KEY (`Clientes_cpf`)
    REFERENCES `Imobiliaria`.`Clientes` (`cpf`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Contratos_Imoveis1`
    FOREIGN KEY (`Imoveis_idImovel`)
    REFERENCES `Imobiliaria`.`Imoveis` (`idImovel`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Contratos_Funcionarios1`
    FOREIGN KEY (`Funcionarios_idFuncionario`)
    REFERENCES `Imobiliaria`.`Funcionarios` (`idFuncionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Imobiliaria`.`Manutencoes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Imobiliaria`.`Manutencoes` (
  `idmanutencao` INT NOT NULL AUTO_INCREMENT,
  `descricao` VARCHAR(45) NOT NULL,
  `custo` FLOAT NOT NULL,
  `status_manut` VARCHAR(45) NOT NULL,
  `Imoveis_idImovel` INT NOT NULL,
  PRIMARY KEY (`idmanutencao`),
  INDEX `fk_manutencoes_Imoveis1_idx` (`Imoveis_idImovel` ASC) VISIBLE,
  CONSTRAINT `fk_manutencoes_Imoveis1`
    FOREIGN KEY (`Imoveis_idImovel`)
    REFERENCES `Imobiliaria`.`Imoveis` (`idImovel`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Imobiliaria`.`Funcionarios_has_manutencoes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Imobiliaria`.`Funcionarios_has_manutencoes` (
  `Funcionarios_idFuncionario` INT NOT NULL,
  `manutencoes_idmanutencao` INT NOT NULL,
  PRIMARY KEY (`Funcionarios_idFuncionario`, `manutencoes_idmanutencao`),
  INDEX `fk_Funcionarios_has_manutencoes_manutencoes1_idx` (`manutencoes_idmanutencao` ASC) VISIBLE,
  INDEX `fk_Funcionarios_has_manutencoes_Funcionarios1_idx` (`Funcionarios_idFuncionario` ASC) VISIBLE,
  CONSTRAINT `fk_Funcionarios_has_manutencoes_Funcionarios1`
    FOREIGN KEY (`Funcionarios_idFuncionario`)
    REFERENCES `Imobiliaria`.`Funcionarios` (`idFuncionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Funcionarios_has_manutencoes_manutencoes1`
    FOREIGN KEY (`manutencoes_idmanutencao`)
    REFERENCES `Imobiliaria`.`Manutencoes` (`idmanutencao`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
