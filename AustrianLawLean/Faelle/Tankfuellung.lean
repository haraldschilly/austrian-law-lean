import AustrianLawLean.MinStG.Agrardiesel
import AustrianLawLean.MinStG.Steuerschuld
import AustrianLawLean.NEHG.Entlastung
import AustrianLawLean.NEHG.Inverkehrbringen
import AustrianLawLean.NEHG.Literpreis

/-!
# Fall 5.14: Die Tankfüllung im Dezember und im Jänner

## Sachverhalt

Sonja tankt am 15. Dezember 2026 an einer Tankstelle in Wien 40 Liter Diesel (mit Beimischung biogener Stoffe, 10 mg/kg Schwefel).
Ohne Steuern und CO2-Kosten würde die Füllung 32 Euro kosten (fiktiver Produktpreis samt Marge). Ihr Partner Jonas tankt am selben
Tag 40 Liter Benzin (E10) zu einem Produktpreis von 30 Euro. Am 8. Jänner 2027 tankt Sonja noch einmal 40 Liter, der Produktpreis
ist gleich. Der Diesel und das Benzin für die Dezemberfüllungen sind im Dezember 2026 aus dem Steuerlager entnommen worden, der
Diesel für die Jännerfüllung im Jänner 2027. Ihr Bruder Michael bewirtschaftet einen Bauernhof und tankt Diesel für die Traktoren.

Wie viel Mineralölsteuer, CO2-Kosten und Umsatzsteuer stecken in den Füllungen? Wer schuldet die Mineralölsteuer? Was ändert sich
im Jänner? Was gilt für Michael?

## Was der Fall zeigt

Der Fall führt durch mehrere Module: Sätze der Mineralölsteuer mit dem Mechanismus des § 64 (`MinStG.Steuersaetze`), Steuerschuld
und Schuldner (`MinStG.Steuerschuld`), CO2-Preis und Faktoren (`NEHG.Preis`), Preisaufbau mit Umsatzsteuer
(`NEHG.Literpreis`), Land- und Forstwirtschaft (`NEHG.Entlastung`, `MinStG.Agrardiesel`).

* **Sonjas Diesel im Dezember (`sonja_dezember`):** Die Mineralölsteuer für Dezember 2026 beträgt nach der
  Treibstoffpreisabfederungsverordnung 382 Euro je 1 000 l Gasöl: 15,28 Euro für 40 Liter. Dazu kommen 5,50 Euro CO2-Kosten (55 Euro
  je Tonne mal 2,5 Tonnen je 1 000 l, weniger als 2,67 wegen der Beimischung). Die Umsatzsteuer von 20 Prozent wird auf die Summe
  von 52,78 Euro berechnet: 10,55 Euro. Sonja zahlt 63,33 Euro.
* **Jonas' Benzin (`jonas_benzin`):** Die Mineralölsteuer für Benzin beträgt im Dezember 467 Euro je 1 000 l (18,68 Euro für 40 Liter),
  die CO2-Kosten 4,99 Euro (2,27 kg je Liter, mit Beimischung von mehr als 4,6 Prozent), die Umsatzsteuer 10,73 Euro; brutto 64,40 Euro.
* **Wer schuldet die Steuer? (`schuldner_im_fall`):** Weder Sonja noch Jonas: Bei Diesel und Benzin aus dem Steuerlager schuldet
  der Inhaber des Steuerlagers die Mineralölsteuer (§ 22 Abs 1 Z 1 MinStG) und als Handelsteilnehmer dieselbe Person den
  CO2-Preis (§ 3 Abs 1 Z 4 NEHG). Der Verkäufer reicht beides im Preis weiter, das ist Preisgestaltung.
* **Der Jänner (`sonja_jaenner`):** Die Verordnungen nach § 64 gelten höchstens bis Dezember 2026; für Mineralöl, dessen Steuerschuld
  nach dem 31. Dezember 2026 entsteht, gilt wieder der Satz des § 3: 397 Euro je 1 000 l Gasöl, 15,88 Euro für 40 Liter. Die
  CO2-Kosten bleiben (55 Euro je Tonne, § 19 Satz 2 NEHG), die Füllung kostet 64,05 Euro, 72 Cent mehr.
* **Ohne Verordnung (`ohne_verordnung`):** Hätte die Bundesregierung keine Verordnung nach § 5aa Preisgesetz 1992 für Dezember erlassen,
  gälte schon im Dezember der Satz von 397 Euro (15,88 Euro für 40 Liter).
