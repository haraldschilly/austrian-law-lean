import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.PStG.Zustaendigkeit

/-!
# Personenstandsgesetz 2013: Verfahren vor der Eheschließung und der Begründung einer eingetragenen Partnerschaft (§§ 14, 16 bis 18, 21, 23, 24 PStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. PStG 2013 § 14 (`NOR40147085`), § 16 (`NOR40147087`), § 17 (`NOR40147088`), § 18
(`NOR40189612`, seit 1. 4. 2017), § 21 (`NOR40147092`), § 23 (`NOR40147094`), § 24 (`NOR40189614`, seit 1. 4. 2017). Eine Abfrage mit `--datum 2028-01-01` liefert für alle 81
Bestimmungen des Gesetzes dieselben Dokumentnummern; eine kundgemachte Fassung ab dem 1. 1. 2027 gibt es nicht. Die Voraussetzungen der Ehefähigkeit und der Fähigkeit,
eine eingetragene Partnerschaft zu begründen, stehen im EheG und im EPG (`EPG/Begruendung.lean`), nicht hier; dieses Modul betrifft den Ablauf vor der Personenstandsbehörde.

Zitate:
* **§ 14 PStG:** „Die Personenstandsbehörde hat vor der Eheschließung die Ehefähigkeit der Verlobten auf Grund der vorgelegten Urkunden in einer mündlichen
  Verhandlung zu ermitteln; hierüber ist eine Niederschrift aufzunehmen.“ Gleich **§ 21 PStG** für die eingetragene Partnerschaft („die Fähigkeit der
  Partnerschaftswerber, diese zu begründen“).
* **§ 16 Abs 1 bis 4 PStG:** „(1) Bei der mündlichen Verhandlung müssen beide Verlobte anwesend sein. (2) Kann einem Verlobten das Erscheinen zur mündlichen Verhandlung
  nicht zugemutet und die Ehefähigkeit der Verlobten auch in seiner Abwesenheit ermittelt werden, ist die mündliche Verhandlung ohne ihn durchzuführen. (3) Treffen die
  Voraussetzungen des Abs. 2 auf beide Verlobte zu, hat die mündliche Verhandlung zu entfallen. (4) In den Fällen der Abs. 2 und 3 hat der betreffende Verlobte die für die
  Ermittlung der Ehefähigkeit und für Eintragungen erforderlichen Erklärungen über die Ehefähigkeit und allenfalls vorhandene gemeinsame voreheliche Kinder schriftlich
  abzugeben.“ Gleich **§ 23 PStG** für die Partnerschaftswerber.
* **§ 17 Abs 1 bis 4 PStG:** „(1) Die Personenstandsbehörde hat einer im § 35 Abs. 2 angeführten Person auf Antrag ein Ehefähigkeitszeugnis auszustellen. Vorher ist die
  Ehefähigkeit des Antragstellers in gleicher Weise wie für das Eingehen der Ehe im Inland zu ermitteln. (2) Im Ehefähigkeitszeugnis ist zu bescheinigen, dass die darin
  angeführten Verlobten die Ehe schließen können. (3) Das Ehefähigkeitszeugnis gilt für sechs Monate gerechnet vom Tag der Ausstellung. (4) Kommt es in einem Verfahren zur
  Eheschließung zu keiner Trauung innerhalb von sechs Monaten nach Feststellung der Ehefähigkeit, ist das Verfahren ohne Weiteres einzustellen. Gleiches gilt, wenn ein
  Verlobter eine Eheschließung mit einem anderen Partner oder ein Partnerschaftswerber die Begründung einer eingetragenen Partnerschaft mit einer anderen Person beantragt.“
* **§ 18 Abs 1 bis 3 PStG:** „(1) Die Personenstandsbehörde hat die Trauung in einer Form und an einem Ort vorzunehmen, die der Bedeutung der Ehe entsprechen. (2) Der
  Standesbeamte hat die Verlobten in Gegenwart von zwei Zeugen einzeln und nacheinander zu fragen, ob sie die Ehe miteinander eingehen wollen, und nach Bejahung der Frage
  auszusprechen, dass sie rechtmäßig verbundene Eheleute sind. (3) Die Trauung kann ohne oder mit nur einem Zeugen vorgenommen werden, wenn beide Verlobte dies erklären.“
