import AustrianLawLean.SbgOeffnV.Offenhaltezeiten
import AustrianLawLean.OeZG.Wochengrenze

/-!
# Salzburg: Wochengrenze, Publikumsmessen, Beschäftigung an Sonntagen und Strafen (§ 2 Abs 4, § 4 Abs 2 bis 4,
# §§ 10 und 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Landesrecht, Öffnungszeitenverordnung 2008 (Gesetzesnummer 20000537): § 2 (`LSB40008999`, ab
1. Jänner 2008), § 4 (`LSB40013703`, ab 1. Juni 2012), § 10 (`LSB40009007`), § 11 (`LSB40009008`), § 12 (`LSB40009009`)
(alle ab 1. Jänner 2008); CC BY 4.0, abgerufen am 26. Dezember 2026.

## Geltungsbeginn

§ 2 Abs 4 und §§ 10 und 12 seit 1. Jänner 2008, § 4 in der gelesenen Fassung seit 1. Juni 2012; für frühere Tage gibt
das Modell `offen` bzw. `none`.

## Zitate

* **§ 2 Abs 4 Sbg:** „Die Gesamtoffenhaltezeit darf innerhalb einer Kalenderwoche 72 Stunden nicht überschreiten.“
* **§ 4 Abs 2 Sbg:** „Als Publikumsmesse im Sinn des Abs 1 Z 4 ist eine im Allgemeinen regelmäßig wiederkehrende, jedoch
  höchstens zweimal im Jahr stattfindende Veranstaltung in der Dauer von mindestens drei Tagen und höchstens zehn
  aufeinander folgenden Tagen anzusehen, in deren Rahmen eine Vielzahl von Ausstellern ein umfassendes Angebot eines
  oder mehrerer Wirtschaftszweige ausstellt und sowohl an gewerbliche Wiederverkäufer, gewerbliche Verbraucher als auch
  an Letztverbraucher vertreibt.“
* **§ 4 Abs 3 Sbg:** „Als messeähnliche Veranstaltungen im Sinn des Abs 1 Z 4 gelten auch Veranstaltungen, die nur einmal
  oder jedenfalls ohne Regelmäßigkeit durchgeführt werden oder die die wirtschaftliche Leistungsfähigkeit von
  bestimmten Gewerbezweigen oder Regionen darstellen sollen (Handwerksausstellungen, Leistungsschauen udgl), bei welchen
  der Informationszweck gegenüber der Absicht des Warenvertriebes überwiegt.“
* **§ 4 Abs 4 Sbg:** „Als Publikumsmessen oder messeähnliche Veranstaltungen gelten Veranstaltungen jedoch nur dann, wenn
  infolge der großen Anzahl der Aussteller und Besucher die Organisation der Durchführung von den Ausstellern nicht
  selbst bewältigt werden kann und die Veranstaltungen außerhalb jener Betriebsstätten durchgeführt werden, in denen der
  normale Geschäftsbetrieb der Aussteller stattfindet.“
* **§ 10 Sbg:** „Während der gemäß den §§ 7 bis 9 zulässigen Offenhaltezeiten für Verkaufsstellen an Sonn- und Feiertagen
  dürfen Arbeitnehmer für den Warenverkauf und für die damit verbundenen Tätigkeiten nach Maßgabe des Arbeitsruhegesetzes
  herangezogen werden.“
* **§ 12 Abs 1 Sbg** (Auszug): wer eine Verkaufsstelle „nicht geschlossen hält,“ Waren verkauft oder Bestellungen entgegen
  nimmt, ist „nach den Bestimmungen der Gewerbeordnung 1994 zu bestrafen“. **Abs 2:** „Verstöße gegen § 10 sind nach den
  Bestimmungen des § 27 des Arbeitsruhegesetzes zu bestrafen.“

## Lesarten

1. **Gesamtoffenhaltezeit (§ 2 Abs 4):** Wir lesen vorsichtig: Sicher zählen nur die Zeiten „gemäß Abs. 1 und 2“ des ÖZG; bei
   den Zeiten nach § 2 Abs 3 und den §§ 3, 4 ist das Ergebnis `offen` (`OeZG.Wochengrenze`). Für die Zählung spricht, dass § 2 Abs 4
   im selben Paragraphen nach den Samstagszeiten bis 20 Uhr steht und die Grenze ohne Verweis auf das ÖZG nennt.
