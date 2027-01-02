import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Volksbefragungsgesetz: Anlass, Anordnung und Inhalt der Verordnung (§§ 1, 2 K-VbefrG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der Fassung vom 2. Jänner 2027 (Gesetz Nr. 10000058 „Kärntner Volksbefragungsgesetz – K-VbefrG“,
LGBl. Nr. 30/1975). Dokumentnummern: § 1 `LKT40011598` (seit 1. 1. 2018; davor `LKT12000453`), § 2 `LKT12000454` (seit 19. 3. 1975,
unverändert). Zitate (wörtlich, RIS):

* **§ 1 Abs 1:** „… kann die Landesregierung durch Verordnung eine Volksbefragung anordnen.“
* **§ 1 Abs 2:** „Eine Volksbefragung ist anzuordnen, wenn dies a) der Landtag beschließt oder b) mindestens ein Drittel der Mitglieder des
  Landtages verlangt oder c) mindestens 7.500 zum Landtag wahlberechtigte Personen verlangen.“
* **§ 1 Abs 3:** „Von einer Volksbefragung sind diejenigen Gegenstände aus dem selbständigen Wirkungsbereich des Landes ausgeschlossen, die
  ausschließlich eine individuelle behördliche Entscheidung erfordern.“
* **§ 2 Abs 2:** „… daß eine Beantwortung entweder mit “Ja” oder “Nein” oder die Zustimmung zu einer von höchstens drei zur Wahl gestellten
  Entscheidungsmöglichkeiten erfolgen kann.“
* **§ 2 Abs 3:** „Der Tag der Abstimmung ist auf einen Sonntag oder Feiertag festzusetzen. Die Durchführung einer Volksbefragung darf nicht
  auf einen Tag festgelegt werden, an dem eine Wahl in einen allgemeinen Vertretungskörper stattfindet.“
* **§ 2 Abs 4:** „Der Stichtag darf nicht vor dem Tag der Anordnung der Volksbefragung liegen.“
* **§ 2 Abs 6:** „… ist außer im Landesgesetzblatt auch vom Bürgermeister spätestens sechs Wochen vor dem Abstimmungstag ortsüblich, jedenfalls
  aber durch öffentlichen Anschlag an der Amtstafel der Gemeinde, kundzumachen.“

Rechtsprechung: siehe Abschnitt „Rechtsprechung“ unten.

## Geltungsbeginn

Die Modelle rechnen mit der Fassung des § 1 seit dem 1. Jänner 2018. Für Volksbefragungen, deren Anordnung davor liegt, gibt
`anordnung` `offen` aus, weil die frühere Fassung des § 1 (`LKT12000453`) hier nicht geprüft ist. § 2 ist seit 1975 unverändert.

## Befunde

* **Ein Landtagsbeschluss ist eine Pflicht, ein Ermessen gibt es nur ohne Anlass (`anordnung`).** Der Landtag (Abs 2 lit a) und ein Drittel
  der Mitglieder (lit b) verpflichten die Landesregierung. Ohne einen dieser Anlässe und ohne das Volksverlangen nach lit c steht die Anordnung
  im Ermessen (Abs 1 „kann“). Der Fall lit c kommt erst nach einer Entscheidung der Landeswahlbehörde zustande (§ 5 Abs 5); diese Entscheidung
  ist hier eine Eingabe, nicht berechnet (siehe `Antrag.lean`).
* **Feststehend schlägt offen (§ 1 Abs 1 und 3).** Gegenstände außerhalb des selbständigen Wirkungsbereichs des Landes und Gegenstände, die nur
  eine individuelle Entscheidung verlangen, scheiden aus, auch mit einem Landtagsbeschluss (`individuell_ausgeschlossen`). Steht eines nicht
  fest, ist das Ergebnis `offen`, nicht `pflicht`.
