import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundespräsidentenwahl: Wahlwerbungskosten, Spenden und Offenlegung (§ 24a BPräsWG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, § 24a (`NOR40250969`, ab 1. Jänner 2024) des Bundespräsidentenwahlgesetzes 1971 (Gesetzesnummer
10000494) und die Vorfassung § 24a (`NOR40140710`, 5. Juli 2012 bis 31. Dezember 2023), abgerufen am 26. Dezember
2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Geltender Text (`NOR40250969`):

* Abs 1: „Jeder Wahlwerber für das Amt des Bundespräsidenten darf für die Wahlwerbung maximal 7 Millionen Euro
  aufwenden. In diese Summe sind auch die Ausgaben von natürlichen Personen und Personengruppen, die einen Wahlwerber
  für das Amt des Bundespräsidenten unterstützen, einzurechnen.“
* Abs 3: „Spenden, deren Gesamtbetrag den Betrag von 500 Euro übersteigen, sind unter Angabe des Namens und der
  Anschrift des Spenders auszuweisen.“
* Abs 4 Satz 1: „Spenden, die im Einzelfall die Höhe von 2 500 Euro übersteigen, und Zuwendungen von politischen
  Parteien sind vom Wahlwerber oder von natürlichen Personen oder Personengruppen, die den Wahlwerber unterstützen,
  bis spätestens 1 Woche vor dem Wahltag offenzulegen.“
* Abs 5 Z 5: „Unternehmungen und Einrichtungen, an denen die öffentliche Hand direkt oder mit mindestens 10 vH
  indirekt beteiligt ist,“ (Vorfassung: „an denen die öffentliche Hand mit mindestens 25 vH beteiligt ist,“).
* Abs 5 Z 6 bis 9: Spenden ausländischer Personen und Barspenden über 500 Euro, anonyme Spenden über 150 Euro und
  erkennbar weitergeleitete Spenden Dritter über 150 Euro (Vorfassung: 2 500, 2 500, 1 000 und 1 000 Euro).
* Abs 6: „[…] begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 20 000 Euro zu bestrafen.
  Zusätzlich ist auf Verfall eines der Höhe der jeweiligen Spende entsprechenden Geldbetrags zu erkennen.“
* Abs 8: „[…] ist der Zeitraum zwischen dem Stichtag der Wahl und dem Wahltag des für den Wahlwerber letzten
  Wahlgangs maßgeblich.“
* Abs 9 Satz 1: „Nach Abs. 5 unzulässige Spenden sind vom Wahlwerber oder von natürlichen Personen oder
  Personengruppen, die den Wahlwerber unterstützen, unverzüglich, spätestens binnen drei Monaten nach dem Wahltag, an
  den Rechnungshof weiterzuleiten.“

## Geltungsbeginn

§ 24a Abs 8 begrenzt Ausgabengrenze, Spenden (Abs 2, 3, 5) und Sponsoring und Inserate auf den Zeitraum vom Stichtag
bis zum Wahltag des letzten Wahlgangs (`nachAbs8`); Abs 4 nennt er nicht.

§ 28 Abs 16 (`NOR40256589`): „§ 24a Abs. 3 bis 5 und 7, § 25 Abs. 1 und 2 sowie die Anlagen 1 bis 7 in der Fassung des
Wahlrechtsänderungsgesetzes 2023, BGBl. I Nr. 7/2023, treten mit 1. Jänner 2024 in Kraft.“ Die Funktionen zu den Abs 3, 4, 5 und 7 bekommen den Tag (der Spende, der
Einnahme) und rechnen mit der an diesem Tag geltenden Fassung; vor dem 5. Juli 2012 antworten sie nicht (`none`). Die
Ausgabengrenze und Abs 6, 8 und 9 lauten in beiden Fassungen gleich und nehmen keinen Fassungstag.

## Rechtsprechung

Abgefragt (26. 12. 2026) mit `ris.py judikatur "BundespräsidentenwahlG 1971 §24a"` bei VfGH und VwGH: je 0
Rechtssätze. Die Entscheidungstexte wurden nicht durchsucht.

## Befunde

* `verbot_seit_2024_nur_strenger`: Was nach den Beträgen bis 2023 aus den Tatsachen verboten war (Abs 5 ohne Z 5 und
  Z 10), ist es auch nach den geltenden.
* Aus dem Wortlaut (kein eigener Satz): § 24a Abs 6 stellt vier Verstöße unter Strafe und verlangt Vorsatz. Die
  Überschreitung der 7 Millionen Euro, fehlende Angaben zum Sponsoring und zu Inseraten und die Listen nach Abs 10
  nennt er nicht. Ob anderes Recht daran Folgen knüpft, ist nicht geprüft.

## Nicht modelliert

* Abs 2 Z 1 bis 4 nur als Zuordnung zu den vier Summen; der Spendenbegriff des § 2 Z 5 PartG ist Eingabe.
* Abs 5 Z 4 (gemeinnützige Einrichtungen nach § 4a EStG 1988) und die übrigen Eigenschaften eines Spenders: Tatsachen.
* Abs 10 bis 14 (Wirtschaftsprüfer, Prüfung und Veröffentlichung durch den Rechnungshof), Abs 15 (Parteien-Transparenz-Senat,
  Verfahren) und die Verfolgungsverjährung nach dem VStG.
* Ob eine Spende in Teilbeträge zerlegt wurde und in welcher Absicht: Tatsache.
-/

-- Modultabelle: § 24a BPräsWG (Ausgabengrenze, Spendenverbote, Offenlegung, Strafe) | `unterstuetzer_zaehlen_mit`, `verbot_seit_2024_nur_strenger`

namespace AustrianLawLean.BPraesWG.Wahlwerbung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Fassungen und Beträge -/

/-- Die Beträge der Abs 3, 4, 5 und 7 in Cent. -/
structure Schwellen where
  /-- Abs 3: ausweispflichtig, wenn der Gesamtbetrag darüber liegt. -/
  ausweisSumme : Nat
  /-- Abs 4: offenzulegen, wenn die einzelne Spende darüber liegt. -/
  offenlegungEinzel : Nat
  /-- Abs 5 Z 6: ausländische Spender. -/
  ausland : Nat
  /-- Abs 5 Z 7: Barspenden. -/
  bar : Nat
  /-- Abs 5 Z 8: anonyme Spenden. -/
  anonym : Nat
  /-- Abs 5 Z 9: erkennbar weitergeleitete Spenden Dritter. -/
  dritte : Nat
  /-- Abs 7 Satz 1: Sponsoring, Gesamtbetrag. -/
  sponsoringSumme : Nat
  /-- Abs 7 Satz 3: Inserate, Einzelfall. -/
  inseratEinzel : Nat
  deriving DecidableEq

/-- Die Beträge seit 1. Jänner 2024 (`NOR40250969`). -/
def schwellenNeu : Schwellen := ⟨50000, 250000, 50000, 50000, 15000, 15000, 750000, 250000⟩

/-- Die Beträge vom 5. Juli 2012 bis 31. Dezember 2023 (`NOR40140710`). -/
def schwellenAlt : Schwellen := ⟨350000, 5000000, 250000, 250000, 100000, 100000, 1200000, 350000⟩

/-- Die am Tag `tag` geltenden Beträge; vor dem 5. Juli 2012 keine Antwort. -/
def schwellen (tag : Datum) : Option Schwellen :=
  if tag.lt ⟨2012, 7, 5⟩ then none
  else if tag.lt ⟨2024, 1, 1⟩ then some schwellenAlt
  else some schwellenNeu

example : schwellen ⟨2012, 7, 4⟩ = none ∧ schwellen ⟨2012, 7, 5⟩ = some schwellenAlt ∧
    schwellen ⟨2023, 12, 31⟩ = some schwellenAlt ∧ schwellen ⟨2024, 1, 1⟩ = some schwellenNeu := by
  decide

/-! ## Zeitraum (Abs 8) -/

/-- Abs 8: Liegt der Tag im maßgeblichen Zeitraum „zwischen dem Stichtag der Wahl und dem Wahltag“? An den beiden
    Randtagen selbst ist `offen`, ob sie mitzählen. -/
def imZeitraum (stichtag letzterWahltag tag : Datum) : Wertung :=
  if tag.lt stichtag || letzterWahltag.lt tag then .nein
  else if stichtag.lt tag && tag.lt letzterWahltag then .ja
  else .offen

example : imZeitraum ⟨2028, 3, 1⟩ ⟨2028, 5, 14⟩ ⟨2028, 4, 1⟩ = .ja ∧ imZeitraum ⟨2028, 3, 1⟩ ⟨2028, 5, 14⟩ ⟨2028, 3, 1⟩ = .offen ∧
    imZeitraum ⟨2028, 3, 1⟩ ⟨2028, 5, 14⟩ ⟨2028, 5, 14⟩ = .offen ∧ imZeitraum ⟨2028, 3, 1⟩ ⟨2028, 5, 14⟩ ⟨2028, 2, 29⟩ = .nein ∧
    imZeitraum ⟨2028, 3, 1⟩ ⟨2028, 5, 14⟩ ⟨2028, 5, 15⟩ = .nein := by
  decide

/-- Abs 8 auf ein Ergebnis anwenden: außerhalb des Zeitraums keine Antwort (`none`), an den Randtagen bleibt ein
    nicht sicheres „nein“ offen. -/
def nachAbs8 (zeitraum ergebnis : Wertung) : Option Wertung :=
  match zeitraum with
  | .nein => none
  | .ja => some ergebnis
  | .offen => some (if ergebnis = .nein then .nein else .offen)

/-! ## Ausgabengrenze (Abs 1) -/

/-- Abs 1: Obergrenze in Cent. -/
def obergrenzeCent : Nat := 700000000

/-- Abs 1 Satz 2: Zu den Ausgaben des Wahlwerbers zählen die der unterstützenden Personen und Gruppen. -/
def gesamtausgaben (eigene : Nat) (unterstuetzer : List Nat) : Nat := eigene + unterstuetzer.sum

/-- Abs 1: Ist die Obergrenze überschritten? „maximal 7 Millionen Euro“: genau 7 Millionen sind nicht darüber.
    Eingaben sind nur die Ausgaben im Zeitraum des Abs 8. -/
def grenzeUeberschritten (eigene : Nat) (unterstuetzer : List Nat) : Bool :=
  decide (obergrenzeCent < gesamtausgaben eigene unterstuetzer)

/-- **Satz (Abs 1 Satz 2):** Überschreitet der Wahlwerber die Grenze allein, so auch mit beliebigen Unterstützern. -/
theorem unterstuetzer_zaehlen_mit (eigene : Nat) (u : List Nat) (h : obergrenzeCent < eigene) :
    grenzeUeberschritten eigene u = true := by
  exact decide_eq_true (Nat.lt_of_lt_of_le h (Nat.le_add_right _ _))

example : grenzeUeberschritten 700000000 [] = false ∧ grenzeUeberschritten 700000000 [1] = true ∧
    grenzeUeberschritten 400000000 [200000000, 100000001] = true ∧ grenzeUeberschritten 700000001 [] = true := by
  decide

/-! ## Summen nach Herkunft (Abs 2) -/

/-- Wer spendet, soweit Abs 2 Z 1 bis 4 danach unterscheiden. -/
inductive Herkunft where
  /-- Natürliche Person, mit oder ohne Eintragung im Firmenbuch. -/
  | natuerlich (imFirmenbuch : Bool)
  /-- Juristische Person, die kein Verein, Verband, keine Anstalt, Stiftung oder Fonds ist. -/
  | juristisch (imFirmenbuch : Bool)
  /-- Verein; `verband`: auf freiwilliger Mitgliedschaft beruhender Berufs- oder Wirtschaftsverband. -/
  | verein (verband : Bool)
  /-- Anderer Berufs- oder Wirtschaftsverband auf freiwilliger Mitgliedschaft, Anstalt, Stiftung oder Fonds. -/
  | verbandAnstaltStiftungFonds (imFirmenbuch : Bool)
  deriving DecidableEq

/-- Abs 2: die Ziffer der Summe, in die die Spende eingeht; `none`: das Modell ordnet keine zu (keine Ziffer nennt den
    Spender, oder eine Anstalt, Stiftung oder ein Fonds steht im Firmenbuch und fällt nach dem Wortlaut unter Z 2 und
    Z 4). Ein Verein im Firmenbuch ist nicht gesondert unterschieden. -/
def summenZiffer : Herkunft → Option Nat
  | .natuerlich false => some 1
  | .natuerlich true => some 2
  | .juristisch true => some 2
  | .juristisch false => none
  | .verein false => some 3
  | .verein true => some 4
  | .verbandAnstaltStiftungFonds false => some 4
  | .verbandAnstaltStiftungFonds true => none

example : summenZiffer (.natuerlich false) = some 1 ∧ summenZiffer (.natuerlich true) = some 2 ∧
    summenZiffer (.juristisch false) = none ∧ summenZiffer (.verein true) = some 4 ∧ summenZiffer (.verein false) = some 3 ∧
    summenZiffer (.verbandAnstaltStiftungFonds false) = some 4 ∧ summenZiffer (.verbandAnstaltStiftungFonds true) = none := by
  decide

/-! ## Ausweisen und Offenlegen (Abs 3, 4 und 7) -/

/-- Abs 3 mit Abs 8: Ist die Spende mit Name und Anschrift auszuweisen? Gemeint ist der Gesamtbetrag je Spender im
    Zeitraum (Lesart). `none` vor dem 5. Juli 2012 oder außerhalb des Zeitraums. -/
def ausweispflichtig (stichtag letzterWahltag tag : Datum) (gesamtbetragCent : Nat) : Option Wertung :=
  (schwellen tag).bind fun s =>
    nachAbs8 (imZeitraum stichtag letzterWahltag tag) (Wertung.ofBool (decide (s.ausweisSumme < gesamtbetragCent)))

/-- Abs 4 Satz 1: Ist die Spende vor der Wahl offenzulegen? Einzelspende über dem Betrag oder Zuwendung einer
    politischen Partei (ohne Mindestbetrag). -/
def offenlegungspflichtig (tag : Datum) (einzelCent : Nat) (vonPartei : Bool) : Option Bool :=
  (schwellen tag).map fun s => vonPartei || decide (s.offenlegungEinzel < einzelCent)

/-- Abs 4: „bis spätestens 1 Woche vor dem Wahltag“. Eingaben in Tagen vor dem Wahltag. Kommt die Spende erst danach
    herein, kann die Frist nicht mehr gewahrt werden; was dann gilt, sagt der Text nicht (`offen`). -/
def offenlegungRechtzeitig (eingangTageVorWahl offenlegungTageVorWahl : Nat) : Wertung :=
  if eingangTageVorWahl < 7 then .offen
  else Wertung.ofBool (decide (7 ≤ offenlegungTageVorWahl))

/-- Abs 7 Satz 1 mit Abs 8: Sponsoring ist offenzulegen, wenn der Gesamtbetrag (je Sponsor, Lesart) darüber liegt. -/
def sponsoringOffenzulegen (stichtag letzterWahltag tag : Datum) (gesamtCent : Nat) : Option Wertung :=
  (schwellen tag).bind fun s =>
    nachAbs8 (imZeitraum stichtag letzterWahltag tag) (Wertung.ofBool (decide (s.sponsoringSumme < gesamtCent)))

/-- Abs 7 Satz 3 mit Abs 8: Inserateneinnahmen sind offenzulegen, soweit sie im Einzelfall darüber liegen. -/
def inseratOffenzulegen (stichtag letzterWahltag tag : Datum) (einzelCent : Nat) : Option Wertung :=
  (schwellen tag).bind fun s =>
    nachAbs8 (imZeitraum stichtag letzterWahltag tag) (Wertung.ofBool (decide (s.inseratEinzel < einzelCent)))

/-- Stichtag und Wahltag einer angenommenen Wahl 2028. -/
def beispielStichtag : Datum := ⟨2028, 2, 22⟩
/-- Siehe `beispielStichtag`. -/
def beispielWahltag : Datum := ⟨2028, 4, 23⟩

example : ausweispflichtig beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 50000 = some .nein ∧
    ausweispflichtig beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 50001 = some .ja ∧
    ausweispflichtig beispielStichtag beispielWahltag ⟨2028, 1, 1⟩ 50001 = none ∧
    ausweispflichtig beispielStichtag beispielWahltag beispielStichtag 50001 = some .offen ∧
    ausweispflichtig ⟨2023, 1, 1⟩ ⟨2024, 1, 1⟩ ⟨2023, 12, 31⟩ 50001 = some .nein ∧
    offenlegungspflichtig ⟨2027, 1, 1⟩ 250000 false = some false ∧
    offenlegungspflichtig ⟨2027, 1, 1⟩ 250001 false = some true ∧ offenlegungspflichtig ⟨2027, 1, 1⟩ 1 true = some true ∧
    sponsoringOffenzulegen beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 750001 = some .ja ∧
    sponsoringOffenzulegen beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 750000 = some .nein ∧
    inseratOffenzulegen ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ 350000 = some .nein ∧
    inseratOffenzulegen ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ 350001 = some .ja ∧
    inseratOffenzulegen beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 250001 = some .ja := by
  decide

example : offenlegungRechtzeitig 30 7 = .ja ∧ offenlegungRechtzeitig 30 6 = .nein ∧ offenlegungRechtzeitig 7 7 = .ja ∧
    offenlegungRechtzeitig 6 6 = .offen := by
  decide

/-! ## Verbotene Spenden (Abs 5) -/

/-- Tatsachen über eine Spende und den Spender. Pflichtfelder; Z 10 ist eine Wertung. -/
structure Spende where
  betragCent : Nat
  /-- Z 1: parlamentarischer Klub oder Landtagsklub. -/
  klub : Bool
  /-- Z 2: Rechtsträger nach § 1 Abs 2 PubFG oder von Ländern geförderte Bildungseinrichtung einer Partei. -/
  parteiBildung : Bool
  /-- Z 3: öffentlich-rechtliche Körperschaft. -/
  koerperschaft : Bool
  /-- Z 4: gemeinnützige Einrichtung nach § 4a Abs 2 Z 1 bis 3 EStG 1988 oder Förderung des Breitensports. -/
  gemeinnuetzigOderSport : Bool
  /-- Z 5: unmittelbarer Anteil der öffentlichen Hand in Hundertstelprozent (100 ist 1 %). -/
  direkt : Nat
  /-- Z 5: mittelbarer Anteil, ebenso in Hundertstelprozent. -/
  indirekt : Nat
  /-- Z 6: ausländische natürliche oder juristische Person. -/
  auslaendisch : Bool
  /-- Z 7: Barspende. -/
  inBar : Bool
  /-- Z 8: anonymer Spender. -/
  anonymerSpender : Bool
  /-- Z 9: erkennbar Weiterleitung einer Spende eines nicht genannten Dritten. -/
  weiterleitung : Bool
  /-- Z 10: erkennbar in Erwartung oder als Gegenleistung eines bestimmten Vorteils. -/
  vorteilserwartung : Wertung := .offen
  /-- Z 11: Dritter, der Spenden gegen Entgelt einwirbt. -/
  entgeltlicheWerbung : Bool

/-- Abs 5 Z 5 in der am Tag geltenden Fassung. Seit 2024: jeder unmittelbare Anteil oder mittelbar mindestens 10 %. Davor:
    „mit mindestens 25 vH beteiligt“; ob mittelbare Anteile mitzählen, sagt der Text nicht: Reicht der unmittelbare Anteil allein nicht, die Summe mit dem mittelbaren aber schon, ist das Ergebnis
    `offen`. -/
def beteiligungVerbot (tag : Datum) (s : Spende) : Option Wertung :=
  if tag.lt ⟨2012, 7, 5⟩ then none
  else if tag.lt ⟨2024, 1, 1⟩ then
    some (if 2500 ≤ s.direkt then .ja
          else if 2500 ≤ s.direkt + s.indirekt then .offen else .nein)
  else some (Wertung.ofBool (decide (0 < s.direkt) || decide (1000 ≤ s.indirekt)))

/-- Abs 5 ohne Z 5 und Z 10: steht ein Verbot aus den Tatsachen fest? -/
def fest (w : Schwellen) (s : Spende) : Bool :=
  s.klub || s.parteiBildung || s.koerperschaft || s.gemeinnuetzigOderSport ||
  (s.auslaendisch && decide (w.ausland < s.betragCent)) || (s.inBar && decide (w.bar < s.betragCent)) ||
  (s.anonymerSpender && decide (w.anonym < s.betragCent)) || (s.weiterleitung && decide (w.dritte < s.betragCent)) ||
  s.entgeltlicheWerbung

/-- Abs 5 mit Abs 8: Darf die Spende nicht angenommen werden (`ja`: verboten)? Feststehende Verbote gehen den offenen
    Wertungen vor. `none` vor dem 5. Juli 2012 oder außerhalb des Zeitraums. -/
def annahmeVerboten (stichtag letzterWahltag tag : Datum) (s : Spende) : Option Wertung :=
  match schwellen tag, beteiligungVerbot tag s with
  | some w, some b =>
    nachAbs8 (imZeitraum stichtag letzterWahltag tag)
      (Wertung.oder (Wertung.ofBool (fest w s)) (Wertung.oder b s.vorteilserwartung))
  | _, _ => none

/-- **Satz:** Jedes Verbot, das nach den Beträgen bis 2023 aus den Tatsachen feststand, steht auch nach den geltenden
    fest (Abs 5 ohne Z 5 und Z 10). -/
theorem verbot_seit_2024_nur_strenger (s : Spende) (h : fest schwellenAlt s = true) : fest schwellenNeu s = true := by
  simp only [fest, schwellenAlt, schwellenNeu, Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with ((((((((h | h) | h) | h) | h) | h) | h) | h) | h)
  · simp [h]
  · simp [h]
  · simp [h]
  · simp [h]
  · have : schwellenNeu.ausland < s.betragCent := Nat.lt_trans (show schwellenNeu.ausland < schwellenAlt.ausland by decide) (of_decide_eq_true h.2)
    simp only [schwellenNeu] at this
    simp [h.1, this]
  · have : schwellenNeu.bar < s.betragCent := Nat.lt_trans (show schwellenNeu.bar < schwellenAlt.bar by decide) (of_decide_eq_true h.2)
    simp only [schwellenNeu] at this
    simp [h.1, this]
  · have : schwellenNeu.anonym < s.betragCent := Nat.lt_trans (show schwellenNeu.anonym < schwellenAlt.anonym by decide) (of_decide_eq_true h.2)
    simp only [schwellenNeu] at this
    simp [h.1, this]
  · have : schwellenNeu.dritte < s.betragCent := Nat.lt_trans (show schwellenNeu.dritte < schwellenAlt.dritte by decide) (of_decide_eq_true h.2)
    simp only [schwellenNeu] at this
    simp [h.1, this]
  · simp [h]

/-- Eine Spende ohne jedes Merkmal des Abs 5. -/
def musterSpende (betragCent : Nat) : Spende :=
  { betragCent := betragCent, klub := false, parteiBildung := false, koerperschaft := false,
    gemeinnuetzigOderSport := false, direkt := 0, indirekt := 0, auslaendisch := false, inBar := false,
    anonymerSpender := false, weiterleitung := false, vorteilserwartung := .nein, entgeltlicheWerbung := false }

example : annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ (musterSpende 100000000) = some .nein ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 15000 with anonymerSpender := true } = some .nein ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 15001 with anonymerSpender := true } = some .ja ∧
    annahmeVerboten ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ { musterSpende 15001 with anonymerSpender := true } = some .nein ∧
    annahmeVerboten ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ { musterSpende 100001 with anonymerSpender := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 50000 with inBar := true } = some .nein ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 50001 with inBar := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 50000 with auslaendisch := true } = some .nein ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 50001 with auslaendisch := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 15000 with weiterleitung := true } = some .nein ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 15001 with weiterleitung := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with klub := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with parteiBildung := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with koerperschaft := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with gemeinnuetzigOderSport := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with entgeltlicheWerbung := true } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with vorteilserwartung := .ja } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with vorteilserwartung := .offen } = some .offen ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 1, 1⟩ (musterSpende 1) = none := by
  decide

example : annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with direkt := 1 } = some .ja ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with indirekt := 999 } = some .nein ∧
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 1 with indirekt := 1000 } = some .ja ∧
    annahmeVerboten ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ { musterSpende 1 with direkt := 2499 } = some .nein ∧
    annahmeVerboten ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ { musterSpende 1 with direkt := 2500 } = some .ja ∧
    annahmeVerboten ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ { musterSpende 1 with direkt := 2400, indirekt := 100 } = some .offen := by
  decide

/-! ## Strafe (Abs 6) -/

/-- Die Pflichten des § 24a, an deren Verletzung man denken kann. -/
inductive Pflicht where
  /-- Abs 6 Z 1: Spende entgegen Abs 3 nicht ausgewiesen. -/
  | ausweisen
  /-- Abs 6 Z 2: Spende entgegen Abs 4 angenommen und nicht gemeldet. -/
  | melden
  /-- Abs 6 Z 3: Spende entgegen Abs 5 angenommen. -/
  | annahmeverbot
  /-- Abs 6 Z 4: zur Umgehung der Abs 3, 4 oder 5 Z 9 in Teilbeträge zerlegt. -/
  | zerlegen
  /-- Abs 1: Ausgabengrenze. -/
  | ausgabengrenze
  /-- Abs 7: Sponsoring und Inserate. -/
  | sponsoringInserate
  /-- Abs 9: Weiterleitung an den Rechnungshof. -/
  | weiterleitungRechnungshof
  /-- Abs 10: Listen an den Rechnungshof. -/
  | listen
  deriving DecidableEq

