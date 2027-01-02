import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BWG.Geltungsausnahme

/-!
# Besondere Bewilligungen der FMA und interne Ansätze (§§ 21 bis 21b BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 21 (`NOR40281350`), § 21a (`NOR40281351`), § 21b (`NOR40281352`), § 103x (`NOR40234609`).

Zitate:
* **§ 21 Abs 1 Z 2:** „für jedes Erreichen, Überschreiten bzw. Unterschreiten der Grenzen von 10 vH (qualifizierte Beteiligung),
  20 vH, 33 vH und 50 vH der Stimmrechte oder des Kapitals eines Kreditinstitutes oder CRR-Kreditinstitutes mit Sitz in einem
  Drittland;“
* **§ 21a Abs 4:** „Bei Nichterfüllung der Anforderungen an die Verwendung interner Ansätze, deren Auswirkungen erheblich sind,
  hat das Kreditinstitut der FMA einen Plan vorzulegen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Kundmachung gelesen: BGBl. I Nr. 93/2026, Art. 1 Z 47
bis 50 und § 107 Abs 123.

**Zeitliche Geltung:** seit 30. Oktober 2026 (BGBl. I Nr. 93/2026): Z 1, 6 und 7 des § 21 Abs 1 sind aufgehoben, Z 4 seit BGBl. I
Nr. 124/2005. Auf Verfahren, bei denen der Antrag nach Z 1, 6 oder 7 in der früheren Fassung gestellt wurde, ist § 21 in der
früheren Fassung weiter anzuwenden und die §§ 20c bis 20p sind nicht anzuwenden.
§ 103x (Übergang zu BGBl. I Nr. 112/2018): Wer vor dessen Inkrafttreten die Anzeige nach § 21 Abs 5 in der Fassung BGBl. I
Nr. 131/2004 erstattet hat, darf Versicherungen auch ohne besondere Bewilligung nach Z 8 vermitteln.

## Rechtsprechung

VwGH 96/16/0100 (22.5.1996), zu § 21 Abs 1 Z 2 in der Fassung BGBl. Nr. 532/1993: »Ein ohne die nach § 21 Abs 1 Z 2 BWG 1993
erforderliche Bewilligung des BMF getätigtes Geschäft ist nicht nichtig, sondern aufschiebend bedingt wirksam.« Die Fassung und die
zuständige Behörde haben sich geändert; zivilrechtliche Wirkungen sind nicht modelliert.

## Spannungen

### § 21 Abs 1a, 2 und 3 nennen aufgehobene Ziffern

**Art:** Wortlaut

**Wortlaut:** Nach Abs 1a hört die FMA vor Bewilligungen „gemäß Abs. 1 Z 1, 6 und 7“ die Nationalbank an, Abs 2 knüpft an eine
Bewilligung „gemäß Abs. 1 Z 6“ an und Abs 3 an „Bewilligungen gemäß Abs. 1 Z 1, 6 und 7“. Diese Ziffern hat BGBl. I Nr. 93/2026
(Art. 1 Z 47) aufgehoben; Abs 1a, 2 und 3 hat es nicht geändert.

**Rechtsprechung:** keine übernommen.

**Modell:** Für neue Vorgänge ist nach den Ziffern nichts zu bewilligen; nur Anträge nach dem alten Recht laufen weiter.

### § 21b Abs 3 nennt den aufgehobenen Abs 2

**Art:** Wortlaut

**Wortlaut:** § 21b Abs 3 spricht von den „in Abs. 1 und 2 angeführten Bestimmungen“; Abs 2 ist durch BGBl. I Nr. 93/2026 (Art. 1
Z 50) entfallen.

**Rechtsprechung:** keine übernommen.

**Modell:** Die Bestimmung ist reine Verordnungsermächtigung und nicht modelliert.

### Auf wen sich „mit Sitz in einem Drittland“ in Z 2 bezieht

**Art:** Wortlaut

