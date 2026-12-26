import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Abfertigung (Dienstverhältnisse von vor 2003)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 70 (`LSB40024180`) und
§ 64 (`LSB40026056`), Abruf vom 26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 70 Abs 1** (`LSB40024180`): „Dem Vertragsbediensteten, dessen Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat, gebührt
  beim Enden des Dienstverhältnisses nach Maßgabe der folgenden Bestimmungen eine Abfertigung.“
* **Abs 2**: kein Anspruch, wenn unter anderem „das Dienstverhältnis vom Dienstnehmer gekündigt wurde“, „den Dienstnehmer ein
  Verschulden an der Entlassung (§ 69 Abs. 2) trifft“ oder „das Dienstverhältnis einverständlich aufgelöst wird und keine
  Vereinbarung über die Abfertigung zu Stande kommt“.
* **Abs 3**: Abfertigung trotz eigener Kündigung binnen sechs Monaten nach Eheschließung oder Geburt und in weiteren Fällen; „In
  den Fällen der Z 2 bis 6 gebührt die Abfertigung nur dann, wenn das Kind im Zeitpunkt des Ausscheidens noch lebt und dem
  Haushalt des Vertragsbediensteten angehört.“
* **Abs 4**: „Der Anspruch nach Abs 3 gebührt nicht, wenn im Zeitpunkt des Ausscheidens ein weiteres Dienstverhältnis zu einer
  inländischen Gebietskörperschaft besteht.“
* **Abs 5 Z 1**: „das Dienstverhältnis mindestens zehn Jahre ununterbrochen gedauert hat und a) bei Männern nach der Vollendung des
  65. Lebensjahres, bei Frauen nach der Vollendung des 60. Lebensjahres gekündigt wird“ (oder wegen vorzeitiger Alterspension bei
  langer Versicherungsdauer). **Z 2** nennt Pensionen wegen geminderter Arbeitsfähigkeit, Korridor- und Schwerarbeiterpension
  ohne Mindestdauer.
* **Abs 9**: „Die Abfertigung beträgt nach einer Dauer des Dienstverhältnisses von 3 Jahren das Zweifache, 5 Jahren das
  Dreifache, 10 Jahren das Vierfache, 15 Jahren das Sechsfache, 20 Jahren das Neunfache, 25 Jahren das Zwölffache des dem
  Vertragsbediensteten für den letzten Monat des Dienstverhältnisses gebührenden Monatsentgeltes und der Kinderzulage.“
* **Abs 12**: „Wird das Dienstverhältnis durch den Tod des Vertragsbediensteten gelöst, tritt an die Stelle der Abfertigung ein
  Sterbekostenbeitrag. Dieser beträgt die Hälfte der Abfertigung.“

## Geltungsbeginn

Die gelesene Fassung des § 70 gilt seit 1. 8. 2020; frühere Fassungen (etwa 2016 und 2019) kannten Korridor- und
Schwerarbeiterpension in Abs 5 nicht. Nach § 87 Abs 34 (LGBl. Nr. 68/2026) entfällt § 70 mit 1. 7. 2027. `anspruch` gibt für ein
Ende vor dem 1. 8. 2020 oder nach dem 30. 6. 2027 `none`. Für Dienstverhältnisse ab dem 1. 1. 2003 gilt § 70a (BMSVG).

## Rechtsprechung

Abgefragt am 26. 12. 2026: ‚L-VBG §70‘ (Justiz, Rechtssätze) und Entscheidungstexte mit ‚Salzburger
Landes-Vertragsbedienstetengesetz UND Abfertigung‘: kein Treffer.

## Spannungen

### Kündigung nach dem 65. oder dem 60. Lebensjahr
**Art:** Unionsrecht

**Wortlaut:** § 70 Abs 5 Z 1 lit a L-VBG: „bei Männern nach der Vollendung des 65. Lebensjahres, bei Frauen nach der Vollendung
des 60. Lebensjahres gekündigt wird oder“ (`LSB40024180`)

**Rechtsprechung:** EuGH 18. November 2010, C-356/09 (Kleist), ECLI:EU:C:2010:703, zur Richtlinie 76/207/EWG: Eine Regelung, die
die Kündigung von Arbeitnehmern mit Anspruch auf Alterspension erlaubt, ist unmittelbare Diskriminierung wegen des Geschlechts,
wenn Frauen diesen Anspruch fünf Jahre früher erwerben. Ob das auch für diese Voraussetzung der Abfertigung gilt, sagt das
Urteil nicht; Entscheidungen österreichischer Gerichte dazu sind nicht ausgewertet.

