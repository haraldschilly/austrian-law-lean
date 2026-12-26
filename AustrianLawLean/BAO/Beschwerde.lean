import AustrianLawLean.BAO.Bescheid91
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Bescheidbeschwerde, Beschwerdevorentscheidung und Vorlageantrag (§§ 245, 262, 264 BAO)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BAO § 245 (`NOR40145084`, gilt bis
31. Dezember 2026; ab 1. Jänner 2027 `NOR40274688`, nur in Abs 5 steht „§ 86 Abs. 1“ statt „§ 85 Abs. 2“),
§ 262 (`NOR40263547`), § 264 (`NOR40189978`).

Zitate:
* **§ 245 Abs 1 BAO:** „Die Beschwerdefrist beträgt einen Monat. Enthält ein Bescheid die Ankündigung,
  dass noch eine Begründung zum Bescheid ergehen wird, so wird die Beschwerdefrist nicht vor Bekanntgabe
  der fehlenden Begründung oder der Mitteilung, dass die Ankündigung als gegenstandslos zu betrachten
  ist, in Lauf gesetzt. Dies gilt sinngemäß, wenn ein Bescheid auf einen Bericht (§ 150) verweist.“
* **§ 245 Abs 2 BAO:** „Durch einen Antrag auf Mitteilung der einem Bescheid ganz oder teilweise
  fehlenden Begründung (§ 93 Abs. 3 lit. a) wird der Lauf der Beschwerdefrist gehemmt.“
* **§ 245 Abs 3 BAO:** „Die Beschwerdefrist ist auf Antrag von der Abgabenbehörde aus
  berücksichtigungswürdigen Gründen, erforderlichenfalls auch wiederholt, zu verlängern. Durch einen
  Antrag auf Fristverlängerung wird der Lauf der Beschwerdefrist gehemmt.“
* **§ 245 Abs 4 BAO:** „Die Hemmung des Fristenlaufes beginnt mit dem Tag der Einbringung des Antrages
  (Abs. 2 oder 3) und endet mit dem Tag, an dem die Mitteilung (Abs. 2) oder die Entscheidung (Abs. 3)
  über den Antrag dem Antragsteller zugestellt wird. In den Fällen des Abs. 3 kann jedoch die Hemmung
  nicht dazu führen, dass die Beschwerdefrist erst nach dem Zeitpunkt, bis zu dem letztmals ihre
  Verlängerung beantragt wurde, abläuft.“
* **§ 262 Abs 1 BAO:** „Über Bescheidbeschwerden ist nach Durchführung der etwa noch erforderlichen
  Ermittlungen von der Abgabenbehörde, die den angefochtenen Bescheid erlassen hat, mit als
  Beschwerdevorentscheidung zu bezeichnendem Bescheid abzusprechen.“
* **§ 262 Abs 2 BAO:** „Die Erlassung einer Beschwerdevorentscheidung hat zu unterbleiben, a) wenn dies
  in der Bescheidbeschwerde beantragt wird und b) wenn die Abgabenbehörde die Bescheidbeschwerde
  innerhalb von drei Monaten ab ihrem Einlangen dem Verwaltungsgericht vorlegt.“
* **§ 262 Abs 3 und 4 BAO:** „Wird in der Bescheidbeschwerde lediglich die Gesetzwidrigkeit von
  Verordnungen, die Verfassungswidrigkeit von Gesetzen oder die Rechtswidrigkeit von Staatsverträgen
  behauptet, so ist keine Beschwerdevorentscheidung zu erlassen, sondern die Bescheidbeschwerde
  unverzüglich dem Verwaltungsgericht vorzulegen.“ „Weiters ist keine Beschwerdevorentscheidung zu
  erlassen, wenn der Bundesminister für Finanzen den angefochtenen Bescheid erlassen hat.“
* **§ 264 Abs 1 BAO:** „Gegen eine Beschwerdevorentscheidung kann innerhalb eines Monats ab Bekanntgabe
  (§ 97) der Antrag auf Entscheidung über die Bescheidbeschwerde durch das Verwaltungsgericht gestellt
  werden (Vorlageantrag).“
* **§ 264 Abs 3 BAO:** „Wird ein Vorlageantrag rechtzeitig eingebracht, so gilt die Bescheidbeschwerde
  von der Einbringung des Antrages an wiederum als unerledigt. Die Wirksamkeit der
  Beschwerdevorentscheidung wird durch den Vorlageantrag nicht berührt.“
* **§ 264 Abs 4 lit a BAO:** „Für Vorlageanträge sind sinngemäß anzuwenden: a) § 93 Abs. 4 und 5 sowie
  § 245 Abs. 1 zweiter Satz und Abs. 2 bis 5 (Frist)“.
