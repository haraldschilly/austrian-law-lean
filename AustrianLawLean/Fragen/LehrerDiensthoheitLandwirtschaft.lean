import AustrianLawLean.NoeLLDHG.Kommission
import AustrianLawLean.OoeLFDHG.Kommission
import AustrianLawLean.StmkLFDHG.Kommission
import AustrianLawLean.SbgLFDHG.Kommission

/-!
# Fragen: Landeslehrpersonen an land- und forstwirtschaftlichen Schulen (Diensthoheit in NÖ, OÖ, Salzburg und Steiermark)

Beispielfragen an die Module zur Diensthoheit über Landeslehrpersonen (Niederösterreich 20001199, Oberösterreich 10000264,
Salzburg 10000391, Steiermark 20000108). Die Antworten gelten im Modell; Stand ist der 2. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LehrerDiensthoheitLandwirtschaft

/-! ## Niederösterreich -/

open NoeLLDHG.Kommission in
/-- **Frage:** Ich bin Landeslehrerin in Niederösterreich. Die Landesregierung hat die Bildungsdirektion aufgefordert, einen
    Vorschlag für die Disziplinarkommission zu machen. Innerhalb von vier Monaten kommt kein Vorschlag. Ist die Landesregierung
    dann an keinen Vorschlag gebunden?
    **Antwort:** Ja. Ohne Vorschlag innerhalb der Viermonatsfrist ist die Landesregierung nicht gebunden (§ 7 Abs 4 NÖ Landeslehrpersonen-Diensthoheitsgesetz). -/
theorem lf_frage_noe_ungebunden : ungebunden false true = .ja := by decide

open NoeLLDHG.Kommission in
/-- **Frage:** Ich bin Landeslehrerin in Niederösterreich und soll Mitglied der Disziplinarkommission werden. Gegen mich ist ein
    Verfahren zur Auflösung oder Kündigung meines Dienstverhältnisses anhängig. Darf ich bestellt werden?
    **Antwort:** Nein. Ein anhängiges Verfahren zur Beendigung des Dienstverhältnisses schließt die Bestellung aus (§ 7 Abs 3 zweiter Satz). -/
theorem lf_frage_noe_bestellung_nein : bestellungWertung false true = .nein := by decide

/-! ## Oberösterreich -/

open OoeLFDHG.Kommission in
/-- **Frage:** Ich bin Lehrperson an einer land- und forstwirtschaftlichen Berufs- oder Fachschule in Oberösterreich. Bei einer
    Sitzung der Disziplinar- und Leistungsfeststellungskommission sind nur drei von vier Mitgliedern anwesend. Kann sie einen
    Beschluss fassen?
    **Antwort:** Nein. Zur Beschlussfähigkeit müssen alle vier Mitglieder anwesend sein (§ 2 Abs 5 erster Satz Oö. Land- u. forstwirtschaftliches
    Landeslehrer-Diensthoheitsgesetz 1988). -/
theorem lf_frage_ooe_beschluss_nein : beschlussfaehigOoe 3 = .nein := by decide

open OoeLFDHG.Kommission in
/-- **Frage:** Ich bin in Oberösterreich Lehrperson an einer land- und forstwirtschaftlichen Schule. Alle vier Mitglieder der
    Kommission sind anwesend. Zwei stimmen für einen Antrag, zwei dagegen, und die Vorsitzende stimmt dafür. Gilt der Beschluss?
    **Antwort:** Ja. Bei Stimmengleichheit entscheidet die Stimme der Vorsitzenden (§ 2 Abs 5 vierter Satz). -/
theorem lf_frage_ooe_gleichstand_ja : beschlussOoe true 2 2 true = .ja := by decide

/-! ## Steiermark -/

open StmkLFDHG.Kommission in
/-- **Frage:** Ich bin in der Steiermark Lehrperson an einer land- und forstwirtschaftlichen Schule. Die Disziplinarkommission
    soll meine Entlassung beschließen. Vier Mitglieder stimmen dafür, eines dagegen. Wird die Entlassung verhängt?
    **Antwort:** Nein. Die Strafe der Entlassung kann nur einstimmig verhängt werden (§ 4 Abs 5 letzter Satz Land- und
    forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz, Steiermark). -/
theorem lf_frage_stmk_entlassung_nein : entlassungStmk 1 = .nein := by decide

open StmkLFDHG.Kommission in
/-- **Frage:** In der Steiermark entscheidet die Disziplinarkommission für land- und forstwirtschaftliche Lehrpersonen über mein
    Strafausmaß. Drei Mitglieder stimmen für drei verschiedene Strafen, von der strengsten zur mildesten je eine Stimme. Gilt
    danach die mittlere Strafe?
    **Antwort:** Ja. Die Stimme der strengsten Strafe wird der nächstmilderen zugerechnet, bis eine Strafe mehr als die
    Hälfte der Stimmen hat (§ 4 Abs 5 dritter Satz). -/
theorem lf_frage_stmk_strafe_mittel : strafeZuzaehlung 0 [1, 1, 1] = some 1 := by decide

/-! ## Salzburg -/

open SbgLFDHG.Kommission in
/-- **Frage:** Ich bin Mitglied der Salzburger Kommission für den Schutz der land- und forstwirtschaftlichen Landeslehrer. Ich
    habe an zwei aufeinanderfolgenden Sitzungen unentschuldigt gefehlt, obwohl ich ordnungsgemäß eingeladen war. Muss ich
    abberufen werden?
    **Antwort:** Ja. Zwei unentschuldigte Fehlsitzungen nacheinander verpflichten zur Abberufung (§ 7 Abs 5 Z 3 Salzburger land- und
    forstwirtschaftliches Landeslehrerdiensthoheitsgesetz 1981). -/
theorem lf_frage_sbg_abberufung_ja : abberufungGeboten false false false false false 2 = .ja := by decide

open SbgLFDHG.Kommission in
/-- **Frage:** Bei der Salzburger Kommission für den Schutz der land- und forstwirtschaftlichen Landeslehrer sind nur zwei
    Mitglieder bei einer Sitzung anwesend. Beide stimmen für einen Antrag. Ist das ein Beschluss?
    **Antwort:** Nein. Die Kommission ist erst ab drei anwesenden Mitgliedern beschlussfähig (§ 8 Abs 2). -/
theorem lf_frage_sbg_beschluss_nein : beschlussSbg 2 0 2 0 = .nein := by decide

end AustrianLawLean.Fragen.LehrerDiensthoheitLandwirtschaft
