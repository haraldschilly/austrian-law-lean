import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# In welcher Form man dem Versicherer schreibt und was der Vertrag nicht ändern darf (§§ 1b, 5a, 10, 15a, 15b VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 1b (`NOR40182078`), § 5a (`NOR40204671`), § 10 (`NOR12026424`), § 15a (`NOR40204674`), § 15b (`NOR12039848`).

* **Meist genügt eine E-Mail.** Verlangt das Gesetz die „geschriebene Form“, braucht es keine Unterschrift. Man muss nur erkennen, von wem der Text kommt.
* **Fehlt eine nötige Unterschrift, muss der Versicherer das sofort sagen.** Danach hat man 14 Tage, um sie nachzuholen.
* **Elektronisch nur mit eigener Zustimmung.** Ein Satz in den Bedingungen reicht nicht. Eine Papierfassung gibt es auf Wunsch gratis.
* **Wer umzieht und nichts sagt,** muss einen eingeschriebenen Brief an die alte Adresse gegen sich gelten lassen.
* **Viele Regeln sind fest:** Weicht der Vertrag zum Nachteil des Kunden davon ab, kann sich der Versicherer nicht darauf berufen (§ 15a).

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1b, 5a, 10, 15a, 15b (Justiz), dazu Suche in den Entscheidungstexten. Zu § 15b nichts gefunden; § 1b wird nur nebenbei genannt (etwa 7 Ob 16/20h).

* **OGH RS0133867** (`ECLI:AT:OGH0002:2021:RS0133867`): »Die ausdrückliche Zustimmung muss gesondert erklärt werden, eine Vereinbarung in Allgemeinen Versicherungsbedingungen ist daher nicht zulässig.«
* **OGH 7 Ob 115/25z** (`ECLI:AT:OGH0002:2025:0070OB00115.25Z.1119.000`): Einen Bonus von bis zu 600 Euro im Jahr nur bei elektronischer Kommunikation zu gewähren, verstößt gegen § 5a Abs 1. Ob eine bloße Weitergabe der Ersparnis erlaubt ist, ließ der OGH offen.
* **OGH RS0080262** (`ECLI:AT:OGH0002:1976:RS0080262`): Erfährt der Versicherer »auf andere zulässige Weise« von der neuen Wohnung, »dann kann er sich auf die Nichtanzeige durch den Versicherungsnehmer nicht berufen«.
* **OGH RS0080259** (`ECLI:AT:OGH0002:1976:RS0080259`): Mitteilen kann man die neue Wohnung »sowohl mündlich als auch schriftlich«; auch ein Briefkopf oder Überweisungsabschnitt genügt.
* **OGH RS0080290** (`ECLI:AT:OGH0002:1976:RS0080290`): Der Versicherer muss »nur die Absendung der Willenserklärung und das Verstreichen der üblichen Postlaufzeit beweisen«.
* **OGH RS0080252** (`ECLI:AT:OGH0002:1974:RS0080252`): § 10 gilt nicht für »eine vorübergehende Abwesenheit von der Wohnung«; **OGH RS0080277** (`ECLI:AT:OGH0002:1974:RS0080277`): auch nicht für die »Abwesenheit zur Leistung des Präsenzdienstes«.
* **OGH RS0080265** (`ECLI:AT:OGH0002:1976:RS0080265`): Auch die Mahnung mit Nachfrist fällt unter § 10. **OGH RS0102503** (`ECLI:AT:OGH0002:1996:RS0102503`): Nicht aber »die Zusendung der Polizze samt Aufforderung zur Zahlung der Erstprämie«.
* **OGH RS0102504** (`ECLI:AT:OGH0002:1996:RS0102504`): Dass der Kunde nicht belehrt wurde, seine neue Adresse zu melden, schadet dem Versicherer in der Regel nicht.
* **OGH RS0080249** (`ECLI:AT:OGH0002:1976:RS0080249`): Von § 10 darf der Vertrag »auch zu Ungunsten des Versicherungsnehmers« abweichen; § 15a nennt § 10 nicht.
* **OGH RS0080144** (`ECLI:AT:OGH0002:1987:RS0080144`): Was dem Inhalt nach eine Obliegenheit ist, wird nach § 6 beurteilt, auch »wenn sie als Risikoausschluss konstruiert ist«.

**Materialien:** 1632 BlgNR XXIV. GP zu § 1b: Die 14 Tage beginnen mit dem Zugang der Mitteilung; Abs 2 gilt auch für mündliche Erklärungen und für Dritte. Zu § 5a: Eine E-Mail-Adresse anzugeben ist noch keine Zustimmung.

## Befunde

* **Wer schweigt, heilt den Formfehler** (`versvg_formmangel`): Meldet sich der Versicherer nicht unverzüglich, gilt die Kündigung ohne Unterschrift.
* **Der 14. Tag am Wochenende** (`versvg_formmangel`): Fällt er auf einen Samstag, genügt der Montag.
* **Ein Umzug ist gefährlicher als ein Urlaub** (`versvg_umzug`): Nur beim Umzug wirkt der Brief an die alte Adresse.
* **Dieselbe Klausel kann vor 2012 halten und danach nicht** (`versvg_unabdingbar`): Was 2012 in den Katalog des § 15a kam, gilt nur für neuere Vereinbarungen. Die Erweiterung von 1995 traf dagegen meist auch alte Verträge.
* **Eine Vereinbarung am 1. Juli 2012 selbst bleibt offen** (`versvg_unabdingbar`): Das Gesetz trat an diesem Tag in Kraft, gilt aber für Vereinbarungen „nach diesem Zeitpunkt“.