* **§ 264 Abs 6 BAO:** „Erfolgt die Vorlage der Bescheidbeschwerde an das Verwaltungsgericht nicht
  innerhalb von zwei Monaten ab Einbringung des Vorlageantrages bzw. in den Fällen des § 262 Abs. 3 und 4
  (Unterbleiben einer Beschwerdevorentscheidung) ab Einbringung der Bescheidbeschwerde, so kann die Partei
  (§ 78) beim Verwaltungsgericht eine Vorlageerinnerung einbringen. Diese wirkt wie eine Vorlage der
  Beschwerde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "BAO §245 Abs1" --gericht Vwgh` (43 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "BAO §245" --gericht Vwgh` (127 Treffer).
* **VwGH Ra 2024/13/0082** (ECLI:AT:VWGH:2025:RA2024130082.L01): »Enthält ein Bescheid keine Begründung,
  verweist er aber auf eine gesondert ergehende Begründung, so wird entsprechend dem zweiten Satz die
  Beschwerdefrist erst mit Bekanntgabe (Zustellung) der nachträglichen Begründungsausfertigung in Lauf
  gesetzt« (`fristbeginn`).
* **VwGH Ra 2021/15/0068** (ECLI:AT:VWGH:2023:RA2021150068.L02): »Enthält ein Bescheid keine Ankündigung
  einer gesondert ergehenden Begründung, fehlt aber das wesentliche Bescheidmerkmal der Begründung, so
  wird trotzdem die Beschwerdefrist in Lauf gesetzt. Der Bescheidadressat kann aber innerhalb dieser Frist
  einen Antrag nach § 245 Abs. 2 BAO stellen« (Hemmung, `Hemmung`).
* **VwGH Ra 2024/13/0082** (ECLI:AT:VWGH:2025:RA2024130082.L02): § 245 Abs 1 BAO stellt »auf einen
  konkreten einzelnen Bescheid« ab; die Frist läuft für jeden Bescheid gesondert (das Modell rechnet
  je Bescheid).
* **VwGH Ro 2019/15/0008** (ECLI:AT:VWGH:2020:RO2019150008.J00): »Mit Ablauf des Tages, an dem die
  Hemmung des Fristenlaufes endet, beginnt schließlich noch jener Teil der Beschwerdefrist weiterzulaufen,
  der mit Ablauf des Tages, der dem Tag der Einbringung des Fristverlängerungsantrags vorangegangen ist, noch unverbraucht war, hat die Hemmung des Fristenlaufes doch gemäß § 245 Abs. 4 BAO bereits mit dem Tag der Einbringung des Antrages auf Fristverlängerung begonnen«. Der Tag der Einbringung ist also schon gehemmt, die Restfrist läuft am Tag nach der Zustellung wieder (`Hemmung.tage` zählt beide Tage; zum Tag der Zustellung sagt der Rechtssatz nur »Mit Ablauf des Tages, an dem die Hemmung«).
* **VwGH Ra 2021/15/0019** (ECLI:AT:VWGH:2021:RA2021150019.L02): »§ 245 Abs. 4 BAO regelt die Hemmung
  der Beschwerdefrist durch einen Fristverlängerungsantrag, die mit dem Tag endet, an dem die
  Entscheidung über den Antrag dem Antragsteller zugestellt wird. Die Hemmung endet somit auch in Fällen
  einer Stattgabe des Fristverlängerungsansuchens mit dem Tag der Zustellung dieser Stattgabe an den
  Antragsteller. Die noch offene Restfrist geht in der vom Finanzamt gewährten verlängerten Frist auf.«
  Deshalb gibt es `HemmungArt.fristverlaengerungGewaehrt`.

## Befunde

* **Die Beschwerdefrist der BAO ist nie kürzer als die des VwGVG (`bao_frist_nie_kuerzer_als_vwgvg`):**
  Ein Monat (§ 245 Abs 1 BAO) umfasst rechnerisch (vor der Verschiebung über freie Tage) mindestens 28 Tage,
  vier Wochen (§ 7 Abs 4 VwGVG) sind genau 28 (`monat_mind_vier_wochen`, bewiesen für jeden Beginntag; genau
  28 Tage bei Bekanntgabe am 31. Jänner 2023, `monat_vier_wochen_grenze`). Annahmen: beide Fristen mit
  demselben Kalender der freien Tage verschoben, die VwGVG-Frist ohne Verlängerung, die BAO-Frist ohne Hemmung
  (eine Hemmung verlängert sie nur, `hemmung_nie_verkuerzt`). Bei Zustellung am Donnerstag 3. Dezember 2026
  endet die Frist nach der BAO am Montag 4. Jänner 2027, nach dem VwGVG schon am Donnerstag 31. Dezember 2026
  (`vergleich_bao_vwgvg_beispiel`).
