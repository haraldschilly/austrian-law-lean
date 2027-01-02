import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Oö. Land- und forstwirtschaftliches Schulgesetz (Oö. LFSchG): Berufsschulpflicht, Befreiung und Verantwortung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Land- und forstwirtschaftliches Schulgesetz, Gesetzesnummer `10000543`,
Fassung in Kraft am 2. Jänner 2027 (Nachtabruf 1. Jänner 2027). Fassung: § 5 (`LOO40007164`, seit 1. Jänner 2011),
§ 7 (`LOO40023583`, seit 28. Juni 2022), § 8 (`LOO40023584`, seit 28. Juni 2022), § 9 (`LOO40019863`, seit 14. Juni 2019), § 6 (`LOO40016344`, seit 14. Februar 2015), § 96 (`LOO40002008`, seit 1. Jänner 2002);
abgerufen am 1. Jänner 2027.
Vor dem 14. Februar 2015 gibt `pflichtAm` kein Ergebnis (`none`), vor dem 28. Juni 2022 die übrigen Funktionen mit Stichtag.

Zitate:
* **§ 5 Abs 1**: „Land- und forstwirtschaftliche Lehrlinge haben die Berufsschule während des Lehrverhältnisses zu besuchen, soweit sie
  diese Schulpflicht nicht bereits vor Beginn des Lehrverhältnisses erfüllt haben.“
* **§ 5 Abs 2**: „Personen, die überwiegend in land- und forstwirtschaftlichen Berufen tätig sind, sind nach Erfüllung der allgemeinen
  Schulpflicht zum freiwilligen Berufsschulbesuch berechtigt.“
* **§ 7 Abs 1 Satz 1**: „Die Schulbehörde hat von Amts wegen oder über Ansuchen des für die Erfüllung der Schulpflicht Verantwortlichen
  physisch oder psychisch behinderte Jugendliche, denen der Schulbesuch nicht zumutbar ist, von der Schulpflicht ganz oder teilweise zu
  befreien.“
* **§ 7 Abs 1 Satz 2**: „Außerdem können Berufsschulpflichtige von der Schulbehörde von Amts wegen oder über Ansuchen … aus gesundheitlichen,
  wirtschaftlichen, sozialen oder sonstigen in ihrer Person liegenden Gründen vom Besuch der Berufsschule ganz oder teilweise … befreit
  werden.“
* **§ 8 Abs 1**: „Die Erziehungsberechtigten (§ 59) haben für die Erfüllung der Schulpflicht … zu sorgen. Minderjährige
  Berufsschulpflichtige treten hinsichtlich dieser Pflichten neben die Erziehungsberechtigten. Handelt es sich um volljährige und
  entscheidungsfähige Berufsschulpflichtige, so treffen sie diese Pflichten selbst. Sofern der Berufsschulpflichtige im Haushalt des
  Arbeitgebers (Lehrberechtigten) wohnt, tritt dieser hinsichtlich der im ersten Satz genannten Pflichten an die Stelle der
  Erziehungsberechtigten.“
* **§ 6 Abs 3**: „Die Berufsschulpflicht kann auch durch den Besuch nachstehender Schulen der gleichen Fachrichtung erfüllt werden“
* **§ 8 Abs 2 Satz 2**: „Bei einer länger als drei Tage dauernden Erkrankung kann der Schulleiter die Vorlage eines ärztlichen Zeugnisses
  verlangen.“
* **§ 8 Abs 3**: „Der Lehrberechtigte des Berufsschulpflichtigen hat Beginn und Ende des Beschäftigungsverhältnisses binnen zwei Wochen der
  Schulbehörde zu melden.“
* **§ 96 Abs 1**: „Wer der Meldepflicht gemäß § 8 Abs. 3 nicht nachkommt oder sonst den Bestimmungen des § 8 Abs. 1, 3 und 4 zuwiderhandelt,
  begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 720 Euro zu bestrafen.“

## Geltungsbeginn

