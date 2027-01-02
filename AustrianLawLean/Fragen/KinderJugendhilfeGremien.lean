import AustrianLawLean.VbgKJHRGO.Sitzungen
import AustrianLawLean.VbgKJHUebertragung.Zustaendigkeit
import AustrianLawLean.TirKJHBeirat.Verguetung
import AustrianLawLean.VbgPflegekindergeldV.Pflegekindergeld

/-!
# Fragen: Pflegekindergeld und Kinder- und Jugendhilfe (Vorarlberg und Tirol)

Beispielfragen zum Pflegekindergeld und zu den Zuständigkeiten der Kinder- und Jugendhilfe in Vorarlberg, zum Kinder- und
Jugendhilferat in Vorarlberg und zur Sitzungsvergütung des Beirats in Tirol. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderJugendhilfeGremien

/-! ## Vorarlberg: Pflegekindergeld -/

open AustrianLawLean.VbgPflegekindergeldV in
/-- **Frage:** Sie betreuen in Vorarlberg im Rahmen der vollen Erziehung ein Pflegekind, das Ende März sechs wird. Bekommen
    Sie den höheren Betrag schon für den ganzen März 2026?
    **Antwort:** Ja. Der höhere Betrag gebührt ab Beginn des Monats, in dem das Kind das Lebensjahr vollendet: 902 statt 802 Euro
    (§ 1 Abs 2 der Pflegekindergeldverordnung). -/
theorem pflege_frage_geburtstagsmonat :
    monatsbetrag musterUmstaende 2020 3 31 2026 3 = .betrag 90200 ∧
      monatsbetrag musterUmstaende 2020 3 31 2026 2 = .betrag 80200 := by decide

open AustrianLawLean.VbgPflegekindergeldV in
/-- **Frage:** Sie sind in Vorarlberg Pflegeeltern im Rahmen der vollen Erziehung und haben Anspruch auf
    Kinderbetreuungsgeld. Bekommen Sie 2026 trotzdem das volle Pflegekindergeld?
    **Antwort:** Nein. Im Jänner 2026 werden monatlich 435 Euro abgezogen, ab Februar 2026 442 Euro (§ 1 Abs 3 der Pflegekindergeldverordnung). Bei
    einem Baby bleiben so 360 Euro von 802 Euro. -/
theorem pflege_frage_kinderbetreuungsgeld :
    monatsbetrag { musterUmstaende with kbgAnspruch := true } 2025 6 15 2026 6 = .betrag 36000 := by decide

open AustrianLawLean.VbgPflegekindergeldV in
/-- **Frage:** Ihr Pflegeverhältnis in Vorarlberg beginnt am 16. eines Monats, der volle Monatsbetrag wäre 900 Euro.
    Bekommen Sie für diesen Monat den ganzen Betrag?
    **Antwort:** Nein. Sie bekommen nur den Anteil, gerechnet mit 30 Tagen je Monat, hier 450 Euro (§ 1 Abs 5 der
    Pflegekindergeldverordnung). -/
theorem pflege_frage_erster_monat : ersterMonat 90000 16 = some 45000 := by decide

open AustrianLawLean.VbgPflegekindergeldV in
/-- **Frage:** In Vorarlberg beginnt Ihr Pflegeverhältnis im Dezember 2026. Reicht es, wenn das Land das erste Geld im Jänner
    2027 nachzahlt?
    **Antwort:** Ja. Erstmals gewährtes Pflegekindergeld ist spätestens im Monat nach dem Beginn nachzuzahlen (§ 2 der
    Pflegekindergeldverordnung). -/
theorem pflege_frage_nachzahlung : nachzahlungRechtzeitig 2026 12 2027 1 = some true := by decide

/-! ## Vorarlberg: Zuständigkeit der Bezirkshauptmannschaften -/

open AustrianLawLean.VbgKJHUebertragung in
/-- **Frage:** Sie wollen in Vorarlberg eine finanzielle Unterstützung für besondere Betreuung Ihres Pflegekindes. Ist 2027
    die Bezirkshauptmannschaft zuständig?
    **Antwort:** Ja. Die Zuständigkeit für das Pflegekindergeld und diese Unterstützung ist auf die Bezirkshauptmannschaft
    übertragen; nur die Festlegung der Höhe durch Verordnung bleibt bei der Landesregierung (§ 1 Abs 1 der
    Übertragungsverordnung). -/
