import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Jagdgesetz 2000: Jagdeinrichtungen, Fütterungsanlagen und Sperren (§§ 63, 70)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026, abgerufen am 31. Dezember 2026. Kärntner Jagdgesetz 2000,
Gesetzesnummer 20000013. Dokumentnummern: § 63 (`LKT40020206`), § 70 (`LKT40020210`), beide seit 18. März 2025. Frühere Fassungen:
§ 63 (`LKT40012051`, 1. März 2018 bis 17. März 2025): Abs 1, 5, 6 und 7 wie heute; Abs 4 verweist auf ein älteres Landesgesetz. § 70
(`LKT40004250`, bis 17. März 2025): In Abs 1 Satz 2 genügten nur „die besonderen Umstände“; seither auch das Erfordernis der Winterruhe.

## Geltungsbeginn

§ 63 wird erst ab dem 1. März 2018 beantwortet (früher `none`), § 70 ab dem 6. Mai 2000. Übergangsrecht (Anlage 1): Beim
Inkrafttreten der Novelle LGBl. Nr. 13/2018 bestehende Rehwild- und Muffelwildfütterungsanlagen, die § 63 Abs 5 Z 1 und 2 widersprechen,
waren binnen eines Jahres zu ändern oder zu beseitigen (`bestandsanlageFrist`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 63 Abs 1 Satz 2:** „Zur Errichtung einer Rotwildfütterungsanlage ist ferner die schriftliche Zustimmung der Eigentümer der Grundstücke
  und der Jagdausübungsberechtigten von Jagdgebieten, die jeweils innerhalb eines Umkreises von 2,8 km um die Anlage gelegen sind,
  erforderlich.“
* **§ 63 Abs 7 Satz 1:** „[…] ist Unbefugten das Betreten eines Bereiches im Umkreis von 400 m um eine beschickte Rotwildfütterungsanlage
  untersagt.“
* **§ 70 Abs 1 Satz 4:** „Soll die Sperre länger als eine Woche dauern oder mehr als zwanzig Hektar zusammenhängender Fläche umfassen oder für
  die Festlegung eines Wildschutzgebietes (Abs. 1b) dienen, so darf sie nur durch die Bezirksverwaltungsbehörde verfügt werden.“
* **§ 70 Abs 1a Satz 2:** „Bei der Festlegung einer Sperre, die für die Festlegung eines Wildschutzgebietes dient, darf ein Ausmaß von 10 v. H.
  der Fläche des Jagdgebietes nicht überschritten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Diese Stichtage gelten für die Funktionen, die ein Datum nehmen; die übrigen prüfen keinen Stichtag.

## Rechtsprechung

Abgefragt am 2. 1. 2027: „JagdG Krnt 2000 §63“ 1 Rechtssatz des VwGH (2005/03/0139, Zuständigkeit bei § 71; keine Rechtsfolge hier) und
Entscheidungen des LVwG (nicht ausgewertet außer den Überschriften); „JagdG Krnt 2000 §70“ 11 Rechtssätze des VwGH.
* **VwGH Ra 2016/03/0074** (13. 9. 2016, ECLI:AT:VWGH:2016:RA2016030074.L02): Eine Sperre ist nur im unumgänglich notwendigen Ausmaß
  zulässig; gesperrte Flächen dürfen außer vom Personenkreis des Abs 2 nur auf den Wegen betreten werden.
* **VwGH Ro 2019/03/0025** (16. 11. 2021, ECLI:AT:VWGH:2021:RO2019030025.J02): Wildschutzgebiete sind besondere, einer Sperre unterliegende
  Gebiete. Die Hinweistafeln kennzeichnen nur (`RO2019030025.J07`); das Betretungsverbot hängt nicht an ihnen.

## Befunde

* **Selbst sperren nur im Kleinen (`selbst_nie_bei_nurBehoerde`):** Über eine Woche, über 20 Hektar, für ein Wildschutzgebiet oder bei
  Verlängerung und Wiederholung darf nur die Behörde sperren.
* **Die 400 Meter gelten nur bei beschickter Anlage und abseits der Wege (`fuetterung_betreten`).**

## Nicht modelliert

* § 63 Abs 3 und 4 (Überlassung an den Nachfolger, Entschädigung); § 70 Abs 3 (Tafeln) und die Anhörungen.
* Die Zahl der Tage einer Sperre ist Eingabe; ob eine Sperre „unbedingt erforderlich“ ist, bleibt beim Aufrufer. Die Straftatbestände zu
  diesen Paragraphen (§ 98) sind nicht modelliert. Die Kärntner Hundehaltungs- und Wildschutzverordnung ist nicht gelesen; ob sie hierher reicht, ist offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63 und 70 Kärntner Jagdgesetz 2000: Zustimmung für Jagdeinrichtungen, Rotwildfütterung (2,8 km, 400 m, acht Wochen), Jagdsperren | `selbst_nie_bei_nurBehoerde`, `fuetterung_betreten`

namespace AustrianLawLean.KtnJG.Sperren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist)

