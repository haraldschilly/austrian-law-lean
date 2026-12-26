import AustrianLawLean.VersVG.Form
import AustrianLawLean.VersVG.Praemie
import AustrianLawLean.VersVG.Praemienverzug
import AustrianLawLean.VersVG.Veraeusserung

/-!
# Der Geschädigte und die Haftpflichtversicherung (§§ 156, 157, 158b bis 158i VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 156 (`NOR12026579`), § 157 (`NOR40119969`, bis Juli 2010 `NOR12026580`), § 158b (`NOR12026583`), § 158c (`NOR12026584`), § 158d (`NOR40138464`, bis Juni 2012 `NOR12026585`), § 158e (`NOR40138465`, bis Juni 2012 `NOR12026586`), § 158f (`NOR12026587`), § 158g (`NOR12026588`), § 158h (`NOR12026589`), § 158i (`NOR12026590`).

* **Das Geld ist für den Geschädigten:** Der Versicherer wird nicht frei, wenn er an den Kunden zahlt, bevor dieser den Schaden ersetzt hat, außer der Geschädigte stimmt zu.
* **Reicht die Summe nicht,** bekommen mehrere Geschädigte ihren Anteil im Verhältnis ihrer Forderungen.
* **Pleite des Schädigers:** Der Geschädigte wird aus der Versicherungsleistung bezahlt, vor allen anderen Gläubigern.
* **Pflichtversicherung:** Auch wenn der Kunde seinen Schutz verloren hat, zahlt der Versicherer dem Geschädigten, aber nur bis zur gesetzlichen Mindestsumme und nur für das versicherte Risiko. Das Geld holt er sich vom Kunden zurück.
* **Vertrag zu Ende:** Gegenüber dem Geschädigten wirkt das erst einen Monat, nachdem der Versicherer es der zuständigen Behörde gemeldet hat.
* **Kein Direktanspruch nach diesem Gesetz:** Der Geschädigte klagt den Schädiger. Andere Gesetze geben ihm einen eigenen Anspruch gegen den Versicherer, etwa beim Auto.

§§ 158c bis 158i gelten nur für Versicherungen, die ein Gesetz vorschreibt (§ 158b).

## Rechtsprechung

Abfrage wie in `VersVG.Haftpflicht`.

* **OGH RS0080766** (`ECLI:AT:OGH0002:1977:RS0080766`): Auszahlung an den Kunden ist wirksam, »wenn der Dritte der Auszahlung des Schadensbetrages an den Versicherungsnehmer ausdrücklich zugestimmt hat«.
* **OGH RS0004099** (`ECLI:AT:OGH0002:1958:RS0004099`): Ohne Insolvenz muss der Geschädigte den Anspruch des Schädigers gegen den Versicherer mit einem Exekutionstitel pfänden und sich überweisen lassen.
* **OGH RS0064041** (`ECLI:AT:OGH0002:1981:RS0064041`), **7 Ob 185/25v** (`ECLI:AT:OGH0002:2025:0070OB00185.25V.1217.000`): In der Insolvenz ist die Versicherungsleistung ein Sondervermögen für den Geschädigten. Er kann den Insolvenzverwalter klagen, ohne die Forderung anzumelden. **RS0112253** (`ECLI:AT:OGH0002:1999:RS0112253`): Das galt auch schon im früheren Ausgleichsverfahren.
* **OGH RS0129731** (`ECLI:AT:OGH0002:2014:RS0129731`): Für die Rechtsschutzversicherung gilt § 157 nicht.
* **OGH RS0129255** (`ECLI:AT:OGH0002:2013:RS0129255`), **RS0080306** (`ECLI:AT:OGH0002:1967:RS0080306`): Warum der Versicherer gegenüber dem Kunden frei ist, spielt für den Geschädigten keine Rolle.
* **OGH RS0129256** (`ECLI:AT:OGH0002:2013:RS0129256`): Grenzen und Ausschlüsse des versicherten Risikos gelten auch gegen ihn. »§ 158c VersVG führt demnach nicht zu einer Erweiterung der versicherten Gefahr.« Darum zahlt der Versicherer auch bei Vorsatz des Kunden nicht (**RS0080567**, `ECLI:AT:OGH0002:1961:RS0080567`).
* **OGH RS0132719** (`ECLI:AT:OGH0002:2019:RS0132719`): Der Kunde, der den Schutz verloren hat, kann die Zahlung an den Geschädigten nicht verlangen. Das muss dieser selbst tun.
* **OGH RS0080721** (`ECLI:AT:OGH0002:1959:RS0080721`): Die Klage muss gemeldet werden, wenn sie eingebracht ist; »die vorherige Androhung genügt nicht«. Das Gericht zu nennen, reicht in der Regel (**RS0065950**, `ECLI:AT:OGH0002:1970:RS0065950`).
* **OGH RS0080757** (`ECLI:AT:OGH0002:1963:RS0080757`): Hat der Kunde selbst die Klage gemeldet, schadet das Schweigen des Geschädigten nicht. Sonst muss der Versicherer beweisen, dass er bei einer Meldung weniger gezahlt hätte (**RS0080788**, `ECLI:AT:OGH0002:1971:RS0080788`).
* **OGH RS0080462** (`ECLI:AT:OGH0002:1977:RS0080462`): Kein Rückgriff, wenn der Versicherer bei der Zahlung dem Kunden gegenüber zur Deckung verpflichtet war.
* **OGH RS0080772** (`ECLI:AT:OGH0002:1966:RS0080772`): Hat der Versicherer sich ohne Zustimmung des Kunden verglichen, kann dieser im Rückgriff alles einwenden, was er dem Geschädigten entgegenhalten konnte. Kulanz bekommt der Versicherer nicht zurück (**RS0081224**, `ECLI:AT:OGH0002:1963:RS0081224`).
* **OGH RS0034383** (`ECLI:AT:OGH0002:1978:RS0034383`): Der Rückgriff verjährt in drei Jahren, gerechnet ab dem Tag, an dem der *Geschädigte* Schaden und Schädiger kannte.
* **OGH RS0080805** (`ECLI:AT:OGH0002:1995:RS0080805`): »Ein Halterwechsel ist für den Bestand des Versicherungsvertrages ohne Bedeutung.«

