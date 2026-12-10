import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Schule für Erwachsene: Gymnasium für Berufstätige und Studienberechtigungsprüfung (§ 37 Abs 3, § 8c SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer
10009265): § 37 (`NOR40247630`; ab 1. September 2027 `NOR40275491`, dort steht die Bestimmung unverändert als Abs 3, siehe
`SchOG.Fassung2027`), § 8c (`NOR40264622`), § 40 Abs 6 (`NOR40247631`).

Zitate:
* **§ 37 Abs 3 SchOG:** „Das Gymnasium für Berufstätige, das Realgymnasium für Berufstätige und das Wirtschaftskundliche
  Realgymnasium für Berufstätige umfassen acht Semester. Sie haben die Aufgabe, Personen, die die achte Schulstufe
  erfolgreich abgeschlossen haben und das 17. Lebensjahr spätestens im Kalenderjahr der Aufnahme vollenden sowie eine
  Berufsausbildung abgeschlossen haben oder in das Berufsleben eingetreten sind, zum Bildungsziel einer
  allgemeinbildenden höheren Schule zu führen.“
* **§ 40 Abs 6 Satz 2 SchOG:** „Die Aufnahme in ein Gymnasium für Berufstätige oder Realgymnasium für Berufstätige oder
  Wirtschaftskundliches Realgymnasium für Berufstätige gemäß § 37 Abs. 3 erfordert die Erfüllung der dort genannten
  Voraussetzungen“
* **§ 8c Abs 2 SchOG:** „Zur Studienberechtigungsprüfung sind Personen zuzulassen, die das 20. Lebensjahr vollendet haben und
  eine eindeutig über die Erfüllung der allgemeinen Schulpflicht hinausgehende erfolgreiche berufliche oder
  außerberufliche Vorbildung für die angestrebte Schulart (Fachrichtung) nachweisen.“
* **§ 8c Abs 3 SchOG:** „Die Studienberechtigungsprüfung hat folgende Prüfungsgebiete zu umfassen: 1. einen Aufsatz über ein
  allgemeines Thema, 2. höchstens drei weitere Fächer, die im Hinblick auf Vorkenntnisse oder Fertigkeiten für die
  angestrebte Schulart (Form, Fachrichtung) erforderlich sind (Pflichtfächer) und 3. weitere Prüfungsgebiete nach Wahl des
  Aufnahmsbewerbers aus dem Bereich der angestrebten Schulart (Fachrichtung, Lehramtsausbildung, Studiengang), seiner
  fachlichen Voraussetzungen oder der der angestrebten Schulart (Fachrichtung) entsprechenden beruflichen Tätigkeitsfelder
  (Wahlfächer). Die Zahl der Pflicht- und Wahlfächer gemäß Z 2 und 3 hat zusammen vier zu betragen.“
* **§ 8c Abs 7 Satz 3 SchOG:** „Die Anerkennung ist jeweils für höchstens fünf Jahre auszusprechen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH zu `SchOG §8c` (null Treffer) und zu `SchOG §37` (zwei Rechtssätze: VwGH Ro 2023/10/0014 vom 13. 6. 2024 zur
Übergangsstufe des Oberstufenrealgymnasiums, siehe `SchOG.Schulstufen`, und VwGH 2014/12/0006 vom 18. 2. 2015 zur Vorrückung im Gehaltsschema einer
Beamtin, die ein Aufbaugymnasium besucht hatte; beide betreffen die hier gerechneten Aufnahmegrenzen nicht). Eine Auslegungsfrage zu den Grenzen des
Moduls wurde nicht gefunden.

## Befunde

* **Das Kalenderjahr entscheidet, nicht der Tag (`berufstaetige_grenze`):** Wer am 31. Dezember 2009 geboren ist, vollendet das
  17. Lebensjahr noch im Kalenderjahr 2026 und kann im September 2026 aufgenommen werden; wer am 1. Jänner 2010 geboren ist, erst
  2027. Das Modell rechnet nur mit Geburtsjahr und Aufnahmejahr (ausgewiesen, nach dem Wortlaut); wer zu jung ist, wird nie
  aufgenommen (`berufstaetige_zu_jung`).
