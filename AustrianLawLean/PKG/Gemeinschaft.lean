import AustrianLawLean.Grundlagen.Datum

/-!
# Pensionskasse: Veranlagungs- und Risikogemeinschaften, Wechsel und Haftung (§§ 12, 13 PKG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares
Bundesgesetz) § 12 und § 13. **Zwei Fassungen von § 12:** die geltende (`NOR40209128`, ab 1. Jänner 2019, bis 31. Dezember 2027) und die bereits
kundgemachte ab 1. Jänner 2028 (`NOR40280842`, BGBl. I Nr. 88/2026; Inkrafttreten § 51 Abs 47, `NOR40280844`); § 13 (`NOR12076912`, ab 1. Juli 1990)
ist unverändert (mit `--datum` 2028 geprüft). Abs 1 bis 5 und 8 von § 12 sind in beiden Fassungen gleich.

Zitate:
* **§ 12 Abs 1 Satz 1 PKG:** „Die Anwartschafts- und Leistungsberechtigten einer Pensionskasse bilden hinsichtlich der versicherungstechnischen Risiken und der Veranlagungsrisiken grundsätzlich eine Gemeinschaft (Veranlagungs- und Risikogemeinschaft – VRG).“
* **§ 12 Abs 2 PKG:** „Abweichend von Abs. 1 ist jedoch die Führung mehrerer Veranlagungs- und Risikogemeinschaften in einer Pensionskasse zulässig, sofern diese jeweils für mindestens 1 000 Anwartschafts- und Leistungsberechtigte geführt werden.“
* **§ 12 Abs 3 PKG:** „Die in Abs. 2 festgelegte Mindestanzahl von Anwartschafts- und Leistungsberechtigten je Veranlagungs- und Risikogemeinschaft darf längstens auf die Dauer von fünf Jahren nach Errichtung der Veranlagungs- und Risikogemeinschaft oder nach dem letztmaligen Unterschreiten der Mindestanzahl unterschritten werden. Die Anzahl der die in Abs. 2 genannte Grenze unterschreitenden Veranlagungs- und Risikogemeinschaften einer Pensionskasse darf jedoch nie über drei steigen.“
* **§ 12 Abs 4 PKG:** „Die Weiterführung einer Veranlagungs- und Risikogemeinschaft, die die in Abs. 2 festgelegte Mindestanzahl an Anwartschafts- und Leistungsberechtigten unterschritten hat, ist entgegen Abs. 3 auch zulässig, wenn 1. die Veranlagungs- und Risikogemeinschaft nur mehr ausschließlich für Anwartschafts- und Leistungsberechtigte eines Arbeitgebers geführt wird, 2. keine neuen Anwartschaftsberechtigten oder Leistungsberechtigten im Sinne von § 5 Z 2 lit. a hinzukommen und 3. der FMA nachgewiesen wird, dass in dieser Veranlagungs- und Risikogemeinschaft die Belange der Leistungsberechtigten ausreichend gewahrt werden und die Verpflichtungen aus den Pensionskassenverträgen als dauernd erfüllbar anzusehen sind. Abs. 3 letzter Satz ist auf die Fälle des Abs. 4 nicht anzuwenden. Die Beschränkung der Z 2 gilt solange nicht für betriebliche Pensionskassen mit unbeschränkter Nachschußpflicht des Arbeitgebers, als die in Abs. 2 festgelegte Mindestanzahl nicht um mehr als 30 vH unterschritten wird.“
* **§ 12 Abs 5 PKG:** „Sowohl die Trennung als auch die Zusammenlegung von Veranlagungs- und Risikogemeinschaften darf nur mit Wirksamkeit zum Bilanzstichtag und nur dann erfolgen, wenn 1. bei Trennung einer Veranlagungs- und Risikogemeinschaft mindestens eine der betroffenen Veranlagungs- und Risikogemeinschaften weiterhin für mindestens 1 000 Anwartschafts- und Leistungsberechtigte geführt wird und 2. der FMA nachgewiesen wird, dass dadurch die Belange der Anwartschafts- und Leistungsberechtigten nicht beeinträchtigt werden und die Verpflichtungen aus den Pensionskassenverträgen weiterhin als dauernd erfüllbar anzusehen sind.“
* **§ 12 Abs 6 Satz 1 PKG (bis 31. 12. 2027):** „In höchstens drei VRG können für unterschiedliche Veranlagungsstrategien höchstens fünf Subveranlagungsgemeinschaften (Sub-VG) eingerichtet werden.“
* **§ 12 Abs 6 Satz 1 und 2 PKG (ab 1. 1. 2028):** „In einer VRG können für unterschiedliche Veranlagungsstrategien Subveranlagungsgemeinschaften (Sub-VG) eingerichtet werden. Überbetriebliche Pensionskassen (§ 4) haben zumindest eine solche VRG einzurichten.“
* **§ 12 Abs 7 Einleitung und Z 2 Satz 1 bis 3 PKG (bis 31. 12. 2027):** „Sofern die Pensionskasse mehrere VRG oder Sub-VG mit Ausnahme der Sicherheits-VRG mit unterschiedlichen Veranlagungsstrategien anbietet und dies im Pensionskassenvertrag (§ 15 Abs. 3 Z 7a) entsprechend dem Kollektivvertrag, der Betriebsvereinbarung oder der Vereinbarung gemäß Vertragsmuster vereinbart wurde, gilt für Zusagen ohne unbeschränkte Nachschusspflicht des Arbeitgebers Folgendes: […] 2. Bis zum Zeitpunkt des Abrufes der Pensionskassenleistung kann der Anwartschaftsberechtigte höchstens dreimal und jeweils nach nachweislicher Information gemäß § 19b gegenüber der Pensionskasse schriftlich den Wechsel in eine andere VRG oder Sub-VG erklären. Diese Erklärung muss bis 31. Oktober eines Kalenderjahres bei der Pensionskasse eingehen, damit der Wechsel zum 1. Jänner des folgenden Kalenderjahres wirksam wird; abweichend davon kann die Erklärung spätestens mit Abruf der Pensionskassenleistung abgegeben werden, der Wechsel wird dann mit der ersten Pensionsleistung wirksam. Die Erklärung kann auch mit Abruf einer Hinterbliebenenpension nach dem Ableben eines Anwartschaftsberechtigten abgegeben werden, der Wechsel wird dann mit der ersten Pensionsleistung wirksam.“
* **§ 12 Abs 7 Z 2 Satz 1 und 2 PKG (ab 1. 1. 2028):** „Bis zum Zeitpunkt des Abrufes der Pensionskassenleistung kann der Anwartschaftsberechtigte höchstens dreimal und jeweils nach nachweislicher Information gemäß § 19b gegenüber der Pensionskasse schriftlich den Wechsel in eine andere VRG erklären; ein Wechsel der Sub-VG ist nach nachweislicher Information gemäß § 19b beliebig oft und auch für Leistungsberechtigte möglich. Die Erklärung muss bis 31. Oktober eines Kalenderjahres bei der Pensionskasse eingehen, damit der Wechsel zum 1. Jänner des folgenden Kalenderjahres wirksam wird.“ Der Satz mit der Erklärung „spätestens mit Abruf der Pensionskassenleistung“ ist entfallen, der Satz über die Hinterbliebenenpension bleibt.
* **§ 13 Abs 1 und 2 PKG:** „Zur Sicherstellung oder zur Hereinbringung von Verbindlichkeiten, die von der Pensionskasse für das einer von ihrer verwalteten Veranlagungs- und Risikogemeinschaft zugeordnete Vermögen wirksam begründet wurden, kann nur auf dieses Exekution geführt werden. (2) Zur Sicherstellung oder Hereinbringung von Verbindlichkeiten, die von der Pensionskasse nicht für das einer von ihr verwalteten Veranlagungs- und Risikogemeinschaft zugeordnete Vermögen begründet wurden, kann auf dieses nicht Exekution geführt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §12" --gericht Vwgh` (1 Treffer, gelesen) und `--gericht Justiz` (0 Treffer); `"PKG §13"` beim OGH und VwGH (0 Treffer).
* **VwGH 2011/17/0263 (27. 1. 2014, ECLI:AT:VWGH:2014:2011170263.X02):** „Gemäß § 12 Abs. 2 PKG ist die Führung mehrerer Veranlagungs- und Risikogemeinschaften zulässig.“ Der Rechtssatz betrifft die Frage, ob die Bildung einer neuen VRG immer eine Änderung des Geschäftsplans verlangt (nein, nicht in jedem Fall); das Modell trifft dazu keine Aussage (die Anzeige nach § 36 Abs 1 Z 8 ist nicht modelliert).

