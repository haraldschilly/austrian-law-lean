import AustrianLawLean.BAO.Fristen

/-!
# Abgabenexekutionsordnung: Pfändung von Geldforderungen, Rang, Drittschuldner und Überweisung (§§ 2, 65, 68, 69, 70, 71 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 2 (`NOR40218044`), § 65
(`NOR40218089`), § 68 (`NOR40072316`), § 69 (`NOR40218091`), § 70 (`NOR40218092`), § 71 (`NOR40218093`). Eine Abfrage mit
`--datum 2027-06-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Die Abgabenbehörde pfändet Lohn, Kontoguthaben und andere Geldforderungen, indem sie dem Drittschuldner (zum Beispiel dem
Arbeitgeber oder der Bank) verbietet, an den Abgabenschuldner zu zahlen. Das Modul rechnet vier Fragen nach: Wann ist die Pfändung
bewirkt (§ 65), wer kommt bei mehreren Pfändungen zuerst zum Zug (§ 69), wie weit reicht das Pfandrecht, wenn ein Arbeitsverhältnis
unterbrochen wird (§ 68), und welche Fristen und Haftungsgrenzen gelten für den Drittschuldner (§§ 70, 71).

Zitate:
* **§ 65 Abs 1 Sätze 1 bis 4 AbgEO:** „Die Vollstreckung auf Geldforderungen des Abgabenschuldners erfolgt mittels Pfändung derselben.
  Im Pfändungsbescheid sind die Höhe der Abgabenschuld und der Gebühren und Auslagenersätze (§ 26) anzugeben. Sofern nicht die
  Bestimmung des § 67 zur Anwendung kommt, geschieht die Pfändung dadurch, daß die Abgabenbehörde dem Drittschuldner verbietet, an den
  Abgabenschuldner zu bezahlen. Zugleich ist dem Abgabenschuldner selbst jede Verfügung über seine Forderung sowie über das für dieselbe
  etwa bestellte Pfand und insbesondere die Einziehung der Forderung zu untersagen.“
* **§ 65 Abs 3 AbgEO:** „Die Pfändung ist mit Zustellung des Zahlungsverbotes an den Drittschuldner als bewirkt anzusehen.“
* **§ 68 Abs 1 AbgEO:** „Das Pfandrecht, welches durch die Pfändung einer Gehaltsforderung oder einer anderen in fortlaufenden Bezügen
  bestehenden Forderung erworben wird, erstreckt sich auch auf die nach der Pfändung fällig werdenden Bezüge, das an einer
  verzinslichen Forderung erwirkte Pfandrecht auf die nach der Pfändung fällig werdenden Zinsen. Wird ein Arbeitsverhältnis oder ein
  anderes Rechtsverhältnis, das einer in fortlaufenden Bezügen bestehenden Forderung zugrunde liegt, nicht mehr als ein Jahr
  unterbrochen, so erstreckt sich die Wirksamkeit des Pfandrechtes auch auf die gegen denselben Drittschuldner nach der Unterbrechung
  entstehenden und fällig werdenden Forderungen. Es gilt auch als Unterbrechung, wenn der Anspruch neuerlich geltend zu machen ist,
  nicht jedoch, wenn das Arbeitsverhältnis oder sonstige Rechtsverhältnis aufrecht bleibt. Eine Karenzierung ist jedoch keine
  Unterbrechung.“
* **§ 69 Abs 2 AbgEO:** „In allen übrigen Fällen richtet sich die Rangordnung der Pfandrechte nach dem Zeitpunkte, in welchem die
  zugunsten der einzelnen Forderungen erlassenen Zahlungsverbote an den Drittschuldner oder bei Forderungen an die Republik Österreich
  oder gegen eine andere juristische Person des öffentlichen Rechts an die Stelle gelangt sind, welche zur Anweisung der betreffenden
  Zahlung berufen ist.“
* **§ 69 Abs 3 AbgEO** (Satz 1 und 2): „Erfolgt die Besitznahme der im Abs. 1 bezeichneten Papiere gleichzeitig zugunsten mehrerer
  Forderungen oder kommen mehrere Zahlungsverbote dem Drittschuldner oder bei Forderungen gegen eine juristische Person des öffentlichen
  Rechts der anweisenden Stelle am nämlichen Tage zu, so stehen die hiedurch begründeten Pfandrechte im Range einander gleich. Bei
  Unzulänglichkeit des gepfändeten Anspruchs sind sodann die zu vollstreckenden Forderungen samt Nebengebühren nach Verhältnis ihrer
  Gesamtbeträge zu berichtigen.“
* **§ 2 Abs 2 lit e AbgEO:** „Die zugunsten mehrerer Abgabengläubiger (Abs. 1) bei derselben Vollstreckungshandlung begründeten
  Pfandrechte stehen im Rang gleich.“
* **§ 70 Abs 1 AbgEO** (Einleitung): „Die Abgabenbehörde kann dem Drittschuldner auftragen, sich binnen vier Wochen darüber zu erklären“
* **§ 70 Abs 3 AbgEO:** „Wurde eine wiederkehrende Forderung gepfändet, so hat der Drittschuldner die Abgabenbehörde von der nach wie vor
  bestehenden Beendigung des der Forderung zugrunde liegenden Rechtsverhältnisses innerhalb einer Woche nach Ende des Monats, der dem
  Monat folgt, in dem das Rechtsverhältnis beendet wurde, zu verständigen. Abs. 2 ist anzuwenden, wobei die Haftung auf 1 000 Euro je
  Bezugsende beschränkt ist.“
* **§ 71 Abs 1 AbgEO:** „Die gepfändete Geldforderung ist der Republik Österreich nach Maßgabe des für sie begründeten Pfandrechtes unter
  Bedachtnahme auf § 73 zur Einziehung zu überweisen. Wenn an den Drittschuldner ein Auftrag im Sinne des § 70 erging, ist mit der
  Überweisung bis zum Ablaufe der Äußerungsfrist zu warten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §65" --gericht Vwgh --text` (die ersten zehn von 38 Rechtssätzen); außerdem `"AbgEO §69"` (null
Treffer). Verwaltungsrecht, daher VwGH.
* **VwGH 2000/15/0138** (ECLI:AT:VWGH:2003:2000150138.X02), im Wortlaut: „Die Zustellung des Zahlungsverbotes ist der konstitutive Akt,
  mit dem das Pfandrecht zu Gunsten der Republik Österreich (des betreibenden Gläubigers) begründet wird, der Zustellung des
  Verfügungsverbotes an den Abgabenschuldner (den Verpflichteten) kommt nur deklarative Wirkung zu“.