* **§ 24 Abs 1 und 3 PStG:** „(1) Die Personenstandsbehörde hat einer im § 35 Abs. 2 angeführten Person auf Antrag eine Bestätigung der Fähigkeit, eine eingetragene Partnerschaft
  zu begründen, auszustellen.“ „(3) Die Bestätigung der Fähigkeit, eine eingetragene Partnerschaft zu begründen, gilt für sechs Monate, gerechnet vom Tag der Ausstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu „PStG 2013 §14“, „§16“, „§17“, „§24“ beim VwGH und beim OGH (Justiz) sowie zu „§14“ und „§17“ beim VfGH: jeweils 0 Treffer. Zu „PStG 2013 §18“ (VwGH) 5
Treffer, die Rechtssätze im Wortlaut:
* **VwGH Ra 2018/01/0264, 25. 9. 2018** (`ECLI:AT:VWGH:2018:RA2018010264.L03`): „Es obliegt der (jeweiligen) Personenstandsbehörde, den Ort zu bestimmen, wo eine Trauung stattfinden
  kann.“ Und: „Nach den Vorgaben des Gesetzes muss dieser Ort "der Bedeutung der Ehe entsprechen".“ (Rechtssatz L05, `ECLI:AT:VWGH:2018:RA2018010264.L05`): „Den Verlobten steht gemäß § 18 PStG 2013 alleine
  das Recht auf Vornahme der Trauung an einem Ort zu, "welcher der Bedeutung der Ehe entspricht".“ Das Modell bildet das nicht ab: Der Trauungsort ist keine Rechenregel, sondern ein Wertungsbegriff
  der Behörde (siehe „Nicht modelliert“); ein Rechtsanspruch auf einen bestimmten Ort besteht nach diesen Rechtssätzen nicht.
* **VwGH Ra 2016/01/0060, 24. 5. 2016** (`ECLI:AT:VWGH:2016:RA2016010060.L01`): Nach dem Begriffsverständnis des Personenstandsgesetzgebers sei unter einer Ehe ein Vertrag zwischen zwei Personen
  verschiedenen Geschlechts zu verstehen. Dieser Rechtssatz betrifft die Rechtslage vor der Aufhebung der Wortfolge „verschiedenen Geschlechtes“ in § 44 ABGB durch den VfGH (G 258-259/2017, 4. 12. 2017,
  `ECLI:AT:VFGH:2017:G258.2017`, Aufhebung der Wortfolge „verschiedenen Geschlechtes“ in § 44 ABGB); § 44 ABGB lautet heute „zwey Personen“. Das Modell übernimmt ihn nicht.

## Annahmen (Lesart)

1. **Fristende der sechs Monate (§ 17 Abs 3 und 4, § 24 Abs 3):** „Sechs Monate gerechnet vom Tag der Ausstellung“ lässt zwei Lesarten zu: Der Ausstellungstag zählt nicht mit (letzter Tag der
   Tag gleicher Benennung sechs Monate später, wie § 902 Abs 2 ABGB), oder er zählt als erster Tag mit (letzter Tag der Vortag davon). Das PStG ordnet keine Fristberechnung an; eine
   Rechtsprechungsstelle wurde nicht gefunden. Das Modell führt beide als Parameter (`Lesart`) und entscheidet nicht; die Beispiele in Fragen und Fall nennen die Lesart. Beide verwenden die
   Klemmregel am Monatsende (`Grundlagen.Datum.plusMonate`). Für die Frist nach § 17 Abs 4 („innerhalb von sechs Monaten nach Feststellung der Ehefähigkeit“) gilt dieselbe Lesart; wann die Ehefähigkeit
   „festgestellt“ ist, ist Parameter.
2. **Gleichlauf Ehe und eingetragene Partnerschaft:** §§ 21, 23, 24 stimmen mit §§ 14, 16, 17 in der Sache überein; das Modell verwendet dieselben Funktionen (`verhandlung`, `zeugnisGueltig`).
   Eine eigene Fassung für die eingetragene Partnerschaft gibt es nur dort, wo der Text abweicht (kein Zeugen- und Trauungsrecht in § 25 PStG: nicht modelliert).
3. **§ 16 Abs 2:** „Nicht zugemutet“ und „auch in seiner Abwesenheit ermittelt werden“ sind Parameter (`Verlobter`); beides muss zugleich vorliegen. Liegt nur die Unzumutbarkeit vor, folgt aus Abs 1, dass der Verlobte
   zu erscheinen hat (`mitBeiden`).

