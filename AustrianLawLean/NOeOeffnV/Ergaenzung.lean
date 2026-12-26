import AustrianLawLean.NOeOeffnV.Offenhaltezeiten
import AustrianLawLean.OeZG.Wochengrenze

/-!
# Niederösterreich: Wochengrenze, Beschäftigung am Wochenende und Strafen (§ 2 Abs 5 und 6, §§ 4 und 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Niederösterreichisches Landesrecht, NÖ Öffnungszeitenverordnung 2003 (Gesetzesnummer 20000919): § 2
(`LNO40009150`, ab 1. Jänner 2015), § 4 (`LNO40009152`, ab 1. Jänner 2015), § 6 (`LNO40009154`, ab 1. Jänner 2015);
CC BY 4.0, abgerufen am 26. Dezember 2026. Öffnungszeitengesetz 2003 § 4 (`NOR40090392`).

## Geltungsbeginn

Die Funktionen rechnen ab dem 1. Jänner 2015 (ältester im RIS erfasster Stand der §§ 2, 4 und 6); davor `offen` bzw.
`none`.

## Zitate

* **§ 2 Abs 5 NÖ:** „Für Verkaufsstellen für Süßwaren wird die wöchentliche Gesamtoffenhaltezeit mit 75 Stunden
  festgelegt.“
* **§ 2 Abs 6 NÖ:** „Offenhaltezeiten gemäß Abs. 1 bis 4 sind in die Gesamtoffenhaltezeit gemäß § 4 des
  Öffnungszeitengesetzes 2003, BGBl. I Nr. 48/2003 in der Fassung BGBl. I Nr. 62/2007, bzw. in die Gesamtoffenhaltezeit
  gemäß Abs. 5 einzurechnen.“
* **§ 4 NÖ** (Auszug): „An Samstagen nach 18.00 Uhr, an Sonntagen und an Feiertagen ist die Beschäftigung von
  Arbeitnehmern/ Arbeitnehmerinnen mit Ausnahme von jugendlichen Arbeitnehmern/Arbeitnehmerinnen […] zugelassen“: in den
  in § 3 Abs 1 Z 1 bis 4 genannten Verkaufsstellen während der dort genannten Zeiträume (Z 1); bei Märkten in den
  aufgezählten Katastralgemeinden in ortsansässigen Verkaufsstellen mit Waren des Marktverkehrs an Sonn- und
  Feiertagen (Z 2); für Lebensmittel und Erfrischungen an Sonn- und Feiertagen „zwischen 9.00 Uhr und 17.00 Uhr“ (Z 3
  und 5) und „zwischen 10.00 Uhr und 13.00 Uhr“ (Z 4, Kirchschlag während der Passionsspiele); Rosenau Schloß „in der
  Zeit vom 15. April bis 15. November“ (Z 5).
* **§ 6 Abs 1 und 2 NÖ:** Verstöße gegen die Offenhaltezeiten werden nach der Gewerbeordnung 1994 bestraft; wer
  entgegen § 4 Arbeitnehmer beschäftigt, „wird nach den Bestimmungen des § 27 des Arbeitsruhegesetzes“ bestraft.

## Lesarten

1. **Was sicher zählt (§ 2 Abs 6):** die Minuten in den Zeiten der Abs 1 bis 4: Montag bis Freitag 5 bis 21 Uhr
   (Abs 1), am Samstag 6 bis 18 Uhr nach dem ÖZG (Bäckereien ab 5.30 Uhr), bis 19.30 Uhr für Naturblumen und Obst am
   Krankenhaus und bis 20.30 Uhr für Süßwaren (Abs 4). Die Zeiten nach 21 Uhr der Abs 2 und 3 (Badeplatz, Prater,
   Ortsfest) zählen ebenfalls, hängen aber von Umständen ab, die hier nicht eingegeben werden; sie gehen nur in die
   obere Summe ein. Zeiten nach § 3 (Wochenende, Feiertag) nennt Abs 6 nicht; sie gehen nur in die obere Summe ein.
