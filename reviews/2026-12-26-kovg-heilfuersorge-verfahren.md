# Semantisches Review vom 26. Dezember 2026: KOVG Krankenversicherung, Auszahlung, Verfahren (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/KOVG/Krankenversicherung.lean`, `AustrianLawLean/KOVG/Auszahlung.lean`, `AustrianLawLean/KOVG/Verfahren.lean`,
`AustrianLawLean/KOVG/Frist.lean` und in `AustrianLawLean/Fragen/KriegsopferHeilfuersorge.lean` die Fragen zu §§ 62 bis 75, 86 bis 109.
Die übrigen Fragen und Module sind nicht Teil dieses Reviews.

## Prüfumfang

* Zuerst Normtext, Fragen, Signaturen und Grenztage, dann Vergleich mit dem Modell. Dazu gelesen: §§ 30, 54, 66, 111, 115.
* Prüfblatt: §§ 76, 77, 91, 91a, 94 nachgelesen (§ 91: siehe 4.7).
* Rechtsprechung: Abfrage ‚KOVG § 74‘ (VwGH und OGH) wiederholt, 1 und 0 Treffer wie angegeben.
* Kein `lake build`; die Gegenbeispiele sind von Hand nachgerechnet. `tools/stellen.py` ausgeführt.

## Gesamturteil

Keine verdrehte Ungleichung. Die Wochentage und Monatsgrenzen der Beispiele stimmen. Fünf Stellen widersprechen Text oder eigener
Prosa, mehrere Verweise und Voraussetzungen fehlen. Vor dem PR beheben.

## Klasse 1

Kein Fund.

## Klasse 2: Widersprüche

### 2.1 `Krankenversicherung.hauptversicherter` (Z. 201): Waisen mit verschiedenen Renten

§ 74 Abs 3: ‚kommen für die Versicherung nur Waisen in Betracht, so gilt die jüngste Waise als Hauptversicherter.‘ Der Halbsatz hat keine
Bedingung zur Rentenhöhe und geht der Grundregel vor. Das Modell gibt bei `[⟨60000, 3000, true⟩, ⟨50000, 2000, true⟩]` `none` statt
der Waise mit Alter 2000. Annahme (2) im Kopf ist in sich widersprüchlich (‚Lesart, dass sie auch bei verschiedenen Rentenhöhen die
jüngste Waise bestimmt … gibt das Modell `none`‘).
Behebung: bei `alle.all (·.waise)` immer die jüngste; Zweig mit `rentenCent`-Vergleich, Annahme (2), Docstring und den Fall in
`hauptversicherter_faelle` anpassen.

### 2.2 `Verfahren.fristWahrt` (Z. 235) und `bescheidAufAntrag` (Z. 79): AVG-Verschiebung bleibt offen

Annahme (2): ‚Die Fristen des § 93 Abs 3 und § 86 Abs 1 folgen dem AVG (Verschiebung nach § 33 Abs 2 AVG)‘. Der Code nutzt
`rechtzeitigMitOderOhneVerschiebung`, also die offene Lesart ohne Verschiebung (laut deren Docstring etwa für Höchstfristen der
Behörde). Gegenbeispiel: Zustellung 7. 3. 2026, Ende Samstag 18. 4., Beschwerde Montag 20. 4.: nach § 33 Abs 2 AVG rechtzeitig, das
Modell sagt `offen` (`sechs_wochen_rechtsmittel`; ebenso 8. 6. in `antrag_zwei_monate`).
Behebung: für beide Parteifristen das verschobene Ende `fristendeAvg33` als einziges Ende verwenden und die Beispiele anpassen (oder
Annahme (2) und die offene Lesart begründen; für § 93 Abs 3 gibt es dafür keinen Grund).

### 2.3 `Auszahlung.innehaltenStaatsbuergerschaft` (Z. 257)