Die Pflicht (§ 5, § 6 Abs 3) wird ab 14. Februar 2015 gerechnet (Fassung von § 6); vor diesem Tag gibt `pflichtAm` `none`. Befreiung,
Verantwortung, Zeugnis, Meldung und Strafe werden ab 28. Juni 2022 (Fassung von § 7 und § 8) gerechnet. Die früheren Fassungen sind nicht
gelesen.

## COVID-19

Die Meldefrist des § 8 Abs 3 wird erst ab 28. Juni 2022 gerechnet; die COVID-19-Fristenregeln vom März und April 2020 berühren sie nicht.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Normsuche ‚Oö. Land- und forstwirtschaftliches Schulgesetz‘, Verfassungsgerichtshof, Oberster Gerichtshof, Verwaltungsgerichtshof und
Landesverwaltungsgerichte, nur Rechtssätze): kein Rechtssatz gefunden. Das Modell folgt deshalb dem Wortlaut.

## Lesarten

* **Vor Beginn erfüllt (§ 5 Abs 1)**: Das Gesetz sagt nicht, wie die Schulpflicht vor Beginn des Lehrverhältnisses erfüllt wird. Das Modell
  nimmt die Erfüllung als Eingabe (`vorherErfuellt`).
* **Überwiegende Tätigkeit (§ 5 Abs 2)**: „Der Hauptteil der Arbeitskraft“ ist eine Wertung und wird als Eingabe genommen.
* **Befugnis, keine Pflicht (§ 7 Abs 1 Satz 2)**: „können … befreit werden“ ist eine Befugnis der Behörde. Das Modell gibt deshalb
  `befugnis`, nie `geboten`, wenn nur die persönlichen Gründe zutreffen. Die Befreiung von Amts wegen braucht kein Ansuchen; darum prüft das
  Modell weder das Ansuchen noch die Entscheidungsfähigkeit für Satz 2.
* **Volljährig ohne Entscheidungsfähigkeit (§ 8 Abs 1)**: Der Satz regelt nur Minderjährige und volljährige, entscheidungsfähige Personen.
  Für die übrigen sagt der Text nichts, das Ergebnis ist `offen`.

* **Zwei Wochen (§ 8 Abs 3)**: Das Gesetz sagt nicht, ob sich die Frist an einem Samstag, Sonntag oder Feiertag verlängert. Bis zum
  vierzehnten Tag ist die Meldung rechtzeitig; dazwischen bis zum nächsten Werktag ist sie `offen` (beide Enden gerechnet).

## Nicht modelliert

* **Besuch nach dem Ende der Lehre:** Nach § 43 Abs 1 darf die Berufsschule noch bis zum Ende dieses Unterrichtsjahres besucht werden
  (§ 44 Abs 2 Z 2); eine Pflicht folgt daraus nicht.
* Ausschluss (§ 51) und Befreiung von einzelnen Gegenständen (§ 29 Abs 3 mit § 7).
* § 6 Abs 1, 2, 4 bis 6 (Fachrichtung, Anordnung der Fachschule, Schulzeit in anderen Ländern, nicht öffentliche Schulen).
* § 7 Abs 1 Satz 2 „mit oder ohne Verpflichtung zur Ablegung von Prüfungen“.
* § 8 Abs 2 Satz 1 (Benachrichtigung ohne Aufschub), § 8 Abs 4 (Unterrichtsmittel nach Leistungsfähigkeit).
* § 9 (Zuweisung), § 96 Abs 2 (Privatschulen).
* § 10 bis § 95 (Schulorganisation, Unterricht, Prüfungen, Schulverhältnis); zur Aufnahme in die Fachschule siehe `OoeLFSchG.Fachschule`.
* Verordnungen unter dem Gesetz (Lehrpläne `10000559` und `20000240`, Leistungsbeurteilung `10000177`): nicht gelesen.

