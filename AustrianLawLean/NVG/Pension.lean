import AustrianLawLean.NVG.Beitrag
import AustrianLawLean.Grundlagen.Datum

/-!
# Notarversorgung: Berufsunfähigkeitspension, Alterspension und Pensionsabschläge (§§ 43 Abs 2, 52, 55, 56, 57, 58 NVG; § 57 in zwei Fassungen)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Notarversorgungsgesetz (NVG 2020, BGBl. I Nr. 100/2018, zuletzt geändert durch BGBl. I Nr. 50/2025):
§ 43 (`NOR40210769`), § 52 (`NOR40210778`), § 55 (`NOR40239100`), § 56 (`NOR40210782`), § 57 (`NOR40210783`), § 58 (`NOR40210784`).
**§ 57 gibt es in zwei Fassungen:** bis 31. Dezember 2026 `NOR40210783` (Fassung vom 9. Dezember 2026), ab 1. Jänner 2027 `NOR40278439` (kundgemacht in BGBl. I Nr. 50/2026,
Inkrafttreten nach § 115 `NOR40278440`). Beide Fassungen sind modelliert (`Fassung`). Eine kundgemachte künftige Fassung der übrigen Paragraphen dieses Moduls gibt es nicht
(abgefragt: Fassung vom 2. Jänner 2027). Die im Gesetz genannten Eurobeträge sind die Werte von 2020; die Anpassungsfaktoren (§ 23) stehen nicht im Gesetzestext und sind Parameter (`Betraege`).

Zitate:
* **§ 52 Abs 1:** „Die Berufsunfähigkeitspension besteht 1. aus dem Grundbetrag von 1 028,74 € monatlich; 2. aus dem Steigerungsbetrag für jeden anrechenbaren Versorgungsmonat von 3,11 € monatlich; 3. aus der Zusatzpension.
  Bei der Bemessung des Steigerungsbetrages sind, unbeschadet einer Erhöhung des Steigerungsbetrages nach Abs. 3, höchstens 540 Versorgungsmonate heranziehen.“
* **§ 52 Abs 2 Z 1 Satz 1:** „Als Zusatzpension gebühren monatlich 16,00% der durchschnittlichen monatlichen Beitragsgrundlage aus den Beitragsmonaten während der letzten 30 Kalenderjahre vor dem Stichtag (Durchrechnungszeitraum).“
* **§ 52 Abs 2 Z 2 Satz 1:** „Die Zusatzpension gebührt ohne Kürzung bis zum Eineinhalbfachen der Summe aus Grund- und Steigerungsbetrag.“
* **§ 52 Abs 2 Z 2 Satz 3:** „Von dem diese Summe übersteigenden Teil der Zusatzpension bis zum Zweifachen der Summe aus Grundbetrag und Steigerungsbetrag gebühren monatlich 55 %, über dem Zweifachen bis zum Zweieinhalbfachen
  der Summe aus Grundbetrag und Steigerungsbetrag monatlich 45 % und über dem Zweieinhalbfachen der Summe aus Grundbetrag und Steigerungsbetrag monatlich 30 % der Zusatzpension zusätzlich.“
* **§ 52 Abs 3 (Auszug):** „Hat eine in die Vorsorge einbezogene Person einen Dienstunfall erlitten, dessen Folgen im Zeitpunkt des Eintrittes des Versorgungsfalles eine Gesundheitsschädigung um mindestens 25% bewirken, so ist der
  Steigerungsbetrag nach Abs. 1 Z 2 zu erhöhen, und zwar bei einer Gesundheitsschädigung von mindestens 25% um einen 90 Versorgungsmonaten entsprechenden Steigerungsbetrag mindestens 50% um einen 180 Versorgungsmonaten
  entsprechenden Steigerungsbetrag mindestens 75% um einen 270 Versorgungsmonaten entsprechenden Steigerungsbetrag.“
* **§ 52 Abs 6:** „Erreicht eine nach den Abs. 1 bis 4 bemessene Berufsunfähigkeitspension nicht den Betrag von 2 955,17 € monatlich, so gebührt sie im Ausmaß dieses Betrages.“
* **§ 52 Abs 7:** „An die Stelle der Beträge in den Abs. 1 Z 1 und 2 sowie Abs. 6 treten ab 1. Jänner eines jeden Jahres die unter Bedachtnahme auf § 25 mit dem jeweiligen Anpassungsfaktor (§ 23) vervielfachten Beträge.“
* **§ 55 Abs 1 Sätze 1 und 2:** „Anspruch auf Alterspension hat die in die Vorsorge einbezogene Person bei einem Stichtag nach dem 1. September 2027 nach Vollendung des 70. Lebensjahres (Regelpensionsalter).
  Liegt der Stichtag vor dem 1. September 2027, so tritt an die Stelle des 70. Lebensjahres das 65. Lebensjahr.“ Satz 4: „Dieser Anspruch besteht jedoch nur dann, wenn ihr Amt erloschen ist oder wenn sie aus dem Verzeichnis
  der Notariatskandidat/inn/en gestrichen wurde.“
