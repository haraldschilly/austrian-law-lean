import AustrianLawLean.Grundlagen.Stufenbau
import AustrianLawLean.Grundlagen.Auslegungsquellen
import AustrianLawLean.Grundlagen.Rechtssatz

/-!
# Auslegung und Lückenfüllung (§§ 6, 7 ABGB): Methoden, Lesarten, Stufenfolge

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Dokumentnummern: § 6 ABGB `NOR12017696`, § 7 ABGB `NOR12017697`.
Rechtsprechung (RIS) am 10. Dezember 2026 abgefragt: `ris.py judikatur "ABGB §6"` und `"ABGB §7"` (Justiz, je 50 Rechtssätze von 182
bzw. 217 Treffern gelesen), `"StGB §1"` (Justiz, alle 94), `"ABGB §6"` und `"ABGB §7"` beim VwGH (je 20 Treffer von 481 bzw. 333) und
beim VfGH (alle, 5 bzw. 7), dazu `ris.py judikatur "ABGB §6" --suchworte "öffentlichen Recht"` beim VwGH (alle 38 Treffer; Reviews vom
10. Dezember 2026). **Nur** Normtext und Rechtssätze des RIS; keine Lehrbücher, Kommentare oder Methodenlehre. Was eine
Methode ist und wann sie greift, steht im Modell nur so weit, wie § 6, § 7 oder ein zitierter Rechtssatz es sagt.

Zitate:
* **§ 6 ABGB:** „Einem Gesetze darf in der Anwendung kein anderer Verstand beygelegt werden, als welcher aus der eigenthümlichen
  Bedeutung der Worte in ihrem Zusammenhange und aus der klaren Absicht des Gesetzgebers hervorleuchtet.“
* **§ 7 ABGB:** „Läßt sich ein Rechtsfall weder aus den Worten, noch aus dem natürlichen Sinne eines Gesetzes entscheiden, so muß auf
  ähnliche, in den Gesetzen bestimmt entschiedene Fälle, und auf die Gründe anderer damit verwandten Gesetze Rücksicht genommen
  werden. Bleibt der Rechtsfall noch zweifelhaft; so muß solcher mit Hinsicht auf die sorgfältig gesammelten und reiflich erwogenen
  Umstände nach den natürlichen Rechtsgrundsätzen entschieden werden.“

## Was modelliert ist

* **`Methode`:** vierzehn Methoden, jede mit mindestens einem Rechtssatz oder dem Gesetzestext als Beleg (`Methode.beleg`,
  `Methode.imGesetz`, `jede_methode_belegt`): Wortsinn, Zusammenhang, Absicht des Gesetzgebers, historische Auslegung, Zweck
  (objektiv-teleologisch), verfassungskonforme und richtlinienkonforme Auslegung, Berichtigung eines Redaktionsversehens, Gesetzesanalogie,
  Rechtsanalogie, natürliche Rechtsgrundsätze, teleologische Reduktion, Umkehrschluss und Größenschluss. Welche gefestigt belegt sind,
  hängt von der Schwelle ab (`Methode.gefestigtBelegt`).
* **Stufenfolge des § 7** (`Stufe7`, `Ausgang`, `stufenfolge`): Worte und natürlicher Sinn, dann ähnliche Fälle und Gründe verwandter
  Gesetze, dann natürliche Rechtsgrundsätze; der Ausgang nennt die Stufe, die entschieden hat, oder ist `offen`.
* **Lesarten als Mengen erfasster Fälle** (`Lesart`, `Lesart.enger`): Die Ordnung „enger als“ ist die Inklusion; sie ist eine
  Halbordnung (`enger_refl`, `enger_trans`, `enger_antisymm`, `echtEnger_halbordnung`). Der `Rahmen` hält den üblichen und den äußersten
  möglichen Wortsinn fest.
* **Analogie und Lücke** (`Lage`, `Behandlung`, `Lage.behandlung`, `Lage.mitAnalogie`): Eine Lücke gibt es nur außerhalb des äußersten
  Wortsinns und nur, wenn die planwidrige Unvollständigkeit erwiesen ist; ist sie zweifelhaft, entscheidet der Bereich (öffentliches
  Recht: im Zweifel beabsichtigt; Privatrecht: im Modell offen). Die Analogie erweitert die Lesart (`enger_analogie`), nie ohne Lücke
  (`ohne_erwiesene_luecke_keine_analogie`), und sie ist Rechtsfortbildung, nicht Auslegung (`analogie_ueberschreitet_wortsinn`).
* **Teleologische Reduktion** (`Reduktion`, `Reduktion.lesart`): verengt die Lesart (`reduktion_enger`), nur mit Nachweis von Zweck und
  Willkür (`reduktion_ohne_nachweis`), und darf die Vorschrift nicht zur Gänze entkleiden (`Reduktion.zulaessig`).
* **Rangfolge der Methoden als Parameter** (`entscheide`, `zulaessige`, `rangfolgen_aendern_antwort`): Argumente (`Argument`: Methode,
  Stütze, Lesart) und eine Rangfolge ergeben eine Lesart oder `none` (offen).
* **Rechtssätze als Werte von `Rechtssatz`** (`rs0008896` bis `vfghB175_57`) mit Nummer, Gericht, Normen und Zahl der Entscheidungen.

## Rechtsprechung (nur Wortlaut der Rechtssätze; Zahl der Entscheidungen siehe `Grundlagen.Rechtssatz`)

* **Wortsinn zuerst:** OGH RS0008896 (40 Entscheidungen): „Die Auslegung beginnt mit der Wortinterpretation“; RS0008796 (26): „Der übliche
  normale Wortsinn ist ein Hinweis, aber nicht mehr für die Auslegung einer Norm; der noch mögliche Wortsinn begrenzt diese Auslegung.“
  RS0016495 (10): „Der äußerste mögliche Wortsinn bildet die Grenze zwischen objektiv teleologischer Auslegung und ergänzender
  Rechtsfortbildung.“ VwGH (ECLI:AT:VWGH:2025:RA2023040058.L03, 2 Entscheidungen): Vorrang der Wortinterpretation bei
  Verwaltungsgesetzen aus Art 18 B-VG.
* **Zweck und Absicht des Gesetzgebers:** RS0008836 (42): „[…] dann ist die Absicht des Gesetzgebers zu erforschen“ und „objektiv -
  teleologische Interpretation“; RS0109735 (24): objektiv-teleologische Auslegung „geht“ der „isolierten subjektiv-historischen
  Auslegung vor“, solange sie nicht zu widersprüchlichen Ergebnissen oder offenbaren Wertungswidersprüchen führt.
* **Materialien:** RS0008776 (28): „Sie hat aber eine gewisse Vermutung der Richtigkeit für sich.“ RS0008800 (21): Materialien erst,
  „wenn die Ausdrucksweise des Gesetzes selbst zweifelhaft ist“; RS0008799 (43): ein Rechtssatz, der nur in den Materialien steht,
  „kann nicht durch Auslegung Geltung erlangen“.
* **Keine feste Rangfolge:** RS0008877 (12): „[…] eine generelle erschöpfende Rangordnung der einzelnen Auslegungskriterien nicht
  aufgestellt werden kann“, die Methoden dürften „nicht mechanisch hintereinander angewendet werden“, es sei „eine Gesamtwürdigung
  vorzunehmen“. Daher ist die Rangfolge im Modell ein Parameter.
* **Planwidrige Lücke als Voraussetzung der Analogie:** RS0098756 (106), RS0106092 (28), RS0008866 (158): „Eine Rechtslücke ist eine
  planwidrige Unvollständigkeit innerhalb des positiven Rechts“; RS0008757 (51): ohne sie „sind die Voraussetzungen für eine
  Gesetzeslücke nicht gegeben“. RS0008845 (16): Eine planwidrige Lücke ist „mit Hilfe der Gesetzesanalogie, der Rechtsanalogie oder durch
  Heranziehung der natürlichen Rechtsgrundsätze zu schließen“. RS0008826 (26) zur Gesetzesanalogie.
* **Umkehrschluss:** RS0008870 (39): „Vom Gesetzgeber beabsichtigte Lücken rechtfertigen einen Umkehrschluss; Analogie ist hingegen
  geboten, wenn für eine verschiedene Behandlung der Sachverhalte kein Grund zu finden ist.“
* **Teleologische Reduktion:** RS0008979 (55): „Die (verdeckte) Lücke besteht im Fehlen einer nach der ratio notwendigen Ausnahme.“
  Vorausgesetzt sei „stets der Nachweis“ einer Fallgruppe, die vom Zweck nicht getroffen wird, und dass die Gleichbehandlung „sachlich
  ungerechtfertigt und willkürlich wäre“; zur Gänze entkleiden dürfe man die Vorschrift nicht. RS0106113 (42): Nachweis des Gesetzeszwecks.
* **Im öffentlichen Recht:** OGH RS0008912 (4): „Analogie ist zwar grundsätzlich auch im Verwaltungsrecht erlaubt“, aber „im Zweifel“
  dürfe „aus dem Fehlen einer ausdrücklichen Gesetzesregelung nicht auf eine Lücke geschlossen werden“. VwGH
  (ECLI:AT:VWGH:2026:RO2026120001.J03 u. a., je 1 Entscheidung): Lücke „im Zweifel als beabsichtigt“.
* **Gelten §§ 6, 7 ABGB im öffentlichen Recht?** Zu § 6 sagt der VwGH es in ständiger Rechtsprechung seit 2001: Unter den 38 Treffern der Abfrage tragen
  16 Rechtssätze den Satz, der älteste Stammrechtssatz ECLI:AT:VWGH:2001:1998060240.X01 (98/06/0240) mit 6 Entscheidungen, ebenso
  ECLI:AT:VWGH:2018:RO2018080019.J01 (5): „Auch im öffentlichen Recht ist bei einer Interpretation nach jenen grundlegenden Regeln des Rechtsverständnisses
  vorzugehen, die im ABGB für den Bereich der Privatrechtsordnung normiert sind. § 6 ABGB verweist zunächst auf die Bedeutung des Wortlautes in
  seinem Zusammenhang.“ ECLI:AT:VWGH:2017:RA2014080056.L02 (2): „Nach der ständigen Rechtsprechung des Verwaltungsgerichtshofs ist auch im
  öffentlichen Recht nach der grundlegenden Auslegungsregel des § 6 ABGB vorzugehen“. Zu § 7: VfGH B54/72 (1) nennt die „auch für den Bereich
  des öffentlichen Rechtes geltende allgemeine Auslegungsregel“ des § 7 ABGB (ebenso WI-3/49, 1950); der VwGH erkennt die Analogie im
  öffentlichen Recht an (ECLI:AT:VWGH:2026:RO2026120001.J03, 1). Dass **beide** Paragrafen in dieser Form (und nicht nur „die im ABGB normierten
  grundlegenden Regeln“) gelten, sagt kein VwGH-Rechtssatz; für § 7 stehen nur die VfGH-Sätze von 1950 und 1972 und der Analogie-Satz.

## Befunde

* **Die Ordnung der Lesarten ist eine Halbordnung** (`enger_refl`, `enger_trans`, `enger_antisymm`, `echtEnger_halbordnung`): Aus
  „enger“ in beide Richtungen folgt Gleichheit, weil eine Lesart nur durch ihre Menge bestimmt ist. Das ist ein Satz über das Modell
  (Mengenlehre), kein Satz des Rechts.
* **Die Analogie kann die Lesart nur erweitern, und nur dort, wo eine Lücke erwiesen ist** (`enger_analogie`,
  `analogie_nur_ausserhalb_wortsinn`, `ohne_erwiesene_luecke_keine_analogie`): Jeder neu erfasste Fall liegt außerhalb des äußersten
  Wortsinns, ist planwidrig unvollständig geregelt und mit dem Geregelten vergleichbar. Wo die Lücke beabsichtigt ist, bleibt es beim
  Umkehrschluss (`beabsichtigte_luecke_bleibt`). **Annahmen:** Die Lage (`Lage.planwidrig`, `Lage.vergleichbar`, `Lage.rahmen`) ist Parameter,
  das Modell prüft sie nicht am Gesetz.
* **Zweifel an der Lücke geht im öffentlichen Recht zulasten der Analogie, im Privatrecht bleibt es offen** (`oeffentlich_zweifel_keine_analogie`,
  `privat_zweifel_offen`): Die Rechtssätze sagen für das öffentliche Recht „im Zweifel beabsichtigt“; für das Privatrecht sagt RS0008912 nur
  „anders“, nicht was dann gilt. Das Modell bleibt dort offen und erfindet keine Vermutung für eine Lücke.
* **Die Analogie überschreitet den Wortsinn, die Reduktion bleibt darin** (`analogie_ueberschreitet_wortsinn`, `reduktion_im_wortsinn`):
  Das ist die Grenzziehung von RS0016495 zwischen Auslegung und Rechtsfortbildung, angewandt auf Lesarten.
* **Die Reduktion verengt, die Analogie erweitert, und beide zusammen ordnen sich** (`reduktion_enger`, `reduktion_analogie_kette`,
  `reduktion_echt_enger_gdw`): Jede reduzierte Lesart ist enger als jede analog erweiterte Lesart desselben Ausgangs.
* **Die Rangfolge der Methoden entscheidet, nicht das Gesetz** (`rangfolgen_aendern_antwort`): Bei widerstreitenden Argumenten
  liefern zwei Rangfolgen verschiedene Lesarten. Welche gilt, sagt im Modell niemand; RS0008877 verneint eine allgemeine Rangordnung.
  Ein Ergebnis wird immer von einem Argument getragen (`entscheide_hat_argument`), und einigen sich die Argumente, ist die Rangfolge
  gleichgültig (`einig_nie_gegenteil`).
