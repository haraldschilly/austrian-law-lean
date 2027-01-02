import AustrianLawLean.GehG.LehrpersonenGehalt
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.VBG.VertragsassistentenEntgelt

/-!
# GehG 1956 §§ 62 bis 63e, 65, 66: Abgeltungen und Schulqualitätsmanagement

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 62 (`NOR40274393`),
§ 63 (`NOR40274394`), § 63a (`NOR40172406`), § 63b (`NOR40274395`), § 63c (`NOR40168449`), § 63d (`NOR40274396`), § 63e (`NOR40274397`),
§ 65 (`NOR40274398`), § 66 (`NOR40274399`).

Zitate:
* **§ 62 Abs 1 Satz 2 GehG:** „Die genannten Vergütungen gebühren grundsätzlich für eine maximale Höchstgesamtdauer der schulpraktischen Ausbildung
  von 150 Stunden.“
* **§ 63b Abs 1 Schlussteil GehG (Auszug):** „Wird eine abschließende Arbeit durch mehrere Lehrpersonen betreut, ist die Abgeltung durch die Anzahl der
  beteiligten Lehrpersonen zu teilen.“
* **§ 65 Abs 6 GehG (Auszug):** „13,65% des Fixgehaltes gelten als Abgeltung für zeitliche Mehrleistungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Bundesbeamtinnen und Bundesbeamte im Lehrberuf (§§ 62 bis 63e) und im Schulqualitätsmanagement (§§ 65, 66). Vertragslehrpersonen:
die Abgeltungen nach § 47a, § 47b VBG in `VBG.LehrpersonenEntgelt` (§ 47b Abs 2 ersetzt die Beträge des § 63b Abs 4 und 8). Beträge in Cent. Der
Referenzbetrag nach § 3 Abs 4 wird aus dem Gehalt A 2 Stufe 8 gerechnet (`GehG.Gehaltsschema.referenzbetrag`).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, VwGH, nur Rechtssätze): „GehG 1956 §63a“ (0), „GehG 1956 §63b“ (10, nicht ausgewertet), „GehG 1956
§65“ (1), „GehG 1956 §66“ (1). Die Rechtssätze zu § 65 und § 66 betreffen frühere Fassungen und sind nicht angewandt. Justiz und VfGH nicht
abgefragt.

## Spannungen

Keine gefunden.

## Befunde

* Das Fixgehalt des Schulqualitätsmanagements gilt alle Mehrleistungen ab; 13,65 % davon gelten als zeitliche Mehrleistungen
  (`gehg_sqm_fixgehalt_deckt_mehrleistungen`).

## Annahmen

* Anteile und Promillesätze sind ab- und aufgerundet ausgegeben.
* § 63b Abs 8: Die Erhöhung je Kandidatin oder Kandidat zählt einmal je Klasse. Nach einer anderen Lesart erhöht sie den Betrag jeder
  Monatswochenstunde, weil Abs 4 die Abgeltung „für jede Monatswochenstunde“ nennt; der Text entscheidet das nicht.
* § 65 Abs 5: Übersteigen die Zeiten fünf Jahre und stammt nur ein Teil aus der Schulleitung in L 1, werden diese zuerst angerechnet (günstigste
  Lesart); die Reihenfolge nennt der Text nicht.
* § 65 Abs 4 und 5: Die angerechneten Zeiten zählen für die Fixgehaltsstufe 2 und verlängern die Verweildauer dort um dieselbe Zeit; gerechnet in
  Monaten. Die Wirksamkeitstermine nach § 8 Abs 3 und die Hemmung nach § 10 sind Sache der aufrufenden Stelle (`GehG.Einstufung`).

## Nicht modelliert

* § 63b Abs 3 Satz 2 und 3 geben nur die Höchstzahl der Arbeitsgruppen und Einheiten; ob eine Lehrperson mit ihrer Abhaltung betraut ist, ist
  Eingabe. § 63c: Die Anordnung der individuellen Lernbegleitung durch die Schulleitung ist Eingabe.
