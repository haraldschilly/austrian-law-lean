import AustrianLawLean.Grundlagen.Datum

/-!
# Anlegerentschädigung: 20 000 Euro, 90 vH und Wegfall des Vorsorgekassengeschäfts ab 2028 (§§ 45, 46, 47, 51, 61 ESAEG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Einlagensicherungs- und
Anlegerentschädigungsgesetz (ESAEG), Gesetzesnummer `20009251`, 3. Teil (Anlegerentschädigung): § 45 (`NOR40249834`),
§ 46 (`NOR40195176`), § 47 (`NOR40195183`), § 51 (`NOR40195179`), § 61 (`NOR40281422`).

**Zwei Fassungen.** Nach § 61 Abs 9 ESAEG treten „die §§ 45 Abs. 4 Z 4, 50 Abs. 4 letzter Satz und 51 Abs. 2 […] mit
Ablauf des 31. Dezember 2027 außer Kraft“. Die im RIS bereits kundgemachte Fassung ab 1. Jänner 2028 (BGBl. I Nr. 88/2026,
Art 14 und 15) liegt für § 45 als `NOR40280870` und für § 51 als `NOR40280872` vor (Abfrage mit `--datum 2028-02-01`). Das
Modul rechnet beide: `Fassung.stand2026` (geltend am 9. 12. 2026 und bis 31. 12. 2027) und `Fassung.ab2028`.

Zitate:
* **§ 45 Abs 4 ESAEG, Fassung bis 31. 12. 2027:** „Sicherungspflichtige Wertpapierdienstleistungen sind: 1. Das
  Depotgeschäft (§ 1 Abs. 1 Z 5 BWG), 2. der Handel auf eigene oder fremde Rechnung mit Instrumenten gemäß § 1 Abs. 1
  Z 7 lit. b bis f BWG, 3. das Loroemissionsgeschäft (§ 1 Abs. 1 Z 11 BWG), 4. das Betriebliche Vorsorgekassengeschäft
  (§ 1 Abs. 1 Z 21 BWG) 5. die Dienstleistungen gemäß § 3 Abs. 2 Z 2 bis 6 WAG 2018.“
* **§ 45 Abs 4 ESAEG, Fassung ab 1. 1. 2028 (`NOR40280870`):** „Sicherungspflichtige Wertpapierdienstleistungen sind: 1.
  Das Depotgeschäft (§ 1 Abs. 1 Z 5 BWG), 2. der Handel auf eigene oder fremde Rechnung mit Instrumenten gemäß § 1 Abs. 1
  Z 7 lit. b bis f BWG, 3. das Loroemissionsgeschäft (§ 1 Abs. 1 Z 11 BWG), (Anm.: Z 4 aufgehoben durch Art. 15 Z 1, BGBl.
  I Nr. 88/2026) 5. die Dienstleistungen gemäß § 3 Abs. 2 Z 2 bis 6 WAG 2018.“
* **§ 46 Abs 1 Satz 1 ESAEG:** „Die Sicherungseinrichtungen haben insgesamt zu gewährleisten, dass, falls 1. über ein
  Mitgliedsinstitut der Konkurs eröffnet wird, 2. über ein Mitgliedsinstitut die Geschäftsaufsicht angeordnet wird (§ 83
  BWG), 3. hinsichtlich der Forderungen eines Anlegers aus sicherungspflichtigen Wertpapierdienstleistungen eines
  Mitgliedsinstituts eine Zahlungseinstellung behördlich verfügt wird […], oder 4. die zuständigen Behörden des
  Herkunftsmitgliedstaates […] die Feststellung oder Entscheidung gemäß Art. 2 Abs. 2 der Richtlinie 97/9/EG […]
  mitteilen, die Forderungen eines Anlegers aus sicherungspflichtigen Wertpapierdienstleistungen bis zu einem
  Höchstbetrag von 20 000 Euro oder Gegenwert in fremder Währung pro Anleger auf dessen Verlangen und nach
  Legitimierung innerhalb von drei Monaten ab dem Zeitpunkt, zu dem Höhe und Berechtigung der Forderung festgestellt
  wurden, ausbezahlt werden.“
