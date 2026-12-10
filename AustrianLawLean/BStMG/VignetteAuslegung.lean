import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.ABGB.Auslegung

/-!
# Die Lesarten der Vignettenformel als Lesarten und Argumente (§ 11 Abs 1 und 2, § 12 Abs 5 BStMG; §§ 6, 7 ABGB)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. BStMG 2002 (Gesetzesnummer 20002090): § 11 `NOR40272738`, § 12 `NOR40272739`; § 6 ABGB
`NOR12017696`, § 7 ABGB `NOR12017697`. Dieses Modul wendet `ABGB.Auslegung` auf die beiden Lesarten `LesartAb` des Moduls `BStMG.Vignette` an
und ändert dieses nicht. Argumente stammen nur aus dem Modul `BStMG.Vignette` und dem Paper `paper/vignette/vergessene-uebergangsregel.tex`.

Zitate:
* **§ 11 Abs 2 Satz 2 BStMG:** „Abweichend davon erfolgt für Eintagesvignetten und für Zehntages-, Zweimonats- und Jahresvignetten, die ab
  dem 1. Dezember 2026 zur Benützung der Mautstrecken berechtigen, die Entrichtung der zeitabhängigen Maut vor Benützung der Mautstrecken
  ausschließlich durch Registrierung des Kennzeichens und des Zulassungsstaates eines Fahrzeuges im Mautsystem der Autobahnen- und
  Schnellstraßen-Finanzierungs-Aktiengesellschaft.“
* **§ 11 Abs 1 Satz 1 BStMG:** „Die Jahresvignette hat eine Gültigkeit von einem Kalenderjahr und berechtigt zur Benützung aller Mautstrecken
  auch im Dezember des Vorjahres und im Jänner des Folgejahres.“
* **§ 12 Abs 5 letzter Satz BStMG:** „Die geänderten Preise gelten für Jahresvignetten, die in dem der Erlassung der Verordnung folgenden
  Jahr zur Benützung der Mautstrecken berechtigen, und für Zweimonats-, Zehntages- und Eintagesvignetten, die ab dem 1. Dezember des Jahres
  der Erlassung der Verordnung zur Benützung der Mautstrecken berechtigen.“

## Gelten §§ 6, 7 ABGB für das BStMG?

Das Bundesstraßen-Mautgesetz ist öffentliches Recht. Ein Rechtssatz zum BStMG selbst steht im Lesestand nicht. Allgemein sagen Rechtssätze: Der VwGH geht im
öffentlichen Recht nach „jenen grundlegenden Regeln des Rechtsverständnisses“ vor, „die im ABGB für den Bereich der Privatrechtsordnung normiert sind“
(seit 98/06/0240 vom 23. 2. 2001, ECLI:AT:VWGH:2001:1998060240.X01, 6 Entscheidungen), und nach „der grundlegenden Auslegungsregel des § 6 ABGB“
(ECLI:AT:VWGH:2017:RA2014080056.L02, 2); für § 7 nennt der VfGH B54/72 (1 Entscheidung, 1972) die „auch für den Bereich des öffentlichen Rechtes
geltende allgemeine Auslegungsregel“ des § 7 ABGB. Das Modell nimmt § 6 mit der Schwelle 6 als belegt (`geltung_paragraph6_schwelle`), § 7 mit der Schwelle 1
(`geltung_belegt`). **Ausgewiesen:** Das sind Untergrenzen des Lesestands; für § 7 stehen nur VfGH-Sätze von 1950 bis 1972 und ein VwGH-Satz zur Analogie.

## Die Argumente (`argumente`)

Jedes Argument hat eine Methode (`Auslegung.Methode`), eine Stütze (`Auslegungsquellen.Stuetze`) und die Lesart, für die es spricht.

* **Für `.wortlaut`:** (1) Wortsinn, Wortlaut: Die Jahresvignette 2026 „berechtigt“ nach § 11 Abs 1 Satz 1 im Jänner 2027 und damit an Tagen ab dem
  1. Dezember 2026 (`argWortsinnBerechtigung`). (2) Wortsinn, Wortlaut: Die Entrichtung „vor Benützung“ hängt am Tag der Fahrt (`argWortsinnFahrttag`).
  (3) Zusammenhang, Wortlaut: § 11 Abs 1 Satz 1 trennt „Gültigkeit“ und Berechtigung, Satz 2 des Absatzes 2 spricht von Vignetten, die „berechtigen“
  (`argZusammenhangBerechtigung`).