## Befunde

* **Mündliche Verhandlung (`verhandlung_beispiele`, `entfaellt_nur_wenn_beide`):** Beide Verlobte müssen anwesend sein; ist einem das Erscheinen nicht zumutbar und die Ehefähigkeit auch ohne ihn
  zu ermitteln, läuft die Verhandlung ohne ihn; trifft das auf beide zu, entfällt sie, und beide erklären schriftlich (`schriftlich_in_den_faellen_2_und_3`). Fehlt bei einem Unzumutbaren
  die Ermittelbarkeit, bleibt es bei der Anwesenheit.
* **Sechs Monate (`zeugnis_grenze`, `lesarten_unterscheiden_sich`):** Ein am 9. 12. 2026 ausgestelltes Ehefähigkeitszeugnis gilt nach der ersten Lesart am 9. 6. 2027 noch, am 10. 6. 2027 nicht mehr; nach der
  zweiten Lesart endet es einen Tag früher, am 8. 6. 2027. Wer in dieser Spanne heiraten will, findet im Gesetz keine Entscheidung (offen).
* **Verfahren und Trauung (`verfahren_beispiele`):** Ist die Ehefähigkeit am 9. 12. 2026 festgestellt, läuft das Verfahren bis Ende der Sechsmonatsfrist; eine Trauung nach dem Fristende ist nicht mehr im
  laufenden Verfahren möglich: Es ist einzustellen. Beantragt ein Verlobter vorher die Ehe mit einer anderen Person, ist es einzustellen.
* **Zeugen (`zeugen_grenze`):** Zwei Zeugen genügen immer; einer oder keiner nur, wenn beide Verlobte es erklären.
* **Zeugnis nur für den Personenkreis des § 35 Abs 2 (`zeugnisausstellung_beispiele`):** Das Zeugnis wird nur auf Antrag und für Personen des § 35 Abs 2 ausgestellt (anknüpfend an `Zustaendigkeit.imPersonenkreis`);
  `nichtImPersonenkreis` heißt: Abs 1 gibt keinen Anspruch, nicht: verboten.

## Nicht modelliert

* Die Ermittlung der Ehefähigkeit und der Fähigkeit zur Begründung einer eingetragenen Partnerschaft selbst (`EheG/`, `EPG/Begruendung.lean`), Urkunden und Nachweise (§§ 15, 22), die Niederschrift (§ 18 Abs 4 und 5, § 25), der Trauungsort und die
  Form der Trauung (§ 18 Abs 1: „der Bedeutung der Ehe entsprechen“; Wertungsbegriff, kein Rechtsanspruch auf einen bestimmten Ort nach VwGH Ra 2018/01/0264), Dolmetscher, Zustimmung des gesetzlichen Vertreters (§ 67 Abs 1 Z 2).
* Die Begründung der eingetragenen Partnerschaft (§ 25: die Partnerschaft gilt mit der Unterschrift unter die Niederschrift als begründet) ist nicht modelliert; für den Zeitpunkt, in dem die Partnerschaft zustande kommt, stellt § 6 Abs 2 EPG auf das Protokollieren der Erklärungen („wodurch die eingetragene Partnerschaft zustande kommt“) und § 25 Abs 1 PStG auf die Unterschrift unter der Niederschrift („Damit gilt die eingetragene Partnerschaft als begründet“) ab; ob das einen Unterschied macht, ist nicht entschieden und nicht modelliert.
* Fristen vor Eheschließung außerhalb der sechs Monate (Aufgebot gibt es im PStG nicht), die Gültigkeit ausländischer Ehefähigkeitszeugnisse und Verfahren vor ausländischen Behörden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PStG.Eheschliessung

open AustrianLawLean.Grundlagen
open AustrianLawLean.PStG.Zustaendigkeit (Person imPersonenkreis)

/-! ## Mündliche Verhandlung (§ 14, § 16, § 21, § 23 PStG) -/

/-- Die Angaben zu einem Verlobten (bzw. Partnerschaftswerber) für § 16 Abs 2 PStG. -/
structure Verlobter where
  /-- Das Erscheinen zur mündlichen Verhandlung ist ihm zumutbar. -/
  erscheinenZumutbar : Bool
  /-- Die Ehefähigkeit der Verlobten kann auch in seiner Abwesenheit ermittelt werden. -/
  auchOhneAnwesenheitErmittelbar : Bool
  deriving DecidableEq, Repr

