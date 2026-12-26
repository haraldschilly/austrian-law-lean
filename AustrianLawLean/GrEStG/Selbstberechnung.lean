import AustrianLawLean.BAO.AufzeichnungenUndKasse
import AustrianLawLean.GrEStG.Anteile
import AustrianLawLean.GrEStG.Erklaerung

/-!
# Grunderwerbsteuer: Selbstberechnung, Fälligkeit, Haftung, Aufbewahrung (§§ 11, 12, 13, 15, 16 GrEStG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 11 (`NOR40254516`), § 12
(`NOR40269934`), § 13 (`NOR40269935`), § 15 (`NOR40218872`), § 16 (`NOR40269936`), alle im RIS bis 31. 12. 2026. Fassungen ab 1. 1. 2027
(BGBl. I Nr. 97/2025, § 18 Anm. 1) in den Dokumenten `NOR40273545` (§ 11), `NOR40273546` (§ 12), `NOR40273547` (§ 13), `NOR40273548`
(§ 15) und `NOR40273549` (§ 16).
Zum Vergleich gelesen: § 11 von 2012 (`NOR40124250`), § 13 von 2012 (`NOR40025109`) und 2016
(`NOR40173909`).

Zitate:
* **§ 11 Abs 1 GrEStG** (bis 2026): „Rechtsanwälte und Notare (Parteienvertreter) sind nach Maßgabe der §§ 12, 13 und 15 befugt, die Steuer für Erwerbsvorgänge, die diesem Bundesgesetz unterliegen, als Bevollmächtigte eines Steuerschuldners selbst zu berechnen, wenn die Selbstberechnung innerhalb der Frist für die Vorlage der Abgabenerklärung (§ 10) erfolgt. Diese Frist ist nicht erstreckbar. Die Anwendung des § 17 ist von der Selbstberechnung ausgenommen.“
* **§ 11 Abs 2 Satz 1 und 2 GrEStG:** „Das Finanzamt Österreich kann die Befugnisse gemäß Abs. 1 mit Bescheid aberkennen, wenn der Parteienverteter vorsätzlich oder wiederholt grob fahrlässig die Bestimmungen der §§ 11, 13 und 15 verletzt. Die Aberkennung kann für mindestens drei Jahre oder unbefristet erfolgen.“
* **§ 11 Abs 2 Satz 4 GrEStG:** „Bei unbefristeter Aberkennung kann frühestens fünf Jahre nach Aberkennung auf Antrag des Parteienvertreters der Aberkennungsbescheid aufgehoben werden, wenn glaubhaft ist, daß der Parteienvertreter in Hinkunft seinen abgabenrechtlichen Pflichten nachkommen wird.“
* **§ 11 Abs 3 GrEStG:** „Der Steuerschuldner hat dem selbstberechnenden Parteienvertreter die Grundlagen für die Selbstberechnung anzugeben und deren Richtigkeit und Vollständigkeit schriftlich zu bestätigen. Entsprechen die der Selbstberechnung zugrundeliegenden Angaben nicht den tatsächlichen Gegebenheiten, haben die in § 9 genannten Personen die Verpflichtungen des § 10 zu erfüllen; § 10 Abs. 1 letzter Satz ist nicht anzuwenden.“
* **§ 12 Satz 1 GrEStG:** „Der Parteienvertreter ist befugt, gegenüber dem Grundbuchsgericht je Erwerbsvorgang elektronisch zu erklären, dass eine Selbstberechnung gemäß § 11 vorgenommen worden ist und die Grunderwerbsteuer sowie die Eintragungsgebühr nach dem Gerichtsgebührengesetz, soweit dieses die gemeinsame Entrichtung mit der Grunderwerbsteuer vorsieht, gemäß § 13 abgeführt werden.“
* **§ 13 Abs 1 Satz 1 GrEStG** (bis 2026): „Parteienvertreter haben für Erwerbsvorgänge, für die sie eine Selbstberechnung vornehmen, spätestens am 15. Tag (Fälligkeitstag) des auf den Kalendermonat (Anmeldungszeitraum), in dem die Selbstberechnung erfolgt, zweitfolgenden Kalendermonats eine Anmeldung über die selbst berechneten Erwerbsvorgänge beim Finanzamt Österreich vorzulegen;“
* **§ 13 Abs 1 Satz 7 und 8 GrEStG:** „Im Zweifel ist bei den betreffenden Steuerschuldnern eine verhältnismäßige Entrichtung anzunehmen.“ und „Die Anmeldung gilt als Abgabenerklärung.“
* **§ 13 Abs 3 GrEStG:** „Ein gemäß § 201 BAO festgesetzter Steuerbetrag hat den im Abs. 1 genannten Fälligkeitstag. Die selbstzuberechnende Steuer ist spätestens am Fälligkeitstag zu entrichten.“
* **§ 13 Abs 4 GrEStG:** „Die Parteienvertreter haften für die Entrichtung der selbstberechneten Steuer.“
* **§ 15 Abs 1 GrEStG:** »sieben Jahre aufzubewahren«, »wenn sie in den Urkundensammlungen des Grundbuchs und des Firmenbuchs (§ 91b GOG) oder Urkundenarchiven von Körperschaften des öffentlichen Rechts (§ 91c GOG) abrufbar sind« und »§ 132 BAO ist anzuwenden.«
* **§ 16 Abs 2 GrEStG:** „Wird die Finanzmarktaufsichtsbehörde (FMA) über den Erwerb oder die Veräußerung eines Anteils an den Stimmrechten gemäß § 130 BörseG 2018, in der jeweils geltenden Fassung, in einem Ausmaß von mindestens 75% unterrichtet, hat sie diesen Umstand dem Finanzamt Österreich ohne unnötigen Aufschub elektronisch mitzuteilen.“
* **§ 210 Abs 3 BAO** (`NOR40013957`, siehe `BAO/Saeumnis`): Fällt ein Fälligkeitstag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, gilt der nächste andere Tag.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §11“ (34 Treffer), „§12“ (5) und „§13“ (5), alle geholt, „§15“ und „§16“ (je 0); VfGH zu § 11
(1, G 202/2014) und § 13 (1, G 57/2013), beide Zurückweisungen von Individualanträgen ohne Aussage zur Sache; OGH aus der Vorbereitung. Entscheidungstexte
nicht gelesen.
* **Befugnis, keine Pflicht (ECLI:AT:VWGH:2017:RA2016160032.L05):** »Da dem Parteienvertreter die Selbstberechnung nicht oblag, sondern er lediglich dazu befugt war (§ 11 Abs. 1 GrEStG und § 10a Abs. 1 KVG), ist er von § 202 Abs. 1 BAO allerdings nicht erfasst«.
* **Haftung für die Entrichtung (ECLI:AT:VWGH:2014:2013160105.X01):** »Nach § 13 Abs. 4 GrEStG und nach § 10a Abs. 8 KVG haftet der Parteienvertreter lediglich für die "Entrichtung" der selbstberechneten Steuer« (er ist nicht Abgabepflichtiger).
* **Selbstberechnung schließt Festsetzung nicht aus (ECLI:AT:VWGH:2022:RA2022160045.L05):** »steht weiteren, auf die Feststellung des - tatsächlichen - Abgabepflichtigen (gemäß § 9 GrEStG 1987)«
  oder auf die richtige Höhe gerichteten Amtshandlungen der Abgabenbehörde nicht entgegen.
