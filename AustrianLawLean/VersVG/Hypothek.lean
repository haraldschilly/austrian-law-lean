import AustrianLawLean.VersVG.Praemienverzug

/-!
# Brand in einem verpfändeten Haus: Wiederaufbau und Rechte der Bank (§§ 97 bis 107b, § 108 Abs 2 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 97 (`NOR12026517`), § 98 (`NOR12026518`), § 99 (`NOR12026519`), § 100 (`NOR12026520`), § 101 (`NOR12026521`), § 102 (`NOR12026522`), § 103 (`NOR12026523`), § 104 (`NOR12026524`), § 105 (`NOR12026525`), § 106 (`NOR12026526`), § 107 (`NOR12026527`), § 107a (`NOR12026528`), § 107b (`NOR12026529`), § 108 (`NOR12037691`). Frühere Fassung: § 108 (`NOR12026530`).

Wer ein Haus auf Kredit kauft, verpfändet es meist der Bank. Brennt es ab, bliebe ihr nur das Grundstück. Darum schützt das Gesetz sie in der Feuerversicherung für Gebäude besonders. ‚Bank‘ steht hier für jeden, der eine Hypothek hat.

* **Das Pfand geht auf das Versicherungsgeld über,** bis das Haus wieder steht.
* **Geld erst nach einem Monat:** Der Versicherer muss den Schaden vor der Zahlung der Bank anzeigen und einen Monat warten. Hat sie ihre Hypothek beim Versicherer angemeldet, muss sie schriftlich zustimmen.
* **Wiederaufbau:** Steht es so im Vertrag, gibt es das Geld erst, wenn der Wiederaufbau gesichert ist. Abtreten darf man es bis zum Wiederaufbau nur bestimmten Personen. Pfänden können es bis zur Sicherung alle, danach bis zum Wiederaufbau nur diese.
* **Fehler des Kunden schaden der Bank nicht:** Hat er das Haus selbst angezündet, bekommt er nichts, die Bank ihr Geld schon.
* **Kündigen** kann der Kunde nur, wenn er rechtzeitig nachweist, dass die Bank einverstanden ist.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 97 bis 108 (Justiz), dazu Suche in den Entscheidungstexten.

*Wiederaufbau*

* **OGH RS0111471** (`ECLI:AT:OGH0002:1999:RS0111471`): Bis der Wiederaufbau gesichert ist, ist die Fälligkeit »aufgeschoben«.
* **OGH RS0112327** (`ECLI:AT:OGH0002:1999:RS0112327`): Eine »100%ige Sicherheit« ist nicht nötig; es dürfen »keine vernünftigen Zweifel« bestehen.
* **OGH 7 Ob 132/22w** (`ECLI:AT:OGH0002:2022:0070OB00132.22W.1109.000`): Ein bindender Vertrag reicht meist, ein Kostenvoranschlag nicht. War der Wiederaufbau einmal gesichert, bleibt der Anspruch, auch wenn er später unterbleibt.
* **OGH RS0080953** (`ECLI:AT:OGH0002:1994:RS0080953`): §§ 97 und 98 gelten nur für Gebäude, nicht für Möbel.
* **OGH RS0080964** (`ECLI:AT:OGH0002:1994:RS0080964`): Der Versicherer kann auf die Zweckbindung nicht ohne den Kunden verzichten.
* **OGH RS0032989** (`ECLI:AT:OGH0002:1994:RS0032989`) zu 3 Ob 15/94: »Unpfändbar wird die Entschädigungsforderung aber erst dann, wenn die Wiederherstellung des versicherten Gebäudes durch die begünstigten Personen gesichert ist.« Will der Versicherer schon vorher zahlen, muss er das Geld bei Gericht hinterlegen (§ 307 EO). Auf die Unpfändbarkeit kann sich auch der Kunde berufen. Sie trifft nur den Teil des Geldes, für den die Klausel gilt.
* **OGH RS0004082** (`ECLI:AT:OGH0002:1937:RS0004082`): Schon 1937: Erst »Nach Abgabe der Wiederherstellungserklärung« ist das Geld »der Exekution entzogen«.

*Pfandrecht der Bank*

