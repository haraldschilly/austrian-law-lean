import AustrianLawLean.BWG.SorgfaltGeltung

/-!
# Vergütung: wer Risikoträger ist, Obergrenze der variablen Vergütung, Zurückstellung, Instrumente, Ausnahmen (§ 39b BWG mit Anlage)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 39b (`NOR40281362`), Anl. 7 (`NOR40281386`, Anlage zu § 39b).

Zitate:
* **§ 39b BWG:**
  * § 39b Abs 1: „Bei der Festlegung und Anwendung der Vergütungspolitik und -praktiken einschließlich der Gehälter und freiwilligen Rentenzahlungen für Mitarbeiterkategorien, deren berufliche Tätigkeit sich wesentlich auf das Risikoprofil des Kreditinstituts auswirkt, haben die Kreditinstitute die in Anlage zu § 39b genannten Grundsätze auf eine Weise anzuwenden, die ihrer Größe, ihrer internen Organisation und der Art, dem Umfang und der Komplexität ihrer Geschäfte sowie den Mitarbeiterkategorien, der Art und der Höhe ihrer Vergütung sowie der Auswirkung ihrer Tätigkeit auf das Risikoprofil angemessen ist.“
  * § 39b Abs 2 Satz 1: „Die Mitarbeiterkategorien, deren berufliche Tätigkeit sich gemäß Abs. 1 wesentlich auf das Risikoprofil des Kreditinstituts auswirkt, umfassen jedenfalls die folgenden Personengruppen:“
  * § 39b Abs 2 Z 1: „die Geschäftsleiter, die Mitglieder des Aufsichtsrates und die Mitglieder des höheren Managements;“
  * § 39b Abs 2 Z 2: „Mitarbeiter mit Managementverantwortung für die internen Kontrollfunktionen oder wesentliche Geschäftsbereiche des Kreditinstituts;“
  * § 39b Abs 2 Z 3 Satz 1: „Mitarbeiter, die im vorhergehenden Geschäftsjahr Anspruch auf eine Vergütung in beträchtlicher Höhe hatten, sofern folgende Bedingungen erfüllt sind:“
  * § 39b Abs 2 Z 3 lit a: „die Vergütung des jeweiligen Mitarbeiters betrug mindestens 500 000 Euro und entsprach mindestens der durchschnittlichen Vergütung der Geschäftsleitung, des Aufsichtsrates und der Mitglieder des höheren Managements gemäß Z 1 und“
  * § 39b Abs 2 Z 3 lit b: „die jeweiligen Mitarbeiter üben die berufliche Tätigkeit in einem wesentlichen Geschäftsbereich aus, wobei es sich um eine Tätigkeit handelt, die sich erheblich auf das Risikoprofil des betreffenden Geschäftsbereichs auswirkt.“
  * § 39b Abs 3 Satz 1: „Ergänzend zu den Fällen des § 30 Abs. 7 dritter Satz sind Abs. 1 und 2 in Verbindung mit § 30 Abs. 7 erster und zweiter Satz auf die folgenden Institute einer Kreditinstitutsgruppe nicht anzuwenden:“
  * § 39b Abs 3 Z 1: „Tochterunternehmen mit Sitz im Inland, die besondere Vergütungsanforderungen außerhalb dieses Bundesgesetzes anzuwenden haben, die auf Anforderungen beruhen, die durch andere Rechtsakte der Union als die Richtlinie 2013/36/EU festgelegt sind,“
  * § 39b Abs 3 Z 2: „Tochterunternehmen mit Sitz in einem anderen Mitgliedstaat, die besondere Vergütungsanforderungen nach Maßgabe anderer Rechtsakte der Union als der Richtlinie 2013/36/EU anzuwenden haben, und“
  * § 39b Abs 3 Z 3: „Tochterunternehmen mit Sitz in einem Drittland, die besondere Vergütungsanforderungen nach Maßgabe anderer Rechtsakte der Union als der Richtlinie 2013/36/EU anzuwenden hätten, wenn sie ihren Sitz in der Europäischen Union hätten.“
  * § 39b Abs 4 Satz 1: „Abweichend von Abs. 3 sind Abs. 1 und 2 in Verbindung mit § 30 Abs. 7 erster und zweiter Satz auf einzelne Mitarbeiter von Instituten einer Kreditinstitutsgruppe anzuwenden, wenn die folgenden Voraussetzungen erfüllt sind und § 30 Abs. 7 dritter Satz nicht anwendbar ist:“
  * § 39b Abs 4 Z 1: „Das Institut unterliegt weder dem Anwendungsbereich dieses Bundesgesetzes noch der Richtlinie 2013/36/EU;“
  * § 39b Abs 4 Z 2: „das Institut ist entweder eine Vermögensverwaltungsgesellschaft gemäß Art. 4 Abs. 1 Nr. 19 der Verordnung (EU) Nr. 575/2013 oder ein Unternehmen, das die in Anhang I Abschnitt A Nr. 2, 3, 4, 6 und 7 der Richtlinie 2014/65/EU aufgeführten Wertpapierdienstleistungen und Anlagetätigkeiten ausführt und“
  * § 39b Abs 4 Z 3: „die Mitarbeiter des Instituts sind damit beauftragt, berufliche Tätigkeiten auszuführen, die sich direkt und wesentlich auf das Risikoprofil oder die Geschäftstätigkeit der Institute innerhalb der Kreditinstitutsgruppe auswirken.“
