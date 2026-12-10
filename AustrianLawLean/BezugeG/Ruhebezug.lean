import AustrianLawLean.BezugeG.Pyramide

/-!
# Ruhebezug der Abgeordneten nach dem Bezügegesetz 1972: nur noch Altfälle (BezG §§ 24, 25, 26, 27, 49e, 49f, 49g)

Fassung: RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Bezügegesetz 1972 (BezG, Gesetzesnummer 10000513, BGBl. Nr. 273/1972): § 24 (`NOR12015573`), § 25
(`NOR40042214`), § 26 (`NOR40058631`), § 27 (`NOR40058632`), § 49e (`NOR40106520`), § 49f (`NOR12016240`), § 49g (`NOR40058645`). Die Abfrage mit dem
Fassungsdatum 1. Jänner 2028 liefert dieselben Dokumentnummern: **Eine Fassung ab 2027 ist im RIS nicht kundgemacht.** Wer erst nach dem 31. Juli 1997 erstmals eine
Funktion nach dem Bundesbezügegesetz ausübt, fällt nicht mehr unter diese Bestimmungen (§ 49h Abs 1 Z 2); siehe `BezugeG/Pyramide.lean` für das geltende Recht.

Zitate:
* **§ 24 Abs 1 BezG:** „Einem Mitglied des Nationalrates oder des Bundesrates gebührt nach Maßgabe der folgenden Bestimmungen auf Antrag ein monatlicher Ruhebezug, wenn die ruhebezugsfähige Gesamtzeit (§ 25 Abs. 2) mindestens zehn Jahre beträgt.“
* **§ 25 Abs 1 Satz 2 BezG:** „Bei der Ermittlung ist von dem Bezug auszugehen, der sich unter Zugrundelegung des Gehaltes eines Bundesbeamten der Allgemeinen Verwaltung, Dienstklasse IX, Gehaltsstufe 6, zuzüglich allfälliger Teuerungszulagen sowie einer allfälligen Amtszulage (§§ 3, 4 und 8 Abs. 1) ergibt.“
* **§ 25 Abs 6 BezG:** „Die ruhebezugsfähige Gesamtdienstzeit nach Abs. 2 ist in vollen Jahren und Monaten auszudrücken; Bruchteile eines Monates bleiben unberücksichtigt.“
* **§ 26 Abs 1 Satz 1 BezG:** „80 vH des Bezuges nach § 25 Abs. 1 bilden die Bemessungsgrundlage des Ruhebezuges.“
* **§ 26 Abs 2 BezG:** „Der Ruhebezug beträgt bei einer ruhebezugsfähigen Gesamtdienstzeit von zehn Jahren 60% der Bemessungsgrundlage nach Abs. 1 und erhöht sich 1. für jedes weitere ruhebezugsfähige Jahr um 2% und 2. für jedes restliche ruhebezugsfähige Monat um 0,167% der Bemessungsgrundlage. Das sich daraus ergebende Prozentausmaß ist auf zwei Kommastellen zu runden.“
* **§ 26 Abs 3 und 4 BezG:** „Der Ruhebezug darf 1. die Bemessungsgrundlage nach Abs. 1 nicht überschreiten und 2. 48% des Bezuges nach § 25 Abs. 1 nicht unterschreiten. (4) Bei Inanspruchnahme eines Ruhebezuges nach § 27 Abs. 3 oder § 27a vor dem vollendeten 65. Lebensjahr ist der Ruhebezug für jeden Monat, der zwischen dem Zeitpunkt der Inanspruchnahme und dem auf die Vollendung des 65. Lebensjahres folgenden Monatsersten liegt, um 0,35%, höchstens jedoch insgesamt um 15%, zu kürzen.“
* **§ 27 Abs 1 bis 3 BezG:** „Der Ruhebezug gebührt dem Mitglied des Nationalrates oder des Bundesrates von dem dem Ausscheiden aus der Funktion, frühestens jedoch von dem der Vollendung des 65. Lebensjahres oder dem Eintritt der Unfähigkeit zur weiteren Funktionsausübung folgenden Monatsersten an. (2) Wird der Antrag später als drei Monate nach dem sich aus Abs. 1 ergebenden Anfallstag gestellt, so gebührt der Ruhebezug von dem der Einbringung des Antrages folgenden Monatsersten an. (3) Abweichend von Abs. 1 gebührt dem Mitglied des Nationalrates oder des Bundesrates auf Antrag der Ruhebezug von dem der Vollendung des 62. Lebensjahres folgenden Monatsersten an.“
* **§ 49e Abs 1 BezG:** „Einen Anspruch auf Ruhebezug nach diesem Bundesgesetz können nur mehr Personen erwerben, die mit Ablauf des 31. Juli 1997 1. zehn Jahre an ruhebezugsfähiger Gesamtzeit im Sinne der §§ 24 und 25 oder der §§ 44a und 44b oder 2. vier Jahre an ruhebezugsfähiger Funktionsdauer im Sinne der §§ 35 und 36 aufweisen.“
* **§ 49g Abs 2 und 3 BezG:** „Für den Erwerb eines Anspruches auf Ruhebezug sind auch in den Fällen des Abs. 1 1. zehn Jahre an ruhebezugsfähiger Gesamtzeit im Sinne der §§ 24 und 25 oder der §§ 44a und 44b oder 2. vier Jahre an ruhebezugsfähiger Funktionsdauer im Sinne der §§ 35 und 36 erforderlich. Für die Bemessung des Ruhebezuges zählen diese Zeiten jedoch nur, soweit sie vor dem 1. August 1997 liegen. (3) An die Stelle des im § 26 Abs. 2 und im § 44c Abs. 2 angeführten Ausmaßes der Bemessungsgrundlage von 60% tritt ein Prozentsatz, der sich aus der Multiplikation der ganzzahligen Anzahl der vor dem 1. August 1997 liegenden Monate nach Abs. 2 Z 1 mit der Zahl 0,5 ergibt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "BezügeG §24"` (VfGH 5, VwGH 2 Treffer), `"BezügeG §26"` (VfGH 0, VwGH 5), `"BezügeG §25"` (VfGH 1, VwGH 0), `"BezügeG §49e"` (VfGH 2, VwGH 1). Gelesen und verwertet:
* **VfGH B489/07 vom 25. 6. 2008** (`ECLI:AT:VFGH:2008:B489.2007`, Sammlungsnummer 18498): „ist auf Personen, die erst nach dem 31.07.97 erstmals mit der Funktion (ua) eines Mitglieds des Bundesrates betraut wurden, (nicht mehr dieses Bundesgesetz, sondern) das BundesbezügeG BGBl I 64/1997 anzuwenden“. Das Modell übernimmt das als Voraussetzung des Altrechts (`ruhebezugErwerbbar`).
* **VfGH B21/01 vom 28. 11. 2001** (`ECLI:AT:VFGH:2001:B21.2001`, Sammlungsnummer 16370): „Keine Rückwirkung der Festlegung des 31.07.97 als Stichtag, keine Bedenken unter dem Aspekt des Vertrauensschutzes“. Der Rechtssatz nennt „Keine Gleichheitsbedenken gegen §49g Abs2 zweiter Satz BezügeG“ (nur die Zeiten vor dem 1. August 1997 zählen für die Bemessung) und dass die Festlegung des 31. 7. 1997 als Stichtag nicht zurückwirkt; weiter geht das Modell nicht.
* **VwGH 2010/12/0170 vom 17. 10. 2011** (`ECLI:AT:VWGH:2011:2010120170.X04`) zu § 27 Abs 2: „die einzige nachteilige Rechtsfolge einer Versäumung der dort gesetzten dreimonatigen Antragsfrist darin, dass der Ruhebezug diesfalls erst von dem der Einbringung des Antrages folgenden Monatsersten an gebührt“. Das Modell setzt das in `beginnRuhebezug` um.
Nicht verwertet: VwGH 98/12/0153 (Rücknahme der Optionserklärung nach § 49f Abs 1 außerhalb der Frist unzulässig), VwGH 92/12/0267 (keine eigene Bescheidkompetenz des Parlamentsdirektors), VwGH Ro 2021/08/0013 (Anrechnung von Ruhebezügen nach ASVG) und die weiteren VfGH-Treffer.

## Befunde

* **Das Altrecht gilt nur für wenige (`ruhebezugErwerbbar`, `stichtag_1987`):** Anspruch erwerben können nur Personen mit zehn Jahren ruhebezugsfähiger Gesamtzeit zum Ablauf des 31. Juli 1997 (oder vier Jahren Funktionsdauer nach §§ 35 und 36); wer am 1. August 1987 oder früher eingetreten ist, hat zum Stichtag zehn volle Jahre; wer am 2. August 1987 eingetreten ist, nicht (`stichtag_1987`, Monatszählung mit der Klemmregel). Wer später begann, fällt ganz unter das Bundesbezügegesetz.
* **Höhe (`prozent`, `prozent_beispiele`, `prozent_monoton`):** Bei zehn Jahren 60% der Bemessungsgrundlage (80% des Bezugs), je weiteres Jahr plus 2%, je restlichem Monat plus 0,167%, auf zwei Kommastellen gerundet: zehn Jahre und ein Monat 60,17%, zehn Jahre und fünf Monate 60,84%, elf Jahre und elf Monate 63,84%, dreißig Jahre 100%. Das Ausmaß steigt mit der Dienstzeit (`prozent_monoton`: bei zwölf Monaten in jedem Fall um 2%, elf restliche Monate geben 1,837%, weniger als ein Jahr).
* **Grenzen (`ruhebezug_hoechstens_bemessungsgrundlage`, `untergrenze_ohne_wirkung`):** Der Ruhebezug überschreitet die Bemessungsgrundlage (80% des Bezugs) nie; die Untergrenze von 48% des Bezugs ist ohne Kürzung bei jeder Dienstzeit ab zehn Jahren bereits erreicht (60% von 80% sind 48%), wirkt also nur nach Kürzungen.
* **Anfall (`anfallstag`, `beginnRuhebezug`, `anfall_beispiele`):** Der Ruhebezug gebührt vom Monatsersten, der auf das Ausscheiden, frühestens auf die Vollendung des 65. Lebensjahres folgt; wird der Antrag später als drei Monate nach dem Anfallstag gestellt, erst vom Monatsersten nach der Einbringung (Ausscheiden am 31. Dezember 2027, geboren am 15. Juni 1962: Anfall am 1. Jänner 2028; Antrag bis 1. April 2028 wahrt, ein Antrag am 2. April 2028 verschiebt auf den 1. Mai 2028).
* **Vorzeitiger Ruhebezug (`kuerzungsmonate`, `kuerzung_hoechstens`, `vorzeitig_beispiel`):** Ab dem Monatsersten nach Vollendung des 62. Lebensjahres auf Antrag (§ 27 Abs 3); die Kürzung beträgt 0,35% je Monat vor dem Monatsersten nach dem 65. Lebensjahr, höchstens 15%. Bei Inanspruchnahme nach § 27 Abs 3 sind es höchstens 36 Monate, also höchstens 12,6%: die Grenze von 15% greift hier nie (sie hätte nur Bedeutung für § 27a, der nicht modelliert ist).
* **Zusammenspiel von Kürzung und Untergrenze (`ruhebezugMitKuerzung`, `lesarten_gehen_auseinander`):** Bei zehn Jahren Dienstzeit und einer Kürzung um 12,6% ergibt sich 41,95% des Bezuges (0,874 mal 48%), wenn die Untergrenze vor der Kürzung gilt, aber 48%, wenn die Untergrenze den gekürzten Ruhebezug anhebt. Das Gesetz sagt nicht, in welcher Reihenfolge Abs 3 und Abs 4 anzuwenden sind (**Lesart**, `Lesart`; nicht entschieden). Ohne Kürzung fallen beide Lesarten zusammen (`lesarten_ohne_kuerzung_gleich`).
* **Option (`optionsAusmass`, `option_stetig`):** Wer am 31. Juli 1997 eine Funktion hatte, aber weniger als zehn Jahre, konnte bis zum 31. Dezember 1997 erklären, dass das alte Recht weiter gilt; dann tritt an die Stelle der 60% die Zahl der Monate vor dem 1. August 1997 mal 0,5 (§ 49g Abs 3). Bei 120 Monaten wären das genau 60%: das Ausmaß schließt stetig an die Regel an (`option_stetig`); darunter liegt es unter 60% (`option_unter_sechzig`).

**Annahmen und Lesarten:** (1) Die ruhebezugsfähige Gesamtzeit steht in vollen Monaten (§ 25 Abs 6: Bruchteile eines Monats bleiben unberücksichtigt). (2) Prozentsätze stehen in Hundertsteln eines Prozents (Ausmaß 60,17% = 6017), die Zwischenrechnung in Tausendsteln. Die Rundung auf zwei Kommastellen ist kaufmännisch (ab fünf aufwärts; Lesart, das Gesetz sagt es nicht). (3) Der Bezug nach § 25 Abs 1 (Dienstklasse IX, Gehaltsstufe 6, Teuerungszulagen, Amtszulage) ist ein Parameter in Cent. (4) Der Ruhebezug in Cent wird kaufmännisch auf ganze Cent gerundet, die Untergrenze von 48% des Bezuges auf ganze Cent abgerundet (Lesart; § 26 sagt nichts über die Rundung auf Cent; die beiden Rundungen können sich um einen Cent unterscheiden). (5) Vollendung des Lebensjahres am Geburtstag (`Datum.plusJahre`); wer am 1. eines Monats Geburtstag hat, kommt bei der anderen Lesart (Vollendung mit Ablauf des Vortages) einen Monat früher (**nicht entschieden**). (6) Beim Anfallstag nach § 27 Abs 3 bleibt das Ausscheiden aus der Funktion Voraussetzung (Lesart). (7) Die Kürzung ist eine relative Kürzung des Ruhebezuges (0,35% je Monat vom Ruhebezug).

## Nicht modelliert

* Die ruhebezugsfähige Gesamtzeit im Einzelnen (§ 25 Abs 2 bis 5: Landtage, Zeiten von 1934 bis 1945, Anrechnung von Vordienstzeiten), die Amtszulage, die Unfähigkeit zur weiteren Funktionsausübung (§ 26 Abs 1 Z 1, § 24 Abs 2), § 27a, die Ruhebezüge der Regierungsmitglieder (§§ 35 bis 37) und der Mitglieder des Europäischen Parlaments (§§ 44a bis 44c), die Versorgungsbezüge (§§ 28 und 29) und die Anrechnung (§ 16 Abs 3).
* Die Pensionsbeiträge der optierten Personen (§ 49g Abs 6 bis 8), die Verteilung auf Pensionskasse und Pensionsversicherung (§ 49h) und die Fristen des § 49f (Optionserklärung bis 31. Dezember 1997).
* Die Einrechnung des Ruhebezuges in die Höchstzahl nach § 4 BezBegrBVG (siehe `BezugeG/Pyramide.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BezugeG.Ruhebezug

