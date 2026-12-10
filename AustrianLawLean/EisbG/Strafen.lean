import AustrianLawLean.EisbG.Genehmigung

/-!
# Strafbestimmungen des EisbG (§§ 225, 226, 227, 231 EisbG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Eisenbahngesetz 1957 (EisbG), Gesetzesnummer 10011302: § 225 (`NOR40228572`), § 226
(`NOR40228573`), § 227 (`NOR40228574`), § 231 (`NOR40228576`). Eine künftige Fassung dieser Bestimmungen (Kundmachung nach dem 9. Dezember 2026,
Inkrafttreten ab 1. Jänner 2027) hat das RIS am 10. Dezember 2026 nicht ausgewiesen (Abfrage mit Fassungsdatum 1. Juni 2027: dieselben Dokumentnummern für
§§ 225, 226, 227 und 231).

Zitate:
* **§ 225 Abs 1 EisbG:** „Wer den Bestimmungen der §§ 42, 43, 46 bis 47b oder den auf Grund der §§ 47c und 49 durch Verordnung erlassenen Vorschriften
  zuwiderhandelt, begeht, sofern im folgenden nichts anderes bestimmt ist, eine Verwaltungsübertretung und ist hiefür von der Bezirksverwaltungsbehörde
  mit einer Geldstrafe bis zu 726 Euro zu bestrafen.“
* **§ 225 Abs 2 EisbG** (Einleitung und Z 1): „Eine Verwaltungsübertretung begeht und ist hiefür von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu
  2 180 Euro zu bestrafen, wer 1. entgegen § 21a das Verhalten einschließlich der Ausbildung von Eisenbahnbediensteten nicht durch allgemeine Anordnungen regelt,
  […]“
* **§ 225 Abs 3 EisbG:** „Zuwiderhandlungen gegen die auf Grund dieses Bundesgesetzes erlassenen Vorschriften über das Verhalten bei Annäherung an schienengleiche
  Eisenbahnübergänge und bei Übersetzung solcher Übergänge sowie über die Beachtung der den schienengleichen Eisenbahnübergang sichernden Verkehrszeichen sind
  mit einer Geldstrafe bis zu 726 Euro zu bestrafen. Ist eine Person bereits einmal wegen einer derartigen Zuwiderhandlung bestraft worden, so kann an Stelle der
  Geldstrafe eine Freiheitsstrafe bis zu zwei Wochen verhängt werden; ist eine solche Person bereits zweimal bestraft worden, so können die Geldstrafe und die
  Freiheitsstrafe auch nebeneinander verhängt werden. Die Verhängung einer Freiheitsstrafe ist in diesen Fällen aber nur zulässig, wenn es ihrer bedarf, um die
  betreffende Person von weiteren Verwaltungsübertretungen der gleichen Art abzuhalten.“
* **§ 225 Abs 4 EisbG:** „Zuwiderhandlungen gegen Vorschriften gemäß Abs. 3, die sich ausschließlich auf im Verlaufe von Straßen mit öffentlichem Verkehr (§ 1 Abs. 1 der
  Straßenverkehrsordnung 1960, BGBl. Nr. 159) angelegte schienengleiche Bahnübergänge beziehen, sind im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich
  Sicherheitsbehörde erster Instanz ist, von der Landespolizeidirektion zu bestrafen.“
* **§ 225 Abs 5 EisbG:** „Eine Verwaltungsübertretung liegt nicht vor: 1. wenn durch die Tat Sachschaden an Sicherungseinrichtungen oder Verkehrszeichen an schienengleichen
  Bahnübergängen entstanden ist, sofern die nächste Bahndienststelle oder die nächste Polizeidienststelle hievon ohne unnötigen Aufschub und unter Bekanntgabe der Identität
  der Beteiligten verständigt wurde; 2. wenn die Tat den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“
