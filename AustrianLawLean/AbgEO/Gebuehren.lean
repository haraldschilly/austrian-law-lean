import AustrianLawLean.AbgEO.Einstellung

/-!
# Abgabenexekutionsordnung: Gebühren des Vollstreckungsverfahrens und Verwendung des Verkaufserlöses (§§ 26, 51 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 26 (`NOR40246266`) und
§ 51 (`NOR40218081`). Eine Abfrage mit `--datum 2027-06-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige
Fassung gibt es nicht.

Wer vollstreckt wird, zahlt neben der Abgabe auch das Verfahren: die Pfändungsgebühr, die Versteigerungsgebühr und die
Barauslagen. Das Modul rechnet die beiden Prozentgebühren mit dem Mindestmaß, zeigt, wann die Gebühren wieder wegfallen
(§ 26 Abs 6), und verteilt den Erlös einer Versteigerung (§ 51).

Zitate:
* **§ 26 Abs 1 AbgEO:** „Der Abgabenschuldner hat für Amtshandlungen des Vollstreckungsverfahrens nachstehende Gebühren zu
  entrichten: a) Die Pfändungsgebühr anläßlich einer Pfändung im Ausmaß von 1% vom einzubringenden Abgabenbetrag; wird jedoch
  an Stelle einer Pfändung lediglich Bargeld abgenommen, dann nur 1% vom abgenommenen Geldbetrag. b) Die Versteigerungsgebühr
  anläßlich einer Versteigerung (eines Verkaufes) im Ausmaß von 1½% vom einzubringenden Abgabenbetrag. Das Mindestmaß dieser
  Gebühren beträgt 10 Euro.“
* **§ 26 Abs 2 AbgEO:** „Die im Abs. 1 genannten Gebühren sind auch dann zu entrichten, wenn die Amtshandlung erfolglos
  verlief oder nur deshalb unterblieb, weil der Abgabenschuldner die Schuld erst unmittelbar vor Beginn der Amtshandlung an den
  Vollstrecker bezahlt hat.“
* **§ 26 Abs 3 AbgEO** (Satz 1): „Außer den gemäß Abs. 1 zu entrichtenden Gebühren hat der Abgabenschuldner auch die durch die
  Vollstreckungsmaßnahmen verursachten Barauslagen zu ersetzen.“
* **§ 26 Abs 5 AbgEO:** „Gebühren und Auslagenersätze werden mit Beginn der jeweiligen Amtshandlung fällig und können
  gleichzeitig mit dem einzubringenden Abgabenbetrag vollstreckt werden; sie sind mit Bescheid festzusetzen, wenn sie nicht
  unmittelbar aus einem Verkaufserlös beglichen werden (§ 51).“
* **§ 26 Abs 6 AbgEO:** „Im Falle einer Einstellung nach § 13 Abs. 2, § 14 Abs. 2 oder § 16 Abs. 1 Z 2, 3, 4 oder 7 sind
  Gebührenfestsetzungen gemäß Abs. 1 und 3 aufzuheben.“
* **§ 51 Abs 1 AbgEO:** „Aus dem bei der Versteigerung erzielten Erlöse, einschließlich der gemäß § 40 oder § 50 verfallenen
  Sicherheit, abzüglich der Versteigerungs- und Schätzungskosten hat die Abgabenbehörde zunächst die Gebühren und Kosten des
  abgabenbehördlichen Vollstreckungsverfahrens (§ 26) zu berichtigen und den Rest auf die Abgabenforderung zu verrechnen;
  hierüber ist dem Abgabenschuldner ein Bescheid zuzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §26" --gericht Vwgh --text` (die ersten zehn von 40 Rechtssätzen); Verwaltungsrecht, daher
VwGH.
* **VwGH 96/15/0044** (ECLI:AT:VWGH:2000:1996150044.X01), im Wortlaut: „Die Pfändungsgebühr ist eine reine Amtshandlungsgebühr.
  Sie wird insbesondere wegen der der Behörde bei Durchführung der Pfändung auflaufenden Kosten erhoben und sie ist sohin
  auch dann zu entrichten, wenn die durchgeführte Amtshandlung zu keiner Pfändung führte, sei es, daß keine pfändbaren
  Gegenstände vorgefunden oder der Schuldner nicht angetroffen wurde“.
* **VwGH 96/15/0044** (ECLI:AT:VWGH:2000:1996150044.X07), im Wortlaut: „Eine Exekution, die wegen des Zutreffens der
  Voraussetzungen nach § 16 Z 6 AbgEO nicht durchgeführt bzw fortgesetzt werden durfte, ist einer "erfolglos verlaufenen"
  Exekution iSd § 26 Abs 2 AbgEO nicht gleichzusetzen.“
