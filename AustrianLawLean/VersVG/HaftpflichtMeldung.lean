import AustrianLawLean.VersVG.Anzeige
import AustrianLawLean.VersVG.Hagel
import AustrianLawLean.VersVG.Obliegenheit

/-!
# Haftpflichtversicherung: Meldung und Kündigung (§§ 153, 158, 158a VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 153 (`NOR12026576`), § 158 (`NOR12037695`, bis 1994 `NOR12026581`), § 158a (`NOR12037696`, bis 1994 `NOR12026582`).

* **Binnen einer Woche melden:** alles, wofür der Kunde haften könnte, und noch einmal, wenn der Geschädigte Geld verlangt. Es genügt, die Meldung in der Woche abzuschicken.
* **Sofort melden:** eine Klage, eine Streitverkündung oder ein Verfahren wegen des Vorfalls, etwa ein Strafverfahren gegen den Kunden.
* **Nach einem Schaden kündigen:** Beide Seiten dürfen das, binnen eines Monats, nachdem der Versicherer den Anspruch anerkannt oder die fällige Zahlung verweigert hat. Lässt er prozessieren, läuft der Monat ab dem rechtskräftigen Urteil.
* **Wann der Vertrag dann endet:** Kündigt der Versicherer, frühestens nach einem Monat. Kündigt der Kunde, spätestens zum Ende der laufenden Versicherungsperiode.

## Rechtsprechung

Abfrage wie in `VersVG.Haftpflicht`.

* **OGH 7 Ob 111/22g** (`ECLI:AT:OGH0002:2022:0070OB00111.22G.1213.000`): Zu melden ist, sobald dem Kunden »klar werden muss, dass zumindest Schadenersatzverpflichtungen erwachsen könnten«, auch wenn noch niemand etwas verlangt. Schaden, Forderung und Klage sind jeweils eigens zu melden. Ergangen zu Versicherungsbedingungen, mit Verweis auf § 153.
* **OGH RS0080660** (`ECLI:AT:OGH0002:1934:RS0080660`): Es genügt, wenn der Geschädigte den Schaden meldet. Das betrifft die Meldung des Vorfalls; für Forderung und Klage ist es nicht entschieden (`offen`).
* **OGH RS0080606** (`ECLI:AT:OGH0002:1995:RS0080606`): Für den Kündigungsmonat zählt schon die erste Zahlung des Versicherers als Anerkenntnis.
* **OGH RS0117830** (`ECLI:AT:OGH0002:2003:RS0117830`), zur Haftpflichtversicherung: Eine Klausel, die das Kündigungsrecht für beide gleich regelt, ist trotzdem unzulässig, wenn sie den Kunden zu stark einschränkt.

## Befunde

* **Dreimal melden** (`versvg_haftpflicht_melden`): Wer den Unfall gemeldet hat, muss auch die Forderung und später die Klage melden.
* **Verspätet, aber nicht verloren** (`versvg_haftpflicht_zu_spaet`): Der Schutz geht nur verloren, wenn der Vertrag das vorsieht, der Versicherer nicht anders rechtzeitig davon erfuhr und den Kunden mehr als leichte Fahrlässigkeit trifft. Fehlt der Vorsatz, dem Versicherer zu schaden, dann nur soweit die Verspätung etwas geändert hat.
* **Klage bringt neue Kündigungsmöglichkeit** (`versvg_haftpflicht_kuendigung`): Nach einem vom Versicherer gewollten Prozess kann man noch einen Monat ab Rechtskraft kündigen, auch wenn der Unfall Jahre her ist.

## Auslegung

* **Beginn der Woche:** § 153 Abs 1 nennt ihn nicht. Das Modell zählt ab dem Tag, an dem dem Kunden seine mögliche Haftung klar sein muss (7 Ob 111/22g). Ein freier Tag am Ende verschiebt die Frist wie sonst im Zivilrecht.
* **Weisung zum Prozess:** Das Recht zu kündigen entsteht mit der Weisung, der Monat läuft erst ab Rechtskraft. Ob man schon dazwischen kündigen kann, sagt § 158 nicht klar: `offen`.
* **Zu Recht abgelehnt:** Nur die Verweigerung einer *fälligen* Entschädigung gibt das Kündigungsrecht nach § 158 (Wortlaut).
* **Prämie:** Bei Verträgen ab 1995 gilt § 40, also die Prämie bis zum Ende des Vertrags. Bei älteren Verträgen behält der Versicherer die Prämie der ganzen Periode, wenn der Kunde kündigt (§ 158 Abs 3 alt, § 191b Abs 2).
* **Klauseln:** Bei Verträgen vor 1995 schützte § 158a vom § 154 nur den Absatz 1 und regelte die Kündigung nicht.