## Befunde

* **Prämie nicht bezahlt, Opfer trotzdem geschützt** (`versvg_geschaedigter_pflichtversicherung`): In der Pflichtversicherung zahlt der Versicherer dem Geschädigten auch dann, aber höchstens die Mindestsumme.
* **Ohne Meldung kein Ende** (`versvg_geschaedigter_nachhaftung`): Solange der Versicherer das Ende des Vertrags nicht der Behörde meldet, haftet er dem Geschädigten weiter.
* **Außergerichtliche Forderung nicht gemeldet: keine Strafe** (`versvg_geschaedigter_verstoss`): § 158e nennt nur für die nicht gemeldete Klage und die verweigerte Auskunft eine Folge.
* **Am Ende zahlt der Kunde** (`versvg_geschaedigter_rueckgriff`): Der Versicherer, der nur wegen der Pflichtversicherung gezahlt hat, holt sich das Geld bei ihm, soweit er es dem Geschädigten wirklich schuldete.

## Auslegung

* **Anderer Versicherer:** Das Modell zieht zuerst ab, was dieser deckt, und begrenzt den Rest mit der Mindestsumme (Folgerung aus „insoweit“ in § 158c Abs 4).
* **Meldung des Geschädigten:** Beim Kunden genügt nach § 153 Abs 3 das Absenden, für den Geschädigten steht das in § 158d nicht. Das Modell zählt den Tag, an dem die Meldung ankommt.
* **Form:** Bei Versicherungsverträgen nach dem 1. Juli 2012 genügt die geschriebene Form, etwa eine E-Mail mit Namen, davor war die Schriftform nötig (§ 191c Abs 11).
* **Der Monat der Nachhaftung** endet nach dem Kalender, kein freier Tag verschiebt ihn: Niemand muss etwas tun. Andere Gesetze verlängern ihn, etwa auf zwei Monate in der Gewerbeordnung (`GewO.Immobilien117`) und drei im KHVG (`KHVG.Direktanspruch`). Beim Auto gelten §§ 158c, 158d und 158f gar nicht: Dort hat der Geschädigte vier Wochen für die Meldung an den Versicherer (§§ 24, 29 KHVG).
* **Insolvenz vor August 2010:** § 157 nannte nur den Konkurs. Der Ausgleich wurde gleich behandelt (RS0112253).
* **Verteilung:** Rechnet der Versicherer aus gutem Grund nicht mit einem weiteren Geschädigten und ist die Summe verbraucht, geht dieser leer aus. Er kann sich aber weiter an den Schädiger halten.
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

