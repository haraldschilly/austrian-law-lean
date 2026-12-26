import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. GVG 1994: Rechtserwerb durch Ausländer (§§ 2 Abs 4, 8, 9)

Fassung: RIS, Oö. Grundverkehrsgesetz 1994, Gesetzesnummer `10000413`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 1 (`LOO40018975`), § 2 (`LOO40022310`), § 8 (`LOO40018980`), § 9 (`LOO40014437`).

Zitate:
* **§ 2 Abs 4 Z 1:** „natürliche Personen, die nicht die österreichische Staatsbürgerschaft besitzen“
* **§ 8 Abs 1:** „Rechtserwerbe gemäß § 1 Abs. 2 durch Ausländer (§ 2 Abs. 4) bedürfen der Genehmigung der Behörde.“
* **§ 8 Abs 4:** „kulturelle oder sozialpolitische Interessen sowie die öffentliche Ordnung oder Sicherheit“
* **§ 8 Abs 5:** „Die vorstehenden Absätze sind nicht anzuwenden, soweit der Anwendung völkerrechtliche Verpflichtungen
  entgegenstehen.“
* **§ 9 Abs 1:** „Die Regelungen des § 8 dieses Landesgesetzes gelten nicht für Staatsangehörige der Mitgliedstaaten der
  Europäischen Union“
* **§ 9 Abs 3:** „Der Nachweis, daß die Voraussetzungen im Sinn des Abs. 1 oder Abs. 2 vorliegen, obliegt dem
  Rechtserwerber.“

## Rechtsprechung

* OGH 2. 9. 2015, 7 Ob 13/15k, RS0130384, `ECLI:AT:OGH0002:2015:RS0130384` (zu § 8 Abs 2 Z 2): »kommt es allein auf die Absicht des Rechtserwerbers und nicht auf den
  übereinstimmenden Parteiwillen an.« Dass auch für die Freizeitfrage des § 9 die Absicht des Erwerbers zählt, ist eine
  **Analogie**. Die Freizeitwohnsitz-Absicht ist deshalb eine Eingabe zum Erwerber
  (`Vorgang.freizeitAbsichtDesErwerbers`, Satz `absicht_des_erwerbers_entscheidet`).
* OGH 2. 9. 2015, 7 Ob 13/15k, RS0130383, `ECLI:AT:OGH0002:2015:RS0130383`: § 8 Abs 2 Z 2 ist »auf einen Bestandvertrag durch eine Kapitalgesellschaft
  nicht von vornherein ausgeschlossen«; `genehmigungNoetig` unterscheidet bei der Bestandnahme nicht nach der Rechtsform.

## Geltungsbeginn

Die Funktionen geben für Rechtsgeschäfte vor dem 1. Juli 2021 `none`: Ab diesem Tag führt das RIS die geltende Fassung des
§ 2; die §§ 8 (ab 28. Juli 2018) und 9 (ab 1. Jänner 2014) sind älter, ihre früheren Fassungen nicht modelliert. § 36 Abs 3
nimmt Rechtstitel vor dem 1. Dezember 1994 überhaupt aus.

## Lesarten

* „Überwiegend“ und „mehrheitlich“ heißt mehr als die Hälfte; „mindestens zur Hälfte“ schließt die Hälfte ein.
* Alle Funktionen setzen einen Rechtserwerb unter Lebenden voraus (§ 1 Abs 2); Erbschaften sind nicht erfasst.
* § 9 Abs 2 letzter Satz (Freizeitwohnsitz): Er nennt nur natürliche Personen, die ihren Wohnsitz in Ausübung der
  Freizügigkeit der Arbeitnehmer oder der Niederlassungsfreiheit im Inland haben. Ob Abs 2 Satz 1 für andere EWR-Berechtigte auch beim Erwerb eines Freizeitwohnsitzes gilt,
  bleibt `offen`.
* § 8 Abs 3 letzter Satz (Grundstücke nach § 30 Abs 6 bis 8a Oö. ROG): „nur dann … wenn“ ist eine weitere notwendige
  Bedingung neben Satz 1.
* § 8 Abs 4: „sind zu genehmigen, wenn“ ist eine hinreichende Bedingung. Das Ergebnis `nein` von `anspruchAufGenehmigung`
  heißt nur: Aus Abs 4 folgt kein Anspruch.

## Befunde

* Bei Gesellschaften zählt beim Ausländerbegriff für die Organe schon die Hälfte, bei der Beteiligung erst mehr (`halbe_organe_genuegen`).
* Die Hypothek einer Bank und die Privatzimmervermietung unterliegen dem Gesetz nicht (`bank_und_privatzimmer`).