**Wortlaut:** Z 2 nennt die Grenzen „eines Kreditinstitutes oder CRR-Kreditinstitutes mit Sitz in einem Drittland“ mit den Stufen
10, 20, 33 und 50 vH; für Beteiligungen an österreichischen Kreditinstituten verlangt § 20 Abs 1 eine Anzeige mit den Stufen
20, 30 und 50 vH. Ob der Zusatz auch das erstgenannte „Kreditinstitut“ erfasst, sagt der Satz nicht.

**Rechtsprechung:** keine übernommen.

**Modell:** Bei Instituten mit Sitz in einem Drittland gilt Z 2; bei österreichischen ist das Ergebnis `offen`.

## Befunde

Eine Bank darf Versicherungen erst vermitteln, wenn ihr die FMA die Erweiterung des Geschäftsgegenstands bewilligt hat.

**Annahmen:** Anteile in Hundertstel Prozent. Die Nichtigkeit oder sonstige Rechtsfolge eines Handelns ohne Bewilligung nennt § 21
nicht und wird nicht modelliert.

## Nicht modelliert

* @nicht-modelliert p21/abs1a: Anhörung der Nationalbank bei den aufgehobenen Ziffern; nur noch in alten Verfahren.
* @nicht-modelliert p21/abs2/satz1: sinngemäße Anwendung der §§ 4 bis 6 auf das Bewilligungsverfahren; welche Vorschrift auf welchen Anlass sinngemäß passt, ist nicht am Text ablesbar (die Konzessionsvoraussetzungen rechnet `BWG/Voraussetzungen`).
* @nicht-modelliert p21/abs2/satz2: Sektorverbund bei Spaltung zur Neugründung; die Anordnung hängt an der aufgehobenen Z 6.
* @nicht-modelliert p21/abs4/z3: Eintragung der Banken im GISA durch die FMA.
* @nicht-modelliert p21a/abs4/satz4: bei wesentlichen Mängeln Kapitalzuschläge, Widerruf oder Begrenzung im Ermessen der FMA.
* @nicht-modelliert p21/abs5/satz1, p21/abs5/satz2: Vor-Ort-Prüfungen und Kostenzuordnung der FMA.
* @nicht-modelliert p21/abs6: Übergang für Dienstnehmer, die vor BGBl. I Nr. 112/2018 mitgewirkt haben (Verweis auf die GewO).
* @nicht-modelliert p21/abs7: Anwendung der Verordnung (EU) Nr. 1031/2010 durch die FMA.
* @nicht-modelliert p21a/abs1/satz1, p21a/abs1/z1, p21a/abs1/z2, p21a/abs1/s1/satz1, p21a/abs1/s1/satz2, p21a/abs1/s1/satz3, p21a/abs2, p21a/abs3/satz1, p21a/abs3/satz2, p21a/abs5: Verordnungs- und Prüfpflichten der FMA.
* @nicht-modelliert p21b/abs1/satz1, p21b/abs1/satz2, p21b/abs3: Verordnungsermächtigungen der FMA.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 21a BWG: wann die FMA bewilligen muss, Regeln der Versicherungsvermittlung, Plan bei mangelhaften internen Ansätzen | `bwg_bewilligung_noetig`, `bwg_versicherungsvermittlung`, `bwg_grenzen_genau`

namespace AustrianLawLean.BWG.Bewilligungen

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Geltungsausnahme

/-- Der Anlass. -/
inductive Anlass where
  /-- Alte Z 1, 6 oder 7 (Verschmelzung, Spaltung und verwandte Vorgänge nach früherem Recht). -/
  | alteZiffer1oder6oder7
  /-- Z 2: Anteile an einem Kreditinstitut oder CRR-Kreditinstitut mit Sitz in einem Drittland. -/
  | beteiligungDrittland (vorher nachher : Nat)
  /-- Z 2: Anteile an einem österreichischen Kreditinstitut. -/
  | beteiligungInland (vorher nachher : Nat)
  /-- Z 3: Änderung der Rechtsform eines Kreditinstituts. -/
  | rechtsformaenderung
  /-- Z 5: Zweigstelle in einem Drittland. -/
  | zweigstelleDrittland
  /-- Z 8: Erweiterung um Versicherungsvermittlung. `altAnzeigeErstattet`: Das Kreditinstitut hat die Anzeige nach dem früheren
      § 21 Abs 5 vor dem Inkrafttreten von BGBl. I Nr. 112/2018 erstattet (§ 103x). -/
  | versicherungsvermittlung (altAnzeigeErstattet : Bool)
  /-- Z 9: Erweiterung um Gebote in Auktionen von Emissionszertifikaten für Kunden, `inOesterreichZugelassen`. -/
  | emissionsauktionen (inOesterreichZugelassenesCrrInstitut : Bool)
  deriving DecidableEq, Repr

