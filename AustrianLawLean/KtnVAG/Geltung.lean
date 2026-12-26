import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Veranstaltungsgesetz 2010: Geltung, Öffentlichkeit, freie und verbotene Veranstaltungen (§§ 1, 2, 3, 7, 8)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 25. Dezember 2026, Gesetzesnummer 20000230. Dokumentnummern:
§ 1 `LKT40016640` (ab 1. Jänner 2022), § 2 `LKT40011779` (ab 1. November 2017), § 3 `LKT40012731` (ab 1. Dezember 2018),
§ 7 `LKT40011784` (ab 1. November 2017), § 8 `LKT40020972` (ab 11. März 2026). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 2 Abs 2: „Nicht allgemein zugänglich sind Veranstaltungen, die ausschließlich für persönlich geladene Gäste in einem
privaten Haushalt, im Rahmen von Feiern familiären Charakters oder im Rahmen von Betriebsfeiern und dergleichen, stattfinden.“
„Eine Veranstaltung, die von einer Vereinigung für ihre Mitglieder durchgeführt wird, gilt als öffentlich, wenn die
Mitgliedschaft nur zum Zweck der Teilnahme an der Veranstaltung, allenfalls verbunden mit der Leistung eines Beitrages,
erworben wird.“

§ 3 Abs 1 lit c: Veranstaltungen dürfen erfahrungsgemäß Menschen nicht „im Zuge einer Jahresdurchschnittsbetrachtung an über
5 vH der Gesamtjahresstunden unbeschadet der lit. b und d unzumutbar beeinträchtigen“.

§ 7 Abs 2 lit c: freie Veranstaltungen nur „1. in Veranstaltungsstätten, die in Form geschlossener Räumlichkeiten bestehen,
von 6.00 Uhr bis 2.00 Uhr, 2. in sonstigen Veranstaltungsstätten von 6.00 Uhr bis 24.00 Uhr.“

§ 8 Abs 3: „Am 24. Dezember sind Veranstaltungen verboten. Am Karsamstag dürfen Veranstaltungen nicht vor 14 Uhr begonnen
werden.“ § 8 Abs 4: „Am Karfreitag sind Veranstaltungen, die aufgrund ihrer Art und Durchführung geeignet sind, den Charakter
dieses Tages zu stören oder die religiösen Gefühle der Bevölkerung zu verletzen, verboten, sofern deren Durchführung durch
Personen, die weder Besucher noch Teilnehmer noch mit der Durchführung der Veranstaltungen betraut sind, in der
Öffentlichkeit wahrnehmbar ist, insbesondere weil die Veranstaltungen außerhalb von geschlossenen Räumen stattfinden.“

## Geltungsbeginn

§ 8 gilt in dieser Fassung seit 11. März 2026 (LGBl. Nr. 14/2026). Die ältere Fassung enthielt ein ausnahmsloses
Karfreitagsverbot (VwGH 13. 2. 2024, Ra 2024/02/0025), das der VfGH mit Ablauf des 31. Dezember 2025 aufgehoben hat
(11. 12. 2024, G 110/2024). `verbot` sagt für jeden Tag vor dem 11. März 2026 `none`.
§ 1 steht seit 1. Jänner 2022 in dieser Fassung; die Buchstaben a bis q des § 1 Abs 2 standen schon davor im Text (gelesen in
`LKT40011778`). `ausnahme` sagt davor `none`. § 2 Abs 2 und § 7 gelten in dieser Fassung seit 1. November 2017, § 3 seit
1. Dezember 2018; die Funktionen sagen vor diesen Tagen `none`. § 33 (Übergangsbestimmungen zum Gesetz von 1997) ist
gelesen und betrifft Spielapparate, alte Bewilligungen und Verfahren, nicht diese Regeln.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (`ris.py judikatur "VeranstaltungsG Krnt 2010"`, Vwgh und Lvwg): VwGH zwei Rechtssätze zu
einem Beschluss (Ra 2024/02/0025, § 8 Abs 3 und § 33 Abs 7), LVwG keine. Zu §§ 1, 2, 3 und 7 wurde keine Entscheidung
gefunden. Zum VfGH: G 110/2024 und E 3608/2023 betreffen das aufgehobene Karfreitagsverbot.

