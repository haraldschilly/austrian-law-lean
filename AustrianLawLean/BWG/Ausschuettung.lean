import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.ESAEG.Erstattung

/-!
# Ausschüttungsbeschränkungen und Kapitalerhaltungsplan (§§ 24 bis 24d BWG samt Anlagen)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 24 (`NOR40234574`), § 24a (`NOR40281357`), § 24b (`NOR40234576`), § 24c (`NOR40234626`), § 24d (`NOR40234627`),
Anl. 3 (`NOR40234639`), Anl. 4 (`NOR40234640`).

Zitate:
* **§ 24 BWG:**
  * § 24 Abs 1 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen, die die kombinierte Kapitalpuffer-Anforderung nicht erfüllen, haben der FMA binnen fünf Werktagen, nachdem das Kreditinstitut oder das für die Kreditinstitutsgruppe gemäß § 30 Abs. 6 verantwortliche Unternehmen festgestellt hat, dass es die Kapitalpuffer-Anforderung nicht mehr erfüllt, einen Kapitalerhaltungsplan gemäß Abs. 2 vorzulegen.“
  * § 24 Abs 1 Satz 2: „Die FMA kann auf Antrag eines Kreditinstituts oder eines gemäß § 30 Abs. 6 verantwortlichen Unternehmens unter Berücksichtigung der Größe und Komplexität der von einem Kreditinstitut oder einer Kreditinstitutsgruppe betriebenen Geschäfte die Frist auf zehn Werktage erstrecken.“
  * § 24 Abs 2 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen, die die kombinierte Kapitalpuffer-Anforderung oder gegebenenfalls die Anforderung an den Puffer der Verschuldungsquote nicht erfüllen, haben den maximal ausschüttungsfähigen Betrag zu berechnen und der FMA unverzüglich anzuzeigen.“
  * § 24 Abs 2 Satz 2: „In diesen Fällen haben Kreditinstitute und Kreditinstitutsgruppen vor der Berechnung des maximal ausschüttungsfähigen Betrags folgende Maßnahmen zu unterlassen:“
  * § 24 Abs 2 Z 1: „Mit hartem Kernkapital verbundene Ausschüttungen gemäß Abs. 4 vorzunehmen;“
  * § 24 Abs 2 Z 2: „Verpflichtungen zur Zahlung einer variablen Vergütung oder freiwilliger Altersversorgungsleistungen einzugehen oder eine variable Vergütung zu zahlen, wenn die entsprechende Verpflichtung in einem Zeitraum eingeführt worden ist, in dem das Kreditinstitut oder die Kreditinstitutsgruppe die kombinierte Kapitalpuffer-Anforderung nicht erfüllt hat;“
  * § 24 Abs 2 Z 3: „Zahlungen im Zusammenhang mit Instrumenten des zusätzlichen Kernkapitals vorzunehmen.“
  * § 24 Abs 2 Schlussteil: „Sofern ein Kreditinstitut oder eine Kreditinstitutsgruppe die kombinierte Kapitalpuffer-Anforderung nicht erfüllt, dürfen Maßnahmen gemäß Z 1 bis 3 nur bis zur Höhe des gemäß der Anlage zu § 24 berechneten maximal ausschüttungsfähigen Betrags vorgenommen werden.“
  * § 24 Abs 3 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen, die die Kapitalpuffer-Anforderung nicht erfüllen und beabsichtigen, eine Ausschüttung ausschüttungsfähiger Gewinne oder eine Maßnahme gemäß Abs. 2 Z 1 bis 3 vorzunehmen, haben dies unter Angabe folgender Informationen der FMA anzuzeigen:“
  * § 24 Abs 3 Z 1 Satz 1: „Eigenmittel, die vom Kreditinstitut oder von der Kreditinstitutsgruppe gehalten werden, aufgeschlüsselt nach“
  * § 24 Abs 3 Z 1 lit a: „hartem Kernkapital,“
  * § 24 Abs 3 Z 1 lit b: „zusätzlichem Kernkapital,“
  * § 24 Abs 3 Z 1 lit c: „Ergänzungskapital;“
  * § 24 Abs 3 Z 2: „Höhe der Zwischengewinne und Gewinne zum Jahresende;“
  * § 24 Abs 3 Z 3: „Höhe des maximal ausschüttungsfähigen Betrages nach Abs. 2;“
  * § 24 Abs 3 Z 4 Satz 1: „Höhe der ausschüttungsfähigen Gewinne und deren beabsichtigte Aufteilung auf“
  * § 24 Abs 3 Z 4 lit a: „Dividenden- oder sonstige Gewinnausschüttungen,“
  * § 24 Abs 3 Z 4 lit b: „Rückkauf oder sonstiger Rückerwerb von Aktien oder anderer in Art. 26 Abs. 1 lit. a der Verordnung (EU) Nr. 575/2013 angeführter Eigenkapitalinstrumente durch ein Kreditinstitut oder durch das für die Kreditinstitutsgruppe verantwortliche Unternehmen gemäß § 30 Abs. 6;“
  * § 24 Abs 3 Z 4 lit c: „Zahlungen im Zusammenhang mit Instrumenten des zusätzlichen Kernkapitals,“
  * § 24 Abs 3 Z 4 lit d: „Zahlung einer variablen Vergütung oder freiwilliger Altersversorgungsleistungen, entweder aufgrund der Einführung einer neuen Zahlungsverpflichtung oder einer Zahlungsverpflichtung, die in einem Zeitraum eingeführt wurde, in dem das Kreditinstitut oder die Kreditinstitutsgruppe die kombinierte Kapitalpuffer-Anforderung nicht erfüllt hat.“
  * § 24 Abs 3 Schlussteil: „Die Kreditinstitute und Kreditinstitutsgruppen müssen Vorkehrungen treffen, um zu gewährleisten, dass die Höhe der ausschüttungsfähigen Gewinne und der maximal ausschüttungsfähige Betrag genau berechnet werden können und dass auf Anfrage jederzeit die Genauigkeit der Berechnung gegenüber der FMA nachgewiesen werden kann.“
  * § 24 Abs 4 Satz 1: „Mit hartem Kernkapital verbundene Ausschüttungen sind:“
  * § 24 Abs 4 Z 1: „Dividenden- oder sonstige Gewinnausschüttungen in bar;“
  * § 24 Abs 4 Z 2: „die Ausgabe von teilweise oder voll gezahlten Bonusaktien oder anderen in Art. 26 Abs. 1 lit. a der Verordnung (EU) Nr. 575/2013 angeführten Eigenkapitalinstrumenten;“
  * § 24 Abs 4 Z 3: „die Rücknahme oder der Rückkauf eigener Aktien oder anderer in Art. 26 Abs. 1 lit. a der Verordnung (EU) Nr. 575/2013 angeführter Eigenkapitalinstrumente durch das Kreditinstitut oder durch das für die Kreditinstitutsgruppe verantwortliche Unternehmen gemäß § 30 Abs. 6;“
  * § 24 Abs 4 Z 4: „die Rückzahlung der in Verbindung mit den in Art. 26 Abs. 1 lit. a der Verordnung (EU) Nr. 575/2013 angeführten Eigenkapitalinstrumenten eingezahlten Beträge;“
  * § 24 Abs 4 Z 5: „die Ausschüttung von in Art. 26 Abs. 1 lit. b bis e der Verordnung (EU) Nr. 575/2013 angeführten Positionen.“
  * § 24 Abs 5: „Die Beschränkungen gemäß Abs. 1 bis 3 sind ausschließlich auf Auszahlungen anzuwenden, die zu einer Verringerung des harten Kernkapitals oder der Gewinne führen, und sofern die Aussetzung einer Zahlung oder eine versäumte Zahlung kein Ausfallsereignis darstellt oder eine Voraussetzung für die Einleitung eines Verfahrens nach den für das Kreditinstitut geltenden Insolvenzvorschriften ist.“
