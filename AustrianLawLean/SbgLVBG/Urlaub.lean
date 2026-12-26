import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Erholungsurlaub und Urlaubsentschädigung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, Abruf vom 26. Dezember 2026.
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. §§ 23 (`LSB40024170`), 24 (`LSB40026052`), 25
(`LSB40020223`), 27 (`LSB40023818`), 28 (`LSB40014429`), 30 (`LSB40014430`), 32 (`LSB40026053`).

Zitate:
* **§ 23 Abs 2** (`LSB40024170`): „Das Urlaubsausmaß beträgt bei Vollbeschäftigung in jedem Kalenderjahr 200 Stunden. Das
  Urlaubsausmaß erhöht sich ab dem Kalenderjahr, in dem der 43. Geburtstag vor dem 1. Juli liegt, auf 240 Stunden. Liegt der
  43. Geburtstag in diesem Kalenderjahr nach dem 30. Juni, erhöht sich das Urlaubsausmaß ab dem 30. Juni um 20 Stunden und ab dem
  darauf folgenden Kalenderjahr um weitere 20 Stunden.“
* **§ 23 Abs 3**: „In dem Kalenderjahr, in dem das Dienstverhältnis als Vertragsbediensteter begründet wurde, beträgt das
  Urlaubsausmaß für jeden begonnenen Monat des Dienstverhältnisses ein Zwölftel des jährlichen Ausmaßes.“
* **§ 23 Abs 5**: „Ergeben sich bei der Ermittlung des Urlaubsausmaßes Teile von Stunden, sind diese auf die nächste halbe Stunde
  aufzurunden.“
* **§ 24 Abs 2** (`LSB40026052`): „Die Erhöhung des Urlaubsausmaßes gemäß Abs 1 beträgt 16 Stunden bzw bei einer Minderung der
  Erwerbsfähigkeit von mindestens 40 % 32 Stunden, 50 % 40 Stunden, 60 % 48 Stunden.“ **Abs 3**: „Ein blinder Vertragsbediensteter
  hat jedenfalls Anspruch auf Erhöhung des Urlaubsausmaßes um 48 Stunden.“
* **§ 27 Abs 3** (`LSB40023818`): „In den ersten sechs Monaten des Dienstverhältnisses darf der Verbrauch des Erholungsurlaubes ein
  Zwölftel des jährlichen Ausmaßes für jeden begonnenen Monat des Dienstverhältnisses nicht übersteigen.“
* **§ 28** (`LSB40014429`): „Der Anspruch auf Erholungsurlaub verfällt, wenn der Vertragsbedienstete den Erholungsurlaub nicht bis
  zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht hat.“ Bei Verhinderung aus den genannten Gründen
  „so tritt der Verfall erst mit Ablauf des folgenden Kalenderjahres ein“; nach einer Karenz „wird der Verfallstermin um den
  Zeitraum der Karenz hinausgeschoben“.
* **§ 30 Abs 1** (`LSB40014430`): „Erkrankt ein Vertragsbediensteter während eines Erholungsurlaubes, sind die auf Arbeitstage
  fallenden Tage der Erkrankung auf das Urlaubsausmaß nicht anzurechnen, wenn die Krankheit länger als drei Kalendertage gedauert
  hat und weder vorsätzlich noch grob fahrlässig herbeigeführt worden ist.“
* **§ 32 Abs 1** (`LSB40026053`): „Für bereits verfallenen Erholungsurlaub gebührt keine Urlaubsentschädigung. Der
  Vertragsbedienstete verliert den Anspruch auf Erholungsurlaub, wenn er aus seinem Verschulden entlassen wird oder er ohne
  wichtigen Grund vorzeitig austritt; der Anspruch auf Urlaubsentschädigung bleibt in diesem Fall gewahrt.“ **Abs 3**: „Wird der
  Vertragsbedienstete in ein öffentlich-rechtliches Dienstverhältnis zum Land übernommen, besteht kein Anspruch auf
  Urlaubsentschädigung.“

