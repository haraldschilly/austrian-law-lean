import AustrianLawLean.KtnDRG.Ruhestand

/-!
# Kärntner Dienstrechtsgesetz 1994: Auflösung des Dienstverhältnisses, Nachwirkung, Austritt, Entlassung (§§ 20 bis 22)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 20000360, Fassung: RIS, geltende Fassung am 2. Jänner 2027. § 20 (LKT40013382), § 21 (LKT40013383), § 22
(LKT40013384), alle ab 1. Jänner 1995 ohne spätere Fassung im RIS (historisch erfasst erst ab 2020). Personenkreis: Beamte des
Landes Kärnten (§ 1).

## Geltungsbeginn

Das RIS führt keine frühere Fassung. Landesrecht ist dort erst ab 2020 historisch erfasst; ob der Text für ältere Fälle gleich
lautete, ist nicht geprüft.

## Quellen

§ 20 Abs 2 Z 2: „wenn a) die verhängte Freiheitsstrafe ein Jahr übersteigt oder b) die nicht bedingt nachgesehene Freiheitsstrafe
sechs Monate übersteigt oder c) die Verurteilung auch oder ausschließlich wegen des Vergehens des Missbrauchs eines
Autoritätsverhältnisses (§ 212 StGB) erfolgt ist“. Schlussteil: „Das Dienstverhältnis wird jedoch nicht aufgelöst, wenn diese
Rechtsfolge bedingt nachgesehen wird, es sei denn, dass diese Nachsicht widerrufen wird.“

§ 20 Abs 4: „für die Dauer von sechs Monaten nach Auflösung des Dienstverhältnisses untersagt“ und „pauschal in der Höhe des
Dreifachen des für den letzten Monat des Dienstverhältnisses gebührenden Gehaltes“.

§ 21 Abs 2: „Die Austrittserklärung wird mit Ablauf des Monats wirksam, den der Beamte bestimmt, frühestens jedoch mit Ablauf des
Monats, in dem sie abgegeben wurde.“