* **§ 24a BWG:**
  * § 24a Abs 1 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen, die die kombinierte Kapitalpuffer-Anforderung nicht erfüllen, haben der FMA binnen fünf Werktagen, nachdem das Kreditinstitut oder das für die Kreditinstitutsgruppe verantwortliche Unternehmen gemäß § 30 Abs. 6 festgestellt hat, dass es die Kapitalpuffer-Anforderung nicht mehr erfüllt, einen Kapitalerhaltungsplan gemäß Abs. 2 vorzulegen.“
  * § 24a Abs 1 Satz 2: „Die FMA kann auf Antrag eines Kreditinstituts oder eines gemäß § 30 Abs. 6 verantwortlichen Unternehmens unter Berücksichtigung der Größe und Komplexität der von einem Kreditinstitut oder einer Kreditinstitutsgruppe betriebenen Geschäfte die Frist auf zehn Werktage erstrecken.“
  * § 24a Abs 2 Satz 1: „Der Kapitalerhaltungsplan umfasst:“
  * § 24a Abs 2 Z 1: „Eine Einnahmen- und Ausgabenschätzung und eine Bilanzprognose;“
  * § 24a Abs 2 Z 2: „Maßnahmen zur Erhöhung der Kapitalquoten des Kreditinstituts oder der Kreditinstitutsgruppe;“
  * § 24a Abs 2 Z 3: „einen Plan und Zeitplan für die Erhöhung der Eigenmittel, um die kombinierte Kapitalpuffer-Anforderung oder gegebenenfalls die Anforderung an den Puffer der Verschuldungsquote vollständig zu erfüllen;“
  * § 24a Abs 2 Z 4: „weitere Informationen, die die FMA für die in Abs. 3 vorgeschriebene Bewertung als notwendig erachtet.“
  * § 24a Abs 3: „Die FMA hat den Kapitalerhaltungsplan zu bewerten und zu genehmigen, wenn sie der Auffassung ist, dass durch die Umsetzung des Kapitalerhaltungsplans sehr wahrscheinlich genügend Kapital erhalten oder aufgenommen werden wird, damit das Kreditinstitut oder die Kreditinstitutsgruppe die kombinierte Kapitalpuffer-Anforderung oder gegebenenfalls die Anforderung an den Puffer der Verschuldungsquote innerhalb eines von der FMA als angemessenen erachteten Zeitraums erfüllen kann.“
  * § 24a Abs 4 Satz 1: „Genehmigt die FMA den Kapitalerhaltungsplan nicht gemäß Abs. 3, so hat sie“
  * § 24a Abs 4 Z 1: „das Kreditinstitut oder das für die Kreditinstitutsgruppe verantwortliche Unternehmen gemäß § 30 Abs. 6 dazu aufzufordern, die Eigenmittel innerhalb eines bestimmten Zeitraums auf eine bestimmte Höhe aufzustocken oder“
  * § 24a Abs 4 Z 2: „ihre Befugnisse gemäß § 70 Abs. 4a auszuüben, um strengere als die in § 24 und gegebenenfalls in § 24c angeführten Ausschüttungsbeschränkungen anzuordnen.“
  * § 24a Abs 4 Schlussteil: „Die FMA kann Maßnahmen nach Z 1 und 2 auch kumulativ anwenden.“
