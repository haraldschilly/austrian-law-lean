import AustrianLawLean.StVG.Strafzeit

/-!
# Bewährungshilfe: Anordnung, Dauer, Probezeit und Berichte (§§ 48, 50, 52 StGB, § 20 BewHG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Strafgesetzbuch (StGB) § 48 (`NOR40250134`), § 50 (`NOR40105130`), § 52 (`NOR40105132`);
Bewährungshilfegesetz (BewHG) § 20 (`NOR12039015`). Eine Abfrage mit `--datum 2030-01-01` liefert für alle vier Paragraphen dieselben Dokumentnummern; eine kundgemachte künftige
Fassung gibt es nicht. Die Auswahl und Rechtsstellung der Bewährungshelfer (§§ 2, 12, 16, 17, 22 BewHG) steht in `AustrianLawLean.BewHG.Bewaehrungshelfer`.

Zitate:
* **§ 50 Abs 1 Satz 1 StGB:** „Wird einem Rechtsbrecher die Strafe oder die mit Freiheitsentziehung verbundene vorbeugende Maßnahme bedingt nachgesehen oder wird er aus einer Freiheitsstrafe
  oder einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme bedingt entlassen, so hat das Gericht ihm Weisungen zu erteilen oder Bewährungshilfe anzuordnen, soweit das notwendig
  oder zweckmäßig ist, um den Rechtsbrecher von weiteren mit Strafe bedrohten Handlungen abzuhalten.“
* **§ 50 Abs 2 StGB:** „Bewährungshilfe ist stets anzuordnen, wenn ein Verurteilter 1. vor Verbüßung von zwei Dritteln einer Freiheitsstrafe (§ 46 Abs. 1), 2. aus einer Freiheitsstrafe wegen einer
  vor Vollendung des einundzwanzigsten Lebensjahres begangenen Tat, 2a. aus einer Freiheitsstrafe wegen einer strafbaren Handlung gegen die sexuelle Integrität und Selbstbestimmung,
  3. aus einer mehr als fünfjährigen Freiheitsstrafe oder 4. aus lebenslanger Freiheitsstrafe bedingt entlassen wird. In den Fällen der Z 1 bis 2 ist von der Anordnung der Bewährungshilfe
  nur abzusehen, wenn nach der Art der Tat, der Person des Rechtsbrechers und seiner Entwicklung angenommen werden kann, dass er auch ohne eine solche Anordnung keine weiteren strafbaren
  Handlungen begehen werde.“
* **§ 50 Abs 3 StGB:** „Weisungen sowie die Anordnung der Bewährungshilfe gelten für die Dauer des vom Gericht bestimmten Zeitraums, höchstens jedoch bis zum Ende der Probezeit, soweit sie nicht
  vorher aufgehoben oder gegenstandslos werden. Im Fall des Abs. 2 Z 3 ist Bewährungshilfe zumindest für das erste Jahr und im Fall der Abs. 2 Z 4 zumindest für die ersten drei Jahre nach der
  Entlassung anzuordnen.“
* **§ 52 Abs 3 StGB:** „Das Gericht hat während der Probezeit die Bewährungshilfe auch nachträglich anzuordnen oder sie aufzuheben, soweit dies nach § 50 geboten erscheint. In den Fällen des
  § 50 Abs. 2 Z 1 bis 3 ist jedenfalls nach Ablauf eines Jahres seit der Entlassung nach Einholung eines Berichtes des Bewährungshelfers und einer Stellungnahme des Leiters der zuständigen
  Geschäftsstelle für Bewährungshilfe zu entscheiden, ob die Anordnung der Bewährungshilfe weiterhin notwendig oder zweckmäßig ist.“
* **§ 48 Abs 1 StGB:** „Die Probezeit bei der bedingten Entlassung aus einer Freiheitsstrafe ist mit mindestens einem Jahr und höchstens drei Jahren zu bemessen. Erweist sich die Fortsetzung einer
  Behandlung im Sinne von § 51 Abs. 3, zu der sich der Verurteilte bereit erklärt hat, als notwendig, um eine bedingte Entlassung rechtfertigen zu können (§ 46 Abs. 4), so ist die Probezeit mit
  mindestens einem und höchstens fünf Jahren zu bemessen. Übersteigt der bedingt erlassene Strafrest drei Jahre oder erfolgt die bedingte Entlassung aus einer Freiheitsstrafe wegen einer strafbaren
  Handlung gegen die sexuelle Integrität und Selbstbestimmung von mehr als einem Jahr, so beträgt die Probezeit fünf Jahre. Bei der bedingten Entlassung aus einer lebenslangen Freiheitsstrafe
  beträgt die Probezeit 10 Jahre.“
