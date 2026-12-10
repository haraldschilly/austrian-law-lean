/-!
# Probenahme bei der amtlichen Kontrolle (§ 36 LMSVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Lebensmittelsicherheits- und Verbraucherschutzgesetz (LMSVG, Gesetzesnummer 20004546): § 36 (`NOR40279507`,
ab 1. September 2026). Eine kundgemachte Fassung ab 1. Jänner 2027 gibt es nicht (Abfrage mit `--datum 2027-01-02`: dieselbe Dokumentnummer).

Zitate:
* **§ 36 Abs 2 LMSVG (Sätze 1 bis 3):** „Die entnommene Probe ist, soweit dies ihrer Natur nach möglich ist und dadurch nicht ihre einwandfreie Beurteilung bei der Untersuchung
  und Begutachtung vereitelt wird oder im Folgenden nicht anderes bestimmt ist, in drei annähernd gleiche Teile zu teilen; hernach ist jeder Teil zweckentsprechend zu verpacken
  und zu versiegeln. Ein Teil der Probe wird als amtliche Probe der Untersuchung und Begutachtung zugeführt. Die restlichen Teile sind im Unternehmen als Gegenproben zurückzulassen.“
* **§ 36 Abs 3 LMSVG:** „Ist eine Teilung der entnommenen Probe ihrer Natur nach nicht möglich, so ist die Probe ohne vorherige Teilung als amtliche Probe der Untersuchung zuzuführen.
  Sind noch augenscheinlich gleiche Einheiten der Ware vorhanden, so ist eine ausreichende Zahl der Einheiten zu entnehmen und dem Unternehmer amtlich verschlossen als Gegenproben
  zurückzulassen.“
* **§ 36 Abs 4 LMSVG:** „Erfolgt die Probenziehung beim Hersteller, ist abweichend von Abs. 2 die Probe in eine amtliche Probe und eine Gegenprobe zu teilen.“
* **§ 36 Abs 5 LMSVG (Satz 1):** „Abweichend von Abs. 2 wird bei Probenahme zum alleinigen Zweck der Untersuchungen auf Kontaminanten gemäß der Verordnung (EWG) Nr. 315/93 oder auf das
  Vorhandensein von Spuren genetisch veränderter Lebensmittel gemäß der Verordnung (EG) Nr. 1829/2003 nur eine Probe amtlich entnommen.“
* **§ 36 Abs 10 LMSVG:** „Für die entnommene amtliche Probe ist auf Verlangen des Unternehmers eine Entschädigung vom Bund zu leisten, sofern der Wert der Probe 150 € – bezogen auf den
  Einstandspreis der Ware – übersteigt. Die Entschädigung entfällt, wenn auf Grund dieser Probe entweder eine bestimmte Person bestraft, verurteilt oder auf den Verfall der betreffenden
  Ware erkannt worden ist. Für Gegenproben ist keine Entschädigung zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §36" --gericht Vwgh` (vier Treffer, alle gelesen).
* **VwGH Ra 2019/10/0001 (5. 11. 2020), Rechtssatz** (`ECLI:AT:VWGH:2020:RA2019100001.L01`): „§ 36 Abs. 2 LMSVG 2006 sieht als Regelfall die Teilung der entnommenen Warenproben in drei annähernd gleiche Teile
  vor, wobei ein Teil als amtliche Probe der Untersuchung und Begutachtung zuzuführen ist und die (beiden) restlichen Teile im Unternehmen als Gegenprobe zurückzulassen sind. Gemäß Abs. 3
  legcit. ist die Zuführung der Probe zur Untersuchung ohne vorherige Teilung nur dann zulässig, wenn die Teilung der entnommenen Probe ihrer Natur nach nicht möglich ist.“ Und weiter:
  „Bereits im Fall eines (unzulässigen) Nichtzurücklassens einer Gegenprobe wird das Recht des Unternehmens auf Einholung eines Gegengutachtens nach Maßgabe der Rechtsprechung des EuGH verletzt“
  (Modell: `rechtAufGegengutachtenVerletzt`).