* **Ein eindeutiger Wortlaut blendet die anderen Methoden aus, im Modell nach dem VwGH** (`eindeutig_blendet_zweck_aus`): ECLI:AT:VWGH:2022:RO2018080001.J03
  (1 Entscheidung): dann „besteht für eine weitergehende Interpretation nach anderen Methoden grundsätzlich kein Raum mehr“;
  ECLI:AT:VWGH:2025:RA2024010068.L01 (2): wenn „Zweifel über den Inhalt der Regelung nicht aufkommen“ können, ist die Untersuchung anderer
  Methoden „nicht möglich“. Das sind Sätze des VwGH zu Verwaltungsgesetzen; die Regel für alle Bereiche ist **Modellentscheidung**. Der OGH
  sagt nur, der Vorrang der Wortauslegung vor der subjektiv-historischen gelte nur, wo die objektiv-teleologischen Kriterien keine oder
  widersprüchliche Ergebnisse liefern (RS0008765, RS0109735), und dass bei der wörtlichen Auslegung nicht stehenzubleiben ist, wenn Bestimmungen
  sinnlos blieben (RS0010053); ob das mit dem VwGH-Satz zusammenpasst, ist nicht entschieden. Ob ein Wortlaut eindeutig ist, ist Parameter.
* **Die Stufenfolge des § 7 ist eine Vorrangfolge** (`stufe1_geht_vor`, `stufe2_nur_nach_stufe1`, `offen_gdw`, `stufenfolge_hat_beleg`): Eine
  spätere Stufe wird nur befragt, wenn die frühere nichts entscheidet; entscheidet keine, ist der Ausgang offen und nicht „kein Anspruch“.
* **Die Gefestigtheit einer Methode ist eine Schwelle** (`wortsinn_schwelle`, `groessenschluss_nur_einzelentscheidungen`): Der Wortsinn ist
  mit bis zu 40 Entscheidungen belegt, der Größenschluss nur mit je einer; mit der Schwelle 2 fällt er heraus.
* **Gelten §§ 6, 7 ABGB im öffentlichen Recht?** (`geltung_paragraph6_schwelle`, `geltung_paragraph7_schwelle`, `luecke_zweifel_oeffentlich_schwelle`): Für § 6
  ja, nach dem VwGH in ständiger Rechtsprechung (der stärkste Rechtssatz, 98/06/0240, hat 6 Entscheidungen, mit der Schwelle 7 fehlt er);
  für § 7 stehen die VfGH-Sätze von 1950 bis 1972 und der VwGH-Satz zur Analogie, je mit einer Entscheidung. Der Zweifelssatz zur Lücke trägt RS0008912
  mit 4 Entscheidungen, bei Schwelle 5 fehlt er. Die Zahlen sind Untergrenzen (Lesestand), keine Aussage über die Rechtslage.

## Nicht modelliert

* **Methoden ohne Rechtssatz im Lesestand:** Die Gesamtanalogie als eigene Figur und der Inhalt der Rechtsanalogie (RS0008845 nennt sie nur beim
  Namen), die Auslegung nach dem Willen der Parteien (§§ 914, 915 ABGB, andere Norm), das Gewohnheitsrecht, die unionsrechtskonforme
  Auslegung über die Richtlinienkonformität hinaus, die Einheit der Rechtsordnung als eigenes Argument, die Rangordnung der Methoden
  über das hinaus, was die Rechtssätze (bedingt) sagen. Sie sind Parameter oder offen.
* Die Rechtssätze zum Kollektivvertrag, zu Betriebsvereinbarungen, Bescheiden, Vereinsstatuten und Allgemeinen Vertragsbedingungen
  (Auslegung nach §§ 6, 7 ABGB oder nach den Regeln für Gesetze): gelesen, aber hier nicht modelliert; sie betreffen die Frage, **was** nach
  §§ 6, 7 ausgelegt wird, nicht die Methoden.
* Die Bedingungen, unter denen der Vorrang des Wortlauts weicht (RS0008765: offenbare Wertungswidersprüche; RS0008768: klarer Wortlaut und
  Materialien stimmen überein), sind nur als Rechtssatzwert (`rs0008765`) und im Docstring da, nicht als Regel des Entscheidungsverfahrens;
  als Regel ist nur der VwGH-Satz zum eindeutigen Wortlaut modelliert (`zulaessige`).
* Ob die Gerichte des öffentlichen Rechts weitere Methoden (etwa die Auslegung im Lichte von Grundrechten) anwenden: nicht abgefragt.
* Ob zwei Rechtssätze mit gleicher Aussage ihre Entscheidungszahlen addieren: bewusst nicht (`Grundlagen.Rechtssatz`).
* Die Prüfung, ob eine Lage (planwidrig, vergleichbar, Zweck nachgewiesen) vorliegt: sie ist Eingabe, nicht Ableitung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Auslegung

open AustrianLawLean.Grundlagen.Stufenbau (Halbordnung)
open AustrianLawLean.Grundlagen.Auslegungsquellen (Stuetze Auslegungsart Annahme Gruendung)
open AustrianLawLean.Grundlagen.Rechtssatz (Gericht Rechtssatz gefestigt belegt)

/-! ## Rechtssätze als Werte (Belege) -/

/-- OGH RS0008896, 40 Entscheidungen: Auslegung beginnt mit dem Wortsinn. -/
def rs0008896 : Rechtssatz :=
  { nummer := "RS0008896", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 40,
    leitsatz := "Die Auslegung beginnt mit der Wortinterpretation, worunter die Erforschung des Wortsinnes, der Bedeutung eines Ausdruckes oder eines Gesetzes nach dem Sprachgebrauch zu verstehen ist." }

/-- OGH RS0008787, 14 Entscheidungen: Zusammenhang und systematische Stellung (logische Auslegung). -/
def rs0008787 : Rechtssatz :=
  { nummer := "RS0008787", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 14,
    leitsatz := "Der Zusammenhang der auszulegenden Worte und Sätze mit anderen Worten und Sätzen der betreffenden Gesamtregelung und ihre systematische Stellung ist zu berücksichtigen (logische Auslegung)." }

/-- OGH RS0008836, 42 Entscheidungen: Absicht des Gesetzgebers, Zweck der Regelung (objektiv-teleologisch). -/
def rs0008836 : Rechtssatz :=
  { nummer := "RS0008836", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 42,
    leitsatz := "Bleibt nach Wortinterpretation und logischer Auslegung die Ausdrucksweise des Gesetzes dennoch zweifelhaft, dann ist die Absicht des Gesetzgebers zu erforschen (SZ 22/1; Arb 7174, 6622). Man versucht, den Sinn einer Bestimmung unter Bedachtnahme auf den Zweck der Regelung zu erfassen (objektiv - teleologische Interpretation). Der Auslegende hat die gesetzgeberische Regelung und die darin zum Ausdruck kommenden Wertmaßstäbe selbständig weiter - und zu Ende zu denken." }

/-- OGH RS0008796, 26 Entscheidungen: üblicher Wortsinn nur Hinweis, noch möglicher Wortsinn begrenzt. -/
def rs0008796 : Rechtssatz :=
  { nummer := "RS0008796", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 26,
    leitsatz := "Der übliche normale Wortsinn ist ein Hinweis, aber nicht mehr für die Auslegung einer Norm; der noch mögliche Wortsinn begrenzt diese Auslegung." }

/-- OGH RS0016495, 10 Entscheidungen: äußerster möglicher Wortsinn als Grenze zur Rechtsfortbildung. -/
def rs0016495 : Rechtssatz :=
  { nummer := "RS0016495", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 10,
    leitsatz := "Der äußerste mögliche Wortsinn bildet die Grenze zwischen objektiv teleologischer Auslegung und ergänzender Rechtsfortbildung." }

/-- OGH RS0008877, 12 Entscheidungen: keine erschöpfende Rangordnung der Auslegungskriterien. -/
def rs0008877 : Rechtssatz :=
  { nummer := "RS0008877", gericht := .ogh, normen := ["ABGB §6"], entscheidungen := 12,
    leitsatz := "Da die Auslegung ein dialektischer Prozess ist und außerdem eine generelle erschöpfende Rangordnung der einzelnen Auslegungskriterien nicht aufgestellt werden kann, dürfen die verschiedenen Auslegungsmethoden nicht mechanisch hintereinander angewendet werden, es ist vielmehr eine Gesamtwürdigung vorzunehmen und unter Heranziehung aller zur Verfügung stehender in wertender Entscheidung der Sinn der Regelung klarzustellen." }

/-- OGH RS0008776, 28 Entscheidungen: historische Auslegung und Gesetzesmaterialien. -/
def rs0008776 : Rechtssatz :=
  { nummer := "RS0008776", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 28,
    leitsatz := "Die historische Auslegung, die Feststellung des Willens des geschichtlichen Gesetzgebers an Hand des Gesetzesmaterialien, bedarf besonderer Vorsicht, weil diese nicht Gesetz geworden sind und mit dem wahren Willen des Gesetzgebers nicht übereinstimmen müssen. Sie hat aber eine gewisse Vermutung der Richtigkeit für sich." }

/-- OGH RS0008800, 21 Entscheidungen: Materialien erst bei zweifelhafter Ausdrucksweise. -/
def rs0008800 : Rechtssatz :=
  { nummer := "RS0008800", gericht := .ogh, normen := ["ABGB §6", "StGB §1"], entscheidungen := 21,
    leitsatz := "Die Gesetzesmaterialien können erst dann zur Auslegung einer Gesetzesbestimmung herangezogen werden, wenn die Ausdrucksweise des Gesetzes selbst zweifelhaft ist" }

/-- OGH RS0008799, 43 Entscheidungen: Rechtssatz nur in den Materialien. -/
def rs0008799 : Rechtssatz :=
  { nummer := "RS0008799", gericht := .ogh, normen := ["ABGB §6", "StGB §1"], entscheidungen := 43,
    leitsatz := "Ein Rechtssatz, der im Gesetz nicht angedeutet ist und nur in den Materialien steht, kann nicht durch Auslegung Geltung erlangen" }

/-- OGH RS0008765, 13 Entscheidungen: Vorrang der Wortauslegung vor der subjektiv-historischen nur bei fehlendem Zweckargument. -/
def rs0008765 : Rechtssatz :=
  { nummer := "RS0008765", gericht := .ogh, normen := ["ABGB §6", "ABGB §7", "KBGG §2 Abs6 Satz2"], entscheidungen := 13,
    leitsatz := "Der unbedingte Vorrang der gramatikalischen und der systematisch-logischen Auslegung vor der subjektiv historischen gilt nur, wo allein diese Auslegungskriterien in Frage stehen, wo also die \"objektiv-teleologischen\" Kriterien keine oder widersprüchliche Ergebnisse liefern." }

/-- OGH RS0109735, 24 Entscheidungen: objektiv-teleologische Auslegung geht der isolierten subjektiv-historischen vor. -/
def rs0109735 : Rechtssatz :=
  { nummer := "RS0109735", gericht := .ogh, normen := ["ABGB §6", "ABGB §7", "GmbHG §67 Abs1"], entscheidungen := 24,
    leitsatz := "Das Gesetz ist - selbst im Rahmen historischer Auslegung - nach der \"ihm eigenen Vernünftigkeit\", also teleologisch \"gemäß den erkennbaren Zwecken und dem Grundgedanken einer Regelung\" zu verstehen. Als Auslegungsziel sind allerdings immer (nur) \"die heute rechtlich maßgebenden relevanten Sinngehalte der Norm zu suchen\". Liegen der Auslegung jedoch objektiv-teleologische Kriterien zugrunde, die - wie hier - einem Leitgedanken des Gesetzes (Gläubigerschutz) in seiner steten Entwicklung durch Novellen und Rechtsprechung verpflichtet sind, geht eine solche Interpretation der isolierten subjektiv-historischen Auslegung vor, solange dabei weder widersprüchliche Ergebnisse erzielt werden noch das nächstliegende Verständnis offenbare Wertungswidersprüche in der Rechtsordnung provoziert." }

/-- OGH RS0098756, 106 Entscheidungen: Analogie setzt planwidrige Lücke voraus. -/
def rs0098756 : Rechtssatz :=
  { nummer := "RS0098756", gericht := .ogh, normen := ["ABGB §7", "ASVG §306 Abs1"], entscheidungen := 106,
    leitsatz := "Ein Analogieschluss setzt eine Gesetzeslücke voraus, das heißt also, dass der Rechtsfall nach dem Gesetz nicht beurteilt werden kann, jedoch von Rechts wegen einer Beurteilung bedarf. Es muss also eine \"planwidrige Unvollständigkeit\", dass heißt eine nicht gewollte Lücke, vorliegen." }

/-- OGH RS0008866, 158 Entscheidungen: Begriff der Rechtslücke. -/
def rs0008866 : Rechtssatz :=
  { nummer := "RS0008866", gericht := .ogh, normen := ["ABGB §7", "ASVG §306 Abs1"], entscheidungen := 158,
    leitsatz := "Eine Rechtslücke ist eine planwidrige Unvollständigkeit innerhalb des positiven Rechts, gemessen am Maßstab der gesamten geltenden Rechtsordnung." }

/-- OGH RS0106092, 28 Entscheidungen: Analogie setzt Gesetzeslücke voraus. -/
def rs0106092 : Rechtssatz :=
  { nummer := "RS0106092", gericht := .ogh, normen := ["ABGB §7", "ABGB idF ErbRÄG 2015 §776", "StGB §1", "VersVG §11c Abs2", "ASVG §306 Abs1"], entscheidungen := 28,
    leitsatz := "Analogie setzt jedenfalls eine regelwidrige Gesetzeslücke voraus." }

/-- OGH RS0008757, 51 Entscheidungen: ohne planwidrige Unvollständigkeit keine Lücke. -/
def rs0008757 : Rechtssatz :=
  { nummer := "RS0008757", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 51,
    leitsatz := "Liegt eine \"planwidrige Unvollständigkeit\" des Gesetzes nicht vor, sind die Voraussetzungen für eine Gesetzeslücke nicht gegeben." }