2. **Grenze:** 75 Stunden für Süßwaren (Abs 5), sonst 72 Stunden (§ 4 Abs 3 ÖZG).
3. **§ 4 Z 1:** ‚während der dort genannten Zeiträume‘ sind die Samstagszeiten nach 18.00 Uhr des § 3 Abs 1
   (`NOeOeffnV.samstagP3Erlaubt`, ab dem 30. Dezember 2023).
4. **Außerhalb der genannten Zeiten** (Werktage, Samstage bis 18.00 Uhr) sagt § 4 nichts: `offen`. Angenommen ist eine
   Verkaufstätigkeit oder eine damit zusammenhängende Tätigkeit zur Betreuung der Kundschaft.
5. **Christkönigsfest (Gloggnitz):** der letzte Sonntag vor dem ersten Adventsonntag, also der Sonntag vom 20. bis
   26. November (katholischer Kalender; die Verordnung nennt nur das Fest).

## Rechtsprechung

Abfrage im RIS (Vwgh und Justiz, Rechtssätze) zu ‚Gesamtoffenhaltezeit‘ am 26. Dezember 2026: 0 Treffer.
Abfragen nach der Norm (ÖffnungszeitenG 2003; VwGH, VfGH, Justiz) finden Entscheidungen zu §§ 1 bis 5 (etwa VfGH G66/11 und
G107/2013, VwGH 2006/11/0153 und Ra 2024/11/0033); in den gesichteten Treffern steht nichts zur Wochengrenze.

## Spannungen

Zur Einrechnung der Zeiten ab 5 Uhr in die 72 Stunden (§ 2 Abs 6 gegen ErläutRV 140 BlgNR XXIII. GP) siehe
`OeZG.Offenhaltezeiten`, Abschnitt ‚Spannungen‘. Dieses Modul folgt für Niederösterreich dem Wortlaut der
Verordnung.

## Befunde

* Eine Öffnung ab 5 Uhr zählt in Niederösterreich zur Wochengrenze (`noe_fruehe_stunde_zaehlt`): Wer Montag bis
  Freitag von 5 bis 19 Uhr und am Samstag von 6 bis 10 Uhr öffnet, liegt bei 74 Stunden und damit über der Grenze,
  obwohl die Stunde vor 6 Uhr nach der Lesart der Materialien nicht mitgerechnet würde (69 Stunden).

## Nicht modelliert

* **§ 2 Abs 3** (höchstens vier Werktage je Jahr) ist in `NOeOeffnV.Offenhaltezeiten` als Eingabe `festRahmen` geführt.
* Die Liste der Katastralgemeinden (§ 4 Z 2) und der Veranstaltungen (§ 4 Z 3 lit c) ist eine Eingabe, ebenso ob ein
  Markt stattfindet und ob es der Jahrmarkt am Christkönigsfest ist (Gloggnitz).
* Die Strafhöhe: siehe `OeZG.Offenhaltezeiten.strafrahmen` (Stand der dort gelesenen Fassungen).
-/

-- Modultabelle: § 2 Abs 5 und 6, §§ 4 und 6 NÖ Öffnungszeitenverordnung 2003 | `noe_fruehe_stunde_zaehlt`, `noe_suesswaren_drei_stunden_mehr`

namespace AustrianLawLean.NOeOeffnV.Ergaenzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Wochengrenze

/-- Die Geschäfte, für die sich Grenze oder Anrechnung unterscheidet. -/
inductive Geschaeft where
  /-- Jede sonstige Verkaufsstelle. -/
  | allgemein
  /-- Bäckereibetrieb. -/
  | baeckerei
  /-- Verkaufsstelle für Süßwaren (§ 2 Abs 4 Z 2, Abs 5). -/
  | suesswaren
  /-- Naturblumen oder Obst am Gelände oder Eingang einer Krankenanstalt (§ 2 Abs 4 Z 1). -/
  | krankenhaus
  deriving DecidableEq, Repr

