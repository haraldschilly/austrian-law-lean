import AustrianLawLean.KtnDRG.Abfertigung

/-!
# Kärntner Dienstrechtsgesetz 1994: Jubiläumszuwendung, einmalige Entschädigung, Urlaubsersatzleistung, Verjährung
(§§ 149, 165, 165a, 170a)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 20000360, Fassung: RIS, geltende Fassung am 2. Jänner 2027. § 149 (LKT40013542), § 165 (LKT40018565, ab 1. Jänner
2024), § 165a (LKT40018566, ab 1. Jänner
2024), § 170a (LKT40015366, ab 1. März 2021). Gelesen sind auch die früheren Fassungen LKT40013558
(§ 165, bis 31. Dezember 2023),
LKT40013559 (§ 165a, bis 31. Dezember 2023; ohne den heutigen Abs 4) und LKT40013571 (§ 170a, bis 28. Februar 2021). Personenkreis: Beamte des Landes Kärnten.

## Geltungsbeginn

§ 170a ist in zwei Fassungen gerechnet: Scheidet der Beamte ab 1. März 2021 aus, gelten nur die Ausschlüsse des Abs 2; davor
gebührte die Leistung nur, soweit er das Unterbleiben des Verbrauchs nicht zu vertreten hatte. § 165 Abs 7 (Kürzung nach § 82)
und § 165a Abs 4 stehen erst seit 1. Jänner 2024 im RIS.

## Quellen

§ 165 Abs 1: „beträgt bei einer Dienstzeit von 28 Jahren 200 % und bei einer Dienstzeit von 43 Jahren 400 % des Monatsbezuges“.
Abs 3: „wenn der Beamte nach einer Dienstzeit von mindestens 38 Jahren aus dem Dienststand ausscheidet und er spätestens am Tag
des Ausscheidens das 60. Lebensjahr vollendet“. Abs 5: „für den Monat Jänner oder Juli auszuzahlen“.

§ 165a Abs 2: „28 Jahren 50 v.H.“, „33 Jahren 100 v.H.“, „38 Jahren 200 v.H.“.

§ 170a Abs 3: „jenen Teil des Vierfachen der Wochendienstzeit, die dem durchschnittlichen Beschäftigungsausmaß im jeweiligen
Kalenderjahr entspricht“. Abs 5 Z 2: „die aliquoten Sonderzahlungen (ein Sechstel des Betrags nach Z 1)“. Abs 6: „durch die Zahl
173,2 zu ermitteln“.