## Spannungen

### Wie oft die Papierfassung gratis ist

**Art:** Materialien

**Wortlaut:** § 5a Abs 5: „so ist ihm auf Verlangen unentgeltlich eine Papierfassung zu überlassen“ (`NOR40204671`).

**Materialien:** Bis September 2018 stand im Gesetz „jeweils einmalig kostenfrei“ (`NOR40138475`); 1632 BlgNR XXIV. GP erlaubten danach einen ‚Aufwandersatz‘. Der neue Text sagt „eine Papierfassung“ und lässt das „einmalig“ weg.

**Modell:** `papierGratis` gibt beim ersten Verlangen ja; beim zweiten bis September 2018 nein, seither `offen` (`versvg_papierfassung`).

## Auslegung

* **§ 1b Abs 1, geschriebene Form:** Eine Unterschrift schadet nicht. Gesprochenes ist nie geschrieben.
* **§ 1b Abs 1, Schriftform:** § 886 ABGB lässt eine nachgebildete Unterschrift nur gelten, „wo sie im Geschäftsverkehr üblich ist“ (`NOR12018610`). Ob das für einen eingescannten Brief zutrifft, ist Eingabe. Die qualifizierte elektronische Signatur steht nach § 4 SVG der Unterschrift gleich (Ausnahmen: `SVG.Schriftform`).
* **§ 1b Abs 2** gilt nach dem Wortlaut für jede Erklärung, die in Schriftform abzugeben war, also auch, wenn der Vertrag sie verlangt.
* **§ 5a Abs 1 und 5:** Fehlt der Hinweis auf das Recht zum Widerruf oder auf die Papierfassung, sagt das Gesetz keine Folge: `offen`.
* **§ 10 Abs 1** hilft nur bei einem eingeschriebenen Brief. Kam eine andere Sendung wirklich an, braucht man § 10 nicht.
* **§ 15a Abs 1:** Günstigere Vereinbarungen sind immer erlaubt. Ob eine Regel, die § 15a nicht nennt, trotzdem fest ist, sagt § 15a nicht (`nichtGeregelt`).
* **§ 187:** Für die Transportversicherung von Gütern, die Kreditversicherung, die Versicherung gegen Kursverluste und die laufende Versicherung gelten die Beschränkungen der Vertragsfreiheit nicht (`NOR12026626`; für § 14 OGH 7 Ob 21/11f). Gute Sitten (§ 879 ABGB) gelten auch dort.

## Zeitlicher Bereich

* § 1b Abs 2: Erklärungen nach dem 30. Juni 2012 (§ 191c Abs 11). Für ältere kein Ergebnis.
* § 5a: Vereinbarungen nach dem 1. Juli 2012. Abs 3, 5, 9 und 10 gelten so seit 1. Oktober 2018 (§ 191c Abs 19); `zugangVermutet` gibt davor kein Ergebnis.
* § 15a: Katalog 1959 (`NOR12026430`), 1995 (`NOR12037665`; auch für ältere Verträge, außer bei §§ 1a und 5b, § 191b Abs 1 und 2), Juli 2012 (`NOR40138455`; §§ 11b bis 11d erst ab Oktober 2012), § 1c für Verträge nach dem 20. Dezember 2012, § 1d nach dem 31. Dezember 2012.
* § 15a Abs 2: vereinbart nach dem 1. Juli 2012. Das Verbot für den Rücktritt nach § 5c steht seit 1. Jänner 2019 im Gesetz; davor `offen`.
* § 15b gilt seit 1. Jänner 1998.

## Nicht modelliert

* @nicht-modelliert p5a/abs4: Papier bleibt auch bei vereinbarter elektronischer Kommunikation erlaubt; der Versicherer muss das vorher elektronisch ankündigen. Eine Folge der versäumten Ankündigung nennt das Gesetz nicht.
* @nicht-modelliert p5a/abs5/satz3: nur die Anmerkung, dass Abs 6 aufgehoben ist.
* @nicht-modelliert p5a/abs7: Der Hinweis, dass die Sendung einen Versicherungsschein oder anderes Wichtiges enthält; ebenfalls ohne Folge.
* @nicht-modelliert p5a/abs11: Dasselbe gilt für Versicherte und andere Dritte.
* @nicht-modelliert p191b/abs3: Kündigung von Verträgen aus der Zeit vor April 1994 (siehe `VersVG.Beendigung`).
* @nicht-modelliert p191b/abs4: Anpassungsklauseln in alten Krankenversicherungen.
* @nicht-modelliert p191b/abs5: Übergang bei der Gruppenversicherung (§ 178m).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1b, 5a, 10, 15a, 15b VersVG (geschriebene Form und Schriftform, elektronische Kommunikation, Umzug, unabdingbare Vorschriften mit Übergangsrecht), OGH RS0133867, RS0080262, 7 Ob 115/25z | `versvg_form`, `versvg_formmangel`, `versvg_elektronisch`, `versvg_schriftform_klausel`, `versvg_zugang_vermutet`, `versvg_papierfassung`, `versvg_umzug`, `versvg_unabdingbar`, `versvg_inlaendische_gerichtsbarkeit`

