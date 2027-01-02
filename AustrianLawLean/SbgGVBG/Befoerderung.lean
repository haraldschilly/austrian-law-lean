import AustrianLawLean.SbgGVBG.Fahrtkosten
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Beförderungen (§§ 79, 82, 83)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
2. Jänner 2027; für die Beträge der Dienstklasse VII die Verordnung 20001604.

Fassung: § 79 (`LSB40031467`, seit 16. Juli 2026; davor `LSB40026962`, ab 1. Jänner 2023), § 82 (`LSB40026965`, seit
1. Jänner 2023; davor `LSB40017970`), § 83 (`LSB40017971`, seit 1. Jänner 2016). § 1 der Verordnung (`LSB40030664`), Anlage (`LSB40031496`, seit 1. August
2026; davor `LSB40031495`), 2. Abschnitt, Entlohnungsgruppe p3.

**§ 79 Abs 1** (seit 16. Juli 2026). „Dieser Arbeitserfolg muss während eines Zeitraumes von zumindest sechs Monaten innerhalb
eines Gesamtzeitrahmens von höchstens einem Jahr vor der Antragstellung und vor dem Beförderungstermin gemäß Abs 3 erbracht
worden sein.“
**Abs 3.** „Beförderungen können nur zu den Terminen 1. Jänner und 1. Juli vorgenommen und auch mit Wirksamkeit auf einen nicht
länger als sechs Monate zurückliegenden Zeitpunkt vorgenommen werden.“
**Abs 6.** „Auf eine Beförderung besteht kein Rechtsanspruch.“
**Abs 7.** Zwischen ehestmöglichem und tatsächlichem Termin liegende Zeiten „können“ berücksichtigt werden „bis zu einem
Höchstausmaß von zwei Jahren“, bei der letztmöglichen Beförderung „bis zu einem Höchstausmaß von vier Jahren“.
**§ 82.** Amtsleiterinnen und Amtsleitern der Entlohnungsgruppe a „kann bis zum Erreichen der Dienstklasse VIII eine
aufsaugbare Ergänzungszulage“ gewährt werden: nach 5 (4,5), 11 (9,5), 17 (14,5) und nur bei § 80 Abs 3 nach 19 Jahren
Besoldungsdienstalter die Differenz zur Erfahrungsstufe 1, 3, 5 oder 6 der Dienstklasse VII.
**§ 83.** Beförderungen im Schema HD „können“ vereinbart werden.

## Geltungsbeginn

Für den Arbeitserfolg zählt der Tag der Antragstellung: ab dem 16. Juli 2026 die neue Fassung, vom 1. Jänner 2023 an die
frühere (nur der Zeitraum vor dem Antrag), davor `none`. Eine Übergangsregel zur Novelle LGBl Nr 66/2026 für § 79 Abs 1 steht
nur in § 130 Abs 32 (Inkrafttreten). Die Beträge der Dienstklasse VII nur vom 1. Juli 2026 bis 30. Juni 2027.

## Lesarten

* **Sechs Monate im Rahmen:** Gemessen wird der Teil des Erfolgszeitraums, der in das Jahr vor der Antragstellung fällt; was
  davor oder danach liegt, schadet nicht und zählt nicht.
* **„und vor dem Beförderungstermin“:** Der Erfolg zählt in jedem Fall nur, soweit er vor dem Termin liegt. Reichen sechs Monate
  auch dann, wenn der Rahmen zusätzlich höchstens ein Jahr vor dem Termin beginnt, ist es `ja`; reichen sie nur ohne diese
  zweite Grenze, `offen`.
* **Abs 4:** Ohne eine der genannten Verwendungen oder Ausbildungen gibt es in der Gruppe d keine Beförderung (Lesart von
  ‚können bei Vorliegen‘).
* **Abs 3:** ‚sechs Monate zurückliegend‘ wird vom Tag der Entscheidung gerechnet. Ob der ‚Zeitpunkt‘ der
  Wirksamkeit einer der beiden Termine sein muss oder rückwirkend auch ein anderer Tag gewählt werden darf (etwa am 1. Juli mit
  Wirkung vom 1. April), sagt der Wortlaut nicht klar; dort antwortet `terminZulaessig` `offen`.