## Geltungsbeginn

Nach § 87 Abs 34 (LGBl. Nr. 68/2026) entfallen die §§ 28 bis 71 mit 1. 7. 2027 und die §§ 21a bis 27 treten in neuer Fassung in
Kraft; was dann gilt, ist nicht gelesen. Ansprüche nach § 23 rechnet das Modell für die Urlaubsjahre 2016 bis 2026 und nur für
Dienstverhältnisse, die ab dem 1. 1. 2015 begründet wurden: Für frühere gelten Übergangsregeln (§ 83 Abs 2, § 85 Abs 1: ein
erworbenes höheres Ausmaß bleibt gewahrt), die nicht modelliert sind. § 24 in der gelesenen Fassung gilt seit 1. 8. 2022; weil er
auf den 1. Juli abstellt, ab dem Urlaubsjahr 2023. § 32 gilt in der gelesenen Fassung seit 1. 8. 2022 (Ende des
Dienstverhältnisses ab diesem Tag). § 28 gilt seit 1. 1. 2013; für Tage nach dem 30. 6. 2027 sagt das Modell nichts, auch wenn der Urlaub aus früheren Jahren stammt.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (`ris.py judikatur ‚L-VBG §23‘`, `§28`, `§32`, Justiz, Rechtssätze; Entscheidungstexte mit den
Suchworten ‚Salzburger Landes-Vertragsbedienstetengesetz UND Urlaubsausmaß‘ und ‚… UND Urlaubsentschädigung‘): kein Treffer.

## Spannungen

### Verfall des Urlaubs auch ohne Aufforderung durch den Dienstgeber
**Art:** Unionsrecht

**Wortlaut:** § 28 L-VBG: „Der Anspruch auf Erholungsurlaub verfällt, wenn der Vertragsbedienstete den Erholungsurlaub nicht bis
zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht hat.“ (`LSB40014429`)

**Rechtsprechung:** EuGH 6. November 2018, C-684/16 (Max-Planck-Gesellschaft), ECLI:EU:C:2018:874: Art. 7 RL 2003/88 und
Art. 31 Abs. 2 der Charta stehen einer Regelung entgegen, nach der der Anspruch ohne Antrag automatisch erlischt, ohne dass
geprüft wird, ob der Arbeitgeber den Arbeitnehmer durch angemessene Aufklärung tatsächlich in die Lage versetzt hat, den
Urlaub zu nehmen.

**Modell:** Für den Mindesturlaub von vier Wochen steht der Verfall nur fest, wenn der Dienstgeber zum Verbrauch aufgefordert und
auf den Verfall hingewiesen hat (`hingewirkt = .ja`), sonst `offen` (`verfall_ohne_aufforderung_offen`). Der darüber
hinausgehende Teil verfällt nach dem Wortlaut.

## Lesarten

* **Einheit.** Gerechnet wird in halben Stunden (Abs 5 rundet auf die nächste halbe Stunde auf).
* **Begonnener Monat.** Bei Eintritt im Monat `m` sind bis zum 31. Dezember `13 - m` Monate des Dienstverhältnisses begonnen.
* **Erster Monatsblock.** Für § 27 Abs 3 ist die Zahl der begonnenen Dienstmonate eine Eingabe.
* **Karenz im Verfall.** ‚Um den Zeitraum der Karenz‘ wird in Kalendertagen gerechnet.
* **Verhinderung nach § 28.** Ob der Verbrauch aus den genannten Gründen nicht möglich war (ärztlich bescheinigt), ist eine Wertung.
* **Bemessung.** `entschaedigung` rechnet die Urlaubsentschädigung ungerundet (eine Rundungsregel nennt der Text nicht).

## Befunde

* Der Verfall des Urlaubs ist ein Jahr später, wenn der Verbrauch aus den Gründen des § 28 nicht möglich war
  (`verfall_verhindert_spaeter`).
