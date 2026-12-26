import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ: sicherheitstechnische Prüfung bestehender Personenaufzüge (§ 9 NÖ AO 2016, § 13 NÖ ATV 2017)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Niederösterreichisches Landesrecht, Fassung vom 25. Dezember 2026, CC BY 4.0. § 9 NÖ Aufzugsordnung 2016
(`LNO40022148`, Gesetzesnummer 20001147), § 13 NÖ Aufzugstechnikverordnung 2017 (`LNO40023221`, Gesetzesnummer 20001156),
beide ab 1. März 2017.

Zitate (wörtlich):
* **§ 9 Abs 1:** „Die Eigentümer sind verpflichtet, bestehende Personenaufzüge, die nicht nach den Bestimmungen der
  Aufzüge-Sicherheitsverordnung“.
* **§ 13 Abs 2 ATV:** „Personenaufzüge, die entsprechend den nachfolgenden Daten in Spalte 1 installiert (Baujahr) bzw.
  umgebaut worden sind, sind spätestens bis zu den in Spalte 2 angegebenen Terminen der sicherheitstechnischen Prüfung zu
  unterziehen“. Spalte 2: „bis 1976 spätestens bis 31. Dezember 2018“, „1977 bis 1983 spätestens bis 31. Dezember 2019“,
  „1984 bis 1990 spätestens bis 31. Dezember 2020“, „1991 bis 1995 spätestens bis 31. Dezember 2021“, „1996 bis 1999
  spätestens bis 31. Dezember 2022“.

## Annahmen und Lesarten

1. **Umbau nach ÖNORM B 2454.** Die letzte Zeile der Tabelle nennt umgebaute Aufzüge „spätestens bis 31. Dezember 2022“. Ob sie
   der Baujahrzeile vorgeht (Aufzug von 1970, umgebaut), sagt der Text nicht: Das Modell gibt `offen` zwischen den beiden
   Terminen.
2. **Ende an einem freien Tag.** Der 31. Dezember 2022 war ein Samstag: Ob der Termin auf den nächsten Werktag rückt, ist
   `offen`.
3. **Baujahr ab 2000** ohne CE-Kennzeichnung steht nicht in der Tabelle (`none`, nicht „keine Frist“).
4. Vor dem 1. März 2017 gibt das Modell kein Urteil.

**Anwendungsbereich** ist vorausgesetzt: überwachungsbedürftige Hebeanlage nach §§ 1 und 2 NÖ Aufzugsordnung 2016. Eine
Ausnahme für gewerbliche Betriebsanlagen nennt § 1 nicht, § 15 in der Fassung bis 31. Dezember 2025 aber schon (§§ 7 bis 11 galten für
sie nicht); Stichtage vor 2026 setzen voraus, dass die Anlage nicht zu einer solchen Betriebsanlage gehört
(`NOeAufzO.Verfahren.betriebsregelnGelten`). Vorrang von Bundesrecht nicht geprüft.

## Geltungsbeginn

§ 9 NÖ AO 2016 und § 13 ATV 2017 gelten seit dem 1. März 2017. Frühere Verpflichtungen nach der NÖ Aufzugsordnung 1995 sind
nicht modelliert.

Jede Entscheidungsfunktion kennt den Tag des beurteilten Vorgangs (`stichtag`, sonst ihre eigene Tagesangabe) und gibt vor dem
ersten Tag der gelesenen Fassung `offen` oder `none`.

## Rechtsprechung

Abfrage im RIS (Lvwg, Entscheidungstexte, ‚sicherheitstechnische Prüfung UND Aufzug‘): 6 Treffer; der einzige aus
Niederösterreich nach 2017 (LVwG-AV-1229/002-2017) betrifft eine Baubewilligung.

## Nicht modelliert

* § 9 Abs 2 (Verordnungsermächtigung), Abs 3 (Kontrolle durch die Inspektionsstelle), Abs 4 Satz 2 und 3 (Auftrag).
* § 13 Abs 1 ATV (Verfahren nach der HBV 2009).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 9 NÖ Aufzugsordnung 2016, § 13 NÖ ATV 2017 (Fristen nach Baujahr) | `baujahrTermin`, `pruefungRechtzeitig`

namespace AustrianLawLean.NOeAufzO.Sicherheitspruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten. -/
def fassungAb : Datum := ⟨2017, 3, 1⟩

/-- Die Merkmale, die § 9 Abs 1 und § 13 Abs 2 ATV nennen. -/
structure Aufzug where
  personenaufzug : Bool
  /-- Nach der ASV 1996 oder 2008 in Verkehr gebracht. -/
  nachAsv : Bool
  ceKennzeichen : Bool
  baujahr : Nat
  /-- Umgebaut nach den genannten Positionen der ÖNORM B 2454. -/
  umgebautNachOenorm : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 1: bestehende Personenaufzüge ohne ASV-Inverkehrbringen **und** ohne CE-Kennzeichnung. -/
def pruefpflichtig (stichtag : Datum) (a : Aufzug) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (a.personenaufzug && !a.nachAsv && !a.ceKennzeichen)