* **Für `.beginn`:** (4) Zusammenhang, Wortlaut: Dieselbe Formel steht in § 12 Abs 5 letzter Satz BStMG und in den Vignettenpreisverordnungen für
  den Beginn (`argZusammenhangPreisformel`; „Auslegung, kein Beleg“, so das Paper). (5) Zweck, Wortlaut: Wörtlich gelesen wirkten die Preisverordnungen
  zurück und träfen eine Vignette zweimal (`bruecke_zwei_preise`, `rueckwirkung_woertlich` in `BStMG.Vignette`; `argZweckRueckwirkung`). (6) Historische
  Auslegung, nur Materialien: Das Vorblatt zur Regierungsvorlage nennt die Maßnahme „Vollständiger Umstieg auf die digitale Vignette ab dem Vignettenjahr 2027“,
  ein Hinweis auf den Beginn, aber kein Normtext (`argMaterialienVignettenjahr`; Auslegungsquelle ohne Rang).
* **Nicht abgebildet:** Punkt 1.5 der Mautordnung der ASFINAG, der die Beginn-Lesart stützt. `Auslegungsart` kennt keine Mautordnung, und ihre
  Rechtsnatur ist nicht einheitlich beurteilt (VwGH 2022: Durchführungsverordnung; VfGH und OGH 2025: Rechtsakt des Privatrechts bzw. Allgemeine
  Geschäftsbedingungen); sie als Erlass oder Informationsseite zu führen wäre erfunden. Auch die Äußerungen der Parlamentskorrespondenz (keine
  Materialien im engeren Sinn) sind nicht abgebildet.

## Befunde

* **Die Lesarten sind geordnet** (`wortlaut_enger_als_beginn`, `beginn_pflicht_enger_als_wortlaut`): Als Menge der Vignetten, bei denen die Klebevignette
  nach dem 30. November 2026 zulässig ist, ist die wörtliche Lesart enger als die Beginn-Lesart (das ist `wortlaut_strenger`); als Menge der Vignetten,
  die digital sein müssen, ist die Beginn-Lesart enger. Beide Ordnungen sind echt (`ordnung_echt`): Die Jahresvignette 2026 trennt sie.
* **Die Rangfolge der Methoden entscheidet die Vignettenfrage** (`rangfolge_entscheidet_vignette`): Mit Wortsinn-Vorrang gewinnt `.wortlaut`, mit
  Zweck-Vorrang `.beginn`, mit dem VwGH-Muster (Wortsinn und Zusammenhang gleichrangig) bleibt die Frage offen, weil die beiden Zusammenhangsargumente
  gegeneinander stehen. Welche Rangfolge gilt, ist Parameter (RS0008877: keine allgemeine Rangordnung).
* **Das Materialienargument trägt allein nichts** (`materialienargument_ausgewiesen`, `nur_materialien_gibt_beginn`): Es beruht nur auf einer Auslegungsquelle ohne
  Rang (`Grundlagen.Auslegungsquellen`) und spricht für `.beginn`; ob es allein entschiede, hängt an der Rangfolge. OGH RS0008800 (21 Entscheidungen):
  Materialien erst, „wenn die Ausdrucksweise des Gesetzes selbst zweifelhaft ist“.
* **Ob der Wortlaut eindeutig ist, ändert die Antwort** (`eindeutigkeit_aendert_antwort`): Gälte er als eindeutig (Parameter), zählten nur Wortsinn und
  Zusammenhang (`zulaessige`, VwGH), und die Frage bliebe offen; das Paper hält ihn nicht für eindeutig (zwei Lesarten).

## Nicht modelliert

* Ob die Beginn-Lesart noch im äußersten möglichen Wortsinn der Formel liegt (RS0016495). Ein Rechtssatz dazu fehlt; die Frage ist Parameter
  (`Auslegung.Rahmen`) und wird hier nicht beantwortet. Das Paper nennt keine Lücke, deshalb wird keine Analogie angewandt.
