import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Ansprüche bei Dienstverhinderung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 60 (`LSB40000677`) und
§ 41c (`LSB40017762`), sowie Landesbediensteten-Gehaltsgesetz (LB-GG), Gesetzesnummer 20000985, § 2 (`LSB40017660`),
§ 21 (`LSB40027971`), § 44 (`LSB40024246`), Abruf vom 26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zwei Rechtsgrundlagen.** § 60 L-VBG steht im 8. Abschnitt, den § 41c nur auf früh begründete Dienstverhältnisse ohne Option
anwendet; für die anderen gilt § 21 LB-GG.

Zitate:
* **§ 41c** (`LSB40017762`): „Soweit im Folgenden nicht anderes bestimmt wird, ist dieser Abschnitt auf Vertragsbedienstete
  anzuwenden, deren Dienstverhältnis zum Land vor dem 1. Jänner 2016 begründet worden ist und die keine wirksame Erklärung gemäß
  § 44 des Landesbediensteten-Gehaltsgesetzes (LB-GG) abgeben haben.“
* **§ 2 Abs 1 Z 1 LB-GG** (`LSB40017660`): „Vertragsbedienstete, die ab dem 1. Jänner 2016 ein dem
  Landes-Vertragsbedienstetengesetz 2000 (L-VBG) unterliegendes Dienstverhältnis begründen“.
* **§ 21 Abs 1 LB-GG** (`LSB40027971`): „Ist die oder der Vertragsbedienstete nach Antritt des Dienstes durch Unfall oder Krankheit
  an der Dienstleistung verhindert“ (ohne Wartezeit von 14 Tagen; die Zeiträume von 42, 91 und 182 Kalendertagen und die Abs 2
  bis 9 entsprechen § 60).
* **§ 60 Abs 1** (`LSB40000677`): „Ist der Vertragsbedienstete nach Antritt des Dienstes durch Unfall oder frühestens 14 Tage nach
  Dienstantritt durch Krankheit an der Dienstleistung verhindert, ohne dass er die Verhinderung vorsätzlich oder durch grobe
  Fahrlässigkeit herbeigeführt hat, behält er den Anspruch auf das Monatsentgelt und die Kinderzulage bis zur Dauer von 42
  Kalendertagen, wenn aber das Dienstverhältnis fünf Jahre gedauert hat, bis zur Dauer von 91 Kalendertagen und bei einer Dauer
  von zehn Jahren und mehr bis zur Dauer von 182 Kalendertagen.“
* **Abs 2**: bei einer Gesundheitsschädigung, „für die der Vertragsbedienstete eine Rente nach dem Kriegsopferversorgungsgesetz
  1957 oder dem Opferfürsorgegesetz bezieht“, und bei Minderung der Erwerbsfähigkeit „von mindestens 50 %“ werden die auf solche Schädigungen zurückzuführenden
  Verhinderungen „nur zu zwei Drittel“, bei „mindestens 70 %“ „nur zur Hälfte auf die im Abs. 1 angeführten Zeiträume angerechnet“.
* **Abs 3**: „Dauert die Dienstverhinderung über die in den Abs. 1 und 2 bestimmten Zeiträume hinaus an, gebührt den
  Vertragsbediensteten für die gleichen Zeiträume die Hälfte des Monatsentgeltes und der Kinderzulage.“
* **Abs 5**: „Tritt innerhalb von sechs Monaten nach Wiederantritt des Dienstes abermals eine Dienstverhinderung durch Krankheit
  oder infolge desselben Unfalles ein, gilt sie als Fortsetzung der früheren Dienstverhinderung.“
* **Abs 7**: „Wird der Vertragsbedienstete nach wenigstens einmonatiger Dienstleistung durch andere wichtige, seine Person
  betreffende Gründe ohne sein Verschulden an der Dienstleistung verhindert, gebühren ihm das Monatsentgelt und die Kinderzulage
  für die ersten 15 Kalendertage in voller Höhe, für weitere 15 Kalendertage in halber Höhe.“
* **Abs 8**: Während der Beschäftigungsverbote keine Bezüge, wenn die Barleistungen „die Höhe der vollen Bezüge erreichen“; sonst
  eine Ergänzung „höchstens jedoch im Ausmaß von 49 % der Bezüge“.
