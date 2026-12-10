import AustrianLawLean.AbgEO.Vollstreckbarkeit
import AustrianLawLean.AbgEO.Verkauf
import AustrianLawLean.AbgEO.Gebuehren
import AustrianLawLean.AbgEO.Forderungen
import AustrianLawLean.AbgEO.Rechtsmittel

/-!
# Fragen: Abgabenexekution

Beispielfragen an die Module von AP 170 (Abgabenexekutionsordnung, AbgEO, mit den Verweisen auf BAO und EO). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Alle Tage und Beträge sind frei gewählte Beispielwerte; der Kalender ist `kalender2026` (Feiertage 2026 und 2027).
Die Frage ist jeweils eine Frage nach dem Gesetz, keine Entscheidung eines Einzelfalls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abgabenexekution

open AustrianLawLean.AVG.Fristen (kalender2026 tagNr)

/-! ## Mahnfrist vor der Pfändung -/

open AbgEO.Vollstreckbarkeit in
/-- **Frage:** Das Finanzamt hat die Mahnung für eine Abgabenschuld am Freitag, dem 4. Dezember 2026, zur Post gegeben. Darf es schon am Montag,
    dem 21. Dezember 2026, mit der Pfändung beginnen? **Antwort:** Nein. Die Zustellung gilt als am dritten Tag nach der Aufgabe erfolgt (Montag,
    7. Dezember), die Mahnfrist von zwei Wochen endet am Montag, dem 21. Dezember (§ 227 Abs 2 BAO); erst nach „ungenütztem Ablauf“ darf eingebracht
    werden (§ 230 Abs 1 BAO), also frühestens am 22. Dezember 2026 (`mahnfrist_beispiele`). Bis dahin ist die Einleitung gehemmt, danach zulässig
    (soweit sonst nichts gehemmt ist). Die Fristrechnung nach § 108 BAO (Beginn nicht mitgerechnet, Verschiebung bei freiem Tag) ist eine Lesart. -/
theorem frage_mahnfrist :
    mahnfristAbgelaufen kalender2026 ⟨2026, 12, 4⟩ (tagNr 2026 12 21) = false ∧
    mahnfristAbgelaufen kalender2026 ⟨2026, 12, 4⟩ (tagNr 2026 12 22) = true ∧
    einbringung { frei with mahnung := .erforderlichOffen } .einleiten = .gehemmt .mahnfrist ∧
    einbringung { frei with mahnung := .erforderlichAbgelaufen } .einleiten = .zulaessig := by
  decide

/-! ## Wartefrist vor der Versteigerung -/

open AbgEO.Verkauf in
/-- **Frage:** Das Finanzamt hat am Montag, dem 8. Februar 2027, bewegliche Sachen gepfändet. Darf es sie am 1. März 2027 versteigern lassen?
    **Antwort:** Nein, wenn kein Ausnahmefall vorliegt. Der Verkauf darf erst nach drei Wochen seit der Pfändung stattfinden (§ 41 AbgEO); die Frist
    endet nach der Fristrechnung der BAO am Montag, dem 1. März 2027, am 2. März ist die Versteigerung zulässig (`versteigerung_grenze`); dass § 41 so zu rechnen ist (und nicht
    „21 Tage Abstand“), ist eine Lesart. Bei
    verderblichen Sachen, beträchtlichem Wertverlust bei Aufschub oder unverhältnismäßigen Aufbewahrungskosten ist der frühere Verkauf zulässig (`ausnahme_hebt_wartefrist_auf`). -/
theorem frage_wartefrist :
    versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 3 1) none = .zuFrueh (tagNr 2027 3 1) ∧
    versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 3 2) none = .zulaessig := by
  decide

/-! ## Pfändungsgebühr -/

