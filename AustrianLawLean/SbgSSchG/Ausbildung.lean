import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Schischulgesetz: Zulassung zu Ausbildung und Prüfungen, Bezeichnungen (§§ 17, 18, 18a, 20 Abs 2, 27 Abs 1)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 17
(`LSB40015422`) (ab 31. 12. 2013), § 18 (`LSB12013342`) (ab 1. 10. 1998), § 18a (`LSB40015437`) (ab 31. 12. 2013), § 20
(`LSB40021512`), verwiesen § 19 (`LSB40021511`) (ab 1. 12. 2018), § 27 (`LSB40021514`) (ab 1. 12. 2018).

* **§ 17 Abs 1a SSchG:** „Voraussetzung für die Zulassung zur Landesschilehrer-Anwärterprüfung ist die Vollendung des 16. Lebensjahres.“
* **§ 17 Abs 2 SSchG:** Verlangt ist „einer nach Ablegung der Landesschilehrer-Anwärterprüfung mindestens 24 Arbeitstage dauernden Tätigkeit als Lehrkraft in einer Schischule“.
* **§ 18 Abs 1 SSchG:** „Voraussetzung für die Zulassung zur Ausbildung zum Staatlich geprüften Schilehrer ist der Nachweis der Ablegung der Landesschilehrer-Prüfung, die Vollendung des 18. Lebensjahres und die erfolgreiche Ablegung einer Aufnahmeprüfung.“
* **§ 18 Abs 3 SSchG:** „Bis zu vier Monate der geforderten Lehrtätigkeit können bei Nachweis einer entsprechenden Praxis vor dem Eintritt in den Ausbildungslehrgang nachgesehen werden.“
* **§ 20 Abs 2 SSchG:** „Eine Voraussetzung für die Zulassung zur Unternehmerprüfung ist neben dem Besuch des Ausbildungslehrganges jedenfalls die Ablegung der übrigen für die jeweilige angestrebte Bewilligung erforderlichen Prüfungen.“

## Geltungsbeginn

Die Funktionen geben für einen Tag vor dem 31. Dezember 2013 (§§ 17, 18a), 1. Jänner 2000 (§ 18; die Fassung gilt seit
1998, die Tageszählung des Modells beginnt 2000) bzw. 1. Dezember 2018 (§§ 20, 27) `none` aus. Vor 2014 kannte § 17 kein
Mindestalter für die Anwärterprüfung und verlangte die Tätigkeit in einer Salzburger Schischule.

## Rechtsprechung

Abfrage im RIS am 26. Dezember 2026 (Normsuche ‚SchischulG Slbg‘: VwGH 29 Rechtssätze, Justiz und VfGH keine; die
Entscheidungen des VfGH zum Gesetz von 1989 siehe `SbgSSchG.Begleiter`): zu den §§ 17 bis 20 und 27 keine Entscheidung.

## Befunde

* **Die Anwärterprüfung ab 16, die staatliche Ausbildung ab 18 (`sbg_schischul_alter_grenze`):** maßgeblich ist der Geburtstag.
* **Von den sechs Monaten Praxis sind mindestens zwei während der Ausbildung zu leisten (`sbg_praxis_mindestens_zwei`):**
  Nachgesehen werden höchstens vier, und nur bei Praxis davor.

## Nicht modelliert

* § 17 Abs 1, § 18 Abs 2 und 4, § 18a Abs 2 (Aufbau, Inhalt und Träger der Ausbildungen), § 18b (Snowboardlehrer).
* Die Verordnungen nach § 19 Abs 1 und § 20 Abs 1 (weitere Zulassungsvoraussetzungen: Wertung `verordnung`), § 19 Abs 3
  (Nachsicht für Nationalmannschaft und Sportlehrer), § 21a (Anerkennung).
* § 20 Abs 3 und 4 (Prüfungskommission), § 27 Abs 2 bis 5 (Ausweise und Abzeichen).
* Die Ahndung unbefugter Bezeichnungen nach dem Salzburger Landes-Polizeistrafgesetz (§ 33 Abs 4).

@nicht-modelliert 10001085/p17/abs1: Aufbau der Ausbildung in zwei Teilen.
@nicht-modelliert 10001085/p18/abs3/satz1: Dauer der Ausbildung (zwei Jahre); keine eigene Rechtsfolge.
@nicht-modelliert 10001085/p18a/abs1/satz2: Abschluss durch die Schiführerprüfung; ihr Bestehen ist Eingabe (`Bewerber`).
@nicht-modelliert 10001085/p20/abs2/satz1: Zuständigkeit für die Lehrgänge zur Unternehmerprüfung.
@nicht-modelliert 10001085/p18/t1: Überschrift.
@nicht-modelliert 10001085/p18/abs2: Inhalt der Aufnahmeprüfung.
@nicht-modelliert 10001085/p18/abs4: Abschluss der Ausbildung durch Prüfung.
@nicht-modelliert 10001085/p18a/abs2: Träger der Ausbildung.
@nicht-modelliert 10001085/p20/abs1: Verordnungsermächtigung.
@nicht-modelliert 10001085/p20/abs3: Prüfungskommission.
@nicht-modelliert 10001085/p20/abs4: Prüfungstermine und Befangenheit der Prüfer.
@nicht-modelliert 10001085/p27/abs2: Lichtbildausweise und Mitführpflicht.
@nicht-modelliert 10001085/p27/abs3: entfallen (LGBl Nr 76/2018).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 18, 18a, 20 Abs 2, 27 Abs 1 Salzburger Schischulgesetz (Zulassung zu Ausbildung und Prüfungen, Bezeichnungen) | `sbg_schischul_alter_grenze`, `sbg_taetigkeit_grenze`, `sbg_praxis_mindestens_zwei`