/-- Berührt die Änderung eine der Grenzen 10, 20, 33 oder 50 vH (Erreichen, Überschreiten, Unterschreiten)?
    * @key p21/abs1/z2 -/
def grenzeBeruehrt (vorher nachher : Nat) : Bool :=
  [1000, 2000, 3300, 5000].any (fun t =>
    decide (vorher < t ∧ t ≤ nachher) || decide (vorher ≤ t ∧ t < nachher) || decide (t ≤ vorher ∧ nachher < t))

/-- Das Ergebnis. -/
inductive Erfordernis where
  /-- Bewilligung nötig. -/
  | noetig
  /-- Keine Bewilligung nach § 21 Abs 1. -/
  | nichtNoetig
  /-- Das frühere Recht gilt weiter. -/
  | altesRecht
  /-- Nicht zu entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Braucht der Vorgang eine besondere Bewilligung? `antrag`: Tag, an dem der Antrag nach den alten Ziffern 1, 6 oder
    7 gestellt wurde, sonst `none`. * @key p21/abs1/satz1
    * @key p21/abs1/z2
    * @key p21/abs1/z3
    * @key p21/abs1/z5
    * @key p21/abs1/z8
    * @key p103x/t1
    * @key p21/abs1/z9 -/
def bewilligungRoh (a : Anlass) (antrag : Option Datum) : Erfordernis :=
  match a with
  | .alteZiffer1oder6oder7 =>
    if antrag.any (fun d => Datum.lt d ⟨2026, 10, 30⟩) then .altesRecht else .nichtNoetig
  | .beteiligungDrittland v n => if grenzeBeruehrt v n then .noetig else .nichtNoetig
  | .beteiligungInland v n => if grenzeBeruehrt v n then .offen else .nichtNoetig
  | .rechtsformaenderung => .noetig
  | .zweigstelleDrittland => .noetig
  | .versicherungsvermittlung alt => if alt then .nichtNoetig else .noetig
  | .emissionsauktionen zugelassen => if zugelassen then .noetig else .nichtNoetig

/-- Dasselbe unter Berücksichtigung des § 3: Beim Förder-Kreditinstitut ist § 21 nicht anwendbar, beim Investmentgeschäft
    entscheidet das InvFG 2011. Das frühere Recht bleibt unberührt. * @key p21/abs1/satz1 -/
def bewilligung (s : Sonderstellung) (a : Anlass) (antrag : Option Datum) : Erfordernis :=
  match bewilligungRoh a antrag with
  | .nichtNoetig => .nichtNoetig
  | .altesRecht => .altesRecht
  | r => match s with
    | .keine => r
    | .foerderKreditinstitut => .nichtNoetig
    | .investmentgeschaeft => .offen

/-- § 21 Abs 3: Darf eine Bewilligung nach den alten Ziffern in das Firmenbuch? Nur mit rechtskräftigem Bescheid in Urschrift oder
    beglaubigter Abschrift. * @key p21/abs3/satz1 -/
def firmenbuchEintragbarAlt (rechtskraeftig urschriftOderBeglaubigt : Bool) : Bool := rechtskraeftig && urschriftOderBeglaubigt

