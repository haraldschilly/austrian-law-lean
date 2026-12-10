import AustrianLawLean.AZG.Arbeitszeit

/-!
# Landarbeitsgesetz 2021: Entlohnung der Überstunden und der Nacht-, Sonn- und Feiertagsarbeit (§ 166 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG), CC BY 4.0. § 166 (`NOR40232785`). Der Paragraph lautet
in der Fassung vom 1. Jänner 2027 gleich; eine kundgemachte künftige Fassung gibt es nicht. Das LAG ist kein Grundsatzgesetz, es gibt
keine Landes-Ausführungsgesetze zu modellieren (Begründung im Dateikopf von `LAG.Arbeitszeit`).

Zitate:
* **§ 166 Abs 1 LAG:** „Die Leistung von Überstunden gemäß § 159 Abs. 1 wird besonders vergütet (Überstundenentlohnung), sofern für die
  Mehrdienstleistung nicht ein Freizeitausgleich im Verhältnis 1:1,5 gewährt wird.“
* **§ 166 Abs 2 LAG:** „Für jede Überstunde gebührt eine besondere Entlohnung, die mindestens 50% höher ist als der Stundenlohn, wobei
  nicht nur die Geld-, sondern auch die Naturalbezüge zu berücksichtigen sind. Für die Bewertung der Naturalbezüge gelten die für die
  Zwecke der Sozialversicherung festgesetzten Bewertungssätze.“
* **§ 166 Abs 4 LAG:** „Abweichend von Abs. 2 gebührt für Arbeiten während der Nachtruhezeit, an Sonntagen und an freien Tagen nach § 163
  Abs. 2 ein Zuschlag zum Stundenlohn von 100%. Der Kollektivvertrag kann für Normalarbeitszeit an Sonntagen abweichende Regelungen
  vorsehen. Für Arbeiten während der Nachtruhezeit kann der Kollektivvertrag abweichende Regelungen vorsehen, wobei ein
  Überstundenzuschlag nach Abs. 2 unberührt bleiben muss.“
* **§ 166 Abs 5 LAG:** „Für Feiertage, die gemäß § 163 Abs. 8 als Ruhetage gelten, ist das regelmäßige Entgelt (§ 14 Abs. 2) zu leisten.
  Wird an diesen Tagen gearbeitet, gebührt außer dem regelmäßigen Entgelt das auf die geleistete Arbeit entfallende Entgelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG 2021 §166" --gericht Justiz` (0 Treffer) und `"LAG"` (20 Treffer, keiner zur Überstundenentlohnung; RS0133121
betrifft die Kompetenz zu den Arbeitszeit- und Überstundenregelungen des LAG 1984, siehe `LAG.Arbeitszeit`). Das Modul `AZG.Arbeitszeit` enthält
für § 10 AZG die Rechtsprechung zum Überstundenzuschlag und zum Freizeitausgleich; sie wird hier **nicht** auf das LAG übertragen.

## Befunde

* **Wie im AZG: 50 Prozent Zuschlag, Freizeitausgleich 1:1,5 (`ueberstunde_wie_azg`):** Für eine Überstunde zu 1 200 Cent Stundenlohn sind es
  nach dem LAG mindestens 1 800 Cent, ebenso viel wie `AZG.Arbeitszeit.zuschlagCent` plus Normallohn ergibt; der Freizeitausgleich beträgt
  90 Minuten je Überstunde (`freizeitausgleich_laenger`).
