import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fachhochschulgesetz: Lehrpersonal und Akkreditierungsvoraussetzungen (§§ 7 und 8 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 26. Dezember 2026: § 7 (`NOR40225384`, gilt seit 1. Jänner 2021),
§ 8 (`NOR40278444`, gilt seit 2. Juli 2026), § 27 (`NOR40278449`). Frühere Fassungen: § 7 am 31. Dezember 2020 (`NOR40129968`) kannte den Ruhestand nicht;
§ 8 am 1. Juli 2026 (`NOR40261605`) verlangte andere Nachweise (Abs 3, 6 und 7) und lautete in Abs 4 anders: Er verlangte keine
‚facheinschlägige‘ Ausweisung, aber zusätzlich eine beauftragte Auskunftsperson gegenüber der Agentur und den gleichqualifizierten
Ersatz beim Ausscheiden einer Person.

* **§ 7 Abs 2 FHG:** „Nebenberuflich tätige Personen sind Personen, die 1. ausschließlich in der Lehre tätig sind und 2. nicht mehr als sechs
  Semesterwochenstunden lehren und 3. bei Erteilung des Lehrauftrages für das Semester nachweislich einer anderen voll
  sozialversicherungspflichtigen Erwerbstätigkeit nachgehen oder im Ruhestand sind.“
* **§ 7 Abs 3 FHG:** „Nebenberufliches Lehrpersonal gemäß Abs. 2 kann sich von anderen Personen vertreten lassen, sofern diese über
  gleichzuhaltende Qualifikationen verfügen.“
* **§ 8 Abs 2 FHG:** „3. Anbieten von jedenfalls zwei Fachhochschul-Bachelorstudiengängen und zwei darauf aufbauenden
  Fachhochschul-Masterstudiengänge;“
* **§ 8 Abs 4 FHG:** „Der mit der Entwicklung des beantragten Studienganges von der Fachhochschule betraute Personenkreis muss mindestens vier
  Personen umfassen. Von diesen müssen zwei wissenschaftlich durch Habilitation oder durch eine dieser gleichwertige Qualifikation
  facheinschlägig ausgewiesen sein, und zwei über den Nachweis einer Tätigkeit in einem für den beantragten Fachhochschul-Studiengang
  relevanten Berufsfeld verfügen.“
* **§ 8 Abs 5 FHG:** „Sind die mit dem Abschluss des Fachhochschul-Studienganges zu erwerbenden Qualifikationen Voraussetzungen für den Zugang
  zu einem reglementierten Beruf, hat die Fachhochschule im Rahmen des Akkreditierungsverfahrens den Nachweis der Anerkennung der
  Qualifikationen für die Berufsausübung zu erbringen.“
* **§ 8 Abs 7 FHG:** „Abweichend von Abs. 6 haben Fachhochschulen, die gemäß § 23 Abs. 9 HS-QSG unbefristet akkreditiert sind und deren
  Qualitätsmanagementsystem gemäß § 22 HS-QSG zertifiziert ist, bei einem Antrag auf Akkreditierung eines Fachhochschul-Studienganges nur
  Nachweise gemäß Abs. 3 Z 2, 7 und 8 sowie Abs. 5 vorzulegen, sofern 1. wesentliche Teile der fachlichen Kernbereiche des Curriculums durch
  vorhandene Lehr- und Forschungsexpertise abgedeckt sind und 2. die institutionelle Einbettung des beantragten Fachhochschul-Studienganges in
  vorhandene fachlich-inhaltliche und organisatorische Strukturen gewährleistet ist.“
* **§ 27 Abs 16 FHG:** „§ 8 Abs. 2 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2020 ist auf jene Fachhochschulen anwendbar, die nach
  dem 1. Jänner 2021 eine Akkreditierung als Fachhochschule erhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 7 in der modellierten Fassung seit 1. Jänner 2021, § 8 seit 2. Juli 2026 (BGBl. I Nr. 48/2026, § 26 Abs 17 FHG). Die Funktionen mit
Stichtag geben davor `none`. Die Studiengangszahl nach § 8 Abs 2 Z 3 gilt nach § 27 Abs 16 nicht für Fachhochschulen, die bis zum
1. Jänner 2021 akkreditiert wurden.

## Lesart

* **Zwei mit Habilitation, zwei mit Praxis (`entwicklungsteam`):** Der Text sagt nicht, ob eine Person beides zugleich zählen kann. Reicht es
  nur so, ist das Ergebnis `offen`; reicht es auch ohne Doppelzählung, `ja`.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FHG §8"` bei VwGH (1 Treffer, **VwGH Ra 2024/08/0048** vom 27. 5. 2025,
ECLI:AT:VWGH:2025:RA2024080048.L07: ein Bachelorstudium an einer Fachhochschule überschreitet die drei Monate des § 12 Abs 4 AlVG; zu § 8
selbst sagt er nichts) und VfGH (0); `"FHG §7"` bei VwGH und VfGH: 0 Treffer.

