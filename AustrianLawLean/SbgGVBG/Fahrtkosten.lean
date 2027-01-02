import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Jobticket und Fahrtkostenzuschuss (§ 103)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
2. Jänner 2027, und die Verordnung ‚Erhöhung der Bezüge der Gemeindebediensteten mit Ausnahme jener der Stadt Salzburg – 2026‘
(Gesetzesnummer 20001604).

Fassung: § 103 (`LSB40031473`, seit 16. Juli 2026); die frühere Fassung `LSB40022088` (28. Dezember 2018 bis 15. Juli 2026) und
`LSB40017976` (ab 1. Jänner 2016). § 2 der Verordnung (`LSB40030665`) und § 90 (`LSB40031469`, Abs 5) für den Ruhensabzug.

**§ 103 Abs 1.** „Der Dienstgeber darf für Zeiträume, in denen ein Fahrkostenzuschuss bezogen wird, kein Jobticket gewähren.“ „Beide Leistungen werden nur auf Antrag der oder des Vertragsbediensteten gewährt. Für Zeiträume, für die ein
Jobticket gewährt wird, kann kein Fahrtkostenzuschuss bezogen werden.“
**Abs 2.** „Als Fahrkarte im Sinn der nachstehenden Bestimmungen gilt das billigste, nicht ermäßigte Jahresticket der Salzburger
Verkehrsverbund GmbH“; außerhalb des Landes ohne Verkehrsmittel des Verbunds „werden die Kosten für die Beförderung durch das
günstigste Massenbeförderungsmittel für die Berechnung fiktiv um 100 € erhöht.“
**Abs 3.** Fahrkarte oder Zuschuss, „sofern die Wegstrecke zwischen der Dienststelle und der nächstgelegenen Wohnung der oder des
Bediensteten mehr als zwei Kilometer beträgt, sie diese Wegstrecke an zumindest drei Arbeitstagen in der Woche regelmäßig
zurücklegen und keine Privatnutzung eines dienstgebereigenen Kraftfahrzeuges oder eines dienstgebereigenen Kfz-Abstell- oder
Garagenplatzes im Sinn der Sachbezugswerteverordnung besteht.“ Die Gemeinde trägt bei Unzumutbarkeit wegen Behinderung 100 %,
„in sonstigen Fällen 60 % der Kosten“.
**Abs 4.** „Bei mehr als 15 km gebührt ein Fahrtkostenzuschuss im Ausmaß von einem Prozent, bei mehr als 25 km ein solcher von
eineinhalb Prozent des Gehaltes einer Gemeindebeamtin oder eines Gemeindebeamten der Dienstklasse V, Gehaltsstufe 2.“
**Abs 6.** „Wird die Meldung später erstattet, gebühren Leistungen oder deren Erhöhung von dem der Meldung folgenden Monatsersten
oder, wenn die Meldung an einem Monatsersten erstattet wurde, von diesem Tag an.“
**Abs 7.** „entfällt auf jeden Kalendertag ein Dreißigstel des entsprechenden Zuschusses.“ **Abs 8.** „Bei Teilzeitbeschäftigten
gebühren die Leistungen ungekürzt.“

**Gehalt V/2.** Nach § 2 der Verordnung beträgt das Gehalt der Dienstklasse V, Gehaltsstufe 2, seit dem 1. Juli 2026 3 581,20 €.

## Geltungsbeginn

Die Funktionen nehmen den Tag, für den der Anspruch besteht, als `stichtag`. § 103 in der geltenden Fassung gilt seit dem
16. Juli 2026 (§ 130 Abs 32: Tag nach der Kundmachung); die Fahrtkostenzuschuss-Regel selbst (Schwellen und Sätze) steht seit
dem 1. Jänner 2016 gleich im Gesetz, für früher `none`. Das Gehalt V/2 ist nur ab dem 1. Juli 2026 gelesen; die Verordnung
gilt bis zu einer neuen, das Modell rechnet Beträge nur bis zum 30. Juni 2027 (Stand 2. Jänner 2027).

Wirksamwerden (Abs 6) und Teilmonat (Abs 7) gibt es erst in der geltenden Fassung, davor `none`; die frühere Regel, nach der
der Zuschuss erstmals für den Monat der Antragstellung gebührte, ist nicht modelliert.

## Lesarten

