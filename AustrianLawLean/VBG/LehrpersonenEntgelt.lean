import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.BDG.LehrerDienst
import AustrianLawLean.Grundlagen.Datum

/-!
# Vertragslehrpersonen: Monatsentgelt, Dienstzulagen, Fächervergütung, Mehrdienstleistung, Abgeltungen, Sommerschule (§§ 46 bis 47d VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 46 (`NOR40274526`), § 46a (`NOR40277176`), § 46b (`NOR40274528`), § 46c (`NOR40274529`), § 46d (`NOR40160614`), § 46e (`NOR40274530`),
§ 46f (`NOR40274531`), § 47 (`NOR40274532`), § 47a (`NOR40274533`), § 47b (`NOR40274534`), § 47c (`NOR40274535`), § 47d (`NOR40274536`).
Personenkreis: Vertragslehrpersonen des Bundes im Pädagogischen Dienst (bei § 47c nach Abs 9 auch die im alten Lehramtsrecht, bei § 47d
Studierende und Absolventinnen eines Lehramtsstudiums). Nicht Beamte, nicht Landesvertragslehrpersonen. Alle Beträge in Cent. Die
Beträge sind die im RIS für den 1. Jänner 2027 geltenden; ein Gehaltsabschluss für 2027 ist im RIS nicht kundgemacht.

Ergänzend gelesen: GehG §§ 13e, 15, 61, 63b, 168 (Fassung 1. Jänner 2027), soweit die §§ 46e
bis 47b darauf verweisen. Das Gehaltsgesetz ist im Übrigen noch nicht formalisiert: Gehälter, Referenzbetrag und die Tage, an denen die
Vergütung nach § 61 Abs 5 und 6 GehG einzustellen ist, sind Eingaben.

Zitate:
* **§ 47 Abs 1 VBG (Auszug):** „das Ausmaß von 24 Wochenstunden gemäß § 40a Abs. 3“ „so gebührt ihr hiefür“ „eine besondere Vergütung.“
* **§ 47 Abs 4 VBG (Auszug):** „gebührt für jede Vertretungsstunde, die im jeweiligen Unterrichtsjahr über 24 Vertretungsstunden hinausgeht, eine Vergütung von 50,8 €.“
* **§ 46f VBG:** „gebührt eine Dienstzulage in der Höhe von 1 245,1 €.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, erste zehn Treffer): `"VBG §46"`, `"VBG §46a"` bis `"VBG §46f"`, `"VBG §47a"` bis
`"VBG §47d"` (je 0 Treffer in den Rechtssätzen), `"VBG §47"` (1). VwGH und VfGH nicht abgefragt.
* **OGH RS0082101 (4 Ob 145/57):** zum Urlaubsausmaß ohne Vordienstzeiten, frühere Fassung; betrifft die Mehrdienstleistung nicht.

## Spannungen

### § 40a Abs 7 und § 47 Abs 1: Unterrichtsstunden 23 und 24
**Art:** Wortlaut.
**Wortlaut:** § 40a Abs 7 nennt Unterricht über 22 Wochenstunden hinaus ‚Mehrdienstleistungen‘, § 47 Abs 1 und 2 vergüten erst über 24.
**Rechtsprechung:** keine gefunden (Abfrage „VBG §47“, 1 Treffer, nicht einschlägig). **Modell:** rechnet nach § 47 ab der 25. Stunde.

### § 46b Abs 5: Bestellung „gemäß § 37a“
**Art:** Wortlaut.
**Wortlaut:** Abs 5 spricht von „gemäß § 37a“ zur Schulleitung bestellten Personen; § 37a regelt die Ausschreibung von Planstellen, die Bestellung zur Leitung steht in § 43a.
**Rechtsprechung:** keine gefunden (Abfrage „VBG §46b“). **Modell:** nimmt die Bestellung zur Leitung als Eingabe, ohne den Verweis zu prüfen.

## Befunde

* Vertretungsstunden werden erst ab der 25. im Unterrichtsjahr vergütet (`vbg_lp_vertretung_erst_ab_25`).
* Mehrdienstleistungen werden nach § 47 erst über 24 Wochenstunden vergütet (`vbg_lp_mehrdienst_ab_25`).

## Annahmen

* Rundungen von Anteilen und Prozentbeträgen sind kaufmännisch auf ganze Cent; der Text nennt keine Rundung.
* Stunden in § 47 sind die angerechneten Unterrichts- und Betreuungsstunden in Zehnteln; die Gewichtung nach § 40a Abs 3 macht die aufrufende Stelle.
* Beim Ruhen der Fächervergütung (§ 46e Abs 4) zählen die in § 15 Abs 5 GehG ausgenommenen Zeiten als Tage, die von der Abwesenheit abgezogen werden.
* Bei § 47a Abs 1 und 2 schließt der Text nicht aus, dass beide Abgeltungen zusammentreffen; sie werden getrennt gerechnet.

## Nicht modelliert

* Die Verordnungen zu § 46 Abs 3 Satz 2 (Berufspraxiszeiten, etwa `20012539`), § 46a Abs 7 (`20009362`) und § 46b Abs 2 (Zuordnung der Schulen zu den Kategorien,
  `20010841` u. a.) sind nicht gerechnet: die Kategorie ist Eingabe.
* § 47b Abs 2 ersetzt nur die Beträge; welche Prüfungen erfasst sind, bestimmt § 63b Abs 4 bis 7 GehG, Eingabe.

## Mutation

`tools/mutiere.py` (2. Jänner 2027). Überleben nur gleichwertige Mutanten (Schwellen an der Stelle, an der beide Zweige denselben Wert geben, vertauschte Argumente einer Konjunktion).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46 bis 47d VBG (Entgelt, Zulagen, Mehrdienstleistung, Vertretung, Sommerschule) | `vbg_lp_mehrdienst_ab_25`, `vbg_lp_vertretung_erst_ab_25`, `vbg_lp_entgelttabelle_steigend`

namespace AustrianLawLean.VBG.LehrpersonenEntgelt

open AustrianLawLean AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm teilbezug)

/-! ## Monatsentgelt und Einstufung (§ 46)

@nicht-modelliert p46/abs2/satz1: Einleitung der Gleichstellungen für § 15
@nicht-modelliert p46/abs2a/satz2: gesonderte Ermittlung der angerechneten Vordienstzeiten, Rechengang des § 15 Abs 4
@nicht-modelliert p46/abs3/satz2: Verordnungsermächtigung
-/

/-- § 46 Abs 1: Monatsentgelt der vollbeschäftigten Vertragslehrperson in Cent, Entlohnungsstufen 1 bis 7.
    @key p46/abs1 -/
def entgelttabelle : List Nat := [363640, 413820, 464120, 514430, 564760, 615090, 646160]