* **§ 20 Abs 2 BewHG:** „Der Bewährungshelfer hat dem Gericht über seine Tätigkeit und seine Wahrnehmungen zu berichten, 1. soweit dies das Gericht verlangt oder es erforderlich oder zweckmäßig
  ist, um den Zweck der Bewährungshilfe zu erreichen, 2. wenn Anlaß besteht, die Bewährungshilfe aufzuheben, 3. in jedem Fall aber sechs Monate nach Anordnung der Bewährungshilfe sowie bei
  deren Beendigung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StGB §50"`, `"StGB §52"`, `"StGB §48"` und `"BewHG §20"` (Justiz; zu § 20 BewHG keine Treffer). Für das Modell verwendet:
* **RS0131914 (OGH 11Os154/17g, 30.1.2018, zu § 50 Abs 2 Z 2a StGB):** „Anordnung der Bewährungshilfe aus Anlass der bedingten Entlassung aus dem unbedingten Teil einer teilbedingten
  Freiheitstrafe (die bereits zur Bewährungshilfe im Erkenntnisverfahren führte) ist nicht überflüssig, bliebe doch sonst nicht nur der Bruch der Bewährungsaufsicht in Bezug auf den Vollzug des
  Strafrests folgenlos, sondern wäre auch die in den Fällen des § 50 Abs 2 Z 1 bis Z 3 StGB nach § 52 Abs 3 letzter Satz StGB normierte verpflichtende Überprüfung der weiteren Notwendigkeit der
  Bewährungshilfe jedenfalls nach Ablauf eines Jahres seit der Entlassung mangels Anordnung derselben aus Anlass der bedingten Entlassung nicht wirksam statuiert.“ Der Rechtssatz
  (Norm: § 50 Abs 2 Z 2a) hält die Überprüfung nach § 52 Abs 3 für einen Fall der Z 2a für bedeutsam; dass „Z 1 bis 3“ ausdrücklich auch die Z 2a einschließt, sagt er nicht. Das Modell liest „Z 1 bis 3“
  als Zahlenbereich einschließlich Z 2a (Lesart, `jahrespruefung`).
  Issue #155, teilweise: Im Entscheidungstext (JJT_20180130_OGH0002_0110OS00154_17G0000_000) steht derselbe Satz („wäre auch die in den Fällen des § 50 Abs 2 Z 1 bis Z 3 StGB nach § 52 Abs 3 letzter
  Satz StGB normierte verpflichtende Überprüfung … nicht wirksam statuiert“) als Begründung dafür, dass bei der bedingten Entlassung nach einer Verurteilung (u. a. nach § 206 StGB, Strafe zwei Jahre
  sechs Monate, junger Erwachsener) die Bewährungshilfe nach Z 2a anzuordnen ist. Der Verurteilte heißt dort aber „der junge Erwachsene“ (verurteilt unter Anwendung von § 19 JGG), die Tat also vor
  Vollendung des 21. Lebensjahres begangen; damit lag zugleich Z 2 vor, und die Stelle zeigt nicht, dass Z 2a allein die Jahresprüfung auslöst. Materialien: Die Z 2a wurde
  durch das Zweite Gewaltschutzgesetz eingefügt: „Im § 50 Abs. 2 wird nach der Z 2 folgende Z 2a eingefügt“ (RV 678 BlgNR 23. GP, Art I Z 3); § 52 Abs 3 blieb unverändert, die Erläuterungen
  „Zu Z 3, 5 und 6 (§ 50 Abs. 2 Z 2a, § 52 Abs. 2 Z 4, § 52a StGB)“ nennen die Jahresprüfung nicht. Der Satz „In den Fällen des § 50 Abs. 2 Z 1 bis 3 …“ stammt aus dem davor beschlossenen Gesetz
  (331 BlgNR 23. GP, Ausschussbericht, Art I Z 6 lit b), als es Z 2a noch nicht gab. Eine Entscheidung, die die Frage ausdrücklich beantwortet, wurde im RIS nicht gefunden (Norm `StGB §50 Abs2 Z2a`:
  nur RS0131914; `StGB §52`: nur RS0133463, anderes Thema). Offen bleibt das Modell eine Lesart.
* **RS0131740 (OGH 15Os133/17y, 24.10.2017, zu § 48 Abs 1 StGB):** „Nach § 48 Abs 1 dritter Satz zweiter Fall StGB kommt es nicht auf die Reststrafe an, und es ist im Falle einer teilbedingten
  Strafnachsicht (§ 43a Abs 3 und 4 StGB) nicht erforderlich, dass der unbedingte Strafteil, aus dem entlassen wird, die Grenze von einem Jahr übersteigt. Es genügt, wenn die Summe von bedingtem
  und unbedingtem Strafteil jenseits dieser Grenze liegt, um im Falle einer bedingten Entlassung aus dem unbedingten Strafteil eine Probezeit von fünf Jahren aussprechen zu müssen.“ Das Modell
  nimmt für die Grenze von einem Jahr die verhängte Strafe als Ganzes (`probezeit`).
