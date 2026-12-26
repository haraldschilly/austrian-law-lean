import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Wertung

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Abfertigung „alt“ und Ausschlussfristen nach dem Ende (§§ 51, 56)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 56 (`LOO40015984`, seit 1. 1. 2015), § 51 (`LOO40022570`,
seit 1. 8. 2021), Abruf vom 26. Dezember 2026. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 56 Abs 1**: „Die nachstehenden Absätze gelten nur, wenn das Dienstverhältnis vor dem 1. September 2003 begonnen hat.“
* **§ 56 Abs 2**, Z 1 und 3: „das Dienstverhältnis auf bestimmte Zeit eingegangen wurde (§ 4 Abs. 3) und durch Zeitablauf geendet hat“;
  „das Dienstverhältnis vom Vertragsbediensteten gekündigt wurde“.
* **§ 56 Abs 5**, Z 1: „mindestens zehn Jahre ununterbrochen gedauert hat“.
* **§ 56 Abs 9**: „Die Abfertigung beträgt nach einer Dauer des Dienstverhältnisses von 3 Jahren das Zweifache, 5 Jahren das Dreifache,
  10 Jahren das Vierfache, 15 Jahren das Sechsfache, 20 Jahren das Neunfache, 25 Jahren das Zwölffache“.
* **§ 56 Abs 13**, Satz 1 und 2: „Wird das Dienstverhältnis durch den Tod des Vertragsbediensteten aufgelöst, so tritt an die Stelle der
  Abfertigung ein Sterbekostenbeitrag. Dieser beträgt die Hälfte der Abfertigung.“
* **§ 51 Abs 6**, Satz 1: „Sämtliche Leistungs-, Feststellungs- und rechtsgestaltende Begehren und Ansprüche aus dem Titel der Beendigung
  eines Dienstverhältnisses können bei sonstigem Ausschluss nur binnen sechs Monaten nach Ablauf des Tages des Zugangs der
  Beendigungserklärung gerichtlich geltend gemacht werden.“ Satz 2: „Bei der Geltendmachung von Ansprüchen, deren Fälligkeit erst
  später eintritt, beginnt die Frist ab dem ersten Tag der Fälligkeit zu laufen.“
* **§ 51 Abs 7**: „Abweichend von Abs. 6 kann die Unwirksamkeit einer Entlassung nur binnen einem Monat nach Beendigung des
  Dienstverhältnisses gerichtlich geltend gemacht werden.“

## Geltungsbeginn

§ 56 in der Fassung seit 1. 1. 2015 (Abruf 26. 12. 2026). Frühere Fassungen (2002, 2007, 2011) sind nicht verglichen: `anspruch` gibt für
ein Ende vor dem 1. 1. 2015 `none`. § 51 Abs 6 lautete in der Fassung bis 31. 7. 2021 ohne das Wort ‚gerichtlich‘ und ohne Satz 2
(Fassung zum 1. 1. 2019); nach OGH 9 ObA 13/21h genügte damals jede Form. `ausschlussfristEnde` gibt für einen Zugang vor dem 1. 8. 2021
`none` (Lesart zum Übergang: maßgeblich ist der Zugang; eine Übergangsbestimmung dazu ist in §§ 74 bis 88 nicht gefunden).

## Rechtsprechung

Abgefragt am 26. 12. 2026 (`ris.py judikatur`): Rechtssätze zu § 51 und § 56 (Justiz, Vwgh) kein Treffer; Entscheidungstexte mit den
Suchworten ‚Oö. LVBG UND Abfertigung‘ sechs Treffer und ‚Oö. LVBG UND Verjährung‘ fünf.
* OGH 9 ObA 94/16p, 18. 8. 2016 (ECLI:AT:OGH0002:2016:009OBA00094.16P.0818.000): Der Abfertigungsanspruch wird erst mit dem Ende des
  Dienstverhältnisses fällig, die Sechsmonatsfrist beginnt dann. Darum ist `faellig` eine Eingabe, bei Abfertigung das Ende. Ob die
  Selbstkündigung in diesem Fall den Anspruch wahrte, entschied der OGH nicht: Das war nach den Voraussetzungen der Rechtsprechung im
  fortgesetzten Verfahren zu prüfen.
* OGH RS0060132 (zur GewO 1859, auch zu 9 ObA 94/16p geführt): Ist aus der Erklärung klar erkennbar, dass der Arbeitnehmer einen
  wichtigen Lösungsgrund in Anspruch nimmt, steht der Abfertigung nicht entgegen, dass er kündigte, statt auszutreten. Ebenso
  RS0031717 (zum AngG) für eine Kündigung, die in Wahrheit ein begründeter Austritt ist.
* OGH 9 ObA 13/21h, 29. 4. 2021 (ECLI:AT:OGH0002:2021:009OBA00013.21H.0429.000): zur früheren Fassung des § 51 Abs 6.
* OGH 9 ObA 6/05f, 29. 6. 2005 (ECLI:AT:OGH0002:2005:009OBA00006.05F.0629.000): Bemessung nach dem letzten Bezug, auch bei
  nicht nur vorübergehender Teilzeit (zu § 56 Abs 9).
* OGH 9 ObA 3/26w, 23. 4. 2026 (ECLI:AT:OGH0002:2026:009OBA00003.26W.0423.000): § 56 Abs 1 Satz 2 regelt nur die Abgrenzung zur
  Abfertigung neu (§ 55a).

## Befunde

* **Selbstkündigung schließt die Abfertigung nicht immer aus.** Aus wichtigem Grund, der klar erkennbar geltend gemacht wird, wahrt sie den Anspruch (RS0060132, RS0031717;
  `eigenkuendigung_wichtiger_grund`); Abs 3 und 5 geben ihn nach Eheschließung, Geburt, vor dem Ende
  einer Karenz oder bei Pension (`selbstkuendigung_mit_kind`, `ooe_abfertigung_ohne_grund_keine`).
