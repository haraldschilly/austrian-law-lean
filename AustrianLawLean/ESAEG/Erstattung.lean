import AustrianLawLean.ESAEG.Deckung

/-!
# Einlagensicherung: Sicherungsfall, Auszahlungsfrist und Aufschub (§§ 8, 9, 10, 13, 14 ESAEG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Einlagensicherungs- und
Anlegerentschädigungsgesetz (ESAEG), Gesetzesnummer `20009251`: § 8 (`NOR40174303`), § 9 (`NOR40174304`),
§ 10 (`NOR40189910`), § 13 (`NOR40174308`), § 14 (`NOR40189912`). Eine kundgemachte künftige Fassung gibt es für
diese Paragraphen nicht (Abfrage mit `--datum 2029-06-01`: dieselben Dokumentnummern).

Zitate:
* **§ 8 Abs 1 und 3 ESAEG:** „Vorbehaltlich des Abs. 2 haben CRR-Kreditinstitute mit Sitz in Österreich, die
  Einlagen entgegennehmen, der einheitlichen Sicherungseinrichtung gemäß § 1 Abs. 1 Z 1 anzugehören.“ […] „Gehört
  ein CRR-Kreditinstitut mit Sitz in Österreich keiner Sicherungseinrichtung an, so erlischt seine Berechtigung
  (Konzession) zur Entgegennahme von Einlagen; § 7 Abs. 2 BWG ist anzuwenden.“
* **§ 9 ESAEG:** „Ein Sicherungsfall im Sinne des 2. Teils dieses Bundesgesetzes tritt ein, wenn 1. die FMA
  festgestellt hat, dass ein Mitgliedsinstitut aus Gründen, die mit seiner Finanzlage unmittelbar zusammenhängen,
  vorerst nicht in der Lage ist, fällige Einlagen zurückzuzahlen, und gegenwärtig keine Aussicht besteht, dass das
  Mitgliedsinstitut dazu zukünftig in der Lage sein wird; die FMA hat eine solche Feststellung spätestens fünf
  Arbeitstage nach dem Zeitpunkt zu treffen, an dem sie erstmals festgestellt hat, dass das betroffene
  Mitgliedsinstitut seine fälligen und rückzahlbaren Einlagen nicht zurückgezahlt hat oder 2. hinsichtlich der
  gedeckten Einlagen eines Mitgliedsinstituts eine Zahlungseinstellung behördlich verfügt wird (§ 70 Abs. 2 BWG, § 78
  BWG) oder 3. ein Gericht über ein Mitgliedsinstitut den Konkurs eröffnet oder die Geschäftsaufsicht (§ 83 BWG)
  angeordnet hat.“
* **§ 10 Abs 1 Z 6 ESAEG:** „Einlagen, bei denen bis zum Eintritt eines Sicherungsfalls die Identität ihres Inhabers
  niemals gemäß den Bestimmungen des Finanzmarkt-Geldwäschegesetzes – FM-GwG, BGBl. I Nr. 118/2016 festgestellt
  wurde, es sei denn, die Identifizierung gemäß den Bestimmungen des FM-GwG wird innerhalb von zwölf Monaten nach
  Eintritt des Sicherungsfalls nachgeholt“ (als Ausnahme von der Erstattungsfähigkeit).
* **§ 13 Abs 1 Satz 1 ESAEG:** „Jede Sicherungseinrichtung hat innerhalb von sieben Arbeitstagen nach Eintritt eines
  Sicherungsfalls bei einem ihrer Mitgliedsinstitute jedem Einleger dieses Mitgliedsinstituts einen Betrag in der
  Höhe seiner gedeckten Einlagen zu erstatten.“
* **§ 13 Abs 3 Satz 1 ESAEG:** „Außer bei einer Erstattung von gedeckten Einlagen gemäß § 12 hat die
  Sicherungseinrichtung die gedeckten Einlagen gemäß Abs. 1 zu erstatten, ohne dass der Einleger hierfür einen Antrag
  bei der Sicherungseinrichtung stellen muss.“
