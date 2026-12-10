import AustrianLawLean.BDG.Ruhestand

/-!
# Landeslehrer: Jahresnorm, Lehrverpflichtung und ihre Herabsetzung (§§ 43 bis 46 LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 43 (`NOR40277180`, gültig vom 1. 9. 2026 bis 31. 8. 2027; ab 1. 9. 2027 `NOR40277186` ohne Abs 2a), § 44 (`NOR40035136`), § 45 (`NOR40043134`),
§ 46 (`NOR40249589`). § 44, § 45 und § 46 lauten in den Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich (mit `--datum` geprüft).
**Zwei Fassungen:** § 43 Abs 2a wird mit 1. September 2027 aufgehoben („Anm.: Abs. 2a aufgehoben durch Art. 4 Z 5, BGBl. I Nr. 22/2026“; § 123 Abs 105 Z 2). Das Modul kennt beide
(`LDG.Lehrverpflichtung.Fassung`).

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`.

Zitate:
* **§ 43 Abs 1 LDG (Jahresnorm):** „Für eine Landeslehrperson, deren 43. Geburtstag vor dem 1. März des betreffenden Schuljahres liegt, gilt eine Jahresnorm von 1 736 Jahresstunden, für jüngere
  Landeslehrpersonen gilt eine Jahresnorm von 1 776 Jahresstunden.“
* **§ 43 Abs 1 Z 1 und 2 LDG:** „von 720 bis 792 Jahresstunden für Lehrer an Volks- und Sonderschulen, 720 bis 756 Jahresstunden für Lehrer an Mittelschulen, Polytechnischen Schulen und nach dem Lehrplan
  der Mittelschule geführten Sonderschulen und 720 Jahresstunden für Lehrer im zweisprachigen Unterricht an Volksschulen mit zweisprachigem Unterricht“; „2. von 600 bis 660 Jahresstunden für die Vor- und
  Nachbereitung des Unterrichtes sowie Korrekturarbeiten, wobei mit jeder der in Z 1 vorgesehenen Unterrichtsstunde fünf Sechstel einer Jahresstunde in Z 2 verbunden sind“.
* **§ 43 Abs 1 (einzelne Unterrichtsgegenstände):** „Bei Lehrern für einzelne Unterrichtsgegenstände gilt abweichend von Z 1 und 2 jeweils ausschließlich das in Z 1 und 2 genannte Höchstausmaß von 792 bzw.
  660 Jahresstunden. Bei Lehrern für einzelne Unterrichtsgegenstände mit einer Verwendung mit mindestens 360 Jahresstunden im zweisprachigen Unterricht an Volksschulen mit zweisprachigem Unterricht
  gemäß dem Minderheiten-Schulgesetz für Kärnten sowie dem Minderheiten-Schulgesetz für das Burgenland gilt jedoch eine Unterrichtsverpflichtung von 720 Jahresstunden.“
* **§ 43 Abs 2 LDG:** „Die in Abs. 1 Z 1 und 2 festgelegten Ober- und Untergrenzen können in besonders berücksichtigungswürdigen Fällen innerhalb der Jahresnorm über- oder unterschritten werden.“
  Und: „Werden die in Abs. 1 Z 1 festgelegten Obergrenzen auf Grund der Lehrfächerverteilung bzw. Diensteinteilung überschritten, darf nur dann eine Überschreitung der Jahresnorm vorgesehen werden,
  wenn und soweit dies für die Aufrechterhaltung eines ordnungsgemäßen Schulbetriebes zwingend notwendig und nicht durch anderweitige Maßnahmen vermeidbar ist.“
* **§ 43 Abs 2a LDG (nur bis 31. 8. 2027):** „Die in Abs. 1 Z 1 und 2 festgelegten Untergrenzen können an allgemeinbildenden Pflichtschulen mit weniger als 15 Klassen auch für die verwaltungsmäßige
  Unterstützung der Schulleitung nach Maßgabe der zur Verfügung stehenden Ressourcen für eine oder zwei Landeslehrpersonen unterschritten werden.“
* **§ 43 Abs 3 LDG:** „Im Rahmen der Jahresstundensumme gemäß Abs. 1 Z 3 sind 1. für die Erfüllung sonstiger lehramtlicher Pflichten, die grundsätzlich jedem Landeslehrer obliegen (insbesondere § 31
  dieses Bundesgesetzes oder nach den §§ 17, 51 Abs. 1 und 2 und 57 des Schulunterrichtsgesetzes) - mit Ausnahme der Aufsichtspflicht - 100 Jahresstunden, 2. für die Erfüllung der Aufgaben eines
  Klassenvorstandes und für die Klassenführung 66 Jahresstunden, 3. für die Vertretung einer an der Erfüllung ihrer Unterrichtsverpflichtung verhinderten Lehrperson zur Betreuung der Schülerinnen und
  Schüler 20 zu erbringende Jahresstunden, 4. für die Teilnahme an verpflichtenden Fortbildungsveranstaltungen, die im Zusammenhang mit der Tätigkeit des Lehrers stehen, 15 Jahresstunden und 5. für die
  Erfüllung besonderer Tätigkeiten der Landeslehrer im Bereich ihres Berufsfeldes“ („insbesondere die Verwaltung einer organisationsmäßig vorgesehenen und tatsächlich bestehenden Sammlung oder eines
  Kustodiates, die Teilnahme an Schul- oder Klassenforen, die Teilnahme an Schulveranstaltungen“) „die zur Erreichung der Jahresnorm fehlenden Jahresstunden des Landeslehrers vorzusehen.“
* **§ 44 Abs 1 LDG:** „Die Jahresnorm bzw. Lehrverpflichtung kann auf Ansuchen des Landeslehrers herabgesetzt werden (Herabsetzung bzw. Lehrpflichtermäßigung). Eine Herabsetzung bzw. Lehrpflichtermäßigung
  ist nur zulässig: 1. aus gesundheitlichen Gründen, die in der Person des Landeslehrers liegen, oder 2. im öffentlichen Interesse zur Ausübung von Tätigkeiten auf dem Unterrichtsgebiet des Landeslehrers,
  die pädagogische Praxis voraussetzen und mit der Gewinnung von Erfahrungen verbunden sind, die eine positive Rückwirkung auf die konkrete Unterrichtsarbeit des Landeslehrers erwarten lassen, oder 3. zur
  Ausübung anderer der Aufgabe der österreichischen Schule gemäßer Tätigkeiten auf kulturellem, sozialem, religiösem, sportlichem oder wissenschaftlichem Gebiet, wenn von der Einrichtung, für die der
  Landeslehrer tätig wird, Ersatz nach Abs. 6 geleistet wird.“
* **§ 44 Abs 3 Satz 1 LDG:** „Die Herabsetzung der Jahresnorm bzw. Lehrpflichtermäßigung darf in den Fällen des Abs. 1 Z 1 nicht mehr als die Hälfte der Jahresnorm bzw. des Ausmaßes der Lehrverpflichtung
  betragen, wobei bei einer herabgesetzten Jahresnorm in einem solchen Fall die Unterrichtsverpflichtung mindestens 360 Jahresstunden zu betragen hat.“
* **§ 44 Abs 4 LDG:** „Herabsetzung bzw. Lehrpflichtermäßigung nach Abs. 1 Z 1 sind nur im Gesamtausmaß von höchstens zwei Jahren, Herabsetzung bzw. Lehrpflichtermäßigung nach Abs. 1 Z 2 sind nur im
  Gesamtausmaß von höchstens fünf Jahren, Herabsetzung bzw. Lehrpflichtermäßigung nach Abs. 1 Z 3 sind nur im Gesamtausmaß von höchstens zehn Jahren zulässig. Herabsetzung bzw. Lehrpflichtermäßigung nach
  Abs. 1 Z 2 und nach Abs. 1 Z 3 dürfen zusammen ein Gesamtausmaß von zehn Jahren nicht übersteigen.“
* **§ 45 Abs 1 und 2 LDG:** „Die Jahresnorm bzw. Lehrverpflichtung des Landeslehrers kann auf seinen Antrag bis auf die Hälfte des für eine Vollbeschäftigung vorgeschriebenen Ausmaßes herabgesetzt werden,
  wenn der Verwendung im verlangten Ausmaß keine wichtigen dienstlichen Interessen entgegenstehen. (2) Das Ausmaß der Herabsetzung ist so festzulegen, daß die verbleibende Unterrichtstätigkeit ganze
  Unterrichtsstunden umfaßt. Die verbleibende Jahresnorm bzw. Lehrverpflichtung 1. darf nicht unter der Hälfte der für eine Vollbeschäftigung erforderlichen Jahresnorm bzw. Lehrverpflichtung und 2. muß unter
  der für eine Vollbeschäftigung erforderlichen Jahresnorm bzw. Lehrverpflichtung liegen.“
* **§ 45 Abs 3 Satz 1 und 2 LDG:** „Die Herabsetzung wird für die Dauer eines Jahres oder eines Vielfachen eines Jahres wirksam. Übersteigen die gesamten Zeiträume einer solchen Herabsetzung für einen
  Landeslehrer insgesamt zehn Jahre, bleibt das zuletzt gewährte Ausmaß der Herabsetzung ab diesem Zeitpunkt bis zu seiner allfälligen Änderung gemäß § 48 Abs. 2 dauernd wirksam.“
* **§ 45 Abs 4 LDG:** „Die Jahresnorm bzw. Lehrverpflichtung darf nicht herabgesetzt werden: 1. während einer Verwendung auf einem Arbeitsplatz an einer im Ausland gelegenen Dienststelle; 2. in den übrigen
  Fällen, wenn der Landeslehrer infolge der Herabsetzung der Jahresnorm bzw. Lehrverpflichtung aus wichtigen dienstlichen Gründen weder im Rahmen seines bisherigen Arbeitsplatzes noch auf einem anderen
  seiner dienstrechtlichen Stellung zumindest entsprechenden Arbeitsplatz verwendet werden könnte.“
* **§ 46 Abs 1 und 2 LDG:** „Die Jahresnorm bzw. Lehrverpflichtung des vollbeschäftigten Landeslehrers ist auf seinen Antrag zur Betreuung 1. eines eigenen Kindes, 2. eines Wahl- oder Pflegekindes oder 3. eines
  sonstigen Kindes, für dessen Unterhalt der Landeslehrer und (oder) sein Ehegatte überwiegend aufkommen, bis auf die Hälfte des für eine Vollbeschäftigung vorgesehenen Ausmaßes herabzusetzen. § 45 Abs. 2 und 4
  ist anzuwenden. (2) Die Herabsetzung wird für die Dauer eines Jahres oder des Vielfachen eines Jahres oder bis zur Vollendung des achten Lebensjahres des Kindes wirksam. Sie endet spätestens mit der
  Vollendung des achten Lebensjahres des Kindes.“
* **§ 46 Abs 3 und 4 LDG:** „Eine solche Herabsetzung ist nur zulässig, wenn 1. das Kind dem Haushalt des Landeslehrers angehört und 2. der Landeslehrer das Kind überwiegend selbst betreuen will. (4) Der
  Landeslehrer hat den Antrag auf Herabsetzung der Jahresnorm bzw. Lehrverpflichtung spätestens zwei Monate vor dem gewollten Wirksamkeitsbeginn zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §43" --gericht Vwgh --text` (91 Treffer, die ersten zehn gelesen) `"LDG 1984 §44"` (10 Treffer, alle gelesen; Rechtssätze zur Studienermäßigung und zum Feststellungsinteresse, ohne Zahlen, nicht modelliert) und `"LDG 1984 §45"` (10 Treffer, alle gelesen); `"LDG 1984 §46"` ergibt 0 Treffer.
