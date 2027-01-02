import AustrianLawLean.WrOelG.Lagerung

/-!
# Fragen: Heizöl-Lagerung im Freien in Wien

Beispielfragen an das Modul `WrOelG.Lagerung` (Wiener Ölfeuerungsgesetz 2006, § 10 und § 24 Abs 3 und 4). Die Antworten gelten in der Fassung vom 2. Jänner 2027.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrOelG

open AustrianLawLean.WrOelG.Lagerung

/-- **Frage:** Ich lagere in Wien im Industriegebiet 150 000 Liter Heizöl oberirdisch im Freien, 5 m von einer öffnungslosen Brandabschnittswand (mindestens A2) und 25 m von der Nachbargrenze; Bundesrecht wie das Gewerberecht und andere Landesgesetze gelten für die Anlage nicht. Passen die Abstände?
    **Antwort:** Ja, Ort und diese Abstände passen; bei 4 m zur Wand wäre es nein. Auffangwanne und Aufstellung sind damit noch nicht geprüft (§ 10 Abs 1 lit b Z 1, Abs 2). Fällt die Anlage unter Bundesrecht oder ein anderes Landesgesetz, gilt dieses Gesetz für sie nicht (§ 1 Abs 1). -/
theorem frage_aussen_abstand :
    aussenErgebnis ⟨false, 150000, true, some 5, none, none, none, none, 25, true⟩ = .zulaessig ∧
    aussenErgebnis ⟨false, 150000, true, some 4, none, none, none, none, 25, true⟩ = .unzulaessig ∧
    aussenErgebnis ⟨true, 150000, true, some 5, none, none, none, none, 25, true⟩ = .gesetzNichtAnwendbar := by
  decide

/-- **Frage:** Ich möchte in Wien 1 000 Liter Heizöl in einem oberirdischen Behälter im Garten eines Wohnhauses lagern; der Garten liegt nicht im Industriegebiet. Ist das erlaubt?
    **Antwort:** Nein. Außerhalb von Gebäuden darf Öl in oberirdischen Lagerbehältern nur im Industriegebiet, auf Lagerplätzen und Ländeflächen gelagert werden (§ 10 Abs 1). -/
theorem frage_garten :
    aussenErgebnis ⟨false, 1000, false, none, none, none, none, none, 20, true⟩ = .unzulaessig := by
  decide

/-- **Frage:** Ich habe in Wien ein Haus aus dem Jahr 1985 mit einem oberirdischen Öllager im Freien, das seit damals rechtmäßig besteht. Muss ich das Lager nach dem Wiener Ölfeuerungsgesetz 2006 umbauen?
    **Antwort:** Das ist offen. Die Abstandsregel für neue Lager gilt für eine rechtmäßig bestehende Anlage nicht, solange weder Nennwärmeleistung noch Lagermenge vergrößert werden, aber einige Pflichten zu Betrieb, Mängeln, Befüllen, Brandschutz und Auflassung gelten auch für sie (§ 24 Abs 3 und 4). Bis fünf Jahre nach dem Inkrafttreten waren außerdem einwandige unterirdische Behälter und nicht einsehbare Leitungen nachzurüsten und Lagerbehälter ohne elektronische Überfüllsicherung damit auszustatten; ob das Zweite auch ein Lager wie Ihres trifft, sagt der Text nicht eindeutig (§ 24 Abs 5). -/
theorem frage_altanlage :
    aussenMitUebergang true false ⟨false, 150000, true, some 5, none, none, none, none, 25, true⟩ = .altanlageNichtAnwendbar ∧
    aussenMitUebergang true true ⟨false, 150000, true, some 5, none, none, none, none, 25, true⟩ = .zulaessig := by
  decide

end AustrianLawLean.Fragen.WrOelG
