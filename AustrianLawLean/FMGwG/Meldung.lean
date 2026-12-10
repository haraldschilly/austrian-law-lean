import AustrianLawLean.ESAEG.Erstattung

/-!
# Geldwäsche: Verdachtsmeldung, Nichtabwicklung und Sparbuch-Sperre (§§ 16, 17 FM-GwG, § 41 BWG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Finanzmarkt-Geldwäschegesetz (FM-GwG),
Gesetzesnummer `20009769`: § 16 (`NOR40234457`), § 17 (`NOR40189678`); Bankwesengesetz (BWG), Gesetzesnummer `10004827`:
§ 41 (`NOR40189826`). Eine kundgemachte künftige Fassung gibt es für diese Paragraphen nicht (Abfrage mit
`--datum 2029-06-01`: dieselben Dokumentnummern).

Zitate:
* **§ 16 Abs 1 FM-GwG:** „Die Verpflichteten haben unverzüglich von sich aus mittels einer Verdachtsmeldung die
  Geldwäschemeldestelle zu informieren, wenn sie Kenntnis davon erhalten, den Verdacht oder berechtigten Grund zu der Annahme
  haben, dass 1. eine versuchte, bevorstehende, laufende oder bereits erfolgte Transaktion im Zusammenhang mit
  Vermögensbestandteilen, die aus einer in § 165 StGB aufgezählten strafbaren Handlung herrühren […], steht, 2. ein
  Vermögensbestandteil aus einer in § 165 StGB aufgezählten strafbaren Handlung herrührt […], 3. der Kunde der Verpflichtung zur
  Offenlegung von Treuhandbeziehungen gemäß § 6 Abs. 3 zuwidergehandelt hat oder 4. die versuchte, bevorstehende, laufende oder
  bereits erfolgte Transaktion oder der Vermögensbestandteil im Zusammenhang mit einer kriminellen Organisation gemäß § 278a StGB,
  einer terroristischen Vereinigung gemäß § 278b StGB, einer terroristischen Straftat gemäß § 278c StGB oder der
  Terrorismusfinanzierung gemäß § 278d StGB steht.“
* **§ 16 Abs 3 FM-GwG:** „Kreditinstitute haben die Geldwäschemeldestelle unverzüglich von allen Anträgen auf Auszahlungen von
  Spareinlagen in Kenntnis zu setzen, wenn 1. für die Spareinlage noch keine Identitätsfeststellung gemäß § 6 Abs. 1 erfolgt ist und
  2. die Auszahlung von einer Spareinlage erfolgen soll, deren Guthabensstand mindestens 15 000 Euro oder Euro-Gegenwert beträgt.
  Auszahlungen von solchen Spareinlagen dürfen erst nach Ablauf von sieben Kalendertagen ab dem Auszahlungsantrag erfolgen, es sei
  denn, dass die Geldwäschemeldestelle gemäß § 17 Abs. 4 eine längere Frist anordnet.“
* **§ 17 Abs 1 FM-GwG:** „Die Verpflichteten haben nach Abgabe einer Verdachtsmeldung (§ 16 Abs. 1) jede weitere Abwicklung von
  diesbezüglichen Transaktionen zu unterlassen und allen weiteren besonderen Anweisungen der Geldwäschemeldestelle Folge zu
  leisten.“
* **§ 17 Abs 2 FM-GwG:** „Falls eine Unterlassung der Abwicklung der in Abs. 1 genannten Transaktionen nicht möglich ist oder die
  Unterlassung oder Verzögerung die Verfolgung der Nutznießer einer verdächtigen Transaktion behindern könnte, haben die
  Verpflichteten die Verdachtsmeldung (§ 16 Abs. 1) an die Geldwäschemeldestelle umgehend im Anschluss daran abzugeben. Im Zweifel
  dürfen Aufträge über Geldeingänge durchgeführt werden und sind Aufträge über Geldausgänge zu unterlassen.“
* **§ 17 Abs 3 FM-GwG:** „Die Verpflichteten sind berechtigt, von der Geldwäschemeldestelle zu verlangen, dass diese entscheidet,
  ob gegen die unverzügliche Abwicklung einer Transaktion Bedenken bestehen; äußert sich die Geldwäschemeldestelle bis zum Ende des
  folgenden Bankarbeitstages nicht, so darf die Transaktion unverzüglich abgewickelt werden.“