* **§ 13 Abs 5 ESAEG:** „Anträge für die Erstattung von gedeckten Einlagen gemäß § 12 sind innerhalb von zwölf Monaten
  nach Eintritt des Sicherungsfalls an die Sicherungseinrichtung zu stellen. Die Sicherungseinrichtung kann jedoch
  einem Einleger nicht unter Berufung auf den Ablauf dieser Frist die Erstattung verweigern, wenn der Einleger nicht
  in der Lage war, seine Forderung rechtzeitig geltend zu machen.“
* **§ 14 Abs 2 ESAEG:** „Abweichend von § 13 Abs. 1 kann die Erstattung durch eine Sicherungseinrichtung in den
  folgenden Fällen aufgeschoben werden: 1. Der Anspruch des Einlegers auf Erstattung durch die Sicherungseinrichtung
  ist strittig; 2. die Einlage ist Gegenstand einer Rechtsstreitigkeit; 3. die Einlage unterliegt restriktiven
  Maßnahmen, die von einer zuständigen Behörde oder der Europäischen Union oder von einem anderen Staat oder einer
  Internationalen Organisation verhängt worden sind und für Österreich rechtlich verbindlich sind; 4. in den letzten
  24 Monaten haben keine Transaktionen in Verbindung mit der Einlage stattgefunden; 5. bei der Einlage handelt es
  sich um eine zeitlich begrenzt gedeckte Einlage gemäß § 12; 6. bei der Einlage handelt es sich um eine Einlage
  gemäß § 11 Abs. 2; 7. eine Sicherungseinrichtung hat eine Erstattung gemäß § 36 Abs. 1 an Einleger bei einer
  Zweigstelle in Österreich vorzunehmen. Die Auszahlung darf in Fällen gemäß Z 1, 2 und 5 bis zur Anerkennung des
  Anspruchs des Einlegers durch die Sicherungseinrichtung oder bis zur rechtskräftigen Entscheidung durch ein
  Gericht, in Fällen gemäß Z 3 bis zur Aufhebung der restriktiven Maßnahme und in Fällen gemäß Z 7 bis zur
  Bereitstellung der notwendigen Mittel durch das Einlagensicherungssystem des Herkunftsmitgliedstaats aufgeschoben
  werden. In Fällen gemäß Z 4 und 6 hat die Auszahlung binnen drei Monaten nach Eintritt des Sicherungsfalls zu
  erfolgen.“
* **§ 14 Abs 3 ESAEG:** „Abweichend von § 13 Abs. 1 ist die Erstattung durch eine Sicherungseinrichtung auszusetzen,
  wenn gegen den Einleger oder eine andere Person, die Anspruch auf die Einlage hat oder daran beteiligt ist, ein
  Strafverfahren im Sinne des § 10 Abs. 1 Z 3 anhängig ist oder die Geldwäschemeldestelle (§ 4 Abs. 2 des
  Bundeskriminalamt-Gesetzes – BKA-G, BGBl. I Nr. 22/2002) gemäß § 16 Abs. 1 FM-GwG informiert wurde. In diesen Fällen
  ist die Erstattung auszusetzen, bis die Staatsanwaltschaft mitteilt, dass das Strafverfahren rechtskräftig
  abgeschlossen, eingestellt oder sonst beendet wurde, oder die Geldwäschemeldestelle erklärt, dass kein Anlass zur
  weiteren Verfolgung besteht; […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ESAEG §13" --gericht Justiz --text` (0 Treffer) und `"ESAEG §7"` (1 Treffer,
OGH 11 Os 74/22z, RS0134239, siehe `ESAEG.Deckung`). Zu den Fristen und zum Aufschub fand sich keine Entscheidung.

## Befunde

* **Sieben Arbeitstage ab dem Sicherungsfall (`beispiel_sieben_arbeitstage`):** Tritt der Sicherungsfall am
  Mittwoch, 9. Dezember 2026 ein, ist spätestens am Freitag, 18. Dezember 2026 zu erstatten. Ein gesetzlicher
  Feiertag in der Frist verschiebt das Ende um einen Tag (`beispiel_feiertag_verschiebt`: Sicherungsfall Montag
  21. Dezember 2026, Ende 31. statt 30. Dezember, weil der 25. Dezember ein Feiertag ist).
