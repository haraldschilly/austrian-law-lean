import AustrianLawLean.VersVG.Veraeusserung
import AustrianLawLean.VersVG.Praemienverzug
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Haftpflichtversicherung: Umfang und Zahlung (§§ 149 bis 152, 154, 155 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 149 (`NOR12026572`), § 150 (`NOR12026573`), § 151 (`NOR12026574`), § 152 (`NOR12026575`), § 154 (`NOR12037694`, bis 1994 `NOR12026577`), § 155 (`NOR12026578`).

* **Wofür der Versicherer da ist:** Verlangt jemand vom Kunden Schadenersatz, wehrt der Versicherer die Forderung ab oder zahlt sie. Das gilt auch für unberechtigte Forderungen, wenn der Vertrag einen solchen Schaden deckt.
* **Kosten der Abwehr:** Nötige Kosten sind mitversichert. Lässt der Versicherer prozessieren, zahlt er die Kosten dieses Prozesses auch über die Versicherungssumme hinaus.
* **Strafverfahren:** Verteidigungskosten nur, wenn der Versicherer die Verteidigung angewiesen hat.
* **Betrieb:** Mitversichert sind nach dem Gesetz Vertreter und wer den Betrieb leitet oder beaufsichtigt. Wird das ganze Unternehmen verkauft oder verpachtet, geht der Vertrag mit.
* **Absicht:** Wer den Schaden widerrechtlich will oder in Kauf nimmt, ist nicht versichert. Grobe Fahrlässigkeit ist nach dem Gesetz gedeckt.
* **Zahlung:** Binnen zwei Wochen, nachdem der Geschädigte bezahlt wurde oder sein Anspruch durch Urteil, Vergleich oder Anerkenntnis feststeht.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 149 bis 158i (Justiz, VwGH, VfGH) und Suche in den Entscheidungstexten nach jedem Paragraphen.

* **OGH RS0080013** (`ECLI:AT:OGH0002:1971:RS0080013`): Es genügt, dass ein Dritter Schadenersatz fordert, »ohne dass es darauf ankommt, ob diese Forderung berechtigt ist«.
* **OGH RS0080086** (`ECLI:AT:OGH0002:1992:RS0080086`): Der Anspruch auf Schutz entsteht und wird fällig, sobald der Kunde »ernstlich in Anspruch genommen wird«. Von da an läuft auch die Verjährung nach § 12.
* **OGH RS0131238** (`ECLI:AT:OGH0002:2017:RS0131238`): »Nur ein Zahlungsurteil ist ein rechtskräftiges Urteil im Sinn des § 154 Abs 1 VersVG.« Ausnahme: das Urteil im Prüfungsprozess der Insolvenz, **RS0130000** (`ECLI:AT:OGH0002:2015:RS0130000`).
* **OGH RS0130422** (`ECLI:AT:OGH0002:2015:RS0130422`): »Nur das konstitutive, nicht aber das deklarative Anerkenntnis« zählt, für die Zahlungsfrist und für das Verbot anzuerkennen.
* **OGH RS0128613** (`ECLI:AT:OGH0002:2013:RS0128613`): Vergleicht sich der Kunde ohne Einwilligung, braucht der Versicherer »nur für den Betrag einzustehen, der unabhängig von dem Vergleich oder dem Anerkenntnis geschuldet worden wäre«. Anders, wenn die Weigerung offenbar unbillig gewesen wäre.
* **OGH RS0080690** (`ECLI:AT:OGH0002:1977:RS0080690`): Offenbar unbillig ist die Weigerung in der Regel nur, wenn die Forderung offenbar begründet ist und zusätzlich soziale oder Pietätsgründe auf der Seite des Geschädigten drängen. Beim Rechtsanwalt, der seinem Klienten zweifelsfrei haftet, genügen schon die besonderen Berufspflichten (**RS0080688**, `ECLI:AT:OGH0002:1989:RS0080688`, **RS0038791**, `ECLI:AT:OGH0002:1991:RS0038791`).
* **OGH RS0080453** (`ECLI:AT:OGH0002:1994:RS0080453`), **7 Ob 168/23s** (`ECLI:AT:OGH0002:2024:0070OB00168.23S.0417.000`): Hat der Versicherer den Schutz zu Unrecht abgelehnt, darf der Kunde sich selbst vergleichen oder anerkennen. Er haftet nur, wenn er dabei vorsätzlich oder grob fahrlässig zu Lasten des Versicherers vorgeht (**RS0081076**, `ECLI:AT:OGH0002:1975:RS0081076`). Dass er gedeckte Ansprüche befriedigt hat, muss er weiter beweisen.
* **OGH RS0132326** (`ECLI:AT:OGH0002:2018:RS0132326`): Kosten zahlt der Versicherer nur für die Abwehr von Ansprüchen, die unter das versicherte Risiko fallen.
* **OGH RS0121097** (`ECLI:AT:OGH0002:2006:RS0121097`): Wird dem Kunden der Streit verkündet, zahlt der Versicherer auch die Kosten der Nebenintervention.
* **OGH RS0081087** (`ECLI:AT:OGH0002:1984:RS0081087`): Kosten sind vorzuschießen, wenn nötig »nicht nur einmal, sondern auch mehrmals«.
* **OGH RS0133618** (`ECLI:AT:OGH0002:2021:RS0133618`): Für die Mitversicherung als Aufseher »genügt eine Weisungsbefugnis im Einzelfall«.
* **OGH RS0109855** (`ECLI:AT:OGH0002:1998:RS0109855`): Der Vertrag geht nur mit, wenn ein lebendes Unternehmen als Ganzes übertragen wird, nicht bei Gesamtrechtsnachfolge und nicht bei bloßen Teilen. Es zählt die tatsächliche Übernahme, auch wenn das Geschäft unwirksam war (**RS0109854**, `ECLI:AT:OGH0002:1998:RS0109854`). Schäden davor gehören zum früheren Inhaber (**RS0125495**, `ECLI:AT:OGH0002:2009:RS0125495`).
* **OGH RS0081689** (`ECLI:AT:OGH0002:1992:RS0081689`): »Bewusste Fahrlässigkeit reicht dazu nicht aus.« Der Vorsatz muss auch die Folgen erfassen (**RS0080556**, `ECLI:AT:OGH0002:1983:RS0080556`), beweisen muss ihn der Versicherer (**RS0080559**, `ECLI:AT:OGH0002:1974:RS0080559`).
* **OGH RS0080553** (`ECLI:AT:OGH0002:1983:RS0080553`): Der Vorsatz des mitversicherten Lenkers schadet dem Halter nicht.
* **OGH RS0120061** (`ECLI:AT:OGH0002:2005:RS0120061`): § 152 darf im Vertrag zu Lasten des Kunden verschärft werden. **7 Ob 2/26h** (`ECLI:AT:OGH0002:2026:0070OB00002.26H.0818.000`): Nach Art 7.2.1 AHVB muss sich der Vorsatz nur auf den Verstoß gegen eine Verhaltenspflicht beziehen, nicht auf die Folgen. Der Schaden muss aber »mit Wahrscheinlichkeit erwartet werden« und in Kauf genommen sein.
* **OGH RS0126282** (`ECLI:AT:OGH0002:2010:RS0126282`): Reicht die Summe nicht, haben einmalige Beträge »Vorrang«, Renten kommen danach. **RS0058410** (`ECLI:AT:OGH0002:1978:RS0058410`): Für den Teil der Summe über der Mindestversicherungssumme gilt dieser Vorrang nicht.
* **OGH 7 Ob 94/24k** (`ECLI:AT:OGH0002:2024:0070OB00094.24K.0828.000`): Welcher Zeitpunkt in die Vertragszeit fallen muss, etwa der Fehler oder der Eintritt des Schadens, darf der Vertrag festlegen.

## Befunde

* **Auch Unsinn wird abgewehrt** (`versvg_haftpflicht_schutz`): Der Versicherer muss schon bei einer ernsten, aber falschen Forderung tätig werden. Geld fließt erst, wenn sie feststeht.
* **Mehr als die Summe** (`versvg_haftpflicht_ueber_der_summe`): Was ein vom Versicherer gewollter Prozess kostet, kommt zur Versicherungssumme dazu.
* **Selbst zahlen, selbst anerkennen** (`versvg_haftpflicht_eigenmacht`): Eine Klausel, die den Schutz nimmt, weil der Kunde den Geschädigten ohne Erlaubnis bezahlt hat, ist seit 1995 unwirksam. Eine solche Klausel für das Anerkenntnis gilt, außer die Weigerung wäre offenbar unbillig gewesen oder der Versicherer hatte den Schutz zu Unrecht abgelehnt.
* **Bezahlt heißt nicht ersetzt** (`versvg_haftpflicht_vergleich`): Auch wenn der Schutz bleibt, ersetzt der Versicherer nur, was der Kunde wirklich geschuldet hat.

## Auslegung

* **Beginn der zwei Wochen:** Gerechnet ab dem Tag der Befriedigung, der Rechtskraft, des Vergleichs oder des Anerkenntnisses, bei Kosten ab dem Tag, an dem die Abrechnung beim Versicherer ankam. Ein freier Tag am Ende verschiebt die Frist wie sonst im Zivilrecht.
* **Ein Verstoß gegen das Verbot anzuerkennen** ist eine Obliegenheitsverletzung. Zur Leistungsfreiheit kommt es darum nur nach § 6 Abs 3 (`VersVG.Obliegenheit`), nicht bei leichter Fahrlässigkeit.
* **Vorsatz eines anderen:** RS0080553 entscheidet nur, dass der Vorsatz eines Mitversicherten dem Kunden nicht schadet. Ob der Vorsatz des Kunden dem Mitversicherten schadet oder der eines Mitversicherten einem anderen: `offen`.
* **Übergang des Vertrags:** § 151 Abs 2 regelt nur den Erwerb durch ein Rechtsgeschäft und die Pacht des ganzen Unternehmens (RS0109855). Für Erbschaft, Verschmelzung und den Kauf bloßer Teile sagt er nichts: `nichtGeregelt`. Der Erbe etwa tritt nach dem Erbrecht in den Vertrag ein.
* **Zu Unrecht abgelehnt und schlecht verglichen:** Handelt der Kunde dabei vorsätzlich oder grob fahrlässig, rechnet das Modell nur mit dem, was er wirklich schuldete (Folgerung aus RS0081076). Ist das Verschulden nicht geklärt, nennt es den kleinsten und den größten möglichen Betrag.
* **Rente und einmaliger Betrag:** Das Modell fragt, ob der Vorrang gilt, und rechnet beide Fälle.
* **Übergangsrecht:** Das Verbot der Klausel über die Zahlung gilt seit 1. Jänner 1995, auch für ältere Verträge: § 191b Abs 2 nimmt § 154 nicht aus. Es zählt der Tag der Zahlung oder des Anerkenntnisses (Folgerung).
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

§§ 149 bis 152 und 155 seit 6. April 1959 unverändert, § 154 Abs 2 neu seit 1. Jänner 1995.

## Nicht modelliert

* Welche Schäden ein bestimmter Vertrag deckt, Serienschäden und mehrere Versicherer nebeneinander.
* Wann eine Forderung ernst, ein Aufwand geboten oder eine Weigerung unbillig ist; die Funktionen fragen danach.
* Wer für eine Gesellschaft vorsätzlich handelt.
* Kapitalwert einer Rente (§ 155 Abs 1): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 149 bis 152, 154, 155 VersVG (Haftpflichtversicherung: Schutz, Kosten, Betrieb, Absicht, Zahlung, Rente), OGH RS0080086, RS0131238, RS0130422, RS0128613, RS0126282, 7 Ob 168/23s | `versvg_haftpflicht_schutz`, `versvg_haftpflicht_fertig`, `versvg_haftpflicht_frist`, `versvg_haftpflicht_kosten`, `versvg_haftpflicht_ueber_der_summe`, `versvg_haftpflicht_sicherheit`, `versvg_haftpflicht_betrieb`, `versvg_haftpflicht_uebernahme`, `versvg_haftpflicht_absicht`, `versvg_haftpflicht_eigenmacht`, `versvg_haftpflicht_vergleich`, `versvg_haftpflicht_rente`

namespace AustrianLawLean.VersVG.Haftpflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Praemienverzug (tageNach)
open AustrianLawLean.VersVG.Veraeusserung (Weg)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Beträge -/

/-- Ein Betrag in Cent, oder die Grenzen, zwischen denen er liegt, wenn eine Rechtsfrage offen ist. -/
inductive Betrag where
  /-- Der Betrag steht fest. -/
  | fest (cent : Nat)
  /-- Er ist nicht entschieden, liegt aber zwischen diesen Grenzen. -/
  | offen (mindestens hoechstens : Nat)
  deriving DecidableEq, Repr

/-- Zwei Lesarten mit den Ergebnissen `a` und `b`, `a` nicht größer als `b`. -/
def Betrag.lesarten (a b : Nat) : Betrag := if a = b then .fest a else .offen a b

/-! ## Was der Versicherer schuldet -/

/-- Wodurch die Forderung des Geschädigten erledigt oder geklärt ist. -/
inductive Klaerung where
  /-- Der Kunde hat ihn bezahlt. -/
  | bezahlt
  /-- Rechtskräftiges Urteil auf Zahlung, auch ein Versäumungsurteil. -/
  | zahlungsurteil
  /-- Rechtskräftiges Urteil, das die Haftung nur feststellt. -/
  | feststellungsurteil
  /-- Urteil im Prüfungsprozess der Insolvenz. -/
  | pruefungsprozess
  /-- Vergleich. -/
  | vergleich
  /-- Der Kunde oder sein Insolvenzverwalter erkennt die Forderung verbindlich an. -/
  | anerkenntnis
  /-- Der Kunde sagt nur, dass er schuld ist, ohne sich zu verpflichten. -/
  | schuldEingestanden
  deriving DecidableEq, Repr

/-- **§ 154 Abs 1 Satz 1 mit OGH RS0131238, RS0130000, RS0130422:** Steht damit fest, dass der Versicherer Geld zahlen muss?

* @key p154/abs1/satz1 -/
def stehtFest : Klaerung → Bool
  | .bezahlt | .zahlungsurteil | .pruefungsprozess | .vergleich | .anerkenntnis => true
  | .feststellungsurteil | .schuldEingestanden => false

/-- Was der Kunde vom Versicherer verlangen kann. -/
inductive Schutz where
  /-- Nichts. -/
  | keiner
  /-- Der Versicherer muss die Forderung abwehren oder den Kunden von ihr befreien. -/
  | abwehrOderBefreiung
  /-- Er muss zahlen. -/
  | zahlung
  deriving DecidableEq, Repr

/-- **§ 149 mit OGH RS0080013, RS0080086:** Was schuldet der Versicherer? `gedeckt`: Der Vertrag umfasst einen solchen Anspruch; `von`, `bis`: Vertragszeit; `ereignis`: Tag der Tatsache, auf die der Vertrag abstellt; `gefordert`: Der Dritte fordert ernstlich Schadenersatz.

* @key p149/t1/satz1 -/
def schutz (gedeckt : Bool) (von bis ereignis : Datum) (gefordert : Bool) (k : Option Klaerung) : Schutz :=
  if !(gedeckt && Datum.le von ereignis && Datum.le ereignis bis) then .keiner
  else if k.any stehtFest then .zahlung
  else if gefordert then .abwehrOderBefreiung else .keiner

/-- **§ 154 Abs 1:** Hat der Versicherer rechtzeitig gezahlt? `ab`: Tag, an dem die Forderung bezahlt wurde oder feststand; bei Kosten der Tag, an dem ihm die Abrechnung mitgeteilt wurde.

* @key p154/abs1/satz1
* @key p154/abs1/satz2 -/
def rechtzeitigGezahlt (ab zahlung : Datum) (k : Fristkalender := argKalender) : Wertung := inFrist k (tageNach ab 14) zahlung

/-! ## Kosten -/

/-- Kosten, die der Kunde wegen der Forderung hat. -/
inductive Kosten where
  /-- Abwehr der Forderung, vor Gericht oder außerhalb, auch als Nebenintervenient. -/
  | abwehr
  /-- Verteidigung in einem Strafverfahren wegen der Tat. `weisung`: Der Versicherer hat sie angewiesen. -/
  | strafverteidigung (weisung : Bool)
  deriving DecidableEq, Repr

/-- **§ 150 Abs 1:** Muss der Versicherer diese Kosten tragen und auf Verlangen vorschießen? `gedeckt`: Der abgewehrte Anspruch fällt unter das versicherte Risiko; `geboten`: Der Aufwand war nach den Umständen nötig. Ob die Forderung berechtigt war, spielt keine Rolle.

* @key p150/abs1/satz1
* @key p150/abs1/satz2
* @key p150/abs1/satz3
* @key p150/abs1/satz4 -/
def traegtKosten (gedeckt geboten : Bool) : Kosten → Bool
  | .abwehr => gedeckt && geboten
  | .strafverteidigung weisung => gedeckt && weisung

/-- Was für einen Schadenfall anfällt, nur soweit gedeckt. Beträge in Cent. -/
structure Posten where
  /-- Schadenersatz an den Dritten. -/
  schadenersatz : Nat
  /-- Kosten der Abwehr, die nicht auf den Versicherer zurückgehen. -/
  abwehr : Nat
  /-- Kosten eines Prozesses, den der Versicherer veranlasst hat. -/
  prozess : Nat
  /-- Kosten der Strafverteidigung auf Weisung des Versicherers. -/
  strafverteidigung : Nat
  /-- Zinsen an den Dritten, weil der Versicherer die Zahlung verzögert hat. -/
  zinsen : Nat
  deriving DecidableEq, Repr

/-- Was die Summe übersteigen darf. -/
def Posten.zusaetzlich (p : Posten) : Nat := p.prozess + p.strafverteidigung + p.zinsen

/-- **§ 150 Abs 2:** Was der Versicherer insgesamt zahlt. `summe`: Versicherungssumme; `none`: keine vereinbart.

* @key p150/abs2/satz1
* @key p150/abs2/satz2 -/
def zahlt (summe : Option Nat) (p : Posten) : Nat :=
  let gewoehnlich := p.schadenersatz + p.abwehr
  (summe.elim gewoehnlich (min gewoehnlich)) + p.zusaetzlich

/-- **§ 150 Abs 3:** Sicherheit, die der Versicherer auf Verlangen des Kunden stellen muss, damit nicht vollstreckt wird. `darfAbwenden`: Das Gericht erlaubt, die Vollstreckung so abzuwenden; `zusaetzlich`: was er über die Summe hinaus zahlen müsste; `anerkannt`: Er hat den Anspruch des Dritten gegenüber dem Kunden als begründet anerkannt.

* @key p150/abs3/satz1
* @key p150/abs3/satz2
* @key p150/abs3/satz3 -/
def sicherheit (darfAbwenden anerkannt : Bool) (betrag : Nat) (summe : Option Nat) (zusaetzlich : Nat) : Nat :=
  if !darfAbwenden || anerkannt then 0 else summe.elim betrag fun s => min betrag (s + zusaetzlich)

/-! ## Versicherung eines Betriebs -/

/-- Wer im Betrieb den Schaden verursacht hat. -/
inductive Person where
  /-- Vertreter des Kunden. -/
  | vertreter
  /-- Zur Leitung oder Aufsicht angestellt, für den ganzen Betrieb oder einen Teil; Weisungsbefugnis im Einzelfall genügt. -/
  | aufsicht
  /-- Andere Mitarbeiter. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 151 Abs 1:** Ist die eigene Haftung dieser Person mitversichert? `erweitert`: Der Vertrag schließt auch die anderen Mitarbeiter ein.

* @key p151/abs1/satz1
* @key p151/abs1/satz2 -/
def mitversichert (erweitert : Bool) (p : Person) : Bool := p ≠ .andere || erweitert

/-- Wie jemand ein Unternehmen übernimmt. -/
inductive Uebernahme where
  /-- Er erwirbt es. -/
  | erwerb (w : Weg)
  /-- Pacht, Fruchtgenuss oder Ähnliches, für die Dauer dieses Rechts. -/
  | pacht
  deriving DecidableEq, Repr

/-- Geht ein Vertrag bei diesem Erwerb nach den Regeln über die Veräußerung mit? Erbschaft und Verschmelzung regeln sie nicht. Wechseln nur die GmbH-Anteile, bleibt der Kunde derselbe. -/
def beiErwerb : Weg → Ausgang
  | .kauf | .schenkung | .einbringung | .versteigerung => .besteht
  | .erbschaft | .verschmelzung => .nichtGeregelt
  | .gmbhAnteile => .ausgeschlossen

/-- **§ 151 Abs 2 mit OGH RS0109855:** Geht der Vertrag nach dieser Bestimmung auf den Übernehmer über? `ganzes`: Es wird ein lebendes Unternehmen als Ganzes übertragen. `nichtGeregelt`: Es entscheiden andere Vorschriften. Danach gelten §§ 69 bis 71 (`VersVG.Veraeusserung`).

* @key p151/abs2/satz1
* @key p151/abs2/satz2 -/
def vertragGehtUeber (ganzes : Bool) (u : Uebernahme) : Ausgang :=
  match u with
  | .erwerb .gmbhAnteile => .ausgeschlossen
  | .erwerb w => if ganzes then beiErwerb w else .nichtGeregelt
  | .pacht => if ganzes then .besteht else .nichtGeregelt

/-! ## Absicht -/

/-- Wie der Schaden entstand. -/
structure Tat where
  /-- Gegen das Recht. Notwehr etwa ist es nicht. -/
  widerrechtlich : Bool
  /-- Der Täter hat den Schaden und seine Folgen gewollt oder in Kauf genommen. Bewusste Fahrlässigkeit genügt nicht. Das muss der Versicherer beweisen. -/
  gewollt : Bool
  deriving DecidableEq, Repr

/-- Kunde oder Mitversicherter. -/
inductive Versicherter where
  /-- Der Kunde, der den Vertrag geschlossen hat. -/
  | kunde
  /-- Eine mitversicherte Person. -/
  | mitversicherter
  deriving DecidableEq, Repr

/-- Wer den Schaden absichtlich verursacht hat, aus der Sicht der Person, die Schutz verlangt. -/
inductive Taeter where
  /-- Sie selbst. -/
  | selbst
  /-- Jemand anderer, der mitversichert ist. -/
  | andererMitversicherter
  /-- Der Kunde, wenn sie nicht selbst der Kunde ist, oder ein zweiter Kunde desselben Vertrags. -/
  | andererKunde
  deriving DecidableEq, Repr

/-- **§ 152 mit OGH RS0080553:** Ist der Versicherer gegenüber `wer` frei, weil `taeter` den Schaden absichtlich verursacht hat? Bei verschiedenen Personen ist nur entschieden, dass der Vorsatz des Mitversicherten dem Kunden nicht schadet.

* @key p152/t1/satz1 -/
def freiWegenAbsicht (t : Tat) (taeter : Taeter) (wer : Versicherter) : Wertung :=
  if !(t.widerrechtlich && t.gewollt) then .nein
  else if taeter = .selbst then .ja
  else if taeter = .andererMitversicherter && wer = .kunde then .nein else .offen

/-! ## Zahlen oder anerkennen ohne den Versicherer -/

/-- Was der Kunde ohne Einwilligung des Versicherers getan hat. -/
inductive Eigenmacht where
  /-- Den Geschädigten bezahlt. -/
  | bezahlt
  /-- Die Forderung verbindlich anerkannt oder sich darüber verglichen. -/
  | anerkannt
  deriving DecidableEq, Repr

/-- **§ 154 Abs 2:** Greift eine Klausel, die den Versicherer deswegen befreit? `tag`: Tag der Zahlung oder des Anerkenntnisses; `unbillig`: Der Kunde konnte es nicht ohne offenbare Unbilligkeit verweigern, das muss er beweisen (OGH RS0080573); `zuUnrechtAbgelehnt`: Der Versicherer hatte den Schutz schon zu Unrecht abgelehnt. Greift sie, entscheidet noch § 6 Abs 3 (`Obliegenheit.folge`).

* @key p154/abs2/satz1
* @key p154/abs2/satz2 -/
def klauselGreift (e : Eigenmacht) (tag : Datum) (unbillig zuUnrechtAbgelehnt : Bool) : Bool :=
  !unbillig && !zuUnrechtAbgelehnt && (e = .anerkannt || Datum.lt tag ⟨1995, 1, 1⟩)

/-- **OGH RS0128613, RS0080453, RS0081076:** Wie viel davon muss der Versicherer gelten lassen, wenn der Schutz bleibt? `vereinbart`: was der Kunde für gedeckte Ansprüche gezahlt oder versprochen hat, das beweist er; `geschuldet`: was er ohne Vergleich und Anerkenntnis schuldete; `abgelehnt`: `none`, wenn der Versicherer den Schutz nicht zu Unrecht abgelehnt hat, sonst ob der Kunde dann vorsätzlich oder grob fahrlässig zu Lasten des Versicherers gehandelt hat. -/
def giltGegenVersicherer (einwilligung unbillig : Bool) (abgelehnt : Option Wertung) (vereinbart geschuldet : Nat) : Betrag :=
  let nurGeschuldet := min vereinbart geschuldet
  if einwilligung || unbillig then .fest vereinbart
  else match abgelehnt with
    | none | some .ja => .fest nurGeschuldet
    | some .nein => .fest vereinbart
    | some .offen => .lesarten nurGeschuldet vereinbart

/-! ## Rente -/

/-- **§ 155 Abs 1 mit OGH RS0126282, RS0058410:** Was von der Summe für die Rente eines Geschädigten bleibt. `kapital`: seine einmaligen Beträge; `rentenwert`: Kapitalwert der Rente; `vorrang`: Die einmaligen Beträge gehen vor, so jedenfalls bei der Mindestversicherungssumme. Sonst wird im Verhältnis geteilt. -/
def fuerRente (vorrang : Bool) (summe kapital rentenwert : Nat) : Nat :=
  if kapital + rentenwert ≤ summe then rentenwert
  else if vorrang then summe - kapital else summe * rentenwert / (kapital + rentenwert)

/-- **§ 155 Abs 1:** Rente, die der Versicherer zahlt, je Monat. `deckung`: was von der Summe für sie bleibt.

* @key p155/abs1/satz1 -/
def rente (monatlich rentenwert deckung : Nat) : Nat := if rentenwert ≤ deckung then monatlich else monatlich * deckung / rentenwert

/-- **§ 155 Abs 2:** Muss der Versicherer auch Sicherheit für die Rente leisten? Nur wenn der Kunde sie nach dem Gesetz schuldet, nicht bloß nach einer Vereinbarung.

* @key p155/abs2/satz1 -/
def sicherheitFuerRente (renteGedeckt kraftGesetzes : Bool) : Bool := renteGedeckt && kraftGesetzes

/-! ## Sätze -/

/-- **Schutz:** Schon eine ernste Forderung genügt, auch eine falsche. Geld gibt es, wenn sie feststeht. Der Schaden muss in die Vertragszeit fallen. -/
theorem versvg_haftpflicht_schutz :
    let v : Datum := ⟨2026, 1, 1⟩; let b : Datum := ⟨2026, 12, 31⟩; let e : Datum := ⟨2026, 5, 4⟩
    schutz true v b e true none = .abwehrOderBefreiung ∧ schutz true v b e false none = .keiner ∧ schutz true v b e true (some .zahlungsurteil) = .zahlung ∧
    schutz true v b e true (some .feststellungsurteil) = .abwehrOderBefreiung ∧ schutz false v b e true (some .zahlungsurteil) = .keiner ∧
    schutz true v b v true none = .abwehrOderBefreiung ∧ schutz true v b b true none = .abwehrOderBefreiung ∧
    schutz true v b ⟨2025, 12, 31⟩ true none = .keiner ∧ schutz true v b ⟨2027, 1, 1⟩ true none = .keiner := by decide

/-- **Wann die Forderung feststeht:** durch Zahlung, Zahlungsurteil, Vergleich oder verbindliches Anerkenntnis. „Ich bin schuld“ genügt nicht. -/
theorem versvg_haftpflicht_fertig :
    stehtFest .bezahlt = true ∧ stehtFest .zahlungsurteil = true ∧ stehtFest .vergleich = true ∧ stehtFest .anerkenntnis = true ∧
    stehtFest .pruefungsprozess = true ∧ stehtFest .feststellungsurteil = false ∧ stehtFest .schuldEingestanden = false := by decide

/-- **Zwei Wochen:** Urteil rechtskräftig am Dienstag, 6. Oktober 2026, Zahlung bis 20. Oktober. Endet die Frist am Sonntag, reicht der Montag. -/
theorem versvg_haftpflicht_frist :
    rechtzeitigGezahlt ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ = .ja ∧ rechtzeitigGezahlt ⟨2026, 10, 6⟩ ⟨2026, 10, 21⟩ = .nein ∧
    rechtzeitigGezahlt ⟨2026, 10, 4⟩ ⟨2026, 10, 19⟩ = .ja ∧ rechtzeitigGezahlt ⟨2026, 10, 4⟩ ⟨2026, 10, 20⟩ = .nein := by decide +kernel

/-- **Kosten:** Nötige Abwehr zahlt der Versicherer, den Strafverteidiger nur auf seine Weisung. -/
theorem versvg_haftpflicht_kosten :
    traegtKosten true true .abwehr = true ∧ traegtKosten true false .abwehr = false ∧ traegtKosten false true .abwehr = false ∧
    traegtKosten true true (.strafverteidigung false) = false ∧ traegtKosten true false (.strafverteidigung true) = true ∧
    traegtKosten false true (.strafverteidigung true) = false := by decide

/-- **Über der Summe:** Summe 100.000 Euro, Schaden 95.000, eigene Abwehrkosten 10.000: zusammen höchstens 100.000. Prozesskosten von 20.000, die der Versicherer veranlasst hat, kommen dazu, ebenso Strafverteidigung auf Weisung und Zinsen durch sein Zögern. -/
theorem versvg_haftpflicht_ueber_der_summe :
    zahlt (some 10000000) ⟨9500000, 1000000, 0, 0, 0⟩ = 10000000 ∧ zahlt (some 10000000) ⟨9500000, 1000000, 2000000, 0, 0⟩ = 12000000 ∧
    zahlt (some 10000000) ⟨9500000, 1000000, 2000000, 300000, 40000⟩ = 12340000 ∧ zahlt none ⟨9500000, 1000000, 0, 0, 0⟩ = 10500000 ∧
    zahlt (some 10000000) ⟨5000000, 1000000, 0, 0, 0⟩ = 6000000 := by decide

/-- **Sicherheit:** bis zur Summe und dem, was darüber geschuldet ist. Hat der Versicherer den Anspruch anerkannt, muss er zahlen statt sicherstellen. -/
theorem versvg_haftpflicht_sicherheit :
    sicherheit true false 12000000 (some 10000000) 0 = 10000000 ∧ sicherheit true false 12000000 (some 10000000) 1500000 = 11500000 ∧
    sicherheit true false 5000000 (some 10000000) 0 = 5000000 ∧ sicherheit true false 12000000 none 0 = 12000000 ∧
    sicherheit true true 5000000 (some 10000000) 0 = 0 ∧ sicherheit false false 5000000 (some 10000000) 0 = 0 := by decide

/-- **Betrieb:** Vertreter und Aufsicht sind nach dem Gesetz mitversichert, andere Mitarbeiter nur nach dem Vertrag. -/
theorem versvg_haftpflicht_betrieb :
    mitversichert false .vertreter = true ∧ mitversichert false .aufsicht = true ∧ mitversichert false .andere = false ∧ mitversichert true .andere = true := by decide

/-- **Übernahme:** Beim Kauf und bei der Pacht des ganzen Unternehmens geht der Vertrag mit, bei Teilen, einer Erbschaft oder einer Verschmelzung sagt diese Regel nichts. Wechseln nur die GmbH-Anteile, bleibt der Vertrag bei der GmbH. -/
theorem versvg_haftpflicht_uebernahme :
    vertragGehtUeber true (.erwerb .kauf) = .besteht ∧ vertragGehtUeber true .pacht = .besteht ∧ vertragGehtUeber false (.erwerb .kauf) = .nichtGeregelt ∧
    vertragGehtUeber false .pacht = .nichtGeregelt ∧ vertragGehtUeber true (.erwerb .erbschaft) = .nichtGeregelt ∧ vertragGehtUeber true (.erwerb .verschmelzung) = .nichtGeregelt ∧
    vertragGehtUeber true (.erwerb .gmbhAnteile) = .ausgeschlossen ∧ vertragGehtUeber false (.erwerb .gmbhAnteile) = .ausgeschlossen ∧
    vertragGehtUeber true (.erwerb .schenkung) = .besteht ∧ vertragGehtUeber true (.erwerb .einbringung) = .besteht ∧ vertragGehtUeber true (.erwerb .versteigerung) = .besteht := by decide

/-- **Absicht:** Wer den Schaden widerrechtlich will, hat keinen Schutz. Dem Kunden schadet der Vorsatz eines Mitversicherten nicht. Umgekehrt und zwischen zwei Mitversicherten ist es offen. -/
theorem versvg_haftpflicht_absicht :
    freiWegenAbsicht ⟨true, true⟩ .selbst .kunde = .ja ∧ freiWegenAbsicht ⟨true, false⟩ .selbst .kunde = .nein ∧ freiWegenAbsicht ⟨false, true⟩ .selbst .kunde = .nein ∧
    freiWegenAbsicht ⟨true, true⟩ .andererMitversicherter .kunde = .nein ∧ freiWegenAbsicht ⟨true, true⟩ .selbst .mitversicherter = .ja ∧
    freiWegenAbsicht ⟨true, true⟩ .andererMitversicherter .mitversicherter = .offen ∧ freiWegenAbsicht ⟨true, true⟩ .andererKunde .mitversicherter = .offen ∧
    freiWegenAbsicht ⟨true, true⟩ .andererKunde .kunde = .offen := by decide

/-- **Eigenmächtig:** Seit 1995 kostet die bloße Zahlung den Schutz nie. Das Anerkenntnis kann ihn kosten, außer die Weigerung war offenbar unbillig oder der Versicherer hatte zu Unrecht abgelehnt. -/
theorem versvg_haftpflicht_eigenmacht :
    let h : Datum := ⟨2026, 5, 4⟩
    klauselGreift .bezahlt h false false = false ∧ klauselGreift .anerkannt h false false = true ∧ klauselGreift .anerkannt h true false = false ∧
    klauselGreift .anerkannt h false true = false ∧ klauselGreift .bezahlt ⟨1994, 12, 31⟩ false false = true ∧ klauselGreift .bezahlt ⟨1995, 1, 1⟩ false false = false ∧
    klauselGreift .bezahlt ⟨1994, 12, 31⟩ true false = false := by decide

/-- **Vergleich ohne Einwilligung:** Der Kunde verspricht 8.000 Euro, schuldet aber nur 5.000. Der Versicherer zahlt 5.000. Hat er den Schutz zu Unrecht abgelehnt, zahlt er 8.000, außer der Kunde hat grob fahrlässig zu viel versprochen. -/
theorem versvg_haftpflicht_vergleich :
    giltGegenVersicherer false false none 800000 500000 = .fest 500000 ∧ giltGegenVersicherer true false none 800000 500000 = .fest 800000 ∧
    giltGegenVersicherer false true none 800000 500000 = .fest 800000 ∧ giltGegenVersicherer false false (some .nein) 800000 500000 = .fest 800000 ∧
    giltGegenVersicherer false false (some .ja) 800000 500000 = .fest 500000 ∧ giltGegenVersicherer false false (some .offen) 800000 500000 = .offen 500000 800000 ∧
    giltGegenVersicherer false false (some .offen) 400000 500000 = .fest 400000 ∧ giltGegenVersicherer false false none 400000 500000 = .fest 400000 := by decide

/-- **Rente:** Summe 300.000 Euro, Schmerzengeld und Kosten 100.000, Rente im Wert von 400.000. Mit Vorrang bleiben 200.000 für die Rente, sie wird halbiert; ohne Vorrang 240.000. Sicherheit gibt es nur, wenn das Gesetz sie verlangt. -/
theorem versvg_haftpflicht_rente :
    fuerRente true 30000000 10000000 40000000 = 20000000 ∧ fuerRente false 30000000 10000000 40000000 = 24000000 ∧ fuerRente true 50000000 10000000 40000000 = 40000000 ∧
    rente 200000 40000000 20000000 = 100000 ∧ rente 200000 40000000 24000000 = 120000 ∧ rente 200000 40000000 40000000 = 200000 ∧ rente 200000 40000000 90000000 = 200000 ∧
    sicherheitFuerRente true true = true ∧ sicherheitFuerRente true false = false ∧ sicherheitFuerRente false true = false := by decide

end AustrianLawLean.VersVG.Haftpflicht
