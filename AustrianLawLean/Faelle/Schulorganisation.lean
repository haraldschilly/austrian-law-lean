import AustrianLawLean.SchOG.Zugang
import AustrianLawLean.SchOG.Uebertritt
import AustrianLawLean.SchOG.Erwachsene
import AustrianLawLean.SchOG.Mindestzahlen

/-!
# Fall: Mia und Noah wechseln die Schule

**Ausgedachter Fall (fiktiv).** Personen, Schulen und Noten sind erfunden; es gibt keine Entscheidung dazu.

## Sachverhalt

Mia besucht die 4. Klasse einer Mittelschule und möchte im Herbst in eine allgemeinbildende höhere Schule (AHS) übertreten. Auf ihrem Jahreszeugnis stehen
in den leistungsdifferenzierten Pflichtgegenständen Deutsch „Gut“, Mathematik „Befriedigend“ und Englisch „Sehr gut“; die Klasse hat sie erfolgreich abgeschlossen. Die AHS unterrichtet
Französisch weiterführend, das Mia bisher nicht besucht hat. Mias kleiner Bruder Noah geht in die 4. Stufe der Volksschule und möchte in die 1. Klasse derselben AHS; er hat in Deutsch (mit Lesen und Schreiben) ein „Gut“ und in Mathematik
ein „Befriedigend“. An der Volksschule haben sich 14 Kinder für die Tagesbetreuung angemeldet; sonst gibt es im Ort keine schulische Tagesbetreuung. Die AHS ist überfüllt, ein Schulsprengel ist für sie nicht vorgesehen.
Mias Cousin Jonas, geboren am 12. Dezember 2006, will die Studienberechtigungsprüfung ablegen, mit zwei Pflichtfächern und zwei Wahlfächern.

Muss Mia eine Aufnahmsprüfung ablegen, und aus welchen Fächern? Was ist bei Noah, mit und ohne Befürwortung der Schulkonferenz? Darf die AHS die beiden trotz bestandener Prüfung ablehnen? Muss die Volksschule die
Tagesbetreuung führen? Und ab wann wird Jonas zur Studienberechtigungsprüfung zugelassen?

## Was der Fall zeigt

