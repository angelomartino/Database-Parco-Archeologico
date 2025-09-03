use parco_archeologico;

insert into Siti values
('Pompei', 'Ciro Esposito', 500),
('Oplontis', 'Pasquale Di Maio', 80) , 
('Ville di Stabia', 'Antonio Lombardi', 100);

insert into Spettacoli values
(1, '2021-05-02', 'Il signor Roberto de Giglio leggerà uno dei più importanti passi degli scritti di Aristotele tra i reperti', 'Arte&Essenza', 'Roberto de Giglio', 1, 'Ricordi da Aristotele', 1, 'Ville di Stabia'),
(2, '2021-08-04', 'Una giornata dedicata alla spiegazione dei passatempi delle antiche civiltà', 'Al fil da Fer', 'Valentina Torquato', 2, 'Vita quotidiana di Ieri', 3, 'Pompei'),
(3, '2022-02-03', 'Una spiegazione dettagliata degli ultimi reperti trovati dagli archeologi italiani nell*antica Grecia', 'Accademia Zoser',  'Paola Marciano', 1, 'Ritrovamenti dalla Grecia', 5, 'Oplontis'),
(4, '2022-06-03', 'Una interpretazione teatrale dell*Odissea', 'Gruppo Albatro', 'Giorgio Visoni', 2, 'Odissea', 1, 'Ville di Stabia'),
(5, '2021-05-02', 'Le ballerine della Scala di Milano si esibiranno in una interpretazione dell*Eneide', 'Kaleidos', 'Nancy Doremo', 3, 'Eneide danzante', 1, 'Pompei');

insert into Mostre values
(1, '2022-01-01', 'Mostra del nuovo anno', 'Francesco Rossi', 3, 'Primo dell"anno nella storia', 1000, 'Pompei'),
(2, '2022-03-04', 'Esposizione di fotografie di resti sparsi nella regione Campania', 'Marco Zagato', 2, 'Campania nel passato', 900, 'Oplontis'),
(3, '2021-09-17', 'Una mostra specifica sui resti della famosa Paestum', 'Ilaria Brontoni', 5, 'La nostra Paestum', 703, 'Ville di Stabia'),
(4, '2021-12-20', 'Un giro tra i reperti e decori natalizi', 'Giovanni Salemme', 1, 'Natale al Parco', 500, 'Pompei'),
(5, '2021-10-22', 'Una mostra dei resti della vita quotidiana delle antiche popolazioni del 700 a.C che popolavano queste terre', 'Simone Zingetto', 2, 'a.C , il ritorno', 700, 'Ville di Stabia');

insert into Oggetti values
(1, 1000, 'Vaso', 'Oggetto decorativo utilizzato per migliorare l*aspetto della casa', 'Napoli'),
(2, 900, 'Capitello', 'Ornamento utilizzato per decorare le colonne che sostenevano le strutture', 'Paestum'),
(3, 2021, 'Fotografia', 'Attraverso queste foto, il fotografa documenta gli spettatori delle nuove scoperte', 'Caserta'),
(4, 710, 'Ruota con filo', 'Gioco utilizzato dai bambini di ieri per divertirsi nel tempo libero', 'Roma'),
(5, 700, 'Utensile da cucina', 'Strumento utilizzato per preparare il cibo', 'Napoli'),
(6, 500, 'Ruota per pressare', 'Una ruota utilizzata per appiattire pietre per crearne dei gioielli', 'Torino'),
(7, 720, 'Frammento di muro', 'Un frammento di uno dei primi muri di Paestum', 'Paestum');

insert into Esibisce values
(1, 1),
(2, 3),
(2, 2),
(4, 5),
(5, 5),
(7, 4),
(7, 3),
(3, 2),
(5, 1);

