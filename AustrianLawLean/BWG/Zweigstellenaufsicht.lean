import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BWG.Geltungsausnahme

/-!
# Aufsicht über Zweigstellen und ausländische Institute (§§ 15 bis 19f BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 15 (`NOR40195801`), § 16 (`NOR40234564`), § 17 (`NOR40195802`), § 18 (`NOR40156128`), § 19 (`NOR12052384`),
§ 19a (heute ohne Text, siehe unten), § 19f (`NOR40281293`).

Zitate:
* **§ 15 Abs 3:** „… zur Abwendung dieser Gefahr befristete Maßnahmen nach Abs. 2 Z 1 bis 6 durch Bescheid … anordnen, die spätestens
  18 Monate nach Wirksamkeitsbeginn außer Kraft treten.“
* **§ 19:** „… kann der Empfänger die Annahme gemäß § 12 Abs. 2 ZustellG nur dann verweigern, wenn diese Schriftstücke nicht in der
  Amtssprache eines Mitgliedstaates abgefaßt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Künftige Fassung:** § 19a samt Überschrift tritt mit 11. Jänner 2027 in Kraft (Wortlaut aus der Abfrage mit `--datum 2027-01-11`, noch nicht in `stand/`);
ebenso §§ 19b bis 19e und 19g (dort gelesen: Merkmale der ‚qualifizierten‘ Zweigstelle, Buchungsregister, Pflicht zur
Tochtergründung ab 10 Milliarden Euro, Bewertung der Systemrelevanz ab 40 Milliarden Euro; nicht Teil dieses Moduls). § 19f gilt
seit 30. Oktober 2026 (§ 107 Abs 123).

## Rechtsprechung

Abgefragt am 2. Jänner 2027: VwGH, VfGH und Justiz zu §§ 15 bis 19f, je 0 Treffer.

## Spannungen

### § 19f setzt Klassen voraus, die es noch nicht gibt

**Art:** Wortlaut

**Wortlaut:** § 19f Abs 3 staffelt die Meldehäufigkeit nach ‚Klasse 1‘ und ‚Klasse 2‘; die Einstufung steht in § 19a, der erst am
11. Jänner 2027 in Kraft tritt, während § 19f schon seit 30. Oktober 2026 gilt.

**Rechtsprechung:** keine übernommen.

**Modell:** Vor dem 11. Jänner 2027 gibt es keine Klasse und keine Häufigkeit (`none`).

### Die Einstufung soll nur § 19g dienen

**Art:** Wortlaut

**Wortlaut:** Nach § 19a Abs 4 dient die Einstufung ‚ausschließlich den Zwecken des § 19g‘; § 19f Abs 3 staffelt aber gerade nach ihr
die Meldungen. So steht es auch in BGBl. I Nr. 93/2026.

**Rechtsprechung:** keine übernommen.

**Modell:** § 19f Abs 3 knüpft an die Einstufung nach § 19a an, weil er sonst leer liefe.

## Befunde

Die FMA kann gegen eine Zweigstelle aus einem anderen Mitgliedstaat im Notfall selbst befristet eingreifen, gegen ein
Finanzinstitut aus einem Mitgliedstaat kennt § 17 diesen Weg nicht.

**Annahmen:** Beträge in Cent. Nach § 15 Abs 2 und § 17 Abs 2 muss die FMA handeln; welche der Maßnahmen Z 1 bis 6 sie wählt, liegt bei
ihr. Gerechnet wird, ob eine Maßnahme zulässig ist. Die vier Monate nach § 19a Abs 3 Z 2 laufen ab dem Tag, an dem die Bedingungen erfüllt sind.

## Nicht modelliert