@nicht-modelliert 10000543/p6/abs1: welche Fachrichtung zu besuchen ist; das Modell fragt nur, ob die Pflicht besteht
@nicht-modelliert 10000543/p6/abs2: Ersatz-Fachrichtung, wie Abs 1
@nicht-modelliert 10000543/p6/abs4: Anordnung der Schulbehörde, eine Fachschule zu besuchen
@nicht-modelliert 10000543/p6/abs5: Anrechnung von Schulzeit aus einem anderen Bundesland, je Schulstufe zu prüfen
@nicht-modelliert 10000543/p6/abs6: private Schule ohne Öffentlichkeitsrecht mit jährlicher Prüfung
@nicht-modelliert 10000543/p8/abs4: Ausstattung mit Unterrichtsmitteln nach Leistungsfähigkeit
@nicht-modelliert 10000543/p96/t1: Überschrift
@nicht-modelliert 10000543/p96/abs2: Übertretungen beim Führen von Privatschulen und Schülerheimen

## Befunde

* **Schulweg ohne Grenze** (`befreiung`): Anders als § 23 Abs 4 des Kärntner Gesetzes nennt das Oö-Gesetz keine Zeit für einen zumutbaren
  Schulweg (§ 9 Abs 4 nennt nur bei der Zuweisung „die Entfernung der Berufsschule vom Beschäftigungsort“). Das Modell rechnet deshalb keine Zumutbarkeit nach Minuten.
* **Befugnis ist keine Pflicht** (`befreiung`): Gründe der Person ergeben bei § 7 Abs 1 Satz 2 eine Befugnis, keine Befreiung „zu befreien“.
* **Keine Altersgrenze**: Die gelesenen §§ 5 bis 9 nennen keine. Die Pflicht ist an das Lehrverhältnis geknüpft (§ 5 Abs 1).
* **Minderjährige haben Pflichten neben anderen** (`verantwortlich`): Der Jugendliche selbst ist neben den Erziehungsberechtigten verantwortlich;
  wohnt er beim Lehrberechtigten, tritt dieser an die Stelle der Erziehungsberechtigten.

-/

-- Modultabelle: §§ 5 bis 8 und 96 Oö. Land- und forstwirtschaftliches Schulgesetz (Berufsschulpflicht, Befreiung, Verantwortung, Meldung, Strafe) | `freiwillig_nur_nach_allgemeiner`, `behinderung_geboten`, `minderjaehrig_nie_allein`

namespace AustrianLawLean.OoeLFSchG.Berufsschulpflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen über eine Person (Eingaben, alle Pflichtfelder). -/
structure Lage where
  /-- § 5 Abs 1: land- und forstwirtschaftliches Lehrverhältnis besteht am Prüfungstag. -/
  lehrverhaeltnis : Bool
  /-- § 5 Abs 1: die Schulpflicht ist vor Beginn des Lehrverhältnisses erfüllt. -/
  vorherErfuellt : Bool
  /-- § 6 Abs 3: die Pflicht wird durch den Besuch einer dort genannten Fachschule der gleichen Fachrichtung erfüllt. -/
  durchFachschule : Bool
  /-- § 5 Abs 2: die allgemeine Schulpflicht ist erfüllt. -/
  allgemeineSchulpflichtErfuellt : Bool
  /-- § 5 Abs 2: überwiegend in land- und forstwirtschaftlichen Berufen tätig (Hauptteil der Arbeitskraft). Eine Wertung. -/
  hauptteilLandwirtschaft : Wertung

