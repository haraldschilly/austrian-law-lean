import AustrianLawLean.StVG.Strafzeit

/-!
# Strafvollzug: Arbeitsvergütung, Vollzugskostenbeitrag, Hausgeld und Rücklage (§§ 32, 52, 54, 54a StVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG) § 32 (`NOR40093801`), § 52 (`NOR40278453`, in Kraft seit 1. Juli 2026),
§ 54 (`NOR40243571`), § 54a (`NOR40124610`); Verordnung über die Höhe der Arbeitsvergütung der Strafgefangenen, BGBl. II Nr. 340/2025 (Gesetzesnummer 20013082) § 1
(`NOR40274976`). Eine Abfrage mit `--datum 2030-01-01` liefert für diese Paragraphen dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Vor dem
1. Juli 2026 galt für § 52 `NOR40203097` mit den Beträgen 3,98, 4,48, 4,98, 5,47 und 5,97 Euro in Abs 1 und der Valorisierung durch Verordnung (Anmerkungen: für 2025 7,79 Euro,
für 2026 laut BGBl. II Nr. 340/2025 8,15 Euro).

Zitate:
* **§ 52 Abs 1 StVG:** „Die Höhe der Arbeitsvergütung beträgt für die geleistete Arbeitsstunde a) für leichte Hilfsarbeiten 7,79 Euro b) für schwere Hilfsarbeiten 8,77 Euro
  c) für handwerksgemäße Arbeiten 9,74 Euro d) für Facharbeiten 10,70 Euro e) für Arbeiten eines Vorarbeiters 11,68 Euro.“
* **§ 52 Abs 2 StVG:** „Erhöht sich nach dem 1. Jänner 2027 bis zum 1. März eines Kalenderjahres der von der Statistik Österreich errechnete Tariflohnindex gegenüber dem Stand
  zum 1. März 2026 in einem Ausmaß, dass eine entsprechende Erhöhung des im Abs. 1 lit. a genannten Betrages 20 Cent beträgt, so hat die Bundesministerin für Justiz durch Verordnung
  für das folgende Kalenderjahr die im Abs. 1 genannten Beträge entsprechend zu erhöhen.“
* **§ 52 Abs 4 StVG:** „Zeiten, die ein Strafgefangener während seiner Arbeitszeit in therapeutischer Betreuung oder mit Gesprächen im Rahmen der sozialen Betreuung zubringt,
  gelten bis zu einem Höchstmaß von fünf Stunden pro Woche für die Gewährung der Arbeitsvergütung als Arbeitsstunden.“
* **§ 1 der Verordnung BGBl. II Nr. 340/2025:** „Die Höhe der Arbeitsvergütung der Strafgefangenen (§ 52 Abs. 1 des Strafvollzugsgesetzes – Bruttobetrag vor Abzug des
  Vollzugskostenbeitrages und des Anteils am Arbeitslosenversicherungsbeitrag) beträgt für die geleistete Arbeitsstunde:“ mit den Beträgen € 8,15, € 9,17, € 10,19, € 11,20 und € 12,22
  für die Stufen a bis e (Wortlaut der Verordnung, in Kraft seit 1. Jänner 2026).
* **§ 32 Abs 2 StVG:** „Der Kostenbeitrag beträgt, wenn der Strafgefangene eine Arbeitsvergütung bezieht, 75 vH der jeweiligen Arbeitsvergütung, sonst das Vierfache der
  Arbeitsvergütung je Arbeitsstunde in der höchsten Vergütungsstufe (§ 52 Abs. 1) für jeden Tag der Strafzeit.“
* **§ 32 Abs 3 StVG:** „Die Einhebung eines Kostenbeitrages nach Abs. 2 erster Fall erfolgt durch Abzug von der Arbeitsvergütung.“
* **§ 32 Abs 4 StVG:** „Die Verpflichtung zur Leistung eines Kostenbeitrages nach Abs. 2 zweiter Fall entfällt, soweit den Strafgefangenen daran, daß er keine oder keine zufriedenstellende
  Arbeitsleistung erbracht hat, weder ein vorsätzliches noch ein grob fahrlässiges Verschulden trifft oder eine Einhebung des Kostenbeitrages unter sinngemäßer Anwendung des § 391 StPO nicht
  in Betracht kommt.“
