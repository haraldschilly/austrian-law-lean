import AustrianLawLean.StmkOeffnV.Offenhaltezeiten
import AustrianLawLean.OeZG.Wochengrenze

/-!
# Steiermark: Wochengrenze und Beschäftigung am Wochenende (§ 1 Abs 1 bis 3, § 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Landesrecht, Steiermärkische Öffnungszeitenverordnung 2008 (Gesetzesnummer 20000709):
§ 1 (`LST40010247`), § 10 (`LST40010256`), beide ab 1. Jänner 2008; CC BY 4.0, abgerufen am 26. Dezember 2026.

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2008 (§ 11); für frühere Tage gibt das Modell `offen`.

## Zitate

* **§ 1 Abs 1 Stmk:** „Bäckereibetriebe dürfen für den Verkauf von Backwaren werktags ab 5.30 Uhr offen gehalten werden;
  ihre wöchentliche Gesamtoffenhaltezeit darf 87,5 Stunden betragen.“
* **§ 1 Abs 2 Stmk:** „Die wöchentliche Gesamtoffenhaltezeit für Verkaufsstellen für Süßwaren darf 87,5 Stunden
  betragen.“
* **§ 1 Abs 3 Stmk:** „Verkaufsstellen für Naturblumen und Verkaufsstellen für Obst im Gelände oder am Eingang von
  Krankenhäusern dürfen an Samstagen (werktags) bis 19.30 Uhr offen gehalten werden; ihre wöchentliche
  Gesamtoffenhaltezeit darf 87,5 Stunden betragen.“
* **§ 10 Abs 1 Stmk:** „Für Verkaufstätigkeiten, die nach dieser Verordnung zulässig sind, dürfen unbeschadet
  weitergehender Ausnahmen nach dem Arbeitsruhegesetz und der Arbeitsruhegesetz-Verordnung Arbeitnehmerinnen und
  Arbeitnehmer, mit Ausnahme von jugendlichen Arbeitnehmerinnen und Arbeitnehmern nach den Bestimmungen des
  Bundesgesetzes über die Beschäftigung von Kindern und Jugendlichen, bis zum jeweils festgesetzten Ladenschluss während
  der Wochenend- und Feiertagsruhe beschäftigt werden. Darüber hinaus dürfen sie für Abschlussarbeiten höchstens eine
  weitere Stunde beschäftigt werden.“
* **§ 10 Abs 2 Stmk:** „Arbeiten, die im unmittelbaren Zusammenhang mit den nach Abs. 1 zulässigen Tätigkeiten stehen oder
  ohne die diese Tätigkeiten nicht durchführbar wären, sind nur zugelassen, soweit sie nicht vor oder nach der
  Wochenend- oder Feiertagsruhe vorgenommen werden können.“
* **§ 10 Abs 3 Stmk:** „Die Zahl der mit diesen erlaubten Tätigkeiten nach Abs. 1 beschäftigten Arbeitnehmerinnen und
  Arbeitnehmer darf jenes Ausmaß nicht überschreiten, das zur Deckung des außergewöhnlichen regionalen Bedarfes
  unbedingt notwendig ist.“

## Lesarten

1. **Naturblumen (§ 1 Abs 3):** Ob der Zusatz ‚im Gelände oder am Eingang von Krankenhäusern‘ nur das Obst oder auch die
   Naturblumen beschränkt, ist offen. Für Naturblumen anderswo rechnet das Modell beide Grenzen (72 und 87,5 Stunden)
   und gibt `offen`, wo sie verschieden ausgehen.
2. **Was sicher zählt:** nur die Zeiten „gemäß Abs. 1 und 2“ des ÖZG (`OeZG.Wochengrenze`); die Samstagsstunden nach
   18 Uhr (§ 1 Abs 3) gehen nur in die obere Summe ein.
   Für Süßwaren und am Krankenhaus gibt das Modell nie `nein`, weil die sicher zählenden Stunden unter 87,5 bleiben
   (Zeiten, die nur die Verordnung eröffnet, führen höchstens zu `offen`).
3. **§ 10:** ‚während der Wochenend- und Feiertagsruhe‘ und ‚bis zum jeweils festgesetzten Ladenschluss‘ sind Eingaben
   (`inRuhe`, `ladenschluss` in Minuten ab 0 Uhr). Abs 2 nennt keine Uhrzeit. Die Zahlengrenze des Abs 3 bezieht sich
   nur auf die Tätigkeiten nach Abs 1.
   Abs 2 lässt Zusammenhangsarbeiten ‚nur … soweit‘ zu, als sie nicht vor oder nach der Ruhe möglich sind. Das Modell liest den Satz
   als Erlaubnis in diesem Umfang (`ja`), nicht nur als Grenze; Gegenlesart: erfüllt wäre die Bedingung dann nur `offen`
   (Beispiel zu Abs 2 unten).
4. **Jugendliche:** Abs 1 nimmt sie aus. Ob Abs 2 für sie anders wirkt, sagt der Text nicht (`offen`).

## Rechtsprechung