**Modell:** Folgt dem Wortlaut: Die Altersgrenze in `SbgLVBG.Abfertigung.pensionsfallErfuellt` ist für Männer 65 und für Frauen 60 Jahre. Die ähnlichen
Voraussetzungen in `AngG.AbfertigungAlt` und `BUAG.Abfertigung` sind ebenso nach dem Wortlaut gerechnet.

## Lesarten

* **Binnen sechs Monaten.** Der Tag sechs Monate nach dem Ereignis liegt noch in der Frist; vor dem Ereignis zählt nicht. Fällt
  das Ende auf einen freien Tag (Kalender wie § 33 Abs 2 AVG), ist die Verschiebung auf den nächsten Werktag offen (§ 903 ABGB).
* **Spätestens drei Monate vor Ablauf der Karenz.** Kündigung plus drei Monate darf höchstens auf das Karenzende fallen.
* **Unter drei Jahren.** Die Staffel nennt kein Vielfaches; das Modell rechnet null.
* **Geschlecht und Alter.** `alterErreicht` sagt, ob beim Aussprechen der Kündigung das 65. (Männer) oder 60. (Frauen) Lebensjahr
  vollendet war.
* **Dauer.** `dienstmonate` enthält die nach Abs 11 zugerechneten Zeiten und lässt Zeiten eines Karenzurlaubs weg (§ 36 Abs 1;
  Ausnahmen Abs 2 bis 4).
* **Monatsbezug.** Nach § 42 Abs 1 zählen Zulagen zum Monatsentgelt (auch jene nach § 57), bei der Abfertigung aber nicht die
  Spitalsärzte- und die Pflegezulage.
* **Karenzende am Monatsende.** Kündigung plus drei Monate wird am Monatsende geklemmt (30. 11. gilt als drei Monate vor dem 28. 2.).

## Befunde

* Eigene Kündigung verliert die Abfertigung, mit einem Ausnahmefall nicht (`sbg_abfertigung_beispiele`).

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* Abs 4 außer dem weiteren Dienstverhältnis (einmalige Inanspruchnahme und Vorrang zwischen beiden Elternteilen), Abs 7 und 8
  (Gleitpension und weiterer Anspruch), Abs 10a (Karenz), Abs 11 (Ausschlüsse der Anrechnung).
* Wer die gesetzlichen Erben mit Unterhaltsanspruch sind (Abs 12) und das Ermessen für andere Personen.
-/

-- Modultabelle: § 70 L-VBG 2000 (Abfertigung: Ausschlüsse, Ausnahmen bei Selbstkündigung, Höhe, Sterbekostenbeitrag) | `vielfaches_stufen`, `selbstkuendigung_familie`, `sbg_abfertigung_beispiele`

namespace AustrianLawLean.SbgLVBG.Abfertigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 70 Abs 3 Z 1 bis 6: Anlass, aus dem eine eigene Kündigung die Abfertigung nicht verliert. -/
inductive Familienfall where
  /-- Z 1: Eheschließung oder eingetragene Partnerschaft am `tag`. -/
  | ehe (tag : Datum)
  /-- Z 2 bis 4: Geburt, Annahme oder Übernahme in unentgeltliche Pflege eines Kindes am `tag`; `unterZwei` zählt bei Annahme und
  Pflege, bei der Geburt ist es immer wahr. -/
  | kind (tag : Datum) (unterZwei : Bool)
  /-- Z 5: Kündigung vor dem Ende einer Karenz am `ende`. -/
  | karenzEnde (ende : Datum)
  /-- Z 6: Kündigung während einer Teilzeitbeschäftigung nach MSchG oder VKG. -/
  | teilzeit

/-- § 70 Abs 5 und 6: Pensionsanlass. -/
inductive Pensionsfall where
  /-- Abs 5 Z 1 lit a: Kündigung nach dem 65. (Männer) oder 60. (Frauen) Lebensjahr. -/
  | alter
  /-- Abs 5 Z 1 lit b: vorzeitige Alterspension bei langer Versicherungsdauer. -/
  | langeVersicherung
  /-- Abs 5 Z 2: geminderte Arbeitsfähigkeit, Korridor- oder Schwerarbeiterpension. -/
  | ohneMindestdauer
  /-- Abs 6: Gleitpension. -/
  | gleitpension

