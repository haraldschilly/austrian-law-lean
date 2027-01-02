import AustrianLawLean.BWG.SorgfaltGeltung

/-!
# Nominierungs-, Vergütungs- und Risikoausschuss (§§ 29, 39c, 39d BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 29 (`NOR40198732`), § 39c (`NOR40198736`), § 39d (`NOR40281363`).

Zitate:
* **§ 29 BWG:**
  * § 29 Satz 1: „In Kreditinstituten jedweder Rechtsform, die von erheblicher Bedeutung im Sinne des § 5 Abs. 4 sind, ist vom Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan des Kreditinstitutes ein Nominierungsausschuss einzurichten.“
  * § 29 Satz 2: „Bei Kreditgenossenschaften kann auch der nichthauptamtliche Vorstand den Nominierungsausschuss einrichten.“
  * § 29 Satz 3: „Der Nominierungsausschuss hat:“
  * § 29 Z 1: „Bewerber für die Besetzung frei werdender Stellen in der Geschäftsleitung zu ermitteln und dem Aufsichtsrat entsprechende Vorschläge zu unterbreiten;“
  * § 29 Z 2: „falls für die jeweilige Rechtsform des Kreditinstitutes gesetzlich vorgesehen, den Aufsichtsrat bei der Erstellung von Vorschlägen an die Hauptversammlung für die Besetzung frei werdender Stellen im Aufsichtsrat zu unterstützen;“
  * § 29 Z 3: „im Rahmen seiner Aufgaben gemäß Z 1 und 2 die Ausgewogenheit und Unterschiedlichkeit der Kenntnisse, Fähigkeiten und Erfahrung aller Mitglieder des betroffenen Organs zu berücksichtigen, eine Aufgabenbeschreibung mit Bewerberprofil zu erstellen und den mit der Aufgabe verbundenen Zeitaufwand anzugeben;“
  * § 29 Z 4: „im Rahmen seiner Aufgaben gemäß Z 1 und 2 eine Zielquote für das unterrepräsentierte Geschlecht in der Geschäftsleitung und dem Aufsichtsrat festzulegen sowie eine Strategie zu entwickeln, um dieses Ziel zu erreichen; die Zielquote, die Strategie sowie der Umsetzungsfortschritte sind gemäß Art. 435 Abs. 2 lit. c der Verordnung (EU) Nr. 575/2013 zu veröffentlichen;“
  * § 29 Z 5: „im Rahmen seiner Aufgaben gemäß Z 1 und 2 darauf zu achten, dass die Entscheidungsfindung der Geschäftsleitung oder des Aufsichtsrates nicht durch eine einzelne Person oder eine kleine Gruppe von Personen in einer den Interessen des Kreditinstitutes zuwiderlaufenden Art und Weise dominiert werden;“
  * § 29 Z 6: „regelmäßig, jedenfalls jedoch, wenn Ereignisse die Notwendigkeit zur Neubeurteilung anzeigen, eine Bewertung der Struktur, Größe, Zusammensetzung und Leistung der Geschäftsleitung und des Aufsichtsrates durchzuführen und dem Aufsichtsrat nötigenfalls Änderungsvorschläge zu unterbreiten;“
  * § 29 Z 7: „regelmäßig, jedoch zumindest jährlich, eine Bewertung der Kenntnisse, Fähigkeiten und Erfahrung sowohl der Geschäftsleiter als auch der einzelnen Mitglieder des Aufsichtsrates sowie des jeweiligen Organs in seiner Gesamtheit durchzuführen und diese dem Aufsichtsrat mitzuteilen;“
  * § 29 Z 8: „den Kurs der Geschäftsleitung im Hinblick auf die Auswahl des höheren Managements zu überprüfen und den Aufsichtsrat bei der Erstellung von Empfehlungen an die Geschäftsleitung zu unterstützen.“
  * § 29 Schlussteil: „Bei der Wahrnehmung seiner Aufgaben kann der Nominierungsausschuss auf alle Ressourcen zurückgreifen, die er für angemessen hält und ist hierfür durch das Kreditinstitut mit angemessenen Finanzmitteln auszustatten.“