* **§ 225 Abs 6 EisbG** (Schlusssätze): „50 vH der Strafgelder aus jenen Verwaltungsübertretungen, die von Organen der Bundespolizei wahrgenommen werden, fließen der
  Gebietskörperschaft zu, die den Aufwand für diese Organe zu tragen hat. 20 vH der Strafgelder aus Verwaltungsübertretungen gemäß Abs. 3, die durch eingerichtete
  bildverarbeitende technische Einrichtungen (§ 50) festgestellt worden sind, fließen dem Eisenbahnunternehmen zu.“
* **§ 226 EisbG** (Einleitung und Z 1, 5, 9, 10): „Eine Verwaltungsübertretung begeht und ist hiefür von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7 000 Euro zu
  bestrafen, wer 1. eine öffentliche Eisenbahn ohne die erforderliche Konzession oder eine nicht-öffentliche Eisenbahn ohne die erforderliche Genehmigung baut oder betreibt, […]
  5. entgegen § 21 keinen Betriebsleiter oder nicht zumindest einen Stellvertreter für den Betriebsleiter bestellt, […] 9. eine Eisenbahnanlage oder eine nicht ortsfeste
  eisenbahnsicherungstechnische Einrichtung ohne die hiefür erforderliche eisenbahnrechtliche Baugenehmigung baut oder verändert, 10. eine Eisenbahnanlage oder eine nicht
  ortsfeste eisenbahnsicherungstechnische Einrichtung ohne die hiefür erforderliche Betriebsbewilligung in Betrieb nimmt, […]“
* **§ 227 EisbG** (Einleitung des Abs 1 und des Abs 2): „(1) Eine Verwaltungsübertretung begeht und ist von der Schienen-Control Kommission mit einer Geldstrafe bis zu 7 000 Euro zu
  bestrafen, wer […] (2) Eine Verwaltungsübertretung begeht und ist von der Schienen-Control Kommission mit einer Geldstrafe bis zu 36 000 Euro zu bestrafen, wer […]“
* **§ 231 EisbG** (Einleitung und Z 1): „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2 180 Euro zu bestrafen, wer 1. der
  Bestimmung des § 21b zuwiderhandelt, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EisenbahnG 1957 §225" --gericht Vwgh --text` (1 Treffer) und `"EisbKrV 2012 §99"` (3 Treffer, siehe `EisbG.Verhalten`).
* **VwGH Ra 2022/03/0229** (ECLI:AT:VWGH:2023:RA2022030229.L01, zu § 225 Abs 3 EisenbahnG 1957), im Wortlaut: „Das VwG hätte daher für den Fall, dass - abhängig von der noch festzustellenden
  Art der Sicherung der Eisenbahnkreuzung - die Entfernung des Fahrzeuges des Beschuldigten von der Eisenbahnkreuzung und die Geschwindigkeit des Fahrzeuges für die Frage, ob eine strafbare
  Übertretung des Anhaltegebotes vorlag, von Amts wegen entsprechende Feststellungen zu treffen gehabt“. Ob das Anhalten noch möglich war, ist Tatfrage; das Modell wertet sie nur in `EisbG.Verhalten.gebotNachRechtsprechung` (der Wortlautfassung `EisbG.Verhalten.gebot` ist sie bei Rotlicht gleichgültig).
* **VwGH Ra 2018/03/0098** (ECLI:AT:VWGH:2018:RA2018030098.L02, zur Fassung des § 162 Abs 3 EisenbahnG 1957 vor der Neufassung der Strafbestimmungen), im Wortlaut: „Hat der Lenker eines
  Kraftfahrzeuges an einer durch Lichtzeichen mit Schranken gesicherten Eisenbahnkreuzung trotz rot blinkenden Lichts nicht angehalten, liegt schon die erste Voraussetzung für die Anwendung des
  § 45 Abs. 1 Z 4 VStG, nämlich eine geringe Bedeutung des strafrechtlich geschützten Rechtsgutes nicht vor.“ Das Modell kennt das Absehen von der Strafe nach § 45 VStG nicht (siehe `VStG.Strafverfahren`).

## Befunde

