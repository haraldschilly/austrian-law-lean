import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# K-GVG 2002: Ausländergrundverkehr (§§ 6, 7, 13, 15)

Fassung: RIS, Kärntner Grundverkehrsgesetz 2002 (K-GVG), Gesetzesnummer `20000167`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 6 (`LKT40004065`), § 7 (`LKT40004066`), § 13 (`LKT40007467`), § 15 (`LKT40016623`).

Zitate:
* **§ 6 lit a:** „natürliche Personen, die die österreichische Staatsbürgerschaft nicht besitzen“
* **§ 13 Abs 1 lit c:** „die Bestandnahme, wenn die Bestanddauer drei Jahre übersteigt“
* **§ 13 Abs 3 lit b:** „das Ausmaß des nach diesem Absatz genehmigungsfreien Grunderwerbes innerhalb von zehn Jahren 500 m2
  nicht übersteigt.“
* **§ 15 Abs 3:** „Diese Auflage ist auf höchstens zehn Jahre ab Rechtskraft der Genehmigung zu befristen.“

## Rechtsprechung

Die VwGH-Abfragen nach „GVG Krnt 2002 §13“, „§15“ und „§7“ (VwGH), „§13“ und „§15“ (OGH, LVwG) ergaben am 26. Dezember 2026
keinen Treffer.

## Geltungsbeginn

Die Funktionen geben für Rechtsgeschäfte vor dem 1. Jänner 2022 `none`: Ab diesem Tag führt das RIS die geltende Fassung des
§ 15; § 13 gilt seit 1. September 2012, §§ 6 und 7 seit 1. April 2004. Frühere Fassungen sind nicht modelliert.

## Lesarten

* „Ausschließlich oder überwiegend“ heißt mehr als die Hälfte.
* Alle Funktionen setzen Rechtsgeschäfte unter Lebenden voraus (§ 13 Abs 1); Erbschaften sind nicht erfasst.
* § 6 lit b („ihren satzungsmäßigen Sitz, ihre Hauptverwaltung oder ihre Hauptniederlassung nicht in Österreich haben“):
  Ob schon eines der drei im Ausland genügt oder alle drei dort liegen müssen, sagt der Text nicht eindeutig. Das Modell
  entscheidet es nicht: Ob lit b zutrifft, ist Eingabe (`bindungInOesterreich`).
* § 13 Abs 1 lit c meint den gewöhnlichen Bestandvertrag; gibt die Überlassung eine Stellung wie einem Eigentümer oder
  Dienstbarkeitsberechtigten, ist sie als `nutzungsrecht` (lit b) einzugeben, unabhängig von der Dauer.
* § 15 Abs 1 lit e knüpft an den ‚Rechtserwerb‘, das Modell rechnet auch dort mit dem Vertragstag.
* § 15 Abs 1: Die Literae a und b sind mit „und“, die übrigen mit „oder“ verbunden. Ob lit a (Flächenwidmung) auch zu lit c
  bis e gehört oder nur zu lit b, sagt die Gliederung nicht; wo beide Lesarten verschieden ausgehen, ist das Ergebnis
  `offen`.
* § 15 Abs 1 lit b und e: „Mindestens fünf Jahre“ Hauptwohnsitz sind erfüllt, wenn der fünfte Jahrestag des Beginns
  spätestens der Vertragstag ist (bloßer Zeitablauf, nicht verschoben).

## Befunde

* Eine gewöhnliche Bestandnahme ist erst genehmigungsbedürftig, wenn die Dauer drei Jahre übersteigt; bei unbestimmter Dauer bleibt
  das Modell `offen`.
* Ob die Flächenwidmung (§ 15 Abs 1 lit a) auch für die Gründe der lit c bis e gilt, ist nach der Gliederung offen
  (`widmung_offen`).

## Nicht modelliert

* § 13 Abs 2 lit a (Agrarverfahren, Dienstbarkeiten) nur als Eingabe; § 13 Abs 1 lit e bis g nur als Art.
* § 14 (Antrag und Fristen: `KGVG.Verfahren`), § 15 Abs 2, 4 und 5 (Verwendungszweck, Fristverlängerung).
* Inhalt von EU-Recht und Staatsverträgen: Freiheit und Gleichstellung sind Eingaben (§ 7 Abs 2: Erklärung mit Nachweisen).
* @nicht-modelliert p7/t1: Überschrift.
* @nicht-modelliert p7/abs2: Erklärung mit Nachweisen; die Ausübung ist als Tatsache `Gleichstellung.inAusuebung` eingegeben.
* @nicht-modelliert p15/abs2: Festlegung des Verwendungszwecks im Bescheid, ohne eigene Voraussetzung.
* @nicht-modelliert p15/abs4: Fristverlängerung aus besonders berücksichtigungswürdigen Gründen, Wertung der Behörde.
* @nicht-modelliert p15/abs5: Änderung des Verwendungszwecks, nur wieder die Voraussetzungen des Abs 1.
* @nicht-modelliert p15/abs6: Antrag vor Fristablauf bzw. vor der Änderung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 13, 15 K-GVG (Ausländer, Ausnahmen, Genehmigungsgründe) | `arrondierung`, `widmung_offen`

