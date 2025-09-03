use parco_archeologico;

#Query 1
select count(*) as NumClienti, sum(b.quantità) as PersonePresenti
from clienti c join biglietti b on (c.codCliente=b.codCliente)
where b.dataBiglietto= 
					(select dataSpettacolo
					from Spettacoli s
					where s.titolo='Vita quotidiana di Ieri');
                        
#Query 2
select f.oraInizio, f.oraFine, sum(b.quantità) as numPersone
from Biglietti b, Fasce f, Siti s
where b.codfascia=f.codfascia and f.nome=s.nome and s.nome='Pompei'
group by b.codfascia;

#Query 3
select c.nome, c.cognome, o.codOfferta
from clienti c, biglietti b, offerte o
where (c.codcliente=b.codcliente) and (b.codofferta=o.codofferta) and o.nome='Ingresso singolo'
order by c.nome, c.cognome;

#Query 4
select c.nome, c.cognome, sum(b.quantità) as NumPersone
from clienti c join biglietti b on (c.codCliente=b.codCliente)
group by b.codCliente
having count(*)>=2;

#Query 5
select p.matricola, p.nome, p.cognome, count(*) as NumReport
from report r join personale p on (r.matricola=p.matricola)
where p.specializzazione='archeologo'
group by p.matricola;

#Query 6
select p.nome, p.cognome, po.codPercorso
from personale p, percorsi po, assegnate a 
where p.matricola=a.matricola and a.codPercorso=po.codPercorso and p.specializzazione='guida turistica'
and po.lunghezza=
                  (select max(po2.lunghezza)
                  from  percorsi po2, assegnate a2
                  where po2.codPercorso=a2.codPercorso and a.matricola=a2.matricola);

#Query 7
select C.*
from Clienti C, Biglietti B, Offerte O
where C.codCliente=B.codCliente and B.codOFferta=O.codOfferta and O.nomeSito='Pompei'
AND C.codCliente NOT IN (select C.codCliente
						 from Clienti C, Biglietti B, Offerte O
						 where C.codCliente=B.codCliente and B.codOFferta=O.codOfferta and O.nomeSito='Oplontis');

#Query 8
select b.*
from Clienti c join Biglietti b on (c.codCliente=b.codCliente)
where c.nome='Antonino' and c.cognome='Tomasello';

#Query 9
create view contaBiglietti(nome, cognome, NumBiglietti) as
select c.nome as nome, c.cognome as cognome, count(*) as NumBiglietti
from clienti c, biglietti b
where c.codCliente=b.codCliente
group by b.codcliente;

select nome, cognome, NumBiglietti
from contaBiglietti
where NumBiglietti=(select max(NumBiglietti) from contaBiglietti);

#Query 10
select si.nome, sp.titolo
from Siti si join Spettacoli sp on (si.nome=sp.nome)
order by si.nome, sp.titolo;

#Query 11
SELECT * 
FROM Biglietti 
WHERE dataBiglietto='2021-04-14';

#Query 12
SELECT O.nome, O.prezzo, SUM(B.quantità) as NumPersone
FROM Offerte O, Biglietti B
WHERE O.codOfferta = B.codOfferta and O.nomeSito='Ville di Stabia'
GROUP BY B.codOfferta;

#Query 13
select v.nome, sum(b.quantità)
from Visite v, Biglietti b, Offerte o
where b.codVisita=v.codVisita and b.codOfferta=o.codOfferta and o.nomeSito='Oplontis'
group by b.codVisita;

#Query 14
select p.*, a.codpercorso
from Personale p, Lavora l, Assegnate a
where p.matricola=l.matricola and a.matricola=p.matricola and p.specializzazione='Guida Turistica' and l.nome='Pompei'
group by p.nome, p.cognome;

#Query 15
select P.matricola, P.nome, P.cognome
from Personale P, Lavora L
where P.matricola = L.matricola and P.specializzazione='Archeologo' and L.nome='Ville di Stabia';

#Query 16
select nome
from `case`
where nomeSito='Oplontis' and stato='aperta';

#Query 17
select distinct o.*
from Oggetti o, Esibisce e
where o.codoggetto=e.codoggetto and o.codoggetto in (
													select o1.codoggetto
                                                    from Oggetti o1, Esibisce e1
                                                    where o1.codoggetto=e1.codoggetto
                                                    group by e1.codOggetto
                                                    having count(*)>1
                                                    );

