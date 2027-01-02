import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Auslagerung wesentlicher bankbetrieblicher Aufgaben (§ 25 BWG samt Anlage)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 25 (`NOR40198751`), Anl. 5 (`NOR40198753`).

Zitate:
* **§ 25 BWG:**
  * § 25 Abs 1 Satz 1: „Kreditinstitute haben jederzeit über angemessene Personalressourcen zu verfügen.“
  * § 25 Abs 1 Satz 2: „Beim Rückgriff auf Dritte (Dienstleister) zur Wahrnehmung wesentlicher bankbetrieblicher Aufgaben sind angemessene Vorkehrungen gemäß der Anlage zu § 25 zu treffen.“
  * § 25 Abs 1 Satz 3: „Die Auslagerung wesentlicher bankbetrieblicher Aufgaben darf weder die Qualität der internen Kontrolle des Kreditinstituts noch die Beaufsichtigung des Kreditinstituts durch die FMA im Hinblick auf die Erfüllung der Anforderungen der in § 69 genannten Bestimmungen beeinträchtigen.“
  * § 25 Abs 1 Satz 4: „Bei Abschluss, Durchführung oder Kündigung einer Vereinbarung über die Auslagerung von wesentlichen bankbetrieblichen Aufgaben ist mit der gebotenen Professionalität und Sorgfalt zu verfahren.“
  * § 25 Abs 1 Satz 5: „Insbesondere ist eine klare Aufteilung der Rechte und Pflichten zwischen dem Kreditinstitut und dem Dienstleister in Form einer schriftlichen Vereinbarung vorzunehmen.“
  * § 25 Abs 1 Satz 6: „Ein besonders hoher Sorgfaltsmaßstab ist bei Auslagerungen an einen Dienstleister mit Sitz in einem Drittland anzulegen.“
  * § 25 Abs 2: „Eine bankbetriebliche Aufgabe gilt als wesentlich im Sinne des Abs. 1, wenn deren unzureichende oder unterlassene Wahrnehmung die kontinuierliche Einhaltung der Verpflichtungen des Kreditinstituts gemäß diesem Bundesgesetz oder anderer in § 69 genannten anwendbaren Bestimmungen, seine Solvabilität, Liquidität oder die Solidität oder Kontinuität der betriebenen Bankgeschäfte beeinträchtigen würde.“
  * § 25 Abs 3 Satz 1: „Die Auslagerung wesentlicher bankbetrieblicher Aufgaben darf nicht“
  * § 25 Abs 3 Z 1: „zu einer Delegation der Aufgaben der Geschäftsleitung führen;“
  * § 25 Abs 3 Z 2: „das Verhältnis und die Pflichten des Kreditinstituts gegenüber seinen Geschäftspartnern und Kunden gemäß diesem Bundesgesetz verändern;“
  * § 25 Abs 3 Z 3: „die Einhaltung der in § 69 genannten Bestimmungen behindern oder erschweren und“
  * § 25 Abs 3 Z 4: „zu einem Entfall oder einer Veränderung der übrigen Voraussetzungen, unter denen dem Kreditinstitut die Konzession erteilt wurde, führen.“
  * § 25 Abs 4: „Sofern das Kreditinstitut und der Dienstleister derselben Kreditinstitutsgruppe, demselben institutsbezogenen Sicherungssystem gemäß Art. 113 Abs. 7 der Verordnung (EU) Nr. 575/2013 oder demselben Kreditinstitute-Verbund angehören, kann berücksichtigt werden, in welchem Umfang der Dienstleister kontrolliert oder sein Handeln beeinflusst werden kann.“
  * § 25 Abs 5 Satz 1: „Kreditinstitute haben der FMA die beabsichtigte Auslagerung wesentlicher bankbetrieblicher Aufgaben vor Abschluss einer Vereinbarung gemäß Abs. 1 schriftlich anzuzeigen.“
  * § 25 Abs 5 Satz 2: „Die FMA kann von Kreditinstituten alle erforderlichen Auskünfte über Dienstleister, mit denen Auslagerungsverträge geschlossen werden sollen oder bereits wurden, verlangen.“
  * § 25 Abs 5 Satz 3: „Solche Auskünfte dürfen nicht unter Berufung auf eine nach anderen Vorschriften bestehende Verschwiegenheitspflicht verweigert werden.“
  * § 25 Abs 5 Satz 4: „Kreditinstitute haben die jederzeitige Verfügbarkeit der notwendigen Informationen sicherzustellen, auch wenn der Dienstleister seinen Sitz in einem Drittland hat.“
* **Anlage zu § 25 Z 1 (Auszug):** „Der Dienstleister hat über die Eignung, die Kapazität sowie alle gesetzlich vorgeschriebenen
  Zulassungen zu verfügen“
* **Anlage zu § 25 Z 7 (Auszug):** „das Kreditinstitut muss die Auslagerungsvereinbarung erforderlichenfalls kündigen können“
* **Anlage zu § 25 Z 9 (Auszug):** „müssen tatsächlich Zugang zu den mit den ausgelagerten Tätigkeiten zusammenhängenden Daten und zu
  den Geschäftsräumen des Dienstleisters haben“
