import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Fristen

/-!
# Gesonderte Feststellungen, Messbescheide, Zerlegung und Zuteilung (§§ 185 bis 197 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 185 (`NOR40161285`), § 186 (`NOR40104664`), § 188
(`NOR40205347`), § 190 (`NOR40145065`), § 191 (`NOR40246301`), § 192 (`NOR12043966`), § 193 (`NOR12043967`), § 194 (`NOR40118962`),
§ 195 (`NOR12043969`), § 196 (`NOR12043970`), § 197 (`NOR12043971`), Gesetzesnummer `10003940`. Frühere Fassungen des § 188 gelesen:
`NOR12052923` (ab Dezember 1993), `NOR40025138` (ab Dezember 2001), `NOR40104665` (ab März 2009), `NOR40149204` (ab April 2013).

Zitate:
* **§ 186 Abs 1:** „wenn und soweit diese Feststellung für die Geltendmachung von Abgabenansprüchen von Bedeutung ist.“
* **§ 188 Abs 1:** „wenn an den Einkünften derselben Einkunftsart mehrere Personen beteiligt sind.“
* **§ 188 Abs 4 lit d:** „es sei denn, der mit dem Auftraggeber bei Auftragsvergabe vereinbarte Auftragswert übersteigt 700 000 Euro
  (ohne Umsatzsteuer).“
* **§ 191 Abs 4:** „wirkt auch gegen den Rechtsnachfolger, auf den der Gegenstand der Feststellung nach dem Feststellungszeitpunkt
  übergegangen ist oder übergeht.“
* **§ 192:** „werden diesen Bescheiden zugrunde gelegt, auch wenn der Feststellungsbescheid noch nicht rechtskräftig geworden ist.“
* **§ 193 Abs 2:** „Der Antrag kann nur bis zum Ablauf des Kalenderjahres, auf dessen Beginn die neue Feststellung beantragt wird, oder
  bis zum Ablauf eines Monates, seitdem der bisherige Feststellungsbescheid rechtskräftig geworden ist, gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §188"`, `"BAO §191"`, `"BAO §192"` (je die ersten zehn) und `"BAO §193"`, `"BAO §194"`, `"BAO §196"` (je die ersten fünf) abgefragt; zu den §§ 185, 186, 190, 195 und 197 nicht abgefragt. Ausgewählt:

* **VwGH Ra 2024/13/0118** (`ECLI:AT:VWGH:2025:RA2024130118.L01`): »dass - unabhängig davon, ob die Zurechnung von Einkünften an die Verlassenschaften rechtswirksam erfolgt ist - die Zurechnung gegenüber den übrigen Beteiligten Wirksamkeit entfaltet.«
* **VwGH Ra 2023/15/0044** (`ECLI:AT:VWGH:2024:RA2023150044.L04`): »Wird ein Feststellungsbescheid an eine nicht mehr bestehende Gemeinschaft gerichtet, so entfaltet er keine Rechtswirkungen«.
* **VwGH Ra 2020/15/0108** (`ECLI:AT:VWGH:2021:RA2020150108.L02`): »auch wenn der Feststellungsbescheid noch nicht rechtskräftig geworden ist«.
* **VwGH 2010/15/0213** (`ECLI:AT:VWGH:2013:2010150213.X06`): »Im Falle eines Antrages auf Wertfortschreibung nach § 193 Abs. 2 BAO hat somit der Antragsteller den Nachweis der Wertänderung zu erbringen«.
* **VwGH 2004/16/0229** (`ECLI:AT:VWGH:2005:2004160229.X01`): »Die Steuermessbescheide sind Grundlagenbescheide für Abgabenbescheide«.
* **VwGH Ra 2023/15/0024** (`ECLI:AT:VWGH:2024:RA2023150024.L02`): »Ein Verstoß gegen § 196 Abs. 4 BAO führt dazu, dass diesfalls zwar ein rechtswidriger, aber nicht unwirksamer Bescheid vorliegt.«


