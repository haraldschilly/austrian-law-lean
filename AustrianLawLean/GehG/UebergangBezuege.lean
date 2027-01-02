import AustrianLawLean.GehG.Zulagen
import AustrianLawLean.VBG.Nebengebuehren
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Übergangsrecht zu Bezügen, Vorschuss, Leistungsprämie, Abfertigung und Fahrtkostenzuschuss (§§ 112a, 112b, 112i, 112j, 113f, 113i GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 112a (`NOR40133976`), § 112b (`NOR40020332`), § 112i (`NOR40034642`), § 112j (`NOR40060393`), § 113f (`NOR40024714`), § 113i (`NOR40172424`).

Personenkreis: Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 112a Abs 1 GehG:** „Ansprüche auf den Grundbetrag der Haushaltszulage enden spätestens mit Ablauf des 30. April 1995.“
* **§ 112a Abs 2 GehG:** „Wenn die Voraussetzungen nach wie vor gegeben sind, gelten Ansprüche auf einen Steigerungsbetrag der Haushaltszulage ab 1. Mai 1995 als Ansprüche auf Kinderzulage und ab 1. Jänner 2012 als Ansprüche auf Kinderzuschuss.“
* **§ 112b Abs 1 GehG:** „Auf Karenzurlaube, die vor dem 1. Mai 1995 angetreten worden sind, ist § 10 in der bis zum Ablauf des 30. April 1995 geltenden Fassung weiterhin anzuwenden.“
* **§ 112j Abs 2 GehG:** „Die jederzeit widerrufbare Leistungsprämie umfasst einen Geldbetrag, der - bezogen auf ein Kalenderjahr - einen halben Monatsbezug des betreffenden Beamten nicht unterschreiten darf.“
* **§ 113i Abs 3 GehG:** „Der Beamte hat solche Tatsachen binnen einem Monat nach deren Eintreten seiner Dienstbehörde zu melden.“
* **§ 113i Abs 7 GehG:** „Abweichend von § 20b Abs. 1 gebührt der Fahrtkostenzuschuss ab dem Zeitpunkt der Erfüllung der Voraussetzungen nach § 16 Abs. 1 Z 6 lit. c, d oder e EStG 1988, frühestens ab dem 1. Jänner 2013, sofern die Erklärung der Beamtin oder des Beamten oder der Einkommensteuerbescheid der Beamtin oder des Beamten bis spätestens 31. Dezember des auf das Folgejahr nachfolgenden Jahres beim Arbeitgeber eingelangt ist.“

§ 113i Abs 7 weicht vom Anspruchsbeginn des § 20b Abs 1 ab (`GehG.Zulagen.beginn`: Abgabe der Erklärung): bei rechtzeitigem Einlangen gebührt der Zuschuss rückwirkend (`beginnRueckwirkend`).

## Rechtsprechung

Nicht abgefragt.

## Spannungen

### § 113i Abs 7: rückwirkender Anspruch steht unter den Übergangsbestimmungen
**Art:** Wortlaut
**Wortlaut:** § 113i steht im Abschnitt „Übergangsbestimmungen“ und regelt in Abs 1 bis 5 den Altanspruch aus dem Dezember 2007; Abs 7 nennt aber allgemein den Fahrtkostenzuschuss „abweichend von § 20b Abs. 1“ und keinen Personenkreis.
**Rechtsprechung:** nicht abgefragt.
**Modell:** Gerechnet ist der Wortlaut: Abs 7 gilt für jede Beamtin und jeden Beamten mit Anspruch nach § 20b.

**Bloße Wortlautfragen:**
* § 113i Abs 2 nennt einen Eigenanteil von 49,50 Euro. Die alte Fassung des § 20b (bis 31. 12. 2007) verlangte als Eigenanteil zumindest die Kosten des innerstädtischen Massenbeförderungsmittels. Ob das neben den 49,50 Euro weiter gilt, sagt der Text nicht: liegen diese Kosten darüber, ist der Betrag offen (`betragAlt`).
* § 113f spricht von Anlässen „zwischen“ zwei Tagen. Ob diese Tage selbst dazugehören, sagt der Text nicht: an den Grenztagen offen.

## Annahmen

* Beträge in Cent je Monat, kaufmännisch gerundet. Die Fahrtauslagen im Dezember 2007 sind eine Eingabe.
* Die Meldefrist des § 113i Abs 3 ist eine Frist gegenüber der Dienstbehörde: fällt das Ende auf Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, endet sie am nächsten Werktag (§ 33 Abs 2 AVG, § 1 DVG; `Grundlagen.fristendeAvg33`).
* § 113i Abs 7: Das „Folgejahr“ ist das Jahr nach der Erfüllung der Voraussetzungen; fällt der 31. Dezember auf einen freien Tag, bleibt der nächste Werktag offen.

## Nicht modelliert

* Der Inhalt der alten Fassungen von § 10 (Karenzurlaube vor dem 1. Mai 1995), § 23 (Vorschuss vor 2003) und § 26 Abs 3 (bis 2001) sowie § 22 Abs 9a.
* § 112j: die Voraussetzungen der §§ 17a und 17b des Bundeshaushaltsgesetzes 1986 (außer Kraft) und die Form der Belohnungen.

@nicht-modelliert 10008163/p112j/abs3/satz2: Beispiele für Belohnungen (Fortbildung, Freizeit), keine eigene Rechtsfolge
@nicht-modelliert 10008163/p113i/abs3/satz1: die Preisänderungen bleiben schon deshalb ohne Wirkung, weil der Betrag allein aus den Dezemberauslagen 2007 gerechnet wird

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`. Überlebende sind gleichwertig: die vertauschten Faktoren in `geldbetragMindestens` (das Produkt ist symmetrisch) und die verschobenen Grenztage in `altesRecht`, `beginnBeiAufrollung` und `beginnRueckwirkend`, an denen beide Zweige dasselbe ergeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 112a, 112b, 112i, 112j, 113f, 113i GehG (Übergang Bezüge, Fahrtkostenzuschuss) | `gehg_uebergang_rueckwirkung_nie_spaeter`, `gehg_uebergang_alte_abfertigung_vorbei`

namespace AustrianLawLean.GehG.UebergangBezuege

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open Grundlagen.Fristende (fristendeAvg33 rechtzeitigMitOderOhneVerschiebung)
open GehG.Bezuege (rundeKaufm)

/-! ## Haushaltszulage (§ 112a) und alte Fassungen (§§ 112b, 112i) -/

/-- § 112a Abs 1: Kann am Tag `tag` noch ein Anspruch auf den Grundbetrag der Haushaltszulage bestehen? Nach dem 30. April 1995 nie; vorher sagt der Satz nur
    „spätestens“, also offen. @key 10008163/p112a/abs1 -/
def grundbetragHaushaltszulage (tag : Datum) : Wertung := if Datum.lt ⟨1995, 4, 30⟩ tag then .nein else .offen

example : grundbetragHaushaltszulage ⟨1995, 4, 30⟩ = .offen ∧ grundbetragHaushaltszulage ⟨1995, 5, 1⟩ = .nein ∧ grundbetragHaushaltszulage ⟨2027, 1, 1⟩ = .nein := by decide +kernel

/-- Bezeichnung, unter der ein Steigerungsbetrag der Haushaltszulage weiterläuft. -/
inductive Nachfolgeanspruch where
  | kinderzulage | kinderzuschuss
  deriving DecidableEq, Repr

/-- § 112a Abs 2: Als was gilt ein Steigerungsbetrag der Haushaltszulage am Tag `tag`, wenn die Voraussetzungen noch gegeben sind? `none`: die Regel greift nicht
    (Voraussetzungen fehlen oder vor dem 1. Mai 1995). @key 10008163/p112a/abs2 -/
def steigerungsbetragGiltAls (voraussetzungenGegeben : Bool) (tag : Datum) : Option Nachfolgeanspruch :=
  if !voraussetzungenGegeben || Datum.lt tag ⟨1995, 5, 1⟩ then none
  else if Datum.lt tag ⟨2012, 1, 1⟩ then some .kinderzulage else some .kinderzuschuss

example : steigerungsbetragGiltAls true ⟨1995, 4, 30⟩ = none ∧ steigerungsbetragGiltAls true ⟨1995, 5, 1⟩ = some .kinderzulage ∧
    steigerungsbetragGiltAls true ⟨2011, 12, 31⟩ = some .kinderzulage ∧ steigerungsbetragGiltAls true ⟨2012, 1, 1⟩ = some .kinderzuschuss ∧
    steigerungsbetragGiltAls false ⟨2027, 1, 1⟩ = none := by decide +kernel

/-- § 112b Abs 1: Gilt für einen Karenzurlaub mit diesem Antritt noch § 10 in der Fassung bis zum 30. April 1995?
    @key 10008163/p112b/abs1 -/
def alteHemmungsregelGilt (antritt : Datum) : Bool := Datum.lt antritt ⟨1995, 5, 1⟩

example : alteHemmungsregelGilt ⟨1995, 4, 30⟩ = true ∧ alteHemmungsregelGilt ⟨1995, 5, 1⟩ = false := by decide +kernel

/-- § 112b Abs 2: Ist § 22 Abs 9a auf ein Verfahren über den Pensionsbeitrag während eines anrechenbaren Karenzurlaubs anzuwenden? Für Verfahren, die am
    1. September 2001 nicht rechtskräftig erledigt waren, ja; für andere sagt der Satz nichts. @key 10008163/p112b/abs2 -/
def abs9aAnwendbar (am1September2001Offen : Bool) : Wertung := if am1September2001Offen then .ja else .offen

example : abs9aAnwendbar true = .ja ∧ abs9aAnwendbar false = .offen := by decide

/-- Fassung des § 23 Abs 1 bis 3 für einen Vorschuss. -/
inductive Vorschussfassung where
  | bis2002 | fassung119aus2002
  deriving DecidableEq, Repr

/-- § 112i: Welche Fassung des § 23 Abs 1 bis 3 gilt für einen Vorschuss, der an diesem Tag beantragt wurde?
    @key 10008163/p112i/t1/satz1 @key 10008163/p112i/t1/satz2 -/
def vorschussFassung (beantragt : Datum) : Vorschussfassung := if Datum.lt beantragt ⟨2003, 1, 1⟩ then .bis2002 else .fassung119aus2002

example : vorschussFassung ⟨2002, 12, 31⟩ = .bis2002 ∧ vorschussFassung ⟨2003, 1, 1⟩ = .fassung119aus2002 := by decide +kernel

/-! ## Leistungsprämie (§ 112j) -/

/-- § 112j Abs 1: Kann einer Beamtin oder einem Beamten eine Leistungsprämie oder Belohnung gewährt werden? Wer nicht zum haushaltsrechtlichen Erfolg beigetragen
    hat, nicht; sonst gilt dieselbe Antwort wie für Vertragsbedienstete nach § 22b VBG (`VBG.Nebengebuehren.leistungspraemieMoeglich`): seit 2013 offen, weil das
    Bundeshaushaltsgesetz 1986 außer Kraft ist, und vor dem 1. Jänner 2004, weil die gelesene Fassung erst ab dann gilt. @key 10008163/p112j/abs1 -/
def praemieMoeglich (beigetragen : Bool) (tag : Datum) : Wertung := VBG.Nebengebuehren.leistungspraemieMoeglich beigetragen tag

example : praemieMoeglich true ⟨2012, 12, 31⟩ = .ja ∧ praemieMoeglich true ⟨2027, 1, 1⟩ = .offen ∧ praemieMoeglich false ⟨2027, 1, 1⟩ = .nein := by decide

/-- § 112j Abs 2 und 3: Mindest-Geldbetrag der Prämie in Cent je Kalenderjahr: ein halber Monatsbezug, anteilig nach Monaten in der Organisationseinheit
    (`VBG.Nebengebuehren.untergrenze`, Lesart nach Monaten), abzüglich des Gegenwerts der nichtmonetären Belohnungen, der auf die Untergrenze angerechnet wird.
    @key 10008163/p112j/abs2/satz1 @key 10008163/p112j/abs2/satz2 @key 10008163/p112j/abs3/satz1 @key 10008163/p112j/abs3/satz3 -/
def geldbetragMindestens (monatsbezug monate gegenwertBelohnungen : Nat) : Nat :=
  VBG.Nebengebuehren.untergrenze monatsbezug monate - gegenwertBelohnungen

example : geldbetragMindestens 300000 12 0 = 150000 ∧ geldbetragMindestens 300000 6 0 = 75000 ∧ geldbetragMindestens 300000 12 40000 = 110000 ∧
    geldbetragMindestens 300000 12 200000 = 0 := by decide

/-! ## Abfertigung: alte Fassung (§ 113f) -/

/-- Anlass eines Austritts, für den § 113f die Fassung vom 31. Dezember 2001 erhält. -/
inductive AbfertigungsAnlass where
  | eheschliessung | geburt
  deriving DecidableEq, Repr

/-- § 113f: Ist für den Austritt aus diesem Anlass § 26 Abs 3 in der am 31. Dezember 2001 geltenden Fassung anzuwenden? Eheschließung zwischen dem 30. Jänner 2000,
    Geburt zwischen dem 30. Jänner 1996 und jeweils dem 1. Jänner 2002; an den Grenztagen offen. @key 10008163/p113f -/
def altesRecht (a : AbfertigungsAnlass) (anlass : Datum) : Wertung :=
  let von : Datum := if a = .eheschliessung then ⟨2000, 1, 30⟩ else ⟨1996, 1, 30⟩
  if anlass = von ∨ anlass = ⟨2002, 1, 1⟩ then .offen
  else if Datum.lt von anlass && Datum.lt anlass ⟨2002, 1, 1⟩ then .ja else .nein

example : altesRecht .eheschliessung ⟨2000, 1, 29⟩ = .nein ∧ altesRecht .eheschliessung ⟨2000, 1, 30⟩ = .offen ∧ altesRecht .eheschliessung ⟨2000, 1, 31⟩ = .ja ∧
    altesRecht .eheschliessung ⟨2001, 12, 31⟩ = .ja ∧ altesRecht .eheschliessung ⟨2002, 1, 1⟩ = .offen ∧ altesRecht .eheschliessung ⟨2002, 1, 2⟩ = .nein ∧
    altesRecht .geburt ⟨1996, 1, 30⟩ = .offen ∧ altesRecht .geburt ⟨1996, 1, 31⟩ = .ja ∧ altesRecht .geburt ⟨1996, 1, 29⟩ = .nein ∧
    altesRecht .eheschliessung ⟨1999, 6, 1⟩ = .nein ∧ altesRecht .geburt ⟨1999, 6, 1⟩ = .ja := by decide +kernel

/-- Die alte Fassung gibt die Abfertigung nur bei Austritt innerhalb von zwei Jahren nach der Eheschließung bzw. sechs Jahren nach der Geburt (§ 26 Abs 3
    in der Fassung vom 31. Dezember 2001, dort gelesen). Ist dieses Fenster am Austrittstag noch offen und gilt die alte Fassung: ja; an den Grenztagen des § 113f offen.
    Die übrigen Voraussetzungen der alten Fassung sind nicht geprüft. -/
def alteFassungNochWirksam (a : AbfertigungsAnlass) (anlass austritt : Datum) : Wertung :=
  if Datum.le austritt (Datum.plusJahre anlass (if a = .eheschliessung then 2 else 6)) then altesRecht a anlass else .nein

example : alteFassungNochWirksam .eheschliessung ⟨2001, 6, 1⟩ ⟨2003, 6, 1⟩ = .ja ∧ alteFassungNochWirksam .eheschliessung ⟨2001, 6, 1⟩ ⟨2003, 6, 2⟩ = .nein ∧
    alteFassungNochWirksam .geburt ⟨2001, 6, 1⟩ ⟨2007, 6, 1⟩ = .ja ∧ alteFassungNochWirksam .geburt ⟨2001, 6, 1⟩ ⟨2007, 6, 2⟩ = .nein := by decide +kernel

/-- Befund: Ein Anlass, für den die alte Fassung gilt, hat sein Austrittsfenster vor 2027 verloren (Stichproben an den spätesten Anlasstagen). -/
theorem gehg_uebergang_alte_abfertigung_vorbei :
    alteFassungNochWirksam .geburt ⟨2001, 12, 31⟩ ⟨2027, 1, 1⟩ = .nein ∧ alteFassungNochWirksam .geburt ⟨2002, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    alteFassungNochWirksam .eheschliessung ⟨2001, 12, 31⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel

/-! ## Fahrtkostenzuschuss: Altanspruch aus 2007 (§ 113i Abs 1 bis 5) -/

/-- § 113i Abs 1: Gebührt an Stelle des Zuschusses nach § 20b der Altzuschuss? Anspruch im Dezember 2007 nach der alten Fassung und die Voraussetzungen am 1. Jänner 2008
    unverändert erfüllt. @key 10008163/p113i/abs1 -/
def altanspruch (anspruchDezember2007 unveraendertAm1Jaenner2008 : Bool) : Bool := anspruchDezember2007 && unveraendertAm1Jaenner2008

example : altanspruch true true = true ∧ altanspruch true false = false ∧ altanspruch false true = false := by decide

/-- § 113i Abs 2: Der feste Monatsbetrag in Cent: elf Zwölftel (§ 20b Abs 4 alte Fassung) der Dezemberauslagen 2007 über dem Eigenanteil von 49,50 Euro. `none`: die
    Kosten des innerstädtischen Massenbeförderungsmittels lagen über 49,50 Euro (offen, ob sie als Eigenanteil gelten).
    @key 10008163/p113i/abs2 @key 10008163/p113i/abs3/satz1 -/
def betragAlt (auslagenDezember2007 innerstaedtisch : Nat) : Option Nat :=
  if 4950 < innerstaedtisch then none else some (rundeKaufm ((auslagenDezember2007 - 4950) * 11) 12)

example : betragAlt 16950 0 = some 11000 ∧ betragAlt 16950 4950 = some 11000 ∧ betragAlt 16950 4951 = none ∧ betragAlt 4000 0 = some 0 := by decide

/-- § 113i Abs 3 Satz 2: Besteht der Altzuschuss am Tag `tag` noch, wenn eine Tatsache, die ihn nach der alten Fassung geändert oder beseitigt hätte, an `tatsache` eintrat? Er endet mit
    Ablauf dieses Tages.
    @key 10008163/p113i/abs3/satz2 -/
def altBesteht (tatsache tag : Datum) : Bool := Datum.le tag tatsache

example : altBesteht ⟨2027, 3, 14⟩ ⟨2027, 3, 14⟩ = true ∧ altBesteht ⟨2027, 3, 14⟩ ⟨2027, 3, 15⟩ = false := by decide +kernel

/-- § 113i Abs 3 Satz 3: Wurde die Tatsache binnen einem Monat gemeldet? Vor dem Eintritt gemeldet: offen.
    @key 10008163/p113i/abs3/satz3 -/
def meldungRechtzeitig (eintritt meldung : Datum) : Wertung :=
  if Datum.lt meldung eintritt then .offen
  else if Datum.le meldung (fristendeAvg33 (Datum.plusMonate eintritt 1)) then .ja else .nein

example : meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen ∧ meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein := by decide +kernel

/-- § 113i Abs 4: Auf den Altzuschuss sind § 20b Abs 4 bis 6 anzuwenden: Ruhen (`GehG.Zulagen.ruht`) und Entfall bei einer Zuwendung für ein Öffi-Ticket
    (`GehG.Zulagen.letzterTag`). @key 10008163/p113i/abs4 -/
def altRuht (ruhtNachAbs5 leistungRgv22Oder34 bezuegeEntfallen : Bool) : Bool := GehG.Zulagen.ruht ruhtNachAbs5 leistungRgv22Oder34 bezuegeEntfallen

example : altRuht false false false = false ∧ altRuht true false false = true ∧ altRuht false true false = true ∧ altRuht false false true = true := by decide

/-- § 113i Abs 5 Satz 1: Ist auf den Altanspruch § 20b anzuwenden? Beide Anspruchsvoraussetzungen erfüllt, der Altbetrag niedriger als der nach § 20b Abs 2,
    und frühestens ab dem 1. Jänner 2009. @key 10008163/p113i/abs5/satz1 -/
def wechseltZu20b (erfuelltAlt erfuellt20b : Bool) (altBetrag neuBetrag : Nat) (tag : Datum) : Bool :=
  erfuelltAlt && erfuellt20b && decide (altBetrag < neuBetrag) && Datum.le ⟨2009, 1, 1⟩ tag

example : wechseltZu20b true true 5000 5001 ⟨2009, 1, 1⟩ = true ∧ wechseltZu20b true true 5000 5000 ⟨2027, 1, 1⟩ = false ∧
    wechseltZu20b true true 5000 5001 ⟨2008, 12, 31⟩ = false ∧ wechseltZu20b false true 5000 5001 ⟨2027, 1, 1⟩ = false ∧
    wechseltZu20b true false 5000 5001 ⟨2027, 1, 1⟩ = false := by decide +kernel

/-- § 113i Abs 5 Satz 2: Lebt der Altzuschuss nach einem Wechsel wieder auf? Nein; ohne Wechsel bleibt er, soweit nichts anderes ihn beendet (offen).
    @key 10008163/p113i/abs5/satz2 -/
def altLebtAuf (gewechselt : Bool) : Wertung := if gewechselt then .nein else .offen

example : altLebtAuf true = .nein ∧ altLebtAuf false = .offen := by decide

/-! ## Rückwirkender Beginn (§ 113i Abs 6 und 7) -/

/-- § 113i Abs 6: In den Fällen einer Aufrollung beim Pendlerpauschale gebührt der Zuschuss ab dem Tag, an dem der Dienstgeber das Pauschale auf Grund der Erklärung
    berücksichtigt hat, frühestens ab dem 1. Jänner 2013. @key 10008163/p113i/abs6 -/
def beginnBeiAufrollung (beruecksichtigtAb : Datum) : Datum := if Datum.lt beruecksichtigtAb ⟨2013, 1, 1⟩ then ⟨2013, 1, 1⟩ else beruecksichtigtAb

example : beginnBeiAufrollung ⟨2012, 12, 31⟩ = ⟨2013, 1, 1⟩ ∧ beginnBeiAufrollung ⟨2013, 3, 1⟩ = ⟨2013, 3, 1⟩ := by decide +kernel

/-- Womit das Pendlerpauschale beim Arbeitgeber belegt wird. -/
inductive Nachweis where
  | erklaerung | einkommensteuerbescheid
  deriving DecidableEq, Repr

/-- § 113i Abs 7: Ab wann gebührt der Fahrtkostenzuschuss nach § 20b, wenn die Voraussetzungen ab `erfuelltAb` vorlagen und der Nachweis an `eingelangt` beim
    Arbeitgeber einlangte? Rechtzeitig (bis 31. Dezember des zweitfolgenden Jahres): ab der Erfüllung, frühestens 1. Jänner 2013. Verspätet: nur die Regel des § 20b Abs 1
    für die Erklärung (`GehG.Zulagen.beginn`), beim Bescheid nennt der Text keinen Beginn (`none`). An den Tagen zwischen dem 31. Dezember und dem nächsten Werktag: `none`.
    @key 10008163/p113i/abs7 -/
def beginnRueckwirkend (n : Nachweis) (erfuelltAb eingelangt : Datum) : Option Datum :=
  match rechtzeitigMitOderOhneVerschiebung ⟨erfuelltAb.jahr + 2, 12, 31⟩ eingelangt with
  | .ja => some (if Datum.lt erfuelltAb ⟨2013, 1, 1⟩ then ⟨2013, 1, 1⟩ else erfuelltAb)
  | .offen => none
  | .nein => match n with
    | .erklaerung => some (GehG.Zulagen.beginn eingelangt)
    | .einkommensteuerbescheid => none

example : beginnRueckwirkend .erklaerung ⟨2027, 3, 1⟩ ⟨2029, 12, 31⟩ = some ⟨2027, 3, 1⟩ ∧
    beginnRueckwirkend .erklaerung ⟨2027, 3, 1⟩ ⟨2030, 1, 2⟩ = some ⟨2030, 1, 2⟩ ∧
    beginnRueckwirkend .einkommensteuerbescheid ⟨2027, 3, 1⟩ ⟨2029, 12, 31⟩ = some ⟨2027, 3, 1⟩ ∧
    beginnRueckwirkend .einkommensteuerbescheid ⟨2027, 3, 1⟩ ⟨2030, 1, 2⟩ = none ∧
    beginnRueckwirkend .erklaerung ⟨2012, 3, 1⟩ ⟨2013, 5, 1⟩ = some ⟨2013, 1, 1⟩ ∧
    beginnRueckwirkend .erklaerung ⟨2013, 1, 1⟩ ⟨2013, 5, 1⟩ = some ⟨2013, 1, 1⟩ ∧
    beginnRueckwirkend .erklaerung ⟨2021, 3, 1⟩ ⟨2023, 12, 31⟩ = some ⟨2021, 3, 1⟩ ∧
    beginnRueckwirkend .erklaerung ⟨2021, 3, 1⟩ ⟨2024, 1, 1⟩ = none ∧
    beginnRueckwirkend .erklaerung ⟨2021, 3, 1⟩ ⟨2024, 1, 3⟩ = some ⟨2024, 1, 3⟩ := by decide +kernel

example : beginnRueckwirkend .erklaerung ⟨2012, 12, 31⟩ ⟨2013, 5, 1⟩ = some ⟨2013, 1, 1⟩ ∧ beginnRueckwirkend .erklaerung ⟨2013, 6, 1⟩ ⟨2013, 7, 1⟩ = some ⟨2013, 6, 1⟩ := by decide +kernel

/-- Befund: Bei rechtzeitigem Nachweis liegt der Beginn nach § 113i Abs 7 nie nach dem Tag, ab dem die Voraussetzungen vorlagen, wenn dieser ab 2013 liegt
    (Beispiel 2027: rückwirkend auch bei Einlangen zwei Jahre später). -/
theorem gehg_uebergang_rueckwirkung_nie_spaeter :
    beginnRueckwirkend .erklaerung ⟨2027, 3, 1⟩ ⟨2029, 6, 1⟩ = some ⟨2027, 3, 1⟩ ∧ GehG.Zulagen.beginn ⟨2029, 6, 1⟩ = ⟨2029, 6, 1⟩ := by decide +kernel

end AustrianLawLean.GehG.UebergangBezuege
