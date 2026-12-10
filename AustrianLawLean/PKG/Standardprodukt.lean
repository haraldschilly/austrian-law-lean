import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.PKG.Abfindung
import AustrianLawLean.PKG.Ertrag

/-!
# Pensionskasse: Standardprodukt zur Übertragung von Vorsorgeansprüchen, ab 1. 1. 2028 (§§ 12b, 19c PKG, § 17 Abs 4 BMSVG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. **Nur in der bereits kundgemachten Fassung ab 1. Jänner 2028** (BGBl. I Nr. 88/2026;
Inkrafttreten § 51 Abs 47 PKG, `NOR40280844`): Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares Bundesgesetz) § 12b
(`NOR40280845`) und § 19c (`NOR40280846`) und Betriebliches Mitarbeiter- und Selbständigenvorsorgegesetz (BMSVG) § 17 Abs 4 in der Fassung ab
1. Jänner 2028 (`NOR40280896`; die geltende Fassung `NOR40168637` gilt bis 31. Dezember 2027 und kennt diesen Absatz nicht, mit `--datum` 31. 12. 2027
und 1. 1. 2028 geprüft); der Inkrafttretenssatz steht in § 73 Abs 43 BMSVG (`NOR40280923`, ab 17. Oktober 2026). Vor dem 1. 1. 2028 gibt es § 12b und § 19c nicht; das Modell sagt für frühere Stichtage `nochNichtInKraft`.

Zitate:
* **§ 12b Abs 1 PKG (ab 1. 1. 2028):** „Eine überbetriebliche Pensionskasse hat, sofern nicht Abs. 4 angewendet wird, ein Standardprodukt zu führen, das zur Übertragung von Vorsorgeansprüchen geeignet ist (SpÜV); es sind folgende Bedingungen zu erfüllen: 1. es wird keine Invaliditätsversorgung gewährt (Alters- und Hinterbliebenenversorgung) und 2. die Hinterbliebenenversorgung erfolgt anhand eines kollektiven Ansatzes (pauschalierter Satz in Höhe von 40 vH für Ehegatten und eingetragene Partner sowie von diesem Anteil ausgehend 40 vH für Halbwaisen und 60 vH für Vollwaisen; insgesamt maximal 100 vH der Pensionsleistung oder fiktiven Pensionsleistung) und 3. als Rechnungsgrundlagen sind jeweils die gültigen höchstzulässigen Rechnungsparameter der Pensionskassen-Rechnungsparameterverordnung zu wählen und 4. etwaig auftretende Selektionseffekte sind in Abstimmung mit dem Aktuar sowie dem Prüfaktuar durch etwaige Abschläge zu mindern und 5. die Sterbetafel ist möglichst repräsentativ zu wählen (Unisex, Mischbestand Arbeiter und Angestellte) und 6. die Schwankungsrückstellung ist individuell zu führen und bei Übertragung mit 5 vH zu dotieren, der Sollwert liegt bei 10 vH und 7. die Verwaltungskosten für die Pensionskasse betragen höchstens die von der FMA gemäß Abs. 3 festgelegten Werte und 8. die Mindestertragsgarantie (§ 2) sowie Eigenbeiträge sind ausgeschlossen.“
* **§ 12b Abs 4 PKG (ab 1. 1. 2028):** „Sofern eine Pensionskasse kein SpÜV anbietet, hat sie mit einer überbetrieblichen Pensionskasse einen Kooperationsvertrag abzuschließen, damit für jene, die eine Übertragung von Vorsorgeansprüchen vornehmen möchten, der Übertragungsbetrag gemäß § 17 Abs. 4 BMSVG oder gemäß § 95 Abs. 5 des Landarbeitsgesetz 2021 – LAG, BGBl. I Nr. 78/2021, in ein SpÜV der überbetrieblichen Pensionskasse übertragen werden kann.“
* **§ 19c Abs 1 PKG (ab 1. 1. 2028):** „Die Pensionskasse hat vor einer Übertragung von Vorsorgeansprüchen umfassend und allgemein verständlich über die Funktionsweise des Pensionskassengeschäfts im Allgemeinen und die Eigenschaften des Standardprodukts im Besonderen zu informieren (dabei ist auch auf die Unterschiede zum betrieblichen Vorsorgekassengeschäft einzugehen sowie auf den Umstand, dass nach Übertragung kein Anspruch auf Abfertigung mehr besteht, die Kapitalgarantie entfällt und für Anwartschaften über der Abfindungsgrenze eine verpflichtende Verrentung zum Pensionsantritt vorgesehen ist) und dem Interessenten Informationen auf einem standardisierten Informationsblatt zukommen zu lassen. Im Rahmen der allgemeinen vorvertraglichen Informationspflicht hat die Pensionskasse weiters geeignete individualisierte Informationen (§ 19) zur Verfügung zu stellen; insbesondere jene nach § 19 Abs. 3 Z 8 (Prognose über die voraussichtliche Höhe der Versorgungsleistungen).“
* **§ 17 Abs 4 BMSVG (ab 1. 1. 2028):** „Der Anwartschaftsberechtigte hat bei Beendigung des Arbeitsverhältnisses, ausgenommen in den in § 14 Abs. 2 genannten Fällen, einen Rechtsanspruch auf die kostenfreie Übertragung seiner Abfertigungsanwartschaft zur Gänze oder teilweise in ein Standardprodukt zur Übertragung von Vorsorgeansprüchen (§ 12b PKG) einer Pensionskasse; vor der Übertragung sind alle Pflichten gemäß § 19c PKG zu erfüllen. Eine Übertragung durch den Anwartschaftsberechtigten ist freiwillig.“