/-- Wie die mündliche Verhandlung verläuft (§ 16 Abs 1 bis 3 PStG). -/
inductive Verhandlung where
  /-- Beide Verlobte müssen anwesend sein (Abs 1). -/
  | mitBeiden
  /-- Die Verhandlung wird ohne den ersten Verlobten durchgeführt (Abs 2). -/
  | ohneErsten
  /-- Die Verhandlung wird ohne den zweiten Verlobten durchgeführt (Abs 2). -/
  | ohneZweiten
  /-- Die mündliche Verhandlung entfällt (Abs 3). -/
  | entfaellt
  deriving DecidableEq, Repr

/-- § 16 Abs 2 PStG: Die Voraussetzungen, einen Verlobten von der Verhandlung auszunehmen: Erscheinen nicht zumutbar und Ehefähigkeit auch ohne ihn zu ermitteln (Annahme 3). -/
def ohneIhn (v : Verlobter) : Bool := !v.erscheinenZumutbar && v.auchOhneAnwesenheitErmittelbar

/-- § 16 Abs 1 bis 3 PStG (und § 23 PStG): Verlauf der mündlichen Verhandlung. -/
def verhandlung (a b : Verlobter) : Verhandlung :=
  if ohneIhn a && ohneIhn b then .entfaellt
  else if ohneIhn a then .ohneErsten
  else if ohneIhn b then .ohneZweiten
  else .mitBeiden

/-- § 16 Abs 4 PStG: Wer schriftlich Erklärungen abzugeben hat: In den Fällen des Abs 2 und 3 der betreffende Verlobte (erster, zweiter). -/
def schriftlicheErklaerung : Verhandlung → Bool × Bool
  | .mitBeiden => (false, false)
  | .ohneErsten => (true, false)
  | .ohneZweiten => (false, true)
  | .entfaellt => (true, true)

/-! ## Gültigkeit des Zeugnisses und Dauer des Verfahrens (§ 17 Abs 3 und 4, § 24 Abs 3 PStG) -/

/-- Die zwei Lesarten von „sechs Monate gerechnet vom Tag der Ausstellung“ (Annahme 1). -/
inductive Lesart where
  /-- Der Ausstellungstag zählt nicht mit: letzter Tag ist der Tag gleicher Benennung sechs Monate später (wie § 902 Abs 2 ABGB). -/
  | ausstellungstagNichtMitgezaehlt
  /-- Der Ausstellungstag zählt als erster Tag mit: letzter Tag ist der Vortag davon. -/
  | ausstellungstagMitgezaehlt
  deriving DecidableEq, Repr

/-- Der letzte Tag der Sechsmonatsfrist, die am Tag `beginn` (Ausstellung oder Feststellung) beginnt, nach der gewählten Lesart. -/
def letzterTag (l : Lesart) (beginn : Datum) : Datum :=
  match l with
  | .ausstellungstagNichtMitgezaehlt => Datum.plusMonate beginn 6
  | .ausstellungstagMitgezaehlt => Datum.vortag (Datum.plusMonate beginn 6)

/-- § 17 Abs 3, § 24 Abs 3 PStG: Das Ehefähigkeitszeugnis (die Bestätigung der Fähigkeit zur Begründung einer eingetragenen Partnerschaft) gilt am Tag `heute`, wenn
    dieser nicht nach dem letzten Tag der Frist liegt. -/
def zeugnisGueltig (l : Lesart) (ausgestellt heute : Datum) : Bool :=
  Datum.le heute (letzterTag l ausgestellt)

/-- Stand des Verfahrens zur Eheschließung (§ 17 Abs 4 PStG). -/
inductive Stand where
  /-- Das Verfahren läuft (die Sechsmonatsfrist ist nicht abgelaufen, noch keine Trauung). -/
  | laeuft
  /-- Die Trauung hat innerhalb der Frist stattgefunden. -/
  | abgeschlossen
  /-- Das Verfahren ist ohne Weiteres einzustellen. -/
  | einzustellen
  deriving DecidableEq, Repr

/-- § 17 Abs 4 PStG: Stand des Verfahrens am Tag `heute`. `feststellung`: Tag der Feststellung der Ehefähigkeit; `trauung`: Tag der Trauung, falls sie stattgefunden hat;
    `andererPartner`: ein Verlobter hat vor der Trauung eine Eheschließung mit einem anderen Partner oder die Begründung einer eingetragenen Partnerschaft mit einer anderen
    Person beantragt. -/