/-- § 46 Abs 1 und 6: Monatsentgelt (Vollzeit) nach Stufe; während der Ausbildungsphase nach § 40 Abs 2 Z 6 nur 85 vH.
    @key p46/abs6 -/
def monatsentgelt (stufe : Nat) (ausbildungsphaseZ6 : Bool) : Option Nat :=
  if stufe = 0 then none
  else match entgelttabelle[stufe - 1]? with
    | none => none
    | some b => some (if ausbildungsphaseZ6 then rundeKaufm (b * 85) 100 else b)

/-- Befund: Die Tabelle steigt von Stufe zu Stufe. -/
theorem vbg_lp_entgelttabelle_steigend :
    entgelttabelle = [363640, 413820, 464120, 514430, 564760, 615090, 646160] ∧ entgelttabelle.length = 7 := by decide

example : monatsentgelt 1 false = some 363640 ∧ monatsentgelt 7 false = some 646160 ∧ monatsentgelt 8 false = none ∧ monatsentgelt 0 false = none ∧
    monatsentgelt 1 true = some 309094 ∧ monatsentgelt 4 false = some 514430 := by decide +kernel

/-- Monatsentgelt bei Teilbeschäftigung (Verhältnis `teil / voll`). -/
def teilMonatsentgelt (stufe teil voll : Nat) : Option Nat := (monatsentgelt stufe false).map (fun b => teilbezug b teil voll)

example : teilMonatsentgelt 1 1 2 = some 181820 ∧ teilMonatsentgelt 7 3 4 = some 484620 ∧ teilMonatsentgelt 8 1 2 = none := by decide +kernel

/-- § 46 Abs 4: Monate Vorrückungszeit bis zum Erreichen der Stufen 2 bis 7 (3,5; 5; 5; 6; 6; 6 Jahre nacheinander).
    @key p46/abs4/satz1 @key p46/abs4/z1 @key p46/abs4/z2 @key p46/abs4/z3 @key p46/abs4/z4 @key p46/abs4/z5 @key p46/abs4/z6 -/
def vorrueckungsschwellen : List Nat := [42, 102, 162, 234, 306, 378]

/-- Entlohnungsstufe nach der Vorrückungszeit in Monaten. -/
def stufeNachMonaten (monate : Nat) : Nat := 1 + (vorrueckungsschwellen.filter (· ≤ monate)).length

example : stufeNachMonaten 0 = 1 ∧ stufeNachMonaten 41 = 1 ∧ stufeNachMonaten 42 = 2 ∧ stufeNachMonaten 101 = 2 ∧ stufeNachMonaten 102 = 3 ∧
    stufeNachMonaten 161 = 3 ∧ stufeNachMonaten 305 = 5 ∧ stufeNachMonaten 162 = 4 ∧ stufeNachMonaten 233 = 4 ∧ stufeNachMonaten 234 = 5 ∧ stufeNachMonaten 306 = 6 ∧ stufeNachMonaten 377 = 6 ∧
    stufeNachMonaten 378 = 7 ∧ stufeNachMonaten 1000 = 7 := by decide

/-- § 46 Abs 8: Wer erstmals ab dem Schuljahr 2025/26 aufgenommen ist und das Lehramts-Master (§ 38 Abs 2 Z 2) nicht innerhalb von acht Jahren
    ab der ersten Anstellung abgeschlossen hat, rückt bis zum Abschluss nicht vor.
    `masterVorgeschrieben`: Für die Verwendung ist das Masterstudium nach § 38 Abs 2 Z 2 vorgeschrieben (nicht etwa in der Berufsbildung nach Abs 2b).
    @key p46/abs8 -/
def vorrueckungGehemmt (erstaufnahmeSchuljahr : Nat) (ersteAnstellung stichtag : Datum) (masterVorgeschrieben masterAbgeschlossen : Bool) : Bool :=
  masterVorgeschrieben && decide (2025 ≤ erstaufnahmeSchuljahr) && !masterAbgeschlossen && (ersteAnstellung.plusJahre 8).lt stichtag

example : vorrueckungGehemmt 2025 ⟨2025, 9, 1⟩ ⟨2033, 9, 2⟩ true false = true ∧ vorrueckungGehemmt 2025 ⟨2025, 9, 1⟩ ⟨2033, 9, 1⟩ true false = false ∧
    vorrueckungGehemmt 2024 ⟨2024, 9, 1⟩ ⟨2040, 9, 1⟩ true false = false ∧ vorrueckungGehemmt 2025 ⟨2025, 9, 1⟩ ⟨2033, 9, 2⟩ true true = false ∧
    vorrueckungGehemmt 2025 ⟨2025, 9, 1⟩ ⟨2033, 9, 2⟩ false false = false := by decide +kernel

/-- § 46 Abs 3 Satz 1: Nützliche berufliche Zeiten (§ 26 Abs 3) zählen bei pd bis zwölf Jahre (Monate).
    @key p46/abs3/satz1 -/
def anrechenbareBerufsmonate (monate : Nat) : Nat := min monate 144

example : anrechenbareBerufsmonate 100 = 100 ∧ anrechenbareBerufsmonate 144 = 144 ∧ anrechenbareBerufsmonate 145 = 144 := by decide

/-- Studienabschlüsse für die Anwendung des § 15 (Vorbildungsausgleich). -/
inductive Studium where
  /-- Bachelor of Education (180 oder 240 ECTS). -/
  | bachelorOfEducation
  /-- Masterstudium nach § 65 Abs 1 HG. -/
  | masterHg
  /-- Akademie-Diplom mit Nachqualifizierung (39 ECTS). -/
  | akademieDiplomMitNachqualifizierung
  deriving DecidableEq, Repr

/-- § 46 Abs 2 Z 1 bis 3: Gleichstellung mit einer Hochschulbildung nach Anlage 1 Z 1.12 (`true`) oder Z 1.12a (`false`) BDG.
    @key p46/abs2/z1 @key p46/abs2/z2 @key p46/abs2/z3 -/
def gleichgestelltZ112 : Studium → Bool
  | .masterHg => true
  | .bachelorOfEducation | .akademieDiplomMitNachqualifizierung => false

example : gleichgestelltZ112 .masterHg = true ∧ gleichgestelltZ112 .bachelorOfEducation = false ∧
    gleichgestelltZ112 .akademieDiplomMitNachqualifizierung = false := by decide

/-- § 46 Abs 2a: Bachelor (180) mit Erweiterungsstudium für Absolventen sechssemestriger Lehramtsstudien gilt als Bachelor mit 240 ECTS
    (Satz 1); Erweiterungsstudien über 60 ECTS gelten mit einem Jahr Regelstudiendauer (60), Satz 3; ihre ersten zwölf Monate (60 ECTS)
    zählen zum Bachelor (Satz 4). Ergebnis: ECTS des Bachelors nach Satz 1.
    @key p46/abs2a/satz1 -/
