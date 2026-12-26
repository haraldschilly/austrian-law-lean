import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Kärntner Veranstaltungsgesetz 2010: Verlässlichkeit, Bewilligung, Genehmigungsfiktion, Überprüfung (§§ 4, 6, 12, 15, 16)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 25. Dezember 2026, Gesetzesnummer 20000230. Dokumentnummern:
§ 4 `LKT40011781`, § 6 `LKT40011783`, § 15 `LKT40011790` (je ab 1. November 2017), § 12 `LKT40017828` (ab 1. Jänner 2022),
§ 16 `LKT40012733` (ab 1. Dezember 2018). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 4 Abs 3: Nicht verlässlich ist, wer lit b „bereits dreimal wegen Übertretungen dieses Gesetzes oder des Kärntner
Jugendschutzgesetzes oder vergleichbarer Gesetze anderer Bundesländer oder im Falle einer Gleichstellung nach Abs. 5 anderer
Staaten rechtskräftig verwaltungsstrafrechtlich belangt wurde, die Strafe nicht als getilgt gilt und die Begehung weiterer
Übertretungen zu befürchten ist“.

§ 15 Abs 2: Der Antrag auf Veranstaltungsstättengenehmigung muss für Stätten „die nur der Durchführung von Veranstaltungen
gemäß § 6 Abs. 1 lit. i und j sowie der Durchführung freier Veranstaltungen im Sinne des § 7 regelmäßig zu dienen bestimmt
sind, spätestens sechs Wochen“ und „für alle anderen Veranstaltungseinrichtungen oder Veranstaltungsstätten spätestens vier
Monate vor der geplanten Inbetriebnahme“ einlangen.

§ 15 Abs 5: Versagung „innerhalb von vier Wochen“ (Stätten nach Abs 2 lit a) bzw. „innerhalb von drei Monaten ab
Einlangen des Antrages“. § 15 Abs 7: „Erfolgt innerhalb der in Abs. 4 und 5 genannten Zeiträume keine Versagung der
Bewilligung oder der Genehmigung oder eine Mitteilung der Behörde, dass die Entscheidungsfrist verlängert wird, gilt die
Bewilligung oder die Genehmigung von Gesetzes wegen als erteilt (Genehmigungsfiktion). Die Genehmigungsfiktion tritt nicht
ein, wenn eine fristgerechte rechtswirksame Zustellung der Versagung der Bewilligung oder der Genehmigung auf Grund von
Umständen, die der Bewilligungs- oder Genehmigungswerber zu vertreten hat, nicht bewirkt werden kann.“ § 15 Abs 8: „Jede
Partei des Verfahrens hat das Recht, binnen vier Wochen ab Zustellung dieser Mitteilung einen Bescheid über den Eintritt der
Berechtigung zu verlangen.“

§ 16 Abs 4: „Die Fristen nach § 15 beginnen jeweils erst mit dem rechtzeitigen Einlangen eines mängelfreien und
vollständigen Antrages und im Falle der Anordnung weiterer Unterlagen nach Abs. 3 nach Vorlage dieser zu laufen.“

§ 12 Abs 2 Satz 1: „betragen die Fristen für die wiederkehrende Überprüfung 10 Jahre“; Abs 3: Veranstaltungseinrichtungen,
die geeignet sind, Gefahren für Leben und Gesundheit zu verursachen, „alle fünf Jahre“. Abs 1a: nach Ende der Nichtausübung
„binnen eines Jahres eine wiederkehrende Überprüfung“.

## Geltungsbeginn

Die modellierten Regeln stehen in der geltenden Fassung seit den oben genannten Tagen; jede Funktion mit `tag` sagt für
frühere Tage `none`. § 15 Abs 1 lautete vor dem 1. November 2017 (`LKT40009594`) anders (ohne die Möglichkeit, einen
verspäteten Antrag doch zu behandeln); Abs 2 bis 7 sind darin gleichlautend, Abs 8 nennt die Bestätigung der
Genehmigungsfiktion weniger genau. § 33 (Übergang vom Gesetz 1997) ist gelesen: Rechtskräftige alte Bewilligungen bleiben
aufrecht (Abs 7); das Modell prüft nur neue Anträge.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (`ris.py judikatur "VeranstaltungsG Krnt 2010"`, Vwgh und Lvwg): nur Ra 2024/02/0025 zu § 8
und § 33. Zu §§ 4, 6, 12, 15, 16 wurde keine Entscheidung gefunden.

