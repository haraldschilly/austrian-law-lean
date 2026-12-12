# Semantisches Review vom 12. Dezember 2026: Paket C (Issue #886): FLAG, Stichtag von `Kind.alter` und `anspruchImMonat`

Geprüft nach `AGENTS.md` (3 „Verbindliche Arbeitsweise“, Äquivalenz zum Gesetzestext, Ehrliche Ergebnistypen) und `.agents/skills/semantische-pruefung/SKILL.md`; Anforderungen: `paket/issues-881-893-empfehlungen.md`, Abschnitt #886 (Option 1). Gegenstand sind die **ungestagten** Änderungen im Arbeitsbaum auf `996b32e` (4 Dateien): `FLAG/Kalender` (neue Funktion `anspruchImMonat`, Satz `anspruchImMonat_wie_lebensalter_vormonatsende`, Beispiel `anspruchImMonat_erster_maerz`, neuer Absatz in „Befunde“, berichtigter Hinweis vor `lesarten_erster_maerz`), `FLAG/Familienbeihilfe` (Docstring von `Kind.alter`), `site/module.md`, `PLAN.md`.

Im Arbeitsbaum habe ich zusätzlich geändert (Prosa und Beweise, **keine Definition des Autors**): in `FLAG/Kalender` den Hilfssatz `le_erster_iff` und den Satz `anspruchImMonat_wie_lebensalter_monatserster` (Fund 2), ein Beispiel (`example`) für die übrigen Zweige von `anspruchImMonat` (Fund 3), zwei Sätze im Docstring von `anspruchImMonat` (Fund 3) und die Verweise auf den neuen Satz im Absatz „Befunde“ und im Hinweis vor `lesarten_erster_maerz`; in `site/module.md` den neuen Satznamen; in `PLAN.md` die Mutationszahl und den Verweis auf dieses Review. Keine git- oder gh-Schreibaktion, kein Issue; `AGENTS.md`, `CORRECTIONS.md`, `paket/`, `paper/` unberührt.

## Gesamturteil: committen: ja

**Der Fund des Pakets stimmt: Der veröffentlichte Docstring von `Kind.alter` („für die Altersgrenzen von `anspruch` das Lebensalter am Monatsersten“) war für am Monatsersten geborene Kinder falsch (nach der Lesart des Modells, `amGeburtstag`, zählt das Lebensalter am letzten Tag des Vormonats). `anspruchImMonat` rechnet die Altersgrenzen richtig (unabhängig nachgerechnet: 52 608 Zeilen, 0 Abweichungen), kein Ergebnis einer bestehenden Funktion ändert sich.** Kein Fund der Klasse 1 oder 2. Mutationstest: **43 von 43 Mutanten getötet** (38 an `anspruchImMonat`, 5 am Rahmen; keiner äquivalent).

1. **Klasse 3 (Aussage ohne Beweis), im Arbeitsbaum behoben:** Der Absatz in „Befunde“ und der Docstring von `Kind.alter` sagten „nach `mitAblaufVortag` das Lebensalter am Monatsersten“ allgemein; belegt war das nur durch ein Beispiel mit einem Geburtsdatum (`anspruchImMonat_erster_maerz`), ein Satz fehlte (nur `amGeburtstag` hatte einen). Jetzt: Hilfssatz `le_erster_iff` und Satz `anspruchImMonat_wie_lebensalter_monatserster` (für jedes gültige Geburtsdatum ab dem Jahr 1 und jeden Monat, ohne `sorry`, ohne `native_decide`; Beweis aus `lebensalter_charakterisierung` und `vollendungsmonat_formel`).
2. **Klasse 4 (Prosa und Beispiele), im Arbeitsbaum behoben:** Der Docstring von `anspruchImMonat` sagte, im Monat des 18. Geburtstags gelte das Kind noch als minderjährig und „für Kinder in Berufsausbildung macht das keinen Unterschied“; das stimmt für den Bestand des Anspruchs (der Grund heißt dann `minderjaehrig` statt `berufsausbildung`), ließ aber offen, wo es einen Unterschied macht: bei Kindern ohne Berufsausbildung (`minderjaehrig` statt `keinGrundImModell`). Jetzt ausgewiesen (Unterschied zu `anspruch` mit dem Alter am Monatsersten) und durch ein Beispiel belegt; dasselbe Beispiel hält die übrigen Zweige fest (erheblich behindert 25, Studienzeit, Leistungsnachweis, erstes Studienjahr, kein Studium), die vorher nur der Satz für `amGeburtstag` trug.
3. **Klasse 4, nicht behoben (Notiz):** Die Voraussetzung `Datum.le geb ⟨j, m, tageImMonat j m⟩ = true` in `anspruchImMonat_wie_lebensalter_vormonatsende` ist richtig dokumentiert („dessen Vormonat nicht vor der Geburt endet“, etwas umständlich), aber vermutlich entbehrlich: Für ein später geborenes Kind liefern beide Seiten `minderjaehrig` (`lebensalter` ist dann 0; Stichprobe in Lean bestätigt). Ich habe das nicht weiter verfolgt; die Voraussetzung schadet nicht.
4. **Mutationstest:** 43 Mutanten (Kontrolllauf der unveränderten Datei baut), **43 getötet**.