* **Die Staffel ist eine Stufenfunktion** mit Sprüngen nach 3, 5, 10, 15, 20 und 25 Jahren (`monatsbezuege_stufen`).

## Lesarten

* **Jahre** sind vollendete Jahre der Dienstdauer (Eingabe in Monaten). Die Zurechnung anderer Dienstzeiten (Abs 12) steht in `zurechenbar`;
  sie ist bereits in der Eingabe `dauerMonate` enthalten.
* **Vollendetes Lebensjahr** (Abs 5 Z 1 lit a): nach `Grundlagen.Vollendung` in zwei Lesarten; am Geburtstag selbst `offen`.
* **Sechs Monate, zwei Monate** (Abs 3) und die Fristen des § 51: Bei Handlungsfristen verschiebt sich das Ende nach Art 5 EuFrÜb
  (Zivilrecht, `Regel.zivilrecht`), bei offener Notifikation des Karfreitags zwischen zwei Tagen. Zurückberechnete Fristen
  („spätestens zwei Monate vor Ablauf“) sind zwischen zwei Lesarten offen (`Fristfunktion.rueckwaerts`).

## Nicht modelliert

* § 56 Abs 2 Z 2 bis 8 Ausführungen: Ob den Bediensteten ein Verschulden trifft, ein wichtiger Grund vorliegt oder die Nichtverlängerung
  zu vertreten ist, ist eine Wertung als Eingabe (`Wertung`); das Modell entscheidet sie nicht.
* § 48a Abs 4 erster Satz (Unwirksamkeit der Karenz) steht in `OoeLVBG.Familienfreistellung`.
* § 56 Abs 4 Satz 3 und 4 (Vorrang zwischen zwei Anspruchsberechtigten), Abs 10 bis 18 außer der Wahl der Bezugsbasis (`bezugsbasis`)
  und der Zurechnung (`zurechenbar`): Abs 13 letzter Teil (wer den Sterbekostenbeitrag bekommt) Abs 18.
* § 56a (Pensionskasse).
* § 73a (eingetragene Partnerschaft, betrifft § 56 Abs 3 und 4): nicht bearbeitet; die Eingaben zur Eheschließung prüfen nicht, wer darunter fällt.
* Die verschiedenen Altersgrenzen für Frauen und Männer (Abs 5 Z 1 lit a) sind nicht am Gleichbehandlungsrecht geprüft.
* § 72 (Vertragslehrpersonen: `anspruch` gibt `none`); der Anwendungsbereich nach § 2 (ausgenommene Gruppen) ist vorausgesetzt.
-/

-- Modultabelle: §§ 51 Abs 6 und 7, 56 OÖ LVBG, Abfertigung und Ausschlussfristen | `monatsbezuege_stufen`, `selbstkuendigung_mit_kind`

namespace AustrianLawLean.OoeLVBG.Abfertigung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Die modellierte Fassung des § 56 gilt für ein Ende ab 1. 1. 2015. -/
def stichtag56 : Datum := ⟨2015, 1, 1⟩

/-- Die modellierte Fassung des § 51 Abs 6 und 7 gilt für einen Zugang ab 1. 8. 2021. -/
def stichtag51 : Datum := ⟨2021, 8, 1⟩

/-- § 56 Abs 2: wie das Dienstverhältnis endet. -/
inductive EndeArt where
  /-- Befristet und durch Zeitablauf beendet (Abs 2 Z 1). -/
  | zeitablauf
  /-- Unbefristetes Dienstverhältnis, das kraft Gesetzes endet (§ 51 Abs 5: 780. Lebensmonat; § 29 Abs 9: ein Jahr Dienstverhinderung):
      kein Fall des Abs 2. -/
  | kraftGesetzes
  /-- Kündigung durch den Dienstgeber; `z136`: nach § 53 Abs 2 Z 1, 3 oder 6 (Abs 2 Z 2). -/
  | kuendigungDienstgeber (z136 : Bool)
  /-- Kündigung durch die oder den Vertragsbediensteten (Abs 2 Z 3). -/
  | kuendigungSelbst
  /-- Entlassung nach § 55 Abs 2; `verschuldet` ist eine Wertung (Abs 2 Z 4). -/
  | entlassungAbs2 (verschuldet : Wertung)
  /-- Entlassung nach § 55 Abs 3 oder 4 (Abs 2 Z 5). -/
  | entlassungAbs3oder4
  /-- Vorzeitiger Austritt; `wichtigerGrund` ist eine Wertung (Abs 2 Z 6). -/
  | austritt (wichtigerGrund : Wertung)
  /-- Einvernehmliche Auflösung; `abfertigungVereinbart` (Abs 2 Z 7). -/
  | einvernehmlich (abfertigungVereinbart : Bool)
  /-- § 51 Abs 1 Z 3 oder 6 (Übernahme in ein öffentlich-rechtliches Dienstverhältnis, Verwaltungsgericht), Abs 2 Z 8. -/
  | uebernahme
  /-- Tod (§ 56 Abs 13). -/
  | tod
  deriving DecidableEq, Repr

/-- § 56 Abs 2: Steht die Art des Endes dem Anspruch entgegen? `tod` ist hier nicht ausgeschlossen (Abs 13 gibt den Sterbekostenbeitrag).
    Offene Wertungen bleiben `offen`. @key 10000420/p56/abs2 -/
