import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.PKG.Berechtigte
import AustrianLawLean.PKG.Kuendigung
import AustrianLawLean.PKG.Information
import AustrianLawLean.PKG.Kosten

/-!
# Fall: Der Arbeitgeber kündigt den Pensionskassenvertrag

**Fiktiver Fall zur Veranschaulichung, keine Entscheidung und kein Ausschnitt aus einer Akte.** Alle Namen, Daten und Zahlen
sind erfunden.

## Sachverhalt

Die Metallbau Muster GmbH hat für ihre Belegschaft einen Pensionskassenvertrag bei einer überbetrieblichen Pensionskasse; das
Geschäftsjahr der Pensionskasse ist das Kalenderjahr (Bilanzstichtag 31. Dezember). Am 15. März 2027 geht der Pensionskasse
die Kündigung des Vertrags durch die GmbH zu. Die Betriebsvereinbarung legt fest, dass die Leistungsberechtigten bei der
Pensionskasse verbleiben, die beitragsfrei gestellten Anwartschaftsberechtigten aber nicht. Frau Anna Beispiel ist
Leistungsberechtigte (Eigenpension), Herr Bruno Beispiel Hinterbliebener des verstorbenen Kollegen (Hinterbliebenenpension),
Frau Clara Beispiel Anwartschaftsberechtigte, die ihr Arbeitsverhältnis zum 31. Dezember 2026 beendet hat. Die Pensionskasse hat
Anna am 15. Jänner 2027 mitgeteilt, dass sie ihre Pension kürzen muss. Clara verlangt am 15. Jänner 2027 die Übertragung
ihres Unverfallbarkeitsbetrags von 12 345,60 Euro (§ 17 Abs 5 PKG setzt die Beendigung des Arbeitsverhältnisses voraus).

## Was der Fall zeigt

* **Wirkung der Kündigung (§ 17 Abs 2 PKG):** Die Frist von einem Jahr endet am 15. März 2028, wirksam wird die Kündigung zum
  Bilanzstichtag 31. Dezember 2028 (`kuendigung_zum_bilanzstichtag`).
* **Wer verbleibt (§ 17 Abs 1 letzter Satz PKG):** Die Leistungsberechtigten verbleiben bei der Pensionskasse, die beitragsfrei gestellten
  Anwartschaftsberechtigten (wie Clara) und die beitragleistenden nicht (`verbleib_laut_betriebsvereinbarung`).
* **Wer ist leistungsberechtigt und zur Hauptversammlung einzuladen (§§ 5, 29 PKG):** Anna und Bruno sind beide Leistungsberechtigte;
  Bruno ist als Hinterbliebener zur Hauptversammlung einzuladen, aber nicht wahlberechtigt für den Aufsichtsrat
  (`berechtigte_im_fall`).
* **Übertragung des Unverfallbarkeitsbetrags (§ 17 Abs 5 PKG, § 16a Abs 2 PKG):** Die Übertragung auf Claras Verlangen vom 15. Jänner 2027
  ist bis 15. Juli 2027 rechtzeitig; der Kostenbeitrag darf höchstens 123,45 Euro betragen (1,0 vH, abgerundet; Höchstbetrag
  hier der Grundbetrag von 300 Euro) (`uebertragung_im_fall`).
* **Kürzung (§ 19 Abs 4 PKG):** Die Information vom 15. Jänner 2027 erlaubt eine Kürzung erst ab 1. Mai 2027 (Lesart des Modells,
  `kuerzung_im_fall`).

## Verwendete Normen

RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: PKG § 5 (`NOR40275760`), § 16a
(`NOR40209131`), § 17 (`NOR40209132`), § 19 (`NOR40243410`), § 27 (`NOR40155838`), § 29 (`NOR40139494`).

## Nicht modelliert

* Die Zustimmung der Gruppen nach § 17 Abs 1a bis 1c PKG: Der Fall nimmt eine Übertragung in eine andere inländische
  Pensionskasse an, dafür braucht es keine Abstimmung (`PKG.Kuendigung.inlandsziel_ohne_abstimmung`).
