import AustrianLawLean.SbgWFG.Foerderungswerber
import AustrianLawLean.SbgWFG.Personen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Förderungsvertrag, Kündigung und Übergang (§§ 37, 39, 49, 50 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 25. Dezember 2026. § 37 (`LSB40028978`), § 39
(`LSB40028980`), § 49 (`LSB40028990`), § 50 (`LSB40030320`, in Kraft seit 1. Februar 2026). Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 37 Abs 3 (`LSB40028978`, Auszug):** „Die Zusicherung wird mit schriftlicher Annahme durch den Förderungswerber bzw die Förderungswerberin zum Förderungsvertrag. Erfolgt keine schriftliche Annahme der Zusicherung binnen 12 Monaten ab Ausstellungsdatum der Zusicherung gilt diese als widerrufen.“
* **§ 39 Abs 1 (`LSB40028980`, Auszug):** „nach schriftlicher Mahnung und Einräumung einer Nachfrist von mindestens drei Monaten zu kündigen“.
* **§ 39 Abs 1 Z 1 (`LSB40028980`, Auszug):** „es sei denn, die Wohnungsinhaber sind wegen Krankheit, zu Kur- oder Unterrichtszwecken oder aus beruflichen Gründen vorübergehend abwesend;“.
* **§ 39 Abs 1 Z 5 (`LSB40028980`, Auszug):** „die Wohnung nicht innerhalb von sechs Monaten nach der Übergabe oder nach der Räumung durch die Vorbenützer in Benützung genommen wird“.
* **§ 39 Abs 2 bis 6 (`LSB40028980`, Auszug):** „Bei Sanierungsförderungen gilt nur Abs 1 Z 6 bis 8.“, „Die Kündigungsfrist beträgt sechs Monate.“,
  „ab dem Tag der Förderungskündigung für den zurückzufordernden Betrag (§ 19 Abs 1) Zinsen in Höhe von 5 % jährlich“, „Dies gilt nicht für Kündigungen gemäß Abs 5.“,
  „Der Förderungsvertrag ist fristlos zu kündigen“ bei Zwangsversteigerung, „Auf eine Kündigung kann verzichtet werden, wenn der Verwendungszweck der Förderung nicht erfüllt werden kann und die Gründe dafür nicht vom Förderungsnehmer zu vertreten sind.“
* **§ 49 Abs 1 (`LSB40028990`, Auszug):** „Dieses Gesetz tritt mit 1. Jänner 2025 in Kraft.“
* **§ 50 Abs 1 (`LSB40030320`, Auszug):** „Auf Förderungen, die vor dem im § 49 Abs 1 bestimmten Zeitpunkt beantragt, zugesagt oder zugesichert worden sind, finden die Bestimmungen des S.WFG 2015 weiterhin Anwendung“, mit den in Z 1 genannten Abweichungen;
  Z 3: „Bei Objektförderungen, die bis 31. Jänner 2025 beantragt werden, ist das Salzburger Wohnbauförderungsgesetz 2015 anzuwenden, wenn der vom Förderwerber angegebene und tatsächliche Baubeginn“ … „bis 31. Mai 2025 erfolgt.“
  Z 4: „ein bis 22.8.2024 in die Energieausweis-Datenbank des Landes hochgeladener Planungsenergieausweis zugrunde liegt oder vor dem 22.8.2024 die Auftragsvergabe für eine der geförderten Maßnahmen erfolgt ist.“
  Z 5: „mit dem Ausfüllen des Online-Förderassistenten bereits begonnen wurde oder vor dem 22.8.2024 die Auftragsvergabe“.
* **§ 50 Abs 4 (`LSB40030320`, Auszug):** „können auch auf noch aufrechte Förderverträge nach früheren Wohnbauförderungsgesetzen angewendet werden, sofern dadurch keine Schlechterstellung für die Förderungsnehmer eintritt.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Dieses Modul beschreibt den Geltungsbeginn selbst (§§ 49, 50). `ergebnisAm` wendet die Eigentumsförderung
(`SbgWFG.Foerderungswerber.ergebnis`) nur auf Ansuchen ab dem 1. Jänner 2025 an.

## Rechtsprechung

Abgefragt (25. 12. 2026), siehe `SbgWFG.Personen`: keine Entscheidung zu §§ 37 und 39.

## Befunde

* **Altfälle stehen teils unter dem neuen Recht** (`altfall_kuendigung`): Kündigung, Förderungsvertrag (§ 37 Abs 3 und 4),
  Rückzahlung nach Abs 1 Z 1 und Abs 2 Z 2, begünstigte Person, Einkommen, Wohnnutzfläche, Wohnbeihilfe (§ 34) und Datenschutz
  gelten auch für nach dem S.WFG 2015 geförderte Fälle, die Förderungsvoraussetzungen nicht (`eigentum_vor_2025`).
* **Bei Zwangsversteigerung wird ohne Mahnung gekündigt** (`zwangsversteigerung_ohne_mahnung`, § 39 Abs 5).
* **Die Zusicherung verfällt ohne schriftliche Annahme nach zwölf Monaten** (`annahme_grenzen`).
* **Die Kündigung wegen der alten Wohnung setzt erst nach der Jahresfrist an** (`z4_miete_androhung`), bei Mietwohnungen außerdem
  nach Androhung und sechs Monaten.

## Nicht modelliert

* Die Folgeänderungen im Einzelnen nach § 50 Abs 1 Z 1 (welche Vorschrift welche ersetzt, außer über `gilt2025`) und Abs 3
  (Miet-Kaufwohnung).
* § 39 Abs 1 Z 2, 3, 6 bis 8 nur als Tatsachen; die Anmeldung der Forderung im Versteigerungsverfahren (Abs 5) und die Wirkung
  des Widerrufs. Die Zinsen ab der Kündigung (Abs 4) stehen in `SbgWFG.Einstellung.kuendigungszinsen`.

## Lesarten

* **Lesart: Die Zwölf-Monats-Frist nach § 37 Abs 3 ist zivilrechtlich** (Art 5 EuFrÜb über `Regel.zivilrecht`; die Annahme ist
  eine Willenserklärung, kein Verfahrensschritt).
* **Lesart: Abs 6 (Verzicht) gilt auch für Abs 5.** Er nennt ‚eine Kündigung‘ ohne Einschränkung; Abs 4 schließt Abs 5 dagegen
  ausdrücklich aus. Liegt ein Verzichtsgrund vor, ist die Antwort `offen`.
* **Lesart: § 50 Abs 1 Z 1 gilt für die Fälle der Z 3 bis 5 nicht ausdrücklich** (dort heißt es nur, das S.WFG 2015 sei
  anzuwenden): Für die Bestimmungen der Z 1 ist die Antwort in den Fenstern `offen`.
* **Lesart: Der 31. Mai 2025 war ein Samstag**; ein Baubeginn am 1. oder 2. Juni ist `offen`.
* **Lesart: ‚vorübergehend abwesend‘ ist eine Tatsache** (`abwesend`).
* **Lesart: Fristen mit einer Handlung in § 39 rücken nach dem Zivilrecht** (`abgelaufen`): Nachfrist, Bezugsfrist, Frist zur
  Aufgabe, Androhungsfrist und Kündigungsfrist.
* **Lesart: Die Erstreckung der Bezugsfrist ‚bis zur Dauer von drei Jahren‘ ist offen** zwischen insgesamt 36 und zusätzlich 36
  Monaten.
-/

-- Modultabelle: §§ 37, 39, 49, 50 SWFG 2025 | `altfall_kuendigung`, `annahme_grenzen`, `z4_miete_androhung`

namespace AustrianLawLean.SbgWFG.Vertrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.SbgWFG.Personen (gilt)

/-! ### Übergang (§§ 49, 50) -/

/-- § 50 Abs 1: welche Regeln des neuen Gesetzes auch für Altfälle gelten. -/
inductive Bestimmung where
  /-- §§ 8 bis 10: begünstigte Personen. -/
  | beguenstigt
  /-- §§ 11 und 12: förderbare Wohnnutzfläche, Vergabe. -/
  | wohnnutzflaeche
  /-- §§ 13 bis 15: Einkommen. -/
  | einkommen
  /-- § 19 Abs 1 Z 1: Rückzahlung (Pönale). -/
  | rueckzahlungZ1
  /-- § 19 Abs 2 Z 2: Rechtsnachfolge nahestehender Personen. -/
  | rechtsnachfolge
  /-- § 37 Abs 3 und 4: Förderungsvertrag. -/
  | vertrag
  /-- § 34: Auszahlung, Einstellung und Rückzahlung der Wohnbeihilfe. -/
  | wohnbeihilfe34
  /-- § 39: Kündigung. -/
  | kuendigung
  /-- §§ 43 und 44: Datenschutz. -/
  | datenschutz
  /-- §§ 21 ff: Voraussetzungen der Eigentums- und Objektförderung. -/
  | foerderungsvoraussetzungen
  deriving DecidableEq, Repr

/-- § 50 Abs 1 Z 4 und 5: die Angaben zu einem Sanierungsansuchen, das bis zum 30. Juni 2025 gestellt wird. -/
inductive Sanierungsansuchen where
  /-- Z 4 (§ 22 Abs 1 Z 1 bis 7 WFV 2015): Tag, an dem der Planungsenergieausweis in die Datenbank hochgeladen wurde, und Tag
      der Auftragsvergabe (`none`: keine). -/
  | ziffern1bis7 (energieausweisHochgeladen auftragsvergabe : Option Datum)
  /-- Z 5 (§ 22 Abs 1 Z 8 bis 13 WFV 2015): Beginn des Online-Förderassistenten und Tag der Auftragsvergabe. -/
  | ziffern8bis13 (assistentBegonnen auftragsvergabe : Option Datum)
  deriving Repr

/-- § 50 Abs 1 Z 2 bis 5: die Art der Förderung samt den Tagen, an die die Übergangsregel anknüpft. -/
inductive Foerderart where
  /-- Eigentumsförderung: kein eigenes Fenster. -/
  | eigentum
  /-- Objektförderung (Z 3): der angegebene und tatsächliche Baubeginn. -/
  | objekt (baubeginn : Datum)
  /-- Sanierungsförderung (Z 4 und 5). -/
  | sanierung (ansuchen : Sanierungsansuchen)
  /-- Wohnbeihilfe oder Annuitätenzuschuss (Z 2): Beginn des Gewährungs- bzw Berechnungszeitraums. -/
  | wohnbeihilfe (beginnZeitraum : Datum)
  deriving Repr

/-- § 50 Abs 1 Z 2 bis 5: Gilt für ein Ansuchen ab 2025 noch das S.WFG 2015? `offen` nur beim Baubeginn am 1. oder 2. Juni 2025
    (der 31. Mai war ein Samstag). -/
def altrechtFenster (beantragt : Datum) : Foerderart → Wertung
  | .eigentum => .nein
  | .objekt b =>
      if Datum.lt ⟨2025, 1, 31⟩ beantragt then .nein
      else if Datum.le b ⟨2025, 5, 31⟩ then .ja
      else if Datum.le b ⟨2025, 6, 2⟩ then .offen
      else .nein
  | .sanierung a =>
      if Datum.lt ⟨2025, 6, 30⟩ beantragt then .nein
      else .ofBool (match a with
        | .ziffern1bis7 e v => e.any (Datum.le · ⟨2024, 8, 22⟩) || v.any (Datum.lt · ⟨2024, 8, 22⟩)
        | .ziffern8bis13 b v => b.any (Datum.lt · ⟨2025, 1, 1⟩) || v.any (Datum.lt · ⟨2024, 8, 22⟩))
  | .wohnbeihilfe z => .ofBool (Datum.lt z ⟨2025, 1, 1⟩)

/-- § 50 Abs 1 und 4: Gilt die Bestimmung dieses Gesetzes für eine Förderung der Art `art`, die am Tag `beantragt` beantragt,
    zugesagt oder zugesichert wurde? Vor 2025: die Förderungsvoraussetzungen nicht, die Bestimmungen der Z 1 ja.
    `aeltererAls2015`: die Förderung stammt aus einem Gesetz vor dem S.WFG 2015; dafür regelt Abs 1 nichts und Abs 4 gibt für
    Rechtsnachfolge und Kündigung nur eine Befugnis ohne Schlechterstellung (`offen`). Ab 2025 ja, außer das Ansuchen fällt unter
    eines der Fenster der Z 2 bis 5 (`altrechtFenster`): dann gelten die Förderungsvoraussetzungen nicht, die übrigen
    Bestimmungen sind `offen`. Ob für vor 2025 begonnene Wohnbeihilfen Z 2 Satz 2 der Z 1 bei § 34 vorgeht, entscheidet die
    Z 1 (**Lesart**: die speziellere Aufzählung). -/
def gilt2025 (b : Bestimmung) (art : Foerderart) (beantragt : Datum) (aeltererAls2015 : Bool) : Wertung :=
  if gilt beantragt then
    match altrechtFenster beantragt art with
    | .nein => .ja
    | .ja => if b = .foerderungsvoraussetzungen then .nein else .offen
    | .offen => .offen
  else if b = .foerderungsvoraussetzungen then .nein
  else if aeltererAls2015 then .offen
  else .ja

/-- § 50 Abs 1 Z 3: Fällt eine Objektförderung noch unter das S.WFG 2015? Für Ansuchen vor 2025 ja, für Ansuchen im Jänner 2025
    bei Baubeginn bis 31. Mai 2025; am 1. und 2. Juni `offen`. -/
def objektfoerderungNachAltemRecht (beantragt baubeginn : Datum) : Wertung :=
  Wertung.nicht (gilt2025 .foerderungsvoraussetzungen (.objekt baubeginn) beantragt false)

/-- Eigentumsförderung (`SbgWFG.Foerderungswerber.ergebnis`) zum Tag des Ansuchens: vor 2025 keine Aussage (§ 50 Abs 1). -/
def ergebnisAm (ansuchen : Datum) (f : Foerderungswerber.Fall) : Option Wertung :=
  if gilt ansuchen then some (Foerderungswerber.ergebnis f) else none

/-! ### Förderungsvertrag (§ 37 Abs 3) -/

/-- Liegt der Tag in der Zählung von `Datum.toTag` (ab 2000)? Für frühere Tage macht das Modell keine Aussage. -/
def ab2000 (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- § 37 Abs 3: Letzter Tag der schriftlichen Annahme: zwölf Monate ab Ausstellung, mit der Verschiebung des Zivilrechts;
    vor 2000 `none`. -/
def annahmeEnde (ausstellung : Datum) : Option Ende :=
  if ab2000 ausstellung then some (Regel.zivilrecht.ende (argKalender .offen) (ausstellung.plusMonate 12).toTag) else none

/-- § 37 Abs 3: Ist die Annahme am Tag `annahme` rechtzeitig? -/
def annahmeRechtzeitig (ausstellung annahme : Datum) : Wertung :=
  match annahmeEnde ausstellung with
  | some e => if ab2000 annahme then e.rechtzeitig annahme.toTag else .offen
  | none => .offen

/-! ### Kündigung (§ 39) -/

/-- § 39 Abs 1 Z 1 bis 8: die Kündigungsgründe. -/
inductive Grund where
  /-- Z 1: die Wohnung wird nicht regelmäßig verwendet; `abwesend`: vorübergehend wegen Krankheit, Kur, Unterricht oder Beruf. -/
  | nichtVerwendet (abwesend : Bool)
  | nichtNach25Vermietet
  | zuHoherMietzins
  /-- Z 4: die alte Wohnung wird nicht aufgegeben. -/
  | alteNichtAufgegeben (mietwohnung : Bool) (androhung : Option Datum) (aufgegeben absehen aufgekuendigt : Bool) (bezug : Datum) (fristMonate : Nat)
  /-- Z 5: nicht in Benützung genommen; `frist`: Tag der Übergabe oder Räumung, `erstreckt`: Erstreckung in Monaten. -/
  | nichtBezogen (uebergabe : Datum) (erstrecktMonate : Nat)
  | pflichtenOderAuflagen
  | zuschussZweckwidrig
  | umgewidmetOderVeraendert
  deriving Repr

/-- Ist eine Frist, an der eine Handlung hängt, am Tag `stichtag` abgelaufen? Das rechnerische Ende wird nach dem Zivilrecht
    verschoben (`Regel.zivilrecht`); bei offener Verschiebung ist die Antwort dazwischen `offen`, ebenso für Tage vor 2000. -/
def abgelaufen (ende stichtag : Datum) : Wertung :=
  if ab2000 ende && ab2000 stichtag then
    Wertung.nicht ((Regel.zivilrecht.ende (argKalender .offen) ende.toTag).rechtzeitig stichtag.toTag)
  else .offen

/-- § 39 Abs 1 Z 4: Die Rechte an der alten Wohnung werden entgegen § 8 Abs 1 Z 5 und Abs 3 nicht aufgegeben: nicht aufgegeben, kein
    Absehen nach Abs 3, und die Frist ab Bezug (ein Jahr, erstreckt auf insgesamt höchstens drei) ist abgelaufen. Bei Mietwohnungen
    muss die Auflösung außerdem schriftlich angedroht worden sein und sechs Monate ab Androhung verstrichen sein, ohne dass der
    Zuschussempfänger das Mietverhältnis aufgekündigt hat (`aufgekuendigt`). `aufgegeben` und `aufgekuendigt` meinen: innerhalb
    der jeweiligen Frist. -/
def z4Erfuellt (mietwohnung : Bool) (androhung : Option Datum) (aufgegeben absehen aufgekuendigt : Bool) (bezug : Datum) (fristMonate : Nat)
    (stichtag : Datum) : Wertung :=
  if aufgegeben || absehen || (mietwohnung && aufgekuendigt) then .nein
  else Wertung.und (abgelaufen (bezug.plusMonate (max 12 (min 36 fristMonate))) stichtag)
    (if !mietwohnung then .ja else match androhung with
      | some a => abgelaufen (a.plusMonate 6) stichtag
      | none => .nein)

/-- § 39 Abs 1 Z 5: Sechs Monate ab Übergabe oder Räumung sind abgelaufen. „bis zur Dauer von drei Jahren“ kann die ganze Frist
    (36 Monate) oder die Erstreckung (6 + 36 Monate) meinen: Wo die beiden Lesarten auseinandergehen, `offen`. -/
def bezugsfristAbgelaufen (uebergabe : Datum) (erstrecktMonate : Nat) (stichtag : Datum) : Wertung :=
  let gesamt := abgelaufen (uebergabe.plusMonate (min 36 (6 + erstrecktMonate))) stichtag
  let zusatz := abgelaufen (uebergabe.plusMonate (6 + min 36 erstrecktMonate)) stichtag
  if gesamt = zusatz then gesamt else .offen

/-- § 39 Abs 1 und 2: Liegt ein Grund vor, der bei dieser Förderung gilt? Bei Sanierungsförderungen nur Z 6 bis 8. Die Angaben zu
    Z 4 stehen im Konstruktor. -/
def grundLiegtVor (sanierung : Bool) (stichtag : Datum) : Grund → Wertung
  | .nichtVerwendet abwesend => .ofBool (!sanierung && !abwesend)
  | .nichtNach25Vermietet => .ofBool (!sanierung)
  | .zuHoherMietzins => .ofBool (!sanierung)
  | .alteNichtAufgegeben miet androhung aufgegeben absehen aufgekuendigt bezug frist =>
      if sanierung then .nein else z4Erfuellt miet androhung aufgegeben absehen aufgekuendigt bezug frist stichtag
  | .nichtBezogen u e => if sanierung then .nein else bezugsfristAbgelaufen u e stichtag
  | .pflichtenOderAuflagen => .ja
  | .zuschussZweckwidrig => .ja
  | .umgewidmetOderVeraendert => .ja

/-- § 39 Abs 1, 5 und 6: Ist zu kündigen? Bei Zwangsversteigerung der geförderten Wohnung (`zwangsversteigert`, Abs 5) fristlos,
    ohne Mahnung und ohne Grund nach Abs 1. Sonst nach Abs 1: nur mit Grund, Mahnung und Ablauf der Nachfrist von mindestens drei
    Monaten (`mahnung`: Tag der Mahnung, `nachfristMonate` die gesetzte Frist). Kann der Verwendungszweck unverschuldet nicht
    erfüllt werden (`verzichtGrund`, Abs 6), darf verzichtet werden (`offen`; für Abs 5 **Lesart**). Die Kündigungsfrist des Abs 3
    gilt nicht für die fristlose Kündigung. -/
def kuendigung (zwangsversteigert : Bool) (grund : Wertung) (mahnung : Option Datum) (nachfristMonate : Nat) (verzichtGrund : Bool)
    (stichtag : Datum) : Wertung :=
  if zwangsversteigert then (if verzichtGrund then .offen else .ja)
  else match mahnung with
  | none => .nein
  | some m =>
    if nachfristMonate < 3 then .nein
    else Wertung.und (Wertung.und grund (abgelaufen (m.plusMonate nachfristMonate) stichtag))
      (if verzichtGrund then .offen else .ja)

/-- § 39 Abs 2 Satz 1: Bei Wohnungen ohne Wohnungseigentum nur der Anteil nach der Wohnnutzfläche. -/
def kuendigungsanteil (betragCent flaecheM2 gesamtFlaecheM2 : Nat) (wohnungseigentum : Bool) : Nat :=
  if wohnungseigentum then betragCent else betragCent * flaecheM2 / gesamtFlaecheM2

/-- § 39 Abs 3: Ende der Kündigungsfrist von sechs Monaten, innerhalb derer der vertragskonforme Zustand hergestellt werden kann. -/
def kuendigungsfristEnde (kuendigung : Datum) : Option Ende :=
  if ab2000 kuendigung then some (Regel.zivilrecht.ende (argKalender .offen) (kuendigung.plusMonate 6).toTag) else none

/-! ## Sätze -/

/-- § 50 Abs 1 Z 1: Kündigung, Vertrag, Rückzahlung, Wohnbeihilfe, begünstigte Person, Einkommen und Fläche gelten auch für
    Altfälle, die Förderungsvoraussetzungen nicht. -/
theorem altfall_kuendigung :
    gilt2025 .kuendigung .eigentum ⟨2019, 5, 1⟩ false = .ja ∧ gilt2025 .vertrag .eigentum ⟨2019, 5, 1⟩ false = .ja ∧
    gilt2025 .rueckzahlungZ1 .eigentum ⟨2019, 5, 1⟩ false = .ja ∧ gilt2025 .wohnbeihilfe34 .eigentum ⟨2019, 5, 1⟩ false = .ja ∧
    gilt2025 .beguenstigt .eigentum ⟨2019, 5, 1⟩ false = .ja ∧ gilt2025 .einkommen .eigentum ⟨2019, 5, 1⟩ false = .ja ∧
    gilt2025 .wohnnutzflaeche .eigentum ⟨2019, 5, 1⟩ false = .ja ∧
    gilt2025 .foerderungsvoraussetzungen .eigentum ⟨2024, 12, 31⟩ false = .nein ∧
    gilt2025 .foerderungsvoraussetzungen .eigentum ⟨2025, 1, 1⟩ false = .ja ∧
    gilt2025 .kuendigung .eigentum ⟨1995, 1, 1⟩ true = .offen ∧
    gilt2025 .datenschutz .eigentum ⟨1995, 1, 1⟩ true = .offen ∧
    gilt2025 .foerderungsvoraussetzungen .eigentum ⟨1995, 1, 1⟩ true = .nein := by decide

/-- § 50 Abs 1 Z 3: Antrag bis 31. Jänner 2025 mit Baubeginn bis 31. Mai 2025 bleibt beim alten Recht; 1. und 2. Juni sind
    offen, ab 3. Juni gilt das neue Recht. -/
theorem objektfoerderung_uebergang :
    objektfoerderungNachAltemRecht ⟨2025, 1, 31⟩ ⟨2025, 5, 31⟩ = .ja ∧
    objektfoerderungNachAltemRecht ⟨2025, 1, 31⟩ ⟨2025, 6, 1⟩ = .offen ∧
    objektfoerderungNachAltemRecht ⟨2025, 1, 31⟩ ⟨2025, 6, 2⟩ = .offen ∧
    objektfoerderungNachAltemRecht ⟨2025, 1, 31⟩ ⟨2025, 6, 3⟩ = .nein ∧
    objektfoerderungNachAltemRecht ⟨2025, 2, 1⟩ ⟨2025, 5, 1⟩ = .nein ∧
    objektfoerderungNachAltemRecht ⟨2024, 12, 31⟩ ⟨2026, 5, 1⟩ = .ja := by decide

/-- § 50 Abs 1 Z 3 bis 5: In den Fenstern gelten die neuen Förderungsvoraussetzungen nicht; die Regeln der Z 1 sind dort offen. -/
theorem fenster_objekt_sanierung :
    gilt2025 .foerderungsvoraussetzungen (.objekt ⟨2025, 5, 31⟩) ⟨2025, 1, 31⟩ false = .nein ∧
    gilt2025 .kuendigung (.objekt ⟨2025, 5, 31⟩) ⟨2025, 1, 31⟩ false = .offen ∧
    gilt2025 .kuendigung (.objekt ⟨2025, 6, 2⟩) ⟨2025, 1, 31⟩ false = .offen ∧
    gilt2025 .kuendigung (.objekt ⟨2025, 6, 3⟩) ⟨2025, 1, 31⟩ false = .ja := by decide

/-- § 50 Abs 1 Z 4: Energieausweis bis 22. August 2024 oder Auftrag davor, Ansuchen bis 30. Juni 2025. -/
theorem sanierung_ziffern1bis7 :
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern1bis7 (some ⟨2024, 8, 22⟩) none)) = .ja ∧
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern1bis7 (some ⟨2024, 8, 23⟩) none)) = .nein ∧
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern1bis7 none (some ⟨2024, 8, 21⟩))) = .ja ∧
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern1bis7 none (some ⟨2024, 8, 22⟩))) = .nein ∧
    altrechtFenster ⟨2025, 7, 1⟩ (.sanierung (.ziffern1bis7 (some ⟨2024, 8, 1⟩) none)) = .nein ∧
    altrechtFenster ⟨2025, 6, 1⟩ (.sanierung (.ziffern1bis7 none none)) = .nein := by decide