## Zeitlicher Bereich

§ 153 seit 6. April 1959 unverändert, §§ 158 und 158a neu seit 1. Jänner 1995.

## Nicht modelliert

* Welche Angaben die Meldung enthalten muss, und die Auskunft nach § 34 (`VersVG.Anzeige`).
* Ob eine Klausel über die Kündigung den Kunden zu stark einschränkt; die Funktion fragt danach.
* Eine Kündigung, die der andere Teil trotz falschem Termin gelten lässt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 153, 158, 158a VersVG (Haftpflichtversicherung: Meldung, Kündigung nach einem Schaden, Klauseln), OGH 7 Ob 111/22g, RS0080606, RS0117830 | `versvg_haftpflicht_melden`, `versvg_haftpflicht_woche`, `versvg_haftpflicht_zu_spaet`, `versvg_haftpflicht_kuendigung`, `versvg_haftpflicht_kuendigungstermin`, `versvg_haftpflicht_kuendigungspraemie`, `versvg_haftpflicht_klauseln`

namespace AustrianLawLean.VersVG.HaftpflichtMeldung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)
open AustrianLawLean.VersVG.Praemienverzug (tageNach)

/-! ## Meldung -/

/-- Was zu melden ist. -/
inductive Anlass where
  /-- Etwas ist passiert, wofür der Kunde haften könnte. -/
  | vorfall
  /-- Der Geschädigte verlangt außergerichtlich Schadenersatz. -/
  | forderung
  /-- Klage gegen den Kunden, Streitverkündung oder ein Verfahren zur Aufklärung des Vorfalls gegen ihn. -/
  | verfahren
  deriving DecidableEq, Repr

/-- **§ 153 Abs 1, 2, 4 mit OGH RS0080660:** Muss der Kunde das noch melden? `gemeldet`: was er schon gemeldet hat; `vomGeschaedigten`: was der Geschädigte dem Versicherer gemeldet hat. Jeder Anlass zählt für sich.

* @key p153/abs1/satz1
* @key p153/abs2/satz1 -/
def mussMelden (a : Anlass) (gemeldet : List Anlass) (vomGeschaedigten : List Anlass := []) : Wertung :=
  if gemeldet.contains a then .nein
  else if vomGeschaedigten.contains a then (if a = .vorfall then .nein else .offen)
  else .ja

/-- **§ 153:** Ist rechtzeitig gemeldet? `tag`: Tag, an dem dem Kunden seine mögliche Haftung klar sein musste, an dem die Forderung kam oder an dem er vom Verfahren erfuhr; `abgesandt`: Tag, an dem die Meldung abging; `unverzueglich`: Er hat ohne schuldhaftes Zögern gemeldet.

* @key p153/abs1/satz1
* @key p153/abs2/satz1
* @key p153/abs3/satz1
* @key p153/abs4/satz1
* @key p153/abs4/satz2 -/
def rechtzeitigGemeldet (a : Anlass) (tag abgesandt : Datum) (unverzueglich : Bool) (k : Fristkalender := argKalender) : Wertung :=
  if a = .verfahren then Wertung.ofBool unverzueglich else inFrist k (tageNach tag 7) abgesandt

/-- **§ 153 Abs 1 Satz 2:** Kommt Leistungsfreiheit wegen der versäumten Meldung in Betracht? Wie sonst (`Anzeige.leistungsfreiheitMoeglich`); ob sie eintritt, sagt § 6 Abs 3 (`Obliegenheit.folge`).

* @key p153/abs1/satz2 -/
def leistungsfreiheitMoeglich (vereinbart andersRechtzeitigBekannt : Bool) : Bool :=
  Anzeige.leistungsfreiheitMoeglich vereinbart andersRechtzeitigBekannt