* **Anlage zu § 25 Z 11 (Auszug):** „sollte dies angesichts der ausgelagerten Funktion, Dienstleistung oder Tätigkeit erforderlich
  sein“
* **Anlage zu § 25 Z 12 (Auszug):** „bei Auslagerungen an einen Dienstleister mit Sitz im Drittland“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. Treffer zu § 25: Justiz 2, VwGH 14. Sie betreffen die frühere Liquiditätsregel des § 25 (bis 2014) und § 25 Abs 6 in
der Fassung vor BGBl. I Nr. 183/2013, nicht die Auslagerung. Zur geltenden Regelung nichts gefunden.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Die Bewertungen (Eignung, Überwachung, Zugang und so weiter) sind Eingaben. Verstöße werden gemeldet; ist keiner
angegeben, bleibt das Ergebnis `offen`, weil Satz 4 einen offenen Sorgfaltsmaßstab setzt und andere Regeln (etwa zur
Informations- und Kommunikationstechnik in Unionsrecht) dazukommen können; diese sind nicht geprüft. „Vor Abschluss“ (Abs 5) ist bei
Anzeige am Tag des Abschlusses `offen`.

## Nicht modelliert

* @nicht-modelliert p25/abs1/satz1: Personalressourcen, Dauerpflicht ohne Auslagerung.
* @nicht-modelliert p25/abs1/satz4: offener Sorgfaltsmaßstab.
* @nicht-modelliert p25/abs1/satz6: höherer Sorgfaltsmaßstab bei Drittland, ohne greifbare Schwelle (siehe Anlage Z 12).
* @nicht-modelliert p25/abs4: Ermessen bei Konzern, Sicherungssystem oder Verbund („kann berücksichtigt werden“).
* @nicht-modelliert p25/abs5/satz2, p25/abs5/satz3: Auskunftsrecht der FMA.
* @nicht-modelliert p25/abs5/satz4: Verfügbarkeit der Informationen, Dauerpflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 BWG mit Anlage: wann eine Auslagerung wesentlich ist, welche Vorkehrungen fehlen, wann anzuzeigen ist | `bwg_auslagerung_wesentlich`, `bwg_auslagerung_verstoss`, `bwg_auslagerung_anzeige`

namespace AustrianLawLean.BWG.Auslagerung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-- § 25 Abs 2: Was die unzureichende oder unterlassene Wahrnehmung der Aufgabe beeinträchtigen würde. -/
structure Folgen where
  /-- Die kontinuierliche Einhaltung der Pflichten nach dem BWG und den Bestimmungen des § 69. -/
  einhaltung : Bool
  solvabilitaet : Bool
  liquiditaet : Bool
  /-- Die Solidität oder Kontinuität der Bankgeschäfte. -/
  soliditaet : Bool

/-- § 25 Abs 2: Ist die Aufgabe wesentlich? * @key p25/abs2 -/
def wesentlich (f : Folgen) : Bool := f.einhaltung || f.solvabilitaet || f.liquiditaet || f.soliditaet

/-- Abs 3: Was die Auslagerung nicht bewirken darf, und Abs 1 Satz 3: interne Kontrolle und Aufsicht. -/
structure Wirkungen where
  delegiertGeschaeftsleitung : Bool
  aendertKundenverhaeltnis : Bool
  behindertBestimmungen : Bool
  beruehrtKonzessionsvoraussetzungen : Bool
  beeintraechtigtKontrolle : Bool
  beeintraechtigtAufsicht : Bool

/-- Anlage zu § 25, Z 1 bis 12: ist die Vorkehrung vorhanden? `notfallplanErforderlich` (Z 11) und `drittland` (Z 12)
    sind Merkmale des Falls. -/
structure Anlage where
  eignung : Bool
  leistungsbewertung : Bool
  ueberwachungDurchDienstleister : Bool
  schritteBeiZweifeln : Bool
  ueberwachungDurchInstitut : Bool
  meldepflicht : Bool
  kuendigungOhneBruch : Bool
  zusammenarbeitBehoerden : Bool
  zugang : Bool
  vertraulichkeit : Bool
  notfallplanErforderlich : Bool
  notfallplan : Bool
  drittland : Bool
  drittlandUeberwachung : Bool

/-- Z 1 bis 12 erfüllt. -/
def anlageErfuellt (a : Anlage) : Bool :=
  a.eignung && a.leistungsbewertung && a.ueberwachungDurchDienstleister && a.schritteBeiZweifeln && a.ueberwachungDurchInstitut &&
  a.meldepflicht && a.kuendigungOhneBruch && a.zusammenarbeitBehoerden && a.zugang && a.vertraulichkeit &&
  (!a.notfallplanErforderlich || a.notfallplan) && (!a.drittland || a.drittlandUeberwachung)

/-- Keine der verbotenen Wirkungen. -/
def ohneVerboteneWirkung (w : Wirkungen) : Bool :=
  !(w.delegiertGeschaeftsleitung || w.aendertKundenverhaeltnis || w.behindertBestimmungen || w.beruehrtKonzessionsvoraussetzungen ||
    w.beeintraechtigtKontrolle || w.beeintraechtigtAufsicht)

