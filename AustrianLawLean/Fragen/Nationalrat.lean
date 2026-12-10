import AustrianLawLean.GOGNR.Minderheitsrechte
import AustrianLawLean.GOGNR.Beschluesse
import AustrianLawLean.GOGNR.Anfragen
import AustrianLawLean.BezugeG.Ruhebezug

/-!
# Fragen: Nationalrat und Politikerbezüge

Beispielfragen an die Module von AP 169 (Geschäftsordnungsgesetz 1975, GOG-NR, und Bezüge: Bundesbezügegesetz, Bezügegesetz 1972,
BezBegrBVG). Die Antworten gelten im Modell (siehe Dateikopf der Module). Beträge der Bezüge sind **Grundbeträge** des Gesetzes
oder frei gewählte Beispielwerte; der geltende Ausgangsbetrag steht in einer Kundmachung des Rechnungshofpräsidenten, die das
Modell nicht kennt (und der seit 2024 nach Gruppen der Organe verschieden ist, siehe `BezugeG/Pyramide.lean`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Nationalrat

/-! ## Untersuchungsausschuss auf Verlangen -/

open GOGNR.Minderheitsrechte in
/-- **Frage:** Im Nationalrat sitzen 183 Abgeordnete. 45 von ihnen verlangen die Einsetzung eines Untersuchungsausschusses.
    Reicht das? **Antwort:** Nein, es braucht ein Viertel der Mitglieder: 46 Abgeordnete (§ 33 Abs 1 GOG-NR, aufgerundet; 183 geteilt
    durch vier sind 45,75). Mit 46 ist das Verlangen gültig (`erforderlich_grenze`). -/
theorem frage_untersuchungsausschuss :
    ausgeuebt .untersuchungsausschussVerlangen 45 = false ∧ ausgeuebt .untersuchungsausschussVerlangen 46 = true := by
  decide

/-! ## Verfassungsgesetz im Nationalrat -/

open GOGNR.Beschluesse in
/-- **Frage:** 120 Abgeordnete sind anwesend; ein Verfassungsgesetz bekommt 80 Ja- und 40 Nein-Stimmen. Ist es beschlossen?
    **Antwort:** Ja, die Anwesenheit der Hälfte der Mitglieder (92) ist gegeben und 80 von 120 abgegebenen Stimmen sind genau zwei
    Drittel (§ 82 Abs 2 Z 1 GOG-NR, Art 44 Abs 1 B-VG). Mit 79 Ja- zu 41 Nein-Stimmen wäre es nicht beschlossen (`zweidrittel_grenze`);
    mit nur 91 Anwesenden auch nicht. -/
theorem frage_verfassungsgesetz :
    erfuellt .verfassung 120 80 40 = true ∧ erfuellt .verfassung 120 79 41 = false ∧ erfuellt .verfassung 91 80 11 = false := by
  decide

/-! ## Frist für die Beantwortung einer Anfrage -/

open GOGNR.Anfragen in
/-- **Frage:** Fünf Abgeordnete haben am 31. Dezember 2026 eine schriftliche Anfrage übergeben. Die Bundesministerin antwortet am
    1. März 2027. Ist das rechtzeitig? **Antwort:** Nein, die Frist von zwei Monaten (§ 91 Abs 4 GOG-NR) endet nach der Klemmregel am
    28. Februar 2027; am 28. Februar wäre die Antwort rechtzeitig (`beantwortung_zwei_monate`). Welche Folge die Verspätung
    hat, sagt das Gesetz nicht; das Modell trifft dazu keine Aussage. -/
theorem frage_anfrage_frist :
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = false ∧ rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true := by
  decide

/-! ## Aktuelle Stunde -/

open GOGNR.Anfragen in
/-- **Frage:** Die Plenarberatungen beginnen am Donnerstag, dem 9. Dezember 2027, um 10:00 Uhr. Der 8. Dezember (Mariä
    Empfängnis) ist ein Feiertag. Fünf Abgeordnete verlangen eine Aktuelle Stunde schriftlich am Montag, dem 6. Dezember 2027,
    um 10:00 Uhr. Rechtzeitig? **Antwort:** Ja, in der Lesart des Modells: Samstage, Sonntage und Feiertage zählen für die 48 Stunden
    nicht (§ 97a Abs 1 GOG-NR); gezählt sind der Montag ab 10:00 Uhr (14 Stunden), der Dienstag (24 Stunden) und der Donnerstag
    bis 10:00 Uhr (zehn Stunden), zusammen 48 Stunden. Um 10:01 Uhr wäre es zu spät (`aktuelle_stunde_48_stunden`). Wie ein Verlangen an
    einem Feiertag zu behandeln wäre, regelt das Gesetz nicht. -/
theorem frage_aktuelle_stunde :
    aktuelleStundeVerlangt achterDezember 5 (⟨2027, 12, 6⟩, 600) (⟨2027, 12, 9⟩, 600) = true ∧
    aktuelleStundeVerlangt achterDezember 5 (⟨2027, 12, 6⟩, 601) (⟨2027, 12, 9⟩, 600) = false := by
  decide +kernel

/-! ## Ruhebezug nach dem Bezügegesetz 1972 -/

open BezugeG.Ruhebezug in
/-- **Frage:** Ich werde im Herbst 2027 erstmals Abgeordneter zum Nationalrat. Kann ich später einen Ruhebezug nach dem
    Bezügegesetz 1972 erwerben, wenn ich zehn Jahre im Amt bin? **Antwort:** Nein, einen Anspruch auf Ruhebezug nach dem Bezügegesetz können nur
    noch Personen erwerben, die zum Ablauf des 31. Juli 1997 schon zehn Jahre ruhebezugsfähige Gesamtzeit hatten (§ 49e Abs 1
    Bezügegesetz); wer später erstmals eine Funktion ausübt, fällt unter das Bundesbezügegesetz (§ 49h Abs 1 Z 2, VfGH B489/07). Der Bund
    zahlt für solche Organe stattdessen den Anrechnungsbetrag an den Pensionsversicherungsträger (`BezugeG/Pensionsbeitrag.lean`). -/
theorem frage_ruhebezug_neu :
    ruhebezugErwerbbar 0 0 = false ∧ ruhebezugErwerbbar 120 0 = true := by
  decide

end AustrianLawLean.Fragen.Nationalrat
