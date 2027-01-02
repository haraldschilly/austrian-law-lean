import AustrianLawLean.GehG.LehrerErziehung
import AustrianLawLean.Grundlagen.Fristende

/-!
# GehG 1956 §§ 60b bis 61e: Mehrdienstleistung, Vertretung, Zeitkonto, Klassenvorstand, Kustodiate

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 60b (`NOR40145403`),
§ 61 (`NOR40274387`), § 61a (`NOR40274388`), § 61b (`NOR40274389`), § 61c (`NOR40274390`), § 61d (`NOR40274391`), § 61e (`NOR40274392`).

Zitate:
* **§ 61 Abs 2 GehG:** „mit der das Ausmaß der wöchentlichen Lehrverpflichtung in der betreffenden Kalenderwoche (Montag bis Sonntag) überschritten
  wird, 1,30% des Gehaltes des Lehrers.“
* **§ 61 Abs 14 Satz 2 GehG:** „Sie ist bis 30. September des betreffenden Unterrichtsjahres abzugeben und ist unwiderruflich.“
* **§ 61 Abs 16 Z 3 Satz 2 GehG:** „Der Antrag kann nur bis 1. März des vorangehenden Unterrichtsjahres gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Lehrerinnen und Lehrer als Bundesbeamtinnen und Bundesbeamte; § 61c Lehrpersonen an Pflicht- und Berufsschulen, § 61e an land- und
forstwirtschaftlichen Berufs- und Fachschulen (so nennt sie das GehG; ihre Dienstbehörde und das LDG sind nicht gerechnet). Nicht dienstzugeteilte
Lehrpersonen an Pädagogischen Hochschulen (§ 64b), nicht Vertragslehrpersonen (`VBG.LehrpersonenEntgelt`, `VBG.LehramtAltDienst`). Beträge in
Cent.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, VwGH, nur Rechtssätze): „GehG 1956 §61“ (199 Treffer, die ersten 20 gesichtet), „GehG 1956 §61a“
(0), „GehG 1956 §61b“ (1). Justiz und VfGH nicht abgefragt.
* **VwGH 2012/12/0058** (Rechtssatz 2, zu § 61 Abs 1 in der Fassung BGBl I 2000/142): »Eine Überschreitung des Ausmaßes der Lehrverpflichtung im
  Verständnis des § 61 GehG 1956 kommt ausschließlich durch dauernde Unterrichtserteilung in Betracht.« Rechtssatz 4: Dass nur Unterricht eine
  solche Vergütung begründet, ist nicht gleichheitswidrig. Das Modell lässt ohne jede Unterrichtserteilung den Anspruch offen (siehe Spannungen).
* **VwGH 2013/12/0152** (Rechtssatz 1): Für andere Mehrleistungen außerhalb der Unterrichtstätigkeit kommen die §§ 16 ff in Betracht.

## Spannungen

### § 61 Abs 1: Einrechnungen ohne Unterricht
**Art:** Höchstgericht.
**Wortlaut:** § 61 Abs 1 nennt dauernde Unterrichtserteilung und Einrechnungen nach §§ 9, 10, 12 BLVG als Wege, die Lehrverpflichtung zu überschreiten.
**Rechtsprechung:** VwGH 2012/12/0058 (zur Fassung 2000): Einrechnungen allein, ohne jeden Unterricht, begründen die Vergütung nicht. **Modell:**
ohne Unterrichtserteilung offen (`mehrdienstGrund`).

**Wortlautfragen:**
* § 61b Abs 1 Z 1 lit a und Z 2 lit a nennen ‚L 1 und L PA‘; § 55 führt keine Gruppe L PA, sondern L PH. Für L PH gibt die Funktion keinen
  Betrag aus. Die Kundmachung BGBl. I Nr. 138/2017 lautet ebenso.

## Befunde

* Die Erklärung zum Zeitkonto ist bis 30. September abzugeben; fällt der Tag auf ein Wochenende, verschiebt sich die Frist auf den nächsten Werktag
  (`gehg_zeitkonto_erklaerungsfrist`).
* Eine einzelne Vertretungsstunde in der Woche wird nicht vergütet (`gehg_vertretung_erste_stunde_frei`).

## Annahmen

* Vergütungen in Hundertsteln eines Prozentsatzes sind ab- und aufgerundet ausgegeben; der Text nennt keine Rundung.
* Die Erklärung (Abs 14) und der Antrag (Abs 16 Z 3) sind Anbringen an die Dienstbehörde: § 33 Abs 2 AVG (über § 1 DVG) verschiebt das Fristende auf
  den nächsten Werktag.
* ‚50. Lebensjahr vollendet‘ ist mit Beginn des 50. Geburtstags erfüllt.
* Die Fristenunterbrechung 2020 ist nicht gerechnet: Der 1. März 2020 lag vor ihrem Beginn am 22. März 2020.
* Alle Mengen der Wochen-Werteinheiten sind in Hundertsteln eingegeben.

## Nicht modelliert

* Abs 1 Satz 2 und Abs 19 (Änderung der Lehrfächerverteilung, Bericht an die Bundesregierung): Organisationsvorschriften. Abs 1 Satz 2 rechnet
  `VBG.LehrpersonenEntgelt.lehrfaecherverteilungAendern` für Vertragslehrpersonen gleichlautend.
* § 61b Abs 3 (Nebenleistungen, Vergütung durch Verordnung oder im Einzelfall): Bestimmung durch die Bundesministerin oder den Bundesminister.
* § 61 Abs 16a und Abs 17 Satz 2: Ermessen und Verweis auf § 213 Abs 7 BDG.

