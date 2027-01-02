import AustrianLawLean.EisbG.Genehmigung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betrieb: Prüfung, Betriebsleiter, Eisenbahnbedienstete, Unfallmeldung und Bauverbotsbereich (§§ 19a, 19c, 21, 21b, 40, 42, 43 EisbG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Eisenbahngesetz 1957 (EisbG), Gesetzesnummer 10011302: § 19a (`NOR40263664`),
§ 19c (`NOR40151271`), § 21 (`NOR40263665`), § 21b (`NOR40228450`), § 40 (`NOR40228480`), § 42 (`NOR40078999`), § 43 (`NOR40079000`). Eine künftige
Fassung dieser Bestimmungen (Kundmachung nach dem 9. Dezember 2026, Inkrafttreten ab 1. Jänner 2027) hat das RIS am 10. Dezember 2026 nicht ausgewiesen
(Abfrage mit Fassungsdatum 1. Juni 2027: dieselben Dokumentnummern für alle hier zitierten Bestimmungen).

Zitate:
* **§ 19a Abs 1 Satz 1 EisbG:** „Eisenbahnunternehmen, die über kein zertifiziertes oder genehmigtes Sicherheitsmanagementsystem im Sinne des 11. Teiles
  verfügen, haben in einem Zeitraum von jeweils fünf Jahren regelmäßig wiederkehrend prüfen zu lassen, ob Eisenbahnanlagen, Betriebsmittel einschließlich
  der Schienenfahrzeuge und sonstiges Zugehör den Bestimmungen dieses Bundesgesetzes, den auf Grund dieses Bundesgesetzes erlassenen Verordnungen und den
  auf Grund dieses Bundesgesetzes erlassenen eisenbahnrechtlichen Baugenehmigungs-, Bauartgenehmigungs- und Betriebsbewilligungsbescheiden noch
  entsprechen.“
* **§ 19c EisbG:** „Das Eisenbahnunternehmen ist verpflichtet, Unfälle und Störungen, die beim Betrieb einer öffentlichen Eisenbahn oder einer Anschlussbahn,
  beim Betrieb von Schienenfahrzeugen auf einer öffentlichen Eisenbahn oder einer Anschlussbahn oder beim Verkehr auf einer öffentlichen Eisenbahn oder einer
  Anschlussbahn auftreten, unverzüglich der Sicherheitsuntersuchungsstelle des Bundes zu melden.“ (Satz 1)
* **§ 21 Abs 1 EisbG:** „Ein zum Bau und zum Betrieb von Eisenbahnen berechtigtes Eisenbahnunternehmen hat einen Betriebsleiter zu bestellen, der für die
  Sicherheit und Ordnung des Betriebes der Eisenbahn einschließlich der Eisenbahnanlagen, Betriebsmittel und des sonstigen Zugehörs sowie des Betriebes von
  Schienenfahrzeugen auf der Eisenbahn verantwortlich ist.“
* **§ 21 Abs 2 EisbG:** „Ein zur Erbringung von Eisenbahnverkehrsdiensten auf Eisenbahnen berechtigtes Eisenbahnunternehmen hat einen Betriebsleiter zu bestellen, der für die
  Sicherheit und Ordnung des Betriebes der Eisenbahnanlagen, Betriebsmittel und des sonstigen Zugehörs und des Betriebes von Schienenfahrzeugen auf Eisenbahnen verantwortlich ist.“
* **§ 21 Abs 4 und 5 EisbG:** „(4) Für den Betriebsleiter ist zumindest ein Stellvertreter zu bestellen. (5) Abs. 1 bis 4 gilt nicht für ausschließlich zum Bau
  und zum Betrieb von sowie zur Erbringung von Eisenbahnverkehrsdiensten auf Anschlussbahnen ohne Eigenbetrieb berechtigte Eisenbahnunternehmen.“
* **§ 21 Abs 6 Satz 1 und 2 EisbG:** „Die Bestellung des Betriebsleiters und seines Stellvertreters bedarf der Genehmigung der Behörde. Die Genehmigung ist zu
  erteilen, wenn weder hinsichtlich der Verlässlichkeit noch der Eignung Bedenken bestehen.“
* **§ 21 Abs 7 EisbG:** „Die Bestellung des Betriebsleiters und seines Stellvertreters bedarf abweichend von Abs. 6 für Eisenbahnunternehmen, die ausschließlich
  zum Bau und zum Betrieb von sowie zur Erbringung von Eisenbahnverkehrsdiensten auf Anschlussbahnen mit Eigenbetrieb mittels sonstiger Verschubeinrichtungen
  berechtigt sind, keiner Genehmigung der Behörde.“
* **§ 21 Abs 9 EisbG:** „Die Abs. 1 bis 8 gelten nicht: 1. für Eisenbahnverkehrsunternehmen, die Inhaber einer einheitlichen Sicherheitsbescheinigung sind; 2. für
  Eisenbahninfrastrukturunternehmen, die Inhaber einer Sicherheitsgenehmigung sind; und 3. für sonstige Eisenbahnunternehmen, die ohne gesetzliche Verpflichtung
  hiezu ein Sicherheitsmanagementsystem eingeführt haben, solange eine aufrechte Zertifizierung dieses Sicherheitsmanagementsystems durch eine gemäß dem
  Akkreditierungsgesetz 2012, BGBl. I Nr. 28/2012, entsprechend akkreditierte Konformitätsbewertungsstelle vorliegt.“
* **§ 21b Abs 1 und 2 EisbG:** „(1) Das selbständige Führen und Bedienen eines Triebfahrzeuges auf Eisenbahnen in einem durch Medikamente, Alkohol oder Suchtmittel
  sowie durch Krankheit beeinträchtigten Zustand oder in einer hiefür sonst nicht geeigneten körperlichen oder geistigen Verfassung ist verboten. (2) Während des
  selbständigen Bedienens und Führens eines Triebfahrzeuges auf Eisenbahnen ist die Einnahme von Alkohol, Suchtmittel oder die körperliche und geistige Verfassung
  beeinträchtigenden Medikamenten verboten.“
* **§ 21b Abs 3 EisbG:** „Triebfahrzeugführer und andere Betriebsbedienstete, die unmittelbar Zeugen eines Unfalls werden, bei dem eine Person getötet oder
  augenscheinlich schwer verletzt wird und welcher sich in direkten Zusammenhang mit ihrer Tätigkeit ereignet, sind für einen Zeitraum von 72 Stunden, gerechnet
  ab dem Zeitpunkt, ab denen ihnen bei einem Unfallereignis keine mit dem Unfall in Zusammenhang stehenden Aufgaben mehr zukommen, von jeglicher Arbeitsleistung
  freizustellen. Dabei ist dem Bediensteten jedenfalls eine notfallpsychologische Betreuung durch hierfür geschulte interne oder externe Kräfte anzubieten. Von der
  Freistellung dieser Betriebsbediensteten kann abgesehen werden, wenn durch die hierfür geschulten internen oder externen Kräfte festgestellt wird, dass ihre
  psychologische und medizinische Eignung für die Ausübung ihrer Tätigkeit weiterhin besteht.“
* **§ 40 Abs 1 und 2 EisbG:** „(1) Der Bundesminister für Verkehr, Innovation und Technologie hat Personen, wenn sie die im Abs. 2 bezeichneten Erfordernisse
  erfüllen und hinsichtlich ihrer Verlässlichkeit und Eignung keine Bedenken bestehen, auf Antrag eines Eisenbahnunternehmens in einem nach eisenbahntechnischen
  Fachgebieten unterteilten Verzeichnis zu führen. […] (2) Im Abs. 1 angeführte Personen haben Eisenbahnbedienstete zu sein und folgende Erfordernisse zu erfüllen:
  1. die Vollendung des für das in Betracht kommende Fachgebiet vorgesehenen Studiums an einer Universität oder Fachhochschule; 2. die praktische Betätigung im
  Eisenbahndienst bei einem inländischen Eisenbahnunternehmen, das zum Bau und zum Betrieb einer öffentlichen Eisenbahn oder zur Erbringung von
  Eisenbahnverkehrsdiensten auf öffentlichen Eisenbahnen berechtigt ist, in der Dauer von mindestens sieben Jahren, davon drei Jahre in dem Fachgebiet, in dem die
  Person verwendet werden soll, […] 3. die Kenntnis der für das Fachgebiet in Betracht kommenden Rechtsvorschriften.“
* **§ 40 Abs 3 Satz 1 EisbG:** „Von den Erfordernissen gemäß Abs. 2 Z 1 und 2 kann Abstand genommen werden, wenn der Nachweis der Befähigung auf andere Weise
  erbracht wird.“
* **§ 40 Abs 4 EisbG** (Einleitung, Z 1 und 2): „Personen, die in einem nach eisenbahntechnischen Fachgebieten unterteilten Verzeichnis geführt werden, dürfen Prüfungen
  gemäß § 19a nur dann durchführen, 1. wenn sie in einem Zeitraum von weniger als fünf Jahren vor Durchführung der Prüfung in das Verzeichnis eingetragen wurden
  oder 2. wenn in einem Zeitraum von weniger als fünf Jahren vor Durchführung der Prüfung dem Bundesminister für Verkehr, Innovation und Technologie nachgewiesen wurde, dass diese
  Personen noch die Voraussetzungen für ihre Führung in diesem Verzeichnis erfüllen; […]“
* **§ 42 Abs 1 bis 3 EisbG:** „(1) Bei Hauptbahnen, Nebenbahnen und nicht-öffentlichen Eisenbahnen ist die Errichtung bahnfremder Anlagen jeder Art in einer
  Entfernung bis zu zwölf Meter von der Mitte des äußersten Gleises, bei Bahnhöfen innerhalb der Bahnhofsgrenze und bis zu zwölf Meter von dieser, verboten
  (Bauverbotsbereich). (2) Die Bestimmungen des Abs. 1 gelten auch für Straßenbahnen auf eigenem Bahnkörper in unverbautem Gebiet. (3) Die Behörde kann Ausnahmen von
  den Bestimmungen der Abs. 1 und 2 erteilen, soweit dies mit den öffentlichen Verkehrsinteressen zu vereinbaren ist. Eine solche Bewilligung ist nicht erforderlich,
  wenn es über die Errichtung der bahnfremden Anlagen zwischen dem Eisenbahnunternehmen und dem Anrainer zu einer Einigung gekommen ist.“
* **§ 43 Abs 2 EisbG:** „Bei Hochspannungsleitungen beträgt, unbeschadet der Bestimmung des Abs. 3, der Gefährdungsbereich, wenn sie Freileitungen sind, in der Regel je
  fünfundzwanzig Meter, wenn sie verkabelt sind, in der Regel je fünf Meter beiderseits der Leitungsachse.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EisenbahnG 1957 §19" --gericht Vwgh --text` (33 Treffer, die ersten zehn gelesen; keine zu § 19a, § 19c oder § 21 gefunden) und zum Bauverbotsbereich
`"EisenbahnG 1957 §31"` (30 Treffer, die ersten zehn gelesen). Am 2. Jänner 2027 zusätzlich alle Rechtssätze zu §§ 19 bis 21c gelesen.
* **VwGH Ro 2024/03/0005** (ECLI:AT:VWGH:2026:RO2024030005.J04), im Wortlaut: »Die Bestimmungen über den Bauverbotsbereich in § 42 EisbG regeln lediglich die Errichtung
  "bahnfremder Anlagen". Damit sind Anlagen gemeint, die keine Eisenbahnanlagen im Sinne des § 10 EisbG sind.« Das Modell wendet das Bauverbot deshalb nur auf bahnfremde
  Anlagen an (`bauverbot`).
* **VwGH Ra 2025/03/0012** (ECLI:AT:VWGH:2025:RA2025030012.L06): Nach der Betriebseinstellung bleibt die Bahn bis zur Feststellung ihrer Auflassung rechtlich eine Eisenbahn (Wortlaut: »Während des Zeitraumes einer Betriebseinstellung einer Eisenbahn bis zur Feststellung ihrer Auflassung liegen rechtlich betrachtet weiterhin eine Eisenbahn iSd
  EisbG und Eisenbahnkreuzungen iSd EisbKrV vor.«). Für §§ 19a, 21 und 42 ist das hier nicht ausgewertet (Wertung außerhalb des Modells).
* **VwGH 94/03/0087** (ECLI:AT:VWGH:1994:1994030087.X02, zu § 21 Abs 1): Wer als Betriebsleiter genannt ist, hat weder einen Anspruch auf Genehmigung der Bestellung noch
  darauf, dass die Genehmigung nicht widerrufen wird. Die Person selbst wird im Modell nicht zur Antragstellerin.

## Befunde

* **Die Prüfung nach § 19a alle fünf Jahre entfällt mit Sicherheitsmanagementsystem (`pruefstand_grenze`):** Wer ein zertifiziertes oder genehmigtes
  Sicherheitsmanagementsystem hat, unterliegt nicht der Fünfjahresprüfung; sonst ist sie bis zum fünften Jahrestag der letzten fällig, danach überfällig.
* **Betriebsleiter immer mit Stellvertreter (`betriebsleiter_mit_stellvertreter`):** Wo die Pflicht zur Bestellung besteht, ist stets auch ein Stellvertreter zu
  bestellen; eine Genehmigung der Behörde ist nur nicht erforderlich bei Anschlussbahnen mit Eigenbetrieb mittels sonstiger Verschubeinrichtungen (§ 21 Abs 7).
  Ein Sicherheitsmanagementsystem, eine Sicherheitsbescheinigung oder -genehmigung ersetzt die Betriebsleiterpflicht (§ 21 Abs 9), eine vor der Novelle 2020 erteilte und noch nicht erneuerte Genehmigung aber nicht (§ 243a Abs 1).
* **Freistellung nach einem Unfall: 72 Stunden ab dem Ende der Aufgaben am Unfall, außer die Eignung ist festgestellt (`freistellung_regel`):** Triebfahrzeugführer und andere Betriebsbedienstete, die einen
  tödlichen oder schweren Unfall im Zusammenhang mit ihrer Tätigkeit unmittelbar miterlebt haben, sind von jeder Arbeitsleistung freizustellen; die Freistellung kann
  unterbleiben, wenn geschulte Kräfte die weitere Eignung feststellen (Ermessen, `Freistellung.absehenMoeglich`).
* **Verzeichnis der Fachleute (`verzeichnis_grenze`):** Sieben Jahre praktische Betätigung (84 Monate), davon drei Jahre (36 Monate) im Fachgebiet, und ein
  abgeschlossenes Studium; 83 und 35 Monate genügen nicht. Eine im Verzeichnis geführte Person darf Prüfungen nach § 19a nur machen, wenn sie vor weniger als fünf Jahren eingetragen wurde oder wenn innerhalb von weniger als fünf Jahren vor
  der Prüfung dem Bundesminister nachgewiesen wurde, dass sie die Voraussetzungen noch erfüllt (`pruefen_grenze`); § 19a Abs 2 nennt daneben andere Prüfberechtigte (Anstalten, Ziviltechniker und so weiter).
* **Bauverbot gilt bis einschließlich 12 m (`bauverbot_grenze`; freie Strecke, Annahme 4):** Eine bahnfremde Anlage 12,00 m von der Mitte des äußersten Gleises ist noch verboten, 12,01 m nicht
  mehr; eine Ausnahme der Behörde oder eine Einigung mit dem Eisenbahnunternehmen macht sie zulässig. Für die Eisenbahnanlage selbst gilt das Bauverbot nicht.

**Annahmen:** (0) § 19a und § 21 Abs 9 gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar. (1) „Zeitraum von jeweils fünf Jahren“ (§ 19a) liest das Modell als fünf Jahre ab der letzten Prüfung bis zum Ablauf des Jahrestags (§ 902 Abs 2 ABGB; Lesart ohne Rechtsprechungsfund; fällt der
Jahrestag auf einen freien Tag, ist offen, ob die Frist rückt; die erste Prüfung
und die Frist ab Inbetriebnahme sind nicht modelliert; COVID-Sonderrecht ist nicht gerechnet). (2) Praxiszeiten in Monaten (7 Jahre = 84, 3 Jahre = 36). (3) Ob Bedenken hinsichtlich Verlässlichkeit und Eignung
bestehen, und der Nachweis der Befähigung auf andere Weise sind Parameter. (4) Abstände in Zentimetern; bei Bahnhöfen gilt statt des Gleisabstands die Bahnhofsgrenze (`bauverbot`
rechnet nur den Abstand von der Gleismitte; für eine Anlage innerhalb der Bahnhofsgrenze oder bis 12 m davon sagt `ausserhalbBereich` also nichts, die Befunde zum Bauverbot gelten
für die freie Strecke). (5) „In der Regel“ in § 43 Abs 2 wird als Regelwert gelesen.

## Nicht modelliert

* Die Pflichten nach § 19 und die Einstellung nach § 19b stehen in `EisbG/Vorkehrungen.lean`, § 21a und § 21c in `EisbG/Bedienstete.lean`, § 30 in `EisbG/Einstellung.lean`; nicht hier gerechnet sind das Sicherheitsmanagementsystem (§§ 188 ff), die Fahrerlaubnis der Triebfahrzeugführer (§§ 124 ff).
* Der Umfang der Meldung nach § 19c (Verordnung), die Fristen im Untersuchungsverfahren und die Unfalluntersuchung nach dem Unfalluntersuchungsgesetz.
* Das Alkoholmaß, bei dem ein Triebfahrzeugführer „beeinträchtigt“ ist (§ 21b Abs 1 nennt keinen Grenzwert), und die Folgen eines Verstoßes (siehe `EisbG.Strafen`, § 231).
* Die Verantwortungsbereiche nach § 21 Abs 1 und 2 (Bahn samt Fahrzeugen bzw. Anlagen und Fahrzeuge) ändern an der Bestellpflicht nichts und sind nicht unterschieden.
* @nicht-modelliert 10011302/p19c/t1/satz2: Verordnungsermächtigung zu Umfang und Form der Meldungen.
* Gefährdungsbereich, Bewilligung, Einigung, Feuerbereich, Beseitigung und Bahnhofsgrenze stehen in `EisbG/Anrainer.lean`.
* @nicht-modelliert 10011302/p40/abs1/satz2: Pflicht, das Verzeichnis im Internet bereitzustellen.
* @nicht-modelliert 10011302/p40/abs3/satz2: Die Bestätigung des Unternehmens ist nur ein Beweismittel für die Eingabe `rechtskenntnis`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19a, 19c, 21, 21b, 40, 42, 43 EisbG; VwGH Ro 2024/03/0005, Ra 2025/03/0012 (Prüfung alle fünf Jahre, Betriebsleiter mit Stellvertreter, Freistellung nach Unfällen, Verzeichnis der Prüfpersonen, Bauverbot bis 12 m) | `pruefstand_grenze`, `sicherheitsmanagement_nie_ueberfaellig`, `betriebsleiter_mit_stellvertreter`, `freistellung_regel`, `verzeichnis_grenze`, `pruefen_grenze`, `bauverbot_grenze`, `ausnahme_aendert_nichts_ausserhalb`

namespace AustrianLawLean.EisbG.Betrieb

open EisbG.Genehmigung (Bahnart oeffentlich)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Wiederkehrende Prüfung (§ 19a) -/

/-- Der Stand der Prüfpflicht nach § 19a Abs 1. -/
inductive Pruefstand where
  /-- Das Eisenbahnunternehmen hat ein zertifiziertes oder genehmigtes Sicherheitsmanagementsystem: § 19a Abs 1 gilt nicht. -/
  | keinePflichtWegenSicherheitsmanagement
  /-- Der fünfte Jahrestag der letzten Prüfung ist noch nicht vorbei. -/
  | rechtzeitig
  /-- Der fünfte Jahrestag der letzten Prüfung ist vorbei. -/
  | ueberfaellig
  /-- Der fünfte Jahrestag ist ein freier Tag, und der Stichtag liegt zwischen ihm und dem nächsten Werktag: offen, ob die Frist rückt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 19a Abs 1: Wie steht es um die wiederkehrende Prüfung? `letzte` ist der Tag der letzten Prüfung. (Annahme 1: fünf Jahre
    bis zum Ablauf des Jahrestags; an einem freien Jahrestag offen, ob er rückt.)
    * @key 10011302/p19a/abs1/satz1 -/
def pruefstand (hatSicherheitsmanagementsystem : Bool) (letzte heute : Datum) : Pruefstand :=
  if hatSicherheitsmanagementsystem then .keinePflichtWegenSicherheitsmanagement
  else match rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 5) heute with
    | .ja => .rechtzeitig
    | .nein => .ueberfaellig
    | .offen => .offen