* **VfGH B1136/98** (`ECLI:AT:VFGH:1999:B1136.1998`): »Die Abgabenbehörde ist bei der Veranlagung des Steuerpflichtigen (etwa des Gesellschafters der Kommanditgesellschaft) an die einheitliche und gesonderte Feststellung gebunden.«

VfGH zu § 188 abgefragt (neun Treffer, die ersten drei gelesen), zu den übrigen Paragraphen nicht. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

Keine belegte Spannung in diesem Modul.

## Befunde

* **Befund:** Bei einem einzigen Werkvertrag unterbleibt die einheitliche Feststellung bis genau 700 000 Euro Auftragswert, bei älteren
  Wirtschaftsjahren oder Vereinbarungen ohne Grenze (`bao_werkvertrag_grenze`).
* **Befund:** Der Antrag auf Fortschreibung bleibt bis zum späteren der beiden Fristenden möglich (`bao_fortschreibung_frist`).

**Annahmen:** § 188 Abs 4 lit d mit Wertgrenze gilt für Wirtschaftsjahre nach dem 31. Dezember 2014 mit nach diesem Tag vereinbartem
Auftragswert (§ 323 Abs 44); vorher galt die Ausnahme ohne Wertgrenze (`NOR12052923`, `NOR40025138`, `NOR40149204`). Lit c zu den
allgemeinen Teilen gilt ab dem Feststellungsjahr 2008 (§ 323 Abs 23), vorher bei Wohnungseigentum an allen Anteilen stets. Der
Inlandsbezug gilt für die selbständige Arbeit seit März 2009; ob er frühere Jahre erfasst, ist offen. Als Feststellungsjahr gilt das Jahr,
in dem das Wirtschaftsjahr beginnt. Für Jahre vor 1994 gibt das Modul keine Antwort. § 193 Abs 2 Satz 2 nennt zwei Zeiträume mit ‚oder‘; hier genügt
die Einhaltung eines der beiden (Wertung des Wortlauts). Fristende und Postlauf nach `BAO.Fristen`; § 323c unterbrach nur Fristen im
Rechtsmittelverfahren.

## Nicht modelliert

* Die Voraussetzungen der Fortschreibung nach dem Bewertungsgesetz (Bewertungsgesetz), die Berechnung der Messbeträge und der Zerlegung, die
  Mitteilungen an die Körperschaften, die Einsicht der Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 185–197 BAO (Feststellungs-, Mess- und Zerlegungsbescheide) | `bao_werkvertrag_grenze`, `bao_feststellung_alte_jahre`, `bao_feststellung_beispiele`, `bao_fortschreibung_frist`, `bao_fortschreibung_wochenende`, `bao_messbetrag_beispiele`

namespace AustrianLawLean.BAO.Feststellungen185

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

-- @nicht-modelliert p185/t1: Verweis auf §§ 186 und 188 und auf andere Abgabenvorschriften, die Feststellungen anordnen

/-! ## Einheitswerte (§ 186) -/

-- @nicht-modelliert p186/abs1: ‚wenn und soweit diese Feststellung … von Bedeutung ist‘ reicht eine offene Tatfrage nur durch, eine Rechnung gibt es nicht

/-- § 186 Abs 2 und Abs 3 Satz 2: Einheitlich festzustellen und auf die Beteiligten zu verteilen, wenn mehrere beteiligt sind.
    @key p186/abs2, p186/abs3/satz2 -/
def einheitlichUndVerteilt (beteiligte : Nat) : Bool := decide (2 ≤ beteiligte)

-- @nicht-modelliert p186/abs3/satz1: mit dem Einheitswert sind Art und Zurechnung (§ 24) festzustellen
-- @nicht-modelliert p186/abs4: Einsichtsrecht der Gemeinden für die Grundsteuer

/-! ## Gemeinschaftliche Einkünfte (§ 188) -/