* **RS0091937 (OGH 12Os30/76 u. a., 3.7.1986, zu § 48 Abs 1 StGB):** „Die Bemessung der Probezeit erfolgt starr nach dem Gesetz und ist richterlichem Ermessen entrückt.“ Gemeint sind die festen
  Zeiten des § 48 Abs 1; innerhalb der Rahmen von einem bis drei oder fünf Jahren bleibt die Bemessung beim Gericht (`ProbezeitRegel.rahmen`).
Nicht modelliert: RS0091885 (OGH 9Os141/86: Strafrest unter einem Jahr, Probezeit höchstens ein Jahr; aus 1986, ob unverändert, ist nicht geprüft).

## Befunde

* **Stets anzuordnen ist nicht überall gleich (`stets_bei_z2a_z3_z4`, `absehen_nur_bei_z1_z2`):** Bei der bedingten Entlassung nach Z 2a (Sexualdelikt), Z 3 (Strafe über fünf Jahre) und Z 4 (lebenslang)
  ist Bewährungshilfe stets anzuordnen; ein Absehen sieht § 50 Abs 2 Satz 2 nur „in den Fällen der Z 1 bis 2“ vor. Nach dem Wortlaut gilt das Absehen also nicht für Z 2a; im Modell ist die Folge
  für Z 2a daher `Pflicht.stets`. Wer in einem Fall mehrere Ziffern erfüllt (etwa Z 1 und Z 3), erhält `Pflicht.stets` (`stets_geht_vor`): Nach dem Wortlaut gilt das Absehen nur „in den Fällen der Z 1 bis 2“;
  ob es bei zugleich erfüllter Z 3 bis 4 trotzdem möglich wäre, regelt das Gesetz nicht; das Modell nimmt das Strengere (Lesart).
* **Dauer (`wirksam_nie_ueber_probezeit`, `zu_kurz_unter_mindestdauer`):** Die Anordnung gilt höchstens bis zum Ende der Probezeit; bei einer Strafe über fünf Jahre ist sie für mindestens ein Jahr, bei
  lebenslang für mindestens drei Jahre ab der Entlassung anzuordnen. Das Modell prüft die vom Gericht bestimmte Dauer gegen diese Untergrenze (`pruefeDauer`) und zeigt, bis wann sie wirkt.
* **Jahresprüfung (`jahrespruefung`):** In den Fällen Z 1 bis 3 ist ein Jahr nach der Entlassung zu entscheiden, ob die Anordnung weiterhin nötig ist; bei lebenslang (Z 4) sieht das Gesetz diese Prüfung nicht
  vor (`keine_jahrespruefung_bei_lebenslang`, sofern nicht zugleich Z 1 bis 3 erfüllt sind).
* **Probezeit (`probezeit`, `probezeit_lebenslang_zehn`):** Bei lebenslanger Strafe beträgt die Probezeit zehn Jahre; sie übersteigt nie zehn Jahre (`probezeit_hoechstens_zehn`) und ist nie kürzer als ein
  Jahr (`probezeit_mindestens_ein_jahr`). Trifft bei lebenslanger Strafe zugleich „Strafrest über drei Jahre“ zu, geht die ausdrückliche Zehn-Jahres-Regel vor (Lesart).
* **Bericht nach sechs Monaten (`ersterBericht`):** Der Bewährungshelfer berichtet in jedem Fall sechs Monate nach Anordnung. Beispiel (`bericht_beispiel`): bei Anordnung am 31. August 2026 ist das der
  28. Februar 2027 (Lesart der Monatsklemmung, siehe unten).

## Annahmen (Lesart)

* **Fristende:** Das Gesetz sagt nicht, wie „sechs Monate“ und „Ablauf eines Jahres seit der Entlassung“ zu zählen sind. Das Modell rechnet mit der Monats- und Jahresregel des § 32 Abs 2 AVG (`plusMonate`,
  `plusJahre`, Klemmung auf den letzten Tag des Zielmonats) und nennt den Tag, der dem Ausgangstag nach Monats- oder Jahreszahl entspricht: als Fälligkeitstag des Berichts (`ersterBericht`) und als frühesten
  Tag der Entscheidung (`jahrespruefungTag`); ob dieser Tag noch zur Frist gehört (§ 32 Abs 2 AVG: Fristende) oder erst der Folgetag zählt („nach Ablauf“), sagt das Gesetz nicht. Das ist eine Lesart und keine
  gesetzliche Anordnung; das Ende einer Frist, die auf einen Samstag, Sonntag oder Feiertag fällt, wird nicht verschoben. Für die Mindestdauer nach § 50 Abs 3 Satz 2 („für das erste Jahr“, „für die ersten drei Jahre
  nach der Entlassung“) zählt der Entlassungstag als erster Tag; `mindestEnde` ist der erste Tag ohne Anordnung (Lesart).
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen `stets_geht_vor` (Zusammentreffen, Lesart) und die Beispiele.
* **Urteile des Gerichts:** Ob eine Anordnung notwendig oder zweckmäßig ist, ob sie wegen günstiger Entwicklung entbehrlich ist und ob eine Behandlung notwendig ist, sind Wertungen des Gerichts; sie sind
  Parameter.
