# Review vor dem PR: Berufs- und Fachschulen Kärnten und Oberösterreich (2. Jänner 2027)

Methode: zuerst Normtext, Fragen und Signaturen mit eigenen Antworten, dann die Module. Dazu LGBl. Nr. 94/2026 und 71/2026, Schulverordnung
§§ 7 und 8, LFBAG 2024 § 30. Besonders geprüft: die nach dem ersten Review eingearbeiteten Korrekturen.

Ergebnis: kein Fund der Klasse 1, ein Fund der Klasse 2, zwei der Klasse 3, vier der Klasse 4.

## Klasse 2: Aussage widerspricht dem Gesetz

**2.1** `OoeLFSchG/Berufsschulpflicht.lean`, Docstring zu `minderjaehrig_neben`: „Minderjährige sind nicht selbst verantwortlich; sie stehen
neben den Erziehungsberechtigten“. § 8 Abs 1 Satz 2: „Minderjährige Berufsschulpflichtige treten hinsichtlich dieser Pflichten neben die
Erziehungsberechtigten.“ Sie sind also selbst verantwortlich, so auch der Befund im selben Kopf.
Fix: „Minderjährige sind nicht allein verantwortlich (nie `selbst`); sie treten neben die Erziehungsberechtigten (§ 8 Abs 1 Satz 2).“

## Klasse 3: kleiner

**3.1** `KrntLSchG/Berufsschulpflicht.lean`, `pflichtAlt`: Der Zweig `vorherErfuellt` steht vor der Altersgrenze. Geboren am 1. 1. 2000,
früher erfüllt, Stichtag 10. 1. 2024 ergibt `offen` (nachgerechnet). Ob nun erfüllt oder nicht: Die Pflicht endete mit 18, es besteht keine.
Feststehendes schlägt Offenes. Fix: Im Zweig vor dem 19. April 2024 bei erreichtem 18. Lebensjahr (ohne `klemmeOffen`) `.endetMit18`, sonst
`.offen`; ein Beispiel dazu.

**3.2** Ebenda, Kopf und `pflichtAlt`: Von § 30 Abs 1 LFBAG 2024 wird nur die Ausnahme genutzt. Derselbe Satz beginnt: „Während der
Lehrzeit ist die Absolvierung der land- und forstwirtschaftlichen Berufsschule im Rahmen der bestehenden Schulvorschriften Pflicht“. Vom
19. 4. 2024 bis 22. 12. 2026 gibt das Modell Erwachsenen `endetMit18`, ohne das zu nennen. „Im Rahmen der bestehenden Schulvorschriften“
trägt dieses Ergebnis, die Lesart gehört aber ausgesprochen. Fix: ein Punkt unter `## Lesarten`: Der Satz verlängert die Pflicht nicht über
die Altersgrenze des § 21 K-LSchG alt hinaus.

## Klasse 4: Prosa

**4.1** Kopf von `OoeLFSchG/Berufsschulpflicht.lean`, `## Nicht modelliert`, nennt „§ 7 Abs 2 (Widerruf)“. Er ist modelliert
(`zuWiderrufen`, `@key 10000543/p7/abs2`). Fix: den Halbsatz streichen.

**4.2** `KrntLSchG/Fachschule.lean`, `vorbildungErfuellt .aufbauend`: Irgendeine Schulausbildung nach der Schulpflicht plus Eignungsprüfung
ergibt `ja`. § 7 Abs 4 der Verordnung nennt die Prüfung „bei fehlendem positiven Abschluss“, und das lässt sich auch nur auf die 11.
Schulstufe beziehen. Fix: diese Lesart unter `## Lesarten` nennen (der Punkt dort nennt nur den Fall ohne Schule und Lehre).

**4.3** `befugnis_keine_pflicht` zeigt nur den Fall `true true .nein .ja`, der Docstring spricht allgemein; `lehrling_pflichtig` verschweigt
im Docstring die Bedingung „nicht durch eine Fachschule“ (`durchFachschule = false`). Fix: im ersten Docstring „im Beispiel“, im zweiten die
Bedingung ergänzen.

**4.4** Befundtext der Übergabe: „Für Lehren, die damals schon liefen, und Personen, die schon 18 waren, regelt der Text den Übergang nicht.“
Das liest sich als zwei Gruppen; offen ist nur, wer beides erfüllt. Fix: „Für damals schon laufende Lehren von Personen, die schon 18 waren,
regelt der Text den Übergang nicht.“

## Hinweis (kein Fund im Modell)

Stand, Befund, Modulimporte und die Zeilen für Meldepflichten und Beträge sind für dieses Paket noch nicht im Baum. Vor dem Push einspielen.

## Ohne Fund geprüft

* Korrekturen nach dem ersten Review: `lehrbeginn` und Übergang (22./23. 12. 2026), § 7 Abs 4 der Verordnung (Fachschule für Erwachsene ist
  die Art nach § 29 Abs 4 lit d), § 30 Abs 1 LFBAG (Wortlaut der Ausnahme, 19. 4. 2024), `jugendlich`, offene Pflicht neben Befugnis,
  höchstens vier Schulstufen, `zeugnisVerlangbarAm`, Privatschulen mit Öffentlichkeitsrecht.
* LGBl. Nr. 94/2026: §§ 20 Abs 2, 21, 22 Abs 5 und Inkrafttreten am Tag nach der Kundmachung stimmen mit dem Kopf überein.
* Alle sechs Fragen und Antworten gegen die eigene Lösung; Grenzen 28/29 Tage, 3/4 und 7/8 Tage, 120/121 Minuten, 600/599 Stunden, 23/24
  Monate, Zwei-Wochen-Frist mit Wochenende, Strafrahmen 1000 und 720 Euro.
* Prüfblatt „no effect“ nachgelesen: K-LSchG §§ 40a, 62, 77, Oö. §§ 59, 97: kein Widerspruch.
* Rechtsprechung wiederholt: Norm `K-LSchG` bei den Landesverwaltungsgerichten, 0 Rechtssätze.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 2.1 | Satz heißt `minderjaehrig_nie_allein`, zeigt beide Fälle, Docstring „nie allein verantwortlich“. |
| 3.1 | `pflichtAlt`: vor dem 19. April 2024 nach dem vollendeten 18. Lebensjahr `endetMit18`; Beispiel und Lesart ergänzt. |
| 3.2 | Lesart zu § 30 Abs 1 LFBAG 2024 im Modulkopf ergänzt. |
| 4.1 | Halbsatz zum Widerruf gestrichen. |
| 4.2 | Lesart samt Gegenlesart in `KrntLSchG/Fachschule.lean` genannt. |
| 4.3 | `befugnis_keine_pflicht` jetzt für jedes `jugendlich`; Docstring von `lehrling_pflichtig` nennt die Fachschule. |
| 4.4 | Befundtext berichtigt. |
| Lean 7 | wie 2.1. |
| Lean, weitere zu diesen Dateien | Entfaltungen als ausgewiesen gekennzeichnet und aus der Modultabelle genommen; `neu_ohne_altersgrenze` spricht über `pflichtAm` an jedem Tag ab 23. Dezember 2026; Anwendungsbeispiele ergänzt. |
