# Semantisches Review vom 12. Dezember 2026: PartG-Valorisierung, Rechnung des § 14 Abs 2 (`fortschreiben`)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Abschnitte 2 und 3) und `AGENTS.md` Abschnitt 3 (Lesart, Wortlauttreue, ehrliche Ergebnistypen). Das RIS wurde nicht benutzt.

## Gegenstand

* `AustrianLawLean/PartG/Valorisierung.lean`: neuer Abschnitt „Die Rechnung des § 14 Abs 2 (Lesart)“ (`aufrunden5`, `fortschreiben`,
  `aufrunden5_*`, `fortschreiben_*`, `fortgeschrieben`, `rechnung_reproduziert_tabelle`, `spendengrenze_2023_abweichung`,
  `spendengrenze_2023_eine_stufe`), dazu der neue Befund und die geänderte Zeile unter „Nicht modelliert“ im Kopf.
* `AustrianLawLean/Fragen/Parteienfinanzierung.lean`: `frage_spendergrenze_nachrechnen`, `frage_spendenobergrenze_2023`.
* Nicht geprüft: der Wortlaut von § 14 Abs 2 gegen das RIS (nur das Zitat im Kopf gelesen), Übernahme in `site/` und `stand.json`.

## Werkzeuge und Quellen

* Diff und beide Dateien gelesen. Nicht gebaut; die `decide`-Beweise habe ich nicht neu übersetzt, sondern alle Zahlen in einem
  eigenen Rechenskript (Python, exakte Ganzzahlen) nachgerechnet.
* Quelle: lokale Kopie der PDF von Statistik Austria („Valorisierung nach dem Parteiengesetz“, PDF-Datum 13. 2. 2026), mit
  `pdftotext -layout` gelesen. Index laut PDF: 2022 8,5 %, 2023 7,8 %, 2024 3,0 %, 2025 3,5 %.

## Nachgerechnet

* **Tabelle gegen Lean:** Alle Zeilen der PDF (§ 4 Abs 1 beide, § 6 Abs 1a beide, § 6 Abs 2 beide, Abs 5, Abs 6 Z 6 bis 9, § 7 Abs 1 und 2)
  für 2022 bis 2026 stimmen mit `betraege2022` bis `betraege2026` überein (Euro mal 100 in Cent; 2022: 15 870,42 und 7 935,21 Euro als
  1587042 und 793521).
* **Rechnung:** `ceil(Vorjahr * Promille / 1000 / 500) * 500` aus dem verlautbarten Vorjahresbetrag trifft für 2024, 2025 und 2026 alle
  dreizehn Felder (geprüft mit unabhängigem Skript, nicht nur dem Kernel), für 2023 aus den vier Zeilen der Tabelle von 2022 vier von fünf.
  `fortschreiben` ist richtig gerechnet: `(v*p + 499999) / 500000 * 500` ist die Aufrundung von `v*p/1000` auf ein Vielfaches von 500 (`v*p`
  ist Cent mal Promille, also 1000-fach).
* **Abweichung 2023 (Spendenobergrenze je Partei):** 793 520,91 mal 1,085 = 860 970,18735 Euro, aufgerundet auf 5 Euro 860 975 Euro; verlautbart
  sind 860 970 Euro. Die behauptete Abweichung von 5 Euro (genau eine Aufrundungsstufe) ist richtig, ebenso „860 970,19 Euro“ im Docstring
  von `spendengrenze_2023_abweichung` (gerundet). Gleich daneben ist die Rechnung bei den drei anderen Zeilen von 2023 richtig
  (803 572,5 / 17 220 / 229 590 / 8 610).
* **Fragen:** 9 565 mal 1,035 = 9 899,775 (Docstring: 9 899,78, gerundet, ebenso richtig), aufgerundet 9 900 = Tabelle 2026. Bei Index 99,0 %:
  9 565 mal 0,99 = 9 469,35, aufgerundet 9 470 Euro, also 947000 Cent (`fortschreiben 956500 990 = 947000`); „weniger als im Vorjahr“ stimmt.
  Meldeschwelle 18000 bei 1020 gibt 18500, bei 980 gibt 18000 (176,40 auf 180).

## Gesamturteil

Zahlen, Sätze und Quantoren tragen. Alle bewiesenen Allaussagen (`aufrunden5_*`, `fortschreiben_*`) sagen in Worten genau, was ihre Docstrings
sagen; „alle dreizehn Beträge“ und „2024 bis 2026“ sind durch Gleichheit der ganzen Zeile gedeckt, die Einschränkung „vom verlautbarten
Vorjahresbetrag aus, keine Kette“ steht dabei. Ein sachlicher Fehler in einer Aussage über die Lesart (Fund 2.1) und ein Beispiel mit falschem
Verb (Fund 3.1).

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 1, Klasse 4: 4.

