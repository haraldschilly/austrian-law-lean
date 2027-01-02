import AustrianLawLean.GehG.Abgeltungen
import AustrianLawLean.GehG.ExekutivGehalt
import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.PG1965.Ruhegenuss

/-!
# Bundesbeamte, Exekutivdienst: Wachdienstzulage, Gefährdungs-, Nachtdienst- und Wachevergütung, lange Dienstzeit (§§ 81 bis 83a GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 81 (`NOR40274405`), § 82 (`NOR40274339`), § 82a (`NOR40168455`), § 82b (`NOR40200061`), § 83 (`NOR40274406`), § 83a (`NOR40185670`).

Ergänzend gelesen: § 142 Abs 1 GehG (Dienstzulage 89,5 Euro, Grundlage der Pilotenerhöhung); Verordnung BGBl. II Nr. 201/2005 idF BGBl. II Nr. 287/2012
(Bundesministerin für Inneres, Gefährdungsvergütung der Beamten des Exekutivdienstes, §§ 1 und 2) und Verordnung BGBl. Nr. 537/1992 idF BGBl. Nr. 190/1994
(Bundesminister für Justiz, Wachebeamte, §§ 1 und 2), beide auf Grund des § 82 Abs 3 (früher § 74a) GehG. Beide stehen am 1. Jänner 2027 im RIS als geltend.

Personenkreis: Beamtinnen und Beamte des Bundes des Exekutivdienstes; die Vergütung nach § 82 nur bei Exekutivdienstfähigkeit (Ausnahme Abs 6a). Nicht Vertragsbedienstete
(für sie § 78 VBG), nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 82 Abs 1 GehG:** „Dem exekutivdienstfähigen Beamten des Exekutivdienstes gebührt für die mit seiner dienstplanmäßigen Tätigkeit verbundene besondere Gefährdung an Stelle
  der im § 19b vorgesehenen Nebengebühr eine monatliche Vergütung von 7,30% des Referenzbetrages gemäß § 3 Abs. 4, soweit nicht für seine Verwendung gemäß Abs. 3 ein höheres
  Ausmaß festgesetzt ist.“
* **§ 83a Abs 1 GehG:** „Dieser Wert verringert sich für jeweils weitere zwölf Monate tatsächlich im Exekutivdienst zurückgelegter Dienstzeit um 0,0042 Prozentpunkte, darf
  jedoch 0,112 nicht unterschreiten.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze unter „GehG §81“ 41, „§82“ 58, „§82b“ 9, „§83a“ 7 Treffer, je Auszüge der ersten 10 gelesen; „§83“ 29 Treffer, nur Kopfdaten; RIS Justiz: keine Treffer).
* **VwGH 2008/12/0118 (ECLI:AT:VWGH:2012:2008120118.X03):** Die Grundstufe der Gefährdungsvergütung gebührt bei Exekutivdienstfähigkeit; höhere Stufen erfordern die
  entsprechende Verwendung.
* **VwGH 1998/12/0494 (ECLI:AT:VWGH:2002:1998120494.X02):** § 83a Abs 3 (ältere Fassung) zählt nur Monate, für die eine Vergütung von mindestens 7,31 % gebührte; die
  Schwelle soll Beamte erfassen, die überwiegend im Außendienst waren.
* **VwGH Ra 2022/12/0097 (ECLI:AT:VWGH:2023:RA2022120097.L03):** § 82b gilt nur für Beamte des Exekutivdienstes mit Anspruch auf die Vergütung nach § 82 im betreffenden Monat.

## Spannungen

**Bloße Wortlautfragen:**
* § 82b Abs 1 verlangt mindestens 15 Nachtdienste in einem Kalenderjahr, lässt den Anspruch aber mit dem Monatsersten nach dem jeweiligen Nachtdienst entstehen. Ob für
  Nachtdienste vor Erreichen der Zahl schon dann ein Guthaben entsteht, sagt der Text nicht: `anspruchAb` gibt bis dahin `none`.
* Die Verordnungen nennen als Grundlage das Gehalt der Gehaltsstufe 2 der Dienstklasse V; ob an seine Stelle der Referenzbetrag tritt, ist hier nicht geprüft. Die
  Grundlage ist eine Eingabe.

