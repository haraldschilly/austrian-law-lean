import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.LMSVG.Strafrahmen

/-!
# Verfolgung von Verwaltungsübertretungen im Lebensmittelrecht (§ 90 Abs 7 und 9, §§ 92, 93 LMSVG, Anknüpfung an das VStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. LMSVG (Gesetzesnummer 20004546): § 90 (`NOR40279514`, ab 1. 9. 2026), § 92 (`NOR40074189`),
§ 93 (`NOR40074190`). VStG (Abfrage `ris.py "Verwaltungsstrafgesetz 1991"`): § 5 (`NOR40205627`, mit Abs 1a ab 1. 1. 2019, BGBl. I Nr. 57/2018; davor `NOR12063087` ohne Abs 1a), § 9 (`NOR40095483`),
§ 17 (`NOR12063099`), § 27 (`NOR40205631`), § 31 (`NOR40205633`). § 90 Abs 7 und 9 und §§ 92 und 93 stehen unverändert seit 2006 (Abfrage `--datum 2013-12-31`: Abs 7 gleich; § 92 `NOR40074189` gilt seit 21. 1. 2006).
Eine kundgemachte Fassung ab 1. Jänner 2027 gibt es nicht.

Zitate:
* **§ 90 Abs 7 LMSVG:** „Die Verfolgung einer Person wegen einer der in den Abs. 1, 2, 3 oder 4 angeführten Verwaltungsübertretungen ist unzulässig, wenn gegen sie
  binnen Jahresfrist von der Behörde keine Verfolgungshandlung vorgenommen wurde.“
* **§ 90 Abs 9 LMSVG:** „Für Bestrafungen wegen Verletzung von Melde-, Mitwirkungs-, und Auskunftspflichten ist in erster Instanz jene Bezirksverwaltungsbehörde
  zuständig, in deren Sprengel der Melde-, Mitwirkungs- oder Auskunftspflichtige seinen Hauptwohnsitz hat, bei Fehlen eines Hauptwohnsitzes seinen sonstigen
  Wohnsitz. Trifft die Mitwirkungs- oder Auskunftspflicht juristische Personen, Personengesellschaften des Handelsrechts oder eingetragene Erwerbsgesellschaften
  oder Unternehmungen, so ist für die örtliche Zuständigkeit deren Sitz maßgebend; bei Fehlen eines Sitzes der Ort, in dem hauptsächlich die Tätigkeit
  ausgeübt wird.“
* **§ 92 Abs 1 LMSVG:** „Vor Verwertung der für verfallen erklärten Waren hat die Behörde dem Beschuldigten und der durch den Verfall betroffenen Person
  Gelegenheit zur Äußerung zu geben.“
* **§ 92 Abs 3 LMSVG:** „Unbeschadet des § 90 Abs. 6 ist der Erlös der Verwertung nach Abzug der damit verbundenen Auslagen und der etwa sonst uneinbringlichen
  Kosten des Strafverfahrens sowie auf der Sache allenfalls lastenden öffentlichen Verbindlichkeiten an den Bund abzuführen.“
* **§ 93 LMSVG:** „Die Verantwortlichkeit bestimmt sich nach § 9 VStG.“
* **VStG § 5 Abs 1:** „Wenn eine Verwaltungsvorschrift über das Verschulden nicht anderes bestimmt, genügt zur Strafbarkeit fahrlässiges Verhalten. Fahrlässigkeit ist
  bei Zuwiderhandeln gegen ein Verbot oder bei Nichtbefolgung eines Gebotes dann ohne weiteres anzunehmen, wenn zum Tatbestand einer Verwaltungsübertretung der
  Eintritt eines Schadens oder einer Gefahr nicht gehört und der Täter nicht glaubhaft macht, daß ihn an der Verletzung der Verwaltungsvorschrift kein Verschulden
  trifft.“
* **VStG § 5 Abs 1a:** „Abs. 1 zweiter Satz gilt nicht, wenn die Verwaltungsübertretung mit einer Geldstrafe von über 50 000 Euro bedroht ist.“
* **VStG § 17 Abs 1:** „Sofern die Verwaltungsvorschriften nicht anderes bestimmen, dürfen nur Gegenstände für verfallen erklärt werden, die im Eigentum des Täters oder eines Mitschuldigen stehen oder ihnen vom Verfügungsberechtigten überlassen worden sind, obwohl dieser hätte erkennen
  müssen, daß die Überlassung des Gegenstandes der Begehung einer mit Verfall bedrohten Verwaltungsübertretung dienen werde.“
