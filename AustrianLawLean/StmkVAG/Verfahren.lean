import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StmkVAG.Anzeige

/-!
# Steiermärkisches Veranstaltungsgesetz 2012: Entscheidungen, Bewilligungsfiktion, Stätten, Behörden (§§ 8, 9, 10, 11, 15, 16, 18, 20, 23)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 25. Dezember 2026, Gesetzesnummer 20000296. Dokumentnummern:
§ 8 `LST40013085`, § 9 `LST40013086`, § 20 `LST40013090`, § 23 `LST40013092` (ab 1. Jänner 2014), § 10 `LST40004496`,
§ 11 `LST40004497`, § 16 `LST40004502`, § 18 `LST40004504` (ab 1. November 2012), § 15 `LST40022622` (ab 6. Juni 2018).
CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 8 Abs 8: „Der Untersagungsbescheid ist der Veranstalterin/dem Veranstalter spätestens vier Tage vor Beginn der Veranstaltung
nachweislich zuzustellen.“ § 9 Abs 8: „spätestens drei Monate nach der Antragstellung, jedenfalls aber eine Woche vor Beginn der
Veranstaltung nachweislich zuzustellen“.

§ 11 Abs 1: „In Verfahren nach § 10 gilt die Bewilligung eines Antrages von Gesetzes wegen als erteilt, wenn der Bescheid nicht
innerhalb der Entscheidungsfrist von drei Monaten erlassen wurde.“ Abs 3: Verlängerung „einmal angemessen“; sie „ist zu begründen
und vor Ablauf der Entscheidungsfrist der Verfahrenspartei mitzuteilen“. Abs 4: „Die in Abs. 1 geregelte Frist beginnt erst mit
rechtzeitigem Einlangen eines mängelfreien Antrages.“

§ 15 Abs 1: regelmäßig bestimmt, „wenn an mehr als zehn Veranstaltungstagen im Kalenderjahr Veranstaltungen durchgeführt
werden“. § 18 Abs 2 Z 1: „an mehr als drei Veranstaltungstagen“. § 20 Abs 1: „längstens zehn Jahre“.

§ 16 Abs 2: unzumutbare Belästigung jedenfalls bei Überschreitung: „(LAeq.16h.anno) von 65 dB“, „ein Maximalpegel (LAmax) von
115 dB“, „(LAeq 24h) von 80 dB“, „ein Maximalpegel (LAmax) von 99 dB zur Tageszeit (06.00–22.00), häufiger als 19-mal“.

§ 23 Abs 1: Gemeinde u. a. für Veranstaltungen, „bei denen gleichzeitig bis zu 1.000 Personen erwartet werden“.

## Geltungsbeginn

Die Funktionen liefern vor dem jeweiligen Inkrafttreten `none` (§§ 8, 9, 20, 23: 1. Jänner 2014; §§ 10, 11, 16, 18:
1. November 2012; § 15: 6. Juni 2018). § 15 ist in der Fassung LGBl. Nr. 52/2018 jünger; die frühere Fassung wurde nicht gelesen
und wird nicht beantwortet. Übergangsbestimmungen (§§ 31, 32a) sind nicht modelliert.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (`ris.py judikatur "VeranstaltungsG Stmk 2012"`, Vwgh und Lvwg).

* **VwGH 13. 8. 2024, Ra 2022/02/0217** (`ECLI:AT:VWGH:2024:RA2022020217.L02`): »Erst durch die Zurückweisung wird die Anzeige
  aus dem Rechtsbestand beseitigt und ist - im Sinne der Strafnorm des § 29 Abs. 1 Z 5 StVAG - davon auszugehen, dass die
  anzeigepflichtige Veranstaltung nach § 8 ohne vorherige Anzeige durchgeführt worden ist.«
* **LVwG Stmk 10. 5. 2023 und 2. 11. 2023, LVwG 43.19-6636/2022** betreffen § 15 Abs 7 Z 1 lit d und § 18 Abs 2 Z 2 (für
  eine bewilligungspflichtige, nicht bewilligte Änderung gibt es keinen Untersagungstatbestand; nicht modelliert).

## Befunde

* **Eine verspätete Anzeige ist nicht „keine Anzeige“:** Erst die Zurückweisung beseitigt sie (`verspaetet_ist_anzeige`,
  Rechtsprechung VwGH).