* **Wer ein Haltegebot an der Kreuzung missachtet (Rot, geschlossene Schranke), riskiert bis zu 726 Euro (`rahmen_abs3`):** Ob eine Zuwiderhandlung vorliegt, hängt auch davon ab, ob Anhalten noch möglich war
  (Ra 2022/03/0229, `EisbG.Verhalten.gebotNachRechtsprechung`). Die Geldstrafe für Zuwiderhandlungen gegen die Verhaltensvorschriften an Eisenbahnübergängen
  (§ 225 Abs 3) beträgt höchstens 726 Euro, unabhängig davon, wie oft jemand schon bestraft wurde (`geldstrafe_immer_726`); der Geldstrafenrahmen wächst bei Wiederholung nicht, wohl aber kann nach
  einer Vorstrafe an ihrer Stelle eine Freiheitsstrafe bis zu zwei Wochen (14 Tage, Annahme 7) verhängt werden, nach zwei Vorstrafen auch daneben (`freiheitsstrafe_nur_mit_vorstrafe_und_bedarf`).
* **Der Sachschaden an einer Schranke ist nicht strafbar, wenn gemeldet wird (`strafbarkeit_regel`):** Wer an einem Bahnübergang eine Sicherungseinrichtung beschädigt und die Bahndienststelle oder Polizei ohne unnötigen
  Aufschub unter Bekanntgabe der Identität verständigt, begeht nach § 225 Abs 5 Z 1 keine Verwaltungsübertretung; ohne Meldung bleibt die Strafbarkeit. Die Z 1 betrifft den Sachschaden als Folge der Tat,
  nicht die Zuwiderhandlung selbst; ob schon die Zuwiderhandlung straflos bleibt, wenn sie einen Sachschaden an der Einrichtung verursacht, ist Wortlautfrage (Lesart: der Sachschaden entlastet, wenn gemeldet wird).
* **Strafgelder: 50 vH der Gebietskörperschaft, 20 vH dem Eisenbahnunternehmen (`verteilung_regel`):** Bei Feststellung durch Organe der Bundespolizei fließen 50 vH der Gebietskörperschaft zu, die deren Aufwand trägt; bei Feststellung durch
  eine bildverarbeitende technische Einrichtung 20 vH dem Eisenbahnunternehmen; ein Strafgeld von 726 Euro: 363 Euro und 145,20 Euro; es geht nie mehr als der Betrag hinaus (`verteilung_hoechstens_betrag`).
* **Das Bauen ohne Genehmigung kostet bis zu 7 000 Euro, die Hochstrafen sind gestaffelt (`hoechststrafe_staffel`):** 726 Euro (Verhalten, Bauverbot, Betreten), 2 180 Euro (Organisationspflichten, Triebfahrzeugführer), 7 000 Euro (Bau, Betrieb, Betriebsleiter), 36 000 Euro
  (Schienen-Control Kommission, Abs 2). Für bundeseigene Bahnen entfällt die Konzession und damit § 226 Z 1 (`ohne_konzession_regel`).

**Annahmen:** (1) Beträge in ganzen Cent. (2) „Bereits einmal bestraft“ ist die Zahl der Vorstrafen wegen einer derartigen Zuwiderhandlung (Tilgung, Verjährung und Rechtskraft sind nicht modelliert). (3) Ob eine Freiheitsstrafe „ihrer bedarf“ (Spezialprävention),
ist Parameter. (4) Treffen die Z 1 und Z 2 des § 225 Abs 5 zugleich zu, nennt das Modell die Z 2 (Vorrang der Gerichte). (5) Die Verteilung der Strafgelder rundet jeden Anteil ab; das Gesetz regelt die Rundung nicht. (6) Das Zusammentreffen von Bundespolizei-Feststellung und bildverarbeitender
Einrichtung ist nicht modelliert (`Feststellung` ist ausschließend). (7) „Zwei Wochen“ rechnet das Modell als 14 Tage; das Gesetz sagt es nicht (Lesart).

## Nicht modelliert

