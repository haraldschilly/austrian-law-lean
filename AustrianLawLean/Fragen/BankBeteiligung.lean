import AustrianLawLean.BWG.Beteiligung
import AustrianLawLean.BWG.Verschmelzung
import AustrianLawLean.BWG.Bewilligungen

/-!
# Fragen: Bankanteile kaufen, Bankverschmelzung und Versicherung von der Bank

Beispielfragen an die Module zu §§ 20 bis 21 BWG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge, Daten und
Personen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: sieben Fragen zu Bankanteilen (Anzeige, Familie, Versäumnis, Prüfdauer, Verkauf), Verschmelzung und Versicherungsvermittlung durch die Bank | `frage_bankaktien_ab_wann`, `frage_bankaktien_gemeinsam`, `frage_bankanzeige_vergessen`, `frage_bankanteile_pruefdauer`, `frage_bankaktien_verkaufen`, `frage_bankverschmelzung_pruefung`, `frage_bank_versicherung_bewilligung`

namespace AustrianLawLean.Fragen.BankBeteiligung

open Grundlagen AustrianLawLean.BWG
open AustrianLawLean.BWG.Beteiligung AustrianLawLean.BWG.Beurteilungsverfahren

/-! ## Anteile an einer Bank -/

/-- **Frage:** Ich wohne in Österreich und will privat Aktien einer österreichischen Bank kaufen. Muss ich das der FMA melden?
    **Antwort:** Ja, sobald Sie damit erstmals 10 % der Stimmrechte oder des Kapitals erreichen. Dasselbe gilt, wenn Sie schon
    darunter maßgeblichen Einfluss bekommen, und wieder beim Erreichen von 20, 30 oder 50 % oder wenn die Bank Ihr Tochterunternehmen
    würde. Melden Sie vor dem Kauf schriftlich an die Finanzmarktaufsicht (FMA), mit den verlangten Unterlagen (§§ 20 Abs 1 und 20b Abs 3 BWG). Eine bloße Erhöhung, die keine dieser Grenzen
    berührt, ist nicht anzuzeigen. -/
theorem frage_bankaktien_ab_wann :
    anzeigepflichtErwerb .keine ⟨0, 0, .nein, false⟩ ⟨1000, 900, .nein, false⟩ = .ja ∧
    anzeigepflichtErwerb .keine ⟨0, 0, .nein, false⟩ ⟨999, 999, .nein, false⟩ = .nein ∧
    anzeigepflichtErwerb .keine ⟨500, 500, .nein, false⟩ ⟨500, 500, .ja, false⟩ = .ja ∧
    anzeigepflichtErwerb .keine ⟨1500, 1500, .nein, false⟩ ⟨2000, 1500, .nein, false⟩ = .ja ∧
    anzeigepflichtErwerb .keine ⟨1500, 1500, .nein, false⟩ ⟨1999, 1999, .nein, false⟩ = .nein := by
  decide

/-- **Frage:** Wir wollen in der Familie gemeinsam Aktien einer Bank in Österreich kaufen, jeder weniger als 10 %. Müssen wir das melden?
    **Antwort:** Ja, wenn Sie gemeinsam handeln und zusammen 10 % erreichen oder eine höhere Grenze berühren. Ob eine Familie
    gemeinsam handelt, hängt vom Einzelfall ab. Die Anzeige an die FMA können alle zusammen oder jeder einzeln machen, und zwar vor
    dem Kauf und schriftlich (§ 20 Abs 1 BWG). -/
theorem frage_bankaktien_gemeinsam :
    anzeigepflichtErwerb .keine ⟨0, 0, .nein, false⟩ (zusammen ⟨600, 600, .nein, false⟩ ⟨500, 500, .nein, false⟩) = .ja ∧
    anzeigepflichtErwerb .keine ⟨0, 0, .nein, false⟩ ⟨600, 600, .nein, false⟩ = .nein ∧
    anzeigeGemeinsamGenuegt true false false = true ∧ anzeigeGemeinsamGenuegt false false true = true := by
  decide

/-- **Frage:** Ich habe mindestens 10 % an einer österreichischen Bank gekauft und die Meldung vergessen. Darf ich bei der Versammlung abstimmen?
    **Antwort:** Nein, Ihre Stimmrechte aus Ihren Aktien der Bank ruhen von Gesetzes wegen. Das endet, wenn die FMA feststellt, dass der
    Erwerb nicht untersagt worden wäre oder dass der Grund einer Untersagung weggefallen ist (§ 20 Abs 4 BWG). Wenden Sie sich mit
    der Anzeige an die FMA, sie muss außerdem Maßnahmen gegen Sie ergreifen. Für ein Förder-Kreditinstitut gilt diese Regel nicht. -/
theorem frage_bankanzeige_vergessen :
    stimmrechteRuhen .keine (some .keineAnzeige) false false = .ja ∧
    stimmrechteRuhen .keine (some .keineAnzeige) true false = .nein ∧
    stimmrechteRuhen .keine (some .keineAnzeige) false true = .nein ∧
    fmaMussEinschreiten .keine (some .keineAnzeige) = .ja ∧
    stimmrechteRuhen .foerderKreditinstitut (some .keineAnzeige) false false = .nein := by
  decide

/-- **Frage:** Ich habe in Österreich den Kauf einer größeren Bankbeteiligung angezeigt. Gilt der Kauf als genehmigt, wenn die FMA schweigt?
    **Antwort:** Ja, nach Ablauf der Prüffrist: Untersagt die FMA den Erwerb nicht schriftlich in der Frist, gilt er als
    genehmigt (§ 20a Abs 2 BWG). Bei Banken mit Einlagengeschäft entscheidet am Ende die Europäische Zentralbank, die Anzeige geht
    trotzdem an die FMA. Die Frist sind höchstens 60 Arbeitstage ab der schriftlichen Bestätigung, dass Anzeige und Unterlagen da
    sind. Verlangt die FMA weitere Informationen, ruht die Frist bis zu 20, in manchen Fällen 30 Arbeitstage. Erwerben
    Sie nicht, bevor die Frist abgelaufen ist, sonst ruhen die Stimmrechte. -/