* Die Mautordnung als Argument (siehe oben), die Äußerungen der Parlamentskorrespondenz, die Preisverordnungen als eigene Normen.
* Die Folgen für einen Lenker (Strafbarkeit nach § 20 BStMG) und damit das Analogieverbot (`StGB.Analogieverbot`): Ob § 20 BStMG eine Strafbestimmung ist,
  die dem Verwaltungsstrafrecht untersteht, wurde nicht geprüft; hier wird nur die Frage der Entrichtung modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BStMG.VignetteAuslegung

open AustrianLawLean.ABGB.Auslegung
open AustrianLawLean.Grundlagen.Auslegungsquellen (Stuetze Auslegungsart Gruendung)
open AustrianLawLean.Grundlagen.Rechtssatz (belegt)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BStMG.Vignette

/-- Wohlgeformte Vignetten: der erste Gültigkeitstag liegt nicht nach dem letzten (Annahme der Sätze in `BStMG.Vignette`). -/
abbrev Wohlgeformt : Type := { v : Vignette // v.erster.toTag ≤ v.letzterTag }

/-- Die Lesart als Menge der Vignetten, für die die Klebevignette nach dem 30. November 2026 zulässig ist (`Vignette.klebevignetteZulaessig`). -/
def klebeLesart (l : LesartAb) : Lesart Wohlgeformt := ⟨fun v => v.1.klebevignetteZulaessig l⟩

/-- Die Lesart als Menge der Vignetten, die „ab dem 1. Dezember 2026 zur Benützung der Mautstrecken berechtigen“ (`LesartAb.erfasst`), also digital
    sein müssen. -/
def pflichtLesart (l : LesartAb) : Lesart Wohlgeformt := ⟨fun v => l.erfasst (tagNr 2026 12 1) v.1⟩

/-- Die Jahresvignette 2026 als wohlgeformte Vignette. -/
def jahres2026 : Wohlgeformt := ⟨jahresvignette 2026, by decide⟩

/-- **Satz (Ordnung der Lesarten, Zulässigkeit):** Die wörtliche Lesart lässt nur Klebevignetten zu, die auch die Beginn-Lesart zulässt; sie ist
    enger (das ist `wortlaut_strenger` aus `BStMG.Vignette`). -/
theorem wortlaut_enger_als_beginn : (klebeLesart .wortlaut).enger (klebeLesart .beginn) :=
  fun v hv => wortlaut_strenger v.1 v.2 hv

/-- **Satz (Ordnung der Lesarten, Pflicht):** Die Beginn-Lesart verlangt die digitale Vignette für weniger Vignetten als die wörtliche. -/
theorem beginn_pflicht_enger_als_wortlaut : (pflichtLesart .beginn).enger (pflichtLesart .wortlaut) := by
  intro v hv
  simp only [pflichtLesart, LesartAb.erfasst, decide_eq_true_eq] at hv ⊢
  exact Nat.le_trans hv v.2

/-- **Satz (beide Ordnungen sind echt):** Die Jahresvignette 2026 liegt in der weiteren, nicht in der engeren Lesart. -/
theorem ordnung_echt :
    (klebeLesart .wortlaut).echtEnger (klebeLesart .beginn) ∧ (pflichtLesart .beginn).echtEnger (pflichtLesart .wortlaut) := by
  refine ⟨⟨wortlaut_enger_als_beginn, fun h => ?_⟩, ⟨beginn_pflicht_enger_als_wortlaut, fun h => ?_⟩⟩
  · have := h jahres2026 (by decide)
    simp [klebeLesart, jahres2026] at this
    revert this; decide
  · have := h jahres2026 (by decide)
    simp [pflichtLesart, jahres2026] at this
    revert this; decide

/-- Argument (1): Wortsinn, Wortlaut. § 11 Abs 1 Satz 1: Die Jahresvignette 2026 berechtigt im Jänner 2027, also an Tagen ab dem 1. Dezember 2026;
    nach § 11 Abs 2 Satz 2 ist sie dann digital. -/
def argWortsinnBerechtigung : Argument LesartAb := ⟨.wortsinn, .wortlaut, .wortlaut⟩

/-- Argument (2): Wortsinn, Wortlaut. Die Entrichtung „vor Benützung“ hängt am Tag der Fahrt (Paper, „Was die Beobachtungen nicht tragen“). -/
def argWortsinnFahrttag : Argument LesartAb := ⟨.wortsinn, .wortlaut, .wortlaut⟩

/-- Argument (3): Zusammenhang, Wortlaut. § 11 Abs 1 Satz 1 trennt Gültigkeit und Berechtigung; Abs 2 Satz 2 spricht von Vignetten, die „berechtigen“. -/
def argZusammenhangBerechtigung : Argument LesartAb := ⟨.zusammenhang, .wortlaut, .wortlaut⟩

/-- Argument (4): Zusammenhang, Wortlaut. Dieselbe Formel steht in § 12 Abs 5 letzter Satz BStMG und in den Vignettenpreisverordnungen für den Beginn der
    Gültigkeit (ein Schluss aus Wortlaut und Zweck; „Auslegung, kein Beleg“). -/
def argZusammenhangPreisformel : Argument LesartAb := ⟨.zusammenhang, .wortlaut, .beginn⟩

/-- Argument (5): Zweck, Wortlaut. Wörtlich gelesen wirkten die Preisverordnungen auf begonnene Vignetten zurück und träfen eine Vignette zweimal. -/
def argZweckRueckwirkung : Argument LesartAb := ⟨.zweck, .wortlaut, .beginn⟩

/-- Argument (6): historische Auslegung, nur Materialien. Das Vorblatt zur Regierungsvorlage nennt die Maßnahme „Vollständiger Umstieg auf die digitale Vignette
    ab dem Vignettenjahr 2027“; kein Normtext. -/
def argMaterialienVignettenjahr : Argument LesartAb := ⟨.historisch, .auslegung .materialien, .beginn⟩

/-- Alle sechs Argumente der Vignettenfrage. -/
def argumente : List (Argument LesartAb) :=
  [argWortsinnBerechtigung, argWortsinnFahrttag, argZusammenhangBerechtigung, argZusammenhangPreisformel, argZweckRueckwirkung,
   argMaterialienVignettenjahr]

/-- Die Rechtssätze, die die Geltung des § 7 ABGB im öffentlichen Recht belegen (`Auslegung.geltungParagraph7Oeffentlich`): Schwelle 1 ja, 2 nein; die
    Rechtssätze zu § 6 trägt `Auslegung.geltung_paragraph6_schwelle`. -/
theorem geltung_belegt : belegt 1 geltungParagraph7Oeffentlich = true ∧ belegt 2 geltungParagraph7Oeffentlich = false := by decide

/-- **Satz (Rangfolge entscheidet):** Mit Wortsinn-Vorrang gewinnt die wörtliche Lesart, mit Zweck-Vorrang die Beginn-Lesart, mit dem VwGH-Muster
    (Wortsinn und Zusammenhang gleichrangig) bleibt die Frage offen. -/
theorem rangfolge_entscheidet_vignette :
    entscheide rangWortsinn argumente = some .wortlaut ∧ entscheide rangZweck argumente = some .beginn ∧
    entscheide rangVwgh argumente = none := by decide

/-- **Satz (ausgewiesen):** Das Materialienargument beruht nur auf einer Auslegungsquelle ohne Rang. -/
theorem materialienargument_ausgewiesen : argMaterialienVignettenjahr.gruendung = .nurAuslegung :=
  materialienargument_nur_auslegung _ rfl

/-- **Satz (nur Materialien ergibt `.beginn`):** Zählt nur das Materialienargument (alle anderen Argumente weggelassen), entscheidet es für die
    Beginn-Lesart, gleich welche Rangfolge gilt. Es ist die einzige Methode, die dann zählt. -/
theorem nur_materialien_gibt_beginn (rang : Methode → Nat) : entscheide rang [argMaterialienVignettenjahr] = some .beginn := by
  simp [entscheide, bestRang, argMaterialienVignettenjahr]

/-- **Satz (Wortlaut eindeutig):** Gälte der Wortlaut als eindeutig (Parameter, hier nur als Rechenbeispiel), zählten nur Wortsinn und Zusammenhang,
    und mit der Rangfolge des Zwecks bliebe die Frage offen, weil die Zusammenhangsargumente gegeneinander stehen. Gilt er als nicht eindeutig, zählen
    alle Argumente und der Zweck entscheidet für `.beginn`. -/
theorem eindeutigkeit_aendert_antwort :
    entscheide rangZweck (zulaessige true argumente) = none ∧ entscheide rangZweck (zulaessige false argumente) = some .beginn := by decide

end AustrianLawLean.BStMG.VignetteAuslegung