## Annahmen

* Beträge in Cent, kaufmännisch gerundet; der Referenzbetrag nach § 3 Abs 4 und die Grundlage der Verordnungen sind Eingaben; Stunden als Minuten.
* Die Neunmonatsfrist des § 82b Abs 3 läuft vom Entstehen bis zum Ablauf des Vortags des gleich bezeichneten Tages; bloßer Zeitablauf, keine Verschiebung.

## Nicht modelliert

* Die Verordnungen über pauschalierte Beträge für die Verwendungen im Einzelnen (Aufzählung der Dienststellen und Funktionen in BGBl. II Nr. 201/2005 § 1 ist als Eingabe geführt).

@nicht-modelliert p81/abs4: Pensionsbeitragspflicht ist als Wertung geführt; Folge: die Höhe rechnet `GehG.Pensionsbeitrag`
@nicht-modelliert p82/abs3/satz1: Ermächtigung an den Bundesminister; Folge: die festgesetzten Sätze und Zeitanteile stehen in den Funktionen zu den Verordnungen
@nicht-modelliert p82/abs3/z1: Ermächtigung an den Bundesminister; Folge: die festgesetzten Sätze stehen in `verguetungsSatz`
@nicht-modelliert p82/abs3/z2: Ermächtigung an den Bundesminister; Folge: der Zeitanteil der Verordnungen ist in `bemessungsMinuten` geführt
@nicht-modelliert p82/abs3/s1: Zustimmung der Bundeskanzlerin; Folge: keine Rechenregel für Betroffene
@nicht-modelliert p82a/abs2/z3/satz2: Redaktionsvermerk zur Aufhebung
@nicht-modelliert p82/abs6/z3/satz2: Redaktionsvermerk zur Aufhebung
@nicht-modelliert p83a/abs1/satz3: Redaktionsvermerk zur Aufhebung
@nicht-modelliert p83a/abs3/satz2: Anrechnung für Dienstverhältnisse, die vor dem 1. Dezember 1972 begonnen haben; Folge: heute nicht mehr erreichbar, wäre als gezählte Monate einzugeben
@nicht-modelliert p83a/abs3/satz3: Vermutung zu Abs 3 Satz 2; Folge: wie dort
@nicht-modelliert p83a/abs4/satz2: Redaktionsvermerk zur Aufhebung

## Mutationsprüfung

226 Mutanten, 206 gültig, 203 getötet. Von den 3 überlebenden ist einer gleichwertig (`journaldienstPflege` wirkt bei der Gefahrenzulage nicht); die zwei
am Nenner von `nachtverguetung` sind mit einem größeren Beispiel (Referenzbetrag 6 000 000 000 Cent) getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81 bis 83a GehG 1956, VwGH 1998/12/0494 | `gehg_exek_schwelle_ueber_grundstufe`, `gehg_exek_nachtdienst_zeitguthaben`

namespace AustrianLawLean.GehG.ExekutivVerguetungen

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open BDG.ExekutivMilitaer (EGruppe)

/-! ## Wachdienstzulage (§ 81) -/

/-- § 81 Abs 2: Der Betrag in Cent je Verwendungsgruppe. -/
def wachdienstzulageBetrag : EGruppe → Nat
  | .e2c => 11100 | .e2b => 13010 | .e2a => 13010 | .e1 => 14910

/-- § 81 Abs 1 bis 3 und § 74a Abs 2: Die monatliche Wachdienstzulage in Cent. `verwendet`: im Exekutivdienst verwendet; `dienstunfallNichtVerwendbar`: wegen eines im
    Exekutivdienst erlittenen Dienstunfalls nicht mehr verwendbar; `pilotAusbildung` und `einsatzfluege`: Abs 3. `none`: nicht Exekutivdienst.
    @key p81/abs1/satz1 @key p81/abs1/z1 @key p81/abs1/z2 @key p81/abs1/s1 @key p81/abs2 @key p81/abs3 -/
def wachdienstzulage (exekutivdienst : Bool) (g : EGruppe) (fg : Nat) (verwendet dienstunfallNichtVerwendbar pilotAusbildung einsatzfluege : Bool) : Option Nat :=
  if !exekutivdienst then none
  else if GehG.ExekutivGehalt.zulagen81bis83Ausgeschlossen g fg || !(verwendet || dienstunfallNichtVerwendbar) then some 0
  else some (wachdienstzulageBetrag g + if pilotAusbildung && einsatzfluege then 56385 else 0)