insert into Clienti values
(1, 'Francesco', 'Rossi', 'M', 'Italia', '1999-04-2', 'francesco1@gmail.com', '2E8ACA556701C0FF1293250D48994D16672CA5E0DACA7B56EF7E412BA48CF90C'),  
(2, 'Mario', 'De Santis', 'M', 'Norvegia', '2001-05-16', 'mariorossi1@hotmail.com', '2E8ACA556701C0FF1293250D48994FD6672CA5E0DACA7B56EF7E412BA48CF90C'),
(3, 'Alessia', 'Rotondi', 'F', 'Germania', '2000-12-13', 'alessiarotondi@libero.it', '2E8ACA556701C0FF12AS250D48994D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(4, 'Ilaria', 'Venditti', 'F', 'Francia', '2000-8-7', 'iariavenditti@hotmail.com', '2E8ACA556701C0FF1293250D48994D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(5, 'Piero', 'Marchetti', 'M', 'Spagna', '1947-12-23', 'piero@gmail.com', '2E8ACA556701C0FF1293250D4899QW16672CA5E0DACA7B56EF7E412BA48CF90C'),
(6, 'Ursula', 'Gianpieri', 'F', 'Lussemburgo', '1967-03-30', 'ursula88@hotmail.com', '2E8ACA556701C0FF1293232D48994D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(7, 'Angela', 'Medici', 'F', 'Germania', '1960-07-23', 'angelamedici@gmail.com', '2E8ACA556701C0FF1293250D48994D16567CA5E0DACA7B56EF7E412BA48CF90C'),
(8, 'Emmanuel', 'Miguel', 'M', 'Francia', '1975-04-12', 'emmanuelmiguel@yahoo.com', '2E8ACA556701C0FF1293250D48954D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(9, 'Mirco', 'Del Vecchio', 'M', 'Russia', '1960-09-12', 'mircodv90@comandoio.com', '2E8ACA556701C0FF1293320D48994D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(10, 'Federica', 'Mastrangeli', 'F', 'Norvegia', '1980-08-15', 'fede@yahoo.com', '2E8ACA556701C0FF1293250D48996716672CA5E0DACA7B56EF7E412BA48CF90C'),
(11, 'Herminia', 'Diaz', 'F', 'Brasile', '2000-04-23', 'herminiadiaz@gmail.com', '2E8ACA556701C0FF1293258948994D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(12, 'Joe', 'Streep', 'M', 'Stati Uniti', '1945-02-05', 'joest@gmail.com', '2E8ACA556701C0FF1293250D48004D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(13, 'Chiara', 'Ferri', 'F', 'Svizzera', '1990-08-08', 'ferrchia90@gmail.com', '2E8ACA556701C0FF1293250D41294D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(14, 'Giulia', 'Flori', 'F', 'Spagna', '1993-09-24', 'giuliaflori@libero.it', '2E8ACA556701C0FF1293250D48394D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(15, 'Umberto', 'Spagni', 'M', 'Italia', '1381-05-05', 'umbegni@gmail.com', '2E8ACA556701C0FF1293250D48994D12372CA5E0DACA7B56EF7E412BA48CF90C'),
(16, 'Antonio', 'Merli', 'M', 'Francia', '1769-09-17', 'antomrl@gmail.com', '2E8ACA556701C0FF1293250D43294D16672CA5E0DACA7B56EF7E412BA48CF90C'),
(17, 'Antonino', 'Tomasello', 'M', 'Italia', '1955-12-04', 'antonino.tom@gmail.com', '2E8ACA556701C0451293250D48994D16672CA5E0DACA7B56EF7E412BA48CF90C');

insert into Fasce values
(1, '09:00', '09:30', 'Oplontis'),
(2, '09:30', '10:00', 'Oplontis'),
(3, '10:00', '10:30', 'Oplontis'),
(4, '10:30', '11:00', 'Oplontis'),
(5, '11:00', '11:30', 'Oplontis'),
(6, '11:30', '12:00', 'Oplontis'),
(7, '12:00', '12:30', 'Oplontis'),
(8, '12:30', '13:00', 'Oplontis'),
(9, '09:00', '09:15', 'Pompei'),
(10, '09:15', '09:30', 'Pompei'),
(11, '09:30', '09:45', 'Pompei'),
(12, '09:45', '10:00', 'Pompei'),
(13, '10:00', '10:15', 'Pompei'), 
(14, '10:15', '10:30', 'Pompei'),
(15, '10:30', '10:45', 'Pompei'),
(16, '10:45', '11:00', 'Pompei'),
(17, '11:00', '11:15', 'Pompei'),
(18, '11:15', '11:30', 'Pompei'),
(19, '11:30', '11:45', 'Pompei'),
(20, '11:45', '12:00', 'Pompei'),
(21, '12:00', '12:15', 'Pompei'),
(22, '12:15', '12:30', 'Pompei'),
(23, '12:30', '12:45', 'Pompei'),
(24, '12:45', '13:00', 'Pompei'),
(25, '09:00', '09:30', 'Ville di Stabia'),
(26, '09:30', '10:00', 'Ville di Stabia'),
(27, '10:00', '10:30', 'Ville di Stabia'),
(28, '10:30', '11:00', 'Ville di Stabia'),
(29, '11:00', '11:30', 'Ville di Stabia'),
(30, '11:30', '12:00', 'Ville di Stabia'),
(31, '12:00', '12:30', 'Ville di Stabia'),
(32, '12:30', '13:00', 'Ville di Stabia');

insert into Visite values
(1, 'Visita Guidata', 5),
(2, 'Ingresso Libero', 0),
(3, 'Audioguida', 3);

insert into Offerte values
(1, 'Pompei per Tutti', 15, 'Pompei'),
(2, 'Pacco Famiglia', 20, 'Pompei'),
(3, 'Pompei 365', 100, 'Pompei'),
(4, 'Ingresso singolo', 10, 'Pompei'),
(5, 'Oplontis per Tutti', 10, 'Oplontis'),
(6, 'Pacco Famiglia', 15, 'Oplontis'),
(7, 'Oplontis 365', 80, 'Oplontis'),
(8, 'Ingresso singolo', 8, 'Oplontis'),
(9, 'Ville di Stabia per Tutti', 5, 'Ville di Stabia'),
(10, 'Pacco Famiglia', 10, 'Ville di Stabia'),
(11, 'Ville di Stabia 365', 50, 'Ville di Stabia'),
(12, 'Ingresso singolo', 7, 'Ville di Stabia');

insert into Percorsi values
(1, 'Porta Marina', 'Piazza Esedra', 4000, true),
(2, 'Porta Marina', 'Villa dei Misteri', 5000, false),
(3, 'Piazza Esedra', 'Piazza Esedra', 6500, true),
(4, 'Porta Marina', 'Piazza Anfiteatro', 8000, false);

insert into Biglietti values
(1, DEFAULT, '2021-04-12', 10, 3, 12, 1, 3, 2),
(2, DEFAULT, '2021-12-03', 5, 6, 7, 32, 3, 4),
(3, DEFAULT, '2021-05-05', 3, 17, 2, 23, 2, NULL),
(4, DEFAULT, '2021-06-23', 1, 15, 10, 24, 1, 3),
(5, DEFAULT, '2021-09-04', 30, 10, 1, 5, 2, NULL),
(6, DEFAULT, '2021-10-09', 22, 11, 3, 16, 1, 2),
(7, DEFAULT, '2021-12-09', 8, 5, 7, 17, 3, 4),
(8, DEFAULT, '2021-07-13', 5, 4, 6, 8, 3, 3),
(9, DEFAULT, '2021-01-10', 15, 2, 9, 19, 2, NULL),
(10, DEFAULT, '2021-05-25', 19, 7, 6, 10, 1, 2),
(11, DEFAULT, '2021-06-08', 1, 12, 11, 11, 2, NULL),
(12, DEFAULT, '2021-07-15', 3, 9, 5, 12, 3, 4),
(13, DEFAULT, '2021-03-27', 2, 14, 8, 13, 2, NULL),
(14, DEFAULT, '2021-08-02', 12, 16, 1, 14, 1, 2),
(15, DEFAULT, '2021-02-16', 45, 1, 9, 15, 1, 3),
(16, DEFAULT, '2021-02-28', 4, 8, 3, 16, 2, NULL),
(17, DEFAULT, '2021-04-14', 10, 13, 4, 17, 1, 1);

insert into Personale values
(1, 'Lucia', 'Dorio', 'lucia.dorio@gmail.it', 'Laurea triennale Lingue e Letteratura', 3478386546, 'Sabaudia', 'Archeologo'),
(2, 'Marco', 'Sabbatino', 'marco.sabbatino@libero.it', 'Laurea magistrale Arte Contemporanea', 3456237812, 'Napoli', 'Archeologo'),
(3, 'Rita', 'Nulleri', 'rita.nulleri@gmail.com', 'Laurea triennale Scienza del Turismo', 3562314009, 'Roma', 'Guida Turistica'),
(4, 'Tonino', 'D*Auria', 'tonio.dauria@gmail.com', 'Diploma ITS Ragioneria', 3478342556, 'Formia', 'Vigilanza'),
(5, 'Vittorio', 'Martelli', 'vittorio.martelli@libero.it', 'Diploma IFP Professionale', 3245388723 , 'Milano', 'Controllore'),
(6, 'Romeo', 'Amadori', 'romeo.amadori@tiscali.it', 'Diploma Liceo Linguistico', 3278934477 , 'Torino', 'Guida Turistica'),
(7, 'Sara', 'Cobello', 'sara.cobello@libero.it', 'Laurea magistrale Lingue Occidentali', 3478932764, 'Milano',  'Guida Turistica'),
(8, 'Pamela', 'Rossi', 'pamela.rossi@gmail.com', 'Diploma ITS Ragioneria', 3247582345 , 'Venezia', 'Controllore'),
(9, 'Lavinia', 'Prati', 'laviniaprati@libero.com', 'Laurea magistrale in beni culturali', 3456754234, 'Novara', 'Archeologo'),
(10, 'Armando', 'Ruggeri', 'armadino@gmail.com', 'Diploma ITIS Ragioneria', 3885645345, 'Castelliri', 'Controllore'),
(11, 'Andrea', 'Camilli', 'andreucc@hotmail.it', 'Diploma Istituto tecnico', 3668976543, 'Molfetta', 'Controllore'),
(12, 'Joey', 'Tribbiani', 'joeytribbiani@gmail.com', 'Diploma di liceo scientifico', 3345876123, 'Pisa', 'Vigilanza'),
(13, 'Monica', 'Geller', 'monicageller@libero.com', 'Laurea Magistrale in Lingue Orientali', 32589767821, 'Ferrara', 'Guida Turistica'),
(14, 'Chandler', 'Bing', 'cheandlerbing@hotmail.it', 'Diploma liceo artistico', 33456578987, 'Norcia', 'Vigilanza'),
(15, 'Rachel', 'Green', 'rachelgreen@gmail.com', 'Diploma di liceo scientifico', 3345123452, 'Pescara', 'Vigilanza');

insert into Lavora values
('Pompei', 1, '2011-04-14', '2021-09-21'),
('Pompei', 3, '2015-04-14', '2021-05-31'),
('Pompei', 4, '2004-12-30', '2021-12-05'),
('Pompei', 5, '2012-06-15', '2021-02-18'),
('Pompei', 6, '2015-07-16', '2021-06-24'),
('Pompei', 8, '2017-08-31', '2021-04-26'),
('Pompei', 12, '2019-10-01', '2021-02-18'),
('Oplontis', 2, '2019-10-01', '2021-09-21'),
('Oplontis', 7, '2015-07-16', '2021-07-17'),
('Oplontis', 10, '2004-12-30', '2021-05-31'),
('Oplontis', 14, '2011-04-14', '2021-12-05'),
('Ville di Stabia', 9, '2011-04-14', '2021-04-26'),
('Ville di Stabia', 11, '2019-10-01', '2021-12-05'),
('Ville di Stabia', 13, '2017-08-31', '2021-09-21'),
('Ville di Stabia', 15, '2012-06-15', '2021-06-24');

insert into Report values
(1, '2021-02-13', 'report1.pdf', 'Report sulle condizioni dei reperti relativi agli anni antecedenti al 500 a.C', 2),
(2, '2021-04-02', 'report2.pdf', 'Report sulle novità degli scavi effettuati dal mese di gennaio a marzo', 9),
(3, '2021-05-22', 'report3.pdf', 'Report sulle scoperte degli scavi effettuati nel mese di aprile, con previsioni per i prossimi scavi', 1),
(4, '2021-01-23', 'report4.pdf', 'Resoconto dei possibili cambiamenti negli scavi effettuati nel 2020', 2);

insert into Assegnate values
(1, 3),
(2, 6),
(3, 3),
(4, 7);

insert into Regioni values
(1, 'Pompei', 2000, 2, 1),
(2, 'Pompei', 3487, 3, 3),
(3, 'Pompei', 4563, 1, 5),
(4, 'Pompei', 3422, 0, 3),
(5, 'Pompei', 2435, 5, 0),
(6, 'Pompei', 1765, 2, 2),
(7, 'Pompei', 4369, 1, 2),
(1, 'Oplontis', 1289, 0, 1),
(2, 'Oplontis', 774, 2, 3),
(3, 'Oplontis', 956, 0, 1),
(1, 'Ville di Stabia', 1700, 2, 2),
(2, 'Ville di Stabia', 2000, 1, 0),
(3, 'Ville di Stabia', 879, 0, 2),
(4, 'Ville di Stabia', 1456, 1, 0),
(5, 'Ville di Stabia', 1645, 2, 3);

insert into `Case` values
('Casa degli Amanti', 'aperta', 200, 'Pompei', 1),
('Anfiteatro', 'aperta', 842, 'Pompei', 2),
('Casa del Giardino di Ercole', 'chiusa', 231.5, 'Pompei', 2),
('Necropoli di Porta Nola', 'chiusa', 212, 'Pompei', 3),
('Caserma dei Gladiatori', 'chiusa', 341, 'Pompei', 4),
('Casa di Leda e il Cigno', 'aperta', 188, 'Pompei', 4),
('Casa del Principe di Napoli', 'aperta', 346, 'Pompei', 5),
('Casa di Apollo', 'aperta', 443, 'Pompei', 5),
('Villa di Diomede', 'aperta', 342, 'Pompei', 6),
('Porta Marina e cinta muraria', 'aperta', 367, 'Pompei', 7),
('Macellum', 'aperta', 511, 'Pompei', 7),
('Casa di Poppea', 'aperta', 333, 'Oplontis', 1),
('Villa Imperiale', 'chiusa', 680, 'Oplontis', 1),
('Teatro piccolo-Odeion', 'aperta', 333, 'Oplontis', 2),
('Orto Botanico', 'aperta', 245, 'Oplontis', 3),
('Villa Arianna', 'chiusa', 232, 'Ville di Stabia', 1),
('Villa San Marco', 'chiusa', 332, 'Ville di Stabia', 2),
('Casa del Frutteto', 'aperta', 189, 'Ville di Stabia', 3),
('Tempio di Iside', 'aperta', 453, 'Ville di Stabia', 3),
('Santuario di Venere', 'chiusa', 345, 'Ville di Stabia', 4),
('Casa della Regina Carolina', 'aperta', 290, 'Ville di Stabia', 4),
('Terme Centrali', 'chiusa', 400, 'Ville di Stabia', 5);

insert into Include values
(1, 'Casa di Leda e il Cigno'),
(1, 'Porta Marina e cinta muraria'),
(1, 'Casa di Apollo'),
(2, 'Villa di Diomede'),
(2, 'Anfiteatro'),
(2, 'Casa del Giardino di Ercole'),
(3, 'Casa del Principe di Napoli'),
(3, 'Casa degli Amanti'),
(3, 'Macellum'),
(4, 'Necropoli di Porta Nola'),
(4, 'Caserma dei Gladiatori'),
(1, 'Casa di Poppea'),
(2, 'Villa Imperiale'),
(3, 'Teatro piccolo-Odeion'),
(4, 'Orto Botanico'),
(1, 'Villa Arianna'),
(2, 'Villa San Marco'),
(2, 'Casa del Frutteto'),
(3, 'Casa della Regina Carolina'),
(3, 'Terme Centrali'),
(4, 'Tempio di Iside'),
(4, 'Santuario di Venere');




