import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberg: Geschäftsordnung für den Kinder- und Jugendhilferat, Sitzungen, Beschlüsse und Entschädigung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 2. Jänner 2027. Gesetzesnummer `20000420`. Dokumente (seit 1. 10. 2013 unverändert):
§ 1 LVB40005985, § 2 LVB40005986, § 3 LVB40005987, § 4 LVB40005988, § 5 LVB40005989,
§ 6 LVB40005990, § 7 LVB40005991, § 8 LVB40005992 (Inkrafttreten). Ermächtigung: § 8 Abs 9 des Kinder- und
Jugendhilfegesetzes, LGBl. Nr. 29/2013. Das Gesetz (`20000417`) regelt selbst Besetzung (§ 8 Abs 4), Einberufung (Abs 6,
ohne die Frist von drei Wochen) sowie Beschlussfähigkeit und Mehrheit (Abs 8). Sein § 8 Abs 9 erlaubt der
Geschäftsordnung Videokonferenz und Umlaufbeschluss; die Verordnung sieht beides nicht vor.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 8: Inkrafttreten am 1. 10. 2013. Übergangsbestimmungen enthält der Text nicht. Vor diesem Tag gibt `beschlussfaehigAm` `none`; die übrigen
Funktionen prüfen den Stichtag nicht. Die Fassung ist seit dem Inkrafttreten unverändert (RIS, Stand 2. 1. 2027).
Die Fristhemmung des Frühjahrs 2020 (COVID-19-VwBG, 22. 3. bis 30. 4. 2020) ist für die Fristen des Rates selbst angewendet:
Berührt eine Frist diese Tage, wird ein `nein` zu `offen`, längstens bis zu einer vom 1. 5. 2020 an neu laufenden
Frist (`mitFruehjahr2020`). Für Fristen der Mitglieder untereinander
(Vorlauf der Einladung und des Antrags) ist das nicht angewendet; der Text sagt dazu nichts.

Modelliert sind: Einberufung (§ 3 Abs 1), Vorlauf der Einladung (§ 3 Abs 2), Beschlussfähigkeit (§ 4 Abs 1),
Abstimmung (§ 4 Abs 2), Antragsrecht und Tagesordnung (§ 5 Abs 1 bis 4), Fristen der Niederschrift (§ 6 Abs 3 und 4)
und der Anspruch auf Entschädigung (§ 7). Nicht modelliert: Aufgabe und Besetzung (§§ 1 und 2 außer der Anzahl),
Sitzungsführung (§ 3 Abs 4 und 5, § 5 Abs 5), Höhe der Entschädigung (Verordnung über Kollegialbehörden, nicht hinterlegt).

## Lesarten

* **Mitglieder.** „Mitglieder“ in § 3 Abs 1, § 4 Abs 1 und § 5 Abs 2 sind die Mitglieder nach § 2 Abs 1 lit a bis f, Ersatzmitglieder
  nur, wenn sie an die Stelle eines Mitglieds treten (§ 2 Abs 2). Die Eingabe `mitglieder` ist die Zahl der bestellten Mitglieder.
* **Ladungsmängel.** § 4 Abs 1 Satz 2 („gelten bei rechtzeitigem Erscheinen als behoben“) wird so gelesen: Der Mangel ist geheilt,
  wenn die Anwesenden rechtzeitig erschienen sind. Das ist als Eingabe `maengelGeheilt` ausgeführt; ob jede Anwesende rechtzeitig
  erschien, ist Tatsachenfrage.
* **Zehn Tage und drei Wochen.** Der späteste Tag ist der Sitzungstag minus 10 bzw. 21 Kalendertage; volle Zwischentage
  werden nicht verlangt. Für die Einladung ist `einladung` der Tag, an dem eingeladen wird; ob der Zugang maßgeblich ist,
  sagt der Text nicht.
* **Zwei Drittel der Stimmen** (§ 5 Abs 2). Der Text sagt „Mehrheit von zwei Dritteln“ ohne Bezug. Gelesen als zwei Drittel der
  abgegebenen Stimmen (Stimmenthaltung ist nach § 4 Abs 2 nicht zulässig, also sind das alle Anwesenden).