* Verschuldete Entlassung nimmt den Urlaub, nicht die Entschädigung (`entschaedigung_bleibt_bei_entlassung`).

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* § 23 Abs 4 (Kürzung bei Karenz und ungerechtfertigter Abwesenheit), § 25 (Neuberechnung bei Änderung des Beschäftigungsausmaßes
  und aliquote Kürzung, wenn das aktive Dienstverhältnis endet), § 41a Abs 7 (Kürzung in Freistellungsjahren). `ausmass` ist das
  Ausmaß ohne diese Kürzungen.
* § 27 Abs 1, 1a und 2 (Vereinbarung, einseitiger Urlaubstag, Anrechnung nach Dienstplan), § 29 (Vorgriff), § 31 (Unterbrechung).
* § 30 Abs 2 und 4; Abs 6 für die Pflegefreistellung: ob die Schwelle von drei Tagen auch dort gilt, sagt der Text nur ‚auch‘.
* § 32 Abs 2 bei vergangenen Kalenderjahren (Dezemberbezug): der Aufrufer gibt die maßgeblichen Beträge ein.
-/

-- Modultabelle: §§ 23, 24, 27 Abs 3, 28, 30, 32 L-VBG 2000 (Urlaubsausmaß, Behinderung, Verfall, Krankheit im Urlaub, Entschädigung) | `grundausmass_alter_43`, `verfall_verhindert_spaeter`, `entschaedigung_bleibt_bei_entlassung`

namespace AustrianLawLean.SbgLVBG.Urlaub

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 23 Abs 2: Jahresausmaß bei Vollbeschäftigung in halben Stunden. `none`: Urlaubsjahr außerhalb 2016 bis 2026, Eintritt vor
2015 (§ 83 Abs 2, § 85 Abs 1) oder noch nicht eingetreten. -/
def grundausmass (urlaubsjahr : Nat) (geburt eintritt : Datum) : Option Nat :=
  if urlaubsjahr < 2016 || 2026 < urlaubsjahr || eintritt.jahr < 2015 || urlaubsjahr < eintritt.jahr then none
  else if urlaubsjahr < geburt.jahr + 43 then some 400
  else if urlaubsjahr == geburt.jahr + 43 && 6 < geburt.monat then some 440
  else some 480

/-- § 23 Abs 3 und 5: Ausmaß im Eintrittsjahr, je begonnenem Monat ein Zwölftel, auf halbe Stunden aufgerundet. -/
def eintrittsjahrAusmass (jahresausmass eintrittsMonat : Nat) : Nat :=
  (jahresausmass * (13 - eintrittsMonat) + 11) / 12

/-- § 23 Abs 2, 3 und 5: Ausmaß eines Urlaubsjahres in halben Stunden. -/
def ausmass (urlaubsjahr : Nat) (geburt eintritt : Datum) : Option Nat :=
  (grundausmass urlaubsjahr geburt eintritt).map fun a =>
    if urlaubsjahr == eintritt.jahr then eintrittsjahrAusmass a eintritt.monat else a

/-- § 24 Abs 1 Z 1 bis 4: wann die Voraussetzungen im Urlaubsjahr gegeben sind. -/
inductive Behinderungsstand where
  /-- Am 1. Juli gegeben. -/
  | amErstenJuli
  /-- Erst nach dem 1. Juli gegeben. -/
  | nachDemErstenJuli
  /-- Nicht gegeben. -/
  | nein
  deriving DecidableEq, Repr

/-- § 24 Abs 2: Erhöhung in Stunden nach dem Grad der Minderung der Erwerbsfähigkeit (`none`: kein Grad festgestellt). -/
def erhoehungStunden : Option Nat → Nat
  | none => 16
  | some g => if 60 ≤ g then 48 else if 50 ≤ g then 40 else if 40 ≤ g then 32 else 16

