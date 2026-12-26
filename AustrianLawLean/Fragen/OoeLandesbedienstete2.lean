import AustrianLawLean.OoeLVBG.Abfertigung
import AustrianLawLean.OoeLVBG.Auszahlung
import AustrianLawLean.OoeLVBG.Familienfreistellung
import AustrianLawLean.OoeLVBG.Ueberstunden

/-!
# Fragen: Vertragsbedienstete des Landes Oberösterreich (Auszahlung, Überstunden, Familie, Abfertigung)

Beispielfragen an die Module unter `OoeLVBG`. Die Antworten gelten im Modell, mit den genannten Annahmen und für das am
26. Dezember 2026 geltende Recht. Gemeint sind Vertragsbedienstete, die nicht Lehrpersonen sind. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeLandesbedienstete2

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.OoeLVBG.Auszahlung in
/-- **Frage:** Sie sind Vertragsbedienstete oder Vertragsbediensteter des Landes Oberösterreich, das Besoldungsgesetz 2001 gilt für
Sie nicht. Der 15. November 2026 ist ein Sonntag. Bekommen Sie Ihr Gehalt erst am Montag?
**Antwort:** Nein, in Oberösterreich kommt es dann schon am Freitag, dem 13. November. Ist der 15. ein arbeitsfreier Tag, wird am
Arbeitstag davor gezahlt. -/
theorem frage_ooe_lvbg_auszahlung : auszahltagEntgelt false 2026 11 none = some ⟨2026, 11, 13⟩ := by decide +kernel

open AustrianLawLean.OoeLVBG.Auszahlung in
/-- **Frage:** Sie sind Vertragsbedienstete oder Vertragsbediensteter des Landes Oberösterreich ohne Besoldungsgesetz 2001 und haben
einen Anspruch schriftlich geltend gemacht. Das Land lehnt ihn am 1. April 2026 endgültig ab. Bleibt die Verjährung unterbrochen, wenn
Sie erst am 3. August 2026 klagen?
**Antwort:** Nein, Sie hatten in Oberösterreich nur drei Monate ab der Ablehnung. Die Unterbrechung gilt dann als nicht eingetreten. -/
theorem frage_klage_zu_spaet :
    unterbrechungBleibt false { muster with abschlaegig := some ⟨2026, 4, 1⟩, klage := some ⟨2026, 8, 3⟩ } ⟨2026, 9, 1⟩
      (argKalender .offen) = some .nein := by decide +kernel

open AustrianLawLean.OoeLVBG.Ueberstunden in
/-- **Frage:** Sie sind beim Land Oberösterreich angestellt und haben an einem Sonntag im März 2026 neun Stunden Überstunden
geleistet. Sie verlangen rechtzeitig Zeitausgleich, ohne flexibles Arbeitszeitmodell und nicht in Teilzeit. Sind das 18 Stunden
Freizeit?
**Antwort:** Nein, in Oberösterreich sind es 19 Stunden. Die ersten acht Stunden zählen doppelt, die neunte Stunde dreifach. -/
theorem frage_sonntagsstunden : sonntagHalbeMinuten false 540 = 2 * (19 * 60) := by decide

open AustrianLawLean.OoeLVBG.Ueberstunden in
/-- **Frage:** Sie sind beim Land Oberösterreich angestellt und haben ohne Anordnung länger gearbeitet, um einen Schaden abzuwenden.
Niemand war erreichbar, und die Lage war nicht Ihr Versäumnis. Sie melden die Stunden erst nach zehn Tagen schriftlich. Sind das
Überstunden?
**Antwort:** Nein, in Oberösterreich müssen Sie binnen einer Woche melden. Nur wenn ein unvorhergesehenes, unabwendbares Ereignis
Sie ohne Ihr Verschulden gehindert hat, verlängert sich die Woche um diese Zeit. -/
theorem frage_meldung_spaet :
    gleichgehalten { muster with meldung := some ⟨2026, 3, 12⟩ } (argKalender .offen) = some .nein := by decide +kernel

open AustrianLawLean.OoeLVBG.Ueberstunden in
/-- **Frage:** Sie arbeiten beim Land Oberösterreich und sind zu Hause in Rufbereitschaft, werden aber nicht gerufen. Zählt
das als Dienstzeit?
**Antwort:** Nein, in Oberösterreich gilt Rufbereitschaft nicht als Dienstzeit. Werden Sie zum Dienst geholt, zählt diese Zeit. -/
theorem frage_rufbereitschaft :
    istDienstzeit .rufbereitschaft = some false ∧ istDienstzeit .rufbereitschaftEinsatz = some true := by decide