* **§ 17 Abs 4 Satz 1 und 3 FM-GwG:** „Die Geldwäschemeldestelle ist ermächtigt anzuordnen, dass eine laufende oder bevorstehende
  Transaktion, die gemäß § 16 Abs. 1 meldepflichtig ist, unterbleibt oder vorläufig aufgeschoben wird und dass Aufträge des Kunden
  über Geldausgänge nur mit Zustimmung der Geldwäschemeldestelle durchgeführt werden dürfen.“ […] „Der Kunde ist ebenfalls zu
  verständigen, wobei die Verständigung des Kunden längstens für fünf Bankarbeitstage aufgeschoben werden kann, wenn diese ansonsten
  die Verfolgung der Begünstigten einer verdächtigen Transaktion behindern könnte.“
* **§ 17 Abs 5 Satz 2 FM-GwG:** „Die Anordnung tritt im Übrigen außer Kraft, 1. wenn seit ihrer Erlassung sechs Monate vergangen
  sind oder 2. sobald das Gericht über einen Antrag auf Beschlagnahme gemäß § 109 Z 2 und § 115 Abs. 1 Z 3 StPO rechtskräftig
  entschieden hat.“
* **§ 41 Abs 1 BWG:** „Kredit- und Finanzinstitute haben Meldungen an die Geldwäschemeldestelle zu erstatten, soweit dies in § 16
  Abs. 1 und 3 FM-GwG festgelegt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FM-GwG §16" --gericht Vwgh --text` (3 Treffer, alle zu § 16 Abs 2, dem Auskunftsverlangen).
* **VwGH Ro 2016/01/0013 (ECLI:AT:VWGH:2018:RO2016010013.J06):** „Der Aufforderung zur Auskunftserteilung nach § 41
  Abs. 2 BWG idF BGBl. I Nr. 159/2015 (bzw. nunmehr nach § 41 Abs. 2 BWG iVm § 16 Abs. 2 Fm-GWG) kommt keine Bescheidqualität zu.“
  Das betrifft das Auskunftsverlangen (Abs 2), nicht die Verdachtsmeldung und die Sperre (Abs 1 und 3, § 17); das Modell rechnet
  das Auskunftsverlangen nicht. Zur Meldepflicht des Abs 1 und zur Sparbuchsperre des Abs 3 wurde keine Entscheidung gefunden.

## Befunde

* **Meldepflicht nur bei Verdacht oder berechtigtem Grund (`meldepflicht_nur_bei_verdachtsgrund`):** Die Verdachtsmeldung ist
  unverzüglich zu erstatten, wenn einer der vier Gründe des § 16 Abs 1 vorliegt; ohne Grund besteht keine Pflicht.
* **Sparbuch ohne Identifizierung (`sparbuch_beispiel`, `sparbuch_identifiziert_keine_sperre`, `sparbuch_unter_schwelle_keine_sperre`):** Wer von einem
  nicht identifizierten Sparbuch mit mindestens 15 000 Euro Guthaben eine Auszahlung beantragt, löst eine Meldung an die
  Geldwäschemeldestelle aus; ausgezahlt wird frühestens nach Ablauf von sieben Kalendertagen: Antrag am Mittwoch, 9. Dezember 2026, Auszahlung
  frühestens am Donnerstag, 17. Dezember 2026 (im Modell). Mit Identifizierung oder unter 15 000 Euro gibt es weder Meldung noch Sperre.
  Ordnet die Geldwäschemeldestelle eine längere Frist an, gilt diese (`sparbuch_laengere_frist`).
* **Zweifel zugunsten des Geldeingangs (`zweifel_geldeingang_geldausgang`):** Ist eine Unterlassung nicht möglich und besteht Zweifel, dürfen Aufträge über Geldeingänge
  durchgeführt werden, Aufträge über Geldausgänge sind zu unterlassen.
* **Anfrage an die Geldwäschemeldestelle (`beispiel_bankarbeitstag`):** Schweigt die Geldwäschemeldestelle bis zum Ende des folgenden Bankarbeitstages, darf die
  Transaktion abgewickelt werden: Anfrage am Freitag, 11. Dezember 2026, Ende am Montag, 14. Dezember 2026.
