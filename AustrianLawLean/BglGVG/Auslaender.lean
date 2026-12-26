import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bgld. GVG 2007: Rechtserwerb durch ausländische Staatsangehörige (§§ 2 Abs 7, 3, 11, 12)

Fassung: RIS, Burgenländisches Grundverkehrsgesetz 2007 (Bgld. GVG 2007), Gesetzesnummer `20000615`, Fassung vom
26. Dezember 2026, CC BY 4.0. Dokumentnummern: § 2 (`LBG40015595`), § 3 (`LBG40007696`), § 5 (`LBG40016162`),
§ 11 (`LBG40007704`), § 12 (`LBG40015597`).

Zitate:
* **§ 2 Abs 7 Z 1:** „natürliche Personen, die nicht die österreichische Staatsbürgerschaft besitzen“
* **§ 3 Abs 2:** „Soweit sich aus staatsrechtlichen Verpflichtungen ergibt, dass Personen gleich wie inländische
  Staatsangehörige zu behandeln sind, gelten die Regelungen über den Grunderwerb durch ausländische Staatsangehörige
  nicht.“
* **§ 11 Abs 2 Z 2:** „die Rechtserwerberin oder der Rechtserwerber sich seit mindestens zehn Jahren legal in Österreich
  aufhält und nicht ein wichtiges volkswirtschaftliches, wirtschaftliches, soziales oder kulturelles oder sonstiges
  öffentliches Interesse beeinträchtigt wird“
* **§ 11 Abs 3:** „Die vorstehenden Absätze sind nicht anzuwenden, wenn staatsvertragliche Verpflichtungen
  entgegenstehen.“
* **§ 12 Abs 1 Z 2:** „beim gemeinsamen Rechtserwerb durch Ehegatten oder eingetragene Partner oder Lebensgefährten einer
  von ihnen die österreichische Staatsbürgerschaft besitzt oder mit inländischen Staatsangehörigen im Sinne des § 3
  Abs. 1 gleichgestellt ist.“

## Rechtsprechung

Die VwGH-, OGH- und LVwG-Abfragen nach „GVG Bgld 2007 §11“ ergaben am 26. Dezember 2026 keinen Treffer.

## Geltungsbeginn

Die Funktionen geben für Rechtsgeschäfte vor dem 19. Juni 2014 `none`: Ab diesem Tag führt das RIS die geltende Fassung des
§ 5 (auf den § 12 verweist); §§ 2 und 12 gelten seit 1. Jänner 2014, §§ 3 und 11 seit 6. April 2007. Frühere Fassungen sind
nicht modelliert; § 33 wendet auf Rechtsgeschäfte vor dem Inkrafttreten das Grundverkehrsgesetz 1995 an.

## Lesarten

* „Mindestens zur Hälfte“ schließt die Hälfte ein; „überwiegend“ heißt mehr als die Hälfte.
* § 5 Abs 1 Z 1: Das Erbenerfordernis („wenn … unmittelbar gesetzliche Erbin … ist“) gehört nur zum Onkel-Nichte-Fall nach
  „weiters“, nicht zu den übrigen Angehörigen.
* § 11 Abs 2: „nur erteilt werden, wenn“ ist eine notwendige Bedingung: `ja` heißt nur, dass § 11 nicht entgegensteht
  (die Voraussetzungen der §§ 4 oder 7 bleiben unberührt).
* § 11 Abs 2 Z 2: Ist der zehnte Jahrestag am Vertragstag erreicht, ist die Frist erfüllt; wird er erst bis zur Entscheidung
  erreicht, ist das Ergebnis `offen`. Ein bloßer Zeitablauf wird nicht auf den nächsten Werktag verschoben.
* Alle Funktionen setzen Rechtserwerbe unter Lebenden voraus (§ 11 Abs 1).
* Verweise im Text: § 11 Abs 1 verweist für ‚ausländische Staatsangehörige‘ auf § 2 Abs. 3, die Begriffsbestimmung steht
  aber in Abs 7; § 1 Abs 3 nennt § 2 Abs. 1 und 2 für land- und forstwirtschaftliche Grundstücke und Baugrundstücke, die in
  Abs 2 und 5 stehen. Das Modell folgt den Begriffsbestimmungen.

## Befunde

* Stiftungen mit genau halber ausländischer Verwaltung gelten nicht als ausländisch, Gesellschaften mit halber
  ausländischer Beteiligung schon (`haelfte`).