/-- Die Einkunftsart einer Personenvereinigung. -/
inductive Art where
  /-- Land- und Forstwirtschaft. -/
  | landForst
  /-- Gewerbebetrieb. -/
  | gewerbe
  /-- Selbständige Arbeit. -/
  | selbstaendig
  /-- Vermietung und Verpachtung unbeweglichen Vermögens. -/
  | vermietung
  /-- Eine andere Einkunftsart. -/
  | andere
  deriving DecidableEq, Repr

/-- Eine Personenvereinigung ohne eigene Rechtspersönlichkeit mit Einkünften. -/
structure Vereinigung where
  /-- Art der Einkünfte. -/
  art : Art
  /-- Zahl der an den Einkünften beteiligten Personen. -/
  beteiligte : Nat
  /-- Das unbewegliche Vermögen liegt im Inland. -/
  vermoegenImInland : Bool
  /-- Geschäftsleitung, Sitz oder Betriebsstätte im Inland. -/
  inlandsBezug : Bool
  /-- An allen Grundstücksanteilen besteht Wohnungseigentum. -/
  allesWohnungseigentum : Bool
  /-- Die Feststellung beträfe nur allgemeine Teile der Liegenschaft. -/
  nurAllgemeineTeile : Bool
  /-- Alleiniger Zweck ist die Erfüllung eines einzigen Werk- oder Werklieferungsvertrags, und die Vereinigung ist nach bürgerlichem
      Recht nicht rechtsfähig. -/
  einzigerWerkvertrag : Bool
  /-- Bei Auftragsvergabe vereinbarter Auftragswert ohne Umsatzsteuer in Cent. -/
  auftragswert : Nat
  /-- Beginn des Wirtschaftsjahres, das die Feststellung betrifft. -/
  wirtschaftsjahrBeginn : Datum
  /-- Tag, an dem der Auftragswert bei Auftragsvergabe vereinbart wurde. -/
  auftragswertVereinbartAm : Datum
  deriving DecidableEq, Repr

/-- § 188 Abs 4 lit a bis c: Ausnahmen nach dem Ort des Vermögens, dem Inlandsbezug und dem Wohnungseigentum. `none`: für das Jahr
    nicht geklärt (vor 1994; selbständige Arbeit ohne Inlandsbezug vor 2009).
    @key p188/abs4/satz1, p188/abs4/lita, p188/abs4/litb, p188/abs4/litc -/
def ausgenommenNachLage (v : Vereinigung) : Option Bool :=
  if v.wirtschaftsjahrBeginn.jahr < 1994 then none else
  match v.art with
  | .landForst => some (!v.vermoegenImInland)
  | .vermietung =>
      some (!v.vermoegenImInland ||
        (v.allesWohnungseigentum && (v.nurAllgemeineTeile || decide (v.wirtschaftsjahrBeginn.jahr < 2008))))
  | .gewerbe => some (!v.inlandsBezug)
  | .selbstaendig => if v.inlandsBezug then some false else if 2009 ≤ v.wirtschaftsjahrBeginn.jahr then some true else none
  | .andere => some false

/-- § 188 Abs 4 lit d: Ausnahme für die Gemeinschaft eines einzigen Werkvertrags. Mit Wertgrenze 700 000 Euro nur für Wirtschaftsjahre
    nach 2014 mit nach 2014 vereinbartem Auftragswert (§ 323 Abs 44), sonst ohne Grenze. `none`: Jahre vor 1994.
    @key p188/abs4/litd -/
def ausgenommenWerkvertrag (v : Vereinigung) : Option Bool :=
  if v.wirtschaftsjahrBeginn.jahr < 1994 then none
  else if !v.einzigerWerkvertrag then some false
  else if tagNr 2014 12 31 < v.wirtschaftsjahrBeginn.toTag && decide (tagNr 2014 12 31 < v.auftragswertVereinbartAm.toTag) then
    some (!decide (70000000 < v.auftragswert))
  else some true

/-- § 188 Abs 1 und 4: Sind die Einkünfte einheitlich und gesondert festzustellen? Die genannten Einkunftsarten, mehrere Beteiligte,
    keine Ausnahme. `none`: eine Ausnahme ist für das Jahr nicht geklärt.
    @key p188/abs1/satz1, p188/abs1/lita, p188/abs1/litb, p188/abs1/litc, p188/abs1/litd, p188/abs1/s1 -/
