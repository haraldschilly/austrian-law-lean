import AustrianLawLean.GehG.LehrpersonenGehalt
import AustrianLawLean.GehG.LehrerDienstzulagen

/-!
# GehG 1956 §§ 115 bis 116f: Übergangsrecht für Lehrpersonen

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 115 (`NOR40274420`), § 116 (`NOR12109247`), § 116a (`NOR40013930`), § 116c (`NOR40072682`), § 116d (`NOR40274421`), § 116e (`NOR40197600`), § 116f (`NOR40220245`).

Personenkreis: Lehrpersonen, die Beamtinnen oder Beamte des Bundes sind, je Paragraf nur die genannten Gruppen und Verwendungen. Nicht Vertrags- oder Landeslehrpersonen (§ 116a Abs 3 nimmt die Landes- und Landesvertragslehrpersonen ausdrücklich aus).

Zitate:
* **§ 115 Abs 1 GehG** (`p115/abs1`): „Die Dienstzulage gemäß § 58 Abs. 6 erhöht sich für Fremdsprachlehrer der Verwendungsgruppe L 3 mit der Lehrbefähigung für den Fremdsprachenunterricht an Volksschulen, Neuen Mittelschulen und Hauptschulen um 70,6 €.“
* **§ 115 Abs 2 GehG** (`p115/abs2`): „Übungskindergärtnerinnen der Verwendungsgruppe L 3 gebührt eine für die Bemessung des Ruhegenusses anrechenbare Dienstzulage im Ausmaß der Dienstzulage gemäß § 58 Abs. 6.“
* **§ 116 Abs 2 GehG** (`p116/abs2`): „Im Fall des Abs. 1 Z 1 gebührt die Ergänzungszulage im Ausmaß des Unterschiedsbetrages zwischen dem Gehalt (einschließlich einer allfälligen Dienstalterszulage), das dem Lehrer in der Verwendungsgruppe L 2a 2 gebührt, und dem Gehalt (einschließlich einer allfälligen Dienstalterszulage), das ihm im Fall einer Überstellung in die Verwendungsgruppe L 2a 2 ohne Anwendung des § 64a gebührt hätte.“
* **§ 116d Abs 3 GehG** (`p116d/abs3/satz3`): „Der diesbezügliche Antrag ist bei sonstiger Unwirksamkeit vor dem Wirksamwerden der Maßnahme zu stellen.“
* **§ 116f GehG** (`p116f/t1`): „Die in dienst- und besoldungsrechtlichen Bundesgesetzen für Neue Mittelschulen vorgesehenen Bestimmungen gelten für Lehrpersonen an Mittelschulen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen: § 58 Abs 5 und 6 (Höhe, `GehG.LehrpersonenGehalt.betragAbs6`), § 60 Abs 1, 1a und 2 (`GehG.LehrerDienstzulagen.zulage60`), § 64a (Einstufung mit gekürzter Vorrückungszeit), § 61a.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

* **§ 115 Abs 1, „an Volksschulen, Neuen Mittelschulen und Hauptschulen“.** Ob die Lehrbefähigung alle drei Schularten umfassen muss oder eine genügt, sagt der Text nicht; bei einem Teil davon ist die Erhöhung offen.
* **§ 116c, „L PH“.** § 116c wendet die Gehaltsansätze der Verwendungsgruppe L PH an; die Verwendungsgruppe L PA steht in keiner Gehaltstabelle des Gesetzes.

## Annahmen

* Die Stufe der Dienstzulage nach § 58 Abs 6 ist die Zulagenstufe (`GehG.LehrpersonenGehalt.zulagenstufe`).
* „Neue Mittelschulen“ und Mittelschulen zählen nach § 116f als eine Schulart.
* § 116a Abs 4 (§§ 61c und 61e) wird unabhängig von Abs 3 gelesen: Abs 3 nennt nur die Abs 1 und 2 und die §§ 61a und 61b.

## Nicht modelliert