def verfahren (l : Lesart) (feststellung : Datum) (trauung : Option Datum) (heute : Datum) (andererPartner : Bool) : Stand :=
  if andererPartner then .einzustellen
  else
    match trauung with
    | some t => if Datum.le t (letzterTag l feststellung) then .abgeschlossen else .einzustellen
    | none => if Datum.le heute (letzterTag l feststellung) then .laeuft else .einzustellen

/-! ## Zeugnis und Zeugen (§ 17 Abs 1 und 2, § 18 Abs 2 und 3 PStG) -/

/-- Ergebnis der Prüfung, ob ein Ehefähigkeitszeugnis auszustellen ist (§ 17 Abs 1 und 2 PStG). -/
inductive Ausstellung where
  /-- Das Zeugnis ist auf Antrag auszustellen. -/
  | auszustellen
  /-- Die Person gehört nicht zu den Personen des § 35 Abs 2: Abs 1 gibt keinen Anspruch (nicht: verboten). -/
  | nichtImPersonenkreis
  /-- Die Ehefähigkeit ist nach der Ermittlung nicht gegeben: es kann nicht bescheinigt werden, dass die Verlobten die Ehe schließen können (Abs 2). -/
  | keineEhefaehigkeit
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 2 PStG: Ein Ehefähigkeitszeugnis (§ 24 PStG: Bestätigung für die eingetragene Partnerschaft) wird einer Person des § 35 Abs 2 auf Antrag ausgestellt, wenn die Fähigkeit
    ermittelt ist; bescheinigt wird sie nur, wenn sie gegeben ist. -/
def zeugnisausstellung (p : Person) (ehefaehig : Bool) : Ausstellung :=
  if !imPersonenkreis p then .nichtImPersonenkreis
  else if ehefaehig then .auszustellen
  else .keineEhefaehigkeit

/-- § 18 Abs 2 und 3 PStG: Genügt die Zahl der anwesenden Zeugen? Zwei Zeugen immer; weniger nur, wenn beide Verlobte es erklären. -/
def zeugenAusreichend (zeugen : Nat) (beideVerlobteErklaeren : Bool) : Bool :=
  decide (2 ≤ zeugen) || beideVerlobteErklaeren

/-! ## Sätze -/

/-- § 16: Alle Ausgänge von `verhandlung`. Ein Verlobter ist nur ausgenommen, wenn ihm das Erscheinen nicht zumutbar und die Ehefähigkeit auch ohne ihn ermittelbar ist. -/
theorem verhandlung_beispiele :
    let ja : Verlobter := ⟨true, true⟩
    let weg : Verlobter := ⟨false, true⟩
    let unmoeglich : Verlobter := ⟨false, false⟩
    verhandlung ja ja = .mitBeiden ∧
    verhandlung weg ja = .ohneErsten ∧
    verhandlung ja weg = .ohneZweiten ∧
    verhandlung weg weg = .entfaellt ∧
    verhandlung unmoeglich ja = .mitBeiden ∧
    verhandlung unmoeglich weg = .ohneZweiten := by
  decide

/-- Die Verhandlung entfällt nur, wenn die Voraussetzungen des Abs 2 auf beide zutreffen (nicht-trivialer Satz zu Abs 3). -/
theorem entfaellt_nur_wenn_beide (a b : Verlobter) (h : verhandlung a b = .entfaellt) :
    ohneIhn a = true ∧ ohneIhn b = true := by
  unfold verhandlung at h
  cases ha : ohneIhn a <;> cases hb : ohneIhn b <;> simp_all

/-- § 16 Abs 4: Die schriftliche Erklärung betrifft genau die Verlobten, die nicht erscheinen; wer erscheint, braucht sie nicht. -/
theorem schriftlich_in_den_faellen_2_und_3 :
    schriftlicheErklaerung .mitBeiden = (false, false) ∧
    schriftlicheErklaerung .ohneErsten = (true, false) ∧
    schriftlicheErklaerung .ohneZweiten = (false, true) ∧
    schriftlicheErklaerung .entfaellt = (true, true) := by
  decide

/-- § 17 Abs 3, beidseitig: Zeugnis vom 9. 12. 2026. Erste Lesart: gültig am 9. 6. 2027, nicht mehr am 10. 6. 2027. Zweite Lesart: gültig am 8. 6. 2027, nicht mehr am 9. 6. 2027.
    Zum Monatsende: Ausstellung am 31. 8. 2026, erste Lesart: letzter Tag der 28. 2. 2027 (Klemmregel), der 1. 3. 2027 nicht mehr. -/