* **Sechs Wochen sind 42 Tage zurück, ohne Verschiebung (`kundmachungRechtzeitig`).** Das Gesetz verbietet die Verschiebung durch Sonntage und
  Feiertage (§ 18b seit 20. 10. 2026, § 87 Abs 1 K-LTWO `LKT40021291`: „Der Beginn und Lauf einer in diesem Gesetze vorgesehenen Frist wird
  durch Sonntage oder andere gesetzliche Feiertage nicht behindert. Das gleiche gilt für Samstage und den Karfreitag.“). Die Grenze ist ein
  fester Tag; Beispiel: Abstimmungstag Sonntag 7. 3. 2027, Grenze Sonntag 24. 1. 2027. Liegt die Grenze vor dem 20. 10. 2026 auf einem freien
  Tag, ist eine Kundmachung bis zum nächsten Werktag `offen`, weil § 18b damals nicht galt. Die Frist richtet sich an den Bürgermeister; für das
  Landesgesetzblatt nennt § 2 Abs 6 keine.
* **Sonntag oder Feiertag, aber nicht am Wahltag (`abstimmungstagZulaessig`).** Der Wahltag ist eine Tatsache, die die Eingabe liefern muss.
* **Zwei oder drei Entscheidungsmöglichkeiten (`antwortenZulaessig`).** Ja/Nein ist die Zahl 2, die Zahl 3 kommt nach § 11 Abs 3 lit d dazu.

**Annahmen (Lesarten):**
(1) „Ja“ und „Nein“ zählen als zwei Entscheidungsmöglichkeiten (§ 2 Abs 2, § 11 Abs 3 lit c und d).
(2) Ein Feiertag ist ein gesetzlicher Feiertag nach § 7 ARG (Modul `ARG.Feiertage`).
(3) Die Landesregierung ordnet nur an; Sachverhalte, die § 5 Abs 2 prüft, sind hier nicht berechnet.
(4) ‚Von besonderer Bedeutung‘ (§ 1 Abs 1) wird nicht geprüft; das Ergebnis setzt voraus, dass der Gegenstand das ist.

## Rechtsprechung

VfGH 9. 12. 2025, V218/2025 (V218/2025-14), ECLI:AT:VFGH:2025:V218.2025, Sammlungsnummer 20761: Die Verordnung der Kärntner
Landesregierung über eine Volksbefragung über Windkraftanlagen auf Bergen und Almen wurde aufgehoben, wegen einer wertenden Beifügung in der
Frage. »Die damit lediglich selektive Hervorhebung eines einzelnen – mit dem Verbot von Windkraftanlagen verbundenen – Interesses ist geeignet,
die Antwort auf die Fragestellung in eine bestimmte Richtung zu lenken.« Das ist ein Rechtssatz über § 2 Abs 2 (Auslegung), nicht bloß der Wortlaut.
VfGH 9. 12. 2025, WIII1/2025, ECLI:AT:VFGH:2025:WIII1.2025: Das Verfahren der Volksbefragung vom 12. 1. 2025 wurde zur Gänze aufgehoben (Anlassfall).
Das Modell übernimmt den Satz als Eingabe `formulierung` (Pflichtangabe, keine Voreinstellung); die Folge der Aufhebung rechnet es nicht.

## Nicht modelliert

@nicht-modelliert 10000058/p1/abs2a: Frage und Abstimmungsgebiet im Landtagsbeschluss sind Eingaben, ihre Form wird nicht geprüft
@nicht-modelliert 10000058/p1/abs4: Abstimmungsgebiet (regional oder ganzes Land) ist Eingabe; die Regel wird nicht geprüft
@nicht-modelliert 10000058/p1/abs5: Gesetzesvorschlag zum Untergang einer Gemeinde und Volksbefragung davor; keine Rechnung
@nicht-modelliert 10000058/p2/abs5: mehrere Volksbefragungen am selben Tag sind erlaubt; Folgen nur im Abstimmungsverfahren (§ 14 Abs 9), nicht hier
-/

-- Modultabelle: §§ 1, 2 K-VbefrG (Anlass, Pflicht und Ermessen, Inhalt und Kundmachung der Verordnung) | `individuell_ausgeschlossen`, `kundmachungRechtzeitig`