@nicht-modelliert p116/abs4: die Ergänzungszulage folgt dem rechtlichen Schicksal der entsprechenden Dienstzulage; Folge: Ruhen, Teilzeit und Ruhegenussfähigkeit sind nicht gerechnet
@nicht-modelliert p116a/abs2/satz1: Außerkrafttreten bestimmter Verordnungsbestimmungen mit 31. August 2001; Folge: die Verordnungen sind nicht erfasst
@nicht-modelliert p116a/abs2/z1: Nennung der Verordnung über die Einrechnung von Nebenleistungen in die Lehrverpflichtung der Bundeslehrer; Folge: siehe Satz 1
@nicht-modelliert p116a/abs2/z2: Nennung der Verordnung für Lehrpersonen an Pädagogischen Akademien; Folge: siehe Satz 1
@nicht-modelliert p116a/abs2/z3: Nennung der Verordnung für Lehrpersonen an land- und forstwirtschaftlichen Akademien; Folge: siehe Satz 1
@nicht-modelliert p116a/abs2/s1/satz1: Auftrag, Verordnungen nach § 61b Abs 3 zu erlassen; Folge: kein Anspruch folgt allein daraus
@nicht-modelliert p116a/abs2/s1/satz2: Vorgabe an den Verordnungsgeber (bisheriges Stundenausmaß); Folge: keine Höhe ableitbar

## Mutationsprüfung

Lauf mit `tools/mutiere.py`. Zwei Mutanten bleiben, beide gleichwertig zum Original: in `dienstzulage115Abs2` das Argument
„polytechnisch“ (für das Fach Musik und Gesang sieht § 58 Abs 6 keinen Zuschlag vor) und in `ergaenzung116` das Argument „nurAbs4“ bei
`zulage60` (es wirkt nur bei L 2b 1, hier steht L 2a 1). `gehaltLPA` hat keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 115 bis 116f GehG 1956 (Übergangsrecht der Lehrpersonen) | `gehg_ergaenzung116_nie_ohne_64a`, `gehg_antrag116d_vorher`

namespace AustrianLawLean.GehG.UebergangLehrpersonen

open Grundlagen Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)
open AustrianLawLean.GehG.LehrpersonenGehalt (Lehrfach betragAbs6)
open AustrianLawLean.GehG.LehrerDienstzulagen (unterschied zulage60)

/-! ## Dienstzulagen der L 3 (§ 115) -/

/-- § 115 Abs 1: Um wie viele Cent sich die Dienstzulage nach § 58 Abs 6 erhöht. Die Lehrbefähigung für den Fremdsprachenunterricht an
    Volksschulen (`vs`), Neuen Mittelschulen oder Mittelschulen (`nms`, `ms`; § 116f) und Hauptschulen (`hs`). Mit allen drei Schularten 70,60 €,
    ohne jede 0, bei einem Teil `none` (siehe „Spannungen“).
    @key p115/abs1 @key p116f/t1 -/
def erhoehung115 (g : LGruppe) (fremdsprachlehrer vs nms ms hs : Bool) : Option Nat :=
  if g ≠ .l3 || !fremdsprachlehrer then some 0
  else if vs && (nms || ms) && hs then some 7060
  else if !vs && !(nms || ms) && !hs then some 0
  else none

example : erhoehung115 .l3 true true true false true = some 7060 ∧ erhoehung115 .l3 true true false true true = some 7060 ∧
    erhoehung115 .l3 true false false false false = some 0 ∧ erhoehung115 .l3 true true false false true = none ∧
    erhoehung115 .l3 true false true false true = none ∧ erhoehung115 .l3 true true true false false = none ∧
    erhoehung115 .l3 false true true true true = some 0 ∧ erhoehung115 .l2b1 true true true true true = some 0 := by decide

example : erhoehung115 .l3 true false true false false = none := by decide

/-- § 115 Abs 1: Dienstzulage der Fremdsprachlehrperson in L 3 samt Erhöhung in Cent; `none`: keine Dienstzulage nach § 58 Abs 5 und 6 oder
    die Erhöhung ist offen. `stufe`: Zulagenstufe 1 bis 3, `polytechnisch`: an einer Polytechnischen Schule (63,70 € mehr). -/
def dienstzulage115 (g : LGruppe) (verwendung polytechnisch : Bool) (stufe : Nat) (vs nms ms hs : Bool) : Option Nat :=
  (betragAbs6 g .fremdsprachen verwendung polytechnisch stufe).bind (fun b => (erhoehung115 g true vs nms ms hs).map (b + ·))

example : dienstzulage115 .l3 true false 1 true true false true = some 19610 ∧ dienstzulage115 .l3 true true 2 true false true true = some 31200 ∧
    dienstzulage115 .l3 false false 1 true true true true = none ∧ dienstzulage115 .l3 true false 1 true false false true = none ∧
    dienstzulage115 .l2b1 true false 1 true true true true = none := by decide