* **Untersagungsbescheid spätestens vier Tage vor Beginn:** am vierten Tag davor noch rechtzeitig (`vier_tage_grenze`).
* **Großveranstaltung:** die frühere der beiden Fristen (drei Monate nach dem Antrag, eine Woche vor Beginn) zählt
  (`bescheid9_fruehere_grenze`).
* **Fiktion nur bei mobilen Veranstaltungen (§ 10):** Für Großveranstaltungen nach § 9 gibt es keine (Wortlaut des § 11 Abs 1).
* **Die Lärmwerte sind Schwellen nach oben:** genau 65 dB genügt nicht (`laerm_grenzen`).
* **Genau 1 000 Personen: Gemeinde**, 1 001 Bezirksverwaltungsbehörde (`zustaendigkeit_grenze`).

## Annahmen und Lesarten

1. „Eine Woche“ sind sieben Tage, „vier Tage vor Beginn“ heißt spätestens am vierten Tag davor. Fällt ein Ende auf einen freien Tag,
   ist die Verschiebung bei rückwärts gerechneten Fristen und bei den Entscheidungsfristen der Behörde (§ 9 Abs 8, § 11 Abs 1)
   offen gelassen; die Frist der Partei nach § 11 Abs 5 verschiebt sich (§ 33 Abs 2 AVG).
2. § 11 Abs 3: Eine vor Ablauf der ursprünglichen Frist mitgeteilte, begründete Verlängerung verschiebt das Ende auf den neuen
   Termin; später mitgeteilt wirkt sie nicht. Ob eine unbegründete Verlängerung wirkt, sagt das Gesetz nicht (**offen**).
3. „Erlassen“ heißt zugestellt.
4. § 23: Die Ausnahmen für Gastgewerbebetriebe (lit cb), mehrere Gemeinden (lit ca, aa) und ortsfeste Betriebe (lit ab) sind
   als Tatsachen geführt.

## Nicht modelliert

* Die Unterbrechung der Fristen vom 22. März bis 30. April 2020 (COVID-19): Fristfunktionen mit Anknüpfungstag vor dem
  1. Mai 2020 geben `none`.
* § 8 Abs 1, 3 bis 6 (Abgrenzung, Inhalt, Auflagen), § 9 Abs 1 bis 7, 9; die Ausnahme des § 9 Abs 1 für von der
  Stättenbewilligung umfasste Großveranstaltungen (`StmkVAG.Anzeige.verfahren` berücksichtigt sie nicht).
* § 10 Abs 2 bis 4, 6 bis 9; § 11 Abs 2, 6; § 15 Abs 2 bis 10 im Übrigen; § 16 Abs 1, 3, 5; § 19 (§§ 12, 14, 17, 18, 20
  bis 22 in `StmkVAG.Betrieb`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 10, 11, 15, 16, 18, 20, 23 Stmk. Veranstaltungsgesetz 2012 | `bewilligungsfiktion`, `verspaetet_ist_anzeige`, `laerm_grenzen`, `zustaendigkeit_grenze`

namespace AustrianLawLean.StmkVAG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender Fristfunktion)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

/-- §§ 8, 9, 20, 23. -/
def inKraft2014 : Datum := ⟨2014, 1, 1⟩
/-- §§ 10, 11, 16, 18. -/
def inKraft2012 : Datum := ⟨2012, 11, 1⟩
/-- § 15 in der geltenden Fassung. -/
def inKraft15 : Datum := ⟨2018, 6, 6⟩

/-- Fristen mit Anknüpfungstag vor dem 1. Mai 2020 beantwortet das Modell nicht: Die Unterbrechung der Fristen in
Verwaltungsverfahren vom 22. März bis 30. April 2020 (COVID-19-Gesetzgebung) ist nicht modelliert. -/
def nachUnterbrechung : Datum := ⟨2020, 5, 1⟩

/-! ## § 8 Abs 7 bis 9 und § 29 Abs 1 Z 5: verspätete Anzeige -/

