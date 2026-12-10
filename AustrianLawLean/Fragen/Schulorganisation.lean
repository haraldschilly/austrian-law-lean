import AustrianLawLean.SchOG.Zugang
import AustrianLawLean.SchOG.Mindestzahlen
import AustrianLawLean.SchOG.Festlegung
import AustrianLawLean.SchOG.Schulversuche

/-!
# Fragen: Schulorganisationsgesetz

Beispielfragen an die Module von AP 165 (`SchOG.Zugang`, `SchOG.Festlegung`, `SchOG.Mindestzahlen`, `SchOG.Schulversuche`). Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schulorganisation

/-! ## Aufnahme in die AHS -/

open SchOG.Zugang in
/-- **Frage:** Mein Kind hat in der 4. Klasse der Volksschule in Mathematik ein „Befriedigend“, in Deutsch (mit Lesen und Schreiben) ein „Gut“. Kann es ohne Aufnahmsprüfung in die 1. Klasse der AHS?
    **Antwort:** Nein, nicht von selbst: Mit „Befriedigend“ gibt es die Aufnahme ohne Prüfung nur, wenn die Schulkonferenz der Volksschule feststellt, dass das Kind aufgrund seiner sonstigen Leistungen mit großer Wahrscheinlichkeit den Anforderungen der AHS genügen wird; sonst ist eine Aufnahmsprüfung abzulegen (§ 40 Abs 1 SchOG). Mit dieser Feststellung entfällt die Aufnahmsprüfung. -/
theorem frage_ahs_befriedigend :
    ahsErsteKlasse (regelBewerber .gut .befriedigend false) = .aufnahmsprueungAbzulegen ∧
    ahsErsteKlasse (regelBewerber .gut .befriedigend true) = .erfuellt := by
  decide

/-! ## Klassenschülerzahl -/

open SchOG.Festlegung in
/-- **Frage:** Unsere Volksschulklasse hat 27 Kinder. Sagt das Schulorganisationsgesetz, wie viele Kinder in einer Klasse höchstens sein dürfen?
    **Antwort:** Nein, seit 1. September 2018 nicht mehr: Die Schulleitung legt die Klassenschülerzahl fest, unter Bedachtnahme auf Pädagogik, Sicherheit, Förderbedarf, Raum und die zugeteilten Lehrpersonalressourcen (§ 14 SchOG). Vom 1. September 2008 bis 31. August 2018 galt in der Volksschule ein Richtwert von 25 und eine Mindestzahl von 10; für die Berechnung und Zuweisung der Lehrpersonalressourcen gilt die Fassung vom 31. August 2018 weiter (§ 8a Abs 3 SchOG), das ist aber keine Grenze für die einzelne Klasse. -/
theorem frage_klassenschuelerzahl :
    lageAm ⟨2026, 12, 9⟩ .volksschule 27 = .keinGesetzlicherWert ∧
    klassenschuelerzahlZustaendig .grundschule = .schulleitung ∧
    lageAm ⟨2018, 8, 31⟩ .volksschule 27 = .richtwertUeberschritten := by
  decide

/-! ## Tagesbetreuung -/

open SchOG.Mindestzahlen in
/-- **Frage:** An unserer Volksschule haben sich 13 Kinder für die Nachmittagsbetreuung angemeldet. Muss die Schule die Tagesbetreuung jedenfalls einrichten?
    **Antwort:** Nein, im Modell nicht ohne Weiteres: Jedenfalls zu führen ist sie ab 15 angemeldeten Schülern; ab 12 nur, wenn sonst keine schulische Tagesbetreuung zustande käme (§ 8d Abs 3 SchOG, Grundsatzbestimmung für öffentliche allgemeinbildende Pflichtschulen). Unter 15 folgt aus dieser Regel keine Pflicht, das heißt aber nicht, dass sie verboten wäre. Lesart: Der Wortlaut nennt die 12 „auch bei schulartenübergreifender Führung“; das Modell wendet sie auf jede Führung an, ob sie nur für die schulartenübergreifende gilt, ist offen. Da die Bestimmung eine Grundsatzbestimmung ist, regeln die Ausführungsgesetze der Länder das Nähere (nicht modelliert). -/
theorem frage_tagesbetreuung :
    tagesbetreuung 13 false = .nichtAusDieserRegel ∧ tagesbetreuung 13 true = .jedenfallsZuFuehren ∧
    tagesbetreuung 15 false = .jedenfallsZuFuehren := by
  decide

/-! ## Ethikunterricht -/

open SchOG.Mindestzahlen in
/-- **Frage:** In meiner Klasse einer AHS nehmen nur 7 Schülerinnen und Schüler am Ethikunterricht teil, in der Parallelklasse derselben Schulstufe 2 und in einer anderen Klasse der Schule 1. Muss der Ethikunterricht für uns entfallen?
    **Antwort:** Nein: Sind weniger als zehn Schüler einer Klasse zum Ethikunterricht verpflichtet, werden sie zunächst mit anderen Klassen der gleichen Schulstufe, dann mit anderen Klassen der Schule und schließlich mit anderen Schulen zusammengezogen, bis es mindestens zehn sind (§ 43 Abs 3 SchOG). Hier genügen mit den anderen Klassen der Schule gerade zehn. -/
theorem frage_ethik :
    ethikGruppe 7 2 1 0 = .mitSchule ∧ ethikGruppe 7 2 0 0 = .nichtErreichbar := by
  decide

/-! ## Schulversuche -/

open SchOG.Schulversuche in
/-- **Frage:** Eine Mittelschule mit vier Schulstufen führt seit zehn Schuljahren einen Schulversuch. Darf er noch ein Schuljahr länger, also elf Schuljahre dauern?
    **Antwort:** Ja, aber nur mit der einmaligen Verlängerung um zwei Schuljahre: Die Dauer darf das Doppelte der Zahl der Schulstufen (hier acht) zuzüglich zwei Schuljahre nicht übersteigen, also zehn; mit der einmaligen Verlängerung zwölf (§ 7 Abs 3 SchOG). Dreizehn wären auch dann zu viel. -/
theorem frage_schulversuch_dauer :
    hoechstdauer 4 false = 10 ∧ hoechstdauer 4 true = 12 ∧ decide (11 ≤ hoechstdauer 4 true) = true ∧
    decide (13 ≤ hoechstdauer 4 true) = false := by
  decide

end AustrianLawLean.Fragen.Schulorganisation
