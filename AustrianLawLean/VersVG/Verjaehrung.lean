import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.VersVG.Form

/-!
# Bis wann man den Versicherer klagen kann (§ 12 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 12 (`NOR40138454`, bis 31. Mai 2027).

* **Drei Jahre:** So lange kann man Geld aus der Versicherung einklagen, gerechnet ab der Fälligkeit.
* **Solange der Versicherer prüft, steht die Zeit still.** Sie läuft erst weiter, wenn er mit Begründung ablehnt. Nach zehn Jahren ist aber immer Schluss.
* **Achtung, ein Jahr:** Lehnt der Versicherer mit Begründung ab und warnt ausdrücklich, hat man nur ein Jahr für die Klage. Wer es versäumt, verliert den Anspruch.
* **Diese kurze Frist fällt weg.** Der Verfassungsgerichtshof hat sie aufgehoben, mit Wirkung ab 1. Juni 2027.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu § 12 (Justiz, die hundert jüngsten Rechtssätze), dazu Suche in den Entscheidungstexten und beim VfGH.

* **VfGH G 176/2025** (28. April 2026, `ECLI:AT:VFGH:2026:G176.2025`): § 12 Abs 3 verstößt gegen den Gleichheitsgrundsatz und wird aufgehoben. Anlass war 7 Ob 110/25i (`ECLI:AT:OGH0002:2025:0070OB00110.25I.1022.000`).
* **OGH RS0080324** (`ECLI:AT:OGH0002:1975:RS0080324`): Die drei Jahre beginnen mit der Fälligkeit nach § 11 (`VersVG.Faelligkeit`). **OGH RS0080086** (`ECLI:AT:OGH0002:1992:RS0080086`): In der Haftpflichtversicherung beginnen sie, wenn der Geschädigte den Kunden »ernstlich in Anspruch« nimmt.
* **OGH 7 Ob 91/10y** (`ECLI:AT:OGH0002:2010:0070OB00091.10Y.0901.000`): Ohne begründete Ablehnung »bleibt es bei der Hemmung der Verjährung«, doch nach zehn Jahren ist der Anspruch verjährt. War das Geld 1994 fällig, gilt schon das neue Recht.
* **OGH RS0080149** (`ECLI:AT:OGH0002:1960:RS0080149`): Schon die Schadensmeldung ist eine Anmeldung.
* **OGH RS0131841** (`ECLI:AT:OGH0002:2017:RS0131841`): Bei Dritten zählt auch, was sie »ohne nennenswerte Mühe« hätten erfahren können.
* **OGH RS0118104** (`ECLI:AT:OGH0002:2003:RS0118104`): § 12 gilt nicht für »Bereicherungsansprüche des Versicherten«. **OGH RS0080129** (`ECLI:AT:OGH0002:1966:RS0080129`): auch nicht für den Rückgriff nach § 158f.
* **OGH RS0080317** (`ECLI:AT:OGH0002:1954:RS0080317`): Die Jahresfrist ist eine Ausschlussfrist und läuft »ohne Rücksicht auf die Richtigkeit der Ablehnung«. **OGH RS0080368** (`ECLI:AT:OGH0002:1986:RS0080368`): Vorher muss der Kunde etwas verlangt haben.
* **OGH RS0080355** (`ECLI:AT:OGH0002:1979:RS0080355`): Die Warnung muss »eindeutig klarstellen«, dass ohne Klage der Anspruch »zur Gänze verloren geht«.
* **OGH RS0135507** (`ECLI:AT:OGH0002:2025:RS0135507`): Das Gericht beachtet die Jahresfrist nur, wenn der Versicherer sie einwendet. **OGH RS0080313** (`ECLI:AT:OGH0002:1983:RS0080313`): Er kann darauf verzichten. **OGH RS0082179** (`ECLI:AT:OGH0002:1985:RS0082179`): Beruft er sich gegen Treu und Glauben darauf, hilft es ihm nicht.
* **OGH RS0122118** (`ECLI:AT:OGH0002:2007:RS0122118`): Eine Teilklage kann die Frist für den ganzen Anspruch wahren, wenn der Versicherer das erkennen konnte; sonst wahrt sie nur den eingeklagten Teil (**OGH RS0080350** (`ECLI:AT:OGH0002:1977:RS0080350`)).

