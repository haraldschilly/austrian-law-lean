import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundespräsidentenwahl: Unterstützungserklärungen, Inhalt und Vertretung des Wahlvorschlags (§§ 7 und 8 BPräsWG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, § 7 (`NOR40250959`) und § 8 (`NOR40180735`) des Bundespräsidentenwahlgesetzes 1971 (Gesetzesnummer
10000494), abgerufen am 26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
Die Prüfung des Wahlvorschlags (Frist, Zahl, Kostenbeitrag, Wählbarkeit) steht in `BPraesWG/Wahlvorschlag.lean`.

* § 7 Abs 2: Die Unterstützungserklärung hat die Bestätigung der Gemeinde zu enthalten, dass die Person am Stichtag in
  der Wählerevidenz eingetragen und wahlberechtigt war. „Diese Bestätigung ist von der Gemeinde nur dann zu erteilen,
  wenn die in der Erklärung genannte Person vor der am Stichtag zur Führung der Wählerevidenz zuständigen
  Gemeindebehörde persönlich erscheint, ihre Identität durch ein mit Lichtbild ausgestattetes Identitätsdokument (zB
  Personalausweise, Pässe und Führerscheine) nachgewiesen hat, die Unterstützungserklärung die Angaben über Vornamen,
  Familiennamen, Geburtsdatum und Wohnort sowie den Namen des zu unterstützenden Wahlwerbers enthält und die
  eigenhändige Unterschrift der die Unterstützungserklärung abgebenden Person vor der Gemeindebehörde geleistet wurde.“
* § 7 Abs 4: „Ein im Ausland lebender Wahlberechtigter kann einen Wahlvorschlag unterstützen, in dem er bei einer
  österreichischen Vertretungsbehörde persönlich erscheint, seine Identität durch ein mit Lichtbild ausgestattetes
  Identitätsdokument (zB Personalausweise, Pässe und Führerscheine) nachweist und eine Auslands-Unterstützungserklärung,
  die eine Bestätigung gemäß Abs. 3 aufweist, eigenhändig unterschreibt.“
* § 7 Abs 5 Satz 1: „Für jede Wahl darf für eine Person nur einmal eine Bestätigung entweder auf einer
  Unterstützungserklärung oder auf einer Auslands-Unterstützungserklärung ausgestellt werden.“
* § 7 Abs 6: „Eine österreichische Vertretungsbehörde hat auf einer vollständig ausgefüllten und mit der Bestätigung
  einer Gemeinde nach Abs. 3 versehenen Auslands-Unterstützungserklärung gegebenenfalls zu bestätigen, daß der
  Unterstützungswillige die Unterstützungserklärung vor der Behörde eigenhändig unterschrieben hat.“
* § 7 Abs 7 Z 3: „die Bezeichnung eines zustellungsbevollmächtigten Vertreters, der die Voraussetzungen des § 41 NRWO
  erfüllt und ermächtigt ist, die Unterzeichner des Wahlvorschlages zu vertreten, sowie zumindest zweier
  Stellvertreter, die ebenfalls die Voraussetzungen des § 41 NRWO erfüllen.“
* § 7 Abs 8 Satz 2: „Sind sie Unterstützer des Wahlvorschlages, so entfallen diese Bestätigungen.“
* § 8 Abs 2: „Ist der zustellungsbevollmächtigte Vertreter an der Ausübung seiner Tätigkeit gehindert, so gelten die im
  Wahlvorschlag genannten Stellvertreter in der Reihenfolge ihrer Nominierung als zustellungsbevollmächtigte Vertreter.“
* § 8 Abs 4: „Wenn ein Wahlwerber nach dem im § 7 Abs. 1 erster Satz genannten Zeitpunkt stirbt, ist die Wahl zu
  verschieben.“ Weiter: „Ein neuer Wahlvorschlag kann nur vom zustellungsbevollmächtigten Vertreter des
  Wahlvorschlages, mit dem der verstorbene Wahlwerber unterstützt wurde, oder von einem seiner Stellvertreter vorgelegt
  werden. Auch der neue Wahlvorschlag muß von mindestens 6 000 Wahlberechtigten unterstützt sein.“
* § 8 Abs 5: „Verzichtet der Wahlwerber oder verliert er die Wählbarkeit, so kann der zustellungsbevollmächtigte
  Vertreter den Wahlvorschlag spätestens am vierunddreißigsten Tag vor dem Wahltag durch Nennung eines anderen
  Wahlwerbers ergänzen.“

## Geltungsbeginn

§ 28 Abs 16: § 7 Abs 2 und 7 in der Fassung BGBl. I Nr. 7/2023 treten mit 1. Jänner 2024 in Kraft; § 8 Abs 1 mit
1. Jänner 2017 (Abs 10). `bestaetigung` antwortet für Tage vor dem 1. Jänner 2024 nicht (`none`): In der Vorfassung
(`NOR40245545`) genügte statt der Unterschrift vor der Gemeindebehörde auch eine gerichtlich oder notariell beglaubigte,
und § 7 Abs 7 Z 1 verlangte den Wohnort statt der Adresse. Die Abs 3 bis 6 und § 8 rechnen die übrigen Funktionen ohne
Datum nach dem geltenden Text; `fehlendeZiffern` nimmt die Angaben der Z 1 als eine Tatsache.

## Rechtsprechung

Abgefragt (26. 12. 2026) mit `ris.py judikatur "BundespräsidentenwahlG 1971 §7"` und `§8`, VfGH (13 und 7
Rechtssätze) und VwGH (keine).

* **VfGH 14. 11. 2022, WI9/2022** (ECLI:AT:VFGH:2022:WI9.2022), ergangen zur Fassung vor dem 1. Jänner 2024; die
  geltende Fassung hat „am Stichtag“ bei der zuständigen Gemeindebehörde eingefügt. § 7 Abs 2 schreibt nicht vor, wann (ab der
  Ausschreibung) Unterstützungswillige vor der Gemeindebehörde erscheinen; das Gesetz legt nur den Tag fest, an dem die
  Bestätigung frühestens erteilt werden darf, nämlich den Stichtag. Die Anwesenheit bei der Bestätigung ist nicht
  Pflicht. Die Unterschrift vor dem Stichtag begegnet keinen verfassungsrechtlichen Bedenken (`erscheinen_vor_stichtag`).

## Befunde

* `erscheinen_vor_stichtag`: Unterschreiben kann man schon vor dem Stichtag; die Gemeinde bestätigt erst ab dem
  Stichtag (VfGH WI9/2022 zur Fassung vor 2024; die Übertragung auf den geltenden Text ist eine **Anwendung**).
* `doppelt_zaehlt_nie_mehr`: Zwei Erklärungen derselben Person zählen nur einmal (§ 7 Abs 5).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 8 Abs 4 lässt für den neuen Wahlvorschlag die Unterstützung der Personen zu, die den ursprünglichen unterstützt
  haben. § 7 Abs 5 erlaubt je Person und Wahl nur eine Bestätigung. Ob für die neue Unterstützung eine neue Bestätigung
  ausgestellt werden darf oder die alte Erklärung weiter zählt, sagt der Text nicht; das Modell rechnet es nicht.

## Nicht modelliert

* § 7 Abs 1 (Frist, Zahl) und Abs 9 (Kostenbeitrag): `BPraesWG/Wahlvorschlag.lean`.
* Die Muster der Anlagen 1 und 7, die Zurverfügungstellung der Drucksorten (Abs 2 Satz 3 und 4) und die Löschung der
  Vermerke (Abs 5 Satz 2).
* § 41 NRWO (Wählbarkeit der Vertreter) als Tatsache.
* § 8 Abs 1 (Prüfung durch die Bundeswahlbehörde), Abs 3: `BPraesWG/Wahlvorschlag.lean`.
-/

-- Modultabelle: §§ 7 Abs 2 bis 8 und 8 Abs 2, 4, 5 BPräsWG (Unterstützungserklärung, Vertreter, Ergänzung) | `erscheinen_vor_stichtag`, `doppelt_zaehlt_nie_mehr`

namespace AustrianLawLean.BPraesWG.Unterstuetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Unterstützung im Inland (§ 7 Abs 2 und 5) -/

/-- Tatsachen über eine Unterstützungserklärung vor der Gemeindebehörde. Pflichtfelder. -/
structure Inland where
  /-- persönlich vor der Gemeindebehörde erschienen -/
  persoenlich : Bool
  /-- die am Stichtag zur Führung der Wählerevidenz zuständige Gemeinde -/
  zustaendig : Bool
  /-- Identität durch ein Dokument mit Lichtbild nachgewiesen -/
  lichtbildausweis : Bool
  /-- Vorname, Familienname, Geburtsdatum, Wohnort und Name des Wahlwerbers angegeben -/
  angaben : Bool
  /-- eigenhändig vor der Behörde unterschrieben -/
  unterschriftVorBehoerde : Bool
  /-- am Stichtag in der Wählerevidenz eingetragen und wahlberechtigt -/
  wahlberechtigt : Bool
  /-- für diese Wahl wurde schon eine Bestätigung ausgestellt (Abs 5) -/
  schonBestaetigt : Bool

/-- § 7 Abs 2 und 5: Darf die Gemeinde die Bestätigung erteilen? -/
def voraussetzungen (u : Inland) : Bool :=
  u.persoenlich && u.zustaendig && u.lichtbildausweis && u.angaben && u.unterschriftVorBehoerde && u.wahlberechtigt &&
  !u.schonBestaetigt

/-- § 7 Abs 2: Darf die Gemeinde am Tag `heute` bestätigen? Frühestens am Stichtag (VfGH WI9/2022); vor dem
    1. Jänner 2024 keine Antwort. -/
def bestaetigung (stichtag heute : Datum) (u : Inland) : Option Bool :=
  if heute.lt ⟨2024, 1, 1⟩ then none else some (voraussetzungen u && stichtag.le heute)

/-- Darf die Person am Tag `tag` erscheinen und unterschreiben? Ab der Ausschreibung (VfGH WI9/2022: der Zeitpunkt ist
    nicht vorgeschrieben, auch vor dem Stichtag); vor der Ausschreibung ist `offen`, der Rechtssatz spricht nur vom
    Zeitraum ab der Ausschreibung. Über die Rechtzeitigkeit für den Wahlvorschlag (§ 7 Abs 1) sagt das nichts. -/
def unterschreibenAm (ausschreibung tag : Datum) : Wertung := if ausschreibung.le tag then .ja else .offen

/-- **Rechtsprechungssatz (VfGH WI9/2022, ECLI:AT:VFGH:2022:WI9.2022, zur Fassung vor 2024; hier auf den geltenden Text
    angewandt):** Zwischen Ausschreibung und Stichtag kann man
    unterschreiben, die Gemeinde bestätigt aber noch nicht. -/
theorem erscheinen_vor_stichtag (a s t : Datum) (u : Inland) (h : a.le t = true) (h2 : s.le t = false)
    (h3 : t.lt ⟨2024, 1, 1⟩ = false) : unterschreibenAm a t = .ja ∧ bestaetigung s t u = some false := by
  simp [unterschreibenAm, bestaetigung, h, h2, h3]

/-- Eine Erklärung, die alles erfüllt. -/
def musterInland : Inland := ⟨true, true, true, true, true, true, false⟩

example : bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 22⟩ musterInland = some true ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 21⟩ musterInland = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with persoenlich := false } = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with zustaendig := false } = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with lichtbildausweis := false } = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with angaben := false } = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with unterschriftVorBehoerde := false } = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with wahlberechtigt := false } = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with schonBestaetigt := true } = some false ∧
    bestaetigung ⟨2022, 1, 1⟩ ⟨2023, 12, 31⟩ musterInland = none ∧
    unterschreibenAm ⟨2028, 2, 1⟩ ⟨2028, 1, 31⟩ = .offen := by
  decide