/-- Nennt Abs 6 die Verletzung? -/
def inAbs6 : Pflicht → Bool
  | .ausweisen | .melden | .annahmeverbot | .zerlegen => true
  | .ausgabengrenze | .sponsoringInserate | .weiterleitungRechnungshof | .listen => false

/-- Höchstmaß der Geldstrafe in Cent und der Betrag, auf dessen Verfall zusätzlich zu erkennen ist. -/
structure Strafe where
  hoechstCent : Nat
  verfallCent : Nat
  deriving DecidableEq

/-- Abs 6: Strafrahmen bei einer Verletzung; `none`: keine Übertretung nach Abs 6 (nicht genannt oder ohne Vorsatz). -/
def strafe (p : Pflicht) (vorsatz : Bool) (spendeCent : Nat) : Option Strafe :=
  if inAbs6 p && vorsatz then some ⟨2000000, spendeCent⟩ else none

/-- Ausgewiesen (folgt aus `inAbs6`): Ausgabengrenze, Sponsoring und Inserate, Weiterleitung und Listen sind in Abs 6 nicht genannt. -/
theorem obergrenze_ohne_strafsatz_in_abs6 (vorsatz : Bool) (c : Nat) :
    strafe .ausgabengrenze vorsatz c = none ∧ strafe .sponsoringInserate vorsatz c = none ∧
      strafe .weiterleitungRechnungshof vorsatz c = none ∧ strafe .listen vorsatz c = none := by
  simp [strafe, inAbs6]

