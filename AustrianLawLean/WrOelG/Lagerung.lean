/-!
# Wiener Ölfeuerungsgesetz 2006: oberirdische Heizöl-Lagerung im Freien (§ 10) und Übergang für bestehende Anlagen (§ 24 Abs 3 und 4)

Fassung: RIS, Landesrecht Wien, in Kraft am 2. Jänner 2027 (Gesetzesnummer 20000059). Dokumentnummern: § 10 (`LWI40001376`), § 24 (`LWI40001390`). § 10 gilt in dieser Fassung seit 1. Jänner 2014, ebenso § 24 Abs 3 und 4.

Zitate (wörtlich, gekürzt mit […]):
* **§ 10 Abs 1** (`LWI40001376`): „Außerhalb von Gebäuden darf Öl in oberirdischen Lagerbehältern nur im Industriegebiet und auf Lagerplätzen und Ländeflächen gelagert werden:“
* **§ 10 Abs 1 lit a** (`LWI40001376`): „bei Mengen von 300 Liter bis 100.000 Liter bei Einhaltung eines Mindestabstandes von“, mit den Z 1 bis 3: „1 m zu öffnungslosen, brandabschnittsbildenden Wänden aus Baustoffen der Euroklasse des Brandverhaltens mindestens A2“, „5 m zu Öffnungen in Wänden gemäß Z 1“, „12 m zu sonstigen Wänden und zu brennbaren Lagerungen“.
* **§ 10 Abs 1 lit b** (`LWI40001376`): „bei Mengen über 100.000 Liter bis 200.000 Liter bei Einhaltung eines Mindestabstandes von“, mit den Z 1 bis 3: „5 m zu öffnungslosen, brandabschnittsbildenden Wänden aus Baustoffen der Euroklasse des Brandverhaltens mindestens A2“, „10 m zu Öffnungen in Wänden gemäß Z 1“, „25 m zu Wänden von Gebäuden in nicht brandabschnittsbildender Ausführung und zu brennbaren Lagerungen“.
* **§ 10 Abs 1 lit c** (`LWI40001376`): „in einer Menge von mehr als 200 000 l bei Einhaltung einer Schutzzone als frei zu haltender Bereich mit einer Breite von mindestens 25 m“.
* **§ 10 Abs 1 lit c, Satz 2** (`LWI40001376`): „In der Schutzzone dürfen keine brennbaren Gegenstände und Stoffe gelagert und keine Gebäude oder Gebäudeteile errichtet werden, die Aufenthaltsräume enthalten, der Lagerung brennbarer Stoffe dienen oder deren Außenwände in nicht feuerbeständiger Ausführung hergestellt sind.“
* **§ 10 Abs 2** (`LWI40001376`): „Zu Nachbargrenzen hat im Fall des Abs. 1 lit. a der einzuhaltende Mindestabstand 12 m, im Fall des Abs. 1 lit. b und c 25 m zu betragen.“
* **§ 24 Abs 3** (`LWI40001390`): „Nach den bisher geltenden gesetzlichen Bestimmungen rechtmäßig bestehende Anlagen werden durch die Bestimmungen dieses Gesetzes nicht berührt; es finden jedoch auf diese die Bestimmungen des § 5 Abs. 2 bis 5, §§ 6 bis 8, § 16 Abs. 1, 3, 6 und 7, § 20 Abs. 4 und 5 sowie § 21 Anwendung.“
* **§ 24 Abs 4 Satz 1** (`LWI40001390`): „Im Falle einer Vergrößerung der Nennwärmeleistung oder der Lagermenge bei einer nach den bisher geltenden Bestimmungen rechtmäßig bestehenden Anlage sind die Bestimmungen dieses Gesetzes anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Rechtsprechung: keine gefunden (Suche nach dem Gesetzestitel, Vwgh, Lvwg, Vfgh; Stand 2. Jänner 2027).

## Geltungsbeginn

§ 25: Das Gesetz trat einen Monat nach seiner Kundmachung in Kraft. Die Funktion mit Stichtag (`aussenAm`) antwortet vor dem 1. Jänner 2014 mit `none`; ältere Fassungen sind nicht gelesen.

## Rechtsprechung

