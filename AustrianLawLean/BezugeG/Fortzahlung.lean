import AustrianLawLean.BezugeG.Pyramide

/-!
# Bezugsfortzahlung nach dem Ende der Funktion (BBezG § 6)

Fassung: RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Bundesbezügegesetz (BBezG, Gesetzesnummer 10001475) § 6 (`NOR40166616`). Die Abfrage mit dem
Fassungsdatum 1. Jänner 2028 liefert dieselbe Dokumentnummer: **Eine Fassung ab 2027 ist im RIS nicht kundgemacht.**

Zitate:
* **§ 6 Abs 1 BBezG:** „Haben Organe keinen Anspruch auf die Fortsetzung einer Erwerbstätigkeit, gebührt ihnen bei Beendigung ihrer Funktionsausübung auf Antrag eine Fortzahlung von 75% der monatlichen Bezüge unter anteilsmäßiger Berücksichtigung der Sonderzahlungen.“
* **§ 6 Abs 1a BBezG:** „Bestehen Einkünfte nach § 2 Abs. 3 Z 5 bis 7 des Einkommensteuergesetzes 1988, BGBl. Nr. 400/1988, bzw. Ansprüche auf solche Einkünfte, ist jeweils ein Zwölftel dieser Jahreseinkünfte von den monatlichen Bezugsfortzahlungsansprüchen nach Abs. 1 in Abzug zu bringen.“
* **§ 6 Abs 2 BBezG:** „Der Anspruch auf Bezugsfortzahlung besteht nur solange, als nicht ein Anspruch auf Geldleistungen 1. für die Ausübung einer neuerlichen Funktion nach diesem Bundesgesetz, nach vergleichbaren bundes- oder landesrechtlichen Vorschriften oder für eine Funktion im Rahmen der Europäischen Gemeinschaften, 2. für eine sonstige Erwerbstätigkeit oder 3. aus einer Pension besteht.“
* **§ 6 Abs 3 BBezG:** „Die Bezugsfortzahlung gebührt 1. Anspruchsberechtigten, die nach dem § 2 des Unvereinbarkeits- und Transparenz-Gesetzes 1983, BGBl. Nr. 330/1983, keinen anderen Beruf ausüben dürfen, für die Dauer von höchstens 6 Monaten, 2. sonstigen Anspruchsberechtigten für die Dauer von höchstens 3 Monaten.“
* **§ 6 Abs 4 BBezG:** „Der Anspruch auf Bezugsfortzahlung besteht nicht, wenn ein Anspruch 1. auf eine Geldleistung nach Abs. 2 Z 1 bis 3 deswegen nicht besteht, weil das Organ darauf verzichtet hat, oder 2. ein Anspruch auf Pension deswegen nicht besteht, weil das Organ einen hiefür erforderlichen Antrag nicht gestellt hat.“
* **§ 6 Abs 5 BBezG:** „Hat ein Anspruchsberechtigter auf Grund einer früheren Tätigkeit eine dem Abs. 1 vergleichbare Leistung nach diesem Bundesgesetz, nach anderen bundesrechtlichen Vorschriften, nach landesrechtlichen Vorschriften oder nach Vorschriften der Europäischen Gemeinschaften erhalten, ist diese auf den nunmehr gebührenden Anspruch anzurechnen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "BBezG §6"` beim VfGH und beim VwGH, je 0 Treffer. Zum früheren Recht gibt es Rechtsprechung zu § 14 Abs 2 Bezügegesetz 1972 (einmalige Entschädigung der Mitglieder des Nationalrates;
Abschnitt I des Bezügegesetzes 1972 ist nach § 49e Abs 4 nicht mehr anzuwenden, siehe `BezugeG/Ruhebezug.lean`): VwGH 2006/15/0295 vom 28. 10. 2010 (ECLI:AT:VWGH:2010:2006150295.X02): „Voraussetzung für die einmalige Entschädigung/Zuwendung ist demnach, dass die Funktion über einen Mindestzeitraum ausgeübt wurde und der jeweilige Funktionär aus der Funktion ausgeschieden ist“. Der Rechtssatz betrifft die Steuerfreiheit nach § 67 Abs 3 EStG 1988 und nicht die Bezugsfortzahlung des BBezG; es trägt zum Modell nichts bei.

## Befunde

* **Höhe der monatlichen Fortzahlung (`fortzahlungMonat`, `fortzahlung_beispiel`):** 75% des Monatsbezuges „unter anteilsmäßiger Berücksichtigung der Sonderzahlungen“; Lesart: Die zwei Sonderzahlungen eines Jahres (§ 5) werden auf zwölf Monate verteilt, der Satz ist daher 75% mal 14/12 = 87,5% des Monatsbezuges. Mit dem Monatsbezug 7 418,60 € ergibt das 6 491,30 € im Monat, mit 24 000 € Jahreseinkünften nach § 2 Abs 3 Z 5 bis 7 EStG (ein Zwölftel = 2 000 €) 4 491,30 €.
* **Dauer (`hoechstdauer`, `hoechstdauer_sechs_oder_drei`):** Sechs Monate für Organe, die nach § 2 UTG keinen anderen Beruf ausüben dürfen, sonst drei Monate; der Anspruch endet früher, sobald ein Anspruch auf Geldleistung nach Abs 2 besteht (`fortzahlungsMonate`). Im Beispiel: sechs Monate, 38 947,80 €; mit einer Pension nach zwei Monaten nur zwei Monate (`gesamtfortzahlung_beispiele`).
* **Verzicht (`gesamtFortzahlung`, `verzicht_schliesst_aus`):** Wer auf eine Geldleistung nach Abs 2 verzichtet oder einen erforderlichen Pensionsantrag nicht gestellt hat, hat keinen Anspruch (Abs 4); ohne Antrag oder bei einem Anspruch auf Fortsetzung der Erwerbstätigkeit gibt es auch nichts (Abs 1).
* **Nie mehr als der Monatsbezug (`fortzahlung_unter_bezug`, `einkuenfte_mindern`):** Die monatliche Fortzahlung übersteigt den Monatsbezug nicht (87,5% plus Rundung); sie sinkt mit steigenden Einkünften (Abs 1a).
* **Anrechnung früherer Leistungen (`nachAnrechnung`):** Eine frühere vergleichbare Leistung wird auf den Gesamtbetrag angerechnet (Abs 5). **Lesart:** Anrechnung des Gesamtbetrags; der Text sagt nicht, ob stattdessen die Monate verkürzt werden.

**Annahmen und Lesarten:** (1) Die Sonderzahlungen werden mit 14/12 berücksichtigt (oben). (2) Die Einkünfte nach § 2 Abs 3 Z 5 bis 7 EStG (Einkünfte aus Land- und Forstwirtschaft, selbständiger Arbeit, Gewerbebetrieb: Z 5 bis 7 hängt von der Fassung ab) sind Jahresbeträge in Cent (Parameter). (2a) **Abs 1a gegen Abs 2 Z 2:** Einkünfte aus selbständiger Arbeit, Gewerbebetrieb und Land- und Forstwirtschaft mindern die Fortzahlung um ein Zwölftel (Abs 1a), während der Anspruch nach Abs 2 Z 2 endet, sobald ein Anspruch auf Geldleistungen „für eine sonstige Erwerbstätigkeit“ besteht. Lesart des Modells: Abs 1a ist die Sonderregel für diese Einkünfte; sie beenden die Fortzahlung nicht (`einkuenfte_mindern`), anderweitige Geldleistungen nach Abs 2 sind der Parameter `anderweitigNachMonaten`. Das Gesetz sagt das nicht ausdrücklich; keine Rechtsprechung (VfGH und VwGH zu § 6 BBezG: 0 Treffer; **nicht entschieden**). (3) Das Modell prüft einen Anspruch je Antragsmonat nicht: Die Zahl der Monate bis zum Anspruch auf Geldleistung nach Abs 2 ist ein Parameter (`anderweitigNachMonaten`). (4) Rundung auf 10 Cent nach § 7 Abs 3 BBezG (kaufmännisch, `Pyramide.rundeZehn`); die Bestimmungen über die Bezüge gelten für die Fortzahlung (Abs 6, nicht modelliert: Auszahlung im Voraus, Sonderzahlung).

## Nicht modelliert

* Das Unvereinbarkeits- und Transparenz-Gesetz (welche Organe keinen anderen Beruf ausüben dürfen, § 2 UTG): Parameter `verbot`.
* Der Antrag, seine Frist und seine Form; die Abgrenzung der Einkünfte nach § 2 Abs 3 Z 5 bis 7 EStG; die Fortzahlung bei Wiederbestellung innerhalb eines Zeitraumes (Anrechnung nach Abs 5 nur als Betrag).
* Die einmalige Entschädigung der Mitglieder des Nationalrates (§ 14 Abs 2 Bezügegesetz 1972, ausgelaufen) und der Pensionsversicherungsbeitrag während der Fortzahlung (§ 12 Abs 1 BBezG, siehe `BezugeG/Pensionsbeitrag.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BezugeG.Fortzahlung