def feststellung (v : Vereinigung) : Option Bool :=
  if v.art = .andere ∨ v.beteiligte < 2 then some false
  else match ausgenommenNachLage v, ausgenommenWerkvertrag v with
    | some true, _ => some false
    | _, some true => some false
    | some false, some false => some true
    | _, _ => none

-- @nicht-modelliert p188/abs3: die Verteilung des Betrags auf die Teilhaber gehört zum Gegenstand der Feststellung

/-- § 188 Abs 5 und § 191 Abs 5: Wirkt der Bescheid gegenüber einer Person, der im Spruch Einkünfte zugerechnet oder nicht
    zugerechnet werden? Nicht oder nicht mehr existente und handlungsunfähige Personen erfasst er nicht, die übrigen schon.
    @key p188/abs5/satz1, p188/abs5/satz2, p191/abs5/satz1, p191/abs5/satz2, p191/abs3/satz2 -/
def einkuenfteBescheidWirkt (imSpruch existent handlungsfaehig : Bool) : Bool := imSpruch && existent && handlungsfaehig

/-! ## Verfahren und Wirkung (§§ 190 bis 192) -/

-- @nicht-modelliert p190/abs1/satz1: die Vorschriften über die Abgabenfestsetzung gelten sinngemäß
-- @nicht-modelliert p190/abs1/satz2: dasselbe für Bescheide, nach denen Feststellungen zu unterbleiben haben
-- @nicht-modelliert p190/abs2: Feststellungen sind selbständig anfechtbar

/-- Worüber ein Feststellungsbescheid ergeht. -/
inductive Gegenstand where
  /-- Einheitswert, eine Person zugerechnet. -/
  | einheitswertEiner
  /-- Einheitswert, mehrere beteiligt. -/
  | einheitswertMehrere
  /-- Gemeinschaftliche Einkünfte (§ 188). -/
  | einkuenfte
  /-- Alle übrigen Fälle. -/
  | uebrige
  deriving DecidableEq, Repr

/-- An wen der Bescheid ergeht. -/
inductive Adressat where
  /-- Wem die wirtschaftliche Einheit zugerechnet wird. -/
  | zugerechneter
  /-- Die Personenvereinigung. -/
  | gemeinschaft
  /-- Die früher Beteiligten. -/
  | ehemaligeBeteiligte
  /-- Die von der Feststellung Betroffenen. -/
  | betroffene
  deriving DecidableEq, Repr

/-- § 191 Abs 1 und 2: Adressat; ist die Gemeinschaft schon beendigt, die damals Beteiligten.
    @key p191/abs1/satz1, p191/abs1/lita, p191/abs1/litc, p191/abs1/lite, p191/abs2 -/
def adressat (g : Gegenstand) (beendigt : Bool) : Adressat :=
  match g with
  | .einheitswertEiner => .zugerechneter
  | .einheitswertMehrere | .einkuenfte => if beendigt then .ehemaligeBeteiligte else .gemeinschaft
  | .uebrige => .betroffene

/-- § 191 Abs 3 Satz 1 und Abs 4: Wirkt ein Einheitswertbescheid gegen eine Person? Gegen Beteiligte; gegen den Rechtsnachfolger (auch
    im Besitz) nur bei Grundbesitz oder Gewerbeberechtigung, wenn der Gegenstand nach dem Feststellungszeitpunkt übergegangen ist.
    @key p191/abs3/satz1, p191/abs4/satz1, p191/abs4/satz2 -/
def einheitswertWirktGegen (beteiligt nachfolger grundbesitzOderGewerbe uebergangNachStichtag : Bool) : Bool :=
  beteiligt || (nachfolger && grundbesitzOderGewerbe && uebergangNachStichtag)

