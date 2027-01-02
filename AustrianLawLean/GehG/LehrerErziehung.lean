import AustrianLawLean.GehG.LehrerDienstzulagen

/-!
# GehG 1956 §§ 60a, 64 bis 64b: Erzieherzulage, Überstellung und Einstufung

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 60a (`NOR40274385`),
§ 64 (`NOR40212339`), § 64a (`NOR40060372`), § 64b (`NOR40139636`).

Zitate:
* **§ 60a Abs 10 GehG:** „Lehrern, die mit weniger als dem Ausmaß von drei Achtel ihrer Lehrverpflichtung als Erzieher verwendet werden, gebührt keine
  Erzieherzulage.“
* **§ 60a Abs 9 GehG:** „Nachtdienste, die zur Gänze oder zum Teil auf Sonn- oder Feiertage fallen, werden durch die Erzieherzulage in den Abs. 3, 4, 6
  und 7 nicht abgegolten.“
* **§ 64b GehG:** „Nicht anzuwenden sind auf diese Lehrpersonen § 61 und § 50 LDG 1984 sowie § 69 LLDG 1985.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Lehrerinnen, Lehrer und Erzieher als Bundesbeamtinnen und Bundesbeamte; § 64 für Beamte der Besoldungsgruppen Schul- und
Fachinspektoren und Schulqualitätsmanagement, die zum Lehrer ernannt oder überstellt werden. Nicht Vertragslehrpersonen. § 64b erfasst auch
dienstzugeteilte Landeslehrpersonen. Beträge in Cent je Monat.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, VwGH, nur Rechtssätze): „GehG 1956 §60a“ (15), „GehG 1956 §64a“ (5). Die Rechtssätze zu § 60a
betreffen vor allem das Steuerrecht (§ 68 EStG) und Rückforderung; nicht angewandt. Justiz und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen:**
* § 60a Abs 1: Z 1 nennt Erzieher ‚im vollen Ausmaß der Lehrverpflichtung‘, Z 2 ‚neben ihrer unterrichtlichen Verwendung‘ mindestens drei
  Viertel; Abs 5 verlangt ebenfalls Unterricht, Abs 10 verneint nur unter drei Achtel. Wer ohne Unterricht weniger als voll, aber mindestens drei
  Achtel als Erzieher verwendet wird, ist nicht erfasst: offen.

## Befunde

* Unter drei Achtel der Lehrverpflichtung als Erzieher gibt es keine Erzieherzulage (`gehg_erzieherzulage_unter_drei_achtel`).

## Annahmen

* Das Verhältnis der Verwendung als Erzieher zur Lehrverpflichtung ist in Achteln (`erzieherAchtel` von `vollAchtel` 8) als ganzzahlige Bruchzahl
  eingegeben; ‚drei Viertel‘ sind 6, ‚drei Achtel‘ 3 von 8.
* Für die Zulagenstufe (Abs 11) zählen die angerechneten Monate: volle Zeiten ganz, halbe zur Hälfte (abgerundet), je 48 Monate eine Stufe. Die
  Wirksamkeitstermine des § 8 sind nicht gerechnet.

## Nicht modelliert

* § 60a Abs 11 Satz 1: § 10 (Hemmung) sinngemäß, siehe `GehG.Einstufung`.

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 145 Mutanten, 131 gültig, 130 getötet, 1 überlebt. Die Überlebenden sind durch zusätzliche Beispiele
getötet (Nachprüfung der betroffenen Definitionen ohne Überlebende).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60a, 64, 64a, 64b GehG 1956 | `gehg_erzieherzulage_unter_drei_achtel`, `gehg_erzieherzulage_zulagenstufe`

namespace AustrianLawLean.GehG.LehrerErziehung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)

/-! ## § 60a Erzieherzulage -/

