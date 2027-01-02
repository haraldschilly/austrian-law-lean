import AustrianLawLean.EisbG.Bauartgenehmigung
import AustrianLawLean.EisbG.Genehmigung

/-!
# Betriebsbewilligung, Betriebsaussetzung und genehmigungsfreie Vorhaben (§§ 34 bis 36 EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 34 (`NOR40078974`), § 34a (`NOR40078975`), § 34b (`NOR40078976`), § 35 (`NOR40134558`), § 35a (`NOR40263682`), § 36 (`NOR40228453`).

* **Inbetriebnehmen** darf man Anlagen mit Baugenehmigung und Fahrzeuge mit Bauartgenehmigung erst mit Betriebsbewilligung; Anträge brauchen bei Anlagen eine Prüfbescheinigung.
* **Fahrzeuge** können unter der Bedingung einer Erprobung bewilligt werden.
* **Betriebsaussetzung zur Erprobung** gibt es höchstens für fünf Jahre.
* **Ohne Bauartgenehmigung** sind kleine Umbauten an Fahrzeugen, Kleinstfahrzeuge in gesperrten Bereichen, bestimmte Fahrten (Probe-, Überstellungs-, Ausbildungsfahrten) und Sicherungstechnik nach europäischen Vorgaben.

§ 34 Abs 1, § 35 Abs 1 und § 36 Abs 1 für Bauten rechnet `EisbG/Genehmigung.lean`.

## Rechtsprechung

Abfrage am 2. Jänner 2027, RIS-Rechtssätze zu den Normen `EisenbahnG 1957 §34` (VwGH 153 Treffer, VfGH 3), `§34a` (1), `§34b` (4), `§35` (191, VfGH 2), `§35a` (keine), `§36` (59) und `EisbG §…` (OGH, keine). Die Rechtssätze dieser Treffer sind gelesen. Der Großteil betrifft die §§ 34 bis 36 in der Fassung vor der Novelle BGBl I 125/2006 (Bauverhandlung, Baugenehmigung, Parteien), heute §§ 31 bis 31h; dazu `EisbG/Baugenehmigung.lean`.

* **Gegenstand** (VwGH 2010/03/0100, `ECLI:AT:VWGH:2013:2010030100.X01`): Im Verfahren zur Betriebsbewilligung »bestimmt in erster Linie der Antragsteller, was Gegenstand dieses Verfahrens ist«. Bau- und Betriebsbewilligung sind zwei verschiedene Bewilligungen (X02).
* **Prüfbescheinigung** (VwGH 2010/03/0100, `ECLI:AT:VWGH:2013:2010030100.X03`): Ausstellen dürfen sie die Personen und Einrichtungen des § 31a Abs 2 (`antragVollstaendig`).
* **Sicherer Betrieb** (VwGH 2010/03/0100, `ECLI:AT:VWGH:2013:2010030100.X05`): Zu beurteilen ist nicht ein noch tolerierbares Restrisiko, sondern wieweit ein sicherer Betrieb gewährleistet ist. Das ist eine Rechtsfrage der Behörde, Sachverständige liefern die Tatsachen (X06).
* **Genehmigungsfrei heißt nicht ohne Arbeitnehmerschutz** (VwGH Ra 2023/03/0140, `ECLI:AT:VWGH:2024:RA2023030140.L02`): Die Vorschriften sind auch bei Vorhaben nach § 36 zu beachten, und Schutzmaßnahmen können nach § 94 ASchG vorgeschrieben werden (nicht gerechnet).

Nicht übernommen: Entscheidungen zum Baugenehmigungsverfahren und zu den Einwendungen dort, zur Enteignung und Rückübereignung, zu Wasserrecht, UVP, Trassenverordnung, Eisenbahnkreuzungen, Landesrecht, aufschiebender Wirkung und Zustellung sowie zur Seilbahn; sie betreffen keine hier gerechnete Frage.

