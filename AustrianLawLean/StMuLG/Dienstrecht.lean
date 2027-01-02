/-!
# Steiermark: Steiermärkisches Musiklehrergesetz (20000210): Geltungsbereich, Lehrverpflichtung, Befristung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer `20000210`, geltende Fassung am 2. Jänner 2027. Die Paragraphen stammen aus den Fassungen
§ 1 `LST40026892` (seit 14. 10. 2020), § 4 `LST40026895` (seit 1. 11. 2017), § 8 `LST40026900` (seit 14. 10. 2020). Die
Fassung des § 8 vom 1. 9. 1991 bis 13. 9. 2020 (`LST40003180`) ist gelesen: Abs 3 und 7 lauten gleich, Abs 4 nannte sechs
statt sieben Unterrichtsstunden pro Tag.

Zitate aus `.ris-cache/LST40026895.txt` (§ 4), `.ris-cache/LST40026900.txt` (§ 8), `.ris-cache/LST40003180.txt` (§ 8, früher).

## Geltungsbeginn

* § 1 Geltungsbereich: Es gilt nur für Personen, die bis zum 31. Juli 2014 in ein Dienstverhältnis als Musiklehrerin oder Musiklehrer
  zu einer Gemeinde aufgenommen wurden und **keine** Erklärung nach § 14 Abs 1 des Steiermärkischen Musiklehrergesetzes 2014
  (LGBl. Nr. 93/2014) abgegeben haben. Das Gesetz 2014 selbst ist nicht gelesen; die Erklärung ist eine Tatsache und wird als Eingabe übernommen.
* Das Gesetz gilt seit 1. 9. 1991 (§ 12 Abs 1).
* § 8 Abs 4 (Tageshöchstmaß): sechs Stunden bis 13. 9. 2020, sieben seit 14. 9. 2020 (§ 12 Abs 4 Z 2).
* § 4 Abs 3: Die Inkrafttretensbestimmungen des § 12 nennen keine Änderung dieses Absatzes (§ 4 Abs 4 trat mit 1. 11. 2017 außer
  Kraft); frühere Fassungen des § 4 sind nicht gelesen.

## Inhalt

* § 1: `Person` mit den beiden Tatsachen (Aufnahme bis 31. 7. 2014 bei einer Gemeinde, Erklärung abgegeben oder nicht).
* § 4 Abs 3: Erstbefristung eines Vertragslehrers. Mindestens drei Monate, höchstens ein Jahr. Die Ausnahme („kann … abgesehen
  werden“) ist Ermessen: `Befristungsergebnis.ermessen`.
* § 8 Abs 1, 3, 4, 7: Beschäftigungsausmaß (1,5 Beschäftigungen), Lehrverpflichtung 24 Stunden zu 50 Minuten, Tageshöchstmaß
  sieben Unterrichtsstunden, Leiterstunden 18 bis 150 und 12 ab 151 Gesamtwochenstunden.

## Nicht modelliert

* § 2 Abs 1 bis 3 (Verweis auf das Landeslehrer-Dienstrechtsgesetz 1984 und das Landesvertragslehrpersonengesetz 1966,
  sinngemäß): übernimmt die Regeln der Zielnormen; nicht gelesen, daher nur zitiert.
* § 2 Abs 2 (Diensthoheit, Pension, Disziplinarrecht nach dem Gemeindebedienstetengesetz 1957): eigenes Gesetz, nicht gelesen.
* § 3 (Begriffe: Musikschule, Lehrbefähigung): Voraussetzung für § 5 und § 6; nicht modelliert.
* § 4 Abs 1 und 2 (Ausschreibung, Probespiel und Lehrauftritt): Verfahrensregeln ohne Rechnung.
* § 4 Abs 4: entfallen.
* § 5 (fachliche Anstellungserfordernisse) und § 6 (Einreihung nach L1, L2a2, l3/IL usw.): Einordnung in Besoldungsgruppen
  mit mehreren Schemata; nicht als Funktion gefasst, weil die Zuordnung im Einzelfall vom Dienstverhältnis abhängt.
* § 7 (Zulagen): in `StMuLG/Besoldung.lean`, soweit rechenbar.
* § 8 Abs 2, 5, 6, 8, 9, 10: Nebenbeschäftigung (Genehmigung), Unterricht in fremden Fächern, Ersatzunterricht, Stundenverteilung,
  Vertretung, Herabsetzung des Beschäftigungsausmaßes (Abs 10, mit einer Zeitspanne von Schuljahren, die der Text nennt und hier
  nicht abgeglichen ist). Nicht gefasst.