def ausgeschlossen : EndeArt → Wertung
  | .zeitablauf => .ja
  | .kraftGesetzes => .nein
  | .kuendigungDienstgeber z136 => Wertung.ofBool z136
  | .kuendigungSelbst => .ja
  | .entlassungAbs2 v => v
  | .entlassungAbs3oder4 => .ja
  | .austritt w => Wertung.nicht w
  | .einvernehmlich v => Wertung.ofBool (!v)
  | .uebernahme => .ja
  | .tod => .nein

/-- § 56 Abs 3: der Grund, aus dem trotz Selbstkündigung eine Abfertigung gebührt. Die Fristen stehen für die Ehe in `ehefrist`, für die Karenz in
    `karenzfrist`; die übrigen sind Eingabe. Die Eingabe sagt, ob die Frist gewahrt ist; `offen` bleibt offen. -/
inductive Ausnahme where
  /-- Abs 3 Z 1: verheiratet und Kündigung innerhalb von sechs Monaten nach der Eheschließung. -/
  | eheschliessung (verheiratet : Bool) (fristGewahrt : Wertung) (schonFuerDieseEheBezogen : Bool)
  /-- Abs 3 Z 2: Geburt, Annahme an Kindesstatt oder Pflege eines Kindes unter zwei Jahren; das Kind lebt beim Ausscheiden. -/
  | kind (fristGewahrt : Wertung) (kindLebt kindUnterZweiOderGeburt schonFuerDiesesKindBezogen : Bool)
  /-- Abs 3 Z 3 und 4: spätestens zwei Monate vor Ablauf der (verlängerten) Karenz. -/
  | karenz (fristGewahrt : Wertung) (schonFuerDiesesKindBezogen : Bool)
  /-- Abs 3 Z 5: während einer Teilzeitbeschäftigung nach MSchG, VKG oder § 25a Abs 3. -/
  | teilzeit
  /-- Abs 3 Z 6: spätestens drei Monate vor Ablauf einer Bildungskarenz im Anschluss an eine Karenz. -/
  | bildungskarenz (fristGewahrt : Wertung) (schonFuerDiesesKindBezogen : Bool)
  deriving DecidableEq, Repr

/-- § 56 Abs 3 mit Abs 4 Satz 1 und 2: Greift die Ausnahme (Abs 4: aus Anlass der Eheschließung nur einmal, für ein Kind nach Z 2 bis 4
    und 6 nur einmal)? Z 5 ist nicht auf einmal beschränkt. @key 10000420/p56/abs3 @key 10000420/p56/abs4/satz1-2 -/
def Ausnahme.greift : Ausnahme → Wertung
  | .eheschliessung v f b => Wertung.und f (Wertung.ofBool (v && !b))
  | .kind f l u b => Wertung.und f (Wertung.ofBool (l && u && !b))
  | .karenz f b => Wertung.und f (Wertung.ofBool (!b))
  | .teilzeit => .ja
  | .bildungskarenz f b => Wertung.und f (Wertung.ofBool (!b))

/-- § 56 Abs 3 Z 1: Kündigung innerhalb von sechs Monaten nach der Eheschließung; das Ende der Frist verschiebt sich (Art 5 EuFrÜb). Für eine Kündigung
    vor dem 1. 1. 2015 (nicht verglichene Fassung) `offen`. -/
def ehefrist (hochzeit kuendigung : Datum) (k : Fristkalender) : Wertung :=
  if Datum.lt kuendigung stichtag56 = true then .offen
  else if Datum.lt kuendigung hochzeit = true then .nein
  else (Regel.zivilrecht.ende k (hochzeit.plusMonate 6).toTag).rechtzeitig kuendigung.toTag

/-- § 56 Abs 3 Z 3 und 4: spätestens zwei Monate vor Ablauf der Karenz (zurückberechnet, zwischen zwei Lesarten offen).
    `ablauf` ist der erste Tag nach dem letzten Karenztag, die Frist endet dann zwei Monate davor. Kündigung vor dem 1. 1. 2015: `offen`. -/
def karenzfrist (ablauf kuendigung : Datum) (monate : Nat) (k : Fristkalender) : Wertung :=
  if Datum.lt kuendigung stichtag56 = true then .offen
  else
  let spaeter := (Datum.mk (ablauf.jahr - 1) ablauf.monat ablauf.tag).plusMonate (12 - monate)
  (Fristfunktion.rueckwaerts.ende k spaeter.toTag).rechtzeitig kuendigung.toTag

/-- § 56 Abs 3 Z 1 bis 6 mit Abs 4 Satz 5: Die Ausnahme zählt nicht, wenn beim Ausscheiden ein weiteres Dienstverhältnis zu einer
    inländischen Gebietskörperschaft besteht. @key 10000420/p56/abs4/satz5 -/
def ausnahmeGreift (a : Option Ausnahme) (weiteresDienstverhaeltnis : Bool) : Wertung :=
  match a with
  | none => .nein
  | some x => Wertung.und (Wertung.ofBool (!weiteresDienstverhaeltnis)) x.greift

/-- § 56 Abs 5: die Fälle, in denen trotz Ausschlusses nach Abs 2 eine Abfertigung gebührt. -/
inductive Alterslage where
  /-- Z 1 lit a: Kündigung nach Vollendung des 65. (Männer) oder 60. (Frauen) Lebensjahres. -/
  | alter (frau : Bool) (geburt kuendigung : Datum)
  /-- Z 1 lit b: Kündigung wegen vorzeitiger Alterspension bei langer Versicherungsdauer. -/
  | langeVersicherung
  /-- Z 2: Kündigung wegen Pension aus geminderter Arbeitsfähigkeit. -/
  | gemindertFaehig
  /-- Z 3: Zeitablauf, nicht aus eigenem vertretbarem Grund nicht verlängert (Wertung). -/
  | nichtVerlaengert (vomBedienstetenZuVertreten : Wertung)
  deriving DecidableEq, Repr