* **§ 56:** „Die in die Vorsorge einbezogene Person hat Anspruch auf vorzeitige Alterspension nach Vollendung des 65. Lebensjahres, wenn ihr Amt erloschen ist oder wenn sie aus dem Verzeichnis der Notariatskandidat/inn/en gestrichen wurde.“
* **§ 57 bis 2026 (`NOR40210783`):** „Die Leistung aus dem Versorgungsfall des Alters gebührt in der Höhe der Berufsunfähigkeitspension, auf die die in die Vorsorge einbezogene Person Anspruch gehabt hat oder gehabt hätte,
  und zwar unter Berücksichtigung allfälliger Pensionsabschläge (§ 58), wobei auch § 52 Abs. 3 bis 5 entsprechend anzuwenden ist, wenn die in die Vorsorge einbezogene Person einen Dienstunfall erlitten hat.“
* **§ 57 ab 2027 (`NOR40278439`), Abs 2 Z 1 bis 3 (Auszug):** „Erreicht die nach Abs. 1 in Verbindung mit § 52 Abs. 1 bis 4 zu bemessende Leistung aus dem Versorgungsfall des Alters nicht 1. die Höhe von 90% des Mindestbetrages gemäß § 52 Abs. 6,
  so gebührt sie im Ausmaß von 90% des Mindestbetrages gemäß § 52 Abs. 6, wenn die in die Vorsorge einbezogene Person bis zum Stichtag mindestens 300 aber weniger als 360 für den Steigerungsbetrag anrechenbare Versorgungsmonate erworben hat,
  2. die Höhe von 80% des Mindestbetrages gemäß § 52 Abs. 6, so gebührt sie im Ausmaß von 80% des Mindestbetrages gemäß § 52 Abs. 6, wenn die in die Vorsorge einbezogene Person bis zum Stichtag mindestens 240 aber weniger als 300 für den
  Steigerungsbetrag anrechenbare Versorgungsmonate erworben hat, 3. die Höhe von 70% des Mindestbetrages gemäß § 52 Abs. 6, so gebührt sie im Ausmaß von 70% des Mindestbetrages gemäß § 52 Abs. 6, wenn die in die Vorsorge einbezogene Person bis zum
  Stichtag weniger als 240 für den Steigerungsbetrag anrechenbare Versorgungsmonate erworben hat.“
* **§ 115 (`NOR40278440`):** „§ 57 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2026 tritt mit 1. Jänner 2027 in Kraft.“
* **§ 58 Abs 1:** „Liegt der Stichtag (§ 43 Abs. 2) bei einer Berufsunfähigkeits- oder vorzeitigen Alterspension vor Vollendung des Regelpensionsalters, so ist die nach § 52 gebührende Pension für jeden zwischen dem Stichtag und dem
  vor Vollendung des Regelpensionsalters liegenden Kalendermonat um je 0,40% zu kürzen.“
* **§ 58 Abs 2:** „Liegt der Stichtag bei einer Berufsunfähigkeitspension vor Vollendung des 65. Lebensjahres, so gilt als Höchstausmaß der Kürzung nach Abs. 1 die Kürzung, die sich ergibt, wenn der Stichtag der Eintritt des
  Versorgungsfalles des Alters mit Vollendung des 67. Lebensjahres (§ 43 Abs. 1 Z 1) gewesen wäre.“
* **§ 58 Abs 3:** „Die Kürzung nach Abs. 1 darf 24,00%, die Kürzung nach Abs. 2 darf 14,40% der nach § 52 gebührenden Pension nicht übersteigen; § 52 Abs. 6 bleibt unberührt.“
* **§ 43 Abs 2 Satz 1:** „Stichtag für die Feststellung, ob und in welchem Ausmaß eine Leistung gebührt, ist der Eintritt des Versorgungsfalles, wenn er auf einen Monatsersten fällt, sonst der dem Eintritt des Versorgungsfalles folgende Monatserste.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"NVG §52"`, `"NVG §55"`, `"NVG §56"`, `"NVG §57"` und `"NVG §58"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer. Damit gibt es keinen Praxisfall.

