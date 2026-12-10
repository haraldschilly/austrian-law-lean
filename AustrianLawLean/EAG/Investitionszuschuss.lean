import AustrianLawLean.EAG.Ausschreibung

/-!
# Investitionszuschuss für Photovoltaikanlagen und Stromspeicher (§ 56 EAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021, zuletzt geändert
durch BGBl. I Nr. 47/2026, Gesetzesnummer 20011619): § 56 (`NOR40259284`, in Kraft seit 1. Jänner 2024). Für § 56 ist im RIS keine
spätere Fassung kundgemacht (Abfrage der Liste mit `--datum 2027-01-01` und `--datum 2030-01-01`: dieselbe Dokumentnummer).

Zitate:
* **§ 56 Abs 1 EAG:** „Die Neuerrichtung und die Erweiterung einer Photovoltaikanlage können bis zu 1 000 kW peak Engpassleistung einer
  Anlage durch Investitionszuschuss gefördert werden.“
* **§ 56 Abs 2 EAG:** „Verfügt die Anlage gemäß Abs. 1 über einen Stromspeicher von mindestens 0,5 kWh pro kW peak installierter
  Engpassleistung, kann bis zu einer Speicherkapazität von 50 kWh pro Anlage zusätzlich ein Investitionszuschuss gewährt werden.“
* **§ 56 Abs 3 EAG (Auszug):** „Die jährlichen Fördermittel für Investitionszuschüsse gemäß Abs. 1 und 2 betragen mindestens 60 Millionen
  Euro, vorbehaltlich allfälliger Kürzungen gemäß § 7 oder § 55 Abs. 5, und werden getrennt nach folgenden Kategorien vergeben: 1.
  Kategorie A: Förderung bis 10 kW peak mit und ohne Stromspeicher, 2. Kategorie B: Förderung > 10 kW peak bis 20 kW peak mit und ohne
  Stromspeicher, 3. Kategorie C: Förderung > 20 kW peak bis 100 kW peak mit und ohne Stromspeicher, 4. Kategorie D: Förderung > 100 kW
  peak bis 1 000 kW peak mit und ohne Stromspeicher.“
* **§ 56 Abs 5 EAG (Auszug):** „Die Frist zur Einreichung der Anträge darf zwei Wochen nicht unterschreiten.“
* **§ 56 Abs 6 EAG:** „In den Kategorien A und B werden die Förderanträge, die innerhalb der Einreichfrist eines Fördercalls bei der
  EAG-Förderabwicklungsstelle einlangen, nach dem Zeitpunkt ihres Einlangens bei der EAG-Förderabwicklungsstelle gereiht. In den übrigen
  Kategorien hat der Förderwerber im Förderantrag den Förderbedarf in Euro pro kW peak anzugeben. Diese Förderanträge werden, sofern sie
  innerhalb der Einreichfrist eines Fördercalls bei der EAG-Förderabwicklungsstelle einlangen, je Kategorie nach der Höhe des bei der
  Antragstellung angegebenen Förderbedarfs, beginnend mit dem niedrigsten Förderbedarf pro kW peak , gereiht. Bei gleichem Förderbedarf
  pro kW peak wird jener Antrag vorgereiht, der zuerst bei der EAG-Förderabwicklungsstelle eingelangt ist. Übersteigt der im Antrag
  angegebene Förderbedarf pro kW peak den höchstzulässigen Fördersatz, ist der Antrag auszuscheiden.“
* **§ 56 Abs 7 EAG:** „Die Höhe des Investitionszuschusses bestimmt sich für Photovoltaikanlagen der Kategorien C und D aus dem
  angegebenen Förderbedarf pro kW peak und für Stromspeicher sowie Photovoltaikanlagen der Kategorien A und B aus dem durch Verordnung
  festgelegten fixen Fördersatz und ist mit maximal 30% des unmittelbar für die Errichtung oder Erweiterung erforderlichen
  Investitionsvolumens (exklusive Grundstückskosten) begrenzt.“
* **§ 56 Abs 8 EAG:** „Für Photovoltaikanlagen, die auf einer landwirtschaftlich genutzten Fläche oder einer Fläche im Grünland
  errichtet werden, verringert sich der Investitionszuschuss um einen Abschlag von 25%.“