/-! ## Zählung der Erklärungen (§ 7 Abs 5) -/

/-- § 7 Abs 5 Satz 1: die Personen der Erklärungen, jede einmal. -/
def einmal : List Nat → List Nat
  | [] => []
  | p :: rest => if p ∈ rest then einmal rest else p :: einmal rest

/-- § 7 Abs 5 Satz 1: Zahl der Personen, für die eine Bestätigung besteht; die Liste nennt je Erklärung die Person. -/
def gezaehlt (personen : List Nat) : Nat := (einmal personen).length

/-- **Satz (§ 7 Abs 5):** Eine weitere Erklärung einer schon genannten Person erhöht die Zahl nicht. -/
theorem doppelt_zaehlt_nie_mehr (p : Nat) (l : List Nat) (h : p ∈ l) : gezaehlt (p :: l) = gezaehlt l := by
  simp [gezaehlt, einmal, h]

example : gezaehlt [] = 0 ∧ gezaehlt [1, 2, 3] = 3 ∧ gezaehlt [1, 2, 1, 2] = 2 := by
  decide

example : gezaehlt (1 :: [2, 1]) = gezaehlt [2, 1] := doppelt_zaehlt_nie_mehr 1 [2, 1] (by decide)

/-! ## Unterstützung aus dem Ausland (§ 7 Abs 3, 4 und 6) -/

