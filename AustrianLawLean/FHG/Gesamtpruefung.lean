import AustrianLawLean.Grundlagen.Datum

/-!
# Fachhochschulgesetz: die abschließende Gesamtprüfung (§ 16 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 26. Dezember 2026: § 16 (`NOR40278447`, gilt seit 2. Juli 2026).
Die Vorfassung (`NOR40225391`, seit 2021) sprach vom Studienplan statt vom Curriculum und hatte dieselben Prüfungsteile.

* **§ 16 Abs 1 FHG:** „Die Prüfung setzt sich aus den Prüfungsteilen 1. Prüfungsgespräch über die durchgeführten Bachelorarbeiten sowie 2.
  deren Querverbindungen zu relevanten Fächern des Curriculums zusammen.“
* **§ 16 Abs 2 FHG:** „Die Prüfung setzt sich aus den Prüfungsteilen 1. Präsentation der Masterarbeit, 2. einem Prüfungsgespräch, das auf die
  Querverbindungen des Themas der Diplom- oder Masterarbeit zu den relevanten Fächern des Curriculums eingeht, sowie 3. einem Prüfungsgespräch
  über sonstige curricular relevante Inhalte zusammen.“
* **§ 16 Abs 5 FHG:** „Die Prüfungskommission besteht aus dem Kreis aller für die kommissionellen Prüfungen in Frage kommenden Personen. Der
  Prüfungssenat setzt sich aus den Prüferinnen und Prüfern je Kandidatin oder Kandidat zusammen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Prüfungsteile lauten seit 1. Jänner 2021 sachlich gleich (§ 26 Abs 11 und 17 FHG). `teile` gibt davor `none`.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FHG §16"` und `"FHStG §16"` bei VwGH und VfGH: jeweils 0 Treffer.

## Befunde

* **Ohne alle Teile ist die Gesamtprüfung nicht vollständig (`gesamtpruefung_vollstaendig_beispiele`).**

## Nicht modelliert

* Dass die Prüfung kommissionell vor einem facheinschlägigen Prüfungssenat abzulegen ist (Abs 1 und 2 Satz 1), prüft `vollstaendig` nicht.
* § 16 Abs 3 und 4 (Verständigung und Mitteilung der Kriterien); wer Prüferin oder Prüfer sein kann; Noten (§ 17, `FHG.Abschluss`).

* @nicht-modelliert p16/abs3: Verständigung über die Zulassung „in geeigneter Weise“, ohne Folge.
* @nicht-modelliert p16/abs4: Mitteilung der Kriterien und Ergebnisse, ohne Folge.
* @nicht-modelliert p16/abs5: Kreis der Prüfungskommission und Senat je Kandidat, ohne Zahl.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 FHG: Prüfungsteile der Bachelor- und Master-Gesamtprüfung | `gesamtpruefung_vollstaendig_beispiele`

namespace AustrianLawLean.FHG.Gesamtpruefung

open AustrianLawLean.Grundlagen (Datum)

/-- § 16 mit diesen Teilen seit 1. Jänner 2021. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- Die Studien, die mit einer Gesamtprüfung abschließen. -/
inductive Studium where
  | bachelor
  | master
  deriving DecidableEq, Repr

/-- Die Prüfungsteile des § 16. -/
inductive Teil where
  | gespraechBachelorarbeiten
  | querverbindungen
  | praesentationMasterarbeit
  | gespraechThema
  | gespraechSonstiges
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2 FHG: die Teile der Gesamtprüfung.

    @key p16/abs1 @key p16/abs2 -/
def teile (s : Studium) (stichtag : Datum) : Option (List Teil) :=
  if stichtag.lt abJaenner2021 then none
  else some <| match s with
    | .bachelor => [.gespraechBachelorarbeiten, .querverbindungen]
    | .master => [.praesentationMasterarbeit, .gespraechThema, .gespraechSonstiges]

/-- Zwei Teile beim Bachelor, drei beim Master (entfaltet die Definition). -/
theorem teile_zahl :
    (teile .bachelor ⟨2026, 1, 1⟩).map List.length = some 2 ∧ (teile .master ⟨2026, 1, 1⟩).map List.length = some 3 ∧
    teile .master ⟨2020, 12, 31⟩ = none := by decide

/-- Umfasst die abgelegte Prüfung alle Teile (`abgelegt`)? -/
def vollstaendig (s : Studium) (abgelegt : List Teil) (stichtag : Datum) : Option Bool :=
  (teile s stichtag).map fun t => t.all (fun x => abgelegt.contains x)

theorem gesamtpruefung_vollstaendig_beispiele :
    vollstaendig .bachelor [.gespraechBachelorarbeiten, .querverbindungen] ⟨2026, 1, 1⟩ = some true ∧
    vollstaendig .bachelor [.gespraechBachelorarbeiten] ⟨2026, 1, 1⟩ = some false ∧
    vollstaendig .master [.praesentationMasterarbeit, .gespraechThema] ⟨2026, 1, 1⟩ = some false ∧
    vollstaendig .master [.praesentationMasterarbeit, .gespraechThema, .gespraechSonstiges] ⟨2026, 1, 1⟩ = some true ∧
    vollstaendig .master [] ⟨2020, 1, 1⟩ = none := by decide

end AustrianLawLean.FHG.Gesamtpruefung
