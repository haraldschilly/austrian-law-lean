import AustrianLawLean.KtnDRG.Beendigung

/-!
# Kärntner Dienstrechtsgesetz 1994: Abfertigung der Beamten (§§ 171 und 172)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 20000360, Fassung: RIS, geltende Fassung am 2. Jänner 2027. § 171 (LKT40013572, ab 1. Jänner 1995), § 172
(LKT40018569, ab 1. Jänner 2024). Die frühere Fassung von § 172 (LKT40013573) unterscheidet sich nur durch das Fehlen des
Abs 6. Personenkreis: Beamte des Landes Kärnten (§ 1).

## Geltungsbeginn

Landesrecht ist im RIS erst ab 2020 historisch erfasst. § 172 Abs 6 (Bezugskürzung nach § 82) steht dort seit 1. Jänner 2024; für
ein früheres Ausscheiden antwortet `bezugFuerAbfertigung` nur, wenn die Kürzung nichts ändert.

## Quellen

§ 171 Abs 1: „Dem Beamten, der ohne Anspruch auf einen laufenden Ruhegenuß aus dem Dienststand ausscheidet, gebührt eine
Abfertigung.“ Abs 3: „innerhalb von zwei Jahren nach seiner Eheschließung“ und „innerhalb von sechs Jahren nach der Geburt“ …
„freiwillig aus dem Dienstverhältnis austritt“.