* **§ 24b BWG:**
  * § 24b Satz 1: „Die kombinierte Kapitalpuffer-Anforderung gilt für die Zwecke des § 24 bei einem Kreditinstitut oder einer Kreditinstitutsgruppe als erfüllt, wenn das Kreditinstitut oder die Kreditinstitutsgruppe über Eigenmittel in erforderlicher Höhe und Qualität verfügt, um gleichzeitig die kombinierte Kapitalpuffer-Anforderung und“
  * § 24b Z 1: „eine harte Kernkapitalquote von 4,5 vH,“
  * § 24b Z 2: „eine Kernkapitalquote von 6 vH, und“
  * § 24b Z 3: „eine Gesamtkapitalquote von 8 vH.“
  * § 24b Schlussteil: „sowie die zusätzliche Eigenmittelanforderung zur Abdeckung anderer Risiken als des Risikos einer übermäßigen Verschuldung gemäß Art. 104 Abs. 1 Buchstabe a der Richtlinie 2013/36/EU zu erfüllen.“
* **§ 24c BWG:**
  * § 24c Abs 1: „Kreditinstitute und Kreditinstitutsgruppen, die die Anforderung an den Puffer der Verschuldungsquote gemäß Art. 92 Abs. 1a der Verordnung (EU) Nr. 575/2013 erfüllen, haben mit hartem Kernkapital verbundene Ausschüttungen gemäß Abs. 6 zu unterlassen, wenn durch solche Ausschüttungen ihr hartes Kernkapital soweit abnehmen würde, dass die Anforderung an den Puffer der Verschuldungsquote nicht mehr erfüllt wäre.“
  * § 24c Abs 2 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen, die die Anforderung an den Puffer der Verschuldungsquote nicht erfüllen, haben den maximal ausschüttungsfähigen Betrag in Bezug auf die Verschuldungsquote zu berechnen und der FMA unverzüglich anzuzeigen.“
  * § 24c Abs 2 Satz 2: „In diesen Fällen haben Kreditinstitute und Kreditinstitutsgruppen vor der Berechnung des maximal ausschüttungsfähigen Betrags in Bezug auf die Verschuldungsquote folgende Maßnahmen zu unterlassen:“
  * § 24c Abs 2 Z 1: „Mit hartem Kernkapital verbundene Ausschüttungen gemäß Abs. 6 vorzunehmen;“
  * § 24c Abs 2 Z 2: „Verpflichtungen zur Zahlung einer variablen Vergütung oder freiwilliger Altersversorgungsleistungen einzugehen oder eine variable Vergütung zu zahlen, wenn die entsprechende Verpflichtung in einem Zeitraum eingeführt worden ist, in dem das Kreditinstitut oder die Kreditinstitutsgruppe die Anforderung an den Puffer der Verschuldungsquote nicht erfüllt hat;“
  * § 24c Abs 2 Z 3: „Zahlungen in Zusammenhang mit Instrumenten des zusätzlichen Kernkapitals vorzunehmen.“
  * § 24c Abs 3: „Sofern ein Kreditinstitut oder eine Kreditinstitutsgruppe die Anforderung an den Puffer der Verschuldungsquote nicht erfüllt, dürfen Maßnahmen gemäß Abs. 2 Z 1 bis 3 nur bis zur Höhe des gemäß der Anlage zu § 24c berechneten maximal ausschüttungsfähigen Betrags in Bezug auf die Verschuldungsquote vorgenommen werden.“
  * § 24c Abs 4: „Kreditinstitute oder Kreditinstitutsgruppen, die die Anforderung an den Puffer der Verschuldungsquote nicht erfüllen und beabsichtigen, eine Ausschüttung ausschüttungsfähiger Gewinne oder eine Maßnahme gemäß Abs. 2 Z 1 bis 3 vorzunehmen, haben dies unter Angabe der in § 24 Abs. 3 Z 1 bis 4 aufgeführten Informationen, mit Ausnahme von dessen Z 1 lit. c, sowie unter Angabe des gemäß der Anlage zu § 24c berechneten maximal ausschüttungsfähigen Betrags in Bezug auf die Verschuldungsquote der FMA anzuzeigen.“
  * § 24c Abs 5 Satz 1: „Die Kreditinstitute und Kreditinstitutsgruppen haben Vorkehrungen zu treffen, um sicherzustellen,“
  * § 24c Abs 5 Z 1: „dass die Höhe der ausschüttungsfähigen Gewinne und der maximal ausschüttungsfähige Betrag in Bezug auf die Verschuldungsquote genau berechnet werden und“
  * § 24c Abs 5 Z 2: „dass auf Anfrage jederzeit die Genauigkeit der Berechnung gegenüber der FMA nachgewiesen werden kann.“
  * § 24c Abs 6: „Eine mit hartem Kernkapital verbundene Ausschüttung umfasst alle in § 24 Abs. 4 aufgeführten Maßnahmen.“
  * § 24c Abs 7: „Die Beschränkungen gemäß Abs. 1 bis 3 sind ausschließlich auf Auszahlungen anzuwenden, die zu einer Verringerung des harten Kernkapitals oder der Gewinne führen, und sofern die Aussetzung einer Zahlung oder eine versäumte Zahlung kein Ausfallereignis darstellt oder eine Voraussetzung für die Einleitung eines Verfahrens nach den für das Kreditinstitut geltenden Insolvenzvorschriften ist.“
