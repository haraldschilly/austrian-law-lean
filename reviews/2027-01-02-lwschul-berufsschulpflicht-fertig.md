# Review: Berufs- und Fachschulen Kärnten und Oberösterreich (2. Jänner 2027)

Methode: zuerst Normtext (K-LSchG, LGBl. Nr. 94/2026, Oö. LFSchG), dann Fragen und Signaturen, dann Diff und Module. Zusätzlich gelesen: Kärntner
landwirtschaftliche Schulverordnung (`20000290`), LFBAG 2024 §§ 18, 30, 35. Kein Lean-Lauf. Die vier Module liegen unter `AustrianLawLean/`.

## Klasse 1: falsches Ergebnis

**1.1 Neue erwachsene Lehrlinge in Kärnten bekommen `offen`.** `KrntLSchG/Berufsschulpflicht.lean`, `pflichtNeu` / `pflichtAm`.
Jede Person, die vor dem 23. 12. 2026 18 wurde, erhält `offen`, auch wenn die Lehre erst danach beginnt (geboren 2000, Lehrbeginn 1. 2. 2027).
Der neue § 21 sagt: „Die Berufsschulpflicht besteht während der Lehrzeit“, ohne Altersgrenze. Die Übergangsfrage (Wiederaufleben einer beendeten
Pflicht) kann sich nur bei einem Lehrverhältnis stellen, das vor dem 23. 12. 2026 begonnen hat. Richtig: `.besteht`.
Fix: Pflichtfeld `lehrbeginn : Datum` in `Lage`; `offen` nur bei `lehrbeginn < neuAb ∧ achtzehnter geburt < neuAb`. Dazu Beispiele für beide Seiten
und die Lesart „Übergang am 23. Dezember 2026“ sowie den Satz unter `## Befunde` anpassen.

## Klasse 2: fehlende Bedingung oder übergangene Norm

**2.1 Fachschule für Erwachsene: die Verordnung beantwortet die Frage.** `KrntLSchG/Fachschule.lean`, `vorbildungErfuellt .aufbauend`, Feld `vorbildung`.
Der Kopf sagt, die Verordnung nach § 31 Abs 4 lit b sei nicht gelesen. § 7 Abs 4 der Schulverordnung (`LKT40011084`, seit 13. 8. 2016) sagt:
„ein Lehrabschluss oder die erfolgreiche Absolvierung der 11. Schulstufe einer mittleren oder höheren Schule; bei fehlendem positiven Abschluss
ist die Ablegung einer Eignungsprüfung gemäß § 8 notwendig.“ Wer einen Lehrabschluss hat, braucht keine offene Wertung (schon § 31 Abs 4 lit b
nennt ihn). Fix: Felder `lehrabschluss`, `elfteSchulstufeErfolgreich` und die vorhandene `eignungspruefungBestanden`; Kopf, `## Nicht modelliert`
und Stand ergänzen. PRUEFBLATT fehlt diese Verordnung, obwohl `verwandt.py` sie nennt.

**2.2 Antwort „Ja“ in `frage_krnt_18` ohne die Ausnahme des § 21.** `Fragen/LandwirtschaftsschulenKrntOoe.lean`. „Berufsschule noch nicht abgeschlossen“
schließt nicht aus, dass die Pflicht durch eine Fachschule erfüllt ist; dann ist die Antwort „Nein“ (§ 21 neu, § 22 Abs 3 lit b).
Fix: in die Frage „keine Fachschule abgeschlossen und die Berufsschulpflicht nicht schon in einer früheren Lehre erfüllt“; in die Antwort
„soweit die Pflicht nicht schon erfüllt ist“.

**2.3 §§ 25 und 26 Oö. gelten nicht „nur“ für öffentliche Schulen.** `OoeLFSchG/Fachschule.lean`, Abschnitt „Nur öffentliche Schulen“.
§ 93 Abs 1 Z 4 wendet die §§ 22 bis 70 auf Privatschulen mit Öffentlichkeitsrecht an (so auch die PRUEFBLATT-Zeile zu § 93).
Fix: „öffentliche Schulen und Privatschulen mit Öffentlichkeitsrecht (§ 93 Abs 1 Z 4, mit § 93 Abs 2 und § 84)“, auch in den Docstrings von
`ordentlich` und `ausserordentlich`.

**2.4 Kärnten vor dem 23. 12. 2026: frühere Erfüllung wird übergangen.** `pflichtAlt` liest `vorherErfuellt` nicht und gibt einem unter 18-Jährigen,
der die Pflicht in einer früheren Lehre erfüllt hat, `.besteht`. § 30 Abs 1 LFBAG 2024 (`NOR40261402`) nimmt diesen Fall aus („in einem
vorangegangenen Lehrverhältnis“); sein Inkrafttreten habe ich nicht geprüft. Fix: ab dem Geltungsbeginn von § 30 LFBAG `.erfuellt`, davor `offen`.

## Klasse 3: kleiner

**3.1** `OoeLFSchG/Berufsschulpflicht.lean`, `befreiung`: `(.offen, .ja)` ergibt `befugnis`, obwohl nach § 7 Abs 1 Satz 1 eine Pflicht zur Befreiung
offen ist; bei `ja` würde daraus `geboten`. Fix: `.offen` (oder eigener Ausgang „mindestens Befugnis“).