* **§ 56 Abs 10 EAG (Auszug):** „Der Abschlag gemäß Abs. 8 entfällt zur Gänze oder teilweise für Anlagen, die 1. auf einer Agri-PV-Fläche
  errichtet werden und durch die Errichtung die hauptsächliche landwirtschaftliche Nutzung nicht oder nur geringfügig beeinträchtigt
  wird, oder 2. auf oder an einem Gebäude oder einer baulichen Anlage, das oder die zu einem anderen Zweck als der Erzeugung von Strom
  aus Photovoltaikanlagen zumindest 18 Monate vor Antragstellung auf Förderung fertiggestellt wurde, errichtet werden, oder [...]“
* **§ 56 Abs 14 EAG (Auszug):** „Die Anlage, sofern eine Erweiterung erfolgt, die erweiterte Anlage, ist 1. bei einer Engpassleistung
  bis 100 kW peak oder Erweiterungen um eine Engpassleistung von bis zu 100 kW peak innerhalb von sechs Monaten, 2. bei einer
  Engpassleistung von mehr als 100 kW peak oder Erweiterungen um eine Engpassleistung von mehr als 100 kW peak innerhalb von zwölf Monaten
  nach Abschluss des Fördervertrages in Betrieb zu nehmen. Die Frist gemäß Z 1 kann abweichend von § 55 Abs. 8 zweimal um bis zu neun
  Monate, die Frist gemäß Z 2 einmal um bis zu zwölf Monate verlängert werden, wenn der Fördernehmer glaubhaft darlegt, dass die Ursachen
  für die nicht fristgerechte Inbetriebnahme nicht in seinem Einflussbereich liegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAG §56"` (Justiz, Verwaltungsgerichtshof): kein Treffer. Keine Rechtsprechung zum Investitionszuschuss
für Photovoltaik; alles folgt dem Wortlaut. Die Fördersätze stehen in einer Verordnung nach § 58 EAG (keine Zahl modelliert).

**Issue #152, teilweise (Reihenfolge von Deckel und Abschlag):** Die Verordnung nach § 58 EAG, die EAG-Investitionszuschüsseverordnung-Strom
(BGBl. II Nr. 64/2023, Gesetzesnummer 20012195), regelt die Reihenfolge nicht ausdrücklich. Gelesen (RIS, Fassung vom 9. Dezember 2026):
* **§ 6 Abs 1 (`NOR40275221`):** „verringert sich die Höhe des Investitionszuschusses um einen Abschlag von 25%.“
* **§ 6 Abs 9 (`NOR40275221`):** „ist zunächst der Zu- bzw. Abschlag gemäß Abs. 1 bzw. 4 auf den Investitionszuschuss anzuwenden; auf den
  daraus errechneten Investitionszuschuss ist sodann der Zuschlag gemäß Abs. 6 anzuwenden.“ (Reihenfolge nur zwischen Abschlag und Zuschlag.)
* **§ 11 Abs 1a (`NOR40269248`):** „Die Höhe des Investitionszuschusses ist mit maximal 30% der förderfähigen Kosten (netto) begrenzt.“
  Und Abs 2: Für innovative Photovoltaikanlagen und Anlagen mit Zuschlag nach § 6 Abs 6 ist „die Höhe des Investitionszuschusses mit maximal
  65% der förderfähigen Kosten (netto) für kleine Unternehmen, 55% für mittlere Unternehmen und 45% für große Unternehmen begrenzt.“
* Lesehinweis (eigene Auslegung, keine Rechtsprechung): Weil die Grenzen in § 11 für den Betrag nach den Zu- und Abschlägen gelten
  (Abs 2 hebt sie gerade für Anlagen mit Zuschlag an), spricht der Verordnungstext eher dafür, den Deckel als Grenze der Höhe nach dem Abschlag
  anzuwenden, also zuerst Abschlag, dann Deckel (`abschlagVorDeckel`). Das Gesetz (§ 56 Abs 7, 8) und die Verordnung sagen es nicht
  ausdrücklich; entschieden ist die Frage damit nicht. Gegenindiz im Gesetz: Dort steht der Deckel (Abs 7: Die Höhe bestimmt sich aus Förderbedarf oder Fördersatz „und ist mit maximal 30% des unmittelbar für die Errichtung oder Erweiterung erforderlichen Investitionsvolumens“ begrenzt)
  vor dem Abschlag (Abs 8: „verringert sich der Investitionszuschuss um einen Abschlag von 25 %“), was zur Modelllesart Deckel vor Abschlag passt; auch das entscheidet nicht. Das Modell (`zuschussCent`) bleibt bei der Lesart Deckel vor Abschlag, die für den
  Antragsteller nie günstiger ist. Rechtsprechung dazu gibt es nach den Abfragen im RIS nicht; die Erläuterungen (733 der Beilagen XXVII. GP)
  äußern sich zu § 56 nicht zur Reihenfolge (sie stammen aus der Fassung vor Einfügung der Abs 7 und 8).