**Materialien (Issue #158, teilweise):** Der Initiativantrag 1970/A XXVII. GP (eingebracht am 13. 10. 2021, Begründung zu Z 4, § 55 Abs 1 NVG 2020; parlament.gv.at, Dokument XXVII/A/1970) spricht von Aktiven, die „vor dem 1. September 2027 ihre Pension antreten“, für die „das 65. Lebensjahr als Regelpensionsalter gelten würde“. Zum Stichtag genau am 1. September 2027 sagt die Begründung nichts; die Erläuterungen zur Regierungsvorlage 329 d.B. XXVI. GP und die Unterlagen zu BGBl. I Nr. 50/2026 (Ausschussbericht 517 d.B. XXVIII. GP) enthalten dazu ebenfalls nichts. Der Wortlaut „Stichtag nach“ und „vor“ bleibt unverändert (BGBl. I Nr. 209/2021, § 112 NVG: Abs 1 Satz 3 rückwirkend ab 1. 1. 2020). Rechtsprechung (OGH, VwGH, VfGH, Norm „NVG 2020 §55“): keine Treffer. Die Lücke bleibt im Modell offen.

## Befunde

* **Das Wort „nach dem 1. September 2027“ lässt den 1. September 2027 selbst offen (`regelalter_stichtag_1_9_2027`):** § 55 Abs 1 regelt Stichtage „nach“ und „vor“ dem 1. September 2027; ein Stichtag genau an diesem Tag fällt in keinen der beiden Sätze. Da ein Stichtag ein Monatserster sein muss (§ 43 Abs 2), ist das nicht nur theoretisch. Das Modell sagt dazu `luecke` und rechnet nichts.
* **Die Berufsunfähigkeitspension unter 65 wird nach dem Wortlaut weniger gekürzt als die mit 65 (`kuerzung_springt_mit_65`):** Für Stichtage nach dem 1. September 2027 (Regelpensionsalter 70) ist die Kürzung unter 65 Jahren auf 14,40 % begrenzt (§ 58 Abs 2 und 3), mit genau 65 Jahren beträgt sie schon 24,00 % (60 Monate mal 0,40 %). Das Modell gibt den Wortlaut wieder; ob das gewollt ist, wurde nicht geprüft (Wertungsfrage des Gesetzes, keine Auslegungsfrage: kein Issue).
* **Die neue Fassung des § 57 ab 2027 drückt die Alterspension bei kurzer Versicherungszeit auf 90 %, 80 % oder 70 % des Mindestbetrags (`fassung2027_nie_mehr`):** Nach altem Recht galt der volle Mindestbetrag. Bei mindestens 360 Versorgungsmonaten ändert sich nichts (`ab_360_monaten_gleich`).
* **Der Mindestbetrag schützt die Berufsunfähigkeitspension vor dem Abschlag (`bu_pension_mindestens_mindestbetrag`):** Kürzungen nach § 58 senken die Pension nie unter den Mindestbetrag (§ 58 Abs 3 letzter Halbsatz).
* **Die Zusatzpension wächst mit dem Durchschnitt und bleibt unter der ungekürzten Zusatzpension (`zusatzpension_monoton`, `zusatzpension_hoechstens_ungekuerzt`):** Stufen von 100 %, 55 %, 45 % und 30 %.
* **Die Kürzung beträgt höchstens 24 % (`kuerzung_hoechstens_24`)** und unter 65 Jahren höchstens 14,40 % bei der Berufsunfähigkeitspension (`kuerzung_bu_unter_65`).
* **Stichtag ist der Monatserste (`stichtag_ist_monatserster`).**

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Mehr als die Definition zeigen: `zusatzpension_monoton`, `fassung2027_nie_mehr` und die Beispiele.

**Annahmen und Lesarten:**
* **Geltung der Fassungen:** § 115 regelt nur das Inkrafttreten der neuen Fassung am 1. Jänner 2027, nicht, ob sie auch für Pensionen mit früherem Stichtag gilt. Das Modell schreibt die Fassung als Eingabe vor (`Fassung`) und entscheidet nicht darüber.
* **Rundung:** Alle Beträge in Cent; der Abschlag wird kaufmännisch gerundet, die Stufen der Zusatzpension (55 %, 45 %, 30 %), 16 % des Durchschnitts, 90 % und 80 % des Mindestbetrags auf Cent abgerundet, die Ober- und Untergrenzen 1,5 und 2,5 mal der Summe ebenso (Lesart; das Gesetz nennt keine Rundung außer § 25 für angepasste feste Beträge).
* **Reihenfolge Abschlag und Mindestbetrag:** Der Abschlag trifft die nach § 52 Abs 1 bis 4 bemessene Pension; danach gilt der Mindestbetrag als Untergrenze (Lesart aus § 58 Abs 3 letzter Halbsatz).
* **Alterspension ab 2027 mit mindestens 360 Monaten:** Nach Abs 1 gebührt die Berufsunfähigkeitspension samt Mindestbetrag nach § 52 Abs 6; Abs 2 stuft nur für unter 360 Monate ab (Lesart).
* **Regelpensionsalter:** Nur für Stichtage nach dem 1. September 2027 (70 Jahre) berechnet; für frühere Stichtage nennt § 55 Abs 1 ein Alter von 65 Jahren oder (bei Vollendung 2015 bis 2022) eine Staffel von 67 Jahren und fünf Monaten bis 69 Jahren und elf Monaten, die nicht modelliert ist.
* **Alter in vollen Kalendermonaten:** Die Zahl der vollendeten Kalendermonate des Alters zum Stichtag ist Eingabe (840 = 70 Jahre, 780 = 65 Jahre). **Zahl der Abschlagsmonate (Lesart):** Das Modell kürzt um 0,40 % je Monat zwischen dem Alter beim Stichtag und 840 vollendeten Monaten (840 minus Alter in Monaten). § 58 Abs 1 spricht von „jeden … Kalendermonat“ zwischen Stichtag und Vollendung des Regelpensionsalters; wer an einem Tag nach dem Monatsersten Geburtstag hat (etwa am 15. des Monats), hat beim Stichtag am nächsten Monatsersten einen vollendeten Monat weniger als ganze Kalendermonate bis zum Geburtstag: Das Modell zählt dann einen Monat mehr (ein Beispiel: Geburtstag 15. 9. 1960, Stichtag 1. 10. 2027: 804 vollendete Monate, also 36 Abschlagsmonate; die Kalendermonate Oktober 2027 bis August 2030 sind 35). Das Gesetz regelt es nicht.
* **Dienstunfall:** Der Grad der Gesundheitsschädigung (v. H.) ist Eingabe; ohne Dienstunfall ist er 0.

## Nicht modelliert

* Begrenzung der Erhöhung nach Abs 4 (doppelte Zahl der Kalendermonate bis zum 70. Lebensjahr, mindestens die Hälfte), Ausschlussfrist des Abs 5 (sechs Monate), Durchrechnungszeitraum im Einzelnen (30 Kalenderjahre, Überweisungsbeträge).
* Berufsunfähigkeitsgeld (§§ 53, 54), vorübergehende Berufsunfähigkeit, Eintritt des Versorgungsfalles (§ 43 Abs 1) und Stichtagsregeln des Abs 3 (Antrag nach 65). Die Funktion `stichtag` rechnet nur die Rundung auf den Monatsersten; welcher Zeitpunkt ihr übergeben wird (Eintritt des Versorgungsfalles nach Satz 1, bei noch nicht erloschenem Amt oder nicht gestrichenem Notariatskandidaten das Erlöschen oder die Streichung nach Satz 2), entscheidet der Aufrufer.
* Regelpensionsalter bei Stichtagen bis 1. September 2027 (Staffel); die Anpassung der Pensionen im Zeitablauf (§ 23).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NVG.Pension

open AustrianLawLean.NVG.Beitrag
open AustrianLawLean.Grundlagen

/-- Die festen Beträge des § 52 in Cent je Monat (Stand 2020 oder mit Faktoren angepasst, § 52 Abs 7 mit § 25). -/
structure Betraege where
  /-- Grundbetrag (§ 52 Abs 1 Z 1, 1 028,74 €). -/
  grund : Nat
  /-- Steigerungsbetrag je Versorgungsmonat (§ 52 Abs 1 Z 2, 3,11 €). -/
  steigerung : Nat
  /-- Mindestbetrag der Berufsunfähigkeitspension (§ 52 Abs 6, 2 955,17 €). -/
  mindest : Nat
  deriving DecidableEq, Repr

/-- Die Beträge nach `faktoren` (Tausendstel, ältester Faktor zuerst; leer: Gesetzesstand 2020). -/
def betraege (faktoren : List Nat) : Betraege :=
  { grund := fortschreiben 102874 faktoren, steigerung := fortschreiben 311 faktoren, mindest := fortschreiben 295517 faktoren }

/-- § 52 Abs 3: die zusätzlich anzusetzenden Versorgungsmonate bei Dienstunfall nach dem Grad `gs` (v. H.) der Gesundheitsschädigung: 90 ab 25, 180 ab 50, 270 ab 75; ohne Dienstunfall ist `gs = 0`. -/
def dienstunfallMonate (gs : Nat) : Nat := if 75 ≤ gs then 270 else if 50 ≤ gs then 180 else if 25 ≤ gs then 90 else 0

/-- § 52 Abs 1 Z 1 und 2 mit Abs 3: Grundbetrag und Steigerungsbetrag in Cent. Höchstens 540 Versorgungsmonate zählen; die Erhöhung wegen Dienstunfalls kommt hinzu (Abs 4 und 5 nicht modelliert). -/
def grundUndSteigerung (b : Betraege) (monate gs : Nat) : Nat :=
  b.grund + b.steigerung * (min monate 540 + dienstunfallMonate gs)

/-- § 52 Abs 2 Z 2: die Summe aus Grund- und Steigerungsbetrag für das Höchstausmaß von 540 Versorgungsmonaten ohne Erhöhung nach Abs 3; sie bestimmt die Stufen der Zusatzpension. -/
def stufenSumme (b : Betraege) : Nat := b.grund + b.steigerung * 540

/-- § 52 Abs 2 Z 1: der Durchschnitt der Beitragsgrundlagen im Durchrechnungszeitraum in Cent: `summe` durch `monate` (abgerundet; ohne Beitragsmonate null). -/
def durchschnitt (summe monate : Nat) : Nat := if monate = 0 then 0 else summe / monate

/-- § 52 Abs 2 Z 2: die Zusatzpension in Cent aus der ungekürzten Zusatzpension `z` (16 % des Durchschnitts) bei der Stufensumme `s`: bis 1,5 s ungekürzt; darüber bis 2 s zu 55 %, bis 2,5 s zu 45 %, darüber zu 30 % (abgerundet, Lesart). -/
def zusatzpension (s z : Nat) : Nat :=
  if z ≤ 3 * s / 2 then z
  else if z ≤ 2 * s then 3 * s / 2 + (z - 3 * s / 2) * 55 / 100
  else if z ≤ 5 * s / 2 then 3 * s / 2 + (2 * s - 3 * s / 2) * 55 / 100 + (z - 2 * s) * 45 / 100
  else 3 * s / 2 + (2 * s - 3 * s / 2) * 55 / 100 + (5 * s / 2 - 2 * s) * 45 / 100 + (z - 5 * s / 2) * 30 / 100

/-- Befund: Die Zusatzpension ist nie höher als die ungekürzte Zusatzpension (16 % des Durchschnitts). -/
theorem zusatzpension_hoechstens_ungekuerzt (s z : Nat) : zusatzpension s z ≤ z := by
  unfold zusatzpension
  repeat' split
  all_goals omega

/-- Befund: Eine höhere ungekürzte Zusatzpension führt nie zu einer niedrigeren Zusatzpension. -/
theorem zusatzpension_monoton (s z z' : Nat) (h : z ≤ z') : zusatzpension s z ≤ zusatzpension s z' := by
  have hA : z ≤ 2 * s → (z - 3 * s / 2) * 55 / 100 ≤ (2 * s - 3 * s / 2) * 55 / 100 := fun hz =>
    Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega))
  have hB : z ≤ 5 * s / 2 → (z - 2 * s) * 45 / 100 ≤ (5 * s / 2 - 2 * s) * 45 / 100 := fun hz =>
    Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega))
  unfold zusatzpension
  repeat' split
  all_goals omega

