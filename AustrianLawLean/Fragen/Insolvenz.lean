import AustrianLawLean.IO.Insolvenzgruende
import AustrianLawLean.IO.Sanierung
import AustrianLawLean.IO.InsolvenzGmbH
import AustrianLawLean.URG.Reorganisation
import AustrianLawLean.EKEG.Eigenkapitalersatz

/-!
# Fragen: Krise und Insolvenz der Gesellschaft

Beispielfragen an die Module von AP 24. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Insolvenz

/-! ## Insolvenzantrag -/

open IO.Insolvenzgruende in
/-- **Frage:** Unsere GmbH hat am 1. März die Zahlungen eingestellt. Ist ein Antrag auf Eröffnung des
    Insolvenzverfahrens am 1. Mai noch rechtzeitig?
    **Antwort:** Nein, der 1. Mai ist der 61. Tag nach dem Eintritt der Zahlungsunfähigkeit. Der 30. April
    (60. Tag) war die Höchstfrist nach § 69 Abs 2 IO, und auch sie gilt nur, wenn der Antrag nicht
    schuldhaft verzögert wurde. Nur bei einer durch eine Naturkatastrophe eingetretenen Zahlungsunfähigkeit
    gelten 120 Tage. -/
theorem frage_antrag_60_tage :
    rechtzeitig ⟨0, 60, false, false, false⟩ = true ∧
    rechtzeitig ⟨0, 61, false, false, false⟩ = false ∧
    rechtzeitig ⟨0, 61, true, false, false⟩ = true := by
  decide

open IO.InsolvenzGmbH in
/-- **Frage:** Die Zahlungsunfähigkeit unserer GmbH ist vor zehn Tagen eingetreten. Darf die
    Geschäftsführerin heute noch einen Lieferanten bezahlen, weil sie ja 60 Tage Zeit für den Antrag hat?
    **Antwort:** Nein, im Modell ist die Zahlung nach § 25 Abs 3 Z 2 GmbHG ersatzpflichtig, weil das
    Zahlungsverbot nach der Rechtsprechung (OGH RS0131905) mit dem Eintritt der Insolvenz beginnt und nicht
    erst nach den 60 Tagen. Ausgenommen sind sorgfaltsgemäße Zahlungen (RS0131906), etwa zur
    Fortführung notwendige Zug-um-Zug-Geschäfte. -/
theorem frage_zahlung_in_der_frist :
    zahlungErsatzpflichtig 0 10 false = true ∧
    zahlungErsatzpflichtig 0 10 true = false := by
  decide

/-! ## Überschuldung -/

open IO.Insolvenzgruende in
/-- **Frage:** Unsere GmbH hat Verbindlichkeiten von 150 000 Euro und Vermögen von 100 000 Euro. Ist sie
    deshalb überschuldet?
    **Antwort:** Nein, nicht allein deshalb. Im Modell (OGH RS0064962) ist die GmbH überschuldet im Sinn
    des § 67 IO nur bei rechnerischer Überschuldung und negativer Fortbestehensprognose; bei positiver
    Prognose nicht. Gibt ein Gläubiger einen Rangrücktritt über 60 000 Euro ab, ist sie auch rechnerisch
    nicht mehr überschuldet. -/
theorem frage_negatives_eigenkapital :
    rechnerischUeberschuldet ⟨10000000, 15000000, 0, true⟩ = true ∧
    ueberschuldet ⟨10000000, 15000000, 0, true⟩ = false ∧
    ueberschuldet ⟨10000000, 15000000, 0, false⟩ = true ∧
    rechnerischUeberschuldet ⟨10000000, 15000000, 6000000, false⟩ = false := by
  decide

/-! ## Sanierungsplan -/

open IO.Sanierung in
/-- **Frage:** Reichen 15 % der Forderungen binnen zwei Jahren für einen Sanierungsplan?
    **Antwort:** Nein, der Sanierungsplan braucht nach § 141 Abs 1 IO mindestens 20 % in längstens zwei
    Jahren. Für die Eigenverwaltung nach § 169 Abs 1 IO müssen es mindestens 30 % sein (bei
    vollständigen Urkunden); mit 29,9 % gibt es keine Eigenverwaltung. -/