* **VwGH Ro 2015/12/0002 (ECLI:AT:VWGH:2017:RO2015120002.J02):** „Für die Einordnung der Landeslehrer in eine der in § 43 Abs. 1 Z 1 LDG 1984 genannten Kategorien ist jene Schule maßgeblich, an der sie als
  Lehrkraft tätig sind, auch wenn ihre Stammschule einer anderen Kategorie zuzuordnen wäre“. Der Lehrertyp (`LDG.Lehrverpflichtung.Lehrertyp`) ist deshalb der der Schule der Verwendung.
* **VwGH 2006/12/0085 (ECLI:AT:VWGH:2006:2006120085.X01):** „Nach Auffassung des Verwaltungsgerichtshofes hat die Herabsetzung der Lehrverpflichtung gemäß § 45 LDG 1984 durch die Erlassung eines rechtsgestaltenden
  Bescheides zu erfolgen, aus welchem das präzise Ausmaß der herabgesetzten Lehrverpflichtung hervorzugehen hat.“ Das Modell prüft die Voraussetzungen; der Bescheid ist nicht modelliert.
* **VwGH Ro 2019/12/0006 (ECLI:AT:VWGH:2020:RO2019120006.J02):** „Zu einer Herabsetzung der regelmäßigen Wochendienstzeit gemäß § 50a Abs. 1 BDG 1979 zur Vermeidung einer amtswegigen Ruhestandsversetzung ist die
  Dienstbehörde nicht verpflichtet“. Die Herabsetzung ist deshalb in § 45 nur auf Antrag und unter dem Vorbehalt wichtiger dienstlicher Interessen modelliert (`LDG.Lehrverpflichtung.herabsetzung45`).

## Befunde

* **Jahresnorm (`jahresnorm_grenze`):** 1 736 Jahresstunden für die, deren 43. Geburtstag vor dem 1. März des Schuljahres liegt; wer am 28. 2. 1984 geboren ist (43. Geburtstag am 28. 2. 2027), hat im
  Schuljahr 2026/27 1 736, wer am 1. 3. 1984 geboren ist 1 776; wer am 29. 2. 1984 geboren ist, hat den 43. Geburtstag nach der Klemmregel am 28. 2. 2027 und damit 1 736 (Lesart, siehe unten).
