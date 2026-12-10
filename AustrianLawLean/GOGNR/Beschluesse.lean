import AustrianLawLean.BVG.Gesetzgebung

/-!
# Beschlüsse im Nationalrat und in den Ausschüssen: Anwesenheit und Mehrheiten (§§ 48, 64, 82, 41 GOG-NR)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Geschäftsordnungsgesetz 1975 (GOG-NR, Gesetzesnummer 10000576): § 82
(`NOR40166735`, ab 1. Jänner 2015), § 48 (`NOR12008339`, ab 1. Oktober 1975), § 64 (`NOR12011656`, ab 1. September 1986), § 41
(`NOR40170791`, ab 1. August 2015). Für alle vier Bestimmungen liefert die Abfrage mit dem Fassungsdatum 1. Jänner 2028 dieselbe
Dokumentnummer: **Eine Fassung ab 2027 ist im RIS nicht kundgemacht.**

Zitate:
* **§ 82 Abs 1 GOG-NR:** „Zu einem Beschluß des Nationalrates ist, soweit im folgenden nicht anderes bestimmt ist, die Anwesenheit von einem Drittel der Abgeordneten und die unbedingte Mehrheit der abgegebenen Stimmen erforderlich.“
* **§ 82 Abs 2 Z 1 GOG-NR:** „Verfassungsgesetze oder in einfachen Gesetzen enthaltene Verfassungsbestimmungen können nur in Anwesenheit von mindestens der Hälfte der Abgeordneten und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen beschlossen werden.“
* **§ 82 Abs 2 Z 2 GOG-NR:** „Dieses Bundesgesetz kann nur in Anwesenheit von mindestens der Hälfte der Abgeordneten und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen abgeändert werden.“
* **§ 82 Abs 2 Z 3 bis 5 GOG-NR:** „Zur Wiederholung eines Gesetzesbeschlusses, gegen den der Bundesrat Einspruch erhoben hat, ist die Anwesenheit der Hälfte der Abgeordneten notwendig. 4. Zu einem Beschluß des Nationalrates, mit dem der Bundesregierung oder einzelnen ihrer Mitglieder das Vertrauen versagt wird, ist die Anwesenheit der Hälfte der Abgeordneten erforderlich. 5. Zu einem Beschluß des Nationalrates, mit dem eine Anklage gegen Mitglieder der Bundesregierung oder ihnen hinsichtlich der Verantwortlichkeit gleichgestellte Organe wegen Gesetzesverletzung erhoben wird, bedarf es der Anwesenheit von mehr als der Hälfte der Abgeordneten.“
* **§ 82 Abs 2 Z 6 GOG-NR:** „Zu einem Beschluß des Nationalrates auf Einberufung der Bundesversammlung durch den Bundeskanzler gemäß Art. 60 Abs. 6 B-VG ist die Anwesenheit von mindestens der Hälfte der Abgeordneten und eine Mehrheit von zwei Dritteln der abgegebenen Stimmen erforderlich.“
* **§ 82 Abs 2 Z 8 GOG-NR:** „Ferner bedarf es in den Fällen der §§ 44 Abs. 2, 49 Abs. 5 und 6, 53 Abs. 7 und 57 Abs. 5 dieses Bundesgesetzes einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
* **§ 48 Abs 1 GOG-NR:** „Die Anwesenheit der zu einem Beschlusse des Nationalrates notwendigen Anzahl von Abgeordneten ist nur bei Abstimmungen und Wahlen erforderlich.“
* **§ 64 Abs 2 und 3 GOG-NR:** „Die Abgabe der Stimme hat durch Bejahung oder Verneinung der Frage ohne Begründung zu erfolgen. (3) Bei Stimmengleichheit wird die Frage als verneint angesehen.“
* **§ 41 Abs 1 Satz 1 GOG-NR:** „Jeder Ausschuß ist beschlußfähig, wenn mehr als die Hälfte der Mitglieder anwesend ist.“
* **§ 41 Abs 9 GOG-NR:** „Jeder Beschluß des Ausschusses wird — soweit nicht ausdrücklich anderes bestimmt ist — mit Stimmenmehrheit der anwesenden Ausschußmitglieder gefaßt. Der Obmann übt sein Stimmrecht gleich den anderen Mitgliedern aus. Auf die Ausübung des Stimmrechtes findet § 64 sinngemäß Anwendung. Bei Stimmengleichheit gilt der Antrag als abgelehnt.“

