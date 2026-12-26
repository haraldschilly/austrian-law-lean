import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fachhochschulgesetz: Kollegium und Studiengangsleitung (§ 10 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 26. Dezember 2026: § 10 (`NOR40278445`, gilt seit 2. Juli 2026), § 27 (`NOR40278449`), § 3b (`NOR40225381`).
Die Fassung am 1. Juli 2026 (`NOR40261607`) unterschied sich in Abs 3 Z 8 und 10 (Studien- und Prüfungsordnungen statt Curricula und
genereller Bestimmungen).

* **§ 10 Abs 1 FHG:** „Dieses hat mindestens zweimal jährlich zusammenzutreten.“
* **§ 10 Abs 2 FHG:** „Dem Kollegium gehören neben der Leiterin oder dem Leiter des Kollegiums und ihrer oder seiner Stellvertretung sechs
  Leiterinnen oder Leiter der jeweils eingerichteten Fachhochschul-Studiengänge, sechs Vertreterinnen oder Vertreter des Lehr- und
  Forschungspersonals sowie vier Vertreterinnen oder Vertreter der Studierenden der Fachhochschul-Studiengänge an.“ „Sollten weniger als sechs
  Leiterinnen oder Leiter von Fachhochschul-Studiengängen zur Verfügung stehen, ist deren Anzahl aus dem Kreis der Vertreterinnen oder
  Vertreter des Lehr- und Forschungspersonals zu ergänzen.“
* **§ 10 Abs 3 Z 1 FHG:** „Wahl der Leitung sowie der Stellvertretung auf Grund eines Dreiervorschlages des Erhalters. Mit Zustimmung des
  Kollegiums kann dieser Vorschlag auf zwei Personen reduziert werden. Die vorgeschlagenen Personen müssen hauptberuflich tätig sein. Gibt
  die amtierende Kollegiumsleitung und/oder deren Stellvertretung ihr Interesse bekannt, die Funktion für eine weitere Funktionsperiode
  auszuüben, kann eine Bestellung ohne Wahl erfolgen, wenn das Kollegium mit Zweidrittelmehrheit und der Erhalter zustimmen.“
* **§ 10 Abs 6 FHG:** „Gegen Entscheidungen der Kollegiumsleitung gemäß Abs. 4 Z 4 ist eine Beschwerde an das Bundesverwaltungsgericht
  zulässig. Gegen Entscheidungen der Studiengangsleitung haben Studierende sowie Aufnahmewerberinnen und Aufnahmewerber die Möglichkeit einer
  Beschwerde an das Kollegium.“
* **§ 3b Abs 6 FHG:** „Gegen Entscheidungen in studienrechtlichen Angelegenheiten ist eine Beschwerde an das Bundesverwaltungsgericht zulässig.“
* **§ 10 Abs 8 FHG:** „Die Verwendung dieser Bezeichnungen ist jeweils nur mit dem Zusatz „FH“, „(FH)“ oder „Fachhochschul-...“ zulässig.“
* **§ 27 Abs 24 FHG:** „Änderungen in der Satzung, die aufgrund § 10 Abs. 3 Z 10 in der Fassung des Bundesgesetzes BGBl. I Nr. 48/2026
  notwendig sind, sind bis zum Ablauf des 31. Dezember 2027 umzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die modellierte Fassung gilt seit 2. Juli 2026 (BGBl. I Nr. 48/2026, § 26 Abs 17 FHG). Die Funktionen mit Stichtag geben davor `none`.
Zusammensetzung, Sitzungen, Wahlvorschlag und Beschwerdewege lauteten schon am 1. Juli 2026 gleich.

## Lesart

* **Zweidrittelmehrheit (`wiederbestellung`):** Der Text sagt nicht, ob von den abgegebenen Stimmen oder von allen Mitgliedern. Das Modell
  rechnet beide; nur wenn beide zustimmen, ist es `ja`, nur wenn keine zustimmt, `nein`.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FHG §10"` bei VwGH und VfGH (0), `"FHStG §10"` bei VwGH (2, **VwGH Ro 2014/10/0034**
vom 27. 3. 2014, ECLI:AT:VWGH:2014:RO2014100034.J01, zur Parteistellung nach § 10 Abs 3 Z 9 und dem UG in früherer Fassung; nicht
verwertet) und VfGH (0).
Bei Bvwg 3 Treffer unter `"FHG §10"`, zu Nostrifizierung und § 10 Abs 4 Z 4 (W128 2318001-2, W227 2291800-2, W129 2312499-1; nicht verwertet).

