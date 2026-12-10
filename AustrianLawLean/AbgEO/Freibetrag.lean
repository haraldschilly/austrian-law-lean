import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.BAO.Fristen

/-!
# Abgabenexekutionsordnung: Pfändung von Arbeitseinkommen, Kontenschutz, Freibetrag im Ausnahmefall (§§ 53, 54, 59, 60 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 53 (`NOR40246267`), § 54
(`NOR40218085`), § 59 (`NOR40218086`), § 60 (`NOR40218087`). Eine Abfrage mit `--datum 2027-06-01` liefert dieselben Dokumentnummern; eine
kundgemachte künftige Fassung gibt es nicht. Für 2027 ist der Anpassungsfaktor kundgemacht (BGBl. II Nr. 308/2026, siehe
`ASVG.BemessungUnfall`), der Ausgleichszulagenrichtsatz 2027 (§ 293 Abs 2 ASVG) ist im RIS aber noch nicht gefunden; das Modul rechnet daher
mit dem Richtsatz 2026 aus `EO.Existenzminimum` (Parameter) und leitet den Richtsatz 2027 nicht selbst ab.

Was bei der Lohnpfändung unpfändbar ist, regelt für die Abgabenbehörde dieselbe Rechtsfolge wie bei Gericht: Die AbgEO verweist auf die EO und
rechnet den Freibetrag nicht selbst. Dieses Modul schließt daher an `EO.Existenzminimum` an und modelliert nur, was die AbgEO eigens regelt: welche
EO-Vorschriften gelten (§ 53), den Schutz des Kontoguthabens (§ 54), die Erhöhung und Herabsetzung des Freibetrags im Einzelfall (§ 59) und
deren zeitliche Wirkung (§ 60).

Zitate:
* **§ 53 AbgEO:** „Im abgabenbehördlichen Vollstreckungsverfahren sind die Bestimmungen der §§ 290 bis einschließlich 291a, der §§ 291d, 291e, 292,
  292d, 292e, 292f, 292h Abs. 1 und 299a der EO sinngemäß anzuwenden.“
* **§ 54 Abs 1 AbgEO:** „Werden beschränkt pfändbare Geldforderungen auf ein Konto des Abgabenschuldners bei einem Kreditinstitut überwiesen,
  so ist eine Pfändung des Guthabens auf Antrag des Abgabenschuldners durch die Abgabenbehörde insoweit aufzuheben, als das Guthaben dem der
  Pfändung nicht unterworfenen Teil der Einkünfte für die Zeit von der Pfändung bis zum nächsten Zahlungstermin entspricht.“
* **§ 54 Abs 2 AbgEO:** „Wird ein bei einem Kreditinstitut gepfändetes Guthaben eines Abgabenschuldners, der eine natürliche Person ist, zur
  Einziehung überwiesen, so darf erst vierzehn Tage nach der Zustellung des Überweisungsbescheides an den Drittschuldner aus dem Guthaben
  geleistet oder der Betrag hinterlegt werden.“
* **§ 54 Abs 3 AbgEO:** „Die Abgabenbehörde hat die Pfändung des Guthabens über Antrag des Abgabenschuldners für den Teil aufzuheben, dessen dieser
  bis zum nächsten Zahlungstermin dringend bedarf, um seinen notwendigen Unterhalt zu bestreiten und seine laufenden gesetzlichen
  Unterhaltspflichten zu erfüllen. Der freigegebene Teil des Guthabens darf den Betrag nicht übersteigen, der dem Abgabenschuldner voraussichtlich
  nach Abs. 1 zu belassen ist. Der Abgabenschuldner hat im Antrag wenigstens glaubhaft zu machen, daß beschränkt pfändbare Geldforderungen auf das
  Konto überwiesen worden sind und daß die Voraussetzungen des ersten Satzes vorliegen.“
* **§ 59 Abs 1 AbgEO:** „Die Abgabenbehörde kann auf Antrag des Abgabenschuldners den unpfändbaren Freibetrag (§ 291a EO) erhöhen, wenn dies mit
  Rücksicht a) auf besondere Bedürfnisse des Abgabenschuldners aus persönlichen oder beruflichen Gründen oder b) auf besonders umfangreiche
  gesetzliche Unterhaltspflichten des Abgabenschuldners oder c) auf eine zu erwartende Steuermehrbelastung aufgrund mehrerer Arbeitsverhältnisse
  geboten ist.“
