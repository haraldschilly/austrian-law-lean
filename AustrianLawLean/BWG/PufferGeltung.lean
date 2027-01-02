import AustrianLawLean.BWG.Ausnahmen

/-!
# Für welche Institute die §§ 22 bis 28b nicht oder nur teilweise gelten (§ 3 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 3 (`NOR40278033`).

Zitate:
* **§ 3 Abs 1 Z 9 (Auszug):** „den Betrieb des Wechselstubengeschäfts (§ 1 Abs. 1 Z 22) hinsichtlich […] §§ 27a bis 28b“
* **§ 3 Abs 1 Z 11 lit b (Auszug):** „auf solche Kreditinstitute finden die folgenden Bestimmungen dieses Bundesgesetzes Anwendung:
  § 5 Abs. 1 Z 1 bis 4a und Z 6 bis 14, §§ 38 bis 39b […]“
* **§ 3 Abs 4a Z 1 (Auszug):** „die §§ 22 bis 24d, 25, 27a, 28a Abs. 5a und 5b“
* **§ 3 Abs 6 (Auszug):** „sind § 1a Abs. 2 und die §§ 22 bis 24d nicht anzuwenden“
* **§ 3 Abs 7 lit c (Auszug):** „die §§ 1 Abs. 3, 22 bis 24d, 27a, 28a Abs. 5a und 5b“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 3 in dieser Fassung bis 31. Dezember 2027; ab 2028 entfallen die Vorsorgekassen (§ 3 Abs 7).

## Rechtsprechung

Keine eigene; zu § 3 siehe `BWG/Ausnahmen`.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Der Umfang der Ausnahme nach § 3 ist die Ausgabe der Funktionen in `BWG/Ausnahmen`. „Ausfuhrförderung“, notarielle
Treuhandgelder und das Investmentgeschäft (§ 3 Abs 4, Umfang nach dem InvFG 2011, nicht gelesen) ergeben `offen`, weil die Ausnahme
nur an einzelnen Geschäften oder an einem anderen Gesetz hängt. Bei Vorsorgekassen sagt § 3 Abs 7 lit e zusätzlich, welche Summe für
§ 28a Abs 5 Z 5 zählt; das ist Sache der Eingabe zur erheblichen Bedeutung.

## Nicht modelliert

Keine eigenen Stellen: § 3 ist in `BWG/Ausnahmen` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 BWG als Eingang der §§ 22 bis 28b: welche Institute bei welchen Regeln ausgenommen sind | `bwg_puffer_geltung`, `bwg_puffer_geltung_teile`, `bwg_puffer_geltung_listen`

namespace AustrianLawLean.BWG.PufferGeltung

open Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen

/-- Die Regelungsgruppen der §§ 22 bis 28b, auf die sich eine Ausnahme des § 3 beziehen kann. -/
inductive Regelung where
  /-- Kapitalpuffer, Ausschüttungsbeschränkungen und Immobilienkredit-Maßnahmen, §§ 22 bis 24d. -/
  | puffer
  /-- Auslagerung, § 25. -/
  | auslagerung
  /-- Gesellschaftsrecht, §§ 26 bis 27. -/
  | gesellschaft
  /-- Liquiditätsverbund, § 27a. -/
  | liquiditaetsverbund
  /-- Organgeschäfte, § 28. -/
  | organgeschaeft
  /-- Aufsichtsrat und Vorsitz, § 28a ohne Abs 5a und 5b. -/
  | aufsichtsrat
  /-- Unabhängige Mitglieder, § 28a Abs 5a und 5b. -/
  | unabhaengigkeit
  /-- Großkredite, § 28b. -/
  | grosskredit
  deriving DecidableEq, Repr

