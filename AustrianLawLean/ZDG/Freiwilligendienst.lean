import AustrianLawLean.ZDG.Dauer
import AustrianLawLean.FreiwG.Dienste

/-!
# Freiwilligendienst statt Zivildienst (§ 12c ZDG)

Zivildienstgesetz 1986 (ZDG), BGBl. Nr. 679/1986. Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0.
§ 12c (`NOR40176866`, Verfassungsbestimmung).

Zitat:
* **§ 12c Abs 1 ZDG:** „Zivildienstpflichtige werden bis zur Vollendung des 28. Lebensjahres nicht zum Antritt des
  ordentlichen Zivildienstes herangezogen, wenn sie der Zivildienstserviceagentur vor der Zuweisung zum ordentlichen
  Zivildienst 1. eine Vereinbarung mit einem nach dem Freiwilligengesetz, BGBl. I Nr. 17/2012, anerkannten Träger
  über die Teilnahme an einem durchgehend mindestens zehn Monate dauernden Freiwilligen Sozialjahr, Freiwilligen
  Umweltschutzjahr oder Gedenkdienst, Friedens- oder Sozialdienst im Ausland oder 2. eine Vereinbarung nach der
  Verordnung (EU) Nr. 1288/2013 zur Einrichtung von „Erasmus+“, ABl. Nr. L 347 vom 20.12.2013 S. 50 über die
  Teilnahme an einem durchgehend mindestens zehn Monate dauernden Freiwilligendienst im Ausland vorgelegt haben.“
* **§ 12c Abs 2 ZDG:** „Zivildienstpflichtige, die bis zur Vollendung des 30. Lebensjahres anhand des vom Träger
  ausgestellten Zertifikats nachweisen, dass sie eine Tätigkeit von der in Abs. 1 genannten Art und Mindestdauer
  ausgeübt haben, sind zur Leistung des ordentlichen Zivildienstes nicht mehr heranzuziehen. Wird die Tätigkeit aus
  Gründen, die der Zivildienstpflichtige nicht zu vertreten hat, vorzeitig beendet, so ist die zurückgelegte Zeit,
  soweit sie zwei Monate übersteigt, auf den ordentlichen Zivildienst anzurechnen.“

## Lesarten

* **Monate:** Dauer und zurückgelegte Zeit in ganzen Monaten, wie in `ZDG.Dauer`.
* **Anrechnung nur des Überschusses (Lesart):** „Soweit sie zwei Monate übersteigt“ liest das Modell als die
  zurückgelegte Zeit minus zwei Monate (Abzug, auf null begrenzt; `anrechenbar`), nach dem Wort „soweit“. Die
  Materialien sind weniger deutlich: „Soweit jedoch ein Zivildienstpflichtiger die vorzeitige Beendigung an der
  Teilnahme eines Dienstes nach dem FreiwG nicht zu vertreten hat, sollen absolvierte Zeitspannen von mehr als zwei
  Monaten auf die Pflicht zu Ableistung des ordentlichen Zivildienstes angerechnet werden.“ (ErläutRV 2406 BlgNR
  24. GP, zu § 12c, gelesen auf parlament.gv.at). Liest man das als Schwelle, wird die ganze Zeit angerechnet, sobald
  sie zwei Monate übersteigt (`anrechenbarSchwelle`); nach sieben Monaten blieben dann zwei statt vier Monate
  Zivildienst (`anrechnung_lesarten`). Keine gelesene Entscheidung des BVwG rechnet die Zahl aus.
* **Alter:** „bis zur Vollendung“ rechnet das Modell wie `ZDG.Dauer` mit `Grundlagen.Datum.vollendetAmAnfang`: Am 28.
  (bzw. 30.) Geburtstag ist das Lebensjahr vollendet (**Lesart**; zum Unterschied der Zählungen siehe
  `Grundlagen.Lebensalter`).
* **Restdienst:** Die angerechnete Zeit kürzt die Dauer des ordentlichen Zivildienstes nach `ZDG.Dauer.dauerMonate`
  (Abzug, auf null begrenzt; **Lesart**, das Gesetz sagt nur „anzurechnen“).
* **Nachweis nach Abs 2 nach zehn Monaten:** Wer zehn Monate durchgehend Dienst geleistet hat, hat die Tätigkeit „von
  der in Abs. 1 genannten Art und Mindestdauer ausgeübt“, auch wenn die vereinbarte Dauer länger war und der Dienst
  danach endete; das Modell prüft nur die zurückgelegten Monate.
