import AustrianLawLean.VersVG.Haftpflicht
import AustrianLawLean.VersVG.Verjaehrung

/-!
# Rechtsschutzversicherung (§§ 158j bis 158p VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 158j (`NOR40168844`, bis 2015 `NOR12037697`, bis 1994 `NOR12026591`), § 158k (`NOR12026592`), § 158l (`NOR40138466`, bis Juni 2012 `NOR12037698`, bis 1994 `NOR12026593`), § 158m (`NOR12037699`, bis 1994 `NOR12026594`), § 158n (`NOR40138467`, bis Juni 2012 `NOR12037700`), § 158o (`NOR12037701`), § 158p (`NOR12037702`).

* **Was sie leistet:** Der Versicherer zahlt die Kosten, die beim Wahren der eigenen Rechte entstehen, vor Gericht und außerhalb. Der Vertrag bestimmt die Bereiche und kann das einschränken.
* **Freie Anwaltswahl:** Für ein Gerichts- oder Verwaltungsverfahren sucht der Kunde seinen Vertreter selbst aus. Außerhalb eines Verfahrens nur, wenn beim Versicherer ein Interessenkonflikt entstanden ist.
* **Zwei Wochen für die Antwort:** So lange hat der Versicherer Zeit, den Schutz zuzusagen oder mit Begründung abzulehnen. Er kann einmal höchstens zwei Wochen mehr verlangen oder fehlende Unterlagen nachfordern.
* **Zu spät geantwortet:** Dann zahlt er die Kosten, die bis zu seiner Ablehnung entstanden sind, wenn sie zum versicherten Bereich gehören.
* **Streit über die Erfolgsaussichten:** Der Vertrag muss dafür ein Verfahren mit Sachverständigen vorsehen. Der Versicherer muss darauf hinweisen.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 158j bis 158p (Justiz, VwGH, VfGH) und Suche in den Entscheidungstexten nach jedem Paragraphen.

* **OGH 7 Ob 190/14p** (`ECLI:AT:OGH0002:2014:0070OB00190.14P.1126.000`): § 158j Abs 1 ist nicht zwingend. Die freie Wahl nach § 158k Abs 1 Satz 1 »beschränkt sich richtlinienkonform auf die Vertretung in Gerichts- oder Verwaltungsverfahren«. Der Vertrag darf festlegen, wann der Versicherer die Anwaltskosten zahlt.
* **OGH RS0125556** (`ECLI:AT:OGH0002:2009:RS0125556`), nach EuGH C-199/08: Trotz Ortsklausel kann der Kunde einen Vertreter von auswärts wählen, »jedenfalls wenn dieser verbindlich erklärt, seine Leistungen wie ein ortsansässiger Vertreter zu verrechnen«.
* **OGH RS0116717** (`ECLI:AT:OGH0002:2002:RS0116717`): Ein Interessenkonflikt liegt nicht schon vor, wenn der Kunde aus demselben Ereignis mehrere Verträge beim selben Versicherer beansprucht. Sein Interesse muss auch im Gegensatz zum wirtschaftlichen Interesse des Versicherers in einem anderen Zweig stehen. Auf diesen Gegensatz kommt es an; einen zweiten Vertrag des Kunden verlangt der Rechtssatz nicht.
* **OGH RS0116718** (`ECLI:AT:OGH0002:2002:RS0116718`): Ein Selbstbehalt von 20 %, der nur beim Anwalt des Versicherers entfällt, setzt den Kunden so unter Druck, dass die Klausel unzulässig ist.
* **OGH RS0126928** (`ECLI:AT:OGH0002:2011:RS0126928`), **7 Ob 130/10h**: Der Hinweis auf das Sachverständigenverfahren ist nur nötig, wenn über das Vorgehen gestritten wird, etwa die Erfolgsaussichten, nicht bei grundsätzlicher Ablehnung. Fehlt er, kann sich der Versicherer nur auf fehlenden Bedarf nicht mehr berufen; der Schutz als solcher ist nicht anerkannt.
* **OGH RS0110865** (`ECLI:AT:OGH0002:1998:RS0110865`), **RS0116837** (`ECLI:AT:OGH0002:2002:RS0116837`): Ist der Kunde durch einen Anwalt vertreten, schadet der fehlende Hinweis dem Versicherer nicht.
* **OGH RS0128801** (`ECLI:AT:OGH0002:2013:RS0128801`): 14 Tage, um das Sachverständigenverfahren zu beantragen, sind zu kurz. Ergangen zu Verbrauchern.
* **OGH RS0129404** (`ECLI:AT:OGH0002:2014:RS0129404`): Der Versicherer kann im Prozess »weitere Ablehnungsgründe nachtragen«.
* **OGH 7 Ob 180/14t** (`ECLI:AT:OGH0002:2014:0070OB00180.14T.1105.000`): Fordert der Versicherer Unterlagen, die er nicht braucht oder die der Kunde nicht zumutbar beschaffen kann, ist das wie eine Ablehnung. Der Kunde kann auf Deckung klagen.
* **OGH RS0124257** (`ECLI:AT:OGH0002:2008:RS0124257`): Wer nicht binnen 14 Tagen antwortet, kann dem Kunden nicht vorwerfen, dass er die übermittelte Klage eingebracht hat.
* **OGH 7 Ob 33/26t** (`ECLI:AT:OGH0002:2026:0070OB00033.26T.0325.000`): § 158n ändert nichts daran, dass der Kunde den Fall selbst rechtzeitig melden muss.
* **OGH RS0127809** (`ECLI:AT:OGH0002:2012:RS0127809`): Ein gesetzliches Recht, nach einem Schaden zu kündigen, gibt es in der Rechtsschutzversicherung nicht.
* **OGH RS0109857** (`ECLI:AT:OGH0002:1998:RS0109857`): Verkauft der Kunde nur eines von mehreren selbständigen Unternehmen, kann sich der Vertrag teilen: Der Schutz für dieses Unternehmen geht mit, der Rest bleibt beim Kunden, mit angepasster Prämie.
* **VfGH G 176/2025** zu § 12 Abs 3: siehe `VersVG.Verjaehrung`. Mit der Klagefrist endet Ende Mai 2027 auch der Sinn der Hemmung in § 158l Abs 3.

