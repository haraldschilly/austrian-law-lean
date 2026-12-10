import AustrianLawLean.BAO.Fristen

/-!
# Abgabenexekutionsordnung: Aufschiebung, Rechtsmittel und ihr Ausschluss (§§ 18, 19, 52, 77 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 18 (`NOR40246264`), § 19 (`NOR40246265`), § 52
(`NOR40218083`), § 77 (`NOR40218096`); dazu Bundesabgabenordnung (BAO) § 243 (`NOR40145082`) und § 244 (`NOR40246323`). Eine Abfrage mit
`--datum 2027-06-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Wer gegen die Vollstreckung vorgeht, hat drei Wege: den Antrag auf Aufschiebung (§ 18), die Beschwerde gegen einen Vorgang des Vollzugs (§ 18 Z 5, § 6a; siehe
`AbgEO.Vollzug`) und das Rechtsmittel gegen einen Bescheid. Heute ist das Rechtsmittel gegen Bescheide der Abgabenbehörden die Beschwerde an das Verwaltungsgericht (§ 243 BAO), „soweit
in Abgabenvorschriften nicht anderes bestimmt ist“; die AbgEO schließt sie gegen bestimmte Bescheide aus (§§ 52, 77). Das Modul rechnet nach, wann eine Aufschiebung möglich ist,
was die Aufschiebung mit den bereits vollzogenen Akten macht, und gegen welche Bescheide die AbgEO das Rechtsmittel ausschließt (alle anderen sind nicht durch §§ 52, 77 ausgeschlossen;
ob sie anfechtbar sind, sagt das Modell nicht).

Zitate:
* **§ 18 AbgEO:** „Die Aufschiebung der Vollstreckung kann auf Antrag bewilligt werden 1. wenn die Aufhebung des über den Abgabenanspruch ausgestellten
  Exekutionstitels beantragt wird; 2. wenn in bezug auf einen der im § 4 angeführten Exekutionstitel die Wiederaufnahme des Verfahrens oder die Wiedereinsetzung
  in den vorigen Stand beantragt wird; 3. wenn gemäß § 16 die Einstellung beantragt wird; 4. wenn gemäß §§ 12 oder 13 Einwendungen erhoben werden; 5. wenn gegen
  einen Vorgang des Vollstreckungsvollzuges Beschwerde (§ 6a) geführt wird und die für die Entscheidung darüber erforderlichen Erhebungen nicht unverzüglich
  stattfinden können; 6. wenn ein Antrag gemäß § 15 eingebracht wurde; 7. wenn nach Beginn des Vollzuges der Vollstreckung ein Ansuchen um Zahlungserleichterung
  (§ 212 der Bundesabgabenordnung) eingebracht wird.“
* **§ 19 Abs 1 AbgEO:** „Bei Aufschiebung der Vollstreckung bleiben, sofern die Abgabenbehörde nicht etwas anderes anordnet, alle Vollstreckungsakte einstweilen
  bestehen, welche zur Zeit des Ansuchens um Aufschiebung bereits in Vollzug gesetzt waren.“
* **§ 19 Abs 2 AbgEO:** „Im Falle einer Hemmung der Einbringung (§ 230 BAO) kann die Abgabenbehörde auf Antrag oder von Amts wegen unbeschadet einer verfügten Überweisung
  (§ 71) für die Dauer der Hemmung eine Herabsetzung des Überweisungsbetrages oder eine Aussetzung der Überweisung verfügen.“
* **§ 19 Abs 3 AbgEO:** „Bei Bewilligung der Aufschiebung hat die Abgabenbehörde anzugeben, für wie lange die Vollstreckung aufgeschoben sein soll.“
* **§ 52 AbgEO:** „Gegen Bescheide und Verfügungen, durch welche die Verwahrung gepfändeter Gegenstände, deren Schätzung vor dem Versteigerungstermine, die
  Übersendung an einen anderen Ort zum Zwecke des Verkaufes oder die Einbeziehung der gepfändeten Gegenstände in die in Ansehung anderer Pfandstücke bewilligte
  Versteigerung angeordnet oder ein Verwahrer ernannt wird, ferner gegen den Bescheid, welcher den Versteigerungstermin bestimmt, findet ein Rechtsmittel nicht statt.“
* **§ 77 Abs 1 AbgEO:** „Ein Rechtsmittel ist unstatthaft gegen Bescheide, welche 1. dem Abgabenschuldner nach der Pfändung die Verfügung über das gepfändete Recht und
  das für die gepfändete Forderung bestellt Pfand untersagen (§ 65 Abs. 1 und 5); 2. dem Drittschuldner die Abgabe einer Erklärung nach § 70 auftragen; 3. die
  Überweisung der gepfändeten Forderung verfügen (§ 71 Abs. 3).“
* **§ 77 Abs 2 AbgEO:** „In betreff der Beschlüsse, durch welche die Verwahrung von Gegenständen angeordnet oder ein Verwahrer ernannt wird, gelten die Bestimmungen
  des § 52.“

* **§ 243 BAO:** „Gegen Bescheide, die Abgabenbehörden erlassen, sind Beschwerden (Bescheidbeschwerden) an die Verwaltungsgerichte zulässig, soweit in Abgabenvorschriften nicht
  anderes bestimmt ist.“
* **§ 244 BAO:** „Gegen nur das Verfahren betreffende Verfügungen ist weder ein abgesondertes Rechtsmittel noch ein Antrag gemäß § 299 zulässig. Diese können erst in der
  Bescheidbeschwerde gegen den die Angelegenheit abschließenden Bescheid angefochten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §18"` und `"AbgEO §77"` (`--gericht Vwgh --text`; zehn von elf Rechtssätzen zu § 77, neun zu § 18). Die Rechtssätze stammen großteils aus der Zeit