/-- § 70 Abs 3 und 4: Die Frist- und Kindvoraussetzungen eines Familienfalls bei Kündigung am `kuendigung`. `offen`: die sechs
Monate enden an einem freien Tag und die Kündigung liegt zwischen diesem und dem nächsten Werktag. -/
def familienfallErfuellt (f : Familienfall) (kuendigung : Datum) (kindLebtImHaushalt weiteresDienstverhaeltnis : Bool) : Wertung :=
  let binnenSechs (t : Datum) : Wertung :=
    if Datum.lt kuendigung t then .nein
    else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate t 6) kuendigung
  if weiteresDienstverhaeltnis then .nein
  else match f with
  | .ehe t => binnenSechs t
  | .kind t unterZwei => if kindLebtImHaushalt && unterZwei then binnenSechs t else .nein
  | .karenzEnde e => if kindLebtImHaushalt && Datum.le (Datum.plusMonate kuendigung 3) e then .ja else .nein
  | .teilzeit => if kindLebtImHaushalt then .ja else .nein

/-- § 70 Abs 5 und 6: Ist der Pensionsanlass mit der Dienstdauer (volle Monate, ununterbrochen) erfüllt? -/
def pensionsfallErfuellt (p : Pensionsfall) (ununterbrocheneMonate : Nat) (alterErreicht : Bool) : Bool :=
  match p with
  | .alter => decide (120 ≤ ununterbrocheneMonate) && alterErreicht
  | .langeVersicherung | .gleitpension => decide (120 ≤ ununterbrocheneMonate)
  | .ohneMindestdauer => true

/-- § 70 Abs 2 und § 64 Abs 1: wie das Dienstverhältnis endet. -/
inductive Ende where
  /-- Z 1: befristet und durch Zeitablauf. -/
  | zeitablaufBefristet
  /-- Z 2: Kündigung durch den Dienstgeber nach § 66 Abs 2 Z 1, 3 oder 6. -/
  | dienstgeberKuendigungWegenVerhaltens
  /-- Andere Kündigung durch den Dienstgeber. -/
  | dienstgeberKuendigung
  /-- Z 3 mit den Ausnahmen der Abs 3, 5 und 6; `familie` ist das Ergebnis von `familienfallErfuellt` (`nein` ohne
  Familienfall), `offen` wird durchgereicht. -/
  | eigeneKuendigung (familie : Wertung) (pension : Bool)
  /-- Z 4 und 5: Entlassung mit Verschulden oder nach § 69 Abs 3 oder 4. -/
  | entlassungVerschuldet
  /-- Entlassung ohne Verschulden. -/
  | entlassungOhneVerschulden
  /-- Z 6: Austritt ohne wichtigen Grund. -/
  | austrittOhneGrund
  /-- Austritt aus wichtigem Grund. -/
  | austrittAusGrund
  /-- Z 7: einverständliche Lösung, mit oder ohne Vereinbarung über die Abfertigung. -/
  | einverstaendlich (abfertigungVereinbart : Bool)
  /-- Z 8: Ende nach § 64 Abs 1 Z 2, 3 oder 6 (Übernahme, Richterernennung). -/
  | uebernahme
  /-- § 64 Abs 1 Z 5: Ende nach einjähriger Dienstverhinderung (§ 60 Abs 9). -/
  | dienstverhinderungEinJahr
  /-- Tod (Abs 12). -/
  | tod

/-- § 70 Abs 9: Vielfaches des letzten Monatsentgelts samt Kinderzulage nach vollen Monaten. -/
def vielfaches (dienstmonate : Nat) : Nat :=
  if 300 ≤ dienstmonate then 12 else if 240 ≤ dienstmonate then 9 else if 180 ≤ dienstmonate then 6
  else if 120 ≤ dienstmonate then 4 else if 60 ≤ dienstmonate then 3 else if 36 ≤ dienstmonate then 2 else 0

/-- Was § 70 gibt. -/
inductive Anspruch where
  /-- Abfertigung in diesem Vielfachen. -/
  | abfertigung (vielfaches : Nat)
  /-- Sterbekostenbeitrag: die Hälfte dieses Vielfachen, an die gesetzlichen Erben mit Unterhaltsanspruch. -/
  | sterbekosten (vielfaches : Nat)
  /-- Kein Anspruch (Abs 2). -/
  | keiner
  /-- Offen, ob der Familienfall nach Abs 3 rechtzeitig war; besteht der Anspruch, ist es dieses Vielfache. -/
  | offen (vielfaches : Nat)
  /-- Beginn ab 2003: Es gilt § 70a (BMSVG), nicht § 70. -/
  | mitarbeitervorsorge
  deriving DecidableEq, Repr