* **Abs 7:** Die Zahl ist die Obergrenze, nicht ein Anspruch.

## Rechtsprechung

Suche am 2. Jänner 2027: ‚Gem-VBG‘ ergibt bei den Rechtssätzen der ordentlichen Gerichte neun Treffer, bei VwGH, LVwG und
VfGH keinen; ‚Gemeinde-Vertragsbedienstetengesetz Salzburg‘ ergibt nirgends einen. Soweit die neun eine Bestimmung des
Gesetzes nennen, ist es § 120 Abs 9; zu §§ 79, 82 und 83 ist keine Entscheidung gefunden.

## Befunde

* Seit dem 16. Juli 2026 muss der gute Arbeitserfolg auch vor dem Beförderungstermin liegen; bei einer rückwirkenden
  Beförderung genügt ein erst danach begonnener Erfolg nicht mehr (`sbggvbg_neu_strenger_als_alt`).
* § 82 nennt seit 2023, womit die Differenz zu rechnen ist: mit dem Entgeltansatz ohne Zulagen und Nebengebühren.

## Nicht modelliert

* §§ 80 und 81 (Dienstklassen und Tabellen der Verwaltung), die Anrechnung im Einzelnen, die Erfordernisse der einzelnen Verwendungen nach Abs 4, Form und
  Begründung des Antrags (Abs 5), Aufsaugung der Zulage, Teilzeit. Die Verordnung zur Facharbeiter-Aufstiegsprüfung
  (Gesetzesnummer 10000421) betrifft Landesbeamte, nicht diese Vertragsbediensteten.
-/

-- Modultabelle: §§ 79, 82, 83 Gem-VBG (Salzburg): Arbeitserfolg, Beförderungstermine, Ergänzungszulage, Stufen im Schema HD | `sbggvbg_neu_strenger_als_alt`, `hd_neu_hoeher_als_alt`

namespace AustrianLawLean.SbgGVBG.Befoerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.SbgGVBG.Fahrtkosten

/-- Zeitraum des guten Arbeitserfolgs mit Antragstag und Beförderungstermin. -/
structure Zeitraum where
  von : Datum
  /-- Letzter Tag des Zeitraums. -/
  bis : Datum
  antrag : Datum
  termin : Datum
  deriving DecidableEq, Repr

/-- Muster: ganzes Jahr 2026 erfolgreich, Antrag am 10. Jänner 2027, Termin 1. Jänner 2027. -/
def musterZeitraum : Zeitraum :=
  { von := ⟨2026, 1, 10⟩, bis := ⟨2026, 12, 31⟩, antrag := ⟨2027, 1, 10⟩, termin := ⟨2027, 1, 1⟩ }

/-- Der frühere zweier Tage. -/
def frueher (a b : Datum) : Datum := if Datum.le a b then a else b

/-- Der spätere zweier Tage. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Liegen zwischen dem ersten Tag `start` und dem ersten nicht mehr zählenden Tag `endeDanach` zumindest sechs Monate? -/
def sechsMonate (start endeDanach : Datum) : Bool := Datum.le (Datum.plusMonate start 6) endeDanach

example : sechsMonate ⟨2026, 7, 1⟩ ⟨2027, 1, 1⟩ = true := by decide +kernel
example : sechsMonate ⟨2026, 7, 2⟩ ⟨2027, 1, 1⟩ = false := by decide +kernel