**3.2** Ebenda: § 7 Abs 1 Satz 1 nennt „behinderte Jugendliche“. Parameter und Docstring von `befreiung` nennen das Alter nicht; ein Erwachsener mit
`behinderungUnzumutbar = .ja` erhält `geboten`, obwohl für ihn nur Satz 2 (Befugnis) trägt. In Kärnten nennt nur der Feld-Docstring den Jugendlichen.
Fix: Eingabe `jugendlich` oder die Bedingung ausdrücklich in Parameter und Docstring (beide Länder).

**3.3** `ausmassInGrenzen`: § 29 Abs 3 K-LSchG begrenzt auf „eine bis vier Schulstufen“. `.mitBerufsschulpflicht 1800 7 0` und
`.aufbauend 500 0 0` ergeben `true`. Fix: `stufen ≤ 4` und `1 ≤ stufen` bei lit b und d.

## Klasse 4: Prosa

**4.1** Kopf von `OoeLFSchG/Berufsschulpflicht.lean`: „Zeugnis … ab 28. Juni 2022 gerechnet“, aber `zeugnisVerlangbar` hat keinen Stichtag.
Fix: Stichtagsfunktion ergänzen oder „Zeugnis“ streichen.

**4.2** `frage_krnt_schulweg` stützt „Nein“ auf § 23 Abs 4 (Zuweisung); die Übertragung auf § 25 Abs 2 ist laut Kopf eine Analogie.
Fix: in der Antwort „Das Gesetz nennt die zwei Stunden bei der Zuweisung; auf die Befreiung übertragen wir sie.“

**4.3** `site/beitraege/befunde/APneu.md`, Eintrag „Berufsschulpflicht in der Landwirtschaft ohne Altersgrenze“: „dauert sie die ganze Lehrzeit“
ohne „soweit nicht schon erfüllt“ und ohne den Übergangsfall (1.1). Fix: beides in einem Halbsatz nennen.

## Ohne Fund geprüft

* Grenzen: 22./23. 12. 2026, 29. Februar, Zeugnis 28/29 Tage, Krankheit 3/4 und 7/8 Tage, 600/599 Stunden, 23/24 Monate, 120/121 Minuten,
  Zwei-Wochen-Frist (Tag 14, Wochenende offen), Strafrahmen 1000 und 720 Euro, §§ 8 Abs 1 und 26 Abs 1.
* `frage_krnt_attest`, `frage_ooe_vorher_erfuellt`, `frage_ooe_zeugnis` (§ 47 Abs 8 bestätigt § 8 Abs 2), `frage_ooe_ausserordentlich`.
* PRUEFBLATT „no effect“ nachgelesen: K-LSchG § 87, Oö. §§ 15 und 64: kein Widerspruch.
* Rechtsprechung wiederholt: ‚landwirtschaftlichen Berufsschule Befreiung‘ bei VwGH und LVwG, 0 Rechtssätze.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1.1 | Behoben: Pflichtfeld `lehrbeginn` in `Lage`; `pflichtNeu` gibt `offen` nur bei Lehrbeginn und 18. Geburtstag vor dem 23. Dezember 2026. `neu_ohne_altersgrenze`, Lesart, Befund und Beispiele auf beiden Seiten angepasst. Ein am Stichtag bestehendes Lehrverhältnis mit späterem Beginn ergibt in `pflichtAm` `none`. |
| 2.1 | Behoben: § 7 Abs 4 der Schulverordnung (`LKT40011084`) nachgelesen und modelliert (`lehrabschluss`, `elfteSchulstufeErfolgreich`, `schulausbildungDanach` in `Bewerber`, `vorbildungErfuellt`). Wer nur die Eignungsprüfung hat und weder Lehrabschluss noch Schulausbildung, ist `offen`, weil § 31 Abs 4 lit b eines von beiden verlangt. Eintrag im Stand mit Hash, Prüfblatt ergänzt. Die Änderung LGBl. Nr. 71/2026 der Verordnung betrifft § 7 nicht (gelesen, im Kopf genannt). |
| 2.2 | Behoben: Frage und Antwort von `frage_krnt_18` nennen die Ausnahme. |
| 2.3 | Behoben: Kopf und Docstrings von `OoeLFSchG.Fachschule` nennen Privatschulen mit Öffentlichkeitsrecht (§ 93 Abs 1 Z 4). |
| 2.4 | Behoben: § 30 Abs 1 LFBAG 2024 (`NOR40261402`, in Kraft seit 19. April 2024) nachgelesen; `pflichtAlt` gibt bei früherer Erfüllung ab diesem Tag `erfuellt`, davor `offen`. |
| 3.1 | Behoben: eine offene Pflicht nach Satz 1 ergibt `offen`, auch bei feststehender Befugnis. |
| 3.2 | Behoben: Eingabe `jugendlich` in beiden `befreiung`. |
| 3.3 | Behoben: höchstens vier Schulstufen bei lit b und d, mindestens eine bei lit d. |
| 4.1 | Behoben: `zeugnisVerlangbarAm` mit Stichtag ergänzt. |
| 4.2 | Behoben: Die Antwort nennt die Übertragung von der Zuweisung auf die Befreiung. |
| 4.3 | Behoben: Befund nennt die frühere Erfüllung und den Übergangsfall. |
