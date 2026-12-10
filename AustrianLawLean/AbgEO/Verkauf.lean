import AustrianLawLean.BAO.Fristen

/-!
# Abgabenexekutionsordnung: Verkauf gepfändeter Sachen (§§ 40, 41, 45, 50 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 40 (`NOR40218071`), § 41
(`NOR12042277`), § 45 (`NOR40218077`), § 50 (`NOR40218080`). Eine Abfrage mit `--datum 2027-06-01` liefert dieselben
Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Gepfändete Sachen werden verkauft, in der Regel öffentlich versteigert (§§ 37 bis 39). Das Modul rechnet vier Fragen, die im
Alltag auftauchen: Wie bald nach der Pfändung darf versteigert werden (§ 41)? Wann ist ein Übernahmsantrag gültig (§ 40)? Welches
Anbot darf den Zuschlag bekommen (§ 45)? Was geschieht, wenn nichts verkauft wird (§ 50)?

Zitate:
* **§ 41 AbgEO:** „Zwischen der Pfändung und Versteigerung muß eine Frist von mindestens drei Wochen liegen. Vor Ablauf dieser
  Frist darf nur dann zum Verkaufe geschritten werden, wenn Sachen gepfändet wurden, die ihrer Beschaffenheit nach bei längerer
  Aufbewahrung dem Verderben unterliegen, wenn die gepfändeten Sachen bei Aufschub des Verkaufes beträchtlich an Wert verlieren
  würden, oder wenn die längere Aufbewahrung des Pfandstückes unverhältnismäßige Kosten verursachen würde.“
* **§ 40 Abs 1 AbgEO:** „Wenn sich jemand spätestens vierzehn Tage vor dem Versteigerungstermin unter gleichzeitiger Leistung einer
  Sicherheit in der Höhe von mindestens einem Viertel des Schätzungswertes bereit erklärt, die gepfändeten Sachen im ganzen oder
  größere Partien derselben um einen Preis zu übernehmen, welcher ihren Schätzungswert um mindestens ein Viertel übersteigt, und
  nebst den etwaigen Schätzungskosten auch alle bisher aufgelaufenen, dem Abgabenschuldner zur Last fallenden Kosten des
  Vollstreckungsverfahrens (§ 26) ohne Anrechnung auf den Übernahmspreis zu tragen, so kann die Abgabenbehörde diesem Antrage nach
  Einvernehmung des Abgabenschuldners stattgeben, wenn diejenigen Personen zustimmen, die ein Pfandrecht an den zu versteigernden
  Gegenständen erworben haben, deren Forderung aber durch den Übernahmspreis nicht unzweifelhaft vollständig gedeckt wird.“
* **§ 45 Abs 4 AbgEO:** „Anbote, die nicht wenigstens die Hälfte des Ausrufspreises erreichen, dürfen bei der Versteigerung nicht
  berücksichtigt werden.“
* **§ 45 Abs 5 AbgEO:** „Gold- und Silbersachen dürfen nicht unter ihrem Metallwerte zugeschlagen werden.“
* **§ 50 Abs 2 AbgEO:** „Die Abgabenbehörde kann weiters von Amts wegen oder auf Antrag anordnen, daß Sachen, für die bei der
  Versteigerung das geringste Gebot nicht erreicht wurde, in anderer Weise als durch öffentliche Versteigerung verwertet werden.
  Jedoch darf bei dieser Verwertung nicht unter die Hälfte des Schätzungswertes und bei Gold- und Silbersachen, falls der
  Metallwert höher ist, nicht unter diesen herabgegangen werden.“
* **§ 50 Abs 3 AbgEO:** „Können Gegenstände nicht verkauft werden, so ist der Abgabenschuldner schriftlich aufzufordern, diese binnen
  zwei Wochen abzuholen. Die Gegenstände sind ihm auszufolgen, wenn er die entstandenen Kosten bezahlt.“