open Grundlagen

/-! ## Anspruch (§ 24 Abs 1, § 49e Abs 1) -/

/-- § 24 Abs 1: Der Ruhebezug setzt mindestens zehn Jahre (120 Monate) ruhebezugsfähige Gesamtzeit voraus (und einen Antrag). -/
def mindestzeit (monate : Nat) : Bool := decide (120 ≤ monate)

/-- § 49e Abs 1: Einen Anspruch auf Ruhebezug können nur mehr Personen erwerben, die mit Ablauf des 31. Juli 1997 zehn Jahre
    ruhebezugsfähige Gesamtzeit (120 Monate) oder vier Jahre ruhebezugsfähige Funktionsdauer (48 Monate, §§ 35 und 36)
    aufweisen. -/
def ruhebezugErwerbbar (gesamtzeitAmStichtag funktionsdauerAmStichtag : Nat) : Bool :=
  decide (120 ≤ gesamtzeitAmStichtag) || decide (48 ≤ funktionsdauerAmStichtag)

/-- Zehn Jahre sind mit Ablauf des 31. Juli 1997 voll, wenn die Zeit am 1. August 1987 oder früher begann; wer am 2. August 1987
    begann, hat noch keine zehn Jahre (Monatsrechnung mit Klemmregel). -/
theorem stichtag_1987 :
    Datum.le (Datum.plusMonate ⟨1987, 8, 1⟩ 120) ⟨1997, 8, 1⟩ = true ∧
    Datum.le (Datum.plusMonate ⟨1987, 8, 2⟩ 120) ⟨1997, 8, 1⟩ = false := by
  decide