/-- § 50 Abs 1 Z 5: Förderassistent vor 2025 begonnen oder Auftrag vor dem 22. August 2024. -/
theorem sanierung_ziffern8bis13 :
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern8bis13 (some ⟨2024, 12, 31⟩) none)) = .ja ∧
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern8bis13 (some ⟨2025, 1, 1⟩) none)) = .nein ∧
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern8bis13 none (some ⟨2024, 8, 21⟩))) = .ja ∧
    altrechtFenster ⟨2025, 6, 30⟩ (.sanierung (.ziffern8bis13 none (some ⟨2024, 8, 22⟩))) = .nein ∧
    altrechtFenster ⟨2025, 7, 1⟩ (.sanierung (.ziffern8bis13 (some ⟨2024, 1, 1⟩) none)) = .nein := by decide

/-- § 50 Abs 1 Z 2: Wohnbeihilfe mit Zeitraumbeginn vor 2025 bleibt beim alten Recht; die Eigentumsförderung hat kein Fenster. -/
theorem wohnbeihilfe_fenster :
    gilt2025 .foerderungsvoraussetzungen (.wohnbeihilfe ⟨2024, 12, 31⟩) ⟨2025, 3, 1⟩ false = .nein ∧
    gilt2025 .foerderungsvoraussetzungen (.wohnbeihilfe ⟨2025, 1, 1⟩) ⟨2025, 3, 1⟩ false = .ja ∧
    gilt2025 .foerderungsvoraussetzungen .eigentum ⟨2025, 1, 15⟩ false = .ja := by decide