/-- Ergebnis der Berufsschulpflicht und der Berechtigung (§ 5). -/
inductive Pflicht where
  /-- Die Pflicht besteht während des Lehrverhältnisses (§ 5 Abs 1). -/
  | besteht
  /-- Die Pflicht ist vor Beginn des Lehrverhältnisses erfüllt (§ 5 Abs 1). -/
  | erfuelltVorLehrzeit
  /-- Die Pflicht wird durch eine Fachschule erfüllt (§ 6 Abs 3). -/
  | erfuelltDurchFachschule
  /-- Freiwilliger Berufsschulbesuch ist berechtigt (§ 5 Abs 2). -/
  | freiwilligBerechtigt
  /-- Der freiwillige Besuch setzt die erfüllte allgemeine Schulpflicht voraus (§ 5 Abs 2): noch nicht berechtigt. -/
  | nochNichtBerechtigt
  /-- Weder Lehrverhältnis noch überwiegende Tätigkeit in der Land- und Forstwirtschaft: keine Pflicht nach diesem Gesetz. -/
  | keinePflicht
  /-- Offen, weil die Tätigkeit eine Wertung ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Berufsschulpflicht nach § 5 Abs 1 und 2. Ein Lehrling ist pflichtig, außer er hat die Pflicht schon vor dem Lehrverhältnis erfüllt.
    Ohne Lehrverhältnis entscheidet die Berechtigung nach § 5 Abs 2 über den freiwilligen Besuch.

@key 10000543/p5/abs1
@key 10000543/p5/abs2
@key 10000543/p6/abs3 -/
def pflicht (l : Lage) : Pflicht :=
  if l.lehrverhaeltnis then
    if l.vorherErfuellt then .erfuelltVorLehrzeit else if l.durchFachschule then .erfuelltDurchFachschule else .besteht
  else if l.hauptteilLandwirtschaft = .nein then .keinePflicht
  else if l.allgemeineSchulpflichtErfuellt = false then .nochNichtBerechtigt
  else if l.hauptteilLandwirtschaft = .ja then .freiwilligBerechtigt
  else .offen

/-- Erster Tag, für den die Pflicht gerechnet wird (Fassung von § 6). -/
def pflichtFassungsbeginn : Datum := ⟨2015, 2, 14⟩

/-- Ergebnis der Pflicht am Tag `tag`; vor der Fassung `none`. -/
def pflichtAm (tag : Datum) (l : Lage) : Option Pflicht :=
  AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag pflichtFassungsbeginn tag (pflicht l)

/-! ## Befreiung (§ 7 Abs 1) -/

/-- Ergebnis der Befreiung nach § 7 Abs 1. -/
inductive Befreiung where
  /-- Die Schulbehörde hat zu befreien: behinderte Jugendliche, denen der Besuch nicht zumutbar ist (Satz 1). -/
  | geboten
  /-- Die Behörde kann befreien: persönliche Gründe (Satz 2). Eine Befugnis, keine Pflicht. -/
  | befugnis
  /-- Nicht berufsschulpflichtig: Satz 2 gilt nur für Berufsschulpflichtige. -/
  | nichtPflichtig
  /-- Weder Satz 1 noch Satz 2 trifft zu. -/
  | nichtBefugt
  /-- Offen, weil eine Wertung offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Satz 1 (behinderte Jugendliche, Besuch nicht zumutbar) verpflichtet zur Befreiung; Satz 2 (Gründe in der Person) gibt nur
    eine Befugnis. `jugendlich` ist eine Eingabe (das Gesetz nennt an der Stelle keine Altersgrenze). Solange offen ist, ob die Pflicht nach
    Satz 1 besteht, ist das Ergebnis `offen`, auch wenn die Befugnis nach Satz 2 feststeht.

@key 10000543/p7/abs1 -/
def befreiung (berufsschulpflichtig jugendlich : Bool) (behinderungUnzumutbar gruendePerson : Wertung) : Befreiung :=
  if berufsschulpflichtig = false then .nichtPflichtig
  else match Wertung.und (Wertung.ofBool jugendlich) behinderungUnzumutbar, gruendePerson with
  | .ja, _ => .geboten
  | .offen, _ => .offen
  | _, .ja => .befugnis
  | _, .offen => .offen
  | .nein, .nein => .nichtBefugt

/-- § 7 Abs 2: Eine Befreiung ist zu widerrufen, wenn die Voraussetzungen nicht mehr gegeben sind.

@key 10000543/p7/abs2 -/
def zuWiderrufen (voraussetzungenNochGegeben : Wertung) : Wertung := Wertung.nicht voraussetzungenNochGegeben

