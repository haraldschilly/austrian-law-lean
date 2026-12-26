/-!
# Besondere Schulbeihilfe für Berufstätige im Prüfungsstadium (§ 10 SchBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, Schülerbeihilfengesetz 1983 (Gesetzesnummer `10009531`),
Art. II § 10 (`NOR40247491`). Beträge ab 1. September 2026: Schülerbeihilfen-Valorisierungsverordnung 2026,
BGBl. II Nr. 305/2026, Art. 1 Z 3 bis 5 (`NOR40281165`).

Zitate:
* **§ 10 Abs 1 SchBG:** „Besondere Schulbeihilfe gebührt Studierenden an höheren Schulen (einschließlich deren
  Sonderformen) für Berufstätige, die sich zum Zweck der Vorbereitung auf die abschließende Prüfung gegen Entfall
  der Bezüge beurlauben lassen oder jede Berufstätigkeit nachweislich einstellen, sofern sie sich durch eine
  zumindest einjährige Berufstätigkeit selbst erhalten haben.“
* **§ 10 Abs 1a und 1b SchBG:** „Die besondere Schulbeihilfe beträgt 962 Euro (Anm. 1) monatlich. Sie erhöht sich
  bei verheirateten oder in eingetragener Partnerschaft lebenden Schülern, wenn der Ehepartner oder eingetragene
  Partner keine Einkünfte im Sinne dieses Bundesgesetzes bezieht, um 450 Euro (Anm. 2) , ferner für jedes Kind,
  für das der Schüler auf Grund einer gesetzlichen Verpflichtung Unterhalt leistet, um 170 Euro (Anm. 3) . (1b)
  Die besondere Schulbeihilfe gebührt für sechs Monate, während derer keine Berufstätigkeit ausgeübt wird.“
* **§ 10 Abs 4 bis 6 SchBG:** „Auf die nach Abs. 1 bis 1b zustehende besondere Schulbeihilfe ist ein für den
  gleichen Monat allenfalls zustehender Anspruch auf Schulbeihilfe gemäß § 9 anzurechnen. (5) Erhält der Schüler
  eine Leistung auf Grund des Arbeitsmarktförderungsgesetzes oder des Arbeitslosenversicherungsgesetzes 1977, so
  vermindert sich die besondere Schulbeihilfe um jenen Betrag, der sich durch den Abzug der Hälfte der nach Abs. 1
  bis 1b zustehenden besonderen Schulbeihilfe von den Leistungen auf Grund des Arbeitsmarktförderungsgesetzes oder
  des Arbeitslosenversicherungsgesetzes 1977 für den selben Zeitraum ergibt. (6) Erhält der Schüler
  Waisenpension, so vermindert sich die besondere Schulbeihilfe um die Höhe der Waisenpension, die für denselben
  Zeitraum bezogen wird.“
* **Schülerbeihilfen-Valorisierungsverordnung 2026, Art. 1 Z 3 bis 5:** „3. im § 10 Abs. 1a statt 1 168,00 Euro
  mit 1 200,00 Euro 4. im § 10 Abs. 1a statt 546,00 Euro mit 561,00 Euro 5. im § 10 Abs. 1a statt 206,00 Euro mit
  212,00 Euro“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Höchstgerichte: keine gefunden. Abfrage `ris.py judikatur "SchBeihG 1983 §10" --gericht Vwgh`: 0 Treffer.
* **BVwG 4. 9. 2023, W227 2246370-1** (ECLI:AT:BVWG:2023:W227.2246370.1.00, Verwaltungsgericht, einziger Treffer
  von `"SchBeihG 1983 §10" --gericht Bvwg`): „Für die besondere Schulbeihilfe kommen Berufstätige in Betracht, die
  eine höhere Schule für Berufstätige im Sinne des § 73 Abs. 1 lit. c SchOrgG besuchen“; ein Tageskolleg für
  Erwachsene war keine solche Schule. Im Modell ist das die Eingabe hoehereSchuleFuerBerufstaetige. Zur Kürzung
  nach Abs 5 sagt die Entscheidung nichts.

## Befunde

* **Arbeitslosengeld bis zur Hälfte bleibt unberührt, darüber wird es voll abgezogen
  (`ams_bis_zur_haelfte`, `ams_ueber_der_haelfte`, `gesamt_formel`):** Für jede besondere Schulbeihilfe `s` (in
  geraden Cent) und jede AMS-Leistung `a` gilt: Zusammen bekommt der Schüler `max a (min (s + a) (3/2 · s))`. Bis
  zur Hälfte von `s` kommt die AMS-Leistung voll dazu, darüber bleibt das Gesamte beim Eineinhalbfachen stehen,
  bis die AMS-Leistung allein mehr ist.