* **§ 24d BWG:**
  * § 24d: „Die Anforderung an den Puffer der Verschuldungsquote gilt für die Zwecke des § 24c bei einem Kreditinstitut oder bei Kreditinstitutsgruppen als erfüllt, wenn das Kreditinstitut oder die Kreditinstitutsgruppe über Kernkapital in erforderlicher Höhe verfügt, um gleichzeitig die in Art. 92 Abs. 1a der Verordnung (EU) Nr. 575/2013 festgelegte Anforderung und die in Art. 92 Abs. 1 Buchstabe d der genannten Verordnung und die gemäß § 70 Abs. 4a Z 1 festgelegte Anforderung zur Abdeckung des Risikos einer übermäßigen Verschuldung, das nicht ausreichend durch Art. 92 Abs. 1 Buchstabe d der Verordnung (EU) Nr. 575/2013 abgedeckt ist, zu erfüllen.“
* **Anlage zu § 24 BWG:**
  * Z 1 Satz 1: „Kreditinstitute berechnen den maximal ausschüttungsfähigen Betrag durch Multiplikation der gemäß Z 2 ermittelten
    Summe mit dem gemäß Z 3 festgelegten Faktor.“
  * Z 2 (Auszug): „sämtliche Zwischengewinne, die […] nicht dem harten Kernkapital zugerechnet wurden, abzüglich etwaiger
    Gewinnausschüttungen oder Zahlungen […]; zuzüglich sämtlicher Gewinne zum Jahresultimo […]; abzüglich der Beträge, die in Form
    von Steuern zu zahlen wären, wenn die unter den lit. a und b genannten Gewinne einbehalten würden.“
  * Z 3: Faktor 0 im untersten, 0,2 im zweiten, 0,4 im dritten und 0,6 im obersten Quartil. Die Grenzen stehen im RIS als Bild:
    Quartiluntergrenze = kombinierte Kapitalpufferanforderung / 4 × (Q_n − 1), Quartilobergrenze = kombinierte
    Kapitalpufferanforderung / 4 × Q_n (Anlage zu § 24c: ebenso mit der Anforderung an den Puffer der Verschuldungsquote).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 24a Abs 4 Z 2 gilt in dieser Fassung seit dem 30. Oktober 2026 (BGBl. I Nr. 93/2026).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. §§ 24 bis 24d: keine Treffer.

## Spannungen

### § 24 Abs 1 verlangt den Plan „gemäß Abs. 2“

**Art:** Wortlaut

**Wortlaut:** § 24 Abs 1 verlangt einen „Kapitalerhaltungsplan gemäß Abs. 2“. § 24 Abs 2 regelt aber den maximal ausschüttungsfähigen
Betrag; den Inhalt des Plans regelt § 24a Abs 2. § 24 Abs 1 steht fast gleich in § 24a Abs 1. So steht es auch im
Bundesgesetzblatt (BGBl. I Nr. 98/2021).

**Rechtsprechung:** Keine.

**Modell:** `planRechtzeitig` gilt für beide Stellen; der Inhalt ist der des § 24a Abs 2.

## Befunde

Wer als Bank die kombinierte Kapitalpuffer-Anforderung nicht erfüllt, darf Dividenden nur bis zu einem berechneten Höchstbetrag
zahlen; im untersten Viertel der Anforderung ist dieser Betrag null.

**Annahmen:** Beträge in Cent. Die Quartilsgrenze, die zwei Quartile teilt, gehört nach den Formeln zu beiden: dort wird der
Faktor als unbestimmt ausgegeben. Werktage sind in zwei Lesarten gerechnet (mit und ohne Samstag); dazwischen `offen`. Die
gesetzlichen Feiertage stammen aus `ARG/Feiertage`; kirchliche oder branchenübliche freie Tage zählen nicht mit. Die Frist beginnt
am Tag nach der Feststellung. Die Anforderungen an den Puffer der Verschuldungsquote nach Art. 92 Abs 1a CRR sind Eingabe. Für
bedeutende Institute kann die Europäische Zentralbank zuständig sein (§ 77d BWG).