vor der Verwaltungsgerichtsbarkeits-Novelle 2012 (Beschwerde statt Berufung seit 1. Jänner 2014, § 243 BAO in der Fassung ab 2014) und sprechen von Berufung, Instanzenzug und UVS; sie sind unten wörtlich wiedergegeben,
gelten aber als **Vorgängerrecht**: Sie sind nicht auf die heutige Beschwerde umgeschrieben, und das Modell überträgt sie nicht darauf (siehe Anwendung).
* **VwGH 90/14/0177** (ECLI:AT:VWGH:1990:1990140177.X01), im Wortlaut: „Zur Bekämpfung gesetzwidriger Vollzugsmaßnahmen (hier in concreto: eines gesetzwidrigen
  Pfändungsvorganges) im finanzbehördlichen Vollstreckungsverfahren steht die in § 18 Z 5 AbgEO erwähnte Beschwerde gegen den Vollstreckungsvollzug zu Gebote“.
* **VwGH 84/13/0259** (ECLI:AT:VWGH:1986:1984130259.X01), im Wortlaut: „Da § 77 Abs 1 Z 1 AbgEO ein Rechtsmittel nur gegen Bescheide versagt, die dem Abgabenschuldner nach der
  Pfändung die Verfügung über das gepfändete Recht und das für die gepfändete Forderung bestellte Pfand untersagen, ist über eine Berufung des Abgabenschuldners, die sich gegen
  die Pfändung richtet, meritorisch zu entscheiden“.
* **VwGH 95/13/0274** (ECLI:AT:VWGH:1998:1995130274.X01), im Wortlaut: „Der im zweiten Satz des § 65 Abs 1 AbgEO genannte Pfändungsbescheid, dessen Spruch die dort enthaltenen
  Angaben zu enthalten hat, muß an den Abgabenschuldner ergehen. Dieser Pfändungsbescheid ist mit Berufung uneingeschränkt bekämpfbar.“
* **VwGH 87/13/0012** (ECLI:AT:VWGH:1990:1987130012.X01), im Wortlaut: „Das Unterlassen eines fristgerechten Zahlungserleichterungsansuchens oder einer Antragstellung nach § 18
  AbgEO - sofern ein solcher überhaupt in Betracht gekommen wäre - kann daher durch amtswegiges Tätigwerden der Vollstreckungsbehörde nicht substituiert werden.“
* **VwGH 95/15/0058** (ECLI:AT:VWGH:2001:1995150058.X02), im Wortlaut: „Die Erhebung einer Beschwerde an den Verwaltungsgerichtshof stellt weder eine taugliche Begründung für einen
  Stundungsantrag (Hinweis E 20. Februar 1996, 95/13/0190) noch eine solche für einen Aufschiebungsantrag dar.“