* Zehn Jahre legaler Aufenthalt ersetzen das Landesinteresse, wenn auch kein wichtiges öffentliches Interesse
  beeinträchtigt wird (§ 11 Abs 2 Z 2, `zehn_jahre`).

## Nicht modelliert

* §§ 4 und 7 (Grundstücksarten und Erwerbsarten): Eingabe `erwerbNach4Oder7`; § 4 in `BglGVG.Genehmigung`.
* § 1 Abs 3 (Grundstücke, die nicht unterliegen): in derselben Eingabe enthalten.
* § 5 Abs 1 Z 3 bis 7 und 9 ff sowie § 5 Abs 2 (Feststellungsbescheid, Negativbestätigung).
* Inhalt der EU-, EWR- und Staatsverträge: Freiheit und Verpflichtung sind Eingaben (§ 3 Abs 3: Nachweis durch den Erwerber).
* § 2 Abs 1 bis 6, 8 und 9 (Begriffe, Freizeitwohnsitz, Großbetrieb).
* @nicht-modelliert p2/abs1: Begriff der land- und forstwirtschaftlichen Nutzung, für § 4.
* @nicht-modelliert p2/abs2: land- und forstwirtschaftliche Grundstücke, für § 4.
* @nicht-modelliert p2/abs3: ökologisch verträgliche Nutzung.
* @nicht-modelliert p2/abs4: aufgehoben.
* @nicht-modelliert p2/abs5: Baugrundstücke, für §§ 4 und 7.
* @nicht-modelliert p2/abs6: Freizeitwohnsitz, für den 3. Abschnitt.
* @nicht-modelliert p2/abs8: Großbetrieb, für § 4.
* @nicht-modelliert p2/abs9: Lebensgefährten; die Ausnahme nimmt das Verhältnis als Eingabe.
* @nicht-modelliert p3/abs3: Nachweis durch den Erwerber; die Freiheit ist als nachgewiesene Tatsache eingegeben.
* @nicht-modelliert p12/abs2: sinngemäße Anwendung des § 5 Abs 2 (Feststellungs- und Negativbescheinigung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 11, 12 Bgld. GVG (Ausländer, Gleichstellung, Genehmigung) | `gleichgestellte_frei`, `zehn_jahre`

namespace AustrianLawLean.BglGVG.Auslaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Vertragstag gilt die modellierte Fassung. -/
def ab : Datum := ⟨2014, 6, 19⟩

/-! ## Ausländische Staatsangehörige (§ 2 Abs 7) -/

/-- § 2 Abs 7 Z 1 bis 4; Anteile in Hundertstelprozent (5000 ist die Hälfte). -/
inductive Erwerber where
  | mensch (oesterreicher : Bool)
  /-- Z 2 und 3: juristische Person, Personen- oder Erwerbsgesellschaft. -/
  | gesellschaft (sitzImInland : Bool) (auslaenderBeteiligung : Nat) (auslaenderOrgane : Nat)
  /-- Z 4: Stiftung, Privatstiftung oder Fonds mit Sitz im Inland. -/
  | stiftung (auslaenderBeguenstigt : Nat) (auslaenderVerwaltung : Nat)
  deriving DecidableEq, Repr

/-- § 2 Abs 7: Gilt der Erwerber als ausländischer Staatsangehöriger? Beim Sitz im Inland zählt die Hälfte schon bei
    Beteiligung oder Organen, bei der Verwaltung der Stiftung erst mehr als die Hälfte.
    @key p2/abs7 -/
def istAuslaendisch : Erwerber → Bool
  | .mensch oe => !oe
  | .gesellschaft inland beteiligung organe => !inland || decide (5000 ≤ beteiligung) || decide (5000 ≤ organe)
  | .stiftung beguenstigt verwaltung => decide (5000 ≤ beguenstigt) || decide (5000 < verwaltung)

/-- Gesellschaft mit genau der Hälfte Ausländer ist ausländisch, Stiftung mit halber ausländischer Verwaltung nicht. -/
theorem haelfte : istAuslaendisch (.gesellschaft true 5000 0) = true ∧ istAuslaendisch (.gesellschaft true 4900 4900) = false
    ∧ istAuslaendisch (.stiftung 4900 5000) = false ∧ istAuslaendisch (.stiftung 4900 5100) = true
    ∧ istAuslaendisch (.gesellschaft false 0 0) = true := by decide

/-! ## Gleichstellung und Ausnahmen (§§ 3, 12, 5 Abs 1) -/

/-- § 5 Abs 1 Z 1: Verhältnis zwischen Veräußerer und Erwerber. -/
inductive Verhaeltnis where
  /-- Ehegatten, Partner, Lebensgefährten, Verwandte und Verschwägerte in gerader Linie, Geschwister (auch mit deren
  Partnern), Wahl-, Stief- und Pflegekinder oder -eltern. -/
  | nahe
  /-- Onkel oder Tante und Neffe oder Nichte (samt deren Partnern); `erbe`: eine erwerbende Person ist unmittelbar
  gesetzliche Erbin. -/
  | onkelNichte (erbe : Bool)
  | fremd
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 1, 2 und 8, § 12 Abs 1: die Ausnahmen, die auch für Ausländer gelten. -/
structure Ausnahmen where
  verhaeltnis : Verhaeltnis
  /-- § 5 Abs 1 Z 2: Aufteilung nach Scheidung, Aufhebung oder Trennung zwischen den früheren Partnern. -/
  aufteilungNachTrennung : Bool
  /-- § 5 Abs 1 Z 8: Erwerb durch eine Miteigentümerin oder einen Miteigentümer. -/
  miteigentuemer : Bool
  /-- § 12 Abs 1 Z 2: gemeinsamer Erwerb mit einem Partner, der Österreicher oder nach § 3 Abs 1 gleichgestellt ist. -/
  gemeinsamMitInlaender : Bool

/-- § 12 Abs 1: Eine Genehmigung nach § 11 ist nicht erforderlich.
    @key p12/abs1 -/
def genehmigungsfrei12 (a : Ausnahmen) : Bool :=
  (match a.verhaeltnis with
    | .nahe => true
    | .onkelNichte erbe => erbe
    | .fremd => false)
  || a.aufteilungNachTrennung || a.miteigentuemer || a.gemeinsamMitInlaender

/-- § 5 Abs 1 Z 1: Zwischen Onkel und Nichte nur, wenn eine erwerbende Person unmittelbar gesetzliche Erbin ist
    (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem onkel_nur_als_erbe (e : Bool) : genehmigungsfrei12 ⟨.onkelNichte e, false, false, false⟩ = e := by
  cases e <;> rfl

/-- Person, Gleichstellung und Staatsverträge. -/
structure Person where
  erwerber : Erwerber
  /-- § 3 Abs 1: nachgewiesene Ausübung einer der fünf Freiheiten (EG- oder EWR-Recht). -/
  freiheit : Bool
  /-- § 3 Abs 2 und § 11 Abs 3: Gleichbehandlung kraft Staatsvertrags oder staatsrechtlicher Verpflichtung. -/
  staatsvertrag : Wertung

/-- § 11 Abs 1 und 3, § 3: Braucht der Erwerb eine Genehmigung nach § 11? `erwerbNach4Oder7`: ein Erwerb gemäß §§ 4
    oder 7. Grundstücke, die nach § 1 Abs 3 nicht unterliegen (Eisenbahnbuch; weder land- und forstwirtschaftlich noch
    Baugrund), gehen als `erwerbNach4Oder7 = false` ein. `none` vor dem Geltungsbeginn des Modells.
    @key p11/abs1, p11/abs3 -/
def genehmigungNoetig (stichtag : Datum) (p : Person) (erwerbNach4Oder7 : Bool) (a : Ausnahmen) : Option Wertung :=
  if Datum.lt stichtag ab then none
  else if !istAuslaendisch p.erwerber || p.freiheit || !erwerbNach4Oder7 || genehmigungsfrei12 a then some .nein
  else some (Wertung.nicht p.staatsvertrag)

/-- § 3 Abs 1 und 2: Wer eine Freiheit ausübt oder wen ein Staatsvertrag gleichstellt, braucht keine Genehmigung.
    @key p3/abs1-2 -/
theorem gleichgestellte_frei (stichtag : Datum) (p : Person) (t : Bool) (a : Ausnahmen) (hs : Datum.lt stichtag ab = false)
    (h : p.freiheit = true ∨ p.staatsvertrag = .ja) : genehmigungNoetig stichtag p t a = some .nein := by
  unfold genehmigungNoetig
  rcases h with h | h
  · simp [hs, h]
  · simp only [hs, Bool.false_eq_true, ite_false, h]
    split <;> rfl

/-- Beispiel: Ein US-Bürger kauft von einem Fremden ein Baugrundstück: Genehmigung nötig; vom Onkel, ohne Erbenstellung,
    ebenso; mit einem österreichischen Ehegatten gemeinsam nicht. -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, .nein⟩ true ⟨.fremd, false, false, false⟩ = some .ja
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, .nein⟩ true ⟨.onkelNichte false, false, false, false⟩ = some .ja
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, .nein⟩ true ⟨.fremd, false, false, true⟩ = some .nein
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, .offen⟩ true ⟨.fremd, false, false, false⟩ = some .offen
    ∧ genehmigungNoetig ⟨2014, 6, 18⟩ ⟨.mensch false, false, .nein⟩ true ⟨.fremd, false, false, false⟩ = none := by
  decide +kernel

/-! ## Voraussetzungen (§ 11 Abs 2) -/

/-- § 11 Abs 2: die Tatsachen und Wertungen. -/
structure Antrag where
  /-- Werden staatspolitische Interessen beeinträchtigt? -/
  staatspolitikBeeintraechtigt : Wertung
  /-- Z 1: Interesse des Landes oder einer burgenländischen Gemeinde. -/
  landesinteresse : Wertung
  /-- Z 2: Beginn des legalen Aufenthalts in Österreich, `none` ohne solchen. -/
  legalSeit : Option Datum
  /-- Z 2: Wird ein wichtiges öffentliches Interesse beeinträchtigt? -/
  wichtigesInteresseBeeintraechtigt : Wertung

/-- § 11 Abs 2 Z 2 („sich seit mindestens zehn Jahren legal in Österreich aufhält“): Ist der zehnte Jahrestag des
    Beginns spätestens der Vertragstag, `ja`; liegt er erst zwischen Vertrag und Entscheidung, `offen` (der Text nennt den
    Stichtag nicht); sonst `nein`. -/
def zehnJahre (legalSeit : Option Datum) (stichtag entscheidung : Datum) : Wertung :=
  match legalSeit with
  | some d =>
    if Datum.le (Datum.plusJahre d 10) stichtag then .ja
    else if Datum.le (Datum.plusJahre d 10) entscheidung then .offen else .nein
  | none => .nein

/-- § 11 Abs 2: Steht die Bestimmung der Genehmigung nicht entgegen? `stichtag` ist der Vertragstag, `entscheidung` der Tag
    der Behördenentscheidung. `none` vor dem Geltungsbeginn.
    @key p11/abs2 -/
def nichtEntgegen11 (stichtag entscheidung : Datum) (a : Antrag) : Option Wertung :=
  if Datum.lt stichtag ab then none
  else some (Wertung.und (Wertung.nicht a.staatspolitikBeeintraechtigt)
    (Wertung.oder a.landesinteresse
      (Wertung.und (zehnJahre a.legalSeit stichtag entscheidung) (Wertung.nicht a.wichtigesInteresseBeeintraechtigt))))

/-- Wird ein staatspolitisches Interesse beeinträchtigt, darf nicht genehmigt werden, was sonst auch vorliegt. -/
theorem staatspolitik_schliesst_aus (stichtag entscheidung : Datum) (a : Antrag) (hs : Datum.lt stichtag ab = false)
    (h : a.staatspolitikBeeintraechtigt = .ja) : nichtEntgegen11 stichtag entscheidung a = some .nein := by
  simp [nichtEntgegen11, hs, h, Wertung.und, Wertung.nicht]

/-- § 11 Abs 2 Z 2: genau am zehnten Jahrestag reicht der Aufenthalt, einen Tag früher nicht; wird er bis zur
    Entscheidung voll, bleibt es `offen`. -/
theorem zehn_jahre :
    nichtEntgegen11 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .nein⟩ = some .ja
      ∧ nichtEntgegen11 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .nein⟩ = some .nein
      ∧ nichtEntgegen11 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .nein⟩ = some .offen
      ∧ nichtEntgegen11 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨.nein, .ja, none, .nein⟩ = some .ja
      ∧ nichtEntgegen11 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .offen⟩ = some .offen
      ∧ nichtEntgegen11 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ ⟨.ja, .ja, some ⟨2016, 3, 2⟩, .nein⟩ = some .nein := by
  decide +kernel

/-- Beispiel zu `staatspolitik_schliesst_aus`. -/
example : nichtEntgegen11 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ ⟨.ja, .ja, none, .offen⟩ = some .nein :=
  staatspolitik_schliesst_aus _ _ _ (by decide +kernel) rfl

/-- Beispiel zu `gleichgestellte_frei`. -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, true, .offen⟩ true ⟨.fremd, false, false, false⟩ = some .nein :=
  gleichgestellte_frei _ _ _ _ (by decide +kernel) (Or.inl rfl)

end AustrianLawLean.BglGVG.Auslaender