* **Zwei Wege zur Berufsausbildung (`berufstaetige_beruf_oder_ausbildung`):** Eine abgeschlossene Berufsausbildung oder der Eintritt in das
  Berufsleben genügt; beides ist nicht verlangt.
* **Genau fünf Prüfungsgebiete (`pruefungsgebiete_summe`):** Mit dem Aufsatz sind es immer fünf, mit höchstens drei Pflichtfächern und
  mindestens einem Wahlfach.

**Annahmen:** (1) „Das 17. Lebensjahr … vollenden“ wird auf das Kalenderjahr bezogen: `geburtsjahr + 17 ≤ aufnahmejahr`; das ist die
Folge des Wortlauts („spätestens im Kalenderjahr der Aufnahme“) und rechnet nicht mit dem Geburtstag. (2) Für die Zulassung zur
Studienberechtigungsprüfung wird das 20. Lebensjahr nach der zivilrechtlichen Regel (§ 903 Satz 1 ABGB, `vollendetAmAnfang`)
mit Beginn des Geburtstags als vollendet angesehen; das SchOG sagt dazu nichts (Lesart). Wer die Ablaufregel anwendet,
rechnet einen Tag später (`Datum.am_geburtstag_unterschied`). (3) „eindeutig über die Erfüllung der allgemeinen Schulpflicht hinausgehende erfolgreiche berufliche oder außerberufliche Vorbildung“
ist ein unbestimmter Rechtsbegriff und Eingabe. (4) Der Stichtag der Zulassung ist der Tag der Zulassung (Lesart).

## Nicht modelliert

* Die Ersatz-Möglichkeiten für die Reifeprüfung als Aufnahmsvoraussetzung (§ 8c Abs 1: Diplomgrad, akademischer Grad, anderer
  Schulabschluss, ausländisches Zeugnis), die Verordnung nach Abs 4, die Anerkennung von Lehrgängen (Abs 7 außer der Höchstdauer),
  Aufbaugymnasium (bis 31. August 2027), die Prüfung selbst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Erwachsene

open AustrianLawLean.Grundlagen

/-- § 37 Abs 3 mit § 40 Abs 6: Voraussetzungen der Aufnahme in das Gymnasium (Realgymnasium, Wirtschaftskundliches Realgymnasium) für
    Berufstätige: 8. Schulstufe erfolgreich, das 17. Lebensjahr spätestens im Kalenderjahr der Aufnahme vollendet
    (`geburtsjahr + 17 ≤ aufnahmejahr`), und eine Berufsausbildung abgeschlossen oder ins Berufsleben eingetreten. -/
def berufstaetigeAufnahme (achteStufeErfolgreich : Bool) (geburtsjahr aufnahmejahr : Nat)
    (berufsausbildungAbgeschlossen insBerufslebenEingetreten : Bool) : Bool :=
  achteStufeErfolgreich && decide (geburtsjahr + 17 ≤ aufnahmejahr) &&
    (berufsausbildungAbgeschlossen || insBerufslebenEingetreten)

/-- Befund (beidseitig): Geboren am 31. 12. 2009 (Geburtsjahr 2009) wird im Kalenderjahr 2026 aufgenommen; geboren im Jahr 2010 erst
    2027. -/
theorem berufstaetige_grenze :
    berufstaetigeAufnahme true 2009 2026 true false = true ∧ berufstaetigeAufnahme true 2010 2026 true false = false ∧
    berufstaetigeAufnahme true 2010 2027 true false = true := by decide

/-- Befund: Wer das 17. Lebensjahr im Aufnahmejahr noch nicht vollendet (Aufnahmejahr vor Geburtsjahr plus 17), wird nie
    aufgenommen, was immer sonst erfüllt ist. *Ausgewiesen:* entfaltet die Definition. -/
theorem berufstaetige_zu_jung (g a : Nat) (h : a < g + 17) (e b : Bool) :
    berufstaetigeAufnahme e g a b b = false := by
  simp [berufstaetigeAufnahme, Nat.not_le.mpr h]