/-- OGH RS0008826, 26 Entscheidungen: Gesetzesanalogie. -/
def rs0008826 : Rechtssatz :=
  { nummer := "RS0008826", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 26,
    leitsatz := "Bei der Gesetzesanalogie (Gesetzeseinzelanalogie) ist zu prüfen, ob nach der im Gesetz zum Ausdruck kommenden Wertung angenommen werden muss, dass der geregelte und der ungeregelte Fall in den maßgeblichen Voraussetzungen des Tatbestandes übereinstimmten, sodass die vom Gesetzgeber an den geregelten Tatbestand geknüpfte Rechtsfolge auch beim ungeregelten Tatbestand eintreten soll." }

/-- OGH RS0008845, 16 Entscheidungen: planwidrige Lücke wird durch Gesetzesanalogie, Rechtsanalogie oder natürliche Rechtsgrundsätze geschlossen. -/
def rs0008845 : Rechtssatz :=
  { nummer := "RS0008845", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 16,
    leitsatz := "Eine planwidrige Lücke ist mit Hilfe der Gesetzesanalogie, der Rechtsanalogie oder durch Heranziehung der natürlichen Rechtsgrundsätze zu schließen." }

/-- OGH RS0008870, 39 Entscheidungen: beabsichtigte Lücke und Umkehrschluss. -/
def rs0008870 : Rechtssatz :=
  { nummer := "RS0008870", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 39,
    leitsatz := "Vom Gesetzgeber beabsichtigte Lücken rechtfertigen einen Umkehrschluss; Analogie ist hingegen geboten, wenn für eine verschiedene Behandlung der Sachverhalte kein Grund zu finden ist." }

/-- OGH RS0025102, 9 Entscheidungen: Analogie ist nur bei ausschließendem Charakter des Tatbestands ausgeschlossen. -/
def rs0025102 : Rechtssatz :=
  { nummer := "RS0025102", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 9,
    leitsatz := "Die analoge Anwendung eines Tatbestandes ist nur dann ausgeschlossen, wenn ersichtlich ist, dass der Gesetzgeber die Rechtsfolge nur eintreten lassen will, wenn gerade die Voraussetzungen des geregelten Tatbestandes erfüllt sind, also die Nichtregelung dem Plan des Gesetzes entspricht; ein solcherart \"ausschließender Charakter\" eines Rechtssatzes ist allerdings nicht zu vermuten, sondern muss besonders erwiesen werden." }

/-- OGH RS0008859, 20 Entscheidungen: bloß Wünschenswertes ist keine Lücke. -/
def rs0008859 : Rechtssatz :=
  { nummer := "RS0008859", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 20,
    leitsatz := "Es bedeutet noch keine durch Analogie zu schließende Gesetzeslücke, wenn der Gesetzgeber eine Regelung nicht vorgenommen hat, die ein Autor als wünschenswert empfindet." }

/-- OGH RS0103694, 11 Entscheidungen: bloß rechtspolitisch Erwünschtes trägt keine Analogie. -/
def rs0103694 : Rechtssatz :=
  { nummer := "RS0103694", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 11,
    leitsatz := "Das bloß rechtspolitisch Erwünschte ist keine ausreichende Grundlage für eine ergänzende Rechtsfindung durch Analogiebildung." }

/-- OGH RS0008903, 27 Entscheidungen: Ausnahmebestimmungen. -/
def rs0008903 : Rechtssatz :=
  { nummer := "RS0008903", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 27,
    leitsatz := "Ausnahmebestimmungen sind im allgemeinen nicht ausdehnend auszulegen" }

/-- OGH RS0008979, 55 Entscheidungen: teleologische Reduktion. -/
def rs0008979 : Rechtssatz :=
  { nummer := "RS0008979", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 55,
    leitsatz := "Die teleologische Reduktion verschafft der ratio legis nicht gegen einen zu engen, sondern gegen einen überschießend weiten Gesetzeswortlaut Durchsetzung. Die (verdeckte) Lücke besteht im Fehlen einer nach der ratio notwendigen Ausnahme." }

/-- OGH RS0106113, 42 Entscheidungen: teleologische Reduktion erfordert Nachweis des Gesetzeszwecks. -/
def rs0106113 : Rechtssatz :=
  { nummer := "RS0106113", gericht := .ogh, normen := ["ABGB §6", "ABGB §7", "MRG §46a Abs4"], entscheidungen := 42,
    leitsatz := "Die teleologische Reduktion einer gesetzlichen Regelung erfordert den klaren Nachweis des Gesetzeszwecks" }

/-- OGH RS0008793, 21 Entscheidungen: verfassungskonforme Auslegung im Zweifel. -/
def rs0008793 : Rechtssatz :=
  { nummer := "RS0008793", gericht := .ogh, normen := ["ABGB §6", "ABGB §7", "B-VG Art140", "StGB §1"], entscheidungen := 21,
    leitsatz := "Gesetze sind im Zweifel verfassungskonform auszulegen." }

/-- OGH RS0114158, 32 Entscheidungen: richtlinienkonforme Interpretation. -/
def rs0114158 : Rechtssatz :=
  { nummer := "RS0114158", gericht := .ogh, normen := ["ABGB §6", "Richtlinie 85/374/EWG vom 25.7.1985 (PH-RL) Art11"], entscheidungen := 32,
    leitsatz := "Richtlinienkonforme Interpretation darf den normativen Gehalt der nationalen Regelung nicht grundlegend neu bestimmen und kann im nationalen Recht keine neuen Institute (wie hier den angestrebten und in der Transparenz-Richtlinie gar nicht vorgesehenen Stimmrechtsausschluss) schaffen." }

/-- OGH RS0009100, 13 Entscheidungen: Redaktionsversehen und abändernde Auslegung. -/
def rs0009100 : Rechtssatz :=
  { nummer := "RS0009100", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 13,
    leitsatz := "Der Richter muss bei der Anwendung des Gesetzes zunächst einmal in kritischer Weise den echten und richtigen Gesetzestext ermitteln. Ergibt sich dabei, dass der Gesetz gewordene Wortlaut insoferne fehlerhaft ist, als er nicht dem Willen des Gesetzesgebers entspricht, dann liegt ein Redaktionsversehen vor, dessen Verbesserung (durch Anwendung des wahren Willens des Gesetzesgebers) im Wege abändernder Auslegung jedoch nur dann zulässig ist, wenn der wahre Wille des Gesetzgebers mit Sicherheit nachweisbar ist." }

/-- OGH RS0008763, 8 Entscheidungen: offenkundiges Redaktionsversehen. -/
def rs0008763 : Rechtssatz :=
  { nummer := "RS0008763", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 8,
    leitsatz := "Ist ein Redaktionsversehen offenkundig, wird es, so es vom Gesetzgeber nicht beseitigt wird, durch Gesetzesauslegung beseitigt werden können." }

/-- OGH RS0010053, 17 Entscheidungen: wörtliche Auslegung darf nicht zu sinnlosen Bestimmungen führen. -/
def rs0010053 : Rechtssatz :=
  { nummer := "RS0010053", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 17,
    leitsatz := "Bei der wörtlichen Auslegung darf nicht stehengeblieben werden, wenn sich dadurch für einzelne Bestimmungen kein Anwendungsgebiet ergibt, sie also sinnlos blieben (so schon SZ 44/25)." }

/-- OGH RS0008912, 4 Entscheidungen: Analogie im Verwaltungsrecht. -/
def rs0008912 : Rechtssatz :=
  { nummer := "RS0008912", gericht := .ogh, normen := ["ABGB §7"], entscheidungen := 4,
    leitsatz := "Analogie ist zwar grundsätzlich auch im Verwaltungsrecht erlaubt (VwSlg 6973/A), doch ist dabei zu beachten, dass im öffentlichen Recht (anders als im Privatrecht) im Zweifel aus dem Fehlen einer ausdrücklichen Gesetzesregelung nicht auf eine Lücke geschlossen werden darf (VwSlg 9677/A; VwSlg 11305/A)." }

/-- OGH RS0008831, 4 Entscheidungen: Gewaltentrennung und keine extensive Auslegung zum Nachteil des Beschuldigten. -/
def rs0008831 : Rechtssatz :=
  { nummer := "RS0008831", gericht := .ogh, normen := ["ABGB §6", "B-VG Art24", "StGB §1"], entscheidungen := 4,
    leitsatz := "a) Gewaltentrennung: Der Oberste Gerichtshof weist es von sich, einen mangelhaften oder unbefriedigenden Gesetzestext zu korrigieren oder zu ergänzen, d.h. Aufgaben zu übernehmen, die verfassungsgemäß nicht der vollziehenden, sondern ausschließlich der gesetzgebenden Gewalt zukommen (SZ 40/154, EvBl 1972/159 = JBl 1972,538, EvBl 1973/29, RiZ 1973,15). b) Ein Gesetz darf niemals extensiv zum Nachteil eines Beschuldigten (Verurteilten) ausgelegt werden (so schon EvBl 1970/358)." }

/-- OGH RS0088691, 1 Entscheidungen: begrenzt extensive und exzessive Auslegung einer Strafbestimmung, Größenschluss. -/
def rs0088691 : Rechtssatz :=
  { nummer := "RS0088691", gericht := .ogh, normen := ["StGB §1"], entscheidungen := 1,
    leitsatz := "Begrenzt - extensive Auslegung einer Strafbestimmung (das ist im Rahmen des äußerstmöglichen Wortsinnes der Norm) ist auch zum Nachteil des Täters zulässig, exzessiv - ausdehnende Interpretation (das ist über diese Grenze hinaus) in diese Richtung hin unzulässig; ein Größenschluß setzt begrifflich die Unvereinbarkeit des Ergebnisses selbst mit dem weitestmöglichen Wortsinn der betreffenden Norm voraus." }

/-- OGH RS0075142, 2 Entscheidungen: Analogieverbot ist das Verbot der Analogie zur Rechtsneuschaffung. -/
def rs0075142 : Rechtssatz :=
  { nummer := "RS0075142", gericht := .ogh, normen := ["MRK Art7 Abs1", "StGB §1"], entscheidungen := 2,
    leitsatz := "Unter dem aus dem Gesetzlichkeitsprinzip abgeleiteten Analogieverbot ist, weil jede Auslegung denknotwendig einen Ähnlichkeitsschluß darstellt, nur das Verbot einer Analogie zum Zwecke der Rechtsneuschaffung (insbesondere in malam partem) zu verstehen" }

/-- OGH RS0088977, 6 Entscheidungen: Strafgesetz nicht über den Wortsinn hinaus (Gesetzlichkeitsprinzip). -/
def rs0088977 : Rechtssatz :=
  { nummer := "RS0088977", gericht := .ogh, normen := ["StGB §1 Abs1", "StGB §129 Z2"], entscheidungen := 6,
    leitsatz := "Unter \"Öffnen\" versteht man im gegebenen Zusammenhang nach dem Sprachgebrauch ein Zugänglichmachen des Inneren des Behältnisses, das einen unmittelbaren (körperlichen) Zugriff auf dessen Inhalt ermöglicht. Eine Interpretation dieses deskriptiven Tatbestandsmerkmales, die über diesen Wortsinn hinausginge, indem auch das Bewirken einer automatischen Geldausgabe (durch mißbräuchliche Benützung einer Bankomat-Scheckkarte) dem körperlichen Zugriff auf den Inhalt gleichgesetzt würde, überschritte das strenge Gesetzlichkeitsprinzip des § 1 Abs 1 StGB." }

/-- OGH RS0107583, 1 Entscheidungen: durch Analogie oder Größenschluss kein neues Strafrecht. -/
def rs0107583 : Rechtssatz :=
  { nummer := "RS0107583", gericht := .ogh, normen := ["StGB §1"], entscheidungen := 1,
    leitsatz := "Durch Analogie oder Größenschluß kann nicht neues Strafrecht geschaffen werden, für Tatsachenfeststellungen gilt dies jedoch nicht." }

/-- OGH RS0088796, 2 Entscheidungen: Analogie zugunsten des Täters. -/
def rs0088796 : Rechtssatz :=
  { nummer := "RS0088796", gericht := .ogh, normen := ["StGB §1", "StGB §167"], entscheidungen := 2,
    leitsatz := "Fall einer zugunsten des Täters zulässigen Analogie: Schenkungsweiser Verzicht auf eine effektiv und ernstlich angebotene volle Schadensgutmachung kommt im Rahmen des § 167 StGB einer solchen gleich." }

/-- OGH RS0064076, 1 Entscheidungen: den Täter privilegierende Rechtsanwendung durch Gesetzesanalogie. -/
def rs0064076 : Rechtssatz :=
  { nummer := "RS0064076", gericht := .ogh, normen := ["KartG 1972 §102 Abs1 Z1", "KartG 1972 §102 Abs2 Z2", "StGB §1"], entscheidungen := 1,
    leitsatz := "§ 102 Abs 1 Z 1 und Z 2 erfassen die Durchführung nicht eingetragener Kartelle lückenlos, wobei in Z 1 im Vergleich zur Z 2 insofern eine privilegierende Regelung getroffen wird, als zur Strafbarkeit zusätzlich eine vorläufige Untersagung des Kartells erforderlich ist. In der Zuordnung eines Kartells zu einer der in § 102 Abs 1 Z 1 KartG bezeichneten Arten (hier: § 1 Abs 1 Z 3 KartG) liegt demnach eine den Täter privilegierende Rechtsanwendung, die auch im Wege von Ähnlichkeitsschlüssen (Gesetzesanalogie) zulässig ist." }