/-- Die Gruppen, die eine Teilausnahme des § 3 ganz herausnimmt. -/
def ausgenommen : TeilUmfang → List Regelung
  | .oekbAusfuhr => []
  | .foerderdarlehen => [.puffer, .auslagerung, .gesellschaft, .liquiditaetsverbund, .organgeschaeft, .aufsichtsrat, .unabhaengigkeit, .grosskredit]
  | .wechselstube => [.liquiditaetsverbund, .organgeschaeft, .aufsichtsrat, .unabhaengigkeit, .grosskredit]
  | .kstgInstitut => []
  | .foerderKreditinstitut => [.puffer, .auslagerung, .gesellschaft, .liquiditaetsverbund, .organgeschaeft, .aufsichtsrat, .unabhaengigkeit, .grosskredit]
  | .bankartigeNebendienstleistung => [.puffer]
  | .liquiditaet => [.liquiditaetsverbund]
  | .liquiditaetUndVerschuldung => [.liquiditaetsverbund]
  | .ohneCrrGleichstellungUndPuffer => [.puffer]
  | .notarielleTreuhand => []
  | .immobilienfonds => [.puffer, .auslagerung, .liquiditaetsverbund, .unabhaengigkeit]
  | .vorsorgekasse => [.puffer, .liquiditaetsverbund, .unabhaengigkeit]

/-- Die Gruppen, bei denen die Ausnahme nur einzelne Geschäfte trifft (Ausfuhrförderung, notarielle Treuhandgelder). -/
def nurFuerGeschaefte : TeilUmfang → List Regelung
  | .oekbAusfuhr => [.puffer]
  | .foerderdarlehen => []
  | .wechselstube => []
  | .kstgInstitut => []
  | .foerderKreditinstitut => []
  | .bankartigeNebendienstleistung => []
  | .liquiditaet => []
  | .liquiditaetUndVerschuldung => []
  | .ohneCrrGleichstellungUndPuffer => []
  | .notarielleTreuhand => [.puffer]
  | .immobilienfonds => []
  | .vorsorgekasse => []

/-- Gilt die Regelung für dieses Institut? `u`: Umfang der Ausnahme nach § 3 (`BWG/Ausnahmen`), `investment`: zum
    Investmentgeschäft berechtigt (§ 3 Abs 4).
    * @key p3/abs2a
    * @key p3/abs4a/satz1
    * @key p3/abs6
    * @key p3/abs7/satz1 -/
def gilt (investment : Bool) (u : Umfang) (r : Regelung) : Wertung :=
  if investment then .offen
  else match u with
    | .keine => .ja
    | .ganz => .nein
    | .ganzAusserUebertrageneAufgaben => .nein
    | .insoweitEigentuemlich => .nein
    | .insoweitMitGegenausnahmen => .nein
    | .teilweise t => if (ausgenommen t).contains r then .nein else if (nurFuerGeschaefte t).contains r then .offen else .ja

/-- Eine Rechtsfolge unter dem Vorbehalt des § 3. -/
def unter (investment : Bool) (u : Umfang) (r : Regelung) (folge : Wertung) : Wertung := (gilt investment u r).und folge

/-- Ergebnis einer Prüfung „zulässig“ oder „geeignet“ unter dem Vorbehalt des § 3: Gilt die Regelung für das Institut nicht oder
    ist das unklar, bleibt es `offen`, denn eine Regel, die nicht gilt, kann weder erfüllt noch verletzt sein. -/
def nurWennGilt (investment : Bool) (u : Umfang) (r : Regelung) (folge : Wertung) : Wertung :=
  if gilt investment u r == .ja then folge else .offen

/-- **Vorbehalt:** Ohne Ausnahme gilt alles, bei der Nationalbank nichts, beim Investmentgeschäft bleibt es offen. -/
theorem bwg_puffer_geltung :
    gilt false .keine .puffer = .ja ∧ gilt false .ganz .organgeschaeft = .nein ∧
    gilt false .ganzAusserUebertrageneAufgaben .puffer = .nein ∧ gilt false .insoweitEigentuemlich .grosskredit = .nein ∧
    gilt false .insoweitMitGegenausnahmen .puffer = .nein ∧ gilt true .keine .organgeschaeft = .offen ∧
    unter false .keine .puffer .nein = .nein ∧ unter false .ganz .puffer .ja = .nein ∧
    nurWennGilt false .keine .puffer .nein = .nein ∧ nurWennGilt false .keine .puffer .ja = .ja ∧
    nurWennGilt false .ganz .puffer .nein = .offen ∧ nurWennGilt true .keine .puffer .nein = .offen := by
  decide

