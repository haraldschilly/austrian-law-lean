import AustrianLawLean.Grundlagen.Verweispruefung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Todeserklärung: Gerichtsbarkeit, Zuständigkeit, Ediktalfristen (§§ 12 bis 24 TEG)

Quelle: Todeserklärungsgesetz 1950, BGBl. Nr. 23/1951, Gesetzesnummer 10001905, RIS, Fassung vom 12. Dezember 2026,
CC BY 4.0. §§ 13 und 18 in der Fassung BGBl. I Nr. 112/2003 (seit 1. Jänner 2005), die übrigen zitierten
Bestimmungen unverändert seit 1951 (§ 12 seit 1. Mai 1983, § 27a seit 13. Dezember 2003).

* **§ 12 TEG** (`NOR12025201`): „Die inländische Gerichtsbarkeit zur Todeserklärung eines Verschollenen ist gegeben,
  wenn 1. er in dem letzten Zeitpunkt, in dem er nach den vorhandenen Nachrichten noch gelebt hat, österreichischer
  Staatsbürger gewesen ist oder 2. er Vermögen im Inland hat oder 3. die Tatsache seines Todes für ein im Inland zu
  beurteilendes Recht oder Rechtsverhältnis erheblich ist oder 4. der Antrag auf Todeserklärung vom Ehegatten des
  Verschollenen gestellt wird und dieser Ehegatte entweder österreichischer Staatsbürger ist oder seinen gewöhnlichen
  Aufenthalt im Inland hat und zur Zeit der Eheschließung mit dem Verschollenen österreichischer Staatsbürger gewesen
  ist.“
* **§ 13 TEG** (`NOR40046955`): „Zur Todeserklärung eines Verschollenen ist das Bezirksgericht zuständig, in dessen
  Sprengel der Verschollene seinen letzten gewöhnlichen Aufenthalt im Inland hatte, sonst das Bezirksgericht Innere
  Stadt Wien.“
* **§ 13 TEG, Fassung bis 31. 12. 2004** (historisch, `NOR12025202`): „(1) Zur Todeserklärung eines Verschollenen ist
  der Gerichtshof erster Instanz zuständig, in dessen Sprengel der Verschollene seinen letzten inländischen gewöhnlichen
  Aufenthalt gehabt hat, sonst das Landesgericht für Zivilrechtssachen Wien. (2) Die Verhandlung und Entscheidung
  obliegt einem Einzelrichter. […]“
* **§ 18 Abs 4 TEG** (`NOR40046956`): „Der Tag, an dem die Ediktalfrist endet, ist in dem Edikt anzugeben und so zu
  bestimmen, dass nach der Aufnahme des Edikts in die Ediktsdatei mindestens sechs Wochen und, wenn nicht besondere
  Gründe vorliegen, höchstens ein Jahr verstreichen muss; die Ediktalfrist kann von Amts wegen verlängert werden.“
  Abs 1 lit b: in das Edikt ist aufzunehmen „die Aufforderung an den Verschollenen, sich bis zum Ablauf der
  Ediktalfrist (Abs. 4) zu melden, widrigenfalls er für tot erklärt werden könne“.
* **§ 19 TEG** (`NOR12025208`): „(1) Nach Ablauf der in dem Edikte bestimmten Frist entscheidet das Gericht auf erneutes
  Ansuchen über das Begehren um Todeserklärung. (2) Wird die Todeserklärung ausgesprochen, so ist auch der Tag des
  vermuteten Todes anzugeben.“
* **§ 21 TEG** (`NOR12025210`): „(1) Wenn der Beweis des Todes eines Verschollenen nicht durch öffentliche Urkunden
  herzustellen ist, so kann bei dem in § 13 bezeichneten Gerichte der Beweis des Todes geführt und der Ausspruch erwirkt
  werden, daß dieser Beweis als hergestellt anzusehen ist. (2) Auf das Verfahren finden die Bestimmungen des § 13 Abs. 2
  und der §§ 14 bis 16 Anwendung. (3) Findet das Gericht das Ansuchen um Beweisführung des Todes zur Einleitung des
  weiteren Verfahrens geeignet, so hat es ein Edikt zu erlassen, auf welches die Bestimmungen des § 18 mit der Änderung
  Anwendung finden, daß die Ediktalfrist nach Ermessen des Gerichtes, jedoch nicht auf kürzere Zeit als drei Monate
  festzusetzen ist. […]“