* Der geltende, valorisierte Höchstbetrag des Kostenbeitrags (Kundmachung der FMA, § 16a Abs 5 PKG): Der Fall rechnet mit dem
  Grundbetrag von 300 Euro und kennzeichnet das.
* Die Höhe der Kürzung, der Übertragungswert im Einzelnen (Deckungs- und Schwankungsrückstellung) und die steuerliche Behandlung der
  Übertragung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Pensionskasse

open Grundlagen
open PKG

/-- Teil 1: Die Kündigung geht am 15. März 2027 zu; Bilanzstichtag 31. Dezember: Die Frist endet am 15. März 2028 und die
    Kündigung wirkt zum 31. Dezember 2028; die einvernehmliche Beendigung am selben Tag würde zum 31. Dezember 2027 wirken. -/
theorem kuendigung_zum_bilanzstichtag :
    Kuendigung.kuendigungWirksam ⟨2027, 3, 15⟩ 12 31 = ⟨2028, 12, 31⟩ ∧
    Kuendigung.einvernehmlichWirksam ⟨2027, 3, 15⟩ 12 31 = ⟨2027, 12, 31⟩ := by
  decide

/-- Teil 2: Die Betriebsvereinbarung legt fest, dass die Leistungsberechtigten verbleiben, nicht aber die beitragsfrei
    gestellten Anwartschaftsberechtigten; beitragleistende Anwartschaftsberechtigte verbleiben nie. -/
theorem verbleib_laut_betriebsvereinbarung :
    Kuendigung.verbleibt .alleLeistungsberechtigte false .leistungsberechtigter = true ∧
    Kuendigung.verbleibt .alleLeistungsberechtigte false .beitragsfrei = false ∧
    Kuendigung.verbleibt .alleLeistungsberechtigte false .beitragleistend = false := by
  decide

/-- Teil 3: Anna (Eigenpension), Bruno (Hinterbliebenenpension) und Clara (Anwartschaftsberechtigte, ausgeschieden) in
    den Beispiellagen von `PKG.Berechtigte` (Pensionist, Witwe, Anwartschaftsberechtigte `aktive`; die Lage kennt nur den
    Anspruch auf eine künftige Leistung, nicht den Stand des Arbeitsverhältnisses); Anna und Bruno sind
    leistungsberechtigt, Clara nicht (sie hat noch keine Pension zu erbringen). -/
theorem berechtigte_im_fall :
    Berechtigte.leistungsberechtigt Berechtigte.pensionist = true ∧
    Berechtigte.leistungsberechtigt Berechtigte.witwe = true ∧
    Berechtigte.leistungsberechtigt Berechtigte.aktive = false ∧
    Berechtigte.zurHauptversammlungEinzuladen Berechtigte.witwe = true ∧
    Berechtigte.wahlberechtigtAufsichtsrat Berechtigte.witwe = false := by
  decide

/-- Teil 4: Clara verlangt am 15. Jänner 2027 die Übertragung; sie ist am 15. Juli 2027 noch rechtzeitig, am 16. Juli nicht.
    Der Kostenbeitrag (Grundbetrag 300 Euro) beträgt höchstens 1,0 vH von 12 345,60 Euro, das sind 123,45 Euro. -/
theorem uebertragung_im_fall :
    Kuendigung.uebertragungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = true ∧
    Kuendigung.uebertragungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = false ∧
    Kosten.hoechstKostenbeitragUnverfallbarkeit (some Kosten.grundbetragUnverfallbarkeitCent) 1234560 = some 12345 := by
  decide

/-- Teil 5: Die Information über die Kürzung vom 15. Jänner 2027 erlaubt die Kürzung erst ab 1. Mai 2027 (Ende des dritten
    Monats: 30. April 2027, Lesart). -/
theorem kuerzung_im_fall :
    Information.kuerzungsende ⟨2027, 1, 15⟩ = ⟨2027, 4, 30⟩ ∧
    Information.kuerzungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 4, 30⟩ = false ∧
    Information.kuerzungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 5, 1⟩ = true := by
  decide

end AustrianLawLean.Faelle.Pensionskasse