/-- § 52 Abs 1 bis 4: die nach Grundbetrag, Steigerungsbetrag und Zusatzpension bemessene Pension in Cent (ohne den Mindestbetrag des Abs 6).
    `monate` sind die anrechenbaren Versorgungsmonate, `gs` der Grad der Gesundheitsschädigung durch Dienstunfall, `avg` der Durchschnitt der Beitragsgrundlagen (Cent). -/
def bemessen (b : Betraege) (monate gs avg : Nat) : Nat :=
  grundUndSteigerung b monate gs + zusatzpension (stufenSumme b) (avg * 16 / 100)

/-- Die Art der Pension (für die Kürzungsregeln des § 58). -/
inductive Pensionsart where
  /-- Berufsunfähigkeitspension. -/
  | berufsunfaehigkeit
  /-- Vorzeitige Alterspension (§ 56). -/
  | vorzeitigeAlter
  /-- Alterspension (§ 55). -/
  | alter
  deriving DecidableEq, Repr

/-- § 55 Abs 1: das Regelpensionsalter nach dem Stichtag. -/
inductive Regelalter where
  /-- Stichtag nach dem 1. September 2027: 70 Jahre (840 Kalendermonate). -/
  | siebzig
  /-- Stichtag vor dem 1. September 2027: 65 Jahre oder gestaffelt (nicht modelliert). -/
  | staffelNichtModelliert
  /-- Stichtag genau am 1. September 2027: vom Wortlaut nicht erfasst. -/
  | luecke
  deriving DecidableEq, Repr