a) Docstring: ‚`offen`, solange … die Frist noch läuft‘. Code und `staatsbuergerschaft_frist` geben bei `erklaerung = none` und `tag`
innerhalb der Frist `.nein`. `.nein` ist richtig; den Halbsatz streichen.
b) `⟨2026,3,2⟩ ⟨2026,5,1⟩ (some ⟨2026,9,3⟩)` gibt `.ja`: am 1. Mai, mitten in der Frist, wird innegehalten, weil die Erklärung erst im
September kommt. Für `tag` bis zum Fristende muss `.nein` herauskommen, unabhängig von `erklaerung`.
c) Nach verspätetem Einlangen bleibt es für jeden späteren `tag` bei `.ja`. § 100 Abs 3 sagt nicht, ob das Innehalten dann endet
(Schweigen ist nicht ‚ja‘): für `tag` ab dem Einlangen `.offen`.

### 2.4 `Auszahlung.darfEingestellt` (Z. 93): Unerlässlichkeit für jede Untersuchung

Annahme (1) verlangt die Unerlässlichkeit ‚für stationäre Untersuchungen‘ (VwGH 81/09/0015, dort eine stationäre Untersuchung). Der
Code verlangt `unerlaesslich` immer. Im Wortlaut steht ‚unerläßlichen‘ nur bei den Angaben. Gegenbeispiel: unbegründetes Fernbleiben von
einer ambulanten, zumutbaren, nicht unerlässlichen Untersuchung nach Belehrung: Text ‚kann … abgelehnt‘, Modell `.nein`.
Behebung: Art der Mitwirkung (ambulante Untersuchung, stationäre Untersuchung, Angaben) als Feld; `unerlaesslich` nur für die beiden
letzten, `zumutbar` nur für Untersuchungen.

### 2.5 `Auszahlung.sonderzahlungCent` (Z. 286) gegen `sonderzahlungBerechtigt` (Z. 294)

§ 109 Satz 2 gibt Schwerbeschädigten mit Taschengeld (§ 56 Abs 4) eine Sonderzahlung, gerade wenn sie nicht die Rente beziehen.
`sonderzahlungCent … false …` gibt ihnen `some 0`, `sonderzahlungBerechtigt false true` gibt `true`. Die Höhe nennt Satz 2 nicht.
Behebung: beide zusammenführen; Taschengeld ohne Rentenbezug ergibt `none` (Höhe nicht geregelt), weder Rente noch Taschengeld `some 0`.

## Klasse 3: fehlende Voraussetzungen und überzogene Behauptungen

### 3.1 `Krankenversicherung.ersatzpflichtCent` (Z. 234): Verweis auf § 54 fehlt

§ 74 Abs 5 letzter Satz: § 54 ist sinngemäß anzuwenden. § 54 Abs 1: kein Rückersatz ohne Verschulden bei gutem Glauben; Begrenzung auf
drei Jahre (außer Erschleichen); Abs 4: Absehen möglich. Das Modell gibt bei jeder Unterlassung ohne Urkunde den vollen Schaden. Zudem
nennt der Docstring einen Parameter `ursaechlich`, den es nicht gibt; andere fehlende Ursächlichkeit als die Urkunde ist nicht
abbildbar. Behebung: Parameter `ursaechlich`, `verschuldenOderBoesglaeubig : Wertung`, Ergebnis dreiwertig; die Dreijahresgrenze
modellieren oder ausdrücklich unter ‚Nicht modelliert‘ nennen und Abs 5 Satz 2/3 entsprechend taggen.

### 3.2 `Auszahlung.mitOfg` (Z. 196) und § 65 Satz 2

a) Der zweite Halbsatz (Bemessung nach der durch beide Ereignisse insgesamt bedingten MdE) fehlt ganz, auch unter ‚Nicht modelliert‘;
`@key p65/t1` beansprucht ihn. Behebung: Funktion für die maßgebliche MdE (Gesamt-MdE ist Eingabe, da keine Addition angeordnet ist).
b) Der Parameter `art` nennt nicht, welche Rente auf der OFG-Seite steht. `.beschaedigten false → .nurKovg` (‚Es gebührt nur die Rente
nach dem KOVG‘) ließe auch eine OFG-Hinterbliebenenrente aus einem anderen Ereignis entfallen; Satz 2 sagt nur, dass die
Beschädigtenrente allein nach dem KOVG gebührt. Behebung: Konstruktor und Docstring auf ‚die Beschädigtenrente nur nach KOVG‘ fassen
oder beide Seiten als Eingaben führen, sonst `nichtGeregelt`.