## Annahmen

* § 240 Abs 8 bis 10: Vor der Kundmachung der Novelle BGBl I 125/2006 erteilte Genehmigungen nach § 36 Abs 2 oder 3 der damaligen Fassung gelten als Baugenehmigungen oder Bauartgenehmigungen; wer sich darauf stützt, gibt die Genehmigung als erteilt ein.
* § 240 Abs 18: § 36 Abs 1 gilt auch für Bauten, Veränderungen und Abtragungen, die vor dieser Kundmachung entgegen dem Gesetz ohne Baugenehmigung durchgeführt wurden, auch ohne Leitung einer Verzeichnisperson (`baugenehmigungAlterBau`).
* § 35 Abs 2 Satz 2 (gleichwertige Erprobung im Zulassungsstaat) sagt nicht, ob auch hier keine Sicherheitsbedenken bestehen dürfen. Bestehen solche oder ist das ungeklärt, gibt `fahrzeugbewilligung` `offen`.

## Nicht modelliert

* @nicht-modelliert 10011302/p35a/abs3/satz4: Evaluation und Berichtspflicht kann der Bescheid vorsehen; das Gesetz nennt dafür keine Voraussetzung.
* @nicht-modelliert 10011302/p36/abs2: Verordnungsermächtigung zur näheren Bezeichnung freier Vorhaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 36 EisbG: Betriebsbewilligung für Anlagen und Fahrzeuge, Betriebsaussetzung, genehmigungsfreie Inbetriebnahmen und Fahrten | `eisbg_betriebsaussetzung_hoechstens_fuenf_jahre`, `eisbg_ueberstellung_nur_mit_leitung_und_vorkehrungen`

namespace AustrianLawLean.EisbG.Betriebsbewilligung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open EisbG.Baugenehmigung (Gutachter sachverstaendiger)
open EisbG.Genehmigung (Vorhaben Pflicht)

/-! ## Erforderlichkeit und Verbindung (§§ 34, 34a) -/

/-- Anlage oder Fahrzeug. -/
inductive Gegenstand where
  /-- Eisenbahnanlage oder nicht ortsfeste eisenbahnsicherungstechnische Einrichtung, neu oder verändert. -/
  | anlage
  /-- Schienenfahrzeug: neu, verändert oder gebraucht ausländisch. -/
  | fahrzeug
  deriving DecidableEq, Repr

/-- § 34 Abs 1 und 2: Braucht die Inbetriebnahme eine Betriebsbewilligung? Für Anlagen zählt die erteilte Baugenehmigung, für Fahrzeuge die erteilte Bauartgenehmigung.
    * @key 10011302/p34/abs2 -/
def bewilligungNoetig (g : Gegenstand) (baugenehmigungErteilt bauartgenehmigungErteilt : Bool) : Bool :=
  match g with
  | .anlage => EisbG.Genehmigung.betriebsbewilligungErforderlich baugenehmigungErteilt
  | .fahrzeug => bauartgenehmigungErteilt

example : bewilligungNoetig .anlage true false = true ∧ bewilligungNoetig .anlage false true = false ∧ bewilligungNoetig .fahrzeug false true = true ∧
    bewilligungNoetig .fahrzeug true false = false := by decide

/-- Womit die Behörde die Betriebsbewilligung verbinden kann. -/
inductive Verbindung where
  | mitBaugenehmigung
  | mitBauartgenehmigung
  /-- § 34a gibt die Verbindung nicht (Bedenken). -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 34a: Verbinden kann die Behörde, wenn vom Standpunkt der Sicherheit und Ordnung keine Bedenken bestehen. „Kann“: Ob sie es tut, ist damit nicht entschieden.
    * @key 10011302/p34a/t1/satz1
    * @key 10011302/p34a/z1
    * @key 10011302/p34a/z2 -/
