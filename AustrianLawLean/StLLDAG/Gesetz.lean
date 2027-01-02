/-!
# Steiermark: Land- und forstwirtschaftliches Landeslehrer-Dienstrechts-Ausführungsgesetz 2013 (StLLDAG): Punkte und Reihung bei der Bestellung von Schulleitungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer `20000194`, geltende Fassung am 2. Jänner 2027. § 1 in der Fassung `LST40028147` (seit 17. 8. 2021,
LGBl. Nr. 83/2021). Die frühere Fassung `LST40003022` (22. 8. 2013 bis 16. 8. 2021) ist in der Tabelle des Abs 1 und in Abs 6
wortgleich; die Funktionen unten gelten deshalb seit dem 22. 8. 2013.

Quellen: `.ris-cache/LST40028147.txt` (§ 1), `.ris-cache/LST40003022.txt` (§ 1, frühere Fassung), `.ris-cache/LST40003025.txt` (§ 4).

## Geltungsbeginn

* § 1: das Gesetz gilt seit 22. 8. 2013 (§ 5). Die Novelle LGBl. Nr. 83/2021 hat nach § 6 die Abschnittsbezeichnungen und den
  2. Abschnitt eingefügt; § 1 Abs 1 (Tabelle) und Abs 6 (Gleichstand) sind gleich geblieben.
* § 2 bis § 4 in der Fassung von 2013 (Begriffe, Begutachtung, Stellungnahmen); § 4a ab 17. 8. 2021 (LGBl. Nr. 83/2021), § 4b mit LGBl. Nr. 68/2025.

## Inhalt

* § 1 Abs 1: Reihung nach objektiven Kriterien mit höchstens 1 000 Punkten. Die Tabelle in § 1 Abs 1 ist hier als
  `maxPunkte` abgebildet; `maximalsumme` prüft, dass die Summe 1 000 ergibt.
* § 1 Abs 6: Gleichstand in der Gesamtpunktezahl aus Z 1 bis 3 entscheidet zuerst die Punkte der Z 2 (Persönlichkeit), dann die
  Punkte der Z 1 lit c (Verwendungszeiten). Wenn auch das gleich ist, sagt der Text nichts weiter: `Vorrang.nichtGeregelt`.

## Nicht modelliert

* § 1 Abs 2: Faktoren für Verwendungszeiten (Schulart, Schulleitung): steht in der Verordnung (`StLLDAG/Verordnung.lean`, § 3).
* § 1 Abs 3 und 4: Die Begutachtung der Persönlichkeitsmerkmale macht ein externes Unternehmen; die Punkte dafür sind Eingaben.
* § 1 Abs 5: Die Verordnung nach § 1 Abs 5 ist in `StLLDAG/Verordnung.lean` abgebildet.
* § 2 (Berufsbiografie, fachlich-pädagogische Eignung im engeren Sinn, Stellungnahme der Schulbehörde): Begriffe und Zuständigkeit,
  keine Rechnung; die Punkte dafür kommen über Z 1 lit e (Eingabe).
* § 3 Abs 1 und 2: Das externe Gutachten ist für alle Bewerberinnen und Bewerber einzuholen; bei nur einer Bewerbung ist es eingeschränkt
  (lit a und lit e) und zwei Jahre gültig. Das ist Verfahrensrecht und wirkt nur über die Eingabe der Punkte; nicht modelliert.
* § 4 Abs 1: Die Stellungnahmen sind binnen drei Wochen ab Erhalt der Bewerbungen abzugeben. Die Frist ist nicht gerechnet
  (Fristende und Werktagsregel nicht geprüft); die Gültigkeit der Stellungnahme ist in der Verordnung (§ 7) abgebildet.
* § 4 Abs 2: Befangenheit von Mitgliedern, die selbst Bewerber sind; keine Rechnung.
* § 4a (Vertretung der Schulleitung, höchstens zwei Monate): keine Punktrechnung.
* § 4b (personenbezogene Bezeichnungen), § 5 (Inkrafttreten am 22. August 2013), § 6 (Inkrafttreten der Fassung 2021 am 17. August 2021):
  ohne Rechtsfolge für die Reihung.

## Die Tabelle des § 1 Abs 1

Die Maximalpunkte der zwölf Zeilen. Z 2 hat fünf Gruppen zu je 80 Punkten (Führung, Kommunikation, soziale Kompetenz,
Organisation, Persönlichkeitsstruktur), Z 3 zwei Stellungnahmen.
-/

namespace StLLDAG

/-- Die zwölf Zeilen der Reihungskriterien nach § 1 Abs 1 (Tabelle). Z 2 mit seinen fünf Gruppen je 80 Punkte. -/
inductive Kriterium where
  | leistungsfeststellung
  | vorrueckungsstichtag
  | verwendungszeiten
  | berufsbiografie
  | schulinspektion
  | fuehrungsqualitaet
  | kommunikation
  | sozialeKompetenz
  | organisation
  | persoenlichkeitsstruktur
  | stellungSchulgemeinschaft
  | stellungPersonalvertretung
  deriving DecidableEq, Repr