/-- Die Altersgrenze des Abs 5 Z 1 lit a (65 Männer, 60 Frauen). -/
def altersgrenze (frau : Bool) : Nat := if frau then 60 else 65

/-- § 56 Abs 5: Greift der Fall? Z 1 verlangt zehn Jahre ununterbrochen, Z 3 fünf Jahre (ohne das Wort ‚ununterbrochen‘: bei fünf Jahren
    Gesamtdauer mit Unterbrechung `offen`). Z 1 und 2 setzen eine Selbstkündigung voraus, Z 3 den Zeitablauf. @key 10000420/p56/abs5 -/
def abs5Greift (lage : Alterslage) (ende : EndeArt) (ununterbrochenMonate dauerMonate : Nat) : Wertung :=
  match lage with
  | .alter frau g k =>
    if ende = .kuendigungSelbst ∧ 120 ≤ ununterbrochenMonate then
      Vollendung.einig (fun l => Datum.lt (Vollendung.tag l g (altersgrenze frau)) k)
    else .nein
  | .langeVersicherung => Wertung.ofBool (decide (ende = .kuendigungSelbst ∧ 120 ≤ ununterbrochenMonate))
  | .gemindertFaehig => Wertung.ofBool (decide (ende = .kuendigungSelbst))
  | .nichtVerlaengert v =>
    if ende ≠ .zeitablauf then .nein
    else Wertung.und (Wertung.nicht v)
      (if 60 ≤ ununterbrochenMonate then .ja else if 60 ≤ dauerMonate then .offen else .nein)

/-- § 56 Abs 9: Zahl der Monatsbezüge nach vollendeten Jahren. @key 10000420/p56/abs9 -/
def monatsbezuege (dauerMonate : Nat) : Nat :=
  if 300 ≤ dauerMonate then 12
  else if 240 ≤ dauerMonate then 9
  else if 180 ≤ dauerMonate then 6
  else if 120 ≤ dauerMonate then 4
  else if 60 ≤ dauerMonate then 3
  else if 36 ≤ dauerMonate then 2
  else 0

/-- Das Ergebnis der Abfertigung. -/
inductive Zahlung where
  /-- Keine Abfertigung. -/
  | keine
  /-- Abfertigung in Cent. -/
  | abfertigung (cent : Nat)
  /-- Sterbekostenbeitrag in Cent (§ 56 Abs 13). -/
  | sterbekosten (cent : Nat)
  deriving DecidableEq, Repr

/-- Eingaben der Abfertigung. `dauerMonate` enthält die zugerechneten Zeiten (`zurechenbar`), ohne die Dauer einer
    Freistellung aus dem Zeitwertkonto (§ 25c Abs 7); `bezugCent` ist der Monatsbezug samt
    Kinderbeihilfe der richtigen Basis (`bezugsbasis`). -/
structure Fall where
  /-- Beginn des Dienstverhältnisses. -/
  beginn : Datum
  /-- Ende des Dienstverhältnisses. -/
  ende : Datum
  /-- Art des Endes. -/
  art : EndeArt
  /-- Dauer in vollen Monaten. -/
  dauerMonate : Nat
  /-- Ununterbrochene Dauer in vollen Monaten. -/
  ununterbrochenMonate : Nat
  /-- Monatsbezug samt Kinderbeihilfe in Cent. -/
  bezugCent : Nat
  /-- Ausnahme des Abs 3, wenn eine behauptet wird. -/
  ausnahme : Option Ausnahme
  /-- Fall des Abs 5, wenn einer behauptet wird. -/
  abs5 : Option Alterslage
  /-- Besteht beim Ausscheiden ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft? -/
  weiteresDienstverhaeltnis : Bool
  /-- RS0060132, RS0031717 (für § 56 herangezogen in OGH 9 ObA 94/16p): Ist aus der Selbstkündigung klar erkennbar, dass ein wichtiger Lösungsgrund in Anspruch
      genommen wird, und liegt er vor? Dann steht sie der Abfertigung nicht entgegen. Nur bei `kuendigungSelbst` gelesen. -/
  eigenkuendigungWichtig : Wertung
  /-- § 56 Abs 13 Satz 4: Sind gesetzliche Erben vorhanden, zu deren Erhaltung der Erblasser gesetzlich verpflichtet war? Nur bei `tod`
      gelesen. -/
  unterhaltsberechtigteErben : Bool
  /-- Vertragslehrperson: für sie ändert § 72 den § 56 (Unterrichtsperioden, andere Bemessung), das rechnet das Modell nicht. -/
  vertragslehrer : Bool

/-- § 56 Abs 1 bis 5, 9 und 13: die Abfertigung. Der halbe Betrag des Sterbekostenbeitrags wird auf ganze Cent abgerundet (Lesart). `none`: § 56 gilt nicht (Beginn ab 1. September 2003, dann § 55a, oder Ende vor dem
    1. 1. 2015, ältere Fassung), Vertragslehrperson (§ 72), beim Tod ohne unterhaltsberechtigte Erben (dann nur eine Kann-Leistung an die
    Personen, die das Begräbnis bezahlt haben), oder eine Wertung zu Abs 2, ein Fall des Abs 3 oder 5 oder der wichtige Grund der
    Selbstkündigung ist offen, oder die Eingaben sind unmöglich (ununterbrochene Dauer länger als die Dauer, Ende vor dem Beginn). @key 10000420/p56/abs1a @key 10000420/p56/abs13/satz1-6
    @key 10000420/p56/abs1
    @nicht-modelliert 10000420/p56/abs4/satz3-4: Vorrang zwischen zwei Anspruchsberechtigten; nicht bearbeitet
    @nicht-modelliert 10000420/p56/abs4/satz6: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p56/abs4/satz7: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p56/abs13/satz7: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p56/abs13/satz8: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p56/abs6: entfallen
    @nicht-modelliert 10000420/p56/abs7: entfallen
    @nicht-modelliert 10000420/p56/abs8: entfallen
    @nicht-modelliert 10000420/p56/abs14: entfallen
    @nicht-modelliert 10000420/p56/abs18: Zeiten nach § 3 Abs 6 im nachfolgenden Dienstverhältnis; nicht bearbeitet -/