## Befunde

* **Nach dem Ende der Entscheidungsfrist gilt die Genehmigung als erteilt**, es sei denn, die Versagung oder eine
  Verlängerung ging rechtzeitig zu oder der Werber hat die Zustellung vereitelt (`fiktion_nach_frist`,
  `fiktion_nicht_bei_zustellung`).
* **Ist der letzte Tag frei, ist der erste Tag danach offen:** Ob sich die Entscheidungsfrist der Behörde nach § 33 Abs 2 AVG
  verschiebt, sagt das Gesetz nicht; das Modell rechnet beide Enden (`ktn_fiktion_freier_tag`).
* **Gefährliche Einrichtungen werden doppelt so oft geprüft** (5 statt 10 Jahre), wenn die Genehmigung nichts anderes festlegt
  (`pruefintervall_gefaehrlich`).

## Annahmen und Lesarten

1. **Fristende:** Die Behördenfristen der §§ 12, 15 und 16 rechnet das Modell mit § 32 AVG (Wochen und Monate enden am
   gleich benannten bzw. gleich bezifferten Tag; fehlt er, am letzten Tag des Monats). Ob § 33 Abs 2 AVG das Ende an Samstag,
   Sonntag, Feiertag, Karfreitag oder 24. Dezember verschiebt, ist **offen gelassen** (Lesart): Zwischen dem rechnerischen und
   dem verschobenen Ende antwortet das Modell `offen`.
2. **Anträge vor der Inbetriebnahme** werden zurückgerechnet (sechs Wochen sind 42 Tage, vier Monate nach dem Monatstag);
   der freie Tag davor ist wie in Annahme 1 offen. Gelangt ein Antrag verspätet ein, darf die Behörde ihn zurückweisen oder
   behandeln (§ 15 Abs 2 letzter Satz, nicht modelliert).
3. **Verlängerung der Entscheidungsfrist** (§ 16 Abs 4 letzter Satz): Eine rechtzeitig mitgeteilte Verlängerung schließt
   die Fiktion für die ursprüngliche Frist aus. Ob und wann sie nach Ablauf der verlängerten Frist eintritt, beantwortet das
   Modell nicht (`offen`).

## Nicht modelliert

* § 5 (Pflichten des Veranstalters) und die Ruhensanzeige nach § 17 Abs 6; § 17 Abs 1 bis 4 steht in `KtnVAG.Betrieb`.
* Die Unterbrechung der Fristen vom 22. März bis 30. April 2020 (COVID-19): Fristfunktionen mit Anknüpfungstag vor dem
  1. Mai 2020 geben `none`.
* § 4 Abs 1, Abs 2, Abs 4 bis 6 (Eigenberechtigung, Nachweise, Unionsbürger, Sitz); § 6 Abs 2, Abs 5 bis 7, Abs 9;
  § 12 Abs 1, 1c und 4 bis 6 (Abs 1a und 1b teils in `KtnVAG.Betrieb`); § 15 Abs 3, Abs 6; § 16 Abs 1 bis 3 (Antragsinhalt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6, 12, 15, 16 Kärntner Veranstaltungsgesetz 2010 | `verlaesslich`, `genehmigungsfiktion`, `fiktion_nach_frist`, `naechste_pruefung`

namespace AustrianLawLean.KtnVAG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender Fristfunktion)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

/-- §§ 4, 6 und 15 in der geltenden Fassung. -/
def inKraft2017 : Datum := ⟨2017, 11, 1⟩
/-- § 12 in der geltenden Fassung. -/
def inKraft12 : Datum := ⟨2022, 1, 1⟩
/-- § 16 in der geltenden Fassung. -/
def inKraft16 : Datum := ⟨2018, 12, 1⟩

/-- Fristen mit Anknüpfungstag vor dem 1. Mai 2020 beantwortet das Modell nicht: Die Unterbrechung der Fristen in
Verwaltungsverfahren vom 22. März bis 30. April 2020 (COVID-19-Gesetzgebung) ist nicht modelliert. -/
def nachUnterbrechung : Datum := ⟨2020, 5, 1⟩

