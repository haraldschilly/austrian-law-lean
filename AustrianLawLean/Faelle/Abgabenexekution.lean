import AustrianLawLean.AbgEO.Vollstreckbarkeit
import AustrianLawLean.AbgEO.Forderungen
import AustrianLawLean.AbgEO.Freibetrag
import AustrianLawLean.AbgEO.Verkauf
import AustrianLawLean.AbgEO.Gebuehren
import AustrianLawLean.AbgEO.Rechtsmittel

/-!
# Fall: Der Abgabenrückstand, die Gehaltspfändung und die Versteigerung

**Fiktiver Fall zur Veranschaulichung, keine Entscheidung und kein Ausschnitt aus einer Akte.** Alle Rollen, Daten und Zahlen
sind erfunden; Personen werden nur durch ihre Rolle bezeichnet.

## Sachverhalt

Der Abgabenschuldner, Arbeitnehmer mit einem Nebengewerbe, schuldet dem Finanzamt 5 000 Euro Umsatzsteuer, die er trotz Fälligkeit nicht bezahlt hat.
Das Finanzamt gibt die Mahnung am Freitag, dem 4. Dezember 2026, zur Post. Nach Ablauf der Mahnfrist und mit einem vollständigen Rückstandsausweis (Name und
Anschrift, nach Schuldigkeiten zergliederter Betrag, Vollstreckbarkeitsklausel) pfändet es am Montag, dem 4. Jänner 2027, das Gehalt beim Arbeitgeber: Das
Zahlungsverbot wird dem Arbeitgeber an diesem Tag zugestellt, zugleich ergeht der Auftrag, sich binnen vier Wochen über die Forderung zu erklären (§ 70 AbgEO).
Der Schuldner verdient netto 2 400 Euro im Monat (Berechnungsgrundlage), bekommt Sonderzahlungen und ist für zwei Kinder unterhaltspflichtig; Richtsatz 2026,
1 308,39 Euro (Annahme: Für 2027 ist der Anpassungsfaktor kundgemacht, der Richtsatz 2027 aber im RIS noch nicht gefunden; der Fall rechnet trotz der Pfändung im Jahr 2027 mit dem Richtsatz 2026).
Am 11. Jänner 2027 wird dem Arbeitgeber das Zahlungsverbot einer Gemeinde zugestellt, die 3 000 Euro an Abgaben vom Schuldner fordert (nach § 2 AbgEO sinngemäß). Am Montag, dem
8. Februar 2027, pfändet das Finanzamt außerdem bewegliche Sachen des Schuldners. Der Schuldner will die Überweisung der Gehaltsforderung bekämpfen und
beantragt, nachdem die Pfändung vollzogen war, Zahlungserleichterung.

Wie viel des Gehalts darf das Finanzamt pfänden, wer bekommt es zuerst, wann darf das Finanzamt überweisen lassen, wann versteigern und was bekommt es aus dem
Erlös? Und kann der Schuldner sich wehren?

## Was der Fall zeigt

* **Die Mahnfrist (§ 227 Abs 2, § 230 Abs 1 BAO):** Die Mahnung gilt als am Montag, dem 7. Dezember 2026, zugestellt; die zwei Wochen enden am Montag,
  dem 21. Dezember; am 4. Jänner 2027 ist die Mahnfrist ungenützt abgelaufen und die Einleitung der Pfändung zulässig. Ein vollständiger Rückstandsausweis
  ist tauglich (`mahnung_im_fall`).
* **Der pfändbare Betrag (§ 53 AbgEO iVm § 291a EO):** Bei 2 400 Euro, zwei Unterhaltsberechtigten und Sonderzahlungen sind 285 Euro im Monat pfändbar
  (`lohn_im_fall`, Anschluss an `EO.Existenzminimum`).
* **Der Rang (§ 65 Abs 3, § 69 Abs 2 AbgEO):** Das Finanzamt hat sein Zahlungsverbot am 4. Jänner zugestellt, die Gemeinde am 11. Jänner; vom pfändbaren Betrag
  bekommt zuerst das Finanzamt, die Gemeinde erst, wenn dessen Forderung (5 000 Euro) gedeckt ist: 285 Euro und 0 Euro (`rang_im_fall`).
