import AustrianLawLean.WMG.Zeitreihe

/-!
# Fall: Derselbe Haushalt in der Wiener Mindestsicherung 2019 und 2026

**Der Fall ist erfunden.** Alle Personen, Beträge und Verhältnisse sind für den Fall angenommen, es sind keine Daten einer
Person. Der Fall ist **kein Praxisfall**: Er stützt sich nicht auf eine Entscheidung mit Zahlen. Die Mindeststandards stammen aus
den Verordnungen der Wiener Landesregierung zum Wiener Mindestsicherungsgesetz (siehe `WMG.Zeitreihe`).

## Sachverhalt

Teil A: Ein Paar in einer Lebensgemeinschaft (beide über 25) lebt mit einem minderjährigen Kind in Wien. Die Bedarfsgemeinschaft
hat ein Einkommen von 900 Euro im Monat (netto, anrechenbar) und kein Vermögen. Wie viel Mindestsicherung bekommt der Haushalt im
Dezember 2019 und im Dezember 2026, wenn sich nur das Jahr ändert?

Teil B: Eine 30-jährige Person ohne Einkommen lebt in einer Wohngemeinschaft mit anderen Erwachsenen (keine Lebensgemeinschaft).
Wie viel Mindeststandard hat sie im Dezember 2025 und im Dezember 2026?

## Was der Fall zeigt

* **Teil A, die Mindeststandards (`haushalt_summen`):** 2019 zweimal 664,10 Euro für das Paar und 239,08 Euro für das Kind, zusammen
  1 567,28 Euro; 2026 zweimal 860,92 Euro und 332,07 Euro, zusammen 2 053,91 Euro. Die Summe stieg um 31 Prozent.
* **Teil A, die Leistung (`haushalt_leistung`):** Nach Abzug des Einkommens von 900 Euro bleiben 667,28 Euro (2019) und
  1 153,91 Euro (2026). Weil das Einkommen gleich blieb, stieg die Leistung um 72 Prozent, abgerundet (`leistung_waechst_staerker`).
* **Teil A, der Prozentsatz (`ohne_prozentwechsel`):** Hätte Wien 2026 für Paare noch 75 Prozent angesetzt (92 242 statt 86 092
  Cent je Person, Zahlenbeispiel), läge der Mindeststandard des Haushalts um 123 Euro im Monat höher; die Leistung wäre
  entsprechend höher. Die Verordnung 2026 nimmt 70 Prozent, wie das Sozialhilfe-Grundsatzgesetz für Personen in
  Haushaltsgemeinschaft (`hoechstsatz_2019_und_2026`: 2019 lag der Paarbetrag je Person um 44,27 Euro über dem Höchstsatz, 2026 nicht).
* **Teil B (`wohngemeinschaft_2025_2026`):** Die Person bekommt 2025 (§ 8 Abs 2 Z 1 lit a, § 7 Abs 2 Z 1 WMG) mit der Zeile der
  Alleinstehenden 1 209,01 Euro, 2026 mit der Zeile für Wohngemeinschaften 860,92 Euro, das sind 348,09 Euro weniger im
  Monat; ohne Einkommen sinkt ihre Monatsleistung um denselben Betrag.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht im importierten Modul `WMG.Zeitreihe`: WMG-VO 2019 Art. 1
(`LWI40013291`), WMG-VO 2025 Art. 1 § 1 (`LWI40017212`), WMG-VO 2026 Art. 1 § 1 (`LWI40017914`), WMG § 4 (`LWI40012397`), § 7
(`LWI40017902`) und § 8 (`LWI40017903`), Sozialhilfe-Grundsatzgesetz § 5 (`NOR40269821`).

## Nicht modelliert

* Die Zurechnung zur Bedarfsgemeinschaft nach § 7 Abs 2 WMG im Einzelnen (Lebensgemeinschaft, Wohngemeinschaft), die Anrechnung des
  Einkommens (hier als fester Betrag angenommen), Mietbeihilfe, Zuschläge, Sonderzahlungen, Kürzungen und das Verfahren.
* Dass der Haushalt 2019 und 2026 derselbe wäre: Das Kind würde älter, das Einkommen würde sich ändern; der Fall hält alles außer
  dem Jahr fest.