* **Fristen in Tagen.** Die Geschäftsordnung sagt nichts zur Zählweise und nichts zur Verschiebung eines Fristendes. Vorlauf
  („mindestens zehn Tage vor der Sitzung“, „spätestens drei Wochen vor der Sitzung“) ist eine Frist rückwärts vom Termin. Der späteste
  Tag ist der Termin minus die Zahl der Tage. Ob ein Sonntag oder Feiertag ihn nach vorn verschiebt, ist nicht entschieden (der Samstag zählt in der Rechnung als Werktag):
  `ja` bis zum früheren Tag, `nein` nach dem späteren, dazwischen `offen` (`vorlaufEnde`).
  Vorwärts laufende Fristen („binnen drei Wochen“, „innerhalb von vier Wochen“) gelten in derselben Weise: Ein Ende auf einen freien Tag
  ist nach der Lesart ohne Verschiebung (`Ende.aus`) und mit der Verschiebung nach § 33 Abs 2 AVG als Rahmen zu nehmen; das Landesrecht
  sagt dazu nichts (`rechtzeitigMitOderOhneVerschiebung`).
* **Frühjahr 2020.** Das COVID-19-VwBG regelt Fristen in Verwaltungsverfahren. Ob es Einberufung und Niederschrift eines Beirats
  erfasst, ist nicht gesichert; das Modell gibt deshalb `offen` statt `nein`. Gegenlesart: es gilt nur die Geschäftsordnung.
* **Entschädigung.** § 7 Abs 2 nennt „insbesondere“ Landesbedienstete, den Kinder- und Jugendanwalt und Vertreter privater
  Einrichtungen. Das sind Beispiele für den Grundsatz „kraft ihrer beruflichen Funktion bestellt“, keine abschließende Liste.
  Das Modell nimmt den Grundsatz als Eingabe `kraftFunktion`.

## Rechtsprechung

Abgefragt am 1. 1. 2027: Suche nach dem Titel der Geschäftsordnung in Vwgh, Lvwg und Vfgh, kein Rechtssatz. Keine Rechtsprechung im Modell.

## Befunde

* **Bei 15 Mitgliedern braucht es acht Anwesende** (sieben sind zu wenig, `genugAnwesend`, Beispiel `kjhr_quorum_15`). Die größte Zahl ergibt
  sich aus § 2 Abs 1 (1 + 1 + 1 + 3 + 4 + 5); wie viele der Mitglieder lit f tatsächlich bestellt sind, ist eine Tatsachenfrage.
* **Gleichstand ist nicht „abgelehnt“.** Bei gleicher Zahl entscheidet die Stimme der vorsitzenden Person (§ 4 Abs 2 Satz 3), das
  Modell gibt `gleichstand` und die Stimme als Eingabe.
* **Die beiden Zwei-Drittel-Schwellen haben verschiedene Bezugsgrößen:** beim Verlangen auf Einberufung die Mitglieder, beim
  Zusatzpunkt die Stimmen.
* **Allfälliges** (§ 5 Abs 4) ist kein Ort für Beschlüsse: `beschlussVerboten` ist für diesen Punkt `true`.
* **Frist am freien Tag:** Fällt der späteste Tag eines Vorlaufs auf einen Sonntag oder Feiertag, ist das Ergebnis für den
  Tag dazwischen `offen` (Beispiele `kjhr_vorlauf_offen`, `kjhr_einladung_wochenende`), nicht `nein`. Der Samstag zählt hier als
  Werktag (`vorangehenderWerktag`, § 903 ABGB).

## Nicht modelliert

* § 1 und § 2 (Aufgabe: Beratung der Landesregierung in Planungsfragen; Besetzung, Ersatzmitglieder, Anhörung der
  Organisationen in § 2 Abs 3): keine Rechenregel außer der Anzahl.
