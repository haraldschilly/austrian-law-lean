import AustrianLawLean.BezugeG.Pyramide

/-!
# Anfall, Sonderzahlung und Auszahlung der Bezüge (BBezG §§ 4, 5, 7, 7a)

Fassung: RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Bundesbezügegesetz (BBezG, Gesetzesnummer 10001475): § 4 (`NOR12016211`), § 5
(`NOR12016212`), § 7 (`NOR40024575`), § 7a (`NOR40166621`). Die Abfrage mit dem Fassungsdatum 1. Jänner 2028 liefert dieselben Dokumentnummern:
**Eine Fassung ab 2027 ist im RIS nicht kundgemacht.**

Zitate:
* **§ 4 Abs 1 bis 3 BBezG:** „Der Anspruch auf Bezüge beginnt mit dem Tag der Angelobung und endet mit dem Tag des Ausscheidens aus der Funktion. (2) Wird außer im Fall des Abs. 3 die Funktion nicht während des ganzen Monats ausgeübt, gebührt in diesem Monat nur für jeden Tag der Funktionsausübung ein Dreißigstel des Bezuges. (3) Scheidet ein Organ durch Tod aus seiner Funktion aus, gebührt der Bezug bis zum Ende des betreffenden Monats.“
* **§ 5 BBezG:** „Außer den Bezügen gebührt dem Organ für jedes Kalendervierteljahr eine Sonderzahlung in der Höhe von einem Sechstel der Summe der Bezüge, die ihm nach diesem Bundesgesetz für das betreffende Kalendervierteljahr tatsächlich zustehen (13. und 14. Monatsbezug).“
* **§ 7 Abs 1 bis 3 BBezG:** „Die Bezüge sind im voraus am Anfang eines jeden Monats auszuzahlen. Ist der Auszahlungstag kein Arbeitstag, sind die Bezüge und die Sonderzahlung am vorhergehenden Arbeitstag auszuzahlen. (2) Die für das erste Kalendervierteljahr gebührende Sonderzahlung ist am 1. März, die für das zweite Kalendervierteljahr gebührende Sonderzahlung am 1. Juni, die für das dritte Kalendervierteljahr gebührende Sonderzahlung am 1. September und die für das vierte Kalendervierteljahr gebührende Sonderzahlung am 1. Dezember auszuzahlen. (3) […] Ist der auszuzahlende Nettobetrag nicht durch 10 Cent teilbar, sind Restbeträge von weniger als 5 Cent zu vernachlässigen und Restbeträge von 5 Cent und mehr auf volle 10 Cent aufzurunden („kaufmännische Rundung“).“
* **§ 7a BBezG:** „Die gemäß den Bestimmungen des Bundesgesetzes über die Geschäftsordnung des Nationalrates festgesetzten Ordnungsgelder für Mitglieder des Nationalrates sind im Auftrag des Präsidenten des Nationalrates von den nach diesem Bundesgesetz bestehenden Ansprüchen der Mitglieder des Nationalrates in Abzug zu bringen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "BBezG §4"`, `"BBezG §5"`, `"BBezG §7"` beim VfGH und beim VwGH, je 0 Treffer (ebenso zu § 1, § 3, § 6, § 12 und § 13, siehe die
anderen Module dieses Verzeichnisses). Keine Rechtsprechung zum BBezG im RIS gefunden.

## Befunde

* **Der Teilmonat (`monatsbezug`, `teilmonat_beispiele`, `teilmonat_nicht_ueber_vollbezug`):** Wer nur einen Teil des Monats im Amt ist, erhält für jeden Tag ein Dreißigstel, **auch im Monat mit 31 Tagen** (Funktion vom 15. bis 31. Jänner 2028: 17 Tage, 17/30 des Monatsbezuges). Wer alle Tage bis auf einen im Amt ist, erhält in einem Monat mit 31 Tagen 30/30, also den vollen Bezug; wer alle 31 Tage im Amt ist, bekommt nicht 31/30 (volle Monate zahlen den Bezug). Ein Teilmonat zahlt daher nie mehr als der volle Monat.
* **Tod (`monatsbezug_tod`):** Bei Tod gebührt der Bezug bis zum Ende des Monats: der volle Monatsbezug, auch wenn das Organ nur wenige Tage im Amt war.
* **Sonderzahlung (`sonderzahlung`, `jahressumme_zwei_monatsbezuege`):** Ein Sechstel der Summe der Bezüge des Vierteljahres; vier Vierteljahre zu je drei gleichen Monatsbezügen ergeben zwei Monatsbezüge im Jahr („13. und 14. Monatsbezug“). Mit 7 418,60 € Monatsbezug 3 709,30 € je Vierteljahr.
* **Die Sonderzahlung wird vor dem Ende des Vierteljahres ausgezahlt (`sonderzahlungstag`, `sonderzahlung_vor_quartalsende`):** Die Sonderzahlung für das erste Vierteljahr ist am 1. März fällig, die für das vierte am 1. Dezember, also im letzten Monat des Vierteljahres. Berechnet wird sie aus den Bezügen, „die ihm […] tatsächlich zustehen“; wie es sich verhält, wenn das Organ nach der Auszahlung noch im Vierteljahr ausscheidet, regelt § 5 nicht ausdrücklich (**offen**; keine Rückzahlungsregel im Text von § 5 oder § 7).
* **Arbeitstag (`auszahlungstag`, `auszahlung_beispiele`):** Fällt der 1. des Monats auf einen Samstag, Sonntag oder Feiertag, wird am vorhergehenden Arbeitstag ausgezahlt: Der 1. Jänner 2027 (Freitag, Neujahr) → Donnerstag, 31. Dezember 2026; der 1. Jänner 2028 (Samstag) → Freitag, 31. Dezember 2027; der 1. Mai 2027 (Samstag, Staatsfeiertag) → Freitag, 30. April 2027.
* **Rundung (`auszahlung_gerundet`, `Pyramide.rundeZehn`):** Der auszuzahlende Nettobetrag wird kaufmännisch auf 10 Cent gerundet.
* **Ordnungsgelder (§ 7a):** § 7a verweist auf die nach der Geschäftsordnung festgesetzten Ordnungsgelder; im Hauptteil des GOG-NR gibt es keine (siehe `GOGNR/Ordnungsruf.lean`), die VO-UA kennt in § 54 Abs 2 ein Ordnungsgeld für Untersuchungsausschüsse. Der Abzug ist hier nicht modelliert.

**Annahmen und Lesarten:** (1) „Arbeitstag“ ist ein Tag, der weder Samstag noch Sonntag noch gesetzlicher Feiertag ist (Lesart; das BBezG erklärt den Begriff nicht; Feiertage sind ein Parameter, Arbeitsruhegesetz). (2) Der Tag der Angelobung und der Tag des Ausscheidens zählen mit (§ 4 Abs 1: „beginnt mit dem Tag“, „endet mit dem Tag“). (3) Die Rundung auf 10 Cent trifft bei Teilmonaten den Bruch `bezug * tage / 30` (Lesart: das Gesetz rundet den „auszuzahlende Nettobetrag“; das Modell rechnet ohne Abzüge, sodass Brutto und Netto zusammenfallen). (4) Die Zahl der Monate und Vierteljahre eines Jahres ist fest; Schaltjahre und Monatslängen gehen über `Grundlagen.Datum.tageImMonat` ein.

## Nicht modelliert

* Steuer- und Sozialversicherungsabzüge (der Nettobetrag nach Abzügen, § 7 Abs 3 BBezG), das Konto des Organs (§ 7 Abs 3 Satz 1) und die Kürzung nach § 7a (Ordnungsgeld).
* Bezugsfortzahlung (§ 6, siehe `BezugeG/Fortzahlung.lean`), Pensionsversicherungsbeitrag (§ 12, siehe `BezugeG/Pensionsbeitrag.lean`).
* Die Sonderzahlung bei Ende des Anspruchs zwischen Auszahlung und Quartalsende (offen) und ihre Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BezugeG.Anfall

open Grundlagen
open Pyramide (rundeZehn)

/-! ## Anfall und Teilmonat (§ 4) -/

/-- Zahl der Tage im Monat `m` des Jahres `j`, an denen die Funktion von `von` bis `bis` (beide Tage eingeschlossen) ausgeübt
    wird. -/
def funktionstage (von bis : Datum) (j m : Nat) : Nat :=
  let erster : Datum := ⟨j, m, 1⟩
  let letzter : Datum := ⟨j, m, Datum.tageImMonat j m⟩
  let a := if Datum.le von erster then erster else von
  let b := if Datum.le bis letzter then bis else letzter
  if Datum.le a b then Datum.toTag b - Datum.toTag a + 1 else 0

/-- Der Bezug (Cent, brutto; Rundung auf 10 Cent) für den Monat `m` des Jahres `j`: voller Bezug im ganzen Monat, sonst ein
    Dreißigstel je Tag der Funktionsausübung (§ 4 Abs 2). -/
def monatsbezug (bezug : Nat) (von bis : Datum) (j m : Nat) : Nat :=
  let tage := funktionstage von bis j m
  if tage = Datum.tageImMonat j m then rundeZehn bezug 1 else rundeZehn (bezug * tage) 30

/-- Beim Tod gebührt der Bezug bis zum Ende des Monats (§ 4 Abs 3), im Modell der volle Monatsbezug. -/
def monatsbezugTod (bezug : Nat) : Nat := rundeZehn bezug 1

/-- Monatsbezug 7 418,60 €: ganzer Jänner 2028: voll; Funktion vom 15. Jänner an (17 Tage): 17/30 = 4 203,90 €; vom
    2. Jänner an (30 Tage, nicht ganzer Monat): 30/30 = voll; im Februar 2028 (29 Tage) Ausscheiden am 10. Februar: 10/30
    = 2 472,87 € gerundet 2 472,90 €; vor dem Beginn der Funktion nichts. -/
theorem teilmonat_beispiele :
    monatsbezug 741860 ⟨2028, 1, 1⟩ ⟨2028, 12, 31⟩ 2028 1 = 741860 ∧
    funktionstage ⟨2028, 1, 15⟩ ⟨2030, 1, 1⟩ 2028 1 = 17 ∧
    monatsbezug 741860 ⟨2028, 1, 15⟩ ⟨2030, 1, 1⟩ 2028 1 = 420390 ∧
    monatsbezug 741860 ⟨2028, 1, 2⟩ ⟨2030, 1, 1⟩ 2028 1 = 741860 ∧
    monatsbezug 741860 ⟨2027, 1, 1⟩ ⟨2028, 2, 10⟩ 2028 2 = 247290 ∧
    monatsbezug 741860 ⟨2028, 3, 1⟩ ⟨2030, 1, 1⟩ 2028 2 = 0 := by
  decide +kernel

/-- Ein Teilmonat zahlt nie mehr als der volle Monat: Für höchstens 30 Tage ist die Rundung des Dreißigstel-Betrags nicht
    größer als die des vollen Bezugs. -/
theorem teilmonat_nicht_ueber_vollbezug (b t : Nat) (h : t ≤ 30) : rundeZehn (b * t) 30 ≤ rundeZehn b 1 := by
  unfold rundeZehn
  have hx : b * t ≤ b * 30 := Nat.mul_le_mul_left b h
  generalize b * t = x at hx
  omega

/-- Beim Tod gebührt der volle Monat: der Tod am 3. eines Monats zahlt mehr als der Teilmonat mit drei Tagen. -/
theorem monatsbezug_tod : monatsbezugTod 741860 = 741860 ∧ rundeZehn (741860 * 3) 30 = 74190 := by
  decide

/-! ## Sonderzahlung (§ 5) -/

/-- Sonderzahlung für ein Vierteljahr: ein Sechstel der Summe der drei Monatsbezüge (Cent), gerundet auf 10 Cent. -/
def sonderzahlung (summe : Nat) : Nat := rundeZehn summe 6

/-- Bei drei gleichen Monatsbezügen von 7 418,60 € beträgt die Sonderzahlung 3 709,30 €. -/
theorem sonderzahlung_beispiel : sonderzahlung (3 * 741860) = 370930 := by
  decide

/-- Vier Vierteljahre mit je drei Monatsbezügen `b` ergeben (im Zähler: Summe der Bezüge, geteilt durch sechs) zwei
    Monatsbezüge: 4 mal 3 Monatsbezüge sind sechsmal zwei Monatsbezüge („13. und 14. Monatsbezug“). -/
theorem jahressumme_zwei_monatsbezuege (b : Nat) : 4 * (3 * b) = 6 * (2 * b) := by
  omega

/-! ## Auszahlung (§ 7) -/

/-- Samstag oder Sonntag (`Datum.wochentag`: 0 Montag bis 6 Sonntag). -/
def wochenende (d : Datum) : Bool := decide (5 ≤ Datum.wochentag d)

/-- Arbeitstag: weder Samstag noch Sonntag noch Feiertag (Lesart, siehe Kopf). -/
def arbeitstag (feiertag : Datum → Bool) (d : Datum) : Bool := !(wochenende d || feiertag d)

/-- Der Auszahlungstag: der vorhergehende Arbeitstag (höchstens `n` Tage zurück), wenn `d` keiner ist. -/
def auszahlungstag (feiertag : Datum → Bool) (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => if arbeitstag feiertag d then d else auszahlungstag feiertag (Datum.vortag d) n

/-- Ein Arbeitstag wird nicht verschoben (ausgewiesen: Definitionssatz zu `auszahlungstag`). -/
theorem auszahlungstag_arbeitstag (feiertag : Datum → Bool) (d : Datum) (n : Nat)
    (h : arbeitstag feiertag d = true) : auszahlungstag feiertag d (n + 1) = d := by
  simp [auszahlungstag, h]

/-- Gesetzliche Feiertage im Beispiel: 1. Jänner (Neujahr) und 1. Mai (Staatsfeiertag). -/
def feiertageBeispiel (d : Datum) : Bool := (d.monat == 1 && d.tag == 1) || (d.monat == 5 && d.tag == 1)

/-- Der 1. Jänner 2027 (Freitag, Neujahr) → Donnerstag, 31. Dezember 2026; der 1. Jänner 2028 (Samstag) → Freitag,
    31. Dezember 2027; der 1. Mai 2027 (Samstag, Staatsfeiertag) → Freitag, 30. April 2027; der 1. Februar 2027 (Montag)
    bleibt. -/
theorem auszahlung_beispiele :
    auszahlungstag feiertageBeispiel ⟨2027, 1, 1⟩ 10 = ⟨2026, 12, 31⟩ ∧
    auszahlungstag feiertageBeispiel ⟨2028, 1, 1⟩ 10 = ⟨2027, 12, 31⟩ ∧
    auszahlungstag feiertageBeispiel ⟨2027, 5, 1⟩ 10 = ⟨2027, 4, 30⟩ ∧
    auszahlungstag feiertageBeispiel ⟨2027, 2, 1⟩ 10 = ⟨2027, 2, 1⟩ := by
  decide +kernel

/-- Der Tag, an dem die Sonderzahlung für das Vierteljahr `q` (1 bis 4) des Jahres `j` fällig ist: der 1. März, 1. Juni,
    1. September und 1. Dezember (§ 7 Abs 2), also der 1. des letzten Monats des Vierteljahres. -/
def sonderzahlungstag (j q : Nat) : Datum := ⟨j, 3 * q, 1⟩

/-- Alle vier Termine liegen im Vierteljahr, für das sie gelten: der Monat der Fälligkeit ist der dritte Monat des Vierteljahres
    (Jänner bis März, April bis Juni, Juli bis September, Oktober bis Dezember). -/
theorem sonderzahlung_vor_quartalsende (j q : Nat) (h1 : 1 ≤ q) (h2 : q ≤ 4) :
    (sonderzahlungstag j q).monat = 3 * q ∧ 3 * q - 2 ≤ (sonderzahlungstag j q).monat ∧ (sonderzahlungstag j q).monat ≤ 3 * q := by
  unfold sonderzahlungstag
  dsimp only
  omega

/-- Der auszuzahlende Nettobetrag (Cent) wird kaufmännisch auf 10 Cent gerundet. -/
def auszahlung (netto : Nat) : Nat := rundeZehn netto 1

/-- 7 418,64 € werden zu 7 418,60 €, 7 418,65 € zu 7 418,70 €; ein durch 10 Cent teilbarer Betrag bleibt. -/
theorem auszahlung_gerundet :
    auszahlung 741864 = 741860 ∧ auszahlung 741865 = 741870 ∧ auszahlung 741860 = 741860 := by
  decide

end AustrianLawLean.BezugeG.Anfall