* **VStG § 9 Abs 1:** „Für die Einhaltung der Verwaltungsvorschriften durch juristische Personen oder eingetragene Personengesellschaften ist, sofern die
  Verwaltungsvorschriften nicht anderes bestimmen und soweit nicht verantwortliche Beauftragte (Abs. 2) bestellt sind, strafrechtlich verantwortlich, wer zur
  Vertretung nach außen berufen ist.“
* **VStG § 9 Abs 4 Satz 1:** „Verantwortlicher Beauftragter kann nur eine Person mit Hauptwohnsitz im Inland sein, die strafrechtlich verfolgt werden kann, ihrer
  Bestellung nachweislich zugestimmt hat und der für den ihrer Verantwortung unterliegenden klar abzugrenzenden Bereich eine entsprechende Anordnungsbefugnis
  zugewiesen ist.“
* **VStG § 9 Abs 6:** „Die zur Vertretung nach außen berufenen Personen im Sinne des Abs. 1 sowie Personen im Sinne des Abs. 3 bleiben trotz Bestellung eines
  verantwortlichen Beauftragten – unbeschadet der Fälle des § 7 – strafrechtlich verantwortlich, wenn sie die Tat vorsätzlich nicht verhindert haben.“
* **VStG § 31 Abs 1 Satz 1:** „Die Verfolgung einer Person ist unzulässig, wenn gegen sie binnen einer Frist von einem Jahr keine Verfolgungshandlung (§ 32 Abs. 2)
  vorgenommen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §90" --gericht Vwgh`, `"LMSVG §92" --gericht Vwgh` (zwei Treffer), `"VStG §9" --gericht Vwgh` (2471 Treffer, die ersten
zehn gelesen).
* **VwGH Ra 2018/10/0085 (28. 5. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2018100085.L01`): „§ 90 Abs. 1 LMSVG 2006 enthält weder eine Bestimmung über das Verschulden,
  noch gehört zum Tatbestand des Inverkehrbringens von Lebensmitteln, die für den menschlichen Verzehr ungeeignet sind, der Eintritt eines Schadens oder einer
  Gefahr; es handelt sich somit um ein so genanntes Ungehorsamsdelikt. Eine Fahrlässigkeit des Bestraften wäre somit (nur) dann nicht anzunehmen, hätte er
  glaubhaft gemacht, dass ihn an der Verletzung der Verwaltungsvorschrift kein Verschulden trifft“ (Modell: `fahrlaessigkeit`).
* **VwGH Ra 2017/10/0147 (27. 3. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2017100147.L02`): Bei unzulässigen nährwertbezogenen Angaben auf der Verpackung ist „als Tatort der
  Ort anzusehen, wo das Lebensmittel in Verkehr gebracht wurde. Im Fall der Lieferung durch einen Erzeugungsbetrieb wird die Verwaltungsübertretung am Sitz dieses
  Betriebes in dem Augenblick begangen, in dem die Ware expediert wird. Korrespondierend zum Tatzeitpunkt ist Tatort der Ort, von dem aus das Lebensmittel
  ausgeliefert wird“ (Modell: `tatErzeugungsbetrieb`; der Rechtssatz betrifft § 90 Abs 3 Z 1 LMSVG in Verbindung mit Art 8 Abs 1 VO (EG) Nr. 1924/2006, das Modell
  überträgt ihn nicht auf andere Tatbestände, Annahme 4). Zum Inverkehrbringen allgemein sagt dasselbe der Stammrechtssatz **VwGH Ra 2017/10/0169 (24. 10. 2018)** (`ECLI:AT:VWGH:2018:RA2017100169.L01`, GRS wie Ra 2017/10/0198 RS 1; dort § 90 Abs 3 Z 1 und
  Ra 2017/10/0198 zu § 5 Abs 2 Z 1, § 90 Abs 1 Z 1): „Im Fall der Lieferung durch einen Erzeugungs- oder Handelsbetrieb wird die Verwaltungsübertretung am Sitz dieses Betriebes in dem Augenblick begangen, in dem die Ware expediert wird“; Inverkehrbringen sei ein Begehungsdelikt.
* **VwGH Ra 2019/03/0068 (13. 8. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2019030068.L04`): „§ 5 Abs. 1a VStG stellt nach dem klaren Wortlaut keine auf das Ausmaß des Verschuldens bezogene Rechtsnorm dar, sondern bezieht sich auf die Anwendbarkeit der gesetzlichen
  Verschuldensvermutung iSd § 5 Abs. 1 zweiter Satz VStG.“ Das entspricht dem Modell (`vermutungGilt` entscheidet nur, ob die Vermutung gilt); zur Frage, welcher Rahmen „bedroht“ ist, sagt der Rechtssatz nichts.
* **VwGH Ra 2019/03/0009 (21. 5. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2019030009.L04`): Weil die Rechtsänderung in § 5 VStG (BGBl. I Nr. 57/2018) „keine Änderung hinsichtlich der Strafe bewirkt“, unterliege sie „auch nicht dem Günstigkeitsprinzip des § 1 Abs. 2 VStG“; „Rechtsänderungen nach
  abgeschlossener Tat berühren - bei Fehlen besonderer gegenteiliger Übergangsbestimmungen - eine bereits eingetretene Strafbarkeit nicht“. Das Modell wendet Abs 1a deshalb nur auf Taten ab 1. 1. 2019 an (`abs1aGiltAm`, Annahme 1).
