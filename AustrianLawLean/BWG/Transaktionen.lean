import AustrianLawLean.BWG.Beteiligung

/-!
# Wesentliche Beteiligungen und Übertragungen (§§ 20c bis 20j BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 20c (`NOR40281387`), § 20d (`NOR40281388`), § 20e (`NOR40281389`), § 20f (`NOR40281390`), § 20g (`NOR40281391`),
§ 20h (`NOR40281392`), § 20i (`NOR40281393`), § 20j (`NOR40281394`).

Zitate:
* **§ 20c Abs 2:** „Für die Zwecke des Abs. 1 gilt eine Beteiligung als wesentlich, wenn sie 15 vH oder mehr der anrechenbaren
  Eigenmittel des interessierten Erwerbers entspricht.“
* **§ 20h:** „Wenn der interessierte Erwerber eine wesentliche Beteiligung entgegen einer Untersagung der FMA gemäß § 20d Abs. 2
  erworben hat, ruhen seine Stimmrechte für jene Aktien oder sonstigen Anteile bis zur Feststellung der FMA, dass der Grund für die
  erfolgte Untersagung nicht mehr besteht.“
* **§ 20i Abs 3:** „… gilt eine Übertragung von Vermögenswerten oder Verbindlichkeiten für ein Unternehmen als wesentlich, wenn sie
  mindestens 10 vH seiner gesamten Vermögenswerte oder Verbindlichkeiten umfasst.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** §§ 20c bis 20j seit 30. Oktober 2026 (BGBl. I Nr. 93/2026). Nach § 107 Abs 123 sind die §§ 20c bis 20p
nicht anzuwenden, wenn der Antrag auf Bewilligung nach § 21 Abs 1 Z 1, 6 oder 7 in der früheren Fassung gestellt wurde (siehe
`BWG/Bewilligungen`). Für andere vorher vereinbarte Vorgänge nennt das Gesetz nichts.

## Rechtsprechung

Zu den neuen Bestimmungen ist keine Entscheidung übernommen.

## Spannungen

### Fünfzehn Prozent: „oder mehr“ oder „überschritten“

**Art:** Wortlaut

**Wortlaut:** § 20c Abs 2 macht eine Beteiligung wesentlich, „wenn sie 15 vH oder mehr“ entspricht; Abs 3 spricht davon, ob
„der in Abs. 2 genannte Schwellenwert nur auf Einzelbasis überschritten“ wird, ebenso § 20f Abs 2 und 4.

**Rechtsprechung:** keine übernommen.

**Modell:** Die Wesentlichkeit beginnt bei genau 15 vH (Abs 2 ist die Definition).

### Schwelle nur auf konsolidierter Lage erreicht

**Art:** Wortlaut

**Wortlaut:** § 20c Abs 3 regelt, wer anzeigt, wenn der Schwellenwert „nur auf Einzelbasis“ oder „auf Einzelbasis und auf Basis der
konsolidierten Lage“ überschritten wird, nicht den Fall nur auf konsolidierter Lage.

**Rechtsprechung:** keine übernommen.

**Modell:** Bei Kreditinstituten ist dieser Fall für beide Behörden `offen`.

### Wer bei einer konzessionierten Finanzholding anzuzeigen ist

**Art:** Wortlaut

**Wortlaut:** § 20c Abs 1 lässt gemäß § 7b konzessionierte Holdinggesellschaften „der FMA“ anzeigen; Abs 4 sagt, die Anzeige
habe „nur an die konsolidierende Aufsichtsbehörde“ zu erfolgen.

**Rechtsprechung:** keine übernommen.

**Modell:** Für diese Holdings folgt das Modell Abs 4: konsolidierende Aufsichtsbehörde; die FMA nur, wenn sie selbst diese ist.

## Befunde

Beim Erwerb einer wesentlichen Beteiligung ruhen die Stimmrechte nur, wenn entgegen einer Untersagung erworben wurde, nicht
schon bei fehlender Anzeige.