/-- Beginn der ältesten abgebildeten Fassung des § 63. -/
def geltungsbeginnFuetterung : Datum := ⟨2018, 3, 1⟩

/-- Beginn der ältesten im RIS geführten Fassung des § 70. -/
def geltungsbeginnSperre : Datum := ⟨2000, 5, 6⟩

/-! ## Jagdeinrichtungen (§ 63 Abs 1 und 2) -/

/-- Art der Anlage. -/
inductive Anlage where
  | jagdhuette | jagdsteig | wildzaun | hochstandOderHochsitz | fuetterungsanlage | anlageNachParagraf3 | sonstige
  deriving DecidableEq, Repr

/-- § 63 Abs 2: Kann die Zustimmung durch die Zumutbarkeitsfeststellung ersetzt werden?
    @key 20000013/p63/abs2 -/
def ersetzbar (a : Anlage) : Bool :=
  match a with
  | .wildzaun | .fuetterungsanlage | .hochstandOderHochsitz | .anlageNachParagraf3 => true
  | _ => false

/-- § 63 Abs 1 Satz 1 mit Abs 2: Fehlt es am Grundeigentum (weder schriftliche Zustimmung noch ersetzende Feststellung)?
    `true` heißt nur: dieses Erfordernis steht nicht entgegen.
    @key 20000013/p63/abs1/satz1 -/
def grundEigentuemerPasst (a : Anlage) (schriftlich zumutbarFestgestellt : Bool) : Bool :=
  schriftlich || (ersetzbar a && zumutbarFestgestellt)

theorem huette_braucht_zustimmung (z : Bool) : grundEigentuemerPasst .jagdhuette false z = false := by cases z <;> rfl

example : grundEigentuemerPasst .jagdhuette false true = false := huette_braucht_zustimmung true

theorem hochsitz_ersetzbar :
    grundEigentuemerPasst .hochstandOderHochsitz false true = true ∧ grundEigentuemerPasst .hochstandOderHochsitz false false = false ∧
      grundEigentuemerPasst .jagdsteig false true = false ∧ grundEigentuemerPasst .jagdsteig true false = true := by decide

/-- Ein betroffener Nachbar einer Rotwildfütterung: Abstand in Metern, schriftliche Zustimmung, ersetzende Feststellung. -/
structure Nachbar where
  abstandMeter : Nat
  zugestimmt : Bool
  zumutbarFestgestellt : Bool

/-- § 63 Abs 1 Satz 2 mit Abs 2 Satz 2: Haben alle Eigentümer und Jagdausübungsberechtigten im Umkreis von 2,8 km zugestimmt (oder ist die
    Zustimmung ersetzt)? 2800 m zählen noch zum Umkreis.
    @key 20000013/p63/abs1/satz2 -/
def nachbarnPassen (n : List Nachbar) : Bool :=
  n.all (fun x => decide (2800 < x.abstandMeter) || x.zugestimmt || x.zumutbarFestgestellt)

theorem ktnjg_umkreis_grenze :
    nachbarnPassen [⟨2800, false, false⟩] = false ∧ nachbarnPassen [⟨2801, false, false⟩] = true ∧
      nachbarnPassen [⟨100, true, false⟩, ⟨200, false, true⟩] = true ∧ nachbarnPassen [⟨100, true, false⟩, ⟨200, false, false⟩] = false := by
  decide