* **Gedenkdienst im Inland (Lesart des Modells, keine Entscheidung):** Z 1 nennt „Gedenkdienst, Friedens- oder
  Sozialdienst im Ausland“. Das Modell liest „im Ausland“ nur beim Friedens- und Sozialdienst und lässt jeden Gedenkdienst
  nach dem FreiwG genügen, auch einen an einer inländischen Gedenkstätte (§ 27 Z 1 und 3 FreiwG). Der Wortlaut ist
  doppeldeutig, eine Entscheidung dazu wurde nicht gefunden. Die Gründe sind dieselben wie bei lit l FLAG (siehe
  `FLAG.Freiwilligendienst`, dort mit den Fundstellen): (1) „Gedenkdienst, Friedens- und Sozialdienst im Ausland“ ist
  die Überschrift des Abschnitts 4 FreiwG (`NOR40176578`; § 12c sagt „Friedens- oder Sozialdienst“, der Wortlaut
  deckt sich also nicht ganz), und dieser Abschnitt regelt nach § 27 Z 1 ausdrücklich auch den Gedenkdienst im Inland,
  die Überschrift ist also ein Name; (2) § 25 FreiwG (`NOR40176578`) trennt „des Gedenkdienstes sowie des
  Friedens- und Sozialdienstes im Ausland“; (3) Abschnitt 4 mit dem Gedenkdienst im Inland (§ 27 Z 1) steht seit
  BGBl. I Nr. 17/2012 im FreiwG (Fassung vom 31. 12. 2012, `NOR40137458`: „der Gedenkdienst findet an Einsatzstellen im
  In- und Ausland statt“). Für § 12c ZDG gibt es kein so
  starkes Argument wie § 25 FreiwG; die Norm verweist aber auf Träger, die „nach dem Freiwilligengesetz […]
  anerkannt“ sind, also auf denselben Abschnitt. Die enge Lesart (der Gedenkdienst im Inland ersetzt den Zivildienst
  nicht) ist eine mögliche andere Auslegung, die das Modell nicht abbildet. Der Friedens- und Sozialdienst findet nach § 27 Z 1 FreiwG („der Friedens- und
  Sozialdienst an Einsatzstellen im Ausland“, `NOR40254799`) stets im Ausland statt; die Fortsetzung im Inland nach einem Notstand
  (§ 27 Z 2) ändert die Vereinbarung über einen Auslandsdienst nicht. Das Modell prüft deshalb den Einsatzort nicht.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ZDG 1986 §12c"` und `"ZDG §12c"` beim VwGH (je 0 Treffer), `"ZDG §12c"` beim BVwG (21
Treffer, alle Volltexte gelesen). Eine Entscheidung des VwGH zu § 12c gibt es nach den gelesenen Texten nicht; BVwG
W221 2237796-1 sagt selbst: „Es fehlt an einer Rechtsprechung des Verwaltungsgerichtshofes zu § 12c ZDG.“ Alle
folgenden Entscheidungen sind solche des Bundesverwaltungsgerichts, also nicht höchstgerichtlich.

* **Zuweisung heißt Zuweisungsbescheid:** BVwG W221 2237796-1, 18. 12. 2020 (`ECLI:AT:BVWG:2020:W221.2237796.1.00`):
  „Das Wort „Zuweisung“ in § 12c Abs. 1 ZDG ist entgegen der Ansicht des Beschwerdeführers auch nicht mit dem im
  Bescheid angeführten Beginn des Zuweisungszeitraumes zu verstehen, sondern ist damit klar der Zuweisungsbescheid
  gemäß § 8 Abs. 1 ZDG gemeint.“ Ob eine erst nach dem Bescheid, im Beschwerdeverfahren vorgelegte Vereinbarung genügt,
  beurteilt das BVwG verschieden (siehe `## Spannungen`). → `Vorlage`, `Vereinbarung.wirkt`.
* **Formmangel heilbar:** BVwG W208 2249200-1, 28. 12. 2021 (`ECLI:AT:BVWG:2021:W208.2249200.1.00`): Eine
  rechtzeitig vorgelegte, aber nur vom Zivildienstpflichtigen unterschriebene Vereinbarung ist ein Anbringen mit
  Formmangel; § 13 Abs 3 AVG „ist auch auf Formmängel betreffend einer vor Zustellung des Zuweisungsbescheides
  vorgelegten Vereinbarung nach § 12c Abs 1 Z 1 ZDG anzuwenden.“ → `Vereinbarung.formmangel`,
  `Vereinbarung.mangelBehoben`.
* **Anerkannter Träger:** BVwG W213 2194699-1, 9. 7. 2018 (`ECLI:AT:BVWG:2018:W213.2194699.1.00`): „Ob ein freiwillig
  geleistetes Sozialjahr den Zivildienst ersetzt, knüpft an die Frage, ob die freiwillige Tätigkeit bei einer
  Einrichtung, die als Träger des Freiwilligen Sozialjahres im Sinne des Freiwilligengesetzes anerkannt ist,
  absolviert wurde.“ Ein vor der Anerkennung des Trägers geleistetes Sozialjahr zählt nicht. →
  `Nachweis.traegerAnerkannt`, `Vereinbarung.traegerAnerkannt`.
* **Neun Monate genügen nicht:** BVwG W213 2233107-1, 14. 8. 2020 (`ECLI:AT:BVWG:2020:W213.2233107.1.00`), zu einer
  Vereinbarung über neun Monate (Abs 1 Z 2): „Damit ist aber die Tatbestandsvoraussetzung des § 12c Abs. 1 Z. 2 ZDG
  nicht erfüllt, wo die Vorlage einer Vereinbarung über einen Freiwilligendienst im Ausland im Ausmaß von mindestens
  zehn Monaten gefordert wird.“ → `zehn_monate_grenze` (für Z 1 gilt dieselbe Zahl im Wortlaut).