* § 65 Abs 3 Satz 3 (Verweis auf §§ 8 Abs 3 und 10): `GehG.Einstufung`.

@nicht-modelliert p65/abs3/satz3: Verweis auf §§ 8 Abs 3 und 10 (Vorrückungstermine und Hemmung); die Fixgehaltsstufe rechnet ohne sie, eine Hemmung muss die aufrufende Stelle von den Monaten abziehen
@nicht-modelliert p65/abs6/satz3: Vermerk, dass Abs 7 außer Kraft ist
@nicht-modelliert p66/abs3/satz2: Vermerk, dass Abs 4 außer Kraft ist

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 307 Mutanten, 262 gültig, 254 getötet, 8 überlebt. Die Überlebenden sind durch zusätzliche Beispiele
getötet (Nachprüfung der betroffenen Definitionen ohne Überlebende).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 63e, 65, 66 GehG 1956 | `gehg_sqm_fixgehalt_deckt_mehrleistungen`, `gehg_referenzbetrag_2026_abgeltungen`

namespace AustrianLawLean.GehG.LehrerVerguetungen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)
open AustrianLawLean.GehG.LehrpersonenGehalt (gehalt)

/-! ## § 62 Schulpraktische Ausbildung, § 63 Mentorinnen und Mentoren -/

/-- § 62 Abs 2: Stundensatz nach der Zahl der Studierenden: 15,80 €, 23,20 €, 30,40 €, ab vier 34,60 €. `none`: keine Studierenden.
    @key p62/abs2/satz1 -/
def stundensatz : Nat → Option Nat
  | 0 => none | 1 => some 1580 | 2 => some 2320 | 3 => some 3040 | _ => some 3460

/-- § 62 Abs 1 bis 3: Vergütbare Stunden je Ausbildung: höchstens 150 (Wirtschaftspädagogik 180), die begleitenden Reflexionseinheiten (`reflexion`)
    angerechnet; ‚grundsätzlich‘: darüber ist offen (`none`). Nur für L-1-Lehrpersonen.
    @key p62/abs1 @key p62/abs3 -/
def verguetbareStunden (l1 wirtschaftspaedagogik : Bool) (stunden reflexion : Nat) : Option Nat :=
  if !l1 then none
  else
    let max := if wirtschaftspaedagogik then 180 else 150
    if max < stunden + reflexion then none else some (stunden + reflexion)

example : stundensatz 1 = some 1580 ∧ stundensatz 2 = some 2320 ∧ stundensatz 3 = some 3040 ∧ stundensatz 4 = some 3460 ∧
    stundensatz 7 = some 3460 ∧ stundensatz 0 = none := by decide

example : verguetbareStunden true false 140 10 = some 150 ∧ verguetbareStunden true false 141 10 = none ∧ verguetbareStunden true true 170 10 = some 180 ∧
    verguetbareStunden true true 171 10 = none ∧ verguetbareStunden false false 10 0 = none := by decide

/-- § 62 Abs 2 Satz 2 und 5: Vergütung: Satz (maßgebend sind die Studierenden, die mindestens während des ersten Viertels der Phase teilnehmen) mal
    die Stunden, die nicht schon die Universität abgilt.
    @key p62/abs2/satz2 @key p62/abs5 -/
def praxisVerguetung (studierendeImErstenViertel stunden universitaetAbgegolten : Nat) : Option Nat :=
  (stundensatz studierendeImErstenViertel).map (· * (stunden - universitaetAbgegolten))

example : praxisVerguetung 2 30 10 = some 46400 ∧ praxisVerguetung 5 10 0 = some 34600 ∧ praxisVerguetung 2 10 30 = some 0 ∧ praxisVerguetung 0 10 0 = none := by
  decide

/-- § 62 Abs 4 und 6: semesterweise im Nachhinein abzurechnen; mit den Vergütungen sind sämtliche Tätigkeiten der Betreuung abgegolten.
    @key p62/abs4 @key p62/abs6 -/