/-! ## Kündigung nach einem Schaden -/

/-- Was nach dem Schaden das Recht zur Kündigung gibt. -/
inductive Ausloeser where
  /-- Der Versicherer hat seine Pflicht anerkannt, spätestens mit der ersten Zahlung. -/
  | anerkannt (am : Datum)
  /-- Er hat die Zahlung verweigert. `faellig`: Sie war fällig. -/
  | verweigert (am : Datum) (faellig : Bool)
  /-- Er hat den Kunden angewiesen, es auf einen Prozess ankommen zu lassen. `rechtskraft`: Tag, an dem das Urteil rechtskräftig wurde. -/
  | prozess (weisung : Datum) (rechtskraft : Option Datum)
  deriving DecidableEq, Repr

/-- Der Monat ab dem Tag `ab`; davor geht es nicht. -/
def imMonat (ab zugang : Datum) (k : Fristkalender) : Wertung := if Datum.lt zugang ab then .nein else inFrist k (ab.plusMonate 1) zugang

/-- **§ 158 Abs 1, 2 Satz 1:** Ist die Kündigung zulässig, die am Tag `zugang` ankommt? Für beide Seiten gleich.

* @key p158/abs1/satz1
* @key p158/abs1/satz2
* @key p158/abs2/satz1 -/
def kuendigungRechtzeitig (a : Ausloeser) (zugang : Datum) (k : Fristkalender := argKalender) : Wertung :=
  match a with
  | .anerkannt am => imMonat am zugang k
  | .verweigert am faellig => (Wertung.ofBool faellig).und (imMonat am zugang k)
  | .prozess weisung rechtskraft =>
    if Datum.lt zugang weisung then .nein
    else match rechtskraft with
      | none => .offen
      | some r => if Datum.lt zugang r then .offen else imMonat r zugang k

/-- **§ 158 Abs 2 Satz 2, 3:** Kann zu diesem Tag gekündigt werden? Der Versicherer frühestens einen Monat nach dem Zugang, der Kunde spätestens zum Ende der laufenden Periode.

* @nicht-modelliert p158/abs3: aufgehoben durch BGBl. Nr. 509/1994; die alte Regel rechnet `praemie`.
* @key p158/abs2/satz2
* @key p158/abs2/satz3 -/
def kuendigungZu (versicherer : Bool) (zugang termin periodenende : Datum) : Bool :=
  if versicherer then Datum.le (zugang.plusMonate 1) termin else Datum.le zugang termin && Datum.le termin periodenende

/-- **§ 158 Abs 3 alt, § 40:** Prämie für die laufende Periode nach der Kündigung. `vergangen`: Tage der Periode bis zum Ende des Vertrags. -/
def praemie (versicherer : Bool) (vertrag : Datum) (betrag vergangen periode : Nat) : Nat :=
  if !versicherer && Datum.lt vertrag ⟨1995, 1, 1⟩ then betrag else betrag * min vergangen periode / periode

/-! ## Klauseln -/

/-- Vorschriften, von denen der Vertrag nicht zum Nachteil des Kunden abweichen darf. -/
inductive Vorschrift where
  /-- § 153, Meldung. -/
  | meldung
  /-- § 154 Abs 1, Zahlung binnen zwei Wochen. -/
  | zahlungsfrist
  /-- § 154 Abs 2, eigenmächtiges Zahlen und Anerkennen. -/
  | eigenmacht
  /-- § 156 Abs 2, Zahlung an den Geschädigten. -/
  | zahlungAnDritten
  deriving DecidableEq, Repr

/-- **§ 158a Abs 1:** Kann sich der Versicherer auf die abweichende Klausel berufen? `frei` wie bei `Gefahrerhoehung.klauselHaelt`. § 154 Abs 2 schützt erst Verträge ab 1995; davor half nur sein eigener Text (`Haftpflicht.klauselGreift`).

* @key p158a/abs1/satz1 -/
def klausel (vertrag : Datum) (s : Vorschrift) (v : Vergleich) (frei : Bool) : Bool :=
  klauselHaelt v (frei || (s = .eigenmacht && Datum.lt vertrag ⟨1995, 1, 1⟩))