/-- Die Ware im Sinn des ÖZG. -/
def ware : Geschaeft → OeZG.Offenhaltezeiten.Ware
  | .allgemein => .allgemein
  | .baeckerei => .baeckerei
  | .suesswaren => .suesswaren
  | .krankenhaus => .naturblumen

/-- § 2 Abs 5 und § 4 Abs 3 ÖZG: die Grenze in Minuten. -/
def grenze : Geschaeft → Nat
  | .suesswaren => 75 * 60
  | _ => 72 * 60

/-- Ende am Samstag nach § 2 Abs 4 (Minuten ab 0 Uhr). -/
def samstagEnde : Geschaeft → Nat
  | .krankenhaus => 19 * 60 + 30
  | .suesswaren => 20 * 60 + 30
  | _ => 18 * 60

/-- § 2 Abs 6: die Minuten, die sicher zählen (Lesart 1). -/
def sicher (g : Geschaeft) (o : Oeffnung) : Nat :=
  match OeZG.Offenhaltezeiten.tagesart o.tag with
  | .montagBisFreitag => OeZG.Offenhaltezeiten.ueberschneidung (5 * 60) (21 * 60) o.von o.bis
  | .samstag =>
      OeZG.Offenhaltezeiten.ueberschneidung (if g = .baeckerei then 5 * 60 + 30 else 6 * 60) (samstagEnde g) o.von o.bis
  | _ => gesetzlich (ware g) o

/-- Die Verordnung ist ab dem Stichtag der gelesenen Fassung modelliert (`NOeOeffnV.gilt`, 1. Jänner 2015). -/
def giltAb (stichtag : Datum) : Bool := NOeOeffnV.gilt stichtag

/-- § 2 Abs 5 und 6: Hält die Woche die Gesamtoffenhaltezeit ein? -/
def wochengrenze (g : Geschaeft) (woche : List Oeffnung) : Wertung :=
  wochenUrteil giltAb (sicher g) (grenze g) woche

/-! ## Beschäftigung am Wochenende (§ 4) -/

/-- Die Fälle des § 4. -/
inductive Fall where
  /-- Z 1: eine Verkaufsstelle des § 3 Abs 1 Z 1 bis 4 (Lage wie in `NOeOeffnV.Offenhaltezeiten`). -/
  | ortParagraph3 (lage : NOeOeffnV.Lage)
  /-- Z 2: ortsansässige Verkaufsstelle bei einem Markt. `inListe`: die Katastralgemeinde ist aufgezählt, ohne Sonderbedingung (Gloggnitz und Melk haben eigene Fälle). -/
  | markt (inListe ortsansaessig marktWaren waehrendMarkt : Bool)
  /-- Z 2, Gloggnitz: „nur während des Jahrmarktes am Sonntag des Christkönigsfestes“; den Tag rechnet `christkoenigSonntag`. -/
  | gloggnitz (ortsansaessig marktWaren waehrendMarkt : Bool)
  /-- Z 2, Melk: „wenn der 13. Oktober (Markttag) auf einen Tag der Arbeitsruhe fällt“. -/
  | melk (ortsansaessig marktWaren waehrendMarkt : Bool)
  /-- Z 3: Lebensmittel und Erfrischungen während Landesausstellung, Kirchweihfest oder aufgezählter Veranstaltung. -/
  | anlass (lebensmittel laeuft : Bool)
  /-- Z 4: Kirchschlag während der Passionsspiele. -/
  | kirchschlag (lebensmittel passionsspiele : Bool)
  /-- Z 5: Katastralgemeinde Rosenau Schloß. -/
  | rosenauSchloss (lebensmittel : Bool)

/-- Sonntag oder gesetzlicher Feiertag. -/
def sonnOderFeiertag (d : Datum) : Bool := d.wochentag == 6 || ARG.Feiertage.istFeiertag d

/-- Der Sonntag des Christkönigsfestes (Lesart 5). -/
def christkoenigSonntag (d : Datum) : Bool := d.wochentag == 6 && d.monat == 11 && decide (20 ≤ d.tag ∧ d.tag ≤ 26)