/-- § 60a Abs 2: Erzieherzulage in Cent je Verwendungsgruppe, Zulagenstufe 1 bis 5. -/
def tabelle : LGruppe → List Nat
  | .l1 => [66310, 72820, 83940, 94910, 105880]
  | .l2a1 | .l2a2 => [59230, 64000, 72520, 82760, 93190]
  | .l2b1 => [48120, 55050, 62530, 64720, 68640]
  | .l3 => [42330, 44340, 48410, 52720, 57190]
  | .lph => []

/-- § 60a Abs 2: Betrag für Gruppe und Zulagenstufe; `none`: die Tabelle nennt keinen (auch L PH).
    @key p60a/abs2 -/
def ansatz (g : LGruppe) (stufe : Nat) : Option Nat := if stufe = 0 then none else (tabelle g)[stufe - 1]?

example : ansatz .l1 1 = some 66310 ∧ ansatz .l2a1 5 = some 93190 ∧ ansatz .l2a2 2 = some 64000 ∧ ansatz .l2b1 3 = some 62530 ∧
    ansatz .l3 4 = some 52720 ∧ ansatz .l1 5 = some 105880 ∧ ansatz .l1 6 = none ∧ ansatz .l1 0 = none ∧ ansatz .lph 1 = none := by decide

example : (tabelle .l1).sum = 423860 ∧ (tabelle .l2a1).sum = 371700 ∧ (tabelle .l2b1).sum = 299060 ∧ (tabelle .l3).sum = 244990 := by decide

/-- Ausmaß der Erzieherzulage. -/
inductive Ausmass where
  | voll | halb | keine | offen
  deriving DecidableEq, Repr

/-- § 60a Abs 1, 5 und 10: Ausmaß nach der Verwendung als Erzieher an Internatsschulen oder Schülerheimen des Bundes oder gleichartigen Anstalten
    (`erzieherAchtel` Achtel der Lehrverpflichtung; 8 ist voll), `nebenUnterricht`, sofern nicht § 10 Abs 9 BLVG gilt.
    @key p60a/abs1 @key p60a/abs5 @key p60a/abs10 -/
def ausmass (anBundesanstalt nebenUnterricht blvg10Abs9 : Bool) (erzieherAchtel : Nat) : Ausmass :=
  if !anBundesanstalt || blvg10Abs9 || erzieherAchtel < 3 then .keine
  else if 8 ≤ erzieherAchtel then .voll
  else if !nebenUnterricht then .offen
  else if 6 ≤ erzieherAchtel then .voll
  else .halb

theorem gehg_erzieherzulage_unter_drei_achtel (u b : Bool) : ausmass true u b 2 = .keine ∧ ausmass true true false 3 = .halb := by
  cases u <;> cases b <;> decide

example : ausmass true true false 6 = .voll ∧ ausmass true true false 5 = .halb ∧ ausmass true false false 8 = .voll ∧
    ausmass true false false 6 = .offen ∧ ausmass true false false 7 = .offen ∧ ausmass false true false 8 = .keine ∧ ausmass true true true 8 = .keine := by decide

/-- § 60a Abs 11: Angerechnete Monate für die Vorrückung: Zeiten mit Anspruch auf die volle Zulage ganz, mit halber zur Hälfte. -/
def anrechnungsMonate (volleMonate halbeMonate : Nat) : Nat := volleMonate + halbeMonate / 2

/-- § 60a Abs 11: Zulagenstufe (Vorrückungsfrist vier Jahre, höchstens Stufe 5).
    @key p60a/abs11 -/
def zulagenstufe (volleMonate halbeMonate : Nat) : Nat := min 5 (1 + anrechnungsMonate volleMonate halbeMonate / 48)

theorem gehg_erzieherzulage_zulagenstufe :
    zulagenstufe 47 0 = 1 ∧ zulagenstufe 48 0 = 2 ∧ zulagenstufe 0 95 = 1 ∧ zulagenstufe 0 96 = 2 ∧ zulagenstufe 24 48 = 2 ∧
    zulagenstufe 192 0 = 5 ∧ zulagenstufe 400 0 = 5 := by decide