def zusaetzlicherAnspruchBetreuung (nurBetreuungImRahmenDerAusbildung : Bool) : Wertung :=
  if nurBetreuungImRahmenDerAusbildung then .nein else .offen

example : zusaetzlicherAnspruchBetreuung true = .nein ∧ zusaetzlicherAnspruchBetreuung false = .offen := by decide

/-- § 63 Abs 1 und 2: Monatliche Vergütung der Mentorin oder des Mentors für die Betreuung von ein bis drei Vertragslehrpersonen in der
    Induktionsphase: 157,40 €, 210,70 €, 263,00 €. `none`: nicht betraut, keine oder mehr als drei.
    @key p63/abs1 @key p63/abs2 -/
def mentorVerguetung (betraut : Bool) : Nat → Option Nat
  | 1 => if betraut then some 15740 else none
  | 2 => if betraut then some 21070 else none
  | 3 => if betraut then some 26300 else none
  | _ => none

example : mentorVerguetung true 1 = some 15740 ∧ mentorVerguetung true 2 = some 21070 ∧ mentorVerguetung true 3 = some 26300 ∧
    mentorVerguetung true 0 = none ∧ mentorVerguetung true 4 = none ∧ mentorVerguetung false 1 = none ∧ mentorVerguetung false 3 = none ∧
    mentorVerguetung false 2 = none := by decide

/-! ## § 63a Mehrtägige Schulveranstaltungen -/

/-- § 63a: Promillesatz je Tag: L PH und L 1 12,1, L 2 9,8, L 3 6,3 (in Zehntel). -/
def promilleZehntel : LGruppe → Nat
  | .lph | .l1 => 121
  | .l2a1 | .l2a2 | .l2b1 => 98
  | .l3 => 63

/-- § 63a: Abgeltung für mindestens zweitägige Schulveranstaltungen mit Nächtigung bei pädagogisch-inhaltlicher Betreuung einer Gruppe: je Tag der
    Promillesatz des Gehalts L 1 Stufe 8.
    @key p63a/t1 -/
def schulveranstaltung (g : LGruppe) (tage : Nat) (naechtigung betreuung : Bool) : Option (Nat × Nat) :=
  if !(naechtigung && betreuung) || tage < 2 then none
  else (gehalt .l1 8).map (fun b => abUndAuf (b * promilleZehntel g * tage) 10000)

example : schulveranstaltung .l1 2 true true = some (12175, 12176) ∧ schulveranstaltung .lph 2 true true = some (12175, 12176) ∧
    schulveranstaltung .l2a1 2 true true = some (9860, 9861) ∧ schulveranstaltung .l3 3 true true = some (9508, 9509) ∧
    schulveranstaltung .l1 1 true true = none ∧ schulveranstaltung .l1 2 false true = none ∧ schulveranstaltung .l1 2 true false = none := by decide

/-! ## § 63b Abschließende Prüfungen, § 63c Lernbegleitung -/

/-- Referenzbetrag (§ 3 Abs 4) ab 1. Juli 2026, aus dem Gehalt A 2 Stufe 8. -/
def referenzbetrag2026 : Option Nat := (Gehaltsschema.gehalt .a2 8).map Gehaltsschema.referenzbetrag

theorem gehg_referenzbetrag_2026_abgeltungen : referenzbetrag2026 = some 352235 := by decide

/-- § 63b Abs 1 und 2 Satz 1 bis 5: Betreuung einer abschließenden Arbeit: 7,73 % (Abschlussarbeit) oder 9,82 % (vorwissenschaftliche oder
    Diplomarbeit) des Referenzbetrags (Gehaltsansatz September des Beginnjahres), durch die beteiligten Lehrpersonen geteilt; bei Betreuungswechsel
    je erfasstem Kalendermonat der Betreuungsphase (September bis April) ein Achtel. `restmonate`: Monate, die der letzte Betreuer nach einem
    verkürzten letzten Schuljahr zusätzlich erhält.
    @key p63b/abs1 @key p63b/abs2/satz1 @key p63b/abs2/satz2 @key p63b/abs2/satz3 @key p63b/abs2/satz4 -/
