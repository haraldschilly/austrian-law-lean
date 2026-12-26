import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreich: Die Begrenzung der Geldleistungen je Haushalt (§ 16 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`), § 16
(`LNO40083684`, ab 6. Jänner 2026).

Zitate (wörtlich, Auszüge):
* **§ 16 Abs 1** (`LNO40083684`): „Die Summe aller monatlichen Geldleistungen gemäß § 14 Abs. 1 an volljährige Bezugsberechtigte, die in einer
  Haushaltsgemeinschaft leben, ist mit 175 % des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende begrenzt.“
* **§ 16 Abs 3** (`LNO40083684`): „jedoch sind deren Geldleistungen nicht nach Abs. 2 zu kürzen.“
* **§ 16 Abs 4** (`LNO40083684`): „insoweit ausgenommen, als diese Leistung eine Höhe von 20 % des Netto-Ausgleichszulagenrichtsatzes für
  Alleinstehende unterschreiten würde.“

## Geltungsbeginn

§ 16 gilt in der modellierten Fassung ab 6. Jänner 2026; für frühere Tage gibt `gekuerzt` `none`. Davor (`LNO40073736`) war nach Abs 5 der
Bildungszuschlag des § 14 Abs 1a nicht in die Bemessungsgrundlage einzubeziehen. §§ 50 und 51 enthalten keine Übergangsregel.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §16" --gericht Vwgh` (1 Rechtssatz, Ra 2020/10/0152, zur
Monatsweise), beim VfGH unter dem dort gebräuchlichen Namen
‚Nö Sozialhilfe-AusführungsG‘ 2 Rechtssätze (G 63/2024 zu § 5 und G 172/2021 zum NÖ Grundversorgungsgesetz). Kein Rechtssatz zur Deckelung selbst. Zum gleich lautenden § 5 Abs 4 SH-GG: VfGH G 164/2019 (siehe
`SHGG.Hoechstsaetze`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 4 lässt die 20 % je Person von der Kürzung aus; ob die so fehlende Kürzung auf die anderen Teile und Personen umgelegt wird (Abs 2 verlangt,
  ‚dass ihre Summe‘ die Grenze ergibt), sagt der Text nicht. Greift die Untergrenze, rechnet `gekuerzt` nur, wenn die Eingabe `ohneUmlegung`
  diese Lesart bejaht, sonst `none`; die Rechnung mit Umlegung ist nicht modelliert.
* Übersteigen schon die nach § 9 Abs 7 ausgenommenen Personen allein die Grenze, regelt der Text nicht, was mit den übrigen geschieht
  (`none`). Sind alle ausgenommen, bleibt nach Abs 3 alles unverändert.

## Befunde

* Ohne die Untergrenze des Abs 4 erreicht die gekürzte Summe genau 175 %, die ausgenommenen Personen bleiben unberührt
  (`summe_nach_kuerzung`; `befreite_unberuehrt` folgt aus der Definition).
* Neun Volljährige mit je mindestens 20 % Lebensunterhalt liegen schon mit diesen Beträgen allein über 175 %, mit und ohne Umlegung
  (`untergrenzen_sprengen_deckel`, `untergrenze_ohne_umlegung_sprengt_deckel`).

## Nicht modelliert

* Die Rundung der gekürzten Beträge (gerechnet wird mit Brüchen), die Aufteilung der Leistungen auf Geld- und Sachleistungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 NÖ SAG (Deckel 175 %, Ausnahmen, Untergrenze 20 %) | `summe_nach_kuerzung`, `untergrenzen_sprengen_deckel`

namespace AustrianLawLean.NOeSHAG.Deckel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung des § 16. -/
def seit : Datum := ⟨2026, 1, 6⟩

/-- Die Geldleistungen einer volljährigen Person je Monat (Cent): Lebensunterhalt und Wohnbedarf; `befreit` nach § 9 Abs 7. -/
structure Person where
  lebensunterhalt : Rat
  wohnen : Rat
  befreit : Bool
  deriving DecidableEq

/-- Die gesamte Geldleistung einer Person. -/
def Person.geld (p : Person) : Rat := p.lebensunterhalt + p.wohnen

/-- Summe der Geldleistungen. -/
def summe : List Person → Rat
  | [] => 0
  | p :: rest => p.geld + summe rest

/-- § 16 Abs 1: die Grenze: 175 % des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende.
    @key p16/abs1 -/
def grenze (basis : Rat) : Rat := basis * 175 / 100

/-- § 16 Abs 4: die Untergrenze je Person, 20 %.
    @key p16/abs4 -/
def untergrenze (basis : Rat) : Rat := basis * 20 / 100

/-- § 16 Abs 2 und 3: der gemeinsame Faktor für die nicht ausgenommenen Personen: Was nach Abzug der ausgenommenen von der Grenze bleibt,
    geteilt durch die Summe der übrigen; höchstens 1 (keine Erhöhung).
    @key p16/abs2 @key p16/abs3 -/
def faktor (basis : Rat) (haushalt : List Person) : Rat :=
  let befreite := summe (haushalt.filter (·.befreit))
  let uebrige := summe (haushalt.filter (!·.befreit))
  if summe haushalt ≤ grenze basis then 1 else (grenze basis - befreite) / uebrige

/-- § 16 Abs 2 bis 4: eine Person nach der Kürzung mit dem Faktor `f`: ausgenommene unverändert; sonst sinken beide Teile, der Lebensunterhalt
    aber nicht unter 20 % (oder unter seine bisherige Höhe, wenn diese darunter liegt). -/
def kuerzePerson (basis f : Rat) (p : Person) : Person :=
  if p.befreit then p
  else { p with
    lebensunterhalt := max (f * p.lebensunterhalt) (min p.lebensunterhalt (untergrenze basis))
    wohnen := f * p.wohnen }

/-- § 16 Abs 4: Greift für die Person bei Faktor `f` die Untergrenze? -/
def untergrenzeGreift (basis f : Rat) (p : Person) : Bool :=
  !p.befreit && decide (f * p.lebensunterhalt < min p.lebensunterhalt (untergrenze basis))

/-- § 16: der gekürzte Haushalt am Tag `stichtag`. Sind alle Personen ausgenommen, bleibt er unverändert (Abs 3). `none` vor dem 6. Jänner 2026,
    wenn die ausgenommenen Personen allein über der Grenze liegen und andere daneben leben (nicht geregelt) und wenn die Untergrenze greift, ohne
    dass `ohneUmlegung` die Lesart bejaht, dass nichts umgelegt wird.
    @key p16 -/
def gekuerzt (stichtag : Datum) (basis : Rat) (haushalt : List Person) (ohneUmlegung : Wertung) : Option (List Person) :=
  if Datum.lt stichtag seit then none
  else if haushalt.all (·.befreit) then some haushalt
  else if grenze basis < summe (haushalt.filter (·.befreit)) then none
  else
    let f := faktor basis haushalt
    if haushalt.any (untergrenzeGreift basis f) && ohneUmlegung != .ja then none
    else some (haushalt.map (kuerzePerson basis f))

/-! ## Sätze -/

/-- Die Summe ohne Untergrenze: die ausgenommenen unverändert, die übrigen mit `f`. -/
def summeMit (f : Rat) : List Person → Rat
  | [] => 0
  | p :: rest => (if p.befreit then p.geld else f * p.geld) + summeMit f rest

/-- Die Summe zerfällt in ausgenommene und übrige. -/
theorem summeMit_eq (f : Rat) (l : List Person) :
    summeMit f l = summe (l.filter (·.befreit)) + f * summe (l.filter (!·.befreit)) := by
  induction l with
  | nil => simp [summeMit, summe, Rat.mul_zero, Rat.add_zero]
  | cons p rest ih =>
    cases hb : p.befreit <;> simp [summeMit, summe, hb, ih, Rat.mul_add, Rat.add_assoc, Rat.add_left_comm]

/-- **Befund:** Werden die Faktoren ohne Untergrenze angewandt und ist die Summe der übrigen nicht null, so ergibt sich bei
    Überschreitung genau die Grenze. -/
theorem summe_nach_kuerzung (basis : Rat) (l : List Person) (hueber : ¬ summe l ≤ grenze basis)
    (hrest : summe (l.filter (!·.befreit)) ≠ 0) : summeMit (faktor basis l) l = grenze basis := by
  rw [summeMit_eq]
  have hf : faktor basis l = (grenze basis - summe (l.filter (·.befreit))) / summe (l.filter (!·.befreit)) := by
    simp [faktor, hueber]
  rw [hf, Rat.div_mul_cancel hrest, Rat.add_comm, Rat.sub_add_cancel]

/-- **Befund (§ 16 Abs 3):** Ausgenommene Personen werden nicht gekürzt. -/
theorem befreite_unberuehrt (basis f : Rat) (p : Person) (h : p.befreit = true) : kuerzePerson basis f p = p := by
  simp [kuerzePerson, h]

/-- Drei Volljährige mit je 1 000 Euro Netto-Richtsatz als Basis (in Euro gerechnet): 700, 700, 450, keine ausgenommen. -/
private def drei : List Person := [⟨420, 280, false⟩, ⟨420, 280, false⟩, ⟨270, 180, false⟩]

/-- Summe 1 850 über der Grenze 1 750: nach der Kürzung genau 1 750. -/
example : summe drei = 1850 ∧ grenze 1000 = 1750 ∧ summeMit (faktor 1000 drei) drei = 1750 := by decide +kernel

/-- Die Voraussetzungen des Satzes sind erfüllbar. -/
example : summeMit (faktor 1000 drei) drei = grenze 1000 :=
  summe_nach_kuerzung 1000 drei (by decide +kernel) (by decide +kernel)

/-- Kein Kürzen unter der Grenze; ausgenommene bleiben unverändert. -/
example : faktor 1000 [⟨600, 400, false⟩] = 1 ∧
    gekuerzt ⟨2026, 2, 1⟩ 1000 [⟨600, 400, false⟩] .offen = some [⟨600, 400, false⟩] ∧
    gekuerzt ⟨2026, 1, 5⟩ 1000 [⟨600, 400, false⟩] .offen = none ∧
    gekuerzt ⟨2026, 2, 1⟩ 1000 [⟨1200, 800, true⟩] .offen = some [⟨1200, 800, true⟩] ∧
    gekuerzt ⟨2026, 2, 1⟩ 1000 [⟨1200, 800, true⟩, ⟨420, 280, false⟩] .offen = none ∧
    gekuerzt ⟨2026, 1, 5⟩ 1000 [⟨1200, 800, true⟩] .offen = none ∧
    (kuerzePerson 1000 (1 / 2) ⟨420, 280, true⟩).wohnen = 280 ∧
    (kuerzePerson 1000 (1 / 10) ⟨420, 280, false⟩).lebensunterhalt = 200 ∧
    (kuerzePerson 1000 (1 / 10) ⟨150, 100, false⟩).lebensunterhalt = 150 := by decide +kernel

/-- Neun Volljährige je 270 Euro Lebensunterhalt und 180 Euro Wohnen (45 %). -/
private def neun : List Person := List.replicate 9 ⟨270, 180, false⟩

/-- **Befund (§ 16 Abs 4), bloße Nachrechnung:** Neun Untergrenzen allein übersteigen 175 %; keine Umlegung kann das ändern. -/
theorem untergrenzen_sprengen_deckel : grenze 1000 < 9 * untergrenze 1000 := by decide +kernel

/-- Greift die Untergrenze, hängt das Ergebnis an der Lesart zur Umlegung; ohne Umlegung liegt die Summe bei 2 500. -/
theorem untergrenze_ohne_umlegung_sprengt_deckel :
    (gekuerzt ⟨2026, 2, 1⟩ 1000 neun .ja).map summe = some 2500 ∧ gekuerzt ⟨2026, 2, 1⟩ 1000 neun .offen = none ∧
      gekuerzt ⟨2026, 2, 1⟩ 1000 neun .nein = none := by decide +kernel

/-- Am 6. Jänner 2026 wird schon gerechnet; eine ausgenommene Person unter der Grenze lässt den Haushalt unverändert; liegen die Ausgenommenen
    genau an der Grenze, bleibt den übrigen nur die Untergrenze. -/
example : gekuerzt ⟨2026, 1, 6⟩ 1000 [⟨600, 400, false⟩] .offen = some [⟨600, 400, false⟩] ∧
    gekuerzt ⟨2026, 2, 1⟩ 1000 [⟨420, 280, true⟩, ⟨420, 280, false⟩] .offen = some [⟨420, 280, true⟩, ⟨420, 280, false⟩] ∧
    gekuerzt ⟨2026, 2, 1⟩ 1000 [⟨1000, 750, true⟩, ⟨420, 280, false⟩] .ja = some [⟨1000, 750, true⟩, ⟨200, 0, false⟩] := by
  decide +kernel

end AustrianLawLean.NOeSHAG.Deckel
