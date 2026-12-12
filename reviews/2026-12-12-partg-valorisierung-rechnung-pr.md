# Semantisches Review vom 12. Dezember 2026: PartG-Valorisierung, Rechnung des § 14 Abs 2 (zweites Review)

Reviewer: Claude (Opus), als unabhängiges zweites Review nach `reviews/2026-12-12-partg-valorisierung-rechnung.md`. Geprüft nach
`.agents/skills/semantische-pruefung/SKILL.md` (Abschnitte 2 und 3) und `AGENTS.md` Abschnitt 3 (Lesart, Wortlauttreue, ehrliche
Ergebnistypen). Nicht gebaut (die Beweise sind `decide` und `omega`; alle Zahlen habe ich mit einem eigenen Skript in exakter
Bruchrechnung nachgerechnet).

## Gegenstand

* `AustrianLawLean/PartG/Valorisierung.lean`: Abschnitt „Die Rechnung des § 14 Abs 2 (Lesart)“ (`aufrunden5`, `fortschreiben`,
  `aufrunden5_teilbar`, `aufrunden5_zwischen`, `aufrunden5_kleinster`, `aufrunden5_fix`, `fortschreiben_teilbar`, `fortschreiben_zwischen`,
  `fortschreiben_kleinster`, `fortschreiben_mono_betrag`, `fortschreiben_mono_index`, `fortschreiben_nie_niedriger`,
  `fortschreiben_unveraendert`, `fortschreiben_rueckgang`, das `example` zur Meldeschwelle, `fortgeschrieben`,
  `rechnung_reproduziert_tabelle`, `spendengrenze_2023_abweichung`, `aufrunden5_genau_teilbar_beispiel`,
  `spendengrenze_2023_eine_stufe`), dazu der neue Befund und die geänderte Zeile unter „Nicht modelliert“ im Kopf.
* `AustrianLawLean/Fragen/Parteienfinanzierung.lean`: `frage_spendergrenze_nachrechnen`, `frage_spendenobergrenze_2023`.
* `site/befunde.md` (neue PartG-Zeile „Die Rechnung des § 14 Abs 2 PartG trägt die Tabelle bis auf 5 Euro“) und `site/module.md`
  (Zeile `PartG/Valorisierung.lean`).

## Quellen

* RIS über das Gate: `tools/ris.py "Parteiengesetz 2012" § 14` → `NOR40245754`, Fassung vom 12. 12. 2026. Das Zitat von § 14 Abs 2 im
  Dateikopf stimmt Wort für Wort mit dem RIS-Text überein (beide Sätze), die Dokumentnummer ebenso.
* Tabelle „Valorisierung nach dem Parteiengesetz“ von Statistik Austria, einmal abgerufen unter der Adresse im Dateikopf
  (`…/Valorisierte_Betraege_Parteiengesetz_2012_2026.pdf`, vier Seiten), mit `pdftotext -layout` gelesen. Index laut PDF:
  Jahresdurchschnitt 2022 8,5 %, 2023 7,8 %, 2024 3,0 %, 2025 3,5 %. Die PDF nennt keine Indexstände und keine Zwischenrechnung.

## Nachgerechnet und in Ordnung

* **Tabelle gegen `betraege2022` bis `betraege2026`:** Alle Zeilen der PDF stimmen mit den Definitionen überein (Euro mal 100). Insbesondere:
  Spender 2025 9 565 Euro = `betraege2025.spenderJahr` (956500), 2026 9 900 Euro = `betraege2026.spenderJahr` (990000); Spendenobergrenze
  2022 793 520,91 Euro = `betraege2022.spendenGesamt` (79352091), 2023 860 970 Euro = `betraege2023.spendenGesamt` (86097000); Sponsoring 2024
  8 085, Inserat 2024 2 695, Landtagszuschlag 2024 247 500 und 2025 254 925 Euro wie in den Definitionen. Die Prozentsätze 8,5 / 7,8 / 3,0 / 3,5 %
  entsprechen den Promille 1085 / 1078 / 1030 / 1035 in `rechnung_reproduziert_tabelle` und den Fragen.
