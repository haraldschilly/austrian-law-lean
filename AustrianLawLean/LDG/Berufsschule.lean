import AustrianLawLean.LDG.Lehrverpflichtung

/-!
# Landeslehrer an Berufsschulen: Lehrverpflichtung, Minderungen und Leitung (§§ 52, 53 LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 52 (`NOR40277182`, gültig vom 1. 9. 2026 bis 31. 8. 2029; ab 1. 9. 2029 `NOR40277202`, ohne den letzten Satz des Abs 3), § 53 (`NOR40106243`). § 53 lautet in den
Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich. **Zwei Fassungen:** Der letzte Satz des § 52 Abs 3 (Minderung der Lehrverpflichtung um bis zu ein Viertel für bestimmte
Tätigkeiten) steht nur bis 31. August 2029 im Gesetz (`LDG.Berufsschule.Fassung`); die Fassung vom 2. Jänner 2027 und vom 2. September 2027 ist die vom 9. Dezember 2026.

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`.

Zitate:
* **§ 52 Abs 1 LDG:** „Die Lehrverpflichtung der Lehrer an Berufsschulen – mit Ausnahme der Religionslehrer (§ 53 Abs. 1) – beträgt 1. für den Unterricht in Gegenständen der Fachgruppe I
  (allgemeinbildender und betriebswirtschaftlicher Unterricht) 23 Wochenstunden“; „2. für den Unterricht in Gegenständen der Fachgruppe II“ „23 Wochenstunden, 3. für den Unterricht in Gegenständen der
  Fachgruppe III (praktischer Unterricht) 24,25 Wochenstunden.“
* **§ 52 Abs 3 LDG (Z 1, Einleitung und Sätze):** „Die Lehrverpflichtung nach Abs. 1 vermindert sich mit der Maßgabe, daß die Gesamtminderung nicht mehr als vier Wochenstunden beträgt, 1. für den Unterricht
  in Gegenständen der Fachgruppe I, in denen lehrplanmäßig Schularbeiten vorgeschrieben sind, um eine Wochenstunde; würden sich dabei mehr als vier Anspruchsberechtigungen ergeben, um zwei Wochenstunden der
  Lehrverpflichtung von 23 Wochenstunden“. „Darüber hinaus vermindert sich die Lehrverpflichtung der Lehrer an lehrgangsmäßigen Berufsschulen um 0,25 Wochenstunden der Lehrverpflichtung von 23 Wochenstunden.“
* **§ 52 Abs 3 letzter Satz LDG (nur bis 31. 8. 2029):** „Das landesgesetzlich zuständige Organ kann für die Wahrnehmung von Tätigkeiten im Rahmen der Verbesserung der Eingliederung von benachteiligten
  Personen mit persönlichen Vermittlungshindernissen in das Berufsleben (§ 8b Abs. 1 und 2 des Berufsausbildungsgesetzes, BGBl. Nr. 142/1969) und im Rahmen von Projekten der Qualitätssicherung die
  Lehrverpflichtung um bis zu einem Viertel der Lehrverpflichtung vermindern.“
* **§ 52 Abs 4 LDG:** „Darüber hinaus vermindert sich die Lehrverpflichtung je Schule für die Verwaltung der Unterrichtsmittel, die Betreuung und die Unterstützung der Lehrer und die Führung einer
  Fachbibliothek für den Unterricht an Berufsschulen, bei dem lehrplangemäß EDV-Anlagen eingesetzt werden, 1. bis zu 10 jeweils mit einer Zentraleinheit ausgestatteten EDV-Anlagen einschließlich
  Peripheriegeräte um 2 Wochenstunden 2. von 11 bis 25 solcher Anlagen um 2,5 Wochenstunden 3. ab 26 solcher Anlagen um 3 Wochenstunden der Lehrverpflichtung von 23 Wochenstunden.“
* **§ 52 Abs 4 zweiter Satz LDG:** „Darüber hinaus vermindert sich die Lehrverpflichtung für Klassen, an denen lehrplanmäßig der Einsatz von EDV-Anlagen vorgesehen ist und tatsächlich erfolgt, 1. bis zu 10
  Klassen um 0,5 Wochenstunden 2. von 11 bis 20 Klassen um 1 Wochenstunde 3. ab 21 Klassen um 1,5 Wochenstunden der Lehrverpflichtung von 23 Wochenstunden.“
* **§ 52 Abs 6 LDG:** „Abs. 4 ist nicht anzuwenden, wenn zur Erfüllung dieser Aufgaben ein Verwaltungsbediensteter bestellt ist.“
* **§ 52 Abs 10 LDG:** „Die Lehrverpflichtung der Leiter von Berufsschulen beträgt 23 Wochenstunden. Sie vermindert sich für je 28 Schüler, soweit es sich aber um Schüler mit Werkstättenunterricht oder
  Laboratoriumsunterricht an Berufsschulen handelt, für je 20 Schüler um eine Wochenstunde.“
* **§ 52 Abs 11 LDG:** „Ergeben sich nach der Berechnung nach Abs. 10 mehr als 29 Abzugsstunden, so ist eine Stellvertretung der Schulleitung zu bestellen, deren Lehrverpflichtung 23 Wochenstunden beträgt. Die
  Lehrverpflichtung vermindert sich höchstens um so viele Wochenstunden, als die Anzahl der gemäß Abs. 10 errechneten Abzugsstunden der Schulleitung 23 übersteigt. Die Schulleitung kann zusätzlich zur
  Stellvertretung eine weitere, ab 46 Abzugsstunden nach der Berechnung gemäß Abs. 10 zusätzlich zur Stellvertretung bis zu drei weitere Landeslehrpersonen mit der verwaltungsmäßigen Unterstützung der
  Schulleitung betrauen.“
* **§ 52 Abs 12 Satz 1 LDG:** „Bei Anwendung der Abs. 10 und 11 ist jeweils von der Schülerzahl an dem dem Beginn des Schuljahres vorangegangenen 31. Dezember auszugehen.“
* **§ 52 Abs 13 LDG:** „Soweit es erhöhte Verwaltungsaufgaben der Schule erfordern, kann die Dienstbehörde anordnen, daß Leiter von Berufsschulen, deren Lehrverpflichtung gemäß Abs. 10 weniger als zwölf
  Wochenstunden beträgt, von der regelmäßigen Unterrichtserteilung freigestellt werden“.
* **§ 52 Abs 17 LDG:** „Die Leitung einer mehrtägigen Schulveranstaltung mit einer mindestens viertägigen Dauer und Nächtigung ist dem Unterricht von einer Wochenstunde der Lehrverpflichtung von 23
  Wochenstunden für den Monat, in dem die jeweilige Schulveranstaltung endet, gleichzuhalten.“
* **§ 52 Abs 18 LDG:** „Unterrichtet ein Berufsschullehrer an mehreren Schulen oder in mehreren Unterrichtsgegenständen, für die das Ausmaß der Lehrverpflichtung verschieden ist, so ist das zur Erfüllung der
  Lehrverpflichtung erforderliche Ausmaß seiner Beschäftigung in folgender Weise zu ermitteln: Zu der Zahl der Wochenstunden, für welche die zeitlich geringere Lehrverpflichtung gilt, sind die im Verhältnis
  der geringeren zur höheren Lehrverpflichtung umgerechneten Wochenstunden, für welche die zeitlich höhere Lehrverpflichtung gilt, zuzuzählen, bis das Ausmaß der geringeren Lehrverpflichtung erreicht ist.“
* **§ 53 Abs 1 und 2 LDG:** „Die Lehrverpflichtung der Religionslehrer an Berufsschulen beträgt 22 Wochenstunden. (2) Das Ausmaß der Lehrverpflichtung der Lehrer für sonstige einzelne Gegenstände an
  Berufsschulen richtet sich nach § 52. Sofern eine solche Lehrverpflichtung mehr als 23 Wochenstunden beträgt, gilt ein Lehrer für einzelne Gegenstände jedoch als vollbeschäftigt, wenn er mit mindestens 23
  Wochenstunden in Verwendung steht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §52" --gericht Vwgh --text` (11 Treffer, die ersten zehn gelesen); zu § 53 ergab die Abfrage `"LDG 1984 §53"` keinen Treffer (0).