**Annahmen:** Beträge in Cent, Quoten als ganzzahliger Vergleich. Bei § 20i Abs 4 zählt der Gesamtbetrag im Nenner unbereinigt;
ergibt sich nur bei bereinigtem Nenner eine Überschreitung, ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert p20c/abs1/satz3: Inhalt der Anzeige.
* @nicht-modelliert p20c/abs3/satz3, p20c/abs5: Pflicht der FMA zur Beurteilung.
* @nicht-modelliert p20d/abs1/satz2: Nichtanwendung des § 13 Abs 3 letzter Satz AVG.
* @nicht-modelliert p20d/abs2/satz2, p20d/abs2/satz4, p20d/abs2/satz5, p20d/abs2/satz6: Versendung des Bescheids (wie `Beteiligung.untersagungVersendetRechtzeitig`), Abschlusstermin, dessen Verlängerung und Bescheid auf Antrag sind wie bei § 20a Abs 2.
* @nicht-modelliert p20d/abs7/satz1: Abstimmung der Behörden.
* @nicht-modelliert p20e/abs2/satz1: Konsultation der Geldwäsche-Stelle.
* @nicht-modelliert p20e/abs3/satz2: Gleichbehandlung mehrerer Erwerber.
* @nicht-modelliert p20e/abs4/satz1, p20e/abs4/satz2, p20e/abs4/satz3, p20e/abs4/satz4: Verordnungsermächtigung der FMA.
* @nicht-modelliert p20f/abs1/satz1, p20f/abs1/z1, p20f/abs1/z2, p20f/abs1/z3, p20f/abs2/satz1, p20f/abs2/satz2, p20f/abs3/satz1, p20f/abs3/satz2, p20f/abs4, p20f/abs5/satz1, p20f/abs5/satz2, p20f/abs5/satz3, p20f/abs5/satz4, p20f/abs5/satz5, p20f/abs5/satz6, p20f/abs5/satz7, p20f/abs6/satz1, p20f/abs6/satz2, p20f/abs7/satz1, p20f/abs7/satz2, p20f/abs8/satz1, p20f/abs8/satz2: reine Zusammenarbeit der Aufsichtsbehörden (Konsultation, gemeinsame Entscheidung, EBA).
* @nicht-modelliert p20g/t1/satz2: Form und Umfang der Anzeige stehen im Satz 1 der Funktion.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20c bis 20j BWG: wesentliche Beteiligung (15 vH der Eigenmittel), Verfahren, wesentliche Übertragung (10 oder 15 vH) | `bwg_wesentlich`, `bwg_uebertragung`, `bwg_uebertragung_genau`

namespace AustrianLawLean.BWG.Transaktionen

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Beurteilungsverfahren
open AustrianLawLean.BWG.Beteiligung
open AustrianLawLean.BWG.Geltungsausnahme

/-- § 20c Abs 2: wesentlich ab 15 vH der anrechenbaren Eigenmittel (Cent). * @key p20c/abs2 -/
def wesentlich (beteiligung eigenmittel : Nat) : Bool := decide (0 < eigenmittel ∧ 15 * eigenmittel ≤ beteiligung * 100)

/-- Der Erwerber nach § 20c. -/
inductive Erwerber where
  /-- Kreditinstitut. -/
  | kreditinstitut
  /-- Nach § 7b konzessionierte Finanzholding oder gemischte Finanzholding. -/
  | holding7b
  /-- In Österreich niedergelassene, nach Art. 21a Abs. 1 der Richtlinie 2013/36/EU zugelassene Holding. -/
  | holding21a
  deriving DecidableEq, Repr

/-- Wem ist anzuzeigen? -/
structure Empfaenger where
  /-- Der FMA. -/
  fma : Wertung
  /-- Der konsolidierenden Aufsichtsbehörde. -/
  konsolidierende : Wertung
  deriving DecidableEq, Repr

