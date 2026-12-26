import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SHGG.Hoechstsaetze

/-!
# Niederösterreich: Richtsätze, Wohnbedarf, Fälligkeit, Befristung und Freibetrag (§§ 12 bis 14 und 17 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`). Dokumentnummern:
§ 12 (`LNO40063161`, ab 1. Dezember 2022), § 13 (`LNO40042694`, ab 1. Jänner 2020), § 14 (`LNO40083682`, ab 6. Jänner 2026), § 17
(`LNO40042698`, ab 1. Jänner 2020).

Zitate (wörtlich, Auszüge):
* **§ 12 Abs 3** (`LNO40063161`): „besteht ab einem errechneten monatlichen Mindestbetrag von“ 5 Euro je bezugsberechtigter Person.
* **§ 12 Abs 8** (`LNO40063161`): „bei erstmaliger Gewährung mit maximal sechs Monaten, bei jeder weiteren Gewährung mit maximal zwölf Monaten.“
* **§ 12 Abs 9** (`LNO40063161`): „Erfolgt eine Antragstellung nicht rechtzeitig aber noch innerhalb von 6 Wochen nach dem Ende der befristeten Leistung“
* **§ 14 Abs 2** (`LNO40083682`): „wird die Leistung zur Befriedigung des Wohnbedarfs nur im halben Ausmaß (20 %) gewährt.“
* **§ 17 Abs 1** (`LNO40042698`): „ist der Hilfe suchenden Person ein Freibetrag im Ausmaß von 35 % des monatlichen Nettoeinkommens zu gewähren“

## Geltungsbeginn

§ 14 gilt in der modellierten Fassung ab 6. Jänner 2026, § 12 ab 1. Dezember 2022, § 17 ab 1. Jänner 2020; für frühere Tage geben die
Funktionen mit Stichtag `none` (die übrigen sind Rechenbausteine der genannten Fassung). Die Fassung davor (`LNO40073734`) hatte in Abs 1a einen Bildungszuschlag, der entfallen ist. §§ 50 und 51 enthalten keine
Übergangsregel dazu, ebenso wenig LGBl. Nr. 3/2026.

Die Beträge selbst setzt die Verordnung der Landesregierung fest (§ 14 Abs 1); hier stehen nur die Anteile am Richtsatz (Promille) und
Cent-Beträge als Eingaben.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §N" --gericht Vwgh` für §§ 12, 14 und 17 (11, 10 und 1 Rechtssätze),
beim VfGH unter dem
dort gebräuchlichen Namen ‚Nö Sozialhilfe-AusführungsG‘ 2 Rechtssätze (G 63/2024 zu § 5 und G 172/2021 zum NÖ Grundversorgungsgesetz). Alle
Rechtssätze zur Fassung vor 2026. § 14 Abs 1 Z 1 bis 5 und Abs 2 Sätze 1 bis 3 sind unverändert.
* **VwGH 27. Oktober 2023, Ro 2022/10/0028** (`ECLI:AT:VWGH:2023:RO2022100028.J01`): Liegen die Mietkosten unter dem Höchstbetrag, ist der Wohnzuschuss
  von den tatsächlichen Kosten abzuziehen: »den Unterstützungsbeziehern lediglich die Differenz als Wohnbedarf zuzusprechen«.
* **VwGH 25. November 2021, Ra 2020/10/0160** (`ECLI:AT:VWGH:2021:RA2020100160.L01`): Die Anrechnung des Wohnzuschusses auf den Richtsatz entspricht
  dem Gesetz. Zusammen: der Wohnbetrag ist der kleinere aus Höchstbetrag und tatsächlichen Kosten, abzüglich des Zuschusses (`wohnbetrag`).
* **VwGH 16. März 2022, Ra 2020/10/0111** (`ECLI:AT:VWGH:2022:RA2020100111.L02`): verwirft die Ansicht, der Wohnzuschuss sei von den Miet- und
  Stromkosten abzuziehen, um so den Richtsatz für den Wohnbedarf zu berechnen; die Leistung zum Wohnbedarf ist zu reduzieren.
* **VwGH 5. Oktober 2021, Ra 2020/10/0134** (`ECLI:AT:VWGH:2021:RA2020100134.L04`, zu § 12 Abs 4): »Leistungen für den Wohnbedarf, sofern dies
  nicht unwirtschaftlich oder unzweckmäßig ist, in Form von Sachleistungen zu gewähren sind«. Die Wertung ist nicht modelliert.