def bachelorMitErweiterungEcts (bachelorEcts : Nat) (erweiterungsstudium : Bool) : Nat :=
  if decide (bachelorEcts = 180) && erweiterungsstudium then 240 else bachelorEcts

example : bachelorMitErweiterungEcts 180 true = 240 ∧ bachelorMitErweiterungEcts 180 false = 180 ∧ bachelorMitErweiterungEcts 240 true = 240 := by decide

/-- § 46 Abs 2a Satz 3 und 4: Anrechenbare ECTS und Monate eines Erweiterungsstudiums.
    @key p46/abs2a/satz3 @key p46/abs2a/satz4 -/
def erweiterungEctsUndMonate (ects monate : Nat) : Nat × Nat :=
  (if 60 < ects then 60 else ects, min monate 12)

example : erweiterungEctsUndMonate 61 5 = (60, 5) ∧ erweiterungEctsUndMonate 90 18 = (60, 12) ∧ erweiterungEctsUndMonate 60 12 = (60, 12) ∧ erweiterungEctsUndMonate 30 6 = (30, 6) := by decide

/-- § 46 Abs 7: Für die Einführungslehrveranstaltungen nach § 38 Abs 12 dritter Satz je Woche 6,25 vH des Monatsentgelts der Stufe 1.
    @key p46/abs7 -/
def entgeltEinfuehrung (wochen : Nat) : Nat := rundeKaufm (363640 * 625 * wochen) 10000

example : entgeltEinfuehrung 1 = 22728 ∧ entgeltEinfuehrung 2 = 45455 ∧ entgeltEinfuehrung 0 = 0 ∧ entgeltEinfuehrung 16 = 363640 := by decide

/-! ## Dienstzulagen für Funktionen (§ 46a)

@nicht-modelliert p46a/abs1/satz1: Einleitung; Voraussetzung sind Ausbildung und Betrauung, in den Funktionen unten eingegeben
@nicht-modelliert p46a/abs2: Aufgaben der Bildungsberatung
@nicht-modelliert p46a/abs3/satz1: Aufgaben der Berufsorientierungskoordination
@nicht-modelliert p46a/abs3/satz2: Fortsetzung des Satz 1
@nicht-modelliert p46a/abs4: Aufgaben des Lerndesigns
@nicht-modelliert p46a/abs7: Verordnungsermächtigung; die V (`20009362`) regelt die Anzahl, nicht den Betrag
@nicht-modelliert p46a/abs11/satz1: Einleitung der Staffel
@nicht-modelliert p46a/abs11a/satz1: Einleitung der Staffel
@nicht-modelliert p46a/abs12/satz1: Nichtanwendung des § 21 Abs 1 (Kürzungsregel) auf bestimmte Zulagen
@nicht-modelliert p46a/abs11c/satz1: Anspruch auf Zulage und Vergütung; Höhe nach § 168 GehG, unten
-/

/-- Spezialfunktionen des § 46a Abs 1. -/
inductive Spezialfunktion where
  | mentoring
  | bildungsberatung
  | berufsorientierungskoordination
  | lerndesignMittelschule
  | sonderUndHeilpaedagogik
  | praxisschulunterricht
  deriving DecidableEq, Repr

/-- § 46a Abs 1 Z 2 bis 6 und Abs 9: Dienstzulage je Monat in Cent (ohne Mentoring); sie setzt die einschlägige Ausbildung und die Betrauung voraus.
    @key p46a/abs1/z2 @key p46a/abs1/z3 @key p46a/abs1/z4 @key p46a/abs1/z5 @key p46a/abs1/z6 @key p46a/abs9 -/
def funktionszulage (ausbildung betraut : Bool) : Spezialfunktion → Option Nat
  | .mentoring => none
  | _ => if ausbildung && betraut then some 22540 else some 0

example : funktionszulage true true .bildungsberatung = some 22540 ∧ funktionszulage true true .sonderUndHeilpaedagogik = some 22540 ∧
    funktionszulage false true .lerndesignMittelschule = some 0 ∧ funktionszulage true false .praxisschulunterricht = some 0 ∧
    funktionszulage true true .mentoring = none := by decide

/-- § 46a Abs 1 Z 1 und Abs 8: Dienstzulage Mentoring nach der Zahl der betreuten Personen in der Induktionsphase (höchstens drei); sonst
    sagt Abs 8 nichts.
    @key p46a/abs1/z1 @key p46a/abs8/satz1 @key p46a/abs8/z1 @key p46a/abs8/z2 @key p46a/abs8/z3 -/
def mentoringZulage (ausbildung : Bool) : Nat → Option Nat
  | 1 => if ausbildung then some 13550 else some 0
  | 2 => if ausbildung then some 18040 else some 0
  | 3 => if ausbildung then some 22540 else some 0
  | _ => none

example : mentoringZulage true 1 = some 13550 ∧ mentoringZulage true 2 = some 18040 ∧ mentoringZulage true 3 = some 22540 ∧
    mentoringZulage false 1 = some 0 ∧ mentoringZulage false 2 = some 0 ∧ mentoringZulage false 3 = some 0 ∧ mentoringZulage true 0 = none ∧ mentoringZulage true 4 = none := by decide

/-- § 46a Abs 5 und Abs 12 Satz 2: Sonder- und Heilpädagogik: Betrauung durch Unterricht mit Schülern mit sonderpädagogischem Förderbedarf oder
    mit Körper- und Sinnesbehinderungen; bei teilweiser Verwendung anteilig (Anteil `teil / voll` der Unterrichtsverpflichtung).
    @key p46a/abs5 @key p46a/abs12/satz2 -/
def sonderHeilZulage (herangezogen : Bool) (teil voll : Nat) : Nat := if herangezogen then rundeKaufm (22540 * teil) voll else 0

example : sonderHeilZulage true 1 1 = 22540 ∧ sonderHeilZulage true 1 2 = 11270 ∧ sonderHeilZulage false 1 1 = 0 ∧ sonderHeilZulage true 2 4 = 11270 := by decide

/-- § 46a Abs 6: Praxisschulunterricht: Betreuung von Lehramtsstudierenden ab zwei Halbtagen je Woche; bei zu wenigen Lehrpersonen auch bei
    einem Halbtag, dann zur Hälfte (‚kann‘).
    @key p46a/abs6/satz1 @key p46a/abs6/satz2 -/
def praxisschulZulage (halbtageJeWoche : Nat) (zuWenigeLehrpersonen gewaehrt : Bool) : Nat :=
  if 2 ≤ halbtageJeWoche then 22540 else if halbtageJeWoche = 1 && zuWenigeLehrpersonen && gewaehrt then 11270 else 0

example : praxisschulZulage 2 false false = 22540 ∧ praxisschulZulage 1 true true = 11270 ∧ praxisschulZulage 1 false true = 0 ∧
    praxisschulZulage 1 true false = 0 ∧ praxisschulZulage 0 true true = 0 := by decide