* **VwGH Ra 2017/10/0100 (27. 3. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2017100100.L01`): „Der Frage, ob einem Lebensmittelunternehmer eine Gegenprobe nach Maßgabe des § 36 Abs. 2 und 3 LMSVG 2006 zurückgelassen
  wurde, kommt Relevanz im Hinblick auf die Verwertbarkeit des amtlichen Gutachtens zu“. Das Modell zieht daraus keine Folge für die Verwertbarkeit (Annahme 3).

## Befunde

* **Teilung in drei ist der Regelfall (`teilung_faelle`):** Abs 3 (ungeteilt) gilt nur, wenn die Probe ihrer Natur nach nicht teilbar ist (VwGH Ra 2019/10/0001); beim Hersteller (Abs 4) wird in
  zwei Teile geteilt; bei alleiniger Untersuchung auf Kontaminanten oder gentechnisch veränderte Spuren (Abs 5) gilt eine eigene Regel.
* **Die Entschädigung hat eine scharfe Grenze (`entschaedigung_grenze`):** Der Wert muss 150 Euro (Einstandspreis) **übersteigen**; genau 150,00 Euro genügt nicht, 150,01 Euro schon. Sie entfällt bei
  Bestrafung, Verurteilung oder Verfall auf Grund der Probe, und es gibt sie nur auf Verlangen und nur für die amtliche Probe.
* **Eine Gegenprobe, die geboten wäre, aber fehlt, verletzt das Recht auf Gegengutachten (`gegenprobe_fehlt`):** nach VwGH Ra 2019/10/0001; die Prüfung hängt daran, ob eine Gegenprobe gesetzlich vorgesehen
  war (`Teilung.gegenproben`).

## Annahmen

(1) Beträge in Cent als `Nat`; der Wert der Probe ist der Einstandspreis der Ware. (2) Probenahme beim Hersteller und nicht teilbare Probe: Abs 3 geht vor, weil Abs 4 nur „abweichend von Abs. 2“ gilt und
Abs 2 selbst nur für teilbare Proben gilt (Lesart; keine Rechtsprechung gefunden). Probenahme zum alleinigen Zweck des Abs 5 geht allen anderen vor; Abs 5 verweist auf Abs 3 und 4 „sinngemäß“, die Zahl der
Gegenproben ist dann nicht festgelegt. (3) Ob das Fehlen der Gegenprobe das Gutachten unverwertbar macht, steht im Rechtssatz nicht ausdrücklich; das Modell sagt nur, dass das Recht auf Gegengutachten verletzt wird.
(4) Die Entschädigung wird nur dem Grunde nach modelliert; § 36 Abs 10 nennt keine Berechnung. (5) Der Entfall der Entschädigung bei „Verfall der betreffenden Ware“ (Abs 10 Satz 2) setzt voraus, dass auf Verfall erkannt wurde; ob das im
Verwaltungsstrafverfahren möglich ist, ist umstritten (VwGH Ra 2017/10/0121, `LMSVG/Verfolgung.lean`, Spannung 1); das Modell nimmt die Eingabe `bestraftVerurteiltOderVerfall` als gegeben. (6) Die Zahl der zurückgelassenen Gegenproben ist Eingabe; ob Gegenproben ordnungsgemäß verpackt und
versiegelt wurden (Abs 2 Satz 1), prüft das Modell nicht.

## Nicht modelliert

* Probenahme im Internethandel und der Ort der Probenahme (Abs 1), Pflichten zur Information des Herstellers und Aufbewahrung (Abs 6 bis 8, 11), Begleitschreiben (Abs 12), Vorprüfungen (Abs 13).
* Die Probenahme nach VO (EU) 2017/625 Art 36 und die Verordnungen (EWG) Nr. 315/93, (EG) Nr. 1829/2003 im Einzelnen, Untersuchung und Begutachtung (§ 68 ff).
* Fristen und Lagerbedingungen der Gegenproben (Richtlinien nach Abs 8).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Probenahme

/-- Die Umstände der Probenahme. Keine Voreinstellung: Jede Angabe wird gemacht. -/
structure Probe where
  /-- Die Probenziehung erfolgt beim Hersteller (Abs 4). -/
  beimHersteller : Bool
  /-- Die Probe ist ihrer Natur nach teilbar, ohne dass ihre einwandfreie Beurteilung vereitelt wird (Abs 2, 3). -/
  teilbar : Bool
  /-- Es sind noch augenscheinlich gleiche Einheiten der Ware vorhanden (Abs 3 Satz 2). -/
  gleicheEinheitenVorhanden : Bool
  /-- Alleiniger Zweck sind Untersuchungen auf Kontaminanten oder auf Spuren genetisch veränderter Lebensmittel (Abs 5). -/
  nurKontaminantenOderGvo : Bool
  deriving DecidableEq, Repr

/-- Wie die Probe zu behandeln ist. -/
inductive Teilung where
  /-- Abs 2: drei annähernd gleiche Teile, ein Teil amtlich, zwei Gegenproben. -/
  | dreiTeile
  /-- Abs 4: eine amtliche Probe und eine Gegenprobe. -/
  | zweiTeile
  /-- Abs 3 Satz 1 und 2: ungeteilt als amtliche Probe; ausreichend viele gleiche Einheiten als Gegenproben. -/
  | ungeteiltMitGegenprobenAusEinheiten
  /-- Abs 3 Satz 1: ungeteilt als amtliche Probe; es sind keine gleichen Einheiten da, eine Gegenprobe sieht das Gesetz dann nicht vor. -/
  | ungeteiltOhneGegenprobe
  /-- Abs 5: nur eine Probe amtlich entnommen; amtliche Probe und Gegenproben aus dem Homogenisat im Labor. -/
  | eineProbeHomogenisatImLabor
  deriving DecidableEq, Repr

/-- § 36 Abs 2 bis 5: Wie ist die Probe zu behandeln? -/
def teilung (p : Probe) : Teilung :=
  if p.nurKontaminantenOderGvo then .eineProbeHomogenisatImLabor
  else if p.teilbar then (if p.beimHersteller then .zweiTeile else .dreiTeile)
  else if p.gleicheEinheitenVorhanden then .ungeteiltMitGegenprobenAusEinheiten
  else .ungeteiltOhneGegenprobe

/-- Die Zahl der Gegenproben, soweit das Gesetz sie festlegt (`none`: „ausreichende Zahl“ beziehungsweise nicht festgelegt). -/
def Teilung.gegenproben : Teilung → Option Nat
  | .dreiTeile => some 2
  | .zweiTeile => some 1
  | .ungeteiltMitGegenprobenAusEinheiten => none
  | .ungeteiltOhneGegenprobe => some 0
  | .eineProbeHomogenisatImLabor => none

/-- Nicht-Leerheit und Fälle: Jede der fünf Behandlungen wird von einem Beispiel erreicht. -/
theorem teilung_faelle :
    teilung ⟨false, true, true, false⟩ = .dreiTeile ∧
    teilung ⟨true, true, true, false⟩ = .zweiTeile ∧
    teilung ⟨false, false, true, false⟩ = .ungeteiltMitGegenprobenAusEinheiten ∧
    teilung ⟨false, false, false, false⟩ = .ungeteiltOhneGegenprobe ∧
    teilung ⟨true, true, true, true⟩ = .eineProbeHomogenisatImLabor ∧
    teilung ⟨true, false, true, false⟩ = .ungeteiltMitGegenprobenAusEinheiten ∧
    Teilung.gegenproben .dreiTeile = some 2 ∧ Teilung.gegenproben .zweiTeile = some 1 := by
  decide

/-- Das Recht des Unternehmens auf Gegengutachten ist verletzt, wenn eine Gegenprobe nach § 36 vorgesehen war, aber keine zurückgelassen wurde (VwGH Ra 2019/10/0001). Wo das Gesetz keine feste
    Zahl nennt, ist nur die Probe aus gleichen Einheiten ohne zurückgelassene Einheit eine Verletzung; für den Laborfall nach Abs 5 trifft das Modell keine Aussage: `none`, nicht `some false`. -/
def rechtAufGegengutachtenVerletzt (t : Teilung) (zurueckgelassen : Nat) : Option Bool :=
  match t with
  | .eineProbeHomogenisatImLabor => none
  | .ungeteiltMitGegenprobenAusEinheiten => some (decide (zurueckgelassen = 0))
  | .dreiTeile => some (decide (zurueckgelassen < 2))
  | .zweiTeile => some (decide (zurueckgelassen < 1))
  | .ungeteiltOhneGegenprobe => some false

/-- Befund: Bei Dreiteilung fehlt eine Gegenprobe oder fehlen beide: verletzt; beide zurückgelassen: nicht; bei Zweiteilung genügt eine; bei der Probe aus gleichen Einheiten ist keine
    zurückgelassene Einheit eine Verletzung, im Labor-Fall bleibt offen (`none`: keine Aussage). -/
theorem gegenprobe_fehlt :
    rechtAufGegengutachtenVerletzt .dreiTeile 0 = some true ∧ rechtAufGegengutachtenVerletzt .dreiTeile 1 = some true ∧
    rechtAufGegengutachtenVerletzt .dreiTeile 2 = some false ∧ rechtAufGegengutachtenVerletzt .zweiTeile 1 = some false ∧
    rechtAufGegengutachtenVerletzt .zweiTeile 0 = some true ∧
    rechtAufGegengutachtenVerletzt .ungeteiltMitGegenprobenAusEinheiten 0 = some true ∧
    rechtAufGegengutachtenVerletzt .ungeteiltMitGegenprobenAusEinheiten 3 = some false ∧
    rechtAufGegengutachtenVerletzt .ungeteiltOhneGegenprobe 0 = some false ∧
    rechtAufGegengutachtenVerletzt .eineProbeHomogenisatImLabor 0 = none := by
  decide

/-- Wovon die Entschädigung abhängt. -/
structure Entschaedigungsfall where
  /-- Einstandspreis der amtlichen Probe in Cent. -/
  einstandspreisCent : Nat
  /-- Der Unternehmer hat die Entschädigung verlangt. -/
  verlangt : Bool
  /-- Auf Grund dieser Probe wurde eine bestimmte Person bestraft, verurteilt oder der Verfall der Ware ausgesprochen. -/
  bestraftVerurteiltOderVerfall : Bool
  /-- Es handelt sich um eine Gegenprobe. -/
  gegenprobe : Bool
  deriving DecidableEq, Repr

/-- Der Ausgang. -/
inductive Entschaedigung where
  /-- Der Bund hat eine Entschädigung zu leisten (die Höhe regelt § 36 Abs 10 nicht). -/
  | anspruch
  /-- Kein Anspruch, weil der Wert 150 Euro nicht übersteigt. -/
  | keinAnspruchWertZuGering
  /-- Kein Anspruch, weil nicht verlangt. -/
  | keinAnspruchNichtVerlangt
  /-- Kein Anspruch, weil auf Grund der Probe bestraft, verurteilt oder Verfall erkannt wurde. -/
  | keinAnspruchBestraft
  /-- Kein Anspruch, weil es eine Gegenprobe ist. -/
  | keinAnspruchGegenprobe
  deriving DecidableEq, Repr

/-- § 36 Abs 10: Entschädigung für die amtliche Probe. -/
def entschaedigung (f : Entschaedigungsfall) : Entschaedigung :=
  if f.gegenprobe then .keinAnspruchGegenprobe
  else if !f.verlangt then .keinAnspruchNichtVerlangt
  else if decide (f.einstandspreisCent ≤ 15_000) then .keinAnspruchWertZuGering
  else if f.bestraftVerurteiltOderVerfall then .keinAnspruchBestraft
  else .anspruch

/-- Befund (beidseitig): Bei 150,00 Euro Einstandspreis kein Anspruch, bei 150,01 Euro Anspruch (auf Verlangen, ohne Bestrafung, amtliche Probe). -/
theorem entschaedigung_grenze :
    entschaedigung ⟨15_000, true, false, false⟩ = .keinAnspruchWertZuGering ∧
    entschaedigung ⟨15_001, true, false, false⟩ = .anspruch ∧
    entschaedigung ⟨15_001, false, false, false⟩ = .keinAnspruchNichtVerlangt ∧
    entschaedigung ⟨15_001, true, true, false⟩ = .keinAnspruchBestraft ∧
    entschaedigung ⟨100_000, true, false, true⟩ = .keinAnspruchGegenprobe := by
  decide

end AustrianLawLean.LMSVG.Probenahme