## Befunde

* **Mehr als sechs Wochenstunden schließt die Nebenberuflichkeit aus (`nebenberuflich_grenze`),** und zwar schon bei sechs und einem Zehntel.
* **Zwei doppelt Qualifizierte und zwei ohne Nachweis genügen nicht sicher (`team_doppelt_offen`);** sind alle vier doppelt qualifiziert,
  geht die Zählung ohne Doppelzählung auf.

## Nicht modelliert

* @nicht-modelliert p8/abs5: Nachweispflicht genau bei reglementiertem Beruf, ohne eigene Rechnung.
* § 7 Abs 1, 4 und 5 (Zusammensetzung, ArbVG, Aufenthalt und Beschäftigung). § 8 Abs 3 als Inhalt der Nachweise,
  Abs 6 als Vollständigkeit; § 8a (Verlängerung: Nachweisliste) und § 23 HS-QSG.

* @nicht-modelliert p7/abs1: Zusammensetzung des Personals, ohne Rechtsfolge.
* @nicht-modelliert p7/abs4: Informationsrecht nach dem ArbVG, Verweis.
* @nicht-modelliert p7/abs5: Gleichstellung bei Aufenthalt und Ausländerbeschäftigung, Verweis.
* @nicht-modelliert p8/abs1: Zuständigkeit der Agentur.
* @nicht-modelliert p8/abs4/satz3: Die verantwortlichen Personen sind im Antrag zu nennen; Inhalt des Antrags ohne genannte Rechtsfolge.
* @nicht-modelliert p8/abs3: Voraussetzungen je Ziffer als Inhalt der Nachweise; welche Ziffern zu belegen sind, rechnet `nachweiseAbs3`.
* @nicht-modelliert p8/abs6: Antrag enthält die Nachweise, Vollständigkeit.
* @nicht-modelliert p8/abs8: Namensrecht akkreditierter Fachhochschulen, ohne weitere Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 27 Abs 16 FHG: nebenberufliches Lehrpersonal, Akkreditierung (zwei plus zwei Studiengänge, Entwicklungsteam) | `nebenberuflich_grenze`, `team_doppelt_offen`, `studiengaenge_gdw`, `voraussetzung_fehlt_nein`

namespace AustrianLawLean.FHG.Akkreditierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 7 in der geltenden Fassung seit 1. Jänner 2021. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- § 8 in der geltenden Fassung seit 2. Juli 2026. -/
def abJuli2026 : Datum := ⟨2026, 7, 2⟩

/-- § 7 Abs 2 FHG: Ist die Person nebenberuflich tätig? `zehntelSws` sind die Semesterwochenstunden in Zehnteln (sechs Stunden = 60).
    `stichtag` ist der Tag der Erteilung des Lehrauftrags. `none` vor 2021.

    @key p7/abs2 -/
def nebenberuflich (nurLehre : Bool) (zehntelSws : Nat) (andereErwerbstaetigkeit ruhestand : Bool) (stichtag : Datum) : Option Bool :=
  if stichtag.lt abJaenner2021 then none
  else some (nurLehre && decide (zehntelSws ≤ 60) && (andereErwerbstaetigkeit || ruhestand))

/-- Bis sechs Semesterwochenstunden ja, darüber nein; ohne Erwerbstätigkeit nur im Ruhestand. -/
theorem nebenberuflich_grenze :
    nebenberuflich true 60 true false ⟨2026, 1, 1⟩ = some true ∧ nebenberuflich true 61 true false ⟨2026, 1, 1⟩ = some false ∧
    nebenberuflich true 40 false true ⟨2026, 1, 1⟩ = some true ∧ nebenberuflich true 40 false false ⟨2026, 1, 1⟩ = some false ∧
    nebenberuflich false 40 true false ⟨2026, 1, 1⟩ = some false ∧ nebenberuflich true 40 true false ⟨2020, 12, 31⟩ = none := by decide

/-- § 7 Abs 3 FHG: Vertretung eines nebenberuflich Lehrenden durch eine gleich qualifizierte Person.

    @key p7/abs3 -/
def vertretungZulaessig (nebenberuflichTaetig : Bool) (gleichzuhalten : Wertung) : Wertung :=
  if nebenberuflichTaetig then gleichzuhalten else .offen

example : vertretungZulaessig true .nein = .nein ∧ vertretungZulaessig true .ja = .ja ∧ vertretungZulaessig false .ja = .offen := by decide