* **Anlage zu § 39b BWG:**
  * Z 7 lit c (Auszug): „ausnahmsweise kann eine garantierte variable Vergütung im Zusammenhang mit der Einstellung neuer Mitarbeiter gewährt werden, wenn sie auf das erste Jahr der Beschäftigung beschränkt ist und das Kreditinstitut über eine solide und ausreichende Eigenmittelausstattung verfügt.“
  * Z 8a Satz 2: „Dabei darf der Betrag der variablen Vergütungskomponente den Betrag der fixen Vergütungskomponente nicht überschreiten.“
  * Z 8b (Auszug): „Abweichend von Z 8a kann die variable Vergütungskomponente durch einen Beschluss der Aktionäre oder sonstigen Gesellschafter auf bis zu 200 vH der fixen Vergütungskomponente erhöht werden“
  * Z 8b lit d Satz 1: „Eine wirksame Beschlussfassung erfordert die Anwesenheit von mindestens der Hälfte des stimmberechtigen Kapitals und eine Stimmenmehrheit von 66 vH.“
  * Z 8b lit d Satz 2: „Abweichend davon kann ein wirksamer Beschluss bei Nichterreichen des erforderlichen Anwesenheitsquorums durch eine Stimmenmehrheit von 75 vH gefasst werden.“
  * Z 11 (Auszug): „Ein erheblicher Anteil, der mindestens 50 vH der variablen Vergütungskomponenten beträgt“
  * Z 12 (Auszug): „Ein erheblicher Anteil der variablen Vergütung, der mindestens 40 vH beträgt, wird während eines mindestens fünfjährigen Zeitraums zurückgestellt“
  * Z 12 Satz 3: „Macht die variable Komponente einen besonders hohen Betrag aus, so wird die Auszahlung von mindestens 60 vH des Betrags zurückgestellt.“
  * Z 13 (Auszug): „Die in den Z 11, Z 12 Einleitungsteil sowie Z 12 lit. b zweiter und dritter Satz angeführten Grundsätze sind nicht anzuwenden auf:“
  * Z 13 lit b: „Mitarbeiter, deren jährliche variable Vergütung 50 000 Euro nicht übersteigt und nicht mehr als ein Drittel der Gesamtjahresvergütung des jeweiligen Mitarbeiters ausmacht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze; Justiz, VwGH, VfGH): „BWG §39b“ und „BWG 1993 §39b“. Die Volltextsuche ist nicht gemacht.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Beträge in Cent, Anteile in Prozent. Die Bilanzsumme ist der Durchschnitt der letzten vier Jahre (Eingabe). Die Grenze von einem Drittel der Gesamtjahresvergütung ist mit dreimal der variablen gegen die Gesamtvergütung gerechnet. Die Mindest- und Höchstanteile sind wörtlich gerechnet. Die Anlage zu § 39b ist nur in den gerechneten Ziffern (7c, 8a, 8b, 11, 12, 13) abgebildet.

## Nicht modelliert

