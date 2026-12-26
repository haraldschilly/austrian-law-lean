import AustrianLawLean.BglGVG.Auslaender
import AustrianLawLean.KGVG.Auslaender
import AustrianLawLean.NoeGVG.Auslaender
import AustrianLawLean.OoeGVG.Auslaender

/-!
# Fragen: Grundstückskauf durch Ausländer (Burgenland, Kärnten, Niederösterreich, Oberösterreich)

Beispielfragen an die Module `BglGVG/Auslaender`, `KGVG/Auslaender`, `NoeGVG/Auslaender` und `OoeGVG/Auslaender`. Die
Antworten gelten im Modell (siehe Dateikopf der Module), für die heute geltende Fassung und für die Regeln über
ausländische Erwerber; andere Genehmigungen, etwa für Ackerland, bleiben unberührt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundverkehrAuslaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Oberösterreich -/

open AustrianLawLean.OoeGVG.Auslaender in
/-- **Frage:** Sie sind Deutsche und kaufen 2026 in Oberösterreich eine Wohnung. Brauchen Sie dafür eine Genehmigung als
    Ausländer?
    **Antwort:** Nein. Für Angehörige der EU gilt die Ausländerregel nicht. Sie müssen aber nachweisen, dass Sie dazu
    gehören. -/
theorem ooe_deutsche : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, true, none, false, .offen⟩
    ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeGVG.Auslaender in
/-- **Frage:** Sie sind Staatsbürger der USA, kein Staatsvertrag stellt Sie insoweit gleich, und Sie wollen 2026 in
    Oberösterreich eine Wohnung kaufen. Brauchen Sie eine Genehmigung?
    **Antwort:** Ja. Genehmigt wird, wenn auch ein Österreicher den Kauf tätigen dürfte und keine kulturellen,
    sozialpolitischen oder staatspolitischen Interessen und nicht die öffentliche Ordnung oder Sicherheit
    beeinträchtigt werden. -/
theorem ooe_usa : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, none, false, .nein⟩
    ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = some .ja
    ∧ anspruchAufGenehmigung .ja .nein .nein = .ja := by decide +kernel

/-! ## Burgenland -/

open AustrianLawLean.BglGVG.Auslaender in
/-- **Frage:** Sie sind Staatsangehörige eines Drittstaats, leben seit genau zehn Jahren legal in Österreich und kaufen im Burgenland ein
    Baugrundstück, ohne dass ein Staatsvertrag Sie gleichstellt. Kann die Genehmigung erteilt werden, obwohl kein
    Interesse des Landes besteht?
    **Antwort:** Ja, die Ausländerregel steht dann nicht entgegen, wenn weder staatspolitische Interessen noch ein
    wichtiges öffentliches Interesse beeinträchtigt werden. Sind die zehn Jahre auch am Tag der Entscheidung noch nicht voll, ist die Antwort Nein; werden sie erst während
    des Verfahrens voll, ist sie offen. -/
theorem bgld_zehn_jahre : nichtEntgegen11 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .nein⟩ = some .ja
    ∧ nichtEntgegen11 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .nein⟩ = some .nein := by decide +kernel

open AustrianLawLean.BglGVG.Auslaender in
/-- **Frage:** Sie sind Staatsbürger eines Drittstaats und kaufen 2026 im Burgenland gemeinsam mit Ihrer
    österreichischen Ehefrau ein Haus. Brauchen Sie dafür die Ausländergenehmigung?
    **Antwort:** Nein, beim gemeinsamen Erwerb mit einem österreichischen Ehegatten entfällt sie. -/
theorem bgld_ehepaar : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, .nein⟩ true ⟨.fremd, false, false, true⟩
    = some .nein := by decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KGVG.Auslaender in
/-- **Frage:** Sie sind Staatsbürger eines Drittstaats ohne gleichstellenden Staatsvertrag und mieten 2026 in Kärnten
    eine Wohnung mit einem gewöhnlichen Mietvertrag für genau drei Jahre. Brauchen Sie die Genehmigung nach dem Ausländergrundverkehr?
    **Antwort:** Nein, erst wenn die Bestanddauer drei Jahre übersteigt. Zusammenhängende Verträge zwischen denselben
    Parteien oder mit Angehörigen im gemeinsamen Haushalt werden dabei zusammengerechnet. -/
theorem ktn_miete : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨false, none, false, .nein⟩ (.bestand (some (36, 0)))
    ⟨false, false, false, false, none, none⟩ = some .nein := by decide +kernel

open AustrianLawLean.KGVG.Auslaender in
/-- **Frage:** Sie sind Drittstaatsangehörige mit Hauptwohnsitz in Österreich seit Jahren und kaufen in Kärnten eine
    zweite Wohnung für Ihren Sohn, obwohl Sie schon Rechte an einem Grundstück haben. Wird genehmigt, wenn die Nutzung
    zur Widmung passt und kein Wegzug zu erwarten ist?
    **Antwort:** Ja, wenn Sie beim Vertragsabschluss seit mindestens fünf Jahren ununterbrochen den Hauptwohnsitz in
    Österreich hatten. Sonst nach diesem Grund Nein; andere Gründe (Betriebsstätte, Raumordnung) bleiben möglich. -/
theorem ktn_zweite_wohnung : zuGenehmigen ⟨2026, 3, 2⟩ ⟨.ja, true, false, some ⟨2021, 3, 2⟩, .ja, .nein, .nein, false⟩
      = some .ja
    ∧ zuGenehmigen ⟨2026, 3, 2⟩ ⟨.ja, true, false, some ⟨2021, 3, 3⟩, .ja, .nein, .nein, false⟩ = some .nein := by
  decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NoeGVG.Auslaender in
/-- **Frage:** Sie sind US-Bürger ohne gleichstellendes Recht und mieten 2026 in Niederösterreich eine Wohnung mit
    einem gewöhnlichen Mietvertrag. Brauchen Sie eine Genehmigung der Landesregierung?
    **Antwort:** Nein. Anders, wenn der Vertrag Ihnen eine Stellung wie einem Eigentümer oder Wohnberechtigten gibt oder
    denselben wirtschaftlichen Zweck erreicht wie ein Kauf, ein Wohnrecht oder ein Baurecht. -/
theorem noe_miete : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, false, false⟩ .anderes .nein fremd
    = some .nein := by decide +kernel

open AustrianLawLean.NoeGVG.Verfahren in
/-- **Frage:** Sie sind Drittstaatsangehörige ohne gleichstellendes Recht, haben seit neun Jahren den Hauptwohnsitz in
    Österreich und wollen allein in Niederösterreich ein Haus kaufen. Ein Interesse des Landes oder einer Gemeinde gibt es nicht. Kann das genehmigt werden?
    **Antwort:** Nein, ohne ein solches Interesse braucht es mindestens zehn Jahre Hauptwohnsitz in Österreich. -/
theorem noe_neun_jahre : keinHindernisParagraph19 ⟨.nein, 0, false, .nein, 9⟩ = .nein := by decide

end AustrianLawLean.Fragen.GrundverkehrAuslaender
