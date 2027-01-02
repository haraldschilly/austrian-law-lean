import AustrianLawLean.EisbG.Zugangsausnahmen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Trennung, Unabhängigkeit und Finanzen des Infrastrukturunternehmens (§§ 55 bis 55k EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027, CC BY 4.0. § 55 (`NOR40216402`), § 55a (`NOR40263683`), § 55b (`NOR40176512`), § 55c (`NOR40216424`), § 55d (`NOR40216425`), § 55e (`NOR40263684`), § 55f (`NOR40241084`), § 55g (`NOR40241112`), § 55h (`NOR40263685`), § 55i (`NOR40241114`), § 55j (`NOR40241085`), § 55k (`NOR40241086`).

* **Trennung:** getrennte Rechnung, getrennte Bereiche, Unvereinbarkeiten in Vorstand und Aufsichtsrat, kein Darlehen zwischen Infrastruktur- und Verkehrsunternehmen.
* **Fristen:** Finanzierungsverträge mindestens fünf Jahre; Vorlagen binnen eines Monats.
* Welche Pflicht eine Bahn nicht trifft, rechnet `EisbG/Zugangsausnahmen.lean`.

Zitate:
* **§ 55f Abs 2 EisbG** (Satz 1): „Eisenbahninfrastrukturunternehmen und Eisenbahnverkehrsunternehmen dürfen einander weder direkt, noch indirekt ein Darlehen gewähren.“
* **§ 55f Abs 3 EisbG** (Schlussteil Satz 1): „Vor dem 24. Dezember 2016 gewährte Darlehen zwischen rechtlichen Einheiten eines vertikal integrierten Unternehmens sind sofort fällig, soferne sie zu nicht zu Marktsätzen abgeschlossen wurden oder nicht bedient werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N` für die §§ 55 bis 55k: keine Treffer.

## Annahmen

* Die Pflichten, von denen § 54a ausnimmt, werden mit `ausgenommen` und dem Profil der Bahn geprüft; ohne Profil (`ohneAusnahme`) gelten alle.
* Ist eine Bestimmung nach § 54a ausgenommen, heißt „zulässig“, „erfüllt“ oder „in Ordnung“ nur, dass sie nicht entgegensteht; andere Regeln (Gesellschafts-, Beihilfen-, Steuerrecht) sind nicht geprüft.
* Die Monatsfristen nach § 55b Abs 4, § 55g Abs 4 und § 55i sind Fristen für Handlungen: Fällt der letzte Tag auf einen freien Tag, ist der nächste Werktag offen.
* Der Wortlaut „zu nicht zu Marktsätzen“ in § 55f Abs 3 wird als „nicht zu Marktsätzen“ gelesen (offenbar ein Schreibfehler).
* § 55a, § 55e Abs 4 und § 55h Abs 1 gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14).

## Nicht modelliert

* @nicht-modelliert 10011302/p55/abs5/satz1: Überprüfungsbefugnis der Schienen-Control Kommission, Behördenbefugnis ohne eigene Pflicht der Bahn.
* @nicht-modelliert 10011302/p55/abs5/satz2: Erstreckung der Überprüfung auf alle rechtlichen Einheiten, Behördenbefugnis.
* @nicht-modelliert 10011302/p55/abs5/satz3: Recht der Kommission, Informationen zu verlangen, Behördenbefugnis.
* @nicht-modelliert 10011302/p55/abs5/satz4: Beispiele zu den verlangbaren Buchführungsdaten nach der Richtlinie 2012/34/EU.
* @nicht-modelliert 10011302/p55/abs6: Befugnis der Kommission, Beihilfenschlüsse anzuzeigen, Behördenbefugnis.
* @nicht-modelliert 10011302/p55a/abs1/satz1: Auftrag an den Bundesminister, eine Leitstrategie zu veröffentlichen, Behördenaufgabe.
* @nicht-modelliert 10011302/p55a/abs1/satz2: Bedachtnahme auf unionsrechtliche Erfordernisse, Programmsatz.
* @nicht-modelliert 10011302/p55a/abs2/satz1: Inhaltsvorgabe an die Leitstrategie (integraler Taktfahrplan), Behördenaufgabe.
* @nicht-modelliert 10011302/p55a/abs2/satz2: Begriffsbestimmung vertakteter Verkehre ohne eigene Rechtsfolge.
* @nicht-modelliert 10011302/p55a/abs2/satz3: Begriffsbestimmung symmetrisch vertakteter Verkehre ohne eigene Rechtsfolge.
* @nicht-modelliert 10011302/p55a/abs2/satz4: Inhalt der Leitstrategie (Kriterien des Kapazitätsmodells), Behördenaufgabe.
* @nicht-modelliert 10011302/p55a/abs3/satz2: Anhörungs- und Abstimmungspflichten des Bundesministers, Behördenaufgabe.
* @nicht-modelliert 10011302/p55a/abs3/satz3: Veröffentlichungspflicht des Bundesministers, Behördenaufgabe.
* @nicht-modelliert 10011302/p55b/abs5: Verweis auf die Zuständigkeit nach besonderen Bundesgesetzen.
* @nicht-modelliert 10011302/p55f/abs11/satz1: Überprüfungsbefugnis der Schienen-Control Kommission, Behördenbefugnis.
* @nicht-modelliert 10011302/p55f/abs11/satz2: Erstreckung der Prüfung auf alle rechtlichen Einheiten, Behördenbefugnis.
* @nicht-modelliert 10011302/p55f/abs11/satz3: Informationsrecht der Kommission, Behördenbefugnis.
* @nicht-modelliert 10011302/p55f/abs11/satz4: Beispiele zu den verlangbaren Buchführungsdaten nach der Richtlinie 2012/34/EU.
* @nicht-modelliert 10011302/p55f/abs12: Befugnis der Kommission, Beihilfenschlüsse anzuzeigen, Behördenbefugnis.
* @nicht-modelliert 10011302/p55j/abs1/z1: Gegenstand der Koordinierung (Bedarf), kein Tatbestand.
* @nicht-modelliert 10011302/p55j/abs1/z2: Gegenstand der Koordinierung (Ziele und Anreize), kein Tatbestand.
* @nicht-modelliert 10011302/p55j/abs1/z3: Gegenstand der Koordinierung (Nutzungsbedingungen), kein Tatbestand.
* @nicht-modelliert 10011302/p55j/abs1/z4: Gegenstand der Koordinierung (Intermodalität), kein Tatbestand.
* @nicht-modelliert 10011302/p55j/abs1/z5: Gegenstand der Koordinierung (Zugang und Qualität), kein Tatbestand.
* @nicht-modelliert 10011302/p55k/t1/satz1: Zusammenarbeitspflicht im europäischen Netzwerk, Programmsatz ohne Rechtsfolge.
* @nicht-modelliert 10011302/p55k/z1: Gebiet der Zusammenarbeit, kein Tatbestand.
* @nicht-modelliert 10011302/p55k/z2: Gebiet der Zusammenarbeit, kein Tatbestand.
* @nicht-modelliert 10011302/p55k/z3: Gebiet der Zusammenarbeit, kein Tatbestand.
* @nicht-modelliert 10011302/p55k/z4: Gebiet der Zusammenarbeit, kein Tatbestand.
* @nicht-modelliert 10011302/p55k/z5: Gebiet der Zusammenarbeit, kein Tatbestand.
* @nicht-modelliert 10011302/p55k/z6: Gebiet der Zusammenarbeit, kein Tatbestand.
* @nicht-modelliert 10011302/p55k/z7: Gebiet der Zusammenarbeit, kein Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55 bis 55k EisbG: getrennte Rechnung und Bereiche, Unabhängigkeit, Finanzierungsverträge, Darlehensverbot, Auslagerung, Kooperation | `eisbg_darlehensverbot`, `eisbg_vorstand_unvereinbar`

namespace AustrianLawLean.EisbG.Unabhaengigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open EisbG.Zugangsausnahmen (Bestimmung Profil Rolle ausgenommen)

/-- Gilt eine Pflicht, von der § 54a ausnehmen kann, für dieses Profil? § 55 Abs 2 bis 5 wird aus der Rolle des Verkehrsunternehmens gefragt (§ 54a Abs 1), alles andere aus der des Infrastrukturunternehmens. -/
def gilt (p : Profil) (b : Bestimmung) : Bool := !ausgenommen p (if b = .s55Abs2bis5 then .verkehr else .infrastruktur) b

/-! ## Trennungsmaßnahmen (§ 55) -/

/-- § 55 Abs 1: Muss das Eisenbahnverkehrsunternehmen unabhängig von Gebietskörperschaften sein (eigenes Vermögen, Haushaltsplan, Rechnung)? Bei direktem oder indirektem Eigentum oder Kontrolle.
    * @key 10011302/p55/abs1 -/
def unabhaengigkeitVonGebietskoerperschaften (verkehrsunternehmen eigentumOderKontrolle : Bool) : Bool := verkehrsunternehmen && eigentumOderKontrolle

/-- § 55 Abs 1a: Müssen integrierte Eisenbahnunternehmen getrennte Unternehmensbereiche einrichten?
    * @key 10011302/p55/abs1a -/
def getrennteBereichePflicht (integriert : Bool) (p : Profil) : Bool := integriert && gilt p .s55Abs1a

/-- § 55 Abs 2 bis 4 und 7: Die Rechnungslegungspflichten (von allen nach § 54a Abs 1 befreibar). -/
inductive Rechnungspflicht where
  /-- Abs 2: getrennte Gewinn- und Verlustrechnungen und Bilanzen der beiden Funktionen, veröffentlichen, öffentliche Gelder nicht übertragen. -/
  | getrennteFunktionen
  /-- Abs 3: getrennte Rechnungen für Güter- und Personenverkehr und eigener Ausweis der Zuwendungen für gemeinwirtschaftliche Verpflichtungen. -/
  | getrennterGueterPersonenverkehr
  deriving DecidableEq, Repr

/-- Wen die Pflicht trifft.
    * @key 10011302/p55/abs2
    * @key 10011302/p55/abs3/satz1
    * @key 10011302/p55/abs3/satz2
    * @key 10011302/p55/abs4 -/
def rechnungspflichten (integriert verkehrsunternehmen : Bool) (p : Profil) : List Rechnungspflicht :=
  if gilt p .s55Abs2bis5 then
    (if integriert then [.getrennteFunktionen] else []) ++ (if verkehrsunternehmen then [.getrennterGueterPersonenverkehr] else [])
  else []

/-- § 55 Abs 7: Werden die Bestimmungen über die getrennte Rechnung nicht eingehalten, ist die Herstellung durch Bescheid aufzutragen.
    * @key 10011302/p55/abs7 -/
def bescheidHerstellung (verkehrsOderIntegriert eingehalten : Bool) (p : Profil) : Bool := verkehrsOderIntegriert && !eingehalten && gilt p .s55Abs2bis5

example : unabhaengigkeitVonGebietskoerperschaften true true = true ∧ unabhaengigkeitVonGebietskoerperschaften true false = false ∧
    unabhaengigkeitVonGebietskoerperschaften false true = false ∧ getrennteBereichePflicht true EisbG.Zugangsausnahmen.ohneAusnahme = true ∧
    getrennteBereichePflicht true { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } = false ∧
    getrennteBereichePflicht false EisbG.Zugangsausnahmen.ohneAusnahme = false ∧
    rechnungspflichten true true EisbG.Zugangsausnahmen.ohneAusnahme = [.getrennteFunktionen, .getrennterGueterPersonenverkehr] ∧
    rechnungspflichten false true EisbG.Zugangsausnahmen.ohneAusnahme = [.getrennterGueterPersonenverkehr] ∧
    rechnungspflichten true true { EisbG.Zugangsausnahmen.ohneAusnahme with verkehr := .nurAufStadtverkehrsNebenbahnen } = [] ∧
    bescheidHerstellung true false EisbG.Zugangsausnahmen.ohneAusnahme = true ∧ bescheidHerstellung true true EisbG.Zugangsausnahmen.ohneAusnahme = false ∧
    bescheidHerstellung false false EisbG.Zugangsausnahmen.ohneAusnahme = false := by decide

/-! ## Leitstrategie und Finanzierungsverträge (§§ 55a, 55b) -/

/-- § 55a Abs 3 Satz 1: Genügt der Zeitraum der Leitstrategie (mindestens fünf Jahre)? Für die in § 54a Abs 2 genannten Bahnen gilt Abs 3 nicht.
    * @key 10011302/p55a/abs3/satz1 -/
def leitstrategieZeitraumGenuegt (jahre : Nat) : Bool := decide (5 ≤ jahre)

/-- § 55a Abs 4: Was das Eisenbahninfrastrukturunternehmen bei seinen Geschäftsplänen zu tun hat.
    * @key 10011302/p55a/abs4/satz1
    * @key 10011302/p55a/abs4/satz2
    * @key 10011302/p55a/abs4/satz3 -/
def geschaeftsplanInOrdnung (p : Profil) (investitionsFinanzprogramm leitstrategieBeruecksichtigt effizientUndAusgeglichen zugangsberechtigteAngehoert : Bool) : Bool :=
  !gilt p .s55aAbs4 || (investitionsFinanzprogramm && leitstrategieBeruecksichtigt && effizientUndAusgeglichen && zugangsberechtigteAngehoert)

example : leitstrategieZeitraumGenuegt 5 = true ∧ leitstrategieZeitraumGenuegt 4 = false ∧
    geschaeftsplanInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme true true true true = true ∧ geschaeftsplanInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme true true true false = false ∧
    geschaeftsplanInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme false true true true = false ∧ geschaeftsplanInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme true false true true = false ∧
    geschaeftsplanInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme true true false true = false ∧
    geschaeftsplanInOrdnung { EisbG.Zugangsausnahmen.ohneAusnahme with art := .regional, kommissionEntschieden := true } false false false false = true := by decide

/-- Ein Finanzierungsvertrag nach § 55b Abs 1. -/
structure Finanzierungsvertrag where
  /-- Grundsätze und Eckdaten nach Anhang V der Richtlinie 2012/34/EU. -/
  anhangVInhalte : Bool
  /-- Anreize zur Senkung der Kosten und Wegeentgelte. -/
  kostenanreize : Bool
  laufzeitJahre : Nat
  bedingungenImVoraus : Bool
  deriving DecidableEq, Repr

/-- § 55b Abs 1: Entspricht der Vertrag? Mindestens fünf Jahre Laufzeit, Inhalte, Anreize, alles im Voraus vereinbart.
    * @key 10011302/p55b/abs1/satz1
    * @key 10011302/p55b/abs1/satz2
    * @key 10011302/p55b/abs1/satz3 -/
def finanzierungsvertragEntspricht (p : Profil) (v : Finanzierungsvertrag) : Bool :=
  !gilt p .s55b || (v.anhangVInhalte && v.kostenanreize && decide (5 ≤ v.laufzeitJahre) && v.bedingungenImVoraus)

/-- § 55b Abs 2, 6 und 7: Pflichten des Infrastrukturunternehmens. -/
inductive Vertragspflicht where
  /-- Abs 2: Kohärenz von Vertrag und Geschäftsplänen. -/
  | kohaerenz
  /-- Abs 6: Verzeichnis der Aktiva und der Aufwendungen. -/
  | anlagenverzeichnis
  /-- Abs 7: Verfahren zur Kostenzurechnung. -/
  | kostenzurechnung
  deriving DecidableEq, Repr

/-- Welche Pflichten aus § 55b treffen das Infrastrukturunternehmen?
    * @key 10011302/p55b/abs2
    * @key 10011302/p55b/abs6
    * @key 10011302/p55b/abs7 -/
def vertragspflichten (p : Profil) (vertragAbgeschlossen : Bool) : List Vertragspflicht :=
  if gilt p .s55b then (if vertragAbgeschlossen then [.kohaerenz] else []) ++ [.anlagenverzeichnis, .kostenzurechnung] else []

/-- § 55b Abs 3: Hat die Behörde vor Abschluss Gelegenheit zur Information und Äußerung gegeben (Inhalt im Internet, angemessene Frist)?
    * @key 10011302/p55b/abs3/satz1
    * @key 10011302/p55b/abs3/satz2 -/
def anhoerungVorAbschluss (p : Profil) (inhaltImInternet fristFestgelegt aeusserungMoeglich : Bool) : Bool :=
  !gilt p .s55b || (inhaltImInternet && fristFestgelegt && aeusserungMoeglich)

/-- § 55b Abs 4: Wurde der Vertrag binnen eines Monats nach Abschluss auf der Internetseite veröffentlicht (und während der Laufzeit)?
    * @key 10011302/p55b/abs4 -/
def vertragRechtzeitigVeroeffentlicht (p : Profil) (abschluss veroeffentlicht : Datum) (ganzeLaufzeit : Bool) : Wertung :=
  if !gilt p .s55b then .ja
  else if !ganzeLaufzeit then .nein
  else if Datum.lt veroeffentlicht abschluss then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate abschluss 1) veroeffentlicht

example : finanzierungsvertragEntspricht EisbG.Zugangsausnahmen.ohneAusnahme ⟨true, true, 5, true⟩ = true ∧ finanzierungsvertragEntspricht EisbG.Zugangsausnahmen.ohneAusnahme ⟨true, true, 4, true⟩ = false ∧
    finanzierungsvertragEntspricht EisbG.Zugangsausnahmen.ohneAusnahme ⟨false, true, 5, true⟩ = false ∧ finanzierungsvertragEntspricht EisbG.Zugangsausnahmen.ohneAusnahme ⟨true, false, 5, true⟩ = false ∧
    finanzierungsvertragEntspricht EisbG.Zugangsausnahmen.ohneAusnahme ⟨true, true, 5, false⟩ = false ∧ vertragspflichten EisbG.Zugangsausnahmen.ohneAusnahme true = [.kohaerenz, .anlagenverzeichnis, .kostenzurechnung] ∧
    vertragspflichten EisbG.Zugangsausnahmen.ohneAusnahme false = [.anlagenverzeichnis, .kostenzurechnung] ∧
    vertragspflichten { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } true = [] ∧
    anhoerungVorAbschluss EisbG.Zugangsausnahmen.ohneAusnahme true true true = true ∧ anhoerungVorAbschluss EisbG.Zugangsausnahmen.ohneAusnahme false true true = false ∧ anhoerungVorAbschluss EisbG.Zugangsausnahmen.ohneAusnahme true false true = false ∧
    anhoerungVorAbschluss EisbG.Zugangsausnahmen.ohneAusnahme true true false = false := by decide

example : vertragRechtzeitigVeroeffentlicht EisbG.Zugangsausnahmen.ohneAusnahme ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ true = .ja ∧ vertragRechtzeitigVeroeffentlicht EisbG.Zugangsausnahmen.ohneAusnahme ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ true = .nein ∧
    vertragRechtzeitigVeroeffentlicht EisbG.Zugangsausnahmen.ohneAusnahme ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ false = .nein ∧ vertragRechtzeitigVeroeffentlicht EisbG.Zugangsausnahmen.ohneAusnahme ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ true = .offen := by decide +kernel

/-- Für eine nach § 54a Abs 2 ausgenommene Nebenbahn steht § 55b nicht entgegen. -/
example : finanzierungsvertragEntspricht { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } ⟨false, false, 1, false⟩ = true ∧
    anhoerungVorAbschluss { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } false false false = true ∧
    vertragRechtzeitigVeroeffentlicht { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ false = .ja := by decide +kernel

/-- Veröffentlichung am Tag des Abschlusses ist rechtzeitig. -/
example : vertragRechtzeitigVeroeffentlicht EisbG.Zugangsausnahmen.ohneAusnahme ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ true = .ja := by decide +kernel

/-! ## Unabhängigkeit (§§ 55c, 55d, 55e) -/

/-- § 55c Abs 1: Hat eine andere rechtliche Einheit eines vertikal integrierten Unternehmens bestimmenden Einfluss auf die wesentlichen Funktionen, ist die Organisation unzulässig.
    * @key 10011302/p55c/abs1 -/
def organisationZulaessig (p : Profil) (einflussAndererEinheiten : Wertung) : Wertung :=
  if gilt p .s55c then nicht einflussAndererEinheiten else .ja

/-- § 55c Abs 2: Vorstand, Aufsichtsrat und unmittelbar unterstellte Führungskräfte haben diskriminierungsfrei und unparteiisch zu handeln, ohne Interessenkonflikte.
    * @key 10011302/p55c/abs2 -/
def handelnInOrdnung (p : Profil) (diskriminierungsfrei interessenkonflikt : Wertung) : Wertung :=
  if gilt p .s55c then und diskriminierungsfrei (nicht interessenkonflikt) else .ja

/-- § 55c Abs 3: Das Infrastrukturunternehmen muss rechtlich getrennt sein (Befreiung etwa nach § 54a Abs 5).
    * @key 10011302/p55c/abs3 -/
def rechtlicheTrennungErfuellt (p : Profil) (rechtlichGetrennt : Bool) : Bool := !(gilt p .s55c && gilt p .s55cAbs3) || rechtlichGetrennt

/-- Die Doppelfunktionen des § 55c Abs 4. -/
inductive Doppelfunktion where
  /-- Z 1: Vorstand Infrastrukturunternehmen und Vorstand Verkehrsunternehmen. -/
  | vorstandBeider
  /-- Z 2: Entscheidung über wesentliche Funktionen und Vorstand eines Verkehrsunternehmens. -/
  | wesentlicheFunktionUndVerkehrsvorstand
  /-- Z 3: Aufsichtsrat Infrastrukturunternehmen und Aufsichtsrat Verkehrsunternehmen. -/
  | aufsichtsratBeider
  /-- Z 4: Aufsichtsrat der kontrollierenden Einheit und Vorstand desselben Infrastrukturunternehmens. -/
  | aufsichtsratMutterUndInfrastrukturvorstand
  deriving DecidableEq, Repr

/-- § 55c Abs 4: Ist die Doppelfunktion einer Person unzulässig?
    * @key 10011302/p55c/abs4/satz1
    * @key 10011302/p55c/abs4/z1
    * @key 10011302/p55c/abs4/z2
    * @key 10011302/p55c/abs4/z3
    * @key 10011302/p55c/abs4/z4 -/
def unvereinbar (p : Profil) : Doppelfunktion → Bool
  | .vorstandBeider => gilt p .s55c
  | .wesentlicheFunktionUndVerkehrsvorstand => gilt p .s55c
  | .aufsichtsratBeider => gilt p .s55c && gilt p .s55cAbs4Z3und4
  | .aufsichtsratMutterUndInfrastrukturvorstand => gilt p .s55c && gilt p .s55cAbs4Z3und4

/-- **Vorstand beider Unternehmen:** unvereinbar ohne Ausnahme; die Aufsichtsratsregeln fallen weg, wenn Zuweisung und Entgelt ausgelagert sind. -/
theorem eisbg_vorstand_unvereinbar :
    unvereinbar EisbG.Zugangsausnahmen.ohneAusnahme .vorstandBeider = true ∧ unvereinbar EisbG.Zugangsausnahmen.ohneAusnahme .wesentlicheFunktionUndVerkehrsvorstand = true ∧
    unvereinbar EisbG.Zugangsausnahmen.ohneAusnahme .aufsichtsratBeider = true ∧ unvereinbar EisbG.Zugangsausnahmen.ohneAusnahme .aufsichtsratMutterUndInfrastrukturvorstand = true ∧
    unvereinbar { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } .aufsichtsratBeider = false ∧
    unvereinbar { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } .vorstandBeider = true ∧
    unvereinbar { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } .aufsichtsratMutterUndInfrastrukturvorstand = false := by decide

/-- § 55c Abs 5: Leistungsbezogene Vergütungen von anderen Einheiten und Boni, die im Wesentlichen an der Leistung einzelner Verkehrsunternehmen hängen, sind Vorstand und Entscheidungsträgern in einem vertikal integrierten Unternehmen verboten; außerhalb eines solchen sagt Abs 5 nichts.
    * @key 10011302/p55c/abs5 -/
def verguetungZulaessig (p : Profil) (vertikalIntegriert leistungsbezogenVonAndererEinheit bonusAnEinzelnesVerkehrsunternehmen : Bool) : Bool :=
  !gilt p .s55c || !vertikalIntegriert || (!leistungsbezogenVonAndererEinheit && !bonusAnEinzelnesVerkehrsunternehmen)

/-- § 54a Abs 5 Satz 2: Bei ausgelagerten Funktionen gelten § 55c Abs 4 Z 1 und Abs 5 sinngemäß für die Bereichsleiter. Ist § 55c insgesamt ausgenommen, gilt auch das nicht (Lesart).
    * @key 10011302/p54a/abs5/satz2 -/
def bereichsleiterUnvereinbar (p : Profil) (leitetBeideBereiche : Bool) : Bool := p.zuweisungUndEntgeltUebertragen && gilt p .s55c && leitetBeideBereiche

/-- § 54a Abs 5 Satz 2 mit § 55c Abs 5: Darf der Bereichsleiter diese Vergütung erhalten? -/
def bereichsleiterVerguetungZulaessig (p : Profil) (leistungsbezogenVonAndererEinheit bonusAnEinzelnesVerkehrsunternehmen : Bool) : Bool :=
  !p.zuweisungUndEntgeltUebertragen || verguetungZulaessig p true leistungsbezogenVonAndererEinheit bonusAnEinzelnesVerkehrsunternehmen

/-- § 55c Abs 6: Nur in einem vertikal integrierten Unternehmen. Bei gemeinsamen Informationssystemen ist der Zugang zu sensiblen Informationen auf befugtes Personal beschränkt (Satz 1), und sie dürfen nicht an andere Einheiten gehen (Satz 2).
    * @key 10011302/p55c/abs6/satz1
    * @key 10011302/p55c/abs6/satz2 -/
def sensibleInformationZulaessig (p : Profil) (vertikalIntegriert gemeinsameSysteme befugtesPersonal weitergabeAnAndereEinheit : Bool) : Bool :=
  !gilt p .s55c || !vertikalIntegriert || ((!gemeinsameSysteme || befugtesPersonal) && !weitergabeAnAndereEinheit)

example : organisationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .ja = .nein ∧ organisationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .offen = .offen ∧
    organisationZulaessig { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .ja = .ja ∧
    handelnInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme .ja .nein = .ja ∧ handelnInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme .ja .ja = .nein ∧
    handelnInOrdnung { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .nein .ja = .ja ∧
    rechtlicheTrennungErfuellt EisbG.Zugangsausnahmen.ohneAusnahme false = false ∧ rechtlicheTrennungErfuellt EisbG.Zugangsausnahmen.ohneAusnahme true = true ∧
    rechtlicheTrennungErfuellt { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } false = true ∧
    verguetungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true false false = true ∧ verguetungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true true false = false ∧
    verguetungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true false true = false ∧ bereichsleiterUnvereinbar { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } true = true ∧
    bereichsleiterUnvereinbar EisbG.Zugangsausnahmen.ohneAusnahme true = false ∧ sensibleInformationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true true true false = true ∧
    sensibleInformationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true true false false = false ∧ sensibleInformationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true true true true = false := by decide

/-- Vergütung und Informationszugang sind nur im vertikal integrierten Unternehmen beschränkt, der Zugang nur bei gemeinsamen Systemen. -/
example : verguetungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme false true true = true ∧ sensibleInformationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme false true false true = true ∧
    sensibleInformationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true false false false = true ∧ sensibleInformationZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true false false true = false ∧
    bereichsleiterUnvereinbar { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } false = false ∧
    bereichsleiterUnvereinbar { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true, nebenbahn := .nurStadtVorortPersonen } true = false ∧
    bereichsleiterVerguetungZulaessig { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } true false = false ∧
    bereichsleiterVerguetungZulaessig { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } false true = false ∧
    bereichsleiterVerguetungZulaessig { EisbG.Zugangsausnahmen.ohneAusnahme with zuweisungUndEntgeltUebertragen := true } false false = true ∧
    bereichsleiterVerguetungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme true true = true := by decide

/-- § 55d Abs 1: Die wesentlichen Funktionen des Infrastrukturunternehmens.
    * @key 10011302/p55d/abs1 -/
inductive WesentlicheFunktion where
  | zuweisungsstelle
  | entgelterhebendeStelle
  deriving DecidableEq, Repr

/-- § 55d Abs 2 bis 4: Ein bestimmender Einfluss von Verkehrsunternehmen oder anderen auf die Funktionen oder auf Ernennungen und Abberufungen ist unzulässig; die Mobilität der Betrauten darf keine Interessenkonflikte bringen.
    * @key 10011302/p55d/abs2
    * @key 10011302/p55d/abs3
    * @key 10011302/p55d/abs4 -/
def wesentlicheFunktionUnabhaengig (p : Profil) (einflussAufFunktion einflussAufErnennung mobilitaetsKonflikt : Wertung) : Wertung :=
  if gilt p .s55d then nicht (oder einflussAufFunktion (oder einflussAufErnennung mobilitaetsKonflikt)) else .ja

example : wesentlicheFunktionUnabhaengig EisbG.Zugangsausnahmen.ohneAusnahme .nein .nein .nein = .ja ∧ wesentlicheFunktionUnabhaengig EisbG.Zugangsausnahmen.ohneAusnahme .ja .nein .nein = .nein ∧
    wesentlicheFunktionUnabhaengig EisbG.Zugangsausnahmen.ohneAusnahme .nein .ja .offen = .nein ∧ wesentlicheFunktionUnabhaengig EisbG.Zugangsausnahmen.ohneAusnahme .nein .nein .offen = .offen ∧
    wesentlicheFunktionUnabhaengig { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .ja .ja .ja = .ja := by decide

/-- § 55e Abs 1, 2, 3 und 5: Welche Pflichten beim Verkehrsmanagement und der Instandhaltung verletzt sind. -/
inductive Managementmangel where
  /-- Abs 1: nicht transparent oder diskriminierungsfrei, oder Entscheidende mit Interessenkonflikt. -/
  | unparteilichkeit
  /-- Abs 2: bei Störungen kein umfassender und rechtzeitiger Informationszugang, oder weiterer Zugang nicht transparent und diskriminierungsfrei. -/
  | stoerungsinformation
  /-- Abs 3: bei langfristiger Planung größerer Arbeiten die Fahrwegkapazitätsberechtigten nicht konsultiert oder ihren Anliegen nicht im bestmöglichen Umfang Rechnung getragen. -/
  | konsultation
  /-- Abs 5: Planung der Instandhaltung nicht diskriminierungsfrei. -/
  | instandhaltungsplanung
  deriving DecidableEq, Repr

/-- Die Mängel eines Unternehmens, für das § 55e gilt.
    * @key 10011302/p55e/abs1
    * @key 10011302/p55e/abs2/satz1
    * @key 10011302/p55e/abs2/satz2
    * @key 10011302/p55e/abs3
    * @key 10011302/p55e/abs5 -/
def managementmaengel (p : Profil) (unparteiisch stoerungsinformationUmfassend groessereArbeitenGeplant konsultiertUndBeruecksichtigt planungDiskriminierungsfrei : Bool) : List Managementmangel :=
  if gilt p .s55e then
    (if unparteiisch then [] else [.unparteilichkeit]) ++ (if stoerungsinformationUmfassend then [] else [.stoerungsinformation]) ++
    (if !groessereArbeitenGeplant || konsultiertUndBeruecksichtigt then [] else [.konsultation]) ++ (if planungDiskriminierungsfrei then [] else [.instandhaltungsplanung])
  else []

/-- Die Begriffe des § 55e Abs 4. -/
inductive Arbeitsart where
  /-- Erhaltung des Zustandes und der Kapazität der bestehenden Infrastruktur. -/
  | instandhaltung
  /-- Umfangreicher Austausch bestehender Infrastruktur, der die Gesamtleistung nicht verändert. -/
  | erneuerung
  /-- Weder noch, etwa ein Ausbau. -/
  | keineVonBeiden
  deriving DecidableEq, Repr

/-- Welche Art Arbeit nach § 55e Abs 4.
    * @key 10011302/p55e/abs4 -/
def arbeitsart (aendertGesamtleistung umfangreicherAustausch erhaeltZustandUndKapazitaet : Bool) : Arbeitsart :=
  if erhaeltZustandUndKapazitaet && !umfangreicherAustausch then .instandhaltung
  else if umfangreicherAustausch && !aendertGesamtleistung then .erneuerung
  else .keineVonBeiden

example : managementmaengel EisbG.Zugangsausnahmen.ohneAusnahme true true true true true = [] ∧ managementmaengel EisbG.Zugangsausnahmen.ohneAusnahme true true false false true = [] ∧
    managementmaengel EisbG.Zugangsausnahmen.ohneAusnahme false false true false false = [.unparteilichkeit, .stoerungsinformation, .konsultation, .instandhaltungsplanung] ∧
    managementmaengel { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } false false true false false = [] ∧
    arbeitsart false false true = .instandhaltung ∧ arbeitsart false true false = .erneuerung ∧ arbeitsart true true false = .keineVonBeiden ∧
    arbeitsart false false false = .keineVonBeiden ∧ arbeitsart false true true = .erneuerung := by decide

/-! ## Finanzielle Transparenz (§ 55f) -/

/-- § 55f Abs 1: Verwendung der Einnahmen.
    * @key 10011302/p55f/abs1/satz1
    * @key 10011302/p55f/abs1/satz2
    * @key 10011302/p55f/abs1/satz3 -/
inductive Einnahmenverwendung where
  /-- Eigene Geschäftstätigkeit, auch Darlehensbedienung. -/
  | eigeneTaetigkeit
  /-- Dividende an einen Gesellschafter, der (oder nicht) Teil eines vertikal integrierten Unternehmens ist und Verkehrs- und dieses Infrastrukturunternehmen kontrolliert. -/
  | dividende (anKontrollierendeMutter : Bool)
  /-- Andere Verwendung. -/
  | andere
  deriving DecidableEq, Repr

/-- Darf das Infrastrukturunternehmen die Einnahmen so verwenden? -/
def einnahmenVerwendungZulaessig (p : Profil) : Einnahmenverwendung → Bool
  | .eigeneTaetigkeit => true
  | .dividende mutter => !gilt p .s55f || !mutter
  | .andere => !gilt p .s55f

/-- Wer einem Darlehen gewährt. -/
inductive Darlehensbeziehung where
  /-- Zwischen Infrastruktur- und Verkehrsunternehmen, direkt oder indirekt. -/
  | infrastrukturUndVerkehr
  /-- Im integrierten Unternehmen: darlehensähnliche Übertragung zwischen Infrastruktur- und Verkehrsbereich. -/
  | bereicheInfrastrukturVerkehr
  /-- Zwischen anderen rechtlichen Einheiten eines vertikal integrierten Unternehmens. -/
  | andereEinheiten
  /-- Im integrierten Unternehmen zwischen anderen Bereichen. -/
  | andereBereiche
  deriving DecidableEq, Repr

/-- § 55f Abs 2 und 3: Ist die Zuwendung zulässig? `marktbedingungen`: Marktsätze und Bedingungen (mit Rückübertragung). Dass später rückübertragen werden soll, ändert nichts.
    * @key 10011302/p55f/abs2/satz1
    * @key 10011302/p55f/abs2/satz2
    * @key 10011302/p55f/abs3/satz1
    * @key 10011302/p55f/abs3/z1
    * @key 10011302/p55f/abs3/z2 -/
def darlehenZulaessig (p : Profil) (b : Darlehensbeziehung) (marktbedingungen : Bool) : Bool :=
  !gilt p .s55f || (match b with
    | .infrastrukturUndVerkehr | .bereicheInfrastrukturVerkehr => false
    | .andereEinheiten | .andereBereiche => marktbedingungen)

/-- **Darlehensverbot:** Zwischen Infrastruktur und Verkehr gibt es auch zu Marktbedingungen kein Darlehen. -/
theorem eisbg_darlehensverbot (m : Bool) :
    darlehenZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .infrastrukturUndVerkehr m = false ∧
    darlehenZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .bereicheInfrastrukturVerkehr m = false := by
  cases m <;> decide

/-- § 55f Abs 3 Schlussteil: Altdarlehen vor dem 24. Dezember 2016 zwischen rechtlichen Einheiten sind sofort fällig, wenn sie nicht zu Marktsätzen abgeschlossen wurden oder nicht bedient werden (Satz 1); nicht ausgezahlte dürfen nicht mehr ausgezahlt werden (Satz 2).
    * @key 10011302/p55f/abs3/s1/satz1
    * @key 10011302/p55f/abs3/s1/satz2 -/
def altdarlehenSofortFaellig (p : Profil) (gewaehrt : Datum) (zuMarktsaetzen wirdBedient : Bool) : Bool :=
  gilt p .s55f && Datum.lt gewaehrt ⟨2016, 12, 24⟩ && (!zuMarktsaetzen || !wirdBedient)

/-- Darf ein nicht ausgezahltes Darlehen zwischen rechtlichen Einheiten noch ausgezahlt werden? `true` heißt: Der Schlussteil des Abs 3 steht nicht entgegen; das Verbot des Abs 2 und die Marktbedingungen prüft `darlehenZulaessig`. -/
def altdarlehenAuszahlbar (p : Profil) (gewaehrt : Datum) : Bool := !gilt p .s55f || !Datum.lt gewaehrt ⟨2016, 12, 24⟩

example : einnahmenVerwendungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .eigeneTaetigkeit = true ∧ einnahmenVerwendungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme (.dividende false) = true ∧
    einnahmenVerwendungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme (.dividende true) = false ∧ einnahmenVerwendungZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .andere = false ∧
    einnahmenVerwendungZulaessig { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .andere = true ∧
    darlehenZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .andereEinheiten true = true ∧ darlehenZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .andereEinheiten false = false ∧
    darlehenZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .andereBereiche true = true ∧ darlehenZulaessig EisbG.Zugangsausnahmen.ohneAusnahme .andereBereiche false = false := by decide

example : altdarlehenSofortFaellig EisbG.Zugangsausnahmen.ohneAusnahme ⟨2016, 12, 23⟩ false true = true ∧ altdarlehenSofortFaellig EisbG.Zugangsausnahmen.ohneAusnahme ⟨2016, 12, 23⟩ true false = true ∧ altdarlehenSofortFaellig EisbG.Zugangsausnahmen.ohneAusnahme ⟨2016, 12, 23⟩ true true = false ∧
    altdarlehenSofortFaellig EisbG.Zugangsausnahmen.ohneAusnahme ⟨2016, 12, 24⟩ false false = false ∧ altdarlehenAuszahlbar EisbG.Zugangsausnahmen.ohneAusnahme ⟨2016, 12, 23⟩ = false ∧ altdarlehenAuszahlbar EisbG.Zugangsausnahmen.ohneAusnahme ⟨2016, 12, 24⟩ = true ∧
    altdarlehenSofortFaellig { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } ⟨2016, 12, 23⟩ false false = false ∧
    altdarlehenAuszahlbar { EisbG.Zugangsausnahmen.ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } ⟨2016, 12, 23⟩ = true := by decide

/-- § 55f Abs 4 und 5: Dienstleistungen anderer Einheiten oder Bereiche. Vertrag (Abs 4) oder Schriftform samt Entgelt (Abs 5) und Entgelt nach Kosten plus Gewinnspanne oder Marktpreisen.
    * @key 10011302/p55f/abs4/satz1
    * @key 10011302/p55f/abs4/satz2
    * @key 10011302/p55f/abs5/satz1
    * @key 10011302/p55f/abs5/satz2 -/
def dienstleistungInOrdnung (p : Profil) (vertragOderSchriftlich kostenPlusSpanneOderMarktpreis : Bool) : Bool :=
  !gilt p .s55f || (vertragOderSchriftlich && kostenPlusSpanneOderMarktpreis)

/-- § 55f Abs 6 bis 10: Pflichten zur Trennung und Aufzeichnung. -/
inductive Transparenzpflicht where
  /-- Abs 6 und 7: Verbindlichkeiten der Infrastruktur getrennt ausweisen und bedienen. -/
  | verbindlichkeitenGetrennt
  /-- Abs 8 und 9: Konten so führen, dass die Einhaltung sichergestellt ist. -/
  | kontenFuehrung
  /-- Abs 10: Aufzeichnungen über alle kommerziellen und finanziellen Beziehungen. -/
  | aufzeichnungen
  deriving DecidableEq, Repr

/-- Die Pflichten eines Infrastrukturunternehmens in einem vertikal integrierten oder integrierten Unternehmen.
    * @key 10011302/p55f/abs6/satz1
    * @key 10011302/p55f/abs6/satz2
    * @key 10011302/p55f/abs7/satz1
    * @key 10011302/p55f/abs7/satz2
    * @key 10011302/p55f/abs8
    * @key 10011302/p55f/abs9
    * @key 10011302/p55f/abs10/satz1
    * @key 10011302/p55f/abs10/satz2 -/
def transparenzpflichten (p : Profil) (vertikalOderIntegriert : Bool) : List Transparenzpflicht :=
  if gilt p .s55f && vertikalOderIntegriert then [.verbindlichkeitenGetrennt, .kontenFuehrung, .aufzeichnungen] else []

example : dienstleistungInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme true true = true ∧ dienstleistungInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme false true = false ∧
    dienstleistungInOrdnung EisbG.Zugangsausnahmen.ohneAusnahme true false = false ∧ transparenzpflichten EisbG.Zugangsausnahmen.ohneAusnahme true = [.verbindlichkeitenGetrennt, .kontenFuehrung, .aufzeichnungen] ∧
    transparenzpflichten EisbG.Zugangsausnahmen.ohneAusnahme false = [] := by decide

/-! ## Auslagerung, mehrere Unternehmen, Kooperation (§§ 55g bis 55j) -/

/-- Wer beauftragt wird. -/
structure Auftragnehmer where
  istVerkehrsunternehmen : Bool
  kontrolliertVerkehrsunternehmen : Bool
  wirdVonVerkehrsunternehmenKontrolliert : Bool
  deriving DecidableEq, Repr

/-- § 55g Abs 1: Dürfen andere Funktionen ausgelagert werden? Keine Interessenkonflikte, Geschäftsgeheimnis gewahrt, schriftlicher Vertrag, geeignete Stelle, die weder Verkehrsunternehmen ist noch eines kontrolliert noch von einem kontrolliert wird.
    * @key 10011302/p55g/abs1/satz1
    * @key 10011302/p55g/abs1/satz2 -/
def funktionenAuslagerbar (interessenkonflikt geheimnisGewahrt geeignet schriftlich : Bool) (a : Auftragnehmer) : Bool :=
  !interessenkonflikt && geheimnisGewahrt && geeignet && schriftlich && !a.istVerkehrsunternehmen && !a.kontrolliertVerkehrsunternehmen && !a.wirdVonVerkehrsunternehmenKontrolliert

/-- § 55g Abs 2: Arbeiten (Ausbau, Instandhaltung, Erneuerung) dürfen an Verkehrsunternehmen oder an Unternehmen gehen, die ein solches kontrollieren oder von ihm kontrolliert werden.
    * @key 10011302/p55g/abs2/satz1
    * @key 10011302/p55g/abs2/z1
    * @key 10011302/p55g/abs2/z2 -/
def arbeitenAuslagerbar (interessenkonflikt geheimnisGewahrt schriftlich : Bool) (a : Auftragnehmer) : Wertung :=
  if interessenkonflikt || !geheimnisGewahrt || !schriftlich then .nein
  else if a.istVerkehrsunternehmen || a.kontrolliertVerkehrsunternehmen || a.wirdVonVerkehrsunternehmenKontrolliert then .ja
  else .offen

/-- Was nach einer Auslagerung gilt. -/
structure Auslagerungsfolgen where
  /-- Satz 1: Dem Vertrag fehlt eine ausreichende Aufsichtsbefugnis. -/
  vertragMangelhaft : Bool
  /-- Satz 2: Das Infrastrukturunternehmen haftet für den verschuldeten Schaden. -/
  haftetFuerSchaden : Bool
  /-- Satz 3: Es bleibt nach außen für seine Zuständigkeiten nach § 18 Abs 1 verantwortlich. -/
  nachAussenVerantwortlich : Bool
  deriving DecidableEq, Repr

/-- § 55g Abs 3: Aufsichtsbefugnis im Vertrag (Satz 1), Haftung des Infrastrukturunternehmens für verschuldete Schäden seiner Vertragspartner (Satz 2), endgültige Verantwortung nach außen (Satz 3).
    * @key 10011302/p55g/abs3/satz1
    * @key 10011302/p55g/abs3/satz2
    * @key 10011302/p55g/abs3/satz3 -/
def auslagerungsfolgen (ausreichendeAufsichtsbefugnis schadenVomVertragspartnerVerschuldet : Bool) : Auslagerungsfolgen :=
  ⟨!ausreichendeAufsichtsbefugnis, schadenVomVertragspartnerVerschuldet, true⟩

/-- § 55g Abs 4: Verträge nach Abs 1 und 2 sind binnen eines Monats nach Abschluss der Schienen-Control Kommission vorzulegen. Ebenso Kooperationsvereinbarungen nach § 55i.
    * @key 10011302/p55g/abs4
    * @key 10011302/p55i/t1/satz3 -/
def vorlageRechtzeitig (abschluss vorgelegt : Datum) : Wertung :=
  if Datum.lt vorgelegt abschluss then .offen else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate abschluss 1) vorgelegt

example : funktionenAuslagerbar false true true true ⟨false, false, false⟩ = true ∧ funktionenAuslagerbar true true true true ⟨false, false, false⟩ = false ∧
    funktionenAuslagerbar false false true true ⟨false, false, false⟩ = false ∧ funktionenAuslagerbar false true false true ⟨false, false, false⟩ = false ∧
    funktionenAuslagerbar false true true false ⟨false, false, false⟩ = false ∧ funktionenAuslagerbar false true true true ⟨true, false, false⟩ = false ∧
    funktionenAuslagerbar false true true true ⟨false, true, false⟩ = false ∧ funktionenAuslagerbar false true true true ⟨false, false, true⟩ = false ∧
    arbeitenAuslagerbar false true true ⟨true, false, false⟩ = .ja ∧ arbeitenAuslagerbar false true true ⟨false, true, false⟩ = .ja ∧
    arbeitenAuslagerbar false true true ⟨false, false, true⟩ = .ja ∧ arbeitenAuslagerbar false true true ⟨false, false, false⟩ = .offen ∧
    arbeitenAuslagerbar true true true ⟨true, false, false⟩ = .nein ∧ arbeitenAuslagerbar false false true ⟨true, false, false⟩ = .nein ∧
    arbeitenAuslagerbar false true false ⟨true, false, false⟩ = .nein ∧ auslagerungsfolgen true true = ⟨false, true, true⟩ ∧ auslagerungsfolgen false false = ⟨true, false, true⟩ := by decide

example : vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    vorlageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- Vorlage am Tag des Abschlusses ist rechtzeitig. -/
example : vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-- § 55h Abs 1: Dürfen Zuweisung, Entgelterhebung oder Verkehrsmanagement von mehreren Infrastrukturunternehmen wahrgenommen werden? Mit schriftlichem Kooperationsvertrag und nur, wenn alle den §§ 55c bis 55f genügen.
    * @key 10011302/p55h/abs1/satz1
    * @key 10011302/p55h/abs1/z1
    * @key 10011302/p55h/abs1/z2
    * @key 10011302/p55h/abs1/s1 -/
def mehrereUnternehmenZulaessig (schriftlicherKooperationsvertrag alleGenuegen55cBis55f : Bool) : Bool := schriftlicherKooperationsvertrag && alleGenuegen55cBis55f

/-- § 55h Abs 2: Ist es eine öffentlich-private Partnerschaft?
    * @key 10011302/p55h/abs2 -/
def istPpp (verbindlich mitOeffentlicherStelle anderesAlsHauptunternehmen bauOderFinanzierungOderBetrieb befristet : Bool) : Bool :=
  verbindlich && mitOeffentlicherStelle && anderesAlsHauptunternehmen && bauOderFinanzierungOderBetrieb && befristet

/-- Ergebnis der Prüfung einer Kooperationsvereinbarung nach § 55i. -/
structure Kooperationspruefung where
  /-- Satz 1: diskriminierungsfrei abgeschlossen. -/
  abschlussGesetzmaessig : Wertung
  /-- Satz 2: Die Kommission hat zur Beendigung zu raten. -/
  beendigungAnzuraten : Wertung
  deriving DecidableEq, Repr

/-- § 55i Satz 1 und 2: Kooperationsvereinbarungen mit Verkehrsunternehmen sind diskriminierungsfrei abzuschließen; in begründeten Fällen hat die Kommission zur Beendigung zu raten.
    * @key 10011302/p55i/t1/satz1
    * @key 10011302/p55i/t1/satz2 -/
def kooperationspruefung (diskriminierungsfrei begruendeterFall : Wertung) : Kooperationspruefung := ⟨diskriminierungsfrei, begruendeterFall⟩

/-- § 55j Abs 1: Das Haupteisenbahninfrastrukturunternehmen hat einmal pro Jahr mit den Fahrwegkapazitätsberechtigten zu koordinieren.
    * @key 10011302/p55j/abs1/satz1 -/
def koordinierungErfuellt (koordinierungenImJahr : Nat) : Bool := decide (1 ≤ koordinierungenImJahr)

/-- § 55j Abs 2 bis 4: Die Kommission ist einzuladen, ein Leitfaden nach Konsultation zu veröffentlichen und ein Überblick im Internet zu geben.
    * @key 10011302/p55j/abs2
    * @key 10011302/p55j/abs3
    * @key 10011302/p55j/abs4 -/
def koordinierungspflichtenErfuellt (kommissionEingeladen leitfadenNachKonsultation ueberblickImInternet : Bool) : Bool :=
  kommissionEingeladen && leitfadenNachKonsultation && ueberblickImInternet

example : mehrereUnternehmenZulaessig true true = true ∧ mehrereUnternehmenZulaessig false true = false ∧ mehrereUnternehmenZulaessig true false = false ∧
    istPpp true true true true true = true ∧ istPpp false true true true true = false ∧ istPpp true false true true true = false ∧ istPpp true true false true true = false ∧
    istPpp true true true false true = false ∧ istPpp true true true true false = false ∧ kooperationspruefung .ja .nein = ⟨.ja, .nein⟩ ∧ kooperationspruefung .nein .ja = ⟨.nein, .ja⟩ ∧
    koordinierungErfuellt 1 = true ∧ koordinierungErfuellt 0 = false ∧ koordinierungspflichtenErfuellt true true true = true ∧
    koordinierungspflichtenErfuellt false true true = false ∧ koordinierungspflichtenErfuellt true false true = false ∧ koordinierungspflichtenErfuellt true true false = false := by decide

end AustrianLawLean.EisbG.Unabhaengigkeit
