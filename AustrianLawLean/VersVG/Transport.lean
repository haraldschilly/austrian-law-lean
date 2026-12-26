import AustrianLawLean.VersVG.Regress

/-!
# Transportversicherung für Güter (§§ 129 bis 131, 134 bis 137, 140, 142, 144, 145, 147, 148 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 129 (`NOR12026552`), § 130 (`NOR12026553`), § 131 (`NOR12026554`), § 134 (`NOR12026557`), § 135 (`NOR12026558`), § 136 (`NOR12026559`), § 137 (`NOR12026560`), § 140 (`NOR12026563`), § 142 (`NOR12026565`), § 144 (`NOR12026567`), § 145 (`NOR12026568`), § 147 (`NOR12026570`), § 148 (`NOR12026571`).

Wer Ware zu Lande oder auf Flüssen und Seen verschickt, kann sie für die Reise versichern. Die Versicherung eines Schiffes steht in `VersVG.Schiff`.

* **Alles gedeckt, was unterwegs passiert,** außer das Gesetz oder der Vertrag nimmt es aus.
* **Ausgenommen** sind Schäden durch eigenes Verschulden (leichte Fehler beim Führen des Schiffes schaden nicht), Verderb, schlechte Verpackung, Ratten und Mäuse.
* **Wann:** Von der Übernahme durch den Frächter bis zur Ablieferung.
* **Wie viel:** Der Wert am Ort der Absendung mit den Versicherungskosten. Der Preis am Ziel zählt nur für das Verhältnis.
* **Der Vertrag darf fast alles anders regeln:** Bei Gütern gelten die Verbote zum Schutz des Kunden nicht (§ 187).

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 129 bis 148 (Justiz), dazu Suche in den Entscheidungstexten, auch zu § 187.

* **OGH RS0114765** (`ECLI:AT:OGH0002:2000:RS0114765`): »Es gilt bei ihr der Grundsatz der Allgefahrendeckung«. Der Kunde »muss nur beweisen, dass der Schaden während des versicherten Zeitraumes eingetreten ist.«
* **OGH RS0080988** (`ECLI:AT:OGH0002:1993:RS0080988`): Versichert ist die Ware, nicht die Haftung des Frächters.
* **OGH RS0114768** (`ECLI:AT:OGH0002:2000:RS0114768`): Die üblichen Bedingungen ändern § 131: Nur »grobe Fahrlässigkeit des Versicherungsnehmers bzw Versicherten« schadet.
* **OGH 7 Ob 52/00y** (`ECLI:AT:OGH0002:2000:0070OB00052.00Y.1122.000`): Die Entscheidung gibt § 8 Abs 1 dieser Bedingungen (AÖTB 1988) wieder. Der Versicherer ist frei, »wenn der Schaden vom Versicherungsnehmer, Absender oder Empfänger vorsätzlich oder grobfahrlässig verursacht wurde«. Was die Fassung 2011 dazu sagt, ist nicht geprüft.
* **OGH 7 Ob 162/25m** (`ECLI:AT:OGH0002:2025:0070OB00162.25M.1119.000`): Den Ausschluss muss der Versicherer beweisen. Wird die Ware erst durch eine versicherte Gefahr unterwegs mangelhaft, greift der Ausschluss wegen mangelhafter Beschaffenheit nicht. Ergangen zu einer Klausel (AÖTB 2011); dieselben Bedingungen erleichtern dem Versicherer den Beweis, woher der Schaden kam.
* **OGH 7 Ob 234/13g** (`ECLI:AT:OGH0002:2014:0070OB00234.13G.0226.000`): Nach einem Schaden gibt es hier kein gesetzliches Recht zu kündigen; eine »analoge Anwendung des gesetzlich geregelten Kündigungsrechts im Schadensfall auf die Transportversicherung« kommt »nicht in Betracht«.

## Befunde