def anspruch (f : Fall) : Option Zahlung :=
  if f.vertragslehrer = true ∨ ¬ Datum.lt f.beginn ⟨2003, 9, 1⟩ = true ∨ Datum.lt f.ende stichtag56 = true
      ∨ f.dauerMonate < f.ununterbrochenMonate ∨ Datum.lt f.ende f.beginn = true then none
  else if f.art = .tod then
    if f.unterhaltsberechtigteErben = false then none else some (.sterbekosten (if f.dauerMonate < 36 then f.bezugCent else monatsbezuege f.dauerMonate * f.bezugCent / 2))
  else
    let voll : Zahlung := if monatsbezuege f.dauerMonate = 0 then .keine else .abfertigung (monatsbezuege f.dauerMonate * f.bezugCent)
    if ausgeschlossen f.art = .nein then some voll
    else if f.art = .kuendigungSelbst ∧ ausnahmeGreift f.ausnahme f.weiteresDienstverhaeltnis = .ja then some voll
    else if f.art = .kuendigungSelbst ∧ f.eigenkuendigungWichtig = .ja then some voll
    else
      let sonst : Option Zahlung :=
        if ausgeschlossen f.art = .offen ∨ (f.art = .kuendigungSelbst ∧
            (f.eigenkuendigungWichtig = .offen ∨ ausnahmeGreift f.ausnahme f.weiteresDienstverhaeltnis = .offen)) then none
        else some .keine
      match f.abs5 with
      | none => sonst
      | some a =>
        match abs5Greift a f.art f.ununterbrochenMonate f.dauerMonate with
        | .ja => some voll
        | .nein => sonst
        | .offen => none

/-- § 56 Abs 10, 11, 15 und 16: welcher Monatsbezug die Grundlage ist. -/
inductive Bezugsfall where
  /-- Ende während einer Elternteilzeit durch Kündigung des Dienstgebers, unverschuldete Entlassung, begründeten Austritt oder
      einvernehmlich: das frühere Ausmaß (Abs 10). -/
  | elternteilzeitAndereBeendigung
  /-- Selbstkündigung während der Elternteilzeit (Abs 3 Z 5): Durchschnitt der letzten fünf Jahre ohne Karenz (Abs 11). -/
  | elternteilzeitSelbst
  /-- Ende während oder mit Ablauf einer Bildungskarenz: letzter Monat davor (Abs 15; § 48a Abs 4 auch für die Bildungsteilzeit;
      § 56 Abs 17: sinngemäß bei Familienhospiz nach § 47a Abs 1 Z 2 oder 3). -/
  | bildungskarenz
  /-- Ende während einer Pflegekarenz: letzter Monat vor Antritt (§ 48a Abs 4 fünfter Satz, sinngemäß nach § 49a Abs 1 dritter
      Satz). -/
  | pflegekarenz
  /-- Freistellung oder Teilzeit aus dem Zeitwertkonto: Ausmaß im Monat davor (§ 25c Abs 7). -/
  | zeitwertkonto
  /-- Teilzeit mit Altersteilzeitgeld: Ausmaß vor der Herabsetzung (Abs 16). -/
  | altersteilzeit
  /-- Alle anderen: der letzte Monat (Abs 9). -/
  | regel
  deriving DecidableEq, Repr

/-- § 56 Abs 9 bis 16: die Grundlage in Cent, aus den vier möglichen Werten (letzter Monat, früheres Ausmaß, Fünfjahresdurchschnitt,
    Monat vor der Karenz). @key 10000420/p49a/abs1/satz3 @key 10000420/p56/abs10 @key 10000420/p56/abs11 @key 10000420/p56/abs15 @key 10000420/p56/abs16
    @key 10000420/p56/abs17 -/
def bezugsbasis (fall : Bezugsfall) (letzterMonat frueheresAusmass durchschnitt5 vorKarenz : Nat) : Nat :=
  match fall with
  | .elternteilzeitAndereBeendigung => frueheresAusmass
  | .elternteilzeitSelbst => durchschnitt5
  | .bildungskarenz => vorKarenz
  | .pflegekarenz => vorKarenz
  | .zeitwertkonto => vorKarenz
  | .altersteilzeit => frueheresAusmass
  | .regel => letzterMonat

/-- § 56 Abs 12: Zustand eines früheren Dienstverhältnisses zu einer inländischen Gebietskörperschaft. -/
inductive Vorzeit where
  /-- Für den Ruhegenuss angerechnet, mit Anwartschaft oder Anspruch (Z 1). -/
  | fuerRuhegenussAngerechnet
  /-- Noch andauernd (Z 2 lit a). -/
  | andauernd
  /-- So beendet, dass kein Abfertigungsanspruch bestand; `nurWegenEintritt`: nur beendet, um unmittelbar in den Landesdienst einzutreten. -/
  | ohneAnspruchBeendet (nurWegenEintritt : Bool)
  /-- Mit Abfertigung beendet (Z 3). -/
  | abgefertigt
  /-- Sonst. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 56 Abs 12: Wird die Zeit der Dauer zugerechnet? @key 10000420/p56/abs12 -/
def zurechenbar : Vorzeit → Bool
  | .fuerRuhegenussAngerechnet => false
  | .andauernd => false
  | .ohneAnspruchBeendet n => n
  | .abgefertigt => false
  | .sonst => true