def verbindungMoeglich (g : Gegenstand) (bedenken : Wertung) : Verbindung :=
  match bedenken, g with
  | .nein, .anlage => .mitBaugenehmigung
  | .nein, .fahrzeug => .mitBauartgenehmigung
  | .ja, _ => .keine
  | .offen, _ => .offen

example : verbindungMoeglich .anlage .nein = .mitBaugenehmigung ∧ verbindungMoeglich .fahrzeug .nein = .mitBauartgenehmigung ∧
    verbindungMoeglich .anlage .ja = .keine ∧ verbindungMoeglich .fahrzeug .offen = .offen := by decide

/-! ## Antrag (§ 34b) -/

/-- Womit belegt wird, dass die Anlage der Baugenehmigung entspricht. -/
inductive Nachweis where
  /-- Prüfbescheinigung eines Sachverständigen im Sinne des § 31a Abs 2. -/
  | pruefbescheinigung (pruefer : Gutachter) (mitPlanungBetraut : Bool) (zweifel : Wertung)
  /-- Erklärung einer im Verzeichnis nach § 40 geführten Person; `unterIhrerLeitung`: die Anlage wurde unter ihrer Leitung ausgeführt. -/
  | erklaerungVerzeichnisperson (unterIhrerLeitung : Bool)
  deriving DecidableEq, Repr

/-- § 34b: Genügt der Nachweis für den Antrag auf Betriebsbewilligung einer Anlage? Aus ihm muss ersichtlich sein, **ob** die Anlage der Baugenehmigung entspricht (`obEntsprichtErsichtlich`); dass sie entspricht, verlangt erst § 35 Abs 1. Ohne Antrag keine Bewilligung.
    * @key 10011302/p34b/t1/satz1
    * @key 10011302/p34b/t1/satz2
    * @key 10011302/p34b/t1/satz3
    * @key 10011302/p34b/t1/satz4 -/
def antragVollstaendig (beantragt obEntsprichtErsichtlich : Bool) (n : Nachweis) : Wertung :=
  und (.ofBool (beantragt && obEntsprichtErsichtlich))
    (match n with
     | .pruefbescheinigung p b z => sachverstaendiger p b z
     | .erklaerungVerzeichnisperson l => .ofBool l)

example : antragVollstaendig true true (.pruefbescheinigung .anstaltBundLand false .nein) = .ja ∧
    antragVollstaendig true true (.pruefbescheinigung .anstaltBundLand true .nein) = .nein ∧
    antragVollstaendig true true (.erklaerungVerzeichnisperson true) = .ja ∧ antragVollstaendig true true (.erklaerungVerzeichnisperson false) = .nein ∧
    antragVollstaendig false true (.erklaerungVerzeichnisperson true) = .nein ∧ antragVollstaendig true false (.erklaerungVerzeichnisperson true) = .nein := by
  decide

/-! ## Betriebsbewilligung für Fahrzeuge (§ 35 Abs 2) -/

/-- Wie die Bewilligung für ein Fahrzeug erteilt werden kann. -/
inductive Fahrzeugbewilligung where
  /-- Unter der aufschiebenden Bedingung der Erklärung einer Verzeichnisperson über Erprobung und Übereinstimmung mit der Bauartgenehmigung; „kann“. -/
  | unterAufschiebenderBedingung
  /-- Ohne weiteres („kann“), weil im Zulassungsstaat gleichwertig erprobt. -/
  | ohneWeiteres
  /-- Nach der Lage des Falles prüfen, ob das Fahrzeug der Bauartgenehmigung entspricht. -/
  | pruefungImEinzelfall
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 2: Welcher Weg steht offen? `keineSicherheitsbedenken` ist Voraussetzung für die bedingte Erteilung; ob auch für die Erteilung ohne weiteres, sagt das Gesetz nicht.
    * @key 10011302/p35/abs2/satz1
    * @key 10011302/p35/abs2/satz2
    * @key 10011302/p35/abs2/satz3 -/