* § 8a (gemeinsame Leitung: höchstens drei Schulen, 30 VBÄ, Administrativkraft; Abs 3: bis zu fünf Wochenstunden): nicht modelliert.
* § 9 (Amtstitel), § 10 (Übergangsbestimmungen, bis auf Abs 3), § 11 (eigener Wirkungsbereich), § 11a (Bezeichnungen),
  § 12 (Inkrafttreten): ohne Rechnung, mit Ausnahme von § 10 Abs 3, das in `Besoldung.lean` steht.
  § 10 Abs 1 (weitere Anstellungserfordernisse für Leiter bei erstem Eintritt vor dem 1. 9. 1991) kann noch heute Personen betreffen
  und ist nicht modelliert.
-/

namespace StMuLG

/-- Die Tatsachen für den Geltungsbereich nach § 1: Aufnahme bei einer Gemeinde bis zum 31. Juli 2014 und
    die Erklärung nach § 14 des Musiklehrergesetzes 2014. Alle Felder sind Pflicht, es gibt keine Voreinstellung. -/
structure Person where
  beiGemeinde : Bool
  aufgenommenBis31Juli2014 : Bool
  erklaerungNach2014Abgegeben : Bool
  deriving Repr

/-- § 1: Das Gesetz gilt für Personen, die bei einer Gemeinde bis zum 31. Juli 2014 aufgenommen wurden und keine Erklärung abgegeben haben. -/
def geltungsbereichFestgestellt (p : Person) : Bool :=
  p.beiGemeinde && p.aufgenommenBis31Juli2014 && !p.erklaerungNach2014Abgegeben

/-- Beispiel: Eine 2009 von einer Gemeinde aufgenommene Person ohne Erklärung fällt unter das Gesetz. -/
example : geltungsbereichFestgestellt ⟨true, true, false⟩ = true := by decide

/-- Beispiel: Wer eine Erklärung nach 2014 abgegeben hat, fällt nicht darunter, auch wenn die Aufnahme vor dem Stichtag lag. -/
example : geltungsbereichFestgestellt ⟨true, true, true⟩ = false := by decide

/-! ### Lehrverpflichtung (§ 8) -/

/-- § 8 Abs 3: Die Lehrverpflichtung eines vollbeschäftigten Lehrers beträgt 24 Wochenstunden; eine Unterrichtsstunde dauert 50 Minuten. -/
def vollbeschaeftigtWochenstunden : Nat := 24

/-- Eine Unterrichtsstunde in Minuten (§ 8 Abs 3 Satz 2). -/
def unterrichtsstundeMinuten : Nat := 50

/-- Die wöchentliche Unterrichtszeit eines vollbeschäftigten Lehrers in Minuten: 24 · 50 = 1 200. -/
theorem vollbeschaeftigt_minuten : vollbeschaeftigtWochenstunden * unterrichtsstundeMinuten = 1200 := by decide

/-- § 8 Abs 4: Die Unterrichtstätigkeit darf pro Tag sieben Unterrichtsstunden nicht überschreiten. -/
def tagesHoechstStunden : Nat := 7

/-- Ist das Tagesmaß eingehalten (§ 8 Abs 4)? Gemessen in ganzen Unterrichtsstunden pro Tag. `seit14September2020` sagt, ob der
    Unterrichtstag am oder nach dem 14. 9. 2020 liegt (sieben Stunden); davor waren es sechs (`LST40003180`). -/
def tagesmassEingehalten (seit14September2020 : Bool) (stunden : Nat) : Bool :=
  stunden ≤ if seit14September2020 then tagesHoechstStunden else 6

/-- Beispiel: Seit 14. 9. 2020 sind sieben Stunden am Tag zulässig, acht nicht; davor sechs, sieben nicht. -/
example : tagesmassEingehalten true 7 = true ∧ tagesmassEingehalten true 8 = false ∧
    tagesmassEingehalten false 6 = true ∧ tagesmassEingehalten false 7 = false := by decide

/-- § 8 Abs 7: Die Lehrverpflichtung eines Leiters: 18 Wochenstunden bis 150 Gesamtwochenstunden der Musikschule (ohne
    seinen eigenen Unterricht), 12 ab 151. Grenze: die Gesamtzahl wird in ganzen Wochenstunden gezählt (Annahme).
    Nicht modelliert: § 8a Abs 3 (`LST40026899`; „Abweichend von § 8 Abs. 7 kann das Ausmaß der Lehrverpflichtung einer gemeinsamen Leiterin/eines gemeinsamen
    Leiters auf insgesamt bis zu fünf Wochenstunden reduziert werden.“); die Funktion gilt nicht für die gemeinsame Leitung. -/
def leiterLehrverpflichtung (gesamtWochenstunden : Nat) : Nat :=
  if gesamtWochenstunden ≤ 150 then 18 else 12

