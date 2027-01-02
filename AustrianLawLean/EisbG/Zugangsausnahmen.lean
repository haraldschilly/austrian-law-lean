import AustrianLawLean.Grundlagen.Wertung

/-!
# Welche Pflichten der Regulierung für welche Bahn nicht gelten (§§ 54, 54a EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027, CC BY 4.0. § 54 (`NOR40263681`), § 54a (`NOR40216401`).

* **Zweck** (§ 54): wirtschaftliche und effiziente Nutzung der Schienenbahnen.
* **Ausnahmen** (§ 54a): für Stadt- und Regionalverkehr auf vernetzten Nebenbahnen, für kleine Güterbahnen, für regionale Personenbahnen und für Serviceeinrichtungen an Anschlussbahnen, jede nur für bestimmte Bestimmungen. Die Module zu den Pflichten rufen `ausgenommen` auf.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N`. Treffer: § 54 VwGH 21 (VfGH und Justiz 0); § 54a keine.
Die 21 betreffen den Zweck des 6. Teiles bei der Auslegung der Wettbewerbsaufsicht (2012/03/0087, 2013/03/0112, Ro 2015/03/0045, Ro 2019/03/0029, Ro 2020/03/0042, Ro 2021/03/0001) oder den früheren § 54 als Strafbestimmung (0297/62, 0641/62,
1107/77, 1119/62, 1230/62, 2071/62, 84/02/0255, 98/02/0191, 2001/11/0149). § 54 ist Programmsatz und hier nicht modelliert; für § 54a gibt es keine Rechtsprechung.

## Annahmen

* Bahnmerkmale (örtlich, regional, eigenständig, vernetzt, schwaches Verkehrsaufkommen, Alleinnutzung) sind Eingaben; Wertungen trifft der Aufrufer.
* Die Listen der Bestimmungen folgen dem Wortlaut der Absätze 2, 3, 4, 6, 8. „§§ 63 bis 64a“ umfasst die Paragraphen 63, 63a, 63b, 64 und 64a.
* Abs 2 und 3 nehmen die Bahn selbst aus, also jede Rolle; Abs 1 und 7 das Verkehrsunternehmen, Abs 5, 6 und 8 das Infrastrukturunternehmen, Abs 4 den Betreiber der Serviceeinrichtung (`Rolle`).
* Ist ein ganzer Paragraf ausgenommen, sind es auch seine Teile (§ 55c mit Abs 3 und Abs 4 Z 3 und 4, §§ 63 bis 64a mit § 63 Abs 5).
* Abs 3 setzt eine Entscheidung der Europäischen Kommission voraus (Schlussteil Satz 1); ohne sie gilt keine Ausnahme.

## Nicht modelliert

* @nicht-modelliert 10011302/p54a/abs3/s1/satz2: Zuständigkeit des Bundesministers, die Entscheidung der Kommission einzuholen; reine Behördenaufgabe.
* @nicht-modelliert 10011302/p54/t1/satz1: Zweckbestimmung des 6. Teiles, Programmsatz ohne Rechtsfolge.
* @nicht-modelliert 10011302/p54/z1: Programmatisches Ziel des Zwecks (Wettbewerb), ohne Rechtsfolge.
* @nicht-modelliert 10011302/p54/z2: Programmatisches Ziel des Zwecks (Markteintritt), ohne Rechtsfolge.
* @nicht-modelliert 10011302/p54/z3: Programmatisches Ziel des Zwecks (Zugang), ohne Rechtsfolge.
* @nicht-modelliert 10011302/p54/z4: Programmatisches Ziel des Zwecks (Überwachung), ohne Rechtsfolge.
* @nicht-modelliert 10011302/p54/z5: Programmatisches Ziel des Zwecks (integraler Taktfahrplan), ohne Rechtsfolge.
* @nicht-modelliert 10011302/p54/z6: Programmatisches Ziel des Zwecks (Fahrwegkapazität), ohne Rechtsfolge.
* @nicht-modelliert 10011302/p54/s1/satz1: Schlussworte des Zwecksatzes („zu gewährleisten“), Programmsatz.
* @nicht-modelliert 10011302/p54/s1/satz2: Redaktionelle Anmerkung des RIS zu Z 4, kein Rechtssatz.
* @nicht-modelliert 10011302/p54/s1/satz3: Redaktionelle Anmerkung des RIS, kein Rechtssatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 54a EisbG: welche Pflichten der Regulierung für Stadt-, Regional-, Güter- und Anschlussbahnen nicht gelten | `eisbg_anschlussbahn_service_befreiung`, `eisbg_ohne_kommission_keine_ausnahme`

namespace AustrianLawLean.EisbG.Zugangsausnahmen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Bestimmungen, von denen § 54a Ausnahmen kennt. -/
inductive Bestimmung where
  | s55Abs1a
  | s55Abs2bis5
  | s55aAbs3
  | s55aAbs4
  | s55b
  | s55c
  | s55cAbs3
  | s55cAbs4Z3und4
  | s55d
  | s55e
  | s55f
  | s58aAbs2
  | s58b
  | s59
  | s60
  | s62Abs2bis5
  | s62aAbs2bis5
  | s62bAbs2bis5
  | s63bis64a
  | s63Abs5
  | s65Abs2bis9
  | s65a
  | s65bAbs2bis4
  | s65cbis65f
  | s66Abs1Satz2
  | s67bis69a
  | s69b
  | s69c
  | s70
  | s70aAbs1und5
  | s70aAbs3
  | s71a
  | s73
  | s73aAbs1
  | s73aAbs2
  | s74
  | s74a
  deriving DecidableEq, Repr

/-- § 54a Abs 1: Erbringt ein Eisenbahnverkehrsunternehmen ausschließlich solche Dienste? -/
inductive Verkehrsprofil where
  /-- Z 1: nur Stadt-, Vorort- oder Regionalverkehr auf eigenständigen örtlichen oder regionalen, vernetzten Nebenbahnen. -/
  | stadtRegionalAufEigenstaendigenNebenbahnen
  /-- Z 2: nur auf vernetzten Nebenbahnen, die allein für Stadt- oder Vorortverkehr bestimmt sind. -/
  | nurAufStadtverkehrsNebenbahnen
  | anderes
  deriving DecidableEq, Repr

/-- § 54a Abs 1 samt Schlussteil: Ist das Unternehmen von § 55 Abs 2 bis 5 ausgenommen? Nicht, wenn ein Rechtsträger es direkt oder indirekt kontrolliert, der andere Verkehrsdienste erbringt oder integriert.
    * @key 10011302/p54a/abs1/satz1
    * @key 10011302/p54a/abs1/z1
    * @key 10011302/p54a/abs1/z2
    * @key 10011302/p54a/abs1/s1 -/
def ausgenommenAbs1 (p : Verkehrsprofil) (kontrolliertVonAnderemVerkehrsunternehmen : Bool) (b : Bestimmung) : Bool :=
  b == .s55Abs2bis5 && p != .anderes && !kontrolliertVonAnderemVerkehrsunternehmen

example : ausgenommenAbs1 .stadtRegionalAufEigenstaendigenNebenbahnen false .s55Abs2bis5 = true ∧ ausgenommenAbs1 .nurAufStadtverkehrsNebenbahnen false .s55Abs2bis5 = true ∧
    ausgenommenAbs1 .anderes false .s55Abs2bis5 = false ∧ ausgenommenAbs1 .nurAufStadtverkehrsNebenbahnen true .s55Abs2bis5 = false ∧
    ausgenommenAbs1 .nurAufStadtverkehrsNebenbahnen false .s55b = false := by decide

/-- § 54a Abs 2: Die Nebenbahn, für die die große Liste der Ausnahmen gilt. -/
inductive Nebenbahnprofil where
  /-- Z 1: örtliche oder regionale, eigenständige vernetzte Nebenbahn für Personenverkehrsdienste. -/
  | oertlichRegionalEigenstaendigPersonen
  /-- Z 2: nur für Personenverkehrsdienste im Stadt- oder Vorortverkehr bestimmt. -/
  | nurStadtVorortPersonen
  /-- Z 3: ausschließlich regionaler Güterverkehr eines einzigen Zugangsberechtigten; die Ausnahme gilt nur, solange kein anderer Fahrwegkapazität begehrt. -/
  | regionalerGueterverkehrEinziger (andererBegehrt : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- Die Bestimmungen, die § 54a Abs 2 aufzählt. -/
def inAbs2 : Bestimmung → Bool
  | .s55Abs1a | .s55aAbs3 | .s55b | .s55c | .s55d | .s55e | .s55f | .s59 | .s60 | .s62Abs2bis5 | .s62bAbs2bis5 | .s63bis64a | .s65Abs2bis9 | .s65a
  | .s65bAbs2bis4 | .s65cbis65f | .s66Abs1Satz2 | .s67bis69a | .s69c | .s70 | .s70aAbs3 | .s73aAbs1 | .s74 | .s74a => true
  | .s55Abs2bis5 | .s55aAbs4 | .s55cAbs3 | .s55cAbs4Z3und4 | .s58aAbs2 | .s58b | .s62aAbs2bis5 | .s63Abs5 | .s69b | .s70aAbs1und5 | .s71a | .s73 | .s73aAbs2 => false

/-- § 54a Abs 2: Ist die Bestimmung für diese Nebenbahn ausgenommen?
    * @key 10011302/p54a/abs2/satz1
    * @key 10011302/p54a/abs2/z1
    * @key 10011302/p54a/abs2/z2
    * @key 10011302/p54a/abs2/z3 -/
def ausgenommenAbs2 (p : Nebenbahnprofil) (b : Bestimmung) : Bool :=
  inAbs2 b && (match p with
    | .oertlichRegionalEigenstaendigPersonen | .nurStadtVorortPersonen => true
    | .regionalerGueterverkehrEinziger begehrt => !begehrt
    | .anderes => false)

example : ausgenommenAbs2 .oertlichRegionalEigenstaendigPersonen .s55b = true ∧ ausgenommenAbs2 .nurStadtVorortPersonen .s74 = true ∧
    ausgenommenAbs2 (.regionalerGueterverkehrEinziger false) .s55c = true ∧ ausgenommenAbs2 (.regionalerGueterverkehrEinziger true) .s55c = false ∧
    ausgenommenAbs2 .anderes .s55b = false ∧ ausgenommenAbs2 .nurStadtVorortPersonen .s58b = false ∧ ausgenommenAbs2 .nurStadtVorortPersonen .s55Abs2bis5 = false := by decide

/-- Die Liste des § 54a Abs 3 Z 2 (ohne § 55a Abs 3, 55e und 55f, und ohne 70a Abs 3). -/
def inAbs3Z2 : Bestimmung → Bool
  | .s55Abs1a | .s55b | .s55c | .s55d | .s59 | .s60 | .s62Abs2bis5 | .s62bAbs2bis5 | .s63bis64a | .s65Abs2bis9 | .s65a
  | .s65bAbs2bis4 | .s65cbis65f | .s66Abs1Satz2 | .s67bis69a | .s69c | .s70 | .s73aAbs1 | .s74 | .s74a => true
  | .s55Abs2bis5 | .s55aAbs3 | .s55aAbs4 | .s55e | .s55f | .s55cAbs3 | .s55cAbs4Z3und4 | .s58aAbs2 | .s58b | .s62aAbs2bis5 | .s63Abs5 | .s69b | .s70aAbs1und5 | .s70aAbs3 | .s71a | .s73 | .s73aAbs2 => false

/-- Die Art der vernetzten Nebenbahn für § 54a Abs 3. -/
inductive Nebenbahnart where
  | oertlich
  | regional
  | andere
  deriving DecidableEq, Repr

/-- § 54a Abs 3 samt Schlussteil Satz 1: Ausgenommen sind örtliche und regionale vernetzte Nebenbahnen von § 55a Abs 4 (Z 1) und örtliche von der Liste der Z 2, wenn sie nicht strategisch bedeutsam sind und die Europäische Kommission das entschieden hat.
    * @key 10011302/p54a/abs3/satz1
    * @key 10011302/p54a/abs3/z1
    * @key 10011302/p54a/abs3/z2
    * @key 10011302/p54a/abs3/s1/satz1 -/
def ausgenommenAbs3 (art : Nebenbahnart) (kommissionEntschieden : Bool) (b : Bestimmung) : Bool :=
  kommissionEntschieden && (match art with
    | .oertlich => b == .s55aAbs4 || inAbs3Z2 b
    | .regional => b == .s55aAbs4
    | .andere => false)

/-- **Ohne Entscheidung der Kommission keine Ausnahme nach Abs 3.** -/
theorem eisbg_ohne_kommission_keine_ausnahme (a : Nebenbahnart) (b : Bestimmung) : ausgenommenAbs3 a false b = false := by
  simp [ausgenommenAbs3]

example : ausgenommenAbs3 .oertlich true .s55aAbs4 = true ∧ ausgenommenAbs3 .oertlich true .s55c = true ∧ ausgenommenAbs3 .regional true .s55aAbs4 = true ∧
    ausgenommenAbs3 .regional true .s55c = false ∧ ausgenommenAbs3 .andere true .s55aAbs4 = false ∧ ausgenommenAbs3 .oertlich true .s55e = false := by decide

/-- § 54a Abs 3 Schlussteil Satz 3: Die Unterlage des Infrastrukturunternehmens ist in zweifacher Ausfertigung und begründet zur Verfügung zu stellen.
    * @key 10011302/p54a/abs3/s1/satz3 -/
def unterlageVollstaendig (ausfertigungen : Nat) (begruendet : Bool) : Bool := decide (2 ≤ ausfertigungen) && begruendet

example : unterlageVollstaendig 2 true = true ∧ unterlageVollstaendig 1 true = false ∧ unterlageVollstaendig 2 false = false := by decide

/-- § 54a Abs 4: Ist der Betreiber einer Serviceeinrichtung entlang einer Anschlussbahn ausgenommen? Nur, wenn das Anschlussbahnunternehmen selbst sie ausschließlich für die eigene Güterbeförderung nutzt.
    * @key 10011302/p54a/abs4 -/
def ausgenommenAbs4 (entlangAnschlussbahn vomAnschlussbahnUnternehmenSelbst nurEigeneGueter : Bool) (b : Bestimmung) : Bool :=
  entlangAnschlussbahn && vomAnschlussbahnUnternehmenSelbst && nurEigeneGueter &&
    (b == .s58aAbs2 || b == .s58b || b == .s62aAbs2bis5 || b == .s69b || b == .s70aAbs1und5 || b == .s71a || b == .s73 || b == .s73aAbs2 || b == .s74 || b == .s74a)

/-- **Eigene Güterbeförderung:** Die eigene Serviceeinrichtung der Anschlussbahn ist etwa vom Zugang nach § 58b frei, nicht aber, wenn auch Fremde sie nutzen. -/
theorem eisbg_anschlussbahn_service_befreiung :
    ausgenommenAbs4 true true true .s58b = true ∧ ausgenommenAbs4 true true false .s58b = false ∧ ausgenommenAbs4 true false true .s58b = false ∧
    ausgenommenAbs4 false true true .s58b = false := by decide

example : ausgenommenAbs4 true true true .s58aAbs2 = true ∧ ausgenommenAbs4 true true true .s62aAbs2bis5 = true ∧ ausgenommenAbs4 true true true .s69b = true ∧
    ausgenommenAbs4 true true true .s70aAbs1und5 = true ∧ ausgenommenAbs4 true true true .s71a = true ∧ ausgenommenAbs4 true true true .s73 = true ∧
    ausgenommenAbs4 true true true .s73aAbs2 = true ∧ ausgenommenAbs4 true true true .s74 = true ∧ ausgenommenAbs4 true true true .s74a = true ∧
    ausgenommenAbs4 true true true .s55b = false := by decide

/-- § 54a Abs 5 Satz 1: Solange das Infrastrukturunternehmen die Aufgaben der Zuweisungsstelle und der entgelterhebenden Stelle vertraglich an die Schieneninfrastruktur-Dienstleistungsgesellschaft oder eine andere geeignete Stelle übertragen hat, ist es von § 55c Abs 3 und Abs 4 Z 3 und 4 befreit.
    * @key 10011302/p54a/abs5/satz1 -/
def ausgenommenAbs5 (zuweisungUebertragen entgelterhebungUebertragen : Bool) (b : Bestimmung) : Bool :=
  zuweisungUebertragen && entgelterhebungUebertragen && (b == .s55cAbs3 || b == .s55cAbs4Z3und4)

example : ausgenommenAbs5 true true .s55cAbs3 = true ∧ ausgenommenAbs5 true true .s55cAbs4Z3und4 = true ∧ ausgenommenAbs5 true false .s55cAbs3 = false ∧
    ausgenommenAbs5 false true .s55cAbs3 = false ∧ ausgenommenAbs5 true true .s55d = false := by decide

/-- Die Merkmale der Güterbahn nach § 54a Abs 6 und der Personenbahn nach Abs 8. -/
structure Guetermerkmale where
  /-- Z 1: ausschließlich eine lokale vernetzte Nebenbahn mit schwachem Verkehrsaufkommen. -/
  lokalSchwachVerkehr : Bool
  laengeKm : Nat
  /-- Z 2: hauptsächlich Güterverkehr zwischen Hauptbahn und Abfahrts- oder Bestimmungsort, begrenzt auch Personenverkehr. -/
  hauptsaechlichGueter : Bool
  /-- Z 3: nur von einem einzigen Güterverkehrsunternehmen genutzt. -/
  einzigesUnternehmen : Bool
  /-- Z 3: Zuweisungs- und entgelterhebende Stelle nicht von einem Eisenbahnverkehrsunternehmen kontrolliert. -/
  stellenUnabhaengig : Bool
  deriving DecidableEq, Repr

/-- § 54a Abs 6: Liegen die Voraussetzungen des kleinen Güterbahnnetzes vor?
    * @key 10011302/p54a/abs6/satz1
    * @key 10011302/p54a/abs6/z1
    * @key 10011302/p54a/abs6/z2
    * @key 10011302/p54a/abs6/z3 -/
def guetermerkmaleErfuellt (m : Guetermerkmale) : Bool :=
  m.lokalSchwachVerkehr && decide (m.laengeKm ≤ 100) && m.hauptsaechlichGueter && (m.einzigesUnternehmen || m.stellenUnabhaengig)

/-- § 54a Abs 6: Ist die Bestimmung für das Infrastrukturunternehmen ausgenommen? -/
def ausgenommenAbs6 (m : Guetermerkmale) (b : Bestimmung) : Bool :=
  guetermerkmaleErfuellt m &&
    (b == .s55Abs1a || b == .s55b || b == .s55c || b == .s55d || b == .s55e || b == .s55f || b == .s62Abs2bis5 || b == .s62bAbs2bis5)

/-- Muster: eine Güterbahn mit 100 km. -/
def musterGueterbahn : Guetermerkmale := ⟨true, 100, true, true, false⟩

example : ausgenommenAbs6 musterGueterbahn .s55b = true ∧ ausgenommenAbs6 { musterGueterbahn with laengeKm := 101 } .s55b = false ∧
    ausgenommenAbs6 { musterGueterbahn with lokalSchwachVerkehr := false } .s55b = false ∧ ausgenommenAbs6 { musterGueterbahn with hauptsaechlichGueter := false } .s55b = false ∧
    ausgenommenAbs6 { musterGueterbahn with einzigesUnternehmen := false } .s55b = false ∧
    ausgenommenAbs6 { musterGueterbahn with einzigesUnternehmen := false, stellenUnabhaengig := true } .s55b = true ∧ ausgenommenAbs6 musterGueterbahn .s55Abs1a = true ∧
    ausgenommenAbs6 musterGueterbahn .s55c = true ∧ ausgenommenAbs6 musterGueterbahn .s55d = true ∧ ausgenommenAbs6 musterGueterbahn .s55e = true ∧
    ausgenommenAbs6 musterGueterbahn .s55f = true ∧ ausgenommenAbs6 musterGueterbahn .s62Abs2bis5 = true ∧ ausgenommenAbs6 musterGueterbahn .s62bAbs2bis5 = true ∧
    ausgenommenAbs6 musterGueterbahn .s74 = false := by decide

/-- § 54a Abs 7: Ist das einzige Güterverkehrsunternehmen auf einer solchen Bahn von § 63 Abs 5 und § 74a ausgenommen? Bis ein weiterer Fahrwegkapazitätsberechtigter für Güterverkehr Kapazität begehrt.
    * @key 10011302/p54a/abs7 -/
def ausgenommenAbs7 (m : Guetermerkmale) (weitererBegehrtGueterkapazitaet : Bool) (b : Bestimmung) : Bool :=
  guetermerkmaleErfuellt m && m.einzigesUnternehmen && !weitererBegehrtGueterkapazitaet && (b == .s63Abs5 || b == .s74a)

example : ausgenommenAbs7 musterGueterbahn false .s63Abs5 = true ∧ ausgenommenAbs7 musterGueterbahn false .s74a = true ∧ ausgenommenAbs7 musterGueterbahn true .s63Abs5 = false ∧
    ausgenommenAbs7 { musterGueterbahn with einzigesUnternehmen := false, stellenUnabhaengig := true } false .s74a = false ∧ ausgenommenAbs7 musterGueterbahn false .s74 = false := by decide

/-- Die Merkmale der Personenbahn nach § 54a Abs 8. -/
structure Personenmerkmale where
  /-- Z 1: ausschließlich eine regionale vernetzte Nebenbahn mit schwachem Verkehrsaufkommen. -/
  regionalSchwachVerkehr : Bool
  /-- Z 2: hauptsächlich regionaler Personenverkehr eines einzigen Unternehmens. -/
  einPersonenverkehrsunternehmen : Bool
  /-- Z 3: Dieses ist nicht das etablierte Eisenbahnverkehrsunternehmen der Republik Österreich. -/
  nichtEtabliert : Bool
  /-- Z 4: Es ist von Güterverkehrsunternehmen unabhängig. -/
  unabhaengigVonGueterverkehr : Bool
  /-- Z 5: Noch kein weiterer Fahrwegkapazitätsberechtigter begehrt Personenkapazität. -/
  keinWeitererBegehrt : Bool
  deriving DecidableEq, Repr

/-- § 54a Abs 8: Ist die Bestimmung für das Infrastrukturunternehmen ausgenommen?
    * @key 10011302/p54a/abs8/satz1
    * @key 10011302/p54a/abs8/z1
    * @key 10011302/p54a/abs8/z2
    * @key 10011302/p54a/abs8/z3
    * @key 10011302/p54a/abs8/z4
    * @key 10011302/p54a/abs8/z5 -/
def ausgenommenAbs8 (m : Personenmerkmale) (b : Bestimmung) : Bool :=
  m.regionalSchwachVerkehr && m.einPersonenverkehrsunternehmen && m.nichtEtabliert && m.unabhaengigVonGueterverkehr && m.keinWeitererBegehrt &&
    (b == .s55Abs1a || b == .s55c || b == .s55d || b == .s55e || b == .s55f || b == .s62Abs2bis5 || b == .s62bAbs2bis5)

/-- Muster: eine regionale Personenbahn. -/
def musterPersonenbahn : Personenmerkmale := ⟨true, true, true, true, true⟩

example : ausgenommenAbs8 musterPersonenbahn .s55c = true ∧ ausgenommenAbs8 musterPersonenbahn .s55b = false ∧ ausgenommenAbs8 { musterPersonenbahn with regionalSchwachVerkehr := false } .s55c = false ∧
    ausgenommenAbs8 { musterPersonenbahn with einPersonenverkehrsunternehmen := false } .s55c = false ∧ ausgenommenAbs8 { musterPersonenbahn with nichtEtabliert := false } .s55c = false ∧
    ausgenommenAbs8 { musterPersonenbahn with unabhaengigVonGueterverkehr := false } .s55c = false ∧ ausgenommenAbs8 { musterPersonenbahn with keinWeitererBegehrt := false } .s55c = false ∧
    ausgenommenAbs8 musterPersonenbahn .s55Abs1a = true ∧ ausgenommenAbs8 musterPersonenbahn .s55d = true ∧ ausgenommenAbs8 musterPersonenbahn .s55e = true ∧
    ausgenommenAbs8 musterPersonenbahn .s55f = true ∧ ausgenommenAbs8 musterPersonenbahn .s62Abs2bis5 = true ∧ ausgenommenAbs8 musterPersonenbahn .s62bAbs2bis5 = true := by decide

/-- Alle Ausnahmen zusammen: das Profil einer Bahn und ihrer Unternehmen. -/
structure Profil where
  verkehr : Verkehrsprofil
  kontrolliertVonAnderemVerkehrsunternehmen : Bool
  nebenbahn : Nebenbahnprofil
  art : Nebenbahnart
  kommissionEntschieden : Bool
  serviceAnAnschlussbahn : Bool
  zuweisungUndEntgeltUebertragen : Bool
  gueterbahn : Guetermerkmale
  weitererBegehrtGueterkapazitaet : Bool
  personenbahn : Personenmerkmale
  deriving DecidableEq, Repr

/-- Ein Profil ohne jede Ausnahme. -/
def ohneAusnahme : Profil :=
  ⟨.anderes, false, .anderes, .andere, false, false, false, ⟨false, 0, false, false, false⟩, false, ⟨false, false, false, false, false⟩⟩

/-- `ohneAusnahme` setzt jedes Merkmal auf den Wert, mit dem keine Ausnahme greift. -/
example : ohneAusnahme.verkehr = .anderes ∧ ohneAusnahme.kontrolliertVonAnderemVerkehrsunternehmen = false ∧ ohneAusnahme.nebenbahn = .anderes ∧
    ohneAusnahme.art = .andere ∧ ohneAusnahme.kommissionEntschieden = false ∧ ohneAusnahme.serviceAnAnschlussbahn = false ∧
    ohneAusnahme.zuweisungUndEntgeltUebertragen = false ∧ ohneAusnahme.gueterbahn = ⟨false, 0, false, false, false⟩ ∧
    ohneAusnahme.weitererBegehrtGueterkapazitaet = false ∧ ohneAusnahme.personenbahn = ⟨false, false, false, false, false⟩ := by decide

/-- In welcher Rolle ein Unternehmen nach seiner Pflicht fragt. -/
inductive Rolle where
  | infrastruktur
  | verkehr
  | serviceeinrichtung
  deriving DecidableEq, Repr

/-- Ist genau diese Bestimmung in einem der Absätze für diese Rolle aufgezählt? -/
def aufgezaehlt (p : Profil) (r : Rolle) (b : Bestimmung) : Bool :=
  ausgenommenAbs2 p.nebenbahn b || ausgenommenAbs3 p.art p.kommissionEntschieden b ||
    (match r with
     | .verkehr => ausgenommenAbs1 p.verkehr p.kontrolliertVonAnderemVerkehrsunternehmen b || ausgenommenAbs7 p.gueterbahn p.weitererBegehrtGueterkapazitaet b
     | .infrastruktur => ausgenommenAbs5 p.zuweisungUndEntgeltUebertragen p.zuweisungUndEntgeltUebertragen b || ausgenommenAbs6 p.gueterbahn b || ausgenommenAbs8 p.personenbahn b
     | .serviceeinrichtung => ausgenommenAbs4 p.serviceAnAnschlussbahn p.serviceAnAnschlussbahn p.serviceAnAnschlussbahn b)

/-- § 54a: Ist die Bestimmung für dieses Profil in dieser Rolle ausgenommen? Eine der Ausnahmen genügt, auch die des ganzen Paragrafen. -/
def ausgenommen (p : Profil) (r : Rolle) (b : Bestimmung) : Bool :=
  aufgezaehlt p r b || (match b with
    | .s55cAbs3 | .s55cAbs4Z3und4 => aufgezaehlt p r .s55c
    | .s63Abs5 => aufgezaehlt p r .s63bis64a
    | _ => false)

example : ausgenommen ohneAusnahme .infrastruktur .s55b = false ∧ ausgenommen { ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .infrastruktur .s55b = true ∧
    ausgenommen { ohneAusnahme with verkehr := .nurAufStadtverkehrsNebenbahnen } .verkehr .s55Abs2bis5 = true ∧
    ausgenommen { ohneAusnahme with art := .oertlich, kommissionEntschieden := true } .infrastruktur .s55aAbs4 = true ∧
    ausgenommen { ohneAusnahme with serviceAnAnschlussbahn := true } .serviceeinrichtung .s58b = true ∧
    ausgenommen { ohneAusnahme with zuweisungUndEntgeltUebertragen := true } .infrastruktur .s55cAbs3 = true ∧
    ausgenommen { ohneAusnahme with gueterbahn := musterGueterbahn } .infrastruktur .s55f = true ∧
    ausgenommen { ohneAusnahme with gueterbahn := musterGueterbahn } .verkehr .s74a = true ∧
    ausgenommen { ohneAusnahme with personenbahn := musterPersonenbahn } .infrastruktur .s55d = true := by decide

/-- Die Ausnahme hilft nur der genannten Rolle: § 74a entfällt für das einzige Güterverkehrsunternehmen, nicht für das Infrastrukturunternehmen. -/
example : ausgenommen { ohneAusnahme with gueterbahn := musterGueterbahn } .infrastruktur .s74a = false ∧
    ausgenommen { ohneAusnahme with serviceAnAnschlussbahn := true } .verkehr .s74 = false ∧
    ausgenommen { ohneAusnahme with verkehr := .nurAufStadtverkehrsNebenbahnen } .infrastruktur .s55Abs2bis5 = false ∧
    ausgenommen { ohneAusnahme with personenbahn := musterPersonenbahn } .verkehr .s55d = false ∧
    ausgenommen { ohneAusnahme with gueterbahn := musterGueterbahn } .verkehr .s55f = false := by decide

/-- Der ganze Paragraf umfasst seine Teile. -/
example : ausgenommen { ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .infrastruktur .s55cAbs3 = true ∧
    ausgenommen { ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .infrastruktur .s55cAbs4Z3und4 = true ∧
    ausgenommen { ohneAusnahme with nebenbahn := .nurStadtVorortPersonen } .verkehr .s63Abs5 = true ∧
    ausgenommen ohneAusnahme .infrastruktur .s55cAbs3 = false ∧ ausgenommen ohneAusnahme .verkehr .s63Abs5 = false := by decide

end AustrianLawLean.EisbG.Zugangsausnahmen