/-- § 115 Abs 2: Ruhegenussfähige Dienstzulage der Übungskindergärtnerin der L 3 in der Höhe der Zulage nach § 58 Abs 6 (ohne die Zuschläge für
    Polytechnische Schulen), in Cent; `none`: kein Anspruch nach diesem Absatz.
    @key p115/abs2 -/
def dienstzulage115Abs2 (g : LGruppe) (uebungskindergaertnerin : Bool) (stufe : Nat) : Option Nat :=
  if g = .l3 && uebungskindergaertnerin then betragAbs6 .l3 .musikGesang true false stufe else none

example : dienstzulage115Abs2 .l3 true 1 = some 12550 ∧ dienstzulage115Abs2 .l3 true 3 = some 25130 ∧ dienstzulage115Abs2 .l3 false 1 = none ∧
    dienstzulage115Abs2 .l2b1 true 1 = none ∧ dienstzulage115Abs2 .l3 true 4 = none := by decide

/-! ## Ergänzungszulage für Volksschullehrpersonen (§ 116) -/

/-- § 116 Abs 1 Z 1 oder Z 2: Welche Zulage bei Einstufung in L 2a 1 zugestanden hätte. -/
inductive Anspruch116 where
  /-- Z 1: Dienstzulage nach § 59 Abs 5 Z 1. -/
  | z1
  /-- Z 2: Dienstzulage nach § 60 Abs 1 Z 1. -/
  | z2
  | keiner
  deriving DecidableEq, Repr

/-- § 116 Abs 1: Voraussetzungen: Lehrperson der L 2a 2, auf die § 64a anzuwenden ist, außerhalb einer Volksschule auf einem für L 2a 2
    vorgesehenen Arbeitsplatz verwendet; `a`: die Zulage, die sie in L 2a 1 hätte.
    @key p116/abs1/satz1 @key p116/abs1/z1 @key p116/abs1/z2 @key p116/abs1/s1 -/
def grund116 (g : LGruppe) (paragraph64a ausserhalbVolksschule arbeitsplatzL2a2 : Bool) (a : Anspruch116) : Bool :=
  g = .l2a2 && paragraph64a && ausserhalbVolksschule && arbeitsplatzL2a2 && a != .keiner

example : grund116 .l2a2 true true true .z1 = true ∧ grund116 .l2a2 true true true .z2 = true ∧ grund116 .l2a1 true true true .z1 = false ∧
    grund116 .l2a2 false true true .z1 = false ∧ grund116 .l2a2 true false true .z1 = false ∧ grund116 .l2a2 true true false .z1 = false ∧
    grund116 .l2a2 true true true .keiner = false := by decide

/-- § 116 Abs 2 und 3: Die Ergänzungszulage in Cent. `eigen`: Gehalt in L 2a 2 (samt Dienstalterszulage nur bei Z 1); `ohne64a`: Gehalt (samt Dienstalterszulage)
    bei Überstellung ohne § 64a (nur Z 1); `gehaltL2a1`: Gehalt beim Verbleiben in L 2a 1, `bdaMonate` und `gehaltL2a2GleicheStufe`: für die Zulage
    nach § 60 Abs 1 Z 1 samt ihrer Obergrenze (nur Z 2). `none`: kein Anspruchsgrund oder der Vergleichsbetrag ist nicht höher.
    @key p116/abs2 @key p116/abs3/satz1 @key p116/abs3/z1 @key p116/abs3/z2 -/
def ergaenzung116 (g : LGruppe) (paragraph64a ausserhalbVolksschule arbeitsplatzL2a2 : Bool) (a : Anspruch116)
    (eigen ohne64a gehaltL2a1 gehaltL2a2GleicheStufe bdaMonate : Nat) : Option Nat :=
  if !grund116 g paragraph64a ausserhalbVolksschule arbeitsplatzL2a2 a then none
  else match a with
    | .z1 => unterschied eigen ohne64a
    | .z2 => unterschied eigen (gehaltL2a1 + (zulage60 .l2a1 .z1 false true false bdaMonate gehaltL2a1 gehaltL2a2GleicheStufe).getD 0)
    | .keiner => none

