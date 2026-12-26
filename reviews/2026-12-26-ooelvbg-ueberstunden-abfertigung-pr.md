Inoffiziell, keine Rechtsauskunft.

# Zweites Review: Oö. LVBG, Auszahlung, Überstunden, Familienfreistellungen, Abfertigung

Gegenstand: `OoeLVBG/Abfertigung.lean`, `OoeLVBG/Auszahlung.lean`, `OoeLVBG/Familienfreistellung.lean`,
`OoeLVBG/Ueberstunden.lean`, `Fragen/OoeLandesbedienstete2.lean`. Reihenfolge: zuerst Normtexte, Fragen und Antworttexte, dann
Modell, dann das erste Review. Kein Lake-Lauf; die Gegenbeispiele sind am Code von Hand nachgerechnet.

## Eigene Antworten aus dem Wortlaut

Fragen 1, 2, 4 bis 8, 10 und 11 gehen wie im Modell aus. Frage 3: 19 Stunden, sofern keine Aufteilung nach einem flexiblen
Arbeitszeitmodell vorgenommen wird (Fund 6). Frage 9: keine Abfertigung, außer nach Abs 3, Abs 5 oder bei erklärtem wichtigem Grund.
Frage 12: Anspruch nach Abs 5 Z 1, am Geburtstag je nach Lesart der Vollendung.

OGH 9 ObA 94/16p ist am Entscheidungstext nachgelesen: Fälligkeit der Abfertigung mit dem Ende, Fristbeginn erst dann, und die
abfertigungswahrende Eigenkündigung als zu prüfende Voraussetzung. 9 ObA 13/21h (jede Form, alte Fassung) trifft ebenfalls zu.

## Funde

Keine Funde der Klasse 1.

### 1. Klasse 2: Meldefrist der Frühkarenz am Monatsende, noch nicht behoben

`Familienfreistellung.meldungRechtzeitig`. Die Funktion rechnet „plus zehn Monate“ und setzt danach das Jahr zurück; geklemmt wird
im falschen Jahr. Das erste Review (Fund 6a) führt beide Rückrechnungen als behoben, geändert ist nur `karenzfrist`.
Antritt 29. 4. 2027, Meldung 1. 3. 2027: gebildet wird der 29. 2. 2027 (als Tageszahl der 1. 3.), Ergebnis `some .ja`, obwohl zwei
Monate vor dem 29. 4. spätestens am 28. 2. enden. Antritt 29. 4. 2028, Meldung 29. 2. 2028: `some .nein`, richtig rechtzeitig.
Vorschlag: wie in `karenzfrist` `⟨antritt.jahr - 1, antritt.monat, antritt.tag⟩.plusMonate 10`; beide Grenzfälle als Beispiele.

### 2. Klasse 2: Frühkarenz mit Antritt nach dem dritten Lebensmonat ist „offen“

`Familienfreistellung.imZeitfenster`, Zweig `.geburt`. Das Vier-Wochen-Fenster prüft nur das Ende. Geburt 1. 6. 2026, Antritt
5. 9. 2026, Ende 20. 9. 2026 ergibt `some .offen`. § 47b Abs 1 gewährt die Freistellung „bis längstens zur Vollendung des dritten
Lebensmonats“; die weiteren vier Wochen verlängern eine laufende Freistellung („darüber hinaus“) und eröffnen keinen neuen Antritt.
Vorschlag: `.nein`, wenn der Antritt nach `letzterTag g 3` liegt, mit Grenzsatz.

### 3. Klasse 3: Ende durch Zeitablauf bei unbefristetem Dienstverhältnis fehlt

`Abfertigung.EndeArt`, `ausgeschlossen`. § 51 Abs 1 Z 5 kennt den Zeitablauf nach § 51 Abs 5 (780. Lebensmonat) und nach § 29
Abs 9 (ein Jahr Dienstverhinderung). § 56 Abs 2 Z 1 schließt nur das auf bestimmte Zeit eingegangene Dienstverhältnis aus. Für
diese Enden gibt es keine Art; wer `.zeitablauf` wählt, erhält sicher „keine“. „Nicht modelliert“ nennt das nicht.
Vorschlag: eigene Art (nicht ausgeschlossen) mit Beispiel.

### 4. Klasse 3: Offene Abs-3-Fristen lassen sich nur als „ja“ oder „nein“ weitergeben

`Abfertigung.Ausnahme`, `ehefrist`, `karenzfrist`, `anspruch`. `karenzfrist` und `ehefrist` geben `.offen` (etwa am 1. 5. 2026 im
Beispiel `karenzfrist_grenze`, oder vor 2015), `Ausnahme.karenz` und `.eheschliessung` nehmen aber `fristGewahrt : Bool`. Die offene
Lesart muss der Aufrufer still entscheiden; `anspruch` kann dafür nie `none` liefern.
Vorschlag: `fristGewahrt : Wertung`, bei `.offen` und sonst fehlendem Anspruchsgrund `none`.

### 5. Klasse 3: Sterbekostenbeitrag ohne seine Voraussetzung