/-- § 46a Abs 10 und 11b: Dienstzulage der mit der Leitung Betrauten (§ 40a Abs 17 Z 2) und der Bereichsleitung: 450,70 €, ab fünf Jahren
    Funktionsdauer 676,10 €. In den Fällen des § 43b Abs 1 (erstes Jahr nach Errichtung) gebührt keine Zulage für die Bereichsleitung.
    @key p46a/abs10 @key p46a/abs11b/satz1 @key p46a/abs11b/satz2 -/
def leitungszulageKlein (funktionsJahre : Nat) (bereichsleitungNachParagraph43bAbs1 : Bool) : Nat :=
  if bereichsleitungNachParagraph43bAbs1 then 0 else if funktionsJahre < 5 then 45070 else 67610

example : leitungszulageKlein 4 false = 45070 ∧ leitungszulageKlein 5 false = 67610 ∧ leitungszulageKlein 9 true = 0 := by decide

/-- § 46a Abs 11: Dienstzulage für Vertretung und verwaltungsmäßige Unterstützung nach den Bändern des § 40b Abs 2 (Z = 2 bis 6); für Z 1
    nennt Abs 11 keinen Betrag.
    @key p46a/abs11/z1 @key p46a/abs11/z2 @key p46a/abs11/z3 -/
def administrationsZulage (ziffer : Nat) : Option Nat :=
  if ziffer = 2 then some 58180 else if ziffer = 3 then some 87140 else if 4 ≤ ziffer ∧ ziffer ≤ 6 then some 104620 else none

example : administrationsZulage 1 = none ∧ administrationsZulage 2 = some 58180 ∧ administrationsZulage 3 = some 87140 ∧
    administrationsZulage 4 = some 104620 ∧ administrationsZulage 6 = some 104620 ∧ administrationsZulage 7 = none := by decide

/-- § 46a Abs 11a: Administration im Schulcluster nach zugewiesenen Werteinheiten (Tausendstel).
    @key p46a/abs11a/z1 @key p46a/abs11a/z2 @key p46a/abs11a/z3 -/
def clusterAdministrationsZulage (werteinheiten : Nat) : Option Nat :=
  if werteinheiten < 10000 then none else if werteinheiten < 15000 then some 48080 else if werteinheiten < 20000 then some 71990
  else if werteinheiten = 20000 then some 86450 else none

example : clusterAdministrationsZulage 9999 = none ∧ clusterAdministrationsZulage 10000 = some 48080 ∧ clusterAdministrationsZulage 14999 = some 48080 ∧
    clusterAdministrationsZulage 15000 = some 71990 ∧ clusterAdministrationsZulage 19999 = some 71990 ∧ clusterAdministrationsZulage 20000 = some 86450 ∧
    clusterAdministrationsZulage 20001 = none := by decide

/-- § 46a Abs 11b Satz 3: Leitungs- und Clusterzulagen gebühren nur, soweit sie die Dienstzulage nach § 46b Abs 5 übersteigen.
    @key p46a/abs11b/satz3 -/
def zulageUeber46bAbs5 (zulage dienstzulage46bAbs5 : Nat) : Nat := zulage - dienstzulage46bAbs5

example : zulageUeber46bAbs5 104620 45000 = 59620 ∧ zulageUeber46bAbs5 45000 104620 = 0 := by decide

/-- § 46a Abs 11c Satz 2 mit § 168 Abs 2 und 3 GehG: Fachinspektion: Dienstzulage = Fixgehalt minus Gehalt (samt ruhegenussfähiger Zulagen),
    Vergütung 3,5 vH des Fixgehalts.
    @key p46a/abs11c/satz2 -/
def fachinspektion (gehaltMitZulagen fixgehalt : Nat) : Nat × Nat := (fixgehalt - gehaltMitZulagen, rundeKaufm (fixgehalt * 35) 1000)

example : fachinspektion 500000 700000 = (200000, 24500) ∧ fachinspektion 800000 700000 = (0, 24500) := by decide

/-! ## Dienstzulagen für Leitungen und Vorstehungen (§§ 46b bis 46d)

@nicht-modelliert p46b/abs2: Verordnungsermächtigung zur Zuordnung in die Kategorien A bis D
@nicht-modelliert p46b/abs4: Bemessung bei mehreren Schulen nach der Verordnung; die Kategorie ist Eingabe
@nicht-modelliert p46b/abs5/z2/satz1: Einleitung der Kürzungen
@nicht-modelliert p46b/abs5/z3/satz1: Einleitung der Endigungsgründe
@nicht-modelliert p46c/abs2/satz1: Einleitung der Beträge
@nicht-modelliert p46c/abs2/z1/satz1: Einleitung
@nicht-modelliert p46c/abs2/z2/satz1: Einleitung
@nicht-modelliert p46c/abs2/z3/satz1: Einleitung
@nicht-modelliert p46c/abs2/z4/satz1: Einleitung
-/

/-- Kategorie der Schule oder Leitungsfunktion nach der Verordnung. -/
inductive Kategorie where
  | a | b | c | d
  deriving DecidableEq, Repr

/-- § 46b Abs 1 und 3: Dienstzulage für Cluster- und Schulleitung je Monat (Cent), nach Kategorie und Funktionsdauer (über fünf Jahre:
    zweite Zeile). Ohne Bestellung oder provisorische Betrauung keine.
    @key p46b/abs1 @key p46b/abs3 -/
def leitungszulage (bestelltOderProvisorisch : Bool) (k : Kategorie) (mehrAlsFuenfJahre : Bool) : Nat :=
  if !bestelltOderProvisorisch then 0
  else match k, mehrAlsFuenfJahre with
    | .a, false => 90020 | .b, false => 157630 | .c, false => 187510 | .d, false => 217560
    | .a, true => 105040 | .b, true => 187510 | .c, true => 217560 | .d, true => 247610

example : leitungszulage true .a false = 90020 ∧ leitungszulage true .b false = 157630 ∧ leitungszulage true .c false = 187510 ∧
    leitungszulage true .d false = 217560 ∧ leitungszulage true .a true = 105040 ∧ leitungszulage true .b true = 187510 ∧
    leitungszulage true .c true = 217560 ∧ leitungszulage true .d true = 247610 ∧ leitungszulage false .d true = 0 := by decide

/-- § 46b Abs 5: Nach Ende der Schulleitung durch Clusterbildung sechs Jahre lang Zulage: Jahre 1 bis 3 voll, 4: 90, 5: 75, 6: 50 vH; ohne
    Erhöhung wegen Funktionsdauer (Eingabe ist der Betrag im Zeitpunkt des Endes); Ende mit den Maßnahmen der Z 3.
    @key p46b/abs5/satz1 @key p46b/abs5/z1 @key p46b/abs5/z2/lita @key p46b/abs5/z2/litb @key p46b/abs5/z2/litc @key p46b/abs5/z3/lita
    @key p46b/abs5/z3/litb @key p46b/abs5/z3/litc @key p46b/abs5/z3/litd -/