/-- Schicksal der Anzeige. -/
inductive Anzeigestand where
  /-- Keine Anzeige eingebracht. -/
  | keine
  /-- Eingebracht, rechtzeitig oder verspätet, nicht zurückgewiesen. -/
  | anhaengig
  /-- Zurückgewiesen. -/
  | zurueckgewiesen
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Z 5 in der Lesart des VwGH: Wird die anzeigepflichtige Veranstaltung am `tag` „ohne vorherige Anzeige“
durchgeführt? Eine Anzeige zählt nur, wenn sie vor der Veranstaltung eingebracht wurde. `none` vor dem 1. Jänner 2014. -/
def ohneAnzeige (stand : Anzeigestand) (vorBeginnEingebracht : Bool) (tag : Datum) : Option Bool :=
  if gilt inKraft2014 tag then
    some (match stand with
      | .keine => true
      | .anhaengig => !vorBeginnEingebracht
      | .zurueckgewiesen => true)
  else none

/-- § 8 Abs 7 (VwGH Ra 2022/02/0217): Eine vor Beginn eingebrachte, nicht zurückgewiesene Anzeige zählt, auch wenn sie
verspätet war; eine nach Beginn eingebrachte ist keine vorherige. -/
theorem verspaetet_ist_anzeige :
    ohneAnzeige .anhaengig true ⟨2027, 1, 1⟩ = some false ∧ ohneAnzeige .anhaengig false ⟨2027, 1, 1⟩ = some true ∧
      ohneAnzeige .zurueckgewiesen true ⟨2027, 1, 1⟩ = some true ∧
      ohneAnzeige .keine true ⟨2027, 1, 1⟩ = some true ∧ ohneAnzeige .keine true ⟨2013, 12, 31⟩ = none := by
  decide

/-- § 8 Abs 8 und 9: Untersagungsbescheid spätestens vier Tage vor Beginn zugestellt (Abs 8) bzw. Bestätigung ausgestellt
(Abs 9; dann ist `zugestellt` der Tag der Ausstellung)? `none` vor dem 1. Jänner 2014.
Rückwärtsfrist mit offener Verschiebung (Annahme 1). -/
def bescheid8Rechtzeitig (beginn zugestellt : Datum) : Option Wertung :=
  if gilt inKraft2014 zugestellt && gilt nachUnterbrechung zugestellt then
    some ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 4)).rechtzeitig zugestellt.toTag)
  else none

/-- § 8 Abs 8: Beginn am Freitag, 11. Juni 2027: Zustellung am Montag, 7. Juni (vierter Tag davor) rechtzeitig, am 8. nicht.
Beginn am Mittwoch, 9. Juni: der vierte Tag davor ist Samstag, 5. Juni; am 4. rechtzeitig, am 5. offen, am 6. verspätet. -/
theorem vier_tage_grenze :
    bescheid8Rechtzeitig ⟨2027, 6, 11⟩ ⟨2027, 6, 7⟩ = some .ja ∧
      bescheid8Rechtzeitig ⟨2027, 6, 11⟩ ⟨2027, 6, 8⟩ = some .nein ∧
      bescheid8Rechtzeitig ⟨2027, 6, 9⟩ ⟨2027, 6, 4⟩ = some .ja ∧
      bescheid8Rechtzeitig ⟨2027, 6, 9⟩ ⟨2027, 6, 5⟩ = some .offen ∧
      bescheid8Rechtzeitig ⟨2027, 6, 9⟩ ⟨2027, 6, 6⟩ = some .nein := by
  decide +kernel

/-! ## § 9 Abs 2 und 8: Großveranstaltung -/

/-- § 9 Abs 8: Zustellung des Bescheids innerhalb von drei Monaten ab dem Antrag **und** eine Woche vor Beginn: beide Grenzen,
die frühere entscheidet. `none` vor dem 1. Jänner 2014. -/
def bescheid9Rechtzeitig (antrag beginn zugestellt : Datum) : Option Wertung :=
  if gilt inKraft2014 antrag && gilt nachUnterbrechung antrag then
    let abAntrag : Ende := Ende.aus (Datum.plusMonate antrag 3).toTag
      (Regel.avg33.verschiebe (argKalender .offen) true (Datum.plusMonate antrag 3).toTag)
    let vorBeginn : Ende := Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 7)
    some (Wertung.und (abAntrag.rechtzeitig zugestellt.toTag) (vorBeginn.rechtzeitig zugestellt.toTag))
  else none

