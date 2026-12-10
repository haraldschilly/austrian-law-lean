import AustrianLawLean.Befunde.Register
import AustrianLawLean.ZustG.Uebersendung

/-!
# Fragen: Befunde und Register, Zustellung durch Übersendung

Beispielfragen an die Module von AP 176 (`Grundlagen.Befund`, `Befunde.Register`, `ZustG.Uebersendung`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Ein Befund über das Modell ist kein
Fehler des Gesetzes; die Verschiebungslesarten der Zustellfiktion sind Lesarten des Modells, keine Entscheidung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Befunde

/-! ## Befunde und ihre Belege -/

open Grundlagen.Befund in
/-- **Frage:** Eine Formel im Gesetz lässt zwei Lesarten zu. Genügt als Befund „mehrdeutig“, dass die beiden Lesarten bei einem einzigen Fall verschieden ausgehen?
    **Antwort:** Ja, nach der Definition `Mehrdeutigkeit` genügt ein Fall (das legt das Modell fest, kein Gesetz). Ein solcher Fall: Bei der Jahresvignette 2026 geht die Zulässigkeit der Klebevignette nach der wörtlichen Lesart der Formel „ab dem 1. Dezember 2026 … berechtigen“ anders aus als nach der
    Beginn-Lesart (`BStMG.Vignette`). Wie oft die Lesarten abweichen, sagt die Art nicht; sie sagt auch nicht, welche Lesart das Gesetz meint. -/
theorem frage_ein_fall_genuegt :
    Mehrdeutigkeit (fun v : BStMG.Vignette.Vignette => v.klebevignetteZulaessig .wortlaut)
      (fun v => v.klebevignetteZulaessig .beginn) :=
  Befunde.Register.befund_vignette

/-- **Frage:** Was heißt es, dass ein Befund im Register formal belegt ist: Ist er belegt, wenn die Aussage in der Form seiner Art bewiesen ist?
    **Antwort:** Ja, belegt heißt im Modell nur: bewiesen. Jeder der elf Einträge des Registers trägt den Beweis seiner Aussage (sechs Mehrdeutigkeiten, ein Widerspruch, ein toter Verweis, ein Schwellenfehler,
    eine Lücke, ein Leerlauf). Dass die Aussage die Rechtslage richtig beschreibt oder einen Fehler des Gesetzes zeigt, folgt daraus nicht; drei Einträge hat auch die Plattform Offenes Recht unabhängig gemeldet. -/
theorem frage_formal_belegt :
    (∀ b ∈ Befunde.Register.belegte, b.aussage) ∧ Befunde.Register.register.length = 11 ∧
    (Befunde.Register.register.filter (·.offenesRecht.isSome)).length = 3 :=
  ⟨Befunde.Register.register_belegt, Befunde.Register.register_laenge, Befunde.Register.register_offenes_recht.1⟩

open Grundlagen.Befund Grundlagen.Stufenbau in
/-- **Frage:** Zwei Kollisionsregeln (lex posterior und lex specialis) entscheiden dasselbe Normenpaar gegensätzlich. Ist das ein Widerspruch der Logik, aus dem sich alles beweisen ließe?
    **Antwort:** Nein. `Widerspruch` ist eine gewöhnliche Aussage über das Modell („es gibt ein Normenpaar, für das die eine Regel die erste, die andere die zweite Norm vorgehen lässt“), und der Satz hier beweist sie;
    daneben liefert lex superior für dasselbe Paar (gleiche Stufe) weiter ein eigenes Ergebnis, nämlich „offen“. Dass die Bibliothek als Ganzes widerspruchsfrei ist, beweist kein Satz in Lean; die Prüfung der
    Axiome (verify/Axioms.lean) sichert nur, dass keine eigenen Annahmen dazukommen. Was im Modell gilt, hängt davon ab, welche Vorrangregel zwischen den Kollisionsregeln gewählt wird
    (`Grundlagen.Stufenbau.metaregel_aendert_antwort`). -/
theorem frage_widerspruch_ist_kein_logischer :
    Widerspruch (Befunde.Register.kollisionsregel .posterior) (Befunde.Register.kollisionsregel .specialis)
      Befunde.Register.gegensatz ∧
    urteil spezBsp .superior allgemeinSpaet speziellFrueh = .offen := by
  refine ⟨Befunde.Register.befund_kollisionsregeln.1, ?_⟩
  exact regelkonflikt_posterior_specialis.2.2

/-! ## Zustellung durch Übersendung (§ 10 ZustG) -/

open ZustG.Uebersendung AVG.Fristen in
/-- **Frage:** Ein Bescheid wird an eine Partei im Ausland ohne inländische Abgabestelle durch Übersendung zugestellt (die Voraussetzungen des § 10 Abs 1 ZustG sind erfüllt, der Auftrag mit Hinweis ergangen, die
    Frist verstrichen). Der Zustelldienst bekommt den Bescheid am Sonntag, 29. November 2026. Gilt er am Sonntag, 13. Dezember 2026, als zugestellt?
    **Antwort:** Offen: Nach dem Wortlaut („zwei Wochen nach Übergabe an den Zustelldienst“) ja, am Sonntag, 13. Dezember; wendet man § 33 Abs 2 AVG sinngemäß an oder verschiebt man auf den nächsten Werktag (der
    Samstag ist Werktag; im Ergebnis wie § 903 Satz 3 ABGB sinngemäß, die Lesart von Offenes Recht), erst am Montag, 14. Dezember 2026. Eine Entscheidung dazu fand sich nicht; die Plattform Offenes Recht hat die Frage als Mehrdeutigkeit gemeldet (Befund 3). -/
theorem frage_sonntag_uebersendung :
    uebersendung .ohne kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 13) ∧
    uebersendung .avg33 kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 14) ∧
    uebersendung .sonntagFeiertag kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 14) := by
  decide

open ZustG.Uebersendung in
/-- **Frage:** Die Partei im Ausland hat nach dem Auftrag der Behörde einen Zustellungsbevollmächtigten namhaft gemacht. Darf die Behörde ihr danach noch durch Übersendung ins Ausland zustellen?
    **Antwort:** Nein, nach § 10 Abs 2 Z 1 ZustG ist die Zustellung nach Abs 1 nicht mehr zulässig, sobald die Partei einen Zustellungsbevollmächtigten namhaft gemacht hat (im Modell, `ZustG.Uebersendung`; die
    Beispiellage ohne Bevollmächtigten ist zulässig). -/
theorem frage_bevollmaechtigter :
    uebersendungZulaessig { beispielLage with bevollmaechtigterNamhaft := true } = false ∧
    uebersendungZulaessig beispielLage = true := by
  decide

end AustrianLawLean.Fragen.Befunde