* **Zeitpunkt der Steuerentstehung (`zeitpunkt_im_fall`):** Maßgeblich ist der Zeitpunkt der Entnahme aus dem Steuerlager
  (§ 21 Abs 6 Z 1 MinStG), nicht die Abgabe an der Zapfsäule. Ein Diesel, der am 30. Dezember aus dem Steuerlager entnommen und
  am 3. Jänner an der Tankstelle verkauft wird, trägt noch den Dezembersatz; das Modell rechnet mit dem Monat der Entnahme als
  Eingabe.
* **Michael, der Landwirt (`michael_landwirt`):** Die Agrardieselvergütung von 7 Cent je Liter nach § 7 MinStG gab es nur bis
  Ende 2025. Für 2026 gibt es die Entlastung nach § 25 NEHG, aber der Betrag je Liter ist für 2026 und 2027 durch Verordnung
  festzulegen; im RIS steht (7. Dezember 2026) kein Betrag, obwohl § 25 Abs 3 nach der Kundmachung BGBl. I Nr. 102/2026 seit
  6. November 2026 gilt. Für 2025 wären es für 1 000 pauschalierte Liter 70 Euro und 165 Euro gewesen. Michael
  braucht für die Entlastung einen Antrag und ist als Betriebsinhaber berechtigt, Sonja als Privatperson nicht.

## Verwendete Normen

RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: MinStG 2022 § 3
(`NOR40240630`), § 21 (`NOR40240632`), § 22 (`NOR40262617`), § 64 (`NOR40280882`); Treibstoffpreisabfederungsverordnung Dezember 2026
(`NOR40282072`); NEHG 2022 § 3 (`NOR40262209`), § 10 (`NOR40262181`), § 19 (`NOR40262210`), Anlage 1 (`NOR40262200`), § 25
(`NOR40279930`); UStG 1994 § 4 (`NOR40173881`).

## Nicht modelliert

* Alle Preisbestandteile außer Mineralölsteuer, CO2-Kosten und Umsatzsteuer (Marge, Vertrieb), Rabatte, Treibstoffkarten; dass der Verkäufer
  die Kosten in voller Höhe weitergibt, ist eine Annahme (die Zahlen sind fiktiv).
* Die Rundung an der Zapfsäule (das Gesetz sagt nichts zur Rundung der Posten) und der Kauf in mehreren Teilmengen. § 204 BAO
  (Beträge unter 0,5 Cent werden abgerundet, ab 0,5 Cent aufgerundet) rundet nur den festgesetzten oder selbstberechneten
  Abgabenbetrag; das Modell rundet die Umsatzsteuer je Füllung ab (10,55 Euro, brutto 63,33 Euro). Kaufmännisch gerundet wären es
  10,56 Euro und 63,34 Euro, im Jänner 2027 10,68 Euro und 64,06 Euro (Umsatzsteuer 10,676 Euro).
* Der pauschalierte Verbrauch je Hektar (§ 25 Abs 4 NEHG) und das Verfahren der Entlastung (AMA, Mehrfachantrag).
* Die Faktoren der Überführungsphase: Anlage 3 nennt keine Faktoren, das Modell rechnet mit Anlage 1 (Annahme 1 in `NEHG.Preis`).
* Der Weg vom Steuerlager zur Zapfsäule (Steueraussetzung, registrierte Empfänger) und die Steuerlagerinhaber im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Tankfuellung

open MinStG.Steuersaetze MinStG.Steuerschuld NEHG.Literpreis

/-- Sonjas Füllung am 15. Dezember 2026: 40 Liter Diesel mit Beimischung, Produktpreis 32 Euro (fiktiv). -/
def sonjaDezember : Tankfuellung := diesel40Dezember

/-- Jonas' Füllung am 15. Dezember 2026: 40 Liter Benzin mit Beimischung (E10), Produktpreis 30 Euro (fiktiv). -/
def jonasBenzin : Tankfuellung := benzin40Dezember

/-- Sonjas Füllung am 8. Jänner 2027, gleicher Produktpreis. -/
def sonjaJaenner : Tankfuellung := diesel40Jaenner

/-- Sonja im Dezember 2026: Mineralölsteuer 15,28 Euro, CO2-Kosten 5,50 Euro, Netto 52,78 Euro, Umsatzsteuer 10,55 Euro (von 10,556
    abgerundet), brutto 63,33 Euro. -/
