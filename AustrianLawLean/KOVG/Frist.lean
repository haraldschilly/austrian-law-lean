import AustrianLawLean.Grundlagen.Datum

/-!
# Unterbrechung der Verfahrensfristen 2020 in den KOVG-Modulen

Gemeinsamer Vorbehalt der Fristfunktionen in `KOVG/Krankenversicherung.lean`, `KOVG/Auszahlung.lean` und
`KOVG/Verfahren.lean`: Vom 22. März bis 30. April 2020 waren Fristen in Verwaltungsverfahren
durch das Verwaltungsrechtliche COVID-19-Begleitgesetz unterbrochen. Ob das die einzelne Frist des KOVG erfasst, ist nicht
geprüft; eine Frist, die diesen Zeitraum berührt, rechnet das Modell deshalb nicht (`none`).

## Geltungsbeginn

Die Unterbrechung betraf Fristen, die in den Zeitraum ab dem 22. März 2020 fielen; sie endete mit Ablauf des 30. April 2020.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Nicht modelliert

* Der Inhalt des Begleitgesetzes selbst und seine Verlängerungen durch Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: KOVG, Fristen über die Unterbrechung 2020 | `raender`
namespace AustrianLawLean.KOVG.Frist

open AustrianLawLean.Grundlagen

/-- Erster Tag der Unterbrechung. -/
def seitMaerz2020Unterbrochen : Datum := ⟨2020, 3, 22⟩

/-- Berührt eine Frist, die am `beginn` zu laufen anfängt und rechnerisch am `ende` abläuft, den Zeitraum vom 22. März bis
30. April 2020? -/
def beruehrt2020 (beginn ende : Datum) : Bool := Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le seitMaerz2020Unterbrochen ende

/-- Die Ränder des Zeitraums. -/
theorem raender :
    beruehrt2020 ⟨2020, 1, 1⟩ ⟨2020, 3, 21⟩ = false ∧ beruehrt2020 ⟨2020, 1, 1⟩ ⟨2020, 3, 22⟩ = true ∧
    beruehrt2020 ⟨2020, 4, 30⟩ ⟨2020, 6, 11⟩ = true ∧ beruehrt2020 ⟨2020, 5, 1⟩ ⟨2020, 6, 12⟩ = false := by decide

end AustrianLawLean.KOVG.Frist