* @nicht-modelliert p39b/abs1: Verhältnismäßigkeit der Anwendung der Anlage ohne Maßstab für den Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39b BWG und Anlage: Risikoträger, Ausnahmen in der Gruppe, Höchstverhältnis, Zurückstellung, Instrumente, Bagatellgrenze | `bwg_verg_traeger`, `bwg_verg_hoehe`, `bwg_verg_deminimis`

namespace AustrianLawLean.BWG.Verguetung

open Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.SorgfaltGeltung

/-- Wer bewertet wird. -/
structure Mitarbeiter where
  /-- Geschäftsleiter, Aufsichtsratsmitglied oder höheres Management (Z 1). -/
  leitungsorgan : Bool
  /-- Managementverantwortung für interne Kontrollfunktionen oder wesentliche Geschäftsbereiche (Z 2). -/
  kontrollOderBereichsleitung : Bool
  /-- Anspruch auf eine Vergütung im vorhergehenden Geschäftsjahr, in Cent. -/
  verguetungVorjahrCent : Nat
  /-- Durchschnittliche Vergütung von Geschäftsleitung, Aufsichtsrat und höherem Management, in Cent. -/
  durchschnittLeitungCent : Nat
  /-- Tätigkeit in einem wesentlichen Geschäftsbereich mit erheblicher Auswirkung auf dessen Risikoprofil. -/
  wesentlicherBereich : Bool
  deriving DecidableEq, Repr

/-- Zählt die Person jedenfalls zu den Risikoträgern? Die Aufzählung ist nicht abschließend („jedenfalls“), daher sonst `offen`.
    * @key p39b/abs2/satz1
    * @key p39b/abs2/z1
    * @key p39b/abs2/z2
    * @key p39b/abs2/z3/satz1
    * @key p39b/abs2/z3/lita
    * @key p39b/abs2/z3/litb -/
def risikotraeger (investment : Bool) (u : Umfang) (m : Mitarbeiter) : Wertung :=
  nurWennGilt investment u .verguetung
    (if m.leitungsorgan || m.kontrollOderBereichsleitung ||
        (decide (50000000 ≤ m.verguetungVorjahrCent) && decide (m.durchschnittLeitungCent ≤ m.verguetungVorjahrCent) &&
          m.wesentlicherBereich) then .ja else .offen)

/-- Ein Tochterunternehmen einer Kreditinstitutsgruppe. -/
structure Tochter where
  /-- Besondere Vergütungsanforderungen nach anderen Rechtsakten der Union als der RL 2013/36/EU (Z 1 bis 3). -/
  eigeneUnionsregeln : Bool
  /-- Weder BWG noch RL 2013/36/EU unterworfen. -/
  ausserhalbBwgUndCrd : Bool
  /-- Vermögensverwaltungsgesellschaft oder Wertpapierdienstleister nach Abs 4 Z 2. -/
  vermoegensverwalterOderWertpapierdienstleister : Bool
  /-- Die Mitarbeiter wirken sich direkt und wesentlich auf Risikoprofil oder Geschäft der Gruppeninstitute aus. -/
  mitarbeiterWesentlich : Bool
  /-- § 30 Abs 7 dritter Satz ist anwendbar. -/
  paragraph30Abs7Satz3 : Bool
  deriving DecidableEq, Repr

/-- Sind die Vergütungsgrundsätze auf einzelne Mitarbeiter dieses Tochterunternehmens anzuwenden? Im Fall des § 30 Abs 7 dritter Satz
    nein (Abs 3 „Ergänzend zu den Fällen“); sonst geht Abs 4 (ja) Abs 3 (nein) vor; im Übrigen sagt § 39b nichts.
    * @key p39b/abs3/satz1
    * @key p39b/abs3/z1
    * @key p39b/abs3/z2
    * @key p39b/abs3/z3
    * @key p39b/abs4/satz1
    * @key p39b/abs4/z1
    * @key p39b/abs4/z2
    * @key p39b/abs4/z3 -/
def aufTochterAnwenden (t : Tochter) : Wertung :=
  if t.paragraph30Abs7Satz3 then .nein
  else if t.ausserhalbBwgUndCrd && t.vermoegensverwalterOderWertpapierdienstleister && t.mitarbeiterWesentlich then .ja
  else if t.eigeneUnionsregeln then .nein else .offen