## Befunde

* **Private Feiern für persönlich Geladene sind nicht öffentlich** (Haushalt, Familien- oder Betriebsfeier,
  `oeffentlich_private_feier_nein`), außer die Mitgliedschaft wird nur zur Teilnahme erworben (`ktn_oeffentlich_scheinverein`).
* **Am 24. Dezember ist jede öffentliche Veranstaltung verboten**, die unter das Gesetz fällt (`heiligabend_verboten`). Der
  Karsamstag erlaubt einen Beginn erst ab 14 Uhr (`karsamstag_grenze`).
* **Der Karfreitag verbietet nicht alles:** Nur was geeignet ist, den Tag zu stören, **und** draußen wahrnehmbar ist
  (`karfreitag_braucht_beides`).
* **Zwischen 2 und 6 Uhr (Saal) oder 24 und 6 Uhr (sonst) braucht es eine Bewilligung** (§ 6 Abs 1 lit j): `frei_zeit_grenzen`.

## Annahmen und Lesarten

1. **Uhrzeiten** sind Minuten ab Mitternacht des Beginntages; nach Mitternacht wird weitergezählt (2 Uhr des Folgetages
   ist 1560). Ein Beginn oder Ende auf der Grenze liegt innerhalb (6.00 bis 2.00 Uhr).
2. **Lesart Sperrzeit:** Eine freie Veranstaltung muss ganz in den Zeitraum passen (Beginn und Ende). § 7 Abs 2 lit c ist
   „unbeschadet des § 8“ gefasst.
3. **5 vH der Jahresstunden:** 5 von 100 Stunden des Kalenderjahres (8760, im Schaltjahr 8784); „an über“ heißt mehr als.
4. **Persönlich geladen:** Die Ausnahme greift nur, wenn **ausschließlich** persönlich geladene Gäste kommen und der Anlass
   (Haushalt, Familienfeier, Betriebsfeier „und dergleichen“) zutrifft.
5. **§ 1 Abs 2 lit b:** Der Vorbehalt „sofern … Bildungszwecken dienen“ wird auch auf Schulveranstaltungen angewandt (Lesart).

## Nicht modelliert

* § 5 (Pflichten). § 17 (Berechtigungsdauer und Erlöschen) steht in `KtnVAG.Betrieb`.
* Eine Veranstaltung über Mitternacht in den 24. Dezember oder Karfreitag: `verbot` beurteilt nur den angegebenen Tag; jeder
  berührte Tag ist eigens zu prüfen.
* § 1 Abs 2 lit a (Bundeskompetenz), lit g (Volksbrauchtum, unbestimmt), lit n: nur als Eingabe in `Ausnahme`.
* § 2 (Begriffe außer Abs 2), § 3 Abs 2, Abs 3 und Abs 4 bis 10, § 7 Abs 3 bis 5, § 8 Abs 1, 2 und 2a (Experimente,
  Spielautomaten).
* § 11, § 14 (Prüfstellen, Parteien), § 18, § 19, § 21, § 23 bis § 29, § 31, § 32; §§ 9, 10, 12, 13, 20 und 22 stehen in `KtnVAG.Betrieb`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 7, 8 Kärntner Veranstaltungsgesetz 2010 | `verbot`, `heiligabend_verboten`, `karfreitag_braucht_beides`, `ausnahme`

namespace AustrianLawLean.KtnVAG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (istKarfreitag)

/-! ## Geltung nach dem Tag -/

/-- Liegt `tag` am oder nach dem Inkrafttreten `inKraft`? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