Keine Rechtssätze zu den modellierten Stellen gefunden. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Im Freien nur im Industriegebiet, auf Lagerplätzen und Ländeflächen.** Das prüft `aussenErgebnis` zuerst (`ort_pflicht`). Für Mengen unter 300 l ist das eine Lesart (siehe unten). Ob ein Ort dieser Art vorliegt, ist Eingabe `ortOk`.
* **Die Mengenklassen haben eigene Abstände.** 300 bis 100 000 l: 1, 5 und 12 m; über 100 000 bis 200 000 l: 5, 10 und 25 m. Bei 100 000 l endet die erste Klasse, bei 100 001 l beginnt die zweite. Unter 300 l sagt § 10 zur Menge nichts (`nichtGeregelt`).
* **Brennbare Lagerungen zählen in beiden Klassen.** 12 m in Klasse a, 25 m in Klasse b. Eine Gebäudewand in nicht brandabschnittsbildender Ausführung braucht 25 m in Klasse b und fällt in Klasse a unter die sonstigen Wände (12 m).
* **Nicht jedes Objekt hat einen Abstand in jeder Klasse.** Andere sonstige Wände haben in Klasse b keinen genannten Abstand; ist eine solche Wand in der Nähe, ist das Ergebnis `nichtGeregelt`, nicht „zulässig“.
* **Die Nachbargrenze gilt in den Klassen a bis c.** 12 m in Klasse a, 25 m in b und c (`nachbargrenze_pflicht`). Unter 300 l und bei nicht vergrößerten Altanlagen wird sie nicht geprüft.
* **Das Gesetz gilt nur nachrangig.** Unterliegen Errichtung, Änderung oder Auflassung und Betrieb der Anlage bundesgesetzlichen oder anderen landesgesetzlichen Regelungen (§ 1 Abs 1, etwa Gewerberecht), ist es nicht anwendbar (`gesetzNichtAnwendbar`). Ob das so ist, ist Eingabe `andereRegelung` und hier nicht geprüft.
* **Über 200 000 l zählt die Schutzzone, nicht ein Abstand zu Objekten.** Die Zone ist frei von brennbaren Gegenständen und Stoffen und von gefährdeten Gebäuden (Satz 2). Das Modell nimmt die Zone als Eingabe `schutzzoneFrei` und prüft Objekte in dieser Klasse nicht einzeln (Lesart).
* **Bestehende Anlagen fallen nach § 24 Abs 3 nicht unter § 10**, außer bei Vergrößerung (§ 24 Abs 4). Dann gibt `aussenMitUebergang` `altanlageNichtAnwendbar` aus, nie `zulaessig`. § 5 Abs 2 bis 5, §§ 6 bis 8, § 16 Abs 1, 3, 6 und 7, § 20 Abs 4 und 5 sowie § 21 bleiben anwendbar und sind hier nicht geprüft.

Beispiele (beide Seiten der Grenze): 300 l und 299 l; 100 000 l und 100 001 l; Nachbargrenze 12 m und 11 m; Schutzzone frei und nicht frei; Ort außerhalb des Industriegebiets.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 10 Abs 1, Mengen unter 300 l: Der Einleitungssatz nennt den Ort ohne Menge, lit a beginnt bei 300 l. Das Modell wendet die Ortsregel auch
  darunter an (Lesart). Gegenlesart: Der Satz erlaubt und verbietet nur zusammen mit lit a bis c, kleinere Mengen erfasst er nicht; dann wäre auch
  der falsche Ort `nichtGeregelt`. § 1 Abs 3 nimmt Lagerungen bis zu 300 l innerhalb einer Wohn- oder Betriebseinheit samt Einlagerungsräumen aus,
  soweit nichts ausdrücklich bestimmt ist; ob ein Platz im Freien dazu gehören kann, sagt der Text nicht.
* § 10 Abs 1 lit b: Für andere Wände (keine Wand nach Z 1, keine Gebäudewand nach Z 3) nennt der Wortlaut in Klasse b keinen Abstand; das Modell lässt sie offen (`nichtGeregelt`).
* § 10 Abs 1 lit a und b: Die Abstände gelten für jedes Objekt in der Nähe; ob Öffnungen in derselben Wand gesondert zählen, ist die Eingabe.

## Nicht modelliert