namespace AustrianLawLean.VersVG.Form

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Geschriebene Form und Schriftform (§ 1b) -/

/-- Was das Gesetz verlangt. -/
inductive Formgebot where
  /-- Keine besondere Form. -/
  | keine
  /-- „geschriebene Form“. -/
  | geschrieben
  /-- „Schriftform“ oder „schriftlich“. -/
  | schriftform
  deriving DecidableEq, Repr

/-- Wie die Erklärung abgegeben wurde. -/
inductive Abgabe where
  /-- Gesprochen, auch am Telefon. -/
  | muendlich
  /-- Text ohne Unterschrift, etwa eine E-Mail. `personErkennbar`: Es geht daraus hervor, wer erklärt. -/
  | text (personErkennbar : Bool)
  /-- Mit eigener Hand unterschrieben. -/
  | unterschrieben
  /-- Nachgebildete Unterschrift, etwa eingescannt. `ueblich`: im Geschäftsverkehr üblich (§ 886 ABGB). -/
  | nachgebildet (ueblich : Wertung)
  /-- Mit qualifizierter elektronischer Signatur. -/
  | signiert
  deriving DecidableEq, Repr

/-- **§ 1b Abs 1:** Ist die verlangte Form eingehalten?
    * @key p1b/abs1/satz1
    * @key p1b/abs1/satz2 -/
def formErfuellt : Formgebot → Abgabe → Wertung
  | .keine, _ => .ja
  | _, .muendlich => .nein
  | _, .unterschrieben | _, .signiert => .ja
  | .geschrieben, .text erkennbar => Wertung.ofBool erkennbar
  | .geschrieben, .nachgebildet _ => .ja
  | .schriftform, .text _ => .nein
  | .schriftform, .nachgebildet ueblich => ueblich

/-- **§ 191c Abs 11:** Für §§ 12, 158d, 158e, 158l und 158n genügt bei Verträgen nach dem 1. Juli 2012 die geschriebene Form, davor war die Schriftform nötig. Bei einem Vertrag genau von diesem Tag ist es `offen`, wenn beides nicht zum selben Ergebnis führt. -/
def formSeit2012 (vertrag : Datum) (a : Abgabe) : Wertung :=
  let neu := formErfuellt .geschrieben a
  let alt := formErfuellt .schriftform a
  if Datum.lt ⟨2012, 7, 1⟩ vertrag then neu
  else if Datum.lt vertrag ⟨2012, 7, 1⟩ then alt
  else if neu = alt then neu else .offen

/-- Hat der Versicherer mitgeteilt, dass er die Erklärung wegen der Form nicht gelten lässt? -/
inductive Mitteilung where
  /-- Bisher nicht. `nochUnverzueglich`: Könnte er es noch unverzüglich tun? -/
  | keine (nochUnverzueglich : Wertung)
  /-- Ja, zugegangen an diesem Tag. `unverzueglich`: War das unverzüglich nach dem Zugang der Erklärung? -/
  | zugegangen (tag : Datum) (unverzueglich : Wertung)
  deriving DecidableEq, Repr

/-- Was aus einer Erklärung ohne die nötige Schriftform wird. -/
inductive Stand where
  /-- Der Versicherer kann sich auf den Fehler nicht (mehr) berufen. -/
  | gilt
  /-- Man kann die unterschriebene Erklärung noch nachreichen, mit Wirkung vom ersten Tag an. -/
  | nachholbar
  /-- Unwirksam. -/
  | unwirksam
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 1b Abs 2:** Der Kunde hat etwas erklärt, aber ohne die nötige Unterschrift. Was gilt am Tag `heute`? `abgesendet`: wann er die schriftliche Erklärung nachgeschickt hat. Erklärungen vor Juli 2012: kein Ergebnis.
    * @key p1b/abs2/satz1
    * @key p1b/abs2/satz2 -/
def formmangel (erklaert : Datum) (m : Mitteilung) (abgesendet : Option Datum) (heute : Datum) (k : Fristkalender := argKalender) : Option Stand :=
  if Datum.lt erklaert ⟨2012, 7, 1⟩ then none
  else some (match m with
    | .keine .nein => .gilt
    | .keine _ => .offen
    | .zugegangen _ .nein => .gilt
    | .zugegangen tag unverzueglich =>
      match inFrist k (tag.plusTage 14) (abgesendet.getD heute), abgesendet with
      | .ja, some _ => .gilt
      | .ja, none => .nachholbar
      | .offen, _ => .offen
      | .nein, _ => if unverzueglich = .ja then .unwirksam else .offen)

/-! ## Elektronische Kommunikation (§ 5a) -/

/-- Welcher Vorteil an der Zustimmung hängt. -/
inductive Anreiz where
  /-- Keiner. -/
  | keiner
  /-- Nur die Ersparnis des Versicherers wird weitergegeben. -/
  | ersparnis
  /-- Ein Vorteil, der außer Verhältnis steht, etwa ein hoher Bonus nur für elektronische Kunden. -/
  | unverhaeltnismaessig
  deriving DecidableEq, Repr

