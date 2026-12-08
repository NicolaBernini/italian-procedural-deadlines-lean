# Art. 155 c.p.c., commi 4 e 5: specifica del pilot

**Stato:** interpretazione di lavoro, da rivedere con un processualcivilista. Non usare per atti o termini reali.

## Fonti e traduzione operativa

- [Art. 155 c.p.c., testo consolidato (Ministero dell'Economia e delle Finanze)](https://def.finanze.it/DocTribFrontend/getAttoNormativoDetail.do?ACTION=getArticolo&codiceOrdinamento=0000000000001550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000&id=%7B57BBB567-1573-4FC0-BD87-BE4D68CB1B5F%7D): il comma 4 prevede il rinvio per la scadenza in giorno festivo; nel perimetro del comma 5, il rinvio vale anche se la scadenza cade di sabato. Non si presume che il sabato sia festivo.
- [Cass. civ., sez. III, 21 luglio 2025, n. 20509, massimario ufficiale, p. 205](https://www.cortedicassazione.it/resources/cms/documents/Rassegna_mensile_LUGLIOAGOSTO_2025__Settore_civile.pdf#page=205): la massima applica congiuntamente i due commi nel caso della scadenza in un venerdì festivo; il sabato successivo non chiude il rinvio. È la ragione per cui nel caso modellato si continua a scorrere e non si applica uno slittamento una sola volta.

## Contratto software

| Input o esito | Significato |
|---|---|
| Ambito confermato | Un umano ha già stabilito che il caso è un termine in avanti per un atto fuori udienza soggetto alla regola qui modellata. |
| Calendario | Lista finita di giorni consecutivi a partire dalla data nominale, inclusa. Due indicatori indipendenti per ogni giorno: festivo e sabato. Non saltare giorni ignoti: troncare il prefisso al primo giorno senza classificazione certa. |
| Successo | Offset minimo da zero la cui riga non è né festiva né sabato. Zero significa che la data nominale resta invariata. |
| Ambito non confermato | Nessun offset, anche se il primo giorno del calendario sarebbe ammissibile. |
| Calendario esaurito | Nessun offset se nel prefisso non compare un giorno ammissibile. Non implica che non esista una data oltre il prefisso. |

Esempio sintetico: `[venerdì festivo, sabato, domenica festiva, lunedì non festivo]` produce 3. Se anche il lunedì è festivo, un martedì non festivo produce 4; se il calendario si ferma a domenica, il risultato è un rifiuto. Sono esempi tecnici, non casi approvati da un giurista.

## Fuori ambito

Calcolo del termine nominale, termini a ritroso o altri regimi processuali, sospensione feriale, qualificazione dell'atto, fonte o completezza dei festivi, versionamento temporale della disciplina e orari di deposito. Il programma restituisce un offset su righe, non costruisce date civili e non può accertare che il chiamante abbia passato giorni consecutivi.

## Domande da rivedere

1. Il perimetro descritto e la lettura della massima colgono il caso che intendiamo modellare? Serve un'ulteriore condizione?
2. Quale caso limite del lavoro reale distingue meglio una regola corretta da una troppo larga?
3. Quali decisioni deve prendere il revisore prima che il software dia un risultato? Quale evidenza va conservata?
