# Review: Veranstaltungsgesetze Kärnten, Niederösterreich, Steiermark, Teil „Betrieb“ (26. 12. 2026)

## Umfang

`KtnVAG/Betrieb.lean`, `NOeVAG/Betrieb.lean`, `StmkVAG/Betrieb.lean`, `Fragen/VeranstaltungsBetrieb.lean` und die
kleinen Änderungen an den Köpfen der Module `Anzeige`, `Geltung` und `Verfahren`.

## Methode

Nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden die geltenden Paragraphen gelesen und die Fragen, die
Grenztage und Gegenfälle ohne Kenntnis der Rümpfe beantwortet (nur Fragetexte und Signaturen), danach die Module verglichen.
Zusätzlich im RIS nachgelesen: K-VAG § 30 (Fassung bis 10. 3. 2026), NÖ §§ 3, 9 und 14 (frühere Fassungen), VStG §§ 8 und 22,
die Rechtsprechung zum Stmk. Gesetz. Die Ausgaben zu den Gegenbeispielen der Funde 1 bis 6, 9 bis 11, 13, 14, 18 und 25
wurden mit `#eval` bestätigt.

Die Antworten auf die acht Fragen stimmen im Kern. Bestätigt sind auch: K § 33 Abs 9 (3. 10. 2011, der 1. 10. war ein
Samstag), NÖ § 9 zum 31. 12. 2025 und 1. 1. 2026, Stmk § 31 Abs 3 (1. 3. 2019 / 2. 3. 2019), die Aussagen zur früheren
Fassung von K § 30 und das wörtliche Zitat aus LVwG 43.19-6636/2022-21.

## Funde

Klasse 1: falsches Ergebnis oder falsche Aussage zum Gesetz. Klasse 2: fehlende Voraussetzung oder zu starke Behauptung.
Klasse 3: kleiner. Klasse 4: Prosa.

