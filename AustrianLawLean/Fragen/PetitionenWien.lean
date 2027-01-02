import AustrianLawLean.WrPetitionen.Voraussetzungen

/-!
# Fragen: Petitionen in Wien

Beispielfragen an das Modul `WrPetitionen.Voraussetzungen` (Wiener Petitionsgesetz, Art. I §§ 1, 3 und Art. II). Die Antworten gelten
im Modell, mit den dort genannten Lesarten (Kopf des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PetitionenWien

open AustrianLawLean.WrPetitionen.Voraussetzungen

/-- **Frage:** Ich habe den Hauptwohnsitz in Wien und bin am 1. 6. 2010 geboren. Meine Unterschrift für eine Petition langt am 15. 6. 2026 beim
    Magistrat ein. Zählt sie?
    **Antwort:** Ja. Beim Einlangen haben Sie das 16. Lebensjahr vollendet und den Hauptwohnsitz in Wien (Art. I § 1 Abs 1
    Z 1 Wiener Petitionsgesetz). -/
theorem frage_wrpet_alter :
    unterzeichnerGueltig ⟨2010, 6, 1⟩ ⟨2026, 6, 15⟩ true = .ja := by
  decide

/-- **Frage:** Ich habe in Wien nur einen Nebenwohnsitz. Zählt meine Unterschrift für eine Petition?
    **Antwort:** Nein. Die Unterschrift muss von einer Person mit Hauptwohnsitz in Wien stammen (Art. I § 1 Abs 1 Z 1). -/
theorem frage_wrpet_hauptwohnsitz :
    unterzeichnerGueltig ⟨2000, 1, 1⟩ ⟨2027, 1, 2⟩ false = .nein := by
  decide

/-- **Frage:** Muss sich in Wien der Petitionsausschuss mit meiner Petition befassen, wenn sie 499 Unterschriften hat?
    **Antwort:** Nein. Dafür braucht es mindestens 500 gültige Unterschriften und eine Angelegenheit der Gemeindeverwaltung oder des Landes Wien
    (Art. I § 1 Abs 1 und Art. II Wiener Petitionsgesetz). -/
theorem frage_wrpet_quorum :
    petitionAusschussPflicht 499 .ja .nein = .nein ∧ petitionAusschussPflicht 500 .ja .nein = .ja ∧
    petitionAusschussPflicht 500 .nein .ja = .ja := by
  decide

/-- **Frage:** Kann ich eine Wiener Petition, die am 2. Jänner 2027 im Internet veröffentlicht wurde, noch am 4. Jänner 2028 unterstützen?
    **Antwort:** Nein. Unterstützen kann man ein Jahr ab der Veröffentlichung. Der Jahrestag ist ein Sonntag; ob dieser Tag und der Montag
    danach noch zählen, ist nicht sicher (Art. I § 1 Abs 5 Wiener Petitionsgesetz). -/
theorem frage_wrpet_frist :
    unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 1⟩ = .ja ∧
    unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 3⟩ = .offen ∧
    unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 4⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.PetitionenWien