/-- § 24: Erhöhung in halben Stunden. `none`: vor dem Urlaubsjahr 2023, ab 2027, oder ein blinder Bediensteter, dessen
Voraussetzungen erst nach dem 1. Juli eingetreten sind (Abs 1 letzter Satz halbiert, Abs 3 sagt ‚jedenfalls‘ 48). -/
def erhoehung (urlaubsjahr : Nat) (stand : Behinderungsstand) (grad : Option Nat) (blind : Bool) : Option Nat :=
  if urlaubsjahr < 2023 || 2026 < urlaubsjahr then none
  else match stand with
    | .nein => some (if blind then 96 else 0)
    | .amErstenJuli => some (2 * if blind then 48 else erhoehungStunden grad)
    | .nachDemErstenJuli => if blind then none else some (erhoehungStunden grad)

/-- § 27 Abs 3: Ist der Verbrauch in den ersten sechs Monaten zulässig? `verbraucht` und `jahresausmass` in halben Stunden.
`none`: nach dem sechsten Monat gilt die Grenze nicht. -/
def verbrauchImAnfang (jahresausmass begonneneMonate verbraucht : Nat) : Option Bool :=
  if 6 < begonneneMonate then none else some (decide (verbraucht * 12 ≤ jahresausmass * begonneneMonate))

/-- § 28: letzter Tag, an dem der Urlaub eines Urlaubsjahres noch verbraucht werden kann, ohne Karenz. -/
def verfallStichtag (urlaubsjahr : Nat) (verhindert : Bool) : Datum :=
  ⟨urlaubsjahr + (if verhindert then 2 else 1), 12, 31⟩

/-- § 28: letzter Verbrauchstag mit Karenz (Tage) und Verhinderung. -/
def verfallEnde (urlaubsjahr karenzTage : Nat) (verhindert : Bool) : Datum :=
  Datum.plusTage (verfallStichtag urlaubsjahr verhindert) karenzTage

/-- § 28 mit EuGH C-684/16: Ist am Tag `tag` der Anspruch verfallen? `mindesturlaub`: der gefragte Teil gehört zu den ersten
vier Wochen; `hingewirkt`: der Dienstgeber hat zum Verbrauch aufgefordert und auf den Verfall hingewiesen. `offen`, solange die
Verhinderung offen ist und darüber entscheidet, oder wenn beim Mindesturlaub das Hinwirken nicht feststeht. `none`: außerhalb der Fassung (Urlaubsjahr vor 2013 oder ein Tag nach dem 30. 6. 2027). -/
def verfallen (urlaubsjahr karenzTage : Nat) (verhindert : Wertung) (mindesturlaub : Bool) (hingewirkt : Wertung) (tag : Datum) :
    Option Wertung :=
  let kurz := verfallEnde urlaubsjahr karenzTage false
  let lang := verfallEnde urlaubsjahr karenzTage true
  let ende := if verhindert = .nein then kurz else lang
  if urlaubsjahr < 2013 || Datum.lt ⟨2027, 6, 30⟩ tag then none
  else some <|
    if Datum.lt ende tag then (if !mindesturlaub then .ja else match hingewirkt with | .ja => .ja | _ => .offen)
    else if Datum.lt kurz tag && verhindert = .offen then .offen
    else .nein

/-- § 30 Abs 1, 3, 5 und 6: Werden die Krankheits- oder Unfalltage nicht auf den Urlaub angerechnet? `kalendertage` ist die Dauer,
`mitteilungUndNachweis` die Erfüllung der Pflichten des Abs 3, `erwerbUrsaechlich` die Ursache nach Abs 5. -/
def nichtAnzurechnen (kalendertage : Nat) (vorsatzOderGrob : Wertung) (mitteilungUndNachweis : Wertung)
    (erwerbUrsaechlich : Wertung) : Wertung :=
  if kalendertage ≤ 3 then .nein
  else .und vorsatzOderGrob.nicht (.und mitteilungUndNachweis erwerbUrsaechlich.nicht)