/-- Beispiele: 120 Monate genügen, 119 nicht; vier Jahre Funktionsdauer genügen (Regierungsmitglieder). -/
theorem erwerb_beispiele :
    ruhebezugErwerbbar 120 0 = true ∧ ruhebezugErwerbbar 119 0 = false ∧ ruhebezugErwerbbar 0 48 = true ∧
    mindestzeit 120 = true ∧ mindestzeit 119 = false := by
  decide

/-! ## Höhe (§ 26 Abs 1 bis 3) -/

/-- Das Ausmaß in Tausendsteln eines Prozents der Bemessungsgrundlage (§ 26 Abs 2, vor der Rundung): 60% bei zehn Jahren,
    plus 2% je weiteres Jahr, plus 0,167% je restlichem Monat (`monate` ab 120). -/
def prozentTausendstel (monate : Nat) : Nat := 60000 + 2000 * (monate / 12 - 10) + 167 * (monate % 12)

/-- Das Ausmaß in Hundertsteln eines Prozents, auf zwei Kommastellen gerundet (ab fünf aufwärts), höchstens 100% der
    Bemessungsgrundlage (Abs 3 Z 1). -/
def prozent (monate : Nat) : Nat := min 10000 ((prozentTausendstel monate + 5) / 10)

/-- Zehn Jahre 60%; mit einem Monat 60,17% (60,167); mit fünf Monaten 60,84% (60,835); elf Jahre und elf Monate 63,84%
    (63,837); dreißig Jahre 100%; darüber bleibt es bei 100%. -/
