import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BFAVG.Schubhaftkontrolle

/-!
# Höchstdauer der Schubhaft und Aufhebung (§ 80, § 81 FPG, § 77 Abs 4 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 80 (`NOR40278258`) und § 81 (`NOR40278259`), § 77 (`NOR40278255`). Eine Abfrage mit `--datum 2030-01-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltenden Fassungen stammen aus dem
Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate (gekürzt):
* **§ 80 Abs 1 FPG:** „Das Bundesamt ist verpflichtet, darauf hinzuwirken, dass die Schubhaft so kurz wie möglich dauert. Die Schubhaft darf so lange aufrechterhalten werden, bis der Grund für ihre Anordnung weggefallen ist oder ihr Ziel nicht mehr erreicht werden kann.“
* **§ 80 Abs 2 FPG:** „Die Schubhaftdauer darf, vorbehaltlich des Abs. 5 und der Asyl- und Migrationsmanagementverordnung, grundsätzlich 1. drei Monate nicht überschreiten, wenn die Schubhaft gegen einen mündigen Minderjährigen angeordnet wird; 2. sechs Monate nicht überschreiten, wenn die Schubhaft gegen einen Fremden, der das 18. Lebensjahr vollendet hat, angeordnet wird und kein Fall der Abs. 3 und 4 vorliegt.“
* **§ 80 Abs 3 FPG:** „Darf ein Fremder deshalb nicht abgeschoben werden, weil über einen Antrag gemäß § 51 noch nicht rechtskräftig entschieden ist, kann die Schubhaft bis zum Ablauf der vierten Woche nach rechtskräftiger Entscheidung, insgesamt jedoch nicht länger als sechs Monate aufrecht erhalten werden.“
* **§ 80 Abs 4 FPG:** „Kann ein Fremder deshalb nicht abgeschoben werden, weil 1. die Feststellung seiner Identität und der Staatsangehörigkeit, insbesondere zum Zweck der Erlangung eines Ersatzreisedokumentes, nicht möglich ist, 2. eine für die Ein- oder Durchreise erforderliche Bewilligung eines anderen Staates nicht vorliegt, 3. der Fremde die Abschiebung dadurch vereitelt, dass er sich der Zwangsgewalt (§ 13) widersetzt, oder 4. die Abschiebung dadurch,
  dass der Fremde sich bereits einmal dem Verfahren entzogen oder ein Abschiebungshindernis auf sonstige Weise zu vertreten hat, gefährdet erscheint, kann die Schubhaft wegen desselben Sachverhalts abweichend von Abs. 2 Z 2 und Abs. 3 höchstens 18 Monate aufrechterhalten werden.“
* **§ 80 Abs 5 FPG:** „Abweichend von Abs. 2 und vorbehaltlich der Asyl- und Migrationsmanagementverordnung darf die Schubhaft, sofern sie gegen einen Antragsteller angeordnet wurde, bis zum Zeitpunkt des Eintritts der Durchsetzbarkeit der aufenthaltsbeendenden Maßnahme die Dauer von 10 Monaten nicht überschreiten. Wird die Schubhaft über diesen Zeitpunkt hinaus aufrechterhalten oder nach diesem Zeitpunkt neuerlich angeordnet,
  ist die Dauer der bis dahin vollzogenen Schubhaft auf die Dauer gemäß Abs. 2 oder 4 anzurechnen.“