2. **Publikumsmesse, Abs 2:** ‚Vielzahl von Ausstellern‘ und ‚umfassendes Angebot‘ sind zusammen eine Wertung, ebenso
   ‚im Allgemeinen regelmäßig wiederkehrend‘. Die Dauer ‚höchstens zehn aufeinander folgenden Tagen‘ setzt voraus,
   dass die Tage aufeinander folgen (Eingabe `tageAufeinander`).
3. **Messeähnlich, Abs 3:** Der Nebensatz ‚bei welchen der Informationszweck … überwiegt‘ kann sich nur auf die
   Darstellungsschauen oder auch auf die einmaligen Veranstaltungen beziehen. Das Modell gibt `offen`, wo die beiden
   Lesarten verschieden ausgehen (`messeaehnlich_lesarten`).
4. **Abs 4** ist eine zusätzliche Voraussetzung („nur dann, wenn“) für beide Arten.
5. **§ 10:** Gemeint sind die Orte der §§ 7 bis 9 an Sonn- und Feiertagen; Bahnhöfe, Theater und Messen nach § 4 nennt
   § 10 nicht.

## Rechtsprechung

Abfragen im RIS (Vwgh und Justiz, Rechtssätze) zu ‚Gesamtoffenhaltezeit‘ und ‚Publikumsmesse Öffnungszeiten‘ am
26. Dezember 2026: jeweils 0 Treffer.
Abfragen nach der Norm (ÖffnungszeitenG 2003; VwGH, VfGH, Justiz) finden Entscheidungen zu §§ 1 bis 5 (etwa VfGH G66/11 und
G107/2013, VwGH 2006/11/0153 und Ra 2024/11/0033); in den gesichteten Treffern steht nichts zur Wochengrenze.

## Befunde

* Der volle Tagesrahmen der Verordnung für Werktage (Montag bis Freitag 6 bis 21 Uhr, Samstag 6 bis 18 Uhr) ergibt
  87 Stunden und überschreitet die 72 Stunden (`sbg_voller_rahmen_nein`).

## Nicht modelliert

* § 11 (Straßenhandel und Umherziehen): zulässig in der Zeit, in der die Verkaufsstellen für solche Waren offen dürfen,
  also `darfOffenSein` selbst.
* Jugendliche: § 10 nennt keine Ausnahme; das Kinder- und Jugendlichen-Beschäftigungsgesetz ist nicht geprüft
  und nicht Teil von `argErfuellt`.
* Verkaufsstellen nach § 4 Abs 1 Z 1 bis 3 und § 7 ÖZG (Bahnhof, Theater und dergleichen): die Wochengrenze
  setzt eine gewöhnliche Verkaufsstelle voraus.
* Die Strafhöhe: siehe `OeZG.Offenhaltezeiten.strafrahmen`.
-/

-- Modultabelle: § 2 Abs 4, § 4 Abs 2 bis 4, §§ 10 und 12 Salzburger Öffnungszeitenverordnung 2008 | `sbg_voller_rahmen_nein`, `messeaehnlich_lesarten`

namespace AustrianLawLean.SbgOeffnV.Ergaenzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Wochengrenze

/-- § 2 Abs 4: Die Verordnung gilt seit 2008. -/
def giltAb (stichtag : Datum) : Bool := Datum.le ⟨2008, 1, 1⟩ stichtag

/-- § 2 Abs 4: Hält die Woche die 72 Stunden ein? `ware` ist die Ware im Sinn des ÖZG. -/
def wochengrenze (ware : OeZG.Offenhaltezeiten.Ware) (woche : List Oeffnung) : Wertung :=
  wochenUrteil giltAb (gesetzlich ware) (72 * 60) woche

/-! ## Publikumsmessen und messeähnliche Veranstaltungen (§ 4 Abs 2 bis 4) -/