* **„kann … unterstützen“ (Abs 1) und „gebührt“ (Abs 4):** Abs 1 nennt Jobticket oder Fahrtkostenzuschuss als Arten der
  Unterstützung, Abs 4 gibt dem Wortlaut nach einen Anspruch. Das Modell folgt Abs 4; ein gewährtes Jobticket schließt den
  Zuschuss für denselben Zeitraum aus.
* **Jobticket „kann“:** auch bei erfüllten Voraussetzungen offen. Ob die lohnsteuerrechtliche Begünstigung vorliegt, wird
  angenommen.
* **Teilmonat (Abs 7):** höchstens der Monatsbetrag, auch in Monaten mit 31 Tagen.
* **Ruhen (§ 90 Abs 5):** „Sind Vertragsbedienstete aus einem anderen Grund länger als 30 Tage vom Dienst abwesend“, wird
  „ab einschließlich dem 30. Tag für jeden weiteren Tag der Dienstabwesenheit“ ein Dreißigstel abgezogen. Wörtlich gelesen
  werden ab 31 Tagen schon zwei Dreißigstel abgezogen (Tage 30 und 31), bei genau 30 Tagen nichts (`sprung_ruhen`).

## Rechtsprechung

Suche am 2. Jänner 2027: ‚Gem-VBG‘ ergibt bei den Rechtssätzen der ordentlichen Gerichte neun Treffer, bei VwGH, LVwG und
VfGH keinen; ‚Gemeinde-Vertragsbedienstetengesetz Salzburg‘ ergibt nirgends einen. Soweit die neun eine Bestimmung des
Gesetzes nennen, ist es § 120 Abs 9; zu § 103 ist keine Entscheidung gefunden.

## Befunde

* Seit dem 16. Juli 2026 kann die Gemeinde, wenn die Gemeindevorstehung es beschlossen hat, neben dem Fahrtkostenzuschuss ab
  mehr als 15 km ein Jobticket schon ab mehr als 2 km gewähren; ein gewährtes Jobticket schließt den Zuschuss aus.
* Beim Ruhen springt der Abzug am 31. Abwesenheitstag von null auf zwei Dreißigstel.

## Nicht modelliert

* § 91 Abs 2: Bei Dienstfreistellung richtet sich der Zuschuss nach den geänderten Verhältnissen; das geht nur über die Eingabe
  der Arbeitstage ein.

* Die Meldepflicht selbst und die Rückerstattung (Abs 6 Satz 1 und 4), der Beschluss der Gemeindevorstehung im Übrigen, die
  Ausdehnung auf Lehrlinge und andere Verkehrsunternehmen (Abs 3), die Pauschalierung und § 90 Abs 4 (Auszahlung mit dem
  Monatsbezug), abweichende Vereinbarungen.
-/

-- Modultabelle: § 103 Gem-VBG (Salzburg): Jobticket, Fahrtkostenzuschuss, Wirksamwerden, Ruhen | `jobticket_schliesst_zuschuss_aus`, `sprung_ruhen`

namespace AustrianLawLean.SbgGVBG.Fahrtkosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Tag des Inkrafttretens der geltenden Fassung (LGBl Nr 66/2026). -/
def reform : Datum := ⟨2026, 7, 16⟩

/-- Beginn der gelesenen Fassungen des Zuschusses. -/
def altBeginn : Datum := ⟨2016, 1, 1⟩