* **100 Prozent statt 50 (`nachtarbeit_100`):** Für Arbeit in der Nachtruhezeit, an Sonntagen und an freien Tagen gebührt ein Zuschlag von
  100 Prozent „abweichend von Abs. 2“. Das Modell liest das als Ersatz, nicht als Zuschlag auf den Überstundenzuschlag (Lesart); eine
  Überstunde am Sonntag kostet danach das Doppelte des Stundenlohns, nicht das Zweieinhalbfache. **Gegenindiz im Gesetz:** Abs 4 Satz 3 sagt, bei einer kollektivvertraglichen Abweichung für die Nachtruhezeit
  müsse „ein Überstundenzuschlag nach Abs. 2 unberührt bleiben“; das spricht dafür, dass nach dem Gesetz neben den 100 % in der Nachtruhezeit ein Überstundenzuschlag nach Abs 2 gedacht sein könnte (oder nur, dass
  der KV ihn nicht kürzen darf). **Issue #176, teilweise:** Keine bindende Quelle entscheidet die Frage; das Modell nimmt die Ersatz-Lesart.
  Gelesen: Die Regierungsvorlage zum LAG 2021 (687 der Beilagen XXVII. GP, Gesetzestext und Erläuterungen) übernimmt § 166 wortgleich und
  sagt in den Erläuterungen nichts zu Abs 4. Zum LAG 2021 und zu den früheren Landarbeitsordnungen gibt es im RIS Justiz keine Entscheidung zum
  Zusammentreffen (Volltextsuchen ohne Treffer). In den §§ 63 bis 68 des Landarbeitsgesetzes 1984 (Grundsatzgesetz, Fassung 1. 12. 2019) steht keine Bestimmung über die Entlohnung von
  Überstunden oder Sonntagsarbeit.
  Für die Ersatz-Lesart spricht der Wortlaut „Abweichend von Abs. 2“; Satz 3 passt dazu, wenn „unberührt“ die Untergrenze des Abs 2 meint (der KV
  darf den Zuschlag für Nachtarbeit senken, nicht aber unter den Überstundenzuschlag von 50 %). **Analogie, kein Beleg:** OGH 21. 11. 1990, 9 ObA 287/90
  (RS0030914, RIS-Dokument JJR_19901121_OGH0002_009OBA00287_9000000_001) zu einem Kollektivvertrag der chemischen Industrie und § 10 AZG:
  „Neben dem auch für nicht als Überstundenarbeit anzusehende Arbeitsleistungen gebührenden Sonntagszuschlag von einhundert Prozent ist auch
  der auf Basis der Entlohnung für die Normalarbeitsstunde zu berechnende Überstundenzuschlag von fünfzig Prozent zu gewähren […]“ (der Rechtssatz fährt fort: „soferne es sich nicht um qualifizierte Überstunden im Sinne des Punktes 50 KollV handelt“). Dort treffen aber
  ein kollektivvertraglicher Sonntagszuschlag und der gesetzliche Zuschlag des AZG zusammen; im LAG regelt Abs 4 den 100-Prozent-Zuschlag selbst und
  „abweichend von Abs. 2“. Die Entscheidung weist daher nur auf die Gegenlesart (150 Prozent) hin und wird nicht auf das LAG übertragen.
* **Mehr Prozent, mehr Entgelt (`entgelt_monoton_in_prozent`):** Der Mindestbetrag wächst mit dem Zuschlagssatz.
* **Feiertagsarbeit (`feiertagsarbeit_doppelt`):** Wer an einem Feiertag arbeitet, erhält das regelmäßige Entgelt plus das Entgelt für die
  Arbeit, bei gleichem Betrag das Doppelte.

## Annahmen

1. Der Stundenlohn ist der Geldbetrag je Stunde in Cent einschließlich der nach Abs 2 zu berücksichtigenden Naturalbezüge (mit den
   Sozialversicherungswerten bewertet); die Bewertung selbst ist nicht modelliert.
2. Rundung: Der Mindestbetrag wird in Cent **aufgerundet**, einmal für die Summe der Stunden (das Gesetz regelt keine Rundung und sagt nur
   „mindestens“; Aufrunden hält die Mindestgrenze sicher ein).
3. Zeitlagen sind Werktag untertags, Nachtruhezeit (nach § 161 Abs 2 in der Regel 19 bis 5 Uhr), Sonntag und freier Tag nach § 163 Abs 2;
   sie gehen als gegeben ein. Treffen mehrere zusammen, gilt der Satz von 100 Prozent (Lesart, siehe Befunde).

## Nicht modelliert

