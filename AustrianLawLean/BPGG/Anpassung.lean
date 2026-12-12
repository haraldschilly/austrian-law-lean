import AustrianLawLean.BPGG.Pflegegeld

/-!
# Pflegegeld: jährliche Anpassung der Beträge (§ 5 Abs 2, § 18 Abs 4 BPGG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. BPGG § 5 (`NOR40215950`), § 18
(`NOR40205189`). Anpassungsfaktoren aus den Verordnungen „Festsetzung des Anpassungsfaktors für das
Jahr …“, je Art. 1: 2020 BGBl. II Nr. 308/2019 (`NOR40218744`), 2021 BGBl. II Nr. 481/2020 (`NOR40227364`),
2022 BGBl. II Nr. 485/2021 (`NOR40239062`), 2023 BGBl. II Nr. 371/2022 (`NOR40247433`), 2024 BGBl. II
Nr. 309/2023 (`NOR40256378`), 2025 BGBl. II Nr. 291/2024 (`NOR40265962`), 2026 BGBl. II Nr. 226/2025
(`NOR40272341`), 2027 BGBl. II Nr. 308/2026 (`NOR40281407`). Alle acht stehen am 10. Dezember 2026 im RIS
als geltende Fassung ohne Außerkrafttreten (die bis 2025 zusätzlich in der Fassung zur Mitte ihres Jahres
abgefragt, gleiche Dokumentnummer); jede setzt den Faktor für ihr Jahr fest.

Zitate:
* **§ 5 Abs 2 BPGG:** „An die Stelle dieser Beträge treten mit Wirkung vom 1. Jänner 2020 und in der
  Folge mit Wirkung vom 1. Jänner jeden Jahres die mit dem Anpassungsfaktor des § 108f ASVG
  vervielfachten und gemäß § 18 Abs. 4 auf volle 10 Cent gerundeten Beträge. Der Vervielfachung sind die
  für das jeweils vorangegangene Jahr ermittelten und gerundeten Beträge zugrunde zu legen.“
* **§ 5 Abs 3 Satz 1 BPGG:** „Die Bundesministerin für Arbeit, Soziales, Gesundheit und
  Konsumentenschutz hat die sich gemäß Abs. 2 ergebenden Beträge und den gemäß § 47 Abs. 1 letzter Satz
  ergebenden Betrag für jedes Jahr durch Verordnung festzustellen.“
* **§ 5 Abs 1 BPGG, Anmerkungen** (Auszug, die Beträge der Stufe 1): „Anm. 1: gemäß BGBl. II Nr. 348/2019
  für 2020: 160,10 € gemäß BGBl. II Nr. 576/2020 für 2021: 162,50 € gemäß BGBl. II Nr. 590/2021 für
  2022: 165,40 € gemäß BGBl. II Nr. 459/2022 für 2023: 175,00 € gemäß BGBl. II Nr. 407/2023 für 2024:
  192,00 € gemäß BGBl. II Nr. 417/2024 für 2025: 200,80 € gemäß BGBl. II Nr. 263/2025 für 2026: 206,20 €“;
  die Anmerkungen 2 bis 7 nennen ebenso die Beträge der Stufen 2 bis 7 für 2020 bis 2026 (in
  `festgestellt` vollständig übernommen).
* **§ 18 Abs 4 BPGG:** „Die nach diesem Bundesgesetz gebührenden Geldleistungen sind auf Beträge von
  vollen 10 Cent zu runden; dabei sind Beträge unter 5 Cent zu vernachlässigen und Beträge von 5 Cent an
  auf 10 Cent zu ergänzen.“