* **Schon leichte Fahrlässigkeit schadet** (`versvg_transport_verschulden`): Nach dem Gesetz verliert man den Schutz auch bei einem kleinen eigenen Fehler, sonst erst bei grobem (§ 61). Die AÖTB 1988, übliche Bedingungen, mildern das.
* **Nach dem Schaden kann der Kunde nicht kündigen** (`versvg_transport_kuendigung`): Das geht nach dem Gesetz bei Feuer und Hagel, beim Transport nicht.
* **Kein Vorrang für den Kunden** (`versvg_transport_regress`): Schuldet der Frächter weniger als den Schaden, bekommt sonst zuerst der Kunde seinen Rest. In der Transportversicherung fehlt dieser Schutz.
* **Loskaufen** (`versvg_transport_loskaufen`): Der Versicherer kann die ganze Summe zahlen und ist dann alle weiteren Pflichten los, bis auf schon ausgegebene Kosten.

## Auslegung

* **Ladung wartet nach der Ankunft:** Versichert bis zur Ablieferung oder bis sie rechtmäßig hinterlegt oder verkauft ist. Eine unrechtmäßige Hinterlegung beendet den Schutz nicht (Folgerung).
* **Zur Bahn und von der Bahn:** Gedeckt, wenn die Bahn fährt oder verantwortlich ist. Fährt der Absender selbst hin, hat die Bahn die Ware noch nicht angenommen (Folgerung aus § 134 Abs 2).
* **Regress ohne Vorrang:** § 148 nimmt nur den Schutz des Kunden weg. Wie zu teilen ist, wenn das Geld nicht für beide reicht, sagt er nicht. Das Modell nennt den Höchstbetrag für den Versicherer.
* **Rettungskosten:** Sie werden auch über die Summe hinaus ersetzt. Bei zu niedriger Summe wird weiter nach § 63 Abs 2 gekürzt (Folgerung; § 144 ändert nur die Grenze).
* **Frühere Entschädigungen:** § 144 Abs 2 sagt nur, dass frühere Aufwendungen und Beiträge die Summe nicht mindern. Ob andere Zahlungen sie mindern: kein Ergebnis.
* **Beschaffenheit der Ware:** § 131 Abs 2 nennt nur die natürliche Beschaffenheit. Die Entscheidung 7 Ob 162/25m betrifft eine Klausel, die auch die mangelhafte nennt. Übertragen ist nur der Gedanke, dass ein Mangel, der erst durch einen Unfall unterwegs entsteht, nicht aus der Ware selbst kommt.
* **Fehler beim Führen des Schiffes:** § 130 Satz 2 ist nicht auf die Versicherung des Schiffes beschränkt. Er gilt darum auch für einen Schiffer, der seine eigene Ladung versichert hat, aber nur für den Kunden selbst, nicht für Absender oder Empfänger (Folgerung).
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

Seit 6. April 1959 unverändert.

## Nicht modelliert

* Die üblichen Transportbedingungen (AÖTB) über das Verschulden hinaus, und ob eine Klausel gröblich benachteiligt (§ 879 ABGB).
* Seeversicherung (§ 186); für gemischte Reisen verweist § 147 auf §§ 778 ff UGB, siehe die Module `UGB.Seeversicherung…` (etwa `UGB.SeeversicherungGefahren`).
* Auto-Kasko: OGH RS0080397 nennt sie eine »vertragliche Transportversicherung«. Welches Verschulden dort schadet, regelt meist der Vertrag (§ 61 in `VersVG.Rettung`).
* Haftung des Frächters selbst.
* Kündigung aus wichtigem Grund.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 129 bis 131, 134 bis 137, 140, 142, 144, 145, 147, 148 VersVG (Transportversicherung von Gütern: Gefahren, Dauer, Weg, Wert, Kündigung, Kosten, Regress), OGH RS0114765, RS0114768, 7 Ob 162/25m, 7 Ob 234/13g | `versvg_transport_beweis`, `versvg_transport_dauer`, `versvg_transport_weg`, `versvg_transport_verschulden`, `versvg_transport_verderb`, `versvg_transport_wert`, `versvg_transport_entschaedigung`, `versvg_transport_kuendigung`, `versvg_transport_rettung`, `versvg_transport_danach`, `versvg_transport_loskaufen`, `versvg_transport_see`, `versvg_transport_regress`

namespace AustrianLawLean.VersVG.Transport

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Obliegenheit (Verschulden herbeifuehrung)
open AustrianLawLean.VersVG.Rettung (Aufwand)
open AustrianLawLean.VersVG.Versicherungswert (anteilig)

