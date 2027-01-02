import AustrianLawLean.BWG.Organgeschaefte
import AustrianLawLean.BWG.Aufsichtsrat
import AustrianLawLean.BWG.Ausschuettung
import AustrianLawLean.BWG.Immobilienkredite
import AustrianLawLean.BWG.Grosskredite

/-!
# Fragen: Kredite an Organe, Aufsichtsrat, Dividende und Wohnkredit bei Banken (§§ 23h bis 28a BWG)

Rechtsstand 2. Jänner 2027 (`BWG.Organgeschaefte`, `BWG.Aufsichtsrat`, `BWG.Ausschuettung`, `BWG.Immobilienkredite`).
Die Antworten sind Beispiele; keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: sieben Fragen zu Banken (Kredit an Beschäftigte und Angehörige, Rückzahlung, Aufsichtsrat, Dividende, Wohnkredit) | `frage_bank_kredit_beschaeftigte`, `frage_bank_kredit_ehefrau_geschaeftsleiterin`, `frage_bank_organkredit_ohne_zustimmung`, `frage_bank_aufsichtsrat_mandate`, `frage_bank_vorsitz_nach_geschaeftsleitung`, `frage_bank_dividende_puffer`, `frage_bank_wohnkredit_obergrenze`

namespace AustrianLawLean.Fragen.BankOrganeUndKapital

open Grundlagen Grundlagen.Wertung AustrianLawLean.BWG
open AustrianLawLean.BWG.Organgeschaefte AustrianLawLean.BWG.Aufsichtsrat

/-! ## Kredite an Beschäftigte, Angehörige und Organe -/

/-- **Frage:** Ich arbeite bei einer Bank in Österreich und will dort einen Kredit, der höher ist als ein Viertel meines Jahresgehalts. Muss der Aufsichtsrat zustimmen?
    **Antwort:** Ja, bei den meisten Banken. Das gilt auch für Kredite an Ihren Ehegatten, Ihre minderjährigen Kinder und an jemanden, der für Rechnung eines von Ihnen handelt. Ausgenommen ist ein Bankgeschäft des täglichen Lebens zu marktüblichen Bedingungen. Der Aufsichtsrat kann für ein Jahr im Voraus zustimmen, und die Beschlüsse müssen auch Zinsen und Rückzahlung regeln. Fragen Sie beim Vorstand oder bei der Personalabteilung nach dem Ablauf. -/
theorem frage_bank_kredit_beschaeftigte :
    -- Jahresbezug 40 000 Euro, Kredit 30 000 Euro
    genuegtParagraph28 false .keine false .arbeitnehmer (.kredit 3000000) (some 4000000) ⟨true, false, false, true⟩ = .nein ∧
    genuegtParagraph28 false .keine false .angehoerigerArbeitnehmer (.kredit 3000000) (some 4000000) ⟨true, false, false, true⟩ = .nein ∧
    genuegtParagraph28 false .keine false .strohmannArbeitnehmer (.kredit 3000000) (some 4000000) ⟨true, false, false, true⟩ = .nein ∧
    genuegtParagraph28 false .keine false .arbeitnehmer (.kredit 3000000) (some 4000000) ⟨true, true, false, true⟩ = .ja ∧
    genuegtParagraph28 false .keine false .arbeitnehmer (.taeglich true) (some 4000000) ⟨false, false, false, false⟩ = .ja ∧
    vorauszustimmungDeckt ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ true = true := by
  decide +kernel

/-- **Frage:** Meine Frau ist Geschäftsleiterin einer österreichischen Bank. Darf ich dort einen Kredit bekommen?
    **Antwort:** Ja, aber bei den meisten Banken nur mit einstimmigem Beschluss aller Geschäftsleiter und Zustimmung des Aufsichtsrats, und Ihre Frau sollte dabei nicht mitstimmen, denn der Betroffene hat kein Stimmrecht. Dasselbe gilt für Lebensgefährten, Kinder, Wahl- und Pflegekinder von Geschäftsleitern und Aufsichtsratsmitgliedern und für jemanden, der für deren Rechnung handelt. Ausgenommen sind Kredite bis zu einem Viertel des Jahresbezugs, wobei das Gesetz nicht sagt, wessen Bezug gemeint ist, und Bankgeschäfte des täglichen Lebens zu marktüblichen Bedingungen. Ist es zudem ein Großkredit ab 500 000 Euro, braucht er eine eigene vorherige Zustimmung des Aufsichtsrats. -/
