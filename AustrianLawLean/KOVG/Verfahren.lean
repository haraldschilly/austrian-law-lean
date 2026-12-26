import AustrianLawLean.KOVG.Frist
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende

/-!
# Verfahren: Bescheide, Anmeldung, Vertretung, Beschwerde (§§ 86 bis 93 KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 86 (`NOR40149410`), § 87 (`NOR40035587`), § 92
(`NOR40149411`), § 93 (`NOR40202446`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 86, 92 Z 3, 93 Abs 1 und 3 seit 1. 1. 2014 (§ 115 Abs 15), § 87 Abs 1 seit 1. 1. 2003, § 92 in der Fassung mit
eingetragenen Partnern seit 1. 1. 2010, § 93 Abs 2 Z 1 und 2 in der heutigen Fassung seit 25. 5. 2018 (§ 115 Abs 17); die Beschwerde
nach Abs 1 gilt seit 2014, nur die Vorstellung gegen automatisierte Bescheide rechnet `rechtsmittel` erst ab dem 25. 5. 2018. Die
Funktionen mit Stichtag geben für frühere Tage `none`; `aufschiebend` prüft keinen.

Zitate:
* **§ 86 Abs 4 KOVG:** „vom Zeitpunkt ihrer Fälligkeit (§ 51), längstens jedoch für einen rückliegenden Zeitraum von drei
  Jahren nachzuzahlen. Maßgebender Zeitpunkt für die Bemessung dieses Zeitraumes ist die Erlassung des Abänderungs- oder
  Behebungsbescheides. Ein Rückersatz von Leistungen durch den Empfänger findet nicht statt.“
* **§ 93 Abs 3 KOVG:** „Die Beschwerde und die Vorstellung sind innerhalb von sechs Wochen nach Zustellung oder mündlicher
  Verkündung des Bescheides bei der Behörde einzubringen, die den Bescheid erlassen hat.“

## Rechtsprechung

Abfragen beim VwGH am 26. 12. 2026: `KOVG §86` (43 Treffer, 10 gelesen), `KOVG §93` (27, 10 gelesen), beim OGH je 0. Keine der
gelesenen Entscheidungen trägt eine Funktion dieses Moduls.

## Befunde

* **Die Rückwirkung bei Aufhebung von Amts wegen endet drei Jahre vor dem neuen Bescheid (`nachzahlung_drei_jahre`).**
* **Beim Bundesverwaltungsgericht eingebracht wahrt die Beschwerde die Frist; für die Vorstellung sagt das Gesetz dazu nichts
  (`vorstellung_beim_bvwg`).**

**Annahmen:** (1) ‚Längstens für einen rückliegenden Zeitraum von drei Jahren‘: das Modell zählt drei Kalenderjahre
zurück, der Tag selbst zählt mit. (2) Die Fristen des § 93 Abs 3 und § 86 Abs 1 folgen dem AVG (Verschiebung nach § 33
Abs 2 AVG), weil das Bundesamt das AVG anwendet (Lesart). Eine Frist, die den Zeitraum der Unterbrechung im Frühjahr 2020
berührt, ist `none` (`KOVG.Frist`). (3) Bei Einbringung durch die Post ist `einbringen` bzw.
`antrag` der Tag der Übergabe an den Zustelldienst (§ 33 Abs 3 AVG).

## Nicht modelliert

* § 86 Abs 2 und 3 (Schriftform, Nichtigkeit), § 89 siehe `KOVG/Auszahlung.lean`, § 90 (Sachverständige), § 90a (Vertrauensperson bei der
  Untersuchung, seit 1. 9. 2026), § 91 (Entlohnung der Sachverständigen), § 91a und § 91b (Datenschutz), § 94 (Senat mit Laienrichter), § 95 (aufgehoben).

@nicht-modelliert 10008166/p86/abs2: Schriftlichkeit der Bescheide.
@nicht-modelliert 10008166/p86/abs3: Nichtigkeit widersprechender Bescheide; die Folge regeln andere Verfahrensgesetze.
@nicht-modelliert 10008166/p90/abs1: Befragung ärztlicher Sachverständiger.
@nicht-modelliert 10008166/p90/abs2: Untersuchung durch Sachverständige, Organisation.
@nicht-modelliert 10008166/p90/abs3: Untersuchung durch Abteilungsleiter und Amtsärzte, Organisation.
@nicht-modelliert 10008166/p90a: Recht auf eine Vertrauensperson und Information darüber, ohne eigene Rechnung.
@nicht-modelliert 10008166/p86/abs4/satz3: Kein Rückersatz, ohne eigene Rechnung.
@nicht-modelliert 10008166/p94: Zusammensetzung des Senats.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86, 87, 92, 93 KOVG, Bescheide, Anmeldung, Vertretung und Rechtsmittel | `nachzahlung_drei_jahre`, `sechs_wochen_rechtsmittel`
namespace AustrianLawLean.KOVG.Verfahren

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-! ## Bescheide (§ 86) -/

/-- Warum eine Versorgungsleistung neu bemessen wurde (§ 86 Abs 1). -/
inductive Anlass where
  /-- Änderung dieses Bundesgesetzes oder Anpassung nach § 63. -/
  | gesetzOderAnpassung
  /-- Gesetzliche Änderung oder Anpassung bei Pensionen, Renten und Bezügen, Einkommensbeträge und Bewertungssätze (§ 13). -/
  | pensionOderEinkommensbetraege
  /-- Ein anderer Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 86 Abs 1 KOVG: Ein Bescheid ist bei den genannten Anlässen nur auf Antrag zu erlassen, der binnen zwei Monaten nach
der Auszahlung der geänderten Rente gestellt wird (ein Antrag vor der Auszahlung ist `offen`). `nein`: kein Bescheidanspruch, `ja`: Bescheid. Ein Ende an einem freien Tag
rückt (§ 33 Abs 2 AVG). Bei anderen Anlässen sagt Abs 1 nichts (`none`). `none` auch vor dem 1. 1. 2014.
@key 10008166/p86/abs1 -/
def bescheidAufAntrag (anlass : Anlass) (auszahlung : Datum) (antrag : Option Datum) : Option Wertung :=
  if Datum.lt auszahlung ⟨2014, 1, 1⟩ || Frist.beruehrt2020 auszahlung (Datum.plusMonate auszahlung 2) then none
  else match anlass with
    | .sonstiger => none
    | _ => match antrag with
      | none => some .nein
      | some a => if Datum.lt a auszahlung then some .offen else some (Wertung.ofBool (Datum.le a (fristendeAvg33 (Datum.plusMonate auszahlung 2))))

/-- § 86 Abs 1: zwei Monate nach dem 20. März 2026 ist der 20. Mai (Mittwoch); nach dem 6. April der 6. Juni (Samstag), rückt auf den 8. Juni. -/
theorem antrag_zwei_monate :
    bescheidAufAntrag .gesetzOderAnpassung ⟨2026, 3, 20⟩ (some ⟨2026, 5, 20⟩) = some .ja ∧
    bescheidAufAntrag .gesetzOderAnpassung ⟨2026, 3, 20⟩ (some ⟨2026, 5, 21⟩) = some .nein ∧
    bescheidAufAntrag .pensionOderEinkommensbetraege ⟨2026, 4, 6⟩ (some ⟨2026, 6, 8⟩) = some .ja ∧
    bescheidAufAntrag .pensionOderEinkommensbetraege ⟨2026, 4, 6⟩ (some ⟨2026, 6, 9⟩) = some .nein ∧
    bescheidAufAntrag .gesetzOderAnpassung ⟨2026, 3, 20⟩ none = some .nein ∧
    bescheidAufAntrag .gesetzOderAnpassung ⟨2026, 3, 20⟩ (some ⟨2026, 3, 19⟩) = some .offen ∧
    bescheidAufAntrag .sonstiger ⟨2026, 3, 20⟩ (some ⟨2026, 3, 21⟩) = none ∧
    bescheidAufAntrag .gesetzOderAnpassung ⟨2013, 12, 1⟩ (some ⟨2014, 1, 10⟩) = none := by decide +kernel

/-- § 86 Abs 4 Satz 1 und 2 KOVG: Wird ein Bescheid von Amts wegen nach § 68 AVG abgeändert oder behoben, ist ab der
Fälligkeit nachzuzahlen, höchstens drei Jahre zurück, gerechnet von der Erlassung des neuen Bescheides. `none` vor dem
1. 1. 2014.
@key 10008166/p86/abs4/satz1
@key 10008166/p86/abs4/satz2 -/
def nachzahlungAb (faellig bescheid : Datum) : Option Datum :=
  if Datum.lt bescheid ⟨2014, 1, 1⟩ then none
  else
    let grenze := DatumZurueck.monateZurueck bescheid 36
    some (if Datum.lt faellig grenze then grenze else faellig)

/-- § 86 Abs 4: drei Jahre zurück; eine spätere Fälligkeit bleibt; ein Bescheid vom 29. Februar. -/
theorem nachzahlung_drei_jahre :
    nachzahlungAb ⟨2015, 1, 1⟩ ⟨2026, 5, 10⟩ = some ⟨2023, 5, 10⟩ ∧
    nachzahlungAb ⟨2025, 1, 1⟩ ⟨2026, 5, 10⟩ = some ⟨2025, 1, 1⟩ ∧
    nachzahlungAb ⟨2015, 1, 1⟩ ⟨2028, 2, 29⟩ = some ⟨2025, 2, 28⟩ ∧
    nachzahlungAb ⟨2015, 1, 1⟩ ⟨2013, 5, 10⟩ = none := by decide

/-! ## Anmeldung (§ 87) -/

/-- Wo angemeldet wird. -/
inductive Stelle where
  | bundesamt
  | andereBehoerde
  | sozialversicherung
  | gemeindeamt
  /-- Eine Krankenanstalt, in der der Beschädigte untergebracht ist. -/
  | krankenanstalt
  /-- Eine Stelle, die § 87 nicht nennt (etwa ein privater Verein). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 87 Abs 1 Satz 2 und Abs 2 KOVG: Gilt die Anmeldung als ursprünglich beim Bundesamt eingebracht (also mit dem Tag der
Abgabe bei dieser Stelle)? Bei der Krankenanstalt nur für Heilfürsorge und orthopädische Behelfe durch den dort
Untergebrachten. `none`, wenn § 87 zu der Stelle nichts sagt, oder vor dem 1. 1. 2003.
@key 10008166/p87/abs1/satz1
@key 10008166/p87/abs1/satz2
@key 10008166/p87/abs2 -/
def giltAlsEingebracht (abgabe : Datum) (stelle : Stelle) (heilfuersorgeOderOrthopaedie untergebracht : Bool) : Option Bool :=
  if Datum.lt abgabe ⟨2003, 1, 1⟩ then none
  else match stelle with
    | .bundesamt | .andereBehoerde | .sozialversicherung | .gemeindeamt => some true
    | .krankenanstalt => if heilfuersorgeOderOrthopaedie && untergebracht then some true else none
    | .sonstige => none

/-- § 87: die genannten Stellen wirken fristwahrend; die Krankenanstalt nur im Fall des Abs 2. -/
theorem kovg_stellen_faelle :
    giltAlsEingebracht ⟨2026, 1, 1⟩ .gemeindeamt false false = some true ∧
    giltAlsEingebracht ⟨2026, 1, 1⟩ .sozialversicherung false false = some true ∧
    giltAlsEingebracht ⟨2026, 1, 1⟩ .krankenanstalt true true = some true ∧
    giltAlsEingebracht ⟨2026, 1, 1⟩ .krankenanstalt false true = none ∧
    giltAlsEingebracht ⟨2026, 1, 1⟩ .krankenanstalt true false = none ∧
    giltAlsEingebracht ⟨2026, 1, 1⟩ .sonstige true true = none ∧
    giltAlsEingebracht ⟨2002, 12, 31⟩ .bundesamt false false = none := by decide

/-! ## Vertretung (§ 92) -/

/-- Wer als Vertreter auftreten will. -/
inductive Vertreter where
  | rechtsanwalt
  | notar
  /-- Ehegatte, Verwandter oder Verschwägerter der auf- und absteigenden Linie, Geschwister. -/
  | familienmitglied
  | eingetragenerPartner
  /-- Mitglied oder Arbeitnehmer einer Interessenorganisation der Versorgungsberechtigten; `beauftragt`: von ihr zur
  Vertretung allgemein beauftragt. -/
  | organisation (beauftragt : Bool)
  | sonstiger

/-- § 92 Z 1 bis 3 KOVG: Wer darf als bevollmächtigter Vertreter zugelassen werden. `none` vor dem 1. 1. 2014.
@key 10008166/p92/t1
@key 10008166/p92/z1
@key 10008166/p92/z2
@key 10008166/p92/z2a
@key 10008166/p92/z3 -/
def vertreterZulaessig (stichtag : Datum) (v : Vertreter) : Option Bool :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none
  else some (match v with
    | .rechtsanwalt | .notar | .familienmitglied | .eingetragenerPartner => true
    | .organisation b => b
    | .sonstiger => false)

/-- § 92: abschließende Liste („nur“). -/
theorem kovg_vertreter_faelle :
    vertreterZulaessig ⟨2026, 1, 1⟩ .rechtsanwalt = some true ∧ vertreterZulaessig ⟨2026, 1, 1⟩ (.organisation true) = some true ∧
    vertreterZulaessig ⟨2026, 1, 1⟩ (.organisation false) = some false ∧ vertreterZulaessig ⟨2026, 1, 1⟩ .sonstiger = some false ∧
    vertreterZulaessig ⟨2013, 12, 31⟩ .rechtsanwalt = none := by decide

/-! ## Rechtsmittel (§ 93) -/

/-- Die Art des Bescheids. -/
inductive Bescheidart where
  /-- Bescheid des Bundesamts nach Ermittlungsverfahren. -/
  | ordentlich
  /-- Ohne weiteres Ermittlungsverfahren aus gespeicherten oder übermittelten Daten automationsunterstützt erstellt. -/
  | automatisiert
  /-- Bescheid des Bundesministers. -/
  | bundesminister
  deriving DecidableEq, Repr

/-- Das Rechtsmittel. -/
inductive Rechtsmittel where
  | beschwerde
  | vorstellung
  deriving DecidableEq, Repr

/-- § 93 Abs 1 und 2 KOVG: gegen automatisierte Bescheide Vorstellung; gegen Bescheide des Bundesamts über eine Dienstbeschädigung oder
einen Versorgungsanspruch (`ueberVersorgung`) und gegen Bescheide des Bundesministers Beschwerde an das BVwG (Abs 1 Satz 2 schränkt
das nicht auf Versorgungsansprüche ein). `none` für andere Bescheide des Bundesamts, vor dem 1. 1. 2014 und bei automatisierten
Bescheiden vor dem 25. 5. 2018.
@key 10008166/p93/abs1
@key 10008166/p93/abs2 -/
def rechtsmittel (bescheid : Datum) (ueberVersorgung : Bool) (art : Bescheidart) : Option Rechtsmittel :=
  if Datum.lt bescheid ⟨2014, 1, 1⟩ then none
  else match art with
    | .automatisiert => if Datum.lt bescheid ⟨2018, 5, 25⟩ then none else some .vorstellung
    | .bundesminister => some .beschwerde
    | .ordentlich => if ueberVersorgung then some .beschwerde else none

/-- § 93 Abs 2 letzter Satz KOVG: Die Vorstellung hat aufschiebende Wirkung; § 93 sagt für die Beschwerde nichts dazu
(`none`).
@key 10008166/p93/abs2 -/
def aufschiebend (r : Rechtsmittel) : Option Bool :=
  match r with
  | .vorstellung => some true
  | .beschwerde => none

/-- § 93 Abs 3 Satz 1 und 3 KOVG: rechtzeitig binnen sechs Wochen (42 Tage) nach Zustellung oder Verkündung. Bei der
Beschwerde genügt auch die Einbringung beim BVwG (`beimBvwg`); für die Vorstellung sagt der Satz das nicht (`none`). `none`
vor dem 1. 1. 2014 und für Bescheide, die nicht unter § 93 fallen (`unterP93`: Versorgung oder Dienstbeschädigung, Bundesminister
oder automatisiert erstellt). Vorausgesetzt ist eine richtige Rechtsmittelbelehrung
(AVG § 61). Die Erklärung zu Protokoll bei der belangten Behörde ist eine Einbringung (Satz 2).
@key 10008166/p93/abs3/satz1
@key 10008166/p93/abs3/satz2
@key 10008166/p93/abs3/satz3 -/
def fristWahrt (zustellung einbringen : Datum) (unterP93 : Bool) (r : Rechtsmittel) (beimBvwg : Bool) : Option Wertung :=
  if Datum.lt zustellung ⟨2014, 1, 1⟩ || !unterP93 || Frist.beruehrt2020 zustellung (Datum.plusTage zustellung 42) then none
  else if beimBvwg && r == .vorstellung then none
  else some (Wertung.ofBool (Datum.le einbringen (fristendeAvg33 (Datum.plusTage zustellung 42))))

/-- § 93 Abs 3: Für die Vorstellung beim BVwG sagt das Gesetz nichts. -/
theorem vorstellung_beim_bvwg :
    fristWahrt ⟨2026, 3, 6⟩ ⟨2026, 4, 1⟩ true .vorstellung true = none ∧
    fristWahrt ⟨2026, 3, 6⟩ ⟨2026, 4, 1⟩ true .beschwerde true = some .ja := by decide +kernel

/-- § 93: sechs Wochen nach dem 6. März 2026 ist der 17. April (Freitag); nach dem 7. März der 18. April (Samstag), rückt auf den 20. April. -/
theorem sechs_wochen_rechtsmittel :
    fristWahrt ⟨2026, 3, 6⟩ ⟨2026, 4, 17⟩ true .beschwerde false = some .ja ∧
    fristWahrt ⟨2026, 3, 6⟩ ⟨2026, 4, 18⟩ true .beschwerde false = some .nein ∧
    fristWahrt ⟨2026, 3, 7⟩ ⟨2026, 4, 20⟩ true .vorstellung false = some .ja ∧
    fristWahrt ⟨2026, 3, 7⟩ ⟨2026, 4, 21⟩ true .vorstellung false = some .nein ∧
    rechtsmittel ⟨2026, 1, 1⟩ true .automatisiert = some .vorstellung ∧
    rechtsmittel ⟨2026, 1, 1⟩ true .bundesminister = some .beschwerde ∧
    rechtsmittel ⟨2018, 5, 24⟩ true .ordentlich = some .beschwerde ∧
    rechtsmittel ⟨2018, 5, 24⟩ true .automatisiert = none ∧
    rechtsmittel ⟨2026, 1, 1⟩ false .bundesminister = some .beschwerde ∧
    rechtsmittel ⟨2026, 1, 1⟩ false .automatisiert = some .vorstellung ∧
    rechtsmittel ⟨2013, 12, 31⟩ true .ordentlich = none ∧
    fristWahrt ⟨2020, 3, 10⟩ ⟨2020, 3, 20⟩ true .beschwerde false = none ∧
    rechtsmittel ⟨2026, 1, 1⟩ false .ordentlich = none ∧ fristWahrt ⟨2026, 3, 6⟩ ⟨2026, 4, 1⟩ false .beschwerde false = none := by decide +kernel

/-! Grenztage und Randwerte -/
example : rechtsmittel ⟨2014, 1, 1⟩ true .ordentlich = some .beschwerde := by decide +kernel
example : rechtsmittel ⟨2018, 5, 25⟩ true .automatisiert = some .vorstellung := by decide +kernel
example : (fristWahrt ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ true .beschwerde false).isSome = true ∧
    fristWahrt ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ true .beschwerde false = none := by decide +kernel

example : (fristWahrt ⟨2020, 2, 8⟩ ⟨2020, 2, 9⟩ true .beschwerde false).isSome = true ∧
    fristWahrt ⟨2020, 2, 9⟩ ⟨2020, 2, 10⟩ true .beschwerde false = none := by decide +kernel

end AustrianLawLean.KOVG.Verfahren