* § 3 Abs 4 (Beiziehung von Sachverständigen), Abs 5 (nicht öffentlich): keine Rechenregel.
* § 5 Abs 3 (Anträge auf Ablehnung sind unzulässig): eine Verfahrensregel, die nicht gerechnet wird.
* § 5 Abs 5 (Reihenfolge der Abstimmung, Vorrang von Schluss der Debatte und Vertagung): Verfahren, keine Zahl.
* § 7 Abs 1 Höhe (Fahrtauslagen, Entschädigung für Zeitversäumnis): verweist auf die Verordnung über Kollegialbehörden,
  Kommissionen und Beiräte, deren Text hier nicht hinterlegt ist.

-/

-- Modultabelle: Geschäftsordnung des Kinder- und Jugendhilferates Vorarlberg: Einberufung, Beschlüsse, Entschädigung | `kjhr_quorum_15`, `kjhr_auf_tagesordnung`

namespace AustrianLawLean.VbgKJHRGO

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende

/-! ## Einberufung und Vorlauf (§ 3, § 5 Abs 1) -/

/-- § 2 Abs 1: höchstens 1 + 1 + 1 + 3 + 4 + 5 Mitglieder (lit a bis f). @key 20000420/p2@LVB40005986/abs1 -/
def hoechstMitglieder : Nat := 1 + 1 + 1 + 3 + 4 + 5

/-- § 3 Abs 1 Satz 2: Zwei Drittel der Mitglieder verlangen unter Angabe eines Grundes die Einberufung
    (`2 · mitglieder ≤ 3 · verlangt`). `none` bei unmöglichen Zahlen. Das „nach Bedarf“ des Satzes 1 bleibt daneben. @key 20000420/p3@LVB40005987/abs1/satz2 @nicht-modelliert 20000420/p3@LVB40005987/abs1/satz1: Einberufung nach Bedarf, mindestens einmal jährlich: Pflicht ohne Rechenregel -/
def einberufungspflicht (mitglieder verlangt : Nat) (grundAngegeben : Bool) : Option Bool :=
  if mitglieder = 0 ∨ hoechstMitglieder < mitglieder ∨ mitglieder < verlangt then none
  else some (grundAngegeben && decide (2 * mitglieder ≤ 3 * verlangt))

/-- Spätestes Ende eines Vorlaufs: der Termin minus `n` Tage. `ja` bis zum früheren Tag, `nein` nach dem späteren,
    dazwischen `offen` (Verschiebung nach vorn nicht entschieden, siehe Lesarten). -/
def vorlaufEnde (termin : Datum) (n : Nat) : Ende :=
  let spaet := Datum.toTag termin - n
  Fristfunktion.rueckwaerts.ende (argKalender .offen) spaet

/-- § 3 Abs 2 Satz 1: Zeitpunkt der Einladung, mindestens zehn Tage vor der Sitzung. -/
def einladungRechtzeitig (einladung sitzung : Datum) : Wertung.Wertung :=
  (vorlaufEnde sitzung 10).rechtzeitig (Datum.toTag einladung)

/-- § 3 Abs 2: Einladung schriftlich (nach Maßgabe der technischen Möglichkeiten auch elektronisch), mit Tagesordnung und
    mindestens zehn Tage vor der Sitzung. Fehlt Form oder Tagesordnung, `nein`. @key 20000420/p3@LVB40005987/abs2/satz1 @key 20000420/p3@LVB40005987/abs2/satz2 -/
def einladungOrdnungsgemaess (einladung sitzung : Datum) (schriftlichOderElektronisch mitTagesordnung : Bool) :
    Wertung.Wertung :=
  if schriftlichOderElektronisch && mitTagesordnung then einladungRechtzeitig einladung sitzung else .nein

/-- Frühjahr 2020: berührt die Frist die Tage 22. 3. bis 30. 4. 2020 (COVID-19-VwBG), ist ein `nein` nicht sicher. -/
def fruehjahr2020Beruehrt (von bis : Datum) : Bool :=
  Datum.toTag von ≤ Datum.toTag ⟨2020, 4, 30⟩ && Datum.toTag ⟨2020, 3, 22⟩ ≤ Datum.toTag bis