/-- **§ 5a Abs 1 mit OGH 7 Ob 115/25z:** Darf der Versicherer den Vorteil an die Zustimmung knüpfen?
    * @key p5a/abs1/satz1 -/
def anreizErlaubt : Anreiz → Wertung
  | .keiner => .ja
  | .ersparnis => .offen
  | .unverhaeltnismaessig => .nein

/-- Wie der Kunde der elektronischen Kommunikation zugestimmt hat. -/
structure Zustimmung where
  /-- Ausdrücklich. -/
  ausdruecklich : Bool
  /-- Gesondert erklärt, nicht bloß in den Bedingungen. -/
  gesondert : Bool
  /-- Vorher auf das Recht zum Widerruf hingewiesen. -/
  hinweisWiderruf : Bool
  /-- Vorher auf die Papierfassung hingewiesen. -/
  hinweisPapier : Bool
  /-- Eine der beiden Seiten hat widerrufen. -/
  widerrufen : Bool
  deriving DecidableEq, Repr

/-- **§ 5a Abs 1, 5:** Ist die elektronische Kommunikation vereinbart?
    * @key p5a/abs1/satz1
    * @key p5a/abs1/satz2
    * @key p5a/abs1/satz3
    * @key p5a/abs5/satz2 -/
def elektronischVereinbart (z : Zustimmung) : Wertung :=
  if !z.ausdruecklich || !z.gesondert || z.widerrufen then .nein
  else if z.hinweisWiderruf && z.hinweisPapier then .ja
  else .offen

/-- Wofür der Vertrag eine Unterschrift verlangt. -/
inductive Erklaerungsart where
  /-- Rücktritt nach § 5c. -/
  | ruecktritt
  /-- Betrifft den Bestand oder Inhalt des Vertrags, etwa eine Kündigung. -/
  | bestandOderInhalt
  /-- Alles andere, etwa eine Schadensmeldung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 5a Abs 2, § 15a Abs 2:** Darf der Vertrag für diese Erklärung die Schriftform verlangen? `gerechtfertigt`: aus Gründen der Rechtssicherheit sachlich gerechtfertigt und nicht gröblich benachteiligend. Vereinbarungen vor Juli 2012: kein Ergebnis.
    * @key p5a/abs2/satz1
    * @key p5a/abs2/satz2
    * @key p5a/abs2/satz3
    * @key p15a/abs2/satz1
    * @key p15a/abs2/satz2
    * @key p15a/abs2/satz3 -/
def schriftformKlausel (vereinbart : Datum) (elektronisch gerechtfertigt : Wertung) (gesondertZugestimmt : Bool) (a : Erklaerungsart) : Option Wertung :=
  if Datum.lt vereinbart ⟨2012, 7, 1⟩ then none
  else
    let ergebnis := match a with
      | .bestandOderInhalt => gerechtfertigt.und (Wertung.ofBool gesondertZugestimmt)
      | .andere => elektronisch.nicht.und (gerechtfertigt.und (Wertung.ofBool gesondertZugestimmt))
      | .ruecktritt => if Datum.lt vereinbart ⟨2019, 1, 1⟩ then Wertung.offen.und (gerechtfertigt.und (Wertung.ofBool gesondertZugestimmt)) else .nein
    some (if vereinbart = ⟨2012, 7, 1⟩ then .offen else ergebnis)

/-- Auf welchem Weg der Versicherer etwas geschickt hat. -/
inductive Weg where
  /-- Auf Papier. -/
  | papier
  /-- Auf einem anderen dauerhaften Datenträger, etwa als PDF per E-Mail. `vag128a`: Die Voraussetzungen des § 128a Abs 2 VAG 2016 liegen vor. -/
  | datentraeger (vag128a : Wertung)
  /-- Über eine Website. `bereitgestellt`: unverändert abrufbar, solange nötig. `speicherbar`: Die Bedingungen lassen sich dauerhaft speichern. -/
  | website (vag128a bereitgestellt speicherbar : Wertung)
  deriving DecidableEq, Repr

/-- **§ 5a Abs 3, 9, 10:** Wird vermutet, dass die Sendung elektronisch angekommen ist? Vor Oktober 2018: kein Ergebnis.
    * @key p5a/abs3/satz1
    * @key p5a/abs3/satz2
    * @key p5a/abs9
    * @key p5a/abs10 -/
def zugangVermutet (gesendet : Datum) (vereinbart : Wertung) (w : Weg) : Option Wertung :=
  if Datum.lt gesendet ⟨2018, 10, 1⟩ then none
  else some (match w with
    | .papier => .nein
    | .datentraeger vag => vereinbart.und vag
    | .website vag bereit speicherbar => vereinbart.und (vag.und (bereit.und speicherbar)))

/-- **§ 5a Abs 5:** Muss der Versicherer die Papierfassung gratis geben? Der Kunde hat das Dokument nur elektronisch bekommen. `schonErhalten`: Er hat davon bereits einmal gratis eine Papierfassung bekommen. Vor Juli 2012: kein Ergebnis.
    * @key p5a/abs5/satz1 -/