* **§ 23 Abs 2 TEG** (`NOR12025212`): „Das Gericht (§ 13 Abs. 2) entscheidet über den Antrag unter Beobachtung der
  Vorschriften der §§ 14 und 15 durch Beschluß.“
* **§ 24 Abs 1 TEG** (`NOR12025213`): „Wenn der für tot Erklärte persönlich vor Gericht erscheint und die Aufhebung der
  Todeserklärung verlangt, so hat das Gericht, falls die Identität des Antragstellers mit dem für tot Erklärten
  unzweifelhaft feststeht, ohne weiteres Verfahren die Aufhebung der Todeserklärung auszusprechen.“
* **§ 27a TEG** (`NOR40046957`): „(1) Die §§ 13 und 18 in der Fassung des Bundesgesetzes BGBl. I Nr. 112/2003 treten mit
  1. Jänner 2005 in Kraft. (2) § 13 in der im Abs. 1 genannten Fassung ist auf Verfahren anzuwenden, bei denen der
  verfahrenseinleitende Antrag nach dem 31. Dezember 2004 eingebracht worden ist. […]“

## Rechtsprechung

Abgefragt (RIS, Justiz, 12. 12. 2026): `TEG §18`, `TEG §21` (Rechtssätze mit Text); zu § 12 und § 13 nur über die
Suche nach dem Wort „Todeserklärung“ (62 Treffer, Titel gesichtet).

* **OGH RS0077025** (2Nd505/81; `ECLI:AT:OGH0002:1981:RS0077025`): »Allein durch den Ablauf der im TEG festgelegten
  Verschollenheitsfristen wird noch kein "vollendeter Tatbestand" geschaffen, sondern erst dann, wenn sämtliche im TEG
  aufgestellten Voraussetzungen für die Todeserklärung, somit insbesondere auch jene nach den §§ 16 bis 19 TEG, erfüllt
  erscheinen.« Quelle dafür, dass Fristen (`TEG/Verschollenheit.lean`) und Verfahren getrennt sind.
* **OGH RS0007491** (5Ob97/58; `ECLI:AT:OGH0002:1958:RS0007491`): »Wird entgegen § 18 TEG das Edikt nicht in die
  amtliche Zeitung eingeschaltet, liegt keine Nichtigkeit, sondern nur ein Verfahrensmangel vor.« (Zur früheren Fassung
  des § 18 Abs 3; nicht modelliert.)
* **OGH RS0075785** (1Ob83/48; `ECLI:AT:OGH0002:1948:RS0075785`): »Ob der Beweis des Todes nach § 10 TEG erbracht ist,
  beurteilt der Richter ohne Bindung an Beweisregeln nach freier Überzeugung. Im Verfahren zur Beweisführung des Todes
  von Kriegsverschollenen kann vom Ediktalverfahren Umgang genommen werden.« (Zur Vorgängerbestimmung des § 21; Quelle,
  nicht modelliert.)
* **OGH RS0075787** (6Ob67/62; `ECLI:AT:OGH0002:1962:RS0075787`): »Der Einleitung eines Verfahrens zum Beweis des Todes
  nach § 21 TEG 1950 steht die Rechtskraft einer Todeserklärung nicht entgegen.« (Quelle; nicht modelliert.)

## Befunde

* **Die Beweisführung des Todes hat die längere Mindestfrist (`ediktalfrist21_strenger`, `ediktalfrist_vergleich`):**
  Für jeden Tag der Aufnahme in die Ediktsdatei (ab 2000) erfüllt jedes Ende, das die drei Monate des § 21 Abs 3 einhält,
  auch die sechs Wochen des § 18 Abs 4, aber nicht umgekehrt: Aufnahme 5. 1. 2026, Ende 16. 2. 2026 genügt § 18
  (Todeserklärung), nicht § 21 (Beweisführung, frühestens 5. 4. 2026). Beide Mindestfristen standen schon vor 2005
  nebeneinander; BGBl. I Nr. 112/2003 hat nur den Beginn der Frist des § 18 Abs 4 geändert (Aufnahme in die Ediktsdatei
  statt Einschaltung in die amtliche Zeitung, `NOR12025207`). Nach RS0075785 konnte bei Kriegsverschollenen vom
  Ediktalverfahren der Beweisführung ganz abgesehen werden (Altrecht, vgl. § 28; nicht modelliert).
