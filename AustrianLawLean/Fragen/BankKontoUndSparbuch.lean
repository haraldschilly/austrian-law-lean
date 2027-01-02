import AustrianLawLean.BWG.Sparbuch
import AustrianLawLean.BWG.Bankgeheimnis
import AustrianLawLean.BWG.JugendWertstellung

/-!
# Fragen: Konto, Sparbuch und Bankgeheimnis

Beispielfragen an die Module zu den §§ 31 bis 38 BWG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge,
Daten und Personen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: sieben Fragen zu Sparbuch, Jugendkonto, Bankgeheimnis, Vorschusszinsen und Fusion | `frage_losungswort_vergessen`, `frage_sparbuch_verloren`, `frage_karte_mit_16`, `frage_auskunft_an_ehepartner`, `frage_auskunft_ans_finanzamt`, `frage_vorschusszinsen`, `frage_bankenfusion`

namespace AustrianLawLean.Fragen.BankKontoUndSparbuch

open Grundlagen
open Grundlagen.Wertung

open BWG.Sparbuch in
/-- **Frage:** Ich habe das Losungswort zu meinem Sparbuch bei einer Bank in Österreich vergessen. Komme ich trotzdem an mein Geld?
    **Antwort:** Ja, wenn Sie sich ausweisen und auf andere Weise nachweisen, dass Sie über die Spareinlage verfügen dürfen (§ 31 Abs 3
    Satz 3 BWG; OGH RS0010936), und nichts die Auszahlung hemmt. Ohne diesen Nachweis nein. Wenn Sie die Einlage geerbt haben,
    brauchen Sie das Losungswort nicht (§ 31 Abs 3 Satz 5). Das gilt für Sparbücher, die nicht auf Ihren Namen lauten und unter
    15 000 Euro liegen oder diese Grenze nur durch Zinsen erreicht haben. Bei allen anderen kommt es nicht auf das Losungswort an:
    Die Bank zahlt nur an den bei ihr identifizierten Kunden aus (§ 32 Abs 4). Nehmen Sie alle Unterlagen mit, die Ihre Berechtigung
    zeigen. -/
theorem frage_losungswort_vergessen :
    auszahlung ⟨500000, false⟩ ⟨true, true, false, false, false, false, false, true, false, false⟩ = .ohneLosungswort ∧
    auszahlung ⟨500000, false⟩ ⟨true, true, false, false, false, false, false, false, false, false⟩ = .nichtBerechtigt ∧
    auszahlung ⟨500000, false⟩ ⟨true, true, false, false, false, false, false, false, true, false⟩ = .ohneLosungswort ∧
    auszahlung ⟨1500000, false⟩ ⟨true, true, false, false, false, false, false, true, false, false⟩ = .nichtBerechtigt := by
  decide

open BWG.Sparbuch in
/-- **Frage:** Ich habe mein österreichisches Sparbuch verloren. Was passiert, wenn ich es der Bank melde?
    **Antwort:** Melden Sie den Verlust mit Name, Anschrift und Geburtsdatum. Dann darf die Bank vier Wochen lang nichts aus der
    Spareinlage auszahlen (§ 31 Abs 4 BWG). Was danach gilt, regelt diese Bestimmung nicht; fragen Sie die Bank nach dem
    Kraftloserklärungsverfahren. -/
theorem frage_sparbuch_verloren :
    verlustmeldungWirksam true true true = .ja ∧
    nachVerlustmeldungGesperrt .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    nachVerlustmeldungGesperrt .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide

open BWG.JugendWertstellung in
/-- **Frage:** Ich bin 16 und lebe in Österreich. Bekomme ich eine Bankomatkarte, und wie viel darf ich abheben?
    **Antwort:** Ohne ausdrückliche Zustimmung Ihrer gesetzlichen Vertretung nein; mit regelmäßigem Einkommen ist das erst ab 17 anders
    (§ 36 Z 1 BWG). Mit Zustimmung verbietet § 36 die Karte nicht, ob die Bank sie ausgibt, ist damit nicht gesagt. Am
    Geldautomaten sind höchstens 400 Euro je Woche erlaubt, auch mit Zustimmung (§ 36 Z 2); eine Karte, mit der man nur bei der eigenen
    Bank und nach deren Prüfung abheben kann, ist ausgenommen (Z 3). -/
theorem frage_karte_mit_16 :
    karte false .keine sechzehn ⟨2027, 1, 2⟩ = .unzulaessig ∧
    karte false .keine { sechzehn with zustimmung := true } ⟨2027, 1, 2⟩ = .keinVerbot ∧
    automat false .keine { sechzehn with zustimmung := true } ⟨2027, 1, 2⟩ 30000 15000 = .unzulaessig := by
  decide

