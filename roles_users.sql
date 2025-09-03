#Ruoli e utenti del DBMS

#Ruoli
CREATE ROLE 'Manager Parco Archeologico';
CREATE ROLE 'Recruiter Parco Archeologico';
CREATE ROLE 'Tecnico Parco Archeologico';
CREATE ROLE 'Direttore Parco Archeologico';
CREATE ROLE 'Controllore Parco Archeologico';

#Privilegi ai ruoli
GRANT ALL ON parco_archeologico.* TO 'Manager Parco Archeologico' WITH GRANT OPTION;

# The MySQL GRANT syntax only permits one object in the priv_level position
GRANT SELECT, UPDATE, DELETE, INSERT ON parco_archeologico.Personale TO 'Recruiter Parco Archeologico';
GRANT SELECT, UPDATE, DELETE, INSERT ON parco_archeologico.Lavora TO 'Recruiter Parco Archeologico';
GRANT SELECT, UPDATE, DELETE, INSERT ON parco_archeologico.Report TO 'Recruiter Parco Archeologico';
GRANT SELECT, UPDATE, DELETE, INSERT ON parco_archeologico.Assegnate TO 'Recruiter Parco Archeologico';

# Operazione di DELETE non sarà comunque permessa per via del NO ACTION, questo perché si vuole tenere traccia dei dati e non perdere informazioni utili ai fini pratici e di statistica
# *NO ACTION: A keyword from standard SQL. In MySQL, equivalent to RESTRICT. The MySQL Server rejects the delete or update operation for the parent table if there is a related foreign key value in the referenced table.

GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Spettacoli TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Mostre TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Esibisce TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Oggetti TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Visite TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Fasce TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Offerte TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Percorsi TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Include TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.`Case` TO 'Tecnico Parco Archeologico';
GRANT SELECT, UPDATE, INSERT ON parco_archeologico.Regioni TO 'Tecnico Parco Archeologico';

GRANT SELECT ON parco_archeologico.* TO 'Direttore Parco Archeologico';

GRANT SELECT ON parco_archeologico.Prenotazioni TO 'Controllore Parco Archeologico'; #vista

#Utenti
CREATE USER 'manager_parco'@'192.168.1.2' IDENTIFIED BY 'password0';

CREATE USER 'recruiter_pompei'@'localhost' IDENTIFIED BY 'password1';
CREATE USER 'recruiter_oplontis'@'localhost' IDENTIFIED BY 'password2';
CREATE USER 'recruiter_villeDiStabia'@'localhost' IDENTIFIED BY 'password3';

CREATE USER 'tecnico_pompei'@'localhost' IDENTIFIED BY 'password4';
CREATE USER 'tecnico_oplontis'@'localhost' IDENTIFIED BY 'password5';
CREATE USER 'tecnico_villeDiStabia'@'localhost' IDENTIFIED BY 'password6';

CREATE USER 'direttore_parco'@'localhost' IDENTIFIED BY 'password7';

CREATE USER 'controllore_parco'@'localhost' IDENTIFIED BY 'password8';

#Permessi
GRANT 'Manager Parco Archeologico' TO 'manager_parco'@'192.168.1.2';
GRANT 'Recruiter Parco Archeologico' TO 'recruiter_oplontis'@'localhost';
GRANT 'Recruiter Parco Archeologico' TO 'recruiter_pompei'@'localhost';
GRANT 'Recruiter Parco Archeologico' TO 'recruiter_villeDiStabia'@'localhost';
GRANT 'Tecnico Parco Archeologico' TO 'tecnico_pompei'@'localhost';
GRANT 'Tecnico Parco Archeologico' TO 'tecnico_oplontis'@'localhost';
GRANT 'Tecnico Parco Archeologico' TO 'tecnico_villeDiStabia'@'localhost';
GRANT 'Direttore Parco Archeologico' TO 'direttore_parco'@'localhost';
GRANT 'Controllore Parco Archeologico' TO 'controllore_parco'@'localhost';