* **§ 73 Abs 43 BMSVG (`NOR40280923`):** „§ 17 Abs. 1 Z 4 lit. a und Abs. 4 […] in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2026 treten mit 1. Jänner 2028 in Kraft“. Eine Übergangsbestimmung zu § 17 Abs 4 BMSVG steht dort nicht (auch in § 47 BMSVG nicht gefunden; § 47 Abs 7 betrifft die Zulassung der BV-Kassen).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §12b" --gericht Justiz`: 0 Treffer (die Bestimmung ist noch nicht in Kraft); VwGH nicht abgefragt. Das Modell setzt nur den Wortlaut um.

## Befunde

* **Erst ab 2028 (`vor_2028_nicht_in_kraft`, `pflicht_ab_2028`):** Vor dem 1. Jänner 2028 gibt es das Standardprodukt nicht. Ab da muss jede Pensionskasse entweder ein Standardprodukt führen oder mit einer überbetrieblichen Pensionskasse einen Kooperationsvertrag schließen.
* **Rechtsanspruch auf die Übertragung nach dem BMSVG (`anspruch_uebertragung_stichtag`):** Der Anspruch auf kostenfreie Übertragung der Abfertigungsanwartschaft nach § 17 Abs 4 BMSVG besteht nach dem Modell für Beendigungen des Arbeitsverhältnisses ab dem 1. Jänner 2028 und nur außerhalb der Fälle des § 14 Abs 2 BMSVG; die Übertragung ist freiwillig. **Lesart:** § 73 Abs 43 BMSVG nennt nur den 1. Jänner 2028 als Inkrafttreten und keine Übergangsregel; „bei Beendigung des Arbeitsverhältnisses“ liest das Modell als den Tag der Beendigung. Ob ein Anspruch auch bei einer Beendigung vor 2028 besteht, deren Verfügungsfrist (§ 17 Abs 2 BMSVG: sechs Monate) in das Jahr 2028 reicht, ist offen (**Issue-Kandidat**, keine Rechtsprechung, die Bestimmung ist noch nicht in Kraft).
* **Bedingungen des Standardprodukts (`standard_vollstaendig`, `abweichungen_beispiele`):** Das Modell prüft die Bedingungen mit Zahlen oder Ja-Nein-Antworten (Z 1, 2, 6, 8) und nennt jede verletzte Bedingung; Z 3 bis 5 und 7 sind nicht modelliert. Der Sollwert von 10 vH liegt an der unteren Grenze des Rahmens von § 24 Abs 4 (`sollwert_spuev_zulaessig`).
* **Verrentung über der Abfindungsgrenze (`verrentung_ueber_grenze`):** Eine Anwartschaft über der Abfindungsgrenze (ab 2028 20 000 Euro, ohne Eigenbeiträge; `PKG.Abfindung`) darf nicht abgefunden werden, sie wird verrentet.
* **Informationspflicht (`information_vollstaendig`):** Vor der Übertragung muss die Pensionskasse vier Umstände nennen, ein standardisiertes Informationsblatt und die individualisierte Prognose zur Verfügung stellen; fehlt eines, nennt das Modell es.