* **Hemmung verkürzt nie (`hemmung_nie_verkuerzt`):** Ein Antrag auf Mitteilung der Begründung oder auf
  Fristverlängerung schiebt das Fristende nie vor. Bei Verlängerungsanträgen deckelt Abs 4 Satz 2 das
  Ende mit dem Zeitpunkt, bis zu dem zuletzt verlängert werden sollte
  (`verlaengerung_gedeckelt_beispiel`).
* **Ohne Mitteilung der angekündigten Begründung läuft keine Frist (`fristbeginn_ohne_begruendung`).**
* **Befund:** Fehlt die Rechtsmittelbelehrung oder die Frist darin, oder erklärt der Bescheid ein Rechtsmittel zu Unrecht für unzulässig, beginnt die Beschwerdefrist nicht zu laufen
  (`fristbeginn_ohne_belehrung`).
* **Beschwerdevorentscheidung (`bve_beispiele`):** Der Antrag, keine Beschwerdevorentscheidung zu
  erlassen, genügt allein nicht: die Behörde muss auch binnen drei Monaten ab Einlangen vorlegen
  (§ 262 Abs 2 lit a und b, „und“). Ohne Vorlage in drei Monaten bleibt es bei der Pflicht zur
  Beschwerdevorentscheidung (`antrag_allein_genuegt_nicht`).
* **Vorlageerinnerung (`vorlageerinnerung_beispiele`):** Erst nach zwei Monaten ohne Vorlage möglich.

**Annahmen:** Zeiten sind ganze Tage; die Hemmung zählt vom Tag der Einbringung bis zum Tag der Zustellung
der Mitteilung oder Entscheidung, beide Tage einschließlich. Ein Antrag nach dem Fristende hemmt nichts.
Die Frist der Behörde nach § 262 Abs 2 lit b und § 264 Abs 6 (Monate) wird wie eine Partei-Frist nach
§ 108 BAO gerechnet (inklusive Verschieben auf den nächsten freien Tag, Lesart ohne Rechtsprechung).

## Nicht modelliert

* Der Fall, dass zu Recht kein Rechtsmittel zulässig ist (`fristbeginn` setzt eine zulässige Beschwerde voraus).
* Inhalt der Beschwerde (§ 250), Mängelbehebung (§ 85, § 86a), Verzicht (§ 255), Zurücknahme (§ 256),
  Zurückweisung verspäteter Beschwerden (§ 260), aufschiebende Wirkung und Aussetzung der Einhebung
  (§§ 254, 212a, hier nur als Schalter in `BAO/Saeumnis.lean`), Beschwerdevorentscheidung
  im Einzelnen (§ 263), Vorlage an das Verwaltungsgericht und das Verfahren dort, Beschwerde gegen
  Bescheide anderer Behörden, § 262 Abs 5 (EU-BStbG), § 264 Abs 4 lit b bis f, Abs 7.
* Das Ermessen und die „berücksichtigungswürdigen Gründe“ der Fristverlängerung (§ 245 Abs 3): das
  Modell rechnet nur die Folgen eines gestellten Antrags.
* Mehrere Anträge nacheinander: Ein neuer Antrag nach einer Abweisung hemmt nach VwGH 2009/13/0153
  nicht erneut (gefunden in der Judikaturabfrage, nicht im Modell); bei wiederholter Stattgabe ist nur
  der letzte Antrag maßgebend (Ra 2021/15/0019, letzter Satz). Das Modell kennt je Frist einen Antrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 245, 262, 264 BAO, VwGH Ra 2024/13/0082, Ra 2021/15/0068 | `bao_frist_nie_kuerzer_als_vwgvg`, `monat_mind_vier_wochen`, `hemmung_nie_verkuerzt`, `antrag_allein_genuegt_nicht`, `fristbeginn_ohne_begruendung`, `fristbeginn_ohne_belehrung`

namespace AustrianLawLean.BAO.Beschwerde

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-! ## Beschwerdefrist (§ 245) -/

/-- § 245 Abs 1 Satz 2 und 3 BAO: Beginn der Beschwerdefrist. Enthält der Bescheid die Ankündigung einer
    Begründung (oder verweist er auf einen Bericht nach § 150), beginnt die Frist erst mit der
    Bekanntgabe der Begründung oder der Mitteilung, dass die Ankündigung als gegenstandslos zu
    betrachten ist (`begruendungBekanntgegeben` steht für beides), nicht vor der Bekanntgabe des
    Bescheids; solange beides fehlt, läuft keine Frist (`none`). Sonst beginnt sie mit der Bekanntgabe
    des Bescheids (§ 109). Nach § 93 Abs 4 läuft bei fehlerhafter Belehrung (`belehrung`,
    `Bescheid91.fristLaeuftNicht`) ebenfalls keine Frist. -/