`Abfertigung.anspruch`, Zweig `.tod`. Nach § 56 Abs 13 gebührt er „nur den gesetzlichen Erben“, zu deren Erhaltung der Erblasser
gesetzlich verpflichtet war; sonst „kann“ er gewährt werden. Das Modell gibt ohne diese Angabe sicher `some (.sterbekosten …)`.
Unter „Nicht modelliert“ steht nur, wer ihn bekommt.
Vorschlag: Eingabe für unterhaltsberechtigte Erben (ohne sie `none`) oder die Annahme an Ergebnis und Docstring nennen.

### 6. Klasse 3: Antwort zu den Sonntagsstunden lässt das flexible Modell weg

`frage_sonntagsstunden`. § 24 Abs 5a Z 2: 1:2 und 1:3 „oder es ist eine sonstige Aufteilung im Sinn eines flexiblen
Arbeitszeitmodells“ vorzunehmen. Die Antwort sagt ohne Vorbehalt „es sind 19 Stunden“.
Vorschlag: den Vorbehalt in die Antwort aufnehmen.

### 7. Klasse 3: Fünf Jahre bei Nichtverlängerung als „ununterbrochen“

`Abfertigung.abs5Greift`, `.nichtVerlaengert`. Abs 5 Z 1 verlangt „ununterbrochen“, Z 3 nur „bereits mindestens fünf Jahre gedauert
hat“. Das Modell liest für beide `ununterbrochenMonate`: `dauerMonate := 72`, `ununterbrochenMonate := 36`, Zeitablauf ohne
Vertretenmüssen ergibt `some .keine`. Ob zugerechnete oder frühere Zeiten zählen, sagt Z 3 nicht (Abs 12 gilt für die Höhe).
Vorschlag: in diesem Fall `.offen`, oder die Lesart mit Gegenlesart unter „Lesarten“ nennen.

## Klasse 4

* `Auszahlung.unterbrechungBleibt`: „Ein Zuerkennen nimmt die Unterbrechung nicht weg“ gilt nur innerhalb der zwölf Monate; eine
  spätere Stattgabe ohne Klage ergibt nach Z 2 `.nein`.
* `Abfertigung.Ausnahme`: § 73a wendet § 56 Abs 3 (außer Z 2 lit. b zweiter Fall) und Abs 4 auf eingetragene Partnerinnen und
  Partner an; weder Modul noch „Nicht modelliert“ erwähnen das.
* `Abfertigung`, Befund zur Selbstkündigung: Die Bedingung, dass der wichtige Grund aus der Erklärung klar erkennbar ist, fehlt
  (im Docstring des Feldes steht sie).
* `Familienfreistellung.imZeitfenster`, Annahme: Am zweiten Geburtstag sicher `nein`, während `abs5Greift` den Tag der Vollendung
  als zweideutig führt.
* `Familienfreistellung.hospizZulaessig`: Beim ersten Zeitraum wird `bisher` nicht gelesen (`false 3 6 0` ergibt `some true`).
* `Ueberstunden`: Sonntagsstunden bei Teilzeit außerhalb des Normaldienstplans fallen unter Abs 4a (Antrag binnen einer Woche) und
  Abs 5b (Verlangen binnen vier Wochen); das Verhältnis ist nicht als offen benannt. Dass die vier Wochen mit der Leistung
  beginnen, ist eine nicht genannte Lesart.
* `Ueberstunden.istDienstzeit`: „Rufbereitschaft ist keine Dienstzeit“ ohne Hinweis auf den Arbeitszeitbegriff des Unionsrechts.
* `Abfertigung`: Die verschiedenen Altersgrenzen für Männer und Frauen (Abs 5 Z 1) sind ohne Hinweis auf das Unionsrecht geführt
  (nicht geprüft).

## Prüfblatt

Drei Einträge „no effect“ am RIS-Text nachgelesen: § 1, § 19, § 67; bestätigt. Abfrage Entscheidungstexte „Oö. LVBG UND
Abfertigung“ wiederholt: sechs Treffer wie angegeben.

## Erledigung

| Fund | Behandlung |
|---|---|
| Klasse 2.1 (Monatsende Frühkarenzmeldung) | Zuerst ein Jahr zurück, dann Monate; Satz `fruehkarenz_meldung_monatsende`. |
| Klasse 2.2 (Antritt nach dem dritten Lebensmonat) | `imZeitfenster` gibt `nein`; zwei Grenzfälle ergänzt. |
| Klasse 3.3 (Ende kraft Gesetzes) | Neue Art `EndeArt.kraftGesetzes`, kein Ausschluss. |
| Klasse 3.4 (offene Frist als `Bool`) | Die Ausnahmen des Abs 3 nehmen `Wertung`; `anspruch` gibt bei offener Frist `none`. |
| Klasse 3.5 (Sterbekostenbeitrag) | Eingabe `unterhaltsberechtigteErben`; ohne solche Erben `none` (Kann-Leistung). |
| Klasse 3.6 (flexibles Modell) | Die Frage nennt die Voraussetzung. |
| Klasse 3.7 (fünf Jahre) | Gesamtdauer ab fünf Jahren mit kürzerer ununterbrochener Dauer ist `offen`. |
| Klasse 4 | Docstrings zur Unterbrechung und zur Hospiz-Verlängerung, § 73a, Befund zur Eigenkündigung, Adoption am zweiten Geburtstag `offen`, Hinweise zu Teilzeit, Arbeitszeitbegriff und Altersgrenzen ergänzt. |
