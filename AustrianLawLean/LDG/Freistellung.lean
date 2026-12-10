import AustrianLawLean.LDG.Berufsschule

/-!
# Landeslehrer: Sonderurlaub, Karenzurlaub, Pflegekarenz, Sabbatical und Pflegefreistellung (§§ 57, 58, 58c, 58d, 59 LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 57 (`NOR40031365`), § 58 (`NOR40212429`), § 58c (`NOR40160320`), § 58d (`NOR40229821`), § 59 (`NOR40249591`). Alle fünf lauten in den Fassungen vom 2. Jänner 2027,
2. September 2027 und 2. September 2029 gleich (mit `--datum` geprüft); eine kundgemachte künftige Fassung gibt es nicht.

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`.

Zitate:
* **§ 57 Abs 1, 3 und 4 LDG:** „Dem Landeslehrer kann auf sein Ansuchen aus wichtigen persönlichen oder familiären Gründen, zur Fortbildung oder aus einem sonstigen besonderen Anlaß ein Sonderurlaub gewährt
  werden.“ „Der Sonderurlaub darf nur gewährt werden, wenn keine zwingenden dienstlichen Erfordernisse entgegenstehen, und darf die dem Anlaß angemessene Dauer nicht übersteigen. (4) Die Gesamtdauer der für ein
  Kalenderjahr gewährten Sonderurlaube darf das Ausmaß der auf zwölf Wochen entfallenden regelmäßigen Dienstzeit des Landeslehrers nicht übersteigen.“
* **§ 58 Abs 1 und 3 LDG:** „Dem Landeslehrer kann auf Antrag ein Urlaub unter Entfall der Bezüge (Karenzurlaub) gewährt werden, sofern nicht zwingende dienstliche Gründe entgegenstehen.“ „Ein Karenzurlaub endet
  spätestens mit Ablauf des Kalendermonates, in dem er gemeinsam mit früheren Karenzurlauben oder Freistellungen nach § 160 Abs. 2 BDG 1979 eine Gesamtdauer von zehn Jahren erreicht.“
* **§ 58 Abs 4 LDG:** „Abs. 3 gilt nicht für Karenzurlaube, 1. die zur Betreuung a) eines eigenen Kindes, b) eines Wahl- oder Pflegekindes oder c) eines sonstigen Kindes, das dem Haushalt des Landeslehrers
  angehört und für dessen Unterhalt überwiegend er und (oder) sein Ehegatte aufkommen, längstens bis zum Beginn der Schulpflicht des betreffenden Kindes gewährt worden sind, 2. auf die ein Rechtsanspruch
  besteht oder 3. die kraft Gesetzes eintreten.“
* **§ 58c Abs 1a LDG:** „Ein Karenzurlaub gemäß Abs. 1 Z 3 hat mindestens einen Monat und höchstens drei Monate zu dauern und ist für jede zu betreuende Angehörige oder jeden zu betreuenden Angehörigen
  grundsätzlich nur einmal zulässig. Bei einer Erhöhung des Pflegebedarfs um zumindest eine Pflegegeldstufe (§ 9 Abs. 4 BPGG) ist jedoch einmalig eine neuerliche Gewährung einer Pflegekarenz auf Antrag zulässig.“
* **§ 58c Abs 1 Z 1 (Ende), Abs 3 und 4 LDG:** „längstens jedoch bis zur Vollendung des 40. Lebensjahres des Kindes“. „Beträgt die beabsichtigte Dauer des Karenzurlaubs gemäß Abs. 1 Z 1 oder 2 mehr als drei Monate, ist
  der Antrag auf Gewährung des Karenzurlaubs spätestens zwei Monate vor dem gewollten Wirksamkeitsbeginn zu stellen. (4) Der Landeslehrer hat den Wegfall einer der Voraussetzungen für die Karenzierung (Abs. 1 und 2)
  innerhalb von zwei Wochen zu melden.“
* **§ 58d Abs 1 LDG (Sabbatical):** „Der Landeslehrer kann auf Antrag ein Schuljahr gegen anteilige Bezugskürzung innerhalb einer Rahmenzeit von zwei bis fünf vollen Schuljahren vom Dienst freigestellt werden, wenn
  1. keine wichtigen dienstlichen Gründe entgegenstehen und 2. ein Dienstverhältnis als Landeslehrer bereits zumindest seit fünf Jahren besteht. Als Schuljahr gilt der Zeitraum vom 1. September bis zum 31. August.“
* **§ 58d Abs 3 Satz 1 LDG:** „Die Freistellung darf im Falle einer zwei- oder dreijährigen Rahmenzeit erst nach Zurücklegung einer einjährigen und im Falle einer vier- oder fünfjährigen Rahmenzeit erst nach
  Zurücklegung einer zweijährigen Dienstleistungszeit angetreten werden.“
* **§ 59 Abs 1 Z 3 LDG:** „wegen der Begleitung seines erkrankten Kindes, Wahl- oder Pflegekindes, Stiefkindes oder des Kindes der Person, mit der er in Lebensgemeinschaft lebt, bei einem stationären Aufenthalt in einer
  Heil- und Pflegeanstalt, sofern das Kind das zehnte Lebensjahr noch nicht vollendet hat.“
* **§ 59 Abs 3 LDG:** „Die Pflegefreistellung eines Landeslehrers darf 1. an allgemein bildenden Pflichtschulen je Schuljahr den sechsunddreißigsten Teil seiner Jahresstunden für die Unterrichtsverpflichtung gemäß
  § 43 Abs. 1 Z 1 und 2. an Berufsschulen je Schuljahr a) 23 Wochenstunden in den Fällen des § 52 Abs. 1 Z 1 und 2 sowie des § 53 Abs. 2, b) 24,25 Wochenstunden in den Fällen des § 52 Abs. 1 Z 3 und c) 22
  Wochenstunden im Fall des § 53 Abs. 1 nicht übersteigen.“
* **§ 59 Abs 4 LDG:** „Darüber hinaus besteht – unbeschadet des § 57 – Anspruch auf Pflegefreistellung bis zum Höchstausmaß gemäß Abs. 3 im Schuljahr, wenn der Landeslehrer 1. den Anspruch auf Pflegefreistellung
  nach Abs. 1 verbraucht hat und 2. wegen der notwendigen Pflege seines im gemeinsamen Haushalt lebenden erkrankten Kindes“ „das das zwölfte Lebensjahr noch nicht überschritten hat oder für das erhöhte
  Familienbeihilfe im Sinne des § 8 Abs. 4 des Familienlastenausgleichsgesetzes 1967, BGBl. Nr. 376/1967, gewährt wird, an der Dienstleistung neuerlich oder weiterhin verhindert ist.“
* **§ 59 Abs 9 LDG:** „Die Pflegefreistellung ist in vollen Unterrichtsstunden zu verbrauchen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §58" --gericht Vwgh --text` (51 Treffer, die ersten zehn gelesen) `"LDG 1984 §57"` (5 Treffer, alle gelesen: Sonderurlaub ist eine Ermessensentscheidung, die Einstiegsvoraussetzung „wichtiger Grund“ ist striktrechtlich auszulegen, VwGH 2005/12/0239; ohne Zahlen, deshalb Parameter `zwingendeErfordernisse`) und `"LDG 1984 §59"` (0 Treffer).
* **VwGH 2008/12/0171 (ECLI:AT:VWGH:2009:2008120171.X01, Stammrechtssatz):** „Eine Ermessensentscheidung gemäß § 58 Abs. 1 LDG 1984 besteht in einer Abwägung der für bzw. gegen die Gewährung des Karenzurlaubes
  sprechenden dienstlichen bzw. privaten Interessen. Dabei sind im Bescheid die für bzw. gegen die Gewährung des Karenzurlaubes sprechenden Interessen darzustellen und sodann gegeneinander abzuwägen, wobei in Ansehung
  der Gewichtung dieser Interessen ein Ermessensspielraum der Behörde besteht“. Das Modell nimmt deshalb die Gewährung des Karenzurlaubs nach Abs 1 nicht als Ergebnis, sondern prüft nur die zahlenmäßigen Grenzen (`LDG.Freistellung.karenzEnde`).