| Nr. | Klasse | Datei, Deklaration | Fund | Vorschlag |
|----|----|----|----|----|
| 1 | 1 | `NOeVAG/Betrieb`, `staetteBehoerde` | § 10 Abs 3a macht die Landesregierung ‚für besondere technische Betriebseinrichtungen oder Betriebsmittel‘ zuständig, nicht für die Bewilligung der Betriebsstätte. Eine Halle für 200 Personen in einer Gemeinde mit Bühnenmaschinerie ergibt `landesregierung`; nach Abs 3 Z 1 bewilligt die Gemeinde die Stätte. Die Lesart ist fest verdrahtet und nirgends genannt. | Abs 3a als eigene Funktion (Behörde für die Einrichtung), `besondereTechnik` aus `staetteBehoerde` nehmen, oder dort `none`/offen mit genannter Lesart. |
| 2 | 2 | `KtnVAG/Betrieb`, `untersagungErlaubt` | § 20 Abs 4 gilt nur für bewilligungspflichtige Veranstaltungen; die Funktion hat diese Eingabe nicht. Eine freie Veranstaltung ohne Stättengenehmigung ergibt `some true`. `some false` liest sich als „darf nicht“, obwohl § 20 Abs 5 freie Veranstaltungen bei Missständen untersagen lässt; Abs 5 fehlt unter „Nicht modelliert“. | Eingabe `bewilligungspflichtig`; Abs 5 als nicht modelliert nennen (oder als Ergebnis „nach Abs 4 nicht“ benennen). |
| 3 | 2 | `KtnVAG/Betrieb`, `zulassenErlaubt` | § 13 Abs 2 („nur …, wenn“) ist eine notwendige Bedingung. Mit vorgewiesener Bewilligung antwortet die Funktion `ja`, auch wenn etwa die Stätte nicht genehmigt ist (§ 30 Abs 1 lit b). | Vorgewiesen: `.offen`; nicht vorgewiesen: `.nein`. |
| 4 | 2 | `KtnVAG/Betrieb`, `Aenderung`, `wesentlich` | § 10 Abs 2 Satz 2 fehlt: Bei einer ausgenommenen Stätte ist die Änderung auch dann wesentlich, wenn § 9 Abs 3 nicht mehr zutrifft. Ohne nachteilige Auswirkungen ergibt sich `offen`, bei gleichartigem Ersatz sogar `nein`. | Eingabe `ausnahmeEntfaellt` (nur für ausgenommene Stätten), ergibt `ja`. |
| 5 | 2 | `KtnVAG/Betrieb`, `ausgenommen`, `Staette9` | § 9 Abs 3 lit b (und lit d) nimmt Stätten aus, nicht Veranstaltungseinrichtungen. `Staette9` führt ‚überwiegend für Veranstaltungen‘ und ‚Einrichtung‘ in einem Feld, daher wird eine Einrichtung im Gasthaus im Rahmen mit `nein` beantwortet. | Einrichtung als eigenes Feld; lit b und d nur für Stätten. Bei Frage 1 ergänzen, dass Einrichtungen eigens zu prüfen sind. |
| 6 | 2 | `KtnVAG/Betrieb`, `ausgenommeneZuPruefen` | § 12 Abs 1b erfasst lit a, c, d und von lit b nur die als Stätte genutzte Betriebsanlage. Die Funktion bejaht die Prüfpflicht für jede ausgenommene Stätte. | Eingabe zur Art der Ausnahme; sonstige lit-b-Stätte nicht erfasst (`none` oder offen). |
| 7 | 2 | `KtnVAG/Betrieb`, `uebergangsAntragEnde` (und Kopf zu § 33 Abs 9) | Es fehlt die Voraussetzung, dass die Veranstaltung nach dem Gesetz 1997 keiner Bewilligung bedurfte. | Im Docstring und im Kopf ergänzen; Satz 2 (Weiterführen) als nicht modelliert nennen. |
| 8 | 2 | `KtnVAG/Betrieb`, `Tat.versucht`, `strafbar30`; Frage `frage_ktn_versuch` | Versuch setzt Vorsatz voraus (§ 8 Abs 1 VStG: ‚vorsätzlich eine zur wirklichen Ausübung führende Handlung‘). Antwort und Feld nennen das nicht; fahrlässiges Beginnen ist kein Versuch. | Feld als „vorsätzlicher Versuch nach § 8 Abs 1 VStG“ beschreiben, in der Antwort nennen. |
| 9 | 2 | `NOeVAG/Betrieb`, `Raeumungsgruende`, `raeumungErlaubt` | § 15 Abs 4 Z 3 hat eine zweite Alternative: ‚oder die öffentliche Ruhe, Ordnung und Sicherheit gefährdet wird‘. Sie fehlt; bei bloßer Ordnungsgefährdung ergibt sich `nein`. | Eigenes Feld (Wertung) für die Alternative. |
| 10 | 2 | `NOeVAG/Betrieb`, `entfernenErlaubt` | Vollständige Angaben ergeben `some false`. Nach § 12 Abs 2 gilt § 9 zweiter Satz sinngemäß, wenn die Veranstaltung untersagt wird: Dann darf auch eine vollständige Ankündigung entfernt werden. | Eingabe `untersagt`, oder Ergebnis nur für den Fall unvollständiger Angaben und sonst offen. |
| 11 | 2 | `StmkVAG/Betrieb`, `strafnorm`, `aenderungOhneBewilligungStraf` | § 29 hat keine eigene Subsidiaritätsklausel, daher gilt § 22 Abs 1 VStG: nicht strafbar, wenn die Tat den Tatbestand einer gerichtlich strafbaren Handlung bildet. Das fehlt; Kärnten und Niederösterreich führen die Eingabe. | Eingabe `gerichtlichStrafbar`. |
| 12 | 2 | `StmkVAG/Betrieb`, Kopf, Annahme 5 | ‚Die Geldstrafe fließt der Gemeinde nach Abs 3 zu‘: § 29 Abs 3 gilt nur, wenn die Gemeinde für Meldung, Anzeige oder Bewilligung im eigenen Wirkungsbereich zuständig ist. | Bedingung ergänzen. |
| 13 | 2 | `StmkVAG/Betrieb`, `aenderungWesentlich`, `aenderung_grenze` | `⟨10, true, true⟩` ergibt `nein`. § 18 Abs 3 sagt, der gleichartige Ersatz selbst sei nicht wesentlich; zehn Tage mit nicht umfassten Veranstaltungen (Abs 2 Z 1) werden dadurch nicht erledigt. Kärnten führt das Zusammentreffen als `offen`. | Bei Ersatz und erfüllter Z 1 `offen` (oder `ja`); Abs 3 nur ausschließend, wenn nichts anderes hinzutritt. |
| 14 | 2 | `StmkVAG/Betrieb`, `pruefergebnis` | Gefährdender, aber fristgerecht behobener Mangel ergibt nur `sofortVerstaendigen`; § 20 Abs 4 verlangt dann zusätzlich die Prüfbescheinigung. | Zwei Ergebnisse (Verständigung und Bescheinigung getrennt); `behoben` als „fristgerecht behoben“ benennen. |
| 15 | 3 | `KtnVAG/Betrieb`, `Ereignisse.traeger` | Feld wird nicht gelesen (Scheinparameter). | Streichen oder lit c bis e daran knüpfen. |
| 16 | 3 | `KtnVAG/Betrieb`, `geldspielapparatBetrieb` | `some true` ohne jede Bewilligung; ‚längstens bis‘ ist eine Obergrenze. | Eingabe „rechtskräftig bewilligt“ oder Name/Ergebnis als Höchstfrist. |
| 17 | 3 | `StmkVAG/Betrieb`, Befund zu § 22 und Frage `frage_stmk_tod` | ‚erlischt nur durch Fristablauf oder Verzicht‘: Alte Betriebsstätten erlöschen auch nach § 31 Abs 3 Z 2 (dort selbst modelliert). | Auf Bewilligungen nach diesem Gesetz einschränken. |
| 18 | 3 | `StmkVAG/Betrieb`, `laermberichtBis`, `betriebsberichtBis` | Am Ende hängt eine Handlung; die Funktionen liefern einen unverschobenen Tag, obwohl Annahme 4 die Verschiebung ‚offen‘ nennt. Der 28. 2. 2027 ist ein Sonntag. | Spanne oder offener Ausgang, sonst die Lesart mit Gegenlesart benennen (auch für § 16 Abs 4). |
| 19 | 3 | `StmkVAG/Betrieb`, `altstaetteErloschen` | Die Prüfbescheinigung muss die Mindeststandards bestätigen (§ 31 Abs 3 Z 2); `vorgelegtAm` prüft das nicht. | Im Feld oder Docstring als Voraussetzung nennen. |
| 20 | 3 | Frage `frage_stmk_aenderung`, Befund zu § 14 Abs 4 | (a) Nicht genannt: Verstöße lösen nach § 14 Abs 5 und 6 Behebungsauftrag und danach Abbruch aus. (b) Eine von der Bewilligung nicht umfasste Veranstaltung ist nicht nach § 7 Abs 1 Z 3 meldepflichtig, sondern kann anzeigepflichtig sein; dann greift § 14 Abs 4 Z 2. | In der Antwort voraussetzen, dass die Veranstaltung von der Bewilligung umfasst bleibt, und § 14 Abs 5 und 6 nennen. |
| 21 | 3 | `StmkVAG/Betrieb`, Kopf „Rechtsprechung“, `Aenderung.nachteiligMoeglich` | LVwG 43.19-6636/2022-21 ordnet die unzumutbare Belästigung dem § 18 Abs 2 Z 2 zu; das Feld nennt sie nicht, bloße Belästigung ergäbe `offen`. LVwG 43.19-6636/2022-12 (Untersagung einer Veranstaltung ohne Rechtsgrundlage) ist nicht erwähnt. | Feldbeschreibung und Rechtsprechung ergänzen, oder die Lesart als offen benennen. |
| 22 | 3 | Frage `frage_stmk_laerm` | Für Stätten nach § 17 Abs 1 wird § 15 Abs 7 Z 1 lit d nicht berücksichtigt; die Antwort verweist ohne Vorbehalt darauf. | Vorbehalt ergänzen. |
| 23 | 4 | `KtnVAG/Betrieb`, „Nicht modelliert“ | Verweis auf `uebrige`, das es nicht gibt. § 21 Abs 3a (weniger Sicherheitsorgane sind kein Verstoß nach § 30 Abs 1 lit a oder h) fehlt als Ausnahme. | Streichen bzw. ergänzen. |
| 24 | 4 | `KtnVAG/Betrieb`, `genehmigungNoetig`, `ktn_genehmigung_beispiele`, Befund zu § 10 | ‚darüber hinaus braucht die Veranstaltungsstätte eine Genehmigung‘ gilt nur für überwiegend Veranstaltungen dienende Stätten (ein Gasthaus außerhalb des Rahmens ergibt sonst `offen`). Der Befund zum Ersatz verschweigt ‚andere Veranstaltungsarten‘. | Präzisieren. |
| 25 | 4 | `NOeVAG/Betrieb`, Kopf | ‚Nicht modelliert‘ nennt § 10 Abs 3a, der modelliert ist. Die Überschrift nennt ‚Überwachungskosten‘ (§ 15 Abs 6), es gibt keine Funktion. § 19 Abs 3 wird genannt (auch in `Geltung`), ist aber nicht modelliert. ‚Frühere Tage `none`‘ trifft auf `praesenzErfuellt` nicht zu (antwortet ab 2015; § 3 Abs 3 Satz 2 lautete in `LNO40052133` gleich). Für `strafnorm` 2015 ist die damalige Fassung von § 14 (`LNO40005256`, gleicher Rahmen) nicht genannt. | Kopf berichtigen. |
| 26 | 4 | Frage `frage_stmk_tod`; `StmkVAG/Betrieb`, Rechtsprechung | ‚die Erben haben ihn zu melden‘: § 22 Abs 1 sagt nur, jeder Wechsel sei unverzüglich zu melden. Bei Ra 2017/02/0173 legt ‚heute ist es § 29‘ eine Umnummerierung nahe, die nicht belegt ist. | An den Wortlaut angleichen. |