* **§ 59 Abs 2 AbgEO:** „Die Abgabenbehörde kann den unpfändbaren Freibetrag (§ 291a EO) herabsetzen, wenn der Abgabenschuldner im Rahmen des
  Arbeitsverhältnisses Leistungen von Dritten erhält, die nicht von § 290a Abs. 2 EO erfaßt werden.“
* **§ 60 AbgEO:** „Ändern sich die für die Berechnung des unpfändbaren Freibetrages maßgebenden Voraussetzungen, so hat die Abgabenbehörde auf
  Antrag des Abgabenschuldners den Pfändungsbescheid entsprechend zu ändern. Antragsberechtigt ist auch ein Dritter, dem der Abgabenschuldner kraft
  Gesetzes Unterhalt zu gewähren hat. Der Drittschuldner kann nach dem Inhalt des früheren Pfändungsbescheides mit befreiender Wirkung leisten, bis
  ihm der Änderungsbescheid zugestellt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §59" --gericht Vwgh --text` (vier Rechtssätze) und `"AbgEO §54"` (vier Rechtssätze).
* **VwGH 2006/13/0047** (ECLI:AT:VWGH:2007:2006130047.X01), im Wortlaut: „Während § 53 AbgEO ohne Vornahme von Modifikationen jene Vorschriften
  der EO nennt, die im abgabebehördlichen Vollstreckungsverfahren sinngemäß anzuwenden sind, und § 54 AbgEO im Wesentlichen mit § 292i EO
  inhaltsgleich ist“.
* **VwGH 2006/13/0047** (ECLI:AT:VWGH:2007:2006130047.X02), im Wortlaut: „Wie im Bereich des gerichtlichen Exekutionsverfahrens kommt daher ebenso
  wenig im abgabenbehördlichen Exekutionsverfahren eine rückwirkende Erhöhung des Pfändungsfreibetrages in Betracht; eine derartige Erhöhung kann
  nur mit Wirkung für die Zukunft erfolgen (vgl. auch § 60 AbgEO letzter Satz).“

## Befunde

* **Welche EO-Vorschriften gelten (`verweis_beispiele`):** § 53 nennt die §§ 290 bis einschließlich 291a (also auch 290a bis 290c), 291d, 291e, 292, 292d, 292e, 292f, 292h Abs 1 und 299a EO. Die §§ 291b und
  291c EO stehen nicht in der Aufzählung; für den Pfändungsschutz im Ausnahmefall gelten die §§ 59 und 60 AbgEO.
* **Der Freibetrag ist derselbe wie bei Gericht (`lohn_beispiel`):** Das Modell rechnet über `EO.Existenzminimum.pfaendbar`. Bei 2 400,00 Euro
  Berechnungsgrundlage, zwei Unterhaltsberechtigten und einem Richtsatz von 1 308,39 Euro (2026) sind 285,00 Euro pfändbar.
* **Kontenschutz (`konto_beispiele`, `freigabe_le_guthaben`):** Die Aufhebung der Kontopfändung nach Abs 1 braucht einen Antrag und darf nicht mehr als das Guthaben umfassen; die
  Freigabe nach Abs 3 nicht mehr als das, was nach Abs 1 zu belassen ist (`abs3_hoechstens_abs1`).
* **Vierzehn Tage Wartezeit (`wartezeit_grenze`):** Der Drittschuldner darf aus dem überwiesenen Guthaben einer natürlichen Person erst nach Ablauf von vierzehn
  Tagen leisten (Lesart: ab dem Tag nach dem Fristende); bei einer juristischen Person gibt es die Wartezeit nicht.
* **Freibetrag im Ausnahmefall (`ausnahme_beispiele`):** Die Erhöhung setzt einen Antrag und einen der drei Gründe voraus und steht dann im Ermessen; die
  Herabsetzung setzt keinen Antrag voraus, wohl aber Leistungen Dritter außerhalb des § 290a Abs 2 EO.