## Befunde

* **Vier Kategorien nach Leistung (`kategorie_grenzen`):** Bis einschließlich 10 kW peak gilt Kategorie A, über 10 bis 20 Kategorie B,
  über 20 bis 100 Kategorie C, über 100 bis 1 000 Kategorie D; über 1 000 kW peak gibt es keinen Investitionszuschuss nach § 56. Die
  Grenzwerte gehören jeweils zur unteren Kategorie („bis“) und werden nach oben mit „>“ abgegrenzt.
* **Der Speicherzuschuss braucht mindestens 0,5 kWh je kW peak (`speicher_untergrenze`):** Eine 10-kW-peak-Anlage braucht mindestens
  5 kWh Speicher, damit der Speicher zuschussfähig ist, und zuschussfähig sind höchstens 50 kWh je Anlage
  (`speicher_hoechstens_50kwh`).
* **Im Modell ist der Zuschuss nie mehr als 30 Prozent des Investitionsvolumens (`zuschuss_hoechstens_30_prozent`):** Gedeckelt ist der
  Zuschuss nach Abs 7 auf 30 Prozent der unmittelbaren Investitionskosten ohne Grundstück; der Abschlag nach Abs 8 verringert ihn
  weiter (`abschlag_mindert`). Der Zuschlag für innovative Photovoltaikanlagen nach Abs 12 (Zuschuss dann bis 45 Prozent) ist nicht modelliert.
* **Die Reihenfolge von Deckel und Abschlag zählt (`reihenfolge_bedeutet_unterschied`, Lesart):** Wird zuerst auf 30 Prozent
  gedeckelt und dann der Abschlag von 25 Prozent abgezogen (so folgt es dem Aufbau des § 56: Abs 7 bestimmt die Höhe samt Deckel,
  Abs 8 verringert „den Investitionszuschuss“), ergibt sich nie mehr, im Beispiel weniger als bei umgekehrter Reihenfolge (`abschlagVorDeckel_nie_kleiner`, `reihenfolge_bedeutet_unterschied`).
  Beispiel: Satzbetrag 10 000 Cent, Investition 20 000 Cent: Deckel 6 000, dann Abschlag 4 500 Cent; umgekehrt 6 000 Cent.
* **Gesamtdauer der Frist zur Inbetriebnahme (`frist_wie_ausschreibung`):** Wie bei der Ausschreibung (§ 34 EAG, siehe
  `Ausschreibung.gesamtfrist_hoechstens_24_monate`) höchstens 24 Monate ab Abschluss des Fördervertrags.
* **Reihung im Fördercall (`vorgereiht_asymmetrisch`, `vorgereiht_total`):** In den Kategorien C und D gewinnt der niedrigere Förderbedarf je kW
  peak, bei Gleichstand der früher eingelangte Antrag; zwei verschiedene Anträge sind nie gleich gereiht. Ein Antrag mit einem
  Förderbedarf genau in Höhe des höchstzulässigen Fördersatzes wird nicht ausgeschieden (`gleich_hoechstsatz_nicht_ausgeschieden`).

**Annahmen:** (1) Leistungen in Watt peak, Speicher in Wattstunden, Beträge in Cent, ganze Prozent; Rundung: die Zuschüsse werden
abgerundet (das Gesetz nennt keine Rundung). (2) „Bis zu 1 000 kW peak Engpassleistung einer Anlage“ gilt für die Anlage, nicht für den
Standort; bei einer Erweiterung gibt der Aufrufer die Leistung der erweiterten Anlage an (die Kategorie bei einer Erweiterung nennt
das Gesetz nicht). (3) Die Reihenfolge Deckel vor Abschlag ist eine Lesart (Issue #152, teilweise: der Text der Verordnung spricht eher für Abschlag vor Deckel, siehe
`## Rechtsprechung`; keine Rechtsprechung). (4) Der Abschlag
nach Abs 8 beträgt 25 Prozent; die Verordnung kann ihn nach Abs 9 ändern (nicht modelliert), und in den Fällen des Abs 10 entfällt er
„zur Gänze oder teilweise“ (Parameter `prozent`, höchstens 25).