def fahrzeugbewilligung (keineSicherheitsbedenken : Wertung) (gebrauchtAuslaendisch gleichwertigImZulassungsstaatErprobt : Bool) : Fahrzeugbewilligung :=
  if gebrauchtAuslaendisch && gleichwertigImZulassungsstaatErprobt then (if keineSicherheitsbedenken = .ja then .ohneWeiteres else .offen) else
  match keineSicherheitsbedenken with
  | .ja => .unterAufschiebenderBedingung
  | .nein => .pruefungImEinzelfall
  | .offen => .offen

example : fahrzeugbewilligung .ja false false = .unterAufschiebenderBedingung ∧ fahrzeugbewilligung .ja true false = .unterAufschiebenderBedingung ∧
    fahrzeugbewilligung .ja true true = .ohneWeiteres ∧ fahrzeugbewilligung .nein true true = .offen ∧ fahrzeugbewilligung .nein false true = .pruefungImEinzelfall ∧
    fahrzeugbewilligung .offen false false = .offen := by decide

/-! ## Betriebsaussetzung (§ 35a) -/

/-- Der Antrag auf Betriebsaussetzung. -/
structure Aussetzungsantrag where
  /-- Gestellt ist er von dem Infrastrukturunternehmen, das die Bahn oder den Streckenteil betreibt. -/
  vomBetreibendenInfrastrukturunternehmen : Bool
  /-- Die Aussetzung dient der zeitlich befristeten Erprobung von Anlagen, nicht ortsfester Sicherungstechnik oder Schienenfahrzeugen. -/
  zurErprobung : Bool
  /-- Sicherheit, Ordnung oder Arbeitnehmerschutz stehen entgegen. -/
  sicherheitEntgegen : Wertung
  /-- Öffentliche Verkehrsinteressen stehen entgegen. -/
  verkehrsinteressenEntgegen : Wertung
  /-- Dauer in Monaten. -/
  monate : Nat
  deriving DecidableEq, Repr

/-- § 35a Abs 1, 2 und 4 Satz 1: Kann die Behörde die Betriebsaussetzung genehmigen? `nein`, wenn nicht der Betreiber beantragt, es nicht um eine Erprobung geht, mehr als fünf Jahre oder Sicherheit oder Verkehrsinteressen entgegenstehen; sonst Ermessen (`offen`).
    * @key 10011302/p35a/abs1/satz1
    * @key 10011302/p35a/abs2
    * @key 10011302/p35a/abs4/satz1 -/
def genehmigbar (a : Aussetzungsantrag) : Wertung :=
  if !a.vomBetreibendenInfrastrukturunternehmen || !a.zurErprobung || decide (60 < a.monate) || oder a.sicherheitEntgegen a.verkehrsinteressenEntgegen = .ja then .nein else .offen

/-- Antrag, dem nichts entgegensteht. -/
def musterAntrag : Aussetzungsantrag := ⟨true, true, .nein, .nein, 60⟩

/-- **Höchstens fünf Jahre:** 60 Monate sind nach Ermessen möglich, 61 nicht. -/
theorem eisbg_betriebsaussetzung_hoechstens_fuenf_jahre :
    genehmigbar musterAntrag = .offen ∧ genehmigbar { musterAntrag with monate := 61 } = .nein ∧
    genehmigbar { musterAntrag with vomBetreibendenInfrastrukturunternehmen := false } = .nein ∧
    genehmigbar { musterAntrag with zurErprobung := false } = .nein ∧
    genehmigbar { musterAntrag with sicherheitEntgegen := .ja } = .nein ∧ genehmigbar { musterAntrag with verkehrsinteressenEntgegen := .ja } = .nein ∧
    genehmigbar { musterAntrag with verkehrsinteressenEntgegen := .offen } = .offen := by decide