theorem zeugnis_grenze :
    zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ ⟨2027, 6, 9⟩ = true ∧
    zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ ⟨2027, 6, 10⟩ = false ∧
    zeugnisGueltig .ausstellungstagMitgezaehlt ⟨2026, 12, 9⟩ ⟨2027, 6, 8⟩ = true ∧
    zeugnisGueltig .ausstellungstagMitgezaehlt ⟨2026, 12, 9⟩ ⟨2027, 6, 9⟩ = false ∧
    zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = true ∧
    zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-- Befund: Die beiden Lesarten weichen um einen Tag voneinander ab: Am 9. 6. 2027 gilt ein Zeugnis vom 9. 12. 2026 nach der einen Lesart noch, nach der anderen nicht mehr. Das Gesetz entscheidet nicht
    (Lesart, offen). -/
theorem lesarten_unterscheiden_sich :
    zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ ⟨2027, 6, 9⟩ = true ∧
    zeugnisGueltig .ausstellungstagMitgezaehlt ⟨2026, 12, 9⟩ ⟨2027, 6, 9⟩ = false := by
  decide

/-- Ein früherer Tag ist nie weniger gültig: Gilt das Zeugnis an einem Tag, gilt es an jedem früheren (Monotonie, ausgewiesen aus der Ordnung der Daten). -/
theorem zeugnis_frueher_gueltig (l : Lesart) (ausgestellt h1 h2 : Datum)
    (hle : Datum.le h1 h2 = true) (hg : zeugnisGueltig l ausgestellt h2 = true) :
    zeugnisGueltig l ausgestellt h1 = true := by
  simp only [zeugnisGueltig, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle hg ⊢
  omega

/-- § 17 Abs 4: Ausgänge von `verfahren`. Ehefähigkeit festgestellt am 9. 12. 2026 (erste Lesart, Frist bis 9. 6. 2027). Am 1. 3. 2027 ohne Trauung läuft es; am 10. 6. 2027 ohne Trauung ist es einzustellen; die
    Trauung am 9. 6. 2027 schließt es ab, die am 10. 6. 2027 nicht mehr; ein Antrag auf Ehe mit einer anderen Person stellt es ein. -/
theorem verfahren_beispiele :
    verfahren .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ none ⟨2027, 3, 1⟩ false = .laeuft ∧
    verfahren .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ none ⟨2027, 6, 9⟩ false = .laeuft ∧
    verfahren .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ none ⟨2027, 6, 10⟩ false = .einzustellen ∧
    verfahren .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ (some ⟨2027, 6, 9⟩) ⟨2027, 6, 9⟩ false = .abgeschlossen ∧
    verfahren .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ (some ⟨2027, 6, 10⟩) ⟨2027, 6, 10⟩ false = .einzustellen ∧
    verfahren .ausstellungstagNichtMitgezaehlt ⟨2026, 12, 9⟩ none ⟨2027, 3, 1⟩ true = .einzustellen := by
  decide

/-- § 18 Abs 2 und 3: Zwei Zeugen genügen immer, ein Zeuge oder keiner nur mit der Erklärung beider Verlobter (beidseitig an der Grenze von zwei Zeugen). -/
theorem zeugen_grenze :
    zeugenAusreichend 2 false = true ∧ zeugenAusreichend 1 false = false ∧
    zeugenAusreichend 0 false = false ∧ zeugenAusreichend 1 true = true ∧ zeugenAusreichend 0 true = true := by
  decide

/-- § 17 Abs 1 und 2: Alle Ausgänge von `zeugnisausstellung`. Ein ausländischer Staatsangehöriger ohne Flüchtlingseigenschaft ist nicht im Personenkreis des § 35 Abs 2. -/
theorem zeugnisausstellung_beispiele :
    zeugnisausstellung { Zustaendigkeit.fremde with oesterreicher := true } true = .auszustellen ∧
    zeugnisausstellung { Zustaendigkeit.fremde with oesterreicher := true } false = .keineEhefaehigkeit ∧
    zeugnisausstellung Zustaendigkeit.fremde true = .nichtImPersonenkreis := by
  decide

end AustrianLawLean.PStG.Eheschliessung