/-- § 79 Abs 1: Genügt der Arbeitserfolg zeitlich und sachlich? `erfolg`: guter, zumindest zufriedenstellender Erfolg und
engagierte Leistung (Wertung). `none` für Anträge vor 2023.
@nicht-modelliert 20000153/p79/abs2: Begriffsbestimmung der Beförderung
@nicht-modelliert 20000153/p79/abs5: Antrag, Begründung und Hinweispflicht ohne genannte Rechtsfolge
@key 20000153/p79/abs1 -/
def arbeitserfolg (z : Zeitraum) (erfolg : Wertung := .offen) : Option Wertung :=
  if Datum.lt z.antrag ⟨2023, 1, 1⟩ then none
  else
    let start := spaeter z.von (monateZurueck z.antrag 12)
    let ende := frueher (Datum.plusTage z.bis 1) z.antrag
    if Datum.lt z.antrag reform then some (Wertung.und (Wertung.ofBool (sechsMonate start ende)) erfolg)
    else
      let endeVorTermin := frueher ende z.termin
      let startStreng := spaeter start (monateZurueck z.termin 12)
      some (Wertung.und
        (if sechsMonate startStreng endeVorTermin then .ja else if sechsMonate start endeVorTermin then .offen else .nein) erfolg)

example : arbeitserfolg musterZeitraum .ja = some .ja := by decide +kernel
example : arbeitserfolg musterZeitraum .nein = some .nein := by decide +kernel
example : arbeitserfolg musterZeitraum = some .offen := by decide +kernel
/- Ein seit Jahren andauernder Erfolg genügt. -/
example : arbeitserfolg { musterZeitraum with von := ⟨2020, 1, 1⟩ } .ja = some .ja := by decide +kernel
/- Ein nach dem Antrag weiterlaufender Erfolg schadet nicht. -/
example : arbeitserfolg { musterZeitraum with antrag := ⟨2026, 10, 1⟩ } .ja = some .ja := by decide +kernel
/- Rahmen ab 10. Jänner 2026: sechs Monate sind mit dem 9. Juli 2026 voll. -/
example : arbeitserfolg { musterZeitraum with von := ⟨2020, 1, 1⟩, bis := ⟨2026, 7, 9⟩ } .ja = some .ja := by decide +kernel
example : arbeitserfolg { musterZeitraum with von := ⟨2020, 1, 1⟩, bis := ⟨2026, 7, 8⟩ } .ja = some .nein := by decide +kernel
example : arbeitserfolg { musterZeitraum with von := ⟨2026, 7, 2⟩ } .ja = some .nein := by decide +kernel
example : arbeitserfolg { musterZeitraum with termin := ⟨2028, 1, 1⟩ } .ja = some .offen := by decide +kernel
example : arbeitserfolg { musterZeitraum with antrag := ⟨2022, 12, 31⟩ } .ja = none := by decide +kernel

/-- Ein Erfolg, der nach dem rückwirkenden Termin liegt, zählte früher, seit dem 16. Juli 2026 nicht mehr. -/
theorem sbggvbg_neu_strenger_als_alt :
    arbeitserfolg { von := ⟨2026, 1, 1⟩, bis := ⟨2026, 7, 1⟩, antrag := ⟨2026, 7, 15⟩, termin := ⟨2026, 1, 1⟩ } .ja = some .ja ∧
    arbeitserfolg { von := ⟨2026, 1, 1⟩, bis := ⟨2026, 7, 1⟩, antrag := ⟨2026, 7, 16⟩, termin := ⟨2026, 1, 1⟩ } .ja = some .nein := by
  decide +kernel

/-- Verwendungen und Ausbildungen des § 79 Abs 4. -/
inductive VerwendungD where
  | pflege
  /-- Bis 15. Juli 2026: ‚Helferin oder Helfer‘ im Kinderdienst. -/
  | zusatzkraftKinderdienst
  | alltagsmanagement
  | bibliothek
  | freizeitpaedagogik
  | grundausbildungMittlererDienst
  deriving DecidableEq, Repr

/-- § 79 Abs 4: Kann in der Entlohnungsgruppe d befördert werden? `v`: die vorliegende Verwendung oder Ausbildung samt Kurs bzw.
Erfordernis, `none`: keine.
@key 20000153/p79/abs4 -/
def befoerderbarD (v : Option VerwendungD) : Wertung :=
  match v with
  | none => .nein
  | some _ => .offen

example : befoerderbarD none = .nein := by decide
example : befoerderbarD (some .pflege) = .offen := by decide