/-- § 39 Abs 5 und 6: Bei Zwangsversteigerung wird ohne Mahnung und ohne Grund nach Abs 1 gekündigt; mit Verzichtsgrund ist es
    offen. -/
theorem zwangsversteigerung_ohne_mahnung (g : Wertung) (m : Option Datum) (n : Nat) (t : Datum) :
    kuendigung true g m n false t = .ja ∧ kuendigung true g m n true t = .offen := by
  constructor <;> rfl

/-- § 50 Abs 1: Für ein Ansuchen vor 2025 macht das Modell keine Aussage zur Eigentumsförderung, ab 2025 gilt das Ergebnis des
    Grundmoduls. -/
theorem eigentum_vor_2025 (f : Foerderungswerber.Fall) :
    ergebnisAm ⟨2024, 12, 31⟩ f = none ∧ ergebnisAm ⟨2025, 1, 1⟩ f = some (Foerderungswerber.ergebnis f) := by
  constructor <;> rfl

example : ergebnisAm ⟨2026, 1, 1⟩ Foerderungswerber.beispielErfuellt = some .ja := by decide

/-- § 37 Abs 3: Zusicherung vom 2. März 2026: am 2. März 2027 (Dienstag) angenommen ist rechtzeitig, am 3. März nicht mehr. -/
theorem annahme_grenzen :
    annahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ annahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = .nein := by
  decide +kernel