* **§ 46 Abs 1 vierter Satz ESAEG:** „Ist ein Strafverfahren im Sinne des § 10 Abs. 1 Z 3 anhängig oder wurde die
  Geldwäschemeldestelle (§ 4 Abs. 2 BKA-G) gemäß § 16 Abs. 1 FM-GwG informiert, so ist die Auszahlung auszusetzen, bis die
  Staatsanwaltschaft mitteilt, dass das Strafverfahren rechtskräftig abgeschlossen, eingestellt oder sonst beendet wurde,
  oder die Geldwäschemeldestelle erklärt, dass kein Anlass zur weiteren Verfolgung besteht“.
* **§ 46 Abs 3 ESAEG:** „Forderungsberechtigte aus sicherungspflichtigen Wertpapierdienstleistungen können während eines
  Zeitraums von einem Jahr ab der Kundmachung des Eintritts eines Sicherungsfalles gemäß Abs. 1 ihre Ansprüche bei der
  Sicherungseinrichtung anmelden. Die Sicherungseinrichtung kann jedoch einem Anleger nicht unter Berufung auf den Ablauf
  dieser Frist die Entschädigung verweigern, wenn der Anleger nicht in der Lage war, seine Forderung rechtzeitig geltend
  zu machen.“
* **§ 47 Abs 1 Satz 1 ESAEG:** „Für Wertpapierdienstleistungen gemäß § 45 Abs. 4 von Gläubigern, die keine natürlichen
  Personen sind, ist unbeschadet des in § 46 Abs. 1 genannten Höchstbetrages die Zahlungspflicht der
  Sicherungseinrichtung mit 90 vH der Forderung aus sicherungspflichtigen Wertpapierdienstleistungen pro Anleger
  begrenzt.“
* **§ 47 Abs 2 ESAEG (Auszug):** „Folgende Forderungen aus sicherungspflichtigen Wertpapierdienstleistungen sind von der
  Sicherung durch die Sicherungseinrichtung ausgeschlossen: 1. Forderungen aus sicherungspflichtigen
  Wertpapierdienstleistungen anderer Kredit- oder Finanzinstitute oder Wertpapierfirmen oder in einem Mitgliedstaat oder
  Drittland zugelassener CRR-Kreditinstitute, 2. Forderungen in Zusammenhang mit Transaktionen, auf Grund derer Personen in
  einem Strafverfahren wegen Geldwäscherei rechtskräftig verurteilt worden sind (§ 165 StGB), 3. Forderungen von Staaten
  und Zentralverwaltungen sowie Forderungen regionaler und örtlicher Gebietskörperschaften, […] 9. Schuldverschreibungen
  des Kreditinstitutes oder der Wertpapierfirma gemäß § 17 Abs. 1 WAG 2018 und Verbindlichkeiten aus eigenen Akzepten und
  Solawechseln, […] 11. Forderungen von Unternehmen, die die Voraussetzungen für große Kapitalgesellschaften im Sinne des
  § 221 Abs. 3 UGB erfüllen.“
* **§ 51 Abs 1 ESAEG:** „Es besteht kein Anspruch eines Gläubigers auf Doppelentschädigung dadurch, dass für ein und
  dieselbe Forderung nach den Bestimmungen des 2. Teils und des 3. Teils Entschädigung ausbezahlt wird. Forderungen aus
  Guthaben von Konten, die nach den Bestimmungen dieses Bundesgesetzes sowohl als gedeckte Einlage als auch als
  Forderungen aus sicherungspflichtigen Wertpapierdienstleistungen entschädigt werden könnten, sind nach den
  Bestimmungen des 2. Teils dieses Bundesgesetzes (Einlagensicherung) zu entschädigen.“
* **§ 51 Abs 2 ESAEG, Fassung bis 31. 12. 2027:** „Vermögenswerte, die einer Veranlagungsgemeinschaft einer Betrieblichen
  Vorsorgekasse zugeordnet sind, sind unabhängig von der Art der Veranlagung der Anlegerentschädigung zuzurechnen; der
  Höchstbetrag von 20 000 Euro gemäß § 46 Abs. 1 bezieht sich beim Betrieblichen Vorsorgekassengeschäft jeweils auf die
  Abfertigungsanwartschaft oder die Anwartschaft auf eine Selbstständigenvorsorge des einzelnen Anwartschaftsberechtigten
  der Betrieblichen Vorsorgekasse.“ Ab 1. 1. 2028 (`NOR40280872`): „(Anm.: Abs. 2 aufgehoben durch Art. 15 Z 1, BGBl. I
  Nr. 88/2026)“.