* **Art. 1 der Verordnung BGBl. II Nr. 226/2025:** „Unter Bedachtnahme auf den Richtwert nach § 108f Abs.
  2 und 3 ASVG wird der Anpassungsfaktor für das Jahr 2026 mit 1,027 festgesetzt.“ Gleich lauten die
  Verordnungen der anderen Jahre, mit den Faktoren „für das Jahr 2020 mit 1,018“, „für das Jahr 2021 mit
  1,015“, „für das Jahr 2022 mit 1,018“, „für das Jahr 2023 mit 1,058“, „für das Jahr 2024 mit 1,097“,
  „für das Jahr 2025 mit 1,046“ und „für das Jahr 2027 mit 1,034“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfragen `ris.py judikatur "BPGG §5" --gericht Justiz` (drei Rechtssätze: Exekution,
Klagebegehren im Verfahren, Einstufungsverordnung; keiner zur Anpassung oder zur Rundung) und
`ris.py judikatur "BPGG §18" --gericht Justiz` (keine Treffer). Zur Rechnung des § 5 Abs 2 und zur
Rundung des § 18 Abs 4 ist damit keine Rechtsprechung gefunden.

## Befunde

* **Die festgestellten Beträge folgen der Rechnung des Gesetzes (`regel_trifft_verordnungen`):** Alle 49 Beträge, die die
  Anmerkungen zu § 5 Abs 1 für 2020 bis 2026 nennen (sieben Stufen, sieben Jahre), ergeben sich genau aus
  den Grundbeträgen des § 5 Abs 1, den sieben Anpassungsfaktoren und der Rundung des § 18 Abs 4, Jahr für
  Jahr vom gerundeten Vorjahresbetrag aus. Die Beträge 2026 sind dieselben wie in `Pflegegeld.betraege2026`
  (`regel_trifft_pflegegeld_2026`).
* **Satz 2 des § 5 Abs 2 hat Gewicht (`einmal_runden_anders`):** Wer die Grundbeträge mit dem Produkt der
  sieben Faktoren vervielfacht und nur einmal rundet, erhält für 2026 in fünf von sieben Stufen einen um
  10 Cent anderen Betrag (Stufe 1: 206,30 statt 206,20 Euro, Stufe 3: 592,50 statt 592,60 Euro). Jährlich
  vom gerundeten Vorjahresbetrag aus zu rechnen ist also nicht nur eine Formsache.
* **Ein Betrag verrät den Faktor (`faktor_2026_eindeutig`):** Unter allen Faktoren in Tausendsteln führt
  nur 1,027 vom Betrag der Stufe 7 für 2025 (2 156,60 Euro) zum Betrag für 2026 (2 214,80 Euro).
* **Die Rundung ist höchstens 5 Cent (`runden10_abstand`) und kippt bei genau 5 Cent
  (`runden10_grenze`):** Ein Rest unter 5 Cent fällt weg, ein Rest ab 5 Cent wird auf 10 Cent ergänzt,
  auch bei Bruchteilen eines Cents (2024, Stufe 1: 191,975 Euro werden 192,00 Euro, `rundung_2024_stufe1`).
* **Die Stufenfolge bleibt in jedem künftigen Jahr erhalten (`treppe_anpassen`, `treppe_jahre`):** Liegen
  die Beträge mindestens 10 Cent auseinander und ist kein Anpassungsfaktor kleiner als 1, zahlt nach
  beliebig vielen Anpassungen jede höhere Stufe weiterhin mehr. Ein Betrag auf volle 10 Cent (das sind alle
  Beträge des Modells) sinkt bei einer Anpassung mit einem Faktor ab 1 nicht (`anpassen_sinkt_nicht`). Ein höherer Faktor gibt nie einen niedrigeren Betrag (`anpassen_mono_faktor`).
* **2027 nach der Rechnung des § 5 Abs 2 (`betraege2027_nach_regel`):** Mit dem für 2027 festgesetzten
  Faktor 1,034 ergeben sich 213,20; 393,20; 612,70; 918,70; 1 247,90; 1 742,70 und 2 290,10 Euro. Das ist
  eine Rechnung (**Anwendung** von § 5 Abs 2), keine Feststellung: Die Verordnung nach § 5 Abs 3 für 2027
  war am 10. Dezember 2026 im RIS nicht kundgemacht (Titelsuche „Kalenderjahr 2027“: nur die Ausgleichstaxe
  nach dem BEinstG). Der geltende Betrag im Modell bleibt `Pflegegeld.betraege2026`, bis die Verordnung da ist.