/-- § 55 Abs 1: Regelpensionsalter nach dem Stichtag (Wortlaut: „nach“ und „vor“ dem 1. September 2027). -/
def regelalter (stichtag : Datum) : Regelalter :=
  if Datum.lt ⟨2027, 9, 1⟩ stichtag then .siebzig
  else if Datum.lt stichtag ⟨2027, 9, 1⟩ then .staffelNichtModelliert
  else .luecke

/-- Befund: Ein Stichtag am 1. September 2027 gehört weder zu „nach“ noch zu „vor“ dem 1. September 2027; die Fassung schweigt, das Modell sagt `luecke`. Davor Staffel, danach 70 Jahre. -/
theorem regelalter_stichtag_1_9_2027 :
    regelalter ⟨2027, 9, 1⟩ = .luecke ∧ regelalter ⟨2027, 8, 1⟩ = .staffelNichtModelliert ∧ regelalter ⟨2027, 10, 1⟩ = .siebzig := by
  decide

/-- § 58 Abs 1 bis 3 (Regelpensionsalter 70 Jahre): die Kürzung in Hundertstel Prozent (40 = 0,40 %) bei einem Alter von `alterMonate` vollendeten Kalendermonaten zum Stichtag:
    0,40 % je Kalendermonat vor Vollendung von 70 Jahren (840 Monaten), höchstens 24,00 %; bei der Berufsunfähigkeitspension vor Vollendung des 65. Lebensjahres höchstens 14,40 %. -/
