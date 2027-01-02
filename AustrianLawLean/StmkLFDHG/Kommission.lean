import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz (20000108): Kommissionen, Beschluss, Strafmaß

Keine Rechtsauskunft. Siehe README.

Gesetz: Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz (Steiermark, Gesetzesnummer 20000108). Text aus dem RIS,
`state/topics/lehrer-diensthoheit-2/Stmk-20000108.txt`, Fassung in Kraft am 2. 1. 2027. Modelliert sind die Leistungsfeststellungskommission
(§ 3), die Disziplinarkommission (§ 4) und die gemeinsamen Regeln der Kommissionen (§ 6). Nicht das Steiermärkische Landeslehrer-
Diensthoheitsgesetz (20000110) und nicht das Dienstrechts-Ausführungsgesetz (20000194), die andere Regeln haben.

Fassung: § 3 (`LST40013501`), § 4 (`LST40013502`), § 6 (`LST40013503`), Gesetzesnummer `20000108`.

## Fassungen und Geltungsbeginn

Geltungsbeginn der gerechneten Fassung: 1. 1. 2014 (§ 3, § 4, § 6). Vor diesem Tag gibt `amStichtag` `offen` aus.

* § 3 Abs 6 und § 4 Abs 5 in der Fassung LGBl. Nr. 87/2013 (ab 1. 1. 2014; § 8 Abs 3), § 3 Abs 4 und § 4 Abs 3 und 4 ohne diesen Vermerk; die Vorfassungen (§ 3 bis 1989,
  § 4 bis 2013) ist nicht verglichen. Die Regeln der Beschlussfassung sind hier nur für die Fassung ab
  1. 1. 2014 gerechnet.
* § 6 Abs 1 (vier Jahre) und § 6 Abs 5a (Abberufung) in den Fassungen der Novellen 2010 und 2013; § 6 Abs 1 bis 2013 mit einer
  anderen Funktionsperiode ist nicht verglichen.
* Die Verweisungen auf das LLDG 1985 (§§ 70 bis 74 und §§ 77 ff) sind nicht gerechnet.

## Lesarten

* **„ist beschlußfähig, wenn“ (§ 3 Abs 4, § 4 Abs 3):** Gelesen als Definition: Sind die genannten Personen alle anwesend, ist die
  Kommission beschlussfähig (`ja`); fehlt eine, ist sie es nicht (`nein`).
* **Zuzählung beim Strafausmaß (§ 4 Abs 5 dritter Satz):** „einfache Mehrheit“ heißt mehr als die Hälfte der abgegebenen Stimmen.
  Die Stimmen werden für die strengste Strafe, dann für die nächstmildere zugezählt, bis eine Strafe mehr als die Hälfte hat.
  Die Liste enthält die Strafen ohne Entlassung; die Entlassung ist die strengste Strafe und hat eine eigene Regel
  (Einstimmigkeit). Haben höchstens die Hälfte für sie gestimmt, werden ihre Stimmen der strengsten Strafe der Liste zugezählt.
  Hat sie die Mehrheit, aber nicht alle Stimmen, ist das Ergebnis offen.
* **Wichtiger Grund (§ 6 Abs 5a):** Die Liste nennt, wann ein wichtiger Grund vorliegt. Die Abberufung selbst ist Ermessen
  („hat das Recht“); das Modell gibt nur den Grund an.
* **Funktionsperiode (§ 6 Abs 1):** Vier Jahre ab der Bestellung gelesen (`funktionsEndeStmk`); der Tag des Beginns ist Eingabe.

## Befunde

* **Zwei Gremien, zwei Regeln bei Stimmengleichheit.** Die Leistungsfeststellungskommission entscheidet bei Gleichstand mit der Stimme
  des Vorsitzes (§ 3 Abs 6); die Disziplinarkommission lehnt ab (§ 4 Abs 4). Die Funktionen heißen getrennt (`beschlussLf`, `beschlussDk`),
  damit die Regeln nicht vermischt werden.
* **Eine Gegenstimme schließt die Entlassung aus** (`entlassung_mit_gegenstimme_nein`). Ohne Gegenstimme folgt die Strafe erst
  aus dem Beschluss selbst.
* **Mehrheit ohne Einstimmigkeit für die Entlassung.** Ob deren Stimmen dann auf die nächstmildere Strafe übergehen, ist im
  Modell nicht entschieden (`offen`).

## Rechtsprechung

Abgefragt am 2. Jänner 2027: Suche nach dem Gesetzesnamen in den Entscheidungstexten des VwGH und der Landesverwaltungsgerichte
(beim VfGH nach ‚Landeslehrer-Diensthoheitsgesetz‘ mit ‚forstwirtschaftlich‘): keine Entscheidung gefunden. Nicht je Paragraph
abgefragt.