/-- Grenzfälle (§ 19a): am fünften Jahrestag noch rechtzeitig, am Tag danach überfällig; an einem freien Jahrestag
    (Samstag, 13. 3. 2027) ist der Montag offen, der Dienstag überfällig; mit Sicherheitsmanagementsystem nie überfällig. -/
theorem pruefstand_grenze :
    pruefstand false ⟨2022, 3, 11⟩ ⟨2027, 3, 11⟩ = .rechtzeitig ∧ pruefstand false ⟨2022, 3, 11⟩ ⟨2027, 3, 12⟩ = .ueberfaellig ∧
    pruefstand false ⟨2022, 3, 13⟩ ⟨2027, 3, 15⟩ = .offen ∧ pruefstand false ⟨2022, 3, 13⟩ ⟨2027, 3, 16⟩ = .ueberfaellig ∧
    pruefstand true ⟨2022, 3, 11⟩ ⟨2027, 3, 12⟩ = .keinePflichtWegenSicherheitsmanagement := by decide +kernel

/-- Befund: Mit Sicherheitsmanagementsystem ist die Prüfung nie überfällig, wie lange die letzte auch her ist. -/
theorem sicherheitsmanagement_nie_ueberfaellig (l h : Datum) : pruefstand true l h ≠ .ueberfaellig := by simp [pruefstand]