/-- Die Voraussetzungen der Z 1 bis 5 an diesem Tag und zu dieser Uhrzeit. -/
def fallErfuellt (d : Datum) (t : Uhrzeit) : Fall → Bool
  | .ortParagraph3 l => d.wochentag == 5 && NOeOeffnV.samstagP3Erlaubt l d t
  | .markt inListe orts waren laeuft => sonnOderFeiertag d && inListe && orts && waren && laeuft
  | .gloggnitz orts waren laeuft => christkoenigSonntag d && orts && waren && laeuft
  | .melk orts waren laeuft => sonnOderFeiertag d && d.monat == 10 && d.tag == 13 && orts && waren && laeuft
  | .anlass lm laeuft => sonnOderFeiertag d && lm && laeuft && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 17 0) t
  | .kirchschlag lm spiele =>
      sonnOderFeiertag d && lm && spiele && Uhrzeit.zwischen (Uhrzeit.um 10 0) (Uhrzeit.um 13 0) t
  | .rosenauSchloss lm =>
      sonnOderFeiertag d && lm && decide (415 ≤ d.monat * 100 + d.tag ∧ d.monat * 100 + d.tag ≤ 1115)
        && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 17 0) t

/-- Die Zeiten, die § 4 nennt: Samstag nach 18.00 Uhr, Sonntag, Feiertag. -/
def inPara4Zeit (d : Datum) (t : Uhrzeit) : Bool :=
  sonnOderFeiertag d || (d.wochentag == 5 && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 23 59) t)

/-- § 4: Lässt die Verordnung die Beschäftigung zu? `nein` heißt: in den Zeiten des § 4, aber kein Fall der Z 1 bis 5 oder
    jugendlich (andere Ausnahmen des Arbeitsruhegesetzes bleiben ungeprüft). `offen` außerhalb dieser Zeiten (§ 4 sagt dort
    nichts), vor 2015 und für Z 1 vor dem 30. Dezember 2023, weil die frühere Fassung des § 3 nicht gelesen ist. -/
def nachPara4Zugelassen (jugendlich : Bool) (d : Datum) (t : Uhrzeit) (f : Fall) : Wertung :=
  if !(giltAb d) || !(inPara4Zeit d t) || ((match f with | .ortParagraph3 _ => true | _ => false) && !(NOeOeffnV.giltP3 d))
    then .offen
  else if !jugendlich && fallErfuellt d t f then .ja else .nein

/-! ## Strafen (§ 6) -/

/-- § 6 Abs 1 und 2: Verstöße gegen die Zeiten oder gegen § 4. -/
inductive Verstoss where
  | offenhalten
  | beschaeftigung
  deriving DecidableEq, Repr

/-- Nach welchem Gesetz bestraft wird; `none` vor 2015. -/
def strafnorm (d : Datum) (v : Verstoss) : Option OeZG.Offenhaltezeiten.Strafnorm :=
  if !(giltAb d) then none
  else some (match v with
    | .offenhalten => .gewO
    | .beschaeftigung => .arg27)

/-! ## Beispiele und Sätze -/

/-- Montag bis Freitag zählen in Niederösterreich sicher nie weniger Minuten als nach dem Gesetz. -/
theorem noe_sicher_ge_gesetzlich (g : Geschaeft) (o : Oeffnung)
    (h : OeZG.Offenhaltezeiten.tagesart o.tag = .montagBisFreitag) : gesetzlich (ware g) o ≤ sicher g o := by
  have h1 : OeZG.Offenhaltezeiten.werktagEnde = 21 * 60 := rfl
  unfold gesetzlich sicher
  rw [h]
  simp only [OeZG.Offenhaltezeiten.anrechenbar, OeZG.Offenhaltezeiten.keine,
    OeZG.Offenhaltezeiten.ueberschneidung, h1]
  split <;> omega

/-- **Frühe Stunde:** Montag bis Freitag 5 bis 19 Uhr und Samstag 6 bis 10 Uhr sind 74 Stunden: in Niederösterreich
    `nein`, obwohl nach den Zeiten des ÖZG allein nur 69 Stunden anzurechnen wären. -/