/-- Verstößt die Auslagerung gegen § 25? `ja`, wenn bei einer wesentlichen Aufgabe die schriftliche Vereinbarung fehlt, eine
    verbotene Wirkung eintritt oder eine Vorkehrung der Anlage fehlt; sonst `offen`. Bei Instituten, die § 3 ausnimmt, gilt
    die Regel nicht (`nein`).
    * @key p25/abs1/satz2
    * @key p25/abs1/satz3
    * @key p25/abs1/satz5
    * @key p25/abs3/satz1
    * @key p25/abs3/z1
    * @key p25/abs3/z2
    * @key p25/abs3/z3
    * @key p25/abs3/z4 -/
def verstoesst (investment : Bool) (u : Umfang) (f : Folgen) (schriftlich : Bool) (w : Wirkungen) (a : Anlage) : Wertung :=
  unter investment u .auslagerung
    (if wesentlich f && !(schriftlich && ohneVerboteneWirkung w && anlageErfuellt a) then .ja else .offen)

/-- § 25 Abs 5 Satz 1: War die schriftliche Anzeige an die FMA vor Abschluss? Nötig ist sie nur bei wesentlichen Aufgaben
    (`wesentlich`). Am Tag des Abschlusses `offen`.
    * @key p25/abs5/satz1 -/
def anzeigeVorAbschluss (schriftlich : Bool) (anzeige abschluss : Datum) : Wertung :=
  if !schriftlich then .nein
  else if Datum.lt anzeige abschluss then .ja
  else if Datum.lt abschluss anzeige then .nein else .offen

private def folgenKeine : Folgen := ⟨false, false, false, false⟩
private def folgenLiquiditaet : Folgen := ⟨false, false, true, false⟩
private def wirkungKeine : Wirkungen := ⟨false, false, false, false, false, false⟩
private def anlageMuster : Anlage := ⟨true, true, true, true, true, true, true, true, true, true, false, false, false, false⟩

/-- **Wesentlich:** Schon eine der vier Beeinträchtigungen genügt; ohne eine ist die Aufgabe nicht wesentlich. -/
theorem bwg_auslagerung_wesentlich :
    wesentlich folgenKeine = false ∧ wesentlich folgenLiquiditaet = true ∧
    wesentlich ⟨true, false, false, false⟩ = true ∧ wesentlich ⟨false, true, false, false⟩ = true ∧
    wesentlich ⟨false, false, false, true⟩ = true := by
  decide

/-- **Verstöße:** Fehlt die Schriftform, der Zugang oder delegiert die Auslagerung die Geschäftsleitung, verstößt eine
    wesentliche Auslagerung gegen § 25; eine nicht wesentliche bleibt offen. Notfallplan und Drittlandüberwachung zählen nur,
    wenn erforderlich. -/
theorem bwg_auslagerung_verstoss :
    verstoesst false .keine folgenLiquiditaet true wirkungKeine anlageMuster = .offen ∧
    verstoesst false .keine folgenLiquiditaet false wirkungKeine anlageMuster = .ja ∧
    verstoesst false .keine folgenLiquiditaet true ⟨true, false, false, false, false, false⟩ anlageMuster = .ja ∧
    verstoesst false .keine folgenLiquiditaet true ⟨false, false, false, false, false, true⟩ anlageMuster = .ja ∧
    verstoesst false .keine folgenLiquiditaet true wirkungKeine { anlageMuster with zugang := false } = .ja ∧
    verstoesst false .keine folgenLiquiditaet true wirkungKeine { anlageMuster with notfallplanErforderlich := true } = .ja ∧
    verstoesst false .keine folgenLiquiditaet true wirkungKeine { anlageMuster with drittland := true } = .ja ∧
    verstoesst false .keine folgenKeine false wirkungKeine anlageMuster = .offen ∧
    verstoesst false .ganz folgenLiquiditaet false wirkungKeine anlageMuster = .nein ∧
    verstoesst true .keine folgenLiquiditaet false wirkungKeine anlageMuster = .offen ∧
    ohneVerboteneWirkung wirkungKeine = true ∧ ohneVerboteneWirkung ⟨false, true, false, false, false, false⟩ = false ∧
    ohneVerboteneWirkung ⟨false, false, true, false, false, false⟩ = false ∧ ohneVerboteneWirkung ⟨false, false, false, true, false, false⟩ = false ∧
    ohneVerboteneWirkung ⟨false, false, false, false, true, false⟩ = false := by
  decide

/-- **Anzeige:** Vor dem Vertrag ja, nach ihm nein, am selben Tag offen; mündlich genügt nicht. -/
theorem bwg_auslagerung_anzeige :
    anzeigeVorAbschluss true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .ja ∧ anzeigeVorAbschluss true ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .offen ∧
    anzeigeVorAbschluss true ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ = .nein ∧ anzeigeVorAbschluss false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.BWG.Auslagerung
