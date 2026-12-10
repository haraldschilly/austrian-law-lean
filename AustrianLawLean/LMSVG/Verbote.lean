import AustrianLawLean.Grundlagen.Datum

/-!
# Verbote zum Schutz der Gesundheit und vor Täuschung bei Lebensmitteln (§ 5 LMSVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Lebensmittelsicherheits- und Verbraucherschutzgesetz (LMSVG,
Gesetzesnummer 20004546): § 5 (`NOR40279501`, ab 1. September 2026), § 95 Abs 40 (`NOR40279515`). Die Fassung bis 31. August 2026
(`NOR40240854`) kannte in Abs 1 nur drei Ziffern; Z 4 (psychoaktive Stoffe) steht seit 1. September 2026 darin. Eine kundgemachte Fassung
ab 1. Jänner 2027 gibt es nicht (Abfrage mit `--datum 2027-01-02`: dieselbe Dokumentnummer).

Zitate:
* **§ 5 Abs 1 LMSVG:** „Es ist verboten, Lebensmittel, die 1. nicht sicher gemäß Art. 14 der Verordnung (EG) Nr. 178/2002 sind, d.h.
  gesundheitsschädlich oder für den menschlichen Verzehr ungeeignet sind, oder 2. verfälscht oder wertgemindert sind, ohne dass dieser Umstand
  deutlich und allgemein verständlich kenntlich gemacht ist, oder 3. den nach den § 4 Abs. 3, §§ 6 oder 57 Abs. 1 erlassenen Verordnungen
  nicht entsprechen, oder 4. psychoaktive Stoffe enthalten, deren Verwendung nicht als herkömmlich zu bezeichnen ist, in Verkehr zu bringen.“
* **§ 5 Abs 2 LMSVG:** „Es ist verboten, Lebensmittel mit zur Irreführung geeigneten Informationen in Verkehr zu bringen oder zu bewerben,
  insbesondere 1. in Bezug auf die Eigenschaften des Lebensmittels wie Art, Identität, Zusammensetzung, Menge, Haltbarkeit, Ursprungsland oder
  Herkunftsort und Methode der Herstellung oder Erzeugung; 2. indem dem Lebensmittel Wirkungen oder Eigenschaften zugeschrieben werden, die es
  nicht besitzt; 3. indem zu verstehen gegeben wird, dass sich das Lebensmittel durch besondere Merkmale auszeichnet, obwohl alle vergleichbaren
  Lebensmittel dieselben Merkmale aufweisen, insbesondere durch besondere Hervorhebung des Vorhandenseins oder Nicht-Vorhandenseins bestimmter
  Zutaten oder Nährstoffe; 4. indem durch das Aussehen, die Bezeichnung oder bildliche Darstellungen das Vorhandensein eines bestimmten
  Lebensmittels oder einer Zutat suggeriert wird, obwohl tatsächlich in dem Lebensmittel ein von Natur aus vorhandener Bestandteil oder eine
  normalerweise in diesem Lebensmittel verwendete Zutat durch einen anderen Bestandteil oder eine andere Zutat ersetzt wurde.“
* **§ 5 Abs 3 LMSVG:** „Es ist verboten, beim Inverkehrbringen oder in der Werbung einem Lebensmittel Eigenschaften der Vorbeugung, Behandlung
  oder Heilung einer menschlichen Krankheit zuzuschreiben oder den Eindruck dieser Eigenschaften entstehen zu lassen. Dies gilt nicht im Fall
  von Angaben über die Verringerung eines Krankheitsrisikos, sofern eine Zulassung gemäß der Verordnung (EG) Nr. 1924/2006 vorliegt.“