/-! ## Meldung von Unfällen und Störungen (§ 19c) -/

/-- Ob § 19c die Meldung anordnet. -/
inductive Meldung where
  /-- § 19c: unverzüglich der Sicherheitsuntersuchungsstelle des Bundes melden. -/
  | unverzueglichMelden
  /-- § 19c nennt diese Eisenbahn nicht (nicht-öffentliche Eisenbahn außer Anschlussbahn): keine Meldepflicht nach dieser Bestimmung. -/
  | nichtAngeordnet
  deriving DecidableEq, Repr

/-- § 19c: Meldepflichtig sind Unfälle und Störungen bei öffentlichen Eisenbahnen (§ 1 Z 1: Haupt-, Neben-, Straßenbahnen) und Anschlussbahnen.
    * @key 10011302/p19c/t1/satz1 -/
def meldung (art : Bahnart) : Meldung :=
  if oeffentlich art || art = .anschlussbahn then .unverzueglichMelden else .nichtAngeordnet

/-- Beispiele (beide Ausgänge): Eine Straßenbahn und eine Anschlussbahn melden, eine Materialbahn nicht (nach § 19c). -/
example :
    meldung .strassenbahn = .unverzueglichMelden ∧ meldung .anschlussbahn = .unverzueglichMelden ∧
    meldung .materialbahn = .nichtAngeordnet ∧ meldung .hauptbahn = .unverzueglichMelden := by decide