/-- § 60a Abs 2 und 5: Die Erzieherzulage in Cent, bei halbem Ausmaß die Hälfte des Ansatzes; `none`: keine oder offen. -/
def erzieherzulage (g : LGruppe) (a : Ausmass) (stufe : Nat) : Option Nat :=
  match a with
  | .voll => ansatz g stufe
  | .halb => (ansatz g stufe).map (· / 2)
  | _ => none

example : erzieherzulage .l1 .voll 1 = some 66310 ∧ erzieherzulage .l1 .halb 1 = some 33155 ∧ erzieherzulage .l1 .keine 1 = none ∧
    erzieherzulage .l1 .offen 1 = none := by decide

/-- § 60a Abs 3, 4, 6 und 7: Nachtdienste je Woche in Hundertstel, die die Zulage abgilt: voll 1,5 (an Blinden-, Gehörlosen- und HTL/HAK Wien III 1),
    halb 0,75 (dort 0,5).
    @key p60a/abs3 @key p60a/abs4 @key p60a/abs6 @key p60a/abs7 -/
def nachtdiensteHundertstel (a : Ausmass) (sonderanstalt : Bool) : Option Nat :=
  match a with
  | .voll => some (if sonderanstalt then 100 else 150)
  | .halb => some (if sonderanstalt then 50 else 75)
  | _ => none

example : nachtdiensteHundertstel .voll false = some 150 ∧ nachtdiensteHundertstel .voll true = some 100 ∧ nachtdiensteHundertstel .halb false = some 75 ∧
    nachtdiensteHundertstel .halb true = some 50 ∧ nachtdiensteHundertstel .keine false = none := by decide

/-- § 60a Abs 3, 4, 6, 7 jeweils Z 2: Abgegolten sind auch alle sonstigen Dienstleistungen als Erzieher, die nach § 10 BLVG nicht auf die
    Lehrverpflichtung anzurechnen sind; zu anrechenbaren sagt der Satz nichts.
    @key p60a/abs3/z2 @key p60a/abs4/z2 @key p60a/abs6/z2 @key p60a/abs7/z2 -/
def sonstigeAbgegolten (a : Ausmass) (anzurechnen : Bool) : Wertung :=
  match a with
  | .voll | .halb => if anzurechnen then .offen else .ja
  | _ => .offen

example : sonstigeAbgegolten .voll false = .ja ∧ sonstigeAbgegolten .halb false = .ja ∧ sonstigeAbgegolten .voll true = .offen ∧
    sonstigeAbgegolten .keine false = .offen := by decide

/-- § 60a Abs 8 und 9: Ein Nachtdienst gilt als abgegolten, wenn er nicht auf Sonn- oder Feiertage fällt; über einen mehrwöchigen Durchschnitt
    genügt der Mittelwert (`geleistet` Hundertstel je Woche in `wochen`, `geschuldet` je Woche).
    @key p60a/abs8 @key p60a/abs9 -/
def erfordernisErfuellt (geleistetHundertstel wochen geschuldetHundertstel : Nat) : Option Bool :=
  if wochen = 0 then none else some (decide (geschuldetHundertstel * wochen ≤ geleistetHundertstel))

/-- Wird ein Nachtdienst durch die Zulage abgegolten? Nicht, wenn er auch nur teilweise auf einen Sonn- oder Feiertag fällt. -/
def nachtdienstAbgegolten (sonnOderFeiertagAnteil : Bool) : Bool := !sonnOderFeiertagAnteil

example : erfordernisErfuellt 300 2 150 = some true ∧ erfordernisErfuellt 299 2 150 = some false ∧ erfordernisErfuellt 100 0 100 = none ∧
    nachtdienstAbgegolten false = true ∧ nachtdienstAbgegolten true = false := by decide

/-- § 60a Abs 12: Beitragsgrundlage des Pensionsbeitrags aus der Erzieherzulage und dem entsprechenden Teil der Sonderzahlung; die Höhe des Satzes
    steht in `GehG.Pensionsbeitrag`.
    @key p60a/abs12 -/
