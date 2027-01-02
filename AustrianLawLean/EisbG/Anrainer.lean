import AustrianLawLean.EisbG.Betrieb

/-!
# Anrainer: Bauverbot, Gefährdungsbereich, Feuerbereich und Beseitigung (§§ 42 bis 45 EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027, CC BY 4.0. § 42 (`NOR40078999`), § 43 (`NOR40079000`), § 43a (`NOR40079001`), § 44 (`NOR40263677`), § 45 (`NOR40263678`).

* **Bauverbot** (§ 42): bis 12 m von der Mitte des äußersten Gleises, bei Bahnhöfen innerhalb der Bahnhofsgrenze und bis 12 m davon; Ausnahme durch die Behörde oder Einigung mit dem Eisenbahnunternehmen.
* **Gefährdungsbereich** (§ 43): Wer die Bahn gefährdet, darf nicht; bestimmte Anlagen und Stoffe brauchen eine Bewilligung, außer bei schriftlicher Einigung mit ausreichenden Vorkehrungen.
* **Feuerbereich** (§ 43a): 50 m, nur mit Dampftriebfahrzeugen. **Beseitigung** (§§ 44, 45).

Zitate:
* **§ 43 Abs 3 EisbG:** „Wenn im Gefährdungsbereich Steinbrüche, Stauwerke oder andere Anlagen errichtet oder Stoffe, die explosiv oder brennbar sind, gelagert oder verarbeitet werden sollen, durch die der Betrieb der Eisenbahn, der Betrieb von Schienenfahrzeugen auf der Eisenbahn oder der Verkehr auf der Eisenbahn gefährdet werden kann, so ist vor der Bauausführung oder der Lagerung oder Verarbeitung die Bewilligung der Behörde einzuholen“
* **§ 43 Abs 4 EisbG:** „Die Bewilligungspflicht gemäß Abs. 3 entfällt, wenn es über die Errichtung des Steinbruches, des Stauwerkes oder einer anderen Anlage oder über die Lagerung oder Verarbeitung der Stoffe zwischen dem Eisenbahnunternehmen und dem Errichter, Lagerer oder Verarbeiter zu einer schriftlich festzuhaltenden zivilrechtlichen Einigung über zu treffende Vorkehrungen gekommen ist, die eine Gefährdung des Betriebes der Eisenbahn, des Betriebes von Schienenfahrzeugen auf der Eisenbahn oder des Verkehrs auf der Eisenbahn ausschließen.“
* **§ 45 EisbG** (Satz 1): „Die innerhalb des Gefährdungsbereiches durch Naturereignisse (wie Lawinen, Erdrutsch, natürlicher Pflanzenwuchs) eingetretenen Gefährdungen der Eisenbahn (§ 43 Abs. 1) sind vom Eisenbahnunternehmen zu beseitigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N`. Treffer: § 42 VwGH 38, Justiz 1; § 43 VwGH 27, VfGH 1, Justiz 3; § 43a VwGH 2; § 44 VwGH 17, Justiz 5;
§ 45 VwGH 18, VfGH 1, Justiz 1. Vor der Novelle BGBl. I Nr. 125/2006 hießen die heutigen §§ 42 bis 45 die §§ 38 bis 41.
* **VwGH Ro 2023/03/0036:** Bei der Ausnahme nach § 42 Abs 3 hat die Behörde trotz „kann“ kein Ermessen; es besteht ein Recht auf die Bewilligung, wenn das Vorhaben mit den öffentlichen Verkehrsinteressen vereinbar ist
  (`ausnahmeVomBauverbot`). **VwGH Ro 2024/03/0005** (14 Rechtssätze): § 42 erfasst nur bahnfremde Anlagen; ein Vorhaben ist einheitlich zu beurteilen; Auflagen sind zulässig, projektändernde nicht.
* **VwGH Ra 2016/03/0025:** §§ 42 und 43 sind unabhängig voneinander zu prüfen; eine Beseitigungsanordnung nach § 44 setzt einen bestimmten Antrag des Unternehmens voraus (`beseitigungAnzuordnen`).
* **VwGH 2009/03/0090** und **2009/03/0076:** Der Abstand von 12 m zählt vom Bauvorhaben; bei Straßenbahnen gilt der Bauverbotsbereich nur auf eigenem Bahnkörper in unverbautem Gebiet. **Ra 2015/03/0067:** Bauverbot bei Nebenbahnen.
* **VwGH Ra 2021/03/0030** und **Ra 2018/03/0053** (§ 43 Abs 1): Gefährdungen sollen mit an Sicherheit grenzender Wahrscheinlichkeit ausgeschlossen sein. **Ra 2015/03/0035, Ra 2015/03/0056:** Bewilligung nach § 43 Abs 3; eine Forststraße im Steilhang kann gefährden.
* **VwGH Ra 2022/03/0044:** § 45 geht auf Kosten des Unternehmens, ohne Entschädigung; Bewuchs fällt unter § 45, verbotswidriges Verhalten unter § 44. **Ra 2017/03/0030:** Maßnahmen nach § 45 sind an Erforderlichkeit und Verhältnismäßigkeit gebunden.
  **VwGH 2004/03/0024:** Eine selbst angelegte, weiterwachsende Hecke ist kein natürlicher Pflanzenwuchs. **Ra 2023/03/0207:** ‚öffentliches Verkehrsinteresse‘ ist weit auszulegen.
* **Nicht übernommen:** die übrigen Rechtssätze zu Zuständigkeit, Parteistellung im Baugenehmigungsverfahren (2012/03/0156, 2007/05/0219, 2008/04/0118, Ra 2014/03/0045), Abfallrecht (2011/07/0094), Landesrecht (96/05/0296), Enteignung (Ra 2020/03/0126), VfGH E548/2017 (Beschwer) und
  B5019/96 (alter § 43 Abs 7); OGH: RS0027782 (Verschuldensteilung Lastwagen), RS0058045, RS0058061 (alte §§ 38, 39, 43), RS0058067 (Aufsichtsorgane), RS0058063, RS0026881, RS0026904, RS0058065, RS0058069 (alter § 44 Abs 3, heute § 47b, Verschuldensteilung beim Aus- und Aufsteigen).

## Spannungen

* **Einigung nach § 42 Abs 3 ohne Schriftform, nach § 43 Abs 4 schriftlich:** § 42 Abs 3 Satz 2 verlangt nur, dass es zu einer Einigung gekommen ist; § 43 Abs 4 verlangt eine schriftlich festzuhaltende Einigung über Vorkehrungen. Das Modell fragt bei § 43 nach der Schriftlichkeit, bei § 42 nicht.

## Annahmen

* Abstände in Zentimetern. Beim Bauverbot gilt bei einem Bahnhof statt des Gleisabstands die Bahnhofsgrenze (innerhalb oder bis 12 m davon).
* Der Gefährdungsbereich hat außerhalb der Hochspannungsleitungen keine feste Breite; ob etwas darin liegt und ob es gefährdet, sind Wertungen.
* § 43a: „Anlagen in der Umgebung bestehender Eisenbahnen“ (Abs 3) trifft auch die nachträglich errichtete Anlage neben einer schon bestehenden Bahn.
* § 44 und § 45 gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14).

## Nicht modelliert

* @nicht-modelliert 10011302/p43a/abs1/satz3: Zuständigkeit der Behörde zur Entscheidung über die Bauweise der zündungssicheren Herstellung, ohne eigene Rechtsfolge für die Beteiligten.
* Die Haftung des Eigentümers für Schäden durch einen umstürzenden Baum (§ 1319b ABGB, siehe `ABGB/WohnungBaumHaftung.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 45 EisbG: Bauverbot (auch Bahnhof), Gefährdungsbereich mit Bewilligung und Einigung, Feuerbereich, Beseitigung | `eisbg_einigung_muss_schriftlich`, `eisbg_feuerbereich_nur_mit_dampf`