namespace AustrianLawLean.SbgSSchG.Ausbildung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 17 Abs 1a: Ist das Alter für die Landesschilehrer-Anwärterprüfung erreicht? Weitere Voraussetzungen kann die
    Verordnung nach § 19 bestimmen. `none` vor dem 31. 12. 2013.

    @key 10001085/p17/abs1a -/
def alterAnwaerterpruefung (geburt stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none else some (Datum.vollendetAmAnfang geburt stichtag 16)

/-- § 17 Abs 2: Zulassung zur Landesschilehrer-Prüfung: Anwärterprüfung abgelegt und danach mindestens 24 Arbeitstage als
    Lehrkraft in einer Schischule. Die Bedingung ist notwendig; ob sie genügt, sagt die Verordnung (`verordnung`).

    @key 10001085/p17/abs2 -/
def zulassungLandesschilehrer (stichtag : Datum) (anwaerterpruefung : Bool) (arbeitstageDanach : Nat) (verordnung : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none
  else some (und (ofBool (anwaerterpruefung && 24 ≤ arbeitstageDanach)) verordnung)

/-- § 18 Abs 1: Zulassung zur Ausbildung zum Staatlich geprüften Schilehrer: Landesschilehrer-Prüfung, 18. Lebensjahr
    und Aufnahmeprüfung. `none` vor dem 1. 1. 2000.

    @key 10001085/p18/abs1 -/
def zulassungStaatlich (geburt stichtag : Datum) (landesschilehrerpruefung aufnahmepruefung : Bool) (verordnung : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2000, 1, 1⟩ then none
  else some (und (ofBool (landesschilehrerpruefung && aufnahmepruefung && Datum.vollendetAmAnfang geburt stichtag 18))
    verordnung)

/-- § 18 Abs 3: Ist die praktische Tätigkeit von sechs Monaten an einer inländischen Schischule erbracht? `waehrend`:
    Monate während der Ausbildung; `davor`: entsprechende Praxis vor dem Eintritt. Ohne Nachsicht zählen nur die Monate
    während der Ausbildung; bis zu vier Monate kann die Behörde oder Ausbildungsstelle nachsehen (`nachsicht`,
    ‚können‘). Ob nur so viel nachgesehen werden darf, wie davor geleistet wurde, sagt der Text nicht: Reicht die Vorpraxis
    rechnerisch nicht, ist eine Nachsicht `offen`; ohne jede Vorpraxis gibt es keine.

    @key 10001085/p18/abs3/satz2
    @key 10001085/p18/abs3/satz3 -/
def praxisErbracht (stichtag : Datum) (waehrend davor : Nat) (nachsicht : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2000, 1, 1⟩ then none
  else some (if 6 ≤ waehrend then ja
    else if waehrend < 2 || davor = 0 then nein
    else if 6 ≤ waehrend + davor then nachsicht
    else und nachsicht offen)

/-- § 18a Abs 1: Ist das Alter für die Schiführerausbildung erreicht? `none` vor dem 31. 12. 2013.

    @key 10001085/p18a/abs1/satz1 -/
def alterSchifuehrer (geburt stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none else some (Datum.vollendetAmAnfang geburt stichtag 18)

/-- § 20 Abs 2 Satz 2: Zulassung zur Unternehmerprüfung: Ausbildungslehrgang besucht und die übrigen für die angestrebte
    Bewilligung nötigen Prüfungen abgelegt. Notwendig, nicht hinreichend (`verordnung`). `none` vor dem 1. 12. 2018.

    @key 10001085/p20/abs2/satz2 -/
def zulassungUnternehmer (stichtag : Datum) (lehrgang uebrigePruefungen : Bool) (verordnung : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 12, 1⟩ then none else some (und (ofBool (lehrgang && uebrigePruefungen)) verordnung)

/-- § 27 Abs 1: Darf eine der Bezeichnungen (etwa ‚Landesschilehrer‘ oder ‚Schibegleiter‘) geführt werden? Mit
    bestandener einschlägiger Prüfung, mit Anerkennung nach § 21a Abs 4 oder nach bestandener Eignungsprüfung bzw.
    absolviertem Anpassungslehrgang nach § 21a Abs 3. `none` vor dem 1. 12. 2018.

    @key 10001085/p27/abs1 -/
def bezeichnungErlaubt (stichtag : Datum) (pruefung anerkannt eignungOderAnpassung : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 12, 1⟩ then none else some (pruefung || anerkannt || eignungOderAnpassung)

/-! ## Sätze und Beispiele -/

/-- Am Tag vor dem 16. bzw. 18. Geburtstag noch nicht, am Geburtstag schon. -/
theorem sbg_schischul_alter_grenze :
    alterAnwaerterpruefung ⟨2010, 3, 1⟩ ⟨2026, 2, 28⟩ = some false ∧
    alterAnwaerterpruefung ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    alterSchifuehrer ⟨2008, 3, 1⟩ ⟨2026, 2, 28⟩ = some false ∧ alterSchifuehrer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    zulassungStaatlich ⟨2008, 3, 1⟩ ⟨2026, 2, 28⟩ true true ja = some nein ∧
    zulassungStaatlich ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true true ja = some ja ∧
    zulassungStaatlich ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ false true ja = some nein ∧
    zulassungStaatlich ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false ja = some nein ∧
    zulassungStaatlich ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true true offen = some offen ∧
    zulassungStaatlich ⟨1980, 1, 1⟩ ⟨1999, 12, 31⟩ true true ja = none ∧
    alterAnwaerterpruefung ⟨1990, 1, 1⟩ ⟨2013, 12, 30⟩ = none ∧ alterSchifuehrer ⟨1990, 1, 1⟩ ⟨2013, 12, 30⟩ = none := by
  decide

/-- 23 Arbeitstage genügen nicht, 24 schon; ohne Anwärterprüfung nie. -/
theorem sbg_taetigkeit_grenze :
    zulassungLandesschilehrer ⟨2026, 1, 1⟩ true 23 ja = some nein ∧
    zulassungLandesschilehrer ⟨2026, 1, 1⟩ true 24 ja = some ja ∧
    zulassungLandesschilehrer ⟨2026, 1, 1⟩ false 40 ja = some nein ∧
    zulassungLandesschilehrer ⟨2026, 1, 1⟩ true 24 offen = some offen ∧
    zulassungLandesschilehrer ⟨2013, 12, 30⟩ true 24 ja = none ∧
    zulassungUnternehmer ⟨2026, 1, 1⟩ true true ja = some ja ∧
    zulassungUnternehmer ⟨2026, 1, 1⟩ false true ja = some nein ∧
    zulassungUnternehmer ⟨2026, 1, 1⟩ true false offen = some nein ∧
    zulassungUnternehmer ⟨2018, 11, 30⟩ true true ja = none := by
  decide

/-- Ohne mindestens zwei Monate während der Ausbildung ist die Praxis nie erbracht, gleich wie viel davor lag. -/
theorem sbg_praxis_mindestens_zwei (stichtag : Datum) (waehrend davor : Nat) (n w : Wertung) (h : waehrend < 2)
    (hw : praxisErbracht stichtag waehrend davor n = some w) : w = nein := by
  unfold praxisErbracht at hw
  have h1 : ¬ 6 ≤ waehrend := by omega
  simp only [h1, h, ite_false, decide_true, Bool.true_or, ite_true] at hw
  split at hw
  · exact absurd hw (by simp)
  · exact (Option.some.inj hw).symm

example : praxisErbracht ⟨2026, 1, 1⟩ 1 60 ja = some nein := by decide

/-- Sechs Monate während der Ausbildung reichen ohne Nachsicht; sonst braucht es die Nachsicht und genug Praxis davor. -/
theorem sbg_praxis_grenze :
    praxisErbracht ⟨2026, 1, 1⟩ 6 0 nein = some ja ∧ praxisErbracht ⟨2026, 1, 1⟩ 5 0 ja = some nein ∧
    praxisErbracht ⟨2026, 1, 1⟩ 5 1 ja = some ja ∧ praxisErbracht ⟨2026, 1, 1⟩ 2 4 ja = some ja ∧
    praxisErbracht ⟨2026, 1, 1⟩ 2 3 ja = some offen ∧
    praxisErbracht ⟨2026, 1, 1⟩ 2 3 nein = some nein ∧ praxisErbracht ⟨2026, 1, 1⟩ 2 0 ja = some nein ∧
    praxisErbracht ⟨2026, 1, 1⟩ 1 9 ja = some nein ∧ praxisErbracht ⟨2026, 1, 1⟩ 2 4 nein = some nein ∧
    praxisErbracht ⟨2026, 1, 1⟩ 2 4 offen = some offen ∧ praxisErbracht ⟨1999, 12, 31⟩ 6 0 ja = none := by
  decide

/-- Die Bezeichnung braucht eine der drei Grundlagen. -/
theorem sbg_bezeichnung :
    bezeichnungErlaubt ⟨2026, 1, 1⟩ false false false = some false ∧
    bezeichnungErlaubt ⟨2026, 1, 1⟩ true false false = some true ∧
    bezeichnungErlaubt ⟨2026, 1, 1⟩ false true false = some true ∧
    bezeichnungErlaubt ⟨2026, 1, 1⟩ false false true = some true ∧
    bezeichnungErlaubt ⟨2018, 11, 30⟩ true false false = none := by
  decide

end AustrianLawLean.SbgSSchG.Ausbildung
