import AustrianLawLean.BAO.HaftungUndNachfolge12
import AustrianLawLean.BAO.Vertretung80
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beweis, Anzeige, Mitwirkung und Auskunft (§§ 138 bis 143 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 138
(`NOR12043912`), § 139 (`NOR12043913`), § 140 (`NOR12043914`), § 141 (`NOR12043915`), § 142 (`NOR12043916`), § 143
(`NOR12043917`).

Zitate:
* **§ 138 Abs 1 Satz 1 BAO:** „Auf Verlangen der Abgabenbehörde haben die Abgabepflichtigen und die diesen im § 140 gleichgestellten Personen in Erfüllung ihrer Offenlegungspflicht (§ 119) zur Beseitigung von Zweifeln den Inhalt ihrer Anbringen zu erläutern und zu ergänzen sowie dessen Richtigkeit zu beweisen.“
* **§ 138 Abs 1 Satz 2 BAO:** „Kann ihnen ein Beweis nach den Umständen nicht zugemutet werden, so genügt die Glaubhaftmachung.“
* **§ 138 Abs 2 BAO:** „Bücher, Aufzeichnungen, Geschäftspapiere, Schriften und Urkunden sind auf Verlangen zur Einsicht und Prüfung vorzulegen, soweit sie für den Inhalt der Anbringen von Bedeutung sind.“
* **§ 139 BAO:** „Wenn ein Abgabepflichtiger nachträglich aber vor dem Ablauf der Verjährungsfrist (§§ 207 bis 209a) erkennt, daß er in einer Abgabenerklärung oder in einem sonstigen Anbringen der ihm gemäß § 119 obliegenden Pflicht nicht oder nicht voll entsprochen hat und daß dies zu einer Verkürzung von Abgaben geführt hat oder führen kann, so ist er verpflichtet, hierüber unverzüglich der zuständigen Abgabenbehörde Anzeige zu erstatten.“
* **§ 140 BAO:** „Die Bestimmungen der §§ 119 und 139 gelten auch für Personen, die zur Einbehaltung und Abfuhr von Abgaben oder zur Zahlung gegen Verrechnung mit der Abgabenbehörde verpflichtet sind.“
* **§ 141 Abs 1 Satz 1 BAO:** „Die Abgabepflichtigen haben den Organen der Abgabenbehörde die Vornahme der zur Durchführung der Abgabengesetze notwendigen Amtshandlungen zu ermöglichen.“
* **§ 141 Abs 1 Satz 2 BAO:** „Sie haben zu dulden, daß Organe der Abgabenbehörde zu diesem Zweck ihre Grundstücke, Geschäfts- und Betriebsräume innerhalb der üblichen Geschäfts- oder Arbeitszeit betreten, haben diesen Organen die erforderlichen Auskünfte zu erteilen und einen zur Durchführung der Amtshandlungen geeigneten Raum sowie die notwendigen Hilfsmittel unentgeltlich beizustellen.“
* **§ 141 Abs 2 BAO:** „Die im Abs. 1 geregelten Verpflichtungen treffen auch Personen, denen nach den Abgabenvorschriften als Haftungspflichtigen die Entrichtung oder Einbehaltung von Abgaben obliegt sowie Personen die zur Zahlung gegen Verrechnung mit der Abgabenbehörde verpflichtet sind.“
* **§ 142 Abs 1 BAO:** „Inhaber von Betrieben, die nach den Verbrauchsteuervorschriften der amtlichen Aufsicht unterliegen haben die dem Überwachungszweck dienenden Einrichtungen unentgeltlich beizustellen.“
* **§ 142 Abs 2 BAO:** „Die im Abs. 1 bezeichneten Personen haben zu gestatten, daß verbrauchsteuerpflichtige Gegenstände oder Stoffe, die zu deren Herstellung bestimmt sind, sowie Waren, die verbrauchsteuerpflichtige Gegenstände enthalten oder enthalten können, als Proben unentgeltlich entnommen werden.“
* **§ 143 Abs 1 Satz 1 BAO:** „Zur Erfüllung der im § 114 bezeichneten Aufgaben ist die Abgabenbehörde berechtigt, Auskunft über alle für die Erhebung von Abgaben maßgebenden Tatsachen zu verlangen.“
* **§ 143 Abs 1 Satz 2 BAO:** „Die Auskunftspflicht trifft jedermann, auch wenn es sich nicht um seine persönliche Abgabepflicht handelt.“
* **§ 143 Abs 2 Satz 1 BAO:** „Die Auskunft ist wahrheitsgemäß nach bestem Wissen und Gewissen zu erteilen.“
* **§ 143 Abs 2 Satz 2 BAO:** „Die Verpflichtung zur Auskunftserteilung schließt die Verbindlichkeit in sich, Urkunden und andere schriftliche Unterlagen, die für die Feststellung von Abgabenansprüchen von Bedeutung sind, vorzulegen oder die Einsichtnahme in diese zu gestatten.“
* **§ 143 Abs 3 BAO:** „Die Bestimmungen der §§ 170 bis 174 finden auf Auskunftspersonen (Abs. 1) sinngemäß Anwendung.“
* **§ 143 Abs 4 BAO:** „Die Bestimmungen über Zeugengebühren (§ 176) gelten auch für Auskunftspersonen, die nicht in einer ihre persönliche Abgabepflicht betreffenden Angelegenheit herangezogen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 26. Dezember 2026, jeweils `ris.py judikatur "BAO §…" --gericht Vwgh`, nur Rechtssätze: § 138 (122 Treffer,
zehn gelesen), § 139 (5 Treffer, alle gelesen), § 141 (2, alle), § 143 (41, zehn). Entscheidungstexte und andere Gerichte
nicht durchsucht.
* **VwGH Ra 2019/13/0122** (ECLI:AT:VWGH:2020:RA2019130122.L03): »Eine Auskunftsperson kann sowohl in eigener Sache als auch über nicht ihre Abgabepflicht betreffende Umstände befragt werden«.
* **VwGH 2012/15/0041** (ECLI:AT:VWGH:2015:2012150041.X01): »Eine bloße Glaubhaftmachung dieser Voraussetzungen gemäß § 138 Abs. 1 BAO reicht daher für die Abzugsfähigkeit der Aufwendungen (Ausgaben) nicht aus« — verlangt eine Abgabenvorschrift Nachweis (hier § 20 Abs 1 Z 3 EStG), gilt das Beweismaß der Glaubhaftmachung nicht (`bao_beweismass`, Eingabe `nachweisVorgeschrieben`).
* **VwGH Ra 2024/15/0065** (ECLI:AT:VWGH:2026:RA2024150065.L01): »Durch das bloße "Anbieten" der Einschau in ein umfassendes Dokumentenmanagementsystem wird der Aufforderung zur Vorlage von Belegen und damit der Nachweispflicht nicht nachgekommen«.
* **VwGH 82/13/0106** (ECLI:AT:VWGH:1983:1982130106.X01): »dann ist die weitere Verletzung der Pflicht zur Erstattung einer Anzeige nach § 139 BAO nur mehr eine straflose Nachtat« — nach vorsätzlicher Hinterziehung durch die Erklärung (§ 33 Abs 1 FinStrG); das Modell rechnet nur die Anzeigepflicht, keine Strafbarkeit.
* **VwGH 2006/15/0004** (ECLI:AT:VWGH:2007:2006150004.X04): »Gemäß § 140 BAO gelten die §§ 119 leg. cit (abgabenrechtliche Offenlegungs- und Wahrheitspflicht) und 139 leg. cit (Berichtigungspflicht) auch für Personen, die zur Einbehaltung und Abfuhr von Abgaben verpflichtet sind.«
* **VwGH Ra 2023/13/0017** (ECLI:AT:VWGH:2024:RA2023130017.L03): »Dass eine zur Vorlage von Unterlagen aufgeforderte Person die Rechtsansicht vertritt, nicht abgabepflichtig zu sein, steht der Verpflichtung zur Offenlegung nicht entgegen«.
* **VwGH 96/14/0079** (ECLI:AT:VWGH:2000:1996140079.X02): »so ist er iSd § 141 BAO verpflichtet, Räume zur Durchführung der abgabenbehördlichen Prüfung zur Verfügung zu stellen« — wenn eine an einem gesetzlich in Betracht kommenden Ort nicht durchführbare Prüfung nicht in den Amtsräumen stattfinden soll.

## Befunde

* **Wer nachträglich vor Ablauf der Verjährung erkennt, dass er der Offenlegungspflicht nicht entsprochen hat und dass
  Abgaben verkürzt wurden oder werden können, muss unverzüglich anzeigen (`bao_anzeige139_grenzfaelle`).** Das gilt auch
  für Abfuhrpflichtige und Zahler gegen Verrechnung (§ 140), für Vertreter und Vermögensverwalter (§ 80) und für
  Gesamtrechtsnachfolger (§ 19).
* **Verlangt die Behörde Beweis, genügt Glaubhaftmachung nur, wenn der Beweis nicht zumutbar ist (`bao_beweismass_grenzfaelle`).**

## Annahmen

* Die Verjährungsfrist wird nicht hier gerechnet; ihr letzter Tag ist Eingabe (siehe `BAO.Verjaehrung`). Erkannt ‚vor
  dem Ablauf‘ heißt an diesem Tag oder davor.
* Die Anzeige nach § 139 ist keine Selbstanzeige nach § 29 FinStrG; deren Voraussetzungen rechnet `FinStrG.Selbstanzeige`.
* Vertreter und Vermögensverwalter haben die Pflichten der Vertretenen (§ 80 Abs 1 und 2, `BAO.Vertretung80`), beim
  Gesamtrechtsnachfolger gehen sie über (§ 19, `BAO.HaftungUndNachfolge12`). Für andere Personen sagen die §§ 139 bis
  141 nichts Ausschließendes; das Modell gibt offen.
* Ob Unterlagen ‚von Bedeutung‘ oder ein Beweis ‚zumutbar‘ ist, ist eine Wertung.

## Nicht modelliert

@nicht-modelliert p143/abs2/satz1: Wahrheitsgemäß nach bestem Wissen und Gewissen ist ein Maßstab der Auskunft, keine Rechenregel.

* Verweigerungsrechte (§§ 170 bis 174 BAO) nur als Eingabe, Zwangsstrafen (§ 111), die Höhe der Zeugengebühren (§ 176)
  und was ‚unverzüglich‘ in Tagen heißt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 138 bis 143 BAO | `bao_beweismass_grenzfaelle`, `bao_anzeige139_grenzfaelle`, `bao_auskunft143_beispiele`

namespace AustrianLawLean.BAO.Offenlegung138

open AustrianLawLean.Grundlagen.Wertung

/-! ## Beweis und Glaubhaftmachung (§ 138) -/

/-- Welches Beweismaß auf ein Verlangen nach § 138 Abs 1 gilt. -/
inductive Beweismass where
  /-- Ohne Verlangen nach § 138 nichts. -/
  | keinVerlangen
  /-- Die Richtigkeit ist zu beweisen. -/
  | beweis
  /-- Glaubhaftmachung genügt. -/
  | glaubhaft
  /-- Ob der Beweis zumutbar ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 138 Abs 1: Beweis, außer er ist nach den Umständen nicht zumutbar. Verlangt eine andere Abgabenvorschrift selbst
    den Nachweis (`nachweisVorgeschrieben`), bleibt es beim Beweis (VwGH 2012/15/0041).
    @key p138/abs1/satz1
    @key p138/abs1/satz2 -/
def bao_beweismass (verlangt nachweisVorgeschrieben : Bool) (beweisZumutbar : Wertung) : Beweismass :=
  if !verlangt then .keinVerlangen
  else if nachweisVorgeschrieben then .beweis
  else match beweisZumutbar with
    | .ja => .beweis
    | .nein => .glaubhaft
    | .offen => .offen

theorem bao_beweismass_grenzfaelle :
    bao_beweismass true false .ja = .beweis ∧ bao_beweismass true false .nein = .glaubhaft ∧
    bao_beweismass true true .nein = .beweis ∧ bao_beweismass true false .offen = .offen ∧
    bao_beweismass false true .nein = .keinVerlangen := by decide

/-- § 138 Abs 2: Sind Bücher, Aufzeichnungen, Geschäftspapiere, Schriften und Urkunden vorzulegen? Auf Verlangen und
    soweit sie für den Inhalt der Anbringen bedeutsam sind.
    @key p138/abs2 -/
def bao_vorlage138 (verlangt : Bool) (bedeutsamFuerAnbringen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool verlangt) bedeutsamFuerAnbringen

theorem bao_vorlage138_beispiele :
    bao_vorlage138 true .ja = .ja ∧ bao_vorlage138 true .nein = .nein ∧ bao_vorlage138 false .ja = .nein ∧
    bao_vorlage138 true .offen = .offen := by decide

/-! ## Anzeige nachträglich erkannter Fehler (§§ 139, 140) -/

/-- Wer handelt. -/
inductive Person139 where
  /-- Abgabepflichtiger. -/
  | abgabepflichtiger
  /-- Zur Einbehaltung und Abfuhr von Abgaben verpflichtet. -/
  | abfuhrpflichtiger
  /-- Zur Zahlung gegen Verrechnung mit der Abgabenbehörde verpflichtet. -/
  | verrechnungszahler
  /-- Vertreter oder Vermögensverwalter (§ 80), mit Angabe, wen er vertritt. -/
  | vertreter (fuer : Vertretung80.Vertretener)
  /-- Nachfolger nach § 19, mit Angabe des Vorgangs. -/
  | nachfolger (vorgang : HaftungUndNachfolge12.Nachfolgevorgang)
  /-- Niemand von diesen. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 140 (mit §§ 19 und 80): Treffen die Pflichten der §§ 119 und 139 die Person? Offen, wo keine dieser Vorschriften
    sie nennt.
    @key p140/t1 -/
def bao_offenlegungGilt : Person139 → Wertung
  | .abgabepflichtiger | .abfuhrpflichtiger | .verrechnungszahler => .ja
  | .vertreter fuer => if Vertretung80.pflichttraeger fuer == .nichtGeregelt then .offen else .ja
  | .nachfolger v => if (HaftungUndNachfolge12.bao_uebergang19 v).isSome then .ja else .offen
  | .sonstiger => .offen

/-- Was die Anzeigepflicht auslöst. -/
structure Erkenntnis139 where
  /-- Wer erkennt. -/
  wer : Person139
  /-- Letzter Tag der Verjährungsfrist (§§ 207 bis 209a); `none`: unbekannt. -/
  verjaehrungsEnde : Option Nat
  /-- Tag des Erkennens. -/
  erkannt : Nat
  /-- Der Pflicht nach § 119 in Erklärung oder Anbringen nicht oder nicht voll entsprochen. -/
  nichtEntsprochen : Bool
  /-- Das hat zu einer Verkürzung geführt. -/
  verkuerzt : Bool
  /-- Oder kann zu einer führen. -/
  kannVerkuerzen : Bool
  deriving Repr

/-- § 139: Ist unverzüglich Anzeige zu erstatten? Erkennen nach der Erklärung vor Ablauf der Verjährung.
    @key p139/t1 -/
def bao_anzeigepflicht139 (e : Erkenntnis139) : Wertung :=
  if e.nichtEntsprochen && (e.verkuerzt || e.kannVerkuerzen) then
    Wertung.und (bao_offenlegungGilt e.wer)
      (match e.verjaehrungsEnde with
       | none => .offen
       | some v => Wertung.ofBool (decide (e.erkannt ≤ v)))
  else .nein

/-- Muster: Abgabepflichtiger, Verkürzung möglich, Verjährung bis Tag 100. -/
def bao_erkenntnisMuster : Erkenntnis139 :=
  { wer := .abgabepflichtiger, verjaehrungsEnde := some 100, erkannt := 100, nichtEntsprochen := true,
    verkuerzt := false, kannVerkuerzen := true }

theorem bao_anzeige139_grenzfaelle :
    bao_erkenntnisMuster.erkannt = 100 ∧ bao_erkenntnisMuster.wer = .abgabepflichtiger ∧
    bao_anzeigepflicht139 bao_erkenntnisMuster = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with erkannt := 101 } = .nein ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with verjaehrungsEnde := none } = .offen ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with nichtEntsprochen := false } = .nein ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with kannVerkuerzen := false } = .nein ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with kannVerkuerzen := false, verkuerzt := true } = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .abfuhrpflichtiger } = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .verrechnungszahler } = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .sonstiger } = .offen ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .vertreter .juristischePerson } = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .vertreter .verwaltetesVermoegen } = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .vertreter .sonst } = .offen ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .nachfolger .gesamtrechtsnachfolge } = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .nachfolger .einzelrechtsnachfolge } = .offen ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with wer := .sonstiger, erkannt := 101 } = .nein := by decide