* **`aufrunden5`, `fortschreiben`:** `(c + 499) / 500 * 500` ist die Aufrundung auf ein Vielfaches von 500 Cent; `(v * p + 499999) / 500000 * 500`
  ist die Aufrundung von `v * p / 1000` (Cent mal Promille durch 1000) auf ein Vielfaches von 500 Cent, ohne Zwischenrundung. Die Lesarten
  (schon teilbarer Betrag bleibt; Veränderung wie verlautbart auf eine Dezimalstelle; Vorjahresbetrag ist der verlautbarte, aufgerundete
  Betrag; einmal gerundet) stehen ausdrücklich als **Lesart** in den Docstrings. Eine kaufmännische Zwischenrundung auf Cent ergäbe in
  allen Feldern der Tabelle dasselbe; die Tabelle unterscheidet diese Lesart also nicht, sie ist aber auch nicht falsch.
* **Allsätze:** `aufrunden5_*` und `fortschreiben_teilbar`, `_zwischen`, `_kleinster`, `_mono_betrag`, `_mono_index` sind wirklich
  `∀` ohne Zusatzhypothese; `fortschreiben_nie_niedriger` gilt für jeden Betrag bei `1000 ≤ p` (richtige Richtung: `v ≤ fortschreiben v p`,
  „sinkt nicht“); `fortschreiben_unveraendert` und `fortschreiben_rueckgang` tragen `v % 500 = 0`, ihre Docstrings nennen das. Keine
  Hypothese ist leer (Beispiele: Meldeschwelle 18000 bei 1020 und 980, Spender 956500 bei 990).
* **Rechnungen in Docstrings und Fragen:** 9 565 × 1,035 = 9 899,775 (Docstring 9 899,78, gerundet richtig), aufgerundet 9 900 Euro;
  9 565 × 0,99 = 9 469,35, aufgerundet 9 470 Euro; 793 520,91 × 1,085 = 860 970,18735 (Docstring 860 970,19), aufgerundet 860 975 Euro,
  verlautbart 860 970 Euro, Unterschied 5 Euro = `spendengrenze_2023_eine_stufe`; 7 500 × 1,078 = 8 085, 2 500 × 1,078 = 2 695,
  247 500 × 1,03 = 254 925 Euro; 180 × 1,02 = 183,60 → 185 Euro, 180 × 0,98 = 176,40 → 180 Euro.
* **`rechnung_reproduziert_tabelle`:** Mein Skript bestätigt: Mit `fortschreiben` vom verlautbarten Vorjahr aus stimmen 2024, 2025 und 2026
  alle dreizehn Felder; 2023 stimmen von den fünf Zeilen, die die Tabelle für 2022 führt, vier (Abweichung nur `spendenGesamt`).
* **`site/module.md`:** Die drei neu genannten Namen (`fortschreiben_zwischen`, `rechnung_reproduziert_tabelle`, `spendengrenze_2023_abweichung`)
  existieren und passen zur Beschreibung.

## Klasse 1: Falsches Recht oder falsches Ergebnis

Keine.

## Klasse 2: Behauptung nicht gedeckt

### 2.1 `site/befunde.md`: „2023 weicht die Spendenobergrenze je Partei ab“ verschweigt, dass für 2023 nur fünf von dreizehn Beträgen gerechnet sind

* **Datei:** `site/befunde.md`, Zeile „Die Rechnung des § 14 Abs 2 PartG trägt die Tabelle bis auf 5 Euro …“.
* **Behauptung:** „Das ergibt 2024 bis 2026 alle dreizehn verlautbarten Beträge aus dem verlautbarten Vorjahr; 2023 weicht die Spendenobergrenze je
  Partei ab.“ Gelesen heißt das: 2023 stimmt alles außer einem Betrag.
* **Tatsächlich bewiesen:** `rechnung_reproduziert_tabelle` prüft für 2023 nur vier Felder (`wahlwerbungHoechst`, `freibetragWahlwerber`,
  `landtagZuschlag`, `spenderJahr`); `spendengrenze_2023_abweichung` das fünfte. Für die acht Schwellen (§ 6 Abs 2, Abs 6 Z 6 bis 9, § 7 Abs 1
  und 2) gibt `fortgeschrieben betraege2022 1085` andere Werte als `betraege2023` (Meldeschwelle 165 statt 150 Euro, Postleitzahl, Ausland, bar
  545 statt 500 Euro, anonym und Dritter 165 statt 150 Euro, Sponsoring 8 140 statt 7 500 Euro, Inserat 2 715 statt 2 500 Euro): Die Tabelle
  valorisiert diese Schwellen 2023 nicht, weil sie erst seit 1. 1. 2023 im Gesetz stehen. Die ganze Zeile 2023 folgt also gerade nicht aus der
  Rechnung, und die Zeile auf der Startseite sagt nicht, warum.