theorem frage_mindestquote :
    angebotZulaessig ⟨150, 24, false⟩ = false ∧
    angebotZulaessig ⟨200, 24, false⟩ = true ∧
    entscheidung { antragVollstaendig with quotePromille := 299 } false = .keineEigenverwaltung ∧
    entscheidung antragVollstaendig false = .eigenverwaltung := by
  decide

/-! ## Gesellschafterdarlehen -/

open EKEG.Eigenkapitalersatz in
/-- **Frage:** Ich halte 40 % an einer GmbH, die nach ihrem letzten Jahresabschluss in der Krise ist, und
    habe ihr 20 000 Euro auf zwei Jahre geliehen. Darf ich das Darlehen zurückbekommen, solange die
    Gesellschaft nicht saniert ist?
    **Antwort:** Nein. Das Darlehen ist im Modell Eigenkapital ersetzend (§ 1 EKEG: Gesellschafterin mit
    mindestens 25 % in der Krise), und für solche Kredite gilt die Rückzahlungssperre des § 14 EKEG:
    Rückforderbar ist nichts, solange die Gesellschaft nicht saniert ist; was dennoch gezahlt wird, ist
    zurückzuerstatten. -/
theorem frage_gesellschafterdarlehen :
    ersetzend .kapitalgesellschaft ⟨false, 400, false⟩ (.geld 730) false ⟨false, false, true, false⟩
      ⟨true, false, false⟩ = true ∧
    rueckforderbar true false none 2000000 = 0 ∧
    rueckerstattung 2000000 (rueckforderbar true false none 2000000) = 2000000 := by
  decide

open EKEG.Eigenkapitalersatz in
/-- **Frage:** Unsere GmbH hat einen Sanierungsplan mit 30 % Quote erfüllt und ist jetzt saniert. Kann ich
    mein Eigenkapital ersetzendes Darlehen von 20 000 Euro jetzt ganz zurückfordern?
    **Antwort:** Nein, im Modell nur 6 000 Euro. Nach § 14 Abs 1 EKEG bleibt die Forderung nach einem
    bestätigten Sanierungsplan gesperrt, „soweit der Rückzahlungsanspruch die Sanierungsplanquote
    übersteigt“, und nach den Erläuterungen zur Regierungsvorlage gilt diese Kürzung auch nach der Sanierung
    (eine Entscheidung des OGH dazu fand sich nicht). Ohne Sanierungsplan wäre nach der Sanierung alles
    rückforderbar; vor der Sanierung wäre auch mit dem Sanierungsplan nichts rückforderbar. -/
theorem frage_darlehen_nach_sanierungsplan :
    rueckforderbar true true (some 300) 2000000 = 600000 ∧
    rueckforderbar true true none 2000000 = 2000000 ∧
    rueckforderbar true false (some 300) 2000000 = 0 := by
  decide

/-! ## Verlust des Stammkapitals -/

open IO.InsolvenzGmbH URG.Reorganisation in
/-- **Frage:** Unsere GmbH hat 35 000 Euro Stammkapital, das Eigenkapital in der Bilanz beträgt noch
    17 000 Euro. Muss die Geschäftsführerin die Generalversammlung einberufen?
    **Antwort:** Ja, ohne Verzug: Nach § 36 Abs 2 GmbHG ist die Hälfte des Stammkapitals verloren, wenn
    das Eigenkapital höchstens die Hälfte des Stammkapitals beträgt (so im Modell), und 17 000 Euro
    liegen unter 17 500 Euro. Bei 18 000 Euro Eigenkapital und gesunden URG-Kennzahlen wäre es nicht so. -/
theorem frage_halbes_stammkapital :
    einberufungOhneVerzug 3500000 { gesund with eigenkapital := 1700000 } = true ∧
    einberufungOhneVerzug 3500000 { gesund with eigenkapital := 1800000 } = false := by
  decide

end AustrianLawLean.Fragen.Insolvenz