/-! ## § 4 Abs 3: Verlässlichkeit -/

/-- Tatsachen zur Verlässlichkeit einer natürlichen Person. -/
structure Verlaesslichkeit where
  /-- lit a: das bisherige Verhalten rechtfertigt die Annahme gesetzwidrigen Gebrauchs. -/
  prognoseMissbrauch : Wertung
  /-- lit b: Zahl der rechtskräftigen, nicht getilgten Verwaltungsstrafen nach diesem Gesetz, dem Jugendschutzgesetz oder
  vergleichbaren Gesetzen. -/
  nichtGetilgteStrafen : Nat
  /-- lit b: weitere Übertretungen zu befürchten. -/
  weitereZuBefuerchten : Wertung
  /-- lit c: nicht getilgte gerichtliche Verurteilung. -/
  nichtGetilgteVerurteilung : Bool
  /-- lit c: Missbrauch nach der Straftat und der Persönlichkeit zu befürchten. -/
  missbrauchNachTat : Wertung

/-- § 4 Abs 3: verlässlich (`ja`), nicht verlässlich (`nein`) oder offen; `none` vor dem 1. November 2017. -/
def verlaesslich (v : Verlaesslichkeit) (tag : Datum) : Option Wertung :=
  if gilt inKraft2017 tag then
    let litB : Wertung := Wertung.und (Wertung.ofBool (decide (3 ≤ v.nichtGetilgteStrafen))) v.weitereZuBefuerchten
    let litC : Wertung := Wertung.und (Wertung.ofBool v.nichtGetilgteVerurteilung) v.missbrauchNachTat
    some (Wertung.nicht (Wertung.oder v.prognoseMissbrauch (Wertung.oder litB litC)))
  else none

/-- § 4 Abs 3 lit b: Zwei nicht getilgte Strafen genügen nie, drei nur, wenn weitere Übertretungen zu befürchten sind. -/
theorem strafen_grenze :
    verlaesslich ⟨.nein, 2, .ja, false, .nein⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      verlaesslich ⟨.nein, 3, .ja, false, .nein⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      verlaesslich ⟨.nein, 3, .nein, false, .nein⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      verlaesslich ⟨.nein, 3, .offen, false, .nein⟩ ⟨2026, 6, 1⟩ = some .offen := by
  decide

/-- § 4 Abs 3 lit c: Eine Verurteilung allein macht nicht unzuverlässig; getilgt schadet sie nicht. -/
theorem verurteilung_braucht_missbrauch :
    verlaesslich ⟨.nein, 0, .nein, true, .nein⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      verlaesslich ⟨.nein, 0, .nein, true, .ja⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      verlaesslich ⟨.nein, 0, .nein, false, .ja⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      verlaesslich ⟨.ja, 0, .nein, false, .nein⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      verlaesslich ⟨.nein, 0, .nein, false, .nein⟩ ⟨2017, 10, 31⟩ = none := by
  decide

/-! ## § 6 Abs 4 und 8: Bewilligung der Veranstaltung -/

/-- Voraussetzungen des § 6 Abs 4. -/
structure Voraussetzungen where
  /-- lit a: persönliche Voraussetzungen nach § 4. -/
  persoenlich : Wertung
  /-- lit b: genehmigte Stätte und Einrichtungen (oder Ausnahme nach § 9 Abs 3). -/
  staette : Wertung
  /-- lit c: keine unzumutbare Beeinträchtigung nach § 3 Abs 1 erfahrungsgemäß zu erwarten (auch durch Auflagen herstellbar,
  Abs 8 Satz 2). -/
  keineBeeintraechtigung : Wertung
  /-- lit d: Antrag entspricht § 15 Abs 1 und 2 und § 16. -/
  antragInOrdnung : Wertung

/-- § 6 Abs 4 und Abs 8 Satz 1: die Bewilligung ist zu erteilen (`ja`), sonst zu versagen; `none` vor dem 1. November 2017. -/
def bewilligungZuErteilen (v : Voraussetzungen) (tag : Datum) : Option Wertung :=
  if gilt inKraft2017 tag then
    some (Wertung.und v.persoenlich (Wertung.und v.staette (Wertung.und v.keineBeeintraechtigung v.antragInOrdnung)))
  else none