* **Aussetzung geht dem Aufschub vor (`aussetzung_hat_vorrang`):** Ist ein Strafverfahren anhängig oder die
  Geldwäschemeldestelle informiert (§ 14 Abs 3), ist die Erstattung auszusetzen, gleich ob ein Aufschubgrund
  vorliegt. Sonst gilt die Frist von sieben Arbeitstagen (`ohne_grund_sieben_arbeitstage`).
* **Drei Monate nur bei zwei Aufschubgründen (`drei_monate_nur_z4_z6`):** Nur beim Aufschubgrund „keine
  Transaktionen“ in 24 Monaten (Z 4) und bei offengelegten Treuhandkonten (Z 6) steht die Frist fest: drei Monate nach dem
  Sicherungsfall. Bei den anderen Gründen endet der Aufschub mit einem Ereignis, nicht mit einem Datum.
* **Antrag nur bei zeitlich begrenzter Deckung (`antrag_nur_bei_paragraph12`):** Gedeckte Einlagen bis
  100 000 Euro werden ohne Antrag erstattet; für die zeitlich begrenzt gedeckten Einlagen (§ 12) ist ein Antrag
  innerhalb von zwölf Monaten zu stellen (`antrag_nach_frist`: verspätet, aber nicht verweigerbar, wenn der Einleger
  nicht in der Lage war, rechtzeitig zu fordern).
* **Identifizierung nachholen (`identifizierung_nachholen_beispiel`):** Eine Einlage, deren Inhaber nie nach FM-GwG
  identifiziert wurde, bleibt erstattungsfähig, wenn die Identifizierung binnen zwölf Monaten nach dem
  Sicherungsfall nachgeholt wird.

* **Ausgewiesen:** `ohne_grund_sieben_arbeitstage`, `aussetzung_hat_vorrang`, `drei_monate_ende`, `antrag_nur_bei_paragraph12`, `sicherungsfall_nur_mit_anlass` und `erlischt_nur_ohne_mitgliedschaft` entfalten die Definitionen; die Vorrangordnung Aussetzung vor Aufschub ist eine Lesart des Modells.

**Annahmen:** „Arbeitstag“ ist im ESAEG nicht erklärt; das Modell rechnet Montag bis Freitag ohne gesetzliche
Feiertage (Liste vom Aufrufer), Samstag zählt nicht (Lesart, keine Rechtsprechung gefunden). Issue #141, teilweise: Weder
das ESAEG noch die Einlagensicherungs-Richtlinie 2014/49/EU (Art 8 Abs 1 „binnen sieben Arbeitstagen“, ohne Begriffsbestimmung;
EUR-Lex CELEX 32014L0049) erklären „Arbeitstag“, und die Erläuterungen zur Regierungsvorlage (686 der Beilagen XXV. GP) nennen
nur „maximal sieben Arbeitstage“ ohne Erklärung. Die Verordnung (EWG, Euratom) Nr. 1182/71 bestimmt in Art 2 Abs 2: „Für die Anwendung
dieser Verordnung sind als Arbeitstage alle Tage ausser Feiertagen, Sonntagen und Sonnabenden zu berücksichtigen“; sie gilt nach ihrem
Art 1 aber für „Rechtsakte, die der Rat und die Kommission“ erlassen haben, also nicht ohne Weiteres für ein nationales
Gesetz (Analogie, keine Rechtsprechung dazu gefunden). Eine Entscheidung des OGH oder VwGH zum Samstag im ESAEG fand sich nicht. Die Zwölfmonatsfristen
enden am Tag gleicher Zahl (`Grundlagen.Datum.plusMonate`, Klemmregel); die Dreimonatsfrist ebenso. Mehrere
Aufschubgründe zugleich sind nicht modelliert (ein Grund oder keiner).

## Nicht modelliert

* Die Feststellung der FMA nach § 9 Z 1 im Einzelnen (Finanzlage, „keine Aussicht“) und die Veröffentlichung im
  Amtsblatt (Satz 2 des § 9); die Zahlungseinstellung (§ 70 Abs 2 BWG) und die Geschäftsaufsicht (§ 83 BWG) selbst.
