import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fachhochschulgesetz: akademische Grade und Nostrifizierung (§ 6 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 26. Dezember 2026: § 6 (`NOR40225383`, gilt seit 1. Jänner 2021).
Frühere Fassung am 31. Dezember 2020 (`NOR40129967`): Den Grad verlieh das Kollegium, das auch über die Nostrifizierung entschied; eine Taxe
gab es nicht, und Diplomstudiengänge führten eigene Grade mit „(FH)“.

* **§ 6 Abs 2 FHG:** „Die akademischen Grade haben für Fachhochschul-Bachelorstudiengänge „Bachelor …“, für Fachhochschul-Masterstudiengänge
  „Master …“ oder „Diplom-Ingenieurin/Diplom-Ingenieur …“, jeweils mit einem die Fächergruppen kennzeichnenden Zusatz zu lauten. Hat ein
  akademischer Grad die Beisetzung „(FH)“, ist die Führung dieses akademischen Grades ohne den Zusatz „(FH)“ unzulässig.“
* **§ 6 Abs 4 FHG:** „Der erfolgreiche Abschluss eines Fachhochschul-Masterstudienganges oder eines Fachhochschul-Diplomstudienganges
  berechtigt zu einem facheinschlägigen Doktoratsstudium an einer Universität, das im Falle einer im Vergleich mit den facheinschlägigen
  Master- oder Diplomstudien an den Universitäten kürzeren Regelstudiendauer des Fachhochschul-Masterstudienganges oder des
  Fachhochschul-Diplomstudienganges um den Differenzzeitraum verlängert wird.“
* **§ 6 Abs 6 FHG:** „Sofern die Gleichwertigkeit grundsätzlich gegeben ist und nur einzelne Ergänzungen auf die volle Gleichwertigkeit
  fehlen, haben die antragstellenden Personen das Recht, diese von der Leitung des Kollegiums bekanntgegebenen Lehrveranstaltungen und
  Prüfungen als außerordentliche Studierende zu absolvieren.“
* **§ 6 Abs 7 FHG:** „Die Antragstellung auf Nostrifizierung eines an einer ausländischen Fachhochschule erworbenen akademischen Grades setzt
  den Nachweis voraus, dass die Nostrifizierung zwingend für die Berufsausübung oder für die Fortsetzung der Ausbildung der Antragstellerin
  oder des Antragstellers in Österreich erforderlich ist. Es ist unzulässig, denselben Nostrifizierungsantrag gleichzeitig oder nach der
  Zurückziehung bei anderen Kollegien einzubringen.“
* **§ 6 Abs 8 FHG:** „Die Erhalter sind berechtigt, für die Nostrifizierung eines ausländischen Studienabschlusses eine Taxe von 150 Euro
  einzuheben. Die Taxe ist im Voraus zu entrichten. Sie verfällt, wenn der Antrag auf Nostrifizierung abgewiesen oder zurückgezogen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die modellierte Fassung gilt seit 1. Jänner 2021 (§ 26 Abs 11 FHG). Die Funktionen mit Stichtag geben davor `none`: Die Vorfassung nannte
andere Organe, kannte keine Taxe und andere Grade der Diplomstudiengänge. Die Führung bereits verliehener Grade bleibt unberührt
(§ 27 Abs 4 FHG); `fuehrungZulaessig` hat deshalb keinen Stichtag.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FHG §6"` bei VwGH (1 Treffer) und VfGH (0), `"FHStG §6"` bei VwGH (2, zu Abs 4 mit dem UG)
und VfGH (0).
Bei Bvwg 3 Treffer unter `"FHG §10"` zu § 6 Abs 6, 7 und § 10 Abs 4 Z 4 (W128 2318001-2, W227 2291800-2, W129 2312499-1, 2025 und 2026;
Einzelentscheidungen, nicht verwertet).

* **VwGH Ro 2022/01/0010** (20. 3. 2025, ECLI:AT:VWGH:2025:RO2022010010.J04): Für die Eintragung eines akademischen Grades in öffentliche
  Urkunden nach dem UG kommt es auf einen in Österreich gesetzlich festgelegten Grad an; der Rechtssatz nennt § 6 Abs 2 FHG als eine solche
  Regelung. Er legt § 6 nicht weiter aus und wird hier nicht modelliert.
* **VwGH 2013/10/0140** (22. 10. 2013, ECLI:AT:VWGH:2013:2013100140.X01, `FHStG` früherer Fassung): zur Zulassung zum Doktoratsstudium nach
  § 64 Abs 4 UG: Die fachlich in Frage kommenden Fachhochschul-Master- und Diplomstudiengänge gehören zur ersten Gruppe der Studien, für die
  keine Gleichwertigkeit festzustellen ist. Das hängt am Zulassungsrecht der Universität und ist nicht modelliert.

## Befunde

* **Zum Doktorat aus dem Bachelor sagt Abs 4 nichts:** Er nennt nur Master- und Diplomstudiengänge; das Modell gibt für den
  Bachelor `none`.
* **Verlängerung nur bei kürzerem Studium (`fhg_verlaengerung_grenze`):** Gleich lange oder längere Studien werden nicht verlängert.
* **Die Taxe verfällt** bei Abweisung oder Zurückziehung; für den stattgegebenen Antrag sagt Abs 8 nichts (`taxeVerfallen` ist dort `none`).

## Nicht modelliert

* Die Festsetzung der Grade durch die Akkreditierungsagentur (Abs 2 Sätze 3 und 4), die Übersetzung der Urkunde (Abs 3), die Verordnung nach
  Abs 5, der Gesamtumfang der Doktoratsfächer, das Verfahren und die Beschwerde (§ 10 Abs 6 in `FHG.Kollegium`).

* @nicht-modelliert p6/abs2/satz3: Zuständigkeit der Agentur für die Festsetzung der zulässigen Grade, mit Genehmigung; keine
  Voraussetzung, die die Person erfüllt.
* @nicht-modelliert p6/abs2/satz4: Die Agentur legt den Grad im Akkreditierungsbescheid fest; der Inhalt steht im Bescheid.
* @nicht-modelliert p6/abs1: Verleihung durch die Leitung des Kollegiums nach Abschluss, ohne weitere Voraussetzung.
* @nicht-modelliert p6/abs3: Übersetzung der Urkunde, Formvorschrift.
* @nicht-modelliert p6/abs5: Verordnung zu den Doktoratsstudien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 FHG: Grade, Doktoratszugang, Nostrifizierung, Taxe 150 Euro | `fhg_verlaengerung_grenze`, `antrag_zulaessig_gdw`

namespace AustrianLawLean.FHG.Grade

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 6 FHG in der geltenden Fassung seit 1. Jänner 2021. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- Der Studiengang, nach dessen Abschluss ein Grad verliehen wird. -/
inductive Studiengang where
  | bachelor
  | master
  | diplom
  deriving DecidableEq, Repr

/-- Die Wortstämme der Grade. -/
inductive Grad where
  | bachelor
  | master
  | diplomIngenieur
  | magister
  deriving DecidableEq, Repr

/-- § 6 Abs 2 Satz 1 FHG: Welcher Wortstamm passt zum Studiengang? Für Diplomstudiengänge trifft die geltende Fassung keine Anordnung mehr
    (`none`).

    @key p6/abs2/satz1 -/
def gradPasst : Studiengang → Grad → Option Bool
  | .bachelor, g => some (g == .bachelor)
  | .master, g => some (g == .master || g == .diplomIngenieur)
  | .diplom, _ => none

example : gradPasst .bachelor .bachelor = some true ∧ gradPasst .bachelor .master = some false ∧
    gradPasst .master .diplomIngenieur = some true ∧ gradPasst .master .magister = some false ∧ gradPasst .diplom .magister = none := by decide

/-- § 6 Abs 2 Satz 2 FHG: Ein Grad mit „(FH)“ darf nur mit dem Zusatz geführt werden.

    @key p6/abs2/satz2 -/
def fuehrungZulaessig (hatBeisetzung mitZusatz : Bool) : Bool := !hatBeisetzung || mitZusatz

example : fuehrungZulaessig true false = false ∧ fuehrungZulaessig true true = true ∧ fuehrungZulaessig false false = true := by decide

/-- § 6 Abs 4 FHG: Berechtigt der Abschluss zum facheinschlägigen Doktorat? Master und Diplom ja; für den Bachelor sagt der Absatz nichts.

    @key p6/abs4 -/
def doktorat : Studiengang → Option Bool
  | .master => some true
  | .diplom => some true
  | .bachelor => none

/-- Nur Master und Diplom sind genannt (entfaltet die Definition). -/
theorem doktorat_nur_master : doktorat .master = some true ∧ doktorat .diplom = some true ∧ doktorat .bachelor = none := by decide

/-- § 6 Abs 4 FHG: Verlängerung des Doktorats in Semestern, wenn die Regelstudiendauer an der FH kürzer ist als an der Universität. -/
def verlaengerungSemester (fachhochschule universitaet : Nat) : Nat := universitaet - fachhochschule

/-- Die Verlängerung ist die Differenz bei kürzerem Studium und null sonst. -/
theorem fhg_verlaengerung_grenze (f u : Nat) :
    (f < u → verlaengerungSemester f u + f = u ∧ 0 < verlaengerungSemester f u) ∧ (u ≤ f → verlaengerungSemester f u = 0) := by
  unfold verlaengerungSemester
  omega

example : verlaengerungSemester 4 4 = 0 ∧ verlaengerungSemester 3 4 = 1 ∧ verlaengerungSemester 5 4 = 0 := by decide
example : verlaengerungSemester 3 4 + 3 = 4 := ((fhg_verlaengerung_grenze 3 4).1 (by decide)).1

/-- § 6 Abs 7 FHG: Darf der Antrag gestellt werden? Die Erforderlichkeit muss nachgewiesen sein; ein anderes Kollegium darf denselben Antrag
    weder gleichzeitig noch nach Zurückziehung erhalten haben. Geprüft ist nur Abs 7; dass die Einrichtung den entsprechenden Studiengang durchführt
    (Abs 6 Satz 1), ist angenommen. `none` vor 2021.

    @key p6/abs7 -/
def antragZulaessig (zwingendNachgewiesen anderswoAnhaengig anderswoZurueckgezogen : Bool) (stichtag : Datum) : Option Bool :=
  if stichtag.lt abJaenner2021 then none
  else some (zwingendNachgewiesen && !anderswoAnhaengig && !anderswoZurueckgezogen)

/-- Zulässig ist der Antrag genau mit Nachweis und ohne einen der beiden Sperrgründe. -/
theorem antrag_zulaessig_gdw (n a z : Bool) :
    antragZulaessig n a z ⟨2026, 1, 1⟩ = some true ↔ n = true ∧ a = false ∧ z = false := by
  cases n <;> cases a <;> cases z <;> decide

example : antragZulaessig true false false ⟨2026, 1, 1⟩ = some true := (antrag_zulaessig_gdw true false false).2 ⟨rfl, rfl, rfl⟩
example : antragZulaessig true false false ⟨2020, 12, 31⟩ = none ∧ antragZulaessig false false false ⟨2026, 1, 1⟩ = some false := by decide

/-- Ergebnis der Gleichwertigkeitsprüfung nach § 6 Abs 6 FHG. -/
inductive Gleichwertigkeit where
  | gegeben
  | nurErgaenzungenFehlen
  | nichtGegeben
  deriving DecidableEq, Repr

/-- § 6 Abs 6 FHG: Haben die Antragstellenden das Recht, die fehlenden Lehrveranstaltungen und Prüfungen als außerordentliche Studierende zu
    absolvieren? Nur wenn die Gleichwertigkeit grundsätzlich gegeben ist und einzelne Ergänzungen fehlen.

    @key p6/abs6 -/
def ergaenzungsrecht (g : Gleichwertigkeit) : Bool := g == .nurErgaenzungenFehlen

example : ergaenzungsrecht .nurErgaenzungenFehlen = true ∧ ergaenzungsrecht .gegeben = false ∧ ergaenzungsrecht .nichtGegeben = false := by
  decide

/-- § 6 Abs 8 FHG: die Taxe, die der Erhalter einheben darf, in Cent (`none` vor 2021). Sie ist im Voraus zu entrichten.

    @key p6/abs8 -/
def taxeCent (stichtag : Datum) : Option Nat := if stichtag.lt abJaenner2021 then none else some 15000

example : taxeCent ⟨2026, 1, 1⟩ = some 15000 ∧ taxeCent ⟨2020, 12, 31⟩ = none := by decide

/-- Wie der Antrag endet. -/
inductive Ausgang where
  | stattgegeben
  | abgewiesen
  | zurueckgezogen
  deriving DecidableEq, Repr

/-- § 6 Abs 8 Satz 3 FHG: Verfällt die Taxe? Abweisung und Zurückziehung ja; für den Stattgegebenen sagt der Text nichts. -/
def taxeVerfallen : Ausgang → Option Bool
  | .abgewiesen => some true
  | .zurueckgezogen => some true
  | .stattgegeben => none

example : taxeVerfallen .abgewiesen = some true ∧ taxeVerfallen .zurueckgezogen = some true ∧ taxeVerfallen .stattgegeben = none := by decide

end AustrianLawLean.FHG.Grade