* **Abs 9**: „Haben Dienstverhinderungen wegen Unfall oder Krankheit oder aus den Gründen des Abs. 7 ein Jahr gedauert, endet das
  Dienstverhältnis mit Ablauf dieser Frist, es sei denn, dass vorher seine Fortsetzung vereinbart wurde.“ „Erfolgt die
  nachweisliche Verständigung später, endet das Dienstverhältnis drei Monate nach dieser Verständigung, wenn der
  Vertragsbedienstete bis dahin den Dienst nicht wieder angetreten hat und vor Ablauf dieser Frist auch keine Verlängerung des
  Dienstverhältnisses vereinbart worden ist.“

## Geltungsbeginn

§ 60 steht im Wortlaut der gelesenen Fassungen (2016, 2019, 2021, 2026) unverändert, gültig seit 1. 1. 2000. Nach § 87 Abs 34
(LGBl. Nr. 68/2026) entfällt er mit 1. 7. 2027. § 21 LB-GG gilt seit 1. 1. 2016; seine frühere Fassung (2017, 2021) nannte als
fortgezahlt nur Monatseinkommen und Kinderzulage, die Zeiträume waren dieselben. `stufe` und `endeNachEinemJahr` nehmen den Tag des Beginns bzw. des Ablaufs und
geben vor dem 1. 1. 2000 und nach dem 30. 6. 2027 `none`.

## Rechtsprechung

* OGH 17. 12. 2018, 9 ObA 86/18i (`ECLI:AT:OGH0002:2018:009OBA00086.18I.1217.000`), zu § 60 Abs 9 L-VBG und § 8a BEinstG: Die
  Zugehörigkeit zu den begünstigten Behinderten wirkte erst ab der Antragstellung, die nach dem Zeitpunkt lag, zu dem der
  Behindertenausschuss spätestens zu verständigen gewesen wäre; die unterlassene Verständigung schob das Ende nicht hinaus
  (`ausschuss_antrag_zu_spaet`). Ob die übrigen Voraussetzungen des Endes vorlagen, ließ der OGH offen.

Abfragen vom 26. 12. 2026: ‚L-VBG §60‘ (Justiz, Rechtssätze) ohne Treffer; Entscheidungstexte mit ‚Salzburger
Landes-Vertragsbedienstetengesetz UND Dienstverhinderung‘: nur 9 ObA 86/18i.

## Lesarten

* **Wirksame Option.** Eine Erklärung nach § 44 LB-GG wird mit dem Monatsersten nach dem Einlangen wirksam (rückwirkend nur nach
  Abs 2 Satz 2); der Tag des Wirksamwerdens ist Eingabe. Maßgeblich ist der Stand beim Eintritt der Verhinderung.
* **Vierzehn Tage.** ‚Frühestens 14 Tage nach Dienstantritt‘ heißt: ab dem Tag des Dienstantritts plus 14.
* **Dienstdauer.** Fünf und zehn Jahre sind 60 und 120 volle Monate beim Eintritt der Verhinderung; wird die Stufe während der
  Verhinderung erreicht, sagt der Text nichts, das Modell rechnet den Stand beim Eintritt.
* **Rechtzeitige Verständigung.** ‚Spätestens drei Monate vor Ablauf‘ lässt sich vom Ablauf zurück oder von der Verständigung
  vorwärts zählen; beides wird gerechnet, und wo das Ergebnis davon abhängt, ist es `none` (Ablauf 28. 2., Verständigung
  30. 11., Dienst wieder angetreten).
* **Beginn vor dem Dienstantritt.** ‚Nach Antritt des Dienstes‘: Eine vorher begonnene Verhinderung, die in den Dienst
  hineinreicht, beantwortet das Modell nicht.
* **Krankheit vor dem 14. Tag.** Dauert sie darüber hinaus, ist offen, ob der Anspruch ab dem 14. Tag entsteht (`none`).
* **Dienstmonate.** Die Eingabe lässt Zeiten eines Karenzurlaubs weg (§ 36 Abs 1; Ausnahmen Abs 2 bis 4) und zählt nur nach
  § 60 die Zeiten des Abs 10 mit; § 21 LB-GG hat keinen solchen Absatz.