§ 172 Abs 1: „bis zu fünf Jahren das Neunfache des Monatsbezuges“, „von mehr als fünf Jahren das Achtzehnfache“. Abs 2: „3 Jahren
das Zweifache“ … „25 Jahren das Zwölffache des Monatsbezuges.“ Abs 4: „innerhalb von sechs Monaten nach Beendigung dieses
Dienstverhältnisses“. Abs 5: „verjährt nach drei Jahren ab der Aufnahme“.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "DienstrechtsG Krnt 1994 §171" --gericht Vwgh --text` und `§172`: je 0 Treffer.

## Lesarten

* **Noch lebendes Kind.** Der Satzteil ‚das im Zeitpunkt des Ausscheidens noch lebt‘ steht nach lit c. Ob er auch für lit a und b
  gilt, ist offen.
* **Austritt innerhalb der Frist.** Maßgeblich kann die Erklärung oder das Wirksamwerden sein; nur wenn beide gleich ausgehen, ist
  die Antwort sicher.
* **‚Einzurechnen‘ (Abs 3):** Der Text sagt nicht, ob die empfangenen Ruhegenüsse die Abfertigung mindern. Das Modell gibt `none`,
  sobald welche empfangen wurden; `abfertigungBeiAnrechnung` rechnet die Lesart ‚Anrechnung‘ (`anrechnung_ist_lesart`).

## Nicht modelliert

Die Feststellung der Rückerstattung mit Bescheid (§ 172 Abs 5 Satz 1) und die sinngemäße Anwendung von § 148 Abs 2. Für
eingetragene Partner gilt § 171 sinngemäß; die Eingabe `eheschliessung` meint dann die Begründung der Partnerschaft.
-/

-- Modultabelle: §§ 171, 172 K-DRG 1994 (Abfertigung: Anspruch, Höhe, Rückerstattung) | `faktor_mit_ausnahme_monoton`

set_option autoImplicit false

namespace AustrianLawLean.KtnDRG.Abfertigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Wie der Beamte ausscheidet. -/
inductive Ausscheiden where
  | freiwilligerAustritt
  | disziplinarEntlassung
  /-- Kraft Gesetzes. -/
  | kraftGesetzes
  | tod
  | sonst
  deriving DecidableEq, Repr

/-- Das Kind nach § 171 Abs 3 Z 2. -/
inductive Kind where
  | eigen
  | adoptiert
  | unentgeltlichePflege
  deriving DecidableEq, Repr

/-- Der Anlass eines Austritts nach § 171 Abs 3. -/
inductive Anlass where
  | eheschliessung (am : Datum)
  | kind (art : Kind) (geburt : Datum) (lebtBeimAusscheiden : Bool)

/-- Ein Austritt mit Anlass nach Abs 3. -/
structure Anlassfall where
  anlass : Anlass
  erklaerung : Datum
  wirksam : Datum
  /-- Der Anlass (Eheschließung bzw. dieses Kind) wurde schon einmal genutzt. -/
  schonGenutzt : Bool
  /-- Eine andere Gebietskörperschaft oder ein Gemeindeverband hat die Abfertigung für denselben Anlass geleistet und nicht
      zurückerhalten. -/
  andereKoerperschaftBezahlt : Bool
  /-- Bei gleichzeitigem Anspruch zur selben Körperschaft hat der andere Elternteil oder Ehegatte Vorrang (älterer Beamter,
      Mutter). -/
  andererHatVorrang : Bool

/-- Das Ende der Frist: zwei Jahre nach der Eheschließung, sechs Jahre nach der Geburt. -/
def fristEnde : Anlass → Datum
  | .eheschliessung d => Datum.plusJahre d 2
  | .kind _ g _ => Datum.plusJahre g 6

/-- Beginn der Frist. -/
def fristBeginn : Anlass → Datum
  | .eheschliessung d => d
  | .kind _ g _ => g

/-- Liegt `d` in der Frist? `offen` zwischen einem freien letzten Tag und dem nächsten Werktag. -/
def inFrist (a : Anlass) (d : Datum) : Wertung :=
  if d.lt ⟨2020, 1, 1⟩ then .offen
  else if d.lt (fristBeginn a) then .nein
  else
    let t := Datum.toTag (fristEnde a)
    if Datum.toTag d ≤ t then .ja else if Datum.toTag d ≤ Fristende.werktagAvg t then .offen else .nein

/-- Innerhalb der Frist: Erklärung und Wirksamwerden übereinstimmend, sonst `offen`. -/
def austrittInFrist (f : Anlassfall) : Wertung :=
  let a := inFrist f.anlass f.erklaerung
  let b := inFrist f.anlass f.wirksam
  if a = b then a else .offen

/-- Das Erfordernis des lebenden Kindes. -/
def kindLebtGenuegt : Anlass → Wertung
  | .eheschliessung _ => .ja
  | .kind .unentgeltlichePflege _ lebt => Wertung.ofBool lebt
  | .kind _ _ lebt => if lebt then .ja else .offen

/-- **§ 171 Abs 3:** Besteht der Anspruch aus diesem Anlass?
    @key 20000360/p171/abs3 -/
def anlassBerechtigt (f : Anlassfall) : Wertung :=
  (austrittInFrist f).und ((kindLebtGenuegt f.anlass).und
    (Wertung.ofBool (!f.schonGenutzt && !f.andereKoerperschaftBezahlt && !f.andererHatVorrang)))

/-- **§ 171 Abs 1 bis 3:** Gebührt eine Abfertigung? Ohne Anspruch auf laufenden Ruhegenuss ausgeschieden und kein Fall des Abs 2;
    beim freiwilligen Austritt nur über einen Anlass nach Abs 3. `stichtag` ist der Tag des Ausscheidens; vor 2020 ist der
    Wortlaut nicht erfasst.
    @key 20000360/p171/abs1
    @key 20000360/p171/abs2 -/
def gebuehrt (stichtag : Datum) (ruhegenussAnspruch waehrendProbezeit : Bool) (wie : Ausscheiden) (anlass : Option Anlassfall) : Wertung :=
  if stichtag.lt ⟨2020, 1, 1⟩ then .offen
  else if ruhegenussAnspruch || waehrendProbezeit then .nein
  else match wie with
    | .disziplinarEntlassung | .kraftGesetzes | .tod => .nein
    | .freiwilligerAustritt => match anlass with
      | none => .nein
      | some f => anlassBerechtigt f
    | .sonst => .ja

/-- **§ 172 Abs 1:** Faktor ohne Anlass nach Abs 3, nach der für den Ruhegenuss anrechenbaren Dienstzeit in Monaten.
    @key 20000360/p172/abs1 -/
def faktor (dienstzeitMonate : Nat) : Nat := if dienstzeitMonate ≤ 60 then 9 else 18

/-- **§ 172 Abs 2:** Faktor in den Fällen des § 171 Abs 3; `none` unter drei Jahren, wo der Text keine Zahl nennt.
    @key 20000360/p172/abs2 -/
def faktorAnlass (dienstzeitMonate : Nat) : Option Nat :=
  if 300 ≤ dienstzeitMonate then some 12
  else if 240 ≤ dienstzeitMonate then some 9
  else if 180 ≤ dienstzeitMonate then some 6
  else if 120 ≤ dienstzeitMonate then some 4
  else if 60 ≤ dienstzeitMonate then some 3
  else if 36 ≤ dienstzeitMonate then some 2
  else none

/-- **§ 172 Abs 6:** Der maßgebliche Monatsbezug in Cent: ab 2024 der Bezug vor der Kürzung nach § 82; vorher nur, wenn beide
    gleich sind.
    @key 20000360/p172/abs6 -/
def bezugFuerAbfertigung (ausscheiden : Datum) (gekuerzt ungekuerzt : Nat) : Option Nat :=
  if ⟨2024, 1, 1⟩ |> Datum.le <| ausscheiden then some ungekuerzt
  else if gekuerzt = ungekuerzt then some ungekuerzt else none

/-- **§ 172 Abs 3:** Lesart ‚Anrechnung‘: empfangene Ruhegenüsse und Sonderzahlungen mindern die Abfertigung, nicht unter null. -/
def abfertigungBeiAnrechnung (bezug f empfangen : Nat) : Nat := bezug * f - empfangen

/-- **§ 172 Abs 3:** Nach Wiederaufnahme und Austritt nach § 171 Abs 3; `none`, sobald Ruhegenüsse empfangen wurden.
    @key 20000360/p172/abs3 -/
def abfertigungNachRuhestand (bezug f empfangen : Nat) : Option Nat :=
  if empfangen = 0 then some (bezug * f) else none

/-- **§ 172 Abs 4:** Rückerstattung, wenn nach einem Austritt nach § 171 Abs 3 innerhalb von sechs Monaten ein Dienstverhältnis zu
    einer Gebietskörperschaft oder einem Gemeindeverband beginnt.
    @key 20000360/p172/abs4 -/
def rueckzuerstatten (austrittNachAbs3 : Bool) (ende aufnahme : Datum) : Bool :=
  austrittNachAbs3 && ende.lt aufnahme && aufnahme.le (Datum.plusMonate ende 6)

/-- **§ 172 Abs 5 mit § 149 Abs 4:** Ist der Anspruch auf Rückerstattung verjährt, wenn er am Tag `am` geltend gemacht wird? Nach
    Ablauf von drei Jahren ist `ja` nur, wenn Hemmung und Unterbrechung ausgeschlossen sind (`gehemmt = nein`) und die Frist nicht
    in die Unterbrechung des Frühjahrs 2020 reicht.
    @key 20000360/p172/abs5 -/
def rueckerstattungVerjaehrt (aufnahme am : Datum) (gehemmt : Wertung) : Wertung :=
  let ende := Datum.plusJahre aufnahme 3
  let t := Datum.toTag ende
  if aufnahme.lt ⟨2020, 1, 1⟩ && am.lt ⟨2020, 1, 1⟩ then .offen
  else if Datum.toTag am ≤ t then .nein
  else if Datum.toTag am ≤ Fristende.werktagAvg t then .offen
  else if aufnahme.lt ⟨2020, 5, 1⟩ && Datum.le ⟨2020, 3, 22⟩ ende then .offen
  else gehemmt.nicht

/-! ## Beispiele und Sätze -/

/-- Mit längerer Dienstzeit steigt der Faktor der Anlassfälle, wo es einen gibt. -/
theorem faktor_mit_ausnahme_monoton (a b x y : Nat) (h : a ≤ b) (hx : faktorAnlass a = some x) (hy : faktorAnlass b = some y) :
    x ≤ y := by
  unfold faktorAnlass at hx hy
  repeat' split at hx
  all_goals repeat' split at hy
  all_goals simp at hx hy
  all_goals omega

example : (2 : Nat) ≤ 12 := faktor_mit_ausnahme_monoton 36 300 2 12 (by decide) (by decide) (by decide)

example : faktor 60 = 9 ∧ faktor 61 = 18 ∧ faktorAnlass 35 = none ∧ faktorAnlass 36 = some 2 ∧ faktorAnlass 59 = some 2
    ∧ faktorAnlass 60 = some 3 ∧ faktorAnlass 120 = some 4 ∧ faktorAnlass 180 = some 6 ∧ faktorAnlass 240 = some 9
    ∧ faktorAnlass 299 = some 9 ∧ faktorAnlass 300 = some 12 := by decide

/-- Austritt nach der Geburt eines Kindes am 10. Mai 2025; Frist bis 10. Mai 2031 (Samstag). -/
def musterAnlass : Anlassfall :=
  { anlass := .kind .eigen ⟨2025, 5, 10⟩ true, erklaerung := ⟨2031, 3, 3⟩, wirksam := ⟨2031, 3, 31⟩, schonGenutzt := false,
    andereKoerperschaftBezahlt := false, andererHatVorrang := false }

example : anlassBerechtigt musterAnlass = .ja
    ∧ anlassBerechtigt { musterAnlass with erklaerung := ⟨2031, 5, 5⟩, wirksam := ⟨2031, 5, 31⟩ } = .offen
    ∧ anlassBerechtigt { musterAnlass with erklaerung := ⟨2031, 6, 2⟩, wirksam := ⟨2031, 6, 30⟩ } = .nein
    ∧ anlassBerechtigt { musterAnlass with erklaerung := ⟨2031, 5, 12⟩, wirksam := ⟨2031, 5, 12⟩ } = .offen
    ∧ anlassBerechtigt { musterAnlass with erklaerung := ⟨2025, 5, 9⟩, wirksam := ⟨2025, 5, 9⟩ } = .nein
    ∧ anlassBerechtigt { musterAnlass with andererHatVorrang := true } = .nein
    ∧ anlassBerechtigt { musterAnlass with anlass := .kind .eigen ⟨2025, 5, 10⟩ false } = .offen
    ∧ anlassBerechtigt { musterAnlass with anlass := .kind .unentgeltlichePflege ⟨2025, 5, 10⟩ false } = .nein := by
  decide +kernel

example : gebuehrt ⟨2031, 3, 31⟩ false false .freiwilligerAustritt none = .nein
    ∧ gebuehrt ⟨2031, 3, 31⟩ false false .freiwilligerAustritt (some musterAnlass) = .ja
    ∧ gebuehrt ⟨2027, 1, 31⟩ false false .sonst none = .ja ∧ gebuehrt ⟨2027, 1, 31⟩ true false .sonst none = .nein
    ∧ gebuehrt ⟨2027, 1, 31⟩ false false .tod none = .nein ∧ gebuehrt ⟨2027, 1, 31⟩ false false .disziplinarEntlassung none = .nein
    ∧ gebuehrt ⟨2027, 1, 31⟩ false true .sonst none = .nein ∧ gebuehrt ⟨2027, 1, 31⟩ false false .kraftGesetzes none = .nein
    ∧ gebuehrt ⟨2019, 12, 31⟩ false false .sonst none = .offen := by decide +kernel

example : bezugFuerAbfertigung ⟨2024, 1, 1⟩ 300000 400000 = some 400000 ∧ bezugFuerAbfertigung ⟨2023, 12, 31⟩ 300000 400000 = none
    ∧ bezugFuerAbfertigung ⟨2023, 12, 31⟩ 400000 400000 = some 400000 := by decide

/-- Die Lesart ‚Anrechnung‘ liefert einen Betrag, wo das Modell schweigt. -/
theorem anrechnung_ist_lesart :
    abfertigungNachRuhestand 400000 3 100000 = none ∧ abfertigungBeiAnrechnung 400000 3 100000 = 1100000
      ∧ abfertigungNachRuhestand 400000 3 0 = some 1200000 := by decide

example : rueckzuerstatten true ⟨2027, 3, 31⟩ ⟨2027, 9, 30⟩ = true ∧ rueckzuerstatten true ⟨2027, 3, 31⟩ ⟨2027, 10, 1⟩ = false
    ∧ rueckzuerstatten false ⟨2027, 3, 31⟩ ⟨2027, 5, 1⟩ = false ∧ rueckzuerstatten true ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = false := by
  decide +kernel

example : rueckerstattungVerjaehrt ⟨2027, 4, 1⟩ ⟨2030, 4, 1⟩ .nein = .nein
    ∧ rueckerstattungVerjaehrt ⟨2027, 4, 1⟩ ⟨2030, 4, 2⟩ .nein = .ja
    ∧ rueckerstattungVerjaehrt ⟨2027, 4, 1⟩ ⟨2030, 4, 2⟩ .offen = .offen
    ∧ rueckerstattungVerjaehrt ⟨2018, 6, 1⟩ ⟨2021, 6, 2⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.KtnDRG.Abfertigung