**Anwendung (nicht im Wortlaut der Rechtssätze):** Die Rechtssätze VwGH 84/13/0259 X01 und 95/13/0274 X01 beziehen sich auf die Berufung nach der BAO vor 2014 und auf die Fassung der §§ 65 und 77, die
damals galt (der Wortlaut des § 77 Abs 1 Z 1 ist nach RIS seit der Berufungszeit gleich geblieben, soweit er hier zitiert wird). Dass der Pfändungsbescheid an den Abgabenschuldner heute mit Beschwerde
bekämpfbar ist, folgt im Modell aus § 243 BAO und daraus, dass §§ 52 und 77 ihn nicht ausschließen (Umkehrschluss, Lesart); die Rechtssätze stützen das nur als Vorgängerrecht. Eine Entscheidung des VwGH zur Beschwerde
gegen Bescheide nach §§ 52, 77 seit 2014 wurde im RIS nicht gefunden.

## Befunde

* **Aufschiebung nur auf Antrag und aus einem der sieben Gründe (`aufschiebung_beispiele`):** Ohne Antrag ist keine Aufschiebung möglich, auch nicht von Amts wegen (VwGH 87/13/0012); mit
  Antrag und Grund entscheidet die Behörde nach Ermessen („kann“). Z 5 verlangt zusätzlich, dass die Erhebungen nicht unverzüglich stattfinden können, Z 7, dass der Antrag nach Beginn des
  Vollzugs eingebracht wird, Z 2 einen Titel nach § 4 (`z5_ohne_verzoegerung`, `z7_vor_vollzug`).
* **Bereits vollzogene Akte bleiben (`bestand_beispiele`):** § 19 Abs 1 sagt, dass Akte, die zur Zeit des Ansuchens schon in Vollzug gesetzt waren, einstweilen bestehen bleiben, außer die Behörde ordnet anderes an.
  Für Akte, die damals noch nicht in Vollzug gesetzt waren, sagt Abs 1 nichts; das Modell antwortet dort `nichtGeregelt` und nicht „bleibt nicht bestehen“. Dass neue Vollstreckungshandlungen für die Dauer der Aufschiebung nicht
  zulässig sind, ist die Lesart der Aufschiebung (`aufschiebung_grenze`).
* **Rechtsmittel (`rechtsmittel_beispiele`):** Das Gesetz schließt das Rechtsmittel gegen neun Arten von Bescheiden und Verfügungen aus (sechs nach § 52, drei nach § 77 Abs 1). Bei allen übrigen, auch beim Pfändungsbescheid an den
  Abgabenschuldner, ist es nicht durch §§ 52, 77 ausgeschlossen (`nichtAusgeschlossen`); ob ein Bescheid anfechtbar ist, richtet sich dann nach § 243 BAO (und, bei verfahrensleitenden Verfügungen, § 244 BAO), das
  Modell entscheidet das nicht. Gegen einen Vorgang des Vollzugs steht die Vollzugsbeschwerde zur Verfügung (`behelf_beispiele`).

## Annahmen und Lesarten

* **Ermessen:** Ob die Behörde aufschiebt und wie lange (§ 19 Abs 3), ist Ermessen; das Modell liefert nur, ob Ermessen eröffnet ist.
* **Zuständigkeit:** Das Modell nennt nur das Rechtsmittel (heute Beschwerde nach § 243 BAO; die Rechtssätze sprechen von Berufung) und sagt nicht, wer über sie entscheidet.
* **Fortgeltung der Ausschlüsse:** Dass die Ausschlüsse der §§ 52, 77 („findet ein Rechtsmittel nicht statt“, „ist unstatthaft“) für die Beschwerde nach § 243 BAO weitergelten, folgt aus „soweit in Abgabenvorschriften nicht anderes
  bestimmt ist“; das ist eine Lesart (Issue-Kandidat).