* **§ 61 Abs 9 ESAEG:** „Die §§ 45 Abs. 4 Z 4, 50 Abs. 4 letzter Satz und 51 Abs. 2 treten mit Ablauf des 31. Dezember
  2027 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ESAEG §46" --gericht Justiz` und `"ESAEG §47"` (je 0 Treffer). Zur Einlagensicherung gibt es
den Rechtssatz RS0134239 (siehe `ESAEG.Deckung`), zur Anlegerentschädigung keine Entscheidung; die Rechnung folgt dem Wortlaut.

## Befunde

* **20 000 Euro je Anleger (`entschaedigung_le_hoechstbetrag`):** Die Entschädigung ist nie höher als 20 000 Euro. Wer
  50 000 Euro in einem Wertpapierdepot hat, bekommt 20 000 Euro (`beispiel_natuerliche_person`).
* **Nur 90 vH für Nichtnatürliche (`juristische_person_nie_mehr`, `beispiel_juristische_person`):** Für Gläubiger, die
  keine natürlichen Personen sind, ist die Zahlungspflicht mit 90 vH der Forderung begrenzt, unbeschadet des Höchstbetrags:
  eine GmbH mit einer Forderung von 15 000 Euro bekommt 13 500 Euro, mit 50 000 Euro die 20 000 Euro. Eine natürliche Person
  bekommt bei 15 000 Euro die vollen 15 000 Euro.
* **Ausgeschlossene Forderungen (`ausgeschlossen_nichts`):** Bei einem Ausschlussgrund des § 47 Abs 2 ist die Entschädigung
  null.
* **Konto geht der Einlagensicherung vor (`konto_zuerst_einlagensicherung`):** Ein Guthaben, das als gedeckte Einlage und
  als Anlegerforderung entschädigt werden könnte, wird nach dem 2. Teil (Einlagensicherung) entschädigt, nicht doppelt.
* **Zwei Fassungen: Vorsorgekassen (`vorsorgekasse_fassungen_verschieden`):** Bis 31. Dezember 2027 zählt das
  Betriebliche Vorsorgekassengeschäft zu den sicherungspflichtigen Wertpapierdienstleistungen; ab 1. Jänner 2028 nicht mehr
  (`vorsorgekasse_nur_bis_2027`). Bis 2027 gilt der Höchstbetrag von 20 000 Euro je Anwartschaftsberechtigtem, nicht je
  Vorsorgekasse (`beispiel_vorsorgekasse_2026`: drei Anwartschaften zu 25 000, 15 000 und 4 000 Euro ergeben 20 000, 15 000 und
  4 000 Euro, zusammen 39 000 Euro); ab 2028 gibt es dafür im Modell keine Anlegerentschädigung. Alle anderen
  Wertpapierdienstleistungen sind in beiden Fassungen gleich (`andere_dienstleistungen_gleich`).
* **Ein Jahr zur Anmeldung (`beispiel_anmeldung`):** Wer seine Ansprüche anmelden will, hat ein Jahr ab der Kundmachung des
  Sicherungsfalls Zeit (Kundmachung 9. Dezember 2026, Ende 9. Dezember 2027 im Modell).

* **Ausgewiesen:** `ausgeschlossen_nichts`, `konto_zuerst_einlagensicherung`, `vorsorgekasse_nur_bis_2027`, `vorsorgekasse_fassungen_verschieden` und `andere_dienstleistungen_gleich` entfalten die Definitionen; die Aussage steckt in der Übersetzung des Wortlauts.