/-! ## Betriebsleiter (§ 21) -/

/-- Die Tatsachen, von denen die Betriebsleiterpflicht abhängt. -/
structure Unternehmen where
  /-- Abs 5: ausschließlich Anschlussbahnen ohne Eigenbetrieb. -/
  nurAnschlussbahnOhneEigenbetrieb : Bool
  /-- Abs 7: ausschließlich Anschlussbahnen mit Eigenbetrieb mittels sonstiger Verschubeinrichtungen. -/
  nurAnschlussbahnMitSonstigerVerschubeinrichtung : Bool
  /-- Abs 9 Z 1: Inhaber einer einheitlichen Sicherheitsbescheinigung; eine bis 31. Oktober 2020 ausgestellte alte steht ihr bis zu ihrem Ablauf gleich (§ 243 Abs 4). -/
  einheitlicheSicherheitsbescheinigung : Bool
  /-- Abs 9 Z 2: Inhaber einer Sicherheitsgenehmigung. -/
  sicherheitsgenehmigung : Bool
  /-- Abs 9 Z 3: freiwilliges, aufrecht zertifiziertes Sicherheitsmanagementsystem. -/
  zertifiziertesSicherheitsmanagement : Bool
  /-- § 243a Abs 1: Die Sicherheitsgenehmigung wurde vor der Kundmachung der Novelle BGBl I 143/2020 erteilt und noch nicht nach § 201 erneuert. -/
  genehmigungAltNichtErneuert : Bool
  /-- § 243a Abs 2: Das vor der Kundmachung der Novelle BGBl I 143/2020 eingeführte Sicherheitsmanagementsystem entspricht noch nicht den §§ 189 bis 191 und der Verordnung (EU) 2018/762. -/
  managementAltNichtAngepasst : Bool
  deriving DecidableEq, Repr

/-- Die Betriebsleiterpflicht. -/
inductive Betriebsleiterpflicht where
  /-- Keine Pflicht (Abs 5 oder Abs 9). -/
  | keine
  /-- Betriebsleiter und mindestens ein Stellvertreter, Bestellung mit Genehmigung der Behörde (Abs 1, 4, 6). -/
  | mitGenehmigung
  /-- Betriebsleiter und mindestens ein Stellvertreter, Bestellung ohne Genehmigung (Abs 7). -/
  | ohneGenehmigung
  deriving DecidableEq, Repr

/-- § 21 Abs 1, 2, 5, 7 und 9 mit § 243a Abs 1 und 2: Wer muss einen Betriebsleiter (mit Stellvertreter) bestellen, und braucht die Bestellung eine Genehmigung?
    Die Befreiung durch eine alte Sicherheitsgenehmigung oder ein altes Sicherheitsmanagementsystem gilt erst nach Erneuerung oder Anpassung.
    * @key 10011302/p21/abs1
    * @key 10011302/p21/abs2
    * @key 10011302/p21/abs5
    * @key 10011302/p21/abs6/satz1
    * @key 10011302/p21/abs7
    * @key 10011302/p21/abs9/satz1
    * @key 10011302/p21/abs9/z1
    * @key 10011302/p21/abs9/z2
    * @key 10011302/p21/abs9/z3 -/