* **Dauer:** „Für wie lange“ (§ 19 Abs 3) liest das Modell als letzten Tag der Aufschiebung (inklusive); danach sind Vollstreckungshandlungen wieder zulässig (Lesart, keine Rechtsprechung gefunden).
* **Bescheid statt Verfügung:** Das Modell unterscheidet Bescheid und Verfügung nicht; das Gesetz nennt in § 52 „Bescheide und Verfügungen“ (zu verfahrensleitenden Verfügungen siehe § 244 BAO).
* **Die Gründe nach § 18 sind eine abgeschlossene Aufzählung:** Das Modell liest „kann … bewilligt werden 1. … 7.“ als abschließend (Lesart; ein Aufschiebungsgrund außerhalb der Ziffern ist im Modell nie möglich).

## Nicht modelliert

* Die Entscheidung über die Aufschiebung (Frist, Rechtsmittel gegen sie), die Wirkung der Aufschiebung auf die Verjährung, die Hemmung der Einbringung selbst (siehe `AbgEO.Vollstreckbarkeit`),
  die Herabsetzung des Überweisungsbetrags im Einzelnen (§ 19 Abs 2), das Rechtsmittel gegen Bescheide über Einwendungen und Einstellung im Einzelnen (siehe `AbgEO.Einstellung`),
  § 244 BAO (verfahrensleitende Verfügungen) und § 243 BAO im Einzelnen (Beschwerdefrist, Zuständigkeit).
* Die Revision gegen das Erkenntnis des Verwaltungsgerichts und die Zuständigkeit im Instanzenzug; die Folgen der Zurückweisung wegen verspäteter Einbringung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Rechtsmittel

open AustrianLawLean.AVG.Fristen

/-! ## Aufschiebung (§ 18) -/

/-- Die Gründe für die Aufschiebung der Vollstreckung (§ 18 Z 1 bis 7 AbgEO). -/
inductive Grund where
  /-- Z 1: Aufhebung des Exekutionstitels beantragt. -/
  | titelAufhebung
  /-- Z 2: Wiederaufnahme oder Wiedereinsetzung bei einem Titel nach § 4. -/
  | wiederaufnahme
  /-- Z 3: Einstellung beantragt (§ 16). -/
  | einstellung
  /-- Z 4: Einwendungen nach §§ 12 oder 13. -/
  | einwendungen
  /-- Z 5: Vollzugsbeschwerde und Erhebungen nicht unverzüglich möglich. -/
  | vollzugsbeschwerde
  /-- Z 6: Antrag nach § 15 eingebracht. -/
  | antragParagraf15
  /-- Z 7: Zahlungserleichterung nach Beginn des Vollzugs. -/
  | zahlungserleichterung
  deriving DecidableEq, Repr

/-- Der Sachverhalt, auf den es für die Gründe ankommt. -/
structure Lage where
  /-- Z 1: Es wird die Aufhebung des Exekutionstitels beantragt. -/
  titelAufhebungBeantragt : Bool := false
  /-- Z 2: Wiederaufnahme oder Wiedereinsetzung beantragt. -/
  wiederaufnahmeBeantragt : Bool := false
  /-- Z 2: Der Titel ist einer der in § 4 angeführten. -/
  titelNachParagraf4 : Bool := false
  /-- Z 3: Einstellung nach § 16 beantragt. -/
  einstellungBeantragt : Bool := false
  /-- Z 4: Einwendungen nach §§ 12 oder 13 erhoben. -/
  einwendungenErhoben : Bool := false
  /-- Z 5: Beschwerde gegen einen Vorgang des Vollzugs geführt. -/
  vollzugsbeschwerdeGefuehrt : Bool := false
  /-- Z 5: Die erforderlichen Erhebungen können nicht unverzüglich stattfinden. -/
  erhebungenNichtUnverzueglich : Bool := false
  /-- Z 6: Antrag nach § 15 eingebracht. -/
  antragParagraf15 : Bool := false
  /-- Z 7: Ansuchen um Zahlungserleichterung eingebracht. -/
  zahlungserleichterungBeantragt : Bool := false
  /-- Z 7: Das Ansuchen wurde nach Beginn des Vollzugs eingebracht. -/
  nachBeginnDesVollzugs : Bool := false
  deriving DecidableEq, Repr