/-- Die Merkmale einer Veranstaltung. -/
structure Veranstaltung where
  /-- Abs 2: im Allgemeinen regelmäßig wiederkehrend. -/
  regelmaessig : Wertung
  /-- Abs 2: Zahl der Termine im Jahr. -/
  malImJahr : Nat
  /-- Abs 2: Dauer in Tagen. -/
  dauerTage : Nat
  /-- Abs 2: Die Tage folgen aufeinander. -/
  tageAufeinander : Bool
  /-- Abs 2: Vielzahl von Ausstellern und umfassendes Angebot. -/
  breitesAngebot : Wertung
  /-- Abs 2: Vertrieb an Wiederverkäufer, gewerbliche Verbraucher und Letztverbraucher. -/
  vertriebAnAlle : Bool
  /-- Abs 3: wird nur einmal oder ohne Regelmäßigkeit durchgeführt. -/
  einmalOderUnregelmaessig : Bool
  /-- Abs 3: soll die Leistungsfähigkeit von Gewerbezweigen oder Regionen darstellen. -/
  leistungsschau : Bool
  /-- Abs 3: Der Informationszweck überwiegt die Absicht des Warenvertriebs. -/
  informationUeberwiegt : Wertung
  /-- Abs 4: Wegen der Zahl der Aussteller und Besucher können die Aussteller sie nicht selbst organisieren. -/
  nichtSelbstOrganisierbar : Wertung
  /-- Abs 4: außerhalb der Betriebsstätten des normalen Geschäftsbetriebs. -/
  ausserhalbBetrieb : Bool

/-- Ein Tatbestandsmerkmal als Wertung. -/
def tat (b : Bool) : Wertung := if b then .ja else .nein

/-- § 4 Abs 2: die Publikumsmesse, ohne Abs 4. -/
def publikumsmesse (v : Veranstaltung) : Wertung :=
  if v.malImJahr == 0 then .offen
  else Wertung.und v.regelmaessig
    (Wertung.und (tat (decide (v.malImJahr ≤ 2 ∧ 3 ≤ v.dauerTage ∧ v.dauerTage ≤ 10)))
      (Wertung.und (tat v.tageAufeinander) (Wertung.und v.breitesAngebot (tat v.vertriebAnAlle))))

/-- § 4 Abs 3, Lesart A: Der Informationszweck wird nur bei den Darstellungsschauen verlangt. -/
def messeaehnlichA (v : Veranstaltung) : Wertung :=
  Wertung.oder (tat v.einmalOderUnregelmaessig) (Wertung.und (tat v.leistungsschau) v.informationUeberwiegt)

/-- § 4 Abs 3, Lesart B: Der Informationszweck wird bei beiden Arten verlangt. -/
def messeaehnlichB (v : Veranstaltung) : Wertung :=
  Wertung.und (Wertung.oder (tat v.einmalOderUnregelmaessig) (tat v.leistungsschau)) v.informationUeberwiegt

/-- § 4 Abs 3: wo die Lesarten übereinstimmen, ihr Ergebnis, sonst `offen`. -/
def messeaehnlich (v : Veranstaltung) : Wertung :=
  if messeaehnlichA v = messeaehnlichB v then messeaehnlichA v else .offen

/-- § 4 Abs 2 bis 4: Ist die Veranstaltung eine Publikumsmesse oder messeähnlich im Sinn des Abs 1 Z 4? Eine Veranstaltung, die
    keinmal im Jahr oder null Tage stattfindet, gibt es nicht (`offen`). -/
def messeImSinnDesAbs1 (v : Veranstaltung) : Wertung :=
  if v.malImJahr == 0 || v.dauerTage == 0 then .offen
  else Wertung.und (Wertung.oder (publikumsmesse v) (messeaehnlich v))
    (Wertung.und v.nichtSelbstOrganisierbar (tat v.ausserhalbBetrieb))

/-- § 4 Abs 1 Z 4 mit Abs 2 bis 4: Erlaubt die Z 4 bei dieser Veranstaltung das Offenhalten am Samstag während der
    Sommerzeit bis 19.00 Uhr? `nein` heißt nur: nicht nach Z 4 (§ 2 kann die Zeit trotzdem erlauben). `offen` vor dem
    1. Juni 2012, vor 6.00 Uhr (Z 4 nennt nur das Ende ‚bis 19:00 Uhr‘) und an einem Samstag, der Feiertag ist. -/
def messeAusnahme (v : Veranstaltung) (sommerzeit : Bool) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if !(Datum.le ⟨2012, 6, 1⟩ stichtag) then .offen
  else if !(stichtag.wochentag == 5 && sommerzeit && Uhrzeit.zwischen (Uhrzeit.um 0 0) (Uhrzeit.um 19 0) t) then .nein
  else if !(Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 19 0) t) then .offen
  else if ARG.Feiertage.istFeiertag stichtag then .offen
  else messeImSinnDesAbs1 v