/-- § 32: wie das Dienstverhältnis endet, soweit es für die Urlaubsentschädigung darauf ankommt. -/
inductive Endart where
  /-- Entlassung aus Verschulden des Vertragsbediensteten. -/
  | verschuldeteEntlassung
  /-- Entlassung ohne Verschulden. -/
  | entlassungOhneVerschulden
  /-- Vorzeitiger Austritt ohne wichtigen Grund. -/
  | austrittOhneGrund
  /-- Übernahme in ein öffentlich-rechtliches Dienstverhältnis zum Land (Abs 3). -/
  | uebernahmeAlsBeamter
  /-- Jedes andere Ende. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 32 Abs 1 und 3: Gebührt eine Urlaubsentschädigung für einen nicht verbrauchten Urlaub? `verfallen` ist das Ergebnis von
`Urlaub.verfallen`; ist der Verfall offen, ist es auch die Entschädigung, außer sie entfällt schon aus anderem Grund.
`none`: Ende vor dem 1. 8. 2022 oder nach dem 30. 6. 2027. -/
def gebuehrtEntschaedigung (ende : Datum) (art : Endart) (offeneHalbstunden : Nat) (verfallen : Wertung) : Option Wertung :=
  if Datum.lt ende ⟨2022, 8, 1⟩ || Datum.lt ⟨2027, 6, 30⟩ ende then none
  else some (Wertung.und (.ofBool (decide (art ≠ .uebernahmeAlsBeamter) && decide (0 < offeneHalbstunden))) verfallen.nicht)

/-- § 32 Abs 2 Z 1 bis 4: Bemessungsgrundlage in Cent; die aliquoten Sonderzahlungen sind ein Sechstel des Monatsentgelts.
`monatsentgelt` ist das volle Monatsentgelt mit den nach § 42 Abs 1 zuzuzählenden Zulagen (auch jenen nach § 57). -/
def bemessung (monatsentgelt kinderzulage pauschalen : Nat) : Rat :=
  (monatsentgelt : Rat) + (monatsentgelt : Rat) / 6 + kinderzulage + pauschalen

/-- § 32 Abs 2: Entschädigung in Cent für `halbstunden` offene halbe Stunden (nach der aliquoten Kürzung des § 25 Abs 2 im
Austrittsjahr, die der Aufrufer vornimmt); je Stunde die Bemessungsgrundlage geteilt durch die
4,33fache Wochenstundenzahl. `none`: keine Wochenstunden angegeben. -/
def entschaedigung (monatsentgelt kinderzulage pauschalen wochenstunden halbstunden : Nat) : Option Rat :=
  if wochenstunden = 0 then none
  else some (bemessung monatsentgelt kinderzulage pauschalen / ((433 : Rat) / 100 * wochenstunden) * ((halbstunden : Rat) / 2))

/-- § 32 Abs 4: zurückzuerstattender Übergenuss in halben Stunden. Er entsteht nur bei Entlassung oder Austritt ohne wichtigen
Grund. -/
def uebergenuss (art : Endart) (verbraucht aliquot : Nat) : Nat :=
  match art with
  | .verschuldeteEntlassung | .entlassungOhneVerschulden | .austrittOhneGrund => verbraucht - aliquot
  | _ => 0

/-- § 23 Abs 2: 200 Stunden unter 43; 220 im Jahr eines 43. Geburtstags nach dem 30. Juni, 240 ab dem Folgejahr; 240 schon im
Jahr eines Geburtstags am 30. Juni. -/
theorem grundausmass_alter_43 :
    grundausmass 2022 ⟨1980, 7, 1⟩ ⟨2016, 1, 1⟩ = some 400 ∧ grundausmass 2023 ⟨1980, 7, 1⟩ ⟨2016, 1, 1⟩ = some 440 ∧
    grundausmass 2024 ⟨1980, 7, 1⟩ ⟨2016, 1, 1⟩ = some 480 ∧ grundausmass 2023 ⟨1980, 6, 30⟩ ⟨2016, 1, 1⟩ = some 480 := by
  decide