def betriebsleiter (u : Unternehmen) : Betriebsleiterpflicht :=
  if u.einheitlicheSicherheitsbescheinigung || (u.sicherheitsgenehmigung && !u.genehmigungAltNichtErneuert) ||
      (u.zertifiziertesSicherheitsmanagement && !u.managementAltNichtAngepasst) then .keine
  else if u.nurAnschlussbahnOhneEigenbetrieb then .keine
  else if u.nurAnschlussbahnMitSonstigerVerschubeinrichtung then .ohneGenehmigung
  else .mitGenehmigung

/-- § 21 Abs 4: Wo die Pflicht besteht (beide Pflichtfälle), ist auch ein Stellvertreter zu bestellen.
    * @key 10011302/p21/abs4 -/
def stellvertreterNoetig (p : Betriebsleiterpflicht) : Bool :=
  match p with
  | .keine => false
  | .mitGenehmigung => true
  | .ohneGenehmigung => true

/-- Befund (§ 21 Abs 4): Wo eine Betriebsleiterpflicht besteht, gehört dazu stets ein Stellvertreter. Der Satz entfaltet die Definition `stellvertreterNoetig`
    und heißt deshalb *ausgewiesen*. -/
theorem betriebsleiter_mit_stellvertreter (u : Unternehmen) :
    stellvertreterNoetig (betriebsleiter u) = true ↔ betriebsleiter u ≠ .keine := by
  unfold stellvertreterNoetig
  cases betriebsleiter u <;> simp

/-- Beispiele (alle Ausgänge): Das Unternehmen im Normalfall braucht einen genehmigten Betriebsleiter; eine Sicherheitsgenehmigung befreit; die Anschlussbahn
    ohne Eigenbetrieb braucht keinen; mit sonstiger Verschubeinrichtung braucht sie einen ohne Genehmigung. -/
example :
    let normal : Unternehmen := ⟨false, false, false, false, false, false, false⟩
    betriebsleiter normal = .mitGenehmigung ∧
    betriebsleiter { normal with sicherheitsgenehmigung := true } = .keine ∧
    betriebsleiter { normal with einheitlicheSicherheitsbescheinigung := true } = .keine ∧
    betriebsleiter { normal with zertifiziertesSicherheitsmanagement := true } = .keine ∧
    betriebsleiter { normal with sicherheitsgenehmigung := true, genehmigungAltNichtErneuert := true } = .mitGenehmigung ∧
    betriebsleiter { normal with zertifiziertesSicherheitsmanagement := true, managementAltNichtAngepasst := true } = .mitGenehmigung ∧
    betriebsleiter { normal with nurAnschlussbahnOhneEigenbetrieb := true } = .keine ∧
    betriebsleiter { normal with nurAnschlussbahnMitSonstigerVerschubeinrichtung := true } = .ohneGenehmigung := by
  decide

/-- § 21 Abs 3: Wie viele Betriebsleiter muss ein Unternehmen mindestens bestellen, das zum Bau und Betrieb, zu Verkehrsdiensten oder zu beidem berechtigt ist? Eine Person genügt auch bei beiden Berechtigungen; ohne Bestellpflicht (`betriebsleiter`) keine.
    * @key 10011302/p21/abs3 -/
def mindestzahlBetriebsleiter (p : Betriebsleiterpflicht) : Nat := if p = .keine then 0 else 1

example : mindestzahlBetriebsleiter .mitGenehmigung = 1 ∧ mindestzahlBetriebsleiter .ohneGenehmigung = 1 ∧ mindestzahlBetriebsleiter .keine = 0 := by decide

/-- Was § 21 Abs 6 über die Genehmigung der Bestellung sagt. -/
inductive BetriebsleiterGenehmigung where
  /-- Erteilen. -/
  | zuErteilen
  /-- Nicht erteilen bzw. eine erteilte widerrufen. -/
  | widerrufenOderNichtErteilen
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 6 Satz 2 und 3: Erteilen, wenn weder zur Verlässlichkeit noch zur Eignung Bedenken bestehen; ergeben sich später solche, ist zu widerrufen.
    * @key 10011302/p21/abs6/satz2
    * @key 10011302/p21/abs6/satz3 -/
def betriebsleiterGenehmigung (bedenkenVerlaesslichkeit bedenkenEignung : Wertung) : BetriebsleiterGenehmigung :=
  match oder bedenkenVerlaesslichkeit bedenkenEignung with
  | .nein => .zuErteilen
  | .ja => .widerrufenOderNichtErteilen
  | .offen => .offen

example : betriebsleiterGenehmigung .nein .nein = .zuErteilen ∧ betriebsleiterGenehmigung .ja .nein = .widerrufenOderNichtErteilen ∧
    betriebsleiterGenehmigung .nein .ja = .widerrufenOderNichtErteilen ∧ betriebsleiterGenehmigung .offen .nein = .offen ∧
    betriebsleiterGenehmigung .nein .offen = .offen := by decide

/-- Was mit fachlich zuständigen Betriebsleitern neben dem Betriebsleiter geschieht. -/
inductive Fachleiter where
  /-- Bestellbar; sie und ihre Stellvertreter sind der Behörde anzuzeigen. -/
  | bestellbarMitAnzeige
  /-- § 21 Abs 8 erlaubt das nur großen Unternehmen; ob ein anderer Weg offensteht, ist hier nicht geregelt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 8: Neben dem Betriebsleiter können große Unternehmen fachlich zuständige Betriebsleiter bestellen; ob ein Unternehmen groß ist, ist eine Wertung.
    * @key 10011302/p21/abs8/satz1
    * @key 10011302/p21/abs8/satz2 -/
def fachlicheBetriebsleiter (grossesUnternehmen : Wertung) : Fachleiter := if grossesUnternehmen = .ja then .bestellbarMitAnzeige else .offen

example : fachlicheBetriebsleiter .ja = .bestellbarMitAnzeige ∧ fachlicheBetriebsleiter .nein = .offen ∧ fachlicheBetriebsleiter .offen = .offen := by decide

/-! ## Verbote beim Führen eines Triebfahrzeuges (§ 21b Abs 1 und 2) -/

/-- § 21b Abs 1: Ist das selbständige Führen und Bedienen verboten? `beeintraechtigt`: durch Medikamente, Alkohol oder Suchtmittel oder durch Krankheit; `sonstUngeeignet`: sonst nicht geeignete körperliche oder geistige Verfassung. Einen Grenzwert für Alkohol nennt die Bestimmung nicht.
    * @key 10011302/p21b/abs1 -/
def fuehrenVerboten (beeintraechtigt sonstUngeeignet : Wertung) : Wertung := oder beeintraechtigt sonstUngeeignet

example : fuehrenVerboten .ja .nein = .ja ∧ fuehrenVerboten .nein .ja = .ja ∧ fuehrenVerboten .nein .nein = .nein ∧ fuehrenVerboten .offen .nein = .offen := by decide

/-- § 21b Abs 2: Ist die Einnahme während des selbständigen Bedienens und Führens verboten? Alkohol und Suchtmittel immer, Medikamente, wenn sie die körperliche und geistige Verfassung beeinträchtigen.
    * @key 10011302/p21b/abs2 -/
