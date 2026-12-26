import AustrianLawLean.BAO.Anzeigen
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anzeigen, Bücher, Aufzeichnungen und Wareneingangsbuch (§§ 120 bis 128 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026 und Fassung ab 1. Jänner 2027, CC BY 4.0, Bundesabgabenordnung
(Gesetzesnummer `10003940`): § 120 (`NOR40145156`), § 120a (`NOR40104654`), § 121 (`NOR40104655`), § 121a
(`NOR40217477`; `NOR40274641`, ab 2027), § 122 (`NOR40145058`), § 123 (`NOR12043896`), § 124 (`NOR40173915`),
§ 125 (`NOR40225602`), § 126 (`NOR40258390`), § 127 (`NOR12050444`), § 128 (`NOR40189974`).

Zitate:
* **§ 120 Abs 1 und 3 BAO:** „Die Abgabepflichtigen haben dem Finanzamt alle Umstände anzuzeigen, die hinsichtlich der Einkommensteuer, der Körperschaftsteuer, der Umsatzsteuer oder Abgaben vom Vermögen die persönliche Abgabepflicht begründen, ändern oder beendigen.“ „Weiters ist die Beseitigung einer im vorläufigen Bescheid genannten Ungewissheit (§ 200 Abs. 1) und ein Eintritt eines im Bescheid angeführten, in Betracht kommenden rückwirkenden Ereignisses (§ 295a) der für die Erhebung der betreffenden Abgabe zuständigen Abgabenbehörde anzuzeigen.“
* **§ 120a BAO:** „Die Abgabepflichtigen haben der Abgabenbehörde alle Umstände anzuzeigen, die ihre Abgabepflicht begründen, ändern oder beendigen. Sie haben auch den Wegfall von Voraussetzungen für eine Befreiung von einer Abgabe anzuzeigen.“
* **§ 121 BAO:** „Die Anzeigen gemäß den §§ 120 und 120a sind binnen einem Monat, gerechnet vom Eintritt des anmeldungspflichtigen Ereignisses, zu erstatten.“
* **§ 121a Abs 5 BAO** (bis 31. 12. 2026): „Anzeigen sind auf elektronischem Weg zu übermitteln, es sei denn, dass die elektronische Übermittlung nicht zumutbar ist.“ (ab 1. 1. 2027): „Die Anzeige hat durch Übermittlung des amtlichen elektronischen Formulars im Verfahren FinanzOnline zu erfolgen, es sei denn die elektronische Übermittlung ist nicht zumutbar.“
* **§ 122 BAO:** „Wer Gegenstände herstellen oder gewinnen will, an deren Herstellung, Gewinnung, Wegbringung oder Verbrauch eine Abgabepflicht geknüpft ist, hat dies der Abgabenbehörde vor Eröffnung des Betriebes anzuzeigen.“ „Wer Erzeugnisse oder Waren, für die eine Abgabenbegünstigung unter einer Bedingung gewährt worden ist, in einer Weise verwenden will, die der Bedingung nicht entspricht, hat dies vorher der Abgabenbehörde anzuzeigen.“
* **§ 124 BAO:** „Wer nach dem Unternehmensgesetzbuch oder anderen gesetzlichen Vorschriften zur Führung und Aufbewahrung von Büchern oder Aufzeichnungen verpflichtet ist, hat diese Verpflichtungen auch im Interesse der Abgabenerhebung zu erfüllen.“
* **§ 125 Abs 1 BAO** (Auszug): „dessen Umsatz (Abs. 2) in zwei aufeinander folgenden Kalenderjahren jeweils 700 000 Euro überstiegen hat, verpflichtet, für Zwecke der Erhebung der Abgaben vom Einkommen Bücher zu führen und auf Grund jährlicher Bestandsaufnahmen regelmäßig Abschlüsse zu machen.“
* **§ 125 Abs 3 und 4 BAO:** „Sind die Voraussetzungen des Abs. 1 erfüllt, tritt die Verpflichtung nach Abs. 1 mit Beginn des darauf zweitfolgenden Kalenderjahres ein, sofern sie nicht gemäß Abs. 4 aufgehoben wird.“ „Eine nach Abs. 1 eingetretene Verpflichtung erlischt, wenn die dort genannte Grenze in zwei aufeinanderfolgenden Kalenderjahren nicht überschritten wird, mit Beginn des darauffolgenden Kalenderjahres.“ „Macht der Unternehmer glaubhaft, dass die Grenze des Abs. 1 nur vorübergehend und auf Grund besonderer Umstände überschritten worden ist“.
* **§ 126 Abs 2 BAO** (Auszug): „soweit sie weder nach §§ 124 oder 125 zur Führung von Büchern verpflichtet sind, noch ohne gesetzliche Verpflichtung Bücher führen und soweit Abgabenvorschriften nicht anderes bestimmen“, „ihre Betriebseinnahmen und Betriebsausgaben aufzuzeichnen und zum Ende eines jeden Jahres zusammenzurechnen.“
* **§ 127 BAO:** „Gewerbliche Unternehmer sind verpflichtet, für steuerliche Zwecke ein Wareneingangsbuch zu führen.“ „die nach §§ 124 oder 125 zur Führung von Büchern verpflichtet sind,“ „die Bücher ohne gesetzliche Verpflichtung führen und auf Grund jährlicher Bestandsaufnahmen regelmäßig Abschlüsse machen;“ „die durch eine gesetzliche Vorschrift zur Führung von dem Wareneingangsbuch im wesentlichen entsprechenden Aufzeichnungen verpflichtet sind.“
* **§ 128 Abs 1 BAO:** „Waren, die nach der Art des Betriebes üblicherweise zur gewerblichen Weiterveräußerung erworben werden, sind auch dann einzutragen, wenn sie für betriebsfremde Zwecke verwendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 125 Abs 1 in der Fassung BGBl I 96/2020 gilt ab 1. Jänner 2020; nach § 323 Abs 68 BAO werden für Jahre ab 2020 auch die
Umsätze 2018 und 2019 an der neuen Grenze gemessen. Eine Einheitswertgrenze nennt der geltende Text nicht. § 126 Abs 3
gilt seit 2023 (§ 323 Abs 73), Abs 4 seit 2024 (§ 323 Abs 80). Die Schenkungsmeldung selbst (§ 121a Abs 1 bis 4, 8) rechnet
`BAO.Schenkungsmeldung`, die Aufzeichnungs- und Kassenpflichten der §§ 131 ff `BAO.AufzeichnungenUndKasse`.

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §125`) am 26. Dezember 2026; gelesen wurden die ersten zehn von 23 Treffern. Sie
betreffen überwiegend ältere Fassungen mit anderen Grenzen. Zu §§ 120a, 122, 123, 126 bis 128 wurde nichts eigens abgefragt.

* VwGH 93/15/0141 (ECLI:AT:VWGH:1997:1993150141.X02): »Die Verpflichtung zur Führung von Büchern ergibt sich unabhängig von der Ordnungsmäßigkeit und Vollständigkeit der vorhandenen Aufzeichnungen.«
* VwGH 2006/17/0118 (ECLI:AT:VWGH:2009:2006170118.X03): »Ob bei mehreren Tätigkeiten ein einheitlicher Betrieb oder mehrere Betriebe vorliegen, richtet sich nach der Verkehrsauffassung«.

## Befunde

* **Befund:** Wer nach dem UGB Bücher führen muss, muss das auch für die Steuer, sobald die Pflicht nach dem UGB besteht; die eigene Grenze mit zwei Jahren Vorlauf gilt nur für
  Land- und Forstwirtschaft und wirtschaftliche Geschäftsbetriebe (`bao_buchfuehrung_ugb`, `bao_buchfuehrung_beispiele`).
* **Befund:** Gewerbliche Unternehmer führen ein Wareneingangsbuch nur, wenn sie weder Bücher führen noch gleichwertige Aufzeichnungen haben (`bao_wareneingangsbuch_beispiele`).

## Annahmen und Lesarten

* Das Jahr ist die Jahreszahl; die Umsätze sind in Cent und schon um die nicht zählenden Umsätze bereinigt.
* Vor 2020 sagt `pflicht` nichts (`none`, andere Grenzen). Hängt das Ergebnis ab 2020 davon ab, ob die Pflicht schon nach altem Recht
  bestand (auch: Umsatz 2017), bleibt es ebenfalls bei `none`.
* Die Aufhebung der Pflicht nach Abs 4 ist eine Wertung (‚nur vorübergehend und auf Grund besonderer Umstände‘).
* Die Buchführungspflicht gilt, bis sie erlischt: Sie bleibt, solange nicht zwei Jahre hintereinander die Grenze nicht
  überschritten wird.

## Nicht modelliert

@nicht-modelliert p123/t1: Vorbehalt anderer Anzeigevorschriften ohne eigene Rechtsfolge
@nicht-modelliert p125/abs5/satz1: Bestandsaufnahme ohne stehendes Holz, Umfang der Inventur
@nicht-modelliert p125/abs5/satz2: Geltung von Satz 1 bei jeder Buchführung
@nicht-modelliert p125/abs5/satz3: Verordnungsermächtigung
@nicht-modelliert p126/abs1: Aufzeichnungen nach den einzelnen Abgabenvorschriften, deren Inhalt dort steht
@nicht-modelliert p121a/abs6/satz1: Verordnungsermächtigung (bis 2026)
@nicht-modelliert p121a/abs6/satz2: Verordnung zur elektronischen Übermittlung (bis 2026)
@nicht-modelliert p121a/abs9: Verweisklausel auf das Erbschafts- und Schenkungssteuergesetz 1955
@nicht-modelliert p128/abs4: Bewilligung von Erleichterungen im Einzelfall (Ermessen)
@nicht-modelliert p128/abs3/satz2: Zeitgerechtheit nach § 131 Abs 1 Z 2 lit a, siehe `BAO.AufzeichnungenUndKasse`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120, 120a, 121, 121a Abs 5, 122, 123, 125, 126, 127, 128 BAO (Anzeigepflichten, Buchführungsgrenze, Aufzeichnungen, Wareneingangsbuch) | `bao_buchfuehrung_beispiele`, `bao_buchfuehrung_folgen`, `bao_buchfuehrung_ugb`, `bao_wareneingangsbuch_beispiele`, `bao_anzeigefrist_beispiele`

namespace AustrianLawLean.BAO.Pflichten120

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.BAO.Fristen (fristEnde)

/-- Die beiden Fassungen des § 121a Abs 5: bis 31. Dezember 2026 und ab 1. Jänner 2027. -/
inductive Fassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-! ## Anzeigepflichten (§§ 120 bis 122) -/

/-- Abgaben, für die § 120 Abs 1 oder § 120a die Anzeige verlangt. -/
inductive Abgabe where
  | einkommensteuer
  | koerperschaftsteuer
  | umsatzsteuer
  | vermoegensabgabe
  | landesOderGemeindeabgabe
  | sonstige
  deriving DecidableEq, Repr

/-- § 120 Abs 1 und § 120a: Sind Umstände anzuzeigen, die die Abgabepflicht begründen, ändern oder beenden, oder der Wegfall
    der Voraussetzungen einer Befreiung? Bei den vier Bundesabgaben (Finanzamt) und den Landes- und Gemeindeabgaben ja. Sonst, und
    ohne solche Umstände, sagen die Absätze nichts (`none`); andere Vorschriften können trotzdem eine Anzeige verlangen (§ 123).
    @key 10003940/p120/abs1
    @key 10003940/p120a/t1/satz1
    @key 10003940/p120a/t1/satz2 -/
def anzeigePflicht (a : Abgabe) (aendertPflichtOderBefreiung : Bool) : Option Bool :=
  match a with
  | .sonstige => none
  | _ => if aendertPflichtOderBefreiung then some true else none

/-- § 120 Abs 3: Sind Beseitigung der Ungewissheit (§ 200) oder ein rückwirkendes Ereignis (§ 295a) anzuzeigen? Sonst sagt der
    Absatz nichts (`none`).
    @key 10003940/p120/abs3 -/
def anzeigePflichtNachBescheid (ungewissheitBeseitigt rueckwirkendesEreignis : Bool) : Option Bool :=
  if ungewissheitBeseitigt || rueckwirkendesEreignis then some true else none

/-- § 121: letzter Tag der Anzeige nach §§ 120 und 120a, ein Monat nach dem Ereignis (§ 108).
    @key 10003940/p121/t1 -/
def anzeigeFristEnde (k : Kalender) (ereignis : Datum) : Tag := fristEnde k (.monate 1) ereignis

/-- Auf welchem Weg die Schenkungsmeldung zu erstatten ist. -/
inductive Meldeweg where
  | finanzOnlineFormular
  /-- Elektronisch, auf welchem Weg auch immer. -/
  | elektronisch
  /-- Elektronisch ist nicht zumutbar. -/
  | ohneElektronik
  deriving DecidableEq, Repr

/-- § 121a Abs 5: Elektronisch, außer das ist nicht zumutbar; ab 2027 mit dem amtlichen Formular in FinanzOnline. Für Erwerbe bis
    31. Juli 2008 gibt es die Anzeige nicht (§ 323 Abs 22 BAO, `none`).
    @key 10003940/p121a/abs5 -/
def meldeweg (erwerb : Datum) (f : Fassung) (zumutbar : Bool) : Option Meldeweg :=
  if Datum.le erwerb ⟨2008, 7, 31⟩ then none
  else some (if !zumutbar then .ohneElektronik else if f == .ab2027 then .finanzOnlineFormular else .elektronisch)

/-- § 122 Abs 1 und 2: Ist vorher anzuzeigen? Vor Eröffnung eines Betriebs, der abgabepflichtige Gegenstände erzeugt, und vor
    einer Verwendung begünstigter Waren gegen die Bedingung. Sonst sagt § 122 nichts (`none`).
    @key 10003940/p122/abs1
    @key 10003940/p122/abs2 -/
def vorherAnzuzeigen (herstellenAbgabepflichtigerGegenstaende bedingungswidrigeVerwendung : Bool) : Option Bool :=
  if herstellenAbgabepflichtigerGegenstaende || bedingungswidrigeVerwendung then some true else none

theorem bao_anzeigefrist_beispiele :
    anzeigePflicht .einkommensteuer true = some true ∧ anzeigePflicht .koerperschaftsteuer true = some true ∧
    anzeigePflicht .umsatzsteuer true = some true ∧ anzeigePflicht .vermoegensabgabe true = some true ∧
    anzeigePflicht .landesOderGemeindeabgabe true = some true ∧ anzeigePflicht .sonstige true = none ∧
    anzeigePflicht .einkommensteuer false = none ∧ anzeigePflichtNachBescheid true false = some true ∧
    anzeigePflichtNachBescheid false true = some true ∧ anzeigePflichtNachBescheid false false = none ∧
    anzeigeFristEnde kalender2026 ⟨2026, 3, 2⟩ = tagNr 2026 4 2 ∧
    anzeigeFristEnde kalender2026 ⟨2026, 11, 26⟩ = tagNr 2026 12 28 ∧
    meldeweg ⟨2026, 1, 1⟩ .bis2026 true = some .elektronisch ∧ meldeweg ⟨2027, 1, 1⟩ .ab2027 true = some .finanzOnlineFormular ∧
    meldeweg ⟨2026, 1, 1⟩ .bis2026 false = some .ohneElektronik ∧ meldeweg ⟨2027, 1, 1⟩ .ab2027 false = some .ohneElektronik ∧
    meldeweg ⟨2008, 8, 1⟩ .bis2026 true = some .elektronisch ∧ meldeweg ⟨2008, 7, 31⟩ .bis2026 true = none ∧
    vorherAnzuzeigen true false = some true ∧ vorherAnzuzeigen false true = some true ∧ vorherAnzuzeigen false false = none := by
  decide +kernel

/-! ## Buchführung nach § 125 BAO -/

/-- Die Grenze des § 125 Abs 1, 700 000 Euro, in Cent. -/
def grenzeCent : Nat := 70000000

/-- Art des Betriebs. -/
inductive Betriebsart where
  | landUndForstwirtschaft
  | wirtschaftlicherGeschaeftsbetrieb
  | sonstiger
  deriving DecidableEq, Repr

/-- § 125 Abs 1 Satz 1 und 2: Kommt § 125 überhaupt in Frage? Unternehmer (auch Mitunternehmergesellschaft) mit Land- und
    Forstwirtschaft oder wirtschaftlichem Geschäftsbetrieb, ohne Pflicht schon nach § 124.
    @key 10003940/p125/abs1/satz1
    @key 10003940/p125/abs1/satz2 -/
def anwendbar (b : Betriebsart) (unternehmer mitunternehmerGesellschaft pflichtNachP124 : Bool) : Bool :=
  (unternehmer || mitunternehmerGesellschaft) && !pflichtNachP124 && b != .sonstiger

/-- § 125 Abs 2: Zählt ein Umsatz zur Grenze? Umsätze nach § 1 Abs 1 Z 1 und 2 UStG und aus dem Ausland, außer die in Z 1 bis 4
    genannten, die nicht unmittelbar dem Betriebszweck dienen.
    @key 10003940/p125/abs2/satz1
    @key 10003940/p125/abs2/satz2
    @key 10003940/p125/abs2/z1
    @key 10003940/p125/abs2/z2
    @key 10003940/p125/abs2/z3
    @key 10003940/p125/abs2/z4 -/
def zaehltAlsUmsatz (ustOderAusland unmittelbarZweckdienlich inZ1bis4 : Bool) : Bool :=
  ustOderAusland && !(!unmittelbarZweckdienlich && inZ1bis4)

/-- § 125 Abs 3 Satz 1: Tritt die Pflicht im Jahr `j` ein? Die Umsätze der Jahre `j-3` und `j-2` überstiegen die Grenze. -/
def eintritt (u : Nat → Nat) (j : Nat) : Bool := decide (grenzeCent < u (j - 3)) && decide (grenzeCent < u (j - 2))

/-- § 125 Abs 3 Satz 2: Erlischt die Pflicht im Jahr `j`? Die Jahre `j-2` und `j-1` überstiegen die Grenze nicht. -/
def erloschen (u : Nat → Nat) (j : Nat) : Bool := decide (u (j - 2) ≤ grenzeCent) && decide (u (j - 1) ≤ grenzeCent)

/-- Die Pflicht im Jahr `2020 + k`, wenn sie nach altem Recht bestand (`start`) oder nicht. -/
def verlauf (u : Nat → Nat) (start : Bool) : Nat → Bool
  | 0 => start && !erloschen u 2020
  | k + 1 => eintritt u (2021 + k) || (verlauf u start k && !erloschen u (2021 + k))

/-- § 125 Abs 1 und 3: Besteht im Jahr `j` die Buchführungspflicht? `u` gibt den Umsatz je Jahreszahl. Vor 2020, oder wenn das
    Ergebnis von der Lage nach altem Recht abhängt, `none`.
    @key 10003940/p125/abs3/satz1
    @key 10003940/p125/abs3/satz2 -/
def pflicht (u : Nat → Nat) (j : Nat) : Option Bool :=
  if j < 2020 then none
  else if verlauf u false (j - 2020) == verlauf u true (j - 2020) then some (verlauf u true (j - 2020)) else none

/-- § 125 Abs 4: Ist eine eingetretene Pflicht auf Antrag aufzuheben? Wenn das Überschreiten glaubhaft nur vorübergehend und
    durch besondere Umstände war.
    @key 10003940/p125/abs4 -/
def aufzuheben (antrag : Bool) (voruebergehendBesondereUmstaende : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool antrag) voruebergehendBesondereUmstaende

/-- § 124: Sind für die Abgaben Bücher zu führen? Wenn schon UGB oder andere Vorschriften dazu verpflichten (`pflichtNachGesetz`)
    oder die Pflicht nach § 125 besteht (`pflichtNach125`).
    @key 10003940/p124/t1 -/
def buchfuehrungAbgaben (pflichtNachGesetz pflichtNach125 : Bool) : Bool := pflichtNachGesetz || pflichtNach125

/-- **Befund:** Die Grenze nach beiden Seiten: 700 000 Euro sind nicht überschritten, ein Cent mehr zwei Jahre lang schon; die
    Pflicht beginnt im übernächsten Jahr und erlischt nach zwei Jahren darunter. -/
theorem bao_buchfuehrung_beispiele :
    let zwei := fun j : Nat => if j == 2023 || j == 2024 then 70000001 else 0
    pflicht (fun _ => 70000000) 2030 = some false ∧ pflicht (fun _ => 70000001) 2030 = some true ∧
    pflicht zwei 2026 = some true ∧ pflicht zwei 2025 = some false ∧ pflicht zwei 2027 = some false ∧
    pflicht (fun j => if j == 2023 then 70000001 else 0) 2030 = some false ∧
    pflicht (fun _ => 70000001) 2019 = none ∧ pflicht (fun _ => 70000001) 2020 = none ∧
    pflicht (fun _ => 70000001) 2021 = some true ∧ pflicht (fun _ => 0) 2020 = some false ∧ pflicht (fun _ => 0) 2019 = none ∧
    pflicht (fun j => if j == 2018 || j == 2019 then 0 else 70000001) 2020 = some false ∧
    buchfuehrungAbgaben false false = false ∧ buchfuehrungAbgaben false true = true ∧ buchfuehrungAbgaben true false = true ∧
    anwendbar .landUndForstwirtschaft true false false = true ∧ anwendbar .wirtschaftlicherGeschaeftsbetrieb true false false = true ∧
    anwendbar .sonstiger true false false = false ∧ anwendbar .landUndForstwirtschaft false true false = true ∧
    anwendbar .landUndForstwirtschaft false false false = false ∧ anwendbar .landUndForstwirtschaft true false true = false ∧
    zaehltAlsUmsatz true true true = true ∧ zaehltAlsUmsatz true false true = false ∧ zaehltAlsUmsatz true false false = true ∧
    zaehltAlsUmsatz false true false = false ∧ aufzuheben true .ja = .ja ∧ aufzuheben false .ja = .nein ∧
    aufzuheben true .offen = .offen := by
  decide

/-- **Befund:** Folgen von Jahresumsätzen an der Grenze (ab 2021): Ein Jahr genau auf der Grenze zählt nicht als überschritten, und
    erst zwei solche Jahre hintereinander lassen die Pflicht erlöschen. -/
theorem bao_buchfuehrung_folgen :
    let reihe := fun (l : List Nat) (j : Nat) => if j < 2021 then 0 else l.getD (j - 2021) 0
    let g := grenzeCent
    pflicht (reihe [g + 1, g + 1, g, g, g + 1, g + 1]) 2027 = some false ∧ pflicht (reihe [g + 1, g + 1, 0, g + 1]) 2026 = some true ∧
    pflicht (reihe [0, g + 1, g + 1]) 2025 = some true := by
  decide

/-- **Befund:** Wer nach § 189 UGB rechnungslegungspflichtig ist, führt auch für die Abgaben Bücher; § 125 ist dann nicht
    anzuwenden. -/
theorem bao_buchfuehrung_ugb (art : AustrianLawLean.UGB.Rechnungslegung.Art) (z3 p125 unternehmer mitunternehmer : Bool)
    (b : Betriebsart) (h : AustrianLawLean.UGB.Rechnungslegung.rechnungslegungspflichtig art z3 = true) :
    buchfuehrungAbgaben (AustrianLawLean.UGB.Rechnungslegung.rechnungslegungspflichtig art z3) p125 = true ∧
    anwendbar b unternehmer mitunternehmer (AustrianLawLean.UGB.Rechnungslegung.rechnungslegungspflichtig art z3) = false := by
  simp [buchfuehrungAbgaben, anwendbar, h]

/-! ## Aufzeichnungen (§ 126) -/

/-- Einkünfte, auf die sich die Aufzeichnungspflicht bezieht. -/
inductive Einkunftsart where
  | betrieb
  | kapitalNichtEndbesteuert
  | vermietung
  | sonstigeEinkuenfte
  | nichtselbstaendig
  deriving DecidableEq, Repr

/-- § 126 Abs 2 und 3: Sind Einnahmen und Ausgaben aufzuzeichnen und jährlich zusammenzurechnen? Wenn weder nach §§ 124, 125 noch
    freiwillig Bücher geführt werden und die Abgabenvorschriften nichts anderes bestimmen; sinngemäß für nicht endbesteuerte
    Kapitaleinkünfte, Vermietung und sonstige Einkünfte (Abs 3, für Zuflüsse nach dem 1. Jänner 2023, § 323 Abs 73). `tag`: Tag des
    Zuflusses. Für nichtselbständige Einkünfte sagen die Absätze nichts (`none`).
    @key 10003940/p126/abs2
    @key 10003940/p126/abs3 -/
def aufzuzeichnen (tag : Datum) (e : Einkunftsart) (pflichtNachP124oder125 freiwilligeBuecher anderesBestimmt : Bool) :
    Option Bool :=
  let ergebnis := !pflichtNachP124oder125 && !freiwilligeBuecher && !anderesBestimmt
  match e with
  | .nichtselbstaendig => none
  | .betrieb => some ergebnis
  | _ => if Datum.le tag ⟨2023, 1, 1⟩ then none else some ergebnis

/-- § 126 Abs 4: Muss der Empfänger freigebiger Zuwendungen (§ 4a EStG) Aufzeichnungen führen? Ja; Kassenbestätigungen sind
    Belege. Die Regel gilt ab 1. Jänner 2024 (§ 323 Abs 80).
    @key 10003940/p126/abs4/satz1
    @key 10003940/p126/abs4/satz2 -/
def zuwendungAufzuzeichnen (tag : Datum) (empfaengerNach4a : Bool) : Option Bool :=
  if empfaengerNach4a && !Datum.lt tag ⟨2024, 1, 1⟩ then some true else none

theorem bao_aufzeichnungen_beispiele :
    let t : Datum := ⟨2026, 12, 26⟩
    aufzuzeichnen t .betrieb false false false = some true ∧ aufzuzeichnen t .kapitalNichtEndbesteuert false false false = some true ∧
    aufzuzeichnen t .vermietung false false false = some true ∧ aufzuzeichnen t .sonstigeEinkuenfte false false false = some true ∧
    aufzuzeichnen t .nichtselbstaendig false false false = none ∧ aufzuzeichnen t .betrieb true false false = some false ∧
    aufzuzeichnen t .betrieb false true false = some false ∧ aufzuzeichnen t .betrieb false false true = some false ∧
    aufzuzeichnen ⟨2023, 1, 1⟩ .vermietung false false false = none ∧
    aufzuzeichnen ⟨2023, 1, 2⟩ .vermietung false false false = some true ∧
    aufzuzeichnen ⟨2022, 1, 1⟩ .betrieb false false false = some true ∧
    zuwendungAufzuzeichnen t true = some true ∧ zuwendungAufzuzeichnen t false = none ∧
    zuwendungAufzuzeichnen ⟨2023, 12, 31⟩ true = none ∧ zuwendungAufzuzeichnen ⟨2024, 1, 1⟩ true = some true := by
  decide

/-! ## Wareneingangsbuch (§§ 127, 128) -/

/-- § 127 Abs 1 und 2: Ist ein Wareneingangsbuch zu führen? Gewerbliche Unternehmer, außer sie führen Bücher nach §§ 124, 125 oder
    freiwillig mit jährlichem Abschluss, oder haben gleichwertige gesetzliche Aufzeichnungen.
    @key 10003940/p127/abs1
    @key 10003940/p127/abs2/satz1
    @key 10003940/p127/abs2/lita
    @key 10003940/p127/abs2/litb
    @key 10003940/p127/abs2/litc -/
def wareneingangsbuchPflicht (gewerblich buchpflichtig freiwilligMitAbschluss gleichwertigeAufzeichnungen : Bool) : Bool :=
  gewerblich && !buchpflichtig && !freiwilligMitAbschluss && !gleichwertigeAufzeichnungen

theorem bao_wareneingangsbuch_beispiele :
    wareneingangsbuchPflicht true false false false = true ∧ wareneingangsbuchPflicht false false false false = false ∧
    wareneingangsbuchPflicht true true false false = false ∧ wareneingangsbuchPflicht true false true false = false ∧
    wareneingangsbuchPflicht true false false true = false := by
  decide

/-- § 128 Abs 1: Ist die Ware einzutragen? Zur gewerblichen Weiterveräußerung erworbene Waren, und üblicherweise dazu erworbene
    auch bei betriebsfremder Verwendung.
    @key 10003940/p128/abs1/satz1
    @key 10003940/p128/abs1/satz2 -/
def einzutragen (zurWeiterveraeusserung ueblicherweiseWeiterveraeussert betriebsfremdVerwendet : Bool) : Bool :=
  zurWeiterveraeusserung || (ueblicherweiseWeiterveraeussert && betriebsfremdVerwendet)

/-- Die Angaben einer Eintragung nach § 128 Abs 2. -/
structure Eintragung where
  nummer : Bool
  datum : Bool
  lieferant : Bool
  bezeichnung : Bool
  preis : Bool
  belegHinweis : Bool
  deriving DecidableEq, Repr

/-- § 128 Abs 2: Hat die Eintragung alle Angaben?
    @key 10003940/p128/abs2/satz1
    @key 10003940/p128/abs2/lita
    @key 10003940/p128/abs2/litb
    @key 10003940/p128/abs2/litc
    @key 10003940/p128/abs2/litd
    @key 10003940/p128/abs2/lite
    @key 10003940/p128/abs2/litf -/
def eintragungVollstaendig (e : Eintragung) : Bool :=
  e.nummer && e.datum && e.lieferant && e.bezeichnung && e.preis && e.belegHinweis

/-- § 128 Abs 3 Satz 1 und 3: Zeitliche Reihenfolge, monatliche und jährliche Summen; ist ein Beleg erteilt, die Nummer darauf.
    @key 10003940/p128/abs3/satz1
    @key 10003940/p128/abs3/satz3 -/
def fuehrungOrdnungsgemaess (reihenfolge monatsUndJahressummen belegErteilt nummerAufBeleg : Bool) : Bool :=
  reihenfolge && monatsUndJahressummen && (!belegErteilt || nummerAufBeleg)

theorem bao_eintragung_beispiele :
    einzutragen true false false = true ∧ einzutragen false true true = true ∧ einzutragen false true false = false ∧
    einzutragen false false true = false ∧ eintragungVollstaendig ⟨true, true, true, true, true, true⟩ = true ∧
    eintragungVollstaendig ⟨true, true, true, true, false, true⟩ = false ∧
    eintragungVollstaendig ⟨true, true, true, true, true, false⟩ = false ∧ fuehrungOrdnungsgemaess true true true true = true ∧
    fuehrungOrdnungsgemaess true true true false = false ∧ fuehrungOrdnungsgemaess true true false false = true ∧
    fuehrungOrdnungsgemaess false true false false = false := by
  decide

end AustrianLawLean.BAO.Pflichten120
