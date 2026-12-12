import AustrianLawLean.PartG.Spenden
import AustrianLawLean.PartG.Meldung
import AustrianLawLean.PartG.Wahlwerbung
import AustrianLawLean.PartG.Sanktionen
import AustrianLawLean.PartG.Foerderung

/-!
# Fragen: Parteien und Politikfinanzierung

Beispielfragen an die Module von AP 152 (Parteiengesetz 2012, Parteien-Förderungsgesetz 2012). Die Antworten gelten im Modell (siehe Dateikopf der Module) mit den
Euro-Beträgen des Jahres 2026 aus der Verlautbarung von Statistik Austria zum Parteiengesetz. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Parteienfinanzierung

/-! ## Parteispenden -/

open PartG.Spenden PartG.Valorisierung in
/-- **Frage:** Eine Bekannte will der Ortsgruppe einer Partei im Jahr 2026 bar 600 Euro spenden. Darf die Partei das Geld annehmen?
    **Antwort:** Nein, eine Barspende über 580 Euro darf die Partei im Jahr 2026 nicht annehmen (§ 6 Abs 6 Z 7 PartG, der Betrag von ursprünglich 500 Euro wird jährlich valorisiert);
    sie wäre unverzüglich an den Rechnungshof weiterzuleiten (Abs 7). Dieselben 600 Euro per Überweisung wären kein Fall des Abs 6. -/
theorem frage_barspende :
    verbotsgruende betraege2026 { betrag := 60000, bar := true } = [.z7Bar] ∧
    verbotsgruende betraege2026 { betrag := 60000 } = [] ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 60000, bar := true } 60000 60000) = .anRechnungshof := by
  decide

open PartG.Spenden PartG.Valorisierung in
/-- **Frage:** Ein Unternehmer hat einer Partei im Jahr 2026 schon 7 000 Euro gespendet und will 5 000 Euro nachlegen. Ist das zulässig?
    **Antwort:** Nein, pro Spender sind im Jahr 2026 nur insgesamt 9 900 Euro zulässig (§ 6 Abs 5 PartG; im Gesetzestext stehen noch 7 500 Euro, valorisiert nach § 14 Abs 2). Mit 12 000 Euro ist die Summe überschritten;
    der überschießende Betrag (2 100 Euro) ist spätestens vier Monate nach Erhalt rückzuerstatten, sonst an den Rechnungshof weiterzuleiten (Abs 7; dass nur der Überschuss und nicht die ganze Spende gemeint ist, ist Lesart: Abs 7 sagt „unzulässige Spenden“). -/
theorem frage_spendergrenze :
    (pruefe betraege2026 {} false { betrag := 500000 } 1200000 10000000).ueberSpendergrenze = true ∧
    (pruefe betraege2026 {} false { betrag := 200000 } 900000 10000000).ueberSpendergrenze = false ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 500000 } 1200000 10000000) = .rueckerstattenSonstRechnungshof := by
  decide

open PartG.Valorisierung in
/-- **Frage:** Die Grenze je Spender betrug 2025 laut Statistik Austria 9 565 Euro, 2026 sind es 9 900 Euro. Lässt sich das aus dem Index des Vorjahres (3,5 %) nachrechnen?
    **Antwort:** Ja: 9 565 Euro mal 1,035 sind 9 899,775 Euro, aufgerundet auf den nächsten 5-Euro-Betrag 9 900 Euro (§ 14 Abs 2 Satz 1 PartG, in der Lesart von `fortschreiben`: Vorjahresbetrag mal Index, einmal aufgerundet).
    Bei einem Rückgang des Index um 1,0 % gäbe die Rechnung 9 470 Euro, also weniger als im Vorjahr; ein Sinken ist nach § 14 Abs 2 („vermindern oder erhöhen“) möglich, ist in der Tabelle aber nie vorgekommen. -/
theorem frage_spendergrenze_nachrechnen :
    fortschreiben betraege2025.spenderJahr 1035 = 990000 ∧ fortschreiben betraege2025.spenderJahr 990 = 947000 ∧
    fortschreiben betraege2025.spenderJahr 1035 = betraege2026.spenderJahr := by
  decide

open PartG.Valorisierung in
/-- **Frage:** Stimmt die für 2023 verlautbarte Spendenobergrenze je Partei (860 970 Euro) mit der Rechnung in der Lesart des Modells überein?
    **Antwort:** Nein, um 5 Euro nicht: Aus dem verlautbarten Betrag 2022 (793 520,91 Euro) und 8,5 % gibt die Rechnung in der Lesart von `fortschreiben`
    (Vorjahresbetrag mit Cent, einmal auf 5 Euro aufgerundet) 860 975 Euro, verlautbart sind 860 970 Euro. Vom Betrag 2022 ohne Cent (793 520 Euro) aus
    ergibt dieselbe Rechnung 860 970 Euro wie verlautbart (`rechnung_2023_ohne_cent`); ein anderer Index allein erklärt den Unterschied nicht
    (`kein_gemeinsamer_faktor`). Welche Rechnung die Verlautbarung angestellt hat, sagt sie nicht; für 2026 stimmt jeder Betrag mit der Rechnung überein
    (`fortgeschrieben`). -/