#Query 18
select p.matricola, p.nome, p.cognome
from Personale p, Assegnate a, Percorsi pe
where p.matricola=a.matricola and a.codpercorso=pe.codpercorso
group by matricola
having count(*)>1;

#Query 19
select m.codmostra, m.titolo, o.tipo, o.descrizione, o.luogoRitrovamento, min(o.anno)
from oggetti o, mostre m, esibisce e
where o.codOggetto=e.codOggetto and e.codMostra=m.codMostra
group by m.codmostra;

#Query 20
select b.codpercorso, sum(b.quantità) as NumPersone
from percorsi p, biglietti b, visite v
where p.codpercorso=b.codpercorso and b.codvisita=v.codvisita and v.nome='Audioguida' 
and b.databiglietto like '2021%'
group by b.codpercorso
having NumPersone >= all( 
							select sum(b1.quantità)
							from percorsi p1, biglietti b1, visite v1
							where p1.codpercorso=b1.codpercorso and b1.codvisita=v1.codvisita
							and v1.nome='Audioguida' and b1.databiglietto like '2021%'
							group by b1.codpercorso	);

#Query 21
select *
from Regioni
where babypoint=0 and picnic>=1;

#Query 22
(select s.nome, sp.titolo, sp.durata
from siti s join spettacoli sp on (s.nome=sp.nome)
where sp.durata>2)
union
(select s.nome, m.titolo, m.durata
from siti s join mostre m on (s.nome=m.nome)
where m.durata>2);

#Query 23
select codPercorso
from include
group by codPercorso
having count(*)>4;

#Query 24
select p.*, sum(DATEDIFF(l.dataFine, l.dataInizio)) as GiorniTotali
from lavora l join personale p on (l.matricola=p.matricola)
group by matricola
having GiorniTotali>= all (
					select sum(DATEDIFF(l1.dataFine, l1.dataInizio))
					from lavora l1
					group by matricola);

#Query 25
select p.*, sum(DATEDIFF(l.dataFine, l.dataInizio))/30 as MesiTotali
from lavora l join personale p on (l.matricola=p.matricola)
where p.specializzazione='Archeologo'
group by matricola
having MesiTotali<= 5;

#Query 26
select (sum(V.prezzo)+sum(B.prezzo)+sum(O.prezzo))*B.quantità AS totale
from Visite V, Biglietti B, Offerte O
where V.codVisita=B.codVisita and B.codOfferta=O.codOfferta and b.databiglietto like '2021-03-%';

#Query 27
create view guadagni(sito, totale) as 
select O.nomeSito, (sum(V.prezzo)+sum(B.prezzo)+sum(O.prezzo))*B.quantità AS totale
from Visite V, Biglietti B, Offerte O
where V.codVisita=B.codVisita and B.codOfferta=O.codOfferta
group by O.nomeSito;

select sito, MIN(guadagni.totale) as totale
from guadagni;

#Query 28
select *
from Report R, Personale P, Lavora L
where R.matricola=P.matricola and P.matricola=L.matricola
and R.dataReport between L.dataInizio and L.dataFine and L.nome='Pompei';

#Query 29
select S.*, sum(B.quantità) as visitatori
from Biglietti B join Spettacoli S on B.dataBiglietto = S.dataSpettacolo
where S.nome='Pompei'
group by S.dataSpettacolo having visitatori < 
( select avg(visitatori1) from (
								select sum(B1.quantità) as visitatori1
								from Biglietti B1 join Spettacoli S1 on B1.dataBiglietto = S1.dataSpettacolo
                                where S1.nome='Pompei'
								group by S1.dataSpettacolo
								) as A );
          
#Query 30
select P.*, sum(B.quantità) as visitatori
from Percorsi P, Biglietti B, Offerte O
where P.codPercorso=B.codPercorso and B.codOfferta=O.codOfferta and O.nomeSito='Pompei'
group by P.codPercorso having visitatori < 
( select avg(visitatori1) from (
								select sum(B1.quantità) as visitatori1
								from Percorsi P1, Biglietti B1, Offerte O1
								where P1.codPercorso=B1.codPercorso and B1.codOfferta=O1.codOfferta and O1.nomeSito='Pompei'
                                group by P1.codPercorso
								) as Z );