## Nicht modelliert

* @nicht-modelliert p24/abs1/satz2: Erstreckung der Frist auf Antrag; ihr Ergebnis ist Eingabe von `planFristEnde`.
* @nicht-modelliert p24/abs2/satz1: die Berechnung und Anzeige sind Pflichten; der Betrag ist `mda`, die Anzeige hat keine Rechtsfolge, die zu rechnen wäre.
* @nicht-modelliert p24/abs3/z1/satz1, p24/abs3/z1/lita, p24/abs3/z1/litb, p24/abs3/z1/litc, p24/abs3/z2, p24/abs3/z3, p24/abs3/z4/satz1, p24/abs3/z4/lita, p24/abs3/z4/litb, p24/abs3/z4/litc, p24/abs3/z4/litd: Inhalt der Anzeige.
* @nicht-modelliert p24/abs3/s1: organisatorische Vorkehrungen.
* @nicht-modelliert p24a/abs1/satz2: wie § 24 Abs 1 Satz 2, Ermessen der FMA.
* @nicht-modelliert p24a/abs2/z1, p24a/abs2/z2, p24a/abs2/z3, p24a/abs2/z4: Inhalt des Plans.
* @nicht-modelliert p24a/abs3: Genehmigung des Plans nach Einschätzung der FMA.
* @nicht-modelliert p24a/abs4/satz1, p24a/abs4/z1, p24a/abs4/z2, p24a/abs4/s1: Auflagen der FMA bei nicht genehmigtem Plan.
* @nicht-modelliert p24c/abs4: Inhalt der Anzeige.
* @nicht-modelliert p24c/abs5: organisatorische Vorkehrungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24 bis 24d BWG samt Anlagen: Verbot und Höchstbetrag der Ausschüttung, Faktor je Quartil, Frist für den Kapitalerhaltungsplan | `bwg_faktor_quartile`, `bwg_ausschuettung`, `bwg_plan_frist`

namespace AustrianLawLean.BWG.Ausschuettung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung
open AustrianLawLean.ESAEG.Erstattung (plusArbeitstage)

/-! ## Erfüllt: §§ 24b und 24d -/

/-- Die gesamten Eigenmittelquoten eines Instituts in Basispunkten des Gesamtrisikobetrags, ohne Abzug für andere Anforderungen;
    die zusätzliche Anforderung nach Art. 104 Abs 1 lit a der Richtlinie 2013/36/EU steht daneben. -/
structure Quoten where
  /-- Harte Kernkapitalquote. -/
  hart : Nat
  /-- Kernkapitalquote. -/
  kern : Nat
  /-- Gesamtkapitalquote. -/
  gesamt : Nat
  /-- Zusätzliche Anforderung nach Art. 104 Abs 1 lit a (Anteil an der Gesamtkapitalquote, in Basispunkten). -/
  zusatzGesamt : Nat
  /-- Zusätzliche Anforderung, Anteil, der mit hartem Kernkapital zu decken ist. -/
  zusatzHart : Nat
  /-- Zusätzliche Anforderung, Anteil, der mit Kernkapital zu decken ist. -/
  zusatzKern : Nat
  deriving DecidableEq, Repr

/-- § 24b: Ist die kombinierte Anforderung `kkp` (Basispunkte, hartes Kernkapital) zugleich mit 4,5, 6 und 8 vH und dem Zusatz
    erfüllt? Dieselbe Einheit Kapital zählt nur einmal: Fehlbeträge beim zusätzlichen Kernkapital oder Ergänzungskapital
    verzehren hartes Kernkapital.
    * @key p24b/t1/satz1
    * @key p24b/z1
    * @key p24b/z2
    * @key p24b/z3
    * @key p24b/s1 -/
def erfuellt (q : Quoten) (kkp : Nat) : Bool :=
  let h := 450 + q.zusatzHart
  let k := 600 + q.zusatzKern
  let g := 800 + q.zusatzGesamt
  decide (h + kkp ≤ q.hart) && decide (k + kkp ≤ q.kern) && decide (g + kkp ≤ q.gesamt)

/-- § 24d: Ist der Puffer der Verschuldungsquote erfüllt? Das Kernkapital muss zugleich die Anforderungen des Art. 92 Abs 1 lit d
    CRR, den Zuschlag nach § 70 Abs 4a Z 1 und den Puffer nach Art. 92 Abs 1a CRR decken (Basispunkte der
    Gesamtrisikopositionsmessgröße).
    * @key p24d/t1 -/
def verschuldungspufferErfuellt (kernkapitalQuote mindest zuschlag puffer : Nat) : Bool :=
  decide (mindest + zuschlag + puffer ≤ kernkapitalQuote)

/-- **Alle drei Quoten zugleich:** Mit 7, 8,5 und 10,5 vH und einer Anforderung von 2,5 vH ist sie erfüllt; ein Basispunkt weniger
    bei jeder der drei nicht; der Zusatz erhöht die Schwellen. -/