* **Abs 2 auch nach der Zuweisung:** BVwG W136 2237673-1, 29. 12. 2020 (`ECLI:AT:BVWG:2020:W136.2237673.1.00`): Das
  Zertifikat über ein Sozialjahr vom 1. 7. 2018 bis 30. 4. 2019 ging der Behörde erst nach dem Zuweisungsbescheid zu;
  der Bescheid wurde behoben. Ebenso BVwG W221 2237641-1, 14. 12. 2020 (`ECLI:AT:BVWG:2020:W221.2237641.1.00`), zu
  einem elfmonatigen Sozialjahr, dessen Zertifikat erst mit der Beschwerde kam: „Ein Neuerungsverbot besteht im
  verwaltungsgerichtlichen Verfahren nicht.“ → `ZDG.Freiwilligendienst.befreit` hängt nicht vom Zuweisungsbescheid ab
  (`abs2_ohne_zuweisungsbescheid`, ausgewiesen).
* **Keine Gleichstellung mit Zivildienern:** BVwG W108 2353428-1, 18. 11. 2026 (`ECLI:AT:BVWG:2026:W108.2353428.1.00`,
  Umweltschutzjahr und Wohnkostenbeihilfe): „§ 12c ZDG sieht unmissverständlich für bestimmte Freiwilligendienste
  unter Voraussetzungen eine Nichtheranziehung zum ordentlichen Zivildienst vor, nicht aber eine Gleichstellung mit
  Zivildienstleistenden bezüglich ihrer Ansprüche nach dem HGG.“ (Nicht modelliert, siehe unten.)

## Spannungen

### Das BVwG lässt eine erst im Beschwerdeverfahren vorgelegte Vereinbarung teils genügen, teils nicht
**Art:** Gerichte

**Wortlaut:** § 12c Abs 1 ZDG „wenn sie der Zivildienstserviceagentur vor der Zuweisung zum ordentlichen Zivildienst
1. eine Vereinbarung […] vorgelegt haben.“ (`NOR40176866`)

**Rechtsprechung:** BVwG W122 2229237-1, 19. 3. 2020 (`ECLI:AT:BVWG:2020:W122.2229237.1.00`), Vereinbarung erst im
Beschwerdeverfahren gegen den Zuweisungsbescheid vorgelegt, Bescheid behoben: „Da somit die Voraussetzung der Vorlage
der Vereinbarung erfüllt ist, und die Zuweisung auch im Rechtsmittelverfahren gegenständlich ist, hat der
Beschwerdeführer nunmehr nicht zum Antritt des ordentlichen Zivildienstes (hier: bei einer Jugendbetreuungseinrichtung
in XXXX) herangezogen zu werden.“ Dagegen BVwG W221 2237796-1, 18. 12. 2020 (`ECLI:AT:BVWG:2020:W221.2237796.1.00`):
„dass Sinn des Gesetzes ist, dass die Zivildienstserviceagentur vor der Erlassung des Zuweisungsbescheides von der
Vereinbarung erfährt, um das Zuweisungshindernis eintreten zu lassen und das Gesetz nicht auf den rechtskräftigen
Bescheid abstellt.“ Dort ist die Revision zugelassen („Die Revision ist gemäß Art. 133 Abs. 4 B-VG zulässig.“); eine
Entscheidung des VwGH wurde nicht gefunden. Nach dem Bescheid vorgelegte Vereinbarungen ließen auch W208 2208894-1,
W213 2186152-1, W296 2289375-1 und W116 2340935-1 nicht genügen.

**Modell:** Das Modell entscheidet die Frage nicht. Vor dem Zuweisungsbescheid vorgelegt: `ja`; erst im
Beschwerdeverfahren: `offen` (`Vorlage.imBeschwerdeverfahren`); sonst nach dem Bescheid: `nein`. Die beiden Lesarten
stehen als `Vereinbarung.wirktNach` mit `Lesart.w122` und `Lesart.w221`; `wirkt_offen_gdw` zeigt, dass das Ergebnis
genau dann offen ist, wenn sie verschieden ausgehen, und `beschwerdeverfahren_lesarten` zeigt es am Beispiel.

### Das BVwG beurteilt verschieden, ob eine Krankheit, die den Dienst beendet, nicht zu vertreten ist
**Art:** Gerichte

**Wortlaut:** § 12c Abs 2 Satz 2 ZDG „Wird die Tätigkeit aus Gründen, die der Zivildienstpflichtige nicht zu
vertreten hat, vorzeitig beendet, so ist die zurückgelegte Zeit, soweit sie zwei Monate übersteigt, auf den
ordentlichen Zivildienst anzurechnen.“ (`NOR40176866`)

**Rechtsprechung:** BVwG W213 2232298-1, 1. 7. 2020 (`ECLI:AT:BVWG:2020:W213.2232298.1.00`), zu einem wegen Asthma
beendeten Auslandsdienst: „Dieser Umstand ist aber - anders als etwa Naturkatastrophen und ähnliche vergleichbare
Gefahrenlagen - unzweifelhaft in der Sphäre des Beschwerdeführers gelegen und daher von ihm zu vertreten.“ Ähnlich
BVwG W221 2238826-1, 11. 2. 2021 (`ECLI:AT:BVWG:2021:W221.2238826.1.00`): „vielmehr hat der Beschwerdeführer die
vorzeitige Beendigung an der Teilnahme des Dienstes selbst zu vertreten.“; dort hatte er das Sozialjahr selbst beendet,
obwohl er in Krankenstand hätte gehen können („Eine vorzeitige Beendigung des Freiwilligen Sozialjahres war daher nicht
zwingend notwendig“). Dagegen BVwG W208 2251847-1, 1. 3. 2022 (`ECLI:AT:BVWG:2022:W208.2251847.1.00`, nicht tragend,
die Sache wurde aus einem anderen Grund zurückverwiesen): „stellt eine plötzlich auftretende schwere Erkrankung – wie
auch vom RV zutreffend angeführt – ein schicksalhaftes Ereignis dar, dass von niemandem, und damit auch nicht vom
betroffenen Zivildiener, zu vertreten ist.“ Eine Entscheidung des VwGH dazu wurde nicht gefunden.

