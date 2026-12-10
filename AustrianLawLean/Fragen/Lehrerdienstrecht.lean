import AustrianLawLean.LDG.Ernennung
import AustrianLawLean.LDG.Lehrverpflichtung
import AustrianLawLean.LDG.Mehrdienst
import AustrianLawLean.LDG.Freistellung
import AustrianLawLean.LDG.Disziplinar

/-!
# Fragen: Dienstrecht der Landeslehrerinnen und Landeslehrer

Beispielfragen an die Module von AP 167 (Landeslehrer-Dienstrechtsgesetz 1984, Landeslehrpersonen an allgemein bildenden Pflichtschulen und Berufsschulen im öffentlich-rechtlichen
Dienstverhältnis zum Land, nicht Vertragsbedienstete nach dem Landesvertragslehrpersonengesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Lehrerdienstrecht

/-! ## Landeslehrer: Kündigung -/

open LDG.Ernennung in
/-- **Frage:** Ich bin Landeslehrerin im öffentlich-rechtlichen Dienstverhältnis, mein Dienst hat am 1. September 2026 begonnen, ich hatte keine Vordienstzeit im Landesdienst. Am 15. Jänner 2027 wird mir
    eine Kündigung zugestellt. Endet mein Dienstverhältnis mit Ablauf des 28. Februar 2027? **Antwort:** Ja, die Kündigung liegt in den ersten sechs Monaten (Probezeit), die Frist beträgt einen Monat, und das Dienstverhältnis
    endet mit Ablauf des Kalendermonats, der nicht vor dem Fristablauf liegt (§ 9 Abs 2 LDG, wortgleich mit § 10 Abs 2 BDG). Wäre die Zustellung erst am 1. März 2027, betrüge die Frist zwei Monate. Ob die Kündigung
    ein zulässiger Grund trägt, prüft das Modell hier nicht (in der Probezeit braucht es keinen Grund, `pruefeKuendigung`). -/
theorem frage_kuendigung_probezeit :
    kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2027, 1, 15⟩ 0 = 1 ∧ kuendigungsende ⟨2027, 1, 15⟩ 1 = ⟨2027, 2, 28⟩ ∧
    kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ 0 = 2 := by
  decide

/-! ## Landeslehrer: Jahresnorm -/

open LDG.Lehrverpflichtung in
/-- **Frage:** Ich bin am 1. März 1984 geboren. Gilt für mich im Schuljahr 2026/27 die Jahresnorm von 1 736 Stunden? **Antwort:** Nein, in der Lesart des Modells gilt die niedrigere Jahresnorm
    (1 736 Stunden) nur, wenn der 43. Geburtstag vor dem 1. März des Folgejahres liegt (§ 43 Abs 1 LDG); mein 43. Geburtstag ist der 1. März 2027, nicht davor, daher 1 776 Stunden.
    Wer am 28. Februar 1984 geboren ist, hat 1 736 (`jahresnorm`). Dass mit „1. März des betreffenden Schuljahres“ der 1. März im Kalenderjahr des Schuljahresbeginns (2026) gemeint ist, ist nicht ausgeschlossen (dann wäre der Stichtag früher); das Modell entscheidet nicht (Lesart, Issue-Kandidat). -/
theorem frage_jahresnorm :
    jahresnorm ⟨1984, 3, 1⟩ 2026 = 1776 ∧ jahresnorm ⟨1984, 2, 28⟩ 2026 = 1736 := by
  decide

/-! ## Landeslehrer: Vergütung für Mehrdienstleistung -/

open LDG.Mehrdienst in
/-- **Frage:** Mein Gehalt beträgt 3 000,00 € monatlich, dazu kommt eine der in § 50 Abs 5 LDG genannten Zulagen (etwa eine Dienstzulage) von 100,00 €. Beträgt die besondere Vergütung für eine Mehrdienstleistungsstunde 40,30 €? **Antwort:** Ja, wenn ein Anspruch besteht: die Vergütung für eine Unterrichtsstunde
    beträgt 1,30 vH der Bemessungsgrundlage aus Gehalt und Zulagen (§ 50 Abs 5 LDG): 1,30 vH von 3 100,00 € sind 40,30 €. Ob sie überhaupt gebührt, hängt davon ab, dass die Grenze überschritten ist (§ 50 Abs 1 bis 4,
    `anspruch`); wenn der Bruch nicht aufgeht, rundet das Modell auf ganze Cent ab (Lesart). -/
theorem frage_verguetung_stunde :
    verguetungCent (basis 300000 10000) = 4030 := by
  decide

/-! ## Landeslehrer: Sabbatical -/

open LDG.Freistellung in
/-- **Frage:** Ich bin seit 1. September 2021 Landeslehrerin und beantrage am 1. September 2026 ein Sabbatical mit dreijähriger Rahmenzeit und Freistellung im zweiten Jahr. Ist das zulässig? **Antwort:** Ja, bei zwei-
    und dreijähriger Rahmenzeit ist die Freistellung ab dem zweiten Schuljahr möglich, und der Antrag setzt ein Dienstverhältnis von mindestens fünf Jahren voraus (§ 58d LDG), das am 1. September 2026 (Tag gleicher Benennung, Lesart des Modells) erreicht ist.
    Am 31. August 2026 hätte ich noch keine fünf Jahre. -/
theorem frage_sabbatical :
    sabbatical 3 2 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .zulaessig ∧ sabbatical 3 2 ⟨2021, 9, 1⟩ ⟨2026, 8, 31⟩ = .dienstverhaeltnisZuKurz := by
  decide

/-! ## Landeslehrer: Disziplinarstrafen -/

open LDG.Disziplinar in
/-- **Frage:** Mein Monatsbezug beträgt 3 200,00 €. Kann gegen mich wegen einer Dienstpflichtverletzung im Jahr 2026 im Jahr 2027 eine Geldbuße von 3 500,00 € verhängt werden? **Antwort:** Nein, die Geldbuße geht höchstens bis zu einem Monatsbezug (3 200,00 €);
    darüber bis zu fünf Monatsbezügen (16 000,00 €) ist es eine Geldstrafe (§ 70 Abs 1 Z 2 und 3 LDG, seit 1. Jänner 2025). Bis 31. Dezember 2024 lag zwischen einem halben und einem ganzen Monatsbezug
    eine Lücke; sie gibt es nicht mehr. -/
theorem frage_geldbusse :
    geldleistung ⟨2027, 3, 1⟩ 350000 320000 = .geldstrafe ∧ geldleistung ⟨2027, 3, 1⟩ 320000 320000 = .geldbusse ∧
    geldleistung ⟨2027, 3, 1⟩ 1600000 320000 = .geldstrafe ∧ geldleistung ⟨2027, 3, 1⟩ 1600001 320000 = .ueberHoechstmass := by
  decide

end AustrianLawLean.Fragen.Lehrerdienstrecht
