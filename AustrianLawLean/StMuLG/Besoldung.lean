import AustrianLawLean.StMuLG.Dienstrecht

/-!
# Steiermark: Steiermärkisches Musiklehrergesetz (20000210): Zulagen der Leiter und Übergang

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer `20000210`, geltende Fassung am 2. Jänner 2027. § 7 in der Fassung `LST40003179` (seit 1. 1. 2002),
§ 10 Abs 3 in der Fassung `LST40003182` (seit 16. 5. 1998). Die Beträge (Bildungszulage) stehen im Gesetz als Eurobeträge; ob sie
seither angepasst wurden, ist nicht geprüft (offen).

## Geltungsbeginn

Das Gesetz gilt seit 1. 9. 1991 (§ 12 Abs 1). Für § 7 Abs 2 und § 10 Abs 3 nennen die Inkrafttretensbestimmungen des § 12 keine
Änderung (Abs 2: nur § 10 Abs 1 und § 12; Abs 3: nur § 7 Abs 1); die früheren Fassungen dieser Paragraphen sind nicht gelesen.

## Inhalt

* § 7 Abs 2 (mit § 10 Abs 3): Leiterdienstzulage, gestaffelt nach der Gesamtwochenstundenzahl der Musikschule. Die Staffel ist als Promille
  (208, 415, 623) abgebildet, nicht als Betrag: der Gehaltsbetrag (Dienstklasse V, Gehaltsstufe 2) ist eine Eingabe,
  und der Text nennt keine Rundung.
* § 10 Abs 3: Übergang für Leiter, die bei Inkrafttreten (1. 9. 1991) im Dienst einer Gemeinde standen. Ab 151
  Gesamtwochenstunden eine pauschale Zulage anstelle der Leiterdienstzulage.
* § 7 Abs 1: Bildungszulage von 7,27 Euro monatlich, als Cent-Betrag.

## Befund zu § 10 Abs 3

Der Text nennt die Stufe „von 351 bis 450 Stunden 20,8 %“ und daneben „ab 450 Stunden 25,9 %“. Bei genau 450 Stunden passen
beide Stufen. Das Modell gibt dort `.doppelt` aus und rechnet nicht weiter. Das ist ein mutmaßlicher Fehler im geltenden
Text (Zahlen, die sich überlappen), kein Auslegungsproblem; Kandidat für `site/fehler/` (AGENTS 8a), nach Prüfung der älteren Fassung.

## Nicht modelliert

* § 7 Abs 1, erster Spiegelstrich (Mehrleistungszulage): verweist auf die Mehrleistungszulage der Landesbediensteten; nicht gelesen.
* § 7 Abs 1, zweiter Spiegelstrich (Haushaltszulage nach § 4 des Gehaltsgesetzes 1956): Verweis, nicht gelesen.
* Verordnung 20001287 (Festsetzung der Dienstzulage für Lehrende in Ausbildungsklassen am Johann-Joseph-Fux-Konservatorium): anderer Dienstgeber, nicht gelesen; keine Wirkung auf die Musikschulen der Gemeinden (§ 1).
* § 7 Abs 3 (Biennien-Vorrücken bei künstlerischem Magisterium): Ermessen („kann“), nicht als Rechnung gefasst.
* § 7 Abs 4 (Verordnungsermächtigung für Gehaltsansätze): keine Rechtsfolge im Einzelfall.
-/

namespace StMuLG

/-- § 7 Abs 1 (Bildungszulage): 7,27 Euro monatlich, in Cent. Wertangabe im Gesetz; ob der Betrag angepasst wurde, ist offen. -/
def bildungszulageCentMonat : Nat := 727

/-- Die Staffel des § 7 Abs 2 in Promille des Gehalts eines Bediensteten der Dienstklasse V, Gehaltsstufe 2. -/
def staffelPromille (gesamtWochenstunden : Nat) : Nat :=
  if gesamtWochenstunden ≤ 200 then 208
  else if gesamtWochenstunden ≤ 300 then 415
  else 623

/-- Die Leiterdienstzulage einer Leitung. -/
inductive Leiterzulage where
  /-- Zulage nach § 7 Abs 2 in Promille. -/
  | promille (n : Nat)
  /-- An ihre Stelle tritt die pauschalierte Überstundenvergütung des § 10 Abs 3 (`uebergangsPauschale`). -/
  | ersetzt
  deriving DecidableEq, Repr

/-- § 7 Abs 2 mit § 10 Abs 3: bis 200 Gesamtwochenstunden 20,8 %, von 201 bis 300 41,5 %, ab 301 62,3 %. Der Unterricht des
    Leiters zählt nicht mit; gezählt wird in ganzen Stunden. Stand die Leitung bei Inkrafttreten (1. 9. 1991) in einem
    Dienstverhältnis zu einer Gemeinde, tritt ab 151 Stunden „Anstelle einer Leiterdienstzulage“ die Pauschale des § 10 Abs 3. -/