theorem prozent_beispiele :
    prozent 120 = 6000 ∧ prozent 121 = 6017 ∧ prozent 125 = 6084 ∧ prozent 143 = 6384 ∧ prozent 360 = 10000 ∧
    prozent 400 = 10000 := by
  decide

/-- Mehr Dienstzeit ergibt nie ein niedrigeres Ausmaß (ab zehn Jahren). -/
theorem prozent_monoton (m n : Nat) (h1 : 120 ≤ m) (h2 : m ≤ n) : prozent m ≤ prozent n := by
  have h3 : prozentTausendstel m ≤ prozentTausendstel n := by
    unfold prozentTausendstel
    omega
  have h4 : (prozentTausendstel m + 5) / 10 ≤ (prozentTausendstel n + 5) / 10 := Nat.div_le_div_right (by omega)
  unfold prozent
  omega

/-- Das Ausmaß liegt zwischen 60% und 100% der Bemessungsgrundlage (der Anspruch besteht ab zehn Jahren, § 24 Abs 1). -/
theorem prozent_grenzen (m : Nat) : 6000 ≤ prozent m ∧ prozent m ≤ 10000 := by
  unfold prozent prozentTausendstel
  omega

/-- Der Ruhebezug in Cent (ohne Untergrenze): 80% des Bezuges nach § 25 Abs 1 (`bezug`, Cent) mal Ausmaß, auf ganze Cent
    gerundet. -/