/-- Ein `nein` wird bei einer berührten Frist zu `offen`, aber nur, wenn die Handlung eine vom 1. 5. 2020 an neu laufende
    Frist von `n` Tagen wahren würde (späteste denkbare Verlängerung); `ja` und `offen` bleiben. -/
def mitFruehjahr2020 (von bis : Datum) (n : Nat) (am : Datum) (w : Wertung.Wertung) : Wertung.Wertung :=
  match w with
  | .nein =>
    if fruehjahr2020Beruehrt von bis then
      (match rechtzeitigMitOderOhneVerschiebung (Datum.plusTage ⟨2020, 4, 30⟩ n) am with
        | .nein => .nein
        | _ => .offen)
    else .nein
  | x => x

/-- § 3 Abs 1 Satz 2 („binnen drei Wochen“): die Einberufung nach einem Verlangen, 21 Tage, mit der Verschiebung als Rahmen. @key 20000420/p3@LVB40005987/abs1/satz2 -/
def einberufungBinnenDrei (verlangtAm einberufenAm : Datum) : Wertung.Wertung :=
  let rechnerisch := Datum.plusTage verlangtAm 21
  mitFruehjahr2020 verlangtAm rechnerisch 21 einberufenAm (rechtzeitigMitOderOhneVerschiebung rechnerisch einberufenAm)

/-- § 5 Abs 1: Zeitpunkt des Verlangens, spätestens drei Wochen vor der Sitzung. -/
def antragRechtzeitig (antrag sitzung : Datum) : Wertung.Wertung :=
  (vorlaufEnde sitzung 21).rechtzeitig (Datum.toTag antrag)

/-- § 5 Abs 1: Ein Gegenstand ist in die Tagesordnung der nächsten Sitzung aufzunehmen, wenn er in den Wirkungsbereich des
    Rates fällt (`wirkungsbereich`, Wertung) und ein Mitglied das spätestens drei Wochen vorher schriftlich verlangt. @key 20000420/p5@LVB40005989/abs1 -/
def aufTagesordnung (mitglied schriftlich : Bool) (wirkungsbereich : Wertung.Wertung) (antrag sitzung : Datum) :
    Wertung.Wertung :=
  if mitglied && schriftlich then wirkungsbereich.und (antragRechtzeitig antrag sitzung) else .nein

/-! ## Beschlussfähigkeit und Abstimmung (§ 4) -/

/-- § 4 Abs 1 Satz 1: mindestens die Hälfte der Mitglieder anwesend (`mitglieder ≤ 2 · anwesend`). @key 20000420/p4@LVB40005988/abs1/satz1 @nicht-modelliert 20000420/p1@LVB40005985: Aufgabe der Beratung, keine Rechenregel @nicht-modelliert 20000420/p2@LVB40005986/abs2: Ersatzmitglieder und Stellvertretung: Besetzung, keine Rechenregel @nicht-modelliert 20000420/p2@LVB40005986/abs3: Anhörung der Organisationen: Verfahren -/
def genugAnwesend (mitglieder anwesend : Nat) : Bool := mitglieder ≤ 2 * anwesend

/-- § 4 Abs 1: beschlussfähig, wenn die Einladung ordnungsgemäß war oder die Mängel geheilt sind und genug Mitglieder anwesend sind.
    Die Eingaben sind Tatsachen ohne Voreinstellung. @key 20000420/p4@LVB40005988/abs1/satz2 @nicht-modelliert 20000420/p3@LVB40005987/abs3: Ersatzmitglied verständigen: Verfahren @nicht-modelliert 20000420/p3@LVB40005987/abs4: Sachverständige beiziehen: Ermessen ohne Rechenregel @nicht-modelliert 20000420/p3@LVB40005987/abs5: nicht öffentlich: Verfahren -/