/-! ## Wann und auf welchem Weg -/

/-- Wo die Ware ist, wenn der Schaden passiert. -/
inductive Station where
  /-- Noch beim Absender; der Frächter hat sie nicht übernommen. -/
  | vorUebernahme
  /-- Der Frächter hat sie übernommen, sie wartet auf die Abfahrt. -/
  | verwahrt
  /-- Unterwegs. -/
  | unterwegs
  /-- Auf dem Weg zur Eisenbahn oder von ihr zum Empfänger. `durchBahn`: durch die Bahn oder unter ihrer Verantwortung. -/
  | bahnzubringer (durchBahn : Bool)
  /-- Auf einem kleineren Boot beim Beladen oder Entladen des Schiffes. -/
  | leichter (ortsueblich : Bool)
  /-- Angekommen, aber noch nicht abgeliefert. -/
  | angekommen
  /-- Beim Empfänger am Ablieferungsort abgeliefert. -/
  | abgeliefert
  /-- Weil sie nicht abgeliefert werden konnte, hinterlegt oder verkauft. -/
  | hinterlegt (rechtmaessig : Bool)
  deriving DecidableEq, Repr

/-- **§§ 134 bis 136:** Ist die Ware in diesem Augenblick versichert?

* @key p134/abs1/satz1
* @key p134/abs2/satz1
* @key p134/abs2/satz2
* @key p135/t1/satz1
* @key p136/t1/satz1 -/
def versichert : Station → Bool
  | .vorUebernahme | .abgeliefert => false
  | .verwahrt | .unterwegs | .angekommen => true
  | .bahnzubringer durchBahn => durchBahn
  | .leichter ortsueblich => ortsueblich
  | .hinterlegt rechtmaessig => !rechtmaessig

/-- Wie die Ware befördert wurde, wenn im Vertrag ein bestimmtes Schiff steht. -/
inductive Weg where
  /-- Mit diesem Schiff. -/
  | vereinbart
  /-- Nach Beginn der Versicherung anders, wegen eines Unfalls, für den der Versicherer haftet. -/
  | unfall
  /-- Nach Beginn der Versicherung anders, oder die Reise des Schiffes wurde aufgegeben, beides ohne Zustimmung des Kunden. -/
  | ohneZustimmung
  /-- Aus anderen Gründen anders. -/
  | anders
  deriving DecidableEq, Repr

/-- **§ 137 Abs 1, 2:** Ist diese Beförderung versichert?

* @key p137/abs1/satz1
* @key p137/abs2/satz1
* @key p137/abs2/satz2 -/
def wegVersichert (w : Weg) : Bool := w ≠ .anders

/-- **§ 137 Abs 3:** Ersatz für Umladen, einstweiliges Lagern und die teurere Weiterfahrt.

* @key p137/abs3/satz1 -/
def mehrkosten (w : Weg) (kosten : Nat) : Nat := if w = .unfall || w = .ohneZustimmung then kosten else 0

/-! ## Was gedeckt ist -/

/-- Wer den Schaden verursacht hat. -/
inductive Wer where
  /-- Der Kunde oder der Versicherte. -/
  | kunde
  /-- Absender oder Empfänger in dieser Rolle, etwa beim Verladen oder Übernehmen. -/
  | absenderOderEmpfaenger
  /-- Jemand anderer, etwa der Frächter oder ein Dieb, oder niemand. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 130, § 131 Abs 1 mit OGH RS0114768:** Entfällt die Haftung wegen eines Verschuldens? `nurGrobes`: Nach dem Vertrag schadet nur grobe Fahrlässigkeit oder Absicht. `fahrfehler`: Der Kunde hat ein Schiff fehlerhaft geführt; auch dann schadet nur das.

* @key p130/t1/satz1
* @key p130/t1/satz2
* @key p131/abs1/satz1 -/
def verschuldenSchadet (nurGrobes fahrfehler : Bool) (w : Wer) (v : Verschulden) : Bool :=
  w ≠ .andere && (if nurGrobes || (fahrfehler && w = .kunde) then herbeifuehrung v else v ≠ .unverschuldet)