* @nicht-modelliert p15/abs1a, p15/abs5/satz1, p15/abs5/satz2, p15/abs5/satz3, p15/abs6/satz1, p15/abs6/satz2, p15/abs7, p17/abs1a, p17/abs4/satz1, p17/abs4/satz2, p17/abs5/satz1, p17/abs5/satz2: Zusammenarbeit der Aufsichtsbehörden und Prüfungsbefugnisse.
* @nicht-modelliert p16/abs1/satz2, p16/abs2: Mitteilungen der FMA an die Behörden der Mitgliedstaaten.
* @nicht-modelliert p18/abs1/satz1, p18/abs1/satz2, p18/abs1/satz3, p18/abs1/z1, p18/abs1/z2, p18/abs1/z3, p18/abs2, p18/abs3/satz1, p18/abs3/satz2, p18/abs4/satz1, p18/abs4/satz2, p18/abs5, p18/abs6/satz1, p18/abs6/satz2, p18/abs6/satz3, p18/abs6/satz4, p18/abs6/satz5: Einstufung bedeutender Zweigstellen und Aufsichtskollegien, reine Behördenzusammenarbeit.
* @nicht-modelliert p19f/abs1/satz1, p19f/abs1/z1/satz1, p19f/abs1/z1/lita, p19f/abs1/z1/litb, p19f/abs1/z1/litc, p19f/abs1/z2, p19f/abs1/z3, p19f/abs1/z4, p19f/abs1/s1, p19f/abs2/satz1, p19f/abs2/z1, p19f/abs2/z2, p19f/abs2/z3, p19f/abs2/z4, p19f/abs2/z5, p19f/abs2/z6, p19f/abs3/satz2, p19f/abs3/satz3: Inhalt und Form der Meldungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 bis 19f BWG: Stufen der Aufsicht über ausländische Institute, Notmaßnahmen, Zustellungen, Klassen der Drittlandzweigstellen | `bwg_aufsicht_stufen`, `bwg_klasse`, `bwg_massnahme_tage`

namespace AustrianLawLean.BWG.Zweigstellenaufsicht

open Grundlagen Grundlagen.Wertung

/-- Art des ausländischen Instituts. -/
inductive Institut where
  /-- Kreditinstitut aus einem Mitgliedstaat (§ 15). -/
  | kreditinstitut
  /-- Finanzinstitut aus einem Mitgliedstaat (§ 17). -/
  | finanzinstitut
  deriving DecidableEq, Repr

/-- Was die FMA zu tun hat. -/
inductive Schritt where
  /-- Nichts nach diesen Absätzen. -/
  | nichts
  /-- Die Herkunftsbehörde in Kenntnis setzen und zu Maßnahmen auffordern. -/
  | heimatInformieren
  /-- Selbst Maßnahmen nach Abs 2 setzen. -/
  | eigeneMassnahmen
  /-- Befristete Maßnahmen bei dringender Gefahr (§ 15 Abs 3); ob sie zulässig sind, sagt `sofortmassnahme`. -/
  | sofortmassnahmen
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2, § 17 Abs 1 und 2: Welcher Schritt? Verletzung oder erhebliches Risiko: Herkunftsbehörde; verletzt das
    Institut trotz deren Maßnahmen weiter: eigene Maßnahmen. * @key p15/abs1
    * @key p15/abs2/satz1
    * @key p17/abs1
    * @key p17/abs2/satz1 -/
def schritt (verletzungOderRisiko verletztTrotzHeimatmassnahmenWeiter : Bool) : Schritt :=
  if verletztTrotzHeimatmassnahmenWeiter then .eigeneMassnahmen
  else if verletzungOderRisiko then .heimatInformieren
  else .nichts

/-- Die Maßnahmen Z 1 bis 6. -/
inductive Massnahme where
  /-- Z 1: Auftrag zur Herstellung des rechtmäßigen Zustands mit Zwangsstrafe. -/
  | herstellungsauftrag
  /-- Z 2: Verstärkung der Regelungen nach §§ 39, 39a. -/
  | regelungenVerstaerken
  /-- Z 3: Einschränkung der Tätigkeiten. -/
  | taetigkeitEinschraenken
  /-- Z 4: zusätzliche oder häufigere Meldungen. -/
  | meldungen
  /-- Z 5: Untersagung der Geschäftsführung. -/
  | geschaeftsfuehrungUntersagen
  /-- Z 6: Untersagung neuer Geschäfte bei weiteren Verstößen. -/
  | neueGeschaefteUntersagen
  deriving DecidableEq, Repr