Abfrage im RIS (Vwgh und Justiz, Rechtssätze) zu ‚Gesamtoffenhaltezeit‘ am 26. Dezember 2026: 0 Treffer.
Abfragen nach der Norm (ÖffnungszeitenG 2003; VwGH, VfGH, Justiz) finden Entscheidungen zu §§ 1 bis 5 (etwa VfGH G66/11 und
G107/2013, VwGH 2006/11/0153 und Ra 2024/11/0033); in den gesichteten Treffern steht nichts zur Wochengrenze.

## Befunde

* Für Süßwaren liegt eine Woche mit Montag bis Freitag 6 bis 21 Uhr und Samstag 6 bis 18 Uhr (87 Stunden) noch unter der
  Grenze von 87,5 Stunden (`stmk_suesswaren_voller_rahmen_ja`); für sonstige Waren überschreitet sie die 72 Stunden. Der
  volle Rahmen ist größer: 90 Stunden für Bäckereien (ab 5.30 Uhr), 88,5 Stunden am Krankenhaus (Samstag bis 19.30 Uhr).
* Die Bäckerei kann den vollen Rahmen ab 5.30 Uhr (90 Stunden) nicht ausnützen (`stmk_baeckerei_90_stunden_nein`).

## Nicht modelliert

* Eine eigene Strafbestimmung enthält die Verordnung nicht; die Strafen folgen aus § 11 ÖZG
  (`OeZG.Offenhaltezeiten.strafnorm`).
-/

-- Modultabelle: § 1 Abs 1 bis 3 und § 10 Steiermärkische Öffnungszeitenverordnung 2008 | `stmk_suesswaren_voller_rahmen_ja`, `stmk_baeckerei_90_stunden_nein`

namespace AustrianLawLean.StmkOeffnV.Ergaenzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Wochengrenze

/-- Die Geschäfte, für die sich die Grenze unterscheidet. -/
inductive Geschaeft where
  | allgemein
  /-- Bäckereibetrieb, Verkauf von Backwaren (§ 1 Abs 1). -/
  | baeckerei
  /-- Süßwaren (§ 1 Abs 2). -/
  | suesswaren
  /-- Naturblumen oder Obst im Gelände oder am Eingang eines Krankenhauses (§ 1 Abs 3). -/
  | krankenhaus
  /-- Naturblumen anderswo (§ 1 Abs 3, Lesart 1). -/
  | naturblumen
  deriving DecidableEq, Repr

/-- Die Ware im Sinn des ÖZG. -/
def ware : Geschaeft → OeZG.Offenhaltezeiten.Ware
  | .allgemein => .allgemein
  | .baeckerei => .baeckerei
  | .suesswaren => .suesswaren
  | .krankenhaus => .naturblumen
  | .naturblumen => .naturblumen

/-- § 1 Abs 1 bis 3: die Grenzen in Minuten, die nach den Lesarten in Betracht kommen: eine oder zwei. -/
def grenzen : Geschaeft → Nat × Nat
  | .baeckerei | .suesswaren | .krankenhaus => (87 * 60 + 30, 87 * 60 + 30)
  | .naturblumen => (72 * 60, 87 * 60 + 30)
  | .allgemein => (72 * 60, 72 * 60)

/-- § 11: Die Verordnung gilt seit 2008. -/
def giltAb (stichtag : Datum) : Bool := Datum.le ⟨2008, 1, 1⟩ stichtag

/-- § 1: Hält die Woche die Gesamtoffenhaltezeit ein? Bei zwei Lesarten `offen`, wo sie verschieden ausgehen. -/
def wochengrenze (g : Geschaeft) (woche : List Oeffnung) : Wertung :=
  let a := wochenUrteil giltAb (gesetzlich (ware g)) (grenzen g).1 woche
  let b := wochenUrteil giltAb (gesetzlich (ware g)) (grenzen g).2 woche
  if a = b then a else .offen

/-! ## Beschäftigung am Wochenende (§ 10) -/

/-- Die Art der Arbeit. -/
inductive Arbeit where
  /-- Verkaufstätigkeit nach Abs 1. -/
  | verkauf
  /-- Abschlussarbeiten (Abs 1 zweiter Satz). -/
  | abschluss
  /-- Arbeiten im unmittelbaren Zusammenhang (Abs 2); `vorOderNachMoeglich`: sie könnten vor oder nach der Ruhe
      vorgenommen werden. -/
  | zusammenhang (vorOderNachMoeglich : Wertung)
  deriving DecidableEq

/-- Die Tatsachen eines Einsatzes. -/
structure Einsatz where
  /-- Die Verkaufstätigkeit ist nach der Verordnung zulässig. -/
  taetigkeitZulaessig : Wertung
  /-- Der Einsatz liegt in der Wochenend- oder Feiertagsruhe. -/
  inRuhe : Bool
  jugendlich : Bool
  arbeit : Arbeit
  /-- Zeitpunkt der Arbeit (Minuten ab 0 Uhr). -/
  zeit : Nat
  /-- Festgesetzter Ladenschluss (Minuten ab 0 Uhr). -/
  ladenschluss : Nat
  /-- Abs 3: Die Zahl der Beschäftigten ist zur Deckung des regionalen Bedarfs unbedingt notwendig. -/
  anzahlNotwendig : Wertung

