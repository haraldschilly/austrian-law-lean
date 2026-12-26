# Review: Oö. LVBG, Auszahlung, Überstunden, Familienfreistellungen, Abfertigung

Gegenstand: `OoeLVBG/Abfertigung.lean`, `OoeLVBG/Auszahlung.lean`, `OoeLVBG/Familienfreistellung.lean`,
`OoeLVBG/Ueberstunden.lean`, `Fragen/OoeLandesbedienstete2.lean`. Reihenfolge: zuerst Normtexte, Fragen und Signaturen, eigene
Antworten, dann Modell. Die als ausgewertet bezeichneten Fälle sind mit `lake env lean` an einer Testdatei außerhalb des
Repositorys nachgerechnet; kein Lauf des ganzen Builds.

## Eigene Antworten vor dem Blick auf das Modell (Wortlaut)

| Frage | Antwort | Modell |
| --- | --- | --- |
| 1: 15. 11. 2026 | nein, vorher (13. 11.) | gleich |
| 2: Klage im August nach Ablehnung am 1. 4. | Unterbrechung entfällt (drei Monate) | gleich |
| 3: neun Sonntagsstunden | 19 Stunden | gleich |
| 4: Meldung nach zehn Tagen | keine Überstunde, außer bei Verhinderung | gleich |
| 5: Rufbereitschaft ohne Einsatz | keine Dienstzeit | gleich |
| 6: vier Monate Verlängerung beim Kind | ja (5 + 4 = 9) | gleich |
| 7: Pflegegeld Stufe 2 | nein | gleich |
| 8: Frühkarenz im September | kein Antritt; ob die Verlängerung um vier Wochen hineinreichen darf, ist offen | Fund 8 |
| 9: Selbstkündigung ohne Anlass | keine Abfertigung | Fund 2 (wichtiger Grund) |
| 10: 27 Jahre, Dienstgeberkündigung | 36 000 Euro | gleich |
| 11: nur schriftlich | Frist damit nicht gewahrt | gleich |
| 12: Frau, 20 Jahre, 60. Geburtstag | keine Abfertigung nach § 56, Beginn nach dem 1. 9. 2003 (§ 55a) | Fund 1 |

Grenztage: 15. 8. 2026 ergibt den 14. 8.; Wochenfrist ab 2. 3. 2026 bis 9. 3.; Verlangen nach Sonntag 1. 3. bis 30. 3.;
Ausschlussfrist ab Zugang 15. 1. 2026 bis 15. 7.; § 56 Beginn 31. 8. 2003 ja, 1. 9. 2003 nein; § 21a Geltendmachung 1. 2. 2026,
Klage bis 3. 5. 2027. Diese stimmen mit dem Modell.

## Ergebnis

Staffel des § 56 Abs 9, Verhältnisse des § 24, Höchstdauern des § 47a, Pflegegeldstufen und Auszahlungstage stimmen. Funde:
sieben der Klasse 2, fünf der Klasse 3, Unschärfen der Klasse 4. Keine Funde der Klasse 1.

## Funde

### 1. Klasse 2: Die Antwort zu Frage 12 ist falsch (§ 55a statt § 56)

`Fragen/OoeLandesbedienstete2.lean`, `frage_am_geburtstag`. Wer 2026 seit 20 Jahren beim Land ist, hat um 2006 begonnen. § 56
Abs 1 gilt dann nicht, § 55a schließt ihn aus. Die Antwort sagt „offen“ und „Am Tag danach wäre der Anspruch eindeutig“. Der Satz
ruft nur `abs5Greift` auf, das den Beginn nicht kennt. Ausgewertet: `anspruch` mit Beginn 10. 3. 2006 ergibt `none`.
Vorschlag: Frage auf „seit dem Jahr 2000 beim Land“ ändern und den Satz über `anspruch` führen (am Geburtstag `none`, am Tag
danach `some (.abfertigung …)`), oder die Antwort lautet: keine Abfertigung nach § 56, es gilt die Vorsorgekasse.

### 2. Klasse 2: Die abfertigungswahrende Eigenkündigung fehlt