* **VwGH 2003/12/0066 (ECLI:AT:VWGH:2004:2003120066.X02):** „Eine Stellvertretung setzt nämlich nach § 52 Abs. 8 LDG 1984 voraus, dass der normalen Lehrverpflichtung von 23 Wochenstunden im Hinblick auf die Schülerzahl
  mehr als (fiktive) 29 Absetzstunden gegenüberstehen.“ Der Rechtssatz zitiert die Rechtslage von 2004 (damals Abs 8, heute Abs 11 mit demselben Inhalt); das Modell nimmt die Zahl 29 aus dem heutigen Text
  (`LDG.Berufsschule.stellvertretungNoetig`). Daraus folgt dort weiter: „dass das LDG 1984 einen Überhang an (fiktiven) Lehrverpflichtungsstunden kennt, für den keine Mehrdienstleistungsvergütung zusteht“.
* **VwGH 2006/12/0054 (ECLI:AT:VWGH:2006:2006120054.X03):** „Ein Berufsschullehrer hat gemäß § 52 Abs. 20 LDG 1984 in Verbindung mit § 43 Abs. 4 LDG 1984 erforderlichenfalls auch Unterricht in
  Unterrichtsgegenständen zu erteilen, für die er nicht lehrbefähigt ist.“ Heute steht der Verweis in Abs 19; die Verpflichtung ist im Modell nicht abgebildet (keine Zahl).