namespace AustrianLawLean.EisbG.Anrainer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open EisbG.Genehmigung (Bahnart)
open EisbG.Betrieb (Bauverbot bauverbot)

/-! ## Bauverbotsbereich (§ 42) -/

/-- Wo die geplante Anlage liegt. -/
inductive Ort where
  /-- Freie Strecke: Abstand von der Mitte des äußersten Gleises in Zentimetern. -/
  | strecke (abstandCm : Nat)
  /-- Bei einem Bahnhof: innerhalb der Bahnhofsgrenze oder im Abstand von ihr. -/
  | bahnhof (innerhalbGrenze : Bool) (abstandVonGrenzeCm : Nat)
  deriving DecidableEq, Repr

/-- § 42 Abs 1 bis 3 mit Bahnhofsgrenze. Bei Bahnhöfen wird der Abstand zur Bahnhofsgrenze statt zum Gleis gerechnet; sonst wie `bauverbot`.
    * @key 10011302/p42/abs1
    * @key 10011302/p42/abs2 -/
def bauverbotAm (art : Bahnart) (strassenbahnEigenerBahnkoerperUnverbaut bahnfremd : Bool) (ort : Ort) (ausnahmeOderEinigung : Bool) : Bauverbot :=
  match ort with
  | .strecke d => bauverbot art strassenbahnEigenerBahnkoerperUnverbaut bahnfremd d ausnahmeOderEinigung
  | .bahnhof innen d => bauverbot art strassenbahnEigenerBahnkoerperUnverbaut bahnfremd (if innen then 0 else d) ausnahmeOderEinigung