## Nicht modelliert

* § 8 Abs 4 Z 1 im Einzelnen (die Voraussetzungen der §§ 4 und 7): als Wertung `waereFuerInlaenderZulaessig`; § 4 in
  `OoeGVG.Genehmigung`.
* § 1 Abs 3 (Ausnahmen vom Geltungsbereich: Eisenbahnbuch, Liegenschaftsteilung, Bodenreform, Förderung).
* § 10 Abs 2 bis 5 (Inhalt und Form des Antrags).
* Der Inhalt von EWR-Abkommen und Staatsverträgen: Die Freiheit und das Entgegenstehen sind Eingaben.
* @nicht-modelliert p2/abs1: Begriff der land- und forstwirtschaftlichen Grundstücke; die Art ist Eingabe (`Grundstueck`).
* @nicht-modelliert p2/abs2: Begriff der Baugrundstücke; die Art ist Eingabe.
* @nicht-modelliert p2/abs3: Begriff der sonstigen Grundstücke; die Art ist Eingabe.
* @nicht-modelliert p2/abs5: Hauptwohnsitz, nur für andere Abschnitte.
* @nicht-modelliert p2/abs6: Begriff des Freizeitwohnsitzes; die Absicht ist Eingabe.
* @nicht-modelliert p2/abs7: nahe Angehörige, für andere Abschnitte.
* @nicht-modelliert p2/abs8: Lebensgefährten, für andere Abschnitte.
* @nicht-modelliert p9/abs3: Nachweis durch den Erwerber; die Voraussetzungen sind als nachgewiesen eingegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 4, 8, 9 Oö. GVG (Ausländer, EU/EWR, Genehmigungspflicht) | `eu_immer_ausgenommen`, `halbe_organe_genuegen`

namespace AustrianLawLean.OoeGVG.Auslaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag (Vertragstag) gilt die modellierte Fassung. -/
def ab : Datum := ⟨2021, 7, 1⟩

/-! ## Wer ist Ausländer (§ 2 Abs 4) -/

/-- § 2 Abs 4 Z 1 bis 5: der Erwerber. Anteile sind in Hundertstelprozent angegeben (5000 ist die Hälfte). -/
inductive Erwerber where
  /-- Z 1: natürliche Person. -/
  | mensch (oesterreicher : Bool)
  /-- Z 2 und 3: juristische Person, eingetragene Personengesellschaft oder rechtsfähige Personengemeinschaft. -/
  | gesellschaft (sitzInOesterreich : Bool) (auslaenderBeteiligung : Nat) (auslaenderOrgane : Nat)
  /-- Z 4: Verein mit Sitz in Österreich. -/
  | verein (auslaenderMitglieder : Nat) (auslaenderLeitung : Nat)
  /-- Z 5: Stiftung oder Fonds mit Sitz in Österreich. -/
  | stiftung (auslaenderBeguenstigt : Nat) (oesterreichischeOrgane : Nat)
  deriving DecidableEq, Repr

/-- § 2 Abs 4: Ist der Erwerber Ausländer? Die Anteile sind in Hundertstelprozent.
    @key p2/abs4 -/
def istAuslaender : Erwerber → Bool
  | .mensch oe => !oe
  | .gesellschaft sitz beteiligung organe => !sitz || decide (5000 < beteiligung) || decide (5000 ≤ organe)
  | .verein mitglieder leitung => decide (5000 < mitglieder) || decide (5000 < leitung)
  | .stiftung beguenstigt oeOrgane => decide (5000 ≤ beguenstigt) || decide (oeOrgane < 5000)