def kuerzungBp (art : Pensionsart) (alterMonate : Nat) : Nat :=
  if art = .berufsunfaehigkeit ∧ alterMonate < 780 then min (40 * (840 - alterMonate)) 1440
  else min (40 * (840 - alterMonate)) 2400

/-- Befund (ausgewiesen: entfaltet die Definition): Die Kürzung beträgt nie mehr als 24,00 %. -/
theorem kuerzung_hoechstens_24 (art : Pensionsart) (a : Nat) : kuerzungBp art a ≤ 2400 := by
  unfold kuerzungBp
  split <;> omega

/-- Befund (ausgewiesen: entfaltet die Definition): Bei der Berufsunfähigkeitspension vor Vollendung des 65. Lebensjahres beträgt die Kürzung nie mehr als 14,40 %. -/
theorem kuerzung_bu_unter_65 (a : Nat) (h : a < 780) : kuerzungBp .berufsunfaehigkeit a ≤ 1440 := by
  unfold kuerzungBp
  have : (Pensionsart.berufsunfaehigkeit = .berufsunfaehigkeit ∧ a < 780) := ⟨rfl, h⟩
  simp only [this, and_self, ↓reduceIte]
  omega

/-- Befund (ausgewiesen: entfaltet die Definition): Mit Vollendung des Regelpensionsalters entfällt die Kürzung. -/
theorem keine_kuerzung_ab_70 (art : Pensionsart) (a : Nat) (h : 840 ≤ a) : kuerzungBp art a = 0 := by
  unfold kuerzungBp
  split <;> omega

/-- Befund (Wortlaut des § 58 Abs 2 und 3): Mit 64 Jahren und 11 Monaten (779 Monate) beträgt die Kürzung der Berufsunfähigkeitspension höchstens 14,40 %, mit genau 65 Jahren (780 Monate) 24,00 %: Sie springt nach oben. -/
theorem kuerzung_springt_mit_65 :
    kuerzungBp .berufsunfaehigkeit 779 = 1440 ∧ kuerzungBp .berufsunfaehigkeit 780 = 2400 ∧ kuerzungBp .vorzeitigeAlter 779 = 2400 := by
  decide

/-- § 58: die Pension nach Abschlag in Cent: `p` gekürzt um `k` Hundertstel Prozent, kaufmännisch gerundet (Lesart). -/
def nachAbschlag (p k : Nat) : Nat := rundeKaufm (p * (10000 - k)) 10000

/-- Die Fassungen des § 57. -/
inductive Fassung where
  /-- Bis 31. Dezember 2026 (`NOR40210783`). -/
  | bis2026
  /-- Ab 1. Jänner 2027 (`NOR40278439`). -/
  | ab2027
  deriving DecidableEq, Repr

/-- Gründe, aus denen das Modell nichts rechnet. -/
inductive Grund where
  /-- Stichtag vor dem 1. September 2027: Regelpensionsalter 65 oder Staffel; nicht modelliert. -/
  | regelalterStaffel
  /-- Stichtag genau am 1. September 2027: Lücke im Wortlaut. -/
  | stichtagLuecke
  deriving DecidableEq, Repr

/-- Ergebnis der Pensionsberechnung. -/
inductive Ergebnis where
  /-- Die Pension in Cent je Monat. -/
  | betrag (cent : Nat)
  /-- Nicht berechnet; der Grund ist genannt. -/
  | nichtModelliert (grund : Grund)
  deriving DecidableEq, Repr

/-- § 52 mit § 58 und § 55: die Berufsunfähigkeitspension in Cent bei Regelpensionsalter 70: die bemessene Pension, gekürzt nach § 58, mindestens der Mindestbetrag des Abs 6 (Lesart). -/
def buPensionBetrag (b : Betraege) (monate gs avg alterMonate : Nat) : Nat :=
  max (nachAbschlag (bemessen b monate gs avg) (kuerzungBp .berufsunfaehigkeit alterMonate)) b.mindest

/-- Befund (ausgewiesen: entfaltet die Definition): Die Berufsunfähigkeitspension erreicht nach Abschlag stets den Mindestbetrag (§ 52 Abs 6 bleibt nach § 58 Abs 3 unberührt). -/
theorem bu_pension_mindestens_mindestbetrag (b : Betraege) (monate gs avg a : Nat) :
    b.mindest ≤ buPensionBetrag b monate gs avg a := by
  unfold buPensionBetrag
  exact Nat.le_max_right _ _

/-- § 52 und § 58: die Berufsunfähigkeitspension für einen Stichtag. -/
def berufsunfaehigkeitspension (b : Betraege) (monate gs avg alterMonate : Nat) (stichtag : Datum) : Ergebnis :=
  match regelalter stichtag with
  | .siebzig => .betrag (buPensionBetrag b monate gs avg alterMonate)
  | .staffelNichtModelliert => .nichtModelliert .regelalterStaffel
  | .luecke => .nichtModelliert .stichtagLuecke