/-- Bahnhof: Innerhalb der Grenze verboten, 12,00 m von der Grenze verboten, 12,01 m nicht mehr. -/
example : bauverbotAm .hauptbahn false true (.bahnhof true 5000) false = .verboten ∧ bauverbotAm .hauptbahn false true (.bahnhof false 1200) false = .verboten ∧
    bauverbotAm .hauptbahn false true (.bahnhof false 1201) false = .ausserhalbBereich ∧ bauverbotAm .hauptbahn false true (.strecke 800) false = .verboten := by decide

/-- Straßenbahn nur auf eigenem Bahnkörper in unverbautem Gebiet (§ 42 Abs 2), auf der Strecke und beim Bahnhof. -/
example : bauverbotAm .strassenbahn true true (.strecke 800) false = .verboten ∧ bauverbotAm .strassenbahn false true (.strecke 800) false ≠ .verboten ∧
    bauverbotAm .strassenbahn true true (.bahnhof true 0) false = .verboten ∧ bauverbotAm .strassenbahn false true (.bahnhof true 0) false ≠ .verboten := by decide

/-- Wie es um eine Ausnahme vom Bauverbot steht. -/
inductive Ausnahmestand where
  /-- Eine Bewilligung der Behörde ist nicht erforderlich: Einigung zwischen Eisenbahnunternehmen und Anrainer. -/
  | nichtErforderlich
  /-- Vereinbar mit den öffentlichen Verkehrsinteressen: Anspruch auf die Bewilligung (VwGH Ro 2023/03/0036: kein Ermessen, obwohl das Gesetz „kann“ sagt). -/
  | zuErteilen
  /-- Die Behörde darf nicht bewilligen. -/
  | nichtZuErteilen
  | offen
  deriving DecidableEq, Repr

/-- § 42 Abs 3: Ist eine Bewilligung nötig und möglich? `vereinbar`: mit den öffentlichen Verkehrsinteressen. Eine Einigung muss nach § 42 Abs 3 nicht schriftlich sein.
    * @key 10011302/p42/abs3/satz1
    * @key 10011302/p42/abs3/satz2 -/
def ausnahmeVomBauverbot (vereinbar : Wertung) (einigungMitUnternehmen : Bool) : Ausnahmestand :=
  if einigungMitUnternehmen then .nichtErforderlich
  else match vereinbar with
    | .ja => .zuErteilen
    | .nein => .nichtZuErteilen
    | .offen => .offen