* **§ 39c BWG:**
  * § 39c Abs 1: „In Kreditinstituten jedweder Rechtsform, die von erheblicher Bedeutung im Sinne des § 5 Abs. 4 sind, ist vom Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan des Kreditinstitutes ein Vergütungsausschuss einzurichten.“
  * § 39c Abs 2: „Zu den Aufgaben des Vergütungsausschusses gehört die Vorbereitung von Beschlüssen zum Thema Vergütung, einschließlich solcher, die sich auf Risiko und Risikomanagement des betreffenden Kreditinstitutes auswirken und vom Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan zu fassen sind, sowie die Überwachung der Vergütungspolitik, der Vergütungspraktiken und der vergütungsbezogenen Anreizstrukturen, jeweils im Zusammenhang mit der Steuerung, Überwachung und Begrenzung von Risiken gemäß § 39 Abs. 2b Z 1 bis 10, der Eigenmittelausstattung und Liquidität, wobei auch die langfristigen Interessen von Aktionären, Investoren und Mitarbeitern des Kreditinstitutes sowie das volkswirtschaftliche Interesse an einem funktionsfähigen Bankwesen und an der Finanzmarktstabilität zu berücksichtigen sind.“
  * § 39c Abs 3 Satz 1: „Die Zusammensetzung des Vergütungsausschusses hat eine unabhängige und integre Beurteilung dieser Themen zu ermöglichen.“
  * § 39c Abs 3 Satz 2: „Der Vergütungsausschuss besteht aus mindestens drei Mitgliedern des Aufsichtsrates, wobei zumindest eine Person über Fachkenntnis und praktische Erfahrung im Bereich der Vergütungspolitik zu verfügen hat (Vergütungsexperte).“
  * § 39c Abs 3 Satz 3: „Für den Fall, dass gemäß § 110 Arbeitsverfassungsgesetz (ArbVG), BGBl. Nr. 22/1974, ein oder mehrere Arbeitnehmervertreter im Aufsichtsrat des Kreditinstitutes mitzuwirken haben, so hat dem Vergütungsausschuss zumindest ein Mitglied aus dem Kreis der Arbeitnehmervertreter anzugehören.“
  * § 39c Abs 3 Satz 4: „Bei Kreditinstituten, deren Bilanzsumme weniger als fünf Milliarden Euro beträgt, kann die Funktion des Vergütungsexperten von einem nicht dem Aufsichtsrat angehörenden Experten ausgeübt werden.“
  * § 39c Abs 3 Satz 5: „Vorsitzender des Vergütungsausschusses oder Vergütungsexperte darf nicht sein, wer in den letzten drei Jahren Geschäftsleiter oder leitender Angestellter (§ 80 AktG) des betreffenden Kreditinstitutes war oder aus anderen Gründen nicht unabhängig und unbefangen ist.“
  * § 39c Abs 4: „Der Vergütungsausschuss hat zumindest eine Sitzung im Jahr abzuhalten.“
