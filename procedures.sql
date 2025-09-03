DELIMITER $$;

DROP procedure IF EXISTS Prenotazione;

CREATE PROCEDURE Prenotazione (nome VARCHAR(20), cognome VARCHAR(20), genere VARCHAR(1), nazionalità VARCHAR(20), dataNascita DATE, email VARCHAR(40),
prezzo TINYINT(0), dataBiglietto DATE, quantità TINYINT(0), fascia INT, visita INT, offerta INT, percorso INT)

BEGIN

DECLARE id INT;
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
END;

START TRANSACTION;

INSERT INTO Clienti values(DEFAULT, nome, cognome, genere, nazionalità, dataNascita, email);
SET id = (SELECT LAST_id());
INSERT INTO Biglietti values(DEFAULT, DEFAULT, dataBiglietto, quantità, id, offerta, fascia, visita, percorso);

COMMIT WORK;

END$$

DELIMITER ;