* **Vertretung nur für die Selbstberechnung (ECLI:AT:VWGH:2010:2008160170.X02):** »Die gesetzliche Bevollmächtigung von Notaren und Rechtsanwälten betrifft gemäß § 11 Abs. 1 GrEStG nur die Vornahme der Selbstberechnung an sich«.
* **OGH RS0131550 (ECLI:AT:OGH0002:2017:RS0131550):** »Gesetzestext und Materialien zu den §§ 11 f GrEStG lassen keinen Raum für die Annahme, dass es ausreicht, wenn ein Parteienvertreter im Sinn des § 11 GrEStG die Selbstberechnung über Finanz-Online vornimmt und ein nicht durch einen Rechtsanwalt oder Notar vertretener Antragsteller die bei der Selbstberechnung generierte Vorgangsnummer in sein Grundbuchsgesuch aufnimmt.«

## Spannungen

**Wortlautfragen:**
* § 15 Abs 1 in der Fassung ab 2027 verlangt weiter die Bestätigung »gemäß § 11 Abs. 3«; in der neuen Fassung steht in § 11 Abs 3 die Aberkennung, die Bestätigung in
  § 11 Abs 4.
* Die Aberkennung nach § 11 Abs 2 erfasst in der Fassung 2012 (`NOR40124250`) nur Verletzungen der §§ 13 und 15, in der geltenden auch des § 11.
* § 13 in der Fassung ab 2027 enthält keinen Haftungssatz; die alte Fassung ließ die Parteienvertreter haften. BGBl. I Nr. 97/2025 Art 5 Z 8 fasst § 13 neu,
  ohne Haftungssatz (Kundmachung am 23. Dezember 2026 gelesen). `haftet` bleibt dort offen.