/-- § 15 Abs 2 Z 1 bis 6, § 17 Abs 2 Z 1 bis 6: Ist die Maßnahme zulässig? Auf der Stufe der eigenen Maßnahmen und als
    befristete Maßnahme nach § 15 Abs 3, Z 6 nur bei weiteren Verstößen. * @key p15/abs2/z1
    * @key p15/abs2/z2
    * @key p15/abs2/z3
    * @key p15/abs2/z4
    * @key p15/abs2/z5
    * @key p15/abs2/z6
    * @key p17/abs2/z1
    * @key p17/abs2/z2
    * @key p17/abs2/z3
    * @key p17/abs2/z4
    * @key p17/abs2/z5
    * @key p17/abs2/z6 -/
def massnahmeZulaessig (s : Schritt) (weitereVerstoesse : Bool) : Massnahme → Bool
  | .herstellungsauftrag => s == .eigeneMassnahmen || s == .sofortmassnahmen
  | .regelungenVerstaerken => s == .eigeneMassnahmen || s == .sofortmassnahmen
  | .taetigkeitEinschraenken => s == .eigeneMassnahmen || s == .sofortmassnahmen
  | .meldungen => s == .eigeneMassnahmen || s == .sofortmassnahmen
  | .geschaeftsfuehrungUntersagen => s == .eigeneMassnahmen || s == .sofortmassnahmen
  | .neueGeschaefteUntersagen => (s == .eigeneMassnahmen || s == .sofortmassnahmen) && weitereVerstoesse

/-- § 15 Abs 3: Sind Sofortmaßnahmen ohne Rücksicht auf die Stufen zulässig? Dringende Gefahr und die Herkunftsbehörde hat weder
    Maßnahmen ergriffen noch Sanierungsmaßnahmen gesetzt. Für Finanzinstitute gibt es diesen Weg nicht (`offen`, § 17 sagt nichts).
    * @key p15/abs3/satz1 -/
def sofortmassnahme (i : Institut) (dringendeGefahr : Wertung) (heimatMassnahmenOderSanierung : Bool) : Wertung :=
  match i with
  | .kreditinstitut => dringendeGefahr.und (Wertung.ofBool (!heimatMassnahmenOderSanierung))
  | .finanzinstitut => .offen

/-- § 15 Abs 3 Satz 2 Z 1 bis 3: Sicherungsmaßnahmen dürfen nicht diskriminieren, müssen angemessen sein und dürfen die Gläubiger
    in Österreich nicht bevorzugen. * @key p15/abs3/satz2
    * @key p15/abs3/z1
    * @key p15/abs3/z2
    * @key p15/abs3/z3 -/
def sicherungsmassnahmeRechtmaessig (diskriminierendOderRestriktiv : Bool) (angemessen : Wertung) (bevorzugtOesterreicher : Bool) :
    Wertung :=
  (Wertung.ofBool (!diskriminierendOderRestriktiv && !bevorzugtOesterreicher)).und angemessen

/-- § 15 Abs 3 Satz 1 und Z 4, s1: Wirkt eine befristete Maßnahme am Tag `tag`? Höchstens 18 Monate ab Wirksamkeit; nicht mehr
    ab Sanierungsmaßnahmen des Herkunftsstaats oder ihrer Beendigung durch die FMA. * @key p15/abs3/satz1
    * @key p15/abs3/z4
    * @key p15/abs3/s1 -/
def massnahmeWirkt (wirksamAb tag : Datum) (herkunftsSanierungAb beendetAm : Option Datum) : Bool :=
  Datum.le wirksamAb tag && Datum.lt tag (wirksamAb.plusMonate 18) && !herkunftsSanierungAb.any (fun s => Datum.le s tag) &&
    !beendetAm.any (fun b => Datum.le b tag)

