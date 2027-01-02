import AustrianLawLean.BWG.Ausnahmen

/-!
# Für welche Institute die §§ 29 bis 39f nicht oder nur teilweise gelten (§ 3 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 3 (`NOR40278033`).

Zitate:
* **§ 3 Abs 1 Z 7 (Auszug):** „die Ausschüsse gemäß § 29 (Nominierungsausschuss), § 39c (Vergütungsausschuss), § 39d (Risikoausschuss) und § 63a Abs. 4 (Prüfungsausschuss) sind vom zuständigen Aufsichtsorgan der Oesterreichischen Kontrollbank Aktiengesellschaft einzurichten;“
* **§ 3 Abs 1 Z 9 (Auszug):** „den Betrieb des Wechselstubengeschäfts (§ 1 Abs. 1 Z 22) hinsichtlich §§ 31 bis 34, §§ 36, 37 und 39a“.
* **§ 3 Abs 1 Z 11 lit b (Auszug):** „auf solche Kreditinstitute finden die folgenden Bestimmungen dieses Bundesgesetzes Anwendung:
  § 5 Abs. 1 Z 1 bis 4a und Z 6 bis 14, §§ 38 bis 39b“.
* **§ 3 Abs 3 Z 1:** „Unternehmen der Vertragsversicherung mit Ausnahme von § 31 Abs. 2, § 38 Abs. 4, § 41 Abs. 1 bis 4, 6 und 7;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 3 in dieser Fassung bis 31. Dezember 2027 (§ 107 Abs 122).

## Rechtsprechung

Keine.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Der Umfang der Ausnahme kommt aus `BWG/Ausnahmen` (`abs1` bis `abs7`); er sagt, welcher Tatbestand des § 3 erfüllt
ist. Der Bereich „§§ 27a bis 28b, § 30“ des § 3 Abs 1 Z 9 ist so gelesen, dass er nur § 30 selbst nennt; für §§ 30a bis 30d
bleibt es bei der Wechselstube `offen`. Beim Investmentgeschäft (§ 3 Abs 4) gilt alles nur, soweit das InvFG 2011 es anordnet: `offen`.

## Nicht modelliert

Keine eigenen Stellen: § 3 ist in `BWG/Ausnahmen` gerechnet.

Ob das Institut einem Kreditinstitute-Verbund zugeordnet ist, ist hier keine Eingabe. Für zugeordnete Institute gelten unter anderem
§ 39 Abs 2 und § 39a nicht (§ 30a Abs 6, `BWG.Verbund.abs6Vorschrift`), und § 29 gilt mit der Maßgabe des § 30a Abs 12. Die Ergebnisse
in `BWG/Sorgfaltsorganisation` und `BWG/Ausschuesse` gelten daher nur für Institute außerhalb eines Verbundes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 BWG als Eingang der §§ 29 bis 39f: Versicherer, Wechselstuben, Förder-Kreditinstitute, Immobilienfonds, Vorsorgekassen | `bwg_sorgfalt_geltung`

namespace AustrianLawLean.BWG.SorgfaltGeltung

open Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen

/-- Die Regelungen der §§ 29 bis 39f, soweit § 3 sie verschieden behandelt. -/
inductive Regelung where
  /-- Ausschüsse: § 29, § 39c, § 39d. -/
  | ausschuesse
  /-- Kreditinstitutsgruppe, § 30. -/
  | gruppe
  /-- Verbund und Freistellungen, §§ 30a bis 30d. -/
  | verbund
  /-- Sparbezeichnungen, § 31 Abs 2. -/
  | sparbezeichnung
  /-- Sparbuch: §§ 31 und 32 ohne § 31 Abs 2. -/
  | sparbuch
  /-- Verbraucher: §§ 33, 33a, 34. -/
  | verbraucher
  /-- Aushang, § 35. -/
  | aushang
  /-- Jugendliche, § 36. -/
  | jugend
  /-- Wertstellung, § 37. -/
  | wertstellung
  /-- Information der Einleger, § 37a. -/
  | information
  /-- Bankgeheimnis, § 38 Abs 1 bis 3 und 6. -/
  | bankgeheimnis
  /-- Bankgeheimnis für Finanzinstitute, Versicherer und Sicherungseinrichtungen, § 38 Abs 4. -/
  | bankgeheimnisAbs4
  /-- Sorgfalt und Risikoverfahren, § 39 Abs 1 und 2 bis 2c. -/
  | sorgfalt
  /-- Zinsänderungs- und Kreditspreadrisiko im Bankbuch, § 39 Abs 2d. -/
  | zinsrisiko
  /-- Liquidität, § 39 Abs 3 und 4. -/
  | liquiditaet
  /-- Risikomanagementabteilung, § 39 Abs 5. -/
  | risikoabteilung
  /-- Compliance, § 39 Abs 6 Z 2 und 3. -/
  | compliance
  /-- Kapitalausstattung, § 39a. -/
  | kapital
  /-- Vergütung, § 39b. -/
  | verguetung
  /-- Beschwerden, § 39e. -/
  | beschwerde
  /-- Schlüsselfunktionen, § 39f. -/
  | schluesselfunktion
  deriving DecidableEq, Repr

/-- Die Regelungen, die eine Teilausnahme herausnimmt. -/
def herausgenommen : TeilUmfang → List Regelung
  | .oekbAusfuhr => []
  | .foerderdarlehen => [.ausschuesse, .gruppe, .verbund, .sparbezeichnung, .sparbuch, .verbraucher, .aushang, .jugend,
      .wertstellung, .information, .bankgeheimnis, .bankgeheimnisAbs4, .sorgfalt, .zinsrisiko, .liquiditaet, .risikoabteilung,
      .compliance, .kapital, .verguetung, .beschwerde, .schluesselfunktion]
  | .wechselstube => [.gruppe, .sparbezeichnung, .sparbuch, .verbraucher, .jugend, .wertstellung, .kapital, .liquiditaet]
  | .kstgInstitut => [.kapital]
  | .foerderKreditinstitut => [.ausschuesse, .gruppe, .verbund, .sparbezeichnung, .sparbuch, .verbraucher, .aushang, .jugend,
      .wertstellung, .information, .zinsrisiko, .beschwerde, .schluesselfunktion]
  | .bankartigeNebendienstleistung => []
  | .liquiditaet => [.liquiditaet]
  | .liquiditaetUndVerschuldung => [.liquiditaet]
  | .ohneCrrGleichstellungUndPuffer => []
  | .notarielleTreuhand => []
  | .immobilienfonds => [.zinsrisiko, .liquiditaet, .compliance, .kapital]
  | .vorsorgekasse => [.zinsrisiko, .compliance, .kapital, .beschwerde]

/-- Regelungen, bei denen die Teilausnahme nur einzelne Geschäfte trifft oder der Umfang unklar ist. -/
def nurTeilweise : TeilUmfang → List Regelung
  | .oekbAusfuhr => [.zinsrisiko, .liquiditaet]
  | .foerderdarlehen => []
  | .wechselstube => [.verbund]
  | .kstgInstitut => []
  | .foerderKreditinstitut => []
  | .bankartigeNebendienstleistung => []
  | .liquiditaet => []
  | .liquiditaetUndVerschuldung => []
  | .ohneCrrGleichstellungUndPuffer => []
  | .notarielleTreuhand => [.kapital]
  | .immobilienfonds => []
  | .vorsorgekasse => []

/-- Gilt die Regelung für dieses Institut? `investment`: zum Investmentgeschäft berechtigt (§ 3 Abs 4).
    * @key p3/abs4a/satz1 -/