/-- § 8 in der geltenden Fassung. -/
def inKraft8 : Datum := ⟨2026, 3, 11⟩
/-- § 1 in der geltenden Fassung. -/
def inKraft1 : Datum := ⟨2022, 1, 1⟩
/-- §§ 2 und 7 in der geltenden Fassung. -/
def inKraft2 : Datum := ⟨2017, 11, 1⟩
/-- § 3 in der geltenden Fassung. -/
def inKraft3 : Datum := ⟨2018, 12, 1⟩

/-! ## § 2 Abs 2: öffentlich -/

/-- Tatsachen zur Öffentlichkeit (§ 2 Abs 2). -/
structure Zugang where
  /-- § 2 Abs 2 Satz 1 und 2: allgemein zugänglich, etwa an einem öffentlichen Ort. -/
  allgemeinZugaenglich : Bool
  /-- § 2 Abs 2 Satz 3: ausschließlich persönlich geladene Gäste. -/
  nurPersoenlichGeladene : Bool
  /-- § 2 Abs 2 Satz 3: in einem privaten Haushalt, als Familienfeier, Betriebsfeier „und dergleichen“. -/
  privaterAnlass : Bool
  /-- § 2 Abs 2 Satz 4: Vereinigung, deren Mitgliedschaft nur zum Zweck der Teilnahme erworben wird. -/
  mitgliedschaftNurZurTeilnahme : Bool

/-- § 2 Abs 2: die Veranstaltung ist öffentlich. Der Satz zur Vereinigung geht vor, dann die Ausnahme für persönlich Geladene;
`none` vor dem 1. November 2017. -/
def oeffentlich (z : Zugang) (tag : Datum) : Option Bool :=
  if gilt inKraft2 tag then
    some (z.mitgliedschaftNurZurTeilnahme ||
      (z.allgemeinZugaenglich && !(z.nurPersoenlichGeladene && z.privaterAnlass)))
  else none

/-- § 2 Abs 2 Satz 3: Eine Feier nur für persönlich Geladene aus privatem Anlass ist nicht öffentlich, auch wenn sie an einem
Ort stattfindet, der sonst jedem offensteht (ohne Vereinsmitgliedschaft zur Teilnahme). -/
theorem oeffentlich_private_feier_nein (z : Zugang) (tag : Datum) (h : gilt inKraft2 tag = true)
    (hg : z.nurPersoenlichGeladene = true) (ha : z.privaterAnlass = true) (hv : z.mitgliedschaftNurZurTeilnahme = false) :
    oeffentlich z tag = some false := by
  simp [oeffentlich, h, hg, ha, hv]

/-- § 2 Abs 2 Satz 4: Wird die Mitgliedschaft nur zum Zweck der Teilnahme erworben, ist die Veranstaltung öffentlich, auch wenn
nur Mitglieder kommen. -/
theorem ktn_oeffentlich_scheinverein (z : Zugang) (tag : Datum) (h : gilt inKraft2 tag = true)
    (hv : z.mitgliedschaftNurZurTeilnahme = true) : oeffentlich z tag = some true := by
  simp [oeffentlich, h, hv]

example : oeffentlich ⟨true, true, true, false⟩ ⟨2026, 6, 1⟩ = some false :=
  oeffentlich_private_feier_nein _ _ (by decide) rfl rfl rfl
example : oeffentlich ⟨false, true, true, true⟩ ⟨2026, 6, 1⟩ = some true := ktn_oeffentlich_scheinverein _ _ (by decide) rfl
example : oeffentlich ⟨true, true, false, false⟩ ⟨2026, 6, 1⟩ = some true := by decide
example : oeffentlich ⟨true, false, true, false⟩ ⟨2026, 6, 1⟩ = some true := by decide
example : oeffentlich ⟨false, false, false, false⟩ ⟨2026, 6, 1⟩ = some false := by decide
example : oeffentlich ⟨true, false, false, false⟩ ⟨2017, 10, 31⟩ = none := by decide
example : oeffentlich ⟨true, false, false, false⟩ ⟨2017, 11, 1⟩ = some true := by decide

/-! ## § 1 Abs 2: Ausnahmen vom Gesetz -/