**Materialien:** 1553 BlgNR XVIII. GP zu § 12 verlangten in der Ablehnung nur Tatsachen. Der Justizausschuss (1722 BlgNR XVIII. GP) ergänzte die Bestimmung. Nach dem Gesetz braucht es daher beides.

## Befunde

* **Eine schlechte Begründung nützt dem Kunden** (`versvg_verjaehrung`): Fehlt der Paragraf oder die Vertragsstelle, bleibt die Verjährung bis zu zehn Jahre lang gehemmt.
* **Eine Ablehnung kann beide Uhren starten** (`versvg_klagefrist`): Mit Warnung endet die Klagemöglichkeit nach einem Jahr, lange vor den drei Jahren.
* **Ein altes Versäumnis heilt die Aufhebung nicht** (`versvg_klagefrist_aufhebung`): Ist das Jahr im Mai 2027 schon vorbei, bleibt der Anspruch verloren.
* **Eine Ablehnung ab Juni 2027 löst keine Jahresfrist mehr aus** (`versvg_klagefrist_aufhebung`).
* **Ein Begünstigter, der nichts weiß, hat zehn Jahre** (`versvg_verjaehrung_dritte`).

## Auslegung

* **Abs 1, Beginn:** Der Tag der Fälligkeit zählt nicht mit. Wer später klagt als am letzten Tag, ist zu spät; fällt dieser auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 ABGB).
* **Abs 2, Stillstand:** Die Tage zwischen Anmeldung und Ablehnung werden angehängt. Ob der Tag der Anmeldung mitzählt, ist unklar; dieser eine Tag bleibt `offen`. War das Geld bei der Anmeldung noch nicht fällig, beginnen die drei Jahre erst mit der Ablehnung.
* **Abs 2, zehn Jahre:** Das Gesetz sagt nicht, ab wann. Das Modell rechnet ab der Fälligkeit, wie die drei Jahre.
* **Abs 1 Satz 2:** Erfährt der Dritte erst nach mehr als sieben Jahren davon, ist unklar, ob er noch drei Jahre hat oder nur bis zum Ende der zehn: dazwischen `offen`. Ob eine Anmeldung des Dritten die Zeit anhält, ebenso; Abs 2 spricht vom „Anspruch des Versicherungsnehmers“.
* **Abs 2, Form:** Bei Verträgen nach dem 1. Juli 2012 genügt ein Text ohne Unterschrift, davor war die Schriftform nötig (§ 191c Abs 11).
* **Abs 3, Aufhebung:** Der VfGH hat eine Frist gesetzt. Bis zu ihrem Ablauf verwirklichte Tatbestände werden noch nach dem alten Gesetz beurteilt, nicht aber der Anlassfall (Art 140 Abs 7 B-VG). Wurde vor Juni 2027 abgelehnt und endet das Jahr erst danach, ist nicht entschieden, ob die Frist noch gilt: `offen`.
* **Andere Hemmungsgründe** (`sonstGehemmt`), etwa Vergleichsgespräche, rechnet das Modell bei der Verjährung nicht: `offen` statt verjährt.
* **Frühjahr 2020:** Der 22. März bis 30. April 2020 zählt bei Klagefristen nicht mit (`Grundlagen.HemmungFruehjahr2020`).

## Zeitlicher Bereich

* Ab 1. Juni 2027 gilt § 12 ohne Abs 3; die Fassung ist im RIS schon veröffentlicht (Nummer in `stand/`).
* Neues Recht: Fristen, die ab dem 1. Jänner 1995 begannen (§ 191b Abs 2 Z 2). Nach 7 Ob 91/10y gehören dazu auch Ansprüche, die 1994 fällig wurden.
* Altes Recht (`NOR12026426`): zwei Jahre, bei Lebensversicherungen fünf, gerechnet ab dem Ende des Jahres. Eine Ablehnung musste nur schriftlich sein. Klagefrist sechs Monate; ob Gespräche sie anhielten, sagte das Gesetz nicht (`offen`).
* Vor dem 6. April 1959 kein Ergebnis. Für Dritte rechnet das Modell nur Ansprüche ab 1995.

