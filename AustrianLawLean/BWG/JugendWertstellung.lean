import AustrianLawLean.BWG.SorgfaltGeltung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Jugendliche, Wertstellung und Einlagensicherungs-Information (§§ 36, 37, 37a BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 36 (`NOR40014743`), § 37 (`NOR40200733`), § 37a (`NOR40174436`).

Zitate:
* **§ 36 BWG:**
  * § 36 Satz 1: „Kreditinstitute haben in ihren Geschäftsbeziehungen zu Jugendlichen (Personen, die das 18. Lebensjahr noch nicht beendet haben) folgende Sorgfaltspflichten zu beachten:“
  * § 36 Z 1: „Liegt bei Jugendlichen eine ausdrückliche Zustimmung des gesetzlichen Vertreters nicht vor, ist die Ausgabe von Karten für den Bargeldbezug sowie die Ausgabe von Scheckkarten nicht vor Vollendung des 18. Lebensjahres, bei Vorliegen von regelmäßigen Einkünften nicht vor Vollendung des 17. Lebensjahres des Jugendlichen zulässig;“
  * § 36 Z 2: „der Geldbezug von Jugendlichen durch Geldausgabeautomaten ist auf wöchentlich 400 Euro zu begrenzen;“
  * § 36 Z 3: „Z 1 und 2 gelten nicht für Karten, die lediglich zur Abhebung beim ausgebenden Kreditinstitut dienen, sofern dieses die Möglichkeit hat, im Einzelfall über die Berechtigung zur Abhebung zu entscheiden, wenn dadurch eine Kontoüberziehung erfolgen würde;“
  * § 36 Z 4: „vor der Ausgabe von Scheckformularen an Jugendliche hat das Kreditinstitut die Ordnungsgemäßheit der bisherigen Kontogestion, insbesondere den gegenwärtigen Kontostand, zu prüfen.“
* **§ 37 BWG:**
  * § 37 Abs 1 Satz 1: „Kreditinstitute haben im Geldverkehr mit Verbrauchern im Sinn des § 1 Abs. 1 Z 2 KSchG Beträge im Zusammenhang mit Spareinlagen, Kreditkonten oder Girokonten, sofern diese nicht unter den Anwendungsbereich der §§ 77 und 78 ZaDiG 2018 fallen,“
  * § 37 Abs 1 Z 1 Satz 1: „spätestens taggleich“
  * § 37 Abs 1 Z 1 lit a: „mit dem Eingang beim Empfängerinstitut auf dem Empfängerkonto oder“
  * § 37 Abs 1 Z 1 lit b: „mit der Entgegennahme von Bareinzahlungen am Verbraucherkonto“
  * § 37 Abs 1 Z 1 Schlussteil: „wertzustellen, wenn der Betrag in derselben Währung einlangt, in der das Verbraucherkonto geführt wird und“
  * § 37 Abs 1 Z 2: „taggleich weiterzuleiten, wobei § 72 ZaDiG 2018 anzuwenden ist.“
  * § 37 Abs 1 Schlussteil: „Der Betrag ist unverzüglich nach Einlangen beim Empfängerinstitut am Verbraucherkonto gutzuschreiben und verfügbar zu machen.“
  * § 37 Abs 2 Satz 1: „In allen übrigen Fällen des Geldverkehrs mit Verbrauchern, die weder unter Abs. 1 noch unter den Anwendungsbereich des ZaDiG 2018 fallen, haben Kreditinstitute die Beträge spätestens am auf die Verfügbarkeit folgenden Werktag auf dem Empfängerkonto zu berücksichtigen oder am auf die Verfügbarkeit folgenden Bankarbeitstag weiterzuleiten.“
  * § 37 Abs 2 Satz 2: „Die Verfügbarkeit tritt sofort bei Erhalt des Betrages oder bei Erhalt des Zahlungsauftrages unter Berücksichtigung allfälliger Valutierungsaufträge ein.“
* **§ 37a BWG:**
  * § 37a Abs 1 Satz 1: „Mitgliedsinstitute gemäß § 7 Abs. 1 Z 21 ESAEG haben dem Einleger im Sinne des § 7 Abs. 1 Z 6 ESAEG vor Abschluss eines Vertrages über die Entgegennahme von Einlagen den Informationsbogen gemäß der Anlage zu § 37a über die Zugehörigkeit zu einer Sicherungseinrichtung zur Verfügung zu stellen.“
  * § 37a Abs 1 Satz 2: „Die Website des Einlagensicherungssystems, dem das Mitgliedsinstitut gemäß § 7 Abs. 1 Z 21 ESAEG angehört, ist auf dem Informationsbogen anzugeben.“
  * § 37a Abs 1 Satz 3: „Die Einleger haben den Empfang dieses Informationsbogens zu bestätigen, wobei diese Bestätigung in Fällen des Abs. 3 auch im elektronischen Wege erfolgen kann.“
  * § 37a Abs 1 Satz 4: „Der Informationsbogen gemäß der Anlage zu § 37a ist in der Sprache zur Verfügung zu stellen, auf die sich das Mitgliedsinstitut und der Einleger bei Eröffnung des Kontos verständigt haben.“
  * § 37a Abs 2 Satz 1: „Die Bestätigung, dass es sich bei den Einlagen um erstattungsfähige Einlagen handelt, erhalten die Einleger auf ihren Kontoauszügen, einschließlich eines Verweises auf den Informationsbogen gemäß der Anlage zu § 37a; bei Spareinlagen gemäß § 31 und 32 BWG hat diese Bestätigung über die Erstattungsfähigkeit der Einlagen einschließlich des Verweises auf den Informationsbogen mittels Vermerk in der Sparurkunde zu erfolgen.“
  * § 37a Abs 2 Satz 2: „Der Informationsbogen gemäß der Anlage zu § 37a wird dem Einleger mindestens einmal jährlich zur Verfügung gestellt.“
  * § 37a Abs 3 Satz 1: „Nutzt ein Einleger das Internetbanking, so können die Informationen gemäß Abs. 1 und 2 elektronisch zugänglich gemacht oder mitgeteilt werden.“
  * § 37a Abs 3 Satz 2: „Auf Wunsch des Einlegers sind sie in Papierform zur Verfügung zu stellen.“
  * § 37a Abs 4 Satz 1: „Die Information gemäß Abs. 1 und 2 darf zu Werbezwecken nur einen Hinweis auf die Sicherungseinrichtung zur Sicherung des Produkts, auf das in der Werbung Bezug genommen wird, enthalten und die Funktionsweise der Sicherungseinrichtung sachlich beschreiben.“
  * § 37a Abs 4 Satz 2: „Ein Verweis auf eine unbegrenzte Deckung von Einlagen ist unzulässig.“
  * § 37a Abs 5 Satz 1: „Im Falle einer Verschmelzung, einer Umwandlung von Tochterunternehmen in Zweigstellen oder ähnlicher Vorgänge sind die Einleger mindestens einen Monat bevor die Verschmelzung, die Umwandlung oder ein ähnlicher Vorgang Rechtswirkung erlangt darüber“
  * § 37a Abs 5 Z 1: „im Amtsblatt zur Wiener Zeitung oder sonst in wenigstens einer Zeitung mit Verbreitung im gesamten Bundesgebiet und“
  * § 37a Abs 5 Z 2: „in elektronischer Form auf der Internet-Seite des Mitgliedsinstitutes gemäß § 7 Abs. 1 Z 21 ESAEG“
  * § 37a Abs 5 Schlussteil Satz 1: „zu informieren, es sei denn, die FMA stimmt aus Gründen des Geschäftsgeheimnisses oder der Stabilität des Finanzsystems einer kürzeren Frist zu.“
  * § 37a Abs 5 Schlussteil Satz 2: „Die Einleger erhalten die Möglichkeit, innerhalb einer Frist von drei Monaten nach Mitteilung der Verschmelzung oder der Umwandlung oder des ähnlichen Vorgangs ihre erstattungsfähigen Einlagen einschließlich aller aufgelaufenen Zinsen und Vorteile, soweit sie über die Deckungssumme gemäß § 7 Abs. 1 Z 5 ESAEG hinausgehen, höchstens jedoch den Betrag zum Zeitpunkt des Vorgangs, abzuheben oder auf ein anderes Kreditinstitut zu übertragen.“
  * § 37a Abs 5 Schlussteil Satz 3: „Das CRR-Kreditinstitut darf für diese Abhebung oder Übertragung kein Entgelt einheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze; Justiz, VwGH, VfGH): „BWG §36“, „§37“, „§37a“ und „BWG 1993 §…“. Die Volltextsuche ist nicht gemacht.