**Materialien** (ErläutRV 2406 BlgNR 24. GP, zu § 12c, auf parlament.gv.at gelesen; auch wiedergegeben in BVwG
W213 2232298-1): „Dies wird insbesondere auf jene
Fälle zutreffen, in denen es zur Beendigung aus Gründen, die in der Sphäre des Rechtsträgers gelegen sind, gekommen
ist.“

**Modell:** Das Modell entscheidet die Frage nicht: „nicht zu vertreten“ ist eine Wertung
(`Abbruch.nichtZuVertreten`). Bei offener Wertung und mehr als zwei Monaten ist der Restdienst unbekannt (`none`);
`krankheit_lesarten` zeigt an sieben Monaten Sozialjahr den Unterschied: neun Monate Zivildienst nach der einen, vier
nach der anderen Lesart.

### Die Materialien lesen „soweit sie zwei Monate übersteigt“ als Schwelle, der Wortlaut spricht für den Abzug
**Art:** Materialien

**Wortlaut:** § 12c Abs 2 Satz 2 ZDG „… so ist die zurückgelegte Zeit, soweit sie zwei Monate übersteigt, auf den
ordentlichen Zivildienst anzurechnen.“ (`NOR40176866`)

**Materialien:** ErläutRV 2406 BlgNR 24. GP, zu § 12c, wiedergegeben in BVwG W213 2232298-1, W208 2251847-1, W221 2238826-1
und W221 2237796-1: „Soweit jedoch ein Zivildienstpflichtiger die vorzeitige Beendigung an der Teilnahme eines Dienstes
nach dem FreiwG nicht zu vertreten hat, sollen absolvierte Zeitspannen von mehr als zwei Monaten auf die Pflicht zu
Ableistung des ordentlichen Zivildienstes angerechnet werden.“ Eine Entscheidung, die die angerechnete Zeit ausrechnet,
wurde nicht gefunden.

**Modell:** Das Modell folgt dem Wortlaut („soweit“): angerechnet wird nur der Überschuss über zwei Monate
(`ZDG.Freiwilligendienst.anrechenbar`). Nach der Schwellen-Lesart der Materialien würde die ganze Zeit angerechnet
(`ZDG.Freiwilligendienst.anrechenbarSchwelle`); `ZDG.Freiwilligendienst.anrechnung_lesarten` zeigt den Unterschied nach
sieben Monaten (vier gegen zwei Monate Zivildienst).

## Befunde

* **Zehn Monate sind die Schwelle (`zehn_monate_grenze`).** Mit einer vor dem Zuweisungsbescheid vorgelegten
  Vereinbarung über neun Monate wird man zugewiesen, mit einer über mindestens zehn Monate nicht (bis zum Tag vor dem
  28. Geburtstag), mit einem Zertifikat über mindestens zehn Monate gar nicht mehr (Nachweis bis zum Tag vor dem
  30. Geburtstag; Altersgrenzen als Lesart, siehe oben).
* **Die ersten zwei Monate zählen nie, jeder weitere einen Monat (`zwei_monate_zaehlen_nie`,
  `jeder_monat_ueber_zwei`; Lesart „nur der Überschuss“, siehe Lesarten).** Bricht der Dienst ab und ist der Abbruch nicht zu vertreten, verkürzt jeder Monat über
  zwei den Zivildienst um einen Monat, bis nichts mehr übrig ist; bis zu zwei Monaten steht der Restdienst fest, gleich
  wie die Wertung ausfällt. Ein bestimmter Restdienst bleibt bestimmt, wenn die Wertung entschieden wird
  (`restdienst_offen_bestimmt`).
* **Der Sprung bei zehn Monaten (`sprung_bei_zehn_monaten`, Lesart „nur der Überschuss“).** Wer nach neun Monaten
  unverschuldet abbricht, leistet noch zwei Monate Zivildienst; wer zehn Monate durchhält und das Zertifikat eines
  anerkannten Trägers bis zur Vollendung des 30. Lebensjahres vorlegt, keinen. Nach der
  Schwellen-Lesart der Materialien bliebe nach neun Monaten kein Zivildienst (`anrechnung_lesarten`).
* **Ein Sozialjahr bei einem noch nicht anerkannten Träger zählt nicht (`nicht_anerkannt_zaehlt_nicht`), weniger als
  zehn Monate befreien nie (`weniger_als_zehn_nie`).**

## Nicht modelliert

* Abs 1 Z 2 (Erasmus+). BVwG W213 2227752-1, 15. 5. 2020 (`ECLI:AT:BVWG:2020:W213.2227752.1.00`), hielt eine
  Bestätigung über eine Teilnahme am Europäischen Solidaritätskorps nicht für eine Vereinbarung nach Z 2: „Das
  Europäische Solidaritätskorps basiert auf der Verordnung (EU) 2018/1475, Abl. Nr. L 250 vom 04.10.2018 und ist somit
  nicht mit Erasmus+ gleichzusetzen.“ Das Modell kennt nur Z 1.