* **§ 50 Abs 4 AbgEO:** „Wenn der Abgabenschuldner die Sachen nicht innerhalb der Frist des Abs. 3 abholt oder die Kosten nach Abs.
  3 nicht bezahlt, können die Gegenstände auch zu einem die Hälfte des Schätzwertes nicht erreichenden Preis verkauft werden.
  Scheitert auch dieser Verwertungsversuch, so ist der Abgabenschuldner nochmals schriftlich aufzufordern, die Gegenstände binnen
  zwei Wochen abzuholen. Kommt er auch dieser Aufforderung nicht nach, so können die Gegenstände vernichtet werden. Auf diese
  Rechtsfolge ist in der Aufforderung hinzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §50" --gericht Vwgh --text` (zwei Rechtssätze), außerdem `"AbgEO §40"` und `"AbgEO §41"` (je null
Treffer); Verwaltungsrecht, daher VwGH.
* **VwGH 94/15/0002** (ECLI:AT:VWGH:1995:1994150002.X04), im Wortlaut: „Eine Verwertung von gepfändeten Gegenständen gemäß § 50 AbgEO
  ist ebenso wie eine Verwertung solcher Gegenstände durch öffentliche Versteigerung hinsichtlich von Gegenständen, die gemäß § 29
  AbgEO der Vollstreckung entzogen sind, unzulässig.“
* **VwGH 89/13/0268** (ECLI:AT:VWGH:1991:1989130268.X01), im Wortlaut: „Eine vom Finanzamt vorgenommene Verwertung der
  Betriebsanlagen ist nicht schon deshalb rechtswidrig, weil die in Rede stehenden Steuernachforderungen "noch nicht rechtskräftig"
  sind“.

Zu §§ 40, 41 und 45 wurde keine Rechtsprechung gefunden (die Abfragen nach den Paragraphen gaben null Treffer).

## Befunde

* **Drei Wochen sind drei Wochen, aber kein Tag mehr (`versteigerung_grenze`):** Nach der Pfändung läuft eine Frist von drei Wochen (§ 41);
  versteigert werden darf erst nach ihrem Ablauf. Bei Pfändung am Montag, 8. Februar 2027, endet die Frist am Montag, 1. März; am
  1. März selbst ist es zu früh, am 2. März zulässig (Lesart, siehe unten). Die drei Ausnahmen (verderbliche Sachen, beträchtlicher
  Wertverlust, unverhältnismäßige Aufbewahrungskosten) heben die Wartefrist auf (`ausnahme_hebt_wartefrist_auf`).
* **Der Übernahmsantrag hat drei Schwellen (`uebernahme_grenzen`):** Der Antrag kommt spätestens 14 Tage vor dem Versteigerungstermin, mit
  einer Sicherheit von mindestens einem Viertel des Schätzungswertes und für einen Preis, der den Schätzungswert um mindestens ein
  Viertel übersteigt. Genau auf diesen Grenzen ist der Antrag noch gültig, einen Tag oder Cent darunter nicht. Ob die Behörde
  stattgibt, ist Ermessen und hängt von der Zustimmung der Pfandgläubiger ab (nicht modelliert).
* **Das halbe Gebot (`anbot_grenze`):** Ein Anbot unter der Hälfte des Ausrufspreises (des Schätzwertes) wird nicht berücksichtigt; die Hälfte selbst
  genügt. Gold und Silber gehen nicht unter dem Metallwert weg, auch wenn das Anbot die Hälfte des Ausrufspreises erreicht
  (`gold_metallwert`).
* **Nach dem Misserfolg zwei Wochen zum Abholen (`abholen_beispiele`):** Wird nichts verkauft, bekommt der Schuldner die Sachen gegen
  Kostenersatz zurück; holt er sie in zwei Wochen nicht ab, darf unter der Hälfte des Schätzwertes verkauft werden; scheitert auch das
  und folgt keine Reaktion auf eine zweite Aufforderung, können die Gegenstände vernichtet werden.

## Annahmen und Lesarten

* **Wartefrist (§ 41):** Das Modell behandelt die „Frist von mindestens drei Wochen“ als Frist der BAO (§ 1 AbgEO; § 108 BAO: Beginn
  nicht mitgerechnet, Ende nach drei Wochen am gleichen Wochentag, Verschiebung bei freiem Tag) und lässt die Versteigerung erst nach dem
  Ablauf des Endtages zu. **Lesart**: Es könnte auch genügen, dass 21 Tage zwischen Pfändung und Versteigerung liegen, ohne
  Verschiebung; eine Rechtsprechungsstelle dazu wurde nicht gefunden (`ris.py judikatur "AbgEO §41"`: null Treffer).
