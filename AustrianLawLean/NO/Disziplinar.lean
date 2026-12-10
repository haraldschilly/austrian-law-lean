import AustrianLawLean.Grundlagen.Datum

/-!
# Notare: Standespflichtverletzung, Disziplinarvergehen, Strafen und Verjährung (§§ 155, 156, 158, 160 NO)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Notariatsordnung (NO) § 155 (`NOR40015834`), § 156 (`NOR40021904`), § 158 (`NOR40263761`), § 160 (`NOR40154379`).
Keiner der vier Paragraphen hat eine kundgemachte spätere Fassung (abgefragt mit `--datum 2029-06-01`: dieselben Dokumentnummern). Das Disziplinarrecht der Rechtsanwälte steht im
Disziplinarstatut (DSt), nicht in der RAO, und gehört nicht zu diesem Paket; das der Wirtschaftstreuhänder steht in `WTBG.Disziplinar`.

Zitate:
* **§ 155 Abs 1 NO:** „Ein Notar oder Notariatskandidat, 1. der schuldhaft eine ihm in diesem Gesetz oder in einer anderen Rechtsvorschrift für die Ausübung seines Berufes auferlegte Pflicht verletzt (Berufspflichtverletzung) oder 2. dessen schuldhaftes Verhalten geeignet ist, die Ehre oder Würde seines Standes zu beeinträchtigen, begeht eine Standespflichtverletzung.“
* **§ 155 Abs 2 NO:** „Standespflichtverletzungen sind entweder Disziplinarvergehen, die vom Oberlandesgericht als Disziplinargericht nach Anhörung des Oberstaatsanwalts mit Disziplinarstrafe zu ahnden sind, oder Ordnungswidrigkeiten, die von der Notariatskammer mit Ordnungsstrafe zu ahnden sind.“
* **§ 155 Abs 3 NO (Satz 1):** „Ergibt sich, daß das Verschulden des Notars oder Notariatskandidaten geringfügig ist und die Standespflichtverletzung keine oder nur unbedeutende Folgen nach sich gezogen hat, so ist von der Einleitung oder Fortsetzung des Verfahrens und vom Ausspruch einer Strafe abzusehen.“
* **§ 156 Abs 1 NO:** „Standespflichtverletzungen sind Disziplinarvergehen, wenn 1. die Standespflichtverletzung eine von Amts wegen zu verfolgende, mit Vorsatz begangene gerichtlich strafbare Handlung in sich schließt, 2. vorsätzlich eine Berufspflicht verletzt wird, es sei denn, daß die Verletzung keinen oder nur einen unbedeutenden Schaden nach sich zu ziehen geeignet ist, 3. fahrlässig eine oder mehrere Berufspflichten verletzt werden und die Verletzung geeignet ist, bei einem oder mehreren anderen einen 3 600 Euro übersteigenden Schaden herbeizuführen, oder 4. der Notar oder Notariatskandidat wegen einer oder mehrerer Standespflichtverletzungen schon einmal mit einer Suspension, einer Entziehung der Substitutionsberechtigung oder einer 3 600 Euro übersteigenden Geldbuße oder schon zweimal mit Geldbußen bestraft worden ist; eine frühere Bestrafung bleibt außer Betracht, wenn bei einer Geldbuße mehr als drei Jahre, bei einer Suspension oder Entziehung der Substitutionsberechtigung mehr als fünf Jahre seit Eintritt der Rechtskraft bis zur folgenden Standespflichtverletzung vergangen sind.“
* **§ 156 Abs 2 NO:** „In allen anderen Fällen sind Standespflichtverletzungen Ordnungswidrigkeiten.“
* **§ 158 Abs 1 NO:** „Disziplinarvergehen sind mit einer der folgenden Disziplinarstrafen zu ahnden: 1. schriftlicher Verweis, 2. Geldbuße bis 50 000 Euro; handelt es sich um einen schwerwiegenden, wiederholten oder systematischen Verstoß gegen die Bestimmungen der Notariatsordnung, die der Verhinderung oder Bekämpfung der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) oder der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung dienen, Geldbuße bis 1 000 000 Euro, 3. Suspension vom Amt in der Dauer von höchstens einem Jahr, 4. Entsetzung vom Amt.“
* **§ 158 Abs 3 NO:** „Gegen Notariatskandidaten können außer den im Abs. 1 Z 1 und 2 bezeichneten Disziplinarstrafen nur die Strafe der Entziehung der Substitutionsberechtigung bis zur Dauer eines Jahres und die Strafe der Streichung aus dem Verzeichnis der Notariatskandidaten verhängt werden.“
* **§ 158 Abs 5 NO:** „Ordnungswidrigkeiten sind mit einer der folgenden Ordnungsstrafen zu ahnden: 1. Mahnung an die Pflichten des Standes, 2. schriftliche Rüge, 3. schriftliche Rüge in Verbindung mit einer Geldbuße bis 10 000 Euro.“
* **§ 160 Abs 1 NO:** „Durch Verjährung wird die Verfolgung eines Notars oder Notariatskandidaten wegen einer Standespflichtverletzung ausgeschlossen, wenn gegen ihn nicht 1. innerhalb eines Jahres ab Kenntnis von dem einer Ordnungswidrigkeit zugrunde liegenden Sachverhalt durch die Notariatskammer diese ein Verfahren eingeleitet (§ 161 Abs. 2) hat, es sei denn, daß bis dahin das Disziplinargericht damit befaßt worden ist, oder 2. innerhalb von fünf Jahren nach der Beendigung des pflichtwidrigen Verhaltens von der Notariatskammer oder vom Disziplinargericht ein Verfahren eingeleitet (§ 161 Abs. 2) oder ein rechtskräftig beendetes Verfahren zu seinem Nachteil wieder aufgenommen worden ist, oder 3. innerhalb von zehn Jahren nach der Beendigung des pflichtwidrigen Verhaltens ein verurteilender Beschluss der Notariatskammer oder ein Disziplinarerkenntnis des Disziplinargerichts gefällt worden ist.“
* **§ 160 Abs 2 NO:** „Disziplinarvergehen, die zugleich auch als gerichtlich strafbare Handlungen, die nur vorsätzlich begangen werden können und mit mehr als einjähriger Freiheitsstrafe bedroht sind, zu verfolgen sind, verjähren nicht.“
* **§ 160 Abs 4 NO:** „Ist der der Standespflichtverletzung zugrunde liegende Sachverhalt Gegenstand eines Strafverfahrens nach der StPO, so wird der Lauf der im Abs. 1 angeführten Fristen gemäß § 58 Abs. 3 Z 2 StGB gehemmt. Ist er Gegenstand eines Verwaltungsstrafverfahrens oder eines Disziplinarstrafverfahrens bei der Notariatskammer oder beim Disziplinargericht, so wird der Lauf der im Abs. 1 angeführten Fristen mit Beginn der Vorerhebungen für die Dauer des jeweiligen Verfahrens gehemmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NO §156" --gericht Justiz --text` (6 Treffer gelesen) und `"NO §160"` (1 Treffer, betrifft die Gerichtseigenschaft des Disziplinarsenats, für das Modell ohne Bedeutung).
* **OGH RS0070901 (Ds 32/94; Ds 31/08):** „Ein Notar, der schuldhaft eine Berufspflicht verletzt, begeht eine Standespflichtverletzung (§ 155 Abs 1 Z 1 NO). Ein vom Disziplinargericht zu ahndendes Disziplinarvergehen liegt aber nur dann vor, wenn die Berufspflicht vorsätzlich verletzt wurde, es sei denn, dass die Verletzung keinen oder nur einen unbedeutenden Schaden nach sich zu ziehen geeignet ist (§ 156 Abs 1 Z 2 NO). Unter dem Begriff ‚Schaden‘ ist (anders als im Fall der ‚unbedeutenden Folgen‘ im § 155 Abs 3 NO) nur ein (materieller) Vermögensschaden zu verstehen“.
* **OGH RS0070930 (Ds 31/91; Ds 32/94):** Dem Schadensbegriff „dieser Strafnormen (und Kompetenzabgrenzungsnormen) liegt (anders als im Falle des von ‚unbedeutenden Folgen‘ handelnden, der Regelung des § 42 StGB nachgebildeten § 155 Abs 3 NO) ein (materieller) Vermögensschaden zugrunde.“
* **OGH RS0070928:** „Den Anforderungen des § 156 Abs 1 Z 2 NO genügt nur ein solcher vermögensrechtlicher Schaden, der unmittelbar auf das Fehlverhalten zurückzuführen ist.“