open Pyramide (rundeZehn)

/-- Monatliche Fortzahlung in Cent: 75% des Monatsbezuges `bezug` mal 14/12 (anteilsmäßige Sonderzahlungen), abzüglich
    eines Zwölftels der Jahreseinkünfte `einkuenfte` (Cent; Abs 1a), nicht unter 0, gerundet auf 10 Cent. -/
def fortzahlungMonat (bezug einkuenfte : Nat) : Nat := rundeZehn (bezug * 1050 - einkuenfte * 100) 1200

/-- Höchstdauer in Monaten: sechs, wenn das UTG einen anderen Beruf verbietet (Z 1), sonst drei (Z 2). -/
def hoechstdauer (verbot : Bool) : Nat := if verbot then 6 else 3

/-- Zahl der Monate der Fortzahlung: die Höchstdauer, gekürzt auf die Monate, nach denen ein Anspruch auf Geldleistung nach
    Abs 2 entsteht (`none`: kein solcher Anspruch). -/
def fortzahlungsMonate (verbot : Bool) (anderweitigNachMonaten : Option Nat) : Nat :=
  min (hoechstdauer verbot) (anderweitigNachMonaten.getD (hoechstdauer verbot))

/-- Der Gesamtbetrag (Cent): nur mit Antrag, ohne Anspruch auf Fortsetzung der Erwerbstätigkeit und ohne Ausschluss nach Abs 4
    (`ausgeschlossen`: Verzicht oder fehlender Pensionsantrag). -/