namespace AustrianLawLean.KtnVolksbefragung.Anordnung

open AustrianLawLean.Grundlagen

/-- Der Anlass des § 1 Abs 2 K-VbefrG. -/
inductive Anlass where
  /-- § 1 Abs 2 lit a: der Landtag beschließt die Volksbefragung (mit Frage und Abstimmungsgebiet nach Abs 2a). -/
  | landtagsbeschluss
  /-- § 1 Abs 2 lit b: mindestens ein Drittel der Mitglieder des Landtages verlangt sie (Abs 2b: nur ein Verlangen je Mitglied). -/
  | drittelVerlangen
  /-- § 1 Abs 2 lit c: mindestens 7 500 wahlberechtigte Personen verlangen sie; festgestellt nach § 5 Abs 5. -/
  | volksverlangen
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung nach § 1 Abs 1 bis 3. -/
inductive Anordnung where
  /-- Die Landesregierung muss die Volksbefragung anordnen (§ 1 Abs 2). -/
  | pflicht
  /-- Die Landesregierung kann anordnen (§ 1 Abs 1), es liegt kein Anlass vor. -/
  | ermessen
  /-- Der Gegenstand scheidet aus (§ 1 Abs 3). -/
  | ausgeschlossen
  /-- Nicht entschieden: die Ausschlussfrage des § 1 Abs 3 oder die Fassungsfrage vor 2018 ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 1 bis 3 K-VbefrG. `anlass` ist der Anlass des Abs 2 (`none`, wenn keiner vorliegt); `wirkungsbereichLand`: der Gegenstand liegt
    im selbständigen Wirkungsbereich des Landes (Abs 1); `individuell`: er verlangt nur eine individuelle behördliche Entscheidung (Abs 3).
    Beides sind Pflichtangaben. Die Fassungsfrage vor 2018 gibt `offen` aus; sie wird mit dem Tag der Anordnung geprüft.
    @key 10000058/p1/abs1
    @key 10000058/p1/abs2/satz1
    @key 10000058/p1/abs2/lita
    @key 10000058/p1/abs2/litb
    @key 10000058/p1/abs2/litc
    @key 10000058/p1/abs3 -/
def anordnung (anlass : Option Anlass) (wirkungsbereichLand individuell : Wertung.Wertung) (anordnungstag : Datum) : Anordnung :=
  if Datum.lt anordnungstag ⟨2018, 1, 1⟩ then .offen
  else match wirkungsbereichLand, individuell with
    | .nein, _ => .ausgeschlossen
    | _, .ja => .ausgeschlossen
    | .ja, .nein => match anlass with
      | some _ => .pflicht
      | none => .ermessen
    | _, _ => .offen

/-- § 2 Abs 3 K-VbefrG: Der Abstimmungstag ist ein Sonntag oder Feiertag, und an ihm findet keine Wahl in einen allgemeinen
    Vertretungskörper statt. Feiertage nach `ARG.Feiertage.istFeiertag`.
    @key 10000058/p2/abs3 -/
def abstimmungstagZulaessig (abstimmungstag : Datum) (wahlAnDiesemTag : Bool) : Bool :=
  (AustrianLawLean.ARG.Feiertage.istSonntag abstimmungstag || AustrianLawLean.ARG.Feiertage.istFeiertag abstimmungstag)
    && !wahlAnDiesemTag

/-- § 2 Abs 4 K-VbefrG: Der Stichtag liegt nicht vor dem Tag der Anordnung.
    @key 10000058/p2/abs4 -/
def stichtagZulaessig (stichtag anordnungstag : Datum) : Bool :=
  !(Datum.lt stichtag anordnungstag)

/-- § 2 Abs 2 K-VbefrG (Zahl der Möglichkeiten; die Zahl 2 und 3 nach § 11 Abs 3 lit c und d): zwei Entscheidungsmöglichkeiten (Ja/Nein)
    oder drei. Dass die Frage kurz, sachlich, eindeutig und ohne wertende Beifügung formuliert ist, ist eine Eingabe im Feld `formulierung` (VfGH V218/2025).
    @key 10000058/p2/abs2 -/