## Befunde

* **Schweigen kostet** (`versvg_rechtsschutz_schweigen`): Antwortet der Versicherer zu spät, zahlt er, was in der Zwischenzeit anfällt, auch wenn er dann zu Recht ablehnt. Nur Kosten außerhalb des versicherten Bereichs bleiben beim Kunden.
* **Eine E-Mail genügt, aber nicht irgendeine** (`versvg_rechtsschutz_ablehnung`): Die Ablehnung muss mindestens eine Tatsache und eine Bestimmung nennen.
* **Vergessener Hinweis** (`versvg_rechtsschutz_hinweis`): Lehnt der Versicherer wegen schlechter Erfolgsaussichten ab und sagt nichts vom Sachverständigenverfahren, gilt der Bedarf als anerkannt, außer der Kunde ist durch einen Anwalt vertreten.
* **Nicht informiert, kein Vorwurf** (`versvg_rechtsschutz_information`): Hat der Versicherer den Kunden nicht rechtzeitig über seine Pflichten informiert, schadet diesem ein späteres fahrlässiges Versehen nicht. Absicht schadet weiter.

## Auslegung

* **Nachgeforderte Unterlagen:** Nach § 158n Abs 2 beginnen die zwei Wochen „neu zu laufen“, aber nicht ab wann. Ab der Aufforderung oder ab dem Tag, an dem die Unterlagen kommen: Führen beide Lesarten zum selben Ergebnis, steht es fest, sonst `offen`. Fordert der Versicherer Unnötiges, läuft die erste Frist weiter (Folgerung aus 7 Ob 180/14t). Fordert er nötige Unterlagen erst in der verlängerten Zeit nach, ist unklar, ob das noch „binnen der im Abs. 1 genannten Frist“ ist: `offen`, wenn es darauf ankommt.
* **Verlängerung:** Verlangt der Versicherer mehr als zwei weitere Wochen, bekommt er höchstens zwei. Das Verlangen muss in den ersten zwei Wochen ankommen. Fordert er dann noch nötige Unterlagen nach, fällt die Verlängerung weg und die zwei Wochen beginnen neu (§ 158n Abs 2).
* **Vertreter von auswärts ohne solche Erklärung:** RS0125556 sagt „jedenfalls“; für die übrigen Fälle `offen`.
* **Hinweis in geschriebener Form:** bei Verträgen nach dem 1. Juli 2012, davor schriftlich (§ 191c Abs 11).
* **Hemmung:** Das Sachverständigenverfahren hält die Klagefrist des § 12 Abs 3 höchstens zwei Monate an. Das Modell liefert die Tage für `Verjaehrung.Klagefrist`.
* **Übernahme eines Unternehmens** vor 1995: § 158o gilt dafür nicht (§ 191b Abs 2), `offen`. Bei Erbschaft und Verschmelzung sagt er nichts (RS0109855): `nichtGeregelt`.
* **Sammelschäden:** Auch wenn viele Kunden durch dasselbe Ereignis geschädigt sind, darf der Versicherer den Anwalt nicht selbst aussuchen (EuGH C-199/08, auf Vorlage des OGH, **RS0123513**, `ECLI:AT:OGH0002:2008:RS0123513`). `freieWahl` macht dafür keine Ausnahme.

## Zeitlicher Bereich

§§ 158j bis 158l seit 1. Jänner 1994, §§ 158m bis 158o in dieser Gestalt seit 1. Jänner 1995. Die geänderte Form gilt für Verträge nach dem 1. Juli 2012. 2016 änderte sich in § 158j nur ein Verweis. Nur `vertragGehtUeber` fragt nach dem Tag. Die anderen Funktionen gelten für Fälle seit diesen Tagen: `gedeckt`, `freieWahl`, `darfAblehnen`, `mussAufWahlHinweisen`, `bedarfAnerkannt` und `gehemmteTage` seit 1994, `informiert`, `informationSperrt`, `antwortRechtzeitig`, `ablehnungGueltig` und `zahltWegenVerspaetung` seit 1995. Für ältere Fälle sagen sie nichts.

## Nicht modelliert