/-- § 35a Abs 1 Satz 2: Gelten die Bestimmungen für den aufrechten Eisenbahnbetrieb? Nicht, solange der Zeitpunkt in eine genehmigte Betriebsaussetzung zur Erprobung fällt.
    * @key 10011302/p35a/abs1/satz2 -/
def bestimmungenAufrechterBetriebGelten (aussetzungGenehmigt zeitpunktInDerAussetzung : Bool) : Bool := !(aussetzungGenehmigt && zeitpunktInDerAussetzung)

example : bestimmungenAufrechterBetriebGelten true true = false ∧ bestimmungenAufrechterBetriebGelten true false = true ∧
    bestimmungenAufrechterBetriebGelten false true = true := by decide

/-- Was im Antrag darzulegen ist. -/
inductive Antragsangabe where
  | zweck
  | ausmass
  | oertlicheLage
  | zeitlicheLage
  /-- Nachweise, dass die Vorkehrungen Sicherheit und Arbeitnehmerschutz gewährleisten und Verkehrsinteressen nicht entgegenstehen. -/
  | nachweise
  deriving DecidableEq, Repr

/-- § 35a Abs 3 Satz 1 und 2: Was fehlt?
    * @key 10011302/p35a/abs3/satz1
    * @key 10011302/p35a/abs3/satz2 -/
def fehlendeAngaben (vorhanden : List Antragsangabe) : List Antragsangabe :=
  [.zweck, .ausmass, .oertlicheLage, .zeitlicheLage, .nachweise].filter (fun a => !vorhanden.contains a)

example : fehlendeAngaben [] = [.zweck, .ausmass, .oertlicheLage, .zeitlicheLage, .nachweise] ∧
    fehlendeAngaben [.zweck, .ausmass, .oertlicheLage, .zeitlicheLage] = [.nachweise] ∧
    fehlendeAngaben [.zweck, .ausmass, .oertlicheLage, .zeitlicheLage, .nachweise] = [] := by decide

/-- Was die Behörde bei der Bewilligung über die geplanten Vorkehrungen hinaus zu tun hat. -/
inductive Zusatzanordnung where
  | auflagenOderBedingungenAnordnen
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- § 35a Abs 3 Satz 3: Aus Sicht der Behörde erforderliche weitere Vorkehrungen hat sie als Auflagen oder Bedingungen anzuordnen.
    * @key 10011302/p35a/abs3/satz3 -/
def zusatzanordnung (weitereVorkehrungenErforderlich : Wertung) : Zusatzanordnung :=
  match weitereVorkehrungenErforderlich with
  | .ja => .auflagenOderBedingungenAnordnen
  | .nein => .keinePflicht
  | .offen => .offen

example : zusatzanordnung .ja = .auflagenOderBedingungenAnordnen ∧ zusatzanordnung .nein = .keinePflicht ∧ zusatzanordnung .offen = .offen := by decide

/-- Was nachträglich zu geschehen hat. -/
inductive Nachtrag where
  | nichtsAngeordnet
  | auflagenErteilen
  /-- Genehmigung vor Fristablauf aufheben. -/
  | aufheben
  | offen
  deriving DecidableEq, Repr

/-- § 35a Abs 4 Satz 2 und 3: Nachträgliche Auflagen, wenn nötig; reichen auch weitere Auflagen nicht, aufheben.
    * @key 10011302/p35a/abs4/satz2
    * @key 10011302/p35a/abs4/satz3 -/
def nachtraeglich (erforderlich durchAuflagenSicherstellbar : Wertung) : Nachtrag :=
  match erforderlich, durchAuflagenSicherstellbar with
  | .nein, _ => .nichtsAngeordnet
  | .ja, .ja => .auflagenErteilen
  | .ja, .nein => .aufheben
  | _, _ => .offen

example : nachtraeglich .nein .nein = .nichtsAngeordnet ∧ nachtraeglich .ja .ja = .auflagenErteilen ∧ nachtraeglich .ja .nein = .aufheben ∧
    nachtraeglich .ja .offen = .offen ∧ nachtraeglich .offen .ja = .offen := by decide