## Befunde

* **Lehrverpflichtung (`lehrverpflichtung_werte`):** 23 Wochenstunden in Fachgruppe I und II, 24,25 in Fachgruppe III, 22 für Religionslehrer; Lehrer für sonstige einzelne Gegenstände gelten bei mehr als 23 Wochenstunden mit
  mindestens 23 als vollbeschäftigt (`vollbeschaeftigt53`).
* **Mischverwendung (`mischverwendung_grenze`):** Wer 11 Wochenstunden in Fachgruppe I und x Wochenstunden in Fachgruppe III unterrichtet, erfüllt seine Lehrverpflichtung ab 12,66 Wochenstunden in Fachgruppe III, bei
  12,65 fehlt noch ein Hundertstel.
* **Minderungen (`minderung_schularbeiten_stufen`, `edv_stufen`):** Je Fachgruppe 1 Wochenstunde bei 1 bis 4 Anspruchsberechtigungen, 2 bei mehr als vier; gesamt höchstens vier; EDV-Anlagen bis 10: 2, 11 bis 25: 2,5, ab 26:
  3 Wochenstunden; EDV-Klassen bis 10: 0,5, 11 bis 20: 1, ab 21: 1,5; nichts, wenn ein Verwaltungsbediensteter bestellt ist.
* **Leiter (`leiter_abzug_grenzen`, `stellvertretung_grenzen`):** Je 28 Schüler (Werkstätten und Labor je 20) eine Wochenstunde Abzug; über 29 Abzugsstunden ist eine Stellvertretung zu bestellen; die Stellvertretung kann
  höchstens um die Abzugsstunden über 23 vermindert werden, ab 46 Abzugsstunden auf 0.
* **Zwei Fassungen (`viertel_fassungen`):** Bis 31. 8. 2029 kann das landesgesetzlich zuständige Organ die Lehrverpflichtung für bestimmte Tätigkeiten um bis zu ein Viertel vermindern (bei 23 Wochenstunden um bis zu 5,75),
  ab 1. 9. 2029 nicht mehr.

**Annahmen und Lesarten:**
* Rechnet in Hundertstel Wochenstunden (24,25 Wochenstunden: 2425), damit die Bruchteile exakt bleiben.
* Abs 3 Z 1 und 2: Die Zahl der „Anspruchsberechtigungen“ ist im Gesetz nicht erklärt; das Modell nimmt sie als Angabe des Aufrufers je Fachgruppe und mindert um 1 (bei 1 bis 4) beziehungsweise 2 (bei mehr als vier) Wochenstunden je
  Fachgruppe; die Gesamtminderung ist höchstens vier. Ob die „eine Wochenstunde“ je Anspruchsberechtigung oder insgesamt gemeint ist, sagt der Text nicht. **Lesart, Issue-Kandidat.**