§§ 156, 158b, 158c, 158f bis 158h in dieser Gestalt seit 6. April 1959 (§ 158b seit 1993 mit § 158i), § 157 neu für Verfahren ab 1. August 2010, §§ 158d und 158e neu für Verträge nach dem 1. Juli 2012.

## Nicht modelliert

* Welche Versicherungen Pflicht sind, wie hoch die Mindestsumme ist und welche Behörde zuständig ist; das steht in anderen Gesetzen.
* Vorrang des Schmerzengeldes und der Anteil der Sozialversicherung (§ 336 ASVG).
* Kosten, die der Versicherer beim Regulieren hatte, und die Haftung mehrerer Rückgriffsschuldner.
* Unterbrechung und Hemmung der Verjährung.
* Verjährung des Anspruchs, den der Geschädigte pfändet (OGH RS0127088).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 156, 157, 158b bis 158i VersVG (Geschädigter: Zahlung, Verteilung, Insolvenz, Pflichtversicherung, Nachhaftung, Meldung, Rückgriff), OGH RS0004099, RS0129256, RS0132719, RS0080757, RS0080772, 7 Ob 185/25v | `versvg_geschaedigter_zahlung`, `versvg_geschaedigter_auftrag`, `versvg_geschaedigter_verteilung`, `versvg_geschaedigter_weg`, `versvg_geschaedigter_pflichtversicherung`, `versvg_geschaedigter_nachhaftung`, `versvg_geschaedigter_melden`, `versvg_geschaedigter_auskunft`, `versvg_geschaedigter_verstoss`, `versvg_geschaedigter_vergleich`, `versvg_geschaedigter_rueckgriff`, `versvg_geschaedigter_verjaehrung`, `versvg_geschaedigter_praemie`, `versvg_geschaedigter_verkauf`, `versvg_geschaedigter_bescheinigung`

namespace AustrianLawLean.VersVG.Geschaedigter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe formSeit2012)
open AustrianLawLean.VersVG.Praemienverzug (tageNach spaeter)
open AustrianLawLean.VersVG.Veraeusserung (Weg istVeraeusserung)

/-! ## Zahlung und Verteilung -/

/-- An wen der Versicherer zahlt. -/
inductive Empfaenger where
  /-- An den Geschädigten. -/
  | geschaedigter
  /-- An den Kunden. -/
  | kunde
  /-- An jemand anderen, dem der Kunde den Anspruch abgetreten oder verpfändet hat oder der ihn gepfändet hat. -/
  | andererGlaeubiger
  deriving DecidableEq, Repr

/-- **§ 156 Abs 1 mit OGH RS0080766:** Muss der Geschädigte diese Zahlung gegen sich gelten lassen? `befriedigt`: Der Kunde hat ihn schon bezahlt.

* @key p156/abs1/satz1
* @key p156/abs1/satz2 -/
def zahlungWirkt (befriedigt zugestimmt : Bool) (e : Empfaenger) : Bool := e = .geschaedigter || befriedigt || zugestimmt

/-- Ob der Versicherer an den Geschädigten zahlt. -/
inductive Direktzahlung where
  /-- Er darf es noch nicht ohne den Kunden. -/
  | nein
  /-- Er darf. -/
  | darf
  /-- Er muss. -/
  | muss
  deriving DecidableEq, Repr

/-- **§ 156 Abs 2:** Zahlt der Versicherer direkt an den Geschädigten? `festgestellt`: Die Forderung steht durch Vergleich, Anerkenntnis oder Urteil fest; `verstaendigt`: Er hat den Kunden vorher verständigt.

* @key p156/abs2/satz1 -/
def direktzahlung (festgestellt verstaendigt kundeVerlangt : Bool) : Direktzahlung :=
  if !festgestellt then .nein else if kundeVerlangt then .muss else if verstaendigt then .darf else .nein

/-- **§ 156 Abs 3 Satz 1:** Anteil eines Geschädigten. `alle`: Summe aller Forderungen aus dem Vorfall, auch der noch erwarteten.

* @key p156/abs3/satz1 -/
def anteil (summe alle forderung : Nat) : Nat := if alle ≤ summe then forderung else summe * forderung / alle

