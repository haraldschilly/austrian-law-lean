# Review: Steiermark Landeslehrer (stmk-lehrer-diensthoheit)

Geprüft gegen die abgerufenen Texte (20000194, 20000558, 20000210) und den RIS-Zwischenspeicher. Klassen: 1 falsche Antwort, 2 falsche oder überzogene Behauptung, 3 Wortlaut/Stil, 4 Kleinigkeit.

## Klasse 1

**F1. `Verordnung.abstufung` (damit `vorrueckungPunkte`, `berufsbiografieRangPunkte`, `inspektionRangPunkte`, `persoenlichkeitRangPunkte`, `stellungnahmePunkte`), `frage_vorrueckung_zehnter_rang`.**
§§ 2, 4 Abs 2, 5, 6 Abs 1, 7 Abs 2 und 3: „wobei keine Punkteabzüge erfolgen“. Das ist die Untergrenze 0. Das Modell lässt den Halbsatz weg, gibt `none` und antwortet zum zehnten Rang ‚offen‘; der Kopf behauptet, der Text nenne keine Untergrenze.
Vorschlag: ab Rang 1 `Nat`-Subtraktion (`some 0`); `vorrueckung_endet_bei_null`, Beispiel Rang 8, Frage, Kopf (auch das ungenaue Zitat „je weitere … um je 20 Punkte weniger“), PRUEFBLATT und ABGLEICH ändern.

**F2. `Verordnung.persoenlichkeitRangPunkte`: Schluss von § 6 Abs 1 fehlt.**
„Diese Punkte sind zu summieren. Nach der sich daraus ergebenden Gesamtsumme ist eine endgültige Reihung vorzunehmen. Die/Der Erstgereihte erhält die Maximalpunktezahl von 400, die/der Zweitgereihte 300 und die/der Drittgereihte 200 Punkte“, jede weitere 20 weniger. Das Modell endet bei der Summe. Beispiel: fünfmal Rang 4 ergibt 150, die Z 2 ist aber der Wert nach dem Endrang (Rang 4: 180).
Vorschlag: `persoenlichkeitEndrangPunkte` (400, 300, 200, 180, …, mindestens 0), mit Beispiel; Doc-Kommentar: die 80er-Werte dienen nur der Reihung.

**F3. `frage_musik_befristung`, `frage_musik_leitung` (auch `befristungPruefen`, `leiterLehrverpflichtung`).**
§ 1: Das Gesetz gilt nur für Personen, die bis 31. Juli 2014 aufgenommen wurden und keine Erklärung abgegeben haben. Die Fragen sagen ohne Einschränkung ‚Nein‘ bzw. ‚Ja‘ zu einer heute beginnenden Lehrerin und zu jeder Leitung; für später Aufgenommene gilt dieses Gesetz nicht. `geltungsbereichFestgestellt` wird nirgends verwendet.
Vorschlag: Voraussetzung in Frage und Antwort nennen und in den Satz aufnehmen.

**F4. `leiterLehrverpflichtung`, `frage_musik_leitung`: Ausnahme § 8a Abs 3 fehlt.**
„Abweichend von § 8 Abs. 7 kann das Ausmaß der Lehrverpflichtung einer gemeinsamen Leiterin/eines gemeinsamen Leiters auf insgesamt bis zu fünf Wochenstunden reduziert werden.“ Das Modell sagt stets 18 oder 12. Der Kopf behauptet, § 8a sei ‚als Eingaben‘ vorhanden; es gibt keine.
Vorschlag: Eingabe `gemeinsameLeitung` (dann Ermessen, Reduktion bis auf fünf), oder Ausschluss in Doc-Kommentar und Frage nennen und den Kopf berichtigen.

## Klasse 2

**F5. `befristungPruefen`, Zweig `vorherUnbefristetAnderswo`.** § 4 Abs 3 Satz 2 erlaubt nur, „von dieser Befristung“ abzusehen. Das Modell gibt auch für 2 oder 13 Monate `ermessen` (so in `frage_musik_befristung`). Ob außerhalb des Rahmens befristet werden darf, sagt der Text nicht.
Vorschlag: `ermessen` nur für `.unbefristet`; 3 bis 12 `rahmenEingehalten`; sonst `nichtGeregelt`, als Lesart ausweisen.

**F6. Köpfe und `…Stichtag`-Funktionen: ältere Fassungen liegen inzwischen im Zwischenspeicher, ‚nicht gelesen‘ ist überholt.**
§ 1 StLLDAG alt (`LST40003022`): Tabelle und Abs 6 gleich. § 7 alt (`LST40033490`): Sätze gleich, Bildungszulage 100 Schilling. § 10 alt (`LST40033491`): Abs 3 gleich. § 8 alt (`LST40003180`, `LST40026897`): Abs 7 gleich, aber Abs 4 bis 13. 9. 2020 „sechs Unterrichtsstunden“, seit 14. 9. 2020 sieben.
Folge: `vorrangStichtag`, `leiterdienstzulagePromilleStichtag`, `uebergangsPauschaleStichtag`, `leiterLehrverpflichtungStichtag` verweigern unnötig; `tagesmassEingehalten 7 = true` gilt erst ab 14. 9. 2020 (der Kopf datiert Abs 4 auf 14. 10.).
Vorschlag: Fassungen abgleichen, Köpfe, Fragentext und PRUEFBLATT berichtigen, Tagesmaß datieren. Der 450-Überlapp besteht laut altem § 10 von Anfang an.