* **§ 54 Abs 1 Satz 1 StVG:** „Die Arbeitsvergütung ist dem Strafgefangenen monatlich im nachhinein nach Abzug des Vollzugskostenbeitrages (§ 32 Abs. 2 erster Fall und Abs. 3) sowie
  des auf ihn entfallenden Anteils am Arbeitslosenversicherungsbeitrag je zur Hälfte als Hausgeld und als Rücklage gutzuschreiben.“
* **§ 54 Abs 3 StVG:** „Kann der Strafgefangene außer dem Fall des § 48 Abs. 3 ohne sein vorsätzliches oder grob fahrlässiges Verschulden keine Arbeitsvergütung bekommen, so sind ihm
  monatlich im nachhinein ein Betrag von fünf vH der niedrigsten Arbeitsvergütung als Hausgeld gutzuschreiben.“
* **§ 54a Abs 2 StVG:** „Strafgefangene, die eine Freiheitsstrafe mit einer Strafzeit von mehr als einem Jahr zu verbüßen haben, sind bei Strafantritt und sobald die Rücklage
  1 000 Euro übersteigt, über die nach Abs. 1 bestehenden Verwendungsmöglichkeiten von Hausgeld und Rücklage zu informieren sowie nach Maßgabe der bestehenden Einrichtungen zu einer
  sinnvollen Verwendung anzuleiten und dabei zu unterstützen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StVG §52"` und `ris.py judikatur "StVG §32"` (Justiz). Keine Entscheidung legt die Berechnung der Höhe nach § 52 oder des Kostenbeitrags nach § 32 Abs 2 aus; die gefundenen
Rechtssätze betreffen Nebenfragen und sind nicht modelliert.
* **RS0112952 (OGH 1Ob330/99g, 14.1.2000, zu §§ 52, 53 StVG):** „Ein Strafgefangener hat auf der Rechtsgrundlage des besonderen öffentlich-rechtlichen Gewaltverhältnisses zwischen ihm und dem Bund keine
  Sonderzahlungsansprüche, die für ein privat- oder öffentlich-rechtliches Dienstverhältnis typisch sind.“
* **RS0087545 (OGH 13Os24/74, 14.3.1974, zu § 32 StVG in der damaligen Fassung):** „Ein Vollzugskostenbeitrag darf nur für solche Zeiträume festgesetzt werden, bezüglich welcher der Republik Österreich auf Grund
  gerechtfertigter Anhaltung eines Strafgefangenen in einem Gefangenenhaus tatsächlich Vollzugskosten entstanden sind (daher nicht für die Zeit der Anhaltung in deutscher Auslieferungshaft und auch nicht für eine
  Zeit, die der Verurteilte infolge unrichtiger Nichteinrechnung einer Hausarreststrafe zu lange in Strafhaft angehalten wurde).“ Die Entscheidung stammt aus der Zeit vor der heutigen Absatzzählung des § 32; ob
  sie unverändert gilt, ist nicht geprüft.

## Befunde

* **Strafgefangene behalten höchstens ein Viertel (`behalt_hoechstens_ein_viertel`):** Vom Bruttobetrag der Arbeitsvergütung werden 75 vH als Vollzugskostenbeitrag abgezogen; vom Rest
  geht der Anteil am Arbeitslosenversicherungsbeitrag ab, und der Rest wird je zur Hälfte Hausgeld und Rücklage. Hausgeld und Rücklage zusammen betragen höchstens ein Viertel der
  Arbeitsvergütung, aufgerundet auf den Cent (`behalt_hoechstens_ein_viertel`); die Summe aus Kostenbeitrag, Versicherungsanteil, Hausgeld und Rücklage ergibt genau die Arbeitsvergütung
  (`abrechnung_summe`). Beispiel (`abrechnung_beispiel`): 160 Stunden leichter Hilfsarbeit zu 7,79 Euro sind 1 246,40 Euro brutto; davon sind 934,80 Euro Kostenbeitrag, ohne Versicherungsanteil je
  155,80 Euro Hausgeld und Rücklage.