/-- Ausgewiesen: ohne Vorsatz keine Übertretung nach Abs 6. -/
theorem ohne_vorsatz_keine_uebertretung (p : Pflicht) (c : Nat) : strafe p false c = none := by
  simp [strafe]

/-- Der Verfall richtet sich nach der Spende, nicht nach der Geldstrafe: Er kann über 20 000 Euro liegen. -/
example : strafe .annahmeverbot true 5000000 = some ⟨2000000, 5000000⟩ ∧ strafe .ausweisen true 60000 = some ⟨2000000, 60000⟩ ∧
    strafe .melden true 1 = some ⟨2000000, 1⟩ ∧ strafe .zerlegen true 1 = some ⟨2000000, 1⟩ := by
  decide

/-! ## Fristen (Abs 9) -/

/-- Abs 9: spätestes Ende der Weiterleitung, drei Monate nach dem Wahltag. Kein Aufschub an Samstagen, Sonn- und
    Feiertagen (§ 24 Abs 1 BPräsWG mit § 123 Abs 1 NRWO; Anwendung auf diese Frist). Welcher Wahltag bei zwei
    Wahlgängen gemeint ist, sagt Abs 9 nicht: Eingabe. „unverzüglich“ kann eine frühere Weiterleitung verlangen. -/
def hoechstfristEnde (wahltag : Datum) : Datum := wahltag.plusMonate 3

/-- Abs 9: Wurde die Höchstfrist gewahrt? Ein `true` sagt nichts über „unverzüglich“. -/
def hoechstfristGewahrt (wahltag weitergeleitet : Datum) : Bool := weitergeleitet.le (hoechstfristEnde wahltag)

/-- Wahltag 23. April 2028: Ende 23. Juli 2028, ein Sonntag, ohne Aufschub. -/
example : hoechstfristEnde ⟨2028, 4, 23⟩ = ⟨2028, 7, 23⟩ ∧ hoechstfristGewahrt ⟨2028, 4, 23⟩ ⟨2028, 7, 23⟩ = true ∧
    hoechstfristGewahrt ⟨2028, 4, 23⟩ ⟨2028, 7, 24⟩ = false ∧ hoechstfristEnde ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ := by
  decide +kernel

end AustrianLawLean.BPraesWG.Wahlwerbung
