# Review: Wiener Ölfeuerungsgesetz 2006, Lagerung im Freien (§ 10, § 24 Abs 3 und 4)

## Prüfung
Geprüft: `AustrianLawLean/WrOelG/Lagerung.lean` und `AustrianLawLean/Fragen/WrOelG.lean`. Zuerst eigene Antworten aus dem Normtext (ganzes Gesetz), dann Vergleich; der frühere Bericht erst danach gelesen.
In Ordnung: Klassengrenzen 300, 100 000/100 001, 200 000/200 001 l; Werte 1/5/12 und 5/10/25 m, Nachbargrenze 12/25 m; Ortsprüfung vor der Menge; Schutzzone als Eingabe; beide Sätze zu § 10 und der Satz zu § 24 Abs 3 sagen nicht mehr, als bewiesen ist; `aussenAm` am 31. 12. 2013 `none`, am 1. 1. 2014 ein Ergebnis (§§ 10 und 24 sind unter diesen Dokumentnummern zum 31. 12. 2013 nicht abrufbar, zum 1. 6. 2014 schon).
Rechtsprechung: Titelsuche bei VwGH und LVwG wiederholt, 0 Treffer. Gegenprobe zu zwei Befunden in Lean ausgeführt. Zu `WrOelG` wurde keine Durchführungsverordnung gefunden.

## Befunde

### Klasse 1 (falsches Ergebnis)
1. `Aussen`, `pflichtSonstigeWand`, `pflichtGebaeudewandOderBrennbar`: „Brennbare Lagerungen“ stehen in beiden Klassen (lit a Z 3: 12 m, lit b Z 3: 25 m), das Modell verteilt sie auf zwei Felder, von denen je Klasse eines keinen Abstand hat. Klasse a mit `dGebaeudewandOderBrennbar := some 0` und Klasse b mit `dSonstigeWand := some 1` ergeben `nichtGeregelt`, der Text verbietet beides. Ebenso ist in Klasse a eine Gebäudewand ohne Brandabschnitt eine „sonstige Wand“ (12 m).
   Fix: eigenes Feld `dBrennbareLagerung` (a: 12, b: 25); `dSonstigeWand` für andere Wände (a: 12, b: nicht geregelt); `dGebaeudewandNichtBrandabschnitt` (a: 12, b: 25). Beispiele für beide Klassen.
2. `Fragen/WrOelG.frage_altanlage`: „Ob eine Nachrüstung nach § 24 Abs 5 nötig ist, hängt davon ab, ob einwandige unterirdische Behälter oder nicht einsehbare Leitungen vorhanden sind“. Abs 5 Satz 2 verlangt daneben: „Desgleichen sind Lagerbehälter, die nicht mit einer elektronischen Überfüllsicherung gemäß § 14 Abs. 6 ausgestattet sind, innerhalb dieser Frist damit auszustatten.“ Der Satz nennt keine unterirdischen Behälter; ein oberirdischer Behälter von 1985 mit festem Füllanschluss kann betroffen sein.
   Fix: Satz 2 eigens nennen (Lesart, ob er nur Anlagen nach Satz 1 erfasst, als offen bezeichnen), auch im Kopf unter „Nicht modelliert“ (dort nur „einwandige Behälter und Rohrleitungen“).
3. `aussenErgebnis`, `frage_aussen_abstand`: § 1 Abs 1 erfasst Anlagen nur, „sofern deren Errichtung, Änderung oder Auflassung und ihr Betrieb nicht bundesgesetzlichen oder anderen landesgesetzlichen Regelungen unterliegen“. Die Frage handelt von einem Betrieb im Industriegebiet (gewerbliche Betriebsanlage: GewO; VbF 2023 § 1 Abs 1 gilt dort für die Lagerung, Abs 8 nimmt Behälter über 130 m³ von der Verordnung aus, nicht von der GewO). Das Modell antwortet „Ja“; die Bedingung ist weder Eingabe noch unter „Nicht modelliert“ genannt.
   Fix: Pflichtfeld „unterliegt keiner bundes- oder anderen landesgesetzlichen Regelung“ (sonst eigener Ausgang „Gesetz nicht anwendbar“) oder Annahme in Kopf, Docstring und Antwort nennen und die Frage ohne Gewerbebetrieb stellen. § 1 Abs 1 und 3 unter „Nicht modelliert“ ergänzen.