/-- § 37 Abs 3: Fällt der Jahrestag auf einen Samstag (6. März 2027), reicht noch der Montag (Art 5 EuFrÜb), der Dienstag nicht. -/
theorem annahme_samstag :
    annahmeRechtzeitig ⟨2026, 3, 6⟩ ⟨2027, 3, 8⟩ = .ja ∧ annahmeRechtzeitig ⟨2026, 3, 6⟩ ⟨2027, 3, 9⟩ = .nein := by
  decide +kernel

/-- § 39 Abs 1 Z 4: Bezug am 2. März 2026, ein Jahr: am 2. März 2027 noch kein Grund, am 3. schon; wer aufgegeben hat oder absehen
    darf, nie; bei Mietwohnungen ohne Androhung nie, mit Androhung erst nach dem sechsten Monat. -/
theorem z4_miete_androhung :
    z4Erfuellt false none false false false ⟨2026, 3, 2⟩ 12 ⟨2027, 3, 2⟩ = .nein ∧
    z4Erfuellt false none false false false ⟨2026, 3, 2⟩ 12 ⟨2027, 3, 3⟩ = .ja ∧
    z4Erfuellt false none true false false ⟨2026, 3, 2⟩ 12 ⟨2028, 1, 1⟩ = .nein ∧
    z4Erfuellt false none false true false ⟨2026, 3, 2⟩ 12 ⟨2028, 1, 1⟩ = .nein ∧
    z4Erfuellt false none false false false ⟨2026, 3, 2⟩ 36 ⟨2028, 1, 1⟩ = .nein ∧
    z4Erfuellt true none false false false ⟨2026, 3, 2⟩ 12 ⟨2028, 1, 3⟩ = .nein ∧
    z4Erfuellt true (some ⟨2027, 4, 1⟩) false false false ⟨2026, 3, 2⟩ 12 ⟨2027, 10, 1⟩ = .nein ∧
    z4Erfuellt true (some ⟨2027, 4, 1⟩) false false false ⟨2026, 3, 2⟩ 12 ⟨2027, 10, 4⟩ = .ja ∧
    z4Erfuellt true (some ⟨2027, 4, 1⟩) false false true ⟨2026, 3, 2⟩ 12 ⟨2027, 10, 4⟩ = .nein := by decide +kernel