* **OGH 13. 6. 2019, 4 Ob 93/19h** (`ECLI:AT:OGH0002:2019:0040OB00093.19H.0613.000`, Volltext gelesen): Parteien und Vorinstanzen
  gingen davon aus, und der OGH nannte das zutreffend, dass die Entscheidung des Fachhochschulkollegiums über eine Beschwerde in Studien-,
  insbesondere Prüfungsangelegenheiten ein privatrechtliches Streitentscheidungsverfahren aufgrund des Ausbildungsvertrags ist und den
  Rechtsschutz die ordentlichen Gerichte gewähren (RIS-Rechtssatz RS0132735: »den gebotenen Rechtsschutz gewährleisten bei
  Streitigkeiten aus dem privatrechtlichen Ausbildungsverhältnis die ordentlichen Gerichte«). Es war nicht strittig und ist kein
  eigens begründeter Rechtssatz (`gericht_nach_kollegium`). Die Entscheidung verweist auf VfGH B 572/2013 und OGH 9 Ob 1/14h (beide
  hier nicht gelesen).

## Befunde

* **Studierende und Aufnahmewerbende gehen zum Kollegium (`studiengangsleitung_zum_kollegium`),** außer bei gemeinsam eingerichteten Studien
  mit Universität oder Pädagogischer Hochschule (§ 3b Abs 6: in studienrechtlichen Angelegenheiten Bundesverwaltungsgericht).
* **Nach dem Kollegium bleibt Studierenden der Weg zum ordentlichen Gericht (`gericht_nach_kollegium`),** so die Rechtsprechung; das
  Gesetz selbst sagt das nicht.

## Nicht modelliert

* @nicht-modelliert p10/abs1/satz1: Pflicht, ein Kollegium einzurichten, ohne Voraussetzung und ohne Rechtsfolge.
* @nicht-modelliert p10/abs2/satz2: Die Personengruppen wählen ihre Vertretungen; Wahlordnung in der Satzung, keine Zahl und keine Frist.
* @nicht-modelliert p10/abs2/satz3: Entsendung der Studierenden nach § 32 Abs 1 HSG 2014, dort geregelt.
* @nicht-modelliert p10/abs2/satz5: Gendergerechte Repräsentanz ‚nach Möglichkeit‘, kein Maß und keine Rechtsfolge.
* @nicht-modelliert p10/abs3/z1/satz6: Führung eines von zwei Titeln, ohne Voraussetzung außer dem Amt selbst.
* @nicht-modelliert p10/abs3/z5: Antragstellung zum Budget, Aufgabe ohne Voraussetzung.
* @nicht-modelliert p10/abs3/z7: Koordination des Lehrbetriebs, Aufgabe ohne Voraussetzung.
* @nicht-modelliert p10/abs3/z8: Qualitätssicherung und Evaluierung, Aufgabe ohne Voraussetzung.

* @nicht-modelliert p3b/abs1: Vereinbarung der Einrichtungen, ohne Rechtsfolge im Modell.
* @nicht-modelliert p3b/abs2: Zuordnung der Fächer im Curriculum.
* @nicht-modelliert p3b/abs3: Verordnungen und Vereinbarungen zur Zuständigkeit.
* @nicht-modelliert p3b/abs4: Zulassung nur an einer Einrichtung, Wahl und Bestimmung.
* @nicht-modelliert p3b/abs5: Aufgaben der zulassenden Einrichtung.
* @nicht-modelliert p3b/abs7: Lehramtsstudien nur gemeinsam.
* Die Aufgaben nach Abs 3 und 4 als Aufgabenliste (Organisationsrecht), die Wahlordnung und Präsenzquoren (Satzung), die gendergerechte
  Repräsentanz (‚nach Möglichkeit‘), die Entsendung der Studierenden (§ 32 HSG 2014), Abs 7, 9 und 10 (Forschungsbeteiligung, Bundeswappen,
  Auskunftspflicht).

