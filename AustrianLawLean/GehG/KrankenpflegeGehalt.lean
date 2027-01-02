import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.VBG.Krankenpflege

/-!
# Bundesbeamte, Krankenpflegedienst: Gehalt, Dienstalterszulage, Chargenzulage und Vergütung (§§ 108 bis 112 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 108 (`NOR12109236`), § 109 (`NOR40274416`), § 110 (`NOR40274417`), § 111 (`NOR40274418`), § 112 (`NOR40274419`).

Personenkreis: Beamtinnen und Beamte des Bundes der Besoldungsgruppe Krankenpflegedienst; nicht Vertragsbedienstete (dafür das Vertragsbedienstetengesetz), nicht Landes- oder
Gemeindebedienstete.

Zitate:
* **§ 111 Abs 1 GehG:** „Beamten des Krankenpflegedienstes gebührt für die Dauer der Ausübung einer der im Abs. 2 angeführten Funktionen eine ruhegenußfähige Pflegedienst-Chargenzulage.“
* **§ 112 Abs 4 Satz 2 GehG:** „Diese Verringerung der Vergütung wird abweichend von Abs. 3a für den Zeitraum wirksam, für den die Maßnahme nach Z 1, 2 oder 3 gilt.“

## Rechtsprechung

Für die §§ 108 bis 112 nicht abgefragt.

## Spannungen

**Bloße Wortlautfragen:**
* § 112 Abs 1 nennt für K 5 und K 6 als Beginn der höheren Vergütung die Gehaltsstufe 6 „(2. Jahr)“, für die anderen Gruppen einen Monat; gerechnet ist der 13. Monat der Stufe 6.
* § 110 nennt nach der kleinen Dienstalterszulage „nach vier in der jeweils höchsten Gehaltsstufe verbrachten Jahren“ die große; gezählt sind vier Jahre insgesamt in der höchsten Stufe.

## Annahmen

* Zeiten in der höchsten Gehaltsstufe in vollendeten Monaten, Beträge in Cent je Monat, gerundet kaufmännisch.
* Die Chargen- und Vergütungsbeträge stimmen mit den im Vertragsbedienstetengesetz verwendeten Beträgen der Beamten überein und werden von dort übernommen.

## Nicht modelliert

@nicht-modelliert p112/abs3a/satz4: Kürzung und Entfall der Bezüge nach §§ 12c bis 13 sind in den Bezügemodulen gesondert gerechnet

## Mutationsprüfung

`tools/mutiere.py`, 2. Jänner 2027: 302 gültige Mutanten, alle getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 108 bis 112 GehG (Krankenpflegedienst) | `gehg_kp_tabelle_steigt`, `gehg_kp_verguetung_steigt`

namespace AustrianLawLean.GehG.KrankenpflegeGehalt

open Grundlagen Grundlagen.Datum
open GehG.Bezuege (rundeKaufm teilbezug)
open VBG.Krankenpflege (KGruppeVb Pflegefunktion beamtenChargenzulage verguetungBetrag)

/-! ## Anwendungsbereich und Gehalt (§§ 108, 109) -/

/-- § 108: Gilt der Abschnitt? Nur für Beamte der Besoldungsgruppe Krankenpflegedienst.
    @key p108/t1 -/
def anwendbar (beamterDesKrankenpflegedienstes : Bool) : Bool := beamterDesKrankenpflegedienstes

example : anwendbar true = true ∧ anwendbar false = false := by decide

/-- § 109: Gehalt je Verwendungsgruppe und Gehaltsstufe in Cent.
    @key p109/t1 -/
def tabelle : KGruppeVb → List Nat
  | .k1 => [333380, 342000, 352600, 370100, 387440, 404780, 422150, 439480, 456970, 474460, 491940, 509430, 527070, 544570, 562060, 579510, 597160, 614650]
  | .k2 => [300990, 308600, 318180, 333970, 349450, 365050, 380560, 396170, 411680, 427140, 442760, 458250, 473890, 489360, 505140, 520760, 536390, 552020]
  | .k3 => [315770, 323660, 331390, 339280, 347020, 354910, 364220, 374110, 384280, 394170, 404060, 413960, 425850, 438320, 450810, 463140, 475740, 488220, 500700, 513130]
  | .k4 => [275700, 281700, 287720, 293740, 299990, 306600, 314610, 323210, 331700, 340280, 348860, 357330, 367490, 378120, 388570, 399330, 409810, 420410, 430880, 441630]
  | .k5 => [267960, 273590, 279330, 285230, 291010, 296880, 304160, 312460, 320790, 329090, 337280, 345560, 354910, 365050, 375520, 385730, 395910, 406230, 416550, 426720]
  | .k6 => [249460, 252920, 256580, 260230, 263900, 267570, 271890, 276730, 281580, 286560, 291390, 296500, 301860, 307140, 312750, 318180, 323660, 329090, 334680, 339980]