* **VwGH 2009/16/0102** (ECLI:AT:VWGH:2010:2009160102.X01), im Wortlaut: „Gegen die Forderungspfändung im finanzbehördlichen
  Vollstreckungsverfahren steht dem Abgabenschuldner ein Rechtsmittel zu“.
* **VwGH Ro 2015/16/0012** (ECLI:AT:VWGH:2017:RO2015160012.J02), im Wortlaut: „Nicht erwähnt ist in diesem Zusammenhang der unpfändbare
  Freibetrag, der dem Verpflichteten zur Gänze zu verbleiben hat.“
* **VwGH 2011/16/0155** (ECLI:AT:VWGH:2013:2011160155.X01), im Wortlaut: „Ob die gepfändete Forderung besteht oder nicht, ist nicht Gegenstand
  der Prüfung im Pfändungsverfahren.“

Zu § 69 (Rang) wurde keine Rechtsprechung gefunden.

## Befunde

* **Nur das Zahlungsverbot begründet das Pfandrecht (`verfuegungsverbot_allein_genuegt_nicht`):** Wird dem Schuldner die Verfügung verboten, dem
  Drittschuldner aber noch nicht zugestellt, ist noch nichts gepfändet; der Tag der Zustellung an den Drittschuldner ist der Tag der
  Pfändung (§ 65 Abs 3, VwGH 2000/15/0138).