* Was „durchgehend“ bei Unterbrechungen heißt (keine Entscheidung gefunden), die Zuweisung selbst (§ 8 ZDG),
  Aufschub und Befreiung nach §§ 13, 14 ZDG, Ansprüche nach dem HGG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZDG.Freiwilligendienst

open Grundlagen Grundlagen.Datum Grundlagen.Wertung FreiwG.Dienste

/-! ## Abs 1: Vereinbarung vor dem Zuweisungsbescheid -/

/-- Wann die Vereinbarung der Zivildienstserviceagentur vorgelegt wurde. -/
inductive Vorlage where
  /-- Vor dem Zuweisungsbescheid (BVwG W221 2237796-1: „Zuweisung“ ist der Bescheid). -/
  | vorZuweisungsbescheid
  /-- Erst im Beschwerdeverfahren gegen den Zuweisungsbescheid (BVwG W122 2229237-1 ließ das genügen). -/
  | imBeschwerdeverfahren
  /-- Sonst nach dem Zuweisungsbescheid (etwa nach dessen Rechtskraft). -/
  | sonstNachBescheid
  deriving DecidableEq, Repr

/-- Eine Vereinbarung nach § 12c Abs 1 Z 1, wie sie der Zivildienstserviceagentur vorgelegt wird. -/
structure Vereinbarung where
  /-- Der Dienst (jeder der fünf Dienste des FreiwG; zum Gedenkdienst im Inland siehe Lesarten). -/
  dienst : Dienst
  /-- Der Träger ist nach dem FreiwG anerkannt (BVwG W213 2194699-1). -/
  traegerAnerkannt : Bool
  /-- Vereinbarte durchgehende Dauer in ganzen Monaten. -/
  durchgehendMonate : Nat
  /-- Wann vorgelegt. -/
  vorlage : Vorlage
  /-- Die vorgelegte Vereinbarung hatte einen Formmangel (etwa eine fehlende Unterschrift). -/
  formmangel : Bool
  /-- Der Formmangel wurde nach § 13 Abs 3 AVG behoben (BVwG W208 2249200-1; ob in der Frist, prüft das Modell
      nicht, das Feld setzt es voraus). -/
  mangelBehoben : Bool
  deriving DecidableEq, Repr

/-- § 12c Abs 1 Z 1, Inhalt: anerkannter Träger, mindestens zehn Monate, kein unbehobener Formmangel. -/
def Vereinbarung.inhalt (v : Vereinbarung) : Bool :=
  v.traegerAnerkannt && 10 ≤ v.durchgehendMonate && (!v.formmangel || v.mangelBehoben)

/-- Die zwei Lesarten des BVwG zur Vorlage im Beschwerdeverfahren (siehe `## Spannungen`). -/
inductive Lesart where
  /-- BVwG W221 2237796-1: nur vor dem Zuweisungsbescheid. -/
  | w221
  /-- BVwG W122 2229237-1: auch im Beschwerdeverfahren gegen den Zuweisungsbescheid. -/
  | w122
  deriving DecidableEq, Repr

/-- § 12c Abs 1 nach einer der beiden Lesarten: Wirkt die Vereinbarung? -/
def Vereinbarung.wirktNach (l : Lesart) (v : Vereinbarung) : Bool :=
  v.inhalt &&
    match v.vorlage, l with
    | .vorZuweisungsbescheid, _ => true
    | .imBeschwerdeverfahren, .w122 => true
    | .imBeschwerdeverfahren, .w221 => false
    | .sonstNachBescheid, _ => false

/-- § 12c Abs 1: Wirkt die Vereinbarung? Gehen beide Lesarten gleich aus, steht das Ergebnis fest, sonst `offen`. -/
def Vereinbarung.wirkt (v : Vereinbarung) : Wertung :=
  if v.wirktNach .w221 == v.wirktNach .w122 then Wertung.ofBool (v.wirktNach .w221) else .offen

/-- **Satz (offen genau bei verschiedenen Lesarten; ausgewiesen, folgt aus der Definition):** `wirkt` ist genau dann offen, wenn die Lesarten des BVwG
    verschieden ausgehen. -/
theorem wirkt_offen_gdw (v : Vereinbarung) :
    v.wirkt = .offen ↔ v.wirktNach .w221 ≠ v.wirktNach .w122 := by
  unfold Vereinbarung.wirkt
  cases h1 : v.wirktNach .w221 <;> cases h2 : v.wirktNach .w122 <;> simp [Wertung.ofBool]

/-- § 12c Abs 1: Wird der Zivildienstpflichtige am Tag `stichtag` nicht zum Antritt herangezogen? Bis zur Vollendung
    des 28. Lebensjahres, wenn die Vereinbarung wirkt. -/
def nichtHeranzuziehenAbs1 (geburt stichtag : Datum) (v : Vereinbarung) : Wertung :=
  Wertung.und v.wirkt (Wertung.ofBool !(vollendetAmAnfang geburt stichtag 28))