* **Vierzehn Tage vor dem Termin (§ 40):** Das Modell zählt in ganzen Tagen rückwärts vom Versteigerungstermin: Der Antrag ist rechtzeitig,
  wenn mindestens 14 Tage zwischen Antragstag und Termin liegen (Termin minus Antragstag mindestens 14). Eine Verschiebung bei freiem Tag
  rechnet das Modell nicht (Lesart; keine Rechtsprechung gefunden).
* **Preis, der den Schätzungswert um mindestens ein Viertel übersteigt:** Preis mindestens das Fünfviertelfache des Schätzungswertes.
* **Ausrufspreis:** Der Ausrufspreis ist der Schätzwert (§ 45 Abs 1 Satz 2: „unter Angabe des Schätzwertes (Ausrufspreis)“).
* **Abholfristen (§ 50 Abs 3, 4):** § 109 BAO knüpft den Beginn einer durch eine behördliche Erledigung ausgelösten Frist an den Tag, an dem
  die Erledigung bekanntgegeben worden ist (§ 97 Abs 1 BAO). Das Modell nimmt als Beginn den Tag der Zustellung der Aufforderung und
  rechnet das Ende nach § 108 BAO; dass die Zustellung der „Bekanntgabe“ entspricht und § 109 BAO auf diese Aufforderung anzuwenden
  ist, ist eine **Lesart**.
* **Ermessen:** Dass die Behörde den Verkauf unter der Hälfte anordnen oder vernichten „kann“, ist Ermessen; die Ergebnisse heißen
  `...Moeglich`.

## Nicht modelliert

* Freihandverkauf (§ 38), Versteigerungsort, Edikt und Verständigung (§§ 42, 43), Schätzung (§ 44), Bieter (§ 46), Zuschlag und Zahlungsfrist
  (§ 48), die Zustimmung der Pfandgläubiger und die Einvernehmung des Schuldners zum Übernahmsantrag (§ 40 Abs 1), dass der Antrag
  die gepfändeten Sachen „im ganzen oder größere Partien derselben“ betreffen muss, und dass der Übernehmer auch die Schätzungskosten
  und alle bisher aufgelaufenen Kosten des Vollstreckungsverfahrens ohne Anrechnung auf den Übernahmspreis trägt (§ 40 Abs 1), Aufschub des
  Verkaufsverfahrens und Verfall der Sicherheit (§ 40 Abs 2, 3), der Verkauf aus freier Hand nach § 50 Abs 1 (Sicherheit, Antrag 14 Tage vor
  dem Termin), Versteigerung geringwertiger Pfandgegenstände bei fremdem Termin (§ 50 Abs 5), die Verwendung des Erlöses (siehe
  `AbgEO.Gebuehren`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Verkauf

open AustrianLawLean.AVG.Fristen

/-! ## Wartefrist zwischen Pfändung und Versteigerung (§ 41) -/

/-- Die Ausnahmen des § 41 Satz 2: Der Verkauf vor Ablauf der Wartefrist ist zulässig bei (1) verderblichen Sachen, (2) Sachen, die bei
    Aufschub beträchtlich an Wert verlieren, (3) unverhältnismäßigen Aufbewahrungskosten. -/
inductive Ausnahme where
  | verderblich
  | wertverlust
  | aufbewahrungskosten
  deriving DecidableEq, Repr

/-- Ergebnis für den Versteigerungstag. -/
inductive Versteigerungszeit where
  /-- Die Wartefrist ist abgelaufen: zulässig. -/
  | zulaessig
  /-- Zu früh: die Wartefrist endet erst am genannten Tag (frühester Versteigerungstag ist der folgende). -/
  | zuFrueh (fristEnde : Tag)
  /-- Vor Ablauf der Frist, aber wegen einer Ausnahme zulässig. -/
  | zulaessigWegenAusnahme (a : Ausnahme)
  deriving DecidableEq, Repr

/-- § 41 AbgEO: Letzter Tag der Wartefrist von drei Wochen ab dem Tag der Pfändung (Lesart: Frist nach § 108 BAO, siehe Kopf). -/
def wartefristEnde (k : Kalender) (pfaendung : Datum) : Tag := fristEndeWochen k pfaendung.toTag 3

/-- § 41 AbgEO: Darf am Tag `versteigerung` versteigert werden, wenn am Tag `pfaendung` gepfändet wurde? `ausnahme`: Liegt einer der drei
    Ausnahmefälle vor (unbestimmte Rechtsbegriffe, Parameter)? -/
def versteigerungsZeit (k : Kalender) (pfaendung : Datum) (versteigerung : Tag) (ausnahme : Option Ausnahme) :
    Versteigerungszeit :=
  if wartefristEnde k pfaendung < versteigerung then .zulaessig
  else match ausnahme with
    | some a => .zulaessigWegenAusnahme a
    | none => .zuFrueh (wartefristEnde k pfaendung)

/-- Grenze (§ 41): Pfändung am Montag, 8. Februar 2027: Die Frist endet am Montag, 1. März (kein freier Tag). Am 1. März ist es noch zu früh,
    am 2. März zulässig. -/
theorem versteigerung_grenze :
    wartefristEnde kalender2026 ⟨2027, 2, 8⟩ = tagNr 2027 3 1 ∧
    versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 3 1) none = .zuFrueh (tagNr 2027 3 1) ∧
    versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 3 2) none = .zulaessig := by
  decide