* Welche Bereiche ein bestimmter Vertrag deckt, Wartezeiten und Obliegenheiten.
* Gang des Sachverständigenverfahrens (`VersVG.Schadensfeststellung`).
* Ob ein Selbstbehalt unter 20 % die freie Wahl zu stark beeinflusst.
* Welche Folge es hat, wenn die Polizze Umfang oder Prämie nicht gesondert nennt. Das Gesetz sagt es nicht; die Funktion prüft nur den Inhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 158j bis 158p VersVG (Rechtsschutzversicherung: Umfang, freie Anwaltswahl, Sachverständigenverfahren, Information, Antwort binnen zwei Wochen, Betrieb), OGH RS0125556, RS0116717, RS0126928, RS0110865, 7 Ob 180/14t | `versvg_rechtsschutz_umfang`, `versvg_rechtsschutz_polizze`, `versvg_rechtsschutz_anwalt`, `versvg_rechtsschutz_ortsklausel`, `versvg_rechtsschutz_anwalt_hinweis`, `versvg_rechtsschutz_hinweis`, `versvg_rechtsschutz_hemmung`, `versvg_rechtsschutz_information`, `versvg_rechtsschutz_antwort`, `versvg_rechtsschutz_unterlagen`, `versvg_rechtsschutz_beides`, `versvg_rechtsschutz_ablehnung`, `versvg_rechtsschutz_schweigen`, `versvg_rechtsschutz_betrieb`, `versvg_rechtsschutz_klausel`

namespace AustrianLawLean.VersVG.Rechtsschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe formSeit2012)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)
open AustrianLawLean.VersVG.Obliegenheit (Verschulden)
open AustrianLawLean.VersVG.Verjaehrung (tageNach tageZwischen)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Umfang -/

/-- Wo der Kunde seine Rechte wahrt. -/
inductive Ort where
  /-- Vor einem Gericht oder einer anderen Behörde. -/
  | verfahren
  /-- Außerhalb, etwa durch ein Anwaltsschreiben. -/
  | ausserhalb
  deriving DecidableEq, Repr

/-- **§ 158j Abs 1:** Zahlt der Versicherer diese Kosten? `imBereich`: Der Vertrag umfasst diesen Bereich; `nur`: Er beschränkt den Schutz auf diesen Ort. `none`: keine Beschränkung.

* @key p158j/abs1/satz1
* @key p158j/abs1/satz2 -/
def gedeckt (imBereich : Bool) (nur : Option Ort) (o : Ort) : Bool := imBereich && nur.all (· = o)

/-- Was in der Polizze zum Rechtsschutz steht. -/
structure Polizze where
  /-- Neben dem Rechtsschutz sind andere Gefahren versichert. -/
  mitAnderen : Bool
  /-- Umfang des Rechtsschutzes gesondert angegeben. -/
  umfang : Bool
  /-- Prämie dafür gesondert angegeben. -/
  praemie : Bool
  /-- Ein anderes Unternehmen wickelt die Schäden ab. -/
  ausgelagert : Bool
  /-- Dieses Unternehmen ist genannt. -/
  unternehmenGenannt : Bool
  deriving DecidableEq, Repr

/-- **§ 158j Abs 2:** Enthält die Polizze, was sie muss?

* @key p158j/abs2/satz1
* @key p158j/abs2/satz2 -/
def polizzeVollstaendig (p : Polizze) : Bool := (!p.mitAnderen || (p.umfang && p.praemie)) && (!p.ausgelagert || p.unternehmenGenannt)

/-! ## Freie Anwaltswahl -/

/-- Wen der Kunde beauftragen will. -/
inductive Vertreter where
  /-- Einen Rechtsanwalt. -/
  | rechtsanwalt
  /-- Jemand anderen, der beruflich vertreten darf, etwa einen Steuerberater im Steuerverfahren. -/
  | andererBefugter
  /-- Jemanden ohne diese Befugnis. -/
  | unbefugter
  deriving DecidableEq, Repr

/-- **§ 158k Abs 1 mit OGH RS0116717:** Darf der Kunde diesen Vertreter selbst wählen? `interessenkonflikt`: Ein Erfolg des Kunden würde dem Versicherer in einem anderen Zweig schaden, etwa als Haftpflichtversicherer des Gegners. Dass der Kunde aus demselben Ereignis mehrere Verträge beansprucht, genügt nicht und ist auch nicht nötig.

* @key p158k/abs1/satz1
* @key p158k/abs1/satz2 -/
def freieWahl (o : Ort) (interessenkonflikt : Bool) (v : Vertreter) : Bool :=
  (o = .verfahren && v ≠ .unbefugter) || (interessenkonflikt && v = .rechtsanwalt)

/-- Wo der gewählte Vertreter seine Kanzlei hat. -/
inductive Kanzlei where
  /-- Am Ort des Gerichts oder der Behörde erster Instanz. -/
  | amOrt
  /-- Anderswo im Sprengel des Landesgerichts, in dem diese Stelle liegt. -/
  | imSprengel
  /-- Noch weiter weg. -/
  | auswaerts
  deriving DecidableEq, Repr