* **Ohne Arbeit teurer (`kostenbeitrag_ohne_arbeit_je_tag`):** Der Kostenbeitrag ohne Arbeitsvergütung beträgt das Vierfache des höchsten Stundensatzes je Tag, also 46,72 Euro (4 672 Cent)
  je Tag der Strafzeit; er entfällt, soweit den Strafgefangenen an der fehlenden Arbeitsleistung kein vorsätzliches oder grob fahrlässiges Verschulden trifft (§ 32 Abs 4: `kostenbeitragOhneArbeit`).
* **Stundensätze (`satz_monoton`):** Die Sätze der fünf Stufen steigen mit der Qualifikation; der Abstand zwischen leichter Hilfsarbeit und Vorarbeiter beträgt 3,89 Euro je Stunde.
* **Therapiezeiten zählen mit (`therapie_hoechstens_fuenf_stunden`):** Zeiten in therapeutischer oder sozialer Betreuung während der Arbeitszeit zählen bis fünf Stunden je Woche als Arbeitsstunden.
* **Valorisierung (`verordnung_erforderlich_mono`):** Nach § 52 Abs 2 ist eine Verordnung nötig, wenn der Tariflohnindex gegenüber dem 1. März 2026 so steigt, dass die entsprechende Erhöhung der 7,79 Euro
  20 Cent erreicht; das entspricht einer Steigerung von 799 zu 779, also rund 2,57 vH (`verordnung_beispiele`).

## Annahmen (Lesart)

