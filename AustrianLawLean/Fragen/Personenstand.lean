import AustrianLawLean.PStG.Anzeige
import AustrianLawLean.PStG.Eheschliessung
import AustrianLawLean.PStG.Vornamen
import AustrianLawLean.PStG.Berichtigung

/-!
# Fragen: Personenstandsgesetz 2013

Beispielfragen an die Module von AP 164 (`PStG.Anzeige`, `PStG.Eheschliessung`, `PStG.Vornamen`, `PStG.Berichtigung`). Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Personenstand

/-! ## Anzeige -/

open PStG.Anzeige AVG.Fristen in
/-- **Frage:** Meine Mutter ist am Freitag, 4. Dezember 2026, gestorben. Die Todesanzeige hat „spätestens am auf den Todesfall folgenden Werktag“ zu erfolgen. Ist die Anzeige am Montag, 7. Dezember 2026, auf jeden Fall noch
    rechtzeitig?
    **Antwort:** Nein, im Modell nicht auf jeden Fall: Zählt der Samstag als Werktag, endet die Frist am Samstag, 5. Dezember, und der Montag wäre zu spät; zählt er nicht (Montag bis Freitag), ist der Montag
    der letzte Tag (§ 28 Abs 1 PStG). Das Gesetz entscheidet das nicht; wer sicher gehen will, zeigt den Tod spätestens am Samstag an. -/
theorem frage_todesanzeige_montag :
    todesanzeigeRechtzeitig (werktagMoFr kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = true ∧
    todesanzeigeRechtzeitig (werktagMoSa kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = false := by
  decide

open PStG.Anzeige AVG.Fristen in
/-- **Frage:** Unser Kind kam am Sonntag, 6. Dezember 2026, zur Welt. Die Geburt ist „spätestens eine Woche nach der Geburt“ anzuzeigen. Ist die Anzeige am Montag, 14. Dezember 2026, noch rechtzeitig?
    **Antwort:** Ja, im Modell: Die Woche endet rechnerisch am Sonntag, 13. Dezember; fällt das Fristende auf einen Sonntag, Samstag oder Feiertag, verlängert sich die Frist auf den nächstfolgenden Werktag, hier den Montag, 14. Dezember
    (Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen, das der VwGH auf materiell-rechtliche Fristen des Verwaltungsrechts anwendet; zum PStG selbst gibt es keine Entscheidung). Am Dienstag, 15. Dezember, wäre es zu spät. -/
theorem frage_geburtsanzeige_sonntag :
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 14) = true ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 15) = false := by
  decide

open PStG.Anzeige in
/-- **Frage:** Ich habe die Geburt meines Kindes nicht rechtzeitig angezeigt und soll dafür eine Geldstrafe zahlen. Kann sie 250 Euro betragen?
    **Antwort:** Nein, im Modell: Die Geldstrafe beträgt bis zu 218 Euro (§ 71 Abs 2 PStG); 218 Euro selbst sind zulässig, 218,01 Euro nicht. Ob und in welcher Höhe sie verhängt wird, entscheidet die Behörde. -/
theorem frage_geldstrafe :
    sanktion false .anzeigeVerletzt = .geldstrafeBis 21800 ∧
    geldstrafeZulaessig 21800 = true ∧ geldstrafeZulaessig 25000 = false := by
  decide

/-! ## Eheschließung -/

open PStG.Eheschliessung in
/-- **Frage:** Mein Ehefähigkeitszeugnis wurde am 10. Jänner 2027 ausgestellt. Wir wollen am 11. Juli 2027 heiraten. Ist das Zeugnis dann noch gültig?
    **Antwort:** Nein, im Modell: Es gilt sechs Monate (§ 17 Abs 3 PStG). Wie die sechs Monate „gerechnet vom Tag der Ausstellung“ genau enden, sagt das Gesetz nicht (zwei Lesarten: Ende am 9. oder am
    10. Juli 2027), aber nach beiden ist der 11. Juli zu spät; am 9. Juli wäre es nach beiden noch gültig. -/
theorem frage_zeugnis_sechs_monate :
    zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ = false ∧
    zeugnisGueltig .ausstellungstagMitgezaehlt ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ = false ∧
    zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2027, 1, 10⟩ ⟨2027, 7, 9⟩ = true ∧
    zeugnisGueltig .ausstellungstagMitgezaehlt ⟨2027, 1, 10⟩ ⟨2027, 7, 9⟩ = true := by
  decide

/-! ## Vornamen -/

open PStG.Vornamen in
/-- **Frage:** Unser Kind ist vor 41 Tagen geboren, wir haben noch keine Vornamen erklärt. Muss die Personenstandsbehörde das Pflegschaftsgericht verständigen?
    **Antwort:** Ja, im Modell: Wurde innerhalb von 40 Tagen ab der Geburt keine Erklärung abgegeben, ist das Pflegschaftsgericht zu verständigen (§ 13 Abs 3 PStG). Am 40. Tag war noch abzuwarten. Das gilt nach der Zählung des Modells (Geburtstag zählt nicht mit); zählt er mit, wäre die Frist einen Tag früher abgelaufen (Lesart, `PStG.Vornamen`, Annahme 1). Fiel der 40. Tag auf einen Samstag, Sonntag oder Feiertag, läuft die Frist erst am nächsten Werktag ab (Art 5 Fristenübereinkommen; `PStG.Vornamen.vornamen_40_tage_wochenende`). -/
theorem frage_vornamen_41_tage :
    vornamen { erklaerungen := 0, uebereinstimmend := true, vornamenGegeben := false, abs2Widerspruch := false, tageSeitGeburt := 41 } = .pflegschaftsgerichtVerstaendigen ∧
    vornamen { erklaerungen := 0, uebereinstimmend := true, vornamenGegeben := false, abs2Widerspruch := false, tageSeitGeburt := 40 } = .abwarten := by
  decide

/-! ## Geschlechtseintrag -/

open PStG.Berichtigung in
/-- **Frage:** Ich möchte den Geschlechtseintrag im Personenstandsregister ändern lassen und erkläre das der Behörde. Genügt meine bloße Erklärung?
    **Antwort:** Nein, im Modell: Nach den Rechtssätzen des VwGH von 2026 (Ro 2023/01/0005, Ro 2024/01/0006) reicht eine bloße Willenserklärung nicht; die Änderung setzt voraus, dass die Geschlechtsinkongruenz
    aufgrund eines geeigneten Sachverständigengutachtens festgestellt ist. Die Behörde hat das Gutachten zu veranlassen, die antragstellende Person muss mitwirken; mit bejahendem Gutachten ist im Modell zu ändern (die Rechtssätze nennen das Gutachten als Voraussetzung; weitere Voraussetzungen sind nicht modelliert). Die Rechtssätze betreffen transidente Menschen. -/
theorem frage_geschlechtseintrag :
    erledigung none false = .gutachtenEinholen ∧
    erledigung (some true) false = .aenderungDurchfuehren := by
  decide

end AustrianLawLean.Fragen.Personenstand