def beschlussfaehig (mitglieder anwesend : Nat) (ladungOrdnungsgemaess maengelGeheilt : Bool) : Bool :=
  genugAnwesend mitglieder anwesend && (ladungOrdnungsgemaess || maengelGeheilt)

/-- Die Regel gilt ab dem Inkrafttreten (§ 8: 1. 10. 2013). Davor sagt das Modell nichts (`none`). @key 20000420/p8@LVB40005992 -/
def geltungsbeginn : Datum := ⟨2013, 10, 1⟩

/-- `beschlussfaehig` am Stichtag; `none` vor dem 1. 10. 2013 und bei unmöglichen Zahlen. -/
def beschlussfaehigAm (stichtag : Datum) (mitglieder anwesend : Nat) (ladungOrdnungsgemaess maengelGeheilt : Bool) :
    Option Bool :=
  if Datum.toTag stichtag < Datum.toTag geltungsbeginn ∨ mitglieder = 0 ∨ hoechstMitglieder < mitglieder ∨ mitglieder < anwesend then none
  else some (beschlussfaehig mitglieder anwesend ladungOrdnungsgemaess maengelGeheilt)

/-- Ausgang einer Abstimmung nach § 4 Abs 2: Stimmenthaltung ist nicht zulässig, also zählen nur ja- und nein-Stimmen. -/
inductive Abstimmung where
  | angenommen
  | abgelehnt
  /-- Stimmengleichheit: nach § 4 Abs 2 Satz 3 entscheidet die Stimme der vorsitzenden Person. -/
  | gleichstand
  deriving DecidableEq, Repr

/-- § 4 Abs 2 Satz 1: einfache Mehrheit der Stimmen. @key 20000420/p4@LVB40005988/abs2/satz1 @key 20000420/p4@LVB40005988/abs2/satz2 -/
def abstimmung (ja nein : Nat) : Abstimmung :=
  if nein < ja then .angenommen
  else if ja < nein then .abgelehnt
  else .gleichstand

/-- § 4 Abs 2 Satz 3: bei Gleichstand entscheidet die Stimme der vorsitzenden Person (`vorsitzJa`). @key 20000420/p4@LVB40005988/abs2/satz3 -/
def beschlussMitVorsitz (ja nein : Nat) (vorsitzJa : Bool) : Bool :=
  match abstimmung ja nein with
  | .angenommen => true
  | .abgelehnt => false
  | .gleichstand => vorsitzJa

/-- § 5 Abs 2: Zusatzpunkt, am Beginn der Sitzung beantragt und mit zwei Dritteln der abgegebenen Stimmen beschlossen
    (`2 · (ja + nein) ≤ 3 · ja`, mindestens eine Stimme). @key 20000420/p5@LVB40005989/abs2 -/
def zusatzpunktBeschlossen (beiBeginnBeantragt : Bool) (ja nein : Nat) : Bool :=
  beiBeginnBeantragt && decide (0 < ja + nein) && decide (2 * (ja + nein) ≤ 3 * ja)

/-- Punkte der Tagesordnung, für die § 5 Abs 4 gilt. -/
inductive Punkt where
  | allfaelliges
  | sonstiger
  deriving DecidableEq, Repr

/-- § 5 Abs 4: Unter „Allfälliges“ dürfen keine Beschlüsse gefasst werden. `false` heißt nur, dass dieser Absatz nicht
    entgegensteht. @key 20000420/p5@LVB40005989/abs4 @nicht-modelliert 20000420/p5@LVB40005989/abs3: Anträge auf Ablehnung sind unzulässig: Verfahrensregel ohne Rechtsfolge zum Rechnen @nicht-modelliert 20000420/p5@LVB40005989/abs5: Reihenfolge der Abstimmung: Verfahren, keine Zahl -/
def beschlussVerboten : Punkt → Bool
  | .allfaelliges => true
  | .sonstiger => false

/-! ## Niederschrift (§ 6) -/

