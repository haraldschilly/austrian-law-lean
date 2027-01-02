# Review: Gem-VBG Salzburg §§ 73, 79, 82, 83, 103, 105 (2. Jänner 2027)

Methode: erst Gesetz, Verordnung 20001604, Fragen und Signaturen, dann die Module; Gegenbeispiele mit `lake env lean` ausgewertet. Keine Rechtsauskunft.

## Funde (1 = falsches Ergebnis, 2 = falsche oder ungedeckte Aussage, 3 = kleiner)

1. **[1] `Befoerderung.arbeitserfolg`: langer guter Erfolg ergibt `nein`.** § 79 Abs 1: „während eines Zeitraumes von zumindest sechs Monaten innerhalb eines Gesamtzeitrahmens von höchstens einem Jahr vor der Antragstellung“. Nötig sind sechs Monate **im** Rahmen; das Modell verlangt, dass der ganze Zeitraum im Rahmen **beginnt** (`antrag ≤ von + 1 Jahr`). `⟨von 1.1.2020, bis 31.12.2026, antrag 10.1.2027, termin 1.1.2027⟩ .ja` ergibt `some nein` (soll: ja), ebenso nach alter Fassung (Antrag 10.1.2026). Über `befoerdert .nein = .nein` wird daraus „keine Beförderung“. Die Lesart im Kopf („sicher nein, wenn er schon vor dem Antrag mehr als ein Jahr zurückliegt“) trägt das nicht. Fix: die Überschneidung von [von, bis] mit dem Rahmen messen.
2. **[1] Dieselbe Funktion: fortdauernder Erfolg ergibt `nein`.** `bis ≤ antrag` (neu auch `bis ≤ termin`) steht nicht im Text. `⟨1.1.2026, 31.12.2026, antrag 1.10.2026, termin 1.1.2027⟩ .ja` ergibt `some nein`, obwohl neun Monate vor dem Antrag erbracht sind. Auch das `offen` für „nur Jahresfrist vor dem Termin verletzt“ misst den Beginn statt der Überschneidung (acht Monate in beiden Rahmen ergäben dort `offen` statt `ja`).
3. **[1] Frage `frage_sbg_befoerderung_anspruch`.** Gefragt ist „Müssen Sie befördert werden?“, Antwort „Das ist offen“. § 79 Abs 6: „Auf eine Beförderung besteht kein Rechtsanspruch.“ Die Antwort ist **Nein**. `befoerdert .ja = .offen` beantwortet, ob befördert **wird**. Satz dazu: `nie_anspruch`.
4. **[1, Altfälle] `Reisegebuehren.kilometergeldCent`: Mitfahrer 2012 bis 2024 nur im Pkw.** Fassung `LSB40013229` Abs 6 Z 4: „für jede Person, deren Mitbeförderung dienstlich notwendig ist, je Fahrkilometer 0,05 €“, ohne Pkw-Beschränkung (die kommt erst 2025). `⟨2024,6,1⟩ (.motorrad 600) 100 1 .ja` ergibt `some 2400`, soll 2900.
5. **[2] `Kinderdienst.verordnung_ueber_gesetz`.** Docstring: „um mindestens 36 € über dem des Gesetzestexts“. Bei einer Gruppe sind es 115,70 − 80 = **35,70 €**; der Satz beweist `g + 3570 ≤ v`.
6. **[2] Frage `frage_sbg_leiterzulage` (und `leiterzulageCent`, `gruppenzulageCent`) ohne „vollbeschäftigt“.** Die Zulagen sind Teil des Monatsbezugs (§ 61 Abs 1), und § 89: „Nicht vollbeschäftigte Vertragsbedienstete erhalten den ihrer Arbeitszeit entsprechenden Teil des Monatsbezugs“. Eine Leiterin mit halber Arbeitszeit bekommt nicht 202,10 €. Nur der Kopf nennt Teilzeit als nicht modelliert; die Frage braucht die Bedingung.
7. **[1/2, Altfälle] `Fahrtkosten.wirksamAb`, `teilmonatCent` ohne Stichtag.** § 103 Abs 6 Satz 2 und 3 und Abs 7 gibt es erst seit 16.7.2026. `LSB40022088` hat keine solche Regel und sagt stattdessen: „Der Fahrtkostenzuschuss gebührt erstmals für den Monat der Antragstellung“ (nicht modelliert und nicht unter `## Nicht modelliert`). `wirksamAb ⟨2025,3,10⟩ … ` liefert die heutige Regel. Der Kopf sagt aber, die Funktionen nähmen `stichtag`. `Reisegebuehren.zuteilung` nennt ebenso ohne Datum Abs 4a (erst ab 16.7.2026).
8. **[3] `@nicht-modelliert p79/abs4` „(Katalog)“.** Abs 4 entscheidet, ob Bedienstete der Gruppe d befördert werden können, ist also Regelungsgehalt (AGENTS.md, Trennlinie Zulassung). Begründung ändern oder die Verwendungen als Eingabe führen.
9. **[3] Name `sonderzulage_hoechstens_zehn_prozent`.** Bewiesen sind zwei Gleichungen bei voller Verwendung an einem Tag, keine Obergrenze für alle `anteil`.
10. **[3] `@key p105/abs1` an `dienstreise`.** Abs 1 (Anspruch auf Antrag, auch Dienstzuteilung und Dienstzuweisung) bildet die Funktion nicht ab; sie setzt nur Abs 2 um.
11. **[3] Befund „erstmals gibt es einen [Kilometersatz] für Fahrräder“ (`Reisegebuehren`).** Verglichen sind nur die Fassungen ab 2012; vor 2012 verwies § 105 auf die Reisegebührenvorschrift 1955 (`LSB40010590`), die im Paket nicht gelesen ist. Besser „im Gesetz seit 2012 erstmals“.
12. **[3] PRUEFBLATT, § 91 „ohne Wirkung“.** § 103 Abs 8 deckt nur Teilzeitbeschäftigte. Bei Dienstfreistellung (§ 91 Abs 1 Z 3) gilt für die pauschalierte Aufwandsentschädigung (§ 103 Abs 5) weiter § 91 Abs 2. Das gehört unter `## Nicht modelliert`.