* **OGH RS0105779** (`ECLI:AT:OGH0002:1996:RS0105779`): Es erfasst nur das Geld für den Schaden am Gebäude, dazu gehören die Aufräumkosten.
* **OGH RS0131395** (`ECLI:AT:OGH0002:2017:RS0131395`): Auch wer ein Pfandrecht an einem Gebäude auf fremdem Grund hat, ist geschützt.
* **OGH RS0111856** (`ECLI:AT:OGH0002:1999:RS0111856`): Eine Vinkulierung im Vertrag ist bei Häusern nicht nötig.
* **OGH RS0080983** (`ECLI:AT:OGH0002:1990:RS0080983`): § 102 gilt »nur für Gebäude-Feuerversicherungen«, nicht etwa für Sturm oder Leitungswasser.
* **OGH RS0080979** (`ECLI:AT:OGH0002:1973:RS0080979`): Vergisst der Versicherer, die Bank zu verständigen, kann nur sie Schadenersatz verlangen, nicht der Kunde.
* **OGH RS0033317** (`ECLI:AT:OGH0002:1934:RS0033317`): Ihren Anspruch muss die Bank selbst geltend machen. Ergangen zu einer älteren Fassung (§ 82 Abs 1 alt), hier auf § 102 übertragen.
* **OGH RS0021972** (`ECLI:AT:OGH0002:1994:RS0021972`): Brennt es während einer Zwangsversteigerung, haben die im Grundbuch Berechtigten nach ihrem Rang ein Pfandrecht am Versicherungsgeld. Es geht jüngeren Pfändungen vor.

## Befunde

* **Brandstifter geht leer aus, seine Bank nicht** (`versvg_hypothek_bank_geschuetzt`): Dass er selbst schuld ist, schadet ihr nicht. Fehlt schon die erste Prämie, ist sie nicht geschützt; bei einer späteren behält die angemeldete Bank den Schutz bis einen Monat nach der Verständigung.
* **Nicht verständigt heißt weiter versichert** (`versvg_hypothek_ende`): Erfährt die angemeldete Bank nichts vom Ende des Vertrags, läuft er ihr gegenüber weiter, auch wenn der Kunde eine spätere Prämie nicht bezahlt hat.
* **Pfänden vor der Sicherung** (`versvg_hypothek_pfaendung`): Solange der Wiederaufbau nicht gesichert ist, können alle Gläubiger das Geld pfänden, danach nicht mehr.
* **Kündigen ohne die Bank geht nicht** (`versvg_hypothek_kuendigung`): Wer Kredit und Haus hat, muss den Nachweis einen Monat vor dem Ende des Vertrags liefern. Nach einem Schaden oder einem Hauskauf gilt das nicht.

## Auslegung

* **Zahlung bei gesichertem Wiederaufbau:** Ob sie der Bank gegenüber auch ohne Anzeige und Zustimmung wirkt, ist `offen`; eine Entscheidung fand sich nicht.
  * Dafür: § 99 Abs 1 und § 100 Abs 2 Satz 2 nennen für die Wiederaufbauklausel nur die ungesicherte Zahlung. Satz 2 wäre überflüssig, wenn schon Satz 1 diesen Fall erfasste.
  * Dagegen: § 100 Abs 1 Satz 3 und Abs 2 Satz 1 verlangen Anzeige oder Zustimmung ohne Ausnahme („nur dann“).
* **Monat für den Widerspruch:** Endet er an einem freien Tag, verlängert er sich auf den nächsten Werktag; so lange muss auch der Versicherer warten. Die Fristen, nach denen der Schutz der Bank endet, verschieben sich nicht.
* **Zustimmung einer nicht angemeldeten Bank** macht die Zahlung ebenfalls wirksam (Folgerung).
* **Nichtiger Vertrag, Hypothek nicht angemeldet:** kein Schutz nach § 103.

## Zeitlicher Bereich

Seit 6. April 1959 unverändert; § 108 Abs 2 stand bis 1994 ohne Absatzbezeichnung im Gesetz.

## Nicht modelliert

* @nicht-modelliert p100/abs1/satz7: Wie das Gericht hinterlegtes Geld verteilt; es geht vor wie nach einer Versteigerung (Exekutionsordnung).
* Wie viel der Bank zusteht, wenn mehrere Hypotheken bestehen; das richtet sich nach dem Rang im Grundbuch.
* @nicht-modelliert p105/t1/satz2: Die neue Versicherung muss das berechtigte Interesse der Bank wahren; was das heißt, sagt das Gesetz nicht.
* @nicht-modelliert p106/abs2/satz1: Die Bank darf ihre Zustimmung zur Kündigung nicht ohne ausreichenden Grund verweigern. Was folgt, wenn sie es doch tut, sagt das Gesetz nicht.
* Schadenersatz, wenn der Versicherer eine Mitteilung vergisst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97 bis 107b, § 108 Abs 2 VersVG (Wiederherstellungsklausel, Rechte des Hypothekargläubigers in der Gebäude-Feuerversicherung), OGH RS0112327, RS0032989, RS0105779, RS0131395, RS0080983 | `versvg_hypothek_wiederaufbau`, `versvg_hypothek_abtretung`, `versvg_hypothek_pfaendung`, `versvg_hypothek_zahlung`, `versvg_hypothek_zahlung_wiederaufbau`, `versvg_hypothek_mitteilung`, `versvg_hypothek_bank_geschuetzt`, `versvg_hypothek_ende`, `versvg_hypothek_uebergang`, `versvg_hypothek_fortsetzung`, `versvg_hypothek_kuendigung`, `versvg_hypothek_umzug`, `versvg_hypothek_andere_rechte`