def abschlussarbeit (referenzbetrag : Nat) (vwaOderDiplom : Bool) (lehrpersonen monate restmonate : Nat) : Option (Nat × Nat) :=
  if lehrpersonen = 0 then none
  else some (abUndAuf (referenzbetrag * (if vwaOderDiplom then 982 else 773) * min (monate + restmonate) 8) (10000 * lehrpersonen * 8))

example : abschlussarbeit 352235 false 1 8 0 = some (27227, 27228) ∧ abschlussarbeit 352235 true 1 8 0 = some (34589, 34590) ∧
    abschlussarbeit 352235 true 2 8 0 = some (17294, 17295) ∧ abschlussarbeit 352235 true 1 4 0 = some (17294, 17295) ∧
    abschlussarbeit 352235 true 1 6 2 = some (34589, 34590) ∧ abschlussarbeit 352235 true 1 9 0 = some (34589, 34590) ∧
    abschlussarbeit 352235 true 0 8 0 = none := by decide

/-- § 63b Abs 2 Satz 6: Bricht die Schülerin oder der Schüler ab, gebührt die anteilige Abgeltung für die Monate bis zum Abbruch; im Abbruchsmonat
    aliquot (`tageImAbbruchsmonat / tageDesMonats`), je Monat ein Achtel von `voll`.
    @key p63b/abs2/satz5 @key p63b/abs2/satz6 -/
def abbruch (voll volleMonate tageImAbbruchsmonat tageDesMonats : Nat) : Option (Nat × Nat) :=
  if tageDesMonats = 0 || tageDesMonats < tageImAbbruchsmonat || 8 < volleMonate || (volleMonate = 8 && 0 < tageImAbbruchsmonat) then none
  else some (abUndAuf (voll * (volleMonate * tageDesMonats + tageImAbbruchsmonat)) (8 * tageDesMonats))

example : abbruch 24000 2 15 30 = some (7500, 7500) ∧ abbruch 24000 8 0 30 = some (24000, 24000) ∧ abbruch 24000 9 0 30 = none ∧
    abbruch 24000 2 31 30 = none ∧ abbruch 24000 0 0 0 = none ∧ abbruch 10000 0 10 31 = some (403, 404) ∧
    abbruch 24000 8 1 30 = none ∧ abbruch 24000 2 30 30 = some (9000, 9000) ∧ abbruch 24000 0 1 1 = some (3000, 3000) ∧
    abbruch 24000 7 30 30 = some (24000, 24000) := by decide

/-- § 63b Abs 3: je gehaltener Unterrichtseinheit in Arbeitsgruppen zur Vorbereitung auf die mündliche Prüfung 2,5 % des Referenzbetrags.
    @key p63b/abs3/satz1 -/
def arbeitsgruppe (referenzbetrag einheiten : Nat) : Nat × Nat := abUndAuf (referenzbetrag * 25 * einheiten) 1000

/-- § 63b Abs 3 Satz 2 und 3: Höchstzahl der Arbeitsgruppen je Prüfungsgebiet: Kandidatinnen und Kandidaten durch 20, aufgerundet; je Gruppe bis
    zu vier Einheiten.
    @key p63b/abs3/satz2 @key p63b/abs3/satz3 -/
def hoechstGruppen (kandidaten : Nat) : Nat := (kandidaten + 19) / 20

example : arbeitsgruppe 352235 4 = (35223, 35224) ∧ hoechstGruppen 20 = 1 ∧ hoechstGruppen 21 = 2 ∧ hoechstGruppen 0 = 0 := by decide