theorem frage_bankanteile_pruefdauer :
    -- bestätigt am 1. März 2027; Ostermontag, Himmelfahrt, Pfingstmontag und Fronleichnam sind frei, der Karfreitag ist strittig
    erwerbsErgebnis ⟨[⟨2027, 3, 29⟩, ⟨2027, 5, 6⟩, ⟨2027, 5, 17⟩, ⟨2027, 5, 27⟩], [⟨2027, 3, 26⟩]⟩ (some ⟨2027, 3, 1⟩) .keines
      false false none none ⟨2027, 6, 1⟩ = .genehmigt ∧
    erwerbsErgebnis ⟨[⟨2027, 3, 29⟩, ⟨2027, 5, 6⟩, ⟨2027, 5, 17⟩, ⟨2027, 5, 27⟩], [⟨2027, 3, 26⟩]⟩ (some ⟨2027, 3, 1⟩) .keines
      false false none none ⟨2027, 5, 28⟩ = .laeuft ∧
    erwerbsErgebnis ⟨[], []⟩ none .keines false false none none ⟨2027, 6, 1⟩ = .offen ∧
    hemmungsHoechstdauer false false = 20 ∧ hemmungsHoechstdauer true true = 30 ∧
    stimmrechteRuhen .keine (some .imBeurteilungszeitraum) false false = .ja := by
  decide +kernel

/-- **Frage:** Ich verkaufe in Österreich einen Teil meiner Bankaktien und habe danach weniger als 10 %. Muss ich das melden?
    **Antwort:** Ja. Auch die beschlossene Aufgabe einer qualifizierten Beteiligung und das Unterschreiten von 20, 30 oder 50 % ist
    vorher schriftlich der FMA anzuzeigen (§ 20 Abs 2 BWG). Die Bank muss ihrerseits melden, sobald sie davon erfährt
    (§ 20 Abs 3 BWG). -/
theorem frage_bankaktien_verkaufen :
    anzeigepflichtAufgabe .keine ⟨1500, 1500, .nein, false⟩ ⟨900, 900, .nein, false⟩ = .ja ∧
    anzeigepflichtAufgabe .keine ⟨2500, 2500, .nein, false⟩ ⟨2000, 2000, .nein, false⟩ = .nein ∧
    bankMussAnzeigen .keine true true = .ja := by
  decide

/-! ## Verschmelzung und Versicherung -/

/-- **Frage:** Meine Bank in Österreich soll in eine andere Bank verschmolzen werden. Prüft das die Bankenaufsicht?
    **Antwort:** Ja, die FMA, wenn sie das Institut beaufsichtigt, das daraus hervorgeht; bei bedeutenden Banken kann das die
    Europäische Zentralbank sein. Die Banken müssen den Vorgang nach Annahme des Plans und vor dem Vollzug anzeigen (§ 20l BWG).
    Außerhalb einer Bankengruppe darf die Verschmelzung erst mit Bewilligung vollzogen werden; innerhalb genügt auch, dass die
    Behörde sie in der Prüffrist nicht untersagt (§ 20m Abs 8 BWG). Für Anträge vor dem 30. Oktober 2026 gilt noch das frühere
    Verfahren (§ 107 Abs 123 BWG). Braucht dabei jemand eine neue Konzession,
    gilt statt dieser Prüfung das Konzessionsverfahren (§ 20m Abs 7 BWG). -/
theorem frage_bankverschmelzung_pruefung :
    Verschmelzung.fmaZustaendig .aufnahme false true = true ∧ Verschmelzung.fmaZustaendig .aufnahme true false = false ∧
    Verschmelzung.anzeigeZeitpunktRichtig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .ja ∧
    Verschmelzung.abschlussZulaessig .keine false false false none = .nein ∧
    Verschmelzung.abschlussZulaessig .keine false true false (some .genehmigt) = .ja ∧
    Bewilligungen.bewilligung .keine .alteZiffer1oder6oder7 (some ⟨2026, 10, 29⟩) = .altesRecht ∧
    Verschmelzung.beurteilungEntfaellt true false = true := by
  decide +kernel

/-- **Frage:** Meine Bank in Österreich will mir eine Versicherung vermitteln. Braucht sie dafür eine eigene Bewilligung der Aufsicht?
    **Antwort:** Ja, grundsätzlich eine Bewilligung der FMA (§ 21 Abs 1 Z 8 BWG). Keine braucht sie, wenn sie die Vermittlung schon
    vor dem Inkrafttreten der Neuregelung 2018 angezeigt hatte (§ 103x BWG). Auch dann muss sie die Ausübungs- und Standesregeln
    der Gewerbeordnung für Versicherungsvermittlung einhalten. Fragen Sie die FMA, ob die Bank das darf. -/
theorem frage_bank_versicherung_bewilligung :
    Bewilligungen.bewilligung .keine (.versicherungsvermittlung false) none = .noetig ∧
    Bewilligungen.bewilligung .keine (.versicherungsvermittlung true) none = .nichtNoetig ∧
    Bewilligungen.gewoRegelGilt .ausuebungsbestimmungen = true ∧
    Bewilligungen.gewoRegelGilt .versicherungspflicht137c = false := by
  decide +kernel

end AustrianLawLean.Fragen.BankBeteiligung