/-! ## Verantwortung (§ 8 Abs 1) -/

/-- Wer nach § 8 Abs 1 für die Erfüllung der Schulpflicht sorgt. -/
inductive Verantwortlich where
  /-- Volljährig und entscheidungsfähig: die Person selbst. -/
  | selbst
  /-- Minderjährig, nicht im Haushalt des Lehrberechtigten: die Erziehungsberechtigten, der Jugendliche neben ihnen. -/
  | erziehungsberechtigte
  /-- Minderjährig im Haushalt des Lehrberechtigten: der Lehrberechtigte tritt an die Stelle der Erziehungsberechtigten. -/
  | lehrberechtigter
  /-- Volljährig, nicht entscheidungsfähig: der Text sagt nichts. -/
  | offen
  deriving DecidableEq, Repr

/-- Verantwortung nach § 8 Abs 1. Der Satz regelt nur Minderjährige und volljährige, entscheidungsfähige Personen.

@key 10000543/p8/abs1 -/
def verantwortlich (minderjaehrig entscheidungsfaehig wohntBeimLehrberechtigten : Bool) : Verantwortlich :=
  if minderjaehrig then
    if wohntBeimLehrberechtigten then .lehrberechtigter else .erziehungsberechtigte
  else if entscheidungsfaehig then .selbst
  else .offen

/-- Die Fassung von § 7 und § 8 gilt seit dem 28. Juni 2022 (`LOO40023583`, `LOO40023584`). -/
def befreiungFassungsbeginn : Datum := ⟨2022, 6, 28⟩

/-- Befreiung am Tag `tag`; vor der Fassung `none`. -/
def befreiungAm (tag : Datum) (berufsschulpflichtig jugendlich : Bool) (behinderungUnzumutbar gruendePerson : Wertung) : Option Befreiung :=
  AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag befreiungFassungsbeginn tag
    (befreiung berufsschulpflichtig jugendlich behinderungUnzumutbar gruendePerson)

/-- Verantwortung am Tag `tag`; vor der Fassung `none`. -/
def verantwortlichAm (tag : Datum) (minderjaehrig entscheidungsfaehig wohntBeimLehrberechtigten : Bool) : Option Verantwortlich :=
  AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag befreiungFassungsbeginn tag
    (verantwortlich minderjaehrig entscheidungsfaehig wohntBeimLehrberechtigten)

/-! ## Zeugnis, Meldung und Strafe (§ 8, § 96) -/

/-- Darf der Schulleiter ein ärztliches Zeugnis verlangen (§ 8 Abs 2 Satz 2)? `tage` ist die Dauer der Erkrankung; bis drei Tage sagt der
    Satz nichts.

@key 10000543/p8/abs2 -/
def zeugnisVerlangbar (tage : Nat) : Wertung := if 3 < tage then .ja else .offen

/-- `zeugnisVerlangbar` am `stichtag`; vor der Fassung von § 8 `none`. -/
def zeugnisVerlangbarAm (stichtag : Datum) (tage : Nat) : Option Wertung :=
  AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag befreiungFassungsbeginn stichtag (zeugnisVerlangbar tage)

/-- Ist die Meldung des Lehrberechtigten vom Beginn oder Ende des Beschäftigungsverhältnisses (`ereignis`) am Tag `meldung` rechtzeitig
    (§ 8 Abs 3: binnen zwei Wochen)? Vor dem 28. Juni 2022 `none`.

@key 10000543/p8/abs3 -/
def meldungRechtzeitig (ereignis meldung : Datum) : Option Wertung :=
  if ereignis.lt befreiungFassungsbeginn then none
  else some (AustrianLawLean.Grundlagen.MaterielleFrist.inFristVerschiebungOffen AustrianLawLean.Grundlagen.Fristende.argKalender
    (ereignis.plusTage 14) meldung)

/-- Der Absatz des § 8, gegen den verstoßen wurde. -/
inductive Absatz where
  | abs1
  | abs2
  | abs3
  | abs4
  deriving DecidableEq, Repr