def antwortenZulaessig (anzahl : Nat) : Bool :=
  anzahl == 2 || anzahl == 3

/-- § 2 Abs 6 K-VbefrG: die Kundmachung ist spätestens sechs Wochen vor dem Abstimmungstag vorzunehmen, also 42 Tage vorher.
    Zurückgerechnet ohne Verschiebung: § 18b verweist auf § 87 K-LTWO. § 18b gilt seit 20. 10. 2026; liegt die Grenze davor auf einem freien Tag,
    ist eine Kundmachung bis zum nächsten Werktag `offen`. Vor dem Jahr 2000 gibt es keine Tageszahl, dann `offen`.
    Überschneidet die Frist den Zeitraum der COVID-19-Hemmung (22. 3. bis 30. 4. 2020), ist es `offen`: die Hemmung ist hier nicht gerechnet.
    @key 10000058/p2/abs6 -/
def kundmachungRechtzeitig (kundmachung abstimmungstag : Datum) : Wertung.Wertung :=
  let grenze : Datum := Datum.ofTag (Datum.toTag abstimmungstag - 42)
  if Datum.lt abstimmungstag ⟨2000, 1, 1⟩ then .offen
  else if Datum.le ⟨2020, 3, 22⟩ abstimmungstag && Datum.le grenze ⟨2020, 4, 30⟩ then .offen
  else if Datum.lt grenze ⟨2026, 10, 20⟩ then
    (Fristende.Ende.aus grenze.toTag (Fristende.fristendeAvg33 grenze).toTag).rechtzeitig (Datum.toTag kundmachung)
  else
    (Fristende.Fristfunktion.zeitablauf.ende (Fristende.argKalender .offen)
      (Datum.toTag abstimmungstag - 42)).rechtzeitig (Datum.toTag kundmachung)

/-- Die Verordnung nach § 2 Abs 1 und die Prüfung ihrer Voraussetzungen (Tatsachen sind Pflichtangaben, keine Voreinstellungen).
    Der Inhalt nach § 2 Abs 1: lit a (Frage enthalten) und lit b (Abstimmungsgebiet) sind `frageEnthalten` und `gebietEnthalten`, lit c und d
    sind `abstimmungstag` und `stichtag`.
    @key 10000058/p2/abs1 -/
structure Verordnung where
  anlass : Option Anlass
  /-- § 2 Abs 1 lit a: die Verordnung enthält die Frage. -/
  frageEnthalten : Wertung.Wertung
  /-- § 2 Abs 1 lit b: die Verordnung enthält das Abstimmungsgebiet (§ 1 Abs 4). -/
  gebietEnthalten : Wertung.Wertung
  wirkungsbereichLand : Wertung.Wertung
  individuell : Wertung.Wertung
  anordnungstag : Datum
  abstimmungstag : Datum
  wahlAnDiesemTag : Bool
  stichtag : Datum
  kundmachung : Datum
  antworten : Nat
  /-- § 2 Abs 2: die Frage ist möglichst kurz, sachlich und eindeutig und hat keine wertende Beifügung (Eingabe; Rechtsprechung im Kopf). -/
  formulierung : Wertung.Wertung

/-- Gesamtprüfung der Verordnung: Kleene-Verknüpfung, also gilt „feststehend schlägt offen“ (ein festes `nein` entscheidet).
    Unmögliche Daten (Kundmachung oder Abstimmung vor der Anordnung) werden nicht beurteilt: `offen`. -/