### Klasse 2 (Aussage weiter oder anders als Text und Beweis)
4. `frage_aussen_abstand`, Antwort: „Ja, wenn die Schutzzone und die übrigen Abstände passen“. Die Schutzzone gehört nur zu lit c, nicht zu 150 000 l. § 10 Abs 3 bis 5 (etwa die Auffangwanne) sind nicht geprüft, und die Wand muss „mindestens A2“ sein, was Frage und Feld weglassen.
   Fix: „Was Ort und Abstände betrifft, ja, wenn die Wand mindestens A2 ist; Abs 3 bis 5 sind nicht geprüft.“
5. Kopf („Befunde“, letzter Punkt) und `frage_altanlage`: „§ 16“ bzw. „§§ … 16 …“ bleiben anwendbar. § 24 Abs 3 nennt nur „§ 16 Abs. 1, 3, 6 und 7“. Fix: so wiedergeben.
6. `frage_altanlage`: „Wird die Lagermenge vergrößert, gelten die Bestimmungen wieder“. § 24 Abs 4: „Vergrößerung der Nennwärmeleistung oder der Lagermenge“. Das Feld `vergroessert` hat keine Beschreibung. Fix: beide Fälle in Antwort und Docstring nennen; „wieder“ streichen.
7. Kopf, Zitat lit b Z 1: „5 m zu öffnungslosen, brandabschnittsbildenden Wänden“ bricht ohne […] vor „aus Baustoffen der Euroklasse des Brandverhaltens mindestens A2“ ab. Die Felder `dWandOeffnungslos` und `dWandMitOeffnung` nennen weder Brandabschnitt noch A2. Fix: Zitat vervollständigen, Felder dokumentieren.

### Klasse 3 (Kleinigkeiten)
8. Begleitunterlagen: Prüfblatt und Abgleich beschreiben noch die entfernten Funktionen zu § 9 und `altanlageErgebnis`; der PR-Text verweist auf einen Review-Bericht mit Jahr 2026 statt 2027. Im Prüfblatt sind § 14 (über § 24 Abs 5 Satz 2), § 5 Abs 2 und § 20 Abs 5 nicht „ohne Wirkung“; bei § 1 fehlt Abs 1. Die Befundzeile der Übergabe („Bestehende Heizöllager im Freien sind vom neuen Recht nicht erfasst“) ist zu weit (§ 24 Abs 3 bis 5).

## Ergebnis
3 Befunde Klasse 1, 4 Klasse 2, 1 Klasse 3. Vor dem Push beheben: 1 bis 7.

## Erledigung

Alle Funde am Normtext geprüft und bestätigt.

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: eigene Felder `dBrennbareLagerung` (a 12 m, b 25 m) und `dGebaeudewand` (a 12 m, b 25 m); `dSonstigeWand` für andere Wände. Beispiele für beide Klassen. |
| 2 | Behoben: `frage_altanlage` und „Nicht modelliert“ nennen § 24 Abs 5 Satz 2; die Reichweite des Satzes steht als offen. |
| 3 | Behoben: Pflichtfeld `andereRegelung`, Ausgang `gesetzNichtAnwendbar`; Frage ohne Gewerbebetrieb gestellt; § 1 Abs 1 im Kopf. |
| 4 | Behoben: Antwort nennt keine Schutzzone, verlangt A2 und sagt, dass Auffangwanne und Aufstellung nicht geprüft sind. |
| 5 | Behoben: „§ 16 Abs 1, 3, 6 und 7“ im Kopf und in der Befundzeile; die Antwort beschreibt die Pflichten in Worten. |
| 6 | Behoben: Antwort und Docstring nennen Nennwärmeleistung und Lagermenge. |
| 7 | Behoben: Zitat lit b Z 1 vollständig; Felder dokumentiert. |
| 8 | Bericht-Dateinamen und Begleitunterlagen werden mit dem Text des Sammelbeitrags nachgezogen. |
| Lean 11 und Felder ohne Beispiel | Neuer Satz `nachbargrenze_pflicht` (Klassen a bis c), Befund eingeschränkt, Beispiele für alle Abstandsfelder und `nichtGeregelt`. |