def papierGratis (verlangt : Datum) (schonErhalten : Bool) : Option Wertung :=
  if Datum.lt verlangt ⟨2012, 7, 1⟩ then none
  else if !schonErhalten then some .ja
  else if Datum.lt verlangt ⟨2018, 10, 1⟩ then some .nein
  else some .offen

/-! ## Umzug ohne Mitteilung (§ 10) -/

/-- Warum der Brief den Kunden an der alten Adresse nicht erreicht hat. -/
inductive Grund where
  /-- Er ist umgezogen, privat (Abs 1) oder mit dem Betrieb, für den er die Versicherung hat (Abs 2). -/
  | umzug
  /-- Er war nur vorübergehend weg. -/
  | abwesend
  deriving DecidableEq, Repr

/-- Was der Versicherer geschickt hat. -/
structure Sendung where
  /-- Eingeschrieben. -/
  eingeschrieben : Bool
  /-- An die letzte Adresse, die er kannte. -/
  letzteBekannteAdresse : Bool
  /-- Es war die Polizze mit der ersten Zahlungsaufforderung, keine Erklärung im laufenden Vertrag. -/
  polizze : Bool
  deriving DecidableEq, Repr

/-- **§ 10:** Wirkt die Erklärung des Versicherers so, als wäre sie an dem Tag angekommen, an dem die Post sie ohne den Umzug gebracht hätte? `mitgeteilt`: Der Kunde hat die neue Adresse genannt. `andersErfahren`: Der Versicherer kannte sie auf anderem Weg.
    * @key p10/abs1/satz1
    * @key p10/abs1/satz2
    * @key p10/abs2 -/
def giltAlsZugegangen (g : Grund) (mitgeteilt : Bool) (andersErfahren : Wertung) (s : Sendung) : Wertung :=
  if g = .abwesend || mitgeteilt || !s.eingeschrieben || !s.letzteBekannteAdresse || s.polizze then .nein
  else andersErfahren.nicht

/-! ## Was der Vertrag nicht zum Nachteil des Kunden ändern darf (§ 15a) -/

/-- Vorschriften des ersten Kapitels. -/
inductive Vorschrift where
  | p1a | p1b | p1c | p1d | p2
  /-- § 3 ohne Abs 3. -/
  | p3
  | p3abs3
  | p5abs1bis3 | p5a | p5b | p5c | p6abs1bis3 | p6abs5 | p7 | p8abs2 | p8abs3 | p9 | p10
  /-- § 11 ohne Abs 2. -/
  | p11
  | p11abs2
  | p11a
  /-- §§ 11b bis 11d. -/
  | p11bBis11d
  | p12 | p14
  deriving DecidableEq, Repr

/-- **§ 15a Abs 1 mit §§ 191b, 191c:** Der erste Tag, an dem die Vorschrift für jede Vereinbarung von diesem Tag an geschützt ist. `none`: nicht genannt. Für § 5a zählt nur der heutige Inhalt.
    * @key p15a/abs1 -/
def geschuetztAb : Vorschrift → Option Datum
  | .p3abs3 | .p5abs1bis3 | .p6abs1bis3 | .p8abs2 | .p11abs2 | .p12 | .p14 => some ⟨1959, 4, 6⟩
  | .p1a | .p5b | .p6abs5 | .p8abs3 | .p11 | .p11a => some ⟨1995, 1, 1⟩
  | .p1b | .p3 | .p5a | .p5c => some ⟨2012, 7, 2⟩
  | .p11bBis11d => some ⟨2012, 10, 2⟩
  | .p1c => some ⟨2012, 12, 21⟩
  | .p1d => some ⟨2013, 1, 1⟩
  | .p2 | .p7 | .p9 | .p10 => none

/-- **§ 191b Abs 1, 2:** Erfasst der Schutz ab 1995 auch ältere Vereinbarungen? Ja, soweit § 191b Abs 2 die Vorschrift für alte Verträge nicht ausnimmt (anders § 1a und § 5b).
    * @key p191b/abs1
    * @key p191b/abs2 -/
def auchAlteVertraege : Vorschrift → Bool
  | .p6abs5 | .p8abs3 | .p11 | .p11a => true
  | _ => false

/-- **§ 15a Abs 1, § 187:** Kann sich der Versicherer am Tag `berufung` auf die Vereinbarung vom Tag `vereinbart` berufen, die von der Vorschrift abweicht? `nachteil`: zum Nachteil des Kunden. `ausgenommen`: ein Zweig nach § 187. Er kann nicht: `ausgeschlossen`. § 15a erfasst sie nicht: `nichtGeregelt`; dann entscheiden andere Regeln. Vereinbart vor dem 6. April 1959: kein Ergebnis.
    * @key p15a/abs1 -/