namespace AustrianLawLean.VersVG.Hypothek

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Praemienverzug (tageNach spaeter)

/-! ## Wiederaufbau -/

/-- **§ 97:** Kann der Kunde das Geld verlangen, soweit es auf den Wiederaufbau ankommt? Ob es sonst fällig ist, prüft die Funktion nicht. `klausel`: Der Vertrag sieht vor, dass nur für den Wiederaufbau gezahlt wird; `gesichert`: Es gab einen Tag, an dem kein vernünftiger Zweifel daran bestand.

* @key p97/t1/satz1 -/
def kannVerlangen (klausel gesichert : Bool) : Bool := !klausel || gesichert

/-- Wer sich das Versicherungsgeld vor dem Wiederaufbau abtreten lässt oder es pfändet. -/
inductive Glaeubiger where
  /-- Wer die Liegenschaft erwirbt. -/
  | erwerber
  /-- Wer Arbeiten oder Lieferungen für den Wiederaufbau übernommen hat. -/
  | handwerker
  /-- Wer dafür Geld geliehen hat. Wurde es auch dafür verwendet? -/
  | kreditgeber (verwendet : Bool)
  /-- Alle anderen. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 98 Satz 1, 2:** Kann der Kunde die Forderung diesem Gläubiger abtreten?

* @key p98/t1/satz1
* @key p98/t1/satz2 -/
def abtretbar (klausel wiederaufgebaut : Bool) (g : Glaeubiger) : Bool :=
  !klausel || wiederaufgebaut || (match g with
    | .erwerber | .handwerker => true
    | .kreditgeber verwendet => verwendet
    | .anderer => false)

/-- **§ 98 Satz 3 mit OGH 3 Ob 15/94:** Kann dieser Gläubiger die Forderung pfänden, soweit die Klausel für sie gilt? Solange der Wiederaufbau nicht `gesichert` ist, jeder. Danach bis zum Wiederaufbau nur, wem sie auch abgetreten werden könnte.

* @key p98/t1/satz3 -/
def pfaendbar (klausel gesichert wiederaufgebaut : Bool) (g : Glaeubiger) : Bool := !gesichert || abtretbar klausel wiederaufgebaut g

/-! ## Zahlung an den Kunden -/

/-- Wie die Bank vom Schaden erfahren hat. -/
inductive Anzeige where
  /-- Durch eine Anzeige, die an diesem Tag ankam. Gilt die Wiederaufbauklausel, muss darin auch stehen, dass ohne Sicherung gezahlt werden soll oder dass das Geld anders als für den Wiederaufbau verwendet werden soll. -/
  | empfangen (d : Datum)
  /-- Eine Anzeige war untunlich, also nicht möglich oder nicht zumutbar; das Geld wurde an diesem Tag fällig. -/
  | untunlich (faellig : Datum)
  /-- Gar nicht, obwohl es tunlich war. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Bank mit ihrer Hypothek. -/
structure Bank where
  /-- Sie hat die Hypothek beim Versicherer angemeldet. -/
  angemeldet : Bool
  /-- Wie sie verständigt wurde. -/
  anzeige : Anzeige
  /-- Tag, an dem ihr Widerspruch beim Versicherer ankam. -/
  widerspruch : Option Datum
  /-- Sie hat der Zahlung schriftlich zugestimmt. -/
  zugestimmt : Bool
  deriving DecidableEq, Repr

/-- Der Tag, ab dem der Monat für den Widerspruch läuft. -/
def Bank.beginn (b : Bank) : Option Datum :=
  match b.anzeige with
  | .empfangen d | .untunlich d => some d
  | .keine => none

/-- **§ 99 Abs 3, § 100 Abs 1:** Hat die Bank rechtzeitig widersprochen? Ohne Anzeige läuft keine Frist.

* @key p99/abs3/satz1
* @key p99/abs3/satz2
* @key p100/abs1/satz4
* @key p100/abs1/satz5 -/
def widersprochen (b : Bank) (k : Fristkalender := argKalender) : Wertung :=
  match b.widerspruch, b.beginn with
  | none, _ => .nein
  | some _, none => .ja
  | some w, some d => inFrist k (d.plusMonate 1) w

/-- **§§ 99, 100:** Wirkt eine Zahlung an den Kunden am Tag `tag` auch gegenüber der Bank? `klausel` und `gesichert` wie bei `kannVerlangen`; `ersetzt`: Das Haus steht wieder oder dafür ist Ersatz beschafft. Ist der Wiederaufbau gesichert, aber die Regel über Anzeige und Zustimmung nicht eingehalten: `offen`.

