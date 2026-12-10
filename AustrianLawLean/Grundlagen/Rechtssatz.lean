/-!
# Rechtssatz als Beleg: Nummer, Gericht, Normen, Zahl der Entscheidungen

Fassung: RIS, Rechtsprechung abgefragt am 10. Dezember 2026, CC BY 4.0. Dieses Modul zitiert keine Norm; es
liefert nur die Struktur, in der die Module der Methodenschicht (AP 173) ihre Belege führen.

## Was modelliert ist

Ein **Rechtssatz** des RIS fasst die Aussage einer oder mehrerer Entscheidungen zusammen. Das Modell hält von ihm vier Dinge fest
(`Rechtssatz`): die Nummer (beim OGH `RS…`, beim VwGH und VfGH die ECLI eines Rechtssatzes), das Gericht (`Gericht`), die Normen,
auf die der Rechtssatz sich im RIS bezieht, und die Zahl der Entscheidungen, die ihn tragen. Dazu kommt ein Wortlautauszug als
`leitsatz`.

Wann ein Rechtssatz **gefestigt** heißt (`gefestigt`), sagt kein Gesetz und kein Rechtssatz, den dieses Paket gelesen hat. Das Modell
nimmt deshalb eine Schwelle als Parameter: ein Rechtssatz ist gefestigt, wenn mindestens `schwelle` Entscheidungen ihn tragen. Wer
mit einer anderen Schwelle rechnet, bekommt andere Antworten (`schwelle_aendert_antwort`).

## Zählweise

* **OGH:** Zahl der Geschäftszahlen, die die Zeile „Rechtssatz RS…“ der RIS-Abfrage (`ris.py judikatur`) nennt, Gruppen in Klammern
  (verbundene Verfahren) als eine Entscheidung. Das ist die Zahl, die das RIS zum Abfragetag zeigt.
* **VwGH und VfGH:** Beim VwGH hat jede Entscheidung ihren eigenen Rechtssatz mit Hinweis auf den Stammrechtssatz; gezählt sind die
  Entscheidungen mit demselben Stammrechtssatz **unter den ersten 20 Treffern** der Abfrage (Untergrenze, nicht die ganze Zahl). Beim
  VfGH steht je Entscheidung ein Rechtssatz; gezählt ist 1.
* Dass mehrere Rechtssätze dasselbe sagen, wird nicht zusammengezählt (`belegt` fragt, ob **ein** Rechtssatz die Schwelle erreicht).

## Befunde

* **Gefestigt ist eine Frage der Schwelle** (`gefestigt_antitone`, `schwelle_aendert_antwort`): Je niedriger die Schwelle, desto mehr
  Rechtssätze sind gefestigt; mit der Schwelle 4 ist ein Rechtssatz mit 4 Entscheidungen gefestigt, mit 5 nicht.
* **Grenze beidseitig** (`gefestigt_grenze`): Ein Rechtssatz mit genau `schwelle` Entscheidungen ist gefestigt, einer mit einer
  Entscheidung weniger nicht.
* **Belegt** (`belegt`, `belegt_antitone`): Eine Regel gilt im Modell als belegt, wenn mindestens ein Rechtssatz der Liste die
  Schwelle erreicht; eine leere Liste belegt nie (`belegt_nil`).

## Nicht modelliert

* Der Inhalt des Rechtssatzes über den Wortlautauszug hinaus, die Fundstellen der Entscheidungen, deren Datum und Alter, abweichende
  Entscheidungen und die Frage, ob und wie weit ein Rechtssatz andere Gerichte bindet (siehe `Grundlagen.Auslegungsquellen`, Dateikopf:
  nicht belegt, offen).
* Dass ein Rechtssatz nach einer späteren Entscheidung überholt sein kann.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Rechtssatz

/-- Das Gericht, dessen Rechtssatz zitiert wird: OGH (RIS Justiz), VwGH, VfGH. -/
inductive Gericht where
  /-- Oberster Gerichtshof (und andere ordentliche Gerichte, soweit im RIS Justiz). -/
  | ogh
  /-- Verwaltungsgerichtshof. -/
  | vwgh
  /-- Verfassungsgerichtshof. -/
  | vfgh
  deriving DecidableEq, Repr