/-- § 63 Abs 1 Satz 3: Einsprünge sind verboten: eine Vorrichtung, die das Einwechseln ermöglicht und das Auswechseln hindert.
    @key 20000013/p63/abs1/satz3 -/
def einsprungVerboten (laesstHinein hindertHinaus : Bool) : Bool := laesstHinein && hindertHinaus

theorem einsprung_beispiele : einsprungVerboten true true = true ∧ einsprungVerboten true false = false := by decide

/-! ## Anzeige einer Fütterungsanlage (§ 63 Abs 5 und 6) -/

/-- Für welches Wild gefüttert wird. -/
inductive Wild where
  | rehwild | muffelwild | rotwild | anderes
  deriving DecidableEq, Repr

/-- § 63 Abs 5 Satz 2: Untersagungspflicht (Widerspruch zu Raumplan oder Richtlinien, oder drohende Waldgefährdung bzw. verstärkte Schäden).
    @key 20000013/p63/abs5/satz2
    @key 20000013/p63/abs5/z1
    @key 20000013/p63/abs5/z2 -/
def untersagungPflicht (widersprichtPlanOderRichtlinien waldGefaehrdungOderSchaden : Wertung) : Wertung :=
  oder widersprichtPlanOderRichtlinien waldGefaehrdungOderSchaden

theorem ktnjg_untersagung_beispiele :
    untersagungPflicht ja offen = ja ∧ untersagungPflicht nein nein = nein ∧ untersagungPflicht nein offen = offen := by decide

/-- Ergebnis zum Baubeginn einer Anlage. -/
inductive Beginn where
  | ja | nein | offen
  /-- § 63 Abs 5 verlangt für dieses Wild keine Anzeige. -/
  | keineAnzeigeNoetig
  deriving DecidableEq, Repr

/-- § 63 Abs 5 Satz 1 und Schlussteil: Darf am Tag `tag` mit der Errichtung begonnen werden, was das Anzeigeverfahren betrifft? Acht Wochen
    nach Einlangen der vollständigen Anzeige ohne Untersagung oder frühere Feststellung des Bezirksjägermeisters; die Zustimmungen nach Abs 1
    und 2 (`zustimmungen`) bleiben daneben nötig. Eine Untersagung nach schon ergangener Feststellung lässt die Frage `offen`
    (Lesart). `none` vor dem 1. März 2018.
    @key 20000013/p63/abs5/satz1
    @key 20000013/p63/abs5/s1 -/
def beginn (w : Wild) (eingelangt : Datum) (vollstaendig : Wertung) (untersagt freigestellt : Option Datum) (zustimmungen : Bool)
    (tag : Datum) : Option Beginn :=
  if Datum.lt eingelangt geltungsbeginnFuetterung then none
  else if w = .anderes then some .keineAnzeigeNoetig
  else
    let frist (d : Datum) := behoerdenfrist eingelangt (Datum.plusTage eingelangt 56) d
    let durchBescheid : Wertung :=
      match freigestellt with
      | none => nein
      | some f => if Datum.lt tag f then nein else frist f
    let erteilt := oder durchBescheid (nicht (frist tag))
    let nachUntersagung : Wertung :=
      match untersagt with
      | none => erteilt
      | some u => if Datum.lt tag u then erteilt
        else if (freigestellt.map (Datum.lt · u)).getD false && durchBescheid = ja then offen
        else if frist u = ja then nein else und erteilt offen
    some (match und (ofBool zustimmungen) (und vollstaendig nachUntersagung) with
      | .ja => .ja
      | .nein => .nein
      | .offen => .offen)