example : wachdienstzulage true .e2c 0 true false false false = some 11100 ∧ wachdienstzulage true .e2b 0 true false false false = some 13010 ∧
    wachdienstzulage true .e2a 2 true false false false = some 13010 ∧ wachdienstzulage true .e1 11 false true false false = some 14910 ∧
    wachdienstzulage true .e2b 0 false false false false = some 0 ∧ wachdienstzulage true .e1 12 true true false false = some 0 ∧
    wachdienstzulage true .e2b 0 true false true true = some 69395 ∧ wachdienstzulage true .e2b 0 true false true false = some 13010 ∧
    wachdienstzulage true .e2b 0 true false false true = some 13010 ∧ wachdienstzulage false .e2b 0 true false false false = none := by decide

/-- § 81 Abs 4: Von der Wachdienstzulage und dem entsprechenden Teil der Sonderzahlung ist der Pensionsbeitrag zu entrichten. -/
def pensionsbeitragPflichtig (wachdienstzulageGebuehrt : Bool) : Wertung := if wachdienstzulageGebuehrt then .ja else .offen

/-! ## Vergütung für besondere Gefährdung (§ 82) -/

/-- § 82 Abs 1 und 3: Die Stufe der Vergütung. -/
inductive Stufe where
  /-- Abs 1: 7,30 % des Referenzbetrags. -/
  | grund
  /-- BGBl. II Nr. 201/2005 § 1 Z 1: 9,13 %. -/
  | inneres913
  /-- BGBl. II Nr. 201/2005 § 1 Z 2: 12,06 %. -/
  | inneres1206
  /-- BGBl. Nr. 537/1992 § 1: 11,11 % (Justizwache, Erzieher an Justizanstalten). -/
  | justiz1111
  deriving DecidableEq, Repr

/-- BGBl. II Nr. 201/2005 § 1: Die Stufe im Bereich des Innenministeriums. `funktionZ1`: eine der in Z 1 genannten Leitungs- oder Sachbearbeiterfunktionen;
    `aussendienstHaelfte`/`zweiDrittel`: Anteil der Plandienstzeit im exekutiven Außendienst; `dienststelleZ2`: E 2a oder E 2b bei einer der in Z 2 genannten Dienststellen. -/
def stufeInneres (funktionZ1 aussendienstHaelfte aussendienstZweiDrittel dienststelleZ2 : Bool) : Stufe :=
  if aussendienstZweiDrittel || dienststelleZ2 then .inneres1206 else if funktionZ1 || aussendienstHaelfte then .inneres913 else .grund

/-- BGBl. Nr. 537/1992 § 1: Die Stufe der Justizwache: ständig unmittelbarer Gefangenenaufsichtsdienst im Bereich der Justizanstalten (ausgenommen Justizwachschule). -/
def stufeJustiz (justizwacheOderErzieher staendigAufsichtsdienst justizwachschule : Bool) : Stufe :=
  if justizwacheOderErzieher && staendigAufsichtsdienst && !justizwachschule then .justiz1111 else .grund

example : stufeInneres false false false false = .grund ∧ stufeInneres true false false false = .inneres913 ∧ stufeInneres false true false false = .inneres913 ∧
    stufeInneres false false true false = .inneres1206 ∧ stufeInneres true false false true = .inneres1206 ∧ stufeJustiz true true false = .justiz1111 ∧
    stufeJustiz true true true = .grund ∧ stufeJustiz true false false = .grund ∧ stufeJustiz false true false = .grund := by decide

/-- § 82 Abs 1 und 3: Der Monatsbetrag in Cent vor der Frage nach der Fähigkeit: die Grundstufe aus dem Referenzbetrag, sonst der höhere Verordnungssatz aus der
    `grundlageVerordnung` (Gehaltsstufe 2 der Dienstklasse V), nie weniger als die Grundstufe.
    @key p82/abs1 -/