* **VwGH Ra 2014/12/0022 (ECLI:AT:VWGH:2015:RA2014120022.L01):** „Die Bewilligung eines Karenzurlaubes iSd § 58 Abs. 1 LDG 1984 hat zur Folge, dass aus dem Grunde des § 58a Abs. 1 LDG 1984 eine Berücksichtigung der
  diesbezüglichen Zeiten gemäß § 115f Abs. 2 Z. 1 LDG 1984 ausgeschlossen sind.“ Die Anrechnung der Karenzzeiten auf zeitabhängige Rechte ist nicht modelliert.

## Befunde

* **Sonderurlaub (`sonderurlaub_grenze`):** Höchstens zwölf Wochen der regelmäßigen Dienstzeit je Kalenderjahr; gerade erreicht ist zulässig, eine Stunde mehr nicht.
* **Karenzurlaub (`karenz_ende_beispiele`):** Er endet spätestens mit Ablauf des Kalendermonats, in dem er mit früheren Karenzurlauben zusammen zehn Jahre erreicht: bei Beginn am 15. 9. 2026 und 60 früheren Monaten
  am 30. 9. 2031 (der Tag, an dem die zehn Jahre erreicht sind, ist der 14. 9. 2031), bei Beginn am 1. 9. 2026 am 31. 8. 2031. Für Kinderbetreuung bis zum Schulbeginn, bei Rechtsanspruch und kraft Gesetzes gibt es die Grenze nicht.