/-- § 6 Abs 3 Satz 1: Übermittlung der Niederschrift innerhalb von vier Wochen (28 Tage) nach der Sitzung, mit der Verschiebung als Rahmen. @key 20000420/p6@LVB40005990/abs3/satz1 @nicht-modelliert 20000420/p6@LVB40005990/abs1: Inhalt der Niederschrift: Pflichtangaben ohne Rechenregel @nicht-modelliert 20000420/p6@LVB40005990/abs2: Unterfertigung: Verfahren @nicht-modelliert 20000420/p6@LVB40005990/abs3/satz2: elektronische Übermittlung: Form -/
def niederschriftFrist (sitzung uebermittelt : Datum) : Wertung.Wertung :=
  let rechnerisch := Datum.plusTage sitzung 28
  mitFruehjahr2020 sitzung rechnerisch 28 uebermittelt (rechtzeitigMitOderOhneVerschiebung rechnerisch uebermittelt)

/-- § 6 Abs 4 Satz 1: Die Niederschrift gilt als genehmigt, wenn bei der nächsten Sitzung keine Einwendung vorgebracht wird. @key 20000420/p6@LVB40005990/abs4/satz1 @nicht-modelliert 20000420/p6@LVB40005990/abs4/satz2: Berichtigungen: Verfahren -/
def niederschriftGenehmigt (naechsteSitzungStattgefunden eingewendet : Bool) : Wertung.Wertung :=
  if naechsteSitzungStattgefunden && !eingewendet then .ja else .offen

/-! ## Entschädigung (§ 7) -/

/-- Anspruch auf Fahrtauslagen und Entschädigung für Zeitversäumnis nach § 7 Abs 1 und 2. Die Höhe steht nicht hier. -/
inductive Anspruch where
  | gebuehrt
  | ausgenommen
  /-- § 7 Abs 1 nennt nur die Teilnahme an den Sitzungen. -/
  | keineTeilnahme
  deriving DecidableEq, Repr

/-- § 7: Den Mitgliedern (Ersatzmitgliedern) gebührt der Ersatz für die Teilnahme an Sitzungen; ausgenommen sind die kraft
    beruflicher Funktion Bestellten (`kraftFunktion`). Die Aufzählung nach „insbesondere“ sind Beispiele. @key 20000420/p7@LVB40005991/abs1/satz1 @key 20000420/p7@LVB40005991/abs2 @nicht-modelliert 20000420/p7@LVB40005991/abs1/satz2: Höhe nach der Verordnung über Kollegialbehörden, nicht hinterlegt -/
def anspruch (teilgenommen kraftFunktion : Bool) : Anspruch :=
  if teilgenommen = false then .keineTeilnahme
  else if kraftFunktion then .ausgenommen else .gebuehrt

/-! ## Beispiele und Sätze -/

/-- Beispiel: 15 Mitglieder (§ 2 Abs 1 lit a bis f, größte Zahl: 1 + 1 + 1 + 3 + 4 + 5). -/
theorem kjhr_quorum_15 : genugAnwesend 15 7 = false ∧ genugAnwesend 15 8 = true := by decide

/-- Beispiel: 15 Mitglieder, zwei Drittel der Mitglieder verlangen die Einberufung. -/
theorem kjhr_verlangen_15 : einberufungspflicht 15 9 true = some false ∧ einberufungspflicht 15 10 true = some true ∧
    einberufungspflicht 15 10 false = some false ∧ einberufungspflicht 15 16 true = none := by decide

/-- Beispiel: Mehr als 15 Mitglieder kann der Rat nicht haben (§ 2 Abs 1). -/
theorem kjhr_hoechstens_fuenfzehn :
    hoechstMitglieder = 15 ∧ beschlussfaehigAm ⟨2027, 1, 2⟩ 16 16 true false = none ∧
      einberufungspflicht 16 16 true = none ∧ beschlussfaehigAm ⟨2027, 1, 2⟩ 15 15 true false = some true := by decide