/-- **§ 158a Abs 2 mit OGH RS0117830:** Gilt eine Klausel, die das Kündigungsrecht nach einem Schaden ändert? Wie in der Feuer- und Hagelversicherung (`Hagel.kuendigungsklausel`): nur wenn sie für beide gleich ist und den Kunden nicht zu stark einschränkt.

* @key p158a/abs2/satz1 -/
def kuendigungsklausel (vertrag : Datum) (gleich inBedingungen zuStreng frei : Bool) : Bool :=
  Hagel.kuendigungsklausel vertrag gleich inBedingungen zuStreng frei

/-! ## Sätze -/

/-- **Jeder Schritt für sich:** Unfall gemeldet, dann kommt die Forderung: wieder melden. Dann die Klage: noch einmal. Hat schon der Geschädigte den Unfall gemeldet, genügt das. -/
theorem versvg_haftpflicht_melden :
    mussMelden .vorfall [] = .ja ∧ mussMelden .vorfall [.vorfall] = .nein ∧ mussMelden .forderung [.vorfall] = .ja ∧
    mussMelden .verfahren [.vorfall, .forderung] = .ja ∧ mussMelden .verfahren [.verfahren] = .nein ∧ mussMelden .vorfall [] [.vorfall] = .nein ∧
    mussMelden .forderung [.vorfall] [.forderung] = .offen ∧ mussMelden .verfahren [] [.vorfall] = .ja := by decide

/-- **Eine Woche:** Unfall am Dienstag, 6. Oktober 2026, Absenden bis Dienstag, 13. Oktober. Eine Klage muss sofort gemeldet werden, auch in der ersten Woche. -/
theorem versvg_haftpflicht_woche :
    rechtzeitigGemeldet .vorfall ⟨2026, 10, 6⟩ ⟨2026, 10, 13⟩ false = .ja ∧ rechtzeitigGemeldet .vorfall ⟨2026, 10, 6⟩ ⟨2026, 10, 14⟩ true = .nein ∧
    rechtzeitigGemeldet .forderung ⟨2026, 10, 6⟩ ⟨2026, 10, 13⟩ false = .ja ∧ rechtzeitigGemeldet .forderung ⟨2026, 10, 6⟩ ⟨2026, 10, 14⟩ true = .nein ∧
    rechtzeitigGemeldet .verfahren ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ false = .nein ∧ rechtzeitigGemeldet .verfahren ⟨2026, 10, 5⟩ ⟨2026, 10, 6⟩ true = .ja := by decide +kernel

/-- **Zu spät gemeldet:** Ohne Klausel oder wenn der Versicherer rechtzeitig anders davon erfuhr, bleibt der Schutz. Bei leichter Fahrlässigkeit auch. Bei grober nur soweit die Verspätung nichts geändert hat. -/
theorem versvg_haftpflicht_zu_spaet :
    let v : Obliegenheit.Verletzung := { zeitpunkt := .nachVersicherungsfall, verschulden := .leichteFahrlaessigkeit }
    leistungsfreiheitMoeglich true false = true ∧ leistungsfreiheitMoeglich true true = false ∧ leistungsfreiheitMoeglich false false = false ∧
    Obliegenheit.folge v = .keineLeistungsfreiheit ∧ Obliegenheit.folge { v with verschulden := .groberFahrlaessigkeit } = .soweitKausal ∧
    Obliegenheit.folge { v with verschulden := .groberFahrlaessigkeit, einfluss := false } = .keineLeistungsfreiheit ∧
    Obliegenheit.folge { v with verschulden := .vorsatz, beeinflussungsvorsatz := true } = .leistungsfrei := by decide +kernel