* @key p99/abs1/satz1
* @key p99/abs2/satz1
* @key p100/abs1/satz1
* @key p100/abs1/satz2
* @key p100/abs1/satz3
* @key p100/abs2/satz1
* @key p100/abs2/satz2 -/
def zahlungWirkt (klausel gesichert ersetzt : Bool) (b : Bank) (tag : Datum) (k : Fristkalender := argKalender) : Wertung :=
  let regel : Wertung := if b.angemeldet then .nein
    else match b.beginn with
      | none => .nein
      | some d => (inFrist k (d.plusMonate 1) tag).nicht.und (widersprochen b k).nicht
  if ersetzt || b.zugestimmt then .ja else if klausel && gesichert then regel.oder .offen else regel

/-- **§ 100 Abs 1 Satz 6:** Darf der Versicherer das Geld bei Gericht hinterlegen, beim Bezirksgericht am Ort des Hauses?

* @key p100/abs1/satz6 -/
def darfHinterlegen (b : Bank) (k : Fristkalender := argKalender) : Wertung := widersprochen b k

/-! ## Mitteilungen an die Bank -/

/-- Was passiert ist. -/
inductive Ereignis where
  /-- Der Versicherer setzt dem Kunden eine Frist für eine Folgeprämie. -/
  | zahlungsfrist
  /-- Er kündigt, weil danach nicht gezahlt wurde. -/
  | kuendigungWegenPraemie
  /-- Ein Schaden. War er unbedeutend? -/
  | schaden (unbedeutend : Bool)
  deriving DecidableEq, Repr

/-- **§ 101:** Muss der Versicherer die Bank verständigen? -/
def mussMitteilen (angemeldet : Bool) (e : Ereignis) : Bool := angemeldet && e ≠ .schaden true

/-- **§ 101:** Hat er sie richtig verständigt? Immer schriftlich, über einen Schaden binnen einer Woche ab Kenntnis, sonst unverzüglich.

* @key p101/abs1/satz1
* @key p101/abs1/satz2
* @key p101/abs2/satz1 -/
def richtigMitgeteilt (e : Ereignis) (schriftlich unverzueglich : Bool) (kenntnis mitgeteilt : Datum) (k : Fristkalender := argKalender) : Wertung :=
  if !schriftlich then .nein
  else match e with
    | .schaden _ => inFrist k (tageNach kenntnis 7) mitgeteilt
    | .zahlungsfrist | .kuendigungWegenPraemie => Wertung.ofBool unverzueglich

/-- **§ 107a:** Tag, an dem eine Mitteilung als zugegangen gilt. `umgezogen`: Die Bank hat ihre neue Anschrift nicht gemeldet. `sonst`: Tag, an dem der Brief ohne den Umzug angekommen wäre.

* @key p107a/t1/satz1
* @key p107a/t1/satz2 -/
def zugang (umgezogen eingeschrieben : Bool) (wirklich : Option Datum) (sonst : Datum) : Option Datum :=
  if umgezogen && eingeschrieben then some sonst else wirklich

/-- **§ 107:** Muss der Versicherer der Bank Auskunft über Schutz und Summe geben? Die Anmeldung muss er immer bestätigen.

* @key p107/t1/satz1 -/
def mussAuskunftGeben (angemeldet verlangt : Bool) : Bool := angemeldet && verlangt

/-! ## Schutz der Bank -/

/-- Warum der Versicherer dem Kunden nichts zahlen muss. -/
inductive Frei where
  /-- Wegen des Verhaltens des Kunden, etwa Brandstiftung oder verletzter Pflichten. -/
  | verhalten
  /-- Weil er nach dem Schaden zurückgetreten ist oder angefochten hat. -/
  | ruecktrittDanach
  /-- Weil die erste oder einmalige Prämie nicht bezahlt ist. -/
  | erstpraemie
  /-- Weil eine Folgeprämie nicht bezahlt ist. `mitgeteilt`: Tag, an dem die Bank von der Zahlungsfrist oder sonst von der Kündigung verständigt wurde. -/
  | folgepraemie (mitgeteilt : Option Datum)
  deriving DecidableEq, Repr

/-- **§ 102:** Muss der Versicherer der Bank trotzdem zahlen? Gilt nur in der Feuerversicherung für Gebäude.

* @key p102/abs1/satz1
* @key p102/abs1/satz2
* @key p102/abs2/satz1
* @key p102/abs2/satz2 -/
def haftetDerBank (gebaeudeFeuer angemeldet : Bool) (f : Frei) (schaden : Datum) : Bool :=
  gebaeudeFeuer && (match f with
    | .verhalten | .ruecktrittDanach => true
    | .erstpraemie => false
    | .folgepraemie none => angemeldet
    | .folgepraemie (some d) => angemeldet && Datum.le schaden (d.plusMonate 1))