/-- Woher der Schaden kommt. -/
inductive Ursache where
  /-- Von außen: Unfall, Diebstahl, Nässe. Auch wenn die Ware erst dadurch unterwegs mangelhaft wurde. -/
  | vonAussen
  /-- Aus der Ware selbst: Verderb, Schwinden, gewöhnliches Rinnen. -/
  | beschaffenheit
  /-- Aus mangelhafter Verpackung. -/
  | verpackung
  /-- Von Ratten oder Mäusen. -/
  | nagetiere
  deriving DecidableEq, Repr

/-- Ein Schaden an der Ware. -/
structure Fall where
  /-- Wo die Ware war. -/
  station : Station
  /-- Wie sie befördert wurde. -/
  weg : Weg
  /-- Wer ihn verursacht hat. -/
  wer : Wer
  /-- Wie sehr ihn das trifft. -/
  verschulden : Verschulden
  /-- Er hat dabei ein Schiff fehlerhaft geführt. -/
  fahrfehler : Bool
  /-- Woher er kommt. -/
  ursache : Ursache
  /-- Betrag des Schadens. -/
  schaden : Nat
  /-- Teil davon, der nur entstand, weil ein gedeckter Unfall die Reise ungewöhnlich verzögert hat. -/
  durchVerzoegerung : Nat
  deriving DecidableEq, Repr

/-- **§§ 129 Abs 1, 131 Abs 2 mit OGH RS0114765, 7 Ob 162/25m:** Teil des Schadens, für den der Versicherer haftet, vor der Kürzung auf die Summe.

* @key p129/abs1/satz1
* @key p131/abs2/satz1 -/
def haftung (nurGrobes : Bool) (f : Fall) : Nat :=
  if !versichert f.station || !wegVersichert f.weg || verschuldenSchadet nurGrobes f.fahrfehler f.wer f.verschulden then 0
  else if f.ursache = .vonAussen then f.schaden else min f.schaden f.durchVerzoegerung

/-- Was vor Gericht zu beweisen ist. -/
inductive Beweisfrage where
  /-- Der Schaden geschah während der versicherten Zeit. -/
  | zeitraum
  /-- Der Schaden ist ausgeschlossen. -/
  | ausschluss
  deriving DecidableEq, Repr

/-- **OGH RS0114765, 7 Ob 162/25m:** Muss das der Kunde beweisen? Sonst der Versicherer. -/
def kundeBeweist (b : Beweisfrage) : Bool := b = .zeitraum

/-! ## Wert -/

/-- Wert der Ware bei der Absendung. Beträge in Cent. -/
structure Warenwert where
  /-- Handelswert, falls es einen gibt. -/
  handelswert : Option Nat
  /-- Gemeiner Wert. -/
  gemeinerWert : Nat
  /-- Kosten der Versicherung. -/
  versicherung : Nat
  /-- Andere Kosten bis zur Übernahme durch den Frächter. -/
  bisUebernahme : Nat
  deriving DecidableEq, Repr

/-- **§ 140 Abs 1, 2:** Versicherungswert, auch noch beim Schaden.

* @key p140/abs1/satz1
* @key p140/abs2/satz1 -/
def versicherungswert (w : Warenwert) : Nat := w.handelswert.getD w.gemeinerWert + w.versicherung + w.bisUebernahme

/-- **§ 140 Abs 3:** Schaden an beschädigter Ware. `heil`, `beschaedigt`: Wert am Ablieferungsort in heilem und in beschädigtem Zustand. `none`: Diese Werte passen nicht zusammen.

* @key p140/abs3/satz1
* @key p140/abs3/satz2 -/
def schadensbetrag (wert heil beschaedigt : Nat) : Option Nat :=
  if heil = 0 || heil < beschaedigt then none else some (wert * (heil - beschaedigt) / heil)

/-- **§ 140 mit § 56:** Entschädigung für beschädigte Ware, gekürzt bei zu niedriger Summe. -/
def entschaedigung (summe wert heil beschaedigt : Nat) : Option Nat :=
  (schadensbetrag wert heil beschaedigt).map fun b => anteilig b summe wert