* **Vorschlag:** „… 2024 bis 2026 alle dreizehn verlautbarten Beträge; 2023 sind nur die fünf Beträge gerechnet, die die Tabelle schon für 2022
  führt (die Schwellen stehen erst seit 2023 im Gesetz und sind 2023 nicht valorisiert), davon weicht die Spendenobergrenze je Partei ab …“.
  Wie im Kopf des Moduls (dort ist die Einschränkung genannt, siehe aber 4.1).

## Klasse 3: Fehlende Abgrenzung, schwache Stütze

### 3.1 Die Abweichung 2023 hängt an der Lesart: Abschneiden der Cent des Betrags 2022 trägt die ganze Tabelle; die Index-Erklärung ist ausgeschlossen

* **Dateien und Deklarationen:** `AustrianLawLean/PartG/Valorisierung.lean`, `spendengrenze_2023_abweichung` und Befund im Kopf („trägt die Tabelle
  bis auf einen Betrag“); `AustrianLawLean/Fragen/Parteienfinanzierung.lean`, `frage_spendenobergrenze_2023` („Stimmt … mit der Rechnung des Gesetzes
  überein? Nein, um 5 Euro nicht … Ob die Verlautbarung anders gerundet oder von einem anderen Ausgangswert gerechnet hat (der Index ist nur auf
  eine Dezimalstelle verlautbart), geht aus ihr nicht hervor“); `site/befunde.md` (Überschrift „bis auf 5 Euro“).
* **Nachgerechnet (Tabelle von Statistik Austria):**
  * **Index als Erklärung ausgeschlossen.** Kein gemeinsamer Faktor `f` für die fünf Zeilen 2022 → 2023 ergibt mit Aufrundung auf 5 Euro alle
    fünf verlautbarten Beträge: Die Wahlwerbung (7 406 195 → 8 035 725 Euro) verlangt `f > 8 035 720 / 7 406 195 ≈ 1,08499979`, die
    Spendenobergrenze (793 520,91 → 860 970 Euro) `f ≤ 860 970 / 793 520,91 ≈ 1,08499976`. Die Intervalle schneiden sich nicht (auch nicht mit
    kaufmännischer Zwischenrundung auf Cent). Ein genauerer oder anders gerundeter Index kann die Abweichung also nicht erklären; der
    Klammerhinweis in der Frage legt genau das nahe.
  * **Eine andere Lesart trägt alles.** Rechnet man vom Betrag 2022 **ohne Cent** (793 520 statt 793 520,91 Euro, ebenso 15 870 statt 15 870,42 und
    7 935 statt 7 935,21 Euro), ergibt `fortschreiben` alle fünf Beträge 2023 und, wie bisher, alle Beträge 2024 bis 2026 (793 520 × 1,085 =
    860 969,20 → 860 970 Euro; 15 870 × 1,085 = 17 218,95 → 17 220; 7 935 × 1,085 = 8 609,48 → 8 610). Kaufmännisches Runden auf ganze Euro
    vor dem Fortschreiben (793 521 Euro) gibt dagegen 860 975 Euro, ebenso die strikte Lesart von „nächsthöheren“ (siehe 3.2).
* **Folge:** Dass die Verlautbarung „von der Rechnung des Gesetzes“ abweicht, gilt nur in der Lesart „Vorjahresbetrag mit Cent“. Der Docstring von
  `spendengrenze_2023_abweichung` lässt die Ursache zwar offen, nennt aber nicht, dass eine einfache Variante die Tabelle vollständig trägt; Frage
  und Startseite stellen die Abweichung stärker dar, als die Daten hergeben. Kein Fehler im Modell (der verlautbarte Betrag gilt), aber eine
  fehlende Abgrenzung.
* **Vorschlag:** Im Docstring von `spendengrenze_2023_abweichung` und in der Antwort der Frage: „Rechnet man vom Betrag 2022 ohne Cent, ergibt sich
  860 970 Euro wie verlautbart; ein anderer Index allein erklärt die Abweichung nicht (Wahlwerbung und Spendenobergrenze verlangen
  unvereinbare Faktoren).“ Dazu ein `decide`-Satz, etwa `fortschreiben (betraege2022.spendenGesamt / 100 * 100) 1085 = betraege2023.spendenGesamt`
  und dasselbe für `freibetragWahlwerber` und `spenderJahr`. Den Klammerhinweis zum Index in `frage_spendenobergrenze_2023` streichen. In der
  Frage „mit der Rechnung des Gesetzes“ durch „mit der Rechnung in der Lesart des Modells“ ersetzen. Die Überschrift in `site/befunde.md`
  entsprechend („in der Lesart des Modells bis auf 5 Euro“).