theorem bwg_erfuellt :
    erfuellt ⟨700, 850, 1050, 0, 0, 0⟩ 250 = true ∧ erfuellt ⟨699, 850, 1050, 0, 0, 0⟩ 250 = false ∧
    erfuellt ⟨700, 849, 1050, 0, 0, 0⟩ 250 = false ∧ erfuellt ⟨700, 850, 1049, 0, 0, 0⟩ 250 = false ∧
    erfuellt ⟨700, 850, 1050, 1, 0, 0⟩ 250 = false ∧ erfuellt ⟨700, 850, 1050, 0, 1, 0⟩ 250 = false ∧
    erfuellt ⟨700, 850, 1050, 0, 0, 1⟩ 250 = false ∧ verschuldungspufferErfuellt 350 300 0 50 = true ∧
    verschuldungspufferErfuellt 349 300 0 50 = false ∧ verschuldungspufferErfuellt 360 300 20 50 = false := by
  decide

/-! ## Faktor nach Quartil (Anlagen zu §§ 24 und 24c) -/

/-- Faktor in Zehnteln nach dem Quartil, in dem das freie Kapital `frei` liegt; `anforderung` ist die kombinierte
    Anforderung bzw. die Anforderung an den Puffer der Verschuldungsquote (gleiche Einheit). Auf einer Quartilsgrenze und über dem
    obersten Quartil ist er unbestimmt (`none`). -/
def faktorZehntel (frei anforderung : Nat) : Option Nat :=
  if 4 * frei < anforderung then some 0
  else if 4 * frei = anforderung then none
  else if 4 * frei < 2 * anforderung then some 2
  else if 4 * frei = 2 * anforderung then none
  else if 4 * frei < 3 * anforderung then some 4
  else if 4 * frei = 3 * anforderung then none
  else if 4 * frei < 4 * anforderung then some 6
  else none

/-- Anlagen zu §§ 24 und 24c, jeweils Z 2: Die zu multiplizierende Summe (Cent). Zwischen- und Jahresgewinne, die nicht dem
    harten Kernkapital zugerechnet sind, abzüglich Ausschüttungen und Zahlungen und der Steuern, die beim Einbehalten anfielen. -/
def summe (zwischengewinn jahresgewinn ausgeschuettet steuern : Nat) : Nat := (zwischengewinn + jahresgewinn) - ausgeschuettet - steuern

/-- Anlage zu § 24 Z 1: maximal ausschüttungsfähiger Betrag (Cent). Nach der Berechnung gesetzte Maßnahmen (`seither`)
    vermindern ihn. `none`, wenn der Faktor unbestimmt ist. -/
def mda (frei anforderung betrag seither : Nat) : Option Nat :=
  (faktorZehntel frei anforderung).map (fun f => betrag * f / 10 - seither)

/-- **Faktor:** Anforderung 400, Grenzen bei 100, 200, 300; darunter 0, 0,2, 0,4 und 0,6; genau auf der Grenze unbestimmt. -/
theorem bwg_faktor_quartile :
    faktorZehntel 0 400 = some 0 ∧ faktorZehntel 99 400 = some 0 ∧ faktorZehntel 100 400 = none ∧
    faktorZehntel 101 400 = some 2 ∧ faktorZehntel 199 400 = some 2 ∧ faktorZehntel 200 400 = none ∧
    faktorZehntel 201 400 = some 4 ∧ faktorZehntel 300 400 = none ∧ faktorZehntel 301 400 = some 6 ∧
    faktorZehntel 399 400 = some 6 ∧ faktorZehntel 400 400 = none ∧ faktorZehntel 500 400 = none ∧
    summe 1000 500 300 200 = 1000 ∧ summe 100 0 500 0 = 0 ∧ mda 101 400 1000 0 = some 200 ∧
    mda 301 400 1000 100 = some 500 ∧ mda 10 400 1000 0 = some 0 ∧ mda 200 400 1000 0 = none ∧
    faktorZehntel 250 400 = some 4 := by
  decide

/-! ## Verbote: §§ 24 und 24c -/

/-- Die beschränkten Maßnahmen (§ 24 Abs 2 Z 1 bis 3, Abs 4; § 24c Abs 2 und 6). -/
inductive Massnahme where
  /-- Dividenden- oder sonstige Gewinnausschüttung in bar (Abs 4 Z 1). -/
  | dividende
  /-- Ausgabe von Bonusaktien oder anderen harten Kernkapitalinstrumenten (Z 2). -/
  | bonusaktien
  /-- Rückkauf eigener Aktien oder Instrumente (Z 3). -/
  | rueckkauf
  /-- Rückzahlung eingezahlter Beträge auf diese Instrumente (Z 4). -/
  | rueckzahlung
  /-- Ausschüttung von Positionen nach Art. 26 Abs 1 lit b bis e CRR (Z 5). -/
  | ruecklagen
  /-- Variable Vergütung oder freiwillige Altersversorgung, deren Verpflichtung im Mangelzeitraum entstand (Abs 2 Z 2);
      `verpflichtungImMangel`. -/
  | verguetung (verpflichtungImMangel : Bool)
  /-- Zahlung auf zusätzliche Kernkapitalinstrumente (Abs 2 Z 3). -/
  | at1Zahlung
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Z 1 bis 3, Abs 4: Fällt die Maßnahme unter die Beschränkung?
    * @key p24/abs2/z1
    * @key p24/abs2/z2
    * @key p24/abs2/z3
    * @key p24/abs4/satz1
    * @key p24/abs4/z1
    * @key p24/abs4/z2
    * @key p24/abs4/z3
    * @key p24/abs4/z4
    * @key p24/abs4/z5
    * @key p24c/abs2/z1
    * @key p24c/abs2/z2
    * @key p24c/abs2/z3
    * @key p24c/abs6 -/