namespace AustrianLawLean.KGVG.Auslaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Vertragstag gilt die modellierte Fassung. -/
def ab : Datum := ⟨2022, 1, 1⟩

/-! ## Wer ist Ausländer (§§ 6 und 7) -/

/-- § 6 lit a bis e; Anteile in Hundertstelprozent (5000 ist die Hälfte). -/
inductive Erwerber where
  | mensch (oesterreicher : Bool)
  /-- lit b und c: juristische Person oder Personengemeinschaft. `bindungInOesterreich`: lit b trifft nicht zu
  (sicher, wenn Sitz, Hauptverwaltung und Hauptniederlassung in Österreich liegen; sonst siehe Lesarten); `auslaendischeVerfuegungsmacht`: steht überwiegend in ausländischer Verfügungsmacht. -/
  | gesellschaft (bindungInOesterreich : Bool) (auslaenderBeteiligung : Nat) (auslaendischeVerfuegungsmacht : Bool)
  /-- lit d: Verein; Anteil der Ausländer an den ordentlichen, stimmberechtigten Mitgliedern. -/
  | verein (auslaenderMitglieder : Nat)
  /-- lit e: Stiftung oder Fonds; Anteil, der Ausländern zukommt. -/
  | stiftung (auslaenderBeguenstigt : Nat)
  deriving DecidableEq, Repr

/-- § 6: Ist der Erwerber Ausländer?
    @key p6 -/
def istAuslaender : Erwerber → Bool
  | .mensch oe => !oe
  | .gesellschaft bindung beteiligung macht => !bindung || decide (5000 < beteiligung) || macht
  | .verein m => decide (5000 < m)
  | .stiftung b => decide (5000 < b)

/-- § 6 lit c bis e: Genau die Hälfte macht noch nicht zum Ausländer. -/
theorem haelfte_genuegt_nicht : istAuslaender (.gesellschaft true 5000 false) = false ∧ istAuslaender (.verein 5000) = false
    ∧ istAuslaender (.stiftung 5000) = false ∧ istAuslaender (.gesellschaft true 5100 false) = true
    ∧ istAuslaender (.gesellschaft true 0 true) = true ∧ istAuslaender (.gesellschaft false 0 false) = true := by decide

/-- § 7 Abs 1 lit a bis e. -/
inductive Freiheit where
  | arbeitnehmer | niederlassung | dienstleistung | aufenthalt | kapital
  deriving DecidableEq, Repr

/-- § 7: die Umstände der Gleichstellung. -/
structure Gleichstellung where
  /-- Abs 1: Staatsangehöriger eines EU- oder EWR-Staats oder dort gegründete Gesellschaft mit Sitz dort. -/
  euEwrAngehoerig : Bool
  /-- Abs 1 lit a bis e: Erwerb in Ausübung der Freizügigkeit, der Niederlassungs-, Dienstleistungs-, Aufenthalts- oder
  Kapitalverkehrsfreiheit (nach Abs 2 nachgewiesen). -/
  inAusuebung : Option Freiheit
  /-- Abs 1 Satz 2: ansässig in einem EU- oder EWR-Staat. -/
  imEwrAnsaessig : Bool
  /-- Abs 3: Gleichstellung aus sonstigen Staatsverträgen oder EU-Verträgen mit anderen Staaten. -/
  staatsvertrag : Wertung

/-- § 7: Ist der Erwerber Inländern gleichgestellt? Für Dienstleistung (lit c) und Kapitalverkehr (lit e) genügt die
    Ansässigkeit, die Staatsangehörigkeit ist unbeachtlich (Abs 1 Satz 2).
    @key p7/abs1, p7/abs3 -/
def gleichgestellt (g : Gleichstellung) : Wertung :=
  match g.inAusuebung with
  | some .dienstleistung | some .kapital => if g.euEwrAngehoerig || g.imEwrAnsaessig then .ja else g.staatsvertrag
  | some _ => if g.euEwrAngehoerig then .ja else g.staatsvertrag
  | none => g.staatsvertrag

