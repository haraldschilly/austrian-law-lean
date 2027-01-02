import AustrianLawLean.EisbG.Genehmigung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tarife, Fahrplan, Veräußerung, Auskunft und Erleichterungen (§§ 22 bis 27 EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 22 (`NOR40176430`), § 22a (`NOR40263518`), § 22b (`NOR40176432`), § 22c (`NOR40263519`), § 23 (`NOR40078948`), § 24 (`NOR40176433`), § 25 (`NOR40078950`), § 26 (`NOR40176434`), § 27 (`NOR40078952`).

* **Wer Personen befördert,** muss auf Grund von Tarifen und Fahrplänen fahren, sie rechtzeitig veröffentlichen und, je nach Bahnart, die Beförderungsbedingungen aushängen oder der Schienen-Control GmbH melden.
* **Eine öffentliche Bahn verkaufen oder verpachten** oder ihren Betrieb überlassen geht nur mit Genehmigung; ohne sie ist das Geschäft nichtig.
* **Erleichterungen** für Neben-, Straßen- und nicht-öffentliche Bahnen muss die Behörde gewähren, wenn Sicherheit, private Rechte und öffentliche Interessen es erlauben.

Fahrgastrechte (Entschädigung bei Verspätung) regeln das EisbBFG und die Verordnung (EU) 2021/782 (`EisbBFG/`), nicht diese Paragrafen. Vertragsrecht (Erwerb der Konzession) steht in § 14c (`EisbG/Konzession.lean`).

## Rechtsprechung

Abfrage am 2. Jänner 2027, RIS-Rechtssätze zu den Normen `EisenbahnG 1957 §22`, `§22a`, `§22b`, `§22c`, `§23`, `§24`, `§25`, `§26`, `§27` (VwGH, VfGH) und `EisbG §…` (OGH).

* **Entschädigungsbedingungen** (VwGH 2013/03/0105, `ECLI:AT:VWGH:2013:2013030105.X01` und `X03`): Ein Ausschluss der Fahrpreisentschädigung bei höherer Gewalt ist mit Art 17 VO (EG) 1371/2007 nicht vereinbar; die Behörde kann Bedingungen für unwirksam erklären, ihren Inhalt aber nicht anordnen. Unionsrecht, nicht gerechnet.
* **Genehmigung der Veräußerung** (OGH 10ObS283/90, `ECLI:AT:OGH0002:1990:RS0058025`, zum früheren § 26 Abs 3): Sie ist zu erteilen, wenn die Voraussetzungen vorliegen (`genehmigungErteilen`). VwGH 99/03/0302 (nur die Bahn oder Strecke als Ganzes, nicht Anlagen) ist zum früheren Wortlaut ergangen; § 25 nennt heute auch Teile.
* **Parteistellung des Käufers** (VwGH 97/03/0180, `ECLI:AT:VWGH:1998:1997030180.X02`): Er ist im Genehmigungsverfahren Partei. Nicht gerechnet.

Nicht übernommen: VwGH 2011/03/0077 (Vorlage an den EuGH), 0559/67 (Mitbenützung), 93/03/0023, 99/03/0301 (ohne Rechtssatz) und 1357/80 (Statistikfragebogen).

## Annahmen

* § 22b Abs 2: Die zehn Wochen sind eine Höchstfrist der Schienen-Control Kommission ab dem Tag der Vorlage; ein freier letzter Tag bleibt offen, ob er rückt.
* § 27: Die Buchstabenparagrafen (etwa § 19a) zählen zur Nummer. „zu gewähren, soweit“ wird je Verpflichtung einzeln geprüft.

## Nicht modelliert

* @nicht-modelliert 10011302/p22/abs3/satz2: Anmerkung im RIS, dass Abs 4 aufgehoben ist.
* @nicht-modelliert 10011302/p22/abs6/satz3: Anmerkung im RIS, dass Abs 7 aufgehoben ist.
* @nicht-modelliert 10011302/p22b/abs3: Verweis auf die von der Schienen-Control GmbH vorgegebenen Modalitäten.
* @nicht-modelliert 10011302/p24/t1/satz1: Zuständigkeit für gemeinwirtschaftliche Verpflichtungen nach besonderen Bundesgesetzen, die außerhalb dieses Gesetzes stehen.
* @nicht-modelliert 10011302/p24/t1/satz2: Nichtgeltung dieser Bestellzuständigkeiten für Schüler- und Lehrlingsfreifahrten; Verweis auf das Familienlastenausgleichsgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 27 EisbG: Tarif- und Fahrplanpflichten je Bahnart, Bekanntgabe an die Schienen-Control, Genehmigung der Veräußerung, Erleichterungen | `eisbg_strassenbahn_aushang`, `eisbg_veraeusserung_ohne_genehmigung_nichtig`

namespace AustrianLawLean.EisbG.Tarife

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open EisbG.Genehmigung (Bahnart oeffentlich)

/-! ## Tarif und Fahrplan (§§ 22, 22a, 22c) -/

/-- Der Verkehr, um den es geht. -/
structure Verkehr where
  /-- Die Bahnart. -/
  art : Bahnart
  /-- Es wird Personenverkehr erbracht. -/
  personenverkehr : Bool
  /-- Es ist öffentlicher Verkehr. -/
  oeffentlicherVerkehr : Bool
  /-- Auf der nicht-öffentlichen Bahn ist beschränkt-öffentlicher Verkehr zugelassen (§ 22 Abs 6). -/
  beschraenktOeffentlichZugelassen : Bool
  /-- Es fährt ein Eisenbahnverkehrsunternehmen im Sinne des § 1b (`Bahnarten.verkehrsunternehmen`): mit Traktion und Verkehrsgenehmigung, Verkehrskonzession oder Gleichgehaltenem auf Hauptbahnen oder vernetzten Nebenbahnen. -/
  verkehrsunternehmen : Bool
  deriving DecidableEq, Repr

/-- Die Pflichten des Verkehrsunternehmens. -/
inductive Tarifpflicht where
  /-- Abs 1 Satz 1: bedarfsgerecht und zumutbar nach Tarifen und Fahrplänen anbieten. -/
  | nachTarifUndFahrplan
  /-- Abs 1 Satz 2: Fahrpläne auf Basis des Netzfahrplans; nur Eisenbahnverkehrsunternehmen. -/
  | fahrplanAusNetzfahrplan
  /-- Abs 1 Satz 3: das Eisenbahnbeförderungsrecht anwenden. -/
  | eisenbahnbefoerderungsrecht
  /-- Abs 2: Tarife und Fahrpläne mit durchgehenden Verbindungen vor dem Inkrafttreten auf eigene Kosten veröffentlichen. -/
  | veroeffentlichen
  /-- Abs 5 Satz 1: Tarif mit Bedingungen und allen Preisangaben. -/
  | tarifMitBedingungenUndPreisangaben
  /-- Abs 5 Satz 2: Tarife gegenüber jedermann gleich anwenden. -/
  | gleichbehandlung
  /-- Abs 5 Satz 3: Preisangaben und wesentliche Bedingungen aushängen. -/
  | aushangTarif
  /-- Abs 6: Beförderungsbedingungen aufstellen und die wesentlichsten aushängen. -/
  | bedingungenAufstellenUndAushaengen
  /-- § 22a: Tarif enthält Beförderungsbedingungen samt Entschädigungsbedingungen (EisbBFG, Verordnung (EU) 2021/782). -/
  | entschaedigungsbedingungenImTarif
  /-- § 22c: Notfallpläne für Hilfeleistung bei größeren Störungen; nur Eisenbahnverkehrsunternehmen. -/
  | notfallplaene
  deriving DecidableEq, Repr

/-- Haupt- oder Nebenbahn (vernetzt oder nicht). -/
def hauptOderNebenbahn : Bahnart → Bool
  | .hauptbahn | .vernetzteNebenbahn | .nichtVernetzteNebenbahn => true
  | .strassenbahn | .anschlussbahn | .materialbahn => false

/-- Hauptbahn oder vernetzte Nebenbahn. -/
def hauptOderVernetzt : Bahnart → Bool
  | .hauptbahn | .vernetzteNebenbahn => true
  | _ => false

/-- §§ 22, 22a, 22c: Welche Pflichten hat das Unternehmen, das den Verkehr erbringt? Netzfahrplan (§ 22 Abs 1 Satz 2) und Notfallpläne (§ 22c) treffen nur Eisenbahnverkehrsunternehmen, und das ist man nach § 1b nur auf Hauptbahnen und vernetzten Nebenbahnen.
    * @key 10011302/p22/abs1/satz1
    * @key 10011302/p22/abs1/satz2
    * @key 10011302/p22/abs1/satz3
    * @key 10011302/p22/abs2
    * @key 10011302/p22/abs5/satz1
    * @key 10011302/p22/abs5/satz2
    * @key 10011302/p22/abs5/satz3
    * @key 10011302/p22/abs6/satz1
    * @key 10011302/p22/abs6/satz2
    * @key 10011302/p22a/t1
    * @key 10011302/p22c/t1 -/
def pflichten (v : Verkehr) : List Tarifpflicht :=
  let pv := v.personenverkehr && oeffentlich v.art
  let evu := v.personenverkehr && v.verkehrsunternehmen && hauptOderVernetzt v.art
  (if pv then [.nachTarifUndFahrplan] else []) ++
  (if evu then [.fahrplanAusNetzfahrplan] else []) ++
  (if hauptOderNebenbahn v.art then [.eisenbahnbefoerderungsrecht] else []) ++
  (if pv && v.oeffentlicherVerkehr then [.veroeffentlichen] else []) ++
  (if v.art == .strassenbahn then [.tarifMitBedingungenUndPreisangaben, .gleichbehandlung, .aushangTarif] else []) ++
  (if !oeffentlich v.art && v.beschraenktOeffentlichZugelassen then [.bedingungenAufstellenUndAushaengen] else []) ++
  (if v.personenverkehr && hauptOderVernetzt v.art then [.entschaedigungsbedingungenImTarif] else []) ++
  (if evu then [.notfallplaene] else [])

/-- **Aushang nur bei der Straßenbahn:** Nach § 22 hängt die Straßenbahn Preisangaben aus, die Hauptbahn nicht; dafür gilt für die Hauptbahn das Beförderungsrecht mit Entschädigungsbedingungen. Netzfahrplan und Notfallpläne betreffen die Straßenbahn nicht. -/
theorem eisbg_strassenbahn_aushang :
    pflichten ⟨.strassenbahn, true, true, false, false⟩ = [.nachTarifUndFahrplan, .veroeffentlichen,
      .tarifMitBedingungenUndPreisangaben, .gleichbehandlung, .aushangTarif] ∧
    pflichten ⟨.strassenbahn, true, true, false, true⟩ = pflichten ⟨.strassenbahn, true, true, false, false⟩ ∧
    pflichten ⟨.hauptbahn, true, true, false, false⟩ = [.nachTarifUndFahrplan, .eisenbahnbefoerderungsrecht, .veroeffentlichen, .entschaedigungsbedingungenImTarif] ∧
    pflichten ⟨.hauptbahn, true, true, false, true⟩ = [.nachTarifUndFahrplan, .fahrplanAusNetzfahrplan, .eisenbahnbefoerderungsrecht, .veroeffentlichen,
      .entschaedigungsbedingungenImTarif, .notfallplaene] ∧
    pflichten ⟨.anschlussbahn, true, false, true, false⟩ = [.bedingungenAufstellenUndAushaengen] ∧
    pflichten ⟨.anschlussbahn, false, false, false, false⟩ = [] ∧
    pflichten ⟨.nichtVernetzteNebenbahn, true, false, false, false⟩ = [.nachTarifUndFahrplan, .eisenbahnbefoerderungsrecht] ∧
    pflichten ⟨.nichtVernetzteNebenbahn, true, false, false, true⟩ = pflichten ⟨.nichtVernetzteNebenbahn, true, false, false, false⟩ ∧
    pflichten ⟨.vernetzteNebenbahn, false, true, false, true⟩ = [.eisenbahnbefoerderungsrecht] := by decide

/-- § 22 Abs 3 Satz 1: Das Infrastrukturunternehmen bietet den Zugang an und stellt die Infrastruktur zur Verfügung.
    * @key 10011302/p22/abs3/satz1 -/
def infrastrukturZurVerfuegungStellen (infrastrukturunternehmen zugangDurchVerkehrsunternehmen : Bool) : Bool :=
  infrastrukturunternehmen && zugangDurchVerkehrsunternehmen

example : infrastrukturZurVerfuegungStellen true true = true ∧ infrastrukturZurVerfuegungStellen true false = false ∧
    infrastrukturZurVerfuegungStellen false true = false := by decide

/-! ## Bekanntgabe an die Schienen-Control GmbH (§ 22b) -/

/-- § 22b Abs 1 und 4: Wer hat die Beförderungsbedingungen bekannt zu geben? Eisenbahnunternehmen im Personenverkehr auf Hauptbahnen und vernetzten Nebenbahnen, ebenso Verkehrsverbundorganisationsgesellschaften für die Verbundtarife.
    * @key 10011302/p22b/abs1
    * @key 10011302/p22b/abs4 -/
def bekanntgabepflichtig (art : Bahnart) (personenverkehr eisenbahnunternehmen verbundorganisation : Bool) : Bool :=
  personenverkehr && hauptOderVernetzt art && (eisenbahnunternehmen || verbundorganisation)

example : bekanntgabepflichtig .hauptbahn true true false = true ∧ bekanntgabepflichtig .vernetzteNebenbahn true false true = true ∧
    bekanntgabepflichtig .strassenbahn true true true = false ∧ bekanntgabepflichtig .hauptbahn false true false = false ∧
    bekanntgabepflichtig .hauptbahn true false false = false ∧ bekanntgabepflichtig .nichtVernetzteNebenbahn true true false = false := by decide

/-- § 22b Abs 1: „vor deren Veröffentlichung“: am Tag vorher rechtzeitig, am selben Tag offen (keine Uhrzeit), danach nicht. -/
def bekanntgabeVorher (bekanntgegeben veroeffentlicht : Datum) : Wertung :=
  if Datum.lt bekanntgegeben veroeffentlicht then .ja else if bekanntgegeben = veroeffentlicht then .offen else .nein

example : bekanntgabeVorher ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .ja ∧ bekanntgabeVorher ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .offen ∧
    bekanntgabeVorher ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-- Der nächste Schritt, nachdem Beförderungsbedingungen für unwirksam erklärt wurden (§ 22b Abs 2). -/
inductive Neufassungsschritt where
  /-- Nichts wurde nach § 78b für unwirksam erklärt; Abs 2 gilt nicht. -/
  | keiner
  /-- Satz 1: Das Unternehmen gibt die Bedingungen binnen angemessener Frist vor der Veröffentlichung der Schienen-Control GmbH bekannt. -/
  | bekanntgeben
  /-- Satz 2: Die GmbH legt sie unverzüglich der Schienen-Control Kommission vor. -/
  | vorlegen
  /-- Satz 3: Die Kommission stellt von Amts wegen binnen zehn Wochen fest, ob sie gegen Recht verstoßen. -/
  | feststellen
  | abgeschlossen
  deriving DecidableEq, Repr

/-- § 22b Abs 2 Satz 1 und 2: Was ist als Nächstes zu tun?
    * @key 10011302/p22b/abs2/satz1
    * @key 10011302/p22b/abs2/satz2 -/
def neufassung (fuerUnwirksamErklaert bekanntgegeben vorgelegt festgestellt : Bool) : Neufassungsschritt :=
  if !fuerUnwirksamErklaert then .keiner else if !bekanntgegeben then .bekanntgeben else if !vorgelegt then .vorlegen else
  if !festgestellt then .feststellen else .abgeschlossen

example : neufassung false false false false = .keiner ∧ neufassung true false false false = .bekanntgeben ∧ neufassung true true false false = .vorlegen ∧
    neufassung true true true false = .feststellen ∧ neufassung true true true true = .abgeschlossen := by decide

/-- § 22b Abs 2 Satz 3: Stellt die Kommission innerhalb von zehn Wochen ab der Vorlage fest? Vor der Vorlage `offen`.
    * @key 10011302/p22b/abs2/satz3 -/
def feststellungInFrist (vorgelegt festgestelltAm : Datum) : Wertung :=
  if Datum.lt festgestelltAm vorgelegt then .offen else rechtzeitigMitOderOhneVerschiebung (Datum.plusTage vorgelegt 70) festgestelltAm

/-- Am 70. Tag rechtzeitig, am 71. nicht (Vorlage am 1. März 2027, Fristende Montag 10. Mai). -/
example : feststellungInFrist ⟨2027, 3, 1⟩ ⟨2027, 5, 10⟩ = .ja ∧ feststellungInFrist ⟨2027, 3, 1⟩ ⟨2027, 5, 11⟩ = .nein ∧
    feststellungInFrist ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ feststellungInFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-! ## Direkte Abfertigung (§ 23) -/

/-- § 23: Für Personen, Reisegepäck und Güter auf Haupt- oder Nebenbahnen richten die beteiligten Unternehmen eine direkte Abfertigung und einen durchgehenden Tarif im Vereinbarungsweg ein. `false` heißt: § 23 ordnet es nicht an.
    * @key 10011302/p23/t1 -/
def direkteAbfertigungAngeordnet (art : Bahnart) (mehrereUnternehmenBeteiligt : Bool) : Bool := hauptOderNebenbahn art && mehrereUnternehmenBeteiligt

example : direkteAbfertigungAngeordnet .hauptbahn true = true ∧ direkteAbfertigungAngeordnet .nichtVernetzteNebenbahn true = true ∧
    direkteAbfertigungAngeordnet .strassenbahn true = false ∧ direkteAbfertigungAngeordnet .hauptbahn false = false := by decide

/-! ## Veräußerung, Verpachtung und Überlassung (§ 25) -/

/-- Was mit der Bahn geschehen soll. -/
inductive Rechtsakt where
  /-- Veräußerung oder Verpachtung der Bahn oder eines Teiles. -/
  | veraeusserungOderVerpachtung
  /-- Sonstige Überlassung des Betriebs. -/
  | betriebsueberlassung
  /-- Sonstige Überlassung der Verkehrsabwicklung. -/
  | verkehrsueberlassung
  /-- Anderes Geschäft. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 25: Braucht der Rechtsakt über die ganze Bahn oder einen Teil die Genehmigung der Behörde? Nur bei öffentlichen Eisenbahnen.
    * @key 10011302/p25/t1 -/
def genehmigungNoetig (art : Bahnart) (r : Rechtsakt) : Bool := oeffentlich art && r != .anderes

/-- § 25: Wirkung des Rechtsakts und Entscheidung der Behörde. -/
inductive Wirkung where
  /-- Nichtig, solange keine Genehmigung vorliegt („bedarf bei sonstiger Nichtigkeit“). -/
  | nichtigOhneGenehmigung
  | wirksamNachParagraph25
  /-- § 25 steht dem nicht entgegen; ob sonst etwas fehlt, ist nicht geprüft. -/
  | keinErfordernisNachParagraph25
  deriving DecidableEq, Repr

/-- § 25: Wirkung eines Rechtsakts. -/
def wirkung (art : Bahnart) (r : Rechtsakt) (genehmigt : Bool) : Wirkung :=
  if !genehmigungNoetig art r then .keinErfordernisNachParagraph25 else if genehmigt then .wirksamNachParagraph25 else .nichtigOhneGenehmigung

/-- **Ohne Genehmigung nichtig** bei der öffentlichen Bahn; die Anschlussbahn fällt nicht darunter. -/
theorem eisbg_veraeusserung_ohne_genehmigung_nichtig :
    wirkung .hauptbahn .veraeusserungOderVerpachtung false = .nichtigOhneGenehmigung ∧
    wirkung .strassenbahn .verkehrsueberlassung false = .nichtigOhneGenehmigung ∧
    wirkung .nichtVernetzteNebenbahn .betriebsueberlassung true = .wirksamNachParagraph25 ∧
    wirkung .anschlussbahn .veraeusserungOderVerpachtung false = .keinErfordernisNachParagraph25 ∧
    wirkung .hauptbahn .anderes false = .keinErfordernisNachParagraph25 := by decide

/-- § 25 letzter Halbsatz: Die Genehmigung ist zu erteilen, wenn öffentliche Interessen nicht entgegenstehen. -/
def genehmigungErteilen (oeffentlicheInteressenStehenEntgegen : Wertung) : Wertung :=
  if oeffentlicheInteressenStehenEntgegen = .nein then .ja else .offen

example : genehmigungErteilen .nein = .ja ∧ genehmigungErteilen .ja = .offen ∧ genehmigungErteilen .offen = .offen := by decide

/-! ## Auskunftspflicht (§ 26) -/

/-- § 26: Muss das Unternehmen einem Behördenorgan die Aufzeichnungen und Belege zur Einsicht vorlegen? Das Organ hat sich auszuweisen. Daneben hat es so Buch zu führen, dass die Behörde jederzeit prüfen kann, und die erforderlichen Auskünfte zu erteilen.
    * @key 10011302/p26/t1 -/
def einsichtZuGewaehren (organDerBehoerde ausgewiesen : Bool) : Bool := organDerBehoerde && ausgewiesen

example : einsichtZuGewaehren true true = true ∧ einsichtZuGewaehren true false = false ∧ einsichtZuGewaehren false true = false := by decide

/-! ## Erleichterungen (§ 27) -/

/-- § 27: Muss die Behörde eine Erleichterung von einer Verpflichtung aus diesem Paragrafen gewähren? Für Nebenbahnen, Straßenbahnen und nicht-öffentliche Bahnen, aus den §§ 19 bis 26 und 30, soweit die Sicherheit nicht gefährdet ist und private Rechte oder öffentliche Interessen nicht entgegenstehen.
    * @key 10011302/p27/t1 -/
def erleichterung (art : Bahnart) (paragraf : Nat) (sicherheitGefaehrdet rechteOderInteressenEntgegen : Wertung) : Wertung :=
  if art == .hauptbahn || !((19 ≤ paragraf && paragraf ≤ 26) || paragraf = 30) then .offen else
    if und (nicht sicherheitGefaehrdet) (nicht rechteOderInteressenEntgegen) = .ja then .ja else .offen

/-- Die Hauptbahn und Paragrafen außerhalb der Aufzählung erfasst § 27 nicht (`offen`). -/
example : erleichterung .strassenbahn 22 .nein .nein = .ja ∧ erleichterung .hauptbahn 22 .nein .nein = .offen ∧
    erleichterung .anschlussbahn 28 .nein .nein = .offen ∧ erleichterung .anschlussbahn 30 .nein .nein = .ja ∧
    erleichterung .materialbahn 19 .ja .nein = .offen ∧ erleichterung .materialbahn 18 .nein .nein = .offen ∧
    erleichterung .vernetzteNebenbahn 26 .nein .nein = .ja ∧ erleichterung .vernetzteNebenbahn 27 .nein .nein = .offen ∧
    erleichterung .vernetzteNebenbahn 25 .offen .nein = .offen ∧ erleichterung .materialbahn 19 .nein .nein = .ja := by decide

end AustrianLawLean.EisbG.Tarife
