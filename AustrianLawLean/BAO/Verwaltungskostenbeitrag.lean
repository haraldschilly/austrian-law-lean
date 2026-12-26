import AustrianLawLean.Grundlagen.Datum

/-!
# Verwaltungskostenbeitrag für den Auskunftsbescheid (§ 118 Abs 10 und 11 BAO)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, und die ab 1. Jänner 2027 kundgemachte Fassung. Bundesabgabenordnung (Gesetzesnummer 10003940)
§ 118 (`NOR40254848`, bis 31. Dezember 2026; `NOR40274640`, ab 1. Jänner 2027, zuletzt geändert durch BGBl. I Nr. 97/2025); Unternehmensgesetzbuch § 221
(`NOR40275559`); BAO § 85 (`NOR40104644`, bis 31. Dezember 2026), § 86 (`NOR40274629`, ab 1. Jänner 2027).
Die beiden Fassungen des § 118 unterscheiden sich im Absatz 10 und 11 nur im Verweis in Abs 11 lit b (bis 2026: „§ 85 Abs. 2“, ab 2027: „§ 86 Abs. 1“),
im Betrag und in den Stufen sind sie gleich (`fassungen_gleich`).

Zitate:
* **§ 118 Abs 10 BAO (Fassung ab 2027, bis auf den Verweis in Abs 11 gleichlautend):** „Antragsteller haben für die Bearbeitung des Antrages (Abs. 1)
  einen Verwaltungskostenbeitrag zu entrichten. Der Abgabenanspruch (§ 4) entsteht mit Einlangen des Antrages. Der Beitrag beträgt a) 1 500 Euro,
  hievon abweichend jedoch b) 3 000 Euro, wenn die Umsatzerlöse des Antragstellers in den zwölf Monaten vor dem letzten Abschlussstichtag den Betrag
  von 400 000 Euro überschreiten, c) 5 000 Euro, wenn die Umsatzerlöse des Antragstellers in den zwölf Monaten vor dem letzten Abschlussstichtag den
  Betrag von 700 000 Euro überschreiten, d) 10 000 Euro, wenn die Umsatzerlöse des Antragstellers in den zwölf Monaten vor dem letzten
  Abschlussstichtag den Betrag nach § 221 Abs. 1 Z 2 UGB überschreiten, e) 20 000 Euro, wenn die Umsatzerlöse des Antragstellers in den zwölf Monaten
  vor dem letzten Abschlussstichtag den Betrag nach § 221 Abs. 2 Z 2 UGB überschreiten oder wenn der Antragsteller oder einer von mehreren
  Antragstellern Teil eines Konzerns ist, für den eine Verpflichtung zur Aufstellung eines Konzernabschlusses gemäß § 244 iVm § 246 UGB oder einer
  vergleichbaren Bestimmung ausländischen Rechts besteht. Wird der Antrag von mehreren Parteien gestellt, so sind sie Gesamtschuldner. Für die Höhe
  des Beitrages ist die Summe ihrer Umsatzerlöse maßgebend, soweit nicht mindestens ein Antragsteller Teil eines Konzerns ist (lit. e zweiter Fall).“
* **§ 118 Abs 11 BAO (Fassung ab 2027):** „Der Verwaltungskostenbeitrag beträgt lediglich 500 Euro, wenn der Antrag a) zurückgewiesen, b) gemäß § 86
  Abs. 1 als zurückgenommen erklärt oder c) vor Beginn der Bearbeitung zurückgenommen wird.“ In der Fassung bis 2026 steht in lit b: „gemäß § 85
  Abs. 2 als zurückgenommen erklärt“.