* **OGH RS0109419 (1 Ob 31/98k):** Es besteht keine gesetzliche Verpflichtung, das Einkommen einer knapp Neunzehnjährigen bei Gewährung eines Kredits über deren bzw die Angaben des Dienstgebers hinaus zu überprüfen; »Auch aus § 36 BWG ergibt sich keine derartige Sorgfaltspflicht.«

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Ein Lebensjahr ist mit Beginn des Geburtstages vollendet. „Regelmäßige Einkünfte“, „ausdrückliche Zustimmung“ und die Wochensumme der Bargeldbezüge sind Eingaben. Beim „folgenden Werktag“ ist offen, ob der Samstag zählt. Bankarbeitstag ist jeder Tag außer Samstag, Sonntag, Feiertag, Karfreitag und 24. Dezember. Die Monatsfristen des § 37a Abs 5 sind vom Tag der Mitteilung gerechnet. Beträge in Cent. Die Anlage zu § 37a (Informationsbogen) ist nicht abgebildet.

## Nicht modelliert

* @nicht-modelliert p37/abs1/s1: Unverzügliche Gutschrift und Verfügbarkeit nach Einlangen; „unverzüglich“ ohne Maßstab.
* @nicht-modelliert p37/abs2/satz2: Wann der Betrag verfügbar ist, ist bei der Eingabe des Tages vorausgesetzt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 37, 37a BWG: Karten und Bargeldlimit für Jugendliche, Wertstellungstag, Einlagensicherungs-Information, Verschmelzung | `bwg_jugend`, `bwg_wertstellung`, `bwg_einlageninformation`