/-- **§ 156 Abs 3 Satz 2:** Bekommt ein bei der Verteilung übersehener Geschädigter noch etwas vom Versicherer? `verbraucht`: Die Summe ist ausgeschöpft; `entschuldigt`: Der Versicherer musste mit ihm nicht rechnen.

* @key p156/abs3/satz2 -/
def nachzueglerGeschuetzt (verbraucht entschuldigt : Bool) : Bool := !(verbraucht && entschuldigt)

/-- Wie der Geschädigte zum Geld des Versicherers kommt. -/
inductive Zugriff where
  /-- Er klagt den Versicherer selbst. -/
  | direktklage
  /-- Abgesonderte Befriedigung in der Insolvenz des Schädigers, durch Klage gegen den Insolvenzverwalter. -/
  | absonderung
  /-- Er pfändet mit seinem Exekutionstitel den Anspruch des Schädigers. -/
  | pfaendung
  /-- Er muss zuerst den Schädiger klagen. -/
  | zuerstTitel
  deriving DecidableEq, Repr

/-- **§§ 157, 158c Abs 5 mit OGH RS0004099:** Welchen Weg gibt es? `direktanspruch`: Ein anderes Gesetz oder der Vertrag gibt ihm einen eigenen Anspruch gegen den Versicherer; `insolvenz`: Über den Schädiger ist ein Insolvenzverfahren eröffnet; `titel`: Er hat ein vollstreckbares Urteil gegen ihn. Bei mehreren Wegen nennt die Funktion den einfachsten.

* @key p157/t1/satz1
* @key p158c/abs5/satz1 -/
def zugriff (direktanspruch insolvenz titel : Bool) : Zugriff :=
  if direktanspruch then .direktklage else if insolvenz then .absonderung else if titel then .pfaendung else .zuerstTitel

/-! ## Pflichtversicherung -/

/-- Ein Schaden, für den der Kunde haftet. Beträge in Cent. -/
structure Schaden where
  /-- Was der Kunde dem Geschädigten schuldet. -/
  schuld : Nat
  /-- Der Vertrag deckt dieses Risiko: keine Ausschlüsse, kein Vorsatz. -/
  imRisiko : Bool
  /-- Was der Versicherer dem Kunden dafür schuldet, ohne auf den Geschädigten zu schauen. 0, wenn er ganz frei ist, etwa wegen Prämienverzugs, oder der Vertrag schon zu Ende ist (`nochGedeckt`). -/
  gegenKunden : Nat
  /-- Vereinbarte Versicherungssumme. -/
  summe : Nat
  /-- Gesetzliche Mindestversicherungssumme. -/
  mindestsumme : Nat
  /-- Teil der Schuld, den eine andere Haftpflichtversicherung des Kunden deckt. -/
  andere : Nat
  deriving DecidableEq, Repr

/-- **§ 158b, § 158c Abs 1, 3, 4:** Bis zu welchem Betrag haftet der Versicherer für den Geschädigten? `pflicht`: Die Versicherung ist gesetzlich vorgeschrieben.

* @key p158b/t1/satz1
* @key p158c/abs1/satz1
* @key p158c/abs3/satz1
* @key p158c/abs4/satz1 -/
def haftung (pflicht : Bool) (s : Schaden) : Nat :=
  if !s.imRisiko then 0
  else max (min s.gegenKunden (min s.schuld s.summe)) (if pflicht then min (s.schuld - s.andere) (min s.mindestsumme s.summe) else 0)

/-- **§ 158c Abs 2:** Ist ein Schaden am Tag `schaden` gegenüber dem Geschädigten noch gedeckt, obwohl der Vertrag am Tag `ende` endete oder nie gültig war? `gemeldet`: Tag, an dem der Versicherer das der zuständigen Behörde gemeldet hat; `monate`: ein Monat, wenn kein anderes Gesetz mehr verlangt.

* @key p158c/abs2/satz1
* @key p158c/abs2/satz2
* @key p158c/abs2/satz3 -/
def nochGedeckt (ende : Datum) (gemeldet : Option Datum) (schaden : Datum) (monate : Nat := 1) : Bool :=
  match gemeldet with
  | none => true
  | some g => Datum.le schaden ((spaeter ende g).plusMonate monate)

/-! ## Pflichten des Geschädigten -/