/-! ## Kündigung -/

/-- Warum jemand den Vertrag kündigen will. -/
inductive Anlass where
  /-- Der Versicherer, weil die Gefahr ohne Willen des Kunden größer wurde. -/
  | gefahrOhneWillen
  /-- Der Versicherer, weil die Ware verkauft wurde. -/
  | verkauf
  /-- Kunde oder Versicherer nach einem Schaden. -/
  | schaden
  /-- Der Versicherer, weil der Kunde die Gefahr selbst erhöht hat. -/
  | gefahrSelbstErhoeht
  deriving DecidableEq, Repr

/-- **§ 142 Satz 1 mit OGH 7 Ob 234/13g:** Gibt das Gesetz dieses Kündigungsrecht? Der Vertrag kann es einräumen. `none`: Es gelten die allgemeinen Regeln (`VersVG.Gefahrerhoehung`).

* @key p142/t1/satz1 -/
def darfKuendigen : Anlass → Option Bool
  | .gefahrOhneWillen | .verkauf | .schaden => some false
  | .gefahrSelbstErhoeht => none

/-- **§ 142 Satz 2:** Muss der Kunde das dem Versicherer melden? `none`: Es gelten andere Regeln, beim Schaden § 33.

* @key p142/t1/satz2 -/
def mussMelden : Anlass → Option Bool
  | .gefahrOhneWillen | .verkauf => some false
  | .schaden | .gefahrSelbstErhoeht => none

/-! ## Kosten und Summe -/

/-- **§ 144 Abs 1 mit § 63:** Ersatz der Rettungskosten, auch über die Summe hinaus. `gedeckt`: Der Versicherer muss für den Schaden an sich zahlen. `none`: Es ist offen, ob der Kunde sie für geboten halten durfte.

* @key p144/abs1/satz1 -/
def rettungskosten (a : Aufwand) (gedeckt : Bool) (summe wert : Nat) : Option Nat :=
  Rettung.ersatz { a with aufWeisung := a.aufWeisung || a.geboten = .ja } gedeckt summe wert 0

/-- **§ 144 Abs 2:** Summe für einen späteren Schaden. `aufwendungen`: was der Versicherer früher für Rettung, Feststellung, Reparatur und Beiträge zur großen Haverei zahlte; `sonst`: andere Entschädigungen. `none`: nicht geregelt.

* @key p144/abs2/satz1 -/
def summeDanach (summe _aufwendungen sonst : Nat) : Option Nat := if sonst = 0 then some summe else none

/-- **§ 145:** Was der Versicherer zahlen muss, um sich nach einem Schaden von allen weiteren Pflichten zu befreien. `vorher`: Kosten für Rettung und Reparatur, bevor seine Erklärung ankam; spätere zählen nicht.

* @key p145/t1/satz1
* @key p145/t1/satz2 -/
def loskaufen (summe vorher _nachher : Nat) : Nat := summe + vorher

/-! ## Gemischte Reise und Regress -/

/-- Worum es bei einer Reise geht, die teils über das Meer führt. -/
inductive Punkt where
  /-- Ob die Abrechnung des Schiffers über die große Haverei bindet. -/
  | dispache
  /-- Beginn und Ende der Versicherung. -/
  | dauer
  /-- Haftung auf dem Weg zur Eisenbahn und von ihr. -/
  | bahn
  /-- Alles andere. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 147:** Gelten dafür die Regeln der Seeversicherung? `teilsSee`: Die Versicherung gilt einer Reise, die auch über das Meer führt.

* @key p147/t1/satz1
* @key p147/t1/satz2 -/
def seerecht (teilsSee : Bool) (p : Punkt) : Bool := teilsSee && p = .sonst

/-- **§ 148 mit § 67 Abs 1 Satz 1:** Höchstbetrag, der vom Anspruch gegen den Schuldigen auf den Versicherer übergeht. `gezahlt`: was er dem Kunden ersetzt hat. Der Vorrang des Kunden (`Regress.uebergang`) gilt nicht.

* @key p148/t1/satz1 -/
def uebergangHoechstens (gezahlt forderung : Nat) : Nat := min gezahlt forderung

/-! ## Sätze -/

