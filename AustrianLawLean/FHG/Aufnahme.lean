import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fachhochschulgesetz: Aufnahmeverfahren und Prüfungen mit elektronischer Kommunikation (§§ 11 und 13a FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 26. Dezember 2026: § 11 (`NOR40225388`, gilt seit 1. Jänner
2021), § 13a (`NOR40237282`, gilt seit 1. Oktober 2021). Am 31. Dezember 2020 (`NOR40129975`) galt die Bildung von Bewerbungsgruppen auch für
Diplomstudiengänge und es gab keine Einsicht nach Abs 3 und keine Wiederholbarkeit nach Abs 4.

* **§ 11 Abs 1 FHG:** „Ein Aufnahmeverfahren ist jedenfalls durchzuführen, wenn die Zahl der Bewerberinnen und Bewerber für einen Studiengang
  die Zahl der vorhandenen Plätze übersteigt.“ „Bei Bachelorstudiengängen hat eine Einteilung der Bewerbungsgruppen mit unterschiedlicher
  Vorbildung zu erfolgen, wobei zumindest eine Gruppe von Bewerberinnen und Bewerbern mit einschlägiger beruflicher Qualifikation zu bilden
  ist. Es ist vorzusehen, dass die Bewerbungsgruppen aliquot auf die Zahl der Aufnahmeplätze aufgeteilt werden.“
* **§ 11 Abs 2 FHG:** „Für die Durchführung des Aufnahmeverfahrens sind von den Bewerberinnen und Bewerbern keine Gebühren zu entrichten.“
* **§ 11 Abs 3 FHG:** „Der Bewerberin oder den Bewerbern ist Einsicht in die Beurteilungs- und Auswertungsunterlagen zu gewähren, wenn sie oder
  er dies innerhalb von drei Monaten ab Bekanntgabe des Ergebnisses verlangen. Vom Recht auf Einsichtnahme sind Fragen betreffend die
  persönliche Eignung ausgenommen.“
* **§ 11 Abs 4 FHG:** „Aufnahmeverfahren für Fachhochschul-Studiengängen sind unbeschränkt wiederholbar.“
* **§ 13a Z 3 FHG:** „Bei technischen Problemen, die ohne Verschulden der oder des Studierenden auftreten, ist die Prüfung abzubrechen und
  nicht auf die zulässige Zahl der Prüfungsantritte anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 11 seit 1. Jänner 2021, § 13a seit 1. Oktober 2021. Die Funktionen mit Stichtag geben davor `none`.

## Lesart

* **Fristende der Einsicht (`einsicht`):** Drei Monate ab Bekanntgabe enden am Tag mit derselben Zahl drei Monate später (§ 902 Abs 2 ABGB).
  Ob sich ein Ende an einem freien Tag verschiebt (§ 903 ABGB oder § 33 Abs 2 AVG), sagt das Gesetz nicht, auch nicht, ob das
  Aufnahmeverfahren ein behördliches Verfahren nach dem AVG ist. (Für die Nostrifizierung zieht das Bundesverwaltungsgericht das AVG heran:
  27. 4. 2026, W128 2318001-2, ECLI:AT:BVWG:2026:W128.2318001.2.00.) Nach OGH 4 Ob 93/19h (13. 6. 2019,
  ECLI:AT:OGH0002:2019:0040OB00093.19H.0613.000, RS0132735) ist das Ausbildungsverhältnis privatrechtlich; das spricht gegen § 33 AVG und
  für § 903 ABGB. Die Entscheidung betrifft aber eine Beschwerde im Studium, nicht das Aufnahmeverfahren, bei dem es den
  Ausbildungsvertrag noch nicht gibt. Deshalb bleibt es zwischen dem rechnerischen und dem verschobenen Ende bei `offen`.
* **Aliquote Aufteilung (`aliquot`):** Das Modell liest sie als Verhältnis zur Zahl der Bewerbungen je Gruppe. Die Rundung regelt der Text
  nicht: Ganze Zahlen zwischen Ab- und Aufrunden sind `offen`.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FHG §11"` und `"FHStG §11"` bei VwGH und VfGH: jeweils 0 Treffer. `"FHG §13a"` ebenso: 0 Treffer.
Zum Rechtsverhältnis siehe OGH 4 Ob 93/19h in der Lesart oben.

## Befunde

* **Persönliche Eignung bleibt von der Einsicht ausgenommen (`persoenliche_eignung_nie`).**
* **Ein Abbruch ohne Verschulden zählt nicht als Antritt (`abbruch_ohne_verschulden`);** bei Verschulden sagt Z 3 nichts.

## Nicht modelliert

* @nicht-modelliert p11/abs4: Unbeschränkte Wiederholbarkeit; es gibt keine Bedingung, die zu rechnen wäre.
* Die leistungsbezogenen Kriterien und die Gespräche (Abs 1 Satz 2, 3), die Dokumentation der Bewertungen (Abs 1 letzter Satz), Abs 5
  (Anwendung auf Studiengänge nach § 2 Abs 2a), § 13a Z 1 und 2 außer als Pflichten.

* @nicht-modelliert p11/abs1/satz2: Pflicht, leistungsbezogene Kriterien festzulegen; ihr Inhalt richtet sich nach den
  Ausbildungserfordernissen und steht nicht im Gesetz.
* @nicht-modelliert p11/abs1/satz3: Aufnahmegespräche ‚nach Maßgabe organisatorischer Möglichkeiten‘, ohne genannte Rechtsfolge.
* @nicht-modelliert p11/abs1/satz6: Pflicht zur nachvollziehbaren Dokumentation, ohne genannte Rechtsfolge.

* @nicht-modelliert p11/abs5: Anwendung des Abs 1 auch auf Studiengänge nach § 2 Abs 2a, ohne eigene Regel.
* @nicht-modelliert p13a/t1: Allgemeine Pflicht zur ordnungsgemäßen Durchführung, ohne Maß.
* @nicht-modelliert p13a/z2: Maßnahmen zur eigenständigen Leistung „vorzusehen“, ohne genannte Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 13a FHG: Aufnahmeverfahren (Pflicht, keine Gebühr, Einsicht drei Monate, aliquote Gruppen), Online-Prüfung | `fhg_einsicht_grenze`, `fhg_aliquot_beispiele`, `abbruch_ohne_verschulden`

namespace AustrianLawLean.FHG.Aufnahme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 11 in der geltenden Fassung seit 1. Jänner 2021. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- § 13a seit 1. Oktober 2021. -/
def abOktober2021 : Datum := ⟨2021, 10, 1⟩

/-- § 11 Abs 1 Satz 1 FHG: Ist ein Aufnahmeverfahren jedenfalls durchzuführen? Bei nicht mehr Bewerbungen als Plätzen sagt der Text nichts
    (`offen`).

    @key p11/abs1/satz1 -/
def verfahrenPflicht (bewerbungen plaetze : Nat) : Wertung := if plaetze < bewerbungen then .ja else .offen

example : verfahrenPflicht 31 30 = .ja ∧ verfahrenPflicht 30 30 = .offen ∧ verfahrenPflicht 5 30 = .offen := by decide

/-- § 11 Abs 1 Satz 4 FHG: Ist die Einteilung der Bewerbungsgruppen erfüllt? `gruppen` ist die Zahl der Gruppen mit unterschiedlicher
    Vorbildung, `mitQualifikation` die Zahl darunter mit einschlägiger beruflicher Qualifikation. Eine Einteilung braucht mindestens
    zwei Gruppen (**Lesart**: ‚Einteilung‘ mit ‚unterschiedlicher Vorbildung‘), davon mindestens eine mit Qualifikation. Die Pflicht
    trifft Bachelorstudiengänge; sonst ist nichts angeordnet (`offen`), ebenso bei unmöglichen Zahlen.

    @key p11/abs1/satz4 -/
def gruppenErfuellt (bachelor : Bool) (gruppen mitQualifikation : Nat) : Wertung :=
  if !bachelor || decide (gruppen < mitQualifikation) then .offen
  else if decide (2 ≤ gruppen) && decide (1 ≤ mitQualifikation) then .ja else .nein

example : gruppenErfuellt true 2 0 = .nein ∧ gruppenErfuellt true 2 1 = .ja ∧ gruppenErfuellt true 1 1 = .nein ∧
    gruppenErfuellt true 1 2 = .offen ∧ gruppenErfuellt false 2 0 = .offen := by decide

/-- § 11 Abs 1 Satz 5 FHG: Ist `zugeteilt` die aliquote Zahl der Plätze einer Gruppe mit `gruppe` von `gesamt` Bewerbungen? `none` ohne
    Bewerbungen oder bei unmöglicher Gruppe.

    @key p11/abs1/satz5 -/
def aliquot (plaetze gruppe gesamt zugeteilt : Nat) : Option Wertung :=
  if gesamt == 0 || decide (gesamt < gruppe) then none
  else
    let unten := plaetze * gruppe / gesamt
    let ganz := plaetze * gruppe % gesamt == 0
    some <|
      if zugeteilt == unten then (if ganz then .ja else .offen)
      else if !ganz && zugeteilt == unten + 1 then .offen
      else .nein

/-- Geht die Rechnung auf, gilt genau eine Zahl; sonst Ab- oder Aufrunden. -/
theorem fhg_aliquot_beispiele :
    aliquot 30 20 60 10 = some .ja ∧ aliquot 30 20 60 11 = some .nein ∧ aliquot 30 20 60 9 = some .nein ∧
    aliquot 30 10 70 4 = some .offen ∧ aliquot 30 10 70 5 = some .offen ∧ aliquot 30 10 70 6 = some .nein ∧
    aliquot 30 10 70 3 = some .nein ∧ aliquot 30 70 60 1 = none ∧ aliquot 30 0 0 0 = none := by decide

/-- § 11 Abs 2 FHG: Gebühren für das Verfahren sind unzulässig; zulässig ist nur, nichts zu verlangen.

    @key p11/abs2 -/
def gebuehrZulaessig (cent : Nat) : Bool := cent == 0

/-- Entfaltet die Definition. -/
theorem gebuehr_nur_null (c : Nat) : gebuehrZulaessig c = true ↔ c = 0 := by
  simp [gebuehrZulaessig]

example : gebuehrZulaessig 1 = false ∧ gebuehrZulaessig 0 = true := by decide

/-- § 11 Abs 3 FHG: Besteht das Recht auf Einsicht, wenn sie am Tag `verlangt` zu `unterlagen` verlangt wird? Fragen zur persönlichen Eignung
    sind ausgenommen. `none` vor 2021 oder wenn vor der Bekanntgabe verlangt wird.

    @key p11/abs3 -/
def einsicht (persoenlicheEignung : Bool) (bekanntgabe verlangt : Datum) : Option Wertung :=
  if bekanntgabe.lt abJaenner2021 || verlangt.lt bekanntgabe then none
  else some <|
    if persoenlicheEignung then .nein
    else
      let rechnerisch := bekanntgabe.plusMonate 3
      if verlangt.le rechnerisch then .ja
      else if verlangt.toTag ≤ (AustrianLawLean.Grundlagen.Fristende.endeAvgOderArt5 rechnerisch).spaet then .offen
      else .nein

/-- Die Frist beidseitig: Bekanntgabe am 15. März 2026, Ende 15. Juni 2026 (Montag); Bekanntgabe am 14. März 2026, Ende am Sonntag 14. Juni. -/
theorem fhg_einsicht_grenze :
    einsicht false ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = some .ja ∧ einsicht false ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = some .nein ∧
    einsicht false ⟨2026, 3, 14⟩ ⟨2026, 6, 14⟩ = some .ja ∧ einsicht false ⟨2026, 3, 14⟩ ⟨2026, 6, 15⟩ = some .offen ∧
    einsicht false ⟨2026, 3, 14⟩ ⟨2026, 6, 16⟩ = some .nein ∧ einsicht false ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = none ∧
    einsicht false ⟨2020, 12, 31⟩ ⟨2021, 1, 15⟩ = none := by decide +kernel

/-- Fragen zur persönlichen Eignung bleiben an jedem Tag ausgenommen. -/
theorem persoenliche_eignung_nie (b v : Datum) : einsicht true b v = some .nein ∨ einsicht true b v = none := by
  unfold einsicht
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

example : einsicht true ⟨2026, 3, 15⟩ ⟨2026, 3, 20⟩ = some .nein := by decide +kernel

/-- § 13a Z 3 FHG: Wird eine Prüfung mit Mitteln der elektronischen Kommunikation bei technischen Problemen abgebrochen und nicht angerechnet?
    Ohne Verschulden ja; bei Verschulden oder ohne technisches Problem sagt Z 3 nichts (`none`).

    @key p13a/z3 -/
def nichtAnrechnen (technischesProblem verschulden : Bool) (stichtag : Datum) : Option Bool :=
  if stichtag.lt abOktober2021 || verschulden || !technischesProblem then none else some true

theorem abbruch_ohne_verschulden :
    nichtAnrechnen true false ⟨2026, 1, 1⟩ = some true ∧ nichtAnrechnen false false ⟨2026, 1, 1⟩ = none ∧
    nichtAnrechnen true true ⟨2026, 1, 1⟩ = none ∧ nichtAnrechnen true false ⟨2021, 9, 30⟩ = none := by decide

/-- § 13a Z 1 FHG: Sind die Gerätestandards rechtzeitig bekanntgegeben (vor dem Beginn des Semesters)? `none` für ein Semester, das
    vor dem 1. Oktober 2021 begann.

    @key p13a/z1 -/
def standardsRechtzeitig (bekanntgabe semesterbeginn : Datum) : Option Bool :=
  if semesterbeginn.lt abOktober2021 then none else some (bekanntgabe.lt semesterbeginn)

example : standardsRechtzeitig ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ = some true ∧ standardsRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = some false ∧
    standardsRechtzeitig ⟨2021, 9, 1⟩ ⟨2021, 10, 1⟩ = some true ∧ standardsRechtzeitig ⟨2021, 9, 1⟩ ⟨2021, 9, 30⟩ = none := by decide

end AustrianLawLean.FHG.Aufnahme