/-- Anzeige am Montag, 4. Jänner 2027: am 1. März 2027 noch nicht, am 2. März schon; ohne die Zustimmungen nie. -/
theorem ktnjg_beginn_grenze :
    beginn .rotwild ⟨2027, 1, 4⟩ ja none none true ⟨2027, 3, 1⟩ = some .nein ∧
      beginn .rotwild ⟨2027, 1, 4⟩ ja none none true ⟨2027, 3, 2⟩ = some .ja ∧
      beginn .rotwild ⟨2027, 1, 4⟩ ja none none false ⟨2027, 3, 2⟩ = some .nein ∧
      beginn .rehwild ⟨2027, 1, 4⟩ ja (some ⟨2027, 2, 1⟩) none true ⟨2027, 3, 2⟩ = some .nein ∧
      beginn .muffelwild ⟨2027, 1, 4⟩ ja none (some ⟨2027, 2, 1⟩) true ⟨2027, 2, 1⟩ = some .ja ∧
      beginn .anderes ⟨2027, 1, 4⟩ nein none none false ⟨2027, 1, 5⟩ = some .keineAnzeigeNoetig ∧
      beginn .rotwild ⟨2018, 2, 28⟩ ja none none true ⟨2027, 1, 5⟩ = none := by decide +kernel

/-- § 63 Abs 6: Hat der Bezirksjägermeister die Beseitigung aufzutragen?
    @key 20000013/p63/abs6 -/
def beseitigungPflicht (w : Wild) (vorWirksamkeitOderAbweichend : Bool) (nachtraeglichGrund : Wertung) : Wertung :=
  if w = .anderes then nein else oder (ofBool vorWirksamkeitOderAbweichend) nachtraeglichGrund

theorem ktnjg_beseitigung_beispiele :
    beseitigungPflicht .rotwild true nein = ja ∧ beseitigungPflicht .rehwild false offen = offen ∧
      beseitigungPflicht .muffelwild false nein = nein ∧ beseitigungPflicht .anderes true ja = nein := by decide

/-- Übergangsrecht zu LGBl. Nr. 13/2018: letzter Tag, um eine widersprechende Reh- oder Muffelwildfütterung anzupassen oder zu beseitigen
    (ein Jahr ab dem 1. März 2018). -/
def bestandsanlageFrist : Datum := ⟨2019, 3, 1⟩

theorem bestandsfrist_ein_jahr : Datum.plusJahre geltungsbeginnFuetterung 1 = bestandsanlageFrist := by decide +kernel

/-! ## Betretungsverbot (§ 63 Abs 7) -/

/-- § 63 Abs 7 Satz 1: Ist das Betreten untersagt? Im Umkreis von 400 m (einschließlich) um eine beschickte Rotwildfütterungsanlage, für
    Unbefugte, abseits der zur allgemeinen Benützung bestimmten Wege, Pisten, Routen und Loipen. `none` vor dem 1. März 2018.
    @key 20000013/p63/abs7/satz1 -/
def betretenUntersagt (tag : Datum) (abstandMeter : Nat) (rotwildanlage beschickt unbefugt aufAllgemeinemWeg : Bool) : Option Bool :=
  if Datum.lt tag geltungsbeginnFuetterung then none
  else some (rotwildanlage && beschickt && unbefugt && !aufAllgemeinemWeg && decide (abstandMeter ≤ 400))

theorem fuetterung_betreten :
    betretenUntersagt ⟨2027, 1, 10⟩ 400 true true true false = some true ∧
      betretenUntersagt ⟨2027, 1, 10⟩ 401 true true true false = some false ∧
      betretenUntersagt ⟨2027, 1, 10⟩ 50 true false true false = some false ∧
      betretenUntersagt ⟨2027, 1, 10⟩ 50 true true true true = some false ∧
      betretenUntersagt ⟨2027, 1, 10⟩ 50 true true false false = some false ∧
      betretenUntersagt ⟨2027, 1, 10⟩ 50 false true true false = some false := by decide +kernel

/-! ## Sperren (§ 70) -/

/-- Eine geplante Sperre. -/
structure Sperre where
  /-- Dauer in Tagen. -/
  tage : Nat
  /-- Zusammenhängende Fläche in Quadratmetern. -/
  quadratmeter : Nat
  wildschutzgebiet : Bool
  /-- Verlängerung oder Wiederholung im selben Jagdjahr. -/
  verlaengerungOderWiederholung : Bool