/-- § 6 Abs 4: Fehlt eine Voraussetzung mit `nein`, ist zu versagen, gleich was die anderen sind; alle vier mit `ja` geben ein
Ja. -/
theorem ktn_bewilligung_beispiele :
    bewilligungZuErteilen ⟨.ja, .ja, .ja, .ja⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      bewilligungZuErteilen ⟨.ja, .nein, .offen, .ja⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      bewilligungZuErteilen ⟨.ja, .ja, .offen, .ja⟩ ⟨2026, 6, 1⟩ = some .offen ∧
      bewilligungZuErteilen ⟨.ja, .ja, .ja, .ja⟩ ⟨2017, 10, 31⟩ = none := by
  decide

/-! ## § 15 Abs 2: Antrag auf Genehmigung der Veranstaltungsstätte -/

/-- Art der Stätte nach § 15 Abs 2. -/
inductive Staettenart where
  /-- lit a: dient regelmäßig nur Veranstaltungen nach § 6 Abs 1 lit i und j sowie freien Veranstaltungen. -/
  | einfach
  /-- lit b: alle anderen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 15 Abs 2: der rechnerisch letzte Tag des Antrags vor der Inbetriebnahme: sechs Wochen bzw. vier Monate. -/
def antragsTag : Staettenart → Datum → Nat
  | .einfach, inbetrieb => inbetrieb.toTag - 42
  | .sonstige, inbetrieb => (monateZurueck inbetrieb 4).toTag

/-- § 15 Abs 2: rechtzeitig eingelangt? Die Rückrechnung an einem freien Tag ist `offen` (Annahme 2); `none` vor dem
1. November 2017. -/
def staettenantragRechtzeitig (art : Staettenart) (inbetrieb eingelangt : Datum) : Option Wertung :=
  if gilt inKraft2017 eingelangt && gilt nachUnterbrechung eingelangt then
    some ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (antragsTag art inbetrieb)).rechtzeitig eingelangt.toTag)
  else none

/-- § 15 Abs 2: Für die Inbetriebnahme am Dienstag, 12. Oktober 2027, ist sechs Wochen davor der 31. August (Dienstag) und vier
Monate davor der 12. Juni (Samstag): Antrag einfacher Art am 31. 8. rechtzeitig, am 1. 9. verspätet; sonstige Stätte am 11. 6.
rechtzeitig, am 12. 6. offen, am 13. 6. verspätet. -/
theorem staettenantrag_grenze :
    staettenantragRechtzeitig .einfach ⟨2027, 10, 12⟩ ⟨2027, 8, 31⟩ = some .ja ∧
      staettenantragRechtzeitig .einfach ⟨2027, 10, 12⟩ ⟨2027, 9, 1⟩ = some .nein ∧
      staettenantragRechtzeitig .sonstige ⟨2027, 10, 12⟩ ⟨2027, 6, 11⟩ = some .ja ∧
      staettenantragRechtzeitig .sonstige ⟨2027, 10, 12⟩ ⟨2027, 6, 12⟩ = some .offen ∧
      staettenantragRechtzeitig .sonstige ⟨2027, 10, 12⟩ ⟨2027, 6, 13⟩ = some .nein := by
  decide +kernel

/-! ## § 15 Abs 4, 5 und § 16 Abs 4: Entscheidungsfrist der Behörde -/

/-- Art der Entscheidung mit ihrer Frist. -/
inductive Entscheidung where
  /-- § 15 Abs 4 lit a: Veranstaltung nach § 6 Abs 1 lit i oder j, 10 Tage. -/
  | veranstaltungIJ
  /-- § 15 Abs 4 lit b: lit d bis h, drei Wochen. -/
  | veranstaltungDH
  /-- § 15 Abs 4 lit c: lit a bis c, sechs Wochen. -/
  | veranstaltungAC
  /-- § 15 Abs 5 lit a: einfache Stätte, vier Wochen. -/
  | staetteEinfach
  /-- § 15 Abs 5 lit b: sonstige Stätte, drei Monate. -/
  | staetteSonstige
  deriving DecidableEq, Repr