* **Gesetz und Verordnung:** Das Modell rechnet mit den Beträgen des § 52 Abs 1 in der Fassung vom 9. Dezember 2026 (7,79 bis 11,68 Euro, in Kraft seit 1. Juli 2026). Die Verordnung
  BGBl. II Nr. 340/2025 nennt für 2026 höhere Beträge (8,15 bis 12,22 Euro) und steht im RIS als geltend (Fassung vom 9. Dezember 2026). Wie sich Gesetz und Verordnung seit dem 1. Juli 2026 zueinander verhalten,
  entscheiden Wortlaut und die im RIS gefundene Rechtsprechung nicht; das Modell wählt den Gesetzeswortlaut. Lesart, gestützt auf die Materialien, keine Entscheidung: Die Novelle des § 52 ist das Budgetmaßnahmengesetz 2026,
  BGBl. I Nr. 43/2026 (Art 6; kundgemacht am 30. Juni 2026; Regierungsvorlage 504 der Beilagen XXVIII. GP, Ausschussbericht 521; Inkrafttreten nach § 181 Abs 34 StVG am 1. Juli 2026). Die Erläuterungen der Regierungsvorlage
  (Zu Art 6 Z 1 bis 6, § 52 Abs 1 und 2) sagen: „In Anbetracht der aktuellen Budgetsituation sollen daher die für das Jahr 2025 mit Verordnung des Bundesministers für Justiz, BGBl. II Nr. 397/2024, festgelegten Beträge
  als gesetzliche Basisbeträge in § 52 Abs. 1 StVG verankert werden.“ Das Ziel der Wirkungsfolgenabschätzung heißt „Rücknahme der überproportionalen Erhöhung der Arbeitsvergütung für Strafgefangene im Vorjahr“, und die
  finanziellen Auswirkungen rechnen für 2026 mit einer Kürzung um die Hälfte der Mehrkosten „aufgrund der nunmehrigen Verankerung der für das Jahr 2025 festgelegten Beträge als gesetzliche Basisbeträge in § 52 Abs. 1 StVG
  mit 1.7.2026“. Die Materialien wollen also die Beträge der Verordnung 2026 nicht mehr gelten lassen; sie sagen aber nicht, dass die Verordnung formell aufgehoben oder verdrängt sei (im RIS steht sie weiter als geltend,
  eine Aufhebung wurde nicht gefunden). Das Modell ändert sich deshalb nicht: Es rechnet seit jeher mit dem Wortlaut des § 52 Abs 1 (7,79 bis 11,68 Euro); der höchste Satz für § 32 Abs 2 ist 11,68 Euro, das Vierfache
  46,72 Euro. Eine Entscheidung zum Verhältnis von Gesetz und Verordnung gibt es nicht.
  Issue #164, teilweise (9. 12. 2026, an den Quellen gelesen): (1) Die Novelle BGBl. I Nr. 43/2026 (Art 5 Z 1a bis 6, RIS `BGBLA_2026_I_43`) ersetzt in § 52 Abs 1 lit a bis e die Zahlen „3,98“, „4,48“, „4,98“, „5,47“ und „5,97“ durch
  „7,79“, „8,77“, „9,74“, „10,70“ und „11,68“ und lässt § 52 Abs 2 neu lauten (Index gegenüber „dem Stand zum 1. März 2026“, „20 Cent“); § 181 Abs 34 enthält nur das Inkrafttreten mit 1. Juli 2026. Eine Übergangsbestimmung zur Verordnung
  BGBl. II Nr. 340/2025 oder deren Aufhebung enthält weder die Novelle noch der Ausschussbericht 521 noch die Begründung des Abänderungsantrags zu Art 5 (neu), die nur § 17 Abs 2 behandelt. (2) Die Verordnung nennt als Grundlage „Auf Grund des § 52 Abs. 1 und 2 des
  Strafvollzugsgesetzes, BGBl. Nr. 144/1969, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 31/2025“ (`NOR40274978`): Sie wurde also auf Grund der alten Fassung erlassen (Valorisierung der Grundbeträge von 3,98 Euro bis 5,97 Euro), die es seit
  1. Juli 2026 nicht mehr gibt; im RIS ist sie weiterhin als geltend ausgewiesen, eine Aufhebung wurde in `BgblAuth` nicht gefunden. (3) Zur Rechtslage bei weggefallener Grundlage (Analogie, keine Entscheidung zu § 52 StVG): VfGH V2/09, 2. 3. 2009
  (`JFR_09909698_09V00002_01`): Mit der Aufhebung des Gesetzes „hat die in Prüfung gezogene Bestimmung [der Verordnung] ... ihre gesetzliche Grundlage verloren“, und der VfGH hob sie auf; ebenso V50/72, 28. 6. 1973 (`JFR_19730628_72V00050_01`):
  Eine derogierte Verordnungsermächtigung „gehört ... nicht mehr dem Rechtsbestand an“. Beide Entscheidungen betreffen andere Konstellationen (Aufhebung des Gesetzes durch den VfGH, Wegfall einer bloß formalgesetzlichen Ermächtigung) und
  sagen nicht, ob eine Verordnung, die dem neuen Gesetzesbetrag widerspricht, von selbst außer Kraft tritt oder bis zur Aufhebung anzuwenden ist. Offen bleibt daher: eine Entscheidung zu Arbeitsvergütung nach dem 1. Juli 2026 oder eine Auskunft
  des Justizministeriums. Das Modell bleibt beim Wortlaut des Gesetzes.
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen `behalt_hoechstens_ein_viertel`, `behalt_mono_im_minimum`,
  `verguetung_mono`, `verordnung_erforderlich_mono` und die Beispiele.
* **Rundung:** Das Gesetz regelt die Rundung auf den Cent nicht. Das Modell rundet den Stundenlohn für Minuten ab (`verguetungCent`), den Kostenbeitrag ab (75 vH, Rest beim Strafgefangenen) und teilt
  den Rest in Hausgeld (abgerundet) und Rücklage (der Rest).
* **Versicherungsanteil:** Der Anteil am Arbeitslosenversicherungsbeitrag ist der Parameter `alvCent` von `abrechnung`; dieser Beitrag und seine Höhe sind nicht Gegenstand des Moduls (Arbeitslosenversicherungsrecht).
* **Fünf vH der niedrigsten Arbeitsvergütung** (§ 54 Abs 3): Das Gesetz sagt nicht, ob der Stundensatz oder ein Monatsbetrag gemeint ist; das Modell nimmt den Bezugsbetrag als Parameter.
* **Wochenrechnung:** Therapiezeiten werden je Woche begrenzt; Wochen sind Parameter.

## Nicht modelliert

