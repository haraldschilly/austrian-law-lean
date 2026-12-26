# Review vor dem PR: Veranstaltungsgesetze Kärnten, Niederösterreich, Steiermark, Teil „Betrieb“ (26. 12. 2026)

## Umfang

`KtnVAG/Betrieb.lean`, `NOeVAG/Betrieb.lean`, `StmkVAG/Betrieb.lean`, `Fragen/VeranstaltungsBetrieb.lean` und die
Änderungen an den Köpfen der Module `Anzeige`, `Geltung` und `Verfahren`.

## Methode

Nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden die geltenden Paragraphen gelesen und Grenztage und
Gegenfälle überlegt, danach die Module verglichen; der frühere Durchgang
(`reviews/2026-12-26-veranstaltung-betrieb-strafen-drei.md`) wurde erst nach den eigenen Funden gelesen. Die Fragetexte
standen beim ersten Lesen samt Antworten vor Augen, die Probe an den Fragen ist insoweit nicht blind. Kein Lean-Lauf; die
Gegenbeispiele sind aus den Definitionen abgelesen. Die Rechtsprechung zum Stmk. Gesetz wurde erneut abgefragt (VwGH und
LVwG); das Zitat und die Zuordnung der unzumutbaren Belästigung zu § 18 Abs 2 Z 2 (LVwG 43.19-6636/2022-21) sowie
VwGH Ra 2017/02/0173 treffen zu.

## Funde

Klasse 1: verdrehte Ungleichung oder Rundung. Klasse 2: sachlicher Widerspruch. Klasse 3: überzogen oder unvollständig.
Klasse 4: kleinere Unschärfe.

| Nr. | Klasse | Datei, Deklaration | Fund | Vorschlag |
|----|----|----|----|----|
| 1 | 2 | `StmkVAG/Betrieb`, `laermUnzumutbar`, `laerm_grenzen`, `laerm_darunter_offen` | § 16 steht unter ‚Besondere Bestimmungen für Motorsportanlagen‘; die Werte des Abs 2 gelten dort. Die Funktion hat dafür keine Eingabe und antwortet für jede Stätte, etwa `ja` für eine Konzerthalle mit 66 dB. Weder Docstring noch Kopf nennen die Einschränkung. | Eingabe `motorsportanlage`; sonst `offen` (§ 15 Abs 7). Im Kopf und Docstring ‚Motorsportanlagen‘ nennen. |
| 2 | 2 | Frage `frage_stmk_laerm` | ‚bei Stätten nach § 17 Abs 1 (beim Inkrafttreten … genutzt; öffentliches Gut oder über 10 000 Personen …)‘ verlangt die Nutzung 2012 auch für Stätten auf öffentlichem Gut. Das Modell (`nurEingeschraenkteVoraussetzungen`, dritter Fall in `grossstaette_grenze`) und der Satzbau des § 17 Abs 1 tun das nicht. | ‚(auf öffentlichem Gut, oder beim Inkrafttreten am 1. November 2012 genutzt mit über 10 000 Personen; Kriterien überwiegend nachgewiesen)‘. |
| 3 | 2 | `StmkVAG/Betrieb`, `altbewilligungZirkus`, `uebergang_grenzen` | § 31 Abs 4 Z 2: ‚nach Ablauf von 3 Jahren nach Inkrafttreten‘ (1. 11. 2012). Das Modell lässt die Frist am 31. 10. 2015 enden und gibt für den 1. 11. 2015 `false`. `altstaetteErloschen` rechnet im selben Abschnitt nach der Tagzahl (1. 3. 2014 + 5 Jahre: 1. 3. 2019 noch aufrecht); ebenso ergäbe sich der 1. 11. 2015 (§ 32 Abs 2 AVG, § 902 ABGB). Die abweichende Zählung ist nicht als Lesart genannt. | Ende 1. 11. 2015 wie bei Abs 3, oder den 1. 11. 2015 als offen führen (`Wertung`) und beide Zählungen im Kopf nennen. |
| 4 | 2 | `KtnVAG/Betrieb`, `neueGenehmigungNoetig` | § 10 Abs 1 betrifft genehmigte Stätten, Abs 1a nur die nach § 9 Abs 3 lit a, c oder d ausgenommenen und die als Stätte genutzte Betriebsanlage (lit b). Mit `genehmigt = false` antwortet die Funktion für jede andere Stätte, etwa eine sonstige Stätte nach lit b oder eine nicht genehmigte Stätte ohne Ausnahme, mit `ja` (bzw. `nein`). `ausgenommeneZuPruefen` trennt diesen Fall richtig ab. | Eingabe zur Art der Stätte (genehmigt, Abs 1a, sonst); sonst `offen`. |
| 5 | 3 | `StmkVAG/Betrieb`, `aenderungOhneBewilligungStraf` | § 29 Abs 1 Z 15 trifft nur, wer ‚als Verfügungsberechtigte/Verfügungsberechtigter über eine bewilligte Veranstaltungsstätte‘ ändert. Eingabe und Docstring nennen das nicht; ein Dritter (etwa ein Veranstalter ohne Verfügungsrecht) erhielte 15 000 Euro. | Eingabe `verfuegungsberechtigt`, sonst `offen`; im Docstring nennen. |
| 6 | 3 | `NOeVAG/Betrieb`, `staetteBehoerde`, Kopf „Nicht modelliert“ | § 17 Abs 2: Auf Antrag der Gemeinde kann die Bewilligung von Betriebsstätten bei über 500 Besuchern durch Verordnung auf eine staatliche Behörde übertragen werden. Die Funktion gibt für 600 bis 3 000 Besucher `gemeinde`, ohne das zu nennen (`NOeVAG/Anzeige` nennt es für die Anmeldung). Das Prüfblatt führt § 17 als wirkungslos. | Unter „Annahmen“ und im Docstring: ohne Übertragungsverordnung nach § 17 Abs 2. |
| 7 | 4 | `NOeVAG/Geltung`, „Nicht modelliert“ | ‚§ 19 Abs 1 und 3 steht in `NOeVAG.Betrieb`‘; `Betrieb` führt Abs 3 als nicht modelliert und hat dafür keine Deklaration (Rest aus N5 des früheren Durchgangs). | ‚§ 19 Abs 1 steht in `NOeVAG.Betrieb`; Abs 2 bis 6 nicht.‘ |
| 8 | 4 | `KtnVAG/Betrieb`, Befund ‚Tod, Untergang und Verzicht …‘ | ‚Tod, Untergang und Verzicht beenden die Veranstalterberechtigung, nicht aber die Stättengenehmigung: diese endet nur durch Frist, Verzicht oder Entziehung‘ widerspricht sich beim Verzicht. | ‚Tod und Untergang beenden die Veranstalterberechtigung, nicht aber die Stättengenehmigung …‘. |
| 9 | 4 | `KtnVAG/Betrieb.staette_erlischt_nicht_mit_tod`, `StmkVAG/Betrieb.stmk_staette_erloeschen`, `aenderung_nicht_untersagbar` | `rfl`-Sätze über ein Feld, das die Funktion nicht liest; sie stehen als Beleg in den Befunden, sind aber nicht als ausgewiesen gekennzeichnet (AGENTS.md). | Im Docstring und im Befund ‚ausgewiesen‘ ergänzen. |
| 10 | 4 | `StmkVAG/Betrieb`, `entziehungZwingend` | Kein Satz und kein Beispiel; kein Ausgang ist belegt. | Beispielsatz mit `ja`, `nein`, `offen` und `none`. |
| 11 | 4 | `StmkVAG/Betrieb`, Kopf, § 21 | § 21 Abs 3 nennt die ‚Verständigung nach § 20 Abs. 4‘; die unverzügliche Verständigung steht in § 20 Abs 3, Abs 4 regelt die Prüfbescheinigung. `pruefergebnis` folgt Abs 3 richtig; § 21 Abs 3 ist nicht modelliert, der Verweis bleibt im Modul unerwähnt. Fassungsgeschichte nicht geprüft, daher kein Fehler behauptet. | Im Kopf bei „Nicht modelliert“ den Verweis als ungeklärt nennen. |
| 12 | 4 | `StmkVAG/Betrieb`, Annahme 4 | ‚endet am entsprechenden Monatsende‘: Bei einem Betriebsjahr bis 30. 6. rechnet das Modell (richtig) bis 30. 10., nicht bis zum Monatsende. | ‚am entsprechenden Monatstag (§ 32 Abs 2 AVG)‘. |