## Hinweis zum Gesetzestext (nicht weiter geprüft)

Stmk § 21 Abs 3 nennt die ‚Verständigung nach § 20 Abs. 4‘; die Verständigung steht in § 20 Abs 3. Vor einem Eintrag unter
`site/fehler/` wäre die Fassungsgeschichte zu prüfen.

## Stichproben zum Prüfblatt

* **K § 21** (dort „nicht“): Abs 3a schränkt die Strafbarkeit nach § 30 Abs 1 lit a und h ein. Kein gerechnetes Ergebnis ist
  falsch, weil der Tatbestand eine Eingabe ist; die Ausnahme gehört aber in den Kopf (Fund 23).
* **Stmk § 19** (dort „nicht“): Pflichten des Inhabers; ändert kein modelliertes Ergebnis.
* **NÖ § 6** (dort „no effect“): Die Auflagen nach Abs 4 sind über § 14 Abs 1 Z 6 im Tatbestand enthalten; ändert kein
  Ergebnis.
* **Abfrage wiederholt** (`VeranstaltungsG Stmk 2012`, VwGH und LVwG): 7 und 12 Treffer wie angegeben. Die Voreinstellung zeigt
  beim LVwG nur 10 von 12; mit 20 Treffern je Seite erscheint zusätzlich LVwG 43.19-6636/2022-12 (Fund 21).