def gesamtFortzahlung (antrag keinAnspruchAufErwerb ausgeschlossen verbot : Bool) (anderweitigNachMonaten : Option Nat)
    (bezug einkuenfte : Nat) : Nat :=
  if antrag && keinAnspruchAufErwerb && !ausgeschlossen then
    fortzahlungsMonate verbot anderweitigNachMonaten * fortzahlungMonat bezug einkuenfte
  else 0

/-- Der Gesamtbetrag nach Anrechnung einer früheren vergleichbaren Leistung (Abs 5; Lesart: Anrechnung auf den Betrag). -/
def nachAnrechnung (gesamt frueher : Nat) : Nat := gesamt - frueher

/-- Monatsbezug 7 418,60 €: Fortzahlung 6 491,30 € ohne Einkünfte, 4 491,30 € mit Jahreseinkünften von 24 000 €. -/
theorem fortzahlung_beispiel :
    fortzahlungMonat 741860 0 = 649130 ∧ fortzahlungMonat 741860 2400000 = 449130 := by
  decide

/-- Sechs Monate bei Berufsverbot, drei sonst. -/
theorem hoechstdauer_sechs_oder_drei : hoechstdauer true = 6 ∧ hoechstdauer false = 3 := by
  decide

/-- Beispiele: Antrag, kein Fortsetzungsanspruch, Berufsverbot, keine anderweitige Leistung: sechs Monate zu 6 491,30 € =
    38 947,80 €; nach zwei Monaten eine Pension: 12 982,60 €; ohne Berufsverbot drei Monate: 19 473,90 €; nach zehn Monaten
    eine Pension: die Höchstdauer gilt (sechs Monate). -/
theorem gesamtfortzahlung_beispiele :
    gesamtFortzahlung true true false true none 741860 0 = 3894780 ∧
    gesamtFortzahlung true true false true (some 2) 741860 0 = 1298260 ∧
    gesamtFortzahlung true true false false none 741860 0 = 1947390 ∧
    gesamtFortzahlung true true false true (some 10) 741860 0 = 3894780 := by
  decide

/-- Ohne Antrag, mit Anspruch auf Fortsetzung der Erwerbstätigkeit oder bei Ausschluss nach Abs 4 (Verzicht, fehlender
    Pensionsantrag) gebührt nichts. -/
theorem verzicht_schliesst_aus (verbot : Bool) (a : Option Nat) (b e : Nat) :
    gesamtFortzahlung false true false verbot a b e = 0 ∧ gesamtFortzahlung true false false verbot a b e = 0 ∧
    gesamtFortzahlung true true true verbot a b e = 0 := by
  simp [gesamtFortzahlung]

/-- Mehr als die Höchstdauer wird nie gezahlt (ausgewiesen: Definitionssatz, folgt aus der Definition von `fortzahlungsMonate`). -/
theorem monate_hoechstens_hoechstdauer (verbot : Bool) (a : Option Nat) :
    fortzahlungsMonate verbot a ≤ hoechstdauer verbot := by
  unfold fortzahlungsMonate
  exact Nat.min_le_left _ _

/-- Die monatliche Fortzahlung übersteigt den Monatsbezug nicht (ab einem Monatsbezug von 40 Cent; 87,5% plus Rundung). -/
theorem fortzahlung_unter_bezug (b e : Nat) (h : 40 ≤ b) : fortzahlungMonat b e ≤ b := by
  unfold fortzahlungMonat rundeZehn
  have hx : b * 1050 - e * 100 ≤ b * 1050 := Nat.sub_le _ _
  generalize b * 1050 - e * 100 = x at hx
  omega

/-- Höhere Einkünfte mindern die Fortzahlung (nicht höher als bei niedrigeren). -/
theorem einkuenfte_mindern (b e e' : Nat) (h : e ≤ e') : fortzahlungMonat b e' ≤ fortzahlungMonat b e := by
  unfold fortzahlungMonat rundeZehn
  have : b * 1050 - e' * 100 ≤ b * 1050 - e * 100 := by omega
  exact Nat.mul_le_mul_right 10 (Nat.div_le_div_right (by omega))

end AustrianLawLean.BezugeG.Fortzahlung
