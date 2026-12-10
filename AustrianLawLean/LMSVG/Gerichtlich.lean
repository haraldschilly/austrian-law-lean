import AustrianLawLean.LMSVG.Strafrahmen

/-!
# Gerichtliche Strafbestimmungen des Lebensmittelrechts (§§ 81 bis 87 LMSVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. LMSVG (Gesetzesnummer 20004546): § 81 (`NOR40153560`), § 82 (`NOR40074178`), § 83 (`NOR40074179`),
§ 85 (`NOR40080948`), § 86 (`NOR40163942`), § 87 (`NOR40074184`). § 81 gilt in dieser Fassung seit 7. 8. 2013, § 86 seit 12. 8. 2014; frühere Fassungen sind nicht gelesen. Eine kundgemachte
Fassung ab 1. Jänner 2027 gibt es nicht (Abfrage mit `--datum 2027-01-02`: dieselben Dokumentnummern).

Zitate:
* **§ 81 Abs 1 LMSVG:** „Wer gesundheitsschädliche Lebensmittel, Gebrauchsgegenstände oder kosmetische Mittel in Verkehr bringt, ist mit Freiheitsstrafe bis zu einem Jahr oder
  mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 81 Abs 2 LMSVG:** „Hat die im Abs. 1 mit Strafe bedrohte Tat die Gefahr der Verbreitung einer übertragbaren Krankheit unter Menschen zur Folge, so ist der Täter mit
  Freiheitsstrafe bis zu zwei Jahren, hat sie aber den Tod eines Menschen oder eine Gefahr für Leib oder Leben einer größeren Zahl von Menschen zur Folge, mit Freiheitsstrafe
  bis zu drei Jahren zu bestrafen.“
* **§ 81 Abs 3 LMSVG:** „Wer Fleisch, welches nach den Bestimmungen dieses Bundesgesetzes der Untersuchungspflicht unterliegt, oder Zubereitungen von solchem Fleisch als Lebensmittel
  in Verkehr bringt, ohne dass es den vorgeschriebenen Untersuchungen unterzogen wurde, oder genussuntaugliches Fleisch als Lebensmittel in Verkehr bringt, ist, sofern die
  Handlung nicht nach Abs. 1 mit Strafe bedroht ist, mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 82 LMSVG:** „(1) Wer eine im § 81 Abs. 1 mit Strafe bedrohte Handlung fahrlässig begeht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360
  Tagessätzen zu bestrafen. (2) Hat die im Abs. 1 mit Strafe bedrohte Tat den Tod eines Menschen oder eine Gefahr für Leib oder Leben einer größeren Zahl von Menschen zur Folge,
  so ist der Täter mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. (3) Wer eine im § 81 Abs. 3 mit Strafe bedrohte Handlung fahrlässig begeht, ist mit Geldstrafe bis zu 180
  Tagessätzen zu bestrafen.“
* **§ 83 Abs 1 LMSVG:** „Die den Gegenstand einer in den §§ 81 und 82 mit Strafe bedrohten Handlungen bildenden Lebensmittel, Gebrauchsgegenstände oder kosmetischen Mittel sind,
  ohne Rücksicht darauf, wem sie gehören, einzuziehen, es sei denn, dass trotz des vorangegangenen mit Strafe bedrohten Verhaltens Gewähr geboten ist, dass die Mittel, Gegenstände
  oder Stoffe nicht unter Verletzung der lebensmittelrechtlichen Vorschriften in Verkehr gebracht werden.“
* **§ 85 Abs 1 LMSVG:** „Im Strafurteil wegen einer nach den §§ 81 und 82 mit Strafe bedrohten Handlung ist auf die Veröffentlichung des Urteilsspruchs in einer oder mehreren
  periodischen Druckwerken auf Kosten des Verurteilten zu erkennen, wenn der Täter schon zweimal wegen Taten verurteilt worden ist, die auf der gleichen schädlichen Neigung
  beruhen wie die abgeurteilte Tat, und nach der Person des Täters und der Art der Tat zu befürchten ist, dass der Täter sonst weiterhin nach diesem Bundesgesetz strafbare Handlungen
  mit nicht bloß leichten Folgen begehen werde.“