/-- § 20c Abs 1, 3 und 4: Wem ist der beabsichtigte Erwerb im Voraus anzuzeigen? `einzeln` und `konsolidiert`: Schwelle auf
    Einzelbasis bzw. auf konsolidierter Lage erreicht. * @key p20c/abs1/satz1
    * @key p20c/abs1/satz2
    * @key p20c/abs3/satz1
    * @key p20c/abs3/satz2
    * @key p20c/abs3/satz4
    * @key p20c/abs4 -/
def empfaenger (s : Sonderstellung) (e : Erwerber) (einzeln konsolidiert fmaIstKonsolidierende : Bool) : Empfaenger :=
  let roh : Empfaenger := match e with
  | .kreditinstitut =>
    if einzeln then ⟨.ja, Wertung.ofBool konsolidiert⟩
    else if konsolidiert then ⟨.offen, .offen⟩
    else ⟨.nein, .nein⟩
  | .holding7b =>
    if konsolidiert then ⟨Wertung.ofBool fmaIstKonsolidierende, .ja⟩ else ⟨.nein, .nein⟩
  | .holding21a =>
    if konsolidiert then ⟨Wertung.ofBool fmaIstKonsolidierende, .ja⟩ else ⟨.nein, .nein⟩
  ⟨unter s roh.fma, unter s roh.konsolidierende⟩

/-- § 20d Abs 1 Satz 1: Bestätigung binnen zehn Arbeitstagen. * @key p20d/abs1/satz1 -/
def bestaetigungWesentlich (k : Kalender) (vollstaendig bestaetigt : Datum) : Wertung :=
  innerhalbArbeitstage k vollstaendig 10 bestaetigt

/-- § 20d Abs 4: Erstreckungsgründe. * @key p20d/abs4/satz1
    * @key p20d/abs4/z1
    * @key p20d/abs4/z2 -/
def erstreckungsgrundWesentlich (zielAusserhalbEwrOderDrittlandRahmen fiuAustauschNoetig : Bool) : Bool :=
  zielAusserhalbEwrOderDrittlandRahmen || fiuAustauschNoetig

/-- § 20d Abs 2, 3, 7: Was gilt am Tag `heute`? * @key p20d/abs2/satz1
    * @key p20d/abs2/satz3
    * @key p20d/abs3/satz1
    * @key p20d/abs3/satz2
    * @key p20d/abs3/satz3
    * @key p20d/abs3/satz4
    * @key p20d/abs7/satz2 -/
def wesentlichErgebnis (k : Kalender) (bestaetigt : Option Datum) (p : Parallel) (grund erstreckt : Bool)
    (a : Option Anforderung) (u : Option Untersagung) (heute : Datum) : Ergebnis :=
  ergebnis k bestaetigt p (hemmungsHoechstdauer grund erstreckt) a u heute

/-- § 20d Abs 5: Betrifft der Erwerb auch eine qualifizierte Beteiligung nach § 20, gilt für beide Beurteilungen das spätere
    Ende. * @key p20d/abs5/satz1
    * @key p20d/abs5/satz2 -/
def gemeinsamesEnde (auchQualifizierteBeteiligung : Bool) (endeWesentlich endeQualifiziert : Datum) : Datum :=
  if auchQualifizierteBeteiligung && Datum.lt endeWesentlich endeQualifiziert then endeQualifiziert else endeWesentlich

/-- § 20d Abs 6: Darf die FMA von einer Beurteilung absehen? Nur gruppenintern oder im institutsbezogenen Sicherungssystem;
    ob sie es tut, ist Ermessen. * @key p20d/abs6 -/
def absehenZulaessig (gleicheGruppe113Abs6 gleichesSicherungssystem113Abs7 : Bool) : Bool :=
  gleicheGruppe113Abs6 || gleichesSicherungssystem113Abs7