* § 9 (Lagerung innerhalb von Gebäuden, Öllagerräume, Heizräume): nicht modelliert; dort liegen offene Fragen zur Addition von Kanistern und Behältern und zur Bauweise.
* § 10 Abs 3 bis 5 (Aufstellung gegen Brand, Verkehr und Schnee; Kunststoffbehälter im Freien; Auffangwanne): Eingaben ohne Rechtsfolge im Modell.
* § 11 bis § 21 (unterirdische Lager, Öllagerräume, Heizräume, Behälter, Leitungen, Brandschutz, Auflassung).
* § 24 Abs 1 (anhängige Verfahren), Abs 2 (Umrüstung der Heizölart), Abs 4 Satz 2 (Unterlagen und Abnahmebefund bei jeder anderen Änderung), Abs 5 (Nachrüstung innerhalb von fünf Jahren nach dem Inkrafttreten: einwandige unterirdische Behälter und nicht einsehbare Rohrleitungen, dazu nach Satz 2 die elektronische Überfüllsicherung; ob Satz 2 nur die Anlagen des Satzes 1 meint, ist offen).
* § 1 Abs 1 (ob Bundes- oder anderes Landesrecht vorgeht, ist Eingabe), § 1 Abs 2 (Bauordnung für Wien gilt subsidiär), § 1 Abs 3 (bis zu 300 l innerhalb einer Wohn- oder Betriebseinheit gilt das Gesetz nur, soweit es das ausdrücklich bestimmt) und § 23 (Strafbestimmungen; § 33a VStG findet keine Anwendung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 10 Wiener Ölfeuerungsgesetz 2006 (Lagerung im Freien) und § 24 Abs 3 und 4 (Übergang) | `aussenMitUebergang`, `aussenAm`

namespace AustrianLawLean.WrOelG.Lagerung

/-- Ergebnis einer Prüfung nach diesem Gesetz. `nichtGeregelt` heißt: das Gesetz sagt für den
Fall nichts, oder die Eingaben reichen nicht aus. Es heißt nie „erlaubt“. -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig
  | nichtGeregelt
  | altanlageNichtAnwendbar
  /-- § 1 Abs 1: Die Anlage unterliegt Bundes- oder anderem Landesrecht; über zulässig oder nicht sagt dieses Gesetz dann nichts. -/
  | gesetzNichtAnwendbar
  deriving DecidableEq, Repr

/-- Beginn der hier modellierten Fassung von § 10 (1. Jänner 2014), als Datum JJJJMMTT.
@nicht-modelliert 20000059/p10@LWI40001376/abs3: Aufstellung gegen Brand, Verkehr und Schnee; die Eingaben reichen dafür nicht.
@nicht-modelliert 20000059/p10@LWI40001376/abs4: Kunststoffbehälter im Freien; die Eignung ist eine Tatsache, die das Modell nicht prüft.
@nicht-modelliert 20000059/p10@LWI40001376/abs5: Auffangwanne ohne Bodenablauf und Fassungsvermögen.
@nicht-modelliert 20000059/p24@LWI40001390/abs1: anhängige Verfahren vor dem Inkrafttreten.
@nicht-modelliert 20000059/p24@LWI40001390/abs2: Umrüstung der Heizölart innerhalb von zwei Jahren.
@nicht-modelliert 20000059/p24@LWI40001390/abs4/satz2: Unterlagen und Abnahmebefund bei jeder anderen Änderung.
@nicht-modelliert 20000059/p24@LWI40001390/abs5: Frist von fünf Jahren für einwandige Behälter und Rohrleitungen. -/
def fassungBeginn : Nat := 20140101

/-- Mengenklassen des § 10 Abs 1 für die Lagerung im Freien. `none` unter 300 l: § 10 sagt dort nichts zur Menge. -/
inductive Mengenklasse where
  | a
  | b
  | c
  deriving DecidableEq, Repr

/-- Einordnung der Menge: 300 bis 100 000 l (a), über 100 000 bis 200 000 l (b), über 200 000 l (c). -/
def mengenklasse (liter : Nat) : Option Mengenklasse :=
  if liter < 300 then none
  else if liter ≤ 100000 then some .a
  else if liter ≤ 200000 then some .b
  else some .c

/-- Pflichtabstand zu einer öffnungslosen, brandabschnittsbildenden Wand (§ 10 Abs 1 lit a Z 1, lit b Z 1). -/
def pflichtWandOeffnungslos : Mengenklasse → Option Nat
  | .a => some 1
  | .b => some 5
  | .c => none

/-- Pflichtabstand zu Öffnungen in solchen Wänden (§ 10 Abs 1 lit a Z 2, lit b Z 2). -/
def pflichtWandMitOeffnung : Mengenklasse → Option Nat
  | .a => some 5
  | .b => some 10
  | .c => none

/-- Pflichtabstand zu „sonstigen Wänden und zu brennbaren Lagerungen“ (§ 10 Abs 1 lit a Z 3). Klasse b nennt dafür keinen Abstand. -/
def pflichtSonstigeWand : Mengenklasse → Option Nat
  | .a => some 12
  | .b => none
  | .c => none

/-- Pflichtabstand zu Wänden von Gebäuden in nicht brandabschnittsbildender Ausführung. In Klasse a ist eine solche Wand
eine „sonstige Wand“ (§ 10 Abs 1 lit a Z 3), in Klasse b nennt sie lit b Z 3. -/
def pflichtGebaeudewand : Mengenklasse → Option Nat
  | .a => some 12
  | .b => some 25
  | .c => none

/-- Pflichtabstand zu brennbaren Lagerungen (§ 10 Abs 1 lit a Z 3 und lit b Z 3). -/
def pflichtBrennbareLagerung : Mengenklasse → Option Nat
  | .a => some 12
  | .b => some 25
  | .c => none

/-- Nachbargrenze (§ 10 Abs 2): 12 m in Klasse a, 25 m in b und c. -/
def nachbargrenzeM : Mengenklasse → Nat
  | .a => 12
  | .b => 25
  | .c => 25

/-- Ergebnis eines einzelnen Abstands. `none` als Eingabe heißt: kein solches Objekt in der Nähe. -/
def pruefeAbstand (pflicht : Option Nat) (abstand : Option Nat) : Ergebnis :=
  match abstand with
  | none => .zulaessig
  | some d =>
    match pflicht with
    | none => .nichtGeregelt
    | some r => if decide (r ≤ d) then .zulaessig else .unzulaessig

/-- Das schwerste Ergebnis gewinnt: unzulässig vor nicht geregelt vor zulässig. -/
def kombiniere (xs : List Ergebnis) : Ergebnis :=
  if xs.any (fun e => decide (e = .unzulaessig)) then .unzulaessig
  else if xs.any (fun e => decide (e = .nichtGeregelt)) then .nichtGeregelt
  else .zulaessig

/-- Eingaben für die Lagerung im Freien (§ 10). Die Abstände werden von der Auffangwanne bzw. der Außenwand gemessen.
Jeder Abstand ist `none`, wenn dieses Objekt nicht in der Nähe liegt. Alle Felder sind Pflicht.

* `andereRegelung`: Die Anlage unterliegt bundesgesetzlichen oder anderen landesgesetzlichen Regelungen (§ 1 Abs 1).
* `dWandOeffnungslos`: öffnungslose, brandabschnittsbildende Wand aus Baustoffen mindestens der Euroklasse A2.
* `dWandMitOeffnung`: Öffnung in einer solchen Wand.
* `dSonstigeWand`: jede andere Wand, die keine Gebäudewand in nicht brandabschnittsbildender Ausführung ist.
* `dGebaeudewand`: Wand eines Gebäudes in nicht brandabschnittsbildender Ausführung.
* `dBrennbareLagerung`: brennbare Lagerung. -/
structure Aussen where
  andereRegelung : Bool
  liter : Nat
  ortOk : Bool
  dWandOeffnungslos : Option Nat
  dWandMitOeffnung : Option Nat
  dSonstigeWand : Option Nat
  dGebaeudewand : Option Nat
  dBrennbareLagerung : Option Nat
  dNachbar : Nat
  schutzzoneFrei : Bool

/-- @key 20000059/p10@LWI40001376/abs2
§ 10 Abs 1 und 2: Ort zuerst, dann die Mengenklasse mit allen Abständen zu den Objekten und zur Nachbargrenze.
Die Ortsprüfung gilt auch unter 300 l (Lesart; Gegenlesart im Modulkopf: dort `nichtGeregelt`).
Klasse c: die Schutzzone und die Nachbargrenze (Lesart: die Objekte in der Zone sind durch die Schutzzone erfasst). -/
def aussenErgebnis (x : Aussen) : Ergebnis :=
  if x.andereRegelung then .gesetzNichtAnwendbar
  else if !x.ortOk then .unzulaessig
  else match mengenklasse x.liter with
    | none => .nichtGeregelt
    | some .c =>
      kombiniere [ (if x.schutzzoneFrei then .zulaessig else .unzulaessig),
                   pruefeAbstand (some (nachbargrenzeM .c)) (some x.dNachbar) ]
    | some k =>
      kombiniere [ pruefeAbstand (pflichtWandOeffnungslos k) x.dWandOeffnungslos,
                   pruefeAbstand (pflichtWandMitOeffnung k) x.dWandMitOeffnung,
                   pruefeAbstand (pflichtSonstigeWand k) x.dSonstigeWand,
                   pruefeAbstand (pflichtGebaeudewand k) x.dGebaeudewand,
                   pruefeAbstand (pflichtBrennbareLagerung k) x.dBrennbareLagerung,
                   pruefeAbstand (some (nachbargrenzeM k)) (some x.dNachbar) ]

/-- @key 20000059/p24@LWI40001390/abs3
@key 20000059/p24@LWI40001390/abs4/satz1
§ 24 Abs 3 und 4: Eine rechtmäßig bestehende Anlage fällt nicht unter § 10, außer bei Vergrößerung der Nennwärmeleistung
oder der Lagermenge (`vergroessert`). Sonst prüft `aussenErgebnis` nach § 10. -/
def aussenMitUebergang (altRechtmaessig vergroessert : Bool) (x : Aussen) : Ergebnis :=
  if altRechtmaessig && !vergroessert then .altanlageNichtAnwendbar else aussenErgebnis x

/-- @key 20000059/p10@LWI40001376/abs1
§ 10 Abs 1 Satz 1: Ort der Lagerung im Freien. Ohne Ort keine Lagerung nach dieser Vorschrift. -/
theorem ort_pflicht (x : Aussen) (hr : x.andereRegelung = false) (h : x.ortOk = false) :
    aussenErgebnis x = .unzulaessig := by
  unfold aussenErgebnis
  simp [hr, h]

/-- @key 20000059/p10@LWI40001376/abs1
Eine Lagerung über 200 000 l ohne frei gehaltene Schutzzone ist nicht zulässig (§ 10 Abs 1 lit c). -/
theorem schutzzone_pflicht (x : Aussen) (hr : x.andereRegelung = false) (h1 : x.ortOk = true) (h2 : mengenklasse x.liter = some .c)
    (h3 : x.schutzzoneFrei = false) : aussenErgebnis x = .unzulaessig := by
  unfold aussenErgebnis
  simp [hr, h1, h2, h3, kombiniere]

/-- @key 20000059/p24@LWI40001390/abs3
Bestehende Anlagen fallen nach § 24 Abs 3 nicht unter § 10, solange sie nicht vergrößert werden. -/
theorem altanlage_nicht_pruefung (x : Aussen) :
    aussenMitUebergang true false x = .altanlageNichtAnwendbar := by
  simp [aussenMitUebergang]

/-- @key 20000059/p10@LWI40001376/abs2
§ 10 Abs 2: In jeder Mengenklasse ist eine zu nahe Nachbargrenze unzulässig, wenn das Gesetz anwendbar ist. -/
theorem nachbargrenze_pflicht (x : Aussen) (k : Mengenklasse) (hr : x.andereRegelung = false)
    (hk : mengenklasse x.liter = some k) (h : x.dNachbar < nachbargrenzeM k) : aussenErgebnis x = .unzulaessig := by
  have hn : pruefeAbstand (some (nachbargrenzeM k)) (some x.dNachbar) = .unzulaessig := by
    simp [pruefeAbstand, Nat.not_le.mpr h]
  unfold aussenErgebnis
  cases ho : x.ortOk
  · simp [hr]
  · cases k <;> simp [hr, hk, hn, kombiniere]

/-- Stichtag: vor dem 1. Jänner 2014 gibt es kein Ergebnis (`none`). -/
def aussenAm (stichtag : Nat) (altRechtmaessig vergroessert : Bool) (x : Aussen) : Option Ergebnis :=
  if stichtag < fassungBeginn then none else some (aussenMitUebergang altRechtmaessig vergroessert x)

/-! ## Beispiele -/

private def beispielAussen (liter : Nat) (ortOk : Bool) (wOeff : Option Nat) (dNachbar : Nat) (frei : Bool) : Aussen :=
  ⟨false, liter, ortOk, wOeff, none, none, none, none, dNachbar, frei⟩

example : mengenklasse 299 = none := by decide
example : mengenklasse 300 = some .a := by decide
example : mengenklasse 100000 = some .a := by decide
example : mengenklasse 100001 = some .b := by decide
example : mengenklasse 200000 = some .b := by decide
example : mengenklasse 200001 = some .c := by decide

example : aussenErgebnis (beispielAussen 150000 true (some 5) 25 true) = .zulaessig := by decide
example : aussenErgebnis (beispielAussen 150000 true (some 4) 25 true) = .unzulaessig := by decide
example : aussenErgebnis (beispielAussen 100000 true (some 1) 12 true) = .zulaessig := by decide
example : aussenErgebnis (beispielAussen 100000 true (some 0) 12 true) = .unzulaessig := by decide
example : aussenErgebnis (beispielAussen 100001 true (some 4) 25 true) = .unzulaessig := by decide
example : aussenErgebnis (beispielAussen 100001 true (some 5) 25 true) = .zulaessig := by decide
example : aussenErgebnis (beispielAussen 100000 true (some 5) 11 true) = .unzulaessig := by decide
example : aussenErgebnis (beispielAussen 100000 true (some 5) 12 true) = .zulaessig := by decide
example : aussenErgebnis (beispielAussen 100000 false (some 5) 25 true) = .unzulaessig := by decide
example : aussenErgebnis (beispielAussen 299 true none 0 true) = .nichtGeregelt := by decide
-- Unter 300 l am falschen Ort: nach der Lesart des Modells `unzulaessig`; nach der Gegenlesart wäre es `nichtGeregelt` wie in der Zeile davor.
example : aussenErgebnis (beispielAussen 299 false none 0 true) = .unzulaessig := by decide
example : aussenErgebnis (beispielAussen 250000 true none 25 true) = .zulaessig := by decide
example : aussenErgebnis (beispielAussen 250000 true none 25 false) = .unzulaessig := by decide
example : aussenErgebnis (beispielAussen 250000 true none 24 true) = .unzulaessig := by decide

example : aussenMitUebergang true false (beispielAussen 150000 false none 0 true) = .altanlageNichtAnwendbar := by decide
example : aussenMitUebergang true true (beispielAussen 150000 true (some 5) 25 true) = .zulaessig := by decide
example : aussenMitUebergang false false (beispielAussen 150000 true (some 4) 25 true) = .unzulaessig := by decide

example : aussenAm 20131231 false false (beispielAussen 150000 true (some 5) 25 true) = none := by decide
example : aussenAm 20140101 false false (beispielAussen 150000 true (some 5) 25 true) = some .zulaessig := by decide

-- Brennbare Lagerung: Klasse a 12 m, Klasse b 25 m.
example : aussenErgebnis ⟨false, 100000, true, none, none, none, none, some 0, 25, true⟩ = .unzulaessig := by decide
example : aussenErgebnis ⟨false, 100000, true, none, none, none, none, some 12, 25, true⟩ = .zulaessig := by decide
example : aussenErgebnis ⟨false, 150000, true, none, none, none, none, some 24, 25, true⟩ = .unzulaessig := by decide
-- Gebäudewand ohne Brandabschnitt: Klasse a 12 m, Klasse b 25 m. Andere Wand: in Klasse b kein Abstand genannt.
example : aussenErgebnis ⟨false, 100000, true, none, none, none, some 11, none, 25, true⟩ = .unzulaessig := by decide
example : aussenErgebnis ⟨false, 150000, true, none, none, none, some 25, none, 25, true⟩ = .zulaessig := by decide
example : aussenErgebnis ⟨false, 100000, true, none, none, some 12, none, none, 25, true⟩ = .zulaessig := by decide
example : aussenErgebnis ⟨false, 150000, true, none, none, some 1, none, none, 25, true⟩ = .nichtGeregelt := by decide
example : aussenErgebnis ⟨false, 100000, true, none, some 4, none, none, none, 25, true⟩ = .unzulaessig := by decide
-- § 1 Abs 1: Bundes- oder anderes Landesrecht geht vor.
example : aussenErgebnis ⟨true, 150000, true, some 5, none, none, none, none, 25, true⟩ = .gesetzNichtAnwendbar := by decide
-- Anwendung der allgemeinen Sätze.
example : aussenErgebnis ⟨false, 5000, false, none, none, none, none, none, 30, true⟩ = .unzulaessig := ort_pflicht _ rfl rfl
example : aussenErgebnis ⟨false, 250000, true, none, none, none, none, none, 30, false⟩ = .unzulaessig :=
  schutzzone_pflicht _ rfl rfl (by decide) rfl
example : aussenErgebnis ⟨false, 5000, true, none, none, none, none, none, 11, true⟩ = .unzulaessig :=
  nachbargrenze_pflicht _ .a rfl (by decide) (by decide)

example : nachbargrenzeM .a = 12 ∧ nachbargrenzeM .b = 25 := by decide
example : Ergebnis.zulaessig ≠ Ergebnis.nichtGeregelt := by decide

end AustrianLawLean.WrOelG.Lagerung