theorem frage_bank_kredit_ehefrau_geschaeftsleiterin :
    genuegtParagraph28 false .keine false .angehoerigerOrgan (.kredit 10000000) none ⟨true, true, false, true⟩ = .ja ∧
    genuegtParagraph28 false .keine false .angehoerigerOrgan (.kredit 10000000) (some 4000000) ⟨true, false, false, true⟩ = .nein ∧
    genuegtParagraph28 false .keine false .angehoerigerOrgan (.kredit 10000000) (some 4000000) ⟨false, true, false, true⟩ = .nein ∧
    genuegtParagraph28 false .keine false .strohmann (.kredit 10000000) (some 4000000) ⟨true, false, false, true⟩ = .nein ∧
    ausgenommen none (.kredit 10000000) = .offen ∧ ausgenommen none (.taeglich true) = .ja ∧
    Grosskredite.zustimmungNoetig false .keine 60000000 100000000 = .ja := by
  decide

/-- **Frage:** Ich sitze im Aufsichtsrat einer österreichischen Bank und habe von ihr einen größeren Kredit bekommen, ohne dass der Aufsichtsrat zugestimmt hat. Muss ich ihn sofort zurückzahlen?
    **Antwort:** Ja, wenn der Kredit nicht unter eine Ausnahme fällt, und zwar auch gegen anders lautende Vereinbarungen. Das gilt nicht, wenn alle Geschäftsleiter ihn nachträglich einstimmig beschließen und der Aufsichtsrat nachträglich zustimmt. Geschäftsleiter und Aufsichtsratsmitglieder haften persönlich als Gesamtschuldner für die Rückzahlung, wenn sie davon wussten und nicht widersprochen haben. Ob der Kreditvertrag selbst unwirksam ist, sagt das Gesetz nicht. Lassen Sie sich rasch anwaltlich beraten. -/
theorem frage_bank_organkredit_ohne_zustimmung :
    sofortZurueckzuzahlen (.kredit 10000000) true false = true ∧ sofortZurueckzuzahlen (.kredit 10000000) true true = false ∧
    haftetFuerRueckzahlung (.kredit 10000000) true true false false = .ja ∧
    haftetFuerRueckzahlung (.kredit 10000000) true true true false = .nein := by
  decide

/-! ## Aufsichtsrat -/

/-- **Frage:** Ich führe die Geschäfte einer GmbH und sitze in zwei Aufsichtsräten. Darf ich zusätzlich in den Aufsichtsrat einer österreichischen Bank?
    **Antwort:** Nein, wenn die Bank von erheblicher Bedeutung ist: Erlaubt sind dann eine Geschäftsleitung mit zwei Aufsichtsräten oder vier Aufsichtsräte, und Sie hätten eine Geschäftsleitung mit drei. Die Finanzmarktaufsicht kann auf Antrag ein Aufsichtsratsmandat mehr genehmigen. Mandate in derselben Gruppe zählen nur einmal, Tätigkeiten bei Organisationen ohne überwiegend gewerbliche Ziele gar nicht. Bei anderen Banken gibt es diese Zählgrenze nicht, aber auch dort müssen Sie geeignet sein und genug Zeit haben. -/
theorem frage_bank_aufsichtsrat_mandate :
    mandateEingehalten true false false [⟨.geschaeftsfuehrend, none, false, false⟩, ⟨.aufsichtsrat, none, false, false⟩,
      ⟨.aufsichtsrat, none, false, false⟩, ⟨.aufsichtsrat, none, false, false⟩] = .nein ∧
    mandateEingehalten true false true [⟨.geschaeftsfuehrend, none, false, false⟩, ⟨.aufsichtsrat, none, false, false⟩,
      ⟨.aufsichtsrat, none, false, false⟩, ⟨.aufsichtsrat, none, false, false⟩] = .ja ∧
    mandateEingehalten false false false [⟨.geschaeftsfuehrend, none, false, false⟩, ⟨.aufsichtsrat, none, false, false⟩,
      ⟨.aufsichtsrat, none, false, false⟩, ⟨.aufsichtsrat, none, false, false⟩] = .ja := by
  decide