* Die weiteren Tatbestände der §§ 225 Abs 2 Z 2 bis 6, 226 Z 2 bis 4, 6 bis 8, 11 bis 14, 227 Abs 1 und 2 im Einzelnen, §§ 228 bis 230, 232, die Verwalterbestellung (§ 233) und die Straflosigkeit nach § 225 Abs 5 Z 2 im Einzelnen (Zuständigkeit der Gerichte).
* Das Verwaltungsstrafverfahren selbst (VStG): Verjährung, Strafbemessung (§ 19 VStG), Ersatzfreiheitsstrafe (§ 16 VStG), Organstrafverfügung (§ 50 VStG, § 225 Abs 6 Z 3), Anonymverfügung und das Absehen von der Strafe (§ 45 Abs 1 Z 4 VStG).
* Die Mitwirkung der Organe der Bundespolizei (§ 225 Abs 6), die Fassung vor dem Bundesgesetz BGBl. I Nr. 143/2020 und Übergangsrecht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbG.Strafen

open EisbG.Genehmigung (Bahnart Erlaubnis Vorhaben Pflicht erforderlich baugenehmigung betriebsbewilligungErforderlich)

/-! ## Strafrahmen (§§ 225, 226, 227, 231) -/

/-- Die Tatbestände der Strafbestimmungen, soweit das Modell sie kennt. -/
inductive Delikt where
  /-- § 225 Abs 1: Zuwiderhandlung gegen §§ 42, 43 (Bauverbot, Gefährdungsbereich), §§ 46 bis 47b (Verhalten und Betreten von Eisenbahnanlagen) und Verordnungen nach §§ 47c, 49; die Verhaltensvorschriften für Eisenbahnübergänge nach § 49 Abs 3 fallen unter Abs 3 (`verhaltenAmEisenbahnuebergang`, „sofern im folgenden nichts anderes bestimmt ist“). -/
  | anrainerUndAnlagen
  /-- § 225 Abs 3: Zuwiderhandlung gegen die Vorschriften über das Verhalten bei Annäherung an und beim Übersetzen von schienengleichen Eisenbahnübergängen und über die Beachtung der
      sichernden Verkehrszeichen (zum Beispiel Rotlicht, geschlossene Schranken, `EisbG.Verhalten`). -/
  | verhaltenAmEisenbahnuebergang
  /-- § 225 Abs 2: Organisationspflichten (allgemeine Anordnungen, Tarife, Auskünfte, Verordnungen nach § 19 Abs 4 und 5). -/
  | organisationspflichten
  /-- § 226 Z 1: Bau oder Betrieb ohne erforderliche Konzession oder Genehmigung. -/
  | ohneKonzessionOderGenehmigung
  /-- § 226 Z 5: Keinen Betriebsleiter oder keinen Stellvertreter bestellt. -/
  | keinBetriebsleiter
  /-- § 226 Z 9: Bau oder Veränderung ohne Baugenehmigung. -/
  | ohneBaugenehmigung
  /-- § 226 Z 10: Inbetriebnahme ohne Betriebsbewilligung. -/
  | ohneBetriebsbewilligung
  /-- § 231: Verstoß gegen § 21b und Führen eines Triebfahrzeugs ohne Bescheinigung. -/
  | triebfahrzeugfuehrung
  /-- § 227 Abs 1: Tatbestände mit Zuständigkeit der Schienen-Control Kommission. -/
  | schienenControlAbs1
  /-- § 227 Abs 2: Tatbestände mit höherem Rahmen (Verhinderung des Zugangs trotz Vertrag oder Bescheid). -/
  | schienenControlAbs2
  deriving DecidableEq, Repr