def einnahmeVerboten (waehrendSelbstaendigemFuehren alkoholOderSuchtmittel beeintraechtigendesMedikament : Bool) : Bool :=
  waehrendSelbstaendigemFuehren && (alkoholOderSuchtmittel || beeintraechtigendesMedikament)

example : einnahmeVerboten true true false = true ∧ einnahmeVerboten true false true = true ∧ einnahmeVerboten true false false = false ∧
    einnahmeVerboten false true true = false := by decide

/-! ## Freistellung nach einem Unfall (§ 21b Abs 3) -/

/-- Was § 21b Abs 3 für den Bediensteten vorsieht. -/
inductive Freistellung where
  /-- Von jeglicher Arbeitsleistung freizustellen, für so viele Stunden (72), ab dem Zeitpunkt, ab dem dem Bediensteten keine Aufgaben mehr zukommen. -/
  | freistellen (stunden : Nat)
  /-- Die Freistellung kann unterbleiben, weil geschulte Kräfte die weitere Eignung festgestellt haben (Ermessen). -/
  | absehenMoeglich
  /-- Die Voraussetzungen des Abs 3 liegen nicht vor. -/
  | nichtAngeordnet
  deriving DecidableEq, Repr

/-- § 21b Abs 3: Unmittelbarer Zeuge eines Unfalls mit Getöteten oder augenscheinlich Schwerverletzten im direkten Zusammenhang mit der Tätigkeit: 72 Stunden freistellen, es sei denn,
    geschulte Kräfte stellen die weitere Eignung fest (dann kann abgesehen werden).
    * @key 10011302/p21b/abs3/satz1
    * @key 10011302/p21b/abs3/satz3 -/
def freistellung (unmittelbarerZeuge totOderSchwerverletzt zusammenhangMitTaetigkeit eignungFestgestellt : Bool) : Freistellung :=
  if unmittelbarerZeuge && totOderSchwerverletzt && zusammenhangMitTaetigkeit then
    (if eignungFestgestellt then .absehenMoeglich else .freistellen 72)
  else .nichtAngeordnet

/-- Beispiele (alle Ausgänge). -/
theorem freistellung_regel :
    freistellung true true true false = .freistellen 72 ∧ freistellung true true true true = .absehenMoeglich ∧
    freistellung false true true false = .nichtAngeordnet ∧ freistellung true false true false = .nichtAngeordnet ∧
    freistellung true true false false = .nichtAngeordnet := by decide

/-- § 21b Abs 3 Satz 2: Die notfallpsychologische Betreuung ist jedenfalls anzubieten, auch wenn von der Freistellung abgesehen wird.
    * @key 10011302/p21b/abs3/satz2 -/
def notfallpsychologieAnzubieten (unmittelbarerZeuge totOderSchwerverletzt zusammenhangMitTaetigkeit : Bool) : Bool :=
  unmittelbarerZeuge && totOderSchwerverletzt && zusammenhangMitTaetigkeit

/-- § 21b Abs 3 Satz 1: Die Freistellung dauert 72 Stunden ab dem Zeitpunkt, ab dem dem Bediensteten keine mit dem Unfall zusammenhängenden Aufgaben mehr zukommen (nicht ab dem Unfall). In Stunden auf einer gemeinsamen Zeitachse. -/
def freistellungEndeStunde (ohneUnfallaufgabenAb : Nat) : Nat := ohneUnfallaufgabenAb + 72

/-- Wer nach dem Unfall noch fünf Stunden Aufgaben hatte (Unfall in Stunde 10, frei ab Stunde 15), ist bis Stunde 87 frei, nicht nur bis 82. -/
example : freistellungEndeStunde 15 = 87 ∧ freistellungEndeStunde 10 = 82 ∧ notfallpsychologieAnzubieten true true true = true ∧
    notfallpsychologieAnzubieten false true true = false ∧ notfallpsychologieAnzubieten true false true = false ∧
    notfallpsychologieAnzubieten true true false = false := by decide

/-! ## Verzeichnis eisenbahntechnischer Fachgebiete (§ 40) -/

/-- Die Voraussetzungen der Eintragung nach § 40 Abs 1 und 2. -/
structure Qualifikation where
  /-- Abs 1: Antrag eines Eisenbahnunternehmens. -/
  antragUnternehmen : Bool
  /-- Eisenbahnbediensteter (Abs 2 Einleitung). -/
  eisenbahnbediensteter : Bool
  /-- Z 1: abgeschlossenes Studium des Fachgebiets. -/
  studium : Bool
  /-- Z 2: praktische Betätigung im Eisenbahndienst in Monaten. -/
  praxisMonate : Nat
  /-- Z 2: davon im Fachgebiet in Monaten. -/
  fachgebietMonate : Nat
  /-- Z 3: Kenntnis der Rechtsvorschriften (Abs 3 Satz 2: Bestätigung des Eisenbahnunternehmens genügt). -/
  rechtskenntnis : Bool
  /-- Es bestehen Bedenken hinsichtlich der Verlässlichkeit oder Eignung (Abs 1; Wertung). -/
  bedenken : Bool
  /-- Der Nachweis der Befähigung wird auf andere Weise erbracht (Abs 3 Satz 1; Wertung). -/
  nachweisAufAndereWeise : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung. -/
inductive Eintragung where
  /-- Die Erfordernisse sind erfüllt, die Person ist auf Antrag zu führen (Abs 1). -/
  | einzutragen
  /-- Z 1 oder Z 2 fehlen, aber der Nachweis wurde auf andere Weise erbracht: Es kann Abstand genommen werden (Abs 3, Ermessen). -/
  | abstandMoeglich
  /-- Erfordernisse fehlen. -/
  | erfordernisseFehlen
  /-- Kein Antrag eines Eisenbahnunternehmens: Abs 1 führt nur auf Antrag. -/
  | keinAntrag
  deriving DecidableEq, Repr

/-- § 40 Abs 1 bis 3.
    * @key 10011302/p40/abs1/satz1
    * @key 10011302/p40/abs2
    * @key 10011302/p40/abs3/satz1 -/
def eintragung (q : Qualifikation) : Eintragung :=
  if !q.antragUnternehmen then .keinAntrag
  else if !q.eisenbahnbediensteter || !q.rechtskenntnis || q.bedenken then .erfordernisseFehlen
  else if q.studium && decide (84 ≤ q.praxisMonate) && decide (36 ≤ q.fachgebietMonate) then .einzutragen
  else if q.nachweisAufAndereWeise then .abstandMoeglich
  else .erfordernisseFehlen

/-- Beispiel: eine Person, die alle Erfordernisse erfüllt, mit 84 Monaten Praxis und 36 Monaten im Fachgebiet. -/
def vollQualifiziert : Qualifikation := ⟨true, true, true, 84, 36, true, false, false⟩