def verguetungsSatz (s : Stufe) (referenzbetrag grundlageVerordnung : Nat) : Nat :=
  let grund := rundeKaufm (referenzbetrag * 730) 10000
  match s with
  | .grund => grund
  | .inneres913 => max grund (rundeKaufm (grundlageVerordnung * 913) 10000)
  | .inneres1206 => max grund (rundeKaufm (grundlageVerordnung * 1206) 10000)
  | .justiz1111 => max grund (rundeKaufm (grundlageVerordnung * 1111) 10000)

example : verguetungsSatz .grund 352235 0 = 25713 ∧ verguetungsSatz .inneres913 352235 352235 = 32159 ∧ verguetungsSatz .inneres1206 352235 352235 = 42480 ∧
    verguetungsSatz .justiz1111 352235 352235 = 39133 ∧ verguetungsSatz .inneres913 352235 100000 = 25713 := by decide

/-- Der Sachverhalt zur Vergütung nach § 82. -/
structure Gefaehrdung where
  exekutivdienst : Bool
  exekutivdienstfaehig : Bool
  fg12E1 : Bool
  /-- Abs 8: Teilnahme an der kursmäßigen Grundausbildung an der Justizwachschule. -/
  justizwachschule : Bool
  stufe : Stufe
  /-- Abs 6a: Die vor dem Dienstunfall gebührende Vergütung, wenn die Verwendung bei vorübergehender Einschränkung der Fähigkeit auf Grund eines Dienstunfalls erfolgt. -/
  vorDienstunfall : Option Nat
  deriving DecidableEq, Repr

def musterGefaehrdung : Gefaehrdung := ⟨true, true, false, false, .grund, none⟩

/-- § 82 Abs 1, 3, 6a und 8 sowie § 74a Abs 2: Die monatliche Vergütung in Cent. `some 0`: kein Anspruch; `none`: nicht Exekutivdienst.
    @key p82/abs6a @key p82/abs8 -/
def verguetung82 (g : Gefaehrdung) (referenzbetrag grundlageVerordnung : Nat) : Option Nat :=
  if !g.exekutivdienst then none
  else if g.fg12E1 || g.justizwachschule then some 0
  else match g.vorDienstunfall with
    | some v => some (max v (verguetungsSatz g.stufe referenzbetrag grundlageVerordnung))
    | none => some (if g.exekutivdienstfaehig then verguetungsSatz g.stufe referenzbetrag grundlageVerordnung else 0)

example : verguetung82 musterGefaehrdung 352235 0 = some 25713 ∧ verguetung82 { musterGefaehrdung with exekutivdienstfaehig := false } 352235 0 = some 0 ∧
    verguetung82 { musterGefaehrdung with exekutivdienstfaehig := false, vorDienstunfall := some 30000 } 352235 0 = some 30000 ∧
    verguetung82 { musterGefaehrdung with vorDienstunfall := some 20000 } 352235 0 = some 25713 ∧
    verguetung82 { musterGefaehrdung with fg12E1 := true } 352235 0 = some 0 ∧ verguetung82 { musterGefaehrdung with justizwachschule := true } 352235 0 = some 0 ∧
    verguetung82 { musterGefaehrdung with exekutivdienst := false } 352235 0 = none := by decide

/-- § 82 Abs 2 und 5: Die Erhöhung je außerhalb des Dienstplans erbrachter Stunde (0,1 % des Referenzbetrags), auch verhältnismäßig für Minuten.
    @key p82/abs2 @key p82/abs5 -/
def erhoehung (referenzbetrag minuten : Nat) : Nat := rundeKaufm (referenzbetrag * minuten) 60000

/-- BGBl. II Nr. 201/2005 § 2 und BGBl. Nr. 537/1992 § 2 (zu Abs 3 Z 2): Welche Minuten der Dienstleistung außerhalb des Dienstplans zugrunde zu legen sind: im
    Innenministerium die exekutiven Außendienstzeiten ganz, bei der Justizwache 60 % der Exekutivdienstzeiten. -/
def bemessungsMinuten (justizwache : Bool) (minuten : Nat) : Nat := if justizwache then minuten * 60 / 100 else minuten