* **§ 86 Abs 1 LMSVG:** „Der Unternehmer haftet für Geldstrafen, Kosten der Urteilsveröffentlichung und für gemäß § 20 Abs. 3 StGB für verfallen erklärte Geldbeträge, zu deren
  Zahlung ein Arbeitnehmer oder Beauftragter seines Betriebes wegen einer nach den §§ 81 und 82 mit Strafe bedrohten Handlung verurteilt worden ist, es sei denn, dass der
  Verurteilte die strafbare Handlung nicht im Rahmen der dienstlichen Obliegenheiten des Betriebes begangen hat.“
* **§ 86 Abs 3 Satz 1 und 2 LMSVG:** „Die Haftung ist in Anspruch zu nehmen, wenn die Geldstrafe, die Kosten oder die Geldbeträge aus dem beweglichen Vermögen des Verurteilten nicht
  eingebracht werden können. Der Einbringungsversuch kann unterbleiben, wenn Einbringungsmaßnahmen offenkundig aussichtslos sind.“
* **§ 86 Abs 4 LMSVG:** „Die Bestimmungen in Abs. 1 bis 3 sind auf Verbände im Sinn des Verbandsverantwortlichkeitsgesetzes, BGBl. I Nr. 151/2005, nicht anzuwenden.“
* **§ 87 LMSVG:** „Können die §§ 81 und 82 nur deshalb nicht angewendet werden, weil sich die Tat als eine mit strengerer Strafe bedrohte Handlung darstellt, so ist dennoch auf die in
  den §§ 83 bis 85 vorgesehenen Maßnahmen und auf die Haftung zu erkennen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §81" --gericht Justiz`, `"LMSVG §82"`, `"LMSVG §85"`, `"LMSVG §86"` (jeweils Justiz: 0 Treffer) und `"LMSVG §86" --gericht Vwgh` (zwei Treffer,
