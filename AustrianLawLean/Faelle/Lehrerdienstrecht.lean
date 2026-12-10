import AustrianLawLean.LDG.Ernennung
import AustrianLawLean.LDG.Ruhestand
import AustrianLawLean.LDG.Lehrverpflichtung
import AustrianLawLean.LDG.Mehrdienst
import AustrianLawLean.LDG.Berufsschule
import AustrianLawLean.LDG.Freistellung
import AustrianLawLean.LDG.Disziplinar

/-!
# Fall: Ein Schuljahr an einer Mittelschule, von der Jahresnorm bis zur Disziplinarstrafe

**Fiktiver Fall.** Alle Personen, Schulen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Einen Praxisfall mit gesicherter Rechtsprechung und Zahlen
gibt es für dieses Modul nicht; die Rechtssätze im Dateikopf der Module sind Wertungen ohne Zahlen.

## Sachverhalt

Mira (geboren 15. Februar 1984) wird am 1. September 2026 Landeslehrerin im öffentlich-rechtlichen Dienstverhältnis an einer Mittelschule. Ihr Gehalt beträgt 3 000 Euro, dazu kommt eine der in § 50 Abs 5 LDG genannten Zulagen von 100 Euro.
Ihr Kollege Jonas ist am 1. März 1984 geboren. Beide haben keine Vordienstzeit im Landesdienst. Sie fragen sich:

1. Welche Jahresnorm gilt für Mira und für Jonas im Schuljahr 2026/27, und in welchem Rahmen liegt die Unterrichtsverpflichtung an einer Mittelschule?
2. Mira unterrichtet 800 Jahresstunden gemäß ihrer Lehrfächerverteilung am Schuljahresbeginn. Bekommt sie eine Mehrdienstvergütung? Wie viel für eine Stunde?
3. Am 15. Jänner 2027 wird Mira die Kündigung zugestellt. Wie lange ist die Frist, wann endet das Dienstverhältnis?
4. Jonas will ein Sabbatical: Er ist seit 1. September 2021 im Dienst, beantragt am 1. September 2026 eine dreijährige Rahmenzeit mit Freistellung im zweiten Jahr. Geht das?
5. Eine Kollegin an der Berufsschule unterrichtet 11 Wochenstunden in der Fachgruppe I (23 Wochenstunden Lehrverpflichtung) und 12,66 in der Fachgruppe III (24,25). Erfüllt sie ihre Lehrverpflichtung?
6. Ein älterer Kollege ist nach einer Prognose dauernd dienstunfähig (36 Monate). Die Versetzung wird am 10. März 2027 rechtskräftig. Wann wirkt sie, und was gälte während einer Suspendierung?
7. Gegen Mira wird ein Disziplinarverfahren geführt. Ihr Monatsbezug beträgt 3 200 Euro. Welche Strafen gibt es, und kann die Behörde noch bestrafen, wenn sie am 15. Jänner 2027 Kenntnis erlangt hat
   und erst am 16. Juli 2027 eine Disziplinarverfügung erlassen hat?

## Was der Fall zeigt

* **Jahresnorm:** Mira hat im Schuljahr 2026/27 1 736 Stunden (43. Geburtstag 15. 2. 2027, vor dem 1. 3. 2027), Jonas 1 776 (`jahresnorm_mira_jonas`, Lesart); der Rahmen an einer Mittelschule ist 720 bis 756 Stunden
  Unterricht, bei 756 sind 630 Stunden Vorbereitung, bei 720 sind es 600 (`rahmen_mittelschule`).