/-- Tatsachen über eine Auslands-Unterstützungserklärung. -/
structure Ausland where
  /-- im Ausland lebend und wahlberechtigt -/
  imAuslandWahlberechtigt : Bool
  /-- Formular mit Bestätigung der Gemeinde nach Abs 3 -/
  gemeindeBestaetigung : Bool
  /-- persönlich bei einer österreichischen Vertretungsbehörde erschienen -/
  persoenlich : Bool
  lichtbildausweis : Bool
  /-- eigenhändig unterschrieben -/
  unterschrieben : Bool
  /-- die Vertretungsbehörde hat die eigenhändige Unterschrift bestätigt (Abs 6) -/
  vertretungBestaetigt : Bool

/-- § 7 Abs 4 und 6: Gilt die Erklärung als Unterstützung? Fehlt eine Voraussetzung des Abs 4: `nein`. Fehlt nur die
    Bestätigung der Vertretungsbehörde, sagt der Text nicht, ob die Erklärung zählt (`offen`). -/
def auslandZaehlt (u : Ausland) : Wertung :=
  if !(u.imAuslandWahlberechtigt && u.gemeindeBestaetigung && u.persoenlich && u.lichtbildausweis && u.unterschrieben) then
    .nein
  else if u.vertretungBestaetigt then .ja else .offen