* **Kuraufenthalt.** Eine Dienstbefreiung nach § 40 gilt als Abwesenheit durch Krankheit (§ 40 Abs 4).
* **Zwei Drittel.** Bei Abs 2 Z 1 und 2 bleibt der n-te Tag im vollen Bezug, solange der angerechnete Teil den Zeitraum nicht
  übersteigt.
* **Sechs Monate.** Abs 5: Der Tag sechs Monate nach dem Wiederantritt liegt noch innerhalb.
* **Verspätete Verständigung.** Ohne Verständigung endet das Dienstverhältnis nach Abs 9 nicht (‚endet drei Monate nach dieser
  Verständigung‘).

## Befunde

* Für Dienstverhältnisse ab 2016 gilt nicht § 60, sondern § 21 LB-GG ohne die Wartezeit von 14 Tagen (`rechtsgrundlage_grenzen`,
  `wartezeit_krankheit`).

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* Die Zulagen, die nach § 21 LB-GG neben Monatseinkommen und Kinderzulage fortgezahlt werden.
* Abs 4 (Ende der Ansprüche mit dem Dienstverhältnis), Abs 6 (Ermessensleistung beim Dienstunfall).
* § 60 Abs 10 (Anrechnung früherer Dienstzeiten): siehe `SbgLVBG.Kuendigung.fristMitAnrechnung`.
* § 21 (Meldung und ärztliche Untersuchung), die Lohnfortzahlung nach dem Angestellten- oder Entgeltfortzahlungsgesetz.
* Unterbrechungen beim Berechnen der Jahresfrist des Abs 9 (der Tag des Ablaufs ist Eingabe).
-/

-- Modultabelle: § 60 L-VBG 2000 und § 21 LB-GG (Entgelt bei Krankheit und Unfall, andere Verhinderungen, Mutterschutz, Ende nach einem Jahr) | `sbg_stufe_grenzen`, `ausschuss_antrag_zu_spaet`

namespace AustrianLawLean.SbgLVBG.Dienstverhinderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 60: Höhe des Monatsentgelts und der Kinderzulage an einem Tag der Verhinderung. -/
inductive Bezug where
  /-- Voller Bezug. -/
  | voll
  /-- Halber Bezug. -/
  | halb
  /-- Kein Anspruch nach § 60 Abs 1 bis 3 und 7. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 60 Abs 1: Dauer in Kalendertagen nach den vollen Monaten des Dienstverhältnisses. -/
def zeitraumTage (dienstmonate : Nat) : Nat :=
  if 120 ≤ dienstmonate then 182 else if 60 ≤ dienstmonate then 91 else 42

/-- § 60 Abs 2: Minderung der Erwerbsfähigkeit durch die Schädigung, um die es bei der Verhinderung geht. -/
inductive Schaedigung where
  /-- Keine Rente nach dem Kriegsopferversorgungsgesetz 1957 oder dem Opferfürsorgegesetz, Minderung unter 50 %, oder die
  Verhinderung folgt nicht aus dieser Schädigung. -/
  | keine
  /-- Solche Rente, Minderung mindestens 50 %, unter 70 %: Anrechnung zu zwei Dritteln. -/
  | abFuenfzig
  /-- Solche Rente, Minderung mindestens 70 %: Anrechnung zur Hälfte. -/
  | abSiebzig
  deriving DecidableEq, Repr

/-- § 60 Abs 1 bis 3: Liegt der `n`-te Kalendertag (ab 1) innerhalb von `k` Zeiträumen? -/
def innerhalb (s : Schaedigung) (zeitraum k n : Nat) : Bool :=
  match s with
  | .keine => decide (n ≤ k * zeitraum)
  | .abFuenfzig => decide (n * 2 ≤ k * zeitraum * 3)
  | .abSiebzig => decide (n ≤ k * zeitraum * 2)

/-- § 60 Abs 1 bis 3: Bezug am `n`-ten Tag einer Verhinderung durch Krankheit oder Unfall ohne Vorsatz und grobe Fahrlässigkeit.
`n` zählt die Tage früherer Verhinderungen mit, die nach Abs 5 als Fortsetzung gelten. -/
def bezugAmTag (s : Schaedigung) (dienstmonate n : Nat) : Bezug :=
  if innerhalb s (zeitraumTage dienstmonate) 1 n then .voll
  else if innerhalb s (zeitraumTage dienstmonate) 2 n then .halb
  else .keiner