/-- § 15 Abs 4, § 17 Abs 3: Muss die FMA neue Geschäfte untersagen? Bei Entzug der Zulassung bzw. Verlust der Berechtigung; § 6
    Abs 4 und 5 ist anzuwenden. * @key p15/abs4/satz1
    * @key p15/abs4/satz2
    * @key p17/abs3/satz1
    * @key p17/abs3/satz2 -/
def neueGeschaefteZwingendUntersagen (zulassungEntzogenOderBerechtigungVerloren : Bool) : Bool × Bool :=
  (zulassungEntzogenOderBerechtigungVerloren, zulassungEntzogenOderBerechtigungVerloren)

/-- § 15 Abs 8 (nur Kreditinstitute): Darf die FMA selbst Maßnahmen ergreifen? Wenn die Herkunftsbehörde auch nach ergänzenden Erläuterungen nicht
    ausreichend handelt und Behörde und EBA benachrichtigt sind. * @key p15/abs8/satz1
    * @key p15/abs8/satz2 -/
def eigeneNachErlaeuterungen (massnahmenUnzureichend benachrichtigt : Bool) : Bool := massnahmenUnzureichend && benachrichtigt

/-- § 16 Abs 1 Satz 1: Muss die FMA gegen ein österreichisches Institut einschreiten, das Vorschriften des Aufnahmestaats
    verletzt? Nach Verständigung durch dessen Behörde. * @key p16/abs1/satz1 -/
def einschreitenGegenInlaender (s : AustrianLawLean.BWG.Geltungsausnahme.Sonderstellung) (verletzung verstaendigt : Bool) : Wertung :=
  AustrianLawLean.BWG.Geltungsausnahme.unter s (Wertung.ofBool (verletzung && verstaendigt))

/-- § 19: Darf der Empfänger die Annahme eines Schriftstücks der Aufnahmebehörde verweigern? In einer Amtssprache eines
    Mitgliedstaats nie; sonst entscheidet § 12 Abs 2 ZustellG. * @key p19/t1 -/
def annahmeVerweigerbar (inAmtsspracheEinesMitgliedstaats : Bool) : Wertung :=
  if inAmtsspracheEinesMitgliedstaats then .nein else .offen

/-! ## Zweigstellen aus Drittländern (§§ 19a, 19f) -/

/-- Die Klasse. -/
inductive Klasse where
  /-- Klasse 1. -/
  | eins
  /-- Klasse 2. -/
  | zwei
  deriving DecidableEq, Repr

/-- Lage einer Zweigstelle eines ausländischen Kreditinstituts (Beträge in Cent). -/
structure Zweigstelle where
  /-- Verbuchte oder initiierte Vermögenswerte und Verbindlichkeiten im letzten Berichtszeitraum. -/
  summe : Nat
  /-- Nimmt fremde Gelder von Privatkunden entgegen. -/
  nimmtPrivateinlagen : Bool
  /-- Betrag dieser Einlagen und Gelder. -/
  einlagen : Nat
  /-- Gesamtverbindlichkeiten. -/
  gesamtverbindlichkeiten : Nat
  /-- Qualifizierte Zweigstelle nach § 19b. -/
  qualifiziert : Bool
  deriving DecidableEq, Repr

/-- § 19a Abs 1 und 2: Welche Klasse (ab dem 11. Jänner 2027)? Vorher `none`. * @key p19a/t1 -/
def klasse (z : Zweigstelle) (heute : Datum) : Option Klasse :=
  if Datum.lt heute ⟨2027, 1, 11⟩ then none
  else if 500000000000 ≤ z.summe ∨
      (z.nimmtPrivateinlagen ∧ (5 * z.gesamtverbindlichkeiten ≤ z.einlagen * 100 ∨ 5000000000 < z.einlagen)) ∨
      z.qualifiziert = false then some .eins
  else some .zwei

/-- § 19a Abs 3: Wird aus Klasse 2 Klasse 1, dann erst vier Monate nach Erfüllung; der Abstieg wirkt sofort. * @key p19a/t1 -/
def klasseNachWechsel (bisher neu : Klasse) (erfuelltSeit heute : Datum) : Klasse :=
  match bisher, neu with
  | .eins, k => k
  | .zwei, .zwei => .zwei
  | .zwei, .eins => if Datum.le (erfuelltSeit.plusMonate 4) heute then .eins else .zwei