/-- OGH RS0088780, 9 Entscheidungen: Analogie bei strafprozessualen Vorschriften. -/
def rs0088780 : Rechtssatz :=
  { nummer := "RS0088780", gericht := .ogh, normen := ["StGB §1", "StPO §1 ff"], entscheidungen := 9,
    leitsatz := "In bezug auf strafprozessuale Vorschriften ist die Schließung einer unbeabsichtigten Regelungslücke im Wege der Analogie generell zulässig." }

/-- OGH RS0105930, 1 Entscheidungen: kein Analogieverbot im Strafverfahrensrecht. -/
def rs0105930 : Rechtssatz :=
  { nummer := "RS0105930", gericht := .ogh, normen := ["StGB §1"], entscheidungen := 1,
    leitsatz := "Kein Analogieverbot im Strafverfahrensrecht." }

/-- OGH RS0088744, 1 Entscheidungen: Analogie zum Nachteil außerhalb des materiellen Strafrechts. -/
def rs0088744 : Rechtssatz :=
  { nummer := "RS0088744", gericht := .ogh, normen := ["StGB §1"], entscheidungen := 1,
    leitsatz := "Zulässigkeit der Analogie auch zum Nachteil des Täters, soweit diese nicht materielles Strafrecht (sondern bloß einen Adhäsionsanspruch, hier: § 24 (3) PresseG; vgl ÖJZ 1980,65) betrifft." }

/-- VwGH Ra 2026/01/0124 u. a. (4 Entscheidungen, Untergrenze): Wortsinn, Zweck, Zusammenhang, Absicht des Gesetzgebers. -/
def vwghWortsinnZweck : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2026:RA2026010124.L05", gericht := .vwgh, normen := ["ABGB §6", "VwRallg"], entscheidungen := 4,
    leitsatz := "Bei der Interpretation einer Gesetzesnorm ist auf den Wortsinn und insbesondere auch auf den Zweck der Regelung, auf den Zusammenhang mit anderen Normen sowie die Absicht des Gesetzgebers abzustellen." }

/-- VwGH Ra 2023/04/0058 u. a. (2 Entscheidungen, Untergrenze): Vorrang der Wortinterpretation bei Verwaltungsgesetzen wegen Art 18 B-VG. -/
def vwghWortlautVorrang : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2025:RA2023040058.L03", gericht := .vwgh, normen := ["ABGB §6", "ABGB §7", "B-VG Art18", "VwRallg"], entscheidungen := 2,
    leitsatz := "Die Bindung der Verwaltung an das Gesetz nach Art. 18 B-VG bewirkt einen Vorrang des Gesetzeswortlautes aus Gründen der Rechtsstaatlichkeit und der demokratischen Legitimation der Norm. Dies bedeutet bei Auslegung von Verwaltungsgesetzen einen Vorrang der Wortinterpretation in Verbindung mit der grammatikalischen und der systematischen Auslegung sowie äußerste Zurückhaltung gegenüber der Anwendung sogenannter \"korrigierender Auslegungsmethoden\" (vgl. VwGH 23.2.2001, 98/06/0240)." }

/-- VwGH Ra 2024/01/0068 u. a. (2 Entscheidungen, Untergrenze): jede Auslegungsmethode findet ihre Grenze im eindeutigen Wortlaut. -/
def vwghWortlautgrenze : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2025:RA2024010068.L01", gericht := .vwgh, normen := ["ABGB §6", "VwRallg"], entscheidungen := 2,
    leitsatz := "Nach der ständigen Rechtsprechung des Verwaltungsgerichtshofes findet die Methode der verfassungskonformen Interpretation - wie auch jede andere Auslegungsmethode - ihre Grenze im eindeutigen Wortlaut des Gesetzes (vgl. etwa VwGH 13.3.2009, 2005/12/0240; 29.6.2011, 2009/12/0141; 24.2.2016, Ro 2016/10/0005, 0006). Dies bedeutet bei Auslegung von Gesetzen einen Vorrang der Wortinterpretation in Verbindung mit der grammatikalischen und der systematischen Auslegung sowie äußerste Zurückhaltung gegenüber der Anwendung sogenannter \"korrigierender Auslegungsmethoden\" (vgl. etwa VwGH 3.10.2018, Ro 2018/12/0014; 22.3.2019, Ra 2018/04/0089). Können allerdings auf Grund des eindeutigen und klaren Wortlautes einer Vorschrift Zweifel über den Inhalt der Regelung nicht aufkommen, dann ist eine Untersuchung, ob nicht etwa eine andere Auslegungsmethode einen anderen Inhalt ergeben würde, nicht möglich." }

/-- VwGH Ro 2018/08/0001 (1 Entscheidung): klares Ergebnis nach dem Wortsinn, kein Raum für andere Methoden. -/
def vwghEindeutigerWortlaut : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2022:RO2018080001.J03", gericht := .vwgh, normen := ["ABGB §6", "ABGB §7", "ASVG §341", "VwRallg"], entscheidungen := 1,
    leitsatz := "Erbringt bereits die objektive Auslegung nach dem Wortlaut (Wortsinn) ein klares und eindeutiges Ergebnis, besteht für eine weitergehende Interpretation nach anderen Methoden grundsätzlich kein Raum mehr (vgl. VwGH 9.7.1991, 89/12/0236; u.a.)." }

/-- VwGH Ra 2021/11/0032 u. a. (3 Entscheidungen, Untergrenze): teleologische Reduktion. -/
def vwghTeleologischeReduktion : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2024:RA2021110032.L09", gericht := .vwgh, normen := ["ABGB §6", "ABGB §7", "VwRallg"], entscheidungen := 3,
    leitsatz := "Die Rechtsfigur der teleologischen Reduktion (oder Restriktion) verschafft der ratio legis gegen einen überschießend weiten Gesetzeswortlaut Durchsetzung. Voraussetzung ist stets der Nachweis, dass eine umschreibbare Fallgruppe von den Grundwertungen oder Zwecken des Gesetzes entgegen seinem Wortlaut gar nicht getroffen wird und dass sie sich von den eigentlich gemeinten Fallgruppen so weit unterscheidet, dass die Gleichbehandlung sachlich ungerechtfertigt und willkürlich wäre (vgl. VwGH 18.9.2002, 2002/17/0119 bis 0123; 15.9.2015, Ro 2014/15/0034). Die \"verdeckte\" Lücke besteht im Fehlen einer nach der ratio notwendigen Ausnahme" }

/-- VwGH Ro 2023/08/0011 (1 Entscheidung): teleologische Reduktion setzt planwidrig überschießende Regelung voraus, im Zweifel keine. -/
def vwghReduktionZweifel : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2026:RO2023080011.J03", gericht := .vwgh, normen := ["ABGB §6", "ABGB §7", "VwRallg"], entscheidungen := 1,
    leitsatz := "Um zu einer einschränkenden Auslegung des Wortlautes einer Regelung zu gelangen, müsste sich eine teleologische Reduktion als zulässig erweisen. Die Rechtsfigur der \"teleologischen Reduktion\" verschafft der ratio legis nicht gegen einen zu engen, sondern gegen einen überschießend weiten Gesetzeswortlaut Durchsetzung. Diese setzt aber nach den im Sinn der Rechtsprechung des EuGH relevanten \"im nationalen Recht anerkannten Auslegungsmethoden\" voraus, dass eine Gesetzesauslegung nach zulässigen Interpretationsmethoden auf das Vorliegen einer planwidrig überschießenden Regelung hinweist, die der ratio legis nicht entspricht. Ebenso wie im Zweifel anzunehmen ist, dass das Unterbleiben einer gesetzlichen Regelung beabsichtigt war und insofern keine durch Analogie zu schließende Rechtslücke vorliegt (vgl. VwGH 9.3.1990, 88/17/0182), ist - jedenfalls im Zweifel - auch nicht davon auszugehen, dass die Anwendung einer ausdrücklich getroffenen Regelung vom Gesetzgeber nicht auf alle davon erfassten Fälle - objektiv (insbesondere durch den systematischen Zusammenhang mit der gesamten Regelung des betreffenden Sachbereiches) erkennbar - beabsichtigt war (vgl. VwGH 23.2.2007, 2006/12/0110)." }

/-- VwGH Ro 2026/12/0001 (1 Entscheidung): Analogie im öffentlichen Recht, Lücke im Zweifel beabsichtigt. -/
def vwghAnalogieOeffentlich : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2026:RO2026120001.J03", gericht := .vwgh, normen := ["ABGB §7", "B-VG Art7 Abs1", "VwRallg"], entscheidungen := 1,
    leitsatz := "Die Rechtsprechung des Verwaltungsgerichtshofes hat die grundsätzliche Zulässigkeit der Analogie auch im öffentlichen Recht wiederholt anerkannt. Voraussetzung hiefür ist freilich das Bestehen einer echten (d.h. planwidrigen) Rechtslücke. Sie ist dort anzunehmen, wo das Gesetz, gemessen an seiner eigenen Absicht und immanenten Teleologie, unvollständig, also ergänzungsbedürftig, ist, und wo seine Ergänzung nicht etwa einer vom Gesetz gewollten Beschränkung widerspricht. Da das öffentliche Recht, im Besonderen das Verwaltungsrecht, schon von der Zielsetzung her nur einzelne Rechtsbeziehungen unter dem Gesichtspunkt des öffentlichen Interesses zu regeln bestimmt ist, muss eine auftretende Rechtslücke in diesem Rechtsbereich im Zweifel als beabsichtigt angesehen werden." }

/-- VwGH Ra 2023/21/0160 (1 Entscheidung): echte Gesetzeslücke, im Zweifel im öffentlichen Recht Unterbleiben beabsichtigt. -/
def vwghLueckeOeffentlich : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2025:RA2023210160.L02", gericht := .vwgh, normen := ["ABGB §7", "VwRallg"], entscheidungen := 1,
    leitsatz := "Voraussetzung für die analoge Anwendung verwandter Rechtsvorschriften ist das Bestehen einer echten Gesetzeslücke; das heißt einer planwidrigen und daher durch Analogie zu schließenden Unvollständigkeit innerhalb des positiven Rechts, gemessen am Maßstab der gesamten geltenden Rechtsordnung. Eine Lücke ist demnach nur dort anzunehmen, wo das Gesetz (gemessen an der mit seiner Erlassung verfolgten Absicht und seiner immanenten Teleologie) unvollständig, also ergänzungsbedürftig ist und wo seine Ergänzung nicht etwa einer vom Gesetz gewollten Beschränkung widerspricht (vgl. das hg. Erkenntnis vom 3. Juli 2002, Zl. 2002/08/0127, mwN). Im Zweifel ist das Unterbleiben einer bestimmten Regelung im Bereich des öffentlichen Rechts als beabsichtigt anzusehen (vgl. das hg. Erkenntnis vom 30. September 1994, Zl. 93/08/0254)." }

/-- VwGH Ro 2024/01/0003 (1 Entscheidung): Analogieschluss setzt echte Lücke voraus, im Zweifel im öffentlichen Recht Unterbleiben beabsichtigt. -/
def vwghLueckeOeffentlich2 : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2024:RO2024010003.J06", gericht := .vwgh, normen := ["ABGB §6", "ABGB §7", "VwRallg"], entscheidungen := 1,
    leitsatz := "Nach der Rechtsprechung setzt ein Analogieschluss das Vorliegen einer echten Gesetzeslücke, also das Bestehen einer planwidrigen Unvollständigkeit des Gesetzes voraus. Ein Abweichen vom Gesetzeswortlaut ist nach der Judikatur des Verwaltungsgerichtshofes nur dann zulässig, wenn eindeutig feststeht, dass der Gesetzgeber etwas anderes gewollt hat, als er zum Ausdruck gebracht hat, so beispielsweise wenn den Gesetzesmaterialien mit Sicherheit entnommen werden kann, dass der Wille des Gesetzgebers tatsächlich in eine andere Richtung gegangen ist, als sie in der getroffenen Regelung zum Ausdruck kommt. Im Zweifel ist das Unterbleiben einer bestimmten Regelung im Bereich des öffentlichen Rechts als beabsichtigt anzusehen (vgl. etwa VwGH 24.2.2016, Ro 2014/10/0061, mwN)." }

/-- VwGH Ra 2025/12/0085 (1 Entscheidung): Interpretation im öffentlichen Recht nach den Regeln des ABGB. -/
def vwghAbgbOeffentlich : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2026:RA2025120085.L03", gericht := .vwgh, normen := ["ABGB §6", "B-VG Art18", "VwRallg"], entscheidungen := 1,
    leitsatz := "Auch im öffentlichen Recht ist bei einer Interpretation nach jenen grundlegenden Regeln des Rechtsverständnisses vorzugehen, die im ABGB für den Bereich der Privatrechtsordnung normiert sind." }

/-- VwGH Ra 2024/01/0068 (1 Entscheidung): Verwaltungsstrafrecht, äußerst möglicher Wortsinn als Grenze. -/
def vwghVStGWortsinn : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2025:RA2024010068.L02", gericht := .vwgh, normen := ["ABGB §6", "B-VG Art18 Abs1", "VStG §1 Abs1", "VwRallg"], entscheidungen := 1,
    leitsatz := "Bei einem Verwaltungsstrafverfahren ist § 1 Abs. 1 VStG zu berücksichtigen, welcher festlegt, dass die Bestrafung einer Tat nur insoweit zulässig ist, als ihre Begehung mit Strafe bedroht war. Es besteht also das Erfordernis einer die Tatbegehung als solche erfassenden einschlägigen Strafvorschrift. Die Tat muss ausdrücklich mit Strafe bedroht sein. Die Grenzen des strafrechtlich Verbotenen müssen verlässlich bestimmt werden können. Im Verwaltungsstrafrecht bildet daher der äußerst mögliche Wortsinn die Grenze belastender Strafrechtsgewinnung" }