/-- § 70 Abs 2, 3, 5, 6 und 12: gebührt die Abfertigung nach diesem Ende? -/
def gebuehrt : Ende → Wertung
  | .zeitablaufBefristet | .dienstgeberKuendigungWegenVerhaltens | .entlassungVerschuldet | .austrittOhneGrund | .uebernahme =>
    .nein
  | .eigeneKuendigung familie pension => Wertung.oder familie (.ofBool pension)
  | .einverstaendlich v => .ofBool v
  | .dienstgeberKuendigung | .entlassungOhneVerschulden | .austrittAusGrund | .dienstverhinderungEinJahr | .tod => .ja

/-- Beginn der gelesenen Fassung des § 70. -/
def fassungVon : Datum := ⟨2020, 8, 1⟩

/-- § 70 Abs 1, 2, 9 und 12 mit Geltung. `none`: Ende vor dem 1. 8. 2020 oder nach dem 30. 6. 2027. -/
def anspruch (beginn endeTag : Datum) (ende : Ende) (dienstmonate : Nat) : Option Anspruch :=
  if Datum.lt endeTag fassungVon || Datum.lt ⟨2027, 6, 30⟩ endeTag then none
  else some <|
    if Datum.le ⟨2003, 1, 1⟩ beginn then .mitarbeitervorsorge
    else match ende with
      | .tod => .sterbekosten (vielfaches dienstmonate)
      | e => match gebuehrt e with
        | .ja => .abfertigung (vielfaches dienstmonate)
        | .nein => .keiner
        | .offen => .offen (vielfaches dienstmonate)

/-- § 70 Abs 9, 10 und 12 in Cent: letztes volles Monatsentgelt samt Kinderzulage (`monatsbezug`, bei Teilzeit der einer
Vollbeschäftigung gleicher Einstufung) mal Beschäftigungsausmaß (Abs 10, Anteil von 1), mal Vielfachem, beim Tod die Hälfte. -/
def betrag (a : Anspruch) (monatsbezug : Nat) (beschaeftigungsausmass : Rat) : Option Rat :=
  match a with
  | .abfertigung v => some (monatsbezug * beschaeftigungsausmass * v)
  | .sterbekosten v => some (monatsbezug * beschaeftigungsausmass * v / 2)
  | .keiner => some 0
  | .offen _ => none
  | .mitarbeitervorsorge => none

/-- § 70 Abs 9: die Stufen beidseitig. -/
theorem vielfaches_stufen :
    vielfaches 35 = 0 ∧ vielfaches 36 = 2 ∧ vielfaches 59 = 2 ∧ vielfaches 60 = 3 ∧ vielfaches 119 = 3 ∧ vielfaches 120 = 4 ∧
    vielfaches 179 = 4 ∧ vielfaches 180 = 6 ∧ vielfaches 239 = 6 ∧ vielfaches 240 = 9 ∧ vielfaches 299 = 9 ∧
    vielfaches 300 = 12 := by
  decide

/-- § 70 Abs 9: Länger zu dienen mindert das Vielfache nie. -/
theorem vielfaches_monoton (a b : Nat) (h : a ≤ b) : vielfaches a ≤ vielfaches b := by
  unfold vielfaches
  repeat' split
  all_goals omega

/-- Beispiel zu `vielfaches_monoton`. -/
example : vielfaches 100 ≤ vielfaches 200 := vielfaches_monoton 100 200 (by decide)

/-- § 70 Abs 3 Z 1 und 2: Bis zum Tag sechs Monate nach dem Ereignis, danach nicht; ein weiteres Dienstverhältnis zu einer
Gebietskörperschaft schließt aus; ohne Kind im Haushalt nicht. -/
theorem selbstkuendigung_familie :
    familienfallErfuellt (.kind ⟨2025, 1, 10⟩ true) ⟨2025, 7, 10⟩ true false = .ja ∧
    familienfallErfuellt (.kind ⟨2025, 1, 10⟩ true) ⟨2025, 7, 11⟩ true false = .nein ∧
    familienfallErfuellt (.kind ⟨2025, 1, 12⟩ true) ⟨2025, 7, 14⟩ true false = .offen ∧
    familienfallErfuellt (.kind ⟨2025, 1, 10⟩ true) ⟨2025, 7, 10⟩ false false = .nein ∧
    familienfallErfuellt (.ehe ⟨2025, 1, 10⟩) ⟨2025, 3, 3⟩ false false = .ja ∧
    familienfallErfuellt (.ehe ⟨2025, 1, 10⟩) ⟨2025, 3, 3⟩ false true = .nein ∧
    familienfallErfuellt (.karenzEnde ⟨2025, 6, 30⟩) ⟨2025, 3, 30⟩ true false = .ja ∧
    familienfallErfuellt (.karenzEnde ⟨2025, 6, 30⟩) ⟨2025, 4, 1⟩ true false = .nein := by
  decide +kernel