/-- § 79 Abs 3: Kann die Beförderung mit Wirkung ab `termin` vorgenommen werden, entschieden am Tag `entscheidung`? `ja` für den
1. Jänner und den 1. Juli, nicht länger als sechs Monate zurück; ein anderer Tag in den letzten sechs Monaten ist `offen` (zwei
Lesarten), ein anderer künftiger oder ein länger zurückliegender Tag `nein`.
@key 20000153/p79/abs3 -/
def terminZulaessig (termin entscheidung : Datum) : Wertung :=
  if Datum.lt (Datum.plusMonate termin 6) entscheidung then .nein
  else if termin.tag = 1 ∧ (termin.monat = 1 ∨ termin.monat = 7) then .ja
  else if Datum.lt termin entscheidung then .offen else .nein

example : terminZulaessig ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = .ja := by decide +kernel
example : terminZulaessig ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = .nein := by decide +kernel
example : terminZulaessig ⟨2027, 7, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : terminZulaessig ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = .nein := by decide +kernel
example : terminZulaessig ⟨2027, 1, 2⟩ ⟨2027, 1, 2⟩ = .nein := by decide +kernel
/- Am 1. Juli mit Wirkung vom 1. April: zwei Lesarten. -/
example : terminZulaessig ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ = .offen := by decide +kernel
example : terminZulaessig ⟨2027, 4, 1⟩ ⟨2027, 10, 1⟩ = .offen := by decide +kernel
example : terminZulaessig ⟨2027, 4, 1⟩ ⟨2027, 10, 2⟩ = .nein := by decide +kernel

/-- § 79 Abs 6: Gibt es die Beförderung? Ohne Voraussetzungen nein, sonst offen (kein Rechtsanspruch).
@key 20000153/p79/abs6 -/
def befoerdert (voraussetzungen : Wertung) : Wertung :=
  match voraussetzungen with
  | .nein => .nein
  | _ => .offen

example : befoerdert .nein = .nein := by decide
example : befoerdert .ja = .offen := by decide

/-- Auf eine Beförderung besteht nie ein Anspruch. -/
theorem nie_anspruch (w : Wertung) : befoerdert w ≠ .ja := by cases w <;> decide

example : befoerdert .ja ≠ .ja := nie_anspruch .ja

/-- § 79 Abs 7: Höchstens so viele Monate zwischen ehestmöglichem und tatsächlichem Termin können berücksichtigt werden.
@key 20000153/p79/abs7 -/
def anrechnungHoechstens (dazwischenMonate : Nat) (letztmoegliche : Bool) : Nat :=
  min dazwischenMonate (if letztmoegliche then 48 else 24)

example : anrechnungHoechstens 30 false = 24 := by decide
example : anrechnungHoechstens 30 true = 30 := by decide
example : anrechnungHoechstens 60 true = 48 := by decide
example : anrechnungHoechstens 5 false = 5 := by decide

/-- § 82: Erfahrungsstufe der Dienstklasse VII, bis zu der die Ergänzungszulage gewährt werden kann. `bda`: Besoldungsdienstalter in
Monaten; `uebernorm`: Voraussetzungen des § 80 Abs 3. `none`: keine.
@key 20000153/p82 -/
def ergaenzungsStufe (bda : Nat) (uebernorm : Bool) : Option Nat :=
  if uebernorm && decide (228 ≤ bda) then some 6
  else if (if uebernorm then 174 else 204) ≤ bda then some 5
  else if (if uebernorm then 114 else 132) ≤ bda then some 3
  else if (if uebernorm then 54 else 60) ≤ bda then some 1
  else none

example : ergaenzungsStufe 59 false = none := by decide
example : ergaenzungsStufe 60 false = some 1 := by decide
example : ergaenzungsStufe 53 true = none := by decide
example : ergaenzungsStufe 54 true = some 1 := by decide
example : ergaenzungsStufe 131 false = some 1 := by decide
example : ergaenzungsStufe 132 false = some 3 := by decide
example : ergaenzungsStufe 113 true = some 1 := by decide
example : ergaenzungsStufe 114 true = some 3 := by decide
example : ergaenzungsStufe 203 false = some 3 := by decide
example : ergaenzungsStufe 204 false = some 5 := by decide
example : ergaenzungsStufe 173 true = some 3 := by decide
example : ergaenzungsStufe 174 true = some 5 := by decide
example : ergaenzungsStufe 227 true = some 5 := by decide
example : ergaenzungsStufe 228 true = some 6 := by decide
example : ergaenzungsStufe 400 false = some 5 := by decide

