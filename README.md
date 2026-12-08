# Italian procedural deadlines in Lean

Prototipo di ricerca, **non un calcolatore di scadenze legali**. Modella soltanto il rinvio in avanti per atti processuali civili fuori udienza, quando l'applicabilità dei commi 4 e 5 dell'art. 155 c.p.c. è già stata confermata. La data nominale viene da fuori.

**Demo.** Venerdì festivo → sabato → domenica festiva → lunedì non festivo. L'algoritmo restituisce l'offset 3 dalla data nominale, non si ferma a sabato. È un caso illustrativo ispirato alla massima di Cass. civ. n. 20509/2025, non una ricostruzione delle date della controversia.

[Specifica in italiano e domande per il revisore](docs/spec.md) · [Codice e teoremi](Deadline.lean) · [Dieci esempi verificati da Lean](DeadlineTests.lean)

## Riprodurre

Con Elan installato (il file `lean-toolchain` fissa la versione; nessuna dipendenza esterna a Lean/Std):

```sh
lake build
bash scripts/check-axioms.sh
```

Per esaminare il lavoro, cominciare da `docs/spec.md`. Il teorema `adjust_ok_iff` caratterizza l'esito positivo: ambito confermato, giorno ammissibile e nessun giorno ammissibile precedente. `exhausted_iff` caratterizza il caso di calendario esaurito. Lean non certifica l'interpretazione giuridica, il calendario o la data nominale.
