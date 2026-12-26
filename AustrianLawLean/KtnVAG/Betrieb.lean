import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Veranstaltungsgesetz 2010: Stätten, Berechtigung, Überwachung, Strafen, Übergang (§§ 9, 10, 12, 13, 17, 20, 22, 23, 30, 33)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 26. Dezember 2026, Gesetzesnummer 20000230. Dokumentnummern:
§ 9 `LKT40012732` (ab 1. Dezember 2018), § 10 `LKT40011786`, § 13 `LKT40011789`, § 17 `LKT40011792`, § 22
`LKT40011795` (je ab 1. November 2017), § 12 `LKT40017828` (ab 1. Jänner 2022), § 20 `LKT40009597` (ab 1. Jänner 2014),
§ 23 `LKT40009600`, § 30 `LKT40020973` (ab 11. März 2026), § 33 `LKT40008380`. CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 9 Abs 1: „Veranstaltungsstätten, die ausschließlich oder überwiegend für Veranstaltungszwecke bestimmt sind, und
Veranstaltungseinrichtungen bedürfen jedenfalls zu ihrem Betrieb einer behördlichen Genehmigung“, außer nach Abs 3.

§ 10 Abs 3: „Eine Änderung ist hingegen insbesondere dann nicht als wesentlich einzustufen, wenn Anlagen oder Ausstattungen
durch gleichartige oder verbesserte Anlagen oder Ausstattungen ersetzt werden.“

§ 17 Abs 4: Der Verzicht „wird mit dem Einlangen der Verzichtserklärung bei der Behörde unwiderruflich und, sofern in der
Verzichtserklärung nicht ein späterer Zeitpunkt angegeben ist, wirksam.“

§ 22 Abs 2: Sind durch Mängel „die Sicherheit oder die Gesundheit von Menschen“ gefährdet, hat die Behörde auszusprechen, dass
die Stätte „bis zur Beseitigung der Mängel nicht verwendet werden dürfen“.

§ 20 Abs 4: Die Behörde darf eine bewilligungspflichtige Veranstaltung untersagen, die ohne Bewilligung, entgegen der
Versagung oder einem Verbot oder ‚ohne die erforderliche Genehmigung der Veranstaltungsstätte‘ durchgeführt wird.

§ 23 Abs 3: Die Organe der Überwachungsbehörde dürfen Veranstaltungen ohne Bescheid untersagen, „a) bei denen
festgestellte Mängel nicht innerhalb der nach Abs. 2 festzusetzenden Frist behoben werden oder b) bei denen eine
unmittelbare Gefahr“ besteht, vor dem Beginn oder während der Durchführung. Abs 5: Veranstaltungen, die trotz eines
Untersagungsgrundes nach § 6 Abs 4 und 8 oder § 21 Abs 5 durchgeführt werden, dürfen verhindert oder beendet werden.

§ 30 Abs 1: Verwaltungsübertretung, „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“; Abs 2: „mit
Geldstrafe bis zu 7260 Euro“; Abs 3: „Der Versuch ist strafbar.“

§ 33 Abs 9: Wer beim Inkrafttreten eine nach dem Gesetz 1997 keiner Bewilligung bedürftige,
nun bewilligungspflichtige Veranstaltung durchführt, hat „binnen sechs Monaten ab dem
Zeitpunkt nach Abs. 1 um Bewilligung dieser Veranstaltung anzusuchen“.

## Geltungsbeginn