def verordnungPruefung (v : Verordnung) : Wertung.Wertung :=
  if Datum.lt v.kundmachung v.anordnungstag || Datum.lt v.abstimmungstag v.anordnungstag then .offen else
  let a : Wertung.Wertung := match anordnung v.anlass v.wirkungsbereichLand v.individuell v.anordnungstag with
    | .pflicht => .ja
    | .ermessen => .ja
    | .ausgeschlossen => .nein
    | .offen => .offen
  let b : Wertung.Wertung := Wertung.Wertung.ofBool (abstimmungstagZulaessig v.abstimmungstag v.wahlAnDiesemTag)
  let c : Wertung.Wertung := Wertung.Wertung.ofBool (stichtagZulaessig v.stichtag v.anordnungstag)
  let d : Wertung.Wertung := Wertung.Wertung.ofBool (antwortenZulaessig v.antworten)
  let e : Wertung.Wertung := kundmachungRechtzeitig v.kundmachung v.abstimmungstag
  let inhalt := Wertung.Wertung.und v.frageEnthalten v.gebietEnthalten
  Wertung.Wertung.und (Wertung.Wertung.und (Wertung.Wertung.und (Wertung.Wertung.und a b) (Wertung.Wertung.und c d))
    (Wertung.Wertung.und e inhalt)) v.formulierung

/-! ## Beispiele und Sätze -/

/-- Beispiel: Sonntag, 3. 1. 2027, kein Wahltag: zulässig. -/
example : abstimmungstagZulaessig ⟨2027, 1, 3⟩ false = true := by decide

/-- Beispiel: Heiliger Drei-König-Tag, Mittwoch 6. 1. 2027 (Feiertag nach ARG § 7): zulässig. -/
example : abstimmungstagZulaessig ⟨2027, 1, 6⟩ false = true := by decide

/-- Beispiel: Werktag, Dienstag 5. 1. 2027: unzulässig. -/
example : abstimmungstagZulaessig ⟨2027, 1, 5⟩ false = false := by decide

/-- Beispiel: Sonntag, aber Wahltag: unzulässig (§ 2 Abs 3 Satz 2). -/
example : abstimmungstagZulaessig ⟨2027, 1, 3⟩ true = false := by decide

/-- Grenze der Kundmachung (§ 2 Abs 6), beide Seiten: Abstimmung Mittwoch 10. 3. 2027, die Grenze ist Mittwoch 27. 1. 2027. Am 27. 1.
    ist die Kundmachung rechtzeitig, am 28. 1. nicht. -/
example : kundmachungRechtzeitig ⟨2027, 1, 27⟩ ⟨2027, 3, 10⟩ = .ja := by decide
example : kundmachungRechtzeitig ⟨2027, 1, 28⟩ ⟨2027, 3, 10⟩ = .nein := by decide

/-- Grenze auf einem Sonntag ohne Verschiebung (§ 87 Abs 1 K-LTWO): Abstimmung Sonntag 7. 3. 2027, Grenze Sonntag 24. 1. 2027. Am 24. 1.
    ist es rechtzeitig, am 25. 1. nicht. -/
example : kundmachungRechtzeitig ⟨2027, 1, 24⟩ ⟨2027, 3, 7⟩ = .ja := by decide
example : kundmachungRechtzeitig ⟨2027, 1, 25⟩ ⟨2027, 3, 7⟩ = .nein := by decide
/-- Vor § 18b (20. 10. 2026): Abstimmung 4. 1. 2026, Grenze Sonntag 23. 11. 2025. Am Montag 24. 11. offen, am 25. 11. nein. -/
example : kundmachungRechtzeitig ⟨2025, 11, 24⟩ ⟨2026, 1, 4⟩ = .offen := by decide
example : kundmachungRechtzeitig ⟨2025, 11, 25⟩ ⟨2026, 1, 4⟩ = .nein := by decide
/-- Corona-Fenster (22. 3. bis 30. 4. 2020): Abstimmung 10. 5. 2020, Grenze 29. 3. 2020 liegt im Fenster; das Modell gibt `offen` aus. -/
example : kundmachungRechtzeitig ⟨2020, 3, 29⟩ ⟨2020, 5, 10⟩ = .offen := by decide