* **Anordnung sechs Monate (`beispiel_anordnung`):** Die Anordnung der Geldwäschemeldestelle tritt außer Kraft, wenn seit ihrer Erlassung sechs Monate vergangen sind (Erlassung 9. Dezember 2026: wirksam
  bis einschließlich 9. Juni 2027, außer Kraft ab 10. Juni 2027, im Modell), früher mit der rechtskräftigen Entscheidung des Gerichts über die Beschlagnahme.
* **Ausgewiesen:** `meldepflicht_nur_bei_verdachtsgrund`, `sparbuch_identifiziert_keine_sperre`, `sparbuch_unter_schwelle_keine_sperre` und `unterlassen_wenn_moeglich` entfalten die Definitionen; die Aussage steckt in der Übersetzung des Wortlauts.

**Annahmen:** „Bankarbeitstag“ erklärt das FM-GwG nicht; das Modell nimmt Montag bis Freitag ohne gesetzliche Feiertage an (`ESAEG.Erstattung.plusArbeitstage`; Lesart). Issue #141, teilweise: Das FM-GwG, das BWG (§ 76 Abs 6 und 7 verwenden den Begriff ebenfalls) und das KMG (§ 6) erklären „Bankarbeitstag“ nicht; keine Rechtsprechung dazu im RIS gefunden.
„Nach Ablauf von sieben Kalendertagen ab dem Auszahlungsantrag“ ist so gerechnet, dass der Tag des Antrags nicht mitzählt und die Auszahlung am Tag nach dem siebenten Kalendertag
frühestens möglich ist (Lesart; das FM-GwG ordnet keine Fristregel an, keine Rechtsprechung gefunden). „Seit ihrer Erlassung sechs Monate vergangen sind“: Die Frist endet mit dem Tag
gleicher Zahl sechs Monate nach der Erlassung (`Grundlagen.Datum.plusMonate`; der Erlassungstag zählt nicht mit, wie bei den sieben Kalendertagen), die Anordnung ist am
Tag danach außer Kraft (Lesart). Der Aufschub der Kundenverständigung (Abs 4 Satz 3) zählt vom Tag der Anordnung (Lesart).

## Nicht modelliert

* Der Inhalt und die Form der Verdachtsmeldung (§ 16 Abs 1 Satz 2), das Auskunftsverlangen (Abs 2, § 41 Abs 2 BWG), die Datenverarbeitung durch die Geldwäschemeldestelle (Abs 5 bis 6),
  die Beschwerde des Kunden an das Verwaltungsgericht (§ 17 Abs 4 Satz 4) und die Verständigung der Staatsanwaltschaft (Abs 4 Satz 2).
* Ob ein Verdacht oder berechtigter Grund besteht (Wertung des Verpflichteten, Parameter) und ob die Unterlassung „möglich“ ist oder die Verfolgung „behindern könnte“
  (Parameter `unterlassungMoeglich`).
* Das Verbot der Informationsweitergabe (§ 20) und die Strafen (§§ 34, 35).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FMGwG.Meldung

open Grundlagen
open Grundlagen.Datum
open ESAEG.Erstattung

/-- Schwelle des Guthabens, ab der ein nicht identifiziertes Sparbuch die Meldung nach § 16 Abs 3 FM-GwG auslöst:
    15 000 Euro, in Cent. -/
def sparbuchSchwelleCent : Nat := 1500000

/-- Die vier Gründe der Verdachtsmeldung nach § 16 Abs 1 Z 1 bis 4 FM-GwG (jeweils: Kenntnis, Verdacht oder berechtigter Grund zur
    Annahme). -/
structure Verdachtsgrund where
  /-- Z 1: Transaktion im Zusammenhang mit Vermögensbestandteilen aus einer Vortat nach § 165 StGB. -/
  transaktionMitVortat : Bool
  /-- Z 2: Ein Vermögensbestandteil rührt aus einer Vortat nach § 165 StGB her. -/
  vermoegenAusVortat : Bool
  /-- Z 3: Der Kunde hat die Pflicht zur Offenlegung von Treuhandbeziehungen verletzt (§ 6 Abs 3). -/
  treuhandNichtOffengelegt : Bool
  /-- Z 4: Zusammenhang mit einer kriminellen Organisation, terroristischen Vereinigung, Straftat oder Terrorismusfinanzierung. -/
  terrorismusOderOrganisation : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Meldepflicht nach § 16 Abs 1. -/