* **§ 39d BWG:**
  * § 39d Abs 1: „In Kreditinstituten jedweder Rechtsform, die von erheblicher Bedeutung im Sinne des § 5 Abs. 4 sind, ist vom Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan des Kreditinstitutes ein Risikoausschuss einzurichten.“
  * § 39d Abs 2 Satz 1: „Zu den Aufgaben des Risikoausschusses zählt“
  * § 39d Abs 2 Z 1: „die Beratung der Geschäftsleitung hinsichtlich der aktuellen und zukünftigen Risikobereitschaft und Risikostrategie des Kreditinstitutes,“
  * § 39d Abs 2 Z 2: „die Überwachung der Umsetzung dieser Risikostrategie im Zusammenhang mit der Steuerung, Überwachung und Begrenzung von Risiken gemäß § 39 Abs. 2b Z 1 bis 14, der Eigenmittelausstattung und der Liquidität,“
  * § 39d Abs 2 Z 3: „die Überprüfung, ob die Preisgestaltung der von einem Kreditinstitut angebotenen Dienstleistungen und Produkte das Geschäftsmodell und die Risikostrategie des Kreditinstituts angemessen berücksichtigt und gegebenenfalls Vorlage eines Plans mit Abhilfemaßnahmen,“
  * § 39d Abs 2 Z 4: „unbeschadet der Aufgaben des Vergütungsausschusses, die Überprüfung, ob bei den vom internen Vergütungssystem angebotenen Anreizen das Risiko, einschließlich der Risiken, die auf die Auswirkungen von ESG-Faktoren zurückzuführen sind, das Kapital, die Liquidität und die Wahrscheinlichkeit und der Zeitpunkt von realisierten Gewinnen berücksichtigt werden.“
  * § 39d Abs 3 Satz 1: „Die Zusammensetzung des Risikoausschusses hat eine unabhängige und integre Beurteilung der Risikostrategie des Kreditinstitutes zu ermöglichen.“
  * § 39d Abs 3 Satz 2: „Der Risikoausschuss besteht aus mindestens drei Mitgliedern des Aufsichtsrates, die über die zur Überwachung der Umsetzung der Risikostrategie des Kreditinstitutes erforderliche Expertise und Erfahrung verfügen.“
  * § 39d Abs 3 Satz 3: „Vorsitzender des Risikoausschusses darf nicht sein, wer in den letzten drei Jahren Geschäftsleiter oder leitender Angestellter (§ 80 AktG) des betreffenden Kreditinstitutes war oder aus anderen Gründen nicht unabhängig und unbefangen ist.“
  * § 39d Abs 3 Satz 4: „Ein Vertreter der Risikomanagementabteilung (§ 39 Abs. 5) hat an den Sitzungen des Risikoausschusses teilzunehmen und über Risikoarten (§ 39 Abs. 2b) und die Risikolage des Kreditinstitutes zu berichten.“
  * § 39d Abs 3 Satz 5: „Dabei hat er auf riskante Entwicklungen hinzuweisen, die sich auf das Kreditinstitut auswirken oder auswirken könnten.“
  * § 39d Abs 4: „Der Risikoausschuss hat zumindest eine Sitzung im Jahr abzuhalten.“
  * § 39d Abs 5: „Bei Kreditinstituten, die von der FMA gemäß § 23c oder § 23d als systemrelevantes Institut eingestuft wurden, hat die Mehrheit der Mitglieder und der Vorsitzende des Risikoausschusses unabhängig im Sinne des § 28a Abs. 5b zu sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze, Justiz, VwGH, VfGH): „BWG §29“, „BWG §39c“, „BWG §39d“ und die Schreibweise „BWG 1993 §…“.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** „Von erheblicher Bedeutung“ (§ 5 Abs 4) ist Eingabe (`BWG/Voraussetzungen` rechnet sie). Das Dreijahresfenster vor dem Amt ist als „in den letzten drei Jahren Geschäftsleiter oder leitender Angestellter“ Eingabe. Die Unabhängigkeit und Unbefangenheit sind Eingaben. Beträge in Cent.

## Nicht modelliert

* @nicht-modelliert 10004827/p29/z7: Aufgabe des Nominierungsausschusses ohne Maßstab, an dem sich ein Fall entscheiden ließe.
* @nicht-modelliert p29/t1/satz3, p29/z1, p29/z2, p29/z3, p29/z5, p29/z6, p29/z8, p29/s1: Aufgabenkatalog und Ausstattung des Nominierungsausschusses ohne Maßstab, an dem sich ein Fall entscheiden ließe.
* @nicht-modelliert p29/z4: Zielquote und Strategie; die Höhe der Quote legt das Kreditinstitut selbst fest.
* @nicht-modelliert p39c/abs2, p39c/abs3/satz1, p39d/abs2/satz1, p39d/abs2/z1, p39d/abs2/z2, p39d/abs2/z3, p39d/abs2/z4, p39d/abs3/satz1: Aufgaben und allgemeine Vorgabe zur unabhängigen Beurteilung ohne Maßstab.
* @nicht-modelliert p39d/abs3/satz4, p39d/abs3/satz5: Teilnahme und Hinweispflicht des Vertreters der Risikomanagementabteilung in der Sitzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 39c, 39d BWG: wann ein Ausschuss Pflicht ist, Mindestgröße, Vorsitz, Vergütungsexperte, Sitzung im Jahr | `bwg_ausschuss_pflicht`, `bwg_ausschuss_zusammensetzung`, `bwg_ausschuss_vorsitz`

namespace AustrianLawLean.BWG.Ausschuesse

open Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.SorgfaltGeltung

/-- Die drei Ausschüsse. -/
inductive Ausschuss where
  /-- § 29. -/
  | nominierung
  /-- § 39c. -/
  | verguetung
  /-- § 39d. -/
  | risiko
  deriving DecidableEq, Repr