/-- Die Ausnahmen des § 1 Abs 2, mit den Merkmalen, an denen sie hängen. -/
inductive Ausnahme where
  /-- lit a: Zuständigkeit des Bundes (Eingabe). -/
  | bundessache
  /-- lit b: Schulen, Heime, Kindergärten, Volksbildung; „sofern die Veranstaltungen Bildungszwecken dienen“. -/
  | schule (bildungszweck : Bool)
  /-- lit c: Musikautomaten in genehmigten Gastgewerbebetrieben „in dem dafür vorgesehenen und genehmigten Umfang“. -/
  | musikautomat (imGenehmigtenUmfang : Bool)
  /-- lit d: Ausstellung land- und forstwirtschaftlicher Erzeugnisse und Leistungsbewerbe. -/
  | landwirtschaft
  /-- lit e: Tanzunterricht. -/
  | tanzunterricht
  /-- lit f: gewerbsmäßige Wetten. -/
  | wetten
  /-- lit g: Volksbrauchtum. -/
  | volksbrauchtum (imBrauchtumBegruendet : Wertung)
  /-- lit h: ausschließlich auf Straßen mit öffentlichem Verkehr, straßenpolizeilich anzeige- oder bewilligungspflichtig, außer
  wenn Gebäude errichtet werden oder es sich um bewilligungspflichtige Musikdarbietungen handelt. -/
  | strasse (strassenpolizeilich : Bool) (gebaeudeErrichtet : Bool) (bewilligungspflichtigeMusik : Bool)
  /-- lit i: erotische Tanzvorführungen, „soweit darauf das Kärntner Prostitutionsgesetz … anzuwenden ist“. -/
  | erotik (prostitutionsgesetz : Bool)
  /-- lit j: Sportstätten im Freien ohne bauliche oder technische Einrichtungen, „soweit es sich nicht um Veranstaltungen nach
  § 6 Abs. 1 lit. c handelt“. -/
  | natursportstaette (nachLitC : Bool)
  /-- lit k: Schipisten. -/
  | schipiste
  /-- lit l: Spielautomaten, „sofern es sich nicht um pratermäßige Veranstaltungen oder Veranstaltungen im Tourneebetrieb
  handelt“. -/
  | spielautomat (pratermaessigOderTournee : Bool)
  /-- lit m und n: Geldspielapparate, Glücksspielautomaten, Glücksspiele. -/
  | gluecksspiel
  /-- lit o und p: Spielplätze, Museen, Archive. -/
  | spielplatzOderMuseum
  /-- lit q: Gastgewerbebetriebstätten, „soweit die in diesen stattfindenden Veranstaltungen vom Umfang der erteilten
  gewerberechtlichen Betriebsanlagengenehmigung umfasst sind“. -/
  | gastgewerbe (vomGenehmigungsumfangErfasst : Bool)

/-- § 1 Abs 2: greift die Ausnahme (dann gilt das Gesetz nicht)? `none` vor dem 1. Jänner 2022. -/
def ausnahme (a : Ausnahme) (tag : Datum) : Option Wertung :=
  if gilt inKraft1 tag then
    some (match a with
    | .bundessache => .ja
    | .schule b => Wertung.ofBool b
    | .musikautomat u => Wertung.ofBool u
    | .landwirtschaft => .ja
    | .tanzunterricht => .ja
    | .wetten => .ja
    | .volksbrauchtum w => w
    | .strasse s g m => Wertung.ofBool (s && !g && !m)
    | .erotik p => Wertung.ofBool p
    | .natursportstaette c => Wertung.ofBool (!c)
    | .schipiste => .ja
    | .spielautomat p => Wertung.ofBool (!p)
    | .gluecksspiel => .ja
    | .spielplatzOderMuseum => .ja
    | .gastgewerbe u => Wertung.ofBool u)
  else none