* **Nur für die Zukunft (`wirkung_grenze`):** Nach § 60 Satz 3 kann der Drittschuldner „nach dem Inhalt des früheren Pfändungsbescheides mit
  befreiender Wirkung leisten, bis ihm der Änderungsbescheid zugestellt wird“; das Modell liest das so, dass bis dahin der frühere Freibetrag
  maßgeblich ist (Lesart: Satz 3 regelt die befreiende Leistung, nicht ausdrücklich den Freibetrag). Dass eine Erhöhung des Freibetrags
  nicht rückwirkt, sagt VwGH 2006/13/0047 X02; der Rechtssatz spricht von der Erhöhung, das Modell wendet ihn auf jede Änderung an
  (Analogie, nicht Wortlaut).

## Annahmen und Lesarten

* **Richtsatz:** 2026 (130 839 Cent) aus `EO.Existenzminimum.richtsatz2026`; der Anpassungsfaktor 2027 ist kundgemacht, der Richtsatz 2027 im RIS nicht gefunden (Parameter `r`). Für eine Pfändung im Jahr 2027 ist 2026 daher nur eine Annahme.
* **Wartezeit (Abs 2):** Die vierzehn Tage rechnet das Modell nach § 108 BAO: Fristende ist der 14. Tag nach der Zustellung, verschoben bei Samstag, Sonntag oder
  Feiertag; geleistet werden darf ab dem Tag danach. Das Gesetz sagt nicht, ob am 14. Tag selbst schon geleistet werden darf (Lesart, keine Rechtsprechung gefunden).
* **Zustellungstag (§ 60):** Am Tag der Zustellung des Änderungsbescheids wirkt der neue Freibetrag bereits (Lesart); „bis ihm der Änderungsbescheid zugestellt wird“ lässt
  offen, ob der Zustellungstag selbst noch mitzählt.
* **Ermessen (§ 59):** Ob die Behörde den Freibetrag erhöht oder herabsetzt, und um wie viel, ist Ermessen; das Modell liefert nur, ob Ermessen eröffnet ist
  (`Spielraum.ermessen`), nicht die Höhe.
* **Abs 3 neben Abs 1:** Das Modell rechnet Abs 3 als Freigabe, die den Betrag nach Abs 1 nie übersteigt; wann Abs 3 neben Abs 1 einen eigenen Anwendungsbereich hat, bleibt offen.

## Nicht modelliert

* Die Berechnung der Berechnungsgrundlage selbst und die Unterhaltsexekution (siehe `EO.Existenzminimum` und `EO.Unterhaltsexekution`), die Zusammenrechnung mehrerer Einkünfte (§ 292 EO),
  die Verweise auf §§ 291d, 291e, 292d bis 292f, 292h und 299a EO im Einzelnen, die übrigen Bestimmungen des Abschnitts über Arbeitseinkommen (§§ 55 bis 58, 61 bis 64 AbgEO).
* Die Höhe der Erhöhung und Herabsetzung (Ermessen), die Glaubhaftmachung im Einzelnen und ihr Maßstab, die Folgen einer verspäteten Erledigung (nach VwGH 2006/13/0047 X02 nur über Säumnisbehelfe).
* Das Basiskonto und der Kontopfändungsschutz der EO (§§ 292i ff EO): § 54 AbgEO ist laut VwGH 2006/13/0047 X01 „im Wesentlichen“ mit § 292i EO inhaltsgleich; das Modell rechnet nur den Text der AbgEO.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Freibetrag

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.EO.Existenzminimum

/-! ## Welche EO-Vorschriften gelten (§ 53) -/

/-- Bestimmungen der Exekutionsordnung, nach denen sich fragt, ob sie im abgabenbehördlichen Verfahren gelten. Die Liste enthält die in § 53 AbgEO genannten
    und die benachbarten, nicht genannten Bestimmungen. -/
inductive EoNorm where
  | p290 | p290a | p290b | p290c | p291 | p291a | p291b | p291c | p291d | p291e
  | p292 | p292a | p292b | p292c | p292d | p292e | p292f | p292g | p292hAbs1 | p292hRest | p292i | p299a
  deriving DecidableEq, Repr