`OoeLVBG/Abfertigung.lean`, `ausgeschlossen`, `anspruch`, `ohne_grund_keine`, Befunde; `Fragen`, `frage_selbstkuendigung`.
OGH 9 ObA 94/16p, den das Modul nur für die Fälligkeit zitiert, führt zu § 56 Abs 2 Z 3 Oö. LVBG aus, eine Kündigung stehe der
Abfertigung nicht entgegen, »wenn aus dem Inhalt der das Arbeitsverhältnis auflösenden Erklärung klar erkennbar ist, dass der
Arbeitnehmer einen wichtigen Lösungsgrund für sich in Anspruch nimmt« (RS0060132, RS0031717), und hob zur Prüfung dieser
Voraussetzungen auf. Das Modell gibt für jede Selbstkündigung ohne Abs 3 oder 5 `some .keine`; die öffentliche Antwort zählt die
Ausnahmen ohne diese auf.
Vorschlag: `kuendigungSelbst` um eine Wertung `wichtigerGrundErklaert` ergänzen (`ja`: voll, `offen`: `none`), Rechtssätze
nachlesen und als Rechtsprechung führen, Antwort zu Frage 9 und Befund ergänzen.

### 3. Klasse 2: § 24 Abs 4a fehlt

`OoeLVBG/Ueberstunden.lean`, `teilzeitFreizeitHalbeMinuten`, `teilzeit_grenze`, Befund „Teilzeit“. Zusatzstunden bei Teilzeit
außerhalb des Normaldienstplans, Dienstplan- oder Dienstzeitrahmens Vergleichbarer sind bis zur vollen Wochendienstzeit „nach
besoldungsrechtlichen Vorschriften abzugelten“; Freizeit nur auf Antrag „binnen einer Woche“. Das Modell kennt weder die
Unterscheidung noch die Wochenfrist, und „Nicht modelliert“ nennt nur Abs 4b. Der Befund sagt außerdem, die Stunden „sind 1:1
(werktags) … auszugleichen“; Abs 4 Z 2 erlaubt auch Geld.
Vorschlag: Abs 4a modellieren (Eingaben außerhalb des Rahmens, Antragstag; ohne rechtzeitigen Antrag Geld) und den Befund
berichtigen.

### 4. Klasse 2: Erstreckung der Fristen nach § 24 Abs 3 und 6

`Ueberstunden.lean`, `mitteilungRechtzeitig`, `fristGewahrt`. Abs 3 Satz 2: „Diese Frist kann mit Zustimmung des
Vertragsbediensteten erstreckt werden.“ `mitteilungRechtzeitig` übergibt fest `none` und sagt auch bei vereinbarter Erstreckung
„nein“. Außerdem ersetzt `erstrecktBis.getD` das gesetzliche Ende auch nach vorne: Leistung 15. 3. 2026, `erstrecktBis` 1. 7.,
Ausgleich 1. 8. ergibt `some .nein`, obwohl die Frist bis 30. 9. läuft.
Vorschlag: `erstrecktBis` auch in `mitteilungRechtzeitig`; das spätere der beiden Enden verwenden.

### 5. Klasse 2: Weitere Therapie ohne „voll ausgeschöpft“

`Familienfreistellung.lean`, `hospizZulaessig`, Zweig `.weitereTherapie`. § 47a Abs 4 letzter Satz setzt voraus: „Wurde die
Maßnahme bereits voll ausgeschöpft“. `bisher` wird nicht gelesen; `.weitereTherapie false 9 0 0` ergibt `some true`.
Vorschlag: zusätzlich `9 ≤ bisher` verlangen und beidseitig belegen (8 und 9).

### 6. Klasse 2: Monatsrechnung am Monatsende