/-- Mustervereinbarung: zehn Monate Sozialjahr bei einem anerkannten Träger, vor dem Zuweisungsbescheid vorgelegt. -/
def musterVereinbarung : Vereinbarung :=
  { dienst := .sozialjahr, traegerAnerkannt := true, durchgehendMonate := 10, vorlage := .vorZuweisungsbescheid,
    formmangel := false, mangelBehoben := false }

/-- **Grenzen (beidseitig):** Vor dem Zuweisungsbescheid vorgelegt wirken zehn Monate, neun nicht; sonst nach dem
    Bescheid vorgelegt wirkt nichts, im Beschwerdeverfahren ist es offen; eine fehlende Unterschrift schadet nur, wenn
    sie nicht behoben wird. -/
theorem zehn_monate_grenze :
    musterVereinbarung.wirkt = .ja ∧ { musterVereinbarung with durchgehendMonate := 9 }.wirkt = .nein ∧
    { musterVereinbarung with vorlage := .sonstNachBescheid }.wirkt = .nein ∧
    { musterVereinbarung with vorlage := .imBeschwerdeverfahren }.wirkt = .offen ∧
    { musterVereinbarung with formmangel := true }.wirkt = .nein ∧
    { musterVereinbarung with formmangel := true, mangelBehoben := true }.wirkt = .ja := by decide

/-- **Spannung (Vorlage im Beschwerdeverfahren):** Nach W122 2229237-1 wirkt die Vereinbarung, nach W221 2237796-1
    nicht; mit neun Monaten wirkt sie nach keiner (feststehend `nein`). -/
theorem beschwerdeverfahren_lesarten :
    { musterVereinbarung with vorlage := .imBeschwerdeverfahren }.wirktNach .w122 = true ∧
    { musterVereinbarung with vorlage := .imBeschwerdeverfahren }.wirktNach .w221 = false ∧
    { musterVereinbarung with vorlage := .imBeschwerdeverfahren, durchgehendMonate := 9 }.wirkt = .nein := by decide

/-- **Grenze 28 Jahre (beidseitig, Lesart):** Geboren am 10. 5. 2000: am 9. 5. 2028 noch nicht heranzuziehen, am
    10. 5. 2028 wieder. -/
theorem abs1_grenze_28 :
    nichtHeranzuziehenAbs1 ⟨2000, 5, 10⟩ ⟨2028, 5, 9⟩ musterVereinbarung = .ja ∧
    nichtHeranzuziehenAbs1 ⟨2000, 5, 10⟩ ⟨2028, 5, 10⟩ musterVereinbarung = .nein := by decide

/-! ## Abs 2: Zertifikat und Anrechnung -/

/-- Was nach dem Dienst nachgewiesen wird (§ 12c Abs 2 Satz 1). -/
structure Nachweis where
  /-- Der Dienst. -/
  dienst : Dienst
  /-- Der Träger war anerkannt. -/
  traegerAnerkannt : Bool
  /-- Durchgehend zurückgelegte Monate laut Zertifikat. -/
  monate : Nat
  /-- Ein Zertifikat des Trägers liegt vor. -/
  zertifikat : Bool
  /-- Tag des Nachweises (auch nach dem Zuweisungsbescheid, BVwG W136 2237673-1). -/
  tag : Datum
  deriving DecidableEq, Repr

/-- § 12c Abs 2 Satz 1: Ist der Zivildienstpflichtige nicht mehr heranzuziehen? -/
def befreit (geburt : Datum) (n : Nachweis) : Bool :=
  n.zertifikat && n.traegerAnerkannt && 10 ≤ n.monate && !vollendetAmAnfang geburt n.tag 30

/-- **Satz (ausgewiesen, BVwG W136 2237673-1, W221 2237641-1):** Der Nachweis nach Abs 2 setzt keinen Zeitpunkt vor
    dem Zuweisungsbescheid voraus; das ist eine Eigenschaft des Typs: `befreit` hat dafür keine Eingabe. Die zwei
    Konjunkte sind ein Beispiel dafür (eine zu spät vorgelegte Vereinbarung wirkt nicht, ein Zertifikat vor 30
    befreit dennoch), kein Beweis. -/
theorem abs2_ohne_zuweisungsbescheid :
    { musterVereinbarung with vorlage := .sonstNachBescheid }.wirkt = .nein ∧
    befreit ⟨2000, 5, 10⟩ ⟨.sozialjahr, true, 11, true, ⟨2026, 12, 1⟩⟩ = true := by decide

/-- **Satz (Anwendung von BVwG W213 2194699-1; ausgewiesen, folgt aus der Definition):** Ein Dienst bei einem
    nicht anerkannten Träger befreit nie, wie lange er auch
    dauerte. -/
theorem nicht_anerkannt_zaehlt_nicht (geburt : Datum) (n : Nachweis) (h : n.traegerAnerkannt = false) :
    befreit geburt n = false := by
  simp [befreit, h]

/-- **Grenze 30 Jahre (beidseitig, Lesart):** Geboren am 10. 5. 2000: Nachweis am 9. 5. 2030 rechtzeitig, am
    10. 5. 2030 nicht; neun Monate genügen nie. -/
theorem abs2_grenze_30 :
    befreit ⟨2000, 5, 10⟩ ⟨.gedenkdienst, true, 10, true, ⟨2030, 5, 9⟩⟩ = true ∧
    befreit ⟨2000, 5, 10⟩ ⟨.gedenkdienst, true, 10, true, ⟨2030, 5, 10⟩⟩ = false ∧
    befreit ⟨2000, 5, 10⟩ ⟨.gedenkdienst, true, 9, true, ⟨2029, 5, 10⟩⟩ = false := by decide