### 3.2 Die Stütze der Lesart „nächsthöheren“ gilt nur zusammen mit der Lesart „Index auf eine Dezimalstelle“; die strikte Lesart steht nur in Prosa

* **Datei und Deklarationen:** `AustrianLawLean/PartG/Valorisierung.lean`, Docstring `aufrunden5` („die Tabelle … stützt diese Lesart … eine strikte
  Lesart ‚stets zum nächsten höheren Betrag‘ widerspräche ihr“), `aufrunden5_genau_teilbar_beispiel`, Befund im Kopf („Lesart, von der Tabelle
  gestützt“).
* **Befund:** Nachgerechnet trifft die strikte Lesart (`v * p / 500000 * 500 + 500`) genau in Sponsoring 2024, Inserat 2024 und Landtagszuschlag 2025
  nicht (8 090, 2 700, 254 930 Euro statt 8 085, 2 695, 254 925 Euro). Das liegt aber nur daran, dass die Produkte mit dem auf eine Dezimalstelle
  gerundeten Satz (1,078; 1,03) genau aufgehen. Mit einem aus Indexständen gerechneten Faktor wären sie in aller Regel nicht ganzzahlig durch 5 teilbar,
  und beide Lesarten von „nächsthöheren“ gäben dasselbe. Die Tabelle stützt also die Kombination beider Lesarten, nicht die Lesart von „nächsthöheren“
  allein. Außerdem ist die strikte Lesart nicht als Definition im Code, der Widerspruch steht nur in Prosa (das erste Review hatte einen Satz
  `aufrunden5 x ≠ strikt x` vorgeschlagen; umgesetzt ist nur das Beispiel der Tabelle).
* **Vorschlag:** Im Docstring von `aufrunden5` ergänzen: „gestützt nur zusammen mit der Lesart der Veränderung auf eine Dezimalstelle (`fortschreiben`)“.
  Eine Definition `fortschreibenStrikt` und ein Satz `fortgeschrieben`-Variante ≠ Tabelle an den drei Feldern, damit die Abgrenzung im Kernel steht.

### 3.3 `aufrunden5` und `fortschreiben` sind nicht verbunden; der Name `aufrunden5_genau_teilbar_beispiel` sagt nichts über `aufrunden5`

* **Datei und Deklarationen:** `aufrunden5`, `fortschreiben`, `aufrunden5_genau_teilbar_beispiel`; Befund im Kopf („Allgemein bewiesen …
  (`aufrunden5_*`, `fortschreiben_*`)“).
* **Befund:** `fortschreiben` ist eigenständig definiert und benutzt `aufrunden5` nicht; kein Satz sagt, dass `fortschreiben` die Aufrundung
  `aufrunden5` auf das Produkt anwendet. Die Sätze `aufrunden5_*` (darunter `aufrunden5_fix`, die Lesart von „nächsthöheren“) sprechen also über
  eine Funktion, die im Abgleich mit der Tabelle gar nicht vorkommt; `aufrunden5_genau_teilbar_beispiel` beweist nur Gleichungen über
  `fortschreiben` und Tabellenfelder. Mit dem Skript geprüft (100 000 Zufallspaare) gilt `fortschreiben v p = aufrunden5 ((v * p + 999) / 1000)`
  (geschachtelte Aufrundung).
* **Vorschlag:** Brückensatz `fortschreiben_eq_aufrunden5 (v p : Nat) : fortschreiben v p = aufrunden5 ((v * p + 999) / 1000)` (mit `omega` nach
  `generalize v * p = n`), oder `fortschreiben` über `aufrunden5` definieren und die Sätze dann übertragen. Dann trägt `aufrunden5_fix` die Lesart
  auch für die Rechnung.

## Klasse 4: Prosa und Form

### 4.1 Kopf, Befund: „die vier Beträge, die die Tabelle auch für 2022 führt“