theorem noe_fruehe_stunde_zaehlt :
    wochengrenze .allgemein (musterwoche (5 * 60) (19 * 60) (6 * 60) (10 * 60)) = .nein
      ∧ summe (gesetzlich .allgemein) (musterwoche (5 * 60) (19 * 60) (6 * 60) (10 * 60)) = 69 * 60 := by
  decide +kernel

/-- **Süßwaren:** Dieselbe Woche (6 bis 18 Uhr, Samstag 6 bis 20 Uhr, 74 Stunden) ist für Süßwaren eingehalten, für ein
    anderes Geschäft offen: Die Zeit nach 18 Uhr am Samstag zählt dort nicht sicher. -/
theorem noe_suesswaren_drei_stunden_mehr :
    wochengrenze .suesswaren (musterwoche (6 * 60) (18 * 60) (6 * 60) (20 * 60)) = .ja
      ∧ wochengrenze .allgemein (musterwoche (6 * 60) (18 * 60) (6 * 60) (20 * 60)) = .offen := by
  decide +kernel

/-- Die Grenze für Süßwaren selbst: Bei 6 bis 18 Uhr und Samstag bis 21 Uhr sind alle geöffneten Stunden zusammen
    genau 75 (`ja`); mit 18.07 Uhr überschreiten schon die sicher zählenden Minuten die Grenze. Am Krankenhaus sind
    73 Stunden (Samstag bis 19 Uhr) bereits `nein`. -/
example : wochengrenze .suesswaren (musterwoche (6 * 60) (18 * 60) (6 * 60) (21 * 60)) = .ja
    ∧ wochengrenze .suesswaren (musterwoche (6 * 60) (18 * 60 + 6) (6 * 60) (21 * 60)) = .offen
    ∧ wochengrenze .suesswaren (musterwoche (6 * 60) (18 * 60 + 7) (6 * 60) (21 * 60)) = .nein
    ∧ wochengrenze .krankenhaus (musterwoche (6 * 60) (18 * 60) (6 * 60) (19 * 60)) = .nein := by
  decide +kernel

/-- Vor 2015 sagt das Modell nichts. -/
example : wochengrenze .allgemein [⟨⟨2014, 12, 1⟩, 360, 720⟩] = .offen
    ∧ nachPara4Zugelassen false ⟨2014, 12, 7⟩ (Uhrzeit.um 10 0) (.anlass true true) = .offen
    ∧ strafnorm ⟨2014, 12, 1⟩ .offenhalten = none := by decide +kernel

/-- **Beispiele zu § 4:** Kirchschlag am Sonntag, 20. Dezember 2026: um 13.00 Uhr ja, um 13.01 Uhr nein, für
    Jugendliche nein. -/
example : nachPara4Zugelassen false ⟨2026, 12, 20⟩ (Uhrzeit.um 13 0) (.kirchschlag true true) = .ja
    ∧ nachPara4Zugelassen false ⟨2026, 12, 20⟩ (Uhrzeit.um 13 1) (.kirchschlag true true) = .nein
    ∧ nachPara4Zugelassen true ⟨2026, 12, 20⟩ (Uhrzeit.um 11 0) (.kirchschlag true true) = .nein := by
  decide +kernel

/-- Z 2, Melk: Der 13. Oktober 2024 ist ein Sonntag (`ja`), der 13. Oktober 2026 ein Dienstag (kein Tag des § 4: `offen`). Rosenau
    Schloß: 15. November 2026 ist ein Sonntag und noch erfasst, der 22. November nicht mehr. -/
example : nachPara4Zugelassen false ⟨2024, 10, 13⟩ (Uhrzeit.um 10 0) (.melk true true true) = .ja
    ∧ nachPara4Zugelassen false ⟨2026, 10, 13⟩ (Uhrzeit.um 10 0) (.melk true true true) = .offen
    ∧ nachPara4Zugelassen false ⟨2026, 11, 15⟩ (Uhrzeit.um 10 0) (.rosenauSchloss true) = .ja
    ∧ nachPara4Zugelassen false ⟨2026, 11, 22⟩ (Uhrzeit.um 10 0) (.rosenauSchloss true) = .nein := by
  decide +kernel