namespace AustrianLawLean.BWG.JugendWertstellung

open Grundlagen.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.SorgfaltGeltung

/-- Jugendlich ist, wer das 18. Lebensjahr noch nicht beendet hat.
    * @key p36/t1/satz1 -/
def jugendlich (geburt tag : Datum) : Bool := Datum.lt tag (Datum.plusJahre geburt 18)

/-- Was § 36 sagt. Das Fehlen eines Verbots heißt nicht, dass die Ausgabe oder Abhebung sonst erlaubt ist. -/
inductive Jugendfolge where
  /-- § 36 verbietet es. -/
  | unzulaessig
  /-- § 36 verbietet es nicht; andere Regeln (Geschäftsfähigkeit, Vertrag) gelten weiter. -/
  | keinVerbot
  /-- § 36 gilt für das Institut nicht oder unklar. -/
  | offen
  deriving DecidableEq, Repr

/-- Karte oder Scheckkarte: Die Lage. -/
structure Kartenwunsch where
  /-- Geburtstag. -/
  geburt : Datum
  /-- Ausdrückliche Zustimmung der gesetzlichen Vertretung. -/
  zustimmung : Bool
  /-- Regelmäßige Einkünfte. -/
  regelmaessigeEinkuenfte : Bool
  /-- Die Karte dient nur zur Abhebung beim ausgebenden Institut, und dieses kann im Einzelfall über die Berechtigung entscheiden,
      wenn dadurch das Konto überzogen würde (Z 3). -/
  nurEigeneAbhebungMitPruefung : Bool
  deriving DecidableEq, Repr