/-- VwGH Ra 2024/01/0068 (1 Entscheidung): Ergänzung eines Strafgesetzes durch Analogie oder Größenschluss zum Nachteil des Täters untersagt. -/
def vwghNullumCrimen : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2025:RA2024010068.L06", gericht := .vwgh, normen := ["ABGB §6", "VStG §1 Abs1", "VwRallg"], entscheidungen := 1,
    leitsatz := "Entsprechend dem im Strafrecht allgemein geltenden Grundsatz: Nullum crimen sine lege ist Voraussetzung für die Verhängung einer Strafe, dass die Tat zur Zeit ihrer Begehung ausdrücklich durch ein Gesetz für strafbar erklärt war. Strafrechtsquelle ist ausschließlich das geschriebene Gesetz. Eine Ergänzung dieses Gesetzes durch Analogie oder jede andere Art von Lückenschließung (etwa durch Größenschluss) zum Nachteil des Täters ist untersagt." }

/-- VfGH B54/72 (1 Entscheidung): § 7 ABGB als auch im öffentlichen Recht geltende Auslegungsregel; Eindeutigkeit schließt die
    Gesetzesanalogie aus. Das Verweismarkup des RIS ist im Auszug weggelassen. -/
def vfghB54_72 : Rechtssatz :=
  { nummer := "ECLI:AT:VFGH:1972:B54.1972", gericht := .vfgh, normen := ["ABGB §7", "EMRK Art14"], entscheidungen := 1,
    leitsatz := "Weder § 67 noch § 10 Abs. 1 Z 2 EStG 1967 enthalten Gesetzeslücken, die nach der auch für den Bereich des öffentlichen Rechtes geltenden allgemeinen Auslegungsregel des § 7 ABGB (vgl. Slg. 1916/1950) im Wege einer Analogie geschlossen werden müßten; für eine Gesetzesanalogie ist dort kein Raum, wo die gesetzlichen Bestimmungen eine eindeutige Regelung treffen" }

/-- VfGH WI-3/49 (1 Entscheidung): Ausfüllung von Gesetzeslücken nach § 7 ABGB. Das Verweismarkup des RIS ist im Auszug weggelassen. -/
def vfghWI3_49 : Rechtssatz :=
  { nummer := "ECLI:AT:VFGH:1950:WI_3.1950", gericht := .vfgh, normen := ["ABGB §7"], entscheidungen := 1,
    leitsatz := "Zur Ausfüllung von Gesetzeslücken muß nach der allgemeinen Auslegungsregel des § 7 ABGB auf ähnliche in den Gesetzen bestimmt entschiedene Fälle Rücksicht genommen werden." }

/-- VfGH B174/48 (1 Entscheidung): Gegenüber Gesetzen gelten die §§ 6 ff. ABGB, nicht die Vertragsauslegung. Das Verweismarkup des RIS
    ist im Auszug weggelassen. -/
def vfghB174_48 : Rechtssatz :=
  { nummer := "ECLI:AT:VFGH:1948:B174.1948", gericht := .vfgh, normen := ["ABGB §6ff", "ABGB §915"], entscheidungen := 1,
    leitsatz := "Die für Verträge geltenden Auslegungsregeln des Gesetzes können gegenüber Gesetzen selbst nicht in Anwendung gebracht werden; […] Hier gelten vielmehr die besonderen Vorschriften der §§ 6 ff. ABGB." }

/-- VfGH B175/57 (1 Entscheidung): Zusammenhang und Geist des Gesetzes entsprechen den Auslegungsgrundsätzen der §§ 6, 7 ABGB. -/
def vfghB175_57 : Rechtssatz :=
  { nummer := "ECLI:AT:VFGH:1958:B175.1958", gericht := .vfgh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 1,
    leitsatz := "Zur Auslegung des § 90 Linzer Bauordnung auch § 85 heranzuziehen und dadurch zum Schluß zu kommen, daß es dem Geist des Gesetzes entspreche, […] entspricht den allgemein anerkannten Auslegungsgrundsätzen (§§ 6, 7 ABGB) und ist daher auch zulässig." }

/-- VwGH 98/06/0240 vom 23. 2. 2001, Stammrechtssatz (6 Entscheidungen: 98/06/0240, 2001/06/0047, 2001/06/0057, 2001/06/0059, 2009/05/0080,
    Ra 2025/12/0085; alle 38 Treffer der Abfrage mit dem Suchwort „öffentlichen Recht“ gelesen): im öffentlichen Recht gelten die im ABGB normierten
    grundlegenden Regeln. Zitiert sind die ersten beiden Sätze; danach verweist der Rechtssatz auf Literatur, die hier nicht übernommen wird. -/
def vwgh98060240 : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2001:1998060240.X01", gericht := .vwgh, normen := ["ABGB §6", "B-VG Art18", "VwRallg"], entscheidungen := 6,
    leitsatz := "Auch im öffentlichen Recht ist bei einer Interpretation nach jenen grundlegenden Regeln des Rechtsverständnisses vorzugehen, die im ABGB für den Bereich der Privatrechtsordnung normiert sind. § 6 ABGB verweist zunächst auf die Bedeutung des Wortlautes in seinem Zusammenhang." }

/-- VwGH Ro 2018/08/0019 u. a. (5 Entscheidungen: Ro 2018/08/0019, Ro 2018/10/0033, Ra 2019/01/0312, Ro 2020/01/0013, Fe 2020/05/0001):
    im öffentlichen Recht gelten die im ABGB normierten grundlegenden Regeln; § 6 ABGB verweist zunächst auf den Wortlaut im Zusammenhang. -/
def vwghGrundlegendeRegeln : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2018:RO2018080019.J01", gericht := .vwgh, normen := ["ABGB §6", "ABGB §7", "VwRallg"], entscheidungen := 5,
    leitsatz := "Auch im öffentlichen Recht ist bei einer Interpretation nach jenen grundlegenden Regeln des Rechtsverständnisses vorzugehen, die im ABGB für den Bereich der Privatrechtsordnung normiert sind. § 6 ABGB verweist zunächst auf die Bedeutung des Wortlautes in seinem Zusammenhang." }

/-- VwGH Ra 2014/08/0056 u. a. (2 Entscheidungen, Untergrenze: Ra 2014/08/0056, Ra 2022/02/0163): im öffentlichen Recht ist nach § 6 ABGB vorzugehen. -/
def vwghParagraph6 : Rechtssatz :=
  { nummer := "ECLI:AT:VWGH:2017:RA2014080056.L02", gericht := .vwgh, normen := ["ABGB §6"], entscheidungen := 2,
    leitsatz := "Nach der ständigen Rechtsprechung des Verwaltungsgerichtshofs ist auch im öffentlichen Recht nach der grundlegenden Auslegungsregel des § 6 ABGB vorzugehen" }

/-- Rechtssätze, die sagen, dass **§ 6 ABGB** auch im öffentlichen Recht gilt (alle VwGH; `vwgh98060240`, `vwghAbgbOeffentlich` und `vwghGrundlegendeRegeln`
    nennen „die im ABGB normierten grundlegenden Regeln“, `vwghParagraph6` nennt § 6). -/
def geltungParagraph6Oeffentlich : List Rechtssatz := [vwgh98060240, vwghGrundlegendeRegeln, vwghParagraph6, vwghAbgbOeffentlich]

/-- Rechtssätze, die sagen, dass **§ 7 ABGB** im öffentlichen Recht gilt: VfGH (1950, 1958, 1972) und der VwGH-Satz zur Analogie im öffentlichen Recht. -/
def geltungParagraph7Oeffentlich : List Rechtssatz := [vfghB54_72, vfghWI3_49, vfghB175_57, vwghAnalogieOeffentlich]

/-- Rechtssätze, die sagen, dass §§ 6, 7 ABGB (Auslegungsregeln) auch im öffentlichen Recht gelten: die beiden Listen zusammen und der VfGH-Satz B174/48
    (gegenüber Gesetzen gelten die §§ 6 ff., nicht die Vertragsauslegung; er sagt nichts über Privatrecht und öffentliches Recht). Belege der Frage in
    `Fragen.Auslegung`. -/
def geltungOeffentlichesRecht : List Rechtssatz := geltungParagraph6Oeffentlich ++ geltungParagraph7Oeffentlich ++ [vfghB174_48]

/-- Rechtssätze zur Regel „im öffentlichen Recht ist eine Lücke im Zweifel beabsichtigt“. -/
def lueckeZweifelOeffentlich : List Rechtssatz :=
  [rs0008912, vwghAnalogieOeffentlich, vwghLueckeOeffentlich, vwghLueckeOeffentlich2, vwghReduktionZweifel]

/-! ## Methoden mit Beleg -/

/-- Eine Auslegungs- oder Lückenmethode. Jeder Konstruktor nennt im Docstring den Beleg; welche Rechtssätze es sind, steht in
    `Methode.beleg`. -/
inductive Methode where
  /-- Wortsinn: § 6 ABGB („eigenthümlichen Bedeutung der Worte“), RS0008896 (40 Entscheidungen): „Die Auslegung beginnt mit der
      Wortinterpretation“; RS0008796 (26): üblicher Wortsinn nur Hinweis. -/
  | wortsinn
  /-- Zusammenhang: § 6 ABGB („in ihrem Zusammenhange“), RS0008787 (14): „(logische Auslegung)“. -/
  | zusammenhang
  /-- Absicht des Gesetzgebers: § 6 ABGB („klaren Absicht des Gesetzgebers“), RS0008836 (42). -/
  | absichtGesetzgeber
  /-- Historische Auslegung an Hand der Gesetzesmaterialien: RS0008776 (28), RS0008800 (21). -/
  | historisch
  /-- Zweck der Regelung (objektiv-teleologisch): RS0008836 (42), RS0109735 (24). -/
  | zweck
  /-- Verfassungskonforme Auslegung: RS0008793 (21): „Gesetze sind im Zweifel verfassungskonform auszulegen.“ -/
  | verfassungskonform
  /-- Richtlinienkonforme Interpretation: RS0114158 (32), nur als Grenze genannt („darf den normativen Gehalt der nationalen Regelung
      nicht grundlegend neu bestimmen“). -/
  | richtlinienkonform
  /-- Berichtigung eines Redaktionsversehens: RS0009100 (13), RS0008763 (8); nur zulässig, wenn der wahre Wille des Gesetzgebers mit
      Sicherheit nachweisbar ist (RS0009100). -/
  | berichtigung
  /-- Gesetzesanalogie: § 7 ABGB („ähnliche, in den Gesetzen bestimmt entschiedene Fälle“), RS0008826 (26), RS0008845 (16). -/
  | gesetzesanalogie
  /-- Rechtsanalogie: RS0008845 (16) nennt sie nur beim Namen; ihr Inhalt steht im Lesestand nicht und ist Parameter. -/
  | rechtsanalogie
  /-- Natürliche Rechtsgrundsätze: § 7 Satz 2 ABGB, RS0008845 (16). -/
  | natuerlicheRechtsgrundsaetze
  /-- Teleologische Reduktion: RS0008979 (55), RS0106113 (42), VwGH (3 Entscheidungen, Untergrenze). -/
  | teleologischeReduktion
  /-- Umkehrschluss: RS0008870 (39): „Vom Gesetzgeber beabsichtigte Lücken rechtfertigen einen Umkehrschluss“. -/
  | umkehrschluss
  /-- Größenschluss: nur im Strafrecht genannt, RS0088691 (1), RS0107583 (1), VwGH (1); je eine Entscheidung. -/
  | groessenschluss
  deriving DecidableEq, Repr

/-- Alle Methoden. -/
def Methode.alle : List Methode :=
  [.wortsinn, .zusammenhang, .absichtGesetzgeber, .historisch, .zweck, .verfassungskonform, .richtlinienkonform, .berichtigung,
   .gesetzesanalogie, .rechtsanalogie, .natuerlicheRechtsgrundsaetze, .teleologischeReduktion, .umkehrschluss, .groessenschluss]

/-- Die Rechtssätze, die die Methode belegen (Docstring von `Methode`). Der Gesetzestext ist hier nicht mitgezählt (`Methode.imGesetz`). -/
def Methode.beleg : Methode → List Rechtssatz
  | .wortsinn => [rs0008896, rs0008796, vwghWortsinnZweck]
  | .zusammenhang => [rs0008787, vwghWortsinnZweck]
  | .absichtGesetzgeber => [rs0008836, vwghWortsinnZweck]
  | .historisch => [rs0008776, rs0008800]
  | .zweck => [rs0008836, rs0109735, vwghWortsinnZweck]
  | .verfassungskonform => [rs0008793, vwghWortlautgrenze]
  | .richtlinienkonform => [rs0114158]
  | .berichtigung => [rs0009100, rs0008763]
  | .gesetzesanalogie => [rs0008826, rs0008845]
  | .rechtsanalogie => [rs0008845]
  | .natuerlicheRechtsgrundsaetze => [rs0008845]
  | .teleologischeReduktion => [rs0008979, rs0106113, vwghTeleologischeReduktion]
  | .umkehrschluss => [rs0008870]
  | .groessenschluss => [rs0088691, rs0107583, vwghNullumCrimen]

/-- Die Methode nennt der Gesetzestext selbst: § 6 ABGB (Worte, Zusammenhang, Absicht des Gesetzgebers) und § 7 ABGB (ähnliche Fälle,
    natürliche Rechtsgrundsätze). -/
def Methode.imGesetz : Methode → Bool
  | .wortsinn | .zusammenhang | .absichtGesetzgeber | .gesetzesanalogie | .natuerlicheRechtsgrundsaetze => true
  | _ => false

/-- Die Methode ist belegt: durch den Gesetzestext oder durch einen Rechtssatz mit mindestens `schwelle` Entscheidungen. „Belegt“ heißt
    nur, dass ein Rechtssatz (oder das Gesetz) die Methode nennt, nicht dass er ihren Inhalt beschreibt: Bei `Methode.rechtsanalogie` und
    `Methode.natuerlicheRechtsgrundsaetze` nennt RS0008845 sie nur beim Namen. -/