/-- § 82 Abs 4: Bei Bundespolizistinnen und Bundespolizisten je durch Freizeit ausgeglichener Stunde 0,1 % des Referenzbetrags abzüglich 1/173,2 der Monatsvergütung
    (nach Abs 1 oder Abs 3 Z 1).
    @key p82/abs4 -/
def erhoehungFreizeit (referenzbetrag monatsverguetung minuten : Nat) : Nat :=
  rundeKaufm ((referenzbetrag * 1732 - monatsverguetung * 10000) * minuten) (1732000 * 60)

example : erhoehung 352235 60 = 352 ∧ erhoehung 352235 30 = 176 ∧ erhoehung 352235 600 = 3522 ∧ bemessungsMinuten true 600 = 360 ∧ bemessungsMinuten false 600 = 600 ∧
    erhoehungFreizeit 352235 25713 60 = 204 ∧ erhoehungFreizeit 352235 25713 6000 = 20378 ∧
    erhoehung 6000000 6000 = 600000 ∧ erhoehungFreizeit 17320000 0 6000 = 1732000 := by decide

/-- § 82 Abs 6 mit § 15 Abs 1 letzter Satz, Abs 4 und 5 und § 15a Abs 2: Besteht die Vergütung, und was bleibt bei Teilbeschäftigung (`neu`: Betrag nach den geänderten
    Verhältnissen; `wietNachUnfall`: Wiedereingliederungsteilzeit nach Dienstunfall bleibt ungekürzt).
    @key p82/abs6/satz1 @key p82/abs6/z1 @key p82/abs6/z2 @key p82/abs6/z3/satz1 -/
def nachTeilzeit (massnahme wietNachUnfall : Bool) (neu voll : Nat) : Nat :=
  GehG.Nebengebuehren.pauschaleInMassnahme massnahme .gefahr false wietNachUnfall neu voll

/-- § 82 Abs 7 (auch § 83 Abs 3 Z 4): Anfall, Änderung und Einstellung mit dem auf den maßgebenden Tag folgenden Monatsersten, auch dann mit dem Monatsersten, wenn der Tag
    nicht nach dem ersten Arbeitstag liegt.
    @key p82/abs7/satz1 @key p82/abs7/satz2 @key p82/abs7/satz3 @key p82/abs7/satz4 @key p83/abs3/z4 -/
def wirksam (ereignis : Datum) (ersterArbeitstag : Bool) : Datum := GehG.Abgeltungen.verguetungWirksam ereignis ersterArbeitstag

example : nachTeilzeit true false 12000 25713 = 12000 ∧ nachTeilzeit true true 12000 25713 = 25713 ∧ nachTeilzeit false false 12000 25713 = 25713 ∧
    wirksam ⟨2027, 1, 4⟩ true = ⟨2027, 1, 1⟩ ∧ wirksam ⟨2027, 1, 4⟩ false = ⟨2027, 2, 1⟩ := by decide

/-! ## Nachtdienst (§§ 82a, 82b) -/

/-- § 82a Abs 1: Die Vergütung in Cent für die in der Nachtzeit (22 bis 6 Uhr) tatsächlich geleisteten Minuten: je Stunde 1,025 Promille des Referenzbetrags, anteilig für
    Bruchteile. Sie tritt an die Stelle der Nebengebühren nach §§ 19a und 20. `none`: nicht Exekutivdienst.
    @key p82a/abs1/satz1 @key p82a/abs1/satz2 -/
def nachtverguetung (exekutivdienst : Bool) (referenzbetrag minuten : Nat) : Option Nat :=
  if !exekutivdienst then none else some (rundeKaufm (referenzbetrag * 1025 * minuten) 60000000)

example : nachtverguetung true 352235 60 = some 361 ∧ nachtverguetung true 352235 480 = some 2888 ∧ nachtverguetung true 352235 30 = some 181 ∧
    nachtverguetung true 352235 0 = some 0 ∧ nachtverguetung false 352235 60 = none ∧
    nachtverguetung true 6000000000 600 = some 61500000 := by decide

/-- § 82a Abs 2: Es gelten § 15 Abs 1 letzter Satz (Anspruch nur bei Gehaltsanspruch), § 15 Abs 5 (Ruhen) und § 15a Abs 2.
    @key p82a/abs2/satz1 @key p82a/abs2/z1 @key p82a/abs2/z2 @key p82a/abs2/z3/satz1 -/