**Annahmen:** Beträge sind Euro in Cent, Fremdwährung ist schon umgerechnet. Die 90 vH werden auf ganze Cent abgerundet (das
Gesetz sagt nichts zur Rundung; Lesart). Das Fristende der Anmeldefrist (ein Jahr „ab der Kundmachung“) ist der Tag gleicher Zahl
im Folgejahr (`Grundlagen.Datum.plusJahre`); das ESAEG ordnet eine Fristregel nicht an (Lesart, keine Rechtsprechung gefunden).
Ebenso die drei Monate ab Feststellung (`Datum.plusMonate`). Die Übergangsregel für Sicherungsfälle vor dem 1. 1. 2028, die
nach 2027 abgewickelt werden, steht nicht in § 61. Issue #142, teilweise: Die Kundmachung BGBl. I Nr. 88/2026 (ausgegeben am
16. 10. 2026, Art 15) enthält für das ESAEG nur die Aufhebung der §§ 45 Abs 4 Z 4, 50 Abs 4 letzter Satz und 51 Abs 2 und den
neuen § 61 Abs 9; ein Wort zu „Sicherungsfall“ oder zu laufenden Verfahren steht in keinem der 16 Artikel (Volltext gelesen).
Auch die Parallelnormen schweigen: BWG § 107 Abs 122 (Art 14 Z 5) lässt § 3 Abs 8 neu mit 1. Jänner 2028 in Kraft treten und
bestimmt sonst nur, dass § 1 Abs 1 Z 21, § 2 Z 59 und 59a und § 3 Abs 7 „mit Ablauf des 31. Dezember 2027 außer Kraft“ treten;
die Inkrafttretensregel des BMSVG (§ 73 Abs 43 idF Art 8 Z 48) enthält keine Regel für die Sicherungseinrichtung, und § 47
Abs 7 BMSVG (Art 8 Z 43) lässt nur bestehende Konzessionen „als Zulassung gemäß § 20a Abs. 1“ gelten. Die Erläuterungen
(592 BlgNR XXVIII. GP, Zu Artikel 15 Z 1) nennen als Grund nur: „Da Betriebliche Vorsorgekassen künftig nicht mehr als
Kreditinstitute gemäß § 1 Abs. 1 BWG gelten werden und somit auch nicht mehr Mitglied der gemäß diesem Bundesgesetz für
Kreditinstitute zuständigen Sicherheitseinrichtungen sein sollen“, und zu Z 2: „Bestimmung zum Inkrafttreten.“ Eine
Sonderregel für zuvor eingetretene Sicherungsfälle gibt es also weder im Gesetz noch in den Materialien; welche Fassung dann für
einen Sicherungsfall im Dezember 2027 mit Auszahlung 2028 gilt (Zeitpunkt des Sicherungsfalls, der Anmeldung oder der
Auszahlung), entscheidet keine gefundene bindende Quelle (keine ESAEG-Judikatur im RIS). Das Modul wählt die Fassung nach dem
Datum des Sicherungsfalls nicht selbst, sondern nimmt sie als Parameter. Die Höhe der Forderung ist der Marktwert zum
Sicherungsfall (§ 50 Abs 2) und wird vom Aufrufer übergeben.

## Nicht modelliert

* Die Legitimierung und Mehrfachauszahlungen bei Gemeinschafts- und Anderkonten (§ 46 Abs 1 Satz 2 und 3), die Aufrechnung
  mit Forderungen des Kreditinstituts (§ 47 Abs 1 Satz 3), das Zusammenfassen von Gesellschafterkonten (§ 47 Abs 1 Satz 2),
  die Rückgriffsansprüche und Auskunftspflichten (§ 46 Abs 1 letzte Sätze), die Ausschlüsse des § 47 Abs 2 im Einzelnen
  (nur als ein Merkmal `ausgeschlossen`), die Beitragsbemessung nach § 50 Abs 4 samt dem Satz zum Vorsorgekassengeschäft
  (ebenfalls bis 31. 12. 2027) und die Fristverlängerung nach § 50 Abs 5.
* Die grenzüberschreitende Entschädigung (§ 48), die Aussetzung nach § 46 Abs 1 Satz 4 (die Aussetzung der Einlagen steht in
  `ESAEG.Erstattung`), die Aufteilung des Rests über 100 000 Euro auf dem Konto nach § 51 Abs 1 Satz 2 (ob ein Konto-Rest über der
  Deckungsgrenze als Anlegerforderung entschädigt werden kann, sagt der Wortlaut nicht).