def fristbeginn (bekanntgabe : Tag) (begruendungAngekuendigt : Bool) (begruendungBekanntgegeben : Option Tag)
    (belehrung : Bescheid91.Angabe) : Option Tag :=
  if Bescheid91.fristLaeuftNicht belehrung then none
  else if begruendungAngekuendigt then
    match begruendungBekanntgegeben with
    | none => none
    | some t => some (max bekanntgabe t)
  else some bekanntgabe

/-- Befund: Ist die Begründung angekündigt und noch nicht bekanntgegeben, läuft keine Frist. -/
theorem fristbeginn_ohne_begruendung (b : Tag) (a : Bescheid91.Angabe) : fristbeginn b true none a = none := by
  simp [fristbeginn]

/-- Befund: Ohne richtige Belehrung läuft keine Frist, ob eine Begründung angekündigt ist oder nicht. -/
theorem fristbeginn_ohne_belehrung (b : Tag) (angekuendigt : Bool) (t : Option Tag) (a : Bescheid91.Angabe)
    (h : Bescheid91.fristLaeuftNicht a = true) : fristbeginn b angekuendigt t a = none := by
  simp [fristbeginn, h]

/-- Befund: Mit der Bekanntgabe der Begründung beginnt die Frist nie vor der des Bescheids. -/
theorem fristbeginn_nie_vor_bescheid (b t s : Tag) (a : Bescheid91.Angabe) (h : fristbeginn b true (some t) a = some s) :
    b ≤ s := by
  simp [fristbeginn] at h
  obtain ⟨_, rfl⟩ := h
  exact Nat.le_max_left _ _

/-- Die Art des Antrags, der die Beschwerdefrist hemmt (§ 245 Abs 2 und 3). -/
inductive HemmungArt where
  /-- Antrag auf Mitteilung der fehlenden Begründung (Abs 2). -/
  | begruendungsmitteilung
  /-- Antrag auf Fristverlängerung (Abs 3), der abgewiesen oder noch nicht entschieden wurde; `bis` ist
      der Tag, bis zu dem zuletzt die Verlängerung beantragt wurde (Abs 4 Satz 2). Die Hemmung endet
      mit der Zustellung der Abweisung; die Restfrist läuft weiter. -/
  | fristverlaengerung (bis : Tag)
  /-- Antrag auf Fristverlängerung (Abs 3), dem stattgegeben wurde; `bis` ist das gewährte Fristende.
      Nach VwGH Ra 2021/15/0019 (`.L02`) endet die Hemmung auch hier mit der Zustellung der
      Stattgabe, die offene Restfrist geht aber in der gewährten Frist auf: Die Frist endet am
      gewährten Tag (nicht am Ende der Restfrist nach der Hemmung). -/
  | fristverlaengerungGewaehrt (bis : Tag)
  deriving DecidableEq, Repr

/-- Ein hemmender Antrag nach § 245 Abs 2 oder 3, auch für Vorlageanträge (§ 264 Abs 4 lit a). -/
structure Hemmung where
  /-- Tag der Einbringung des Antrags (Beginn der Hemmung, Abs 4). -/
  beantragt : Tag
  /-- Tag der Zustellung der Mitteilung bzw. der Entscheidung über den Antrag (Ende der Hemmung). -/
  beendet : Tag
  /-- Art des Antrags. -/
  art : HemmungArt
  deriving Repr

/-- Anzahl der gehemmten Tage nach § 245 Abs 4 Satz 1: vom Tag der Einbringung bis zum Tag der
    Zustellung, beide einschließlich (Lesart des Wortlauts). -/
def Hemmung.tage (h : Hemmung) : Nat := if h.beantragt ≤ h.beendet then h.beendet - h.beantragt + 1 else 0

/-- § 245 Abs 1, 2 und 4 BAO, rechnerisches Ende (vor dem Verschieben nach § 108 Abs 3): ein Monat ab dem
    Fristbeginn, um die gehemmten Tage verlängert; bei einem Verlängerungsantrag höchstens bis zum
    Zeitpunkt, bis zu dem zuletzt verlängert werden sollte (Abs 4 Satz 2); wurde stattgegeben
    (`fristverlaengerungGewaehrt`), gilt das gewährte Fristende (VwGH Ra 2021/15/0019). Ein Antrag nach
    dem Fristende (`ende0`) hemmt nichts. -/
def rohEndeGehemmt (k : Kalender) (beginn : Tag) (h : Option Hemmung) : Tag :=
  let roh := rohEnde (.monate 1) (Datum.ofTag beginn)
  match h with
  | none => roh
  | some h =>
    if h.beantragt ≤ verschiebe k maxVerschiebung roh then
      match h.art with
      | .begruendungsmitteilung => roh + h.tage
      | .fristverlaengerung bis => min (roh + h.tage) (max roh bis)
      | .fristverlaengerungGewaehrt bis => max roh bis
    else roh