example : ausnahmeVomBauverbot .nein true = .nichtErforderlich ∧ ausnahmeVomBauverbot .ja false = .zuErteilen ∧ ausnahmeVomBauverbot .nein false = .nichtZuErteilen ∧
    ausnahmeVomBauverbot .offen false = .offen := by decide

/-! ## Gefährdungsbereich (§ 43 Abs 1, 3 und 4) -/

/-- § 43 Abs 1: Ist die Errichtung oder Handlung verboten? `imGefaehrdungsbereich`: in der Umgebung von Eisenbahnanlagen; `gefaehrdet`: gefährdet Bestand, Zugehör oder sichere Betriebsführung, auch die freie Sicht auf Signale oder Eisenbahnübergänge. `nein`: § 43 Abs 1 verbietet nicht; andere Verbote (etwa § 42) bleiben.
    * @key 10011302/p43/abs1 -/
def gefaehrdungVerboten (imGefaehrdungsbereich gefaehrdet : Wertung) : Wertung := und imGefaehrdungsbereich gefaehrdet

example : gefaehrdungVerboten .ja .ja = .ja ∧ gefaehrdungVerboten .ja .nein = .nein ∧ gefaehrdungVerboten .nein .ja = .nein ∧ gefaehrdungVerboten .ja .offen = .offen := by decide

/-- Ergebnis zur Bewilligung im Gefährdungsbereich. -/
inductive Bewilligungsfrage where
  /-- § 43 Abs 3 verlangt keine Bewilligung (kein solches Vorhaben, außerhalb des Bereichs oder keine Gefährdungsmöglichkeit). -/
  | keineNachAbs3
  /-- Vor Bauausführung, Lagerung oder Verarbeitung ist die Bewilligung einzuholen. -/
  | bewilligungEinholen
  /-- Die Pflicht entfällt: schriftlich festgehaltene Einigung mit ausreichenden Vorkehrungen (Abs 4). -/
  | entfaelltDurchEinigung
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 3 und 4. Gefährdungen sollen mit an Sicherheit grenzender Wahrscheinlichkeit ausgeschlossen sein (VwGH Ra 2021/03/0030 zu Abs 1); erst dann ist bei den Vorkehrungen `.ja` zu setzen. `vorhaben`: Steinbruch, Stauwerk oder andere Anlage, oder Lagerung oder Verarbeitung explosiver oder brennbarer Stoffe; `kannGefaehrden`: die Bahn, die Fahrzeuge oder den Verkehr; `einigungSchriftlich`: Einigung mit dem Eisenbahnunternehmen ist schriftlich festgehalten; `vorkehrungenSchliessenGefaehrdungAus`: die vereinbarten Vorkehrungen tun das.
    * @key 10011302/p43/abs3
    * @key 10011302/p43/abs4 -/
def bewilligungImBereich (vorhaben : Bool) (imGefaehrdungsbereich kannGefaehrden : Wertung) (einigungSchriftlich : Bool) (vorkehrungenSchliessenGefaehrdungAus : Wertung) : Bewilligungsfrage :=
  if !vorhaben then .keineNachAbs3
  else match und imGefaehrdungsbereich kannGefaehrden with
    | .nein => .keineNachAbs3
    | .offen => .offen
    | .ja =>
      if !einigungSchriftlich then .bewilligungEinholen
      else match vorkehrungenSchliessenGefaehrdungAus with
        | .ja => .entfaelltDurchEinigung
        | .nein => .bewilligungEinholen
        | .offen => .offen

/-- **Nur die schriftliche Einigung mit ausreichenden Vorkehrungen ersetzt die Bewilligung.** -/
theorem eisbg_einigung_muss_schriftlich (v : Wertung) :
    bewilligungImBereich true .ja .ja false v = .bewilligungEinholen ∧ bewilligungImBereich true .ja .ja true .ja = .entfaelltDurchEinigung ∧
    bewilligungImBereich true .ja .ja true .nein = .bewilligungEinholen := by
  cases v <;> decide