theorem frage_spendenobergrenze_2023 :
    fortschreiben betraege2022.spendenGesamt 1085 = 86097500 ∧ betraege2023.spendenGesamt = 86097000 ∧
    fortschreiben 79352000 1085 = betraege2023.spendenGesamt ∧
    fortgeschrieben betraege2025 1035 = betraege2026 := by
  decide

/-! ## Wahlkampf -/

open PartG.Wahlwerbung PartG.Valorisierung in
/-- **Frage:** Im Gesetz steht, eine Partei dürfe im Wahlkampf zur Nationalratswahl höchstens 7 Millionen Euro aufwenden. Darf sie im Jahr 2026 trotzdem 8 Millionen Euro ausgeben?
    **Antwort:** Ja, denn die Höchstsumme wird jährlich mit dem Verbraucherpreisindex valorisiert (§ 14 Abs 2 PartG) und beträgt 2026 laut Statistik Austria 9 234 680 Euro (§ 4 Abs 1 PartG).
    Die Aufwendungen der nahestehenden Organisationen, der Personenkomitees und der Wahlwerber (über deren Freibetrag) zählen mit; zählt man sie dazu, kann die Grenze trotzdem überschritten sein. -/
theorem frage_wahlkampf_hoechstsumme :
    wortlaut.wahlwerbungHoechst < 800000000 ∧
    eingehalten betraege2026 { partei := 800000000, nahestehende := 0, komitees := 0, wahlwerber := [] } = true ∧
    eingehalten betraege2026 { partei := 800000000, nahestehende := 100000000, komitees := 50000000, wahlwerber := [] } = false := by
  decide

/-! ## Berichte und Sanktionen -/

open PartG.Meldung PartG.Sanktionen in
/-- **Frage:** Eine im Landtag vertretene Partei gibt ihren Rechenschaftsbericht für 2026 am 15. Oktober 2027 beim Rechnungshof ab; der Rechnungshof hat keine Nachfrist gewährt. War das rechtzeitig?
    **Antwort:** Nein, der Rechenschaftsbericht ist bis zum 30. September des folgenden Jahres zu übermitteln (§ 5 Abs 7 PartG), im Beispiel bis 30. September 2027. Gewährt der Rechnungshof eine Nachfrist von bis zu drei Monaten, wäre der 15. Oktober 2027 rechtzeitig;
    ohne sie droht eine Geldbuße von bis zu 50 000 Euro (§ 12 Abs 5 PartG). -/
theorem frage_rechenschaftsbericht_verspaetet :
    rechenschaftsberichtTermin 2026 0 ⟨2027, 10, 15⟩ = .verspaetet ∧
    rechenschaftsberichtTermin 2026 3 ⟨2027, 10, 15⟩ = .inNachfrist ∧
    geldbusseVerspaetung = .rahmen 0 5000000 := by
  decide

/-! ## Parteienförderung -/

open PartG.Foerderung in
/-- **Frage:** Eine Partei erreicht bei der Nationalratswahl 3 Prozent der gültigen Stimmen, bekommt aber kein Grundmandat und zieht nicht in den Nationalrat ein. Erhält sie trotzdem Parteienförderung des Bundes?
    **Antwort:** Ja, für das Wahljahr, denn sie hat mehr als 1 vH der gültigen Stimmen erhalten (§ 1 Abs 3 PartFörG); sie bekommt je Stimme einen Betrag, im Gesetzestext 2,5 Euro (hier zum Ausgangsbetrag gerechnet: bei 150 000 Stimmen 375 000 Euro), und zwar nur einmal, innerhalb von sechs Monaten nach der Wahl, wenn die Partei das Begehren beim Bundeskanzleramt bis spätestens zum letzten Tag des dritten auf die Wahl folgenden Monats stellt (§ 3 Abs 1 PartFörG; die Frist ist hier nicht geprüft, siehe `antragsfristWahl`).
    Mit genau 1 vH der Stimmen gäbe es nichts. -/
theorem frage_kleinpartei :
    kleinparteiAnspruch 5000000 150000 = true ∧ kleinparteiFoerderung ausgangsbetraege 5000000 150000 = 37500000 ∧
    kleinparteiAnspruch 5000000 50000 = false := by
  decide

end AustrianLawLean.Fragen.Parteienfinanzierung