* **§ 118 Abs 4 lit f BAO:** „Der Antrag hat zu enthalten: […] f) die für die Höhe des Verwaltungskostenbeitrages (Abs. 10) maßgebenden Angaben.“
* **§ 221 Abs 1 Z 2 und Abs 2 Z 2 UGB:** „1. 5 Millionen (Anm. 1) Euro Bilanzsumme; 2. 10 Millionen (Anm. 2) Euro Umsatzerlöse in den zwölf Monaten vor dem
  Abschlussstichtag“ und „2. 40 Millionen Euro (Anm. 6) Umsatzerlöse in den zwölf Monaten vor dem Abschlussstichtag“. Die Anmerkungen des RIS: „Anm. 2:
  gemäß BGBl. II Nr. 318/2024 ab 2024: 12,5 Millionen Euro“, „Anm. 6: gemäß BGBl. II Nr. 318/2024 ab 2024: 50 Millionen Euro“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "BAO §118" --gericht Vwgh` (6 Treffer, alle gesichtet; drei davon gehören zu älteren Fassungen mit anderem Inhalt
und betreffen die Haushaltsliste und die Ermittlung, nicht den Verwaltungskostenbeitrag), `"BAO §118 Abs10"` (3 Treffer) und `"BAO §118 Abs11"` (1 Treffer,
dieselbe Entscheidung); `--gericht Vfgh`, `Justiz`, `Bvwg`: je 0 Treffer. Alle einschlägigen Treffer sind **ein** Erkenntnis:
* **VwGH Ro 2024/15/0020, 2. 9. 2026** (Erkenntnis, im RIS seit 8. Oktober 2026; `ECLI:AT:VWGH:2026:RO2024150020.J05`, `…J04`, `…J02`). Rechtssatz J05: »Auf die Erlassung und den Inhalt des jeweiligen Auskunftsbescheides kommt es für die Entstehung und die Höhe des Abgabenanspruches nicht an.« Weiter: »Damit determiniert § 118 Abs. 11 BAO aber auch abschließend, unter welchen Umständen ein von § 118 Abs. 10 abweichender Verwaltungskostenbeitrag zu leisten ist.« »Der Verwaltungskostenbeitrag differenziert nicht nach dem Inhalt, der Rechtsrichtigkeit oder der konkret entfalteten Bindungswirkung der erteilten Auskunft,
  sondern es wird allein zwischen meritorischen und nicht-meritorischen Bearbeitungen der Anfrage unterschieden.« J02: „Leidet der Auskunftsbescheid an
  inhaltlichen Mängeln, sind diese im Beschwerdeweg zu relevieren.“ Das Modell bildet das ab: `Erledigung.sachlich` trägt ein Merkmal „mit Mängeln“, das
  den Betrag nicht ändert (`maengel_aendern_nichts`). Die Entscheidung ist die einzige und neu (siehe Lesart 3); siehe `AustrianLawLean.Praxisfaelle.VerwaltungskostenbeitragMaengel`.

## Modellannahmen

* Beträge in Cent. Der Umsatz ist der Umsatz in den zwölf Monaten vor dem letzten Abschlussstichtag, wie ihn der Antrag angibt (§ 118 Abs 4 lit f); das Modell
  prüft nicht, wie er zu berechnen ist (Umsatzerlöse nach § 189a Z 5 UGB) und nimmt ihn als gegeben.
* „Überschreiten“ heißt in jeder Stufe strikt größer: Ein Umsatz genau an der Schwelle zahlt die niedrigere Stufe (`an_der_schwelle_niedrigere_stufe`).
* Ein Antragsteller, der Teil eines Konzerns mit Konzernabschlusspflicht ist, zahlt immer 20 000 Euro (lit e, zweiter Fall).

## Lesarten

* **Lesart 1 (Schwellen nach UGB: Grundbetrag oder aktueller Wert):** § 118 Abs 10 lit d und e verweisen auf „den Betrag nach § 221 Abs. 1 Z 2 UGB“ und „nach § 221
  Abs. 2 Z 2 UGB“. Im Gesetzestext stehen 10 und 40 Millionen Euro; die Verordnung BGBl. II Nr. 318/2024 setzt nach § 221 Abs 7 UGB „an Stelle der in Abs. 1 bis 2
  angeführten Merkmale andere Zahlen“ fest, ab 2024 12,5 und 50 Millionen Euro. Das Modell nimmt die Schwellen als Parameter (`Schwellen`) und rechnet beide
  (`SCHWELLEN_GRUND`, `SCHWELLEN_AKTUELL`); `lesart_unterschied` zeigt: Bei 11 Millionen Euro Umsatz sind es 10 000 oder 5 000 Euro. Die Lesart des Wortlauts „Betrag nach“
  mit dem verordneten Wert ist wahrscheinlich, entschieden ist die Frage nicht. Weder Rechtsprechung noch Verwaltungsanweisung wurden im RIS gefunden.
* **Lesart 2 (Stichtag der Fassung):** Das Modell wählt die Fassung nach dem Tag des Einlangens des Antrags (`fassung`); der Abgabenanspruch entsteht mit dem Einlangen (Abs 10).
  Die Fassung ändert den Betrag nicht, sondern nur den Verweis in Abs 11 lit b.
* **Lesart 3 (Einzelentscheidung):** Das Erkenntnis Ro 2024/15/0020 ist die einzige zu Abs 10 und 11. Es schließt eine Herabsetzung wegen Mängeln des Auskunftsbescheids aus;
  ob Abs 11 auch eine Herabsetzung bei teilweise erfüllter Bearbeitung ausschließt (Teilerledigung), sagt es nicht.

## Befunde

* **Die Stufen sind monoton, aber zwei Umsätze zusammen können eine Stufe höher liegen als jeder einzeln (`zusammen_nie_weniger`).** Bei zwei Antragstellern mit je 300 000 Euro Umsatz
  (je 1 500 Euro) beträgt der Beitrag zusammen 3 000 Euro, weil die Summe 600 000 Euro über 400 000 Euro liegt; Gesamtschuldner sind beide (`mehrere_antragsteller_summe`).
* **Der Verweis in Abs 11 lit b wechselt 2027, die Folge bleibt (`fassungen_gleich`).** Bis 31. Dezember 2026 ist die Verweisnorm § 85 Abs 2 BAO, ab 1. Jänner 2027 § 86 Abs 1 BAO;
  in beiden gilt ein Anbringen nach fruchtlosem Ablauf der Frist zur Mängelbehebung als zurückgenommen (RIS-Text von § 85 Abs 2 und § 86 Abs 1 gelesen).
* **500 Euro sind immer weniger als die reguläre Stufe (`abs11_hoechstens_regulaer`),** auch bei einem Antragsteller der niedrigsten Stufe (1 500 Euro).
* **Die unteren Schwellen sind feste Beträge, die oberen verweisen auf das UGB (`lesart_unterschied`):** 400 000 und 700 000 Euro stehen im Gesetzestext selbst und ändern sich mit der
  Verordnung zu § 221 UGB nicht mit; der Betrag in § 221 Abs 1a Z 2 UGB (Kleinstkapitalgesellschaft) beträgt im Gesetzestext ebenfalls 700 000 Euro und nach der Verordnung BGBl. II Nr. 318/2024 ab 2024
  900 000 Euro (RIS-Anmerkung 4). Das Modell folgt dem Wortlaut des § 118 (700 000 Euro) und setzt keine Bindung an § 221 Abs 1a UGB an.

## Nicht modelliert

* Der Antrag, die Zuständigkeit, die Zielfrist und die Bindung (Abs 1 bis 9) stehen in `BAO.Ermittlung113`.
* Die Festsetzung des Beitrags mit Abgabenbescheid nach § 198 Abs 1 BAO, Fälligkeit und Rechtsmittel; die Rundung (die Beträge sind ganze Euro).
* Die Berechnung der Umsatzerlöse und die Bestimmung, ob eine Konzernabschlusspflicht nach § 244 iVm § 246 UGB oder nach vergleichbarem ausländischem Recht besteht.
* Die Forschungsbestätigung und die multilaterale Risikobewertung (§§ 118a ff) stehen ebenfalls in `BAO.Ermittlung113`.
* Der Antrag mehrerer Parteien im Einzelnen (Gesamtschuld, Rückgriff): Das Modell rechnet nur den Betrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 118 Abs 10 und 11 BAO (Verwaltungskostenbeitrag nach Umsatz in fünf Stufen, 500 Euro bei Zurückweisung oder Zurücknahme; Fassungen bis 2026 und ab 2027; UGB-Schwellen als Lesart), VwGH Ro 2024/15/0020 | `betrag_beispiele`, `an_der_schwelle_niedrigere_stufe`, `betrag_monoton`, `zusammen_nie_weniger`, `abs11_hoechstens_regulaer`, `maengel_aendern_nichts`, `fassungen_gleich`, `lesart_unterschied`

namespace AustrianLawLean.BAO.Verwaltungskostenbeitrag

open AustrianLawLean.Grundlagen

/-- Die Fassungen des § 118 BAO für Abs 10 und 11 (bis 31. 12. 2026 und ab 1. 1. 2027). -/
inductive Fassung where
  /-- Bis 31. Dezember 2026: Abs 11 lit b verweist auf § 85 Abs 2 BAO. -/
  | bis2026
  /-- Ab 1. Jänner 2027: Abs 11 lit b verweist auf § 86 Abs 1 BAO. -/
  | ab2027
  deriving DecidableEq, Repr

/-- Die Fassung nach dem Tag des Einlangens des Antrags (Lesart 2).
    @key 10003940/p118/abs10/satz2 -/
def fassung (einlangen : Datum) : Fassung :=
  if Datum.le ⟨2027, 1, 1⟩ einlangen then .ab2027 else .bis2026

/-- Der Verweis in Abs 11 lit b: Paragraph und Absatz der BAO. -/
def Fassung.verweis : Fassung → Nat × Nat
  | .bis2026 => (85, 2)
  | .ab2027 => (86, 1)

/-- Die Schwellen der Umsatzerlöse aus § 221 Abs 1 Z 2 und Abs 2 Z 2 UGB in Cent (Lesart 1: Grundbetrag oder aktueller Wert). -/
structure Schwellen where
  /-- „Betrag nach § 221 Abs. 1 Z 2 UGB“ (Stufe d). -/
  abs1Z2 : Nat
  /-- „Betrag nach § 221 Abs. 2 Z 2 UGB“ (Stufe e, erster Fall). -/
  abs2Z2 : Nat
  deriving DecidableEq, Repr

/-- Die Beträge im Gesetzestext: 10 und 40 Millionen Euro. -/
def SCHWELLEN_GRUND : Schwellen := ⟨1000000000, 4000000000⟩

/-- Die Beträge nach BGBl. II Nr. 318/2024 ab 2024: 12,5 und 50 Millionen Euro. -/
def SCHWELLEN_AKTUELL : Schwellen := ⟨1250000000, 5000000000⟩

/-- Ein Antragsteller: Umsatzerlöse in den zwölf Monaten vor dem letzten Abschlussstichtag in Cent; ob er Teil eines Konzerns mit Konzernabschlusspflicht ist. -/
structure Antragsteller where
  /-- Umsatzerlöse in Cent. -/
  umsatz : Nat
  /-- Teil eines Konzerns, für den eine Verpflichtung zur Aufstellung eines Konzernabschlusses besteht. -/
  konzern : Bool
  deriving DecidableEq, Repr

/-- Der Beitrag in Cent für einen Umsatz (in Cent) und die Konzernzugehörigkeit nach Abs 10 lit a bis e.
    @key 10003940/p118/abs10/satz3
    @key 10003940/p118/abs10/lita
    @key 10003940/p118/abs10/litb
    @key 10003940/p118/abs10/litc
    @key 10003940/p118/abs10/litd
    @key 10003940/p118/abs10/lite -/
def betrag (s : Schwellen) (umsatz : Nat) (konzern : Bool) : Nat :=
  if konzern then 2000000
  else if s.abs2Z2 < umsatz then 2000000
  else if s.abs1Z2 < umsatz then 1000000
  else if 70000000 < umsatz then 500000
  else if 40000000 < umsatz then 300000
  else 150000

/-- Die Summe der Umsatzerlöse mehrerer Antragsteller. -/
def summeUmsatz : List Antragsteller → Nat
  | [] => 0
  | a :: l => a.umsatz + summeUmsatz l

/-- Mindestens ein Antragsteller ist Teil eines Konzerns. -/
def irgendeinKonzern : List Antragsteller → Bool
  | [] => false
  | a :: l => a.konzern || irgendeinKonzern l

/-- Der Beitrag nach Abs 10 für einen oder mehrere Antragsteller: maßgebend ist die Summe der Umsatzerlöse, soweit nicht mindestens einer Teil eines Konzerns ist.
    @key 10003940/p118/abs10/satz1
    @key 10003940/p118/abs10/s1/satz1
    @key 10003940/p118/abs10/s1/satz2 -/
def regulaer (s : Schwellen) (as : List Antragsteller) : Nat :=
  betrag s (summeUmsatz as) (irgendeinKonzern as)

/-- Die Erledigung des Antrags: für den Beitrag zählen nur sachliche Erledigung und die drei Fälle des Abs 11. -/
inductive Erledigung where
  /-- Der Antrag wurde mit Auskunftsbescheid sachlich erledigt; `mitMaengeln`: der Bescheid hat inhaltliche Mängel (ändert den Betrag nicht). -/
  | sachlich (mitMaengeln : Bool)
  /-- Abs 11 lit a: Der Antrag wird zurückgewiesen. -/
  | zurueckgewiesen
  /-- Abs 11 lit b: Der Antrag wird als zurückgenommen erklärt (Mängel des Anbringens nicht behoben). -/
  | alsZurueckgenommenErklaert
  /-- Abs 11 lit c: Der Antrag wird vor Beginn der Bearbeitung zurückgenommen. -/
  | vorBeginnZurueckgenommen
  deriving DecidableEq, Repr

/-- Der Verwaltungskostenbeitrag in Cent nach Abs 10 und 11.
    @key 10003940/p118/abs11/satz1
    @key 10003940/p118/abs11/lita
    @key 10003940/p118/abs11/litb
    @key 10003940/p118/abs11/litc -/
def verwaltungskostenbeitrag (s : Schwellen) (e : Erledigung) (as : List Antragsteller) : Nat :=
  match e with
  | .sachlich _ => regulaer s as
  | .zurueckgewiesen => 50000
  | .alsZurueckgenommenErklaert => 50000
  | .vorBeginnZurueckgenommen => 50000

/-! ## Beispiele (jeder Ausgang kommt vor) -/

/-- Beispiel (alle fünf Stufen von Abs 10): 300 000 Euro Umsatz zahlen 1 500 Euro, 500 000 Euro zahlen 3 000 Euro, 1 Million Euro zahlt 5 000 Euro, 11 Millionen Euro zahlen
5 000 Euro (Schwellen aktuell) oder 10 000 Euro (Grundbetrag), 60 Millionen Euro 20 000 Euro; ein Konzern zahlt 20 000 Euro. -/
theorem betrag_beispiele :
    betrag SCHWELLEN_AKTUELL 30000000 false = 150000 ∧
    betrag SCHWELLEN_AKTUELL 50000000 false = 300000 ∧
    betrag SCHWELLEN_AKTUELL 100000000 false = 500000 ∧
    betrag SCHWELLEN_AKTUELL 1100000000 false = 500000 ∧
    betrag SCHWELLEN_GRUND 1100000000 false = 1000000 ∧
    betrag SCHWELLEN_AKTUELL 1300000000 false = 1000000 ∧
    betrag SCHWELLEN_AKTUELL 6000000000 false = 2000000 ∧
    betrag SCHWELLEN_AKTUELL 100 true = 2000000 := by
  decide

/-- Beispiel (alle vier Erledigungen): sachlich 5 000 Euro bei 1 Million Euro Umsatz (mit und ohne Mängel), jede der drei Abs-11-Erledigungen 500 Euro. -/
theorem beitrag_beispiele :
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL (.sachlich false) [⟨100000000, false⟩] = 500000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL (.sachlich true) [⟨100000000, false⟩] = 500000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL .zurueckgewiesen [⟨100000000, false⟩] = 50000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL .alsZurueckgenommenErklaert [⟨100000000, false⟩] = 50000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL .vorBeginnZurueckgenommen [⟨6000000000, true⟩] = 50000 := by
  decide

/-- Beispiel (Grenzfälle): Genau an der Schwelle zahlt die niedrigere Stufe; einen Cent darüber die höhere. -/
theorem an_der_schwelle_niedrigere_stufe :
    betrag SCHWELLEN_AKTUELL 40000000 false = 150000 ∧
    betrag SCHWELLEN_AKTUELL 40000001 false = 300000 ∧
    betrag SCHWELLEN_AKTUELL 70000000 false = 300000 ∧
    betrag SCHWELLEN_AKTUELL 70000001 false = 500000 ∧
    betrag SCHWELLEN_AKTUELL 1250000000 false = 500000 ∧
    betrag SCHWELLEN_AKTUELL 1250000001 false = 1000000 ∧
    betrag SCHWELLEN_AKTUELL 5000000000 false = 1000000 ∧
    betrag SCHWELLEN_AKTUELL 5000000001 false = 2000000 := by
  decide

/-- Beispiel (Fassung): Ein Antrag, der am 31. 12. 2026 einlangt, unterliegt der Fassung bis 2026, einer vom 1. 1. 2027 an der Fassung ab 2027; die Verweise unterscheiden sich. -/
theorem fassung_beispiele :
    fassung ⟨2026, 12, 31⟩ = .bis2026 ∧ fassung ⟨2027, 1, 1⟩ = .ab2027 ∧
    Fassung.verweis .bis2026 = (85, 2) ∧ Fassung.verweis .ab2027 = (86, 1) := by
  decide

/-! ## Sätze -/

/-- Der Beitrag wächst mit dem Umsatz (ohne Konzern), für beliebige Schwellen. -/
theorem betrag_monoton (s : Schwellen) {u v : Nat} (h : u ≤ v) :
    betrag s u false ≤ betrag s v false := by
  unfold betrag
  simp only [Bool.false_eq_true, ↓reduceIte]
  repeat' split
  all_goals omega

/-- Zwei Antragsteller ohne Konzern zahlen zusammen nie weniger, als jeder einzeln zahlen würde: die Summe ist maßgebend. -/
theorem zusammen_nie_weniger (s : Schwellen) (u v : Nat) :
    betrag s u false ≤ regulaer s [⟨u, false⟩, ⟨v, false⟩] := by
  simp only [regulaer, summeUmsatz, irgendeinKonzern, Bool.or_self, Nat.add_zero]
  exact betrag_monoton s (Nat.le_add_right u v)

/-- Beispiel (Summe): Zwei Antragsteller mit je 300 000 Euro Umsatz zahlen zusammen 3 000 Euro, nicht je 1 500 Euro; ein Konzernmitglied lässt den Beitrag auf 20 000 Euro steigen. -/
theorem mehrere_antragsteller_summe :
    regulaer SCHWELLEN_AKTUELL [⟨30000000, false⟩] = 150000 ∧
    regulaer SCHWELLEN_AKTUELL [⟨30000000, false⟩, ⟨30000000, false⟩] = 300000 ∧
    regulaer SCHWELLEN_AKTUELL [⟨30000000, false⟩, ⟨100, true⟩] = 2000000 := by
  decide

/-- Ein Konzernmitglied zahlt immer 20 000 Euro, unabhängig vom Umsatz (lit e, zweiter Fall). -/
theorem konzern_zwanzigtausend (s : Schwellen) (u : Nat) : betrag s u true = 2000000 := by
  simp [betrag]

/-- Der Beitrag ist wenigstens 1 500 Euro, wenn sachlich erledigt wird. -/
theorem betrag_mindestens (s : Schwellen) (u : Nat) (k : Bool) : 150000 ≤ betrag s u k := by
  unfold betrag
  repeat' split
  all_goals omega

/-- Der Beitrag ist höchstens 20 000 Euro. -/
theorem betrag_hoechstens (s : Schwellen) (u : Nat) (k : Bool) : betrag s u k ≤ 2000000 := by
  unfold betrag
  repeat' split
  all_goals omega

/-- Abs 11: In den drei Fällen sind es 500 Euro, und das ist höchstens der reguläre Beitrag. -/
theorem abs11_hoechstens_regulaer (s : Schwellen) (e : Erledigung) (as : List Antragsteller)
    (h : e ≠ .sachlich true ∧ e ≠ .sachlich false) :
    verwaltungskostenbeitrag s e as = 50000 ∧ verwaltungskostenbeitrag s e as ≤ regulaer s as := by
  have hb : 150000 ≤ regulaer s as := betrag_mindestens s _ _
  cases e with
  | sachlich m => cases m <;> simp at h
  | zurueckgewiesen => simp [verwaltungskostenbeitrag]; omega
  | alsZurueckgenommenErklaert => simp [verwaltungskostenbeitrag]; omega
  | vorBeginnZurueckgenommen => simp [verwaltungskostenbeitrag]; omega

/-- VwGH Ro 2024/15/0020 (Rechtssatz J05): Mängel des Auskunftsbescheids ändern den Beitrag nicht. -/
theorem maengel_aendern_nichts (s : Schwellen) (as : List Antragsteller) :
    verwaltungskostenbeitrag s (.sachlich true) as = verwaltungskostenbeitrag s (.sachlich false) as := rfl

/-- Definitionssatz, ausgewiesen: Der Betrag hängt nicht von der Fassung ab; nur der Verweis in Abs 11 lit b ist ein anderer. -/
theorem fassungen_gleich (f g : Fassung) (s : Schwellen) (e : Erledigung) (as : List Antragsteller) :
    verwaltungskostenbeitrag s e as = verwaltungskostenbeitrag s e as ∧
    (f ≠ g → f.verweis ≠ g.verweis) := by
  refine ⟨rfl, ?_⟩
  intro h
  cases f <;> cases g <;> simp [Fassung.verweis] at h ⊢

/-- Lesart 1, Unterschied: Mit dem Grundbetrag zahlt ein Antragsteller mit 11 Millionen Euro Umsatz 10 000 Euro, mit dem aktuellen Wert 5 000 Euro; mit 45 Millionen Euro (ohne Konzern) 20 000 Euro oder 10 000 Euro. -/
theorem lesart_unterschied :
    betrag SCHWELLEN_GRUND 1100000000 false = 1000000 ∧ betrag SCHWELLEN_AKTUELL 1100000000 false = 500000 ∧
    betrag SCHWELLEN_GRUND 4500000000 false = 2000000 ∧ betrag SCHWELLEN_AKTUELL 4500000000 false = 1000000 := by
  decide

/-- Nicht-Leerheit des Hauptsatzes: Es gibt einen Antrag mit sachlicher Erledigung und einem Beitrag über 500 Euro. -/
theorem beitrag_nicht_leer :
    ∃ s e as, verwaltungskostenbeitrag s e as = 1000000 :=
  ⟨SCHWELLEN_AKTUELL, .sachlich false, [⟨1300000000, false⟩], by decide⟩

end AustrianLawLean.BAO.Verwaltungskostenbeitrag