* § 14 Abs 1 (Ausschluss kleiner ruhender Einlagen durch Satzung), § 13 Abs 2 (Euro und Devisenmittelkurs),
  die Zweigstellen (§ 36), das Fristende bei Aufschub nach Z 1, 2, 3, 5, 7 (Ereignis, vom Aufrufer zu beurteilen)
  und die Folgen der Auszahlung (Rückgriff, § 15 ff.).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ESAEG.Erstattung

open Grundlagen
open Grundlagen.Datum

/-! ## Arbeitstage -/

/-- Ein Arbeitstag im Sinne des Modells: Montag bis Freitag, nicht in der Liste der gesetzlichen Feiertage
    (`feiertage`). Das ESAEG erklärt „Arbeitstag“ nicht; das ist die Annahme dieses Moduls. -/
def arbeitstag (feiertage : List Datum) (d : Datum) : Bool :=
  decide (Datum.wochentag d < 5) && !feiertage.contains d

/-- Der nächste Arbeitstag ab `d` (einschließlich `d`), suchend höchstens `n` Tage weit. -/
def naechsterArbeitstag (feiertage : List Datum) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if arbeitstag feiertage d then d else naechsterArbeitstag feiertage n (Datum.folgetag d)

/-- Das Datum, an dem die Frist von `n` Arbeitstagen nach `d` endet: Der Tag `d` zählt nicht mit, der n-te
    Arbeitstag danach ist der letzte Tag (Annahme: Fristrechnung wie bei Tagesfristen). -/
def plusArbeitstage (feiertage : List Datum) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => plusArbeitstage feiertage n (naechsterArbeitstag feiertage 14 (Datum.folgetag d))

/-! ## Sicherungsfall (§ 9) -/

/-- Anlass des Sicherungsfalls nach § 9 Z 1 bis 3 ESAEG (jeweils: ist eingetreten). -/
structure Anlass where
  /-- Z 1: Die FMA hat die Zahlungsunfähigkeit festgestellt. -/
  feststellungFMA : Bool
  /-- Z 2: Zahlungseinstellung behördlich verfügt (§ 70 Abs 2, § 78 BWG). -/
  zahlungseinstellung : Bool
  /-- Z 3: Konkurs eröffnet oder Geschäftsaufsicht angeordnet (§ 83 BWG). -/
  konkursOderGeschaeftsaufsicht : Bool
  deriving DecidableEq, Repr

/-- Der Sicherungsfall tritt ein, wenn einer der drei Anlässe vorliegt (§ 9 Z 1 bis 3, „oder“). -/
def sicherungsfallEingetreten (a : Anlass) : Bool :=
  a.feststellungFMA || a.zahlungseinstellung || a.konkursOderGeschaeftsaufsicht

/-- Spätester Tag der Feststellung der FMA nach § 9 Z 1 Halbsatz 2: fünf Arbeitstage nach dem Zeitpunkt, zu dem sie
    erstmals festgestellt hat, dass die fälligen und rückzahlbaren Einlagen nicht zurückgezahlt wurden. -/
def feststellungSpaetestens (feiertage : List Datum) (erstmals : Datum) : Datum :=
  plusArbeitstage feiertage 5 erstmals

/-! ## Auszahlungsfrist, Aufschub und Aussetzung (§§ 13, 14) -/

/-- Die Aufschubgründe des § 14 Abs 2 Z 1 bis 7 ESAEG. -/
inductive Aufschubgrund where
  /-- Z 1: Der Anspruch des Einlegers ist strittig. -/
  | anspruchStrittig
  /-- Z 2: Die Einlage ist Gegenstand einer Rechtsstreitigkeit. -/
  | rechtsstreit
  /-- Z 3: Die Einlage unterliegt restriktiven Maßnahmen. -/
  | restriktiveMassnahmen
  /-- Z 4: In den letzten 24 Monaten fand keine Transaktion statt. -/
  | keineTransaktion24Monate
  /-- Z 5: zeitlich begrenzt gedeckte Einlage (§ 12). -/
  | zeitlichBegrenzt
  /-- Z 6: Einlage auf offengelegtem Treuhandkonto (§ 11 Abs 2). -/
  | treuhand
  /-- Z 7: Erstattung an Einleger bei einer Zweigstelle (§ 36 Abs 1). -/
  | zweigstelle
  deriving DecidableEq, Repr