/-- Ein Landtagsbeschluss verpflichtet (§ 1 Abs 2 lit a), ohne Anlass besteht Ermessen (Abs 1). -/
example : anordnung (some .landtagsbeschluss) .ja .nein ⟨2027, 2, 1⟩ = .pflicht := by decide
example : anordnung none .ja .nein ⟨2027, 2, 1⟩ = .ermessen := by decide
/-- Eine Bundessache scheidet aus, auch mit Landtagsbeschluss (§ 1 Abs 1). -/
example : anordnung (some .landtagsbeschluss) .nein .nein ⟨2027, 2, 1⟩ = .ausgeschlossen := by decide
example : anordnung (some .landtagsbeschluss) .offen .nein ⟨2027, 2, 1⟩ = .offen := by decide

/-- Feststehend schlägt offen: seit 2018 scheidet eine bloß individuelle Entscheidung bei jedem Anlass und jeder Antwort zum Wirkungsbereich
    aus (§ 1 Abs 3). -/
theorem individuell_ausgeschlossen (anlass : Option Anlass) (w : Wertung.Wertung) (tag : Datum)
    (h : Datum.lt tag ⟨2018, 1, 1⟩ = false) : anordnung anlass w .ja tag = .ausgeschlossen := by
  unfold anordnung; rw [h]; cases w <;> rfl

example : anordnung (some .landtagsbeschluss) .ja .ja ⟨2027, 2, 1⟩ = .ausgeschlossen :=
  individuell_ausgeschlossen _ _ _ (by decide)

/-- Offene Ausschlussfrage: das Ergebnis bleibt offen, auch wenn ein Anlass vorliegt. -/
example : anordnung (some .drittelVerlangen) .ja .offen ⟨2027, 2, 1⟩ = .offen := by decide

/-- Fassungsfrage vor 2018 bleibt offen (Geltungsbeginn). -/
example : anordnung (some .landtagsbeschluss) .ja .nein ⟨2017, 6, 1⟩ = .offen := by decide

/-- Eine Verordnung, die alle Voraussetzungen erfüllt: „ja“. Der Stichtag ist der Tag der Anordnung. -/
def beispielVerordnung : Verordnung :=
  { anlass := some .landtagsbeschluss, frageEnthalten := .ja, gebietEnthalten := .ja,
    wirkungsbereichLand := .ja, individuell := .nein, anordnungstag := ⟨2027, 1, 15⟩,
    abstimmungstag := ⟨2027, 3, 7⟩, wahlAnDiesemTag := false, stichtag := ⟨2027, 1, 15⟩,
    kundmachung := ⟨2027, 1, 22⟩, antworten := 2, formulierung := .ja }

example : verordnungPruefung beispielVerordnung = .ja := by decide

/-- Ein festes Versagen (Abstimmungstag ist ein Dienstag, ein Werktag) entscheidet „nein“, auch wenn die Ausschlussfrage offen ist. -/
example : verordnungPruefung
    { beispielVerordnung with abstimmungstag := ⟨2027, 3, 9⟩, kundmachung := ⟨2027, 1, 26⟩, individuell := .offen } = .nein := by decide

/-- Eine wertende Beifügung in der Frage (VfGH V218/2025) macht die Verordnung gesetzwidrig: `nein`, auch wenn alles andere stimmt. -/
example : verordnungPruefung { beispielVerordnung with formulierung := .nein } = .nein := by decide

/-- Ohne Abstimmungsgebiet (§ 2 Abs 1 lit b): `nein`. Kundmachung vor der Anordnung ist unmöglich: `offen`. -/
example : verordnungPruefung { beispielVerordnung with gebietEnthalten := .nein } = .nein := by decide
example : verordnungPruefung { beispielVerordnung with kundmachung := ⟨2027, 1, 10⟩ } = .offen := by decide

/-- Eine offene Ausschlussfrage führt zu „offen“, wenn sonst alles stimmt. -/
example : verordnungPruefung { beispielVerordnung with individuell := .offen } = .offen := by decide

end AustrianLawLean.KtnVolksbefragung.Anordnung