/-- **§ 158d Abs 1, 2:** Hat der Geschädigte dem Versicherer rechtzeitig und in der richtigen Form gemeldet, dass er etwas verlangt? `vertrag`: Tag des Versicherungsvertrags; `klage`: Er hat geklagt; `am`: Tag der Forderung oder Klage; `eingelangt`: Tag, an dem die Meldung ankam; `unverzueglich`: ohne schuldhaftes Zögern.

* @key p158d/abs1/satz1
* @key p158d/abs2/satz1 -/
def rechtzeitigGemeldet (vertrag : Datum) (klage : Bool) (am eingelangt : Datum) (unverzueglich : Bool) (a : Abgabe) (k : Fristkalender := argKalender) : Wertung :=
  (formSeit2012 vertrag a).und
    (if klage then Wertung.ofBool (unverzueglich && Datum.le am eingelangt) else inFrist k (tageNach am 14) eingelangt)

/-- Was der Versicherer vom Geschädigten verlangt. -/
inductive Verlangen where
  /-- Eine Auskunft über den Vorfall oder die Höhe des Schadens. -/
  | auskunft
  /-- Einen Beleg. `zumutbar`: Der Geschädigte kann ihn mit vertretbarem Aufwand beschaffen. -/
  | beleg (zumutbar : Bool)
  deriving DecidableEq, Repr

/-- **§ 158d Abs 3:** Muss der Geschädigte das liefern? `noetig`: zur Feststellung des Vorfalls oder der Höhe erforderlich.

* @key p158d/abs3/satz1
* @key p158d/abs3/satz2 -/
def mussLiefern (noetig : Bool) : Verlangen → Bool
  | .auskunft => noetig
  | .beleg zumutbar => noetig && zumutbar

/-- Was der Geschädigte versäumt hat. -/
inductive Verstoss where
  /-- Die außergerichtliche Forderung nicht gemeldet. -/
  | forderung
  /-- Die Klage nicht gemeldet. `kundeHatGemeldet`: Der Kunde hat sie dem Versicherer gemeldet. -/
  | klage (kundeHatGemeldet : Bool)
  /-- Auskunft oder Beleg nicht geliefert. `gewarnt`: Der Versicherer hatte vorher ausdrücklich und in der nötigen Form (`Form.formSeit2012`) auf die Folgen hingewiesen. -/
  | auskunft (gewarnt : Bool)
  deriving DecidableEq, Repr

/-- **§ 158e Abs 1:** Haftung nach einem Versäumnis. `sonst`: was der Versicherer sonst dem Geschädigten schuldet; `beiErfuellung`: was er hätte zahlen müssen, wenn der Geschädigte alles getan hätte. Das beweist der Versicherer. Auf ein Verschulden kommt es nicht an.

* @key p158e/abs1/satz1
* @key p158e/abs1/satz2 -/
def nachVerstoss (sonst beiErfuellung : Nat) : Verstoss → Nat
  | .forderung => sonst
  | .klage kundeHatGemeldet => if kundeHatGemeldet then sonst else min sonst beiErfuellung
  | .auskunft gewarnt => if gewarnt then min sonst beiErfuellung else sonst

/-- **§ 158e Abs 2:** Haftung, wenn sich Kunde und Geschädigter ohne den Versicherer geeinigt haben. `ohneEinigung`: was er ohne sie geschuldet hätte; `unbillig`: Der Kunde konnte es nicht ohne offenbare Unbilligkeit verweigern.

* @key p158e/abs2/satz1 -/
def nachEinigung (einwilligung unbillig : Bool) (sonst ohneEinigung : Nat) : Nat :=
  if einwilligung || unbillig then sonst else min sonst ohneEinigung

/-! ## Rückgriff auf den Kunden -/

/-- **§ 158f Satz 1 mit OGH RS0080462, RS0080772:** Was der Versicherer vom Kunden zurückverlangen kann. `gegenKunden`: was er bei der Zahlung ihm gegenüber selbst schuldete; `schuld`: was der Kunde dem Geschädigten schuldete.

* @key p158f/t1/satz1 -/
def rueckgriff (gegenKunden gezahlt schuld : Nat) : Nat := min gezahlt schuld - gegenKunden

/-- **§ 158f Satz 2:** Was davon beim Kunden zu holen ist, wenn sein Vermögen nicht reicht. Zuerst bekommt der Geschädigte den Rest seiner Forderung.