/-- Grenzfälle (§ 40 Abs 2 Z 2): 84 Monate Praxis und 36 Monate Fachgebiet genügen, 83 und 35 nicht. -/
theorem verzeichnis_grenze :
    eintragung vollQualifiziert = .einzutragen ∧
    eintragung { vollQualifiziert with praxisMonate := 83 } = .erfordernisseFehlen ∧
    eintragung { vollQualifiziert with fachgebietMonate := 35 } = .erfordernisseFehlen ∧
    eintragung { vollQualifiziert with praxisMonate := 83, nachweisAufAndereWeise := true } = .abstandMoeglich ∧
    eintragung { vollQualifiziert with bedenken := true } = .erfordernisseFehlen ∧
    eintragung { vollQualifiziert with eisenbahnbediensteter := false } = .erfordernisseFehlen ∧
    eintragung { vollQualifiziert with studium := false } = .erfordernisseFehlen ∧
    eintragung { vollQualifiziert with antragUnternehmen := false } = .keinAntrag := by decide

/-- § 40 Abs 4: Eine im Verzeichnis geführte Person darf Prüfungen nach § 19a nur durchführen, wenn sie vor weniger als fünf Jahren (weniger als 60 Monate, Lesart) eingetragen wurde (Z 1)
    oder wenn in einem Zeitraum von weniger als fünf Jahren vor der Prüfung dem Bundesminister nachgewiesen wurde, dass sie die Voraussetzungen noch erfüllt (Z 2;
    `monateSeitNachweis`, `none`: kein Nachweis). Die Bestätigung des Bundesministers (Z 2 zweiter Halbsatz) ist nicht modelliert. Die anderen Prüfberechtigten des § 19a Abs 2
    fallen nicht unter § 40 Abs 4.
    * @key 10011302/p40/abs4 -/
def darfPruefen (monateSeitEintragung : Nat) (monateSeitNachweis : Option Nat) : Bool :=
  decide (monateSeitEintragung < 60) || (match monateSeitNachweis with
    | some m => decide (m < 60)
    | none => false)

/-- Grenzfälle: 59 Monate seit der Eintragung genügen (Z 1), 60 nicht mehr; mit einem Nachweis vor 59 Monaten genügt es auch dann (Z 2), mit einem Nachweis vor 60 Monaten nicht. -/
theorem pruefen_grenze :
    darfPruefen 59 none = true ∧ darfPruefen 60 none = false ∧
    darfPruefen 120 (some 59) = true ∧ darfPruefen 120 (some 60) = false ∧ darfPruefen 59 (some 60) = true := by decide

/-! ## Wer prüft und was die Bescheinigung enthält (§ 19a Abs 1 Satz 2, Abs 2 und 3) -/

/-- Die Prüfberechtigten des § 19a Abs 2. Die Wortfolge „im Rahmen“ ist je Gruppe die Eingabe. -/
inductive Prueforgan where
  /-- Z 1: Anstalt des Bundes oder eines Landes. -/
  | anstalt
  /-- Z 2: akkreditierte Konformitätsbewertungsstelle oder benannte Stelle, im Rahmen der Akkreditierung. -/
  | konformitaetsstelle (imUmfang : Bool)
  /-- Z 3: Ziviltechniker, im Rahmen der Befugnis. -/
  | ziviltechniker (imUmfang : Bool)
  /-- Z 4: Technisches Büro, Ingenieurbüro, im Rahmen der Fachgebiete. -/
  | technischesBuero (imUmfang : Bool)
  /-- Z 5: natürliche Person, die für Gutachten der erforderlichen Art im Allgemeinen beeidet ist. -/
  | beeideterGutachter (fuerDieseArtBeeidet : Bool)
  /-- Z 6: im Verzeichnis nach § 40 geführte Person, im Rahmen ihres Fachgebiets. -/
  | verzeichnisperson (imFachgebiet : Bool) (monateSeitEintragung : Nat) (monateSeitNachweis : Option Nat)
  /-- Jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 19a Abs 2 mit § 40 Abs 4: Nur diese dürfen prüfen.
    * @key 10011302/p19a/abs2/satz1
    * @key 10011302/p19a/abs2/z1
    * @key 10011302/p19a/abs2/z2
    * @key 10011302/p19a/abs2/z3
    * @key 10011302/p19a/abs2/z4
    * @key 10011302/p19a/abs2/z5
    * @key 10011302/p19a/abs2/z6 -/
def pruefberechtigt : Prueforgan → Bool
  | .anstalt => true
  | .konformitaetsstelle r => r
  | .ziviltechniker r => r
  | .technischesBuero r => r
  | .beeideterGutachter r => r
  | .verzeichnisperson r e n => r && darfPruefen e n
  | .sonstige => false

example : pruefberechtigt .anstalt = true ∧ pruefberechtigt (.konformitaetsstelle true) = true ∧ pruefberechtigt (.ziviltechniker false) = false ∧
    pruefberechtigt (.technischesBuero true) = true ∧ pruefberechtigt (.beeideterGutachter false) = false ∧
    pruefberechtigt (.verzeichnisperson true 59 none) = true ∧ pruefberechtigt (.verzeichnisperson true 60 none) = false ∧
    pruefberechtigt (.verzeichnisperson false 1 none) = false ∧ pruefberechtigt .sonstige = false := by decide

/-- § 40 Abs 5: Den Personen im Verzeichnis gleichzuhalten sind die Stellen Z 1 bis 5 (Anstalten, Konformitätsbewertungs- und benannte Stellen, Ziviltechniker, Ingenieurbüros, beeidete Gutachter), jeweils im Rahmen ihres Umfangs. `false` für die Verzeichnisperson selbst heißt nur: Abs 5 betrifft sie nicht.
    * @key 10011302/p40/abs5/satz1
    * @key 10011302/p40/abs5/z1
    * @key 10011302/p40/abs5/z2
    * @key 10011302/p40/abs5/z3
    * @key 10011302/p40/abs5/z4
    * @key 10011302/p40/abs5/z5 -/
def gleichgehalten : Prueforgan → Bool
  | .anstalt => true
  | .konformitaetsstelle r => r
  | .ziviltechniker r => r
  | .technischesBuero r => r
  | .beeideterGutachter r => r
  | .verzeichnisperson _ _ _ => false
  | .sonstige => false

example : gleichgehalten .anstalt = true ∧ gleichgehalten (.konformitaetsstelle true) = true ∧ gleichgehalten (.ziviltechniker true) = true ∧
    gleichgehalten (.technischesBuero false) = false ∧ gleichgehalten (.beeideterGutachter true) = true ∧
    gleichgehalten (.verzeichnisperson true 1 none) = false ∧ gleichgehalten .sonstige = false := by decide