/-- § 191 Abs 6: Wirkt ein Einheitswertbescheid gegen eine beteiligte Person oder ihre Nachfolge? Eine bei Bekanntgabe existente und
    handlungsfähige erfasst er; sonst wirkt er erst, wenn er dem Rechtsnachfolger oder Vertreter nachträglich bekannt gegeben wird.
    @key p191/abs6/satz1, p191/abs6/satz2 -/
def einheitswertNachfolgerWirksam (existent handlungsfaehig nachtraeglichBekanntgegeben : Bool) : Bool :=
  (existent && handlungsfaehig) || nachtraeglichBekanntgegeben

/-- § 192: Ist eine Feststellung anderen Feststellungs-, Mess- oder Abgabenbescheiden zugrunde zu legen? Wenn sie ergangen und für diese
    von Bedeutung ist; die Rechtskraft ist keine Voraussetzung.
    @key p192/t1 -/
def feststellungZugrundeZuLegen (ergangen bedeutsam : Bool) : Bool := ergangen && bedeutsam

/-! ## Fortschreibung (§ 193) -/

/-- § 193 Abs 1: Stichtag der amtswegigen Fortschreibung: der 1. Jänner des Jahres, in dem die Voraussetzungen erstmals vorliegen.
    @key p193/abs1/satz1 -/
def amtswegigerStichtag (jahrErstmals : Nat) : Datum := ⟨jahrErstmals, 1, 1⟩

/-- § 193 Abs 1 Satz 2: Ist der frühere Einheitswertbescheid in einem Punkt außer Kraft? Nur insoweit, als der Fortschreibungsbescheid
    abweicht, und ab dem Fortschreibungszeitpunkt.
    @key p193/abs1/satz2 -/
def frueherBescheidAusserKraft (punktAbweichend : Bool) (fortschreibung tag : Tag) : Bool :=
  punktAbweichend && decide (fortschreibung ≤ tag)
-- @nicht-modelliert p193/abs2/satz1: Erlassung auf Antrag, erforderlichenfalls von Amts wegen
-- @nicht-modelliert p193/abs2/satz4: verweist auf § 134 Abs 2 (Fristverlängerung)

/-- § 193 Abs 2 Satz 2: Spätestes Ende für den Antrag: der spätere der beiden Zeitpunkte Jahresende (des Jahres, auf dessen Beginn
    fortgeschrieben werden soll) und ein Monat ab Rechtskraft des bisherigen Bescheids.
    @key p193/abs2/satz2 -/
def antragsfristEnde (k : Kalender) (jahr : Nat) (rechtskraft : Datum) : Tag :=
  Nat.max (fristEnde k (.tage 0) ⟨jahr, 12, 31⟩) (fristEnde k (.monate 1) rechtskraft)

/-- § 193 Abs 2: Ist der Antrag rechtzeitig? Eine Erklärung zur Feststellung des Einheitswerts gilt als Antrag (Satz 3). Eines der beiden
    genügt; `none`: weder Antrag noch Erklärung.
    @key p193/abs2/satz2, p193/abs2/satz3 -/
def antragRechtzeitig (k : Kalender) (jahr : Nat) (rechtskraft : Datum) (antrag erklaerung : Option Einbringung) :
    Option Rechtzeitig :=
  let ende := antragsfristEnde k jahr rechtskraft
  match antrag.map (rechtzeitig ende · false), erklaerung.map (rechtzeitig ende · false) with
  | some .rechtzeitig, _ => some .rechtzeitig
  | _, some .rechtzeitig => some .rechtzeitig
  | some r, _ => some r
  | none, r => r

/-! ## Messbeträge, Zerlegung, Zuteilung (§§ 194 bis 197) -/

