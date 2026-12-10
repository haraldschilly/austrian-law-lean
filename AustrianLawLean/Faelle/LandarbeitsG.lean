import AustrianLawLean.LAG.Kuendigung
import AustrianLawLean.LAG.Abfertigung
import AustrianLawLean.LAG.Dienstwohnung
import AustrianLawLean.LAG.Urlaub
import AustrianLawLean.LAG.Urlaubsersatz

/-!
# Fall: Der Forstarbeiter in der Dienstwohnung

**Ausgedachter Fall (fiktiv).** Personen, Betrieb und Zahlen sind erfunden; es gibt keine Entscheidung dazu.

## Sachverhalt

Jonas arbeitet seit dem 1. März 2014 als Forstfacharbeiter auf einem Gutsbetrieb im Waldviertel (Land- und Forstwirtschaft, LAG 2021). Er verdient 3 000 Euro im Monat, das
Jahresentgelt einschließlich Naturalbezügen beträgt 36 000 Euro, die Normalarbeitszeit 40 Stunden in der Woche. Er wohnt mit seiner Familie, also mit eigenem Haushalt,
in einer Dienstwohnung des Betriebs. Am 20. November 2026 geht ihm die Kündigung des Betriebs zu. Sein Urlaubsjahr ist das Arbeitsjahr (1. März bis 28. Februar). Aus dem Urlaubsjahr 2026/27 (1. März 2026 bis 28. Februar 2027) hat er noch alle 30 Werktage offen, aus dem Jahr 2025/26 noch 6
und aus dem Jahr 2024/25 noch 10. Das neue Arbeitsjahr 2027/28 hat am 1. März 2027 begonnen; Urlaub hat er darin nicht verbraucht. Das Urlaubsentgelt beträgt 120 Euro je Werktag.

Wann endet das Arbeitsverhältnis? Wie viel Freizeit steht Jonas in der Kündigungsfrist zu? Bis wann muss er die Wohnung räumen? Hat er Anspruch auf Abfertigung nach § 111 LAG (und wie wäre es bei einem Beginn 2002)? Was bekommt er für den offenen Urlaub, und was wäre, wenn er selbst gekündigt hätte?

## Was der Fall zeigt

Das Landarbeitsgesetz 2021 ist ein unmittelbar anwendbares Bundesgesetz (Begründung im Dateikopf von `LAG.Arbeitszeit`); der Fall rechnet mit dem LAG; Landesrecht kommt nur für die Abfertigung alt hinzu (Stichtag des Landesausführungsgesetzes als Parameter, hier Niederösterreich, siehe `jonas_abfertigung`).
* **Frist und Termin (`jonas_kuendigung`):** Zwölf vollendete Arbeitsjahre bedeuten drei Monate Frist (§ 107 Abs 2); das Fristende liegt am 20. Februar 2027, und der gesetzliche Termin ist das Ende des
  Kalendervierteljahres: der 31. März 2027 (Lesart der Fristberechnung, siehe `LAG.Kuendigung`).