/-- Muss der Aufsichtsrat den Ausschuss einrichten? Nur bei Kreditinstituten von erheblicher Bedeutung (§ 5 Abs 4) und wenn
    die Regel gilt; bei der Oesterreichischen Kontrollbank jedenfalls (`beiErheblicherBedeutung`).
    * @key p29/t1/satz1
    * @key p39c/abs1
    * @key p39d/abs1 -/
def pflicht (investment : Bool) (u : Umfang) (erheblicheBedeutung : Bool) : Wertung :=
  beiErheblicherBedeutung investment u .ausschuesse erheblicheBedeutung

/-- Darf beim Nominierungsausschuss auch der nichthauptamtliche Vorstand einrichten? Nur bei Kreditgenossenschaften sagt es das
    Gesetz.
    * @key p29/t1/satz2 -/
def vorstandDarfEinrichten (kreditgenossenschaft nichthauptamtlich : Bool) : Wertung :=
  if kreditgenossenschaft && nichthauptamtlich then .ja else .offen

/-- Zusammensetzung des Vergütungs- und des Risikoausschusses. -/
structure Besetzung where
  /-- Mitglieder aus dem Aufsichtsrat. -/
  aufsichtsratsMitglieder : Nat
  /-- Davon Arbeitnehmervertreter. -/
  arbeitnehmervertreter : Nat
  /-- Nach § 110 ArbVG wirken Arbeitnehmervertreter im Aufsichtsrat mit. -/
  arbeitnehmerImAufsichtsrat : Bool
  /-- Ein Aufsichtsratsmitglied im Ausschuss ist Vergütungsexperte. -/
  verguetungsexperteImAufsichtsrat : Bool
  /-- Ein externer Experte übt die Funktion aus. -/
  verguetungsexperteExtern : Bool
  /-- Alle Mitglieder haben die nötige Expertise und Erfahrung für die Risikostrategie. -/
  expertise : Bool
  deriving DecidableEq, Repr

/-- Genügt die Zusammensetzung des Vergütungsausschusses? Mindestens drei Aufsichtsratsmitglieder, ein Vergütungsexperte
    (bei Bilanzsumme unter fünf Milliarden Euro auch ein externer), ein Arbeitnehmervertreter, wenn solche im Aufsichtsrat
    mitwirken. `bilanzsummeCent` in Cent.
    * @key p39c/abs3/satz2
    * @key p39c/abs3/satz3
    * @key p39c/abs3/satz4 -/
def verguetungBesetzt (bilanzsummeCent : Nat) (b : Besetzung) : Bool :=
  decide (3 ≤ b.aufsichtsratsMitglieder) &&
  (b.verguetungsexperteImAufsichtsrat || (b.verguetungsexperteExtern && decide (bilanzsummeCent < 500000000000))) &&
  (!b.arbeitnehmerImAufsichtsrat || decide (1 ≤ b.arbeitnehmervertreter))

/-- Genügt die Zusammensetzung des Risikoausschusses? Mindestens drei Aufsichtsratsmitglieder mit Expertise.
    * @key p39d/abs3/satz2 -/
def risikoBesetzt (b : Besetzung) : Bool := decide (3 ≤ b.aufsichtsratsMitglieder) && b.expertise

/-- Die Person, die Vorsitz oder Vergütungsexpertise übernehmen soll. -/
structure Bewerber where
  /-- In den letzten drei Jahren Geschäftsleiter oder leitender Angestellter (§ 80 AktG) des Instituts. -/
  leiterInDenLetztenDreiJahren : Bool
  /-- Unabhängig und unbefangen aus anderen Gründen. -/
  unabhaengig : Wertung
  deriving DecidableEq, Repr

/-- Darf die Person Vorsitzende des Vergütungs- oder Risikoausschusses oder Vergütungsexperte sein? Nein, wenn sie in den letzten
    drei Jahren leitend tätig war oder nicht unabhängig ist; sonst ist nur dieser Ausschlussgrund verneint.
    * @key p39c/abs3/satz5
    * @key p39d/abs3/satz3 -/
def vorsitzMoeglich (p : Bewerber) : Wertung :=
  if p.leiterInDenLetztenDreiJahren || p.unabhaengig == .nein then .nein else .offen