/-- § 70 Abs 5: Alterskündigung braucht zehn Jahre, die Pensionen der Z 2 keine. -/
theorem pension_mindestdauer :
    pensionsfallErfuellt .alter 119 true = false ∧ pensionsfallErfuellt .alter 120 true = true ∧
    pensionsfallErfuellt .alter 120 false = false ∧ pensionsfallErfuellt .langeVersicherung 120 false = true ∧
    pensionsfallErfuellt .gleitpension 119 true = false ∧ pensionsfallErfuellt .ohneMindestdauer 0 false = true := by
  decide

/-- § 70 Abs 1 und 2: Die eigene Kündigung verliert, mit Ausnahme gewinnt sie; ab Beginn 2003 gilt BMSVG; vor August 2020
sagt das Modell nichts. -/
theorem sbg_abfertigung_beispiele :
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ (.eigeneKuendigung .nein false) 329 = some .keiner ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ (.eigeneKuendigung .ja false) 329 = some (.abfertigung 12) ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 7, 14⟩
      (.eigeneKuendigung (familienfallErfuellt (.kind ⟨2025, 1, 12⟩ true) ⟨2025, 7, 14⟩ true false) false) 329
      = some (.offen 12) ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ (.eigeneKuendigung .offen true) 329 = some (.abfertigung 12) ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ (.einverstaendlich false) 329 = some .keiner ∧
    anspruch ⟨2003, 1, 1⟩ ⟨2025, 6, 30⟩ .dienstgeberKuendigung 269 = some .mitarbeitervorsorge ∧
    anspruch ⟨2002, 12, 31⟩ ⟨2025, 6, 30⟩ .dienstgeberKuendigung 269 = some (.abfertigung 9) ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2020, 7, 31⟩ .dienstgeberKuendigung 270 = none := by
  decide +kernel

/-- Ausgewiesen (entfaltet nur die Definition). § 70 Abs 2 und 9: Für jede Dauer (an diesen Tagen) gibt es beim Ende durch Übernahme nichts und bei der Kündigung durch den
Dienstgeber ohne Verhaltensgrund das Vielfache der Staffel. -/
theorem uebernahme_ohne_abfertigung (m : Nat) :
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ .uebernahme m = some .keiner ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ .dienstgeberKuendigung m = some (.abfertigung (vielfaches m)) := ⟨rfl, rfl⟩

/-- Beispiel zu `uebernahme_ohne_abfertigung`. -/
example : anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ .uebernahme 60 = some .keiner := (uebernahme_ohne_abfertigung 60).1

/-- Ausgewiesen (entfaltet nur die Definition). § 70 Abs 12: Der Sterbekostenbeitrag ist für jeden Bezug und jedes Ausmaß halb so hoch wie die Abfertigung. -/
theorem sterbekosten_haelfte (v bezug : Nat) (q : Rat) :
    betrag (.sterbekosten v) bezug q = (betrag (.abfertigung v) bezug q).map (· / 2) := rfl

/-- Beispiel: 3 000 Euro Bezug, halbe Stelle, zwölffach: 18 000 Euro, beim Tod 9 000 Euro. -/
example : betrag (.abfertigung 12) 300000 (1 / 2) = some 1800000 ∧ betrag (.sterbekosten 12) 300000 (1 / 2) = some 900000 := by
  decide +kernel

/-- § 70: Grenzen der Fassung (1. August 2020 bis 30. Juni 2027), der Sterbekostenbeitrag beim Tod und null ohne Anspruch. -/
theorem sbg_abfertigung_grenzen :
    anspruch ⟨1998, 1, 1⟩ ⟨2020, 8, 1⟩ .dienstgeberKuendigung 269 = some (.abfertigung 9) ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2027, 6, 30⟩ .dienstgeberKuendigung 269 = some (.abfertigung 9) ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2027, 7, 1⟩ .dienstgeberKuendigung 269 = none ∧
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ .tod 300 = some (.sterbekosten 12) ∧
    betrag .keiner 300000 1 = some 0 := by
  decide +kernel

end AustrianLawLean.SbgLVBG.Abfertigung
