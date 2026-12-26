import AustrianLawLean.KtnVAG.Betrieb
import AustrianLawLean.NOeVAG.Betrieb
import AustrianLawLean.StmkVAG.Betrieb

/-!
# Fragen: Stätten, Überwachung und Strafen nach den Veranstaltungsgesetzen von Kärnten, Niederösterreich und der Steiermark

Beispielfragen an die Module `Betrieb` in `KtnVAG`, `NOeVAG` und `StmkVAG`. Die Antworten gelten im Modell (siehe die
Dateiköpfe) für öffentliche Veranstaltungen, auf die das jeweilige Gesetz anwendbar ist, zum heutigen Stand
(26. Dezember 2026). Alle Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VeranstaltungsBetrieb

open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Sie haben in Kärnten ein Gasthaus und wollen dort ein kleines Konzert veranstalten, das nicht mehr Vorkehrungen
    braucht als Ihr normaler Betrieb. Brauchen Sie für den Raum eine Veranstaltungsstättengenehmigung?
    **Antwort:** Nein. In Kärnten sind Räume eines bewilligten Gasthauses dafür ausgenommen. Das gilt nicht für Einrichtungen wie eine
    Tribüne. Ob das Konzert selbst eine Bewilligung braucht, ist eine andere Frage. -/
theorem frage_ktn_gasthaus :
    KtnVAG.Betrieb.genehmigungNoetig ⟨false, false, false, true, true, false, false⟩ ⟨2026, 12, 26⟩ = some .nein ∧
    KtnVAG.Betrieb.genehmigungNoetig ⟨false, true, false, true, true, false, false⟩ ⟨2026, 12, 26⟩ = some .ja := by
  decide

/-- **Frage:** Sie wollen in Kärnten absichtlich eine Veranstaltung ohne die nötige Bewilligung durchführen und haben damit
    schon begonnen. Die Behörde verhindert sie, bevor sie stattfindet. Kann man Sie trotzdem bestrafen?
    **Antwort:** Ja. In Kärnten ist auch der Versuch strafbar, mit bis zu 7 260 Euro Geldstrafe. Wer von sich aus aufhört, wird nicht wegen
    Versuchs bestraft. Ist die Tat anderswo strenger strafbar, gilt jene Strafe. -/
theorem frage_ktn_versuch :
    KtnVAG.Betrieb.strafbar30 ⟨false, true, false, false⟩ ⟨2026, 12, 26⟩ = some (.uebertretung 726000) ∧
    KtnVAG.Betrieb.strafbar30 ⟨false, true, true, false⟩ ⟨2026, 12, 26⟩ = some .keineUebertretung ∧
    KtnVAG.Betrieb.strafbar30 ⟨false, true, false, true⟩ ⟨2026, 12, 26⟩ = some .subsidiaer := by
  decide

/-- **Frage:** Sie laden in Niederösterreich mit einem Plakat zu einem Fest Ihres Vereins ein. Darauf stehen Name und Sitz des
    Vereins und die Namen der Vertreter, aber nicht deren Wohnsitz. Fehlt etwas?
    **Antwort:** Nein. In Niederösterreich muss der Wohnsitz der Vertreter seit 2026 nicht mehr auf der Ankündigung stehen. -/
theorem frage_noe_plakat :
    NOeVAG.Betrieb.ankuendigungAm ⟨false, false, true, true, true, false⟩ ⟨2026, 12, 26⟩ = some true ∧
    NOeVAG.Betrieb.ankuendigungAm ⟨false, false, true, true, true, false⟩ ⟨2025, 12, 31⟩ = some false := by
  decide

/-- **Frage:** Die Ansprechperson für Ihr Fest in Niederösterreich wird krank. Können Sie sie noch am Morgen des Festtages durch
    eine Mitteilung an die Behörde austauschen?
    **Antwort:** Nein. In Niederösterreich geht der Austausch durch Mitteilung nur bis zum Tag vor Beginn. -/