/-- Märkte, Gloggnitz und Anlässe: ohne Listeneintrag, nicht am Christkönigssonntag oder außerhalb 9 bis 17 Uhr `nein`. -/
example : nachPara4Zugelassen false ⟨2026, 12, 8⟩ (Uhrzeit.um 8 0) (.markt true true true true) = .ja
    ∧ nachPara4Zugelassen false ⟨2026, 12, 8⟩ (Uhrzeit.um 8 0) (.markt false true true true) = .nein
    ∧ nachPara4Zugelassen false ⟨2026, 11, 22⟩ (Uhrzeit.um 11 0) (.gloggnitz true true true) = .ja
    ∧ nachPara4Zugelassen false ⟨2026, 11, 15⟩ (Uhrzeit.um 11 0) (.gloggnitz true true true) = .nein
    ∧ nachPara4Zugelassen false ⟨2026, 11, 29⟩ (Uhrzeit.um 11 0) (.gloggnitz true true true) = .nein
    ∧ nachPara4Zugelassen false ⟨2026, 12, 20⟩ (Uhrzeit.um 9 0) (.anlass true true) = .ja
    ∧ nachPara4Zugelassen false ⟨2026, 12, 20⟩ (Uhrzeit.um 17 1) (.anlass true true) = .nein := by
  decide +kernel

/-- Z 1: Am Campingplatz darf am Samstag, 19. Dezember 2026, um 19.30 Uhr beschäftigt werden, um 19.31 Uhr nicht. -/
example : nachPara4Zugelassen false ⟨2026, 12, 19⟩ (Uhrzeit.um 19 30)
      (.ortParagraph3 { NOeOeffnV.beispielLaden with ort := .campingplatz }) = .ja
    ∧ nachPara4Zugelassen false ⟨2026, 12, 19⟩ (Uhrzeit.um 19 31)
      (.ortParagraph3 { NOeOeffnV.beispielLaden with ort := .campingplatz }) = .nein := by
  decide +kernel

/-- Z 1 vor dem 30. Dezember 2023: `offen`. -/
example : nachPara4Zugelassen false ⟨2022, 6, 18⟩ (Uhrzeit.um 19 0)
    (.ortParagraph3 { NOeOeffnV.beispielLaden with ort := .campingplatz }) = .offen := by decide +kernel

/-- **Schweigen:** An Werktagen und am Samstag bis 18.00 Uhr sagt § 4 nichts, um 18.01 Uhr beginnt seine Regel. -/
example : nachPara4Zugelassen false ⟨2026, 12, 19⟩ (Uhrzeit.um 10 0)
      (.ortParagraph3 { NOeOeffnV.beispielLaden with ort := .campingplatz }) = .offen
    ∧ nachPara4Zugelassen false ⟨2026, 12, 19⟩ (Uhrzeit.um 18 0) (.anlass true true) = .offen
    ∧ nachPara4Zugelassen false ⟨2026, 12, 19⟩ (Uhrzeit.um 18 1) (.anlass true true) = .nein
    ∧ nachPara4Zugelassen true ⟨2026, 10, 13⟩ (Uhrzeit.um 10 0) (.melk true true true) = .offen
    ∧ inPara4Zeit ⟨2026, 12, 8⟩ (Uhrzeit.um 8 0) = true := by decide +kernel

/-- Christkönigssonntag: 20. und 26. November ja, 19. und 27. November, ein Montag und ein Sonntag im Oktober nein. -/
example : christkoenigSonntag ⟨2022, 11, 20⟩ = true ∧ christkoenigSonntag ⟨2023, 11, 26⟩ = true
    ∧ christkoenigSonntag ⟨2023, 11, 19⟩ = false ∧ christkoenigSonntag ⟨2022, 11, 27⟩ = false
    ∧ christkoenigSonntag ⟨2026, 11, 23⟩ = false ∧ christkoenigSonntag ⟨2026, 10, 25⟩ = false := by decide +kernel