def gilt (investment : Bool) (u : Umfang) (r : Regelung) : Wertung :=
  if investment then .offen
  else match u with
    | .keine => .ja
    | .ganz => .nein
    | .ganzAusserUebertrageneAufgaben => .nein
    | .insoweitEigentuemlich => .nein
    | .insoweitMitGegenausnahmen => if r == .sparbezeichnung || r == .bankgeheimnisAbs4 then .ja else .nein
    | .teilweise t => if (herausgenommen t).contains r then .nein else if (nurTeilweise t).contains r then .offen else .ja

/-- Pflicht oder Beschränkung unter dem Vorbehalt des § 3: Gilt die Regelung nicht, besteht sie nicht. -/
def unter (investment : Bool) (u : Umfang) (r : Regelung) (folge : Wertung) : Wertung := (gilt investment u r).und folge

/-- „Zulässig“, „erfüllt“ oder „geeignet“: Gilt die Regelung nicht oder ist das unklar, ist das Ergebnis `offen`, denn eine Regel,
    die nicht gilt, kann weder erfüllt noch verletzt sein. -/
def nurWennGilt (investment : Bool) (u : Umfang) (r : Regelung) (folge : Wertung) : Wertung :=
  if gilt investment u r == .ja then folge else .offen

/-- Pflicht, die das Gesetz an die erhebliche Bedeutung knüpft (Ausschüsse, Risikomanagementabteilung, Compliance-Funktion). Die
    Oesterreichische Kontrollbank muss sie nach § 3 Abs 1 Z 7 jedenfalls einrichten, die Entwicklungsbank nicht; der Umfang der
    Ausnahme unterscheidet die beiden nicht, daher bleibt es dort ohne erhebliche Bedeutung `offen`. -/
def beiErheblicherBedeutung (investment : Bool) (u : Umfang) (r : Regelung) (erheblicheBedeutung : Bool) : Wertung :=
  unter investment u r
    (if erheblicheBedeutung then .ja else if u == .teilweise .oekbAusfuhr then .offen else .nein)

/-- **Vorbehalt:** Ohne Ausnahme gilt alles, ganz ausgenommen nichts; Versicherer führen nur die Sparbezeichnungsregel und
    § 38 Abs 4; das Förder-Kreditinstitut behält §§ 38 bis 39b, nicht §§ 31 bis 37a; die Wechselstube behält Bankgeheimnis und
    Sorgfalt; Vorsorgekassen keine Compliance-Pflicht, keine §§ 39a und 39e; beim Investmentgeschäft bleibt alles offen. -/
theorem bwg_sorgfalt_geltung :
    gilt false .keine .sparbuch = .ja ∧ gilt false .ganz .bankgeheimnis = .nein ∧
    gilt false .ganzAusserUebertrageneAufgaben .sorgfalt = .nein ∧ gilt false .insoweitEigentuemlich .jugend = .nein ∧
    gilt false .insoweitMitGegenausnahmen .sparbezeichnung = .ja ∧ gilt false .insoweitMitGegenausnahmen .bankgeheimnisAbs4 = .ja ∧
    gilt false .insoweitMitGegenausnahmen .sparbuch = .nein ∧ gilt false (.teilweise .foerderKreditinstitut) .sparbuch = .nein ∧
    gilt false (.teilweise .foerderKreditinstitut) .bankgeheimnis = .ja ∧ gilt false (.teilweise .foerderKreditinstitut) .verguetung = .ja ∧
    gilt false (.teilweise .foerderKreditinstitut) .ausschuesse = .nein ∧ gilt false (.teilweise .wechselstube) .jugend = .nein ∧
    gilt false (.teilweise .wechselstube) .bankgeheimnis = .ja ∧ gilt false (.teilweise .wechselstube) .verbund = .offen ∧
    gilt false (.teilweise .vorsorgekasse) .compliance = .nein ∧ gilt false (.teilweise .vorsorgekasse) .liquiditaet = .ja ∧
    gilt false (.teilweise .immobilienfonds) .kapital = .nein ∧ gilt false (.teilweise .oekbAusfuhr) .liquiditaet = .offen ∧
    gilt false (.teilweise .kstgInstitut) .kapital = .nein ∧ gilt false (.teilweise .liquiditaet) .liquiditaet = .nein ∧
    gilt false (.teilweise .notarielleTreuhand) .kapital = .offen ∧ gilt false (.teilweise .foerderdarlehen) .sorgfalt = .nein ∧
    gilt true .keine .sorgfalt = .offen ∧
    unter false .ganz .sorgfalt .ja = .nein ∧ nurWennGilt false .ganz .sorgfalt .nein = .offen ∧
    nurWennGilt false .keine .sorgfalt .nein = .nein ∧ unter false .keine .sorgfalt .ja = .ja ∧
    beiErheblicherBedeutung false .keine .ausschuesse true = .ja ∧ beiErheblicherBedeutung false .keine .ausschuesse false = .nein ∧
    beiErheblicherBedeutung false (.teilweise .oekbAusfuhr) .ausschuesse false = .offen ∧
    beiErheblicherBedeutung false (.teilweise .oekbAusfuhr) .compliance true = .ja := by
  decide