* **§ 80 Abs 6 FPG:** „Das Bundesamt hat von Amts wegen die Verhältnismäßigkeit der Anhaltung in Schubhaft längstens alle vier Wochen zu überprüfen. Ist eine Beschwerde gemäß § 22a Abs. 1 Z 3 BFA-VG anhängig, hat diesfalls die amtswegige Überprüfung zu entfallen.“
* **§ 81 Abs 1 FPG:** „Die Schubhaft ist durch Freilassung des Fremden formlos aufzuheben, wenn 1. sie gemäß § 80 nicht länger aufrechterhalten werden darf, 2. das Bundesverwaltungsgericht festgestellt hat, dass die Voraussetzungen für ihre Fortsetzung nicht vorliegen, oder 3. das Bundesverwaltungsgericht die Überprüfung gemäß § 22a Abs. 1 Z 3 oder Abs. 4 BFA-VG nicht innerhalb von 21 Tagen nach Einbringung der Beschwerde oder Vorlage der Verwaltungsakten abgeschlossen hat.“
* **§ 77 Abs 4 FPG** (Satz 2): „Für die in der Unterkunft verbrachte Zeit gilt § 80 mit der Maßgabe, dass die Dauer der Zulässigkeit verdoppelt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §80" --gericht Vwgh --text` (die ersten zehn Rechtssätze). Mehrere Rechtssätze (VwGH Ra 2022/21/0169, Ro 2022/21/0014: „zehn Monate“, Folgeantrag nach § 76 Abs 6) betreffen die Fassung vor dem 12. Juni 2026 und werden nicht als Rechtssätze zur geltenden Fassung verwendet.
* **VwGH Ra 2023/21/0101 (ECLI:AT:VWGH:2026:RA2023210101.L03, Stammrechtssatz):** „Schubhaft zur Sicherung der Abschiebung kann stets nur dann rechtens sein, wenn eine Abschiebung auch tatsächlich in Frage kommt. Steht hingegen von vornherein fest, dass diese Maßnahme nicht durchführbar ist, so darf die Schubhaft nicht verhängt werden. Es sind daher Feststellungen zur möglichen Realisierbarkeit der Abschiebung innerhalb der zulässigen Schubhaftdauer
  zu treffen“. Das Modell trägt die Realisierbarkeit als Parameter `abschiebungRealisierbar` (`ohne_realisierbarkeit_aufzuheben`).
* **VwGH Ro 2022/21/0008 (ECLI:AT:VWGH:2024:RO2022210008.J02):** „Unabhängig von der in § 80 Abs. 2 bis 5 FPG normierten abstrakten Schubhafthöchstdauer ist Schubhaft (immer) nur dann gerechtfertigt, wenn der Eingriff zum Zweck der Maßnahme notwendig ist und nur soweit der Freiheitsentzug nicht zum Zweck der Maßnahme außer Verhältnis steht“. Das Modell: Die Höchstdauer ist eine Obergrenze, keine Erlaubnis (`zulaessigBis` ist nur
  eine notwendige Bedingung).

## Modellannahmen (Lesart)

* **Datumsebene.** Die Höchstdauer in Monaten rechnet das Modell mit `Grundlagen.Datum.plusMonate` (Klemmregel am Monatsende) ab dem Tag des Beginns der Anhaltung (der Festnahme): der so berechnete Tag ist der letzte Tag, an dem die Schubhaft noch aufrechterhalten werden darf; die Uhrzeit ist nicht modelliert. Eine Verschiebung des Endes auf einen Werktag (§ 33 Abs 2 AVG) findet nicht statt: Bei einem Freiheitsentzug
  würde sie die Anhaltung verlängern (Lesart).
* **„Ablauf der vierten Woche nach rechtskräftiger Entscheidung“ (Abs 3)** rechnet das Modell als Tag der Entscheidung plus 28 Tage, ohne Verschiebung (siehe oben).
* **Abs 3 und 4 gelten für Volljährige.** Abs 2 Z 2 nennt „einen Fremden, der das 18. Lebensjahr vollendet hat“ und „kein Fall der Abs. 3 und 4“; Abs 4 weicht „von Abs. 2 Z 2 und Abs. 3“ ab, nicht von Z 1. Das Modell lässt deshalb für mündige Minderjährige stets drei Monate gelten (Lesart; Abs 5 bleibt vorbehalten).
* **Antragsteller (Abs 5).** Bis zum Eintritt der Durchsetzbarkeit höchstens zehn Monate. Danach zählt die bis dahin vollzogene Dauer auf die Dauer nach Abs 2 oder 4: Das Modell rechnet das als Gesamtgrenze ab dem Beginn der Schubhaft (`hoechstEnde`: Endet die Durchsetzbarkeit vor den zehn Monaten, gilt das spätere von Durchsetzbarkeit und Regeldauer, sonst die zehn Monate). Die neuerliche Anordnung nach dem
  Zeitpunkt (Abs 5 Satz 2 zweiter Fall) rechnet `restTage` mit der Zahl der Tage der Regeldauer ab dem ersten Beginn (Monate in Tage über den Kalender, Lesart).