/-- Strafdrohung nach § 96 Abs 1. -/
inductive Strafdrohung where
  /-- Geldstrafe bis zum Betrag in Cent. -/
  | geldBis (cent : Nat)
  /-- § 96 Abs 1 nennt diesen Absatz nicht. Ob dasselbe Verhalten zugleich § 8 Abs 1 verletzt, ist nicht geprüft. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 96 Abs 1: Verstöße gegen § 8 Abs 1, 3 und 4 sind mit bis zu 720 Euro zu bestrafen. Vor dem 28. Juni 2022 `none`.

@key 10000543/p96/abs1 -/
def strafeAm (tag : Datum) (verletzt : Absatz) : Option Strafdrohung :=
  if tag.lt befreiungFassungsbeginn then none
  else some (match verletzt with
    | .abs2 => .nichtGenannt
    | _ => .geldBis 72000)

/-! ## Beweise -/

/-- Ausgewiesen (entfaltet die Definition). Wer die Schulpflicht vor Beginn des Lehrverhältnisses erfüllt hat, ist während des Lehrverhältnisses nicht mehr pflichtig (§ 5 Abs 1). -/
theorem vorher_erfuellt_nicht_pflichtig (l : Lage) (h1 : l.lehrverhaeltnis = true) (h2 : l.vorherErfuellt = true) :
    pflicht l = .erfuelltVorLehrzeit := by
  unfold pflicht
  simp [h1, h2]

/-- Ein Lehrling, der nicht vorher und nicht durch eine Fachschule erfüllt hat, ist pflichtig (§ 5 Abs 1, „soweit“; § 6 Abs 3). -/
theorem lehrling_pflichtig (l : Lage) (h1 : l.lehrverhaeltnis = true) (h2 : l.vorherErfuellt = false) (h3 : l.durchFachschule = false) :
    pflicht l = .besteht := by
  unfold pflicht
  simp [h1, h2, h3]

/-- Ohne die erfüllte allgemeine Schulpflicht gibt es keinen freiwilligen Berufsschulbesuch (§ 5 Abs 2). -/
theorem freiwillig_nur_nach_allgemeiner (l : Lage) (h1 : l.lehrverhaeltnis = false)
    (h2 : l.allgemeineSchulpflichtErfuellt = false) : pflicht l ≠ .freiwilligBerechtigt := by
  unfold pflicht
  simp only [h1, h2]
  cases l.hauptteilLandwirtschaft <;> simp

/-- Ausgewiesen (entfaltet die Definition): Ohne den Fall des Satzes 1 geben persönliche Gründe eine Befugnis, keine Pflicht zur
    Befreiung (§ 7 Abs 1 Satz 2). -/
theorem befugnis_keine_pflicht (j : Bool) : befreiung true j .nein .ja = .befugnis := by
  cases j <;> rfl

/-- Eine behinderte Jugendliche, der der Besuch nicht zumutbar ist, ist zu befreien (§ 7 Abs 1 Satz 1). -/
theorem behinderung_geboten (g : Wertung) : befreiung true true .ja g = .geboten := by
  cases g <;> rfl

/-- Minderjährige sind nie allein verantwortlich (nie `selbst`): Neben ihnen stehen die Erziehungsberechtigten oder an deren Stelle der
    Lehrberechtigte (§ 8 Abs 1 Satz 2 und 4). Dass sie daneben selbst verantwortlich sind, steckt in der Bedeutung der Konstruktoren. -/
theorem minderjaehrig_nie_allein (e : Bool) :
    verantwortlich true e false = .erziehungsberechtigte ∧ verantwortlich true e true = .lehrberechtigter := by
  cases e <;> exact ⟨rfl, rfl⟩

/-- Volljährig und nicht entscheidungsfähig: der Text sagt nichts, das Ergebnis ist `offen` (§ 8 Abs 1). -/
theorem volljaehrig_unentschieden_offen (w : Bool) : verantwortlich false false w = .offen := by
  cases w <;> rfl