/-- Welche Bestimmung die Ansprüche regelt. -/
inductive Rechtsgrundlage where
  /-- § 60 L-VBG: Beginn vor 2016, keine wirksame Option. -/
  | lvbg60
  /-- § 21 LB-GG: Beginn ab 2016 oder wirksame Option. -/
  | lbgg21
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 1 LB-GG: ab diesem Dienstbeginn gilt das LB-GG. -/
def inkraftLbgg : Datum := ⟨2016, 1, 1⟩

/-- § 41c L-VBG, § 2 Abs 1 und § 44 LB-GG: Rechtsgrundlage am Tag `tag`; `optionWirksamAb` ist der Tag, ab dem eine
Optionserklärung wirkt. -/
def rechtsgrundlage (dienstantritt : Datum) (optionWirksamAb : Option Datum) (tag : Datum) : Rechtsgrundlage :=
  if Datum.le inkraftLbgg dienstantritt then .lbgg21
  else match optionWirksamAb with
    | some o => if Datum.le o tag then .lbgg21 else .lvbg60
    | none => .lvbg60

/-- Ist die Verhinderung früh genug? Nur § 60 L-VBG verlangt bei Krankheit 14 Tage nach dem Dienstantritt. -/
def anspruchBeginnt (g : Rechtsgrundlage) (unfall : Bool) (dienstantritt verhinderung : Datum) : Bool :=
  if unfall || g = .lbgg21 then Datum.le dienstantritt verhinderung
  else Datum.le (Datum.plusTage dienstantritt 14) verhinderung

/-- § 60 Abs 1 bis 3 L-VBG bzw § 21 Abs 1 bis 3 LB-GG mit Verschulden und Stichtag. `none`: Verhinderung vor dem 1. 1. 2000 oder nach dem 30. 6. 2027. -/
def stufe (verhinderung dienstantritt : Datum) (optionWirksamAb : Option Datum) (unfall : Bool) (vorsatzOderGrob : Wertung) (s : Schaedigung)
    (dienstmonate n : Nat) : Option (Option Bezug) :=
  if Datum.lt verhinderung ⟨2000, 1, 1⟩ || Datum.lt ⟨2027, 6, 30⟩ verhinderung then none
  else some <|
    if !anspruchBeginnt (rechtsgrundlage dienstantritt optionWirksamAb verhinderung) unfall dienstantritt verhinderung then
      -- dauert eine zu früh begonnene Verhinderung über die Grenze hinaus an, ist offen, ob dann der Anspruch beginnt
      let grenze := if unfall || rechtsgrundlage dienstantritt optionWirksamAb verhinderung = .lbgg21 then dienstantritt
        else Datum.plusTage dienstantritt 14
      if Datum.le grenze (Datum.plusTage verhinderung (n - 1)) then none else some .keiner
    else match vorsatzOderGrob with
      | .ja => some .keiner
      | .nein => some (bezugAmTag s dienstmonate n)
      | .offen => if bezugAmTag s dienstmonate n = .keiner then some .keiner else none

/-- § 60 Abs 5: Gilt die neue Verhinderung als Fortsetzung (gleiche Krankheitsgruppe: Krankheit oder derselbe Unfall)? -/
def istFortsetzung (wiederantritt neu : Datum) (krankheitOderSelberUnfall : Bool) : Bool :=
  krankheitOderSelberUnfall && Datum.le neu (Datum.plusMonate wiederantritt 6)

/-- § 60 Abs 7: andere wichtige, die Person betreffende Gründe. `none` im inneren Ergebnis: Verschulden offen. -/
def andererGrund (dienstmonate : Nat) (verschulden : Wertung) (n : Nat) : Option Bezug :=
  if dienstmonate < 1 || 30 < n then some .keiner
  else match verschulden with
    | .ja => some .keiner
    | .offen => none
    | .nein => some (if n ≤ 15 then .voll else .halb)

/-- § 60 Abs 8: Ergänzung in Cent für die Zeit eines Beschäftigungsverbots: die Lücke zwischen voller Höhe und Barleistung,
höchstens 49 % der Bezüge (abgerundet). -/
def ergaenzungMutterschutz (volleBezuege barleistung : Nat) : Nat :=
  min (volleBezuege - barleistung) (volleBezuege * 49 / 100)