/-- § 7 Abs 1 Satz 2: Für den Kapitalverkehr genügt die Ansässigkeit, für die Freizügigkeit nicht. -/
theorem ansaessigkeit_genuegt : gleichgestellt ⟨false, some .kapital, true, .nein⟩ = .ja
    ∧ gleichgestellt ⟨false, some .arbeitnehmer, true, .nein⟩ = .nein
    ∧ gleichgestellt ⟨true, some .arbeitnehmer, false, .nein⟩ = .ja
    ∧ gleichgestellt ⟨true, none, false, .nein⟩ = .nein ∧ gleichgestellt ⟨false, none, false, .offen⟩ = .offen := by
  decide

/-! ## Genehmigungspflicht (§ 13) -/

/-- § 13 Abs 1: Art des Rechtsgeschäfts. -/
inductive Art where
  /-- lit a: Eigentum. -/
  | eigentum
  /-- lit b: Fruchtgenuss, Gebrauch, Wohnrecht oder ähnliche Überlassung. -/
  | nutzungsrecht
  /-- lit c: Bestandnahme; Dauer in vollen Monaten und zusätzlichen Tagen (zusammengerechnet nach lit c), `none` bei
  unbestimmter Dauer. -/
  | bestand (dauer : Option (Nat × Nat))
  /-- lit d: Baurecht oder Bauwerk auf fremdem Grund. -/
  | baurecht
  /-- lit e bis g: weitere im Gesetz genannte Überlassungen, Pfandrechte mit Nutzung, Mitbenützungsrechte. -/
  | sonstigeNachEBisG
  deriving DecidableEq, Repr

/-- § 13 Abs 2 und 3: die Ausnahmen. -/
structure Ausnahmen where
  /-- lit a: Agrarverfahren oder ausschließlich Geh-, Fahr-, Leitungsrechte, Dienstbarkeiten an land- oder
  forstwirtschaftlichem Grund. -/
  agrarOderDienstbarkeit : Bool
  /-- lit b: §§ 13 und 15 Liegenschaftsteilungsgesetz. -/
  liegenschaftsteilung : Bool
  /-- lit c: zwischen Ehegatten, eingetragenen Partnern, Verwandten in gerader Linie und bis zum zweiten Grad der
  Seitenlinie sowie Wahlkindern, auch wenn der Ehegatte oder Partner einer dieser Personen gemeinsam mit ihr
  erwirbt. -/
  angehoerige : Bool
  /-- lit d: durch einen Miteigentümer bei Aufhebung der Gemeinschaft oder Änderung der Quoten. -/
  miteigentuemer : Bool
  /-- lit e: Ehegatten oder Partner begründen gemeinsam Miteigentum, einer ist Österreicher oder gleichgestellt und
  erwirbt diesen Anteil in Hundertstelprozent; `none` sonst. -/
  gemeinsamMitInlaenderAnteil : Option Nat
  /-- Abs 3: Vergrößerung eines Ausländergrundstücks zur Arrondierung: genehmigungsfrei schon erworbene Fläche der letzten
  zehn Jahre samt diesem Kauf in m², `none` ohne Arrondierungszweck. -/
  arrondierungM2 : Option Nat

/-- § 13 Abs 1 lit c: Ist diese Art an sich genehmigungsbedürftig? Bestand nur, wenn die Dauer drei Jahre übersteigt;
    bei unbestimmter Dauer sagt der Text das nicht (`offen`).
    @key p13/abs1 -/
def artPflichtig : Art → Wertung
  | .bestand none => .offen
  | .bestand (some (m, t)) => if 36 < m || (m == 36 && 0 < t) then .ja else .nein
  | _ => .ja

/-- § 13 Abs 2 und 3: Ist das Geschäft ausgenommen?
    @key p13/abs2 -/
def ausnahme (art : Art) (a : Ausnahmen) : Bool :=
  a.agrarOderDienstbarkeit || a.liegenschaftsteilung || a.angehoerige
  || (art == .eigentum && a.miteigentuemer)
  || (art == .eigentum && (match a.gemeinsamMitInlaenderAnteil with | some p => decide (5000 ≤ p) | none => false))
  || (art == .eigentum && (match a.arrondierungM2 with | some m => decide (m ≤ 500) | none => false))

/-- § 13 Abs 3 lit b: 500 m² Grundstückskauf sind noch frei, 501 m² nicht, ein Baurecht gar nicht; beim gemeinsamen Erwerb
    zählt ein Anteil ab 50 %.
    @key p13/abs3 -/