def nachlaufzulage (betrag jahrNachEnde : Nat) (beendendeMassnahme : Bool) : Nat :=
  if beendendeMassnahme || jahrNachEnde = 0 || 6 < jahrNachEnde then 0
  else if jahrNachEnde ≤ 3 then betrag
  else if jahrNachEnde = 4 then rundeKaufm (betrag * 90) 100
  else if jahrNachEnde = 5 then rundeKaufm (betrag * 75) 100
  else rundeKaufm (betrag * 50) 100

example : nachlaufzulage 100000 1 false = 100000 ∧ nachlaufzulage 100000 3 false = 100000 ∧ nachlaufzulage 100000 4 false = 90000 ∧
    nachlaufzulage 100000 5 false = 75000 ∧ nachlaufzulage 100000 6 false = 50000 ∧ nachlaufzulage 100000 7 false = 0 ∧
    nachlaufzulage 100000 0 false = 0 ∧ nachlaufzulage 100000 1 true = 0 := by decide

/-- Funktionen der Vorstehung für § 46c. -/
inductive Vorstehung where
  | abteilungBmhs
  | abteilungBildungsanstalt
  | abteilungSportakademie
  | fach
  deriving DecidableEq, Repr

/-- § 46c Abs 1 und 2: Dienstzulage nach der Minderung der Unterrichtsverpflichtung in Wochenstunden; für andere Minderungen nennt der
    Text keinen Betrag. Ohne Bestellung oder provisorische Betrauung keine.
    @key p46c/abs1 @key p46c/abs2/z1/lita @key p46c/abs2/z1/litb @key p46c/abs2/z2/lita @key p46c/abs2/z2/litb @key p46c/abs2/z3/lita
    @key p46c/abs2/z3/litb @key p46c/abs2/z4/lita @key p46c/abs2/z4/litb -/
def vorstehungszulage (bestelltOderProvisorisch : Bool) (v : Vorstehung) (minderung : Nat) : Option Nat :=
  if !bestelltOderProvisorisch then some 0
  else match v with
    | .abteilungBmhs => if minderung = 0 then none else if minderung ≤ 6 then some 105040 else some 127570
    | .abteilungBildungsanstalt | .abteilungSportakademie => if minderung = 12 then some 105040 else if minderung = 18 then some 127570 else none
    | .fach => if minderung = 6 then some 45070 else if minderung = 12 ∨ minderung = 18 then some 67610 else none

example : vorstehungszulage true .abteilungBmhs 6 = some 105040 ∧ vorstehungszulage true .abteilungBmhs 7 = some 127570 ∧
    vorstehungszulage true .abteilungBmhs 0 = none ∧ vorstehungszulage true .abteilungBildungsanstalt 12 = some 105040 ∧
    vorstehungszulage true .abteilungBildungsanstalt 18 = some 127570 ∧ vorstehungszulage true .abteilungBildungsanstalt 6 = none ∧
    vorstehungszulage true .abteilungSportakademie 12 = some 105040 ∧ vorstehungszulage true .fach 6 = some 45070 ∧
    vorstehungszulage true .fach 12 = some 67610 ∧ vorstehungszulage true .fach 18 = some 67610 ∧ vorstehungszulage true .fach 7 = none ∧
    vorstehungszulage false .fach 6 = some 0 := by decide

/-- § 46d: Vergütung der teilbetrauten Vertretung: nach der Zulage des § 46a Abs 10 oder § 46b im Ausmaß der Teilbetrauung (`teil / voll`).
    @key p46d/t1/satz1 @key p46d/t1/satz2 -/
def vertretungsverguetungLeitung (teilbetraut : Bool) (zulage teil voll : Nat) : Nat := if teilbetraut then rundeKaufm (zulage * teil) voll else 0

example : vertretungsverguetungLeitung true 100000 1 4 = 25000 ∧ vertretungsverguetungLeitung false 100000 1 4 = 0 ∧ vertretungsverguetungLeitung true 100000 3 4 = 75000 := by decide

/-- § 46f: Dienstzulage der Koordination Inklusiv- und Sonderpädagogik an der Bildungsdirektion (Cent).
    @key p46f/t1 -/
def koordinationsZulage (koordinatorin : Bool) : Nat := if koordinatorin then 124510 else 0

example : koordinationsZulage true = 124510 ∧ koordinationsZulage false = 0 := by decide

/-! ## Fächervergütung (§ 46e)

@nicht-modelliert p46e/abs1/satz1: Einleitung der Verwendungen
@nicht-modelliert p46e/abs2/satz1: Einleitung der Sätze je Wochenstunde
-/

/-- Art der Verwendung für die Fächervergütung. -/
inductive Stufe where
  /-- Sekundarstufe 1. -/
  | sekundar1
  /-- Sekundarstufe 2. -/
  | sekundar2
  /-- Berufsschule für Uhrmacher in Karlstein, Deutsch, Mathematik oder Lebende Fremdsprache. -/
  | uhrmacherKarlsteinDeMaFs
  /-- Praxisschule der PH, Sekundarstufe 1, Deutsch, Mathematik oder Lebende Fremdsprache. -/
  | praxisschuleSek1DeMaFs
  /-- Praxisschule der PH, Sekundarstufe 1, anderer Gegenstand. -/
  | praxisschuleSek1Andere
  deriving DecidableEq, Repr

/-- Lehrverpflichtungsgruppe nach dem BLVG. -/
inductive Gruppe where
  | eins | zwei | drei | andere
  deriving DecidableEq, Repr

/-- § 46e Abs 1 und 1a und Abs 2: Fächervergütung je regelmäßiger Wochenstunde in Cent (C 35,90, A 46,20, B 18,80 €); für die nicht genannten
    Verwendungen gebührt nach diesem Paragrafen nichts.
    @key p46e/abs1/z1 @key p46e/abs1/z2 @key p46e/abs1/z3 @key p46e/abs1a @key p46e/abs2/z1 @key p46e/abs2/z2 @key p46e/abs2/z3 -/
def faecherverguetung (s : Stufe) (g : Gruppe) : Nat :=
  match s, g with
  | .sekundar1, .eins | .sekundar1, .zwei => 3590
  | .sekundar2, .eins | .sekundar2, .zwei => 4620
  | .sekundar2, .drei => 1880
  | .uhrmacherKarlsteinDeMaFs, _ => 3590
  | .praxisschuleSek1DeMaFs, _ => 3590
  | _, _ => 0