/-- § 53 AbgEO: Welche Bestimmungen der EO sinngemäß anzuwenden sind. Ausgewiesen: die Definition entfaltet die Aufzählung des Gesetzes; nicht genannt ist, was `false` ergibt. -/
def anwendbar : EoNorm → Bool
  | .p290 | .p290a | .p290b | .p290c | .p291 | .p291a => true
  | .p291d | .p291e | .p292 | .p292d | .p292e | .p292f | .p292hAbs1 | .p299a => true
  | _ => false

/-- Beispiele: § 291a EO gilt (Freibetrag), § 291b und § 291c EO nicht (nicht genannt); § 292i EO nicht (dafür § 54 AbgEO); von § 292h EO nur Abs 1. -/
theorem verweis_beispiele :
    anwendbar .p291a = true ∧ anwendbar .p290 = true ∧ anwendbar .p290c = true ∧ anwendbar .p299a = true ∧
    anwendbar .p291b = false ∧ anwendbar .p291c = false ∧ anwendbar .p292i = false ∧
    anwendbar .p292hAbs1 = true ∧ anwendbar .p292hRest = false := by
  decide

/-! ## Pfändbarer Betrag (§ 53 AbgEO iVm § 291a EO) -/

/-- Pfändbarer Betrag des Monatseinkommens: der Teil der Berechnungsgrundlage `bg` über dem unpfändbaren Freibetrag (§ 53 AbgEO iVm § 291a EO), mit
    dem Richtsatz `r`, dem Merkmal `s` (erhält Leistungen nach § 290b EO) und `n` Unterhaltsberechtigten. -/
def pfaendbarMonat (r : Nat) (s : Bool) (n bg : Nat) : Nat := pfaendbar .monat r s n bg

/-- Beispiel: Bei 2 400,00 Euro Berechnungsgrundlage, zwei Unterhaltsberechtigten, Sonderzahlungen und dem Richtsatz 2026 sind 285,00 Euro pfändbar und 2 115,00 Euro
    unpfändbar; bei 1 300,00 Euro (unter dem Richtsatz) ist nichts pfändbar. -/
theorem lohn_beispiel :
    pfaendbarMonat richtsatz2026 true 2 240000 = 28500 ∧
    freibetrag .monat richtsatz2026 true 2 240000 = 211500 ∧
    pfaendbarMonat richtsatz2026 true 0 130000 = 0 := by
  decide

/-! ## Kontenschutz (§ 54) -/

/-- Antrag auf Aufhebung der Pfändung eines Kontoguthabens (§ 54 Abs 1 und 3 AbgEO), alle Beträge in Cent. -/
structure Konto where
  /-- Das gepfändete Guthaben. -/
  guthaben : Nat
  /-- Der nicht pfändbare Teil der Einkünfte für die Zeit von der Pfändung bis zum nächsten Zahlungstermin (Abs 1). -/
  unpfaendbarBisTermin : Nat
  /-- Der Betrag, dessen der Schuldner bis zum nächsten Zahlungstermin dringend bedarf (Abs 3). -/
  dringenderBedarf : Nat
  /-- Der Abgabenschuldner hat den Antrag gestellt. -/
  antrag : Bool
  /-- Beschränkt pfändbare Geldforderungen wurden auf das Konto überwiesen (Abs 1; nach Abs 3 mindestens glaubhaft zu machen). -/
  beschraenktPfaendbarUeberwiesen : Bool
  deriving DecidableEq, Repr

/-- Aufzuhebender Teil nach Abs 1: soweit das Guthaben dem nicht unterworfenen Teil der Einkünfte entspricht; ohne Antrag oder ohne Überweisung beschränkt
    pfändbarer Forderungen nichts. -/
def freigabeAbs1 (k : Konto) : Nat :=
  if k.antrag && k.beschraenktPfaendbarUeberwiesen then min k.guthaben k.unpfaendbarBisTermin else 0