* **Wer früher zustellt, wird zuerst befriedigt (`vorrang_beispiele`):** Der Rang richtet sich nach dem Tag, an dem das Zahlungsverbot dem
  Drittschuldner zukommt (§ 69 Abs 2). Reicht die gepfändete Forderung nicht, geht der spätere Gläubiger leer aus, bis der frühere voll
  gedeckt ist (`spaeter_nichts_vor_voller_deckung`).
* **Am selben Tag gleicher Rang, Verteilung nach Verhältnis (`gleicher_tag_verhaeltnis`):** Kommen mehrere Zahlungsverbote am selben Tag, wird
  nach dem Verhältnis der Gesamtbeträge verteilt (Rundung: abgerundet, Lesart); kein Gläubiger bekommt mehr als seine Forderung
  (`zuteilung_le_betrag`). Dasselbe gilt für mehrere Abgabengläubiger bei derselben Vollstreckungshandlung (§ 2 Abs 2 lit e).
* **Unterbrechung des Arbeitsverhältnisses (`erstreckung_beispiele`):** Das Pfandrecht erfasst die nach einer Unterbrechung entstehenden Bezüge
  beim selben Drittschuldner, wenn sie nicht länger als ein Jahr dauerte; Karenz und aufrechtes Arbeitsverhältnis sind keine
  Unterbrechung; bei einem anderen Dienstgeber gilt es nicht (§ 68 Abs 1 Satz 2, Abs 2 Satz 2). Genau ein Jahr genügt, ein Tag mehr nicht
  (`unterbrechung_grenze`).
* **Drittschuldner:** Die Erklärung ist binnen vier Wochen abzugeben (`erklaerung_grenze`); die Anzeige der Beendigung eines Dienstverhältnisses
  binnen einer Woche nach Ende des Folgemonats (`beendigung_meldefrist_beispiele`); die Haftung dafür ist auf 1 000 Euro je Bezugsende
  begrenzt (`haftung_grenze`). Die Überweisung wartet, wenn ein Auftrag nach § 70 erging, den Ablauf der Äußerungsfrist ab
  (`ueberweisung_wartet`).

## Annahmen und Lesarten

* **Rang:** Das Modell vergleicht den Tag der Zustellung (ganze Tage; mehrere Zahlungsverbote am selben Tag gelten nach § 69 Abs 3 als
  gleichzeitig, auch wenn sie zu verschiedenen Uhrzeiten eintrafen). Beträge in Cent, Rundung bei der Verhältnisrechnung nach unten (Lesart).
* **Ein Jahr:** „Nicht mehr als ein Jahr unterbrochen“ liest das Modell so: Der neue Beginn liegt spätestens einen Tag nach dem Tag, der
  ein Jahr nach dem Ende liegt (Ende am 31. Dezember 2026, Wiederbeginn spätestens am 1. Jänner 2028). Das Gesetz sagt nicht, wie die Jahresfrist
  gerechnet wird (Lesart, keine Rechtsprechung gefunden).
* **Fristen:** Die Frist von vier Wochen (§ 70 Abs 1) und die Frist der Anzeige (Abs 3) rechnet das Modell nach § 108 BAO (§ 1 AbgEO: Beginn
  nicht mitgerechnet, Verschiebung bei freiem Tag). § 109 BAO knüpft den Beginn einer durch eine behördliche Erledigung ausgelösten Frist an den Tag, an dem die Erledigung
  bekanntgegeben worden ist (§ 97 Abs 1 BAO); das Modell nimmt als Beginn der Vier-Wochen-Frist den Tag der Zustellung des Auftrags (Lesart:
  Zustellung gleich Bekanntgabe, § 109 BAO auf diese Frist anzuwenden).