/-- **§ 158k Abs 2 mit OGH RS0125556:** Darf der Versicherer den gewählten Vertreter wegen seiner Kanzlei ablehnen? `klausel`: Der Vertrag beschränkt die Wahl auf den Ort; `anzahl`: befugte Personen mit Kanzlei dort; `wieOrtsansaessig`: Der Vertreter erklärt verbindlich, wie ein ortsansässiger zu verrechnen.

* @key p158k/abs2/satz1
* @key p158k/abs2/satz2 -/
def darfAblehnen (klausel : Bool) (anzahl : Nat) (wieOrtsansaessig : Bool) (k : Kanzlei) : Wertung :=
  if !klausel || wieOrtsansaessig || k = .amOrt || (k = .imSprengel && decide (anzahl < 4)) then .nein else .offen

/-- **§ 158k Abs 3:** Muss der Versicherer oder das beauftragte Unternehmen auf die freie Wahl hinweisen? `verlangtVertreter`: Der Kunde will, dass ihm für ein Verfahren ein Vertreter gestellt wird; `interessenkonflikt` wie bei `freieWahl`.

* @key p158k/abs3/satz1
* @key p158k/abs3/satz2 -/
def mussAufWahlHinweisen (o : Ort) (verlangtVertreter interessenkonflikt : Bool) : Bool := (o = .verfahren && verlangtVertreter) || interessenkonflikt

/-! ## Sachverständigenverfahren -/

/-- Warum der Versicherer ganz oder zum Teil ablehnt. -/
inductive Grund where
  /-- Er hält das Vorgehen für falsch, etwa weil die Klage aussichtslos sei. -/
  | vorgehen
  /-- Er hält den Fall grundsätzlich für nicht versichert. -/
  | grundsaetzlich
  deriving DecidableEq, Repr

/-- **§ 158l Abs 1, 2 mit OGH RS0126928, RS0110865:** Gilt der Bedarf an Rechtsschutz als anerkannt? `vorgesehen`: Der Vertrag sieht das Sachverständigenverfahren vor; `hinweis`: wie der Versicherer darauf hingewiesen hat, `none`: gar nicht; `anwalt`: Ein Anwalt macht den Anspruch für den Kunden geltend.

* @key p158l/abs1/satz1
* @key p158l/abs2/satz1
* @key p158l/abs2/satz2 -/
def bedarfAnerkannt (vertrag : Datum) (g : Grund) (vorgesehen : Bool) (hinweis : Option Abgabe) (anwalt : Bool) : Wertung :=
  if g = .grundsaetzlich then .nein
  else if !vorgesehen then .ja
  else if anwalt then .nein
  else (hinweis.elim .nein (formSeit2012 vertrag)).nicht

/-- **§ 158l Abs 3:** Tage, um die sich die Klagefrist des § 12 Abs 3 verlängert (`Verjaehrung.Klagefrist.gehemmteTage`). `rechtzeitig`: Der Kunde hat das Verfahren in der vertraglichen Frist verlangt; `abgeschlossen`: `none`, solange es dauert.

* @key p158l/abs3/satz1 -/
def gehemmteTage (rechtzeitig : Bool) (verlangt : Datum) (abgeschlossen : Option Datum) : Nat :=
  let laengstens := verlangt.plusMonate 2
  if !rechtzeitig then 0
  else tageZwischen verlangt (abgeschlossen.elim laengstens fun a => if Datum.lt a laengstens then a else laengstens)

/-- **OGH RS0128801:** Ist die vertragliche Frist, das Verfahren zu verlangen, für einen Verbraucher zu kurz? 14 Tage sind es. Wie viel mehr genügt, ist nicht entschieden. -/
def fristZuKurz (tage : Nat) : Wertung := if tage ≤ 14 then .ja else .offen

/-! ## Information und Antwort -/

/-- **§ 158m Abs 1:** Hat der Versicherer den Kunden rechtzeitig über seine Pflichten informiert, also binnen zwei Wochen ab der Meldung des Falls? `none`: noch nicht.

* @key p158m/abs1/satz1 -/
def informiert (gemeldet : Datum) (information : Option Datum) (k : Fristkalender := argKalender) : Wertung :=
  information.elim .nein (inFrist k (tageNach gemeldet 14))

/-- **§ 158m Abs 1 Satz 2:** Muss die Information auch an den Vertreter des Kunden gehen? `anwalt`: Er ist Rechtsanwalt; `selbstBeauftragbar`: Der Kunde darf den Vertreter nach dem Vertrag selbst beauftragen.

* @key p158m/abs1/satz2 -/
def auchAnVertreter (anwalt selbstBeauftragbar : Bool) : Bool := !anwalt && !selbstBeauftragbar

/-- **§ 158m Abs 2:** Darf sich der Versicherer wegen fehlender Information nicht auf eine Obliegenheitsverletzung des Kunden berufen? `informiert`: Er beweist die rechtzeitige Information; `spaeter`: Die Verletzung geschah, nachdem er hätte informieren müssen. Ist er nicht gesperrt, entscheidet § 6 (`Obliegenheit.folge`); bei leichter Fahrlässigkeit nach dem Versicherungsfall bleibt der Schutz schon danach.