### 3.3 `Krankenversicherung.beginnVorlaeufig` (Z. 125): § 69 fehlt

§ 71 Abs 2: kein Recht, wenn der Werber auf Grund anderer Vorschriften ‚oder auf Grund des § 69‘ versichert ist. Die Eingabe heißt
`andersVersichert`, im Docstring ‚anderweitig‘, und in `versicherung` bedeutet derselbe Name nur ‚andere gesetzliche Vorschriften‘
(§ 70). Ein nach § 69 Versicherter mit `false` bekommt die vorläufige Versicherung. Behebung: zweiter Parameter `nach69Versichert`.

### 3.4 `Auszahlung.ueberweisungZulaessig` (Z. 237): Antrag fehlt

§ 98 Abs 1 Satz 2: Überweisung nur ‚Auf Antrag‘ auf ein Konto bei der PSK oder einem anderen inländischen Kreditinstitut. Beides fehlt;
`some true` heißt ‚zulässig‘. Abs 2 nennt nur notwendige Bedingungen. Behebung: `antrag` und `inlaendischesKonto` als Eingaben.

### 3.5 Sonderzahlung: Satz und Frage zeigen die Ausnahme nicht

`pauschale_ausgenommen` und `frage_sonderzahlung` geben nur die Eingabe `renteCent` zurück; das Pauschale kommt in keiner Funktion vor.
Befund und Name behaupten mehr als bewiesen. Behebung: `sonderzahlungCent` nimmt Rentengebührnisse und `pauschaleCent` getrennt,
Ergebnis ist vom Pauschale unabhängig, Satz mit zwei verschiedenen Pauschalbeträgen.

### 3.6 `frage_nachzahlung`: zweiter Teil nicht im Satz

Die Antwort sagt auch ‚zurückzahlen muss ich dabei nichts‘; der Satz prüft nur `nachzahlungAb`. Behebung: Konjunktion mit
`rueckersatzBeiAmtswegigerAenderung = false` oder den Halbsatz streichen. `frage_doppelt_versichert` fragt nach dem Beitrag, der Satz
zeigt nur `some .keine` (den Zusammenhang stellt keine Funktion her).

## Klasse 4: kleinere Punkte

1. `tools/stellen.py` meldet für diese Module Fehler: § 68 Z 1 bis 3, § 69 Abs 2, § 73 Abs 2 (Verweis auf § 30 Abs 3, fehlt auch unter
   ‚Nicht modelliert‘), § 74 Abs 4, § 90 Abs 2 und 3, § 92 (Einleitung, Z 2a). Auch `Rehabilitation` und `Heilfuersorge` haben Fehler.
   Dazu fehlen die `stand/`-Einträge aller NOR-Nummern und in den Modulen die Zeile `-- Modultabelle:`.
2. Kopf `Krankenversicherung`: ‚§ 73 Abs 1 Satz 3 (Ausgleich) nur als Differenz‘ und ‚§ 74 Abs 4 … als Feststellung‘; beides gibt es im
   Code nicht.
3. `nachzahlungAusgeschlossen` (Z. 116): ‚beide Tage eingeschlossen‘ und zugleich ‚der Befolgungstag nicht mehr erfasst‘. Richtig:
   von `ab` (eingeschlossen) bis vor `befolgt`.
4. `anrechnung` (Z. 158): welcher Betrag `gesamtA` ist (Regel Satz 1) und welcher `gesamtB` (Umkehr), steht nirgends.
5. Konstanten und Identitäten sind kein Modell (`AGENTS.md`): `krankenUndWochengeld`, `unterhaltsrenteOfgEntfaellt`,
   `rueckersatzBeiAmtswegigerAenderung`, `einkommensteuerpflichtig`, `vertrauenspersonZuzulassen` (gibt `gewuenscht` zurück).