* **Verdoppelung (§ 77 Abs 4 Satz 2).** „Für die in der Unterkunft verbrachte Zeit gilt § 80 mit der Maßgabe, dass die Dauer der Zulässigkeit verdoppelt wird“: Das Modell verdoppelt die Zahl der Monate der Regeldauer (`unterkunftMonate`). Ob die Verdoppelung auch auf die zehn Monate nach Abs 5 wirkt und wie sich Unterkunftszeit und Schubhaftzeit zueinander verhalten, sagt der Wortlaut nicht (Lesart, siehe Nicht modelliert); Issue #133, teilweise: Die Materialien der Stammfassung (ErläutRV 952 BlgNR XXII. GP, Zu § 77, S 104 von 172 der PDF-Zählung; Materialien, nicht bindend) sagen zu Abs 4 letzter Satz: „Die so verbrachte Zeit wird auf die Dauer einer allenfalls vollstreckten Schubhaft in Schubhafträumlichkeiten zur Hälfte angerechnet werden (Abs. 4 letzter Satz).“ Das stützt die Lesart, dass Unterkunftszeit auf die Schubhaftdauer mit halbem Gewicht zählt (Beispiel: vier Monate Unterkunft entsprechen zwei Monaten Schubhaft). Die Materialien nennen Abs 5 nicht (er stammt aus einer späteren Novelle), die RV 444 BlgNR XXVIII. GP (Novelle ab 12. 6. 2026) äußert sich zu § 77 Abs 4 und zur Verdoppelung nicht, und eine VwGH-Entscheidung dazu fand sich im RIS nicht. Das Modell rechnet die halbe Anrechnung nicht (Lesart bleibt).
* **Die Überprüfungen alle vier Wochen (Abs 6)** liegen in `BFAVG.Schubhaftkontrolle` (§ 22a Abs 4 BFA-VG); hier steht nur die 21-Tage-Grenze des § 81 Abs 1 Z 3.

## Befunde

* **Die Regeldauer (`volljaehrig_sechs_monate`, `minderjaehrig_drei_monate`, `abs4_achtzehn_monate`):** drei Monate für mündige Minderjährige, sechs für Volljährige, 18 bei den Gründen des Abs 4.
* **Beispiele (`sechs_monate_beispiel`, `achtzehn_monate_beispiel`):** Festnahme am 31. Oktober 2026: Sechs Monate enden am 30. April 2027; 18 Monate am 30. April 2028.
* **Vierte Woche nach der Entscheidung (`abs3_vier_wochen`):** Wird über den Antrag nach § 51 am 5. Jänner 2027 rechtskräftig entschieden, kann die Schubhaft bis zum 2. Februar 2027 aufrecht erhalten werden, höchstens aber sechs Monate.
* **Antragsteller (`antragsteller_zehn_monate`, `antragsteller_durchsetzbar_vor_ablauf`):** zehn Monate bis zur Durchsetzbarkeit; danach gilt die Regeldauer als Gesamtgrenze.
* **Aufhebung (`freilassung_21_tage`, `ohne_realisierbarkeit_aufzuheben`):** Die Schubhaft ist formlos aufzuheben, wenn die Höchstdauer überschritten, die Abschiebung nicht realisierbar oder die Überprüfung durch das Bundesverwaltungsgericht nach 21 Tagen nicht abgeschlossen ist.
* **Anschluss `BFAVG.Schubhaftkontrolle` (`entscheidung_frist_vor_freilassung`):** Die Entscheidungsfrist von einer Woche nach § 22a Abs 2 BFA-VG (verschoben) liegt nicht nach dem Ablauf der 21 Tage, wenn der Beschwerde keine gehemmten Tage zuzurechnen sind (geprüft an Beispielen, kein allgemeiner Beweis).

## Nicht modelliert