/-- § 70 Abs 1 Satz 4 und 5: Darf nur die Bezirksverwaltungsbehörde sperren? Länger als sieben Tage, mehr als 20 ha, Wildschutzgebiet,
    Verlängerung oder Wiederholung.
    @key 20000013/p70/abs1/satz4
    @key 20000013/p70/abs1/satz5 -/
def nurBehoerde (s : Sperre) : Bool :=
  decide (7 < s.tage) || decide (200000 < s.quadratmeter) || s.wildschutzgebiet || s.verlaengerungOderWiederholung

/-- Muster: eine Woche auf genau 20 Hektar. -/
def musterSperre : Sperre := { tage := 7, quadratmeter := 200000, wildschutzgebiet := false, verlaengerungOderWiederholung := false }

theorem ktnjg_schwellen :
    nurBehoerde musterSperre = false ∧ nurBehoerde { musterSperre with tage := 8 } = true ∧
      nurBehoerde { musterSperre with quadratmeter := 200001 } = true ∧ nurBehoerde { musterSperre with wildschutzgebiet := true } = true ∧
      nurBehoerde { musterSperre with verlaengerungOderWiederholung := true } = true := by decide

/-- Anlass einer Sperre durch den Jagdausübungsberechtigten. Vorausgesetzt ist, dass die außerordentlichen Gründe bzw. Verhältnisse vorliegen
    und die Sperre auf das unbedingt erforderliche Ausmaß beschränkt bleibt. -/
inductive Anlass where
  /-- Abschüsse aus außerordentlichen Gründen; `umstaendeBedingenSperre`: die besonderen Umstände, insbesondere Sicherheit (Satz 1). -/
  | abschuss (umstaendeBedingenSperre : Wertung)
  /-- Außerordentliche Verhältnisse gefährden eine Wildart (Satz 2). -/
  | bestandGefaehrdet (winterruhe sonstigeBesondereUmstaende : Wertung)

/-- § 70 Abs 1 Satz 1 und 2: Darf der Jagdausübungsberechtigte selbst sperren? Vor dem 18. März 2025 zählte bei der Gefährdung nur das
    Merkmal der besonderen Umstände. `none` vor dem 6. Mai 2000.
    @key 20000013/p70/abs1/satz1
    @key 20000013/p70/abs1/satz2 -/
def jagdberechtigterDarfSperren (tag : Datum) (s : Sperre) (a : Anlass) : Option Wertung :=
  if Datum.lt tag geltungsbeginnSperre then none
  else if nurBehoerde s then some nein
  else some (match a with
    | .abschuss w => w
    | .bestandGefaehrdet winter sonstige => if Datum.lt tag ⟨2025, 3, 18⟩ then sonstige else oder winter sonstige)

theorem selbst_nie_bei_nurBehoerde (tag : Datum) (s : Sperre) (a : Anlass) (h : nurBehoerde s = true) :
    jagdberechtigterDarfSperren tag s a ≠ some ja := by
  unfold jagdberechtigterDarfSperren
  simp only [h, ite_true]
  split <;> simp

example : jagdberechtigterDarfSperren ⟨2027, 1, 10⟩ { musterSperre with tage := 30 } (.abschuss ja) ≠ some ja :=
  selbst_nie_bei_nurBehoerde _ _ _ (by decide)

theorem winterruhe_seit_2025 :
    jagdberechtigterDarfSperren ⟨2025, 3, 17⟩ musterSperre (.bestandGefaehrdet ja nein) = some nein ∧
      jagdberechtigterDarfSperren ⟨2025, 3, 18⟩ musterSperre (.bestandGefaehrdet ja nein) = some ja ∧
      jagdberechtigterDarfSperren ⟨2027, 1, 10⟩ musterSperre (.abschuss offen) = some offen ∧
      jagdberechtigterDarfSperren ⟨2000, 5, 5⟩ musterSperre (.abschuss ja) = none := by decide +kernel

/-- § 70 Abs 1a: Steht einer Sperre, die nur die Behörde verfügen darf, ein Satz dieses Absatzes entgegen? Zustimmung des Grundeigentümers,
    keine unverhältnismäßige Einschränkung der Wegefreiheit (Wertung), beim Wildschutzgebiet höchstens 10 % des Jagdgebiets und Einklang mit
    dem Raumplan. `ja` heißt nur: Abs 1a hindert nicht.
    @key 20000013/p70/abs1a -/