## Klasse 1: Falsche Rechtsaussage oder falsches Modell

Keine. Die Lesart „Vorjahresbetrag mal Index, einmal aufgerundet, ein schon teilbarer Betrag bleibt“ ist als Lesart ausgewiesen (`aufrunden5`,
`fortschreiben`, Befund, `frage_spendergrenze_nachrechnen`) und stimmt mit der Tabelle überein (siehe 2.1).

## Klasse 2: Sachliche Widersprüche

### 2.1 „Die Tabelle enthält keinen Fall, der das entscheidet“ ist falsch

* **Datei und Deklaration:** `AustrianLawLean/PartG/Valorisierung.lean`, Docstring `aufrunden5` (**Lesart:** „… die Tabelle von Statistik Austria
  enthält keinen Fall, der das entscheidet“); verwandt der Befund („der Wortlaut ‚nächsthöheren‘ ist als ‚der Betrag selbst, wenn er schon
  teilbar ist‘ gelesen (Lesart)“).
* **Befund:** Die Tabelle entscheidet den Fall. Das Produkt aus Vorjahresbetrag und Index ist in drei Zeilen genau durch 5 Euro teilbar, und
  die Tabelle lässt es unverändert: Sponsoring 2024 7 500 mal 1,078 = 8 085 Euro (Tabelle 8 085), Inserate 2024 2 500 mal 1,078 = 2 695 Euro
  (Tabelle 2 695), Landtagszuschlag 2025 247 500 mal 1,03 = 254 925 Euro (Tabelle 254 925). Eine Lesart „strikt nächsthöher“ (immer mindestens
  einen Schritt über das Produkt, bei Teilbarkeit also 8 090, 2 700, 254 930) widerspricht der Tabelle in genau diesen drei Feldern; kein
  Feld spricht für sie. Das Modell hat also eine Stütze in der Verlautbarung, die der Docstring verneint (Verlautbarungspraxis, kein Wortlaut).
* **Gegenbeispiel:** `(7500 * 100 * 1078 + 499999) / 500000 * 500 = 808500`; die strikte Variante `(v*p) / 500000 * 500 + 500` gäbe 809000.
* **Vorschlag:** Im Docstring und im Befund sagen: „Die Verlautbarung rundet ein schon teilbares Produkt nicht weiter auf (Sponsoring 2024,
  Inserate 2024, Landtagszuschlag 2025); der Wortlaut sagt dazu nichts.“ Dazu ein `example` oder Satz, der die drei Felder zeigt (Lesart-
  Unterscheidung `aufrunden5 x ≠ strikt x`); jetzt ist die Lesart nur durch `aufrunden5_fix` behauptet, nicht gegen Daten abgegrenzt.

## Klasse 3: Überzogene Behauptungen, versteckte Hypothesen

### 3.1 „sinkt sie auf 180 Euro“: sie sinkt nicht

* **Datei und Deklaration:** `AustrianLawLean/PartG/Valorisierung.lean`, Docstring des `example : fortschreiben 18000 1020 = 18500 ∧
  fortschreiben 18000 980 = 18000`.
* **Befund:** Der Docstring sagt „Die Meldeschwelle 2026 (180 Euro) … bei einem Rückgang um 2,0 % sinkt sie auf 180 Euro (176,40 Euro,
  aufgerundet), nicht auf 175 Euro“. 180 auf 180 ist kein Sinken; das Beispiel zeigt gerade, dass die Aufrundung einen Rückgang um 2 % ganz
  verschluckt. Das Beispiel gehört zu `fortschreiben_rueckgang` („nicht über dem Vorjahr“), die Rechnung ist richtig, das Verb falsch.
* **Vorschlag:** „bleibt sie bei einem Rückgang um 2,0 % auf 180 Euro (176,40 Euro, aufgerundet), sinkt also nicht auf 175 Euro“; wenn ein
  echtes Sinken gezeigt werden soll, ein Beispiel mit größerem Rückgang oder größerem Betrag (der Spender-Grenze 9 565 Euro bei 99,0 %: 9 470 Euro).

## Klasse 4: Prosa und Form

### 4.1 `frage_spendenobergrenze_2023`: Antwort „Offen“ passt nicht zur Frage

* **Datei:** `AustrianLawLean/Fragen/Parteienfinanzierung.lean`. Die Frage lautet „Stimmt … mit der Rechnung des Gesetzes überein?“. Nach
  dem Modell ist die Antwort „Nein, in der Lesart von `fortschreiben` um 5 Euro nicht; ob die Verlautbarung anders rechnet, ist offen“. Das Wort
  „Offen“ vorweg wirkt, als wäre auch die Abweichung offen. Außerdem beweist das Theorem nur 2023 und 2026 (`fortgeschrieben betraege2025 1035
  = betraege2026`), die Antwort sagt „für 2024 bis 2026 stimmen alle Beträge“; 2024 und 2025 stehen nur in `rechnung_reproduziert_tabelle`
  (dort bewiesen). Vorschlag: Antwort mit „Nein, um 5 Euro“ beginnen und auf `rechnung_reproduziert_tabelle` verweisen oder die drei
  Gleichungen ins Fragen-Theorem übernehmen.