/-- Ein Rechtssatz des RIS als Beleg. `nummer` ist beim OGH die RS-Nummer, sonst die ECLI des Rechtssatzes; `normen` sind die im RIS
    angegebenen Normen; `entscheidungen` die Zahl der tragenden Entscheidungen (Zählweise im Dateikopf); `leitsatz` ein wörtlicher
    Auszug. -/
structure Rechtssatz where
  /-- RS-Nummer oder ECLI. -/
  nummer : String
  /-- Das Gericht. -/
  gericht : Gericht
  /-- Normen laut RIS. -/
  normen : List String
  /-- Zahl der Entscheidungen, die den Rechtssatz tragen. -/
  entscheidungen : Nat
  /-- Wörtlicher Auszug aus dem Rechtssatz. -/
  leitsatz : String
  deriving DecidableEq, Repr

/-- Ein Rechtssatz ist gefestigt, wenn mindestens `schwelle` Entscheidungen ihn tragen. Die Schwelle ist ein Parameter (Dateikopf). -/
def gefestigt (schwelle : Nat) (r : Rechtssatz) : Bool := decide (schwelle ≤ r.entscheidungen)

/-- Die Regel ist belegt, wenn ein Rechtssatz der Liste gefestigt ist. -/
def belegt (schwelle : Nat) (rs : List Rechtssatz) : Bool := rs.any (gefestigt schwelle)

/-- **Satz (Grenze beidseitig):** Ein Rechtssatz mit genau `schwelle` Entscheidungen ist gefestigt, einer mit einer Entscheidung
    weniger nicht. -/
theorem gefestigt_grenze (s : Nat) (r r' : Rechtssatz) (h : r.entscheidungen = s) (h' : r'.entscheidungen + 1 = s) :
    gefestigt s r = true ∧ gefestigt s r' = false := by
  simp only [gefestigt, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

/-- **Satz (Monotonie):** Wer eine höhere Schwelle erreicht, erreicht auch jede niedrigere. -/
theorem gefestigt_antitone (s t : Nat) (h : s ≤ t) (r : Rechtssatz) (hr : gefestigt t r = true) : gefestigt s r = true := by
  simp only [gefestigt, decide_eq_true_eq] at hr ⊢
  omega

/-- **Satz (Monotonie der Belege):** Was bei höherer Schwelle belegt ist, ist es auch bei niedrigerer. -/
theorem belegt_antitone (s t : Nat) (h : s ≤ t) (rs : List Rechtssatz) (hr : belegt t rs = true) : belegt s rs = true := by
  simp only [belegt, List.any_eq_true] at hr ⊢
  obtain ⟨r, hm, hg⟩ := hr
  exact ⟨r, hm, gefestigt_antitone s t h r hg⟩

/-- Ausgewiesen: Eine leere Liste von Rechtssätzen belegt nichts. -/
theorem belegt_nil (s : Nat) : belegt s [] = false := rfl

/-- Beispiel (Nicht-Leerheit): Ein **erfundener** Rechtssatz mit vier Entscheidungen (die Nummer `RS0000000` ist keine echte RS-Nummer). -/
def beispielVier : Rechtssatz :=
  { nummer := "RS0000000", gericht := .ogh, normen := ["ABGB §6"], entscheidungen := 4, leitsatz := "Beispiel" }

/-- Beispiel (Nicht-Leerheit): Ein Rechtssatz mit drei Entscheidungen, eine weniger als `beispielVier`. -/
def beispielDrei : Rechtssatz := { beispielVier with entscheidungen := 3 }

/-- Nicht-Leerheit von `gefestigt_grenze`: Die Schwelle 4 trennt `beispielVier` und `beispielDrei`. -/
example : gefestigt 4 beispielVier = true ∧ gefestigt 4 beispielDrei = false :=
  gefestigt_grenze 4 beispielVier beispielDrei rfl rfl

/-- **Satz (die Schwelle ändert die Antwort):** Mit der Schwelle 4 ist `beispielVier` gefestigt, mit 5 nicht. Wer „gefestigt“ sagt,
    muss die Schwelle nennen. -/
theorem schwelle_aendert_antwort : gefestigt 4 beispielVier = true ∧ gefestigt 5 beispielVier = false := by decide

/-- Nicht-Leerheit von `belegt_antitone` und `gefestigt_antitone`: Mit der Schwelle 4 belegt, also auch mit 2. -/
example : belegt 2 [beispielDrei, beispielVier] = true :=
  belegt_antitone 2 4 (by decide) _ (by decide)

end AustrianLawLean.Grundlagen.Rechtssatz