/-- Warum der Vertrag endet oder schlechter wird. -/
inductive Endgrund where
  /-- Kündigung, Rücktritt, Ablauf oder Ähnliches. -/
  | ende
  /-- Rücktritt des Versicherers, weil die erste Prämie nicht bezahlt wurde. -/
  | erstpraemie
  /-- Kündigung des Versicherers, weil eine Folgeprämie nicht bezahlt wurde. `mitgeteilt` wie bei `Frei.folgepraemie`. -/
  | folgepraemie (mitgeteilt : Option Datum)
  /-- Kündigung durch den Kunden mit Zustimmung der Bank. -/
  | mitZustimmung
  /-- Kunde und Versicherer vereinbaren eine kleinere Summe, weniger Schutz oder die Zahlung nur für den Wiederaufbau. -/
  | verschlechterung
  /-- Der Vertrag ist nichtig. -/
  | nichtig
  deriving DecidableEq, Repr

/-- Wie lange die Bank geschützt ist. -/
inductive Schutz where
  /-- Gar nicht. -/
  | keiner
  /-- Bis zu diesem Tag. -/
  | bis (d : Datum)
  /-- Ohne Ende, solange sie nichts erfährt. -/
  | weiter
  deriving DecidableEq, Repr

/-- **§ 103, § 102 Abs 2 Satz 2:** Wie lange gilt der bisherige Schutz gegenüber der Bank? Bei einer Folgeprämie einen Monat ab der Mitteilung, sonst drei Monate. `ende`: Tag, an dem er für den Kunden endet; `erfahren`: Tag, an dem sie vom Ende und seinem Zeitpunkt erfuhr, vom Versicherer oder sonst.

* @key p103/abs1/satz1
* @key p103/abs1/satz2
* @key p103/abs2/satz1
* @key p103/abs3/satz1
* @key p103/abs3/satz2 -/
def schutzDerBank (angemeldet : Bool) (g : Endgrund) (ende : Datum) (erfahren : Option Datum) : Schutz :=
  let ohne : Schutz := if g = .nichtig then .keiner else .bis ende
  if !angemeldet then ohne
  else match g, erfahren with
    | .erstpraemie, _ | .mitZustimmung, _ => ohne
    | .folgepraemie none, _ => .weiter
    | .folgepraemie (some m), _ => .bis (spaeter ende (m.plusMonate 1))
    | _, none => .weiter
    | .nichtig, some d => .bis (d.plusMonate 3)
    | _, some d => .bis (spaeter ende (d.plusMonate 3))

/-- **§ 104:** Zahlt der Versicherer der Bank, obwohl er dem Kunden nichts schuldet, bekommt er in dieser Höhe ihre Hypothek.

* @key p104/t1/satz1 -/
def hypothekUebergegangen (nach102oder103 : Bool) (gezahlt forderung : Nat) : Nat := if nach102oder103 then min gezahlt forderung else 0

/-- **§ 104 Satz 2:** Darf er sie einem anderen Hypothekargläubiger entgegenhalten? Nicht, wenn dieser gleichen oder späteren Rang hat und ihm gegenüber der Schutz weiter bestand.

* @key p104/t1/satz2 -/
def gegenAndereBank (gleichOderSpaeter auchGeschuetzt : Bool) : Bool := !(gleichOderSpaeter && auchGeschuetzt)

/-- **§ 105:** Muss der Versicherer das Haus für die Bank weiter versichern? `endet`: Ihr Schutz endet nach § 102 Abs 1 Satz 2, Abs 2 Satz 2 oder § 103. Sie muss es innerhalb dieser Fristen schriftlich verlangen und die Prämie zusagen; der Schutz dauert, bis das Haus anders versichert ist.

* @key p105/t1/satz1
* @key p105/t1/satz2 -/
def mussFortsetzen (endet rechtzeitig schriftlich praemieZugesagt andersVersichert : Bool) : Bool :=
  endet && rechtzeitig && schriftlich && praemieZugesagt && !andersVersichert

/-! ## Kündigung durch den Kunden -/

/-- **§ 106 Abs 1:** Kann der Kunde kündigen, soweit es auf die Bank ankommt? Kündigungsgrund und Kündigungsfrist prüft die Funktion nicht. `sonderfall`: Er kündigt wegen eines Hauskaufs (§ 70 Abs 2) oder nach einem Schaden (§ 96). `nachweis`: Tag, an dem er nachgewiesen hat, dass die Bank zustimmt oder dass das Grundstück an dem Tag, an dem er spätestens kündigen konnte, nicht mehr mit der Hypothek belastet war.