-- @nicht-modelliert p194/abs1/satz1: das Finanzamt setzt den Steuermessbetrag fest, wenn Abgabenvorschriften dies anordnen
-- @nicht-modelliert p194/abs1/satz2: selbständig anfechtbar
-- @nicht-modelliert p194/abs2: die Vorschriften über die Abgabenfestsetzung gelten sinngemäß
-- @nicht-modelliert p194/abs3: beschreibt den Inhalt des Messbescheids; die Bindung daran rechnet `messbetragZugrundeZuLegen` (§ 195)
-- @nicht-modelliert p194/abs4/satz1: Mitteilung an die berechtigten Körperschaften
-- @nicht-modelliert p194/abs4/satz2: elektronische Übermittlung
-- @nicht-modelliert p196/abs1: Zerlegung, soweit die Abgabenvorschriften sie anordnen
-- @nicht-modelliert p196/abs2/satz1: das Finanzamt erlässt den Zerlegungsbescheid
-- @nicht-modelliert p196/abs2/satz2: die Vorschriften über die Abgabenfestsetzung gelten sinngemäß
-- @nicht-modelliert p196/abs4: Adressaten des Zerlegungsbescheids
-- @nicht-modelliert p197/abs3: das Zerlegungsrecht gilt sinngemäß

/-- § 195: Sind Messbetrag und Feststellungen (§ 194 Abs 3) einem Abgabenbescheid zugrunde zu legen? Wenn der Messbescheid ergangen ist;
    die Rechtskraft ist keine Voraussetzung.
    @key p195/t1 -/
def messbetragZugrundeZuLegen (messbescheidErgangen abgabenbescheid : Bool) : Bool := messbescheidErgangen && abgabenbescheid

/-- § 194 Abs 5: Wirkt ein Grundsteuermessbescheid gegen den Rechtsnachfolger (auch im Besitz)? Zur Abgabepflicht und zur Höhe, wenn der
    Gegenstand nach dem Feststellungszeitpunkt übergegangen ist.
    @key p194/abs5/satz1, p194/abs5/satz2 -/
def messbescheidWirktGegenNachfolger (grundsteuer betrifftPflichtOderHoehe uebergangNachStichtag : Bool) : Bool :=
  grundsteuer && betrifftPflichtOderHoehe && uebergangNachStichtag

/-- § 196 Abs 3: Enthält der Zerlegungsbescheid das Notwendige?
    @key p196/abs3/satz1, p196/abs3/lita, p196/abs3/litb, p196/abs3/litc -/
def zerlegungsbescheidVollstaendig (hoehe anteile grundlagen : Bool) : Bool := hoehe && anteile && grundlagen

/-- § 197 Abs 1: Zuteilungsbescheid bei Streit über die berechtigte Körperschaft oder den Zeitraum, wenn der Betrag ganz einer
    zuzuteilen ist, auf Antrag einer Partei.
    @key p197/abs1 -/
def zuteilungNachAbs1 (ganzEinerZuzuteilen streit antragPartei : Bool) : Bool := ganzEinerZuzuteilen && streit && antragPartei

/-- § 197 Abs 2: Zuteilungsbescheid bei Streit über den Übergang eines Anteils auf eine andere Körperschaft, auf Antrag der am
    Zerlegungsverfahren nicht beteiligten Körperschaft.
    @key p197/abs2 -/
def zuteilungNachAbs2 (streitUebergang antragNichtBeteiligte : Bool) : Bool := streitUebergang && antragNichtBeteiligte

/-! ## Beispiele -/

/-- Eine gewerbliche Gemeinschaft mit zwei Beteiligten und Inlandsbezug (Beispiel). -/
def musterVereinigung : Vereinigung := ⟨.gewerbe, 2, true, true, false, false, false, 0, ⟨2026, 1, 1⟩, ⟨2025, 6, 1⟩⟩

/-- Die Wertgrenze gilt nur für neue Wirtschaftsjahre und neue Vereinbarungen. -/
theorem bao_werkvertrag_grenze :
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000000 } = some false ∧
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000001 } = some true ∧
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000001, wirtschaftsjahrBeginn := ⟨2014, 12, 31⟩ } = some false ∧
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000001, wirtschaftsjahrBeginn := ⟨2015, 1, 1⟩ } = some true ∧
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000001, auftragswertVereinbartAm := ⟨2014, 12, 31⟩ } = some false ∧
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000001, auftragswertVereinbartAm := ⟨2015, 1, 1⟩ } = some true := by
  decide