/-- § 60 Abs 9: Ende des Dienstverhältnisses, wenn die Verhinderung ein Jahr gedauert hat (`fristablauf`). `verstaendigt` ist der
Tag der nachweislichen Verständigung; der Wiederantritt zählt nach dem Text nur bei verspäteter Verständigung. `some none`:
kein Ende; `none`: außerhalb der gelesenen Fassungen oder je nach Zählweise der drei Monate verschieden. -/
def endeNachEinemJahr (fristablauf : Datum) (verstaendigt : Option Datum) (fortsetzungVereinbart wiederangetreten : Bool) :
    Option (Option Datum) :=
  if Datum.lt fristablauf ⟨2000, 1, 1⟩ || Datum.lt ⟨2027, 6, 30⟩ fristablauf then none
  else if fortsetzungVereinbart then some none
  else match verstaendigt with
    | none => some none
    | some v =>
      let spaet := if wiederangetreten then none else some (Datum.plusMonate v 3)
      if Datum.le v (AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck fristablauf 3) then some (some fristablauf)
      else if Datum.le (Datum.plusMonate v 3) fristablauf then
        if spaet = some fristablauf then some spaet else none
      else some spaet

/-- § 8a BEinstG zu § 60 Abs 9 (OGH 9 ObA 86/18i): Bei begünstigten Behinderten, die infolge Krankheit verhindert sind
(Annahme), endet das Verhältnis frühestens drei Monate nach Einlangen der Verständigung des Behindertenausschusses, aber nur,
wenn die Begünstigung schon wirksam war, als spätestens zu verständigen war (drei Monate vor `ende`). `ausschuss`: Tag des
Einlangens. `some none`: kein Ende, solange nicht verständigt ist; `none`: Ablauf außerhalb der gelesenen Fassungen (vor dem
1. 1. 2000 oder nach dem 30. 6. 2027). -/
def endeMitAusschuss (ende wirksamAb : Datum) (ausschuss : Option Datum) : Option (Option Datum) :=
  if Datum.lt ende ⟨2000, 1, 1⟩ || Datum.lt ⟨2027, 6, 30⟩ ende then none
  else some <|
    if Datum.le (Datum.plusMonate wirksamAb 3) ende then
      ausschuss.map fun a => if Datum.le (Datum.plusMonate a 3) ende then ende else Datum.plusMonate a 3
    else some ende

/-- § 60 Abs 1: 42, 91 und 182 Tage, an den Grenzen von fünf und zehn Jahren; danach gleich lange der halbe Bezug. -/
theorem sbg_stufe_grenzen :
    zeitraumTage 59 = 42 ∧ zeitraumTage 60 = 91 ∧ zeitraumTage 119 = 91 ∧ zeitraumTage 120 = 182 ∧
    bezugAmTag .keine 24 42 = .voll ∧ bezugAmTag .keine 24 43 = .halb ∧
    bezugAmTag .keine 24 84 = .halb ∧ bezugAmTag .keine 24 85 = .keiner := by
  decide

/-- § 60 Abs 2: Mit 50 % reicht der volle Bezug bei 42 Tagen bis zum 63. Tag, mit 70 % bis zum 84. Tag. -/
theorem schaedigung_verlaengert :
    bezugAmTag .abFuenfzig 24 63 = .voll ∧ bezugAmTag .abFuenfzig 24 64 = .halb ∧
    bezugAmTag .abSiebzig 24 84 = .voll ∧ bezugAmTag .abSiebzig 24 85 = .halb := by
  decide

/-- § 60 Abs 2: Eine Schädigung verkürzt den vollen Bezug nie, für jede Dauer und jeden Tag. -/
theorem schaedigung_nie_schlechter (s : Schaedigung) (m n : Nat) (h : bezugAmTag .keine m n = .voll) :
    bezugAmTag s m n = .voll := by
  have h1 : n ≤ zeitraumTage m := by
    by_cases hc : n ≤ zeitraumTage m
    · exact hc
    · by_cases hd : n ≤ 2 * zeitraumTage m
      · simp [bezugAmTag, innerhalb, hc, hd] at h
      · simp [bezugAmTag, innerhalb, hc, hd] at h
  have h2 : innerhalb s (zeitraumTage m) 1 n = true := by
    cases s <;> simp only [innerhalb, decide_eq_true_eq] <;> omega
  simp [bezugAmTag, h2]