* @key p106/abs1/satz1 -/
def kundeKannKuendigen (angemeldet sonderfall : Bool) (nachweis : Option Datum) (vertragsende : Datum) : Bool :=
  !angemeldet || sonderfall || nachweis.any fun n => Datum.le (n.plusMonate 1) vertragsende

/-! ## Andere Rechte am Haus -/

/-- Rechte am Grundstück oder Gebäude. -/
inductive Recht where
  /-- Hypothek eines anderen. -/
  | hypothek
  /-- Hypothek, die dem Kunden selbst zusteht. -/
  | eigeneHypothek
  /-- Reallast. -/
  | reallast
  /-- Befriedigungsrecht aus einer Exekution. -/
  | befriedigungsrecht
  /-- Fruchtgenuss. -/
  | fruchtgenuss
  deriving DecidableEq, Repr

/-- Gruppen von Regeln. -/
inductive Regeln where
  /-- §§ 99, 100: Zahlung nur nach Anzeige oder Zustimmung. -/
  | zahlung
  /-- §§ 101 bis 103, 105 bis 107a: Mitteilungen und weiter bestehender Schutz. -/
  | schutz
  /-- § 104: Übergang der Hypothek. -/
  | uebergang
  deriving DecidableEq, Repr

/-- **§ 100 Abs 3, § 107b, § 108 Abs 2:** Gelten diese Regeln für dieses Recht?

* @key p100/abs3/satz1
* @key p107b/t1/satz1
* @key p108/abs2/satz1 -/
def gilt : Recht → Regeln → Bool
  | .eigeneHypothek, r => r = .zahlung
  | .fruchtgenuss, r => r ≠ .uebergang
  | _, _ => true

/-! ## Sätze -/

/-- **Wiederaufbau:** Steht die Klausel im Vertrag, gibt es das Geld erst, wenn er gesichert ist. -/
theorem versvg_hypothek_wiederaufbau :
    kannVerlangen true false = false ∧ kannVerlangen true true = true ∧ kannVerlangen false false = true := by decide

/-- **Abtreten** kann man das Geld bis zum Wiederaufbau nur an den, der das Haus kauft, dort arbeitet oder Geld dafür lieh, das auch dafür verwendet wurde. -/
theorem versvg_hypothek_abtretung :
    abtretbar true false .anderer = false ∧ abtretbar true false .handwerker = true ∧ abtretbar true false .erwerber = true ∧
    abtretbar true false (.kreditgeber true) = true ∧ abtretbar true false (.kreditgeber false) = false ∧ abtretbar true true .anderer = true ∧
    abtretbar false false .anderer = true := by decide

/-- **Pfänden** können alle, solange der Wiederaufbau nicht gesichert ist. Ab der Sicherung bis zum Wiederaufbau können es nur noch die, denen man das Geld auch abtreten könnte. -/
theorem versvg_hypothek_pfaendung :
    pfaendbar true false false .anderer = true ∧ pfaendbar true true false .anderer = false ∧ pfaendbar true true true .anderer = true ∧
    pfaendbar true true false .handwerker = true ∧ pfaendbar true true false (.kreditgeber false) = false ∧ pfaendbar false true false .anderer = true := by decide

/-- Beispiel: Eine nicht angemeldete Bank bekommt am 5. Oktober 2026 die Anzeige des Schadens. -/
def bank : Bank := ⟨false, .empfangen ⟨2026, 10, 5⟩, none, false⟩

/-- **Zahlung an den Kunden:** wirkt gegenüber der Bank erst nach einem Monat ohne Widerspruch, bei angemeldeter Hypothek nur mit Zustimmung, und immer, wenn das Haus wieder steht. -/
theorem versvg_hypothek_zahlung :
    zahlungWirkt false false false bank ⟨2026, 11, 5⟩ = .nein ∧ zahlungWirkt false false false bank ⟨2026, 11, 6⟩ = .ja ∧
    zahlungWirkt false false false { bank with widerspruch := some ⟨2026, 11, 5⟩ } ⟨2026, 11, 6⟩ = .nein ∧
    zahlungWirkt false false false { bank with widerspruch := some ⟨2026, 11, 6⟩ } ⟨2026, 11, 9⟩ = .ja ∧
    zahlungWirkt false false false { bank with angemeldet := true } ⟨2026, 11, 6⟩ = .nein ∧
    zahlungWirkt false false false { bank with angemeldet := true, zugestimmt := true } ⟨2026, 10, 6⟩ = .ja ∧
    zahlungWirkt false false false { bank with anzeige := .keine } ⟨2027, 11, 6⟩ = .nein ∧
    zahlungWirkt false false false { bank with anzeige := .untunlich ⟨2026, 11, 2⟩ } ⟨2026, 12, 2⟩ = .nein ∧
    zahlungWirkt false false false { bank with anzeige := .untunlich ⟨2026, 11, 2⟩ } ⟨2026, 12, 3⟩ = .ja ∧
    zahlungWirkt false false true { bank with angemeldet := true } ⟨2026, 10, 6⟩ = .ja ∧
    darfHinterlegen { bank with widerspruch := some ⟨2026, 11, 5⟩ } = .ja ∧ darfHinterlegen { bank with widerspruch := some ⟨2026, 11, 6⟩ } = .nein ∧
    darfHinterlegen bank = .nein ∧ darfHinterlegen { bank with anzeige := .keine, widerspruch := some ⟨2026, 11, 6⟩ } = .ja := by decide +kernel