/-- § 2 Abs 4 Z 3: Bei den Organen genügt genau die Hälfte, bei der Beteiligung nicht. -/
theorem halbe_organe_genuegen (a : Nat) (h : a ≤ 5000) :
    istAuslaender (.gesellschaft true a 5000) = true ∧ istAuslaender (.gesellschaft true 5000 4900) = false
      ∧ (istAuslaender (.gesellschaft true a 4900) = false) := by
  have h' : ¬ 5000 < a := by omega
  simp [istAuslaender, h']

/-- Beispiel zu `halbe_organe_genuegen`; beim Verein genügt die Hälfte nicht, bei der Stiftung schon. -/
example : istAuslaender (.gesellschaft true 4000 5000) = true ∧ istAuslaender (.verein 5000 5000) = false
    ∧ istAuslaender (.stiftung 5000 10000) = true ∧ istAuslaender (.stiftung 4900 5000) = false
    ∧ istAuslaender (.gesellschaft false 0 0) = true ∧ istAuslaender (.mensch true) = false := by decide

/-! ## EU und EWR (§ 9) -/

/-- § 9 Abs 2 Z 1 bis 5: Freiheit nach dem EWR-Abkommen, auf die sich die Berechtigung stützt. -/
inductive Freiheit where
  | arbeitnehmer | niederlassung | dienstleistung | aufenthalt | kapital
  deriving DecidableEq, Repr

/-- Der Erwerber und sein Status. -/
structure Person where
  erwerber : Erwerber
  /-- § 9 Abs 1: Staatsangehöriger der EU (oder gleichgestellte juristische Person nach dem AEUV). -/
  unionsGleichgestellt : Bool
  /-- § 9 Abs 2: nachgewiesene Berechtigung nach dem EWR-Abkommen (Abs 3), sonst `none`. -/
  ewr : Option Freiheit
  /-- § 9 Abs 2 letzter Satz: Hat die Person ihren Wohnsitz in Ausübung der Freizügigkeit der Arbeitnehmer oder der
  Niederlassungsfreiheit im Inland? -/
  wohnsitzInAusuebung : Bool
  /-- § 8 Abs 5: Stehen völkerrechtliche Verpflichtungen der Anwendung entgegen? -/
  voelkerrechtSteht : Wertung

/-- § 9 Abs 1 und 2: Gilt § 8 für diese Person beim Erwerb (`freizeit`: zur Schaffung eines Freizeitwohnsitzes) nicht?
    `ja` heißt ausgenommen; `offen`, wo der Text die EWR-Ausnahme beim Freizeitwohnsitz nicht ausdrücklich regelt.
    @key p9/abs1 -/
def ausgenommen (p : Person) (freizeit : Bool) : Wertung :=
  if p.unionsGleichgestellt then .ja
  else if freizeit && (match p.erwerber with | .mensch _ => true | _ => false) && p.wohnsitzInAusuebung then .ja
  else match p.ewr with
    | none => .nein
    | some _ => if freizeit then .offen else .ja

/-- § 9 Abs 1: Für EU-Gleichgestellte gilt § 8 nie, was immer sonst vorliegt.
    @key p9/abs1 -/
theorem eu_immer_ausgenommen (p : Person) (f : Bool) (h : p.unionsGleichgestellt = true) : ausgenommen p f = .ja := by
  simp [ausgenommen, h]

/-- § 9 Abs 2 letzter Satz: Wer als EWR-Arbeitnehmer oder Niedergelassener hier wohnt, braucht für den Freizeitwohnsitz
    keine Genehmigung; wer nur sonst berechtigt ist, bekommt dafür `offen`; ohne Freizeitzweck genügt jede Freiheit.
    @key p9/abs2 -/
theorem ewr_freizeit (f : Freiheit) (w : Wertung) :
    ausgenommen ⟨.mensch false, false, some f, true, w⟩ true = .ja
      ∧ ausgenommen ⟨.mensch false, false, some f, false, w⟩ true = .offen
      ∧ ausgenommen ⟨.mensch false, false, some f, false, w⟩ false = .ja
      ∧ ausgenommen ⟨.mensch false, false, none, true, w⟩ false = .nein := by
  cases f <;> simp [ausgenommen]

/-- Beispiel zu `eu_immer_ausgenommen`: ein Unionsbürger, der einen Freizeitwohnsitz schafft. -/
example : ausgenommen ⟨.mensch false, true, none, false, .offen⟩ true = .ja := eu_immer_ausgenommen _ _ rfl

/-! ## Genehmigungspflicht (§ 8 Abs 1 bis 3a) -/

/-- § 2 Abs 1 bis 3: Art des Grundstücks; bei Grundstücken mit Wohnzweck die Frage des § 30 Abs 6 bis 8a Oö. ROG. -/
inductive Grundstueck where
  | landForst (inLandForstNutzung : Bool) (flaecheSamtBestand : Nat) (andereZweckeDauerhaft : Bool)
  | baugrund
  | sonstig
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Z 1 bis 6: Art des Rechtserwerbs. -/
inductive Art where
  | eigentum | fruchtnutzung | baurecht
  /-- Z 5: Pfandrecht; erfasst nur zugunsten von Nutzungsberechtigten, nicht für Banken oder Versicherungen und nicht,
  wenn es unmittelbar Bestandteil eines genehmigungsbedürftigen Rechtsgeschäfts ist. -/
  | pfandrecht (zugunstenNutzungsberechtigter bankOderVersicherung bestandteilEinesGeschaefts : Bool)
  /-- Z 4: Bestandnahme oder sonstige Überlassung zur Nutzung; nicht die Überlassung in der Privatzimmervermietung. -/
  | bestand (privatzimmer : Bool)
  /-- Z 6: Anteile an Gesellschaften mit Grundbesitz; `mehrheit`: Ausländer erlangen die Anteilsmehrheit. -/
  | anteile (mehrheit : Bool)
  deriving DecidableEq, Repr

/-- Der Erwerbsvorgang. -/
structure Vorgang where
  art : Art
  grund : Grundstueck
  /-- Erfolgt der Erwerb zu Wohnzwecken? -/
  zuWohnzwecken : Bool
  /-- Soll das Bestandrecht ins Grundbuch eingetragen werden? -/
  grundbuchEintragung : Bool
  /-- RS0130384: Absicht des Erwerbers, einen Freizeitwohnsitz zu begründen. -/
  freizeitAbsichtDesErwerbers : Bool
  /-- Liegt das Grundstück in einem Vorbehaltsgebiet? -/
  vorbehaltsgebiet : Bool
  /-- Grundstück im Sinn des § 30 Abs 6 bis 8a Oö. ROG. -/
  rog30 : Bool
  /-- § 1 Abs 3: Eisenbahnbuch, beurkundete Liegenschaftsteilung, Bodenreform oder Förderungsmaßnahme. -/
  ausgenommenNachParagraph1Abs3 : Bool

/-- § 8 Abs 1 bis 3a ohne die Frage, wer erwirbt: Bedarf diese Art des Erwerbs an diesem Grundstück der Genehmigung?
    @key p8/abs1, p8/abs3a -/
def artGenehmigungspflichtig (v : Vorgang) : Bool :=
  match v.art with
  | .eigentum | .fruchtnutzung | .baurecht => true
  | .pfandrecht nutzungsberechtigt bank bestandteil => nutzungsberechtigt && !bank && !bestandteil
  | .anteile mehrheit => mehrheit
  | .bestand true => false
  | .bestand false =>
    match v.grund with
    | .baugrund | .sonstig =>
      v.zuWohnzwecken && (v.grundbuchEintragung || (v.freizeitAbsichtDesErwerbers && v.vorbehaltsgebiet))
    | .landForst nutzung flaeche andere =>
      ((nutzung && decide (10000 < flaeche)) || andere)
        && (!(v.zuWohnzwecken && v.rog30) || v.grundbuchEintragung)

/-- § 8 Abs 1 bis 3a, § 9 und Abs 5: Braucht der Erwerb eine Genehmigung? `none` vor dem Geltungsbeginn des Modells.
    Die Frage, ob der Freizeitwohnsitz geschaffen wird, ist für § 9 `freizeitAbsichtDesErwerbers`.
    @key p8/abs5 -/
def genehmigungNoetig (stichtag : Datum) (p : Person) (v : Vorgang) : Option Wertung :=
  if Datum.lt stichtag ab then none
  else if v.ausgenommenNachParagraph1Abs3 || !istAuslaender p.erwerber || !artGenehmigungspflichtig v then some .nein
  else some (Wertung.und (Wertung.nicht (ausgenommen p v.freizeitAbsichtDesErwerbers))
    (Wertung.nicht p.voelkerrechtSteht))

/-- Wer nicht Ausländer ist, braucht nach § 8 nie eine Genehmigung; wer ausgenommen ist (§ 9), auch nicht.
    @key p8/abs1 -/
theorem inlaender_und_ausgenommene_frei (stichtag : Datum) (p : Person) (v : Vorgang) (hs : Datum.lt stichtag ab = false)
    (h : istAuslaender p.erwerber = false ∨ ausgenommen p v.freizeitAbsichtDesErwerbers = .ja ∨
      v.ausgenommenNachParagraph1Abs3 = true) :
    genehmigungNoetig stichtag p v = some .nein := by
  unfold genehmigungNoetig
  rcases h with h | h | h
  · simp [hs, h]
  · simp only [hs, Bool.false_eq_true, ite_false, h]
    split <;> simp [Wertung.und, Wertung.nicht]
  · simp [hs, h]

/-- § 8 Abs 2 Z 2 und RS0130384: Bei einer Wohnungsmiete ohne Grundbuch zählt im Vorbehaltsgebiet die Absicht des
    Erwerbers, einen Freizeitwohnsitz zu begründen.
    @key p8/abs2 -/
theorem absicht_des_erwerbers_entscheidet (g : Bool) :
    artGenehmigungspflichtig ⟨.bestand false, .baugrund, true, false, g, true, false, false⟩ = g
      ∧ artGenehmigungspflichtig ⟨.bestand false, .baugrund, true, false, g, false, false, false⟩ = false := by
  cases g <;> simp [artGenehmigungspflichtig]

/-- § 8 Abs 3 und 3a: Pacht von Acker über einem Hektar (10 000 m²) braucht die Genehmigung, genau ein Hektar nicht;
    Anteile ohne Mehrheit nicht.
    @key p8/abs3 -/
theorem hektargrenze :
    artGenehmigungspflichtig ⟨.bestand false, .landForst true 10000 false, false, false, false, false, false, false⟩ = false
      ∧ artGenehmigungspflichtig ⟨.bestand false, .landForst true 10001 false, false, false, false, false, false, false⟩ = true
      ∧ artGenehmigungspflichtig ⟨.bestand false, .landForst false 500 true, false, false, false, false, false, false⟩ = true
      ∧ artGenehmigungspflichtig ⟨.bestand false, .landForst true 20000 false, true, false, false, false, true, false⟩ = false
      ∧ artGenehmigungspflichtig ⟨.anteile false, .baugrund, false, false, false, false, false, false⟩ = false := by
  decide

/-- § 1 Abs 2 Z 4 und 5: Eine Hypothek einer Bank und die Privatzimmervermietung fallen nicht darunter.
    @key p8/abs1 -/
theorem bank_und_privatzimmer (g : Grundstueck) :
    artGenehmigungspflichtig ⟨.pfandrecht true true false, g, false, false, false, false, false, false⟩ = false
      ∧ artGenehmigungspflichtig ⟨.bestand true, g, true, true, true, true, false, false⟩ = false := by
  simp [artGenehmigungspflichtig]

/-- Beispiel zu `bank_und_privatzimmer`; ein Pfandrecht zugunsten eines Nutzungsberechtigten ist dagegen erfasst. -/
example : artGenehmigungspflichtig ⟨.pfandrecht true false false, .baugrund, false, false, false, false, false, false⟩ = true
    ∧ artGenehmigungspflichtig ⟨.pfandrecht true false true, .baugrund, false, false, false, false, false, false⟩ = false
    ∧ artGenehmigungspflichtig ⟨.pfandrecht false false false, .baugrund, false, false, false, false, false, false⟩ = false :=
  by decide

/-- Beispiel zu `inlaender_und_ausgenommene_frei` und zur Pflicht: Ein Drittstaatsangehöriger ohne EWR-Recht kauft ein Haus; ohne
    entgegenstehendes Völkerrecht braucht er die Genehmigung. -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, none, false, .nein⟩
      ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = some .ja
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, none, false, .offen⟩
      ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = some .offen
    ∧ genehmigungNoetig ⟨2021, 6, 30⟩ ⟨.mensch false, false, none, false, .nein⟩
      ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = none
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch true, false, none, false, .offen⟩
      ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = some .nein := by decide +kernel

/-! ## Voraussetzungen der Genehmigung (§ 8 Abs 4) -/

/-- § 8 Abs 4: Anspruch auf Genehmigung, wenn alle drei Ziffern erfüllt sind. `nein` heißt: Aus Abs 4 folgt kein Anspruch.
    @key p8/abs4 -/
def anspruchAufGenehmigung (waereFuerInlaenderZulaessig kulturSozialOrdnungBeeintraechtigt
    staatspolitikBeeintraechtigt : Wertung) : Wertung :=
  Wertung.und waereFuerInlaenderZulaessig
    (Wertung.und (Wertung.nicht kulturSozialOrdnungBeeintraechtigt) (Wertung.nicht staatspolitikBeeintraechtigt))

/-- § 8 Abs 4: Steht eine Beeinträchtigung fest, gibt es aus Abs 4 keinen Anspruch, auch wenn der Rest offen ist.
    @key p8/abs4 -/
theorem beeintraechtigung_schadet (a b c : Wertung) (h : b = .ja ∨ c = .ja) : anspruchAufGenehmigung a b c = .nein := by
  rcases h with h | h <;> cases a <;> cases b <;> cases c <;> simp_all [anspruchAufGenehmigung, Wertung.und, Wertung.nicht]

/-- Beispiel zu `beeintraechtigung_schadet`. -/
example : anspruchAufGenehmigung .offen .ja .offen = .nein ∧ anspruchAufGenehmigung .ja .nein .nein = .ja
    ∧ anspruchAufGenehmigung .ja .offen .nein = .offen := by decide

end AustrianLawLean.OoeGVG.Auslaender
