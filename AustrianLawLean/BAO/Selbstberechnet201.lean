import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Festsetzung198

/-!
# Festsetzung selbstberechneter Abgaben, Haftungsbescheid, Wertzeichen (§§ 201 bis 203a BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 201 (`NOR40149206`), § 201a (`NOR40104668`), § 202
(`NOR40246303`), § 203 (`NOR40246304`), § 203a (`NOR40254857`), Gesetzesnummer `10003940`.

Zitate:
* **§ 201 Abs 1:** „muss nach Maßgabe des Abs. 3 auf Antrag des Abgabepflichtigen oder von Amts wegen eine erstmalige Festsetzung der
  Abgabe mit Abgabenbescheid erfolgen“.
* **§ 201 Abs 2 Z 1:** „von Amts wegen innerhalb eines Jahres ab Bekanntgabe des selbstberechneten Betrages,“
* **§ 201 Abs 3 Z 1:** „wenn der Antrag auf Festsetzung binnen einer Frist von einem Monat ab Bekanntgabe des selbst berechneten Betrages
  eingebracht ist,“
* **§ 201a:** „so ist von der Festsetzung abzusehen, wenn der Abgabepflichtige nachträglich die Selbstberechnung berichtigt.“
* **§ 202 Abs 1:** „Hiebei sind Nachforderungen mittels Haftungsbescheides (§ 224 Abs. 1) geltend zu machen.“
* **§ 203:** „Bei Abgaben, die nach den Abgabenvorschriften in Wertzeichen zu entrichten sind, ist ein Abgabenbescheid nur zu erlassen,
  wenn die Abgabe in Wertzeichen nicht vorschriftsmäßig entrichtet worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §201"` (die ersten zehn) und `"BAO §202"` (die ersten fünf) abgefragt; zu den §§ 201a, 203 und 203a nicht abgefragt. Ausgewählt:

* **VwGH Ro 2024/16/0009** (`ECLI:AT:VWGH:2025:RO2024160009.J01`): »eine Anordnung oder Gestattung der Selbstberechnung einer Abgabe durch die Abgabenvorschriften stets eine Bekanntgabe des selbst berechneten Betrages an die Abgabenbehörde voraussetzt«.
* **VwGH Ra 2024/13/0124** (`ECLI:AT:VWGH:2026:RA2024130124.L03`): »ist es ausgeschlossen, zunächst über Zulässigkeitsvoraussetzungen des § 303 BAO und erst in der Folge über einen gesonderten Sachbescheid abzusprechen.«
* **VwGH Ra 2025/13/0007** (`ECLI:AT:VWGH:2025:RA2025130007.L03`): »Eine gesonderte (und befristete) Antragstellung im Sinne des § 201 Abs. 3 Z 1 BAO ist insoweit zur Bekämpfung des Abgabenanspruchs im Rahmen des Haftungsverfahrens nicht erforderlich.«

Nicht abgefragt: VfGH. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

Keine belegte Spannung in diesem Modul.

## Befunde

* **Befund:** Wer binnen eines Monats ab Bekanntgabe die Festsetzung beantragt, hat Anspruch darauf; danach bis zu einem Jahr steht sie
  im Ermessen (`bao_selbstberechnung_fristen`).

**Annahmen:** Die Richtigkeit der Selbstberechnung und die sinngemäßen Voraussetzungen der §§ 293b, 295, 295a und 303 sind Wertungen
(Änderung und Wiederaufnahme: `BAO.Wiederaufnahme`). § 201 ist in der heutigen Fassung (`NOR40149206`, in Kraft seit 1. Jänner 2014,
§ 323 Abs 37 und 40) gerechnet. Die frühere Fassung (`NOR40072306`) hatte in Abs 3 Z 2 ein Muss bei Wiederaufnahmegründen auf Antrag,
keine Z 3 zu § 295 und in Abs 2 eine Z 4; für Ansprüche vor 2014 gibt das Modul keine Antwort (Lesart: der Übergang nennt nur den Tag
des Inkrafttretens, nicht den Anspruch). § 202 Abs 2 in der heutigen Fassung seit 1. Jänner 2023 für Vorausmeldungen und Anträge
(§ 323 Abs 74); die frühere (`NOR40104669`) verlangte einen zu Unrecht einbehaltenen Betrag und nannte nur § 240 Abs 3. §§ 198a und
203a seit 1. Jänner 2024. § 323c unterbrach nur Fristen im Rechtsmittelverfahren.

## Nicht modelliert