* **§ 5 Abs 4 LMSVG:** „Die Verbote der Abs. 2 und 3 gelten sinngemäß auch für die Aufmachung.“
* **§ 5 Abs 5 LMSVG:** „Lebensmittel sind 1. gesundheitsschädlich, wenn sie geeignet sind, die Gesundheit zu gefährden oder zu schädigen; 2. für
  den menschlichen Verzehr ungeeignet, wenn die bestimmungsgemäße Verwendbarkeit nicht gewährleistet ist; 3. verfälscht, wenn ihnen
  wertbestimmende Bestandteile, deren Gehalt vorausgesetzt wird, nicht oder nicht ausreichend hinzugefügt oder ganz oder teilweise entzogen
  wurden, oder sie durch Zusatz oder Nichtentzug wertvermindernder Stoffe verschlechtert wurden, oder ihnen durch Zusätze oder Manipulationen
  der Anschein einer besseren Beschaffenheit verliehen oder ihre Minderwertigkeit überdeckt wurde, oder wenn sie nach einer unzulässigen
  Verfahrensart hergestellt wurden; 4. wertgemindert, wenn sie entweder während der Herstellung oder nach der Herstellung, ohne dass eine weitere
  Behandlung erfolgt ist, eine erhebliche Minderung an wertbestimmenden Bestandteilen oder ihrer spezifischen, wertbestimmenden Wirkung oder
  Eigenschaft erfahren haben, soweit sie nicht für den menschlichen Verzehr ungeeignet sind.“