def besteht82a (gehaltsanspruch ruht : Bool) : Bool := GehG.Abgeltungen.verguetungBesteht gehaltsanspruch ruht

/-- § 82b Abs 2: Zählt ein Dienst als Nachtdienst? Mindestens vier Stunden zwischen 22 und 6 Uhr und im selben Monat Anspruch auf die Vergütung nach § 82.
    @key p82b/abs2/satz1 @key p82b/abs2/z1 @key p82b/abs2/z2 -/
def nachtdienst (minutenNachtzeit : Nat) (anspruch82ImMonat : Bool) : Bool := decide (240 ≤ minutenNachtzeit) && anspruch82ImMonat

example : nachtdienst 240 true = true ∧ nachtdienst 239 true = false ∧ nachtdienst 480 false = false ∧ besteht82a true false = true ∧ besteht82a true true = false := by decide

/-- § 82b Abs 1: Das Zeitguthaben in Minuten: bei mindestens 15 Nachtdiensten im Kalenderjahr eineinhalb Stunden je Nachtdienst, sonst keines. `none`: nicht Exekutivdienst.
    @key p82b/abs1/satz1 -/
def zeitguthabenMinuten (exekutivdienst : Bool) (nachtdiensteImJahr : Nat) : Option Nat :=
  if !exekutivdienst then none else some (if nachtdiensteImJahr < 15 then 0 else nachtdiensteImJahr * 90)

example : zeitguthabenMinuten true 14 = some 0 ∧ zeitguthabenMinuten true 15 = some 1350 ∧ zeitguthabenMinuten true 40 = some 3600 ∧ zeitguthabenMinuten false 20 = none := by decide

/-- § 82b Abs 1 Satz 2: Der Anspruch entsteht mit dem der Leistung folgenden Monatsersten. `none`: die 15 Nachtdienste sind bis dahin noch nicht erreicht.
    @key p82b/abs1/satz2 -/
def anspruchAb (dienst : Datum) (fuenfzehnErreicht : Bool) : Option Datum :=
  if fuenfzehnErreicht then some (GehG.Bezuege.folgemonatserster dienst) else none

/-- § 82b Abs 3 Satz 1: Der letzte Tag, bis zu dem das Zeitguthaben verbraucht werden kann: neun Monate nach dem Entstehen.
    @key p82b/abs3/satz1 -/
def verbrauchBis (entstehen : Datum) : Datum := vortag (plusMonate entstehen 9)

example : anspruchAb ⟨2027, 3, 12⟩ true = some ⟨2027, 4, 1⟩ ∧ anspruchAb ⟨2027, 12, 31⟩ true = some ⟨2028, 1, 1⟩ ∧ anspruchAb ⟨2027, 3, 12⟩ false = none ∧
    verbrauchBis ⟨2027, 4, 1⟩ = ⟨2027, 12, 31⟩ ∧ verbrauchBis ⟨2027, 6, 1⟩ = ⟨2028, 2, 29⟩ := by decide +kernel

/-- § 82b Abs 3 Satz 2: Der Zeitausgleich ist zu gewähren, soweit nicht zwingende dienstliche Gründe entgegenstehen.
    @key p82b/abs3/satz2 -/
def gewaehren (zwingendeGruende : Wertung) : Wertung := Wertung.nicht zwingendeGruende

/-- § 82b Abs 4: Die Anhebung der Vergütung nach § 82a in Cent für einen Nachtdienst (7,377 Promille des Referenzbetrags) anstelle des Zeitguthabens, wenn es nicht bis zum Ablauf
    der neun Monate verbraucht wird (`tag` nach `bis`) oder die Abgeltung beantragt wird. `some 0`: das Zeitguthaben besteht noch oder ist verbraucht.
    @key p82b/abs4/satz1 @key p82b/abs4/z1 @key p82b/abs4/z2 -/
def abgeltungJeNachtdienst (referenzbetrag : Nat) (verbraucht beantragt : Bool) (bis tag : Datum) : Nat :=
  if !verbraucht && (beantragt || lt bis tag) then rundeKaufm (referenzbetrag * 7377) 1000000 else 0