theorem arrondierung : ausnahme .eigentum ⟨false, false, false, false, none, some 500⟩ = true
    ∧ ausnahme .eigentum ⟨false, false, false, false, none, some 501⟩ = false
    ∧ ausnahme .baurecht ⟨false, false, false, false, none, some 500⟩ = false
    ∧ ausnahme .eigentum ⟨false, false, false, false, some 5000, none⟩ = true
    ∧ ausnahme .eigentum ⟨false, false, false, false, some 4999, none⟩ = false
    ∧ ausnahme .baurecht ⟨false, false, false, false, some 5000, none⟩ = false
    ∧ ausnahme .baurecht ⟨false, false, false, true, none, none⟩ = false := by decide

/-- § 13 Abs 1: Braucht das Geschäft die Genehmigung der Bezirksverwaltungsbehörde? `none` vor dem Geltungsbeginn.
    @key p13/abs1 -/
def genehmigungNoetig (stichtag : Datum) (e : Erwerber) (g : Gleichstellung) (art : Art) (a : Ausnahmen) :
    Option Wertung :=
  if Datum.lt stichtag ab then none
  else if !istAuslaender e || ausnahme art a then some .nein
  else some (Wertung.und (artPflichtig art) (Wertung.nicht (gleichgestellt g)))

/-- Gleichgestellte, Inländer und Ausnahmen: nie eine Genehmigung. -/
theorem frei_wenn (stichtag : Datum) (e : Erwerber) (g : Gleichstellung) (art : Art) (a : Ausnahmen)
    (hs : Datum.lt stichtag ab = false) (h : istAuslaender e = false ∨ ausnahme art a = true ∨ gleichgestellt g = .ja) :
    genehmigungNoetig stichtag e g art a = some .nein := by
  unfold genehmigungNoetig
  rcases h with h | h | h
  · simp [hs, h]
  · simp [hs, h]
  · simp only [hs, Bool.false_eq_true, ite_false, h]
    split
    · rfl
    · unfold artPflichtig
      split <;> (try split) <;> rfl

/-- Beispiel: Ein US-Bürger mietet drei Jahre (frei), einen Tag länger (pflichtig) oder auf unbestimmte Zeit (`offen`). -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨false, none, false, .nein⟩ (.bestand (some (36, 0)))
      ⟨false, false, false, false, none, none⟩ = some .nein
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨false, none, false, .nein⟩ (.bestand (some (36, 1)))
      ⟨false, false, false, false, none, none⟩ = some .ja
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨false, none, false, .nein⟩ (.bestand none)
      ⟨false, false, false, false, none, none⟩ = some .offen
    ∧ genehmigungNoetig ⟨2021, 12, 31⟩ (.mensch false) ⟨false, none, false, .nein⟩ .eigentum
      ⟨false, false, false, false, none, none⟩ = none
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨true, some .arbeitnehmer, false, .nein⟩ .eigentum
      ⟨false, false, false, false, none, none⟩ = some .nein := by decide +kernel

/-- Beispiel zu `frei_wenn`. -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch true) ⟨false, none, false, .offen⟩ .eigentum
    ⟨false, false, false, false, none, none⟩ = some .nein :=
  frei_wenn _ _ _ _ _ (by decide +kernel) (Or.inl rfl)

/-! ## Genehmigungsgründe (§ 15 Abs 1) -/

/-- § 15 Abs 1: die Gründe. -/
structure Antrag where
  /-- lit a: Die Nutzung widerspricht nicht dem Flächenwidmungsplan oder einer Einzelbewilligung. -/
  widmungOk : Wertung
  /-- lit b: Das Grundstück soll dem Ausländer oder seinen Angehörigen als Wohnsitz dienen. -/
  alsWohnsitz : Bool
  /-- lit b: Er, sein Partner oder seine minderjährigen Kinder haben noch an keinem anderen Grundstück in Kärnten Rechte. -/
  keinAnderesGrundstueck : Bool
  /-- lit b und e: Beginn des ununterbrochenen Hauptwohnsitzes in Österreich, `none` ohne. -/
  hauptwohnsitzSeit : Option Datum
  /-- lit b und e: Ist nicht zu erwarten, dass der Hauptwohnsitz ins Ausland verlegt wird? -/
  bleibtImInland : Wertung
  /-- lit c: Betriebsstätte, mit Widmung und Zielen der Raumordnung vereinbar. -/
  betriebsstaette : Wertung
  /-- lit d: in besonderem Maß geeignet, die Ziele der Raumordnung zu verwirklichen. -/
  raumordnungsziele : Wertung
  /-- lit e: Freizeitwohnsitz mit Sonderwidmung als Apartmenthaus oder Freizeitwohnsitz und aufrechter Baubewilligung. -/
  freizeitMitSonderwidmung : Bool