* **Die Fristen des Drittschuldners (§ 70 Abs 1, § 71 Abs 1 AbgEO):** Die Erklärung des Arbeitgebers ist bis Montag, den 1. Februar 2027, fällig; mit der Überweisung
  wartet das Finanzamt bis zum Ablauf der Frist, frühestens am 2. Februar 2027 (`drittschuldner_im_fall`).
* **Die Versteigerung (§ 41, § 26, § 51 AbgEO):** Nach der Pfändung am 8. Februar 2027 darf ohne Ausnahmegrund erst nach Ablauf von drei Wochen, also frühestens am
  2. März 2027, versteigert werden. Die Gebühren betragen 50 Euro (Pfändung, 1 % von 5 000 Euro) und 75 Euro (Versteigerung, 1½ %). Bei einem Erlös von 1 200 Euro
  und Versteigerungs- und Schätzungskosten von 100 Euro gehen 125 Euro an die Gebühren und 975 Euro auf die Forderung (`versteigerung_im_fall`). Die Lohnpfändung bleibt
  hier außer Betracht.
* **Der Rechtsschutz (§§ 18, 77 AbgEO):** Gegen die Überweisung der Forderung steht kein Rechtsmittel offen (§ 77 Abs 1 Z 3); gegen den Pfändungsbescheid schon.
  Die Aufschiebung kommt in Betracht, weil das Ansuchen um Zahlungserleichterung nach Beginn des Vollzugs eingebracht wurde (§ 18 Z 7); ob sie bewilligt
  wird, ist Ermessen der Behörde (`rechtsschutz_im_fall`).

## Verwendete Normen

RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: AbgEO § 18 (`NOR40246264`), § 26, § 41 (`NOR12042277`), § 51
(`NOR40218081`), § 53 (`NOR40246267`), § 65 (`NOR40218089`), § 69 (`NOR40218091`), § 70 (`NOR40218092`), § 71 (`NOR40218093`), § 77 (`NOR40218096`);
BAO § 227 (`NOR40246311`, ab 1. Jänner 2027 `NOR40274686`, Abs 2 unverändert), § 229 und § 230 (ohne künftige Fassung).

## Nicht modelliert

* Die Berechnung der Berechnungsgrundlage und des Richtsatzes 2027 (Richtsatz-Verordnung im RIS noch nicht gefunden; der Fall nimmt den Richtsatz 2026 an), die Unterhaltsexekution, die Gebühren der Verwahrung und die Ermessensentscheidung
  der Behörde über die Aufschiebung und deren Dauer.
* Das Verhältnis der Lohnpfändung zur Sachenpfändung (Anrechnung der Zahlungen auf die Abgabenschuld) und die Haftung des Arbeitgebers.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Abgabenexekution

open AustrianLawLean.AVG.Fristen (kalender2026 tagNr)

/-- Teil 1: Mahnung am 4. Dezember 2026: Die Mahnfrist endet am 21. Dezember 2026, am 4. Jänner 2027 ist sie abgelaufen und die Einleitung zulässig; der
    Rückstandsausweis mit allen Angaben ist tauglich. -/
theorem mahnung_im_fall :
    AbgEO.Vollstreckbarkeit.mahnfristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2026 12 21 ∧
    AbgEO.Vollstreckbarkeit.mahnfristAbgelaufen kalender2026 ⟨2026, 12, 4⟩ (tagNr 2027 1 4) = true ∧
    AbgEO.Vollstreckbarkeit.einbringung
      { AbgEO.Vollstreckbarkeit.frei with mahnung := .erforderlichAbgelaufen } .einleiten = .zulaessig ∧
    AbgEO.Vollstreckbarkeit.Rueckstandsausweis.pruefe ⟨true, true, true⟩ = .tauglich := by
  decide

/-- Teil 2: 2 400 Euro Berechnungsgrundlage, zwei Unterhaltsberechtigte, Sonderzahlungen: 285 Euro pfändbar, 2 115 Euro unpfändbar. -/
theorem lohn_im_fall :
    AbgEO.Freibetrag.pfaendbarMonat EO.Existenzminimum.richtsatz2026 true 2 240000 = 28500 ∧
    EO.Existenzminimum.freibetrag .monat EO.Existenzminimum.richtsatz2026 true 2 240000 = 211500 := by
  decide

