import AustrianLawLean.BAO.AufzeichnungenUndKasse
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ordnungsvorschriften: andere Buchführungspflichten, Landesabgaben, Banken (§§ 130, 131a, 132b BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 130 (`NOR12043903`),
§ 131a (`NOR40173927`) seit 15. August 2015, § 132b (`NOR40185997`) seit 1. Jänner 2016. § 131 Abs 1 Z 2 lit b und c
(`NOR40274681`) sind unten mitgerechnet, die übrigen Bestimmungen der §§ 131 bis 132a in `BAO.AufzeichnungenUndKasse`.

Zitate:
* **§ 130 BAO:** „Sonstige Buchführungs- und Aufzeichnungspflichten werden durch die Bestimmungen der §§ 127 bis 129 nicht berührt.“
* **§ 131a Satz 1 BAO:** „Für Landes- und Gemeindeabgaben gilt Folgendes:“
* **§ 131a Z 1 Satz 1 BAO:** „Die Bestimmungen des § 131 Abs. 1 Z 2 lit. c gelten nicht.“
* **§ 131a Z 1 Satz 2 BAO:** „Im Übrigen gilt § 131 auch für Bücher und Aufzeichnungen, die nach landesgesetzlichen Bestimmungen zu führen sind oder ohne eine solche gesetzliche Verpflichtung geführt werden.“
* **§ 131a Z 2 BAO:** „Die Abgabenbehörde kann Erleichterungen von der Pflicht zur Führung von Büchern und Aufzeichnungen bewilligen, wenn die Bücher und Aufzeichnungen des Abgabepflichtigen die Gewähr für eine leichte Überprüfbarkeit bieten.“
* **§ 132b BAO:** „Auf Umsätze von Kreditinstituten im Sinne des § 1 Abs. 1 des Bankwesengesetzes – BWG, BGBl. Nr. 532/1993, und von Zweigstellen von CRR-Kreditinstituten aus Mitgliedstaaten gemäß § 9 BWG finden die Bestimmungen der §§ 131b und 132a keine Anwendung.“
* **§ 131 Abs 1 Z 2 lit b BAO:** „Soweit nach den §§ 124 oder 125 eine Verpflichtung zur Führung von Büchern besteht oder soweit ohne gesetzliche Verpflichtung Bücher geführt werden, sollen alle Bareingänge und Barausgänge in den Büchern oder in den Büchern zu Grunde liegenden Grundaufzeichnungen täglich einzeln festgehalten werden.“
* **§ 131 Abs 1 Z 2 lit c BAO:** „Abgabepflichtige, die gemäß § 126 Abs. 2 und Abs. 3 verpflichtet sind, ihre Einnahmen und Ausgaben aufzuzeichnen, sollen alle Bargeschäfte einzeln festhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH-Rechtssätze, Suche am 26. Dezember 2026 nach der Norm (§ 131 BAO: 120 Treffer, § 132 BAO: 32 Treffer, je die ersten zehn gesehen;
Entscheidungstexte nicht durchsucht). Zu § 132b nicht gesucht.

* **Lieferscheine** (VwGH 2000/14/0113, `ECLI:AT:VWGH:2003:2000140113.X05`): »Lieferscheine (bzw entsprechende Durchschriften) gehören zu
  den von der Aufbewahrungspflicht iSd § 132 Abs 1 BAO umfassten Unterlagen.«
* **Grundaufzeichnungen** (VwGH Ra 2019/13/0118, `ECLI:AT:VWGH:2021:RA2019130118.L01`): »Schon die Nichtaufbewahrung dieser
  Abrechnungsbelege ("Grundaufzeichnungen") begründet damit die Schätzungsberechtigung.« Die Schätzung selbst (§ 184) ist hier nicht
  modelliert.

## Annahmen

* ‚Sollen‘ ist eine Ordnungsvorschrift: Das Modell sagt nur, was festzuhalten ist, nicht, was eine Verletzung auslöst.
* Die Frage, ob Bücher oder Aufzeichnungen zu führen sind, ist Eingabe; die §§ 124 bis 126 rechnet dieses Modul nicht.

## Nicht modelliert

* Erleichterungen nach § 131a Z 2: Die Bewilligung ist Ermessen; gerechnet ist nur, unter welcher Voraussetzung sie in Frage kommt.
* Ob Bücher ‚die Gewähr für eine leichte Überprüfbarkeit bieten‘, ist eine Wertung.

@nicht-modelliert p130/t1: Vorbehaltsklausel: Weitere Buchführungspflichten aus anderen Vorschriften gelten neben den §§ 127 bis 129; ohne deren Inhalt ist nichts zu rechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130, 131a, 131 Abs 1 Z 2, 132b BAO | `bao_barfesthaltung_grenzfaelle`, `bao_kassenpflicht_bank`

namespace AustrianLawLean.BAO.Ordnung130

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BAO.AufzeichnungenUndKasse

/-! ## Bargeschäfte (§ 131 Abs 1 Z 2 lit b und c, § 131a Z 1) -/

/-- Wessen Abgabe es ist. -/
inductive Abgabe130 where
  /-- Bundesabgabe. -/
  | bund
  /-- Landes- oder Gemeindeabgabe (§ 131a). -/
  | landOderGemeinde
  deriving DecidableEq, Repr

/-- Wie die Ergebnisse festgehalten werden. -/
inductive Rechnungsart where
  /-- Bücher nach §§ 124 oder 125, verpflichtend oder freiwillig. -/
  | buecher
  /-- Aufzeichnung der Einnahmen und Ausgaben nach § 126 Abs 2 und 3. -/
  | einnahmenAusgaben
  /-- Keine von beiden. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Was nach § 131 Abs 1 Z 2 lit b und c einzeln festgehalten werden soll. -/
inductive Barfesthaltung where
  /-- Alle Bareingänge und Barausgänge, täglich einzeln (lit b). -/
  | taeglichEinzeln
  /-- Alle Bargeschäfte einzeln (lit c). -/
  | einzeln
  /-- Lit b und c verlangen hier nichts; das heißt nicht, dass nichts festzuhalten ist. -/
  | nichtNachDiesenLiterae
  deriving DecidableEq, Repr

/-- § 131 Abs 1 Z 2 lit b und c: Was soll einzeln festgehalten werden? Nach § 131a Z 1 gilt lit c bei Landes- und
    Gemeindeabgaben nicht.
    @key p131a/t1/satz1
    @key p131a/z1/satz1
    @key p131/abs1/z2/litb
    @key p131/abs1/z2/litc -/
def bao_barfesthaltung (a : Abgabe130) (r : Rechnungsart) : Barfesthaltung :=
  match r with
  | .buecher => .taeglichEinzeln
  | .einnahmenAusgaben => if a == .bund then .einzeln else .nichtNachDiesenLiterae
  | .sonstige => .nichtNachDiesenLiterae

/-- Lit c gilt nur bei Bundesabgaben; lit b bei allen. -/
theorem bao_barfesthaltung_grenzfaelle :
    bao_barfesthaltung .bund .einnahmenAusgaben = .einzeln ∧
    bao_barfesthaltung .landOderGemeinde .einnahmenAusgaben = .nichtNachDiesenLiterae ∧
    bao_barfesthaltung .landOderGemeinde .buecher = .taeglichEinzeln ∧
    bao_barfesthaltung .bund .buecher = .taeglichEinzeln ∧
    bao_barfesthaltung .bund .sonstige = .nichtNachDiesenLiterae := by decide

/-! ## Bücher nach Landesrecht (§ 131a Z 1 Satz 2) -/

/-- § 131a Z 1 Satz 2: Gilt § 131 bei Landes- und Gemeindeabgaben? Auch für Bücher und Aufzeichnungen, die nach
    Landesrecht zu führen sind oder ohne eine solche Pflicht geführt werden. `false` heißt nur: Dieser Satz erfasst den
    Fall nicht.
    @key p131a/z1/satz2 -/
def bao_landesbuecherErfasst (a : Abgabe130) (nachLandesrechtZuFuehren ohneSolchePflichtGefuehrt : Bool) : Bool :=
  a == .landOderGemeinde && (nachLandesrechtZuFuehren || ohneSolchePflichtGefuehrt)

theorem bao_landesbuecher_beispiele :
    bao_landesbuecherErfasst .landOderGemeinde true false = true ∧
    bao_landesbuecherErfasst .landOderGemeinde false true = true ∧
    bao_landesbuecherErfasst .landOderGemeinde false false = false ∧
    bao_landesbuecherErfasst .bund true true = false := by decide

/-! ## Erleichterungen (§ 131a Z 2) -/

/-- § 131a Z 2: Kommt eine bewilligte Erleichterung in Frage? Voraussetzung ist die Gewähr für eine leichte
    Überprüfbarkeit; ob die Behörde bewilligt, ist Ermessen (‚kann‘).
    @key p131a/z2 -/
def bao_erleichterungMoeglich131a (a : Abgabe130) (leichteUeberpruefbarkeit : Wertung) : Wertung :=
  if a == .landOderGemeinde then leichteUeberpruefbarkeit else .offen

theorem bao_erleichterung131a_beispiele :
    bao_erleichterungMoeglich131a .landOderGemeinde .ja = .ja ∧
    bao_erleichterungMoeglich131a .landOderGemeinde .nein = .nein ∧
    bao_erleichterungMoeglich131a .bund .ja = .offen := by decide

/-! ## Banken und Kassenpflicht (§ 132b) -/

/-- Wer die Umsätze macht. -/
inductive Institut where
  /-- Kreditinstitut nach § 1 Abs 1 BWG. -/
  | kreditinstitut
  /-- Zweigstelle eines CRR-Kreditinstituts aus einem Mitgliedstaat (§ 9 BWG). -/
  | crrZweigstelle
  /-- Sonstiger Unternehmer. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 132b: Die §§ 131b und 132a gelten für Umsätze der genannten Institute nicht.
    @key p132b/t1 -/
def bao_kassenpflichtAusgenommen (i : Institut) : Bool := i != .sonstiges

/-- Der Beginn der Kassenpflicht mit der Ausnahme des § 132b davor; sonst wie `AufzeichnungenUndKasse.erstmalig`. -/
def bao_erstmaligeKassenpflicht (i : Institut) (jahr : Nat) (z : Zeitraum) (umsatz bar : Nat) (art : Zugang) :
    Option Ausgang :=
  if bao_kassenpflichtAusgenommen i then none else some (erstmalig jahr z umsatz bar art)

/-- Für ein Kreditinstitut beginnt nie eine Kassenpflicht, für andere Unternehmer gilt die Rechnung des
    Kassenmoduls unverändert. -/
theorem bao_kassenpflicht_bank (jahr : Nat) (z : Zeitraum) (umsatz bar : Nat) (art : Zugang) :
    bao_erstmaligeKassenpflicht .kreditinstitut jahr z umsatz bar art = none ∧
    bao_erstmaligeKassenpflicht .crrZweigstelle jahr z umsatz bar art = none ∧
    bao_erstmaligeKassenpflicht .sonstiges jahr z umsatz bar art = some (erstmalig jahr z umsatz bar art) := by
  refine ⟨rfl, rfl, rfl⟩

end AustrianLawLean.BAO.Ordnung130
