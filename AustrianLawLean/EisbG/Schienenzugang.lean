import AustrianLawLean.EisbG.Genehmigung
import AustrianLawLean.EisbG.Zugangsausnahmen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Zugang zur Infrastruktur, zu Serviceeinrichtungen und -leistungen (§§ 56 bis 58b EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027, CC BY 4.0. § 56 (`NOR40176448`), § 57 (`NOR40263686`), § 57a (`NOR40176513`), § 57b (`NOR40176450`), § 57c (`NOR40241087`), § 58 (`NOR40176452`), § 58a (`NOR40241088`), § 58b (`NOR40176515`).

* **Zwei Kreise:** Zugangsberechtigte (§ 57) sind Eisenbahnverkehrsunternehmen mit Sitz in EU oder EWR; Fahrwegkapazitätsberechtigte (§ 57a) sind auch andere mit Interesse, etwa Verlader und Behörden.
* **Einschränkung:** kein Personenverkehr, der einen gemeinwirtschaftlichen Auftrag gefährdet.
* **Serviceeinrichtungen:** Zugang für jedes Verkehrsunternehmen, das ihn begehrt; Nebenleistungen nur, wenn angeboten.

Zitate:
* **§ 56 Abs 2 EisbG** (Anfang): „Fahrwegkapazität ist die Möglichkeit, für einen Teil der Eisenbahninfrastruktur für einen bestimmten Zeitraum begehrte Zugtrassen einzuplanen“
* **§ 58b Abs 3 EisbG** (Anfang): „Folgende Nebenleistungen kann der Betreiber einer Serviceeinrichtung Eisenbahnverkehrsunternehmen, die dies begehren, gewähren, ist hiezu aber nicht verpflichtet“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N`. Treffer: § 56 VwGH 17; § 57 VwGH 9; §§ 57a bis 57c keine; § 58 VwGH 23; § 58a keine; § 58b VwGH 4 (VfGH und Justiz 0).
Viele betreffen die Fassung vor BGBl. I Nr. 137/2015 (Serviceleistungen in § 58 Abs 2 bis 4).
* **VwGH Ro 2021/03/0001** und **Ro 2023/03/0001** (§ 58b): § 58b Abs 1 knüpft an das Eisenbahnverkehrsunternehmen nach § 1b an (nicht an internationale Gruppierungen); vorausschauende Vertragsgestaltung ohne angemeldeten Bedarf verlangt das Gesetz nicht.
* **VwGH Ro 2020/03/0042, Ro 2021/03/0001, Ro 2019/03/0029** (§§ 54, 56): Schienennetz-Nutzungsbedingungen sichern Transparenz und diskriminierungsfreien Zugang. **2011/03/0152** (§ 56): Bei Engpässen ist nach §§ 56, 63 diskriminierungsfrei zuzuweisen.
* **Nicht übernommen:** die übrigen Rechtssätze zur früheren Fassung der Serviceleistungen und zur Wettbewerbsaufsicht (2012/03/0026, 2012/03/0087, 2012/03/0141, 2013/03/0034, 2013/03/0092, 2013/03/0112, 2013/03/0150, Ro 2014/03/0007, Ro 2015/03/0045, AW 2011/03/0019, 2010/03/0004), 93/10/0239 (Landesrecht) und alte Strafsachen zu § 54 (Eisenbahnkreuzungs-Verordnung).

## Spannungen

* **Durchschnittsgeschwindigkeit in § 57c Abs 4:** „mit dieser Geschwindigkeit“ kann die 250 km/h meinen oder die höhere Geschwindigkeit, für die die Strecke gebaut ist. Liegt der Durchschnitt dazwischen, gibt das Modell offen.

## Annahmen

* „Zugang zur Eisenbahninfrastruktur der Haupt- und vernetzten Nebenbahnen“ heißt: Auf anderen Bahnarten gibt § 56 keinen Anspruch.
* Die Rechte von Unternehmen mit Sitz in der Schweiz aus dem Landverkehrsabkommen mit der Union sind nicht geprüft; § 57 selbst nennt nur EU und EWR.
* Die Vergünstigung nach § 54a wird mit `ausgenommen` geprüft (`58a Abs 2` und `58b`).
* Die Monatsfrist nach § 57c Abs 5 ist eine Frist für eine Handlung; ein freier Tag am Ende verschiebt sie auf den nächsten Werktag.
* § 57c Abs 1 sagt „eingeschränkt“, nicht „ausgeschlossen“; wie weit, lässt er offen. Bei Gefährdung gibt `personenverkehrszugang` deshalb offen.
* Ob ein Verkehrsdienst das wirtschaftliche Gleichgewicht gefährdet, ist eine Wertung; die näheren Regeln stehen im Durchführungsrechtsakt nach Art. 11 Abs. 4 der Richtlinie 2012/34/EU.

## Nicht modelliert

* @nicht-modelliert 10011302/p56/abs2: Begriffsbestimmung von Fahrwegkapazität und Zugtrasse ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56 bis 58b EisbG: Zugang zur Infrastruktur, Zugangsberechtigte, Einschränkung, Mindestzugangspaket, Serviceeinrichtungen und Nebenleistungen | `eisbg_schweiz_nicht_zugangsberechtigt`, `eisbg_nebenleistung_nur_wenn_angeboten`

namespace AustrianLawLean.EisbG.Schienenzugang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open EisbG.Genehmigung (Bahnart)
open EisbG.Zugangsausnahmen (Bestimmung Profil ausgenommen)

/-- Wo das Verkehrsunternehmen seinen Sitz hat. -/
inductive Sitz where
  | mitgliedstaatEu
  | vertragsparteiEwr
  | drittstaat
  deriving DecidableEq, Repr

inductive Verkehrsart where
  | personen
  | gueter
  deriving DecidableEq, Repr

/-- § 57 Abs 1: Ist ein Eisenbahnverkehrsunternehmen zugangsberechtigt?
    * @key 10011302/p57/abs1/z1
    * @key 10011302/p57/abs1/z2
    * @key 10011302/p57/abs1/satz1 -/
def zugangsberechtigt (verkehrsunternehmen : Bool) (s : Sitz) : Bool :=
  verkehrsunternehmen && (match s with | .mitgliedstaatEu | .vertragsparteiEwr => true | .drittstaat => false)

/-- **Schweiz und andere Drittstaaten:** Ein Verkehrsunternehmen mit Sitz dort ist nach § 57 nicht zugangsberechtigt. -/
theorem eisbg_schweiz_nicht_zugangsberechtigt : zugangsberechtigt true .drittstaat = false ∧ zugangsberechtigt true .vertragsparteiEwr = true := by decide

/-- § 57 Abs 2: Dürfen Fahrgäste an jedem Bahnhof aufgenommen und an einem anderen abgesetzt werden? Nur bei der Berechtigung für den Personenverkehr.
    * @key 10011302/p57/abs2 -/
def fahrgaesteAnJedemBahnhof (verkehrsunternehmen : Bool) (s : Sitz) (v : Verkehrsart) : Bool :=
  zugangsberechtigt verkehrsunternehmen s && decide (v = .personen)

/-- § 57a: Wer Fahrwegkapazität beanspruchen kann. -/
structure Antragsteller where
  zugangsberechtigt : Bool
  /-- Gemeinwirtschaftliches oder einzelwirtschaftliches Interesse am Erwerb. -/
  interesseAmErwerb : Bool
  deriving DecidableEq, Repr

/-- § 57a: Anspruch auf diskriminierungsfreie Zuweisung.
    * @key 10011302/p57a/t1/satz1
    * @key 10011302/p57a/z1
    * @key 10011302/p57a/z2 -/
def fahrwegkapazitaetsberechtigt (a : Antragsteller) : Bool := a.zugangsberechtigt || a.interesseAmErwerb

/-- § 56 Abs 1: Besteht ein Anspruch auf Zuweisung auf dieser Bahn? Auf Haupt- und vernetzten Nebenbahnen.
    * @key 10011302/p56/abs1/satz1
    * @key 10011302/p56/abs1/satz2 -/
def zuweisungsanspruch (bahn : Bahnart) (a : Antragsteller) : Bool :=
  (decide (bahn = .hauptbahn) || decide (bahn = .vernetzteNebenbahn)) && fahrwegkapazitaetsberechtigt a

example : zugangsberechtigt false .mitgliedstaatEu = false ∧ zugangsberechtigt true .mitgliedstaatEu = true ∧
    fahrgaesteAnJedemBahnhof true .mitgliedstaatEu .personen = true ∧ fahrgaesteAnJedemBahnhof true .mitgliedstaatEu .gueter = false ∧
    fahrgaesteAnJedemBahnhof true .drittstaat .personen = false ∧ fahrwegkapazitaetsberechtigt ⟨false, true⟩ = true ∧
    fahrwegkapazitaetsberechtigt ⟨true, false⟩ = true ∧ fahrwegkapazitaetsberechtigt ⟨false, false⟩ = false ∧
    zuweisungsanspruch .hauptbahn ⟨true, false⟩ = true ∧ zuweisungsanspruch .vernetzteNebenbahn ⟨false, true⟩ = true ∧
    zuweisungsanspruch .nichtVernetzteNebenbahn ⟨true, true⟩ = false ∧ zuweisungsanspruch .hauptbahn ⟨false, false⟩ = false := by decide

/-- § 57b: Finanzgarantien, die ein Infrastrukturunternehmen verlangt. -/
structure Finanzgarantie where
  nachDurchfuehrungsrechtsakt : Bool
  angemessen : Bool
  transparentUndDiskriminierungsfrei : Bool
  inNutzungsbedingungenVeroeffentlicht : Bool
  kommissionMitgeteilt : Bool
  deriving DecidableEq, Repr

/-- § 57b: Darf diese Finanzgarantie verlangt werden?
    * @key 10011302/p57b -/
def finanzgarantieZulaessig (f : Finanzgarantie) : Bool :=
  f.nachDurchfuehrungsrechtsakt && f.angemessen && f.transparentUndDiskriminierungsfrei && f.inNutzungsbedingungenVeroeffentlicht && f.kommissionMitgeteilt

example : finanzgarantieZulaessig ⟨true, true, true, true, true⟩ = true ∧ finanzgarantieZulaessig ⟨false, true, true, true, true⟩ = false ∧
    finanzgarantieZulaessig ⟨true, false, true, true, true⟩ = false ∧ finanzgarantieZulaessig ⟨true, true, false, true, true⟩ = false ∧
    finanzgarantieZulaessig ⟨true, true, true, false, true⟩ = false ∧ finanzgarantieZulaessig ⟨true, true, true, true, false⟩ = false := by decide

/-! ## Einschränkung im Personenverkehr (§ 57c) -/

/-- Lage des begehrten Personenverkehrsdienstes. -/
structure Dienstlage where
  /-- Abfahrts- oder Bestimmungsort auf einer Haupt- oder vernetzten Nebenbahn oder über eine Alternativstrecke erreichbar. -/
  ortAufOderErreichbarUeberAlternative : Bool
  /-- Diese Bahnen sind Gegenstand eines öffentlichen Dienstleistungsauftrags. -/
  gemeinwirtschaftlicherAuftrag : Bool
  deriving DecidableEq, Repr

/-- § 57c Abs 1: Ist das Zugangsrecht eingeschränkt?
    * @key 10011302/p57c/abs1 -/
def zugangEingeschraenkt (l : Dienstlage) (gefaehrdetGleichgewicht : Wertung) : Wertung :=
  if l.ortAufOderErreichbarUeberAlternative && l.gemeinwirtschaftlicherAuftrag then gefaehrdetGleichgewicht else .nein

/-- §§ 56, 57 und 57c Abs 1 zusammen: Besteht auf dieser Bahn ein Zugangsrecht für den begehrten Personenverkehr? Ohne Gefährdung ja; bei Gefährdung ist es eingeschränkt, das Ausmaß ist offen. -/
def personenverkehrszugang (bahn : Bahnart) (berechtigt : Bool) (l : Dienstlage) (gefaehrdetGleichgewicht : Wertung) : Wertung :=
  if !zuweisungsanspruch bahn ⟨berechtigt, false⟩ then .nein
  else if zugangEingeschraenkt l gefaehrdetGleichgewicht = .nein then .ja
  else .offen

example : personenverkehrszugang .hauptbahn true ⟨true, true⟩ .nein = .ja ∧ personenverkehrszugang .hauptbahn true ⟨true, true⟩ .ja = .offen ∧
    personenverkehrszugang .hauptbahn false ⟨true, true⟩ .nein = .nein ∧ personenverkehrszugang .strassenbahn true ⟨true, true⟩ .nein = .nein ∧
    personenverkehrszugang .hauptbahn true ⟨true, false⟩ .ja = .ja := by decide

/-- Wer nach § 57c Abs 2 eine Entscheidung beantragen darf; Abs 5 nennt dieselben Betroffenen und zusätzlich den Begehrenden. -/
inductive Beteiligter where
  | auftragsVertragspartei
  | betroffenesInfrastrukturunternehmen
  | erfuellendesVerkehrsunternehmen
  | begehrendesVerkehrsunternehmen
  | sonstige
  deriving DecidableEq, Repr

/-- § 57c Abs 2: Antragsrecht.
    * @key 10011302/p57c/abs2/satz1
    * @key 10011302/p57c/abs2/satz2
    * @key 10011302/p57c/abs2/z1
    * @key 10011302/p57c/abs2/z2
    * @key 10011302/p57c/abs2/z3 -/
def antragsberechtigt : Beteiligter → Bool
  | .auftragsVertragspartei | .betroffenesInfrastrukturunternehmen | .erfuellendesVerkehrsunternehmen => true
  | .begehrendesVerkehrsunternehmen | .sonstige => false

/-- § 57c Abs 5 Satz 2: Wem die Kommission die Bedingungen einer neuerlichen Prüfung mitteilt.
    * @key 10011302/p57c/abs5/satz2
    * @key 10011302/p57c/abs5/z1
    * @key 10011302/p57c/abs5/z2
    * @key 10011302/p57c/abs5/z3
    * @key 10011302/p57c/abs5/z4 -/
def mitteilungsEmpfaenger : Beteiligter → Bool
  | .auftragsVertragspartei | .betroffenesInfrastrukturunternehmen | .erfuellendesVerkehrsunternehmen | .begehrendesVerkehrsunternehmen => true
  | .sonstige => false

/-- § 57c Abs 5 Satz 2: Ist die Mitteilung rechtzeitig (binnen eines Monats nach Veröffentlichung)?
    * @key 10011302/p57c/abs5/satz2 -/
def mitteilungRechtzeitig (veroeffentlicht mitgeteilt : Datum) : Wertung :=
  if Datum.lt mitgeteilt veroeffentlicht then .offen else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate veroeffentlicht 1) mitgeteilt

/-- § 57c Abs 4: Ist es ein Hochgeschwindigkeits-Personenverkehrsdienst? Ohne fahrplanmäßigen Zwischenhalt, mindestens 200 km, eigens gebaute Bahn, Auslegung mindestens 250 km/h, im Durchschnitt mit dieser Geschwindigkeit betrieben (zwischen 250 km/h und der Auslegung offen, siehe Spannungen).
    * @key 10011302/p57c/abs4 -/
def hochgeschwindigkeitsDienst (ohneZwischenhalt eigensGebaut : Bool) (entfernungKm auslegungKmh durchschnittKmh : Nat) : Wertung :=
  if !ohneZwischenhalt || !eigensGebaut || decide (entfernungKm < 200) || decide (auslegungKmh < 250) || decide (durchschnittKmh < 250) then .nein
  else if auslegungKmh ≤ durchschnittKmh then .ja
  else .offen

/-- § 57c Abs 3: Hat die Kommission auf mögliche Änderungen hinzuweisen? Bei Hochgeschwindigkeitsdienst und festgestellter Gefährdung.
    * @key 10011302/p57c/abs3 -/
def aenderungenAufzuzeigen (hochgeschwindigkeit gefaehrdungFestgestellt : Bool) : Bool := hochgeschwindigkeit && gefaehrdungFestgestellt

/-- § 57c Abs 5 Satz 1: Die Entscheidung ist zu begründen.
    * @key 10011302/p57c/abs5/satz1 -/
def entscheidungFormgerecht (begruendet : Bool) (mitteilungen : Wertung) : Wertung := und (.ofBool begruendet) mitteilungen

example : zugangEingeschraenkt ⟨true, true⟩ .ja = .ja ∧ zugangEingeschraenkt ⟨true, true⟩ .offen = .offen ∧ zugangEingeschraenkt ⟨true, true⟩ .nein = .nein ∧
    zugangEingeschraenkt ⟨false, true⟩ .ja = .nein ∧ zugangEingeschraenkt ⟨true, false⟩ .ja = .nein ∧
    antragsberechtigt .auftragsVertragspartei = true ∧ antragsberechtigt .betroffenesInfrastrukturunternehmen = true ∧
    antragsberechtigt .erfuellendesVerkehrsunternehmen = true ∧ antragsberechtigt .begehrendesVerkehrsunternehmen = false ∧
    antragsberechtigt .sonstige = false ∧ mitteilungsEmpfaenger .begehrendesVerkehrsunternehmen = true ∧ mitteilungsEmpfaenger .sonstige = false ∧
    hochgeschwindigkeitsDienst true true 200 250 250 = .ja ∧ hochgeschwindigkeitsDienst false true 200 250 250 = .nein ∧
    hochgeschwindigkeitsDienst true false 200 250 250 = .nein ∧ hochgeschwindigkeitsDienst true true 199 250 250 = .nein ∧
    hochgeschwindigkeitsDienst true true 200 249 249 = .nein ∧ hochgeschwindigkeitsDienst true true 200 249 250 = .nein ∧ hochgeschwindigkeitsDienst true true 200 300 299 = .offen ∧ hochgeschwindigkeitsDienst true true 200 300 250 = .offen ∧ hochgeschwindigkeitsDienst true true 200 300 249 = .nein ∧
    aenderungenAufzuzeigen true true = true ∧ aenderungenAufzuzeigen true false = false ∧ aenderungenAufzuzeigen false true = false ∧
    entscheidungFormgerecht true .ja = .ja ∧ entscheidungFormgerecht false .ja = .nein := by decide

example : mitteilungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ mitteilungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    mitteilungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- Mitteilung am Tag der Veröffentlichung ist rechtzeitig. -/
example : mitteilungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-! ## Mindestzugangspaket (§ 58) -/

/-- Die vier Leistungen des § 58 Abs 1. -/
inductive Mindestleistung where
  | nutzungInfrastruktur
  | zugsteuerung
  | fahrstromEinrichtungen
  | informationen
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Das Mindestzugangspaket für Zugangsberechtigte, die es begehren.
    * @key 10011302/p58/abs1/satz1
    * @key 10011302/p58/abs1/z1
    * @key 10011302/p58/abs1/z2
    * @key 10011302/p58/abs1/z3
    * @key 10011302/p58/abs1/z4 -/
def mindestzugang (berechtigt begehrt : Bool) : List Mindestleistung :=
  if berechtigt && begehrt then [.nutzungInfrastruktur, .zugsteuerung, .fahrstromEinrichtungen, .informationen] else []

/-- § 58 Abs 2 und § 58b Abs 4: Ist das Angebot ordnungsgemäß? Transparent, angemessen, wirtschaftlich realistisch, ausreichend entbündelt.
    * @key 10011302/p58/abs2
    * @key 10011302/p58b/abs4 -/
def angebotEntspricht (transparent angemessen realistisch entbuendelt : Wertung) : Wertung :=
  und transparent (und angemessen (und realistisch entbuendelt))

example : mindestzugang true true = [.nutzungInfrastruktur, .zugsteuerung, .fahrstromEinrichtungen, .informationen] ∧ mindestzugang true false = [] ∧
    mindestzugang false true = [] ∧ angebotEntspricht .ja .ja .ja .ja = .ja ∧ angebotEntspricht .ja .nein .ja .ja = .nein ∧
    angebotEntspricht .ja .ja .offen .ja = .offen := by decide

/-! ## Serviceeinrichtungen (§§ 58a, 58b) -/

/-- § 58a Abs 1: Ist die Anlage eine Serviceeinrichtung? Speziell dafür hergerichtet, Leistungen nach § 58b Abs 1 bis 3 zu erbringen.
    * @key 10011302/p58a/abs1 -/
def istServiceeinrichtung (anlage speziellHergerichtet : Bool) : Bool := anlage && speziellHergerichtet

/-- § 58a Abs 2: Muss die Eigentümerin die ungenutzte Einrichtung ausschreiben? Mindestens zwei aufeinanderfolgende Jahre ungenutzt, Interesse von Verkehrsunternehmen mit nachgewiesenem Bedarf, kein Nachweis der Umstellung.
    * @key 10011302/p58a/abs2 -/
def ausschreibungspflicht (p : Profil) (einrichtungNachAbs1 : Bool) (ungenutzteJahre : Nat) (interesseMitBedarf umstellungNachgewiesen : Bool) : Bool :=
  !ausgenommen p .serviceeinrichtung .s58aAbs2 && einrichtungNachAbs1 && decide (2 ≤ ungenutzteJahre) && interesseMitBedarf && !umstellungNachgewiesen

/-- Die Leistungen des § 58b: die neun Einrichtungen (Abs 1), die Zusatzleistungen (Abs 2) und die Nebenleistungen (Abs 3).
    * @key 10011302/p58b/abs1/z1
    * @key 10011302/p58b/abs1/z2
    * @key 10011302/p58b/abs1/z3
    * @key 10011302/p58b/abs1/z4
    * @key 10011302/p58b/abs1/z5
    * @key 10011302/p58b/abs1/z6
    * @key 10011302/p58b/abs1/z7
    * @key 10011302/p58b/abs1/z8
    * @key 10011302/p58b/abs1/z9
    * @key 10011302/p58b/abs2/z1
    * @key 10011302/p58b/abs2/z2
    * @key 10011302/p58b/abs2/z3
    * @key 10011302/p58b/abs2/z4
    * @key 10011302/p58b/abs3/z1
    * @key 10011302/p58b/abs3/z2
    * @key 10011302/p58b/abs3/z3
    * @key 10011302/p58b/abs3/z4
    * @key 10011302/p58b/abs3/z5 -/
inductive Leistung where
  | personenbahnhof
  | gueterterminal
  | verschubbahnhof
  | abstellgleis
  /-- Wartung, ohne die schwere Instandhaltung für besondere Fahrzeuge. -/
  | wartung
  | technischeEinrichtung
  | hafenanlage
  | hilfseinrichtung
  | brennstoffeinrichtung
  | vorheizen
  | fahrstrom
  | gefahrgutVertrag
  | befoerderungZumVerschubbahnhof
  | telekommunikation
  | zusaetzlicheInformation
  | technischeInspektion
  | fahrscheinverkauf
  | schwereInstandhaltung
  deriving DecidableEq, Repr

/-- Welche Gruppe des § 58b. -/
inductive Gruppe where
  | einrichtung
  | zusatzleistung
  | nebenleistung
  deriving DecidableEq, Repr

def gruppe : Leistung → Gruppe
  | .personenbahnhof | .gueterterminal | .verschubbahnhof | .abstellgleis | .wartung | .technischeEinrichtung | .hafenanlage
  | .hilfseinrichtung | .brennstoffeinrichtung => .einrichtung
  | .vorheizen | .fahrstrom | .gefahrgutVertrag | .befoerderungZumVerschubbahnhof => .zusatzleistung
  | .telekommunikation | .zusaetzlicheInformation | .technischeInspektion | .fahrscheinverkauf | .schwereInstandhaltung => .nebenleistung

/-- § 58b: Muss der Betreiber einem Verkehrsunternehmen, das es begehrt, die Leistung diskriminierungsfrei gewähren? Einrichtungen immer, Zusatz- und Nebenleistungen nur, wenn er sie anbietet.
    * @key 10011302/p58b/abs1/satz1
    * @key 10011302/p58b/abs2/satz1
    * @key 10011302/p58b/abs3/satz1 -/
def gewaehrungspflicht (p : Profil) (l : Leistung) (angeboten verkehrsunternehmenBegehrt : Bool) : Bool :=
  !ausgenommen p .serviceeinrichtung .s58b && verkehrsunternehmenBegehrt && (decide (gruppe l = .einrichtung) || angeboten)

/-- **Nebenleistung nur, wenn angeboten:** Fahrscheinverkauf in Personenbahnhöfen muss ein Betreiber nicht anbieten. -/
theorem eisbg_nebenleistung_nur_wenn_angeboten :
    gewaehrungspflicht EisbG.Zugangsausnahmen.ohneAusnahme .fahrscheinverkauf false true = false ∧
    gewaehrungspflicht EisbG.Zugangsausnahmen.ohneAusnahme .fahrscheinverkauf true true = true ∧
    gewaehrungspflicht EisbG.Zugangsausnahmen.ohneAusnahme .personenbahnhof false true = true := by decide

example : istServiceeinrichtung true true = true ∧ istServiceeinrichtung true false = false ∧ istServiceeinrichtung false true = false ∧
    ausschreibungspflicht EisbG.Zugangsausnahmen.ohneAusnahme true 2 true false = true ∧
    ausschreibungspflicht EisbG.Zugangsausnahmen.ohneAusnahme false 2 true false = false ∧
    ausschreibungspflicht EisbG.Zugangsausnahmen.ohneAusnahme true 1 true false = false ∧
    ausschreibungspflicht EisbG.Zugangsausnahmen.ohneAusnahme true 2 false false = false ∧
    ausschreibungspflicht EisbG.Zugangsausnahmen.ohneAusnahme true 2 true true = false ∧
    ausschreibungspflicht { EisbG.Zugangsausnahmen.ohneAusnahme with serviceAnAnschlussbahn := true } true 2 true false = false ∧
    gewaehrungspflicht EisbG.Zugangsausnahmen.ohneAusnahme .personenbahnhof true false = false ∧
    gewaehrungspflicht { EisbG.Zugangsausnahmen.ohneAusnahme with serviceAnAnschlussbahn := true } .personenbahnhof true true = false ∧
    gruppe .fahrstrom = .zusatzleistung ∧ gruppe .brennstoffeinrichtung = .einrichtung ∧ gruppe .schwereInstandhaltung = .nebenleistung ∧
    gruppe .gueterterminal = .einrichtung ∧ gruppe .vorheizen = .zusatzleistung := by decide

end AustrianLawLean.EisbG.Schienenzugang