def Methode.gefestigtBelegt (schwelle : Nat) (m : Methode) : Bool := m.imGesetz || belegt schwelle m.beleg

/-- **Satz (kein Konstruktor ohne Beleg):** Jede Methode hat mindestens einen Rechtssatz als Beleg. Ausgewiesen: Folgt aus der Liste
    `Methode.beleg`. -/
theorem jede_methode_belegt : ∀ m : Methode, m.beleg ≠ [] := by
  intro m; cases m <;> simp [Methode.beleg]

/-- **Satz (Monotonie):** Was bei einer höheren Schwelle gefestigt belegt ist, ist es bei einer niedrigeren auch. -/
theorem gefestigtBelegt_antitone (s t : Nat) (h : s ≤ t) (m : Methode) (hm : m.gefestigtBelegt t = true) :
    m.gefestigtBelegt s = true := by
  simp only [Methode.gefestigtBelegt, Bool.or_eq_true] at hm ⊢
  rcases hm with hm | hm
  · exact Or.inl hm
  · exact Or.inr (AustrianLawLean.Grundlagen.Rechtssatz.belegt_antitone s t h _ hm)

/-- **Satz (Grenze beidseitig):** Der Wortsinn ist mit 40 Entscheidungen belegt (RS0008896), mit 41 nicht mehr durch einen Rechtssatz;
    dass er im Gesetz steht, belegt ihn davon unabhängig (`Methode.imGesetz`). -/
theorem wortsinn_schwelle : belegt 40 Methode.wortsinn.beleg = true ∧ belegt 41 Methode.wortsinn.beleg = false := by decide

/-- **Satz (nur Einzelentscheidungen):** Der Größenschluss ist durch je einen Rechtssatz mit einer Entscheidung belegt; mit der Schwelle 2
    ist er nicht gefestigt belegt, die Teleologische Reduktion schon. -/
theorem groessenschluss_nur_einzelentscheidungen :
    Methode.groessenschluss.gefestigtBelegt 1 = true ∧ Methode.groessenschluss.gefestigtBelegt 2 = false ∧
    Methode.teleologischeReduktion.gefestigtBelegt 2 = true := by decide

/-! ## Die Stufenfolge des § 7 ABGB -/

/-- Die drei Stufen des § 7 ABGB: (1) „aus den Worten“ oder „aus dem natürlichen Sinne eines Gesetzes“; (2) „ähnliche, in den Gesetzen
    bestimmt entschiedene Fälle“ und „die Gründe anderer damit verwandten Gesetze“; (3) „natürlichen Rechtsgrundsätzen“. -/
inductive Stufe7 where
  /-- § 7 Satz 1: Worte oder natürlicher Sinn. -/
  | worteUndSinn
  /-- § 7 Satz 1: ähnliche Fälle und Gründe verwandter Gesetze. -/
  | aehnlicheFaelle
  /-- § 7 Satz 2: natürliche Rechtsgrundsätze. -/
  | rechtsgrundsaetze
  deriving DecidableEq, Repr

/-- Ausgang der Stufenfolge: Eine Stufe hat entschieden (mit ihrem Ergebnis), oder keine (`offen`). `offen` heißt „das Modell weiß es nicht“,
    nicht „der Fall ist erledigt“. -/
inductive Ausgang (β : Type) where
  /-- Die Stufe hat entschieden. -/
  | entschieden (stufe : Stufe7) (ergebnis : β)
  /-- Keine der drei Stufen liefert ein Ergebnis. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 ABGB: Zuerst die Worte und der natürliche Sinn; nur wenn sie den Fall nicht entscheiden, die ähnlichen Fälle und Gründe verwandter
    Gesetze; nur wenn auch sie nichts ergeben („Bleibt der Rechtsfall noch zweifelhaft“), die natürlichen Rechtsgrundsätze. `none` einer
    Stufe heißt: entscheidet nicht. -/
def stufenfolge {β : Type} (worte aehnlich grundsaetze : Option β) : Ausgang β :=
  match worte with
  | some e => .entschieden .worteUndSinn e
  | none =>
    match aehnlich with
    | some e => .entschieden .aehnlicheFaelle e
    | none =>
      match grundsaetze with
      | some e => .entschieden .rechtsgrundsaetze e
      | none => .offen

/-- **Satz (Vorrang der ersten Stufe; ausgewiesen: entfaltet `stufenfolge`):** Entscheidet die erste Stufe, ist der Ausgang unabhängig von den anderen. -/
theorem stufe1_geht_vor {β : Type} (e : β) (a g : Option β) : stufenfolge (some e) a g = .entschieden .worteUndSinn e := rfl

/-- **Satz (zweite Stufe nur nach der ersten; ausgewiesen: entfaltet `stufenfolge`):** Die ähnlichen Fälle entscheiden nur, wenn die Worte nichts entscheiden. -/
theorem stufe2_nur_nach_stufe1 {β : Type} (e : β) (g : Option β) :
    stufenfolge none (some e) g = .entschieden .aehnlicheFaelle e := rfl

/-- **Satz (offen genau dann, wenn keine Stufe entscheidet; ausgewiesen: entfaltet `stufenfolge`).** -/
theorem offen_gdw {β : Type} (w a g : Option β) : stufenfolge w a g = .offen ↔ (w = none ∧ a = none ∧ g = none) := by
  cases w <;> cases a <;> cases g <;> simp [stufenfolge]

/-- **Satz (jedes Ergebnis hat einen Beleg; ausgewiesen: entfaltet `stufenfolge`):** Was entschieden wird, ist das Ergebnis einer der drei Stufen. -/
theorem stufenfolge_hat_beleg {β : Type} (w a g : Option β) (s : Stufe7) (e : β) (h : stufenfolge w a g = .entschieden s e) :
    w = some e ∨ a = some e ∨ g = some e := by
  cases w <;> cases a <;> cases g <;> simp_all [stufenfolge]

/-- Nicht-Leerheit: Jede Stufe und „offen“ kommt als Ausgang vor. -/
theorem stufenfolge_beispiele :
    stufenfolge (some 1) (some 2) (some 3) = Ausgang.entschieden .worteUndSinn 1 ∧
    stufenfolge none (some 2) (some 3) = Ausgang.entschieden .aehnlicheFaelle 2 ∧
    stufenfolge none none (some 3) = Ausgang.entschieden .rechtsgrundsaetze 3 ∧
    stufenfolge (β := Nat) none none none = Ausgang.offen := by decide

/-! ## Lesarten als Mengen erfasster Fälle -/

/-- Eine Lesart einer Bestimmung: die Menge der Fälle, die sie erfasst (als Bool-Prädikat). -/
structure Lesart (α : Type) where
  /-- Der Fall wird von der Lesart erfasst. -/
  erfasst : α → Bool

/-- „`a` ist enger als `b`“: Jeder Fall, den `a` erfasst, erfasst auch `b` (Inklusion; nicht strikt). -/
def Lesart.enger {α : Type} (a b : Lesart α) : Prop := ∀ x, a.erfasst x = true → b.erfasst x = true

/-- „`a` ist echt enger als `b`“: enger, aber nicht umgekehrt (strikte Variante). -/
def Lesart.echtEnger {α : Type} (a b : Lesart α) : Prop := a.enger b ∧ ¬ b.enger a

/-- Für endlich viele Fälle (Fin n) ist „enger“ entscheidbar. -/
instance {n : Nat} (a b : Lesart (Fin n)) : Decidable (a.enger b) := by unfold Lesart.enger; infer_instance

/-- Für endlich viele Fälle ist „echt enger“ entscheidbar. -/
instance {n : Nat} (a b : Lesart (Fin n)) : Decidable (a.echtEnger b) := by unfold Lesart.echtEnger; infer_instance

/-- **Satz (reflexiv):** Jede Lesart ist enger als sie selbst. -/
theorem enger_refl {α : Type} (a : Lesart α) : a.enger a := fun _ h => h

/-- **Satz (transitiv):** Enger als etwas Engeres ist enger. -/
theorem enger_trans {α : Type} {a b c : Lesart α} (h1 : a.enger b) (h2 : b.enger c) : a.enger c :=
  fun x hx => h2 x (h1 x hx)

/-- **Satz (antisymmetrisch):** Sind zwei Lesarten wechselseitig enger, sind sie gleich. Das gilt, weil eine Lesart nur durch ihre Menge
    bestimmt ist (Funktionsextensionalität); es ist ein Satz über das Modell. -/
theorem enger_antisymm {α : Type} {a b : Lesart α} (h1 : a.enger b) (h2 : b.enger a) : a = b := by
  cases a with | mk fa => cases b with | mk fb =>
  have : fa = fb := by
    funext x
    cases hx : fa x <;> cases hy : fb x
    · rfl
    · have := h2 x (by simpa using hy); simp_all
    · have := h1 x (by simpa using hx); simp_all
    · rfl
  rw [this]

/-- **Satz (strikte Halbordnung):** „Echt enger“ ist irreflexiv und transitiv, also eine strikte Halbordnung im Sinn von
    `Stufenbau.Halbordnung`. -/
theorem echtEnger_halbordnung {α : Type} : Halbordnung (fun a b : Lesart α => a.echtEnger b) where
  irrefl := fun a h => h.2 (enger_refl a)
  trans := fun _ _ _ h1 h2 =>
    ⟨enger_trans h1.1 h2.1, fun h3 => h1.2 (enger_trans h2.1 h3)⟩

/-- Der Rahmen einer Bestimmung: der übliche Wortsinn (RS0008796: „ein Hinweis, aber nicht mehr“) und der äußerste mögliche Wortsinn (RS0016495:
    Grenze zwischen Auslegung und Rechtsfortbildung). Der übliche liegt im äußersten. -/
structure Rahmen (α : Type) where
  /-- Üblicher normaler Wortsinn. -/
  ueblich : Lesart α
  /-- Äußerster möglicher Wortsinn. -/
  aeusserst : Lesart α
  /-- Der übliche Wortsinn liegt im äußersten. -/
  ueblich_enger : ueblich.enger aeusserst

/-- Die Lesart bleibt im äußersten möglichen Wortsinn: Das ist Auslegung (RS0016495); was darüber hinausgeht, ist Rechtsfortbildung. -/
def imWortsinn {α : Type} (r : Rahmen α) (l : Lesart α) : Prop := l.enger r.aeusserst

/-- Für endlich viele Fälle ist `imWortsinn` entscheidbar. -/
instance {n : Nat} (r : Rahmen (Fin n)) (l : Lesart (Fin n)) : Decidable (imWortsinn r l) := by
  unfold imWortsinn; infer_instance

/-! ## Lücke, Analogie und Umkehrschluss -/

/-- Der Bereich des Rechts: für die Vermutung bei zweifelhafter Lücke (RS0008912). -/
inductive Bereich where
  /-- Privatrecht. -/
  | privatrecht
  /-- Öffentliches Recht (Verwaltungsrecht): RS0008912, VwGH: Lücke im Zweifel beabsichtigt. -/
  | oeffentlichesRecht
  deriving DecidableEq, Repr

/-- Die Lage eines Falles gegenüber einer Bestimmung. `planwidrig x`: `some true` ist erwiesen planwidrige Unvollständigkeit
    (RS0098756, RS0008866), `some false` ist erwiesen beabsichtigt (RS0008870), `none` ist zweifelhaft. `vergleichbar x`: Der Fall stimmt in den
    maßgeblichen Voraussetzungen des Tatbestands mit dem geregelten überein (RS0008826). Alles Parameter. -/
structure Lage (α : Type) where
  /-- Üblicher und äußerster Wortsinn. -/
  rahmen : Rahmen α
  /-- Privatrecht oder öffentliches Recht. -/
  bereich : Bereich
  /-- Planwidrig, beabsichtigt oder zweifelhaft. -/
  planwidrig : α → Option Bool
  /-- Mit dem geregelten Fall vergleichbar. -/
  vergleichbar : α → Bool

/-- Was mit dem Fall geschieht. -/
inductive Behandlung where
  /-- Der Fall liegt im äußersten möglichen Wortsinn: eine Frage der Auslegung, nicht der Lücke (RS0016495). -/
  | imWortsinn
  /-- Gesetzesanalogie geboten: erwiesene planwidrige Lücke und Vergleichbarkeit (RS0008845, RS0008826, RS0008870). -/
  | analogie
  /-- Beabsichtigte Lücke: Umkehrschluss (RS0008870); im öffentlichen Recht auch im Zweifel (RS0008912, VwGH). -/
  | beabsichtigteLuecke
  /-- Das Modell entscheidet nicht (§ 7 Satz 2: natürliche Rechtsgrundsätze, oder Zweifel im Privatrecht). -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 ABGB, RS0008866, RS0008870, RS0008912: Außerhalb des äußersten Wortsinns gibt es nur dann eine Lücke, wenn sie als planwidrig
    erwiesen ist; ist sie als beabsichtigt erwiesen, gilt der Umkehrschluss; bei Zweifel im öffentlichen Recht gilt sie als beabsichtigt,
    im Privatrecht bleibt der Fall offen; ist die Lücke erwiesen, aber nichts vergleichbar, bleibt er offen. -/
def Lage.behandlung {α : Type} (l : Lage α) (x : α) : Behandlung :=
  if l.rahmen.aeusserst.erfasst x = true then .imWortsinn
  else
    match l.planwidrig x with
    | some false => .beabsichtigteLuecke
    | some true => if l.vergleichbar x = true then .analogie else .offen
    | none =>
      match l.bereich with
      | .oeffentlichesRecht => .beabsichtigteLuecke
      | .privatrecht => .offen

/-- Die um die Analogie erweiterte Lesart `w`: zusätzlich die Fälle, für die Gesetzesanalogie geboten ist. -/
def Lage.mitAnalogie {α : Type} (l : Lage α) (w : Lesart α) : Lesart α :=
  ⟨fun x => w.erfasst x || decide (l.behandlung x = .analogie)⟩