* Die Zuerkennung von Arbeitsvergütung dem Grunde nach (§§ 44 bis 51: Arbeitspflicht, Arbeitsleistung, Zulagen), die Stückvergütung (§ 52 Abs 3), außerordentliche Arbeitsvergütungen (§ 53), die Bemessung
  des Hausgeldes im Zeitpunkt der Gutschrift (§ 54 Abs 1 Satz 3 und 4), die Verwendung von Hausgeld und Rücklage (§ 54 Abs 2, § 54a Abs 1 und 3), Auszahlung bei Entlassung und Nachlass (§ 54 Abs 5)
  und Exekution (§ 54 Abs 6, § 291a EO).
* Der Kostenbeitrag für Ersatz besonderer Aufwendungen (§ 32a) und das Verfahren bei Festsetzung des Kostenbeitrags nach der Entlassung (§ 32 Abs 5).
* Die Verordnung nach § 52 Abs 2 selbst (nicht kundgemacht), und der Tariflohnindex.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVG.Arbeitsverguetung

open AustrianLawLean.StVG.Strafzeit

/-- Die Vergütungsstufen des § 52 Abs 1 StVG. -/
inductive Stufe where
  /-- lit a: leichte Hilfsarbeiten. -/
  | leichteHilfsarbeit
  /-- lit b: schwere Hilfsarbeiten. -/
  | schwereHilfsarbeit
  /-- lit c: handwerksgemäße Arbeiten. -/
  | handwerksgemaess
  /-- lit d: Facharbeiten. -/
  | facharbeit
  /-- lit e: Arbeiten eines Vorarbeiters. -/
  | vorarbeiter
  deriving DecidableEq, Repr

/-- Die Reihenfolge der Stufen (0 bis 4). -/
def Stufe.rang : Stufe → Nat
  | .leichteHilfsarbeit => 0
  | .schwereHilfsarbeit => 1
  | .handwerksgemaess => 2
  | .facharbeit => 3
  | .vorarbeiter => 4

/-- § 52 Abs 1 StVG (Fassung seit 1. Juli 2026): Der Stundensatz in Cent. -/
def stundensatzCent : Stufe → Nat
  | .leichteHilfsarbeit => 779
  | .schwereHilfsarbeit => 877
  | .handwerksgemaess => 974
  | .facharbeit => 1070
  | .vorarbeiter => 1168

/-- Die Stundensätze der Verordnung BGBl. II Nr. 340/2025 für 2026 in Cent (Wortlaut der Verordnung, siehe oben): nur zum Vergleich, das Modell rechnet nicht damit. -/
def verordnungssatz2026Cent : Stufe → Nat
  | .leichteHilfsarbeit => 815
  | .schwereHilfsarbeit => 917
  | .handwerksgemaess => 1019
  | .facharbeit => 1120
  | .vorarbeiter => 1222

/-- § 52 Abs 4 StVG: Die angerechneten Arbeitsminuten einer Woche: die gearbeiteten Minuten und die Minuten in therapeutischer oder sozialer Betreuung während der Arbeitszeit, diese bis zu
    fünf Stunden (300 Minuten) je Woche. -/
def angerechneteMinuten (gearbeitet therapie : Nat) : Nat := gearbeitet + min therapie 300

/-- § 52 Abs 1 StVG: Die Arbeitsvergütung in Cent für `minuten` angerechnete Arbeitsminuten (Stundensatz mal Minuten durch 60, abgerundet; Lesart). -/
def verguetungCent (s : Stufe) (minuten : Nat) : Nat := stundensatzCent s * minuten / 60

/-- § 32 Abs 2 erster Fall StVG: Der Kostenbeitrag bei bezogener Arbeitsvergütung: 75 vH (abgerundet; Lesart). -/
def kostenbeitragCent (verguetung : Nat) : Nat := verguetung * 75 / 100

/-- § 32 Abs 2 zweiter Fall StVG: Der Kostenbeitrag ohne Arbeitsvergütung je Tag der Strafzeit: das Vierfache des Stundensatzes der höchsten Vergütungsstufe, in Cent. -/
def kostenbeitragOhneArbeitJeTagCent : Nat := 4 * stundensatzCent .vorarbeiter