/-- § 23 Abs 2: Das Ausmaß liegt für alle Eingaben zwischen 200 und 240 Stunden. -/
theorem grundausmass_schranken (j : Nat) (g e : Datum) (a : Nat) (h : grundausmass j g e = some a) : 400 ≤ a ∧ a ≤ 480 := by
  unfold grundausmass at h
  split at h
  · cases h
  · split at h
    · injection h; omega
    · split at h <;> injection h <;> omega

/-- § 23 Abs 3 und 5: Eintritt im Jänner gibt das volle Ausmaß, im Dezember ein Zwölftel, aufgerundet (200 Stunden: 17 Stunden). -/
theorem eintrittsjahr_beispiele :
    eintrittsjahrAusmass 400 1 = 400 ∧ eintrittsjahrAusmass 400 12 = 34 ∧ eintrittsjahrAusmass 480 7 = 240 := by
  decide

/-- § 23 Abs 3: Für jeden Eintrittsmonat höchstens das Jahresausmaß. -/
theorem eintrittsjahr_le (a m : Nat) (h : 1 ≤ m) : eintrittsjahrAusmass a m ≤ a := by
  unfold eintrittsjahrAusmass
  have : a * (13 - m) ≤ a * 12 := Nat.mul_le_mul_left a (by omega)
  omega

/-- § 24 Abs 2 und 3: die Stufen beidseitig und der halbe Anspruch bei spätem Eintritt. -/
theorem erhoehung_stufen :
    erhoehungStunden (some 39) = 16 ∧ erhoehungStunden (some 40) = 32 ∧ erhoehungStunden (some 50) = 40 ∧
    erhoehungStunden (some 59) = 40 ∧ erhoehungStunden (some 60) = 48 ∧
    erhoehung 2025 .nachDemErstenJuli (some 50) false = some 40 ∧ erhoehung 2025 .amErstenJuli none true = some 96 ∧
    erhoehung 2025 .nein none true = some 96 := by
  decide

/-- § 27 Abs 3: Nach drei begonnenen Monaten sind 50 von 200 Stunden frei, eine halbe Stunde mehr nicht. -/
theorem verbrauch_anfang_grenze :
    verbrauchImAnfang 400 3 100 = some true ∧ verbrauchImAnfang 400 3 101 = some false ∧
    verbrauchImAnfang 400 7 400 = none := by
  decide

/-- § 28: Der Urlaub 2024 ist am 31. 12. 2025 noch da, am 1. 1. 2026 nach Aufforderung verfallen; bei Verhinderung erst 2027. -/
theorem verfall_verhindert_spaeter :
    verfallen 2024 0 .nein true .ja ⟨2025, 12, 31⟩ = some .nein ∧ verfallen 2024 0 .nein true .ja ⟨2026, 1, 1⟩ = some .ja ∧
    verfallen 2024 0 .ja true .ja ⟨2026, 12, 31⟩ = some .nein ∧ verfallen 2024 0 .ja true .ja ⟨2027, 1, 1⟩ = some .ja ∧
    verfallen 2024 0 .offen true .ja ⟨2026, 3, 1⟩ = some .offen := by
  decide +kernel

/-- § 28 mit EuGH C-684/16: Ohne feststehende Aufforderung bleibt der Verfall des Mindesturlaubs offen; der Teil über vier Wochen
verfällt nach dem Wortlaut. -/
theorem verfall_ohne_aufforderung_offen :
    verfallen 2024 0 .nein true .nein ⟨2026, 1, 2⟩ = some .offen ∧ verfallen 2024 0 .nein true .offen ⟨2026, 1, 2⟩ = some .offen ∧
    verfallen 2024 0 .nein false .nein ⟨2026, 1, 2⟩ = some .ja := by
  decide +kernel