def behoerdeNichtGehindert (grundZustimmung : Bool) (wegefreiheitUnverhaeltnismaessig : Wertung) (wildschutzgebiet : Bool)
    (schutzflaeche gebietsflaeche : Nat) (imEinklangMitRaumplan : Wertung) : Wertung :=
  und (ofBool grundZustimmung)
    (und (nicht wegefreiheitUnverhaeltnismaessig)
      (if wildschutzgebiet then und (ofBool (decide (10 * schutzflaeche ≤ gebietsflaeche))) imEinklangMitRaumplan else ja))

theorem zehn_prozent :
    behoerdeNichtGehindert true nein true 100 1000 ja = ja ∧ behoerdeNichtGehindert true nein true 101 1000 ja = nein ∧
      behoerdeNichtGehindert true nein false 101 1000 nein = ja ∧ behoerdeNichtGehindert false nein false 1 1000 ja = nein ∧
      behoerdeNichtGehindert true offen false 1 1000 ja = offen ∧ behoerdeNichtGehindert true nein true 1 1000 nein = nein := by decide

/-- Wer ein gesperrtes Gebiet betritt. -/
inductive Person where
  | grundeigentuemer | nutzungsberechtigt | beauftragtVonDiesen | amtlich | jagdfremd | jagdlichBefugt
  deriving DecidableEq, Repr

/-- § 70 Abs 2: Untersagt die Sperre das Betreten? Nur jagdfremden Personen außer den genannten, und nur abseits der allgemeinen Wege,
    Pisten, Routen und Loipen. `none` vor dem 6. Mai 2000.
    @key 20000013/p70/abs2 -/
def sperreVerbietet (tag : Datum) (p : Person) (aufAllgemeinemWeg : Bool) : Option Bool :=
  if Datum.lt tag geltungsbeginnSperre then none
  else some (decide (p = .jagdfremd) && !aufAllgemeinemWeg)

theorem sperre_wege :
    sperreVerbietet ⟨2027, 1, 10⟩ .jagdfremd false = some true ∧ sperreVerbietet ⟨2027, 1, 10⟩ .jagdfremd true = some false ∧
      sperreVerbietet ⟨2027, 1, 10⟩ .grundeigentuemer false = some false ∧ sperreVerbietet ⟨2027, 1, 10⟩ .amtlich false = some false := by
  decide +kernel

/-- § 70 Abs 1b Satz 2: Darf in einem Wildschutzgebiet dieses Stück erlegt oder gefangen werden, was diesen Satz betrifft?
    @key 20000013/p70/abs1b/satz2 -/
def imSchutzgebietNichtGehindert (verletztMitQualenOderSiechtum krank seuchenverdaechtig : Bool) : Bool :=
  verletztMitQualenOderSiechtum || krank || seuchenverdaechtig

theorem ktnjg_schutzgebiet_beispiele :
    imSchutzgebietNichtGehindert false false false = false ∧ imSchutzgebietNichtGehindert true false false = true ∧
      imSchutzgebietNichtGehindert false true false = true ∧ imSchutzgebietNichtGehindert false false true = true := by decide

/-! ## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p63/abs3: Überlassung an den Jagdnachfolger, angemessene Entschädigung.
* @nicht-modelliert 20000013/p63/abs4: Verweis auf das Entschädigungsverfahren.
* @nicht-modelliert 20000013/p63/abs7/satz2: Verweis auf die Tafeln nach § 70 Abs 3.
* @nicht-modelliert 20000013/p70/abs1/satz3: Anzeige der Sperre und Aufhebung durch die Behörde.
* @nicht-modelliert 20000013/p70/abs1/satz6: Anhörungen.
* @nicht-modelliert 20000013/p70/abs1b/satz1: Begriff des Wildschutzgebiets.
* @nicht-modelliert 20000013/p70/abs3: Hinweistafeln.
-/

end AustrianLawLean.KtnJG.Sperren