/-- **Frage:** Ich habe am 31. März 2027 als Geschäftsleiter einer österreichischen Bank aufgehört. Darf ich ab April 2029 den Vorsitz in ihrem Aufsichtsrat übernehmen?
    **Antwort:** Ja, frühestens ab dem 1. April 2029, denn dazwischen müssen zwei volle Jahre liegen. Treten Sie früher an, gelten Sie als nicht gewählt. Sie müssen auch dann die Anforderungen an den Vorsitz erfüllen, und jede Änderung im Vorsitz muss binnen zwei Wochen der Finanzmarktaufsicht gemeldet werden. Als unabhängiges Mitglied gelten Sie grundsätzlich erst fünf Jahre nach dem Ausscheiden. -/
theorem frage_bank_vorsitz_nach_geschaeftsleitung :
    vorsitzGewaehlt false .keine true ⟨2027, 3, 31⟩ ⟨2029, 3, 30⟩ = .nein ∧
    vorsitzGewaehlt false .keine true ⟨2027, 3, 31⟩ ⟨2029, 3, 31⟩ = .nein ∧
    vorsitzGewaehlt false .keine true ⟨2027, 3, 31⟩ ⟨2029, 4, 1⟩ = .offen ∧
    inLetztenJahren 5 ⟨2029, 4, 1⟩ (some ⟨2027, 3, 31⟩) = .ja ∧ inLetztenJahren 5 ⟨2032, 4, 1⟩ (some ⟨2027, 3, 31⟩) = .nein := by
  decide +kernel

/-! ## Dividende und Wohnkredit -/

/-- **Frage:** Ich halte Aktien einer österreichischen Bank, deren Kapitalpuffer knapp ist. Darf sie trotzdem unbeschränkt Dividende zahlen?
    **Antwort:** Nein, sobald sie die kombinierte Kapitalpufferanforderung nicht mehr erfüllt. Dann darf sie nichts ausschütten, bevor sie den höchstmöglichen Betrag berechnet hat, und danach höchstens diesen Betrag. Das gilt auch für Bonusaktien, Rückkäufe, in dieser Zeit zugesagte variable Vergütungen und Zinsen auf zusätzliches Kernkapital. Sie muss außerdem binnen fünf Werktagen einen Kapitalerhaltungsplan vorlegen; die Finanzmarktaufsicht kann die Frist auf zehn Werktage verlängern. -/
theorem frage_bank_dividende_puffer :
    Ausschuettung.ausschuettungZulaessig false .keine false .dividende true false false false 100 none = .nein ∧
    Ausschuettung.ausschuettungZulaessig false .keine false .dividende true false false true 100 (some 500) = .ja ∧
    Ausschuettung.ausschuettungZulaessig false .keine false .dividende true false false true 501 (some 500) = .nein ∧
    Ausschuettung.planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ false = .ja ∧
    Ausschuettung.planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ false = .nein := by
  decide +kernel

/-- **Frage:** Gibt es in Österreich noch eine gesetzliche Obergrenze dafür, wie hoch mein Wohnkredit bei einer Bank sein darf?
    **Antwort:** Nein, im Bankwesengesetz selbst steht keine; es erlaubt der Finanzmarktaufsicht nur, solche Grenzen durch Verordnung festzulegen. Die letzte solche Verordnung (KIM-V) galt nur bis 30. Juni 2025; eine Nachfolgerin haben wir nicht gefunden. Die Bank muss Ihre Kreditwürdigkeit trotzdem prüfen und kann eigene Grenzen setzen. -/
theorem frage_bank_wohnkredit_obergrenze :
    Immobilienkredite.massnahmenGelten false .keine ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2027, 3, 1⟩ .sonstiger 30000000 = .nein := by
  decide

end AustrianLawLean.Fragen.BankOrganeUndKapital