example : bewilligungImBereich false .ja .ja false .nein = .keineNachAbs3 ∧ bewilligungImBereich true .nein .ja false .nein = .keineNachAbs3 ∧
    bewilligungImBereich true .ja .nein false .nein = .keineNachAbs3 ∧ bewilligungImBereich true .offen .ja false .nein = .offen ∧
    bewilligungImBereich true .ja .ja true .offen = .offen := by decide

/-- Wie die Behörde über den Antrag nach § 43 Abs 3 zu entscheiden hat. -/
inductive Bewilligungsentscheidung where
  | zuErteilen
  /-- § 43 Abs 3 gibt keinen Anspruch. -/
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 3 zweiter Halbsatz: Die Bewilligung „ist zu erteilen“, wenn Vorkehrungen getroffen sind, die eine Gefährdung ausschließen.
    * @key 10011302/p43/abs3 -/
def bewilligungsentscheidung (vorkehrungenSchliessenGefaehrdungAus : Wertung) : Bewilligungsentscheidung :=
  match vorkehrungenSchliessenGefaehrdungAus with
  | .ja => .zuErteilen
  | .nein => .keinAnspruch
  | .offen => .offen

example : bewilligungsentscheidung .ja = .zuErteilen ∧ bewilligungsentscheidung .nein = .keinAnspruch ∧ bewilligungsentscheidung .offen = .offen := by decide

/-! ## Feuerbereich (§ 43a) -/

/-- § 43a Abs 1 Satz 1 und 2: Breite des Feuerbereichs in Metern (in der Regel 50, oder die Festsetzung der Behörde, wo besondere örtliche Verhältnisse es erfordern), wenn Dampftriebfahrzeuge in Betrieb stehen oder ihr Einsatz erklärt beabsichtigt ist; sonst gibt es keinen.
    * @key 10011302/p43a/abs1/satz1
    * @key 10011302/p43a/abs1/satz2 -/
def feuerbereichM (dampfInBetrieb dampfEinsatzErklaert : Bool) (festgesetztM : Option Nat) : Option Nat :=
  if dampfInBetrieb || dampfEinsatzErklaert then some (festgesetztM.getD 50) else none

/-- § 43a Abs 1: Muss eine Anlage in diesem Abstand (Zentimeter von der Mitte des äußersten Gleises) zündungssicher hergestellt, erhalten und erneuert werden?
    * @key 10011302/p43a/abs1/satz1 -/
def zuendungssicherPflicht (dampfInBetrieb dampfEinsatzErklaert : Bool) (festgesetztM : Option Nat) (abstandCm : Nat) : Bool :=
  match feuerbereichM dampfInBetrieb dampfEinsatzErklaert festgesetztM with
  | some m => decide (abstandCm ≤ m * 100)
  | none => false

/-- **Feuerbereich nur mit Dampfbetrieb:** 50 m zählen noch, 50,01 m nicht, ohne Dampftriebfahrzeuge gar nichts. -/
theorem eisbg_feuerbereich_nur_mit_dampf :
    zuendungssicherPflicht true false none 5000 = true ∧ zuendungssicherPflicht false true none 5000 = true ∧ zuendungssicherPflicht true false none 5001 = false ∧
    zuendungssicherPflicht false false none 100 = false ∧ zuendungssicherPflicht true false (some 70) 6000 = true ∧ zuendungssicherPflicht true false (some 30) 4000 = false := by decide

/-- Wer baut, erhält und erneuert zündungssicher. -/
inductive Feuerpflichtiger where
  /-- Das Eisenbahnunternehmen; es trägt auch die Mehrkosten der Erhaltung und Erneuerung. -/
  | eisenbahnunternehmen
  /-- Die Besitzer der Anlagen. -/
  | besitzerDerAnlagen
  deriving DecidableEq, Repr

/-- § 43a Abs 2 und 3: Neubau oder Erweiterung der Gleisanlagen trifft das Unternehmen, Anlagen in der Umgebung bestehender Bahnen die Besitzer.
    * @key 10011302/p43a/abs2
    * @key 10011302/p43a/abs3 -/