* Die Wirkung der Verdoppelung nach § 77 Abs 4 Satz 2 auf die zehn Monate des Abs 5 und das Zusammenspiel von Unterkunftszeit und Schubhaftzeit (Anrechnung; `unterkunftMonate` bildet nur die verdoppelte Regeldauer ab), die Asyl- und Migrationsmanagementverordnung und die Grenzrückführungsverordnung (Höchstdauern nach Unionsrecht), Abs 5a bis 5c (Anrechnung der Festnahme, der Haft im Asylverfahren an der Grenze), Abs 7 (Mitteilung), die Gründe des Abs 4 Z 1 bis 4 im Einzelnen (Parameter `abs4`), Abs 6 (amtswegige Überprüfung), die Aufhebung des gelinderen Mittels (§ 81 Abs 4), die Haftbescheinigung (§ 81 Abs 3), die tatsächliche Verhältnismäßigkeit der Anhaltung im Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.SchubhaftDauer

open AustrianLawLean.AVG.Fristen

/-- Der Fall für die Höchstdauer. -/
structure Fall where
  /-- Beginn der Anhaltung (Tag der Festnahme). -/
  beginn : Datum
  /-- Abs 2 Z 1: Die Schubhaft wird gegen einen mündigen Minderjährigen angeordnet. -/
  muendigMinderjaehrig : Bool
  /-- Abs 3: Der Fremde darf nicht abgeschoben werden, weil über einen Antrag nach § 51 noch nicht rechtskräftig entschieden ist; Tag der rechtskräftigen Entscheidung, falls schon ergangen. -/
  abs3 : Bool
  abs3Entscheidung : Option Tag
  /-- Abs 4: einer der Gründe der Z 1 bis 4 (Identität, Bewilligung, Zwangsgewalt, Entziehen/Abschiebungshindernis). -/
  abs4 : Bool
  /-- Abs 5: Die Schubhaft ist gegen einen Antragsteller angeordnet. -/
  antragsteller : Bool
  /-- Abs 5: Tag, an dem die aufenthaltsbeendende Maßnahme durchsetzbar wird, falls schon eingetreten. -/
  durchsetzbarAb : Option Tag

/-- Die Regeldauer in Monaten nach Abs 2 und 4: 3 (mündige Minderjährige, Z 1), 18 (Abs 4), sonst 6 (Z 2). -/
def regelMonate (f : Fall) : Nat :=
  if f.muendigMinderjaehrig then 3 else if f.abs4 then 18 else 6

/-- Abs 2 und 4 (und Abs 3 mit der vierten Woche) ohne Abs 5: der letzte Tag der Schubhaft. -/
def regelEnde (f : Fall) : Tag :=
  let grenze := (plusMonate f.beginn (regelMonate f)).toTag
  match f.abs3Entscheidung with
  | some e => if f.abs3 && !f.muendigMinderjaehrig && !f.abs4 then min grenze (e + 28) else grenze
  | none => grenze

/-- Abs 2 bis 5: der letzte Tag, an dem die Schubhaft noch aufrechterhalten werden darf. -/
def hoechstEnde (f : Fall) : Tag :=
  if f.antragsteller then
    let zehn := (plusMonate f.beginn 10).toTag
    match f.durchsetzbarAb with
    | none => zehn
    | some d => if d ≤ zehn then max d (regelEnde f) else zehn
  else regelEnde f

/-- Eine Obergrenze (nur notwendige Bedingung): Am Tag `heute` ist die Höchstdauer noch nicht überschritten. -/
def zulaessigBis (f : Fall) (heute : Tag) : Bool := decide (heute ≤ hoechstEnde f)

/-- Der gewöhnliche Fall: Volljährig, kein Fall des Abs 3 bis 5. -/
def gewoehnlich (b : Datum) : Fall := ⟨b, false, false, none, false, false, none⟩

theorem volljaehrig_sechs_monate (b : Datum) : hoechstEnde (gewoehnlich b) = (plusMonate b 6).toTag := rfl

theorem minderjaehrig_drei_monate (b : Datum) :
    hoechstEnde { gewoehnlich b with muendigMinderjaehrig := true } = (plusMonate b 3).toTag := rfl