/-- Wird die Sitzungspflicht erfüllt? Mindestens eine Sitzung im Jahr.
    * @key p39c/abs4
    * @key p39d/abs4 -/
def sitzungGenuegt (sitzungenImJahr : Nat) : Bool := decide (1 ≤ sitzungenImJahr)

/-- Genügt die Unabhängigkeit im Risikoausschuss bei systemrelevanten Instituten? Die Mehrheit **und** der Vorsitzende müssen
    unabhängig nach § 28a Abs 5b sein; bei anderen Instituten verlangt der Absatz nichts.
    * @key p39d/abs5 -/
def unabhaengigBesetzt (systemrelevant : Bool) (mitglieder unabhaengige : Nat) (vorsitzUnabhaengig : Bool) : Wertung :=
  if !systemrelevant then .offen
  else if mitglieder < unabhaengige then .offen
  else if decide (mitglieder < 2 * unabhaengige) && vorsitzUnabhaengig then .ja else .nein

/-- **Pflicht:** nur bei erheblicher Bedeutung, nie bei ausgenommenen Förder-Kreditinstituten. -/
theorem bwg_ausschuss_pflicht :
    pflicht false .keine true = .ja ∧ pflicht false .keine false = .nein ∧
    pflicht false (.teilweise .foerderKreditinstitut) true = .nein ∧ pflicht true .keine true = .offen ∧
    pflicht false (.teilweise .oekbAusfuhr) false = .offen ∧
    vorstandDarfEinrichten true true = .ja ∧ vorstandDarfEinrichten false true = .offen ∧
    vorstandDarfEinrichten true false = .offen := by
  decide

/-- Muster: drei Aufsichtsräte, darunter ein Arbeitnehmervertreter und ein Experte. -/
def muster : Besetzung := ⟨3, 1, true, true, false, true⟩

/-- **Zusammensetzung:** drei Mitglieder, zwei reichen nicht; der externe Experte nur unter fünf Milliarden; der Arbeitnehmervertreter
    nur, wenn Arbeitnehmer im Aufsichtsrat mitwirken; systemrelevante Institute brauchen die Mehrheit und den Vorsitz unabhängig. -/
theorem bwg_ausschuss_zusammensetzung :
    verguetungBesetzt 0 muster = true ∧ verguetungBesetzt 0 { muster with aufsichtsratsMitglieder := 2 } = false ∧
    verguetungBesetzt 499999999999 { muster with verguetungsexperteImAufsichtsrat := false, verguetungsexperteExtern := true } = true ∧
    verguetungBesetzt 500000000000 { muster with verguetungsexperteImAufsichtsrat := false, verguetungsexperteExtern := true } = false ∧
    verguetungBesetzt 0 { muster with verguetungsexperteImAufsichtsrat := false } = false ∧
    verguetungBesetzt 0 { muster with arbeitnehmervertreter := 0 } = false ∧
    verguetungBesetzt 0 { muster with arbeitnehmervertreter := 0, arbeitnehmerImAufsichtsrat := false } = true ∧
    risikoBesetzt muster = true ∧ risikoBesetzt { muster with expertise := false } = false ∧
    risikoBesetzt { muster with aufsichtsratsMitglieder := 2 } = false ∧
    sitzungGenuegt 1 = true ∧ sitzungGenuegt 0 = false ∧
    unabhaengigBesetzt true 3 2 true = .ja ∧ unabhaengigBesetzt true 4 2 true = .nein ∧ unabhaengigBesetzt true 3 1 true = .nein ∧
    unabhaengigBesetzt true 3 2 false = .nein ∧ unabhaengigBesetzt true 3 4 true = .offen ∧ unabhaengigBesetzt true 3 3 true = .ja ∧
    unabhaengigBesetzt false 3 2 true = .offen := by
  decide

/-- **Vorsitz:** Wer in den letzten drei Jahren leitend war, scheidet aus, auch wenn er unabhängig wäre. -/
theorem bwg_ausschuss_vorsitz :
    vorsitzMoeglich ⟨true, .ja⟩ = .nein ∧ vorsitzMoeglich ⟨false, .ja⟩ = .offen ∧ vorsitzMoeglich ⟨false, .nein⟩ = .nein ∧
    vorsitzMoeglich ⟨false, .offen⟩ = .offen := by
  decide

end AustrianLawLean.BWG.Ausschuesse