/-- Befund: Berufsausbildung oder Eintritt in das Berufsleben genügen je für sich; fehlen beide, gibt es keine Aufnahme. -/
theorem berufstaetige_beruf_oder_ausbildung :
    berufstaetigeAufnahme true 2000 2026 true false = true ∧ berufstaetigeAufnahme true 2000 2026 false true = true ∧
    berufstaetigeAufnahme true 2000 2026 false false = false ∧ berufstaetigeAufnahme false 2000 2026 true true = false := by
  decide

/-- § 8c Abs 2: Ist die Person zur Studienberechtigungsprüfung zuzulassen? Das 20. Lebensjahr ist am `stichtag` vollendet (mit
    Beginn des Geburtstags, Lesart: § 903 Satz 1 ABGB) und die Vorbildung ist nachgewiesen (Eingabe). -/
def zuzulassen (geb stichtag : Datum) (vorbildungNachgewiesen : Bool) : Bool :=
  Datum.vollendetAmAnfang geb stichtag 20 && vorbildungNachgewiesen

/-- § 8c Abs 2 beidseitig: Am 20. Geburtstag (15. 3. 2006 geboren, Stichtag 15. 3. 2026) ist die Person zuzulassen, am Tag davor
    nicht. -/
theorem zulassung_grenze :
    zuzulassen ⟨2006, 3, 15⟩ ⟨2026, 3, 15⟩ true = true ∧ zuzulassen ⟨2006, 3, 15⟩ ⟨2026, 3, 14⟩ true = false := by decide

/-- § 8c Abs 2: Ohne nachgewiesene Vorbildung keine Zulassung, auch nicht mit 20 Jahren. -/
theorem zulassung_vorbildung :
    zuzulassen ⟨2000, 1, 1⟩ ⟨2026, 3, 15⟩ false = false ∧ zuzulassen ⟨2000, 1, 1⟩ ⟨2026, 3, 15⟩ true = true := by decide

/-- § 8c Abs 3: Sind `pflicht` Pflichtfächer und `wahl` Wahlfächer zulässig? Höchstens drei Pflichtfächer, zusammen vier Fächer
    (zusätzlich zum Aufsatz). -/
def pruefungsgebieteZulaessig (pflicht wahl : Nat) : Bool := decide (pflicht ≤ 3) && decide (pflicht + wahl = 4)

/-- Befund: Zulässige Prüfungsgebiete ergeben mit dem Aufsatz genau fünf Gebiete und mindestens ein Wahlfach. -/
theorem pruefungsgebiete_summe (pflicht wahl : Nat) (h : pruefungsgebieteZulaessig pflicht wahl = true) :
    1 + pflicht + wahl = 5 ∧ 1 ≤ wahl := by
  simp only [pruefungsgebieteZulaessig, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- § 8c Abs 3 beidseitig: Drei Pflicht- und ein Wahlfach ist zulässig; vier Pflichtfächer nicht (mehr als drei), und drei Pflicht- und
    zwei Wahlfächer auch nicht (zusammen fünf). Null Pflichtfächer und vier Wahlfächer sind zulässig. -/
theorem pruefungsgebiete_grenze :
    pruefungsgebieteZulaessig 3 1 = true ∧ pruefungsgebieteZulaessig 4 0 = false ∧
    pruefungsgebieteZulaessig 3 2 = false ∧ pruefungsgebieteZulaessig 0 4 = true ∧
    pruefungsgebieteZulaessig 2 1 = false := by decide

/-- § 8c Abs 7 Satz 3: Ist eine Anerkennungsdauer von `jahre` Jahren zulässig? Höchstens fünf. -/
def anerkennungDauerZulaessig (jahre : Nat) : Bool := decide (1 ≤ jahre ∧ jahre ≤ 5)

/-- § 8c Abs 7 beidseitig: Fünf Jahre sind noch zulässig, sechs nicht. (Die Untergrenze von einem Jahr ist eine Annahme des Modells:
    Das Gesetz nennt nur das Höchstmaß, null Jahre ergäben keine Anerkennung.) -/
theorem anerkennung_grenze :
    anerkennungDauerZulaessig 5 = true ∧ anerkennungDauerZulaessig 6 = false ∧ anerkennungDauerZulaessig 0 = false := by decide

end AustrianLawLean.SchOG.Erwachsene