* **Datei:** `AustrianLawLean/PartG/Valorisierung.lean`, Befund „Die Rechnung des § 14 Abs 2 trägt die Tabelle bis auf einen Betrag“.
* Die Tabelle führt für 2022 **fünf** Beträge (§ 4 Abs 1 zwei, § 6 Abs 1a zwei, § 6 Abs 5 einer; so auch der Befund „Für 2022 liefert `betraege`
  nichts“ weiter oben). „… ergeben sich die vier Beträge …, bis auf die Spendenobergrenze“ liest sich als drei getroffene Beträge; bewiesen sind vier
  von fünf. **Vorschlag:** „2023 ergeben sich von den fünf Beträgen, die die Tabelle auch für 2022 führt, alle bis auf die Spendenobergrenze je Partei“.

### 4.2 `fortschreiben_nie_niedriger`: Verweis ohne die Hypothese des Ziels, und „steigt nicht unter“

* **Datei und Deklaration:** Docstring `fortschreiben_nie_niedriger`: „Steigt der Index nicht unter den Stand des Vorjahres … bei einem Rückgang …
  kann er sinken (`fortschreiben_rueckgang`: dann nie über das Vorjahr).“
* „nie über das Vorjahr“ gilt nur für einen durch 5 Euro teilbaren Vorjahresbetrag (`fortschreiben_rueckgang` trägt `v % 500 = 0`); ohne sie falsch:
  `fortschreiben 1 999 = 500 > 1`. Für die verlautbarten Beträge ab 2023 ist die Hypothese erfüllt, für die Werte 2022 mit Cent nicht.
  „Steigt … nicht unter“ heißt „fällt … nicht unter“. **Vorschlag:** „Fällt der Index nicht unter den Stand des Vorjahres (Promille ab 1000) …
  (`fortschreiben_rueckgang`: dann bei einem durch 5 Euro teilbaren Vorjahresbetrag nie über das Vorjahr)“.

### 4.3 `fortschreiben`: der Parameter ist der Faktor, nicht die Veränderung; „Index ab 100 %“

* **Datei und Deklaration:** Docstring `fortschreiben` („um die Veränderung des Verbraucherpreisindex in Promille … `1085` steht für eine Erhöhung um
  8,5 %“); Befund im Kopf („kein Sinken bei einem Index ab 100 %“).
* Die Veränderung in Promille wäre 85; `promille` ist der Faktor 1 + Veränderung in Promille. Das Beispiel stellt es klar, der erste Halbsatz nicht.
  Ebenso ist „Index ab 100 %“ der Faktor, nicht der Index. **Vorschlag:** „um den Faktor der Veränderung in Promille (1000 = unverändert, `1085` =
  Erhöhung um 8,5 %)“; im Befund „kein Sinken, wenn der Index nicht fällt (Faktor ab 1000 Promille)“.

### 4.4 Lesart „verlautbarter, aufgerundeter Vorjahresbetrag“ hat eine Stütze, die nicht genannt ist

* **Datei und Deklaration:** Docstring `fortschreiben`.
* Die Alternative „ungerundete Kette ab 2022“ (jedes Jahr vom ungerundeten Vorjahreswert weiterrechnen, nur zur Verlautbarung aufrunden) trifft die
  Tabelle nicht: etwa Wahlwerbung 2024 und Spendenobergrenze 2025 weichen ab. Die Tabelle stützt also die Lesart des Moduls; das könnte als
  Satz oder Satzteil stehen. **Vorschlag:** einen Satz im Docstring, wahlweise ein `decide`-Beispiel für ein Feld.

### 4.5 `frage_spendergrenze_nachrechnen`: Betrag 2025 als Zahl statt als Tabellenfeld

* **Datei und Deklaration:** `AustrianLawLean/Fragen/Parteienfinanzierung.lean`, `frage_spendergrenze_nachrechnen`.
* Die Frage stützt sich auf „2025 laut Statistik Austria 9 565 Euro“; der Satz rechnet mit der Zahl `956500`, nur das Ergebnis ist mit
  `betraege2026.spenderJahr` verbunden. Der Wert stimmt (`betraege2025.spenderJahr = 956500`), die Verbindung steht aber nicht im Satz.
  Ebenso rechnet `aufrunden5_genau_teilbar_beispiel` mit `750000`, `250000`, `24750000` statt `betraege2023.sponsoringSchwelle`,
  `betraege2023.inseratSchwelle`, `betraege2024.landtagZuschlag`. **Vorschlag:** die Felder statt der Zahlen einsetzen.