/-- § 39 Abs 1 Z 5: Übergabe 15. Jänner 2026, sechs Monate: am 15. Juli kein Grund, am 16. schon; bei einer Erstreckung um 36
    Monate gehen die Lesarten nach 36 und vor 42 Monaten auseinander (`offen`). -/
theorem bezugsfrist_grenzen :
    bezugsfristAbgelaufen ⟨2026, 1, 15⟩ 0 ⟨2026, 7, 15⟩ = .nein ∧ bezugsfristAbgelaufen ⟨2026, 1, 15⟩ 0 ⟨2026, 7, 16⟩ = .ja ∧
    bezugsfristAbgelaufen ⟨2026, 1, 15⟩ 36 ⟨2029, 3, 1⟩ = .offen ∧
    bezugsfristAbgelaufen ⟨2026, 1, 15⟩ 30 ⟨2029, 1, 10⟩ = .nein := by decide +kernel

/-- § 39 Abs 2 Satz 2: Bei Sanierungsförderungen ist keiner der Gründe Z 1 bis 5 ein Grund, die Z 6 bis 8 immer. -/
theorem sanierung_nur_z6_bis_8 (t u b : Datum) (e f : Nat) (w m a x y : Bool) (d : Option Datum) :
    grundLiegtVor true t (.nichtVerwendet w) = .nein ∧ grundLiegtVor true t .nichtNach25Vermietet = .nein ∧
    grundLiegtVor true t .zuHoherMietzins = .nein ∧ grundLiegtVor true t (.alteNichtAufgegeben m d a x y b f) = .nein ∧
    grundLiegtVor true t (.nichtBezogen u e) = .nein ∧ grundLiegtVor true t .pflichtenOderAuflagen = .ja ∧
    grundLiegtVor true t .zuschussZweckwidrig = .ja ∧ grundLiegtVor true t .umgewidmetOderVeraendert = .ja := by
  simp [grundLiegtVor, Wertung.ofBool]