Die Quoren des B-VG selbst (Art 31, Art 44 Abs 1, Art 42 Abs 4) stehen in `BVG/Gesetzgebung.lean`; dieses Modul schließt daran an und zeigt, dass § 82 Abs 1 und Abs 2 Z 1 GOG-NR sie wiederholen (`einfach_wie_bvg`, `verfassung_wie_bvg`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "GOG-NR §82" --gericht Vfgh` und `"GOG §82"` (jeweils 0 Treffer); zu § 33 GOG-NR (Untersuchungsausschüsse) siehe `GOGNR/Minderheitsrechte.lean`. Keine Rechtsprechung zu den Quoren des § 82; die Quoren des B-VG selbst prüft der VfGH im Rahmen von Art 140 B-VG (siehe `BVG/Gesetzgebung.lean`).

## Befunde

* **§ 82 Abs 1 wiederholt Art 31 B-VG (`einfach_wie_bvg`):** 61 Anwesende, 40 zu 21 Stimmen genügen, 60 Anwesende nicht (`anwesenheit_grenzen`). Ausgewiesen: Das Modell ist dasselbe Prädikat wie `Gesetzgebung.beschlussEinfach`.
* **Die „Hälfte“ und „mehr als die Hälfte“ führen bei 183 Mitgliedern zur selben Zahl (`haelfte_gleich_mehr_als_haelfte`):** Mindestens 92 Anwesende. Der Unterschied im Wortlaut von Z 3, 4 und 6 („die Hälfte“, „mindestens die Hälfte“) und Z 5 („mehr als die Hälfte“) hat bei der ungeraden Zahl von 183 Abgeordneten keine Wirkung; bei einer geraden Zahl hätte er eine.
* **Stimmengleichheit verneint immer (`stimmengleichheit_verneint`):** Bei jedem Beschlusstyp des Modells, auch bei den Mehrheiten von zwei Dritteln.
* **Ein Beschluss mit Verfassungsmehrheit erfüllt auch die übrigen Quoren der Ziffern 3, 4 und 5 (`verfassungsmehrheit_genuegt_fuer_anwesenheitsfaelle`).**
* **Ausschuss (`ausschuss_beschlussfaehig_grenze`, `ausschuss_gleichheit_abgelehnt`):** In einem Ausschuss mit 9 Mitgliedern sind 5 Anwesende beschlussfähig, 4 nicht; bei 4 zu 4 Stimmen ist der Antrag abgelehnt. Wer Stimmenmehrheit „der anwesenden Mitglieder“ als mehr als die Hälfte der Anwesenden liest, kommt bei Abgabe aller Stimmen (kein Enthalten nach § 64 Abs 2) zum selben Ergebnis wie bei „mehr Ja als Nein“ (`lesarten_gleich_ohne_enthaltung`).

**Annahmen und Lesarten:** (1) Die Zahl der Abgeordneten ist 183 (§ 1 Abs 1 NRWO 1992, `BVG.Verfassungsgesetz.mitglieder`). (2) Abgegebene Stimmen sind Ja plus Nein (§ 64 Abs 2: kein Enthalten); mindestens eine Ja-Stimme ist Modellannahme wie in `BVG/Gesetzgebung.lean`. (3) **Z 8 (Zweidrittelmehrheit der abgegebenen Stimmen für Absetzung und Vertagung)** nennt nur die Mehrheit; das Modell verlangt daneben die Anwesenheit von einem Drittel nach Abs 1 (Lesart, keine Rechtsprechung). (4) **Z 2a** (Informationsordnungsgesetz) hat dasselbe Quorum wie Z 2 und wird hier nicht eigens geführt. (5) In § 41 Abs 9 ist offen, ob „Stimmenmehrheit der anwesenden Ausschußmitglieder“ mehr Ja als Nein oder mehr als die Hälfte der Anwesenden meint; ohne Stimmenthaltung (§ 64 Abs 2 gilt sinngemäß) macht es keinen Unterschied (`lesarten_gleich_ohne_enthaltung`); das Modell nimmt „mehr Ja als Nein“ an.

## Nicht modelliert

* Die weiteren Beschlusserfordernisse des § 82 Abs 2 (Z 1a, 2a, 7 und 7a: Verfassungsmehrheit für Unionsvertrag, Informationsordnungsgesetz, Art 14 Abs 10 B-VG, Grenzänderungen) außer dem, was in `Beschlussart` steht; Wahlen (§ 82 Abs 3, § 87), Abstimmung durch Zählung, elektronische und namentliche Abstimmung (§ 66, siehe `GOGNR/Minderheitsrechte.lean`).
* Die Beschlüsse mit Zweidrittelmehrheit der anwesenden Ausschussmitglieder (§ 41 Abs 2 und 6) und die Wahlen im Ausschuss (§ 41 Abs 10).
* Wie die Stimmen gezählt werden, Pairing, Stimmrecht des Präsidenten (§ 68) und ob jemand wirklich anwesend ist.
* Die Abstimmung im Bundesrat und die Ausschüsse des Bundesrates (`BVG/Bundesrat.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.Beschluesse

open BVG

/-- § 1 Abs 1 NRWO 1992: Der Nationalrat besteht aus 183 Mitgliedern (importiert aus dem B-VG-Modul). -/
abbrev mitglieder : Nat := BVG.Verfassungsgesetz.mitglieder

/-- Die Beschlussarten des § 82 GOG-NR, soweit modelliert (Abs 1 und Abs 2 Z 1, 2, 3, 4, 5, 6, 8). -/
inductive Beschlussart where
  /-- Abs 1: einfacher Beschluss. -/
  | einfach
  /-- Abs 2 Z 1: Verfassungsgesetz oder Verfassungsbestimmung. -/
  | verfassung
  /-- Abs 2 Z 2: Änderung des GOG-NR selbst. -/
  | geschaeftsordnung
  /-- Abs 2 Z 3: Wiederholung eines Gesetzesbeschlusses nach Einspruch des Bundesrates. -/
  | wiederholungNachEinspruch
  /-- Abs 2 Z 4: Versagung des Vertrauens. -/
  | misstrauen
  /-- Abs 2 Z 5: Anklage gegen Mitglieder der Bundesregierung. -/
  | anklage
  /-- Abs 2 Z 6: Einberufung der Bundesversammlung durch den Bundeskanzler. -/
  | bundesversammlung
  /-- Abs 2 Z 8: Beschlüsse nach §§ 44 Abs 2, 49 Abs 5 und 6, 53 Abs 7, 57 Abs 5 (nur die Mehrheit ist dort geregelt). -/
  | zweidrittelBeschluss
  deriving DecidableEq, Repr

/-- Anwesenheit von einem Drittel der Abgeordneten (Abs 1), für 183 Mitglieder ab 61. -/
def einDrittelDa (anwesend : Nat) : Bool := decide (mitglieder ≤ 3 * anwesend)

/-- Anwesenheit von mindestens der Hälfte der Abgeordneten (Abs 2 Z 1 bis 4 und 6), für 183 Mitglieder ab 92. -/
def haelfteDa (anwesend : Nat) : Bool := decide (mitglieder ≤ 2 * anwesend)

/-- Anwesenheit von mehr als der Hälfte der Abgeordneten (Abs 2 Z 5), für 183 Mitglieder ab 92. -/
def mehrAlsHaelfteDa (anwesend : Nat) : Bool := decide (mitglieder < 2 * anwesend)

/-- „Unbedingte Mehrheit der abgegebenen Stimmen“ (Abs 1): mehr Ja als Nein; bei Stimmengleichheit gilt die Frage
    als verneint (§ 64 Abs 3). -/
def unbedingteMehrheit (ja nein : Nat) : Bool := decide (nein < ja)

/-- „Mehrheit von zwei Dritteln der abgegebenen Stimmen“ (Kreuzmultiplikation statt Rundung). -/
def zweiDrittel (ja nein : Nat) : Bool := decide (2 * (ja + nein) ≤ 3 * ja)

/-- § 82: Ist ein Beschluss der Art `art` mit `anwesend` Abgeordneten, `ja` Ja- und `nein` Nein-Stimmen gefasst?
    Modellannahmen: Es stimmen höchstens so viele ab, wie anwesend sind (§ 64 Abs 2: kein Enthalten), und es gibt
    mindestens eine Ja-Stimme. -/
def erfuellt (art : Beschlussart) (anwesend ja nein : Nat) : Bool :=
  decide (ja + nein ≤ anwesend ∧ 0 < ja) &&
    match art with
    | .einfach => einDrittelDa anwesend && unbedingteMehrheit ja nein
    | .verfassung => haelfteDa anwesend && zweiDrittel ja nein
    | .geschaeftsordnung => haelfteDa anwesend && zweiDrittel ja nein
    | .wiederholungNachEinspruch => haelfteDa anwesend && unbedingteMehrheit ja nein
    | .misstrauen => haelfteDa anwesend && unbedingteMehrheit ja nein
    | .anklage => mehrAlsHaelfteDa anwesend && unbedingteMehrheit ja nein
    | .bundesversammlung => haelfteDa anwesend && zweiDrittel ja nein
    | .zweidrittelBeschluss => einDrittelDa anwesend && zweiDrittel ja nein

/-! ## Anschluss an das B-VG -/

/-- § 82 Abs 1 wiederholt Art 31 B-VG: dasselbe Prädikat wie `BVG.Gesetzgebung.beschlussEinfach`
    (ausgewiesen: gleiche Bedingung). -/
theorem einfach_wie_bvg (a j n : Nat) :
    erfuellt .einfach a j n = Gesetzgebung.beschlussEinfach a j n := by
  have hm : mitglieder = 183 := rfl
  apply Bool.eq_iff_iff.mpr
  simp only [erfuellt, einDrittelDa, unbedingteMehrheit, Gesetzgebung.beschlussEinfach, Bool.and_eq_true,
    decide_eq_true_eq, hm]
  omega

/-- § 82 Abs 2 Z 1 wiederholt Art 44 Abs 1 B-VG: dasselbe Prädikat wie `BVG.Gesetzgebung.beschlussVerfassung`
    (ausgewiesen: gleiche Bedingung). -/
theorem verfassung_wie_bvg (a j n : Nat) :
    erfuellt .verfassung a j n = Gesetzgebung.beschlussVerfassung a j n := by
  have hm : mitglieder = 183 := rfl
  apply Bool.eq_iff_iff.mpr
  simp only [erfuellt, haelfteDa, zweiDrittel, Gesetzgebung.beschlussVerfassung, Verfassungsgesetz.beschlossen,
    Bool.and_eq_true, decide_eq_true_eq, hm]
  omega

/-- Dasselbe Quorum gilt für die Änderung der Geschäftsordnung (Z 2) und die Einberufung der Bundesversammlung (Z 6)
    wie für Verfassungsgesetze (ausgewiesen: gleiche Bedingung). -/
theorem verfassungsquorum_dreimal (a j n : Nat) :
    erfuellt .geschaeftsordnung a j n = erfuellt .verfassung a j n ∧
    erfuellt .bundesversammlung a j n = erfuellt .verfassung a j n := by
  simp [erfuellt]

/-! ## Grenzen -/

/-- § 82 Abs 1: 61 Anwesende genügen (183 Mitglieder), 60 nicht; Abs 2 Z 1: 92 Anwesende genügen, 91 nicht. -/
theorem anwesenheit_grenzen :
    erfuellt .einfach 61 40 21 = true ∧ erfuellt .einfach 60 40 20 = false ∧
    erfuellt .verfassung 92 62 30 = true ∧ erfuellt .verfassung 91 91 0 = false ∧
    erfuellt .wiederholungNachEinspruch 92 50 42 = true ∧ erfuellt .wiederholungNachEinspruch 91 50 41 = false ∧
    erfuellt .anklage 92 50 42 = true ∧ erfuellt .anklage 91 50 41 = false := by
  decide

/-- § 82 Abs 2 Z 1: Bei 92 Anwesenden und 92 abgegebenen Stimmen sind zwei Drittel 61,33; 62 Ja-Stimmen (die kleinste ganze Zahl, die
    zwei Drittel erreicht) genügen, 61 Ja- zu 31 Nein-Stimmen nicht. -/
theorem zweidrittel_grenze :
    erfuellt .verfassung 92 62 30 = true ∧ erfuellt .verfassung 92 61 31 = false := by
  decide

/-- Z 3, 4 und 6 („die Hälfte“) und Z 5 („mehr als die Hälfte“) fordern bei 183 Mitgliedern dieselbe Mindestzahl
    von 92 (nur bei einer geraden Mitgliederzahl wäre das anders). -/
theorem haelfte_gleich_mehr_als_haelfte (a : Nat) : haelfteDa a = mehrAlsHaelfteDa a := by
  have hm : mitglieder = 183 := rfl
  apply Bool.eq_iff_iff.mpr
  simp only [haelfteDa, mehrAlsHaelfteDa, decide_eq_true_eq, hm]
  omega

/-- § 64 Abs 3 im Modell: Bei Stimmengleichheit ist kein Beschluss gefasst, bei keiner Beschlussart. -/
theorem stimmengleichheit_verneint (art : Beschlussart) (a j : Nat) : erfuellt art a j j = false := by
  cases art <;> simp only [erfuellt, einDrittelDa, haelfteDa, mehrAlsHaelfteDa, unbedingteMehrheit, zweiDrittel] <;>
    simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not] <;>
    first
    | (right; right; omega)
    | (right; omega)
    | (left; omega)
    | omega