/-- Darf die Karte am Tag `tag` ausgegeben werden? Ohne Zustimmung nicht vor 18, mit regelmäßigen Einkünften nicht vor 17.
    * @key p36/z1
    * @key p36/z3 -/
def karte (investment : Bool) (u : Umfang) (k : Kartenwunsch) (tag : Datum) : Jugendfolge :=
  if gilt investment u .jugend != .ja then .offen
  else if !jugendlich k.geburt tag || k.zustimmung || k.nurEigeneAbhebungMitPruefung then .keinVerbot
  else if Datum.lt tag (Datum.plusJahre k.geburt (if k.regelmaessigeEinkuenfte then 17 else 18)) then .unzulaessig
  else .keinVerbot

/-- Wochenlimit am Geldausgabeautomaten, in Cent. -/
def wochenlimitCent : Nat := 40000

/-- Darf eine Jugendliche oder ein Jugendlicher am Automaten noch `betrag` abheben, wenn in dieser Woche schon `schonCent`
    abgehoben sind? Über 400 Euro je Woche nein; die Zustimmung der Eltern hebt das nicht auf.
    * @key p36/z2
    * @key p36/z3 -/
def automat (investment : Bool) (u : Umfang) (k : Kartenwunsch) (tag : Datum) (schonCent betragCent : Nat) : Jugendfolge :=
  if gilt investment u .jugend != .ja then .offen
  else if jugendlich k.geburt tag && !k.nurEigeneAbhebungMitPruefung && decide (wochenlimitCent < schonCent + betragCent) then .unzulaessig
  else .keinVerbot

/-- Darf das Institut Scheckformulare an Jugendliche ausgeben? Nicht, ohne vorher die Ordnungsmäßigkeit der Kontoführung und den
    Kontostand geprüft zu haben.
    * @key p36/z4 -/
def scheckformulare (investment : Bool) (u : Umfang) (geburt tag : Datum) (kontoGeprueft : Bool) : Jugendfolge :=
  if gilt investment u .jugend != .ja then .offen
  else if jugendlich geburt tag && !kontoGeprueft then .unzulaessig
  else .keinVerbot

/-- Der Geldverkehr, auf den § 37 angewendet wird. -/
structure Zahlung where
  /-- Gegenüber einer Verbraucherin oder einem Verbraucher. -/
  verbraucher : Bool
  /-- Spareinlage, Kreditkonto oder Girokonto. -/
  sparKreditOderGirokonto : Bool
  /-- Der Betrag langt in der Währung des Kontos ein. -/
  gleicheWaehrung : Bool
  /-- Die Zahlung fällt unter das ZaDiG 2018. -/
  zaDiG : Bool
  /-- Insbesondere fällt sie unter die §§ 77 und 78 ZaDiG 2018. -/
  zaDiGWertstellung : Bool
  deriving DecidableEq, Repr

/-- Was das Institut mit dem Betrag tut. -/
inductive Vorgang where
  /-- Gutschrift mit Wertstellung auf dem Empfängerkonto. -/
  | gutschrift
  /-- Weiterleitung an ein anderes Institut. -/
  | weiterleitung
  deriving DecidableEq, Repr

/-- Fällt die Zahlung unter § 37 Abs 1? Die gleiche Währung verlangt nur die Z 1 (Wertstellung), nicht die Z 2 (Weiterleitung).
    * @key p37/abs1/satz1 -/
def unterAbs1 (v : Vorgang) (z : Zahlung) : Bool :=
  z.verbraucher && z.sparKreditOderGirokonto && !z.zaDiGWertstellung && (v == .weiterleitung || z.gleicheWaehrung)

