import AustrianLawLean.EisbG.Genehmigung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Einstellung, Auflassung, Aufsichtsorgane, gefährliche Stoffe (§§ 28 bis 30a EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 28 (`NOR40134554`), § 29 (`NOR40263666`), § 30 (`NOR40134556`), § 30a (`NOR40176435`).

* **Einstellen darf** eine öffentliche Bahn nur, wenn die Behörde bewilligt: vorübergehend höchstens drei Jahre, dauernd erst nach mindestens drei Monaten öffentlicher Suche nach Interessenten. Die Konzession erlischt dann nur für den eingestellten Teil.
* **Auflassung:** Dauernd eingestellte Strecken sind aufzulassen, außer sie dienen weiter dem Bahnbetrieb. Erst der rechtskräftige Feststellungsbescheid beendet die Auflassung.
* **Aufsichtsorgane** überwachen Züge und Bahnhöfe und dürfen ausnahmsweise festnehmen.

## Rechtsprechung

Abfrage am 2. Jänner 2027, RIS-Rechtssätze zu den Normen `EisenbahnG 1957 §28`, `§29`, `§30`, `§30a` (VwGH, VfGH) und `EisbG §…` (OGH).

* **Einstellung, Partei ist nur das antragstellende Unternehmen** (VwGH 2011/03/0190, `ECLI:AT:VWGH:2011:2011030190.X01`; 2012/03/0030, `ECLI:AT:VWGH:2012:2012030030.X02`): auch ein Interessent mit verbindlichem Angebot nicht. Voraussetzung der dauernden Einstellung ist »lediglich, dass die Weiterführung des Betriebs dem Unternehmen wirtschaftlich nicht zumutbar ist«, dazu der Nachweis der erfolglosen Suche, den das Unternehmen selbst erbringt (VwGH 2011/03/0190, `ECLI:AT:VWGH:2011:2011030190.X02`; `bewilligungDauernd`). Eine Standortgemeinde kann nach dem UVP-G Partei sein (VwGH 2008/03/0046, `ECLI:AT:VWGH:2011:2008030046.X02`; nicht gerechnet).
* **Nachnutzung statt Auflassung** (VwGH Ra 2021/03/0156, `ECLI:AT:VWGH:2022:RA2021030156.L02`): Seit der Novelle BGBl I 124/2011 muss nicht aufgelassen werden, was weiter Eisenbahnzwecken dienen soll. Die Rechtsprechung zur früheren, ausnahmslosen Auflassungspflicht (VwGH 2011/03/0131) ist insoweit überholt.
* **§ 29 Abs 2 nur für Sicherheit und Schäden** (VwGH Ro 2020/03/0043, `ECLI:AT:VWGH:2021:RO2020030043.J01`): Ungefährliche Hinweisschilder müssen nicht weg. Was zu beseitigen ist, richtet sich nach Sicherheitserfordernissen (VwGH 2010/03/0030, `ECLI:AT:VWGH:2012:2010030030.X02`).
* **Keine Parteistellung von Nachbarn und Gemeinde** im Einstellungs- und Auflassungsverfahren (VwGH 2004/03/0080, `ECLI:AT:VWGH:2006:2004030080.X02`; 94/03/0194; 87/03/0169; 1488/67).
* **Aufsichtsorgane sind Beliehene** (VwGH Ro 2022/03/0039, `ECLI:AT:VWGH:2022:RO2022030039.J02`): Sie sind »als mit hoheitlichen Befugnissen beliehene Organe tätig«. Wer für ihr Handeln haftet oder wie man sich dagegen beschwert, ist nicht gerechnet.

Nicht übernommen: VwGH 2008/03/0046 X03 (Zuständigkeit für Anschlussbahnen), 2005/03/0219 X04 (kein gesondertes Baugenehmigungsverfahren für den Abtrag), 2002/03/0303 (Zustellung) und die Beschlüsse zur aufschiebenden Wirkung betreffen keine hier gerechnete Frage.

## Spannungen

### § 28 Abs 2 Satz 2 und die Unzumutbarkeit

**Art:** Wortlaut

**Wortlaut:** Abs 1 verlangt die wirtschaftliche Unzumutbarkeit; Abs 2 Satz 2 ordnet die Bewilligung für Hauptbahnen und vernetzte Nebenbahnen an, „wenn sich bei der Netzfahrplanerstellung herausstellte, dass Begehren auf Zuweisung von Zugtrassen nicht oder nur für ein geringfügiges Ausmaß vorliegen“. Ob das die Unzumutbarkeit ersetzt, sagt der Satz nicht.

**Modell:** Bei festgestellter Unzumutbarkeit ist das Ergebnis die Bewilligung; allein aus der fehlenden Nachfrage bleibt es `offen` (`bewilligungVoruebergehend`).

## Annahmen

* § 28 Abs 4 Satz 2: „zumindest drei Monate“ wird in vollen Monaten gerechnet.

## Nicht modelliert

* @nicht-modelliert 10011302/p28/abs4/satz3: Anhörung des Landeshauptmanns, wenn er nicht selbst zuständig ist; eine Verfahrenspflicht ohne eigene Rechnung.
* @nicht-modelliert 10011302/p28/abs4/satz4: Anmerkung im RIS, dass Abs 5 aufgehoben ist.
* @nicht-modelliert 10011302/p30/abs1/satz2: Erstreckung der Überwachung auf die Bahnhofsvorplätze, außer wenn sonst zuständige Organe zur Stelle sind; eine Aufgabenbeschreibung ohne eigene Rechtsfolge.
* @nicht-modelliert 10011302/p30/abs1/satz3: Erstreckung der Überwachung auf Bedienstete von Zugangsunternehmen, soweit für Sicherheit und Ordnung erforderlich; Aufgabenbeschreibung.
* @nicht-modelliert 10011302/p30a/abs1/z2: Begriffsgleichsetzung Betriebsinhaber und Eisenbahnunternehmen für die sinngemäße Anwendung der Gewerbeordnung.
* @nicht-modelliert 10011302/p30a/abs3: Die Anforderungen der Gewerbeordnung sind keine Voraussetzungen für Genehmigungen und Bewilligungen dieses Gesetzesteils; die Genehmigungsvoraussetzungen (§§ 31f, 32b, 35) rechnen sie auch nicht ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28 bis 30a EisbG: Einstellung und Auflassung, Konzessionsende je Streckenteil, Festnahmerecht der Aufsichtsorgane, Seveso-Anwendung | `eisbg_dauernd_nur_nach_drei_monaten_suche`, `eisbg_konzession_erlischt_nur_insoweit`, `eisbg_auflassung_erst_mit_rechtskraft`

namespace AustrianLawLean.EisbG.Einstellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open EisbG.Genehmigung (Bahnart oeffentlich)

/-! ## Einstellung wegen wirtschaftlicher Unzumutbarkeit (§ 28) -/

/-- Die Dauer, um die es geht. -/
inductive Einstellungsart where
  /-- Vorübergehend, befristet auf die angegebenen Monate. -/
  | voruebergehend (monate : Nat)
  | dauernd
  deriving DecidableEq, Repr

/-- § 28 Abs 2 Satz 1: Darf die vorübergehende Einstellung so befristet bewilligt werden? Höchstens drei Jahre; Störungen (§§ 18d, 66) und Sicherheitsgründe (§ 19b) fallen nicht unter diese Grenze.
    * @key 10011302/p28/abs2/satz1 -/
def befristungZulaessig (stoerungOderSicherheit : Bool) (monate : Nat) : Wertung :=
  if stoerungOderSicherheit then .offen else if monate ≤ 36 then .ja else .nein

example : befristungZulaessig false 36 = .ja ∧ befristungZulaessig false 37 = .nein ∧ befristungZulaessig true 48 = .offen := by decide

/-- Ob die Behörde die Bewilligung zu erteilen hat. -/
inductive Bewilligung where
  | zuErteilen
  /-- § 28 ordnet keine Erteilung an. -/
  | keineErteilungspflicht
  /-- Der Nachweis nach § 28 Abs 4 fehlt; er muss vor der Bewilligung der dauernden Einstellung erbracht sein. -/
  | vorNachweisUnzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und Abs 2 Satz 2: Auf Antrag ist zu bewilligen, wenn die Weiterführung wirtschaftlich nicht mehr zumutbar ist; ein Antrag wird vorausgesetzt, ohne ihn ordnet § 28 nichts an. Bei der vorübergehenden Einstellung einer Hauptbahn oder vernetzten Nebenbahn kommt die fehlende Nachfrage im Netzfahrplan dazu.
    * @key 10011302/p28/abs1
    * @key 10011302/p28/abs2/satz2 -/
def bewilligungVoruebergehend (art : Bahnart) (antrag : Bool) (unzumutbar : Wertung) (keineOderGeringeTrassennachfrage : Bool) : Bewilligung :=
  if !oeffentlich art || !antrag then .keineErteilungspflicht else
  match unzumutbar with
  | .ja => .zuErteilen
  | u =>
    if (art == .hauptbahn || art == .vernetzteNebenbahn) && keineOderGeringeTrassennachfrage then .offen else
    if u = .nein then .keineErteilungspflicht else .offen

example : bewilligungVoruebergehend .hauptbahn true .ja false = .zuErteilen ∧ bewilligungVoruebergehend .hauptbahn true .nein true = .offen ∧
    bewilligungVoruebergehend .strassenbahn true .nein true = .keineErteilungspflicht ∧ bewilligungVoruebergehend .hauptbahn true .nein false = .keineErteilungspflicht ∧
    bewilligungVoruebergehend .hauptbahn false .ja false = .keineErteilungspflicht ∧ bewilligungVoruebergehend .anschlussbahn true .ja false = .keineErteilungspflicht ∧
    bewilligungVoruebergehend .nichtVernetzteNebenbahn true .offen true = .offen ∧ bewilligungVoruebergehend .vernetzteNebenbahn true .nein true = .offen := by decide

/-- Was im Antrag auf vorübergehende Einstellung anzuzeigen ist. -/
inductive Vorkehrung where
  /-- Aus Sicherheitsgründen während der Einstellung nötig. -/
  | sicherheitWaehrendEinstellung
  /-- Möglichkeit zur Wiederaufnahme gewährleisten. -/
  | wiederaufnahmeMoeglich
  deriving DecidableEq, Repr

/-- § 28 Abs 3 Satz 1: Der Antrag auf vorübergehende Einstellung zeigt beide Vorkehrungen an.
    * @key 10011302/p28/abs3/satz1 -/
def anzuzeigendeVorkehrungen : Einstellungsart → List Vorkehrung
  | .voruebergehend _ => [.sicherheitWaehrendEinstellung, .wiederaufnahmeMoeglich]
  | .dauernd => []

/-- § 28 Abs 3 Satz 2: Sind aus diesen Gründen weitere Vorkehrungen notwendig, hat die Behörde sie bei der Bewilligung anzuordnen.
    * @key 10011302/p28/abs3/satz2 -/
def weitereVorkehrungenAnzuordnen (bewilligt weitereNoetig : Wertung) : Wertung := und bewilligt weitereNoetig

example : anzuzeigendeVorkehrungen (.voruebergehend 12) = [.sicherheitWaehrendEinstellung, .wiederaufnahmeMoeglich] ∧ anzuzeigendeVorkehrungen .dauernd = [] ∧
    weitereVorkehrungenAnzuordnen .ja .ja = .ja ∧ weitereVorkehrungenAnzuordnen .ja .nein = .nein ∧ weitereVorkehrungenAnzuordnen .nein .ja = .nein ∧
    weitereVorkehrungenAnzuordnen .offen .ja = .offen := by decide

/-- Der Nachweis der erfolglosen Weiterbetriebssuche. -/
structure Interessentensuche where
  /-- Die Bemühungen zu kaufmännisch gerechtfertigten Bedingungen blieben erfolglos. -/
  erfolglos : Wertung
  /-- Die Suche war öffentlich. -/
  oeffentlich : Bool
  /-- Dauer in vollen Monaten. -/
  monate : Nat
  /-- Es wurden verbindliche Angebote eingeholt. -/
  verbindlicheAngeboteEingeholt : Bool
  deriving DecidableEq, Repr

/-- § 28 Abs 4 Satz 1 und 2: Ist der Nachweis vor der dauernden Einstellung erbracht? Ohne öffentliche Suche von mindestens drei Monaten mit Einholung verbindlicher Angebote nicht.
    * @key 10011302/p28/abs4/satz1
    * @key 10011302/p28/abs4/satz2 -/
def nachweisErbracht (s : Interessentensuche) : Wertung :=
  if s.oeffentlich && decide (3 ≤ s.monate) && s.verbindlicheAngeboteEingeholt then s.erfolglos else .nein

/-- **Dauernd erst nach der Suche:** Zwei Monate genügen nicht, auch keine private oder unverbindliche Suche. -/
theorem eisbg_dauernd_nur_nach_drei_monaten_suche :
    nachweisErbracht ⟨.ja, true, 3, true⟩ = .ja ∧ nachweisErbracht ⟨.ja, true, 2, true⟩ = .nein ∧ nachweisErbracht ⟨.ja, false, 6, true⟩ = .nein ∧
    nachweisErbracht ⟨.ja, true, 6, false⟩ = .nein ∧ nachweisErbracht ⟨.nein, true, 3, true⟩ = .nein ∧ nachweisErbracht ⟨.offen, true, 3, true⟩ = .offen := by decide

/-- § 28 Abs 1 und 4: Hat die Behörde die dauernde Einstellung zu bewilligen? Auf Antrag, bei wirtschaftlicher Unzumutbarkeit und erst nach dem Nachweis der erfolglosen Suche (`nachweisErbracht`). -/
def bewilligungDauernd (art : Bahnart) (antrag : Bool) (unzumutbar : Wertung) (suche : Interessentensuche) : Bewilligung :=
  if !EisbG.Genehmigung.oeffentlich art || !antrag then .keineErteilungspflicht else
  if nachweisErbracht suche = .nein then .vorNachweisUnzulaessig else
  match und unzumutbar (nachweisErbracht suche) with
  | .ja => .zuErteilen
  | .nein => .keineErteilungspflicht
  | .offen => .offen

/-- Eine erfolglose öffentliche Suche von drei Monaten mit Einholung verbindlicher Angebote. -/
def musterSuche : Interessentensuche := ⟨.ja, true, 3, true⟩

example : bewilligungDauernd .hauptbahn true .ja musterSuche = .zuErteilen ∧
    bewilligungDauernd .hauptbahn true .ja { musterSuche with monate := 2 } = .vorNachweisUnzulaessig ∧
    bewilligungDauernd .hauptbahn true .nein musterSuche = .keineErteilungspflicht ∧ bewilligungDauernd .hauptbahn true .offen musterSuche = .offen ∧
    bewilligungDauernd .hauptbahn true .ja { musterSuche with erfolglos := .offen } = .offen ∧
    bewilligungDauernd .hauptbahn false .ja musterSuche = .keineErteilungspflicht ∧
    bewilligungDauernd .anschlussbahn true .ja musterSuche = .keineErteilungspflicht := by decide

/-- Was mit der Konzession bei der Bewilligung geschieht. -/
inductive Konzessionsfolge where
  /-- Für die ganze Bahn für erloschen zu erklären. -/
  | ganzErloschen
  /-- Für den Streckenteil („insoweit“) für erloschen zu erklären, im Übrigen bleibt sie. -/
  | teilweiseErloschen
  /-- Keine Erklärung nach § 28 Abs 6. -/
  | keine
  deriving DecidableEq, Repr

/-- § 28 Abs 6: Gleichzeitig mit der Bewilligung der dauernden Einstellung ist die Konzession insoweit für erloschen zu erklären. Eine vorübergehende Einstellung berührt sie nach diesem Absatz nicht.
    * @key 10011302/p28/abs6 -/
def konzessionsfolge (bewilligt : Bool) (art : Einstellungsart) (nurStreckenteil : Bool) : Konzessionsfolge :=
  match bewilligt, art with
  | true, .dauernd => if nurStreckenteil then .teilweiseErloschen else .ganzErloschen
  | _, _ => .keine

/-- **Erlöschen nur insoweit:** Wird nur ein Streckenteil dauernd eingestellt, bleibt die Konzession für den Rest. -/
theorem eisbg_konzession_erlischt_nur_insoweit :
    konzessionsfolge true .dauernd true = .teilweiseErloschen ∧ konzessionsfolge true .dauernd false = .ganzErloschen ∧
    konzessionsfolge true (.voruebergehend 36) false = .keine ∧ konzessionsfolge false .dauernd false = .keine := by decide

/-! ## Auflassung (§ 29) -/

/-- § 29 Abs 1 Satz 1 und Abs 5: Muss aufgelassen werden? Dauernd eingestellte Bahnen und Anlagen aus einer für erloschen erklärten Baugenehmigung, außer sie sollen weiter unmittelbar oder mittelbar, ganz oder teilweise dem Bahnbetrieb oder dem Verkehr dienen.
    * @key 10011302/p29/abs1/satz1
    * @key 10011302/p29/abs5 -/
def aufzulassen (dauerndEingestellt anlagenAusErloschenerBaugenehmigung : Bool) (weiterFuerBahnbetriebVorgesehen : Wertung) : Wertung :=
  if !(dauerndEingestellt || anlagenAusErloschenerBaugenehmigung) then .nein else nicht weiterFuerBahnbetriebVorgesehen

example : aufzulassen true false .nein = .ja ∧ aufzulassen true false .ja = .nein ∧ aufzulassen false true .nein = .ja ∧
    aufzulassen false false .nein = .nein ∧ aufzulassen true false .offen = .offen := by decide

/-- Was der Inhaber bei der Auflassung anzuzeigen hat. -/
inductive Anzeige where
  /-- Welche Anlagen er beseitigen will. -/
  | zuBeseitigendeAnlagen
  /-- Vorkehrungen zur öffentlichen Sicherheit und gegen Schäden. -/
  | vorkehrungen
  /-- Abs 3: die durchgeführte Auflassung. -/
  | durchgefuehrteAuflassung
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Satz 3 und Abs 3: Was ist anzuzeigen, wenn aufzulassen ist?
    * @key 10011302/p29/abs1/satz3
    * @key 10011302/p29/abs3 -/
def anzeigen (aufzulassen durchgefuehrt : Bool) : List Anzeige :=
  if !aufzulassen then [] else
  if durchgefuehrt then [.zuBeseitigendeAnlagen, .vorkehrungen, .durchgefuehrteAuflassung] else [.zuBeseitigendeAnlagen, .vorkehrungen]

example : anzeigen false true = [] ∧ anzeigen true false = [.zuBeseitigendeAnlagen, .vorkehrungen] ∧
    anzeigen true true = [.zuBeseitigendeAnlagen, .vorkehrungen, .durchgefuehrteAuflassung] := by decide

/-- Die Behörde nach § 29 Abs 2. -/
inductive Behoerdenschritt where
  /-- Weitere Anlagen und Vorkehrungen verfügen. -/
  | verfuegen
  /-- Dem Inhaber mitteilen, dass keine Verfügung nötig ist. -/
  | mitteilenKeineNoetig
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 2: Bei dauernder Einstellung verfügt die Behörde von Amts wegen die weiteren Beseitigungen und Vorkehrungen, soweit nicht ohnedies der frühere Zustand hergestellt wird.
    * @key 10011302/p29/abs2/satz1
    * @key 10011302/p29/abs2/satz2 -/
def behoerdenschritt (weitereNoetigGegenSchaeden frueherenZustandHergestellt : Wertung) : Behoerdenschritt :=
  match und weitereNoetigGegenSchaeden (nicht frueherenZustandHergestellt) with
  | .ja => .verfuegen
  | .nein => .mitteilenKeineNoetig
  | .offen => .offen

example : behoerdenschritt .ja .nein = .verfuegen ∧ behoerdenschritt .nein .nein = .mitteilenKeineNoetig ∧
    behoerdenschritt .ja .ja = .mitteilenKeineNoetig ∧ behoerdenschritt .offen .nein = .offen := by decide

/-- Der Stand der Auflassung. -/
inductive Auflassungsstand where
  /-- Die Bahn ist rechtlich noch eine Eisenbahn; Bau- und Betriebsbescheide bleiben. -/
  | nochNichtAufgelassen
  /-- Sie gilt als aufgelassen; die Auflassung ist noch nicht beendet. -/
  | giltAlsAufgelassen
  /-- Beendet: Die Baugenehmigung erlischt, bei nicht-öffentlichen Bahnen auch die Genehmigung nach § 17. -/
  | beendetBaugenehmigungErloschen
  /-- Wie oben, und die Genehmigung nach § 17 erlischt zusätzlich. -/
  | beendetAuchGenehmigungErloschen
  deriving DecidableEq, Repr

/-- § 29 Abs 4: Auflassung nach Anzeige und Verfügung, bescheidmäßig festgestellt, beendet mit Rechtskraft. `verfuegungBefolgt` ist `some b`, wenn die Behörde eine Verfügung erlassen hat.
    * @key 10011302/p29/abs4/satz1
    * @key 10011302/p29/abs4/satz2
    * @key 10011302/p29/abs4/satz3 -/
def auflassungsstand (art : Bahnart) (entsprechendAnzeigeAufgelassen : Bool) (verfuegungBefolgt : Option Bool) (festgestellt rechtskraeftig : Bool) :
    Auflassungsstand :=
  if !entsprechendAnzeigeAufgelassen || verfuegungBefolgt == some false || !festgestellt then .nochNichtAufgelassen else
  if !rechtskraeftig then .giltAlsAufgelassen else
  if oeffentlich art then .beendetBaugenehmigungErloschen else .beendetAuchGenehmigungErloschen

/-- **Erst die Rechtskraft beendet:** Ohne befolgte Verfügung, ohne Bescheid oder vor dessen Rechtskraft ist die Auflassung nicht beendet. -/
theorem eisbg_auflassung_erst_mit_rechtskraft :
    auflassungsstand .hauptbahn true none true true = .beendetBaugenehmigungErloschen ∧
    auflassungsstand .hauptbahn true (some true) true false = .giltAlsAufgelassen ∧
    auflassungsstand .hauptbahn true (some false) true true = .nochNichtAufgelassen ∧
    auflassungsstand .hauptbahn true none false true = .nochNichtAufgelassen ∧
    auflassungsstand .hauptbahn false none true true = .nochNichtAufgelassen ∧
    auflassungsstand .anschlussbahn true none true true = .beendetAuchGenehmigungErloschen := by decide

/-! ## Eisenbahnaufsichtsorgane (§ 30) -/

/-- § 30 Abs 1 Satz 1: Muss das Unternehmen Aufsichtsorgane bestimmen? Auf öffentlichen Eisenbahnen. `false` heißt: § 30 verlangt es nicht.
    * @key 10011302/p30/abs1/satz1 -/
def aufsichtsorganeZuBestimmen (art : Bahnart) : Bool := oeffentlich art

example : aufsichtsorganeZuBestimmen .strassenbahn = true ∧ aufsichtsorganeZuBestimmen .anschlussbahn = false := by decide

/-- Was zum Aufsichtsorgan gehört. -/
inductive Organpflicht where
  /-- Abs 2 Satz 1: Eid vor der Behörde oder ermächtigten Organen des Unternehmens. -/
  | eidLeisten
  /-- Abs 2 Satz 2: bei der Überwachung mit Ausweis. -/
  | ausweisTragen
  /-- Abs 2 Satz 3: ungeeignet gewordene unverzüglich abberufen. -/
  | abberufen
  /-- Abs 2 Satz 3: die Abberufung der Behörde anzeigen. -/
  | abberufungAnzeigen
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 1 bis 3.
    * @key 10011302/p30/abs2/satz1
    * @key 10011302/p30/abs2/satz2
    * @key 10011302/p30/abs2/satz3 -/
def organpflichten (beiDerUeberwachung nichtMehrGeeignet : Bool) : List Organpflicht :=
  [.eidLeisten] ++ (if beiDerUeberwachung then [.ausweisTragen] else []) ++ (if nichtMehrGeeignet then [.abberufen, .abberufungAnzeigen] else [])

example : organpflichten true false = [.eidLeisten, .ausweisTragen] ∧ organpflichten false true = [.eidLeisten, .abberufen, .abberufungAnzeigen] ∧
    organpflichten false false = [.eidLeisten] := by decide

/-- Die Gebote, bei deren Verletzung ein Aufsichtsorgan festnehmen darf. -/
inductive Zuwiderhandlung where
  | paragraph43Abs1
  | paragraph46
  | paragraph47Abs1
  | paragraph47a
  | paragraph47b
  /-- Verordnung auf Grund des § 47c. -/
  | verordnung47c
  | sonstige
  deriving DecidableEq, Repr

/-- Ob § 30 Abs 3 die Festnahme deckt. -/
inductive Festnahme where
  | zulaessig
  /-- § 30 Abs 3 deckt sie nicht; andere Festnahmegründe sind nicht geprüft. -/
  | nichtNachAbs3
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 3 Satz 1: Festnehmen darf das Organ nur auf frischer Tat, bei den genannten Geboten, wenn die übrigen Voraussetzungen des § 35 VStG vorliegen und kein Organ des öffentlichen Sicherheitsdienstes einschreiten kann.
    * @key 10011302/p30/abs3/satz1 -/
def festnahme (z : Zuwiderhandlung) (aufFrischerTat : Bool) (uebrigeVoraussetzungen35VStG : Wertung) (sicherheitsorganKannEinschreiten : Bool) : Festnahme :=
  if z == .sonstige || !aufFrischerTat || sicherheitsorganKannEinschreiten then .nichtNachAbs3 else
  match uebrigeVoraussetzungen35VStG with
  | .ja => .zulaessig
  | .nein => .nichtNachAbs3
  | .offen => .offen

example : festnahme .paragraph46 true .ja false = .zulaessig ∧ festnahme .paragraph43Abs1 true .ja false = .zulaessig ∧
    festnahme .paragraph47Abs1 true .ja false = .zulaessig ∧ festnahme .paragraph47a true .ja false = .zulaessig ∧
    festnahme .paragraph47b true .ja false = .zulaessig ∧ festnahme .verordnung47c true .ja false = .zulaessig ∧
    festnahme .sonstige true .ja false = .nichtNachAbs3 ∧ festnahme .paragraph46 false .ja false = .nichtNachAbs3 ∧
    festnahme .paragraph46 true .ja true = .nichtNachAbs3 ∧ festnahme .paragraph46 true .nein false = .nichtNachAbs3 ∧
    festnahme .paragraph46 true .offen false = .offen := by decide

/-- § 30 Abs 3 Satz 2: Festgenommene sind, wenn der Grund nicht schon entfallen ist, so bald wie möglich dem nächsten Organ des öffentlichen Sicherheitsdienstes vorzuführen.
    * @key 10011302/p30/abs3/satz2 -/
def vorzufuehren (festgenommen grundEntfallen : Bool) : Bool := festgenommen && !grundEntfallen

example : vorzufuehren true false = true ∧ vorzufuehren true true = false ∧ vorzufuehren false false = false := by decide

/-! ## Gefährliche Stoffe (§ 30a) -/

/-- Wo und wie die Stoffe vorkommen. -/
inductive Vorgang where
  /-- Vorhandensein in einem Betrieb. -/
  | imBetrieb
  /-- Abs 2 Z 1: Beförderung mit einem Schienenfahrzeug außerhalb eines Betriebes. -/
  | befoerderungAusserhalb
  /-- Abs 2 Z 2: zeitlich begrenzte Zwischenlagerung außerhalb eines Betriebes im Zusammenhang mit der Beförderung. -/
  | zwischenlagerungAusserhalb
  /-- Abs 2 Z 3: Be-, Ent- oder Umladung außerhalb eines Betriebes in einer dafür vorgesehenen Eisenbahnanlage. -/
  | umschlagAusserhalb
  deriving DecidableEq, Repr

/-- § 30a Abs 1 und 2: Gelten die Bestimmungen der Gewerbeordnung sinngemäß? `mengeNachAnlage5`: Die in Anlage 5 GewO 1994 genannten Stoffe sind mindestens in der dort angegebenen Menge vorhanden.
    * @key 10011302/p30a/abs1/satz1
    * @key 10011302/p30a/abs2/satz1
    * @key 10011302/p30a/abs2/z1
    * @key 10011302/p30a/abs2/z2
    * @key 10011302/p30a/abs2/z3 -/
def gewerbeordnungAnwendbar (v : Vorgang) (mengeNachAnlage5 : Wertung) : Wertung :=
  match v with
  | .imBetrieb => mengeNachAnlage5
  | .befoerderungAusserhalb | .zwischenlagerungAusserhalb | .umschlagAusserhalb => .nein

example : gewerbeordnungAnwendbar .imBetrieb .ja = .ja ∧ gewerbeordnungAnwendbar .imBetrieb .offen = .offen ∧
    gewerbeordnungAnwendbar .befoerderungAusserhalb .ja = .nein ∧ gewerbeordnungAnwendbar .zwischenlagerungAusserhalb .ja = .nein ∧
    gewerbeordnungAnwendbar .umschlagAusserhalb .ja = .nein := by decide

/-- Die zuständige Stelle bei sinngemäßer Anwendung. -/
inductive Stelle where
  | sicherheitsuntersuchungsstelle
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 30a Abs 1 Z 1: In den §§ 84d Abs 5 und 84l Abs 6 und 7 GewO ist die Sicherheitsuntersuchungsstelle des Bundes zuständig, sonst die Bezirksverwaltungsbehörde.
    * @key 10011302/p30a/abs1/z1 -/
def zustaendigeStelle (inParagraph84dAbs5Oder84lAbs6Oder7 : Bool) : Stelle :=
  if inParagraph84dAbs5Oder84lAbs6Oder7 then .sicherheitsuntersuchungsstelle else .bezirksverwaltungsbehoerde

example : zustaendigeStelle true = .sicherheitsuntersuchungsstelle ∧ zustaendigeStelle false = .bezirksverwaltungsbehoerde := by decide

/-- § 30a Abs 1 Z 3: Technische Anlage ist nur eine, für die eine Baugenehmigung und Betriebsbewilligung vorliegt oder erforderlich ist (lit a) oder allein wegen § 36 Abs 1 keine Baugenehmigung nötig ist (lit b).
    * @key 10011302/p30a/abs1/z3/satz1
    * @key 10011302/p30a/abs1/z3/lita
    * @key 10011302/p30a/abs1/z3/litb -/
def technischeAnlage (genehmigtOderGenehmigungspflichtig nurWegenParagraph36Frei : Bool) : Bool :=
  genehmigtOderGenehmigungspflichtig || nurWegenParagraph36Frei

example : technischeAnlage true false = true ∧ technischeAnlage false true = true ∧ technischeAnlage false false = false := by decide

end AustrianLawLean.EisbG.Einstellung