def erfasst : Massnahme → Bool
  | .dividende => true
  | .bonusaktien => true
  | .rueckkauf => true
  | .rueckzahlung => true
  | .ruecklagen => true
  | .verguetung imMangel => imMangel
  | .at1Zahlung => true

/-- § 24 Abs 4, § 24c Abs 6: Ist es eine mit hartem Kernkapital verbundene Ausschüttung? Nur solche verbietet § 24c Abs 1. -/
def hartesKernkapital : Massnahme → Bool
  | .verguetung _ => false
  | .at1Zahlung => false
  | .dividende => true
  | .bonusaktien => true
  | .rueckkauf => true
  | .rueckzahlung => true
  | .ruecklagen => true

/-- § 24 Abs 5, § 24c Abs 7: Die Beschränkungen erfassen nur Auszahlungen, die hartes Kernkapital oder Gewinne verringern und
    bei deren Aussetzen kein Ausfall und keine Insolvenzvoraussetzung eintritt.
    * @key p24/abs5
    * @key p24c/abs7 -/
def beschraenkbar (verringertKapitalOderGewinn aussetzenIstAusfallOderInsolvenzgrund : Bool) : Bool :=
  verringertKapitalOderGewinn && !aussetzenIstAusfallOderInsolvenzgrund

/-- Ist die beschränkte Maßnahme jetzt zulässig? `investment`, `u`: § 3; `anforderungErfuellt`: § 24b bzw. § 24d;
    `betragBerechnet`: der maximal ausschüttungsfähige Betrag ist berechnet und angezeigt; `betrag`, `hoechstbetrag`: Cent.
    `verschuldung`: geprüft wird der Puffer der Verschuldungsquote (§ 24c) statt der kombinierten Anforderung (§ 24); wer beiden
    unterliegt, muss beide Prüfungen bestehen. Erfüllt das Institut die Anforderung, darf es nur nicht so ausschütten, dass sie danach nicht mehr erfüllt wäre
    (`danachErfuellt`, § 24c Abs 1 für den Verschuldungspuffer; für die kombinierte Anforderung nach Art. 141 Abs 1 der Richtlinie, im
    BWG nicht ausgesprochen: `offen`). Ohne Erfüllung vor der Berechnung nie, danach nur bis zum Höchstbetrag.
    * @key p24/abs1/satz1
    * @key p24/abs2/satz2
    * @key p24/abs2/s1
    * @key p24c/abs1
    * @key p24c/abs2/satz1
    * @key p24c/abs2/satz2
    * @key p24c/abs3 -/
def ausschuettungZulaessig (investment : Bool) (u : Umfang) (verschuldung : Bool) (m : Massnahme)
    (beschraenkbarAuszahlung anforderungErfuellt danachErfuellt betragBerechnet : Bool) (betrag : Nat) (hoechstbetrag : Option Nat) : Wertung :=
  let folge : Wertung :=
    if !(erfasst m && beschraenkbarAuszahlung) then .ja
    else if anforderungErfuellt then
      if danachErfuellt then .ja else if verschuldung && hartesKernkapital m then .nein else .offen
    else if !betragBerechnet then .nein
    else match hoechstbetrag with
      | some h => Wertung.ofBool (decide (betrag ≤ h))
      | none => .offen
  -- zulässig, wenn die Beschränkung nicht gilt oder ihre Voraussetzung ergibt, dass sie nicht hindert
  (gilt investment u .puffer).nicht.oder folge

/-- § 24 Abs 3: Anzeige an die FMA vor der beabsichtigten Maßnahme, wenn die Anforderung nicht erfüllt ist; für ausschüttungsfähige
    Gewinne und die Maßnahmen des Abs 2.
    * @key p24/abs3/satz1
    * @key p24c/abs4 -/
def anzeigeVorMassnahme (anforderungErfuellt beabsichtigt : Bool) : Bool := !anforderungErfuellt && beabsichtigt

/-- **Verbote:** Ohne Erfüllung vor der Berechnung keine Dividende, danach genau bis zum Höchstbetrag; die Vergütung aus der Zeit
    vorher ist frei; mit Erfüllung frei, solange sie danach bleibt; Förder-Kreditinstitute sind ausgenommen. -/