6. `fristWahrt`, `anzeigeRechtzeitig`, `bescheidAufAntrag`: nirgends steht, dass `einbringen` bzw. `anzeige` bei Postaufgabe der Tag der
   Übergabe an den Zustelldienst ist (§ 33 Abs 3 AVG). Sonst gilt eine am 17. 4. aufgegebene, am 20. 4. eingelangte Beschwerde als
   verspätet.
7. Prüfblatt: § 91 ist nicht ‚keine Folge‘ (Entlohnungsanspruch außer für Bedienstete, Kosten trägt der Bund); § 91a enthält
   Mitwirkungs- und Auskunftspflichten. § 76 und § 77 (Ermessen, Ermächtigung) und § 94 (Besetzung) sind vertretbar. § 115 hat Abs 20
   (§ 90a), das Prüfblatt nennt nur Abs 1 bis 19. Zu § 111 Abs 2: die Docstrings von `Person` (§§ 68, 69) nennen eingetragene Partner
   nicht.

## Erledigung

Die ebenfalls geprüften Module zu §§ 21 bis 32 (berufliche Maßnahmen, Heilfürsorge) sind nach einem eigenen Review mit zehn Funden
der Klassen 1 und 2 aus diesem Beitrag herausgenommen; die Fragen dazu ebenfalls. Die Fragen dieses Beitrags stehen jetzt in
`AustrianLawLean/Fragen/KriegsopferVerfahren.lean`.

| Fund | Erledigung |
|---|---|
| 2.1 | `hauptversicherter`: nur Waisen ergibt immer die jüngste; Annahme, Docstring und Beispiel angepasst. |
| 2.2 | `fristWahrt` und `bescheidAufAntrag` rechnen mit dem nach § 33 Abs 2 AVG verschobenen Ende; Beispiele an beiden Rändern. |
| 2.3 | `innehaltenStaatsbuergerschaft`: bis zum Fristende `nein`, nach verspätetem Einlangen `offen`. |
| 2.4 | `Mitwirkung` hat die Art des Auftrags; die Unerlässlichkeit zählt nur bei Angaben und stationärer Untersuchung. |
| 2.5 | `sonderzahlungCent` und die Berechtigung zusammengeführt; Höhe beim Taschengeld `none`. |
| 3.1 | `ersatzpflicht` mit Ursächlichkeit, Verschulden und gutem Glauben, dreiwertig; Dreijahresgrenze und Raten unter „Nicht modelliert“. |
| 3.2 | `bemessungsMde` für die Gesamtminderung; eigener Ausgang `beschaedigtenrenteNurKovg`. |
| 3.3 | `beginnVorlaeufig` hat den Ausschluss nach § 69. |
| 3.4 | `ueberweisungZulaessig` verlangt Antrag und inländisches Konto. |
| 3.5 | Das Pauschale ist ein eigener Parameter; `pauschale_ausgenommen` beweist die Unabhängigkeit. |
| 3.6 | Beide Fragetexte sagen nur noch, was der Satz zeigt. |
| 4.1 | Stellen zugeordnet, Stand-Einträge und Modultabelle ergänzt. |
| 4.2 | Kopf bereinigt. |
| 4.3 | Docstring von `nachzahlungAusgeschlossen` berichtigt. |
| 4.4 | `gesamtA` und `gesamtB` beschrieben. |
| 4.5 | Konstanten und Identitäten entfernt, die Stellen unter `@nicht-modelliert`. |
| 4.6 | Postaufgabe (§ 33 Abs 3 AVG) als Annahme in den Köpfen von `Verfahren` und `Krankenversicherung`. |
| 4.7 | Prüfblatt ist Arbeitsunterlage; § 91 bleibt nicht modelliert (Kopf von `Verfahren`), eingetragene Partner als Annahme im Kopf von `Krankenversicherung`. |