/-- Die Höchststrafe in Cent: § 225 Abs 1 und 3: 726 Euro; § 225 Abs 2 und § 231: 2 180 Euro; § 226 und § 227 Abs 1: 7 000 Euro; § 227 Abs 2: 36 000 Euro. -/
def hoechststrafeCent : Delikt → Nat
  | .anrainerUndAnlagen => 72600
  | .verhaltenAmEisenbahnuebergang => 72600
  | .organisationspflichten => 218000
  | .ohneKonzessionOderGenehmigung => 700000
  | .keinBetriebsleiter => 700000
  | .ohneBaugenehmigung => 700000
  | .ohneBetriebsbewilligung => 700000
  | .triebfahrzeugfuehrung => 218000
  | .schienenControlAbs1 => 700000
  | .schienenControlAbs2 => 3600000

/-- Die Behörde, die bestraft. -/
inductive Behoerde where
  /-- Die Bezirksverwaltungsbehörde (§ 225 Abs 1 bis 3, §§ 226, 231). -/
  | bezirksverwaltungsbehoerde
  /-- Die Landespolizeidirektion (§ 225 Abs 4). -/
  | landespolizeidirektion
  /-- Die Schienen-Control Kommission (§ 227). -/
  | schienenControlKommission
  deriving DecidableEq, Repr

/-- Wer bestraft? Die Landespolizeidirektion bestraft Zuwiderhandlungen nach § 225 Abs 3, die sich ausschließlich auf Bahnübergänge im Verlauf von Straßen mit öffentlichem Verkehr beziehen, im Gebiet einer
    Gemeinde, für das sie zugleich Sicherheitsbehörde erster Instanz ist (Abs 4). -/
def behoerde (d : Delikt) (nurBahnuebergaengeImStrassenverlauf lpdZugleichSicherheitsbehoerde : Bool) : Behoerde :=
  match d with
  | .schienenControlAbs1 => .schienenControlKommission
  | .schienenControlAbs2 => .schienenControlKommission
  | .verhaltenAmEisenbahnuebergang =>
    if nurBahnuebergaengeImStrassenverlauf && lpdZugleichSicherheitsbehoerde then .landespolizeidirektion else .bezirksverwaltungsbehoerde
  | _ => .bezirksverwaltungsbehoerde

/-- Befund: Die Hochstrafen sind gestaffelt: 726 Euro ≤ 2 180 Euro ≤ 7 000 Euro ≤ 36 000 Euro. Der Satz entfaltet die Tabelle `hoechststrafeCent` (*ausgewiesen*). -/
theorem hoechststrafe_staffel :
    hoechststrafeCent .anrainerUndAnlagen ≤ hoechststrafeCent .organisationspflichten ∧
    hoechststrafeCent .organisationspflichten ≤ hoechststrafeCent .ohneBaugenehmigung ∧
    hoechststrafeCent .ohneBaugenehmigung ≤ hoechststrafeCent .schienenControlAbs2 := by decide

/-- Grenzfälle: Eine Geldstrafe von 726 Euro für das Verhalten am Eisenbahnübergang liegt im Rahmen, 726,01 Euro nicht; ebenso 7 000 und 7 000,01 Euro beim Bau ohne Baugenehmigung. -/
def imRahmen (d : Delikt) (geldstrafeCent : Nat) : Bool := decide (geldstrafeCent ≤ hoechststrafeCent d)

theorem rahmen_grenze :
    imRahmen .verhaltenAmEisenbahnuebergang 72600 = true ∧ imRahmen .verhaltenAmEisenbahnuebergang 72601 = false ∧
    imRahmen .ohneBaugenehmigung 700000 = true ∧ imRahmen .ohneBaugenehmigung 700001 = false ∧
    imRahmen .triebfahrzeugfuehrung 218000 = true ∧ imRahmen .triebfahrzeugfuehrung 218001 = false ∧
    imRahmen .schienenControlAbs2 3600000 = true ∧ imRahmen .schienenControlAbs2 3600001 = false := by decide

/-- Beispiele (alle Ausgänge von `behoerde`). -/
example :
    behoerde .verhaltenAmEisenbahnuebergang true true = .landespolizeidirektion ∧
    behoerde .verhaltenAmEisenbahnuebergang true false = .bezirksverwaltungsbehoerde ∧
    behoerde .verhaltenAmEisenbahnuebergang false true = .bezirksverwaltungsbehoerde ∧
    behoerde .anrainerUndAnlagen true true = .bezirksverwaltungsbehoerde ∧
    behoerde .schienenControlAbs1 false false = .schienenControlKommission := by decide