/-- Wann und unter welcher Bedingung die Erstattung fällig ist. Ehrlicher Ergebnistyp: Ein Datum gibt es nur, wo das
    Gesetz eines festlegt. -/
inductive Auszahlungsfrist where
  /-- § 13 Abs 1: spätestens an diesem Tag (sieben Arbeitstage nach dem Sicherungsfall). -/
  | binnenArbeitstagen (ende : Datum)
  /-- § 14 Abs 2 letzter Satz: Z 4 und 6: spätestens an diesem Tag (drei Monate nach dem Sicherungsfall). -/
  | binnenDreiMonaten (ende : Datum)
  /-- § 14 Abs 2 Satz 2: Aufschub bis zur Anerkennung oder rechtskräftigen Entscheidung (Z 1, 2, 5). -/
  | offenBisAnerkennungOderEntscheidung
  /-- § 14 Abs 2 Satz 2: Aufschub bis zur Aufhebung der restriktiven Maßnahme (Z 3). -/
  | offenBisAufhebungMassnahme
  /-- § 14 Abs 2 Satz 2: Aufschub bis zur Bereitstellung der Mittel durch das Herkunftsland (Z 7). -/
  | offenBisMittelHerkunftsland
  /-- § 14 Abs 3: ausgesetzt bis zur Mitteilung der Staatsanwaltschaft oder der Geldwäschemeldestelle. -/
  | ausgesetzt
  deriving DecidableEq, Repr

/-- Die Auszahlungsfrist: Die Aussetzung nach § 14 Abs 3 (Strafverfahren anhängig oder Geldwäschemeldestelle
    informiert) geht allem vor; dann der Aufschubgrund nach § 14 Abs 2; ohne beides gilt § 13 Abs 1. -/
def auszahlungsfrist (feiertage : List Datum) (eintritt : Datum) (aussetzung : Bool)
    (grund : Option Aufschubgrund) : Auszahlungsfrist :=
  if aussetzung then .ausgesetzt
  else match grund with
    | none => .binnenArbeitstagen (plusArbeitstage feiertage 7 eintritt)
    | some .anspruchStrittig => .offenBisAnerkennungOderEntscheidung
    | some .rechtsstreit => .offenBisAnerkennungOderEntscheidung
    | some .zeitlichBegrenzt => .offenBisAnerkennungOderEntscheidung
    | some .restriktiveMassnahmen => .offenBisAufhebungMassnahme
    | some .zweigstelle => .offenBisMittelHerkunftsland
    | some .keineTransaktion24Monate => .binnenDreiMonaten (Datum.plusMonate eintritt 3)
    | some .treuhand => .binnenDreiMonaten (Datum.plusMonate eintritt 3)

/-- Ein Antrag ist nur für die zeitlich begrenzt gedeckten Einlagen (§ 12) erforderlich (§ 13 Abs 3 Satz 1). -/
def antragErforderlich (zeitlichBegrenztGedeckt : Bool) : Bool := zeitlichBegrenztGedeckt

/-- Ergebnis der Prüfung der Antragsfrist nach § 13 Abs 5 ESAEG. -/
inductive Antragsfrist where
  /-- Der Antrag kam binnen zwölf Monaten nach dem Sicherungsfall. -/
  | rechtzeitig
  /-- Der Antrag kam später, die Erstattung darf aber nicht verweigert werden (Einleger war verhindert). -/
  | verspaetetNichtVerweigerbar
  /-- Der Antrag kam später, die Erstattung kann unter Berufung auf die Frist verweigert werden. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- Antragsfrist nach § 13 Abs 5 ESAEG: zwölf Monate ab Eintritt des Sicherungsfalls (Fristende nach `plusMonate`);
    war der Einleger nicht in der Lage, die Forderung rechtzeitig geltend zu machen, darf die Erstattung nicht
    verweigert werden. -/