* **§ 95 Abs 40 LMSVG (Auszug):** „Die § 3 Z 9 und 15, § 5 Abs. 1 Z 3 und 4, § 24 Abs. 3 und 5 […] § 90 Abs. 4 Z 1, § 99 Abs. 1, § 106 Z 2 und § 107
  Z 4 bis 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 75/2026 treten mit 1. September 2026 in Kraft […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §5" --gericht Vwgh` (22 Treffer, die ersten zehn gelesen) und `--gericht Justiz` (fünf Treffer).
* **VwGH Ra 2019/10/0144 (29. 5. 2020), Stammrechtssatz** (`ECLI:AT:VWGH:2020:RA2019100144.L01`, GRS wie Ro 2015/10/0013) zu § 5 Abs 2 Z 3: „Nach dem
  eindeutigen Wortlaut von § 5 Abs. 2 Z. 3 LMSVG 2006 sind - wahre - Angaben, durch die zu verstehen gegeben wird, dass das Lebensmittel besondere
  Eigenschaften besitzt, obwohl alle vergleichbaren Lebensmittel dieselben Eigenschaften besitzen, zur Irreführung geeignet. Die Lösung der Frage, ob
  Hinweise zur Irreführung geeignet sind, erfordert weder eine Verbraucherbefragung noch ein Sachverständigengutachten“. Das Modell nimmt das als
  Satz: Bei Z 3 spielt es keine Rolle, ob die Angabe wahr ist (`besonderesMerkmal_wahr_oder_nicht`).
* **VwGH Ra 2019/10/0096 (29. 5. 2020), Rechtssatz** (`ECLI:AT:VWGH:2020:RA2019100096.L01`) zu § 5 Abs 5 Z 3 letzte Variante: „§ 5 Abs. 5 Z 3 letzte
  Variante LMSVG 2006, der auf die Herstellung des Lebensmittels "nach einer unzulässigen Verfahrensart" abstellt, setzt einerseits nach dem
  allgemeinen Sprachgebrauch (eine davon abweichende Definition des Begriffs "Verfahrensart" enthält das LMSVG 2006 nicht) ein bestimmtes technisches
  Procedere bei der Herstellung des Lebensmittels sowie andererseits einen dadurch bewirkten Verstoß gegen Normen voraus. Diese Voraussetzungen
  müssen kumulativ vorliegen.“ (`unzulaessigeVerfahrensart_kumulativ`)
* **VwGH Ra 2020/10/0076 (3. 11. 2021), Rechtssatz** (`ECLI:AT:VWGH:2021:RA2020100076.L01`) zu § 5 Abs 5 Z 2: Das Tatbestandsmerkmal der mangelnden Eignung für den menschlichen Verzehr stellt
  „auf eine schwer wiegende (etwa durch Verunreinigung oder durch chemische Zersetzungsprozesse verursachte) Beeinträchtigung des Lebensmittels mit Blick auf dessen beabsichtigten
  Verwendungszweck“ ab. Ob eine solche Beeinträchtigung vorliegt, ist im Modell ein Parameter (`Lebensmittel.ungeeignet`).
* **VwGH Ra 2017/10/0013 (25. 5. 2018), Rechtssatz** (`ECLI:AT:VWGH:2018:RA2017100013.L02`) zu § 5 Abs 1 Z 2: Der bloße Vorwurf des Inverkehrbringens wertgeminderter Lebensmittel genüge nicht, „weil dieses
  Verhalten nur dann strafbar ist, wenn der Umstand der Wertminderung nicht deutlich und allgemein verständlich kenntlich gemacht wird“. Das Modell liest das so, dass das Fehlen der Kenntlichmachung
  Teil des Tatbestands ist (`Lebensmittel.umstandKenntlich`); der Rechtssatz betrifft die Wertminderung; für die Verfälschung nennt der Wortlaut der Z 2 dieselbe Bedingung („verfälscht oder wertgemindert sind, ohne dass dieser Umstand […] kenntlich gemacht ist“).
* **OGH RS0121630** (4 Ob 171/06k, 19. 12. 2006, `ECLI:AT:OGH0002:2006:RS0121630`, zu § 9 Abs 1 lit b LMG 1975, im RIS auch bei § 5 Abs 3 LMSVG
  geführt): „Es ist schon das Erwecken des Eindrucks verboten, ein Lebensmittel habe Eigenschaften, die Krankheiten vorbeugen, behandeln oder
  heilen.“ Das deckt sich mit dem Wortlaut von Abs 3 („den Eindruck dieser Eigenschaften entstehen zu lassen“) und ist deshalb keine eigene Aussage
  des Modells, sondern eine Bestätigung.

## Befunde

* **Wahre Angaben können irreführen (`besonderesMerkmal_wahr_oder_nicht`):** Wer ein Lebensmittel mit einem Merkmal bewirbt, das alle vergleichbaren
  Lebensmittel haben („ohne Konservierungsstoffe“, wo keines welche enthält), verstößt nach der Rechtsprechung des VwGH gegen § 5 Abs 2 Z 3, auch wenn
  die Angabe stimmt.
* **Die „unzulässige Verfahrensart“ braucht zwei Dinge (`unzulaessigeVerfahrensart_kumulativ`):** ein technisches Verfahren und einen dadurch bewirkten
  Normverstoß; eines allein macht ein Lebensmittel nicht „verfälscht“.
* **Bewerben ist enger als Inverkehrbringen (`bewerben_ohne_abs1`):** Das Verbot des Abs 1 (unsicher, verfälscht, verordnungswidrig, psychoaktiv)
  trifft nur das Inverkehrbringen; beim bloßen Bewerben gelten Abs 2 und 3.
* **Psychoaktive Stoffe erst seit 1. September 2026 (`psychoaktiv_stichtag`):** Für Lebensmittel, die vor dem 1. 9. 2026 in Verkehr gebracht wurden, gibt es
  den Verbotsgrund nicht.
* **Risikoverringerung nur mit Zulassung (`risikoverringerung_zulassung`):** Eine Angabe über die Verringerung eines Krankheitsrisikos ist nach dem
  Wortlaut nur mit einer Zulassung nach VO (EG) Nr. 1924/2006 vom Verbot ausgenommen.

## Annahmen

(1) Die Wertungen (gesundheitsschädlich, ungeeignet, zur Irreführung geeignet, Eindruck der Heilwirkung, „herkömmlich“) sind Parameter, nicht berechnet.
(2) Die Folge „keine Verbotsgründe“ heißt `keinVerbotNachDiesemParagraphen`: Sie sagt nichts über unmittelbar anwendbares Unionsrecht
(Verordnungen (EG) Nr. 178/2002, 1169/2011, 1924/2006) und nichts über andere Gesetze (UWG, KSchG). (3) „Insbesondere“ in Abs 2 heißt: Die vier
Ziffern sind Beispiele (`Irrefuehrungsart.sonstige` für alle anderen Fälle); maßgeblich ist die Eignung zur Irreführung. (4) Eine Angabe über die
Verringerung eines Krankheitsrisikos ohne Zulassung fällt nach dem Wortlaut („Dies gilt nicht […] sofern“) unter das Verbot von Satz 1 (Lesart des
Wortlauts; keine Rechtsprechung dazu gefunden). (5) Beim Inverkehrbringen vor dem 1. 9. 2026 gilt Abs 1 ohne Z 4; eine Übergangsregel dazu steht nicht in
§ 95 Abs 40.

## Nicht modelliert

* Die Verordnungen nach § 4 Abs 3, §§ 6 und 57 Abs 1 (Abs 1 Z 3: nur als Parameter), die unmittelbar anwendbaren EU-Verordnungen (Art 14 VO 178/2002, VO 1169/2011
  über Information, VO 1924/2006 über nähr- und gesundheitsbezogene Angaben) und die Kennzeichnung im Einzelnen (Allergeninformationsverordnung,
  Loskennzeichnungsverordnung).
* Abs 6 (Forschungs- und Entwicklungszwecke ohne Zulassung), die Verwendung nicht zugelassener Stoffe zu Forschungszwecken mit Ethikkommission.
* Die Auslegung von „ungeeignet“ nach Art 14 Abs 5 VO 178/2002: Der VwGH hat dem EuGH Fragen dazu vorgelegt (VwGH Ro 2021/10/0001, 12. 12. 2022,
  `ECLI:AT:VWGH:2022:RO2021100001.J01`); der Ausgang wurde nicht abgefragt.
* Gebrauchsgegenstände und kosmetische Mittel (§§ 16 bis 18, § 5 Abs 2 und 4 sinngemäß, OGH RS0128489).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Verbote

open AustrianLawLean.Grundlagen

/-- Was getan wird: Lebensmittel in Verkehr bringen oder bewerben (Abs 1 nennt nur das Inverkehrbringen, Abs 2 und 3 auch das Bewerben). -/
inductive Handlung where
  | inVerkehrBringen
  | bewerben
  deriving DecidableEq, Repr

/-- Wo die Angabe steht: in einer Information (Abs 2 und 3) oder in der Aufmachung (Abs 4: die Verbote gelten sinngemäß). -/
inductive Ort where
  | information
  | aufmachung
  deriving DecidableEq, Repr

/-- Die Merkmale einer Verfälschung nach § 5 Abs 5 Z 3. Ein Feld je Alternative des Wortlauts; die letzte Alternative („nach einer unzulässigen Verfahrensart
    hergestellt“) hat zwei Felder, die nach VwGH Ra 2019/10/0096 beide vorliegen müssen. -/
structure Verfaelschung where
  /-- Wertbestimmende Bestandteile, deren Gehalt vorausgesetzt wird, wurden nicht oder nicht ausreichend hinzugefügt oder entzogen. -/
  bestandteileFehlen : Bool
  /-- Durch Zusatz oder Nichtentzug wertvermindernder Stoffe verschlechtert. -/
  wertminderndeStoffe : Bool
  /-- Durch Zusätze oder Manipulationen der Anschein einer besseren Beschaffenheit verliehen oder die Minderwertigkeit überdeckt. -/
  anscheinBesser : Bool
  /-- Ein bestimmtes technisches Verfahren bei der Herstellung (Teil 1 der „unzulässigen Verfahrensart“). -/
  technischesVerfahren : Bool
  /-- Das Verfahren hat einen Verstoß gegen Normen bewirkt (Teil 2). -/
  verfahrenVerstoesst : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 5 Z 3: Das Lebensmittel ist verfälscht, wenn eine der Alternativen vorliegt; die „unzulässige Verfahrensart“ nur, wenn technisches Verfahren
    und Normverstoß zusammentreffen (VwGH Ra 2019/10/0096). -/
def Verfaelschung.vorliegt (v : Verfaelschung) : Bool :=
  v.bestandteileFehlen || v.wertminderndeStoffe || v.anscheinBesser || (v.technischesVerfahren && v.verfahrenVerstoesst)

/-- Die Merkmale eines Lebensmittels, auf die § 5 Abs 1 abstellt. Keine Voreinstellung: Jedes Feld muss angegeben werden. -/
structure Lebensmittel where
  /-- Abs 5 Z 1: geeignet, die Gesundheit zu gefährden oder zu schädigen (Wertung). -/
  gesundheitsschaedlich : Bool
  /-- Abs 5 Z 2: bestimmungsgemäße Verwendbarkeit nicht gewährleistet, also für den Verzehr ungeeignet (Wertung). -/
  ungeeignet : Bool
  /-- Abs 5 Z 3: verfälscht. -/
  verfaelschung : Verfaelschung
  /-- Abs 5 Z 4: erhebliche Minderung wertbestimmender Bestandteile, soweit nicht ungeeignet (Wertung). -/
  wertgemindert : Bool
  /-- Der Umstand der Verfälschung oder Wertminderung ist „deutlich und allgemein verständlich kenntlich gemacht“. -/
  umstandKenntlich : Bool
  /-- Abs 1 Z 3: entspricht den Verordnungen nach § 4 Abs 3, §§ 6 oder 57 Abs 1 nicht. -/
  verordnungswidrig : Bool
  /-- Abs 1 Z 4: enthält psychoaktive Stoffe, deren Verwendung nicht als herkömmlich zu bezeichnen ist. -/
  psychoaktivNichtHerkoemmlich : Bool
  deriving DecidableEq, Repr

/-- Die Arten der Irreführung nach Abs 2 Z 1 bis 4 (Beispiele) und alle übrigen Fälle. -/
inductive Irrefuehrungsart where
  /-- Z 1: Eigenschaften (Art, Identität, Zusammensetzung, Menge, Haltbarkeit, Ursprungsland, Herkunftsort, Methode). -/
  | eigenschaften
  /-- Z 2: Wirkungen oder Eigenschaften zugeschrieben, die das Lebensmittel nicht besitzt. -/
  | zugeschriebeneWirkung
  /-- Z 3: besondere Merkmale, obwohl alle vergleichbaren Lebensmittel dieselben aufweisen. -/
  | besonderesMerkmal
  /-- Z 4: Vorhandensein eines Lebensmittels oder einer Zutat suggeriert, die ersetzt wurde. -/
  | ersatzzutat
  /-- Jede andere Information, die zur Irreführung geeignet ist („insbesondere“). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eine Information oder Aufmachung nach Abs 2. -/
structure Angabe where
  art : Irrefuehrungsart
  /-- Ob sie zur Irreführung geeignet ist (Wertung nach der Verkehrsauffassung; Parameter). -/
  geeignet : Bool
  /-- Ob die Angabe wahr ist. -/
  wahr : Bool
  ort : Ort
  deriving DecidableEq, Repr

/-- Abs 2: Die Angabe ist zur Irreführung geeignet. Bei Z 3 steht die Eignung nach VwGH (Stammrechtssatz Ra 2019/10/0144) fest, auch bei wahrer Angabe;
    sonst entscheidet die Wertung `geeignet`. -/
def Angabe.irrefuehrend (a : Angabe) : Bool :=
  match a.art with
  | .besonderesMerkmal => true
  | _ => a.geeignet

/-- Abs 3: Bezug auf Krankheiten. -/
inductive Krankheitsbezug where
  /-- Kein Krankheitsbezug. -/
  | keiner
  /-- Eigenschaften der Vorbeugung, Behandlung oder Heilung zugeschrieben oder der Eindruck erweckt. -/
  | vorbeugungBehandlungHeilung
  /-- Angabe über die Verringerung eines Krankheitsrisikos; `zulassung`: Zulassung nach VO (EG) Nr. 1924/2006 liegt vor. -/
  | risikoverringerung (zulassung : Bool)
  deriving DecidableEq, Repr

/-- Abs 3: Ob der Krankheitsbezug verboten ist. Die Verringerung eines Krankheitsrisikos ist nur mit Zulassung ausgenommen (Satz 2); ohne Zulassung bleibt sie
    im Verbot (Lesart des Wortlauts, Annahme 4). -/
def Krankheitsbezug.verboten : Krankheitsbezug → Bool
  | .keiner => false
  | .vorbeugungBehandlungHeilung => true
  | .risikoverringerung z => !z

/-- Was ein Unternehmer tut: Handlung, Angabe (falls eine zur Irreführung in Betracht kommt) und Krankheitsbezug samt Ort. -/
structure Auftritt where
  handlung : Handlung
  angabe : Option Angabe
  krankheitsbezug : Krankheitsbezug
  /-- Wo der Krankheitsbezug steht (Information oder Aufmachung). -/
  krankheitsort : Ort
  deriving DecidableEq, Repr

/-- Die Gründe, aus denen § 5 etwas verbietet. -/
inductive Verbotsgrund where
  /-- Abs 1 Z 1: nicht sicher, weil gesundheitsschädlich. -/
  | gesundheitsschaedlich
  /-- Abs 1 Z 1: nicht sicher, weil für den menschlichen Verzehr ungeeignet. -/
  | ungeeignet
  /-- Abs 1 Z 2: verfälscht, ohne dass der Umstand kenntlich gemacht ist. -/
  | verfaelscht
  /-- Abs 1 Z 2: wertgemindert, ohne dass der Umstand kenntlich gemacht ist. -/
  | wertgemindert
  /-- Abs 1 Z 3: den Verordnungen nicht entsprechend. -/
  | verordnungswidrig
  /-- Abs 1 Z 4 (seit 1. 9. 2026): psychoaktive Stoffe, nicht herkömmlich. -/
  | psychoaktiv
  /-- Abs 2 (Ort: Information) oder Abs 4 (Ort: Aufmachung): Irreführung. -/
  | irrefuehrung (ort : Ort)
  /-- Abs 3 (Ort: Information) oder Abs 4 (Ort: Aufmachung): Krankheitsbezug. -/
  | krankheitsbezug (ort : Ort)
  deriving DecidableEq, Repr

/-- Seit wann gilt Abs 1 Z 4? Am 1. September 2026 (§ 95 Abs 40). -/
def psychoaktivGiltAm (d : Datum) : Bool := !(Datum.lt d ⟨2026, 9, 1⟩)

/-- Die Gründe des Abs 1 für ein Lebensmittel, das am Tag `d` in Verkehr gebracht wird (nur beim Inverkehrbringen). -/
def gruendeAbs1 (d : Datum) (l : Lebensmittel) : List Verbotsgrund :=
  (if l.gesundheitsschaedlich then [Verbotsgrund.gesundheitsschaedlich] else []) ++
  (if l.ungeeignet then [Verbotsgrund.ungeeignet] else []) ++
  (if l.verfaelschung.vorliegt && !l.umstandKenntlich then [Verbotsgrund.verfaelscht] else []) ++
  (if l.wertgemindert && !l.umstandKenntlich then [Verbotsgrund.wertgemindert] else []) ++
  (if l.verordnungswidrig then [Verbotsgrund.verordnungswidrig] else []) ++
  (if l.psychoaktivNichtHerkoemmlich && psychoaktivGiltAm d then [Verbotsgrund.psychoaktiv] else [])

/-- Die Gründe des Abs 2 bis 4 für einen Auftritt (beim Inverkehrbringen und beim Bewerben). -/
def gruendeAbs2bis4 (a : Auftritt) : List Verbotsgrund :=
  (match a.angabe with
    | some g => if g.irrefuehrend then [Verbotsgrund.irrefuehrung g.ort] else []
    | none => []) ++
  (if a.krankheitsbezug.verboten then [Verbotsgrund.krankheitsbezug a.krankheitsort] else [])

/-- § 5 Abs 1 bis 5: Alle Verbotsgründe für `l` und `a` am Tag `d`. Abs 1 nur beim Inverkehrbringen, Abs 2 bis 4 auch beim Bewerben. -/
def verbotsgruende (d : Datum) (l : Lebensmittel) (a : Auftritt) : List Verbotsgrund :=
  (match a.handlung with
    | .inVerkehrBringen => gruendeAbs1 d l
    | .bewerben => []) ++ gruendeAbs2bis4 a

/-- Die Beurteilung nach § 5. `keinVerbotNachDiesemParagraphen` heißt nicht „erlaubt“ (Annahme 2). -/
inductive Ergebnis where
  | verboten (gruende : List Verbotsgrund)
  | keinVerbotNachDiesemParagraphen
  deriving DecidableEq, Repr

/-- § 5: Ist die Handlung verboten, und aus welchen Gründen? -/
def beurteilung (d : Datum) (l : Lebensmittel) (a : Auftritt) : Ergebnis :=
  match verbotsgruende d l a with
  | [] => .keinVerbotNachDiesemParagraphen
  | gs => .verboten gs

/-! ## Beispiele -/

/-- Eine Verfälschung ohne jedes Merkmal. -/
def unverfaelscht : Verfaelschung := ⟨false, false, false, false, false⟩

/-- Ein einwandfreies Lebensmittel. -/
def einwandfrei : Lebensmittel := ⟨false, false, unverfaelscht, false, false, false, false⟩

/-- Ein Auftritt ohne Angabe und ohne Krankheitsbezug. -/
def neutral (h : Handlung) : Auftritt := ⟨h, none, .keiner, .information⟩

/-- Nicht-Leerheit: Ein einwandfreies Lebensmittel ohne Angaben ist nach § 5 nicht verboten; jeder Verbotsgrund wird von einem Beispiel erreicht. -/
theorem beispiele_gruende :
    beurteilung ⟨2026, 12, 9⟩ einwandfrei (neutral .inVerkehrBringen) = .keinVerbotNachDiesemParagraphen ∧
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with gesundheitsschaedlich := true } (neutral .inVerkehrBringen)
      = .verboten [.gesundheitsschaedlich] ∧
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with ungeeignet := true } (neutral .inVerkehrBringen) = .verboten [.ungeeignet] ∧
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with verfaelschung := { unverfaelscht with anscheinBesser := true } }
      (neutral .inVerkehrBringen) = .verboten [.verfaelscht] ∧
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with wertgemindert := true } (neutral .inVerkehrBringen) = .verboten [.wertgemindert] ∧
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with verordnungswidrig := true } (neutral .inVerkehrBringen) = .verboten [.verordnungswidrig] ∧
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with psychoaktivNichtHerkoemmlich := true } (neutral .inVerkehrBringen)
      = .verboten [.psychoaktiv] ∧
    beurteilung ⟨2026, 12, 9⟩ einwandfrei
      { neutral .bewerben with angabe := some ⟨.eigenschaften, true, false, .information⟩ }
      = .verboten [.irrefuehrung .information] ∧
    beurteilung ⟨2026, 12, 9⟩ einwandfrei { neutral .bewerben with krankheitsbezug := .vorbeugungBehandlungHeilung, krankheitsort := .aufmachung }
      = .verboten [.krankheitsbezug .aufmachung] := by
  decide