/-- § 16 Abs 4: der Tag, ab dem die Frist läuft: das Einlangen des vollständigen mängelfreien Antrags, bei angeordneten
weiteren Unterlagen (§ 16 Abs 3) deren Vorlage. `none`: angeordnete Unterlagen sind noch nicht vorgelegt, die Frist läuft
nicht. Ob der Antrag rechtzeitig war, prüft `genehmigungsfiktion`. -/
def fristbeginn (vollstaendig : Datum) (angeordnet : Bool) (vorgelegt : Option Datum) : Option Datum :=
  if angeordnet then vorgelegt else some vollstaendig

/-- § 16 Abs 4: Angeordnete Unterlagen verschieben den Beginn auf ihre Vorlage; ohne Vorlage gibt es keinen. -/
theorem unterlagen_verschieben_beginn (v u : Datum) :
    fristbeginn v true (some u) = some u ∧ fristbeginn v true none = none ∧ fristbeginn v false none = some v :=
  ⟨rfl, rfl, rfl⟩

example : fristbeginn ⟨2027, 3, 1⟩ true (some ⟨2027, 4, 1⟩) = some ⟨2027, 4, 1⟩ := (unterlagen_verschieben_beginn _ _).1

/-- § 15 Abs 4 und 5 mit § 32 AVG: der rechnerisch letzte Tag der Entscheidungsfrist ab `beginn`. -/
def rechnerischesEnde : Entscheidung → Datum → Nat
  | .veranstaltungIJ, b => b.toTag + 10
  | .veranstaltungDH, b => b.toTag + 21
  | .veranstaltungAC, b => b.toTag + 42
  | .staetteEinfach, b => b.toTag + 28
  | .staetteSonstige, b => (Datum.plusMonate b 3).toTag

/-- Das Ende der Entscheidungsfrist mit offener Verschiebung nach § 33 Abs 2 AVG (Annahme 1). -/
def fristende (e : Entscheidung) (beginn : Datum) : Ende :=
  Ende.aus (rechnerischesEnde e beginn) (Regel.avg33.verschiebe (argKalender .offen) true (rechnerischesEnde e beginn))

/-- § 15 Abs 7 mit § 16 Abs 4: gilt die Berechtigung am `tag` als erteilt?
`beginn` ist der Fristbeginn (`fristbeginn`), `zugestellt` der Tag, an dem die Versagung zuging, `verlaengert` der Tag, an dem
die begründete Verlängerung der Entscheidungsfrist mitgeteilt wurde, `antragRechtzeitig` die Rechtzeitigkeit des Antrags
(§ 16 Abs 4: die Fristen beginnen erst mit dem rechtzeitigen Einlangen), `vereitelt` heißt, dass eine fristgerechte
Zustellung aus vom Werber zu vertretenden Umständen nicht möglich war. Nach einer rechtzeitig mitgeteilten Verlängerung
ist die Fiktion nach Ablauf der ursprünglichen Frist offen: Die neue Dauer und ihre Folge sind nicht modelliert.
`none` vor dem 1. November 2017 und vor dem 1. Mai 2020. -/
def genehmigungsfiktion (e : Entscheidung) (beginn : Datum) (zugestellt verlaengert : Option Datum)
    (antragRechtzeitig : Wertung) (vereitelt : Bool) (tag : Datum) : Option Wertung :=
  if gilt inKraft2017 beginn && gilt nachUnterbrechung beginn then
    let ende := fristende e beginn
    let abgelaufen : Wertung := Wertung.nicht (ende.rechtzeitig tag.toTag)
    let keineRechtzeitige : Wertung :=
      match zugestellt with
      | some z => Wertung.nicht (ende.rechtzeitig z.toTag)
      | none => .ja
    let ohneVerlaengerung : Wertung :=
      match verlaengert with
      | some m => Wertung.oder (Wertung.nicht (ende.rechtzeitig m.toTag)) .offen
      | none => .ja
    some (Wertung.und antragRechtzeitig (Wertung.und (Wertung.ofBool (!vereitelt))
      (Wertung.und abgelaufen (Wertung.und keineRechtzeitige ohneVerlaengerung))))
  else none