/-- Beispiel zu `schaedigung_nie_schlechter`. -/
example : bezugAmTag .abSiebzig 24 30 = .voll := schaedigung_nie_schlechter .abSiebzig 24 30 (by decide)

/-- § 60 Abs 1 L-VBG: Krankheit zählt ab dem 14. Tag nach dem Dienstantritt, ein Unfall sofort; nach § 21 LB-GG gibt es keine
Wartezeit. -/
theorem wartezeit_krankheit :
    anspruchBeginnt .lvbg60 false ⟨2015, 3, 1⟩ ⟨2015, 3, 14⟩ = false ∧
    anspruchBeginnt .lvbg60 false ⟨2015, 3, 1⟩ ⟨2015, 3, 15⟩ = true ∧
    anspruchBeginnt .lvbg60 true ⟨2015, 3, 1⟩ ⟨2015, 3, 1⟩ = true ∧
    anspruchBeginnt .lbgg21 false ⟨2025, 3, 1⟩ ⟨2025, 3, 2⟩ = true := by
  decide +kernel

/-- § 41c L-VBG, § 2 LB-GG: die Grenze am 1. 1. 2016 und die Option. -/
theorem rechtsgrundlage_grenzen :
    rechtsgrundlage ⟨2015, 12, 31⟩ none ⟨2025, 1, 1⟩ = .lvbg60 ∧
    rechtsgrundlage ⟨2016, 1, 1⟩ none ⟨2025, 1, 1⟩ = .lbgg21 ∧
    rechtsgrundlage ⟨2010, 12, 1⟩ (some ⟨2025, 2, 1⟩) ⟨2025, 1, 31⟩ = .lvbg60 ∧
    rechtsgrundlage ⟨2010, 12, 1⟩ (some ⟨2025, 2, 1⟩) ⟨2025, 2, 1⟩ = .lbgg21 := by
  decide

/-- § 60 Abs 1: Ist das Verschulden offen, bleibt der Bezug offen, außer der Tag liegt ohnehin jenseits aller Zeiträume. -/
theorem verschulden_offen :
    stufe ⟨2025, 5, 2⟩ ⟨2010, 1, 1⟩ none false .offen .keine 24 10 = some none ∧
    stufe ⟨2025, 5, 2⟩ ⟨2010, 1, 1⟩ none false .offen .keine 24 100 = some (some .keiner) ∧
    stufe ⟨2027, 7, 1⟩ ⟨2010, 1, 1⟩ none false .nein .keine 24 1 = none ∧
    stufe ⟨2015, 3, 10⟩ ⟨2015, 3, 1⟩ none false .nein .keine 0 1 = some (some .keiner) ∧
    stufe ⟨2015, 3, 10⟩ ⟨2015, 3, 1⟩ none false .nein .keine 0 6 = some none := by
  decide +kernel

/-- § 60 Abs 5: Der Tag sechs Monate nach dem Wiederantritt ist noch Fortsetzung, der nächste nicht; ein anderer Unfall nie. -/
theorem sbg_fortsetzung_grenze :
    istFortsetzung ⟨2025, 1, 10⟩ ⟨2025, 7, 10⟩ true = true ∧ istFortsetzung ⟨2025, 1, 10⟩ ⟨2025, 7, 11⟩ true = false ∧
    istFortsetzung ⟨2025, 1, 10⟩ ⟨2025, 2, 1⟩ false = false := by
  decide

/-- § 60 Abs 7: 15 Tage voll, 15 Tage halb, erst nach einem Monat Dienst. -/
theorem anderer_grund_grenzen :
    andererGrund 1 .nein 15 = some .voll ∧ andererGrund 1 .nein 16 = some .halb ∧
    andererGrund 1 .nein 30 = some .halb ∧ andererGrund 1 .nein 31 = some .keiner ∧ andererGrund 0 .nein 1 = some .keiner := by
  decide