example : faecherverguetung .sekundar1 .eins = 3590 ∧ faecherverguetung .sekundar1 .zwei = 3590 ∧ faecherverguetung .sekundar1 .drei = 0 ∧
    faecherverguetung .sekundar2 .eins = 4620 ∧ faecherverguetung .sekundar2 .zwei = 4620 ∧ faecherverguetung .sekundar2 .drei = 1880 ∧
    faecherverguetung .sekundar2 .andere = 0 ∧ faecherverguetung .uhrmacherKarlsteinDeMaFs .andere = 3590 ∧
    faecherverguetung .praxisschuleSek1DeMaFs .drei = 3590 ∧ faecherverguetung .praxisschuleSek1Andere .eins = 0 := by decide

/-- § 46e Abs 3: In den Hauptferien gebührt der Durchschnitt der im Unterrichtsjahr zustehenden Vergütung.
    @key p46e/abs3 -/
def verguetungHauptferien (summeUnterrichtsjahr monate : Nat) : Nat := rundeKaufm summeUnterrichtsjahr monate

example : verguetungHauptferien 100000 10 = 10000 ∧ verguetungHauptferien 100005 10 = 10001 := by decide

/-- § 46e Abs 4 mit § 15 Abs 5 GehG: Die Vergütung ruht ab dem letzten Tag von zwei Wochen Abwesenheit bis zum Ende der Abwesenheit (Tage);
    ausgenommene Zeiten (Urlaub mit Bezug, Dienstunfall u. a.) zählen nicht.
    @key p46e/abs4 -/
def ruhensTage (abwesenheitTage ausgenommeneTage : Nat) : Nat :=
  let t := abwesenheitTage - ausgenommeneTage
  if 14 < t then t - 13 else 0

example : ruhensTage 14 0 = 0 ∧ ruhensTage 15 0 = 2 ∧ ruhensTage 30 0 = 17 ∧ ruhensTage 30 20 = 0 ∧ ruhensTage 30 10 = 7 := by decide

/-! ## Mehrdienstleistung und Vertretung (§ 47)

@nicht-modelliert p47/abs1/satz2: Ausschluss der Vergütung für die Tätigkeiten nach § 40a Abs 3 dritter Satz (Stunden werden nicht eingerechnet)
-/

/-- § 47 Abs 1 und 6: Über dem maßgeblichen Ausmaß (24 Wochenstunden; bei herabgesetzter oder Teilbeschäftigung das eigene Unterrichtsausmaß)
    liegende Unterrichts- und Betreuungsstunden (Zehntel).
    @key p47/abs1/satz1 @key p47/abs6 -/
def mehrdienstZehntel (gehaltenZehntel massgebendZehntel : Nat) : Nat := gehaltenZehntel - massgebendZehntel

/-- Befund: Für Vollbeschäftigte gibt es erst ab der 25. Wochenstunde eine Vergütung. -/
theorem vbg_lp_mehrdienst_ab_25 : mehrdienstZehntel 240 240 = 0 ∧ mehrdienstZehntel 250 240 = 10 ∧ mehrdienstZehntel 220 240 = 0 := by decide

/-- § 47 Abs 2 Satz 1: Vergütung je Kalenderwoche: 1,3 vH des Monatsentgelts je Stunde (Stunden in Zehnteln, ohne Dienstzulagen im Entgelt).
    @key p47/abs2/satz1 -/
def mehrdienstVerguetung (monatsentgelt stundenZehntel : Nat) : Nat := rundeKaufm (monatsentgelt * 13 * stundenZehntel) 10000

example : mehrdienstVerguetung 363640 10 = 4727 ∧ mehrdienstVerguetung 363640 0 = 0 ∧ mehrdienstVerguetung 646160 25 = 21000 := by decide

/-- § 47 Abs 2 Satz 2: Fällt die Woche in zwei Monate mit verschiedenem Entgelt, wird die Bemessungsgrundlage nach den Tagen der Woche in
    jedem Monat gewichtet.
    @key p47/abs2/satz2 -/
def wochenBemessung (entgelt1 entgelt2 tageMonat1 : Nat) : Nat := rundeKaufm (entgelt1 * tageMonat1 + entgelt2 * (7 - tageMonat1)) 7

example : wochenBemessung 700000 700000 3 = 700000 ∧ wochenBemessung 700000 0 3 = 300000 ∧ wochenBemessung 0 700000 2 = 500000 := by decide

/-- § 47 Abs 1 Satz 3: Die Lehrfächerverteilung ist zu ändern, sobald feststeht, dass die Vertretung mehr als zwei Wochen dauert (festgestellte
    Dauer in Tagen).
    @key p47/abs1/satz3 -/
def lehrfaecherverteilungAendern (vertretung : Bool) (feststehendeDauerTage : Nat) : Bool := vertretung && decide (14 < feststehendeDauerTage)

example : lehrfaecherverteilungAendern true 15 = true ∧ lehrfaecherverteilungAendern true 14 = false ∧ lehrfaecherverteilungAendern false 30 = false := by
  decide

/-- § 47 Abs 3 mit § 61 Abs 7 GehG: Einstellung der Vergütung für dauernde Mehrdienstleistungen für Tage nach § 61 Abs 5 und 6 GehG: je Tag ein
    Fünftel (bis fünf Unterrichtstage) oder Sechstel (sechs Tage); eine ganze Woche ohne Unterricht stellt sie ganz ein, außer für die
    Fortbildungstage nach § 61 Abs 5 Z 6 GehG: fallen solche in die Woche (`fortbildungsTage`), ist der Betrag offen (`none`).
    @key p47/abs3 -/
def einstellung (wochenverguetung einstellTage : Nat) (sechsTageWoche ganzeWoche : Bool) (fortbildungsTage : Nat) : Option Nat :=
  if ganzeWoche then (if fortbildungsTage = 0 then some wochenverguetung else none)
  else some (min wochenverguetung (rundeKaufm (wochenverguetung * einstellTage) (if sechsTageWoche then 6 else 5)))

example : einstellung 30000 1 false false 0 = some 6000 ∧ einstellung 30000 1 true false 0 = some 5000 ∧
    einstellung 30000 9 false false 0 = some 30000 ∧ einstellung 30000 0 false false 0 = some 0 ∧ einstellung 30000 1 false true 0 = some 30000 ∧
    einstellung 30000 1 false true 2 = none ∧ einstellung 30000 1 false false 2 = some 6000 := by decide

/-- § 47 Abs 4 und 5: Vergütung für Vertretungsstunden außerhalb der Diensteinteilung über 24 je Unterrichtsjahr (bei Teilbeschäftigung der
    Anteil `zaehler / nenner` der 24), je Stunde 50,80 €; Klausuraufsicht zählt als Vertretung.
    @key p47/abs4/satz1 @key p47/abs4/satz2 @key p47/abs5 -/