/-- Beispiele an der Grenze: 150 Stunden ergeben 18, 151 Stunden ergeben 12. -/
example : leiterLehrverpflichtung 150 = 18 ∧ leiterLehrverpflichtung 151 = 12 := by decide

/-- Beispiel: Eine Musikschule mit 320 Gesamtwochenstunden verlangt 12 Stunden von der Leitung. -/
example : leiterLehrverpflichtung 320 = 12 := by decide

/-- § 8 Abs 1: Die gesamte entgeltliche Tätigkeit darf das Ausmaß von 1,5 Beschäftigungen nicht überschreiten.
    In Hundertsteln einer Beschäftigung: höchstens 150. -/
def hoechstens150Hundertstel (hundertstel : Nat) : Bool := hundertstel ≤ 150

/-- Beispiel: 150 Hundertstel sind zulässig, 151 nicht mehr. -/
example : hoechstens150Hundertstel 150 = true ∧ hoechstens150Hundertstel 151 = false := by decide

/-! ### Befristung (§ 4 Abs 3) -/

/-- Ein Vertragsverhältnis, wie es § 4 Abs 3 betrifft: befristet mit einer Dauer in Monaten oder unbefristet. -/
inductive Vertrag where
  | befristet (monate : Nat)
  | unbefristet
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung nach § 4 Abs 3. -/
inductive Befristungsergebnis where
  /-- Erstmalige Begründung, Befristung zwischen drei Monaten und einem Jahr. -/
  | rahmenEingehalten
  /-- Erstmalige Begründung, aber unbefristet oder außerhalb des Rahmens. -/
  | rahmenVerletzt
  /-- Die Ausnahme („kann … abgesehen werden“) greift: Das ist Ermessen, der Text legt keine Dauer fest. -/
  | ermessen
  /-- § 4 Abs 3 betrifft den Fall nicht (keine erstmalige Begründung). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Wird ein Dienstverhältnis als Vertragslehrer erstmals begründet, ist es mindestens auf drei Monate und
    höchstens auf ein Jahr zu befristen. War der Bewerber bereits als Vertragslehrer in einem unbefristeten Dienstverhältnis
    zu einem anderen Dienstgeber tätig, kann davon abgesehen werden. Fällt die Person nicht unter das Gesetz (§ 1, `Person`),
    sagt es dazu nichts (`nichtGeregelt`).
    Lesart: Ein Jahr sind zwölf Monate; Monate sind ganze Monate. Die Ausnahme betrifft nur „von dieser Befristung“: Sie
    erlaubt eine unbefristete Begründung (`ermessen`), keine Dauer außerhalb des Rahmens; für eine Dauer außerhalb des
    Rahmens trotz Ausnahme sagt der Text nichts (`nichtGeregelt`). -/
def befristungPruefen (p : Person) (erstmals vorherUnbefristetAnderswo : Bool) (v : Vertrag) : Befristungsergebnis :=
  if !geltungsbereichFestgestellt p || !erstmals then .nichtGeregelt
  else match v with
    | .befristet m =>
        if 3 ≤ m ∧ m ≤ 12 then .rahmenEingehalten
        else if vorherUnbefristetAnderswo then .nichtGeregelt
        else .rahmenVerletzt
    | .unbefristet => if vorherUnbefristetAnderswo then .ermessen else .rahmenVerletzt

/-- Eine Person, für die das Gesetz nach § 1 gilt (Muster für die Beispiele). -/
def musterPerson : Person := ⟨true, true, false⟩

/-- Beispiele an den Grenzen: drei Monate und zwölf Monate sind zulässig, zwei und dreizehn nicht. -/
example : befristungPruefen musterPerson true false (.befristet 3) = .rahmenEingehalten := by decide
example : befristungPruefen musterPerson true false (.befristet 12) = .rahmenEingehalten := by decide
example : befristungPruefen musterPerson true false (.befristet 2) = .rahmenVerletzt := by decide
example : befristungPruefen musterPerson true false (.befristet 13) = .rahmenVerletzt := by decide

/-- Beispiel: Ohne erstmalige Begründung sagt § 4 Abs 3 nichts, also `nichtGeregelt` und nicht „erlaubt“. -/
example : befristungPruefen musterPerson false false .unbefristet = .nichtGeregelt := by decide

/-- Beispiel: Die Ausnahme macht die Dauer nicht zum Maßstab; der Text legt keine Dauer fest. -/
example : befristungPruefen musterPerson true true .unbefristet = .ermessen := by decide

/-- Beispiel: Eine 2018 erstmals aufgenommene Person fällt nicht unter das Gesetz. -/
example : befristungPruefen ⟨true, false, false⟩ true false (.befristet 6) = .nichtGeregelt := by decide

end StMuLG