/-- Eine Erklärung, die alles erfüllt. -/
def musterAusland : Ausland := ⟨true, true, true, true, true, true⟩

example : auslandZaehlt musterAusland = .ja ∧ auslandZaehlt { musterAusland with vertretungBestaetigt := false } = .offen ∧
    auslandZaehlt { musterAusland with persoenlich := false } = .nein ∧
    auslandZaehlt { musterAusland with gemeindeBestaetigung := false } = .nein ∧
    auslandZaehlt { musterAusland with lichtbildausweis := false } = .nein ∧
    auslandZaehlt { musterAusland with unterschrieben := false } = .nein ∧
    auslandZaehlt { musterAusland with imAuslandWahlberechtigt := false } = .nein := by
  decide

/-! ## Inhalt und Vertretung des Wahlvorschlags (§ 7 Abs 7 und 8, § 8 Abs 2) -/

/-- Was der Wahlvorschlag nach § 7 Abs 7 enthält. -/
structure Inhalt where
  /-- Z 1: Vornamen, Familiennamen, Geburtsdatum, Geburtsort, Beruf und Adresse des Wahlwerbers -/
  angabenWahlwerber : Bool
  /-- Z 2: Zustimmung des Wahlwerbers -/
  zustimmung : Bool
  /-- Z 3: zustellungsbevollmächtigter Vertreter, der die Voraussetzungen des § 41 NRWO erfüllt -/
  vertreter : Bool
  /-- Z 3: Zahl der bezeichneten Stellvertreter, die die Voraussetzungen des § 41 NRWO erfüllen -/
  stellvertreter : Nat

/-- Die Ziffern des Abs 7, denen der Vorschlag nicht genügt. Die Folge eines Mangels regelt § 8 Abs 3 nur für die Zustimmung. -/
def fehlendeZiffern (i : Inhalt) : List Nat :=
  (if i.angabenWahlwerber then [] else [1]) ++ (if i.zustimmung then [] else [2]) ++
  (if i.vertreter && decide (2 ≤ i.stellvertreter) then [] else [3])

example : fehlendeZiffern ⟨true, true, true, 2⟩ = [] ∧ fehlendeZiffern ⟨true, true, true, 1⟩ = [3] ∧
    fehlendeZiffern ⟨false, false, false, 3⟩ = [1, 2, 3] := by
  decide