## Nicht modelliert

* Rechtskraft, Anerkenntnis und die Unterbrechung durch Klage (§ 1497 ABGB; `ABGB.VerjaehrungHemmung`).
* § 12 Abs 1 bei gestörter Pflichtversicherung (§ 158c): OGH RS0127087 und RS0127088.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 VersVG (Verjährung in drei Jahren, Hemmung bis zur begründeten Ablehnung, zehn Jahre, Klagefrist von einem Jahr und ihre Aufhebung ab Juni 2027), VfGH G 176/2025, OGH 7 Ob 91/10y, RS0114507 | `versvg_verjaehrung_anwendung`, `versvg_begruendete_ablehnung`, `versvg_verjaehrung`, `versvg_verjaehrung_altes_recht`, `versvg_verjaehrung_dritte`, `versvg_klagefrist`, `versvg_klagefrist_aufhebung`, `versvg_klagefrist_altes_recht`

namespace AustrianLawLean.VersVG.Verjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.HemmungFruehjahr2020 (enden beideEnden)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist neinWirdOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe)

/-! ## Tage zählen, auch vor 2000 -/

/-- Tage von `a` bis `b`; 0, wenn `b` nicht später ist. Der Kalender wiederholt sich alle 400 Jahre, darum stimmt das auch vor 2000. -/
def tageZwischen (a b : Datum) : Nat := { b with jahr := b.jahr + 400 }.toTag - { a with jahr := a.jahr + 400 }.toTag

/-- `n` Tage nach `d`, auch vor 2000. -/
def tageNach (d : Datum) (n : Nat) : Datum :=
  let e := ({ d with jahr := d.jahr + 400 } : Datum).plusTage n
  { e with jahr := e.jahr - 400 }

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-! ## Wofür § 12 gilt -/

/-- Worum gestritten wird. -/
inductive Anspruchsart where
  /-- Leistung aus dem Vertrag, etwa Geld nach einem Schaden. -/
  | leistung
  /-- Prämie, die der Versicherer verlangt. -/
  | praemie
  /-- Der Kunde will zurück, was er ohne Grund gezahlt hat. -/
  | bereicherung
  /-- Der Haftpflichtversicherer nimmt den eigenen Kunden in Rückgriff (§ 158f). -/
  | rueckgriff
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1:** Gelten die drei Jahre für diesen Anspruch?
    * @key p12/abs1/satz1 -/
def aufVertrag : Anspruchsart → Bool
  | .leistung | .praemie => true
  | .bereicherung | .rueckgriff => false

/-! ## Die Ablehnung -/

/-- Eine Ablehnung des Versicherers. -/
structure Ablehnung where
  /-- Tag, an dem sie beim Kunden ankam. -/
  zugang : Datum
  /-- In welcher Form. -/
  form : Abgabe
  /-- Nennt mindestens eine Tatsache. -/
  tatsache : Bool
  /-- Nennt mindestens eine Bestimmung aus Gesetz oder Vertrag. -/
  bestimmung : Bool
  /-- Warnt deutlich, dass der Anspruch ohne Klage in der Frist verloren geht. -/
  warnung : Bool
  deriving DecidableEq, Repr

/-- **§ 12 Abs 2, 3:** Hat die Ablehnung die nötige Form? Bei Verträgen nach dem 1. Juli 2012 die geschriebene Form, davor die Schriftform.
    * @key p12/abs2/satz1 -/
def formDerAblehnung (vertrag : Datum) (a : Ablehnung) : Wertung := Form.formSeit2012 vertrag a.form

/-- **§ 12 Abs 2 Satz 1:** Ist die Ablehnung ausreichend begründet?
    * @key p12/abs2/satz1 -/
def begruendet (vertrag : Datum) (a : Ablehnung) : Wertung :=
  (formDerAblehnung vertrag a).und (Wertung.ofBool (a.tatsache && a.bestimmung))

/-! ## Verjährung (Abs 1, 2) -/