* Das BWG-Vorsorgekassengeschäft selbst: § 1 Abs 1 Z 21 BWG entfällt zum gleichen Zeitpunkt (siehe `BWG.Bankgeschaefte`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ESAEG.Anlegerentschaedigung

open Grundlagen
open Grundlagen.Datum

/-- Die Fassung des 3. Teils des ESAEG: die geltende Fassung bis 31. 12. 2027 oder die Fassung ab 1. 1. 2028 nach
    BGBl. I Nr. 88/2026, die § 45 Abs 4 Z 4 und § 51 Abs 2 aufhebt (§ 61 Abs 9). -/
inductive Fassung where
  /-- Geltende Fassung am 9. Dezember 2026 (bis 31. Dezember 2027). -/
  | stand2026
  /-- Kundgemachte Fassung ab 1. Jänner 2028. -/
  | ab2028
  deriving DecidableEq, Repr

/-- Die Tätigkeiten, die das Modell auf Sicherungspflicht prüft (§ 45 Abs 4 Z 1 bis 5 ESAEG, dazu eine Tätigkeit
    außerhalb der Liste). -/
inductive Dienstleistung where
  /-- Z 1: Depotgeschäft (§ 1 Abs 1 Z 5 BWG). -/
  | depotgeschaeft
  /-- Z 2: Handel auf eigene oder fremde Rechnung mit Instrumenten nach § 1 Abs 1 Z 7 lit b bis f BWG. -/
  | handelMitInstrumenten
  /-- Z 3: Loroemissionsgeschäft (§ 1 Abs 1 Z 11 BWG). -/
  | loroemission
  /-- Z 4 (bis 31. 12. 2027): Betriebliches Vorsorgekassengeschäft (§ 1 Abs 1 Z 21 BWG). -/
  | vorsorgekassengeschaeft
  /-- Z 5: Dienstleistungen nach § 3 Abs 2 Z 2 bis 6 WAG 2018. -/
  | wagDienstleistung
  /-- Eine Tätigkeit, die nicht in der Liste steht (zum Beispiel Girokonto, Kredit): nicht sicherungspflichtig im
      Sinne des 3. Teils. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Dienstleistung eine sicherungspflichtige Wertpapierdienstleistung nach § 45 Abs 4 ESAEG? Z 4
    (Vorsorgekassengeschäft) steht nur in der Fassung bis 31. 12. 2027. -/
def sicherungspflichtig (f : Fassung) : Dienstleistung → Bool
  | .depotgeschaeft => true
  | .handelMitInstrumenten => true
  | .loroemission => true
  | .vorsorgekassengeschaeft => f == .stand2026
  | .wagDienstleistung => true
  | .andere => false

/-- Höchstbetrag der Entschädigung je Anleger nach § 46 Abs 1: 20 000 Euro, in Cent. -/
def hoechstbetragCent : Nat := 2000000

/-- Eine Forderung eines Anlegers aus sicherungspflichtigen Wertpapierdienstleistungen. Alle Felder sind Angaben des
    Aufrufers. -/
structure Forderung where
  /-- Höhe der Forderung (Marktwert zum Sicherungsfall, § 50 Abs 2), in Cent. -/
  betragCent : Nat
  /-- Der Gläubiger ist eine natürliche Person (sonst gilt § 47 Abs 1, 90 vH). -/
  natuerlichePerson : Bool
  /-- Ein Ausschlussgrund des § 47 Abs 2 liegt vor. -/
  ausgeschlossen : Bool
  deriving DecidableEq, Repr

/-- Die Entschädigung in Cent, § 46 Abs 1 und § 47 ESAEG: bei einem Ausschlussgrund (§ 47 Abs 2) null; sonst die Forderung,
    bei Gläubigern, die keine natürlichen Personen sind, 90 vH der Forderung (§ 47 Abs 1, abgerundet), höchstens
    20 000 Euro (§ 46 Abs 1). -/
def entschaedigungCent (f : Forderung) : Nat :=
  if f.ausgeschlossen then 0
  else min hoechstbetragCent (if f.natuerlichePerson then f.betragCent else f.betragCent * 90 / 100)

/-- Entschädigung für Vermögenswerte einer Veranlagungsgemeinschaft einer Betrieblichen Vorsorgekasse (§ 51 Abs 2 ESAEG,
    nur bis 31. 12. 2027): Der Höchstbetrag von 20 000 Euro gilt je Anwartschaftsberechtigtem. Ab 2028 gibt es diese
    Regel nicht mehr, das Modul gibt dann 0 (keine Entschädigung nach dem 3. Teil für das Vorsorgekassengeschäft). -/
def vorsorgekasseEntschaedigungCent (f : Fassung) (anwartschaften : List Nat) : Nat :=
  match f with
  | .stand2026 => (anwartschaften.map fun a => min hoechstbetragCent a).foldl (· + ·) 0
  | .ab2028 => 0

/-- Der letzte Tag zur Anmeldung nach § 46 Abs 3 ESAEG: ein Jahr ab der Kundmachung des Sicherungsfalls (Fristende am Tag
    gleicher Zahl im Folgejahr, Annahme). -/
def anmeldungBis (kundmachung : Datum) : Datum := Datum.plusJahre kundmachung 1

/-- Der späteste Tag der Auszahlung nach § 46 Abs 1: drei Monate ab dem Zeitpunkt der Feststellung von Höhe und
    Berechtigung der Forderung. -/
def auszahlungSpaetestens (festgestellt : Datum) : Datum := Datum.plusMonate festgestellt 3

/-- Wem steht das Guthaben eines Kontos zu, das sowohl als gedeckte Einlage als auch als Forderung aus sicherungspflichtigen
    Wertpapierdienstleistungen entschädigt werden könnte? Nach § 51 Abs 1 Satz 2 der Einlagensicherung (2. Teil). -/
inductive Teil where
  /-- 2. Teil: Einlagensicherung. -/
  | einlagensicherung
  /-- 3. Teil: Anlegerentschädigung. -/
  | anlegerentschaedigung
  deriving DecidableEq, Repr

/-- § 51 Abs 1 Satz 2: Wer ist zuständig, wenn eine Forderung nach beiden Teilen entschädigt werden könnte? Der 2. Teil. -/
def zustaendigerTeil (kannAlsEinlage kannAlsAnlegerforderung : Bool) : Option Teil :=
  if kannAlsEinlage then some .einlagensicherung
  else if kannAlsAnlegerforderung then some .anlegerentschaedigung
  else none

/-! ## Sätze -/

/-- Die Entschädigung ist nie höher als 20 000 Euro (§ 46 Abs 1). -/
theorem entschaedigung_le_hoechstbetrag (f : Forderung) : entschaedigungCent f ≤ 2000000 := by
  unfold entschaedigungCent hoechstbetragCent
  split
  · omega
  · exact Nat.min_le_left _ _

/-- Die Entschädigung ist nie höher als die Forderung (bei Nichtnatürlichen sogar nur 90 vH). -/
theorem entschaedigung_le_forderung (f : Forderung) : entschaedigungCent f ≤ f.betragCent := by
  unfold entschaedigungCent
  split
  · omega
  · refine Nat.le_trans (Nat.min_le_right _ _) ?_
    split <;> omega

/-- Ein Gläubiger, der keine natürliche Person ist, bekommt nie mehr als eine natürliche Person mit derselben Forderung
    (§ 47 Abs 1: Begrenzung auf 90 vH). -/
theorem juristische_person_nie_mehr (b : Nat) (a : Bool) :
    entschaedigungCent ⟨b, false, a⟩ ≤ entschaedigungCent ⟨b, true, a⟩ := by
  unfold entschaedigungCent hoechstbetragCent
  cases a <;> simp <;> omega

/-- Bei einem Ausschlussgrund des § 47 Abs 2 ist die Entschädigung null. -/
theorem ausgeschlossen_nichts (b : Nat) (n : Bool) : entschaedigungCent ⟨b, n, true⟩ = 0 := by
  simp [entschaedigungCent]

/-- Mehr Forderung bringt nie weniger Entschädigung (schwache Monotonie, Treppe mit Deckel bei 20 000 Euro). -/
theorem entschaedigung_mono (a b : Nat) (n x : Bool) (h : a ≤ b) :
    entschaedigungCent ⟨a, n, x⟩ ≤ entschaedigungCent ⟨b, n, x⟩ := by
  unfold entschaedigungCent hoechstbetragCent
  cases x <;> cases n <;> simp <;> omega

/-- Bis 20 000 Euro bekommt eine natürliche Person ihre Forderung voll ersetzt. -/
theorem natuerliche_person_voll_bis_grenze (b : Nat) (h : b ≤ 2000000) :
    entschaedigungCent ⟨b, true, false⟩ = b := by
  unfold entschaedigungCent hoechstbetragCent
  simp
  omega

/-- Das Vorsorgekassengeschäft ist nur in der Fassung bis 31. 12. 2027 sicherungspflichtig. -/
theorem vorsorgekasse_nur_bis_2027 :
    sicherungspflichtig .stand2026 .vorsorgekassengeschaeft = true ∧
    sicherungspflichtig .ab2028 .vorsorgekassengeschaeft = false := by
  decide

/-- Alle anderen Dienstleistungen der Liste sind in beiden Fassungen gleich sicherungspflichtig. -/
theorem andere_dienstleistungen_gleich (d : Dienstleistung) (h : d ≠ .vorsorgekassengeschaeft) :
    sicherungspflichtig .stand2026 d = sicherungspflichtig .ab2028 d := by
  cases d <;> simp_all [sicherungspflichtig]

/-- Die beiden Fassungen unterscheiden sich im Vorsorgekassengeschäft: dieselbe Forderung, verschiedene Antwort. -/
theorem vorsorgekasse_fassungen_verschieden :
    sicherungspflichtig .stand2026 .vorsorgekassengeschaeft ≠ sicherungspflichtig .ab2028 .vorsorgekassengeschaeft := by
  decide

/-- Konto, das als Einlage entschädigt werden könnte: Einlagensicherung hat Vorrang (§ 51 Abs 1 Satz 2). -/
theorem konto_zuerst_einlagensicherung (b : Bool) :
    zustaendigerTeil true b = some .einlagensicherung := by
  simp [zustaendigerTeil]

/-! ## Beispiele -/

/-- Eine natürliche Person mit 50 000 Euro im Wertpapierdepot bekommt 20 000 Euro; mit 15 000 Euro die vollen 15 000 Euro. -/
theorem beispiel_natuerliche_person :
    entschaedigungCent ⟨5000000, true, false⟩ = 2000000 ∧
    entschaedigungCent ⟨1500000, true, false⟩ = 1500000 := by
  decide

/-- Eine GmbH (keine natürliche Person): bei 15 000 Euro 13 500 Euro (90 vH), bei 50 000 Euro 20 000 Euro (Höchstbetrag). -/
theorem beispiel_juristische_person :
    entschaedigungCent ⟨1500000, false, false⟩ = 1350000 ∧
    entschaedigungCent ⟨5000000, false, false⟩ = 2000000 := by
  decide

/-- Bis 2027: Drei Anwartschaften einer Vorsorgekasse zu 25 000, 15 000 und 4 000 Euro: 20 000 plus 15 000 plus 4 000 Euro,
    zusammen 39 000 Euro. Ab 2028: keine Entschädigung nach dem 3. Teil (Modell). -/
theorem beispiel_vorsorgekasse_2026 :
    vorsorgekasseEntschaedigungCent .stand2026 [2500000, 1500000, 400000] = 3900000 ∧
    vorsorgekasseEntschaedigungCent .ab2028 [2500000, 1500000, 400000] = 0 := by
  decide

/-- Anmeldung: Kundmachung am 9. Dezember 2026, Anmeldung bis 9. Dezember 2027; Auszahlung drei Monate nach der Feststellung
    am 15. Jänner 2027, spätestens am 15. April 2027. -/
theorem beispiel_anmeldung :
    anmeldungBis ⟨2026, 12, 9⟩ = ⟨2027, 12, 9⟩ ∧ auszahlungSpaetestens ⟨2027, 1, 15⟩ = ⟨2027, 4, 15⟩ := by
  decide

/-- Alle Ausgänge von `zustaendigerTeil` kommen vor. -/
theorem beispiel_zustaendiger_teil :
    zustaendigerTeil true true = some .einlagensicherung ∧
    zustaendigerTeil false true = some .anlegerentschaedigung ∧
    zustaendigerTeil false false = none := by
  decide

/-- Ein Girokonto-Geschäft ist keine sicherungspflichtige Wertpapierdienstleistung (Nicht-Leerheit von `false`). -/
theorem beispiel_andere_nicht_sicherungspflichtig :
    sicherungspflichtig .stand2026 .andere = false ∧ sicherungspflichtig .stand2026 .depotgeschaeft = true := by
  decide

end AustrianLawLean.ESAEG.Anlegerentschaedigung