/-- § 2 der Verordnung: Gehalt der Dienstklasse V, Gehaltsstufe 2, in Cent. `none` außerhalb des Zeitraums, für den die Verordnung
gelesen ist (1. Juli 2026 bis 30. Juni 2027). -/
def gehaltV2Cent (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2026, 7, 1⟩ stichtag && Datum.le stichtag ⟨2027, 6, 30⟩ then some 358120 else none

example : gehaltV2Cent ⟨2027, 1, 2⟩ = some 358120 := by decide +kernel
example : gehaltV2Cent ⟨2026, 7, 1⟩ = some 358120 := by decide +kernel
example : gehaltV2Cent ⟨2026, 6, 30⟩ = none := by decide +kernel
example : gehaltV2Cent ⟨2027, 6, 30⟩ = some 358120 := by decide +kernel
example : gehaltV2Cent ⟨2027, 7, 1⟩ = none := by decide +kernel

/-- Der Weg zur Dienststelle. -/
structure Weg where
  /-- Kürzeste Wegstrecke von der nächstgelegenen Wohnung zur (am weitesten entfernten) Dienststelle, in Metern. -/
  meter : Nat
  /-- Arbeitstage je Woche, an denen die Strecke regelmäßig zurückgelegt wird. -/
  tageJeWoche : Nat
  /-- Antrag der oder des Bediensteten. -/
  antrag : Bool
  /-- Für den Zeitraum ist ein Jobticket gewährt. -/
  jobticketGewaehrt : Bool
  deriving Repr, DecidableEq

/-- Muster: 20 km, fünf Tage, Antrag, kein Jobticket. -/
def musterWeg : Weg := { meter := 20000, tageJeWoche := 5, antrag := true, jobticketGewaehrt := false }

/-- § 103 Abs 4 mit Abs 1: Satz des Fahrtkostenzuschusses in Promille des Gehalts V/2; `0`: kein Anspruch. `none` vor 2016.
@key 20000153/p103/abs4 -/
def zuschussPromille (stichtag : Datum) (w : Weg) : Option Nat :=
  if Datum.lt stichtag altBeginn then none
  else some <|
    if !w.antrag || w.jobticketGewaehrt || w.tageJeWoche < 3 then 0
    else if 25000 < w.meter then 15 else if 15000 < w.meter then 10 else 0

example : zuschussPromille ⟨2027, 1, 2⟩ musterWeg = some 10 := by decide +kernel
example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with meter := 15000 } = some 0 := by decide +kernel
example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with meter := 15001 } = some 10 := by decide +kernel
example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with meter := 25000 } = some 10 := by decide +kernel
example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with meter := 25001 } = some 15 := by decide +kernel
example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with tageJeWoche := 2 } = some 0 := by decide +kernel
example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with tageJeWoche := 3 } = some 10 := by decide +kernel
example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with antrag := false } = some 0 := by decide +kernel
example : zuschussPromille ⟨2015, 12, 31⟩ musterWeg = none := by decide +kernel
example : zuschussPromille altBeginn musterWeg = some 10 := by decide +kernel

/-- Abs 4 mit der Verordnung: Zuschuss je Monat in Cent (ungerundet). `none`, wo Satz oder Gehalt V/2 fehlen.
@key 20000153/p103/abs8 -/
def zuschussCent (stichtag : Datum) (w : Weg) : Option Rat :=
  match zuschussPromille stichtag w, gehaltV2Cent stichtag with
  | some p, some g => some ((p * g : Rat) / 1000)
  | _, _ => none

example : zuschussCent ⟨2027, 1, 2⟩ musterWeg = some (358120 / 100) := by decide +kernel
example : zuschussCent ⟨2027, 1, 2⟩ { musterWeg with meter := 30000 } = some (537180 / 100) := by decide +kernel
example : zuschussCent ⟨2025, 1, 2⟩ musterWeg = none := by decide +kernel

/-- Abs 1 und 4: Bei einem gewährten Jobticket ist der Zuschuss für jede Wegstrecke null.
@key 20000153/p103/abs1 -/
theorem jobticket_schliesst_zuschuss_aus (stichtag : Datum) (w : Weg) (h : w.jobticketGewaehrt = true)
    (hs : Datum.lt stichtag altBeginn = false) : zuschussPromille stichtag w = some 0 := by
  simp [zuschussPromille, h, hs]

example : zuschussPromille ⟨2027, 1, 2⟩ { musterWeg with meter := 40000, jobticketGewaehrt := true } = some 0 :=
  jobticket_schliesst_zuschuss_aus _ _ rfl (by decide)

/-- Voraussetzungen des Jobtickets nach Abs 1 Z 1 und Abs 3. -/
structure Ticket where
  /-- Beschluss der Gemeindevorstehung. -/
  beschluss : Bool
  antrag : Bool
  meter : Nat
  tageJeWoche : Nat
  /-- Privatnutzung eines Dienstfahrzeugs oder eines Dienstgeber-Stellplatzes im Sinn der Sachbezugswerteverordnung. -/
  privatnutzung : Bool
  /-- Für den Zeitraum wird ein Fahrtkostenzuschuss bezogen (Abs 1 letzter Satz). -/
  zuschussBezogen : Bool
  deriving Repr, DecidableEq

/-- Muster: Beschluss, Antrag, 5 km, fünf Tage, keine Privatnutzung. -/
def musterTicket : Ticket :=
  { beschluss := true, antrag := true, meter := 5000, tageJeWoche := 5, privatnutzung := false, zuschussBezogen := false }