* **VwGH Ra 2017/10/0121 (27. 2. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2017100121.L02`): „Das LMSVG 2006 enthält keine Rechtsgrundlage für die Verfallserklärung von
  Gegenständen. Zwar wird in mehreren Bestimmungen auf den Verfall von Waren bzw. Geldbeträgen Bezug genommen (vgl. §§ 36 und 86 LMSVG 2006) und in § 92 legcit die
  Verwertung von "für verfallen erklärten Waren" geregelt, somit die Möglichkeit der Verfallserklärung vorausgesetzt, doch ist dem LMSVG 2006 aktuell entgegen diesen
  Hinweisen keine ausdrückliche Grundlage für eine Verfallserklärung zu entnehmen.“ Siehe Spannung 1.
* **VwGH Ra 2026/02/0170 (25. 9. 2026), Rechtssatz** (`ECLI:AT:VWGH:2026:RA2026020170.L04`) zu VStG § 9 Abs 2: „Die "Bestellung" verantwortlicher Beauftragter erfordert in allen
  Fällen eine entsprechende Vereinbarung; mit Zustimmung des Beauftragten wird die Bestellung rechtswirksam. Bloße einseitige Bestellungen/Beauftragungen sind daher
  unzureichend und jedenfalls wirkungslos“ (Modell: `Beauftragter.zustimmung`).

## Befunde

* **Die Fahrlässigkeitsvermutung hängt vom Rahmen ab (`vermutung_hoechstrahmen`):** Nach VStG § 5 Abs 1a gilt die Vermutung nicht, wenn eine Geldstrafe „von über 50 000 Euro“
  angedroht ist. Das LMSVG droht für Abs 1 bis 4 bis 2021 im Erstfall 50 000, im Wiederholungsfall 100 000 Euro an; seit 2022 35 000 und 70 000 Euro; für Abs 5 höchstens
  20 000, für Abs 6 höchstens 40 000 Euro. Ob der Wiederholungsfall zählt, wenn er nicht vorliegt, ist offen (Spannung 2). Abs 1a gilt für Taten ab 1. 1. 2019 (BGBl. I Nr. 57/2018); für frühere Taten gibt es die Ausnahme nicht, die Vermutung galt dann bei jedem Rahmen
  (`abs1aGiltAm`, `vermutungGiltAm`).
* **Die Jahresfrist des § 90 Abs 7 gleicht der des VStG (`abs7_gleich_vstg`):** § 31 Abs 1 VStG hat dieselbe Frist von einem Jahr; Abs 7 ändert für Abs 1 bis 4 nichts, Abs 5
  und 6 sind von Abs 7 nicht erfasst (Wortlaut), es gilt allein das VStG.
* **Die Frist beginnt bei Auslieferung (`frist_ab_expedition`):** Für den Erzeugungsbetrieb ist die Tat am Tag der Expedition abgeschlossen (VwGH Ra 2017/10/0147); die Jahresfrist
  läuft von dort.
* **Die Zuständigkeit nach Abs 9 hat Lücken (`zustaendigkeit_abs9_luecken`):** Satz 2 (Sitz) gilt nur für Mitwirkungs- und Auskunftspflichten, nicht für Meldepflichten juristischer
  Personen; und wer weder Haupt- noch sonstigen Wohnsitz hat, ist von Satz 1 nicht erfasst. In beiden Fällen sagt das Modell `nichtGeregelt`, nicht „unzuständig“.
* **Der Beauftragte muss vier Dinge erfüllen (`beauftragter_alle_vier`):** Hauptwohnsitz im Inland, strafrechtliche Verfolgbarkeit, nachweisliche Zustimmung, Anordnungsbefugnis;
  fehlt eines, bleibt das Vertretungsorgan verantwortlich.

## Spannungen

### Spannung 1: Verfall im Verwaltungsstrafverfahren

**Art:** Widerspruch zwischen Wortlaut (setzt Verfall voraus) und Rechtsprechung (keine Rechtsgrundlage).
**Wortlaut:** § 92 Abs 1 und 3 („für verfallen erklärten Waren“, „Erlös der Verwertung“); § 36 Abs 10 („auf den Verfall der betreffenden Ware erkannt worden ist“) und § 86 Abs 1 (der dort genannte Verfall ist der nach § 20 Abs 3 StGB) nennen den Verfall ebenfalls; § 90 Abs 8 verweist für das
Verwaltungsstrafverfahren auf §§ 83 und 85 (Einziehung, Urteilsveröffentlichung).
**Rechtsprechung:** VwGH Ra 2017/10/0121 (27. 2. 2019), Rechtssatz `ECLI:AT:VWGH:2019:RA2017100121.L02`: „keine ausdrückliche Grundlage für eine Verfallserklärung“. Der Rechtssatz sagt nicht, die Verfallserklärung sei unzulässig; er schließt
daraus nur, dass die Gegenstände mangels Grundlage „nicht vom Verfall bedroht“ sind und deshalb keine Parteistellung der Revisionswerberin begründen. Er betrifft das Verwaltungsstrafverfahren (zitiert VStG § 17 Abs 1: „Sofern die Verwaltungsvorschriften nicht anderes bestimmen […]“); zum Verfall von
Geldbeträgen nach § 20 Abs 3 StGB, auf den § 86 Abs 1 verweist (gerichtliches Verfahren), sagt er nichts. Ob sich seither etwas geändert hat: § 92 (`NOR40074189`) und § 86 (`NOR40163942`) stehen seit dem 27. 2. 2019 unverändert, § 36 Abs 10 und § 90 Abs 8 haben in der Fassung vom 27. 2. 2019
denselben Wortlaut wie heute; die Abfrage `"LMSVG §92" --gericht Vwgh` ergibt nur diese Entscheidung (zwei Rechtssätze, L02 und L03).
**Modell:** `verfallErklaerbar` gibt beide Lesarten aus, `LesartVerfall.wortlaut` (die Verfallserklärung wird vorausgesetzt: `true`) und `LesartVerfall.vwgh` (keine *ausdrückliche* Grundlage: `false` heißt hier „Grundlage fehlt“, nicht „unzulässig“); das Modell entscheidet nicht.

### Spannung 2: „bedroht“ in VStG § 5 Abs 1a

**Art:** Lücke.
**Wortlaut:** „wenn die Verwaltungsübertretung mit einer Geldstrafe von über 50 000 Euro bedroht ist“ (VStG § 5 Abs 1a). Das LMSVG nennt im selben Satz zwei Höchstbeträge
(Erstfall und Wiederholungsfall).
**Rechtsprechung:** Dazu wurde kein Rechtssatz gefunden; VwGH Ra 2022/10/0087 (Rechtssatz `ECLI:AT:VWGH:2022:RA2022100087.L01`) zitiert Abs 1a, äußert sich aber nur zu den Materialien.
**Modell:** Zwei Lesarten (`Lesart.konkreterFall`: der Rahmen, der im Fall gilt; `Lesart.hoechsteAndrohung`: der höchste angedrohte Betrag überhaupt); das Modell entscheidet nicht.

## Annahmen

(1) Die Fassung von VStG § 5 Abs 1a und § 31 Abs 1 am 9. 12. 2026 gilt; Abs 1a gilt erst für Taten ab 1. 1. 2019 (BGBl. I Nr. 57/2018; VwGH Ra 2019/03/0009: keine Rückwirkung über das Günstigkeitsprinzip), davor nicht (`abs1aGiltAm`). (2) „Binnen
Jahresfrist“ in Abs 7 beginnt wie in VStG § 31 Abs 1 (Lesart; Abs 7 nennt keinen Beginn). Die Fristberechnung ist ohne Verschiebung bei Samstag, Sonntag oder Feiertag gerechnet (`kalender = none`); der VwGH wendet § 33 Abs 2 AVG auf die Fristen des § 31 VStG an (Ra 2021/17/0092, Entscheidungstext,
siehe `VStG/Verjaehrung.lean`), für § 90 Abs 7 ist das nicht ausdrücklich entschieden (Lesart: Abs 7 gilt wie § 31 Abs 1, mit Verschiebung `pruefe (some k)`). In den Beispielen endet die Frist an einem Werktag, die Verschiebung ändert sie nicht. (3) Die Verjährung des VStG (drei Jahre, § 31 Abs 2) gilt daneben (`VStG/Verjaehrung.lean`).
(4) Der Rechtssatz zum Tatort betrifft einen Tatbestand von Abs 3. (5) Beträge in Cent.

## Nicht modelliert

* Die Strafbarkeit der Beauftragten im Einzelnen (VStG § 9 Abs 2, 3, 5, 7), die Haftung der juristischen Person für Geldstrafen (VStG § 9 Abs 7).
* Strafverfahren im Übrigen (Verfolgungshandlung, Verfahrensabschluss, Rechtsmittel: `VStG/Strafverfahren.lean`), Zuständigkeit nach VStG § 27 im Einzelnen, Verfahren vor den
  Verwaltungsgerichten der Länder (§ 91 Abs 2, § 94).
* Verwertung der verfallenen Waren im Einzelnen (Abs 2: nutzbringende Verwertung, Vernichtung auf Kosten), Information der Behörden (§ 91).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Verfolgung

open AustrianLawLean.AVG.Fristen AustrianLawLean.VStG.Verjaehrung AustrianLawLean.LMSVG.Strafrahmen

/-! ## Fahrlässigkeit (VStG § 5 Abs 1 und 1a, VwGH Ra 2018/10/0085) -/

/-- Die zwei Lesarten von „bedroht“ in VStG § 5 Abs 1a (Spannung 2). -/
inductive Lesart where
  /-- Es zählt der Rahmen, der im Fall gilt (Erstfall oder Wiederholungsfall). -/
  | konkreterFall
  /-- Es zählt der höchste angedrohte Betrag überhaupt (also der Wiederholungsfall). -/
  | hoechsteAndrohung
  deriving DecidableEq, Repr

/-- Ist die Verwaltungsübertretung mit einer Geldstrafe „von über 50 000 Euro“ bedroht? -/
def drohtUeber50000 (l : Lesart) (f : Fassung) (t : Tatbestand) (wiederholung : Bool) : Bool :=
  decide (5_000_000 < hoechststrafeCent f t (match l with | .konkreterFall => wiederholung | .hoechsteAndrohung => true))

/-- Die Vermutung des VStG § 5 Abs 1 zweiter Satz gilt, wenn der Tatbestand keinen Schaden und keine Gefahr verlangt (Ungehorsamsdelikt) und die Übertretung nicht mit
    über 50 000 Euro bedroht ist. -/
def vermutungGilt (l : Lesart) (f : Fassung) (t : Tatbestand) (wiederholung schadenOderGefahrImTatbestand : Bool) : Bool :=
  !schadenOderGefahrImTatbestand && !drohtUeber50000 l f t wiederholung

/-- Ab wann gilt VStG § 5 Abs 1a? Für Taten ab 1. 1. 2019 (BGBl. I Nr. 57/2018); für frühere Taten gilt die Ausnahme nicht, auch nicht über das Günstigkeitsprinzip (VwGH Ra 2019/03/0009). -/
def abs1aGiltAm (tatTag : Datum) : Bool := !AustrianLawLean.Grundlagen.Datum.lt tatTag ⟨2019, 1, 1⟩

/-- Die Vermutung des VStG § 5 Abs 1 zweiter Satz für eine Tat am Tag `tatTag`: Vor dem 1. 1. 2019 gibt es Abs 1a nicht, die Vermutung gilt dann bei jedem Rahmen (sofern der Tatbestand
    keinen Schaden und keine Gefahr verlangt); ab dem 1. 1. 2019 wie `vermutungGilt`. Vor dem 7. 8. 2013 ist die Fassung des § 90 nicht modelliert: `none`. -/
def vermutungGiltAm (l : Lesart) (tatTag : Datum) (t : Tatbestand) (wiederholung schadenOderGefahrImTatbestand : Bool) : Option Bool :=
  (fassungAm tatTag).map fun f =>
    if abs1aGiltAm tatTag then vermutungGilt l f t wiederholung schadenOderGefahrImTatbestand else !schadenOderGefahrImTatbestand

/-- Das Ergebnis der Verschuldensprüfung nach VStG § 5 Abs 1. -/
inductive Fahrlaessigkeit where
  /-- Fahrlässigkeit ist ohne weiteres anzunehmen. -/
  | ohneWeiteresAnzunehmen
  /-- Die Vermutung galt, der Täter hat glaubhaft gemacht, dass ihn kein Verschulden trifft: Fahrlässigkeit ist nicht anzunehmen. -/
  | nichtAnzunehmen
  /-- Die Vermutung gilt nicht: Die Behörde muss das Verschulden nachweisen; das Modell entscheidet nichts. -/
  | behoerdeMussNachweisen
  deriving DecidableEq, Repr

/-- VStG § 5 Abs 1 und 1a: Fahrlässigkeit. -/
def fahrlaessigkeit (vermutet glaubhaftKeinVerschulden : Bool) : Fahrlaessigkeit :=
  if !vermutet then .behoerdeMussNachweisen
  else if glaubhaftKeinVerschulden then .nichtAnzunehmen
  else .ohneWeiteresAnzunehmen

/-- Befund: Mit dem Rahmen seit 2022 gilt die Vermutung im Erstfall von Abs 1 bis 4 (35 000 Euro); im Wiederholungsfall (70 000 Euro) gilt sie nach der Lesart „konkreter Fall“ nicht,
    nach der Lesart „höchste Androhung“ gilt sie bei Abs 1 bis 4 nie, bei Abs 5 und 6 immer. Mit dem Rahmen bis 2021 gilt sie im Erstfall (genau 50 000 Euro, nicht „über“), im Wiederholungsfall
    (100 000) nicht; das gilt aber nur für Taten ab dem 1. 1. 2019, denn davor gab es Abs 1a nicht (`vermutungGiltAm`, Befund `vermutung_vor_2019`). -/
theorem vermutung_hoechstrahmen :
    vermutungGilt .konkreterFall .ab2022 .abs1Lebensmittel false false = true ∧
    vermutungGilt .konkreterFall .ab2022 .abs1Lebensmittel true false = false ∧
    vermutungGilt .hoechsteAndrohung .ab2022 .abs1Lebensmittel false false = false ∧
    vermutungGilt .konkreterFall .bis2021 .abs1Lebensmittel false false = true ∧
    vermutungGilt .konkreterFall .bis2021 .abs1Lebensmittel true false = false ∧
    vermutungGilt .hoechsteAndrohung .ab2022 .abs5 true false = true ∧
    vermutungGilt .hoechsteAndrohung .ab2022 .abs6 true false = true ∧
    vermutungGilt .konkreterFall .ab2022 .abs3 false true = false := by
  decide

/-- Befund: Vor dem 1. 1. 2019 (BGBl. I Nr. 57/2018) gilt die Vermutung auch im Wiederholungsfall, wenn der Tatbestand keinen Schaden und keine Gefahr verlangt; ab 2019 mit dem Rahmen bis 2021 nicht.
    Vor dem 7. 8. 2013 ist die Fassung des § 90 nicht modelliert (`none`). -/
theorem vermutung_vor_2019 :
    vermutungGiltAm .konkreterFall ⟨2018, 12, 31⟩ .abs1Lebensmittel true false = some true ∧
    vermutungGiltAm .konkreterFall ⟨2019, 1, 1⟩ .abs1Lebensmittel true false = some false ∧
    vermutungGiltAm .konkreterFall ⟨2019, 1, 1⟩ .abs1Lebensmittel false false = some true ∧
    vermutungGiltAm .konkreterFall ⟨2018, 12, 31⟩ .abs3 false true = some false ∧
    vermutungGiltAm .konkreterFall ⟨2013, 8, 6⟩ .abs1Lebensmittel false false = none := by
  decide

/-- Beispiel: Wer ein ungeeignetes Lebensmittel in Verkehr bringt (Abs 1 Z 1, Ungehorsamsdelikt, Erstfall, ab 2022), ohne glaubhaft zu machen, dass ihn kein Verschulden trifft: Fahrlässigkeit ist anzunehmen;
    wer es glaubhaft macht, nicht; im Wiederholungsfall muss die Behörde nach der Lesart „konkreter Fall“ das Verschulden nachweisen. -/
theorem fahrlaessigkeit_beispiel :
    fahrlaessigkeit (vermutungGilt .konkreterFall .ab2022 .abs1Lebensmittel false false) false = .ohneWeiteresAnzunehmen ∧
    fahrlaessigkeit (vermutungGilt .konkreterFall .ab2022 .abs1Lebensmittel false false) true = .nichtAnzunehmen ∧
    fahrlaessigkeit (vermutungGilt .konkreterFall .ab2022 .abs1Lebensmittel true false) false = .behoerdeMussNachweisen := by
  decide

/-! ## Verfolgungsverjährung (§ 90 Abs 7, VStG § 31) -/

/-- Gilt die Jahresfrist des § 90 Abs 7 für diesen Tatbestand? Nach dem Wortlaut nur für Abs 1 bis 4. -/
def abs7Gilt : Tatbestand → Bool
  | .abs5 => false
  | .abs6 => false
  | _ => true

/-- § 90 Abs 7: Letzter Tag der Jahresfrist, ohne Verschiebung bei Samstag, Sonntag oder Feiertag (Lesart, Annahme 2; mit Verschiebung wäre es `verfolgungsfristEnde (some k) t`). -/
def abs7FristEnde (t : Tat) : Tag := (plusJahre t.beginn 1).toTag

/-- Befund (ausgewiesen: Vergleich der Definitionen): Für Abs 1 bis 4 endet die Frist des Abs 7 am selben Tag wie die des VStG § 31 Abs 1, und Abs 5 und 6 sind von Abs 7 nicht erfasst. -/
theorem abs7_gleich_vstg (t : Tat) :
    abs7FristEnde t = verfolgungsfristEnde none t ∧ abs7Gilt .abs1Lebensmittel = true ∧ abs7Gilt .abs4 = true ∧
    abs7Gilt .abs5 = false ∧ abs7Gilt .abs6 = false := by
  simp [abs7FristEnde, verfolgungsfristEnde, abs7Gilt]

/-- Die Tat eines Erzeugungsbetriebs, der falsch gekennzeichnete Ware ausliefert: abgeschlossen am Tag der Expedition (VwGH Ra 2017/10/0147). -/
def tatErzeugungsbetrieb (expediert : Datum) : Tat := { abgeschlossen := expediert }

/-- Beispiel: Ware am 9. 12. 2026 expediert. Strafverfügung am 8. 12. 2027 (letzter Tag der Jahresfrist, Frist läuft bis 9. 12. 2027): zeitig; am 10. 12. 2027: verjährt (nach dem
    Rechenmodell ohne Verschiebung). -/
theorem frist_ab_expedition :
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 12 8] (tagNr 2028 2 1) = .nichtVerjaehrt ∧
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 12 9] (tagNr 2028 2 1) = .nichtVerjaehrt ∧
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 12 10] (tagNr 2028 2 1) = .verfolgungsverjaehrt := by
  decide

/-! ## Örtliche Zuständigkeit bei Melde-, Mitwirkungs- und Auskunftspflichten (§ 90 Abs 9) -/

/-- Welche Pflicht verletzt wurde. -/
inductive Pflichtart where
  | melde
  | mitwirkungOderAuskunft
  deriving DecidableEq, Repr

/-- Wer die Pflicht trifft. -/
inductive Pflichtiger where
  /-- Natürliche Person; `hauptwohnsitz` und `sonstigerWohnsitz`: ob sie einen im Inland hat. -/
  | natuerlichePerson (hauptwohnsitz sonstigerWohnsitz : Bool)
  /-- Juristische Person, Personengesellschaft des Handelsrechts, eingetragene Erwerbsgesellschaft oder Unternehmung; `sitz`: ob sie einen Sitz hat. -/
  | juristischePerson (sitz : Bool)
  deriving DecidableEq, Repr

/-- Woran § 90 Abs 9 die örtliche Zuständigkeit anknüpft. -/
inductive Anknuepfung where
  | hauptwohnsitz
  | sonstigerWohnsitz
  | sitz
  | ortDerHaupttaetigkeit
  /-- Abs 9 regelt den Fall nicht; es bleibt bei VStG § 27 (nicht modelliert). Das heißt nicht „unzuständig“. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 90 Abs 9: Anknüpfung der örtlichen Zuständigkeit. -/
def anknuepfung (a : Pflichtart) (p : Pflichtiger) : Anknuepfung :=
  match a, p with
  | _, .natuerlichePerson true _ => .hauptwohnsitz
  | _, .natuerlichePerson false true => .sonstigerWohnsitz
  | _, .natuerlichePerson false false => .nichtGeregelt
  | .mitwirkungOderAuskunft, .juristischePerson true => .sitz
  | .mitwirkungOderAuskunft, .juristischePerson false => .ortDerHaupttaetigkeit
  | .melde, .juristischePerson _ => .nichtGeregelt

/-- Befund: Hauptwohnsitz vor sonstigem Wohnsitz; Sitz vor Ort der Haupttätigkeit; Lücken bei Meldepflichten juristischer Personen und bei fehlendem Wohnsitz. -/
theorem zustaendigkeit_abs9_luecken :
    anknuepfung .melde (.natuerlichePerson true true) = .hauptwohnsitz ∧
    anknuepfung .melde (.natuerlichePerson false true) = .sonstigerWohnsitz ∧
    anknuepfung .melde (.natuerlichePerson false false) = .nichtGeregelt ∧
    anknuepfung .mitwirkungOderAuskunft (.juristischePerson true) = .sitz ∧
    anknuepfung .mitwirkungOderAuskunft (.juristischePerson false) = .ortDerHaupttaetigkeit ∧
    anknuepfung .melde (.juristischePerson true) = .nichtGeregelt := by
  decide

/-! ## Verantwortlichkeit (§ 93 LMSVG, VStG § 9) -/

/-- Ein bestellter verantwortlicher Beauftragter nach VStG § 9 Abs 4 Satz 1. Keine Voreinstellung. -/
structure Beauftragter where
  /-- Hauptwohnsitz im Inland (die Ausnahme für EWR-Staatsangehörige in Satz 2 ist nicht modelliert; als erfüllt einzutragen, wenn sie greift). -/
  hauptwohnsitzImInland : Bool
  /-- Kann strafrechtlich verfolgt werden. -/
  verfolgbar : Bool
  /-- Hat der Bestellung nachweislich zugestimmt (VwGH Ra 2026/02/0170). -/
  zustimmung : Bool
  /-- Dem Bereich ist eine entsprechende Anordnungsbefugnis zugewiesen. -/
  anordnungsbefugnis : Bool
  deriving DecidableEq, Repr

/-- Alle vier Voraussetzungen des Abs 4 Satz 1. -/
def Beauftragter.gueltig (b : Beauftragter) : Bool :=
  b.hauptwohnsitzImInland && b.verfolgbar && b.zustimmung && b.anordnungsbefugnis

/-- Wer strafrechtlich verantwortlich ist. -/
inductive Verantwortlich where
  | vertretungsorgan
  | beauftragter
  deriving DecidableEq, Repr

/-- VStG § 9 Abs 1 und 6: Ohne gültigen Beauftragten das Vertretungsorgan; mit gültigem der Beauftragte, und das Vertretungsorgan zusätzlich, wenn es die Tat vorsätzlich nicht verhindert hat. -/
def verantwortliche (b : Option Beauftragter) (vorsaetzlichNichtVerhindert : Bool) : List Verantwortlich :=
  match b with
  | some x => if x.gueltig then (if vorsaetzlichNichtVerhindert then [.beauftragter, .vertretungsorgan] else [.beauftragter])
              else [.vertretungsorgan]
  | none => [.vertretungsorgan]

/-- Befund: Fehlt eine der vier Voraussetzungen, bleibt das Vertretungsorgan verantwortlich; sind alle erfüllt, der Beauftragte (und das Organ bei vorsätzlichem Nichtverhindern). -/
theorem beauftragter_alle_vier :
    verantwortliche (some ⟨true, true, true, true⟩) false = [.beauftragter] ∧
    verantwortliche (some ⟨true, true, true, true⟩) true = [.beauftragter, .vertretungsorgan] ∧
    verantwortliche (some ⟨false, true, true, true⟩) false = [.vertretungsorgan] ∧
    verantwortliche (some ⟨true, false, true, true⟩) false = [.vertretungsorgan] ∧
    verantwortliche (some ⟨true, true, false, true⟩) false = [.vertretungsorgan] ∧
    verantwortliche (some ⟨true, true, true, false⟩) false = [.vertretungsorgan] ∧
    verantwortliche none false = [.vertretungsorgan] := by
  decide

/-! ## Verfall (§ 92 LMSVG, Spannung 1) -/

/-- Die zwei Lesarten zur Verfallserklärung. -/
inductive LesartVerfall where
  /-- Wortlaut von §§ 36 Abs 10, 86 Abs 1, 92: Die Verfallserklärung wird vorausgesetzt. -/
  | wortlaut
  /-- VwGH Ra 2017/10/0121 (Rechtssatz L02): keine ausdrückliche Grundlage für eine Verfallserklärung im Verwaltungsstrafverfahren; „keine Grundlage“ heißt nicht „unzulässig“. -/
  | vwgh
  deriving DecidableEq, Repr

/-- Ob es nach der Lesart eine Grundlage für eine Verfallserklärung gibt (`true`: wird vorausgesetzt; `false`: keine ausdrückliche Grundlage, nicht „unzulässig“). -/
def verfallErklaerbar : LesartVerfall → Bool
  | .wortlaut => true
  | .vwgh => false

/-- § 92 Abs 3: Der an den Bund abzuführende Erlös (Cent) nach Abzug der Auslagen, Kosten und öffentlichen Verbindlichkeiten. `none`, wenn die Abzüge den Erlös übersteigen: Das sagt § 92
    nicht. -/
def erloesAnBund (erloes auslagen kosten verbindlichkeiten : Nat) : Option Nat :=
  if auslagen + kosten + verbindlichkeiten ≤ erloes then some (erloes - (auslagen + kosten + verbindlichkeiten)) else none

/-- Befund: Die Lesarten gehen auseinander; der Erlös an den Bund ist die Differenz, und bei Unterdeckung ist das Ergebnis nicht geregelt. -/
theorem verfall_lesarten_und_erloes :
    verfallErklaerbar .wortlaut = true ∧ verfallErklaerbar .vwgh = false ∧
    erloesAnBund 100_000 20_000 30_000 10_000 = some 40_000 ∧
    erloesAnBund 60_000 20_000 30_000 10_000 = some 0 ∧
    erloesAnBund 59_999 20_000 30_000 10_000 = none := by
  decide

end AustrianLawLean.LMSVG.Verfolgung