* **Entlassungstag und Probezeit:** Das Modell setzt den Beginn der Probezeit mit der Entlassung gleich; der Beginn der Probezeit nach § 49 StGB ist nicht modelliert.

## Nicht modelliert

* Weisungen (§ 51 StGB), gerichtliche Aufsicht (§§ 52a, 52b), Widerruf und Verlängerung der Probezeit (§ 53), Rechtsmittel (§ 494 StPO), die Bewährungshilfe nach dem Jugendgerichtsgesetz und bei bedingter
  Strafnachsicht (§ 50 Abs 1 Satz 2) und die Anordnung nach Entlassung aus vorbeugenden Maßnahmen.
* Die Probezeit bei vorbeugenden Maßnahmen (§ 48 Abs 2) und die Rechtsfolge der Endgültigkeit (§ 48 Abs 3).
* Die Berichtspflicht über die Tätigkeit des Bewährungshelfers im Übrigen (§ 20 Abs 2 Z 1 und 2, Abs 3 bis 5 BewHG, § 52 Abs 2 Z 4 StGB).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BewHG.Anordnung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.StVG.Strafzeit

/-- Die Freiheitsstrafe, aus der entlassen wird: zeitlich (mit der verhängten Strafzeit) oder lebenslang. -/
inductive Strafe where
  /-- Zeitliche Freiheitsstrafe. -/
  | zeitlich (s : Strafzeit)
  /-- Lebenslange Freiheitsstrafe. -/
  | lebenslang
  deriving DecidableEq, Repr

/-- Die Tatsachen einer bedingten Entlassung, auf die § 50 Abs 2 StGB abstellt. -/
structure Entlassung where
  /-- Die verhängte Strafe. -/
  strafe : Strafe
  /-- Z 1: Die bedingte Entlassung erfolgt vor Verbüßung von zwei Dritteln der Freiheitsstrafe. -/
  vorZweiDrittel : Bool := false
  /-- Z 2: Die Strafe wurde wegen einer vor Vollendung des 21. Lebensjahres begangenen Tat verhängt. -/
  tatVor21 : Bool := false
  /-- Z 2a: Die Strafe wurde wegen einer strafbaren Handlung gegen die sexuelle Integrität und Selbstbestimmung verhängt. -/
  sexualdelikt : Bool := false
  deriving DecidableEq, Repr

/-- Z 3: Die Freiheitsstrafe ist eine mehr als fünfjährige (60 Monate; Strafzeit über 60 Monate). Lebenslange Strafen zählen hier nicht (sie fallen unter Z 4). -/
def Entlassung.ueberFuenfJahre (e : Entlassung) : Bool :=
  match e.strafe with
  | .zeitlich s => s.uebersteigt 60
  | .lebenslang => false

/-- Z 4: Die Strafe ist lebenslang. -/
def Entlassung.istLebenslang (e : Entlassung) : Bool :=
  match e.strafe with
  | .zeitlich _ => false
  | .lebenslang => true

/-- Wie verbindlich die Anordnung ist (§ 50 Abs 1 und 2 StGB). -/
inductive Pflicht where
  /-- Stets anzuordnen, ein Absehen sieht das Gesetz nicht vor (Z 2a, 3, 4 oder mehr, siehe Befund). -/
  | stets
  /-- Stets anzuordnen, außer wenn anzunehmen ist, dass der Rechtsbrecher auch ohne Anordnung keine weiteren strafbaren Handlungen begeht (nur Z 1 und 2). -/
  | stetsAusserEntbehrlich
  /-- Keine Ziffer des Abs 2 trifft zu: Anordnung nur, soweit notwendig oder zweckmäßig (Abs 1). -/
  | nachErmessen
  deriving DecidableEq, Repr

/-- § 50 Abs 2 StGB: Die Verbindlichkeit der Anordnung bei bedingter Entlassung. Z 2a, 3 und 4 verbieten das Absehen; es gilt nur in den Fällen der Z 1 bis 2, und nur, wenn keine der anderen Ziffern zutrifft (Lesart). -/
def pflicht (e : Entlassung) : Pflicht :=
  if e.istLebenslang || e.ueberFuenfJahre || e.sexualdelikt then .stets
  else if e.vorZweiDrittel || e.tatVor21 then .stetsAusserEntbehrlich
  else .nachErmessen

/-- Die Entscheidung des Gerichts über die Anordnung. -/
inductive Folge where
  /-- Bewährungshilfe ist anzuordnen. -/
  | anzuordnen
  /-- Bewährungshilfe ist nicht anzuordnen. -/
  | nichtAnzuordnen
  deriving DecidableEq, Repr