Die Funktionen mit `tag` antworten `none` für Tage vor dem 1. November 2017 (§§ 10, 13, 17, 22), 1. Dezember 2018 (§ 9),
1. Jänner 2022 (§ 12), 1. Jänner 2014 (§§ 20 und 23) und 11. März 2026 (§ 30). § 30 lautete davor (`LKT40011799`) anders: lit d
nannte auch § 8, lit e erfasste, wer eine verbotene Veranstaltung ‚beginnt oder nicht beendet‘ (heute ‚durchführt‘); die
Höchststrafe war dieselbe. Ältere Taten beurteilt das Modell nicht; für die Günstigkeit gilt § 1 Abs 2 VStG (`VStG`).
Das Gesetz trat „dem der Kundmachung folgenden Monatsersten“ in Kraft (§ 33 Abs 1); die konsolidierten Dokumente nennen den
1. April 2011.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "VeranstaltungsG Krnt 2010"`, Vwgh und Lvwg): zwei Rechtssätze, beide
VwGH 13. 2. 2024, Ra 2024/02/0025 (`ECLI:AT:VWGH:2024:RA2024020025.L01`, `…L02`), zu § 33 Abs 7 und § 8 Abs 3. Zu §§ 9, 10,
12, 13, 17, 20, 22, 23 und 30 wurde keine Entscheidung gefunden.

* **VwGH 13. 2. 2024, Ra 2024/02/0025:** »Nach § 33 Abs. 7 Krnt VeranstaltungsG 2010 bleiben jedwede Auflagen in
  rechtskräftigen Bewilligungsbescheiden nur dann aufrecht, wenn sie auch nach dem Krnt VeranstaltungsG 2010 vorgeschrieben
  werden dürften.« Das Modell folgt dem (`auflageAufrecht`); der Fall betraf das Karfreitagsverbot, das der VfGH seither
  aufgehoben hat (`KtnVAG.Geltung`).

## Befunde

* **Bloßes Gastgewerbe braucht keine eigene Stättengenehmigung,** solange die Veranstaltung nicht über den Rahmen hinausgeht
  (`ktn_genehmigung_beispiele`); ob auch eine sonstige Stätte, die nicht überwiegend Veranstaltungen dient, eine braucht,
  sagt das Gesetz nicht (`offen`).
* **Gleichartiger Ersatz ist keine wesentliche Änderung,** solange keine nachteiligen Auswirkungen möglich sind, keine anderen
  Veranstaltungsarten hinzukommen und die Ausnahme nicht wegfällt
  (`ktn_ersatz_wesentlich_ausgaenge`); trifft zugleich ein Grund für ‚wesentlich‘ zu, ist offen.
* **Tod und Untergang beenden die Veranstalterberechtigung,** nicht aber die Stättengenehmigung: diese endet nur
  durch Frist, Verzicht oder Entziehung (`staette_erlischt_nicht_mit_tod`, ausgewiesen).
* **Der Versuch ist strafbar** (§ 30 Abs 3, `ktn_strafe_beispiele`), anders als in Niederösterreich und in der Steiermark, deren
  Gesetze das nicht anordnen.

## Annahmen und Lesarten

1. **§ 10 Abs 2 und 3** nennen Beispiele (‚insbesondere‘): Trifft weder ein Fall für noch gegen ‚wesentlich‘ zu oder treffen
   beide zu, ist das Ergebnis `offen`.
2. **§ 17 Abs 2 lit b:** ‚vorgesehen und beantragt‘ ist eine Tatsache (`fristVorgesehen`); der Fristablauf erfasst nur
   wiederkehrende Veranstaltungen.
3. **§ 30:** Ist die Subsidiarität erfüllt (gerichtlich strafbar oder strengere andere Verwaltungsstrafe), ist es keine
   Übertretung nach diesem Gesetz (`subsidiaer`); ob eine Ersatzfreiheitsstrafe bis zwei Wochen verhängt wird, folgt aus
   § 16 Abs 2 VStG (keine Freiheitsstrafe angedroht), nicht aus diesem Gesetz.
4. **§ 33 Abs 9:** Das Fristende verschiebt sich nach § 33 Abs 2 AVG (Antrag an die Behörde).

## Nicht modelliert

* § 5 Abs 3 und 4, § 11 (Prüfstellen), § 12 Abs 1, 1c, 5 und 6 (Prüfinhalte, Bescheinigung, befugte Prüfer).
* § 14, § 19, § 21, § 23 Abs 1, 2 und 4 und § 24 bis § 29 (Parteien, Zuständigkeiten, Anordnungen bei der Überwachung,
  Organbefugnisse, Register).
* § 30 Abs 1 lit a bis n im Einzelnen (der Tatbestand ist eine Eingabe); § 21 Abs 3a (weniger Sicherheitsorgane als bewilligt sind
  kein Verstoß nach lit a oder h) und § 33 Abs 9 Satz 2 (Weiterführen während des Verfahrens).
* § 20 Abs 5 (freie Veranstaltungen) und § 33 Abs 7 letzter Satz.
* § 33 Abs 2 bis 5, 8 und 10 (Außerkrafttreten, Spielapparate im Einzelnen, Verfahren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10, 12, 13, 17, 20, 22, 23, 30, 33 Kärntner Veranstaltungsgesetz 2010 | `genehmigungNoetig`, `staetteErloschen`, `strafbar30`

namespace AustrianLawLean.KtnVAG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

def inKraft2014 : Datum := ⟨2014, 1, 1⟩
def inKraft2017 : Datum := ⟨2017, 11, 1⟩
def inKraft2018 : Datum := ⟨2018, 12, 1⟩
def inKraft2022 : Datum := ⟨2022, 1, 1⟩
def inKraft2026 : Datum := ⟨2026, 3, 11⟩

/-! ## § 9 Abs 1 und 3: Stättengenehmigung -/

/-- Die Stätte und die Veranstaltung. -/
structure Staette9 where
  /-- Stätte ausschließlich oder überwiegend für Veranstaltungszwecke bestimmt. -/
  veranstaltungszweck : Bool
  /-- eine Veranstaltungseinrichtung (keine Stätte): lit b, c und d nennen nur Stätten. -/
  einrichtung : Bool
  /-- lit a: baubehördlich bewilligt und der bewilligte Verwendungszweck umfasst die Veranstaltungen. -/
  baubewilligtFuerZweck : Bool
  /-- lit b: Räumlichkeit eines gewerberechtlich bewilligten Gastgewerbebetriebs oder sonstige nach Bauweise und Ausstattung
  geeignete Stätte. -/
  gastgewerbeOderGeeignet : Bool
  /-- lit b: keine über den regelmäßigen Betrieb hinausgehenden Vorkehrungen nötig. -/
  imRahmen : Bool
  /-- lit c: von der Behörde für gleichartige Veranstaltungen schon bewilligt und die Voraussetzungen unverändert. -/
  frueherBewilligtUnveraendert : Bool
  /-- lit d: nach dem Tanzunterrichtsgesetz genehmigt, noch so verwendet, Veranstaltung im Rahmen des Tanzschulbetriebs. -/
  tanzschulstaette : Bool

/-- § 9 Abs 3 lit a bis d: ist die Stätte ausgenommen? -/
def ausgenommen (s : Staette9) : Bool :=
  s.baubewilligtFuerZweck
    || (!s.einrichtung && (s.frueherBewilligtUnveraendert || (s.gastgewerbeOderGeeignet && s.imRahmen) || s.tanzschulstaette))

/-- § 9 Abs 1 und 3: braucht der Betrieb eine Veranstaltungsstättengenehmigung? `nein` bei einer Ausnahme, `ja` bei einer
überwiegend Veranstaltungen dienenden Stätte oder Einrichtung, sonst `offen` (Abs 1 Satz 2 sagt nur ‚jedenfalls‘);
`none` vor dem 1. Dezember 2018. -/
def genehmigungNoetig (s : Staette9) (tag : Datum) : Option Wertung :=
  if gilt inKraft2018 tag then
    some (if ausgenommen s then .nein else if s.veranstaltungszweck || s.einrichtung then .ja else .offen)
  else none

/-- § 9 Abs 3: Gastgewerberaum im Rahmen, Baubewilligung oder frühere Bewilligung nehmen aus; eine Einrichtung im Gasthaus nicht;
eine überwiegend Veranstaltungen dienende Stätte ohne Ausnahme braucht eine Genehmigung. -/
theorem ktn_genehmigung_beispiele :
    genehmigungNoetig ⟨true, false, false, true, true, false, false⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      genehmigungNoetig ⟨true, false, false, true, false, false, false⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      genehmigungNoetig ⟨false, true, false, true, true, false, false⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      genehmigungNoetig ⟨true, false, true, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      genehmigungNoetig ⟨true, false, false, false, false, true, false⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      genehmigungNoetig ⟨false, false, false, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some .offen ∧
      genehmigungNoetig ⟨true, false, false, false, false, false, false⟩ ⟨2018, 11, 30⟩ = none := by
  decide

/-! ## § 10: Wesentliche Änderung -/

/-- Die Änderung nach § 10 Abs 2 und 3. -/
structure Aenderung where
  /-- Abs 2: nachteilige Auswirkungen auf Leben, Gesundheit, Sicherheit, Eigentum oder durch Immissionen möglich. -/
  nachteiligMoeglich : Bool
  /-- Abs 2: andere als die genehmigten Veranstaltungsarten. -/
  andereVeranstaltungsarten : Bool
  /-- Abs 3: Ersatz durch gleichartige oder verbesserte Anlagen oder Ausstattungen. -/
  gleichartigerErsatz : Bool
  /-- Abs 2 Satz 2, nur bei ausgenommenen Stätten: die Voraussetzungen des § 9 Abs 3 treffen nicht mehr zu. -/
  ausnahmeEntfaellt : Bool

/-- § 10 Abs 2 und 3: wesentlich? -/
def wesentlich (a : Aenderung) : Wertung :=
  if a.ausnahmeEntfaellt then .ja else
  let dafuer := a.nachteiligMoeglich || a.andereVeranstaltungsarten
  if a.gleichartigerErsatz then (if dafuer then .offen else .nein)
  else (if dafuer then .ja else .offen)

/-- § 10 Abs 3: Ein gleichartiger Ersatz ohne nachteilige Auswirkungen ist nicht wesentlich. -/
theorem ktn_ersatz_wesentlich_ausgaenge :
    wesentlich ⟨false, false, true, false⟩ = .nein ∧ wesentlich ⟨true, false, false, false⟩ = .ja ∧
      wesentlich ⟨false, true, false, false⟩ = .ja ∧ wesentlich ⟨true, false, true, false⟩ = .offen ∧
      wesentlich ⟨false, false, false, false⟩ = .offen ∧ wesentlich ⟨false, false, true, true⟩ = .ja := by
  decide

/-- Die Stätte, an der geändert wird. -/
inductive StaettenArt where
  /-- § 10 Abs 1: eine genehmigte Stätte oder Einrichtung. -/
  | genehmigt
  /-- § 10 Abs 1a: nach § 9 Abs 3 lit a, c oder d ausgenommen, oder als Stätte genutzte Betriebsanlage im Sinne der lit b. -/
  | ausgenommenAbs1a
  /-- jede andere Stätte: § 10 Abs 1 und 1a nennen sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 1a: braucht die wesentliche Änderung eine (neue) Genehmigung? Bei einer Stätte nach Abs 1a entfällt sie,
wenn die Änderung nach GewO 1994 oder Bauordnung bewilligungspflichtig war und bewilligt wurde; für sonstige Stätten `offen`;
`none` vor dem 1. November 2017. -/
def neueGenehmigungNoetig (art : StaettenArt) (aenderungWesentlich : Wertung) (andersBewilligt : Bool) (tag : Datum) :
    Option Wertung :=
  if gilt inKraft2017 tag then
    some (match art with
      | .genehmigt => aenderungWesentlich
      | .ausgenommenAbs1a => if andersBewilligt then .nein else aenderungWesentlich
      | .sonstige => .offen)
  else none

/-- § 10 Abs 1a: Die gewerbe- oder baurechtliche Bewilligung ersetzt nur bei den dort genannten Stätten die Genehmigung. -/
theorem ausgenommene_mit_baubewilligung :
    neueGenehmigungNoetig .ausgenommenAbs1a .ja true ⟨2026, 6, 1⟩ = some .nein ∧
      neueGenehmigungNoetig .genehmigt .ja true ⟨2026, 6, 1⟩ = some .ja ∧
      neueGenehmigungNoetig .ausgenommenAbs1a .ja false ⟨2026, 6, 1⟩ = some .ja ∧
      neueGenehmigungNoetig .sonstige .ja false ⟨2026, 6, 1⟩ = some .offen := by
  decide

/-! ## § 12 Abs 1a und 1b: Prüfpflichten -/

/-- § 12 Abs 1a: Während der angezeigten und tatsächlichen Nichtausübung besteht keine wiederkehrende Prüfpflicht;
`none` vor dem 1. Jänner 2022. -/
def pruefpflichtRuht (angezeigt tatsaechlichNichtAusgeuebt : Bool) (tag : Datum) : Option Bool :=
  if gilt inKraft2022 tag then some (angezeigt && tatsaechlichNichtAusgeuebt) else none

/-- § 12 Abs 1b: Die nach § 9 Abs 3 lit a, c oder d ausgenommene Stätte und die als Stätte genutzte Betriebsanlage (lit b) sind
regelmäßig zu prüfen, wenn nicht schon eine gleichartige Prüfung nach GewO oder Bauordnung erfolgt. Eine sonstige Stätte nach
lit b nennt Abs 1b nicht (`offen`). `none` vor dem 1. Jänner 2022. -/
def ausgenommeneZuPruefen (litAOderCOderDOderBetriebsanlage vergleichbarePruefungErfolgt : Bool) (tag : Datum) : Option Wertung :=
  if gilt inKraft2022 tag then
    some (if litAOderCOderDOderBetriebsanlage then .ofBool (!vergleichbarePruefungErfolgt) else .offen)
  else none

theorem ktn_pruefpflicht_beispiele :
    pruefpflichtRuht true true ⟨2026, 6, 1⟩ = some true ∧ pruefpflichtRuht true false ⟨2026, 6, 1⟩ = some false ∧
      pruefpflichtRuht false true ⟨2026, 6, 1⟩ = some false ∧ ausgenommeneZuPruefen true true ⟨2026, 6, 1⟩ = some .nein ∧
      ausgenommeneZuPruefen true false ⟨2026, 6, 1⟩ = some .ja ∧ ausgenommeneZuPruefen false false ⟨2026, 6, 1⟩ = some .offen ∧
      ausgenommeneZuPruefen true false ⟨2021, 12, 31⟩ = none := by
  decide

/-! ## § 13 Abs 2: Zulassen durch den Verfügungsberechtigten -/

/-- § 13 Abs 2: Wer nicht selbst veranstaltet, darf eine bewilligungspflichtige Veranstaltung nur zulassen, wenn eine
aufrechte Bewilligung vorgewiesen wird; die Bewilligung ist nur eine notwendige Bedingung (etwa nicht die Stättengenehmigung),
also `nein` ohne sie und sonst `offen`. `none` vor dem 1. November 2017. -/
def zulassenErlaubt (selbstVeranstalter bewilligungspflichtig bewilligungVorgewiesen : Bool) (tag : Datum) : Option Wertung :=
  if gilt inKraft2017 tag then
    some (if !selbstVeranstalter && bewilligungspflichtig && !bewilligungVorgewiesen then .nein else .offen)
  else none

theorem zulassen_beispiele :
    zulassenErlaubt false true false ⟨2026, 6, 1⟩ = some .nein ∧ zulassenErlaubt false true true ⟨2026, 6, 1⟩ = some .offen ∧
      zulassenErlaubt true true false ⟨2026, 6, 1⟩ = some .offen ∧ zulassenErlaubt false false false ⟨2026, 6, 1⟩ = some .offen := by
  decide

/-! ## § 17: Berechtigungsdauer, Erlöschen, Verzicht -/

/-- Ereignisse rund um die Veranstaltungsberechtigung (§ 17 Abs 2). -/
structure Ereignisse where
  einzelveranstaltung : Bool
  veranstaltungBeendet : Bool
  /-- wiederkehrende Veranstaltung: vorgesehene und beantragte Frist. -/
  fristVorgesehen : Bool
  fristAbgelaufen : Bool
  /-- Tod, Untergang bzw. Auflösung oder Liquidation (lit c bis e, je nach Rechtsform). -/
  traegerEndet : Bool
  verzichtWirksam : Bool
  entzogen : Bool

/-- § 17 Abs 2: Ist die Berechtigung zur Durchführung erloschen? -/
def veranstaltungErloschen (e : Ereignisse) (tag : Datum) : Option Bool :=
  if gilt inKraft2017 tag then
    some ((e.einzelveranstaltung && e.veranstaltungBeendet) || (!e.einzelveranstaltung && e.fristVorgesehen && e.fristAbgelaufen)
      || e.traegerEndet || e.verzichtWirksam || e.entzogen)
  else none

/-- Ereignisse rund um die Stättengenehmigung (§ 17 Abs 3). -/
structure StaettenEreignisse where
  fristVorgesehen : Bool
  fristAbgelaufen : Bool
  verzichtWirksam : Bool
  entzogen : Bool
  /-- Tod, Untergang oder Auflösung des Verfügungsberechtigten: kein Erlöschensgrund (§ 9 Abs 10, dingliche Wirkung). -/
  verfuegungsberechtigterEndet : Bool

/-- § 17 Abs 3: Ist die Stättengenehmigung erloschen? -/
def staetteErloschen (e : StaettenEreignisse) (tag : Datum) : Option Bool :=
  if gilt inKraft2017 tag then
    some ((e.fristVorgesehen && e.fristAbgelaufen) || e.verzichtWirksam || e.entzogen)
  else none

/-- § 17 Abs 3 und § 9 Abs 10: Das Ende des Verfügungsberechtigten beendet die Genehmigung nicht (ausgewiesen: die Funktion liest
das Feld nicht). -/
theorem staette_erlischt_nicht_mit_tod (e : StaettenEreignisse) (tag : Datum) (b : Bool) :
    staetteErloschen { e with verfuegungsberechtigterEndet := b } tag = staetteErloschen e tag := by
  rfl

/-- § 17 Abs 2 und 3: Der Tod der natürlichen Person beendet die Veranstaltungsberechtigung; eine nicht beantragte Frist
beendet nichts. -/
theorem ktn_erloeschen_beispiele :
    veranstaltungErloschen ⟨true, true, false, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      veranstaltungErloschen ⟨false, true, false, true, false, false, false⟩ ⟨2026, 6, 1⟩ = some false ∧
      veranstaltungErloschen ⟨false, false, false, false, true, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      veranstaltungErloschen ⟨false, false, true, true, false, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      staetteErloschen ⟨false, true, false, false, true⟩ ⟨2026, 6, 1⟩ = some false ∧
      staetteErloschen ⟨false, false, true, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      staetteErloschen ⟨true, true, false, false, false⟩ ⟨2017, 10, 31⟩ = none := by
  decide

/-- § 17 Abs 4: Ab wann wirkt der Verzicht? Mit dem Einlangen, oder mit einem in der Erklärung angegebenen späteren Tag;
ein früherer Tag kann nicht wirken. `none` vor dem 1. November 2017. -/
def verzichtWirksamAb (eingelangt : Datum) (angegeben : Option Datum) : Option Datum :=
  if gilt inKraft2017 eingelangt then
    some (match angegeben with
      | some s => if Datum.lt eingelangt s then s else eingelangt
      | none => eingelangt)
  else none

theorem ktn_vag_verzicht_beispiele :
    verzichtWirksamAb ⟨2027, 3, 1⟩ none = some ⟨2027, 3, 1⟩ ∧
      verzichtWirksamAb ⟨2027, 3, 1⟩ (some ⟨2027, 6, 30⟩) = some ⟨2027, 6, 30⟩ ∧
      verzichtWirksamAb ⟨2027, 3, 1⟩ (some ⟨2027, 2, 1⟩) = some ⟨2027, 3, 1⟩ := by
  decide

/-! ## § 20 Abs 4, § 22 Abs 2 und § 23 Abs 3 und 5: Untersagung, Mängel -/

/-- § 20 Abs 4 und § 23 Abs 3 und 5: Darf die Veranstaltung untersagt werden (nach Abs 5: verhindert oder beendet)?
Abs 4 erfasst bewilligungspflichtige Veranstaltungen; § 23 Abs 3 und 5 gelten für jede Veranstaltung und die Organe der
Behörde auch ohne Bescheid. `ja`, wenn einer der Gründe vorliegt. Sonst `offen`, nie `nein`: Abs 5 des § 20
(Missstände bei freien Veranstaltungen) und § 21 sind nicht modelliert. `none` vor dem 1. Jänner 2014. -/
def untersagungErlaubt (bewilligungspflichtig trotzVersagung ohneBewilligung entgegenVerbot ohneStaettengenehmigung
    maengelNichtFristgerechtBehoben : Bool) (unmittelbareGefahr : Wertung) (trotzUntersagungsgrund : Bool)
    (tag : Datum) : Option Wertung :=
  if gilt inKraft2014 tag then
    some (Wertung.oder
      (.ofBool ((bewilligungspflichtig && (trotzVersagung || ohneBewilligung || entgegenVerbot || ohneStaettengenehmigung))
        || maengelNichtFristgerechtBehoben || trotzUntersagungsgrund))
      (Wertung.oder unmittelbareGefahr .offen))
  else none

/-- Was die Behörde bei festgestellten Mängeln anordnen muss (§ 22 Abs 2). -/
inductive Folge where
  | nichts
  | behebungsauftrag
  | behebungsauftragUndSperre
  deriving DecidableEq, Repr

/-- § 22 Abs 2: Mängel sind binnen angemessener Frist aufzutragen; bei Gefährdung von Sicherheit oder Gesundheit ist zudem die
Verwendung bis zur Beseitigung zu sperren; `none` vor dem 1. November 2017. -/
def maengelFolge (maengel gefaehrdet : Bool) (tag : Datum) : Option Folge :=
  if gilt inKraft2017 tag then
    some (if !maengel then .nichts else if gefaehrdet then .behebungsauftragUndSperre else .behebungsauftrag)
  else none

theorem ktn_maengel_beispiele :
    maengelFolge false true ⟨2026, 6, 1⟩ = some .nichts ∧ maengelFolge true false ⟨2026, 6, 1⟩ = some .behebungsauftrag ∧
      maengelFolge true true ⟨2026, 6, 1⟩ = some .behebungsauftragUndSperre ∧
      untersagungErlaubt true false false false false false .nein false ⟨2026, 6, 1⟩ = some .offen ∧
      untersagungErlaubt true false false false true false .nein false ⟨2026, 6, 1⟩ = some .ja ∧
      untersagungErlaubt false false false false true false .nein false ⟨2026, 6, 1⟩ = some .offen ∧
      untersagungErlaubt false false false false false true .nein false ⟨2026, 6, 1⟩ = some .ja ∧
      untersagungErlaubt false false false false false false .ja false ⟨2026, 6, 1⟩ = some .ja ∧
      untersagungErlaubt false false false false false false .nein true ⟨2026, 6, 1⟩ = some .ja ∧
      untersagungErlaubt true false false false true false .nein false ⟨2013, 12, 31⟩ = none := by
  decide

/-! ## § 30: Strafen -/

/-- Die strafrechtliche Einordnung. -/
inductive Ergebnis where
  /-- Gerichtlich strafbar oder strengere andere Verwaltungsstrafe: nicht nach diesem Gesetz. -/
  | subsidiaer
  /-- Weder vollendet noch als Versuch zu ahnden. -/
  | keineUebertretung
  /-- Verwaltungsübertretung, Geldstrafe bis zu dem Höchstbetrag in Cent. -/
  | uebertretung (hoechstCent : Nat)
  deriving DecidableEq, Repr

/-- Die Tat: Einer der Tatbestände der lit a bis n ist vollendet, oder nur versucht. -/
structure Tat where
  vollendet : Bool
  /-- vorsätzlich eine zur Ausführung führende Handlung unternommen (§ 8 Abs 1 VStG); fahrlässiges Beginnen ist kein Versuch. -/
  versucht : Bool
  /-- § 8 Abs 2 VStG: die Ausführung aus freien Stücken aufgegeben oder verhindert. -/
  freiwilligAufgegeben : Bool
  /-- § 30 Abs 1 Einleitung: gerichtlich strafbar oder nach anderen Vorschriften strenger bedroht. -/
  gerichtlichOderStrenger : Bool

/-- § 30 Abs 1 bis 3 (mit § 8 Abs 2 VStG): auch der Versuch ist strafbar; `none` vor dem 11. März 2026 (ältere Fassung siehe
Kopf). -/
def strafbar30 (t : Tat) (tag : Datum) : Option Ergebnis :=
  if gilt inKraft2026 tag then
    some (if t.gerichtlichOderStrenger then .subsidiaer
      else if t.vollendet || (t.versucht && !t.freiwilligAufgegeben) then .uebertretung 726000
      else .keineUebertretung)
  else none

/-- § 30 Abs 3: Der Versuch ist strafbar, außer bei freiwilliger Aufgabe; subsidiär hinter Gericht und strengeren Vorschriften. -/
theorem ktn_strafe_beispiele :
    strafbar30 ⟨true, false, false, false⟩ ⟨2026, 6, 1⟩ = some (.uebertretung 726000) ∧
      strafbar30 ⟨false, true, false, false⟩ ⟨2026, 6, 1⟩ = some (.uebertretung 726000) ∧
      strafbar30 ⟨false, true, true, false⟩ ⟨2026, 6, 1⟩ = some .keineUebertretung ∧
      strafbar30 ⟨false, false, false, false⟩ ⟨2026, 6, 1⟩ = some .keineUebertretung ∧
      strafbar30 ⟨true, false, false, true⟩ ⟨2026, 6, 1⟩ = some .subsidiaer ∧
      strafbar30 ⟨true, false, false, false⟩ ⟨2026, 3, 10⟩ = none := by
  decide

/-! ## § 33: Übergang vom Gesetz 1997 -/

/-- § 33 Abs 7 Satz 2: Eine Auflage aus einer alten Bewilligung bleibt nur, wenn sie auch nach dem Gesetz 2010
vorgeschrieben werden darf (so auch VwGH Ra 2024/02/0025); für Spielapparate und Geldspielapparate gilt diese Einschränkung
nicht (Abs 3). -/
def auflageAufrecht (spielapparat : Bool) (auchNach2010Zulaessig : Wertung) : Wertung :=
  Wertung.oder (.ofBool spielapparat) auchNach2010Zulaessig

/-- § 33 Abs 9: Wer 2011 eine Veranstaltung führte, die nach dem Gesetz 1997 keiner Bewilligung bedurfte und nun eine braucht,
hatte sechs Monate (bis 1. Oktober 2011, einem
Samstag, daher verschoben auf den 3. Oktober) Zeit, um Bewilligung anzusuchen. -/
def uebergangsAntragEnde : Datum := AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 ⟨2011, 10, 1⟩

theorem ktn_uebergang_beispiele :
    uebergangsAntragEnde = ⟨2011, 10, 3⟩ ∧ auflageAufrecht false .nein = .nein ∧ auflageAufrecht false .offen = .offen ∧
      auflageAufrecht true .nein = .ja := by
  decide +kernel

/-- § 20 Abs 4: Jeder Grund genügt allein; die Grenze liegt am 1. Jänner 2014. -/
theorem ktn_untersagung_grenzen :
    untersagungErlaubt true true false false false false .nein false ⟨2014, 1, 1⟩ = some .ja ∧
    untersagungErlaubt true false true false false false .nein false ⟨2014, 1, 1⟩ = some .ja ∧
    untersagungErlaubt true false false true false false .nein false ⟨2014, 1, 1⟩ = some .ja := by
  decide

end AustrianLawLean.KtnVAG.Betrieb