open AbgEO.Gebuehren in
/-- **Frage:** Das Finanzamt pfändet wegen einer Abgabenschuld von 800 Euro. Beträgt die Pfändungsgebühr nur 8 Euro (1 %)? **Antwort:** Nein, die
    Gebühr beträgt 10 Euro: Das Gesetz setzt ein Mindestmaß von 10 Euro fest (§ 26 Abs 1 AbgEO). Erst ab 1 000 Euro ist 1 % mehr als das Mindestmaß; bei
    1 001 Euro sind es 10,01 Euro (`gebuehren_mindestmass`). -/
theorem frage_pfaendungsgebuehr :
    pfaendungsgebuehr 80000 = 1000 ∧ pfaendungsgebuehr 100100 = 1001 := by
  decide

/-! ## Rang mehrerer Pfändungen -/

open AbgEO.Forderungen in
/-- **Frage:** Ein Kunde schuldet dem Abgabenschuldner 1 000 Euro für eine Werkleistung (keine Lohnforderung); das Zahlungsverbot des Finanzamts (700 Euro) ist ihm am
    5. Jänner 2027 zugestellt worden, das einer Gemeinde für ihre Abgabenforderung (500 Euro) am 6. Jänner. Wird das Finanzamt zuerst voll befriedigt? **Antwort:** Ja. Der Rang richtet sich nach dem Zeitpunkt, in dem die
    Zahlungsverbote dem Drittschuldner zugekommen sind (§ 69 Abs 2 AbgEO; die Pfändung ist mit der Zustellung an den Drittschuldner bewirkt, § 65 Abs 3): Das
    Finanzamt bekommt 700 Euro, die Gemeinde 300 Euro. Für die Pfändung von Arbeitseinkommen und für das Zusammentreffen mit gerichtlichen Pfändungen gilt das Modell nicht (nicht modelliert). Wären beide am selben Tag zugestellt worden, würde nach dem Verhältnis der Gesamtbeträge verteilt
    (§ 69 Abs 3): 583,33 Euro und 416,66 Euro, jeweils abgerundet (Lesart, `vorrang_beispiele`). -/
theorem frage_rang :
    let fa : Anspruch := ⟨1, tagNr 2027 1 5, 70000⟩
    let gemeinde : Anspruch := ⟨2, tagNr 2027 1 6, 50000⟩
    let gemeinde' : Anspruch := ⟨2, tagNr 2027 1 5, 50000⟩
    zuteilung 100000 fa [gemeinde] = 70000 ∧ zuteilung 100000 gemeinde [fa] = 30000 ∧
    zuteilung 100000 fa [gemeinde'] = 58333 ∧ zuteilung 100000 gemeinde' [fa] = 41666 := by
  decide

/-! ## Rechtsmittel gegen die Überweisung -/

open AbgEO.Rechtsmittel in
/-- **Frage:** Kann der Abgabenschuldner den Bescheid, mit dem das Finanzamt die gepfändete Forderung zur Einziehung überweist, mit einem Rechtsmittel
    bekämpfen? **Antwort:** Nein, § 77 Abs 1 Z 3 AbgEO schließt das Rechtsmittel gegen den Bescheid aus, der die Überweisung verfügt. Gegen den
    Pfändungsbescheid an den Abgabenschuldner schließen §§ 52, 77 das Rechtsmittel nicht aus; nach § 243 BAO steht die Beschwerde offen (Lesart; der Rechtssatz VwGH 95/13/0274 betrifft
    die Berufung nach früherem Recht); wer einen gesetzwidrigen Vollzugsvorgang
    rügen will, hat die Vollzugsbeschwerde (`rechtsmittel_beispiele`, `behelf_beispiele`). -/
theorem frage_rechtsmittel_ueberweisung :
    rechtsmittel .ueberweisung = .unstatthaft ∧ rechtsmittel .pfaendungsbescheid = .nichtAusgeschlossen ∧
    behelf (.bescheid .ueberweisung) = .keiner ∧ behelf .vollzugsvorgang = .vollzugsbeschwerde := by
  decide

end AustrianLawLean.Fragen.Abgabenexekution