/-- Unfall unterwegs, Schaden 5.000 Euro, niemand auf der Seite des Kunden ist schuld. -/
def beispiel : Fall := ⟨.unterwegs, .vereinbart, .andere, .unverschuldet, false, .vonAussen, 500000, 0⟩

/-- **Beweis:** Der Kunde zeigt nur, dass es während der Reise passierte. Den Ausschluss beweist der Versicherer. -/
theorem versvg_transport_beweis : kundeBeweist .zeitraum = true ∧ kundeBeweist .ausschluss = false := by decide

/-- **Dauer:** von der Übernahme durch den Frächter bis zur Ablieferung, auch während die Ware wartet. -/
theorem versvg_transport_dauer :
    versichert .vorUebernahme = false ∧ versichert .verwahrt = true ∧ versichert .unterwegs = true ∧ versichert .angekommen = true ∧
    versichert .abgeliefert = false ∧ versichert (.hinterlegt true) = false ∧ versichert (.hinterlegt false) = true ∧
    versichert (.bahnzubringer true) = true ∧ versichert (.bahnzubringer false) = false ∧ versichert (.leichter true) = true ∧ versichert (.leichter false) = false ∧
    haftung false { beispiel with station := .abgeliefert } = 0 := by decide

/-- **Anderer Weg:** Fährt die Ware mit einem anderen Schiff als vereinbart, haftet der Versicherer nicht. Anders nach einem gedeckten Unfall oder wenn man den Kunden nicht gefragt hat; dann zahlt er auch die Mehrkosten. -/
theorem versvg_transport_weg :
    haftung false { beispiel with weg := .anders } = 0 ∧ haftung false { beispiel with weg := .unfall } = 500000 ∧ haftung false { beispiel with weg := .ohneZustimmung } = 500000 ∧
    mehrkosten .unfall 80000 = 80000 ∧ mehrkosten .ohneZustimmung 80000 = 80000 ∧ mehrkosten .anders 80000 = 0 ∧ mehrkosten .vereinbart 80000 = 0 := by decide

/-- **Verschulden:** Nach dem Gesetz schadet schon leichte Fahrlässigkeit des Kunden, des Absenders oder des Empfängers, nach den AÖTB 1988 erst grobe. Führt der Kunde selbst das Schiff, schadet auch nach dem Gesetz nur ein grober Fahrfehler. Die Fahrlässigkeit des Frächters schadet nie. -/
theorem versvg_transport_verschulden :
    haftung false beispiel = 500000 ∧ haftung false { beispiel with wer := .kunde, verschulden := .leichteFahrlaessigkeit } = 0 ∧
    haftung true { beispiel with wer := .kunde, verschulden := .leichteFahrlaessigkeit } = 500000 ∧
    haftung true { beispiel with wer := .kunde, verschulden := .groberFahrlaessigkeit } = 0 ∧
    haftung false { beispiel with wer := .absenderOderEmpfaenger, verschulden := .leichteFahrlaessigkeit } = 0 ∧
    haftung false { beispiel with wer := .kunde } = 500000 ∧ haftung false { beispiel with verschulden := .vorsatz } = 500000 ∧
    haftung false { beispiel with wer := .kunde, verschulden := .leichteFahrlaessigkeit, fahrfehler := true } = 500000 ∧
    haftung false { beispiel with wer := .kunde, verschulden := .groberFahrlaessigkeit, fahrfehler := true } = 0 ∧
    haftung false { beispiel with wer := .absenderOderEmpfaenger, verschulden := .leichteFahrlaessigkeit, fahrfehler := true } = 0 := by decide

/-- **Verderb, Verpackung, Mäuse:** nicht gedeckt, außer soweit ein gedeckter Unfall die Reise ungewöhnlich verzögert hat. -/
theorem versvg_transport_verderb :
    haftung false { beispiel with ursache := .beschaffenheit } = 0 ∧ haftung false { beispiel with ursache := .verpackung } = 0 ∧
    haftung false { beispiel with ursache := .nagetiere } = 0 ∧ haftung false { beispiel with ursache := .beschaffenheit, durchVerzoegerung := 200000 } = 200000 ∧
    haftung false { beispiel with ursache := .beschaffenheit, durchVerzoegerung := 900000 } = 500000 := by decide