/-! ## Wiederholung beim Verhalten am Eisenbahnübergang (§ 225 Abs 3) -/

/-- Was für diese Tat verhängt werden kann. -/
inductive Strafart where
  /-- Nur eine Geldstrafe (keine Vorstrafe oder keine Notwendigkeit der Freiheitsstrafe). -/
  | nurGeldstrafe
  /-- Nach einer Vorstrafe: an Stelle der Geldstrafe kann eine Freiheitsstrafe verhängt werden. -/
  | geldstrafeOderFreiheitsstrafe
  /-- Nach zwei Vorstrafen: Geld- und Freiheitsstrafe können nebeneinander verhängt werden. -/
  | geldUndFreiheitsstrafe
  deriving DecidableEq, Repr

/-- Der Rahmen nach § 225 Abs 3. -/
structure Rahmen where
  /-- Höchstbetrag der Geldstrafe in Cent. -/
  geldBisCent : Nat
  /-- Welche Strafarten möglich sind. -/
  art : Strafart
  /-- Höchstdauer der Freiheitsstrafe in Tagen (null, wenn keine möglich). -/
  freiheitsstrafeBisTage : Nat
  deriving DecidableEq, Repr

/-- § 225 Abs 3: `vorstrafen` ist die Zahl der Bestrafungen wegen einer derartigen Zuwiderhandlung; `bedarf` heißt, dass die Freiheitsstrafe nötig ist, um die Person von weiteren Übertretungen abzuhalten. -/
def rahmenAbs3 (vorstrafen : Nat) (bedarf : Bool) : Rahmen :=
  if bedarf && decide (2 ≤ vorstrafen) then ⟨72600, .geldUndFreiheitsstrafe, 14⟩
  else if bedarf && decide (vorstrafen = 1) then ⟨72600, .geldstrafeOderFreiheitsstrafe, 14⟩
  else ⟨72600, .nurGeldstrafe, 0⟩

/-- Befund (§ 225 Abs 3): Die Geldstrafe beträgt immer höchstens 726 Euro, auch nach Vorstrafen. -/
theorem geldstrafe_immer_726 (v : Nat) (b : Bool) : (rahmenAbs3 v b).geldBisCent = 72600 := by
  unfold rahmenAbs3
  split <;> try rfl
  split <;> rfl

/-- Befund (§ 225 Abs 3 Satz 3): Eine Freiheitsstrafe ist nur nach mindestens einer Vorstrafe und nur, wenn es ihrer bedarf, möglich. -/
theorem freiheitsstrafe_nur_mit_vorstrafe_und_bedarf (v : Nat) (b : Bool) :
    (rahmenAbs3 v b).art ≠ .nurGeldstrafe → 1 ≤ v ∧ b = true := by
  unfold rahmenAbs3
  cases b
  · simp
  · by_cases h2 : 2 ≤ v
    · exact fun _ => ⟨by omega, rfl⟩
    · by_cases h1 : v = 1
      · exact fun _ => ⟨by omega, rfl⟩
      · simp [h1, h2]

/-- Beispiele (alle Ausgänge): keine Vorstrafe: nur Geldstrafe; eine: Geld- oder Freiheitsstrafe bis 14 Tage; zwei: beides; ohne Bedarf immer nur Geldstrafe. -/
theorem rahmen_abs3 :
    rahmenAbs3 0 true = ⟨72600, .nurGeldstrafe, 0⟩ ∧ rahmenAbs3 1 true = ⟨72600, .geldstrafeOderFreiheitsstrafe, 14⟩ ∧
    rahmenAbs3 2 true = ⟨72600, .geldUndFreiheitsstrafe, 14⟩ ∧ rahmenAbs3 5 true = ⟨72600, .geldUndFreiheitsstrafe, 14⟩ ∧
    rahmenAbs3 1 false = ⟨72600, .nurGeldstrafe, 0⟩ ∧ rahmenAbs3 2 false = ⟨72600, .nurGeldstrafe, 0⟩ := by decide