/-- Beispiel mit Verschiebung: Pfändung am Mittwoch, 9. Dezember 2026: drei Wochen enden am Mittwoch, 30. Dezember 2026 (ein Werktag). Pfändung
    am Freitag, 4. Dezember: drei Wochen enden am Freitag, 25. Dezember (Feiertag), verschoben auf Montag, 28. Dezember; frühestens am 29. Dezember
    zulässig. -/
theorem wartefrist_beispiele :
    wartefristEnde kalender2026 ⟨2026, 12, 9⟩ = tagNr 2026 12 30 ∧
    wartefristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2026 12 28 ∧
    versteigerungsZeit kalender2026 ⟨2026, 12, 4⟩ (tagNr 2026 12 29) none = .zulaessig := by
  decide

/-- Befund (§ 41 Satz 2): Mit einem Ausnahmegrund ist der Verkauf auch vor Ablauf der Wartefrist zulässig; ohne ihn nicht. -/
theorem ausnahme_hebt_wartefrist_auf :
    versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 2 15) (some .verderblich)
      = .zulaessigWegenAusnahme .verderblich ∧
    versteigerungsZeit kalender2026 ⟨2027, 2, 8⟩ (tagNr 2027 2 15) none = .zuFrueh (tagNr 2027 3 1) := by
  decide

/-- Befund: Ist die Wartefrist abgelaufen, ist die Versteigerung zulässig, ob mit oder ohne Ausnahmegrund. -/
theorem nach_ablauf_zulaessig (k : Kalender) (p : Datum) (v : Tag) (a : Option Ausnahme)
    (h : wartefristEnde k p < v) : versteigerungsZeit k p v a = .zulaessig := by
  simp [versteigerungsZeit, h]

/-! ## Übernahmsantrag (§ 40 Abs 1) -/

/-- Der Mangel eines Übernahmsantrags. -/
inductive Mangel where
  /-- Der Antrag kam später als 14 Tage vor dem Versteigerungstermin. -/
  | zuSpaet
  /-- Die Sicherheit beträgt weniger als ein Viertel des Schätzungswertes. -/
  | sicherheitZuNiedrig
  /-- Der Preis übersteigt den Schätzungswert nicht um mindestens ein Viertel. -/
  | preisZuNiedrig
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Antragsvoraussetzungen. -/
inductive Antrag where
  /-- Die Voraussetzungen des § 40 Abs 1 (Zeit, Sicherheit, Preis) sind erfüllt; ob die Behörde stattgibt, ist Ermessen und hängt von
      der Zustimmung der Pfandgläubiger ab. -/
  | voraussetzungenErfuellt
  /-- Eine Voraussetzung fehlt (die erste in der Reihenfolge Zeit, Sicherheit, Preis). -/
  | mangelhaft (m : Mangel)
  deriving DecidableEq, Repr