/-- § 8 Abs 2 Z 3 mit § 27 Abs 16 FHG: Bietet die Fachhochschule genug Studiengänge an? `akkreditiertAm` ist der Tag der Akkreditierung als
    Fachhochschule (`none` bei einem neuen Antrag). Wer bis zum 1. Jänner 2021 akkreditiert wurde, ist von Z 3 nicht erfasst (`offen`: was sonst
    gilt, sagt das Gesetz nicht). `aufbauend`: bauen die Masterstudiengänge auf den Bachelorstudiengängen auf?

    @key p8/abs2/z3 @key p27/abs16 -/
def studiengaenge (bachelor master : Nat) (aufbauend : Bool) (akkreditiertAm : Option Datum) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2026 then none
  else some <|
    if akkreditiertAm.elim false (fun d => d.le abJaenner2021) then .offen
    else if decide (2 ≤ bachelor) && decide (2 ≤ master) && aufbauend then .ja else .nein

/-- Für neue Fachhochschulen: je zwei Studiengänge, die Master aufbauend. -/
theorem studiengaenge_gdw (b m : Nat) (a : Bool) :
    studiengaenge b m a none ⟨2026, 8, 1⟩ = some .ja ↔ 2 ≤ b ∧ 2 ≤ m ∧ a = true := by
  have h : (⟨2026, 8, 1⟩ : Datum).lt abJuli2026 = false := by decide
  simp only [studiengaenge, h, Option.elim]
  by_cases hb : 2 ≤ b <;> by_cases hm : 2 ≤ m <;> cases a <;> simp [hb, hm]

example : studiengaenge 2 2 true none ⟨2026, 8, 1⟩ = some .ja := (studiengaenge_gdw 2 2 true).2 (by decide)
example : studiengaenge 2 1 true none ⟨2026, 8, 1⟩ = some .nein ∧ studiengaenge 1 1 true (some ⟨2021, 1, 1⟩) ⟨2026, 8, 1⟩ = some .offen ∧
    studiengaenge 1 1 true (some ⟨2021, 1, 2⟩) ⟨2026, 8, 1⟩ = some .nein ∧ studiengaenge 2 2 true none ⟨2026, 7, 1⟩ = none := by decide

/-- § 8 Abs 2 FHG: Sind die vier Voraussetzungen des Absatzes erfüllt? Vorlage eines Entwicklungsplans (Z 1) und eines Satzungsentwurfes
    (Z 2), die Studiengangszahl (Z 3, `studiengaenge`) und die Prüfbereiche nach § 23 HS-QSG (Z 4). Die Voraussetzungen sind notwendig:
    Fehlt eine, ist das Ergebnis `nein`; sind alle erfüllt, heißt `ja` nur ‚Voraussetzungen des Abs 2 erfüllt‘, nicht ‚akkreditiert‘.
    `none` vor dem 2. Juli 2026.

    @key p8/abs2/satz1 @key p8/abs2/z1 @key p8/abs2/z2 @key p8/abs2/z4 -/