/-- **Teilausnahmen:** Vorsorgekassen brauchen keinen Puffer, aber Organgeschäfte und Aufsichtsratsregeln gelten; das
    Förder-Kreditinstitut hat keine der Regeln; bei Wechselstuben fallen §§ 27a bis 28b weg; bei der Ausfuhrförderung ist der
    Puffer offen. -/
theorem bwg_puffer_geltung_teile :
    gilt false (abs7 true) .puffer = .nein ∧ gilt false (abs7 true) .organgeschaeft = .ja ∧
    gilt false (abs7 true) .unabhaengigkeit = .nein ∧ gilt false (abs7 true) .aufsichtsrat = .ja ∧
    gilt false (abs4a true) .auslagerung = .nein ∧ gilt false (abs4a true) .gesellschaft = .ja ∧
    gilt false (.teilweise .foerderKreditinstitut) .organgeschaeft = .nein ∧
    gilt false (.teilweise .wechselstube) .organgeschaeft = .nein ∧ gilt false (.teilweise .wechselstube) .puffer = .ja ∧
    gilt false (abs2a true) .liquiditaetsverbund = .nein ∧ gilt false (abs6 true) .puffer = .nein ∧
    gilt false (abs6 true) .organgeschaeft = .ja ∧ gilt false (.teilweise .oekbAusfuhr) .puffer = .offen ∧
    gilt false (.teilweise .oekbAusfuhr) .grosskredit = .ja ∧ gilt false (.teilweise .notarielleTreuhand) .puffer = .offen ∧
    gilt false (.teilweise .bankartigeNebendienstleistung) .puffer = .nein ∧ gilt false (.teilweise .kstgInstitut) .puffer = .ja ∧
    gilt false (.teilweise .foerderdarlehen) .auslagerung = .nein := by
  decide

/-- **Die Listen:** welche Gruppen jede Teilausnahme herausnimmt. -/
theorem bwg_puffer_geltung_listen :
    ausgenommen .oekbAusfuhr = [] ∧
    ausgenommen .foerderdarlehen = [.puffer, .auslagerung, .gesellschaft, .liquiditaetsverbund, .organgeschaeft, .aufsichtsrat, .unabhaengigkeit, .grosskredit] ∧
    ausgenommen .wechselstube = [.liquiditaetsverbund, .organgeschaeft, .aufsichtsrat, .unabhaengigkeit, .grosskredit] ∧
    ausgenommen .kstgInstitut = [] ∧
    ausgenommen .foerderKreditinstitut = [.puffer, .auslagerung, .gesellschaft, .liquiditaetsverbund, .organgeschaeft, .aufsichtsrat, .unabhaengigkeit, .grosskredit] ∧
    ausgenommen .bankartigeNebendienstleistung = [.puffer] ∧
    ausgenommen .liquiditaet = [.liquiditaetsverbund] ∧
    ausgenommen .liquiditaetUndVerschuldung = [.liquiditaetsverbund] ∧
    ausgenommen .ohneCrrGleichstellungUndPuffer = [.puffer] ∧
    ausgenommen .notarielleTreuhand = [] ∧
    ausgenommen .immobilienfonds = [.puffer, .auslagerung, .liquiditaetsverbund, .unabhaengigkeit] ∧
    ausgenommen .vorsorgekasse = [.puffer, .liquiditaetsverbund, .unabhaengigkeit] := by
  decide

end AustrianLawLean.BWG.PufferGeltung