def leiterdienstzulage (imDienstBeiInkrafttreten : Bool) (gesamtWochenstunden : Nat) : Leiterzulage :=
  if imDienstBeiInkrafttreten && 151 ≤ gesamtWochenstunden then .ersetzt
  else .promille (staffelPromille gesamtWochenstunden)

/-- Ergebnis des Übergangs nach § 10 Abs 3. -/
inductive Uebergang where
  /-- Die Pauschale in Promille (104, 156, 208 oder 259). -/
  | promille (n : Nat)
  /-- Unter 151 Gesamtwochenstunden gilt § 10 Abs 3 nicht (die Regel des § 7 Abs 2 gilt). -/
  | nichtEinschlaegig
  /-- Bei genau 450 Stunden passen zwei Stufen des Textes (351 bis 450 und ab 450): nicht entscheidbar aus dem Wortlaut. -/
  | doppelt
  deriving DecidableEq, Repr

/-- § 10 Abs 3 (Übergang, Leiter im Dienst am 1. 9. 1991; „unbeschadet ihrer bisherigen Leiterzulage“): ab 151 Gesamtwochenstunden:
    Dass die Person bei Inkrafttreten im Dienst stand, ist hier eine Annahme und keine Eingabe; die Funktion gilt nur für solche Leiter.
    Unter 151 Stunden sagt der Text nicht ausdrücklich, dass § 7 Abs 2 gilt: `nichtEinschlaegig` ist eine Lesart.
    151 bis 250 10,4 % (104), 251 bis 350 15,6 % (156), 351 bis 450 20,8 % (208), ab 450 25,9 % (259).
    Die Pauschale ersetzt die Leiterdienstzulage nach § 7 Abs 2 („Anstelle einer Leiterdienstzulage …“). -/
def uebergangsPauschale (gesamtWochenstunden : Nat) : Uebergang :=
  if gesamtWochenstunden ≤ 150 then .nichtEinschlaegig
  else if gesamtWochenstunden ≤ 250 then .promille 104
  else if gesamtWochenstunden ≤ 350 then .promille 156
  else if gesamtWochenstunden < 450 then .promille 208
  else if gesamtWochenstunden = 450 then .doppelt
  else .promille 259

/-! ### Sätze -/

/-- Die Staffel des § 7 Abs 2 sinkt nie, wenn die Gesamtwochenstundenzahl steigt (Stufen: 208, 415, 623). -/
theorem staffel_sinkt_nie (a b : Nat) (h : a ≤ b) :
    staffelPromille a ≤ staffelPromille b := by
  unfold staffelPromille
  split <;> (repeat' split) <;> omega

/-- Beispiel an den Grenzen der Pauschale; bei 450 passen zwei Stufen. -/
example : uebergangsPauschale 151 = .promille 104 ∧ uebergangsPauschale 250 = .promille 104 ∧
    uebergangsPauschale 251 = .promille 156 ∧ uebergangsPauschale 350 = .promille 156 ∧
    uebergangsPauschale 351 = .promille 208 ∧ uebergangsPauschale 449 = .promille 208 := by decide

/-- Beispiel: Bei genau 450 Stunden gibt das Modell `doppelt` aus, nicht 208 oder 259. -/
example : uebergangsPauschale 450 = .doppelt := by decide

/-- Beispiel: Ab 451 Stunden gilt der höchste Satz. -/
example : uebergangsPauschale 451 = .promille 259 := by decide

/-- Beispiel: Unter 151 Stunden greift der Übergang nicht, daher `nichtEinschlaegig` und nicht „0 Prozent“. -/
example : uebergangsPauschale 150 = .nichtEinschlaegig := by decide

/-- Beispiel: Die Staffel an den Grenzen 200 (208) und 201 (415), 300 (415) und 301 (623). -/
example : staffelPromille 200 = 208 ∧ staffelPromille 201 = 415 ∧ staffelPromille 300 = 415 ∧ staffelPromille 301 = 623 := by decide

/-- Beispiele: Eine Leitung, die 1991 schon im Dienst war, bekommt bei 200 Stunden keine Zulage nach § 7 Abs 2, bei 150 schon. -/
example : leiterdienstzulage true 200 = .ersetzt ∧ leiterdienstzulage true 150 = .promille 208 ∧
    leiterdienstzulage false 200 = .promille 208 := by decide

/-- Beispiel zum allgemeinen Satz. -/
example : staffelPromille 200 ≤ staffelPromille 301 := staffel_sinkt_nie 200 301 (by decide)

/-- Beispiel: Die Bildungszulage ist 7,27 Euro monatlich, also 727 Cent. -/
example : bildungszulageCentMonat = 727 := by decide

end StMuLG