/-- § 1 Abs 2 lit h: Errichtet der Veranstalter dafür Gebäude, hebt das die Straßenausnahme auf, auch wenn die
Straßenpolizei anzeigepflichtig ist. -/
theorem strasse_mit_gebaeude_gilt (s m : Bool) (tag : Datum) (h : gilt inKraft1 tag = true) :
    ausnahme (.strasse s true m) tag = some .nein := by
  simp [ausnahme, h, Wertung.ofBool]

/-- § 1 Abs 2 lit h und lit q: Beide Ausnahmen hängen an einem Merkmal, ohne das das Gesetz gilt. -/
theorem ktn_ausnahme_beispiele :
    ausnahme (.strasse true false false) ⟨2026, 6, 1⟩ = some .ja ∧
      ausnahme (.strasse false false false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.strasse true false true) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.gastgewerbe false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.gastgewerbe true) ⟨2026, 6, 1⟩ = some .ja ∧
      ausnahme (.schule false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.spielautomat true) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.spielautomat false) ⟨2026, 6, 1⟩ = some .ja ∧
      ausnahme (.natursportstaette true) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.erotik false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.musikautomat false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.volksbrauchtum .offen) ⟨2026, 6, 1⟩ = some .offen ∧
      ausnahme .schipiste ⟨2021, 12, 31⟩ = none ∧
      ausnahme .schipiste ⟨2022, 1, 1⟩ = some .ja := by
  decide

example : ausnahme .bundessache ⟨2026, 1, 1⟩ = some .ja := by decide
example : ausnahme .landwirtschaft ⟨2026, 1, 1⟩ = some .ja := by decide
example : ausnahme .tanzunterricht ⟨2026, 1, 1⟩ = some .ja := by decide
example : ausnahme .wetten ⟨2026, 1, 1⟩ = some .ja := by decide
example : ausnahme .gluecksspiel ⟨2026, 1, 1⟩ = some .ja := by decide
example : ausnahme .spielplatzOderMuseum ⟨2026, 1, 1⟩ = some .ja := by decide

/-! ## § 3 Abs 1 lit c: Belastung über 5 vH der Jahresstunden -/

/-- Stunden des Kalenderjahres. -/
def jahresstunden (jahr : Nat) : Nat := 24 * (if Datum.schaltjahr jahr then 366 else 365)

/-- § 3 Abs 1 lit c: Die Beeinträchtigung an `stunden` Stunden des Kalenderjahres überschreitet 5 vH der Gesamtjahresstunden
(„an über 5 vH“); `none` für Kalenderjahre vor 2019 (§ 3 gilt in dieser Fassung erst ab 1. Dezember 2018). Ob die Beeinträchtigung unzumutbar ist, ist Eingabe (§ 2 Abs 11). -/
def ueber5vH (stunden jahr : Nat) : Option Bool :=
  if gilt inKraft3 ⟨jahr, 1, 1⟩ then some (decide (jahresstunden jahr * 5 < stunden * 100)) else none

/-- § 3 Abs 1 lit c, Grenze: 2027 (8760 Stunden) sind 438 Stunden genau 5 vH (nicht darüber), 439 darüber; im Schaltjahr 2028
(8784 Stunden) sind 439 Stunden noch nicht darüber, 440 schon. -/
theorem fuenf_prozent_grenze :
    ueber5vH 438 2027 = some false ∧ ueber5vH 439 2027 = some true ∧
      ueber5vH 439 2028 = some false ∧ ueber5vH 440 2028 = some true := by
  decide +kernel

example : ueber5vH 0 2027 = some false := by decide +kernel
example : ueber5vH 9000 2017 = none := by decide +kernel

/-! ## § 7 Abs 2 lit c: Zeitraum freier Veranstaltungen -/