* **Rahmen passt immer (`rahmen_passt_in_jahresnorm`, `sonstige_mindestens_201`):** Für jeden Lehrertyp und jede Unterrichtsverpflichtung innerhalb des Rahmens bleiben für Z 3 mindestens 201 Jahresstunden, so
  viel, wie Abs 3 Z 1 bis 4 festlegt (100 + 66 + 20 + 15; wörtlich für jede Landeslehrperson gerechnet, auch ohne Klassenvorstand, Lesart); der Rest ist für die besonderen Tätigkeiten nach Z 5 vorzusehen.
* **Zwei Fassungen (`abs2a_fassungen`):** Bis 31. 8. 2027 kann an einer allgemeinbildenden Pflichtschule mit weniger als 15 Klassen für höchstens zwei Landeslehrpersonen die Untergrenze für die
  Verwaltungsunterstützung der Schulleitung unterschritten werden; ab 1. 9. 2027 nicht mehr (dann nur noch „in besonders berücksichtigungswürdigen Fällen“).
* **Herabsetzung aus gesundheitlichen Gründen (`herabsetzung44_grenzen`):** Höchstens die Hälfte, mindestens 360 Jahresstunden Unterricht, höchstens 24 Monate; Z 2 höchstens 60 Monate, Z 3 höchstens 120 Monate,
  Z 2 und Z 3 zusammen höchstens 120.
* **Herabsetzung aus beliebigem Anlass (`herabsetzung45_grenzen`, `ueber_zehn_jahre_dauernd`):** Die verbleibende Lehrverpflichtung liegt zwischen der Hälfte (einschließlich) und der vollen (ausschließlich);
  übersteigt die Summe der Zeiträume zehn Jahre (120 Monate), bleibt das zuletzt gewährte Ausmaß dauernd wirksam.
* **Kindbezogene Herabsetzung (`kind_antrag_grenze`, `kind_ende_vor_achtem`):** Der Antrag ist rechtzeitig, wenn der Tag gleicher Benennung zwei Monate nach der Antragstellung nicht nach dem Wirksamkeitsbeginn liegt;
  die Herabsetzung endet spätestens mit Ablauf des Vortags des achten Geburtstags des Kindes, außer bei einem behinderten Kind, für das erhöhte Familienbeihilfe bezogen wird (Abs 6).

**Annahmen und Lesarten:**
* „Vor dem 1. März des betreffenden Schuljahres“ ist der 1. März im Kalenderjahr nach dem Schuljahresbeginn (Schuljahr 2026/27: 1. März 2027). Die Auslegung folgt dem Wortlaut; eine Entscheidung dazu wurde nicht gefunden.
  Für die am 29. Februar Geborenen (der 43. Geburtstag liegt nur über die Klemmregel im Februar, `Grundlagen.Datum.geburtstag`: 28. Februar) wäre bei der Lesart „1. März“ die Jahresnorm im Schuljahr 2026/27 1 776 statt 1 736; das Modell entscheidet nicht (Lesart, keine Entscheidung gefunden). **Issue-Kandidat.**
* „Bei Lehrern für einzelne Unterrichtsgegenstände gilt abweichend von Z 1 und 2 jeweils ausschließlich das in Z 1 und 2 genannte Höchstausmaß von 792 bzw. 660 Jahresstunden“: Das Modell nimmt wörtlich 792 für Z 1 (auch an Mittelschulen, an denen das Höchstausmaß sonst 756 ist);
  der Wortlaut nennt kein anderes Höchstausmaß. **Lesart.**
* Abs 3 Z 2 („für die Erfüllung der Aufgaben eines Klassenvorstandes und für die Klassenführung 66 Jahresstunden“) nennt keine Bedingung; das Modell rechnet die 66 Stunden wörtlich für jede Landeslehrperson in `festeSonstige`
  (Summe 201), auch wenn sie weder Klassenvorstand ist noch eine Klasse führt. Ob die 66 Stunden dann entfallen (Summe 135), ist nicht entschieden; `pruefeEinteilung` meldet ein Unterschreiten der 201 Stunden deshalb als `sonstigeReichenNicht`. **Lesart, Issue-Kandidat.**
* Z 2 ist fünf Sechstel von Z 1 (ganzzahlig abgerundet; für die Werte 720, 756 und 792 exakt, `vorbereitung_exakt`). Die Aliquotierung bei nicht ganzjähriger Verwendung (Abs 1) rechnet das Modul nicht (Rundung nicht geregelt).
* Ob die Unterschreitung nach Abs 2a bei einer Landeslehrperson, die schon im Vorjahr unterstützt hat, neu zu entscheiden ist, regelt der Text nicht; das Modul prüft nur die Voraussetzungen (Fassung, Klassenzahl, höchstens zwei Personen, Ressourcen).
* Die Grenzen von höchstens zwei, fünf und zehn Jahren (§ 44 Abs 4) und von insgesamt mehr als zehn Jahren (§ 45 Abs 3) rechnen in vollen Monaten (24, 60, 120; bei § 45 Abs 3: mehr als 120).
* § 45 und § 46 rechnen die Lehrverpflichtung in ganzen Wochenstunden (`voll`, `verbleibend`); Landeslehrer mit Jahresnorm werden damit nur näherungsweise abgebildet („ganze Unterrichtsstunden“, Abs 2).
* „Vollendung des achten Lebensjahres“ (§ 46 Abs 2): nach der Konvention des Repositories (`Grundlagen.Lebensalter`) mit Ablauf des Vortags des achten Geburtstags; die Herabsetzung endet spätestens an diesem Tag. **Lesart.**
* „Spätestens zwei Monate vor dem gewollten Wirksamkeitsbeginn“ (§ 46 Abs 4): Der Antrag ist rechtzeitig, wenn der Tag zwei Monate nach der Antragstellung (`Grundlagen.Datum.plusMonate`, Klemmregel) nicht nach dem Wirksamkeitsbeginn liegt. **Lesart.**

## Nicht modelliert

* Die Aufteilung durch das landesgesetzlich zuständige Organ (schriftliche Festlegung am Beginn des Schuljahres), die Aliquotierung bei teilweiser Verwendung, das 53-Wochen-Schuljahr (§ 43 Abs 1, Abs 3 letzter Satz),
  mehrtägige Schulveranstaltungen (Abs 3), die Anrechnung ganztägiger Schulformen (Abs 5) und die Zustimmungserfordernisse (Abs 6 und 7).
* Der Ersatz bei einer Herabsetzung nach § 44 Abs 1 Z 3 (Abs 6: Aktivitätsaufwand und 50 % Zuschlag), die Minderung der Bezüge (§ 44 Abs 5, Gehaltsgesetz), die Herabsetzung aus Anlass einer Pflegeteilzeit (§ 46a),
  Karenz, Freistellung (siehe `LDG.Freistellung`) und die Änderung des Ausmaßes (§ 48).