/-- Letzter Tag der Beschwerdefrist (oder, über § 264 Abs 4 lit a, der Vorlageantragsfrist, Abs 1: ebenfalls
    ein Monat ab Bekanntgabe der Beschwerdevorentscheidung): § 245 Abs 1 bis 4 und § 108 Abs 3 BAO. -/
def monatsfristEnde (k : Kalender) (beginn : Tag) (h : Option Hemmung := none) : Tag :=
  verschiebe k maxVerschiebung (rohEndeGehemmt k beginn h)

/-- Befund: Eine Hemmung macht die Frist nie kürzer. -/
theorem hemmung_nie_verkuerzt (k : Kalender) (beginn : Tag) (h : Option Hemmung) :
    monatsfristEnde k beginn none ≤ monatsfristEnde k beginn h := by
  unfold monatsfristEnde
  apply verschiebe_mono
  unfold rohEndeGehemmt
  cases h with
  | none => simp
  | some h =>
    simp only
    split
    · cases h.art with
      | begruendungsmitteilung => simp
      | fristverlaengerung bis =>
        simp only
        have := Nat.le_max_left (rohEnde (.monate 1) (Datum.ofTag beginn)) bis
        omega
      | fristverlaengerungGewaehrt bis => exact Nat.le_max_left _ _
    · simp

/-- Ergebnis der Prüfung einer Einbringung (Beschwerde, Vorlageantrag). -/
inductive Ausgang where
  /-- Innerhalb der Frist eingebracht. -/
  | rechtzeitig
  /-- Nach dem Fristende. -/
  | verspaetet
  /-- Nie eingelangt (VwGH Ra 2016/13/0039). -/
  | nichtEingelangt
  /-- Die Frist läuft noch nicht (nicht bekanntgegeben bzw. Begründung noch nicht nachgereicht). -/
  | keinFristbeginn
  deriving DecidableEq, Repr

/-- Prüfung der Rechtzeitigkeit einer Bescheidbeschwerde (oder eines Vorlageantrags) mit Postenlauf
    (§ 108 Abs 4 BAO, siehe `BAO/Fristen`). `beginn = none`: die Frist läuft noch nicht. -/
def pruefe (k : Kalender) (beginn : Option Tag) (h : Option Hemmung) (e : Einbringung)
    (einlangenMassgeblich : Bool := false) : Ausgang :=
  match beginn with
  | none => .keinFristbeginn
  | some b =>
    match rechtzeitig (monatsfristEnde k b h) e einlangenMassgeblich with
    | .rechtzeitig => .rechtzeitig
    | .verspaetet => .verspaetet
    | .nichtEingelangt => .nichtEingelangt

/-- Hilfssatz: Ein Monat hat mindestens 28 Tage: Für jeden Tag `beginn` (Tageszahl ab dem 1. Jänner 2000) liegt
    das rechnerische Ende einer Monatsfrist (§ 108 Abs 2 BAO, `rohEnde (.monate 1)`) mindestens 28 Tage danach
    (aus `Grundlagen.Datum.monatsfrist_laenge` und der Umkehrung `Grundlagen.Datum.ofTag_spec`; bis 10. 12. 2026
    nur für die Beginntage 2026 bis 2028 mit `decide` geprüft). -/
theorem monat_mind_vier_wochen (beginn : Tag) :
    beginn + 28 ≤ rohEnde (.monate 1) (Datum.ofTag beginn) := by
  obtain ⟨hg, hj, ht⟩ := Grundlagen.Datum.ofTag_spec beginn
  have := (Grundlagen.Datum.monatsfrist_laenge (Grundlagen.Datum.ofTag beginn) hg hj).1
  rw [ht] at this
  simp only [rohEnde, Datum.ofTag, Datum.toTag, plusMonate] at this ⊢
  omega

/-- Befund: Für jeden Bescheid (Bekanntgabe am Tag `beginn`) und jeden Kalender der freien Tage endet die
    Beschwerdefrist der BAO (ein Monat, § 245 Abs 1) nicht vor der des VwGVG (vier Wochen, § 7 Abs 4), beide
    ohne Hemmung und nach der Verschiebung, wenn das Ende auf einen Samstag, Sonntag, gesetzlichen Feiertag,
    Karfreitag oder 24. Dezember fällt (§ 108 Abs 3 BAO, § 33 Abs 2 AVG). Grund: Ein Monat hat mindestens
    28 Tage (`monat_mind_vier_wochen`), und die Verschiebung ist monoton (`BAO.Fristen.verschiebe_mono`). -/