/-- § 9 Abs 8: Antrag am 1. März 2027, Beginn Freitag, 30. Juli: die drei Monate enden am Dienstag, 1. Juni (früher als eine
Woche vor Beginn). Beginn am Freitag, 4. Juni: die Woche davor endet am 28. Mai und entscheidet. -/
theorem bescheid9_fruehere_grenze :
    bescheid9Rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 30⟩ ⟨2027, 6, 1⟩ = some .ja ∧
      bescheid9Rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 30⟩ ⟨2027, 6, 2⟩ = some .nein ∧
      bescheid9Rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ ⟨2027, 5, 28⟩ = some .ja ∧
      bescheid9Rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ ⟨2027, 5, 31⟩ = some .nein := by
  decide +kernel

/-! ## § 11: Bewilligungsfiktion bei mobilen Veranstaltungen -/

/-- Verfahren nach § 10. -/
structure Verfahren where
  /-- Rechtzeitiges Einlangen des mängelfreien Antrags (§ 11 Abs 4). -/
  antrag : Datum
  /-- § 11 Abs 3: neues Fristende und Tag der Mitteilung; `none`, wenn nicht verlängert. -/
  verlaengert : Option (Datum × Datum)
  /-- § 11 Abs 3: Verlängerung begründet (Schwierigkeit). -/
  begruendet : Bool
  /-- Tag, an dem der Bescheid zugestellt wurde; `none`, wenn keiner erlassen ist. -/
  bescheid : Option Datum
  /-- § 11 Abs 2: Abgabestelle im Inland vorhanden oder eine der Alternativen Z 1 bis 4 gewählt. -/
  zustellbar : Bool

/-- § 11 Abs 1 und 4 mit § 33 Abs 2 AVG: Ende der dreimonatigen Entscheidungsfrist. -/
def grundEnde (antrag : Datum) : Ende :=
  Ende.aus (Datum.plusMonate antrag 3).toTag
    (Regel.avg33.verschiebe (argKalender .offen) true (Datum.plusMonate antrag 3).toTag)

/-- § 11 Abs 3: Das Fristende, mit Verlängerung. Sie wirkt, wenn sie begründet, vor Ablauf der Grundfrist mitgeteilt ist und
die Frist verlängert (nicht verkürzt). Eine rechtzeitige Verlängerung ohne Begründung: Abs 3 nennt keine Folge, das Ende liegt
dann offen zwischen Grundfrist und neuem Termin. Ist das Ende der Grundfrist selbst offen und die Mitteilung dazwischen zugegangen,
reicht das Ende vom frühesten Ablauf der Grundfrist bis zum neuen Termin (offen). -/
def fristende (v : Verfahren) : Ende :=
  match v.verlaengert with
  | some (neu, mitgeteilt) =>
      let g := grundEnde v.antrag
      let neuEnde := Ende.aus neu.toTag (Regel.avg33.verschiebe (argKalender .offen) true neu.toTag)
      if v.begruendet && decide ((Datum.plusMonate v.antrag 3).toTag ≤ neu.toTag) then
        match g.rechtzeitig mitgeteilt.toTag with
        | .ja => neuEnde
        | .offen => Ende.aus g.frueh neuEnde.spaet
        | .nein => g
      else if decide ((Datum.plusMonate v.antrag 3).toTag ≤ neu.toTag) && g.rechtzeitig mitgeteilt.toTag != .nein then
        Ende.aus g.frueh neuEnde.spaet
      else g
  | none => grundEnde v.antrag

/-- § 11 Abs 1: Gilt die Bewilligung am `tag` als erteilt? `none` vor dem 1. November 2012. -/
def bewilligungsfiktion (v : Verfahren) (tag : Datum) : Option Wertung :=
  if gilt inKraft2012 v.antrag && gilt nachUnterbrechung v.antrag then
    let ende := fristende v
    let abgelaufen : Wertung := Wertung.nicht (ende.rechtzeitig tag.toTag)
    let keinBescheid : Wertung :=
      match v.bescheid with
      | some z => Wertung.nicht (ende.rechtzeitig z.toTag)
      | none => .ja
    some (Wertung.und (Wertung.ofBool v.zustellbar) (Wertung.und abgelaufen keinBescheid))
  else none

/-- § 11 Abs 2: Ohne Abgabestelle und ohne Alternative keine Fiktion. -/
theorem ohne_zustellbarkeit (v : Verfahren) (tag : Datum) (h : gilt inKraft2012 v.antrag = true)
    (hc : gilt nachUnterbrechung v.antrag = true) (hz : v.zustellbar = false) : bewilligungsfiktion v tag = some .nein := by
  simp [bewilligungsfiktion, h, hc, hz, Wertung.ofBool, Wertung.und]