/-- § 20e Abs 1: Gibt es berechtigte Gründe zur Untersagung? Anforderungen dauerhaft nicht erfüllbar, Geldwäsche-Verdacht oder
    unvollständige Angaben. * @key p20e/abs1/satz1
    * @key p20e/abs1/z1
    * @key p20e/abs1/z2
    * @key p20e/abs2/satz2 -/
def untersagungsgrundWesentlich (anforderungenNichtErfuellbar geldwaescheVerdacht : Wertung) (unvollstaendig : Bool) : Wertung :=
  untersagungsgrund [anforderungenNichtErfuellbar, geldwaescheVerdacht] unvollstaendig

/-- Was die FMA bei der Beurteilung verlangt. -/
inductive Vorgabe where
  /-- Vorbedingungen an die Höhe des Erwerbs. -/
  | vorbedingungHoehe
  /-- Wirtschaftliche Bedürfnisse des Marktes. -/
  | marktbeduerfnis
  /-- Ein Kriterium des § 20e Abs 1. -/
  | kriterium
  deriving DecidableEq, Repr

/-- § 20e Abs 3 Satz 1: Was darf die FMA verlangen? * @key p20e/abs3/satz1 -/
def vorgabeZulaessig : Vorgabe → Bool
  | .vorbedingungHoehe => false
  | .marktbeduerfnis => false
  | .kriterium => true

/-- § 20g: Muss die beabsichtigte Veräußerung vorher schriftlich angezeigt werden? Der Satz nennt Kreditinstitute und Holdings
    nach § 7b, nicht die nach Art. 21a zugelassenen: dort `offen`. * @key p20g/t1/satz1 -/
def veraeusserungAnzeigepflicht (s : Sonderstellung) (e : Erwerber) (beabsichtigtVeraeussert : Bool) (beteiligung eigenmittel : Nat) : Wertung :=
  unter s ((Wertung.ofBool (beabsichtigtVeraeussert && wesentlich beteiligung eigenmittel)).und (match e with
    | .kreditinstitut => .ja
    | .holding7b => .ja
    | .holding21a => .offen))

/-- § 20h Satz 1: Muss die FMA einschreiten? Bei fehlender Anzeige oder Erwerb entgegen Untersagung. * @key p20h/t1/satz1 -/
def fmaEinschreitenWesentlich (ohneAnzeige gegenUntersagung : Bool) : Bool := ohneAnzeige || gegenUntersagung

/-- § 20h Satz 2: Ruhen die Stimmrechte? Nur bei Erwerb entgegen einer Untersagung, bis zur Feststellung, dass ihr Grund
    weggefallen ist. * @key p20h/t1/satz2 -/
def ruhenWesentlich (s : Sonderstellung) (gegenUntersagung grundWeggefallenFestgestellt : Bool) : Wertung :=
  unter s (Wertung.ofBool (gegenUntersagung && !grundWeggefallenFestgestellt))

/-- § 20i Abs 4: Welche Übertragungen bleiben außer Betracht? -/
inductive Ausnahme where
  /-- Z 1: notleidende Vermögenswerte. -/
  | notleidend
  /-- Z 2: zur Aufnahme in einen Deckungsstock. -/
  | deckungsstock
  /-- Z 3: zur Verbriefung bestimmt. -/
  | verbriefung
  /-- Z 4: Abwicklungsinstrumente (BaSAG, Richtlinie 2014/59/EU). -/
  | abwicklung
  deriving DecidableEq, Repr

/-- Bleibt die Übertragung bei Vermögenswerten (`true`) oder Verbindlichkeiten außer Betracht? Z 1 bis 3 nennen nur
    Vermögenswerte, Z 4 beides. * @key p20i/abs4/satz1
    * @key p20i/abs4/z1
    * @key p20i/abs4/z2
    * @key p20i/abs4/z3
    * @key p20i/abs4/z4 -/
def ausserBetracht : Ausnahme → Bool → Bool
  | .notleidend, vermoegen => vermoegen
  | .deckungsstock, vermoegen => vermoegen
  | .verbriefung, vermoegen => vermoegen
  | .abwicklung, _ => true

