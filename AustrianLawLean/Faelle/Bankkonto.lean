import AustrianLawLean.ESAEG.Deckung
import AustrianLawLean.ESAEG.Erstattung
import AustrianLawLean.FMGwG.Meldung
import AustrianLawLean.BWG.Sparbuch
import AustrianLawLean.BWG.Bankgeheimnis

/-!
# Fall 4.15: Die Bank geht pleite, das Sparbuch hat keinen Namen und das Finanzamt fragt

**Fiktiver Fall.** Alle Personen, die Bank und alle Zahlen sind frei erfunden; die Rechenregeln stammen aus den Modulen
von AP 141. Keine Rechtsauskunft.

## Sachverhalt

Hanna hat bei der „Alpenbank AG“ (erfunden) ein Girokonto mit 40 000 Euro, ein Sparbuch auf ihren Namen mit
90 000 Euro und einen Anteil am Gemeinschaftskonto mit ihrem Partner Jonas, auf dem 60 000 Euro liegen (keine
besondere Aufteilung vereinbart). Aus einem Konsumkredit schuldet sie der Bank 10 000 Euro, fällig; die Bank hatte sie
vor Vertragsabschluss über die Aufrechnung informiert. Am Mittwoch, dem 9. Dezember 2026, wird über die Alpenbank
der Konkurs eröffnet (Sicherungsfall). Die Feiertage am 25. und 26. Dezember liegen nach der Frist. Noch nicht
gutgeschriebene Zinsen: 500 Euro.

Bei einer zweiten Bank, der „Bergsparkasse“ (erfunden), liegt ein altes Sparbuch ohne Namen mit 14 000 Euro, für das bisher
keine Identität festgestellt wurde; Hannas Schwester kennt das Losungswort. Im Jänner 2027 haben Zinsgutschriften das Guthaben auf 15 020 Euro gehoben, und die Schwester
verlangt am 9. Februar 2027 die Auszahlung, ohne dass das Sparbuch zwischendurch vorgelegt worden wäre. Zuletzt fragt das
Finanzamt über das Kontenregister nach dem Konto, und Hannas Nachbar möchte vom Bankberater wissen, wie viel Hanna angespart hat.

Wie viel zahlt die Sicherungseinrichtung an Hanna, bis wann, und was ändert sich ohne Aufrechnungsinformation? Bekommt die Schwester ihr Geld
vom Sparbuch? Was passiert mit dem Finanzamt und dem Nachbarn?

## Was der Fall zeigt

* **Das Gemeinschaftskonto zählt zur Hälfte (`hanna_gedeckt`):** 30 000 Euro, dazu Girokonto 40 000 Euro und Sparbuch
  90 000 Euro: zusammen 160 000 Euro erstattungsfähig. Davon rechnet die Bank die fällige Verbindlichkeit von 10 000 Euro
  ab (informiert, § 11 Abs 4 ESAEG): 150 000 Euro zählen, gedeckt sind 100 000 Euro. Die Erstattung bleibt auch mit den
  500 Euro Zinsen bei 100 000 Euro (§ 13 Abs 1 ESAEG).
* **Ohne Information keine Aufrechnung (`hanna_ohne_information`):** Dann zählen die vollen 160 000 Euro, gedeckt sind
  trotzdem 100 000 Euro: Der Fehler der Bank ändert hier nichts, weil die Deckungsgrenze schon überschritten ist. Läge
  Hannas Guthaben nur bei 105 000 Euro, wäre der Unterschied dagegen 10 000 Euro (`unterschied_bei_105000`).
* **Frist (`hanna_frist`):** Sieben Arbeitstage nach dem Sicherungsfall, Freitag, der 18. Dezember 2026; die Feiertage am
  25. und 26. Dezember ändern daran nichts (Lesart: Montag bis Freitag ohne Feiertage).
* **Sparbuch mit Losungswort (`schwester_sparbuch`):** Gegen Losungswort bekommt die Schwester das Geld nur, wenn sie
  sich ausweist; hier erreicht das Guthaben die 15 000 Euro nur durch Zinsgutschriften seit der letzten Vorlage, deshalb
  genügt das Losungswort noch ein Mal (§ 32 Abs 4 Z 3 BWG). Wäre das Guthaben durch eine Einzahlung gestiegen, bekäme nur
  Hanna selbst das Geld (`schwester_nach_einzahlung`).
* **Meldung und Sperre (`schwester_meldung`):** Weil für das Sparbuch noch keine Identitätsfeststellung des Kunden erfolgt
  ist und das Guthaben 15 000 Euro erreicht, muss die Bank die Geldwäschemeldestelle verständigen und darf frühestens nach
  Ablauf von sieben Kalendertagen auszahlen: Antrag am 9. Februar 2027, Auszahlung frühestens am 17. Februar 2027
  (§ 16 Abs 3 FM-GwG; Lesart der Zählung: der Antragstag zählt nicht mit).
* **Finanzamt und Nachbar (`finanzamt_und_nachbar`):** Das Finanzamt fragt nach § 8 KontRegG: Die Verpflichtung zur
  Wahrung des Bankgeheimnisses besteht nicht (§ 38 Abs 2 Z 11 BWG), die Bank darf offenbaren. Der Nachbar bekommt nichts,
  auch nicht, wenn Hanna mündlich zugestimmt hätte (§ 38 Abs 2 Z 5 BWG: die Zustimmung braucht Form).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ESAEG §§ 7, 11, 13, 14 (`ESAEG.Deckung`, `ESAEG.Erstattung`); BWG §§ 31, 32, 38 (`BWG.Sparbuch`, `BWG.Bankgeheimnis`);