/-- § 57: die Untergrenze der Alterspension in Cent je Fassung: bis 2026 der Mindestbetrag; ab 2027 bei weniger als 240 Versorgungsmonaten 70 %, bis unter 300 80 %, bis unter 360 90 %, danach der Mindestbetrag
    (Lesart zu Abs 1 in Verbindung mit § 52 Abs 6). -/
def untergrenze (f : Fassung) (b : Betraege) (monate : Nat) : Nat :=
  match f with
  | .bis2026 => b.mindest
  | .ab2027 =>
    if 360 ≤ monate then b.mindest
    else if 300 ≤ monate then b.mindest * 90 / 100
    else if 240 ≤ monate then b.mindest * 80 / 100
    else b.mindest * 70 / 100

/-- § 57 mit § 58 bei Regelpensionsalter 70: die Alterspension (oder vorzeitige Alterspension, `art`) in Cent: die nach Abschlag gekürzte bemessene Pension, mindestens die Untergrenze der Fassung. -/
def alterspensionBetrag (f : Fassung) (art : Pensionsart) (b : Betraege) (monate gs avg alterMonate : Nat) : Nat :=
  max (nachAbschlag (bemessen b monate gs avg) (kuerzungBp art alterMonate)) (untergrenze f b monate)

/-- § 57 und § 55: die Alterspension für einen Stichtag. -/
def alterspension (f : Fassung) (art : Pensionsart) (b : Betraege) (monate gs avg alterMonate : Nat) (stichtag : Datum) : Ergebnis :=
  match regelalter stichtag with
  | .siebzig => .betrag (alterspensionBetrag f art b monate gs avg alterMonate)
  | .staffelNichtModelliert => .nichtModelliert .regelalterStaffel
  | .luecke => .nichtModelliert .stichtagLuecke

/-- Befund: Die Alterspension ab 2027 ist nie höher als nach der Fassung bis 2026: Die Untergrenze sinkt oder bleibt gleich. -/
theorem fassung2027_nie_mehr (art : Pensionsart) (b : Betraege) (monate gs avg a : Nat) :
    alterspensionBetrag .ab2027 art b monate gs avg a ≤ alterspensionBetrag .bis2026 art b monate gs avg a := by
  unfold alterspensionBetrag untergrenze
  simp only
  generalize nachAbschlag (bemessen b monate gs avg) (kuerzungBp art a) = x
  repeat' split
  all_goals omega

/-- Befund (ausgewiesen: entfaltet die Definition): Ab 360 anrechenbaren Versorgungsmonaten gilt in beiden Fassungen dasselbe Ergebnis. -/
theorem ab_360_monaten_gleich (art : Pensionsart) (b : Betraege) (monate gs avg a : Nat) (h : 360 ≤ monate) :
    alterspensionBetrag .ab2027 art b monate gs avg a = alterspensionBetrag .bis2026 art b monate gs avg a := by
  simp [alterspensionBetrag, untergrenze, h]

/-- § 55 Abs 1 und § 56: Welcher Anspruch besteht? `alterMonate` ist das Alter in vollendeten Kalendermonaten, `amtErloschen`, ob das Amt erloschen oder die Streichung erfolgt ist. -/
inductive Anspruch where
  /-- Alterspension nach § 55. -/
  | alterspension
  /-- Vorzeitige Alterspension nach § 56. -/
  | vorzeitigeAlterspension
  /-- Kein Anspruch, weil das Amt noch nicht erloschen ist (§ 55 Abs 1 Satz 4, § 56). -/
  | keinAnspruchAmt
  /-- Kein Anspruch, weil das Alter von 65 Jahren noch nicht erreicht ist. -/
  | keinAnspruchAlter
  /-- Nicht entschieden: Regelpensionsalter nicht modelliert oder Lücke. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 55 und § 56: Anspruch auf Alterspension oder vorzeitige Alterspension beim Stichtag `stichtag` (nur Regelpensionsalter 70). -/
def anspruch (alterMonate : Nat) (amtErloschen : Bool) (stichtag : Datum) : Anspruch :=
  match regelalter stichtag with
  | .siebzig =>
    if amtErloschen = false then .keinAnspruchAmt
    else if 840 ≤ alterMonate then .alterspension
    else if 780 ≤ alterMonate then .vorzeitigeAlterspension
    else .keinAnspruchAlter
  | _ => .nichtModelliert

/-- § 43 Abs 2 Satz 1: der Stichtag zum Eintritt des Versorgungsfalles: der Tag selbst, wenn er ein Monatserster ist, sonst der folgende Monatserste. Dieselbe Rechnung gilt nach Satz 2 für den Zeitpunkt des Erlöschens
    des Amtes oder der Streichung aus dem Verzeichnis der Notariatskandidaten, wenn der Versorgungsfall des Alters oder der dauernden Berufsunfähigkeit früher eingetreten ist (der Aufrufer übergibt dann diesen Zeitpunkt). -/
def stichtag (eintritt : Datum) : Datum :=
  if eintritt.tag = 1 then eintritt
  else if eintritt.monat = 12 then ⟨eintritt.jahr + 1, 1, 1⟩ else ⟨eintritt.jahr, eintritt.monat + 1, 1⟩

