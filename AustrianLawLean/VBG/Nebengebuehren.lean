import AustrianLawLean.GehG.Zulagen
import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VBG.Entlohnung
import AustrianLawLean.VBG.Einstufung

/-!
# Vertragsbedienstete des Bundes: Nebengebühren, Jubiläumszuwendung, Zulagen, Auslandsverwendung, Leistungsprämie (§§ 22, 22a, 22b VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 22 (`NOR40274582`), § 22a (`NOR40066758`), § 22b (`NOR40060252`). Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und
Gemeindebedienstete). Das Gehaltsgesetz 1956 ist noch nicht formalisiert; gelesen wurden §§ 15, 15a, 16, 17, 20c, 21g, 40c und 112j (Fassungen am
1. Jänner 2027).

Zitate:
* **§ 22 Abs 1 Satz 1 bis 3 VBG:** „Für die Nebengebühren, den Fahrtkostenzuschuss, die ökologische und nachhaltige Mobilitätsförderung für kurze Wegstrecken, die Jubiläumszuwendung und die Vergütung für Nebentätigkeit gelten die einschlägigen Bestimmungen für die Bundesbeamten sinngemäß.“ „Die Jubiläumszuwendung für den teilbeschäftigten Vertragsbediensteten ist jedoch nach jenem Teil des seiner Einstufung entsprechenden Monatsentgeltes zu bemessen, der seinem durchschnittlichen Beschäftigungsausmaß in seinem bisherigen Dienstverhältnis entspricht.“ „Dem Übertritt oder der Versetzung in den Ruhestand im Sinne des § 20c GehG ist das Enden des Dienstverhältnisses gleichzuhalten, wenn zum Zeitpunkt des Endens die Anspruchsvoraussetzungen auf eine Pensionsleistung nach § 253 in Verbindung mit § 617 Abs. 11 ASVG erfüllt sind.“
* **§ 22 Abs 1 Satz 4 und 5 VBG:** „Die §§ 15a, 16 und 17 GehG sind auf alle Fälle von Teilbeschäftigungen anzuwenden.“ „§ 20c Abs. 6 des Gehaltsgesetzes 1956 ist auf Vertragsbedienstete nicht anzuwenden.“
* **§ 22 Abs 4 Satz 1 VBG:** „Für den Anspruch auf Omnibuslenkerzulage, Pflegedienstzulage und Pflegedienst-Chargenzulage gelten die einschlägigen gesetzlichen Bestimmungen für die Bundesbeamten sinngemäß mit der Maßgabe, daß Vertragsbediensteten des Krankenpflegefachdienstes und Hebammen bis zur Entlohnungsstufe 10 die niedrigere und ab der Entlohnungsstufe 11 die höhere Pflegedienstzulage gebührt.“
* **§ 22a Satz 1 und 2 VBG:** „Auf den an einen im Ausland gelegenen Dienstort versetzten Vertragsbediensteten sind die §§ 21 bis 21h GehG sowie die zu ihrer Durchführung erlassenen Verordnungen anzuwenden.“ „Dabei entspricht dem Anspruch auf Gehalt (§ 21g Abs. 1 GehG) der Anspruch auf Monatsentgelt oder laufende Barleistungen des Sozialversicherungsträgers für die Zeit des Beschäftigungsverbotes nach § 3 Abs. 1 bis 3 und § 5 Abs. 1 MSchG.“
* **§ 22b VBG:** „§ 112j Abs. 1 bis 3 des Gehaltsgesetzes 1956 ist auf Vertragsbedienstete mit der Maßgabe anzuwenden, dass an die Stelle des Monatsbezuges des Beamten das Monatsentgelt des Vertragsbediensteten tritt.“ „Der Bezug einer Leistungsprämie nach dem ersten Satz in Verbindung mit § 112j Abs. 2 des Gehaltsgesetzes 1956 schließt für das betreffende Kalenderjahr den Bezug einer Leistungsprämie nach § 76 aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "VBG §22"` (15 Treffer, die ersten zehn gelesen), `"VBG §22a"` (1, gelesen), `"VBG §22b"` (0 Treffer in den
Rechtssätzen), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0122160 (10 ObS 39/07v):** »Bei den in § 22 Abs 1 VBG angesprochenen Nebengebühren handelt es sich um Geldleistungen, die zeit- oder mengenmäßige Mehrleistungen, Mehraufwendungen oder andere Besonderheiten des Dienstes abgelten oder Belohnungscharakter haben.«
* **OGH RS0081491 (9 ObA 305/89 u. a.):** »Die Nebengebühren nach § 22 Abs 1 Satz 1 VBG 1948 gehören nicht zu den in § 8 a Abs 1 VBG 1948 taxativ aufgezählten Zulagen.«
* **OGH RS0059637 (9 ObA 260/90, 9 ObA 61/03s):** die Verweisung auf die Beamtenbestimmungen ist zulässig, »es liegt keine unzulässige dynamische Verweisung vor«.
* **OGH RS0038209 (4 Ob 37/76 u. a.):** die Jubiläumszuwendung ist nach freiem Ermessen zu gewähren, der Gleichbehandlungsgrundsatz gibt aber einen Anspruch; die
  Verjährungsfrist beginnt mit der Fälligkeit.
* **OGH RS0128403 (8 ObA 67/12d, zum Tiroler Gemeinde-VBG, Analogie):** die Gewährung fällt nicht in das freie Ermessen; verweigert werden darf sie nur bei Vertrauensverlust aus objektiven Gründen.
* **OGH RS0082066 (4 Ob 7/67), zu §§ 22, 22a:** ein Verzicht auf Reisekostenersatz ist ein Sondervertrag nach § 36 VBG; nicht modelliert.

## Spannungen

### § 22 Abs 1 VBG mit § 20c GehG: Ermessen bei der Jubiläumszuwendung
**Art:** Ergänzung
**Wortlaut:** § 20c Abs 1 GehG sagt „kann“.
**Rechtsprechung:** RS0038209, RS0128403 (Analogie): bei Erfüllung der Voraussetzungen und Gleichbehandlung besteht ein Anspruch; Verweigerung nur bei Vertrauensverlust.
**Modell:** `jubilaeumsBetrag` rechnet die Höhe; ob gewährt wird, bleibt offen.

### § 22b VBG mit § 112j GehG: Verweis auf das aufgehobene Bundeshaushaltsgesetz
**Art:** Wortlaut
**Wortlaut:** § 112j Abs 1 GehG knüpft an die §§ 17a und 17b des Bundeshaushaltsgesetzes, BGBl. Nr. 213/1986; dieses Gesetz ist nach § 122 Abs 3 BHG 2013 mit Ablauf des 31. Dezember 2012 außer Kraft getreten.
**Rechtsprechung:** keine gefunden.
**Modell:** Ob eine Leistungsprämie noch gewährt werden kann, ist offen (siehe `site/fehler/`).

## Annahmen

Beträge in Cent. Das durchschnittliche Beschäftigungsausmaß als Bruch in Stunden. Bei § 40c GehG ist die Vergütung für Teilbeschäftigung anteilig nach der
Wochendienstzeit (Abs 4 sinngemäß). „Entsprechend verwendet“ ist Eingabe.

## Nicht modelliert

@nicht-modelliert p22/abs1/satz5: § 20c Abs 6 GehG (Zuwendung an Hinterbliebene) gilt nicht; daraus folgt in diesem Modul keine Rechnung

* Die Nebengebühren selbst (Überstunden-, Sonn- und Feiertagsvergütung und die weiteren nach §§ 16 bis 20d GehG, Fahrtkostenzuschuss, Mobilitätsförderung, Vergütung für Nebentätigkeit): gerechnet in `GehG.Nebengebuehren`, `GehG.Mehrdienste` und `GehG.Zulagen`.
* Die Auslandsverwendungszulagen der §§ 21 bis 21h GehG: gerechnet in `GehG.Ausland`; die Verordnungen dazu sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 Abs 1, 4 und 6, 22a, 22b VBG (Nebengebühren, Jubiläumszuwendung, Pflegedienstzulage, Ärztevergütung, Auslandsverwendung, Leistungsprämie), OGH RS0122160, RS0038209 | `vbg_jubilaeum_teilzeit_nie_mehr_als_voll`, `vbg_leistungspraemie_nach_haushaltsrecht_offen`

namespace AustrianLawLean.VBG.Nebengebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm)

/-! ## Nebengebühren bei Teilbeschäftigung (§ 22 Abs 1 Satz 1 und 4, § 15a GehG) -/

/-- Art der pauschalierten Nebengebühr nach § 15 Abs 1 GehG, soweit § 15a GehG unterscheidet. -/
inductive Pauschale where
  /-- Z 1 Überstunden, Z 3 Sonn- und Feiertage, Z 4 Journaldienst, Z 5 Bereitschaft. -/
  | mehrleistung
  /-- Alle anderen pauschalierten Nebengebühren. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Satz 4 VBG mit § 15a Abs 1 und 2 GehG: Pauschalierte Nebengebühren bei Teilbeschäftigung: Mehrleistungspauschalen entfallen, sonstige
    werden neu bemessen (`neuBemessen`, Betrag nach § 15 Abs 2 bis 5 GehG, Eingabe). Bei Wiedereingliederungsteilzeit nach Dienstunfall oder akuter
    psychischer Belastungsreaktion bleiben die sonstigen ungekürzt. @key p22/abs1/satz1 @key p22/abs1/satz4 -/
def pauschaleBeiTeilzeit (art : Pauschale) (neuBemessen voll : Nat) (wietNachUnfall : Bool) : Nat :=
  GehG.Nebengebuehren.pauschaleInMassnahme true (match art with | .mehrleistung => .ueberstunden | .sonstige => .gefahr) false wietNachUnfall
    neuBemessen voll

example : pauschaleBeiTeilzeit .mehrleistung 500 1000 false = 0 ∧ pauschaleBeiTeilzeit .mehrleistung 500 1000 true = 0 ∧
    pauschaleBeiTeilzeit .sonstige 500 1000 false = 500 ∧ pauschaleBeiTeilzeit .sonstige 500 1000 true = 1000 := by decide

/-! ## Jubiläumszuwendung (§ 22 Abs 1 Satz 2 und 3, § 20c GehG) -/

/-- § 20c Abs 1 GehG, sinngemäß: Die Zuwendung in Prozent des Monatsentgelts nach Dienstjahren: 25 Jahre 200, 40 Jahre 400; dazwischen und darunter
    nichts aus diesem Anlass. -/
def jubilaeumProzent (jahre : Nat) : Option Nat := GehG.Zulagen.jubilaeumProzent jahre

example : jubilaeumProzent 25 = some 200 ∧ jubilaeumProzent 40 = some 400 ∧ jubilaeumProzent 35 = none ∧ jubilaeumProzent 24 = none := by decide

/-- § 22 Abs 1 Satz 2 VBG: Bemessung der Zuwendung: der Prozentsatz vom Monatsentgelt der Einstufung, bei Teilbeschäftigung nach dem durchschnittlichen
    Beschäftigungsausmaß (`stunden` von `voll`) des bisherigen Dienstverhältnisses. Ob sie gewährt wird, ist nicht Teil der Funktion.
    @key p22/abs1/satz2 -/
def jubilaeumsBetrag (prozent monatsentgelt stunden voll : Nat) : Nat := rundeKaufm (monatsentgelt * stunden * prozent) (voll * 100)

/-- Befund: Die Zuwendung einer Teilbeschäftigten ist nie höher als die Vollbeschäftigter mit derselben Einstufung. -/
theorem vbg_jubilaeum_teilzeit_nie_mehr_als_voll (p m s v : Nat) (h : s ≤ v) :
    jubilaeumsBetrag p m s v ≤ jubilaeumsBetrag p m v v := by
  unfold jubilaeumsBetrag rundeKaufm
  have h1 : m * s * p ≤ m * v * p := Nat.mul_le_mul_right p (Nat.mul_le_mul_left m h)
  exact Nat.div_le_div_right (by omega)

example : jubilaeumsBetrag 200 300000 40 40 = 600000 ∧ jubilaeumsBetrag 200 300000 30 40 = 450000 ∧ jubilaeumsBetrag 400 300000 20 40 = 600000 := by
  decide

/-- § 22 Abs 1 Satz 3 VBG: Dem Ruhestand im Sinne des § 20c GehG steht das Enden des Dienstverhältnisses gleich, wenn zu diesem Zeitpunkt die
    Pensionsvoraussetzungen nach § 253 mit § 617 Abs 11 ASVG erfüllt sind. @key p22/abs1/satz3 -/
def endenGleichRuhestand (endet : Bool) (pensionsvoraussetzungen : Wertung) : Wertung := (Wertung.ofBool endet).und pensionsvoraussetzungen

example : endenGleichRuhestand true .ja = .ja ∧ endenGleichRuhestand true .nein = .nein ∧ endenGleichRuhestand true .offen = .offen ∧
    endenGleichRuhestand false .ja = .nein := by decide

/-- § 20c Abs 3 GehG, sinngemäß: Das 40-Jahre-Ausmaß schon ab 35 Jahren, bei Tod oder Enden nach § 22 Abs 1 Satz 3 mit Ablauf des 65. Lebensjahres
    oder später; „kann“. @key p22/abs1/satz1 -/
def vorzeitigeVierhundertProzent (dienstjahre : Nat) (tod : Bool) (endenNach65 : Bool) (pension : Wertung) : Wertung :=
  if dienstjahre < 35 then .nein else if tod then .ja else endenGleichRuhestand endenNach65 pension

example : vorzeitigeVierhundertProzent 34 true false .ja = .nein ∧ vorzeitigeVierhundertProzent 35 true false .nein = .ja ∧
    vorzeitigeVierhundertProzent 36 false true .ja = .ja ∧ vorzeitigeVierhundertProzent 36 false true .nein = .nein ∧
    vorzeitigeVierhundertProzent 36 false true .offen = .offen ∧ vorzeitigeVierhundertProzent 36 false false .ja = .nein := by decide

/-! ## Pflegedienstzulage, Ärztevergütung (§ 22 Abs 4 und 6) -/

/-- Stufe der Pflegedienstzulage. -/
inductive Pflegestufe where
  | niedrigere
  | hoehere
  deriving DecidableEq, Repr

/-- § 22 Abs 4 Satz 1 VBG: Für Vertragsbedienstete des Krankenpflegefachdienstes und Hebammen: bis Entlohnungsstufe 10 die niedrigere, ab Stufe 11 die höhere
    Pflegedienstzulage. Der Anspruch selbst richtet sich sinngemäß nach den Bestimmungen für Beamte (Eingabe). @key p22/abs4/satz1 -/
def pflegedienstzulagenStufe (anspruch : Bool) (entlohnungsstufe : Nat) : Option Pflegestufe :=
  if !anspruch then none else if entlohnungsstufe ≤ 10 then some .niedrigere else some .hoehere

example : pflegedienstzulagenStufe true 10 = some .niedrigere ∧ pflegedienstzulagenStufe true 11 = some .hoehere ∧ pflegedienstzulagenStufe false 5 = none := by
  decide

/-- § 22 Abs 6 VBG mit § 40c Abs 1 und 4 GehG: Vergütung für ärztliche oder zahnärztliche Aufgaben im Rahmen einer öffentlichen Krankenanstalt für
    entsprechend verwendete Vertragsbedienstete der Entlohnungsgruppe a: 557,7 Euro, bei ausschöpfender KA-AZG-Vereinbarung 761,3 Euro, bei
    Teilbeschäftigung anteilig (`stunden` von `voll`). @key p22/abs6/satz1 @key p22/abs6/z1 @key p22/abs6/z2 @key p22/abs6/s1 -/
def aerztlicheVerguetung (gruppeA entsprechendVerwendet kaAzgAusgeschoepft dienstverhaeltnisBesteht : Bool) (stunden voll : Nat) : Nat :=
  if !gruppeA || !entsprechendVerwendet || !dienstverhaeltnisBesteht then 0
  else rundeKaufm ((if kaAzgAusgeschoepft then 76130 else 55770) * stunden) voll

example : aerztlicheVerguetung true true false true 40 40 = 55770 ∧ aerztlicheVerguetung true true true true 40 40 = 76130 ∧
    aerztlicheVerguetung true true false true 20 40 = 27885 ∧ aerztlicheVerguetung false true false true 40 40 = 0 ∧
    aerztlicheVerguetung true false false true 40 40 = 0 ∧ aerztlicheVerguetung true true false false 40 40 = 0 := by decide

/-! ## Auslandsverwendung (§ 22a) -/

/-- § 22a VBG mit § 21g Abs 1 GehG: Ob für einen Zeitraum ein Anspruch auf Auslandszulagen möglich ist: nur bei Versetzung ins Ausland und für
    Zeiten mit Monatsentgelt oder mit laufenden Barleistungen der Sozialversicherung während eines Beschäftigungsverbots nach § 3 Abs 1 bis 3 oder
    § 5 Abs 1 MSchG. @key p22a/t1/satz1 @key p22a/t1/satz2 -/
def auslandszulagenZeitraum (versetztInsAusland monatsentgelt barleistungBeschaeftigungsverbot : Bool) : Bool :=
  versetztInsAusland && (monatsentgelt || barleistungBeschaeftigungsverbot)

example : auslandszulagenZeitraum true true false = true ∧ auslandszulagenZeitraum true false true = true ∧
    auslandszulagenZeitraum true false false = false ∧ auslandszulagenZeitraum false true true = false := by decide

/-! ## Leistungsprämie (§ 22b mit § 112j GehG) -/

/-- § 112j Abs 1 GehG, sinngemäß: Kann eine Leistungsprämie gewährt werden? Sie hängt an der Flexibilisierungsklausel der §§ 17a und 17b des
    Bundeshaushaltsgesetzes 1986, das außer Kraft ist: offen, sobald der haushaltsrechtliche Erfolg sonst feststeht. Die gelesene Fassung des § 112j gilt ab dem
    1. Jänner 2004; für Tage davor offen. @key p22b/t1/satz1 -/
def leistungspraemieMoeglich (haushaltsErfolgBeigetragen : Bool) (tag : Datum) : Wertung :=
  if tag.lt ⟨2004, 1, 1⟩ then .offen
  else if !haushaltsErfolgBeigetragen then .nein
  else if tag.le ⟨2012, 12, 31⟩ then .ja else .offen

/-- Befund: Seit 2013 ist offen, ob eine Leistungsprämie nach § 22b gewährt werden kann. -/
theorem vbg_leistungspraemie_nach_haushaltsrecht_offen :
    leistungspraemieMoeglich true ⟨2012, 12, 31⟩ = .ja ∧ leistungspraemieMoeglich true ⟨2013, 1, 1⟩ = .offen ∧
    leistungspraemieMoeglich false ⟨2027, 1, 1⟩ = .nein := by decide

example : leistungspraemieMoeglich true ⟨2003, 12, 31⟩ = .offen ∧ leistungspraemieMoeglich true ⟨2004, 1, 1⟩ = .ja := by decide

/-- § 112j Abs 2 und 3 GehG, sinngemäß: Untergrenze der Prämie je Kalenderjahr: ein halbes Monatsentgelt, samt Gegenwert nichtmonetärer Belohnungen;
    darunter nur, soweit nicht das ganze Jahr der Einheit angehört wurde (`monate` von 12, **Lesart** nach Monaten). -/
def untergrenze (monatsentgelt monate : Nat) : Nat := rundeKaufm (monatsentgelt * monate) 24

example : untergrenze 300000 12 = 150000 ∧ untergrenze 300000 6 = 75000 ∧ untergrenze 300000 0 = 0 := by decide

/-- § 22b Satz 2 VBG: Der Bezug einer Leistungsprämie nach § 112j Abs 2 GehG schließt für das Kalenderjahr die Leistungsprämie nach § 76 aus.
    @key p22b/t1/satz2 -/
def praemie76Moeglich (jahreMitPraemie112j : List Nat) (jahr : Nat) : Bool := !jahreMitPraemie112j.contains jahr

/-- Beispiele (beide Ausgänge): Die Prämie 2027 schließt nur 2027 aus. -/
example : praemie76Moeglich [2027] 2027 = false ∧ praemie76Moeglich [2027] 2028 = true ∧ praemie76Moeglich [] 2027 = true := by decide

end AustrianLawLean.VBG.Nebengebuehren