/-- Ein Anspruch des Kunden selbst. -/
structure Anspruch where
  /-- Tag des Vertrags. -/
  vertrag : Datum
  /-- Lebensversicherung; zählt nur im alten Recht. -/
  leben : Bool
  /-- Tag der Fälligkeit (§ 11). -/
  faellig : Datum
  /-- Tag, an dem der Kunde den Anspruch beim Versicherer angemeldet hat. -/
  angemeldet : Option Datum
  /-- Die Ablehnung des Versicherers. -/
  ablehnung : Option Ablehnung
  /-- Ein anderer Grund für einen Stillstand, etwa Vergleichsgespräche. -/
  sonstGehemmt : Bool
  deriving DecidableEq, Repr

/-- Ist die Klage am Tag `klage` zu spät, wenn die Frist am Tag `beginn` begann und rechnerisch am Tag `ende` endet? -/
def zuSpaet (k : Fristkalender) (beginn ende klage : Datum) : Wertung :=
  (beideEnden (enden k beginn ende) fun e => inFrist k e klage).nicht

/-- Zu spät mit angehängten Tagen: Ob ein Tag mehr dazukommt, ist unklar, dann `offen`. -/
def zuSpaetMit (k : Fristkalender) (beginn ende klage : Datum) (tage : Nat) : Wertung :=
  if tage = 0 then zuSpaet k beginn ende klage
  else beideEnden (tageNach ende tage, tageNach ende (tage + 1)) fun e => zuSpaet k beginn e klage

/-- Zu spät nach einer Anmeldung und einer wirksamen Entscheidung am Tag `d`. `jahre`: Länge der Frist. -/
def nachEntscheidung (k : Fristkalender) (beginn angemeldet d : Datum) (jahre : Nat) (klage : Datum) : Wertung :=
  if Datum.le angemeldet beginn then
    let b := spaeter beginn d
    zuSpaet k b (b.plusJahre jahre) klage
  else zuSpaetMit k beginn (beginn.plusJahre jahre) klage (tageZwischen angemeldet d)

/-- **§ 12 Abs 1, 2:** Ist der Anspruch verjährt, wenn der Kunde am Tag `klage` klagt? Fällig vor dem 6. April 1959: kein Ergebnis.
    * @key p12/abs1/satz1
    * @key p12/abs2/satz1
    * @key p12/abs2/satz2
    * @key p191b/abs2 -/