/-- § 103 Abs 3: Fahrkarte oder Zuschuss („kann“): `nein`, wenn eine Voraussetzung fehlt, sonst `offen`. `none` vor dem 16. Juli 2026.
@key 20000153/p103/abs3 -/
def jobticket (stichtag : Datum) (t : Ticket) : Option Wertung :=
  if Datum.lt stichtag reform then none
  else some <|
    if t.beschluss && t.antrag && decide (2000 < t.meter) && decide (3 ≤ t.tageJeWoche) && !t.privatnutzung && !t.zuschussBezogen then .offen
    else .nein

example : jobticket ⟨2027, 1, 2⟩ musterTicket = some .offen := by decide +kernel
example : jobticket ⟨2027, 1, 2⟩ { musterTicket with meter := 2000 } = some .nein := by decide +kernel
example : jobticket ⟨2027, 1, 2⟩ { musterTicket with meter := 2001 } = some .offen := by decide +kernel
example : jobticket ⟨2027, 1, 2⟩ { musterTicket with tageJeWoche := 2 } = some .nein := by decide +kernel
example : jobticket ⟨2027, 1, 2⟩ { musterTicket with privatnutzung := true } = some .nein := by decide +kernel
example : jobticket ⟨2027, 1, 2⟩ { musterTicket with beschluss := false } = some .nein := by decide +kernel
example : jobticket ⟨2027, 1, 2⟩ { musterTicket with antrag := false } = some .nein := by decide +kernel
example : jobticket ⟨2027, 1, 2⟩ { musterTicket with zuschussBezogen := true } = some .nein := by decide +kernel
example : jobticket ⟨2026, 7, 15⟩ musterTicket = none := by decide +kernel
example : jobticket reform musterTicket = some .offen := by decide +kernel

/-- Abs 2: Kosten der Fahrkarte für die Berechnung in Cent; `ausserhalbOhneVerbund`: Wohnung außerhalb des Landes und mit
Verkehrsmitteln des Verbunds nicht erreichbar, dann „fiktiv um 100 € erhöht“.
@key 20000153/p103/abs2 -/
def fahrkartenKostenCent (ticketCent : Nat) (ausserhalbOhneVerbund : Bool) : Nat :=
  if ausserhalbOhneVerbund then ticketCent + 10000 else ticketCent

example : fahrkartenKostenCent 36500 false = 36500 := by decide
example : fahrkartenKostenCent 36500 true = 46500 := by decide

/-- Abs 3 Z 1 und 2: Anteil der Gemeinde in Cent. `behinderungUnzumutbar`: Benützung öffentlicher Verkehrsmittel wegen einer
Behinderung nicht zumutbar (§ 2 Abs 1 Z 1 lit b und c Pendlerverordnung). -/
def gemeindeAnteilCent (kostenCent : Nat) (behinderungUnzumutbar : Bool) : Rat :=
  if behinderungUnzumutbar then kostenCent else (kostenCent * 60 : Rat) / 100

example : gemeindeAnteilCent 36500 false = 21900 := by decide +kernel
example : gemeindeAnteilCent 36500 true = 36500 := by decide +kernel

/-- Der Erste eines Folgemonats oder der Tag selbst, wenn er ein Erster ist. -/
def monatsersterAb (d : Datum) : Datum :=
  if d.tag = 1 then d else
    let n := Datum.plusMonate d 1
    ⟨n.jahr, n.monat, 1⟩

example : monatsersterAb ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ := by decide +kernel
example : monatsersterAb ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ := by decide +kernel
example : monatsersterAb ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide +kernel
example : monatsersterAb ⟨2027, 1, 31⟩ = ⟨2027, 2, 1⟩ := by decide +kernel

/-- § 103 Abs 6: Tag, ab dem die Neubemessung wirkt. `mehr`: die Leistung entsteht oder steigt; `spaet`: die Meldung wurde nicht
binnen einer Woche erstattet (Eingabe: ob die Wochenfrist gewahrt ist, ist nicht gerechnet). Nur eine verspätete Meldung eines
Entstehens oder Erhöhens verschiebt auf die Meldung; sonst zählt die Änderung. `none` für Änderungen vor dem 16. Juli 2026: Die
frühere Fassung hatte diese Regel nicht.
@nicht-modelliert 20000153/p103/abs6/satz1: Meldepflicht ohne eigene Rechnung; die Wochenfrist geht als Eingabe `spaet` ein
@nicht-modelliert 20000153/p103/abs6/satz4: Rückerstattung ohne Maß im Gesetz
@key 20000153/p103/abs6/satz2-3 -/
def wirksamAb (aenderung meldung : Datum) (mehr spaet : Bool) : Option Datum :=
  if Datum.lt aenderung reform then none
  else some (if mehr && spaet then monatsersterAb meldung else monatsersterAb aenderung)