theorem bwg_ausschuettung :
    ausschuettungZulaessig false .keine false .dividende true false false false 100 (some 500) = .nein ∧
    ausschuettungZulaessig false .keine false .dividende true false false true 500 (some 500) = .ja ∧
    ausschuettungZulaessig false .keine false .dividende true false false true 501 (some 500) = .nein ∧
    ausschuettungZulaessig false .keine false .dividende true false false true 501 none = .offen ∧
    ausschuettungZulaessig false .keine false (.verguetung false) true false false false 100 none = .ja ∧
    ausschuettungZulaessig false .keine false (.verguetung true) true false false false 100 none = .nein ∧
    ausschuettungZulaessig false .keine false .dividende false false false false 100 none = .ja ∧
    ausschuettungZulaessig false .keine false .dividende true true true false 100 none = .ja ∧
    ausschuettungZulaessig false .keine true .dividende true true false false 100 none = .nein ∧
    ausschuettungZulaessig false .keine false .dividende true true false false 100 none = .offen ∧
    ausschuettungZulaessig false (.teilweise .foerderKreditinstitut) false .dividende true false false false 100 none = .ja ∧
    ausschuettungZulaessig true .keine false .dividende true false false false 100 none = .offen ∧
    ausschuettungZulaessig true .keine false .dividende true true true false 100 none = .ja ∧
    beschraenkbar true false = true ∧ beschraenkbar false false = false ∧ beschraenkbar true true = false ∧
    anzeigeVorMassnahme false true = true ∧ anzeigeVorMassnahme true true = false ∧ anzeigeVorMassnahme false false = false ∧
    erfasst .dividende = true ∧ erfasst .bonusaktien = true ∧ erfasst .rueckkauf = true ∧ erfasst .rueckzahlung = true ∧
    erfasst .ruecklagen = true ∧ erfasst .at1Zahlung = true ∧ erfasst (.verguetung true) = true ∧ erfasst (.verguetung false) = false ∧
    ausschuettungZulaessig false .keine true .at1Zahlung true true false false 100 none = .offen ∧
    ausschuettungZulaessig false .keine true (.verguetung true) true true false false 100 none = .offen ∧
    ausschuettungZulaessig false .keine true .bonusaktien true true false false 100 none = .nein ∧
    ausschuettungZulaessig false .keine true .rueckkauf true true false false 100 none = .nein ∧
    ausschuettungZulaessig false .keine true .rueckzahlung true true false false 100 none = .nein ∧
    ausschuettungZulaessig false .keine true .ruecklagen true true false false 100 none = .nein := by
  decide

/-! ## Kapitalerhaltungsplan -/

/-- Die gesetzlichen Feiertage der Jahre `j` und `j + 1` als Daten. -/
def feiertage (j : Nat) : List Datum := (ARG.Feiertage.feiertage j ++ ARG.Feiertage.feiertage (j + 1)).map Datum.ofTag

/-- Werktag mit Samstag: nicht Sonntag und kein Feiertag. -/
def naechsterWerktagMitSamstag (frei : List Datum) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if Datum.wochentag d != 6 && !frei.contains d then d else naechsterWerktagMitSamstag frei n (Datum.folgetag d)

/-- Der `n`-te Werktag (mit Samstag) nach `d`. -/
def plusWerktageMitSamstag (frei : List Datum) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => plusWerktageMitSamstag frei n (naechsterWerktagMitSamstag frei 14 (Datum.folgetag d))

/-- § 24 Abs 1 Satz 1 und § 24a Abs 1 Satz 1: Rechtzeitig ist der Plan, wenn er binnen fünf Werktagen ab der Feststellung
    (`erstreckt`: zehn nach Erstreckung durch die FMA) vorgelegt wird. Vor der Feststellung `offen`; bis zum früheren Ende `ja`,
    nach dem späteren `nein`, dazwischen `offen` (Samstag als Werktag strittig).
    * @key p24a/abs1/satz1
    * @key p24a/abs2/satz1 -/
def planRechtzeitig (festgestellt vorgelegt : Datum) (erstreckt : Bool) : Wertung :=
  let n := if erstreckt then 10 else 5
  let frei := feiertage festgestellt.jahr
  if Datum.lt vorgelegt festgestellt then .offen
  else if Datum.le vorgelegt (plusWerktageMitSamstag frei n festgestellt) then .ja
  else if Datum.lt (plusArbeitstage frei n festgestellt) vorgelegt then .nein
  else .offen

/-- **Fünf und zehn Werktage 2027:** Nach der Feststellung am Montag, 3. Mai, zählt Christi Himmelfahrt (6. Mai) nicht mit: Die
    fünf Werktage enden ohne Samstage am 11. Mai, mit Samstagen am 10. Mai; nach Erstreckung am 19. bzw. 15. Mai. -/
theorem bwg_plan_frist :
    planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ false = .ja ∧ planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ false = .offen ∧
    planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ false = .nein ∧ planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 2⟩ false = .offen ∧
    planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 14⟩ true = .ja ∧ planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 21⟩ true = .nein ∧
    planRechtzeitig ⟨2027, 12, 31⟩ ⟨2028, 1, 8⟩ false = .ja ∧ planRechtzeitig ⟨2027, 12, 31⟩ ⟨2028, 1, 10⟩ false = .offen ∧
    planRechtzeitig ⟨2027, 12, 31⟩ ⟨2028, 1, 11⟩ false = .nein ∧
    planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ false = .ja ∧ planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 15⟩ true = .ja ∧
    planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 18⟩ true = .offen ∧ planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 19⟩ true = .offen ∧
    planRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 20⟩ true = .nein := by
  decide +kernel

end AustrianLawLean.BWG.Ausschuettung