example : ergaenzung116 .l2a2 true true true .z1 300000 320000 0 0 0 = some 20000 ∧
    ergaenzung116 .l2a2 true true true .z1 320000 320000 0 0 0 = none ∧
    ergaenzung116 .l2a2 true true true .z2 300000 999999 298000 320000 0 = some 9420 ∧
    ergaenzung116 .l2a2 true true true .z2 300000 999999 298000 299000 0 = none ∧
    ergaenzung116 .l2a2 true true true .z2 300000 999999 298000 300000 210 = none ∧
    ergaenzung116 .l2a2 false true true .z1 300000 320000 0 0 0 = none ∧
    ergaenzung116 .l2a2 true true true .keiner 300000 320000 0 0 0 = none := by decide

example : ergaenzung116 .l2a2 true true true .z2 300000 0 310000 305000 0 = some 10000 := by decide

/-- Befund: Ohne den § 64a-Sachverhalt gibt es nach § 116 keine Ergänzungszulage, auch wenn das Vergleichsgehalt höher ist. -/
theorem gehg_ergaenzung116_nie_ohne_64a (g : LGruppe) (av ap : Bool) (a : Anspruch116) (e o l s m : Nat) :
    ergaenzung116 g false av ap a e o l s m = none := by
  simp [ergaenzung116, grund116]

/-! ## Klassenvorstand und Nebenleistungen (§ 116a) -/

/-- Lehrpersonengruppen des § 116a Abs 3. -/
inductive Lehrperson116a where
  | bund
  /-- Z 1 und 2: Landeslehrpersonen, auch land- und forstwirtschaftliche. -/
  | landeslehrer
  /-- Z 3 und 4: Landesvertragslehrpersonen, auch land- und forstwirtschaftliche. -/
  | landesvertragslehrer
  deriving DecidableEq, Repr

/-- § 116a Abs 1 Satz 1 und Abs 4 Satz 1: Gilt die Klassenvorstandstätigkeit durch die Vergütung als abgegolten? `nach61c`: Vergütung nach § 61c
    oder § 61e (Abs 4), sonst nach § 61a (Abs 1; für Landeslehrpersonen nach Abs 3 nicht anzuwenden, dann `offen`).
    @key p116a/abs1/satz1 @key p116a/abs4/satz1 @key p116a/abs3/satz1 @key p116a/abs3/z1 @key p116a/abs3/z2 @key p116a/abs3/z3
    @key p116a/abs3/z4 @key p116a/abs3/s1 -/
def klassenvorstandAbgegolten (p : Lehrperson116a) (nach61c verguetungBezogen : Bool) : Wertung :=
  if !verguetungBezogen then .offen
  else if nach61c then .ja
  else if p = .bund then .ja else .offen

example : klassenvorstandAbgegolten .bund false true = .ja ∧ klassenvorstandAbgegolten .landeslehrer false true = .offen ∧
    klassenvorstandAbgegolten .landesvertragslehrer false true = .offen ∧ klassenvorstandAbgegolten .landeslehrer true true = .ja ∧
    klassenvorstandAbgegolten .bund false false = .offen ∧ klassenvorstandAbgegolten .bund true false = .offen := by decide

/-- § 116a Abs 1 Satz 2 und Abs 4 Satz 2: Die bisherige Belohnung für den Klassenvorstand entfiel mit Ende des Schuljahres 2000/01. Ab dem 1. September
    2001 gebührt sie nicht mehr; davor `offen` (Rechtsgrundlage nicht gelesen).
    @key p116a/abs1/satz2 @key p116a/abs4/satz2 -/
def belohnungGebuehrt116a (p : Lehrperson116a) (nach61c : Bool) (tag : Datum) : Wertung :=
  if (p = .bund || nach61c) && le ⟨2001, 9, 1⟩ tag then .nein else .offen

example : belohnungGebuehrt116a .bund false ⟨2001, 9, 1⟩ = .nein ∧ belohnungGebuehrt116a .bund false ⟨2001, 8, 31⟩ = .offen ∧
    belohnungGebuehrt116a .landeslehrer false ⟨2027, 1, 1⟩ = .offen ∧ belohnungGebuehrt116a .landeslehrer true ⟨2027, 1, 1⟩ = .nein := by decide

/-! ## Akademien für Sozialarbeit (§ 116c) -/

/-- § 116c: Auf Lehrpersonen der Verwendungsgruppe L PA sind die Gehaltsansätze der L PH anzuwenden (`GehG.LehrpersonenGehalt.gehalt`).
    @key p116c/t1 -/
