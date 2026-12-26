import AustrianLawLean.BAO.Erklaerungspruefung161
import AustrianLawLean.BAO.Schaetzung184
import AustrianLawLean.BAO.Zeugen169
import AustrianLawLean.BAO.Festsetzung198
import AustrianLawLean.BAO.Selbstberechnet201

/-!
# Fragen: Schätzung, Zeugen und Bescheid im Steuerverfahren

Beispielfragen an die Module zur Bundesabgabenordnung. Die Antworten gelten im Modell, mit den dort genannten Annahmen. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchaetzungUndZeugenImSteuerverfahren

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen

/-- **Frage:** Sie müssen Bücher führen, legen sie dem Finanzamt aber nicht vor, obwohl sich Ihre Einkünfte auch anders ermitteln ließen.
Darf das Finanzamt schätzen?
**Antwort:** Offen. Ein Teil der Entscheidungen erlaubt die Schätzung schon wegen der verweigerten Vorlage, ein anderer nur, wenn sich die
Einkünfte nicht ermitteln lassen. -/
theorem frage_schaetzung_ohne_buecher :
    AustrianLawLean.BAO.Schaetzung184.pruefe
      { AustrianLawLean.BAO.Schaetzung184.musterLage with nichtVorgelegt := true } = .offen := by decide

/-- **Frage:** Das Finanzamt verlangt zu Recht, dass Sie den Empfänger eines Honorars nennen. Sie weigern sich, können aber beweisen, dass
Sie bezahlt haben. Zählt der Aufwand trotzdem?
**Antwort:** Nein. Wer die verlangte Angabe verweigert, bekommt die Absetzung nicht, auch wenn die Zahlung bewiesen ist. -/
theorem frage_empfaenger_verweigert :
    AustrianLawLean.BAO.Erklaerungspruefung161.nichtAnzuerkennen ⟨5000, true, .ja, 5000, 0, true⟩ = .betrag 5000 := by decide

/-- **Frage:** Sie sind die Lebensgefährtin eines Abgabepflichtigen und sollen als Zeugin aussagen. Dürfen Sie die ganze Aussage
verweigern?
**Antwort:** Ja. Lebensgefährten zählen zu den Angehörigen. Die Gründe müssen Sie glaubhaft machen. -/
theorem frage_zeugin_lebensgefaehrtin :
    AustrianLawLean.BAO.Zeugen169.ganzeAussage
      { AustrianLawLean.BAO.Zeugen169.musterLage with beziehungZumPflichtigen := .lebensgemeinschaft } = true ∧
    AustrianLawLean.BAO.Zeugen169.verweigerung
      { AustrianLawLean.BAO.Zeugen169.musterLage with beziehungZumPflichtigen := .lebensgemeinschaft } = .ja := by decide

/-- **Frage:** Sie wurden am 2. März 2026 als Zeuge vernommen und bringen den Antrag auf Zeugengebühren am 17. März zur Post. Ist das
rechtzeitig?
**Antwort:** Nein. Die Frist von zwei Wochen endete am 16. März. -/
theorem frage_zeugengebuehr_spaet :
    AustrianLawLean.BAO.Zeugen169.gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 3, 2⟩
      ⟨tagNr 2026 3 17, some (tagNr 2026 3 18)⟩ = some .verspaetet := by decide

/-- **Frage:** Ihre Gemeinde schickt Ihnen am 2. März 2026 nur eine formlose Zahlungsaufforderung über 250 Euro. Sie bestreiten sie.
Bekommen Sie einen Bescheid?
**Antwort:** Ja, wenn Sie binnen drei Monaten ab Bekanntgabe bestreiten. Das Bestreiten gilt dann als Antrag auf einen Bescheid. -/
theorem frage_gemeinde_bestreiten :
    AustrianLawLean.BAO.Festsetzung198.formlosZulaessig ⟨2026, 3, 2⟩ 25000 true = some true ∧
    AustrianLawLean.BAO.Festsetzung198.bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none
      (some ⟨tagNr 2026 6 2, some (tagNr 2026 6 5)⟩) true none 100 = some (.muss 100) ∧
    AustrianLawLean.BAO.Festsetzung198.bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none
      (some ⟨tagNr 2026 6 3, some (tagNr 2026 6 5)⟩) true none 100 = some .keiner := by decide

/-- **Frage:** Sie haben eine 2026 entstandene Abgabe selbst berechnet und am 2. März 2026 bekannt gegeben. Die Berechnung war falsch,
und Sie beantragen am 2. April die Festsetzung. Muss die Behörde festsetzen?
**Antwort:** Ja. Ein Antrag binnen eines Monats ab Bekanntgabe verpflichtet sie dazu. -/
theorem frage_festsetzung_binnen_monat :
    AustrianLawLean.BAO.Selbstberechnet201.festsetzung kalender2026
      { AustrianLawLean.BAO.Selbstberechnet201.musterFall with
        unrichtig := .ja, antrag := some ⟨tagNr 2026 4 2, some (tagNr 2026 4 3)⟩ } = some .muss := by decide

/-- **Frage:** Sie beantragen die Festsetzung erst am 3. März 2027, mehr als ein Jahr nach der Bekanntgabe vom 2. März 2026. Muss oder darf
die Behörde allein wegen Ihres Antrags noch festsetzen?
**Antwort:** Nein. Aus anderen Gründen, etwa wegen neuer Tatsachen, kann sie es trotzdem. -/
theorem frage_festsetzung_nach_jahr :
    AustrianLawLean.BAO.Selbstberechnet201.festsetzung kalender2026
      { AustrianLawLean.BAO.Selbstberechnet201.musterFall with
        unrichtig := .ja, antrag := some ⟨tagNr 2027 3 3, some (tagNr 2027 3 4)⟩ } = some .nicht ∧
    AustrianLawLean.BAO.Selbstberechnet201.festsetzung kalender2026
      { AustrianLawLean.BAO.Selbstberechnet201.musterFall with
        unrichtig := .ja, antrag := some ⟨tagNr 2027 3 3, some (tagNr 2027 3 4)⟩, wiederaufnahme := .ja } = some .kann := by decide

end AustrianLawLean.Fragen.SchaetzungUndZeugenImSteuerverfahren