**Annahmen:** (1) Beträge in Cent, Faktoren in Tausendsteln (1,027 = 1027); der genaue Wert vor der Rundung
ist Cent mal Tausendstel, also in Tausendstelcent, und wird ohne Zwischenrundung gerundet. (2) Die Grundbeträge
des § 5 Abs 1 sind der Ausgangspunkt der ersten Anpassung zum 1. Jänner 2020 (so § 5 Abs 2 Satz 1).

## Nicht modelliert

* Wie der Anpassungsfaktor aus dem Richtwert des § 108f ASVG entsteht (Verbraucherpreise); er ist hier eine
  Eingabe aus der Verordnung des Jahres.
* Der Betrag nach § 47 Abs 1 letzter Satz und der Angehörigenbonus (§§ 21g, 21h BPGG), die dieselbe
  Verordnung feststellt.
* Andere Geldleistungen nach dem BPGG, für die § 18 Abs 4 ebenfalls gilt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BPGG.Anpassung

open Pflegegeld

/-! ## Rundung und Anpassung -/

/-- § 18 Abs 4 BPGG: Rundung auf volle 10 Cent. Die Eingabe ist der genaue Betrag in Tausendstelcent
    (Cent mal Faktor in Tausendsteln), das Ergebnis ist in Cent. Ein Rest unter 5 Cent (5000
    Tausendstelcent) wird vernachlässigt, ein Rest ab 5 Cent auf 10 Cent ergänzt. -/
def runden10 (x : Nat) : Nat := (x + 5000) / 10000 * 10

/-- § 5 Abs 2 Satz 1 BPGG: der Betrag `c` (Cent) vervielfacht mit dem Anpassungsfaktor `f` (in
    Tausendsteln) und nach § 18 Abs 4 auf volle 10 Cent gerundet. -/
def anpassen (f c : Nat) : Nat := runden10 (c * f)

/-- § 5 Abs 2 Satz 1 BPGG für alle sieben Stufen. -/
def anpassenBetraege (f : Nat) (b : Betraege) : Betraege :=
  { s1 := anpassen f b.s1, s2 := anpassen f b.s2, s3 := anpassen f b.s3, s4 := anpassen f b.s4,
    s5 := anpassen f b.s5, s6 := anpassen f b.s6, s7 := anpassen f b.s7 }

/-- Die Beträge im Wortlaut des § 5 Abs 1 BPGG (Ausgangspunkt der Anpassung ab 1. Jänner 2020):
    157,30; 290,00; 451,80; 677,60; 920,30; 1 285,20; 1 688,90 Euro. -/
def grundbetraege : Betraege :=
  { s1 := 15730, s2 := 29000, s3 := 45180, s4 := 67760, s5 := 92030, s6 := 128520, s7 := 168890 }

/-- Die Anpassungsfaktoren in Tausendsteln nach den Verordnungen „Festsetzung des Anpassungsfaktors für
    das Jahr …“, Art. 1 (Fundstellen im Kopf); `none`: kein Faktor im Modell. -/
def faktor (jahr : Nat) : Option Nat :=
  [(2020, 1018), (2021, 1015), (2022, 1018), (2023, 1058), (2024, 1097), (2025, 1046), (2026, 1027),
    (2027, 1034)].lookup jahr

/-- § 5 Abs 2 BPGG als Rechnung: die Beträge für das Jahr `2019 + n`. Für `n = 0` die Beträge des § 5
    Abs 1, danach jedes Jahr die gerundeten Vorjahresbeträge (Satz 2) mal dem Faktor des Jahres (Satz 1).
    `none`, wenn ein Faktor fehlt. -/