/-- Beispiel: Frühjahr 2020. Ein Verlangen am 1. 4. 2020: eine Einberufung am 22. 5. 2020 ist noch offen, am 2. 6. 2020 zu
    spät. Eine Niederschrift zur Sitzung vom 10. 3. 2020 ist am 28. 5. offen, am 3. 6. 2020 zu spät. -/
theorem kjhr_fruehjahr_2020 :
    einberufungBinnenDrei ⟨2020, 4, 1⟩ ⟨2020, 5, 22⟩ = .offen ∧ einberufungBinnenDrei ⟨2020, 4, 1⟩ ⟨2020, 6, 2⟩ = .nein ∧
      niederschriftFrist ⟨2020, 3, 10⟩ ⟨2020, 5, 28⟩ = .offen ∧ niederschriftFrist ⟨2020, 3, 10⟩ ⟨2020, 6, 3⟩ = .nein := by
  decide

/-- Beispiel: Vor dem 1. 10. 2013 sagt das Modell nichts, danach gilt die Regel. -/
theorem kjhr_beschlussfaehig_am :
    beschlussfaehigAm ⟨2013, 9, 30⟩ 15 8 true false = none ∧
      beschlussfaehigAm ⟨2013, 10, 1⟩ 15 8 true false = some true ∧ beschlussfaehigAm ⟨2013, 10, 1⟩ 15 16 true false = none ∧
      beschlussfaehigAm ⟨2013, 10, 1⟩ 15 8 false true = some true ∧ beschlussfaehigAm ⟨2013, 10, 1⟩ 15 8 false false = some false := by decide

/-- Beispiel: Gleichstand 4 zu 4 entscheidet die Vorsitzende (Stimme ja) und nicht die Mehrheit. -/
theorem kjhr_gleichstand_vorsitz : abstimmung 4 4 = .gleichstand ∧ beschlussMitVorsitz 4 4 true = true
    ∧ beschlussMitVorsitz 4 4 false = false := by decide

/-- Beispiel: 5 zu 4 ist angenommen, 4 zu 5 abgelehnt, unabhängig von der Vorsitzenden. -/
theorem kjhr_einfache_mehrheit : abstimmung 5 4 = .angenommen ∧ abstimmung 4 5 = .abgelehnt := by decide

/-- Beispiel: Zwei Drittel der abgegebenen Stimmen: 10 zu 5 genügt, 9 zu 6 nicht. -/
theorem kjhr_zusatzpunkt_zwei_drittel :
    zusatzpunktBeschlossen true 10 5 = true ∧ zusatzpunktBeschlossen true 9 6 = false ∧
      zusatzpunktBeschlossen false 10 5 = false ∧ zusatzpunktBeschlossen true 0 0 = false := by decide

/-- Beispiel: Bei Allfälligem steht § 5 Abs 4 einem Beschluss entgegen, beim sonstigen Punkt nicht. -/
theorem kjhr_allfaelliges_nie : beschlussVerboten .allfaelliges = true ∧ beschlussVerboten .sonstiger = false := by decide

/-- Beispiel: Sitzung am Montag, 22. 3. 2027: ein Antrag am Montag, 1. 3. (21 Tage vorher, Werktag), ist rechtzeitig, am 2. 3. nicht. -/
theorem kjhr_antrag_drei_wochen :
    antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ antragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 22⟩ = .nein := by
  decide

/-- Beispiel: Sitzung am Sonntag, 21. 3. 2027: der späteste Tag ist Sonntag, 28. 2. Der Samstag, 27. 2. gilt nach der
    Rechnung des Werktag-Bausteins als Werktag und ist sicher rechtzeitig; Sonntag, 28. 2. ist `offen` (Verschiebung nach vorn
    nicht entschieden); Montag, 1. 3. ist zu spät. -/
theorem kjhr_vorlauf_offen :
    antragRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 21⟩ = .ja ∧ antragRechtzeitig ⟨2027, 2, 28⟩ ⟨2027, 3, 21⟩ = .offen ∧
      antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 21⟩ = .nein := by
  decide