def ruhebezugOhneUntergrenze (bezug monate : Nat) : Nat := (bezug * 80 * prozent monate + 500000) / 1000000

/-- Die Untergrenze: 48% des Bezuges (Abs 3 Z 2), auf Cent abgerundet. -/
def untergrenze (bezug : Nat) : Nat := bezug * 48 / 100

/-- Der Ruhebezug nach Abs 2 und 3: nicht unter 48% des Bezuges, nicht über der Bemessungsgrundlage. -/
def ruhebezug (bezug monate : Nat) : Nat := max (ruhebezugOhneUntergrenze bezug monate) (untergrenze bezug)

/-- Beispiel: Bezug 10 000,00 € (1 000 000 Cent): Bemessungsgrundlage 8 000,00 €; Ruhebezug bei zehn Jahren 4 800,00 €
    (60%), bei zehn Jahren und fünf Monaten 4 867,20 €, bei dreißig Jahren 8 000,00 €. -/
theorem ruhebezug_beispiele :
    ruhebezug 1000000 120 = 480000 ∧ ruhebezug 1000000 125 = 486720 ∧ ruhebezug 1000000 360 = 800000 := by
  decide

/-- Der Ruhebezug überschreitet die Bemessungsgrundlage (80% des Bezuges, auf Cent gerundet) nie (Abs 3 Z 1). -/
theorem ruhebezug_hoechstens_bemessungsgrundlage (bezug monate : Nat) :
    ruhebezugOhneUntergrenze bezug monate ≤ (bezug * 80 + 50) / 100 := by
  unfold ruhebezugOhneUntergrenze
  have hp : prozent monate ≤ 10000 := (prozent_grenzen monate).2
  have : bezug * 80 * prozent monate ≤ bezug * 80 * 10000 := Nat.mul_le_mul_left _ hp
  generalize bezug * 80 * prozent monate = x at this
  omega