* **VwGH 29. Februar 2024, Ra 2022/10/0115** (`ECLI:AT:VWGH:2024:RA2022100115.L02`, zum Oö. Gesetz): nennt § 12 Abs 9 NÖ als Beispiel dafür,
  dass ein Gesetz die Weitergewährung zeitlich einschränken kann: »anders etwa § 12 Abs. 9 NÖ SHG Ausführungsgesetz 2020«.
* **VwGH 10. Jänner 2023, Ro 2022/10/0027** (`ECLI:AT:VWGH:2023:RO2022100027.J01`): Der Behindertenzuschlag setzt einen Behindertenpass voraus und
  beginnt mit dessen Gültigkeit.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ob die sechs Wochen des § 12 Abs 9 eine Verfahrensfrist (§ 33 AVG) oder eine materiellrechtliche Frist sind, sagt das Gesetz nicht, und eine
  Entscheidung dazu wurde nicht gefunden. Ein Ende am freien Tag rückt nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb auf den nächsten Werktag, die
  beiden gehen nur am 24. Dezember und Karfreitag auseinander. Den Postlauf rechnet nur § 33 Abs 3 AVG nicht ein: Ist der Antrag rechtzeitig
  zur Post gegeben und langt später ein, ist es `offen` (`weiterOhneUnterbrechung`).

## Befunde

* Ab zwei Volljährigen sind die Sätze für Erwachsene dieselben wie die Höchstsätze des Grundsatzgesetzes (`erwachsene_wie_grundsatzgesetz`); für Kinder regelt
  dieses keine, NÖ staffelt je Kind fallend, die Summe steigt trotzdem (`kindersumme_steigt`).
* Der Wohnzuschuss wird von den tatsächlichen Kosten abgezogen, solange sie unter dem Höchstbetrag liegen; nach der Gegenlesart käme
  mehr heraus (`wohnbetrag_gegenlesart`).

## Nicht modelliert

* Sachleistungen und ihre Bewertung außer der Anrechnung (§ 14 Abs 6), die Aliquotierung nicht monatlich anfallender Wohnkosten (VwGH Ra 2020/10/0110),
  die jährliche Neubemessung (§ 14 Abs 8), die rückwirkende Neubemessung und Einstellung bei geänderten oder weggefallenen Voraussetzungen und die
  Neubemessung bei geänderter Personenzahl (§ 27), § 15 (entfallen), §§ 18 bis 20 (Krankheit, Zusatzleistungen, Bestattung).
* @nicht-modelliert 20001239/p12/abs1: Aufzählung der Leistungsarten ohne eigene Regel.
* @nicht-modelliert 20001239/p12/abs2: Geld- und Sachleistungen, Begriff.
* @nicht-modelliert 20001239/p12/abs4: Vorrang der Sachleistung, Ermessen und Zweckmäßigkeit.
* @nicht-modelliert 20001239/p12/abs5: Zahlungsart und Fälligkeit am Monatsletzten, Vorschuss als Ermessen.
* @nicht-modelliert 20001239/p12/abs7: Überweisungsgebühr trägt das Land.
* @nicht-modelliert 20001239/p12/abs9/satz1: Ordnungsvorschrift zur rechtzeitigen Antragstellung; die Folge steht in Satz 2.
* @nicht-modelliert 20001239/p12/abs10: Pfändungsverbot und Übertragung mit Zustimmung.
* @nicht-modelliert 20001239/p12/abs11: Beratung und Betreuung ohne Rechenregel.
* @nicht-modelliert 20001239/p13/abs1: Inhalt des Lebensunterhalts, Aufzählung.
* @nicht-modelliert 20001239/p13/abs2: Inhalt des Wohnbedarfs, Aufzählung.
* @nicht-modelliert 20001239/p14/abs1/satz1-2: Verordnungsermächtigung und rückwirkendes Inkrafttreten.
* @nicht-modelliert 20001239/p14/abs1a: entfallen (LGBl. Nr. 3/2026).
* @nicht-modelliert 20001239/p14/abs7: Verordnungsermächtigung für persönliche Bedürfnisse.
* @nicht-modelliert 20001239/p14/abs8: jährliche Neubemessung nach dem Ausgleichszulagenrichtsatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12 bis 14, 17 NÖ SAG (Richtsätze, Wohnbedarf, Aliquotierung, Befristung, Freibetrag) | `erwachsene_wie_grundsatzgesetz`, `kindersumme_steigt`, `wohnbetrag_gegenlesart`