def abweichung (v : Vorschrift) (vereinbart berufung : Datum) (nachteil ausgenommen : Wertung) : Option Ausgang :=
  if Datum.lt vereinbart ⟨1959, 4, 6⟩ then none
  else match geschuetztAb v with
    | none => some .nichtGeregelt
    | some ab =>
      let vereinbart := if auchAlteVertraege v then berufung else vereinbart
      let betroffen := nachteil.und ausgenommen.nicht
      if betroffen = .nein then some .nichtGeregelt
      else if Datum.le ab vereinbart then some (if betroffen = .ja then .ausgeschlossen else .offen)
      else if (ab = ⟨2012, 7, 2⟩ || ab = ⟨2012, 10, 2⟩) && vereinbart.folgetag = ab then some .offen
      else some .nichtGeregelt

/-! ## Österreichische Gerichte vereinbaren (§ 15b) -/

/-- **§ 15b:** Ist die Vereinbarung wirksam, dass österreichische Gerichte zuständig sind, obwohl sie es sonst nicht wären? `streitSchonDa`: Der Streit war bei der Vereinbarung schon entstanden. `sonderregel`: Völkerrecht oder ein besonderes Gesetz bestimmt ausdrücklich etwas anderes, etwa das EU-Recht. `eingelassen`: Der Mangel ist im Verfahren nach § 104 Abs 3 JN geheilt. Vor 1998: kein Ergebnis.
    * @key p15b/abs1
    * @key p15b/abs2 -/
def gerichtsbarkeit (vereinbart : Datum) (streitSchonDa : Bool) (sonderregel : Wertung) (eingelassen : Bool) : Option Ausgang :=
  if Datum.lt vereinbart ⟨1998, 1, 1⟩ then none
  else if eingelassen then some .besteht
  else match sonderregel with
    | .ja => some .nichtGeregelt
    | .offen => some .offen
    | .nein => some (if streitSchonDa then .besteht else .ausgeschlossen)

/-! ## Sätze -/

/-- **Eine E-Mail mit Namen genügt für die geschriebene Form, nicht für die Schriftform.** Ohne erkennbaren Absender genügt sie für beides nicht. Ein eingescannter Brief hängt bei der Schriftform davon ab, was üblich ist. -/
theorem versvg_form :
    formErfuellt .geschrieben (.text true) = .ja ∧ formErfuellt .schriftform (.text true) = .nein ∧
    formErfuellt .geschrieben (.text false) = .nein ∧ formErfuellt .geschrieben .muendlich = .nein ∧
    formErfuellt .schriftform .muendlich = .nein ∧ formErfuellt .keine .muendlich = .ja ∧
    formErfuellt .schriftform .unterschrieben = .ja ∧ formErfuellt .schriftform .signiert = .ja ∧
    formErfuellt .geschrieben .signiert = .ja ∧ formErfuellt .geschrieben (.nachgebildet .nein) = .ja ∧
    formErfuellt .schriftform (.nachgebildet .offen) = .offen ∧ formErfuellt .schriftform (.nachgebildet .ja) = .ja := by
  decide

/-- **Ohne rasche Mitteilung gilt die Erklärung.** Nach der Mitteilung vom 6. November 2026 hat man bis zum 20. November Zeit. Nach einer Mitteilung vom 7. November wäre das ein Samstag, also genügt der Montag, 23. November. -/
theorem versvg_formmangel :
    let e : Datum := ⟨2026, 11, 2⟩
    formmangel e (.keine .nein) none ⟨2026, 12, 1⟩ = some .gilt ∧
    formmangel e (.keine .ja) none ⟨2026, 11, 3⟩ = some .offen ∧
    formmangel e (.zugegangen ⟨2026, 11, 6⟩ .nein) none ⟨2026, 12, 24⟩ = some .gilt ∧
    formmangel e (.zugegangen ⟨2026, 11, 6⟩ .ja) none ⟨2026, 11, 20⟩ = some .nachholbar ∧
    formmangel e (.zugegangen ⟨2026, 11, 6⟩ .ja) (some ⟨2026, 11, 20⟩) ⟨2026, 12, 24⟩ = some .gilt ∧
    formmangel e (.zugegangen ⟨2026, 11, 6⟩ .ja) none ⟨2026, 11, 21⟩ = some .unwirksam ∧
    formmangel e (.zugegangen ⟨2026, 11, 6⟩ .offen) none ⟨2026, 11, 21⟩ = some .offen ∧
    formmangel e (.zugegangen ⟨2026, 11, 7⟩ .ja) (some ⟨2026, 11, 23⟩) ⟨2026, 12, 24⟩ = some .gilt ∧
    formmangel e (.zugegangen ⟨2026, 11, 7⟩ .ja) (some ⟨2026, 11, 24⟩) ⟨2026, 12, 24⟩ = some .unwirksam ∧
    formmangel ⟨2012, 7, 1⟩ (.keine .nein) none ⟨2012, 12, 1⟩ = some .gilt ∧
    formmangel ⟨2012, 6, 30⟩ (.keine .nein) none ⟨2012, 12, 1⟩ = none := by
  decide +kernel