/-- Melk braucht jede Voraussetzung: den 13. Oktober, einen freien Tag, Ortsansässigkeit, Marktwaren und den laufenden Markt. -/
example : fallErfuellt ⟨2024, 10, 13⟩ (Uhrzeit.um 10 0) (.melk true true true) = true
    ∧ fallErfuellt ⟨2026, 10, 11⟩ (Uhrzeit.um 10 0) (.melk true true true) = false
    ∧ fallErfuellt ⟨2026, 12, 13⟩ (Uhrzeit.um 10 0) (.melk true true true) = false
    ∧ fallErfuellt ⟨2026, 10, 13⟩ (Uhrzeit.um 10 0) (.melk true true true) = false
    ∧ fallErfuellt ⟨2024, 10, 13⟩ (Uhrzeit.um 10 0) (.melk false true true) = false
    ∧ fallErfuellt ⟨2024, 10, 13⟩ (Uhrzeit.um 10 0) (.melk true false true) = false
    ∧ fallErfuellt ⟨2024, 10, 13⟩ (Uhrzeit.um 10 0) (.melk true true false) = false := by decide +kernel

/-- Die Uhrzeitgrenzen der Z 3 und 4: 9 bis 17 Uhr und 10 bis 13 Uhr, beide Enden eingeschlossen. -/
example : fallErfuellt ⟨2026, 12, 20⟩ (Uhrzeit.um 9 0) (.anlass true true) = true
    ∧ fallErfuellt ⟨2026, 12, 20⟩ (Uhrzeit.um 8 59) (.anlass true true) = false
    ∧ fallErfuellt ⟨2026, 12, 20⟩ (Uhrzeit.um 17 0) (.anlass true true) = true
    ∧ fallErfuellt ⟨2026, 12, 20⟩ (Uhrzeit.um 17 1) (.anlass true true) = false
    ∧ fallErfuellt ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) (.kirchschlag true true) = true
    ∧ fallErfuellt ⟨2026, 12, 20⟩ (Uhrzeit.um 9 59) (.kirchschlag true true) = false := by decide +kernel

/-- Rosenau Schloß, Z 5: 15. April bis 15. November, 9 bis 17 Uhr; auch vor dem 30. Dezember 2023 gerechnet. -/
example : nachPara4Zugelassen false ⟨2018, 4, 15⟩ (Uhrzeit.um 9 0) (.rosenauSchloss true) = .ja
    ∧ nachPara4Zugelassen false ⟨2018, 4, 15⟩ (Uhrzeit.um 8 59) (.rosenauSchloss true) = .nein
    ∧ nachPara4Zugelassen false ⟨2018, 4, 15⟩ (Uhrzeit.um 17 0) (.rosenauSchloss true) = .ja
    ∧ nachPara4Zugelassen false ⟨2018, 4, 15⟩ (Uhrzeit.um 17 1) (.rosenauSchloss true) = .nein
    ∧ nachPara4Zugelassen false ⟨2019, 4, 14⟩ (Uhrzeit.um 10 0) (.rosenauSchloss true) = .nein
    ∧ nachPara4Zugelassen false ⟨2025, 11, 16⟩ (Uhrzeit.um 10 0) (.rosenauSchloss true) = .nein := by decide +kernel

/-- Der Samstag gehört bis 23.59 Uhr dazu. -/
example : inPara4Zeit ⟨2026, 12, 19⟩ (Uhrzeit.um 23 59) = true ∧ inPara4Zeit ⟨2026, 12, 19⟩ (Uhrzeit.um 18 0) = false := by
  decide +kernel

/-- § 6: Offenhalten wird nach der GewO bestraft, die Beschäftigung nach § 27 ARG. -/
example : strafnorm ⟨2026, 12, 20⟩ .offenhalten = some .gewO
    ∧ strafnorm ⟨2026, 12, 20⟩ .beschaeftigung = some .arg27 := by decide +kernel

end AustrianLawLean.NOeOeffnV.Ergaenzung