/-! ## Sonntagsarbeit (§ 10) und Strafen (§ 12) -/

/-- Die Orte der §§ 7 bis 9. -/
def ortDerParagraphen7bis9 : SbgOeffnV.Ort → Bool
  | .wintersportSport | .wintersportLebensmittel | .sommersaisonSport | .sommersaisonLebensmittel
  | .innenstadtLebensmittel | .innenstadtReiseandenken => true
  | _ => false

/-- § 10: Dürfen Arbeitnehmer an diesem Sonn- oder Feiertag herangezogen werden? `argErfuellt` ist die Maßgabe des
    Arbeitsruhegesetzes. `nein` heißt: § 10 lässt es nicht zu (andere Ausnahmen bleiben ungeprüft);
    für Werktage sagt § 10 nichts (`offen`). -/
def beschaeftigungSonntag (l : SbgOeffnV.Lage) (stichtag : Datum) (t : Uhrzeit) (argErfuellt : Wertung) : Wertung :=
  if !(giltAb stichtag) then .offen
  else if !(stichtag.wochentag == 6 || ARG.Feiertage.istFeiertag stichtag) then .offen
  else if !(ortDerParagraphen7bis9 l.ort) then .nein
  else Wertung.und (SbgOeffnV.offenhalten l stichtag t) argErfuellt

/-- § 12 Abs 1 und 2. -/
inductive Verstoss where
  | offenhalten
  | beschaeftigung
  deriving DecidableEq, Repr

/-- Nach welchem Gesetz bestraft wird; `none` vor 2008. -/
def strafnorm (d : Datum) (v : Verstoss) : Option OeZG.Offenhaltezeiten.Strafnorm :=
  if !(giltAb d) then none
  else some (match v with
    | .offenhalten => .gewO
    | .beschaeftigung => .arg27)

/-! ## Beispiele und Sätze -/