/-- Aufzuhebender Teil nach Abs 3: der dringend benötigte Teil, nicht mehr als das Guthaben und nicht mehr als der Betrag nach Abs 1 (Obergrenze, Satz 2). Die
    Glaubhaftmachung ist als Antrag und Überweisung abgebildet. -/
def freigabeAbs3 (k : Konto) : Nat :=
  if k.antrag && k.beschraenktPfaendbarUeberwiesen then min (min k.guthaben k.dringenderBedarf) k.unpfaendbarBisTermin else 0

/-- Beispiele: Guthaben 900,00 Euro, unpfändbarer Teil bis zum Termin 600,00 Euro, Bedarf 400,00 Euro. Mit Antrag: Abs 1 gibt 600,00 Euro frei, Abs 3 400,00 Euro; ohne Antrag
    nichts; bei kleinerem Guthaben (500,00 Euro) höchstens das Guthaben. -/
theorem konto_beispiele :
    freigabeAbs1 ⟨90000, 60000, 40000, true, true⟩ = 60000 ∧
    freigabeAbs3 ⟨90000, 60000, 40000, true, true⟩ = 40000 ∧
    freigabeAbs1 ⟨90000, 60000, 40000, false, true⟩ = 0 ∧
    freigabeAbs1 ⟨90000, 60000, 40000, true, false⟩ = 0 ∧
    freigabeAbs1 ⟨50000, 60000, 40000, true, true⟩ = 50000 := by
  decide

/-- Befund: Die Freigabe nach Abs 1 übersteigt weder das Guthaben noch den nicht pfändbaren Teil der Einkünfte. -/
theorem freigabe_le_guthaben (k : Konto) :
    freigabeAbs1 k ≤ k.guthaben ∧ freigabeAbs1 k ≤ k.unpfaendbarBisTermin := by
  unfold freigabeAbs1
  split <;> omega

/-- Befund (§ 54 Abs 3 Satz 2): Die Freigabe nach Abs 3 übersteigt nie den Betrag nach Abs 1 und nie den dringenden Bedarf. -/
theorem abs3_hoechstens_abs1 (k : Konto) :
    freigabeAbs3 k ≤ freigabeAbs1 k ∧ freigabeAbs3 k ≤ k.dringenderBedarf := by
  unfold freigabeAbs3 freigabeAbs1
  split <;> omega

/-- Frühester Tag, an dem der Drittschuldner aus dem zur Einziehung überwiesenen Guthaben leisten oder hinterlegen darf (§ 54 Abs 2 AbgEO): bei einer natürlichen Person
    der Tag nach Ablauf von vierzehn Tagen ab Zustellung des Überweisungsbescheids (Lesart, siehe Kopf), sonst sofort ab Zustellung. -/
def leistungFruehestens (k : Kalender) (naturlichePerson : Bool) (zugestellt : Tag) : Tag :=
  if naturlichePerson then fristEndeTage k zugestellt 14 + 1 else zugestellt

/-- Grenze (§ 54 Abs 2): Überweisungsbescheid zugestellt am Montag, 4. Jänner 2027: Das Fristende ist Montag, 18. Jänner; geleistet werden darf ab Dienstag, dem 19. Jänner 2027, und
    nicht am 18. Jänner. Bei einer juristischen Person darf schon ab der Zustellung geleistet werden. Fällt der 14. Tag auf einen Samstag (Zustellung am Samstag, 9. Jänner 2027),
    verschiebt sich das Fristende auf Montag, 25. Jänner, und geleistet werden darf ab Dienstag, 26. Jänner 2027. -/
theorem wartezeit_grenze :
    leistungFruehestens kalender2026 true (tagNr 2027 1 4) = tagNr 2027 1 19 ∧
    decide (tagNr 2027 1 18 < leistungFruehestens kalender2026 true (tagNr 2027 1 4)) = true ∧
    decide (tagNr 2027 1 19 < leistungFruehestens kalender2026 true (tagNr 2027 1 4)) = false ∧
    leistungFruehestens kalender2026 false (tagNr 2027 1 4) = tagNr 2027 1 4 ∧
    leistungFruehestens kalender2026 true (tagNr 2027 1 9) = tagNr 2027 1 26 := by
  decide