def verjaehrt (a : Anspruch) (klage : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt a.faellig ⟨1959, 4, 6⟩ then none
  else
    let alt := a.faellig.jahr < 1994
    let beginn : Datum := if a.faellig.jahr ≤ 1994 then ⟨a.faellig.jahr, 12, 31⟩ else a.faellig
    let jahre := if alt then (if a.leben then 5 else 2) else 3
    let ohne := zuSpaet k beginn (beginn.plusJahre jahre) klage
    let mitHemmung : Wertung := match a.angemeldet with
      | none => ohne
      | some m =>
        if zuSpaet k beginn (beginn.plusJahre jahre) m = .ja then ohne
        else
          let wirkt : Wertung := match a.ablehnung with
            | none => .nein
            | some e => if alt then formDerAblehnung a.vertrag e else begruendet a.vertrag e
          let mit := match a.ablehnung with
            | none => .nein
            | some e => nachEntscheidung k beginn m e.zugang jahre klage
          let relativ := match wirkt with
            | .ja => mit
            | .nein => .nein
            | .offen => mit.und .offen
          if alt then relativ else relativ.oder (zuSpaet k beginn (beginn.plusJahre 10) klage)
    some (if a.sonstGehemmt then mitHemmung.und .offen else mitHemmung)

/-- **§ 12 Abs 1 Satz 2:** Ist der Anspruch eines Dritten verjährt, etwa des Begünstigten einer Lebensversicherung? `erfahren`: Tag, an dem er davon wusste oder es ohne Mühe erfahren konnte. `gehemmt`: Er hat ihn angemeldet, oder es gab einen anderen Stillstand. Fällig vor 1995: kein Ergebnis.
    * @key p12/abs1/satz2 -/
def verjaehrtDritte (faellig : Datum) (erfahren : Option Datum) (gehemmt : Bool) (klage : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt faellig ⟨1995, 1, 1⟩ then none
  else
    let zehn := zuSpaet k faellig (faellig.plusJahre 10) klage
    let w := match erfahren with
      | none => zehn
      | some e =>
        let b := spaeter faellig e
        let drei := zuSpaet k b (b.plusJahre 3) klage
        if Datum.le (b.plusJahre 3) (faellig.plusJahre 10) then drei
        else if drei = zehn then drei else .offen
    some (if gehemmt then w.und .offen else w)

/-! ## Klagefrist nach der Ablehnung (Abs 3, bis Mai 2027) -/

/-- Eine Ablehnung und was danach geschah. -/
structure Klagefrist where
  /-- Tag des Vertrags. -/
  vertrag : Datum
  /-- Der Kunde hatte vorher etwas verlangt. -/
  verlangt : Bool
  /-- Die Ablehnung. -/
  ablehnung : Ablehnung
  /-- Tage, an denen über einen Vergleich verhandelt wurde oder der Kunde ohne Schuld nicht klagen konnte. -/
  gehemmteTage : Nat
  /-- Der Versicherer beruft sich im Prozess auf die Frist, ohne dass er verzichtet hat oder gegen Treu und Glauben handelt. -/
  eingewendet : Bool
  /-- Das Verfahren 7 Ob 110/25i, das zur Aufhebung führte. -/
  anlassfall : Bool
  deriving DecidableEq, Repr

/-- **§ 12 Abs 3 und VfGH G 176/2025:** Gilt die Jahresfrist nach der Aufhebung noch? `ende`: rechnerisches Ende des Jahres. -/
def nochAnwendbar (f : Klagefrist) (ende : Datum) (k : Fristkalender) : Wertung :=
  if f.anlassfall || Datum.lt ⟨2027, 5, 31⟩ f.ablehnung.zugang then .nein
  else if inFrist k ende ⟨2027, 5, 31⟩ = .nein then .ja
  else .offen

/-- **§ 12 Abs 3:** Muss der Versicherer nicht zahlen, weil der Kunde erst am Tag `klage` geklagt hat? Ablehnung vor dem 6. April 1959: kein Ergebnis.
    * @key p12/abs3/satz1
    * @key p12/abs3/satz2 -/
def klageZuSpaet (f : Klagefrist) (klage : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  let z := f.ablehnung.zugang
  if Datum.lt z ⟨1959, 4, 6⟩ then none
  else
    let grund := Wertung.ofBool (f.verlangt && f.eingewendet && f.ablehnung.warnung)
    if Datum.lt z ⟨1995, 1, 1⟩ then
      let w := zuSpaet k z (z.plusMonate 6) klage
      some (grund.und ((formDerAblehnung f.vertrag f.ablehnung).und (if f.gehemmteTage = 0 then w else w.und .offen)))
    else
      let jahr := z.plusJahre 1
      let spaet := zuSpaetMit k z jahr klage f.gehemmteTage
      some (grund.und ((begruendet f.vertrag f.ablehnung).und (spaet.und (if spaet = .nein then .ja else nochAnwendbar f (tageNach jahr f.gehemmteTage) k))))

/-! ## Sätze -/

/-- **Die drei Jahre gelten für Geld aus dem Vertrag und für die Prämie,** nicht für zu Unrecht Gezahltes und nicht für den Rückgriff. -/
theorem versvg_verjaehrung_anwendung :
    aufVertrag .leistung = true ∧ aufVertrag .praemie = true ∧ aufVertrag .bereicherung = false ∧ aufVertrag .rueckgriff = false := by decide

/-- **Eine Ablehnung braucht Tatsache und Bestimmung.** Bei neuen Verträgen genügt eine E-Mail, bei alten braucht es eine Unterschrift. -/
theorem versvg_begruendete_ablehnung :
    let mail : Ablehnung := ⟨⟨2026, 3, 2⟩, .text true, true, true, false⟩
    begruendet ⟨2020, 1, 1⟩ mail = .ja ∧ begruendet ⟨2020, 1, 1⟩ { mail with bestimmung := false } = .nein ∧
    begruendet ⟨2020, 1, 1⟩ { mail with tatsache := false } = .nein ∧ begruendet ⟨2020, 1, 1⟩ { mail with form := .muendlich } = .nein ∧
    begruendet ⟨2012, 7, 2⟩ mail = .ja ∧ begruendet ⟨2012, 7, 1⟩ mail = .offen ∧ begruendet ⟨2012, 6, 30⟩ mail = .nein ∧
    begruendet ⟨2012, 7, 1⟩ { mail with form := .unterschrieben } = .ja ∧
    begruendet ⟨2012, 6, 30⟩ { mail with form := .unterschrieben } = .ja := by
  decide

/-- **Fällig am 2. März 2020:** Ohne Anmeldung sind es drei Jahre und dazu die 40 Tage vom Frühjahr 2020, also bis 11. April 2023. **Fällig am 1. März 2021, angemeldet am 1. April, begründet abgelehnt am 1. Mai:** 30 Tage kommen dazu. Das wäre der 31. März 2024, der Ostersonntag; die Frist endet am Dienstag, dem 2. April. Ohne brauchbare Ablehnung sind es zehn Jahre. -/
theorem versvg_verjaehrung :
    let a : Anspruch := ⟨⟨2018, 1, 1⟩, false, ⟨2021, 3, 1⟩, none, none, false⟩
    let gut : Ablehnung := ⟨⟨2021, 5, 1⟩, .text true, true, true, false⟩
    let an : Option Datum := some ⟨2021, 4, 1⟩
    verjaehrt a ⟨2024, 3, 1⟩ = some .nein ∧ verjaehrt a ⟨2024, 3, 2⟩ = some .ja ∧
    verjaehrt { a with sonstGehemmt := true } ⟨2024, 3, 2⟩ = some .offen ∧
    verjaehrt { a with angemeldet := an, ablehnung := some gut } ⟨2024, 4, 2⟩ = some .nein ∧
    verjaehrt { a with angemeldet := an, ablehnung := some gut } ⟨2024, 4, 3⟩ = some .ja ∧
    verjaehrt { a with angemeldet := an, ablehnung := some { gut with bestimmung := false } } ⟨2031, 3, 3⟩ = some .nein ∧
    verjaehrt { a with angemeldet := an, ablehnung := some { gut with bestimmung := false } } ⟨2031, 3, 4⟩ = some .ja ∧
    verjaehrt { a with angemeldet := an } ⟨2031, 3, 3⟩ = some .nein ∧ verjaehrt { a with angemeldet := an } ⟨2031, 3, 4⟩ = some .ja ∧
    verjaehrt { a with vertrag := ⟨2012, 7, 1⟩, angemeldet := an, ablehnung := some gut } ⟨2024, 4, 3⟩ = some .offen ∧
    verjaehrt { a with angemeldet := some ⟨2024, 3, 2⟩ } ⟨2024, 5, 2⟩ = some .ja ∧
    verjaehrt { a with angemeldet := some ⟨2021, 2, 1⟩, ablehnung := some gut } ⟨2024, 5, 2⟩ = some .nein ∧
    verjaehrt { a with angemeldet := some ⟨2021, 2, 1⟩, ablehnung := some gut } ⟨2024, 5, 3⟩ = some .ja ∧
    verjaehrt { a with angemeldet := some ⟨2021, 3, 1⟩, ablehnung := some { gut with zugang := ⟨2021, 5, 3⟩ } } ⟨2024, 5, 6⟩ = some .ja ∧
    verjaehrt { a with faellig := ⟨2020, 3, 2⟩ } ⟨2023, 4, 11⟩ = some .nein ∧
    verjaehrt { a with faellig := ⟨2020, 3, 2⟩ } ⟨2023, 4, 12⟩ = some .ja := by
  decide +kernel

/-- **Altes Recht:** Fällig 1993, verjährt mit Ende 1995, bei der Lebensversicherung mit Ende 1998. Fällig 1994: schon drei Jahre, bis Ende 1997. Eine schriftliche Ablehnung ohne Begründung genügte. -/
theorem versvg_verjaehrung_altes_recht :
    let a : Anspruch := ⟨⟨1980, 1, 1⟩, false, ⟨1993, 3, 1⟩, none, none, false⟩
    let brief : Ablehnung := ⟨⟨1994, 1, 30⟩, .unterschrieben, false, false, false⟩
    verjaehrt a ⟨1995, 12, 31⟩ = some .nein ∧ verjaehrt a ⟨1996, 1, 5⟩ = some .ja ∧
    verjaehrt { a with leben := true } ⟨1998, 1, 5⟩ = some .nein ∧ verjaehrt { a with leben := true } ⟨1999, 1, 5⟩ = some .ja ∧
    verjaehrt { a with faellig := ⟨1994, 3, 1⟩ } ⟨1997, 12, 31⟩ = some .nein ∧
    verjaehrt { a with faellig := ⟨1994, 3, 1⟩, leben := true } ⟨1998, 1, 5⟩ = some .ja ∧ verjaehrt { a with faellig := ⟨1995, 3, 1⟩ } ⟨1998, 3, 10⟩ = some .ja ∧
    verjaehrt { a with angemeldet := some ⟨1994, 1, 10⟩, ablehnung := some brief } ⟨1996, 1, 20⟩ = some .nein ∧
    verjaehrt { a with angemeldet := some ⟨1994, 1, 10⟩, ablehnung := some brief } ⟨1996, 1, 26⟩ = some .ja ∧
    verjaehrt { a with angemeldet := some ⟨1994, 1, 10⟩ } ⟨2005, 1, 20⟩ = some .nein ∧
    verjaehrt { a with faellig := ⟨1959, 4, 6⟩ } ⟨1962, 1, 5⟩ = some .ja ∧
    verjaehrt { a with faellig := ⟨1959, 4, 5⟩ } ⟨1962, 1, 5⟩ = none := by
  decide +kernel

/-- **Der Begünstigte weiß nichts: zehn Jahre.** Erfährt er davon, bleiben drei Jahre. Erfährt er es erst im neunten Jahr, ist die Zeit nach dem zehnten offen. -/
theorem versvg_verjaehrung_dritte :
    let f : Datum := ⟨2021, 3, 1⟩
    verjaehrtDritte f none false ⟨2031, 3, 3⟩ = some .nein ∧ verjaehrtDritte f none false ⟨2031, 3, 4⟩ = some .ja ∧
    verjaehrtDritte f (some ⟨2022, 3, 1⟩) false ⟨2025, 3, 3⟩ = some .nein ∧
    verjaehrtDritte f (some ⟨2022, 3, 1⟩) false ⟨2025, 3, 4⟩ = some .ja ∧
    verjaehrtDritte f (some ⟨2022, 3, 1⟩) true ⟨2025, 3, 4⟩ = some .offen ∧
    verjaehrtDritte f (some ⟨2020, 3, 1⟩) false ⟨2024, 3, 1⟩ = some .nein ∧
    verjaehrtDritte f (some ⟨2027, 9, 2⟩) false ⟨2030, 10, 1⟩ = some .ja ∧
    verjaehrtDritte f (some ⟨2029, 1, 2⟩) false ⟨2031, 6, 2⟩ = some .offen ∧
    verjaehrtDritte f (some ⟨2030, 3, 1⟩) false ⟨2030, 9, 2⟩ = some .nein ∧
    verjaehrtDritte f (some ⟨2030, 3, 1⟩) false ⟨2032, 9, 2⟩ = some .offen ∧
    verjaehrtDritte f (some ⟨2030, 3, 1⟩) false ⟨2033, 3, 2⟩ = some .ja ∧
    verjaehrtDritte ⟨1995, 1, 1⟩ none false ⟨2005, 1, 5⟩ = some .ja ∧
    verjaehrtDritte ⟨1994, 12, 31⟩ none false ⟨2005, 1, 5⟩ = none := by
  decide +kernel

/-- **Begründet abgelehnt und gewarnt am 3. März 2025: Klage bis 3. März 2026.** Ohne Warnung, ohne Begründung oder ohne Einwand des Versicherers gibt es diese Frist nicht. Vergleichsgespräche verlängern sie. -/
theorem versvg_klagefrist :
    let e : Ablehnung := ⟨⟨2025, 3, 3⟩, .text true, true, true, true⟩
    let f : Klagefrist := ⟨⟨2018, 1, 1⟩, true, e, 0, true, false⟩
    klageZuSpaet f ⟨2026, 3, 3⟩ = some .nein ∧ klageZuSpaet f ⟨2026, 3, 4⟩ = some .ja ∧
    klageZuSpaet { f with ablehnung := { e with warnung := false } } ⟨2026, 3, 4⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := { e with tatsache := false } } ⟨2026, 3, 4⟩ = some .nein ∧
    klageZuSpaet { f with verlangt := false } ⟨2026, 3, 4⟩ = some .nein ∧
    klageZuSpaet { f with eingewendet := false } ⟨2026, 3, 4⟩ = some .nein ∧
    klageZuSpaet { f with anlassfall := true } ⟨2026, 3, 4⟩ = some .nein ∧
    klageZuSpaet { f with gehemmteTage := 13 } ⟨2026, 3, 16⟩ = some .nein ∧
    klageZuSpaet { f with gehemmteTage := 13 } ⟨2026, 3, 17⟩ = some .offen ∧
    klageZuSpaet { f with gehemmteTage := 13, anlassfall := true } ⟨2026, 3, 17⟩ = some .nein ∧
    klageZuSpaet { f with gehemmteTage := 13 } ⟨2026, 3, 18⟩ = some .ja ∧
    klageZuSpaet { f with ablehnung := { e with zugang := ⟨2019, 6, 3⟩ } } ⟨2020, 7, 13⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := { e with zugang := ⟨2019, 6, 3⟩ } } ⟨2020, 7, 14⟩ = some .ja := by
  decide +kernel

/-- **Die Aufhebung ab 1. Juni 2027:** War das Jahr vorher um, bleibt der Anspruch verloren. Läuft es erst später ab, ist es offen. Eine Ablehnung ab Juni 2027 setzt keine Frist mehr in Gang. -/
theorem versvg_klagefrist_aufhebung :
    let f (z : Datum) : Klagefrist := ⟨⟨2018, 1, 1⟩, true, ⟨z, .text true, true, true, true⟩, 0, true, false⟩
    klageZuSpaet (f ⟨2026, 5, 28⟩) ⟨2028, 1, 3⟩ = some .ja ∧
    klageZuSpaet (f ⟨2026, 5, 29⟩) ⟨2028, 1, 3⟩ = some .offen ∧
    klageZuSpaet (f ⟨2027, 5, 31⟩) ⟨2028, 7, 3⟩ = some .offen ∧
    klageZuSpaet (f ⟨2027, 5, 31⟩) ⟨2028, 1, 3⟩ = some .nein ∧
    klageZuSpaet (f ⟨2027, 6, 1⟩) ⟨2028, 7, 3⟩ = some .nein := by
  decide +kernel

/-- **Altes Recht: sechs Monate,** auch ohne Begründung, aber nur mit Unterschrift und Warnung. -/
theorem versvg_klagefrist_altes_recht :
    let e : Ablehnung := ⟨⟨1994, 12, 31⟩, .unterschrieben, false, false, true⟩
    let f : Klagefrist := ⟨⟨1980, 1, 1⟩, true, e, 0, true, false⟩
    klageZuSpaet f ⟨1995, 6, 30⟩ = some .nein ∧ klageZuSpaet f ⟨1995, 7, 5⟩ = some .ja ∧
    klageZuSpaet { f with gehemmteTage := 10 } ⟨1995, 7, 5⟩ = some .offen ∧
    klageZuSpaet { f with ablehnung := { e with form := .text true } } ⟨1995, 7, 5⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := { e with warnung := false } } ⟨1995, 7, 5⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := { e with zugang := ⟨1995, 1, 1⟩ } } ⟨1997, 7, 5⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := ⟨⟨1995, 1, 1⟩, .unterschrieben, true, true, true⟩ } ⟨1995, 7, 5⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := { e with zugang := ⟨1959, 4, 6⟩ } } ⟨1960, 7, 5⟩ = some .ja ∧
    klageZuSpaet { f with ablehnung := { e with zugang := ⟨1959, 4, 5⟩ } } ⟨1960, 7, 5⟩ = none := by
  decide +kernel

end AustrianLawLean.VersVG.Verjaehrung