example : abgeltungJeNachtdienst 352235 false false ⟨2027, 12, 31⟩ ⟨2028, 1, 1⟩ = 2598 ∧ abgeltungJeNachtdienst 352235 false false ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ = 0 ∧
    abgeltungJeNachtdienst 352235 false true ⟨2027, 12, 31⟩ ⟨2027, 5, 1⟩ = 2598 ∧ abgeltungJeNachtdienst 352235 true true ⟨2027, 12, 31⟩ ⟨2028, 1, 1⟩ = 0 ∧
    abgeltungJeNachtdienst 1000000 false true ⟨2027, 12, 31⟩ ⟨2027, 5, 1⟩ = 7377 ∧ abgeltungJeNachtdienst 100000000 false true ⟨2027, 12, 31⟩ ⟨2027, 5, 1⟩ = 737700 ∧
    gewaehren .nein = .ja ∧ gewaehren .ja = .nein ∧ gewaehren .offen = .offen := by decide +kernel

/-- Befund: Ein Zeitguthaben gibt es erst ab 15 Nachtdiensten im Kalenderjahr, dann für jeden geleisteten Nachtdienst, und es ist in neun Monaten zu verbrauchen. -/
theorem gehg_exek_nachtdienst_zeitguthaben :
    zeitguthabenMinuten true 14 = some 0 ∧ zeitguthabenMinuten true 15 = some 1350 ∧ verbrauchBis ⟨2027, 4, 1⟩ = ⟨2027, 12, 31⟩ := by decide +kernel

/-! ## Vergütung für wachespezifische Belastungen (§ 83) -/

/-- § 83 Abs 1 und 2 sowie § 74a Abs 2: Die monatliche Vergütung in Cent (155,90 Euro), bei herabgesetzter Wochendienstzeit oder Teilzeit im Verhältnis `teil` zu `gesamt`.
    `none`: nicht Exekutivdienst.
    @key p83/abs1/satz1 @key p83/abs1/satz2 @key p83/abs2/satz1 @key p83/abs2/z1 @key p83/abs2/z2 @key p83/abs2/s1/satz1 -/
def wachespezifisch (exekutivdienst : Bool) (g : EGruppe) (fg teil gesamt : Nat) : Option Nat :=
  if !exekutivdienst then none
  else if GehG.ExekutivGehalt.zulagen81bis83Ausgeschlossen g fg then some 0
  else some (GehG.Bezuege.teilbezug 15590 teil gesamt)

/-- § 83 Abs 2 Schlussteil Satz 2: Die Verminderung wirkt für den Zeitraum, für den die Maßnahme gilt.
    @key p83/abs2/s1/satz2 -/
def verminderungWirkt (von bis tag : Datum) : Bool := le von tag && le tag bis

/-- § 83 Abs 3 Z 1 bis 3: Es gelten § 15 Abs 1 letzter Satz, Abs 4 und 5 und § 15a Abs 2.
    @key p83/abs3/satz1 @key p83/abs3/z1 @key p83/abs3/z2 @key p83/abs3/z3 -/
def besteht83 (gehaltsanspruch ruht : Bool) : Bool := GehG.Abgeltungen.verguetungBesteht gehaltsanspruch ruht

example : besteht83 true false = true ∧ besteht83 true true = false ∧ besteht83 false false = false := by decide

example : wachespezifisch true .e2b 0 40 40 = some 15590 ∧ wachespezifisch true .e2b 0 20 40 = some 7795 ∧ wachespezifisch true .e1 12 40 40 = some 0 ∧
    wachespezifisch false .e2b 0 40 40 = none ∧ verminderungWirkt ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 5, 31⟩ = true ∧
    verminderungWirkt ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 6, 1⟩ = false ∧ verminderungWirkt ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 2, 28⟩ = false := by decide

/-! ## Lange Exekutivdienstzeit (§ 83a) -/

/-- § 83a Abs 3 Satz 1: Zählt ein Monat als tatsächlich im Exekutivdienst zurückgelegt? Wenn für ihn eine Vergütung für besondere Gefährdung (ohne Erhöhung für
    Dienstleistungen außerhalb des Dienstplans) von mindestens 7,31 % der `grundlage` (Gehaltsstufe 2 der Dienstklasse V oder Referenzbetrag) gebührte.
    @key p83a/abs3/satz1 -/