/-- § 40 Abs 1 AbgEO. `antrag` und `termin`: Tage (Termin minus Antrag mindestens 14); `sicherheit`, `schaetzwert` und `preis` in Cent. -/
def Antrag.pruefe (antrag termin sicherheit schaetzwert preis : Nat) : Antrag :=
  if termin < antrag + 14 then .mangelhaft .zuSpaet
  else if sicherheit * 4 < schaetzwert then .mangelhaft .sicherheitZuNiedrig
  else if preis * 4 < schaetzwert * 5 then .mangelhaft .preisZuNiedrig
  else .voraussetzungenErfuellt

/-- Grenzen (Schätzwert 1 000,00 Euro, Termin am Tag 1000): Antrag am Tag 986 (14 Tage vorher) und Sicherheit 250,00 Euro und Preis
    1 250,00 Euro genau auf den Grenzen: erfüllt; je eine Einheit darunter: Antrag am Tag 987 zu spät, Sicherheit 249,99 Euro und Preis
    1 249,99 Euro zu niedrig. -/
theorem uebernahme_grenzen :
    Antrag.pruefe 986 1000 25000 100000 125000 = .voraussetzungenErfuellt ∧
    Antrag.pruefe 987 1000 25000 100000 125000 = .mangelhaft .zuSpaet ∧
    Antrag.pruefe 986 1000 24999 100000 125000 = .mangelhaft .sicherheitZuNiedrig ∧
    Antrag.pruefe 986 1000 25000 100000 124999 = .mangelhaft .preisZuNiedrig := by
  decide

/-! ## Anbot und Zuschlag (§ 45 Abs 4 und 5) -/

/-- § 45 Abs 4 und 5 AbgEO: Kann das Anbot (Cent) berücksichtigt werden? Es muss wenigstens die Hälfte des Ausrufspreises (des
    Schätzwertes) erreichen; bei Gold- und Silbersachen (`metallwert`: ihr Metallwert) darf es nicht darunter liegen. -/
def anbotZulaessig (ausrufspreis : Nat) (metallwert : Option Nat) (anbot : Nat) : Bool :=
  decide (ausrufspreis ≤ 2 * anbot) &&
    (match metallwert with
     | none => true
     | some m => decide (m ≤ anbot))

/-- Grenze (Abs 4): Bei einem Ausrufspreis von 200,00 Euro erreicht ein Anbot von 100,00 Euro die Hälfte und wird berücksichtigt, eines von 99,99
    Euro nicht. -/
theorem anbot_grenze :
    anbotZulaessig 20000 none 10000 = true ∧ anbotZulaessig 20000 none 9999 = false := by
  decide

/-- Grenze (Abs 5): Ein Goldring mit Ausrufspreis 200,00 Euro und Metallwert 150,00 Euro: ein Anbot von 150,00 Euro geht, eines von 149,99 Euro
    nicht (obwohl es mehr als die Hälfte des Ausrufspreises ist). Ist der Metallwert niedriger als die Hälfte, entscheidet die Hälfte. -/
theorem gold_metallwert :
    anbotZulaessig 20000 (some 15000) 15000 = true ∧ anbotZulaessig 20000 (some 15000) 14999 = false ∧
    anbotZulaessig 20000 (some 5000) 10000 = true ∧ anbotZulaessig 20000 (some 5000) 9999 = false := by
  decide

/-- Befund: Wer das halbe Gebot nicht erreicht, bekommt auch bei Gold und Silber keinen Zuschlag; jeder Metallwert macht die Voraussetzung nur
    strenger. -/