/-- Alle Regelungen, in der Reihenfolge der Paragrafen. -/
def alleRegelungen : List Regelung :=
  [.ausschuesse, .gruppe, .verbund, .sparbezeichnung, .sparbuch, .verbraucher, .aushang, .jugend, .wertstellung, .information,
   .bankgeheimnis, .bankgeheimnisAbs4, .sorgfalt, .zinsrisiko, .liquiditaet, .risikoabteilung, .compliance, .kapital, .verguetung,
   .beschwerde, .schluesselfunktion]

/-- Welche Regelungen jede Teilausnahme herausnimmt oder offen lässt, vollständig über alle Regelungen. -/
theorem bwg_sorgfalt_herausgenommen :
    alleRegelungen.filter (fun r => gilt false (.teilweise .oekbAusfuhr) r == .nein) = [] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .foerderdarlehen) r == .nein) = [.ausschuesse, .gruppe, .verbund,
      .sparbezeichnung, .sparbuch, .verbraucher, .aushang, .jugend, .wertstellung, .information, .bankgeheimnis,
      .bankgeheimnisAbs4, .sorgfalt, .zinsrisiko, .liquiditaet, .risikoabteilung, .compliance, .kapital, .verguetung, .beschwerde,
      .schluesselfunktion] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .wechselstube) r == .nein) = [.gruppe, .sparbezeichnung, .sparbuch,
      .verbraucher, .jugend, .wertstellung, .liquiditaet, .kapital] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .kstgInstitut) r == .nein) = [.kapital] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .foerderKreditinstitut) r == .nein) = [.ausschuesse, .gruppe, .verbund,
      .sparbezeichnung, .sparbuch, .verbraucher, .aushang, .jugend, .wertstellung, .information, .zinsrisiko, .beschwerde,
      .schluesselfunktion] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .bankartigeNebendienstleistung) r == .nein) = [] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .liquiditaet) r == .nein) = [.liquiditaet] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .liquiditaetUndVerschuldung) r == .nein) = [.liquiditaet] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .ohneCrrGleichstellungUndPuffer) r == .nein) = [] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .notarielleTreuhand) r == .nein) = [] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .immobilienfonds) r == .nein) = [.zinsrisiko, .liquiditaet, .compliance, .kapital] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .vorsorgekasse) r == .nein) = [.zinsrisiko, .compliance, .kapital, .beschwerde] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .oekbAusfuhr) r == .offen) = [.zinsrisiko, .liquiditaet] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .wechselstube) r == .offen) = [.verbund] ∧
    alleRegelungen.filter (fun r => gilt false (.teilweise .notarielleTreuhand) r == .offen) = [.kapital] := by
  decide

end AustrianLawLean.BWG.SorgfaltGeltung