def gehaltLPA (stufe : Nat) : Option Nat := LehrpersonenGehalt.gehalt .lph stufe

example : gehaltLPA 2 = some 361350 ∧ gehaltLPA 17 = some 820370 ∧ gehaltLPA 0 = none ∧ gehaltLPA 18 = none := by decide

/-! ## Budgetbegleitgesetz 2009 (§ 116d) -/

/-- § 116d Abs 1 und 2: Die Belohnung für die Schulpartnerschaft (§ 19) und die Bildungszulage (§ 20 Abs 1) sind mit Ablauf des 31. August 2009
    entfallen. `true`: am `tag` schon entfallen.
    @key p116d/abs1 @key p116d/abs2 -/
def zahlungEntfallen116d (tag : Datum) : Bool := le ⟨2009, 9, 1⟩ tag

example : zahlungEntfallen116d ⟨2009, 9, 1⟩ = true ∧ zahlungEntfallen116d ⟨2009, 8, 31⟩ = false := by decide

/-- § 116d Abs 3 und 4: Umfasst die Bemessungsgrundlage für den Pensionsbeitrag auf Antrag auch die durch die Herabsetzung entfallenen Bezüge?
    `ganzesSchuljahr`: Maßnahme für ein ganzes Schuljahr; `ausnahme213b`: Fall des § 213b dritter oder vierter Satz BDG (oder § 58d Abs 7 LDG,
    § 65d Abs 7 LLDG); `antrag`: Tag des Antrags (`none`: keiner); `wirksam`: Wirksamwerden der Maßnahme; `teilpension`: Herabsetzung zur Erlangung
    einer Teilpension (Abs 4).
    @key p116d/abs3/satz1 @key p116d/abs3/satz2 @key p116d/abs3/satz3 @key p116d/abs4 -/
def beitragAufEntfallenes (herabsetzung ganzesSchuljahr ausnahme213b teilpension : Bool) (antrag : Option Datum) (wirksam : Datum) : Bool :=
  herabsetzung && !teilpension && (ganzesSchuljahr || ausnahme213b) && match antrag with
    | none => false
    | some a => lt a wirksam

example : beitragAufEntfallenes true true false false (some ⟨2027, 8, 31⟩) ⟨2027, 9, 1⟩ = true ∧
    beitragAufEntfallenes true false true false (some ⟨2027, 8, 31⟩) ⟨2027, 9, 1⟩ = true ∧
    beitragAufEntfallenes true false false false (some ⟨2027, 8, 31⟩) ⟨2027, 9, 1⟩ = false ∧
    beitragAufEntfallenes true true false false (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩ = false ∧
    beitragAufEntfallenes true true false false none ⟨2027, 9, 1⟩ = false ∧
    beitragAufEntfallenes true true false true (some ⟨2027, 8, 31⟩) ⟨2027, 9, 1⟩ = false ∧
    beitragAufEntfallenes false true false false (some ⟨2027, 8, 31⟩) ⟨2027, 9, 1⟩ = false := by decide

/-- Befund: Ein Antrag am Tag des Wirksamwerdens oder danach ist unwirksam. -/
theorem gehg_antrag116d_vorher (h g a t : Bool) (x w : Datum) (hx : lt x w = false) : beitragAufEntfallenes h g a t (some x) w = false := by
  simp [beitragAufEntfallenes, hx]

/-! ## Übergangsbestimmung zur Novelle BGBl. I Nr. 138/2017 (§ 116e) -/

/-- § 116e: Rechtzeitigkeit des Antrags auf Verbrauch gutgeschriebener Wochen-Werteinheiten für das Schuljahr 2017/2018 (Beginnjahr `schuljahr`):
    bis 31. August 2017. Andere Schuljahre: `offen` (§ 116e regelt sie nicht).
    @key p116e/t1 -/
def antragRechtzeitig116e (schuljahr : Nat) (antrag : Datum) : Wertung :=
  if schuljahr ≠ 2017 then .offen else if le antrag ⟨2017, 8, 31⟩ then .ja else .nein

example : antragRechtzeitig116e 2017 ⟨2017, 8, 31⟩ = .ja ∧ antragRechtzeitig116e 2017 ⟨2017, 9, 1⟩ = .nein ∧
    antragRechtzeitig116e 2018 ⟨2017, 8, 31⟩ = .offen := by decide

end AustrianLawLean.GehG.UebergangLehrpersonen