FM-GwG § 16 (`FMGwG.Meldung`). Rechtsprechung steht in den Modulen (für den Vertreter OGH RS0122157, für das
Bankgeheimnis OGH RS0130973).

## Nicht modelliert

* Die Anmeldung des Anspruchs, die Einlagenberechtigung, ausgeschlossene Einlagen (§ 10 ESAEG), der Anspruch auf den Rest
  über 100 000 Euro im Konkurs der Bank, die Berechnung der Zinsen der Bank und die Wirksamkeit der Aufrechnungsvereinbarung.
* Das Verfahren der Auskunft an das Finanzamt (§ 8 KontRegG) und wie die Bank die Identität der Schwester prüft (FM-GwG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.15 (fiktiv): Bankenkonkurs, Sparbuch, Bankgeheimnis | `hanna_gedeckt`, `hanna_frist`, `schwester_sparbuch`, `schwester_meldung`, `finanzamt_und_nachbar`

namespace AustrianLawLean.Faelle.Bankkonto

open Grundlagen
open ESAEG.Deckung ESAEG.Erstattung

/-- Hannas Konten bei der Alpenbank: Girokonto 40 000 Euro, Sparbuch 90 000 Euro, Anteil am Gemeinschaftskonto
    (60 000 Euro, zwei Einleger, gleiche Teile). -/
def hannaKonten : List Konto :=
  [⟨4000000, true⟩, ⟨9000000, true⟩, ⟨gemeinschaftsanteilCent 6000000 2 none, true⟩]

/-- Hanna: 160 000 Euro erstattungsfähig, nach Aufrechnung der fälligen 10 000 Euro 150 000 Euro, gedeckt 100 000 Euro;
    mit 500 Euro Zinsen bleibt es bei 100 000 Euro. -/
theorem hanna_gedeckt :
    gemeinschaftsanteilCent 6000000 2 none = 3000000 ∧
    erstattungsfaehigCent hannaKonten = 16000000 ∧
    zaehlendCent (erstattungsfaehigCent hannaKonten) 1000000 true = 15000000 ∧
    gedeckt (zaehlendCent (erstattungsfaehigCent hannaKonten) 1000000 true) = 10000000 ∧
    erstattungCent (zaehlendCent (erstattungsfaehigCent hannaKonten) 1000000 true) 0 false 50000 = 10000000 := by
  decide

/-- Ohne Information über die Aufrechnung zählen die vollen 160 000 Euro; gedeckt sind trotzdem 100 000 Euro. -/
theorem hanna_ohne_information :
    zaehlendCent (erstattungsfaehigCent hannaKonten) 1000000 false = 16000000 ∧
    gedeckt (zaehlendCent (erstattungsfaehigCent hannaKonten) 1000000 false) = 10000000 := by
  decide

/-- Bei 105 000 Euro Guthaben und 10 000 Euro Verbindlichkeit macht die Information den Unterschied: mit ihr gedeckt 95 000 Euro,
    ohne sie 100 000 Euro. -/
theorem unterschied_bei_105000 :
    gedeckt (zaehlendCent 10500000 1000000 true) = 9500000 ∧ gedeckt (zaehlendCent 10500000 1000000 false) = 10000000 := by
  decide

/-- Die Auszahlung ist am Freitag, 18. Dezember 2026, fällig (sieben Arbeitstage nach dem 9. Dezember 2026). -/
theorem hanna_frist :
    auszahlungsfrist [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] ⟨2026, 12, 9⟩ false none = .binnenArbeitstagen ⟨2026, 12, 18⟩ := by
  decide

open BWG.Sparbuch in
/-- Das Sparbuch der Schwester: ohne Namen, 15 020 Euro nur durch Zinsen erreicht, identifizierte Vorlegerin mit Losungswort. -/
theorem schwester_sparbuch :
    auszahlung ⟨1502000, false⟩ ⟨true, true, false, false, true, false, true, false, false, false⟩ = .gegenLosungswort := by
  decide

open BWG.Sparbuch in
/-- Wäre die Schwelle durch eine Einzahlung erreicht worden, genügt das Losungswort nicht. -/
theorem schwester_nach_einzahlung :
    auszahlung ⟨1502000, false⟩ ⟨true, true, false, false, true, false, false, false, false, false⟩ = .nichtBerechtigt := by
  decide

set_option maxRecDepth 8192 in
/-- Meldung und Sperre: Antrag am 9. Februar 2027, Auszahlung frühestens am 17. Februar 2027. -/
theorem schwester_meldung :
    FMGwG.Meldung.sparauszahlung false 1502000 ⟨2027, 2, 9⟩ none = .meldenAuszahlungFruehestens ⟨2027, 2, 17⟩ := by
  decide

open BWG.Bankgeheimnis in
/-- Das Finanzamt darf Auskunft bekommen (§ 8 KontRegG), der Nachbar nicht, auch nicht mit nur mündlicher Zustimmung. -/
theorem finanzamt_und_nachbar :
    pruefung { dritterOhneGrund with anfrager := .abgabenbehoerde, massgabeErfuellt := true } = .darfOffenbaren (.abs2 11) ∧
    pruefung dritterOhneGrund = .geheimnisGilt ∧
    pruefung { dritterOhneGrund with zustimmung :=
      { vorhanden := true, ausdruecklich := true, faelleUmschrieben := true, form := .formlos,
        fernkommunikationVereinbart := false } } = .geheimnisGilt := by
  decide

end AustrianLawLean.Faelle.Bankkonto