## Nicht modelliert

* § 1 (Geltungsbereich, Landesregierung als oberste Dienstbehörde), § 1a und § 1b (Bezugsverrechnung durch die Bildungsdirektion und
  Berechnung durch die Landesregierung), § 2 (Leistungsfeststellung: Bericht des Schulleiters oder der Dienststelle, Stellungnahme,
  Wechsel des Berichtsorgans, Vertretung), § 2 Abs 5 (Vertretung des Berichtsorgans).
* § 3 Abs 1 und 2 (Zusammensetzung: rechtskundiger Vorsitz, Schulaufsicht, drei Lehrervertreter, Vertretung), § 3 Abs 3 (Ausschluss
  bei eigenem Bericht, nur als Tatsache gerechnet: `mitwirkungLf`), § 3 Abs 6 geheime Abstimmung.
* § 4 Abs 1 bis 3 (Zuständigkeit, Zusammensetzung der Disziplinarkommission, zwei Lehrervertreter männlich und weiblich), § 4 Abs 5 erster
  bis dritter Satz (getrennte Abstimmung über Schuld und Strafausmaß, Mitstimmen des Schuldverneiners): Verfahrensregeln, keine Zahl.
* § 6 Abs 2 bis 4, 5 (Erlöschen: Tod, Verlust der Voraussetzungen, Disziplinarstrafe), Abs 6 und 7 (Nachbesetzung, Vertretung),
  Abs 3a (Weisungsfreiheit, Aufsicht).
* Die Dreimonats-Grenze des § 2 für Zuweisungen gehört zum Bericht des Dienststellenleiters und ist nicht gerechnet.
* § 7 (personenbezogene Bezeichnungen), § 8 (Inkrafttreten der Novellen).
* Verordnung 20000558 (Ausführung des Dienstrechts-Gesetzes, Punkte für Schulleitungen: eigenes Modul des Dienstrechts-Ausführungsgesetzes) und Verordnung 20000561 (Überleitung der Dienstbeurteilung): nicht gerechnet.

-/

-- Modultabelle: Steiermärkisches Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz: Kommissionen, Beschluss, Strafausmaß | `entlassung_mit_gegenstimme_nein`
namespace AustrianLawLean.StmkLFDHG.Kommission

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beschlussfähigkeit (§ 3 Abs 4 und § 4 Abs 3, Lesart Definition): Der Vorsitz oder Stellvertreter, die Person der Schulaufsicht
    und mindestens ein Lehrervertreter müssen anwesend sein. Sind alle da, ist die Kommission beschlussfähig (`ja`), sonst nicht (`nein`). -/
def beschlussfaehig (vorsitz schulaufsicht lehrervertreter : Bool) : Wertung :=
  if vorsitz && schulaufsicht && lehrervertreter then .ja else .nein

/-- Ausgewiesen: Ohne Lehrervertreter ist die Kommission nicht beschlussfähig. -/
example : beschlussfaehig true true false = .nein := by decide

/-- Ausgewiesen: Vorsitz, Schulaufsicht und ein Lehrervertreter reichen. -/
example : beschlussfaehig true true true = .ja := by decide

/-- Mitwirkung bei der Leistungsfeststellung (§ 3 Abs 3): Wer den Bericht erstellt hat, darf nicht mitwirken (`nein`). -/
def mitwirkungLf (berichtVerfasst : Bool) : Wertung :=
  if berichtVerfasst then .nein else .offen

/-- Ausgewiesen: Ein Mitglied, das den Bericht verfasst hat, wirkt nicht mit. -/
example : mitwirkungLf true = .nein := by decide

/-- Beschluss der Leistungsfeststellungskommission (§ 3 Abs 6): Einfache Stimmenmehrheit, Stimmenthaltung unzulässig, bei
    Stimmengleichheit entscheidet die Stimme des Vorsitzes. Ohne Beschlussfähigkeit kein Beschluss (`nein`). Stimmen, die nicht
    die Anwesenden ergeben, sind unmöglich (`offen`). -/
def beschlussLf (beschlussfaehig : Bool) (anwesend ja nein : Nat) (vorsitzStimmeJa : Bool) : Wertung :=
  if !beschlussfaehig || anwesend < 3 then .nein
  else if 5 < anwesend || ja + nein ≠ anwesend then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else if vorsitzStimmeJa then .ja
  else .nein

/-- Ausgewiesen: Bei Stimmengleichheit mit Ja des Vorsitzes beschließt die Leistungsfeststellungskommission. -/
example : beschlussLf true 4 2 2 true = .ja := by decide

/-- Ausgewiesen: Bei Stimmengleichheit mit Nein des Vorsitzes nicht. -/
example : beschlussLf true 4 2 2 false = .nein := by decide