* @key p158m/abs2/satz1 -/
def informationSperrt (informiert : Wertung) (spaeter : Bool) (v : Verschulden) : Wertung :=
  if spaeter && v.fahrlaessig then informiert.nicht else .nein

/-- Der Versicherer verlangt mehr Zeit. -/
structure Verlaengerung where
  /-- Tag, an dem das Verlangen ankam. -/
  am : Datum
  /-- So viele weitere Tage verlangt er. -/
  tage : Nat
  deriving DecidableEq, Repr

/-- Der Versicherer fordert Unterlagen nach. -/
structure Nachforderung where
  /-- Tag der Aufforderung. -/
  am : Datum
  /-- Die Unterlagen fehlten und waren zur Prüfung erforderlich. -/
  noetig : Bool
  /-- Tag, an dem sie kamen; `none`: noch nicht. -/
  eingelangt : Option Datum
  deriving DecidableEq, Repr

/-- Was der Versicherer vor seiner Antwort getan hat. Beides zusammen ist möglich. -/
structure Zwischenschritt where
  /-- Mehr Zeit verlangt. -/
  verlaengerung : Option Verlaengerung
  /-- Unterlagen nachgefordert. -/
  unterlagen : Option Nachforderung
  deriving DecidableEq, Repr

/-- Er hat nichts davon getan. -/
def keinSchritt : Zwischenschritt := ⟨none, none⟩

/-- **§ 158n Abs 1, 2:** War die Antwort am Tag `antwort` rechtzeitig? `gemeldet`: Tag, an dem der Kunde Deckung verlangt hat. Wer nötige Unterlagen rechtzeitig nachfordert, hat neue zwei Wochen, aber keine Verlängerung mehr.

* @key p158n/abs1/satz1
* @key p158n/abs1/satz2
* @key p158n/abs2/satz1
* @key p158n/abs2/satz2 -/
def antwortRechtzeitig (gemeldet : Datum) (z : Zwischenschritt) (antwort : Datum) (k : Fristkalender := argKalender) : Wertung :=
  let erste := tageNach gemeldet 14
  let verlaengert (tag : Datum) : Wertung := z.verlaengerung.elim .nein fun v =>
    (inFrist k erste v.am).und (inFrist k (tageNach erste (min v.tage 14)) tag)
  (inFrist k erste antwort).oder (match z.unterlagen with
    | none => verlaengert antwort
    | some u =>
      let abAufforderung := inFrist k (tageNach u.am 14) antwort
      let abEinlangen := u.eingelangt.elim .ja fun e => inFrist k (tageNach e 14) antwort
      let neu := if abAufforderung = abEinlangen then abAufforderung else .offen
      match (Wertung.ofBool u.noetig).und ((inFrist k erste u.am).oder ((verlaengert u.am).und .offen)) with
      | .ja => neu
      | .nein => verlaengert antwort
      | .offen => if neu = verlaengert antwort then neu else .offen)

/-- **§ 158n Abs 1 Satz 1:** Ist die Ablehnung gültig? Sie muss die richtige Form haben und mindestens eine Tatsache und eine Bestimmung nennen.

* @key p158n/abs1/satz1 -/
def ablehnungGueltig (vertrag : Datum) (a : Abgabe) (tatsache bestimmung : Bool) : Wertung :=
  (formSeit2012 vertrag a).und (Wertung.ofBool (tatsache && bestimmung))

/-- **§ 158n Abs 3:** Muss der Versicherer Kosten vom Tag `angefallen` schon deshalb zahlen, weil er zu spät geantwortet hat? `faellig`: letzter Tag für die Antwort; `abgelehnt`: Tag der gültigen Ablehnung (`ablehnungGueltig`), `none`: gibt es nicht; `imBereich`: Die Kosten gehören zum versicherten Bereich. Dass er rechtzeitig war, muss der Versicherer beweisen.

* @key p158n/abs3/satz1
* @key p158n/abs3/satz2 -/
def zahltWegenVerspaetung (imBereich : Bool) (faellig : Datum) (abgelehnt : Option Datum) (angefallen : Datum) : Bool :=
  imBereich && Datum.lt faellig angefallen && abgelehnt.all fun a => Datum.lt faellig a && Datum.le angefallen a

/-! ## Unternehmen und Klauseln -/

/-- **§ 158o:** Geht der Rechtsschutz für einen Betrieb auf den Übernehmer über? Wie in der Haftpflichtversicherung (`Haftpflicht.vertragGehtUeber`). Übernahme vor 1995: `offen`. Als ganzes Unternehmen zählt auch eines von mehreren selbständigen; der Schutz für die anderen bleibt beim Kunden (OGH RS0109857).

* @key p158o/t1/satz1
* @key p158o/t1/satz2 -/
def vertragGehtUeber (tag : Datum) (ganzes : Bool) (u : Haftpflicht.Uebernahme) : Ausgang :=
  if Datum.lt tag ⟨1995, 1, 1⟩ then .offen else Haftpflicht.vertragGehtUeber ganzes u

/-- **§ 158p:** Kann sich der Versicherer auf eine Klausel berufen, die von §§ 158j bis 158o abweicht? `umfang`: Sie betrifft nur den Umfang nach § 158j Abs 1; den darf der Vertrag frei regeln.