/-- Die Gründe des § 18, die vorliegen. Ausgewiesen: die Definition entfaltet die sieben Ziffern. -/
def gruende (l : Lage) : List Grund :=
  (if l.titelAufhebungBeantragt then [Grund.titelAufhebung] else []) ++
  (if l.wiederaufnahmeBeantragt && l.titelNachParagraf4 then [Grund.wiederaufnahme] else []) ++
  (if l.einstellungBeantragt then [Grund.einstellung] else []) ++
  (if l.einwendungenErhoben then [Grund.einwendungen] else []) ++
  (if l.vollzugsbeschwerdeGefuehrt && l.erhebungenNichtUnverzueglich then [Grund.vollzugsbeschwerde] else []) ++
  (if l.antragParagraf15 then [Grund.antragParagraf15] else []) ++
  (if l.zahlungserleichterungBeantragt && l.nachBeginnDesVollzugs then [Grund.zahlungserleichterung] else [])

/-- Ob das Gesetz der Behörde die Aufschiebung eröffnet: `ermessen` mit Antrag und mindestens einem Grund (sie „kann“ bewilligen), sonst `unzulaessig`. Ob sie aufschiebt, bleibt ihr überlassen. -/
inductive Spielraum where
  | unzulaessig
  | ermessen
  deriving DecidableEq, Repr

/-- § 18 AbgEO: Aufschiebung nur auf Antrag und aus einem der Gründe. -/
def aufschiebung (antrag : Bool) (l : Lage) : Spielraum :=
  if antrag && !(gruende l).isEmpty then .ermessen else .unzulaessig

/-- Beispiele: Antrag und Einwendungen: Ermessen. Ohne Antrag, auch bei Einwendungen: unzulässig (VwGH 87/13/0012). Antrag ohne Grund: unzulässig. -/
theorem aufschiebung_beispiele :
    aufschiebung true { einwendungenErhoben := true } = .ermessen ∧
    aufschiebung false { einwendungenErhoben := true } = .unzulaessig ∧
    aufschiebung true {} = .unzulaessig ∧
    aufschiebung true { titelAufhebungBeantragt := true } = .ermessen := by
  decide

/-- Grenze (Z 5): Die Vollzugsbeschwerde allein trägt die Aufschiebung nicht, es müssen die Erhebungen nicht unverzüglich möglich sein: mit dieser Voraussetzung Ermessen, ohne sie nicht. -/
theorem z5_ohne_verzoegerung :
    aufschiebung true { vollzugsbeschwerdeGefuehrt := true, erhebungenNichtUnverzueglich := true } = .ermessen ∧
    aufschiebung true { vollzugsbeschwerdeGefuehrt := true } = .unzulaessig := by
  decide

/-- Grenze (Z 7 und Z 2): Das Zahlungserleichterungsansuchen trägt die Aufschiebung nur, wenn es nach Beginn des Vollzugs eingebracht wurde; die Wiederaufnahme nur bei einem Titel nach § 4. -/
theorem z7_vor_vollzug :
    aufschiebung true { zahlungserleichterungBeantragt := true, nachBeginnDesVollzugs := true } = .ermessen ∧
    aufschiebung true { zahlungserleichterungBeantragt := true } = .unzulaessig ∧
    aufschiebung true { wiederaufnahmeBeantragt := true, titelNachParagraf4 := true } = .ermessen ∧
    aufschiebung true { wiederaufnahmeBeantragt := true } = .unzulaessig := by
  decide

/-- Befund: Ohne Antrag ist die Aufschiebung nie möglich. -/
theorem ohne_antrag_unzulaessig (l : Lage) : aufschiebung false l = .unzulaessig := by
  simp [aufschiebung]

/-! ## Wirkung der Aufschiebung auf die Vollstreckungsakte (§ 19) -/

/-- Ergebnis des § 19 Abs 1: Der Wortlaut regelt nur Akte, die vor dem Ansuchen in Vollzug gesetzt waren; für andere sagt er nichts (`nichtGeregelt`, nie „bleibt nicht bestehen“). -/
inductive Bestand where
  /-- Der Akt bleibt einstweilen bestehen. -/
  | besteht
  /-- Die Behörde hat anderes angeordnet (zum Beispiel Aufhebung des Aktes). -/
  | behoerdeOrdnetAnderesAn
  /-- § 19 Abs 1 regelt den Fall nicht (Akt war zur Zeit des Ansuchens nicht in Vollzug gesetzt). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 19 Abs 1 AbgEO: Ein Vollstreckungsakt bleibt bei Aufschiebung bestehen, wenn er zur Zeit des Ansuchens bereits in Vollzug gesetzt war und die Behörde nichts anderes anordnet.
    War er nicht in Vollzug gesetzt, regelt Abs 1 nichts. -/