/-- § 13 Abs 2 ATV, Baujahrzeile: letzter Tag. -/
def baujahrTermin (baujahr : Nat) : Option Datum :=
  if baujahr ≤ 1976 then some ⟨2018, 12, 31⟩
  else if baujahr ≤ 1983 then some ⟨2019, 12, 31⟩
  else if baujahr ≤ 1990 then some ⟨2020, 12, 31⟩
  else if baujahr ≤ 1995 then some ⟨2021, 12, 31⟩
  else if baujahr ≤ 1999 then some ⟨2022, 12, 31⟩
  else none

/-- Umbauzeile der Tabelle. -/
def umbauTermin : Datum := ⟨2022, 12, 31⟩

/-- War die Prüfung am Tag `tag` rechtzeitig? Bei Umbau gilt zwischen Baujahr- und Umbautermin `offen` (Lesart 1). `offen`
    auch, wenn der Aufzug nicht erfasst ist oder die Tabelle kein Datum nennt. -/
def pruefungRechtzeitig (a : Aufzug) (tag : Datum) : Wertung :=
  if tag.lt fassungAb || pruefpflichtig tag a != some true then .offen
  else match baujahrTermin a.baujahr with
    | none =>
      if a.umgebautNachOenorm then rechtzeitigMitOderOhneVerschiebung umbauTermin tag else .offen
    | some t =>
      let w := rechtzeitigMitOderOhneVerschiebung t tag
      if a.umgebautNachOenorm then
        let u := rechtzeitigMitOderOhneVerschiebung umbauTermin tag
        if w = u then w else .offen
      else w

example : baujahrTermin 1976 = some ⟨2018, 12, 31⟩ := by decide
example : baujahrTermin 1977 = some ⟨2019, 12, 31⟩ := by decide
example : baujahrTermin 1983 = some ⟨2019, 12, 31⟩ := by decide
example : baujahrTermin 1984 = some ⟨2020, 12, 31⟩ := by decide
example : baujahrTermin 1990 = some ⟨2020, 12, 31⟩ := by decide
example : baujahrTermin 1991 = some ⟨2021, 12, 31⟩ := by decide
example : baujahrTermin 1995 = some ⟨2021, 12, 31⟩ := by decide
example : baujahrTermin 1996 = some ⟨2022, 12, 31⟩ := by decide
example : baujahrTermin 1999 = some ⟨2022, 12, 31⟩ := by decide
example : baujahrTermin 2000 = none := by decide

/-- Aufzug von 1970: am 31. Dezember 2018 rechtzeitig, am 2. Jänner 2019 nicht. -/
example : pruefungRechtzeitig ⟨true, false, false, 1970, false⟩ ⟨2018, 12, 31⟩ = .ja := by decide +kernel
example : pruefungRechtzeitig ⟨true, false, false, 1970, false⟩ ⟨2019, 1, 2⟩ = .nein := by decide +kernel
/-- Mit Umbau nach der ÖNORM: nach 2018 offen, nach 2022 zu spät. -/
example : pruefungRechtzeitig ⟨true, false, false, 1970, true⟩ ⟨2019, 1, 2⟩ = .offen := by decide +kernel
example : pruefungRechtzeitig ⟨true, false, false, 1970, true⟩ ⟨2023, 1, 3⟩ = .nein := by decide +kernel
/-- Der 31. Dezember 2022 war ein Samstag: am Montag offen. -/
example : pruefungRechtzeitig ⟨true, false, false, 1998, false⟩ ⟨2023, 1, 2⟩ = .offen := by decide +kernel
example : pruefungRechtzeitig ⟨true, false, false, 1998, false⟩ ⟨2023, 1, 3⟩ = .nein := by decide +kernel
/-- Baujahr 2002 ohne CE und ohne Umbau: die Tabelle schweigt. -/
example : pruefungRechtzeitig ⟨true, false, false, 2002, false⟩ ⟨2027, 1, 1⟩ = .offen := by decide +kernel
/-- Mit CE-Kennzeichnung oder nach der ASV nicht erfasst; Güteraufzüge auch nicht. -/
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, false, true, 1970, false⟩ = some false := by decide
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, true, false, 1970, false⟩ = some false := by decide
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨false, false, false, 1970, false⟩ = some false := by decide

/-- § 9 Abs 4 Satz 1: die Inspektionsstelle hat die Baubehörde schriftlich zu verständigen, wenn die Frist nicht eingehalten
    oder die Maßnahmen nicht oder nur mangelhaft umgesetzt werden. -/
def behoerdeZuVerstaendigen (stichtag : Datum) (fristEingehalten : Wertung) (massnahmenUmgesetzt : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (fristEingehalten.nicht.oder massnahmenUmgesetzt.nicht)

example : behoerdeZuVerstaendigen ⟨2027, 1, 1⟩ .ja .ja = .nein := by decide
example : behoerdeZuVerstaendigen ⟨2027, 1, 1⟩ .nein .ja = .ja := by decide
example : behoerdeZuVerstaendigen ⟨2027, 1, 1⟩ .ja .nein = .ja := by decide
example : behoerdeZuVerstaendigen ⟨2027, 1, 1⟩ .offen .ja = .offen := by decide

/-! ## Vor der gelesenen Fassung: kein Ergebnis -/

example : pruefpflichtig ⟨2017, 2, 28⟩ ⟨true, false, false, 1970, false⟩ = none := by decide
example : behoerdeZuVerstaendigen ⟨2017, 2, 28⟩ .nein .ja = .offen := by decide

end AustrianLawLean.NOeAufzO.Sicherheitspruefung