* @key p158p/t1/satz1 -/
def klausel (umfang : Bool) (v : Vergleich) : Bool := klauselHaelt v umfang

/-! ## Sätze -/

/-- **Umfang:** Verfahren und außergerichtliche Schritte, wenn der Vertrag nichts anderes sagt. -/
theorem versvg_rechtsschutz_umfang :
    gedeckt true none .verfahren = true ∧ gedeckt true none .ausserhalb = true ∧ gedeckt true (some .verfahren) .ausserhalb = false ∧
    gedeckt true (some .verfahren) .verfahren = true ∧ gedeckt false none .verfahren = false := by decide

/-- **Polizze:** Bei einem Paket müssen Umfang und Prämie des Rechtsschutzes eigens dastehen, ebenso ein Unternehmen, das die Fälle abwickelt. -/
theorem versvg_rechtsschutz_polizze :
    polizzeVollstaendig ⟨true, true, true, false, false⟩ = true ∧ polizzeVollstaendig ⟨true, true, false, false, false⟩ = false ∧ polizzeVollstaendig ⟨true, false, true, false, false⟩ = false ∧
    polizzeVollstaendig ⟨false, false, false, false, false⟩ = true ∧ polizzeVollstaendig ⟨false, false, false, true, false⟩ = false ∧ polizzeVollstaendig ⟨true, true, true, true, true⟩ = true := by decide

/-- **Anwaltswahl:** im Verfahren frei, außerhalb nur bei einem Interessenkonflikt und nur einen Rechtsanwalt. -/
theorem versvg_rechtsschutz_anwalt :
    freieWahl .verfahren false .rechtsanwalt = true ∧ freieWahl .verfahren false .andererBefugter = true ∧ freieWahl .verfahren false .unbefugter = false ∧
    freieWahl .ausserhalb false .rechtsanwalt = false ∧ freieWahl .ausserhalb true .rechtsanwalt = true ∧ freieWahl .ausserhalb true .andererBefugter = false := by decide

/-- **Ortsklausel:** Ein Vertreter am Ort geht immer. Gibt es dort keine vier, auch einer aus dem Sprengel. Wer wie ein ortsansässiger verrechnet, geht auch von auswärts. -/
theorem versvg_rechtsschutz_ortsklausel :
    darfAblehnen true 10 false .amOrt = .nein ∧ darfAblehnen true 3 false .imSprengel = .nein ∧ darfAblehnen true 4 false .imSprengel = .offen ∧
    darfAblehnen true 3 false .auswaerts = .offen ∧ darfAblehnen true 10 true .auswaerts = .nein ∧ darfAblehnen false 10 false .auswaerts = .nein := by decide

/-- **Hinweis auf die freie Wahl:** wenn der Kunde einen Vertreter für ein Verfahren will und bei jedem Interessenkonflikt. -/
theorem versvg_rechtsschutz_anwalt_hinweis :
    mussAufWahlHinweisen .verfahren true false = true ∧ mussAufWahlHinweisen .ausserhalb true false = false ∧ mussAufWahlHinweisen .ausserhalb false true = true ∧
    mussAufWahlHinweisen .verfahren false false = false := by decide

/-- **„Aussichtslos“ ohne Hinweis:** Dann gilt der Bedarf als anerkannt. Nicht bei grundsätzlicher Ablehnung und nicht, wenn ein Anwalt den Kunden vertritt, außer der Vertrag sieht gar kein Verfahren vor. -/
theorem versvg_rechtsschutz_hinweis :
    let v : Datum := ⟨2020, 1, 1⟩
    bedarfAnerkannt v .vorgehen true none false = .ja ∧ bedarfAnerkannt v .vorgehen true (some (.text true)) false = .nein ∧ bedarfAnerkannt v .vorgehen true (some .muendlich) false = .ja ∧
    bedarfAnerkannt v .vorgehen true none true = .nein ∧ bedarfAnerkannt v .vorgehen false none true = .ja ∧ bedarfAnerkannt v .vorgehen false (some (.text true)) false = .ja ∧
    bedarfAnerkannt v .grundsaetzlich true none false = .nein ∧ bedarfAnerkannt v .grundsaetzlich false none false = .nein ∧
    bedarfAnerkannt ⟨2012, 6, 30⟩ .vorgehen true (some (.text true)) false = .ja := by decide

/-- **Hemmung:** So lange das Verfahren dauert, höchstens zwei Monate. 14 Tage, um es zu verlangen, sind für Verbraucher zu wenig. -/
theorem versvg_rechtsschutz_hemmung :
    gehemmteTage true ⟨2026, 3, 1⟩ (some ⟨2026, 3, 31⟩) = 30 ∧ gehemmteTage true ⟨2026, 3, 1⟩ (some ⟨2026, 9, 1⟩) = 61 ∧ gehemmteTage true ⟨2026, 3, 1⟩ none = 61 ∧
    gehemmteTage false ⟨2026, 3, 1⟩ (some ⟨2026, 3, 31⟩) = 0 ∧ fristZuKurz 14 = .ja ∧ fristZuKurz 15 = .offen := by decide