theorem bao_frist_nie_kuerzer_als_vwgvg (k : Kalender) (beginn : Tag) :
    VwGVG.Beschwerde.beschwerdefristEnde k .bescheid beginn ≤ monatsfristEnde k beginn := by
  unfold VwGVG.Beschwerde.beschwerdefristEnde fristEndeWochen VwGVG.Beschwerde.beschwerdefristWochen
    monatsfristEnde rohEndeGehemmt
  exact verschiebe_mono k maxVerschiebung _ _ (by simpa using monat_mind_vier_wochen beginn)

/-- Genau 28 Tage: Bei Bekanntgabe am Dienstag, 31. Jänner 2023, endet die Monatsfrist rechnerisch am Dienstag,
    28. Februar 2023, am selben Tag wie vier Wochen; die Untergrenze von `monat_mind_vier_wochen` wird erreicht.
    Bei Bekanntgabe am Freitag, 16. Jänner 2026, liegen rechnerisch 31 Tage dazwischen (Ende Montag,
    16. Februar 2026). -/
theorem monat_vier_wochen_grenze :
    rohEnde (.monate 1) (Datum.ofTag (tagNr 2023 1 31)) = tagNr 2023 1 31 + 28 ∧
    rohEnde (.monate 1) (Datum.ofTag (tagNr 2026 1 16)) = tagNr 2026 1 16 + 31 := by
  decide

/-- Beispiel zum Vergleich BAO und VwGVG: Zustellung Donnerstag 3. Dezember 2026. Nach der BAO endet
    die Frist am Montag 4. Jänner 2027 (3. Jänner ist ein Sonntag), nach dem VwGVG am Donnerstag
    31. Dezember 2026. -/
theorem vergleich_bao_vwgvg_beispiel :
    monatsfristEnde kalender2026 (tagNr 2026 12 3) = tagNr 2027 1 4 ∧
    VwGVG.Beschwerde.beschwerdefristEnde kalender2026 .bescheid (tagNr 2026 12 3) = tagNr 2026 12 31 := by
  decide

/-- Beispiele zur Hemmung (Zustellung Freitag 4. Dezember 2026, Frist roh bis Montag 4. Jänner 2027).
    Antrag auf Mitteilung der Begründung am 10. Dezember, Mitteilung zugestellt am 15. Dezember: sechs
    gehemmte Tage (10. bis 15. Dezember), das Ende rückt auf Sonntag 10. Jänner, also Montag
    11. Jänner 2027. Ein Antrag nach dem Fristende (5. Jänner) hemmt nichts. -/
theorem hemmung_beispiele :
    let z := tagNr 2026 12 4
    monatsfristEnde kalender2026 z
      (some { beantragt := tagNr 2026 12 10, beendet := tagNr 2026 12 15, art := .begruendungsmitteilung })
      = tagNr 2027 1 11 ∧
    monatsfristEnde kalender2026 z
      (some { beantragt := tagNr 2027 1 5, beendet := tagNr 2027 1 12, art := .begruendungsmitteilung })
      = tagNr 2027 1 4 := by
  decide

/-- Beispiel zu § 245 Abs 4 Satz 2: Antrag auf Verlängerung am 20. Dezember, Entscheidung am 7. Jänner
    zugestellt; beantragt war die Verlängerung bis 15. Jänner 2027. Ohne Deckel würde die Frist (roh
    4. Jänner plus 19 gehemmte Tage, also 23. Jänner) später enden; mit Deckel endet sie am 15. Jänner
    2027. Mit einem Deckel nach dem gehemmten Ende (31. Jänner) bleibt es bei 23. Jänner (Samstag),
    verschoben auf Montag 25. Jänner. -/
theorem verlaengerung_gedeckelt_beispiel :
    let z := tagNr 2026 12 4
    monatsfristEnde kalender2026 z
      (some { beantragt := tagNr 2026 12 20, beendet := tagNr 2027 1 7,
              art := .fristverlaengerung (tagNr 2027 1 15) }) = tagNr 2027 1 15 ∧
    monatsfristEnde kalender2026 z
      (some { beantragt := tagNr 2026 12 20, beendet := tagNr 2027 1 7,
              art := .fristverlaengerung (tagNr 2027 1 31) }) = tagNr 2027 1 25 := by
  decide

/-- Beispiel zu VwGH Ra 2021/15/0019: Antrag am 20. Dezember 2026 auf Verlängerung bis 31. Jänner 2027,
    am 7. Jänner 2027 zugestellte Stattgabe: Frist bis 31. Jänner (Sonntag, verschoben auf Montag 1.
    Februar 2027); bei Abweisung bliebe es bei der Restfrist (23. Jänner, Samstag, verschoben auf Montag 25.
    Jänner). Wurde nur bis 10. Jänner gewährt, endet sie am 10. Jänner (Sonntag, verschoben auf Montag 11.
    Jänner), nicht erst nach Ablauf der Restfrist. -/