/-- § 7 Abs 2 lit c: Passt die Veranstaltung (Beginn und Ende in Minuten ab Mitternacht des Beginntages) in den Zeitraum
freier Veranstaltungen? Saal: 6.00 bis 2.00 Uhr; sonst 6.00 bis 24.00 Uhr. `none` vor dem 1. November 2017. Außerhalb
braucht es eine Bewilligung (§ 6 Abs 1 lit j). -/
def imFreiZeitraum (geschlossen : Bool) (beginnMin endeMin : Nat) (tag : Datum) : Option Bool :=
  if gilt inKraft2 tag then
    -- Im Saal gehört eine Uhrzeit vor 6 Uhr zum Zeitraum, der am Vortag begonnen hat.
    let v := if geschlossen && decide (beginnMin < 360) then 1440 else 0
    some (decide (360 ≤ beginnMin + v ∧ beginnMin ≤ endeMin ∧ endeMin + v ≤ (if geschlossen then 1560 else 1440)))
  else none

/-- § 7 Abs 2 lit c Z 1: 0.30 bis 1.30 Uhr liegt im Saal innerhalb von 6 bis 2 Uhr, im Freien nicht; 1.30 bis 2.30 Uhr auch im
Saal nicht. -/
theorem frei_nach_mitternacht :
    imFreiZeitraum true 30 90 ⟨2026, 6, 1⟩ = some true ∧ imFreiZeitraum false 30 90 ⟨2026, 6, 1⟩ = some false ∧
      imFreiZeitraum true 90 150 ⟨2026, 6, 1⟩ = some false ∧ imFreiZeitraum true 300 420 ⟨2026, 6, 1⟩ = some false := by
  decide

/-- § 7 Abs 2 lit c, beide Grenzen: im Saal von 6.00 (360) bis 2.00 Uhr (1560), sonst bis 24.00 Uhr (1440). -/
theorem frei_zeit_grenzen :
    imFreiZeitraum true 360 1560 ⟨2026, 6, 1⟩ = some true ∧ imFreiZeitraum true 360 1561 ⟨2026, 6, 1⟩ = some false ∧
      imFreiZeitraum true 359 1200 ⟨2026, 6, 1⟩ = some false ∧ imFreiZeitraum false 360 1440 ⟨2026, 6, 1⟩ = some true ∧
      imFreiZeitraum false 360 1441 ⟨2026, 6, 1⟩ = some false := by
  decide

/-- § 7 Abs 2 lit c: Was im Freien in den Zeitraum passt, passt auch im Saal. -/
theorem frei_saal_weiter (b e : Nat) (tag : Datum) :
    imFreiZeitraum false b e tag = some true → imFreiZeitraum true b e tag = some true := by
  unfold imFreiZeitraum
  by_cases h : gilt inKraft2 tag = true
  · simp [h]
    intro h1 h2 h3
    split <;> omega
  · simp [h]

example : imFreiZeitraum true 600 1200 ⟨2026, 6, 1⟩ = some true := frei_saal_weiter _ _ _ (by decide)
example : imFreiZeitraum false 1200 1100 ⟨2026, 6, 1⟩ = some false := by decide
example : imFreiZeitraum true 600 700 ⟨2017, 10, 31⟩ = none := by decide

/-! ## § 8 Abs 3 und 4: verbotene Tage -/

/-- Ergebnis des § 8 Abs 3 und 4 für einen Tag. -/
inductive Tagesverbot where
  /-- § 8 Abs 3 Satz 1: 24. Dezember. -/
  | verbotenHeiligabend
  /-- § 8 Abs 3 Satz 2: Beginn vor 14 Uhr am Karsamstag. -/
  | verbotenKarsamstagVorVierzehn
  /-- § 8 Abs 4: Karfreitag, geeignet und draußen wahrnehmbar. -/
  | verbotenKarfreitag
  /-- § 8 Abs 4: hängt an der offenen Wertung. -/
  | offenKarfreitag
  /-- § 8 Abs 3 und 4 verbieten nicht (andere Verbote, etwa Abs 1, bleiben). -/
  | keinTagesverbot
  deriving DecidableEq, Repr

/-- Tatsachen eines Termins. -/
structure Termin where
  tag : Datum
  /-- § 8 Abs 3: Beginn in Minuten ab Mitternacht. -/
  beginnMin : Nat
  /-- § 8 Abs 4: nach Art und Durchführung geeignet, den Charakter zu stören oder religiöse Gefühle zu verletzen. -/
  geeignet : Wertung
  /-- § 8 Abs 4: für Unbeteiligte in der Öffentlichkeit wahrnehmbar, insbesondere außerhalb geschlossener Räume. -/
  wahrnehmbar : Wertung

