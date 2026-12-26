import AustrianLawLean.VersVG.Doppelversicherung
import AustrianLawLean.VersVG.FremdeRechnung
import AustrianLawLean.VersVG.Interessewegfall
import AustrianLawLean.VersVG.Rettung
import AustrianLawLean.VersVG.Schadensfeststellung
import AustrianLawLean.VersVG.Veraeusserung

/-!
# Fragen: Schaden, Gutachten, Verkauf bei Sachversicherungen

Beispielfragen zu `VersVG.Versicherungswert`, `Doppelversicherung`, `Rettung`, `Schadensfeststellung`, `Regress`, `Interessewegfall`, `Veraeusserung` und `FremdeRechnung` (§§ 49 bis 80 VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungSchaden

open AustrianLawLean.Grundlagen (Datum)

open VersVG.Versicherungswert in
/-- **Frage:** Ihr Hausrat ist 100.000 Euro wert, versichert haben Sie nur 60.000. Ein Rohrbruch richtet 10.000 Euro Schaden an. Bekommen Sie den ganz ersetzt? **Antwort:** Nein, nur 6.000 Euro. Weil die Summe 60 Prozent des Werts deckt, zahlt der Versicherer auch nur 60 Prozent des Schadens.
    Ist der Hausrat auf erstes Risiko versichert, bekommen Sie die vollen 10.000 Euro. Sehen Sie nach, ob Ihr Vertrag das vorsieht oder auf die Kürzung verzichtet. -/
theorem frage_zu_niedrig_versichert :
    entschaedigung ⟨6000000, 10000000, none, false, .teilSache, 1000000⟩ = some 600000 ∧
    entschaedigung ⟨6000000, 10000000, none, true, .teilSache, 1000000⟩ = some 1000000 := by decide

open VersVG.Doppelversicherung in
/-- **Frage:** Ihre Rückholung aus dem Urlaub kostet 9.000 Euro. Sie sind über die Kreditkarte bis 6.000 Euro und über einen Klub bis 12.000 Euro versichert. Bekommen Sie von beiden Geld? **Antwort:** Ja, aber zusammen nur 9.000 Euro. Sie können alles vom Klub verlangen, außer sein Vertrag zahlt nur nachrangig; die Versicherer teilen sich die Kosten dann untereinander.
    Melden Sie beiden, dass es den anderen gibt. Vergessen Sie das, verlieren Sie den Schutz in der Regel trotzdem nicht. -/
theorem frage_doppelt_versichert :
    kundeBekommt 900000 [karte, klub] = 900000 ∧ klub.schuldet = 900000 ∧ traegt 900000 [karte, klub] karte = 360000 ∧
    traegt 900000 [karte, klub] klub = 540000 ∧ schutzWeg ⟨2026, 11, 2⟩ false true false = some .nein := by decide

open VersVG.Rettung in
/-- **Frage:** Sie weichen einem Reh aus und fahren in den Zaun. Ihre Teilkasko deckt nur Zusammenstöße mit Tieren. Zahlt sie? **Antwort:** Meistens ja, wenn der Zusammenstoß unmittelbar bevorstand oder Sie das annehmen durften. Das müssen Sie beweisen. Ersetzt werden dann die Kosten der Rettung, hier also der Schaden am Auto durch den Zaun. Bei einem Hasen gilt das in der Regel nicht. -/
theorem frage_reh_ausgewichen :
    ersatz ⟨300000, ausweichenGeboten true true, false⟩ true 2000000 2000000 0 = some 300000 ∧
    ersatz ⟨300000, ausweichenGeboten true false, false⟩ true 2000000 2000000 0 = none ∧
    ersatz ⟨300000, ausweichenGeboten false true, false⟩ true 2000000 2000000 0 = some 0 := by decide

open VersVG.Rettung in
/-- **Frage:** Ihr Sohn hat den Herd eingeschaltet und ist weggegangen, die Küche ist ausgebrannt. Zahlt die Haushaltsversicherung, auch wenn das grob fahrlässig war? **Antwort:** In der Regel ja, denn sein Fehler zählt nicht als Ihrer. Haben Sie selbst den Herd grob fahrlässig angelassen, zahlt sie nach dem Gesetz nichts; viele Verträge sind hier aber großzügiger. Anders kann es sein, wenn Ihr Sohn für Sie den ganzen Vertrag abwickelt. -/
theorem frage_herd_angelassen :
    freiNach61 false .helfer .groberFahrlaessigkeit = some false ∧ freiNach61 false .kunde .groberFahrlaessigkeit = some true ∧
    freiNach61 false .kunde .leichteFahrlaessigkeit = some false ∧ freiNach61 false .bevollmaechtigter .groberFahrlaessigkeit = some true := by decide

open VersVG.Schadensfeststellung in
/-- **Frage:** Im Vertrag steht, dass Sachverständige die Höhe des Schadens feststellen. Müssen Sie das Ergebnis hinnehmen? **Antwort:** Grundsätzlich ja, außer es ist offensichtlich falsch und weicht erheblich vom wirklichen Schaden ab. Dann entscheidet das Gericht. Darf nach einem Vertrag ab 1995 nur der Versicherer die Sachverständigen aussuchen, gilt die ganze Klausel nicht. -/
theorem frage_gutachten_zu_niedrig :
    let v : Datum := ⟨2020, 1, 1⟩
    entscheidet (klauselGilt v .gleichViele .sachverstaendige) (.feststellung .ordentlich false false) = .sachverstaendige ∧
    entscheidet (klauselGilt v .gleichViele .sachverstaendige) (.feststellung .ordentlich true true) = .gericht ∧
    entscheidet (klauselGilt v .anders .keiner) (.feststellung .ordentlich false false) = .gericht := by decide

open VersVG.Regress in
/-- **Frage:** Ihr Lebensgefährte beschädigt aus Unachtsamkeit Ihr Auto, die Kasko zahlt. Kann sie sich das Geld von ihm holen? **Antwort:** Nein, wenn Sie beim Schaden zusammengewohnt haben. Nur bei Absicht kann sie es. Von einem Fremden holt sie sich das Geld, aber zuerst bekommen Sie Ihren Selbstbehalt zurück. -/
theorem frage_kasko_lebensgefaehrte :
    rueckgriff .schaden false (.familieImHaushalt false) = .nein ∧ rueckgriff .schaden false (.familieImHaushalt true) = .ja ∧
    rueckgriff .schaden false .fremder = .ja ∧ 500000 - uebergang 1000000 900000 500000 = 100000 := by decide

open VersVG.Interessewegfall in
/-- **Frage:** Sie haben Ihr Auto im März verschrotten lassen und das der Kaskoversicherung erst im Juni gesagt. Müssen Sie die Prämie bis Juni zahlen? **Antwort:** Ja, bis zu dem Tag, an dem der Versicherer davon erfährt. Melden Sie so etwas daher gleich. Ob Sie von einer schon bezahlten Prämie etwas zurückbekommen, hängt vom Tarif für kurze Laufzeiten ab. -/
theorem frage_auto_verschrottet :
    praemieBis ⟨2020, 1, 1⟩ (.spaeter ⟨2026, 3, 10⟩ ⟨2026, 6, 22⟩) = .bis ⟨2026, 6, 22⟩ ∧ rueckzahlungAb ⟨2026, 6, 22⟩ .keiner = some ⟨2026, 6, 22⟩ := by decide

open VersVG.Veraeusserung in
/-- **Frage:** Sie haben ein Haus gekauft und wollen die Gebäudeversicherung des Verkäufers nicht behalten. Wie lange können Sie kündigen? **Antwort:** Bis einen Monat, nachdem Ihnen der Grundbuchsbeschluss zugestellt wurde. Haben Sie erst später von der Versicherung erfahren, läuft der Monat ab diesem Tag; das müssen Sie beweisen. Kündigen Sie nicht, bevor Ihr Grundbuchsgesuch bei Gericht ist, das gilt nicht. Die Prämie bis zur Kündigung schuldet der Verkäufer. -/
theorem frage_haus_gekauft_kuendigen :
    erwerberRechtzeitig hauskauf ⟨2026, 11, 16⟩ = .ja ∧ erwerberRechtzeitig hauskauf ⟨2026, 11, 17⟩ = .nein ∧ erwerberRechtzeitig hauskauf ⟨2026, 9, 6⟩ = .nein ∧
    erwerberRechtzeitig { hauskauf with kenntnis := some ⟨2026, 11, 20⟩ } ⟨2026, 12, 18⟩ = .ja ∧
    zahltPraemie true .laufend .erwerber = false ∧ zahltPraemie true .laufend .veraeusserer = true := by decide +kernel

open VersVG.Veraeusserung in
/-- **Frage:** Weder Sie noch der Verkäufer haben der Versicherung gemeldet, dass das Haus jetzt Ihnen gehört. Nach zwei Monaten brennt es. Sind Sie versichert? **Antwort:** Meistens ja, denn der Verkauf hat mit dem Brand in der Regel nichts zu tun; das müssen Sie beweisen. Haben Sie die Meldung absichtlich unterlassen, zahlt der Versicherer in der Regel nichts. Wusste er schon zum Zeitpunkt der fälligen Meldung vom Verkauf, muss er trotzdem zahlen. -/
theorem frage_hauskauf_nicht_gemeldet :
    leistung vergessen = some .voll ∧ leistung { vergessen with grund := .absicht } = some .nichts ∧
    leistung { vergessen with grund := .absicht, kenntnis := some ⟨2026, 9, 14⟩ } = some .voll := by decide +kernel

open VersVG.FremdeRechnung in
/-- **Frage:** Ihr Verein hat Sie versichert, und Sie hatten einen Schaden. Können Sie selbst gegen die Versicherung klagen? **Antwort:** Ja, aber nur, wenn der Verein zustimmt, wenn Sie die Polizze haben oder wenn der Verein nach einer Ablehnung aufgibt. Sonst muss der Verein das Geld holen. Er muss es Ihnen weitergeben und darf nur abziehen, was Sie ihm wegen der versicherten Sache schulden. Der Vertrag kann es anders regeln. -/
theorem frage_ueber_verein_versichert :
    let l : Lage := ⟨true, true, false, false, false⟩
    kannKlagen l .versicherter = false ∧ kannKlagen { l with zustimmung := true } .versicherter = true ∧
    kannKlagen { l with versicherterHatPolizze := true } .versicherter = true ∧ kannKlagen { l with kundeGibtAuf := true } .versicherter = true ∧
    kannKlagen l .kunde = true ∧ weiterzugeben 500000 0 = 500000 ∧ weiterzugeben 500000 20000 = 480000 := by decide

end AustrianLawLean.Fragen.VersicherungSchaden