@nicht-modelliert p61/abs1/s1/satz2: Änderung der Lehrfächerverteilung bei Vertretung über zwei Wochen ist Organisation der Schule; ohne eigene Zahlung
@nicht-modelliert p61/abs17/satz2: Verweis auf § 213 Abs 7 BDG für die teilweise Freistellung; ändert nur die Heranziehung, nicht gerechnet
@nicht-modelliert p61/abs19: jährlicher Bericht an die Bundesregierung, keine Rechtsfolge für die Lehrperson
@nicht-modelliert p61a/abs2/satz2: Aufhebungsvermerk zu Abs 3
@nicht-modelliert p61b/abs3: Vergütung für weitere Nebenleistungen nur nach Verordnung oder Einzelentscheidung; ohne sie gibt das Modell keinen Betrag

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 355 Mutanten, 309 gültig, 304 getötet, 5 überlebt. Die Überlebenden sind durch zusätzliche Beispiele
getötet (Nachprüfung der betroffenen Definitionen ohne Überlebende). Ohne gültigen Mutanten: `massgeblicheLehrverpflichtung`, `gesamtgutschrift`
(ihre Werte prüfen die Beispiele).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60b bis 61e GehG 1956 | `gehg_zeitkonto_erklaerungsfrist`, `gehg_vertretung_erste_stunde_frei`, `gehg_mehrdienst_ohne_unterricht_offen`

namespace AustrianLawLean.GehG.LehrerMehrdienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)

/-! ## § 60b Vertretungsabgeltung -/

/-- § 60b Abs 1: § 12f ist auf Lehrpersonen nicht anzuwenden.
    @key p60b/abs1 -/
def paragraph12fAnwendbar (lehrperson : Bool) : Wertung := if lehrperson then .nein else .offen

/-- § 60b Abs 2: Mit Leitungsaufgaben teilbetraute Lehrpersonen (§ 213a BDG): Vergütung nach den Regeln der Dienstzulage des § 57 im Ausmaß der
    Teilbetrauung (`leiterZulage` × `teil / voll`). `none`: nicht teilbetraut oder unmögliches Ausmaß.
    @key p60b/abs2 -/
def teilbetrauungVerguetung (teilbetraut : Bool) (leiterZulage teil voll : Nat) : Option (Nat × Nat) :=
  if !teilbetraut || voll = 0 || voll < teil then none else some (abUndAuf (leiterZulage * teil) voll)

example : paragraph12fAnwendbar true = .nein ∧ paragraph12fAnwendbar false = .offen ∧ teilbetrauungVerguetung true 101281 1 4 = some (25320, 25321) ∧
    teilbetrauungVerguetung false 101281 1 4 = none ∧ teilbetrauungVerguetung true 101281 5 4 = none ∧ teilbetrauungVerguetung true 101281 0 0 = none ∧
    teilbetrauungVerguetung true 101281 4 4 = some (101281, 101281) ∧ teilbetrauungVerguetung true 101281 3 4 = some (75960, 75961) := by
  decide

/-! ## § 61 Dauernde Mehrdienstleistung -/

/-- § 61 Abs 1: Gebührt dem Grunde nach die besondere Vergütung (statt der Nebengebühren der §§ 16 bis 18)? Überschreitung der wöchentlichen
    Lehrverpflichtung durch Unterricht und Einrechnungen zusammen (`ueberschreitung`). Ohne jede Unterrichtserteilung offen (VwGH 2012/12/0058);
    für dienstzugeteilte Lehrpersonen an PHen gilt § 61 nicht (§ 64b).
    @key p61/abs1/satz1 @key p61/abs1/z1 @key p61/abs1/z2 @key p61/abs1/z3 @key p61/abs1/z4 @key p61/abs1/s1/satz1 -/
def mehrdienstGrund (dienstzugeteiltPH unterrichtet ueberschreitung : Bool) : Wertung :=
  if !LehrerErziehung.paragraph61Anwendbar dienstzugeteiltPH then .nein
  else if !ueberschreitung then .nein
  else if unterrichtet then .ja
  else .offen

theorem gehg_mehrdienst_ohne_unterricht_offen : mehrdienstGrund false false true = .offen ∧ mehrdienstGrund true true true = .nein := by decide

example : mehrdienstGrund false true true = .ja ∧ mehrdienstGrund false true false = .nein := by decide

/-- § 61 Abs 2: Vergütung in Cent für `stundenZehntel` (Zehntel) Unterrichtsstunden einer zwanzigstündigen Lehrverpflichtung über der Wochenpflicht:
    je 1,30 % des Gehalts samt der Zulagen nach Abs 3 Satz 1 (`zulagen`: nur Ergänzungs-, Teuerungs- und Dienstalterszulagen und die Dienstzulagen
    nach § 58 Abs 4 bis 8, § 59 Abs 3 bis 12, § 59a Abs 1 bis 5a, § 60 und § 115; nicht Leiterzulagen nach § 59 Abs 1 und 2), ab- und aufgerundet.
    @key p61/abs2 @key p61/abs3/satz1 -/
def wochenverguetung (gehalt zulagen stundenZehntel : Nat) : Nat × Nat := abUndAuf ((gehalt + zulagen) * 130 * stundenZehntel) 100000

example : wochenverguetung 400000 0 10 = (5200, 5200) ∧ wochenverguetung 400000 10000 20 = (10660, 10660) ∧
    wochenverguetung 400100 0 10 = (5201, 5202) ∧ wochenverguetung 400000 0 0 = (0, 0) := by decide

/-- § 61 Abs 3 Satz 2: Liegt die Kalenderwoche in zwei Monaten mit unterschiedlicher Bemessungsgrundlage: anteilig nach den Wochentagen je Monat.
    @key p61/abs3/satz2 -/
def bemessungGeteilt (grundlage1 grundlage2 tageMonat1 : Nat) : Option (Nat × Nat) :=
  if 7 < tageMonat1 then none else some (abUndAuf (grundlage1 * tageMonat1 + grundlage2 * (7 - tageMonat1)) 7)