## Befunde

* **Gleicher Tag für Erklärung und Selbstberechnung (`selbstberechnung_bis_erklaerungsfrist`):** Die Selbstberechnung muss innerhalb der Erklärungsfrist erfolgen, die Frist ist
  nicht erstreckbar.
* **Fälligkeit nach dem Monat der Selbstberechnung (`grestg_faelligkeit_beispiele`):** Nicht nach dem Monat der Entstehung.
* **Die Anmeldung entfällt ab 2027 (`anmeldung_nur_alte_fassung`).**
* **Haftung am Jahreswechsel (`haftung_grenzen`):** Bei Selbstberechnung im November 2026 (fällig 15. Jänner 2027) ist die Haftung offen.
* **Verteilung der Zahlung erhält die Summe (`verteilung_erhaelt_summe`):** Im Zweifel tragen die Steuerschuldner anteilig.

**Annahmen:** Kalender und Fassung sind Eingaben. Die Aufbewahrung rechnet nach § 132 BAO (`BAO.AufzeichnungenUndKasse`) mit dem Bezugsjahr der Unterlagen.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026, die bei der Review-Behebung geänderten Definitionen (`befugt`, `erklaerungAnGrundbuch`, `anmeldungNoetig`, `haftet`, `aufbewahrung`): 32 gültige Mutanten, 27 getötet, 5 überlebt, alle in `haftet` und gleichwertig (kein Fälligkeitstag liegt um den 1. Jänner 2027).

## Nicht modelliert