example : bewilligungsfiktion ⟨⟨2027, 3, 1⟩, none, false, none, false⟩ ⟨2028, 1, 1⟩ = some .nein :=
  ohne_zustellbarkeit _ _ (by decide) (by decide) rfl

/-- § 11 Abs 1: Antrag am 1. März 2027; drei Monate enden am Dienstag, 1. Juni. Am 1. Juni noch nicht, am 2. Juni erteilt. Ein
bis zum 1. Juni zugestellter Bescheid verhindert die Fiktion, ein späterer nicht. -/
theorem fiktion_drei_monate :
    bewilligungsfiktion ⟨⟨2027, 3, 1⟩, none, false, none, true⟩ ⟨2027, 6, 1⟩ = some .nein ∧
      bewilligungsfiktion ⟨⟨2027, 3, 1⟩, none, false, none, true⟩ ⟨2027, 6, 2⟩ = some .ja ∧
      bewilligungsfiktion ⟨⟨2027, 3, 1⟩, none, false, some ⟨2027, 6, 1⟩, true⟩ ⟨2027, 7, 1⟩ = some .nein ∧
      bewilligungsfiktion ⟨⟨2027, 3, 1⟩, none, false, some ⟨2027, 6, 2⟩, true⟩ ⟨2027, 7, 1⟩ = some .ja ∧
      bewilligungsfiktion ⟨⟨2012, 10, 31⟩, none, false, none, true⟩ ⟨2027, 1, 1⟩ = none := by
  decide +kernel

/-- § 11 Abs 3: Ein früherer Termin verkürzt die Frist nicht. Antrag am 5. März 2027 (Grundfrist: Samstag, 5. Juni, oder
Montag, 7. Juni), Verlängerung am 7. Juni mitgeteilt: am 1. Juli offen. -/
theorem verlaengerung_grenzfaelle :
    bewilligungsfiktion ⟨⟨2027, 3, 1⟩, some (⟨2027, 4, 1⟩, ⟨2027, 3, 15⟩), true, none, true⟩ ⟨2027, 4, 2⟩ = some .nein ∧
      bewilligungsfiktion ⟨⟨2027, 3, 5⟩, some (⟨2027, 8, 2⟩, ⟨2027, 6, 7⟩), true, none, true⟩ ⟨2027, 7, 1⟩ = some .offen := by
  decide +kernel

/-- § 11 Abs 3: Die bis zum 1. Juni mitgeteilte, begründete Verlängerung auf den 2. August verschiebt das Ende; zu spät
mitgeteilt wirkt sie nicht, ohne Begründung ist die Wirkung offen. -/
theorem verlaengerung_wirkt :
    bewilligungsfiktion ⟨⟨2027, 3, 1⟩, some (⟨2027, 8, 2⟩, ⟨2027, 6, 1⟩), true, none, true⟩ ⟨2027, 7, 1⟩ = some .nein ∧
      bewilligungsfiktion ⟨⟨2027, 3, 1⟩, some (⟨2027, 8, 2⟩, ⟨2027, 6, 1⟩), true, none, true⟩ ⟨2027, 8, 3⟩ = some .ja ∧
      bewilligungsfiktion ⟨⟨2027, 3, 1⟩, some (⟨2027, 8, 2⟩, ⟨2027, 6, 2⟩), true, none, true⟩ ⟨2027, 7, 1⟩ = some .ja ∧
      bewilligungsfiktion ⟨⟨2027, 3, 1⟩, some (⟨2027, 8, 2⟩, ⟨2027, 6, 1⟩), false, none, true⟩ ⟨2027, 7, 1⟩ = some .offen ∧
      bewilligungsfiktion ⟨⟨2027, 3, 1⟩, some (⟨2027, 8, 2⟩, ⟨2027, 6, 1⟩), false, none, true⟩ ⟨2027, 8, 3⟩ = some .ja := by
  decide +kernel

/-- § 11 Abs 5: Bescheid über den Eintritt binnen vier Wochen nach Zustellung der Bestätigung begehren. Frist der Partei: Ein
freies Ende verschiebt sich nach § 33 Abs 2 AVG auf den nächsten Werktag. `none` vor dem 1. November 2012. -/
def bescheidBegehrenRechtzeitig (zustellung begehrt : Datum) : Option Wertung :=
  if gilt inKraft2012 zustellung && gilt nachUnterbrechung zustellung then
    some ((Ende.am (Regel.avg33.verschiebe (argKalender .offen) true (zustellung.toTag + 28))).rechtzeitig begehrt.toTag)
  else none