def beitragsgrundlage (zulage sonderzahlungsteil : Nat) : Nat := zulage + sonderzahlungsteil

example : beitragsgrundlage 66310 11052 = 77362 := by decide

/-! ## §§ 64, 64a, 64b Überstellung und Einstufung -/

/-- § 64 Abs 1: Beamte der Besoldungsgruppen Schul- und Fachinspektoren oder Schulqualitätsmanagement, die zum Lehrer ernannt werden, sind so zu
    behandeln, als wären sie schon bei der damaligen Ernennung Lehrer dieser Verwendungsgruppe geworden.
    @key p64/abs1 -/
def behandlungWieLehrerernennung (ausSfiOderSqm zumLehrerErnannt : Bool) : Wertung :=
  if ausSfiOderSqm && zumLehrerErnannt then .ja else .offen

example : behandlungWieLehrerernennung true true = .ja ∧ behandlungWieLehrerernennung false true = .offen ∧
    behandlungWieLehrerernennung true false = .offen := by decide

/-- § 64 Abs 2: Bei Rückkehr in die frühere Verwendungsgruppe gebühren jedenfalls Gehaltsstufe (und Dienstalterszulage), die ohne den Wechsel
    erreicht worden wären (`ohneWechsel`); als Stufe mindestens das Maximum. `none`: nicht diese Rückkehr.
    @key p64/abs2 -/
def stufeNachRueckkehr (ausSfiOderSqm zurueckInFrueheGruppe : Bool) (errechnet ohneWechsel : Nat) : Option Nat :=
  if ausSfiOderSqm && zurueckInFrueheGruppe then some (max errechnet ohneWechsel) else none

example : stufeNachRueckkehr true true 9 11 = some 11 ∧ stufeNachRueckkehr true true 12 11 = some 12 ∧ stufeNachRueckkehr false true 9 11 = none ∧
    stufeNachRueckkehr true false 9 11 = none := by decide

/-- § 64a Abs 1 bis 3: Lehrpersonen an Volksschulen (auch Religion) und an land- und forstwirtschaftlichen Schulen, die L 2a 2 nur über die
    erleichterten Erfordernisse erreichen: Gehaltsstufe und Vorrückungstermin, als ob die in L 2a 1 maßgebende Zeit (`monateL2a1`), soweit sie zwei
    Jahre übersteigt, in L 2a 2 verbracht worden wäre. `none`: nicht dieser Fall.
    @key p64a/abs1 @key p64a/abs2 @key p64a/abs3 -/
def zeitInL2a2 (nurErleichterteErfordernisse : Bool) (monateL2a1 : Nat) : Option Nat :=
  if nurErleichterteErfordernisse then some (monateL2a1 - 24) else none

example : zeitInL2a2 true 60 = some 36 ∧ zeitInL2a2 true 24 = some 0 ∧ zeitInL2a2 true 20 = some 0 ∧ zeitInL2a2 true 25 = some 1 ∧
    zeitInL2a2 false 60 = none := by decide

/-- § 64b: Auf dienstzugeteilte Lehrpersonen (§ 223 BDG; LDG, LLDG an Pädagogischen Hochschulen außerhalb der Praxisschule) sind §§ 54c bis 54e
    anzuwenden, § 61 (und § 50 LDG, § 69 LLDG) nicht.
    @key p64b/t1 -/
def paragraph61Anwendbar (dienstzugeteiltPH : Bool) : Bool := !dienstzugeteiltPH

def paragraph54cBis54eAnwendbar (dienstzugeteiltPH : Bool) : Wertung := if dienstzugeteiltPH then .ja else .offen

example : paragraph61Anwendbar true = false ∧ paragraph61Anwendbar false = true ∧ paragraph54cBis54eAnwendbar true = .ja ∧
    paragraph54cBis54eAnwendbar false = .offen := by decide

end AustrianLawLean.GehG.LehrerErziehung