* **Haftung:** Die Haftung nach Abs 3 gilt nur bei schuldhafter Verletzung der Pflicht (Verweis auf Abs 2, nicht zitiert); das Modell rechnet nur die
  Obergrenze.

## Nicht modelliert

* Der Pfändungsbescheid im Einzelnen (Inhalt § 65 Abs 1 Sätze 2, 4 und 5, Ersatzzustellung Abs 2), Papiere (§ 67, § 69 Abs 1), die Äußerungsgegenstände
  des Abs 1 Z 1 bis 7, die Haftung des Drittschuldners nach Abs 2 (Kosten, Schaden), die Wirkung der Überweisung (§§ 72 bis 74), die Verpfändung
  (§ 69 Abs 4), die Vollstreckung beim Konto (siehe `AbgEO.Freibetrag`, § 54), das Zusammentreffen mit gerichtlichen Pfändungen (siehe
  `AbgEO.Zusammentreffen`).
* Dass ein Pfandrecht entsteht, auch wenn die Forderung zunächst den unpfändbaren Betrag nicht übersteigt (§ 68 Abs 3), und die Erstreckung auf
  Erhöhungen der Bezüge (§ 68 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Forderungen

open AustrianLawLean.AVG.Fristen

/-! ## Die Pfändung ist bewirkt mit Zustellung an den Drittschuldner (§ 65 Abs 3) -/

/-- Der Tag, an dem die Pfändung bewirkt ist (§ 65 Abs 3 AbgEO): der Tag der Zustellung des Zahlungsverbots an den Drittschuldner. Das
    Verfügungsverbot an den Abgabenschuldner begründet das Pfandrecht nicht (VwGH 2000/15/0138); ausgewiesen: die Definition entfaltet den
    Gesetzestext. -/
def gepfaendetAm (zahlungsverbotAnDrittschuldner _verfuegungsverbotAnSchuldner : Option Tag) : Option Tag :=
  zahlungsverbotAnDrittschuldner

/-- Beispiele: Ist nur dem Schuldner zugestellt, ist noch nichts gepfändet (`none`); ist dem Drittschuldner am Tag 700 zugestellt, ist die
    Pfändung am Tag 700 bewirkt, auch wenn das Verfügungsverbot dem Schuldner erst am Tag 705 zukommt. -/
theorem verfuegungsverbot_allein_genuegt_nicht :
    gepfaendetAm none (some 700) = none ∧ gepfaendetAm (some 700) (some 705) = some 700 ∧
    gepfaendetAm (some 700) none = some 700 := by
  decide

/-! ## Rang und Verteilung (§ 69 Abs 2 und 3, § 2 Abs 2 lit e) -/

/-- Ein Gläubiger mit seiner Forderung samt Nebengebühren (Cent) und dem Tag, an dem sein Zahlungsverbot dem Drittschuldner zugekommen ist. -/
structure Anspruch where
  /-- Kennung des Gläubigers. -/
  gl : Nat
  /-- Tag der Zustellung des Zahlungsverbots an den Drittschuldner (§ 69 Abs 2). -/
  tag : Tag
  /-- Forderung samt Nebengebühren in Cent. -/
  betrag : Nat
  deriving DecidableEq, Repr

/-- Summe der Beträge. -/
def summe (l : List Anspruch) : Nat := (l.map (·.betrag)).foldl (· + ·) 0

/-- Was der Gläubiger `c` aus dem gepfändeten Betrag `verfuegbar` (Cent) bekommt, wenn die übrigen Gläubiger `andere` heißen (§ 69 Abs 2 und 3):
    Zuerst werden alle Gläubiger mit früherem Tag befriedigt; reicht der Rest für die Gläubiger desselben Tages (samt `c`), bekommt `c` seinen vollen
    Betrag, sonst den Anteil nach dem Verhältnis der Gesamtbeträge (abgerundet). -/
def zuteilung (verfuegbar : Nat) (c : Anspruch) (andere : List Anspruch) : Nat :=
  let frueher := summe (andere.filter (fun a => decide (a.tag < c.tag)))
  let gleich := c.betrag + summe (andere.filter (fun a => decide (a.tag = c.tag)))
  let rest := verfuegbar - frueher
  if gleich ≤ rest then c.betrag else rest * c.betrag / gleich

/-- Beispiele: Verfügbar 1 000,00 Euro. Gläubiger A (Tag 10, 700,00 Euro), B (Tag 11, 500,00 Euro): A bekommt 700,00 Euro, B nur 300,00 Euro. Kommen beide am
    selben Tag (Tag 10), bekommt A 7/12 und B 5/12 von 1 000,00 Euro (583,33 und 416,66 Euro, abgerundet). -/
theorem vorrang_beispiele :
    let a : Anspruch := ⟨1, 10, 70000⟩
    let b : Anspruch := ⟨2, 11, 50000⟩
    let b' : Anspruch := ⟨2, 10, 50000⟩
    zuteilung 100000 a [b] = 70000 ∧ zuteilung 100000 b [a] = 30000 ∧
    zuteilung 100000 a [b'] = 58333 ∧ zuteilung 100000 b' [a] = 41666 := by
  decide

/-- Grenze: Reicht die Forderung genau für beide Gläubiger desselben Tages (1 200,00 Euro verfügbar), bekommt jeder den vollen Betrag; ein Cent weniger
    verfügbar, und der erste bekommt weniger als seine Forderung. -/
theorem gleicher_tag_verhaeltnis :
    let a : Anspruch := ⟨1, 10, 70000⟩
    let b : Anspruch := ⟨2, 10, 50000⟩
    zuteilung 120000 a [b] = 70000 ∧ zuteilung 120000 b [a] = 50000 ∧
    zuteilung 119999 a [b] = 69999 ∧ zuteilung 119999 b [a] = 49999 := by
  decide

/-- Befund: Ein Gläubiger bekommt nie mehr als seine Forderung. -/
theorem zuteilung_le_betrag (v : Nat) (c : Anspruch) (andere : List Anspruch) :
    zuteilung v c andere ≤ c.betrag := by
  unfold zuteilung
  dsimp only
  split
  · exact Nat.le_refl _
  · rename_i h
    simp only [Nat.not_le] at h
    apply Nat.div_le_of_le_mul
    exact Nat.mul_le_mul_right c.betrag (Nat.le_of_lt h)

/-- Befund (§ 69 Abs 2): Ein späterer Gläubiger bekommt nichts, solange die früheren nicht voll gedeckt sind: Reicht der gepfändete Betrag nicht
    über die Summe der früher zugestellten Forderungen hinaus, ist die Zuteilung null. -/
theorem spaeter_nichts_vor_voller_deckung (v : Nat) (c : Anspruch) (andere : List Anspruch)
    (h : v ≤ summe (andere.filter (fun a => decide (a.tag < c.tag)))) : zuteilung v c andere = 0 := by
  unfold zuteilung
  dsimp only
  have h0 : v - summe (andere.filter (fun a => decide (a.tag < c.tag))) = 0 := by omega
  rw [h0]
  split
  · rename_i hle
    omega
  · simp

/-! ## Erstreckung des Pfandrechts bei Unterbrechung (§ 68 Abs 1) -/

/-- Zustand des der Forderung zugrunde liegenden Rechtsverhältnisses nach der Pfändung. -/
inductive Verlauf where
  /-- Das Arbeitsverhältnis bleibt aufrecht (§ 68 Abs 1 Satz 3). -/
  | aufrecht
  /-- Karenzierung (keine Unterbrechung, Satz 4). -/
  | karenz
  /-- Das Rechtsverhältnis endete am `ende` (letzter Tag) und beginnt wieder am `neubeginn`. -/
  | unterbrochen (ende neubeginn : Datum)
  deriving DecidableEq, Repr

/-- Ergebnis für die nach der Unterbrechung entstehenden Bezüge. -/
inductive Erstreckung where
  /-- Das Pfandrecht erstreckt sich auf die Bezüge. -/
  | besteht
  /-- Das Pfandrecht erstreckt sich nicht darauf. -/
  | erlischt
  deriving DecidableEq, Repr

/-- Die Unterbrechung dauert nicht mehr als ein Jahr (Lesart, siehe Kopf): Der Neubeginn liegt spätestens einen Tag nach dem Tag, der ein Jahr nach
    dem Ende liegt. -/
def hoechstEinJahr (ende neubeginn : Datum) : Bool := decide (neubeginn.toTag ≤ (plusJahre ende 1).toTag + 1)

/-- § 68 Abs 1 AbgEO. `selberDrittschuldner`: Die Forderung richtet sich nach der Unterbrechung gegen denselben Drittschuldner (bei Wechsel des
    Dienstgebers gilt es nicht, § 68 Abs 2 Satz 2). -/
def erstreckung (selberDrittschuldner : Bool) : Verlauf → Erstreckung
  | .aufrecht => .besteht
  | .karenz => .besteht
  | .unterbrochen e n => if selberDrittschuldner && hoechstEinJahr e n then .besteht else .erlischt

/-- Beispiele: Aufrechtes Arbeitsverhältnis und Karenz: Pfandrecht besteht; Unterbrechung von 31. Dezember 2026 bis 1. Juli 2027 beim selben Dienstgeber: besteht;
    bei anderem Dienstgeber: erlischt. -/
theorem erstreckung_beispiele :
    erstreckung true .aufrecht = .besteht ∧ erstreckung false .karenz = .besteht ∧
    erstreckung true (.unterbrochen ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩) = .besteht ∧
    erstreckung false (.unterbrochen ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩) = .erlischt := by
  decide

/-- Grenze (Lesart): Ende am 31. Dezember 2026: Wiederbeginn am 1. Jänner 2028 (die Unterbrechung ist genau ein Jahr) erstreckt, am 2. Jänner 2028
    nicht mehr. -/
theorem unterbrechung_grenze :
    erstreckung true (.unterbrochen ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩) = .besteht ∧
    erstreckung true (.unterbrochen ⟨2026, 12, 31⟩ ⟨2028, 1, 2⟩) = .erlischt := by
  decide

/-- Befund: Bei einem anderen Drittschuldner erstreckt sich das Pfandrecht nie auf Bezüge nach einer Unterbrechung. -/
theorem anderer_drittschuldner_erlischt (e n : Datum) :
    erstreckung false (.unterbrochen e n) = .erlischt := by
  simp [erstreckung]

/-! ## Drittschuldner: Erklärung, Anzeige, Haftung (§ 70), Überweisung (§ 71) -/

/-- Letzter Tag der Frist von vier Wochen, binnen der sich der Drittschuldner auf den Auftrag erklären soll (§ 70 Abs 1), ab Zustellung des
    Auftrags. -/
def erklaerungsfristEnde (k : Kalender) (zugestellt : Datum) : Tag := fristEndeWochen k zugestellt.toTag 4

/-- Grenze (§ 70 Abs 1): Auftrag zugestellt am Montag, 4. Jänner 2027: Die Frist endet am Montag, 1. Februar 2027; an diesem Tag ist die Erklärung
    noch rechtzeitig, am 2. Februar nicht mehr. -/
theorem erklaerung_grenze :
    erklaerungsfristEnde kalender2026 ⟨2027, 1, 4⟩ = tagNr 2027 2 1 ∧
    decide (tagNr 2027 2 1 ≤ erklaerungsfristEnde kalender2026 ⟨2027, 1, 4⟩) = true ∧
    decide (tagNr 2027 2 2 ≤ erklaerungsfristEnde kalender2026 ⟨2027, 1, 4⟩) = false := by
  decide

/-- Monat nach `d` (Jahr, Monat). -/
def folgemonat (d : Datum) : Nat × Nat := if d.monat = 12 then (d.jahr + 1, 1) else (d.jahr, d.monat + 1)

/-- Letzter Tag der Frist, innerhalb der der Drittschuldner die Beendigung des Rechtsverhältnisses anzeigen muss (§ 70 Abs 3): eine Woche nach dem
    Ende des Monats, der dem Monat der Beendigung folgt (Frist nach § 108 BAO ab dem letzten Tag dieses Folgemonats). -/
def beendigungMeldefristEnde (k : Kalender) (beendet : Datum) : Tag :=
  let fm := folgemonat beendet
  fristEndeWochen k (Datum.toTag ⟨fm.1, fm.2, tageImMonat fm.1 fm.2⟩) 1

/-- Beispiele (§ 70 Abs 3): Beendigung am 15. Oktober 2026: Folgemonat November, Ende 30. November (Montag), Frist bis Montag, 7. Dezember 2026. Beendigung
    am 10. Dezember 2026: Folgemonat Jänner 2027, Ende 31. Jänner (Sonntag), plus eine Woche: Sonntag, 7. Februar, verschoben auf Montag, 8. Februar 2027. -/
theorem beendigung_meldefrist_beispiele :
    beendigungMeldefristEnde kalender2026 ⟨2026, 10, 15⟩ = tagNr 2026 12 7 ∧
    beendigungMeldefristEnde kalender2026 ⟨2026, 12, 10⟩ = tagNr 2027 2 8 := by
  decide

/-- Die Obergrenze der Haftung des Drittschuldners bei Verletzung der Anzeigepflicht (§ 70 Abs 3 Satz 2): 1 000 Euro je Bezugsende, in Cent; höchstens
    der Schaden. -/
def haftungOberGrenze (bezugsenden schaden : Nat) : Nat := min schaden (bezugsenden * 100000)

/-- Grenze (§ 70 Abs 3): Bei zwei Bezugsenden (2 000,00 Euro) und einem Schaden von 2 000,00 Euro haftet der Drittschuldner voll, bei 2 000,01 Euro Schaden nur
    mit 2 000,00 Euro; bei einem Bezugsende nur mit 1 000,00 Euro. -/
theorem haftung_grenze :
    haftungOberGrenze 2 200000 = 200000 ∧ haftungOberGrenze 2 200001 = 200000 ∧ haftungOberGrenze 1 200000 = 100000 ∧
    haftungOberGrenze 3 150000 = 150000 := by
  decide

/-- Befund: Die Haftung übersteigt nie den Schaden und nie 1 000 Euro je Bezugsende. -/
theorem haftung_beschraenkt (b s : Nat) :
    haftungOberGrenze b s ≤ s ∧ haftungOberGrenze b s ≤ b * 100000 := by
  unfold haftungOberGrenze
  omega

/-- § 71 Abs 1 Satz 2 AbgEO: Erging ein Auftrag nach § 70 an den Drittschuldner, wird mit der Überweisung bis zum Ablauf der Äußerungsfrist gewartet:
    frühester Tag der Überweisung ist der Tag nach dem Endtag der Frist; ohne Auftrag gibt es keine Wartezeit. -/
def ueberweisungFruehestens (k : Kalender) (auftragZugestellt : Option Datum) (pfaendung : Tag) : Tag :=
  match auftragZugestellt with
  | some z => max pfaendung (erklaerungsfristEnde k z + 1)
  | none => pfaendung

/-- Beispiele: Pfändung am 4. Jänner 2027, Auftrag am selben Tag zugestellt: Überweisung frühestens am 2. Februar 2027; ohne Auftrag sofort. -/
theorem ueberweisung_wartet :
    ueberweisungFruehestens kalender2026 (some ⟨2027, 1, 4⟩) (tagNr 2027 1 4) = tagNr 2027 2 2 ∧
    ueberweisungFruehestens kalender2026 none (tagNr 2027 1 4) = tagNr 2027 1 4 := by
  decide

end AustrianLawLean.AbgEO.Forderungen