/-- § 51 Abs 6 und 7: das letzte Ende der Ausschlussfrist. Abs 6: sechs Monate nach dem Zugang, bei später fälligen Ansprüchen nach
    der Fälligkeit; Abs 7 (Entlassung): ein Monat nach dem Ende des Dienstverhältnisses. `none`: Zugang vor dem 1. 8. 2021.
    @key 10000420/p51/abs6/satz1-2 @key 10000420/p51/abs7
    @nicht-modelliert 10000420/p51/abs6/satz4: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p51/abs6/satz5: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p51/abs6/satz3: Unwirksamkeit der Rückversetzung in ein kündbares Dienstverhältnis; nicht bearbeitet
    @nicht-modelliert 10000420/p51/abs1: Arten des Endes; hier nur über `EndeArt` für § 56 erfasst
    @nicht-modelliert 10000420/p51/abs2: Auflösung auf Probe; nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000420/p51/abs3: Unwirksamkeit und Umdeutung von Kündigung und Entlassung; nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000420/p51/abs4: Verweis auf § 20 Abs 3 für diese Fälle; nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000420/p51/abs5: Ende mit dem 780. Lebensmonat; nicht Gegenstand dieses Moduls -/
def ausschlussfristEnde (entlassungUnwirksam : Bool) (zugang faellig endeDienst : Datum) (k : Fristkalender) : Option Ende :=
  if Datum.lt zugang stichtag51 = true then none
  else if entlassungUnwirksam then some (Regel.zivilrecht.ende k (endeDienst.plusMonate 1).toTag)
  else some (Regel.zivilrecht.ende k ((if Datum.lt zugang faellig = true then faellig else zugang).plusMonate 6).toTag)

/-- § 51 Abs 6 und 7: Ist die Geltendmachung am Tag `tag` rechtzeitig und gerichtlich? Außergerichtlich genügt nicht. -/
def rechtzeitigGeltend (entlassungUnwirksam gerichtlich : Bool) (zugang faellig endeDienst tag : Datum) (k : Fristkalender) :
    Option Wertung :=
  (ausschlussfristEnde entlassungUnwirksam zugang faellig endeDienst k).map fun e =>
    if gerichtlich then e.rechtzeitig tag.toTag else .nein

/-! ## Sätze -/

/-- § 56 Abs 9: die Sprünge der Staffel auf beiden Seiten. -/
theorem monatsbezuege_stufen :
    monatsbezuege 35 = 0 ∧ monatsbezuege 36 = 2 ∧ monatsbezuege 59 = 2 ∧ monatsbezuege 60 = 3 ∧ monatsbezuege 119 = 3 ∧
      monatsbezuege 120 = 4 ∧ monatsbezuege 179 = 4 ∧ monatsbezuege 180 = 6 ∧ monatsbezuege 239 = 6 ∧ monatsbezuege 240 = 9 ∧
      monatsbezuege 299 = 9 ∧ monatsbezuege 300 = 12 := by decide

/-- § 56 Abs 9: Mehr Dienstzeit ergibt nie weniger Monatsbezüge. -/
theorem monatsbezuege_monoton {a b : Nat} (h : a ≤ b) : monatsbezuege a ≤ monatsbezuege b := by
  unfold monatsbezuege
  repeat' split
  all_goals omega

example : monatsbezuege 40 ≤ monatsbezuege 200 := monatsbezuege_monoton (by omega)

/-- Ein Musterfall: Dienstbeginn 2000, Ende 2026, 27 Jahre, Monatsbezug 3 000 Euro, Kündigung durch den Dienstgeber ohne Z 1, 3, 6. -/
def muster : Fall :=
  { beginn := ⟨2000, 1, 1⟩, ende := ⟨2026, 12, 31⟩, art := .kuendigungDienstgeber false, dauerMonate := 324,
    ununterbrochenMonate := 324, bezugCent := 300000, ausnahme := none, abs5 := none, weiteresDienstverhaeltnis := false,
    eigenkuendigungWichtig := .nein, unterhaltsberechtigteErben := true, vertragslehrer := false }

/-- § 56: die Grenzfälle am Stichtag 1. 9. 2003 und 1. 1. 2015, Zwölffaches, Selbstkündigung, Tod. -/
theorem ooe_lvbg_anspruch_beispiele :
    anspruch muster = some (.abfertigung 3600000) ∧
    anspruch { muster with beginn := ⟨2003, 8, 31⟩ } = some (.abfertigung 3600000) ∧
    anspruch { muster with beginn := ⟨2003, 9, 1⟩ } = none ∧
    anspruch { muster with ende := ⟨2014, 12, 31⟩ } = none ∧
    anspruch { muster with art := .kuendigungSelbst } = some .keine ∧
    anspruch { muster with art := .kuendigungDienstgeber true } = some .keine ∧
    anspruch { muster with art := .tod } = some (.sterbekosten 1800000) ∧
    anspruch { muster with art := .tod, dauerMonate := 35, ununterbrochenMonate := 35 } = some (.sterbekosten 300000) ∧
    anspruch { muster with art := .tod, unterhaltsberechtigteErben := false } = none ∧
    anspruch { muster with art := .kraftGesetzes } = some (.abfertigung 3600000) ∧
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some (.karenz .offen false) } = none ∧
    anspruch { muster with dauerMonate := 24, ununterbrochenMonate := 24 } = some .keine ∧
    anspruch { muster with vertragslehrer := true } = none := by decide