example : bemessungGeteilt 700000 0 3 = some (300000, 300000) ∧ bemessungGeteilt 0 700000 3 = some (400000, 400000) ∧
    bemessungGeteilt 700000 700000 7 = some (700000, 700000) ∧ bemessungGeteilt 700000 700000 8 = none ∧
    bemessungGeteilt 700001 0 3 = some (300000, 300001) := by decide

/-- § 61 Abs 4: Für Lehrer, auf die weder das BLVG noch § 194 BDG anzuwenden ist: Zahl der Unterrichtsstunden einer zwanzigstündigen
    Lehrverpflichtung je Stunde als Bruch 21 / (Höchstausmaß + 1).
    @key p61/abs4 -/
def umrechnungBruch (hoechstausmassWochenstunden : Nat) : Nat × Nat := (21, hoechstausmassWochenstunden + 1)

example : umrechnungBruch 20 = (21, 21) ∧ umrechnungBruch 24 = (21, 25) := by decide

/-- Die Tage des § 61 Abs 5 Z 1 bis 7: trotz Entfalls des Unterrichts wird nicht eingestellt. -/
inductive Tag61 where
  /-- Z 1: schulfrei nach § 2 Abs 4 Schulzeitgesetz. -/
  | schulfrei
  /-- Z 2: schulfreier Samstag der Fünftagewoche. -/
  | fuenfTageSamstag
  /-- Z 3: einzelner aus Anlass schulfrei erklärter Tag. -/
  | anlassfrei
  /-- Z 4: nach der Diensteinteilung regelmäßig unterrichtsfrei. -/
  | unterrichtsfreierWochentag
  /-- Z 5: eintägige Schulveranstaltung. -/
  | schulveranstaltung
  /-- Z 6: Fortbildung, `wievielter` Tag im Schuljahr. -/
  | fortbildung (wievielter : Nat)
  /-- Z 7: Dienstauftrag, mit den Bedingungen lit a bis c. -/
  | dienstauftrag (gesamtschulisches weitereAusschlussgruende nichtAndersMoeglich : Bool)
  /-- Allerseelen, Festtag des Landespatrons oder Ferialzeit von mindestens einer Woche (Abs 6). -/
  | abs6
  /-- Jeder andere Tag. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 61 Abs 5 und 6: Ist die Vergütung für dauernde Mehrdienstleistungen für einen Tag einzustellen, an dem der Unterricht zur Gänze unterbleibt?
    Bei Z 6 nur bis zu drei Tagen je Schuljahr; Z 7 nur, wenn alle drei Bedingungen vorliegen (`weitereAusschlussgruende`: weder lehramtliche
    Pflicht noch Fortbildung über fünf Tage oder sonstige Ausbildung, lit b). Allerseelen, Landespatron und Ferien nach Abs 6 immer.
    @key p61/abs5/satz1 @key p61/abs5/z1 @key p61/abs5/z2 @key p61/abs5/z3 @key p61/abs5/z4 @key p61/abs5/z5 @key p61/abs5/z6 @key p61/abs5/z7
    @key p61/abs5/s1 @key p61/abs6 -/
def einzustellen (unterrichtEntfaellt : Bool) (t : Tag61) : Bool :=
  unterrichtEntfaellt && match t with
    | .schulfrei | .fuenfTageSamstag | .anlassfrei | .unterrichtsfreierWochentag | .schulveranstaltung => false
    | .fortbildung n => decide (3 < n)
    | .dienstauftrag a b c => !(a && b && c)
    | .abs6 | .sonstiger => true

example : einzustellen true .sonstiger = true ∧ einzustellen false .sonstiger = false ∧ einzustellen true .schulfrei = false ∧
    einzustellen true .fuenfTageSamstag = false ∧ einzustellen true .anlassfrei = false ∧ einzustellen true .unterrichtsfreierWochentag = false ∧
    einzustellen true .schulveranstaltung = false ∧ einzustellen true (.fortbildung 3) = false ∧ einzustellen true (.fortbildung 4) = true ∧
    einzustellen true (.dienstauftrag true true true) = false ∧ einzustellen true (.dienstauftrag false true true) = true ∧
    einzustellen true (.dienstauftrag true false true) = true ∧ einzustellen true (.dienstauftrag true true false) = true ∧
    einzustellen true .abs6 = true := by decide

/-- § 61 Abs 7: Einstellung je Tag ein Fünftel (bis fünf Unterrichtstage) oder Sechstel (sechs Tage) der Vergütung; unterbleibt der Unterricht eine
    ganze Woche, ganz, außer den Fortbildungstagen nach Abs 5 Z 6 (dann offen).
    @key p61/abs7 -/
def einstellungsBetrag (verguetung tage : Nat) (sechsTage ganzeWoche : Bool) (fortbildungsTage : Nat) : Option (Nat × Nat) :=
  if ganzeWoche then (if fortbildungsTage = 0 then some (verguetung, verguetung) else none)
  else
    let n := if sechsTage then 6 else 5
    some (abUndAuf (verguetung * min tage n) n)

example : einstellungsBetrag 30000 1 false false 0 = some (6000, 6000) ∧ einstellungsBetrag 30000 1 true false 0 = some (5000, 5000) ∧
    einstellungsBetrag 30000 9 false false 0 = some (30000, 30000) ∧ einstellungsBetrag 30001 1 false false 0 = some (6000, 6001) ∧
    einstellungsBetrag 30000 5 false true 0 = some (30000, 30000) ∧ einstellungsBetrag 30000 5 false true 2 = none := by decide

/-! ## § 61 Vertretung -/