theorem verlaengerung_gewaehrt_beispiel :
    let z := tagNr 2026 12 4
    monatsfristEnde kalender2026 z
      (some { beantragt := tagNr 2026 12 20, beendet := tagNr 2027 1 7,
              art := .fristverlaengerungGewaehrt (tagNr 2027 1 31) }) = tagNr 2027 2 1 ∧
    monatsfristEnde kalender2026 z
      (some { beantragt := tagNr 2026 12 20, beendet := tagNr 2027 1 7,
              art := .fristverlaengerung (tagNr 2027 1 31) }) = tagNr 2027 1 25 ∧
    monatsfristEnde kalender2026 z
      (some { beantragt := tagNr 2026 12 20, beendet := tagNr 2027 1 7,
              art := .fristverlaengerungGewaehrt (tagNr 2027 1 10) }) = tagNr 2027 1 11 := by
  decide

/-- Beispiele zu `pruefe`, alle vier Ausgänge: Beginn 4. Dezember 2026, Frist bis 4. Jänner 2027. -/
theorem pruefe_beispiele :
    let z := some (tagNr 2026 12 4)
    pruefe kalender2026 z none { uebergabe := tagNr 2027 1 4, einlangen := some (tagNr 2027 1 6) }
      = .rechtzeitig ∧
    pruefe kalender2026 z none { uebergabe := tagNr 2027 1 5, einlangen := some (tagNr 2027 1 7) }
      = .verspaetet ∧
    pruefe kalender2026 z none { uebergabe := tagNr 2027 1 2, einlangen := none } = .nichtEingelangt ∧
    pruefe kalender2026 none none { uebergabe := tagNr 2027 1 2, einlangen := some (tagNr 2027 1 3) }
      = .keinFristbeginn ∧
    pruefe kalender2026 z none { uebergabe := tagNr 2027 1 4, einlangen := some (tagNr 2027 1 6) } true
      = .verspaetet := by
  decide

/-- Beispiel zu § 245 Abs 1 Satz 2: Der Bescheid vom 4. Dezember kündigt eine Begründung an, die am
    18. Dezember bekanntgegeben wird: Fristbeginn 18. Dezember, ein Monat endet am 18. Jänner 2027
    (Montag). Ohne Ankündigung: Fristbeginn 4. Dezember. -/
theorem begruendung_beispiel :
    let ok : Bescheid91.Angabe := .belehrt true false
    fristbeginn (tagNr 2026 12 4) true (some (tagNr 2026 12 18)) ok = some (tagNr 2026 12 18) ∧
    fristbeginn (tagNr 2026 12 4) false (some (tagNr 2026 12 18)) ok = some (tagNr 2026 12 4) ∧
    (fristbeginn (tagNr 2026 12 4) true (some (tagNr 2026 12 18)) ok).map (monatsfristEnde kalender2026 · none)
      = some (tagNr 2027 1 18) ∧
    fristbeginn (tagNr 2026 12 4) false none .keine = none ∧
    fristbeginn (tagNr 2026 12 4) false none (.belehrt false false) = none ∧
    fristbeginn (tagNr 2026 12 4) false none (.belehrt true true) = none := by
  decide

/-! ## Beschwerdevorentscheidung (§ 262) -/

/-- Ob eine Beschwerdevorentscheidung zu erlassen ist (§ 262). -/
inductive Bve where
  /-- Die Behörde hat eine Beschwerdevorentscheidung zu erlassen (Abs 1). -/
  | zuErlassen
  /-- Sie unterbleibt: Antrag in der Beschwerde und Vorlage binnen drei Monaten (Abs 2). -/
  | unterbleibtAntragUndVorlage
  /-- Sie unterbleibt: nur Gesetz- oder Verfassungswidrigkeit oder Rechtswidrigkeit eines Staatsvertrags
      behauptet (Abs 3); die Beschwerde ist unverzüglich vorzulegen. -/
  | unterbleibtNurNormenkritik
  /-- Sie unterbleibt: der Bundesminister für Finanzen hat den Bescheid erlassen (Abs 4). -/
  | unterbleibtBundesminister
  deriving DecidableEq, Repr

/-- § 262 Abs 1 bis 4 BAO. Abs 5 (EU-BStbG) ist nicht modelliert. Abs 3 und 4 gehen dem Abs 1 vor; Abs 2
    verlangt Antrag und Vorlage innerhalb von drei Monaten ab Einlangen (zusammen). -/
def bveStatus (antragKeineBve vorgelegtBinnenDreiMonaten nurNormenkritik bmfBescheid : Bool) : Bve :=
  if nurNormenkritik then .unterbleibtNurNormenkritik
  else if bmfBescheid then .unterbleibtBundesminister
  else if antragKeineBve && vorgelegtBinnenDreiMonaten then .unterbleibtAntragUndVorlage
  else .zuErlassen