/-- § 32 Abs 2 zweiter Fall und Abs 4 StVG: Der Kostenbeitrag ohne Arbeitsvergütung für `tage` Tage in Cent; er entfällt, soweit den Strafgefangenen an der fehlenden oder unzufriedenstellenden
    Arbeitsleistung kein vorsätzliches oder grob fahrlässiges Verschulden trifft (`ohneVerschulden`) oder die Einhebung nach § 391 StPO nicht in Betracht kommt (`einhebungAusgeschlossen`). -/
def kostenbeitragOhneArbeit (tage : Nat) (ohneVerschulden einhebungAusgeschlossen : Bool) : Nat :=
  if ohneVerschulden || einhebungAusgeschlossen then 0 else kostenbeitragOhneArbeitJeTagCent * tage

/-- Die monatliche Abrechnung der Arbeitsvergütung. -/
structure Abrechnung where
  /-- Bruttobetrag der Arbeitsvergütung in Cent. -/
  verguetung : Nat
  /-- Vollzugskostenbeitrag (75 vH) in Cent. -/
  kostenbeitrag : Nat
  /-- Anteil am Arbeitslosenversicherungsbeitrag in Cent. -/
  alv : Nat
  /-- Hausgeld in Cent. -/
  hausgeld : Nat
  /-- Rücklage in Cent. -/
  ruecklage : Nat
  deriving DecidableEq, Repr

/-- § 54 Abs 1 Satz 1 StVG: Die Abrechnung einer Arbeitsvergütung `v` Cent bei einem Versicherungsanteil `alvCent`: Nach Abzug von Kostenbeitrag und Versicherungsanteil (nicht mehr als die Vergütung)
    je zur Hälfte Hausgeld (abgerundet) und Rücklage (der Rest; Lesart). -/
def abrechnung (v alvCent : Nat) : Abrechnung :=
  let k := kostenbeitragCent v
  let a := min alvCent (v - k)
  let rest := v - k - a
  { verguetung := v, kostenbeitrag := k, alv := a, hausgeld := rest / 2, ruecklage := rest - rest / 2 }

/-- § 54 Abs 3 StVG: Das Hausgeld ohne Arbeitsvergütung: fünf vH des Bezugsbetrags (der niedrigsten Arbeitsvergütung; Parameter), abgerundet. -/
def hausgeldOhneArbeitCent (niedrigsteCent : Nat) : Nat := niedrigsteCent * 5 / 100

/-- § 54a Abs 2 StVG: Die Informationspflicht bei Rücklagen: sobald die Rücklage 1 000 Euro (100 000 Cent) übersteigt. -/
def ruecklageInformationsgrenzeUeberschritten (ruecklageCent : Nat) : Bool := decide (100000 < ruecklageCent)

/-- § 54a Abs 2 StVG: Die Pflicht zur Information und Anleitung gilt bei Strafzeiten von mehr als einem Jahr (bei Strafantritt und bei überschrittener Rücklagegrenze). -/
def informationPflicht (s : Strafzeit) : Bool := s.uebersteigt 12

/-- § 52 Abs 2 StVG: Eine Verordnung ist erforderlich, wenn die entsprechende Erhöhung des Betrags der lit a (7,79 Euro) 20 Cent beträgt: Der Tariflohnindex steigt von `alt` (Stand 1. März 2026)
    auf `neu`, wenn `779 · neu ≥ 799 · alt` (ohne Rundung der Erhöhung; Lesart). -/
def verordnungErforderlich (alt neu : Nat) : Bool := decide (799 * alt ≤ 779 * neu)

/-- Der Satz der höheren Stufe ist nie niedriger: je höher die Stufe, desto höher der Stundensatz (ausgewiesen: Wertetabelle). -/
theorem satz_monoton (a b : Stufe) (h : a.rang ≤ b.rang) : stundensatzCent a ≤ stundensatzCent b := by
  cases a <;> cases b <;> simp_all [Stufe.rang, stundensatzCent]

/-- Der Satz der Verordnung 2026 liegt für jede Stufe über dem Satz des Gesetzes (Wortlautvergleich, keine Aussage über die Geltung; ausgewiesen: Wertetabelle). -/
theorem verordnung_hoeher_als_gesetz (s : Stufe) : stundensatzCent s < verordnungssatz2026Cent s := by
  cases s <;> decide

