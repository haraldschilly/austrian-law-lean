import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EisbG.Genehmigung

/-!
# Verkehrsgenehmigung: Unterlagen, Zuverlässigkeit, Überprüfung, Entzug (§§ 15a bis 15k EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 15a (`NOR40228434`), § 15b (`NOR40228435`), § 15c (`NOR40263660`), § 15d (`NOR40078913`), § 15e (`NOR40176413`), § 15f (`NOR40228436`), § 15g (`NOR40228437`), § 15h (`NOR40241078`), § 15i (`NOR40241079`), § 15j (`NOR40263661`), § 15k (`NOR40176418`).

Wer eine Verkehrsgenehmigung braucht, rechnet `EisbG/Genehmigung.lean` (§ 15).

* **Voraussetzungen:** Zuverlässigkeit, finanzielle Leistungsfähigkeit, fachliche Eignung, Versicherung oder Bürgschaft (§ 15b), während der ganzen Dauer.
* **Bedenken:** jedenfalls bei vorsätzlicher Tat mit mehr als einem Jahr Haft, Konkurs oder schweren oder wiederholten Verwaltungsverstößen (§ 15c).
* **Überprüfung:** alle fünf Jahre von sich aus nachweisen; sechs Monate Stillstand anzeigen (§ 15h).
* **Folgen:** aussetzen oder entziehen, bei Finanzzweifeln befristen (höchstens sechs Monate), bei bestimmten Insolvenzlagen zwingend entziehen (§ 15i).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "EisenbahnG 1957 §…" --gericht Vwgh` und `--gericht Vfgh` sowie `ris.py judikatur "EisbG §…" --gericht Justiz` (der OGH führt das Gesetz als „EisbG“; unter „EisenbahnG 1957“ gibt es dort keine Treffer). Gelesen sind die Rechtssätze, nicht die Entscheidungstexte.
Treffer VwGH/VfGH/OGH: § 15 1/0/0, §§ 15a bis 15k 0/0/0. Der Treffer zu § 15 ist ein Rechtssatz zur Gliederung der §§ 14 und 15 nach der Novelle 2004 (getrennte Genehmigungsgegenstände) und ändert keine Funktion.

## Spannungen

**Konkurs: Wahl oder Zwang**

**Art:** Wortlaut

**Wortlaut:** § 15i Abs 1 lässt bei jeder fehlenden Voraussetzung, also auch bei eröffnetem Konkurs (§ 15c Z 2), die Wahl zwischen Aussetzen und Entziehen. § 15i Abs 3 verlangt in den dort genannten Konkurslagen die Entziehung.

**Rechtsprechung:** zu § 15i unter den oben genannten Abfragen kein Rechtssatz.

**Modell:** Abs 3 geht als Sonderregel vor; sonst bleibt es bei der Wahl nach Abs 1 (`konkursfolge`).

## Annahmen

* Zeitlich: Gerechnet wird die geltende Fassung. § 9b, § 12 Abs 1a, § 14c, § 15c, § 15j Abs 2, § 17 und § 17c gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar.
* Die Fünfjahreszeiträume des § 15h Abs 1 werden fortlaufend ab der Verkehrseröffnung gezählt.
* § 15c Z 2 nennt keine zeitliche Grenze: Auch ein lange zurückliegendes oder schon aufgehobenes Konkursverfahren zählt nach dem Wortlaut. Ein Sanierungsverfahren ist kein Konkursverfahren; was daraus für die Zuverlässigkeit folgt, ist Eingabe `sonstigeBedenken`.
* Ein Nachweis nach § 15h Abs 1, der schon in einem früheren Fünfjahreszeitraum vorgelegt wurde, zählt nicht sicher für den nächsten (`offen`).
* Die sechsmonatige Einstellung ist erfüllt, wenn seit dem ersten Tag der Einstellung mehr als sechs Monate vergangen sind (also erst am Tag nach dem Monatstag).
* Die Frist des § 15f ist eine Höchstfrist der Behörde; fällt ihr Ende auf einen freien Tag, ist die Rechtzeitigkeit dazwischen `offen`. Was bei Säumnis gilt, sagt § 15f nicht.
* Richtlinie 2012/34/EU ist nicht nachgelesen; Verweise darauf werden nicht ausgelegt.

## Nicht modelliert

* @nicht-modelliert 10011302/p15j/abs1: Meldung der Behörde an die Eisenbahnagentur der EU, Behördenpflicht.
* @nicht-modelliert 10011302/p15j/abs2: Mitteilung an die Behörde eines anderen Staates bei ernsthaften Zweifeln, Behördenpflicht.
* @nicht-modelliert 10011302/p15j/abs4: Mitteilung der Straferkenntnisse durch die erlassende Behörde, Behördenpflicht.
* @nicht-modelliert 10011302/p15j/abs5: Mitteilung der Verurteilungen durch die Strafgerichte, Behördenpflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15a bis 15k EisbG: Unterlagen, Zuverlässigkeit, Voraussetzungen, Fristen, Überprüfung, Entzug, Insolvenz, Erlöschen | `eisbg_bedenken_grenze_ein_jahr`, `eisbg_konkurs_ohne_grund_waehlbar`, `eisbg_aussetzung_erhaelt_genehmigung`

namespace AustrianLawLean.EisbG.Verkehrsgenehmigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Unterlagen (§ 15a) -/

/-- Art des Antragstellers und Umstände, von denen die Unterlagen abhängen. -/
structure Antragsteller where
  /-- Juristische Person oder Personengesellschaft des Handelsrechts. -/
  juristischOderPersonengesellschaft : Bool
  /-- Im Firmenbuch eingetragen. -/
  imFirmenbuch : Bool
  /-- Antragsteller oder Vertretungsberechtigte hatten bisher Sitz oder Wohnsitz in einem anderen Mitgliedstaat, EWR-Staat oder der Schweiz. -/
  bisherAuslaendisch : Bool
  /-- Kann einen Jahresabschluss des Vorjahres vorlegen. -/
  hatJahresabschluss : Bool

/-- Eine Unterlage nach § 15a. -/
inductive Unterlage where
  | artDesDienstes
  /-- Z 2: nicht älter als drei Monate. -/
  | firmenbuchauszug
  | strafregisterbescheinigungAntragsteller
  | strafregisterbescheinigungVertreter
  | erklaerungKeinStraferkenntnisAntragsteller
  | erklaerungKeinStraferkenntnisVertreter
  | erklaerungKeineRueckstaende
  | amtsbestaetigungKeinKonkurs
  | auslaendischeNachweise
  | jahresabschluss
  /-- Für Antragsteller ohne Jahresabschluss: Bilanz, Eröffnungsbilanz oder Vermögensübersicht. -/
  | bilanzOderVermoegensuebersicht
  | lageberichtUndFinanzmittelaufstellung
  | gutachtenFinanzielleLeistungsfaehigkeit
  | haftpflichtDeckung
  deriving DecidableEq, Repr

/-- § 15a: Welche Unterlagen sind vorzulegen?
    * @key 10011302/p15a/t1/satz1
    * @key 10011302/p15a/t1/satz2
    * @key 10011302/p15a/z1
    * @key 10011302/p15a/z2
    * @key 10011302/p15a/z3
    * @key 10011302/p15a/z4
    * @key 10011302/p15a/z5
    * @key 10011302/p15a/z6
    * @key 10011302/p15a/z7
    * @key 10011302/p15a/z8
    * @key 10011302/p15a/z9
    * @key 10011302/p15a/z10 -/
def unterlagen (a : Antragsteller) : List Unterlage :=
  [.artDesDienstes] ++
  (if a.imFirmenbuch then [.firmenbuchauszug] else []) ++
  (if a.juristischOderPersonengesellschaft then [.strafregisterbescheinigungVertreter, .erklaerungKeinStraferkenntnisVertreter]
   else [.strafregisterbescheinigungAntragsteller, .erklaerungKeinStraferkenntnisAntragsteller]) ++
  [.erklaerungKeineRueckstaende, .amtsbestaetigungKeinKonkurs] ++
  (if a.bisherAuslaendisch then [.auslaendischeNachweise] else []) ++
  [if a.hatJahresabschluss then .jahresabschluss else .bilanzOderVermoegensuebersicht] ++
  [.lageberichtUndFinanzmittelaufstellung, .gutachtenFinanzielleLeistungsfaehigkeit, .haftpflichtDeckung]

/-- § 15a Z 2: Der Firmenbuchauszug darf beim Antrag nicht älter als drei Monate sein. Ein Auszug nach dem Antragstag ergibt `offen`. -/
def auszugAktuell (ausgestellt antrag : Datum) : Wertung :=
  if Datum.lt antrag ausgestellt then .offen else .ofBool (Datum.le antrag (ausgestellt.plusMonate 3))

example :
    let a : Antragsteller := ⟨false, false, false, true⟩
    unterlagen a = [.artDesDienstes, .strafregisterbescheinigungAntragsteller, .erklaerungKeinStraferkenntnisAntragsteller, .erklaerungKeineRueckstaende, .amtsbestaetigungKeinKonkurs, .jahresabschluss, .lageberichtUndFinanzmittelaufstellung, .gutachtenFinanzielleLeistungsfaehigkeit, .haftpflichtDeckung] ∧
    (unterlagen { a with juristischOderPersonengesellschaft := true, imFirmenbuch := true, bisherAuslaendisch := true, hatJahresabschluss := false }) =
      [.artDesDienstes, .firmenbuchauszug, .strafregisterbescheinigungVertreter, .erklaerungKeinStraferkenntnisVertreter, .erklaerungKeineRueckstaende, .amtsbestaetigungKeinKonkurs, .auslaendischeNachweise, .bilanzOderVermoegensuebersicht, .lageberichtUndFinanzmittelaufstellung, .gutachtenFinanzielleLeistungsfaehigkeit, .haftpflichtDeckung] ∧
    auszugAktuell ⟨2027, 1, 5⟩ ⟨2027, 4, 5⟩ = .ja ∧ auszugAktuell ⟨2027, 1, 5⟩ ⟨2027, 4, 6⟩ = .nein ∧ auszugAktuell ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ = .ja ∧
    auszugAktuell ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ = .offen := by decide +kernel

/-! ## Zuverlässigkeit (§ 15c) -/

/-- Wer die Person im Verhältnis zum Antrag ist. -/
inductive Personenrolle where
  | antragsteller
  /-- Nach Gesetz, Satzung oder Gesellschaftsvertrag zur Vertretung oder Geschäftsführung berechtigt. -/
  | vertreter
  deriving DecidableEq, Repr

/-- Verstoßgruppen des § 15c Z 3. -/
inductive Verstoss where
  /-- lit a: Verkehrsvorschriften, etwa EisbG, Gefahrgutbeförderungs- oder Tiertransportgesetz. -/
  | verkehrsvorschriften
  /-- lit b: zollrechtliche, arbeits- und sozialrechtliche Pflichten. -/
  | zollArbeitSozial
  /-- lit c: Arbeitnehmerschutz. -/
  | arbeitnehmerschutz
  /-- lit d: Kollektivverträge. -/
  | kollektivvertrag
  /-- Anderes Recht: von § 15c Z 3 nicht genannt. -/
  | anderes
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung oder ein Straferkenntnis gegen eine Person. -/
inductive Belastung where
  /-- Gerichtliche Verurteilung: Monate und Resttage der Freiheitsstrafe. -/
  | urteil (rechtskraeftig vorsatz : Bool) (monate tage : Nat) (getilgt auskunftBeschraenkt : Bool)
  /-- Konkursverfahren eröffnet. -/
  | konkursEroeffnet
  /-- Konkurseröffnung nur mangels Kostendeckung unterblieben. -/
  | konkursMangelsKosten
  /-- Verwaltungsstraferkenntnis. -/
  | straferkenntnis (rechtskraeftig : Bool) (gruppe : Verstoss) (schwerwiegend wiederholt : Bool)
  deriving DecidableEq, Repr

/-- § 15c Z 1: mit Vorsatz, mehr als einjährige Freiheitsstrafe, weder getilgt noch mit beschränkter Auskunft. -/
def verurteilungBelastet : Belastung → Bool
  | .urteil rk vorsatz monate tage getilgt beschraenkt =>
    rk && vorsatz && (12 < monate || (monate == 12 && 0 < tage)) && !getilgt && !beschraenkt
  | _ => false

/-- § 15c Z 2 und 3: Konkurs oder rechtskräftiges Straferkenntnis wegen schwerwiegender oder wiederholter Verstöße der vier Gruppen. -/
def konkursOderStraferkenntnisBelastet : Belastung → Bool
  | .konkursEroeffnet => true
  | .konkursMangelsKosten => true
  | .straferkenntnis rk g schwer wdh => rk && g != .anderes && (schwer || wdh)
  | .urteil .. => false

/-- Belastet eine Eintragung dieser Person den Antragsteller? Bei juristischen Personen zählt für die Verurteilung (Z 1) nur der Vertreter, für Konkurs und Straferkenntnis (Z 2 und 3) beide. -/
def belastet (juristisch : Bool) (p : Personenrolle × Belastung) : Bool :=
  (if juristisch then p.1 == .vertreter else p.1 == .antragsteller) && verurteilungBelastet p.2 ||
  (p.1 == .antragsteller || juristisch) && konkursOderStraferkenntnisBelastet p.2

/-- § 15c: Bestehen Bedenken gegen die Zuverlässigkeit? Die Aufzählung ist nur ein Mindestkatalog („jedenfalls“); ohne Treffer entscheidet `sonstigeBedenken`.
    * @key 10011302/p15c/t1/satz1
    * @key 10011302/p15c/z1
    * @key 10011302/p15c/z2
    * @key 10011302/p15c/z3/satz1
    * @key 10011302/p15c/z3/lita
    * @key 10011302/p15c/z3/litb
    * @key 10011302/p15c/z3/litc
    * @key 10011302/p15c/z3/litd
    * @key 10011302/p15c/s1 -/
def bedenken (juristisch : Bool) (eintraege : List (Personenrolle × Belastung)) (sonstigeBedenken : Wertung) : Wertung :=
  if eintraege.any (belastet juristisch) then .ja else sonstigeBedenken

/-- **Grenze ein Jahr:** Genau zwölf Monate sind nicht „mehr als einjährig“; ein Tag mehr genügt. Getilgte oder nicht vorsätzliche Taten zählen nicht. -/
theorem eisbg_bedenken_grenze_ein_jahr :
    bedenken false [(.antragsteller, .urteil true true 12 0 false false)] .nein = .nein ∧
    bedenken false [(.antragsteller, .urteil true true 12 1 false false)] .nein = .ja ∧
    bedenken false [(.antragsteller, .urteil true true 13 0 false false)] .nein = .ja ∧
    bedenken false [(.antragsteller, .urteil true false 24 0 false false)] .nein = .nein ∧
    bedenken false [(.antragsteller, .urteil false true 24 0 false false)] .nein = .nein ∧
    bedenken false [(.antragsteller, .urteil true true 24 0 true false)] .nein = .nein ∧
    bedenken false [(.antragsteller, .urteil true true 24 0 false true)] .nein = .nein := by decide

/-- Weitere Beispiele: Vertreter, Konkurs, Straferkenntnisse. -/
example :
    bedenken true [(.vertreter, .urteil true true 24 0 false false)] .nein = .ja ∧
    bedenken true [(.antragsteller, .urteil true true 24 0 false false)] .nein = .nein ∧
    bedenken false [(.vertreter, .urteil true true 24 0 false false)] .nein = .nein ∧
    bedenken false [(.vertreter, .konkursEroeffnet)] .nein = .nein ∧
    bedenken true [(.vertreter, .konkursEroeffnet)] .nein = .ja ∧
    bedenken false [(.antragsteller, .konkursEroeffnet)] .nein = .ja ∧
    bedenken false [(.antragsteller, .konkursMangelsKosten)] .nein = .ja ∧
    bedenken false [(.antragsteller, .straferkenntnis true .verkehrsvorschriften true false)] .nein = .ja ∧
    bedenken false [(.antragsteller, .straferkenntnis true .kollektivvertrag false true)] .nein = .ja ∧
    bedenken false [(.antragsteller, .straferkenntnis true .arbeitnehmerschutz false false)] .nein = .nein ∧
    bedenken false [(.antragsteller, .straferkenntnis false .zollArbeitSozial true true)] .nein = .nein ∧
    bedenken false [(.antragsteller, .straferkenntnis true .anderes true true)] .nein = .nein ∧
    bedenken false [] .offen = .offen ∧ bedenken false [] .ja = .ja := by decide

/-! ## Finanzielle Leistungsfähigkeit, fachliche Eignung, Erteilung (§§ 15d, 15e, 15b) -/

/-- § 15d: Finanziell leistungsfähig ist, wer die Verpflichtungen der nächsten zwölf Monate voraussichtlich erfüllt **und** keine erheblichen Rückstände an Steuern oder Sozialversicherungsbeiträgen aus dem Unternehmen hat.
    * @key 10011302/p15d -/
def finanziellLeistungsfaehig (verpflichtungenErfuellbar erheblicheRueckstaende : Wertung) : Wertung :=
  und verpflichtungenErfuellbar erheblicheRueckstaende.nicht

/-- § 15e: Fachlich geeignet ist, wer eine Betriebsorganisation hat oder haben wird, die die Kenntnisse oder Erfahrungen für eine sichere Beherrschung des beantragten Dienstes mitbringt.
    * @key 10011302/p15e -/
def fachlichGeeignet (organisationVorhandenOderGeplant organisationHatKenntnisse : Wertung) : Wertung :=
  und organisationVorhandenOderGeplant organisationHatKenntnisse

/-- § 15b Abs 1: Die Behörde hat zu erteilen, wenn alle vier Voraussetzungen erfüllt sind; fehlt eine, ist zu versagen.
    * @key 10011302/p15b/abs1/satz1
    * @key 10011302/p15b/abs1/z1
    * @key 10011302/p15b/abs1/z2
    * @key 10011302/p15b/abs1/z3
    * @key 10011302/p15b/abs1/z4 -/
def genehmigungZuErteilen (bedenkenZuverlaessigkeit finanziell fachlich versicherungOderBuergschaft : Wertung) : Wertung :=
  und bedenkenZuverlaessigkeit.nicht (und finanziell (und fachlich versicherungOderBuergschaft))

example :
    finanziellLeistungsfaehig .ja .nein = .ja ∧ finanziellLeistungsfaehig .ja .ja = .nein ∧ finanziellLeistungsfaehig .nein .nein = .nein ∧
    fachlichGeeignet .ja .ja = .ja ∧ fachlichGeeignet .ja .nein = .nein ∧ fachlichGeeignet .nein .ja = .nein ∧
    genehmigungZuErteilen .nein .ja .ja .ja = .ja ∧ genehmigungZuErteilen .ja .ja .ja .ja = .nein ∧ genehmigungZuErteilen .nein .nein .ja .ja = .nein ∧
    genehmigungZuErteilen .nein .ja .nein .ja = .nein ∧ genehmigungZuErteilen .nein .ja .ja .nein = .nein ∧ genehmigungZuErteilen .offen .ja .ja .ja = .offen := by decide

/-- § 15b Abs 2: Die Voraussetzungen müssen während der ganzen Dauer vorliegen. Liegt eine nicht mehr vor, greift § 15i.
    * @key 10011302/p15b/abs2 -/
def voraussetzungFehlt (bedenkenZuverlaessigkeit finanziell fachlich versicherungOderBuergschaft : Wertung) : Wertung :=
  (genehmigungZuErteilen bedenkenZuverlaessigkeit finanziell fachlich versicherungOderBuergschaft).nicht

/-! ## Entscheidungsfrist, Verkehrseröffnung (§§ 15f, 15g) -/

/-- § 15f: Ist die Entscheidung am Tag `am` noch innerhalb der drei Monate ab Vorliegen aller Angaben? Vor diesem Tag `offen`.
    * @key 10011302/p15f -/
def entscheidungInFrist (alleAngabenAm am : Datum) : Wertung :=
  if Datum.lt am alleAngabenAm then .offen else rechtzeitigMitOderOhneVerschiebung (alleAngabenAm.plusMonate 3) am

/-- § 15g: Die Eröffnung des Verkehrs auf Haupt- oder vernetzten Nebenbahnen ist der Behörde anzuzeigen.
    * @key 10011302/p15g -/
def eroeffnungAnzuzeigen (bahn : Genehmigung.Bahnart) : Bool :=
  bahn == .hauptbahn || bahn == .vernetzteNebenbahn

example :
    entscheidungInFrist ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ entscheidungInFrist ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    entscheidungInFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ entscheidungInFrist ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    entscheidungInFrist ⟨2027, 1, 9⟩ ⟨2027, 4, 9⟩ = .ja ∧ entscheidungInFrist ⟨2027, 1, 3⟩ ⟨2027, 4, 5⟩ = .offen ∧
    eroeffnungAnzuzeigen .hauptbahn = true ∧ eroeffnungAnzuzeigen .vernetzteNebenbahn = true ∧ eroeffnungAnzuzeigen .strassenbahn = false := by decide +kernel

/-! ## Überprüfung (§ 15h) -/

/-- § 15h Abs 1 Satz 1: Ende des `n`-ten Fünfjahreszeitraums ab Verkehrseröffnung. -/
def nachweisEnde (eroeffnung : Datum) (n : Nat) : Datum := eroeffnung.plusJahre (5 * n)

/-- § 15h Abs 1 Satz 1: Ist der Nachweis am Tag `am` rechtzeitig für den `n`-ten Zeitraum (`n ≥ 1`)? Er muss vor Ablauf der Frist vorliegen. Vor der Verkehrseröffnung, bei `n = 0` oder wenn der Nachweis noch in den vorigen Zeitraum fällt, `offen`.
    * @key 10011302/p15h/abs1/satz1 -/
def nachweisRechtzeitig (eroeffnung : Datum) (n : Nat) (am : Datum) : Wertung :=
  if n == 0 || Datum.lt am eroeffnung || (2 ≤ n && Datum.le am (nachweisEnde eroeffnung (n - 1))) then .offen else rechtzeitigMitOderOhneVerschiebung (nachweisEnde eroeffnung n) am

/-- § 15h Abs 1 Satz 2: Wer die Voraussetzungen nicht mehr erfüllt, muss das unverzüglich mitteilen. Ergebnis: Ist diese Pflicht erfüllt (oder trifft sie nicht)?
    * @key 10011302/p15h/abs1/satz2 -/
def mitteilungspflichtErfuellt (voraussetzungFehlt_ unverzueglichMitgeteilt : Bool) : Bool :=
  !voraussetzungFehlt_ || unverzueglichMitgeteilt

/-- Was § 15h Abs 2 über eine Änderung der Verkehrstätigkeit sagt. -/
inductive Aenderung where
  /-- Keine erhebliche Änderung: Abs 2 verlangt keinen Bescheid. -/
  | ohneBescheidNachAbs2
  /-- Erhebliche Änderung oder Erweiterung mit vorherigem Feststellungsbescheid: Abs 2 steht nicht entgegen. -/
  | mitBescheidFrei
  /-- Erhebliche Änderung ohne Feststellungsbescheid: nicht erlaubt. -/
  | verboten
  deriving DecidableEq, Repr

/-- § 15h Abs 2: Darf die Verkehrstätigkeit geändert oder erweitert werden?
    * @key 10011302/p15h/abs2 -/
def aenderungszulaessigkeit (erheblich vorherFestgestellt : Bool) : Aenderung :=
  if !erheblich then .ohneBescheidNachAbs2 else if vorherFestgestellt then .mitBescheidFrei else .verboten

/-- § 15h Abs 3 Satz 1, erster Fall: Sind die Verkehrsdienste sechs Monate lang eingestellt? `eingestelltSeit` ist der Tag der Einstellung; die sechs Monate enden am gleichen Monatstag (wie § 32 Abs 2 AVG). Dann ist das der Behörde anzuzeigen. -/
def anzeigeStillstand (eingestelltSeit heute : Datum) : Bool := Datum.lt (eingestelltSeit.plusMonate 6) heute

/-- § 15h Abs 3 Satz 1, zweiter Fall: Sind sechs Monate ab Erlassung der Genehmigung (oder die erstreckte Frist `erstrecktBis`) ohne Verkehrsdienste verstrichen?
    * @key 10011302/p15h/abs3/satz1 -/
def anzeigeKeinBetrieb (erlassen heute : Datum) (dienstErbracht : Bool) (erstrecktBis : Option Datum) : Bool :=
  !dienstErbracht && Datum.lt (erstrecktBis.getD (erlassen.plusMonate 6)) heute

/-- § 15h Abs 3 Satz 3: Wurde noch kein Dienst erbracht, ist die Frist auf Antrag angemessen zu erstrecken, wenn die Besonderheit des Dienstes das rechtfertigt.
    * @key 10011302/p15h/abs3/satz3 -/
def fristZuErstrecken (dienstErbracht antrag : Bool) (besonderheitRechtfertigt : Wertung) : Wertung :=
  und (.ofBool (!dienstErbracht && antrag)) besonderheitRechtfertigt

/-- Was die Behörde nach § 15h Abs 3 Satz 2 und Abs 4 tun muss oder darf. -/
inductive Pruefschritt where
  /-- Abs 4: amtswegige Überprüfung (Pflicht). -/
  | amtswegigPruefen
  /-- Abs 3 Satz 2: Nach sechs Monaten ohne Dienste darf sie den Nachweis der Voraussetzungen verlangen. -/
  | nachweisVerlangenErlaubt
  | nichtsNach15h
  | offen
  deriving DecidableEq, Repr

/-- § 15h Abs 3 Satz 2 und Abs 4: Bei ernsthaften Zweifeln muss die Behörde von Amts wegen prüfen; nach sechs Monaten ohne Dienste (`anzeigeStillstand`, `anzeigeKeinBetrieb`) darf sie den Nachweis verlangen. „In diesem Fall“ meint den Stillstand, nicht erst die Anzeige; wer sie unterlässt, entgeht dem nicht.
    * @key 10011302/p15h/abs3/satz2
    * @key 10011302/p15h/abs4 -/
def pruefschritt (ernsthafteZweifel : Wertung) (sechsMonateOhneDienste : Bool) : Pruefschritt :=
  match ernsthafteZweifel with
  | .ja => .amtswegigPruefen
  | z => if sechsMonateOhneDienste then .nachweisVerlangenErlaubt else if z == .nein then .nichtsNach15h else .offen

example :
    nachweisRechtzeitig ⟨2027, 3, 1⟩ 1 ⟨2032, 3, 1⟩ = .ja ∧ nachweisRechtzeitig ⟨2027, 3, 1⟩ 1 ⟨2032, 3, 2⟩ = .nein ∧
    nachweisRechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2037, 3, 1⟩ = .ja ∧ nachweisRechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2037, 3, 2⟩ = .offen ∧ nachweisRechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2037, 3, 3⟩ = .nein ∧
    nachweisRechtzeitig ⟨2027, 3, 1⟩ 1 ⟨2027, 3, 1⟩ = .ja ∧ nachweisRechtzeitig ⟨2027, 3, 1⟩ 1 ⟨2027, 2, 28⟩ = .offen ∧
    nachweisRechtzeitig ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 1⟩ = .offen ∧ nachweisRechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2028, 3, 1⟩ = .offen ∧
    nachweisRechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2032, 3, 1⟩ = .offen ∧ nachweisRechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2032, 3, 2⟩ = .ja ∧
    mitteilungspflichtErfuellt true false = false ∧ mitteilungspflichtErfuellt true true = true ∧ mitteilungspflichtErfuellt false false = true ∧
    aenderungszulaessigkeit false false = .ohneBescheidNachAbs2 ∧ aenderungszulaessigkeit true true = .mitBescheidFrei ∧ aenderungszulaessigkeit true false = .verboten := by decide +kernel

example :
    anzeigeStillstand ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = false ∧ anzeigeStillstand ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = true ∧
    anzeigeKeinBetrieb ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ false none = false ∧ anzeigeKeinBetrieb ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ false none = true ∧
    anzeigeKeinBetrieb ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ true none = false ∧ anzeigeKeinBetrieb ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ false (some ⟨2027, 12, 31⟩) = false ∧
    fristZuErstrecken false true .ja = .ja ∧ fristZuErstrecken true true .ja = .nein ∧ fristZuErstrecken false false .ja = .nein ∧ fristZuErstrecken false true .nein = .nein ∧
    pruefschritt .ja false = .amtswegigPruefen ∧ pruefschritt .nein true = .nachweisVerlangenErlaubt ∧ pruefschritt .offen true = .nachweisVerlangenErlaubt ∧
    pruefschritt .nein false = .nichtsNach15h ∧ pruefschritt .offen false = .offen := by decide +kernel

/-! ## Entzug und Einschränkung (§ 15i) -/

/-- Was die Behörde bei Mängeln zu tun hat oder darf. -/
inductive Massnahme where
  /-- Abs 1 Satz 1: aussetzen oder entziehen (Pflicht, Wahl der Behörde). -/
  | aussetzenOderEntziehen
  /-- Abs 1 Satz 2: nachträgliche Befristung auf höchstens sechs Monate (Kann). -/
  | befristungMoeglich
  /-- Abs 3: zwingende Entziehung. -/
  | entziehen
  /-- § 15i verlangt nichts. -/
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- § 15i Abs 1: Fehlt eine Voraussetzung, ist auszusetzen oder zu entziehen. Bei bloßen Zweifeln an der finanziellen Leistungsfähigkeit ist eine Befristung möglich, wenn die Sicherheit nicht gefährdet ist und die Zweifel in dieser Zeit ausgeräumt werden können.
    * @key 10011302/p15i/abs1/satz1
    * @key 10011302/p15i/abs1/satz2 -/
def massnahme (fehlt : Wertung) (finanzZweifel sicherheitGefaehrdet ausraeumbar : Bool) : Massnahme :=
  match fehlt with
  | .ja => .aussetzenOderEntziehen
  | f => if finanzZweifel && !sicherheitGefaehrdet && ausraeumbar then .befristungMoeglich
         else if f == .nein then .keinePflicht else .offen

/-- § 15i Abs 1 Satz 2: Ist diese Befristung zulässig? Höchstens sechs Monate. -/
def befristungZulaessig (monate : Nat) : Bool := 0 < monate && monate ≤ 6

example :
    massnahme .ja false false false = .aussetzenOderEntziehen ∧ massnahme .ja true false true = .aussetzenOderEntziehen ∧
    massnahme .offen true false true = .befristungMoeglich ∧ massnahme .nein true false true = .befristungMoeglich ∧
    massnahme .offen true true true = .offen ∧ massnahme .offen true false false = .offen ∧ massnahme .offen false false true = .offen ∧
    massnahme .nein false false false = .keinePflicht ∧ massnahme .nein true true true = .keinePflicht ∧
    befristungZulaessig 6 = true ∧ befristungZulaessig 1 = true ∧ befristungZulaessig 7 = false ∧ befristungZulaessig 0 = false := by decide

/-- Art des Dienstes, für die die Genehmigung gilt. -/
inductive Dienstart where
  | gueterverkehr
  | personenverkehr
  deriving DecidableEq, Repr

/-- § 15i Abs 2: Auf Antrag ist die Genehmigung auf bestimmte Arten von Diensten einzuschränken.
    * @key 10011302/p15i/abs2 -/
def eingeschraenkteDienste (bisher : List Dienstart) (antragAuf : Option (List Dienstart)) : List Dienstart :=
  match antragAuf with
  | none => bisher
  | some l => bisher.filter (fun d => l.contains d)

example :
    eingeschraenkteDienste [.gueterverkehr, .personenverkehr] none = [.gueterverkehr, .personenverkehr] ∧
    eingeschraenkteDienste [.gueterverkehr, .personenverkehr] (some [.personenverkehr]) = [.personenverkehr] ∧
    eingeschraenkteDienste [.gueterverkehr] (some [.personenverkehr]) = [] := by decide

/-- Gründe des § 15i Abs 3 Z 1 bis 8. -/
inductive Insolvenzgrund where
  | geschlossenBeiEroeffnung
  | schliessungAngeordnet
  | keineFristZumSanierungsplanantrag
  | sanierungsplanantragVersaeumt
  | sanierungsplanantragZurueckgezogen
  | sanierungsplanantragZurueckgewiesen
  | sanierungsplanAbgelehnt
  | bestaetigungVersagt
  deriving DecidableEq, Repr

/-- § 15i Abs 3: Nach Konkurseröffnung ist bei jedem dieser Gründe zu entziehen. Ohne einen Grund fehlt nach § 15c Z 2 dennoch die Zuverlässigkeit, und Abs 1 verlangt Aussetzung oder Entziehung.
    * @key 10011302/p15i/abs3/satz1
    * @key 10011302/p15i/abs3/z1
    * @key 10011302/p15i/abs3/z2
    * @key 10011302/p15i/abs3/z3
    * @key 10011302/p15i/abs3/z4
    * @key 10011302/p15i/abs3/z5
    * @key 10011302/p15i/abs3/z6
    * @key 10011302/p15i/abs3/z7
    * @key 10011302/p15i/abs3/z8 -/
def konkursfolge (konkursEroeffnet : Bool) (gruende : List Insolvenzgrund) : Massnahme :=
  if !konkursEroeffnet then .offen
  else if gruende.isEmpty then massnahme .ja false false false else .entziehen

/-- **Konkurs:** Mit einem Grund aus Abs 3 ist zwingend zu entziehen, ohne Grund bleibt die Wahl zwischen Aussetzen und Entziehen. -/
theorem eisbg_konkurs_ohne_grund_waehlbar :
    konkursfolge true [] = .aussetzenOderEntziehen ∧ konkursfolge true [.schliessungAngeordnet] = .entziehen ∧
    konkursfolge true [.sanierungsplanAbgelehnt] = .entziehen ∧ konkursfolge false [.bestaetigungVersagt] = .offen := by decide

/-! ## Versicherer und Erlöschen (§§ 15j, 15k) -/

/-- § 15j Abs 3: Muss der Versicherer einem österreichischen Verkehrsunternehmen den Umstand unaufgefordert und umgehend melden? Wenn er eine Beendigung oder Einschränkung des Schutzes oder eine Abweichung von der Bestätigung bedeutet **oder bedeuten kann**.
    * @key 10011302/p15j/abs3/satz1
    * @key 10011302/p15j/abs3/z1 -/
def versichererMeldepflicht (unternehmenSitzInOesterreich bedeutet kannBedeuten : Bool) : Wertung :=
  if unternehmenSitzInOesterreich then .ofBool (bedeutet || kannBedeuten) else .offen

/-- § 15j Abs 3 Z 2: Muss der Versicherer der Behörde Auskunft geben? Auf ihr Verlangen, und nur über Umstände, die den Versicherungsschutz im Sinn der Z 1 berühren oder berühren können.
    * @key 10011302/p15j/abs3/z2 -/
def versichererAuskunft (unternehmenSitzInOesterreich bedeutet kannBedeuten behoerdeVerlangt : Bool) : Wertung :=
  und (versichererMeldepflicht unternehmenSitzInOesterreich bedeutet kannBedeuten) (.ofBool behoerdeVerlangt)

example : versichererAuskunft true false true true = .ja ∧ versichererAuskunft true true false true = .ja ∧ versichererAuskunft true true true false = .nein ∧
    versichererAuskunft true false false true = .nein ∧ versichererAuskunft false true true true = .offen := by decide

example : versichererMeldepflicht true false true = .ja ∧ versichererMeldepflicht true true false = .ja ∧ versichererMeldepflicht true false false = .nein ∧
    versichererMeldepflicht false true true = .offen := by decide

/-- Ereignisse, die die Genehmigung berühren (§§ 15i, 15k). -/
inductive Ereignis where
  | aussetzung
  /-- Nachträgliche Befristung (§ 15i Abs 1), solange die Frist läuft. Was nach ihrem Ablauf gilt, sagt § 15k nicht. -/
  | befristung
  | entziehung
  /-- Tod oder sonstiges Erlöschen der Rechtspersönlichkeit. -/
  | tod
  deriving DecidableEq, Repr

/-- § 15k: Die Genehmigung erlischt durch Entziehung oder mit dem Tod bzw. Erlöschen der Rechtspersönlichkeit.
    * @key 10011302/p15k/t1/satz1
    * @key 10011302/p15k/z1
    * @key 10011302/p15k/z2 -/
def erloschen (ereignisse : List Ereignis) : Bool := ereignisse.any (fun e => e == .entziehung || e == .tod)

/-- **Aussetzung ist kein Erlöschen.** -/
theorem eisbg_aussetzung_erhaelt_genehmigung :
    erloschen [.aussetzung] = false ∧ erloschen [.befristung, .aussetzung] = false ∧ erloschen [.entziehung] = true ∧ erloschen [.tod] = true := by decide

end AustrianLawLean.EisbG.Verkehrsgenehmigung
