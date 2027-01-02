import AustrianLawLean.EisbG.Baugenehmigung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bauartgenehmigung für Schienenfahrzeuge und Sicherungseinrichtungen (§§ 32 bis 33c EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 32 (`NOR40263667`), § 32a (`NOR40263669`), § 32b (`NOR40263670`), § 32c (`NOR40263671`), § 32d (`NOR40263672`), § 32e (`NOR40263673`), § 33 (`NOR40263674`), § 33a (`NOR40176437`), § 33b (`NOR40078972`), § 33c (`NOR40078973`).

* **Vor der Betriebsbewilligung** braucht ein neues, ein verändertes und ein auf andere Bahnen versetztes Schienenfahrzeug eine Bauartgenehmigung. Fahrzeuge des 8. Teiles (Interoperabilität) fallen nicht darunter, ebenso bestimmte Reisezug- und Güterwagen und Anschlussbahn-Triebfahrzeuge auf Übergabefahrten.
* **Genehmigt wird,** wenn das Fahrzeug dem Stand der Technik beim Antrag entspricht; bei Nostalgiefahrzeugen, gebrauchten ausländischen und auf andere Bahnen versetzten Fahrzeugen genügen unter Bedingungen sichere Vorkehrungen.
* **Sicherungstechnik:** Eine Bauartgenehmigung für baugleiche Serien ist möglich, nicht vorgeschrieben.

Genehmigungsfreie Vorhaben und Fahrten (§ 36 Abs 3a und 4) stehen in `EisbG/Betriebsbewilligung.lean`, wer Gutachten erstatten darf in `EisbG/Baugenehmigung.lean`.

## Rechtsprechung

Abfrage am 2. Jänner 2027, RIS-Rechtssätze zu den Normen `EisenbahnG 1957 §32`, `§32a` bis `§32e`, `§33`, `§33a` bis `§33c` (VwGH, VfGH) und `EisbG §…` (OGH).

* **Stand der Technik beim ersten Antrag** (VwGH 2006/03/0169, `ECLI:AT:VWGH:2007:2006030169.X02`): Maßgeblich bleibt der Tag des verfahrenseinleitenden Antrags, auch bei langer Verfahrensdauer; spätere Schreiben mit Unterlagen sind kein neuer Antrag.

Nicht übernommen: Die übrigen Treffer zu §§ 32 und 33 sind zu den früheren §§ 32 bis 36 (Bauentwurf, Bauverhandlung, Enteignung, aufschiebende Wirkung, Beschwerden) ergangen, nicht zu den heutigen Bestimmungen über die Bauartgenehmigung; die OGH-Rechtssätze RS0111133 und RS0111135 betreffen Belehrungs- und Anleitungspflichten der Behörde.

## Annahmen

* § 32 Abs 3, § 32a Abs 5a, § 32b Abs 4, § 32c Abs 1, §§ 32d, 32e und 33 gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar.
* Übergang: Vor der Kundmachung der Novelle BGBl I 125/2006 für Schienenfahrzeuge erteilte Genehmigungen nach § 36 Abs 3 der damaligen Fassung gelten als Bauartgenehmigungen (§ 240 Abs 10), Typenplangenehmigungen für Sicherungseinrichtungen ebenso (§ 240 Abs 9).
* § 32d: Die Frist selbst ist nach der Lage des Falles festzusetzen; gerechnet wird nur, ob verlängert werden muss.

## Nicht modelliert

* @nicht-modelliert 10011302/p32a/abs2: Ermessen über die Zahl der Bauentwurfsausfertigungen.
* @nicht-modelliert 10011302/p33a/abs3: Ermessen über die Zahl der Bauentwurfsausfertigungen.
* @nicht-modelliert 10011302/p32c/abs1/satz1: Inhalt der Bauartgenehmigung; Festlegung von Bahnarten oder Bahnen und Bedingungen durch die Behörde, ohne eigene Voraussetzung.
* @nicht-modelliert 10011302/p32c/abs1/z1: Festlegung nach Arten von Eisenbahnen.
* @nicht-modelliert 10011302/p32c/abs1/z2: Festlegung nach konkreten Eisenbahnen.
* @nicht-modelliert 10011302/p32c/abs1/s1: Bedingungen und Einschränkungen nach Ermessen der Behörde.
* @nicht-modelliert 10011302/p33b/abs2: Festlegung der Bahnarten in der Bauartgenehmigung durch die Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32 bis 33c EisbG: Erforderlichkeit, Ausnahmen, Antrag, Voraussetzungen, Befristung und Erprobung | `eisbg_bauartgenehmigung_ausnahmen`, `eisbg_nostalgie_mit_vorkehrungen`

namespace AustrianLawLean.EisbG.Bauartgenehmigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open EisbG.Baugenehmigung (Gutachter sachverstaendiger imKreis31a)

/-! ## Erforderlichkeit und Ausnahmen (§ 32) -/

/-- Welche Inbetriebnahme es ist. -/
inductive Inbetriebnahme where
  /-- Z 1: einzelne oder baugleiche Fahrzeuge. -/
  | neu
  /-- Z 2: veränderte Fahrzeuge. -/
  | veraendert
  /-- Z 3: bereits bauartgenehmigte, gebrauchte Fahrzeuge auf anderen Bahnarten oder Bahnen. -/
  | gebrauchtAndereBahn
  /-- Anderes, etwa das bereits genehmigte Fahrzeug auf den genehmigten Bahnen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Ausnahmegründe. -/
structure Fahrzeugmerkmale where
  /-- Das Fahrzeug fällt in den Anwendungsbereich des 8. Teiles (Interoperabilität). -/
  achterTeil : Bool
  /-- Abs 2: Reisezug- oder Güterwagen, der internationalen einheitlichen Baumustern entspricht und in einem anderen Staat zugelassen ist. -/
  internationalesBaumusterUndImAuslandZugelassen : Bool
  /-- Abs 3: Triebfahrzeug mit Bauartgenehmigung für Anschlussbahnen auf Übergabe- oder Übernahmefahrten (Z 1 oder 2). -/
  anschlussbahnTriebfahrzeugUebergabefahrt : Bool
  deriving DecidableEq, Repr

/-- Fahrzeug ohne Ausnahme. -/
def musterFahrzeug : Fahrzeugmerkmale := ⟨false, false, false⟩

/-- § 32 Abs 1 bis 3: Ist vor der Betriebsbewilligung eine Bauartgenehmigung erforderlich? `false` heißt: § 32 verlangt sie nicht.
    * @key 10011302/p32/abs1/satz1
    * @key 10011302/p32/abs1/z1
    * @key 10011302/p32/abs1/z2
    * @key 10011302/p32/abs1/z3
    * @key 10011302/p32/abs1/s1
    * @key 10011302/p32/abs2/satz1
    * @key 10011302/p32/abs2/z1
    * @key 10011302/p32/abs2/z2
    * @key 10011302/p32/abs3/satz1
    * @key 10011302/p32/abs3/z1
    * @key 10011302/p32/abs3/z2 -/
def erforderlich (a : Inbetriebnahme) (f : Fahrzeugmerkmale) : Bool :=
  !f.achterTeil && !f.internationalesBaumusterUndImAuslandZugelassen && !f.anschlussbahnTriebfahrzeugUebergabefahrt && a != .sonstige

/-- **Ausnahmen von der Bauartgenehmigung:** Interoperable Fahrzeuge, international normierte Wagen und Übergabefahrten der Anschlussbahn sind frei. -/
theorem eisbg_bauartgenehmigung_ausnahmen :
    erforderlich .neu musterFahrzeug = true ∧ erforderlich .veraendert musterFahrzeug = true ∧ erforderlich .gebrauchtAndereBahn musterFahrzeug = true ∧
    erforderlich .sonstige musterFahrzeug = false ∧ erforderlich .neu { musterFahrzeug with achterTeil := true } = false ∧
    erforderlich .neu { musterFahrzeug with internationalesBaumusterUndImAuslandZugelassen := true } = false ∧
    erforderlich .neu { musterFahrzeug with anschlussbahnTriebfahrzeugUebergabefahrt := true } = false := by decide

/-! ## Antrag (§ 32a) -/

/-- Welches Fahrzeug nach § 32a und § 32b. -/
inductive Fahrzeugklasse where
  /-- Neu oder verändert, nicht unter § 32b Abs 2 bis 4. -/
  | regelfall
  /-- Nostalgieschienenfahrzeug (§ 32b Abs 2). -/
  | nostalgie
  /-- Gebrauchtes ausländisches Fahrzeug (§ 32b Abs 3). -/
  | gebrauchtAuslaendisch
  /-- Genehmigtes gebrauchtes Fahrzeug auf anderen Bahnen (§ 32b Abs 4). -/
  | andereBahn
  deriving DecidableEq, Repr

/-- Beilagen des Antrags. -/
inductive Beilage where
  | bauentwurfDreifach
  /-- Gutachten zum Stand der Technik beim Antrag. -/
  | gutachtenStandBeimAntrag
  /-- Gutachten zum Stand der Technik bei der ersten ausländischen Zulassung. -/
  | gutachtenStandBeiErstzulassung
  /-- Vorkehrungen zur Abweichung vom Stand der Technik. -/
  | vorkehrungen
  deriving DecidableEq, Repr

/-- § 32a Abs 1, 3, 4, 5 und 5a: Was ist beizugeben? `standBeimAntragErfuellt`: Das Fahrzeug entspricht dem Stand der Technik beim Antrag. Von den Gutachten des Abs 3 nimmt der Wortlaut nur die Fahrzeuge des § 32b Abs 2 und 3 aus, nicht die des Abs 4 (andere Bahn).
    * @key 10011302/p32a/abs1
    * @key 10011302/p32a/abs3
    * @key 10011302/p32a/abs4
    * @key 10011302/p32a/abs5/satz1
    * @key 10011302/p32a/abs5/satz2
    * @key 10011302/p32a/abs5a -/
def beilagen (k : Fahrzeugklasse) (standBeimAntragErfuellt : Bool) : List Beilage :=
  [.bauentwurfDreifach] ++
  match k with
  | .regelfall => [.gutachtenStandBeimAntrag]
  | .nostalgie => if standBeimAntragErfuellt then [] else [.vorkehrungen]
  | .andereBahn => [.gutachtenStandBeimAntrag] ++ (if standBeimAntragErfuellt then [] else [.vorkehrungen])
  | .gebrauchtAuslaendisch => [.gutachtenStandBeiErstzulassung, .vorkehrungen]

example : beilagen .regelfall false = [.bauentwurfDreifach, .gutachtenStandBeimAntrag] ∧ beilagen .nostalgie true = [.bauentwurfDreifach] ∧
    beilagen .nostalgie false = [.bauentwurfDreifach, .vorkehrungen] ∧
    beilagen .gebrauchtAuslaendisch true = [.bauentwurfDreifach, .gutachtenStandBeiErstzulassung, .vorkehrungen] ∧
    beilagen .andereBahn false = [.bauentwurfDreifach, .gutachtenStandBeimAntrag, .vorkehrungen] ∧
    beilagen .andereBahn true = [.bauentwurfDreifach, .gutachtenStandBeimAntrag] := by decide

/-- § 32a Abs 6: Darf die Person das Fahrzeuggutachten erstatten? Der Kreis des § 31a Abs 2 samt der Unbefangenheit, dazu Personen aus EU, EWR und Schweiz, die dort für Zulassungsgutachten bestellbar sind (Z 6).
    * @key 10011302/p32a/abs6/satz1
    * @key 10011302/p32a/abs6/z1
    * @key 10011302/p32a/abs6/z2
    * @key 10011302/p32a/abs6/z3
    * @key 10011302/p32a/abs6/z4
    * @key 10011302/p32a/abs6/z5
    * @key 10011302/p32a/abs6/z6 -/
def fahrzeuggutachter (g : Gutachter) (mitPlanungBetraut : Bool) (zweifel : Wertung) : Wertung :=
  match g with
  | .auslaendischerFahrzeugGutachter b => und (.ofBool (b && !mitPlanungBetraut)) (nicht zweifel)
  | g => sachverstaendiger g mitPlanungBetraut zweifel

example : fahrzeuggutachter (.auslaendischerFahrzeugGutachter true) false .nein = .ja ∧
    fahrzeuggutachter (.auslaendischerFahrzeugGutachter false) false .nein = .nein ∧
    fahrzeuggutachter (.auslaendischerFahrzeugGutachter true) true .nein = .nein ∧ fahrzeuggutachter (.ziviltechniker true) false .nein = .ja ∧
    fahrzeuggutachter .sonstige false .nein = .nein := by decide

/-! ## Voraussetzungen (§ 32b) -/

/-- Die Tatsachen zum Stand der Technik. -/
structure Fahrzeugpruefung where
  /-- Entspricht dem Stand der Technik beim Antrag. -/
  standBeimAntrag : Wertung
  /-- Entspricht dem Stand der Technik bei der ersten ausländischen Zulassung. -/
  standBeiErstzulassung : Wertung
  /-- Trotz Abweichung sichern Vorkehrungen Sicherheit und Ordnung. -/
  vorkehrungenSichern : Wertung
  deriving DecidableEq, Repr

/-- § 32b Abs 1 bis 4: Sind die Voraussetzungen erfüllt? `ja` heißt: die Bauartgenehmigung ist zu erteilen.
    * @key 10011302/p32b/abs1
    * @key 10011302/p32b/abs2
    * @key 10011302/p32b/abs3
    * @key 10011302/p32b/abs4 -/
def voraussetzungen (k : Fahrzeugklasse) (p : Fahrzeugpruefung) : Wertung :=
  match k with
  | .regelfall => p.standBeimAntrag
  | .nostalgie | .andereBahn => oder p.standBeimAntrag p.vorkehrungenSichern
  | .gebrauchtAuslaendisch => oder p.standBeimAntrag (und p.standBeiErstzulassung p.vorkehrungenSichern)

/-- **Nostalgiefahrzeuge brauchen nicht den heutigen Stand,** aber sichere Vorkehrungen; das gebrauchte ausländische braucht zusätzlich den Stand bei der Erstzulassung. -/
theorem eisbg_nostalgie_mit_vorkehrungen :
    voraussetzungen .nostalgie ⟨.nein, .nein, .ja⟩ = .ja ∧ voraussetzungen .andereBahn ⟨.nein, .nein, .ja⟩ = .ja ∧
    voraussetzungen .regelfall ⟨.nein, .ja, .ja⟩ = .nein ∧ voraussetzungen .gebrauchtAuslaendisch ⟨.nein, .nein, .ja⟩ = .nein ∧
    voraussetzungen .gebrauchtAuslaendisch ⟨.nein, .ja, .ja⟩ = .ja ∧ voraussetzungen .nostalgie ⟨.nein, .ja, .nein⟩ = .nein ∧
    voraussetzungen .gebrauchtAuslaendisch ⟨.ja, .nein, .nein⟩ = .ja ∧ voraussetzungen .nostalgie ⟨.ja, .nein, .nein⟩ = .ja ∧
    voraussetzungen .regelfall ⟨.offen, .ja, .ja⟩ = .offen := by decide

/-! ## Inbetriebnahme, Befristung, Erprobung (§§ 32c bis 32e) -/

/-- § 32c Abs 2: Berechtigt die Bauartgenehmigung schon vor der Betriebsbewilligung zur Inbetriebnahme? Nur außerhalb von Beförderungen im allgemeinen Personen-, Reisegepäck- oder Güterverkehr. `false` heißt: dieser Absatz berechtigt nicht.
    * @key 10011302/p32c/abs2 -/
def inbetriebnahmeVorBetriebsbewilligung (bauartgenehmigt imAllgemeinenBefoerderungsverkehr : Bool) : Bool :=
  bauartgenehmigt && !imAllgemeinenBefoerderungsverkehr

example : inbetriebnahmeVorBetriebsbewilligung true false = true ∧ inbetriebnahmeVorBetriebsbewilligung true true = false ∧
    inbetriebnahmeVorBetriebsbewilligung false false = false := by decide

/-- Ob die Frist zur Inbetriebnahme zu verlängern ist (§§ 32d, 33c). -/
inductive Fristverlaengerung where
  /-- Zu verlängern, um den Zeitraum ohne maßgebliche Änderung des Standes der Technik. -/
  | zuVerlaengern
  /-- §§ 32d, 33c ordnen keine Verlängerung an. -/
  | keineVerlaengerungspflicht
  | offen
  deriving DecidableEq, Repr

/-- § 32d Satz 2 und § 33c Satz 2: Auf rechtzeitig gestellten Antrag ist zu verlängern, sofern sich der Stand der Technik nicht geändert hat.
    * @key 10011302/p32d/t1/satz2
    * @key 10011302/p33c/t1/satz2 -/
def fristverlaengerung (antragRechtzeitig : Bool) (standDerTechnikGeaendert : Wertung) : Fristverlaengerung :=
  if !antragRechtzeitig then .keineVerlaengerungspflicht else
  match standDerTechnikGeaendert with
  | .nein => .zuVerlaengern
  | .ja => .keineVerlaengerungspflicht
  | .offen => .offen

example : fristverlaengerung true .nein = .zuVerlaengern ∧ fristverlaengerung true .ja = .keineVerlaengerungspflicht ∧
    fristverlaengerung true .offen = .offen ∧ fristverlaengerung false .nein = .keineVerlaengerungspflicht := by decide

/-- § 32d Satz 1 und § 33c Satz 1: Die Genehmigung setzt eine angemessene Frist zur Inbetriebnahme fest. Liegt die Inbetriebnahme innerhalb der Frist? Der letzte Tag zählt mit, ein freier Tag verlängert nicht (Erlaubnisfrist, keine Handlungsfrist).
    * @key 10011302/p32d/t1/satz1
    * @key 10011302/p33c/t1/satz1 -/
def innerhalbFrist (fristEnde inbetriebnahme : AustrianLawLean.Grundlagen.Datum) : Bool := !AustrianLawLean.Grundlagen.Datum.lt fristEnde inbetriebnahme

example : innerhalbFrist ⟨2030, 3, 10⟩ ⟨2030, 3, 10⟩ = true ∧ innerhalbFrist ⟨2030, 3, 10⟩ ⟨2030, 3, 11⟩ = false := by decide +kernel

/-- § 32e: Kann die Behörde eine befristete Erprobung außerhalb der allgemeinen Beförderungen anordnen (samt den Kriterien)? Nur, sofern sie für die Beurteilung notwendig erscheint; dann liegt es im Ermessen (`offen`).
    * @key 10011302/p32e/t1/satz1
    * @key 10011302/p32e/t1/satz2 -/
def erprobungAnordenbar (notwendigZurBeurteilung : Wertung) : Wertung := if notwendigZurBeurteilung = .nein then .nein else .offen

example : erprobungAnordenbar .nein = .nein ∧ erprobungAnordenbar .ja = .offen ∧ erprobungAnordenbar .offen = .offen := by decide

/-! ## Sicherungstechnische Einrichtungen (§§ 33 bis 33b) -/

/-- Was dem Antrag auf Bauartgenehmigung für Sicherungstechnik beizugeben ist. -/
inductive Sicherungsbeilage where
  | bauentwurfDreifach
  | gutachtenStandDerTechnik
  deriving DecidableEq, Repr

/-- § 33 und § 33a Abs 1 Satz 1 und 2: Die Bauartgenehmigung für eine unbestimmte Anzahl baugleicher Einrichtungen ist zulässig und kann beantragt werden; dann sind Bauentwurf und Gutachten beizugeben. Für eine bestimmte Anzahl sieht § 33 sie nicht vor (leere Liste).
    * @key 10011302/p33/t1
    * @key 10011302/p33a/abs1/satz1
    * @key 10011302/p33a/abs1/satz2 -/
def sicherungstechnikBeilagen (unbestimmteAnzahlBaugleich : Bool) : List Sicherungsbeilage :=
  if unbestimmteAnzahlBaugleich then [.bauentwurfDreifach, .gutachtenStandDerTechnik] else []

example : sicherungstechnikBeilagen true = [.bauentwurfDreifach, .gutachtenStandDerTechnik] ∧ sicherungstechnikBeilagen false = [] := by decide

/-- § 33a Abs 2: Das Gutachten zum Stand der Technik samt Arbeitnehmerschutz darf nur erstatten, wer zum Kreis des § 31a Abs 2 Z 1 bis 5 gehört und unbefangen ist.
    * @key 10011302/p33a/abs2/satz1
    * @key 10011302/p33a/abs2/z1
    * @key 10011302/p33a/abs2/z2
    * @key 10011302/p33a/abs2/z3
    * @key 10011302/p33a/abs2/z4
    * @key 10011302/p33a/abs2/z5 -/
def sicherungstechnikGutachter (g : Gutachter) (mitPlanungBetraut : Bool) (zweifel : Wertung) : Wertung :=
  und (.ofBool (imKreis31a g)) (sachverstaendiger g mitPlanungBetraut zweifel)

/-- Das Ergebnis nach § 33b Abs 1. -/
inductive Bauartergebnis where
  | zuErteilen
  | keineErteilungspflicht
  | offen
  deriving DecidableEq, Repr

/-- § 33b Abs 1: Zu erteilen, wenn die Einrichtung dem Stand der Technik beim Antrag entspricht.
    * @key 10011302/p33b/abs1 -/
def sicherungstechnikVoraussetzung (entsprichtStandBeimAntrag : Wertung) : Bauartergebnis :=
  match entsprichtStandBeimAntrag with
  | .ja => .zuErteilen
  | .nein => .keineErteilungspflicht
  | .offen => .offen

example : sicherungstechnikVoraussetzung .ja = .zuErteilen ∧ sicherungstechnikVoraussetzung .nein = .keineErteilungspflicht ∧
    sicherungstechnikVoraussetzung .offen = .offen ∧ sicherungstechnikGutachter (.ziviltechniker true) false .nein = .ja ∧
    sicherungstechnikGutachter (.auslaendischerFahrzeugGutachter true) false .nein = .nein ∧
    sicherungstechnikGutachter .anstaltBundLand true .nein = .nein := by decide

end AustrianLawLean.EisbG.Bauartgenehmigung