/-! ## Hilfeleistung bei Amtshandlungen (§§ 141, 142) -/

/-- Wer mitwirken muss. -/
inductive Person141 where
  /-- Abgabepflichtiger. -/
  | abgabepflichtiger
  /-- Haftungspflichtiger mit Entrichtung oder Einbehaltung. -/
  | haftungspflichtigerMitAbfuhr
  /-- Zur Zahlung gegen Verrechnung verpflichtet. -/
  | verrechnungszahler
  /-- Vertreter oder Vermögensverwalter (§ 80). -/
  | vertreter (fuer : Vertretung80.Vertretener)
  /-- Nachfolger nach § 19. -/
  | nachfolger (vorgang : HaftungUndNachfolge12.Nachfolgevorgang)
  /-- Sonstige Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 141 Abs 1 und 2 (mit §§ 19 und 80): Treffen die Pflichten die Person?
    @key p141/abs2 -/
def bao_mitwirkt141 : Person141 → Wertung
  | .abgabepflichtiger | .haftungspflichtigerMitAbfuhr | .verrechnungszahler => .ja
  | .vertreter fuer => if Vertretung80.pflichttraeger fuer == .nichtGeregelt then .offen else .ja
  | .nachfolger v => if (HaftungUndNachfolge12.bao_uebergang19 v).isSome then .ja else .offen
  | .sonstiger => .offen