## Befunde

* **Mindestgröße und Dauer der Unterschreitung (`mindestzahl_grenze`, `unterschreitung_grenze`):** Eine VRG braucht 1 000 Anwartschafts- und Leistungsberechtigte; sie darf die Zahl höchstens fünf Jahre lang (im Modell 60 Monate) unterschreiten, und höchstens drei VRG einer Pensionskasse dürfen sie zugleich unterschreiten.
* **Weiterführung trotz Unterschreitung (`weiterfuehrung_grenze_700`):** Eine betriebliche Pensionskasse mit unbeschränkter Nachschusspflicht darf eine nur für einen Arbeitgeber geführte VRG auch dann weiterführen, wenn neue Berechtigte hinzukommen, solange die Zahl nicht um mehr als 30 vH unterschritten wird, also bei mindestens 700.
* **Wechsel 2027 gegen 2028 (`wechsel_gleich_viele_2027`, `subvg_beliebig_oft_2028`, `termin_abruf_nach_oktober`):** Bis 31. 12. 2027 zählen VRG- und Sub-VG-Wechsel zusammen höchstens dreimal, Leistungsberechtigte können nicht wechseln und eine Erklärung mit Abruf wirkt auch nach dem 31. Oktober mit der ersten Pension. Ab 1. 1. 2028 ist ein Wechsel der Sub-VG beliebig oft und auch für Leistungsberechtigte möglich; nur VRG-Wechsel zählen bis höchstens dreimal, und der Satz mit dem Abruf entfällt für den Abruf der eigenen Pension (er bleibt für die Hinterbliebenenpension).
* **Termin: 31. Oktober (`termin_grenze`):** Die Erklärung muss bis 31. Oktober (einschließlich) bei der Pensionskasse eingehen, damit der Wechsel am 1. Jänner des folgenden Jahres wirksam wird.
* **Zwei Töpfe (`vrg_vermoegen_nur_fuer_vrg_schulden`):** Wer eine Verbindlichkeit hat, die für das einer VRG zugeordnete Vermögen begründet wurde, kann nur auf dieses Exekution führen; wer eine andere Forderung gegen die Pensionskasse hat, nicht auf das VRG-Vermögen (§ 13). Auf welches Vermögen er dann zugreift, sagt § 13 nicht.