/-- § 50 Abs 1 und 2 StGB: Die Entscheidung. `entbehrlich` ist die Annahme des Gerichts, der Rechtsbrecher begehe auch ohne Anordnung keine weiteren strafbaren Handlungen (Abs 2 Satz 2);
    `notwendig` die Wertung, die Anordnung sei notwendig oder zweckmäßig (Abs 1). Beide sind Parameter. -/
def anordnung (e : Entlassung) (entbehrlich notwendig : Bool) : Folge :=
  match pflicht e with
  | .stets => .anzuordnen
  | .stetsAusserEntbehrlich => if entbehrlich then .nichtAnzuordnen else .anzuordnen
  | .nachErmessen => if notwendig then .anzuordnen else .nichtAnzuordnen

/-- § 50 Abs 3 Satz 2 StGB: Das Ende der Mindestdauer, wenn das Gesetz eine vorschreibt: bei lebenslanger Strafe der erste Tag nach den ersten drei Jahren, bei einer Strafe über fünf Jahre nach
    dem ersten Jahr; jeweils ab der Entlassung (der Entlassungstag zählt als erster Tag; Lesart). Sonst keine Mindestdauer. -/
def mindestEnde (e : Entlassung) (entlassung : Datum) : Option Tag :=
  if e.istLebenslang then some (Datum.toTag (plusJahre entlassung 3))
  else if e.ueberFuenfJahre then some (Datum.toTag (plusJahre entlassung 1))
  else none

/-- Das Ergebnis der Prüfung der vom Gericht bestimmten Dauer. -/
inductive Dauer where
  /-- Zulässig; die Anordnung wirkt bis zum angegebenen Tag (dem ersten Tag, an dem sie nicht mehr gilt). -/
  | zulaessig (bis : Tag)
  /-- Zu kurz: Das Gesetz verlangt mindestens eine Dauer bis zum angegebenen Tag. -/
  | zuKurz (mindestens : Tag)
  deriving DecidableEq, Repr

/-- § 50 Abs 3 StGB: Bis wann die Anordnung wirkt: bis zum vom Gericht bestimmten Ende, höchstens bis zum Ende der Probezeit (beides als erster Tag nach dem Zeitraum). -/
def wirksamBis (gerichtEnde probezeitEnde : Tag) : Tag := min gerichtEnde probezeitEnde

/-- § 50 Abs 3 StGB: Die Prüfung der Dauer. Wirkt die Anordnung (nach Kürzung auf die Probezeit) kürzer als die Mindestdauer, ist sie zu kurz. -/
def pruefeDauer (e : Entlassung) (entlassung : Datum) (gerichtEnde probezeitEnde : Tag) : Dauer :=
  match mindestEnde e entlassung with
  | some m => if wirksamBis gerichtEnde probezeitEnde < m then .zuKurz m else .zulaessig (wirksamBis gerichtEnde probezeitEnde)
  | none => .zulaessig (wirksamBis gerichtEnde probezeitEnde)

/-- § 52 Abs 3 Satz 2 StGB: Die Jahresprüfung gilt „in den Fällen des § 50 Abs. 2 Z 1 bis 3“, also bei Z 1, 2, 2a und 3 (Lesart zu Z 2a, siehe Rechtsprechung). -/
def jahrespruefung (e : Entlassung) : Bool := e.vorZweiDrittel || e.tatVor21 || e.sexualdelikt || e.ueberFuenfJahre

/-- § 52 Abs 3 Satz 2 StGB: Der Tag, der dem Entlassungstag nach der Jahreszahl entspricht (`plusJahre`, Klemmung; Lesart): ab dann ist „nach Ablauf eines Jahres seit der Entlassung“ zu entscheiden. Ob erst der
    Folgetag zählt, sagt das Gesetz nicht. -/
def jahrespruefungTag (entlassung : Datum) : Tag := Datum.toTag (plusJahre entlassung 1)

/-- § 20 Abs 2 Z 3 BewHG: Der Tag, der dem Tag der Anordnung nach der Monatszahl sechs entspricht (`plusMonate`, Klemmung; Lesart): „sechs Monate nach Anordnung“ ist der Bericht fällig. -/
def ersterBericht (anordnung : Datum) : Tag := Datum.toTag (plusMonate anordnung 6)

/-- Die Regel des § 48 Abs 1 StGB über die Probezeit bei bedingter Entlassung. -/
inductive ProbezeitRegel where
  /-- Die Probezeit beträgt genau so viele Jahre. -/
  | fest (jahre : Nat)
  /-- Die Probezeit ist vom Gericht innerhalb des Rahmens (von, bis; Jahre) zu bemessen. -/
  | rahmen (von bis : Nat)
  deriving DecidableEq, Repr

/-- § 48 Abs 1 StGB: Die Probezeit. `strafrest` ist der bedingt erlassene Strafrest, `behandlung` ob die Fortsetzung einer Behandlung nach § 51 Abs 3 StGB notwendig ist.
    Lebenslang: zehn Jahre; Strafrest über drei Jahre oder Sexualdelikt mit Strafe über einem Jahr: fünf Jahre; mit Behandlung ein bis fünf, sonst ein bis drei Jahre. -/