§ 22: „ist mit Rechtskraft der zweiten Feststellung entlassen“.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "DienstrechtsG Krnt 1994 §20" --gericht Vwgh --text` (7 Rechtssätze); für §§ 21
und 22 je 0 Treffer.
* **VwGH 2001/12/0068 (ECLI:AT:VWGH:2001:2001120068.X04):** »Die Auflösung des Dienst(Ruhe)standsverhältnisses eines Beamten erfolgt
  gemäß § 20 Abs. 2 Z. 2 Krnt DienstrechtsG 1994 kraft Gesetzes. Diese Bestimmung sieht nicht vor, dass die verhängte
  Freiheitsstrafe von einem Jahr "unbedingt" überschritten sein muss.« Das Modell rechnet lit a mit der ganzen verhängten Strafe
  (`lit_a_auch_bedingt`).

## Lesarten

* **Sechs Monate des Abs 4:** vom Tag nach der Auflösung bis zum selben Monatstag sechs Monate später; der Tag ist nicht verschoben,
  weil an ihm keine Handlung hängt.
* **Amtsverlust** (§ 20 Abs 1 Z 4) richtet sich nach § 27 Abs 1 StGB; ob er eingetreten ist, ist eine Eingabe (siehe
  `StGB.Amtsverlust`).

## Nicht modelliert

§ 20 Abs 1 Z 2 und Abs 1a (entfallen), § 20 Abs 2 Z 3 (entfallen), § 20 Abs 2 Z 1 (die Disziplinarstrafe des Verlustes aller Rechte löst selbst auf; keine weitere
Bedingung), § 22a (Fortbestand beim Wehr-, Zivil- und Auslandseinsatz mit
Ruhen der Dienstpflichten und Entfall der Bezüge; keine Frist oder Zahl).
-/

-- Modultabelle: §§ 20 bis 22 K-DRG 1994 (Auflösung des Dienstverhältnisses, Nachwirkung, Austritt) | `lit_a_auch_bedingt`

set_option autoImplicit false

namespace AustrianLawLean.KtnDRG.Beendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnDRG.Ruhestand (monatsIndex)

/-- Die Gründe des § 20 Abs 1. -/
inductive Grund where
  | austritt
  | entlassung
  | amtsverlust
  /-- Z 5 lit a: Verlust der österreichischen Staatsbürgerschaft. -/
  | staatsbuergerschaft
  /-- Z 5 lit b: Wegfall der Ernennungserfordernisse nach § 4 Abs 1 Z 1 lit b. -/
  | erfordernisLitB
  | tod
  deriving DecidableEq, Repr

/-- **§ 20 Abs 1:** Löst der Grund das Dienstverhältnis auf? Z 5 lit a gilt nur bei Verwendungen nach § 4 Abs 6, lit b nur bei den
    sonstigen Verwendungen.
    @key 20000360/p20/abs1
    @nicht-modelliert 20000360/p20/abs1a: entfallen. -/
def loestAuf (g : Grund) (verwendungNach4Abs6 : Bool) : Bool :=
  match g with
  | .austritt | .entlassung | .amtsverlust | .tod => true
  | .staatsbuergerschaft => verwendungNach4Abs6
  | .erfordernisLitB => !verwendungNach4Abs6

/-- Eine Freiheitsstrafe in Monaten und Tagen. -/
structure Strafe where
  monate : Nat
  tage : Nat

/-- Mehr als `n` Monate. -/
def uebersteigt (s : Strafe) (n : Nat) : Bool := decide (n < s.monate ∨ (s.monate = n ∧ 0 < s.tage))

/-- Eine Verurteilung eines Beamten des Ruhestandes. -/
structure Verurteilung where
  /-- Tag der Rechtskraft. -/
  stichtag : Datum
  inlaendischesOrdentlichesGericht : Bool
  vorsatz : Bool
  verhaengt : Strafe
  nichtBedingtNachgesehen : Strafe
  /-- Auch oder ausschließlich wegen § 212 StGB. -/
  autoritaetsmissbrauch : Bool
  rechtsfolgeBedingtNachgesehen : Bool
  nachsichtWiderrufen : Bool

/-- **§ 20 Abs 2 Z 2 mit Schlussteil:** Löst die Verurteilung das Ruhestandsverhältnis auf?
    @key 20000360/p20/abs2 -/
def ruhestandAufgeloest (v : Verurteilung) : Wertung :=
  if v.stichtag.lt ⟨2020, 1, 1⟩ then .offen
  else Wertung.ofBool (v.inlaendischesOrdentlichesGericht && v.vorsatz
    && (uebersteigt v.verhaengt 12 || uebersteigt v.nichtBedingtNachgesehen 6 || v.autoritaetsmissbrauch)
    && (!v.rechtsfolgeBedingtNachgesehen || v.nachsichtWiderrufen))

/-- **§ 20 Abs 3:** Ein Anspruch erlischt, wenn er sich nicht auf die Zeit vor der Auflösung bezieht und das Gesetz nichts anderes
    bestimmt.
    @key 20000360/p20/abs3 -/
def anspruchErlischt (beziehtSichAufZeitDavor andersBestimmt : Bool) : Bool :=
  !beziehtSichAufZeitDavor && !andersBestimmt

/-- Tatsachen zur Tätigkeit nach der Auflösung (§ 20 Abs 4 und 5). -/
structure Taetigkeit where
  aufloesung : Datum
  am : Datum
  nichtUnterRechnungshofkontrolle : Bool
  /-- Dienstliche Entscheidungen der letzten zwölf Monate hatten maßgeblichen Einfluss auf die Rechtsposition. -/
  massgeblicherEinfluss : Wertung
  vertrauenGefaehrdet : Wertung
  fortkommenUnbilligErschwert : Wertung
  /-- Gehalt des letzten Monats in Cent. -/
  gehaltLetzterMonat : Nat
  /-- Gehalt eines Beamten der Allgemeinen Verwaltung, Dienstklasse V, Gehaltsstufe 4, in Cent (Betrag aus der Gehaltstabelle). -/
  schwelle : Nat
  dienstgeberGabAnlass : Wertung

/-- Liegt der Tag in den sechs Monaten nach der Auflösung? -/
def imSperrzeitraum (aufloesung am : Datum) : Bool :=
  aufloesung.lt am && am.le (Datum.plusMonate aufloesung 6)

/-- **§ 20 Abs 4 und 5:** Ist die Tätigkeit untersagt?
    @key 20000360/p20/abs4
    @key 20000360/p20/abs5 -/
def taetigkeitUntersagt (t : Taetigkeit) : Wertung :=
  if t.aufloesung.lt ⟨2020, 1, 1⟩ then .offen
  else (Wertung.ofBool (imSperrzeitraum t.aufloesung t.am && t.nichtUnterRechnungshofkontrolle)).und
    (t.massgeblicherEinfluss.und (t.vertrauenGefaehrdet.und
      (t.fortkommenUnbilligErschwert.nicht.und
        ((Wertung.ofBool (decide (t.schwelle < t.gehaltLetzterMonat))).und t.dienstgeberGabAnlass.nicht))))

/-- **§ 20 Abs 4 Schlussteil:** Pauschaler Schadenersatz bei Zuwiderhandeln, dreifaches Gehalt des letzten Monats in Cent; ein
    weiterer Schaden ist ausgeschlossen. `none`, wenn offen ist, ob die Tätigkeit untersagt war. -/
def schadenersatz (t : Taetigkeit) : Option Nat :=
  match taetigkeitUntersagt t with
  | .ja => some (3 * t.gehaltLetzterMonat)
  | .nein => some 0
  | .offen => none

/-- **§ 21 Abs 1 und 2:** Monat, mit dessen Ablauf der schriftlich erklärte Austritt wirksam wird. `none`, wenn die Erklärung nicht
    schriftlich ist oder vor 2020 abgegeben wurde (Wortlaut davor nicht erfasst).
    @key 20000360/p21/abs1
    @key 20000360/p21/abs2 -/
def austrittWirksamMonat (schriftlich : Bool) (abgabe : Datum) (bestimmt : Option Nat) : Option Nat :=
  let stichtag : Datum := ⟨2020, 1, 1⟩
  if schriftlich && stichtag.le abgabe then some (max (monatsIndex abgabe) (bestimmt.getD 0)) else none

/-- **§ 22:** Entlassen, wer zweimal rechtskräftig die Feststellung des nicht aufgewiesenen Arbeitserfolges trotz nachweislicher
    Ermahnung erhalten hat; der Zeitpunkt ist die Rechtskraft der zweiten Feststellung.
    @key 20000360/p22 -/
def entlassenKraftGesetzes (rechtskraeftigeFeststellungen : Nat) (ermahnt : Bool) : Bool :=
  ermahnt && decide (2 ≤ rechtskraeftigeFeststellungen)

/-! ## Beispiele und Sätze -/

/-- Lit a zählt die ganze verhängte Strafe, auch wenn sie bedingt nachgesehen ist (VwGH 2001/12/0068): 14 Monate, ganz bedingt. -/
def musterBedingt : Verurteilung :=
  { stichtag := ⟨2027, 1, 15⟩, inlaendischesOrdentlichesGericht := true, vorsatz := true, verhaengt := ⟨14, 0⟩, nichtBedingtNachgesehen := ⟨0, 0⟩,
    autoritaetsmissbrauch := false, rechtsfolgeBedingtNachgesehen := false, nachsichtWiderrufen := false }

theorem lit_a_auch_bedingt (v : Verurteilung) (h0 : v.stichtag.lt ⟨2020, 1, 1⟩ = false) (h1 : v.inlaendischesOrdentlichesGericht = true) (h2 : v.vorsatz = true)
    (h3 : 12 < v.verhaengt.monate) (h4 : v.rechtsfolgeBedingtNachgesehen = false) : ruhestandAufgeloest v = .ja := by
  simp [ruhestandAufgeloest, uebersteigt, h0, h1, h2, h3, h4, Wertung.ofBool]

example : ruhestandAufgeloest musterBedingt = .ja := lit_a_auch_bedingt _ (by decide) rfl rfl (by decide) rfl

/-- Genau ein Jahr übersteigt ein Jahr nicht, ein Tag mehr schon; genau sechs Monate unbedingt reichen nicht. -/
example : ruhestandAufgeloest { musterBedingt with verhaengt := ⟨12, 0⟩ } = .nein
    ∧ ruhestandAufgeloest { musterBedingt with verhaengt := ⟨12, 1⟩ } = .ja
    ∧ ruhestandAufgeloest { musterBedingt with verhaengt := ⟨12, 0⟩, nichtBedingtNachgesehen := ⟨6, 0⟩ } = .nein
    ∧ ruhestandAufgeloest { musterBedingt with verhaengt := ⟨7, 0⟩, nichtBedingtNachgesehen := ⟨6, 1⟩ } = .ja
    ∧ ruhestandAufgeloest { musterBedingt with verhaengt := ⟨1, 0⟩, autoritaetsmissbrauch := true } = .ja
    ∧ ruhestandAufgeloest { musterBedingt with vorsatz := false } = .nein
    ∧ ruhestandAufgeloest { musterBedingt with rechtsfolgeBedingtNachgesehen := true } = .nein
    ∧ ruhestandAufgeloest { musterBedingt with rechtsfolgeBedingtNachgesehen := true, nachsichtWiderrufen := true } = .ja
    ∧ ruhestandAufgeloest { musterBedingt with stichtag := ⟨2019, 12, 31⟩ } = .offen := by decide

example : loestAuf .staatsbuergerschaft true = true ∧ loestAuf .staatsbuergerschaft false = false
    ∧ loestAuf .erfordernisLitB false = true ∧ loestAuf .erfordernisLitB true = false ∧ loestAuf .tod false = true
    ∧ anspruchErlischt false false = true ∧ anspruchErlischt true false = false ∧ anspruchErlischt false true = false := by decide

/-- Wer nach der Auflösung am 31. März 2027 bei einem früher betreuten Unternehmen anfängt. -/
def musterTaetigkeit : Taetigkeit :=
  { aufloesung := ⟨2027, 3, 31⟩, am := ⟨2027, 9, 30⟩, nichtUnterRechnungshofkontrolle := true, massgeblicherEinfluss := .ja,
    vertrauenGefaehrdet := .ja, fortkommenUnbilligErschwert := .nein, gehaltLetzterMonat := 500000, schwelle := 300000,
    dienstgeberGabAnlass := .nein }

example : taetigkeitUntersagt musterTaetigkeit = .ja ∧ schadenersatz musterTaetigkeit = some 1500000
    ∧ taetigkeitUntersagt { musterTaetigkeit with am := ⟨2027, 10, 1⟩ } = .nein
    ∧ taetigkeitUntersagt { musterTaetigkeit with aufloesung := ⟨2019, 3, 31⟩, am := ⟨2019, 9, 30⟩ } = .offen
    ∧ taetigkeitUntersagt { musterTaetigkeit with am := ⟨2027, 3, 31⟩ } = .nein
    ∧ taetigkeitUntersagt { musterTaetigkeit with gehaltLetzterMonat := 300000 } = .nein
    ∧ taetigkeitUntersagt { musterTaetigkeit with gehaltLetzterMonat := 300001 } = .ja
    ∧ taetigkeitUntersagt { musterTaetigkeit with massgeblicherEinfluss := .offen } = .offen
    ∧ schadenersatz { musterTaetigkeit with massgeblicherEinfluss := .offen } = none
    ∧ schadenersatz { musterTaetigkeit with nichtUnterRechnungshofkontrolle := false } = some 0 := by decide +kernel

/-- Austritt ohne bestimmten Termin wirkt zum Monatsende der Abgabe; ein früher bestimmter Termin ändert nichts. -/
example : austrittWirksamMonat true ⟨2027, 5, 20⟩ none = some (2027 * 12 + 4)
    ∧ austrittWirksamMonat true ⟨2027, 5, 20⟩ (some (2027 * 12 + 1)) = some (2027 * 12 + 4)
    ∧ austrittWirksamMonat true ⟨2027, 5, 20⟩ (some (2027 * 12 + 8)) = some (2027 * 12 + 8)
    ∧ austrittWirksamMonat false ⟨2027, 5, 20⟩ none = none ∧ austrittWirksamMonat true ⟨2019, 5, 20⟩ none = none := by decide

example : entlassenKraftGesetzes 2 true = true ∧ entlassenKraftGesetzes 1 true = false ∧ entlassenKraftGesetzes 2 false = false := by
  decide

end AustrianLawLean.KtnDRG.Beendigung