* **VwGH 96/15/0044** (ECLI:AT:VWGH:2000:1996150044.X03), im Wortlaut: „Wenn im Hinblick auf § 16 AbgEO von der Durchführung
  oder Fortsetzung einer Exekution Abstand zu nehmen wäre, liegen ungeeignete Vollstreckungsmaßnahmen vor und ist ein Anspruch
  auf Gebühren iSd § 26 AbgEO nicht gegeben“.
* **VwGH 2006/15/0189** (ECLI:AT:VWGH:2006:2006150189.X01), im Wortlaut: „Ein Bescheid nach § 26 AbgEO verletzt die
  Abgabenschuldnerin nicht in ihrem Recht auf Aussetzung der Einhebung nach § 212a BAO.“

**Anwendung (nicht im Wortlaut der Rechtssätze):** Der Rechtssatz von 2000 betrifft die Fassung vor BGBl. I Nr. 108/2022; siehe
`## Spannungen

### Pfändungsgebühr: Rechtssatz zur früheren Fassung lässt sie bei Einstellung wegen fehlenden Ertrags entfallen, Abs 6 nennt Z 6 nicht
**Art:** Höchstgericht

**Wortlaut:** § 26 Abs 6 AbgEO: „Im Falle einer Einstellung nach § 13 Abs. 2, § 14 Abs. 2 oder § 16 Abs. 1 Z 2, 3, 4 oder 7 sind
Gebührenfestsetzungen gemäß Abs. 1 und 3 aufzuheben.“ (`NOR40246266`; Z 6 steht nicht in der Aufzählung). Bis zum 19. Juli 2022
regelte Abs 6 etwas anderes, nämlich die nachträgliche Herabsetzung der Abgabenschuld (RIS, Fassung vom 1. 1. 2022, `NOR40218062`).

**Rechtsprechung:** VwGH 96/15/0044, 24. 2. 2000 (RS X03): „Die Gebührenpflicht entfällt, wenn sich die Exekution (nachträglich)
als unzulässig erweist, weil bei ihrer Durchführung oder Fortsetzung ein Einstellungsgrund im Sinne des § 16 AbgEO nicht beachtet
wurde.“ Zur Begründung nennt der Rechtssatz, dass nach § 16 „in den dort aufgezählten Fällen die Vollstreckung unter gleichzeitiger
Aufhebung aller bis dahin vollzogenen Vollstreckungsakte“ einzustellen sei und daraus „abzuleiten“ sei, „dass gegebenenfalls auch
bereits aufgelaufene Gebühren und Barauslagen entfallen“. Zu Z 6 (RS X07): „Eine Exekution, die wegen des Zutreffens der
Voraussetzungen nach § 16 Z 6 AbgEO nicht durchgeführt bzw fortgesetzt werden durfte, ist einer "erfolglos verlaufenen" Exekution
iSd § 26 Abs 2 AbgEO nicht gleichzusetzen.“ Der Rechtssatz stammt aus der Zeit vor der Neufassung durch BGBl. I Nr. 108/2022. Nach
dem geltenden § 16 Abs 2 hebt die Einstellung nach Z 6 nur noch die Pfändungspfandrechte auf, nicht mehr alle Vollstreckungsakte;
ob der Rechtssatz seither für Z 6 weiter gilt, ist nicht entschieden (im RIS nicht gefunden).

**Modell:** `gebuehrenNachWortlaut` folgt dem Wortlaut (Z 6 ist nicht genannt, die Gebühr bleibt: Lesart, Umkehrschluss),
`gebuehrenNachRechtsprechung` dem Rechtssatz in seinem Wortlaut (bei Z 6 entfällt sie, aber nur, wenn der Grund schon bei der
Amtshandlung bestand: Parameter `grundBestandBeiAmtshandlung`); `spannung_z6` zeigt den Unterschied an einem Beispiel. Das Modell
entscheidet nicht, welche Fassung gilt.

## Annahmen und Lesarten

* **Rundung:** Das Gesetz sagt nicht, wie ein Prozentbetrag auf Cent zu runden ist. Das Modell rundet auf ganze Cent ab (Lesart; keine
  Rechtsprechung gefunden). Beträge in Cent.
* **Bemessungsgrundlage:** „einzubringenden Abgabenbetrag“ nimmt das Modell als Parameter; ob Nebengebühren und frühere Gebühren
  mitzählen, entscheidet der Aufrufer.
* Der Erlös ist in `verwendung` ein Nat-Betrag; sind die Versteigerungs- und Schätzungskosten höher als der Erlös, ist der verteilbare
  Betrag null. Was mit einem Rest über der Forderung geschieht, regelt § 51 nicht; das Modell führt ihn als `nichtVerwendet`.

## Nicht modelliert

* Barauslagen (§ 26 Abs 3), die Festsetzung mit Bescheid (Abs 5), die Gebührenpflicht bei erfolgloser Amtshandlung im Einzelnen (Abs 2; hier
  nur durch den Parameter, dass überhaupt eine Amtshandlung stattfand), das Gebührenverfahren für Sicherstellung (§ 78 Abs 3).
* Die Rechte Dritter am Erlös (§ 51 Abs 3), die Verwendung eines auf andere Art erzielten Erlöses (§ 51 Abs 2) und die
  Verteilung unter mehreren Abgabengläubigern (§ 2 Abs 2 lit e).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Gebuehren

open AustrianLawLean.AbgEO.Einstellung

/-- Das Mindestmaß der Gebühren: 10 Euro (§ 26 Abs 1 letzter Satz), in Cent. -/
def mindestmass : Nat := 1000

/-- Pfändungsgebühr nach § 26 Abs 1 lit a, erster Fall: 1 % vom einzubringenden Abgabenbetrag (Cent, auf Cent abgerundet),
    mindestens 10 Euro. -/
def pfaendungsgebuehr (einzubringen : Nat) : Nat := max mindestmass (einzubringen / 100)

/-- Gebühr nach § 26 Abs 1 lit a, zweiter Fall: Wird an Stelle einer Pfändung lediglich Bargeld abgenommen, 1 % vom abgenommenen
    Geldbetrag (mindestens 10 Euro). -/
def bargeldgebuehr (abgenommen : Nat) : Nat := max mindestmass (abgenommen / 100)

/-- Versteigerungsgebühr nach § 26 Abs 1 lit b: 1½ % vom einzubringenden Abgabenbetrag (Cent, auf Cent abgerundet), mindestens
    10 Euro. -/
def versteigerungsgebuehr (einzubringen : Nat) : Nat := max mindestmass (einzubringen * 3 / 200)

/-- Beispiele zur Pfändungsgebühr: bei 500,00 Euro 10,00 Euro (Mindestmaß), bei 1 000,00 Euro genau 10,00 Euro, bei 1 001,00 Euro
    10,01 Euro, bei 5 000,00 Euro 50,00 Euro. -/
theorem pfaendung_beispiele :
    pfaendungsgebuehr 50000 = 1000 ∧ pfaendungsgebuehr 100000 = 1000 ∧ pfaendungsgebuehr 100100 = 1001 ∧
    pfaendungsgebuehr 500000 = 5000 := by
  decide

/-- Grenze des Mindestmaßes (Pfändungsgebühr): Bei 999,99 Euro (99 999 Cent) greift das Mindestmaß (1 000), bei 1 000,00 Euro ist
    der Prozentbetrag genau gleich, bei 1 000,99 Euro 1 000 (abgerundet), bei 1 001,00 Euro 1 001. -/
theorem gebuehren_mindestmass :
    pfaendungsgebuehr 99999 = 1000 ∧ pfaendungsgebuehr 100000 = 1000 ∧ pfaendungsgebuehr 100099 = 1000 ∧
    pfaendungsgebuehr 100100 = 1001 := by
  decide

/-- Beispiele zur Versteigerungsgebühr: bei 500,00 Euro 10,00 Euro (Mindestmaß, 1,5 % wären 7,50 Euro), bei 1 000,00 Euro
    15,00 Euro, bei 5 000,00 Euro 75,00 Euro, bei 666,67 Euro (66 667 Cent) 10,00 Euro, bei 668,00 Euro (66 800 Cent) 10,02 Euro. -/
theorem versteigerung_beispiele :
    versteigerungsgebuehr 50000 = 1000 ∧ versteigerungsgebuehr 100000 = 1500 ∧ versteigerungsgebuehr 500000 = 7500 ∧
    versteigerungsgebuehr 66667 = 1000 ∧ versteigerungsgebuehr 66800 = 1002 := by
  decide

/-- Beispiele zur Bargeldabnahme: Bei 300,00 Euro abgenommenen Geldes 10,00 Euro (Mindestmaß); bei 2 500,00 Euro 25,00 Euro; die
    Gebühr rechnet vom abgenommenen Betrag, nicht vom einzubringenden (bei 50 000,00 Euro einzubringen wäre die Pfändungsgebühr
    500,00 Euro). -/
theorem bargeld_beispiele :
    bargeldgebuehr 30000 = 1000 ∧ bargeldgebuehr 250000 = 2500 ∧ pfaendungsgebuehr 5000000 = 50000 := by
  decide

/-- Befund: Keine der drei Gebühren liegt je unter dem Mindestmaß von 10 Euro. -/
theorem nie_unter_mindestmass (b : Nat) :
    mindestmass ≤ pfaendungsgebuehr b ∧ mindestmass ≤ bargeldgebuehr b ∧ mindestmass ≤ versteigerungsgebuehr b := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [pfaendungsgebuehr, bargeldgebuehr, versteigerungsgebuehr] <;>
    exact Nat.le_max_left _ _

/-- Befund: Die Versteigerungsgebühr ist nie niedriger als die Pfändungsgebühr vom selben Betrag (1½ % gegen 1 %, jeweils mit dem
    gleichen Mindestmaß). -/
theorem versteigerung_nie_unter_pfaendung (b : Nat) : pfaendungsgebuehr b ≤ versteigerungsgebuehr b := by
  unfold pfaendungsgebuehr versteigerungsgebuehr
  have : b / 100 ≤ b * 3 / 200 := by omega
  omega

/-- Befund: Je höher der einzubringende Betrag, desto höher (nie niedriger) die Pfändungsgebühr. -/
theorem pfaendungsgebuehr_monoton {a b : Nat} (h : a ≤ b) : pfaendungsgebuehr a ≤ pfaendungsgebuehr b := by
  unfold pfaendungsgebuehr
  have : a / 100 ≤ b / 100 := Nat.div_le_div_right h
  omega

/-! ## Wann die Gebühren wegfallen (§ 26 Abs 6) -/

/-- Ergebnis für eine festgesetzte Gebühr. -/
inductive Gebuehren where
  /-- Die Gebührenfestsetzung bleibt bestehen. -/
  | bleiben
  /-- Die Gebührenfestsetzung ist aufzuheben. -/
  | aufgehoben
  deriving DecidableEq, Repr

/-- § 26 Abs 6 AbgEO nach dem Wortlaut: aufzuheben bei Einstellung nach § 13 Abs 2, § 14 Abs 2 oder § 16 Abs 1 Z 2, 3, 4 oder 7. -/
def gebuehrenNachWortlaut : Grund → Gebuehren
  | .einwendungGegenTitel => .aufgehoben
  | .widerspruchDritter => .aufgehoben
  | .titelZuUnrecht => .aufgehoben
  | .entzogeneSache => .aufgehoben
  | .gemeindeUnzulaessig => .aufgehoben
  | .keinTitel => .aufgehoben
  | .getilgt => .bleiben
  | .insolvenzanfechtung => .bleiben
  | .ertragNichtUeberKosten => .bleiben
  | .auslandstitelAufgehoben => .bleiben
  | .abloese => .bleiben
  | .einwendungGegenAnspruch => .bleiben

/-- Wie der Wortlaut, aber nach VwGH 96/15/0044 (RS X03, X07): Der Gebührenanspruch entfällt auch, wenn die Vollstreckung wegen des
    Einstellungsgrundes Z 6 (kein Ertrag über den Kosten) gar nicht durchgeführt werden durfte, also nur, wenn dieser Grund schon bei
    der Amtshandlung bestand (`grundBestandBeiAmtshandlung`; bestand er erst später, ist der Rechtssatz nicht einschlägig und es
    bleibt beim Wortlaut). Anwendung des Rechtssatzes zur früheren Fassung, siehe Kopf. -/
def gebuehrenNachRechtsprechung (g : Grund) (grundBestandBeiAmtshandlung : Bool) : Gebuehren :=
  match g with
  | .ertragNichtUeberKosten => if grundBestandBeiAmtshandlung then .aufgehoben else .bleiben
  | _ => gebuehrenNachWortlaut g

/-- Befund: Die Fälle, die § 26 Abs 6 nennt (nach dem Wortlaut), sind genau die Gründe, bei denen alle Vollstreckungsakte aufgehoben
    werden. Dass die Gebühr in allen übrigen Fällen bleibt, ist der Umkehrschluss (Lesart), siehe Kopf. -/
theorem gebuehren_aufgehoben_gdw_alle_akte (g : Grund) :
    gebuehrenNachWortlaut g = .aufgehoben ↔ g.folge = .alleVollstreckungsakte := by
  cases g <;> simp [gebuehrenNachWortlaut, Grund.folge]

/-- Beide Ausgänge kommen vor (Wortlaut). -/
theorem aufhebung_beispiele :
    gebuehrenNachWortlaut .keinTitel = .aufgehoben ∧ gebuehrenNachWortlaut .getilgt = .bleiben := by
  decide

/-- Spannung zu Z 6 (siehe Kopf): Nach dem Wortlaut bleibt die Gebühr, nach dem Rechtssatz (zur früheren Fassung) entfällt sie, wenn der
    Grund schon bei der Amtshandlung bestand; bestand er erst später, bleibt sie auch nach dem Rechtssatz; in allen anderen Fällen
    stimmen beide überein. -/
theorem spannung_z6 :
    gebuehrenNachWortlaut .ertragNichtUeberKosten = .bleiben ∧
    gebuehrenNachRechtsprechung .ertragNichtUeberKosten true = .aufgehoben ∧
    gebuehrenNachRechtsprechung .ertragNichtUeberKosten false = .bleiben ∧
    (∀ g b, g ≠ .ertragNichtUeberKosten → gebuehrenNachRechtsprechung g b = gebuehrenNachWortlaut g) := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  intro g b hg
  cases g <;> simp_all [gebuehrenNachRechtsprechung]

/-! ## Verwendung des Erlöses (§ 51 Abs 1) -/

/-- Verteilung des Erlöses nach § 51 Abs 1. -/
structure Verteilung where
  /-- Für Gebühren und Kosten des Vollstreckungsverfahrens (§ 26). -/
  aufGebuehren : Nat
  /-- Auf die Abgabenforderung verrechnet. -/
  aufForderung : Nat
  /-- Rest, über dessen Verwendung § 51 nichts sagt. -/
  nichtVerwendet : Nat
  deriving DecidableEq, Repr

/-- § 51 Abs 1 AbgEO: Aus dem Erlös (samt verfallener Sicherheit) abzüglich der Versteigerungs- und Schätzungskosten werden
    zunächst die Gebühren und Kosten des Vollstreckungsverfahrens berichtigt, der Rest wird auf die Abgabenforderung
    verrechnet. Beträge in Cent. -/
def verwendung (erloes versteigerungsUndSchaetzkosten gebuehrenUndKosten forderung : Nat) : Verteilung :=
  let netto := erloes - versteigerungsUndSchaetzkosten
  let g := min netto gebuehrenUndKosten
  let f := min (netto - g) forderung
  { aufGebuehren := g, aufForderung := f, nichtVerwendet := netto - g - f }

/-- Beispiele: Erlös 1 200,00 Euro, Versteigerungs- und Schätzungskosten 100,00 Euro, Gebühren und Kosten 150,00 Euro, Forderung
    5 000,00 Euro: 150,00 Euro für die Gebühren, 950,00 Euro auf die Forderung, kein Rest. Bei einer Forderung von 500,00 Euro:
    500,00 Euro auf die Forderung, 450,00 Euro Rest. Bei einem Erlös von 200,00 Euro (netto 100,00 Euro) und Gebühren von 150,00
    Euro: 100,00 Euro für die Gebühren, nichts für die Forderung. -/
theorem erloes_beispiele :
    verwendung 120000 10000 15000 500000 = ⟨15000, 95000, 0⟩ ∧
    verwendung 120000 10000 15000 50000 = ⟨15000, 50000, 45000⟩ ∧
    verwendung 20000 10000 15000 500000 = ⟨10000, 0, 0⟩ := by
  decide

/-- Befund: Die Abgabenforderung bekommt nur etwas, wenn die Gebühren und Kosten voll gedeckt sind. -/
theorem gebuehren_vor_forderung (e v g f : Nat) (h : 0 < (verwendung e v g f).aufForderung) :
    (verwendung e v g f).aufGebuehren = g := by
  simp only [verwendung] at h ⊢
  omega

/-- Befund: Es wird nie mehr verteilt, als der Erlös hat. -/
theorem verteilt_le_erloes (e v g f : Nat) :
    (verwendung e v g f).aufGebuehren + (verwendung e v g f).aufForderung ≤ e := by
  simp only [verwendung]
  omega

/-- Befund: Mehr Erlös (bei gleichen Kosten) ändert nichts zu Lasten der Forderung: Was auf die Forderung geht, sinkt nie. -/
theorem forderung_monoton (e1 e2 v g f : Nat) (h : e1 ≤ e2) :
    (verwendung e1 v g f).aufForderung ≤ (verwendung e2 v g f).aufForderung := by
  simp only [verwendung]
  omega

end AustrianLawLean.AbgEO.Gebuehren