/-- Welche Räume. -/
inductive Raum where
  | grundstueck | geschaeftsraum | betriebsraum
  /-- Privatwohnung oder anderes: in § 141 nicht genannt. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 141 Abs 1 Satz 2: Ist das Betreten zu dulden? Nur genannte Räume, nur innerhalb der üblichen Geschäfts- oder
    Arbeitszeit, für die Durchführung der Amtshandlung; `none`: § 141 sagt dazu nichts.
    @key p141/abs1/satz2 -/
def bao_betretenDulden (p : Person141) (r : Raum) (inUeblicherZeit fuerDieAmtshandlung : Bool) : Option Bool :=
  if bao_mitwirkt141 p != .ja || r == .anderer then none
  else some (inUeblicherZeit && fuerDieAmtshandlung)

/-- Pflichten nach § 141 Abs 1. -/
inductive Mitwirkung where
  | amtshandlungErmoeglichen | auskunftErteilen | raumStellen | hilfsmittelStellen
  deriving DecidableEq, Repr

/-- § 141 Abs 1: Was eine mitwirkungspflichtige Person zu leisten hat (Raum und Hilfsmittel unentgeltlich).
    @key p141/abs1/satz1
    @key p141/abs1/satz2 -/
def bao_pflichten141 (p : Person141) : Option (List Mitwirkung) :=
  if bao_mitwirkt141 p == .ja then some [.amtshandlungErmoeglichen, .auskunftErteilen, .raumStellen, .hilfsmittelStellen]
  else none