def nachRegel : Nat → Option Betraege
  | 0 => some grundbetraege
  | n + 1 =>
    match nachRegel n, faktor (2020 + n) with
    | some b, some f => some (anpassenBetraege f b)
    | _, _ => none

/-- Die festgestellten Beträge nach den Anmerkungen 1 bis 7 zu § 5 Abs 1 BPGG (`NOR40215950`), Jahr
    `2019 + n` für `n` von 1 bis 7 (2020 bis 2026); `none` sonst. -/
def festgestellt : Nat → Option Betraege
  | 1 => some { s1 := 16010, s2 := 29520, s3 := 45990, s4 := 68980, s5 := 93690, s6 := 130830,
                s7 := 171930 }
  | 2 => some { s1 := 16250, s2 := 29960, s3 := 46680, s4 := 70010, s5 := 95100, s6 := 132790,
                s7 := 174510 }
  | 3 => some { s1 := 16540, s2 := 30500, s3 := 47520, s4 := 71270, s5 := 96810, s6 := 135180,
                s7 := 177650 }
  | 4 => some { s1 := 17500, s2 := 32270, s3 := 50280, s4 := 75400, s5 := 102420, s6 := 143020,
                s7 := 187950 }
  | 5 => some { s1 := 19200, s2 := 35400, s3 := 55160, s4 := 82710, s5 := 112350, s6 := 156890,
                s7 := 206180 }
  | 6 => some { s1 := 20080, s2 := 37030, s3 := 57700, s4 := 86510, s5 := 117520, s6 := 164110,
                s7 := 215660 }
  | 7 => some { s1 := 20620, s2 := 38030, s3 := 59260, s4 := 88850, s5 := 120690, s6 := 168540,
                s7 := 221480 }
  | _ => none

/-! ## Rundung: Grenze und Abstand -/

/-- Befund (§ 18 Abs 4): Ein Rest unter 5 Cent fällt weg, ein Rest ab 5 Cent wird auf 10 Cent ergänzt; für
    jeden Betrag von `k` mal 10 Cent und jeden Rest `r` (in Tausendstelcent). Beide Seiten der Grenze:
    4,999 Cent Rest werden abgerundet, 5,000 Cent Rest aufgerundet. -/
theorem runden10_grenze (k r : Nat) :
    (r < 5000 → runden10 (10000 * k + r) = 10 * k) ∧
    (5000 ≤ r → r < 10000 → runden10 (10000 * k + r) = 10 * k + 10) := by
  unfold runden10
  constructor <;> intros <;> omega

/-- Beispiel zur Grenze: 1,04999 Euro werden 1,00 Euro, 1,05 Euro werden 1,10 Euro. -/
example : runden10 104999 = 100 ∧ runden10 105000 = 110 := by decide

/-- Befund (§ 18 Abs 4): Die Rundung weicht für jeden Betrag höchstens 5 Cent vom genauen Wert ab. Der
    genaue Wert `x` liegt nie mehr als 5 Cent unter dem gerundeten Betrag und immer weniger als 5 Cent
    darüber (alles in Tausendstelcent). -/
theorem runden10_abstand (x : Nat) :
    1000 * runden10 x ≤ x + 5000 ∧ x < 1000 * runden10 x + 5000 := by
  unfold runden10
  omega

/-- Die Rundung ist monoton: Ein größerer genauer Wert gibt nie einen kleineren gerundeten Betrag. -/
theorem runden10_mono {x y : Nat} (h : x ≤ y) : runden10 x ≤ runden10 y := by
  unfold runden10
  have : (x + 5000) / 10000 ≤ (y + 5000) / 10000 := Nat.div_le_div_right (by omega)
  omega

/-- Rechenbeispiel aus 2024 (Stufe 1): 175,00 Euro mal 1,097 sind genau 191,975 Euro; der Rest von 7,5
    Cent wird auf 10 Cent ergänzt, das ergibt 192,00 Euro wie in der Anmerkung 1 zu § 5 Abs 1. -/