example : grundLiegtVor false ⟨2026, 1, 1⟩ (.nichtVerwendet false) = .ja ∧
    grundLiegtVor false ⟨2026, 1, 1⟩ (.nichtVerwendet true) = .nein := by decide

/-- § 39 Abs 1 und 6: Ohne Mahnung, ohne Grund oder mit zu kurzer Nachfrist keine Kündigung; erst nach Ablauf der Nachfrist; bei
    unverschuldetem Zweckwegfall Ermessen. -/
theorem kuendigung_voraussetzungen :
    kuendigung false .ja none 3 false ⟨2026, 9, 1⟩ = .nein ∧
    kuendigung false .nein (some ⟨2026, 1, 13⟩) 3 false ⟨2026, 9, 1⟩ = .nein ∧
    kuendigung false .ja (some ⟨2026, 1, 13⟩) 2 false ⟨2026, 9, 1⟩ = .nein ∧
    kuendigung false .ja (some ⟨2026, 1, 13⟩) 3 false ⟨2026, 4, 13⟩ = .nein ∧
    kuendigung false .ja (some ⟨2026, 1, 13⟩) 3 false ⟨2026, 4, 14⟩ = .ja ∧
    kuendigung false .ja (some ⟨2026, 1, 13⟩) 3 true ⟨2026, 4, 14⟩ = .offen := by decide +kernel

/-- § 39 Abs 1: Endet die Nachfrist rechnerisch am Samstag, 10. April 2027, ist am Sonntag noch nicht zu kündigen, am Dienstag schon. -/
theorem nachfrist_samstag :
    kuendigung false .ja (some ⟨2027, 1, 10⟩) 3 false ⟨2027, 4, 11⟩ = .nein ∧
    kuendigung false .ja (some ⟨2027, 1, 10⟩) 3 false ⟨2027, 4, 13⟩ = .ja := by decide +kernel

/-- § 39 Abs 2 und 3: Anteil nach der Fläche ohne Wohnungseigentum; sechs Monate Frist ab dem 31. August 2026 enden rechnerisch am
    28. Februar 2027 (Sonntag), also am 1. März. -/
theorem kuendigung_folgen :
    kuendigungsanteil 1000000 50 200 false = 250000 ∧ kuendigungsanteil 1000000 50 200 true = 1000000 ∧
    kuendigungsfristEnde ⟨2026, 8, 31⟩ = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) := by decide +kernel

end AustrianLawLean.SbgWFG.Vertrag