### 4.6 Leerzeile vor dem neuen Befund

* Im Kopf steht vor dem Befund „Die Rechnung des § 14 Abs 2 …“ eine Leerzeile innerhalb der Liste (schon im ersten Review genannt, 4.3); sie
  macht aus der Liste eine lockere Liste. Rein kosmetisch.

## Zusammenfassung

| Klasse | Anzahl | Funde |
|---|---|---|
| 1 (falsches Recht / Ergebnis) | 0 | |
| 2 (Behauptung nicht gedeckt) | 1 | 2.1 `site/befunde.md`: 2023 sind nur fünf von dreizehn Beträgen gerechnet, die acht Schwellen folgen 2023 nicht der Rechnung |
| 3 (fehlende Abgrenzung, schwaches Modell) | 3 | 3.1 Abweichung 2023 lesartabhängig (Betrag 2022 ohne Cent trägt alles; Index als Erklärung ausgeschlossen); 3.2 Stütze für „nächsthöheren“ nur zusammen mit Index auf eine Dezimalstelle, strikte Lesart nicht im Code; 3.3 kein Brückensatz `fortschreiben` ↔ `aufrunden5` |
| 4 (Prosa, Form) | 6 | 4.1 „vier“ statt fünf Beträge; 4.2 Verweis ohne Teilbarkeitshypothese, „steigt nicht unter“; 4.3 Faktor statt Veränderung; 4.4 Stütze der Vorjahres-Lesart nicht genannt; 4.5 Zahlen statt Tabellenfelder; 4.6 Leerzeile |

Das Zitat von § 14 Abs 2 stimmt mit dem RIS (`NOR40245754`), alle Tabellenwerte und alle Rechnungen in Docstrings und Fragen stimmen, alle Allsätze
beweisen, was ihr Docstring sagt.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `site/befunde.md`: Die Zeile sagt jetzt, dass 2023 nur die fünf Beträge gerechnet sind, die die Tabelle schon für 2022 führt, warum die acht Schwellen 2023 nicht valorisiert sind, und dass die Abweichung an der Lesart hängt. |
| 3.1 | Neue Sätze `rechnung_2023_ohne_cent` (vom Betrag 2022 ohne Cent ergeben sich alle fünf Beträge 2023) und `kein_gemeinsamer_faktor` (Kreuzmultiplikation: kein Faktor trifft Wahlwerbung und Spendenobergrenze zugleich). Docstring von `spendengrenze_2023_abweichung`, Kopf, `frage_spendenobergrenze_2023` („in der Lesart des Modells“, Klammerhinweis zum Index gestrichen, neuer Teilsatz mit 793 520 Euro) und `site/befunde.md` angepasst. |
| 3.2 | `fortschreibenStrikt` und `strikt_widerspricht_tabelle` (8 090, 2 700, 254 930 Euro statt der verlautbarten Beträge); Docstring von `aufrunden5` und Kopf: die Stütze gilt nur zusammen mit der Lesart der Veränderung auf eine Dezimalstelle. |
| 3.3 | Brückensatz `fortschreiben_eq_aufrunden5` mit Beispiel; der Kopf nennt ihn. |
| 4.1 | Kopf: „von den fünf Beträgen … alle bis auf die Spendenobergrenze“. |
| 4.2 | Docstring von `fortschreiben_nie_niedriger`: „Fällt der Index nicht …“, Verweis mit der Teilbarkeit. |
| 4.3 | Docstring von `fortschreiben` („Faktor … `1000` heißt unverändert“) und Kopf („Faktor ab 1000 Promille“). |
| 4.4 | Satz `kette_ungerundet_trifft_nicht` (Wahlwerbung 2024), im Docstring von `fortschreiben` genannt. |
| 4.5 | `frage_spendergrenze_nachrechnen` und `aufrunden5_genau_teilbar_beispiel` rechnen mit den Feldern `betraege2025.spenderJahr`, `betraege2023.sponsoringSchwelle`, `betraege2023.inseratSchwelle`, `betraege2024.landtagZuschlag`. |
| 4.6 | Leerzeile im Kopf entfernt. |

Zusätzlich bei der Endprüfung: zu jedem allgemeinen Satz (`aufrunden5_*`, `fortschreiben_*`) ein `example`, das ihn auf verlautbarte Beträge anwendet (Abschnitt „Die allgemeinen Sätze, angewandt auf verlautbarte Beträge“).