/-- **Mit Wiederaufbauklausel:** Ohne Sicherung gelten dieselben Regeln wie ohne Klausel. Ist der Wiederaufbau gesichert, ist offen, ob es Anzeige und Zustimmung braucht; mit ihnen wirkt die Zahlung jedenfalls. -/
theorem versvg_hypothek_zahlung_wiederaufbau :
    zahlungWirkt true true false { bank with angemeldet := true } ⟨2026, 10, 6⟩ = .offen ∧ zahlungWirkt true true false bank ⟨2026, 11, 5⟩ = .offen ∧
    zahlungWirkt true true false bank ⟨2026, 11, 6⟩ = .ja ∧ zahlungWirkt true true false { bank with angemeldet := true, zugestimmt := true } ⟨2026, 10, 6⟩ = .ja ∧
    zahlungWirkt true true true { bank with angemeldet := true } ⟨2026, 10, 6⟩ = .ja ∧ zahlungWirkt true false false { bank with angemeldet := true } ⟨2026, 11, 6⟩ = .nein ∧
    zahlungWirkt true false false bank ⟨2026, 11, 5⟩ = .nein ∧ zahlungWirkt true false false bank ⟨2026, 11, 6⟩ = .ja ∧
    zahlungWirkt false true false { bank with angemeldet := true } ⟨2026, 10, 6⟩ = .nein := by decide +kernel

/-- **Mitteilungen** bekommt nur die angemeldete Bank, immer schriftlich, über Schäden binnen einer Woche, sonst unverzüglich. -/
theorem versvg_hypothek_mitteilung :
    mussMitteilen true .zahlungsfrist = true ∧ mussMitteilen true .kuendigungWegenPraemie = true ∧ mussMitteilen true (.schaden false) = true ∧
    mussMitteilen true (.schaden true) = false ∧ mussMitteilen false (.schaden false) = false ∧
    richtigMitgeteilt (.schaden false) true false ⟨2026, 10, 6⟩ ⟨2026, 10, 13⟩ = .ja ∧ richtigMitgeteilt (.schaden false) true true ⟨2026, 10, 6⟩ ⟨2026, 10, 14⟩ = .nein ∧
    richtigMitgeteilt (.schaden false) false true ⟨2026, 10, 6⟩ ⟨2026, 10, 7⟩ = .nein ∧ richtigMitgeteilt .zahlungsfrist true true ⟨2026, 10, 6⟩ ⟨2026, 10, 7⟩ = .ja ∧
    richtigMitgeteilt .zahlungsfrist true false ⟨2026, 10, 6⟩ ⟨2026, 10, 12⟩ = .nein ∧ richtigMitgeteilt .kuendigungWegenPraemie true true ⟨2026, 10, 6⟩ ⟨2026, 10, 7⟩ = .ja ∧
    mussAuskunftGeben true true = true ∧ mussAuskunftGeben true false = false ∧ mussAuskunftGeben false true = false := by decide +kernel

/-- **Die Bank bekommt ihr Geld** auch nach einer Brandstiftung durch den Kunden. Bei unbezahlter Folgeprämie nur, wenn sie angemeldet ist, und nur bis einen Monat nach der Verständigung. -/
theorem versvg_hypothek_bank_geschuetzt :
    let t : Datum := ⟨2026, 11, 5⟩
    haftetDerBank true false .verhalten t = true ∧ haftetDerBank true false .ruecktrittDanach t = true ∧ haftetDerBank true true .erstpraemie t = false ∧
    haftetDerBank true true (.folgepraemie none) t = true ∧ haftetDerBank true false (.folgepraemie none) t = false ∧
    haftetDerBank true true (.folgepraemie (some ⟨2026, 10, 5⟩)) t = true ∧ haftetDerBank true true (.folgepraemie (some ⟨2026, 10, 4⟩)) t = false ∧
    haftetDerBank true false (.folgepraemie (some ⟨2026, 10, 5⟩)) t = false ∧ haftetDerBank false true .verhalten t = false := by decide