/-- § 61 Abs 9 und 10 mit Abs 8: Vergütete Vertretungsstunden einer Woche: nach der ersten freien Stunde, der offenen Supplierverpflichtung aus
    Leitungsfunktionen (`leitungOffen`) und den noch unvergüteten des Unterrichtsjahres (`freiOffen`, Vollzeit zehn). Nur Stunden außerhalb der
    Diensteinteilung zur Vertretung eines vorübergehend Gehinderten.
    @key p61/abs8/satz1 @key p61/abs9 -/
def vergueteteStunden (woche leitungOffen freiOffen : Nat) : Nat := woche - 1 - leitungOffen - freiOffen

theorem gehg_vertretung_erste_stunde_frei (l f : Nat) : vergueteteStunden 1 l f = 0 := by simp [vergueteteStunden]

example : vergueteteStunden 4 1 0 = 2 ∧ vergueteteStunden 4 0 2 = 1 ∧ vergueteteStunden 4 0 10 = 0 ∧ vergueteteStunden 0 0 0 = 0 ∧
    vergueteteStunden 12 2 3 = 6 := by decide

/-- § 61 Abs 8 Z 1 und 2, Schlussteil Satz 1: Satz je Vertretungsstunde: 50,80 € (L 1, L PH), sonst 43,30 €; bei Lehrern nach Abs 4 44,70 € (L 1)
    und 39,20 € (andere).
    @key p61/abs8/satz2 @key p61/abs8/z1 @key p61/abs8/z2 @key p61/abs8/s1/satz1 -/
def vertretungsSatz (g : LGruppe) (abs4Lehrer : Bool) : Nat :=
  if abs4Lehrer then (if g = .l1 then 4470 else 3920) else if g = .l1 || g = .lph then 5080 else 4330

example : vertretungsSatz .l1 false = 5080 ∧ vertretungsSatz .lph false = 5080 ∧ vertretungsSatz .l2a1 false = 4330 ∧
    vertretungsSatz .l1 true = 4470 ∧ vertretungsSatz .lph true = 3920 ∧ vertretungsSatz .l3 true = 3920 := by decide

/-- § 61 Abs 8 Schlussteil Satz 2: Bei herabgesetzter Lehrverpflichtung oder Teilzeit tritt anstelle der zehn Stunden die anteilige Zahl.
    @key p61/abs8/s1/satz2 -/
def freistundenImJahr (teil voll : Nat) : Option (Nat × Nat) := if voll = 0 || voll < teil then none else some (abUndAuf (10 * teil) voll)

example : freistundenImJahr 1 1 = some (10, 10) ∧ freistundenImJahr 1 2 = some (5, 5) ∧ freistundenImJahr 3 4 = some (7, 8) ∧
    freistundenImJahr 2 1 = none := by decide

/-- Die Stunden des § 61 Abs 8a. -/
inductive ErzieherStunde where
  /-- Z 1 und 3: Beschäftigungsstunde. -/
  | beschaeftigung
  /-- Z 2 und 4: Nachtdienststunde. -/
  | nachtdienst
  /-- Z 2: Tätigkeit nach § 10 Abs 6 BLVG. -/
  | taetigkeit10Abs6
  deriving DecidableEq, Repr

/-- § 61 Abs 8a: Vertretung in Erziehung oder Aufsicht: Prozentsatz (in Zehnteln) des Satzes nach Abs 8: Beschäftigungsstunde werktags 50 %, Nacht
    25 %, an Sonn- oder Feiertagen 75 %, Nacht an Sonn- oder Feiertagen 37,5 %; an Anstalten nach § 10 Abs 5 BLVG Nachtstunden das 1,5fache.
    Tätigkeiten nach § 10 Abs 6 BLVG: 25 %, ohne Unterschied nach dem Tag und ohne Erhöhung.
    @key p61/abs8a -/
def erzieherVertretung (satz : Nat) (t : ErzieherStunde) (sonnFeiertag anstalt10Abs5 : Bool) : Nat × Nat :=
  let zehntelPromille : Nat :=
    match t, sonnFeiertag with
    | .beschaeftigung, false => 5000
    | .beschaeftigung, true => 7500
    | .nachtdienst, false => if anstalt10Abs5 then 3750 else 2500
    | .nachtdienst, true => if anstalt10Abs5 then 5625 else 3750
    | .taetigkeit10Abs6, _ => 2500
  abUndAuf (satz * zehntelPromille) 10000

example : erzieherVertretung 5080 .beschaeftigung false false = (2540, 2540) ∧ erzieherVertretung 5080 .nachtdienst false false = (1270, 1270) ∧
    erzieherVertretung 5080 .beschaeftigung true false = (3810, 3810) ∧ erzieherVertretung 5080 .nachtdienst true false = (1905, 1905) ∧
    erzieherVertretung 5080 .nachtdienst false true = (1905, 1905) ∧ erzieherVertretung 5080 .beschaeftigung false true = (2540, 2540) ∧
    erzieherVertretung 4330 .nachtdienst true true = (2435, 2436) ∧ erzieherVertretung 5080 .taetigkeit10Abs6 true true = (1270, 1270) ∧
    erzieherVertretung 5080 .taetigkeit10Abs6 false false = (1270, 1270) := by decide

/-- § 61 Abs 8b: Mehr als drei Vertretungsstunden an einem Tag als Blockunterricht eines Unterrichtsberechtigten werden wie Mehrdienstleistungen
    (Abs 1 bis 4) vergütet.
    @key p61/abs8b -/
def blockAlsMehrdienst (stundenAmTag : Nat) (blockunterricht unterrichtsberechtigt : Bool) : Bool :=
  decide (3 < stundenAmTag) && blockunterricht && unterrichtsberechtigt