## Zweifel des Bearbeiters zu § 21 Abs 3

Siehe Fund 11. Das Modell rechnet nichts falsch.

## Stichproben zum Prüfblatt

* **K § 5 Abs 1 und 2** (dort ohne Wirkung): Verantwortung und Anwesenheit des Veranstalters; Verstöße sind über den
  Tatbestand des § 30 Abs 1 lit d erfasst, der eine Eingabe ist. Bestätigt.
* **Stmk § 23** (dort ohne Wirkung): Behörden; ändert kein Ergebnis in `Betrieb`. Bestätigt.
* **NÖ § 17** (dort ohne Wirkung): nicht bestätigt, siehe Fund 6.
* **Abfrage wiederholt** (`VeranstaltungsG Stmk 2012`, VwGH und LVwG mit Text): keine weitere Entscheidung, die ein
  modelliertes Ergebnis ändert.

## Erledigung

| Nr. | Was getan wurde |
|----|----|
| 1 | `laermUnzumutbar` hat die Eingabe `motorsportanlage`, sonst `offen`; Kopf, Docstring, Beispiele angepasst. |
| 2 | Fragetext nach § 17 Abs 1 neu gefasst. |
| 3 | Frist bis einschließlich 1. November 2015, wie bei Abs 3 gezählt; Beispiel auf beiden Seiten. |
| 4 | `neueGenehmigungNoetig` nimmt `StaettenArt`; sonstige Stätten `offen`. |
| 5 | Eingabe `verfuegungsberechtigt`, sonst offen; Frage und Befund ergänzt. |
| 6 | Annahme 2 und Docstring nennen § 17 Abs 2. |
| 7 | Kopf berichtigt. |
| 8 | „Verzicht“ aus dem ersten Halbsatz gestrichen. |
| 9 | Als ausgewiesen gekennzeichnet. |
| 10 | Satz `entziehung_beispiele`. |
| 11 | Unter „Nicht modelliert“ als ungeklärt genannt. |
| 12 | ‚Monatstag‘ statt ‚Monatsende‘. |