/-- Das Gehalt einer Gehaltsstufe; `none`, wenn die Gruppe diese Stufe nicht hat. -/
def gehalt (g : KGruppeVb) (stufe : Nat) : Option Nat := if stufe = 0 then none else (tabelle g)[stufe - 1]?

/-- Prüfsummen und Stufenzahlen. -/
example : [KGruppeVb.k1, .k2, .k3, .k4, .k5, .k6].map (fun g => ((tabelle g).length, (tabelle g).sum)) =
    [(18, 8409750), (18, 7570360), (20, 8102740), (20, 6997680), (20, 6769960), (20, 5822650)] := by decide

example : gehalt .k1 1 = some 333380 ∧ gehalt .k1 19 = none ∧ gehalt .k3 20 = some 513130 ∧ gehalt .k6 0 = none := by decide

/-- Befund: In jeder Gruppe steigt das Gehalt von Stufe zu Stufe. -/
theorem gehg_kp_tabelle_steigt :
    ∀ g ∈ [KGruppeVb.k1, .k2, .k3, .k4, .k5, .k6], ∀ i ∈ List.range ((tabelle g).length - 1), (tabelle g).getD i 0 < (tabelle g).getD (i + 1) 0 := by decide

/-! ## Dienstalterszulage (§ 110) -/

/-- § 110 Satz 3: Kleine und große Dienstalterszulage je Gruppe in Cent.
    @key p110/t1/satz3 -/
def dazBetraege : KGruppeVb → Nat × Nat
  | .k1 => (19920, 39720)
  | .k2 => (17930, 35700)
  | .k3 => (17480, 22090)
  | .k4 => (14710, 18780)
  | .k5 => (13010, 20800)
  | .k6 => (6920, 11100)

example : [KGruppeVb.k1, .k2, .k3, .k4, .k5, .k6].map dazBetraege =
    [(19920, 39720), (17930, 35700), (17480, 22090), (14710, 18780), (13010, 20800), (6920, 11100)] := by decide

/-- § 110 Satz 1 und 2: Kleine Daz nach zwei Jahren in der höchsten Gehaltsstufe, große nach vier.
    @key p110/t1/satz1 @key p110/t1/satz2 -/
def daz (g : KGruppeVb) (monateHoechsteStufe : Nat) : Nat :=
  if monateHoechsteStufe < 24 then 0 else if monateHoechsteStufe < 48 then (dazBetraege g).1 else (dazBetraege g).2

example : daz .k1 23 = 0 ∧ daz .k1 24 = 19920 ∧ daz .k1 47 = 19920 ∧ daz .k1 48 = 39720 ∧ daz .k6 48 = 11100 := by decide

/-! ## Pflegedienst-Chargenzulage (§ 111) -/

/-- § 111 Abs 1 und 2: Die Zulage für die Dauer der Ausübung der Funktion.
    @key p111/abs1 @key p111/abs2 -/
def chargenzulage (beamterDesKrankenpflegedienstes uebtAus : Bool) (f : Pflegefunktion) : Nat :=
  if anwendbar beamterDesKrankenpflegedienstes && uebtAus then beamtenChargenzulage f else 0

example : chargenzulage true true .station = 31360 ∧ chargenzulage true true .oberschwesterOderLehre = 40430 ∧ chargenzulage true true .oberinOderDirektion = 49270 ∧
    chargenzulage true true .keine = 0 ∧ chargenzulage true false .station = 0 ∧ chargenzulage false true .station = 0 := by decide

/-! ## Vergütung (§ 112) -/

/-- § 112 Abs 1: Die monatliche Vergütung bei Gehaltsanspruch: 231,2 Euro, ab dem 19. Monat der Stufe 4 (K 1, K 2), dem 7. Monat der Stufe 6 (K 3, K 4) oder dem 13. Monat der
    Stufe 6 (K 5, K 6) 263,0 Euro. `some 0`: kein Gehaltsanspruch (§ 112 Abs 3 mit § 15 Abs 1 letzter Satz); `none`: Stufe oder Monat null.
    @key p112/abs1/satz1 @key p112/abs1/satz2 -/