* Die Selbstberechnung selbst und ihre Fälligkeit (`BAO.SelbstberechneteAbgaben`), die Zusammenfassung mehrerer Abgaben in einem
  Bescheid, die Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 201–203a BAO (Festsetzung selbstberechneter Abgaben, Wertzeichen) | `bao_selbstberechnung_fristen`, `bao_monatsfrist_freie_tage`, `bao_selbstberechnung_beispiele`, `bao_wertzeichen_beispiele`, `bao_wertzeichen_bestreiten`

namespace AustrianLawLean.BAO.Selbstberechnet201

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-- Ein Fall zur Festsetzung einer selbst zu berechnenden Abgabe. -/
structure Fall where
  /-- Tag, an dem der Abgabenanspruch entsteht. -/
  anspruch : Datum
  /-- Tag der Bekanntgabe des selbst berechneten Betrags; `none`: keiner bekannt gegeben. -/
  bekanntgabe : Option Datum
  /-- Der Abgabepflichtige ist zur Bekanntgabe verpflichtet. -/
  verpflichtet : Bool
  /-- Die bekannt gegebene Selbstberechnung erweist sich als nicht richtig. -/
  unrichtig : Wertung
  /-- Antrag auf Festsetzung. -/
  antrag : Option Einbringung
  /-- Tag der amtswegigen Festsetzung. -/
  amtswegigAm : Option Tag
  /-- Voraussetzungen einer Wiederaufnahme bei sinngemäßer Anwendung des § 303. -/
  wiederaufnahme : Wertung
  /-- Voraussetzungen einer Abänderung nach §§ 293b oder 295a bei sinngemäßer Anwendung. -/
  abaenderung : Wertung
  /-- Voraussetzungen einer Änderung nach § 295 bei sinngemäßer Anwendung. -/
  aenderung295 : Wertung

/-- § 201 Abs 1: Gibt es überhaupt Anlass zur erstmaligen Festsetzung? Kein Betrag trotz Verpflichtung oder unrichtige Berechnung.
    @key p201/abs1 -/
def anlass (f : Fall) : Wertung :=
  match f.bekanntgabe with
  | none => Wertung.ofBool f.verpflichtet
  | some _ => f.unrichtig

/-- Antrag binnen der Frist ab Bekanntgabe. Ohne Bekanntgabe oder ohne Antrag nicht. -/
def antragBinnen (k : Kalender) (frist : Frist) (f : Fall) : Bool :=
  match f.bekanntgabe, f.antrag with
  | some d, some e => rechtzeitig (fristEnde k frist d) e false == .rechtzeitig
  | _, _ => false

/-- § 201 Abs 2 Z 1: Amtswegige Festsetzung binnen eines Jahres ab Bekanntgabe.
    @key p201/abs2/z1 -/
def amtswegigBinnenJahr (k : Kalender) (f : Fall) : Bool :=
  match f.bekanntgabe, f.amtswegigAm with
  | some d, some t => decide (t ≤ fristEnde k (.jahre 1) d)
  | _, _ => false

/-- § 201 Abs 3: Muss festgesetzt werden (bei Anlass)? Antrag binnen eines Monats ab Bekanntgabe oder Änderungsvoraussetzungen nach
    § 295.
    @key p201/abs3/satz1, p201/abs3/z1, p201/abs3/z3 -/
def muss (k : Kalender) (f : Fall) : Wertung := Wertung.oder (Wertung.ofBool (antragBinnen k (.monate 1) f)) f.aenderung295

/-- § 201 Abs 2: Darf festgesetzt werden (bei Anlass)? Binnen eines Jahres von Amts wegen oder auf Antrag, ohne bekannt gegebenen
    Betrag, bei Wiederaufnahme- oder Abänderungsvoraussetzungen.
    @key p201/abs2/satz1, p201/abs2/z2, p201/abs2/z3, p201/abs2/z5 -/
def kann (k : Kalender) (f : Fall) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (amtswegigBinnenJahr k f || antragBinnen k (.jahre 1) f || f.bekanntgabe.isNone))
    (Wertung.oder f.wiederaufnahme f.abaenderung)

/-- Ergebnis. -/
inductive Festsetzung where
  /-- Es ist festzusetzen. -/
  | muss
  /-- Es darf festgesetzt werden. -/
  | kann
  /-- Keine Festsetzung nach § 201. -/
  | nicht
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 201: Muss, kann oder darf nicht festgesetzt werden? `none`: Anspruch vor dem 1. Jänner 2014, die frühere Fassung ist nicht
    modelliert.
    @key p201/abs1, p201/abs2/satz1, p201/abs3/satz1 -/
def festsetzung (k : Kalender) (f : Fall) : Option Festsetzung :=
  if f.anspruch.toTag < tagNr 2014 1 1 then none else
  some (match Wertung.und (anlass f) (muss k f), Wertung.und (anlass f) (kann k f) with
    | .ja, _ => .muss
    | .nein, .ja => .kann
    | .nein, .nein => .nicht
    | _, _ => .offen)