theorem jugendhilfe_frage_unterstuetzung :
    zustaendigkeit ⟨2027, 2, 1⟩ 27 3 = .bezirkshauptmannschaft ∧ zustaendigkeit ⟨2027, 2, 1⟩ 27 1 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2027, 2, 1⟩ 27 2 = .beiLandesregierung := by decide

open AustrianLawLean.VbgKJHUebertragung in
/-- **Frage:** In Vorarlberg geht es um Tageseltern. War dafür Ende 2026 die Bezirkshauptmannschaft zuständig?
    **Antwort:** Ja. Bis 31. Dezember 2026 waren die Zuständigkeiten für Tageseltern übertragen; seit 2027 nennt die Verordnung
    sie nicht mehr (§ 1 Abs 1 der Übertragungsverordnung). -/
theorem jugendhilfe_frage_tageseltern :
    zustaendigkeit ⟨2026, 12, 31⟩ 30 1 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2027, 1, 1⟩ 30 1 ≠ .bezirkshauptmannschaft := by decide

/-! ## Vorarlberg: Kinder- und Jugendhilferat -/

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Im Kinder- und Jugendhilferat in Vorarlberg mit 15 Mitgliedern sind sieben anwesend. Kann der Rat Beschlüsse
    fassen?
    **Antwort:** Nein. Mindestens die Hälfte der Mitglieder muss anwesend sein, bei 15 also acht (§ 4 Abs 1 der
    Geschäftsordnung). -/
theorem gremien_frage_beschlussfaehig :
    beschlussfaehigAm ⟨2027, 1, 2⟩ 15 7 true false = some false ∧
      beschlussfaehigAm ⟨2027, 1, 2⟩ 15 8 true false = some true := by decide

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Sie sind Mitglied des Kinder- und Jugendhilferates in Vorarlberg und verlangen zwölf Tage vor der Sitzung
    schriftlich einen neuen Tagesordnungspunkt. Muss er aufgenommen werden?
    **Antwort:** Nein. Das müssen Sie spätestens drei Wochen vor der Sitzung verlangen (§ 5 Abs 1 der Geschäftsordnung). Wird er
    am Beginn der Sitzung beantragt, kann er noch mit zwei Dritteln der Stimmen aufgenommen werden (§ 5 Abs 2). -/
theorem gremien_frage_antrag_vorlauf :
    aufTagesordnung true true .ja ⟨2027, 3, 10⟩ ⟨2027, 3, 22⟩ = .nein ∧ zusatzpunktBeschlossen true 10 5 = true ∧
      zusatzpunktBeschlossen false 10 5 = false := by decide

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Sie sind als Landesbedienstete kraft Ihrer Funktion in den Kinder- und Jugendhilferat in Vorarlberg bestellt.
    Bekommen Sie für eine Sitzung eine Entschädigung für Zeitversäumnis?
    **Antwort:** Nein. Wer kraft der beruflichen Funktion bestellt ist, ist davon ausgenommen (§ 7 Abs 2 der
    Geschäftsordnung). -/
theorem gremien_frage_entschaedigung : anspruch true true = .ausgenommen := by decide

/-! ## Tirol: Vergütung des Kinder- und Jugendhilfebeirates -/

open AustrianLawLean.TirKJHBeirat in
/-- **Frage:** Sie sind in Tirol als Kinder- und Jugendanwältin Mitglied des Kinder- und Jugendhilfebeirates. Bekommen Sie eine
    Sitzungsvergütung nach der Verordnung über den Beirat?
    **Antwort:** Nein. Die Verordnung zählt die vergüteten Mitglieder auf, Ihre Gruppe ist nicht dabei (§ 1 der Verordnung). -/
theorem gremien_frage_anwaltschaft_tirol : verguetung .k true false true 90 = .keineVerguetung := by decide

open AustrianLawLean.TirKJHBeirat in
/-- **Frage:** Eine Sitzung des Kinder- und Jugendhilfebeirates in Tirol dauert drei Stunden. Bekommen Sie als vergütetes
    Mitglied die 28 Euro?
    **Antwort:** Das ist offen. Die Verordnung spricht von einem Ausmaß von längstens 2,5 Stunden und sagt nicht, was bei
    längeren Sitzungen gilt (§ 1 der Verordnung). -/
theorem gremien_frage_dauer_tirol : verguetung .e true false true 180 = .offen := by decide

end AustrianLawLean.Fragen.KinderJugendhilfeGremien