* Abweichungen durch Kollektivvertrag (Abs 4 Satz 2 und 3, Abs 6 Mehrschichtbetrieb), die Lehrlinge nach Abs 3, die Bewertung der Naturalbezüge,
  das regelmäßige Entgelt des § 14 Abs 2 (der Betrag geht gegeben ein), die Wahl zwischen Geld und Freizeitausgleich (wer sie trifft, sagt § 166
  nicht; das Modell nimmt sie als gegeben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LAG.Ueberstundenentgelt

/-- Wann eine Arbeit geleistet wird: untertags an einem Werktag, in der Nachtruhezeit, an einem Sonntag oder an einem freien Tag
    nach § 163 Abs 2 LAG (§ 166 Abs 4). -/
inductive Zeitlage where
  | werktagUntertags
  | nachtruhezeit
  | sonntag
  | freierTag
  deriving DecidableEq, Repr

/-- § 166 Abs 2 und 4 LAG: Zuschlag zum Stundenlohn in Prozent. In der Nachtruhezeit, an Sonntagen und an freien Tagen 100 Prozent (Abs 4,
    „abweichend von Abs. 2“); sonst für eine Überstunde 50 Prozent (Abs 2); sonst keiner (Normalarbeitszeit untertags). -/
def zuschlagProzent (ueberstunde : Bool) (lage : Zeitlage) : Nat :=
  match lage with
  | .werktagUntertags => if ueberstunde then 50 else 0
  | _ => 100

/-- Aufgerundete Division `⌈a / b⌉` für `0 < b`. -/
def aufrunden (a b : Nat) : Nat := (a + b - 1) / b

/-- § 166 Abs 2 und 4 LAG: Mindestbetrag in Cent für `stunden` Stunden zu einem Stundenlohn von `stundenlohnCent` mit einem Zuschlag von
    `prozent` Prozent: Stundenlohn mal Stunden mal (100 + Prozent) Hundertstel, aufgerundet (Annahme 2). -/
def mindestentgeltCent (stundenlohnCent stunden prozent : Nat) : Nat :=
  aufrunden (stundenlohnCent * stunden * (100 + prozent)) 100

/-- Wie die Mehrdienstleistung abgegolten wird (§ 166 Abs 1): in Geld (Cent) oder durch Freizeitausgleich (Minuten). -/
inductive Abgeltung where
  | geld (cent : Nat)
  | freizeit (minuten : Nat)
  deriving DecidableEq, Repr

/-- § 166 Abs 1 LAG: Abgeltung von `stunden` Überstunden: Geld mit mindestens 50 Prozent Zuschlag, oder (wenn Freizeitausgleich gewährt wird)
    Freizeit im Verhältnis 1:1,5, also 90 Minuten je Überstunde. -/
def ueberstundenAbgeltung (stundenlohnCent stunden : Nat) (freizeitausgleich : Bool) : Abgeltung :=
  if freizeitausgleich then .freizeit (stunden * 90)
  else .geld (mindestentgeltCent stundenlohnCent stunden (zuschlagProzent true .werktagUntertags))

/-- § 166 Abs 5 LAG: Entgelt für einen Feiertag in Cent: das regelmäßige Entgelt, und wird gearbeitet, dazu das auf die geleistete Arbeit
    entfallende Entgelt. -/
def feiertagsentgeltCent (regelmaessigCent arbeitsentgeltCent : Nat) (gearbeitet : Bool) : Nat :=
  regelmaessigCent + (if gearbeitet then arbeitsentgeltCent else 0)

/-- Beispiele: alle Zeitlagen und Ausgänge der Abgeltung. -/
example :
    zuschlagProzent true .werktagUntertags = 50 ∧ zuschlagProzent false .werktagUntertags = 0 ∧
    zuschlagProzent true .nachtruhezeit = 100 ∧ zuschlagProzent false .sonntag = 100 ∧ zuschlagProzent true .freierTag = 100 ∧
    ueberstundenAbgeltung 1200 2 false = Abgeltung.geld 3600 ∧ ueberstundenAbgeltung 1200 2 true = Abgeltung.freizeit 180 := by decide

/-- Befund (§ 166 Abs 2, beidseitig, Rechenbeispiele mit exaktem Ergebnis): Bei 1 200 Cent Stundenlohn sind es für eine Überstunde mindestens
    1 800 Cent; bei 1 233 Cent bestimmt die Rundung das Ergebnis: 1 849,5 wird zu 1 850 aufgerundet, 1 232 Cent ergeben genau 1 848. Der Betrag wird **einmal auf der Summe** aufgerundet (Annahme 2): zwei Überstunden zu 1 233 Cent
    ergeben 3 699 Cent, nicht 2 mal 1 850 = 3 700 (Rundung je Stunde); das Gesetz sagt nichts zur Rundung. -/
theorem ueberstunde_rechenbeispiele :
    mindestentgeltCent 1200 1 50 = 1800 ∧ mindestentgeltCent 1233 1 50 = 1850 ∧ mindestentgeltCent 1232 1 50 = 1848 ∧
    mindestentgeltCent 1233 2 50 = 3699 := by decide

/-- Befund (§ 166 Abs 4): Für Arbeit in der Nachtruhezeit, an Sonntagen und an freien Tagen gebührt das Doppelte des Stundenlohns
    (Zuschlag 100 Prozent), auch für Überstunden dort (Lesart: Abs 4 ersetzt Abs 2); untertags an Werktagen eine Überstunde das
    Eineinhalbfache, Normalarbeitszeit nur den Stundenlohn. -/
theorem nachtarbeit_100 :
    mindestentgeltCent 1200 1 (zuschlagProzent false .nachtruhezeit) = 2400 ∧
    mindestentgeltCent 1200 1 (zuschlagProzent true .sonntag) = 2400 ∧
    mindestentgeltCent 1200 1 (zuschlagProzent true .werktagUntertags) = 1800 ∧
    mindestentgeltCent 1200 1 (zuschlagProzent false .werktagUntertags) = 1200 := by decide

/-- Befund (§ 166 Abs 2): Der Mindestbetrag wächst mit dem Zuschlagssatz (nie weniger bei höherem Zuschlag). -/
theorem entgelt_monoton_in_prozent (lohn n p q : Nat) (h : p ≤ q) :
    mindestentgeltCent lohn n p ≤ mindestentgeltCent lohn n q := by
  unfold mindestentgeltCent aufrunden
  apply Nat.div_le_div_right
  have : lohn * n * (100 + p) ≤ lohn * n * (100 + q) := Nat.mul_le_mul_left _ (by omega)
  omega

/-- Befund (§ 166 Abs 2): Der Mindestbetrag liegt nie unter dem Stundenlohn mal Stunden (der Zuschlag macht es nie weniger). -/
theorem entgelt_mindestens_lohn (lohn n p : Nat) : lohn * n ≤ mindestentgeltCent lohn n p := by
  unfold mindestentgeltCent aufrunden
  have h1 : lohn * n * 100 ≤ lohn * n * (100 + p) := Nat.mul_le_mul_left _ (by omega)
  have h2 : lohn * n ≤ (lohn * n * (100 + p) + 100 - 1) / 100 := by
    apply (Nat.le_div_iff_mul_le (by omega)).mpr
    omega
  exact h2

/-- Befund (§ 166 Abs 1): Der Freizeitausgleich im Verhältnis 1:1,5 ist länger als die Überstunden selbst (90 statt 60 Minuten je
    Stunde). -/
theorem freizeitausgleich_laenger (h : Nat) (hpos : 0 < h) : h * 60 < h * 90 := by omega

/-- Befund (§ 166 Abs 1): Mit Freizeitausgleich gibt es kein Geld und umgekehrt; die Abgeltung ist immer genau eines von beidem. -/
theorem abgeltung_entweder_oder (lohn n : Nat) (f : Bool) :
    (f = true ∧ ueberstundenAbgeltung lohn n f = .freizeit (n * 90)) ∨
    (f = false ∧ ∃ c, ueberstundenAbgeltung lohn n f = .geld c) := by
  cases f <;> simp [ueberstundenAbgeltung]

/-- Befund (§ 166 Abs 5, Rechenbeispiele): Ohne Arbeit am Feiertag das regelmäßige Entgelt (9 600 Cent), mit Arbeit dazu das Entgelt für die
    Arbeit (9 600 Cent), also das Doppelte. -/
theorem feiertagsarbeit_doppelt :
    feiertagsentgeltCent 9600 9600 false = 9600 ∧ feiertagsentgeltCent 9600 9600 true = 19200 := by decide

/-- Befund (§ 166 Abs 5): Wer an einem Feiertag arbeitet, erhält nie weniger als ohne Arbeit. -/
theorem feiertagsarbeit_nie_weniger (r a : Nat) (g : Bool) : feiertagsentgeltCent r a false ≤ feiertagsentgeltCent r a g := by
  cases g <;> simp [feiertagsentgeltCent]

/-- Befund (Vergleich mit dem AZG): Für eine Überstunde mit 50 Prozent Zuschlag ergibt das LAG bei geraden Stundenlöhnen genau den
    Normallohn plus `AZG.Arbeitszeit.zuschlagCent` (1 200 Cent: 1 200 + 600 = 1 800); bei ungeraden Cent-Löhnen rundet das AZG-Modell
    den Zuschlag ab, das LAG-Modell den Gesamtbetrag auf (1 233 Cent: 1 233 + 616 = 1 849 gegen 1 850). -/
theorem ueberstunde_wie_azg :
    mindestentgeltCent 1200 1 50 = 1200 + AZG.Arbeitszeit.zuschlagCent 1200 1 ∧
    mindestentgeltCent 1233 1 50 = 1233 + AZG.Arbeitszeit.zuschlagCent 1233 1 + 1 := by decide

end AustrianLawLean.LAG.Ueberstundenentgelt