/-- Vor 2008 genügte Wohnungseigentum an allen Anteilen; der Inlandsbezug der selbständigen Arbeit ist vor 2009 offen. -/
theorem bao_feststellung_alte_jahre :
    feststellung { musterVereinigung with art := .vermietung, allesWohnungseigentum := true, wirtschaftsjahrBeginn := ⟨2007, 1, 1⟩ } = some false ∧
    feststellung { musterVereinigung with art := .vermietung, allesWohnungseigentum := true, wirtschaftsjahrBeginn := ⟨2008, 1, 1⟩ } = some true ∧
    feststellung { musterVereinigung with art := .selbstaendig, inlandsBezug := false, wirtschaftsjahrBeginn := ⟨2008, 1, 1⟩ } = none ∧
    feststellung { musterVereinigung with art := .selbstaendig, inlandsBezug := false, wirtschaftsjahrBeginn := ⟨2009, 1, 1⟩ } = some false ∧
    feststellung { musterVereinigung with wirtschaftsjahrBeginn := ⟨1993, 1, 1⟩ } = none ∧
    feststellung { musterVereinigung with wirtschaftsjahrBeginn := ⟨1994, 1, 1⟩ } = some true ∧
    ausgenommenNachLage { musterVereinigung with wirtschaftsjahrBeginn := ⟨1993, 1, 1⟩ } = none ∧
    ausgenommenWerkvertrag { musterVereinigung with wirtschaftsjahrBeginn := ⟨1993, 1, 1⟩ } = none := by
  decide

theorem bao_feststellung_beispiele :
    feststellung musterVereinigung = some true ∧ feststellung { musterVereinigung with beteiligte := 1 } = some false ∧
    feststellung { musterVereinigung with art := .andere } = some false ∧
    ausgenommenNachLage { musterVereinigung with art := .andere } = some false ∧
    feststellung { musterVereinigung with inlandsBezug := false } = some false ∧
    feststellung { musterVereinigung with art := .selbstaendig } = some true ∧
    feststellung { musterVereinigung with art := .selbstaendig, inlandsBezug := false } = some false ∧
    feststellung { musterVereinigung with art := .landForst, vermoegenImInland := false } = some false ∧
    feststellung { musterVereinigung with art := .vermietung, vermoegenImInland := false } = some false ∧
    feststellung { musterVereinigung with art := .vermietung, allesWohnungseigentum := true, nurAllgemeineTeile := true } = some false ∧
    feststellung { musterVereinigung with art := .vermietung, allesWohnungseigentum := true } = some true ∧
    feststellung { musterVereinigung with art := .vermietung, nurAllgemeineTeile := true } = some true ∧
    feststellung { musterVereinigung with art := .vermietung, inlandsBezug := false } = some true ∧
    feststellung { musterVereinigung with art := .landForst, inlandsBezug := false } = some true ∧
    feststellung { musterVereinigung with vermoegenImInland := false } = some true ∧
    einheitlichUndVerteilt 2 = true ∧ einheitlichUndVerteilt 1 = false ∧
    einkuenfteBescheidWirkt true true true = true ∧ einkuenfteBescheidWirkt true false true = false ∧
    einkuenfteBescheidWirkt true true false = false ∧ einkuenfteBescheidWirkt false true true = false ∧
    adressat .einheitswertEiner true = .zugerechneter ∧ adressat .einheitswertMehrere false = .gemeinschaft ∧
    adressat .einheitswertMehrere true = .ehemaligeBeteiligte ∧ adressat .einkuenfte false = .gemeinschaft ∧
    adressat .einkuenfte true = .ehemaligeBeteiligte ∧ adressat .uebrige true = .betroffene ∧
    einheitswertWirktGegen true false false false = true ∧ einheitswertWirktGegen false true true true = true ∧
    einheitswertWirktGegen false true false true = false ∧ einheitswertWirktGegen false true true false = false ∧
    einheitswertWirktGegen false false true true = false ∧ einheitswertNachfolgerWirksam true true false = true ∧
    einheitswertNachfolgerWirksam false true false = false ∧ einheitswertNachfolgerWirksam true false false = false ∧
    einheitswertNachfolgerWirksam false false true = true ∧ feststellungZugrundeZuLegen true true = true ∧
    feststellungZugrundeZuLegen false true = false ∧ feststellungZugrundeZuLegen true false = false ∧
    messbetragZugrundeZuLegen true true = true ∧ messbetragZugrundeZuLegen false true = false ∧
    messbetragZugrundeZuLegen true false = false ∧ frueherBescheidAusserKraft true 100 100 = true ∧
    frueherBescheidAusserKraft true 100 99 = false ∧ frueherBescheidAusserKraft false 100 100 = false := by
  decide