/-- Was Verfassungsmehrheit erreicht (Z 1), erfüllt auch die Quoren der Ziffern 3, 4 und 5. -/
theorem verfassungsmehrheit_genuegt_fuer_anwesenheitsfaelle (a j n : Nat) (h : erfuellt .verfassung a j n = true) :
    erfuellt .wiederholungNachEinspruch a j n = true ∧ erfuellt .misstrauen a j n = true ∧
    erfuellt .anklage a j n = true ∧ erfuellt .einfach a j n = true := by
  have hm : mitglieder = 183 := rfl
  simp only [erfuellt, einDrittelDa, haelfteDa, mehrAlsHaelfteDa, unbedingteMehrheit, zweiDrittel, Bool.and_eq_true,
    decide_eq_true_eq, hm] at h ⊢
  omega

/-- Nicht-Leerheit: Jede Beschlussart ist in einem Beispiel erfüllt und in einem anderen nicht. -/
theorem jede_art_erreichbar :
    erfuellt .einfach 100 60 40 = true ∧ erfuellt .einfach 100 40 60 = false ∧
    erfuellt .verfassung 120 80 40 = true ∧ erfuellt .verfassung 120 79 41 = false ∧
    erfuellt .geschaeftsordnung 120 80 40 = true ∧ erfuellt .geschaeftsordnung 120 70 50 = false ∧
    erfuellt .wiederholungNachEinspruch 100 51 49 = true ∧ erfuellt .wiederholungNachEinspruch 80 51 29 = false ∧
    erfuellt .misstrauen 100 51 49 = true ∧ erfuellt .misstrauen 80 51 29 = false ∧
    erfuellt .anklage 100 51 49 = true ∧ erfuellt .anklage 80 51 29 = false ∧
    erfuellt .bundesversammlung 120 80 40 = true ∧ erfuellt .bundesversammlung 90 60 30 = false ∧
    erfuellt .zweidrittelBeschluss 61 41 20 = true ∧ erfuellt .zweidrittelBeschluss 61 40 21 = false := by
  decide