beide aus Ra 2017/10/0121). Es gibt damit **keinen Rechtssatz**, auf den sich das Modul stützt; die Sätze unten folgen allein dem Wortlaut.
* **VwGH Ra 2017/10/0121 (27. 2. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2017100121.L02`) zu §§ 36, 86 und 92: „Zwar wird in mehreren Bestimmungen auf den Verfall von Waren bzw.
  Geldbeträgen Bezug genommen (vgl. §§ 36 und 86 LMSVG 2006) […], somit die Möglichkeit der Verfallserklärung vorausgesetzt, doch ist dem LMSVG 2006 aktuell entgegen diesen Hinweisen
  keine ausdrückliche Grundlage für eine Verfallserklärung zu entnehmen.“ Der Rechtssatz betrifft das Verwaltungsstrafverfahren (Revision gegen eine Entscheidung eines Verwaltungsgerichts); § 86 Abs 1 spricht dagegen vom Verfall „gemäß § 20 Abs. 3 StGB“, also von dem im gerichtlichen
  Strafverfahren, und dazu sagt der Rechtssatz nichts. Das Modell lässt den Verfall von Geldbeträgen als Parameter offen (siehe `LMSVG/Verfolgung.lean`, Spannung 1).

## Befunde

* **Die Strafdrohung steigt mit dem Erfolg und sinkt bei Fahrlässigkeit (`strafdrohung_stufen`):** Vorsatz (Abs 1): bis ein Jahr, bei Ansteckungsgefahr bis zwei, bei Tod oder Gefahr für eine
  größere Zahl bis drei Jahre; fahrlässig: bis sechs Monate, bei Tod oder Gefahr bis zwei Jahre.
* **Bei Fahrlässigkeit und Ansteckungsgefahr bleibt es beim Grundrahmen (`fahrlaessig_ansteckung_grundrahmen`):** § 82 Abs 2 nennt nur Tod und Gefahr für Leib oder Leben, nicht die
  Ansteckungsgefahr; der Rahmen des Abs 1 gilt (Lesart aus dem Aufbau, Annahme 2).
* **Bei Fleisch (Abs 3) gibt es fahrlässig nur Geldstrafe (`fleisch_fahrlaessig_nur_geld`):** bis 180 Tagessätze, keine Freiheitsstrafe.
* **Zwei Vorverurteilungen und eine Befürchtung (`urteilsveroeffentlichung_zwingend`):** Die Urteilsveröffentlichung ist, wenn alle Voraussetzungen vorliegen, zwingend („ist […] zu erkennen“);
  eine Vorverurteilung genügt nicht.
* **Die Haftung des Unternehmers ist nachrangig (`haftung_nachrangig`):** Sie ist in Anspruch zu nehmen, wenn die Geldstrafe aus dem beweglichen Vermögen des Verurteilten nicht eingebracht werden
  kann; auf Verbände ist sie nicht anzuwenden.
* **Die Nebenfolgen gelten auch bei strengerer Strafe (`strengere_tat_nebenfolgen`):** Nach § 87 sind Einziehung (§ 83), Untersagung der Gewerbeausübung (§ 84) und Urteilsveröffentlichung (§ 85) und die Haftung auch
  dann auszusprechen, wenn die Tat nur wegen einer strengeren Strafdrohung nicht nach §§ 81, 82 bestraft wird.

## Annahmen

(1) Strafdrohungen in Monaten (Freiheitsstrafe) und Tagessätzen (Geldstrafe); die Höhe des Tagessatzes (StGB) ist nicht modelliert. (2) Fahrlässig begangene Tat mit Ansteckungsgefahr: Rahmen des § 82 Abs 1
(Lesart aus dem Aufbau; keine Rechtsprechung gefunden). (3) „Schon zweimal verurteilt“ heißt mindestens zwei Verurteilungen (Lesart; keine Rechtsprechung gefunden). (4) Ob ein Verhalten
gesundheitsschädlich ist, ist Parameter (siehe `LMSVG/Verbote.lean`). (5) § 84 (Untersagung der Gewerbeausübung: im Strafurteil, bei zwei einschlägigen Vorverurteilungen und Befürchtung, für ein bis fünf Jahre, `NOR40074180`) wurde gelesen, aber nicht modelliert; er kommt hier nur als Name in § 87 vor.

## Nicht modelliert

* § 84 (Untersagung der Gewerbeausübung; gelesen, nicht modelliert), die Verfahrensbestimmungen der StPO (§§ 443 bis 446), die Verwertung des Erlöses nach § 83 Abs 4, die Haftung nach § 86 Abs 2 (Verfahren).
* Die Strafzumessung (StGB), Strafregister, Diversion, Verbandsverantwortlichkeit (VbVG).
* Den Verfall von Geldbeträgen nach § 20 StGB (Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Gerichtlich

/-- Die gerichtlich strafbaren Handlungen. -/
inductive Delikt where
  /-- § 81 Abs 1: gesundheitsschädliche Lebensmittel, Gebrauchsgegenstände oder kosmetische Mittel in Verkehr bringen. -/
  | gesundheitsschaedlichInVerkehr
  /-- § 81 Abs 3: untersuchungspflichtiges oder genussuntaugliches Fleisch in Verkehr bringen (nicht, wenn Abs 1 zutrifft). -/
  | fleischOhneUntersuchung
  deriving DecidableEq, Repr

/-- Die Schuldform. -/
inductive Schuld where
  | vorsatz
  | fahrlaessig
  deriving DecidableEq, Repr

/-- Der Erfolg der Tat. -/
inductive Erfolg where
  /-- Kein qualifizierender Erfolg. -/
  | keiner
  /-- Gefahr der Verbreitung einer übertragbaren Krankheit unter Menschen (§ 81 Abs 2 erster Fall). -/
  | ansteckungsgefahr
  /-- Tod eines Menschen oder Gefahr für Leib oder Leben einer größeren Zahl von Menschen. -/
  | todOderGefahrGroessereZahl
  deriving DecidableEq, Repr

/-- Die Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten (`none`: nicht angedroht) und Geldstrafe bis zu so vielen Tagessätzen (`none`: nicht angedroht; Freiheitsstrafe und
    Geldstrafe sind in Abs 1 und 3 Alternativen). -/
structure Strafdrohung where
  freiheitsstrafeMonate : Option Nat
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- §§ 81 und 82: Die Strafdrohung. -/
def strafdrohung (d : Delikt) (s : Schuld) (e : Erfolg) : Strafdrohung :=
  match d, s, e with
  | .gesundheitsschaedlichInVerkehr, .vorsatz, .keiner => ⟨some 12, some 360⟩
  | .gesundheitsschaedlichInVerkehr, .vorsatz, .ansteckungsgefahr => ⟨some 24, none⟩
  | .gesundheitsschaedlichInVerkehr, .vorsatz, .todOderGefahrGroessereZahl => ⟨some 36, none⟩
  | .gesundheitsschaedlichInVerkehr, .fahrlaessig, .keiner => ⟨some 6, some 360⟩
  | .gesundheitsschaedlichInVerkehr, .fahrlaessig, .ansteckungsgefahr => ⟨some 6, some 360⟩
  | .gesundheitsschaedlichInVerkehr, .fahrlaessig, .todOderGefahrGroessereZahl => ⟨some 24, none⟩
  | .fleischOhneUntersuchung, .vorsatz, _ => ⟨some 6, some 360⟩
  | .fleischOhneUntersuchung, .fahrlaessig, _ => ⟨none, some 180⟩

/-- Beispiel für Nicht-Leerheit und Stufen: Jede Zeile des Wortlauts. -/
theorem strafdrohung_stufen :
    strafdrohung .gesundheitsschaedlichInVerkehr .vorsatz .keiner = ⟨some 12, some 360⟩ ∧
    strafdrohung .gesundheitsschaedlichInVerkehr .vorsatz .ansteckungsgefahr = ⟨some 24, none⟩ ∧
    strafdrohung .gesundheitsschaedlichInVerkehr .vorsatz .todOderGefahrGroessereZahl = ⟨some 36, none⟩ ∧
    strafdrohung .gesundheitsschaedlichInVerkehr .fahrlaessig .keiner = ⟨some 6, some 360⟩ ∧
    strafdrohung .gesundheitsschaedlichInVerkehr .fahrlaessig .todOderGefahrGroessereZahl = ⟨some 24, none⟩ := by
  decide

/-- Befund (Lesart, Annahme 2): Fahrlässig mit Ansteckungsgefahr gilt der Rahmen des Abs 1. -/
theorem fahrlaessig_ansteckung_grundrahmen :
    strafdrohung .gesundheitsschaedlichInVerkehr .fahrlaessig .ansteckungsgefahr =
      strafdrohung .gesundheitsschaedlichInVerkehr .fahrlaessig .keiner := by
  decide

/-- Befund: Fleisch fahrlässig nur Geldstrafe bis 180 Tagessätze, unabhängig vom Erfolg. -/
theorem fleisch_fahrlaessig_nur_geld (e : Erfolg) :
    strafdrohung .fleischOhneUntersuchung .fahrlaessig e = ⟨none, some 180⟩ := by
  cases e <;> decide

/-- Fahrlässig ist nie strenger als vorsätzlich bei gleichem Erfolg (Freiheitsstrafe in Monaten; `none` zählt als 0). -/
theorem fahrlaessig_nicht_strenger (d : Delikt) (e : Erfolg) :
    (strafdrohung d .fahrlaessig e).freiheitsstrafeMonate.getD 0 ≤ (strafdrohung d .vorsatz e).freiheitsstrafeMonate.getD 0 := by
  cases d <;> cases e <;> decide

/-- § 85 Abs 1: Muss auf Urteilsveröffentlichung erkannt werden? Zwei Vorverurteilungen auf gleicher schädlicher Neigung (Lesart: mindestens zwei) und Befürchtung weiterer Taten mit
    nicht bloß leichten Folgen. -/
def urteilsveroeffentlichungGeboten (vorverurteilungen : Nat) (befuerchtung : Bool) : Bool :=
  decide (2 ≤ vorverurteilungen) && befuerchtung

/-- Befund: Beide Voraussetzungen sind notwendig; ab zwei Vorverurteilungen mit Befürchtung ist sie zwingend. -/
theorem urteilsveroeffentlichung_zwingend :
    urteilsveroeffentlichungGeboten 2 true = true ∧ urteilsveroeffentlichungGeboten 1 true = false ∧
    urteilsveroeffentlichungGeboten 0 true = false ∧ urteilsveroeffentlichungGeboten 3 false = false ∧
    urteilsveroeffentlichungGeboten 3 true = true := by
  decide

/-- Wer der Verurteilte ist und wie er handelte (für § 86). -/
structure Verurteilung where
  /-- Der Verurteilte ist Arbeitnehmer oder Beauftragter des Betriebs des Unternehmers. -/
  arbeitnehmerOderBeauftragter : Bool
  /-- Die Tat wurde im Rahmen der dienstlichen Obliegenheiten des Betriebs begangen. -/
  imRahmenDienstlicherObliegenheiten : Bool
  /-- Der Unternehmer ist ein Verband im Sinn des VbVG (dann gilt § 86 Abs 1 bis 3 nicht). -/
  verband : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Haftungsprüfung. -/
inductive Haftung where
  /-- Der Unternehmer haftet für Geldstrafen, Kosten der Urteilsveröffentlichung und für verfallen erklärte Geldbeträge (Abs 1). -/
  | haftet
  /-- Der Unternehmer haftet nicht. -/
  | haftetNicht
  deriving DecidableEq, Repr

/-- § 86 Abs 1 und 4: Haftung des Unternehmers. -/
def haftung (v : Verurteilung) : Haftung :=
  if v.arbeitnehmerOderBeauftragter && v.imRahmenDienstlicherObliegenheiten && !v.verband then .haftet else .haftetNicht

/-- § 86 Abs 3: Ist die Haftung in Anspruch zu nehmen? Wenn die Beträge aus dem beweglichen Vermögen des Verurteilten nicht eingebracht werden können; der Einbringungsversuch kann
    unterbleiben, wenn Maßnahmen offenkundig aussichtslos sind (dann gilt „nicht eingebracht werden können“ als gegeben). -/
def haftungInAnspruch (h : Haftung) (einbringlichBeimVerurteilten offenkundigAussichtslos : Bool) : Bool :=
  decide (h = .haftet) && (!einbringlichBeimVerurteilten || offenkundigAussichtslos)

/-- Befund: Die Haftung entfällt außerhalb der dienstlichen Obliegenheiten und bei Verbänden; sie wird nur in Anspruch genommen, wenn die Einbringung beim Verurteilten scheitert oder
    offenkundig aussichtslos ist. -/
theorem haftung_nachrangig :
    haftung ⟨true, true, false⟩ = .haftet ∧ haftung ⟨true, false, false⟩ = .haftetNicht ∧
    haftung ⟨true, true, true⟩ = .haftetNicht ∧ haftung ⟨false, true, false⟩ = .haftetNicht ∧
    haftungInAnspruch .haftet true false = false ∧ haftungInAnspruch .haftet false false = true ∧
    haftungInAnspruch .haftet true true = true ∧ haftungInAnspruch .haftetNicht false false = false := by
  decide

/-- § 87: Die Nebenfolgen (§§ 83 bis 85) und die Haftung sind auszusprechen, wenn die Tat nach §§ 81 oder 82 strafbar ist oder nur wegen einer strengeren Strafdrohung nicht danach bestraft
    wird. -/
def nebenfolgenAuszusprechen (strafbarNach81Oder82 nurWegenStrengererDrohungNicht : Bool) : Bool :=
  strafbarNach81Oder82 || nurWegenStrengererDrohungNicht

/-- Befund: § 87 erweitert die Nebenfolgen auf Taten mit strengerer Strafdrohung. -/
theorem strengere_tat_nebenfolgen :
    nebenfolgenAuszusprechen true false = true ∧ nebenfolgenAuszusprechen false true = true ∧
    nebenfolgenAuszusprechen false false = false := by
  decide

/-- § 83 Abs 1: Einziehung, es sei denn, es ist Gewähr geboten, dass die Gegenstände nicht unter Verletzung lebensmittelrechtlicher Vorschriften in Verkehr gebracht werden. -/
def einzuziehen (gewaehrGeboten : Bool) : Bool := !gewaehrGeboten

/-- Befund: Die Einziehung ist der Regelfall; die Gewähr rechtmäßigen Verhaltens ist die einzige Ausnahme nach Abs 1. -/
theorem einziehung_regelfall : einzuziehen false = true ∧ einzuziehen true = false := by
  decide

end AustrianLawLean.LMSVG.Gerichtlich