* Die Zeile der Wohngemeinschaft 2025 folgt dem Wortlaut des § 8 Abs 2 Z 1 lit a in Verbindung mit § 7 Abs 2 Z 1 WMG (Issue #173); eine Entscheidung dazu wurde nicht gefunden.
* Die Wirkung der Aufhebung des Abs 3 der Verordnungen 2020 bis 2022 durch den VfGH (G 270/2022) und die Rückwirkung der
  Kundmachung (§ 8 Abs 6 WMG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.WMGZeitreihe

open WMG.Mindeststandards WMG.Zeitreihe

/-- Summe der Mindeststandards der Bedarfsgemeinschaft aus zwei Personen im Paar und einer minderjährigen Person im Jahr
    `j` (Cent je Monat); `none`, wenn ein Wert fehlt. -/
def summe (j : Nat) : Option Nat :=
  match wert j .paar, wert j .minderjaehrig with
  | some p, some m => some (2 * p + m)
  | _, _ => none

/-- Monatsleistung der Bedarfsgemeinschaft im Jahr `j` bei anrechenbarem Einkommen `e` (§ 4 Abs 2 WMG: ab 5 Euro). -/
def leistung (j e : Nat) : Option Nat := (summe j).map (fun s => monatsleistung s e)

/-- Teil A: Die Mindeststandards des Haushalts: 1 567,28 Euro (2019) und 2 053,91 Euro (2026). -/
theorem haushalt_summen : summe 2019 = some 156728 ∧ summe 2026 = some 205391 := by decide

/-- Teil A: Bei 900 Euro Einkommen bekommt der Haushalt 667,28 Euro (2019) und 1 153,91 Euro (2026) im Monat. -/
theorem haushalt_leistung : leistung 2019 90000 = some 66728 ∧ leistung 2026 90000 = some 115391 := by decide

/-- Teil A: Die Summe der Mindeststandards stieg um 310 Promille, die Leistung bei gleichbleibendem Einkommen um 729 Promille:
    Ein fixes Einkommen verstärkt den Zuwachs. -/
theorem leistung_waechst_staerker :
    promillePlus 156728 205391 = 310 ∧ promillePlus 66728 115391 = 729 := by decide

/-- Teil A, Zahlenbeispiel: Mit 75 statt 70 Prozent für Paare läge der Mindeststandard des Haushalts 2026 um 123 Euro im Monat
    höher (92 242 statt 86 092 Cent je Person; der Betrag ist der kaufmännisch gerundete Anteil von 75 Prozent des Werts der
    Alleinstehenden). -/
theorem ohne_prozentwechsel :
    rund (vo2026 .alleinstehend) 750 = 92242 ∧ 2 * 92242 + 33207 = 217691 ∧ 217691 - 205391 = 12300 := by decide

/-- Teil A: 2019 lag der Paarbetrag je Person (664,10 Euro) um 44,27 Euro über dem Höchstsatz des Grundsatzgesetzes (70 Prozent
    von 885,47 Euro, gerundet 619,83 Euro); 2026 liegt er mit 860,92 Euro nicht darüber. -/
theorem hoechstsatz_2019_und_2026 :
    rund 88547 hoechstPaarPromille = 61983 ∧ 66410 - 61983 = 4427 ∧
    ueberHoechstsatz true .paar hoechstPaarPromille 2019 = some true ∧
    ueberHoechstsatz true .paar hoechstPaarPromille 2026 = some false := by decide

/-- Teil B (Zeile nach § 8 Abs 2 Z 1 lit a WMG, siehe `wert`): Die Person in der Wohngemeinschaft hat 2025 den Mindeststandard 1 209,01 Euro, 2026
    860,92 Euro; ohne Einkommen sinkt ihre Monatsleistung um 348,09 Euro. -/
theorem wohngemeinschaft_2025_2026 :
    wert 2025 .wohngemeinschaft = some 120901 ∧ wert 2026 .wohngemeinschaft = some 86092 ∧
    monatsleistung 120901 0 = 120901 ∧ monatsleistung 86092 0 = 86092 ∧ 120901 - 86092 = 34809 := by decide

end AustrianLawLean.Faelle.WMGZeitreihe
