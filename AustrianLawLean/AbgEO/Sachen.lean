import AustrianLawLean.AbgEO.Einstellung
import AustrianLawLean.AbgEO.Gebuehren

/-!
# Abgabenexekutionsordnung: Pfändung beweglicher Sachen und unpfändbare Gegenstände (§§ 27, 29, 31 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 27 (`NOR40218063`),
§ 29 (`NOR40072312`), § 31 (`NOR40218066`) und § 16 (`NOR40246262`, siehe `AbgEO.Einstellung`). Eine Abfrage mit
`--datum 2027-06-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Der Vollstrecker pfändet bewegliche Sachen, indem er sie in einem Protokoll verzeichnet. Nicht alles darf er pfänden: § 29
nimmt Haushaltsgegenstände, Arbeitsmittel, Haustiere mit gefühlsmäßiger Bindung und Ähnliches aus. Dieses Modul entscheidet für
einen Gegenstand, ob er pfändbar ist, und zeigt, wann ein Gegenstand wegen geringen Werts nicht gepfändet wird.

Zitate:
* **§ 27 AbgEO:** „Die Vollstreckung auf bewegliche körperliche Sachen erfolgt durch Pfändung und Verkauf derselben.“
* **§ 29 Abs 1 Z 1 AbgEO:** „Der Vollstreckung sind ferner entzogen: 1. die dem persönlichen Gebrauch oder dem Haushalt dienenden
  Gegenstände, soweit sie einer bescheidenen Lebensführung des Abgabenschuldners und der mit ihm im gemeinsamen Haushalt
  lebenden Familienmitglieder entsprechen oder wenn ohne weiteres ersichtlich ist, dass durch deren Verwertung nur ein Erlös
  erzielt werden würde, der zum Wert außer allem Verhältnis steht;“
* **§ 29 Abs 1 Z 2 AbgEO:** „bei Personen, die aus persönlichen Leistungen ihren Erwerb ziehen, sowie bei Kleingewerbetreibenden
  und Kleinlandwirten die zur Berufsausübung bzw. persönlichen Fortsetzung der Erwerbstätigkeit erforderlichen Gegenstände sowie
  nach Wahl des Abgabenschuldners bis zum Wert von 750 Euro die zur Aufarbeitung bestimmten Rohmaterialien;“
* **§ 29 Abs 1 Z 4 AbgEO:** „nicht zur Veräußerung bestimmte Haustiere, zu denen eine gefühlsmäßige Bindung besteht, bis zum
  Wert von 750 Euro sowie eine Milchkuh oder nach Wahl des Verpflichteten zwei Schweine, Ziegen oder Schafe, wenn diese Tiere
  für die Ernährung des Abgabenschuldners oder der mit ihm im gemeinsamen Haushalt lebenden Familienmitglieder erforderlich
  sind, ferner die Futter- und Streuvorräte auf vier Wochen;“
* **§ 29 Abs 1 Z 5 AbgEO:** „bei Personen, deren Geldbezug durch Gesetz unpfändbar oder beschränkt pfändbar ist, der Teil des
  vorgefundenen Bargelds, der dem unpfändbaren, auf die Zeit von der Vornahme der Pfändung bis zum nächsten Zahlungstermin des
  Bezugs entfallenden Einkommen entspricht;“
* **§ 29 Abs 1 Z 8 AbgEO:** „Hilfsmittel zum Ausgleich einer körperlichen, geistigen oder psychischen Behinderung oder einer
  Sinnesbehinderung und Hilfsmittel zur Pflege des Abgabenschuldners oder der mit ihm im gemeinsamen Haushalt lebenden
  Familienmitglieder sowie Therapeutika und Hilfsgeräte, die im Rahmen einer medizinischen Therapie benötigt werden;“
* **§ 29 Abs 2 AbgEO:** „Der Vollstrecker hat Gegenstände geringen Werts auch dann nicht zu pfänden, wenn offenkundig ist, dass
  die Fortsetzung oder Durchführung der Exekution einen die Kosten dieser Exekution übersteigenden Ertrag nicht ergeben wird.“
* **§ 31 Abs 1 Satz 1 AbgEO:** „Die Pfändung der in der Gewahrsame des Abgabenschuldners befindlichen körperlichen Sachen wird
  dadurch bewirkt, daß der Vollstrecker dieselben in einem Protokolle verzeichnet und beschreibt (Pfändungsprotokoll).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §29" --gericht Vwgh --text` (neun Rechtssätze, alle gelesen); Verwaltungsrecht, daher VwGH.