§ 149 Abs 1: „wenn er nicht innerhalb von drei Jahren geltend gemacht wird, nachdem die anspruchsbegründende Leistung erbracht
worden oder der anspruchsbegründende Aufwand entstanden ist“. Abs 3: „Was trotz Verjährung geleistet worden ist, kann nicht
zurückgefordert werden.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "DienstrechtsG Krnt 1994 §149" --gericht Vwgh --text` (3 Rechtssätze, VwGH
2008/12/0158), `§165` (5 Rechtssätze, VwGH Ro 2016/12/0019 und 0029, zu Vordienstzeiten und Vorrückungsstichtag), `§170a`: 0
Treffer. VwGH 2008/12/0158 hält fest, dass für die Verjährung § 149 Abs 1 und nicht die ABGB-Fristen für Schadenersatz gelten.

## Spannungen

### Urlaubsersatzleistung beim vorzeitigen Ruhestand durch Erklärung vor März 2021
**Art:** Unionsrecht

**Wortlaut:** § 170a Abs 2 in der Fassung bis 28. Februar 2021 (LKT40013571): „Der Beamte hat das Unterbleiben des Verbrauchs
insbesondere dann zu vertreten, wenn er den Verbrauch durch“ … „Versetzung in den Ruhestand vor Erreichen des gesetzlichen
Pensionsalters durch Antrag oder Erklärung“ … „unmöglich gemacht hat“.

**Rechtsprechung:** VwGH Ra 2021/12/0040, 20. Dezember 2022, zum Tiroler Recht (ECLI:AT:VWGH:2022:RA2021120040.L01): »Allein der
Umstand, dass der Beamte durch Erklärung vorzeitig in den Ruhestand trat, führt nicht dazu, dass er keinen Anspruch auf
Urlaubsersatzleistung hätte (vgl. EuGH 20. Juli 2016, C-341/15, Maschek).«

**Modell:** `demGrundeNach` gibt `offen` (Übertragung auf Kärnten ist **Anwendung**); der Wortlaut allein ergäbe `nein`.

### Urlaubsersatzleistung bei Entlassung und Amtsverlust
**Art:** Unionsrecht

**Wortlaut:** § 170a Abs 2 Z 2: „wenn das Dienstverhältnis nach § 20 Abs. 1 Z 3 oder 4 aufgelöst wurde“ gebührt die Leistung nicht.

**Rechtsprechung:** EuGH 25. November 2021, C-233/20 (job-medium), ECLI:EU:C:2021:960: Das Unionsrecht steht dem Verlust der
Ersatzleistung für das laufende letzte Arbeitsjahr beim vorzeitigen Austritt ohne wichtigen Grund entgegen. Die Übertragung auf
Entlassung und Amtsverlust ist **Analogie**.

**Modell:** `demGrundeNach` gibt dort `offen`.

## Lesarten

* **‚Kann‘.** Die Jubiläumszuwendung (§ 165) und die einmalige Entschädigung (§ 165a) ‚können‘ gewährt werden; `ja` heißt nur,
  dass die Voraussetzungen erfüllt sind.
* **Abs 3 nach 43 Jahren.** Wer 43 Jahre erreicht hat, fällt schon unter Abs 1; ob Abs 3 daneben noch etwas gewährt, ist offen.
* **Verschiebung** eines Fristendes, das auf einen freien Tag fällt, ist offen; Hemmung und Unterbrechung sind eine Wertung.

## Nicht modelliert

§ 165 Abs 2 Z 1 bis 6 nur als Monate je Gruppe (Anrechnung von Vordienstzeiten nach § 145), Abs 4 (‚kann‘ an die Hinterbliebenen)
nur als Eingabe; § 149 Abs 4 (ABGB-Regeln zur Hemmung) nur als Wertung; Sonderregeln für die Verjährung einzelner Ansprüche, etwa Art VIII Abs 5 LGBl. Nr. 81/2021 (bei nachgerechneten Vordienstzeiten
zählt die Zeit ab 8. Mai 2019 nicht mit; `verjaehrt` kann dort zu Unrecht `ja` sagen).
-/

-- Modultabelle: §§ 149, 165, 165a, 170a K-DRG 1994 (Jubiläumszuwendung, Urlaubsersatzleistung, Verjährung) | `offeneStunden_nie_negativ`

set_option autoImplicit false

namespace AustrianLawLean.KtnDRG.Jubilaeum

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnDRG.Ruhestand (monatsIndex)

/-- **§ 165 Abs 2 und 2b:** Dienstzeit in Monaten: eigene Zeit und die Zeit bei einer anderen Gebietskörperschaft, die aber nicht
    zählt, wenn dort ein Anspruch auf eine vergleichbare Jubiläumszuwendung entstanden ist oder entstehen wird.
    @key 20000360/p165/abs2
    @key 20000360/p165/abs2b
    @nicht-modelliert 20000360/p165/abs2a: entfallen. -/
def dienstzeit (eigene andere : Nat) (dortAnspruch : Bool) : Nat := eigene + (if dortAnspruch then 0 else andere)

/-- **§ 165 Abs 1:** Prozentsatz beim Dienstjubiläum: bei 28 Jahren 200, bei 43 Jahren 400; sonst keines.
    @key 20000360/p165/abs1 -/
def prozentJubilaeum (monate : Nat) : Option Nat :=
  if monate = 336 then some 200 else if monate = 516 then some 400 else none

/-- **§ 165 Abs 1 und 1a:** Betrag in Cent: Prozentsatz vom Monatsbezug, beim Teilzeitbeschäftigten im Verhältnis
    `zaehler/nenner` des durchschnittlichen Ausmaßes seit 1. Jänner 2004. Das Gesetz ordnet keine Rundung an: geht die Rechnung
    nicht auf, `none`.
    @key 20000360/p165/abs1a -/
def betrag (monatsbezug prozent zaehler nenner : Nat) : Option Nat :=
  let x := monatsbezug * prozent * zaehler
  if nenner = 0 ∨ x % (100 * nenner) ≠ 0 then none else some (x / (100 * nenner))

/-- **§ 165 Abs 3:** Zuwendung im Ausmaß von 400 % beim Ausscheiden aus dem Dienststand: mindestens 38 Jahre Dienstzeit und
    Vollendung des 60. Lebensjahres spätestens am Tag des Ausscheidens.
    @key 20000360/p165/abs3
    @nicht-modelliert 20000360/p165/abs4: Befugnis, die Zuwendung an versorgungsberechtigte Hinterbliebene auszuzahlen; ohne Zahl oder Frist. -/
def beimAusscheidenVoraussetzungen (monate : Nat) (geburt stichtag : Datum) : Wertung :=
  let ausscheiden := stichtag
  let sechzig : Wertung := Vollendung.einig (fun l => (Vollendung.tag l geburt 60).le ausscheiden)
  if stichtag.lt ⟨2020, 1, 1⟩ then .offen
  else if 516 ≤ monate then .offen
  else (Wertung.ofBool (decide (456 ≤ monate))).und sechzig

/-- Der erste Jänner oder Juli nach dem Monat `m` (Monatsindex). -/
def naechsterJaennerOderJuli (m : Nat) : Nat := (m / 6 + 1) * 6

/-- **§ 165 Abs 5 und 6:** Auszahlungsmonat: der nächste Jänner oder Juli nach dem Monat des Jubiläums (oder des Ausscheidens nach
    Abs 3), bei Karenzurlaub oder Außerdienststellung (Karenz und Hospizfreistellung ebenso: Lesart) nach deren Ende; spätestens mit dem Ausscheiden aus dem
    Dienstverhältnis.
    @key 20000360/p165/abs5
    @key 20000360/p165/abs6 -/
def auszahlungsMonat (anlass : Nat) (endeFreistellung austritt : Option Nat) : Nat :=
  let regel := naechsterJaennerOderJuli (max anlass (endeFreistellung.getD anlass))
  match austritt with
  | none => regel
  | some a => min regel a

/-- **§ 165 Abs 7 und § 165a Abs 4:** Bei Kürzung nach § 82 zählt der ungekürzte Bezug (ab 2024 im RIS).
    @key 20000360/p165/abs7
    @key 20000360/p165a/abs4 -/
def bezugOhneKuerzung (anlass : Datum) (gekuerzt ungekuerzt : Nat) : Option Nat :=
  if Datum.le ⟨2024, 1, 1⟩ anlass then some ungekuerzt else if gekuerzt = ungekuerzt then some ungekuerzt else none

/-- **§ 165a Abs 2:** Prozentsatz der einmaligen Entschädigung bei Versetzung in den Ruhestand: ab 28 Jahren 50, ab 33 Jahren
    100, ab 38 Jahren 200; darunter keiner.
    @key 20000360/p165a/abs2 -/
def prozentEntschaedigung (monate : Nat) : Option Nat :=
  if 456 ≤ monate then some 200 else if 396 ≤ monate then some 100 else if 336 ≤ monate then some 50 else none

/-- **§ 165a Abs 1 und 3:** Voraussetzungen: Ausscheiden durch Versetzung in den Ruhestand (oder Tod) und Leistungen, die es
    geboten erscheinen lassen. Ein `ja` heißt nur, dass sie erfüllt sind.
    @key 20000360/p165a/abs1
    @key 20000360/p165a/abs3 -/
def entschaedigungMoeglich (stichtag : Datum) (versetzungInRuhestandOderTod : Bool) (geboten : Wertung) (monate : Nat) : Wertung :=
  if stichtag.lt ⟨2020, 1, 1⟩ then .offen
  else (Wertung.ofBool (versetzungInRuhestandOderTod && (prozentEntschaedigung monate).isSome)).und geboten

/-! ## § 170a Urlaubsersatzleistung -/

/-- Art der Beendigung, soweit sie § 170a berührt. -/
inductive Beendigungsart where
  | austritt
  | entlassung
  | amtsverlust
  /-- Versetzung in den Ruhestand vor dem gesetzlichen Pensionsalter auf Antrag oder Erklärung. -/
  | vorzeitigAufAntrag
  | tod
  | sonst
  deriving DecidableEq, Repr

/-- **§ 170a Abs 1, 2 und 7:** Gebührt die Leistung dem Grunde nach? Nicht bei unmittelbarer Übernahme in ein anderes
    Dienstverhältnis zum Land. Ab 1. März 2021: nach dem Wortlaut kein Anspruch bei Entlassung und Amtsverlust (§ 20 Abs 1 Z 3
    und 4); wegen des Unionsrechts (siehe Spannungen) antwortet das Modell dort `offen`. Davor gebührte die Leistung nur, soweit
    der Beamte das Unterbleiben nicht zu vertreten hatte (`sonstZuVertreten` für Gründe, die Abs 2 nicht nennt; die Aufzählung ist
    nicht abschließend; Austritt und Entlassung bleiben dort `offen`). Die alte Fassung kennt keine Regel für Erben, das
    Modell antwortet bei Tod dennoch nach der Grundregel (Lesart). War der Verbrauch durch Krankheit, Unfall oder Gebrechen ausgeschlossen, ist er nicht zu vertreten.
    @key 20000360/p170a/abs1
    @key 20000360/p170a/abs2
    @key 20000360/p170a/abs7 -/
def demGrundeNach (am : Datum) (art : Beendigungsart) (direktUebernommen durchKrankheitUnmoeglich : Bool)
    (sonstZuVertreten : Wertung) : Wertung :=
  if direktUebernommen then .nein
  else if Datum.le ⟨2021, 3, 1⟩ am then
    (match art with
      | .entlassung | .amtsverlust => .offen
      | _ => .ja)
  else if durchKrankheitUnmoeglich then .ja
  else match art with
    | .austritt | .entlassung | .amtsverlust => .offen
    | .vorzeitigAufAntrag => .offen
    | .tod | .sonst => sonstZuVertreten.nicht

/-- **§ 170a Abs 2 Z 1:** Stunden, die trotz rechtzeitigem Hinwirken nicht verbraucht wurden, fallen weg, außer der Verbrauch war
    durch Krankheit, Unfall oder Gebrechen unmöglich (Fassung ab 1. März 2021). -/
def nachHinwirken (rest hingewirkt : Nat) (durchKrankheitUnmoeglich : Bool) : Nat :=
  if durchKrankheitUnmoeglich then rest else rest - hingewirkt

/-- **§ 170a Abs 3:** Ersatzleistungsfähiges Ausmaß eines Kalenderjahres in Stunden: das Vierfache der Wochendienstzeit nach dem
    durchschnittlichen Beschäftigungsausmaß, im laufenden Jahr im Verhältnis der Dienstzeit zum Jahr (`tage` von `jahrestage`).
    @key 20000360/p170a/abs3 -/
def ausmass (wochenstunden ausmass : Rat) (tage jahrestage : Nat) : Rat :=
  4 * wochenstunden * ausmass * (tage : Rat) / (jahrestage : Rat)

/-- **§ 170a Abs 4:** Das Ausmaß abzüglich des tatsächlich verbrauchten Urlaubs, nicht unter null.
    @key 20000360/p170a/abs4 -/
def offeneStunden (ersatzfaehig verbraucht : Rat) : Rat :=
  if ersatzfaehig < verbraucht then 0 else ersatzfaehig - verbraucht

/-- **§ 170a Abs 5:** Bemessungsgrundlage in Cent: Monatsbezug, ein Sechstel davon als aliquote Sonderzahlung, pauschalierte
    Nebengebühren und eine Ausgleichszulage nach § 166b.
    @key 20000360/p170a/abs5 -/
def bemessungsgrundlage (monatsbezug nebengebuehren ausgleichszulage : Rat) : Rat :=
  monatsbezug + monatsbezug / 6 + nebengebuehren + ausgleichszulage

/-- **§ 170a Abs 6:** Ersatz je Urlaubsstunde ist die Grundlage geteilt durch 173,2; der Betrag in Cent ungerundet, weil das Gesetz
    keine Rundung anordnet.
    @key 20000360/p170a/abs6 -/
def ersatz (grundlage stunden : Rat) : Rat := stunden * grundlage * 10 / 1732

/-! ## § 149 Verjährung -/

/-- **§ 149 Abs 1, 2 und 4:** Ist ein Anspruch (oder Rückforderungsanspruch) verjährt, wenn er am Tag `am` geltend gemacht wird?
    Drei Jahre ab Leistung oder Aufwand (Abs 1) bzw. Entrichtung (Abs 2). Nach dem Ende ist `ja` nur, wenn Hemmung und
    Unterbrechung ausgeschlossen sind und die Frist nicht in das Frühjahr 2020 reicht.
    @key 20000360/p149/abs1
    @key 20000360/p149/abs2
    @key 20000360/p149/abs4
    @nicht-modelliert 20000360/p149/abs3: Was trotz Verjährung geleistet wurde, ist nicht rückforderbar; ohne Bedingung und Zahl. -/
def verjaehrt (beginn am : Datum) (gehemmtOderUnterbrochen : Wertung) : Wertung :=
  AustrianLawLean.KtnDRG.Abfertigung.rueckerstattungVerjaehrt beginn am gehemmtOderUnterbrochen

/-! ## Beispiele und Sätze -/

/-- Die offenen Stunden sind nie negativ. -/
theorem offeneStunden_nie_negativ (a v : Rat) : 0 ≤ offeneStunden a v := by
  unfold offeneStunden
  split
  · exact Rat.le_refl
  · rename_i h
    exact (Rat.le_iff_sub_nonneg v a).mp (Rat.not_lt.mp h)

example : (0 : Rat) ≤ offeneStunden 160 200 := offeneStunden_nie_negativ 160 200

example : prozentJubilaeum 336 = some 200 ∧ prozentJubilaeum 516 = some 400 ∧ prozentJubilaeum 335 = none
    ∧ prozentJubilaeum 400 = none ∧ betrag 400000 200 1 1 = some 800000 ∧ betrag 400000 200 3 4 = some 600000
    ∧ betrag 100 200 1 3 = none ∧ betrag 400000 400 1 0 = none ∧ dienstzeit 300 60 false = 360
    ∧ dienstzeit 300 60 true = 300 := by decide

/-- Abs 3: 38 Jahre und 60 spätestens am Ausscheidenstag. -/
example : beimAusscheidenVoraussetzungen 456 ⟨1970, 6, 10⟩ ⟨2030, 6, 10⟩ = .ja
    ∧ beimAusscheidenVoraussetzungen 455 ⟨1970, 6, 10⟩ ⟨2030, 6, 10⟩ = .nein
    ∧ beimAusscheidenVoraussetzungen 456 ⟨1970, 6, 10⟩ ⟨2030, 6, 8⟩ = .nein
    ∧ beimAusscheidenVoraussetzungen 456 ⟨1970, 6, 10⟩ ⟨2030, 6, 9⟩ = .offen
    ∧ beimAusscheidenVoraussetzungen 516 ⟨1960, 6, 10⟩ ⟨2030, 6, 10⟩ = .offen := by decide +kernel

/-- Jubiläum im März 2030 wird im Juli, im Juli erst im Jänner 2031 ausgezahlt; ein Austritt im Mai zieht vor. -/
example : auszahlungsMonat (2030 * 12 + 2) none none = 2030 * 12 + 6
    ∧ auszahlungsMonat (2030 * 12 + 6) none none = 2031 * 12
    ∧ auszahlungsMonat (2030 * 12) none none = 2030 * 12 + 6
    ∧ auszahlungsMonat (2030 * 12 + 2) (some (2031 * 12 + 1)) none = 2031 * 12 + 6
    ∧ auszahlungsMonat (2030 * 12 + 8) (some (2030 * 12 + 2)) none = 2031 * 12
    ∧ auszahlungsMonat (2030 * 12 + 2) none (some (2030 * 12 + 4)) = 2030 * 12 + 4 := by decide

example : bezugOhneKuerzung ⟨2024, 1, 1⟩ 300000 400000 = some 400000
    ∧ bezugOhneKuerzung ⟨2023, 12, 31⟩ 300000 400000 = none := by decide

example : prozentEntschaedigung 335 = none ∧ prozentEntschaedigung 336 = some 50 ∧ prozentEntschaedigung 396 = some 100
    ∧ prozentEntschaedigung 455 = some 100 ∧ prozentEntschaedigung 456 = some 200
    ∧ entschaedigungMoeglich ⟨2027, 1, 31⟩ true .ja 336 = .ja ∧ entschaedigungMoeglich ⟨2027, 1, 31⟩ true .offen 336 = .offen
    ∧ entschaedigungMoeglich ⟨2027, 1, 31⟩ true .ja 335 = .nein ∧ entschaedigungMoeglich ⟨2027, 1, 31⟩ false .ja 500 = .nein
    ∧ entschaedigungMoeglich ⟨2019, 12, 31⟩ true .ja 336 = .offen := by decide

example : demGrundeNach ⟨2027, 1, 1⟩ .austritt false false .offen = .ja ∧ demGrundeNach ⟨2027, 1, 1⟩ .entlassung false false .offen = .offen
    ∧ demGrundeNach ⟨2027, 1, 1⟩ .sonst true false .nein = .nein
    ∧ demGrundeNach ⟨2021, 2, 28⟩ .vorzeitigAufAntrag false false .nein = .offen
    ∧ demGrundeNach ⟨2021, 2, 28⟩ .austritt false true .nein = .ja
    ∧ demGrundeNach ⟨2021, 2, 28⟩ .sonst false false .offen = .offen ∧ demGrundeNach ⟨2021, 2, 28⟩ .sonst false false .nein = .ja
    ∧ demGrundeNach ⟨2021, 3, 1⟩ .austritt false false .offen = .ja ∧ demGrundeNach ⟨2027, 1, 1⟩ .tod false false .offen = .ja := by
  decide

example : nachHinwirken 40 24 false = 16 ∧ nachHinwirken 40 24 true = 40 ∧ nachHinwirken 8 24 false = 0 := by decide

/-- 40-Stunden-Woche: Ausmaß, offene Stunden, Bemessungsgrundlage und Ersatz je Stunde an Zahlen. -/
example : ausmass 40 1 365 365 = 160 ∧ ausmass 40 (1 / 2) 365 365 = 80 ∧ offeneStunden 160 40 = 120
    ∧ offeneStunden 40 160 = 0 ∧ bemessungsgrundlage 300000 0 0 = 350000 ∧ ersatz 346400 1 = 2000
    ∧ ersatz 350000 120 = 105000000 / 433 := by decide +kernel

example : verjaehrt ⟨2027, 2, 10⟩ ⟨2030, 2, 10⟩ .nein = .nein ∧ verjaehrt ⟨2027, 2, 10⟩ ⟨2030, 2, 12⟩ .nein = .ja
    ∧ verjaehrt ⟨2027, 2, 9⟩ ⟨2030, 2, 11⟩ .nein = .offen
    ∧ verjaehrt ⟨2027, 2, 10⟩ ⟨2030, 2, 12⟩ .offen = .offen := by decide +kernel

end AustrianLawLean.KtnDRG.Jubilaeum