/-- § 19f Abs 3 Satz 1: Wie oft mindestens im Jahr zu melden? Klasse 1 zweimal, Klasse 2 einmal. * @key p19f/abs3/satz1 -/
def mindestMeldungenImJahr (k : Option Klasse) : Option Nat := match k with
  | none => none
  | some .eins => some 2
  | some .zwei => some 1

/-- § 19f Abs 4: Darf die FMA eine qualifizierte Zweigstelle von der Meldung über das Unternehmen an der Spitze ausnehmen? Wenn
    sie die Angaben direkt von den Behörden des Drittlands bekommen kann. * @key p19f/abs4 -/
def befreiungVonSpitzenmeldung (qualifiziert direktVonBehoerdenErhaeltlich : Bool) : Bool :=
  qualifiziert && direktVonBehoerdenErhaeltlich

/-! ## Beispiele -/

private def z : Zweigstelle := ⟨100000000000, false, 0, 100000000000, true⟩

/-- **Stufen der Aufsicht:** erst die Herkunftsbehörde, dann eigene Maßnahmen; Sofortmaßnahmen nur für Kreditinstitute, längstens
    18 Monate. -/
theorem bwg_aufsicht_stufen :
    schritt false false = .nichts ∧ schritt true false = .heimatInformieren ∧ schritt true true = .eigeneMassnahmen ∧
    schritt false true = .eigeneMassnahmen ∧
    massnahmeZulaessig .eigeneMassnahmen false .herstellungsauftrag = true ∧
    massnahmeZulaessig .heimatInformieren true .herstellungsauftrag = false ∧
    massnahmeZulaessig .eigeneMassnahmen false .regelungenVerstaerken = true ∧
    massnahmeZulaessig .eigeneMassnahmen false .taetigkeitEinschraenken = true ∧
    massnahmeZulaessig .eigeneMassnahmen false .meldungen = true ∧
    massnahmeZulaessig .eigeneMassnahmen false .geschaeftsfuehrungUntersagen = true ∧
    massnahmeZulaessig .eigeneMassnahmen true .neueGeschaefteUntersagen = true ∧
    massnahmeZulaessig .eigeneMassnahmen false .neueGeschaefteUntersagen = false ∧
    [Massnahme.herstellungsauftrag, .regelungenVerstaerken, .taetigkeitEinschraenken, .meldungen,
      .geschaeftsfuehrungUntersagen].all (massnahmeZulaessig .sofortmassnahmen false) = true ∧
    massnahmeZulaessig .sofortmassnahmen false .neueGeschaefteUntersagen = false ∧
    massnahmeZulaessig .sofortmassnahmen true .neueGeschaefteUntersagen = true ∧
    sofortmassnahme .kreditinstitut .ja false = .ja ∧ sofortmassnahme .kreditinstitut .ja true = .nein ∧
    sofortmassnahme .kreditinstitut .nein false = .nein ∧ sofortmassnahme .kreditinstitut .offen false = .offen ∧
    sofortmassnahme .finanzinstitut .ja false = .offen ∧
    sicherungsmassnahmeRechtmaessig false .ja false = .ja ∧ sicherungsmassnahmeRechtmaessig true .ja false = .nein ∧
    sicherungsmassnahmeRechtmaessig false .ja true = .nein ∧ sicherungsmassnahmeRechtmaessig false .offen false = .offen ∧
    neueGeschaefteZwingendUntersagen true = (true, true) ∧ neueGeschaefteZwingendUntersagen false = (false, false) ∧
    eigeneNachErlaeuterungen true true = true ∧ eigeneNachErlaeuterungen true false = false ∧
    eigeneNachErlaeuterungen false true = false ∧
    einschreitenGegenInlaender .keine true true = .ja ∧ einschreitenGegenInlaender .keine true false = .nein ∧
    einschreitenGegenInlaender .keine false true = .nein ∧ einschreitenGegenInlaender .foerderKreditinstitut true true = .nein ∧
    annahmeVerweigerbar true = .nein ∧ annahmeVerweigerbar false = .offen := by
  decide