theorem abs4_achtzehn_monate (b : Datum) : hoechstEnde { gewoehnlich b with abs4 := true } = (plusMonate b 18).toTag := rfl

theorem antragsteller_zehn_monate (b : Datum) :
    hoechstEnde { gewoehnlich b with antragsteller := true } = (plusMonate b 10).toTag := rfl

/-- Abs 5: Die Durchsetzbarkeit vor den zehn Monaten bringt die Regeldauer als Gesamtgrenze (das spätere von Durchsetzbarkeit und Regelende). -/
theorem antragsteller_durchsetzbar_vor_ablauf (b : Datum) (d : Tag) (h : d ≤ (plusMonate b 10).toTag) :
    hoechstEnde { gewoehnlich b with antragsteller := true, durchsetzbarAb := some d } = max d (regelEnde (gewoehnlich b)) := by
  simp [hoechstEnde, h, regelEnde, gewoehnlich, regelMonate]

/-- Bei Abs 3 mit Entscheidung ist das Ende die vierte Woche danach, wenn sie vor dem Ablauf der sechs Monate liegt. -/
theorem abs3_vier_wochen :
    hoechstEnde ⟨⟨2026, 11, 1⟩, false, true, some (tagNr 2027 1 5), false, false, none⟩ = tagNr 2027 2 2 := by decide

theorem sechs_monate_beispiel : hoechstEnde (gewoehnlich ⟨2026, 10, 31⟩) = tagNr 2027 4 30 := by decide

theorem achtzehn_monate_beispiel : hoechstEnde { gewoehnlich ⟨2026, 10, 31⟩ with abs4 := true } = tagNr 2028 4 30 := by decide

/-- Abs 3: Die Entscheidung kommt spät: höchstens sechs Monate, auch wenn vier Wochen nach der Entscheidung später liegen. -/
theorem abs3_nie_ueber_sechs_monate :
    hoechstEnde ⟨⟨2026, 11, 1⟩, false, true, some (tagNr 2027 5 20), false, false, none⟩ = tagNr 2027 5 1 := by decide

/-- Abs 5: nach der Durchsetzbarkeit gilt die Gesamtgrenze: Durchsetzbar nach 8 Monaten, Regeldauer 6 Monate: die Anhaltung endet mit der Durchsetzbarkeit. -/
theorem antragsteller_durchsetzbar_nach_regel :
    hoechstEnde ⟨⟨2026, 1, 15⟩, false, false, none, false, true, some (tagNr 2026 9 15)⟩ = tagNr 2026 9 15 := by decide

/-- Die Schubhaft läuft an ihrem letzten Tag noch zulässig, am Tag danach nicht. -/
theorem letzter_tag : zulaessigBis (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 4 30) = true ∧
    zulaessigBis (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 5 1) = false := by decide

/-! ## Neuerliche Anordnung: Anrechnung (Abs 5 Satz 2) -/

/-- Die Tage der Regeldauer ab dem ersten Beginn (Monate in Tage über den Kalender, Lesart). -/
def regelTage (erster : Datum) (monate : Nat) : Nat := (plusMonate erster monate).toTag - erster.toTag

/-- Die verbleibenden Tage nach Anrechnung der bis dahin vollzogenen Schubhaft (nie negativ). -/
def restTage (erster : Datum) (monate vollzogeneTage : Nat) : Nat := regelTage erster monate - vollzogeneTage

/-- Wurde bereits die ganze Regeldauer vollzogen, bleibt nichts. -/
theorem nichts_uebrig (erster : Datum) (m v : Nat) (h : regelTage erster m ≤ v) : restTage erster m v = 0 := by
  unfold restTage
  omega

/-- Sechs Monate ab 1. Jänner 2026 sind 181 Tage; nach 100 vollzogenen bleiben 81. -/
theorem rest_beispiel : restTage ⟨2026, 1, 1⟩ 6 100 = 81 := by decide

/-! ## Unterkunftszeit (§ 77 Abs 4) -/

/-- Für die in der Unterkunft verbrachte Zeit ist die Dauer der Zulässigkeit verdoppelt (Lesart: die Monate der Regeldauer verdoppelt). -/
def unterkunftMonate (f : Fall) : Nat := 2 * regelMonate f