def antragsfrist (eintritt antrag : Datum) (verhindert : Bool) : Antragsfrist :=
  if Datum.le antrag (Datum.plusMonate eintritt 12) then .rechtzeitig
  else if verhindert then .verspaetetNichtVerweigerbar
  else .verspaetet

/-! ## Identifizierung und Mitgliedschaft -/

/-- Die Einlage ist wegen fehlender Identifizierung nicht ausgenommen (§ 10 Abs 1 Z 6 ESAEG): Die Identität ihres
    Inhabers wurde festgestellt oder die Identifizierung wird binnen zwölf Monaten nach dem Sicherungsfall
    nachgeholt (Fristende nach `plusMonate`). -/
def identitaetKeinAusschluss (identifiziert : Bool) (eintritt nachholung : Option Datum) : Bool :=
  identifiziert ||
    match eintritt, nachholung with
    | some e, some n => Datum.le n (Datum.plusMonate e 12)
    | _, _ => false

/-- Mitgliedschaft eines CRR-Kreditinstituts mit Sitz in Österreich nach § 8 ESAEG. -/
inductive Mitgliedschaft where
  /-- Mitglied der einheitlichen Sicherungseinrichtung (§ 8 Abs 1). -/
  | einheitlicheSicherungseinrichtung
  /-- Mitglied eines anerkannten institutsbezogenen Sicherungssystems (§ 8 Abs 2). -/
  | institutsbezogenesSystem
  /-- Keiner Sicherungseinrichtung angehörig. -/
  | keine
  deriving DecidableEq, Repr

/-- Wirkung auf die Berechtigung zur Entgegennahme von Einlagen (§ 8 Abs 3 ESAEG). Ehrlicher Ergebnistyp: Das ESAEG
    sagt nur, wann die Berechtigung erlischt, nicht, ob sie sonst besteht. -/
inductive Einlagenberechtigung where
  /-- Die Berechtigung (Konzession) zur Entgegennahme von Einlagen erlischt (§ 8 Abs 3). -/
  | erloschen
  /-- Das ESAEG lässt die Berechtigung unberührt (ob sie nach dem BWG besteht, ist hier nicht geprüft). -/
  | unberuehrtVomESAEG
  deriving DecidableEq, Repr

/-- § 8 Abs 3 ESAEG: Gehört ein CRR-Kreditinstitut mit Sitz in Österreich keiner Sicherungseinrichtung an, erlischt
    seine Berechtigung zur Entgegennahme von Einlagen. -/
def einlagenberechtigung (sitzInOesterreich : Bool) (m : Mitgliedschaft) : Einlagenberechtigung :=
  if sitzInOesterreich && m == .keine then .erloschen else .unberuehrtVomESAEG

/-! ## Sätze -/

/-- Ohne Aussetzung und ohne Aufschubgrund gilt die Frist von sieben Arbeitstagen (§ 13 Abs 1); ausgewiesen: Der Satz entfaltet `auszahlungsfrist`. -/
theorem ohne_grund_sieben_arbeitstage (f : List Datum) (d : Datum) :
    auszahlungsfrist f d false none = .binnenArbeitstagen (plusArbeitstage f 7 d) := rfl

/-- Die Aussetzung (§ 14 Abs 3) geht jedem Aufschubgrund vor (Lesart des Modells: Abs 3 sagt „ist auszusetzen“, Abs 2 nur „kann aufgeschoben werden“); ausgewiesen: Der Satz entfaltet die erste Zeile von `auszahlungsfrist`. -/
theorem aussetzung_hat_vorrang (f : List Datum) (d : Datum) (g : Option Aufschubgrund) :
    auszahlungsfrist f d true g = .ausgesetzt := rfl

/-- Nur bei zwei Aufschubgründen steht die Auszahlungsfrist fest: beim Grund keine Transaktion in 24 Monaten (Z 4) und
    offenem Treuhandkonto (Z 6), dann drei Monate nach dem Sicherungsfall. -/
