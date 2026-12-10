import AustrianLawLean.ABGB.Auslegung
import AustrianLawLean.StGB.Analogieverbot
import AustrianLawLean.BStMG.VignetteAuslegung

/-!
# Fragen: Auslegung und Lückenfüllung

Beispielfragen an die Module von AP 173. Die Antworten gelten im Modell (siehe Dateikopf der Module). Wo die Lage (Lücke, Planwidrigkeit,
Vergleichbarkeit) vorausgesetzt wird, ist sie Parameter und kein Befund über das Gesetz. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Auslegung

/-! ## Strafrecht: Analogie und Wortsinn -/

open StGB.Analogieverbot ABGB.Auslegung in
/-- **Frage:** Ein Gericht möchte eine Strafbestimmung auf einen ähnlichen Fall erweitern, den der mögliche Wortsinn der Bestimmung nicht mehr deckt.
    Darf es den Täter bestrafen?
    **Antwort:** Nein, im Modell begründet eine Analogie keine Strafbarkeit: Der Fall wird von der erweiterten Lesart zwar erfasst, liegt aber außerhalb
    des äußersten Wortsinns und ist nicht strafbar (§ 1 Abs 1 StGB; OGH RS0107583; RS0008831 sagt es noch allgemeiner, steht aber in Spannung zu RS0088691, siehe `StGB.Analogieverbot`). Im Strafverfahrensrecht gilt das Verbot nicht (RS0088780). -/
theorem frage_analogie_strafrecht :
    (lageStrafrecht.mitAnalogie rahmenBsp.ueblich).erfasst 3 = true ∧
    strafbar rahmenBsp (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 3 = false ∧
    analogieZuLasten .materiellesStrafrecht = .verboten ∧ analogieZuLasten .strafverfahren = .erlaubt := by
  decide

open StGB.Analogieverbot ABGB.Auslegung in
/-- **Frage:** Und wenn der Fall noch im äußersten möglichen Wortsinn der Strafbestimmung liegt, darf das Gericht die Bestimmung dann weit auslegen?
    **Antwort:** Ja, bis zur Wortsinngrenze: Ein Fall zwischen üblichem und äußerstem Wortsinn ist unter der weiten Lesart strafbar, unter der üblichen
    nicht (OGH RS0088691: „begrenzt“ extensive Auslegung ist zulässig, exzessive nicht). -/
theorem frage_weite_auslegung :
    strafbar rahmenBsp rahmenBsp.ueblich 2 = false ∧ strafbar rahmenBsp rahmenBsp.aeusserst 2 = true := by
  decide

/-! ## Lücken im Gesetz -/

open ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Das Gesetz regelt einen Fall im Privatrecht nicht. Ist eine Analogie zu einer ähnlichen Bestimmung geboten?
    **Antwort:** Ja, wenn erwiesen ist, dass die Unvollständigkeit planwidrig ist, und der Fall mit dem geregelten vergleichbar ist (§ 7 ABGB; OGH
    RS0008845, RS0098756). Ist die Planwidrigkeit nur zweifelhaft, bleibt der Fall im Modell offen; für das Privatrecht gibt es dazu keinen Rechtssatz
    im Lesestand. -/
theorem frage_luecke_privatrecht :
    (lageBsp .privatrecht).behandlung 3 = .analogie ∧ (lageBsp .privatrecht).behandlung 6 = .offen := by
  decide

open ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Im Verwaltungsrecht schweigt das Gesetz zu einem Fall, und es ist zweifelhaft, ob das ein Versehen war. Darf die Behörde dann analog anwenden?
    **Antwort:** Nein, im öffentlichen Recht ist eine Lücke im Zweifel als beabsichtigt anzusehen (OGH RS0008912, 4 Entscheidungen; VwGH Ro 2026/12/0001);
    mit der Schwelle 5 wäre dieser Satz nicht mehr gefestigt belegt. -/
theorem frage_luecke_verwaltungsrecht :
    (lageBsp .oeffentlichesRecht).behandlung 6 = .beabsichtigteLuecke ∧ belegt 4 lueckeZweifelOeffentlich = true ∧
    belegt 5 lueckeZweifelOeffentlich = false := by
  decide

/-! ## Das Bundesstraßen-Mautgesetz -/

open BStMG.VignetteAuslegung ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Gelten die Auslegungsregeln der §§ 6, 7 ABGB auch für das Bundesstraßen-Mautgesetz, also für öffentliches Recht?
    **Antwort:** Im Grundsatz ja, aber nicht für beide gleich gut belegt. Zu § 6: Der VwGH geht im öffentlichen Recht nach „den im ABGB normierten
    grundlegenden Regeln“ vor und nennt § 6 ABGB die „grundlegende Auslegungsregel“ (ständige Rechtsprechung seit 98/06/0240 vom 23. 2. 2001, dieser Stammrechtssatz mit
    6 Entscheidungen; ECLI:AT:VWGH:2017:RA2014080056.L02 mit 2). Zu § 7: Nur der VfGH nennt ihn die „auch für den Bereich des öffentlichen
    Rechtes geltende allgemeine Auslegungsregel“ (B54/72, 1972, und WI-3/49, 1950, je 1 Entscheidung), der VwGH erkennt die Analogie an (Ro 2026/12/0001).
    Ein Rechtssatz zum BStMG selbst steht im Lesestand nicht. Die Zahlen sind Untergrenzen. -/
theorem frage_abgb_im_oeffentlichen_recht :
    belegt 6 geltungParagraph6Oeffentlich = true ∧ belegt 7 geltungParagraph6Oeffentlich = false ∧
    belegt 1 geltungParagraph7Oeffentlich = true ∧ belegt 2 geltungParagraph7Oeffentlich = false := by
  decide

open BStMG.VignetteAuslegung ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Entscheidet die Auslegung, ob die Klebevignette 2026 nach dem 30. November 2026 noch gilt, oder hängt das von der Rangfolge der
    Auslegungsmethoden ab?
    **Antwort:** Im Modell hängt es von der Rangfolge ab (die Auslegung allein entscheidet es nicht): Mit Vorrang des Wortsinns gewinnt die wörtliche Lesart, mit Vorrang des Zwecks die Beginn-Lesart, und bei
    gleichem Rang von Wortsinn und Zusammenhang (Muster des VwGH) bleibt die Frage offen. Eine allgemeine Rangordnung der Methoden gibt es nach OGH RS0008877 nicht. -/
theorem frage_vignette_rangfolge :
    entscheide rangWortsinn argumente = some .wortlaut ∧ entscheide rangZweck argumente = some .beginn ∧
    entscheide rangVwgh argumente = none := by
  decide

end AustrianLawLean.Fragen.Auslegung