/-- Befund (Wortlaut, ausgewiesen): Beim Bewerben gibt es keine Gründe aus Abs 1, auch wenn das Lebensmittel gesundheitsschädlich ist; ohne Angabe und ohne
    Krankheitsbezug ist die Werbung nach § 5 nicht verboten. Das Modell sagt damit nicht, dass Werbung für ein gesundheitsschädliches Lebensmittel erlaubt
    wäre (Annahme 2). -/
theorem bewerben_ohne_abs1 (d : Datum) (l : Lebensmittel) (ort : Ort) :
    verbotsgruende d l ⟨.bewerben, none, .keiner, ort⟩ = [] := by
  simp [verbotsgruende, gruendeAbs2bis4, Krankheitsbezug.verboten]

/-- Befund (Rechtsprechung, VwGH Ra 2019/10/0144): Bei § 5 Abs 2 Z 3 ist die Angabe zur Irreführung geeignet, auch wenn sie wahr ist und auch wenn der
    Aufrufer sie nicht für geeignet hält; bei den anderen Arten entscheidet die Wertung. -/
theorem besonderesMerkmal_wahr_oder_nicht (g : Bool) (w : Bool) (o : Ort) :
    Angabe.irrefuehrend ⟨.besonderesMerkmal, g, w, o⟩ = true ∧
    Angabe.irrefuehrend ⟨.eigenschaften, false, true, o⟩ = false := by
  simp [Angabe.irrefuehrend]