/-- Ein vorzeitig beendeter Dienst (§ 12c Abs 2 Satz 2). -/
structure Abbruch where
  /-- Zurückgelegte Monate. -/
  monate : Nat
  /-- Die Gründe der Beendigung hat der Zivildienstpflichtige nicht zu vertreten (Wertung; zur Krankheit siehe
      `## Spannungen`). -/
  nichtZuVertreten : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 12c Abs 2 Satz 2: angerechnete Monate, soweit die zurückgelegte Zeit zwei Monate übersteigt (ohne die Wertung). -/
def anrechenbar (monate : Nat) : Nat := monate - 2

/-- Die andere Lesart (Schwelle, siehe Dateikopf): Übersteigt die zurückgelegte Zeit zwei Monate, wird sie ganz
    angerechnet, sonst nichts. -/
def anrechenbarSchwelle (monate : Nat) : Nat := if 2 < monate then monate else 0

/-- Restdienst in Monaten nach einem Abbruch: Dauer des ordentlichen Zivildienstes nach `ZDG.Dauer.dauerMonate`, gekürzt
    um die angerechneten Monate, wenn der Abbruch nicht zu vertreten ist. `none`, wenn das von der offenen Wertung
    abhängt; bis zu zwei Monaten steht das Ergebnis ohne Wertung fest. -/
def restdienst (d : Dauer.Dienst) (a : Abbruch) : Option Nat :=
  if anrechenbar a.monate = 0 then some (Dauer.dauerMonate d)
  else match a.nichtZuVertreten with
    | .ja => some (Dauer.dauerMonate d - anrechenbar a.monate)
    | .nein => some (Dauer.dauerMonate d)
    | .offen => none

/-- Ein Zivildienst mit Antritt 2027 ohne Präsenzdienst (neun Monate nach `ZDG.Dauer`). -/
def zd2027 : Dauer.Dienst := { antritt := ⟨2027, 1, 1⟩ }

/-- **Satz (feststehend schlägt offen; ausgewiesen, folgt aus der Definition):** Bis zu zwei zurückgelegten Monaten wird nichts angerechnet, gleich wie die
    Wertung ausfällt. -/
theorem zwei_monate_zaehlen_nie (d : Dauer.Dienst) (a : Abbruch) (h : a.monate ≤ 2) :
    restdienst d a = some (Dauer.dauerMonate d) := by
  have : anrechenbar a.monate = 0 := by unfold anrechenbar; omega
  simp [restdienst, this]

/-- **Satz (Monotonie):** Bei nicht zu vertretendem Abbruch wird der Restdienst nie länger, wenn man länger Dienst
    geleistet hat. -/
