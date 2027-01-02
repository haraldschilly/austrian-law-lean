import AustrianLawLean.BWG.PufferGeltung

/-!
# Großkredite: Zustimmung und Offenlegung (§ 28b BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 28b (`NOR40174434`). Art 392 und 389 der Verordnung (EU) Nr. 575/2013 (CRR) in der Fassung der Verordnung (EU) 2019/876
(Großkredit ab 10 vH des Kernkapitals), über CELLAR (© Europäische Union) gelesen.

Zitate:
* **§ 28b BWG:**
  * § 28b Abs 1 Satz 1: „Jeder gemäß Art. 392 der Verordnung (EU) Nr. 575/2013 ermittelte Großkredit, der mindestens 500 000 Euro beträgt, bedarf unbeschadet der Wirksamkeit des Rechtsgeschäftes der ausdrücklichen vorherigen Zustimmung des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans des Kreditinstitutes.“
  * § 28b Abs 1 Satz 2: „Vorratsbeschlüsse sind hierbei unzulässig.“
  * § 28b Abs 1 Satz 3: „Dem Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan des Kreditinstitutes ist über jeden Großkredit mindestens einmal jährlich zu berichten.“
  * § 28b Abs 1 Satz 4: „Übt ein Zentralstaat, dem gemäß Art. 114 der Verordnung (EU) Nr. 575/2013 ein Risikogewicht von nicht mehr als 100 vH zuzuordnen ist, die direkte Kontrolle über eine oder mehr als eine natürliche oder juristische Person aus oder besteht zwischen einem solchen Zentralstaat und einer oder mehr als einer natürlichen oder juristischen Person eine direkte Abhängigkeit, so kann der Zentralstaat für die Zwecke dieses Absatzes abweichend von Art. 4 Abs. 1 Nummer 39 der Verordnung (EU) Nr. 575/2013 bei der Gruppenbildung außer Betracht bleiben.“
  * § 28b Abs 1 Satz 5: „Dies gilt auch im Falle von regionalen und lokalen Gebietskörperschaften, auf die Art. 115 Abs. 2 der Verordnung (EU) Nr. 575/2013 Anwendung findet und denen demzufolge ein Risikogewicht von nicht mehr als 100 vH zuzuordnen ist.“
  * § 28b Abs 2 Satz 1: „Bei Großkrediten im Sinne des Art. 392 der Verordnung (EU) Nr. 575/2013 oder mindestens 750 000 Euro betragenden Forderungen im Sinne des Art. 389 der Verordnung (EU) Nr. 575/2013 haben sich die Geschäftsleiter des Kreditinstitutes vor Einräumung eines solchen Kredites an einen Kunden oder eine Gruppe verbundener Kunden die wirtschaftlichen Verhältnisse der Verpflichteten und Haftenden offenlegen zu lassen und sich für die Dauer der Einräumung über die wirtschaftliche Entwicklung der Verpflichteten und Haftenden sowie über die Werthaltigkeit und Durchsetzbarkeit von Sicherheiten ausreichend zu informieren sowie die laufende Vorlage von Jahresabschlüssen zu verlangen.“
  * § 28b Abs 2 Satz 2: „Bei Nichtvorlage von Jahresabschlüssen haben sich die Geschäftsleiter des Kreditinstitutes anderweitig ausreichend über die Verpflichteten und Haftenden zu informieren.“
  * § 28b Abs 2 Satz 3: „Der erste und zweite Satz gelten nicht für“
  * § 28b Abs 2 Z 1: „Forderungen bei Bund, Ländern, Gemeinden, Gebietskörperschaften mit Sitz im Ausland, Zentralbanken, Zentralstaaten, öffentlichen Stellen (Art. 4 Abs. 1 Nummer 8 der Verordnung (EU) Nr. 575/2013), internationalen Organisationen oder multilateralen Entwicklungsbanken,“
  * § 28b Abs 2 Z 2: „Guthaben bei Kreditinstituten,“
  * § 28b Abs 2 Z 3: „Treuhand- und durchlaufende Kredite, soweit das Kreditinstitut nur das Gestionsrisiko trägt, und“
  * § 28b Abs 2 Z 4: „Forderungen gegenüber dem EWR-Mutterkreditinstitut, dessen Tochterunternehmen und eigenen Tochterunternehmen, die in die Beaufsichtigung auf konsolidierter Basis einbezogen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. § 28b: keine Rechtssätze; Volltextsuche „§ 28b BWG“ (Justiz): keine Treffer.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Beträge in Cent. Die Forderung an eine Gruppe verbundener Kunden und das Kernkapital sind Eingaben; die
Wahlbefugnis bei Zentralstaaten und Gebietskörperschaften ist nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert p28b/abs1/satz3: Jährlicher Bericht an das Aufsichtsorgan.
* @nicht-modelliert p28b/abs1/satz4, p28b/abs1/satz5: Wahlbefugnis bei der Gruppenbildung mit Zentralstaaten und Gebietskörperschaften.
* @nicht-modelliert p28b/abs2/satz2: Anderweitige Information bei fehlenden Jahresabschlüssen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28b BWG: Zustimmung des Aufsichtsrats zu Großkrediten ab 500 000 Euro und Offenlegung der Verhältnisse | `bwg_grosskredit`, `bwg_grosskredit_offenlegung`

namespace AustrianLawLean.BWG.Grosskredite

open Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-- Art 392 CRR: Die Forderung an Kunden oder Gruppe erreicht 10 vH des Kernkapitals. -/
def istGrosskredit (forderung kernkapital : Nat) : Bool := decide (kernkapital ≤ 10 * forderung)