/-- Ein Posten: übertragener Betrag, davon außer Betracht, und die gesamten Werte (Cent). -/
structure Posten where
  /-- Übertragen. -/
  uebertragen : Nat
  /-- Davon nach Abs 4 außer Betracht. -/
  davonAusgenommen : Nat
  /-- Gesamte Vermögenswerte oder Verbindlichkeiten. -/
  gesamt : Nat
  deriving DecidableEq, Repr

/-- Erreicht ein Posten die Schwelle `prozent`? Bleibt der Ausschluss auch im Nenner außer Betracht, kann das Ergebnis abweichen:
    dann `offen`. -/
def erreicht (prozent : Nat) (p : Posten) : Wertung :=
  if p.gesamt = 0 ∨ p.gesamt < p.uebertragen ∨ p.uebertragen < p.davonAusgenommen then .offen
  else if prozent * p.gesamt ≤ (p.uebertragen - p.davonAusgenommen) * 100 then .ja
  else if prozent * (p.gesamt - p.davonAusgenommen) ≤ (p.uebertragen - p.davonAusgenommen) * 100 ∧
      0 < p.gesamt - p.davonAusgenommen then .offen
  else .nein

/-- § 20i Abs 3: Schwelle 10 vH, in der Gruppe 15 vH. * @key p20i/abs3/satz1
    * @key p20i/abs3/satz2 -/
def schwelle (innerhalbDerGruppe : Bool) : Nat := if innerhalbDerGruppe then 15 else 10

/-- § 20i Abs 3: Ist die Übertragung wesentlich? Vermögenswerte oder Verbindlichkeiten. Bei Holdings nach § 7b sind die Beträge
    die der konsolidierten Lage. * @key p20i/abs3/satz3 -/
def uebertragungWesentlich (innerhalbDerGruppe : Bool) (vermoegen verbindlichkeiten : Posten) : Wertung :=
  (erreicht (schwelle innerhalbDerGruppe) vermoegen).oder (erreicht (schwelle innerhalbDerGruppe) verbindlichkeiten)

/-- § 20i Abs 1 und 2: Muss vorher schriftlich angezeigt werden? Jedes beteiligte Gruppenunternehmen für sich.
    * @key p20i/abs1/satz1
    * @key p20i/abs2/satz1
    * @key p20i/abs2/satz2 -/
def uebertragungAnzeigepflicht (s : Sonderstellung) (kreditinstitutOderHolding7b : Bool)
    (wesentlichFuerDiesesUnternehmen : Wertung) : Wertung :=
  unter s ((Wertung.ofBool kreditinstitutOderHolding7b).und wesentlichFuerDiesesUnternehmen)

/-- § 20i Abs 1 Satz 2: Bestätigung der FMA binnen zehn Arbeitstagen. * @key p20i/abs1/satz2 -/
def bestaetigungUebertragung (k : Kalender) (erhalten bestaetigt : Datum) : Wertung :=
  innerhalbArbeitstage k erhalten 10 bestaetigt

/-- § 20j: Muss die FMA Maßnahmen ergreifen? * @key p20j/t1 -/
def massnahmenUebertragung (anzeigepflichtig angezeigtVorher : Bool) : Bool := anzeigepflichtig && !angezeigtVorher

/-! ## Beispiele -/