/-- Ist am Tag `wert` rechtzeitig wertgestellt beziehungsweise weitergeleitet, wenn der Betrag am Tag `eingang` eingegangen oder
    verfügbar ist? Nach Abs 1 taggleich; nach Abs 2 die Gutschrift spätestens am folgenden Werktag, die Weiterleitung am folgenden
    Bankarbeitstag. Außerhalb beider Absätze (ZaDiG, Unternehmergeschäft) `offen`.
    * @key p37/abs1/z1/satz1
    * @key p37/abs1/z1/lita
    * @key p37/abs1/z1/litb
    * @key p37/abs1/z1/s1
    * @key p37/abs1/z2
    * @key p37/abs2/satz1 -/
def rechtzeitigWertgestellt (investment : Bool) (u : Umfang) (v : Vorgang) (z : Zahlung) (eingang wert : Datum) : Wertung :=
  if unterAbs1 v z then nurWennGilt investment u .wertstellung (if Datum.le wert eingang then .ja else .nein)
  else if z.verbraucher && !z.zaDiG then
    nurWennGilt investment u .wertstellung
      (match v with
       | .gutschrift => Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage eingang 1) wert
       | .weiterleitung => if Datum.le wert (Fristende.fristendeAvg33 (Datum.plusTage eingang 1)) then .ja else .nein)
  else .offen

/-- Genügt der Informationsbogen vor Vertragsabschluss? Nach der Anlage, mit Website der Sicherungseinrichtung, in der
    vereinbarten Sprache und mit bestätigtem Empfang.
    * @key p37a/abs1/satz1
    * @key p37a/abs1/satz2
    * @key p37a/abs1/satz3
    * @key p37a/abs1/satz4 -/
def informationsbogenGenuegt (investment : Bool) (u : Umfang) (vorVertragsabschluss nachAnlage mitWebsite inVereinbarterSprache
    empfangBestaetigt : Bool) : Wertung :=
  nurWennGilt investment u .information
    (if vorVertragsabschluss && nachAnlage && mitWebsite && inVereinbarterSprache && empfangBestaetigt then .ja else .nein)

/-- Wo steht die Bestätigung der Erstattungsfähigkeit? -/
inductive Bestaetigungsort where
  /-- Auf dem Kontoauszug mit Verweis auf den Informationsbogen. -/
  | kontoauszug
  /-- Als Vermerk in der Sparurkunde. -/
  | sparurkunde
  deriving DecidableEq, Repr

/-- Bei Spareinlagen steht die Bestätigung in der Sparurkunde, sonst auf dem Kontoauszug.
    * @key p37a/abs2/satz1 -/
def bestaetigungsort (spareinlage : Bool) : Bestaetigungsort := if spareinlage then .sparurkunde else .kontoauszug

/-- Wurde der Informationsbogen oft genug zur Verfügung gestellt? Mindestens einmal jährlich: innerhalb von zwölf Monaten ja,
    ist ein ganzes Kalenderjahr ausgelassen nein, sonst je nach Lesart.
    * @key p37a/abs2/satz2 -/
def jaehrlichGenuegt (investment : Bool) (u : Umfang) (letzter naechster : Datum) : Wertung :=
  nurWennGilt investment u .information
    (if Datum.le naechster (Datum.plusJahre letzter 1) then .ja
     else if letzter.jahr + 1 < naechster.jahr then .nein else .offen)

/-- Wie die Information übermittelt werden darf, wenn der Einleger Internetbanking nutzt: elektronisch, auf Wunsch in Papierform.
    * @key p37a/abs3/satz1
    * @key p37a/abs3/satz2 -/
def elektronischGenuegt (investment : Bool) (u : Umfang) (internetbanking papierGewuenscht : Bool) : Wertung :=
  nurWennGilt investment u .information (if internetbanking && !papierGewuenscht then .ja else .nein)