/-- Der Beschluss, die variable Vergütung auf bis zu 200 vH zu erhöhen. -/
structure Beschluss where
  /-- Umfangreiche Empfehlung vorher, FMA informiert, Gesellschafter fristgerecht verständigt. -/
  verfahrenEingehalten : Bool
  /-- Anteil des stimmberechtigten Kapitals, der anwesend war, in Prozent. -/
  anwesendProzent : Nat
  /-- Zustimmung in Prozent der Stimmen. -/
  zustimmungProzent : Nat
  /-- Die direkt betroffenen Mitarbeiter haben nicht mitgestimmt. -/
  betroffeneAusgeschlossen : Bool
  deriving DecidableEq, Repr

/-- Ist der Beschluss wirksam? Bei mindestens der Hälfte des Kapitals 66 vH der Stimmen, sonst 75 vH. -/
def beschlussWirksam (b : Beschluss) : Bool :=
  b.verfahrenEingehalten && b.betroffeneAusgeschlossen &&
    (if 50 ≤ b.anwesendProzent then decide (66 ≤ b.zustimmungProzent) else decide (75 ≤ b.zustimmungProzent))

/-- Ist das Höchstverhältnis eingehalten? Die variable höchstens so hoch wie die fixe Vergütung; mit wirksamem Beschluss bis zum
    Doppelten. -/
def hoechstverhaeltnis (investment : Bool) (u : Umfang) (fixCent variabelCent : Nat) (b : Option Beschluss) : Wertung :=
  nurWennGilt investment u .verguetung
    (if decide (variabelCent ≤ fixCent) then .ja
     else if decide (variabelCent ≤ 2 * fixCent) && (b.map beschlussWirksam).getD false then .ja else .nein)

/-- Darf eine garantierte variable Vergütung gewährt werden? Nur bei der Einstellung, für das erste Jahr und bei solider
    Eigenmittelausstattung. -/
def garantierteVariable (investment : Bool) (u : Umfang) (einstellung nurErstesJahr soliderKapital : Bool) : Wertung :=
  nurWennGilt investment u .verguetung (if einstellung && nurErstesJahr && soliderKapital then .ja else .nein)

/-- Reicht der Anteil in Aktien oder gleichwertigen Instrumenten? Mindestens die Hälfte der variablen Vergütung (Z 11).
    `ausgenommen`: eine Ausnahme der Z 13 liegt vor (`grundsaetzeAusgenommen`); dann gilt der Grundsatz nicht, und es bleibt `offen`. -/
def instrumenteGenuegen (investment : Bool) (u : Umfang) (ausgenommen : Bool) (variabelCent instrumenteCent : Nat) : Wertung :=
  nurWennGilt investment u .verguetung
    (if ausgenommen then .offen else if decide (variabelCent ≤ 2 * instrumenteCent) then .ja else .nein)

/-- Reicht die Zurückstellung? Mindestens 40 vH, bei besonders hohem Betrag mindestens 60 vH, über mindestens fünf Jahre (Z 12).
    `ausgenommen` wie bei `instrumenteGenuegen`. -/
def zurueckstellung (investment : Bool) (u : Umfang) (ausgenommen : Bool) (variabelCent zurueckCent jahre : Nat) (besondersHoch : Wertung) : Wertung :=
  nurWennGilt investment u .verguetung
    (if ausgenommen then .offen
     else if decide (jahre < 5) || decide (zurueckCent * 100 < variabelCent * 40) then .nein
     else if decide (variabelCent * 60 ≤ zurueckCent * 100) then .ja
     else match besondersHoch with | .ja => .nein | .nein => .ja | .offen => .offen)

/-- Wird der zurückgestellte Anteil nicht rascher erworben als anteilig? `nachJahren` seit Beginn der Zurückstellung über `dauer`
    Jahre. Auch dieser Satz steht im Einleitungsteil der Z 12; bei einer Ausnahme der Z 13 gilt er nicht. -/
def erwerbHoechstensAnteilig (zurueckCent erworbenCent nachJahren dauer : Nat) : Bool :=
  decide (erworbenCent * dauer ≤ zurueckCent * nachJahren)

