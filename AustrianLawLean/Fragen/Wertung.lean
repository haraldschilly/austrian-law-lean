import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Abwaegung

/-!
# Fragen: Wertungen und Abwägung

Beispielfragen an die Module von AP 174. Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Fälle sind erfunden und stützen
sich auf keine bestimmte Entscheidung; die Kriterien stammen aus OGH RS0048309 und RS0048300, ihre Richtung („für“ oder „gegen“ die Sittenwidrigkeit) ist
Lesart des Modells (siehe `Grundlagen.Abwaegung`, „Nicht modelliert“). Das Modell vergleicht nur, ob ein Fall in keinem Punkt schwächer ist (Dominanz); den
Ausgleich eines Umstands durch einen anderen, das Wesen des beweglichen Systems (RS0023237), rechnet es nicht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wertung

/-! ## Unbestimmte Begriffe: sittenwidrig, grob fahrlässig -/

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Kann ein Computer entscheiden, ob eine Bürgschaft eines Angehörigen sittenwidrig ist, wenn er kein früheres Urteil kennt?
    **Antwort:** Nein, im Modell bleibt die Wertung offen (das Modell kennt keine Rechenregel, und das Gericht wertet): Ohne ein Präjudiz, das den Fall deckt, kommt weder „ja“ noch „nein“ heraus.
    Gewichte der Kriterien nennt kein gelesener Rechtssatz, und die Abwägung wird nicht ausgerechnet (OGH RS0048309: Gesamtwürdigung). -/
theorem frage_computer_sittenwidrig :
    abwaegung ([] : List (Praejudiz Kriterium)) fallN1 = Grundlagen.Wertung.Wertung.offen := by decide

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Was hilft ein früheres Urteil bei einem ähnlichen Fall?
    **Antwort:** Ja, wenn der neue Fall mindestens so stark für das Ergebnis spricht: Ein früher als sittenwidrig entschiedener Fall (erfunden:
    keine Haftungsgrenze, Verharmlosung, Unerfahrenheit) deckt einen neuen Fall mit denselben Umständen und zusätzlicher Überrumpelung. Ein früher als nicht
    sittenwidrig entschiedener Fall (erfunden: Schutzvorschriften abbedungen, aber wesentliches Eigeninteresse) deckt umgekehrt einen neuen Fall, der nur
    weniger Umstände hat, die für die Sittenwidrigkeit sprechen (hier: nur das Eigeninteresse). -/
theorem frage_fruehers_urteil :
    abwaegung praejudizien fallN1 = Grundlagen.Wertung.Wertung.ja ∧ abwaegung praejudizien fallN2 = Grundlagen.Wertung.Wertung.nein := by decide

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Ein neuer Fall hat Überrumpelung (spricht für die Sittenwidrigkeit) und wesentliches Eigeninteresse (spricht dagegen). Gegenüber dem früheren
    Fall A (sittenwidrig: keine Haftungsgrenze, Verharmlosung, Unerfahrenheit) fehlen ihm dessen Umstände und er hat einen Umstand dagegen; gegenüber dem
    früheren Fall B (nicht sittenwidrig: Schutzvorschriften abbedungen, Eigeninteresse) hat er einen Umstand für die Sittenwidrigkeit mehr. Wie wird er entschieden?
    **Antwort:** Offen: Weder das Präjudiz für „sittenwidrig“ noch das für „nicht sittenwidrig“ deckt den Fall, und das Modell rechnet die Umstände nicht
    gegeneinander auf (kein Ausgleich im Sinn eines beweglichen Systems). Ob das Recht hier entscheidet, sagt das Modell nicht; das Gericht muss abwägen. -/
theorem frage_gegenlaeufige_umstaende :
    abwaegung praejudizien fallN3 = Grundlagen.Wertung.Wertung.offen := by decide

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Zwei frühere Urteile widersprechen sich: Das zweite (C) hat denselben Fall wie das erste (A) plus einen weiteren Umstand für die
    Sittenwidrigkeit anders entschieden (A: sittenwidrig, C: nicht). Was sagt das Modell zum Fall, den C entschieden hat?
    **Antwort:** Es entscheidet nicht: Beide Präjudizien decken den Fall in entgegengesetzter Richtung, das Ergebnis bleibt offen. -/
theorem frage_widerspruch :
    praejudizA.Widerspruch praejudizC ∧ abwaegung [praejudizA, praejudizC] praejudizC.fall = Grundlagen.Wertung.Wertung.offen :=
  beispiel_widerspruch

/-! ## Offene Wertung in einer Rechnung -/

open Grundlagen.Wertung Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Vertrag ist nur nichtig, wenn ein Verbot verletzt ist und die Klausel zugleich gröblich benachteiligt. Das Verbot ist sicher nicht
    verletzt, ob die Klausel gröblich benachteiligt, ist nicht entschieden. Ist der Vertrag nichtig?
    **Antwort:** Nein, und zwar unabhängig davon, wie die offene Wertung später ausfällt: Das Ergebnis ist schon mit der offenen Wertung „nein“
    und bleibt es bei jeder Entscheidung (Modellrechnung mit „und“, nicht die Rechtslage des § 879 ABGB). -/
theorem frage_offene_wertung_bleibt_egal :
    beispielUnd.wert (belegung2 nein offen) = nein ∧ beispielUnd.wert (belegung2 nein ja) = nein ∧
    beispielUnd.wert (belegung2 nein nein) = nein := beispiel_nein_bestimmt

open Grundlagen.Wertung Grundlagen.Wertung.Wertung in
/-- **Frage:** Eine Klausel wurde noch von niemandem daraufhin geprüft, ob sie gröblich benachteiligt. Ist sie es, wenn man einen Parameter mit
    Voreinstellung „ja“ oder „nein“ benutzt?
    **Antwort:** Offen: Mit Voreinstellung „ja“ kommt „gröblich“ heraus, mit „nein“ das Gegenteil. Das Ergebnis stammt dann aus der Voreinstellung und
    nicht aus dem Recht; deshalb führt das Projekt solche Wertungen als „offen“ statt als „Bool“ mit Voreinstellung. -/
theorem frage_voreinstellung :
    mitVoreinstellung true offen = true ∧ mitVoreinstellung false offen = false ∧ zuOption offen = none := by decide

end AustrianLawLean.Fragen.Wertung