**F7. Kopf von `Verordnung.lean`: „§ 1 bis § 8 sind vollständig erfasst“.** Es fehlen § 4 Abs 1 (zweitägig zu je acht Stunden, ein Punkt je Aktivität, höchstens 50/50/100), § 6 Abs 2 (Feststellung ‚nicht geeignet‘; `vorrang` kann eine solche Person vorne reihen) und der Schluss von § 6 Abs 1 (F2).
Vorschlag: rechnen (§ 4 Abs 1 ist einfach) oder unter ‚Nicht modelliert‘ nennen.

**F8. `uebergangsPauschale`, `Uebergang.nichtEinschlaegig`, Befundzeile in `site/beitraege/befunde/APneu.md`.** § 10 Abs 3 gilt nur für Leiter, die bei Inkrafttreten im Dienst standen, „unbeschadet ihrer bisherigen Leiterzulage“. Dieser Halbsatz fehlt im Doc-Kommentar, die Voraussetzung ist keine Eingabe, die Befundzeile nennt sie nicht. Dass unter 151 Stunden § 7 Abs 2 gilt, sagt der Text nicht ausdrücklich.
Vorschlag: Eingabe oder Annahme an der Definition, Halbsatz ergänzen, Befund ‚für Leiter, die 1991 schon im Dienst waren‘, den Satz über § 7 Abs 2 als Lesart.

**F9. Kopf von `Gesetz.lean`, Geltungsbeginn:** „§ 4a und § 4b ab 1. 9. 2025 bzw. 17. 8. 2021“ vertauscht die Daten: § 4a ab 17. 8. 2021 (§ 6), § 4b kam mit LGBl. Nr. 68/2025.

**F10. `leiterdienstzulage_monoton` und Beispiel davor.** ‚Je größer …, desto höher‘ überzieht: bewiesen ist nur ≤ (Stufen). ‚Die Pauschale des Übergangs steigt …‘ hat keinen Satz, nur Einzelwerte. Vorschlag: ‚sinkt nie‘; beim Beispiel nur die Grenzwerte nennen.

## Klasse 3 und 4

**F11 (3). Kopf von `Verordnung.lean`, Lesart zu § 7:** Eine ungültige Stellungnahme ist als Ganzes ungültig (niemand bekommt für sie Punkte); ein ‚Rang unter den gültigen‘ ergibt keinen Sinn. Vorschlag: `rang` ist der Platz in dieser einen Stellungnahme.
**F12 (3). Eigene Wörter in Gesetzesanführung** („erster“, „erlaubt“, „0 Prozent“ in `Gesetz.lean`, `Dienstrecht.lean`, `Besoldung.lean`): ‚…‘ verwenden.
**F13 (4). `verwendungRangPunkte 0 = 0`**, sonst ist Rang 0 überall `none`. Zeiten als Schulleitung an anderer Schulart (§ 3 Abs 1 nennt keinen Faktor dafür) unter ‚Nicht modelliert‘ erwähnen.

## Gegenprüfung (richtig befunden)

- Tabelle § 1 Abs 1: 50, 50, 50, 200, 100; fünfmal 80; 100, 50; Summe 1 000. Gleichstand: Z 2, dann Z 1 lit c, sonst `nichtGeregelt`.
- Verordnung: § 1 (50/0), § 3 (15/5/20 Hundertstel; 50/30/10/0), Anfangswerte der §§ 2, 4 Abs 2, 5, 6 (je Kriterium), 7 bis zum Wert 0; § 8.
- § 4 Abs 3: Grenzen 2/3 und 12/13 Monate. § 8: 24, 50 Minuten, 1,5, 150/151.
- § 7 Abs 2: 200/201, 300/301; Bildungszulage 727 Cent. § 10 Abs 3: 150/151, 250/251, 350/351, 449, 450 doppelt, 451.
- `geltungsbereichFestgestellt` entspricht § 1 Satz 2. Die wörtlichen Gesetzeszitate stimmen (Ausnahme F1).

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 Untergrenze 0 | `abstufung` sinkt nie unter 0; `vorrueckung_endet_bei_null`, Beispiele, Frage angepasst; PRUEFBLATT und ABGLEICH geändert |
| F2 Endrang § 6 Abs 1 | nicht modelliert, im Kopf und im Docstring von `persoenlichkeitRangPunkte` genannt |
| F3 Geltung Musiklehrergesetz | Frage neu: Geltung für 2026 verneint; `geltungsbereichFestgestellt` in einem Satz |
| F4 § 8a Abs 3 | nicht modelliert, Frage auf die nicht gemeinsame Leitung beschränkt |
| F5 Befristung bei Ausnahme | Ausnahme nur für unbefristete Begründung; Dauer außerhalb des Rahmens `nichtGeregelt` (Lesart) |
| F6 ältere Fassungen | nicht abgeglichen. Nur Datum des Tagesmaßes (§ 8 Abs 4: seit 14. 9. 2020) und die Köpfe berichtigt; die Stichtag-Funktionen bleiben bei `nichtGelesen`/`none` |
| F7 Vollständigkeit Verordnung | § 4 Abs 1 und § 6 Abs 2 als nicht modelliert genannt |
| F8 Übergang § 10 Abs 3 | Halbsatz „unbeschadet“ und Annahme zum Dienstbeginn im Docstring; Befund auf Leiter von 1991 eingegrenzt |
| F9 Daten § 4a und § 4b | berichtigt |
| F10 Monotonie | Satz heißt `leiterdienstzulage_sinkt_nie`; Beispiel auf die Grenzen beschränkt |
| F11 Lesart § 7 | umformuliert: `rang` ist der Platz einer gültigen Stellungnahme |
| F12 eigene Wörter in Gesetzesanführung | nicht geändert (Stilfund, Klasse 3; offen) |
| F13 Rang 0 | Kommentar im Docstring; Typ unverändert (offen) |