* **Freizeit (`jonas_freizeit`):** Auf Verlangen ein Fünftel der Normalarbeitszeit: acht Stunden (480 Minuten) in der Woche (§ 108 Abs 1); wenn er die Freizeit nicht verlangt, kein Anspruch.
* **Wohnung (`jonas_wohnung`):** Mit eigenem Haushalt drei Monate nach Beendigung, bis zum 30. Juni 2027 (§ 21 Abs 2; Klemmregel am 31. März); ohne eigenen Haushalt wäre es ein Monat, der 30. April 2027.
* **Abfertigung (`jonas_abfertigung`):** Jonas begann am 1. 3. 2014, also nach dem Stichtag des Landesausführungsgesetzes (NÖ: 1. 1. 2003, NÖ Landarbeitsordnung 1973, Art. VIII Abs 2; Grundlage § 285 Abs 17 Z 2 LAG 1984). Auf sein Arbeitsverhältnis war die Ausführungsbestimmung zu § 31 LAG 1984 bis 31. 12. 2019 nicht mehr anwendbar, § 111 gilt für ihn nicht (Issue #174 gelöst); es gilt die Mitarbeitervorsorge (§ 86 Abs 1, §§ 93 ff): kein Anspruch gegen den Betrieb auf eine Abfertigung nach § 111, sondern gegen die BV-Kasse (Höhe nicht modelliert).
  **Variante Altvertrag (`variante_abfertigung_alt`):** Hätte Jonas schon am 1. 3. 2002 begonnen (25 volle Arbeitsjahre am 31. 3. 2027, 100 %), wäre § 111 anwendbar: 36 000 Euro (3 600 000 Cent); davon sind 30 % des Jahresentgelts, 10 800 Euro, sofort fällig, der Rest von 25 200 Euro in fünf Raten zu 5 040 Euro, die erste am 1. Juni 2027 (Abs 6; Lesart „drittfolgender Monat“).
* **Urlaubsersatz (`jonas_urlaub`):** Für das laufende Arbeitsjahr 2027/28 (31 Tage von 365) aliquot 30 mal 31/365 Werktage, 305,75 Euro bei 120 Euro Tagessatz (Abs 1, abgerundet). Aus den Vorjahren zählen die 30 Werktage
  aus 2026/27 und die 6 aus 2025/26 (Frist bis 28. 2. 2028), insgesamt 36 Werktage (4 320 Euro); die 10 aus 2024/25 sind am 31. 3. 2027 verjährt (Ende 28. 2. 2025, Frist bis 28. 2. 2027; § 105 Abs 3 mit § 100 Abs 7,
  Lesart der Fristberechnung nach § 902 ABGB). Am 28. 2. 2027 wären es noch 46.
* **Selbstkündigung (`variante_selbstkuendigung`):** Wer selbst kündigt, hat nach § 111 Abs 5 keinen Anspruch auf Abfertigung, es sei denn, ein Fall des Abs 7 (oder des § 111a Abs 2, nicht modelliert) liegt vor.
* **Vereinbarung im Schutzzeitraum (`variante_vereinbarung`):** Eine neue Vereinbarung über die Dienstwohnung während des Kündigungsschutzes geht nur vor Gericht nach Rechtsbelehrung (§ 55).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: § 107 (`NOR40273796`), § 108 (`NOR40232727`), § 111 (`NOR40232730`), § 105 (`NOR40247602`),
§ 100 (`NOR40232719`), § 21 (`NOR40232640`), § 55 (`NOR40232674`) LAG.

## Nicht modelliert

* Ob Jonas Kündigungsschutz nach den §§ 40 ff LAG oder den Betriebsrat anrufen kann, ob die Kündigung sozial gerechtfertigt ist, Teilzeit, die Abgeltung von Überstunden, Sonderzahlungen, die Verrechnung der Wohnung als Naturalbezug und
  das Mietrecht, die Aufschubmöglichkeit nach § 21 Abs 3, der Stichtag der Dienstjahre (RS0134935 gilt für das AngG) sowie die Gültigkeit der Kündigung selbst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.LandarbeitsG

open AustrianLawLean.Grundlagen
open LAG

/-- Teil 1: Zwölf vollendete Arbeitsjahre, drei Monate Frist; Zugang 20. 11. 2026, Fristende 20. 2. 2027, Termin 31. 3. 2027 (gesetzlicher Quartalstermin). Zum Vergleich
    (Beispiel mit gleicher Frist): Zugang erst am 1. 1. 2027, Fristende 1. 4. 2027, Termin dann erst 30. 6. 2027. -/
theorem jonas_kuendigung :
    Kuendigung.agFrist 12 = .monate 3 ∧
    Kuendigung.fristEnde ⟨2026, 11, 20⟩ (.monate 3) = ⟨2027, 2, 20⟩ ∧
    Kuendigung.fruehesterTermin ⟨2026, 11, 20⟩ (.monate 3) .kalendervierteljahr = ⟨2027, 3, 31⟩ ∧
    Kuendigung.fruehesterTermin ⟨2027, 1, 1⟩ (.monate 3) .kalendervierteljahr = ⟨2027, 6, 30⟩ := by
  decide +kernel

/-- Teil 2: Freizeit: 40 Stunden Normalarbeitszeit (2 400 Minuten) ergeben auf Verlangen 480 Minuten; nicht verlangt: kein Anspruch. -/
theorem jonas_freizeit :
    Kuendigung.freizeit true true false 2400 = .mindestensMinuten 480 ∧
    Kuendigung.freizeit true false false 2400 = .nichtVerlangt := by
  decide

/-- Teil 3: Die Wohnung: mit eigenem Haushalt drei Monate (bis 30. 6. 2027), ohne ein Monat (bis 30. 4. 2027). Am 1. 7. 2027 ist die Frist abgelaufen, am 30. 6. 2027 noch nicht. -/
theorem jonas_wohnung :
    Dienstwohnung.raeumungsfrist false true false = .binnenMonaten 3 ∧
    Dienstwohnung.raeumungEnde ⟨2027, 3, 31⟩ (.binnenMonaten 3) = some ⟨2027, 6, 30⟩ ∧
    Dienstwohnung.raeumungEnde ⟨2027, 3, 31⟩ (.binnenMonaten 1) = some ⟨2027, 4, 30⟩ ∧
    Dienstwohnung.raeumungFristAbgelaufen ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ (.binnenMonaten 3) = some false ∧
    Dienstwohnung.raeumungFristAbgelaufen ⟨2027, 3, 31⟩ ⟨2027, 7, 1⟩ (.binnenMonaten 3) = some true := by
  decide +kernel

/-- Teil 4: Beginn 1. 3. 2014 liegt nach dem Landesstichtag (NÖ 1. 1. 2003): Mitarbeitervorsorge, nicht § 111 (Issue #174); der Anspruch bei Kündigung durch den Betrieb besteht gegen die BV-Kasse (nicht modelliert). -/
theorem jonas_abfertigung :
    Abfertigung.system ⟨2014, 3, 1⟩ ⟨2003, 1, 1⟩ false false = .mitarbeitervorsorge := by
  decide

/-- Variante Altvertrag: Beginn 1. 3. 2002, 25 volle Arbeitsjahre, 100 % von 36 000 Euro = 36 000 Euro; sofort 10 800 Euro, Rest 25 200 Euro in fünf Raten zu 5 040 Euro; erste Rate 1. 6. 2027. -/
theorem variante_abfertigung_alt :
    Abfertigung.system ⟨2002, 3, 1⟩ ⟨2003, 1, 1⟩ false false = .abfertigungAlt ∧
    Abfertigung.prozent 25 = 100 ∧
    Abfertigung.abfertigungCent 3600000 25 = 3600000 ∧
    Abfertigung.sofortFaellig 3600000 3600000 = 1080000 ∧
    Abfertigung.restCent 3600000 3600000 = 2520000 ∧
    Abfertigung.raten 2520000 = [504000, 504000, 504000, 504000, 504000] ∧
    Abfertigung.ersteRate ⟨2027, 3, 31⟩ = ⟨2027, 6, 1⟩ ∧
    Abfertigung.anspruch .kuendigungArbeitgeber false false false = .gebuehrt := by
  decide +kernel

/-- Teil 5: Urlaubsersatz für das laufende Arbeitsjahr (30 Werktage, 31 von 365 Tagen, nichts verbraucht, Tagessatz 12 000 Cent): 30 575 Cent; Vorjahre: 2026/27 (30) und 2025/26 (6) zählen, 2024/25 (10) ist verjährt: 36 Werktage,
    432 000 Cent; am 28. 2. 2027 (letzter Tag der Frist) wären es 46. -/
theorem jonas_urlaub :
    Urlaub.ausmass 156 = 30 ∧
    Urlaubsersatz.ersatzCent .kuendigungArbeitgeber ⟨30, 31, 365, 0⟩ 12000 = 30575 ∧
    Urlaubsersatz.vorjahreWerktage [(⟨2027, 2, 28⟩, 30), (⟨2026, 2, 28⟩, 6), (⟨2025, 2, 28⟩, 10)] ⟨2027, 3, 31⟩ 0 = 36 ∧
    36 * 12000 = 432000 ∧
    Urlaubsersatz.vorjahreWerktage [(⟨2027, 2, 28⟩, 30), (⟨2026, 2, 28⟩, 6), (⟨2025, 2, 28⟩, 10)] ⟨2027, 2, 28⟩ 0 = 46 := by
  decide +kernel

/-- Variante: Hätte Jonas selbst gekündigt, gebührt keine Abfertigung (ohne Fall des Abs 7); mit einem Fall (etwa Berufsunfähigkeit festgestellt) bleibt der Anspruch. -/
theorem variante_selbstkuendigung :
    Abfertigung.anspruch .selbstkuendigung false false false = .gebuehrtNicht ∧
    Abfertigung.anspruch .selbstkuendigung true false false = .gebuehrt := by
  decide

/-- Variante: Der Betrieb will im Kündigungsschutz die Dienstwohnung neu regeln: nur vor Gericht und nach Rechtsbelehrung. -/
theorem variante_vereinbarung :
    Dienstwohnung.vereinbarung true false false = .nachParagraph55NichtMoeglich ∧
    Dienstwohnung.vereinbarung true true true = .nachParagraph55Moeglich := by
  decide

end AustrianLawLean.Faelle.LandarbeitsG