theorem metallwert_nur_strenger (a m b : Nat) (h : anbotZulaessig a (some m) b = true) :
    anbotZulaessig a none b = true := by
  simp only [anbotZulaessig, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, trivial⟩

/-- Befund (§ 50 Abs 2): Die andere Verwertung nach erfolgloser Versteigerung darf nicht unter die Hälfte des Schätzungswertes und bei Gold- und
    Silbersachen nicht unter den Metallwert (falls höher) gehen; die Preisgrenze ist dieselbe wie beim Zuschlag nach § 45. -/
def andereVerwertungZulaessig (schaetzwert : Nat) (metallwert : Option Nat) (preis : Nat) : Bool :=
  anbotZulaessig schaetzwert metallwert preis

/-- Beispiel: Bei Schätzwert 400,00 Euro geht die andere Verwertung bei 200,00 Euro, nicht bei 199,99 Euro. -/
theorem andere_verwertung_grenze :
    andereVerwertungZulaessig 40000 none 20000 = true ∧ andereVerwertungZulaessig 40000 none 19999 = false := by
  decide

/-! ## Wenn nichts verkauft wird (§ 50 Abs 3 und 4) -/

/-- Die nächste Möglichkeit nach einem erfolglosen Verkauf. -/
inductive Schritt where
  /-- Die Gegenstände sind dem Abgabenschuldner auszufolgen (Abs 3 Satz 2: gegen Zahlung der Kosten). -/
  | ausfolgen
  /-- Die Frist von zwei Wochen zum Abholen läuft noch. -/
  | abwarten
  /-- Die Frist ist abgelaufen: Verkauf auch unter der Hälfte des Schätzwertes ist möglich (Abs 4 Satz 1, Ermessen). -/
  | verkaufUnterHaelfteMoeglich
  /-- Auch die zweite Frist ist abgelaufen: Vernichtung ist möglich (Abs 4 Satz 3, Ermessen). -/
  | vernichtenMoeglich
  deriving DecidableEq, Repr

/-- Letzter Tag der Frist von zwei Wochen zum Abholen ab Zustellung der Aufforderung (§ 50 Abs 3 Satz 1 und Abs 4 Satz 2; Frist nach § 108
    BAO). -/
def abholfristEnde (k : Kalender) (zugestellt : Datum) : Tag := fristEndeWochen k zugestellt.toTag 2

/-- § 50 Abs 3 und 4 AbgEO. `zugestellt`: Tag der Zustellung der (ersten oder zweiten) Aufforderung; `heute`; `abgeholtUndKostenBezahlt`: der Schuldner hat
    abgeholt und die Kosten bezahlt; `ersterVersuchGescheitert`: der Verkauf unter der Hälfte ist schon gescheitert (zweite Aufforderung). -/
def schritt (k : Kalender) (zugestellt : Datum) (heute : Tag) (abgeholtUndKostenBezahlt ersterVersuchGescheitert : Bool) : Schritt :=
  if abgeholtUndKostenBezahlt then .ausfolgen
  else if heute ≤ abholfristEnde k zugestellt then .abwarten
  else if ersterVersuchGescheitert then .vernichtenMoeglich
  else .verkaufUnterHaelfteMoeglich

/-- Beispiele (Aufforderung zugestellt am Montag, 4. Jänner 2027; die Frist endet am Montag, 18. Jänner): am 18. Jänner noch abwarten, am 19. Jänner
    Verkauf unter der Hälfte möglich; Bezahlung der Kosten führt zum Ausfolgen; mit gescheitertem ersten Versuch am 19. Jänner Vernichtung möglich.
    Alle vier Ausgänge. -/
theorem abholen_beispiele :
    abholfristEnde kalender2026 ⟨2027, 1, 4⟩ = tagNr 2027 1 18 ∧
    schritt kalender2026 ⟨2027, 1, 4⟩ (tagNr 2027 1 18) false false = .abwarten ∧
    schritt kalender2026 ⟨2027, 1, 4⟩ (tagNr 2027 1 19) false false = .verkaufUnterHaelfteMoeglich ∧
    schritt kalender2026 ⟨2027, 1, 4⟩ (tagNr 2027 1 19) true false = .ausfolgen ∧
    schritt kalender2026 ⟨2027, 1, 4⟩ (tagNr 2027 1 19) false true = .vernichtenMoeglich := by
  decide

/-- Befund: Wer abholt und die Kosten zahlt, bekommt die Sachen immer zurück, in jeder Stufe und zu jeder Zeit. -/
theorem zahlung_stets_ausfolgen (k : Kalender) (z : Datum) (h : Tag) (b : Bool) :
    schritt k z h true b = .ausfolgen := by
  simp [schritt]

end AustrianLawLean.AbgEO.Verkauf