/-- Befund: Der Stichtag ist immer ein Monatserster. -/
theorem stichtag_ist_monatserster (d : Datum) : (stichtag d).tag = 1 := by
  unfold stichtag
  split
  · assumption
  · split <;> rfl

/-! ## Beispiele -/

/-- Beispiel (Beträge, Gesetzesstand 2020): Grundbetrag 1 028,74 €, Steigerungsbetrag 3,11 €, Mindestbetrag 2 955,17 €; mit 540 Versorgungsmonaten 2 708,14 € (270 814 Cent);
    Zusatzpension mit 8 000 € Durchschnitt (16 % = 1 280 €, unter dem Eineinhalbfachen von 2 708,14 €): ungekürzt; mit 30 000 € Durchschnitt (16 % = 4 800 €): 4 062,21 € plus 55 % von 737,79 € = 4 467,99 €. -/
theorem beispiel_bemessung :
    betraege [] = ⟨102874, 311, 295517⟩ ∧ stufenSumme (betraege []) = 270814 ∧
    bemessen (betraege []) 540 0 800000 = 398814 ∧ bemessen (betraege []) 540 0 3000000 = 717613 ∧
    bemessen (betraege []) 540 50 800000 = 454794 := by
  decide +kernel

/-- Beispiel (Berufsunfähigkeitspension, 300 Versorgungsmonate, Durchschnitt 5 000 €, Dienstunfall ohne): bemessen 2 761,74 €, unter dem Mindestbetrag; mit 55 Jahren (660 Monate) Kürzung 14,40 %
    (gedeckelt): 2 364,05 €, deshalb Mindestbetrag 2 955,17 €; Stichtag 1. Oktober 2027. -/
theorem beispiel_bu :
    bemessen (betraege []) 300 0 500000 = 276174 ∧
    nachAbschlag 276174 (kuerzungBp .berufsunfaehigkeit 660) = 236405 ∧
    berufsunfaehigkeitspension (betraege []) 300 0 500000 660 ⟨2027, 10, 1⟩ = .betrag 295517 ∧
    berufsunfaehigkeitspension (betraege []) 300 0 500000 660 ⟨2027, 9, 1⟩ = .nichtModelliert .stichtagLuecke ∧
    berufsunfaehigkeitspension (betraege []) 300 0 500000 660 ⟨2027, 3, 1⟩ = .nichtModelliert .regelalterStaffel := by
  decide +kernel

/-- Beispiel (Alterspension in beiden Fassungen, jeder Ausgang), 280 Versorgungsmonate, Durchschnitt 5 000 €, mit 67 Jahren (804 Monate), Stichtag 1. Oktober 2027: bemessen 2 699,54 €, nach Abschlag (14,40 %) 2 310,81 €;
    nach der Fassung bis 2026 der Mindestbetrag 2 955,17 €, nach der Fassung ab 2027 80 % davon (2 364,13 €), weil 280 Monate zwischen 240 und 299 liegen; mit 400 Monaten gilt für beide der Mindestbetrag. -/
theorem beispiel_fassungen :
    alterspensionBetrag .bis2026 .vorzeitigeAlter (betraege []) 280 0 500000 804 = 295517 ∧
    alterspensionBetrag .ab2027 .vorzeitigeAlter (betraege []) 280 0 500000 804 = 236413 ∧
    alterspensionBetrag .bis2026 .vorzeitigeAlter (betraege []) 400 0 500000 804 = 295517 ∧
    alterspensionBetrag .ab2027 .vorzeitigeAlter (betraege []) 400 0 500000 804 = 295517 := by
  decide +kernel

/-- Beispiel (Anspruch, jeder Ausgang), Stichtag 1. Oktober 2027: Amt nicht erloschen: kein Anspruch; 66 Jahre mit erloschenem Amt: vorzeitige Alterspension; 70 Jahre: Alterspension; 60 Jahre: kein Anspruch. -/
theorem beispiel_anspruch :
    anspruch 792 false ⟨2027, 10, 1⟩ = .keinAnspruchAmt ∧ anspruch 792 true ⟨2027, 10, 1⟩ = .vorzeitigeAlterspension ∧
    anspruch 840 true ⟨2027, 10, 1⟩ = .alterspension ∧ anspruch 720 true ⟨2027, 10, 1⟩ = .keinAnspruchAlter ∧
    anspruch 840 true ⟨2027, 9, 1⟩ = .nichtModelliert := by
  decide +kernel

/-- Beispiel (Stichtag): Eintritt am 15. Dezember 2026: Stichtag 1. Jänner 2027; am 1. März 2027: derselbe Tag. -/
theorem beispiel_stichtag :
    stichtag ⟨2026, 12, 15⟩ = ⟨2027, 1, 1⟩ ∧ stichtag ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ stichtag ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩ := by
  decide +kernel

end AustrianLawLean.NVG.Pension