/-- § 56 Abs 2: Welche Arten des Endes den Anspruch ausschließen; eine offene Wertung bleibt offen. -/
theorem ausgeschlossen_liste :
    ausgeschlossen .zeitablauf = .ja ∧ ausgeschlossen (.kuendigungDienstgeber false) = .nein ∧
    ausgeschlossen (.entlassungAbs2 .nein) = .nein ∧ ausgeschlossen (.entlassungAbs2 .ja) = .ja ∧
    ausgeschlossen (.entlassungAbs2 .offen) = .offen ∧
    ausgeschlossen (.austritt .ja) = .nein ∧ ausgeschlossen (.austritt .nein) = .ja ∧ ausgeschlossen (.austritt .offen) = .offen ∧
    ausgeschlossen (.einvernehmlich true) = .nein ∧ ausgeschlossen (.einvernehmlich false) = .ja ∧
    ausgeschlossen .kraftGesetzes = .nein ∧ ausgeschlossen .uebernahme = .ja ∧ ausgeschlossen .entlassungAbs3oder4 = .ja ∧
    ausgeschlossen .tod = .nein := by decide

/-- § 56 Abs 2 und 5: eine offene Wertung zur Entlassung oder zum Austritt gibt kein Ergebnis; unmögliche Eingaben ebenso. -/
theorem offene_wertung_und_eingaben :
    anspruch { muster with art := .entlassungAbs2 .offen } = none ∧ anspruch { muster with art := .austritt .offen } = none ∧
    anspruch { muster with art := .entlassungAbs2 .nein } = some (.abfertigung 3600000) ∧
    anspruch { muster with art := .zeitablauf, abs5 := some (.nichtVerlaengert .offen) } = none ∧
    anspruch { muster with art := .zeitablauf, abs5 := some (.nichtVerlaengert .ja) } = some .keine ∧
    anspruch { muster with ununterbrochenMonate := 325 } = none ∧
    anspruch { muster with beginn := ⟨2003, 1, 1⟩, ende := ⟨2002, 12, 31⟩ } = none := by decide

/-- § 56 Abs 3 Z 2: Selbstkündigung mit Kind gibt die volle Abfertigung; bei schon bezogener oder mit weiterem Dienstverhältnis nicht. -/
theorem selbstkuendigung_mit_kind :
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some (.kind .ja true true false) } = some (.abfertigung 3600000) ∧
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some (.kind .ja true true true) } = some .keine ∧
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some (.kind .ja false true false) } = some .keine ∧
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some (.kind .ja true true false), weiteresDienstverhaeltnis := true }
      = some .keine ∧
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some .teilzeit } = some (.abfertigung 3600000) ∧
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some (.eheschliessung true .ja true) } = some .keine ∧
    anspruch { muster with art := .kuendigungSelbst, ausnahme := some (.eheschliessung false .ja false) } = some .keine := by decide

/-- § 56 Abs 3 Z 3, 4 und 6: Fristen als Eingabe. -/
theorem ooe_lvbg_ausnahme_beispiele :
    (Ausnahme.karenz .ja false).greift = .ja ∧ (Ausnahme.karenz .nein false).greift = .nein ∧
    (Ausnahme.bildungskarenz .ja false).greift = .ja ∧ (Ausnahme.eheschliessung true .ja false).greift = .ja ∧ (Ausnahme.eheschliessung false .ja false).greift = .nein := by decide

/-- Eigenkündigung aus wichtigem Grund (RS0060132, RS0031717): wahrt die Abfertigung; offen bleibt offen, außer eine Ausnahme des Abs 3 greift. -/
theorem eigenkuendigung_wichtiger_grund :
    anspruch { muster with art := .kuendigungSelbst, eigenkuendigungWichtig := .ja } = some (.abfertigung 3600000) ∧
    anspruch { muster with art := .kuendigungSelbst, eigenkuendigungWichtig := .offen } = none ∧
    anspruch { muster with art := .kuendigungSelbst, eigenkuendigungWichtig := .offen, ausnahme := some .teilzeit }
      = some (.abfertigung 3600000) := by decide