Einige Rechtssätze nennen noch die frühere Ziffernzählung (etwa „§ 29 Z 6“); sie sind hier nicht verwendet.
* **VwGH 94/15/0002** (ECLI:AT:VWGH:1995:1994150002.X02), im Wortlaut: „Ob ein Gegenstand der Exekution entzogen ist, ist
  grundsätzlich nach dem Zeitpunkt der Pfändung zu beurteilen, auch wenn nachträglich die Voraussetzungen der Unpfändbarkeit
  weggefallen sind.“
* **VwGH 2009/16/0105** (ECLI:AT:VWGH:2010:2009160105.X01), im Wortlaut: „Die Vorschriften des § 29 AbgEO sind von Amts wegen
  wahrzunehmen. Werden sie verletzt, hat der Abgabepflichtige die Möglichkeit, einen auf § 16 Z 2 AbgEO gestützten
  Einstellungsantrag zu stellen, über den die Abgabenbehörde mit Bescheid abzusprechen hat“.
* **VwGH 2009/16/0105** (ECLI:AT:VWGH:2010:2009160105.X03), im Wortlaut: „Die Pfändungsschutzbestimmung des § 29 Abs. 1 Z 8 AbgEO
  kann sich grundsätzlich auf alle Sachen beziehen, die notwendig sind, um ein körperliches Gebrechen möglichst wettzumachen.“
* **VwGH 94/15/0002** (ECLI:AT:VWGH:1995:1994150002.X04), im Wortlaut: „Eine Verwertung von gepfändeten Gegenständen gemäß § 50
  AbgEO ist ebenso wie eine Verwertung solcher Gegenstände durch öffentliche Versteigerung hinsichtlich von Gegenständen, die
  gemäß § 29 AbgEO der Vollstreckung entzogen sind, unzulässig.“
* **VwGH 96/15/0044** (ECLI:AT:VWGH:2000:1996150044.X04), im Wortlaut: „"Kosten dieser Exekution" iSd § 16 Z 6 AbgEO sind die
  gesamten im fraglichen Exekutionsverfahren auflaufenden Kosten; ua gehören zu ihnen die Pfändungsgebühren und der
  Barauslagenersatz.“ (Zum entsprechenden Begriff in § 29 Abs 2 ist das eine Anwendung, nicht Wortlaut.)

**Anwendung (nicht im Wortlaut der Rechtssätze):** Das Modell ordnet die Verletzung des § 29 dem Einstellungsgrund der Z 3 des geltenden
§ 16 Abs 1 zu („die Vollstreckung auf Sachen oder Forderungen geführt wird, die nach den geltenden Vorschriften der Vollstreckung überhaupt oder
einer abgesonderten Vollstreckung entzogen sind“). Der Rechtssatz 2009/16/0105 nennt „§ 16 Z 2 AbgEO“; das ist die Zählung vor der Neufassung durch
BGBl. I Nr. 108/2022: In der Fassung vom 1. Juni 2010 (`NOR12051701`) steht in Z 2 der Grund „Sachen entzogen“, in der geltenden
Fassung steht er in Z 3 und Z 2 betrifft den zu Unrecht ausgestellten Titel. Dass der Rechtssatz auf die heutige Z 3 übertragbar ist,
ist eine Lesart (der Wortlaut des Grundes ist gleich geblieben).

## Befunde