### 4.2 Index mit einer Dezimalstelle als mögliche Erklärung der Abweichung nicht genannt

* **Datei und Deklaration:** `spendengrenze_2023_abweichung`, Befund. Der Docstring nennt „anderer Ausgangswert oder andere Rundung“.
  Das Produkt liegt nur 0,19 Euro (0,00002 %) über 860 970 Euro; die Rechnung rechnet mit dem auf eine Dezimalstelle gerundeten Index
  (8,5 %), und schon ein Index knapp unter 8,5 % (der Jahresdurchschnitt ist gerundet verlautbart) ergäbe 860 970. Das ist eine Vermutung,
  kein Beleg, aber sie ist die nächstliegende und gehört als dritte Möglichkeit neben die beiden genannten (ohne sie zu behaupten).
  Die Aussage „5 Euro weniger“ bleibt davon unberührt.

### 4.3 Falsche Verweise und Zeichensetzung

* `fortschreiben_nie_niedriger`: „kann er sinken, aber nur so weit, wie der Index fällt (nächste Aussage)“. Die nächste Aussage ist
  `fortschreiben_unveraendert`; die Schranke nach unten ist `fortschreiben_zwischen` (Produkt erreicht), `fortschreiben_rueckgang` gibt nur
  die obere Schranke. Verweis richtigstellen.
* Befund im Kopf: „… aus dem jeweiligen verlautbarten Vorjahresbetrag, (2024 bis 2026 alle dreizehn Beträge als Gleichheit der Zeile)
  ausgenommen die Spendenobergrenze …“: Komma vor der Klammer, Satz verliert den Faden; außerdem steht eine Leerzeile vor dem Punkt (Listenbruch).
  „2023 bis 2026 alle Beträge der Tabelle“ gilt für 2023 nur für die fünf Zeilen, die die Tabelle für 2022 führt (die Schwellen kamen erst 2023,
  ohne Vorjahresbetrag); der Docstring von `fortgeschrieben` sagt das richtig, der Befund sollte es auch sagen.

### 4.4 Quellenangabe

* Der Befund nennt „PDF von Statistik Austria, abgerufen am 12. 12. 2026“, der Kopf „abgerufen am 9. Dezember 2026 unter …Valorisierte_Betraege_Parteiengesetz_2012_2026.pdf“.
  Dieselbe PDF (PDF-Datum 13. 2. 2026) zweimal mit zwei Abrufdaten; ein Datum und eine Adresse genügen.

## Quantoren und Jahre: geprüft, in Ordnung

* „für jeden Betrag und jeden Index“ (`fortschreiben_teilbar`, `_zwischen`, `_kleinster`, `_mono_*`): wirklich `∀ v p : Nat`, ohne Zusatzhypothese.
* „kein Sinken bei einem Index ab 100 %“: `1000 ≤ p`, `∀ v`; richtig (auch ohne Teilbarkeit von `v`). `fortschreiben_rueckgang` trägt `v % 500 = 0`,
  Docstring nennt es. `fortschreiben_unveraendert` ebenso.
* „alle dreizehn Beträge … 2024, 2025, 2026“: `fortgeschrieben betraege2023 1078 = betraege2024` usw. ist Gleichheit der Struktur mit 13 Feldern.
* Die Lesart-Kennzeichnung „Lesart der Rechnung, nicht ihre amtliche Verlautbarung, ersetzt `betraege` nicht“ ist ehrlich und richtig; `betraege`
  liefert weiter `none` für 2027.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Klasse 2 (Docstring `aufrunden5`: Tabelle entscheide den Fall nicht) | Docstring und Befund berichtigt; neuer Satz `aufrunden5_genau_teilbar_beispiel` (Sponsoring 2024, Inserat 2024, Landtagszuschlag 2025). |
| 3.1 Klasse 3 (Beispiel „sinkt auf 180“) | Text berichtigt: bleibt bei 180 Euro. |
| 4.1 Antwort „Offen“ | Antwort in `frage_spendenobergrenze_2023` lautet „Nein, um 5 Euro nicht“; Satz nennt 2026 statt 2024 bis 2026; Hinweis auf eine Dezimalstelle des Index als mögliche Ursache. |
| 4.2 | Als Möglichkeit in der Frage genannt, nicht als Behauptung. |
| 4.3 | Verweis `fortschreiben_nie_niedriger` berichtigt; Befund neu gefasst (2023 nur die Zeilen, die 2022 führt). |
| 4.4 | Ein Abrufdatum im Befund entfernt. |