/-- **Wert:** Handelswert bei der Absendung plus Versicherung und Kosten bis zur Übernahme. -/
theorem versvg_transport_wert :
    versicherungswert ⟨some 1000000, 900000, 10000, 5000⟩ = 1015000 ∧ versicherungswert ⟨none, 900000, 10000, 5000⟩ = 915000 := by decide

/-- **Beschädigt:** Ware für 10.000 Euro wäre am Ziel 15.000 wert, beschädigt nur 5.000. Zwei Drittel sind verloren, also 6.666,66 Euro; bei halber Summe die Hälfte. -/
theorem versvg_transport_entschaedigung :
    entschaedigung 1000000 1000000 1500000 500000 = some 666666 ∧ entschaedigung 500000 1000000 1500000 500000 = some 333333 ∧
    entschaedigung 1000000 1000000 1500000 0 = some 1000000 ∧ entschaedigung 1000000 1000000 1500000 1500000 = some 0 ∧
    entschaedigung 1000000 1000000 0 0 = none ∧ entschaedigung 1000000 1000000 1500000 1600000 = none := by decide

/-- **Kündigung:** nach dem Gesetz weder nach einem Schaden noch wegen eines Verkaufs oder weil die Gefahr von selbst größer wurde. Beides muss der Kunde auch nicht melden. -/
theorem versvg_transport_kuendigung :
    darfKuendigen .schaden = some false ∧ darfKuendigen .verkauf = some false ∧ darfKuendigen .gefahrOhneWillen = some false ∧ darfKuendigen .gefahrSelbstErhoeht = none ∧
    mussMelden .verkauf = some false ∧ mussMelden .gefahrOhneWillen = some false ∧ mussMelden .schaden = none ∧ mussMelden .gefahrSelbstErhoeht = none := by decide

/-- **Rettung:** 2.000 Euro werden auch ersetzt, wenn die Summe schon verbraucht ist. Bei halber Summe nur zur Hälfte. -/
theorem versvg_transport_rettung :
    let a : Aufwand := ⟨200000, .ja, false⟩
    rettungskosten a true 100000 100000 = some 200000 ∧ rettungskosten a true 500000 1000000 = some 100000 ∧ rettungskosten a false 1000000 1000000 = some 0 ∧
    rettungskosten { a with geboten := .nein } true 1000000 1000000 = some 0 ∧ rettungskosten { a with geboten := .nein, aufWeisung := true } true 100000 100000 = some 200000 ∧
    rettungskosten { a with geboten := .offen } true 1000000 1000000 = none := by decide

/-- **Nächster Schaden:** Frühere Rettungs- und Reparaturkosten mindern die Summe nicht. -/
theorem versvg_transport_danach : summeDanach 1000000 300000 0 = some 1000000 ∧ summeDanach 1000000 0 300000 = none := by decide

/-- **Loskaufen:** ganze Summe plus die Kosten, die vor der Erklärung entstanden sind. -/
theorem versvg_transport_loskaufen : loskaufen 1000000 50000 70000 = 1050000 ∧ loskaufen 1000000 0 70000 = 1000000 := by decide

/-- **Teils über das Meer:** Dann gilt Seerecht für die ganze Reise, nur nicht für Beginn, Ende, Bahn und die Abrechnung des Schiffers. -/
theorem versvg_transport_see :
    seerecht true .sonst = true ∧ seerecht false .sonst = false ∧ seerecht true .dauer = false ∧ seerecht true .bahn = false ∧ seerecht true .dispache = false := by decide

/-- **Regress:** Schaden 10.000 Euro, der Versicherer zahlte 8.000, der Frächter schuldet nur 5.000. Sonst bekäme zuerst der Kunde seine 2.000, hier kann der Versicherer bis zu 5.000 verlangen. -/
theorem versvg_transport_regress :
    uebergangHoechstens 800000 500000 = 500000 ∧ Regress.uebergang 1000000 800000 500000 = 300000 ∧ uebergangHoechstens 300000 500000 = 300000 := by decide

end AustrianLawLean.VersVG.Transport