/-- **Information:** Fall gemeldet am 5. Oktober 2026, Information bis 19. Oktober. Kommt sie nicht, schadet dem Kunden spätere Fahrlässigkeit nicht, Absicht schon. -/
theorem versvg_rechtsschutz_information :
    informiert ⟨2026, 10, 5⟩ (some ⟨2026, 10, 19⟩) = .ja ∧ informiert ⟨2026, 10, 5⟩ (some ⟨2026, 10, 20⟩) = .nein ∧ informiert ⟨2026, 10, 5⟩ none = .nein ∧ informiert ⟨2026, 10, 6⟩ (some ⟨2026, 10, 20⟩) = .ja ∧
    informationSperrt .nein true .groberFahrlaessigkeit = .ja ∧ informationSperrt .nein true .leichteFahrlaessigkeit = .ja ∧ informationSperrt .nein true .vorsatz = .nein ∧
    informationSperrt .ja true .groberFahrlaessigkeit = .nein ∧ informationSperrt .nein false .groberFahrlaessigkeit = .nein ∧
    informationSperrt .offen true .groberFahrlaessigkeit = .offen ∧
    auchAnVertreter false false = true ∧ auchAnVertreter true false = false ∧ auchAnVertreter false true = false := by decide +kernel

/-- **Zwei Wochen:** Deckung verlangt am 5. Oktober 2026, Antwort bis 19. Oktober. Verlangt der Versicherer in dieser Zeit zwei Wochen mehr, bis 2. November; eine Woche mehr reicht bis 27. Oktober, weil der 26. ein Feiertag ist. -/
theorem versvg_rechtsschutz_antwort :
    let t : Datum := ⟨2026, 10, 5⟩
    let mehr (am : Datum) (tage : Nat) : Zwischenschritt := ⟨some ⟨am, tage⟩, none⟩
    antwortRechtzeitig t keinSchritt ⟨2026, 10, 19⟩ = .ja ∧ antwortRechtzeitig t keinSchritt ⟨2026, 10, 20⟩ = .nein ∧
    antwortRechtzeitig ⟨2026, 10, 6⟩ keinSchritt ⟨2026, 10, 20⟩ = .ja ∧ antwortRechtzeitig ⟨2026, 10, 6⟩ (mehr ⟨2026, 10, 20⟩ 14) ⟨2026, 11, 3⟩ = .ja ∧
    antwortRechtzeitig t (mehr ⟨2026, 10, 19⟩ 14) ⟨2026, 11, 2⟩ = .ja ∧ antwortRechtzeitig t (mehr ⟨2026, 10, 19⟩ 30) ⟨2026, 11, 3⟩ = .nein ∧
    antwortRechtzeitig t (mehr ⟨2026, 10, 19⟩ 7) ⟨2026, 10, 27⟩ = .ja ∧ antwortRechtzeitig t (mehr ⟨2026, 10, 19⟩ 7) ⟨2026, 10, 28⟩ = .nein ∧
    antwortRechtzeitig t (mehr ⟨2026, 10, 20⟩ 14) ⟨2026, 11, 2⟩ = .nein := by decide +kernel

/-- **Unterlagen nachgefordert** am 12. Oktober, eingelangt am 20. Oktober: Antwort bis 27. Oktober ist sicher rechtzeitig (der 26. ist ein Feiertag), danach bis 3. November offen, dann zu spät. War die Forderung unnötig, bleibt es beim 19. Oktober. -/
theorem versvg_rechtsschutz_unterlagen :
    let t : Datum := ⟨2026, 10, 5⟩; let u (am : Datum) (noetig : Bool) (kam : Option Datum) : Zwischenschritt := ⟨none, some ⟨am, noetig, kam⟩⟩
    let z := u ⟨2026, 10, 12⟩ true (some ⟨2026, 10, 20⟩)
    antwortRechtzeitig t z ⟨2026, 10, 27⟩ = .ja ∧ antwortRechtzeitig t z ⟨2026, 10, 30⟩ = .offen ∧ antwortRechtzeitig t z ⟨2026, 11, 3⟩ = .offen ∧ antwortRechtzeitig t z ⟨2026, 11, 4⟩ = .nein ∧
    antwortRechtzeitig t (u ⟨2026, 10, 12⟩ true none) ⟨2026, 12, 1⟩ = .offen ∧ antwortRechtzeitig t (u ⟨2026, 10, 12⟩ true none) ⟨2026, 10, 27⟩ = .ja ∧
    antwortRechtzeitig t (u ⟨2026, 10, 12⟩ false none) ⟨2026, 10, 21⟩ = .nein ∧ antwortRechtzeitig t (u ⟨2026, 10, 20⟩ true none) ⟨2026, 10, 21⟩ = .nein ∧
    antwortRechtzeitig t (u ⟨2026, 10, 12⟩ false none) ⟨2026, 10, 19⟩ = .ja ∧
    antwortRechtzeitig ⟨2026, 10, 12⟩ (u ⟨2026, 10, 21⟩ true none) ⟨2026, 11, 4⟩ = .ja ∧
    antwortRechtzeitig ⟨2026, 10, 12⟩ (u ⟨2026, 10, 21⟩ true none) ⟨2026, 11, 5⟩ = .offen := by decide +kernel