/-- § 63b Abs 4 bis 8: Vorbereitung auf die mündliche Prüfung nach der Klausur an Schulen für Berufstätige: je Monatswochenstunde (Hundertstel)
    301,90 € (L PH, L 1) oder 263,00 € (andere), unter einer Stunde anteilig, dazu je Kandidatin 39,20 € oder 34,60 €, unter
    einer Stunde ebenso anteilig (Abs 8 letzter Satz). Eine gemeinsam
    unterrichtete Gruppe aus mehreren Klassen zählt als eine Klasse; mehrere Termine: nur einmal.
    @key p63b/abs4 @key p63b/abs8 -/
def muendlichVorbereitung (g : LGruppe) (monatswochenstundenHundertstel kandidaten : Nat) : Nat × Nat :=
  let hoch := g = .l1 || g = .lph
  let satz := if hoch then 30190 else 26300
  let zuschlag := if hoch then 3920 else 3460
  abUndAuf (satz * monatswochenstundenHundertstel + zuschlag * kandidaten * min monatswochenstundenHundertstel 100) 100

example : muendlichVorbereitung .l1 100 0 = (30190, 30190) ∧ muendlichVorbereitung .lph 50 3 = (20975, 20975) ∧
    muendlichVorbereitung .l2a1 100 2 = (33220, 33220) ∧ muendlichVorbereitung .l3 25 0 = (6575, 6575) ∧
    muendlichVorbereitung .l1 200 2 = (68220, 68220) ∧ muendlichVorbereitung .l1 0 5 = (0, 0) := by decide

/-- § 63b Abs 5: War der Gegenstand in der maßgebenden Klasse nicht stundenplanmäßig, zählen die Monatswochenstunden des letzten Unterrichts.
    @key p63b/abs5 -/
def massgeblicheStunden (inMassgebenderKlasse zuletzt : Nat) : Nat := if inMassgebenderKlasse = 0 then zuletzt else inMassgebenderKlasse

/-- § 63b Abs 6 und 7: Abgeltungen je Klasse: gemeinsam unterrichtete Gruppen aus mehreren Klassen zählen als eine, bei mehreren Prüfungsterminen
    nur ein Termin.
    @key p63b/abs6 @key p63b/abs7 -/
def zaehlendeKlassen (einzelklassen gemeinsameGruppen : Nat) : Nat := einzelklassen + gemeinsameGruppen

def zaehlendeTermine (termine : Nat) : Nat := min termine 1

example : massgeblicheStunden 0 200 = 200 ∧ massgeblicheStunden 300 200 = 300 ∧ zaehlendeKlassen 2 1 = 3 ∧ zaehlendeTermine 3 = 1 ∧
    zaehlendeTermine 0 = 0 := by decide

/-- § 63c: Individuelle Lernbegleitung auf Anordnung der Schulleitung (§§ 55c, 78c SchUG): je gehaltener Stunde 1,5 % des Referenzbetrags.
    @key p63c/t1 -/
def lernbegleitung (angeordnet : Bool) (referenzbetrag stunden : Nat) : Option (Nat × Nat) :=
  if angeordnet then some (abUndAuf (referenzbetrag * 15 * stunden) 1000) else none

example : lernbegleitung true 352235 1 = some (5283, 5284) ∧ lernbegleitung true 352235 10 = some (52835, 52836) ∧
    lernbegleitung false 352235 1 = none := by decide

/-! ## § 63d Sommerschule, § 63e Deutschförderklassen -/

/-- § 63d Abs 1: je gehaltener Unterrichtsstunde in der Sommerschule 62,70 €, ohne Sonderzahlung.
    @key p63d/abs1 -/
def sommerschulStunden (stunden : Nat) : Nat := 6270 * stunden

/-- § 63d Abs 2 bis 4: Leitung der Sommerschule (auch die anstelle der Schulleitung leitende Lehrperson): 751,40 € bis vier Gruppen, 1 002,00 € bei
    fünf bis elf, 1 252,40 € darüber; voll bei zehn Tagen, darunter anteilig, mehr als zehn Tage erhöhen nicht.
    @key p63d/abs2 @key p63d/abs3 @key p63d/abs4 -/