**Annahmen und Lesarten:** § 12b Abs 1 verpflichtet dem Wortlaut nach die **überbetriebliche** Pensionskasse (§ 4) zum Standardprodukt, sofern nicht Abs 4 angewendet wird; Abs 4 verlangt von jeder Pensionskasse ohne Standardprodukt einen Kooperationsvertrag. `pflicht` unterscheidet nicht zwischen betrieblichen und überbetrieblichen Pensionskassen (Lesart: Wer kein Standardprodukt anbietet, braucht den Kooperationsvertrag). Der Wortlaut „von diesem Anteil ausgehend 40 vH für Halbwaisen und 60 vH für Vollwaisen“ (Z 2) lässt offen, welche Bezugsgröße die Waisenanteile haben; das Modell prüft nur den Satz von 40 vH für Ehegatten und eingetragene Partner und die Obergrenze von 100 vH (**Issue-Kandidat**, keine Rechtsprechung, noch nicht in Kraft). Dass der Stichtag der Pflicht der 1. 1. 2028 ist, folgt aus § 51 Abs 47. Ob die Pflicht schon am 1. 1. 2028 erfüllt sein muss (Übergangsfrist für den Aufbau), sagt der Wortlaut nicht (Lesart: Der Wortlaut nennt keine Frist).

## Nicht modelliert