* @nicht-modelliert p10/abs4: Aufgaben der Kollegiumsleitung (Organisationsrecht), ohne Rechtsfolge außer dem Verweis in Abs 6.
* @nicht-modelliert p10/abs5: Aufgabenliste der Studiengangsleitung; die Entscheidungen selbst stehen bei den §§ 11 bis 21.
* @nicht-modelliert p10/abs7: Pflicht zur Beteiligung des Personals an Forschung, ohne Rechtsfolge.
* @nicht-modelliert p10/abs9: Recht zur Führung des Bundeswappens, ohne Voraussetzung über den Status hinaus.
* @nicht-modelliert p10/abs10: Auskunftsrecht des Bundesministeriums und Auskunftspflicht, ohne eigene Rechenregel.
* @nicht-modelliert p27/abs1: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs2: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs3: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs4: Führung bereits verliehener Grade: die Führung mit dem Zusatz steht in `FHG.Grade.fuehrungZulaessig`; der Rest ist Übergangsrecht.
* @nicht-modelliert p27/abs5: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs6: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs7: Einrichtung der Kollegien bis 2012, abgelaufen.
* @nicht-modelliert p27/abs8: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs9: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs10: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs11: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs12: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs13: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs14: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs15: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs17: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs18: Übergangsrecht zu früheren Fassungen (Diplomstudien, Fachhochschulrat, Lehrgänge), ohne Wirkung auf die modellierten Fassungen.
* @nicht-modelliert p27/abs19: Für früher Aufgenommene gilt die Vorfassung des § 9 weiter (siehe `FHG.Hochschullehrgang`); diese ist nicht modelliert.
* @nicht-modelliert p27/abs21: Satzungsfrist bis 30. August 2025 zur Novelle 2024, abgelaufen.
* @nicht-modelliert p27/abs22: Übergang der Anerkennung (§ 12), siehe `FHG.Anerkennung`.
* @nicht-modelliert p27/abs23: Übergang der Anerkennung (§ 12), siehe `FHG.Anerkennung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 27 Abs 24 FHG: Kollegium (18 Mitglieder), Wahl der Leitung, Wiederbestellung, Beschwerdewege, Titel nur mit FH | `kollegium_vorschlag_beispiele`, `studiengangsleitung_zum_kollegium`, `gericht_nach_kollegium`

namespace AustrianLawLean.FHG.Kollegium

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 10 in der geltenden Fassung seit 2. Juli 2026. -/
def abJuli2026 : Datum := ⟨2026, 7, 2⟩

/-- Die Sitze des Kollegiums. -/
structure Sitze where
  leitung : Nat
  studiengangsleitungen : Nat
  lehrpersonal : Nat
  studierende : Nat
  deriving DecidableEq, Repr

/-- Die Zahl der Mitglieder. -/
def Sitze.summe (s : Sitze) : Nat := s.leitung + s.studiengangsleitungen + s.lehrpersonal + s.studierende

/-- § 10 Abs 2 FHG: Sitze, wenn `verfuegbar` Studiengangsleitungen zur Verfügung stehen. Fehlende Sitze gehen an das Lehrpersonal.

    @key p10/abs2/satz1 @key p10/abs2/satz4 -/
def sitze (verfuegbar : Nat) : Sitze :=
  { leitung := 2, studiengangsleitungen := min verfuegbar 6, lehrpersonal := 6 + (6 - min verfuegbar 6), studierende := 4 }

/-- Immer 18 Mitglieder (folgt unmittelbar aus `sitze`). -/
theorem kollegium_18 (n : Nat) : (sitze n).summe = 18 := by
  simp only [sitze, Sitze.summe]
  omega

example : (sitze 6).lehrpersonal = 6 ∧ (sitze 4).studiengangsleitungen = 4 ∧ (sitze 4).lehrpersonal = 8 ∧ (sitze 0).lehrpersonal = 12 ∧
    (sitze 10).studiengangsleitungen = 6 ∧ (sitze 4).summe = 18 := by decide
example : (sitze 3).summe = 18 := kollegium_18 3

/-- § 10 Abs 1 Satz 2 FHG: Mindestens zwei Sitzungen im Jahr.

    @key p10/abs1/satz2 -/
def sitzungenGenug (anzahl : Nat) : Bool := decide (2 ≤ anzahl)

example : sitzungenGenug 1 = false ∧ sitzungenGenug 2 = true := by decide

/-- § 10 Abs 3 Z 1 Satz 1 bis 3 FHG: Ist der Wahlvorschlag des Erhalters in Ordnung? `hauptberuflich` je vorgeschlagener Person. Drei
    Personen, oder mit Zustimmung des Kollegiums zwei.

    @key p10/abs3/z1/satz1-3 -/
def vorschlag (hauptberuflich : List Bool) (zustimmungZuZwei : Bool) : Bool :=
  (hauptberuflich.length == 3 || (hauptberuflich.length == 2 && zustimmungZuZwei)) && hauptberuflich.all id

/-- Drei ja, zwei nur mit Zustimmung, eins und vier nie, nebenberuflich nie. -/
theorem kollegium_vorschlag_beispiele :
    vorschlag [true, true, true] false = true ∧ vorschlag [true, true] true = true ∧ vorschlag [true, true] false = false ∧
    vorschlag [true] true = false ∧ vorschlag [true, true, true, true] true = false ∧ vorschlag [true, true, false] false = false := by
  decide

/-- Zwei Drittel von `n`: `3 * ja ≥ 2 * n` mit mindestens einer Stimme. -/
def zweiDrittel (ja n : Nat) : Bool := decide (0 < n) && decide (2 * n ≤ 3 * ja)

/-- § 10 Abs 3 Z 1 Satz 4 FHG: Bestellung ohne Wahl. Voraussetzungen: Interesse bekanntgegeben, Zweidrittelmehrheit des Kollegiums
    (`jaStimmen`, `abgegeben`, `mitglieder`; offene Bezugsgröße) und Zustimmung des Erhalters. Wiederholte Wiederbestellungen sind
    zulässig (Satz 5): die Zahl früherer Perioden ist deshalb keine Eingabe. `none` vor dem 2. Juli 2026 oder bei unmöglichen Zahlen
    (mehr Ja als abgegebene Stimmen, mehr Stimmen als Mitglieder, keine oder mehr als 18 Mitglieder nach Abs 2).

    @key p10/abs3/z1/satz4-5 -/
def wiederbestellung (interesse erhalterStimmtZu : Bool) (jaStimmen abgegeben mitglieder : Nat) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2026 || decide (abgegeben < jaStimmen) || decide (mitglieder < abgegeben) || mitglieder == 0
      || decide (18 < mitglieder) then none
  else some <|
    if !interesse || !erhalterStimmtZu then .nein
    else match zweiDrittel jaStimmen abgegeben, zweiDrittel jaStimmen mitglieder with
      | true, true => .ja
      | false, false => .nein
      | _, _ => .offen

/-- Zwölf von 18 ist zwei Drittel nach beiden Rechnungen, elf nach keiner, zehn von 15 abgegebenen nur nach der ersten. -/
theorem kollegium_wiederbestellung_beispiele :
    wiederbestellung true true 12 18 18 ⟨2026, 8, 1⟩ = some .ja ∧ wiederbestellung true true 11 18 18 ⟨2026, 8, 1⟩ = some .nein ∧
    wiederbestellung true true 10 15 18 ⟨2026, 8, 1⟩ = some .offen ∧ wiederbestellung true false 18 18 18 ⟨2026, 8, 1⟩ = some .nein ∧
    wiederbestellung false true 18 18 18 ⟨2026, 8, 1⟩ = some .nein ∧ wiederbestellung true true 19 18 18 ⟨2026, 8, 1⟩ = none ∧
    wiederbestellung true true 12 18 18 ⟨2026, 7, 1⟩ = none ∧ wiederbestellung true true 12 19 19 ⟨2026, 8, 1⟩ = none ∧
    wiederbestellung false true 0 0 0 ⟨2026, 8, 1⟩ = none := by decide

/-- § 10 Abs 3 FHG: Braucht die Aufgabe mit Ziffer `z` das Einvernehmen mit dem Erhalter? Die Aufgaben haben die Ziffern 1 bis 11;
    für eine andere Zahl ist das Ergebnis `none`.

    @key p10/abs3/satz1 -/
def einvernehmen (z : Nat) : Option Bool :=
  if z == 0 || decide (11 < z) then none else some (z == 3 || z == 4 || z == 6 || z == 9 || z == 10)

/-- Genau die fünf Ziffern (entfaltet die Definition).

    @key p10/abs3/z3 @key p10/abs3/z4 @key p10/abs3/z6 @key p10/abs3/z9 @key p10/abs3/z10 -/
theorem einvernehmen_gdw (z : Nat) : einvernehmen z = some true ↔ z = 3 ∨ z = 4 ∨ z = 6 ∨ z = 9 ∨ z = 10 := by
  unfold einvernehmen
  split
  · rename_i h
    simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at h
    constructor
    · intro x; cases x
    · omega
  · rename_i h
    simp only [Option.some.injEq, Bool.or_eq_true, beq_iff_eq]
    omega

example : einvernehmen 7 = some false ∧ einvernehmen 10 = some true ∧ einvernehmen 11 = some false ∧ einvernehmen 1 = some false ∧
    einvernehmen 0 = none ∧ einvernehmen 12 = none := by decide

/-- § 10 Abs 3 Z 2 FHG: Gehört ein Antrag auf Abberufung der Leitung oder Stellvertretung (oder die Stellungnahme zu einer Absicht des
    Erhalters) zu den Aufgaben? Der Fall: die Organe haben ihre Aufgaben gröblich verletzt oder vernachlässigt, oder sie sind nicht
    mehr in der Lage, sie zu erfüllen. Beides sind Wertungen. `none` vor dem 2. Juli 2026.

    @key p10/abs3/z2 -/
def abberufungsFall (gröblichVerletzt nichtMehrInDerLage : Wertung) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2026 then none else some (gröblichVerletzt.oder nichtMehrInDerLage)

example : abberufungsFall .ja .nein ⟨2026, 8, 1⟩ = some .ja ∧ abberufungsFall .nein .ja ⟨2026, 8, 1⟩ = some .ja ∧
    abberufungsFall .nein .nein ⟨2026, 8, 1⟩ = some .nein ∧ abberufungsFall .offen .nein ⟨2026, 8, 1⟩ = some .offen ∧
    abberufungsFall .ja .nein ⟨2026, 7, 1⟩ = none := by decide

/-- Wer entschieden hat. -/
inductive Organ where
  /-- Kollegiumsleitung, Verleihung oder Widerruf akademischer Grade oder Nostrifizierung (Abs 4 Z 4). -/
  | kollegiumsleitungGrade
  | studiengangsleitung
  deriving DecidableEq, Repr

/-- Wer sich beschwert. -/
inductive Person where
  | studierende
  | aufnahmewerber
  | sonstige
  deriving DecidableEq, Repr

/-- Die Beschwerdeinstanz. -/
inductive Instanz where
  | bundesverwaltungsgericht
  | kollegium
  | ordentlicheGerichte
  deriving DecidableEq, Repr

/-- § 10 Abs 6 und § 3b Abs 6 FHG: Wohin geht die Beschwerde? Bei einem gemeinsam eingerichteten Studium mit einer Universität oder
    Pädagogischen Hochschule (`gemeinsamMitUniOderPh`) ist in studienrechtlichen Angelegenheiten (`studienrechtlich`) die Beschwerde an
    das Bundesverwaltungsgericht zulässig; über andere Entscheidungen dort sagt § 3b Abs 6 nichts (`none`). Sonst: andere Personen gegen die Studiengangsleitung nennt der Text nicht (`none`).
    Die Entscheidung über die Beschwerde trifft nach Abs 3 Z 11 das Kollegium.

    @key p10/abs6 @key p10/abs3/z11 @key p3b/abs6 -/
def beschwerde (gemeinsamMitUniOderPh studienrechtlich : Bool) : Organ → Person → Option Instanz
  | .kollegiumsleitungGrade, _ => some .bundesverwaltungsgericht
  | .studiengangsleitung, p =>
    if gemeinsamMitUniOderPh then (if studienrechtlich then some .bundesverwaltungsgericht else none)
    else match p with
      | .studierende => some .kollegium
      | .aufnahmewerber => some .kollegium
      | .sonstige => none

theorem studiengangsleitung_zum_kollegium :
    beschwerde false true .studiengangsleitung .studierende = some .kollegium ∧
    beschwerde false true .studiengangsleitung .aufnahmewerber = some .kollegium ∧
    beschwerde false true .studiengangsleitung .sonstige = none ∧
    beschwerde true true .studiengangsleitung .studierende = some .bundesverwaltungsgericht ∧
    beschwerde true false .studiengangsleitung .studierende = none ∧
    beschwerde false true .kollegiumsleitungGrade .studierende = some .bundesverwaltungsgericht := by
  decide

/-- Wohin kann man sich nach der Entscheidung des Kollegiums über die Beschwerde wenden? Nach der Rechtsprechung (OGH 4 Ob 93/19h,
    `ECLI:AT:OGH0002:2019:0040OB00093.19H.0613.000`, RS0132735; dort unstrittig vorausgesetzt) haben Studierende den Rechtsschutz vor den
    ordentlichen Gerichten, weil das Verhältnis privatrechtlich ist. Die Entscheidung betrifft Studierende mit Ausbildungsvertrag;
    für Aufnahmewerbende, für gemeinsam eingerichtete Studien und für andere Personen ist das Ergebnis `none`. Ein Stichtag fehlt: die
    Aussage ist Rechtsprechung, kein datierter Gesetzestext. -/
def gerichtNachKollegium (gemeinsamMitUniOderPh : Bool) (p : Person) : Option Instanz :=
  if !gemeinsamMitUniOderPh && p == .studierende then some .ordentlicheGerichte else none

/-- **Rechtsprechung** (OGH 4 Ob 93/19h): Studierende, nicht Aufnahmewerbende. -/
theorem gericht_nach_kollegium :
    gerichtNachKollegium false .studierende = some .ordentlicheGerichte ∧ gerichtNachKollegium false .aufnahmewerber = none ∧
    gerichtNachKollegium false .sonstige = none ∧ gerichtNachKollegium true .studierende = none := by decide

/-- § 10 Abs 8 Satz 2 FHG: Die gestattete Bezeichnung des Universitätswesens nur mit „FH“, „(FH)“ oder „Fachhochschul-“. `gestattetImEinvernehmen`:
    Der Erhalter hat sie im Einvernehmen mit dem Kollegium und nach den Richtlinien der Satzung gestattet (Satz 1).

    @key p10/abs8 -/
def universitaetsbezeichnungZulaessig (gestattetImEinvernehmen mitZusatz : Bool) : Bool := gestattetImEinvernehmen && mitZusatz

example : universitaetsbezeichnungZulaessig true true = true ∧ universitaetsbezeichnungZulaessig true false = false ∧
    universitaetsbezeichnungZulaessig false true = false := by decide

/-- § 27 Abs 24 FHG: Frist für die Satzungsänderungen aufgrund der Novelle 2026: bis zum Ablauf des 31. Dezember 2027.

    @key p27/abs24 -/
def satzungRechtzeitig (umgesetzt : Datum) : Bool := umgesetzt.le ⟨2027, 12, 31⟩

example : satzungRechtzeitig ⟨2027, 12, 31⟩ = true ∧ satzungRechtzeitig ⟨2028, 1, 1⟩ = false := by decide

end AustrianLawLean.FHG.Kollegium