/-- Karsamstag ist der Tag nach dem Karfreitag. -/
def istKarsamstag (d : Datum) : Bool := decide (0 < d.toTag) && istKarfreitag (d.toTag - 1)

/-- § 8 Abs 3 und 4: `none` vor dem 11. März 2026. -/
def verbot (t : Termin) : Option Tagesverbot :=
  if gilt inKraft8 t.tag then
    some (if t.tag.monat = 12 ∧ t.tag.tag = 24 then .verbotenHeiligabend
      else if istKarsamstag t.tag && decide (t.beginnMin < 840) then .verbotenKarsamstagVorVierzehn
      else if istKarfreitag t.tag.toTag then
        match Wertung.und t.geeignet t.wahrnehmbar with
        | .ja => .verbotenKarfreitag
        | .offen => .offenKarfreitag
        | .nein => .keinTagesverbot
      else .keinTagesverbot)
  else none

/-- § 8 Abs 3 Satz 1: Am 24. Dezember ist jede Veranstaltung verboten, gleich welche Art, Uhrzeit und Wahrnehmbarkeit. -/
theorem heiligabend_verboten (jahr : Nat) (b : Nat) (g w : Wertung) (h : gilt inKraft8 ⟨jahr, 12, 24⟩ = true) :
    verbot ⟨⟨jahr, 12, 24⟩, b, g, w⟩ = some .verbotenHeiligabend := by
  simp [verbot, h]

example : verbot ⟨⟨2026, 12, 24⟩, 1200, .nein, .nein⟩ = some .verbotenHeiligabend :=
  heiligabend_verboten 2026 _ _ _ (by decide)

/-- § 8 Abs 3 Satz 2: Der Karsamstag 2027 ist der 27. März. Beginn um 13.59 Uhr: verboten; um 14.00 Uhr: nicht. -/
theorem karsamstag_grenze :
    verbot ⟨⟨2027, 3, 27⟩, 839, .ja, .ja⟩ = some .verbotenKarsamstagVorVierzehn ∧
      verbot ⟨⟨2027, 3, 27⟩, 840, .ja, .ja⟩ = some .keinTagesverbot := by
  decide +kernel

/-- § 8 Abs 4: Am Karfreitag (26. März 2027) braucht das Verbot **beides**, Eignung zur Störung und Wahrnehmbarkeit für
Unbeteiligte; steht eines davon mit `nein` fest, verbietet der Tag nicht. -/
theorem karfreitag_braucht_beides :
    verbot ⟨⟨2027, 3, 26⟩, 600, .ja, .ja⟩ = some .verbotenKarfreitag ∧
      verbot ⟨⟨2027, 3, 26⟩, 600, .ja, .nein⟩ = some .keinTagesverbot ∧
      verbot ⟨⟨2027, 3, 26⟩, 600, .nein, .ja⟩ = some .keinTagesverbot ∧
      verbot ⟨⟨2027, 3, 26⟩, 600, .ja, .offen⟩ = some .offenKarfreitag ∧
      verbot ⟨⟨2027, 3, 26⟩, 600, .nein, .offen⟩ = some .keinTagesverbot := by
  decide +kernel

/-- § 8: vor dem 11. März 2026 sagt das Modell nichts (am 24. Dezember 2025 gab es eine andere Fassung). -/
theorem verbot_vor_novelle :
    verbot ⟨⟨2025, 12, 24⟩, 600, .nein, .nein⟩ = none ∧ verbot ⟨⟨2026, 3, 10⟩, 600, .ja, .ja⟩ = none ∧
      verbot ⟨⟨2026, 3, 11⟩, 600, .ja, .ja⟩ = some .keinTagesverbot := by
  decide +kernel

end AustrianLawLean.KtnVAG.Geltung