* **Die Grenze von 750 Euro ist scharf (`grenze_750`):** Ein Haustier mit gefühlsmäßiger Bindung, das nicht zur Veräußerung bestimmt
  ist, ist bis zum Wert von 750,00 Euro unpfändbar; bei 750,01 Euro ist es pfändbar. Dasselbe gilt für die nach Wahl des Schuldners
  belassenen Rohmaterialien. Die Lesart: Bei einem Tier über 750 Euro ist das Tier als Ganzes pfändbar, nicht nur der Wert über 750
  Euro.
* **Beide Voraussetzungen beim Haustier (`haustier_beispiele`):** Ein Tier, das zur Veräußerung bestimmt ist oder zu dem keine
  gefühlsmäßige Bindung besteht, ist trotz geringen Werts pfändbar (vorbehaltlich Abs 2).
* **Bargeld des Gehaltsempfängers (`bargeld_beispiele`):** Von dem vorgefundenen Bargeld ist der Teil unpfändbar, der dem
  unpfändbaren Einkommen für die Zeit bis zum nächsten Zahlungstermin entspricht; das übrige Bargeld ist pfändbar. Dieser
  unpfändbare Betrag ist ein Parameter (siehe `AbgEO.Freibetrag` für den Monatsfreibetrag).
* **Geringer Wert (`geringer_wert_grenze`):** Der Vollstrecker pfändet nicht, wenn offenkundig ist, dass der Ertrag die Kosten der Exekution
  nicht übersteigt; bei gleich hohem Ertrag und Kosten bleibt die Pfändung also aus, erst ein Cent mehr Ertrag erlaubt sie. Die Kosten
  enthalten nach dem Rechtssatz die Pfändungsgebühr und die Barauslagen (`kosten_der_exekution_beispiel`).
* **Entzogenes ist nicht pfändbar (`entzogen_nie_pfaendbar`):** Das Theorem sagt nur, dass ein Gegenstand, der nach § 29 entzogen ist,
  im Modell nicht zugleich pfändbar ist (die Definition entfaltet). Dass er auch nicht verwertet werden darf, steht im Rechtssatz
  VwGH 94/15/0002 (X04) und ist im Modell nicht abgebildet (Verwertung: `AbgEO.Verkauf`). Die Verletzung führt zum Einstellungsgrund
  (`entzogen_fuehrt_zur_einstellung`).

## Annahmen und Lesarten

* Der Gegenstand wird nach dem Zeitpunkt der Pfändung beurteilt (VwGH 94/15/0002); die Merkmale („bescheiden“, „gefühlsmäßige Bindung“,
  „zur Berufsausübung bzw. persönlichen Fortsetzung der Erwerbstätigkeit erforderlichen“) sind unbestimmte Rechtsbegriffe und stehen als Parameter. Ob ein Gegenstand der bescheidenen
  Lebensführung entspricht, entscheidet das Modell nicht.
* Die Wahl der Rohmaterialien nach Z 2 (Wert bis 750 Euro insgesamt) steht als Gesamtwert der gewählten Rohmaterialien.
* Die Kosten der Exekution in `kostenDerExekution` bestehen aus Pfändungsgebühr, dem Barauslagenersatz und (bei geplanter Versteigerung)
  der Versteigerungsgebühr. Der Rechtssatz VwGH 96/15/0044 (X04) betrifft § 16 Z 6 der früheren Fassung und nennt „die Pfändungsgebühren und der
  Barauslagenersatz“; die Übertragung auf § 29 Abs 2 und die Einbeziehung der Versteigerungsgebühr sind Analogie, nicht Wortlaut.

## Nicht modelliert

* Die übrigen Ziffern des § 29 Abs 1 (Z 3 Nahrungsmittel und Heizstoffe auf vier Wochen, Z 6 Lernbehelfe, Z 7 Apothekenbetrieb, Z 9
  Familienbilder und Ehering), die Wahl nach Z 4 (Milchkuh oder zwei Schweine, Ziegen oder Schafe), die Unpfändbarkeit kirchlicher
  Gegenstände (§ 28), die Pfändung von Zubehör einer Liegenschaft (§ 30), die Pfändung beim Dritten (§ 35), das Pfändungsprotokoll im
  Einzelnen (§ 31 Abs 2 bis 5), das Pfandrecht (§ 32) und Dritte, die Rechte behaupten (§ 33).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Sachen