theorem restdienst_monoton (d : Dauer.Dienst) (m m' r r' : Nat) (h : m ≤ m')
    (hr : restdienst d ⟨m, .ja⟩ = some r) (hr' : restdienst d ⟨m', .ja⟩ = some r') : r' ≤ r := by
  unfold restdienst anrechenbar at hr hr'
  simp only at hr hr'
  split at hr <;> split at hr' <;> simp at hr hr' <;> omega

/-- **Satz (jeder Monat über zwei):** Bei nicht zu vertretendem Abbruch kürzt jeder weitere Monat ab dem zweiten den
    Restdienst um genau einen Monat (bis null, `Nat`-Abzug). -/
theorem jeder_monat_ueber_zwei (d : Dauer.Dienst) (m r : Nat) (h : 2 ≤ m)
    (hr : restdienst d ⟨m, .ja⟩ = some r) : restdienst d ⟨m + 1, .ja⟩ = some (r - 1) := by
  unfold restdienst anrechenbar at hr ⊢
  simp only at hr ⊢
  have h1 : ¬ (m + 1 - 2 = 0) := by omega
  simp only [h1, ↓reduceIte]
  split at hr <;> simp at hr <;> simp <;> omega

/-- **Satz (Monotonie im Offen-Ausgang):** Steht der Restdienst bei offener Wertung schon fest, bleibt er bei jeder
    Entscheidung der Wertung gleich. -/
theorem restdienst_offen_bestimmt (d : Dauer.Dienst) (m r : Nat) (h : restdienst d ⟨m, .offen⟩ = some r)
    (w : Wertung) : restdienst d ⟨m, w⟩ = some r := by
  unfold restdienst at h ⊢
  simp only at h ⊢
  split at h
  · rename_i h0; simp only [h0, ↓reduceIte]; exact h
  · simp at h

/-- **Grenzen (beidseitig):** Bei neun Monaten Zivildienst: zwei zurückgelegte Monate verkürzen nichts, drei um einen
    Monat; nach neun Monaten unverschuldet abgebrochen bleiben zwei Monate; bei offener Wertung (und mehr als zwei
    Monaten) ist der Restdienst unbekannt. -/
theorem restdienst_grenzen :
    restdienst zd2027 ⟨2, .ja⟩ = some 9 ∧ restdienst zd2027 ⟨3, .ja⟩ = some 8 ∧
    restdienst zd2027 ⟨9, .ja⟩ = some 2 ∧ restdienst zd2027 ⟨9, .nein⟩ = some 9 ∧
    restdienst zd2027 ⟨3, .offen⟩ = none ∧ restdienst zd2027 ⟨2, .offen⟩ = some 9 := by decide

/-- **Satz (Sprung bei zehn Monaten):** Nach neun Monaten unverschuldetem Abbruch bleiben zwei Monate Zivildienst;
    wer zehn Monate durchgehend Dienst leistet und das Zertifikat vor 30 vorlegt, ist nicht mehr heranzuziehen. -/
theorem sprung_bei_zehn_monaten :
    restdienst zd2027 ⟨9, .ja⟩ = some 2 ∧
    befreit ⟨2007, 3, 1⟩ ⟨.sozialjahr, true, 10, true, ⟨2027, 9, 1⟩⟩ = true := by decide

/-- **Spannung (Krankheit):** sieben Monate Sozialjahr, wegen Krankheit abgebrochen. Nach BVwG W208 2251847-1 nicht
    zu vertreten (Restdienst vier Monate), nach W213 2232298-1 zu vertreten (neun Monate). -/
theorem krankheit_lesarten :
    restdienst zd2027 ⟨7, .ja⟩ = some 4 ∧ restdienst zd2027 ⟨7, .nein⟩ = some 9 ∧
    restdienst zd2027 ⟨7, .offen⟩ = none := by decide

/-- **Lesarten der Anrechnung:** Bei neun Monaten Zivildienst und nicht zu vertretendem Abbruch: nach sieben Monaten
    bleiben nach dem Modell (nur der Überschuss) vier Monate, nach der Schwellen-Lesart zwei; nach neun Monaten zwei
    bzw. keiner; bis zu zwei Monaten rechnen beide nichts an. -/
theorem anrechnung_lesarten :
    restdienst zd2027 ⟨7, .ja⟩ = some 4 ∧ Dauer.dauerMonate zd2027 - anrechenbarSchwelle 7 = 2 ∧
    restdienst zd2027 ⟨9, .ja⟩ = some 2 ∧ Dauer.dauerMonate zd2027 - anrechenbarSchwelle 9 = 0 ∧
    anrechenbar 2 = 0 ∧ anrechenbarSchwelle 2 = 0 ∧ anrechenbar 3 = 1 ∧ anrechenbarSchwelle 3 = 3 := by decide

/-- **Satz (weniger als zehn Monate befreien nie):** Ein Zertifikat über weniger als zehn Monate befreit nach Abs 2
    nie, wie alt der Zivildienstpflichtige ist und welcher Träger es ausstellte. -/
theorem weniger_als_zehn_nie (geburt : Datum) (n : Nachweis) (h : n.monate < 10) : befreit geburt n = false := by
  have h1 : ¬ (10 ≤ n.monate) := by omega
  simp [befreit, h1]

/-- Anwendungen der allgemeinen Sätze und der offene Ausgang von `nichtHeranzuziehenAbs1`: Mit einer erst im
    Beschwerdeverfahren vorgelegten Vereinbarung ist die Nichtheranziehung mit 25 Jahren offen; ein Sozialjahr von
    zwölf Monaten bei einem nicht anerkannten Träger befreit nicht (`nicht_anerkannt_zaehlt_nicht`); ein Zertifikat
    über neun Monate befreit nicht (`weniger_als_zehn_nie`); nach acht statt drei Monaten bleibt nicht mehr Zivildienst
    (`restdienst_monoton`); der achte Monat kürzt um genau einen (`jeder_monat_ueber_zwei`). -/
example :
    nichtHeranzuziehenAbs1 ⟨2000, 5, 10⟩ ⟨2025, 6, 1⟩
      { musterVereinbarung with vorlage := .imBeschwerdeverfahren } = .offen ∧
    befreit ⟨2000, 5, 10⟩ ⟨.sozialjahr, false, 12, true, ⟨2026, 1, 1⟩⟩ = false ∧
    befreit ⟨2000, 5, 10⟩ ⟨.sozialjahr, true, 9, true, ⟨2026, 1, 1⟩⟩ = false ∧
    3 ≤ 8 ∧ restdienst zd2027 ⟨8, .ja⟩ = some 3 :=
  ⟨by decide,
   nicht_anerkannt_zaehlt_nicht _ _ rfl,
   weniger_als_zehn_nie _ _ (by decide),
   restdienst_monoton zd2027 3 8 8 3 (by decide) (by decide) (by decide),
   jeder_monat_ueber_zwei zd2027 7 4 (by decide) (by decide)⟩

/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Eine Vereinbarung mit einem nicht anerkannten Träger wirkt
    nach § 12c Abs 1 Z 1 nicht (auch bei zehn Monaten und rechtzeitiger Vorlage), und ohne Zertifikat gibt es keine
    Befreiung nach Abs 2, auch nicht bei zehn Monaten bei einem anerkannten Träger vor dem 30. Geburtstag. -/
example :
    { musterVereinbarung with traegerAnerkannt := false }.wirkt = .nein ∧
    befreit ⟨2000, 5, 10⟩ ⟨.sozialjahr, true, 10, false, ⟨2027, 1, 1⟩⟩ = false ∧
    befreit ⟨2000, 5, 10⟩ ⟨.sozialjahr, true, 10, true, ⟨2027, 1, 1⟩⟩ = true := by
  decide

end AustrianLawLean.ZDG.Freiwilligendienst