/-- § 11 Abs 5: Zustellung am 3. Mai 2027: vier Wochen enden am 31. Mai (Montag). Zustellung am 8. April: das Ende am 6. Mai
(Christi Himmelfahrt) rückt auf den 7. Mai. -/
theorem begehren_grenze :
    bescheidBegehrenRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 31⟩ = some .ja ∧
      bescheidBegehrenRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ = some .nein ∧
      bescheidBegehrenRechtzeitig ⟨2027, 4, 8⟩ ⟨2027, 5, 7⟩ = some .ja ∧
      bescheidBegehrenRechtzeitig ⟨2027, 4, 8⟩ ⟨2027, 5, 8⟩ = some .nein := by
  decide +kernel

/-! ## § 10 Abs 3 Z 5, § 15 Abs 1, § 18 Abs 2, § 20 Abs 1: Schwellen -/

/-- § 10 Abs 3 Z 5: Ist der Überprüfungsbefund bei der Antragstellung höchstens zwei Jahre alt? Lesart: bis zum Jahrestag. -/
def befundAktuell (befund antrag : Datum) : Option Bool :=
  if gilt inKraft2012 antrag then some (Datum.le antrag (Datum.plusJahre befund 2)) else none

theorem befund_grenze :
    befundAktuell ⟨2025, 3, 10⟩ ⟨2027, 3, 10⟩ = some true ∧ befundAktuell ⟨2025, 3, 10⟩ ⟨2027, 3, 11⟩ = some false := by
  decide +kernel

/-- § 15 Abs 1: Bewilligungsbedürftig? `dauerndBestimmt`: dauernd für Veranstaltungszwecke bestimmt (Z 1). `tage` zählt die
Veranstaltungstage im Kalenderjahr ohne die nach internationalen Vereinbarungen und ohne Veranstaltungen auf öffentlichem
Gut; mehr als zehn heißt „regelmäßig“. `ortsfesterBetrieb` ist Z 2. `none` vor dem 6. Juni 2018. -/
def staetteBewilligungsbeduerftig (dauerndBestimmt : Bool) (tage : Nat) (ortsfesterBetrieb : Bool) (tag : Datum) :
    Option Bool :=
  if gilt inKraft15 tag then some (dauerndBestimmt || ortsfesterBetrieb || decide (10 < tage)) else none

theorem zehn_tage_grenze :
    staetteBewilligungsbeduerftig false 10 false ⟨2027, 1, 1⟩ = some false ∧
      staetteBewilligungsbeduerftig false 11 false ⟨2027, 1, 1⟩ = some true ∧
      staetteBewilligungsbeduerftig true 5 false ⟨2027, 1, 1⟩ = some true ∧
      staetteBewilligungsbeduerftig false 0 true ⟨2027, 1, 1⟩ = some true ∧
      staetteBewilligungsbeduerftig false 11 false ⟨2018, 6, 5⟩ = none := by
  decide

/-- § 18 Abs 2 und 3: wesentliche Änderung? `fremdeTage` sind die nicht von der Bewilligung umfassten Veranstaltungstage im Jahr
(Abs 2 Z 1, immer wesentlich ab vier), `nachteilig` die Möglichkeit nachteiliger Auswirkungen (Z 2), `gleichartigerErsatz`
der bloße Ersatz von Anlagen durch gleichartige (Abs 3). Abs 2 ist mit „insbesondere“ gefasst: Ohne Z 1, Z 2 und Abs 3 ist
das Ergebnis offen. `none` vor dem 1. November 2012. -/
def wesentlicheAenderung (fremdeTage : Nat) (nachteilig : Wertung) (gleichartigerErsatz : Bool) (tag : Datum) :
    Option Wertung :=
  if gilt inKraft2012 tag then
    some (if 3 < fremdeTage then .ja
      else if gleichartigerErsatz then .nein
      else Wertung.oder nachteilig .offen)
  else none