a) `Familienfreistellung.meldungRechtzeitig` und `Abfertigung.karenzfrist` rechnen „plus zehn Monate, dann Jahr minus eins“; die
Klemmung geschieht so im falschen Jahr. Antritt 29. 4. 2027: das Modell bildet den 29. 2. 2027 (kein Datum, als Tageszahl der
1. 3.) und hält eine Meldung am 1. 3. 2027 für rechtzeitig (`some .ja`); zwei Monate vor dem 29. 4. endet spätestens am 28. 2.
Antritt 29. 4. 2028, Meldung 29. 2. 2028: `some .nein`, richtig rechtzeitig. `karenzfrist` mit Ablauf 29. 4. 2027 ebenso.
Vorschlag: `⟨jahr - 1, monat, tag⟩.plusMonate (12 - n)`.
b) `letzterTag` zieht auch nach einer Klemmung einen Tag ab: Geburt 30. 11. 2025 ergibt 27. 2. 2026, und `imZeitfenster` verneint
ein Ende am 28. 2., obwohl der dritte Lebensmonat erst mit diesem Tag endet. Gleiches bei `laenge` mit Antritt 31. 1.
Vorschlag: nach einer Klemmung nicht zurückgehen, oder beide Lesarten rechnen.

### 7. Klasse 2: `ehefrist` ohne „nach seiner Eheschließung“

`Abfertigung.ehefrist` prüft nur das obere Ende. Hochzeit 20. 5. 2026, Kündigung 1. 1. 2026 ergibt `.ja`.
Vorschlag: vor der Hochzeit `.nein`, mit Grenzsatz.

### 8. Klasse 3: Frühkarenz, Fensterende als feststehend

`Familienfreistellung.imZeitfenster`, `frage_fruehkarenz`. „Die Dienstfreistellung ist darüber hinaus bis zu weitere vier Wochen
zu verlängern“ lässt offen, ob „darüber hinaus“ nur den Monat oder auch das Ende „bis längstens zur Vollendung des dritten
Lebensmonats“ betrifft. Das Modell verneint jedes spätere Ende und nennt das nicht als Lesart. Auch der genaue Tag der Vollendung
steht fest (31. 8.), während `abs5Greift` die Vollendung als zweideutig führt.
Vorschlag: als Lesart mit Gegenlesart unter „Lesarten“ nennen oder für die Verlängerung `offen`; die Antwort auf den Antritt
beschränken.

### 9. Klasse 3: Frühkarenz bei Annahme ohne Ende

`imZeitfenster`, Zweig `.annahme`: Kind geboren 1. 1. 2025, Übernahme und Antritt 1. 1. 2026, Ende 1. 1. 2031 ergibt `some true`.
Unter „Lesarten“ steht, das Ende werde nicht geprüft; dann darf das Ergebnis nicht „im Fenster“ sein.
Vorschlag: `none`, soweit das Ende hinter drei Monaten nach der Übernahme liegt.

### 10. Klasse 3: Befunde der Auszahlung sagen mehr als die Funktionen

`Auszahlung.lean`, Befund „Nicht für alle“: „sonst gibt das Modell `none`“. `anteil`, `austrittsentgelt` und
`sonderzahlungBeiAusscheiden` haben weder den Parameter `gg2001` noch eine Zeitschranke. Befund „nie später“ ist nur durch
Beispiele belegt, ein Allsatz fehlt.
Vorschlag: Befund auf `auszahltagEntgelt`, `auszahltagSonderzahlung`, `unterbrechungBleibt`, `ersatzpflichtig` beschränken; „nie
später“ als Satz beweisen oder „in den Beispielen“ schreiben.

### 11. Klasse 3: Zwei Antworten verkürzen die Bedingungen

`frage_meldung_spaet`: „Nur wenn Sie unverschuldet verhindert waren“ lässt „durch ein unvorhergesehenes unabwendbares Ereignis“
weg. `frage_klage_zu_spaet`: Die Frage nennt nicht, dass das Oö. GG 2001 nicht anzuwenden ist; die Antwort gilt nur dann
(§ 21a Abs 1).
Vorschlag: beides in den Text aufnehmen.

### 12. Klasse 3: § 25c Abs 7, Dauer der Freistellung

„Die Dauer einer Freistellung ist bei der Bemessung der Abfertigung nach § 56 nicht zu berücksichtigen.“ Das Modul zitiert aus
§ 25c Abs 7 nur die Bemessungsbasis (`Bezugsfall.zeitwertkonto`); `Fall.dauerMonate` und „Nicht modelliert“ erwähnen den Abzug
nicht.
Vorschlag: im Kommentar zu `dauerMonate` als Bestandteil der Eingabe nennen.