/-- (ausgewiesen: entfaltet die Definition.) -/
theorem unterkunft_doppelt (f : Fall) : unterkunftMonate f = 2 * regelMonate f := rfl

theorem unterkunft_volljaehrig : unterkunftMonate (gewoehnlich ⟨2026, 1, 1⟩) = 12 := by decide

/-! ## Aufhebung (§ 81 Abs 1) -/

/-- Ein Grund der Aufhebung: Schubhaft ist formlos durch Freilassung aufzuheben. -/
inductive Aufhebung where
  | hoechstdauer
  | bvwgStelltFest
  | ueberpruefungNichtInEinundzwanzigTagen
  | nichtRealisierbar
  deriving DecidableEq, Repr

/-- § 81 Abs 1 Z 3: Die Überprüfung muss binnen 21 Tagen nach Einbringung der Beschwerde oder Vorlage der Akten abgeschlossen sein (Tag der Einbringung nicht mitgezählt, ohne Verschiebung: Freiheitsentzug; Lesart). -/
def freilassungSpaetestens (einbringung : Tag) : Tag := einbringung + 21

theorem freilassung_21_tage (e : Tag) : freilassungSpaetestens e = e + 21 := rfl

/-- Die Gründe der Aufhebung am Tag `heute`: Höchstdauer überschritten (Abs 1 Z 1), Feststellung des BVwG (Z 2), Überprüfung nicht binnen 21 Tagen abgeschlossen (Z 3) und (Rechtsprechung) fehlende Realisierbarkeit. -/
def aufhebungsgruende (f : Fall) (heute : Tag) (bvwgStelltFest : Bool) (einbringung : Option Tag) (ueberpruefungAbgeschlossen : Bool)
    (abschiebungRealisierbar : Bool) : List Aufhebung :=
  (if zulaessigBis f heute then [] else [.hoechstdauer])
  ++ (if bvwgStelltFest then [.bvwgStelltFest] else [])
  ++ (match einbringung with
      | some e => if !ueberpruefungAbgeschlossen && freilassungSpaetestens e < heute then [.ueberpruefungNichtInEinundzwanzigTagen] else []
      | none => [])
  ++ (if abschiebungRealisierbar then [] else [.nichtRealisierbar])

/-- Ohne Realisierbarkeit ist die Schubhaft aufzuheben (Rechtsprechung Ra 2023/21/0101). -/
theorem ohne_realisierbarkeit_aufzuheben (f : Fall) (h : Tag) (b : Bool) (e : Option Tag) (u : Bool) :
    Aufhebung.nichtRealisierbar ∈ aufhebungsgruende f h b e u false := by
  simp [aufhebungsgruende]

/-- Ein Beispiel für den Anschluss an § 22a BFA-VG: Beschwerde am Montag, 7. Dezember 2026, Entscheidungsfrist (verschoben) nicht nach dem 21. Tag. -/
theorem entscheidung_frist_vor_freilassung :
    BFAVG.Schubhaftkontrolle.entscheidungSpaetestens (tagNr 2026 12 7) 0 ≤ freilassungSpaetestens (tagNr 2026 12 7) ∧
    BFAVG.Schubhaftkontrolle.entscheidungSpaetestens (tagNr 2026 12 18) 0 ≤ freilassungSpaetestens (tagNr 2026 12 18) := by decide

/-! ## Beispiele (Nicht-Leerheit: jeder Grund der Aufhebung kommt vor) -/

example : aufhebungsgruende (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 4 30) false none false true = [] := by decide
example : aufhebungsgruende (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 5 1) false none false true = [.hoechstdauer] := by decide
example : aufhebungsgruende (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 1 1) true none false true = [.bvwgStelltFest] := by decide
example : aufhebungsgruende (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 1 1) false (some (tagNr 2026 12 1)) false true
    = [.ueberpruefungNichtInEinundzwanzigTagen] := by decide
example : aufhebungsgruende (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 1 1) false none false false = [.nichtRealisierbar] := by decide

end AustrianLawLean.FPG.SchubhaftDauer