/-- Befund (Rechtsprechung, VwGH Ra 2019/10/0096): Technisches Verfahren allein oder Normverstoß allein genügen für die „unzulässige Verfahrensart“ nicht,
    beides zusammen schon. -/
theorem unzulaessigeVerfahrensart_kumulativ :
    ({ unverfaelscht with technischesVerfahren := true } : Verfaelschung).vorliegt = false ∧
    ({ unverfaelscht with verfahrenVerstoesst := true } : Verfaelschung).vorliegt = false ∧
    ({ unverfaelscht with technischesVerfahren := true, verfahrenVerstoesst := true } : Verfaelschung).vorliegt = true := by
  decide

/-- Befund (Stichtag, beidseitig): Am 31. 8. 2026 gibt es den Grund „psychoaktiv“ noch nicht, am 1. 9. 2026 schon. -/
theorem psychoaktiv_stichtag :
    beurteilung ⟨2026, 8, 31⟩ { einwandfrei with psychoaktivNichtHerkoemmlich := true } (neutral .inVerkehrBringen)
      = .keinVerbotNachDiesemParagraphen ∧
    beurteilung ⟨2026, 9, 1⟩ { einwandfrei with psychoaktivNichtHerkoemmlich := true } (neutral .inVerkehrBringen)
      = .verboten [.psychoaktiv] := by
  decide

