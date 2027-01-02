# Gegenprüfung: Gem-VBG Salzburg §§ 73, 79, 82, 83, 103, 105 (2. Jänner 2027)

Methode: erst Gesetz, Fragen und Grenztage, dann Module; Gesamtfassung, Verordnungen und § 130 gelesen. Nichts gebaut (nur gelesen und von Hand gerechnet). Kein RIS-Abruf.
Hinweis zur Unbefangenheit: Beim Auszug der Fragen waren die erwarteten Werte in den Satzaussagen mit sichtbar.

## Funde (1 = verdrehte Ungleichung/Rundung, 2 = Widerspruch zum Rechtstext, 3 = überzogen/fehlender Fall, 4 = Unschärfe)

Klasse 1: keine.

1. **[2] `SbgGVBG/Befoerderung.lean`, `hdGruppe`/`hdStufe`: Ausnahme der Anlage fehlt.** Anlage, Abschnitt 2, § 6, Zeile p3: Pflegehilfskräfte mit mindestens 17 Jahren
   können nach p3 überstellt werden, „die Beförderungsbestimmungen des § 83 Abs 1 sind nach der Überstellung weiterhin anzuwenden“.
   Fall: Dienstbeginn 1.1.2008, 2025 von p4 nach p3 überstellt: `hdGruppe false ⟨2008,1,1⟩ = .p123Neu`, `hdStufe .p123Neu 228 = some 18`; richtig ist Abs 1 (Stufe 13).
   Fix: Eingabe „nach dieser Bestimmung aus der Pflegehilfe überstellt“ in `hdGruppe` (dann `.p45`, Abs-1-Tabelle), Beispiel dazu, Anlage im Kopf zitieren.
2. **[2] `SbgGVBG/Fahrtkosten.lean`, `ruhensDreissigstel` (auch `zuschussPromille`/`zuschussCent`): § 90 Abs 1 letzter Satz fehlt.**
   „Anspruch auf eine Nebengebühr kann immer nur für Zeiträume bestehen, für die auch ein Anspruch auf das Monatsentgelt besteht.“ (`LSB40031469`; der Zuschuss ist Z 12).
   Fall: 20 Tage Karenzurlaub ohne Entgelt: `ruhensDreissigstel 20 false = 0`, richtig entfällt der Zuschuss für alle 20 Tage; bei 40 Tagen liefert das Modell 11 statt 40 Dreißigstel.
   Weder modelliert noch unter `## Nicht modelliert`. Fix: Eingabe `entgeltanspruch : Bool` (ohne Anspruch `tage`), oder den Satz im Docstring als Annahme
   „Abwesenheit mit Anspruch auf Monatsentgelt“ und unter `## Nicht modelliert` nennen.
3. **[3] `Befoerderung.terminZulaessig` und Frage `frage_sbg_befoerderung_april`: zweite Lesart von Abs 3 entschieden, aber nicht genannt.**
   Text: „nur zu den Terminen 1. Jänner und 1. Juli vorgenommen und auch mit Wirksamkeit auf einen nicht länger als sechs Monate zurückliegenden Zeitpunkt“.
   Gelesen werden kann auch: vorgenommen am 1. Juli mit Wirksamkeit auf den 1. April (ein „Zeitpunkt“, kein „Termin“). Das Modell sagt fest `false`, die Frage „Nein“;
   `## Lesarten` nennt nur, ab wann die sechs Monate rechnen. Fix: Lesart „Zeitpunkt = einer der Termine“ im Kopf nennen und die Frage auf „zum 1. April vornehmen“ stellen
   (z. B. „Kann die Gemeinde am 1. April eine Beförderung vornehmen?“), oder den Fall `offen` führen.
4. **[4] `Fahrtkosten.lean`, `## Befunde`: „gibt es neben dem Fahrtkostenzuschuss … ein Jobticket schon ab mehr als 2 km“.** `jobticket` liefert höchstens `offen`: „kann“, nur mit
   Beschluss der Gemeindevorstehung. Fix: „kann die Gemeinde, wenn die Gemeindevorstehung es beschlossen hat, ein Jobticket schon ab mehr als 2 km gewähren“.
5. **[4] `Kinderdienst.lean`, `## Befunde`: „rund das Eineinhalbfache (`verordnung_ueber_gesetz`)“.** Der Satz beweist nur `g + 3570 ≤ v`, kein Verhältnis (tatsächlich rund 1,45).
   Fix: „um mindestens 35,70 € mehr (`verordnung_ueber_gesetz`)“.

## Geprüft und stimmig

* § 103: Schwellen 15 000/15 001/25 000/25 001 m, 1 % und 1,5 % von V/2 (Beamte, 3 581,20 €), drei Tage, Jobticket über 2 km, 60/100 %, +100 €, Abs 6 bis 8, Daten 16.7.2026.
* § 105: 2 km, 150 km, Abs 4a samt 8-km-Überschneidung und Deckel ab 640 km, Sätze je Zeitraum (2012, 2025, 1.8.2026), Mitfahrer bis 2024, Verpflegung, Nächtigung, Abs 10, Frist
  (10.3.2027: 30.4. ja, 3.5. nein; Ende 15.12.2026: 1.2. offen, 2.2. nein). § 130 Abs 4, 5, 28, 32, 33 passen zu den Stichtagen.
* § 73 und § 1 Abs 6 der Verordnung (alle zehn Beträge), 7 %, 10/7 %, 21 Tage; § 82 Schwellen und DKl VII Stufen 1, 3, 5, 6; § 83 Tabellen; Verordnung 10000768 berührt nichts.
* Fragen 1 bis 8 stimmen mit dem Gesetz (9 siehe Fund 3); Übersichtszeile Kilometergeld (0,50 €, Bedingungen) stimmt.
* Prüfblatt „ohne Wirkung“ nachgelesen: § 3, § 106, § 122 und § 131 stimmen. Übersehen ist nur § 90 Abs 1 letzter Satz und die Anlage zu § 83 (Funde 1, 2).
* Frühere Review-Funde 1 bis 7 sind im Code behoben (`arbeitserfolg`, Antwort „Nein“, Mitfahrer, 35,70 €, „vollbeschäftigt“, `none` vor 16.7.2026).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Anlage, Pflegehilfe) | `hdGruppe` hat die Eingabe `ausPflegehilfe`, mit Beispiel; Anlage im Modulkopf und in `stand/` genannt. |
| 2 (§ 90 Abs 1 letzter Satz) | `ruhensDreissigstel` hat die Eingabe `ohneEntgelt`; dann entfällt jeder Tag. |
| 3 (zweite Lesart Abs 3) | `terminZulaessig` gibt für einen anderen Tag in den letzten sechs Monaten `offen`; die Frage betrifft jetzt die Vornahme im März mit Wirkung ab 1. April. |
| 4, 5 (Befunde) | Text auf „kann“ und „um mindestens 35,70 € mehr“ geändert. |

Bei der Schlussdurchsicht außerdem berichtigt: Die Übersichtszeile zum Kilometergeld schloss das Kilometergeld schon aus, wenn ein
Gratis-Dienstfahrzeug zur Verfügung steht; § 105 Abs 5 stellt auf dessen Benützung ab.