/-- § 18 Abs 2 Z 1: drei Tage sind nicht „mehr als drei“; der Ersatz (Abs 3) nimmt nur sich selbst aus. -/
theorem stmk_drei_tage_grenze :
    wesentlicheAenderung 3 .nein false ⟨2027, 1, 1⟩ = some .offen ∧
      wesentlicheAenderung 4 .nein false ⟨2027, 1, 1⟩ = some .ja ∧
      wesentlicheAenderung 0 .ja false ⟨2027, 1, 1⟩ = some .ja ∧
      wesentlicheAenderung 0 .ja true ⟨2027, 1, 1⟩ = some .nein ∧
      wesentlicheAenderung 30 .nein true ⟨2027, 1, 1⟩ = some .ja := by
  decide

/-- § 20 Abs 1: Die Frist der wiederkehrenden Prüfung beträgt längstens zehn Jahre; eine längere Vorgabe ist unzulässig.
`none` vor dem 1. Jänner 2014. -/
def pruefintervallZulaessig (jahre : Nat) (tag : Datum) : Option Bool :=
  if gilt inKraft2014 tag then some (decide (jahre ≤ 10)) else none

theorem pruefintervall_grenze :
    pruefintervallZulaessig 10 ⟨2027, 1, 1⟩ = some true ∧ pruefintervallZulaessig 11 ⟨2027, 1, 1⟩ = some false ∧
      pruefintervallZulaessig 10 ⟨2013, 12, 31⟩ = none := by decide

/-! ## § 16 Abs 2: Lärmschwellen bei Motorsportanlagen -/

/-- Messwerte in Zehntel-Dezibel und die Zahl der Überschreitungen. -/
structure Laerm where
  /-- LAeq.16h.anno, in Zehntel dB. -/
  jahresTagespegel : Nat
  /-- LAmax, in Zehntel dB. -/
  maximalpegel : Nat
  /-- LAeq 24h, in Zehntel dB. -/
  tagespegel24 : Nat
  /-- Anzahl der Überschreitungen von 99 dB (LAmax) zwischen 6 und 22 Uhr. -/
  ueber99Tags : Nat

/-- § 16 Abs 2, nur für Motorsportanlagen (Voraussetzung, nicht als Eingabe geführt): Ist jedenfalls eine unzumutbare
Belästigung gegeben? Lesart: Z 4 heißt öfter als 19-mal am Tag über 99 dB.
`false` heißt nur: keine der vier Schwellen überschritten, nicht „zumutbar“ (Abs 1). `none` vor dem 1. November 2012. -/
def jedenfallsUnzumutbar (l : Laerm) (tag : Datum) : Option Bool :=
  if gilt inKraft2012 tag then
    some (decide (650 < l.jahresTagespegel) || decide (1150 < l.maximalpegel) || decide (800 < l.tagespegel24)
      || decide (19 < l.ueber99Tags))
  else none

/-- § 16 Abs 2: Jede Schwelle genau erreicht reicht nicht; jede einzeln um ein Zehntel (bzw. ein Mal) überschritten genügt. -/
theorem laerm_grenzen :
    jedenfallsUnzumutbar ⟨650, 1150, 800, 19⟩ ⟨2027, 1, 1⟩ = some false ∧
      jedenfallsUnzumutbar ⟨651, 0, 0, 0⟩ ⟨2027, 1, 1⟩ = some true ∧
      jedenfallsUnzumutbar ⟨0, 1151, 0, 0⟩ ⟨2027, 1, 1⟩ = some true ∧
      jedenfallsUnzumutbar ⟨0, 0, 801, 0⟩ ⟨2027, 1, 1⟩ = some true ∧
      jedenfallsUnzumutbar ⟨0, 0, 0, 20⟩ ⟨2027, 1, 1⟩ = some true := by
  decide

/-- § 16 Abs 4: Bericht innerhalb von vier Monaten nach Ablauf des Betriebsjahres; rechnerisches Ende, `none` für ein
Betriebsjahr, das vor dem 1. November 2012 endet. Ob sich ein freies Ende nach § 33 Abs 2 AVG auf den nächsten Werktag
verschiebt, ist offen gelassen: dann reicht das Ende vom rechnerischen bis zum verschobenen Tag. -/
def berichtBis (betriebsjahrEnde : Datum) : Option Ende :=
  if gilt inKraft2012 betriebsjahrEnde && gilt nachUnterbrechung betriebsjahrEnde then
    some (Ende.aus (Datum.plusMonate betriebsjahrEnde 4).toTag
      (Regel.avg33.verschiebe (argKalender .offen) true (Datum.plusMonate betriebsjahrEnde 4).toTag))
  else none