/-- Fünf Jahre ununterbrochen Hauptwohnsitz vor dem Vertragstag. -/
def fuenfJahre (seit : Option Datum) (stichtag : Datum) : Bool :=
  match seit with
  | some d => Datum.le (Datum.plusJahre d 5) stichtag
  | none => false

/-- § 15 Abs 1 lit b ohne lit a: Wohnsitz; ein weiteres Grundstück nur mit fünf Jahren Hauptwohnsitz. -/
def wohnsitz (stichtag : Datum) (a : Antrag) : Wertung :=
  if !a.alsWohnsitz then .nein
  else if a.keinAnderesGrundstueck then .ja
  else if fuenfJahre a.hauptwohnsitzSeit stichtag then a.bleibtImInland else .nein

/-- § 15 Abs 1 lit e: Freizeitwohnsitz. -/
def freizeit (stichtag : Datum) (a : Antrag) : Wertung :=
  if a.freizeitMitSonderwidmung && fuenfJahre a.hauptwohnsitzSeit stichtag then a.bleibtImInland else .nein

/-- § 15 Abs 1: Hat die Behörde zu genehmigen? Lesart 1: (a und b) oder c oder d oder e. Lesart 2: a und (b oder c oder
    d oder e). Gehen sie verschieden aus: `offen`. `none` vor dem Geltungsbeginn.
    @key p15/abs1 -/
def zuGenehmigen (stichtag : Datum) (a : Antrag) : Option Wertung :=
  if Datum.lt stichtag ab then none
  else
    let rest := Wertung.oder a.betriebsstaette (Wertung.oder a.raumordnungsziele (freizeit stichtag a))
    let eng := Wertung.oder (Wertung.und a.widmungOk (wohnsitz stichtag a)) rest
    let weit := Wertung.und a.widmungOk (Wertung.oder (wohnsitz stichtag a) rest)
    some (if eng = weit then eng else .offen)

/-- Die Gliederung bleibt offen: Widerspricht die Nutzung der Widmung, aber liegt ein besonderes Raumordnungsinteresse vor,
    so sagen die beiden Lesarten Verschiedenes. -/
theorem widmung_offen :
    zuGenehmigen ⟨2026, 3, 2⟩ ⟨.nein, false, false, none, .offen, .nein, .ja, false⟩ = some .offen := by decide +kernel

/-- § 15 Abs 1 lit b: Ein zweites Grundstück erst nach fünf Jahren Hauptwohnsitz (am Jahrestag, nicht davor). -/
theorem zweites_grundstueck :
    zuGenehmigen ⟨2026, 3, 2⟩ ⟨.ja, true, false, some ⟨2021, 3, 2⟩, .ja, .nein, .nein, false⟩ = some .ja
      ∧ zuGenehmigen ⟨2026, 3, 1⟩ ⟨.ja, true, false, some ⟨2021, 3, 2⟩, .ja, .nein, .nein, false⟩ = some .nein
      ∧ zuGenehmigen ⟨2026, 3, 1⟩ ⟨.ja, true, true, none, .nein, .nein, .nein, false⟩ = some .ja
      ∧ zuGenehmigen ⟨2026, 3, 2⟩ ⟨.ja, false, true, some ⟨2021, 3, 2⟩, .ja, .nein, .nein, true⟩ = some .ja := by
  decide +kernel

/-- § 15 Abs 3: Liegt eine Frist einer Auflage (Monate) in den gesetzlichen Grenzen? Die Verwendungsauflage höchstens zehn
    Jahre ab Rechtskraft; die Bebauungsfrist beim Eigentumserwerb an unbebautem Grund nach § 3 Abs 2 lit a Z 1
    (`bebauungsfrist`) nicht weniger als sechs und nicht mehr als zehn Jahre.
    @key p15/abs3 -/
def auflagenfristZulaessig (bebauungsfrist : Bool) (monate : Nat) : Bool :=
  decide (monate ≤ 120) && (!bebauungsfrist || decide (72 ≤ monate))

/-- § 15 Abs 3: Höchstens zehn Jahre (120 Monate); die Bebauungsfrist mindestens sechs (72). -/
theorem auflagenfrist_grenzen : auflagenfristZulaessig true 72 = true ∧ auflagenfristZulaessig true 71 = false
    ∧ auflagenfristZulaessig true 120 = true ∧ auflagenfristZulaessig false 121 = false
    ∧ auflagenfristZulaessig false 24 = true := by decide

end AustrianLawLean.KGVG.Auslaender