/-! ## Keine Verwaltungsübertretung (§ 225 Abs 5) -/

/-- Ob eine Verwaltungsübertretung vorliegt. -/
inductive Strafbarkeit where
  /-- Keiner der Ausschlussgründe des Abs 5 liegt vor. -/
  | strafbar
  /-- Abs 5 Z 1: Sachschaden an Sicherungseinrichtungen oder Verkehrszeichen und rechtzeitige Verständigung. -/
  | keineUebertretungSachschadenVerstaendigt
  /-- Abs 5 Z 2: Die Tat ist eine gerichtlich strafbare Handlung. -/
  | keineUebertretungGerichtlichStrafbar
  deriving DecidableEq, Repr

/-- § 225 Abs 5: Der Vorrang der Gerichte (Z 2) geht in der Ausgabe vor (Annahme 4). -/
def strafbarkeit (sachschadenAnSicherungseinrichtung verstaendigtOhneAufschubMitIdentitaet gerichtlichStrafbar : Bool) : Strafbarkeit :=
  if gerichtlichStrafbar then .keineUebertretungGerichtlichStrafbar
  else if sachschadenAnSicherungseinrichtung && verstaendigtOhneAufschubMitIdentitaet then .keineUebertretungSachschadenVerstaendigt
  else .strafbar

/-- Beispiele (alle Ausgänge): Sachschaden ohne Verständigung bleibt strafbar, mit Verständigung nicht; die gerichtlich strafbare Tat ist keine Verwaltungsübertretung. -/
theorem strafbarkeit_regel :
    strafbarkeit true false false = .strafbar ∧ strafbarkeit true true false = .keineUebertretungSachschadenVerstaendigt ∧
    strafbarkeit false true false = .strafbar ∧ strafbarkeit false false true = .keineUebertretungGerichtlichStrafbar ∧
    strafbarkeit true true true = .keineUebertretungGerichtlichStrafbar := by decide

/-! ## Verteilung der Strafgelder (§ 225 Abs 6) -/

/-- Wie die Übertretung festgestellt wurde. -/
inductive Feststellung where
  /-- Von Organen der Bundespolizei wahrgenommen: 50 vH an die Gebietskörperschaft, die deren Aufwand trägt. -/
  | bundespolizei
  /-- Von einer bildverarbeitenden technischen Einrichtung nach § 50 festgestellt (Übertretung nach Abs 3): 20 vH an das Eisenbahnunternehmen. -/
  | bildverarbeitendeEinrichtung
  /-- Auf andere Weise festgestellt: § 225 Abs 6 verteilt nichts. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Verteilung eines Strafgeldes in Cent. -/
structure Verteilung where
  /-- Anteil der Gebietskörperschaft, die den Aufwand der Bundespolizeiorgane trägt. -/
  gebietskoerperschaft : Nat
  /-- Anteil des Eisenbahnunternehmens. -/
  eisenbahnunternehmen : Nat
  deriving DecidableEq, Repr

/-- § 225 Abs 6: 50 vH bei Feststellung durch die Bundespolizei, 20 vH bei Feststellung durch eine bildverarbeitende Einrichtung (jeder Anteil abgerundet, Annahme 5). -/
def verteilung (strafgeldCent : Nat) : Feststellung → Verteilung
  | .bundespolizei => ⟨strafgeldCent * 50 / 100, 0⟩
  | .bildverarbeitendeEinrichtung => ⟨0, strafgeldCent * 20 / 100⟩
  | .sonstige => ⟨0, 0⟩

/-- Befund: Die Anteile übersteigen das Strafgeld nie. -/
theorem verteilung_hoechstens_betrag (k : Nat) (f : Feststellung) :
    (verteilung k f).gebietskoerperschaft + (verteilung k f).eisenbahnunternehmen ≤ k := by
  cases f <;> simp [verteilung] <;> omega