* **Verweise auf einen § 13 Abs. 2, den es seit 2005 nicht mehr gibt (`verweis_13_abs2_teilweise_leer`):** § 21 Abs 2
  und § 23 Abs 2 verweisen auf „§ 13 Abs. 2“ (Einzelrichter). Der seit 1. 1. 2005 geltende § 13 hat keine Absätze. Nach
  § 27a Abs 2 gilt der neue § 13 für Verfahren mit Antrag nach dem 31. 12. 2004: Für sie geht der Verweis ins Leere
  (`Grundlagen.Befund.VerweisInsLeere`), für ältere Verfahren trifft er. Ob das ein Redaktionsversehen ist, bewertet das
  Modell nicht.
* **Ediktalfrist nach § 18 Abs 4 beidseitig (`ediktalfrist18_grenzen`):** Aufnahme 5. 1. 2026: Ende am 15. 2. 2026
  unzulässig, am 16. 2. 2026 zulässig; am 5. 1. 2027 zulässig, am 6. 1. 2027 nur mit besonderen Gründen (offen, solange
  diese Wertung offen ist). Fest fehlende sechs Wochen schlagen besondere Gründe (`sechs_wochen_fehlen_unzulaessig`).
* **§ 12 Z 4, zwei Lesarten der Klammerung (`z4_lesarten_verschieden`):** „entweder österreichischer Staatsbürger ist
  oder seinen gewöhnlichen Aufenthalt im Inland hat und zur Zeit der Eheschließung … österreichischer Staatsbürger
  gewesen ist“: Das Modell liest „A oder (B und C)“ (Lesart); bei „(A oder B) und C“ fiele ein Ehegatte heraus, der erst
  nach der Eheschließung eingebürgert wurde.

## Nicht modelliert

* §§ 14 bis 17 (Verfahren außer Streitsachen, amtliche Untersuchung, Beweissicherung, Kurator), § 18 Abs 1 bis 3
  (Inhalt und Bekanntmachung des Edikts) außer der Frist, § 19 (Entscheidung, Tag des vermuteten Todes), §§ 20, 22
  (Antrag der Staatsanwaltschaft), § 21 Abs 4 bis 7, §§ 23 und 25 (Aufhebung und Berichtigung) außer dem Verweis, § 24
  Abs 2 und 3, §§ 26 bis 29 (Übergangsrecht von 1883, 1918, 1939 und 1942/43).
* Die Verweise in § 25 (§§ 23 und 24 „sinngemäß“ für die Beweisführung des Todes, damit auch auf „§ 13 Abs. 2“) und in
  § 28 Abs 1 (auf die Einschaltung des Edikts „(§ 18 Abs. 3)“ in die Zeitung; seit 2005 Ediktsdatei) sind nicht
  geprüft.
* Wer den Antrag stellen darf: nach OGH 3Ob209/03m (`ECLI:AT:OGH0002:2003:0030OB00209.03M.1126.000`) »nur der, auf
  dessen Rechte und Pflichten der Tod des Verschollenen Einfluss übt«; das Modell setzt einen berechtigten Antrag voraus.
* Ob „besondere Gründe“ für eine Ediktalfrist über ein Jahr vorliegen und ob der Tod für ein im Inland zu beurteilendes
  Recht „erheblich“ ist: Wertungen (Eingabe). Die Verlängerung der Ediktalfrist von Amts wegen.
* Lesarten der Fristrechnung: sechs Wochen sind 42 Tage ab dem Tag der Aufnahme (`plusTage`), ein Jahr und drei Monate
  nach § 902 Abs 2 ABGB (analog, `plusJahre`, `plusMonate`); dass § 21 Abs 3 auch den Beginn „nach der Aufnahme des
  Edikts in die Ediktsdatei“ aus § 18 Abs 4 übernimmt und keine Höchstfrist kennt, ist Lesart.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TEG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Verweispruefung
open AustrianLawLean.Grundlagen.Befund

/-! ## § 12: inländische Gerichtsbarkeit -/