/-- Ein Tatbestandsmerkmal als Wertung. -/
def tat (b : Bool) : Wertung := if b then .ja else .nein

/-- § 10: Deckt die Verordnung den Einsatz am Tag `d`? `nein` heißt: § 10 lässt ihn nicht zu (andere Ausnahmen nach
    dem Arbeitsruhegesetz bleiben ungeprüft). Außerhalb der Wochenend- und Feiertagsruhe sagt § 10 nichts (`offen`). -/
def nachPara10Gedeckt (d : Datum) (e : Einsatz) : Wertung :=
  if !(giltAb d) then .offen
  else if !e.inRuhe then .offen
  else match e.arbeit with
    | .verkauf =>
        if e.jugendlich then .nein
        else Wertung.und e.taetigkeitZulaessig (Wertung.und (tat (decide (e.zeit ≤ e.ladenschluss))) e.anzahlNotwendig)
    | .abschluss =>
        if e.jugendlich then .nein
        else Wertung.und e.taetigkeitZulaessig
          (Wertung.und (tat (decide (e.zeit ≤ e.ladenschluss + 60))) e.anzahlNotwendig)
    | .zusammenhang vn =>
        if e.jugendlich then .offen else Wertung.und e.taetigkeitZulaessig vn.nicht

/-! ## Beispiele und Sätze -/

/-- **Süßwaren:** 6 bis 21 Uhr an fünf Tagen und 6 bis 18 Uhr am Samstag sind 87 Stunden: `ja`. Für ein
    gewöhnliches Geschäft ist dieselbe Woche `nein`, für Naturblumen anderswo `offen`. -/
theorem stmk_suesswaren_voller_rahmen_ja :
    wochengrenze .suesswaren (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = .ja
      ∧ wochengrenze .allgemein (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = .nein
      ∧ wochengrenze .naturblumen (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = .offen := by
  decide +kernel

/-- **Bäckerei:** ab 5.30 Uhr sind es 90 Stunden, mehr als die 87,5 Stunden: `nein`. -/
theorem stmk_baeckerei_90_stunden_nein :
    wochengrenze .baeckerei (musterwoche (5 * 60 + 30) (21 * 60) (5 * 60 + 30) (18 * 60)) = .nein
      ∧ summe dauer (musterwoche (5 * 60 + 30) (21 * 60) (5 * 60 + 30) (18 * 60)) = 90 * 60 := by
  decide +kernel

/-- Die 87,5 Stunden selbst: 5.30 bis 21 Uhr an fünf Tagen (77,5 Stunden) und am Samstag zehn Stunden. -/
example : wochengrenze .baeckerei (musterwoche (5 * 60 + 30) (21 * 60) (8 * 60) (18 * 60)) = .ja
    ∧ wochengrenze .baeckerei (musterwoche (5 * 60 + 30) (21 * 60) (7 * 60 + 59) (18 * 60)) = .nein
    ∧ wochengrenze .allgemein [⟨⟨2007, 12, 3⟩, 360, 720⟩] = .offen := by decide +kernel

/-- Ein Verkäufer am Sonntag, Ladenschluss 18 Uhr. -/
def beispielEinsatz : Einsatz :=
  { taetigkeitZulaessig := .ja, inRuhe := true, jugendlich := false, arbeit := .verkauf, zeit := 18 * 60,
    ladenschluss := 18 * 60, anzahlNotwendig := .ja }

/-- **Ladenschluss und Abschlussarbeiten:** bis 18 Uhr Verkauf, bis 19 Uhr Abschlussarbeiten, keine Minute mehr. -/
example : nachPara10Gedeckt ⟨2026, 12, 20⟩ beispielEinsatz = .ja
    ∧ nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with zeit := 18 * 60 + 1 } = .nein
    ∧ nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with arbeit := .abschluss, zeit := 19 * 60 } = .ja
    ∧ nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with arbeit := .abschluss, zeit := 19 * 60 + 1 } = .nein := by
  decide +kernel

/-- **Jugendliche, Ruhezeit, Zahl:** Jugendliche sind von Abs 1 ausgenommen; außerhalb der Ruhe gilt § 10 nicht. -/
example : nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with jugendlich := true } = .nein
    ∧ nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with inRuhe := false } = .offen
    ∧ nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with anzahlNotwendig := .offen } = .offen
    ∧ nachPara10Gedeckt ⟨2007, 12, 30⟩ beispielEinsatz = .offen := by decide +kernel

/-- **Abs 2:** Zusammenhangsarbeiten sind nur zulässig, soweit sie nicht vor oder nach der Ruhe möglich sind. -/
example : nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with arbeit := .zusammenhang .nein } = .ja
    ∧ nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with arbeit := .zusammenhang .ja } = .nein
    ∧ nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with arbeit := .zusammenhang .nein, jugendlich := true }
      = .offen := by decide +kernel

end AustrianLawLean.StmkOeffnV.Ergaenzung