/-- § 193 Abs 2: Rechtskraft am 2. März 2026; bis Jahresende 2026 ist der Antrag auf den 1. Jänner 2026 rechtzeitig. Rechtskraft am
    15. Dezember 2026: die Monatsfrist läuft in das Folgejahr. Eine Erklärung wirkt wie ein Antrag. -/
theorem bao_fortschreibung_frist :
    antragRechtzeitig kalender2026 2026 ⟨2026, 3, 2⟩ (some ⟨tagNr 2026 12 31, some (tagNr 2027 1 5)⟩) none = some .rechtzeitig ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 3, 2⟩ (some ⟨tagNr 2027 1 1, some (tagNr 2027 1 5)⟩) none = some .verspaetet ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 3, 2⟩ none (some ⟨tagNr 2026 12 31, some (tagNr 2027 1 5)⟩) = some .rechtzeitig ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 3, 2⟩ (some ⟨tagNr 2027 1 1, some (tagNr 2027 1 5)⟩)
      (some ⟨tagNr 2026 12 1, some (tagNr 2026 12 4)⟩) = some .rechtzeitig ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 3, 2⟩ none none = none ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 12, 15⟩ (some ⟨tagNr 2027 1 15, some (tagNr 2027 1 20)⟩) none = some .rechtzeitig ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 12, 15⟩ (some ⟨tagNr 2027 1 16, some (tagNr 2027 1 20)⟩) none = some .verspaetet ∧
    amtswegigerStichtag 2026 = ⟨2026, 1, 1⟩ := by
  decide

/-- Rechtskraft am 28. Jänner 2027: Die Monatsfrist endet am Sonntag, 28. Februar, letzter Tag ist Montag, 1. März. -/
theorem bao_fortschreibung_wochenende :
    antragRechtzeitig kalender2026 2026 ⟨2027, 1, 28⟩ (some ⟨tagNr 2027 3 1, some (tagNr 2027 3 3)⟩) none = some .rechtzeitig ∧
    antragRechtzeitig kalender2026 2026 ⟨2027, 1, 28⟩ (some ⟨tagNr 2027 3 2, some (tagNr 2027 3 3)⟩) none = some .verspaetet := by
  decide

theorem bao_messbetrag_beispiele :
    messbescheidWirktGegenNachfolger true true true = true ∧ messbescheidWirktGegenNachfolger false true true = false ∧
    messbescheidWirktGegenNachfolger true false true = false ∧ messbescheidWirktGegenNachfolger true true false = false ∧
    zerlegungsbescheidVollstaendig true true true = true ∧ zerlegungsbescheidVollstaendig false true true = false ∧
    zerlegungsbescheidVollstaendig true false true = false ∧ zerlegungsbescheidVollstaendig true true false = false ∧
    zuteilungNachAbs1 true true true = true ∧ zuteilungNachAbs1 false true true = false ∧ zuteilungNachAbs1 true false true = false ∧
    zuteilungNachAbs1 true true false = false ∧ zuteilungNachAbs2 true true = true ∧ zuteilungNachAbs2 true false = false ∧
    zuteilungNachAbs2 false true = false := by
  decide

end AustrianLawLean.BAO.Feststellungen185