/-- § 52 Abs 4 StVG: Von den Therapiezeiten zählen höchstens fünf Stunden je Woche mit (ausgewiesen: entfaltet die Definition). -/
theorem therapie_hoechstens_fuenf_stunden (g t : Nat) : angerechneteMinuten g t ≤ g + 300 := by
  unfold angerechneteMinuten
  omega

/-- Therapiezeiten über fünf Stunden (300 Minuten) zählen nicht mehr: die angerechnete Zeit ist dann die gearbeitete Zeit plus 300 Minuten (ausgewiesen: entfaltet die Definition). -/
theorem therapie_ueber_fuenf_stunden_zaehlt_nicht (g t : Nat) (h : 300 ≤ t) : angerechneteMinuten g t = g + 300 := by
  unfold angerechneteMinuten
  omega

/-- Die Arbeitsvergütung wächst nie mit weniger Minuten. -/
theorem verguetung_mono (s : Stufe) {a b : Nat} (h : a ≤ b) : verguetungCent s a ≤ verguetungCent s b := by
  unfold verguetungCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Der Kostenbeitrag ohne Arbeit beträgt 4 672 Cent je Tag (das Vierfache von 11,68 Euro; ausgewiesen: Rechnung der Definition). -/
theorem kostenbeitrag_ohne_arbeit_je_tag : kostenbeitragOhneArbeitJeTagCent = 4672 := by decide

/-- § 54 Abs 1 StVG: Kostenbeitrag, Versicherungsanteil, Hausgeld und Rücklage ergeben genau die Arbeitsvergütung (ausgewiesen: entfaltet die Definition). -/
theorem abrechnung_summe (v a : Nat) :
    (abrechnung v a).kostenbeitrag + (abrechnung v a).alv + (abrechnung v a).hausgeld + (abrechnung v a).ruecklage = v := by
  unfold abrechnung kostenbeitragCent
  simp only
  omega

/-- § 32 Abs 2 und § 54 Abs 1 StVG: Hausgeld und Rücklage zusammen betragen höchstens ein Viertel der Arbeitsvergütung, aufgerundet auf den Cent (bei Versicherungsanteil 0 genau dieser Wert,
    `behalt_ohne_alv_ein_viertel_aufgerundet`, sonst weniger). -/
theorem behalt_hoechstens_ein_viertel (v a : Nat) : (abrechnung v a).hausgeld + (abrechnung v a).ruecklage ≤ (v + 3) / 4 := by
  unfold abrechnung kostenbeitragCent
  simp only
  omega

/-- Ohne Versicherungsanteil sind Hausgeld und Rücklage zusammen genau ein Viertel der Arbeitsvergütung, aufgerundet auf den Cent (der Kostenbeitrag wird abgerundet). -/
theorem behalt_ohne_alv_ein_viertel_aufgerundet (v : Nat) : (abrechnung v 0).hausgeld + (abrechnung v 0).ruecklage = (v + 3) / 4 := by
  unfold abrechnung kostenbeitragCent
  simp only
  omega

/-- Hausgeld und Rücklage unterscheiden sich um höchstens einen Cent (je zur Hälfte; ausgewiesen: entfaltet die Definition). -/
theorem hausgeld_ruecklage_je_zur_haelfte (v a : Nat) :
    (abrechnung v a).hausgeld ≤ (abrechnung v a).ruecklage ∧ (abrechnung v a).ruecklage ≤ (abrechnung v a).hausgeld + 1 := by
  unfold abrechnung
  simp only
  omega

/-- § 32 Abs 4 StVG: Ohne Verschulden an der fehlenden Arbeit entfällt der Kostenbeitrag ohne Arbeit (ausgewiesen: entfaltet die Definition). -/
theorem ohne_verschulden_kein_kostenbeitrag (tage : Nat) (e : Bool) : kostenbeitragOhneArbeit tage true e = 0 := by
  simp [kostenbeitragOhneArbeit]