* **Pflegekarenz (`pflegekarenz_grenzen`):** Die Pflegekarenz für demenziell erkrankte oder minderjährige Angehörige dauert ein bis drei Monate; mehr als drei Monate verlangen einen Antrag zwei Monate vor dem Beginn; für ein
  behindertes Kind höchstens bis zur Vollendung des 40. Lebensjahres.
* **Sabbatical (`sabbatical_grenzen`):** Die Freistellung (ein Schuljahr) liegt frühestens im zweiten Schuljahr einer zwei- oder dreijährigen und im dritten einer vier- oder fünfjährigen Rahmenzeit, spätestens im letzten Schuljahr
  der Rahmenzeit; das Dienstverhältnis muss zum Antrag seit fünf Jahren bestehen.
* **Pflegefreistellung (`pflegefreistellung_hoechstausmass`, `berufsschule_wie_lehrverpflichtung`):** Bei Unterrichtsverpflichtung 792 Jahresstunden 22, bei 756 21, bei 720 20 Stunden je Schuljahr (ein Sechsunddreißigstel);
  an Berufsschulen 23, 24,25 und 22 Wochenstunden, das sind genau die Lehrverpflichtungen nach `LDG.Berufsschule.lehrverpflichtung`.
* **Zweites Kontingent (`kind_zwoelf_lesarten`):** Das Kind darf das zwölfte Lebensjahr noch nicht überschritten haben, es sei denn, für das Kind wird erhöhte Familienbeihilfe bezogen; die beiden Lesarten von „überschritten“
  unterscheiden sich um ein Jahr (Lesart A: bis Vollendung des zwölften Lebensjahres, Lesart B: bis Vollendung des dreizehnten). **Lesart, Issue-Kandidat.**

**Annahmen und Lesarten:**
* Sonderurlaub: Die Grenze (zwölf Wochen der regelmäßigen Dienstzeit) rechnet das Modell in Stunden (`dienstzeitWoche` mal zwölf); wie die regelmäßige Dienstzeit einer Landeslehrperson mit Jahresnorm zu einer Wochenzahl wird, regelt der Text nicht.
* Karenzurlaub: Die früheren Karenzurlaube werden in vollen Monaten angegeben; der Tag, an dem zehn Jahre erreicht sind, ist der Vortag des Tages gleicher Benennung 120 Monate nach dem Beginn (nach Abzug der früheren Monate), das Ende der
  Monatsletzte dieses Tages. **Lesart.** Bruchteile von Monaten bei früheren Karenzurlauben rechnet das Modell nicht.
* § 58d Abs 1 Z 2: Das Dienstverhältnis muss am Tag des Antrags (Lesart) seit fünf Jahren bestehen (Tag gleicher Benennung, `Grundlagen.Datum.plusJahre`).
* § 59: „Den sechsunddreißigsten Teil seiner Jahresstunden“ wird mit Abs 9 (volle Unterrichtsstunden) abgerundet; für 720, 756, 792 geht es auf. Die Anrechnung der Verwaltungstätigkeit (Abs 7) und die Umrechnung bei Änderung des Stundenausmaßes (Abs 8) sind nicht modelliert.
* § 58c Abs 1a: „mindestens einen Monat und höchstens drei Monate“ rechnet das Modell in ganzen Monaten (`dauerMonate`); wie Teilmonate oder Dauern über Monatsgrenzen zu zählen sind, regelt der Text nicht. „Grundsätzlich nur einmal“:
  das Modell kennt keine weiteren Ausnahmen als die Erhöhung des Pflegebedarfs um eine Pflegegeldstufe (einmalig). **Lesart.**