theorem drei_monate_nur_z4_z6 (f : List Datum) (d : Datum) (g : Aufschubgrund) :
    (∃ e, auszahlungsfrist f d false (some g) = .binnenDreiMonaten e) ↔
      (g = .keineTransaktion24Monate ∨ g = .treuhand) := by
  cases g <;> simp [auszahlungsfrist]

/-- Bei Z 4 und Z 6 endet die Frist drei Monate nach dem Sicherungsfall. -/
theorem drei_monate_ende (f : List Datum) (d : Datum) (g : Aufschubgrund)
    (h : g = .keineTransaktion24Monate ∨ g = .treuhand) :
    auszahlungsfrist f d false (some g) = .binnenDreiMonaten (Datum.plusMonate d 3) := by
  rcases h with h | h <;> subst h <;> rfl

/-- Ein Antrag ist nur bei zeitlich begrenzt gedeckten Einlagen erforderlich (§ 13 Abs 3 Satz 1); ausgewiesen: Der Satz
    entfaltet die Definition `antragErforderlich`. -/
theorem antrag_nur_bei_paragraph12 (b : Bool) : antragErforderlich b = true ↔ b = true := Iff.rfl

/-- Die Sicherungseinrichtung darf die Erstattung wegen Fristablaufs nur verweigern, wenn der Einleger nicht verhindert
    war: Ist die Frist abgelaufen und der Einleger verhindert, ist die Verweigerung ausgeschlossen. -/
theorem verhindert_nie_verspaetet (e a : Datum) : antragsfrist e a true ≠ .verspaetet := by
  unfold antragsfrist
  split <;> simp

/-- Wer binnen der Frist beantragt, ist rechtzeitig, unabhängig davon, ob er verhindert war. -/
theorem rechtzeitig_unabhaengig_von_verhinderung (e a : Datum) (h : Datum.le a (Datum.plusMonate e 12) = true)
    (v : Bool) : antragsfrist e a v = .rechtzeitig := by
  unfold antragsfrist
  simp [h]

/-- Fehlt die Mitgliedschaft, erlischt die Berechtigung zur Entgegennahme von Einlagen; ein Institut mit Mitgliedschaft
    in der einheitlichen Sicherungseinrichtung oder in einem institutsbezogenen System behält sie vom ESAEG her. -/
theorem erlischt_nur_ohne_mitgliedschaft (sitz : Bool) (m : Mitgliedschaft) :
    einlagenberechtigung sitz m = .erloschen ↔ (sitz = true ∧ m = .keine) := by
  cases sitz <;> cases m <;> simp [einlagenberechtigung]

/-- Der Sicherungsfall tritt ein, wenn mindestens ein Anlass vorliegt. -/
theorem sicherungsfall_nur_mit_anlass (a : Anlass) :
    sicherungsfallEingetreten a = true ↔
      (a.feststellungFMA = true ∨ a.zahlungseinstellung = true ∨ a.konkursOderGeschaeftsaufsicht = true) := by
  unfold sicherungsfallEingetreten
  simp [Bool.or_eq_true, or_assoc]

/-! ## Beispiele -/

/-- Sicherungsfall am Mittwoch, 9. Dezember 2026: sieben Arbeitstage später ist der Freitag, 18. Dezember 2026
    (10., 11., 14., 15., 16., 17., 18. Dezember). Der Tag des Sicherungsfalls zählt nicht mit. -/
theorem beispiel_sieben_arbeitstage :
    Datum.wochentag ⟨2026, 12, 9⟩ = 2 ∧
    plusArbeitstage [] 7 ⟨2026, 12, 9⟩ = ⟨2026, 12, 18⟩ ∧
    Datum.wochentag ⟨2026, 12, 18⟩ = 4 := by
  decide

/-- Sicherungsfall am Montag, 21. Dezember 2026: Ohne Feiertagsliste endet die Frist am 30. Dezember, mit dem 25. Dezember
    (Weihnachten) als Feiertag am 31. Dezember 2026. -/
theorem beispiel_feiertag_verschiebt :
    plusArbeitstage [] 7 ⟨2026, 12, 21⟩ = ⟨2026, 12, 30⟩ ∧
    plusArbeitstage [⟨2026, 12, 25⟩] 7 ⟨2026, 12, 21⟩ = ⟨2026, 12, 31⟩ := by
  decide