/-! ## Anwesenheit nur bei Abstimmungen und Wahlen (§ 48 Abs 1) -/

/-- Vorgänge einer Sitzung, für die § 48 Abs 1 die Anwesenheit regelt. -/
inductive Vorgang where
  | eroeffnung
  | debatte
  | abstimmung
  | wahl
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Die zu einem Beschluss notwendige Zahl von Abgeordneten muss nur bei Abstimmungen und Wahlen
    anwesend sein (ausgewiesen: entfaltet die Zuordnung). -/
def anwesenheitErforderlich : Vorgang → Bool
  | .abstimmung => true
  | .wahl => true
  | .eroeffnung => false
  | .debatte => false

/-- Nicht leer: beide Ausgänge kommen vor (ausgewiesen). -/
theorem anwesenheit_nur_bei_abstimmung_und_wahl :
    anwesenheitErforderlich .abstimmung = true ∧ anwesenheitErforderlich .wahl = true ∧
    anwesenheitErforderlich .debatte = false ∧ anwesenheitErforderlich .eroeffnung = false := by
  decide

/-! ## Ausschüsse (§ 41 Abs 1 und 9) -/

/-- § 41 Abs 1: Ein Ausschuss mit `mitgl` Mitgliedern ist beschlussfähig, wenn mehr als die Hälfte der Mitglieder
    anwesend ist. -/