/-- Das Institut für die Ausnahme nach Z 13 lit a. -/
structure Institut where
  /-- Großes CRR-Institut. -/
  grossesCrrInstitut : Bool
  /-- Bilanzsumme auf Einzelbasis, Durchschnitt der letzten vier Jahre, in Cent. -/
  bilanzschnittCent : Nat
  /-- Voraussetzungen des Art 4 Abs 1 Nr 145 Buchstaben c, d und e CRR. -/
  kriterienCde : Bool
  /-- Die FMA hat die Anwendung aufgetragen. -/
  fmaAuftrag : Bool
  deriving DecidableEq, Repr

/-- Sind Instrumente und Zurückstellung (Z 11, Z 12) nicht anzuwenden, weil das Institut klein genug ist? -/
def ausnahmeInstitut (i : Institut) : Bool :=
  !i.grossesCrrInstitut &&
    (decide (i.bilanzschnittCent ≤ 500000000000) ||
      (decide (i.bilanzschnittCent ≤ 1500000000000) && i.kriterienCde && !i.fmaAuftrag))

/-- Sind sie nicht anzuwenden, weil die variable Vergütung klein ist? Höchstens 50 000 Euro **und** höchstens ein Drittel der
    Gesamtjahresvergütung. -/
def ausnahmeMitarbeiter (variabelCent gesamtCent : Nat) : Bool :=
  decide (variabelCent ≤ 5000000) && decide (3 * variabelCent ≤ gesamtCent)

/-- Sind Z 11, Z 12 Einleitungsteil und Z 12 lit b zweiter und dritter Satz nicht anzuwenden? Eine der beiden Ausnahmen genügt. -/
def grundsaetzeAusgenommen (i : Institut) (variabelCent gesamtCent : Nat) : Bool :=
  ausnahmeInstitut i || ausnahmeMitarbeiter variabelCent gesamtCent

/-- Muster: Fachkraft mit 600 000 Euro in einem wesentlichen Bereich. -/
def haendlerin : Mitarbeiter := ⟨false, false, 60000000, 55000000, true⟩

/-- **Risikoträger und Töchter:** 500 000 Euro, mindestens der Leitungsdurchschnitt und wesentlicher Bereich zusammen. -/
theorem bwg_verg_traeger :
    risikotraeger false .keine haendlerin = .ja ∧
    risikotraeger false .keine { haendlerin with verguetungVorjahrCent := 50000000, durchschnittLeitungCent := 50000000 } = .ja ∧
    risikotraeger false .keine { haendlerin with verguetungVorjahrCent := 49999999, durchschnittLeitungCent := 1 } = .offen ∧
    risikotraeger false .keine { haendlerin with durchschnittLeitungCent := 60000001 } = .offen ∧
    risikotraeger false .keine { haendlerin with wesentlicherBereich := false } = .offen ∧
    risikotraeger false .keine { haendlerin with verguetungVorjahrCent := 0, leitungsorgan := true } = .ja ∧
    risikotraeger false .keine { haendlerin with verguetungVorjahrCent := 0, kontrollOderBereichsleitung := true } = .ja ∧
    risikotraeger false .ganz haendlerin = .offen ∧
    aufTochterAnwenden ⟨true, false, false, false, false⟩ = .nein ∧ aufTochterAnwenden ⟨true, true, true, true, false⟩ = .ja ∧
    aufTochterAnwenden ⟨false, true, true, true, false⟩ = .ja ∧ aufTochterAnwenden ⟨false, true, true, true, true⟩ = .nein ∧
    aufTochterAnwenden ⟨false, false, true, true, false⟩ = .offen ∧ aufTochterAnwenden ⟨false, true, false, true, false⟩ = .offen ∧
    aufTochterAnwenden ⟨false, true, true, false, false⟩ = .offen := by
  decide

/-- Muster: Beschluss mit knapper Mehrheit bei halbem Kapital. -/
def beschluss : Beschluss := ⟨true, 50, 66, true⟩