* Z 3 bis 5 und 7 von § 12b Abs 1 (Rechnungsparameter der Pensionskassen-Rechnungsparameterverordnung, Abschläge bei Selektionseffekten, Sterbetafel, höchstzulässige Verwaltungskosten nach der Verordnung der FMA nach Abs 3), die Verordnung der FMA zu § 19c Abs 2 (Mindestinhalt des Informationsblatts) und die Höhe der Übertragung.
* Die Anwartschaft nach dem Landarbeitsgesetz 2021 (§ 95 Abs 5 LAG, siehe § 12b Abs 4), die Weiterverwendung der Waisenanteile und die Pflichten der BV-Kasse beim Übertragen (BMSVG), die bis 2027 schon geltende Überweisung der Abfertigung an eine Pensionskasse, bei der der Anwartschaftsberechtigte bereits Berechtigter ist (§ 17 Abs 1 Z 4 lit b BMSVG, bleibt unberührt), die Kostenfreiheit im Einzelnen und die Voraussetzung der Beendigung des Arbeitsverhältnisses (§ 14 BMSVG, siehe `BMSVG.Abfertigung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Standardprodukt

open Grundlagen

/-- Der Tag, ab dem § 12b und § 19c PKG und § 17 Abs 4 BMSVG in der Fassung BGBl. I Nr. 88/2026 gelten
    (§ 51 Abs 47 PKG): 1. Jänner 2028. -/
def inKraftAb : Datum := ⟨2028, 1, 1⟩

/-- Was § 12b für eine Pensionskasse an einem Stichtag verlangt. -/
inductive Pflicht where
  /-- Vor dem 1. Jänner 2028: § 12b gibt es nicht. -/
  | nochNichtInKraft
  /-- Die Pensionskasse bietet ein Standardprodukt an (Abs 1). -/
  | fuehrtStandardprodukt
  /-- Die Pensionskasse bietet keines an und braucht einen Kooperationsvertrag mit einer überbetrieblichen
      Pensionskasse (Abs 4). -/
  | kooperationsvertragNoetig
  deriving DecidableEq, Repr

/-- § 12b Abs 1 und 4: Ab 1. 1. 2028 führt die Pensionskasse ein Standardprodukt oder braucht einen
    Kooperationsvertrag. -/
def pflicht (stichtag : Datum) (bietetStandardprodukt : Bool) : Pflicht :=
  if Datum.lt stichtag inKraftAb then .nochNichtInKraft
  else if bietetStandardprodukt then .fuehrtStandardprodukt
  else .kooperationsvertragNoetig

/-- Grenze beidseitig: Am 31. Dezember 2027 noch nicht in Kraft, am 1. Jänner 2028 schon. -/
theorem vor_2028_nicht_in_kraft :
    pflicht ⟨2027, 12, 31⟩ false = .nochNichtInKraft ∧ pflicht ⟨2028, 1, 1⟩ false = .kooperationsvertragNoetig := by decide

/-- Alle Ausgänge: nicht in Kraft, Standardprodukt, Kooperationsvertrag. -/
theorem pflicht_ab_2028 :
    pflicht ⟨2027, 12, 31⟩ true = .nochNichtInKraft ∧ pflicht ⟨2028, 1, 1⟩ true = .fuehrtStandardprodukt ∧
    pflicht ⟨2030, 6, 1⟩ false = .kooperationsvertragNoetig := by decide

/-- § 17 Abs 4 BMSVG (ab 1. 1. 2028): Hat der Anwartschaftsberechtigte bei Beendigung des Arbeitsverhältnisses einen
    Rechtsanspruch auf kostenfreie Übertragung seiner Abfertigungsanwartschaft in ein Standardprodukt? Der Stichtag
    ist der der Beendigung, Ausnahmen: die Fälle des § 14 Abs 2 BMSVG (Parameter). -/
def anspruchUebertragung (beendigung : Datum) (ausnahmeNachParagraph14Abs2 : Bool) : Bool :=
  Datum.le inKraftAb beendigung && !ausnahmeNachParagraph14Abs2

/-- Grenze beidseitig: Beendigung am 31. Dezember 2027: kein Anspruch nach dem neuen Absatz, am 1. Jänner 2028: Anspruch,
    außer in den Fällen des § 14 Abs 2 BMSVG. -/
theorem anspruch_uebertragung_stichtag :
    anspruchUebertragung ⟨2027, 12, 31⟩ false = false ∧ anspruchUebertragung ⟨2028, 1, 1⟩ false = true ∧
    anspruchUebertragung ⟨2028, 1, 1⟩ true = false := by decide

/-! ## Bedingungen des Standardprodukts (§ 12b Abs 1) -/

/-- Die Eigenschaften eines Produkts, soweit § 12b Abs 1 Zahlen oder Ja-Nein-Antworten verlangt. -/
structure Produkt where
  /-- Gewährt das Produkt Invaliditätsversorgung? -/
  invaliditaetsversorgung : Bool
  /-- Pauschalierter Satz für Ehegatten und eingetragene Partner in vH der (fiktiven) Pensionsleistung. -/
  ehegattenSatzVH : Nat
  /-- Summe aller Hinterbliebenenleistungen in vH der (fiktiven) Pensionsleistung. -/
  hinterbliebeneGesamtVH : Nat
  /-- Wird die Schwankungsrückstellung individuell geführt? -/
  schwankungIndividuell : Bool
  /-- Dotierung der Schwankungsrückstellung bei Übertragung in vH. -/
  dotierungVH : Nat
  /-- Sollwert der Schwankungsrückstellung in vH. -/
  sollwertVH : Nat
  /-- Gibt es die Mindestertragsgarantie? -/
  mindestertragsgarantie : Bool
  /-- Gibt es Eigenbeiträge? -/
  eigenbeitraege : Bool
  deriving DecidableEq, Repr

/-- Eine Bedingung von § 12b Abs 1, die das Modell prüft. -/
inductive Bedingung where
  /-- Z 1: keine Invaliditätsversorgung. -/
  | keineInvaliditaetsversorgung
  /-- Z 2: Satz von 40 vH für Ehegatten und eingetragene Partner. -/
  | ehegattenSatz40
  /-- Z 2: insgesamt höchstens 100 vH. -/
  | hinterbliebeneHoechstens100
  /-- Z 6: Schwankungsrückstellung individuell. -/
  | schwankungIndividuell
  /-- Z 6: Dotierung bei Übertragung 5 vH. -/
  | dotierung5
  /-- Z 6: Sollwert 10 vH. -/
  | sollwert10
  /-- Z 8: keine Mindestertragsgarantie. -/
  | keineMindestertragsgarantie
  /-- Z 8: keine Eigenbeiträge. -/
  | keineEigenbeitraege
  deriving DecidableEq, Repr

/-- § 12b Abs 1 Z 1, 2, 6, 8: Welche der geprüften Bedingungen das Produkt verletzt. -/
def abweichungen (p : Produkt) : List Bedingung :=
  (if p.invaliditaetsversorgung then [Bedingung.keineInvaliditaetsversorgung] else []) ++
  (if p.ehegattenSatzVH ≠ 40 then [Bedingung.ehegattenSatz40] else []) ++
  (if 100 < p.hinterbliebeneGesamtVH then [Bedingung.hinterbliebeneHoechstens100] else []) ++
  (if !p.schwankungIndividuell then [Bedingung.schwankungIndividuell] else []) ++
  (if p.dotierungVH ≠ 5 then [Bedingung.dotierung5] else []) ++
  (if p.sollwertVH ≠ 10 then [Bedingung.sollwert10] else []) ++
  (if p.mindestertragsgarantie then [Bedingung.keineMindestertragsgarantie] else []) ++
  (if p.eigenbeitraege then [Bedingung.keineEigenbeitraege] else [])

/-- Erfüllt das Produkt die geprüften Bedingungen? (Z 3 bis 5 und 7 sind nicht modelliert.) -/
def erfuelltGeprueftes (p : Produkt) : Bool := (abweichungen p).isEmpty

/-- Ein Produkt, das alle geprüften Bedingungen erfüllt. -/
def standard : Produkt := ⟨false, 40, 100, true, 5, 10, false, false⟩

/-- Nicht leer: Das Standardprodukt erfüllt die geprüften Bedingungen. -/
theorem standard_vollstaendig : erfuelltGeprueftes standard = true := by decide

/-- Jede einzelne Abweichung wird genannt (Z 1, 2, 6, 8). -/
theorem abweichungen_beispiele :
    abweichungen { standard with invaliditaetsversorgung := true } = [Bedingung.keineInvaliditaetsversorgung] ∧
    abweichungen { standard with ehegattenSatzVH := 41 } = [Bedingung.ehegattenSatz40] ∧
    abweichungen { standard with hinterbliebeneGesamtVH := 101 } = [Bedingung.hinterbliebeneHoechstens100] ∧
    abweichungen { standard with schwankungIndividuell := false } = [Bedingung.schwankungIndividuell] ∧
    abweichungen { standard with dotierungVH := 6 } = [Bedingung.dotierung5] ∧
    abweichungen { standard with sollwertVH := 11 } = [Bedingung.sollwert10] ∧
    abweichungen { standard with mindestertragsgarantie := true } = [Bedingung.keineMindestertragsgarantie] ∧
    abweichungen { standard with eigenbeitraege := true } = [Bedingung.keineEigenbeitraege] := by decide

/-- Grenze beidseitig: Insgesamt 100 vH Hinterbliebenenleistungen sind zulässig, 101 nicht (der Satz für Ehegatten
    steht daneben auf genau 40 vH). -/
theorem hinterbliebene_grenze :
    erfuelltGeprueftes { standard with hinterbliebeneGesamtVH := 100 } = true ∧
    erfuelltGeprueftes { standard with hinterbliebeneGesamtVH := 101 } = false := by decide

/-- Der Sollwert von 10 vH (Z 6) ist für jedes Vermögen, das durch zehn teilbar ist, ein zulässiger Sollwert nach § 24
    Abs 4 (untere Grenze: 10 vH). Das Vermögen in Cent ist `10 · k`, der Sollwert `k`. -/
theorem sollwert_spuev_zulaessig (k : Nat) : Ertrag.sollwertZulaessig k (10 * k) = true := by
  unfold Ertrag.sollwertZulaessig
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiel zum Satz: Bei einem Vermögen von 1 000 000,00 Euro (100 000 000 Cent) ist der Sollwert 10 vH
    (10 000 000 Cent) zulässig; ein Cent weniger nicht. -/
theorem sollwert_spuev_beispiel :
    Ertrag.sollwertZulaessig 10000000 100000000 = true ∧ Ertrag.sollwertZulaessig 9999999 100000000 = false := by decide

/-! ## Verrentung über der Abfindungsgrenze -/

/-- § 19c Abs 1: Für Anwartschaften über der Abfindungsgrenze ist eine verpflichtende Verrentung zum Pensionsantritt
    vorgesehen: Die Abfindung ist unzulässig, wenn der Barwert die Grenze übersteigt (Fassung ab 2028, Eigenbeiträge
    sind im Standardprodukt ausgeschlossen, also nur Arbeitgeberbeiträge). -/
theorem verrentung_ueber_grenze :
    Abfindung.abfindung2028 Abfindung.grenze2028 false ⟨2000001, 0⟩ false false = .unzulaessig ∧
    Abfindung.abfindung2028 Abfindung.grenze2028 false ⟨2000000, 0⟩ false false = .zulaessigBarwertGrenze := by decide

/-! ## Information vor der Übertragung (§ 19c Abs 1) -/

/-- Was die Pensionskasse vor einer Übertragung zur Verfügung stellen muss (§ 19c Abs 1). -/
inductive Information where
  /-- Unterschiede zum betrieblichen Vorsorgekassengeschäft. -/
  | unterschiedVorsorgekasse
  /-- Nach Übertragung kein Anspruch auf Abfertigung mehr. -/
  | keinAbfertigungsanspruch
  /-- Die Kapitalgarantie entfällt. -/
  | kapitalgarantieEntfaellt
  /-- Für Anwartschaften über der Abfindungsgrenze ist die Verrentung verpflichtend. -/
  | verrentungUeberAbfindungsgrenze
  /-- Das standardisierte Informationsblatt. -/
  | informationsblatt
  /-- Die individualisierte Prognose nach § 19 Abs 3 Z 8. -/
  | prognose
  deriving DecidableEq, Repr

/-- § 19c Abs 1: Die sechs Bestandteile der Information vor der Übertragung. -/
def pflichtinformationen : List Information :=
  [.unterschiedVorsorgekasse, .keinAbfertigungsanspruch, .kapitalgarantieEntfaellt, .verrentungUeberAbfindungsgrenze,
   .informationsblatt, .prognose]

/-- Welche Bestandteile fehlen noch. -/
def fehlend (gegeben : List Information) : List Information :=
  pflichtinformationen.filter fun i => !(gegeben.contains i)

/-- Nichts fehlt, wenn alle sechs gegeben sind; ohne Prognose und Informationsblatt fehlen genau diese. -/
theorem information_vollstaendig :
    fehlend pflichtinformationen = [] ∧
    fehlend [.unterschiedVorsorgekasse, .keinAbfertigungsanspruch, .kapitalgarantieEntfaellt, .verrentungUeberAbfindungsgrenze] =
      [.informationsblatt, .prognose] ∧ (fehlend []).length = 6 := by decide

end AustrianLawLean.PKG.Standardprodukt