* § 12: Form und Inhalt der Selbstberechnungserklärung (Verordnung), die Vorgangsnummer der Fassung ab 2027.
* § 13 Abs 1 Satz 2 bis 6, Abs 2: elektronische Übermittlung, Urkundenarchiv, Verordnungsermächtigung, Angaben in der Anmeldung, Vermerk auf der Urkunde.
* § 15 Abs 2: Prüfungsbefugnis des Finanzamts.
* § 16 Abs 1, Abs 3 nF: Mitteilung der richtigen Bemessungsgrundlage an das Grundbuchsgericht (Pflicht der Behörde) und Verordnungsermächtigung.
* Säumniszuschlag (`BAO/Saeumnis`), Festsetzung nach § 201 BAO (`BAO/Selbstberechnet201`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12, 13, 15, 16 GrEStG (Selbstberechnung, Aberkennung, Erklärung an das Grundbuch, Fälligkeit, Haftung, Aufbewahrung, FMA), § 210 Abs 3 BAO, VwGH 2013/16/0105, OGH RS0131550 | `selbstberechnung_bis_erklaerungsfrist`, `aberkennung_fuenf_jahre`, `verteilung_erhaelt_summe`, `anmeldung_nur_alte_fassung`

namespace AustrianLawLean.GrEStG.Selbstberechnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.GrEStG.Erklaerung (Anlass Frist erklaerungsFrist fristtag)
open AustrianLawLean.GrEStG.Uebergang (Fassung)

/-- Vertretende Berufe. Nur Rechtsanwälte und Notare sind Parteienvertreter. -/
inductive Beruf where
  | rechtsanwalt
  | notar
  | sonstige
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Satz 1: Befugt zur Selbstberechnung sind Rechtsanwälte und Notare „als Bevollmächtigte eines Steuerschuldners“, solange die Befugnis nicht
    aberkannt ist.
    @key 10004531/p11/abs1/satz1 -/
def befugt (b : Beruf) (bevollmaechtigt aberkannt : Bool) : Bool := (b == .rechtsanwalt || b == .notar) && bevollmaechtigt && !aberkannt

/-- § 11 Abs 1 Satz 1 und 2: Ist die Selbstberechnung am Tag `am` rechtzeitig? Sie muss innerhalb der Erklärungsfrist erfolgen, die nicht
    erstreckbar ist; ohne entstandene Schuld oder offene Frist bleibt das Ergebnis offen.
    @key 10004531/p11/abs1/satz2 -/
def selbstberechnungRechtzeitig (k : Kalender) (a : Anlass) (am : Datum) : Wertung :=
  match erklaerungsFrist k a with
  | .bis t => if am.toTag ≤ t then .ja else .nein
  | .laeuftNicht => .offen
  | .offen => .offen

/-- Befund: Schuld im November 2026: Selbstberechnung am 15. Jänner 2027 rechtzeitig, am 16. Jänner nicht; bei offener Schuld offen. -/
theorem selbstberechnung_bis_erklaerungsfrist :
    selbstberechnungRechtzeitig kalender2026 (.steuerschuld (.unbedingt ⟨2026, 11, 3⟩)) ⟨2027, 1, 15⟩ = .ja ∧
    selbstberechnungRechtzeitig kalender2026 (.steuerschuld (.unbedingt ⟨2026, 11, 3⟩)) ⟨2027, 1, 16⟩ = .nein ∧
    selbstberechnungRechtzeitig kalender2026 (.steuerschuld (.genehmigungspflichtig none)) ⟨2027, 1, 16⟩ = .offen ∧
    selbstberechnungRechtzeitig kalender2026 (.steuerschuld (.unbedingt ⟨2009, 1, 1⟩)) ⟨2009, 2, 1⟩ = .offen := by
  decide

/-- Befund: Beide Berufe sind befugt, andere nicht; ohne Bevollmächtigung und nach Aberkennung nicht. -/
theorem grestg_befugnis_beispiele :
    befugt .rechtsanwalt true false = true ∧ befugt .notar true false = true ∧ befugt .sonstige true false = false ∧
    befugt .rechtsanwalt true true = false ∧ befugt .notar false false = false := by
  decide

/-! ## Aberkennung (§ 11 Abs 2) -/

/-- § 11 Abs 2 Satz 1: Aberkennung bei vorsätzlicher oder wiederholt grob fahrlässiger Verletzung der §§ 11, 13 und 15; Ermessen (»kann«), daher
    nur ‚zulässig‘.
    @key 10004531/p11/abs2/satz1 -/
def aberkennungZulaessig (vorsaetzlich wiederholtGrobFahrlaessig : Wertung) : Wertung :=
  Wertung.oder vorsaetzlich wiederholtGrobFahrlaessig

/-- Nicht-Leerheit: Vorsatz genügt, einfache Fahrlässigkeit reicht nicht. -/
theorem aberkennung_beispiele :
    aberkennungZulaessig .ja .nein = .ja ∧ aberkennungZulaessig .nein .nein = .nein ∧ aberkennungZulaessig .nein .offen = .offen := by
  decide

/-- Die Dauer der Aberkennung. -/
inductive Dauer where
  | jahre (n : Nat)
  | unbefristet
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2: Zulässig sind mindestens drei Jahre oder unbefristet.
    @key 10004531/p11/abs2/satz2 -/
def dauerZulaessig : Dauer → Bool
  | .jahre n => decide (3 ≤ n)
  | .unbefristet => true

/-- Befund: Drei Jahre sind die Untergrenze. -/
theorem grestg_dauer_grenze : dauerZulaessig (.jahre 2) = false ∧ dauerZulaessig (.jahre 3) = true ∧ dauerZulaessig .unbefristet = true := by
  decide

/-- § 11 Abs 2 Satz 4: Aufhebung einer unbefristeten Aberkennung auf Antrag, frühestens fünf Jahre nach der Aberkennung und wenn künftige
    Pflichterfüllung glaubhaft ist; Ermessen (»kann«), daher `ja` = zulässig.
    @key 10004531/p11/abs2/satz4 -/
def aufhebungZulaessig (d : Dauer) (aberkannt antrag : Datum) (glaubhaft : Wertung) : Wertung :=
  match d with
  | .jahre _ => .offen
  | .unbefristet => if Datum.lt antrag (Datum.plusJahre aberkannt 5) then .nein else glaubhaft

/-- Befund: Vor Ablauf von fünf Jahren nie, am Tag des Ablaufs schon; die befristete Aberkennung regelt der Satz nicht. -/
theorem aberkennung_fuenf_jahre :
    aufhebungZulaessig .unbefristet ⟨2026, 3, 2⟩ ⟨2031, 3, 1⟩ .ja = .nein ∧
    aufhebungZulaessig .unbefristet ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ .ja = .ja ∧
    aufhebungZulaessig .unbefristet ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ .offen = .offen ∧
    aufhebungZulaessig (.jahre 3) ⟨2026, 3, 2⟩ ⟨2040, 1, 1⟩ .ja = .offen := by
  decide

/-! ## Erklärung an das Grundbuch (§ 12); die unrichtigen Angaben (§ 11 Abs 3) stehen in `Erklaerung.erklaerungPflicht` -/

/-- § 12 Satz 1: Befugnis zur Erklärung an das Grundbuchsgericht: Parteienvertreter, für einen selbst berechneten Vorgang, dessen Steuer (und
    soweit gemeinsam zu entrichten, Gebühr) abgeführt wird.
    @key 10004531/p12/t1/satz1 -/
def erklaerungAnGrundbuch (b : Beruf) (bevollmaechtigt aberkannt selbstberechnet abfuehrung : Bool) : Bool :=
  befugt b bevollmaechtigt aberkannt && selbstberechnet && abfuehrung

/-- Nicht-Leerheit: nur mit Befugnis, Selbstberechnung und Abführung. -/
theorem grundbuchserklaerung_beispiele :
    erklaerungAnGrundbuch .notar true false true true = true ∧ erklaerungAnGrundbuch .sonstige true false true true = false ∧
    erklaerungAnGrundbuch .notar true true true true = false ∧ erklaerungAnGrundbuch .notar true false false true = false ∧
    erklaerungAnGrundbuch .rechtsanwalt true false true false = false ∧ erklaerungAnGrundbuch .notar false false true true = false := by
  decide

/-! ## Fälligkeit, Anmeldung, Haftung (§ 13) -/

/-- § 13 Abs 1 und 3: Fälligkeitstag, der 15. Tag des auf den Monat der Selbstberechnung zweitfolgenden Monats, verschoben nach § 210 Abs 3 BAO;
    er gilt auch für nach § 201 BAO festgesetzte Beträge.
    @key 10004531/p13/abs1/satz1, 10004531/p13/abs3/satz1, 10004531/p13/abs3/satz2 -/
def faelligkeit (k : Kalender) (selbstberechnet : Datum) : Tag := fristtag k selbstberechnet

/-- Befund: Es zählt der Monat der Selbstberechnung; Jahreswechsel und freier Tag (15. August 2026 ist ein Samstag und Feiertag). -/
theorem grestg_faelligkeit_beispiele :
    faelligkeit kalender2026 ⟨2026, 11, 30⟩ = tagNr 2027 1 15 ∧ faelligkeit kalender2026 ⟨2026, 12, 1⟩ = tagNr 2027 2 15 ∧
    faelligkeit kalender2026 ⟨2026, 6, 1⟩ = tagNr 2026 8 17 := by
  decide

/-- Alte Fassung: Anmeldung über die selbst berechneten Vorgänge; ab 2027 sieht § 13 keine Anmeldung mehr vor. `f` ist die Fassung am Tag der
    Selbstberechnung, an der die Pflicht hängt (`Uebergang.verfahrensfassung`, Lesart).
    @key 10004531/p13/abs1/satz1 -/
def anmeldungNoetig : Fassung → Bool
  | .alt => true
  | .neuAb2027 => false

/-- Befund: Die Anmeldung gibt es nur in der alten Fassung. -/
theorem anmeldung_nur_alte_fassung : anmeldungNoetig .alt = true ∧ anmeldungNoetig .neuAb2027 = false := by
  decide

/-- § 13 Abs 4: Haftet der Parteienvertreter für die Entrichtung der am Tag `selbstberechnet` berechneten Steuer? Die Haftung ist materielles Recht,
    maßgeblich ist also die Fassung zur Zeit der Verwirklichung; ob das die Selbstberechnung oder die Nichtentrichtung am Fälligkeitstag ist, ist nicht
    entschieden: beide Lesarten, `offen`, wo sie auseinanderfallen (Selbstberechnung 2026, fällig 2027). Ab 2027 enthält § 13 keinen Haftungssatz
    (BGBl. I Nr. 97/2025), ob anderes Recht haftbar macht, ist offen.
    @key 10004531/p13/abs4 -/
def haftet (k : Kalender) (selbstberechnet : Datum) : Wertung :=
  if Datum.lt selbstberechnet (Uebergang.stichtag .verfahren2027) && faelligkeit k selbstberechnet < tagNr 2027 1 1 then .ja else .offen

/-- Befund: Selbstberechnung im Oktober 2026 (fällig 15. Dezember): Haftung; im November 2026 (fällig 15. Jänner 2027) und ab 2027 offen. -/
theorem haftung_grenzen :
    haftet kalender2026 ⟨2026, 10, 31⟩ = .ja ∧ haftet kalender2026 ⟨2026, 11, 1⟩ = .offen ∧
    haftet kalender2026 ⟨2027, 1, 1⟩ = .offen := by
  decide

/-- § 13 Abs 1 Satz 7: Im Zweifel verhältnismäßig: Zähler der Anteile der Zahlung je Steuerschuldner (Cent mal Cent), gemeinsamer Nenner ist die
    Summe der Steuerbeträge. Der Text nennt keine Rundung, darum keine.
    @key 10004531/p13/abs1/satz7 -/
def verteilung (zahlung : Nat) (schulden : List Nat) : List Nat := schulden.map (zahlung * ·)

private theorem grestg_summe_mal (z : Nat) : ∀ l : List Nat, (l.map (z * ·)).sum = z * l.sum
  | [] => by simp
  | a :: l => by simp [grestg_summe_mal z l, Nat.mul_add]

/-- Befund: Die Anteile ergeben zusammen die Zahlung (Summe der Zähler durch die Summe der Schulden). -/
theorem verteilung_erhaelt_summe (zahlung : Nat) (schulden : List Nat) :
    (verteilung zahlung schulden).sum = zahlung * schulden.sum := grestg_summe_mal zahlung schulden

/-- Nicht-Leerheit: 300 Cent auf zwei Schuldner mit 100 und 500 Cent: 50 und 250 Cent (Nenner 600). -/
theorem grestg_verteilung_beispiel : verteilung 300 [100, 500] = [30000, 150000] ∧ 30000 / 600 = 50 ∧ 150000 / 600 = 250 := by
  decide

/-! ## Aufbewahrung, FMA (§§ 15, 16) -/

/-- Ob der Parteienvertreter die Unterlagen aufbewahren muss. -/
inductive Aufbewahrung where
  /-- Die Pflicht entfällt, weil die Unterlagen in den Urkundensammlungen oder -archiven abrufbar sind. -/
  | entfaelltWeilAbrufbar
  /-- Sonst nach § 132 BAO. -/
  | nachBao (s : BAO.AufzeichnungenUndKasse.Status)
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Aufbewahrungspflicht für die Unterlagen: entfällt, wenn sie abrufbar sind; sonst § 132 BAO mit dem Bezugsjahr (sieben Jahre, länger bei
    anhängigem Verfahren).
    @key 10004531/p15/abs1/satz1, 10004531/p15/abs1/satz2, 10004531/p15/abs1/satz3 -/
def aufbewahrung (abrufbar : Bool) (bezugsjahr jahr : Nat) (v : BAO.AufzeichnungenUndKasse.Verfahren) : Aufbewahrung :=
  if abrufbar then .entfaelltWeilAbrufbar
  else .nachBao (BAO.AufzeichnungenUndKasse.status [.baoBeleg bezugsjahr] jahr v)

/-- Nicht-Leerheit: sieben Jahre ab dem Ende des Bezugsjahrs, abrufbare Unterlagen entfallen, ein Verfahren verlängert. -/
theorem grestg_aufbewahrung_beispiele :
    aufbewahrung false 2026 2033 ⟨.nein, .nein⟩ = .nachBao .aufbewahren ∧
    aufbewahrung false 2026 2034 ⟨.nein, .nein⟩ = .nachBao .gepruefteFristenAbgelaufen ∧
    aufbewahrung false 2026 2034 ⟨.ja, .nein⟩ = .nachBao .aufbewahren ∧
    aufbewahrung true 2026 2027 ⟨.ja, .nein⟩ = .entfaelltWeilAbrufbar := by
  decide

/-- § 16 Abs 2: Mitteilungspflicht der FMA ab 75 Prozent der Stimmrechte (Schwelle wie bei der Anteilsvereinigung, § 1 Abs 3).
    @key 10004531/p16/abs2 -/
def fmaMeldet (stimmrechtePromille : Nat) : Bool := decide (Anteile.schwelle ≤ stimmrechtePromille)

/-- Befund: 75 Prozent lösen die Mitteilung aus, 74,9 nicht. -/
theorem fma_grenze : fmaMeldet 749 = false ∧ fmaMeldet 750 = true := by decide

/-! @nicht-modelliert 10004531/p11/abs2/satz3: Verständigung der Präsidenten der Oberlandesgerichte; Pflicht der Behörde.
    @nicht-modelliert 10004531/p12/t1/satz2: Verordnung über Form, Inhalt und Übermittlungsweg.
    @nicht-modelliert 10004531/p13/abs1/satz2: Elektronische Form der Selbstberechnung und Anmeldung.
    @nicht-modelliert 10004531/p13/abs1/satz3: Urkundenarchiv; technisches Verfahren.
    @nicht-modelliert 10004531/p13/abs1/satz4: Lesezugriff der Abgabenbehörden.
    @nicht-modelliert 10004531/p13/abs1/satz5: Verordnungsermächtigung.
    @nicht-modelliert 10004531/p13/abs1/satz6: Inhaltliche Angaben der Anmeldung.
    @nicht-modelliert 10004531/p13/abs1/satz8: Die Anmeldung gilt als Abgabenerklärung; Gleichstellung im Verfahren.
    @nicht-modelliert 10004531/p13/abs2: Vermerk auf der Urkunde.
    @nicht-modelliert 10004531/p13/abs2/satz1: Vermerk auf der Urkunde über die Selbstberechnung.
    @nicht-modelliert 10004531/p13/abs2/satz2: Vermerk bei elektronischer Urkunde.
    @nicht-modelliert 10004531/p15/abs2: Prüfungsbefugnis des Finanzamts.
    @nicht-modelliert 10004531/p16/abs1: Mitteilung an das Grundbuchsgericht; Pflicht der Behörde.
    @nicht-modelliert 10004531/p16/abs1/satz1: Pflicht der Behörde zur Mitteilung.
    @nicht-modelliert 10004531/p16/abs1/satz2: Verordnung über Form und Übermittlungsweg. -/

end AustrianLawLean.GrEStG.Selbstberechnung