/-- **Ein Monat:** Erste Zahlung am 5. Oktober 2026, Kündigung bis 5. November. Zu Recht verweigert: kein Kündigungsrecht. Prozess auf Weisung: ein Monat ab Rechtskraft, davor offen. -/
theorem versvg_haftpflicht_kuendigung :
    let t : Datum := ⟨2026, 10, 5⟩
    kuendigungRechtzeitig (.anerkannt t) ⟨2026, 11, 5⟩ = .ja ∧ kuendigungRechtzeitig (.anerkannt t) ⟨2026, 11, 6⟩ = .nein ∧ kuendigungRechtzeitig (.anerkannt t) ⟨2026, 10, 4⟩ = .nein ∧
    kuendigungRechtzeitig (.anerkannt t) t = .ja ∧
    kuendigungRechtzeitig (.verweigert t true) ⟨2026, 11, 5⟩ = .ja ∧ kuendigungRechtzeitig (.verweigert t true) ⟨2026, 11, 6⟩ = .nein ∧
    kuendigungRechtzeitig (.verweigert t false) ⟨2026, 10, 6⟩ = .nein ∧
    kuendigungRechtzeitig (.prozess ⟨2024, 3, 1⟩ (some t)) ⟨2026, 11, 5⟩ = .ja ∧ kuendigungRechtzeitig (.prozess ⟨2024, 3, 1⟩ (some t)) ⟨2026, 11, 6⟩ = .nein ∧
    kuendigungRechtzeitig (.prozess ⟨2024, 3, 1⟩ (some t)) t = .ja ∧ kuendigungRechtzeitig (.prozess ⟨2024, 3, 1⟩ (some t)) ⟨2025, 3, 1⟩ = .offen ∧
    kuendigungRechtzeitig (.prozess ⟨2024, 3, 1⟩ none) ⟨2024, 3, 1⟩ = .offen ∧ kuendigungRechtzeitig (.prozess ⟨2024, 3, 1⟩ none) ⟨2024, 2, 29⟩ = .nein := by decide +kernel

/-- **Termin:** Kündigt der Versicherer am 5. Oktober, endet der Vertrag frühestens am 5. November. Der Kunde kann sofort aussteigen, längstens zum Ende der Periode. -/
theorem versvg_haftpflicht_kuendigungstermin :
    let z : Datum := ⟨2026, 10, 5⟩; let p : Datum := ⟨2026, 12, 31⟩
    kuendigungZu true z ⟨2026, 11, 5⟩ p = true ∧ kuendigungZu true z ⟨2026, 11, 4⟩ p = false ∧ kuendigungZu true z ⟨2027, 2, 1⟩ p = true ∧
    kuendigungZu false z z p = true ∧ kuendigungZu false z p p = true ∧ kuendigungZu false z ⟨2027, 1, 1⟩ p = false ∧ kuendigungZu false z ⟨2026, 10, 4⟩ p = false := by decide

/-- **Prämie:** Endet der Vertrag nach 73 von 365 Tagen, bleibt ein Fünftel geschuldet. Bei Verträgen vor 1995 die ganze Prämie, wenn der Kunde kündigt. -/
theorem versvg_haftpflicht_kuendigungspraemie :
    praemie false ⟨2020, 1, 1⟩ 50000 73 365 = 10000 ∧ praemie true ⟨2020, 1, 1⟩ 50000 73 365 = 10000 ∧ praemie false ⟨1994, 12, 31⟩ 50000 73 365 = 50000 ∧
    praemie true ⟨1994, 12, 31⟩ 50000 73 365 = 10000 ∧ praemie false ⟨1995, 1, 1⟩ 50000 73 365 = 10000 ∧ praemie true ⟨2020, 1, 1⟩ 50000 400 365 = 50000 := by decide

/-- **Klauseln:** Schlechter als das Gesetz darf der Vertrag bei Meldung und Zahlung nicht sein. Die Kündigung darf er ändern, aber nur für beide gleich und nicht zu streng. -/
theorem versvg_haftpflicht_klauseln :
    let n : Datum := ⟨2020, 1, 1⟩; let a : Datum := ⟨1994, 12, 31⟩
    klausel n .meldung .schlechter false = false ∧ klausel n .meldung .mindestensGleich false = true ∧ klausel n .meldung .schlechter true = true ∧
    klausel n .eigenmacht .schlechter false = false ∧ klausel ⟨1995, 1, 1⟩ .eigenmacht .schlechter false = false ∧ klausel a .eigenmacht .schlechter false = true ∧ klausel a .zahlungsfrist .schlechter false = false ∧
    klausel n .zahlungAnDritten .schlechter false = false ∧
    kuendigungsklausel n true true false false = true ∧ kuendigungsklausel n true true true false = false ∧ kuendigungsklausel n false true false false = false ∧
    kuendigungsklausel n false false false true = true := by decide

end AustrianLawLean.VersVG.HaftpflichtMeldung