## Nicht modelliert

* Die Fördersätze je kW peak und je kWh (Verordnung nach § 58 EAG), die Höchstsätze der Kategorien C und D, die Fördercalls (mindestens
  zweimal im Jahr, Abs 5 Satz 1), die Mittel von mindestens 60 Millionen Euro im Jahr, die Verschiebung nicht ausgeschöpfter Mittel
  (Abs 13) und die Kürzung nach §§ 7 und 55 Abs 5.
* Die Fälle des Abs 10 Z 3 bis 6, der Zuschlag für innovative Photovoltaikanlagen (Abs 12: bis 30 Prozent, höchstens 45 Prozent des
  Investitionsvolumens) und die Beihilfen nach der Verordnung (EU) Nr. 651/2014.
* Die Antragstellung nach § 55 EAG (nicht gelesen), die Fristen und Verlängerungen nach § 55 Abs 8 und die Rückforderung.
* Der Investitionszuschuss für Wasserkraft, Windkraft und Biomasse (§§ 56a, 57, 57a) und für erneuerbares Gas (§§ 59 bis 63).
* Das Verhältnis zu Förderungen der Länder und zur Nullsteuer (siehe `Steuerfolgen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAG.Investitionszuschuss

open AustrianLawLean.Grundlagen

/-! ## Kategorien und Speicher (Abs 1 bis 3) -/

/-- Die Kategorie der Photovoltaikanlage (§ 56 Abs 3). -/
inductive Kategorie where
  /-- Bis 10 kW peak. -/
  | a
  /-- Über 10 bis 20 kW peak. -/
  | b
  /-- Über 20 bis 100 kW peak. -/
  | c
  /-- Über 100 bis 1 000 kW peak. -/
  | d
  deriving DecidableEq, Repr

/-- § 56 Abs 1 und 3: Die Kategorie nach der Engpassleistung in Watt peak; `none` über 1 000 kW peak (nicht förderfähig nach § 56). -/
def kategorie (leistungWp : Nat) : Option Kategorie :=
  if leistungWp ≤ 10000 then some .a
  else if leistungWp ≤ 20000 then some .b
  else if leistungWp ≤ 100000 then some .c
  else if leistungWp ≤ 1000000 then some .d
  else none

/-- Die Grenzwerte gehören zur unteren Kategorie. -/
theorem kategorie_grenzen :
    kategorie 10000 = some .a ∧ kategorie 10001 = some .b ∧ kategorie 20000 = some .b ∧ kategorie 20001 = some .c ∧
    kategorie 100000 = some .c ∧ kategorie 100001 = some .d ∧ kategorie 1000000 = some .d ∧ kategorie 1000001 = none := by
  decide

/-- § 56 Abs 2: Der Speicher ist zuschussfähig, wenn er mindestens 0,5 kWh je kW peak hat (in Wattstunden je Watt peak: mindestens
    die halbe Anlagenleistung in Wh). -/
def speicherZuschussfaehig (anlageWp speicherWh : Nat) : Bool := decide (anlageWp ≤ 2 * speicherWh)

/-- § 56 Abs 2: Die zuschussfähige Speicherkapazität in Wh: höchstens 50 kWh je Anlage; null, wenn die Untergrenze nicht erreicht ist. -/
def zuschussfaehigeSpeicherWh (anlageWp speicherWh : Nat) : Nat :=
  if speicherZuschussfaehig anlageWp speicherWh then min speicherWh 50000 else 0

/-- Untergrenze: Eine Anlage mit 10 000 W peak braucht mindestens 5 000 Wh; weniger gibt keinen Speicherzuschuss. -/
theorem speicher_untergrenze :
    zuschussfaehigeSpeicherWh 10000 5000 = 5000 ∧ zuschussfaehigeSpeicherWh 10000 4999 = 0 := by
  decide

/-- Zuschussfähig sind höchstens 50 kWh. -/
theorem speicher_hoechstens_50kwh (a s : Nat) : zuschussfaehigeSpeicherWh a s ≤ 50000 := by
  unfold zuschussfaehigeSpeicherWh
  split <;> omega

/-! ## Höhe des Zuschusses (Abs 7, 8, 10) -/

/-- Die Fläche, auf der die Anlage errichtet wird (Abs 8 und 10). -/
inductive Flaeche where
  /-- Weder landwirtschaftlich genutzte Fläche noch Grünland. -/
  | sonstige
  /-- Landwirtschaftlich genutzte Fläche oder Fläche im Grünland (Abs 8). -/
  | landwirtschaftOderGruenland
  /-- Fall des Abs 10: Der Abschlag entfällt zur Gänze oder teilweise; `prozent` ist der verbleibende Abschlag (0 bis 25). -/
  | ausnahme (prozent : Nat)
  deriving DecidableEq, Repr

/-- Der Abschlag in Prozent (Abs 8: 25; in den Fällen des Abs 10 der Parameter, höchstens 25). -/
def abschlagProzent : Flaeche → Nat
  | .sonstige => 0
  | .landwirtschaftOderGruenland => 25
  | .ausnahme p => min p 25

/-- § 56 Abs 7 und 8: Der Investitionszuschuss in Cent. Der Satzbetrag (aus Fördersatz oder Förderbedarf) wird auf 30 Prozent der
    Investitionskosten (ohne Grundstück) gedeckelt (Abs 7), danach um den Abschlag vermindert (Abs 8, Lesart). Abgerundet. -/
def zuschussCent (satzbetragCent investitionCent : Nat) (f : Flaeche) : Nat :=
  min satzbetragCent (3 * investitionCent / 10) * (100 - abschlagProzent f) / 100

/-- Die andere Reihenfolge: zuerst der Abschlag auf den Satzbetrag, dann der Deckel (zum Vergleich, nicht die Lesart des Modells). -/
def abschlagVorDeckel (satzbetragCent investitionCent : Nat) (f : Flaeche) : Nat :=
  min (satzbetragCent * (100 - abschlagProzent f) / 100) (3 * investitionCent / 10)

/-- Der Zuschuss ist im Modell nie mehr als 30 Prozent der Investitionskosten (Abs 7; der Zuschlag für innovative Photovoltaikanlagen nach
    Abs 12 mit bis zu 45 Prozent ist nicht modelliert). -/
theorem zuschuss_hoechstens_30_prozent (s i : Nat) (f : Flaeche) : 10 * zuschussCent s i f ≤ 3 * i := by
  unfold zuschussCent
  have hk : (100 - abschlagProzent f) ≤ 100 := by omega
  have h1 : min s (3 * i / 10) * (100 - abschlagProzent f) ≤ min s (3 * i / 10) * 100 :=
    Nat.mul_le_mul_left _ hk
  have h2 : min s (3 * i / 10) * (100 - abschlagProzent f) / 100 ≤ min s (3 * i / 10) :=
    Nat.div_le_of_le_mul (by omega)
  have h3 : min s (3 * i / 10) ≤ 3 * i / 10 := Nat.min_le_right _ _
  omega

/-- Der Abschlag vermindert den Zuschuss nie gegenüber dem Zuschuss ohne Abschlag. -/
theorem abschlag_mindert (s i : Nat) (f : Flaeche) : zuschussCent s i f ≤ zuschussCent s i .sonstige := by
  have h0 : zuschussCent s i .sonstige = min s (3 * i / 10) := by
    simp [zuschussCent, abschlagProzent]
  rw [h0]
  unfold zuschussCent
  have hk : (100 - abschlagProzent f) ≤ 100 := by omega
  have h1 : min s (3 * i / 10) * (100 - abschlagProzent f) ≤ min s (3 * i / 10) * 100 :=
    Nat.mul_le_mul_left _ hk
  exact Nat.div_le_of_le_mul (by omega)

/-- Zuerst deckeln und dann den Abschlag abziehen ergibt nie mehr als umgekehrt. -/
theorem abschlagVorDeckel_nie_kleiner (s i : Nat) (f : Flaeche) : zuschussCent s i f ≤ abschlagVorDeckel s i f := by
  unfold zuschussCent abschlagVorDeckel
  have hk : (100 - abschlagProzent f) ≤ 100 := by omega
  have h1 : min s (3 * i / 10) * (100 - abschlagProzent f) / 100 ≤ min s (3 * i / 10) :=
    Nat.div_le_of_le_mul (by
      have := Nat.mul_le_mul_left (min s (3 * i / 10)) hk
      omega)
  have h2 : min s (3 * i / 10) * (100 - abschlagProzent f) / 100 ≤ s * (100 - abschlagProzent f) / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.min_le_left _ _))
  have h3 : min s (3 * i / 10) ≤ 3 * i / 10 := Nat.min_le_right _ _
  omega

/-- Ein Beispiel für den Unterschied: Satzbetrag 10 000 Cent, Investition 20 000 Cent, Fläche im Grünland: 4 500 Cent gegen 6 000 Cent. -/
theorem reihenfolge_bedeutet_unterschied :
    zuschussCent 10000 20000 .landwirtschaftOderGruenland = 4500 ∧
    abschlagVorDeckel 10000 20000 .landwirtschaftOderGruenland = 6000 := by
  decide

/-! ## Reihung der Anträge (Abs 6) -/

/-- Ein Förderantrag im Fördercall: Förderbedarf in Cent je kW peak und Zeitpunkt des Einlangens (Ordnungszahl, kleiner heißt früher). -/
structure Antrag where
  /-- Angegebener Förderbedarf in Cent je kW peak (Kategorien C und D). -/
  bedarf : Nat
  /-- Zeitpunkt des Einlangens bei der EAG-Förderabwicklungsstelle (Ordnungszahl). -/
  eingang : Nat
  deriving DecidableEq, Repr

/-- § 56 Abs 6 Satz 1 (Kategorien A und B): nach dem Zeitpunkt des Einlangens. -/
def vorgereihtAB (a b : Antrag) : Bool := decide (a.eingang < b.eingang)

/-- § 56 Abs 6 Sätze 3 und 4 (übrige Kategorien): niedrigerer Förderbedarf zuerst, bei Gleichstand der früher eingelangte Antrag. -/
def vorgereiht (a b : Antrag) : Bool :=
  decide (a.bedarf < b.bedarf) || (decide (a.bedarf = b.bedarf) && decide (a.eingang < b.eingang))

/-- § 56 Abs 6 Satz 5: Übersteigt der angegebene Förderbedarf den höchstzulässigen Fördersatz, ist der Antrag auszuscheiden. -/
def ausgeschieden (hoechstsatzCent : Nat) (a : Antrag) : Bool := decide (hoechstsatzCent < a.bedarf)

/-- Zwei Anträge sind nie wechselseitig vorgereiht. -/
theorem vorgereiht_asymmetrisch (a b : Antrag) (h : vorgereiht a b = true) : vorgereiht b a = false := by
  unfold vorgereiht at *
  simp at h ⊢
  omega

/-- Zwei Anträge, die sich in Förderbedarf oder Zeitpunkt unterscheiden, sind immer in einer Richtung gereiht. -/
theorem vorgereiht_total (a b : Antrag) (h : a ≠ b) : vorgereiht a b = true ∨ vorgereiht b a = true := by
  unfold vorgereiht
  cases a with | mk a1 a2 =>
  cases b with | mk b1 b2 =>
  simp
  by_cases h1 : a1 < b1
  · simp [h1]
  by_cases h2 : b1 < a1
  · simp [h2]
  have e : a1 = b1 := by omega
  subst e
  have : a2 ≠ b2 := by
    intro hh; subst hh; exact h rfl
  omega

/-- Ein Antrag mit einem Förderbedarf genau in Höhe des höchstzulässigen Fördersatzes wird nicht ausgeschieden (§ 56 Abs 6 Satz 5:
    „übersteigt“). (ausgewiesen: entfaltet die Definition) -/
theorem gleich_hoechstsatz_nicht_ausgeschieden (h : Nat) (e : Nat) : ausgeschieden h ⟨h, e⟩ = false := by
  simp [ausgeschieden]

/-! ## Frist zur Inbetriebnahme (Abs 14) -/

/-- § 56 Abs 14: Ende der Frist ab Abschluss des Fördervertrags (gleiche Rechnung wie in `Ausschreibung.fristende`). -/
def inbetriebnahmeBis (leistungWp : Nat) (foerdervertrag : Datum) (verlaengerungMonate : Nat) : Datum :=
  Ausschreibung.fristende leistungWp foerdervertrag verlaengerungMonate

/-- Auch hier höchstens 24 Monate ab dem Abschluss des Fördervertrags. -/
theorem frist_wie_ausschreibung (w v : Nat) :
    Ausschreibung.fristMonate w + min v (Ausschreibung.hoechsteVerlaengerungMonate w) ≤ 24 :=
  Ausschreibung.gesamtfrist_begrenzt w v

/-- § 56 Abs 5 Satz 3: Die Einreichfrist des Fördercalls darf zwei Wochen (14 Tage) nicht unterschreiten. -/
def einreichfristOk (tage : Nat) : Bool := decide (14 ≤ tage)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Zuschuss: Satzbetrag 4 000 Euro (400 000 Cent), Investition 15 000 Euro (1 500 000 Cent): Deckel 30 Prozent gleich 450 000 Cent, der
    Satzbetrag ist niedriger: 400 000 Cent. Mit dem Deckel: Satzbetrag 600 000 Cent: 450 000 Cent. Im Grünland: 337 500 Cent. -/
theorem beispiel_zuschuss :
    zuschussCent 400000 1500000 .sonstige = 400000 ∧ zuschussCent 600000 1500000 .sonstige = 450000 ∧
    zuschussCent 600000 1500000 .landwirtschaftOderGruenland = 337500 ∧
    zuschussCent 600000 1500000 (.ausnahme 10) = 405000 ∧ zuschussCent 600000 1500000 (.ausnahme 40) = 337500 := by
  decide

/-- Beispiele für `zuschuss_hoechstens_30_prozent` und `abschlag_mindert`: der Zuschuss ist 450 000 Cent, das sind 30 Prozent von
    1 500 000 Cent. -/
example : 10 * zuschussCent 600000 1500000 .sonstige = 3 * 1500000 ∧
    zuschussCent 600000 1500000 .landwirtschaftOderGruenland ≤ zuschussCent 600000 1500000 .sonstige := by
  decide

/-- Speicher: 8 kW peak mit 6 kWh (zuschussfähig, 6 000 Wh), mit 3 kWh (nicht), 20 kW peak mit 80 kWh (nur 50 kWh). -/
example : zuschussfaehigeSpeicherWh 8000 6000 = 6000 ∧ zuschussfaehigeSpeicherWh 8000 3000 = 0 ∧
    zuschussfaehigeSpeicherWh 20000 80000 = 50000 := by
  decide

/-- Reihung: 80 Euro je kW peak vor 90 Euro; bei Gleichstand der frühere Antrag; Kategorien A und B nur nach Eingang;
    Ausscheiden bei 101 Euro gegen 100 Euro Höchstsatz. -/
example : vorgereiht ⟨8000, 5⟩ ⟨9000, 1⟩ = true ∧ vorgereiht ⟨9000, 1⟩ ⟨8000, 5⟩ = false ∧
    vorgereiht ⟨8000, 1⟩ ⟨8000, 5⟩ = true ∧ vorgereiht ⟨8000, 5⟩ ⟨8000, 5⟩ = false ∧
    vorgereihtAB ⟨9000, 1⟩ ⟨8000, 5⟩ = true ∧
    ausgeschieden 10000 ⟨10100, 1⟩ = true ∧ ausgeschieden 10000 ⟨10000, 1⟩ = false := by
  decide

set_option maxRecDepth 16384 in
/-- Frist: 20 kW peak, Fördervertrag am 15. Jänner 2027, sechs Monate: 15. Juli 2027; 150 kW peak mit zwölf Monaten Verlängerung: 15. Jänner
    2029; Einreichfrist 13 Tage zu kurz, 14 Tage genügen. -/
example : inbetriebnahmeBis 20000 ⟨2027, 1, 15⟩ 0 = ⟨2027, 7, 15⟩ ∧
    inbetriebnahmeBis 150000 ⟨2027, 1, 15⟩ 12 = ⟨2029, 1, 15⟩ ∧
    einreichfristOk 13 = false ∧ einreichfristOk 14 = true := by
  decide

end AustrianLawLean.EAG.Investitionszuschuss