/-- Befund (Wortlaut Abs 3 Satz 2): Mit Zulassung nach VO (EG) Nr. 1924/2006 ist die Angabe über die Verringerung eines Krankheitsrisikos nicht verboten,
    ohne Zulassung schon (Lesart, Annahme 4). -/
theorem risikoverringerung_zulassung :
    (Krankheitsbezug.risikoverringerung true).verboten = false ∧ (Krankheitsbezug.risikoverringerung false).verboten = true ∧
    Krankheitsbezug.vorbeugungBehandlungHeilung.verboten = true ∧ Krankheitsbezug.keiner.verboten = false := by
  decide

/-- Befund: Wertminderung oder Verfälschung ist nur verboten, wenn der Umstand nicht kenntlich gemacht ist (Abs 1 Z 2; VwGH Ra 2017/10/0013): Mit
    Kenntlichmachung entfällt der Grund. -/
theorem kenntlichmachung_entlastet :
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with wertgemindert := true, umstandKenntlich := true } (neutral .inVerkehrBringen)
      = .keinVerbotNachDiesemParagraphen ∧
    beurteilung ⟨2026, 12, 9⟩ { einwandfrei with wertgemindert := true, umstandKenntlich := false } (neutral .inVerkehrBringen)
      = .verboten [.wertgemindert] := by
  decide

/-- Abs 4: Die Verbote der Abs 2 und 3 gelten für die Aufmachung wie für Informationen; der Ort ändert nur die Bezeichnung des Grundes
    (*ausgewiesen:* folgt aus der Definition). -/
theorem aufmachung_wie_information (h : Handlung) (l : Lebensmittel) (d : Datum) (g : Angabe) :
    (verbotsgruende d l ⟨h, some { g with ort := .aufmachung }, .keiner, .information⟩ = []) ↔
    (verbotsgruende d l ⟨h, some { g with ort := .information }, .keiner, .information⟩ = []) := by
  have e : ∀ o, ({ g with ort := o } : Angabe).irrefuehrend = g.irrefuehrend := fun _ => rfl
  cases h <;> simp [verbotsgruende, gruendeAbs2bis4, Krankheitsbezug.verboten, e]

end AustrianLawLean.LMSVG.Verbote