* § 58c Abs 3: Der Antrag ist rechtzeitig, wenn der Tag gleicher Benennung zwei Monate nach der Antragstellung nicht nach dem Wirksamkeitsbeginn liegt (wie bei `LDG.Lehrverpflichtung.antragRechtzeitig`).
* § 58c Abs 4: Zwei Wochen nach dem Wegfall: 14 Tage nach dem Tag des Wegfalls, ohne Verschiebung nach § 33 Abs 2 AVG (ob er gilt, ist offen). **Lesart.**

## Nicht modelliert

* Die Anrechnung von Karenzzeiten auf Rechte, die von der Dauer des Dienstverhältnisses abhängen (§ 58a), Frühkarenz (§ 58e), Außerdienststellung und Dienstfreistellung (§§ 15, 59a ff).
* Die Vergütung bei Sabbatical (anteilige Bezugskürzung, Gehaltsgesetz), die Vertretungsprüfung (§ 58d Abs 2), das Ende des Sabbaticals (Abs 6) und der Widerruf (Abs 5).
* Das Ermessen der Behörde bei Sonderurlaub und Karenzurlaub (Wertung: Parameter `zwingendeErfordernisse`).
* Pflegefreistellung bei Verhinderung wegen Pflege naher Angehöriger im Einzelnen (Abs 1 Z 1, Abs 2), Berufsschul-Verwaltungstätigkeit (Abs 7), Leiter (Abs 10), Sonderpflegefreistellung (Abs 11).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Freistellung

open Grundlagen
open Grundlagen.Datum
open BDG.Ruhestand

/-! ## Sonderurlaub (§ 57 LDG) -/

/-- Ergebnis der Prüfung eines Sonderurlaubs. -/
inductive Sonderurlaub where
  /-- Die zahlenmäßigen Grenzen sind eingehalten. -/
  | zulaessig
  /-- Zwingende dienstliche Erfordernisse stehen entgegen (Abs 3, Wertung). -/
  | zwingendeErfordernisse
  /-- Die Gesamtdauer im Kalenderjahr überschreitet die zwölf Wochen um so viele Stunden (Abs 4). -/
  | gesamtdauerUeberschritten (ueberStunden : Nat)
  deriving DecidableEq, Repr

/-- § 57 Abs 3 und 4: Prüfung. `bisherStunden` und `neuStunden` sind die Stunden regelmäßiger Dienstzeit der im Kalenderjahr schon gewährten und des beantragten Sonderurlaubs, `dienstzeitWoche` die
    regelmäßige wöchentliche Dienstzeit in Stunden (Lesart: zwölf Wochen sind zwölf mal diese). -/
def sonderurlaub (zwingendeErfordernisse : Bool) (bisherStunden neuStunden dienstzeitWoche : Nat) : Sonderurlaub :=
  if zwingendeErfordernisse then .zwingendeErfordernisse
  else if 12 * dienstzeitWoche < bisherStunden + neuStunden then .gesamtdauerUeberschritten (bisherStunden + neuStunden - 12 * dienstzeitWoche)
  else .zulaessig

/-- Grenze: Bei 40 Wochenstunden regelmäßiger Dienstzeit sind 480 Stunden (zwölf Wochen) im Kalenderjahr zulässig, 481 nicht; zwingende Erfordernisse schließen aus. -/
theorem sonderurlaub_grenze :
    sonderurlaub false 400 80 40 = .zulaessig ∧ sonderurlaub false 400 81 40 = .gesamtdauerUeberschritten 1 ∧
    sonderurlaub true 0 8 40 = .zwingendeErfordernisse ∧ sonderurlaub false 0 0 40 = .zulaessig := by
  decide

/-! ## Karenzurlaub (§ 58 LDG) -/

/-- Das späteste Ende eines Karenzurlaubs nach Abs 3 und 4. -/
inductive Karenzende where
  /-- Er endet spätestens mit Ablauf dieses Tages (Monatsletzter). -/
  | spaetestens (tag : Datum)
  /-- Abs 4: Die Grenze von zehn Jahren gilt nicht. -/
  | keineGrenze
  deriving DecidableEq, Repr