## Werkzeuge und Quellen

* **RIS:** `python3 tools/ris.py "Familienlastenausgleichsgesetz" § 2` und `§ 10` (je einmal, Fassung vom 12. 12. 2026, `NOR40280887`, `NOR40169865`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Judikaturabfrage: Die neuen Texte zitieren keine Entscheidung neu; der Verweis auf VwGH Ra 2023/16/0125 steht nur im unveränderten Docstring von `altersgrenzeImMonat` und im Kopf des Moduls (Rechtssatz wörtlich dort).
* **Gelesen:** `AGENTS.md` (3), Vorlage `reviews/2026-12-12-paket-b-freiwg.md`, der Abschnitt #886 in `paket/issues-881-893-empfehlungen.md`, der volle Diff, `FLAG/Kalender.lean` (Köpfe, `vollendungsmonat_formel`, `vollendet_bis_monat_iff`, `altersgrenzeImMonat`), `FLAG/Familienbeihilfe.lean` (`anspruch`, `Anspruch`, `Ausbildung`), `Fragen/Familie.lean`, `Grundlagen/Lebensalter.lean` (`lebensalter_charakterisierung`).
* **Unabhängige Rechnung:** Skripte `scratchpad/pc/calc.py` (Python, `datetime`, eigene Geburtstagsregel mit 28. Februar für den 29. Februar im Nichtschaltjahr, eigene Vollendungsmonate nach beiden Lesarten, eigene Zweige von `anspruch` aus dem Gesetzestext) und `scratchpad/pc/Tab.lean` (Lean-`#eval` von `anspruchImMonat` für alle Geburtstage 1999 bis 2004, beide Lesarten, behindert ja und nein, sechs Ausbildungsfälle, 108 Monate ab Jänner 2019), Vergleich `cmp.py`, `c2.py`.
* **Mutationstest:** Schattenkopien außerhalb des Arbeitsbaums (`scratchpad/pc/pcmut.py` auf `scratchpad/mutlib.py`, Symlink-Overlay auf die gebauten `.olean`-Dateien; je Mutant `FLAG/Kalender.lean`, danach `Fragen/Familie.lean` gegen das mutierte `.olean`). Kontrolllauf `K00` (unverändert): baut.
* **Gate:** siehe unten.

## Die Prüfaufträge

### (1) Rechtliche Richtigkeit

**Wortlaut gegen das RIS.** § 2 Abs 1 lit a: „für minderjährige Kinder“; lit b: „für volljährige Kinder, die das 24. Lebensjahr noch nicht vollendet haben und die für einen Beruf ausgebildet oder in einem erlernten Beruf in einer Fachschule fortgebildet werden …“, Sätze 2 bis letzter zu Studienzeit (mehr als ein Semester Überschreitung: keine Berufsausbildung) und Leistungsnachweis ab dem zweiten Studienjahr (das erste Studienjahr: Aufnahme als ordentlicher Hörer genügt); lit h: „für volljährige Kinder, die erheblich behindert sind (§ 8 Abs. 5), das 25 Lebensjahr noch nicht vollendet haben und die für einen Beruf ausgebildet … werden …; § 2 Abs. 1 lit. b zweiter bis letzter Satz sind nicht anzuwenden“. § 10 Abs 2: „Der Anspruch auf Familienbeihilfe erlischt mit Ablauf des Monats, in dem eine Anspruchsvoraussetzung wegfällt oder ein Ausschließungsgrund hinzukommt.“ Alle Grenzen (18, 24, 25) und die vier Zweige von `anspruchImMonat` entsprechen dem Wortlaut; bei erheblicher Behinderung entfallen Studienzeit und Leistungsnachweis (Satz „zweiter bis letzter Satz nicht anzuwenden“): das tut `anspruchImMonat` (und das unveränderte `anspruch`). Nicht modelliert bleiben lit c bis g, i bis l (steht in `Anspruch.keinGrundImModell`), und, für Behinderte, die Berufsausbildung nach lit c.

**Der Fund stimmt.** Unabhängig gerechnet (Python, eigenes Modell; Lean-`#eval`): Kleine Tabelle, Altersgrenze 24, Anspruchsmonat nach der Spalte, `amGeb` = Lesart `amGeburtstag`, `Vortag` = `mitAblaufVortag`:

| Geburt | Monat | Alter am letzten Tag des Vormonats | Alter am Monatsersten | Anspruch `amGeb` | `Vortag` |
| --- | --- | --- | --- | --- | --- |
| 1. 3. 2002 | März 2026 | 23 | **24** | ja | nein |
| 1. 3. 2002 | Feber 2026 | 23 | 23 | ja | ja |
| 1. 3. 2002 | April 2026 | 24 | 24 | nein | nein |
| 2. 3. 2002 | März 2026 | 23 | 23 | ja | ja |
| 2. 3. 2002 | April 2026 | 24 | 24 | nein | nein |
| 31. 1. 2002 | Jänner 2026 | 23 | 23 | ja | ja |
| 31. 1. 2002 | Feber 2026 | 24 | 24 | nein | nein |
| 1. 1. 2002 | Jänner 2026 | 23 | **24** | ja | nein |
| 1. 12. 2001 | Dezember 2025 | 23 | **24** | ja | nein |
| 31. 12. 2002 | Dezember 2026 | 23 | 23 | ja | ja |
| 31. 12. 2002 | Jänner 2027 | 24 | 24 | nein | nein |
| 15. 5. 2002 | Mai 2026 | 23 | 23 | ja | ja |
| 15. 5. 2002 | Juni 2026 | 24 | 24 | nein | nein |

Für Grenze 25 und Geburt am 29. 2. 2000: der 25. Geburtstag fällt in Nichtschaltjahren auf den 28. 2. (§ 902 Abs 2 ABGB), also ist Feber 2025 noch ein Monat des Anspruchs (Alter 24 am 31. 1. und am 1. 2. 2025), März 2025 nicht mehr, nach beiden Lesarten; der 29. Februar ist nie ein Monatserster, die Lesarten fallen zusammen. Der **alte Docstring** („am Monatsersten“) gilt also nur für die Lesart `mitAblaufVortag` (und für Geburtstage am 2. bis 31. nach beiden); für ein am Monatsersten geborenes Kind sagt er für `amGeburtstag` das Falsche (Zeilen 1, 8 und 9 der Tabelle: Alter 24 am Monatsersten, `anspruch` meldet `zuAlt`, die Altersgrenze lässt den Monat noch zu). Brute-Force-Beweis über alle Geburtstage 1999 bis 2004, drei Grenzen (18, 24, 25), alle Monate 2019 bis 2027 (`c2.py`): Anspruch im Monat k nach `amGeburtstag` ⇔ Alter am letzten Tag des Vormonats < Grenze (0 Abweichungen); nach `mitAblaufVortag` ⇔ Alter am Monatsersten < Grenze (0 Abweichungen); die beiden Alter unterscheiden sich nie bei Geburtstag am 2. bis 31. (0 Fälle). Der berichtigte Docstring und der Hinweis vor `lesarten_erster_maerz` sagen genau das.

**Der Monat des 18. Geburtstags.** Das Kind wird am Geburtstag volljährig; § 10 Abs 2 lässt den Anspruch nach lit a („minderjährig“) mit Ablauf des Monats erlöschen, in dem die Voraussetzung wegfällt, also zählt der ganze Geburtsmonat noch als „minderjährig“. Das ist mit § 10 Abs 2 und § 2 Abs 1 lit a vereinbar (und die einzige Lesart, die lit a und § 10 Abs 2 zusammen ergeben). `anspruchImMonat` macht das für alle Fälle: `altersgrenzeImMonat r geb 18 k` heißt „Monat k ist höchstens der Monat des 18. Geburtstags“. Für Kinder in Berufsausbildung ändert das nichts am Bestand des Anspruchs (lit b gilt dann ab dem Folgemonat durchgehend, für den Geburtsmonat gilt lit a; nur die Bezeichnung des Grundes wechselt von `berufsausbildung` zu `minderjaehrig`), für Kinder **ohne** Berufsausbildung schon: ein am 15. 3. 2008 geborenes Kind hat für März 2026 `minderjaehrig`, für April `keinGrundImModell`; `anspruch` mit dem Alter am Monatsersten (18) meldet bei einem am 1. 3. 2008 geborenen Kind für März schon `keinGrundImModell` (`amGeburtstag`). Der Unterschied steht jetzt im Docstring und im Beispiel (Fund 2). Bei `mitAblaufVortag` und Geburt am 1. 3. ist der 18. Geburtstag im Februar vollendet, März also nicht mehr: `keinGrundImModell` (im Beispiel).

**Monatsnummer, Jahreswechsel, Schaltjahr.** `monatsnummer j m = j * 12 + m`; für m = 12 ist `monatsnummer j 12 + 1 = (j + 1) * 12 + 1`, die Zählung ist also über den Jahreswechsel lückenlos (Tabellenzeilen Dezember 2025 → Jänner 2026 und Dezember 2026 → Jänner 2027 in Lean und Python gleich; im Satz `anspruchImMonat_wie_lebensalter_vormonatsende` ist `(j, m)` mit `m = 12` ausdrücklich eingeschlossen, `hm2 : m ≤ 12`). Der 29. Februar: siehe oben, und in der 52 608-Zeilen-Tabelle sind alle Geburtstage 2000 und 2004 (Schaltjahre) enthalten (0 Abweichungen).

**VwGH Ra 2023/16/0125.** Die neuen Texte zitieren die Entscheidung nicht; im Modulkopf steht der Rechtssatz wörtlich („… erlischt der Anspruch dennoch erst mit Ablauf dieses Monats“) und der Docstring von `altersgrenzeImMonat` stützt sich nur darauf, dass der Monat der Vollendung noch zählt. Unverändert, keine Beanstandung.

**Unabhängiger Vergleich von `anspruchImMonat` mit Python.** `Tab.lean` druckt für jedes Geburtsdatum der Jahre 1999 bis 2004 (2 192 Tage), beide Lesarten, `behindert` ja und nein, sechs Ausbildungsfälle (keine; keine Studium; Studium mit Überschreitung 2; Studium ohne Leistungsnachweis im zweiten Jahr; erstes Studienjahr; Überschreitung 1) die Anspruchsfolge der 108 Monate Jänner 2019 bis Dezember 2027: 52 608 Zeilen; `calc.py` und `cmp.py` rechnen sie aus dem Gesetzestext nach (eigener Vollendungsmonat, eigene Zweigfolge): **0 Abweichungen**.

### (2) Satz `anspruchImMonat_wie_lebensalter_vormonatsende`

* **Aussage:** Für jedes gültige `geb`, jedes `(j, m)` mit `1 ≤ m ≤ 12`, `geb ≤ letzter Tag von (j, m)`, jedes `behindert` und jede `ausbildung` ist `anspruchImMonat .amGeburtstag geb behindert (monatsnummer j m + 1) ausbildung = anspruch ⟨lebensalter geb ⟨j, m, tageImMonat j m⟩, behindert⟩ ausbildung`. Das ist, was der Docstring sagt (Monat nach `(j, m)`, Lebensalter am letzten Tag des Vormonats des Anspruchsmonats). Das Lebensalter ist das nach § 902 Abs 2 ABGB mit der Schalttag-Regel (`lebensalter`), nicht eine eigene Rechnung.
* **Beweis:** `vollendet_bis_monat_iff` (schon vorhanden und in `grundbetrag_wie_lebensalter_am_monatsende` benutzt) für jede der Grenzen n, danach Fallunterscheidung über `ausbildung`, `behindert` und die drei Vergleiche; `omega`, `simp`. Kein `sorry`, kein `native_decide`, kein neues Axiom (siehe Gate, Axiome). Die Mutanten bestätigen, dass der Beweis jeden Zweig mitprüft (siehe (4)).
* **Voraussetzung `Datum.le geb ⟨j, m, tageImMonat j m⟩ = true`:** richtig dokumentiert, vermutlich entbehrlich (Fund 3).
* **Der Satz für `mitAblaufVortag`** fehlte (Fund 1) und ist jetzt da: `anspruchImMonat_wie_lebensalter_monatserster (geb) (hg) (hj : 1 ≤ geb.jahr) (j m) (hm1 hm2) (hgeb : Datum.le geb ⟨j, m, 1⟩ = true) (behindert) (ausbildung) : anspruchImMonat .mitAblaufVortag geb behindert (monatsnummer j m) ausbildung = anspruch ⟨lebensalter geb ⟨j, m, 1⟩, behindert⟩ ausbildung`. Hilfssatz `le_erster_iff`: ein Tag liegt genau dann nicht nach dem Ersten des Monats `(j, m)`, wenn sein Monat vor `(j, m)` liegt oder er der Erste dieses Monats ist (`Datum.le` entfaltet, `omega`). Beweis: `lebensalter_charakterisierung` und `le_erster_iff` auf `geburtstag geb n`, `vollendungsmonat_formel .mitAblaufVortag` (Vorverlegung um einen Monat genau bei Geburt am Ersten), `geburtstag_tag_eins` (der Geburtstag fällt genau dann auf einen Ersten, wenn die Geburt auf einen Ersten fiel), dieselbe Fallunterscheidung wie oben. Probe an den Mutanten B04 (siehe (4)).

### (3) Weitere Stellen mit „Alter am Monatsersten“

`grep` nach `Monatsersten`, `am Ersten des Monats`, `Kind.alter`, `Alter am`, `Lebensalter am` in `AustrianLawLean/`, `site/`, `README.md`, `PLAN.md`, `docbuild/`: Treffer mit FLAG-Bezug nur in `FLAG/Kalender.lean` und `FLAG/Familienbeihilfe.lean` (beide berichtigt). `Fragen/Familie.lean` (`frage_beihilfe_vierundzwanzig_am_ersten`) sagt nichts über ein Alter am Monatsersten; sie rechnet mit `altersgrenzeImMonat` und nennt beide Lesarten, richtig. `site/befunde.md` (Absatz „Familienbeihilfe nach dem Kalender“) spricht vom Monat der Vollendung, nicht vom Alter am Monatsersten. Die alten Formulierungen stehen nur noch in älteren Reviews (`reviews/2026-12-12-pr883-flag-wmg.md`) und in `paket/issues-881-893-empfehlungen.md`: Geschichte, bleibt.

### (4) Mutationstest

**43 Mutanten** (eine Ersetzung je Mutant; der Kontrolllauf der unveränderten Datei samt `Fragen/Familie.lean` baut).

| Gruppe | Mutanten | getötet | überlebt |
| --- | --- | --- | --- |
| Grenzen von `anspruchImMonat`: 18 zu 17 oder 19 (A01, A02), 25 zu 24 oder 26 (A05, A06), 24 zu 23 oder 25 (A09, A10), Monat verschoben (`k + 1`, `k - 1`: A29, A30, A36) | 9 | 9 | 0 |
| Zweige und Verknüpfung: Negation des 18-Zweigs (A03), 18-Zweig weg (A04), 18-Zweig nur mit Ausbildung (A25), Zweige des Behindertenfalls vertauscht (A07), `behindert` negiert oder mit `studium` verknüpft (A08, A32), Behindertenfall ohne Altersgrenze (A37), 24-Zweig ohne Negation (A11), Reihenfolge Alter und Studienzeit (A24), Reihenfolge Studienzeit und Leistungsnachweis (A21) | 11 | 11 | 0 |
| Studienzeit und Leistungsnachweis: 1 zu 2 oder 0 (A12, A13), `studium` weggelassen oder `||` (A14, A15, A16, A17), `erstesStudienjahr` ohne Negation, `leistungsnachweis` ohne Negation, Verknüpfung (A18 bis A20) | 9 | 9 | 0 |
| Ergebniswerte: `none` zu `zuAlt` oder `berufsausbildung` (A22, A38), Endwert zu `behinderteBerufsausbildung` (A23), `behinderteBerufsausbildung` zu `berufsausbildung` (A31) | 4 | 4 | 0 |
| Lesart: `r` ignoriert (`amGeburtstag`) an 18, 24, 25 (A26 bis A28), `mitAblaufVortag` fest an 18, 24, 25 (A33 bis A35) | 6 | 6 | 0 |
| Rahmen: `altersgrenzeImMonat` mit `<` und mit `+ 1` (B01, B02), Monat im Satz für `amGeburtstag` um eins verschoben (B03), im Satz für `mitAblaufVortag` um eins verschoben (B04), `vorverlegung` bei Tag 2 statt 1 (B05) | 5 | 5 | 0 |
| **Summe** | **43** (38 + 5) | **43** | **0** |

**Wer tötet wen.** Alle Mutanten an der Definition `anspruchImMonat` scheitern an den **Beweisen** der beiden Sätze (A01 bis A25, A29 bis A32, A36 bis A38 am Satz für `amGeburtstag`, Zeile des `omega` nach der Fallunterscheidung; A26 bis A28 am Satz für `mitAblaufVortag`, der die Lesart festlegt, also schon, wenn nur bei Geburt am Ersten ein Zweig anders rechnet; A33 bis A35 setzen die Lesart fest auf `mitAblaufVortag` und scheitern deshalb am Satz für `amGeburtstag`). Die Beispiele sind damit nicht die einzige Absicherung; ob sie allein genügten, habe ich nicht eigens geprüft (die Sätze machen es unnötig); die Beispiele zeigen die Stichtage und die Zweige für den Leser. B01, B02 und B05 scheitern schon an bestehenden Beweisen (`altersgrenze_letzter_monat`, `vollendungsmonat_formel`); B03 und B04 am jeweiligen neuen Satz. Keine Lücke, die einen weiteren Satz oder ein weiteres Beispiel verlangt; keine äquivalenten Mutanten, kein Issue-Kandidat.

**Axiome:** `verify/Axioms.lean` ganz, kein `native_decide`.

### (5) Docs, PLAN, Site

* `site/module.md`, Zeile `FLAG/Kalender.lean`: `anspruchImMonat_wie_lebensalter_vormonatsende` (vom Autor) und `anspruchImMonat_wie_lebensalter_monatserster` (neu) ergänzt; beide Namen sind eindeutig und stehen in der Datei; `check_links.sh` löst sie auf. `anspruchImMonat_erster_maerz` ist ein Beispiel und steht nicht in der Liste (wie bei den Paketen A und B).
* `PLAN.md`: der Eintrag „Paket C zu #886“ nennt die Sätze, die Berichtigung der Docstrings, „kein Ergebnis einer Funktion ändert sich“ und jetzt die Mutationszahl und die Ergänzungen. Der Bestand der `Bool`-Voreinstellungen ändert sich nicht (keine Struktur berührt).
* Verweise: Der Docstring von `Kind.alter` verweist auf `FLAG.Kalender.lesarten_erster_maerz` und `FLAG.Kalender.anspruchImMonat`, der Hinweis vor `lesarten_erster_maerz` jetzt auf beide Sätze; alle Namen sind eindeutig und im Gate aufgelöst.

## Offen, ohne Folgen für den Commit

* **Antwort an Harald zu #886** (nach Review und Push): Der Stichtag des Alters ist je Grenze und Lesart geklärt (Lebensalter am letzten Tag des Vormonats nach `amGeburtstag`, am Monatsersten nach `mitAblaufVortag`); Eingabe `Kind.alter` bleibt für die Beispiele, wer das Geburtsdatum kennt, nimmt `anspruchImMonat`; der alte Docstring war für am Monatsersten Geborene falsch (Zeile in `CORRECTIONS.md`). Kein Ergebnis einer Funktion ändert sich.
* **Entscheidung für Harald (unverändert aus PR #883):** Ob für das FLAG `amGeburtstag` (VwGH 2601/77) oder `mitAblaufVortag` (Analogie zu VwGH 95/08/0240) gilt, ist weiter offen; das Modell rechnet beide.

## Issue-Kandidaten

Keine.

## CORRECTIONS.md-Kandidat

Format der Tabelle in `CORRECTIONS.md`: `| Datum | Modul / Norm | Vorher | Nachher | Quelle / Commit |`. Eine Zeile (veröffentlichter, falscher Docstring; die Ergebnisse von Funktionen ändern sich nicht):

```
| 12. 12. 2026 | `FLAG/Familienbeihilfe.lean` (Docstring von `Kind.alter`) und `FLAG/Kalender.lean` (Hinweis vor `lesarten_erster_maerz`; § 2 Abs 1 lit a, b, h, § 10 Abs 2 FLAG) | Der veröffentlichte Docstring sagte, für die Altersgrenzen von `anspruch` zähle das Lebensalter am Monatsersten. Für ein am Monatsersten geborenes Kind stimmt das nach der Lesart des Modells (`amGeburtstag`) nicht: Geboren am 1. 3. 2002 ist es am 1. 3. 2026 24 Jahre alt, `anspruch ⟨24, false⟩ …` meldet `zuAlt`, die Altersgrenze lässt den März 2026 aber noch zu (`altersgrenzeImMonat`); der Hinweis vor `lesarten_erster_maerz` sagte allgemein „mit dem Alter am Monatsersten stimmt es“. | Nach `amGeburtstag` zählt das Lebensalter am letzten Tag des Vormonats, nach `mitAblaufVortag` das am Monatsersten; für Geburtstage am 2. bis 31. eines Monats sind beide gleich. Neu: `anspruchImMonat` rechnet den Anspruch im Monat aus dem Geburtsdatum (Sätze `anspruchImMonat_wie_lebensalter_vormonatsende` und `anspruchImMonat_wie_lebensalter_monatserster`, Beispiel `anspruchImMonat_erster_maerz`); der Monat des 18. Geburtstags zählt noch als minderjährig (§ 10 Abs 2). Kein Ergebnis einer bestehenden Funktion ändert sich (`anspruch`, `monatsbetrag` unverändert). | Issue #886, Review `reviews/2026-12-12-paket-c-flag-stichtag.md` |
```

## Gate

Von mir gelaufen, nach allen meinen Änderungen, im echten Baum (`source ~/scratch/lean/env.sh`, `BEGRENZT_MAX=5G`):

* `tools/begrenzt.sh lake build AustrianLawLean --wfail`: **grün** (2927 Jobs, 0 Warnungen).
* `verify/check_sources.sh`: **OK: Quellen** (Kernlogik: 1467 Bool-Voreinstellungen in 267 Dateien, Bestand 1467, 0 harte Verstöße, 1 Warnung in `KMG/Prospektverfahren`, nicht aus diesem Paket).
* `tools/begrenzt.sh lake env lean verify/Axioms.lean`: **OK**, 201 873 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: **OK**.
* `verify/check_snapshots.sh`: **OK**, Ausgaben aller Prüfungsseiten stimmen mit den Schnappschüssen überein.
* `verify/check_links.sh`: **OK**, alle Verweise auf die API auflösbar (181 338 Einträge).
* `python3 verify/kernlogik.py`: 1467 (Bestand 1467), 0 harte Verstöße, 1 Warnung (alt).
* `tools/dot_export.sh --pruefen`: **OK**.
* `python3 tools/zitate.py` auf `FLAG/Kalender.lean` und `FLAG/Familienbeihilfe.lean`: 16 Meldungen, alle zu Zitaten aus Entscheidungen im Modulkopf, in den Spannungen und im Docstring von `Vollendung` (Zeilen vor 160, unverändert gegenüber `HEAD`); kein neues Zitat in den geänderten Stellen.
* Die Arbeitsverzeichnisse der Mutanten sind gelöscht; keine eigenen Prozesse übrig.