/-- § 262 Abs 2 lit b BAO: Vorlage binnen drei Monaten ab Einlangen (`eingelangt` ist ein Datum, die
    Vorlage ein Tag; Rechnung nach § 108 BAO). -/
def vorlageBinnenDreiMonaten (k : Kalender) (eingelangt : Datum) (vorgelegt : Tag) : Bool :=
  decide (vorgelegt ≤ fristEnde k (.monate 3) eingelangt)

/-- Befund: Der Antrag allein genügt nicht: ohne Vorlage binnen drei Monaten ist eine
    Beschwerdevorentscheidung zu erlassen (sofern Abs 3 und 4 nicht greifen). -/
theorem antrag_allein_genuegt_nicht :
    bveStatus true false false false = .zuErlassen := by decide

/-- Befund: Die Vorlage allein (ohne Antrag) lässt die Pflicht bestehen. -/
theorem vorlage_allein_genuegt_nicht : bveStatus false true false false = .zuErlassen := by decide

/-- Beispiele (alle Ausgänge). Die Beschwerde langt am 4. Dezember 2026 ein: drei Monate enden
    am 4. März 2027 (Donnerstag); Vorlage am 4. März noch rechtzeitig, am 5. März nicht. -/
theorem bve_beispiele :
    bveStatus false false false false = .zuErlassen ∧
    bveStatus true true false false = .unterbleibtAntragUndVorlage ∧
    bveStatus false false true false = .unterbleibtNurNormenkritik ∧
    bveStatus true true false true = .unterbleibtBundesminister ∧
    vorlageBinnenDreiMonaten kalender2026 ⟨2026, 12, 4⟩ (tagNr 2027 3 4) = true ∧
    vorlageBinnenDreiMonaten kalender2026 ⟨2026, 12, 4⟩ (tagNr 2027 3 5) = false := by
  decide

/-! ## Vorlageantrag (§ 264) -/

/-- § 264 Abs 1 BAO: Ende der Frist für den Vorlageantrag, ein Monat ab Bekanntgabe der
    Beschwerdevorentscheidung; nach Abs 4 lit a gelten § 245 Abs 1 Satz 2 und Abs 2 bis 5 sinngemäß
    (`monatsfristEnde` mit Hemmung). -/
def vorlageantragFristEnde (k : Kalender) (bekanntgabeBve : Tag) (h : Option Hemmung := none) : Tag :=
  monatsfristEnde k bekanntgabeBve h

/-- § 264 Abs 6 BAO: Eine Vorlageerinnerung ist möglich, wenn die Vorlage nicht innerhalb von zwei Monaten
    ab Einbringung des Vorlageantrags (bzw. in den Fällen des § 262 Abs 3 und 4 der Beschwerde) erfolgt
    ist. `einbringung` ist ein Datum, `heute` ein Tag; die Frist von zwei Monaten rechnet das Modell nach
    § 108 BAO (Annahme, siehe oben). -/
def vorlageerinnerungMoeglich (k : Kalender) (einbringung : Datum) (vorgelegt : Bool) (heute : Tag) : Bool :=
  !vorgelegt && decide (fristEnde k (.monate 2) einbringung < heute)

/-- Befund: Wurde vorgelegt, gibt es keine Vorlageerinnerung. -/
theorem vorgelegt_keine_erinnerung (k : Kalender) (e : Datum) (h : Tag) :
    vorlageerinnerungMoeglich k e true h = false := by
  simp [vorlageerinnerungMoeglich]

/-- Befund: Vor dem Ende der zwei Monate gibt es keine Vorlageerinnerung. -/
theorem erinnerung_nicht_vor_fristende (k : Kalender) (e : Datum) (v : Bool) (h : Tag)
    (hh : h ≤ fristEnde k (.monate 2) e) : vorlageerinnerungMoeglich k e v h = false := by
  simp [vorlageerinnerungMoeglich]
  intro _
  exact hh

/-- Beispiele: Vorlageantrag am 4. Jänner 2027 eingebracht: zwei Monate enden am 4. März 2027; am
    4. März noch keine Erinnerung, am 5. März möglich (wenn nicht vorgelegt), mit Vorlage nie. Frist für
    den Vorlageantrag: Beschwerdevorentscheidung bekanntgegeben am 4. Dezember 2026, Ende 4. Jänner 2027. -/
theorem vorlageerinnerung_beispiele :
    vorlageerinnerungMoeglich kalender2026 ⟨2027, 1, 4⟩ false (tagNr 2027 3 4) = false ∧
    vorlageerinnerungMoeglich kalender2026 ⟨2027, 1, 4⟩ false (tagNr 2027 3 5) = true ∧
    vorlageerinnerungMoeglich kalender2026 ⟨2027, 1, 4⟩ true (tagNr 2027 3 5) = false ∧
    vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 := by
  decide

end AustrianLawLean.BAO.Beschwerde