## Nachprüfung

Die Korrekturen wurden am Text der Module und am Gesetzeswortlaut nachgelesen. Bis auf die folgenden Punkte sind die Funde
erledigt, die neuen Signaturen passen zum Text.

| Nr. | Klasse | Datei, Stelle | Rest oder neuer Fehler | Vorschlag |
|----|----|----|----|----|
| N1 | 2 | `KtnVAG/Betrieb`, `ausgenommen` | Auch § 9 Abs 3 lit c nennt nur ‚Veranstaltungsstätten‘; nur lit a erfasst Einrichtungen. Eine Einrichtung mit früherer Bewilligung ergibt `nein`. Fund 5 hatte lit c selbst übersehen. | `frueherBewilligtUnveraendert` ebenfalls unter `!s.einrichtung`; Feldkommentar anpassen. |
| N2 | 2 | Frage `frage_stmk_laerm` (neu) | ‚über 10 000 Personen‘ ohne die Voraussetzung, dass die Stätte beim Inkrafttreten (1. 11. 2012) genutzt wurde (§ 17 Abs 1). | „oder beim Inkrafttreten genutzte Stätten über 10 000 Personen“. |
| N3 | 3 | `StmkVAG/Betrieb`, `aenderungOhneBewilligungStraf` | `.offen` mit `gerichtlichStrafbar = true` ergibt `none`, obwohl `keine` feststeht. | Gerichtliche Strafbarkeit vor der Wertung prüfen. |
| N4 | 4 | `NOeVAG/Betrieb`, Kopf „Geltungsbeginn“ (neu) | `LNO40020168` galt nicht ab 2015; am 1. 6. 2015 galt `LNO40005256`. | „§ 14: 2015 `LNO40005256`, Ende 2025 `LNO40020168`“. |
| N5 | 4 | `NOeVAG/Verfahren`, `NOeVAG/Geltung` | `Verfahren` sagt noch, Abs 3a stehe in `staetteBehoerde` (jetzt `technikBehoerde`); `Geltung` und die Abschnittsüberschrift nennen weiter § 19 Abs 3 als modelliert. Bei `technikBehoerde` fehlt die Ausnahme für nach dem PyroTG 2010 bewilligungspflichtige Einrichtungen. | Angleichen. |
| N6 | 4 | `KtnVAG/Betrieb` | Kopf zu § 33 Abs 9 ohne die Voraussetzung ‚keiner Bewilligung‘; Befund ‚treffen beide zu‘ passt nach drei Bedingungen nicht mehr; Überschrift „§ 20 Abs 4 und 5“, Abs 5 ist nicht modelliert; § 33 Abs 7 letzter Satz (Geldspielapparate) fehlt jetzt unter „Nicht modelliert“. | Angleichen. |
| N7 | 4 | `StmkVAG/Betrieb`, Rechtsprechung | LVwG 43.19-6636/2022-12 betrifft auch die Untersagung einer Veranstaltung (‚keine Rechtsgrundlage‘), nicht nur die Bewilligungsvoraussetzungen. | Ergänzen. |