/-- § 21 Abs 3 Satz 2: Muss das Gericht die Verfügungen auch der FMA und der Nationalbank zustellen? * @key p21/abs3/satz2 -/
def zustellungAnBehoerden (verfuegungUeberSolcheEintragung : Bool) : Bool × Bool :=
  (verfuegungUeberSolcheEintragung, verfuegungUeberSolcheEintragung)

/-- Regeln der GewO 1994 bei der Versicherungsvermittlung durch Banken (Abs 4). -/
inductive GewoRegel where
  /-- Pflichtversicherung und Garantie (§ 137c GewO). -/
  | versicherungspflicht137c
  /-- Haftung mit Eigenmitteln statt Versicherung. -/
  | haftungMitEigenmitteln
  /-- § 137b GewO für Geschäftsleiter. -/
  | paragraph137bGeschaeftsleiter
  /-- § 376 Z 18 Abs 11 GewO. -/
  | paragraph376Z18Abs11
  /-- Ausübungsbestimmungen §§ 137 bis 138 und die Standesregeln. -/
  | ausuebungsbestimmungen
  /-- Verstöße als Verwaltungsübertretung nach der GewO. -/
  | verwaltungsuebertretungNachGewo
  deriving DecidableEq, Repr

/-- § 21 Abs 4: Gilt die Regel für ein Kreditinstitut mit Bewilligung nach Z 8? * @key p21/abs4/satz1
    * @key p21/abs4/z1
    * @key p21/abs4/z2
    * @key p21/abs4/z4
    * @key p21/abs4/s1 -/
def gewoRegelGilt : GewoRegel → Bool
  | .versicherungspflicht137c => false
  | .haftungMitEigenmitteln => true
  | .paragraph137bGeschaeftsleiter => false
  | .paragraph376Z18Abs11 => false
  | .ausuebungsbestimmungen => true
  | .verwaltungsuebertretungNachGewo => false

/-- § 21a Abs 4 Satz 1: Muss das Kreditinstitut einen Plan vorlegen? Anforderungen nicht erfüllt mit erheblichen Auswirkungen.
    * @key p21a/abs4/satz1 -/
def planPflicht (s : Sonderstellung) (nichtErfuellt : Bool) (erheblich : Wertung) : Wertung :=
  unter s ((Wertung.ofBool nichtErfuellt).und erheblich)

/-- § 21a Abs 4 Satz 2: Muss die FMA eine Nachbesserung verlangen? Fristen unangemessen oder Maßnahmen ungeeignet.
    * @key p21a/abs4/satz2 -/
def nachbesserungVerlangen (fristenUnangemessen massnahmenUngeeignet : Wertung) : Wertung :=
  fristenUnangemessen.oder massnahmenUngeeignet

/-- § 21a Abs 4 Satz 3: Muss die FMA die Bewilligung widerrufen? Nur wenn der Zustand nicht in angemessener Frist hergestellt
    werden kann und der Widerruf angemessen und wirksam ist. * @key p21a/abs4/satz3 -/
def widerrufPflicht (wiederherstellungMoeglich : Bool) (widerrufAngemessenUndWirksam : Wertung) : Wertung :=
  (Wertung.ofBool (!wiederherstellungMoeglich)).und widerrufAngemessenUndWirksam

/-- **Bewilligungen:** Drittlandsbank mit Stufen 10, 20, 33, 50 vH (nicht 30), beim österreichischen Institut offen; alte Ziffern
    nur für vor dem 30. Oktober 2026 gestellte Anträge. -/