/-- § 28b Abs 1 Satz 1: Braucht der Kredit die ausdrückliche vorherige Zustimmung des Aufsichtsrats? Großkredit **und** mindestens
    500 000 Euro. Die Wirksamkeit des Geschäfts bleibt unberührt. * @key p28b/abs1/satz1 -/
def zustimmungNoetig (investment : Bool) (u : Umfang) (forderung kernkapital : Nat) : Wertung :=
  unter investment u .grosskredit (Wertung.ofBool (istGrosskredit forderung kernkapital && decide (50000000 ≤ forderung)))

/-- § 28b Abs 1: Ist die Zustimmungspflicht erfüllt? `ja`, wenn keine Zustimmung nötig ist oder eine ausdrückliche, vorherige,
    auf diesen Kredit bezogene vorliegt. * @key p28b/abs1/satz2 -/
def zustimmungErfuellt (investment : Bool) (u : Umfang) (forderung kernkapital : Nat) (ausdruecklich vorherig vorratsbeschluss : Bool) :
    Wertung :=
  (zustimmungNoetig investment u forderung kernkapital).nicht.oder
    (Wertung.ofBool (ausdruecklich && vorherig && !vorratsbeschluss))

/-- Die Ausnahmen des Abs 2 Satz 3. -/
inductive Ausnahme28b where
  /-- Keine. -/
  | keine
  /-- Z 1: Bund, Länder, Gemeinden, ausländische Gebietskörperschaften, Zentralbanken, Zentralstaaten, öffentliche Stellen,
      internationale Organisationen, Entwicklungsbanken. -/
  | staat
  /-- Z 2: Guthaben bei Kreditinstituten. -/
  | bankguthaben
  /-- Z 3: Treuhand- und durchlaufender Kredit; `nurGestionsrisiko`: das Institut trägt nur das Gestionsrisiko. -/
  | treuhand (nurGestionsrisiko : Bool)
  /-- Z 4: Forderung gegen das EWR-Mutterinstitut oder seine konsolidiert beaufsichtigten Töchter. -/
  | gruppe
  deriving DecidableEq, Repr

/-- § 28b Abs 2 Satz 3: Greift eine Ausnahme? * @key p28b/abs2/z1 * @key p28b/abs2/z2 * @key p28b/abs2/z3 * @key p28b/abs2/z4 -/
def ausnahmeGreift : Ausnahme28b → Bool
  | .keine => false
  | .staat => true
  | .bankguthaben => true
  | .treuhand nur => nur
  | .gruppe => true

/-- § 28b Abs 2: Müssen sich die Geschäftsleiter die wirtschaftlichen Verhältnisse offenlegen lassen und Jahresabschlüsse
    verlangen? Großkredit **oder** Forderung ab 750 000 Euro, außer bei den Ausnahmen.
    * @key p28b/abs2/satz1
    * @key p28b/abs2/satz3 -/
def offenlegungNoetig (investment : Bool) (u : Umfang) (forderung kernkapital : Nat) (a : Ausnahme28b) : Wertung :=
  unter investment u .grosskredit
    (Wertung.ofBool ((istGrosskredit forderung kernkapital || decide (75000000 ≤ forderung)) && !ausnahmeGreift a))

/-- **Zustimmung:** Bei 2 Mio Euro Kernkapital ist ein Kredit ab 200 000 Euro ein Großkredit, zustimmungspflichtig erst ab
    500 000; bei 100 Mio sind 500 000 Euro kein Großkredit. Vorratsbeschluss und nachträgliche Zustimmung genügen nicht. -/
theorem bwg_grosskredit :
    istGrosskredit 20000000 200000000 = true ∧ istGrosskredit 19999999 200000000 = false ∧
    zustimmungNoetig false .keine 20000000 200000000 = .nein ∧ zustimmungNoetig false .keine 50000000 200000000 = .ja ∧
    zustimmungNoetig false .keine 49999999 200000000 = .nein ∧ zustimmungNoetig false .keine 50000000 10000000000 = .nein ∧
    zustimmungErfuellt false .keine 50000000 200000000 true true false = .ja ∧
    zustimmungErfuellt false .keine 50000000 200000000 true false false = .nein ∧
    zustimmungErfuellt false .keine 50000000 200000000 true true true = .nein ∧
    zustimmungErfuellt false .keine 50000000 200000000 false true false = .nein ∧
    zustimmungErfuellt false .keine 49999999 200000000 false false false = .ja ∧
    zustimmungNoetig false (.teilweise .foerderKreditinstitut) 50000000 200000000 = .nein := by
  decide

/-- **Offenlegung:** Ab 750 000 Euro auch ohne Großkredit; Forderungen an den Bund und Guthaben sind ausgenommen, Treuhandkredite
    nur ohne eigenes Risiko. -/
theorem bwg_grosskredit_offenlegung :
    offenlegungNoetig false .keine 75000000 10000000000 .keine = .ja ∧ offenlegungNoetig false .keine 74999999 10000000000 .keine = .nein ∧
    offenlegungNoetig false .keine 20000000 200000000 .keine = .ja ∧ offenlegungNoetig false .keine 75000000 10000000000 .staat = .nein ∧
    offenlegungNoetig false .keine 75000000 10000000000 .bankguthaben = .nein ∧
    offenlegungNoetig false .keine 75000000 10000000000 .gruppe = .nein ∧
    offenlegungNoetig false .keine 75000000 10000000000 (.treuhand true) = .nein ∧
    offenlegungNoetig false .keine 75000000 10000000000 (.treuhand false) = .ja := by
  decide

end AustrianLawLean.BWG.Grosskredite