theorem rundung_2024_stufe1 : 17500 * 1097 = 19197500 ∧ anpassen 1097 17500 = 19200 := by decide

/-! ## Allgemeine Eigenschaften der Anpassung -/

/-- Befund: Ein höherer Anpassungsfaktor gibt nie einen niedrigeren Betrag, für jeden Betrag. -/
theorem anpassen_mono_faktor {f g : Nat} (c : Nat) (h : f ≤ g) : anpassen f c ≤ anpassen g c :=
  runden10_mono (Nat.mul_le_mul_left c h)

/-- Befund: Mit einem Faktor von mindestens 1 sinkt kein Betrag, der auf volle 10 Cent lautet (das sind
    nach § 18 Abs 4 alle Beträge ab 2020 und die Grundbeträge des § 5 Abs 1). -/
theorem anpassen_sinkt_nicht {f : Nat} (k : Nat) (hf : 1000 ≤ f) : 10 * k ≤ anpassen f (10 * k) := by
  unfold anpassen runden10
  have h : 10 * k * 1000 ≤ 10 * k * f := Nat.mul_le_mul_left _ hf
  generalize 10 * k * f = x at h
  omega

/-- Befund: Mit einem Faktor von mindestens 1 bleibt ein Abstand von mindestens 10 Cent erhalten, für alle
    Beträge `a` und `b`. -/
theorem anpassen_erhaelt_abstand {f a b : Nat} (hf : 1000 ≤ f) (h : a + 10 ≤ b) :
    anpassen f a + 10 ≤ anpassen f b := by
  unfold anpassen runden10
  have h1 : (a + 10) * f ≤ b * f := Nat.mul_le_mul_right f h
  have h2 : 10 * 1000 ≤ 10 * f := Nat.mul_le_mul_left 10 hf
  rw [Nat.add_mul] at h1
  generalize a * f = x at h1
  generalize b * f = y at h1
  omega

/-- Die Beträge bilden eine Treppe: Stufe 1 zahlt mindestens 10 Cent, jede höhere Stufe mindestens 10 Cent
    mehr als die vorige. -/
def Treppe (b : Betraege) : Prop :=
  10 ≤ b.s1 ∧ b.s1 + 10 ≤ b.s2 ∧ b.s2 + 10 ≤ b.s3 ∧ b.s3 + 10 ≤ b.s4 ∧ b.s4 + 10 ≤ b.s5 ∧
  b.s5 + 10 ≤ b.s6 ∧ b.s6 + 10 ≤ b.s7

/-- Hilfssatz: Ein Betrag von mindestens 10 Cent bleibt bei einem Faktor ab 1 mindestens 10 Cent. -/
private theorem anpassen_ab_zehn {f c : Nat} (hf : 1000 ≤ f) (h : 10 ≤ c) : 10 ≤ anpassen f c := by
  unfold anpassen runden10
  have h1 : 10 * 1000 ≤ c * f := Nat.mul_le_mul h hf
  generalize c * f = x at h1
  omega

/-- Befund: Ist kein Anpassungsfaktor kleiner als 1, bleibt die Treppe bei jeder Anpassung erhalten. -/
theorem treppe_anpassen {f : Nat} {b : Betraege} (hf : 1000 ≤ f) (h : Treppe b) :
    Treppe (anpassenBetraege f b) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := h
  exact ⟨anpassen_ab_zehn hf h1, anpassen_erhaelt_abstand hf h2, anpassen_erhaelt_abstand hf h3,
    anpassen_erhaelt_abstand hf h4, anpassen_erhaelt_abstand hf h5, anpassen_erhaelt_abstand hf h6,
    anpassen_erhaelt_abstand hf h7⟩

/-- Anpassung über mehrere Jahre: die Faktoren der Reihe nach angewandt, jedes Jahr vom gerundeten
    Vorjahresbetrag aus (§ 5 Abs 2 Satz 2). -/