theorem frage_noe_tausch :
    NOeVAG.Betrieb.wechselRechtzeitig ⟨2027, 6, 12⟩ ⟨2027, 6, 12⟩ = some false := by
  decide

/-- **Frage:** Ihre Halle in einer niederösterreichischen Gemeinde braucht eine Bewilligung als Veranstaltungsstätte und fasst
    3 200 Besucher gleichzeitig. Bewilligt sie die Gemeinde?
    **Antwort:** Nein. In Niederösterreich ist bei mehr als 3 000 Besuchern gleichzeitig die Bezirksverwaltungsbehörde zuständig. Anderes gilt
    nur, wenn die Landesregierung zuständig ist. -/
theorem frage_noe_halle :
    NOeVAG.Betrieb.staetteBehoerde ⟨false, false, 3200, false, false, false, false, false⟩ ⟨2026, 12, 26⟩ =
      some .bezirksverwaltungsbehoerde := by
  decide

/-- **Frage:** Sie haben in der Steiermark Ihre bewilligte Halle ohne Bewilligung wesentlich geändert. Ihre Veranstaltung dort
    ist sonst bewilligt. Muss die Behörde sie allein deshalb untersagen?
    **Antwort:** Nein. In der Steiermark ist die unbewilligte Änderung kein Grund für eine Untersagung. Wer über die Halle verfügt, kann
    dafür aber bestraft werden. Bei unmittelbarer Gefahr kann die Veranstaltung abgebrochen werden. -/
theorem frage_stmk_aenderung :
    StmkVAG.Betrieb.untersagungPflicht ⟨false, false, false, false, false, true⟩ ⟨2026, 12, 26⟩ = some false ∧
    StmkVAG.Betrieb.aenderungOhneBewilligungStraf true .ja false false ⟨2026, 12, 26⟩ = some (some (.strafe 1500000)) ∧
    StmkVAG.Betrieb.massnahme false true false ⟨2026, 12, 26⟩ = some .abbruch := by
  decide

/-- **Frage:** Sie betreiben in der Steiermark eine Motorsportanlage, die alle festen Lärmgrenzen des Gesetzes einhält. Ist der
    Lärm damit zumutbar?
    **Antwort:** Offen. In der Steiermark ist der Lärm über den Grenzen jedenfalls unzumutbar. Darunter entscheidet die Behörde im
    Einzelfall. -/
theorem frage_stmk_laerm :
    StmkVAG.Betrieb.laermUnzumutbar true ⟨640, 1100, 790, 10⟩ ⟨2026, 12, 26⟩ = some .offen ∧
    StmkVAG.Betrieb.laermUnzumutbar true ⟨651, 1100, 790, 10⟩ ⟨2026, 12, 26⟩ = some .ja := by
  decide

/-- **Frage:** Sie erben in der Steiermark eine bewilligte Veranstaltungsstätte, weil der Inhaber gestorben ist. Ist die
    Bewilligung damit erloschen?
    **Antwort:** Nein. In der Steiermark erlischt eine Bewilligung nach dem heutigen Gesetz nur durch Fristablauf oder Verzicht. -/
theorem frage_stmk_tod :
    StmkVAG.Betrieb.staettenberechtigungErloschen ⟨false, false, true⟩ ⟨2026, 12, 26⟩ = some false := by
  decide

/-- **Frage:** Bei Ihrer Veranstaltung in Kärnten droht unmittelbar eine Gefahr für Menschen. Darf die Behörde sie ohne Bescheid
    untersagen?
    **Antwort:** Ja. In Kärnten dürfen ihre Organe die Veranstaltung dann vor dem Beginn oder während der Durchführung untersagen. -/
theorem frage_ktn_vag_gefahr :
    KtnVAG.Betrieb.untersagungErlaubt false false false false false false .ja false ⟨2026, 12, 26⟩ = some .ja := by
  decide

end AustrianLawLean.Fragen.VeranstaltungsBetrieb