example : wirksamAb ⟨2027, 3, 10⟩ ⟨2027, 3, 12⟩ true false = some ⟨2027, 4, 1⟩ := by decide +kernel
example : wirksamAb ⟨2027, 3, 10⟩ ⟨2027, 5, 12⟩ true true = some ⟨2027, 6, 1⟩ := by decide +kernel
example : wirksamAb ⟨2027, 3, 10⟩ ⟨2027, 5, 1⟩ true true = some ⟨2027, 5, 1⟩ := by decide +kernel
example : wirksamAb ⟨2027, 3, 10⟩ ⟨2027, 5, 12⟩ false true = some ⟨2027, 4, 1⟩ := by decide +kernel
example : wirksamAb ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ false false = some ⟨2027, 3, 1⟩ := by decide +kernel
example : wirksamAb ⟨2026, 7, 15⟩ ⟨2026, 7, 16⟩ true false = none := by decide +kernel
example : wirksamAb reform reform true false = some ⟨2026, 8, 1⟩ := by decide +kernel

/-- § 103 Abs 7: Zuschuss für `tage` Kalendertage eines Teilmonats, je Tag ein Dreißigstel, höchstens der Monatsbetrag. `none` vor
dem 16. Juli 2026.
@key 20000153/p103/abs7 -/
def teilmonatCent (stichtag : Datum) (monatCent : Rat) (tage : Nat) : Option Rat :=
  if Datum.lt stichtag reform then none else some (monatCent * (min tage 30 : Nat) / 30)

example : teilmonatCent ⟨2027, 1, 2⟩ 3000 10 = some 1000 := by decide +kernel
example : teilmonatCent ⟨2027, 1, 2⟩ 3000 30 = some 3000 := by decide +kernel
example : teilmonatCent ⟨2027, 1, 2⟩ 3000 31 = some 3000 := by decide +kernel
example : teilmonatCent ⟨2026, 7, 15⟩ 3000 10 = none := by decide +kernel

/-- § 90 Abs 5 (über § 103 Abs 5): Zahl der Dreißigstel, die bei einer Abwesenheit von `tage` Tagen abgezogen werden.
`urlaubOderUnfall`: Urlaub mit Entgeltanspruch oder Dienstunfall, dann nichts. `ohneEntgelt`: In dieser Zeit besteht kein
Anspruch auf Monatsentgelt; dann gebührt für keinen dieser Tage etwas (§ 90 Abs 1: „Anspruch auf eine Nebengebühr kann immer
nur für Zeiträume bestehen, für die auch ein Anspruch auf das Monatsentgelt besteht.“).
@key 20000153/p103/abs5 -/
def ruhensDreissigstel (tage : Nat) (urlaubOderUnfall ohneEntgelt : Bool) : Nat :=
  if ohneEntgelt then tage else if urlaubOderUnfall || tage ≤ 30 then 0 else tage - 29

example : ruhensDreissigstel 30 false false = 0 := by decide
example : ruhensDreissigstel 31 false false = 2 := by decide
example : ruhensDreissigstel 40 false false = 11 := by decide
example : ruhensDreissigstel 100 true false = 0 := by decide
example : ruhensDreissigstel 20 false true = 20 := by decide

/-- Am 31. Tag springt der Abzug von null auf zwei Dreißigstel. -/
theorem sprung_ruhen : ruhensDreissigstel 30 false false = 0 ∧ ruhensDreissigstel 31 false false = 2 := by decide

/-- Länger als 30 Tage abwesend (ohne Urlaub und Dienstunfall): Es wird immer etwas abgezogen, mindestens zwei Dreißigstel. -/
theorem ruhen_mindestens_zwei (tage : Nat) (h : 30 < tage) : 2 ≤ ruhensDreissigstel tage false false := by
  have hn : ¬ tage ≤ 30 := by omega
  simp [ruhensDreissigstel, hn]
  omega

example : 2 ≤ ruhensDreissigstel 45 false false := ruhen_mindestens_zwei 45 (by decide)

end AustrianLawLean.SbgGVBG.Fahrtkosten