example : blockAlsMehrdienst 4 true true = true ∧ blockAlsMehrdienst 3 true true = false ∧ blockAlsMehrdienst 4 false true = false ∧
    blockAlsMehrdienst 4 true false = false := by decide

/-- § 61 Abs 10: Die Supplierverpflichtung ist erfüllt, sobald weniger als eine Stunde (`restZehntel` unter 10) offen ist.
    @key p61/abs10 -/
def supplierpflichtErfuellt (restZehntel : Nat) : Bool := decide (restZehntel < 10)

example : supplierpflichtErfuellt 9 = true ∧ supplierpflichtErfuellt 10 = false := by decide

/-- § 61 Abs 11: Aufsicht bei Klausurprüfungen gilt als Vertretungsstunde, wenn die Voraussetzungen des Abs 8 erster Satz (außerhalb der
    Diensteinteilung) vorliegen.
    @key p61/abs11 -/
def klausuraufsichtZaehlt (klausuraufsicht ausserhalbDiensteinteilung : Bool) : Bool := klausuraufsicht && ausserhalbDiensteinteilung

example : klausuraufsichtZaehlt true true = true ∧ klausuraufsichtZaehlt true false = false ∧ klausuraufsichtZaehlt false true = false := by decide

/-- § 61 Abs 12: Bei herabgesetzter Lehrverpflichtung oder Teilzeit (§§ 50a, 50b, 50e, 50g BDG, § 8 BLVG, MSchG, VKG) gilt die herabgesetzte als
    wöchentliche Lehrverpflichtung (`stunden`, Zehntel).
    @key p61/abs12 -/
def massgeblicheLehrverpflichtung (voll : Nat) (herabgesetzt : Option Nat) : Nat := herabgesetzt.getD voll

example : massgeblicheLehrverpflichtung 200 none = 200 ∧ massgeblicheLehrverpflichtung 200 (some 150) = 150 := by decide

/-! ## § 61 Abs 13 bis 18 Zeitkonto -/

/-- § 61 Abs 13: Der Teil der Mehrdienstleistungen (`prozent` Hundertsatz, 100 = zur Gänze), der dem Zeitkonto gutgeschrieben statt vergütet wird,
    in Hundertstel Wochen-Werteinheiten, ab- und aufgerundet; `none`: mehr als 100 %.
    @key p61/abs13 -/
def teilgutschrift (einheitenHundertstel prozent : Nat) : Option (Nat × Nat) :=
  if 100 < prozent then none else some (abUndAuf (einheitenHundertstel * prozent) 100)

example : teilgutschrift 200 100 = some (200, 200) ∧ teilgutschrift 101 50 = some (50, 51) ∧ teilgutschrift 100 101 = none := by decide

/-- § 61 Abs 14: Letzter Tag der Erklärung für das Unterrichtsjahr ab September `jahr`: 30. September, nach § 33 Abs 2 AVG verschoben. -/
def erklaerungsfrist (jahr : Nat) : Datum := Grundlagen.Fristende.fristendeAvg33 ⟨jahr, 9, 30⟩

/-- § 61 Abs 13 und 14: Rechtzeitige, unwiderrufliche Erklärung für ein Unterrichtsjahr, abgegeben bis zum Fristende.
    @key p61/abs14 -/
def erklaerungRechtzeitig (jahr : Nat) (abgegeben : Datum) : Bool := le abgegeben (erklaerungsfrist jahr)

theorem gehg_zeitkonto_erklaerungsfrist :
    erklaerungsfrist 2027 = ⟨2027, 9, 30⟩ ∧ erklaerungRechtzeitig 2027 ⟨2027, 9, 30⟩ = true ∧ erklaerungRechtzeitig 2027 ⟨2027, 10, 1⟩ = false ∧
    erklaerungsfrist 2028 = ⟨2028, 10, 2⟩ ∧ erklaerungRechtzeitig 2028 ⟨2028, 10, 2⟩ = true := by decide +kernel

/-- § 61 Abs 15 Satz 2: Die Gesamtgutschrift ist die Summe der Teilgutschriften der Ansparphase (in Hundertstel Wochen-Werteinheiten).
    @key p61/abs15/satz1 @key p61/abs15/satz2 -/
def gesamtgutschrift (teilgutschriften : List Nat) : Nat := teilgutschriften.sum

/-- § 61 Abs 15 Satz 3: Mitteilung auf Verlangen einmal jährlich.
    @key p61/abs15/satz3 -/
def mitteilungGeschuldet (verlangt bereitsMitgeteiltImJahr : Bool) : Bool := verlangt && !bereitsMitgeteiltImJahr

example : gesamtgutschrift [10000, 2050] = 12050 ∧ gesamtgutschrift [] = 0 ∧ mitteilungGeschuldet true false = true ∧
    mitteilungGeschuldet true true = false ∧ mitteilungGeschuldet false false = false := by decide

/-- § 61 Abs 16 Z 3 Satz 2: Antrag auf Verbrauch bis 1. März des vorangehenden Unterrichtsjahres (das im Jahr `beginnjahr` endet und mit dem
    Freistellungsjahr im September `beginnjahr` beginnt). -/
def antragsfrist (beginnjahr : Nat) : Datum := Grundlagen.Fristende.fristendeAvg33 ⟨beginnjahr, 3, 1⟩

/-- § 61 Abs 16 Z 1 und 3: Antrag rechtzeitig und 50. Lebensjahr bei Beginn des Verbrauchs vollendet.
    @key p61/abs16/satz1 @key p61/abs16/z1 @key p61/abs16/z3/satz2 -/
def antragZulaessig (geburt beginnVerbrauch antrag : Datum) (beginnjahr : Nat) : Bool :=
  le (plusMonate geburt 600) beginnVerbrauch && le antrag (antragsfrist beginnjahr)