* @key p158f/t1/satz2 -/
def holbar (vermoegen restDesGeschaedigten forderung : Nat) : Nat := min forderung (vermoegen - restDesGeschaedigten)

/-- **OGH RS0034383, § 1489 ABGB:** Ist der Rückgriff verjährt? Drei Jahre ab dem Tag, an dem der Geschädigte Schaden und Schädiger kannte, nicht ab der Zahlung. -/
def rueckgriffVerjaehrt (kenntnisDesGeschaedigten klage : Datum) (k : Fristkalender := argKalender) : Wertung :=
  (inFrist k (kenntnisDesGeschaedigten.plusJahre 3) klage).nicht

/-! ## Prämie, Verkauf, Bescheinigung -/

/-- **§ 158g, § 35b:** Was der Versicherer auszahlt, wenn noch fällige Prämie aus diesem Vertrag offen ist. Dem Geschädigten darf er sie nicht abziehen, dem Kunden schon (`Praemie.auszahlung`).

* @key p158g/t1/satz1 -/
def auszahlung (anGeschaedigten : Bool) (leistung offenePraemie : Nat) : Nat := if anGeschaedigten then leistung else Praemie.auszahlung leistung offenePraemie true true .kunde

/-- **§ 158h mit OGH RS0080805:** Geht die Pflichtversicherung für eine Sache, etwa ein Auto, auf den neuen Eigentümer über? `none`: Nur ein anderer verwendet und hält sie jetzt, das Eigentum bleibt. Danach gelten §§ 69 bis 72 (`VersVG.Veraeusserung`).

* @key p158h/t1/satz1 -/
def vertragGehtUeber (w : Option Weg) : Bool := w.any istVeraeusserung

/-- **§ 158i:** Genügt die Bescheinigung, die der Kunde verlangen kann?

* @key p158i/t1/satz1 -/
def bescheinigungGenuegt (nenntSumme nenntVorschrift bestaetigtSchutz : Bool) : Bool := nenntSumme && nenntVorschrift && bestaetigtSchutz

/-! ## Sätze -/

/-- **Zahlung an den Falschen:** Zahlt der Versicherer dem Kunden, bevor dieser den Geschädigten bezahlt hat, muss er dem Geschädigten noch einmal zahlen. Eine Pfändung durch andere Gläubiger schadet diesem auch nicht. -/
theorem versvg_geschaedigter_zahlung :
    zahlungWirkt false false .geschaedigter = true ∧ zahlungWirkt false false .kunde = false ∧ zahlungWirkt true false .kunde = true ∧ zahlungWirkt false true .kunde = true ∧
    zahlungWirkt false false .andererGlaeubiger = false := by decide

/-- **Direkt an den Geschädigten:** Steht die Forderung fest, darf der Versicherer das nach Verständigung des Kunden. Verlangt es der Kunde, muss er. -/
theorem versvg_geschaedigter_auftrag :
    direktzahlung true true false = .darf ∧ direktzahlung true false false = .nein ∧ direktzahlung true false true = .muss ∧ direktzahlung false true true = .nein := by decide

/-- **Verteilung:** Summe 300.000 Euro, Forderungen von 400.000 und 200.000: Jeder bekommt die Hälfte. Wer unverschuldet übersehen wurde, bekommt nichts mehr, wenn alles verteilt ist. -/
theorem versvg_geschaedigter_verteilung :
    anteil 30000000 60000000 40000000 = 20000000 ∧ anteil 30000000 60000000 20000000 = 10000000 ∧ anteil 60000000 60000000 40000000 = 40000000 ∧
    nachzueglerGeschuetzt true true = false ∧ nachzueglerGeschuetzt true false = true ∧ nachzueglerGeschuetzt false true = true := by decide

/-- **Der Weg zum Geld:** beim Auto direkt gegen den Versicherer, in der Insolvenz gegen den Verwalter, sonst mit dem Urteil gegen den Schädiger. -/
theorem versvg_geschaedigter_weg :
    zugriff true false false = .direktklage ∧ zugriff false true false = .absonderung ∧ zugriff false false true = .pfaendung ∧ zugriff false false false = .zuerstTitel ∧
    zugriff true true true = .direktklage ∧ zugriff false true true = .absonderung := by decide