namespace AustrianLawLean.NOeSHAG.Leistungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (endeAvgOderArt5 Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SHGG.Hoechstsaetze (anteil promilleErwachsene zuschlagAlleinerziehend)

/-- Beginn der Fassung des § 14. -/
def seit14 : Datum := ⟨2026, 1, 6⟩

/-- Beginn der Fassung des § 12. -/
def seit12 : Datum := ⟨2022, 12, 1⟩

/-- Beginn der Fassung des § 17. -/
def seit17 : Datum := ⟨2020, 1, 1⟩

/-! ## § 14 Richtsätze -/

/-- § 14 Abs 1 Z 1 und 2: Promille für eine volljährige Person. `alleinOderAlleinerziehend` (Z 1) gibt 100 %; sonst lebt sie in
    Haushaltsgemeinschaft, `rang` ist ihr Alter unter den leistungsberechtigten Volljährigen (1: älteste).
    @key p14/abs1/satz3 @key p14/abs1/z2 @key p14/abs3 -/
def satzErwachsen (alleinOderAlleinerziehend betreuteWohnform : Bool) (rang : Nat) : Nat :=
  if alleinOderAlleinerziehend || betreuteWohnform then 1000 else if rang ≤ 2 then 700 else 450

/-- Summe der Sätze der Volljährigen einer Haushaltsgemeinschaft mit `n` leistungsberechtigten Volljährigen (Ränge 1 bis `n`). -/
def summeErwachsene : Nat → Nat
  | 0 => 0
  | n + 1 => summeErwachsene n + satzErwachsen false false (n + 1)

/-- § 14 Abs 1 Z 3: Promille je minderjährigem unterhaltsberechtigtem Kind bei `k` minderjährigen Personen im Haushalt (auch nicht
    hilfebedürftige zählen), sofern Familienbeihilfe zusteht.
    @key p14/abs1/z3 -/
def satzKind : Nat → Nat
  | 0 => 0
  | 1 => 250
  | 2 => 200
  | 3 => 150
  | 4 => 125
  | _ => 120

/-- § 14 Abs 1 Z 4 und Abs 4: Zuschlag bei Behinderung, 18 %, für Inhaberinnen und Inhaber eines Behindertenpasses, ab dessen Gültigkeit
    (Ro 2022/10/0027). Abs 4 nennt dafür eine ‚Z 5‘, die es in Abs 1 nicht gibt; die Zuschläge stehen in Z 4.
    @key p14/abs1/z4 @key p14/abs4 -/
def zuschlagBehinderung (passGueltigAb : Option Datum) (t : Datum) : Nat :=
  match passGueltigAb with
  | some ab => if Datum.le ab t then 180 else 0
  | none => 0

/-- § 14 Abs 1 Z 4: Zuschlag der alleinerziehenden Person; dieselben Zahlen wie § 5 Abs 2 Z 4 SH-GG.
    @key p14/abs1/z4 -/
def zuschlagAlleinerziehende (alleinerziehend : Bool) (minderjaehrige : Nat) : Nat :=
  if alleinerziehend then zuschlagAlleinerziehend minderjaehrige else 0

/-- § 14 Abs 1: Richtsatz in Cent für eine volljährige Person am Tag `stichtag`: Basis (Netto-Ausgleichszulagenrichtsatz für Alleinstehende nach der
    Verordnung), Satz und Zuschläge. `none` vor dem 6. Jänner 2026 und bei unmöglichen Angaben (alleinerziehend, aber weder allein noch
    alleinerziehend nach Z 1; Rang 0 in der Haushaltsgemeinschaft). Abgerundet auf Cent. -/
def richtsatzErwachsen (stichtag : Datum) (basis : Nat) (alleinOderAlleinerziehend betreuteWohnform alleinerziehend : Bool) (rang kinder : Nat)
    (pass : Option Datum) : Option Nat :=
  if Datum.lt stichtag seit14 || (alleinerziehend && !alleinOderAlleinerziehend)
      || (!alleinOderAlleinerziehend && !betreuteWohnform && rang == 0) then none
  else some (anteil basis (satzErwachsen alleinOderAlleinerziehend betreuteWohnform rang
    + zuschlagAlleinerziehende alleinerziehend kinder + zuschlagBehinderung pass stichtag))

/-- § 14 Abs 2 Satz 1: Geldleistung für den Lebensunterhalt (60 %) aus dem Grundbetrag, also der Leistung nach Abs 1 Z 1 oder 2 ohne die
    Zuschläge der Z 4 (diese dienen ganz dem Lebensunterhalt).
    @key p14/abs2/satz1 @key p14/abs2/satz2 -/
def lebensunterhalt (grundbetrag : Nat) : Nat := anteil grundbetrag 600

/-- Höchstbetrag für den Wohnbedarf aus demselben Grundbetrag (40 %, bei Eigentumswohnung oder Eigenheim 20 %), § 14 Abs 2 Satz 1 und 2. -/
def wohnHoechstbetrag (grundbetrag : Nat) (eigentum : Bool) : Nat := anteil grundbetrag (if eigentum then 200 else 400)

/-- § 14 Abs 2 Satz 3 nach Ro 2022/10/0028 und Ra 2020/10/0160: der kleinere aus Höchstbetrag und tatsächlichem Aufwand, abzüglich anderer
    bedarfsdeckender Leistungen (Wohnzuschuss).
    @key p14/abs2/satz3 -/
def wohnbetrag (hoechstbetrag aufwand zuschuss : Nat) : Nat := min hoechstbetrag aufwand - zuschuss

/-- § 14 Abs 5: zwölf Mal pro Jahr.
    @key p14/abs5 -/
def jahresbetrag (monatlich : Nat) : Nat := 12 * monatlich

/-- § 14 Abs 6: Sachleistungen werden auf die Geldleistung angerechnet.
    @key p14/abs6 -/
def geldleistung (richtsatz sachleistungen : Nat) : Nat := richtsatz - sachleistungen

/-! ## § 12 Allgemeines -/

/-- § 12 Abs 3: Ein Anspruch besteht erst ab 5 Euro pro bezugsberechtigter Person und Monat (errechneter Betrag dieser Person in Cent).
    @key p12/abs3 -/
def mindestbetragErreicht (stichtag : Datum) (betrag : Nat) : Option Bool :=
  if Datum.lt stichtag seit12 then none else some (decide (500 ≤ betrag))

/-- § 12 Abs 6: Im Antragsmonat gebührt die Leistung aliquot ab Antragstellung. Lesart: nach Kalendertagen einschließlich des Antragstags
    (`tage` des Monats, Antrag am `tag`). Ergebnis als `Rat` (nicht gerundet).
    @key p12/abs6 -/
def aliquot (stichtag : Datum) (monatsbetrag : Nat) (antrag : Datum) : Option Rat :=
  if Datum.lt stichtag seit12 || !antrag.gueltig then none
  else
    let n := Datum.tageImMonat antrag.jahr antrag.monat
    some ((monatsbetrag : Rat) * ((n + 1 - antrag.tag : Nat) : Rat) / (n : Rat))

/-- § 12 Abs 8: Höchstbefristung in Monaten; `none`: die Befristung kann entfallen (weitere Gewährung bei dauernder Erwerbsunfähigkeit).
    @key p12/abs8 -/
def befristungHoechstMonate (erstmalig dauerndErwerbsunfaehig : Bool) : Option Nat :=
  if erstmalig then some 6 else if dauerndErwerbsunfaehig then none else some 12

/-- Verspätetes Einlangen bei rechtzeitiger Aufgabe zur Post: offen statt nein (§ 33 Abs 3 AVG). -/
def mitPostlauf (nachEinlangen : Wertung) (rechtzeitigAufgegeben : Bool) : Wertung :=
  if nachEinlangen = .nein && rechtzeitigAufgegeben then .offen else nachEinlangen

/-- § 12 Abs 9 Satz 2: Wird der Antrag auf Weitergewährung nach dem Ende der befristeten Leistung (`ende`, letzter Tag) gestellt, läuft die
    Leistung ohne Unterbrechung weiter, wenn er innerhalb von sechs Wochen nach dem Ende einlangt und die Verspätung nicht vorwerfbar ist.
    Die Anspruchsvoraussetzungen (`voraussetzungen`) müssen vorliegen; rechtzeitig ist der Antrag bis zum Ende. `none` auch für Tage vor 2000 (die Tageszählung beginnt dort). Das Ende der sechs Wochen nach § 33 Abs 2 AVG oder Art 5 EuFrÜb.
    `antrag` ist der Tag des Einlangens; war der Antrag rechtzeitig zur Post gegeben und langt er erst danach ein, ist es offen: Ob die Frist eine
    Verfahrensfrist ist (§ 33 Abs 3 AVG rechnet den Postlauf nicht ein) oder eine materiellrechtliche, sagt das Gesetz nicht.
    @key p12/abs9/satz2 -/
def weiterOhneUnterbrechung (stichtag ende antrag : Datum) (voraussetzungen vorwerfbar : Wertung)
    (rechtzeitigAufgegeben : Bool) : Option Wertung :=
  if Datum.lt stichtag seit12 || Datum.lt ende ⟨2000, 1, 1⟩ || Datum.lt antrag ⟨2000, 1, 1⟩ then none
  else if Datum.le antrag ende then some voraussetzungen
  else some (Wertung.und voraussetzungen
    (Wertung.und (mitPostlauf ((endeAvgOderArt5 (ende.plusTage 42)).rechtzeitig antrag.toTag) rechtzeitigAufgegeben)
      (Wertung.nicht vorwerfbar)))

/-! ## § 17 Freibetrag für Erwerbstätigkeit -/

/-- § 17 Abs 1: Der Freibetrag setzt voraus, dass Leistungen nach § 14 zumindest seit einem Monat durchgehend bezogen wurden, bevor die
    Erwerbstätigkeit begann, und dass sie keine gemeinnützige Hilfstätigkeit ist. Lesart: ein Monat ist vom Bezugsbeginn an gerechnet.
    @key p17/abs1 -/
def freibetragBerechtigt (bezugSeit arbeitsbeginn : Datum) (durchgehend gemeinnuetzig : Bool) : Option Bool :=
  if Datum.lt arbeitsbeginn seit17 then none
  else some (durchgehend && !gemeinnuetzig && Datum.le (bezugSeit.plusMonate 1) arbeitsbeginn)

/-- § 17 Abs 2 und 3: Monate, für die der Freibetrag noch gewährt werden kann: höchstens 12; nach fünf Jahren ab dem Ende der letzten
    Bezugsdauer wieder 12 (‚erst nach Ablauf‘: ab dem Tag nach dem fünften Jahrestag), bis dahin nur der nicht ausgeschöpfte Rest.
    @key p17/abs2 @key p17/abs3 -/
def restMonate (t ende : Datum) (genutzt : Nat) : Nat :=
  if Datum.lt (ende.plusJahre 5) t then 12 else 12 - genutzt

/-- § 17 Abs 1 und 2: Freibetrag in Cent: 35 % des monatlichen Nettoeinkommens, solange Monate offen sind (abgerundet).
    @key p17/abs1 @key p17/abs2 -/
def freibetrag (netto rest : Nat) : Nat := if rest = 0 then 0 else anteil netto 350

/-! ## Beispiele und Sätze -/

example : satzErwachsen true false 3 = 1000 ∧ satzErwachsen false true 3 = 1000 ∧ satzErwachsen false false 1 = 700 ∧
    satzErwachsen false false 2 = 700 ∧ satzErwachsen false false 3 = 450 := by decide

/-- **Befund:** Für zwei und mehr Volljährige ergibt die Summe der Sätze den Höchstsatz des § 5 Abs 2 Z 2 SH-GG. -/
theorem erwachsene_wie_grundsatzgesetz (n : Nat) : summeErwachsene (n + 2) = promilleErwachsene (n + 2) := by
  induction n with
  | zero => decide
  | succ k ih =>
    rw [summeErwachsene, ih]
    unfold satzErwachsen promilleErwachsene
    simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte]
    repeat' split
    all_goals omega