/-- Beispiele: Strafgeld 726 Euro: 363 Euro an die Gebietskörperschaft, 145,20 Euro an das Eisenbahnunternehmen; 1 Cent ergibt nichts. -/
theorem verteilung_regel :
    verteilung 72600 .bundespolizei = ⟨36300, 0⟩ ∧ verteilung 72600 .bildverarbeitendeEinrichtung = ⟨0, 14520⟩ ∧
    verteilung 72600 .sonstige = ⟨0, 0⟩ ∧ verteilung 1 .bundespolizei = ⟨0, 0⟩ ∧ verteilung 5 .bildverarbeitendeEinrichtung = ⟨0, 1⟩ := by decide

/-! ## Bau und Betrieb ohne Berechtigung (§ 226 Z 1, 9, 10) -/

/-- § 226 Z 1: Verwaltungsübertretung, wer die Eisenbahn ohne die erforderliche Konzession (öffentliche Bahn) oder Genehmigung (nicht-öffentliche Bahn) baut oder betreibt.
    Die Verkehrsgenehmigung (Z 2) ist nicht Gegenstand. -/
def uebertretungOhneKonzession (art : Bahnart) (bundeseigen hatBerechtigung : Bool) : Bool :=
  (match erforderlich art bundeseigen true .bauUndBetrieb with
   | .konzession => true
   | .genehmigungNichtOeffentlich => true
   | _ => false) && !hatBerechtigung

/-- § 226 Z 9: Bau oder Veränderung ohne die erforderliche Baugenehmigung (Erforderlichkeit nach `EisbG.Genehmigung.baugenehmigung`). -/
def uebertretungOhneBaugenehmigung (v : Vorhaben) (baugenehmigungVorhanden : Bool) : Bool :=
  decide (baugenehmigung v = .erforderlich) && !baugenehmigungVorhanden

/-- § 226 Z 10: Inbetriebnahme ohne die erforderliche Betriebsbewilligung (Erforderlichkeit nach § 34 Abs 1). -/
def uebertretungOhneBetriebsbewilligung (baugenehmigungErteilt betriebsbewilligungVorhanden : Bool) : Bool :=
  betriebsbewilligungErforderlich baugenehmigungErteilt && !betriebsbewilligungVorhanden

/-- Befund (§ 226 Z 1 mit § 14 Abs 2): Für eine bundeseigene Haupt- oder Nebenbahn gilt § 226 Z 1 nicht, weil die Konzession nicht erforderlich ist; für eine private Hauptbahn ohne Konzession schon.
    Eine Anschlussbahn ohne Genehmigung ist strafbar. -/
theorem ohne_konzession_regel :
    uebertretungOhneKonzession .hauptbahn true false = false ∧ uebertretungOhneKonzession .hauptbahn false false = true ∧
    uebertretungOhneKonzession .hauptbahn false true = false ∧ uebertretungOhneKonzession .anschlussbahn false false = true ∧
    uebertretungOhneKonzession .strassenbahn true false = true := by decide

/-- Beispiele (beide Ausgänge): Ein Vorhaben, das nach § 36 frei ist, braucht keine Baugenehmigung und ist ohne sie keine Übertretung; sonst ja. Ohne Betriebsbewilligung nur dann, wenn eine Baugenehmigung erteilt wurde. -/
example :
    uebertretungOhneBaugenehmigung ⟨.bauten, false, true, false⟩ false = false ∧
    uebertretungOhneBaugenehmigung ⟨.bauten, true, true, false⟩ false = true ∧
    uebertretungOhneBaugenehmigung ⟨.bauten, true, true, false⟩ true = false ∧
    uebertretungOhneBetriebsbewilligung true false = true ∧ uebertretungOhneBetriebsbewilligung true true = false ∧
    uebertretungOhneBetriebsbewilligung false false = false := by decide

end AustrianLawLean.EisbG.Strafen