/-- **Höhe, Zurückstellung, Instrumente:** bis zum Fixum; bis zum Doppelten mit Beschluss (50/66 oder unter 50/75); 40 und 60 vH. -/
theorem bwg_verg_hoehe :
    hoechstverhaeltnis false .keine 100 100 none = .ja ∧ hoechstverhaeltnis false .keine 100 101 none = .nein ∧
    hoechstverhaeltnis false .keine 100 200 (some beschluss) = .ja ∧ hoechstverhaeltnis false .keine 100 201 (some beschluss) = .nein ∧
    hoechstverhaeltnis false .keine 100 150 (some { beschluss with zustimmungProzent := 65 }) = .nein ∧
    hoechstverhaeltnis false .keine 100 150 (some { beschluss with anwesendProzent := 49 }) = .nein ∧
    hoechstverhaeltnis false .keine 100 150 (some { beschluss with anwesendProzent := 49, zustimmungProzent := 75 }) = .ja ∧
    hoechstverhaeltnis false .keine 100 150 (some { beschluss with verfahrenEingehalten := false }) = .nein ∧
    hoechstverhaeltnis false .keine 100 150 (some { beschluss with betroffeneAusgeschlossen := false }) = .nein ∧
    garantierteVariable false .keine true true true = .ja ∧ garantierteVariable false .keine false true true = .nein ∧
    garantierteVariable false .keine true false true = .nein ∧ garantierteVariable false .keine true true false = .nein ∧
    instrumenteGenuegen false .keine false 100 50 = .ja ∧ instrumenteGenuegen false .keine false 101 50 = .nein ∧
    instrumenteGenuegen false .keine true 101 50 = .offen ∧ instrumenteGenuegen false .ganz false 101 50 = .offen ∧
    zurueckstellung false .keine true 100 0 0 .ja = .offen ∧
    zurueckstellung false .keine false 100 60 5 .ja = .ja ∧ zurueckstellung false .keine false 100 59 5 .ja = .nein ∧
    zurueckstellung false .keine false 100 40 5 .nein = .ja ∧ zurueckstellung false .keine false 100 39 5 .nein = .nein ∧
    zurueckstellung false .keine false 100 40 4 .nein = .nein ∧ zurueckstellung false .keine false 100 40 5 .offen = .offen ∧
    zurueckstellung false .keine false 100 60 5 .offen = .ja ∧
    zurueckstellung false .keine false 10000 3999 5 .nein = .nein ∧ zurueckstellung false .keine false 10000 5999 5 .ja = .nein ∧
    beschlussWirksam ⟨true, 40, 74, true⟩ = false ∧
    erwerbHoechstensAnteilig 100 40 2 5 = true ∧ erwerbHoechstensAnteilig 100 41 2 5 = false := by
  decide

/-- Muster: kleines Institut. -/
def klein : Institut := ⟨false, 500000000000, false, false⟩

/-- **Bagatellgrenzen:** 5 und 15 Milliarden Euro, 50 000 Euro und ein Drittel; der FMA-Auftrag gilt nur über fünf Milliarden. -/
theorem bwg_verg_deminimis :
    ausnahmeInstitut klein = true ∧ ausnahmeInstitut { klein with bilanzschnittCent := 500000000001 } = false ∧
    ausnahmeInstitut { klein with bilanzschnittCent := 1500000000000, kriterienCde := true } = true ∧
    ausnahmeInstitut { klein with bilanzschnittCent := 1500000000001, kriterienCde := true } = false ∧
    ausnahmeInstitut { klein with bilanzschnittCent := 600000000000, kriterienCde := true, fmaAuftrag := true } = false ∧
    ausnahmeInstitut { klein with fmaAuftrag := true } = true ∧
    ausnahmeInstitut { klein with grossesCrrInstitut := true } = false ∧
    ausnahmeMitarbeiter 5000000 15000000 = true ∧ ausnahmeMitarbeiter 5000001 20000000 = false ∧
    ausnahmeMitarbeiter 5000000 14999999 = false ∧
    grundsaetzeAusgenommen { klein with grossesCrrInstitut := true } 100 1000 = true ∧
    grundsaetzeAusgenommen klein 10000000 10000000 = true ∧
    grundsaetzeAusgenommen { klein with grossesCrrInstitut := true } 10000000 10000000 = false := by
  decide

end AustrianLawLean.BWG.Verguetung