/-- Beschluss der Disziplinarkommission (§ 4 Abs 4; nicht für die Strafe der Entlassung, dafür `entlassungStmk`): Einfache
    Stimmenmehrheit; bei Stimmengleichheit gilt der Antrag als abgelehnt.
    Ohne Beschlussfähigkeit kein Beschluss (`nein`), unvollständige Stimmzahl ist unmöglich (`offen`). -/
def beschlussDk (beschlussfaehig : Bool) (anwesend ja nein : Nat) : Wertung :=
  if !beschlussfaehig || anwesend < 3 then .nein
  else if 5 < anwesend || ja + nein ≠ anwesend then .offen
  else if nein < ja then .ja
  else .nein

/-- Ausgewiesen: Bei Stimmengleichheit ist der Antrag in der Disziplinarkommission abgelehnt. -/
example : beschlussDk true 4 2 2 = .nein := by decide

/-- Ausgewiesen: Der Unterschied zur Leistungsfeststellungskommission zeigt sich nur bei Stimmengleichheit mit Ja des Vorsitzes. -/
example : beschlussDk true 4 2 2 ≠ beschlussLf true 4 2 2 true := by decide

/-- Entlassung nur einstimmig (§ 4 Abs 5 letzter Satz): Eine Gegenstimme schließt die Entlassung aus (`nein`). Ohne Gegenstimme
    bleibt es bei `offen`: Einstimmigkeit ist nur eine notwendige Bedingung. -/
def entlassungStmk (gegenstimmen : Nat) : Wertung :=
  if 0 < gegenstimmen then .nein else .offen

/-- Ausgewiesen: Eine Gegenstimme verhindert die Entlassung. -/
example : entlassungStmk 1 = .nein := by decide

/-- Ausgewiesen: Die Entlassung ist nie ein sicheres Ja: Einstimmigkeit allein beschließt sie noch nicht. -/
theorem entlassung_nie_ja (n : Nat) : entlassungStmk n ≠ .ja := by
  unfold entlassungStmk
  split <;> intro h <;> cases h

/-- Eine Gegenstimme schließt die Entlassung immer aus (§ 4 Abs 5 vierter Satz). -/
theorem entlassung_mit_gegenstimme_nein (n : Nat) (h : 0 < n) : entlassungStmk n = .nein := by
  simp [entlassungStmk, h]

example : entlassungStmk 2 = .nein := entlassung_mit_gegenstimme_nein 2 (by decide)

/-- Zuzählung beim Strafausmaß (§ 4 Abs 5 dritter Satz): `stimmen` sind die Stimmen je Strafe, von der strengsten zur mildesten
    (ohne die Entlassung). Die Stimmen werden für die strengste Strafe, dann für die nächstmildere zugezählt, bis eine Strafe mehr
    als die Hälfte aller Stimmen hat. Ergebnis ist der Platz der Strafe in der Liste (0 ist die strengste); `none`, wenn keine Stimme
    abgegeben ist. Die Laufzahl `acc` ist die Summe der bisher zugezählten Stimmen. -/
def zuzaehlenAb (total : Nat) : List Nat → Nat → Nat → Option Nat
  | [], _, _ => none
  | s :: rest, i, acc =>
    if total < 2 * (acc + s) then some i
    else zuzaehlenAb total rest (i + 1) (acc + s)

/-- Strafausmaß nach Zuzählung (§ 4 Abs 5 dritter und vierter Satz), siehe `zuzaehlenAb`. `entlassungStimmen` sind die Stimmen
    für die Entlassung: Haben höchstens die Hälfte für sie gestimmt, werden sie der nächstmilderen Strafe zugezählt (Lesart); bei
    einer Mehrheit für die Entlassung (auch einstimmig) und bei mehr als fünf Stimmen gibt es hier kein Ergebnis (`none`). -/
def strafeZuzaehlung (entlassungStimmen : Nat) (stimmen : List Nat) : Option Nat :=
  let total := entlassungStimmen + stimmen.sum
  if 5 < total || total < 2 * entlassungStimmen then none else zuzaehlenAb total stimmen 0 entlassungStimmen

/-- Ausgewiesen: Drei Stimmen auf drei Strafen: erst die zweite Strafe hat mehr als die Hälfte (Platz 1). -/
example : strafeZuzaehlung 0 [1, 1, 1] = some 1 := by decide

/-- Ausgewiesen: Zwei von drei Stimmen für die strengste Strafe genügen auf Platz 0. -/
example : strafeZuzaehlung 0 [2, 0, 1] = some 0 := by decide