def feuerpflichtiger (neubauOderGleiserweiterung : Bool) : Feuerpflichtiger :=
  if neubauOderGleiserweiterung then .eisenbahnunternehmen else .besitzerDerAnlagen

example : feuerpflichtiger true = .eisenbahnunternehmen ∧ feuerpflichtiger false = .besitzerDerAnlagen := by decide

/-! ## Beseitigung (§§ 44, 45) -/

/-- Wie der Zustand herbeigeführt wurde. -/
inductive Ursache where
  /-- Z 1: durch verbotswidriges Verhalten. -/
  | verbotswidrig
  /-- Z 2: entgegen einer Einigung nach § 42 Abs 3 oder § 43 Abs 4. -/
  | gegenEinigung
  /-- Anders. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 44: Muss die Behörde die Beseitigung anordnen? Auf Antrag des Eisenbahnunternehmens bei Z 1 oder Z 2; ohne solchen Antrag ordnet § 44 nichts an.
    * @key 10011302/p44/t1/satz1
    * @key 10011302/p44/z1
    * @key 10011302/p44/z2
    * @key 10011302/p44/s1 -/
def beseitigungAnzuordnen (u : Ursache) (antragDesEisenbahnunternehmens : Bool) : Bool :=
  antragDesEisenbahnunternehmens && (u == .verbotswidrig || u == .gegenEinigung)

example : beseitigungAnzuordnen .verbotswidrig true = true ∧ beseitigungAnzuordnen .gegenEinigung true = true ∧
    beseitigungAnzuordnen .sonst true = false ∧ beseitigungAnzuordnen .verbotswidrig false = false := by decide

/-- Was § 45 bei einer Gefährdung durch Naturereignisse verlangt. -/
inductive Naturgefahr where
  /-- § 45 greift nicht (kein Naturereignis, keine Gefährdung oder nicht im Gefährdungsbereich). -/
  | nichtNachParagraf45
  /-- Das Eisenbahnunternehmen hat zu beseitigen. -/
  | unternehmenBeseitigt
  /-- Dazu kommt: Die Behörde hat auf Antrag des Unternehmens dem Verfügungsberechtigten die Duldung aufzutragen. -/
  | unternehmenBeseitigtUndDuldungsauftrag
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 45 Satz 1 und 2. Beseitigt wird auf Kosten des Eisenbahnunternehmens, eine Entschädigung sieht § 45 nicht vor (VwGH Ra 2022/03/0044). `naturereignis`: etwa Lawine, Erdrutsch, natürlicher Pflanzenwuchs; selbst angepflanzter Bewuchs, der weiterwächst, ist keiner (VwGH 2004/03/0024); `imBereich` und `gefaehrdung` (§ 43 Abs 1): Wertungen; `zustimmungVerweigert`: der Verfügungsberechtigte verweigert; `antrag`: des Unternehmens.
    * @key 10011302/p45/t1/satz1
    * @key 10011302/p45/t1/satz2 -/
def naturgefahr (naturereignis : Bool) (imBereich gefaehrdung : Wertung) (zustimmungVerweigert antrag : Bool) : Naturgefahr :=
  if !naturereignis then .nichtNachParagraf45
  else match und imBereich gefaehrdung with
    | .nein => .nichtNachParagraf45
    | .offen => .offen
    | .ja => if zustimmungVerweigert && antrag then .unternehmenBeseitigtUndDuldungsauftrag else .unternehmenBeseitigt

example : naturgefahr true .ja .ja false false = .unternehmenBeseitigt ∧ naturgefahr true .ja .ja true true = .unternehmenBeseitigtUndDuldungsauftrag ∧
    naturgefahr true .ja .ja true false = .unternehmenBeseitigt ∧ naturgefahr false .ja .ja true true = .nichtNachParagraf45 ∧
    naturgefahr true .nein .ja false false = .nichtNachParagraf45 ∧ naturgefahr true .ja .offen false false = .offen := by decide

end AustrianLawLean.EisbG.Anrainer