/-- Maximalpunkte je Zeile der Tabelle in § 1 Abs 1 (Fassung LGBl. Nr. 83/2021). -/
def maxPunkte : Kriterium → Nat
  | .leistungsfeststellung => 50
  | .vorrueckungsstichtag => 50
  | .verwendungszeiten => 50
  | .berufsbiografie => 200
  | .schulinspektion => 100
  | .fuehrungsqualitaet => 80
  | .kommunikation => 80
  | .sozialeKompetenz => 80
  | .organisation => 80
  | .persoenlichkeitsstruktur => 80
  | .stellungSchulgemeinschaft => 100
  | .stellungPersonalvertretung => 50

/-- Alle zwölf Zeilen, in der Reihenfolge der Tabelle. -/
def alleKriterien : List Kriterium :=
  [ .leistungsfeststellung, .vorrueckungsstichtag, .verwendungszeiten, .berufsbiografie, .schulinspektion,
    .fuehrungsqualitaet, .kommunikation, .sozialeKompetenz, .organisation, .persoenlichkeitsstruktur,
    .stellungSchulgemeinschaft, .stellungPersonalvertretung ]

/-- Die Summe aller Maximalpunkte (§ 1 Abs 1: „maximal erreichbaren Punktezahl von 1.000 Punkten“). -/
theorem maximalsumme : (alleKriterien.map maxPunkte).foldl (· + ·) 0 = 1000 := by decide

/-- Beispiel: die ersten fünf Zeilen der Tabelle, also Z 1 (Summe 450). -/
example : (alleKriterien.take 5).map maxPunkte = [50, 50, 50, 200, 100] := by decide

/-- Eine Bewertung nach den drei Gruppen des § 1 Abs 1: Z 1 insgesamt, Z 1 lit c (Verwendungszeiten), Z 2, Z 3. -/
structure Bewertung where
  z1 : Nat
  z1c : Nat
  z2 : Nat
  z3 : Nat
  deriving Repr

/-- Die Gesamtpunktezahl aus Z 1 bis 3 (§ 1 Abs 6). -/
def Bewertung.gesamt (b : Bewertung) : Nat := b.z1 + b.z2 + b.z3

/-- Das Ergebnis des Vergleichs zweier Bewerbungen nach § 1 Abs 6. -/
inductive Vorrang where
  | erster
  | zweiter
  /-- Der Text entscheidet nicht weiter (Gleichstand auch in Z 2 und in Z 1 lit c). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1 Abs 6: Gleichstand in der Gesamtpunktezahl entscheidet zuerst die höhere Punktezahl in Z 2, dann in Z 1 lit c.
    Ohne Gleichstand in der Gesamtzahl gilt die höhere Gesamtzahl (Abs 1: Reihung nach Punkten).
    Lesart: Z 2 und Z 1 lit c greifen nur bei Gleichstand der Gesamtzahl (so liest der Wortlaut „gleiche Gesamtpunktezahl … ausschlaggebend“). -/
def vorrang (a b : Bewertung) : Vorrang :=
  if a.gesamt > b.gesamt then .erster
  else if b.gesamt > a.gesamt then .zweiter
  else if a.z2 > b.z2 then .erster
  else if b.z2 > a.z2 then .zweiter
  else if a.z1c > b.z1c then .erster
  else if b.z1c > a.z1c then .zweiter
  else .nichtGeregelt

/-- Eine Bewertung mit höchstmöglichen Punkten in allen Gruppen ergibt 1 000 (Z 1: 450, Z 1 lit c: 50, Z 2: 400, Z 3: 150). -/
def hoechstBewertung : Bewertung := ⟨450, 50, 400, 150⟩

theorem hoechstBewertung_gesamt : hoechstBewertung.gesamt = 1000 := by decide

/-- Hält jede der drei Gruppen ihre Höchstpunkte ein (Z 1: 450, Z 2: 400, Z 3: 150), dann sind es höchstens 1 000 Punkte.
    `Bewertung` selbst prüft die Schranken nicht: Werte darüber sind unmögliche Eingaben. -/
theorem gesamt_hoechstens_1000 (b : Bewertung) (h1 : b.z1 ≤ 450) (h2 : b.z2 ≤ 400) (h3 : b.z3 ≤ 150) :
    b.gesamt ≤ 1000 := by
  unfold Bewertung.gesamt; omega

/-- Beispiel: eine Bewertung innerhalb der Schranken. -/
example : (⟨300, 20, 200, 50⟩ : Bewertung).gesamt ≤ 1000 := gesamt_hoechstens_1000 _ (by decide) (by decide) (by decide)

/-- Beispiel: Die höhere Gesamtzahl entscheidet, auch wenn der andere mehr in Z 2 hat (550 gegen 540; Z 2: 100 gegen 200). -/
example : vorrang ⟨400, 20, 100, 50⟩ ⟨290, 50, 200, 50⟩ = .erster := by decide

/-- Beispiel: Gleichstand in der Gesamtzahl, die Z 2 entscheidet. -/
example : vorrang ⟨300, 20, 200, 50⟩ ⟨290, 50, 210, 50⟩ = .zweiter := by decide

/-- Beispiel: Gleichstand in Gesamt- und Z 2-Punkten, Z 1 lit c entscheidet. -/
example : vorrang ⟨300, 30, 200, 50⟩ ⟨300, 20, 200, 50⟩ = .erster := by decide

/-- Beispiel: völliger Gleichstand; der Text sagt nichts weiter, daher `nichtGeregelt` (nicht „erster“). -/
example : vorrang ⟨300, 20, 200, 50⟩ ⟨300, 20, 200, 50⟩ = .nichtGeregelt := by decide

end StLLDAG