open BWG.Bankgeheimnis in
/-- **Frage:** Darf meine Bank in Österreich meiner Ehefrau sagen, wie viel auf meinem Konto liegt?
    **Antwort:** Nein, wenn Sie nicht ausdrücklich zugestimmt haben; die Ehe ist keine Ausnahme vom Bankgeheimnis. Ja, wenn Ihre
    Zustimmung die Fälle deutlich umschreibt und schriftlich oder durch eine eindeutige elektronische Handlung erklärt ist (§ 38
    Abs 2 Z 5 BWG). Hat sie eine eigene Berechtigung am Konto, ist das eine andere Frage, die hier offen bleibt. -/
theorem frage_auskunft_an_ehepartner :
    pruefung dritterOhneGrund = .geheimnisGilt ∧
    pruefung { dritterOhneGrund with zustimmung :=
      { vorhanden := true, ausdruecklich := true, faelleUmschrieben := true, form := .schriftlich,
        fernkommunikationVereinbart := false } } = .darfOffenbaren (.abs2 5) := by
  decide

open BWG.Bankgeheimnis in
/-- **Frage:** Darf meine österreichische Bank dem Finanzamt Auskunft über mein Konto geben?
    **Antwort:** Nicht allein deshalb, weil das Finanzamt fragt. Ausnahmen gibt es: auf ein Auskunftsverlangen nach § 8 des
    Kontenregister- und Konteneinschaugesetzes und für gesetzliche Meldungen, etwa nach dem Gemeinsamen Meldestandard (§ 38 Abs 2
    Z 10 bis 13 BWG). In einem Strafverfahren wegen eines vorsätzlichen Finanzvergehens gilt eine Ausnahme gegenüber der
    Finanzstrafbehörde (Z 1). Fragen Sie im Einzelfall, auf welche Ziffer sich die Bank stützt. -/
theorem frage_auskunft_ans_finanzamt :
    pruefung { dritterOhneGrund with anfrager := .abgabenbehoerde } = .geheimnisGilt ∧
    pruefung { dritterOhneGrund with anfrager := .abgabenbehoerde, massgabeErfuellt := true } = .darfOffenbaren (.abs2 11) ∧
    meldeausnahme .gmsg true false ⟨2027, 1, 2⟩ = .ja ∧
    pruefung { dritterOhneGrund with anfrager := .finanzstrafbehoerde, massgabeErfuellt := true, vorsatzFinanzvergehen := true } =
      .darfOffenbaren (.abs2 1) := by
  decide

open BWG.Sparbuch in
/-- **Frage:** Ich will mein gebundenes Sparbuch bei einer Bank in Österreich fünf Monate vor Ablauf auflösen. Darf die Bank dafür etwas verlangen?
    **Antwort:** Ja, Vorschusszinsen von 1 Promille des Betrags für jeden vollen Monat, um den Sie die Bindung nicht einhalten,
    aber nie mehr als die Habenzinsen, die Ihnen insgesamt gutgeschrieben wurden (§ 32 Abs 8 BWG). Bei 10 000 Euro sind das
    50 Euro; haben Sie nur 30 Euro Zinsen bekommen, dann 30 Euro. -/
theorem frage_vorschusszinsen :
    vorschusszinsenCent 1000000 5 12000 = 5000 ∧ vorschusszinsenCent 1000000 5 3000 = 3000 := by
  decide

open BWG.JugendWertstellung in
/-- **Frage:** Meine österreichische Bank verschmilzt mit einer anderen. Muss ich das erfahren, und kann ich mein Geld wegbringen?
    **Antwort:** Ja, mindestens einen Monat vorher, außer die FMA stimmt einer kürzeren Frist zu (§ 37a Abs 5 BWG). Dann können Sie
    drei Monate ab der Mitteilung ohne Entgelt abheben oder übertragen, was über der Deckungssumme der Einlagensicherung liegt,
    höchstens so viel wie beim Vorgang. Bei 150 000 Euro und einer Deckung von 100 000 Euro sind das 50 000 Euro. Reagieren Sie
    innerhalb der drei Monate. -/
theorem frage_bankenfusion :
    vorgangInfoRechtzeitig false .keine ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ false = .ja ∧
    abhebungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ = .ja ∧
    abziehbarCent 15000000 15000000 10000000 = 5000000 := by
  decide

end AustrianLawLean.Fragen.BankKontoUndSparbuch