/-- Beispiel: Schaden 900.000 Euro, vereinbarte Summe 1.000.000, Mindestsumme 400.000. Der Kunde hat die Prämie nicht gezahlt. -/
def beispiel : Schaden := { schuld := 90000000, imRisiko := true, gegenKunden := 0, summe := 100000000, mindestsumme := 40000000, andere := 0 }

/-- **Pflichtversicherung:** Der Geschädigte bekommt die Mindestsumme. Bei einer freiwilligen Versicherung bekommt er nichts, bei einem ausgeschlossenen Risiko auch nicht. Zahlt eine andere Versicherung, nur den Rest. Ist der Versicherer nur teilweise frei, zählt der höhere Betrag. -/
theorem versvg_geschaedigter_pflichtversicherung :
    haftung true beispiel = 40000000 ∧ haftung false beispiel = 0 ∧ haftung true { beispiel with imRisiko := false } = 0 ∧
    haftung true { beispiel with gegenKunden := 90000000 } = 90000000 ∧ haftung false { beispiel with gegenKunden := 90000000, summe := 50000000 } = 50000000 ∧
    haftung true { beispiel with gegenKunden := 70000000 } = 70000000 ∧ haftung true { beispiel with gegenKunden := 10000000 } = 40000000 ∧
    haftung false { beispiel with gegenKunden := 95000000 } = 90000000 ∧
    haftung true { beispiel with andere := 60000000 } = 30000000 ∧ haftung true { beispiel with andere := 10000000 } = 40000000 ∧ haftung true { beispiel with andere := 90000000 } = 0 ∧
    haftung true { beispiel with summe := 30000000 } = 30000000 := by decide

/-- **Nachhaftung:** Vertrag zu Ende am 5. Oktober 2026, der Behörde gemeldet am 12. Oktober: Schäden bis 12. November sind für den Geschädigten noch gedeckt. Ohne Meldung immer. -/
theorem versvg_geschaedigter_nachhaftung :
    let e : Datum := ⟨2026, 10, 5⟩
    nochGedeckt e (some ⟨2026, 10, 12⟩) ⟨2026, 11, 12⟩ = true ∧ nochGedeckt e (some ⟨2026, 10, 12⟩) ⟨2026, 11, 13⟩ = false ∧
    nochGedeckt e (some ⟨2026, 9, 1⟩) ⟨2026, 11, 5⟩ = true ∧ nochGedeckt e (some ⟨2026, 9, 1⟩) ⟨2026, 11, 6⟩ = false ∧
    nochGedeckt e none ⟨2030, 1, 1⟩ = true ∧ nochGedeckt e (some e) ⟨2026, 12, 5⟩ 2 = true ∧ nochGedeckt e (some e) ⟨2026, 12, 6⟩ 2 = false := by decide

/-- **Melden:** Forderung am 5. Oktober 2026, Meldung beim Versicherer bis 19. Oktober, eine E-Mail mit Namen genügt. Die Klage sofort, aber nicht schon vor dem Einbringen. -/
theorem versvg_geschaedigter_melden :
    let v : Datum := ⟨2020, 1, 1⟩; let t : Datum := ⟨2026, 10, 5⟩
    rechtzeitigGemeldet v false t ⟨2026, 10, 19⟩ false (.text true) = .ja ∧ rechtzeitigGemeldet v false t ⟨2026, 10, 20⟩ true (.text true) = .nein ∧
    rechtzeitigGemeldet v false ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ false (.text true) = .ja ∧
    rechtzeitigGemeldet v false t ⟨2026, 10, 6⟩ true .muendlich = .nein ∧ rechtzeitigGemeldet ⟨2012, 6, 30⟩ false t ⟨2026, 10, 6⟩ true (.text true) = .nein ∧
    rechtzeitigGemeldet ⟨2012, 7, 1⟩ false t ⟨2026, 10, 6⟩ true (.text true) = .offen ∧ rechtzeitigGemeldet ⟨2012, 7, 2⟩ false t ⟨2026, 10, 6⟩ true (.text true) = .ja ∧
    rechtzeitigGemeldet ⟨2012, 7, 1⟩ false t ⟨2026, 10, 6⟩ true .unterschrieben = .ja ∧
    rechtzeitigGemeldet v true t ⟨2026, 10, 6⟩ true (.text true) = .ja ∧ rechtzeitigGemeldet v true t t true (.text true) = .ja ∧ rechtzeitigGemeldet v true t ⟨2026, 10, 19⟩ false (.text true) = .nein ∧
    rechtzeitigGemeldet v true t ⟨2026, 10, 4⟩ true (.text true) = .nein := by decide +kernel