/-- Wer die Zulage bekommen kann. -/
structure Amtsleitung where
  /-- Amtsleiterin oder Amtsleiter der Entlohnungsgruppe a, auf die § 80 anzuwenden ist. -/
  amtsleitungA : Bool
  /-- Dienstklasse VIII ist erreicht. -/
  dienstklasseAcht : Bool
  bda : Nat
  uebernorm : Bool
  deriving DecidableEq, Repr

/-- § 82: Kann die Ergänzungszulage gewährt werden? `nein`, wenn eine Voraussetzung fehlt, sonst `offen`.
@key 20000153/p82 -/
def zulageMoeglich (a : Amtsleitung) : Wertung :=
  if a.amtsleitungA && !a.dienstklasseAcht && (ergaenzungsStufe a.bda a.uebernorm).isSome then .offen else .nein

example : zulageMoeglich ⟨true, false, 60, false⟩ = .offen := by decide
example : zulageMoeglich ⟨true, false, 59, false⟩ = .nein := by decide
example : zulageMoeglich ⟨true, true, 300, false⟩ = .nein := by decide
example : zulageMoeglich ⟨false, false, 300, false⟩ = .nein := by decide

/-- § 1 Abs 1 Z 2 der Verordnung: Entgelt der Dienstklasse VII in Cent ab 1. Juli 2026, nur die Stufen des § 82. -/
def dkVIICent (stichtag : Datum) (stufe : Nat) : Option Nat :=
  if (gehaltV2Cent stichtag).isNone then none
  else match stufe with
    | 1 => some 526630
    | 3 => some 558160
    | 5 => some 629130
    | 6 => some 664230
    | _ => none

example : dkVIICent ⟨2027, 1, 2⟩ 1 = some 526630 := by decide +kernel
example : dkVIICent ⟨2027, 1, 2⟩ 3 = some 558160 := by decide +kernel
example : dkVIICent ⟨2027, 1, 2⟩ 5 = some 629130 := by decide +kernel
example : dkVIICent ⟨2027, 1, 2⟩ 6 = some 664230 := by decide +kernel
example : dkVIICent ⟨2027, 1, 2⟩ 2 = none := by decide +kernel
example : dkVIICent ⟨2025, 1, 2⟩ 1 = none := by decide +kernel

/-- § 82 mit Schlusssatz: Höhe in Cent, wenn gewährt: Differenz zum Entgeltansatz der Person ohne Zulagen und Nebengebühren. -/
def ergaenzungCent (stichtag : Datum) (a : Amtsleitung) (entgeltCent : Nat) : Option Nat :=
  if zulageMoeglich a = .nein then none
  else (ergaenzungsStufe a.bda a.uebernorm).bind fun s => (dkVIICent stichtag s).map (· - entgeltCent)

example : ergaenzungCent ⟨2027, 1, 2⟩ ⟨true, false, 60, false⟩ 500000 = some 26630 := by decide +kernel
example : ergaenzungCent ⟨2027, 1, 2⟩ ⟨true, false, 60, false⟩ 600000 = some 0 := by decide +kernel
example : ergaenzungCent ⟨2027, 1, 2⟩ ⟨true, false, 59, false⟩ 500000 = none := by decide +kernel

/-- Gruppe und Beginn im Entlohnungsschema HD. -/
inductive HDGruppe where
  /-- p1 bis p3, Dienstverhältnis vor dem 1. Jänner 2008 begonnen. -/
  | p123Alt
  /-- p1 bis p3, Dienstverhältnis ab dem 1. Jänner 2008. -/
  | p123Neu
  /-- p4 und p5. -/
  | p45
  deriving DecidableEq, Repr