/-- Ausgewiesen: Ohne Stimme oder mit mehr als fünf Stimmen gibt es kein Ergebnis. -/
example : strafeZuzaehlung 0 [0, 0] = none ∧ strafeZuzaehlung 0 [10, 10] = none := by decide

/-- Ausgewiesen: Eine Entlassungsstimme ohne Mehrheit zählt bei der nächstmilderen Strafe mit (3 von 5 auf Platz 0). -/
example : strafeZuzaehlung 1 [2, 2] = some 0 := by decide

/-- Ausgewiesen: Eine Mehrheit für die Entlassung ohne Einstimmigkeit lässt das Ergebnis offen. -/
example : strafeZuzaehlung 3 [1, 1] = none := by decide

/-- Ausgewiesen: Eine gleiche Verteilung auf zwei Strafen (1 zu 1) ergibt erst bei der milderen die Mehrheit von über der Hälfte
    der Stimmen, also Platz 1. -/
example : strafeZuzaehlung 0 [1, 1] = some 1 := by decide

/-- Vier Jahre Funktionsdauer (§ 6 Abs 1). `bestellt` ist der Beginn der Funktionsperiode (Lesart: die Bestellung der Kommission);
    wer nachbestellt wird, ist nur für den Rest dieser Periode bestellt (§ 6 Abs 6). -/
def funktionsEndeStmk (bestellt : Datum) : Datum :=
  Datum.vortag (Datum.plusJahre bestellt 4)

/-- Ausgewiesen: Eine Bestellung am 1. September 2025 gilt bis 31. August 2029, dem letzten Tag (Lesart). -/
example : funktionsEndeStmk ⟨2025, 9, 1⟩ = ⟨2029, 8, 31⟩ := by decide

/-- Lehrervertreterin bzw. Lehrervertreter (§ 6 Abs 1 Buchstabe b, Abs 3): Nur wer ein definitiv gewordenes Dienstverhältnis hat
    und disziplinär unbescholten ist, kann bestellt werden. Fehlt eines (`nein`), sonst `offen`. -/
def lehrervertreterWaehlbar (definitiv unbescholten : Bool) : Wertung :=
  if definitiv && unbescholten then .offen else .nein

/-- Ausgewiesen: Ein nicht definitives Dienstverhältnis oder eine Disziplinarstrafe schließt aus. -/
example : lehrervertreterWaehlbar false true = .nein ∧ lehrervertreterWaehlbar true false = .nein ∧
    lehrervertreterWaehlbar true true = .offen := by decide

/-- Wichtiger Grund zur Abberufung (§ 6 Abs 5a): Liegt einer der Fälle vor, ist der Grund da (`ja`). `verstoss` ist die
    Wertung für ‚gröblich oder wiederholt gegen die Pflichten verstoßen oder unvereinbares Verhalten‘ (Buchstabe a), `gesundheit`
    und `verurteilt` sind die Buchstaben b und c. Sonst bleibt es bei der Wertung von Buchstabe a. -/
def wichtigerGrundStmk (verstoss : Wertung) (gesundheit verurteilt : Bool) : Wertung :=
  match verstoss with
  | .ja => .ja
  | _ => if gesundheit || verurteilt then .ja else verstoss

/-- Ausgewiesen: Eine rechtskräftige strafrechtliche Verurteilung ist ein wichtiger Grund, auch wenn der Verstoß offen ist. -/
example : wichtigerGrundStmk .offen false true = .ja := by decide

/-- Ausgewiesen: Ohne einen der Fälle bleibt der Grund bei der Wertung von Buchstabe a. -/
example : wichtigerGrundStmk .nein false false = .nein := by decide

/-- Ausgewiesen: Ist nur der Verstoß offen, bleibt der Grund offen. -/
example : wichtigerGrundStmk .offen false false = .offen := by decide

/-- Stichtag: Die Antwort gilt für die Fassung ab `geltungsbeginn`. Für einen früheren Tag sagt das Modell nichts, dort
    steht `offen`. Die übrigen Funktionen prüfen den Stichtag nicht; der Aufrufer legt ihre Antwort damit auf den Tag. -/
def amStichtag (geltungsbeginn stichtag : Datum) (w : Wertung) : Wertung :=
  if Datum.lt stichtag geltungsbeginn then .offen else w

/-- Ausgewiesen: Vor dem Geltungsbeginn 2014-01-01 bleibt es bei `offen`, auch wenn die Antwort `ja` wäre. -/
example : amStichtag ⟨2014,1,1⟩ ⟨2000,1,1⟩ .ja = .offen := by decide

/-- Ausgewiesen: Am Geltungsbeginn selbst gilt die Antwort. -/
example : amStichtag ⟨2014,1,1⟩ ⟨2014,1,1⟩ .nein = .nein := by decide

end AustrianLawLean.StmkLFDHG.Kommission