/-- **Auskunft:** alles, was zur Klärung nötig ist; Belege nur, wenn sie zumutbar zu beschaffen sind. -/
theorem versvg_geschaedigter_auskunft :
    mussLiefern true .auskunft = true ∧ mussLiefern false .auskunft = false ∧ mussLiefern true (.beleg true) = true ∧ mussLiefern true (.beleg false) = false ∧
    mussLiefern false (.beleg true) = false := by decide

/-- **Versäumt:** Hat der Geschädigte die Klage nicht gemeldet und hätte der Versicherer sonst nur 3.000 statt 5.000 Euro zahlen müssen, zahlt er 3.000. Nicht so, wenn der Kunde die Klage gemeldet hat. Bei der Auskunft nur nach einer Warnung. -/
theorem versvg_geschaedigter_verstoss :
    nachVerstoss 500000 300000 (.klage false) = 300000 ∧ nachVerstoss 500000 300000 (.klage true) = 500000 ∧ nachVerstoss 500000 300000 (.auskunft true) = 300000 ∧
    nachVerstoss 500000 300000 (.auskunft false) = 500000 ∧ nachVerstoss 500000 300000 .forderung = 500000 ∧ nachVerstoss 500000 900000 (.klage false) = 500000 ∧
    nachVerstoss 500000 900000 (.auskunft true) = 500000 := by decide

/-- **Einigung hinter dem Rücken des Versicherers:** Er zahlt nur, was er ohne sie geschuldet hätte. -/
theorem versvg_geschaedigter_vergleich :
    nachEinigung false false 500000 300000 = 300000 ∧ nachEinigung true false 500000 300000 = 500000 ∧ nachEinigung false true 500000 300000 = 500000 ∧
    nachEinigung false false 300000 500000 = 300000 := by decide

/-- **Rückgriff:** Der Versicherer holt sich das Gezahlte vom Kunden, aber nichts, was dieser gar nicht schuldete, und erst nach dem Geschädigten. -/
theorem versvg_geschaedigter_rueckgriff :
    rueckgriff 0 40000000 90000000 = 40000000 ∧ rueckgriff 0 500000 300000 = 300000 ∧ rueckgriff 40000000 40000000 90000000 = 0 ∧ rueckgriff 10000000 40000000 90000000 = 30000000 ∧
    holbar 60000000 50000000 40000000 = 10000000 ∧ holbar 95000000 50000000 40000000 = 40000000 ∧ holbar 30000000 50000000 40000000 = 0 := by decide

/-- **Verjährung:** Der Geschädigte kannte Schaden und Schädiger am 5. Oktober 2023. Der Rückgriff muss bis 5. Oktober 2026 eingeklagt sein, auch wenn der Versicherer erst später gezahlt hat. -/
theorem versvg_geschaedigter_verjaehrung :
    rueckgriffVerjaehrt ⟨2023, 10, 5⟩ ⟨2026, 10, 5⟩ = .nein ∧ rueckgriffVerjaehrt ⟨2023, 10, 5⟩ ⟨2026, 10, 6⟩ = .ja := by decide +kernel

/-- **Offene Prämie:** Dem Kunden zieht der Versicherer sie ab, dem Geschädigten nicht. -/
theorem versvg_geschaedigter_praemie : auszahlung true 500000 40000 = 500000 ∧ auszahlung false 500000 40000 = 460000 := by decide

/-- **Auto verkauft:** Die Haftpflichtversicherung geht auf den Käufer über. Wechselt nur der Halter, ändert sich nichts. -/
theorem versvg_geschaedigter_verkauf :
    vertragGehtUeber (some .kauf) = true ∧ vertragGehtUeber (some .schenkung) = true ∧ vertragGehtUeber none = false ∧ vertragGehtUeber (some .erbschaft) = false := by decide

/-- **Bescheinigung:** mit Summe, Vorschrift und der Bestätigung, dass der Schutz ihr entspricht. -/
theorem versvg_geschaedigter_bescheinigung :
    bescheinigungGenuegt true true true = true ∧ bescheinigungGenuegt false true true = false ∧ bescheinigungGenuegt true false true = false ∧ bescheinigungGenuegt true true false = false := by decide

end AustrianLawLean.VersVG.Geschaedigter