Das Modell nimmt den Schaden deshalb als Betrag in Cent (Vermögensschaden) und die „unbedeutenden Folgen“ des § 155 Abs 3 als eigenen Parameter.

## Befunde

* **Drei Wege ins Disziplinarvergehen, aber nur ein Betragswert:** Vorsatz mit Schaden, fahrlässige Verletzung mit Schadensgeeignetheit über 3 600 Euro und Wiederholung (Z 4). Ohne eine dieser Voraussetzungen bleibt es bei der Ordnungswidrigkeit (`ordnungswidrigkeit_sonst`). Genau 3 600 Euro genügen nicht („übersteigenden“, `grenze_3600`).
* Die **Geldbußen** sind bei Disziplinarvergehen bis 50 000 Euro, bei schweren Geldwäscheverstößen bis 1 000 000 Euro, bei Ordnungswidrigkeiten nur bis 10 000 Euro und dort nur in Verbindung mit einer Rüge (`ordnungsgeldbusse_kleiner`).
* **Notariatskandidaten** können weder suspendiert noch entsetzt, Notare weder in der Substitutionsberechtigung beschränkt noch aus dem Verzeichnis gestrichen werden (`kandidat_keine_suspension`, `notar_keine_streichung`).
* Die **Verjährung** kennt drei Fristen (ein, fünf und zehn Jahre); das Modell liest sie **kumulativ** (Lesart, siehe unten). Bei Disziplinarvergehen, die zugleich vorsätzliche, mit mehr als einjähriger Freiheitsstrafe bedrohte Straftaten sind, gibt es keine Verjährung (`unverjaehrbar_nie_ausgeschlossen`); die Frist der Z 1 gilt nur bei Ordnungswidrigkeiten (`disziplinarvergehen_kein_z1`).
* Sätze, die nur Definitionen entfalten (ausgewiesen): `vorsatz_strafbar_immer_disziplinarvergehen`, `kandidat_keine_suspension`, `notar_keine_streichung`, `unverjaehrbar_nie_ausgeschlossen`, `disziplinarvergehen_kein_z1`.

