import AustrianLawLean.SbgWFG.Personen

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Einkommen und Haushaltseinkommen (§§ 13 und 14 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 26. Dezember 2026. § 13 (`LSB40030318`, in Kraft
seit 1. Februar 2026), § 14 (`LSB40028955`, seit 1. Jänner 2025). Frühere Fassung des § 13 (1. Jänner 2025 bis 31. Jänner 2026):
`LSB40028954`, gelesen in der Fassung vom 15. Jänner 2026. Beträge in ganzen Cent. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 13 Abs 1 Z 1 und 2 (`LSB40030318`, Auszug):** „bei Einkünften aus nichtselbständiger Arbeit“, „die Bruttobezüge im Sinn des § 25 EStG 1988“, „abzüglich der Einkommensteuer“; die hinzuzurechnenden Beträge heißen „§ 18 Abs 1 bis 6 EStG 1988 (Sonderausgaben)“, „§ 67 Abs 1 bis 2 EStG 1988 (sonstige Bezüge)“ und bei Z 2 auch „§ 10 EStG 1988 (Gewinnfreibetrag)“.
* **§ 13 Abs 1 Z 1 lit b bis 31. Jänner 2026 (`LSB40028954`):** zusätzlich „§ 68 EStG 1988 (steuerfreie Bezüge)“.
* **§ 13 Abs 1 Z 3 (`LSB40030318`):** „bei pauschalierten Land- und Forstwirten: 31 % des zuletzt festgestellten Einheitswertes;“
* **§ 13 Abs 1 Z 6 lit a (`LSB40030318`, Auszug):** „ist – ausgenommen im Fall des § 14 Abs 1 Z 2 lit a – jedenfalls eine Unterhaltsleistung in Höhe von 250 € zu veranschlagen;“
* **§ 13 Abs 1 Z 6 lit b (`LSB40030318`, Auszug):** „ist mindestens von einer Unterhaltsleistung auszugehen, die dem allgemeinen Durchschnittsbedarf eines gleichaltrigen in Österreich lebenden Kindes entspricht.“ „der Hälfte des allgemeinen Durchschnittsbedarfs“.
* **§ 13 Abs 2 (`LSB40030318`, Auszug):** „Nicht als Einkommen im Sinn dieses Abschnitts gelten:“ (achtzehn Ziffern).
* **§ 14 Abs 1 (`LSB40028955`, Auszug):** „beim Zugang zur Förderung: das Einkommen des Förderungswerbers oder der Förderungswerberin und aller sonstigen im Förderungsansuchen namhaft gemachten nahestehenden Personen;“ „mit Ausnahme der zur Haushaltsführung oder Pflege beschäftigten Arbeitnehmer oder Selbstständigen.“ „Wird die Wohnung mit Zustimmung der Landesregierung von anderen Personen verwendet als den Eigentümern, ist das Einkommen ersterer nicht einzurechnen.“
* **§ 50 Abs 1 Z 2 Satz 2 (`LSB40030320`):** „Für Wohnbeihilfen und Annuitätenzuschüsse mit einem Beginn des Gewährungs- bzw Berechnungszeitraums vor dem im § 49 Abs 1 bestimmten Zeitpunkt finden die Bestimmungen des S.WFG 2015 weiterhin Anwendung.“
* **§ 14 Abs 2 (`LSB40028955`, Auszug):** „kann im Fall einer aufrechten Sozialunterstützung“ … „herangezogen werden, soweit der Förderungswerber bzw die Förderungswerberin dem nicht ausdrücklich widerspricht.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025 (§ 49 Abs 1); nach § 50 Abs 1 Z 1 ersetzen die §§ 13 bis 15 auch für ältere Förderungen die
§§ 14 bis 16 S.WFG 2015. § 13 Abs 1 hat seit dem 1. Februar 2026 eine neue Fassung (§ 51 Abs 1, LGBl Nr 5/2026):
`einkommenNichtselbstaendig` und `einkommenSonstige` nehmen den Tag der Berechnung als `stichtag` (**Lesart**) und geben vor 2025
`none`, ebenso bei einer Wohnbeihilfe oder einem Annuitätenzuschuss, deren Gewährungs- oder Berechnungszeitraum vor 2025
begonnen hat (`Zeitraum`; dann gilt nach § 50 Abs 1 Z 2 das S.WFG 2015). Die übrigen Funktionen zu §§ 13 und 14 nehmen diesen
Beginn nicht und beantworten solche alten Beihilfen ebenfalls nicht.

## Rechtsprechung

Abgefragt (26. 12. 2026) mit den Suchworten ‚Salzburger Wohnbauförderungsgesetz Einkommen Unterhalt‘ (VwGH, LVwG, Justiz,
Entscheidungstexte): je keine Treffer.

## Befunde

* **Seit dem 1. Februar 2026 werden die steuerfreien Bezüge nach § 68 EStG bei Veranlagten nicht mehr hinzugerechnet**
  (`paragraph68_fassungen`).
* **Familienbeihilfe, Pflegegeld nach dem Bundespflegegeldgesetz und Ferialverdienst zählen nie** (`swfg_ausgenommen_nie`); ein
  Erwerbseinkommen nur bei minderjährigen Familienmitgliedern nicht (`minderjaehrige`).
* **Nach dem Zugang zählt Haushaltspersonal, das weder Eigentümer noch Mieter ist, nicht zum Haushaltseinkommen**; beim
  Zugang zählt es mit, wenn es als nahestehende Person im Ansuchen genannt ist (`personal_zaehlt_nach_zugang_nicht`).

## Nicht modelliert

* Die Beträge nach dem EStG 1988 selbst (Werbungskosten, Freibeträge, Sonderausgaben, sonstige Bezüge): Eingaben.
* § 13 Abs 1 Z 4 und 5 (steuerfreie Einnahmen, Negativeinkommen) im Betrag: welche Einnahmen darunter fallen, ist eine
  Vorfrage; `einnahmeZaehlt` behandelt nur die Ausschlüsse des Abs 2.
* §§ 15 und 16 (Nachweis des Einkommens, Entbindung vom Bankgeheimnis).
* Der Durchschnittsbedarf eines Kindes: Eingabe (das Gesetz nennt keinen Betrag).

## Lesarten

* **Lesart: Die 250 € und die Durchschnittsbedarfe sind Monatsbeträge** wie die laufenden Unterhaltsleistungen.
* **Lesart zu lit a:** Wird der Anspruch nicht verfolgt oder ohne Gericht vereinbart und liegt die Zahlung über 250 €, sagt der Text
  (‚jedenfalls … in Höhe von 250 €‘) nicht, ob die höhere Zahlung oder die 250 € gelten: `none`. Die Vereinbarung ohne Gericht
  wird auch auf Geschiedene angewandt, die Nichtverfolgung nur auf getrennt Lebende, wie der Satz sie nennt.
* **Lesart zu lit b:** Der Satz zur Doppelresidenz steht nach dem Fall der fehlenden Mitwirkung; ob er nur diesen betrifft, ist
  offen (`none` bei ordnungsgemäß festgesetztem Unterhalt unter der Hälfte). Bei Doppelresidenz ohne Mitwirkung lässt der Text
  ‚mindestens‘ den ganzen Bedarf (Satz 2) und ‚mindestens‘ die Hälfte (Satz 3) zu; unter dem ganzen Bedarf gibt das Modell
  `none`.
* **Lesart zu § 14 Abs 1 (letzter Satz):** ‚Ersterer‘ meint die im Satz zuerst genannten ‚anderen Personen‘: Das Einkommen der
  Verwender, die weder Eigentümer noch Mieter sind, zählt nicht. Die Gegenlesart, ‚ersterer‘ meine die Eigentümer, ist
  grammatisch weniger nahe.
-/

-- Modultabelle: §§ 13, 14 SWFG 2025 | `paragraph68_fassungen`, `unterhalt_ehegatten`, `personal_zaehlt_nach_zugang_nicht`

namespace AustrianLawLean.SbgWFG.Einkommen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgWFG.Personen (gilt)

/-- Seit diesem Tag gilt die neue Fassung des § 13 Abs 1 (§ 51 Abs 1, `LSB40030318`). -/
def neueFassungAb : Datum := ⟨2026, 2, 1⟩

/-! ## § 13 Abs 1 Z 1 bis 3: die Einkünfte, in Cent je Zeitraum -/

/-- § 13 Abs 1 Z 1 lit a: nicht veranlagt: Bruttobezüge abzüglich Werbungskosten, Freibetrag (§ 105 EStG) und Lohnsteuer. -/
def einkommenNichtVeranlagt (brutto werbungskosten freibetrag105 lohnsteuer : Int) : Int :=
  brutto - werbungskosten - freibetrag105 - lohnsteuer

/-- § 50 Abs 1 Z 2: Wofür wird das Einkommen gerechnet? -/
inductive Zeitraum where
  /-- Keine laufende Wohnbeihilfe und kein Annuitätenzuschuss (etwa beim Zugang zu einer Förderung). -/
  | keineBeihilfe
  /-- Wohnbeihilfe oder Annuitätenzuschuss, deren Gewährungs- oder Berechnungszeitraum am `beginn` begonnen hat. -/
  | beihilfeAb (beginn : Datum)
  deriving Repr

/-- § 50 Abs 1 Z 2 Satz 2: Gilt für diesen Zeitraum das neue Recht? -/
def Zeitraum.neuesRecht : Zeitraum → Bool
  | .keineBeihilfe => true
  | .beihilfeAb beginn => gilt beginn

/-- § 13 Abs 1 Z 1 lit b: veranlagte Einkünfte aus nichtselbständiger Arbeit: Einkommen abzüglich Einkommensteuer, zuzüglich
    Sonderausgaben und sonstige Bezüge, bis 31. Jänner 2026 auch die steuerfreien Bezüge nach § 68. Vor 2025 und bei einer
    Beihilfe, die vor 2025 begonnen hat, `none`. -/
def einkommenNichtselbstaendig (stichtag : Datum) (zeitraum : Zeitraum)
    (einkommen est sonderausgaben sonstigeBezuege paragraph68 : Int) : Option Int :=
  if !gilt stichtag || !zeitraum.neuesRecht then none
  else some (einkommen - est + sonderausgaben + sonstigeBezuege +
    (if Datum.lt stichtag neueFassungAb then paragraph68 else 0))

/-- § 13 Abs 1 Z 2: die Zurechnungen bei den anderen Einkunftsarten. -/
structure Zurechnung where
  gewinnfreibetrag : Int
  sonderausgaben : Int
  /-- § 24 Abs 4 EStG: Veräußerungsgewinn Betriebe. -/
  veraeusserungBetrieb : Int
  /-- § 31 Abs 3 EStG: Veräußerungsgewinn Beteiligungen. -/
  veraeusserungBeteiligung : Int
  veranlagungsfreibetrag : Int
  sonstigeBezuege : Int
  deriving Repr

/-- § 13 Abs 1 Z 2: die Summe der Zurechnungen. -/
def Zurechnung.summe (z : Zurechnung) : Int :=
  z.gewinnfreibetrag + z.sonderausgaben + z.veraeusserungBetrieb + z.veraeusserungBeteiligung + z.veranlagungsfreibetrag +
    z.sonstigeBezuege

/-- § 13 Abs 1 Z 2: Einkommen abzüglich Einkommensteuer zuzüglich der Zurechnungen. Vor 2025 und bei einer Beihilfe, die vor
    2025 begonnen hat, `none`. -/
def einkommenSonstige (stichtag : Datum) (zeitraum : Zeitraum) (einkommen est : Int) (z : Zurechnung) : Option Int :=
  if !gilt stichtag || !zeitraum.neuesRecht then none else some (einkommen - est + z.summe)

/-- § 13 Abs 1 Z 3: 31 % des Einheitswerts (abgerundet auf ganze Cent). -/
def einkommenPauschaliert (einheitswert : Nat) : Nat := einheitswert * 31 / 100

/-! ## § 13 Abs 1 Z 6: Unterhalt -/

/-- Die Angaben zu einem Unterhaltsanspruch gegen den Ehegatten oder eingetragenen Partner (§ 13 Abs 1 Z 6 lit a). -/
structure Ehegattenunterhalt where
  /-- Ein vertraglicher, gerichtlicher oder gesetzlicher Anspruch besteht. -/
  anspruch : Bool
  /-- Geschieden (sonst getrennt lebend). -/
  geschieden : Bool
  /-- Der Anspruch wird nicht entsprechend verfolgt. -/
  nichtVerfolgt : Bool
  /-- Eine Vereinbarung wurde ohne Mitwirkung des Gerichts abgeschlossen. -/
  ohneGericht : Bool
  /-- § 14 Abs 1 Z 2 lit a: der im Gesetz ausgenommene Fall. -/
  ausnahme14 : Bool
  /-- Laufend bezogener Betrag in Cent. -/
  bezogen : Nat
  deriving Repr

/-- § 13 Abs 1 Z 6 lit a: die anzusetzende Unterhaltsleistung. Gezählt wird nur, was auf einem Anspruch beruht (ohne Anspruch
    null, auch wenn gezahlt wird). 250 € bei Vereinbarung ohne Gericht oder bei Nichtverfolgung gegen
    den getrennt lebenden Partner. `none`: nicht geregelt (Zahlung über 250 €, oder Nichtverfolgung gegen einen Geschiedenen, den
    der Satz nicht nennt). -/
def unterhaltEhegatte (u : Ehegattenunterhalt) : Option Nat :=
  if !u.anspruch then some 0
  else if u.ausnahme14 || !(u.nichtVerfolgt || u.ohneGericht) then some u.bezogen
  else if u.ohneGericht || !u.geschieden then (if u.bezogen ≤ 25000 then some 25000 else none)
  else if 25000 ≤ u.bezogen then some u.bezogen
  else none

/-- Die Angaben zum Unterhalt eines Kindes (§ 13 Abs 1 Z 6 lit b). -/
structure Kindesunterhalt where
  /-- Die Eltern leben dauernd getrennt. -/
  elternGetrennt : Bool
  /-- Nicht entsprechend verfolgt oder ohne Gericht oder Kinder- und Jugendhilfe vereinbart. -/
  ohneMitwirkung : Bool
  /-- Gemeinsame Obsorge (Doppelresidenz) mit gerichtlich festgelegtem hauptsächlichen Aufenthalt. -/
  doppelresidenz : Bool
  /-- Laufend bezogener Betrag in Cent. -/
  bezogen : Nat
  /-- Allgemeiner Durchschnittsbedarf eines gleichaltrigen Kindes in Cent. -/
  bedarf : Nat
  deriving Repr

/-- § 13 Abs 1 Z 6 lit b: die anzusetzende Leistung. Ohne Mitwirkung bei getrennten Eltern mindestens der Bedarf. Kommt dazu
    die Doppelresidenz (‚mindestens‘ der halbe Bedarf), lässt der Text beides zu: `none`, solange weniger als der ganze Bedarf
    bezogen wird. Die Hälfte wird aufgerundet, damit sie nicht unterschritten wird. Ob der Doppelresidenz-Satz auch bei
    ordnungsgemäß festgesetztem Unterhalt gilt, ist nicht sicher: dann `none`, wenn weniger als die Hälfte bezogen wird.
    Bei nicht dauernd getrennten Eltern zählt nach Satz 1 nur ein gerichtlich oder unter Mitwirkung der Kinder- und Jugendhilfe
    festgesetzter Anspruch; fehlt die Mitwirkung (`ohneMitwirkung`), sagt das Modell `none`. -/
def unterhaltKind (k : Kindesunterhalt) : Option Nat :=
  if !k.elternGetrennt then (if k.ohneMitwirkung then none else some k.bezogen)
  else if k.ohneMitwirkung then
    (if !k.doppelresidenz then some (max k.bezogen k.bedarf)
     else if k.bedarf ≤ k.bezogen then some k.bezogen else none)
  else if k.doppelresidenz && decide (k.bezogen < (k.bedarf + 1) / 2) then none
  else some k.bezogen

/-- § 13 Abs 1 Schlusssatz: Geleisteter oder veranschlagter Unterhalt mindert das Einkommen des Zahlungspflichtigen. -/
def nachUnterhalt (einkommen geleistet : Int) : Int := einkommen - geleistet

/-! ## § 13 Abs 2: was nicht zählt -/

/-- § 13 Abs 2 Z 1 bis 18, und die übrigen Einnahmen. Die Konstruktoren mit Angabe haben eine Bedingung im Gesetz. -/
inductive Einnahme where
  /-- Z 1: Einkünfte nach § 67 Abs 3 bis 8 EStG und die darauf entfallenden Beiträge und Lohnsteuer. -/
  | paragraph67Abs3bis8
  /-- Z 2 -/
  | sozialunterstuetzung
  /-- Z 3 -/
  | grundversorgung
  /-- Z 4 -/
  | familienbeihilfe
  /-- Z 5: Kinderabsetz- und Kinderfreibeträge. -/
  | kinderAbsetzbetrag
  /-- Z 6 -/
  | kinderbetreuungsbeihilfe
  /-- Z 7 -/
  | familienfoerderungLand
  /-- Z 8: Pflegegeld nach dem Bundespflegegeldgesetz. -/
  | pflegegeldBPGG
  /-- Z 9: Pflege- und Betreuungsgelder der Kinder- und Jugendhilfe, Unterhalt und gesetzliche Versorgung für Pflegekinder. -/
  | pflegekinder
  /-- Z 10: Grundwehr- oder Zivildienst. -/
  | wehrOderZivildienst (lebtBeiEltern : Bool)
  /-- Z 11: monatliches Erwerbseinkommen. -/
  | erwerbseinkommen (minderjaehrigesFamilienmitglied : Bool)
  /-- Z 12: Studien- und Schülerbeihilfen. -/
  | studienOderSchuelerbeihilfe (kindBeiEltern : Bool)
  /-- Z 13 -/
  | ferialbeschaeftigung
  /-- Z 14: Heeresentschädigungs-, Kriegsopferversorgungs-, Verbrechensopfer- und Heimopferrentengesetz. -/
  | entschaedigungsleistung
  /-- Z 15 -/
  | heilungskosten
  /-- Z 16 -/
  | schmerzensgeld
  /-- Z 17 -/
  | aufwandsentschaedigung
  /-- Z 18: Abgeltung des AMS für den Mehraufwand von Qualifizierungsmaßnahmen. -/
  | amsMehraufwand
  /-- Jede andere Einnahme. -/
  | andere
  deriving DecidableEq, Repr

/-- § 13 Abs 2: Zählt die Einnahme als Einkommen? (Nur die Ausschlüsse; `andere` heißt: in Abs 2 nicht ausgenommen.) -/
def einnahmeZaehlt : Einnahme → Bool
  | .wehrOderZivildienst lebtBeiEltern => !lebtBeiEltern
  | .erwerbseinkommen minderjaehrig => !minderjaehrig
  | .studienOderSchuelerbeihilfe kindBeiEltern => !kindBeiEltern
  | .andere => true
  | _ => false

/-! ## § 14: Haushaltseinkommen -/

/-- § 14 Abs 1: beim Zugang zur Förderung (Z 1) oder im Übrigen (Z 2). -/
inductive Zeitpunkt where
  | zugang
  | imUebrigen
  deriving DecidableEq, Repr

/-- Die Stellung einer Person zur Förderung und Wohnung. -/
structure Person where
  /-- Förderungswerber oder Förderungswerberin. -/
  werber : Bool
  /-- Im Ansuchen namhaft gemachte nahestehende Person. -/
  nahestehendImAnsuchen : Bool
  /-- Eigentümer (bei Eigentum) oder Mieter (bei Miete). -/
  eigentuemerOderMieter : Bool
  /-- Lebt in der geförderten Wohnung oder ist dort mit Hauptwohnsitz gemeldet. -/
  lebtOderGemeldet : Bool
  /-- Zur Haushaltsführung oder Pflege beschäftigt (Arbeitnehmer oder Selbstständige). -/
  haushaltsOderPflegepersonal : Bool
  /-- Die Wohnung wird mit Zustimmung der Landesregierung von anderen als den Eigentümern verwendet. -/
  andereVerwendenMitZustimmung : Bool
  deriving Repr

/-- § 14 Abs 1: Ist das Einkommen dieser Person beim Haushaltseinkommen einzurechnen? Die Definition ist abschließend (‚gilt‘).
    Verwenden andere die Wohnung mit Zustimmung, zählt nach der Lesart des letzten Satzes (siehe Kopf) das Einkommen der
    Verwender nicht, die weder Eigentümer noch Mieter sind. -/
def einrechnen (z : Zeitpunkt) (p : Person) : Bool :=
  match z with
  | .zugang => p.werber || p.nahestehendImAnsuchen
  | .imUebrigen =>
      if (p.haushaltsOderPflegepersonal || p.andereVerwendenMitZustimmung) && !p.eigentuemerOderMieter then false
      else p.eigentuemerOderMieter || p.lebtOderGemeldet

/-- § 14 Abs 1: das Haushaltseinkommen als Summe der einzurechnenden Einkommen. -/
def haushaltseinkommen (z : Zeitpunkt) : List (Person × Nat) → Nat
  | [] => 0
  | (p, e) :: rest => (if einrechnen z p then e else 0) + haushaltseinkommen z rest

/-- § 14 Abs 2: Wofür die Sozialunterstützung ersetzen kann. -/
inductive Zweck where
  | zugangGefoerderteMietwohnung
  | wohnbeihilfe
  | anderer
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Darf das nach dem Salzburger Sozialunterstützungsgesetz ermittelte Haushaltseinkommen herangezogen werden? Nur beim
    Zugang zur geförderten Mietwohnung und bei der Wohnbeihilfe, bei aufrechter Sozialunterstützung und ohne ausdrücklichen
    Widerspruch. `true` heißt ‚kann‘, nicht ‚muss‘. -/
def sozialunterstuetzungsEinkommenZulaessig (zweck : Zweck) (aufrecht widersprochen : Bool) : Bool :=
  decide (zweck ≠ .anderer) && aufrecht && !widersprochen

/-! ## Sätze -/

/-- § 13 Abs 1 Z 1 lit b: Am 31. Jänner 2026 zählen 100 € steuerfreie Bezüge dazu, am 1. Februar nicht mehr. -/
theorem paragraph68_fassungen :
    einkommenNichtselbstaendig ⟨2026, 1, 31⟩ .keineBeihilfe 3000000 500000 20000 10000 10000 = some 2540000 ∧
    einkommenNichtselbstaendig ⟨2026, 2, 1⟩ (.beihilfeAb ⟨2025, 1, 1⟩) 3000000 500000 20000 10000 10000 = some 2530000 ∧
    einkommenNichtselbstaendig ⟨2026, 2, 1⟩ (.beihilfeAb ⟨2024, 12, 31⟩) 3000000 500000 20000 10000 10000 = none ∧
    einkommenNichtselbstaendig ⟨2024, 12, 31⟩ .keineBeihilfe 3000000 500000 20000 10000 10000 = none := by decide

/-- § 13 Abs 1 Z 1 lit a, Z 2 und Z 3 an Beispielen. -/
theorem einkunftsarten :
    einkommenNichtVeranlagt 3000000 13200 0 400000 = 2586800 ∧
    einkommenSonstige ⟨2026, 3, 1⟩ .keineBeihilfe 4000000 800000 ⟨100000, 20000, 300, 40, 5, 6⟩ = some 3320351 ∧
    einkommenPauschaliert 1000000 = 310000 ∧ einkommenPauschaliert 1 = 0 := by decide

/-- Getrennt lebend, Anspruch, nicht verfolgt, nichts bezogen. -/
def beispielEhegatte : Ehegattenunterhalt := ⟨true, false, true, false, false, 0⟩

/-- § 13 Abs 1 Z 6 lit a: 250 € bei Nichtverfolgung; ohne Anspruch nichts, auch bei Zahlung; beim Geschiedenen ohne Verfolgung nicht geregelt. -/
theorem unterhalt_ehegatten :
    unterhaltEhegatte beispielEhegatte = some 25000 ∧
    unterhaltEhegatte { beispielEhegatte with bezogen := 25000 } = some 25000 ∧
    unterhaltEhegatte { beispielEhegatte with bezogen := 25001 } = none ∧
    unterhaltEhegatte { beispielEhegatte with anspruch := false } = some 0 ∧
    unterhaltEhegatte { beispielEhegatte with anspruch := false, bezogen := 10000 } = some 0 ∧
    unterhaltEhegatte { beispielEhegatte with ausnahme14 := true } = some 0 ∧
    unterhaltEhegatte { beispielEhegatte with nichtVerfolgt := false, bezogen := 10000 } = some 10000 ∧
    unterhaltEhegatte { beispielEhegatte with geschieden := true } = none ∧
    unterhaltEhegatte { beispielEhegatte with geschieden := true, ohneGericht := true } = some 25000 := by decide

/-- Getrennte Eltern, nicht verfolgt, Bedarf 500 €. -/
def beispielKind : Kindesunterhalt := ⟨true, true, false, 0, 50000⟩

/-- § 13 Abs 1 Z 6 lit b: die Mindestbeträge und die offene Lage bei ordnungsgemäßer Festsetzung. -/
theorem unterhalt_kinder :
    unterhaltKind beispielKind = some 50000 ∧ unterhaltKind { beispielKind with bezogen := 60000 } = some 60000 ∧
    unterhaltKind { beispielKind with doppelresidenz := true } = none ∧
    unterhaltKind { beispielKind with doppelresidenz := true, bezogen := 49999 } = none ∧
    unterhaltKind { beispielKind with doppelresidenz := true, bezogen := 50000 } = some 50000 ∧
    unterhaltKind { beispielKind with ohneMitwirkung := false, doppelresidenz := true, bedarf := 50001, bezogen := 25000 } = none ∧
    unterhaltKind { beispielKind with ohneMitwirkung := false, doppelresidenz := true, bedarf := 50001, bezogen := 25001 }
      = some 25001 ∧
    unterhaltKind { beispielKind with elternGetrennt := false } = none ∧
    unterhaltKind { beispielKind with elternGetrennt := false, ohneMitwirkung := false, bezogen := 10000 } = some 10000 ∧
    unterhaltKind { beispielKind with ohneMitwirkung := false, bezogen := 10000 } = some 10000 ∧
    unterhaltKind { beispielKind with ohneMitwirkung := false, doppelresidenz := true, bezogen := 10000 } = none ∧
    unterhaltKind { beispielKind with ohneMitwirkung := false, doppelresidenz := true, bezogen := 25000 } = some 25000 := by decide

/-- § 13 Abs 1 Schlusssatz: Der Unterhaltspflichtige zieht ihn ab. -/
theorem abzug_beim_zahler : nachUnterhalt 3000000 250000 = 2750000 := by decide

/-- § 13 Abs 2: Diese Ziffern gelten ohne Bedingung nie als Einkommen. -/
theorem swfg_ausgenommen_nie :
    [Einnahme.paragraph67Abs3bis8, .sozialunterstuetzung, .grundversorgung, .familienbeihilfe, .kinderAbsetzbetrag,
      .kinderbetreuungsbeihilfe, .familienfoerderungLand, .pflegegeldBPGG, .pflegekinder, .ferialbeschaeftigung,
      .entschaedigungsleistung, .heilungskosten, .schmerzensgeld, .aufwandsentschaedigung, .amsMehraufwand].all
        (fun e => !einnahmeZaehlt e) = true ∧ einnahmeZaehlt .andere = true := by decide

/-- § 13 Abs 2 Z 10 bis 12: die bedingten Ausschlüsse. -/
theorem minderjaehrige :
    einnahmeZaehlt (.erwerbseinkommen true) = false ∧ einnahmeZaehlt (.erwerbseinkommen false) = true ∧
    einnahmeZaehlt (.wehrOderZivildienst true) = false ∧ einnahmeZaehlt (.wehrOderZivildienst false) = true ∧
    einnahmeZaehlt (.studienOderSchuelerbeihilfe true) = false ∧ einnahmeZaehlt (.studienOderSchuelerbeihilfe false) = true := by
  decide

/-- Mieterin, die auch Förderungswerberin ist. -/
def beispielMieterin : Person := ⟨true, false, true, true, false, false⟩

/-- Pflegerin, die in der Wohnung lebt. -/
def beispielPflegerin : Person := ⟨false, false, false, true, true, false⟩

/-- § 14 Abs 1 Z 2: Nach dem Zugang wird das Einkommen der Pflegerin nicht eingerechnet (beim Zugang nur, wenn sie genannt ist). -/
theorem personal_zaehlt_nach_zugang_nicht :
    haushaltseinkommen .imUebrigen [(beispielMieterin, 2000000), (beispielPflegerin, 1500000)] = 2000000 ∧
    haushaltseinkommen .imUebrigen [(beispielMieterin, 2000000), ({ beispielPflegerin with haushaltsOderPflegepersonal := false },
      1500000)] = 3500000 ∧
    haushaltseinkommen .zugang [(beispielMieterin, 2000000), ({ beispielPflegerin with nahestehendImAnsuchen := true },
      1500000)] = 3500000 ∧
    haushaltseinkommen .zugang [(beispielMieterin, 2000000), (beispielPflegerin, 1500000)] = 2000000 := by decide

/-- § 14 Abs 1 letzter Satz: Verwenden andere die Wohnung mit Zustimmung, zählt ihr Einkommen nicht, das der Eigentümer schon. -/
theorem verwendung_durch_andere :
    haushaltseinkommen .imUebrigen [({ beispielMieterin with andereVerwendenMitZustimmung := true }, 1000),
      (⟨false, false, false, true, false, true⟩, 500)] = 1000 ∧
    einrechnen .imUebrigen ⟨false, false, false, true, false, false⟩ = true := by decide

/-- § 14 Abs 2: nur für Zugang zur Mietwohnung und Wohnbeihilfe, bei aufrechter Sozialunterstützung, ohne Widerspruch. -/
theorem sozialunterstuetzung_voraussetzungen :
    sozialunterstuetzungsEinkommenZulaessig .wohnbeihilfe true false = true ∧
    sozialunterstuetzungsEinkommenZulaessig .zugangGefoerderteMietwohnung true false = true ∧
    sozialunterstuetzungsEinkommenZulaessig .anderer true false = false ∧
    sozialunterstuetzungsEinkommenZulaessig .wohnbeihilfe false false = false ∧
    sozialunterstuetzungsEinkommenZulaessig .wohnbeihilfe true true = false := by decide

/-- § 50 Abs 1 Z 2: Auch bei den anderen Einkunftsarten zählen Stichtag und Beginn der Beihilfe je für sich. -/
theorem swfg_sonstige_grenzen :
    einkommenSonstige ⟨2026, 3, 1⟩ (.beihilfeAb ⟨2024, 12, 31⟩) 1 0 ⟨0, 0, 0, 0, 0, 0⟩ = none ∧
    einkommenSonstige ⟨2024, 12, 31⟩ .keineBeihilfe 1 0 ⟨0, 0, 0, 0, 0, 0⟩ = none := by
  decide

end AustrianLawLean.SbgWFG.Einkommen