open AustrianLawLean.AbgEO

/-- Die Grenze von 750 Euro in Cent (§ 29 Abs 1 Z 2 und Z 4). -/
def grenze750 : Nat := 75000

/-- Ein zu pfändender Gegenstand und die Merkmale, die § 29 verlangt. Es gibt keine Voreinstellungen. -/
inductive Gegenstand where
  /-- Z 1: Gegenstand des persönlichen Gebrauchs oder Haushalts. `bescheiden`: entspricht einer bescheidenen Lebensführung;
      `erloesAusserVerhaeltnis`: ohne weiteres ersichtlich, dass der Erlös zum Wert außer allem Verhältnis steht. -/
  | haushalt (bescheiden erloesAusserVerhaeltnis : Bool)
  /-- Z 2, erster Teil: Gegenstand zur Berufsausübung. `begruenstigterKreis`: Person, die aus persönlichen Leistungen ihren Erwerb
      zieht, Kleingewerbetreibender oder Kleinlandwirt; `erforderlich`: zur Berufsausübung oder persönlichen Fortsetzung der
      Erwerbstätigkeit erforderlich. -/
  | berufsgegenstand (begruenstigterKreis erforderlich : Bool)
  /-- Z 2, zweiter Teil: zur Aufarbeitung bestimmte Rohmaterialien, die der Abgabenschuldner nach seiner Wahl behalten will, mit
      ihrem Gesamtwert in Cent. -/
  | rohmaterial (begruenstigterKreis : Bool) (wert : Nat)
  /-- Z 4: Haustier. `zurVeraeusserung`: zur Veräußerung bestimmt; `gefuehlsbindung`: gefühlsmäßige Bindung; Wert in Cent. -/
  | haustier (zurVeraeusserung gefuehlsbindung : Bool) (wert : Nat)
  /-- Z 8: Hilfsmittel zum Behinderungsausgleich oder zur Pflege, Therapeutikum oder Hilfsgerät. -/
  | hilfsmittel
  /-- Jeder sonstige Gegenstand, den § 29 Abs 1 nicht nennt (oder den das Modell nicht prüft). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Pfändbarkeit nach § 29 Abs 1. -/
inductive Pfaendbarkeit where
  /-- Keine Ziffer des Abs 1 (soweit modelliert) entzieht den Gegenstand der Vollstreckung. -/
  | pfaendbar
  /-- Der Vollstreckung entzogen nach der Ziffer `z` des § 29 Abs 1. -/
  | entzogen (z : Nat)
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Z 1, 2, 4 und 8 AbgEO: Ist der Gegenstand der Vollstreckung entzogen? -/
def Gegenstand.pfaendbarkeit : Gegenstand → Pfaendbarkeit
  | .haushalt bescheiden verhaeltnis => if bescheiden || verhaeltnis then .entzogen 1 else .pfaendbar
  | .berufsgegenstand kreis erforderlich => if kreis && erforderlich then .entzogen 2 else .pfaendbar
  | .rohmaterial kreis wert => if kreis && decide (wert ≤ grenze750) then .entzogen 2 else .pfaendbar
  | .haustier veraeusserung bindung wert =>
      if !veraeusserung && bindung && decide (wert ≤ grenze750) then .entzogen 4 else .pfaendbar
  | .hilfsmittel => .entzogen 8
  | .sonstiger => .pfaendbar

/-- Grenze von 750 Euro: Ein Haustier mit Bindung, nicht zur Veräußerung bestimmt, ist bei 750,00 Euro (75 000 Cent) unpfändbar, bei
    750,01 Euro (75 001 Cent) pfändbar; ebenso die gewählten Rohmaterialien bei einer Person des begünstigten Kreises. -/
theorem grenze_750 :
    (Gegenstand.haustier false true 75000).pfaendbarkeit = .entzogen 4 ∧
    (Gegenstand.haustier false true 75001).pfaendbarkeit = .pfaendbar ∧
    (Gegenstand.rohmaterial true 75000).pfaendbarkeit = .entzogen 2 ∧
    (Gegenstand.rohmaterial true 75001).pfaendbarkeit = .pfaendbar := by
  decide