* „Für je 28 Schüler“ (Abs 10): Das Modell zählt volle Gruppen (Abrundung); der Text sagt nicht, ob angefangene Gruppen zählen. **Lesart, Issue-Kandidat.** Die Schülerzahlen der Werkstätten- und Laboratoriumsschüler werden getrennt geführt.
* „eine weitere, ab 46 Abzugsstunden […] bis zu drei weitere Landeslehrpersonen“ (Abs 11 Satz 3): Das Modell nimmt als höchste Zahl weiterer Personen 1 bei 30 bis 45 Abzugsstunden und 3 ab 46, jeweils zusätzlich zur Stellvertretung. **Lesart.**
* Abs 18 (Mischverwendung) verlangt eine Umrechnung im Verhältnis der Lehrverpflichtungen; das Modell prüft das ohne Rundung mit ganzzahligen Hundertstel-Wochenstunden (`erfuellt`). Die Schwelle 12,66 ergibt sich aus dieser Auflösung der Eingabe
  (exakt 12,6522 …); der Text nennt keine Rundung. **Lesart.**
* Der Stichtag der Schülerzahl (Abs 12) ist der 31. Dezember vor dem Schuljahresbeginn (Kalenderjahr des Schuljahresbeginns minus 1).
* Abs 17: Eine Wochenstunde für den Monat, in dem die Schulveranstaltung endet; die Berechnung in Monaten (nicht in Tagen).

## Nicht modelliert

* § 52 Abs 19 (Unterricht in nicht lehrbefähigten Gegenständen nach § 43 Abs 4) und § 53 Abs 3 sind nicht abgebildet; Abs 2 (aufgehoben durch BGBl. I Nr. 123/1998) und Abs 16 (aufgehoben durch BGBl. I Nr. 52/2009) sind aufgehoben.
* Die Verteilung der Minderungen bei mehreren Lehrern mit Kustodiat (Abs 5), bei gemeinsam benutzten EDV-Anlagen (Abs 7), die gleichmäßige Beschäftigung und die Jahresstunden (Abs 8), Praxisschullehrer (Abs 9, § 53 Abs 3),
  die Freistellung (Abs 3a, 13), Schülerheime (Abs 14), die Geltung für ernannte Leitung (Abs 15) und die Vergütung nach § 61 GehG (Abs 20), Mehrdienst.