/-- **Ein Satz in den Bedingungen ist keine Zustimmung,** und jeder kann später widerrufen. Fehlt ein Hinweis, ist die Folge offen. Ein hoher Bonus nur für elektronische Kunden ist verboten. -/
theorem versvg_elektronisch :
    elektronischVereinbart ⟨true, true, true, true, false⟩ = .ja ∧
    elektronischVereinbart ⟨true, false, true, true, false⟩ = .nein ∧
    elektronischVereinbart ⟨false, true, true, true, false⟩ = .nein ∧
    elektronischVereinbart ⟨true, true, true, true, true⟩ = .nein ∧
    elektronischVereinbart ⟨true, true, false, true, false⟩ = .offen ∧
    elektronischVereinbart ⟨true, true, true, false, false⟩ = .offen ∧
    anreizErlaubt .unverhaeltnismaessig = .nein ∧ anreizErlaubt .ersparnis = .offen ∧ anreizErlaubt .keiner = .ja := by
  decide

/-- **Für den Rücktritt darf der Vertrag seit 2019 keine Unterschrift verlangen,** für die Kündigung schon. Für eine Schadensmeldung geht es nur, wenn keine elektronische Kommunikation vereinbart ist. -/
theorem versvg_schriftform_klausel :
    let neu : Datum := ⟨2026, 1, 1⟩
    schriftformKlausel neu .ja .ja true .ruecktritt = some .nein ∧
    schriftformKlausel neu .nein .ja true .ruecktritt = some .nein ∧
    schriftformKlausel ⟨2019, 1, 1⟩ .ja .ja true .ruecktritt = some .nein ∧
    schriftformKlausel ⟨2018, 12, 31⟩ .ja .ja true .ruecktritt = some .offen ∧
    schriftformKlausel ⟨2018, 12, 31⟩ .ja .ja false .ruecktritt = some .nein ∧
    schriftformKlausel neu .ja .ja true .bestandOderInhalt = some .ja ∧
    schriftformKlausel neu .ja .ja false .bestandOderInhalt = some .nein ∧
    schriftformKlausel neu .ja .nein true .bestandOderInhalt = some .nein ∧
    schriftformKlausel neu .ja .ja true .andere = some .nein ∧
    schriftformKlausel neu .nein .ja true .andere = some .ja ∧
    schriftformKlausel neu .nein .ja false .andere = some .nein ∧
    schriftformKlausel ⟨2012, 7, 2⟩ .ja .ja true .bestandOderInhalt = some .ja ∧
    schriftformKlausel ⟨2012, 7, 1⟩ .ja .ja true .bestandOderInhalt = some .offen ∧
    schriftformKlausel ⟨2012, 6, 30⟩ .ja .ja true .bestandOderInhalt = none := by
  decide

/-- **Vermutet wird der Zugang nur, wenn alles stimmt:** Zustimmung, Voraussetzungen des VAG und bei einer Website auch das dauerhafte Bereitstellen und Speichern. -/
theorem versvg_zugang_vermutet :
    let t : Datum := ⟨2026, 3, 2⟩
    zugangVermutet t .ja (.datentraeger .ja) = some .ja ∧
    zugangVermutet t .nein (.datentraeger .ja) = some .nein ∧
    zugangVermutet t .ja (.datentraeger .nein) = some .nein ∧
    zugangVermutet t .ja (.website .ja .ja .ja) = some .ja ∧
    zugangVermutet t .nein (.website .ja .ja .ja) = some .nein ∧
    zugangVermutet t .ja (.website .nein .ja .ja) = some .nein ∧
    zugangVermutet t .ja (.website .ja .nein .ja) = some .nein ∧
    zugangVermutet t .ja (.website .ja .ja .nein) = some .nein ∧
    zugangVermutet t .ja .papier = some .nein ∧
    zugangVermutet ⟨2018, 10, 1⟩ .ja (.datentraeger .ja) = some .ja ∧
    zugangVermutet ⟨2018, 9, 30⟩ .ja (.datentraeger .ja) = none := by
  decide

/-- **Die erste Papierfassung ist gratis.** Für eine zweite durfte der Versicherer bis September 2018 Kosten verlangen; seither ist es offen. -/
theorem versvg_papierfassung :
    papierGratis ⟨2026, 1, 5⟩ false = some .ja ∧ papierGratis ⟨2026, 1, 5⟩ true = some .offen ∧
    papierGratis ⟨2018, 10, 1⟩ true = some .offen ∧ papierGratis ⟨2018, 9, 30⟩ true = some .nein ∧
    papierGratis ⟨2018, 9, 30⟩ false = some .ja ∧ papierGratis ⟨2012, 7, 1⟩ false = some .ja ∧
    papierGratis ⟨2012, 6, 30⟩ false = none := by
  decide

/-- **Nur der verschwiegene Umzug schadet,** und nur bei einem eingeschriebenen Brief an die letzte bekannte Adresse. Nicht bei Urlaub, nicht wenn der Versicherer die neue Adresse ohnehin kannte, nicht für die Polizze. -/
theorem versvg_umzug :
    let brief : Sendung := ⟨true, true, false⟩
    giltAlsZugegangen .umzug false .nein brief = .ja ∧
    giltAlsZugegangen .umzug true .nein brief = .nein ∧
    giltAlsZugegangen .umzug false .ja brief = .nein ∧
    giltAlsZugegangen .umzug false .offen brief = .offen ∧
    giltAlsZugegangen .abwesend false .nein brief = .nein ∧
    giltAlsZugegangen .umzug false .nein { brief with eingeschrieben := false } = .nein ∧
    giltAlsZugegangen .umzug false .nein { brief with letzteBekannteAdresse := false } = .nein ∧
    giltAlsZugegangen .umzug false .nein { brief with polizze := true } = .nein := by
  decide