inductive Meldepflicht where
  /-- Die Verdachtsmeldung ist unverzüglich von sich aus zu erstatten. -/
  | meldenUnverzueglich
  /-- Kein Grund des § 16 Abs 1 liegt vor. -/
  | keineMeldepflicht
  deriving DecidableEq, Repr

/-- Meldepflicht nach § 16 Abs 1 FM-GwG: Sie besteht, wenn einer der vier Gründe vorliegt. -/
def meldepflicht (g : Verdachtsgrund) : Meldepflicht :=
  if g.transaktionMitVortat || g.vermoegenAusVortat || g.treuhandNichtOffengelegt || g.terrorismusOderOrganisation
  then .meldenUnverzueglich else .keineMeldepflicht

/-- Richtung eines Auftrags (§ 17 Abs 2 Satz 2). -/
inductive Richtung where
  /-- Auftrag über einen Geldeingang. -/
  | geldeingang
  /-- Auftrag über einen Geldausgang. -/
  | geldausgang
  deriving DecidableEq, Repr

/-- Wie ist mit der verdächtigen Transaktion nach der Meldung umzugehen? -/
inductive Abwicklung where
  /-- § 17 Abs 1: jede weitere Abwicklung unterlassen und den Anweisungen der Geldwäschemeldestelle folgen. -/
  | unterlassen
  /-- § 17 Abs 2 Satz 1: Die Transaktion wird abgewickelt; die Verdachtsmeldung ist umgehend im Anschluss abzugeben. -/
  | abwickelnUndUmgehendMelden
  deriving DecidableEq, Repr

/-- Abwicklung nach § 17 Abs 1 und 2 FM-GwG: Ist die Unterlassung möglich und behindert sie die Verfolgung nicht
    (`unterlassungMoeglich`), ist zu unterlassen. Sonst ist die Meldung umgehend im Anschluss abzugeben; im Zweifel (`zweifel`) dürfen
    Aufträge über Geldeingänge durchgeführt werden und sind Aufträge über Geldausgänge zu unterlassen. -/
def abwicklung (unterlassungMoeglich zweifel : Bool) (r : Richtung) : Abwicklung :=
  if unterlassungMoeglich then .unterlassen
  else if zweifel then
    match r with
    | .geldeingang => .abwickelnUndUmgehendMelden
    | .geldausgang => .unterlassen
  else .abwickelnUndUmgehendMelden

/-- Das Datum des folgenden Bankarbeitstages nach § 17 Abs 3 FM-GwG (als Arbeitstag mit `plusArbeitstage` gerechnet): Bis zum Ende dieses Tages
    kann sich die Geldwäschemeldestelle äußern; schweigt sie, darf die Transaktion erst nach dem Ende dieses Tages abgewickelt werden. -/
def bankarbeitstagNachAnfrage (feiertage : List Datum) (anfrage : Datum) : Datum := plusArbeitstage feiertage 1 anfrage

/-- Der Tag, ab dem eine Anordnung nach § 17 Abs 4 FM-GwG nach § 17 Abs 5 Z 1 außer Kraft ist: Die sechs Monate seit der Erlassung enden mit dem Tag gleicher
    Zahl (`plusMonate`, der Erlassungstag zählt nicht mit); außer Kraft ist die Anordnung am Tag danach. -/
def anordnungAusserKraftAb (erlassen : Datum) : Datum := Datum.folgetag (Datum.plusMonate erlassen 6)

/-- Ist die Anordnung am Tag `heute` wegen Zeitablaufs (sechs Monate) noch wirksam? Die Gründe des Abs 5 Z 2 und Satz 1 sind nicht
    modelliert. -/
def anordnungWirksam (erlassen heute : Datum) : Bool := Datum.lt heute (anordnungAusserKraftAb erlassen)

/-- Der späteste Tag, bis zu dem die Verständigung des Kunden aufgeschoben werden kann (§ 17 Abs 4 Satz 3): fünf Bankarbeitstage
    (vom Tag der Anordnung gezählt, Annahme). -/