/-- Darf so geworben werden? Ein Verweis auf eine unbegrenzte Deckung ist unzulässig; erlaubt ist nur der Hinweis auf die
    Sicherungseinrichtung mit sachlicher Beschreibung.
    * @key p37a/abs4/satz1
    * @key p37a/abs4/satz2 -/
def werbung (investment : Bool) (u : Umfang) (unbegrenzteDeckung mehrAlsHinweisUndSachlicheBeschreibung : Bool) : Wertung :=
  nurWennGilt investment u .information
    (if unbegrenzteDeckung || mehrAlsHinweisUndSachlicheBeschreibung then .nein else .offen)

/-- Sind die Einleger rechtzeitig informiert? Mindestens einen Monat vor Wirksamwerden; mit Zustimmung der FMA zu einer kürzeren
    Frist hängt es an deren Dauer.
    * @key p37a/abs5/satz1 -/
def vorgangInfoRechtzeitig (investment : Bool) (u : Umfang) (mitteilung wirksam : Datum) (fmaKuerzereFrist : Bool) : Wertung :=
  nurWennGilt investment u .information
    (if Datum.le (Datum.plusMonate mitteilung 1) wirksam then .ja else if fmaKuerzereFrist then .offen else .nein)

/-- Ist die Mitteilung richtig bekanntgemacht? Im Amtsblatt zur Wiener Zeitung oder in einer bundesweiten Zeitung **und** auf der
    Website des Instituts.
    * @key p37a/abs5/z1
    * @key p37a/abs5/z2
    * @key p37a/abs5/s1/satz1 -/
def bekanntgemacht (investment : Bool) (u : Umfang) (amtsblattOderZeitung website : Bool) : Wertung :=
  nurWennGilt investment u .information (if amtsblattOderZeitung && website then .ja else .nein)

/-- Ist die Abhebung oder Übertragung noch innerhalb von drei Monaten nach der Mitteilung?
    * @key p37a/abs5/s1/satz2 -/
def abhebungRechtzeitig (mitteilung tag : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate mitteilung 3) tag

/-- Was in dieser Frist entgeltfrei abgehoben oder übertragen werden darf: das Guthaben über der Deckungssumme, höchstens der
    Stand beim Vorgang. Beträge in Cent.
    * @key p37a/abs5/s1/satz2 -/
def abziehbarCent (guthabenCent standBeimVorgangCent deckungCent : Nat) : Nat := min (guthabenCent - deckungCent) standBeimVorgangCent

/-- Darf das CRR-Kreditinstitut dafür ein Entgelt einheben?
    * @key p37a/abs5/s1/satz3 -/
def entgeltErlaubt (crrKreditinstitut : Bool) : Wertung := if crrKreditinstitut then .nein else .offen

/-- Muster: sechzehnjährig am 2. Jänner 2027, ohne Zustimmung und ohne Einkünfte. -/
def sechzehn : Kartenwunsch := ⟨⟨2010, 5, 1⟩, false, false, false⟩