/-- Die Untergrenze von 48% des Bezuges ist ohne Kürzung bei jeder Dienstzeit schon erreicht: 60% von 80% sind 48%. -/
theorem untergrenze_ohne_wirkung (bezug monate : Nat) :
    untergrenze bezug ≤ ruhebezugOhneUntergrenze bezug monate := by
  unfold untergrenze ruhebezugOhneUntergrenze
  have hp : 6000 ≤ prozent monate := (prozent_grenzen monate).1
  have : bezug * 80 * 6000 ≤ bezug * 80 * prozent monate := Nat.mul_le_mul_left _ hp
  generalize bezug * 80 * prozent monate = x at this
  omega

/-! ## Vorzeitiger Ruhebezug und Kürzung (§ 26 Abs 4, § 27 Abs 3) -/

/-- Zwei Lesarten der Reihenfolge von Untergrenze (Abs 3 Z 2) und Kürzung (Abs 4). -/
inductive Lesart where
  /-- Die Kürzung trifft den Ruhebezug, danach wirkt die Untergrenze von 48% des Bezuges. -/
  | untergrenzeNachKuerzung
  /-- Die Untergrenze wirkt auf den Ruhebezug, danach wird gekürzt. -/
  | untergrenzeVorKuerzung
  deriving DecidableEq, Repr

/-- Der gekürzte Ruhebezug in Cent bei einer Kürzung um `k` Hundertstel Prozent (0,35% = 35). -/
def ruhebezugMitKuerzung (l : Lesart) (bezug monate k : Nat) : Nat :=
  match l with
  | .untergrenzeNachKuerzung => max (ruhebezugOhneUntergrenze bezug monate * (10000 - k) / 10000) (untergrenze bezug)
  | .untergrenzeVorKuerzung => ruhebezug bezug monate * (10000 - k) / 10000

/-- Kürzung in Hundertsteln eines Prozents: 0,35% je Monat, höchstens 15% (§ 26 Abs 4). -/
def kuerzung (monateVorherInanspruchnahme : Nat) : Nat := min 1500 (35 * monateVorherInanspruchnahme)

/-- Bei 36 Monaten (62 bis 65) beträgt die Kürzung 12,6%; die Grenze von 15% greift erst bei mehr als 42 Monaten. -/
theorem kuerzung_beispiele : kuerzung 36 = 1260 ∧ kuerzung 42 = 1470 ∧ kuerzung 43 = 1500 ∧ kuerzung 100 = 1500 := by
  decide

/-- Bei einer Inanspruchnahme nach § 27 Abs 3 (höchstens 36 Monate vor dem 65. Lebensjahr) greift die Grenze von 15% nie. -/
theorem kuerzung_hoechstens (m : Nat) (h : m ≤ 36) : kuerzung m = 35 * m ∧ kuerzung m ≤ 1260 := by
  unfold kuerzung
  omega

/-- Zehn Jahre Dienstzeit, Bezug 10 000,00 €, Kürzung um 12,6%: mit der Untergrenze nach der Kürzung 4 800,00 € (48%),
    mit der Untergrenze vor der Kürzung 4 195,20 € (41,95%): Die Lesarten gehen auseinander. -/
theorem lesarten_gehen_auseinander :
    ruhebezugMitKuerzung .untergrenzeNachKuerzung 1000000 120 1260 = 480000 ∧
    ruhebezugMitKuerzung .untergrenzeVorKuerzung 1000000 120 1260 = 419520 := by
  decide

/-- Ohne Kürzung fallen beide Lesarten zusammen (bei jeder Dienstzeit). -/
theorem lesarten_ohne_kuerzung_gleich (bezug monate : Nat) :
    ruhebezugMitKuerzung .untergrenzeNachKuerzung bezug monate 0 = ruhebezugMitKuerzung .untergrenzeVorKuerzung bezug monate 0 := by
  simp only [ruhebezugMitKuerzung, ruhebezug, Nat.sub_zero, Nat.mul_div_cancel _ (by decide : 0 < 10000)]