def probezeit (strafe : Strafe) (strafrest : Strafzeit) (sexualdelikt behandlung : Bool) : ProbezeitRegel :=
  match strafe with
  | .lebenslang => .fest 10
  | .zeitlich s =>
    if strafrest.uebersteigt 36 || (sexualdelikt && s.uebersteigt 12) then .fest 5
    else if behandlung then .rahmen 1 5
    else .rahmen 1 3

/-- Die Untergrenze der Probezeit in Jahren. -/
def ProbezeitRegel.untergrenze : ProbezeitRegel → Nat
  | .fest j => j
  | .rahmen v _ => v

/-- Die Obergrenze der Probezeit in Jahren. -/
def ProbezeitRegel.obergrenze : ProbezeitRegel → Nat
  | .fest j => j
  | .rahmen _ b => b

/-- Bei Z 2a, 3 und 4 ist die Anordnung stets verbindlich, ein Absehen gibt es nicht (ausgewiesen: entfaltet die Definition). -/
theorem stets_bei_z2a_z3_z4 (e : Entlassung) (h : e.istLebenslang = true ∨ e.ueberFuenfJahre = true ∨ e.sexualdelikt = true) :
    pflicht e = .stets := by
  unfold pflicht
  rcases h with h | h | h <;> simp [h]

/-- Ein Absehen ist nur möglich, wenn keine der Ziffern 2a, 3 und 4 zutrifft und Z 1 oder Z 2 vorliegt (ausgewiesen: entfaltet die Definition). -/
theorem absehen_nur_bei_z1_z2 (e : Entlassung) (h : pflicht e = .stetsAusserEntbehrlich) :
    e.istLebenslang = false ∧ e.ueberFuenfJahre = false ∧ e.sexualdelikt = false ∧ (e.vorZweiDrittel = true ∨ e.tatVor21 = true) := by
  unfold pflicht at h
  split at h
  · simp at h
  · rename_i hn
    split at h
    · rename_i hz
      simp at hn
      simp only [Bool.or_eq_true] at hz
      simp [hn, hz]
    · simp at h

/-- Wer mehrere Ziffern erfüllt, von denen eine das Absehen ausschließt, erhält `Pflicht.stets` (Lesart des Zusammentreffens). -/
theorem stets_geht_vor (e : Entlassung) (_hz : e.vorZweiDrittel = true) (h : e.ueberFuenfJahre = true) : pflicht e = .stets :=
  stets_bei_z2a_z3_z4 e (Or.inr (Or.inl h))

/-- Bei `Pflicht.stets` ist Bewährungshilfe immer anzuordnen, ganz gleich, was das Gericht über Entbehrlichkeit oder Zweckmäßigkeit annimmt (ausgewiesen: entfaltet die Definition). -/
theorem stets_ordnet_immer_an (e : Entlassung) (h : pflicht e = .stets) (b n : Bool) : anordnung e b n = .anzuordnen := by
  unfold anordnung
  rw [h]

/-- Ohne zutreffende Ziffer entscheidet die Wertung nach Abs 1: Hält das Gericht die Anordnung nicht für notwendig oder zweckmäßig, wird keine angeordnet (ausgewiesen: entfaltet die Definition). -/
theorem ermessen_ohne_notwendigkeit_keine_anordnung (e : Entlassung) (h : pflicht e = .nachErmessen) (b : Bool) :
    anordnung e b false = .nichtAnzuordnen := by
  unfold anordnung
  rw [h]
  simp

/-- Bei Z 1 und 2 ist die Anordnung nur dann nicht zu treffen, wenn das Gericht sie für entbehrlich hält (ausgewiesen: entfaltet die Definition). -/
theorem absehen_nur_wenn_entbehrlich (e : Entlassung) (h : pflicht e = .stetsAusserEntbehrlich) (n : Bool) :
    anordnung e false n = .anzuordnen := by
  unfold anordnung
  rw [h]
  simp

/-- Die Anordnung wirkt nie über das Ende der Probezeit hinaus (ausgewiesen: entfaltet die Definition). -/
theorem wirksam_nie_ueber_probezeit (g p : Tag) : wirksamBis g p ≤ p := by
  unfold wirksamBis
  exact Nat.min_le_right g p

/-- Eine zulässige Dauer reicht nie über die Probezeit und nie über die gerichtliche Bestimmung hinaus (ausgewiesen: entfaltet die Definition). -/
theorem zulaessig_nie_ueber_grenzen (e : Entlassung) (d : Datum) (g p b : Tag) (h : pruefeDauer e d g p = .zulaessig b) :
    b ≤ p ∧ b ≤ g := by
  unfold pruefeDauer at h
  have h1 : wirksamBis g p ≤ p := wirksam_nie_ueber_probezeit g p
  have h2 : wirksamBis g p ≤ g := Nat.min_le_left g p
  split at h
  · split at h
    · simp at h
    · simp at h
      subst h
      exact ⟨h1, h2⟩
  · simp at h
    subst h
    exact ⟨h1, h2⟩

