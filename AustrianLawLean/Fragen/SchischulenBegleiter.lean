import AustrianLawLean.SbgSSchG.Begleiter
import AustrianLawLean.SbgSSchG.Ausbildung
import AustrianLawLean.KtnSSchG.Ausbildung
import AustrianLawLean.KtnSSchG.Gesellschaft
import AustrianLawLean.KtnSSchG.Aufsicht

/-!
# Fragen: Schibegleiter, Ausbildung und Aufsicht in Salzburg und Kärnten

Beispielfragen an die Module `SbgSSchG/Begleiter.lean`, `SbgSSchG/Ausbildung.lean`, `KtnSSchG/Ausbildung.lean`,
`KtnSSchG/Gesellschaft.lean` und `KtnSSchG/Aufsicht.lean`. Die Antworten gelten im Modell zu den Schischulgesetzen in der
Fassung vom 26. Dezember 2026 (siehe Dateikopf der Module, besonders die als Lesart markierten Stellen). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulenBegleiter

open AustrianLawLean.Grundlagen.Wertung.Wertung

open SbgSSchG.Begleiter in
/-- **Frage:** Sie führen in Salzburg als Schibegleiter gegen Entgelt 14 Gäste auf einer markierten Piste. Dürfen Sie das?
    **Antwort:** Offen. In Salzburg sind bis zu zwölf Gäste erlaubt. 13 bis 15 gehen nur ausnahmsweise und kurzfristig bei besonderen Gründen. Ob solche Gründe vorliegen, muss beurteilt werden. -/
theorem frage_sbg_vierzehn_gaeste :
    gruppeZulaessig ⟨2026, 1, 10⟩ .piste 14 offen offen offen = some offen ∧
    gruppeZulaessig ⟨2026, 1, 10⟩ .piste 14 ja ja offen = some ja := by decide

open SbgSSchG.Begleiter in
/-- **Frage:** Sie sind in Salzburg Schibegleiter mit Alpinlehrgang, aber ohne Schiführerprüfung. Dürfen Sie Gäste auf eine Abfahrt abseits der Pisten führen, die nicht in der Nähe einer markierten Piste verläuft?
    **Antwort:** Nein. In Salzburg dürfen Sie mit dem Alpinlehrgang nur auf markierten Pisten und auf bestimmten Abfahrten in deren Nähe führen. Schitouren darüber hinaus regelt das Salzburger Bergsportführergesetz. -/
theorem frage_sbg_abseits :
    gelaendeZulaessig ⟨2026, 1, 10⟩ true .darueberHinaus = some nein := by decide

open SbgSSchG.Begleiter in
/-- **Frage:** Sie sind Schibegleiter in Salzburg, Ihr letzter Fortbildungskurs war am 1. März 2023. Ist Ihre Pflicht im Juli 2026 noch erfüllt?
    **Antwort:** Offen. In Salzburg ist alle drei Jahre ein Kurs vorgeschrieben, ob bis zum Jahrestag oder bis Jahresende, ist nicht klar. Ab 2027 ist die Pflicht ohne neuen Kurs nicht mehr erfüllt. Ausnahmen gibt es bei einem Aufschub um ein Jahr oder mit eigener Schischulbewilligung. -/
theorem frage_sbg_kurs :
    fortbildung ⟨2023, 3, 1⟩ ⟨2026, 7, 1⟩ false false = some (.erfuellt offen) := by decide

open SbgSSchG.Ausbildung in
/-- **Frage:** Sie haben in Salzburg schon zwei Saisonen unterrichtet, bevor Sie die staatliche Schilehrerausbildung beginnen. Ersparen Sie sich damit die ganzen sechs Monate Praxis während der Ausbildung?
    **Antwort:** Nein. In Salzburg werden höchstens vier Monate nachgesehen. Mindestens zwei Monate müssen Sie während der Ausbildung an einer inländischen Schischule arbeiten. -/
theorem frage_sbg_praxis_ganz :
    praxisErbracht ⟨2026, 1, 10⟩ 0 12 ja = some nein ∧ praxisErbracht ⟨2026, 1, 10⟩ 2 12 ja = some ja := by decide