/-! ## Freibetrag im Ausnahmefall (§ 59) und Wirkung (§ 60) -/

/-- Grund, aus dem der Freibetrag erhöht werden kann (§ 59 Abs 1 lit a bis c). -/
inductive Erhoehungsgrund where
  /-- Besondere Bedürfnisse aus persönlichen oder beruflichen Gründen (lit a). -/
  | besondereBeduerfnisse
  /-- Besonders umfangreiche gesetzliche Unterhaltspflichten (lit b). -/
  | umfangreicheUnterhaltspflichten
  /-- Zu erwartende Steuermehrbelastung aufgrund mehrerer Arbeitsverhältnisse (lit c). -/
  | steuermehrbelastung
  deriving DecidableEq, Repr

/-- Ob das Gesetz der Behörde eine Entscheidung eröffnet: `ermessen`, wenn die Voraussetzungen vorliegen (sie „kann“ erhöhen oder herabsetzen), sonst `unzulaessig`. Ob und um wie
    viel, ist Ermessen und wird nicht modelliert. -/
inductive Spielraum where
  | unzulaessig
  | ermessen
  deriving DecidableEq, Repr

/-- § 59 Abs 1 AbgEO: Erhöhung des Freibetrags: Antrag und einer der Gründe. -/
def erhoehung (antrag : Bool) (grund : Option Erhoehungsgrund) : Spielraum :=
  if antrag && grund.isSome then .ermessen else .unzulaessig

/-- § 59 Abs 2 AbgEO: Herabsetzung: Leistungen Dritter im Rahmen des Arbeitsverhältnisses, die nicht von § 290a Abs 2 EO erfasst werden; ein Antrag ist nicht Voraussetzung. -/
def herabsetzung (leistungenDritterNichtErfasst : Bool) : Spielraum :=
  if leistungenDritterNichtErfasst then .ermessen else .unzulaessig

/-- Beispiele: Erhöhung mit Antrag und Grund: Ermessen; ohne Antrag oder ohne Grund: unzulässig. Herabsetzung ohne Antrag: Ermessen, wenn Leistungen Dritter vorliegen. -/
theorem ausnahme_beispiele :
    erhoehung true (some .umfangreicheUnterhaltspflichten) = .ermessen ∧
    erhoehung false (some .steuermehrbelastung) = .unzulaessig ∧
    erhoehung true none = .unzulaessig ∧
    herabsetzung true = .ermessen ∧ herabsetzung false = .unzulaessig := by
  decide

/-- Der gegenüber dem Drittschuldner maßgebliche Freibetrag am Tag `tag` der Leistung: bis zur Zustellung des Änderungsbescheids `z` der frühere, ab dem Zustellungstag der neue (§ 60 Satz 3;
    Lesart: Satz 3 betrifft die befreiende Leistung, und der Zustellungstag zählt schon zum neuen Freibetrag, siehe Annahmen. Der Rechtssatz
    VwGH 2006/13/0047 X02 nennt nur die Erhöhung, die Anwendung auf jede Änderung ist Analogie). -/
def massgeblicherFreibetrag (alt neu : Nat) (z tag : Tag) : Nat := if z ≤ tag then neu else alt

/-- Grenze (§ 60): Änderungsbescheid am Tag 800 zugestellt: Eine Leistung am Tag 799 richtet sich nach dem alten Freibetrag (1 500,00 Euro), am Tag 800 nach dem neuen (1 800,00 Euro). Eine
    Erhöhung wirkt nie zurück. -/
theorem wirkung_grenze :
    massgeblicherFreibetrag 150000 180000 800 799 = 150000 ∧
    massgeblicherFreibetrag 150000 180000 800 800 = 180000 := by
  decide

/-- Befund: Bei höherem Freibetrag ist weniger pfändbar; eine Erhöhung des Freibetrags verkleinert den pfändbaren Betrag, nie das Gegenteil. -/
theorem hoeherer_freibetrag_weniger_pfaendbar (bg a b : Nat) (h : a ≤ b) :
    bg - b ≤ bg - a := by
  omega

end AustrianLawLean.AbgEO.Freibetrag