/-- **Voller Rahmen:** Montag bis Freitag 6 bis 21 Uhr und Samstag 6 bis 18 Uhr sind 87 Stunden: `nein`. -/
theorem sbg_voller_rahmen_nein :
    wochengrenze .allgemein (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = .nein
      ∧ summe dauer (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = 87 * 60 := by
  decide +kernel

/-- Die 72 Stunden selbst: 6 bis 18 Uhr an sechs Tagen (`ja`); mit 5 Uhr Beginn zählt die Stunde vor 6 Uhr nicht
    sicher (`offen`); eine Minute länger am Abend (`nein`). -/
example : wochengrenze .allgemein (musterwoche (6 * 60) (18 * 60) (6 * 60) (18 * 60)) = .ja
    ∧ wochengrenze .allgemein (musterwoche (5 * 60) (18 * 60) (6 * 60) (18 * 60)) = .offen
    ∧ wochengrenze .allgemein (musterwoche (6 * 60) (18 * 60 + 1) (6 * 60) (18 * 60)) = .nein
    ∧ wochengrenze .allgemein [⟨⟨2007, 12, 3⟩, 360, 720⟩] = .offen := by decide +kernel

/-- Eine Frühjahrsmesse: regelmäßig, einmal im Jahr, fünf Tage, breites Angebot. -/
def beispielMesse : Veranstaltung :=
  { regelmaessig := .ja, malImJahr := 1, dauerTage := 5, tageAufeinander := true, breitesAngebot := .ja,
    vertriebAnAlle := true, einmalOderUnregelmaessig := false, leistungsschau := false, informationUeberwiegt := .offen,
    nichtSelbstOrganisierbar := .ja, ausserhalbBetrieb := true }

/-- **Dauer:** drei und zehn Tage genügen, zwei und elf nicht; zweimal im Jahr genügt, dreimal nicht. -/
example : messeImSinnDesAbs1 beispielMesse = .ja
    ∧ publikumsmesse { beispielMesse with dauerTage := 3 } = .ja
    ∧ publikumsmesse { beispielMesse with dauerTage := 10 } = .ja
    ∧ publikumsmesse { beispielMesse with dauerTage := 2 } = .nein
    ∧ publikumsmesse { beispielMesse with dauerTage := 11 } = .nein
    ∧ publikumsmesse { beispielMesse with malImJahr := 2 } = .ja
    ∧ publikumsmesse { beispielMesse with malImJahr := 3 } = .nein
    ∧ publikumsmesse { beispielMesse with malImJahr := 0 } = .offen
    ∧ messeImSinnDesAbs1 { beispielMesse with malImJahr := 0 } = .offen
    ∧ messeImSinnDesAbs1 { beispielMesse with dauerTage := 0, einmalOderUnregelmaessig := true, informationUeberwiegt := .ja } = .offen
    ∧ publikumsmesse { beispielMesse with vertriebAnAlle := false } = .nein := by decide

/-- **Abs 4 ist notwendig:** In der eigenen Betriebsstätte oder selbst organisierbar ist sie keine Messe. -/
example : messeImSinnDesAbs1 { beispielMesse with ausserhalbBetrieb := false } = .nein
    ∧ messeImSinnDesAbs1 { beispielMesse with nichtSelbstOrganisierbar := .nein } = .nein
    ∧ messeImSinnDesAbs1 { beispielMesse with nichtSelbstOrganisierbar := .offen } = .offen := by decide

/-- **Die zwei Lesarten des Abs 3:** Eine einmalige Verkaufsschau, bei der der Vertrieb überwiegt, ist nach Lesart A
    messeähnlich und nach Lesart B nicht: `offen`. Überwiegt die Information, stimmen beide: `ja`. -/
theorem messeaehnlich_lesarten :
    let v := { beispielMesse with einmalOderUnregelmaessig := true, informationUeberwiegt := .nein }
    messeaehnlichA v = .ja ∧ messeaehnlichB v = .nein ∧ messeaehnlich v = .offen
      ∧ messeaehnlich { v with informationUeberwiegt := .ja } = .ja := by decide

/-- Messe am Samstag, 20. Juni 2026 (Sommerzeit): bis 19.00 Uhr `ja`, danach, am Montag und ohne Messe nach Z 4
    `nein`; vor Juni 2012 `offen`. -/
example : messeAusnahme beispielMesse true ⟨2026, 6, 20⟩ (Uhrzeit.um 19 0) = .ja
    ∧ messeAusnahme beispielMesse true ⟨2026, 6, 20⟩ (Uhrzeit.um 19 1) = .nein
    ∧ messeAusnahme beispielMesse true ⟨2026, 6, 22⟩ (Uhrzeit.um 12 0) = .nein
    ∧ messeAusnahme { beispielMesse with ausserhalbBetrieb := false } true ⟨2026, 6, 20⟩ (Uhrzeit.um 19 0) = .nein
    ∧ messeAusnahme beispielMesse true ⟨2026, 6, 20⟩ (Uhrzeit.um 3 0) = .offen
    ∧ messeAusnahme beispielMesse true ⟨2011, 6, 18⟩ (Uhrzeit.um 19 0) = .offen := by
  decide +kernel

/-- **§ 10:** Am Sonntag, 20. Dezember 2026, darf im Sportgeschäft eines Wintersportorts um 12 Uhr beschäftigt werden,
    soweit das Arbeitsruhegesetz eingehalten ist; in einem sonstigen Geschäft nicht; für den Montag sagt § 10 nichts. -/
example : beschaeftigungSonntag { SbgOeffnV.beispielLaden with ort := .wintersportSport, winterListe := true }
      ⟨2026, 12, 20⟩ (Uhrzeit.um 12 0) .ja = .ja
    ∧ beschaeftigungSonntag { SbgOeffnV.beispielLaden with ort := .wintersportSport, winterListe := true }
      ⟨2026, 12, 20⟩ (Uhrzeit.um 12 0) .nein = .nein
    ∧ beschaeftigungSonntag SbgOeffnV.beispielLaden ⟨2026, 12, 20⟩ (Uhrzeit.um 12 0) .ja = .nein
    ∧ beschaeftigungSonntag { SbgOeffnV.beispielLaden with ort := .wintersportSport, winterListe := true }
      ⟨2026, 12, 21⟩ (Uhrzeit.um 12 0) .ja = .offen := by decide +kernel

/-- § 12: Offenhalten nach der GewO, § 10 nach § 27 ARG; vor 2008 `none`. -/
example : strafnorm ⟨2026, 12, 20⟩ .offenhalten = some .gewO
    ∧ strafnorm ⟨2026, 12, 20⟩ .beschaeftigung = some .arg27
    ∧ strafnorm ⟨2007, 12, 30⟩ .offenhalten = none := by decide +kernel

end AustrianLawLean.SbgOeffnV.Ergaenzung