def anpassenJahre (b : Betraege) : List Nat → Betraege
  | [] => b
  | f :: fs => anpassenJahre (anpassenBetraege f b) fs

/-- Befund: Für jede Folge künftiger Anpassungsfaktoren, von denen keiner kleiner als 1 ist, zahlt jede
    höhere Stufe weiterhin mehr. Die Grundbeträge des § 5 Abs 1 sind eine Treppe (`treppe_grundbetraege`). -/
theorem treppe_jahre (fs : List Nat) (hfs : ∀ f ∈ fs, 1000 ≤ f) (b : Betraege) (h : Treppe b) :
    Treppe (anpassenJahre b fs) := by
  induction fs generalizing b with
  | nil => exact h
  | cons f fs ih =>
    exact ih (fun g hg => hfs g (List.mem_cons_of_mem f hg)) _
      (treppe_anpassen (hfs f List.mem_cons_self) h)

/-- Die Grundbeträge des § 5 Abs 1 sind eine Treppe, ebenso die Beträge 2026. -/
theorem treppe_grundbetraege : Treppe grundbetraege ∧ Treppe betraege2026 := by
  unfold Treppe grundbetraege betraege2026
  decide

/-! ## Die Verordnungen 2020 bis 2026 nachgerechnet -/

/-- Befund: Für jedes Jahr von 2020 bis 2026 ergibt die Rechnung des § 5 Abs 2 genau die festgestellten
    Beträge aller sieben Stufen (Anmerkungen zu § 5 Abs 1). -/
theorem regel_trifft_verordnungen :
    nachRegel 1 = festgestellt 1 ∧ nachRegel 2 = festgestellt 2 ∧ nachRegel 3 = festgestellt 3 ∧
    nachRegel 4 = festgestellt 4 ∧ nachRegel 5 = festgestellt 5 ∧ nachRegel 6 = festgestellt 6 ∧
    nachRegel 7 = festgestellt 7 := by
  decide

/-- Die Rechnung für 2026 trifft die Beträge im Modul `Pflegegeld` (Verordnung BGBl. II Nr. 263/2025,
    Art. 3 § 1); dieselben Beträge stehen in den Anmerkungen. -/
theorem regel_trifft_pflegegeld_2026 :
    nachRegel 7 = some betraege2026 ∧ festgestellt 7 = some betraege2026 := by
  decide

/-- Nur einmal runden: die Grundbeträge mit dem Produkt aller sieben Faktoren 2020 bis 2026 vervielfacht und
    erst am Ende auf volle 10 Cent gerundet. Das ist **nicht** die Rechnung des Gesetzes (§ 5 Abs 2 Satz 2
    verlangt den gerundeten Vorjahresbetrag), sondern die Gegenprobe dazu. -/
def einmalGerundet (c : Nat) : Nat :=
  (c * (1018 * 1015 * 1018 * 1058 * 1097 * 1046 * 1027) + 5 * 1000 ^ 7) / (10 * 1000 ^ 7) * 10

/-- Befund: Einmal runden ergibt für 2026 in den Stufen 1, 3, 4, 6 und 7 einen um 10 Cent anderen Betrag als
    die jährliche Rechnung des § 5 Abs 2; nur die Stufen 2 und 5 stimmen überein. -/
theorem einmal_runden_anders :
    einmalGerundet grundbetraege.s1 = 20630 ∧ betraege2026.s1 = 20620 ∧
    einmalGerundet grundbetraege.s2 = 38030 ∧ betraege2026.s2 = 38030 ∧
    einmalGerundet grundbetraege.s3 = 59250 ∧ betraege2026.s3 = 59260 ∧
    einmalGerundet grundbetraege.s4 = 88860 ∧ betraege2026.s4 = 88850 ∧
    einmalGerundet grundbetraege.s5 = 120690 ∧ betraege2026.s5 = 120690 ∧
    einmalGerundet grundbetraege.s6 = 168550 ∧ betraege2026.s6 = 168540 ∧
    einmalGerundet grundbetraege.s7 = 221490 ∧ betraege2026.s7 = 221480 := by
  decide