def ausschussBeschlussfaehig (mitgl anwesend : Nat) : Bool := decide (mitgl < 2 * anwesend)

/-- Zwei Lesarten der „Stimmenmehrheit der anwesenden Ausschußmitglieder“ (§ 41 Abs 9). -/
inductive Lesart where
  /-- Mehr Ja- als Nein-Stimmen; bei Gleichheit abgelehnt. -/
  | mehrJaAlsNein
  /-- Mehr als die Hälfte der Anwesenden stimmt mit Ja. -/
  | mehrAlsHaelfteDerAnwesenden
  deriving DecidableEq, Repr

/-- § 41 Abs 9: Beschluss des Ausschusses nach der gewählten Lesart; der Obmann stimmt wie jedes andere Mitglied mit,
    bei Stimmengleichheit gilt der Antrag als abgelehnt. Gilt nur, „soweit nicht ausdrücklich anderes bestimmt ist“: Die
    Zweidrittelmehrheit der anwesenden Mitglieder in § 41 Abs 2 und 6 und die Wahlen nach Abs 10 sind nicht modelliert. -/
def ausschussBeschluss (l : Lesart) (anwesend ja nein : Nat) : Bool :=
  decide (ja + nein ≤ anwesend) &&
    match l with
    | .mehrJaAlsNein => decide (nein < ja)
    | .mehrAlsHaelfteDerAnwesenden => decide (anwesend < 2 * ja)