theorem bao_betreten141_beispiele :
    bao_betretenDulden .abgabepflichtiger .geschaeftsraum true true = some true ∧
    bao_betretenDulden .abgabepflichtiger .betriebsraum false true = some false ∧
    bao_betretenDulden .verrechnungszahler .grundstueck true false = some false ∧
    bao_betretenDulden .haftungspflichtigerMitAbfuhr .grundstueck true true = some true ∧
    bao_betretenDulden .abgabepflichtiger .anderer true true = none ∧
    bao_betretenDulden .sonstiger .geschaeftsraum true true = none ∧
    bao_betretenDulden (.vertreter .juristischePerson) .geschaeftsraum true true = some true ∧
    bao_betretenDulden (.nachfolger .gesamtrechtsnachfolge) .geschaeftsraum true true = some true ∧
    bao_betretenDulden (.vertreter .sonst) .geschaeftsraum true true = none ∧
    bao_pflichten141 .sonstiger = none ∧ (bao_pflichten141 .abgabepflichtiger).map List.length = some 4 ∧
    bao_mitwirkt141 (.nachfolger .einzelrechtsnachfolge) = .offen := by decide

/-- Pflichten der Betriebe unter amtlicher Aufsicht (§ 142). -/
inductive Aufsichtspflicht where
  | einrichtungenUnentgeltlich | probenUnentgeltlich
  deriving DecidableEq, Repr