/-- Fällt der Sicherungsfall auf einen Freitag, zählt der folgende Montag als erster Arbeitstag: Sicherungsfall Freitag,
    11. Dezember 2026, ein Arbeitstag später ist Montag, 14. Dezember 2026. -/
theorem beispiel_freitag_montag :
    plusArbeitstage [] 1 ⟨2026, 12, 11⟩ = ⟨2026, 12, 14⟩ := by
  decide

/-- Fünf Arbeitstage für die Feststellung der FMA (§ 9 Z 1): erstmals festgestellt am Montag, 14. Dezember 2026, spätestens
    am Montag, 21. Dezember 2026. -/
theorem beispiel_feststellungsfrist :
    feststellungSpaetestens [] ⟨2026, 12, 14⟩ = ⟨2026, 12, 21⟩ := by
  decide

/-- Jeder Ausgang der Auszahlungsfrist kommt vor (Nicht-Leerheit): Frist, drei Monate, offen, ausgesetzt. -/
theorem beispiel_alle_ausgaenge :
    auszahlungsfrist [] ⟨2026, 12, 9⟩ false none = .binnenArbeitstagen ⟨2026, 12, 18⟩ ∧
    auszahlungsfrist [] ⟨2026, 12, 9⟩ false (some .treuhand) = .binnenDreiMonaten ⟨2027, 3, 9⟩ ∧
    auszahlungsfrist [] ⟨2026, 12, 9⟩ false (some .rechtsstreit) = .offenBisAnerkennungOderEntscheidung ∧
    auszahlungsfrist [] ⟨2026, 12, 9⟩ false (some .restriktiveMassnahmen) = .offenBisAufhebungMassnahme ∧
    auszahlungsfrist [] ⟨2026, 12, 9⟩ false (some .zweigstelle) = .offenBisMittelHerkunftsland ∧
    auszahlungsfrist [] ⟨2026, 12, 9⟩ true (some .rechtsstreit) = .ausgesetzt := by
  decide

/-- Antragsfrist des § 13 Abs 5: Sicherungsfall am 9. Dezember 2026, Antrag am 9. Dezember 2027 noch rechtzeitig, am
    10. Dezember 2027 verspätet, aber nicht verweigerbar, wenn der Einleger verhindert war. -/
theorem antrag_nach_frist :
    antragsfrist ⟨2026, 12, 9⟩ ⟨2027, 12, 9⟩ false = .rechtzeitig ∧
    antragsfrist ⟨2026, 12, 9⟩ ⟨2027, 12, 10⟩ true = .verspaetetNichtVerweigerbar ∧
    antragsfrist ⟨2026, 12, 9⟩ ⟨2027, 12, 10⟩ false = .verspaetet := by
  decide

/-- Eine nie identifizierte Einlage bleibt erstattungsfähig, wenn die Identifizierung binnen zwölf Monaten nach dem
    Sicherungsfall (9. Dezember 2026) nachgeholt wird (bis 9. Dezember 2027), sonst nicht. -/
theorem identifizierung_nachholen_beispiel :
    identitaetKeinAusschluss false (some ⟨2026, 12, 9⟩) (some ⟨2027, 6, 1⟩) = true ∧
    identitaetKeinAusschluss false (some ⟨2026, 12, 9⟩) (some ⟨2027, 12, 10⟩) = false ∧
    identitaetKeinAusschluss false (some ⟨2026, 12, 9⟩) none = false ∧
    identitaetKeinAusschluss true none none = true := by
  decide

/-- Beide Ausgänge der Mitgliedschaft kommen vor: ohne Mitgliedschaft erlischt die Berechtigung, mit ihr nicht. -/
theorem beispiel_mitgliedschaft :
    einlagenberechtigung true .keine = .erloschen ∧
    einlagenberechtigung true .einheitlicheSicherungseinrichtung = .unberuehrtVomESAEG := by
  decide

end AustrianLawLean.ESAEG.Erstattung