/-- § 19a Abs 1 Satz 2: Erfüllt die Prüfbescheinigung den Mindestinhalt? Sie ist auszustellen, der Behörde vorzulegen und hat festgestellte Mängel und Vorschläge zu ihrer Behebung zu enthalten („insbesondere“: weiteres ist möglich).
    * @key 10011302/p19a/abs1/satz2 -/
def bescheinigungMindestinhalt (ausgestellt vorgelegt maengelFestgestellt maengelEnthalten vorschlaegeEnthalten : Bool) : Bool :=
  ausgestellt && vorgelegt && (!maengelFestgestellt || (maengelEnthalten && vorschlaegeEnthalten))

example : bescheinigungMindestinhalt true true false false false = true ∧ bescheinigungMindestinhalt true true true true true = true ∧
    bescheinigungMindestinhalt true true true true false = false ∧ bescheinigungMindestinhalt true true true false true = false ∧
    bescheinigungMindestinhalt true false false false false = false ∧ bescheinigungMindestinhalt false true false false false = false := by decide

/-- § 19a Abs 3: Muss der Prüfberechtigte die inhaltliche Richtigkeit der Unterlagen annehmen? Ja, wenn sie vollständig, schlüssig und nachvollziehbar sind, auf Grund des Gesetzes, der Verordnungen, Bescheide oder genehmigten allgemeinen Anordnungen erstellt wurden und der tatsächliche Zustand nicht augenscheinlich abweicht. `nein` heißt: § 19a Abs 3 ordnet die Annahme nicht an.
    * @key 10011302/p19a/abs3 -/
def unterlagenAlsRichtigAnzunehmen (vollstaendigSchluessig : Wertung) (aufGrundlageErstellt : Bool) (augenscheinlichAbweichend : Wertung) : Wertung :=
  und vollstaendigSchluessig (und (.ofBool aufGrundlageErstellt) (nicht augenscheinlichAbweichend))

example : unterlagenAlsRichtigAnzunehmen .ja true .nein = .ja ∧ unterlagenAlsRichtigAnzunehmen .ja true .ja = .nein ∧
    unterlagenAlsRichtigAnzunehmen .ja false .nein = .nein ∧ unterlagenAlsRichtigAnzunehmen .nein true .nein = .nein ∧
    unterlagenAlsRichtigAnzunehmen .ja true .offen = .offen := by decide

/-! ## Bauverbotsbereich und Gefährdungsbereich (§§ 42, 43) -/

/-- Ergebnis der Prüfung des Bauverbots. -/
inductive Bauverbot where
  /-- § 42 gilt für diese Anlage nicht: Eisenbahnanlage (keine bahnfremde Anlage) oder diese Art von Bahn nicht erfasst. -/
  | nichtAnwendbar
  /-- Die bahnfremde Anlage liegt weiter als 12 m von der Mitte des äußersten Gleises. -/
  | ausserhalbBereich
  /-- Die Errichtung ist im Bauverbotsbereich verboten (Abs 1, 2). -/
  | verboten
  /-- Die Errichtung ist im Bauverbotsbereich wegen einer Ausnahme der Behörde oder einer Einigung mit dem Eisenbahnunternehmen zulässig (Abs 3). -/
  | zulaessigMitAusnahmeOderEinigung
  deriving DecidableEq, Repr

/-- § 42: Gilt das Bauverbot und was folgt? `abstandCm` ist der Abstand von der Mitte des äußersten Gleises in Zentimetern. Hauptbahn, Nebenbahn und nicht-öffentliche Bahn:
    immer; Straßenbahn nur auf eigenem Bahnkörper in unverbautem Gebiet.
    * @key 10011302/p42/abs1
    * @key 10011302/p42/abs2
    * @key 10011302/p42/abs3/satz2 -/
def bauverbot (art : Bahnart) (strassenbahnEigenerBahnkoerperUnverbaut bahnfremd : Bool) (abstandCm : Nat) (ausnahmeOderEinigung : Bool) : Bauverbot :=
  let erfasst := match art with
    | .strassenbahn => strassenbahnEigenerBahnkoerperUnverbaut
    | _ => true
  if !bahnfremd || !erfasst then .nichtAnwendbar
  else if 1200 < abstandCm then .ausserhalbBereich
  else if ausnahmeOderEinigung then .zulaessigMitAusnahmeOderEinigung
  else .verboten

/-- Grenzfälle (§ 42 Abs 1): 12,00 m (1 200 cm) verboten, 12,01 m außerhalb. -/
theorem bauverbot_grenze :
    bauverbot .hauptbahn false true 1200 false = .verboten ∧ bauverbot .hauptbahn false true 1201 false = .ausserhalbBereich := by decide

/-- Beispiele (alle Ausgänge): Die Straßenbahn im verbauten Gebiet nicht; die Eisenbahnanlage selbst nicht; Ausnahme macht zulässig. -/
example :
    bauverbot .strassenbahn false true 500 false = .nichtAnwendbar ∧ bauverbot .strassenbahn true true 500 false = .verboten ∧
    bauverbot .hauptbahn false false 500 false = .nichtAnwendbar ∧ bauverbot .materialbahn false true 500 true = .zulaessigMitAusnahmeOderEinigung ∧
    bauverbot .hauptbahn false true 3000 false = .ausserhalbBereich := by decide

/-- Befund (§ 42 Abs 3): Eine Ausnahme oder Einigung macht nur im Bauverbotsbereich einen Unterschied: außerhalb ist die Anlage ohnehin nicht verboten. -/
theorem ausnahme_aendert_nichts_ausserhalb (art : Bahnart) (s b : Bool) (d : Nat) (h : 1200 < d) :
    bauverbot art s b d true = bauverbot art s b d false := by
  cases art <;> cases s <;> cases b <;> simp [bauverbot, h]

/-- Die Leitungsart nach § 43 Abs 2. -/
inductive Leitung where
  | freileitung
  | verkabelt
  deriving DecidableEq, Repr

/-- § 43 Abs 2: Der Gefährdungsbereich von Hochspannungsleitungen beträgt in der Regel beiderseits der Leitungsachse 25 m (Freileitung) oder 5 m (verkabelt), in Metern.
    * @key 10011302/p43/abs2 -/
def gefaehrdungsbereichRegelM : Leitung → Nat
  | .freileitung => 25
  | .verkabelt => 5

/-- Beispiel: beide Regelwerte; die Freileitung hat den fünffachen Bereich. -/
example : gefaehrdungsbereichRegelM .freileitung = 25 ∧ gefaehrdungsbereichRegelM .verkabelt = 5 ∧
    gefaehrdungsbereichRegelM .freileitung = 5 * gefaehrdungsbereichRegelM .verkabelt := by decide

end AustrianLawLean.EisbG.Betrieb
