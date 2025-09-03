# Parco Archeologico — Database (MySQL)

Schema relazionale, procedure e dati di esempio per la gestione di un Parco Archeologico.

## TL;DR
- **DB:** MySQL 8+
- **Schema:** `parco_archeologico`
- **Contenuti:** forward engineering, ruoli/utenti, procedure, query di esempio e dataset di inserimento.
- **Come provarlo:** applica gli script in ordine e lancia le query di esempio.

## Struttura
```
/forward_engineering.sql   # definizione tabelle e vincoli (da MySQL Workbench)
/insert_into.sql           # dati di esempio
/procedures.sql            # stored procedure / funzioni
/query.sql                 # query di verifica e report
/roles_users.sql           # utenti/ruoli e permessi
/schemi_parco_archeologico.pdf   # schema ER/relazionale (PDF)
/tesina_parco_archeologico_*.pdf # documentazione
```

## Setup rapido (Docker + MySQL)
```bash
# Avvia MySQL 8 su 127.0.0.1:3306 (password: root)
docker run --name mysql-parco -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -d mysql:8

# Attendi che sia pronto (30–60s), poi applica gli script nell'ordine
mysql -h 127.0.0.1 -uroot -proot < forward_engineering.sql
mysql -h 127.0.0.1 -uroot -proot < roles_users.sql
mysql -h 127.0.0.1 -uroot -proot < procedures.sql
mysql -h 127.0.0.1 -uroot -proot < insert_into.sql

# Esegui query di esempio
mysql -h 127.0.0.1 -uroot -proot < query.sql
```

## Tabelle principali
- `Assegnate` — PK: `codPercorso, matricola`
- `Biglietti` — PK: `codBiglietto`
- `Case` — PK: `nome`
- `Clienti` — PK: `codCliente`
- `Esibisce` — PK: `codOggetto, codMostra`
- `Fasce` — PK: `codFascia`
- `Include` — PK: `codPercorso, nome`
- `Lavora` — PK: `nome, matricola, dataInizio, dataFine`
- `Mostre` — PK: `codMostra`
- `Offerte` — PK: `codOfferta`
- `Oggetti` — PK: `codOggetto`
- `Percorsi` — PK: `codPercorso`
- `Personale` — PK: `matricola`
- `Regioni` — PK: `numero, nome`
- `Report` — PK: `codReport`
- `Siti` — PK: `nome`
- `Spettacoli` — PK: `codSpettacolo`
- `Visite` — PK: `codVisita`

> Vedi anche `schemi_parco_archeologico.pdf` per il modello ER/relazionale.

## Note su compatibilità
- Gli script sono generati/ottimizzati per **MySQL 8** (MySQL Workbench). Alcune opzioni potrebbero richiedere adattamenti per MariaDB o versioni diverse.
- Assicurati che **SQL_MODE** sia compatibile con i vincoli usati (vedi header di `forward_engineering.sql`).

## Qualità & CI
- Lint SQL consigliati: `sqlfluff` (dialect `mysql`), `sqlint`.
- Workflow CI (incluso in `.github/workflows/mysql-ci.yml`) che:
  1) avvia un servizio MySQL, 2) applica gli script, 3) verifica che le query vadano a buon fine.

## Roadmap
- [ ] Aggiungere test automatici per stored procedure (ad es. con `pytest-mysql` o bash assertions).
- [ ] Seed più ricco e dati realistici.
- [ ] Dump `mysqldump` post-seed per quick restore.
- [ ] Documentazione delle policy di permesso (`roles_users.sql`).

## Licenza
MIT