/-- Neun Mitglieder: 5 Anwesende sind beschlussfähig, 4 nicht (§ 41 Abs 1). -/
theorem ausschuss_beschlussfaehig_grenze :
    ausschussBeschlussfaehig 9 5 = true ∧ ausschussBeschlussfaehig 9 4 = false ∧
    ausschussBeschlussfaehig 10 6 = true ∧ ausschussBeschlussfaehig 10 5 = false := by
  decide

/-- Bei 4 zu 4 Stimmen ist der Antrag abgelehnt, bei 5 zu 3 angenommen (§ 41 Abs 9 Satz 4). -/
theorem ausschuss_gleichheit_abgelehnt :
    ausschussBeschluss .mehrJaAlsNein 8 4 4 = false ∧ ausschussBeschluss .mehrJaAlsNein 8 5 3 = true ∧
    ausschussBeschluss .mehrAlsHaelfteDerAnwesenden 8 4 4 = false ∧
    ausschussBeschluss .mehrAlsHaelfteDerAnwesenden 8 5 3 = true := by
  decide

/-- Geben alle Anwesenden ihre Stimme ab (kein Enthalten, § 64 Abs 2 sinngemäß), führen die beiden Lesarten von
    § 41 Abs 9 zum selben Ergebnis. -/
theorem lesarten_gleich_ohne_enthaltung (a j n : Nat) (h : j + n = a) :
    ausschussBeschluss .mehrJaAlsNein a j n = ausschussBeschluss .mehrAlsHaelfteDerAnwesenden a j n := by
  apply Bool.eq_iff_iff.mpr
  simp only [ausschussBeschluss, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Mit Enthaltungen (nur zur Veranschaulichung der Lesart, das Gesetz sieht kein Enthalten vor) gehen die Lesarten
    auseinander: 8 Anwesende, 3 Ja, 2 Nein, 3 ohne Stimme. -/
theorem lesarten_gehen_auseinander_mit_enthaltung :
    ausschussBeschluss .mehrJaAlsNein 8 3 2 = true ∧ ausschussBeschluss .mehrAlsHaelfteDerAnwesenden 8 3 2 = false := by
  decide

end AustrianLawLean.GOGNR.Beschluesse