/-- Beispiele: Ein Haustier ohne Bindung oder zur Veräußerung bestimmt ist trotz geringen Werts pfändbar; Rohmaterial außerhalb des
    begünstigten Kreises ist pfändbar. -/
theorem haustier_beispiele :
    (Gegenstand.haustier true true 20000).pfaendbarkeit = .pfaendbar ∧
    (Gegenstand.haustier false false 20000).pfaendbarkeit = .pfaendbar ∧
    (Gegenstand.haustier false true 20000).pfaendbarkeit = .entzogen 4 ∧
    (Gegenstand.rohmaterial false 20000).pfaendbarkeit = .pfaendbar := by
  decide

/-- Beispiele zu den übrigen Gegenständen: Haushaltsgegenstand (bescheiden: entzogen; weder bescheiden noch außer Verhältnis:
    pfändbar), Berufsgegenstand (nur mit begünstigtem Kreis und Erforderlichkeit), Hilfsmittel (immer entzogen), sonstiger Gegenstand
    (pfändbar). -/
theorem weitere_beispiele :
    (Gegenstand.haushalt true false).pfaendbarkeit = .entzogen 1 ∧
    (Gegenstand.haushalt false true).pfaendbarkeit = .entzogen 1 ∧
    (Gegenstand.haushalt false false).pfaendbarkeit = .pfaendbar ∧
    (Gegenstand.berufsgegenstand true true).pfaendbarkeit = .entzogen 2 ∧
    (Gegenstand.berufsgegenstand true false).pfaendbarkeit = .pfaendbar ∧
    (Gegenstand.berufsgegenstand false true).pfaendbarkeit = .pfaendbar ∧
    Gegenstand.hilfsmittel.pfaendbarkeit = .entzogen 8 ∧ Gegenstand.sonstiger.pfaendbarkeit = .pfaendbar := by
  decide

/-- Befund: Wer schon ein Haustier mit Bindung, nicht zur Veräußerung, bis 750 Euro behält, behält auch ein billigeres. -/
theorem haustier_billiger_auch_entzogen (v b : Bool) {w1 w2 : Nat} (h : w1 ≤ w2)
    (h2 : (Gegenstand.haustier v b w2).pfaendbarkeit = .entzogen 4) :
    (Gegenstand.haustier v b w1).pfaendbarkeit = .entzogen 4 := by
  cases v <;> cases b <;> simp [Gegenstand.pfaendbarkeit] at h2 ⊢ <;> omega

/-! ## Bargeld (Z 5) -/

/-- § 29 Abs 1 Z 5 AbgEO: Der pfändbare Teil des vorgefundenen Bargelds (Cent) einer Person, deren Geldbezug unpfändbar oder beschränkt
    pfändbar ist: das Bargeld über dem unpfändbaren Einkommen, das auf die Zeit von der Pfändung bis zum nächsten Zahlungstermin
    entfällt (`unpfaendbar`, Parameter). -/
def bargeldPfaendbar (vorgefunden unpfaendbar : Nat) : Nat := vorgefunden - unpfaendbar

/-- Beispiele: Bei 350,00 Euro Bargeld und 200,00 Euro unpfändbarem Einkommen bis zum nächsten Zahlungstermin sind 150,00 Euro
    pfändbar; bei 200,00 Euro Bargeld nichts; auch bei 200,01 Euro Bargeld nur 0,01 Euro (Grenze). -/
theorem bargeld_beispiele :
    bargeldPfaendbar 35000 20000 = 15000 ∧ bargeldPfaendbar 20000 20000 = 0 ∧ bargeldPfaendbar 20001 20000 = 1 := by
  decide

/-- Befund: Vom Bargeld ist nie mehr pfändbar, als vorgefunden wurde, und nie weniger, als über dem unpfändbaren Betrag liegt. -/
theorem bargeld_le (v u : Nat) : bargeldPfaendbar v u ≤ v ∧ v ≤ bargeldPfaendbar v u + u := by
  unfold bargeldPfaendbar
  omega