-- @nicht-modelliert p201/abs4: mehrere Abgaben derselben Art und desselben Jahres dürfen in einem Bescheid zusammengefasst werden

/-- § 201a: Ist bei Landes- und Gemeindeabgaben von der Festsetzung abzusehen? Die Voraussetzungen liegen vor, und die Selbstberechnung
    wurde nachträglich berichtigt.
    @key p201a/t1 -/
def absehen (landesOderGemeindeabgabe voraussetzungen berichtigt : Bool) : Bool :=
  landesOderGemeindeabgabe && voraussetzungen && berichtigt

/-- § 202 Abs 1 und 2: Gelten §§ 201 und 201a für eine haftungspflichtige Person? Ihr obliegt die Selbstberechnung; soweit der Betrag
    nach § 240 Abs 3 oder 4 zurückgezahlt wurde oder zurückzuzahlen wäre, gilt das nicht. Nachforderungen mittels Haftungsbescheid.
    `antrag`: Tag der Vorausmeldung oder des Antrags; `none`: Rückzahlung im Spiel und vor 2023 (frühere Fassung).
    @key p202/abs1/satz1, p202/abs1/satz2, p202/abs2 -/
def haftungsbescheidMoeglich (antrag : Datum) (obliegtSelbstberechnung zurueckgezahltOderZurueckzuzahlen : Bool) : Option Bool :=
  if !obliegtSelbstberechnung then some false
  else if !zurueckgezahltOderZurueckzuzahlen then some true
  else if tagNr 2023 1 1 ≤ antrag.toTag then some false else none

/-- § 203: Ist bei in Wertzeichen zu entrichtenden Abgaben ein Abgabenbescheid zu erlassen? Nur bei nicht vorschriftsmäßiger
    Entrichtung.
    @key p203/t1 -/
def wertzeichenBescheidNoetig (vorschriftsmaessigEntrichtet : Bool) : Bool := !vorschriftsmaessigEntrichtet

/-- § 203a Satz 1: Darf bei nicht vorschriftsmäßig entrichteten Wertzeichen-Abgaben formlos aufgefordert werden? Höchstens 300 Euro,
    nur Landes- und Gemeindeabgaben, seit 1. Jänner 2024 (`none` davor).
    @key p203a/t1/satz1 -/
def wertzeichenFormlos (bekanntgabe : Datum) (betrag : Nat) (landesOderGemeindeabgabe vorschriftsmaessigEntrichtet : Bool) :
    Option Bool :=
  (Festsetzung198.formlosZulaessig bekanntgabe betrag landesOderGemeindeabgabe).map
    (wertzeichenBescheidNoetig vorschriftsmaessigEntrichtet && ·)

/-- § 203a Satz 2, Z 1, Z 2 und Schlussteil: Die Folgen der Aufforderung sind gleich wie in § 198a geregelt, einschließlich der drei
    Monate für Antrag und Bestreitung und des Fälligkeitstags.
    @key p203a/t1/satz2, p203a/z1, p203a/z2, p203a/s1/satz1, p203a/s1/satz2, p203a/s1/satz3 -/
def wertzeichenBescheid (k : Kalender) (bekanntgabe : Datum) (betrag : Nat) (landesOderGemeindeabgabe vorschriftsmaessig : Bool)
    (antrag bestreitung : Option Einbringung) (vollFristgerecht : Bool) (entrichtetAm : Option Tag) (faellig : Tag) :
    Option Festsetzung198.Bescheid :=
  match wertzeichenFormlos bekanntgabe betrag landesOderGemeindeabgabe vorschriftsmaessig with
  | some true => Festsetzung198.bescheidNachAufforderung k bekanntgabe antrag bestreitung vollFristgerecht entrichtetAm faellig
  | _ => none

/-- Ein Fall mit Bekanntgabe am 2. März 2026, richtig berechnet (Beispiel). -/
def musterFall : Fall := ⟨⟨2026, 1, 15⟩, some ⟨2026, 3, 2⟩, true, .nein, none, none, .nein, .nein, .nein⟩

theorem bao_selbstberechnung_fristen :
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2026 4 2, some (tagNr 2026 4 3)⟩ } =
      some .muss ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2026 4 3, some (tagNr 2026 4 7)⟩ } =
      some .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2027 3 2, some (tagNr 2027 3 4)⟩ } =
      some .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2027 3 3, some (tagNr 2027 3 4)⟩ } =
      some .nicht ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, amtswegigAm := some (tagNr 2027 3 2) } = some .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, amtswegigAm := some (tagNr 2027 3 3) } = some .nicht := by
  decide