/-- Anwendung: drei Erwachsene: 185 %. -/
example : summeErwachsene 3 = promilleErwachsene 3 ∧ summeErwachsene 3 = 1850 := ⟨erwachsene_wie_grundsatzgesetz 1, by decide⟩

/-- Eine einzige leistungsberechtigte Person in Haushaltsgemeinschaft erhält 70 %, nicht den Satz für Alleinstehende. -/
example : summeErwachsene 1 = 700 ∧ promilleErwachsene 1 = 1000 := by decide

example : satzKind 0 = 0 ∧ satzKind 1 = 250 ∧ satzKind 2 = 200 ∧ satzKind 3 = 150 ∧ satzKind 4 = 125 ∧ satzKind 5 = 120 ∧
    satzKind 9 = 120 := by decide

/-- **Befund:** Obwohl der Satz je Kind fällt (25 % bis 12 %), steigt die Summe für alle Kinder mit jedem weiteren Kind. -/
theorem kindersumme_steigt (k : Nat) : k * satzKind k < (k + 1) * satzKind (k + 1) := by
  match k with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | 3 => decide
  | 4 => decide
  | n + 5 => simp only [satzKind]; omega

example : 3 * satzKind 3 < 4 * satzKind 4 := kindersumme_steigt 3

/-- Behindertenpass gültig ab 1. März 2026: am 28. Februar nichts, am 1. März 18 %, ohne Pass nichts. -/
example : zuschlagBehinderung (some ⟨2026, 3, 1⟩) ⟨2026, 2, 28⟩ = 0 ∧ zuschlagBehinderung (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ = 180 ∧
    zuschlagBehinderung none ⟨2026, 3, 1⟩ = 0 := by decide +kernel

example : zuschlagAlleinerziehende true 1 = 120 ∧ zuschlagAlleinerziehende true 4 = 300 ∧ zuschlagAlleinerziehende false 4 = 0 := by decide

/-- Mit dem (Beispiels-)Richtsatz 1 000 Euro: alleinstehend 1 000 Euro, alleinerziehend mit zwei Kindern 1 210 Euro. -/
example : richtsatzErwachsen ⟨2026, 7, 1⟩ 100000 true false false 1 0 none = some 100000 ∧
    richtsatzErwachsen ⟨2026, 7, 1⟩ 100000 true false true 1 2 none = some 121000 ∧
    richtsatzErwachsen ⟨2026, 7, 1⟩ 100000 false false false 3 0 (some ⟨2026, 1, 1⟩) = some 63000 ∧
    richtsatzErwachsen ⟨2026, 1, 5⟩ 100000 true false false 1 0 none = none ∧
    richtsatzErwachsen ⟨2026, 7, 1⟩ 100000 false false true 1 2 none = none ∧
    richtsatzErwachsen ⟨2026, 7, 1⟩ 100000 false false false 0 0 none = none ∧
    richtsatzErwachsen ⟨2026, 7, 1⟩ 100000 false true false 0 0 none = some 100000 := by decide +kernel

/-- 1 000 Euro Richtsatz: 600 Euro Lebensunterhalt, 400 Euro Wohnen, im Eigentum 200 Euro. -/
example : lebensunterhalt 100000 = 60000 ∧ wohnHoechstbetrag 100000 false = 40000 ∧ wohnHoechstbetrag 100000 true = 20000 := by decide

/-- **Befund (Ro 2022/10/0028):** Der Wohnbetrag ist nie höher als der Höchstbetrag und nie höher als der Aufwand abzüglich Zuschuss. -/
theorem wohnbetrag_grenzen (r a z : Nat) : wohnbetrag r a z ≤ r ∧ wohnbetrag r a z ≤ a - z := by
  unfold wohnbetrag; omega

example : wohnbetrag 40000 50000 15000 ≤ 40000 ∧ wohnbetrag 40000 50000 15000 ≤ 50000 - 15000 := wohnbetrag_grenzen _ _ _

/-- **Befund:** Die Gegenlesart, den Zuschuss vom tatsächlichen Aufwand abzuziehen und dann zu deckeln, ergäbe bei Aufwand über dem
    Höchstbetrag mehr: 350 statt 250 Euro. Der VwGH verwirft sie (Ra 2020/10/0111). -/
theorem wohnbetrag_gegenlesart : wohnbetrag 40000 50000 15000 = 25000 ∧ min 40000 (50000 - 15000) = 35000 := by decide

/-- Aufwand unter dem Höchstbetrag (Ro 2022/10/0028): Differenz zwischen Aufwand und Zuschuss. -/
example : wohnbetrag 40000 30000 10000 = 20000 ∧ wohnbetrag 40000 30000 35000 = 0 := by decide

example : jahresbetrag 100000 = 1200000 ∧ geldleistung 100000 30000 = 70000 := by decide

example : mindestbetragErreicht ⟨2026, 7, 1⟩ 500 = some true ∧ mindestbetragErreicht ⟨2026, 7, 1⟩ 499 = some false ∧
    mindestbetragErreicht ⟨2022, 11, 30⟩ 500 = none := by decide +kernel

/-- Antrag am 1. März 2026: voller Monat; am 16. März: 16 von 31 Tagen. -/
example : aliquot ⟨2026, 3, 1⟩ 93000 ⟨2026, 3, 1⟩ = some 93000 ∧ aliquot ⟨2026, 3, 1⟩ 93000 ⟨2026, 3, 16⟩ = some 48000 ∧
    aliquot ⟨2026, 3, 1⟩ 93000 ⟨2026, 3, 31⟩ = some 3000 ∧ aliquot ⟨2026, 3, 1⟩ 93000 ⟨2026, 2, 30⟩ = none := by decide +kernel

example : befristungHoechstMonate true false = some 6 ∧ befristungHoechstMonate true true = some 6 ∧
    befristungHoechstMonate false false = some 12 ∧ befristungHoechstMonate false true = none := by decide

/-- Ende am 31. März 2026: rechtzeitig bis zum 31. März; die sechs Wochen enden am 12. Mai (Dienstag). -/
example : weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ .ja .ja false = some .ja ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 12⟩ .ja .nein false = some .ja ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 13⟩ .ja .nein false = some .nein ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 12⟩ .ja .ja false = some .nein ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 12⟩ .ja .offen false = some .offen ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ .nein .nein false = some .nein ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 12⟩ .offen .nein false = some .offen ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨1999, 12, 31⟩ ⟨2026, 3, 31⟩ .ja .nein false = none ∧
    weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 13⟩ .ja .nein true = some .offen := by decide +kernel

/-- Ende am 4. April 2026: die sechs Wochen enden am 16. Mai (Samstag), verschoben auf Montag, 18. Mai. -/
example : weiterOhneUnterbrechung ⟨2026, 4, 4⟩ ⟨2026, 4, 4⟩ ⟨2026, 5, 18⟩ .ja .nein false = some .ja ∧
    weiterOhneUnterbrechung ⟨2026, 4, 4⟩ ⟨2026, 4, 4⟩ ⟨2026, 5, 19⟩ .ja .nein false = some .nein := by decide +kernel

example : freibetragBerechtigt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true false = some true ∧
    freibetragBerechtigt ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ true false = some false ∧
    freibetragBerechtigt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ false false = some false ∧
    freibetragBerechtigt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true true = some false ∧
    freibetragBerechtigt ⟨2019, 1, 1⟩ ⟨2019, 4, 1⟩ true false = none := by decide +kernel

/-- **Befund (§ 17 Abs 2 und 3):** Es werden nie mehr als 12 Monate auf einmal frei. -/
theorem hoechstens_zwoelf (t ende : Datum) (genutzt : Nat) : restMonate t ende genutzt ≤ 12 := by
  unfold restMonate; split <;> omega

example : restMonate ⟨2030, 1, 1⟩ ⟨2026, 1, 1⟩ 12 ≤ 12 := hoechstens_zwoelf _ _ _

/-- Nach Ausschöpfung am 1. März 2026 (Ende der Bezugsdauer): bis 1. März 2031 nichts, ab 2. März 2031 wieder 12 Monate; mit
    Rest davor nur der Rest. -/
example : restMonate ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ 12 = 0 ∧ restMonate ⟨2031, 3, 2⟩ ⟨2026, 3, 1⟩ 12 = 12 ∧
    restMonate ⟨2028, 1, 1⟩ ⟨2026, 3, 1⟩ 5 = 7 ∧ restMonate ⟨2028, 1, 1⟩ ⟨2026, 3, 1⟩ 14 = 0 := by decide +kernel

example : freibetrag 100000 12 = 35000 ∧ freibetrag 100000 0 = 0 := by decide

/-- Am 6. Jänner 2026 wird schon gerechnet. -/
example : richtsatzErwachsen ⟨2026, 1, 6⟩ 100000 true false false 1 0 none = some 100000 := by decide +kernel

end AustrianLawLean.NOeSHAG.Leistungen