* **Übertritt aus der Mittelschule (`mia_uebertritt`):** Mit „Gut“ in allen leistungsdifferenzierten Fächern gibt es keine Prüfung (*Lesart:* Der Wortlaut setzt für das höhere und das niedrigere Leistungsniveau dieselbe Schwelle an; das Modell rechnet mit der Note allein und lässt das Leistungsniveau außer Acht, der Fall nennt es nicht; Issue #189, teilweise: ErläutRV 373 BlgNR XXVI. GP, Zu Z 31, liest den Wortlaut ebenso, eine Entscheidung gibt es nicht). Mia verfehlt „Gut“ nur in Mathematik, ist aber auch in Französisch zu prüfen, weil es noch nicht besucht wurde
  (§ 40 Abs 2 und 3 SchOG). Mit „Gut“ in Mathematik und besuchtem Französisch wäre Mia berechtigt.
* **Aufnahme in die 1. Klasse (`noah_aufnahme`):** Mit „Befriedigend“ in Mathematik gibt es die Aufnahme ohne Prüfung nur mit der Feststellung der Schulkonferenz (§ 40 Abs 1); ohne sie die Aufnahmsprüfung.
* **Ablehnung (`ablehnung`):** Die Aufnahme darf nur aus den Gründen des § 4 Abs 2 abgelehnt werden: Aufnahmsbedingungen nicht erfüllt, Schulsprengel nicht angehörig oder Überfüllung bei einer Schule ohne Sprengel. Hier ist es die Überfüllung; hätte die
  AHS einen Sprengel, in dem die Kinder wohnen, wäre die Ablehnung wegen Überfüllung nicht zulässig (Lage zum Sprengel ist Landesrecht und nur Eingabe).
* **Tagesbetreuung (`tagesbetreuung`):** 14 Anmeldungen führen nur bei sonstigem Nichtzustandekommen zu der Pflicht, 15 immer (§ 8d Abs 3). *Lesart:* Das Modell wendet die 12 auf jede Führung an; der Wortlaut nennt sie „auch bei schulartenübergreifender Führung“, ob sie nur dafür gilt, ist offen. Die Bestimmung ist eine Grundsatzbestimmung: Was an der einzelnen Volksschule gilt, regelt das Ausführungsgesetz des Landes (nicht modelliert).
* **Studienberechtigungsprüfung (`jonas`):** Zulassung ab dem 20. Geburtstag (12. Dezember 2026, Lesart: Nach § 903 Satz 1 ABGB gilt das 20. Lebensjahr mit Beginn des Geburtstags als vollendet; das SchOG sagt dazu nichts), ein Tag davor noch nicht; zwei Pflicht- und zwei Wahlfächer sind zulässig, vier Pflichtfächer nicht (§ 8c Abs 2 und 3).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: SchOG § 4 (`NOR40216780`), § 8c (`NOR40264622`), § 8d (`NOR40197611`), § 40 (`NOR40247631`).

## Nicht modelliert

* Landesrecht (Schulsprengel, Ausführungsgesetze zur Tagesbetreuung), die Auswahl bei Überfüllung, das Verfahren der Aufnahmsprüfung, die Beurteilung der Schulkonferenz selbst, die Vorbildung von Jonas (angenommen: nachgewiesen) und die Kosten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Schulorganisation

open AustrianLawLean.Grundlagen AustrianLawLean.SchOG

/-- Mias Zeugnis (4. Klasse Mittelschule): Deutsch Gut, Mathematik Befriedigend, Englisch Sehr gut; Französisch bisher nicht besucht. -/
def miaZeugnis : Uebertritt.Zeugnis :=
  { erfolgreichAbgeschlossen := true,
    relevanteFaecher := [("Deutsch", .gut), ("Mathematik", .befriedigend), ("Englisch", .sehrGut)],
    uebrigeFaecher := [], nichtBesuchtWeiterfuehrend := ["Französisch"] }

/-- Teil 1: Mia prüft in Mathematik und Französisch. Wäre sie in Mathematik „Gut“ und hätte sie Französisch besucht, wäre sie berechtigt. -/
theorem mia_uebertritt :
    Uebertritt.uebertritt (.mittelschule 4) miaZeugnis = .aufnahmsprueung ["Mathematik", "Französisch"] ∧
    Uebertritt.uebertritt (.mittelschule 4)
      { miaZeugnis with relevanteFaecher := [("Deutsch", .gut), ("Mathematik", .gut), ("Englisch", .sehrGut)],
                        nichtBesuchtWeiterfuehrend := [] } = .berechtigt := by
  decide

/-- Teil 2: Noah (4. Stufe Volksschule, Deutsch Gut, Mathematik Befriedigend): ohne Konferenz Aufnahmsprüfung, mit Konferenz erfüllt. -/
theorem noah_aufnahme :
    Zugang.ahsErsteKlasse (Zugang.regelBewerber .gut .befriedigend false) = .aufnahmsprueungAbzulegen ∧
    Zugang.ahsErsteKlasse (Zugang.regelBewerber .gut .befriedigend true) = .erfuellt := by
  decide

/-- Teil 3: Die Ablehnung wegen Überfüllung ist bei einer AHS ohne Sprengel zulässig, mit Sprengel und einem Kind aus dem Sprengel nicht. -/
theorem ablehnung :
    Zugang.darfAblehnen { erfuelltAufnahmsbedingungen := true, sprengel := .keiner, ueberfuellt := true } = true ∧
    Zugang.ablehnungsgruende { erfuelltAufnahmsbedingungen := true, sprengel := .keiner, ueberfuellt := true } =
      [.ueberfuellung] ∧
    Zugang.darfAblehnen { erfuelltAufnahmsbedingungen := true, sprengel := .angehoerig, ueberfuellt := true } = false := by
  decide

/-- Teil 4: 14 Anmeldungen führen nur zur Pflicht, wenn sonst keine schulische Tagesbetreuung zustande käme; 15 immer. -/
theorem tagesbetreuung :
    Mindestzahlen.tagesbetreuung 14 true = .jedenfallsZuFuehren ∧
    Mindestzahlen.tagesbetreuung 14 false = .nichtAusDieserRegel ∧
    Mindestzahlen.tagesbetreuung 15 false = .jedenfallsZuFuehren := by
  decide

/-- Teil 5: Jonas (geboren 12. 12. 2006) wird am 12. 12. 2026 zugelassen, am Tag davor nicht; zwei Pflicht- und zwei Wahlfächer sind
    zulässig, vier Pflichtfächer nicht. -/
theorem jonas :
    Erwachsene.zuzulassen ⟨2006, 12, 12⟩ ⟨2026, 12, 12⟩ true = true ∧
    Erwachsene.zuzulassen ⟨2006, 12, 12⟩ ⟨2026, 12, 11⟩ true = false ∧
    Erwachsene.pruefungsgebieteZulaessig 2 2 = true ∧ Erwachsene.pruefungsgebieteZulaessig 4 0 = false := by
  decide

end AustrianLawLean.Faelle.Schulorganisation