## Annahmen und Lesarten

* Beträge in Cent. Der Schaden in § 156 Abs 1 Z 3 ist der Vermögensschaden, zu dem die Verletzung geeignet ist (Summe bei mehreren Verletzungen); wann ein Schaden „unbedeutend“ ist, ist Parameter.
* **Verjährung, kumulative Lesart** (Issue #160 gelöst, Materialien): § 160 Abs 1 sagt „wenn gegen ihn nicht 1. … oder 2. … oder 3. …“. Das Modell liest die Ziffern als Erfordernisse, die alle zu erfüllen sind (Z 1 nur bei Ordnungswidrigkeiten): Wird eine Frist versäumt, ist die Verfolgung ausgeschlossen. Die Materialien zur Einführung der Z 3 (Berufsrechts-Änderungsgesetz 2013, BGBl. I Nr. 159/2013; Erläuterungen zum Ministerialentwurf 527/ME XXIV. GP und zur Regierungsvorlage 2378 BlgNR XXIV. GP, „Zu Z 15 (§ 160 Abs. 1 Z 3 NO)“) sagen es so: „Nach dem vorgeschlagenen § 160 Abs. 1 Z 3 NO soll eine Verfolgungsverjährung künftig auch dann eintreten, wenn in einem einmal eingeleiteten Verfahren innerhalb einer Frist von zehn Jahren nach der Beendigung des pflichtwidrigen Verhaltens nicht zumindest eine erstinstanzliche Entscheidung ergangen ist (unterbleibt selbst die Einleitung des Verfahrens, kommt bereits die Verjährungsbestimmung des § 160 Abs. 1 Z 2 NO zum Tragen).“ Die Z 3 ist also eine weitere Schranke neben der Z 2, nicht eine Alternative zu ihr. Im Wortlaut ebenso das Disziplinarstatut für Rechtsanwälte (§ 2 Abs 1 DSt 1990, `NOR40094890`: „… wenn 1. … kein … oder 2. … kein … oder 3. … kein Disziplinarerkenntnis gefällt worden ist“). Eine Entscheidung des OGH oder des Disziplinargerichts zur Frage wurde im RIS nicht gefunden (abgefragt: `NO §160`, `NO §160 Abs1`, `NO §161`, Volltextsuchen); die Materialien sind keine bindende Quelle, treffen die Frage aber genau. Die gleiche Streitfrage stellt sich bei § 94 Abs 1 BDG (siehe `BDG.Disziplinar`).
* **Fristenrechnung:** Jahre werden mit der Klemmregel (`Datum.plusJahre`) gerechnet, das Fristende ist der Tag mit gleicher Tageszahl; ob ein Ereignis „innerhalb von“ am letzten Tag noch rechtzeitig ist, rechnet das Modell wie die Frist selbst (am letzten Tag ja). Die Hemmung nach Abs 4 verlängert alle drei Fristen um die Hemmungstage (Parameter, Summe der Zeiten); das ist eine Lesart (Abs 4 nennt die Hemmung für „der im Abs. 1 angeführten Fristen“).
* **Entscheidungszeitpunkte:** `einleitung` ist das Datum der Einleitung durch Notariatskammer oder Disziplinargericht (§ 161 Abs 2) oder der Wiederaufnahme; fehlt es (`none`), gilt die Frist als versäumt, sobald `heute` nach ihrem Ende liegt. Bis dahin ist die Verfolgung „noch möglich“, nicht „zulässig“.
* Die Wirkung einer erneuten Standespflichtverletzung innerhalb der Frist (Abs 3) und die Hemmung zwischen Erlöschen und neuer Eintragung (Abs 5) sind nicht modelliert.

## Nicht modelliert

* Das Verfahren vor der Notariatskammer und dem Disziplinargericht (§§ 161 bis 180), die Strafbemessung (§ 159 Abs 1), die Strafverfügung, die Bekanntmachung der Strafen, Rechtsmittel, die Suspension nach § 180 (siehe `NO.Haftpflicht`), Tilgung, die Bewertung, ob ein Verhalten eine Standespflichtverletzung ist, und das Disziplinarrecht der Rechtsanwälte (Disziplinarstatut).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NO.Disziplinar

open AustrianLawLean.Grundlagen

/-! ## Art der Standespflichtverletzung (§§ 155, 156 NO) -/

/-- Art einer Standespflichtverletzung (§ 155 Abs 2, § 156 NO). -/
inductive Art where
  /-- Disziplinarvergehen, vom Oberlandesgericht als Disziplinargericht zu ahnden. -/
  | disziplinarvergehen
  /-- Ordnungswidrigkeit, von der Notariatskammer zu ahnden. -/
  | ordnungswidrigkeit
  deriving DecidableEq, Repr

/-- Frühere Bestrafungen, die für § 156 Abs 1 Z 4 NO zählen können. -/
inductive Frueher where
  /-- Suspension. -/
  | suspension
  /-- Entziehung der Substitutionsberechtigung. -/
  | entziehungSubstitution
  /-- Geldbuße über 3 600 Euro. -/
  | geldbusseUeber3600
  /-- Geldbuße bis 3 600 Euro. -/
  | geldbusseSonst
  deriving DecidableEq, Repr

/-- Eine frühere Bestrafung mit dem Tag des Eintritts der Rechtskraft. -/
structure Vorstrafe where
  /-- Art der früheren Bestrafung. -/
  art : Frueher
  /-- Eintritt der Rechtskraft. -/
  rechtskraft : Datum
  deriving DecidableEq, Repr

/-- § 156 Abs 1 Z 4 letzter Halbsatz NO: Eine frühere Bestrafung zählt nicht mehr, wenn bei einer Geldbuße mehr als drei Jahre, bei einer Suspension oder Entziehung mehr als fünf Jahre
    seit der Rechtskraft bis zur folgenden Standespflichtverletzung vergangen sind. -/
def zaehlt (v : Vorstrafe) (neueTat : Datum) : Bool :=
  match v.art with
  | .suspension | .entziehungSubstitution => neueTat.le (v.rechtskraft.plusJahre 5)
  | .geldbusseUeber3600 | .geldbusseSonst => neueTat.le (v.rechtskraft.plusJahre 3)

/-- § 156 Abs 1 Z 4 NO: Wiederholung: schon einmal mit Suspension, Entziehung oder einer Geldbuße über 3 600 Euro oder schon zweimal mit Geldbußen bestraft (nur zählende Bestrafungen). -/
def wiederholung (vor : List Vorstrafe) (neueTat : Datum) : Bool :=
  let z := vor.filter (fun v => zaehlt v neueTat)
  z.any (fun v => v.art == .suspension || v.art == .entziehungSubstitution || v.art == .geldbusseUeber3600) ||
  2 ≤ (z.filter (fun v => v.art == .geldbusseUeber3600 || v.art == .geldbusseSonst)).length

/-- Die Merkmale einer Standespflichtverletzung, auf die § 155 und § 156 NO abstellen. -/
structure Verletzung where
  /-- Es liegt eine Standespflichtverletzung vor (schuldhafte Berufspflichtverletzung oder standeswidriges Verhalten, § 155 Abs 1). -/
  standespflichtverletzung : Bool
  /-- Z 1: schließt eine von Amts wegen zu verfolgende, mit Vorsatz begangene gerichtlich strafbare Handlung in sich. -/
  vorsaetzlicheStraftat : Bool
  /-- Z 2: Berufspflicht vorsätzlich verletzt. -/
  vorsaetzlichBerufspflicht : Bool
  /-- Z 2: Die Verletzung ist nicht geeignet, einen oder nur einen unbedeutenden Schaden herbeizuführen. -/
  schadenNurUnbedeutend : Bool
  /-- Z 3: Die Berufspflichten wurden fahrlässig verletzt. -/
  fahrlaessig : Bool
  /-- Z 3: Vermögensschaden in Cent, zu dem die Verletzung geeignet ist. -/
  geeigneterSchadenCent : Nat
  /-- § 155 Abs 3: Das Verschulden ist geringfügig. -/
  verschuldenGeringfuegig : Bool
  /-- § 155 Abs 3: Keine oder nur unbedeutende Folgen. -/
  folgenUnbedeutend : Bool
  deriving DecidableEq, Repr

/-- § 156 Abs 1 Z 1 bis 4 NO: Die Standespflichtverletzung ist ein Disziplinarvergehen. -/
def istDisziplinarvergehen (v : Verletzung) (vor : List Vorstrafe) (neueTat : Datum) : Bool :=
  v.vorsaetzlicheStraftat || (v.vorsaetzlichBerufspflicht && !v.schadenNurUnbedeutend) ||
  (v.fahrlaessig && 360000 < v.geeigneterSchadenCent) || wiederholung vor neueTat

/-- Beurteilung einer Handlung nach §§ 155 und 156 NO. -/
inductive Beurteilung where
  /-- Keine Standespflichtverletzung. -/
  | keineStandespflichtverletzung
  /-- § 155 Abs 3: Von der Einleitung oder Fortsetzung des Verfahrens und vom Ausspruch einer Strafe ist abzusehen (die Notariatskammer kann eine Erinnerung erteilen). -/
  | absehen
  /-- Disziplinarvergehen (§ 156 Abs 1). -/
  | disziplinarvergehen
  /-- Ordnungswidrigkeit (§ 156 Abs 2). -/
  | ordnungswidrigkeit
  deriving DecidableEq, Repr

/-- §§ 155 und 156 NO: Beurteilung. Das Absehen bei geringfügigem Verschulden und unbedeutenden Folgen geht vor (Abs 3). -/
def beurteile (v : Verletzung) (vor : List Vorstrafe) (neueTat : Datum) : Beurteilung :=
  if !v.standespflichtverletzung then .keineStandespflichtverletzung
  else if v.verschuldenGeringfuegig && v.folgenUnbedeutend then .absehen
  else if istDisziplinarvergehen v vor neueTat then .disziplinarvergehen
  else .ordnungswidrigkeit

/-- (ausgewiesen: entfaltet `beurteile`) Eine vorsätzliche, von Amts wegen zu verfolgende Straftat in einer Standespflichtverletzung macht sie zum Disziplinarvergehen, außer bei Absehen nach Abs 3. -/
theorem vorsatz_strafbar_immer_disziplinarvergehen (v : Verletzung) (vor : List Vorstrafe) (t : Datum)
    (h1 : v.standespflichtverletzung = true) (h2 : v.vorsaetzlicheStraftat = true)
    (h3 : (v.verschuldenGeringfuegig && v.folgenUnbedeutend) = false) : beurteile v vor t = .disziplinarvergehen := by
  simp [beurteile, istDisziplinarvergehen, h1, h2, h3]

/-- Befund: Ohne Wiederholung, Vorsatz und Straftat bleibt es bei der Ordnungswidrigkeit, wenn der Schaden der fahrlässigen Verletzung 3 600 Euro nicht übersteigt. -/
theorem ordnungswidrigkeit_sonst (v : Verletzung) (h1 : v.standespflichtverletzung = true) (h2 : v.vorsaetzlicheStraftat = false)
    (h3 : v.vorsaetzlichBerufspflicht = false) (h4 : v.geeigneterSchadenCent ≤ 360000) (h5 : (v.verschuldenGeringfuegig && v.folgenUnbedeutend) = false)
    (h6 : wiederholung [] ⟨2027, 1, 1⟩ = false) :
    beurteile v [] ⟨2027, 1, 1⟩ = .ordnungswidrigkeit := by
  have h7 : ¬ (360000 < v.geeigneterSchadenCent) := by omega
  simp [beurteile, istDisziplinarvergehen, h1, h2, h3, h5, h6, h7]

/-- Befund: Genau 3 600 Euro Schaden machen die fahrlässige Verletzung noch nicht zum Disziplinarvergehen, 3 600,01 Euro schon. -/
theorem grenze_3600 :
    istDisziplinarvergehen ⟨true, false, false, false, true, 360000, false, false⟩ [] ⟨2027, 1, 1⟩ = false ∧
    istDisziplinarvergehen ⟨true, false, false, false, true, 360001, false, false⟩ [] ⟨2027, 1, 1⟩ = true := by
  decide

/-! ## Strafen (§ 158 NO) -/

/-- Wen die Strafe trifft. -/
inductive Adressat where
  /-- Ein Notar. -/
  | notar
  /-- Ein Notariatskandidat. -/
  | notariatskandidat
  deriving DecidableEq, Repr

/-- Die Disziplinarstrafen des § 158 Abs 1 und 3 NO. Beträge in Cent, Dauern in Monaten. -/
inductive Disziplinarstrafe where
  /-- Schriftlicher Verweis (Abs 1 Z 1). -/
  | schriftlicherVerweis
  /-- Geldbuße (Abs 1 Z 2) in Cent. -/
  | geldbusse (cent : Nat)
  /-- Suspension vom Amt (Abs 1 Z 3) in Monaten. -/
  | suspension (monate : Nat)
  /-- Entsetzung vom Amt (Abs 1 Z 4). -/
  | entsetzung
  /-- Entziehung der Substitutionsberechtigung (Abs 3) in Monaten. -/
  | entziehungSubstitution (monate : Nat)
  /-- Streichung aus dem Verzeichnis der Notariatskandidaten (Abs 3). -/
  | streichung
  deriving DecidableEq, Repr

/-- § 158 Abs 1 und 3 NO: Ob die Disziplinarstrafe für den Adressaten im Rahmen liegt. Geldbuße bis 50 000 Euro, bei schwerwiegendem, wiederholtem oder systematischem Verstoß gegen die Bestimmungen zur Verhinderung der Geldwäsche bis 1 000 000 Euro;
    Suspension und Entziehung der Substitutionsberechtigung höchstens ein Jahr. -/
def imRahmen (a : Adressat) (schwererGeldwaescheverstoss : Bool) : Disziplinarstrafe → Bool
  | .schriftlicherVerweis => true
  | .geldbusse c => c ≤ (if schwererGeldwaescheverstoss then 100000000 else 5000000)
  | .suspension m => a == .notar && m ≤ 12
  | .entsetzung => a == .notar
  | .entziehungSubstitution m => a == .notariatskandidat && m ≤ 12
  | .streichung => a == .notariatskandidat

/-- (ausgewiesen: entfaltet `imRahmen`) Notariatskandidaten können nicht suspendiert werden (Abs 3). -/
theorem kandidat_keine_suspension (g : Bool) (m : Nat) : imRahmen .notariatskandidat g (.suspension m) = false := by
  simp [imRahmen]

/-- (ausgewiesen: entfaltet `imRahmen`) Notare können nicht aus dem Verzeichnis der Notariatskandidaten gestrichen werden. -/
theorem notar_keine_streichung (g : Bool) : imRahmen .notar g .streichung = false := by
  simp [imRahmen]

/-- Die Ordnungsstrafen des § 158 Abs 5 NO. Beträge in Cent. -/
inductive Ordnungsstrafe where
  /-- Mahnung an die Pflichten des Standes (Z 1). -/
  | mahnung
  /-- Schriftliche Rüge (Z 2). -/
  | ruege
  /-- Schriftliche Rüge in Verbindung mit einer Geldbuße (Z 3) in Cent. -/
  | ruegeMitGeldbusse (cent : Nat)
  deriving DecidableEq, Repr

/-- § 158 Abs 5 NO: Ob die Ordnungsstrafe im Rahmen liegt (Geldbuße bis 10 000 Euro). -/
def ordnungsstrafeImRahmen : Ordnungsstrafe → Bool
  | .mahnung => true
  | .ruege => true
  | .ruegeMitGeldbusse c => c ≤ 1000000

/-- Befund: Die höchste Geldbuße bei einer Ordnungswidrigkeit ist kleiner als die höchste bei einem Disziplinarvergehen. -/
theorem ordnungsgeldbusse_kleiner (a : Adressat) :
    ordnungsstrafeImRahmen (.ruegeMitGeldbusse 1000000) = true ∧ ordnungsstrafeImRahmen (.ruegeMitGeldbusse 1000001) = false ∧
    imRahmen a false (.geldbusse 5000000) = true ∧ 1000000 < 5000000 := by
  simp [ordnungsstrafeImRahmen, imRahmen]

/-! ## Verjährung (§ 160 NO) -/

/-- Die Fristen des § 160 Abs 1 NO. -/
inductive Ziffer where
  /-- Z 1: ein Jahr ab Kenntnis der Notariatskammer (nur Ordnungswidrigkeiten). -/
  | z1
  /-- Z 2: fünf Jahre ab Beendigung des pflichtwidrigen Verhaltens (Einleitung oder Wiederaufnahme). -/
  | z2
  /-- Z 3: zehn Jahre ab Beendigung (verurteilender Beschluss oder Disziplinarerkenntnis). -/
  | z3
  deriving DecidableEq, Repr

/-- Eine Standespflichtverletzung und der Stand ihrer Verfolgung. -/
structure Sache where
  /-- Disziplinarvergehen oder Ordnungswidrigkeit. -/
  art : Art
  /-- Kenntnis der Notariatskammer vom Sachverhalt (Z 1). -/
  kenntnisKammer : Datum
  /-- Beendigung des pflichtwidrigen Verhaltens (Z 2 und 3). -/
  ende : Datum
  /-- Einleitung eines Verfahrens durch die Notariatskammer oder das Disziplinargericht oder Wiederaufnahme (Z 1 und 2); `none`: noch nicht eingeleitet. -/
  einleitung : Option Datum
  /-- Z 1 Halbsatz 2: Das Disziplinargericht war bis zum Ablauf der Jahresfrist befasst. -/
  disziplinargerichtBefasst : Bool
  /-- Verurteilender Beschluss oder Disziplinarerkenntnis (Z 3); `none`: noch nicht gefällt. -/
  verurteilung : Option Datum
  /-- Summe der Hemmungstage nach Abs 4 (Parameter). -/
  hemmungstage : Nat
  /-- Abs 2: zugleich eine nur vorsätzlich begehbare, mit mehr als einjähriger Freiheitsstrafe bedrohte strafbare Handlung. -/
  unverjaehrbar : Bool
  deriving DecidableEq, Repr

/-- Ende einer Frist von `jahre` Jahren ab `anfang`, verlängert um die Hemmungstage (Lesart, siehe Dateikopf). -/
def fristEnde (anfang : Datum) (jahre hemmungstage : Nat) : Datum := (anfang.plusJahre jahre).plusTage hemmungstage

/-- Eine Frist ist versäumt, wenn das Ereignis nach ihrem Ende liegt, oder es fehlt und `heute` nach dem Ende liegt. -/
def versaeumt (ereignis : Option Datum) (ende heute : Datum) : Bool :=
  match ereignis with
  | some d => ende.lt d
  | none => ende.lt heute

/-- Ergebnis der Prüfung der Verjährung. -/
inductive Verfolgbarkeit where
  /-- Keine Frist versäumt: die Verfolgung ist (noch) nicht durch Verjährung ausgeschlossen. -/
  | nochVerfolgbar
  /-- Die Verfolgung ist durch Verjährung ausgeschlossen, und zwar wegen dieser Ziffer. -/
  | ausgeschlossen (ziffer : Ziffer)
  /-- Abs 2: verjährt nicht. -/
  | nichtVerjaehrbar
  deriving DecidableEq, Repr

/-- § 160 Abs 1, 2 und 4 NO (kumulative Lesart): Prüfung der drei Fristen am Tag `heute`. -/
def verfolgbarkeit (s : Sache) (heute : Datum) : Verfolgbarkeit :=
  if s.unverjaehrbar then .nichtVerjaehrbar
  else if s.art == .ordnungswidrigkeit && !s.disziplinargerichtBefasst &&
      versaeumt s.einleitung (fristEnde s.kenntnisKammer 1 s.hemmungstage) heute then .ausgeschlossen .z1
  else if versaeumt s.einleitung (fristEnde s.ende 5 s.hemmungstage) heute then .ausgeschlossen .z2
  else if versaeumt s.verurteilung (fristEnde s.ende 10 s.hemmungstage) heute then .ausgeschlossen .z3
  else .nochVerfolgbar

/-- (ausgewiesen: entfaltet `verfolgbarkeit`) Bei Abs 2 ist die Verfolgung nie durch Verjährung ausgeschlossen. -/
theorem unverjaehrbar_nie_ausgeschlossen (s : Sache) (h : s.unverjaehrbar = true) (heute : Datum) :
    verfolgbarkeit s heute = .nichtVerjaehrbar := by
  simp [verfolgbarkeit, h]

/-- (ausgewiesen: entfaltet `verfolgbarkeit`) Die Frist der Z 1 gilt nur bei Ordnungswidrigkeiten. -/
theorem disziplinarvergehen_kein_z1 (s : Sache) (h : s.art = .disziplinarvergehen) (heute : Datum) :
    verfolgbarkeit s heute ≠ .ausgeschlossen .z1 := by
  simp only [verfolgbarkeit, h]
  split <;> try simp
  split <;> try simp
  split <;> simp

example :
    beurteile ⟨false, false, false, false, false, 0, false, false⟩ [] ⟨2027, 1, 1⟩ = .keineStandespflichtverletzung ∧
    beurteile ⟨true, false, false, false, false, 0, true, true⟩ [] ⟨2027, 1, 1⟩ = .absehen ∧
    beurteile ⟨true, true, false, false, false, 0, false, false⟩ [] ⟨2027, 1, 1⟩ = .disziplinarvergehen ∧
    beurteile ⟨true, false, false, false, false, 0, false, false⟩ [] ⟨2027, 1, 1⟩ = .ordnungswidrigkeit := by
  decide

/-- Vorsätzliche Berufspflichtverletzung: mit bedeutendem Schaden ein Disziplinarvergehen, bei nur unbedeutendem Schaden eine Ordnungswidrigkeit. -/
example :
    beurteile ⟨true, false, true, false, false, 0, false, false⟩ [] ⟨2027, 1, 1⟩ = .disziplinarvergehen ∧
    beurteile ⟨true, false, true, true, false, 0, false, false⟩ [] ⟨2027, 1, 1⟩ = .ordnungswidrigkeit := by
  decide

/-- Wiederholung: Eine Suspension, rechtskräftig am 1. März 2022, zählt für eine Tat am 1. März 2027 (genau fünf Jahre), nicht für eine am 2. März 2027; zwei Geldbußen über zehn Jahre zählen nicht beide. -/
example :
    zaehlt ⟨.suspension, ⟨2022, 3, 1⟩⟩ ⟨2027, 3, 1⟩ = true ∧ zaehlt ⟨.suspension, ⟨2022, 3, 1⟩⟩ ⟨2027, 3, 2⟩ = false ∧
    zaehlt ⟨.geldbusseSonst, ⟨2022, 3, 1⟩⟩ ⟨2025, 3, 2⟩ = false ∧
    wiederholung [⟨.geldbusseSonst, ⟨2025, 1, 1⟩⟩, ⟨.geldbusseSonst, ⟨2026, 1, 1⟩⟩] ⟨2027, 1, 1⟩ = true ∧
    wiederholung [⟨.geldbusseSonst, ⟨2020, 1, 1⟩⟩, ⟨.geldbusseSonst, ⟨2026, 1, 1⟩⟩] ⟨2027, 1, 1⟩ = false ∧
    wiederholung [⟨.geldbusseUeber3600, ⟨2026, 1, 1⟩⟩] ⟨2027, 1, 1⟩ = true := by
  decide

example :
    imRahmen .notar false (.geldbusse 5000000) = true ∧ imRahmen .notar false (.geldbusse 5000001) = false ∧
    imRahmen .notar true (.geldbusse 100000000) = true ∧ imRahmen .notar false (.suspension 12) = true ∧
    imRahmen .notar false (.suspension 13) = false ∧ imRahmen .notariatskandidat false (.entziehungSubstitution 12) = true ∧
    imRahmen .notar false .entsetzung = true ∧ imRahmen .notariatskandidat false .entsetzung = false := by
  decide

/-- Ordnungswidrigkeit, Kenntnis der Kammer am 1. März 2027, Verhalten endete am 15. Jänner 2027: Einleitung bis 1. März 2028 wahrt die Z 1, am 2. März 2028 nicht (Lesart);
    ohne Einleitung ist die Frist am 2. März 2028 versäumt, am 1. März 2028 noch nicht. -/
example :
    verfolgbarkeit ⟨.ordnungswidrigkeit, ⟨2027, 3, 1⟩, ⟨2027, 1, 15⟩, some ⟨2028, 3, 1⟩, false, none, 0, false⟩ ⟨2028, 6, 1⟩ = .nochVerfolgbar ∧
    verfolgbarkeit ⟨.ordnungswidrigkeit, ⟨2027, 3, 1⟩, ⟨2027, 1, 15⟩, some ⟨2028, 3, 2⟩, false, none, 0, false⟩ ⟨2028, 6, 1⟩ = .ausgeschlossen .z1 ∧
    verfolgbarkeit ⟨.ordnungswidrigkeit, ⟨2027, 3, 1⟩, ⟨2027, 1, 15⟩, none, false, none, 0, false⟩ ⟨2028, 3, 1⟩ = .nochVerfolgbar ∧
    verfolgbarkeit ⟨.ordnungswidrigkeit, ⟨2027, 3, 1⟩, ⟨2027, 1, 15⟩, none, false, none, 0, false⟩ ⟨2028, 3, 2⟩ = .ausgeschlossen .z1 := by
  decide

/-- Disziplinarvergehen, Ende am 1. Juni 2027: Einleitung am 1. Juni 2032 wahrt Z 2, am 2. Juni 2032 nicht; Erkenntnis nach zehn Jahren (1. Juni 2037) wahrt Z 3, am 2. Juni 2037 nicht;
    mit 30 Hemmungstagen verlängern sich beide Fristen; bei Abs 2 gibt es keine Verjährung. -/
example :
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, some ⟨2032, 6, 1⟩, false, some ⟨2037, 6, 1⟩, 0, false⟩ ⟨2038, 1, 1⟩ = .nochVerfolgbar ∧
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, some ⟨2032, 6, 2⟩, false, some ⟨2037, 6, 1⟩, 0, false⟩ ⟨2038, 1, 1⟩ = .ausgeschlossen .z2 ∧
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, some ⟨2032, 6, 1⟩, false, some ⟨2037, 6, 2⟩, 0, false⟩ ⟨2038, 1, 1⟩ = .ausgeschlossen .z3 ∧
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, some ⟨2032, 6, 2⟩, false, some ⟨2037, 6, 1⟩, 30, false⟩ ⟨2038, 1, 1⟩ = .nochVerfolgbar ∧
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, none, false, none, 0, true⟩ ⟨2090, 1, 1⟩ = .nichtVerjaehrbar := by
  decide

/-- Issue #160, Fall der Frage: Verhalten endet 1. Juni 2027, Einleitung am 1. Juni 2031 (Z 2 gewahrt, Frist bis 1. Juni 2032), Disziplinarerkenntnis erst am 2. Juni 2038:
    Die Z 2 allein genügt nicht, die Verfolgung ist wegen der Z 3 (Frist bis 1. Juni 2037) ausgeschlossen (kumulative Lesart, Materialien zu Z 15). Gegenprobe: Erkenntnis am 1. Juni 2037 wahrt beide. -/
example :
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, some ⟨2031, 6, 1⟩, false, some ⟨2038, 6, 2⟩, 0, false⟩ ⟨2038, 7, 1⟩ = .ausgeschlossen .z3 ∧
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, some ⟨2031, 6, 1⟩, false, some ⟨2037, 6, 1⟩, 0, false⟩ ⟨2038, 7, 1⟩ = .nochVerfolgbar := by
  decide

end AustrianLawLean.NO.Disziplinar