def sommerschulLeitung (leitetSchulleitungOderAnstelle : Bool) (gruppen tage : Nat) : Option (Nat × Nat) :=
  if !leitetSchulleitungOderAnstelle || gruppen = 0 then none
  else
    let voll := if gruppen ≤ 4 then 75140 else if gruppen ≤ 11 then 100200 else 125240
    some (abUndAuf (voll * min tage 10) 10)

example : sommerschulStunden 20 = 125400 ∧ sommerschulLeitung true 4 10 = some (75140, 75140) ∧ sommerschulLeitung true 5 10 = some (100200, 100200) ∧
    sommerschulLeitung true 11 10 = some (100200, 100200) ∧ sommerschulLeitung true 12 10 = some (125240, 125240) ∧
    sommerschulLeitung true 4 5 = some (37570, 37570) ∧ sommerschulLeitung true 4 3 = some (22542, 22542) ∧
    sommerschulLeitung true 4 14 = some (75140, 75140) ∧ sommerschulLeitung false 4 10 = none ∧ sommerschulLeitung true 0 10 = none := by decide

/-- § 63e: Koordination je Deutschförderklasse der Primarstufe, September bis Juni: 80,20 € an die beauftragte Lehrperson.
    @key p63e/t1 -/
def deutschfoerderKoordination (beauftragt primarstufe : Bool) (monat klassen : Nat) : Option Nat :=
  if beauftragt && primarstufe && decide (9 ≤ monat ∨ monat ≤ 6) && decide (1 ≤ monat ∧ monat ≤ 12) && decide (1 ≤ klassen)
  then some (8020 * klassen) else none

example : deutschfoerderKoordination true true 9 1 = some 8020 ∧ deutschfoerderKoordination true true 6 2 = some 16040 ∧
    deutschfoerderKoordination true true 7 1 = none ∧ deutschfoerderKoordination true true 8 1 = none ∧
    deutschfoerderKoordination true true 13 1 = none ∧ deutschfoerderKoordination true true 0 1 = none ∧
    deutschfoerderKoordination true true 9 0 = none ∧ deutschfoerderKoordination false true 9 1 = none ∧
    deutschfoerderKoordination true false 9 1 = none ∧ deutschfoerderKoordination true true 1 1 = some 8020 ∧
    deutschfoerderKoordination true true 12 1 = some 8020 := by decide

/-! ## § 65 Fixgehalt und § 66 Dienstzulage im Schulqualitätsmanagement -/

/-- § 65 Abs 1: Fixgehalt in Cent je Fixgehaltsstufe.
    @key p65/abs1 -/
def fixgehalt : Nat → Option Nat
  | 1 => some 727490 | 2 => some 818930 | 3 => some 896480 | _ => none

/-- § 65 Abs 2 bis 5: Fixgehaltsstufe nach `betraut` Monaten mit der Funktion Schulqualitätsmanagement: Beginn in Stufe 1, nach je fünf Jahren
    weiter; Leitungs- und Evaluationszeiten (`angerechnet`) zählen bis fünf Jahre für die Stufe 2 und verlängern die Verweildauer dort um diese Zeit,
    außer Zeiten als Schulleitung in L 1 (`davonL1Leitung`).
    @key p65/abs2 @key p65/abs3/satz1 @key p65/abs3/satz2 @key p65/abs4 @key p65/abs5 -/
def fixgehaltsstufe (betraut angerechnet davonL1Leitung : Nat) : Nat :=
  let a := min angerechnet 60
  let verlaengerung := a - min davonL1Leitung a
  let inStufe1 := 60 - a
  if betraut < inStufe1 then 1
  else if betraut < inStufe1 + 60 + verlaengerung then 2
  else 3

example : fixgehalt 1 = some 727490 ∧ fixgehalt 2 = some 818930 ∧ fixgehalt 3 = some 896480 ∧ fixgehalt 4 = none ∧ fixgehalt 0 = none := by decide