/-- Die Anknüpfungen des § 12 TEG. Z 1, 2 und 4 sind Tatsachen, Z 3 („erheblich“) ist eine Wertung. -/
structure Anknuepfung where
  /-- Z 1: österreichischer Staatsbürger im letzten Zeitpunkt, in dem er nach den Nachrichten noch gelebt hat. -/
  staatsbuergerZuletzt : Bool
  /-- Z 2: Vermögen im Inland. -/
  vermoegenImInland : Bool
  /-- Z 3: Die Tatsache seines Todes ist für ein im Inland zu beurteilendes Recht oder Rechtsverhältnis erheblich. -/
  erheblichImInland : Wertung := .offen
  /-- Z 4: Der Antrag wird vom Ehegatten gestellt. -/
  antragVomEhegatten : Bool
  /-- Z 4: Der Ehegatte ist österreichischer Staatsbürger. -/
  ehegatteStaatsbuerger : Bool
  /-- Z 4: Der Ehegatte hat seinen gewöhnlichen Aufenthalt im Inland. -/
  ehegatteAufenthaltInland : Bool
  /-- Z 4: Der Ehegatte war zur Zeit der Eheschließung österreichischer Staatsbürger. -/
  ehegatteStaatsbuergerBeiHeirat : Bool
  deriving DecidableEq, Repr

/-- § 12 Z 4 TEG, Lesart des Modells: „entweder A oder (B und C)“. -/
def z4 (a : Anknuepfung) : Bool :=
  a.antragVomEhegatten &&
    (a.ehegatteStaatsbuerger || (a.ehegatteAufenthaltInland && a.ehegatteStaatsbuergerBeiHeirat))

/-- § 12 Z 4 TEG, andere Klammerung zum Vergleich: „(A oder B) und C“. -/
def z4Andere (a : Anknuepfung) : Bool :=
  a.antragVomEhegatten &&
    ((a.ehegatteStaatsbuerger || a.ehegatteAufenthaltInland) && a.ehegatteStaatsbuergerBeiHeirat)

/-- § 12 TEG: Ist die inländische Gerichtsbarkeit gegeben (dreiwertig)? Eine der Ziffern genügt. -/
def gerichtsbarkeit (a : Anknuepfung) : Wertung :=
  Wertung.oder (Wertung.ofBool (a.staatsbuergerZuletzt || a.vermoegenImInland || z4 a)) a.erheblichImInland

/-- **Satz (§ 12, Monotonie und Exaktheit in Z 3):** Für feste Tatsachen `a` ist `gerichtsbarkeit` in der Wertung der
    Z 3 monoton und exakt (`Grundlagen.WertungSchnittstelle`). -/
theorem gerichtsbarkeit_monoton_exakt (a : Anknuepfung) :
    Monoton (fun w : Wertung => gerichtsbarkeit { a with erheblichImInland := w }) ∧
      Exakt (fun w : Wertung => gerichtsbarkeit { a with erheblichImInland := w }) :=
  ⟨fun _ _ h => Wertung.oder_mono (Wertung.verfeinert_refl _) h,
    Exakt.ofBool_oder (a.staatsbuergerZuletzt || a.vermoegenImInland || z4 a) exakt_wertung⟩

/-- Beispiel: ein Verschollener ohne Staatsbürgerschaft und Vermögen; Antrag der Ehefrau, die heute Staatsbürgerin ist,
    es bei der Heirat aber nicht war, und im Ausland lebt. -/
def eingebuergerteEhefrau : Anknuepfung :=
  { staatsbuergerZuletzt := false, vermoegenImInland := false, erheblichImInland := .nein,
    antragVomEhegatten := true, ehegatteStaatsbuerger := true, ehegatteAufenthaltInland := false,
    ehegatteStaatsbuergerBeiHeirat := false }

/-- **Satz (§ 12 Z 4, Lesarten verschieden; jeder Ausgang):** Bei der eingebürgerten Ehefrau ist die Gerichtsbarkeit
    nach der Lesart des Modells gegeben, nach der anderen Klammerung nicht. Ohne Antrag des Ehegatten und mit offener
    Z 3 ist sie offen, mit verneinter Z 3 nicht gegeben. -/
theorem z4_lesarten_verschieden :
    z4 eingebuergerteEhefrau = true ∧ z4Andere eingebuergerteEhefrau = false ∧
    gerichtsbarkeit eingebuergerteEhefrau = .ja ∧
    gerichtsbarkeit { eingebuergerteEhefrau with antragVomEhegatten := false, erheblichImInland := .offen } = .offen ∧
    gerichtsbarkeit { eingebuergerteEhefrau with antragVomEhegatten := false } = .nein := by
  decide