def bleibtBestehen (vorAnsuchenInVollzug andersAngeordnet : Bool) : Bestand :=
  if vorAnsuchenInVollzug then (if andersAngeordnet then .behoerdeOrdnetAnderesAn else .besteht) else .nichtGeregelt

/-- Beispiele: Eine vor dem Ansuchen vollzogene Pfändung bleibt, außer die Behörde ordnet anderes an; für einen erst später gesetzten Akt sagt Abs 1 nichts. -/
theorem bestand_beispiele :
    bleibtBestehen true false = .besteht ∧ bleibtBestehen true true = .behoerdeOrdnetAnderesAn ∧
    bleibtBestehen false false = .nichtGeregelt ∧ bleibtBestehen false true = .nichtGeregelt := by
  decide

/-- Ob während der Aufschiebung ein neuer Vollstreckungsakt zulässig ist: am Tag `tag` nur, wenn die Aufschiebung nicht mehr dauert (Lesart: `bis` ist der letzte Tag der Aufschiebung). -/
def neuerAktZulaessig (bis tag : Tag) : Bool := decide (bis < tag)

/-- Grenze (§ 19 Abs 3): Aufschiebung bis zum Tag 900 (inklusive): Am Tag 900 ist noch kein neuer Akt zulässig, am Tag 901 wieder. -/
theorem aufschiebung_grenze :
    neuerAktZulaessig 900 900 = false ∧ neuerAktZulaessig 900 901 = true ∧ neuerAktZulaessig 900 899 = false := by
  decide

/-! ## Rechtsmittel und ihr Ausschluss (§§ 52, 77) -/

/-- Art des Bescheids oder der Verfügung, soweit das Gesetz sie nennt. -/
inductive Bescheidart where
  /-- § 52: Verwahrung gepfändeter Gegenstände angeordnet. -/
  | verwahrung
  /-- § 52: Schätzung vor dem Versteigerungstermin angeordnet. -/
  | schaetzungVorVersteigerung
  /-- § 52: Übersendung an einen anderen Ort zum Zweck des Verkaufs. -/
  | uebersendung
  /-- § 52: Einbeziehung in die für andere Pfandstücke bewilligte Versteigerung. -/
  | einbeziehung
  /-- § 52: Verwahrer ernannt. -/
  | verwahrerErnennung
  /-- § 52: Bescheid, der den Versteigerungstermin bestimmt. -/
  | versteigerungstermin
  /-- § 77 Abs 1 Z 1: Verfügungsverbot an den Abgabenschuldner nach der Pfändung (§ 65 Abs 1 und 5). -/
  | verfuegungsverbotNachPfaendung
  /-- § 77 Abs 1 Z 2: Auftrag an den Drittschuldner zur Erklärung nach § 70. -/
  | aeusserungsauftrag
  /-- § 77 Abs 1 Z 3: Überweisung der gepfändeten Forderung (§ 71 Abs 3). -/
  | ueberweisung
  /-- Der Pfändungsbescheid an den Abgabenschuldner nach § 65 Abs 1 Satz 2 (Höhe der Schuld und Gebühren). -/
  | pfaendungsbescheid
  /-- Ein anderer Bescheid (zum Beispiel über Einwendungen, Einstellung oder Aufschiebung); von §§ 52, 77 nicht erfasst. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ob die AbgEO das Rechtsmittel ausschließt. `nichtAusgeschlossen` heißt nur, dass weder § 52 noch § 77 das Rechtsmittel ausschließen; ob es nach § 243 BAO gegeben ist, sagt das Modell nicht. -/
inductive Zulaessigkeit where
  | unstatthaft
  | nichtAusgeschlossen
  deriving DecidableEq, Repr

