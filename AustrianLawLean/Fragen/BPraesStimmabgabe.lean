import AustrianLawLean.BPraesWG.Wahlwerbung
import AustrianLawLean.BPraesWG.Kosten
import AustrianLawLean.BPraesWG.Unterstuetzung
import AustrianLawLean.BPraesWG.Stimmabgabe

/-!
# Fragen: Bundespräsidentenwahl, Unterstützen, Wählen und Spenden

Beispielfragen an `BPraesWG/Unterstuetzung.lean`, `BPraesWG/Stimmabgabe.lean`, `BPraesWG/Wahlwerbung.lean` und
`BPraesWG/Kosten.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BPraesStimmabgabe

open AustrianLawLean.Grundlagen.Wertung

/-! ## Unterstützen -/

open BPraesWG.Unterstuetzung in
/-- **Frage:** Ich will vor dem Stichtag für eine Kandidatin unterschreiben. Geht das?
    **Antwort:** Ja, nach der Ausschreibung kann man schon vor dem Stichtag vor der Gemeinde unterschreiben. Die Gemeinde
    bestätigt aber erst ab dem Stichtag (§ 7 Abs 2 BPräsWG; VfGH WI9/2022 erging zur Fassung vor 2024, hier auf den
    geltenden Text angewandt). Angenommen ist eine Ausschreibung am
    1. Februar 2028 und der Stichtag 22. Februar 2028. -/
theorem frage_vor_dem_stichtag :
    unterschreibenAm ⟨2028, 2, 1⟩ ⟨2028, 2, 10⟩ = .ja ∧ bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 10⟩ musterInland = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 22⟩ musterInland = some true := by
  decide

open BPraesWG.Unterstuetzung in
/-- **Frage:** Kann ich die Unterstützungserklärung per Post an die Gemeinde schicken, ohne hinzugehen?
    **Antwort:** Nein, die Bestätigung setzt voraus, dass man persönlich vor der Gemeindebehörde erscheint und dort
    unterschreibt (§ 7 Abs 2 BPräsWG). Im Ausland ist der Weg die österreichische Vertretungsbehörde (Abs 4). -/
theorem frage_per_post :
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with persoenlich := false } = some false := by
  decide

open BPraesWG.Unterstuetzung in
/-- **Frage:** Darf ich zwei verschiedene Kandidaturen unterstützen?
    **Antwort:** Nein, je Person und Wahl wird nur eine Bestätigung ausgestellt (§ 7 Abs 5 BPräsWG). -/
theorem frage_zwei_unterstuetzen :
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with schonBestaetigt := true } = some false ∧
    gezaehlt [7, 7] = 1 := by
  decide

/-! ## Im Wahllokal -/

open BPraesWG.Stimmabgabe in
/-- **Frage:** Ich habe keinen Ausweis dabei, die Wahlbehörde kennt mich aber. Darf ich wählen (ohne Wahlkarte)?
    **Antwort:** Ja, wenn die Mehrheit der Mitglieder mich persönlich kennt und niemand Einspruch erhebt (§ 10a Abs 1
    BPräsWG mit § 67 Abs 3 NRWO). -/
theorem frage_ohne_ausweis : ausgewiesen ⟨false, true, false, false⟩ = .ja ∧ ausgewiesen ⟨false, false, false, false⟩ = .nein := by
  decide

open BPraesWG.Stimmabgabe in
/-- **Frage:** Ich habe mich auf dem Stimmzettel verschrieben. Bekomme ich einen neuen?
    **Antwort:** Ja, auf Verlangen (§ 10a Abs 5 BPräsWG); den ersten muss man vor der Wahlbehörde zerreißen und
    mitnehmen. -/
theorem frage_verschrieben : ersatzStimmzettel true true 0 = .ja := by
  decide

open BPraesWG.Stimmabgabe in
/-- **Frage:** Ich komme mit der Wahlkarte ins Wahllokal, habe aber den Stimmzettel zu Hause gelassen. Bekomme ich einen
    neuen?
    **Antwort:** Ja (§ 10a Abs 2 BPräsWG: wer ihn nicht mehr zur Verfügung hat, bekommt einen neuen). -/
theorem frage_stimmzettel_vergessen : (ausgabe ⟨2028, 4, 23⟩ true false true).map (·.neuerStimmzettel) = some true := by
  decide

/-! ## Spenden und Kosten -/

open BPraesWG.Wahlwerbung in
/-- **Frage:** Darf eine Wahlwerberin am 1. März 2028 eine anonyme Spende von 200 Euro annehmen?
    **Antwort:** Nein, anonyme Spenden über 150 Euro sind verboten (§ 24a Abs 5 Z 8 BPräsWG). Die Regel gilt nur vom
    Stichtag bis zur Wahl. Angenommen ist eine Wahl mit
    Stichtag 22. Februar und Wahltag 23. April 2028 (Abs 8). Bei der Wahl 2022 lag die Grenze bei 1 000 Euro. -/
theorem frage_anonyme_spende :
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 20000 with anonymerSpender := true } =
      some .ja ∧
    annahmeVerboten ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ { musterSpende 20000 with anonymerSpender := true } =
      some .nein := by
  decide

open BPraesWG.Wahlwerbung in
/-- **Frage:** Muss eine Spende von 600 Euro vom 1. März 2028 mit Namen und Anschrift ausgewiesen werden?
    **Antwort:** Ja, wenn es der Gesamtbetrag dieser Person ist (§ 24a Abs 3 BPräsWG; das Modell liest den Gesamtbetrag je
    Spender). Die Regel gilt nur vom Stichtag bis zur Wahl. Angenommen ist eine Wahl mit Stichtag 22. Februar und Wahltag 23. April 2028 (Abs 8). -/
theorem frage_ausweisen_600 : ausweispflichtig beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 60000 = some .ja ∧
    ausweispflichtig beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 50000 = some .nein := by
  decide

open BPraesWG.Kosten in
/-- **Frage:** Bekommt eine Gemeinde mit 4 000 Wahlberechtigten für eine Wahl 2028 ohne zweiten Wahlgang 6 680 Euro?
    **Antwort:** Offen. Nach dem Stand vom 26. Dezember 2026 wären es 6 680 Euro (1,67 Euro je Wahlberechtigtem, § 25
    Abs 1 BPräsWG). Steigt der Verbraucherpreisindex bis zur Wahl um mehr als zehn Prozent, ändert sich der Satz
    (Abs 2). -/
theorem frage_gemeinde_entschaedigung : entschaedigung ⟨2028, 4, 23⟩ false 4000 = some 668000 := by
  decide

end AustrianLawLean.Fragen.BPraesStimmabgabe