def zaehltMonat (verguetungOhneMehrleistung grundlage : Nat) : Bool := decide (grundlage * 731 ≤ verguetungOhneMehrleistung * 10000)

example : zaehltMonat 25749 352235 = true ∧ zaehltMonat 25747 352235 = false ∧ zaehltMonat 731 10000 = true ∧ zaehltMonat 730 10000 = false := by decide

/-- § 83a Abs 1 Satz 1 und 2: Die Kürzung je Monat in Zehntausendstel Prozentpunkten (1 960 = 0,196): ab 180 Monaten Exekutivdienstzeit, je weitere zwölf Monate um
    0,0042 weniger, nie unter 0,112. `none`: weniger als 180 Monate (es bleibt bei § 5 Abs 2 PG). -/
def kuerzungProMonat (dienstmonate : Nat) : Option Nat :=
  if dienstmonate < 180 then none else some (max 1120 (1960 - 42 * ((dienstmonate - 180) / 12)))

example : kuerzungProMonat 179 = none ∧ kuerzungProMonat 180 = some 1960 ∧ kuerzungProMonat 191 = some 1960 ∧ kuerzungProMonat 192 = some 1918 ∧
    kuerzungProMonat 420 = some 1120 ∧ kuerzungProMonat 600 = some 1120 := by decide

/-- § 83a Abs 1: Die gesamte Kürzung der Ruhegenussbemessungsgrundlage in Zehntausendstel Prozentpunkten bei Versetzung in den Ruhestand wegen dauernder Dienstunfähigkeit, für
    höchstens 36 Monate zwischen Wirksamkeit und Ablauf des Monats, in dem das 65. Lebensjahr vollendet wird (`GehG` zählt die Monate wie § 5 Abs 2 PG). `entfaellt`:
    § 5 Abs 4 PG (Dienstunfall, Tod im Dienst). `none`: nicht dieser Fall oder weniger als 180 Monate Exekutivdienstzeit.
    @key p83a/abs1/satz1 @key p83a/abs1/satz2 -/
def kuerzung (exekutivdienst wegenDienstunfaehigkeit entfaellt : Bool) (dienstmonate : Nat) (geburt wirksamkeit : Datum) : Option Nat :=
  if !exekutivdienst || !wegenDienstunfaehigkeit then none
  else (kuerzungProMonat dienstmonate).map (fun p => if entfaellt then 0 else p * min 36 (PG1965.Ruhegenuss.kuerzungsmonate geburt wirksamkeit))

example : kuerzung true true false 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = some 70560 ∧ kuerzung true true false 180 ⟨1962, 3, 10⟩ ⟨2027, 1, 1⟩ = some 5880 ∧
    kuerzung true true true 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = some 0 ∧ kuerzung true true false 179 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = none ∧
    kuerzung true false false 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = none ∧ kuerzung false true false 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = none := by decide +kernel

/-- § 83a Abs 4 Satz 1: Bei jeder Ruhestandsversetzung wegen dauernder Dienstunfähigkeit hat die Dienstbehörde erster Instanz die Exekutivdienstzeit mit Bescheid festzustellen.
    @key p83a/abs4/satz1 -/
def bescheidNoetig (exekutivdienst ruhestandWegenDienstunfaehigkeit : Bool) : Wertung := if exekutivdienst && ruhestandWegenDienstunfaehigkeit then .ja else .offen

example : bescheidNoetig true true = .ja ∧ bescheidNoetig true false = .offen ∧ pensionsbeitragPflichtig true = .ja ∧ pensionsbeitragPflichtig false = .offen := by decide

/-- Befund: Die Grundvergütung von 7,30 % des Referenzbetrags allein macht keinen Monat zur Exekutivdienstzeit für die mildere Kürzung; erst eine höhere
    Gefährdungsvergütung erreicht die Schwelle von 7,31 %. -/
theorem gehg_exek_schwelle_ueber_grundstufe :
    zaehltMonat (verguetungsSatz .grund 352235 0) 352235 = false ∧ zaehltMonat (verguetungsSatz .inneres913 352235 352235) 352235 = true := by decide

end AustrianLawLean.GehG.ExekutivVerguetungen