/-- **Dauer der Sofortmaßnahmen:** ab Wirksamkeit bis zum Tag vor Ablauf von 18 Monaten, früher bei Sanierung oder Beendigung. -/
theorem bwg_sofortmassnahme_dauer :
    let a : Datum := ⟨2027, 3, 1⟩
    massnahmeWirkt a a none none = true ∧ massnahmeWirkt a ⟨2027, 2, 28⟩ none none = false ∧
    massnahmeWirkt a ⟨2028, 8, 31⟩ none none = true ∧ massnahmeWirkt a ⟨2028, 9, 1⟩ none none = false ∧
    massnahmeWirkt a ⟨2027, 5, 1⟩ (some ⟨2027, 4, 1⟩) none = false ∧ massnahmeWirkt a ⟨2027, 3, 31⟩ (some ⟨2027, 4, 1⟩) none = true ∧
    massnahmeWirkt a ⟨2027, 5, 1⟩ none (some ⟨2027, 5, 1⟩) = false ∧ massnahmeWirkt a ⟨2027, 4, 30⟩ none (some ⟨2027, 5, 1⟩) = true := by
  decide +kernel

/-- **Klassen:** ab dem 11. Jänner 2027; Klasse 1 bei 5 Milliarden, Privateinlagen ab 5 vH oder über 50 Millionen Euro oder ohne
    Qualifikation; Aufstieg nach vier Monaten. -/
theorem bwg_klasse :
    let t : Datum := ⟨2027, 1, 11⟩
    klasse z ⟨2027, 1, 10⟩ = none ∧ klasse z t = some .zwei ∧ klasse { z with summe := 500000000000 } t = some .eins ∧
    klasse { z with summe := 499999999999 } t = some .zwei ∧
    klasse { z with nimmtPrivateinlagen := true, einlagen := 5000000000, gesamtverbindlichkeiten := 100000000000 } t = some .eins ∧
    klasse { z with nimmtPrivateinlagen := true, einlagen := 4999999999 } t = some .zwei ∧
    klasse { z with nimmtPrivateinlagen := true, einlagen := 5000000001, gesamtverbindlichkeiten := 1000000000000 } t = some .eins ∧
    klasse { z with nimmtPrivateinlagen := true, einlagen := 5000000000, gesamtverbindlichkeiten := 1000000000000 } t = some .zwei ∧
    klasse { z with einlagen := 9000000000000, gesamtverbindlichkeiten := 1 } t = some .zwei ∧
    klasse { z with qualifiziert := false } t = some .eins ∧
    klasseNachWechsel .zwei .eins ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩ = .eins ∧ klasseNachWechsel .zwei .eins ⟨2027, 2, 1⟩ ⟨2027, 5, 31⟩ = .zwei ∧
    klasseNachWechsel .eins .zwei ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = .zwei ∧ klasseNachWechsel .zwei .zwei ⟨2027, 2, 1⟩ ⟨2028, 1, 1⟩ = .zwei ∧
    mindestMeldungenImJahr (some .eins) = some 2 ∧ mindestMeldungenImJahr (some .zwei) = some 1 ∧
    mindestMeldungenImJahr (klasse z ⟨2027, 1, 10⟩) = none ∧
    befreiungVonSpitzenmeldung true true = true ∧ befreiungVonSpitzenmeldung false true = false ∧
    befreiungVonSpitzenmeldung true false = false := by
  decide +kernel

/-- **Wirkdauer genau:** Am Tag der Wirksamkeit wirkt die Maßnahme, am Tag der Sanierung oder Beendigung nicht mehr. -/
theorem bwg_massnahme_tage :
    massnahmeWirkt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ none none = true ∧
    massnahmeWirkt ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ (some ⟨2027, 5, 1⟩) none = false ∧
    massnahmeWirkt ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ none (some ⟨2027, 5, 1⟩) = false := by
  decide

end AustrianLawLean.BWG.Zweigstellenaufsicht