def kundenverstaendigungSpaetestens (feiertage : List Datum) (anordnung : Datum) : Datum := plusArbeitstage feiertage 5 anordnung

/-- Was gilt für die Auszahlung von einer Spareinlage? Ehrlicher Ergebnistyp: Mit Meldung und Sperre bis zu einem Datum, ohne beides
    freie Auszahlung (soweit nicht andere Vorschriften entgegenstehen). -/
inductive Sparauszahlung where
  /-- § 16 Abs 3 nicht anwendbar: weder Meldung noch Sperre aus dieser Vorschrift. -/
  | keineMeldungKeineSperre
  /-- Meldung an die Geldwäschemeldestelle; Auszahlung frühestens an diesem Tag. -/
  | meldenAuszahlungFruehestens (tag : Datum)
  deriving DecidableEq, Repr

/-- § 16 Abs 3 FM-GwG: Meldung und Sperre für Auszahlungsanträge von Spareinlagen, für die noch keine Identitätsfeststellung erfolgt ist
    und deren Guthabenstand mindestens 15 000 Euro beträgt. Die Auszahlung darf erst nach Ablauf von sieben Kalendertagen ab dem
    Antrag erfolgen (frühestens am achten Tag), es sei denn, die Geldwäschemeldestelle ordnet nach § 17 Abs 4 eine längere Frist an
    (`laengereFristTage`: so viele Kalendertage ab dem Antrag). -/
def sparauszahlung (identifiziert : Bool) (guthabenCent : Nat) (antrag : Datum) (laengereFristTage : Option Nat) : Sparauszahlung :=
  if !identifiziert && decide (sparbuchSchwelleCent ≤ guthabenCent) then
    match laengereFristTage with
    | none => .meldenAuszahlungFruehestens (Datum.folgetag (Datum.plusTage antrag 7))
    | some n => .meldenAuszahlungFruehestens (Datum.folgetag (Datum.plusTage antrag (max 7 n)))
  else .keineMeldungKeineSperre

/-! ## Sätze -/

/-- Die Meldepflicht besteht genau dann, wenn einer der vier Gründe des § 16 Abs 1 vorliegt. -/
theorem meldepflicht_nur_bei_verdachtsgrund (g : Verdachtsgrund) :
    meldepflicht g = .meldenUnverzueglich ↔
      (g.transaktionMitVortat = true ∨ g.vermoegenAusVortat = true ∨ g.treuhandNichtOffengelegt = true ∨
        g.terrorismusOderOrganisation = true) := by
  obtain ⟨a, b, c, d⟩ := g
  cases a <;> cases b <;> cases c <;> cases d <;> simp [meldepflicht]

/-- Ein identifiziertes Sparbuch löst keine Meldung und keine Sperre aus (§ 16 Abs 3 Z 1). -/
theorem sparbuch_identifiziert_keine_sperre (g : Nat) (a : Datum) (l : Option Nat) :
    sparauszahlung true g a l = .keineMeldungKeineSperre := by
  simp [sparauszahlung]