/-- **Ende:** Für die angemeldete Bank läuft der Schutz noch drei Monate ab der Verständigung, ohne Verständigung weiter. Bei einer unbezahlten Folgeprämie ist es ein Monat, auch hier erst ab der Verständigung. Keinen längeren Schutz gibt es bei unbezahlter erster Prämie oder mit ihrer Zustimmung. -/
theorem versvg_hypothek_ende :
    let e : Datum := ⟨2026, 12, 31⟩
    schutzDerBank true .ende e (some ⟨2026, 11, 20⟩) = .bis ⟨2027, 2, 20⟩ ∧ schutzDerBank true .ende e (some ⟨2026, 8, 3⟩) = .bis e ∧
    schutzDerBank true .ende e none = .weiter ∧ schutzDerBank false .ende e none = .bis e ∧ schutzDerBank true .erstpraemie e none = .bis e ∧
    schutzDerBank true (.folgepraemie none) e none = .weiter ∧ schutzDerBank true (.folgepraemie (some ⟨2026, 12, 10⟩)) e none = .bis ⟨2027, 1, 10⟩ ∧
    schutzDerBank true (.folgepraemie (some ⟨2026, 11, 20⟩)) e (some ⟨2026, 12, 20⟩) = .bis e ∧ schutzDerBank false (.folgepraemie none) e none = .bis e ∧
    schutzDerBank true .verschlechterung e none = .weiter ∧
    schutzDerBank true .mitZustimmung e none = .bis e ∧ schutzDerBank true .verschlechterung e (some ⟨2026, 11, 20⟩) = .bis ⟨2027, 2, 20⟩ ∧
    schutzDerBank true .nichtig e (some ⟨2026, 8, 3⟩) = .bis ⟨2026, 11, 3⟩ ∧ schutzDerBank true .nichtig e none = .weiter ∧
    schutzDerBank false .nichtig e none = .keiner := by decide

/-- **Übergang:** Der Versicherer bekommt die Hypothek in der Höhe seiner Zahlung, aber nicht zulasten einer anderen geschützten Bank mit gleichem oder späterem Rang. -/
theorem versvg_hypothek_uebergang :
    hypothekUebergegangen true 5000000 8000000 = 5000000 ∧ hypothekUebergegangen true 9000000 8000000 = 8000000 ∧ hypothekUebergegangen false 5000000 8000000 = 0 ∧
    gegenAndereBank true true = false ∧ gegenAndereBank true false = true ∧ gegenAndereBank false true = true := by decide

/-- **Weiter versichern** muss der Versicherer nur auf rechtzeitiges schriftliches Verlangen mit Zusage der Prämie. -/
theorem versvg_hypothek_fortsetzung :
    mussFortsetzen true true true true false = true ∧ mussFortsetzen false true true true false = false ∧ mussFortsetzen true false true true false = false ∧
    mussFortsetzen true true false true false = false ∧ mussFortsetzen true true true false false = false ∧ mussFortsetzen true true true true true = false := by
  decide

/-- **Kündigung durch den Kunden:** Ist die Hypothek angemeldet, braucht er den Nachweis einen Monat vor dem Ende, außer nach einem Schaden oder einem Kauf. -/
theorem versvg_hypothek_kuendigung :
    let e : Datum := ⟨2026, 12, 31⟩
    kundeKannKuendigen true false none e = false ∧ kundeKannKuendigen true false (some ⟨2026, 11, 30⟩) e = true ∧
    kundeKannKuendigen true false (some ⟨2026, 12, 1⟩) e = false ∧ kundeKannKuendigen true false (some ⟨2026, 11, 30⟩) ⟨2026, 12, 30⟩ = true ∧
    kundeKannKuendigen true true none e = true ∧ kundeKannKuendigen false false none e = true := by decide

/-- **Umzug:** Hat die Bank ihre neue Anschrift nicht gemeldet, genügt der eingeschriebene Brief an die alte. -/
theorem versvg_hypothek_umzug :
    zugang true true none ⟨2026, 10, 7⟩ = some ⟨2026, 10, 7⟩ ∧ zugang true false none ⟨2026, 10, 7⟩ = none ∧
    zugang false true (some ⟨2026, 10, 9⟩) ⟨2026, 10, 7⟩ = some ⟨2026, 10, 9⟩ := by decide

/-- **Andere Rechte:** Reallast und Fruchtgenuss sind ähnlich geschützt. Die eigene Hypothek des Kunden nicht. -/
theorem versvg_hypothek_andere_rechte :
    gilt .hypothek .uebergang = true ∧ gilt .reallast .uebergang = true ∧ gilt .befriedigungsrecht .schutz = true ∧ gilt .fruchtgenuss .schutz = true ∧
    gilt .fruchtgenuss .uebergang = false ∧ gilt .eigeneHypothek .schutz = false ∧ gilt .eigeneHypothek .uebergang = false ∧ gilt .eigeneHypothek .zahlung = true := by
  decide

end AustrianLawLean.VersVG.Hypothek