/-! ## Beispiele -/

/-- Lehrling ohne Vorerfüllung und ohne Fachschule. -/
def musterLehrling : Lage := ⟨true, false, false, true, .nein⟩

example : pflicht musterLehrling = .besteht := rfl
/-- Anwendung der allgemeinen Sätze auf Daten. -/
example : pflicht musterLehrling = .besteht := lehrling_pflichtig musterLehrling rfl rfl rfl
example : befreiung true false .nein .ja = .befugnis := befugnis_keine_pflicht false
example : verantwortlich true true false = .erziehungsberechtigte := (minderjaehrig_nie_allein true).1
example : zuWiderrufen .nein = .ja := rfl
example : zuWiderrufen .ja = .nein := rfl
example : pflicht { musterLehrling with vorherErfuellt := true } = .erfuelltVorLehrzeit := rfl
example : pflicht { musterLehrling with durchFachschule := true } = .erfuelltDurchFachschule := rfl
example : pflicht ⟨false, false, false, true, .ja⟩ = .freiwilligBerechtigt := rfl
example : pflicht ⟨false, false, false, false, .ja⟩ = .nochNichtBerechtigt := rfl
example : pflicht ⟨false, false, false, false, .nein⟩ = .keinePflicht := rfl
example : pflicht ⟨false, false, false, true, .offen⟩ = .offen := rfl

/-- Befreiung: Befugnis, Pflicht, keine, nicht pflichtig. -/
example : befreiung true true .nein .ja = .befugnis := rfl
example : befreiung true true .nein .nein = .nichtBefugt := rfl
example : befreiung true true .ja .nein = .geboten := rfl
example : befreiung true false .ja .nein = .nichtBefugt := rfl
example : befreiung true false .ja .ja = .befugnis := rfl
example : befreiung true true .offen .nein = .offen := rfl
example : befreiung true true .offen .ja = .offen := rfl
example : befreiung false true .ja .ja = .nichtPflichtig := rfl

example : verantwortlich true true true = .lehrberechtigter := rfl
example : verantwortlich true true false = .erziehungsberechtigte := rfl
example : verantwortlich false true false = .selbst := rfl

/-- Zeugnis: drei Tage offen, vier Tage darf der Schulleiter es verlangen. -/
example : zeugnisVerlangbar 3 = .offen := rfl
example : zeugnisVerlangbar 4 = .ja := rfl
example : zeugnisVerlangbarAm ⟨2022, 6, 27⟩ 4 = none := by decide
example : zeugnisVerlangbarAm ⟨2022, 6, 28⟩ 4 = some .ja := by decide

/-- Meldung: Beschäftigung ab Montag, 1. März 2027; der 15. März ist der letzte Tag, der 16. zu spät. -/
example : meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel
/-- Ende am Samstag, 20. März 2027: bis Montag offen, Dienstag zu spät. -/
example : meldungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = some .offen := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 23⟩ = some .nein := by decide +kernel
example : meldungRechtzeitig ⟨2022, 6, 27⟩ ⟨2022, 7, 1⟩ = none := by decide +kernel

example : strafeAm ⟨2027, 1, 2⟩ .abs3 = some (.geldBis 72000) := by decide
example : strafeAm ⟨2027, 1, 2⟩ .abs2 = some .nichtGenannt := by decide

/-- Stichtage. -/
example : pflichtAm ⟨2015, 2, 13⟩ musterLehrling = none := by decide
example : pflichtAm ⟨2015, 2, 14⟩ musterLehrling = some .besteht := by decide
example : befreiungAm ⟨2022, 6, 27⟩ true true .ja .nein = none := by decide
example : befreiungAm ⟨2022, 6, 28⟩ true true .ja .nein = some .geboten := by decide
example : verantwortlichAm ⟨2022, 6, 27⟩ true true true = none := by decide

end AustrianLawLean.OoeLFSchG.Berufsschulpflicht