/-- **Satz (Kennzeichnung der Analogie; ausgewiesen: entfaltet `Lage.behandlung`):** Analogie ist geboten genau dann, wenn der Fall außerhalb des äußersten Wortsinns liegt, die
    Planwidrigkeit erwiesen ist und der Fall vergleichbar ist. -/
theorem behandlung_analogie_iff {α : Type} (l : Lage α) (x : α) :
    l.behandlung x = .analogie ↔
      (l.rahmen.aeusserst.erfasst x = false ∧ l.planwidrig x = some true ∧ l.vergleichbar x = true) := by
  unfold Lage.behandlung
  cases h1 : l.rahmen.aeusserst.erfasst x
  · cases h2 : l.planwidrig x with
    | none => cases hb : l.bereich <;> simp
    | some b => cases b <;> cases h3 : l.vergleichbar x <;> simp
  · simp

/-- **Satz (Analogie erweitert):** Die analog erweiterte Lesart ist weiter als die Ausgangslesart. -/
theorem enger_analogie {α : Type} (l : Lage α) (w : Lesart α) : w.enger (l.mitAnalogie w) := by
  intro x hx
  simp [Lage.mitAnalogie, hx]

/-- **Satz (nur außerhalb des Wortsinns):** Jeder Fall, den die Analogie neu erfasst, liegt außerhalb des äußersten möglichen Wortsinns, ist
    erwiesen planwidrig unvollständig geregelt und vergleichbar. -/
theorem analogie_nur_ausserhalb_wortsinn {α : Type} (l : Lage α) (w : Lesart α) (x : α)
    (h : (l.mitAnalogie w).erfasst x = true) (hw : w.erfasst x = false) :
    l.rahmen.aeusserst.erfasst x = false ∧ l.planwidrig x = some true ∧ l.vergleichbar x = true := by
  apply (behandlung_analogie_iff l x).1
  simpa [Lage.mitAnalogie, hw] using h

/-- **Satz (ohne erwiesene Lücke keine Analogie):** Ist nirgends eine Planwidrigkeit erwiesen, ändert die Analogie die Lesart nicht. -/
theorem ohne_erwiesene_luecke_keine_analogie {α : Type} (l : Lage α) (w : Lesart α) (h : ∀ x, l.planwidrig x ≠ some true) :
    l.mitAnalogie w = w := by
  cases w with | mk f =>
  simp only [Lage.mitAnalogie]
  congr 1
  funext x
  have : l.behandlung x ≠ .analogie := fun h2 => h x ((behandlung_analogie_iff l x).1 h2).2.1
  simp [this]

/-- **Satz (Umkehrschluss bei beabsichtigter Lücke; ausgewiesen: entfaltet `Lage.behandlung`):** Ist die Lücke erwiesen beabsichtigt und der Fall außerhalb des Wortsinns, bleibt er
    von der Ausgangslesart unerfasst und wird auch von der Analogie nicht erfasst (RS0008870). -/
theorem beabsichtigte_luecke_bleibt {α : Type} (l : Lage α) (w : Lesart α) (x : α) (ha : l.rahmen.aeusserst.erfasst x = false)
    (hp : l.planwidrig x = some false) (hw : w.erfasst x = false) :
    l.behandlung x = .beabsichtigteLuecke ∧ (l.mitAnalogie w).erfasst x = false := by
  have h1 : l.behandlung x = .beabsichtigteLuecke := by simp [Lage.behandlung, ha, hp]
  refine ⟨h1, ?_⟩
  simp [Lage.mitAnalogie, hw, h1]

/-- **Satz (öffentliches Recht: Zweifel geht gegen die Analogie; ausgewiesen: entfaltet `Lage.behandlung`, dessen Zweig die Rechtssätze zur Regel machen):** Ist im öffentlichen Recht die Planwidrigkeit zweifelhaft und der Fall
    außerhalb des Wortsinns, ist die Lücke im Modell beabsichtigt, nie Analogie (RS0008912, VwGH Ro 2026/12/0001). -/
theorem oeffentlich_zweifel_keine_analogie {α : Type} (l : Lage α) (x : α) (hb : l.bereich = .oeffentlichesRecht)
    (hp : l.planwidrig x = none) (ha : l.rahmen.aeusserst.erfasst x = false) : l.behandlung x = .beabsichtigteLuecke := by
  simp [Lage.behandlung, ha, hp, hb]

/-- **Satz (Privatrecht: Zweifel bleibt offen; ausgewiesen: entfaltet `Lage.behandlung`):** Im Privatrecht sagt RS0008912 nur „anders als im Privatrecht“; das Modell bleibt bei
    zweifelhafter Lücke offen und erfindet keine Vermutung. -/
theorem privat_zweifel_offen {α : Type} (l : Lage α) (x : α) (hb : l.bereich = .privatrecht)
    (hp : l.planwidrig x = none) (ha : l.rahmen.aeusserst.erfasst x = false) : l.behandlung x = .offen := by
  simp [Lage.behandlung, ha, hp, hb]

/-- **Satz (Analogie ist Rechtsfortbildung, keine Auslegung):** Sobald ein Fall per Analogie erfasst wird, liegt die Lesart nicht mehr im
    äußersten möglichen Wortsinn (RS0016495). -/
theorem analogie_ueberschreitet_wortsinn {α : Type} (l : Lage α) (w : Lesart α) (x : α) (h : l.behandlung x = .analogie) :
    ¬ imWortsinn l.rahmen (l.mitAnalogie w) := by
  intro him
  have hx : (l.mitAnalogie w).erfasst x = true := by simp [Lage.mitAnalogie, h]
  have := him x hx
  have h2 := ((behandlung_analogie_iff l x).1 h).1
  simp_all

/-! ## Teleologische Reduktion -/

/-- Die Voraussetzungen der teleologischen Reduktion nach RS0008979 (55 Entscheidungen), RS0106113 (42) und VwGH (3): eine umschreibbare
    Fallgruppe, der Nachweis, dass sie vom Zweck nicht getroffen wird, und dass ihre Gleichbehandlung „sachlich ungerechtfertigt und
    willkürlich wäre“. Alles Parameter. -/
structure Reduktion (α : Type) where
  /-- Die umschreibbare Fallgruppe. -/
  gruppe : α → Bool
  /-- Nachweis, dass die Fallgruppe von den Grundwertungen oder Zwecken des Gesetzes nicht getroffen wird. -/
  zweckNachweis : Bool
  /-- Gleichbehandlung mit den eigentlich gemeinten Fallgruppen wäre sachlich ungerechtfertigt und willkürlich. -/
  willkuerlich : Bool

/-- Beide Nachweise liegen vor. -/
def Reduktion.nachgewiesen {α : Type} (v : Reduktion α) : Bool := v.zweckNachweis && v.willkuerlich

/-- Die reduzierte Lesart: Mit Nachweis fällt die Fallgruppe aus der Lesart `w`, ohne Nachweis bleibt `w`. -/
def Reduktion.lesart {α : Type} (v : Reduktion α) (w : Lesart α) : Lesart α :=
  if v.nachgewiesen = true then ⟨fun x => w.erfasst x && !v.gruppe x⟩ else w

/-- Die Reduktion ist zulässig: Nachweis liegt vor und die Vorschrift wird nicht zur Gänze ihres Inhalts entkleidet (RS0008979). -/
def Reduktion.zulaessig {α : Type} (v : Reduktion α) (w : Lesart α) : Prop :=
  v.nachgewiesen = true ∧ ∃ x, w.erfasst x = true ∧ v.gruppe x = false

/-- Ausgewiesen: Mit Nachweis erfasst die reduzierte Lesart genau die Fälle der Ausgangslesart außerhalb der Gruppe. -/
theorem lesart_erfasst {α : Type} (v : Reduktion α) (w : Lesart α) (h : v.nachgewiesen = true) (y : α) :
    (v.lesart w).erfasst y = (w.erfasst y && !v.gruppe y) := by
  simp [Reduktion.lesart, h]

/-- **Satz (Reduktion verengt):** Die reduzierte Lesart ist enger als die Ausgangslesart. -/
theorem reduktion_enger {α : Type} (v : Reduktion α) (w : Lesart α) : (v.lesart w).enger w := by
  cases h : v.nachgewiesen
  · intro x hx
    have : v.lesart w = w := by simp [Reduktion.lesart, h]
    rw [this] at hx; exact hx
  · intro x hx
    rw [lesart_erfasst v w h x] at hx
    simp at hx
    exact hx.1

/-- **Satz (ohne Nachweis keine Reduktion; ausgewiesen: entfaltet `Reduktion.lesart`):** Fehlt einer der beiden Nachweise, bleibt die Lesart. -/
theorem reduktion_ohne_nachweis {α : Type} (v : Reduktion α) (w : Lesart α) (h : v.nachgewiesen = false) : v.lesart w = w := by
  simp [Reduktion.lesart, h]

/-- **Satz (wirksam genau dann, wenn ein Fall der Gruppe erfasst war):** Mit Nachweis ist die reduzierte Lesart echt enger genau dann, wenn
    die Ausgangslesart mindestens einen Fall der Gruppe erfasste. -/
theorem reduktion_echt_enger_gdw {α : Type} (v : Reduktion α) (w : Lesart α) (h : v.nachgewiesen = true) :
    (v.lesart w).echtEnger w ↔ ∃ x, w.erfasst x = true ∧ v.gruppe x = true := by
  constructor
  · rintro ⟨_, hn⟩
    apply Classical.byContradiction
    intro hne
    apply hn
    intro x hx
    rw [lesart_erfasst v w h x]
    cases hg : v.gruppe x
    · simp [hx]
    · exact absurd ⟨x, hx, hg⟩ hne
  · rintro ⟨x, hx, hg⟩
    refine ⟨reduktion_enger v w, fun hle => ?_⟩
    have := hle x hx
    rw [lesart_erfasst v w h x] at this
    simp [hg] at this

/-- **Satz (zulässige Reduktion lässt Inhalt):** Eine zulässige Reduktion erfasst mindestens einen Fall. -/
theorem zulaessig_laesst_inhalt {α : Type} (v : Reduktion α) (w : Lesart α) (h : v.zulaessig w) :
    ∃ x, (v.lesart w).erfasst x = true := by
  obtain ⟨hn, x, hx, hg⟩ := h
  exact ⟨x, by rw [lesart_erfasst v w hn x]; simp [hx, hg]⟩

/-- **Satz (Reduktion bleibt im Wortsinn):** Ist die Ausgangslesart im äußersten Wortsinn, ist es auch die reduzierte. -/
theorem reduktion_im_wortsinn {α : Type} (r : Rahmen α) (v : Reduktion α) (w : Lesart α) (h : imWortsinn r w) :
    imWortsinn r (v.lesart w) := enger_trans (reduktion_enger v w) h

/-- **Satz (Kette):** Jede reduzierte Lesart ist enger als jede analog erweiterte Lesart derselben Ausgangslesart. -/
theorem reduktion_analogie_kette {α : Type} (v : Reduktion α) (l : Lage α) (w : Lesart α) :
    (v.lesart w).enger (l.mitAnalogie w) :=
  enger_trans (reduktion_enger v w) (enger_analogie l w)

/-! ## Argumente und Rangfolge der Methoden -/

/-- Ein Argument: Es spricht für die Lesart `fuer` (Typ L) mit einer Methode und einer Stütze (`Auslegungsquellen.Stuetze`). -/
structure Argument (L : Type) where
  /-- Die Methode. -/
  methode : Methode
  /-- Worauf das Argument sich stützt. -/
  stuetze : Stuetze
  /-- Die Lesart, für die es spricht. -/
  fuer : L

/-- Wie tragfähig die Stütze des Arguments ist: Ein Argument, das nur auf einer Auslegungsquelle ohne Rang beruht (etwa
    Materialien), ist als solches auszuweisen (`Grundlagen.Auslegungsquellen.Gruendung`). -/
def Argument.gruendung {L : Type} (a : Argument L) : Gruendung :=
  ({ bezeichnung := "Argument", stuetzen := [a.stuetze] } : Annahme).gruendung

/-- Ausgewiesen: Ein Argument aus den Materialien beruht nur auf einer Auslegungsquelle. -/
theorem materialienargument_nur_auslegung {L : Type} (a : Argument L) (h : a.stuetze = .auslegung .materialien) :
    a.gruendung = .nurAuslegung := by
  simp [Argument.gruendung, Annahme.gruendung, Stuetze.istAuslegung, h]

/-- Der kleinste Rang unter den Argumenten (kleiner = gewichtiger); `none` bei keinem Argument. -/
def bestRang {L : Type} (rang : Methode → Nat) : List (Argument L) → Option Nat
  | [] => none
  | a :: as => some (as.foldl (fun m b => min m (rang b.methode)) (rang a.methode))

/-- Die Entscheidung nach einer Rangfolge `rang` (Parameter; RS0008877: es gibt keine allgemeine): Es zählen die Argumente des besten
    Rangs. Sprechen sie alle für dieselbe Lesart, ist es diese; sprechen sie für verschiedene, bleibt es `none` (offen). -/
def entscheide {L : Type} [DecidableEq L] (rang : Methode → Nat) (args : List (Argument L)) : Option L :=
  match bestRang rang args with
  | none => none
  | some m =>
    match args.filter (fun a => rang a.methode == m) with
    | [] => none
    | t :: ts => if ts.all (fun b => b.fuer == t.fuer) then some t.fuer else none