/-- Ein Sparbuch unter 15 000 Euro löst auch ohne Identifizierung keine Meldung und keine Sperre aus (§ 16 Abs 3 Z 2). -/
theorem sparbuch_unter_schwelle_keine_sperre (g : Nat) (h : g < 1500000) (a : Datum) (l : Option Nat) (i : Bool) :
    sparauszahlung i g a l = .keineMeldungKeineSperre := by
  have h' : ¬ (sparbuchSchwelleCent ≤ g) := by unfold sparbuchSchwelleCent; omega
  simp [sparauszahlung, h']

set_option maxRecDepth 8192 in
/-- Antrag am Mittwoch, 9. Dezember 2026, nicht identifiziertes Sparbuch mit 20 000 Euro: Meldung, Auszahlung frühestens am
    Donnerstag, 17. Dezember 2026. -/
theorem sparbuch_beispiel :
    sparauszahlung false 2000000 ⟨2026, 12, 9⟩ none = .meldenAuszahlungFruehestens ⟨2026, 12, 17⟩ ∧
    Datum.wochentag ⟨2026, 12, 17⟩ = 3 := by
  decide

set_option maxRecDepth 8192 in
/-- Ordnet die Geldwäschemeldestelle eine längere Frist an (hier 30 Kalendertage), gilt diese; eine kürzere Anordnung (3 Tage) verkürzt die
    gesetzlichen sieben Tage nicht. -/
theorem sparbuch_laengere_frist :
    sparauszahlung false 2000000 ⟨2026, 12, 9⟩ (some 30) = .meldenAuszahlungFruehestens ⟨2027, 1, 9⟩ ∧
    sparauszahlung false 2000000 ⟨2026, 12, 9⟩ (some 3) = .meldenAuszahlungFruehestens ⟨2026, 12, 17⟩ := by
  decide

set_option maxRecDepth 8192 in
/-- Die Schwelle ist inklusive: genau 15 000 Euro lösen aus, 14 999,99 Euro nicht. -/
theorem sparbuch_schwelle_inklusive :
    sparauszahlung false 1500000 ⟨2026, 12, 9⟩ none = .meldenAuszahlungFruehestens ⟨2026, 12, 17⟩ ∧
    sparauszahlung false 1499999 ⟨2026, 12, 9⟩ none = .keineMeldungKeineSperre := by
  decide

/-- Ist die Unterlassung möglich, ist zu unterlassen, gleich ob Geldeingang oder Geldausgang und gleich ob Zweifel besteht; ausgewiesen: Der Satz entfaltet die erste Zeile von `abwicklung`. -/
theorem unterlassen_wenn_moeglich (z : Bool) (r : Richtung) : abwicklung true z r = .unterlassen := rfl

/-- Im Zweifel dürfen Aufträge über Geldeingänge durchgeführt werden, Aufträge über Geldausgänge sind zu unterlassen
    (§ 17 Abs 2 Satz 2), wenn eine Unterlassung nicht möglich ist. -/
theorem zweifel_geldeingang_geldausgang :
    abwicklung false true .geldeingang = .abwickelnUndUmgehendMelden ∧
    abwicklung false true .geldausgang = .unterlassen ∧
    abwicklung false false .geldausgang = .abwickelnUndUmgehendMelden ∧
    abwicklung true false .geldeingang = .unterlassen := by
  decide

/-- Anfrage am Freitag, 11. Dezember 2026: Ende des folgenden Bankarbeitstages ist Montag, 14. Dezember 2026; mit dem
    14. Dezember als Feiertag Dienstag, 15. Dezember 2026. -/
theorem beispiel_bankarbeitstag :
    Datum.wochentag ⟨2026, 12, 11⟩ = 4 ∧
    bankarbeitstagNachAnfrage [] ⟨2026, 12, 11⟩ = ⟨2026, 12, 14⟩ ∧
    bankarbeitstagNachAnfrage [⟨2026, 12, 14⟩] ⟨2026, 12, 11⟩ = ⟨2026, 12, 15⟩ := by
  decide

/-- Erlassung der Anordnung am 9. Dezember 2026: am 9. Juni 2027 noch wirksam, ab 10. Juni 2027 außer Kraft. -/
theorem beispiel_anordnung :
    anordnungWirksam ⟨2026, 12, 9⟩ ⟨2027, 6, 9⟩ = true ∧
    anordnungWirksam ⟨2026, 12, 9⟩ ⟨2027, 6, 10⟩ = false ∧
    anordnungAusserKraftAb ⟨2026, 12, 9⟩ = ⟨2027, 6, 10⟩ := by
  decide

/-- Aufschub der Verständigung des Kunden: Anordnung am Montag, 14. Dezember 2026, längstens bis Montag, 21. Dezember 2026
    (fünf Bankarbeitstage). -/
theorem beispiel_kundenverstaendigung :
    kundenverstaendigungSpaetestens [] ⟨2026, 12, 14⟩ = ⟨2026, 12, 21⟩ := by
  decide

/-- Beide Ausgänge der Meldepflicht kommen vor. -/
theorem beispiel_meldepflicht :
    meldepflicht ⟨true, false, false, false⟩ = .meldenUnverzueglich ∧
    meldepflicht ⟨false, false, false, false⟩ = .keineMeldepflicht := by
  decide

end AustrianLawLean.FMGwG.Meldung