/-- Beispiel: Einladung für Montag, 22. 2. 2027: der späteste Tag ist Freitag, 12. 2. (zehn Tage); am 13. 2. ist sie zu spät. -/
theorem kjhr_einladung_zehn_tage :
    einladungRechtzeitig ⟨2027, 2, 12⟩ ⟨2027, 2, 22⟩ = .ja ∧ einladungRechtzeitig ⟨2027, 2, 13⟩ ⟨2027, 2, 22⟩ = .nein := by
  decide

/-- Beispiel: Sitzung am Mittwoch, 17. 2. 2027: der späteste Tag ist Sonntag, 7. 2.; Samstag, 6. 2. ist sicher rechtzeitig,
    Sonntag, 7. 2. ist `offen`, Montag, 8. 2. zu spät. -/
theorem kjhr_einladung_wochenende :
    einladungRechtzeitig ⟨2027, 2, 6⟩ ⟨2027, 2, 17⟩ = .ja ∧ einladungRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 17⟩ = .offen ∧
      einladungRechtzeitig ⟨2027, 2, 8⟩ ⟨2027, 2, 17⟩ = .nein := by
  decide

/-- Beispiel: Ein Verlangen am Sonntag, 7. 2. 2027 und eine Einberufung am Montag, 1. 3.: der 21. Tag ist Sonntag, 28. 2.;
    am Montag, 1. 3. ist es `offen`, am 2. 3. `nein`. -/
theorem einberufung_drei_wochen :
    einberufungBinnenDrei ⟨2027, 2, 7⟩ ⟨2027, 2, 28⟩ = .ja ∧ einberufungBinnenDrei ⟨2027, 2, 7⟩ ⟨2027, 3, 1⟩ = .offen ∧
      einberufungBinnenDrei ⟨2027, 2, 7⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide

/-- Beispiel: Sitzung am Montag, 1. 2. 2027: die Niederschrift ist am Montag, 1. 3. (28 Tage) rechtzeitig, am 2. 3. nicht. -/
theorem kjhr_niederschrift_vier_wochen :
    niederschriftFrist ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ niederschriftFrist ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide

/-- Beispiel: Nach der nächsten Sitzung ohne Einwendung gilt die Niederschrift als genehmigt; sonst ist es `offen`. -/
theorem kjhr_niederschrift_genehmigt :
    niederschriftGenehmigt true false = .ja ∧ niederschriftGenehmigt true true = .offen ∧
      niederschriftGenehmigt false false = .offen := by decide

/-- Beispiel: Mitglieder, die kraft Funktion bestellt sind, bekommen keine Entschädigung; die übrigen schon. -/
theorem kjhr_anspruch_beispiel : anspruch true true = .ausgenommen ∧ anspruch true false = .gebuehrt ∧
    anspruch false false = .keineTeilnahme := by decide

/-- Beispiel: Einladung am 12. 2. für den 22. 2. 2027 ist nur schriftlich (oder elektronisch) und mit Tagesordnung in Ordnung. -/
theorem kjhr_einladung_form :
    einladungOrdnungsgemaess ⟨2027, 2, 12⟩ ⟨2027, 2, 22⟩ true true = .ja ∧
      einladungOrdnungsgemaess ⟨2027, 2, 12⟩ ⟨2027, 2, 22⟩ false true = .nein ∧
      einladungOrdnungsgemaess ⟨2027, 2, 12⟩ ⟨2027, 2, 22⟩ true false = .nein := by decide

/-- Beispiel: rechtzeitiges schriftliches Verlangen eines Mitglieds; ob der Gegenstand in den Wirkungsbereich fällt, bleibt
    offen, wenn es offen ist. -/
theorem kjhr_auf_tagesordnung :
    aufTagesordnung true true .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧
      aufTagesordnung true true .offen ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .offen ∧
      aufTagesordnung true true .offen ⟨2027, 3, 2⟩ ⟨2027, 3, 22⟩ = .nein ∧
      aufTagesordnung false true .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .nein ∧
      aufTagesordnung true false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .nein := by decide

end AustrianLawLean.VbgKJHRGO
