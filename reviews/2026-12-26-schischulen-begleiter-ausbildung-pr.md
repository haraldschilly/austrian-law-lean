# Zweitreview: Schibegleiter, Ausbildung, Gesellschaften und Aufsichtsorgane (Salzburg, Kärnten)

Datum: 26. Dezember 2026. Umfang: `SbgSSchG/Begleiter.lean`, `SbgSSchG/Ausbildung.lean`, `KtnSSchG/Ausbildung.lean`,
`KtnSSchG/Gesellschaft.lean`, `KtnSSchG/Aufsicht.lean`, `Fragen/SchischulenBegleiter.lean`, die Nachträge in
`KtnSSchG/Betrieb.lean`, `KtnSSchG/Schischulbewilligung.lean` und `SbgSSchG/Befugnis.lean`, der neue Eintrag in
`site/befunde.md`.

Vorgehen: Zuerst nur Normtext, Fragen und Signaturen gelesen und die Antworten samt Grenztagen selbst bestimmt, dann das
Modell. Die Ja-, Nein- und Offen-Ergebnisse der Fragen stimmen im Kern (Zusätze: Fund 3 und 4). Aus den laut Prüfblatt
wirkungslosen Stellen wurden § 36 Abs 4a, § 37 Abs 9 (Salzburg), § 1a und die Anlage (Kärnten) nachgelesen: kein
abweichendes Ergebnis. Die Abfrage ‚SchischulG Krnt‘ (VwGH) wurde wiederholt: sieben Rechtssätze, keiner nennt §§ 3a, 9, 9a
oder 16 bis 19.

Die Korrekturen aus dem ersten Review (`reviews/2026-12-26-schischulen-begleiter-ausbildung.md`) sind im Code angekommen.
Offen blieb ein Rest bei Fund 9 (hier Fund 7); die Korrektur zu Fund 1 hat Fund 5 neu erzeugt.

| Nr | Klasse | Datei, Deklaration | Befund | Vorschlag |
|---|---|---|---|---|
| 1 | 2 | `SbgSSchG/Begleiter.lean`, `praxisGenug`, `erteilung`, `sbg_begleiter_praxis_grenze` | § 22 Abs 2 lit c (ebenso § 26a Abs 2 lit c): „eine mindestens zehnwöchige Tätigkeit … aufweist, wobei mindestens zwei Drittel dieser Berufspraxis in einem Gebiet mit alpinem Charakter zurückgelegt worden sein müssen“. Das Modell misst die zwei Drittel an der gesamten eingegebenen Praxis. ‚Dieser Berufspraxis‘ kann auch die verlangten zehn Wochen meinen. Gegenbeispiel: 70 Tage, davon 47 alpin, ergibt `ja`; fünf weitere Tage mit nur 2 alpinen (75/49) ergeben ein sicheres `nein`. Mehr Praxis nimmt also den Anspruch. Diese Lesart ist nicht genannt, genannt sind nur die Kalendertage. | Ab 70 Tagen: `3 * alpin ≥ 2 * gesamt` ergibt `ja`; sonst bei `alpin ≥ 47` `offen`; sonst `nein`. Lesart im Docstring nennen, Beispiel 75/49 ändern. |
| 2 | 3 | `site/befunde.md`, neuer Eintrag zu Schibegleitern | ‚Wer in Salzburg Gäste auf der Piste begleitet, darf grundsätzlich höchstens zwölf mitnehmen‘: § 24 Abs 3 und `gruppeZulaessig` betreffen den Schibegleiter (nach § 26b den Snowboardbegleiter), nicht jeden, der Gäste begleitet (etwa ohne Erwerb oder als Bergführer). Der Satz zu Kärnten steht unter der Salzburger Überschrift und ohne den Vorbehalt des Moduls (‚Ob Unionsrecht hier etwas anderes verlangt, ist nicht geprüft‘). | ‚Wer in Salzburg als Schi- oder Snowboardbegleiter …‘. Kärnten als eigenen Eintrag mit ‚nach dem Wortlaut; Unionsrecht nicht geprüft‘. |
| 3 | 3 | `Fragen/SchischulenBegleiter.lean`, `frage_ktn_fuenfzehn` | Die Frage lautet, ob das Kind den Lehrgang besuchen ‚und gleich danach‘ zur Prüfung antreten kann. ‚Nein‘ gilt nur, wenn es bei Lehrgangsende noch 15 ist; wird es vorher 16, steht das Alter nicht entgegen (§ 9 Abs 3: „die das 16. Lebensjahr vollendet haben“). Außerdem verlangt die Antwort ‚die EU-Staatsbürgerschaft‘ ohne die Gleichstellung nach § 1a Abs 1 (etwa Staatsverträge der europäischen Integration). Ein gleichgestelltes Kind läse ‚nicht zugelassen‘. | Frage: ‚… und noch mit 15 zur Abschlussprüfung antreten?‘ Antwort: ‚EU-Staatsbürgerschaft oder eine gleichgestellte‘. |
| 4 | 3 | `Fragen/SchischulenBegleiter.lean`, `frage_ktn_gmbh` | Die Antwort sagt nur, dass der Lehrgang entfällt. Die Frage zielt auf die Unternehmerprüfung; ob § 9a Abs 2a („Anstelle des Lehrganges gemäß Abs. 1“) auch die Abschlussprüfung ersetzt, lässt das Modul ausdrücklich offen. Ein Laie kann ‚auch keine Prüfung‘ lesen. | Ergänzen: ‚Ob damit auch die Abschlussprüfung entfällt, sagt der Text nicht.‘ |
| 5 | 4 | `KtnSSchG/Aufsicht.lean`, Abschnitt ‚Geltungsbeginn‘, `verzichtWirksam` | ‚Die Funktionen geben für einen Tag vor dem 9. August 2022 `none` aus‘: `verzichtWirksam` liefert `Bool` und hat keine Stichtagsgrenze. | Als Ausnahme im Abschnitt nennen. |
| 6 | 4 | `SbgSSchG/Begleiter.lean`, `sbg_begleiter_mangel` | Docstring: ‚Fehlt eine feststehende Voraussetzung, ist die Antwort `nein`‘. Bewiesen ist das nur für `unternehmerpruefung = false`. | Docstring auf die Unternehmerprüfung beschränken oder den Satz je Voraussetzung führen. |
| 7 | 4 | `SbgSSchG/Begleiter.lean`, ‚Befunde‘, erster Punkt | ‚eröffnet schon die nur mangelhafte Teilnahme die Untersagung‘ lässt die Bedingung weg: § 25 Abs 3 „nach erfolgloser Ermahnung“; `untersagungOffenSteht nein false ja false` ist `nein`. | ‚… nach erfolgloser Ermahnung …‘ ergänzen. |

Kein Fund der Klasse 1. Keine Rechtsauskunft.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben: `praxisGenug` ist dreiwertig; reichen die alpinen Tage nur für die zehn Wochen, `offen`; Lesart im Docstring. |
| 2 | Befund auf Schi- und Snowboardbegleiter eingeschränkt; Kärnten als eigener Eintrag mit Vorbehalt. |
| 3, 4 | Fragen berichtigt und um den offenen Punkt zur Abschlussprüfung ergänzt. |
| 5 bis 7 | Kopf, Docstring und Befund berichtigt. |