* Das Ermessen der Organe (Viertel-Minderung: Ob und in welchem Ausmaß, ist Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Berufsschule

open Grundlagen
open Grundlagen.Datum

/-! ## Lehrverpflichtung (§§ 52, 53 LDG) -/

/-- Die Gruppen der Berufsschullehrer für die Lehrverpflichtung. -/
inductive Gruppe where
  /-- § 52 Abs 1 Z 1: Fachgruppe I (allgemeinbildender und betriebswirtschaftlicher Unterricht). -/
  | fachgruppeI
  /-- § 52 Abs 1 Z 2: Fachgruppe II (fachtheoretischer Unterricht). -/
  | fachgruppeII
  /-- § 52 Abs 1 Z 3: Fachgruppe III (praktischer Unterricht). -/
  | fachgruppeIII
  /-- § 53 Abs 1: Religionslehrer. -/
  | religion
  deriving DecidableEq, Repr

/-- Die Lehrverpflichtung in Hundertstel Wochenstunden (23 Wochenstunden: 2300). -/
def lehrverpflichtung : Gruppe → Nat
  | .fachgruppeI => 2300
  | .fachgruppeII => 2300
  | .fachgruppeIII => 2425
  | .religion => 2200

/-- Befund: Die Werte des Gesetzes: 23, 23, 24,25 und 22 Wochenstunden. -/
theorem lehrverpflichtung_werte :
    lehrverpflichtung .fachgruppeI = 2300 ∧ lehrverpflichtung .fachgruppeII = 2300 ∧
    lehrverpflichtung .fachgruppeIII = 2425 ∧ lehrverpflichtung .religion = 2200 := by
  decide

/-- § 53 Abs 2: Ein Lehrer für einzelne Gegenstände gilt als vollbeschäftigt, wenn er mit mindestens der Lehrverpflichtung in Verwendung steht, höchstens aber mit 23 Wochenstunden verlangt wird, wenn sie darüber liegt.
    `verwendung` in Hundertstel Wochenstunden, `lv` die Lehrverpflichtung nach § 52. -/
def vollbeschaeftigt53 (lv verwendung : Nat) : Bool := decide (min lv 2300 ≤ verwendung)

/-- Grenzen: Bei 24,25 Wochenstunden (Fachgruppe III) gilt als vollbeschäftigt, wer mit 23 Wochenstunden in Verwendung steht; mit 22,99 nicht; bei 23 Wochenstunden Lehrverpflichtung braucht er 23. -/
theorem vollbeschaeftigt_grenzen :
    vollbeschaeftigt53 2425 2300 = true ∧ vollbeschaeftigt53 2425 2299 = false ∧
    vollbeschaeftigt53 2300 2300 = true ∧ vollbeschaeftigt53 2300 2299 = false ∧ vollbeschaeftigt53 2200 2200 = true := by
  decide

/-- § 52 Abs 18: Erfüllt ein Berufsschullehrer mit `hLow` Hundertstel Wochenstunden bei der geringeren Lehrverpflichtung `lvLow` und `hHigh` bei der höheren `lvHigh` seine Lehrverpflichtung? Die Stunden der höheren
    Lehrverpflichtung werden im Verhältnis `lvLow / lvHigh` umgerechnet und zu den anderen gezählt, bis `lvLow` erreicht ist: `hLow + hHigh * lvLow / lvHigh ≥ lvLow`, ohne Division geschrieben. -/
def erfuellt (lvLow lvHigh hLow hHigh : Nat) : Bool := decide (lvLow * lvHigh ≤ hLow * lvHigh + hHigh * lvLow)

/-- Grenze der Mischverwendung (Fachgruppe I mit 23 und III mit 24,25 Wochenstunden): Bei 11 Wochenstunden Fachgruppe I genügen 12,66 Wochenstunden Fachgruppe III, 12,65 nicht. -/
theorem mischverwendung_grenze :
    erfuellt 2300 2425 1100 1266 = true ∧ erfuellt 2300 2425 1100 1265 = false ∧
    erfuellt 2300 2425 2300 0 = true ∧ erfuellt 2300 2425 0 2425 = true ∧ erfuellt 2300 2425 0 2424 = false := by
  decide

/-- Befund: Wer nur in der Gruppe mit der höheren Lehrverpflichtung unterrichtet, erfüllt sie genau mit dieser höheren Lehrverpflichtung. -/
theorem nur_hoehere (lvLow lvHigh h : Nat) (hlv : 0 < lvLow) :
    erfuellt lvLow lvHigh 0 h = true ↔ lvHigh ≤ h := by
  unfold erfuellt
  simp only [decide_eq_true_eq, Nat.zero_mul, Nat.zero_add]
  constructor
  · intro hh
    rw [Nat.mul_comm h lvLow] at hh
    exact Nat.le_of_mul_le_mul_left hh hlv
  · intro hh
    rw [Nat.mul_comm h lvLow]
    exact Nat.mul_le_mul_left lvLow hh

/-! ## Minderungen (§ 52 Abs 3 und 4 LDG) -/

/-- Welche Fassung des § 52 gilt am Stichtag? `none` vor dem 1. 9. 2026 (frühere Fassung, nicht modelliert). -/
inductive Fassung where
  /-- Vom 1. 9. 2026 bis 31. 8. 2029: mit dem letzten Satz des Abs 3 (`NOR40277182`). -/
  | mitViertel
  /-- Ab 1. 9. 2029: ohne den letzten Satz des Abs 3 (`NOR40277202`). -/
  | ohneViertel
  deriving DecidableEq, Repr

/-- Die Fassung am `stichtag`. -/
def fassungAm (stichtag : Datum) : Option Fassung :=
  if lt stichtag ⟨2026, 9, 1⟩ then none
  else if lt stichtag ⟨2029, 9, 1⟩ then some .mitViertel
  else some .ohneViertel

/-- Grenzen der Fassungen: 31. 8. 2026 nicht modelliert, 1. 9. 2026 und 31. 8. 2029 mit Viertel, 1. 9. 2029 ohne. -/
theorem fassungen_grenzen :
    fassungAm ⟨2026, 8, 31⟩ = none ∧ fassungAm ⟨2026, 9, 1⟩ = some .mitViertel ∧
    fassungAm ⟨2029, 8, 31⟩ = some .mitViertel ∧ fassungAm ⟨2029, 9, 1⟩ = some .ohneViertel := by
  decide

/-- § 52 Abs 3 letzter Satz (nur Fassung bis 31. 8. 2029): Die Lehrverpflichtung `lv` (Hundertstel Wochenstunden) kann um höchstens ein Viertel vermindert werden. Ob und wie weit, entscheidet das Organ (Ermessen). -/
def hoechstminderungViertel (f : Fassung) (lv : Nat) : Nat :=
  match f with
  | .mitViertel => lv / 4
  | .ohneViertel => 0

/-- Befund (zwei Fassungen): Bis 31. 8. 2029 sind bei 23 Wochenstunden bis zu 5,75 Wochenstunden (575 Hundertstel) möglich, bei 24,25 Wochenstunden 6,06 (606; abgerundet); ab 1. 9. 2029 keine. -/
theorem viertel_fassungen :
    hoechstminderungViertel .mitViertel 2300 = 575 ∧ hoechstminderungViertel .mitViertel 2425 = 606 ∧
    hoechstminderungViertel .ohneViertel 2300 = 0 := by
  decide

/-- § 52 Abs 3 Z 1 und 2: Die Minderung je Fachgruppe in Hundertstel Wochenstunden bei `n` Anspruchsberechtigungen: keine bei 0, eine Wochenstunde bei 1 bis 4, zwei bei mehr als vier. -/
def minderungSchularbeiten (n : Nat) : Nat := if n = 0 then 0 else if n ≤ 4 then 100 else 200

/-- § 52 Abs 3: Die Gesamtminderung für Fachgruppe I und II (`nI`, `nII` Anspruchsberechtigungen), höchstens vier Wochenstunden; dazu 0,25 Wochenstunden an lehrgangsmäßigen Berufsschulen. -/
def gesamtminderung (nI nII : Nat) (lehrgangsmaessig : Bool) : Nat :=
  min 400 (minderungSchularbeiten nI + minderungSchularbeiten nII) + (if lehrgangsmaessig then 25 else 0)

/-- Befund (Stufen an den Grenzen): 0 Anspruchsberechtigungen 0, 1 und 4 je eine Wochenstunde, 5 zwei; beide Fachgruppen mit fünf: 4 Wochenstunden (die Obergrenze); an lehrgangsmäßigen Berufsschulen zusätzlich 0,25. -/
theorem minderung_schularbeiten_stufen :
    minderungSchularbeiten 0 = 0 ∧ minderungSchularbeiten 1 = 100 ∧ minderungSchularbeiten 4 = 100 ∧ minderungSchularbeiten 5 = 200 ∧
    gesamtminderung 5 5 false = 400 ∧ gesamtminderung 1 4 false = 200 ∧ gesamtminderung 5 0 true = 225 := by
  decide

/-- § 52 Abs 4 Satz 1: Die Minderung für die Verwaltung der EDV-Anlagen je Schule in Hundertstel Wochenstunden: bis 10 Anlagen 2, von 11 bis 25 2,5, ab 26 3; ohne Anlagen keine. -/
def minderungEdvAnlagen (anlagen : Nat) : Nat :=
  if anlagen = 0 then 0 else if anlagen ≤ 10 then 200 else if anlagen ≤ 25 then 250 else 300

/-- § 52 Abs 4 Satz 2: Die Minderung für Klassen mit EDV-Einsatz: bis 10 Klassen 0,5, von 11 bis 20 eine Wochenstunde, ab 21 1,5; ohne Klassen keine. -/
def minderungEdvKlassen (klassen : Nat) : Nat :=
  if klassen = 0 then 0 else if klassen ≤ 10 then 50 else if klassen ≤ 20 then 100 else 150

/-- § 52 Abs 4 und 6: Die Gesamtminderung für EDV je Schule; nichts, wenn zur Erfüllung der Aufgaben ein Verwaltungsbediensteter bestellt ist (Abs 6). -/
def minderungEdv (anlagen klassen : Nat) (verwaltungsbediensteter : Bool) : Nat :=
  if verwaltungsbediensteter then 0 else minderungEdvAnlagen anlagen + minderungEdvKlassen klassen

/-- Befund (Stufen an den Grenzen): Anlagen 10 → 2, 11 → 2,5, 25 → 2,5, 26 → 3; Klassen 10 → 0,5, 11 → 1, 20 → 1, 21 → 1,5; mit Verwaltungsbedienstetem 0; zusammen 26 Anlagen und 21 Klassen 4,5 Wochenstunden. -/
theorem edv_stufen :
    minderungEdvAnlagen 10 = 200 ∧ minderungEdvAnlagen 11 = 250 ∧ minderungEdvAnlagen 25 = 250 ∧ minderungEdvAnlagen 26 = 300 ∧
    minderungEdvKlassen 10 = 50 ∧ minderungEdvKlassen 11 = 100 ∧ minderungEdvKlassen 20 = 100 ∧ minderungEdvKlassen 21 = 150 ∧
    minderungEdv 26 21 false = 450 ∧ minderungEdv 26 21 true = 0 ∧ minderungEdv 0 0 false = 0 := by
  decide

/-! ## Leiter und Stellvertretung (§ 52 Abs 10 bis 13 und 17 LDG) -/

/-- § 52 Abs 10: Die Abzugsstunden der Schulleitung: eine Wochenstunde je volle 28 Schüler, je volle 20 Schüler mit Werkstätten- oder Laboratoriumsunterricht (Lesart: volle Gruppen). -/
def abzugsstunden (schueler werkstaettenSchueler : Nat) : Nat := schueler / 28 + werkstaettenSchueler / 20

/-- Befund: Die Abzugsstunden an den Grenzen: 27 Schüler 0, 28 Schüler 1; 19 Werkstättenschüler 0, 20 Werkstättenschüler 1; 56 und 40 zusammen 4. -/
theorem leiter_abzug_grenzen :
    abzugsstunden 27 0 = 0 ∧ abzugsstunden 28 0 = 1 ∧ abzugsstunden 0 19 = 0 ∧ abzugsstunden 0 20 = 1 ∧ abzugsstunden 56 40 = 4 := by
  decide

/-- Der Stichtag der Schülerzahl (Abs 12): der 31. Dezember vor dem Beginn des Schuljahres, das im Kalenderjahr `schuljahr` beginnt. -/
def schuelerStichtag (schuljahr : Nat) : Datum := ⟨schuljahr - 1, 12, 31⟩

/-- Beispiel: Für das Schuljahr 2026/27 zählt die Schülerzahl vom 31. 12. 2025. -/
example : schuelerStichtag 2026 = ⟨2025, 12, 31⟩ := by decide

/-- § 52 Abs 10 und 11: Die Lehrverpflichtung der Schulleitung in Wochenstunden: 23 weniger die Abzugsstunden, nicht unter 0. -/
def leiterLehrverpflichtung (abzug : Nat) : Nat := 23 - min abzug 23

/-- Abs 11 Satz 1: Eine Stellvertretung ist zu bestellen, wenn mehr als 29 Abzugsstunden anfallen. -/
def stellvertretungNoetig (abzug : Nat) : Bool := decide (29 < abzug)

/-- Abs 11 Satz 2: Die Lehrverpflichtung der Stellvertretung (23 Wochenstunden) kann höchstens um so viele Wochenstunden vermindert werden, als die Abzugsstunden 23 übersteigen; die kleinste mögliche
    Lehrverpflichtung der Stellvertretung in Wochenstunden. -/
def stellvertretungMinimum (abzug : Nat) : Nat := 23 - min (abzug - 23) 23

/-- Abs 11 Satz 3 (Lesart): Die Höchstzahl weiterer Landeslehrpersonen für die verwaltungsmäßige Unterstützung: keine bis 29 Abzugsstunden, eine von 30 bis 45, bis zu drei ab 46. -/
def weitereUnterstuetzung (abzug : Nat) : Nat := if abzug ≤ 29 then 0 else if abzug < 46 then 1 else 3

/-- Befund: Die Grenzen an 29/30 und 45/46 Abzugsstunden: 29 Abzugsstunden: keine Stellvertretung, Leiter 0 Wochenstunden Unterricht; 30: Stellvertretung mit mindestens 16 Wochenstunden; 46: Stellvertretung auf 0 vermindert
    und bis zu drei weitere Personen; 60 Abzugsstunden: Minimum bleibt 0. -/
theorem stellvertretung_grenzen :
    stellvertretungNoetig 29 = false ∧ stellvertretungNoetig 30 = true ∧
    leiterLehrverpflichtung 22 = 1 ∧ leiterLehrverpflichtung 23 = 0 ∧ leiterLehrverpflichtung 29 = 0 ∧
    stellvertretungMinimum 30 = 16 ∧ stellvertretungMinimum 46 = 0 ∧ stellvertretungMinimum 60 = 0 ∧
    weitereUnterstuetzung 29 = 0 ∧ weitereUnterstuetzung 30 = 1 ∧ weitereUnterstuetzung 45 = 1 ∧ weitereUnterstuetzung 46 = 3 := by
  decide

/-- Befund: Die kleinste Lehrverpflichtung der Stellvertretung liegt nie über 23 Wochenstunden (der Verpflichtung selbst), und die Leitung ist ab 23 Abzugsstunden von der Unterrichtsverpflichtung ganz befreit. -/
theorem stellvertretung_minimum_hoechstens_23 (abzug : Nat) :
    stellvertretungMinimum abzug ≤ 23 ∧ (23 ≤ abzug → leiterLehrverpflichtung abzug = 0) := by
  unfold stellvertretungMinimum leiterLehrverpflichtung
  omega

/-- § 52 Abs 13: Kann die Dienstbehörde einen Leiter bei erhöhten Verwaltungsaufgaben von der regelmäßigen Unterrichtserteilung freistellen? Nur wenn seine Lehrverpflichtung nach Abs 10 weniger als zwölf Wochenstunden beträgt
    (Ermessen: `erhoehteVerwaltungsaufgaben` ist Wertung). -/
def freistellungMoeglich (abzug : Nat) (erhoehteVerwaltungsaufgaben : Bool) : Bool :=
  erhoehteVerwaltungsaufgaben && decide (leiterLehrverpflichtung abzug < 12)

/-- Grenze: Bei 12 Abzugsstunden (Lehrverpflichtung 11) möglich, bei 11 (Lehrverpflichtung 12) nicht; ohne erhöhte Verwaltungsaufgaben nie. -/
theorem freistellung_grenze :
    freistellungMoeglich 12 true = true ∧ freistellungMoeglich 11 true = false ∧ freistellungMoeglich 12 false = false := by
  decide

/-- Abs 17: Die Wochenstunden, die eine Schulveranstaltung dem Unterricht gleichgehalten werden: eine Wochenstunde für den Monat des Endes, wenn sie mindestens vier Tage dauert und mit Nächtigung verbunden ist; sonst keine. -/
def schulveranstaltungGleichgehalten (tage : Nat) (naechtigung : Bool) : Nat := if 4 ≤ tage && naechtigung then 1 else 0

/-- Grenzen: Vier Tage mit Nächtigung zählen eine Wochenstunde, drei Tage nicht, vier Tage ohne Nächtigung nicht. -/
theorem schulveranstaltung_grenzen :
    schulveranstaltungGleichgehalten 4 true = 1 ∧ schulveranstaltungGleichgehalten 3 true = 0 ∧ schulveranstaltungGleichgehalten 4 false = 0 := by
  decide

end AustrianLawLean.LDG.Berufsschule