/-- **Der Schutz hängt vom Tag der Vereinbarung ab.** Die Verjährung war immer geschützt, § 11 Abs 1 erst seit 1995, § 1b seit Juli 2012. § 10 ist es nie. Was dem Kunden nützt, ist immer erlaubt. -/
theorem versvg_unabdingbar :
    let heute : Datum := ⟨2026, 1, 1⟩
    geschuetztAb .p12 = some ⟨1959, 4, 6⟩ ∧
    abweichung .p12 ⟨1959, 4, 6⟩ heute .ja .nein = some .ausgeschlossen ∧
    abweichung .p12 ⟨1959, 4, 5⟩ heute .ja .nein = none ∧
    abweichung .p12 ⟨2026, 1, 1⟩ heute .nein .nein = some .nichtGeregelt ∧
    abweichung .p12 ⟨2026, 1, 1⟩ heute .offen .nein = some .offen ∧
    abweichung .p12 ⟨2026, 1, 1⟩ heute .ja .ja = some .nichtGeregelt ∧
    abweichung .p11 ⟨1990, 5, 1⟩ ⟨1994, 12, 31⟩ .ja .nein = some .nichtGeregelt ∧
    abweichung .p11abs2 ⟨1994, 12, 31⟩ heute .ja .nein = some .ausgeschlossen ∧
    abweichung .p11 ⟨1990, 5, 1⟩ ⟨1995, 1, 1⟩ .ja .nein = some .ausgeschlossen ∧
    abweichung .p1a ⟨1994, 12, 31⟩ heute .ja .nein = some .nichtGeregelt ∧
    abweichung .p1a ⟨1995, 1, 1⟩ heute .ja .nein = some .ausgeschlossen ∧
    abweichung .p1b ⟨2012, 6, 30⟩ heute .ja .nein = some .nichtGeregelt ∧
    abweichung .p1b ⟨2012, 7, 1⟩ heute .ja .nein = some .offen ∧
    abweichung .p1b ⟨2012, 7, 2⟩ heute .ja .nein = some .ausgeschlossen ∧
    abweichung .p11bBis11d ⟨2012, 9, 30⟩ heute .ja .nein = some .nichtGeregelt ∧
    abweichung .p11bBis11d ⟨2012, 10, 1⟩ heute .ja .nein = some .offen ∧
    abweichung .p11bBis11d ⟨2012, 10, 2⟩ heute .ja .nein = some .ausgeschlossen ∧
    abweichung .p1c ⟨2012, 12, 20⟩ heute .ja .nein = some .nichtGeregelt ∧
    abweichung .p1c ⟨2012, 12, 21⟩ heute .ja .nein = some .ausgeschlossen ∧
    abweichung .p1d ⟨2012, 12, 31⟩ heute .ja .nein = some .nichtGeregelt ∧
    abweichung .p1d ⟨2013, 1, 1⟩ heute .ja .nein = some .ausgeschlossen ∧
    abweichung .p10 ⟨2026, 1, 1⟩ heute .ja .nein = some .nichtGeregelt := by
  decide

/-- **Österreichische Gerichte kann man erst vereinbaren, wenn der Streit schon da ist.** Wer sich auf das Verfahren einlässt, heilt den Mangel. Andere Staatsverträge oder EU-Recht gehen vor. -/
theorem versvg_inlaendische_gerichtsbarkeit :
    gerichtsbarkeit ⟨2026, 1, 1⟩ false .nein false = some .ausgeschlossen ∧
    gerichtsbarkeit ⟨2026, 1, 1⟩ true .nein false = some .besteht ∧
    gerichtsbarkeit ⟨2026, 1, 1⟩ false .nein true = some .besteht ∧
    gerichtsbarkeit ⟨2026, 1, 1⟩ false .ja false = some .nichtGeregelt ∧
    gerichtsbarkeit ⟨2026, 1, 1⟩ false .offen false = some .offen ∧
    gerichtsbarkeit ⟨1998, 1, 1⟩ false .nein false = some .ausgeschlossen ∧
    gerichtsbarkeit ⟨1997, 12, 31⟩ false .nein false = none := by
  decide

/-- **Seit Juli 2012** genügt etwa eine E-Mail mit Namen, bei älteren Verträgen braucht es eine Unterschrift. Bei einem Vertrag vom 1. Juli 2012 ist das `offen`, mit Unterschrift geht es immer, mündlich nie. -/
theorem versvg_form_seit_2012 :
    formSeit2012 ⟨2012, 7, 2⟩ (.text true) = .ja ∧ formSeit2012 ⟨2012, 6, 30⟩ (.text true) = .nein ∧ formSeit2012 ⟨2012, 7, 1⟩ (.text true) = .offen ∧
    formSeit2012 ⟨2012, 7, 1⟩ .unterschrieben = .ja ∧ formSeit2012 ⟨2012, 6, 30⟩ .unterschrieben = .ja ∧ formSeit2012 ⟨2012, 7, 1⟩ .muendlich = .nein := by decide

end AustrianLawLean.VersVG.Form
