import AustrianLawLean.OoeAufzG.Verfahren
import AustrianLawLean.TirAufzHG.Verfahren
import AustrianLawLean.NOeAufzO.Verfahren

/-!
# Fragen zum Einbau und Umbau von Aufzügen in Wien, Oberösterreich, Tirol und Niederösterreich

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufzuegeVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie wollen 2027 in Ihrem Haus in Wien die Förderhöhe eines Aufzugs um einen Meter verkürzen. Ist das schon wegen
    der Förderhöhe eine wesentliche Änderung?
    **Antwort:** Nein, in Wien zählt bei der Förderhöhe nur eine Erhöhung um mehr als 25 cm. Andere Gründe im Wiener Aufzugsgesetz
    können trotzdem zutreffen. -/
theorem wien_foerderhoehe_verkuerzt :
    WrAufzG.Verfahren.wesentlich ⟨2027, 1, 1⟩ (.foerderhoehe 9000 8000) = some false := by decide

/-- **Frage:** Sie wollen Ihren neuen Aufzug in Wien ohne Wartefrist in Betrieb nehmen. Genügt die vollständig belegte Anzeige
    mit dem Gutachten über die Abnahmeprüfung?
    **Antwort:** Ja, für die Anzeige und die Prüfung genügt das in Wien. Sie brauchen aber außerdem eine Aufzugswärterin, einen
    Aufzugswärter oder ein Betreuungsunternehmen. Fehlt das, ist der Aufzug zu sperren. -/
theorem wien_betrieb_mit_anzeige : WrAufzG.Verfahren.betriebZulaessig ⟨2027, 1, 1⟩ true true = some true := by decide

/-- **Frage:** Ihre Anzeige für einen neuen Aufzug in Oberösterreich war am Montag, 4. Jänner 2027, vollständig, und die Behörde
    untersagt nichts. Dürfen Sie am Dienstag, 2. März 2027, mit dem Bau beginnen?
    **Antwort:** Ja, in Oberösterreich sind die acht Wochen am 1. März abgelaufen. Ohne Untersagung darf dann begonnen werden,
    wenn keine anderen Vorschriften dagegen sprechen. -/
theorem ooe_baubeginn_nach_frist :
    OoeAufzG.Verfahren.baubeginn ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ false false = some .ja := by decide +kernel

/-- **Frage:** Sie bauen in Oberösterreich einen handbetriebenen Aufzug nur für Güter mit 25 kg Tragkraft ein, der nicht in den
    Unterlagen eines Gebäudevorhabens steht. Entfällt die Anzeige?
    **Antwort:** Nein, in Oberösterreich reicht die Ausnahme für kleine Güteraufzüge nur bis 20 kg. Sie brauchen eine eigene
    Anzeige. -/
theorem ooe_gueteraufzug_25kg :
    OoeAufzG.Verfahren.verfahren ⟨2027, 1, 1⟩ true true 25 false = some .anzeige := by decide

/-- **Frage:** Sie wollen in Tirol die Geschwindigkeit eines Aufzugs um 20 Prozent senken. Ist das eine wesentliche Änderung?
    **Antwort:** Ja, in Tirol ist jede Änderung der Geschwindigkeit um mehr als 10 Prozent wesentlich. -/
theorem tir_langsamer :
    TirAufzHG.Verfahren.wesentlich ⟨2027, 1, 1⟩ (.geschwindigkeit 1000 800) = some .ja := by decide

/-- **Frage:** Sie ändern in Tirol etwas an einem Aufzug, das die gesetzliche Liste der wesentlichen Änderungen nicht nennt. Ist die
    Änderung dann sicher unwesentlich?
    **Antwort:** Offen, denn die Tiroler Liste nennt nur Beispiele. Auch etwas anderes kann wesentlich sein. -/
theorem tir_nicht_genannt : TirAufzHG.Verfahren.wesentlich ⟨2027, 1, 1⟩ .sonstige = some .offen := by decide

/-- **Frage:** Sie bauen 2027 in Niederösterreich einen Aufzug in eine gewerbliche Betriebsanlage ein, für die das Gewerberecht gilt.
    Brauchen Sie dafür eine Baubewilligung nach der Aufzugsordnung?
    **Antwort:** Nein, in Niederösterreich ist diese Bewilligung seit 1. Jänner 2026 nicht mehr nötig. Bis Ende 2025 war sie nötig. -/
theorem noe_betriebsanlage :
    NOeAufzO.Verfahren.bewilligungspflichtig ⟨2027, 1, 1⟩ true .einbau = some .nein := by decide

/-- **Frage:** Bei der Abnahme Ihres Aufzugs in Niederösterreich findet sich ein Mangel, der die Betriebssicherheit gefährdet. Geht
    die Prüfung einfach weiter?
    **Antwort:** Nein, in Niederösterreich wird die Abnahmeprüfung dann unterbrochen. Sie geht erst nach der Behebung weiter. -/
theorem noe_abnahme_mangel : NOeAufzO.Verfahren.abnahme ⟨2027, 1, 1⟩ true true false = some .unterbrochen := by decide

end AustrianLawLean.Fragen.AufzuegeVerfahren