/-- § 15 Abs 7 Satz 2: Hat der Werber die Zustellung vereitelt, gilt nichts als erteilt. -/
theorem fiktion_nicht_bei_vereitelung (e : Entscheidung) (b : Datum) (z m : Option Datum) (r : Wertung) (tag : Datum)
    (h : gilt inKraft2017 b = true) (hc : gilt nachUnterbrechung b = true) :
    genehmigungsfiktion e b z m r true tag = some .nein := by
  cases r <;> simp [genehmigungsfiktion, h, hc, Wertung.ofBool, Wertung.und]

example : genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none none .ja true ⟨2028, 1, 1⟩ = some .nein :=
  fiktion_nicht_bei_vereitelung _ _ _ _ _ _ (by decide) (by decide)

/-- § 15 Abs 4 lit a und Abs 7: Antrag am Montag, 1. März 2027, zehn Tage enden am Donnerstag, 11. März. Am 11. März noch nicht,
am 12. März gilt die Bewilligung als erteilt, nicht aber bei verspätetem Antrag (§ 16 Abs 4). -/
theorem fiktion_nach_frist :
    genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none none .ja false ⟨2027, 3, 11⟩ = some .nein ∧
      genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none none .ja false ⟨2027, 3, 12⟩ = some .ja ∧
      genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none none .nein false ⟨2027, 3, 12⟩ = some .nein := by
  decide +kernel

/-- § 15 Abs 7: Geht die Versagung bis zum 11. März zu, tritt die Fiktion nicht ein; erst am 12. März zugegangen, ändert sie
nichts. -/
theorem fiktion_nicht_bei_zustellung :
    genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 11⟩) none .ja false ⟨2027, 4, 1⟩ = some .nein ∧
      genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 12⟩) none .ja false ⟨2027, 4, 1⟩ = some .ja := by
  decide +kernel

/-- § 15 Abs 7 und § 16 Abs 4: Die am 11. März mitgeteilte Verlängerung verhindert die Fiktion für die ursprüngliche Frist;
danach ist sie offen. Am 12. März mitgeteilt, ist sie zu spät. -/
theorem fiktion_bei_verlaengerung :
    genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none (some ⟨2027, 3, 11⟩) .ja false ⟨2027, 3, 11⟩ = some .nein ∧
      genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none (some ⟨2027, 3, 11⟩) .ja false ⟨2028, 1, 1⟩ = some .offen ∧
      genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none (some ⟨2027, 3, 12⟩) .ja false ⟨2028, 1, 1⟩ = some .ja := by
  decide +kernel

/-- Annahme 1: Antrag am 25. März 2027, zehn Tage enden rechnerisch am Sonntag, 4. April; verschoben am Montag, 5. April.
Am 5. April ist die Fiktion offen, am 6. April tritt sie ein. -/
theorem ktn_fiktion_freier_tag :
    genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 25⟩ none none .ja false ⟨2027, 4, 4⟩ = some .nein ∧
      genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 25⟩ none none .ja false ⟨2027, 4, 5⟩ = some .offen ∧
      genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 25⟩ none none .ja false ⟨2027, 4, 6⟩ = some .ja := by
  decide +kernel

/-- § 15 Abs 4 und 5: die Längen der Entscheidungsfristen für den Beginn am 1. März 2027 (drei Monate enden am 1. Juni). -/
theorem entscheidungsfristen_tage :
    rechnerischesEnde .veranstaltungIJ ⟨2027, 3, 1⟩ = (⟨2027, 3, 11⟩ : Datum).toTag ∧
      rechnerischesEnde .veranstaltungDH ⟨2027, 3, 1⟩ = (⟨2027, 3, 22⟩ : Datum).toTag ∧
      rechnerischesEnde .veranstaltungAC ⟨2027, 3, 1⟩ = (⟨2027, 4, 12⟩ : Datum).toTag ∧
      rechnerischesEnde .staetteEinfach ⟨2027, 3, 1⟩ = (⟨2027, 3, 29⟩ : Datum).toTag ∧
      rechnerischesEnde .staetteSonstige ⟨2027, 3, 1⟩ = (⟨2027, 6, 1⟩ : Datum).toTag := by
  decide +kernel

