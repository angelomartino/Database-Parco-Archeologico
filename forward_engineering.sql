-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema parco_archeologico
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema parco_archeologico
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `parco_archeologico` ;
USE `parco_archeologico` ;

-- -----------------------------------------------------
-- Table `parco_archeologico`.`Visite`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Visite` (
  `codVisita` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(20) NOT NULL,
  `prezzo` TINYINT(0) UNSIGNED NOT NULL,
  PRIMARY KEY (`codVisita`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Siti`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Siti` (
  `nome` VARCHAR(20) NOT NULL,
  `direttore` VARCHAR(45) NOT NULL,
  `limite` SMALLINT(0) NOT NULL,
  PRIMARY KEY (`nome`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Fasce`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Fasce` (
  `codFascia` INT NOT NULL AUTO_INCREMENT,
  `oraInizio` TIME NOT NULL,
  `oraFine` TIME NOT NULL,
  `nome` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`codFascia`),
  INDEX `fk_Fasce_Siti1_idx` (`nome` ASC) VISIBLE,
  CONSTRAINT `fk_Fasce_Siti1`
    FOREIGN KEY (`nome`)
    REFERENCES `parco_archeologico`.`Siti` (`nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Clienti`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Clienti` (
  `codCliente` INT NOT NULL AUTO_INCREMENT COMMENT 'Password è SHA256, quindi 64 caratteri esadecimali\n',
  `nome` VARCHAR(20) NOT NULL,
  `cognome` VARCHAR(20) NOT NULL,
  `genere` VARCHAR(1) NOT NULL,
  `nazionalità` VARCHAR(20) NOT NULL,
  `dataNascita` DATE NOT NULL,
  `email` VARCHAR(40) NOT NULL,
  `password` VARCHAR(64) NOT NULL,
  PRIMARY KEY (`codCliente`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Offerte`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Offerte` (
  `codOfferta` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `prezzo` SMALLINT(0) UNSIGNED NOT NULL,
  `nomeSito` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`codOfferta`),
  INDEX `fk_Offerte_Siti1_idx` (`nomeSito` ASC) VISIBLE,
  CONSTRAINT `fk_Offerte_Siti1`
    FOREIGN KEY (`nomeSito`)
    REFERENCES `parco_archeologico`.`Siti` (`nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Percorsi`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Percorsi` (
  `codPercorso` INT NOT NULL,
  `entrata` VARCHAR(20) NOT NULL,
  `uscita` VARCHAR(20) NOT NULL,
  `lunghezza` SMALLINT(0) UNSIGNED NOT NULL,
  `agevole` TINYINT NOT NULL,
  PRIMARY KEY (`codPercorso`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Biglietti`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Biglietti` (
  `codBiglietto` INT NOT NULL AUTO_INCREMENT,
  `prezzo` TINYINT(0) NOT NULL DEFAULT 0,
  `dataBiglietto` DATE NOT NULL,
  `quantità` TINYINT(0) UNSIGNED NOT NULL,
  `codCliente` INT NOT NULL,
  `codOfferta` INT NOT NULL,
  `codFascia` INT NOT NULL,
  `codVisita` INT NOT NULL,
  `codPercorso` INT NULL,
  PRIMARY KEY (`codBiglietto`),
  INDEX `fk_Biglietti_Visite1_idx` (`codVisita` ASC) VISIBLE,
  INDEX `fk_Biglietti_Fasce1_idx` (`codFascia` ASC) VISIBLE,
  INDEX `fk_Biglietti_Clienti1_idx` (`codCliente` ASC) VISIBLE,
  INDEX `fk_Biglietti_Offerte1_idx` (`codOfferta` ASC) VISIBLE,
  INDEX `fk_Biglietti_Percorsi1_idx` (`codPercorso` ASC) VISIBLE,
  CONSTRAINT `fk_Biglietti_Visite1`
    FOREIGN KEY (`codVisita`)
    REFERENCES `parco_archeologico`.`Visite` (`codVisita`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Biglietti_Fasce1`
    FOREIGN KEY (`codFascia`)
    REFERENCES `parco_archeologico`.`Fasce` (`codFascia`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Biglietti_Clienti1`
    FOREIGN KEY (`codCliente`)
    REFERENCES `parco_archeologico`.`Clienti` (`codCliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Biglietti_Offerte1`
    FOREIGN KEY (`codOfferta`)
    REFERENCES `parco_archeologico`.`Offerte` (`codOfferta`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Biglietti_Percorsi1`
    FOREIGN KEY (`codPercorso`)
    REFERENCES `parco_archeologico`.`Percorsi` (`codPercorso`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Personale`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Personale` (
  `matricola` INT NOT NULL,
  `nome` VARCHAR(20) NOT NULL,
  `cognome` VARCHAR(20) NOT NULL,
  `email` VARCHAR(40) NOT NULL,
  `titoloDiStudio` VARCHAR(45) NOT NULL,
  `telefono` VARCHAR(15) NOT NULL,
  `residenza` VARCHAR(20) NOT NULL,
  `specializzazione` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`matricola`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Report`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Report` (
  `codReport` INT NOT NULL AUTO_INCREMENT,
  `dataReport` DATE NOT NULL,
  `file` VARCHAR(20) NULL,
  `descrizione` MEDIUMTEXT NOT NULL,
  `matricola` INT NOT NULL,
  PRIMARY KEY (`codReport`),
  INDEX `fk_Report_Personale1_idx` (`matricola` ASC) VISIBLE,
  CONSTRAINT `fk_Report_Personale1`
    FOREIGN KEY (`matricola`)
    REFERENCES `parco_archeologico`.`Personale` (`matricola`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Regioni`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Regioni` (
  `numero` INT NOT NULL,
  `nome` VARCHAR(20) NOT NULL,
  `estensione` INT NOT NULL,
  `babyPoint` TINYINT UNSIGNED NULL,
  `picnic` TINYINT UNSIGNED NULL,
  PRIMARY KEY (`numero`, `nome`),
  INDEX `fk_Regioni_Siti1_idx` (`nome` ASC) VISIBLE,
  CONSTRAINT `fk_Regioni_Siti1`
    FOREIGN KEY (`nome`)
    REFERENCES `parco_archeologico`.`Siti` (`nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Case`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Case` (
  `nome` VARCHAR(30) NOT NULL,
  `stato` VARCHAR(10) NULL,
  `dimensione` SMALLINT(0) NOT NULL,
  `nomeSito` VARCHAR(20) NOT NULL,
  `numero` INT NOT NULL,
  PRIMARY KEY (`nome`),
  INDEX `fk_Case_Regioni1_idx` (`numero` ASC, `nomeSito` ASC) VISIBLE,
  CONSTRAINT `fk_Case_Regioni1`
    FOREIGN KEY (`numero` , `nomeSito`)
    REFERENCES `parco_archeologico`.`Regioni` (`numero` , `nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Oggetti`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Oggetti` (
  `codOggetto` INT NOT NULL AUTO_INCREMENT,
  `anno` SMALLINT(0) NULL,
  `tipo` VARCHAR(20) NOT NULL,
  `descrizione` TINYTEXT NULL,
  `luogoRitrovamento` VARCHAR(20) NULL,
  PRIMARY KEY (`codOggetto`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Lavora`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Lavora` (
  `nome` VARCHAR(20) NOT NULL,
  `matricola` INT NOT NULL,
  `dataInizio` DATE NOT NULL,
  `dataFine` DATE NOT NULL,
  PRIMARY KEY (`nome`, `matricola`, `dataInizio`, `dataFine`),
  INDEX `fk_Personale_has_Siti_Siti1_idx` (`nome` ASC) VISIBLE,
  INDEX `fk_Personale_has_Siti_Personale1_idx` (`matricola` ASC) VISIBLE,
  CONSTRAINT `fk_Personale_has_Siti_Personale1`
    FOREIGN KEY (`matricola`)
    REFERENCES `parco_archeologico`.`Personale` (`matricola`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Personale_has_Siti_Siti1`
    FOREIGN KEY (`nome`)
    REFERENCES `parco_archeologico`.`Siti` (`nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Assegnate`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Assegnate` (
  `codPercorso` INT NOT NULL,
  `matricola` INT NOT NULL,
  PRIMARY KEY (`codPercorso`, `matricola`),
  INDEX `fk_Percorsi_has_Personale_Personale1_idx` (`matricola` ASC) VISIBLE,
  INDEX `fk_Percorsi_has_Personale_Percorsi1_idx` (`codPercorso` ASC) VISIBLE,
  CONSTRAINT `fk_Percorsi_has_Personale_Percorsi1`
    FOREIGN KEY (`codPercorso`)
    REFERENCES `parco_archeologico`.`Percorsi` (`codPercorso`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Percorsi_has_Personale_Personale1`
    FOREIGN KEY (`matricola`)
    REFERENCES `parco_archeologico`.`Personale` (`matricola`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Spettacoli`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Spettacoli` (
  `codSpettacolo` INT NOT NULL AUTO_INCREMENT,
  `dataSpettacolo` DATE NOT NULL,
  `descrizione` TINYTEXT NULL,
  `compagnia` VARCHAR(20) NOT NULL,
  `direttore` VARCHAR(20) NULL,
  `durata` TINYINT(0) NOT NULL,
  `titolo` TINYTEXT NOT NULL,
  `esibizioni` TINYINT(0) NULL,
  `nome` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`codSpettacolo`),
  INDEX `fk_Spettacoli_Siti1_idx` (`nome` ASC) VISIBLE,
  CONSTRAINT `fk_Spettacoli_Siti1`
    FOREIGN KEY (`nome`)
    REFERENCES `parco_archeologico`.`Siti` (`nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Mostre`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Mostre` (
  `codMostra` INT NOT NULL AUTO_INCREMENT,
  `dataMostra` DATE NOT NULL,
  `descrizione` TINYTEXT NOT NULL,
  `direttore` VARCHAR(20) NOT NULL,
  `durata` TINYINT(0) NOT NULL,
  `titolo` TINYTEXT NOT NULL,
  `epoca` SMALLINT(0) NULL,
  `nome` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`codMostra`),
  INDEX `fk_Mostre_Siti1_idx` (`nome` ASC) VISIBLE,
  CONSTRAINT `fk_Mostre_Siti1`
    FOREIGN KEY (`nome`)
    REFERENCES `parco_archeologico`.`Siti` (`nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Esibisce`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Esibisce` (
  `codOggetto` INT NOT NULL,
  `codMostra` INT NOT NULL,
  PRIMARY KEY (`codOggetto`, `codMostra`),
  INDEX `fk_Mostre_has_Oggetti_Oggetti1_idx` (`codOggetto` ASC) VISIBLE,
  INDEX `fk_Mostre_has_Oggetti_Mostre1_idx` (`codMostra` ASC) VISIBLE,
  CONSTRAINT `fk_Mostre_has_Oggetti_Mostre1`
    FOREIGN KEY (`codMostra`)
    REFERENCES `parco_archeologico`.`Mostre` (`codMostra`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Mostre_has_Oggetti_Oggetti1`
    FOREIGN KEY (`codOggetto`)
    REFERENCES `parco_archeologico`.`Oggetti` (`codOggetto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `parco_archeologico`.`Include`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Include` (
  `codPercorso` INT NOT NULL,
  `nome` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`codPercorso`, `nome`),
  INDEX `fk_Percorsi_has_Case_Case1_idx` (`nome` ASC) VISIBLE,
  INDEX `fk_Percorsi_has_Case_Percorsi1_idx` (`codPercorso` ASC) VISIBLE,
  CONSTRAINT `fk_Percorsi_has_Case_Percorsi1`
    FOREIGN KEY (`codPercorso`)
    REFERENCES `parco_archeologico`.`Percorsi` (`codPercorso`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Percorsi_has_Case_Case1`
    FOREIGN KEY (`nome`)
    REFERENCES `parco_archeologico`.`Case` (`nome`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

USE `parco_archeologico` ;

-- -----------------------------------------------------
-- Placeholder table for view `parco_archeologico`.`Prenotazioni`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Prenotazioni` (`codCliente` INT, `nome` INT, `cognome` INT, `genere` INT, `nazionalità` INT, `dataNascita` INT, `email` INT, `password` INT, `dataBiglietto` INT, `oraInizio` INT, `oraFine` INT, `Sito` INT, `Offerta` INT, `Modalità` INT, `Costo` INT);

-- -----------------------------------------------------
-- Placeholder table for view `parco_archeologico`.`Impieghi`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Impieghi` (`matricola` INT, `nome` INT, `cognome` INT, `email` INT, `titoloDiStudio` INT, `telefono` INT, `residenza` INT, `specializzazione` INT, `'nome sito'` INT, `dataInizio` INT, `dataFine` INT);

-- -----------------------------------------------------
-- Placeholder table for view `parco_archeologico`.`Eventi`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `parco_archeologico`.`Eventi` (`titolo` INT, `dataSpettacolo` INT, `descrizione` INT);

-- -----------------------------------------------------
-- View `parco_archeologico`.`Prenotazioni`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `parco_archeologico`.`Prenotazioni`;
USE `parco_archeologico`;
CREATE  OR REPLACE VIEW `Prenotazioni` AS
SELECT C.*, B.dataBiglietto, F.oraInizio, F.oraFine, F.nome AS Sito, O.nome AS Offerta, V.nome AS Modalità, B.prezzo+O.prezzo+V.prezzo as Costo
FROM Clienti C, Biglietti B, Fasce F, Offerte O, Visite V
WHERE C.codCliente=B.codCliente AND B.codFascia=F.codFascia AND B.codOfferta=O.codOfferta AND B.codVisita=V.codVisita;

-- -----------------------------------------------------
-- View `parco_archeologico`.`Impieghi`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `parco_archeologico`.`Impieghi`;
USE `parco_archeologico`;
CREATE  OR REPLACE VIEW `Impieghi` AS
SELECT P.*, L.nome as 'nome sito', L.dataInizio, L.dataFine
FROM Personale P, Lavora L
WHERE P.matricola = L.matricola;

-- -----------------------------------------------------
-- View `parco_archeologico`.`Eventi`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `parco_archeologico`.`Eventi`;
USE `parco_archeologico`;
CREATE  OR REPLACE VIEW `Eventi` AS
SELECT titolo, dataSpettacolo, descrizione FROM Spettacoli
UNION
SELECT titolo, dataMostra, descrizione FROM Mostre M;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
USE `parco_archeologico`;

DELIMITER $$
USE `parco_archeologico`$$
CREATE DEFINER = CURRENT_USER TRIGGER `parco_archeologico`.`Clienti_BEFORE_INSERT` BEFORE INSERT ON `Clienti` FOR EACH ROW
BEGIN
SET NEW.nome = UPPER(NEW.nome);
SET NEW.cognome = UPPER(NEW.cognome);
END$$

USE `parco_archeologico`$$
CREATE DEFINER = CURRENT_USER TRIGGER `parco_archeologico`.`Biglietti_BEFORE_INSERT` BEFORE INSERT ON `Biglietti` FOR EACH ROW
BEGIN

IF ( NEW.codPercorso IS NULL AND NEW.codVisita IN (SELECT codVisita FROM Visite WHERE nome='Visita Guidata' OR nome='Audioguida') )
THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La visita non può essere relativa ad un percorso.';
END IF;
#ELSE IF non funzionava (controllando)
IF ( NEW.codPercorso IS NOT NULL AND NEW.codVisita IN (SELECT codVisita FROM Visite WHERE nome='Ingresso Libero'))
THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La visita deve comprendere un percorso.';
END IF;

#Gestione afflusso turistico (funziona)
IF ( (SELECT sum(B.quantità) AS numVisitatori
 FROM Biglietti B WHERE B.codFascia=NEW.codFascia and B.dataBiglietto=NEW.dataBiglietto) + NEW.quantità > 
 (SELECT DISTINCT S.limite FROM Biglietti B, Fasce F, Siti S
 WHERE B.codFascia = F.codFascia AND B.codFascia = NEW.codFascia AND F.nome=S.nome) )
 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Fascia oraria piena.';
END IF;

#Variazione prezzo concomitanza eventi (funziona)
IF ( NEW.dataBiglietto IN (SELECT dataSpettacolo FROM Spettacoli UNION SELECT dataMostra FROM Mostre) )
THEN SET NEW.prezzo=+5;
END IF;

#Riduzione costo (funziona)
IF ( SELECT FLOOR(DATEDIFF( NOW(), (SELECT dataNascita FROM Clienti WHERE NEW.codCliente=codCliente) ) / 365.25) BETWEEN 18 AND 25)
THEN SET NEW.prezzo=-2;
END IF;

# Mancano ulteriori regole per non permettere l'inserimento di tuple in biglietti che presentano incongruenze tra i valori specificati nelle chiavi esterne
# Ossia regole per far corrispondere le chiavi esterne di percorsi, fascia e offerte al sito scelto per la visita
# Cosa che può e verrà anche gestita lato server, e che per motivi di tempo non implementiamo, (un layer di consistenza in meno)

END$$

USE `parco_archeologico`$$
CREATE DEFINER = CURRENT_USER TRIGGER `parco_archeologico`.`Report_BEFORE_INSERT` BEFORE INSERT ON `Report` FOR EACH ROW
BEGIN
IF ( NEW.matricola NOT IN (SELECT matricola FROM Personale WHERE specializzazione = 'Archeologo') )
THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La matricola selezionata non è un archeologo.';
    END IF;
END$$

USE `parco_archeologico`$$
CREATE DEFINER = CURRENT_USER TRIGGER `parco_archeologico`.`Report_BEFORE_UPDATE` BEFORE UPDATE ON `Report` FOR EACH ROW
BEGIN
IF ( NEW.matricola NOT IN (SELECT matricola FROM Personale WHERE specializzazione = 'Archeologo') )
THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La matricola selezionata non è un archeologo.';
    END IF;
END$$

USE `parco_archeologico`$$
CREATE DEFINER = CURRENT_USER TRIGGER `parco_archeologico`.`Assegnate_BEFORE_INSERT` BEFORE INSERT ON `Assegnate` FOR EACH ROW
BEGIN
IF (NEW.matricola NOT IN (SELECT matricola FROM Personale WHERE specializzazione = 'Guida Turistica') )
THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La matricola selezionata non è una guida.';
    END IF;
END$$

USE `parco_archeologico`$$
CREATE DEFINER = CURRENT_USER TRIGGER `parco_archeologico`.`Assegnate_BEFORE_UPDATE` BEFORE UPDATE ON `Assegnate` FOR EACH ROW
BEGIN
IF (NEW.matricola NOT IN (SELECT matricola FROM Personale WHERE specializzazione = 'Guida Turistica') )
THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La matricola selezionata non è una guida turistica.';
    END IF;
END$$


DELIMITER ;