/-- § 7 Abs 8: Braucht der Vertreter oder Stellvertreter eine eigene Bestätigung der Gemeinde? Als Unterstützer des
    Vorschlags nicht. -/
def eigeneBestaetigungNoetig (istUnterstuetzer : Bool) : Bool := !istUnterstuetzer

/-- § 8 Abs 2: Wer vertritt? `gehindert` nennt Vertreter und dann die Stellvertreter in der Reihenfolge ihrer
    Nominierung; `none`: alle gehindert (nicht geregelt). -/
def vertretung : List Bool → Option Nat
  | [] => none
  | false :: _ => some 0
  | true :: rest => (vertretung rest).map (· + 1)

/-- **Satz (§ 8 Abs 2):** Sind der Vertreter und die nächsten gehindert, tritt der erste nicht gehinderte in der
    Reihenfolge ein. -/
theorem naechster_stellvertreter (n : Nat) (rest : List Bool) :
    vertretung (List.replicate n true ++ false :: rest) = some n := by
  induction n with
  | zero => simp [vertretung]
  | succ n ih => simp [List.replicate_succ, vertretung, ih]

example : vertretung (List.replicate 2 true ++ false :: []) = some 2 := naechster_stellvertreter 2 []

example : vertretung [false, false] = some 0 ∧ vertretung [true, true, false] = some 2 ∧ vertretung [true, true] = none := by
  decide

/-! ## Tod, Verzicht und Verlust der Wählbarkeit (§ 8 Abs 4 und 5) -/

/-- § 8 Abs 4: Ist wegen Todes eines Wahlwerbers zu verschieben? Stirbt er nach dem 37. Tag vor dem Wahltag, 17 Uhr: ja.
    Davor regelt Abs 4 nichts (`none`). Tage vor dem Wahltag, Uhrzeit in Minuten nach Mitternacht. -/
def verschiebenWegenTodes (tageVorWahltag minute : Nat) : Option Bool :=
  if tageVorWahltag < 37 ∨ (tageVorWahltag = 37 ∧ 1020 < minute) then some true else none

example : verschiebenWegenTodes 37 1020 = none ∧ verschiebenWegenTodes 37 1021 = some true ∧
    verschiebenWegenTodes 36 0 = some true ∧ verschiebenWegenTodes 38 1439 = none := by
  decide

/-- § 8 Abs 4: Sind Befugnis und Zahl für einen neuen Vorschlag erfüllt? Nur der Vertreter des früheren Vorschlags oder
    ein Stellvertreter, mit mindestens 6 000 Unterstützungen. Ob der Vorschlag sonst dem Gesetz entspricht, ist damit
    nicht gesagt. -/
def neuerVorschlagBefugnisUndZahl (vertreterDesFrueheren : Bool) (unterstuetzungen : Nat) : Bool :=
  vertreterDesFrueheren && decide (6000 ≤ unterstuetzungen)

/-- § 8 Abs 5: Sind Person, Frist und Zahl der Ergänzung nach Verzicht oder Verlust der Wählbarkeit erfüllt?
    Spätestens am 34. Tag vor dem Wahltag, mit mindestens 6 000 Unterstützungen; die Angaben nach § 7 Abs 7 Z 1 und 2
    und die Bestätigungen nach Abs 8 sind nicht geprüft. -/
def ergaenzungPersonFristZahl (vertreter : Bool) (tageVorWahltag unterstuetzungen : Nat) : Bool :=
  vertreter && decide (34 ≤ tageVorWahltag) && decide (6000 ≤ unterstuetzungen)

example : neuerVorschlagBefugnisUndZahl true 6000 = true ∧ neuerVorschlagBefugnisUndZahl true 5999 = false ∧
    neuerVorschlagBefugnisUndZahl false 9000 = false ∧ ergaenzungPersonFristZahl true 34 6000 = true ∧
    ergaenzungPersonFristZahl true 33 6000 = false ∧ ergaenzungPersonFristZahl true 34 5999 = false ∧
    ergaenzungPersonFristZahl false 40 9000 = false ∧ eigeneBestaetigungNoetig true = false ∧
    eigeneBestaetigungNoetig false = true := by
  decide

end AustrianLawLean.BPraesWG.Unterstuetzung