open SbgSSchG.Ausbildung in
/-- **Frage:** Sie werden am 1. März 2026 16 Jahre alt. Sind Sie in Salzburg an diesem Tag alt genug für die Landesschilehrer-Anwärterprüfung?
    **Antwort:** Ja. In Salzburg ist das Alter mit dem 16. Geburtstag erreicht. -/
theorem frage_sbg_anwaerter : alterAnwaerterpruefung ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ = some true := by decide

open KtnSSchG.Ausbildung in
/-- **Frage:** Ihr Kind ist 15 und fährt sehr gut Schi. Kann es in Kärnten den Schilehrerlehrgang besuchen und noch mit 15 die Abschlussprüfung ablegen?
    **Antwort:** Nein. In Kärnten darf es mit 15 in den Lehrgang, wenn es EU-Staatsbürgerschaft oder eine gleichgestellte hat und seine Fertigkeiten einen Abschluss erwarten lassen. Zur Abschlussprüfung darf es erst ab dem 16. Geburtstag. -/
theorem frage_ktn_fuenfzehn :
    zulassungLehrgang ⟨2011, 6, 1⟩ ⟨2026, 12, 1⟩ true ja = some ja ∧
    zulassungAbschlusspruefung ⟨2011, 6, 1⟩ ⟨2027, 2, 1⟩ true true ja = some nein := by decide

open KtnSSchG.Ausbildung in
/-- **Frage:** Sie waren sechs Jahre Geschäftsführer einer GmbH. Müssen Sie in Kärnten für die Unternehmerprüfung zum Schilehrer trotzdem den Lehrgang besuchen?
    **Antwort:** Nein. In Kärnten ersetzen mindestens fünf Jahre als Geschäftsführer einer GmbH den Lehrgang. Ob auch die Prüfung entfällt, sagt das Gesetz nicht. -/
theorem frage_ktn_gmbh : ersatzNachweis ⟨2026, 1, 1⟩ false false 72 0 = some ja := by decide

open KtnSSchG.Gesellschaft in
/-- **Frage:** Ihre GmbH will in Kärnten eine Schischule betreiben. Ihr Geschäftsführer sitzt im vertretungsbefugten Organ und erfüllt die persönlichen Voraussetzungen, hat aber keine Anordnungsbefugnis. Reicht das?
    **Antwort:** Nein. In Kärnten braucht auch ein Organmitglied die Befugnis, Anordnungen zu treffen, die zu seiner Aufgabe passt. -/
theorem frage_ktn_gmbh_befugnis :
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ ⟨.organ, true, nein, ja⟩ = some nein := by decide

open KtnSSchG.Aufsicht in
/-- **Frage:** Sie haben die deutsche Staatsbürgerschaft und wollen in Kärnten Aufsichtsorgan für den Schiunterricht werden. Geht das nach dem Gesetz?
    **Antwort:** Nein. Das Kärntner Gesetz verlangt dafür die österreichische Staatsbürgerschaft. Ob das Unionsrecht etwas anderes verlangt, ist eine gesonderte Frage. -/
theorem frage_ktn_organ_eu :
    voraussetzungen ⟨2026, 1, 1⟩ { beispielBewerber with oesterreicher := false } = some nein := by decide

open KtnSSchG.Aufsicht in
/-- **Frage:** Sie wurden zu fünf Monaten Haft wegen eines Vergehens gegen die körperliche Unversehrtheit verurteilt. Sind Sie in Kärnten allein deshalb als Aufsichtsorgan für den Schiunterricht ausgeschlossen?
    **Antwort:** Nein. In Kärnten führt erst eine Strafe ab sechs Monaten zwingend zum Ausschluss, außer bei Verbrechen gegen Leib und Leben oder Taten gegen fremdes Vermögen. Ob Sie verlässlich sind, wird trotzdem geprüft. -/
theorem frage_ktn_fuenf_monate :
    schliesstAus ⟨false, false, 5, false, ja⟩ = nein := by decide

end AustrianLawLean.Fragen.SchischulenBegleiter