/-- Review-Ergänzung (Mutationstest): `einmalGerundet` ist die Rundung `runden10` des auf Tausendstelcent abgerundeten Produkts mit dem
    Faktor `1018 · 1015 · 1018 · 1058 · 1097 · 1046 · 1027 / 1000 ^ 6` (ein Faktor je Jahr in Tausendsteln, sechs Divisionen durch 1000
    für Tausendstelcent; der Rest unter einem Tausendstelcent ändert die Rundung nicht). Damit liegt die Rundungsgrenze (5 Cent) der
    Gegenprobe fest, nicht nur ihre sieben Werte. -/
theorem einmalGerundet_eq (c : Nat) :
    einmalGerundet c = runden10 (c * (1018 * 1015 * 1018 * 1058 * 1097 * 1046 * 1027) / 1000 ^ 6) := by
  unfold einmalGerundet runden10
  omega

/-- Review-Ergänzung (Mutationstest): Die Grundbeträge stehen wörtlich in § 5 Abs 1 BPGG (157,30; 290,00; 451,80; 677,60; 920,30;
    1 285,20 und 1 688,90 Euro, Stand `NOR40215950`). Die Anmerkungen 2020 pinnen sie nicht (eine Abweichung von einem Cent
    ändert nach Faktor und Rundung keine Zahl), deshalb hier einzeln. -/
example : grundbetraege.s1 = 15730 ∧ grundbetraege.s2 = 29000 ∧ grundbetraege.s3 = 45180 ∧ grundbetraege.s4 = 67760 ∧
    grundbetraege.s5 = 92030 ∧ grundbetraege.s6 = 128520 ∧ grundbetraege.s7 = 168890 := by decide

/-- Review-Ergänzung (Mutationstest): Die Treppe verlangt jede der sieben Ungleichungen; fehlt je eine (gleiche Beträge in den Stufen 1 und 2, 2 und 3, ... oder
    Stufe 1 mit 0 Cent), ist es keine. -/
example :
    ¬ Treppe { s1 := 0, s2 := 100, s3 := 200, s4 := 300, s5 := 400, s6 := 500, s7 := 600 } ∧
    ¬ Treppe { s1 := 100, s2 := 105, s3 := 200, s4 := 300, s5 := 400, s6 := 500, s7 := 600 } ∧
    ¬ Treppe { s1 := 100, s2 := 200, s3 := 205, s4 := 300, s5 := 400, s6 := 500, s7 := 600 } ∧
    ¬ Treppe { s1 := 100, s2 := 200, s3 := 300, s4 := 305, s5 := 400, s6 := 500, s7 := 600 } ∧
    ¬ Treppe { s1 := 100, s2 := 200, s3 := 300, s4 := 400, s5 := 405, s6 := 500, s7 := 600 } ∧
    ¬ Treppe { s1 := 100, s2 := 200, s3 := 300, s4 := 400, s5 := 500, s6 := 505, s7 := 600 } ∧
    ¬ Treppe { s1 := 100, s2 := 200, s3 := 300, s4 := 400, s5 := 500, s6 := 600, s7 := 605 } ∧
    Treppe { s1 := 100, s2 := 200, s3 := 300, s4 := 400, s5 := 500, s6 := 600, s7 := 700 } := by
  unfold Treppe
  decide

/-- Befund: Der Betrag der Stufe 7 bestimmt den Faktor 2026. Unter allen Faktoren in Tausendsteln führt nur
    1,027 von 2 156,60 Euro (2025) zu 2 214,80 Euro (2026). -/
theorem faktor_2026_eindeutig (f : Nat) : anpassen f 215660 = 221480 ↔ f = 1027 := by
  unfold anpassen runden10
  omega