/-! ## Genehmigungsfreie Vorhaben (§ 36) -/

/-- Die Inbetriebnahmen, die § 36 Abs 1 Z 2 und 3 von der Bauartgenehmigung befreit. -/
inductive Fahrzeugvorhaben where
  /-- Z 2: veränderte Schienenfahrzeuge. -/
  | veraendertesFahrzeug (umfangreicheVerbesserndeArbeiten : Bool)
  /-- Z 3: Kleinstfahrzeuge mit Schienenfahrwerk und Zweiwegefahrzeuge, ausschließlich in für den sonstigen Verkehr gesperrten Bereichen. -/
  | kleinstOderZweiwege (ausschliesslichGesperrteBereiche : Bool)
  deriving DecidableEq, Repr

/-- § 36 Abs 1: Braucht die Inbetriebnahme keine Bauartgenehmigung? Dazu die Leitung einer Verzeichnisperson. Rechte Dritter mit Parteistellung betreffen nur Bauten, Veränderungen und Abtragungen.
    * @key 10011302/p36/abs1/z3 -/
def bauartFrei (v : Fahrzeugvorhaben) (unterLeitungVerzeichnisperson : Bool) : Bool :=
  unterLeitungVerzeichnisperson &&
    match v with
    | .veraendertesFahrzeug u => !u
    | .kleinstOderZweiwege g => g

example : bauartFrei (.veraendertesFahrzeug false) true = true ∧ bauartFrei (.veraendertesFahrzeug true) true = false ∧
    bauartFrei (.kleinstOderZweiwege true) true = true ∧ bauartFrei (.kleinstOderZweiwege false) true = false ∧
    bauartFrei (.veraendertesFahrzeug false) false = false := by decide

/-- § 36 Abs 1 Satz 2 und 3: Darf so ausgeführt werden? Dem Stand der Technik entsprechend; Abweichungen in Ausnahmefällen, wenn Vorkehrungen die Sicherheit auf andere Weise gewährleisten.
    * @key 10011302/p36/abs1/s1/satz2
    * @key 10011302/p36/abs1/s1/satz3 -/
def ausfuehrungZulaessig (entsprichtStandDerTechnik : Wertung) (ausnahmefall : Bool) (andersGewaehrleistet : Wertung) : Wertung :=
  oder entsprichtStandDerTechnik (und (.ofBool ausnahmefall) andersGewaehrleistet)

example : ausfuehrungZulaessig .ja false .nein = .ja ∧ ausfuehrungZulaessig .nein true .ja = .ja ∧ ausfuehrungZulaessig .nein false .ja = .nein ∧
    ausfuehrungZulaessig .nein true .nein = .nein ∧ ausfuehrungZulaessig .offen true .nein = .offen := by decide

/-- Europäische Grundlage, nach der gebaut oder verändert werden soll. -/
inductive Grundlage where
  | europaeischeTechnischeZulassung
  | europaeischeNorm
  | europaeischeSpezifikation
  /-- Gemeinsame (europäische) technische Spezifikationen. -/
  | gemeinsameTechnischeSpezifikation
  | keine
  deriving DecidableEq, Repr

/-- § 36 Abs 3: Keine Baugenehmigung für Sicherungstechnik, die entsprechend einer europäischen Zulassung, Norm oder Spezifikation gebaut werden soll.
    * @key 10011302/p36/abs3 -/
def sicherungstechnikOhneBaugenehmigung (g : Grundlage) (entsprechendAusfuehren : Bool) : Bool := entsprechendAusfuehren && g != .keine

/-- § 36 Abs 3a: Keine Bauartgenehmigung nur bei europäischer technischer Zulassung oder gemeinsamen europäischen technischen Spezifikationen; europäische Normen und Spezifikationen allein genügen anders als nach Abs 3 nicht.
    * @key 10011302/p36/abs3a -/