example : antragZulaessig ⟨1977, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 3, 1⟩ 2027 = true ∧ antragZulaessig ⟨1977, 9, 2⟩ ⟨2027, 9, 1⟩ ⟨2027, 3, 1⟩ 2027 = false ∧
    antragZulaessig ⟨1977, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 3, 2⟩ 2027 = false ∧ antragsfrist 2026 = ⟨2026, 3, 2⟩ ∧
    antragsfrist 2027 = ⟨2027, 3, 1⟩ ∧ antragsfrist 2028 = ⟨2028, 3, 1⟩ := by decide +kernel

/-- § 61 Abs 16 Z 2, 3 Satz 1 und Abs 16a: Ist der Antrag zu bewilligen? Nur wenn er zulässig ist (`zulaessig`: Alter und Antragsfrist nach
    `antragZulaessig`, Ausmaß nach `abzubuchenJahr` oder `abzubuchenTeilJahr`), wenn die Nachbesetzung möglich ist, wo sie nötig ist, und entweder
    keine wichtigen dienstlichen Interessen entgegenstehen oder der Verbrauch sonst nicht mehr möglich wäre. Fehlt die Nachbesetzung, steht ein
    Absehen davon im Ermessen (offen).
    @key p61/abs16a @key p61/abs16/z2 @key p61/abs16/z3/satz1 -/
def bewilligung (zulaessig nachbesetzungNoetig nachbesetzungGesichert dienstlicheInteressenEntgegen sonstNichtMehrMoeglich : Bool) : Wertung :=
  if !zulaessig then .nein
  else if nachbesetzungNoetig && !nachbesetzungGesichert then .offen
  else .ofBool (!dienstlicheInteressenEntgegen || sonstNichtMehrMoeglich)

example : bewilligung true true true false false = .ja ∧ bewilligung true false false true true = .ja ∧
    bewilligung true false false true false = .nein ∧ bewilligung true true false false true = .offen ∧
    bewilligung false true true false false = .nein := by decide

/-- § 61 Abs 16 Z 4 und 5: Wochen-Werteinheiten (Hundertstel), die für eine Freistellung von `prozent` der Lehrverpflichtung für ein ganzes Schuljahr
    abzubuchen sind: 720 bei 100 %, sonst anteilig; zulässig von 50 bis 100 %.
    @key p61/abs16/z4/satz1 @key p61/abs16/z5/satz1 @key p61/abs16/z5/satz2 -/
def abzubuchenJahr (prozent : Nat) : Option Nat := if 50 ≤ prozent && prozent ≤ 100 then some (720 * prozent) else none

/-- § 61 Abs 16 Z 4 Satz 2 und Z 5 Satz 3: Im Jahr der Versetzung oder des Übertritts in den Ruhestand auch für einen Teil: je Monat 60, je Tag 2
    Wochen-Werteinheiten (Hundertstel).
    @key p61/abs16/z4/satz2 @key p61/abs16/z5/satz3 -/
def abzubuchenTeilJahr (ruhestandsjahr : Bool) (monate tage : Nat) : Option Nat :=
  if ruhestandsjahr then some (6000 * monate + 200 * tage) else none

example : abzubuchenJahr 100 = some 72000 ∧ abzubuchenJahr 50 = some 36000 ∧ abzubuchenJahr 49 = none ∧ abzubuchenJahr 101 = none ∧
    abzubuchenTeilJahr true 2 3 = some 12600 ∧ abzubuchenTeilJahr false 2 3 = none := by decide

/-- § 61 Abs 16 Z 6 und Abs 17: Während einer gänzlichen Freistellung ruht die Dienstzulage nach §§ 57 bis 59 (und Zulage und Vergütung nach § 68);
    die Lehrperson darf nicht zur Dienstleistung herangezogen werden.
    @key p61/abs16/z6 @key p61/abs17/satz1 -/
def zulageRuht (gaenzlicheFreistellung : Bool) : Bool := gaenzlicheFreistellung

def heranziehbar (gaenzlicheFreistellung : Bool) : Wertung := if gaenzlicheFreistellung then .nein else .offen

example : zulageRuht true = true ∧ zulageRuht false = false ∧ heranziehbar true = .nein ∧ heranziehbar false = .offen := by decide

/-- § 61 Abs 18: Nicht verbrauchte Gutschrift wird auf Antrag (nur Gesamtgutschrift), beim Ausscheiden oder bei Überstellung in eine andere
    Besoldungsgruppe nach Abs 2 mit der damaligen Einstufung vergütet (`gehalt` + Zulagen, `einheitenHundertstel` Wochen-Werteinheiten).
    @key p61/abs18 -/
def gutschriftVergueten (antragAufGesamtgutschrift ausscheiden ueberstellung : Bool) (gehalt zulagen einheitenHundertstel : Nat) :
    Option (Nat × Nat) :=
  if antragAufGesamtgutschrift || ausscheiden || ueberstellung then some (abUndAuf ((gehalt + zulagen) * 130 * einheitenHundertstel) 1000000)
  else none

example : gutschriftVergueten true false false 400000 0 100 = some (5200, 5200) ∧ gutschriftVergueten false true false 400000 0 200 = some (10400, 10400) ∧
    gutschriftVergueten false false true 400000 10000 100 = some (5330, 5330) ∧ gutschriftVergueten false false false 400000 0 100 = none := by decide

/-! ## §§ 61a bis 61e Vergütungen für Klassenvorstand, Kustodiate, Nebenleistungen -/

/-- §§ 61a Abs 1, 61b Abs 1, 61c Abs 1, 61d Abs 1, 61e Abs 1 und 2: Vergütung in den Monaten September bis Juni; bei abweichendem Unterrichtsjahr
    ab dessen erstem Monat, höchstens zehnmal (§ 61a Abs 5, 61b Abs 6, 61c Abs 5, 61d Abs 3, 61e Abs 7). `monatImJahr`: 1 ist der erste Monat des
    Unterrichtsjahres.
    @key p61a/abs5 @key p61b/abs6 @key p61c/abs5 @key p61d/abs3 @key p61e/abs7 -/