/-- § 56 Abs 2 bis 5: ohne Ausnahme und ohne Fall des Abs 5 gibt eine ausgeschlossene Beendigung nie eine Abfertigung. -/
theorem ooe_abfertigung_ohne_grund_keine (f : Fall) (ha : ausgeschlossen f.art = .ja) (hb : f.ausnahme = none) (hc : f.abs5 = none)
    (hw : f.eigenkuendigungWichtig = .nein) (hv : f.vertragslehrer = false) (hd : Datum.lt f.beginn ⟨2003, 9, 1⟩ = true) (he : Datum.lt f.ende stichtag56 = false)
    (hm : ¬ f.dauerMonate < f.ununterbrochenMonate) (hb' : Datum.lt f.ende f.beginn = false) : anspruch f = some .keine := by
  have ht : f.art ≠ .tod := by
    intro h; rw [h] at ha; simp [ausgeschlossen] at ha
  simp [anspruch, hw, hv, hd, he, ht, ha, hb, hc, hm, hb', ausnahmeGreift]

example : anspruch { muster with art := .uebernahme } = some .keine :=
  ooe_abfertigung_ohne_grund_keine _ (by decide) rfl rfl rfl rfl (by decide) (by decide) (by decide) (by decide)

/-- § 56 Abs 5 Z 1: Altersgrenze 60 für Frauen, am 60. Geburtstag offen, am Tag danach ja; zehn Jahre nötig. -/
theorem abs5_alter_grenze :
    abs5Greift (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 11⟩) .kuendigungSelbst 120 120 = .ja ∧
    abs5Greift (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 10⟩) .kuendigungSelbst 120 120 = .offen ∧
    abs5Greift (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 9⟩) .kuendigungSelbst 120 120 = .nein ∧
    abs5Greift (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 11⟩) .kuendigungSelbst 119 119 = .nein ∧
    abs5Greift (.alter false ⟨1966, 3, 10⟩ ⟨2026, 3, 11⟩) .kuendigungSelbst 120 120 = .nein ∧
    abs5Greift .gemindertFaehig .kuendigungSelbst 1 1 = .ja ∧
    abs5Greift .langeVersicherung .kuendigungSelbst 119 119 = .nein ∧
    abs5Greift (.nichtVerlaengert .nein) .zeitablauf 60 60 = .ja ∧
    abs5Greift (.nichtVerlaengert .nein) .zeitablauf 59 59 = .nein ∧
    abs5Greift (.nichtVerlaengert .ja) .zeitablauf 60 60 = .nein ∧
    abs5Greift (.nichtVerlaengert .nein) .zeitablauf 36 72 = .offen := by decide +kernel

/-- § 56 Abs 10 bis 16: welche Grundlage gilt. -/
theorem bezugsbasis_beispiele :
    bezugsbasis .elternteilzeitAndereBeendigung 1 2 3 4 = 2 ∧ bezugsbasis .elternteilzeitSelbst 1 2 3 4 = 3 ∧
    bezugsbasis .bildungskarenz 1 2 3 4 = 4 ∧ bezugsbasis .zeitwertkonto 1 2 3 4 = 4 ∧ bezugsbasis .pflegekarenz 1 2 3 4 = 4 ∧ bezugsbasis .altersteilzeit 1 2 3 4 = 2 ∧ bezugsbasis .regel 1 2 3 4 = 1 := by decide

/-- § 56 Abs 12: Nur `sonst` und die Beendigung zum unmittelbaren Eintritt zählen. -/
theorem zurechenbar_liste :
    zurechenbar .sonst = true ∧ zurechenbar (.ohneAnspruchBeendet true) = true ∧ zurechenbar (.ohneAnspruchBeendet false) = false ∧
    zurechenbar .andauernd = false ∧ zurechenbar .abgefertigt = false ∧ zurechenbar .fuerRuhegenussAngerechnet = false := by decide

/-- § 56 Abs 3 Z 1: Hochzeit am 20. 5. 2026, sechs Monate enden am 20. 11. 2026 (Freitag). -/
theorem ehefrist_grenze :
    ehefrist ⟨2026, 5, 20⟩ ⟨2026, 11, 20⟩ (argKalender .offen) = .ja ∧
    ehefrist ⟨2026, 5, 20⟩ ⟨2026, 5, 19⟩ (argKalender .offen) = .nein ∧
    ehefrist ⟨2026, 5, 20⟩ ⟨2026, 11, 21⟩ (argKalender .offen) = .nein ∧
    ehefrist ⟨2026, 5, 28⟩ ⟨2026, 11, 30⟩ (argKalender .offen) = .ja ∧
    ehefrist ⟨2014, 5, 20⟩ ⟨2014, 6, 2⟩ (argKalender .offen) = .offen := by decide +kernel

/-- § 56 Abs 3 Z 3: Karenz bis 30. 6. 2026 (Ablauf 1. 7.), zwei Monate vorher ist der 1. 5. 2026 (Staatsfeiertag): offen
    zwischen 30. 4. und 1. 5. -/
theorem karenzfrist_grenze :
    karenzfrist ⟨2026, 7, 1⟩ ⟨2026, 4, 30⟩ 2 (argKalender .offen) = .ja ∧
    karenzfrist ⟨2026, 7, 1⟩ ⟨2026, 5, 1⟩ 2 (argKalender .offen) = .offen ∧
    karenzfrist ⟨2026, 7, 1⟩ ⟨2026, 5, 4⟩ 2 (argKalender .offen) = .nein ∧
    karenzfrist ⟨2027, 4, 29⟩ ⟨2027, 3, 1⟩ 2 (argKalender .offen) = .nein ∧
    karenzfrist ⟨2015, 2, 1⟩ ⟨2014, 11, 3⟩ 2 (argKalender .offen) = .offen := by decide +kernel

/-- § 51 Abs 6 und 7: Zugang am 15. 1. 2026, sechs Monate später Mittwoch, 15. 7. 2026; später fällig beginnt ab Fälligkeit; die
    Entlassung ein Monat nach dem Ende; außergerichtlich genügt nicht; Zugang vor dem 1. 8. 2021 `none`. -/
theorem ausschlussfrist_beispiele :
    rechtzeitigGeltend false true ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 7, 15⟩ (argKalender .offen) = some .ja ∧
    rechtzeitigGeltend false true ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 7, 16⟩ (argKalender .offen) = some .nein ∧
    rechtzeitigGeltend false true ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 9, 30⟩ (argKalender .offen) = some .ja ∧
    rechtzeitigGeltend true true ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 4, 30⟩ (argKalender .offen) = some .ja ∧
    rechtzeitigGeltend true true ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 4⟩ (argKalender .offen) = some .nein ∧
    rechtzeitigGeltend false false ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 2, 1⟩ (argKalender .offen) = some .nein ∧
    rechtzeitigGeltend false true ⟨2021, 7, 31⟩ ⟨2021, 7, 31⟩ ⟨2021, 9, 30⟩ ⟨2021, 8, 1⟩ (argKalender .offen) = none := by
  decide +kernel

/-! Grenztage und Randwerte -/
example : anspruch { muster with art := .tod, dauerMonate := 36, ununterbrochenMonate := 36 } =
    some (.sterbekosten (monatsbezuege 36 * 300000 / 2)) := by decide +kernel
example : anspruch { muster with art := .zeitablauf, abs5 := some (.nichtVerlaengert .nein) } = some (.abfertigung 3600000) := by
  decide +kernel
example : anspruch { muster with
    art := .zeitablauf, abs5 := some (.nichtVerlaengert .nein), dauerMonate := 72, ununterbrochenMonate := 36 } = none := by
  decide +kernel

end AustrianLawLean.OoeLVBG.Abfertigung