theorem sonja_dezember :
    moestCent sonjaDezember = 1528 ∧ co2Cent sonjaDezember = 550 ∧ nettoCent sonjaDezember = 5278 ∧
    ustCent sonjaDezember = 1055 ∧ bruttoCent sonjaDezember = 6333 := by
  decide

/-- Jonas im Dezember 2026 (Benzin): Mineralölsteuer 18,68 Euro, CO2-Kosten 4,99 Euro, Netto 53,67 Euro, Umsatzsteuer 10,73 Euro,
    brutto 64,40 Euro. -/
theorem jonas_benzin :
    moestCent jonasBenzin = 1868 ∧ co2Cent jonasBenzin = 499 ∧ nettoCent jonasBenzin = 5367 ∧
    ustCent jonasBenzin = 1073 ∧ bruttoCent jonasBenzin = 6440 := by
  decide

/-- Der Schuldner: weder Sonja noch Jonas (die Verwender) schulden die Mineralölsteuer oder den CO2-Preis bei Entnahme aus dem Steuerlager:
    nur der Inhaber des Steuerlagers, und dieselbe Person ist Handelsteilnehmer. -/
theorem schuldner_im_fall :
    schuldner .entnahmeSteuerlager false true = [.steuerlagerInhaber] ∧
    NEHG.Inverkehrbringen.handelsteilnehmer .entnahmeSteuerlager false true = [.steuerlagerInhaber] ∧
    Person.verwender ∉ schuldner .entnahmeSteuerlager false true := by
  decide

/-- Der Jänner 2027: Mineralölsteuer 15,88 Euro, CO2-Kosten wie im Dezember 5,50 Euro, Netto 53,38 Euro, Umsatzsteuer 10,67 Euro,
    brutto 64,05 Euro: 72 Cent mehr als im Dezember. -/
theorem sonja_jaenner :
    moestCent sonjaJaenner = 1588 ∧ co2Cent sonjaJaenner = co2Cent sonjaDezember ∧ nettoCent sonjaJaenner = 5338 ∧
    ustCent sonjaJaenner = 1067 ∧ bruttoCent sonjaJaenner = 6405 ∧
    bruttoCent sonjaJaenner = bruttoCent sonjaDezember + 72 := by
  decide

/-- Ohne Verordnung nach § 5aa Preisgesetz 1992 gälte schon im Dezember 2026 der Satz von 397 Euro je 1 000 l: 15,88 Euro für 40 Liter. -/
theorem ohne_verordnung :
    moestCent { sonjaDezember with preisgesetzVerordnung := false } = 1588 ∧
    moestCent { sonjaDezember with preisgesetzVerordnung := false } = moestCent sonjaJaenner := by
  decide

/-- Der Zeitpunkt der Steuerentstehung ist die Entnahme aus dem Steuerlager, nicht die Abgabe an der Zapfsäule. Entnimmt der
    Inhaber des Steuerlagers den Diesel am 30. Dezember 2026 (Dezembersatz, 382 Euro) und verkauft die Tankstelle ihn am 3. Jänner
    2027, steht der Dezembersatz im Preis. -/
theorem zeitpunkt_im_fall :
    zeitpunkt .entnahmeSteuerlager = .entnahme ∧
    (satzAm 2026 12 true .gasoel .treibstoff ausreichend).euroJe1000 = 382 ∧
    (satzAm 2027 1 true .gasoel .treibstoff ausreichend).euroJe1000 = 397 := by
  decide

/-- Michael, der Landwirt: Für 2026 gibt es keinen Vergütungszeitraum nach § 7 MinStG, und für 2026 steht im RIS kein Betrag je Liter
    nach § 25 NEHG; für 2025 waren es 70 Euro (§ 7 MinStG) und 165 Euro (§ 25 NEHG) je 1 000 pauschalierte Liter. Ein Betriebsinhaber
    ist berechtigt, ein Privatverbraucher nicht. -/
theorem michael_landwirt :
    MinStG.Agrardiesel.zeitraum 2026 6 = none ∧ NEHG.Entlastung.mehrbelastung 2026 = none ∧
    MinStG.Agrardiesel.verguetungCent true 1000 = 7000 ∧
    NEHG.Entlastung.entlastungCent 2025 1000 NEHG.Entlastung.musterAntrag = some 16500 ∧
    NEHG.Entlastung.berechtigt NEHG.Entlastung.musterAntrag = true ∧
    NEHG.Entlastung.berechtigt { NEHG.Entlastung.musterAntrag with betriebsinhaber := false } = false := by
  decide

end AustrianLawLean.Faelle.Tankfuellung