def zahlmonat (monatImJahr : Nat) : Bool := decide (1 ≤ monatImJahr ∧ monatImJahr ≤ 10)

/-- §§ 61a Abs 4, 61b Abs 5, 61c Abs 3, 61d Abs 2, 61e Abs 4: Wechselt die betraute Person im Monat, wird nach der Dauer aufgeteilt
    (`tageImAmt / tageDesMonats`); ohne Tätigkeit im ganzen Monat entfällt die Vergütung.
    @key p61a/abs4 @key p61b/abs5 @key p61c/abs3 @key p61d/abs2 @key p61e/abs4 -/
def aufteilung (verguetung tageImAmt tageDesMonats : Nat) : Option (Nat × Nat) :=
  if tageDesMonats = 0 || tageDesMonats < tageImAmt then none else some (abUndAuf (verguetung * tageImAmt) tageDesMonats)

example : zahlmonat 1 = true ∧ zahlmonat 10 = true ∧ zahlmonat 11 = false ∧ zahlmonat 0 = false ∧ aufteilung 27440 15 30 = some (13720, 13720) ∧
    aufteilung 27440 0 30 = some (0, 0) ∧ aufteilung 27440 31 30 = none ∧ aufteilung 10000 1 30 = some (333, 334) ∧
    aufteilung 27440 30 30 = some (27440, 27440) ∧ aufteilung 100 0 1 = some (0, 0) ∧ aufteilung 100 1 0 = none := by decide

/-- § 61a Abs 1: Klassenvorstand 274,40 € (L 1), sonst 241,20 €.
    @key p61a/abs1 -/
def klassenvorstandBund (betrautFuerSchuljahr : Bool) (g : LGruppe) : Option Nat :=
  if !betrautFuerSchuljahr then none else some (if g = .l1 then 27440 else 24120)

/-- § 61a Abs 2: Klassenlehrpersonen an Praxisvolksschulen einer PH erhalten die Vergütung nach § 61c Abs 1 Z 1.
    @key p61a/abs2/satz1 -/
def klassenvorstandPraxisvolksschule (betraut : Bool) : Option Nat := if betraut then some 12430 else none

example : klassenvorstandBund true .l1 = some 27440 ∧ klassenvorstandBund true .l2a1 = some 24120 ∧ klassenvorstandBund true .lph = some 24120 ∧
    klassenvorstandBund false .l1 = none ∧ klassenvorstandPraxisvolksschule true = some 12430 ∧ klassenvorstandPraxisvolksschule false = none := by decide

/-- § 61b Abs 1: Kustodiat oder Nebenleistung, von der Schulleitung mit einer (`halbeStunden` = 2) oder einer halben Wochenstunde (1) der
    Lehrverpflichtungsgruppe II bewertet: L 1 und L PA 219,50 € beziehungsweise 109,80 €, andere 186,40 € beziehungsweise 93,10 €. L PH ist nicht genannt
    (siehe Spannungen); andere Bewertungen kein Betrag.
    @key p61b/abs1 -/
def kustodiat (vonLeitungUebertragen : Bool) (g : LGruppe) (halbeStunden : Nat) : Option Nat :=
  if !vonLeitungUebertragen || g = .lph then none
  else match halbeStunden with
    | 2 => some (if g = .l1 then 21950 else 18640)
    | 1 => some (if g = .l1 then 10980 else 9310)
    | _ => none

example : kustodiat true .l1 2 = some 21950 ∧ kustodiat true .l2a1 2 = some 18640 ∧ kustodiat true .l1 1 = some 10980 ∧
    kustodiat true .l3 1 = some 9310 ∧ kustodiat true .l1 3 = none ∧ kustodiat true .lph 2 = none ∧ kustodiat false .l1 2 = none := by decide

/-- § 61c Abs 1: Klassenvorstand an Volks-, Mittel-, Polytechnischen und Sonderschulen 124,30 €; an Berufsschulen 206,60 €, bei mehr als drei
    Klassen doppelt.
    @key p61c/abs1/satz1 @key p61c/abs1/z1 @key p61c/abs1/z2 @key p61c/abs1/z3 -/
def klassenvorstandLand (betraut berufsschule : Bool) (klassen : Nat) : Option Nat :=
  if !betraut then none else some (if !berufsschule then 12430 else if 3 < klassen then 41320 else 20660)

example : klassenvorstandLand true false 9 = some 12430 ∧ klassenvorstandLand true true 3 = some 20660 ∧
    klassenvorstandLand true true 4 = some 41320 ∧ klassenvorstandLand false true 4 = none := by decide

/-- § 61c Abs 4 und § 61e Abs 5: Berufsschulen mit unterschiedlichem Ausmaß: die Jahressumme entspricht der eines gleichmäßig Führenden
    (`monatsbetrag` × 10).
    @key p61c/abs4 @key p61e/abs5 -/
def jahressumme (monatsbetrag : Nat) : Nat := 10 * monatsbetrag

example : jahressumme 20660 = 206600 := by decide

/-- § 61d Abs 1: Kustodiat an Berufsschulen: 153,20 € für Lehrwerkstätte oder Laboratoriumseinrichtung (Lehrberufe ohne Werkstätte), sonst 76,50 €;
    mehrere Kustodiate sind möglich.
    @key p61d/abs1 -/
def kustodiatBS (vonLeitungUebertragen werkstaetteOderLabor : Bool) : Option Nat :=
  if !vonLeitungUebertragen then none else some (if werkstaetteOderLabor then 15320 else 7650)