**Annahmen und Lesarten:** Dass bis 2027 Leistungsberechtigte gar nicht wechseln können, liest das Modell aus dem letzten Satz von Z 3 („Für Leistungsberechtigte ist ein Wechsel unzulässig“) und dem Wortlaut von Z 2 („der Anwartschaftsberechtigte“); der Satz steht in Z 3, ob er auch für Z 2 gilt, sagt der Wortlaut nicht (Lesart, keine Rechtsprechung). Ab 2028 sagt Z 2 selbst, dass ein Wechsel der Sub-VG auch für Leistungsberechtigte möglich ist; der Wechsel in eine andere VRG bleibt ihnen im Modell verwehrt (Lesart aus Z 3 letzter Satz). Dass die „solche VRG“ in Abs 6 Satz 2 (ab 2028) eine VRG meint, in der Sub-VG eingerichtet sind, ist Lesart (`ueberbetrieblichErfuellt`). „Fünf Jahre“ rechnet das Modell als 60 Monate (`unterschreitungsdauerMaxMonate`), die Zählung nach Kalenderregeln ist nicht modelliert. Dass in § 12 Abs 6 (bis 2027) „höchstens fünf“ Sub-VG je VRG gilt (in höchstens drei VRG), ist Lesart des Wortlauts; Rechtsprechung dazu wurde nicht gefunden (**Issue-Kandidat**). Dass nach einem Eingang der Erklärung nach dem 31. Oktober der Wechsel nicht zum 1. Jänner des folgenden Jahres wirksam wird, ist der Wortlaut („damit“); ob er dann ein Jahr später wirkt, sagt das Gesetz nicht: das Modell liefert `nichtRechtzeitig`.