/-- Ein Antrag des Ehegatten mit den Ankern von Z 4 (Ergänzung des Reviews zu PR #906): Staatsbürger heute (`a`),
    gewöhnlicher Aufenthalt im Inland (`b`), Staatsbürger bei der Eheschließung (`c`). -/
def antragEhegatte (a b c : Bool) : Anknuepfung :=
  { staatsbuergerZuletzt := false, vermoegenImInland := false, erheblichImInland := .nein,
    antragVomEhegatten := true, ehegatteStaatsbuerger := a, ehegatteAufenthaltInland := b,
    ehegatteStaatsbuergerBeiHeirat := c }

/-- **Satz (§ 12 Z 4, beide Klammerungen, alle acht Belegungen):** „A oder (B und C)“ (Lesart des Modells) gegen
    „(A oder B) und C“. Sie gehen genau bei Staatsbürgern heute auseinander, die es bei der Heirat nicht waren oder bei
    Aufenthalt im Inland und Staatsbürgerschaft nur heute. Ohne Staatsbürgerschaft heute, aber mit Aufenthalt im Inland
    und Staatsbürgerschaft bei der Heirat sind beide wahr; mit nur einem der beiden (B oder C) ist keine wahr. -/
theorem z4_alle_belegungen :
    z4 (antragEhegatte true true true) = true ∧ z4Andere (antragEhegatte true true true) = true ∧
    z4 (antragEhegatte true false true) = true ∧ z4Andere (antragEhegatte true false true) = true ∧
    z4 (antragEhegatte true true false) = true ∧ z4Andere (antragEhegatte true true false) = false ∧
    z4 (antragEhegatte true false false) = true ∧ z4Andere (antragEhegatte true false false) = false ∧
    z4 (antragEhegatte false true true) = true ∧ z4Andere (antragEhegatte false true true) = true ∧
    z4 (antragEhegatte false true false) = false ∧ z4Andere (antragEhegatte false true false) = false ∧
    z4 (antragEhegatte false false true) = false ∧ z4Andere (antragEhegatte false false true) = false ∧
    z4 (antragEhegatte false false false) = false ∧ z4Andere (antragEhegatte false false false) = false := by
  decide

/-! ## § 13 und § 27a: Zuständigkeit -/

/-- Das zuständige Gericht. -/
inductive Gericht where
  /-- § 13 (seit 2005): das Bezirksgericht des letzten gewöhnlichen Aufenthalts im Inland (Sprengel als Name). -/
  | bezirksgericht (sprengel : String)
  /-- § 13 (seit 2005): sonst das Bezirksgericht Innere Stadt Wien. -/
  | bezirksgerichtInnereStadtWien
  /-- § 13 Abs 1 (bis 2004): der Gerichtshof erster Instanz des letzten inländischen gewöhnlichen Aufenthalts. -/
  | gerichtshofErsterInstanz (sprengel : String)
  /-- § 13 Abs 1 (bis 2004): sonst das Landesgericht für Zivilrechtssachen Wien. -/
  | landesgerichtZrsWien
  deriving DecidableEq, Repr

/-- Stichtag des § 27a Abs 2 TEG: Anträge nach dem 31. 12. 2004, also ab 1. 1. 2005. -/
def stichtag2005 : Datum := ⟨2005, 1, 1⟩

/-- § 13 TEG mit § 27a Abs 2: zuständiges Gericht nach dem Tag des verfahrenseinleitenden Antrags und dem Sprengel des
    letzten gewöhnlichen Aufenthalts im Inland (`none`: keiner im Inland). -/
def zustaendig (antrag : Datum) (sprengel : Option String) : Gericht :=
  if lt antrag stichtag2005 then
    match sprengel with
    | some s => .gerichtshofErsterInstanz s
    | none => .landesgerichtZrsWien
  else
    match sprengel with
    | some s => .bezirksgericht s
    | none => .bezirksgerichtInnereStadtWien

/-- **Satz (§ 27a Abs 2, Grenze):** Antrag am 31. 12. 2004: alte Fassung; am 1. 1. 2005: neue Fassung. Ohne inländischen
    Aufenthalt: Bezirksgericht Innere Stadt Wien. -/
theorem zustaendig_grenze :
    zustaendig ⟨2004, 12, 31⟩ (some "Innsbruck") = .gerichtshofErsterInstanz "Innsbruck" ∧
    zustaendig ⟨2005, 1, 1⟩ (some "Innsbruck") = .bezirksgericht "Innsbruck" ∧
    zustaendig ⟨2026, 3, 1⟩ none = .bezirksgerichtInnereStadtWien ∧
    zustaendig ⟨2004, 6, 1⟩ none = .landesgerichtZrsWien := by
  decide

/-- Bestand des § 13 TEG nach dem Tag des verfahrenseinleitenden Antrags (§ 27a Abs 2): vor dem 1. 1. 2005 „§ 13 Abs 1“
    (Index 1) und „§ 13 Abs 2“ (Index 2), danach nur der eine Absatz ohne Nummer (Index 0). Bei § 23 (Aufhebung einer
    Todeserklärung) nimmt das Modell den Aufhebungsantrag als verfahrenseinleitenden Antrag (Lesart); ob bei der
    Aufhebung einer vor 2005 ausgesprochenen Todeserklärung der ursprüngliche Antrag zählt, ist offen. -/
def tegBestandAm (antrag : Datum) : Bestand :=
  fun gesetz =>
    if gesetz == "TEG" then
      some fun idx =>
        if lt antrag stichtag2005 then
          match idx with
          | 1 => some "§ 13 Abs 1"
          | 2 => some "§ 13 Abs 2"
          | _ => none
        else
          match idx with
          | 0 => some "§ 13"
          | _ => none
    else
      none

/-- Der Verweis in § 21 Abs 2 TEG auf „§ 13 Abs. 2“. -/
def verweis21Abs2 : Verweis :=
  { quelle := "TEG § 21 Abs 2", zielGesetz := "TEG", zielStelle := "§ 13 Abs 2", index := 2 }

/-- Der Verweis in § 23 Abs 2 TEG auf „§ 13 Abs. 2“. -/
def verweis23Abs2 : Verweis :=
  { quelle := "TEG § 23 Abs 2", zielGesetz := "TEG", zielStelle := "§ 13 Abs 2", index := 2 }

/-- **Satz (§ 13 Abs 2 teilweise leer):** Für einen Antrag vom 31. 12. 2004 treffen beide Verweise, für einen Antrag vom
    1. 1. 2005 gehen beide ins Leere; über die Antragstage hinweg sind sie teilweise leer
    (`Grundlagen.Befund.TeilweiseLeer`). -/
theorem verweis_13_abs2_teilweise_leer :
    nichtTreffende (tegBestandAm ⟨2004, 12, 31⟩) [verweis21Abs2, verweis23Abs2] = [] ∧
    nichtTreffende (tegBestandAm ⟨2005, 1, 1⟩) [verweis21Abs2, verweis23Abs2] = [verweis21Abs2, verweis23Abs2] ∧
    VerweisInsLeere (stelleBestehtAmStichtag tegBestandAm) ⟨2026, 3, 1⟩ verweis21Abs2 ∧
    TeilweiseLeer (stelleBestehtAmStichtag tegBestandAm) verweis21Abs2 ∧
    TeilweiseLeer (stelleBestehtAmStichtag tegBestandAm) verweis23Abs2 := by
  refine ⟨by decide, by decide, ?_, ?_, ?_⟩
  · exact (stelleFehlt_gdw_verweisInsLeere tegBestandAm ⟨2026, 3, 1⟩ verweis21Abs2).mp (by decide)
  · exact verweis_teilweise_leer tegBestandAm ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ verweis21Abs2 (by decide) (by decide)
  · exact verweis_teilweise_leer tegBestandAm ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ verweis23Abs2 (by decide) (by decide)

/-- Der Verweis auf „§ 13 Abs 1“ der Fassung bis 2004 (Ergänzung des Reviews zu PR #906; es gibt ihn in dieser Form nicht,
    er prüft nur die Tabelle `tegBestandAm`). -/
def verweis13Abs1 : Verweis :=
  { quelle := "TEG § 13", zielGesetz := "TEG", zielStelle := "§ 13 Abs 1", index := 1 }

/-- Der Verweis auf „§ 13“ der Fassung ab 2005 (ohne Absatz; nur zur Prüfung der Tabelle `tegBestandAm`). -/
def verweis13 : Verweis :=
  { quelle := "TEG § 13", zielGesetz := "TEG", zielStelle := "§ 13", index := 0 }

/-- **Satz (Bestand von § 13 vor und nach dem Stichtag; Ergänzung des Reviews zu PR #906):** Ein Verweis auf „§ 13 Abs 1“
    trifft bei einem Antrag vom 31. 12. 2004 und geht ab dem 1. 1. 2005 ins Leere; ein Verweis auf „§ 13“ ohne Absatz
    umgekehrt. -/
theorem bestand_13_beidseitig :
    nichtTreffende (tegBestandAm ⟨2004, 12, 31⟩) [verweis13Abs1] = [] ∧
    nichtTreffende (tegBestandAm ⟨2005, 1, 1⟩) [verweis13Abs1] = [verweis13Abs1] ∧
    nichtTreffende (tegBestandAm ⟨2004, 12, 31⟩) [verweis13] = [verweis13] ∧
    nichtTreffende (tegBestandAm ⟨2005, 1, 1⟩) [verweis13] = [] := by
  decide

/-! ## § 18 Abs 4 und § 21 Abs 3: Ediktalfristen -/

/-- § 18 Abs 4 TEG: Nach der Aufnahme des Edikts in die Ediktsdatei verstreichen bis zum Ende der Ediktalfrist
    „mindestens sechs Wochen“: Das Ende liegt nicht vor dem Tag sechs Wochen (42 Tage) nach der Aufnahme. -/
def mindestensSechsWochen (aufnahme ende : Datum) : Bool := le (plusTage aufnahme 42) ende

/-- § 18 Abs 4 TEG: „höchstens ein Jahr“: Das Ende liegt nicht nach dem Tag ein Jahr nach der Aufnahme. -/
def hoechstensEinJahr (aufnahme ende : Datum) : Bool := le ende (plusJahre aufnahme 1)

/-- § 18 Abs 4 TEG: Ist das Ende der Ediktalfrist zulässig bestimmt (dreiwertig)? Mindestens sechs Wochen (fest), und
    höchstens ein Jahr, „wenn nicht besondere Gründe vorliegen“ (Wertung `besondereGruende`). -/
def ediktalfrist18 (aufnahme ende : Datum) (besondereGruende : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (mindestensSechsWochen aufnahme ende))
    (Wertung.oder (Wertung.ofBool (hoechstensEinJahr aufnahme ende)) besondereGruende)

/-- § 21 Abs 3 TEG: Bei der Beweisführung des Todes ist die Ediktalfrist „nicht auf kürzere Zeit als drei Monate“
    festzusetzen (sonst Ermessen; Beginn wie § 18 Abs 4, Lesart). -/
def ediktalfrist21 (aufnahme ende : Datum) : Bool := le (plusMonate aufnahme 3) ende

/-- **Satz (§ 18 Abs 4, Monotonie und Exaktheit):** in der Wertung „besondere Gründe“ (`Grundlagen.WertungSchnittstelle`). -/
theorem ediktalfrist18_monoton_exakt (aufnahme ende : Datum) :
    Monoton (ediktalfrist18 aufnahme ende) ∧ Exakt (ediktalfrist18 aufnahme ende) :=
  ⟨fun _ _ h => Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono (Wertung.verfeinert_refl _) h),
    Exakt.ofBool_und _ (Exakt.ofBool_oder _ exakt_wertung)⟩

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (feststehend schlägt offen):** Fehlen die sechs Wochen, ist die Ediktalfrist unzulässig, auch mit besonderen
    Gründen. -/
theorem sechs_wochen_fehlen_unzulaessig (aufnahme ende : Datum) (w : Wertung)
    (h : mindestensSechsWochen aufnahme ende = false) : ediktalfrist18 aufnahme ende w = .nein := by
  simp only [ediktalfrist18, h]
  cases hoechstensEinJahr aufnahme ende <;> cases w <;> rfl

/-- **Satz (§ 18 Abs 4, Grenzen beidseitig):** Aufnahme am Montag, 5. 1. 2026: Ende am 15. 2. 2026 unzulässig, am
    16. 2. 2026 zulässig; am 5. 1. 2027 zulässig, am 6. 1. 2027 nur mit besonderen Gründen (offen bei offener Wertung,
    unzulässig ohne). -/
theorem ediktalfrist18_grenzen :
    ediktalfrist18 ⟨2026, 1, 5⟩ ⟨2026, 2, 15⟩ .offen = .nein ∧
    ediktalfrist18 ⟨2026, 1, 5⟩ ⟨2026, 2, 16⟩ .offen = .ja ∧
    ediktalfrist18 ⟨2026, 1, 5⟩ ⟨2027, 1, 5⟩ .offen = .ja ∧
    ediktalfrist18 ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ .offen = .offen ∧
    ediktalfrist18 ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ .nein = .nein ∧
    ediktalfrist18 ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ .ja = .ja := by
  decide

/-- **Satz (§ 21 Abs 3, Grenze):** Aufnahme 5. 1. 2026: Ende am 4. 4. 2026 zu kurz, am 5. 4. 2026 zulässig. -/
theorem ediktalfrist21_grenzen :
    ediktalfrist21 ⟨2026, 1, 5⟩ ⟨2026, 4, 4⟩ = false ∧ ediktalfrist21 ⟨2026, 1, 5⟩ ⟨2026, 4, 5⟩ = true := by
  decide

/-- **Satz (die Beweisführung hat die längere Mindestfrist):** Für jeden gültigen Aufnahmetag ab 2000 liegt das Ende
    der sechs Wochen des § 18 Abs 4 vor dem Ende der drei Monate des § 21 Abs 3 (drei Monate sind mindestens 89 Tage).
    Darum erfüllt jedes Ende, das § 21 Abs 3 einhält, auch die Mindestfrist des § 18 Abs 4. -/
theorem ediktalfrist21_strenger (aufnahme ende : Datum) (ha : aufnahme.gueltig = true) (h2000 : 2000 ≤ aufnahme.jahr) :
    lt (plusTage aufnahme 42) (plusMonate aufnahme 3) = true ∧
    (ediktalfrist21 aufnahme ende = true → mindestensSechsWochen aufnahme ende = true) := by
  have hm := (monate_laenge aufnahme 3 ha h2000).1
  have hu : monateUntergrenze 3 = 89 := by decide
  have hk := plusMonate_klemmt aufnahme 3 ha
  have hj : 2000 ≤ (plusMonate aufnahme 3).jahr := by
    simp only [plusMonate]
    omega
  have hlt : lt (plusTage aufnahme 42) (plusMonate aufnahme 3) = true := by
    apply lt_of_toTag_lt _ _ (plusTage_gueltig aufnahme 42) hk.1 hj
    rw [toTag_plusTage]
    omega
  refine ⟨hlt, fun h => ?_⟩
  simp only [ediktalfrist21, mindestensSechsWochen] at h ⊢
  simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hlt h ⊢
  omega

/-- **Beispiel (Vergleich):** Aufnahme 5. 1. 2026, Ende 16. 2. 2026: genügt der Mindestfrist des § 18 Abs 4
    (Todeserklärung), nicht der des § 21 Abs 3 (Beweisführung des Todes). -/
theorem ediktalfrist_vergleich :
    mindestensSechsWochen ⟨2026, 1, 5⟩ ⟨2026, 2, 16⟩ = true ∧ ediktalfrist21 ⟨2026, 1, 5⟩ ⟨2026, 2, 16⟩ = false := by
  decide

/-! ## § 24 Abs 1: Aufhebung ohne weiteres Verfahren -/

/-- § 24 Abs 1 TEG: Erscheint der für tot Erklärte persönlich vor Gericht und verlangt die Aufhebung, ist sie „ohne
    weiteres Verfahren“ auszusprechen, falls die Identität „unzweifelhaft feststeht“ (Wertung). `nein` heißt: nicht ohne
    weiteres Verfahren (dann § 23). -/
def aufhebungOhneVerfahren (erscheintPersoenlich : Bool) (identitaetUnzweifelhaft : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool erscheintPersoenlich) identitaetUnzweifelhaft

/-- **Beispiel (jeder Ausgang):** persönlich erschienen und Identität unzweifelhaft: ja; Identität offen: offen; nicht
    persönlich erschienen (etwa Antrag durch einen Vertreter): nein, auch bei feststehender Identität. -/
theorem aufhebung_beispiele :
    aufhebungOhneVerfahren true .ja = .ja ∧ aufhebungOhneVerfahren true .offen = .offen ∧
    aufhebungOhneVerfahren false .ja = .nein := by
  decide

end AustrianLawLean.TEG.Verfahren