* § 43 Abs 4 (Unterricht in nicht lehrbefähigten Gegenständen, Vertretungsstunden, Freigegenstände, unverbindliche Übungen, Förderunterricht), § 44 Abs 2 (Herabsetzung nach Abs 1 Z 2 oder 3 nur bei Bedachtnahme auf die Erfordernisse des Unterrichts
  und wenn die Tätigkeit nicht neben den lehramtlichen Pflichten ausgeübt werden kann) und die Wirkung der Herabsetzung auf die Jahresnorm im Einzelnen (§ 48): Ermessen und Wertung, kein Parameter im Modul.
* Die Berufsschullehrer (§ 52 mit eigener Jahresnorm: `LDG.Berufsschule`), die Abgeltung von Mehrdienst (`LDG.Mehrdienst`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Lehrverpflichtung

open Grundlagen
open Grundlagen.Datum
open BDG.Ruhestand

/-! ## Jahresnorm und Rahmen (§ 43 LDG) -/

/-- § 43 Abs 1: Die Jahresnorm in Jahresstunden. `geb` ist der Geburtstag der Landeslehrperson, `schuljahr` das Kalenderjahr des Schuljahresbeginns (Schuljahr 2026/27: 2026).
    1 736 für die, deren 43. Geburtstag vor dem 1. März des Schuljahres (1. März des Folgejahres, Lesart) liegt, sonst 1 776. -/
def jahresnorm (geb : Datum) (schuljahr : Nat) : Nat :=
  if lt (geburtstag geb 43) ⟨schuljahr + 1, 3, 1⟩ then 1736 else 1776

/-- Grenzen der Altersstaffel (Schuljahr 2026/27, Stichtag 1. 3. 2027): Geburt 28. 2. 1984 (43. Geburtstag 28. 2. 2027) hat 1 736, Geburt 1. 3. 1984 (43. Geburtstag 1. 3. 2027, nicht vor dem 1. 3. 2027) hat 1 776.
    Geburt 29. 2. 1984: 2027 ist kein Schaltjahr, der 43. Geburtstag ist nach der Klemmregel der 28. 2. 2027, also 1 736 (Lesart; fiele er auf den 1. 3. 2027, wären es 1 776). Im Schuljahr 2027/28 (Stichtag 1. 3. 2028)
    liegt der 43. Geburtstag der Geburt 1. 3. 1984 (1. 3. 2027) davor: 1 736. -/
theorem jahresnorm_grenze :
    jahresnorm ⟨1984, 2, 28⟩ 2026 = 1736 ∧ jahresnorm ⟨1984, 3, 1⟩ 2026 = 1776 ∧
    jahresnorm ⟨1984, 2, 29⟩ 2026 = 1736 ∧ jahresnorm ⟨1984, 3, 1⟩ 2027 = 1736 ∧
    jahresnorm ⟨1985, 3, 1⟩ 2027 = 1776 := by
  decide

/-- Die Lehrertypen, für die § 43 Abs 1 verschiedene Rahmen vorsieht (maßgeblich ist die Schule der Verwendung, VwGH Ro 2015/12/0002). -/
inductive Lehrertyp where
  /-- Volks- und Sonderschulen: Unterrichtsverpflichtung 720 bis 792 Jahresstunden. -/
  | volksOderSonderschule
  /-- Mittelschulen, Polytechnische Schulen und nach dem Lehrplan der Mittelschule geführte Sonderschulen: 720 bis 756. -/
  | mittelschuleOderPts
  /-- Zweisprachiger Unterricht an Volksschulen nach den Minderheiten-Schulgesetzen: 720. -/
  | zweisprachig
  /-- Lehrer für einzelne Unterrichtsgegenstände: ausschließlich das Höchstausmaß 792 (Lesart, siehe oben). -/
  | einzelneGegenstaende
  /-- Lehrer für einzelne Unterrichtsgegenstände mit mindestens 360 Jahresstunden im zweisprachigen Unterricht: 720. -/
  | einzelneGegenstaendeZweisprachig
  deriving DecidableEq, Repr

/-- Der Rahmen der Unterrichtsverpflichtung (Z 1) in Jahresstunden: (Untergrenze, Obergrenze). -/
def unterrichtsrahmen : Lehrertyp → Nat × Nat
  | .volksOderSonderschule => (720, 792)
  | .mittelschuleOderPts => (720, 756)
  | .zweisprachig => (720, 720)
  | .einzelneGegenstaende => (792, 792)
  | .einzelneGegenstaendeZweisprachig => (720, 720)

/-- Z 2: Die mit `unterricht` Jahresstunden Unterricht verbundenen Jahresstunden für Vor- und Nachbereitung und Korrekturarbeiten: fünf Sechstel (abgerundet). -/
def vorbereitung (unterricht : Nat) : Nat := unterricht * 5 / 6

/-- Befund: Für durch sechs teilbare Unterrichtsstunden ist Z 2 exakt fünf Sechstel; 720 ergibt 600, 756 ergibt 630, 792 ergibt 660. -/
theorem vorbereitung_exakt (z1 : Nat) (h : z1 % 6 = 0) : 6 * vorbereitung z1 = 5 * z1 := by
  unfold vorbereitung
  omega

/-- Die Werte des Gesetzes: 720 ergibt 600 und 792 ergibt 660 (die Grenzen der Z 2); 756 ergibt 630. -/
theorem vorbereitung_werte : vorbereitung 720 = 600 ∧ vorbereitung 756 = 630 ∧ vorbereitung 792 = 660 := by decide

/-- Befund: Der Rahmen ist nie leer: Die Untergrenze liegt nie über der Obergrenze. -/
theorem rahmen_nicht_leer (t : Lehrertyp) : (unterrichtsrahmen t).1 ≤ (unterrichtsrahmen t).2 := by
  cases t <;> decide

/-- Befund: Der größte Rahmen (Unterricht und Vor- und Nachbereitung zusammen höchstens 792 + 660 = 1 452) passt in jede Jahresnorm (1 736 und 1 776). -/
theorem rahmen_passt_in_jahresnorm (t : Lehrertyp) :
    (unterrichtsrahmen t).2 + vorbereitung (unterrichtsrahmen t).2 ≤ 1736 := by
  cases t <;> decide

/-- Abs 3 Z 1 bis 4: Die festgelegten Jahresstunden der sonstigen Tätigkeiten: 100 (sonstige lehramtliche Pflichten) + 66 (Klassenvorstand oder Klassenführung) + 20 (Vertretung) + 15 (Fortbildung). Wörtlich für jede Landeslehrperson gerechnet (Lesart: Z 2 nennt keine Bedingung). -/
def festeSonstige : Nat := 100 + 66 + 20 + 15

/-- Z 3: die Jahresstunden für sonstige Tätigkeiten: Jahresnorm weniger Unterricht (Z 1) und Vor- und Nachbereitung (Z 2); fehlt es an Stunden, 0 (die Prüfung `LDG.Lehrverpflichtung.pruefeEinteilung` meldet es). -/
def sonstige (jahresnorm unterricht : Nat) : Nat := jahresnorm - (unterricht + vorbereitung unterricht)

/-- Befund: Innerhalb des Rahmens bleiben für Z 3 immer mindestens 201 Jahresstunden (so viel legt Abs 3 Z 1 bis 4 fest) – bei beiden Jahresnormen; der Rest ist für Z 5 vorzusehen. -/
theorem sonstige_mindestens_201 (t : Lehrertyp) (z1 : Nat) (h : (unterrichtsrahmen t).1 ≤ z1 ∧ z1 ≤ (unterrichtsrahmen t).2) :
    festeSonstige ≤ sonstige 1736 z1 ∧ festeSonstige ≤ sonstige 1776 z1 := by
  have hmax : z1 ≤ 792 := by
    cases t <;> simp [unterrichtsrahmen] at h <;> omega
  unfold sonstige festeSonstige vorbereitung
  omega

/-- Welche Fassung des § 43 gilt am Stichtag? `none` vor dem 1. 9. 2026 (frühere Fassung mit anderem Abs 2a, nicht modelliert). -/
inductive Fassung where
  /-- Vom 1. 9. 2026 bis 31. 8. 2027: Abs 2a gilt (`NOR40277180`). -/
  | mitAbs2a
  /-- Ab 1. 9. 2027: Abs 2a ist aufgehoben (`NOR40277186`). -/
  | ohneAbs2a
  deriving DecidableEq, Repr

/-- Die Fassung am `stichtag`. Vor dem 1. 9. 2026 nicht modelliert. -/
def fassungAm (stichtag : Datum) : Option Fassung :=
  if lt stichtag ⟨2026, 9, 1⟩ then none
  else if lt stichtag ⟨2027, 9, 1⟩ then some .mitAbs2a
  else some .ohneAbs2a

/-- Grenzen der Fassungen: 31. 8. 2026 nicht modelliert, 1. 9. 2026 mit Abs 2a, 31. 8. 2027 mit Abs 2a, 1. 9. 2027 ohne. -/
theorem fassungen_grenzen :
    fassungAm ⟨2026, 8, 31⟩ = none ∧ fassungAm ⟨2026, 9, 1⟩ = some .mitAbs2a ∧
    fassungAm ⟨2027, 8, 31⟩ = some .mitAbs2a ∧ fassungAm ⟨2027, 9, 1⟩ = some .ohneAbs2a := by
  decide

/-- § 43 Abs 2a (nur Fassung bis 31. 8. 2027): Die Untergrenzen dürfen für die verwaltungsmäßige Unterstützung der Schulleitung unterschritten werden, wenn die Schule allgemeinbildend ist und weniger als
    15 Klassen hat, die Ressourcen reichen und es um eine oder zwei Landeslehrpersonen geht. `unterstuetzte` ist die Zahl der Landeslehrpersonen, für die das gilt. -/
def abs2aGreift (f : Fassung) (klassen unterstuetzte : Nat) (ressourcen : Bool) : Bool :=
  decide (f = .mitAbs2a) && decide (klassen < 15) && decide (1 ≤ unterstuetzte) && decide (unterstuetzte ≤ 2) && ressourcen

/-- Befund (zwei Fassungen): Mit 14 Klassen und zwei unterstützten Lehrpersonen greift Abs 2a in der Fassung bis 31. 8. 2027, nicht in der ab 1. 9. 2027; bei 15 Klassen, drei Personen, fehlenden
    Ressourcen und keiner Person nie. -/
theorem abs2a_fassungen :
    abs2aGreift .mitAbs2a 14 2 true = true ∧ abs2aGreift .ohneAbs2a 14 2 true = false ∧
    abs2aGreift .mitAbs2a 15 2 true = false ∧ abs2aGreift .mitAbs2a 14 3 true = false ∧
    abs2aGreift .mitAbs2a 14 0 true = false ∧ abs2aGreift .mitAbs2a 14 2 false = false := by
  decide

/-- Die Angaben für die Prüfung einer Diensteinteilung (§ 43 Abs 1 bis 3). Alle Felder sind Angaben des Aufrufers. -/
structure Einteilung where
  /-- Die Fassung des § 43 am Stichtag. -/
  fassung : Fassung
  /-- Der Lehrertyp der Schule der Verwendung. -/
  typ : Lehrertyp
  /-- Die Jahresnorm in Jahresstunden (`LDG.Lehrverpflichtung.jahresnorm`, gegebenenfalls herabgesetzt). -/
  jahresnorm : Nat
  /-- Die vorgesehene Unterrichtsverpflichtung (Z 1) in Jahresstunden. -/
  unterricht : Nat
  /-- Ein besonders berücksichtigungswürdiger Fall im Sinn des Abs 2 Satz 1 liegt vor (Wertung). -/
  besonderer : Bool
  /-- Die Zahl der Klassen der Schule (für Abs 2a). -/
  klassen : Nat
  /-- Die Zahl der Landeslehrpersonen, für die die Unterschreitung nach Abs 2a gelten soll. -/
  unterstuetzte : Nat
  /-- Die Ressourcen für Abs 2a reichen (Wertung). -/
  ressourcen : Bool
  /-- Die Überschreitung der Jahresnorm ist für den ordnungsgemäßen Schulbetrieb zwingend notwendig und nicht vermeidbar (Abs 2 Satz 3, Wertung). -/
  zwingend : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Diensteinteilung. -/
inductive Pruefung where
  /-- Die Unterrichtsverpflichtung liegt im Rahmen; Z 2, Z 3 und der für Z 5 verbleibende Rest. -/
  | imRahmen (vorbereitung sonstige besondere : Nat)
  /-- Außerhalb des Rahmens, aber durch Abs 2 oder Abs 2a gedeckt. -/
  | ausnahmsweise (vorbereitung sonstige besondere : Nat)
  /-- Außerhalb des Rahmens ohne Ausnahmegrund. -/
  | ausserhalbOhneAusnahme
  /-- Die Jahresnorm wird um so viele Stunden überschritten; zulässig nur, wenn es zwingend notwendig ist (Abs 2 Satz 3). -/
  | ueberschreitungZwingend (stunden : Nat)
  /-- Die Jahresnorm wird um so viele Stunden überschritten, ohne dass es zwingend notwendig ist. -/
  | ueberschreitungUnzulaessig (stunden : Nat)
  /-- Für Abs 3 Z 1 bis 4 fehlen so viele Jahresstunden in Z 3. -/
  | sonstigeReichenNicht (fehlend : Nat)
  deriving DecidableEq, Repr

/-- § 43 Abs 1 bis 3: Prüfung einer Diensteinteilung. -/
def pruefeEinteilung (e : Einteilung) : Pruefung :=
  let z2 := vorbereitung e.unterricht
  let summe := e.unterricht + z2
  let rahmen := unterrichtsrahmen e.typ
  if e.jahresnorm < summe then
    if decide (rahmen.2 < e.unterricht) && e.zwingend then .ueberschreitungZwingend (summe - e.jahresnorm)
    else .ueberschreitungUnzulaessig (summe - e.jahresnorm)
  else if e.jahresnorm - summe < festeSonstige then .sonstigeReichenNicht (festeSonstige - (e.jahresnorm - summe))
  else if rahmen.1 ≤ e.unterricht && e.unterricht ≤ rahmen.2 then
    .imRahmen z2 (e.jahresnorm - summe) (e.jahresnorm - summe - festeSonstige)
  else if (decide (e.unterricht < rahmen.1) && abs2aGreift e.fassung e.klassen e.unterstuetzte e.ressourcen) || e.besonderer then
    .ausnahmsweise z2 (e.jahresnorm - summe) (e.jahresnorm - summe - festeSonstige)
  else .ausserhalbOhneAusnahme

/-- Beispiele (Volksschule, Jahresnorm 1 776, alle Ausgänge): 756 Jahresstunden Unterricht liegen im Rahmen (Z 2 630, Z 3 390, davon 189 für Z 5); 700 Stunden darunter ohne Grund nicht,
    mit einem besonders berücksichtigungswürdigen Fall oder (in der Fassung mit Abs 2a) bei 14 Klassen und einer unterstützten Person ausnahmsweise; 800 Stunden darüber nur mit besonderem Fall;
    1 100 Stunden Unterricht überschreiten die Jahresnorm (zwingend notwendig oder nicht); bei Jahresnorm 1 500 und 792 Stunden bleiben für Z 3 nur 48 Stunden, 153 zu wenig für 201. -/
example :
    let e : Einteilung := ⟨.mitAbs2a, .volksOderSonderschule, 1776, 756, false, 20, 0, false, false⟩
    pruefeEinteilung e = .imRahmen 630 390 189 ∧
    pruefeEinteilung { e with unterricht := 700 } = .ausserhalbOhneAusnahme ∧
    pruefeEinteilung { e with unterricht := 700, besonderer := true } = .ausnahmsweise 583 493 292 ∧
    pruefeEinteilung { e with unterricht := 700, klassen := 14, unterstuetzte := 1, ressourcen := true } = .ausnahmsweise 583 493 292 ∧
    pruefeEinteilung { e with unterricht := 700, klassen := 14, unterstuetzte := 1, ressourcen := true, fassung := .ohneAbs2a } = .ausserhalbOhneAusnahme ∧
    pruefeEinteilung { e with unterricht := 800 } = .ausserhalbOhneAusnahme ∧
    pruefeEinteilung { e with unterricht := 800, besonderer := true } = .ausnahmsweise 666 310 109 ∧
    pruefeEinteilung { e with unterricht := 1100 } = .ueberschreitungUnzulaessig 240 ∧
    pruefeEinteilung { e with unterricht := 1100, zwingend := true } = .ueberschreitungZwingend 240 ∧
    pruefeEinteilung { e with unterricht := 792, jahresnorm := 1500 } = .sonstigeReichenNicht 153 := by
  decide

/-- Befund (zwei Fassungen): Dieselbe Diensteinteilung (Volksschule, 700 Jahresstunden Unterricht, Jahresnorm 1 776, 14 Klassen, eine unterstützte Person, Ressourcen vorhanden, kein besonderer Fall) ist in der
    Fassung bis 31. 8. 2027 ausnahmsweise zulässig, in der Fassung ab 1. 9. 2027 nicht. -/
theorem einteilung_fassungswechsel :
    pruefeEinteilung ⟨.mitAbs2a, .volksOderSonderschule, 1776, 700, false, 14, 1, true, false⟩ = .ausnahmsweise 583 493 292 ∧
    pruefeEinteilung ⟨.ohneAbs2a, .volksOderSonderschule, 1776, 700, false, 14, 1, true, false⟩ = .ausserhalbOhneAusnahme := by
  decide

/-! ## Herabsetzung aus den Gründen des § 44 LDG -/

/-- Die Gründe einer Herabsetzung nach § 44 Abs 1. -/
inductive Grund44 where
  /-- Z 1: gesundheitliche Gründe in der Person des Landeslehrers. -/
  | gesundheit
  /-- Z 2: öffentliches Interesse (Tätigkeit mit pädagogischer Praxis, Rückwirkung auf den Unterricht). -/
  | oeffentlichesInteresse
  /-- Z 3: andere Tätigkeiten auf kulturellem, sozialem, religiösem, sportlichem oder wissenschaftlichem Gebiet, wenn Ersatz nach Abs 6 geleistet wird. -/
  | andereTaetigkeit
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Herabsetzung nach § 44. -/
inductive Pruefung44 where
  /-- Die zahlenmäßigen Voraussetzungen sind erfüllt. -/
  | zulaessig
  /-- Z 1: Die Herabsetzung beträgt mehr als die Hälfte (Abs 3 Satz 1). -/
  | mehrAlsHaelfte
  /-- Z 1 bei herabgesetzter Jahresnorm: Die verbleibende Unterrichtsverpflichtung liegt unter 360 Jahresstunden (Abs 3 Satz 1). -/
  | unterrichtUnter360
  /-- Z 2 und 3: Es bleibt keine dauernde Unterrichtserteilung in zumindest einem Unterrichtsgegenstand (Abs 3 Satz 2). -/
  | keineDauerndeUnterrichtserteilung
  /-- Die zulässige Gesamtdauer wird um so viele Monate überschritten (Abs 4). -/
  | dauerUeberschritten (monate : Nat)
  /-- Z 3: Es wird kein Ersatz geleistet. -/
  | ersatzFehlt
  deriving DecidableEq, Repr

/-- § 44 Abs 4: Die zulässige Gesamtdauer in Monaten je Grund: 24, 60, 120. -/
def hoechstdauer44 : Grund44 → Nat
  | .gesundheit => 24
  | .oeffentlichesInteresse => 60
  | .andereTaetigkeit => 120

/-- § 44 Abs 3 und 4 (und Abs 1 Z 3): Prüfung der Herabsetzung. `prozent` ist das Ausmaß der Herabsetzung in Prozent der Vollbeschäftigung, `unterricht` die verbleibende Unterrichtsverpflichtung in Jahresstunden bei
    herabgesetzter Jahresnorm, `dauerndeUnterrichtserteilung` sagt, ob mit ihr dauernd in zumindest einem Unterrichtsgegenstand unterrichtet wird, `bisher` und `neu` die Monate früherer und beantragter Herabsetzungen
    desselben Grundes, `bisherAndere` die Monate des anderen Grundes aus Z 2 und Z 3 (für die gemeinsame Grenze von zehn Jahren), `bildstellenleiter` die Tätigkeit als Landes- oder Bezirksbildstellenleiter
    (keine zeitliche Beschränkung), `ersatz` ob nach Abs 6 Ersatz geleistet wird. -/
def herabsetzung44 (g : Grund44) (prozent unterricht : Nat) (dauerndeUnterrichtserteilung : Bool) (bisher neu bisherAndere : Nat)
    (bildstellenleiter ersatz : Bool) : Pruefung44 :=
  if g = .gesundheit && decide (50 < prozent) then .mehrAlsHaelfte
  else if g = .gesundheit && decide (unterricht < 360) then .unterrichtUnter360
  else if g ≠ .gesundheit && !dauerndeUnterrichtserteilung then .keineDauerndeUnterrichtserteilung
  else if g = .andereTaetigkeit && !ersatz then .ersatzFehlt
  else if !bildstellenleiter && decide (hoechstdauer44 g < bisher + neu) then .dauerUeberschritten (bisher + neu - hoechstdauer44 g)
  else if !bildstellenleiter && g ≠ .gesundheit && decide (120 < bisher + neu + bisherAndere) then
    .dauerUeberschritten (bisher + neu + bisherAndere - 120)
  else .zulaessig

/-- Grenzen: Gesundheit: 50 % und 360 Stunden und 24 Monate gerade zulässig, 51 %, 359 Stunden und 25 Monate nicht; Z 2: 60 Monate gerade zulässig, 61 nicht; Z 3 mit Ersatz: 120 gerade zulässig, ohne Ersatz nicht;
    Z 2 und Z 3 zusammen höchstens 120 (60 + 60 zulässig, 61 + 60 nicht); Bildstellenleiter ohne Beschränkung. -/
theorem herabsetzung44_grenzen :
    herabsetzung44 .gesundheit 50 360 true 12 12 0 false false = .zulaessig ∧
    herabsetzung44 .gesundheit 51 360 true 0 12 0 false false = .mehrAlsHaelfte ∧
    herabsetzung44 .gesundheit 50 359 true 0 12 0 false false = .unterrichtUnter360 ∧
    herabsetzung44 .gesundheit 50 360 true 12 13 0 false false = .dauerUeberschritten 1 ∧
    herabsetzung44 .oeffentlichesInteresse 30 400 true 48 12 0 false false = .zulaessig ∧
    herabsetzung44 .oeffentlichesInteresse 30 400 true 48 13 0 false false = .dauerUeberschritten 1 ∧
    herabsetzung44 .oeffentlichesInteresse 30 400 false 0 12 0 false false = .keineDauerndeUnterrichtserteilung ∧
    herabsetzung44 .andereTaetigkeit 30 400 true 108 12 0 false true = .zulaessig ∧
    herabsetzung44 .andereTaetigkeit 30 400 true 0 12 0 false false = .ersatzFehlt ∧
    herabsetzung44 .oeffentlichesInteresse 30 400 true 0 60 60 false false = .zulaessig ∧
    herabsetzung44 .oeffentlichesInteresse 30 400 true 0 60 61 false false = .dauerUeberschritten 1 ∧
    herabsetzung44 .andereTaetigkeit 30 400 true 0 60 61 false true = .dauerUeberschritten 1 ∧
    herabsetzung44 .andereTaetigkeit 30 400 true 120 60 0 true true = .zulaessig := by
  decide

/-- Befund: Wer als Bildstellenleiter tätig ist, unterliegt keiner zeitlichen Beschränkung (Abs 4 Satz 3): bei Z 2 und Z 3 gibt es nie ein Ergebnis `dauerUeberschritten`. -/
theorem bildstellenleiter_keine_dauergrenze (g : Grund44) (p u : Nat) (d : Bool) (b n a : Nat) (e : Bool) (m : Nat) :
    herabsetzung44 g p u d b n a true e ≠ .dauerUeberschritten m := by
  unfold herabsetzung44
  repeat' split
  all_goals simp_all

/-! ## Herabsetzung aus beliebigem Anlass (§ 45 LDG) -/

/-- Ergebnis der Prüfung einer Herabsetzung nach § 45. -/
inductive Pruefung45 where
  /-- Die Voraussetzungen des § 45 sind erfüllt (mit Bescheid festzusetzen). -/
  | zulaessig
  /-- Die verbleibende Lehrverpflichtung liegt unter der Hälfte der vollen (Abs 2 Z 1). -/
  | unterHaelfte
  /-- Die verbleibende Lehrverpflichtung liegt nicht unter der vollen (Abs 2 Z 2): keine Herabsetzung. -/
  | nichtHerabgesetzt
  /-- Verwendung an einer Dienststelle im Ausland (Abs 4 Z 1). -/
  | verbotAusland
  /-- Wegen der Herabsetzung wäre die Verwendung aus wichtigen dienstlichen Gründen nicht möglich (Abs 4 Z 2). -/
  | verbotKeineVerwendung
  /-- Der Verwendung im verlangten Ausmaß stehen wichtige dienstliche Interessen entgegen (Abs 1). -/
  | dienstlicheInteressen
  deriving DecidableEq, Repr

/-- § 45 Abs 1, 2 und 4: Prüfung. `voll` und `verbleibend` sind die volle und die verbleibende Lehrverpflichtung in ganzen Wochenstunden (Abs 2: „ganze Unterrichtsstunden“). Reihenfolge: Ausmaß, Verbote, Interessen. -/
def herabsetzung45 (voll verbleibend : Nat) (ausland keineVerwendung dienstlicheInteressen : Bool) : Pruefung45 :=
  if voll ≤ verbleibend then .nichtHerabgesetzt
  else if 2 * verbleibend < voll then .unterHaelfte
  else if ausland then .verbotAusland
  else if keineVerwendung then .verbotKeineVerwendung
  else if dienstlicheInteressen then .dienstlicheInteressen
  else .zulaessig

/-- Grenzen bei 22 Wochenstunden Vollbeschäftigung: 11 verbleibende (genau die Hälfte) zulässig, 10 darunter; 21 zulässig, 22 keine Herabsetzung; ungerade Vollzeit (21): 11 verbleibende liegen über der Hälfte (10,5)
    und sind zulässig, 10 liegen darunter; die Verbote und die dienstlichen Interessen gehen der Zulässigkeit vor. -/
theorem herabsetzung45_grenzen :
    herabsetzung45 22 11 false false false = .zulaessig ∧ herabsetzung45 22 10 false false false = .unterHaelfte ∧
    herabsetzung45 22 21 false false false = .zulaessig ∧ herabsetzung45 22 22 false false false = .nichtHerabgesetzt ∧
    herabsetzung45 21 11 false false false = .zulaessig ∧ herabsetzung45 21 10 false false false = .unterHaelfte ∧
    herabsetzung45 22 11 true false false = .verbotAusland ∧ herabsetzung45 22 11 false true false = .verbotKeineVerwendung ∧
    herabsetzung45 22 11 false false true = .dienstlicheInteressen := by
  decide

/-- Befund: Eine zulässige Herabsetzung lässt immer mindestens die Hälfte und weniger als die volle Lehrverpflichtung übrig. -/
theorem herabsetzung45_zulaessig_zwischen (v r : Nat) (a k d : Bool) (h : herabsetzung45 v r a k d = .zulaessig) :
    v ≤ 2 * r ∧ r < v := by
  unfold herabsetzung45 at h
  repeat' split at h
  all_goals first | (simp at h; done) | skip
  all_goals omega

/-- Abs 3 Satz 2: Wirkt die Herabsetzung über die zehnjährige Gesamtdauer hinaus? Übersteigen die Zeiträume zusammen zehn Jahre (mehr als 120 Monate), bleibt das zuletzt gewährte Ausmaß dauernd wirksam. -/
inductive Wirkung where
  /-- Die Herabsetzung bleibt befristet. -/
  | befristet
  /-- Das zuletzt gewährte Ausmaß bleibt dauernd wirksam, bis es nach § 48 Abs 2 geändert wird. -/
  | dauernd
  deriving DecidableEq, Repr

/-- Die Wirkung bei `bisher` Monaten früherer und `neu` Monaten neu gewährter Herabsetzung. -/
def wirkung45 (bisher neu : Nat) : Wirkung := if 120 < bisher + neu then .dauernd else .befristet

/-- Befund: Bei insgesamt 120 Monaten (zehn Jahren) bleibt die Herabsetzung befristet, bei 121 wird sie dauernd. -/
theorem ueber_zehn_jahre_dauernd :
    wirkung45 108 12 = .befristet ∧ wirkung45 108 13 = .dauernd ∧ wirkung45 0 12 = .befristet := by
  decide

/-! ## Herabsetzung zur Betreuung eines Kindes (§ 46 LDG) -/

/-- § 46 Abs 4: Ist der Antrag spätestens zwei Monate vor dem gewollten Wirksamkeitsbeginn gestellt? Lesart: Der Tag gleicher Benennung zwei Monate nach der Antragstellung liegt nicht nach dem Beginn. -/
def antragRechtzeitig (antrag beginn : Datum) : Bool := le (plusMonate antrag 2) beginn

/-- Grenzen: Antrag am 1. 10. 2026 für Beginn 1. 12. 2026 rechtzeitig, Antrag am 2. 10. 2026 nicht; Antrag am 31. 12. 2026 für Beginn 28. 2. 2027 (Klemmregel) rechtzeitig, Antrag am 1. 1. 2027 nicht. -/
theorem kind_antrag_grenze :
    antragRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ = true ∧ antragRechtzeitig ⟨2026, 10, 2⟩ ⟨2026, 12, 1⟩ = false ∧
    antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧ antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ = false := by
  decide

/-- § 46 Abs 2 und 6: Der letzte Tag, bis zu dem die Herabsetzung wegen des Kindes wirksam sein kann: der Vortag des achten Geburtstags (Konvention des Repositories); bei einem behinderten Kind, für das erhöhte
    Familienbeihilfe bezogen wird, gibt es keine Grenze (`none`). -/
def kindEnde (geburtKind : Datum) (behindertErhoehteFamilienbeihilfe : Bool) : Option Datum :=
  if behindertErhoehteFamilienbeihilfe then none else some (vollendungstag geburtKind 8)

/-- Befund: Die Herabsetzung endet spätestens mit Ablauf des Vortags des achten Geburtstags: Geburt am 1. 9. 2020: 31. 8. 2028; bei einem behinderten Kind mit erhöhter Familienbeihilfe ohne Grenze. -/
theorem kind_ende_vor_achtem :
    kindEnde ⟨2020, 9, 1⟩ false = some ⟨2028, 8, 31⟩ ∧ kindEnde ⟨2020, 9, 1⟩ true = none := by
  decide

/-- Ergebnis der Prüfung einer Herabsetzung zur Betreuung eines Kindes. -/
inductive Pruefung46 where
  /-- Die Voraussetzungen sind erfüllt; die Herabsetzung kann bis höchstens zu diesem Tag wirken (`none`: keine Grenze). -/
  | zulaessig (spaetestensBis : Option Datum)
  /-- Der Landeslehrer ist nicht vollbeschäftigt (Abs 1). -/
  | nichtVollbeschaeftigt
  /-- Der Antrag ist verspätet (Abs 4). -/
  | antragVerspaetet
  /-- Das Kind gehört nicht dem Haushalt an (Abs 3 Z 1). -/
  | kindNichtImHaushalt
  /-- Der Landeslehrer will das Kind nicht überwiegend selbst betreuen (Abs 3 Z 2). -/
  | nichtSelbstBetreuen
  /-- Die verbleibende Lehrverpflichtung läge unter der Hälfte und es besteht kein Anspruch auf Kinderbetreuungsgeld (Abs 5 gilt nicht). -/
  | unterHaelfteOhneKinderbetreuungsgeld
  deriving DecidableEq, Repr

/-- § 46 Abs 1 bis 6: Prüfung. `voll` und `verbleibend` in ganzen Wochenstunden, `kbg` sagt, ob für die beantragte Dauer Anspruch auf Kinderbetreuungsgeld besteht (Abs 5). -/
def herabsetzung46 (vollbeschaeftigt : Bool) (antrag beginn geburtKind : Datum) (imHaushalt selbstBetreuen : Bool) (voll verbleibend : Nat)
    (kbg behindertErhoehteFamilienbeihilfe : Bool) : Pruefung46 :=
  if !vollbeschaeftigt then .nichtVollbeschaeftigt
  else if !antragRechtzeitig antrag beginn then .antragVerspaetet
  else if !imHaushalt then .kindNichtImHaushalt
  else if !selbstBetreuen then .nichtSelbstBetreuen
  else if 2 * verbleibend < voll && !kbg then .unterHaelfteOhneKinderbetreuungsgeld
  else .zulaessig (kindEnde geburtKind behindertErhoehteFamilienbeihilfe)

/-- Beispiele (alle Ausgänge): Antrag am 1. 10. 2026 für Beginn 1. 12. 2026; Kind geboren am 1. 9. 2020; 22 Wochenstunden voll, 11 verbleibend: zulässig bis 31. 8. 2028; mit 10 verbleibenden nur mit Anspruch auf
    Kinderbetreuungsgeld; verspäteter Antrag, Kind nicht im Haushalt, keine überwiegende Betreuung, nicht vollbeschäftigt. -/
example :
    herabsetzung46 true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ true true 22 11 false false = .zulaessig (some ⟨2028, 8, 31⟩) ∧
    herabsetzung46 true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ true true 22 10 false false = .unterHaelfteOhneKinderbetreuungsgeld ∧
    herabsetzung46 true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ true true 22 10 true false = .zulaessig (some ⟨2028, 8, 31⟩) ∧
    herabsetzung46 true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ true true 22 11 false true = .zulaessig none ∧
    herabsetzung46 true ⟨2026, 10, 2⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ true true 22 11 false false = .antragVerspaetet ∧
    herabsetzung46 true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ false true 22 11 false false = .kindNichtImHaushalt ∧
    herabsetzung46 true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ true false 22 11 false false = .nichtSelbstBetreuen ∧
    herabsetzung46 false ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ ⟨2020, 9, 1⟩ true true 22 11 false false = .nichtVollbeschaeftigt := by
  decide

end AustrianLawLean.LDG.Lehrverpflichtung