/-- § 58 Abs 3 und 4: Das späteste Ende des Karenzurlaubs, der am `beginn` angetreten wird, wenn schon `fruehereMonate` Karenzurlaub oder Freistellung nach § 160 Abs 2 BDG zurückgelegt sind. Der Tag, an dem die zehn Jahre
    erreicht sind, ist der Vortag des Tages, der `120 - fruehereMonate` Monate nach dem Beginn dieselbe Zahl trägt; das Ende ist der Monatsletzte dieses Tages. `ausnahme` sagt, dass Abs 4 Z 1 bis 3 vorliegt
    (Kinderbetreuung bis Schulbeginn, Rechtsanspruch, kraft Gesetzes). -/
def karenzEnde (beginn : Datum) (fruehereMonate : Nat) (ausnahme : Bool) : Karenzende :=
  if ausnahme then .keineGrenze
  else .spaetestens (monatsletzter (vortag (plusMonate beginn (120 - fruehereMonate))))

/-- Beispiele: Beginn 1. 9. 2026 und 60 frühere Monate: Ende mit Ablauf 31. 8. 2031; Beginn 15. 9. 2026: 14. 9. 2031 erreicht, Ende 30. 9. 2031; ohne frühere Karenzzeit Beginn 1. 1. 2027: 31. 12. 2036;
    mit Ausnahme keine Grenze; mit 120 früheren Monaten endet er schon am Monatsletzten des Vortags des Beginns. -/
theorem karenz_ende_beispiele :
    karenzEnde ⟨2026, 9, 1⟩ 60 false = .spaetestens ⟨2031, 8, 31⟩ ∧ karenzEnde ⟨2026, 9, 15⟩ 60 false = .spaetestens ⟨2031, 9, 30⟩ ∧
    karenzEnde ⟨2027, 1, 1⟩ 0 false = .spaetestens ⟨2036, 12, 31⟩ ∧ karenzEnde ⟨2026, 9, 15⟩ 60 true = .keineGrenze ∧
    karenzEnde ⟨2026, 9, 15⟩ 120 false = .spaetestens ⟨2026, 9, 30⟩ := by
  decide

/-! ## Karenzurlaub zur Pflege (§ 58c LDG) -/

/-- Die Fälle des § 58c Abs 1. -/
inductive Pflegefall where
  /-- Z 1: im gemeinsamen Haushalt lebendes behindertes Kind mit erhöhter Familienbeihilfe, bei gänzlicher Beanspruchung der Arbeitskraft. -/
  | behindertesKind
  /-- Z 2: Person mit Pflegegeld mindestens Stufe 3 in häuslicher Umgebung, bei gänzlicher Beanspruchung der Arbeitskraft. -/
  | pflegegeldStufe3
  /-- Z 3: demenziell erkrankte oder minderjährige Person mit Pflegegeld ab Stufe 1 (Pflegekarenz, ein bis drei Monate). -/
  | demenzOderMinderjaehrig
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Pflegekarenz. -/
inductive Pflegekarenz where
  /-- Die zahlenmäßigen Voraussetzungen sind erfüllt. -/
  | zulaessig
  /-- Z 3: Die Dauer ist kürzer als ein Monat oder länger als drei Monate (Abs 1a). -/
  | dauerAusserhalbEinbisdreiMonate
  /-- Z 3: Für diese Angehörige oder diesen Angehörigen wurde schon eine Pflegekarenz gewährt und der Pflegebedarf ist nicht um eine Stufe gestiegen oder sie wurde schon zweimal gewährt (Abs 1a). -/
  | neuerlicheGewaehrungUnzulaessig
  /-- Z 1 und 2 bei mehr als drei Monaten: Der Antrag kam später als zwei Monate vor dem Wirksamkeitsbeginn (Abs 3). -/
  | antragVerspaetet
  deriving DecidableEq, Repr

/-- § 58c Abs 1a und 3: Prüfung. `dauerMonate` die beabsichtigte Dauer in Monaten, `bisherigeGewaehrungen` die schon gewährten Pflegekarenzen für dieselbe Person, `pflegebedarfGestiegen` ob der Pflegebedarf um zumindest eine
    Pflegegeldstufe gestiegen ist, `antrag` und `beginn` die Daten. -/
def pflegekarenz (fall : Pflegefall) (dauerMonate bisherigeGewaehrungen : Nat) (pflegebedarfGestiegen : Bool) (antrag beginn : Datum) : Pflegekarenz :=
  match fall with
  | .demenzOderMinderjaehrig =>
    if dauerMonate < 1 || 3 < dauerMonate then .dauerAusserhalbEinbisdreiMonate
    else if 2 ≤ bisherigeGewaehrungen || (bisherigeGewaehrungen = 1 && !pflegebedarfGestiegen) then .neuerlicheGewaehrungUnzulaessig
    else .zulaessig
  | _ =>
    if 3 < dauerMonate && !le (plusMonate antrag 2) beginn then .antragVerspaetet
    else .zulaessig