/-- § 142: Inhaber von Betrieben unter amtlicher Aufsicht nach den Verbrauchsteuervorschriften.
    @key p142/abs1
    @key p142/abs2 -/
def bao_pflichten142 (betriebUnterAmtlicherAufsicht : Bool) : List Aufsichtspflicht :=
  if betriebUnterAmtlicherAufsicht then [.einrichtungenUnentgeltlich, .probenUnentgeltlich] else []

theorem bao_aufsicht142_beispiele :
    bao_pflichten142 true = [.einrichtungenUnentgeltlich, .probenUnentgeltlich] ∧ bao_pflichten142 false = [] := by
  decide

/-! ## Auskunftspflicht (§ 143) -/

/-- § 143 Abs 1 und 2: Ist Auskunft (samt Urkunden) zu geben? Die Pflicht trifft jedermann; ein Verweigerungsrecht
    nach den §§ 170 bis 174 (Abs 3) schließt sie aus.
    @key p143/abs1/satz1
    @key p143/abs1/satz2
    @key p143/abs2/satz2
    @key p143/abs3 -/
def bao_auskunft143 (verlangt : Bool) (tatsacheMassgebend verweigerungsrecht : Wertung) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool verlangt) tatsacheMassgebend) (Wertung.nicht verweigerungsrecht)

theorem bao_auskunft143_beispiele :
    bao_auskunft143 true .ja .nein = .ja ∧ bao_auskunft143 true .ja .ja = .nein ∧
    bao_auskunft143 true .nein .nein = .nein ∧ bao_auskunft143 false .ja .nein = .nein ∧
    bao_auskunft143 true .ja .offen = .offen ∧ bao_auskunft143 true .offen .nein = .offen := by decide

/-- § 143 Abs 4: Stehen Zeugengebühren zu? Die Bestimmungen gelten auch für Auskunftspersonen außerhalb der eigenen
    Abgabepflicht; über die eigene Sache sagt der Satz nichts (`none`).
    @key p143/abs4 -/
def bao_zeugengebuehr143 (eigeneAbgabepflicht : Bool) : Option Bool :=
  if eigeneAbgabepflicht then none else some true

theorem bao_gebuehr143_beispiele :
    bao_zeugengebuehr143 false = some true ∧ bao_zeugengebuehr143 true = none := by decide

end AustrianLawLean.BAO.Offenlegung138