/-- **Wesentliche Beteiligung:** ab genau 15 vH; Anzeigeempfänger je Erwerber; bei Kreditinstituten nur konsolidiert `offen`. -/
theorem bwg_wesentlich :
    wesentlich 1500 10000 = true ∧ wesentlich 1499 10000 = false ∧ wesentlich 0 0 = false ∧ wesentlich 5 0 = false ∧
    empfaenger .keine .kreditinstitut true false false = ⟨.ja, .nein⟩ ∧ empfaenger .keine .kreditinstitut true true false = ⟨.ja, .ja⟩ ∧
    empfaenger .keine .kreditinstitut false true false = ⟨.offen, .offen⟩ ∧ empfaenger .keine .kreditinstitut false false true = ⟨.nein, .nein⟩ ∧
    empfaenger .keine .holding7b true true false = ⟨.nein, .ja⟩ ∧ empfaenger .keine .holding7b true true true = ⟨.ja, .ja⟩ ∧
    empfaenger .keine .holding7b true false true = ⟨.nein, .nein⟩ ∧ empfaenger .keine .holding21a false true false = ⟨.nein, .ja⟩ ∧
    empfaenger .keine .holding21a false false true = ⟨.nein, .nein⟩ ∧
    veraeusserungAnzeigepflicht .keine .kreditinstitut true 1500 10000 = .ja ∧ veraeusserungAnzeigepflicht .keine .kreditinstitut false 1500 10000 = .nein ∧
    veraeusserungAnzeigepflicht .keine .kreditinstitut true 1400 10000 = .nein ∧ veraeusserungAnzeigepflicht .foerderKreditinstitut .kreditinstitut true 1500 10000 = .nein ∧
    empfaenger .foerderKreditinstitut .kreditinstitut true true false = ⟨.nein, .nein⟩ ∧
    empfaenger .investmentgeschaeft .kreditinstitut true false false = ⟨.offen, .nein⟩ ∧
    veraeusserungAnzeigepflicht .keine .holding7b true 1500 10000 = .ja ∧
    veraeusserungAnzeigepflicht .keine .holding21a true 1500 10000 = .offen ∧
    fmaEinschreitenWesentlich true false = true ∧ fmaEinschreitenWesentlich false true = true ∧
    fmaEinschreitenWesentlich false false = false ∧
    ruhenWesentlich .keine true false = .ja ∧ ruhenWesentlich .keine true true = .nein ∧ ruhenWesentlich .keine false false = .nein ∧
    ruhenWesentlich .foerderKreditinstitut true false = .nein ∧ ruhenWesentlich .investmentgeschaeft true false = .offen ∧
    stimmrechteRuhen .keine (some .keineAnzeige) false false = .ja ∧
    erstreckungsgrundWesentlich true false = true ∧ erstreckungsgrundWesentlich false true = true ∧
    erstreckungsgrundWesentlich false false = false ∧
    absehenZulaessig true false = true ∧ absehenZulaessig false true = true ∧ absehenZulaessig false false = false ∧
    gemeinsamesEnde true ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = ⟨2027, 6, 1⟩ ∧ gemeinsamesEnde false ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = ⟨2027, 5, 1⟩ ∧
    gemeinsamesEnde true ⟨2027, 7, 1⟩ ⟨2027, 6, 1⟩ = ⟨2027, 7, 1⟩ ∧
    untersagungsgrundWesentlich .nein .nein false = .nein ∧ untersagungsgrundWesentlich .ja .nein false = .ja ∧
    untersagungsgrundWesentlich .nein .offen false = .offen ∧ untersagungsgrundWesentlich .nein .nein true = .ja ∧
    vorgabeZulaessig .vorbedingungHoehe = false ∧ vorgabeZulaessig .marktbeduerfnis = false ∧ vorgabeZulaessig .kriterium = true := by
  decide +kernel