def verguetung (beamterDesKrankenpflegedienstes gehaltsanspruch : Bool) (g : KGruppeVb) (stufe monatInStufe : Nat) : Option Nat :=
  if !anwendbar beamterDesKrankenpflegedienstes || !gehaltsanspruch then some 0 else verguetungBetrag g stufe monatInStufe

example : verguetung true true .k1 4 18 = some 23120 ∧ verguetung true true .k1 4 19 = some 26300 ∧ verguetung true false .k1 4 19 = some 0 ∧
    verguetung false true .k1 4 19 = some 0 ∧ verguetung true true .k5 6 13 = some 26300 ∧ verguetung true true .k1 0 1 = none := by decide

/-- § 112 Abs 3 mit § 15 Abs 5: Die Vergütung ruht bei mehr als einem Monat Abwesenheit wie eine pauschalierte Nebengebühr.
    @key p112/abs3 -/
def ruhenszeitraum (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) :=
  GehG.Nebengebuehren.ruhenszeitraum beginn letzterTag ausgenommeneTage

example : ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧ ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩) := by decide +kernel

/-- § 112 Abs 3a Satz 1 bis 3: Wirksam mit dem auf den maßgebenden Tag (Tag des Ereignisses) folgenden Monatsersten oder diesem, wenn es ein Monatserster ist;
    liegt der Tag nicht nach dem ersten Arbeitstag des Monats, mit dem Monatsersten, das aber nur beim Anfall (`anfall`), nicht bei Änderung oder Einstellung.
    @key p112/abs3a/satz1 @key p112/abs3a/satz2 @key p112/abs3a/satz3 -/
def wirksamAb (massgebend : Datum) (anfall nichtNachErstemArbeitstag : Bool) : Datum :=
  GehG.Bezuege.anspruchsbeginn massgebend (anfall && nichtNachErstemArbeitstag)

example : wirksamAb ⟨2027, 3, 1⟩ true false = ⟨2027, 3, 1⟩ ∧ wirksamAb ⟨2027, 3, 2⟩ true false = ⟨2027, 4, 1⟩ ∧ wirksamAb ⟨2027, 1, 4⟩ true true = ⟨2027, 1, 1⟩ ∧
    wirksamAb ⟨2027, 1, 4⟩ false true = ⟨2027, 2, 1⟩ := by decide +kernel

/-- § 112 Abs 4: Bei herabgesetzter Wochendienstzeit (§§ 50a, 50b, 50e, 50f, 50g BDG) oder Teilzeit nach MSchG oder VKG im Ausmaß der Arbeitszeit, für den Zeitraum der Maßnahme.
    @key p112/abs4/satz1 @key p112/abs4/z1 @key p112/abs4/z2 @key p112/abs4/z3 @key p112/abs4/s1/satz1 @key p112/abs4/s1/satz2 -/
def verguetungBeiTeilzeit (herabsetzungBdg teilzeitMschg teilzeitVkg : Bool) (voll teil gesamt : Nat) : Nat :=
  if herabsetzungBdg || teilzeitMschg || teilzeitVkg then teilbezug voll teil gesamt else voll

example : verguetungBeiTeilzeit true false false 23120 20 40 = 11560 ∧ verguetungBeiTeilzeit false true false 23120 30 40 = 17340 ∧
    verguetungBeiTeilzeit false false true 23120 30 40 = 17340 ∧ verguetungBeiTeilzeit false false false 23120 20 40 = 23120 := by decide

/-- Befund: Die Vergütung sinkt nie mit dem Monat in der Gehaltsstufe. -/
theorem gehg_kp_verguetung_steigt (g : KGruppeVb) (s m a b : Nat) (ha : verguetungBetrag g s m = some a) (hb : verguetungBetrag g s (m + 1) = some b) : a ≤ b := by
  unfold verguetungBetrag at ha hb
  split at ha
  · contradiction
  · split at hb
    · contradiction
    · cases g <;> simp at ha hb <;> split at ha <;> split at hb <;> simp_all <;> omega

end AustrianLawLean.GehG.KrankenpflegeGehalt