/-- Die Monatsfrist ab 6. Februar 2026 endet am Freitag, 6. März; ab 7. Februar am Samstag, 7. März, also Montag, 9. März; ab
    8. Februar am Sonntag, 8. März, also ebenfalls Montag; ab 24. November am 24. Dezember, also Montag, 28. Dezember. -/
theorem bao_monatsfrist_freie_tage :
    antragBinnen kalender2026 (.monate 1)
      { musterFall with bekanntgabe := some ⟨2026, 2, 7⟩, antrag := some ⟨tagNr 2026 3 9, some (tagNr 2026 3 12)⟩ } = true ∧
    antragBinnen kalender2026 (.monate 1)
      { musterFall with bekanntgabe := some ⟨2026, 2, 7⟩, antrag := some ⟨tagNr 2026 3 10, some (tagNr 2026 3 12)⟩ } = false ∧
    antragBinnen kalender2026 (.monate 1)
      { musterFall with bekanntgabe := some ⟨2026, 2, 8⟩, antrag := some ⟨tagNr 2026 3 9, some (tagNr 2026 3 12)⟩ } = true ∧
    antragBinnen kalender2026 (.monate 1)
      { musterFall with bekanntgabe := some ⟨2026, 11, 24⟩, antrag := some ⟨tagNr 2026 12 28, some (tagNr 2026 12 30)⟩ } = true ∧
    antragBinnen kalender2026 (.monate 1)
      { musterFall with bekanntgabe := some ⟨2026, 11, 24⟩, antrag := some ⟨tagNr 2026 12 29, some (tagNr 2026 12 30)⟩ } =
      false := by
  decide

theorem bao_selbstberechnung_beispiele :
    festsetzung kalender2026 musterFall = some .nicht ∧ festsetzung kalender2026 { musterFall with unrichtig := .ja } = some .nicht ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, aenderung295 := .ja } = some .muss ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, wiederaufnahme := .ja } = some .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, abaenderung := .ja } = some .kann ∧
    festsetzung kalender2026 { musterFall with bekanntgabe := none } = some .kann ∧
    festsetzung kalender2026 { musterFall with bekanntgabe := none, verpflichtet := false } = some .nicht ∧
    festsetzung kalender2026 { musterFall with unrichtig := .offen, aenderung295 := .ja } = some .offen ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, aenderung295 := .offen } = some .offen ∧
    festsetzung kalender2026 { musterFall with anspruch := ⟨2014, 1, 1⟩, unrichtig := .ja, aenderung295 := .ja } = some .muss ∧
    festsetzung kalender2026 { musterFall with anspruch := ⟨2013, 12, 31⟩, unrichtig := .ja, aenderung295 := .ja } = none ∧
    absehen true true true = true ∧ absehen false true true = false ∧ absehen true false true = false ∧
    absehen true true false = false := by
  decide

theorem bao_wertzeichen_beispiele :
    haftungsbescheidMoeglich ⟨2023, 1, 1⟩ true false = some true ∧ haftungsbescheidMoeglich ⟨2023, 1, 1⟩ true true = some false ∧
    haftungsbescheidMoeglich ⟨2022, 12, 31⟩ true true = none ∧ haftungsbescheidMoeglich ⟨2022, 12, 31⟩ true false = some true ∧
    haftungsbescheidMoeglich ⟨2023, 1, 1⟩ false false = some false ∧ wertzeichenBescheidNoetig true = false ∧
    wertzeichenBescheidNoetig false = true ∧ wertzeichenFormlos ⟨2026, 3, 2⟩ 30000 true false = some true ∧
    wertzeichenFormlos ⟨2026, 3, 2⟩ 30001 true false = some false ∧ wertzeichenFormlos ⟨2026, 3, 2⟩ 30000 false false = some false ∧
    wertzeichenFormlos ⟨2026, 3, 2⟩ 30000 true true = some false ∧ wertzeichenFormlos ⟨2023, 12, 31⟩ 30000 true false = none := by
  decide

/-- § 203a: Die Bestreitung binnen drei Monaten erzwingt den Bescheid, die spätere nicht. -/
theorem bao_wertzeichen_bestreiten :
    wertzeichenBescheid kalender2026 ⟨2026, 3, 2⟩ 30000 true false none
      (some ⟨tagNr 2026 6 2, some (tagNr 2026 6 5)⟩) true none 100 = some (.muss 100) ∧
    wertzeichenBescheid kalender2026 ⟨2026, 3, 2⟩ 30000 true false none
      (some ⟨tagNr 2026 6 3, some (tagNr 2026 6 5)⟩) true none 100 = some .keiner ∧
    wertzeichenBescheid kalender2026 ⟨2026, 3, 2⟩ 30001 true false none none true none 100 = none := by
  decide

end AustrianLawLean.BAO.Selbstberechnet201