/-- Grenzen: Pflegekarenz ein Monat und drei Monate zulässig, null und vier nicht; eine zweite nur bei gestiegenem Pflegebedarf, eine dritte nie; bei Pflegegeld Stufe 3 und vier Monaten Antrag am 1. 10. 2026 für 1. 12. 2026
    rechtzeitig, am 2. 10. 2026 nicht; bei drei Monaten braucht es keine Frist. -/
theorem pflegekarenz_grenzen :
    pflegekarenz .demenzOderMinderjaehrig 1 0 false ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .zulaessig ∧
    pflegekarenz .demenzOderMinderjaehrig 3 0 false ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .zulaessig ∧
    pflegekarenz .demenzOderMinderjaehrig 0 0 false ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .dauerAusserhalbEinbisdreiMonate ∧
    pflegekarenz .demenzOderMinderjaehrig 4 0 false ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .dauerAusserhalbEinbisdreiMonate ∧
    pflegekarenz .demenzOderMinderjaehrig 2 1 false ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .neuerlicheGewaehrungUnzulaessig ∧
    pflegekarenz .demenzOderMinderjaehrig 2 1 true ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .zulaessig ∧
    pflegekarenz .demenzOderMinderjaehrig 2 2 true ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .neuerlicheGewaehrungUnzulaessig ∧
    pflegekarenz .pflegegeldStufe3 4 0 false ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ = .zulaessig ∧
    pflegekarenz .pflegegeldStufe3 4 0 false ⟨2026, 10, 2⟩ ⟨2026, 12, 1⟩ = .antragVerspaetet ∧
    pflegekarenz .pflegegeldStufe3 3 0 false ⟨2026, 11, 20⟩ ⟨2026, 12, 1⟩ = .zulaessig ∧
    pflegekarenz .behindertesKind 24 0 false ⟨2026, 10, 2⟩ ⟨2026, 12, 1⟩ = .antragVerspaetet := by
  decide

/-- Abs 1 Z 1: Der letzte Tag, bis zu dem die Pflegekarenz für ein behindertes Kind gewährt werden kann: der Vortag des 40. Geburtstags (Konvention des Repositories). -/
def behindertesKindEnde (geburtKind : Datum) : Datum := vollendungstag geburtKind 40

/-- Beispiel: Geburt des Kindes am 1. 9. 1990: längstens bis 31. 8. 2030. -/
example : behindertesKindEnde ⟨1990, 9, 1⟩ = ⟨2030, 8, 31⟩ := by decide

/-- Abs 4: Die Meldung des Wegfalls einer Voraussetzung ist spätestens zwei Wochen danach fällig (14 Tage nach dem Tag des Wegfalls, Lesart). -/
def meldungSpaetestens (wegfall : Datum) : Datum := plusTage wegfall 14

set_option maxRecDepth 100000 in
/-- Beispiel: Wegfall am 20. 1. 2027: Meldung spätestens am 3. 2. 2027; Wegfall am 20. 2. 2028 (Schaltjahr): 5. 3. 2028. -/
theorem meldung_grenze : meldungSpaetestens ⟨2027, 1, 20⟩ = ⟨2027, 2, 3⟩ ∧ meldungSpaetestens ⟨2028, 2, 20⟩ = ⟨2028, 3, 5⟩ := by
  decide

/-! ## Sabbatical (§ 58d LDG) -/

/-- Ergebnis der Prüfung eines Sabbaticals. -/
inductive Sabbatical where
  /-- Die zahlenmäßigen Voraussetzungen sind erfüllt. -/
  | zulaessig
  /-- Die Rahmenzeit ist nicht zwei bis fünf volle Schuljahre (Abs 1). -/
  | rahmenzeitUngueltig
  /-- Das Dienstverhältnis besteht am Tag des Antrags noch nicht seit fünf Jahren (Abs 1 Z 2). -/
  | dienstverhaeltnisZuKurz
  /-- Die Freistellung läge zu früh (vor der geforderten Dienstleistungszeit, Abs 3). -/
  | freistellungZuFrueh
  /-- Die Freistellung läge nach der Rahmenzeit. -/
  | freistellungNachRahmenzeit
  deriving DecidableEq, Repr