/-- § 60 Abs 8: Die Ergänzung schließt die Lücke, aber nie mehr als 49 % der Bezüge. -/
theorem ergaenzung_grenzen (v b : Nat) :
    ergaenzungMutterschutz v b ≤ v * 49 / 100 ∧ (v ≤ b → ergaenzungMutterschutz v b = 0) := by
  unfold ergaenzungMutterschutz
  constructor
  · omega
  · intro h; omega

/-- Beispiel: 3 000 Euro Bezüge, 1 000 Euro Barleistung: 1 470 Euro (Deckel); 2 500 Euro Barleistung: 500 Euro. -/
example : ergaenzungMutterschutz 300000 100000 = 147000 ∧ ergaenzungMutterschutz 300000 250000 = 50000 := by decide

/-- § 60 Abs 9: Rechtzeitig verständigt endet es mit dem Jahr; verspätet erst drei Monate nach der Verständigung; ohne
Verständigung oder mit vereinbarter Fortsetzung nicht. -/
theorem ende_nach_jahr_beispiel :
    endeNachEinemJahr ⟨2025, 9, 6⟩ (some ⟨2025, 5, 23⟩) false false = some (some ⟨2025, 9, 6⟩) ∧
    endeNachEinemJahr ⟨2025, 9, 6⟩ (some ⟨2025, 7, 1⟩) false false = some (some ⟨2025, 10, 1⟩) ∧
    endeNachEinemJahr ⟨2025, 9, 6⟩ (some ⟨2025, 7, 1⟩) false true = some none ∧
    endeNachEinemJahr ⟨2025, 9, 6⟩ none false false = some none ∧
    endeNachEinemJahr ⟨2025, 9, 6⟩ (some ⟨2025, 5, 23⟩) true false = some none := by
  decide +kernel

example :
    endeNachEinemJahr ⟨2026, 2, 28⟩ (some ⟨2025, 11, 28⟩) false true = some (some ⟨2026, 2, 28⟩) ∧
    endeNachEinemJahr ⟨2026, 2, 28⟩ (some ⟨2025, 11, 30⟩) false false = some (some ⟨2026, 2, 28⟩) ∧
    endeNachEinemJahr ⟨2026, 2, 28⟩ (some ⟨2025, 11, 30⟩) false true = none := by
  decide +kernel

/-- OGH 9 ObA 86/18i: Antrag am 3. 8. 2017, Fristablauf 6. 9. 2017: Die Begünstigung kam zu spät, die unterlassene Verständigung
des Ausschusses schiebt das Ende nicht hinaus. War sie früher wirksam, endet das Verhältnis ohne Verständigung nicht. -/
theorem ausschuss_antrag_zu_spaet :
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 8, 3⟩ none = some (some ⟨2017, 9, 6⟩) ∧
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 1, 1⟩ none = some none ∧
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 1, 1⟩ (some ⟨2017, 8, 1⟩) = some (some ⟨2017, 11, 1⟩) ∧
    endeMitAusschuss ⟨2027, 7, 1⟩ ⟨2017, 1, 1⟩ none = none := by
  decide

/-- § 8a BEinstG: Grenzen der gelesenen Fassungen; die Begünstigung genau drei Monate vor dem Ende wirkt noch, einen Tag
später nicht; der Ausschuss genau drei Monate vorher verschiebt nicht, einen Tag später schon. -/
theorem sbg_ausschuss_grenzen :
    endeMitAusschuss ⟨2000, 1, 1⟩ ⟨1999, 1, 1⟩ none = some none ∧
    endeMitAusschuss ⟨1999, 12, 31⟩ ⟨1999, 1, 1⟩ none = none ∧
    endeMitAusschuss ⟨2027, 6, 30⟩ ⟨2017, 1, 1⟩ none = some none ∧
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 6, 6⟩ none = some none ∧
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 6, 7⟩ none = some (some ⟨2017, 9, 6⟩) ∧
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 1, 1⟩ (some ⟨2017, 5, 20⟩) = some (some ⟨2017, 9, 6⟩) ∧
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 1, 1⟩ (some ⟨2017, 6, 6⟩) = some (some ⟨2017, 9, 6⟩) ∧
    endeMitAusschuss ⟨2017, 9, 6⟩ ⟨2017, 1, 1⟩ (some ⟨2017, 6, 7⟩) = some (some ⟨2017, 9, 7⟩) := by
  decide +kernel

end AustrianLawLean.SbgLVBG.Dienstverhinderung