* **Nie schlechter als ohne Beihilfe (`nie_weniger_als_ams`):** Die Kürzung nimmt nie mehr als die Beihilfe.
* **Betrag 2026/27 (`monatsbetrag_beispiel`):** verheiratet, Partner ohne Einkünfte, zwei Kinder: 1 200 + 561 +
  2 × 212 = 2 185 Euro monatlich, sechs Monate.
* **Betrag 2025/26 (`monatsbetrag_bestandteile`, `betraege_nach_verordnung`):** mit den Beträgen der Verordnung 2025
  1 168 + 546 + 2 × 206 = 2 126 Euro monatlich; die Verordnung 2026 wirkt nicht zurück.

**Annahmen (Lesarten):** (1) Die Kürzungen nach Abs 4, 5 und 6 werden in dieser Reihenfolge abgezogen: erst
Abs 5 (er rechnet mit der „nach Abs. 1 bis 1b zustehenden“ Beihilfe, also vor jeder Kürzung), dann Abs 6, dann
Abs 4. Nach unten wird bei 0 abgeschnitten. (2) Beträge monatlich in Cent.

## Nicht modelliert

Berechnung nach Wochen (Abs 2), Teilbeträge bei der Reifeprüfung in Teilen (Abs 3), Auszahlung (§ 18 Abs 4), was
„Einkünfte im Sinne dieses Bundesgesetzes“ sind (§§ 4 bis 6 und 23a, siehe `SchBG/Einkommen.lean`; hier nicht
angeschlossen). § 1a (Anspruchsberechtigte) ist in
`SchBG/Anspruch.lean` modelliert, hier nicht angeschlossen; ob § 2 (Bedürftigkeit, Altersgrenze) mit
„Schulbeihilfen“ auch die besondere Schulbeihilfe meint, ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 SchBG (besondere Schulbeihilfe für Berufstätige) | `gesamt_formel`, `ams_ueber_der_haelfte`, `nie_weniger_als_ams`, `monatsbetrag_bestandteile`

namespace AustrianLawLean.SchBG.Besondere

/-- § 10 Abs 1a: Beträge in Euro (monatlich). -/
structure Betraege where
  grund : Nat
  ehepartner : Nat
  kind : Nat
  deriving Repr

/-- Text des Gesetzes (vor der Valorisierung). -/
def betraegeGesetz : Betraege := ⟨962, 450, 170⟩

/-- Ab 1. September 2025 („statt“-Beträge der Verordnung 2026). -/
def betraege2025 : Betraege := ⟨1168, 546, 206⟩

/-- Ab 1. September 2026 (Verordnung BGBl. II Nr. 305/2026, Art. 1 Z 3 bis 5). -/
def betraege2026 : Betraege := ⟨1200, 561, 212⟩

/-- **Die Beträge gegen den Text (ausgewiesen: Abschrift):** Grundbetrag, Ehepartner und Kind stehen so im Gesetzestext
    (962, 450, 170 Euro), in der Verordnung 2025, Art. 1 Z 3 bis 5 („mit“ 1 168, 546, 206 Euro, abgefragt am 13. 12. 2026,
    `NOR40271518`) und in der Verordnung 2026, Art. 1 Z 3 bis 5 (1 200, 561, 212 Euro). -/
theorem betraege_nach_verordnung :
    (betraegeGesetz.grund, betraegeGesetz.ehepartner, betraegeGesetz.kind) = (962, 450, 170) ∧
    (betraege2025.grund, betraege2025.ehepartner, betraege2025.kind) = (1168, 546, 206) ∧
    (betraege2026.grund, betraege2026.ehepartner, betraege2026.kind) = (1200, 561, 212) := by decide

/-- § 10 Abs 1 (Tatsachen): höhere Schule für Berufstätige, Beurlaubung ohne Bezüge oder Einstellung jeder
    Berufstätigkeit zur Vorbereitung auf die abschließende Prüfung, mindestens ein Jahr Selbsterhalt durch
    Berufstätigkeit. `true` heißt nur: die Voraussetzungen des Abs 1 sind erfüllt; § 1a (wer anspruchsberechtigt
    ist) prüft diese Funktion nicht (siehe `Anspruch.anspruchsberechtigt`). -/
def voraussetzungenAbs1 (hoehereSchuleFuerBerufstaetige ohneBezuegeOderEingestellt einJahrSelbsterhalt : Bool) :
    Bool :=
  hoehereSchuleFuerBerufstaetige && ohneBezuegeOderEingestellt && einJahrSelbsterhalt

/-- Jeder Ausgang von `voraussetzungenAbs1`. -/
theorem voraussetzungen_ausgaenge :
    voraussetzungenAbs1 true true true = true ∧ voraussetzungenAbs1 true true false = false := by decide

/-- § 10 Abs 1a: Monatsbetrag in Cent. -/
def monatsbetrag (b : Betraege) (ehepartnerOhneEinkuenfte : Bool) (kinder : Nat) : Nat :=
  (b.grund + (if ehepartnerOhneEinkuenfte then b.ehepartner else 0) + b.kind * kinder) * 100