/-- Betriebsjahr bis 31. Oktober 2027: Ende am Dienstag, 29. Februar 2028. Bis 30. Juni 2027: der 30. Oktober ist ein Samstag,
verschoben Dienstag, 2. November. -/
theorem bericht_frist :
    berichtBis ⟨2027, 10, 31⟩ = some (.am (⟨2028, 2, 29⟩ : Datum).toTag) ∧
      berichtBis ⟨2027, 6, 30⟩ = some (.offen (⟨2027, 10, 30⟩ : Datum).toTag (⟨2027, 11, 2⟩ : Datum).toTag) ∧
      berichtBis ⟨2012, 10, 31⟩ = none := by decide +kernel

/-! ## § 23 Abs 1: zuständige Behörde -/

/-- Gegenstand, für den eine Behörde gesucht wird. -/
inductive Gegenstand where
  /-- Bewilligung einer Veranstaltungsstätte (lit a). -/
  | staette (fassungsvermoegen : Nat) (mehrereGemeinden ortsfesterBetrieb : Bool)
  /-- Veranstaltung in einer von der Gemeinde bewilligten und umfassten Stätte (lit b). -/
  | inGemeindeStaette
  /-- Sonstige Veranstaltung (lit c). -/
  | sonstige (gleichzeitig : Nat) (mehrereGemeinden imGastgewerbe : Bool)
  /-- Mobile Veranstaltung oder mobiler Betrieb, eigenständig oder im Zusammenhang mit lit b oder c (lit d); `false` heißt: im
  Zusammenhang mit einer anderen Veranstaltung. -/
  | mobil (eigenstaendigOderMitBOderC : Bool)
  /-- Bewilligung nach § 10 (Z 3). -/
  | bewilligungNach10

/-- Behördentyp. -/
inductive Behoerde where
  | gemeinde
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- § 23 Abs 1: zuständige Behörde; `none` vor dem 1. Jänner 2014. -/
def behoerde (g : Gegenstand) (tag : Datum) : Option Behoerde :=
  if gilt inKraft2014 tag then
    some (match g with
    | .bewilligungNach10 => .landesregierung
    | .staette f m o => if decide (f ≤ 1000) && !m && !o then .gemeinde else .bezirksverwaltungsbehoerde
    | .inGemeindeStaette => .gemeinde
    | .sonstige z m g => if decide (z ≤ 1000) && !m && !g then .gemeinde else .bezirksverwaltungsbehoerde
    | .mobil b => if b then .gemeinde else .bezirksverwaltungsbehoerde)
  else none

/-- § 23 Abs 1 Z 1: 1 000 gehören zur Gemeinde, 1 001 nicht; mehrere Gemeinden oder Gastgewerbe nie. -/
theorem zustaendigkeit_grenze :
    behoerde (.staette 1000 false false) ⟨2027, 1, 1⟩ = some .gemeinde ∧
      behoerde (.staette 1001 false false) ⟨2027, 1, 1⟩ = some .bezirksverwaltungsbehoerde ∧
      behoerde (.staette 10 true false) ⟨2027, 1, 1⟩ = some .bezirksverwaltungsbehoerde ∧
      behoerde (.staette 10 false true) ⟨2027, 1, 1⟩ = some .bezirksverwaltungsbehoerde ∧
      behoerde (.sonstige 1000 false false) ⟨2027, 1, 1⟩ = some .gemeinde ∧
      behoerde (.sonstige 1001 false false) ⟨2027, 1, 1⟩ = some .bezirksverwaltungsbehoerde ∧
      behoerde (.sonstige 10 false true) ⟨2027, 1, 1⟩ = some .bezirksverwaltungsbehoerde := by
  decide

example : behoerde .inGemeindeStaette ⟨2027, 1, 1⟩ = some .gemeinde ∧
    behoerde (.mobil true) ⟨2027, 1, 1⟩ = some .gemeinde ∧
    behoerde (.mobil false) ⟨2027, 1, 1⟩ = some .bezirksverwaltungsbehoerde ∧
    behoerde .bewilligungNach10 ⟨2027, 1, 1⟩ = some .landesregierung ∧
    behoerde .bewilligungNach10 ⟨2013, 12, 31⟩ = none := by
  decide

end AustrianLawLean.StmkVAG.Verfahren