/-! ## § 15 Abs 8: Bescheid über den Eintritt der Berechtigung verlangen -/

/-- § 15 Abs 8: rechtzeitig, wenn binnen vier Wochen ab Zustellung der Bestätigung verlangt; `none` vor dem 1. November 2017.
Frist der Partei: Ein freies Ende verschiebt sich nach § 33 Abs 2 AVG auf den nächsten Werktag. -/
def bescheidverlangenRechtzeitig (zustellung verlangt : Datum) : Option Wertung :=
  if gilt inKraft2017 zustellung && gilt nachUnterbrechung zustellung then
    some ((Ende.am (Regel.avg33.verschiebe (argKalender .offen) true (zustellung.toTag + 28))).rechtzeitig verlangt.toTag)
  else none

/-- Zustellung am Freitag, 26. Februar 2027: Die vier Wochen enden am Karfreitag, 26. März; der verschobene letzte Tag ist
Dienstag, 30. März (nach Ostermontag). Am 30. März noch rechtzeitig, am 31. März verspätet. -/
theorem bescheidverlangen_grenze :
    bescheidverlangenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ = some .ja ∧
      bescheidverlangenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = some .ja ∧
      bescheidverlangenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 31⟩ = some .nein ∧
      bescheidverlangenRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 5, 4⟩ = none := by
  decide +kernel

/-! ## § 12 Abs 1a bis 3: wiederkehrende Überprüfung -/

/-- § 12 Abs 2 und 3: Prüfintervall in Jahren. Ein anderes Intervall in der Genehmigung geht nach Abs 2 vor (`abweichend`).
Für gefährliche Einrichtungen ordnet Abs 3 „abweichend von Abs. 2“ fünf Jahre an; setzt die Genehmigung dafür etwas anderes
fest, sagt der Text nicht sicher, was gilt (`none`). -/
def pruefintervall (gefaehrlich : Bool) (abweichend : Option Nat) : Option Nat :=
  if gefaehrlich then
    match abweichend with
    | none => some 5
    | some n => if n = 5 then some 5 else none
  else some (abweichend.getD 10)

theorem pruefintervall_gefaehrlich :
    pruefintervall true none = some 5 ∧ pruefintervall false none = some 10 ∧ pruefintervall false (some 3) = some 3 ∧
      pruefintervall true (some 8) = none := by
  decide

/-- § 12: der rechnerisch nächste Prüftermin nach der letzten Überprüfung; `none` vor dem 1. Jänner 2022 oder wenn das
Intervall nicht feststeht. Lesart: Jahre ab dem Tag der letzten Überprüfung. -/
def naechstePruefung (letzte : Datum) (gefaehrlich : Bool) (abweichend : Option Nat) : Option Datum :=
  if gilt inKraft12 letzte then (pruefintervall gefaehrlich abweichend).map (Datum.plusJahre letzte) else none

/-- § 12: Zehn bzw. fünf Jahre nach der Prüfung vom 29. Februar 2028 endet die Frist am 28. Februar (Schalttag fehlt). -/
theorem naechste_pruefung :
    naechstePruefung ⟨2028, 2, 29⟩ false none = some ⟨2038, 2, 28⟩ ∧
      naechstePruefung ⟨2028, 2, 29⟩ true none = some ⟨2033, 2, 28⟩ ∧
      naechstePruefung ⟨2028, 2, 29⟩ true (some 10) = none ∧
      naechstePruefung ⟨2021, 12, 31⟩ false none = none := by
  decide +kernel

/-- § 12 Abs 1a: Nach der angezeigten Nichtausübung ist binnen eines Jahres zu prüfen; die Frist endet am Jahrestag. -/
def pruefungNachRuhenBis (ende : Datum) : Option Datum :=
  if gilt inKraft12 ende then some (Datum.plusJahre ende 1) else none

theorem pruefung_nach_ruhen :
    pruefungNachRuhenBis ⟨2027, 5, 31⟩ = some ⟨2028, 5, 31⟩ := by decide +kernel

end AustrianLawLean.KtnVAG.Verfahren