theorem bwg_bewilligung_noetig :
    bewilligung .keine (.beteiligungDrittland 900 1000) none = .noetig ∧ bewilligung .keine (.beteiligungDrittland 2900 3200) none = .nichtNoetig ∧
    bewilligung .keine (.beteiligungDrittland 3200 3300) none = .noetig ∧ bewilligung .keine (.beteiligungDrittland 3300 3400) none = .noetig ∧
    bewilligung .keine (.beteiligungDrittland 5000 4999) none = .noetig ∧ bewilligung .keine (.beteiligungDrittland 2000 1999) none = .noetig ∧
    bewilligung .keine (.beteiligungDrittland 1000 1500) none = .noetig ∧ bewilligung .keine (.beteiligungDrittland 1100 1900) none = .nichtNoetig ∧
    bewilligung .keine (.beteiligungInland 900 1000) none = .offen ∧ bewilligung .keine (.beteiligungInland 1100 1900) none = .nichtNoetig ∧
    bewilligung .keine .alteZiffer1oder6oder7 (some ⟨2026, 10, 29⟩) = .altesRecht ∧
    bewilligung .keine .alteZiffer1oder6oder7 (some ⟨2026, 10, 30⟩) = .nichtNoetig ∧
    bewilligung .keine .alteZiffer1oder6oder7 none = .nichtNoetig ∧ bewilligung .keine .rechtsformaenderung none = .noetig ∧
    bewilligung .keine .zweigstelleDrittland none = .noetig ∧ bewilligung .keine (.versicherungsvermittlung false) none = .noetig ∧
    bewilligung .keine (.versicherungsvermittlung true) none = .nichtNoetig ∧
    bewilligung .keine (.emissionsauktionen true) none = .noetig ∧ bewilligung .keine (.emissionsauktionen false) none = .nichtNoetig ∧
    bewilligung .foerderKreditinstitut .rechtsformaenderung none = .nichtNoetig ∧
    bewilligung .investmentgeschaeft .rechtsformaenderung none = .offen ∧
    bewilligung .investmentgeschaeft .alteZiffer1oder6oder7 (some ⟨2026, 10, 1⟩) = .altesRecht ∧
    bewilligung .investmentgeschaeft (.beteiligungDrittland 1100 1900) none = .nichtNoetig ∧
    firmenbuchEintragbarAlt true true = true ∧ firmenbuchEintragbarAlt true false = false ∧
    firmenbuchEintragbarAlt false true = false ∧ zustellungAnBehoerden true = (true, true) ∧
    zustellungAnBehoerden false = (false, false) := by
  decide +kernel

/-- **Versicherungsvermittlung und interne Ansätze:** ohne Pflichtversicherung, Haftung mit Eigenmitteln, Standesregeln; Plan nur
    bei erheblichen Mängeln, Widerruf nur, wenn nicht wiederherstellbar. -/
theorem bwg_versicherungsvermittlung :
    gewoRegelGilt .versicherungspflicht137c = false ∧ gewoRegelGilt .haftungMitEigenmitteln = true ∧
    gewoRegelGilt .paragraph137bGeschaeftsleiter = false ∧ gewoRegelGilt .paragraph376Z18Abs11 = false ∧
    gewoRegelGilt .ausuebungsbestimmungen = true ∧ gewoRegelGilt .verwaltungsuebertretungNachGewo = false ∧
    planPflicht .keine true .ja = .ja ∧ planPflicht .keine true .nein = .nein ∧ planPflicht .keine false .ja = .nein ∧
    planPflicht .keine true .offen = .offen ∧ planPflicht .foerderKreditinstitut true .ja = .nein ∧
    nachbesserungVerlangen .nein .nein = .nein ∧ nachbesserungVerlangen .ja .nein = .ja ∧ nachbesserungVerlangen .nein .ja = .ja ∧
    widerrufPflicht false .ja = .ja ∧ widerrufPflicht true .ja = .nein ∧ widerrufPflicht false .nein = .nein ∧
    widerrufPflicht false .offen = .offen := by
  decide

/-- **Grenzen genau:** Wer genau auf einer Grenze bleibt, berührt sie nicht; bei österreichischen Instituten ist auch das
    Überschreiten von 10 vH aus offen. -/
theorem bwg_grenzen_genau :
    grenzeBeruehrt 1000 1000 = false ∧ grenzeBeruehrt 2000 2000 = false ∧ grenzeBeruehrt 3300 3300 = false ∧
    grenzeBeruehrt 5000 5000 = false ∧ bewilligung .keine (.beteiligungInland 1000 1500) none = .offen := by
  decide +kernel

end AustrianLawLean.BWG.Bewilligungen