set_option maxRecDepth 8192 in
/-- **Jugendliche:** Karte ohne Zustimmung nicht vor 18 (mit Einkünften vor 17), Wochenlimit 400 Euro, Scheckformulare nach Prüfung. -/
theorem bwg_jugend :
    jugendlich ⟨2009, 1, 2⟩ ⟨2027, 1, 1⟩ = true ∧ jugendlich ⟨2009, 1, 2⟩ ⟨2027, 1, 2⟩ = false ∧
    karte false .keine sechzehn ⟨2027, 1, 2⟩ = .unzulaessig ∧
    karte false .keine { sechzehn with zustimmung := true } ⟨2027, 1, 2⟩ = .keinVerbot ∧
    karte false .keine { sechzehn with nurEigeneAbhebungMitPruefung := true } ⟨2027, 1, 2⟩ = .keinVerbot ∧
    karte false .keine { sechzehn with regelmaessigeEinkuenfte := true } ⟨2027, 4, 30⟩ = .unzulaessig ∧
    karte false .keine { sechzehn with regelmaessigeEinkuenfte := true } ⟨2027, 5, 1⟩ = .keinVerbot ∧
    karte false .keine sechzehn ⟨2028, 4, 30⟩ = .unzulaessig ∧ karte false .keine sechzehn ⟨2028, 5, 1⟩ = .keinVerbot ∧
    karte false .ganz sechzehn ⟨2027, 1, 2⟩ = .offen ∧
    automat false .keine sechzehn ⟨2027, 1, 2⟩ 30000 10000 = .keinVerbot ∧
    automat false .keine sechzehn ⟨2027, 1, 2⟩ 30000 10001 = .unzulaessig ∧
    automat false .keine { sechzehn with zustimmung := true } ⟨2027, 1, 2⟩ 40000 1 = .unzulaessig ∧
    automat false .keine { sechzehn with nurEigeneAbhebungMitPruefung := true } ⟨2027, 1, 2⟩ 40000 1 = .keinVerbot ∧
    automat false .keine sechzehn ⟨2028, 5, 1⟩ 40000 1 = .keinVerbot ∧ automat false .ganz sechzehn ⟨2027, 1, 2⟩ 40000 1 = .offen ∧
    scheckformulare false .keine ⟨2010, 5, 1⟩ ⟨2027, 1, 2⟩ false = .unzulaessig ∧
    scheckformulare false .keine ⟨2010, 5, 1⟩ ⟨2027, 1, 2⟩ true = .keinVerbot ∧
    scheckformulare false .keine ⟨2008, 5, 1⟩ ⟨2027, 1, 2⟩ false = .keinVerbot ∧
    scheckformulare false .ganz ⟨2010, 5, 1⟩ ⟨2027, 1, 2⟩ false = .offen := by
  decide

/-- Muster: Girokontoeingang eines Verbrauchers in Kontowährung außerhalb des ZaDiG. -/
def eingangGiro : Zahlung := ⟨true, true, true, false, false⟩

set_option maxRecDepth 8192 in
/-- **Wertstellung:** taggleich nach Abs 1 (auch bei ZaDiG ohne §§ 77, 78), sonst folgender Werktag; Freitag zu Samstag oder Montag.
    Weitergeleitet wird in jeder Währung taggleich, nach Abs 2 am folgenden Bankarbeitstag (nach Freitag der Montag). -/
theorem bwg_wertstellung :
    rechtzeitigWertgestellt false .keine .gutschrift eingangGiro ⟨2027, 1, 7⟩ ⟨2027, 1, 7⟩ = .ja ∧
    rechtzeitigWertgestellt false .keine .gutschrift eingangGiro ⟨2027, 1, 7⟩ ⟨2027, 1, 8⟩ = .nein ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with zaDiG := true } ⟨2027, 1, 7⟩ ⟨2027, 1, 8⟩ = .nein ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with zaDiG := true, zaDiGWertstellung := true } ⟨2027, 1, 7⟩ ⟨2027, 1, 7⟩ = .offen ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with gleicheWaehrung := false } ⟨2027, 1, 7⟩ ⟨2027, 1, 8⟩ = .ja ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with sparKreditOderGirokonto := false } ⟨2027, 1, 7⟩ ⟨2027, 1, 12⟩ = .nein ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with gleicheWaehrung := false } ⟨2027, 1, 8⟩ ⟨2027, 1, 9⟩ = .ja ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with gleicheWaehrung := false } ⟨2027, 1, 8⟩ ⟨2027, 1, 11⟩ = .offen ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with gleicheWaehrung := false } ⟨2027, 1, 8⟩ ⟨2027, 1, 12⟩ = .nein ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with verbraucher := false } ⟨2027, 1, 7⟩ ⟨2027, 1, 7⟩ = .offen ∧
    rechtzeitigWertgestellt false .keine .gutschrift { eingangGiro with gleicheWaehrung := false } ⟨2027, 1, 11⟩ ⟨2027, 1, 13⟩ = .nein ∧
    rechtzeitigWertgestellt false .keine .weiterleitung { eingangGiro with gleicheWaehrung := false } ⟨2027, 1, 7⟩ ⟨2027, 1, 7⟩ = .ja ∧
    rechtzeitigWertgestellt false .keine .weiterleitung { eingangGiro with gleicheWaehrung := false } ⟨2027, 1, 7⟩ ⟨2027, 1, 8⟩ = .nein ∧
    rechtzeitigWertgestellt false .keine .weiterleitung { eingangGiro with sparKreditOderGirokonto := false } ⟨2027, 1, 8⟩ ⟨2027, 1, 11⟩ = .ja ∧
    rechtzeitigWertgestellt false .keine .weiterleitung { eingangGiro with sparKreditOderGirokonto := false } ⟨2027, 1, 8⟩ ⟨2027, 1, 12⟩ = .nein ∧
    rechtzeitigWertgestellt false .keine .weiterleitung { eingangGiro with sparKreditOderGirokonto := false } ⟨2027, 1, 11⟩ ⟨2027, 1, 12⟩ = .ja ∧
    rechtzeitigWertgestellt false .keine .weiterleitung { eingangGiro with sparKreditOderGirokonto := false } ⟨2027, 1, 11⟩ ⟨2027, 1, 13⟩ = .nein ∧
    rechtzeitigWertgestellt false .ganz .gutschrift eingangGiro ⟨2027, 1, 7⟩ ⟨2027, 1, 8⟩ = .offen := by
  decide