/-- **Satz (Ergebnis hat Argument):** Jedes Ergebnis von `entscheide` wird von einem Argument getragen. -/
theorem entscheide_hat_argument {L : Type} [DecidableEq L] (rang : Methode → Nat) (args : List (Argument L)) (x : L)
    (h : entscheide rang args = some x) : ∃ a ∈ args, a.fuer = x := by
  unfold entscheide at h
  cases hb : bestRang rang args with
  | none => simp [hb] at h
  | some m =>
    simp only [hb] at h
    cases hf : args.filter (fun a => rang a.methode == m) with
    | nil => simp [hf] at h
    | cons t ts =>
      simp only [hf] at h
      split at h
      · have ht : t ∈ args.filter (fun a => rang a.methode == m) := by rw [hf]; exact List.mem_cons_self
        exact ⟨t, (List.mem_filter.1 ht).1, by simpa using h⟩
      · simp at h

/-- **Satz (einigen sich die Argumente, ist die Rangfolge gleichgültig):** Sprechen alle Argumente für dieselbe Lesart `x`, liefert jede
    Rangfolge höchstens `x`, nie das Gegenteil. -/
theorem einig_nie_gegenteil {L : Type} [DecidableEq L] (rang : Methode → Nat) (args : List (Argument L)) (x : L)
    (h : ∀ a ∈ args, a.fuer = x) (y : L) (hy : entscheide rang args = some y) : y = x := by
  obtain ⟨a, ha, hfa⟩ := entscheide_hat_argument rang args y hy
  rw [← hfa]; exact h a ha

/-- Die Methoden der Wortlautgruppe: Wortsinn und Zusammenhang (VwGH: „Vorrang der Wortinterpretation in Verbindung mit der
    grammatikalischen und der systematischen Auslegung“, ECLI:AT:VWGH:2025:RA2023040058.L03). -/
def Methode.wortlautgruppe : Methode → Bool
  | .wortsinn | .zusammenhang => true
  | _ => false

/-- Die zulässigen Argumente: Ist der Wortlaut eindeutig (Parameter), zählen nur Argumente der Wortlautgruppe, denn „besteht für eine
    weitergehende Interpretation nach anderen Methoden grundsätzlich kein Raum mehr“ (VwGH, ECLI:AT:VWGH:2022:RO2018080001.J03, 1 Entscheidung;
    ebenso ECLI:AT:VWGH:2025:RA2024010068.L01, 2). Ist er nicht eindeutig, zählen alle. **Modellentscheidung:** Die Rechtssätze sind solche des VwGH
    zu Verwaltungsgesetzen und sagen „grundsätzlich“; das Modell macht daraus eine Regel ohne Ausnahme für jeden Bereich. Die Wortlautgruppe
    (Wortsinn und Zusammenhang) folgt dem VwGH-Satz zum Vorrang der Wortinterpretation „in Verbindung mit der grammatikalischen und der
    systematischen Auslegung“. -/
def zulaessige {L : Type} (eindeutig : Bool) (args : List (Argument L)) : List (Argument L) :=
  if eindeutig then args.filter (fun a => a.methode.wortlautgruppe) else args

/-- **Satz (eindeutiger Wortlaut blendet andere Methoden aus):** Ein Argument außerhalb der Wortlautgruppe fällt bei eindeutigem Wortlaut
    weg. -/
theorem eindeutig_blendet_zweck_aus {L : Type} (a : Argument L) (as : List (Argument L)) (h : a.methode.wortlautgruppe = false) :
    zulaessige true (a :: as) = zulaessige true as := by
  simp [zulaessige, List.filter, h]

/-- Beispielrangfolge, kein Befund: Der Wortsinn geht vor (Rang 0), alles andere nach (Rang 1). -/
def rangWortsinn : Methode → Nat
  | .wortsinn => 0
  | _ => 1

/-- Beispielrangfolge, kein Befund: Wortsinn und Zusammenhang gleichrangig vorn (Rang 0), alles andere nach (Rang 1), nach dem Muster des
    VwGH (`vwghWortlautVorrang`). -/
def rangVwgh : Methode → Nat
  | .wortsinn | .zusammenhang => 0
  | _ => 1

/-- Beispielrangfolge, kein Befund: Der Zweck geht vor (Rang 0), alles andere nach (Rang 1), nach dem Muster von RS0109735 (objektiv-teleologisch
    vor subjektiv-historisch, aber nur unter dort genannten Bedingungen). -/
def rangZweck : Methode → Nat
  | .zweck => 0
  | _ => 1

/-- Zwei widerstreitende Argumente über zwei Lesarten (`Bool`): der Wortsinn für `false`, der Zweck für `true`. -/
def streitBeispiel : List (Argument Bool) :=
  [⟨.wortsinn, .wortlaut, false⟩, ⟨.zweck, .wortlaut, true⟩]

/-- **Satz (die Rangfolge ändert die Antwort):** Bei widerstreitenden Argumenten entscheiden zwei Rangfolgen verschieden: Mit
    Wortsinn-Vorrang gewinnt die Lesart des Wortsinns, mit Zweck-Vorrang die des Zwecks, bei Gleichrang beider offen. Welche Rangfolge
    gilt, sagt das Modell nicht. -/
theorem rangfolgen_aendern_antwort :
    entscheide rangWortsinn streitBeispiel = some false ∧ entscheide rangZweck streitBeispiel = some true ∧
    entscheide (fun _ => 0) streitBeispiel = none := by decide

/-- Nicht-Leerheit von `einig_nie_gegenteil` und `entscheide_hat_argument`: Sind alle Argumente einig, liefern verschiedene Rangfolgen
    dasselbe. -/
example : entscheide rangWortsinn [(⟨.wortsinn, .wortlaut, true⟩ : Argument Bool), ⟨.zweck, .rechtsprechung, true⟩] = some true ∧
    entscheide rangZweck [(⟨.wortsinn, .wortlaut, true⟩ : Argument Bool), ⟨.zweck, .rechtsprechung, true⟩] = some true := by decide

/-- Nicht-Leerheit von `eindeutig_blendet_zweck_aus`: Bei eindeutigem Wortlaut verschwindet das Zweckargument, sonst bleibt es. -/
example : (zulaessige true streitBeispiel).length = 1 ∧ (zulaessige false streitBeispiel).length = 2 := by decide

/-- Beispiel für `eindeutig_blendet_zweck_aus`: Mit eindeutigem Wortlaut entscheidet der Wortsinn, auch wenn der Zweck vorgeht. -/
example : entscheide rangZweck (zulaessige true streitBeispiel) = some false := by decide

/-! ## Beispiele (Nicht-Leerheit der Annahmen) -/

/-- Beispielrahmen über sieben Fälle: üblicher Wortsinn die Fälle 0 und 1, äußerster 0 bis 2. -/
def rahmenBsp : Rahmen (Fin 7) where
  ueblich := ⟨fun x => decide (x.val < 2)⟩
  aeusserst := ⟨fun x => decide (x.val < 3)⟩
  ueblich_enger := by decide

/-- Beispiellage: Fall 3 erwiesen planwidrig und vergleichbar, Fall 4 erwiesen beabsichtigt, Fall 5 erwiesen planwidrig, aber nicht vergleichbar,
    Fall 6 zweifelhaft. -/
def lageBsp (b : Bereich) : Lage (Fin 7) where
  rahmen := rahmenBsp
  bereich := b
  planwidrig := fun x => if x.val = 3 ∨ x.val = 5 then some true else if x.val = 4 then some false else none
  vergleichbar := fun x => decide (x.val = 3 ∨ x.val = 4)

/-- Jeder Ausgang von `Lage.behandlung` kommt vor: Fall 1 im Wortsinn, Fall 2 im äußersten Wortsinn, Fall 3 Analogie, Fall 4 beabsichtigte
    Lücke, Fall 5 offen (erwiesen, aber nicht vergleichbar). Fall 6 (zweifelhaft): im Privatrecht offen, im öffentlichen Recht beabsichtigt. -/
theorem behandlung_beispiele :
    (lageBsp .privatrecht).behandlung 1 = .imWortsinn ∧ (lageBsp .privatrecht).behandlung 2 = .imWortsinn ∧
    (lageBsp .privatrecht).behandlung 3 = .analogie ∧ (lageBsp .privatrecht).behandlung 4 = .beabsichtigteLuecke ∧
    (lageBsp .privatrecht).behandlung 5 = .offen ∧
    (lageBsp .privatrecht).behandlung 6 = .offen ∧ (lageBsp .oeffentlichesRecht).behandlung 6 = .beabsichtigteLuecke := by decide

/-- Beispiel zu `echtEnger_halbordnung`, `enger_analogie`, `reduktion_enger` und `analogie_ueberschreitet_wortsinn`: Die übliche Lesart
    (Fälle 0, 1) ist echt enger als die analog erweiterte (Fälle 0, 1, 3); die Reduktion der Gruppe {1} verengt die übliche Lesart echt. -/
theorem lesarten_kette_beispiel :
    rahmenBsp.ueblich.echtEnger ((lageBsp .privatrecht).mitAnalogie rahmenBsp.ueblich) ∧
    ((⟨fun x => decide (x.val = 1), true, true⟩ : Reduktion (Fin 7)).lesart rahmenBsp.ueblich).echtEnger rahmenBsp.ueblich ∧
    ¬ imWortsinn rahmenBsp ((lageBsp .privatrecht).mitAnalogie rahmenBsp.ueblich) ∧
    imWortsinn rahmenBsp rahmenBsp.ueblich := by decide

/-- Nicht-Leerheit der Annahmen von `reduktion_echt_enger_gdw` und `zulaessig_laesst_inhalt`: Mit Nachweis und einem erfassten Fall der Gruppe;
    zulässig, weil Fall 0 bleibt. Ohne Zweck-Nachweis bleibt die Lesart (`reduktion_ohne_nachweis`). -/
theorem reduktion_beispiel :
    (⟨fun x => decide (x.val = 1), true, true⟩ : Reduktion (Fin 7)).nachgewiesen = true ∧
    (∃ x : Fin 7, rahmenBsp.ueblich.erfasst x = true ∧ (fun x : Fin 7 => decide (x.val = 1)) x = true) ∧
    (⟨fun x => decide (x.val = 1), false, true⟩ : Reduktion (Fin 7)).nachgewiesen = false ∧
    (⟨fun x => decide (x.val = 1), false, true⟩ : Reduktion (Fin 7)).lesart rahmenBsp.ueblich = rahmenBsp.ueblich := by
  refine ⟨rfl, ⟨1, by decide, by decide⟩, rfl, ?_⟩
  exact reduktion_ohne_nachweis _ _ rfl

/-- Nicht-Leerheit der Annahme von `ohne_erwiesene_luecke_keine_analogie` und `beabsichtigte_luecke_bleibt`: In `lageBsp` ist nirgends
    `some true` für die Fälle 0 bis 2 (liegen im Wortsinn), und der Fall 4 ist erwiesen beabsichtigt. -/
example : ((lageBsp .privatrecht).mitAnalogie rahmenBsp.ueblich).erfasst 4 = false :=
  (beabsichtigte_luecke_bleibt (lageBsp .privatrecht) rahmenBsp.ueblich 4 (by decide) (by decide) (by decide)).2

/-- Nicht-Leerheit der Annahmen von `oeffentlich_zweifel_keine_analogie` und `privat_zweifel_offen`: Fall 6 ist zweifelhaft. -/
example : (lageBsp .oeffentlichesRecht).behandlung 6 = .beabsichtigteLuecke ∧ (lageBsp .privatrecht).behandlung 6 = .offen :=
  ⟨oeffentlich_zweifel_keine_analogie _ 6 rfl (by decide) (by decide), privat_zweifel_offen _ 6 rfl (by decide) (by decide)⟩

/-- Nicht-Leerheit der Annahme von `ohne_erwiesene_luecke_keine_analogie`: Eine Lage ohne erwiesene Planwidrigkeit. -/
example : ({ lageBsp .privatrecht with planwidrig := fun _ => none } : Lage (Fin 7)).mitAnalogie rahmenBsp.ueblich = rahmenBsp.ueblich :=
  ohne_erwiesene_luecke_keine_analogie _ _ (fun _ => by simp)

/-! ## Rechtssätze zur Geltung im öffentlichen Recht -/

/-- **Satz (§ 6 im öffentlichen Recht, Schwelle):** Der stärkste Rechtssatz (`vwgh98060240`) hat 6 Entscheidungen: mit der Schwelle
    6 belegt, mit 7 nicht (Grenze beidseitig; Untergrenze, keine Aussage über die Rechtslage). -/
theorem geltung_paragraph6_schwelle :
    belegt 6 geltungParagraph6Oeffentlich = true ∧ belegt 7 geltungParagraph6Oeffentlich = false := by decide

/-- **Satz (§ 7 im öffentlichen Recht, Schwelle):** Die Rechtssätze zu § 7 tragen je eine Entscheidung (unter den gelesenen Treffern):
    mit der Schwelle 1 belegt, mit 2 nicht. -/
theorem geltung_paragraph7_schwelle :
    belegt 1 geltungParagraph7Oeffentlich = true ∧ belegt 2 geltungParagraph7Oeffentlich = false := by decide

/-- **Satz (Geltung im öffentlichen Recht, Schwelle):** Alle Rechtssätze zusammen: mit der Schwelle 6 belegt, mit 7 nicht. Die Schwelle 6 trägt
    nur die Aussage zu § 6; für § 7 siehe `geltung_paragraph7_schwelle`. -/
theorem geltung_oeffentliches_recht_schwelle :
    belegt 6 geltungOeffentlichesRecht = true ∧ belegt 7 geltungOeffentlichesRecht = false := by decide

/-- **Satz (Zweifel zur Lücke im öffentlichen Recht, Schwelle):** Der Satz „Lücke im Zweifel beabsichtigt“ ist durch RS0008912 mit 4
    Entscheidungen belegt: mit der Schwelle 4 belegt, mit 5 nicht (Grenze beidseitig). -/
theorem luecke_zweifel_oeffentlich_schwelle :
    belegt 4 lueckeZweifelOeffentlich = true ∧ belegt 5 lueckeZweifelOeffentlich = false := by decide

end AustrianLawLean.ABGB.Auslegung