## Nicht modelliert

* Die Sicherheits-VRG (§ 12a), siehe `PKG.Ertrag`; die Aufnahme neuer Berechtigter in eine VRG (§ 12 Abs 7 Z 1), die Wechsel zu festgesetzten Stichtagen (Z 3) und die Berechnung des Übertragungsbetrags; die Anzeige an die FMA (§ 36); die Wertgrenzen des § 23 Abs 1 Z 3a und des § 25 je Sub-VG.
* Der Zeitpunkt des Bilanzstichtags und die Nachweise gegenüber der FMA (Parameter `fmaNachweis`, `zumBilanzstichtag`).
* Die Exekution selbst (EO) und der Widerspruch der Depotbank (§ 26 Abs 2 PKG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Gemeinschaft

open Grundlagen

/-- Die zwei Fassungen von § 12 Abs 6 und 7 PKG. -/
inductive Fassung where
  /-- Bis 31. Dezember 2027 (`NOR40209128`). -/
  | bis2027
  /-- Ab 1. Jänner 2028 (`NOR40280842`, BGBl. I Nr. 88/2026). -/
  | ab2028
  deriving DecidableEq, Repr

/-! ## Mindestgröße (§ 12 Abs 2 bis 5) -/

/-- § 12 Abs 2: Mindestzahl der Anwartschafts- und Leistungsberechtigten je VRG. -/
def mindestzahl : Nat := 1000

/-- § 12 Abs 2: Die VRG hat mindestens 1 000 Anwartschafts- und Leistungsberechtigte. -/
def mindestzahlErreicht (anzahl : Nat) : Bool := decide (mindestzahl ≤ anzahl)

/-- § 12 Abs 3 Satz 1: „fünf Jahre“, im Modell 60 Monate. -/
def unterschreitungsdauerMaxMonate : Nat := 60

/-- § 12 Abs 3 Satz 2: Höchstens drei VRG einer Pensionskasse unterschreiten die Mindestzahl zugleich. -/
def unterschreitendeVRGMax : Nat := 3

/-- § 12 Abs 3: Die Unterschreitung ist höchstens 60 Monate lang zulässig, und nicht mehr als drei VRG der
    Pensionskasse unterschreiten sie. -/
def unterschreitungZulaessig (dauerMonate anzahlUnterschreitender : Nat) : Bool :=
  decide (dauerMonate ≤ unterschreitungsdauerMaxMonate) && decide (anzahlUnterschreitender ≤ unterschreitendeVRGMax)

/-- Die Voraussetzungen von § 12 Abs 4. -/
structure Weiterfuehrung where
  /-- Z 1: Die VRG wird nur mehr für Berechtigte eines Arbeitgebers geführt. -/
  nurEinArbeitgeber : Bool
  /-- Z 2: Keine neuen Anwartschaftsberechtigten oder Leistungsberechtigten (§ 5 Z 2 lit a) kommen hinzu. -/
  keineNeuenBerechtigten : Bool
  /-- Z 3: Der FMA wird nachgewiesen, dass die Belange gewahrt und die Verpflichtungen dauernd erfüllbar sind. -/
  fmaNachweis : Bool
  /-- Betriebliche Pensionskasse mit unbeschränkter Nachschusspflicht des Arbeitgebers (Abs 4 letzter Satz). -/
  betrieblichUnbeschraenkteNachschusspflicht : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 4 letzter Satz: Die Beschränkung der Z 2 gilt nicht für betriebliche Pensionskassen mit
    unbeschränkter Nachschusspflicht, solange die Mindestzahl nicht um mehr als 30 vH unterschritten wird, also
    bei mindestens 700 Berechtigten. -/
def z2Entfaellt (w : Weiterfuehrung) (anzahl : Nat) : Bool :=
  w.betrieblichUnbeschraenkteNachschusspflicht && decide (mindestzahl ≤ anzahl + 300)

/-- § 12 Abs 4: Die Weiterführung einer VRG unter der Mindestzahl ist zulässig, wenn Z 1 bis 3 vorliegen (Z 2
    entfällt unter den Voraussetzungen des letzten Satzes). -/
def weiterfuehrungZulaessig (w : Weiterfuehrung) (anzahl : Nat) : Bool :=
  w.nurEinArbeitgeber && (w.keineNeuenBerechtigten || z2Entfaellt w anzahl) && w.fmaNachweis

/-- § 12 Abs 5: Die Trennung einer VRG ist nur zum Bilanzstichtag zulässig, wenn mindestens eine der betroffenen
    VRG weiterhin mindestens 1 000 Berechtigte hat und der FMA nachgewiesen wird, dass die Belange nicht
    beeinträchtigt werden. -/
def trennungZulaessig (zumBilanzstichtag : Bool) (groessenNachher : List Nat) (fmaNachweis : Bool) : Bool :=
  zumBilanzstichtag && groessenNachher.any mindestzahlErreicht && fmaNachweis

/-- § 12 Abs 5: Die Zusammenlegung ist nur zum Bilanzstichtag zulässig, wenn der FMA nachgewiesen wird, dass die
    Belange nicht beeinträchtigt werden (Z 1 betrifft nur die Trennung). -/
def zusammenlegungZulaessig (zumBilanzstichtag : Bool) (fmaNachweis : Bool) : Bool :=
  zumBilanzstichtag && fmaNachweis

/-- § 12 Abs 2: Genau bei 1 000 Berechtigten reicht es, bei 999 nicht. -/
theorem mindestzahl_grenze : mindestzahlErreicht 1000 = true ∧ mindestzahlErreicht 999 = false := by decide

/-- § 12 Abs 3: 60 Monate sind noch zulässig, 61 nicht; drei unterschreitende VRG sind zulässig, vier nicht. -/
theorem unterschreitung_grenze :
    unterschreitungZulaessig 60 3 = true ∧ unterschreitungZulaessig 61 3 = false ∧
    unterschreitungZulaessig 60 4 = false := by decide

/-- Der Fall der Weiterführung: ein Arbeitgeber, FMA überzeugt, keine neuen Berechtigten. -/
def weiterfuehrungAlt : Weiterfuehrung := ⟨true, true, true, false⟩

/-- Betriebliche Kasse mit unbeschränkter Nachschusspflicht, neue Berechtigte kommen hinzu. -/
def weiterfuehrungNeueBerechtigte : Weiterfuehrung := ⟨true, false, true, true⟩

/-- § 12 Abs 4: Mit 700 Berechtigten (30 vH unter der Mindestzahl) darf die betriebliche Kasse mit
    unbeschränkter Nachschusspflicht auch bei neuen Berechtigten weiterführen, mit 699 nicht mehr; ohne neue
    Berechtigte geht es bei beliebig wenigen. -/
theorem weiterfuehrung_grenze_700 :
    weiterfuehrungZulaessig weiterfuehrungNeueBerechtigte 700 = true ∧
    weiterfuehrungZulaessig weiterfuehrungNeueBerechtigte 699 = false ∧
    weiterfuehrungZulaessig weiterfuehrungAlt 50 = true := by decide

/-- § 12 Abs 4: Ohne den Nachweis gegenüber der FMA nie zulässig. -/
theorem weiterfuehrung_braucht_nachweis (w : Weiterfuehrung) (n : Nat) (h : w.fmaNachweis = false) :
    weiterfuehrungZulaessig w n = false := by
  simp [weiterfuehrungZulaessig, h]

/-- § 12 Abs 5: Trennung in 1 200 und 300 zum Bilanzstichtag mit Nachweis ist zulässig; in zwei Gemeinschaften
    zu je 999 nicht, ebenso nicht außerhalb des Bilanzstichtags oder ohne Nachweis. -/
theorem trennung_beispiele :
    trennungZulaessig true [1200, 300] true = true ∧ trennungZulaessig true [999, 999] true = false ∧
    trennungZulaessig false [1200, 300] true = false ∧ trennungZulaessig true [1200, 300] false = false := by decide

/-- § 12 Abs 5: Die Zusammenlegung braucht Bilanzstichtag und Nachweis. -/
theorem zusammenlegung_beispiele :
    zusammenlegungZulaessig true true = true ∧ zusammenlegungZulaessig false true = false ∧
    zusammenlegungZulaessig true false = false := by decide

/-! ## Sub-VG (§ 12 Abs 6) -/

/-- § 12 Abs 6: Dürfen so viele Sub-VG eingerichtet werden? Bis 2027: in höchstens drei VRG höchstens fünf
    Sub-VG (Lesart: je VRG). Ab 2028: keine Zahl genannt; eine überbetriebliche Pensionskasse muss zumindest eine
    VRG mit Sub-VG einrichten (`ueberbetrieblich`, `vrgMitSubVG`). -/
def subVGZulaessig (f : Fassung) (vrgMitSubVG subVGJeVRG : Nat) : Bool :=
  match f with
  | .bis2027 => decide (vrgMitSubVG ≤ 3) && decide (subVGJeVRG ≤ 5)
  | .ab2028 => true

/-- § 12 Abs 6 Satz 2 (ab 2028): Eine überbetriebliche Pensionskasse hat zumindest eine VRG mit Sub-VG
    einzurichten. -/
def ueberbetrieblichErfuellt (f : Fassung) (ueberbetrieblich : Bool) (vrgMitSubVG : Nat) : Bool :=
  match f with
  | .bis2027 => true
  | .ab2028 => !ueberbetrieblich || decide (1 ≤ vrgMitSubVG)

/-- § 12 Abs 6: Grenzen beidseitig: bis 2027 drei VRG mit je fünf Sub-VG zulässig, vier VRG oder sechs Sub-VG
    nicht; ab 2028 gibt es die Zahlen nicht mehr, aber die überbetriebliche Kasse braucht mindestens eine. -/
theorem sub_vg_grenze :
    subVGZulaessig .bis2027 3 5 = true ∧ subVGZulaessig .bis2027 4 5 = false ∧
    subVGZulaessig .bis2027 3 6 = false ∧ subVGZulaessig .ab2028 4 6 = true ∧
    ueberbetrieblichErfuellt .ab2028 true 1 = true ∧ ueberbetrieblichErfuellt .ab2028 true 0 = false ∧
    ueberbetrieblichErfuellt .ab2028 false 0 = true := by decide

/-! ## Wechsel in eine andere VRG oder Sub-VG (§ 12 Abs 7 Z 2) -/

/-- Wohin der Wechsel geht (§ 12 Abs 7). -/
inductive Ziel where
  | andereVRG
  | andereSubVG
  deriving DecidableEq, Repr

/-- Ob ein Wechsel nach § 12 Abs 7 Z 2 erklärt werden kann. -/
inductive Wechsel where
  | zulaessig
  /-- Der Pensionskassenvertrag sieht Wechselmöglichkeiten nicht vor oder die Zusage hat unbeschränkte
      Nachschusspflicht des Arbeitgebers (Einleitung von Abs 7). -/
  | nichtVorgesehen
  /-- Leistungsberechtigte können (nach der Fassung) nicht wechseln. -/
  | unzulaessigLeistungsberechtigter
  /-- Die höchstens drei Wechsel sind verbraucht. -/
  | unzulaessigZuOft
  /-- Es fehlt die nachweisliche Information nach § 19b. -/
  | unzulaessigOhneInformation
  deriving DecidableEq, Repr

/-- § 12 Abs 7 Z 2: Kann der Berechtigte den Wechsel erklären? `bisherigeWechsel` zählt die bisherigen Wechsel, auf
    die die Höchstzahl wirkt (bis 2027: VRG und Sub-VG zusammen; ab 2028: nur VRG-Wechsel). Der Wechsel der
    Sub-VG ist ab 2028 beliebig oft und auch für Leistungsberechtigte möglich. -/
def wechsel (f : Fassung) (leistungsberechtigter : Bool) (ziel : Ziel) (bisherigeWechsel : Nat)
    (nachweislichInformiert imVertragVereinbart ohneUnbeschraenkteNachschusspflicht : Bool) : Wechsel :=
  if !(imVertragVereinbart && ohneUnbeschraenkteNachschusspflicht) then .nichtVorgesehen
  else if leistungsberechtigter && !(f == .ab2028 && ziel == .andereSubVG) then .unzulaessigLeistungsberechtigter
  else if !nachweislichInformiert then .unzulaessigOhneInformation
  else if f == .ab2028 && ziel == .andereSubVG then .zulaessig
  else if 3 ≤ bisherigeWechsel then .unzulaessigZuOft
  else .zulaessig

/-- Bis 2027 zählen VRG- und Sub-VG-Wechsel gleich: Der dritte Wechsel ist möglich, der vierte nicht. -/
theorem wechsel_gleich_viele_2027 :
    wechsel .bis2027 false .andereVRG 2 true true true = .zulaessig ∧
    wechsel .bis2027 false .andereSubVG 2 true true true = .zulaessig ∧
    wechsel .bis2027 false .andereVRG 3 true true true = .unzulaessigZuOft ∧
    wechsel .bis2027 false .andereSubVG 3 true true true = .unzulaessigZuOft := by decide

/-- Ab 2028 ist der Wechsel der Sub-VG beliebig oft möglich, der Wechsel in eine andere VRG weiter höchstens
    dreimal. -/
theorem subvg_beliebig_oft_2028 :
    wechsel .ab2028 false .andereSubVG 10 true true true = .zulaessig ∧
    wechsel .ab2028 false .andereVRG 2 true true true = .zulaessig ∧
    wechsel .ab2028 false .andereVRG 3 true true true = .unzulaessigZuOft := by decide

/-- Leistungsberechtigte können bis 2027 gar nicht wechseln; ab 2028 nur die Sub-VG. -/
theorem leistungsberechtigte_wechsel :
    wechsel .bis2027 true .andereSubVG 0 true true true = .unzulaessigLeistungsberechtigter ∧
    wechsel .ab2028 true .andereSubVG 0 true true true = .zulaessig ∧
    wechsel .ab2028 true .andereVRG 0 true true true = .unzulaessigLeistungsberechtigter := by decide

/-- Die übrigen Ausgänge: ohne Information nicht, ohne Vereinbarung im Pensionskassenvertrag oder bei
    unbeschränkter Nachschusspflicht gibt es das Wechselrecht nicht. -/
theorem wechsel_sonstige :
    wechsel .bis2027 false .andereVRG 0 false true true = .unzulaessigOhneInformation ∧
    wechsel .bis2027 false .andereVRG 0 true false true = .nichtVorgesehen ∧
    wechsel .bis2027 false .andereVRG 0 true true false = .nichtVorgesehen := by decide

/-- Wann ein Wechsel nach Eingang der Erklärung wirkt. -/
inductive Termin where
  /-- Zum 1. Jänner des folgenden Kalenderjahres (Datum). -/
  | zumJaenner (stichtag : Datum)
  /-- Mit der ersten Pensionsleistung. -/
  | mitErsterPension
  /-- Die Erklärung ist zu spät: nicht zum 1. Jänner des folgenden Kalenderjahres (ob später, sagt das Gesetz
      nicht). -/
  | nichtRechtzeitig
  deriving DecidableEq, Repr

/-- § 12 Abs 7 Z 2: Die Erklärung muss bis 31. Oktober (einschließlich) eines Kalenderjahres eingehen. -/
def bis31Oktober (eingang : Datum) : Bool := Datum.le eingang ⟨eingang.jahr, 10, 31⟩

/-- § 12 Abs 7 Z 2 (bis 31. 12. 2027): Bis 31. Oktober eingegangen: wirksam am 1. Jänner des folgenden Jahres;
    sonst nur bei Abgabe spätestens mit Abruf der Pensionskassenleistung (oder einer Hinterbliebenenpension)
    mit der ersten Pensionsleistung. -/
def termin2027 (eingang : Datum) (mitAbruf : Bool) : Termin :=
  if bis31Oktober eingang then .zumJaenner ⟨eingang.jahr + 1, 1, 1⟩
  else if mitAbruf then .mitErsterPension
  else .nichtRechtzeitig

/-- § 12 Abs 7 Z 2 (ab 1. 1. 2028): Bis 31. Oktober eingegangen: wirksam am 1. Jänner des folgenden Jahres; die
    Abgabe mit dem Abruf der eigenen Pensionskassenleistung ist weggefallen, nur bei der Abgabe
    mit dem Abruf einer Hinterbliebenenpension nach dem Ableben eines Anwartschaftsberechtigten wirkt der Wechsel
    noch mit der ersten Pensionsleistung. -/
def termin2028 (eingang : Datum) (mitAbrufHinterbliebenenpension : Bool) : Termin :=
  if bis31Oktober eingang then .zumJaenner ⟨eingang.jahr + 1, 1, 1⟩
  else if mitAbrufHinterbliebenenpension then .mitErsterPension
  else .nichtRechtzeitig

/-- Grenze beidseitig: 31. Oktober ist rechtzeitig, 1. November nicht. -/
theorem termin_grenze :
    termin2027 ⟨2027, 10, 31⟩ false = .zumJaenner ⟨2028, 1, 1⟩ ∧
    termin2027 ⟨2027, 11, 1⟩ false = .nichtRechtzeitig := by decide

/-- Der Abruf der eigenen Pension am 15. November: bis 2027 wirkt die Erklärung mit der ersten Pension, ab 2028
    nicht mehr rechtzeitig (der Satz ist entfallen); der Abruf einer Hinterbliebenenpension bleibt. -/
theorem termin_abruf_nach_oktober :
    termin2027 ⟨2027, 11, 15⟩ true = .mitErsterPension ∧
    termin2028 ⟨2028, 11, 15⟩ false = .nichtRechtzeitig ∧
    termin2028 ⟨2028, 11, 15⟩ true = .mitErsterPension := by decide

/-- Rechtzeitig ist in beiden Fassungen dasselbe (ausgewiesen: gleiche Bedingung). -/
theorem termin_rechtzeitig_gleich (d : Datum) (a b : Bool) (h : bis31Oktober d = true) :
    termin2027 d a = termin2028 d b := by
  simp [termin2027, termin2028, h]

/-! ## Haftungsverhältnisse (§ 13) -/

/-- Worauf ein Gläubiger einer Verbindlichkeit der Pensionskasse Exekution führen kann (§ 13). -/
inductive Zugriff where
  /-- Abs 1: auf das der VRG zugeordnete Vermögen und nur auf dieses. -/
  | nurAufVRGVermoegen
  /-- Abs 2: nicht auf das der VRG zugeordnete Vermögen (das Gesetz sagt nicht, welches Vermögen dann haftet). -/
  | nichtAufVRGVermoegen
  deriving DecidableEq, Repr

/-- § 13: Wurde die Verbindlichkeit für das einer VRG zugeordnete Vermögen wirksam begründet (Abs 1), kann nur
    auf dieses Exekution geführt werden; sonst (Abs 2) nicht auf dieses. -/
def zugriff (fuerVRGVermoegenBegruendet : Bool) : Zugriff :=
  if fuerVRGVermoegenBegruendet then .nurAufVRGVermoegen else .nichtAufVRGVermoegen

/-- Kann Exekution auf das VRG-Vermögen geführt werden? -/
def aufVRGVermoegenMoeglich : Zugriff → Bool
  | .nurAufVRGVermoegen => true
  | .nichtAufVRGVermoegen => false

/-- § 13 Abs 1 und 2: Auf das VRG-Vermögen kann genau dann Exekution geführt werden, wenn die Verbindlichkeit für
    dieses Vermögen begründet wurde (ausgewiesen: folgt aus der Definition). -/
theorem vrg_vermoegen_nur_fuer_vrg_schulden (b : Bool) : aufVRGVermoegenMoeglich (zugriff b) = b := by
  cases b <;> rfl

/-- Nicht leer: beide Zugriffe kommen vor. -/
theorem zugriff_beispiele :
    zugriff true = .nurAufVRGVermoegen ∧ zugriff false = .nichtAufVRGVermoegen := by decide

end AustrianLawLean.PKG.Gemeinschaft