/-! ## 2027: Rechnung, noch keine Feststellung -/

/-- Die Beträge 2027 nach der Rechnung des § 5 Abs 2 mit dem Faktor 1,034 (Verordnung BGBl. II Nr. 308/2026):
    213,20; 393,20; 612,70; 918,70; 1 247,90; 1 742,70; 2 290,10 Euro. **Anwendung**, nicht die Feststellung
    nach § 5 Abs 3 (am 10. Dezember 2026 im RIS nicht kundgemacht). -/
def betraege2027Rechnung : Betraege :=
  { s1 := 21320, s2 := 39320, s3 := 61270, s4 := 91870, s5 := 124790, s6 := 174270, s7 := 229010 }

/-- Befund: Die Rechnung des § 5 Abs 2 ergibt für 2027 `betraege2027Rechnung`, vom Betrag 2026 aus mit dem
    Faktor 1,034. Stufe 3 etwa: 592,60 Euro mal 1,034 sind 612,7484 Euro, gerundet 612,70 Euro. -/
theorem betraege2027_nach_regel :
    nachRegel 8 = some betraege2027Rechnung ∧
    anpassenBetraege 1034 betraege2026 = betraege2027Rechnung ∧
    59260 * 1034 = 61274840 := by
  decide

/-- Für 2028 gibt es im Modell keinen Faktor: Die Rechnung liefert `none`, keinen hochgerechneten Wert. -/
theorem kein_faktor_2028 : faktor 2028 = none ∧ nachRegel 9 = none := by decide

/-! ## Die allgemeinen Sätze, angewandt auf die Beträge -/

/-- **Beispiele zu `runden10_abstand` und `runden10_mono`:** 191,975 Euro (Stufe 1, 2024, in Tausendstelcent) werden
    192,00 Euro, höchstens 5 Cent entfernt; ein größerer genauer Wert (192,00 Euro) gibt keinen kleineren Betrag. -/
example :
    (1000 * runden10 19197500 ≤ 19197500 + 5000 ∧ 19197500 < 1000 * runden10 19197500 + 5000) ∧
    runden10 19197500 ≤ runden10 19200000 :=
  ⟨runden10_abstand _, runden10_mono (by decide)⟩

/-- **Beispiele zu `anpassen_mono_faktor`, `anpassen_sinkt_nicht` und `anpassen_erhaelt_abstand`:** Stufe 3 für 2026
    (592,60 Euro) gibt mit 1,027 nicht mehr als mit 1,034 und sinkt mit 1,034 nicht; Stufe 1 und 2 für 2026 (206,20 und
    380,30 Euro) bleiben mit 1,034 mindestens 10 Cent auseinander. -/
example :
    anpassen 1027 betraege2026.s3 ≤ anpassen 1034 betraege2026.s3 ∧
    10 * 5926 ≤ anpassen 1034 (10 * 5926) ∧
    anpassen 1034 betraege2026.s1 + 10 ≤ anpassen 1034 betraege2026.s2 :=
  ⟨anpassen_mono_faktor _ (by decide), anpassen_sinkt_nicht _ (by decide), anpassen_erhaelt_abstand (by decide) (by decide)⟩

/-- **Beispiele zu `treppe_anpassen` und `treppe_jahre`:** Die Beträge 2026 mit dem Faktor 2027 und die Grundbeträge des § 5
    Abs 1 mit den sieben Faktoren 2020 bis 2026 bleiben eine Treppe. -/
example :
    Treppe (anpassenBetraege 1034 betraege2026) ∧
    Treppe (anpassenJahre grundbetraege [1018, 1015, 1018, 1058, 1097, 1046, 1027]) :=
  ⟨treppe_anpassen (by decide) treppe_grundbetraege.2,
    treppe_jahre _ (by decide) _ treppe_grundbetraege.1⟩

end AustrianLawLean.BPGG.Anpassung