example : fixgehaltsstufe 0 0 0 = 1 ∧ fixgehaltsstufe 59 0 0 = 1 ∧ fixgehaltsstufe 60 0 0 = 2 ∧ fixgehaltsstufe 119 0 0 = 2 ∧
    fixgehaltsstufe 120 0 0 = 3 ∧ fixgehaltsstufe 23 36 0 = 1 ∧ fixgehaltsstufe 24 36 0 = 2 ∧ fixgehaltsstufe 119 36 0 = 2 ∧
    fixgehaltsstufe 120 36 0 = 3 ∧ fixgehaltsstufe 84 36 36 = 3 ∧ fixgehaltsstufe 83 36 36 = 2 ∧ fixgehaltsstufe 0 72 0 = 2 ∧
    fixgehaltsstufe 119 72 0 = 2 ∧ fixgehaltsstufe 120 72 0 = 3 := by decide

/-- § 65 Abs 6: Durch das Fixgehalt sind alle Mehrleistungen abgegolten.
    @key p65/abs6/satz1 -/
def mehrleistungZusaetzlich (_stunden : Nat) : Nat := 0

/-- § 65 Abs 6 Satz 2: Anteil für zeitliche Mehrleistungen: 13,65 % des Fixgehalts.
    @key p65/abs6/satz2 -/
def anteilZeitlich (fix : Nat) : Nat × Nat := abUndAuf (fix * 1365) 10000

theorem gehg_sqm_fixgehalt_deckt_mehrleistungen (s : Nat) : mehrleistungZusaetzlich s = 0 ∧ anteilZeitlich 727490 = (99302, 99303) := by
  exact ⟨rfl, by decide⟩

example : anteilZeitlich 818930 = (111783, 111784) := by decide

/-- § 66 Abs 1: Betrag der Dienstzulage der Leitung einer Bildungsregion (§ 226 Abs 2 BDG): 1 338,90 € bis fünf Jahre Funktionsdauer, danach
    1 591,70 €. -/
def bildungsregionZulage (funktionsMonate : Nat) : Nat := if 60 < funktionsMonate then 159170 else 133890

/-- § 66 Abs 1: Gebührt sie: Beamtinnen und Beamten des Schulqualitätsmanagements in der Funktion Leitung einer Bildungsregion.
    @key p66/abs1 -/
def leitungBildungsregionZulage (sqmMitLeitungsfunktion : Bool) (funktionsMonate : Nat) : Option Nat :=
  if sqmMitLeitungsfunktion then some (bildungsregionZulage funktionsMonate) else none

example : leitungBildungsregionZulage true 12 = some 133890 ∧ leitungBildungsregionZulage true 61 = some 159170 ∧
    leitungBildungsregionZulage false 61 = none := by decide

/-- § 66 Abs 2: Betraute Leitung (§ 226 Abs 3, § 273 Abs 10 BDG): der Betrag für bis zu fünf Jahre.
    @key p66/abs2 -/
def betrauteZulage (betraut : Bool) : Option Nat := if betraut then some 133890 else none

/-- § 66 Abs 3: Schulaufsicht für das Minderheitenschulwesen in Kärnten oder im Burgenland, Leitung der Abteilung oder Funktion nach § 32 Abs 3
    Minderheiten-Schulgesetz für Kärnten: Dienstzulage nach Abs 1.
    @key p66/abs3/satz1 -/
def minderheitenZulage (leitetAbteilungOderLSI : Bool) (funktionsMonate : Nat) : Option Nat :=
  if leitetAbteilungOderLSI then some (bildungsregionZulage funktionsMonate) else none

example : bildungsregionZulage 60 = 133890 ∧ bildungsregionZulage 61 = 159170 ∧ betrauteZulage true = some 133890 ∧ betrauteZulage false = none ∧
    minderheitenZulage true 72 = some 159170 ∧ minderheitenZulage false 72 = none := by decide

end AustrianLawLean.GehG.LehrerVerguetungen