## Klasse 4

* `Abfertigung.Ausnahme`: Der Kommentar nennt `geburtsfrist` und `bildungskarenzfrist`; beide gibt es nicht.
* `Bezugsfall.bildungskarenz`: „§ 48a Abs 6“ gibt es nicht, der Satz steht in § 48a Abs 4. Abs 17 erfasst auch § 47a Abs 1 Z 2
  (dann Abs 16 sinngemäß); der Kommentar nennt nur Z 3, und „Nicht modelliert“ führt Abs 17 als nicht modelliert.
* `Abfertigung.muster`: „26 Jahre“, 324 Monate sind 27 Jahre.
* „Geltungsbeginn“ in `Ueberstunden` und `Familienfreistellung`: Nicht alle Funktionen geben vor dem Stichtag `none` (etwa
  `teilzeitFreizeitHalbeMinuten`, `wegfallGemeldet`, `rueckkehrZulaessig`, `laenge`).
* `ausgleichsreihenfolge` ist das Aneinanderhängen zweier schon getrennter Listen; `nacht_grenzen` belegt damit nichts aus Abs 5.
* `anspruch`, Sterbekostenbeitrag: Die Hälfte wird auf ganze Cent abgerundet, ohne dass dies genannt ist.

## Prüfblatt

Stichprobe von drei Einträgen „no effect“, am RIS-Text nachgelesen: § 1 (Ziel; Abs 3 zur Geltung neben dem Oö. GG 2001
widerspricht keinem Modul), § 19 (Überstellung), § 67 (Auszahlung der Jahresentlohnung II L, im Kopf genannt). Alle drei
bestätigt.

Wiederholte Abfrage: Entscheidungstexte „Oö. LVBG UND Abfertigung“, sechs Treffer wie angegeben. Die Folgerungen im Prüfblatt
lassen aus 9 ObA 94/16p die abfertigungswahrende Eigenkündigung aus (Fund 2).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `frage_am_geburtstag` beginnt jetzt im Jahr 2000 und führt den Satz über `anspruch` (am Geburtstag `none`, am Tag danach Abfertigung). |
| 2 | Neue Eingabe `Fall.eigenkuendigungWichtig` (`offen`: `none`), Satz `eigenkuendigung_wichtiger_grund`, Rechtsprechung, Befund und Antwort zur Selbstkündigung ergänzt. |
| 3 | § 24 Abs 4a als `ausserhalbNormaldienstplan` mit `ausserhalb_grenze`; Befund „Teilzeit“ berichtigt (Freizeit oder Geld). |
| 4 | `mitteilungRechtzeitig` nimmt `erstrecktBis`; eine Erstreckung verkürzt die Frist nie; Beispiele ergänzt. |
| 5 | Weitere Therapie verlangt neun ausgeschöpfte Monate (`9 ≤ bisher`), Grenzfall mit acht Monaten. |
| 6 | Beide Rückrechnungen klemmen im richtigen Jahr; `letzterTag` geht nach einer Klemmung keinen Tag zurück (als Lesart genannt). |
| 7 | `ehefrist` gibt vor der Hochzeit `nein`, mit Beispiel. |
| 8 | Ein Ende bis vier Wochen nach dem dritten Lebensmonat ist `offen`; Frage und Antwort entsprechend geändert. |
| 9 | Bei Annahme antwortet `imZeitfenster` höchstens `offen`, nie „im Fenster“. |
| 10 | Die Aussagen zu `none` auf die Funktionen mit `gg2001` bzw. Stichtag beschränkt; „nie später“ gestrichen. |
| 11 | Beide Antworten nennen die fehlenden Bedingungen. |
| 12 | Kommentar zu `dauerMonate` nennt § 25c Abs 7. |
| Klasse 4 | Kommentar zu `Ausnahme`, § 48a Abs 4, Abs 17, 27 Jahre, Geltungsbeginn und Rundung des Sterbekostenbeitrags berichtigt; `ausgleichsreihenfolge` gestrichen. |