## Erledigung

Nummern wie in den Funden oben; N1 bis N7 aus der Nachprüfung.

| Nr. | Erledigt |
|----|----|
| 1 | § 10 Abs 3a steht in `technikBehoerde`, getrennt von `staetteBehoerde`. |
| 2 | `untersagungErlaubt` verlangt die Bewilligungspflicht und liefert eine Wertung. |
| 3 | `zulassenErlaubt` liefert nur noch `nein` oder `offen`. |
| 4 | `Aenderung.ausnahmeEntfaellt` bildet § 10 Abs 2 Satz 2 ab. |
| 5 | `Staette9.einrichtung`: lit b und d nur für Stätten; die Frage ist ergänzt. |
| 6 | `ausgenommeneZuPruefen` bildet § 12 Abs 1b ab. |
| 7 | Voraussetzung des § 33 Abs 9 im Docstring und im Kopf; Satz 2 unter „Nicht modelliert“. |
| 8 | `strafbar30`: Der Versuch setzt Vorsatz voraus (§ 8 Abs 1 VStG). |
| 9 | `Raeumungsgruende.ordnungGefaehrdet` ergänzt. |
| 10 | `entfernenErlaubt` nimmt die Untersagung als Eingabe. |
| 11 | Die Stmk. Strafnormen nehmen die gerichtliche Strafbarkeit als Eingabe. |
| 12 | Annahme 5 nennt die Bedingung des § 29 Abs 3. |
| 13 | Gleichartiger Ersatz mit mehr als drei fremden Veranstaltungstagen ist `offen`. |
| 14 | `Pruefergebnis` ist eine Struktur mit drei Pflichten. |
| 15 | Trägertyp und Feld entfernt. |
| 16 | `geldspielapparatBetrieb` entfernt. |
| 17 | Befund eingeschränkt. |
| 18 | Die Berichtsfristen rechnen beide Enden und liefern dazwischen `offen`. |
| 19 | Docstring zu den Mindeststandards berichtigt. |
| 20 | Antwort der Frage berichtigt. |
| 21 | Entscheidung LVwG 43.19-6636/2022-12 aufgenommen, Feld beschrieben. |
| 22 | Vorbehalt des § 17 Abs 1 bei der Lärmfrage. |
| 23 | § 21 Abs 3a unter „Nicht modelliert“. |
| 24 | Befund und Docstrings umformuliert. |
| 25 | NÖ-Kopf berichtigt (Nicht modelliert, Fassungen). |
| 26 | Wortlaut berichtigt. |
| N1 | § 9 Abs 3 lit c gilt nur noch für Stätten (`ausgenommen`). |
| N2 | Frage zum Lärm: „beim Inkrafttreten genutzt“ ergänzt. |
| N3 | `aenderungOhneBewilligungStraf` prüft die gerichtliche Strafbarkeit vor der Wertung; Fall im Satz `aenderung_ist_strafbar`. |
| N4 | § 14 NÖ: `LNO40005256` galt vor dem 1. Jänner 2018 (RIS, Fassung vom 1. Juni 2015); Kopf berichtigt. |
| N5 | Verweise und Überschriften berichtigt; die Ausnahme nach dem Pyrotechnikgesetz steht an der Eingabe von `technikBehoerde`. |
| N6 | Kopf, Befund und Überschrift berichtigt, „Nicht modelliert“ ergänzt. |
| N7 | Rechtsprechungsabschnitt ergänzt. |