set_option maxRecDepth 8192 in
/-- **Information:** Bogen vor Vertragsabschluss, Bestätigungsort, jährlich, elektronisch, Werbung, Verschmelzung und Abhebung. -/
theorem bwg_einlageninformation :
    informationsbogenGenuegt false .keine true true true true true = .ja ∧
    informationsbogenGenuegt false .keine false true true true true = .nein ∧
    informationsbogenGenuegt false .keine true false true true true = .nein ∧
    informationsbogenGenuegt false .keine true true false true true = .nein ∧
    informationsbogenGenuegt false .keine true true true false true = .nein ∧
    informationsbogenGenuegt false .keine true true true true false = .nein ∧
    bestaetigungsort true = .sparurkunde ∧ bestaetigungsort false = .kontoauszug ∧
    jaehrlichGenuegt false .keine ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧ jaehrlichGenuegt false .keine ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .offen ∧
    jaehrlichGenuegt false .keine ⟨2027, 12, 31⟩ ⟨2029, 1, 1⟩ = .nein ∧
    elektronischGenuegt false .keine true false = .ja ∧ elektronischGenuegt false .keine true true = .nein ∧
    elektronischGenuegt false .keine false false = .nein ∧
    werbung false .keine true false = .nein ∧ werbung false .keine false true = .nein ∧ werbung false .keine false false = .offen ∧
    vorgangInfoRechtzeitig false .keine ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ false = .ja ∧
    vorgangInfoRechtzeitig false .keine ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ false = .nein ∧
    vorgangInfoRechtzeitig false .keine ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ true = .offen ∧
    bekanntgemacht false .keine true true = .ja ∧ bekanntgemacht false .keine false true = .nein ∧
    bekanntgemacht false .keine true false = .nein ∧
    abhebungRechtzeitig ⟨2027, 2, 2⟩ ⟨2027, 5, 2⟩ = .ja ∧ abhebungRechtzeitig ⟨2027, 2, 2⟩ ⟨2027, 5, 4⟩ = .nein ∧
    abziehbarCent 15000000 14000000 10000000 = 5000000 ∧ abziehbarCent 15000000 3000000 10000000 = 3000000 ∧
    abziehbarCent 9000000 9000000 10000000 = 0 ∧ entgeltErlaubt true = .nein ∧ entgeltErlaubt false = .offen := by
  decide

end AustrianLawLean.BWG.JugendWertstellung