/-! ## Anfall und Antrag (§ 27) -/

/-- Der erste Tag des Monats nach `d`. -/
def naechsterMonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- Anfallstag nach § 27 Abs 1: der Monatserste nach dem späteren von Ausscheiden und Vollendung des 65. Lebensjahres. -/
def anfallstag (geburt ausscheiden : Datum) : Datum :=
  let v := Datum.plusJahre geburt 65
  naechsterMonatserster (if Datum.le v ausscheiden then ausscheiden else v)

/-- Beginn des Ruhebezuges (§ 27 Abs 2): am Anfallstag, bei einem Antrag später als drei Monate nach dem Anfallstag vom
    Monatsersten nach der Einbringung an. -/
def beginnRuhebezug (anfall antrag : Datum) : Datum :=
  if Datum.lt (Datum.plusMonate anfall 3) antrag then naechsterMonatserster antrag else anfall

/-- Geboren am 15. Juni 1962, Ausscheiden am 31. Dezember 2027: Anfallstag 1. Jänner 2028; Antrag bis 1. April 2028
    (drei Monate) wahrt, am 2. April 2028 verschiebt auf den 1. Mai 2028; Ausscheiden vor dem 65. Geburtstag
    (15. Juni 2027) am 31. Mai 2027: Anfallstag 1. Juli 2027. -/
theorem anfall_beispiele :
    anfallstag ⟨1962, 6, 15⟩ ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ ∧
    beginnRuhebezug ⟨2028, 1, 1⟩ ⟨2028, 4, 1⟩ = ⟨2028, 1, 1⟩ ∧
    beginnRuhebezug ⟨2028, 1, 1⟩ ⟨2028, 4, 2⟩ = ⟨2028, 5, 1⟩ ∧
    anfallstag ⟨1962, 6, 15⟩ ⟨2027, 5, 31⟩ = ⟨2027, 7, 1⟩ := by
  decide +kernel

/-- Monate zwischen zwei Monatsersten (ganze Monate von `a` bis `b`). -/
def kuerzungsmonate (a b : Datum) : Nat := (b.jahr * 12 + b.monat) - (a.jahr * 12 + a.monat)

/-- Vorzeitiger Ruhebezug (§ 27 Abs 3): Geboren am 15. Juni 1962, Vollendung des 62. Lebensjahres am 15. Juni 2024: Ruhebezug
    ab 1. Juli 2024; der Monatserste nach dem 65. Lebensjahr ist der 1. Juli 2027: 36 Monate, Kürzung 12,6%. -/
theorem vorzeitig_beispiel :
    naechsterMonatserster (Datum.plusJahre ⟨1962, 6, 15⟩ 62) = ⟨2024, 7, 1⟩ ∧
    naechsterMonatserster (Datum.plusJahre ⟨1962, 6, 15⟩ 65) = ⟨2027, 7, 1⟩ ∧
    kuerzungsmonate ⟨2024, 7, 1⟩ ⟨2027, 7, 1⟩ = 36 ∧ kuerzung (kuerzungsmonate ⟨2024, 7, 1⟩ ⟨2027, 7, 1⟩) = 1260 := by
  decide

/-! ## Option (§ 49g Abs 3) -/

/-- Das Ausmaß der Bemessungsgrundlage bei einer Option, in Hundertsteln eines Prozents: die Zahl der Monate vor dem
    1. August 1997 mal 0,5 (also mal 50 Hundertstel). -/
def optionsAusmass (monateVorStichtag : Nat) : Nat := 50 * monateVorStichtag

/-- Bei 120 Monaten genau 60%: Die Option schließt stetig an die Regel des § 26 Abs 2 an. -/
theorem option_stetig : optionsAusmass 120 = prozent 120 := by
  decide

/-- Weniger als 120 Monate vor dem Stichtag ergeben weniger als 60%. -/
theorem option_unter_sechzig (m : Nat) (h : m < 120) : optionsAusmass m < 6000 := by
  unfold optionsAusmass
  omega

end AustrianLawLean.BezugeG.Ruhebezug