/-! ## Geringer Wert (Abs 2) -/

/-- Die Kosten dieser Exekution in Cent (nach VwGH 96/15/0044 die gesamten auflaufenden Kosten, darunter Pfändungsgebühr und
    Barauslagenersatz): Pfändungsgebühr, Barauslagen und, wenn eine Versteigerung geplant ist, die Versteigerungsgebühr. -/
def kostenDerExekution (einzubringen barauslagen : Nat) (mitVersteigerung : Bool) : Nat :=
  Gebuehren.pfaendungsgebuehr einzubringen + barauslagen +
    (if mitVersteigerung then Gebuehren.versteigerungsgebuehr einzubringen else 0)

/-- § 29 Abs 2 AbgEO: Der Vollstrecker pfändet nicht, wenn offenkundig ist, dass der Ertrag die Kosten der Exekution nicht übersteigt.
    `offenkundig` ist ein Parameter (unbestimmter Rechtsbegriff); der erwartete Ertrag und die Kosten in Cent. -/
def pfaendungUnterbleibt (offenkundig : Bool) (erwarteterErtrag kosten : Nat) : Bool :=
  offenkundig && Einstellung.ertragNichtUeberKosten erwarteterErtrag kosten

/-- Grenze (Abs 2): Bei Kosten von 150,00 Euro unterbleibt die Pfändung bei einem erwarteten Ertrag von 150,00 Euro, bei 150,01 Euro
    nicht; ist es nicht offenkundig, unterbleibt sie nach Abs 2 nicht. -/
theorem geringer_wert_grenze :
    pfaendungUnterbleibt true 15000 15000 = true ∧ pfaendungUnterbleibt true 15001 15000 = false ∧
    pfaendungUnterbleibt false 100 15000 = false := by
  decide

/-- Beispiel: Einzubringen 4 000,00 Euro, Barauslagen 20,00 Euro, Versteigerung geplant: Pfändungsgebühr 40,00 Euro,
    Versteigerungsgebühr 60,00 Euro, zusammen 120,00 Euro Kosten (mit Versteigerung), 60,00 Euro ohne. -/
theorem kosten_der_exekution_beispiel :
    kostenDerExekution 400000 2000 true = 12000 ∧ kostenDerExekution 400000 2000 false = 6000 := by
  decide

/-! ## Unpfändbares ist nicht verwertbar -/

/-- Pfändbarkeit: Was nach § 29 entzogen ist, ist nicht pfändbar (beurteilt nach dem Zeitpunkt der Pfändung, VwGH 94/15/0002 X02).
    Ausgewiesen: Der Satz entfaltet die Definition; über die Verwertung sagt er nichts. -/
theorem entzogen_nie_pfaendbar (g : Gegenstand) (z : Nat) (h : g.pfaendbarkeit = .entzogen z) :
    g.pfaendbarkeit ≠ .pfaendbar := by
  rw [h]
  intro h2
  cases h2

/-- Die Folge einer Pfändung entzogener Sachen: Einstellungsgrund (nach dem Wortlaut des § 16 Abs 1 Z 3). -/
def einstellungsgrund : Pfaendbarkeit → Option Einstellung.Grund
  | .entzogen _ => some .entzogeneSache
  | .pfaendbar => none

/-- Befund: Wird ein entzogener Gegenstand gepfändet, ist die Vollstreckung wegen dieser Sachen einzustellen, und zwar unter Aufhebung
    aller Vollstreckungsakte (§ 16 Abs 2); ein pfändbarer Gegenstand gibt keinen Einstellungsgrund. -/
theorem entzogen_fuehrt_zur_einstellung :
    (einstellungsgrund (Gegenstand.hilfsmittel.pfaendbarkeit)).map Einstellung.Grund.folge
      = some Einstellung.Folge.alleVollstreckungsakte ∧
    einstellungsgrund Gegenstand.sonstiger.pfaendbarkeit = none := by
  decide

end AustrianLawLean.AbgEO.Sachen