/-- **Wesentliche Übertragung:** 10 vH, in der Gruppe 15 vH; Notleidendes zählt nicht, bei Verbindlichkeiten nur die Abwicklung. -/
theorem bwg_uebertragung :
    uebertragungWesentlich false ⟨1000, 0, 10000⟩ ⟨0, 0, 10000⟩ = .ja ∧
    uebertragungWesentlich false ⟨999, 0, 10000⟩ ⟨0, 0, 10000⟩ = .nein ∧
    uebertragungWesentlich true ⟨1000, 0, 10000⟩ ⟨0, 0, 10000⟩ = .nein ∧
    uebertragungWesentlich true ⟨1500, 0, 10000⟩ ⟨0, 0, 10000⟩ = .ja ∧
    uebertragungWesentlich false ⟨0, 0, 10000⟩ ⟨1000, 0, 10000⟩ = .ja ∧
    uebertragungWesentlich false ⟨1200, 300, 10000⟩ ⟨0, 0, 10000⟩ = .nein ∧
    uebertragungWesentlich false ⟨2000, 1100, 10000⟩ ⟨0, 0, 10000⟩ = .offen ∧
    uebertragungWesentlich false ⟨1, 0, 0⟩ ⟨0, 0, 10000⟩ = .offen ∧
    ausserBetracht .notleidend true = true ∧ ausserBetracht .notleidend false = false ∧
    ausserBetracht .deckungsstock true = true ∧ ausserBetracht .deckungsstock false = false ∧
    ausserBetracht .verbriefung true = true ∧ ausserBetracht .verbriefung false = false ∧
    ausserBetracht .abwicklung false = true ∧
    uebertragungAnzeigepflicht .keine true .ja = .ja ∧ uebertragungAnzeigepflicht .keine false .ja = .nein ∧
    uebertragungAnzeigepflicht .foerderKreditinstitut true .ja = .nein ∧
    massnahmenUebertragung true false = true ∧ massnahmenUebertragung true true = false ∧
    massnahmenUebertragung false false = false := by
  decide +kernel

/-- **Fristen beim Erwerb der wesentlichen Beteiligung:** wie bei der qualifizierten Beteiligung, mit eigenen Erstreckungsgründen. -/
theorem bwg_wesentlich_frist :
    let k : Kalender := ⟨[], []⟩
    let b : Datum := ⟨2027, 3, 1⟩
    bestaetigungWesentlich k b ⟨2027, 3, 15⟩ = .ja ∧ bestaetigungWesentlich k b ⟨2027, 3, 16⟩ = .nein ∧
    bestaetigungUebertragung k b ⟨2027, 3, 15⟩ = .ja ∧ bestaetigungUebertragung k b ⟨2027, 3, 16⟩ = .nein ∧
    wesentlichErgebnis k (some b) .keines false false none none ⟨2027, 5, 25⟩ = .genehmigt ∧
    wesentlichErgebnis k (some b) (.laeuft b) false false none none ⟨2027, 12, 1⟩ = .laeuft ∧
    wesentlichErgebnis k (some b) .keines true true (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) none ⟨2027, 7, 6⟩ = .genehmigt ∧
    wesentlichErgebnis k (some b) .keines true false (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) none ⟨2027, 6, 22⟩ = .genehmigt := by
  decide +kernel

/-- **Schwellen genau:** 1 Cent Eigenmittel genügt für die Quote; die Übertragungsschwelle zählt auch bei ganzer Masse, am
    Grenzwert und bei ausgeklammerten Posten; in der Gruppe 15 vH; ohne Erstreckungsgrund bleibt es bei 20 Tagen Hemmung. -/
theorem bwg_uebertragung_genau :
    wesentlich 1 1 = true ∧ schwelle true = 15 ∧
    erreicht 10 { uebertragen := 1, davonAusgenommen := 0, gesamt := 1 } = .ja ∧
    erreicht 10 { uebertragen := 100, davonAusgenommen := 0, gesamt := 100 } = .ja ∧
    erreicht 10 { uebertragen := 110, davonAusgenommen := 100, gesamt := 200 } = .offen ∧
    erreicht 10 { uebertragen := 200, davonAusgenommen := 199, gesamt := 200 } = .offen ∧
    erreicht 10 { uebertragen := 100, davonAusgenommen := 100, gesamt := 100 } = .nein ∧
    wesentlichErgebnis ⟨[], []⟩ (some ⟨2027, 3, 1⟩) .keines false true (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) none
      ⟨2027, 6, 22⟩ = .genehmigt := by
  decide +kernel

end AustrianLawLean.BWG.Transaktionen