open AustrianLawLean.OoeLVBG.Familienfreistellung in
/-- **Frage:** Sie arbeiten beim Land Oberösterreich, pflegen ein schwerst erkranktes Kind und hatten schon fünf Monate
Familienhospiz. Können Sie um weitere vier Monate verlängern?
**Antwort:** Ja, von der Dauer her, denn in Oberösterreich sind dann neun Monate möglich. Bei der Sterbebegleitung eines
Angehörigen wären es nur sechs. -/
theorem frage_hospiz_kind : hospizDauerImRahmen ⟨2026, 6, 1⟩ .krankesKind true 4 5 0 = some true := by decide

open AustrianLawLean.OoeLVBG.Familienfreistellung in
/-- **Frage:** Ihre Mutter hat Pflegegeld der Stufe 2 und ist nicht demenziell erkrankt. Sie sind seit zwei Jahren beim Land
Oberösterreich und wollen Pflegekarenz. Haben Sie Anspruch darauf?
**Antwort:** Nein, in Oberösterreich braucht es dafür mindestens die Pflegegeldstufe 3. Bei Demenz oder bei Minderjährigen genügt
die Stufe 1. -/
theorem frage_pflegegeld_stufe2 :
    pflegekarenz { muster with stufe := 2, dienstMonate := 24 } = some .nein := by decide

open AustrianLawLean.OoeLVBG.Familienfreistellung in
/-- **Frage:** Sie arbeiten beim Land Oberösterreich, und Ihr Kind wird am 1. Juni 2026 geboren. Dürfen Sie noch bis Ende
Oktober Frühkarenz nehmen?
**Antwort:** Nein, in Oberösterreich reicht die Frühkarenz grundsätzlich bis zum 31. August, dem Ende des dritten Lebensmonats.
Ob eine Verlängerung um höchstens vier Wochen darüber hinausgehen darf, ist offen. Ende Oktober ist jedenfalls zu spät. -/
theorem frage_fruehkarenz : imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 9, 1⟩ ⟨2026, 10, 31⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis beim Land Oberösterreich besteht seit 2000, Sie sind 45 Jahre alt und nicht in Teilzeit.
Sie kündigen selbst, ohne wichtigen Grund, Heirat, Kind, Karenz oder Pension. Bekommen Sie die Abfertigung?
**Antwort:** Nein, in Oberösterreich gibt es sie dann bei einer Selbstkündigung nicht. Es gibt Ausnahmen, etwa eine Kündigung aus
wichtigem Grund, nach der Geburt eines Kindes, vor dem Ende einer Karenz oder bei Pension. -/
theorem frage_ooe_lvbg_selbstkuendigung :
    anspruch { muster with art := .kuendigungSelbst } = some .keine := by decide

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis beim Land Oberösterreich begann im Jahr 2000, und der Dienstgeber kündigt Sie nach 27
Jahren ohne Ihr Verschulden. Ihr letzter Monatsbezug samt Kinderbeihilfe ist 3 000 Euro. Bekommen Sie 36 000 Euro?
**Antwort:** Ja, in Oberösterreich beträgt die Abfertigung nach 25 Jahren das Zwölffache. Das gilt nur, wenn der Kündigungsgrund
nicht zu den Gründen gehört, die den Anspruch ausschließen. -/
theorem frage_zwoelffaches : anspruch muster = some (.abfertigung 3600000) := by decide

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Sie sind beim Land Oberösterreich angestellt, Ihnen wurde am 15. Jänner 2026 gekündigt, und Ihre Forderung aus
dem Ende ist an diesem Tag fällig. Genügt es, wenn Sie sie am 1. Juni 2026 schriftlich verlangen, ohne zu klagen?
**Antwort:** Nein, in Oberösterreich müssen Sie die Forderung binnen sechs Monaten bei Gericht geltend machen. Eine Klage am 1. Juni
2026 wäre noch rechtzeitig. -/
theorem frage_schriftlich_genuegt_nicht :
    rechtzeitigGeltend false false ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 6, 1⟩ (argKalender .offen) = some .nein ∧
    rechtzeitigGeltend false true ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 6, 1⟩ (argKalender .offen) = some .ja := by
  decide +kernel

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Sie sind eine Frau, seit dem Jahr 2000 ununterbrochen beim Land Oberösterreich und kündigen am Tag Ihres 60.
Geburtstags. Bekommen Sie die Abfertigung?
**Antwort:** Offen, denn ob das 60. Lebensjahr in Oberösterreich am Geburtstag selbst schon vollendet ist, wird unterschiedlich
gelesen. Kündigen Sie einen Tag später, besteht der Anspruch. -/
theorem frage_am_geburtstag :
    anspruch { muster with art := .kuendigungSelbst, abs5 := some (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 10⟩) } = none ∧
    anspruch { muster with art := .kuendigungSelbst, abs5 := some (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 11⟩) }
      = some (.abfertigung 3600000) := by decide +kernel

end AustrianLawLean.Fragen.OoeLandesbedienstete2