/-- Wer mehr Minuten gearbeitet hat, bekommt nie weniger als Hausgeld und Rücklage (die Abrechnung ist in der Vergütung nicht fallend, solange der Versicherungsanteil gleich bleibt: Summe der beiden Teile). -/
theorem behalt_mono_im_minimum (v w : Nat) (h : v ≤ w) : (abrechnung v 0).hausgeld + (abrechnung v 0).ruecklage ≤ (abrechnung w 0).hausgeld + (abrechnung w 0).ruecklage := by
  unfold abrechnung kostenbeitragCent
  simp only
  omega

/-- § 52 Abs 2 StVG: Die Verordnung ist bei steigendem Index nie weniger nötig: Wer die Schwelle bei `neu` erreicht, erreicht sie bei jedem höheren Indexstand. -/
theorem verordnung_erforderlich_mono (alt neu neu' : Nat) (h : neu ≤ neu') (he : verordnungErforderlich alt neu = true) :
    verordnungErforderlich alt neu' = true := by
  unfold verordnungErforderlich at *
  simp at *
  omega

/-- Beispiele: Die Sätze der Stufen; 160 Stunden (9 600 Minuten) leichter Hilfsarbeit sind 124 640 Cent; 90 Minuten schwere Hilfsarbeit 1 315 Cent (13,155 Euro abgerundet); eine Woche mit 38 Stunden
    Arbeit und acht Stunden Therapie zählt 2 580 Minuten (38 · 60 + 300). -/
theorem verguetung_beispiele :
    stundensatzCent .leichteHilfsarbeit = 779 ∧ stundensatzCent .vorarbeiter = 1168 ∧
    verguetungCent .leichteHilfsarbeit 9600 = 124640 ∧ verguetungCent .schwereHilfsarbeit 90 = 1315 ∧
    angerechneteMinuten (38 * 60) (8 * 60) = 2580 := by
  decide

/-- Beispiel: 124 640 Cent brutto, ohne Versicherungsanteil: 93 480 Cent Kostenbeitrag und je 15 580 Cent Hausgeld und Rücklage; mit 1 000 Cent Versicherungsanteil 15 080 und 15 080 Cent. -/
theorem abrechnung_beispiel :
    abrechnung 124640 0 = { verguetung := 124640, kostenbeitrag := 93480, alv := 0, hausgeld := 15580, ruecklage := 15580 } ∧
    abrechnung 124640 1000 = { verguetung := 124640, kostenbeitrag := 93480, alv := 1000, hausgeld := 15080, ruecklage := 15080 } := by
  decide

/-- Beispiele zum Kostenbeitrag ohne Arbeit: 30 Tage kosten 140 160 Cent (1 401,60 Euro); ohne Verschulden oder bei ausgeschlossener Einhebung nichts. -/
theorem kostenbeitrag_ohne_arbeit_beispiele :
    kostenbeitragOhneArbeit 30 false false = 140160 ∧ kostenbeitragOhneArbeit 30 true false = 0 ∧ kostenbeitragOhneArbeit 30 false true = 0 := by
  decide

/-- Beispiele zur Valorisierung (Tariflohnindex, Stand 1. März 2026 gleich 1000): bei 1 025 noch keine Verordnung (2,5 vH), bei 1 026 ja (779 · 1026 = 799 254 ≥ 799 000). -/
theorem verordnung_beispiele :
    verordnungErforderlich 1000 1025 = false ∧ verordnungErforderlich 1000 1026 = true := by
  decide

/-- Beispiele zu § 54a Abs 2 und § 54 Abs 3: Die Informationspflicht gilt bei einem Jahr und einem Tag, nicht bei einem Jahr; die Rücklagegrenze von 1 000 Euro ist bei 1 000,01 Euro überschritten;
    fünf vH von 77 900 Cent sind 3 895 Cent. -/
theorem information_beispiele :
    informationPflicht { monate := 12, tage := 1 } = true ∧ informationPflicht { monate := 12 } = false ∧
    ruecklageInformationsgrenzeUeberschritten 100001 = true ∧ ruecklageInformationsgrenzeUeberschritten 100000 = false ∧
    hausgeldOhneArbeitCent 77900 = 3895 := by
  decide

end AustrianLawLean.StVG.Arbeitsverguetung