def voraussetzungenAbs2 (entwicklungsplan satzungsentwurf : Bool) (studiengangsZahl : Option Wertung) (pruefbereiche : Wertung)
    (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2026 then none
  else studiengangsZahl.map fun z =>
    Wertung.und (if entwicklungsplan && satzungsentwurf then .ja else .nein) (Wertung.und z pruefbereiche)

/-- Ein fehlender Entwicklungsplan oder Satzungsentwurf oder zu wenige Studiengänge schließen die Erfüllung aus. -/
theorem voraussetzung_fehlt_nein :
    voraussetzungenAbs2 true true (some .ja) .ja ⟨2026, 8, 1⟩ = some .ja ∧
    voraussetzungenAbs2 false true (some .ja) .ja ⟨2026, 8, 1⟩ = some .nein ∧
    voraussetzungenAbs2 true false (some .ja) .ja ⟨2026, 8, 1⟩ = some .nein ∧
    voraussetzungenAbs2 true true (some .nein) .ja ⟨2026, 8, 1⟩ = some .nein ∧
    voraussetzungenAbs2 true true (some .ja) .offen ⟨2026, 8, 1⟩ = some .offen ∧
    voraussetzungenAbs2 true true none .ja ⟨2026, 8, 1⟩ = none ∧
    voraussetzungenAbs2 true true (some .ja) .ja ⟨2026, 7, 1⟩ = none := by decide

/-- Eine Person des Entwicklungsteams: wissenschaftlich (Habilitation oder gleichwertig, facheinschlägig) und berufspraktisch ausgewiesen. -/
structure Person where
  habil : Bool
  praxis : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 4 FHG: Genügt der Personenkreis? Mindestens vier, davon zwei wissenschaftlich und zwei berufspraktisch ausgewiesen. Gelingt
    das nur, wenn eine Person doppelt zählt, ist es eine offene **Lesart**.

    @key p8/abs4/satz1-2 -/
def entwicklungsteam (team : List Person) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2026 then none
  else
    let h := team.countP (·.habil)
    let p := team.countP (·.praxis)
    let u := team.countP (fun x => x.habil || x.praxis)
    some <|
      if decide (team.length < 4) || decide (h < 2) || decide (p < 2) then .nein
      else if 4 ≤ u then .ja else .offen

/-- Zwei Habilitierte und zwei Praktiker: genügt. -/
def beispielTeam : List Person := [⟨true, false⟩, ⟨true, false⟩, ⟨false, true⟩, ⟨false, true⟩]

/-- Zwei Personen mit beidem und zwei ohne: nur mit Doppelzählung. -/
def doppelTeam : List Person := [⟨true, true⟩, ⟨true, true⟩, ⟨false, false⟩, ⟨false, false⟩]

theorem team_doppelt_offen :
    entwicklungsteam beispielTeam ⟨2026, 8, 1⟩ = some .ja ∧ entwicklungsteam doppelTeam ⟨2026, 8, 1⟩ = some .offen ∧
    entwicklungsteam (beispielTeam.drop 1) ⟨2026, 8, 1⟩ = some .nein ∧
    entwicklungsteam [⟨true, false⟩, ⟨false, true⟩, ⟨false, true⟩, ⟨false, false⟩] ⟨2026, 8, 1⟩ = some .nein ∧
    entwicklungsteam (List.replicate 4 ⟨true, true⟩) ⟨2026, 8, 1⟩ = some .ja ∧
    entwicklungsteam beispielTeam ⟨2026, 7, 1⟩ = none := by decide

/-- § 8 Abs 4 Sätze 4 und 5 FHG: Nach der Akkreditierung müssen mindestens vier Personen des Entwicklungsteams im Studiengang lehren, davon
    zwei wissenschaftlich und zwei berufspraktisch ausgewiesen. Gezählt wird wie bei `entwicklungsteam` unter den Lehrenden (`true`).
    Satz 5 verlangt anders als Satz 2 nicht, dass die Habilitation facheinschlägig ist: `habil` heißt hier nur habilitiert oder
    gleichwertig qualifiziert.

    @key p8/abs4/satz4-5 -/
def lehrendeGenug (team : List (Person × Bool)) (stichtag : Datum) : Option Wertung :=
  entwicklungsteam ((team.filter (·.2)).map (·.1)) stichtag

/-- Lehrt eine Person des sonst genügenden Teams nicht, fehlt die vierte Lehrperson. -/
example : lehrendeGenug (beispielTeam.map (·, true)) ⟨2026, 8, 1⟩ = some .ja ∧
    lehrendeGenug ((⟨true, false⟩, false) :: (beispielTeam.drop 1).map (·, true)) ⟨2026, 8, 1⟩ = some .nein := by decide

/-- § 8 Abs 7 FHG: Darf die Fachhochschule den vereinfachten Weg nehmen? Alle vier Voraussetzungen. -/
def vereinfacht (unbefristetAkkreditiert qmsZertifiziert kernbereicheAbgedeckt einbettung : Bool) : Bool :=
  unbefristetAkkreditiert && qmsZertifiziert && kernbereicheAbgedeckt && einbettung

/-- § 8 Abs 6 und 7 FHG: Welche Ziffern des Abs 3 sind zu belegen? Vereinfacht nur 2, 7 und 8; sonst alle zehn, wobei Z 9 nur bei
    Studiengängen nach § 2 Abs 2a in Betracht kommt (Z 9 selbst: „bei Studiengängen gemäß § 2 Abs. 2a“).

    @key p8/abs7 -/
def nachweiseAbs3 (vereinfachterWeg studiengang2a : Bool) (stichtag : Datum) : Option (List Nat) :=
  if stichtag.lt abJuli2026 then none
  else some <| if vereinfachterWeg then [2, 7, 8] else
    [1, 2, 3, 4, 5, 6, 7, 8] ++ (if studiengang2a then [9] else []) ++ [10]

/-- Der vereinfachte Weg braucht alle vier Voraussetzungen und verlangt nur drei Ziffern. -/
theorem vereinfacht_beispiele :
    nachweiseAbs3 (vereinfacht true true true true) false ⟨2026, 8, 1⟩ = some [2, 7, 8] ∧
    nachweiseAbs3 (vereinfacht true true true false) false ⟨2026, 8, 1⟩ = some [1, 2, 3, 4, 5, 6, 7, 8, 10] ∧
    nachweiseAbs3 false true ⟨2026, 8, 1⟩ = some [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] ∧
    nachweiseAbs3 true false ⟨2026, 7, 1⟩ = none ∧
    vereinfacht false true true true = false ∧ vereinfacht true false true true = false ∧ vereinfacht true true false true = false := by
  decide

end AustrianLawLean.FHG.Akkreditierung