def sicherungstechnikOhneBauartgenehmigung (g : Grundlage) (entsprechendAusfuehren : Bool) : Bool :=
  entsprechendAusfuehren && (g == .europaeischeTechnischeZulassung || g == .gemeinsameTechnischeSpezifikation)

/-- Eine europäische Norm befreit von der Baugenehmigung, nicht von der Bauartgenehmigung. -/
example : sicherungstechnikOhneBaugenehmigung .europaeischeNorm true = true ∧ sicherungstechnikOhneBauartgenehmigung .europaeischeNorm true = false ∧
    sicherungstechnikOhneBaugenehmigung .europaeischeSpezifikation true = true ∧ sicherungstechnikOhneBauartgenehmigung .europaeischeSpezifikation true = false ∧
    sicherungstechnikOhneBauartgenehmigung .europaeischeTechnischeZulassung true = true ∧
    sicherungstechnikOhneBauartgenehmigung .gemeinsameTechnischeSpezifikation true = true ∧
    sicherungstechnikOhneBaugenehmigung .keine true = false ∧ sicherungstechnikOhneBaugenehmigung .europaeischeNorm false = false := by decide

/-- Die Fahrten des § 36 Abs 4. Die Felder sind die Bedingungen der jeweiligen Ziffer. -/
inductive Fahrt where
  /-- Z 1: Überstellungs-, Probe- oder Messfahrt außerhalb des allgemeinen Personen-, Reisegepäck- oder Güterverkehrs. -/
  | ausserhalbAllgemeinerVerkehr
  /-- Z 2: Fahrzeuge für den Export, ohne dass Bauartgenehmigung und Betriebsbewilligung erteilt werden sollen. -/
  | export_ (genehmigungNichtBeabsichtigt : Bool)
  /-- Z 3: Überstellung auf einer Bahn, auf der das Fahrzeug nicht betrieben werden darf. -/
  | ueberstellungFremdeBahn
  /-- Z 4: Überstellung eines ausländischen Fahrzeugs im Transit. -/
  | transitAuslaendisch
  /-- Z 5 und 6: Interessenten-, Demonstrations- oder Ausbildungsfahrt mit beantragtem Fahrzeug auf den beantragten Bahnen. -/
  | demonstrationOderAusbildung (genehmigungBeantragt aufBeantragtenBahnen : Bool)
  /-- Z 7: vereinzelte Sonderfahrt für begrenzten Kreis zur Vorstellung ausländischer Fahrzeuge beim geplanten Übergang der Verfügungsberechtigung. -/
  | sonderfahrtVorstellung (vereinzelt begrenzterKreis uebergangGeplant : Bool)
  /-- Z 8: vereinzelte Gleisinstandhaltungsfahrt eines im Ausland zugelassenen Fahrzeugs eines Verfügungsberechtigten mit Sitz im Ausland. -/
  | gleisinstandhaltungAuslaendisch (vereinzelt imSitzstaatZugelassen : Bool)
  | sonstigeFahrt
  deriving DecidableEq, Repr

/-- § 36 Abs 4: Braucht die Inbetriebnahme für diese Fahrt keine Bauartgenehmigung? Immer nur unter der Leitung von Verzeichnispersonen und mit Vorkehrungen, die eine Gefährdung ausschließen.
    * @key 10011302/p36/abs4/satz1
    * @key 10011302/p36/abs4/z1
    * @key 10011302/p36/abs4/z2
    * @key 10011302/p36/abs4/z3
    * @key 10011302/p36/abs4/z4
    * @key 10011302/p36/abs4/z5
    * @key 10011302/p36/abs4/z6
    * @key 10011302/p36/abs4/z7
    * @key 10011302/p36/abs4/z8 -/