/-- Zu kurz ist die Anordnung nur dort, wo das Gesetz eine Mindestdauer vorschreibt, und dann wirkt sie tatsächlich kürzer als diese (ausgewiesen: entfaltet die Definition). -/
theorem zu_kurz_unter_mindestdauer (e : Entlassung) (d : Datum) (g p m : Tag) (h : pruefeDauer e d g p = .zuKurz m) :
    mindestEnde e d = some m ∧ wirksamBis g p < m := by
  unfold pruefeDauer at h
  split at h
  · rename_i m' hm
    split at h
    · rename_i hlt
      simp at h
      subst h
      exact ⟨hm, hlt⟩
    · simp at h
  · simp at h

/-- Ohne Mindestdauer ist jede Dauer zulässig (bis zur Grenze nach Abs 3; ausgewiesen: entfaltet die Definition). -/
theorem ohne_mindestdauer_zulaessig (e : Entlassung) (d : Datum) (g p : Tag) (h : mindestEnde e d = none) :
    pruefeDauer e d g p = .zulaessig (wirksamBis g p) := by
  unfold pruefeDauer
  rw [h]

/-- Bei lebenslanger Strafe gibt es keine Jahresprüfung nach § 52 Abs 3, solange nicht zugleich Z 1 bis 3 zutrifft (ausgewiesen: entfaltet die Definition). -/
theorem keine_jahrespruefung_bei_lebenslang (e : Entlassung) (hl : e.istLebenslang = true) (h1 : e.vorZweiDrittel = false)
    (h2 : e.tatVor21 = false) (h2a : e.sexualdelikt = false) : jahrespruefung e = false := by
  unfold jahrespruefung
  have h3 : e.ueberFuenfJahre = false := by
    unfold Entlassung.istLebenslang at hl
    unfold Entlassung.ueberFuenfJahre
    split at hl <;> simp_all
  simp [h1, h2, h2a, h3]

/-- Bei einer lebenslangen Strafe beträgt die Probezeit zehn Jahre (ausgewiesen: entfaltet die Definition). -/
theorem probezeit_lebenslang_zehn (r : Strafzeit) (s b : Bool) : probezeit .lebenslang r s b = .fest 10 := rfl

/-- Die Probezeit beträgt nie weniger als ein Jahr (ausgewiesen: entfaltet die Definition). -/
theorem probezeit_mindestens_ein_jahr (st : Strafe) (r : Strafzeit) (s b : Bool) : 1 ≤ (probezeit st r s b).untergrenze := by
  unfold probezeit
  cases st with
  | lebenslang => simp [ProbezeitRegel.untergrenze]
  | zeitlich x =>
    repeat' split
    all_goals simp_all [ProbezeitRegel.untergrenze]

/-- Die Probezeit beträgt nie mehr als zehn Jahre (ausgewiesen: entfaltet die Definition). -/
theorem probezeit_hoechstens_zehn (st : Strafe) (r : Strafzeit) (s b : Bool) : (probezeit st r s b).obergrenze ≤ 10 := by
  unfold probezeit
  cases st with
  | lebenslang => simp [ProbezeitRegel.obergrenze]
  | zeitlich x =>
    repeat' split
    all_goals simp_all [ProbezeitRegel.obergrenze]

/-- Die Untergrenze liegt nie über der Obergrenze (ausgewiesen: entfaltet die Definition). -/
theorem probezeit_rahmen_geordnet (st : Strafe) (r : Strafzeit) (s b : Bool) :
    (probezeit st r s b).untergrenze ≤ (probezeit st r s b).obergrenze := by
  unfold probezeit
  cases st with
  | lebenslang => simp [ProbezeitRegel.untergrenze, ProbezeitRegel.obergrenze]
  | zeitlich x =>
    repeat' split
    all_goals simp_all [ProbezeitRegel.untergrenze, ProbezeitRegel.obergrenze]

/-- Beispiele zur Anordnung: Bei sechs Jahren (72 Monate) ist Bewährungshilfe stets anzuordnen; bei zwei Jahren und Entlassung nach zwei Dritteln ohne weitere Merkmale entscheidet die Wertung nach
    Abs 1; bei Entlassung vor zwei Dritteln darf das Gericht nur absehen, wenn es die Anordnung für entbehrlich hält; ein Sexualdelikt lässt kein Absehen zu; lebenslang ist stets anzuordnen. -/