/-- § 58d Abs 1 und 3: Prüfung. `rahmenjahre` ist die Länge der Rahmenzeit in Schuljahren, `freistellungsjahr` das Schuljahr der Freistellung innerhalb der Rahmenzeit (1 ist das erste Schuljahr der Rahmenzeit),
    `dienstbeginn` der Beginn des Dienstverhältnisses, `antrag` der Tag des Antrags. -/
def sabbatical (rahmenjahre freistellungsjahr : Nat) (dienstbeginn antrag : Datum) : Sabbatical :=
  if rahmenjahre < 2 || 5 < rahmenjahre then .rahmenzeitUngueltig
  else if !le (plusJahre dienstbeginn 5) antrag then .dienstverhaeltnisZuKurz
  else if rahmenjahre < freistellungsjahr then .freistellungNachRahmenzeit
  else if freistellungsjahr < (if rahmenjahre ≤ 3 then 2 else 3) then .freistellungZuFrueh
  else .zulaessig

/-- Grenzen: Zwei- und dreijährige Rahmenzeit: Freistellung ab dem zweiten Schuljahr, vier- und fünfjährige ab dem dritten; höchstens im letzten Schuljahr; Rahmenzeit von einem und von sechs Jahren ungültig;
    Dienstverhältnis seit 1. 9. 2021: am 1. 9. 2026 fünf Jahre (zulässig), am 31. 8. 2026 nicht. -/
theorem sabbatical_grenzen :
    sabbatical 2 2 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .zulaessig ∧ sabbatical 2 1 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .freistellungZuFrueh ∧
    sabbatical 3 2 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .zulaessig ∧ sabbatical 3 4 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .freistellungNachRahmenzeit ∧
    sabbatical 4 2 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .freistellungZuFrueh ∧ sabbatical 4 3 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .zulaessig ∧
    sabbatical 5 5 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .zulaessig ∧ sabbatical 5 6 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .freistellungNachRahmenzeit ∧
    sabbatical 1 1 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .rahmenzeitUngueltig ∧ sabbatical 6 3 ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ = .rahmenzeitUngueltig ∧
    sabbatical 2 2 ⟨2021, 9, 1⟩ ⟨2026, 8, 31⟩ = .dienstverhaeltnisZuKurz := by
  decide

/-- Befund: Eine zulässige Freistellung liegt immer innerhalb der Rahmenzeit und lässt mindestens ein Jahr Dienstleistung davor (zwei- und dreijährig) beziehungsweise zwei Jahre (vier- und fünfjährig). -/
theorem sabbatical_zulaessig_im_rahmen (r f : Nat) (d a : Datum) (h : sabbatical r f d a = .zulaessig) :
    f ≤ r ∧ (r ≤ 3 → 2 ≤ f) ∧ (4 ≤ r → 3 ≤ f) := by
  unfold sabbatical at h
  repeat' split at h
  all_goals first | (simp at h; done) | skip
  all_goals simp_all
  all_goals omega

/-! ## Pflegefreistellung (§ 59 LDG) -/

/-- § 59 Abs 3 Z 1: Das Höchstausmaß der Pflegefreistellung je Schuljahr an allgemein bildenden Pflichtschulen in vollen Unterrichtsstunden (Abs 9): ein Sechsunddreißigstel der Jahresstunden der Unterrichtsverpflichtung
    nach § 43 Abs 1 Z 1, abgerundet. -/
def hoechstausmassAps (unterrichtJahresstunden : Nat) : Nat := unterrichtJahresstunden / 36

/-- Befund: 792 Jahresstunden ergeben 22, 756 ergeben 21, 720 ergeben 20 Stunden; 791 abgerundet 21. -/
theorem pflegefreistellung_hoechstausmass :
    hoechstausmassAps 792 = 22 ∧ hoechstausmassAps 756 = 21 ∧ hoechstausmassAps 720 = 20 ∧ hoechstausmassAps 791 = 21 := by
  decide

/-- § 59 Abs 3 Z 2: Das Höchstausmaß an Berufsschulen in Hundertstel Wochenstunden: 23, 24,25 oder 22 Wochenstunden, je nach Gruppe. -/
def hoechstausmassBerufsschule (g : Berufsschule.Gruppe) : Nat := Berufsschule.lehrverpflichtung g