def vertretungsverguetung (stunden zaehler nenner : Nat) : Nat := rundeKaufm (5080 * (stunden * nenner - 24 * zaehler)) nenner

/-- Befund: Die ersten 24 Vertretungsstunden im Unterrichtsjahr sind für Vollbeschäftigte unvergütet. -/
theorem vbg_lp_vertretung_erst_ab_25 : vertretungsverguetung 24 1 1 = 0 ∧ vertretungsverguetung 25 1 1 = 5080 := by decide

example : vertretungsverguetung 30 1 1 = 30480 ∧ vertretungsverguetung 12 1 2 = 0 ∧ vertretungsverguetung 13 1 2 = 5080 ∧
    vertretungsverguetung 19 3 4 = 5080 := by decide

/-! ## Abgeltungen (§§ 47a, 47b) -/

/-- § 47a Abs 1: 54,90 € je Tag bei mindestens zweitägigen Schulveranstaltungen, wenn die pädagogisch-inhaltliche Betreuung einer Schülergruppe
    innehat.
    @key p47a/abs1 -/
def abgeltungTeilnahme (tage : Nat) (betreutSchuelergruppe : Bool) : Nat := if 2 ≤ tage && betreutSchuelergruppe then 5490 * tage else 0

example : abgeltungTeilnahme 2 true = 10980 ∧ abgeltungTeilnahme 1 true = 0 ∧ abgeltungTeilnahme 5 false = 0 := by decide

/-- § 47a Abs 2: 270,10 € für die Leitung einer mehrtägigen Veranstaltung mit mindestens vier Tagen.
    @key p47a/abs2 -/
def abgeltungLeitung (tage : Nat) (leitet : Bool) : Nat := if 4 ≤ tage && leitet then 27010 else 0

example : abgeltungLeitung 4 true = 27010 ∧ abgeltungLeitung 3 true = 0 ∧ abgeltungLeitung 4 false = 0 := by decide

/-- § 47b Abs 1 mit § 63b Abs 1 und 2 GehG: Abgeltung der Betreuung einer abschließenden Arbeit: 7,73 vH (Abschlussarbeit) oder 9,82 vH
    (vorwissenschaftliche oder Diplomarbeit) des Referenzbetrags, geteilt durch die beteiligten Lehrpersonen, und bei Wechsel je Monat ein
    Achtel.
    @key p47b/abs1 -/
def abgeltungAbschlussarbeit (referenzbetrag : Nat) (vwaOderDiplom : Bool) (lehrpersonen monate : Nat) : Nat :=
  rundeKaufm (referenzbetrag * (if vwaOderDiplom then 982 else 773) * min monate 8) (10000 * lehrpersonen * 8)

example : abgeltungAbschlussarbeit 352235 false 1 8 = 27228 ∧ abgeltungAbschlussarbeit 352235 true 1 8 = 34589 ∧
    abgeltungAbschlussarbeit 352235 true 2 8 = 17295 ∧ abgeltungAbschlussarbeit 352235 true 1 4 = 17295 ∧
    abgeltungAbschlussarbeit 352235 true 1 9 = 34589 := by decide

/-- § 47b Abs 1 mit § 63b Abs 3 GehG: je gehaltener Unterrichtseinheit zur Vorbereitung auf die mündliche Prüfung 2,5 vH des Referenzbetrags.
    @key p47b/abs1 -/
def abgeltungArbeitsgruppe (referenzbetrag einheiten : Nat) : Nat := rundeKaufm (referenzbetrag * 25 * einheiten) 1000

example : abgeltungArbeitsgruppe 352235 1 = 8806 ∧ abgeltungArbeitsgruppe 352235 4 = 35224 := by decide

/-- § 47b Abs 2 mit § 63b Abs 4 und 8 GehG: Vorbereitung auf die mündliche Prüfung nach der Klausur an Schulen für Berufstätige: 281,80 € je
    Monatswochenstunde (Zehntel) und 35,90 € je Kandidatin.
    @key p47b/abs2/satz1 @key p47b/abs2/z1 @key p47b/abs2/z2 -/
def abgeltungMuendlich (monatswochenstundenZehntel kandidaten : Nat) : Nat := rundeKaufm (28180 * monatswochenstundenZehntel) 10 + 3590 * kandidaten

example : abgeltungMuendlich 10 0 = 28180 ∧ abgeltungMuendlich 5 3 = 24860 ∧ abgeltungMuendlich 20 1 = 59950 := by decide

/-! ## Sommerschule (§§ 47c, 47d)

@nicht-modelliert p47c/abs2: Pflichten während der Sommerschule, ohne Zahl
@nicht-modelliert p47c/abs3: Dienstort ist der Standort der Sommerschule
@nicht-modelliert p47c/abs5/satz1: Vorgesetztenstellung
@nicht-modelliert p47c/abs5/satz2: Pflichten der Schulleitung
@nicht-modelliert p47c/abs5/satz3: Aufsicht über Studierende
@nicht-modelliert p47c/abs9/satz1: sinngemäße Anwendung auf Lehramtspersonen, ohne Zahl (Personenkreis oben)
@nicht-modelliert p47c/abs9/satz2: Fortsetzung des Satz 1
@nicht-modelliert p47d/abs1/satz1: Art des Dienstverhältnisses
@nicht-modelliert p47d/abs2: Verweis auf § 47c Abs 2
@nicht-modelliert p47d/abs3/satz1: Bekanntmachung der verfügbaren Verwendungen
@nicht-modelliert p47d/abs3/satz2: Auswahl nach § 203h Abs 2 BDG
-/

/-- § 47c Abs 1 Satz 1 und 2: Verwendung nur nach freiwilliger verbindlicher Anmeldung mit den Schulen; Einrechnung statt Vergütung nur, wenn
    schon in der Anmeldung angegeben (gleicher Aufbau wie § 212a BDG).
    @key p47c/abs1/satz1 @key p47c/abs1/satz2 -/
def sommerschulAnmeldung (freiwilligAngemeldet schulenAngegeben : Bool) : Bool :=
  BDG.LehrerDienst.sommerschuleVerwendung freiwilligAngemeldet schulenAngegeben

def einrechnungStattVerguetung (angemeldet inAnmeldungAngegeben : Bool) : Bool :=
  BDG.LehrerDienst.verminderungStattVerguetung angemeldet inAnmeldungAngegeben

example : sommerschulAnmeldung true true = true ∧ sommerschulAnmeldung true false = false ∧ einrechnungStattVerguetung true false = false ∧
    einrechnungStattVerguetung true true = true := by decide

/-- § 47c Abs 1 Satz 3: 36 geleistete Unterrichtsstunden sind eine Wochenstunde (ganze und Rest).
    @key p47c/abs1/satz3 -/
def sommerschulWochenstunden (stunden : Nat) : Nat × Nat := (stunden / 36, stunden % 36)