* **Mehrdienst:** Bei 800 Stunden und einer Grenze von 756 hat Mira Anspruch für 44 Stunden (kein schulzeitrechtlicher Grund, `mehrdienst_mira`); eine Stunde kostet 40,30 Euro (`verguetung_stunde`).
* **Kündigung:** Zustellung am 15. 1. 2027 liegt in der Probezeit, die Frist beträgt einen Monat, das Dienstverhältnis endet mit Ablauf des 28. 2. 2027 (`kuendigung_mira`).
* **Sabbatical:** Zulässig (fünf Jahre am Tag gleicher Benennung, Lesart); einen Tag früher wäre es nicht möglich gewesen (`sabbatical_jonas`).
* **Mischverwendung:** 12,66 Wochenstunden in der Fachgruppe III genügen, 12,65 nicht (`mischverwendung_berufsschule`).
* **Ruhestand:** Die Versetzung wirkt mit Ablauf des 31. 3. 2027; bei Suspendierung tritt sie nicht ein (`versetzung_aelterer_kollege`).
* **Strafen und Verjährung:** Bei 3 200 Euro ist bis 3 200 Euro Geldbuße, darüber bis 16 000 Euro Geldstrafe (`strafen_mira`); die Disziplinarverfügung am 16. 7. 2027 ist nach sechs Monaten ab der Kenntnis am
  15. 1. 2027 verspätet, am 15. 7. 2027 wäre sie rechtzeitig gewesen (`verfuegung_verspaetet`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut und die NOR-Nummern stehen in den Dateiköpfen von `LDG.Ernennung` (§§ 1, 4, 9, 10, 18 LDG), `LDG.Ruhestand` (§§ 12, 13c, 14, 17, 121j),
`LDG.Lehrverpflichtung` (§§ 43 bis 46), `LDG.Mehrdienst` (§§ 50, 51), `LDG.Berufsschule` (§§ 52, 53), `LDG.Freistellung` (§§ 57 bis 59) und `LDG.Disziplinar` (§§ 70, 72).

## Nicht modelliert

* Ob die Kündigung gerechtfertigt ist, ob die Versetzung wegen Dienstunfähigkeit im Einzelfall vorliegt (ärztliches Gutachten), die Strafbemessung im Disziplinarverfahren (§ 71 LDG, Schwere der Dienstpflichtverletzung).
* Gehaltsfolgen: das Gehalt selbst und die Ruhebezüge (GehG 1956 und PG 1965), die Disziplinarverfügung als Verfahren, die Zuständigkeit der Länder.
* Die Anspruchsberechtigungen der Berufsschullehrerin im Einzelnen (Lesart in `LDG.Berufsschule`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Lehrerdienstrecht

open Grundlagen

/-- Teil 1: Jahresnorm. Mira 1 736, Jonas 1 776. -/
theorem jahresnorm_mira_jonas :
    LDG.Lehrverpflichtung.jahresnorm ⟨1984, 2, 15⟩ 2026 = 1736 ∧ LDG.Lehrverpflichtung.jahresnorm ⟨1984, 3, 1⟩ 2026 = 1776 := by
  decide

/-- Teil 1: Rahmen an einer Mittelschule: 720 bis 756 Stunden; bei 756 sind 630, bei 720 sind 600 Stunden Vorbereitung. -/
theorem rahmen_mittelschule :
    LDG.Lehrverpflichtung.unterrichtsrahmen .mittelschuleOderPts = (720, 756) ∧
    LDG.Lehrverpflichtung.vorbereitung 756 = 630 ∧ LDG.Lehrverpflichtung.vorbereitung 720 = 600 := by
  decide

/-- Teil 2: 800 Stunden bei einer Grenze von 756 Stunden: Anspruch für 44 Stunden. -/
theorem mehrdienst_mira :
    LDG.Mehrdienst.anspruch .dauerndAmBeginn ⟨800, 756, false, false⟩ = .stunden 44 := by
  decide

/-- Teil 2: Eine Stunde: 1,30 vH von 3 100 Euro, 40,30 Euro. -/
theorem verguetung_stunde : LDG.Mehrdienst.verguetungCent (LDG.Mehrdienst.basis 300000 10000) = 4030 := by
  decide

/-- Teil 3: Zustellung am 15. 1. 2027, Dienstbeginn 1. 9. 2026: ein Monat, Ende mit Ablauf des 28. 2. 2027. -/
theorem kuendigung_mira :
    LDG.Ernennung.kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2027, 1, 15⟩ 0 = 1 ∧
    LDG.Ernennung.kuendigungsende ⟨2027, 1, 15⟩ 1 = ⟨2027, 2, 28⟩ := by
  decide

/-- Teil 4: Das Sabbatical ist am 1. 9. 2026 zulässig, am 31. 8. 2026 nicht. -/
theorem sabbatical_jonas :
    LDG.Freistellung.sabbatical 3 2 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .zulaessig ∧
    LDG.Freistellung.sabbatical 3 2 ⟨2021, 9, 1⟩ ⟨2026, 8, 31⟩ = .dienstverhaeltnisZuKurz := by
  decide

/-- Teil 5: 11 Stunden Fachgruppe I und 12,66 Fachgruppe III erfüllen die Lehrverpflichtung (in Hundertstel Wochenstunden), 12,65 nicht. -/
theorem mischverwendung_berufsschule :
    LDG.Berufsschule.erfuellt 2300 2425 1100 1266 = true ∧ LDG.Berufsschule.erfuellt 2300 2425 1100 1265 = false := by
  decide

/-- Teil 6: Prognose 36 Monate, Rechtskraft am 10. 3. 2027: wirksam mit Ablauf des 31. 3. 2027; bei Suspendierung nicht zulässig. -/
theorem versetzung_aelterer_kollege :
    LDG.Ruhestand.versetzung 36 false false false ⟨2027, 3, 10⟩ = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    LDG.Ruhestand.versetzung 36 false true false ⟨2027, 3, 10⟩ = .nichtZulaessigSuspendiert := by
  decide

/-- Teil 7: Strafrahmen bei 3 200 Euro (320 000 Cent): bis 3 200 Euro Geldbuße, darüber bis 16 000 Euro Geldstrafe, mehr nicht. -/
theorem strafen_mira :
    LDG.Disziplinar.geldleistung ⟨2027, 3, 1⟩ 320000 320000 = .geldbusse ∧
    LDG.Disziplinar.geldleistung ⟨2027, 3, 1⟩ 320001 320000 = .geldstrafe ∧
    LDG.Disziplinar.geldleistung ⟨2027, 3, 1⟩ 1600000 320000 = .geldstrafe ∧
    LDG.Disziplinar.geldleistung ⟨2027, 3, 1⟩ 1600001 320000 = .ueberHoechstmass := by
  decide

/-- Teil 7: Kenntnis am 15. 1. 2027, Verfügung am 16. 7. 2027: verjährt (Sechs-Monats-Frist); am 15. 7. 2027 rechtzeitig. -/
theorem verfuegung_verspaetet :
    LDG.Disziplinar.pruefeVerjaehrung
      { kenntnis := ⟨2027, 1, 15⟩, ende := ⟨2027, 1, 10⟩, weg := .disziplinarverfuegung, verfuegungOderAnzeige := some ⟨2027, 7, 16⟩,
        einleitung := none, zustellungEinleitung := none, hemmungTage := 0, strafrechtlicheVerjaehrungJahre := none } ⟨2027, 7, 16⟩
      = .neu .verjaehrtZ1SechsMonate ∧
    LDG.Disziplinar.pruefeVerjaehrung
      { kenntnis := ⟨2027, 1, 15⟩, ende := ⟨2027, 1, 10⟩, weg := .disziplinarverfuegung, verfuegungOderAnzeige := some ⟨2027, 7, 15⟩,
        einleitung := none, zustellungEinleitung := none, hemmungTage := 0, strafrechtlicheVerjaehrungJahre := none } ⟨2027, 7, 15⟩
      = .neu .verfolgbar := by
  decide

end AustrianLawLean.Faelle.Lehrerdienstrecht