/-- § 83: Gruppe nach dem Beginn des Dienstverhältnisses und der Zugehörigkeit zu p4/p5.  `ausPflegehilfe`: aus der Pflegehilfe nach der Anlage (2. Abschnitt, Entlohnungsgruppe p3) überstellt; für sie
sind „die Beförderungsbestimmungen des § 83 Abs 1“ weiter anzuwenden. Das Ergebnis `.p45` heißt dann: Tabelle des Abs 1. -/
def hdGruppe (p4oder5 ausPflegehilfe : Bool) (beginn : Datum) : HDGruppe :=
  if p4oder5 || ausPflegehilfe then .p45 else if Datum.lt beginn ⟨2008, 1, 1⟩ then .p123Alt else .p123Neu

example : hdGruppe false false ⟨2007, 12, 31⟩ = .p123Alt := by decide +kernel
example : hdGruppe false false ⟨2008, 1, 1⟩ = .p123Neu := by decide +kernel
example : hdGruppe true false ⟨2020, 1, 1⟩ = .p45 := by decide +kernel

/-- § 83 Abs 1 und 2: höchste Erfahrungsstufe, in die nach dem Besoldungsdienstalter `bda` (Monate) befördert werden kann.
`none`: noch keine.
@key 20000153/p83/abs1
@key 20000153/p83/abs2 -/
def hdStufe (g : HDGruppe) (bda : Nat) : Option Nat :=
  match g with
  | .p123Neu =>
    if 408 ≤ bda then some 22 else if 336 ≤ bda then some 21 else if 264 ≤ bda then some 20
    else if 192 ≤ bda then some 18 else if 120 ≤ bda then some 15 else if 48 ≤ bda then some 9 else none
  | _ =>
    if 288 ≤ bda then some 19 else if 168 ≤ bda then some 13 else if 144 ≤ bda then some 11
    else if 72 ≤ bda then some 6 else none

example : hdStufe .p45 71 = none := by decide
example : hdStufe .p45 72 = some 6 := by decide
example : hdStufe .p45 144 = some 11 := by decide
example : hdStufe .p123Alt 168 = some 13 := by decide
example : hdStufe .p123Alt 288 = some 19 := by decide
example : hdStufe .p123Alt 287 = some 13 := by decide
example : hdStufe .p123Neu 47 = none := by decide
example : hdStufe .p123Neu 48 = some 9 := by decide
example : hdStufe .p123Neu 120 = some 15 := by decide
example : hdStufe .p123Neu 192 = some 18 := by decide
example : hdStufe .p123Neu 264 = some 20 := by decide
example : hdStufe .p123Neu 336 = some 21 := by decide
example : hdStufe .p123Neu 408 = some 22 := by decide

/- Aus der Pflegehilfe nach p3 überstellt: Die Stufen richten sich weiter nach Abs 1. -/
example : hdStufe (hdGruppe false true ⟨2008, 1, 1⟩) 228 = some 13 := by decide +kernel

/-- Wer ab 2008 in p1 bis p3 begonnen hat, kann schon nach sechs Jahren in eine höhere Stufe befördert werden als wer früher
begonnen hat (Stufe 9 statt 6). -/
theorem hd_neu_hoeher_als_alt : hdStufe .p123Neu 72 = some 9 ∧ hdStufe .p123Alt 72 = some 6 := by decide

/-- § 83 Abs 2 Schlussteil: Monate bis zur nächsten Vorrückung nach der Beförderung gemäß Z `ziffer` (1 bis 5); sonst nicht
geregelt.
@key 20000153/p83/abs2 -/
def vorrueckungNachBefoerderung (ziffer : Nat) : Option Nat :=
  if ziffer = 1 then some 72 else if 2 ≤ ziffer ∧ ziffer ≤ 5 then some 144 else none

example : vorrueckungNachBefoerderung 1 = some 72 := by decide
example : vorrueckungNachBefoerderung 5 = some 144 := by decide
example : vorrueckungNachBefoerderung 6 = none := by decide

end AustrianLawLean.SbgGVBG.Befoerderung