def fahrtOhneBauartgenehmigung (f : Fahrt) (unterLeitungVerzeichnisperson : Bool) (vorkehrungenSichern : Wertung) : Wertung :=
  und (.ofBool (unterLeitungVerzeichnisperson &&
    match f with
    | .ausserhalbAllgemeinerVerkehr | .ueberstellungFremdeBahn | .transitAuslaendisch => true
    | .export_ n => n
    | .demonstrationOderAusbildung b a => b && a
    | .sonderfahrtVorstellung v k u => v && k && u
    | .gleisinstandhaltungAuslaendisch v z => v && z
    | .sonstigeFahrt => false)) vorkehrungenSichern

/-- **Ohne Leitung und Vorkehrungen keine der acht Ausnahmen.** -/
theorem eisbg_ueberstellung_nur_mit_leitung_und_vorkehrungen :
    fahrtOhneBauartgenehmigung .transitAuslaendisch true .ja = .ja ∧ fahrtOhneBauartgenehmigung .transitAuslaendisch false .ja = .nein ∧
    fahrtOhneBauartgenehmigung .transitAuslaendisch true .nein = .nein ∧ fahrtOhneBauartgenehmigung .ausserhalbAllgemeinerVerkehr true .ja = .ja ∧
    fahrtOhneBauartgenehmigung .ueberstellungFremdeBahn true .ja = .ja ∧ fahrtOhneBauartgenehmigung (.export_ true) true .ja = .ja ∧
    fahrtOhneBauartgenehmigung (.export_ false) true .ja = .nein ∧ fahrtOhneBauartgenehmigung (.demonstrationOderAusbildung true true) true .ja = .ja ∧
    fahrtOhneBauartgenehmigung (.demonstrationOderAusbildung false true) true .ja = .nein ∧
    fahrtOhneBauartgenehmigung (.demonstrationOderAusbildung true false) true .ja = .nein ∧
    fahrtOhneBauartgenehmigung (.sonderfahrtVorstellung true true true) true .ja = .ja ∧
    fahrtOhneBauartgenehmigung (.sonderfahrtVorstellung false true true) true .ja = .nein ∧
    fahrtOhneBauartgenehmigung (.sonderfahrtVorstellung true false true) true .ja = .nein ∧
    fahrtOhneBauartgenehmigung (.sonderfahrtVorstellung true true false) true .ja = .nein ∧
    fahrtOhneBauartgenehmigung (.gleisinstandhaltungAuslaendisch true true) true .ja = .ja ∧
    fahrtOhneBauartgenehmigung (.gleisinstandhaltungAuslaendisch false true) true .ja = .nein ∧
    fahrtOhneBauartgenehmigung (.gleisinstandhaltungAuslaendisch true false) true .ja = .nein ∧
    fahrtOhneBauartgenehmigung .sonstigeFahrt true .ja = .nein ∧ fahrtOhneBauartgenehmigung .transitAuslaendisch true .offen = .offen := by decide

/-! ## Übergang (§ 240 Abs 18) -/

/-- § 240 Abs 18: Bauten, Veränderungen und Abtragungen, die vor der Kundmachung der Novelle BGBl I 125/2006 ohne Baugenehmigung durchgeführt wurden, fallen auch dann unter § 36 Abs 1, wenn keine Verzeichnisperson sie geleitet hat. -/
def baugenehmigungAlterBau (vorKundmachungOhneGenehmigungDurchgefuehrt : Bool) (v : Vorhaben) : Pflicht :=
  EisbG.Genehmigung.baugenehmigung
    (if vorKundmachungOhneGenehmigungDurchgefuehrt then { v with unterLeitungVerzeichnisperson := true } else v)

example : baugenehmigungAlterBau true ⟨.bauten, false, false, false⟩ = .freiNachParagraph36 ∧
    baugenehmigungAlterBau false ⟨.bauten, false, false, false⟩ = .erforderlich ∧
    baugenehmigungAlterBau true ⟨.bauten, false, false, true⟩ = .erforderlich := by decide

end AustrianLawLean.EisbG.Betriebsbewilligung