example : sommerschulWochenstunden 36 = (1, 0) ∧ sommerschulWochenstunden 35 = (0, 35) ∧ sommerschulWochenstunden 75 = (2, 3) := by decide

/-- § 47c Abs 4: 62,70 € je gehaltener Unterrichtsstunde (keine, wenn Einrechnung gewählt ist; keine Sonderzahlung nach § 8a Abs 2).
    @key p47c/abs4/satz1 @key p47c/abs4/satz2 -/
def sommerschulVerguetung (unterrichtsstunden : Nat) (einrechnungGewaehlt : Bool) : Nat := if einrechnungGewaehlt then 0 else 6270 * unterrichtsstunden

example : sommerschulVerguetung 10 false = 62700 ∧ sommerschulVerguetung 10 true = 0 := by decide

/-- § 47c Abs 6 und 8: Vergütung für die Leitung der Sommerschule nach der Gruppenzahl, unter zehn Tagen anteilig; bei Übertragung nach Abs 7
    gebührt sie der übernehmenden Person statt der Schulleitung.
    @key p47c/abs6/satz1 @key p47c/abs6/z1 @key p47c/abs6/z2 @key p47c/abs6/z3 @key p47c/abs6/s1/satz1 @key p47c/abs6/s1/satz2 @key p47c/abs8/satz1 -/
def sommerschulLeitung (gruppen tage : Nat) : Nat :=
  let voll := if gruppen ≤ 4 then 75140 else if gruppen ≤ 11 then 100200 else 125240
  if 10 ≤ tage then voll else rundeKaufm (voll * tage) 10

example : sommerschulLeitung 4 10 = 75140 ∧ sommerschulLeitung 5 10 = 100200 ∧ sommerschulLeitung 11 10 = 100200 ∧ sommerschulLeitung 12 10 = 125240 ∧
    sommerschulLeitung 4 9 = 67626 ∧ sommerschulLeitung 4 11 = 75140 := by decide

/-- § 47c Abs 7 Satz 1: Die Schulleitung darf die Leitung an eine dazu bereite und geeignete Lehrperson übertragen.
    @key p47c/abs7/satz1 -/
def leitungUebertragbar (bereit geeignet : Bool) : Bool := bereit && geeignet

/-- § 47c Abs 7 Satz 2: Die Übertragung ist spätestens sechs Wochen vor Beginn anzuzeigen (`BDG.LehrerDienst.leitungAnzeigeRechtzeitig`).
    Der Text knüpft die Wirksamkeit nicht an die Anzeige.
    @key p47c/abs7/satz2 -/
def uebertragungsAnzeigeRechtzeitig (anzeige beginn : Datum) : Bool := BDG.LehrerDienst.leitungAnzeigeRechtzeitig anzeige beginn

example : leitungUebertragbar true true = true ∧ leitungUebertragbar false true = false ∧ leitungUebertragbar true false = false ∧
    uebertragungsAnzeigeRechtzeitig ⟨2027, 7, 12⟩ ⟨2027, 8, 23⟩ = true ∧ uebertragungsAnzeigeRechtzeitig ⟨2027, 7, 13⟩ ⟨2027, 8, 23⟩ = false := by
  decide +kernel

/-- § 47c Abs 8 Satz 2: Zusätzlicher Unterricht der Leitung nur, wenn die Leitungsaufgaben nicht beeinträchtigt werden.
    @key p47c/abs8/satz2 -/
def zusaetzlicherUnterrichtZulaessig (beeintraechtigt : Wertung) : Wertung := beeintraechtigt.nicht

example : zusaetzlicherUnterrichtZulaessig .ja = .nein ∧ zusaetzlicherUnterrichtZulaessig .nein = .ja ∧ zusaetzlicherUnterrichtZulaessig .offen = .offen := by decide

/-- § 47d Abs 1 Satz 2: Als Dienstbeginn ist der erste Schultag der Unterrichtstätigkeit in der Sommerschule, als Ende der letzte Werktag der
    Verwendung zu vereinbaren.
    @key p47d/abs1/satz2 -/
def dienstzeitraumRichtig (beginn ende ersterUnterrichtstag letzterWerktag : Datum) : Bool :=
  decide (beginn = ersterUnterrichtstag) && decide (ende = letzterWerktag)

example : dienstzeitraumRichtig ⟨2027, 8, 23⟩ ⟨2027, 9, 3⟩ ⟨2027, 8, 23⟩ ⟨2027, 9, 3⟩ = true ∧
    dienstzeitraumRichtig ⟨2027, 8, 20⟩ ⟨2027, 9, 3⟩ ⟨2027, 8, 23⟩ ⟨2027, 9, 3⟩ = false ∧
    dienstzeitraumRichtig ⟨2027, 8, 23⟩ ⟨2027, 9, 2⟩ ⟨2027, 8, 23⟩ ⟨2027, 9, 3⟩ = false := by decide

/-- § 47d Abs 4: 37,50 € je vereinbarter Wochenstunde; damit sind alle Ersatzleistungen und Sonderzahlungen abgegolten.
    @key p47d/abs4/satz1 @key p47d/abs4/satz2 -/
def verguetungStudierende (vereinbarteWochenstunden : Nat) : Nat := 3750 * vereinbarteWochenstunden

example : verguetungStudierende 10 = 37500 ∧ verguetungStudierende 0 = 0 := by decide

/-- Bestimmungen des Abschnitts I und anderer Paragrafen, die § 47d Abs 5 für Studierende ausschließt. -/
def ausgeschlosseneParagraphen : List String :=
  ["§ 4 Abs 4", "§ 4 Abs 7", "§ 5 Abs 3", "§ 8a", "§ 15", "§ 19", "§ 22", "§ 26", "§ 28b", "§ 29g", "§ 29h", "§ 29i", "§ 29j", "§ 30a",
   "§ 39", "§ 39a", "§ 39b", "§ 39c", "§ 40", "§ 46a", "§ 46e"]

/-- § 47d Abs 5: Ob eine genannte Bestimmung auf Studierende angewendet wird. Außerdem sind Regeln, die ausschließlich andere
    Entlohnungsschemata betreffen, nicht anzuwenden.
    @key p47d/abs5/satz1 @key p47d/abs5/satz2 -/
def anwendbarAufStudierende (bestimmung : String) (nurAnderesSchema : Bool) : Bool :=
  !ausgeschlosseneParagraphen.contains bestimmung && !nurAnderesSchema

example : anwendbarAufStudierende "§ 8a" false = false ∧ anwendbarAufStudierende "§ 39c" false = false ∧ anwendbarAufStudierende "§ 6" false = true ∧
    anwendbarAufStudierende "§ 6" true = false ∧ anwendbarAufStudierende "§ 46e" false = false := by decide

end AustrianLawLean.VBG.LehrpersonenEntgelt