/-- Teil 3: Das Finanzamt (5 000 Euro, Zustellung am 4. Jänner 2027) geht der Gemeinde (3 000 Euro, Zustellung am 11. Jänner) vor: Aus dem pfändbaren Betrag von
    285 Euro bekommt das Finanzamt 285 Euro, die Gemeinde nichts. Am selben Tag zugestellt, würden beide nach dem Verhältnis der Gesamtbeträge (5 000 zu 3 000 Euro)
    bekommen: 178,12 Euro und 106,87 Euro (abgerundet). -/
theorem rang_im_fall :
    let fa : AbgEO.Forderungen.Anspruch := ⟨1, tagNr 2027 1 4, 500000⟩
    let gemeinde : AbgEO.Forderungen.Anspruch := ⟨2, tagNr 2027 1 11, 300000⟩
    let gemeinde' : AbgEO.Forderungen.Anspruch := ⟨2, tagNr 2027 1 4, 300000⟩
    AbgEO.Forderungen.zuteilung 28500 fa [gemeinde] = 28500 ∧ AbgEO.Forderungen.zuteilung 28500 gemeinde [fa] = 0 ∧
    AbgEO.Forderungen.zuteilung 28500 fa [gemeinde'] = 17812 ∧ AbgEO.Forderungen.zuteilung 28500 gemeinde' [fa] = 10687 := by
  decide

/-- Teil 4: Auftrag am 4. Jänner 2027 zugestellt: Die Erklärungsfrist endet am 1. Februar 2027, die Überweisung ist frühestens am 2. Februar 2027 möglich. -/
theorem drittschuldner_im_fall :
    AbgEO.Forderungen.erklaerungsfristEnde kalender2026 ⟨2027, 1, 4⟩ = tagNr 2027 2 1 ∧
    AbgEO.Forderungen.ueberweisungFruehestens kalender2026 (some ⟨2027, 1, 4⟩) (tagNr 2027 1 4) = tagNr 2027 2 2 := by
  decide

/-- Teil 5: Pfändung am 8. Februar 2027: Am 1. März zu früh, am 2. März zulässig. Pfändungsgebühr 50 Euro, Versteigerungsgebühr 75 Euro; aus 1 200 Euro Erlös
    abzüglich 100 Euro Kosten gehen 125 Euro an die Gebühren und 975 Euro auf die Forderung (5 000 Euro). -/
theorem versteigerung_im_fall :
    AbgEO.Verkauf.versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 3 1) none = .zuFrueh (tagNr 2027 3 1) ∧
    AbgEO.Verkauf.versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 3 2) none = .zulaessig ∧
    AbgEO.Gebuehren.pfaendungsgebuehr 500000 = 5000 ∧ AbgEO.Gebuehren.versteigerungsgebuehr 500000 = 7500 ∧
    AbgEO.Gebuehren.verwendung 120000 10000 12500 500000 = ⟨12500, 97500, 0⟩ := by
  decide

/-- Teil 6: Gegen die Überweisung gibt es kein Rechtsmittel, gegen den Pfändungsbescheid schon; die Aufschiebung ist mit dem nach Beginn des Vollzugs eingebrachten
    Ansuchen um Zahlungserleichterung im Ermessen der Behörde, ohne den Zeitpunkt oder ohne Antrag nicht. -/
theorem rechtsschutz_im_fall :
    AbgEO.Rechtsmittel.behelf (.bescheid .ueberweisung) = .keiner ∧
    AbgEO.Rechtsmittel.behelf (.bescheid .pfaendungsbescheid) = .bescheidrechtsmittel ∧
    AbgEO.Rechtsmittel.aufschiebung true { zahlungserleichterungBeantragt := true, nachBeginnDesVollzugs := true } = .ermessen ∧
    AbgEO.Rechtsmittel.aufschiebung true { zahlungserleichterungBeantragt := true } = .unzulaessig ∧
    AbgEO.Rechtsmittel.aufschiebung false { zahlungserleichterungBeantragt := true, nachBeginnDesVollzugs := true } = .unzulaessig := by
  decide

end AustrianLawLean.Faelle.Abgabenexekution