/-- **Beides:** Der Versicherer verlangt am 8. Oktober zwei Wochen mehr und fordert am 9. Oktober nötige Unterlagen nach. Am selben Tag kommen sie. Die Verlängerung bis 2. November fällt weg, die neue Frist endet am 23. Oktober. Waren die Unterlagen unnötig, bleibt die Verlängerung. Fordert er sie erst in der verlängerten Zeit, ist die neue Frist offen. -/
theorem versvg_rechtsschutz_beides :
    let t : Datum := ⟨2026, 10, 5⟩
    let z (am : Datum) (noetig : Bool) (kam : Option Datum) : Zwischenschritt := { verlaengerung := some ⟨⟨2026, 10, 8⟩, 14⟩, unterlagen := some ⟨am, noetig, kam⟩ }
    antwortRechtzeitig t (z ⟨2026, 10, 9⟩ true (some ⟨2026, 10, 9⟩)) ⟨2026, 10, 23⟩ = .ja ∧ antwortRechtzeitig t (z ⟨2026, 10, 9⟩ true (some ⟨2026, 10, 9⟩)) ⟨2026, 10, 24⟩ = .nein ∧
    antwortRechtzeitig t (z ⟨2026, 10, 9⟩ false none) ⟨2026, 11, 2⟩ = .ja ∧ antwortRechtzeitig t (z ⟨2026, 10, 9⟩ false none) ⟨2026, 11, 3⟩ = .nein ∧
    antwortRechtzeitig t (z ⟨2026, 10, 22⟩ true (some ⟨2026, 10, 22⟩)) ⟨2026, 11, 2⟩ = .ja ∧ antwortRechtzeitig t (z ⟨2026, 10, 22⟩ true (some ⟨2026, 10, 22⟩)) ⟨2026, 11, 5⟩ = .offen ∧
    antwortRechtzeitig t (z ⟨2026, 10, 22⟩ true (some ⟨2026, 10, 22⟩)) ⟨2026, 11, 6⟩ = .nein ∧ antwortRechtzeitig t (z ⟨2026, 11, 3⟩ true none) ⟨2026, 11, 4⟩ = .nein := by decide +kernel

/-- **Ablehnung:** in Textform mit Namen, mit einer Tatsache und einer Bestimmung. Bei Verträgen bis Juni 2012 mit Unterschrift. -/
theorem versvg_rechtsschutz_ablehnung :
    let v : Datum := ⟨2020, 1, 1⟩
    ablehnungGueltig v (.text true) true true = .ja ∧ ablehnungGueltig v (.text true) true false = .nein ∧ ablehnungGueltig v (.text true) false true = .nein ∧
    ablehnungGueltig v .muendlich true true = .nein ∧ ablehnungGueltig ⟨2012, 6, 30⟩ (.text true) true true = .nein ∧ ablehnungGueltig ⟨2012, 6, 30⟩ .unterschrieben true true = .ja := by decide

/-- **Zu spät:** Fällig war die Antwort am 19. Oktober, abgelehnt wurde am 10. November. Die Kosten dazwischen zahlt der Versicherer, wenn sie zum versicherten Bereich gehören. -/
theorem versvg_rechtsschutz_schweigen :
    let f : Datum := ⟨2026, 10, 19⟩; let a : Option Datum := some ⟨2026, 11, 10⟩
    zahltWegenVerspaetung true f a ⟨2026, 11, 2⟩ = true ∧ zahltWegenVerspaetung true f a ⟨2026, 11, 10⟩ = true ∧ zahltWegenVerspaetung true f a ⟨2026, 11, 11⟩ = false ∧
    zahltWegenVerspaetung true f a f = false ∧ zahltWegenVerspaetung true f a ⟨2026, 10, 20⟩ = true ∧ zahltWegenVerspaetung false f a ⟨2026, 11, 2⟩ = false ∧
    zahltWegenVerspaetung true f none ⟨2027, 3, 1⟩ = true ∧ zahltWegenVerspaetung true f (some f) ⟨2026, 10, 20⟩ = false := by decide

/-- **Betrieb:** Wer das ganze Unternehmen kauft oder pachtet, bekommt den Rechtsschutz mit. -/
theorem versvg_rechtsschutz_betrieb :
    vertragGehtUeber ⟨2026, 5, 4⟩ true (.erwerb .kauf) = .besteht ∧ vertragGehtUeber ⟨2026, 5, 4⟩ true .pacht = .besteht ∧ vertragGehtUeber ⟨2026, 5, 4⟩ false .pacht = .nichtGeregelt ∧
    vertragGehtUeber ⟨2026, 5, 4⟩ true (.erwerb .erbschaft) = .nichtGeregelt ∧ vertragGehtUeber ⟨1995, 1, 1⟩ true .pacht = .besteht ∧ vertragGehtUeber ⟨1994, 12, 31⟩ true .pacht = .offen := by decide

/-- **Klauseln:** Nur den Umfang darf der Vertrag frei regeln, sonst nichts zum Nachteil des Kunden. -/
theorem versvg_rechtsschutz_klausel :
    klausel false .schlechter = false ∧ klausel false .mindestensGleich = true ∧ klausel true .schlechter = true := by decide

end AustrianLawLean.VersVG.Rechtsschutz