theorem anordnung_beispiele :
    pflicht { strafe := .zeitlich { monate := 72 } } = .stets ∧
    pflicht { strafe := .zeitlich { monate := 60 } } = .nachErmessen ∧
    pflicht { strafe := .zeitlich { monate := 60, tage := 1 } } = .stets ∧
    pflicht { strafe := .zeitlich { monate := 24 }, vorZweiDrittel := true } = .stetsAusserEntbehrlich ∧
    anordnung { strafe := .zeitlich { monate := 24 }, vorZweiDrittel := true } true false = .nichtAnzuordnen ∧
    anordnung { strafe := .zeitlich { monate := 24 }, vorZweiDrittel := true } false false = .anzuordnen ∧
    anordnung { strafe := .zeitlich { monate := 24 }, sexualdelikt := true } true false = .anzuordnen ∧
    anordnung { strafe := .lebenslang } true false = .anzuordnen ∧
    anordnung { strafe := .zeitlich { monate := 12 } } false false = .nichtAnzuordnen ∧
    anordnung { strafe := .zeitlich { monate := 12 } } false true = .anzuordnen := by
  decide

/-- Beispiele zur Dauer: Entlassung am 10. März 2026 aus 72 Monaten: Mindestdauer bis 10. März 2027; ein Gericht, das bis 30. September 2026 anordnet, ist zu kurz; bis 10. März 2027 oder länger bei einer
    Probezeit bis 10. März 2029 zulässig. Bei lebenslang verlangt das Gesetz drei Jahre, bis 10. März 2029; eine Probezeit bis 10. März 2036 begrenzt nach oben. Eine Strafe von 60 Monaten hat keine Mindestdauer. -/
theorem dauer_beispiele :
    pruefeDauer { strafe := .zeitlich { monate := 72 } } ⟨2026, 3, 10⟩ (tagNr 2026 9 30) (tagNr 2029 3 10) = .zuKurz (tagNr 2027 3 10) ∧
    pruefeDauer { strafe := .zeitlich { monate := 72 } } ⟨2026, 3, 10⟩ (tagNr 2027 3 10) (tagNr 2029 3 10) = .zulaessig (tagNr 2027 3 10) ∧
    pruefeDauer { strafe := .zeitlich { monate := 72 } } ⟨2026, 3, 10⟩ (tagNr 2031 3 10) (tagNr 2029 3 10) = .zulaessig (tagNr 2029 3 10) ∧
    pruefeDauer { strafe := .lebenslang } ⟨2026, 3, 10⟩ (tagNr 2028 3 10) (tagNr 2036 3 10) = .zuKurz (tagNr 2029 3 10) ∧
    pruefeDauer { strafe := .lebenslang } ⟨2026, 3, 10⟩ (tagNr 2029 3 10) (tagNr 2036 3 10) = .zulaessig (tagNr 2029 3 10) ∧
    pruefeDauer { strafe := .zeitlich { monate := 60 } } ⟨2026, 3, 10⟩ (tagNr 2026 6 10) (tagNr 2029 3 10) = .zulaessig (tagNr 2026 6 10) := by
  decide

/-- Beispiele zu Jahresprüfung und Bericht: Die Jahresprüfung gilt bei Entlassung nach Z 1 bis 3, nicht bei lebenslang allein; am 10. März 2026 Entlassene sind am 10. März 2027 zu prüfen; der Bericht bei
    Anordnung am 31. August 2026 ist am 28. Februar 2027 fällig (Klemmung). -/
theorem bericht_beispiel :
    jahrespruefung { strafe := .zeitlich { monate := 24 }, vorZweiDrittel := true } = true ∧
    jahrespruefung { strafe := .zeitlich { monate := 72 } } = true ∧
    jahrespruefung { strafe := .zeitlich { monate := 24 }, sexualdelikt := true } = true ∧
    jahrespruefung { strafe := .zeitlich { monate := 24 } } = false ∧
    jahrespruefung { strafe := .lebenslang } = false ∧
    jahrespruefungTag ⟨2026, 3, 10⟩ = tagNr 2027 3 10 ∧
    ersterBericht ⟨2026, 8, 31⟩ = tagNr 2027 2 28 := by
  decide

/-- Beispiele zur Probezeit: lebenslang zehn Jahre; Strafrest vier Jahre fünf Jahre; Strafrest zwei Jahre ein bis drei Jahre, mit Behandlung ein bis fünf; Sexualdelikt bei Strafe von 13 Monaten fünf Jahre,
    bei zwölf Monaten (nicht mehr als ein Jahr) ein bis drei Jahre. -/
theorem probezeit_beispiele :
    probezeit .lebenslang { monate := 0 } false false = .fest 10 ∧
    probezeit (.zeitlich { monate := 72 }) { monate := 48 } false false = .fest 5 ∧
    probezeit (.zeitlich { monate := 36 }) { monate := 24 } false false = .rahmen 1 3 ∧
    probezeit (.zeitlich { monate := 36 }) { monate := 24 } false true = .rahmen 1 5 ∧
    probezeit (.zeitlich { monate := 13 }) { monate := 6 } true false = .fest 5 ∧
    probezeit (.zeitlich { monate := 12 }) { monate := 6 } true false = .rahmen 1 3 := by
  decide

end AustrianLawLean.BewHG.Anordnung