/-- Befund: Das Höchstausmaß der Pflegefreistellung an Berufsschulen ist genau die Lehrverpflichtung der Gruppe (23 / 23 / 24,25 / 22 Wochenstunden): Der Gesetzestext nennt in Abs 3 Z 2 die Zahlen von `LDG.Berufsschule.lehrverpflichtung`. -/
theorem berufsschule_wie_lehrverpflichtung :
    hoechstausmassBerufsschule .fachgruppeI = 2300 ∧ hoechstausmassBerufsschule .fachgruppeII = 2300 ∧
    hoechstausmassBerufsschule .fachgruppeIII = 2425 ∧ hoechstausmassBerufsschule .religion = 2200 := by
  decide

/-- Die zwei Lesarten von „das zwölfte Lebensjahr noch nicht überschritten“ (§ 59 Abs 4 Z 2). -/
inductive LesartZwoelf where
  /-- Lesart A: „überschritten“ heißt vollendet: Das Kind hat das zwölfte Lebensjahr noch nicht vollendet, wenn es noch nicht zwölf Jahre alt ist. -/
  | bisVollendung12
  /-- Lesart B: Das zwölfte Lebensjahr ist das Jahr, in dem das Kind zwölf ist; überschritten ist es mit Vollendung des dreizehnten. -/
  | bisVollendung13

/-- Ist die Voraussetzung nach Abs 4 Z 2 für das Alter des Kindes erfüllt (ohne erhöhte Familienbeihilfe)? `geb` ist der Geburtstag des Kindes, `tag` der Tag der Verhinderung. -/
def kindAltersgrenze (l : LesartZwoelf) (geb tag : Datum) : Bool :=
  match l with
  | .bisVollendung12 => !vollendetAmAnfang geb tag 12
  | .bisVollendung13 => !vollendetAmAnfang geb tag 13

/-- Abs 4 Z 2: Das Kind erfüllt die Voraussetzung, wenn das Alter passt oder erhöhte Familienbeihilfe bezogen wird. -/
def zweitesKontingent (l : LesartZwoelf) (geb tag : Datum) (erhoehteFamilienbeihilfe : Bool) : Bool :=
  erhoehteFamilienbeihilfe || kindAltersgrenze l geb tag

/-- Befund (offene Auslegung): Ein Kind, das am 1. 3. 2014 geboren ist, erfüllt am 28. 2. 2026 beide Lesarten, am 1. 3. 2026 (zwölfter Geburtstag) nur Lesart B, am 28. 2. 2027 noch Lesart B, am 1. 3. 2027 keine;
    mit erhöhter Familienbeihilfe immer. -/
theorem kind_zwoelf_lesarten :
    zweitesKontingent .bisVollendung12 ⟨2014, 3, 1⟩ ⟨2026, 2, 28⟩ false = true ∧ zweitesKontingent .bisVollendung13 ⟨2014, 3, 1⟩ ⟨2026, 2, 28⟩ false = true ∧
    zweitesKontingent .bisVollendung12 ⟨2014, 3, 1⟩ ⟨2026, 3, 1⟩ false = false ∧ zweitesKontingent .bisVollendung13 ⟨2014, 3, 1⟩ ⟨2026, 3, 1⟩ false = true ∧
    zweitesKontingent .bisVollendung13 ⟨2014, 3, 1⟩ ⟨2027, 2, 28⟩ false = true ∧ zweitesKontingent .bisVollendung13 ⟨2014, 3, 1⟩ ⟨2027, 3, 1⟩ false = false ∧
    zweitesKontingent .bisVollendung12 ⟨2014, 3, 1⟩ ⟨2030, 1, 1⟩ true = true := by
  decide

/-- Abs 1 Z 3: Das Kind darf das zehnte Lebensjahr noch nicht vollendet haben (Begleitung bei stationärem Aufenthalt); nach der Konvention des Repositories am Geburtstag schon vollendet. -/
def begleitungMoeglich (geb tag : Datum) : Bool := !vollendetAmAnfang geb tag 10

/-- Grenze: Ein Kind, das am 1. 3. 2016 geboren ist: am 28. 2. 2026 begleitbar, am 1. 3. 2026 (zehnter Geburtstag) nicht. -/
theorem begleitung_grenze :
    begleitungMoeglich ⟨2016, 3, 1⟩ ⟨2026, 2, 28⟩ = true ∧ begleitungMoeglich ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = false := by
  decide

end AustrianLawLean.LDG.Freistellung