## Geprüft und richtig befunden

* § 103: Schwellen über 15 und über 25 km, 1 % und 1,5 %, V/2 = 3 581,20 € (35,81 € / 53,72 €), drei Tage, Antrag, Jobticket-Ausschluss; Jobticket über 2 km, 60 % / 100 %, +100 €; Abs 6 Richtung verspätet/rechtzeitig; Ruhen ab dem 30. Tag; Daten 16.7.2026.
* § 105: Dienstreise über 2 km; 150 km; Abs 4a Staffel, 69,30 €, 1 400 €, 8-km-Überschneidung; Sätze 0,15/0,25/0,50/0,15 ab 1.8.2026 und 0,50 ab 2025; Bestätigung vor Antritt; Verpflegung 5/7/9/11 Stunden, Kürzung; Nächtigung 0,7 %; Abs 10; Frist Abs 11 samt Beispielen.
* § 73 und § 1 Abs 6 der Verordnung: beide Tabellen Zahl für Zahl, 7 %, 10 %/7 %, 21 Tage.
* §§ 79 Abs 3 und 7, 82 (Monatsschwellen, Stufen, VII/1, 3, 5, 6 = 5 266,3 / 5 581,6 / 6 291,3 / 6 642,3), 83 (Tabellen, Stichtag 1.1.2008, 6/12 Jahre).
* Fragen 1, 2, 3, 4, 5, 7, 9 stimmen im Modell mit dem Gesetz.
* Verordnungen laut `verwandt.py`: keine ändert die modellierten Beträge; 10000421 betrifft nur Landesbeamte (Text gelesen).
* PRUEFBLATT: §§ 91, 106, 128 bis 130 nachgelesen (sonst stimmig, siehe 12). Abfrage `Gem-VBG`, Justiz, wiederholt: 9 Treffer, vom Gesetz nur § 120 Abs 9 genannt.

## Erledigung (2. Jänner 2027)

Die Funde wurden gegen den Text geprüft.

1. und 2. Behoben: Gemessen wird der Teil des Erfolgs im Jahr vor dem Antrag (`arbeitserfolg`); ein längerer oder weiterlaufender
   Erfolg schadet nicht.
3. Behoben: Die Antwort ist Nein.
4. Behoben: Bis 2024 zählt der Mitfahrer bei jedem Kraftfahrzeug.
5. und 6. Behoben (35,70 €; „vollbeschäftigt“ in der Frage).
7. Behoben für `wirksamAb` und `teilmonatCent` (vor dem 16. Juli 2026 `none`); bei `zuteilung` im Kommentar genannt. Die alte Regel
   zum ersten Bezug steht unter „Nicht modelliert“.
8. Behoben: § 79 Abs 4 ist als `befoerderbarD` modelliert.
9. bis 12. Behoben (Satzname, Zuordnung von § 105 Abs 1, Fahrrad-Aussage, § 91 im Prüfblatt und im Kopf).