/-- Beispiel 2026/27: verheiratet, Partner ohne Einkünfte, zwei Kinder: 2 185 Euro im Monat. -/
theorem monatsbetrag_beispiel :
    monatsbetrag betraege2026 true 2 = 218500 ∧ monatsbetrag betraege2026 false 0 = 120000 := by decide

/-- **Schuljahr 2025/26 gegen 2026/27 und jeder Bestandteil einzeln (§ 10 Abs 1a):** Mit den Beträgen der Verordnung 2025
    bekommt, wer verheiratet ist (Partner ohne Einkünfte) und zwei Kinder unterhält, 1 168 + 546 + 2 × 206 = 2 126 Euro im
    Monat, ohne Partner und Kinder 1 168 Euro; nur der Partner bringt 546, jedes Kind 206 Euro (2026/27: 561 und 212 Euro).
    Die Verordnung 2026 wirkt nicht auf das frühere Schuljahr zurück (`Hoehe.stichtag_grundbetrag`). Der Satz benutzt
    `betraege2025`. -/
theorem monatsbetrag_bestandteile :
    monatsbetrag betraege2025 true 2 = 212600 ∧ monatsbetrag betraege2025 false 0 = 116800 ∧
    monatsbetrag betraege2025 true 0 = 171400 ∧ monatsbetrag betraege2025 false 1 = 137400 ∧
    monatsbetrag betraege2026 true 0 = 176100 ∧ monatsbetrag betraege2026 false 1 = 141200 ∧
    monatsbetrag betraegeGesetz true 2 = 175200 ∧
    monatsbetrag betraege2025 false 0 ≠ monatsbetrag betraege2026 false 0 := by decide

/-- § 10 Abs 5: Kürzung um die AMS-Leistung minus die Hälfte der Beihilfe (nach unten bei 0 abgeschnitten). Lesart:
    Die Hälfte eines ungeraden Cent-Betrags wird abgerundet; die Monatsbeträge nach Abs 1a sind volle Euro, der Fall
    tritt bei ihnen nicht auf. -/
def nachAms (s ams : Nat) : Nat := s - (ams - s / 2)

/-- § 10 Abs 4 bis 6 (Reihenfolge Lesart): gebührender Monatsbetrag in Cent. -/
def gebuehrt (s ams waisenpension schulbeihilfeMonat : Nat) : Nat :=
  nachAms s ams - waisenpension - schulbeihilfeMonat

/-- **Satz:** Für jede Beihilfe und jede AMS-Leistung bis zur Hälfte der Beihilfe gilt: keine Kürzung. -/
theorem ams_bis_zur_haelfte (s ams : Nat) (h : ams ≤ s / 2) : nachAms s ams = s := by
  unfold nachAms; omega

/-- **Satz:** Für jede Beihilfe und jede AMS-Leistung zwischen der Hälfte und dem Eineinhalbfachen gilt: Beihilfe
    und AMS-Leistung zusammen sind genau das Eineinhalbfache der Beihilfe (bei geraden Cent-Beträgen; abgerundet
    bei ungeraden). -/
theorem ams_ueber_der_haelfte (s ams : Nat) (h1 : s / 2 ≤ ams) (h2 : ams ≤ s + s / 2) :
    nachAms s ams + ams = s + s / 2 := by
  unfold nachAms; omega

/-- **Satz (Formel):** Für jede Beihilfe `s` und jede AMS-Leistung `a` ist das Gesamte `max a (min (s + a) (s + s/2))`. -/
theorem gesamt_formel (s a : Nat) : nachAms s a + a = max a (min (s + a) (s + s / 2)) := by
  unfold nachAms
  simp only [Nat.max_def, Nat.min_def]
  split <;> split <;> omega

/-- **Satz:** Für jede Beihilfe und jede AMS-Leistung gilt: zusammen nie weniger als die AMS-Leistung allein und
    nie mehr als beide ungekürzt. -/
theorem nie_weniger_als_ams (s a : Nat) : a ≤ nachAms s a + a ∧ nachAms s a + a ≤ s + a := by
  unfold nachAms; omega

/-- Grenzen beidseitig (2026/27, 1 200 Euro): AMS 600 Euro ungekürzt, 600,01 Euro kürzt um einen Cent; ab
    1 800 Euro AMS bleibt keine besondere Schulbeihilfe. -/
theorem ams_grenzen :
    nachAms 120000 60000 = 120000 ∧ nachAms 120000 60001 = 119999 ∧
    nachAms 120000 179999 = 1 ∧ nachAms 120000 180000 = 0 := by decide

/-- § 10 Abs 6 und 4: Waisenpension von 300 Euro und eine Schulbeihilfe von 150 Euro im selben Monat mindern
    1 200 Euro auf 750 Euro. -/
theorem waise_und_schulbeihilfe : gebuehrt 120000 0 30000 15000 = 75000 := by decide

end AustrianLawLean.SchBG.Besondere