/-- § 61d Abs 4: Übertragung durch die Leitung im Rahmen der Ressourcen, höchstens bis zur Gesamtzahl der in Anlage 5 Z 6 (Fassung bis 31. August
    2018) vorgesehenen und eingerichteten Kustodiate (`grenze`).
    @key p61d/abs4 -/
def uebertragbar (bereits grenze : Nat) : Bool := decide (bereits < grenze)

example : kustodiatBS true true = some 15320 ∧ kustodiatBS true false = some 7650 ∧ kustodiatBS false true = none ∧ uebertragbar 4 5 = true ∧
    uebertragbar 5 5 = false := by decide

/-- § 61e Abs 1: Land- und forstwirtschaftliche Berufsschulen (auftragsgemäß): Klassenvorstand 206,60 € (mehr als drei Klassen doppelt), Sammlung
    76,50 €, Lehrwerkstätte 151,70 €; Sammlung und Werkstätte müssen organisationsmäßig vorgesehen sein und tatsächlich bestehen, Sammlungen (nicht
    die Werkstätte) dürfen zudem nicht von anderen Bediensteten besorgt werden (`voraussetzungen`: die für die Tätigkeit geltenden).
    @key p61e/abs1/satz1 @key p61e/abs1/z1 @key p61e/abs1/z2 @key p61e/abs1/z3 -/
inductive LfTaetigkeit where
  | klassenvorstand (klassen : Nat)
  /-- Sammlung oder Bücherei der jeweiligen Ziffer. -/
  | sammlung
  | werkstaette
  deriving DecidableEq, Repr

def lfBerufsschule (auftragsgemaess voraussetzungen : Bool) (t : LfTaetigkeit) : Option Nat :=
  if !auftragsgemaess then none
  else match t with
    | .klassenvorstand k => some (if 3 < k then 41320 else 20660)
    | .sammlung => if voraussetzungen then some 7650 else none
    | .werkstaette => if voraussetzungen then some 15170 else none

example : lfBerufsschule true false (.klassenvorstand 3) = some 20660 ∧ lfBerufsschule true false (.klassenvorstand 4) = some 41320 ∧
    lfBerufsschule true true .sammlung = some 7650 ∧ lfBerufsschule true true .werkstaette = some 15170 ∧
    lfBerufsschule true false .sammlung = none ∧ lfBerufsschule true false .werkstaette = none ∧ lfBerufsschule false true .sammlung = none := by decide

/-- § 61e Abs 2 Z 1 bis 4: Land- und forstwirtschaftliche Fachschulen: Klassenvorstand (L 1 261,60 €, sonst 234,00 €, mehr als drei Klassen
    doppelt); Büchereien und Lehrmittel nach Z 2 (206,60 € / 179,30 €); Bewegung und Sport, Schreib- und Büromaschinen, Lehrmittel für den
    allgemeinbildenden Unterricht nach Z 3 (171,80 € / 151,70 €); Lehrwerkstätte nach Z 4 (171,80 € / 151,70 € für L 2, L 3). Die Sammlungen müssen
    organisationsmäßig vorgesehen sein, tatsächlich bestehen und nicht von anderen besorgt werden, die Werkstätte nur die ersten beiden
    (`voraussetzungen`).
    @key p61e/abs2/satz1 @key p61e/abs2/z1 @key p61e/abs2/z2 @key p61e/abs2/z3 @key p61e/abs2/z4 -/
inductive LfFach where
  | klassenvorstand (klassen : Nat) | sammlungZ2 | sammlungZ3 | werkstaetteZ4
  deriving DecidableEq, Repr

def lfFachschule (auftragsgemaess : Bool) (g : LGruppe) (t : LfFach) (voraussetzungen : Bool) : Option Nat :=
  let l1 := decide (g = .l1)
  if !auftragsgemaess then none else match t with
  | .klassenvorstand k => some ((if l1 then 26160 else 23400) * if 3 < k then 2 else 1)
  | .sammlungZ2 => if voraussetzungen then some (if l1 then 20660 else 17930) else none
  | .sammlungZ3 => if voraussetzungen then some (if l1 then 17180 else 15170) else none
  | .werkstaetteZ4 => if voraussetzungen && g ≠ .lph then some (if l1 then 17180 else 15170) else none

example : lfFachschule true .l1 (.klassenvorstand 3) false = some 26160 ∧ lfFachschule true .l2a1 (.klassenvorstand 4) false = some 46800 ∧
    lfFachschule true .l1 .sammlungZ2 true = some 20660 ∧ lfFachschule true .l3 .sammlungZ2 true = some 17930 ∧
    lfFachschule true .l1 .sammlungZ3 true = some 17180 ∧ lfFachschule true .l2a2 .sammlungZ3 true = some 15170 ∧
    lfFachschule true .l1 .werkstaetteZ4 true = some 17180 ∧ lfFachschule true .l3 .werkstaetteZ4 true = some 15170 ∧
    lfFachschule true .lph .werkstaetteZ4 true = none ∧
    lfFachschule true .l1 .sammlungZ2 false = none ∧ lfFachschule true .l1 .sammlungZ3 false = none ∧ lfFachschule true .l1 .werkstaetteZ4 false = none ∧ lfFachschule false .l1 (.klassenvorstand 1) true = none := by decide

/-- § 61e Abs 6: Höchstens drei der in Abs 1 Z 1 bis 3 und Abs 2 Z 1 bis 4 genannten Sammlungen je Lehrperson.
    @key p61e/abs6 -/
def betrauungZulaessig (bisherigeSammlungen : Nat) : Bool := decide (bisherigeSammlungen < 3)

example : betrauungZulaessig 2 = true ∧ betrauungZulaessig 3 = false := by decide

end AustrianLawLean.GehG.LehrerMehrdienst