/-- § 28 letzter Satz: 90 Tage Karenz schieben den Verfall vom 31. 12. 2025 auf den 31. 3. 2026. -/
theorem verfall_karenz_beispiel :
    verfallEnde 2024 90 false = ⟨2026, 3, 31⟩ := by
  decide +kernel

/-- § 30 Abs 1: drei Kalendertage genügen nicht, vier genügen. -/
theorem krankheit_im_urlaub_grenze :
    nichtAnzurechnen 3 .nein .ja .nein = .nein ∧ nichtAnzurechnen 4 .nein .ja .nein = .ja ∧
    nichtAnzurechnen 4 .offen .ja .nein = .offen ∧ nichtAnzurechnen 4 .offen .nein .nein = .nein := by
  decide

/-- § 32 Abs 1: Auch nach verschuldeter Entlassung bleibt die Entschädigung; Verfallenes und die Übernahme als Beamter geben
keine. Ist der Verfall offen, ist es auch die Entschädigung, bei der Übernahme nicht. -/
theorem entschaedigung_bleibt_bei_entlassung :
    gebuehrtEntschaedigung ⟨2025, 3, 31⟩ .verschuldeteEntlassung 80 .nein = some .ja ∧
    gebuehrtEntschaedigung ⟨2025, 3, 31⟩ .sonst 80 .ja = some .nein ∧
    gebuehrtEntschaedigung ⟨2025, 3, 31⟩ .sonst 80 .offen = some .offen ∧
    gebuehrtEntschaedigung ⟨2025, 3, 31⟩ .uebernahmeAlsBeamter 80 .offen = some .nein ∧
    gebuehrtEntschaedigung ⟨2022, 7, 31⟩ .sonst 80 .nein = none := by
  decide

/-- § 32 Abs 2: Bei 5 196 Euro Monatsentgelt ist die Bemessungsgrundlage 6 062 Euro; bei 40 Wochenstunden (173,2 Stunden) kostet
eine Stunde 35 Euro, fünf Stunden (10 halbe) 175 Euro. -/
theorem sbg_entschaedigung_beispiel :
    bemessung 519600 0 0 = 606200 ∧ entschaedigung 519600 0 0 40 10 = some 17500 ∧
    entschaedigung 519600 0 0 0 10 = none := by
  decide +kernel

/-- § 32 Abs 4: Zu viel verbrauchter Urlaub wird nur bei Entlassung oder grundlosem Austritt zurückerstattet. -/
theorem uebergenuss_beispiel :
    uebergenuss .austrittOhneGrund 120 100 = 20 ∧ uebergenuss .sonst 120 100 = 0 ∧
    uebergenuss .verschuldeteEntlassung 100 120 = 0 := by
  decide

/-- Beispiel zu `grundausmass_schranken`. -/
example : 400 ≤ 440 ∧ 440 ≤ 480 := grundausmass_schranken 2023 ⟨1980, 7, 1⟩ ⟨2016, 1, 1⟩ 440 (by decide)

/-- Beispiel zu `eintrittsjahr_le`: Eintritt im März. -/
example : eintrittsjahrAusmass 400 3 ≤ 400 := eintrittsjahr_le 400 3 (by decide)

/-- § 32: Grenzen der Fassung (1. August 2022 bis 30. Juni 2027); eine halbe offene Stunde genügt, ohne offene Stunden nichts. -/
theorem sbg_entschaedigung_grenzen :
    gebuehrtEntschaedigung ⟨2022, 8, 1⟩ .sonst 1 .nein = some .ja ∧ gebuehrtEntschaedigung ⟨2027, 6, 30⟩ .sonst 1 .nein = some .ja ∧
    gebuehrtEntschaedigung ⟨2027, 7, 1⟩ .sonst 1 .nein = none ∧ gebuehrtEntschaedigung ⟨2025, 3, 31⟩ .sonst 0 .nein = some .nein := by
  decide

end AustrianLawLean.SbgLVBG.Urlaub