/-- §§ 52 und 77 AbgEO: Ob die AbgEO das Rechtsmittel gegen den Bescheid ausschließt. Ausgewiesen: Die Definition entfaltet die Aufzählung der Gesetze; der Pfändungsbescheid an den Abgabenschuldner ist
    nicht darunter (so schon die Rechtssätze VwGH 95/13/0274 X01 und 84/13/0259 X01 zur Berufung, Vorgängerrecht). Alles, was nicht aufgezählt ist, heißt `nichtAusgeschlossen`. -/
def rechtsmittel : Bescheidart → Zulaessigkeit
  | .verwahrung | .schaetzungVorVersteigerung | .uebersendung | .einbeziehung | .verwahrerErnennung | .versteigerungstermin => .unstatthaft
  | .verfuegungsverbotNachPfaendung | .aeusserungsauftrag | .ueberweisung => .unstatthaft
  | .pfaendungsbescheid | .sonstiger => .nichtAusgeschlossen

/-- Beispiele: Gegen den Bescheid über den Versteigerungstermin, das Verfügungsverbot nach der Pfändung, den Auftrag an den Drittschuldner und die Überweisung gibt es kein Rechtsmittel; beim Pfändungsbescheid an den Schuldner
    und bei sonstigen Bescheiden ist es durch §§ 52, 77 nicht ausgeschlossen. -/
theorem rechtsmittel_beispiele :
    rechtsmittel .versteigerungstermin = .unstatthaft ∧ rechtsmittel .verfuegungsverbotNachPfaendung = .unstatthaft ∧
    rechtsmittel .aeusserungsauftrag = .unstatthaft ∧ rechtsmittel .ueberweisung = .unstatthaft ∧
    rechtsmittel .pfaendungsbescheid = .nichtAusgeschlossen ∧ rechtsmittel .sonstiger = .nichtAusgeschlossen := by
  decide

/-- Die Angriffsrichtung des Schuldners. -/
inductive Angriff where
  /-- Gegen einen Vorgang des Vollstreckungsvollzugs (zum Beispiel die Art der Pfändung). -/
  | vollzugsvorgang
  /-- Gegen einen Bescheid dieser Art. -/
  | bescheid (b : Bescheidart)
  deriving DecidableEq, Repr

/-- Der Rechtsbehelf, der zur Verfügung steht. -/
inductive Behelf where
  /-- Die Beschwerde gegen den Vollstreckungsvollzug (§ 18 Z 5, § 6a). -/
  | vollzugsbeschwerde
  /-- Das Rechtsmittel gegen den Bescheid ist durch die AbgEO nicht ausgeschlossen (heute Beschwerde nach § 243 BAO; Lesart). -/
  | bescheidrechtsmittel
  /-- Es gibt kein Rechtsmittel. -/
  | keiner
  deriving DecidableEq, Repr

/-- Welcher Rechtsbehelf offen steht (VwGH 90/14/0177 X01 für den Vollzugsvorgang; §§ 52, 77 für Bescheide). -/
def behelf : Angriff → Behelf
  | .vollzugsvorgang => .vollzugsbeschwerde
  | .bescheid b => match rechtsmittel b with
    | .nichtAusgeschlossen => .bescheidrechtsmittel
    | .unstatthaft => .keiner

/-- Beispiele: Gegen einen gesetzwidrigen Pfändungsvorgang: Vollzugsbeschwerde; gegen die Überweisung: nichts; gegen den Pfändungsbescheid: das Rechtsmittel ist nicht ausgeschlossen. -/
theorem behelf_beispiele :
    behelf .vollzugsvorgang = .vollzugsbeschwerde ∧ behelf (.bescheid .ueberweisung) = .keiner ∧
    behelf (.bescheid .pfaendungsbescheid) = .bescheidrechtsmittel := by
  decide

/-- Befund: Im Modell steht gegen einen Bescheid genau dann kein Behelf offen, wenn die AbgEO das Rechtsmittel ausschließt (Definition entfaltet). -/
theorem behelf_keiner_gdw_unstatthaft (b : Bescheidart) :
    behelf (.bescheid b) = .keiner ↔ rechtsmittel b = .unstatthaft := by
  cases b <;> simp [behelf, rechtsmittel]

end AustrianLawLean.AbgEO.Rechtsmittel
