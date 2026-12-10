import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VStG.Verjaehrung

/-!
# Wirtschaftstreuhänder: Berufsvergehen, Strafen, Ordnungsstrafe, Kosten und Verjährung (§§ 127, 128, 138, 148, 150 WTBG 2017)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wirtschaftstreuhandberufsgesetz 2017 (WTBG 2017), BGBl. I Nr. 137/2017: § 127 (`NOR40252060`), § 128 (`NOR40252061`),
§ 138 (`NOR40197486`), § 148 (`NOR40197496`), § 150 (`NOR40240987`). Dazu VStG § 31 (`NOR40205633`), den § 150 Z 2 WTBG 2017 für anwendbar erklärt. Keine dieser Bestimmungen hat eine
kundgemachte spätere Fassung (abgefragt mit `--datum 2029-06-01`: dieselben Dokumentnummern). Das Disziplinarrecht der Notare steht in `NO.Disziplinar`.

Zitate:
* **§ 127 Abs 1 WTBG 2017:** „Im Disziplinarverfahren sind als Strafen zu verhängen: 1. die Verwarnung oder 2. die Geldbuße oder 3. die vorübergehende Untersagung der selbständigen Berufsausübung.“
* **§ 127 Abs 2 WTBG 2017:** „Berufsvergehen sind, wenn nicht mit einer Verwarnung das Auslangen gefunden wird, mit Geldbußen von 500 Euro bis zu 15 000 Euro zu bestrafen. Hat der Täter einen schweren Schaden verursacht oder ein Berufsvergehen gemäß § 128 Z 30 begangen, so ist eine Geldbuße von 2 000 Euro bis zu 30 000 Euro zu verhängen.“
* **§ 127 Abs 3 WTBG 2017:** „Die Verhängung der vorübergehenden Untersagung der unselbständigen Berufsausübung ist nur zulässig, wenn ein Berufsvergehen gemäß § 128 begangen wurde und der Täter einen schweren Schaden verursacht hat. Die vorübergehende Untersagung kann ausschließlich für den Fall der Uneinbringlichkeit einer verhängten Geldbuße ersatzweise festgesetzt werden. Die Festsetzung hat zugleich mit der Verhängung der Geldbuße zu erfolgen. Bei Geldbußen unter 20 000 Euro ist die vorübergehende Untersagung mit einem Monat festzusetzen, bei Geldbußen ab 20 000 Euro jedoch unter 25 000 Euro mit zwei Monaten sowie bei Geldbußen von über 25 000 Euro mit drei Monaten.“
* **§ 128 WTBG 2017 (Auszug):** „Ein Berufsvergehen begeht, wer … 2. seiner Verpflichtung zur Verschwiegenheit gemäß § 80, ohne davon entbunden zu sein, zuwiderhandelt oder … 9. eine der in den §§ 2 und 3 angeführten Tätigkeiten anbietet oder ausübt, ohne die erforderliche Berufsberechtigung zu besitzen oder 10. nicht über die gesamte Dauer des Bestehens einer Berufsberechtigung über eine aufrechte Vermögensschaden-Haftpflichtversicherung gemäß § 11 verfügt … 30. bei einer Fachprüfung unerlaubte Hilfsmittel verwendet oder unerlaubte Hilfestellung in Anspruch nimmt oder einem Prüfungskandidaten unerlaubte Hilfsmittel zur Verfügung stellt oder unerlaubte Hilfestellung leistet.“ (insgesamt 30 Ziffern)
* **§ 138 Abs 2 WTBG 2017 (Satz 1):** „Legt der Kammeranwalt eine Anzeige über Berufsvergehen nicht sofort ohne weiteres Verfahren zurück, hat er dem Angezeigten die Anzeige unverzüglich zur Kenntnis zu bringen und ihm Gelegenheit zu geben, dazu binnen zwei Wochen Stellung zu nehmen.“
* **§ 138 Abs 4 WTBG 2017:** „Dem Vorsitzenden des Disziplinarrates steht das Recht zu, bei Geringfügigkeit des Berufsvergehens Ordnungsstrafen bis zum Betrag von 1 500 Euro zu verhängen. Gegen Ordnungsstrafen steht der binnen zwei Wochen nach Zustellung des Bescheides beim Disziplinarrat einzubringende Einspruch offen. Dieser hat die Wirkung, dass die erlassene Strafverfügung außer Kraft gesetzt und das ordentliche Verfahren eingeleitet wird.“
* **§ 148 WTBG 2017:** „Die Kosten des Verfahrens sind im Falle eines Schuldspruches vom Angezeigten, in allen anderen Fällen von der Kammer zu tragen. Sie sind in sinngemäßer Anwendung des XXII. Hauptstückes der Strafprozessordnung 1975, BGBl. Nr. 631, zu bemessen.“
* **§ 150 WTBG 2017:** „Im Disziplinarverfahren sind auf die nach den Vorschriften dieses Teiles zu ahndenden Berufsvergehen, soweit im 2. Hauptstück nicht anderes bestimmt ist, anzuwenden: 1. der II. Teil, 2. Abschnitt, und die §§ 19, 32, 33, 38 und 69 bis 72 AVG und 2. die §§ 1 bis 8, 14, 19, 22, 31, 34, 38, 45, 52, 55 und 66 Abs. 1 des Verwaltungsstrafgesetzes 1991 (VStG) … und 3. § 44a VStG in Verbindung mit den §§ 60 und 61 AVG.“
* **§ 31 Abs 1 und 2 VStG:** „Die Verfolgung einer Person ist unzulässig, wenn gegen sie binnen einer Frist von einem Jahr keine Verfolgungshandlung (§ 32 Abs. 2) vorgenommen worden ist. … Die Strafbarkeit einer Verwaltungsübertretung erlischt durch Verjährung. Die Verjährungsfrist beträgt drei Jahre …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WTBG 2017 §127"`, `"§128"` und `"§150"` (Justiz, Vwgh): jeweils 0 Treffer; Bvwg: 1 Entscheidung (W187 2190398-2, 13. Juli 2022, ohne Rechtssatz, betrifft die Anwendung von § 127 auf eine Strafe wegen § 128 Z 4). Es wird keine Rechtsprechung zitiert.

## Befunde

* **Lücke bei genau 25 000 Euro** (Issue-Kandidat): § 127 Abs 3 regelt die ersatzweise Untersagung für Geldbußen „unter 20 000 Euro“ (ein Monat), „ab 20 000 Euro jedoch unter 25 000 Euro“ (zwei Monate) und „über 25 000 Euro“ (drei Monate). Eine Geldbuße von genau 25 000 Euro ist von keiner Stufe erfasst (`ersatz_luecke_25000`). Das Modell gibt dafür das Ergebnis `Ersatz.nichtGeregelt` und wählt keine Dauer.
  Issue #159, teilweise: Der Wortlaut von Abs 3 Satz 4 steht unverändert seit der Stammfassung (BGBl. I Nr. 137/2017; Fassungen 30. 12. 2017, 1. 1. 2019, 1. 1. 2022 und heute gleich). Schon der Ministerialentwurf 307/ME XXV. GP hatte denselben Wortlaut („bei Geldbußen ab 20 000 Euro jedoch unter 25 000 Euro mit zwei Monaten sowie bei Geldbußen von über 25 000 Euro mit drei Monaten“), die Lücke wurde im Begutachtungsverfahren und bei der Regierungsvorlage nicht behoben. Die beiden Entscheidungen des BVwG in der Materie (W187 2190398-2, 13. Juli 2022; W187 2223305-1, 3. Dezember 2019) geben § 127 nur im Wortlaut wieder und äußern sich weder zu 25 000 Euro noch zur Untersagung. Keine Entscheidung gefunden; das Modell bleibt bei `nichtGeregelt`.
* **Wortlaut „unselbständige“** (Issue-Kandidat): Abs 3 Satz 1 spricht von der „vorübergehenden Untersagung der unselbständigen Berufsausübung“; Abs 1 Z 3 und Abs 3 Satz 2 sprechen von der Untersagung der selbständigen. Das Modell liest durchgehend die Untersagung der selbständigen Berufsausübung (siehe Lesarten). Lesart, gestützt auf die Materialien, keine Entscheidung: Die Erläuterungen zur Regierungsvorlage 1669 der Beilagen XXV. GP (zu § 127) sprechen durchgehend von der selbständigen Berufsausübung: „Mit der Änderung des Abs. 1 soll zu den bisherigen
  Strafarten der Verwarnung und der Geldbuße wieder die vorübergehende Untersagung der selbständigen Berufsausübung eingeführt werden.“ und „Nur in jenen Fällen scheint es gerechtfertigt zu sein als „ultima ratio“ vorübergehend und ersatzweise zu einer uneinbringlichen
  Geldstrafe von der selbständigen Berufsausübung auszuschließen.“ Der Gesetzestext der Vorlage hatte aber schon in Abs 3 Satz 1 „der unselbständigen Berufsausübung“; die Materialien äußern sich dazu nicht; dass es ein Redaktionsversehen ist, ist ein Schluss aus ihnen und bleibt Lesart. Der Wortlaut des Gesetzes bleibt „unselbständigen“ und wird vom Modell nicht überschrieben, nur anders gelesen. Issue #159, teilweise: Auch der Ministerialentwurf 307/ME XXV. GP hatte in Abs 3 Satz 1 schon „unselbständigen“ (Abs 1 Z 3 „selbständigen“); keine Entscheidung und keine spätere Novelle zu dieser Stelle gefunden.
* **Strafrahmen:** 500 bis 15 000 Euro, bei schwerem Schaden oder bei § 128 Z 30 (Unterschleif bei der Fachprüfung) 2 000 bis 30 000 Euro. Die Untersagung ist nie die Hauptstrafe, nur Ersatz bei Uneinbringlichkeit der Geldbuße und nur bei schwerem Schaden (`untersagung_nur_bei_schwerem_schaden`).
* **Verjährung:** Das WTBG hat keine eigene Verjährungsregel; über § 150 Z 2 gilt § 31 VStG (ein Jahr Verfolgungsfrist, drei Jahre Strafbarkeitsfrist). Das Modell verwendet `VStG.Verjaehrung.pruefe` unverändert. § 150 Z 1 ordnet auch §§ 32 und 33 AVG an, daher kann der Kalender für das Fristende nach § 33 Abs 2 AVG mitgegeben werden.
* Sätze, die nur Definitionen entfalten (ausgewiesen): `verjaehrung_ist_vstg`, `kosten_schuldspruch`, `ordnungsstrafe_obergrenze`.

## Annahmen und Lesarten

* Beträge in Cent, Dauern in Monaten.
* **Untersagung der selbständigen Berufsausübung** (Lesart zu „unselbständigen“ in Abs 3 Satz 1, gestützt auf RV 1669 d.B. XXV. GP, keine Entscheidung; siehe Befunde).
* **Rahmen bei schwerem Schaden:** „Hat der Täter einen schweren Schaden verursacht“ macht den Rahmen 2 000 bis 30 000 Euro verbindlich („ist … zu verhängen“); den Schaden bewertet das Modell nicht, er ist Parameter (`schwererSchaden`). Die Verwarnung ist nach Abs 2 Satz 1 stets zulässig, wenn mit ihr das Auslangen gefunden wird; ob das so ist, bewertet das Modell nicht.
* **Ersatzuntersagung:** Die Bänder werden an den Zahlen des Gesetzes abgegrenzt („unter 20 000“, „ab 20 000 … unter 25 000“, „über 25 000“). Für Geldbußen unter 2 000 Euro (die nur bei Berufsvergehen ohne schweren Schaden vorkommen, für die die Untersagung ohnehin nicht zulässig ist) gilt dasselbe Band mit einem Monat, wird aber durch `untersagung_nur_bei_schwerem_schaden` ausgeschlossen.
* **Einspruch (§ 138 Abs 4):** Fristen nach Wochen enden nach § 32 Abs 2 und § 33 Abs 2 AVG (angeordnet durch § 150 Z 1 WTBG); der Postlauf wird nach § 33 Abs 3 AVG nicht eingerechnet. Dass ein verspäteter Einspruch zurückzuweisen ist, steht in § 138 nicht und ist nicht modelliert. Der Beginn der Frist ist der Tag der Zustellung des Bescheides (Parameter als Tag).
* **Ordnungsstrafe:** „bei Geringfügigkeit des Berufsvergehens“ ist Parameter (`geringfuegig`).
* **Verjährung:** Ob § 31 Abs 2 VStG („Verwaltungsübertretung“) auf Berufsvergehen wörtlich anzuwenden ist, folgt aus § 150 Z 2 („anzuwenden“). Das Modell wendet es an; ob „Verfolgungshandlung“ im Sinn des § 32 Abs 2 VStG der Einleitungsbeschluss oder die Anzeige an den Angezeigten ist, ist nicht entschieden: die Handlungstage sind ein Parameter.

## Nicht modelliert

* Die weiteren Berufsvergehen des § 128 (nur die Ziffern 2, 9, 10 und 30 sind als eigene Fälle benannt, alle anderen als `sonstiges`), Verantwortlichkeit von Gesellschaften (§ 126 Abs 2), Zusammensetzung und Bestellung des Disziplinarrates (§§ 129 ff), Untersuchung, mündliche Verhandlung, Erkenntnis, Rechtsmittel, die Bemessung der Kosten nach der StPO, Vollstreckung (§ 149), die Verwendung der Geldbußen (§ 127 Abs 4) und die Suspendierung (§ 106).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WTBG.Disziplinar

open AustrianLawLean.AVG.Fristen

/-! ## Berufsvergehen und Strafen (§§ 127, 128) -/

/-- Berufsvergehen nach § 128 WTBG 2017: die Ziffern, die das Modell unterscheidet. -/
inductive Vergehen where
  /-- Z 2: Verletzung der Verschwiegenheit nach § 80 ohne Entbindung. -/
  | verschwiegenheit
  /-- Z 9: Tätigkeiten der §§ 2 und 3 ohne Berufsberechtigung angeboten oder ausgeübt. -/
  | ohneBerufsberechtigung
  /-- Z 10: nicht über die gesamte Dauer der Berufsberechtigung eine aufrechte Haftpflichtversicherung nach § 11. -/
  | ohneHaftpflicht
  /-- Z 30: unerlaubte Hilfsmittel oder Hilfestellung bei einer Fachprüfung. -/
  | pruefungsunterschleif
  /-- Jede andere Ziffer des § 128. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Geldbußenrahmen in Cent. -/
structure Rahmen where
  /-- Untergrenze in Cent. -/
  vonCent : Nat
  /-- Obergrenze in Cent. -/
  bisCent : Nat
  deriving DecidableEq, Repr

/-- § 127 Abs 2 Satz 2 WTBG 2017: Der erhöhte Rahmen gilt bei schwerem Schaden und bei Berufsvergehen nach § 128 Z 30. -/
def erhoehterRahmen (v : Vergehen) (schwererSchaden : Bool) : Bool := schwererSchaden || v == .pruefungsunterschleif

/-- § 127 Abs 2 WTBG 2017: Geldbußenrahmen. Normal 500 bis 15 000 Euro (50 000 bis 1 500 000 Cent), erhöht 2 000 bis 30 000 Euro (200 000 bis 3 000 000 Cent). -/
def geldbusseRahmen (v : Vergehen) (schwererSchaden : Bool) : Rahmen :=
  if erhoehterRahmen v schwererSchaden then ⟨200000, 3000000⟩ else ⟨50000, 1500000⟩

/-- § 127 Abs 2 WTBG 2017: Liegt die Geldbuße im Rahmen? -/
def geldbusseImRahmen (v : Vergehen) (schwererSchaden : Bool) (geldbusseCent : Nat) : Bool :=
  let r := geldbusseRahmen v schwererSchaden
  r.vonCent ≤ geldbusseCent && geldbusseCent ≤ r.bisCent

/-- Dauer der ersatzweisen Untersagung nach § 127 Abs 3 Satz 4 WTBG 2017. -/
inductive Ersatz where
  /-- Die Untersagung beträgt diese Zahl von Monaten. -/
  | monate (n : Nat)
  /-- Das Gesetz regelt für diese Geldbuße keine Dauer. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 127 Abs 3 Satz 4 WTBG 2017: ein Monat bei Geldbußen unter 20 000 Euro, zwei Monate ab 20 000 Euro jedoch unter 25 000 Euro, drei Monate bei Geldbußen über 25 000 Euro; für genau 25 000 Euro
    regelt das Gesetz nichts. Betrag in Cent. -/
def ersatzuntersagung (geldbusseCent : Nat) : Ersatz :=
  if geldbusseCent < 2000000 then .monate 1
  else if geldbusseCent < 2500000 then .monate 2
  else if 2500000 < geldbusseCent then .monate 3
  else .nichtGeregelt

/-- Befund: Genau 25 000 Euro sind von keiner Stufe erfasst; 24 999,99 Euro: zwei Monate, 25 000,01 Euro: drei Monate. -/
theorem ersatz_luecke_25000 :
    ersatzuntersagung 2500000 = .nichtGeregelt ∧ ersatzuntersagung 2499999 = .monate 2 ∧ ersatzuntersagung 2500001 = .monate 3 ∧
    ersatzuntersagung 1999999 = .monate 1 ∧ ersatzuntersagung 2000000 = .monate 2 := by
  decide

/-- Ergebnis der Prüfung einer ersatzweise festgesetzten Untersagung (§ 127 Abs 3). -/
inductive Festsetzung where
  /-- Zulässig. -/
  | zulaessig
  /-- Unzulässig: kein schwerer Schaden verursacht (Satz 1). -/
  | keinSchwererSchaden
  /-- Unzulässig: nicht zugleich mit der Geldbuße festgesetzt (Satz 3). -/
  | nichtGleichzeitig
  /-- Unzulässig: die Dauer weicht von der gesetzlichen ab; gesetzliche Dauer in Monaten. -/
  | falscheDauer (soll : Nat)
  /-- Für diese Geldbuße ist keine Dauer geregelt (genau 25 000 Euro). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 127 Abs 3 WTBG 2017: Prüfung der Ersatzuntersagung. `monate` ist die festgesetzte Dauer, `gleichzeitig` sagt, ob sie zugleich mit der Geldbuße festgesetzt wurde. -/
def festsetzung (schwererSchaden : Bool) (geldbusseCent monate : Nat) (gleichzeitig : Bool) : Festsetzung :=
  if !schwererSchaden then .keinSchwererSchaden
  else if !gleichzeitig then .nichtGleichzeitig
  else
    match ersatzuntersagung geldbusseCent with
    | .nichtGeregelt => .nichtGeregelt
    | .monate n => if monate == n then .zulaessig else .falscheDauer n

/-- Befund: Ohne schweren Schaden ist die ersatzweise Untersagung nie zulässig (Abs 3 Satz 1). -/
theorem untersagung_nur_bei_schwerem_schaden (c m : Nat) (g : Bool) : festsetzung false c m g = .keinSchwererSchaden := by
  simp [festsetzung]

/-- Befund: Beim Unterschleif nach § 128 Z 30 gilt der erhöhte Rahmen auch ohne schweren Schaden; eine Geldbuße von 15 000,01 Euro ist dann im Rahmen, bei anderen Berufsvergehen ohne schweren Schaden nicht. -/
theorem unterschleif_erhoehter_rahmen :
    geldbusseImRahmen .pruefungsunterschleif false 1500001 = true ∧ geldbusseImRahmen .verschwiegenheit false 1500001 = false ∧
    geldbusseImRahmen .verschwiegenheit true 1500001 = true := by
  decide

/-! ## Ordnungsstrafe und Einspruch (§ 138 Abs 4) -/

/-- § 138 Abs 4 Satz 1 WTBG 2017: Der Vorsitzende darf bei Geringfügigkeit des Berufsvergehens eine Ordnungsstrafe bis 1 500 Euro (150 000 Cent) verhängen. -/
def ordnungsstrafeZulaessig (geringfuegig : Bool) (cent : Nat) : Bool := geringfuegig && cent ≤ 150000

/-- (ausgewiesen: entfaltet `ordnungsstrafeZulaessig`) Die Ordnungsstrafe des Vorsitzenden liegt bei höchstens 1 500 Euro und ist damit kleiner als die Untergrenze der Geldbuße im Verfahren vor dem Senat bei schwerem Schaden (2 000 Euro). -/
theorem ordnungsstrafe_obergrenze (cent : Nat) (h : ordnungsstrafeZulaessig true cent = true) :
    cent < (geldbusseRahmen .sonstiges true).vonCent := by
  simp [ordnungsstrafeZulaessig, geldbusseRahmen, erhoehterRahmen] at h ⊢
  omega

/-- § 138 Abs 4 Satz 2 WTBG 2017 mit § 32 Abs 2 und § 33 Abs 2 AVG (angeordnet durch § 150 Z 1): Letzter Tag der Frist für den Einspruch, zwei Wochen nach dem Tag der Zustellung. -/
def einspruchFristEnde (k : Kalender) (zustellung : Tag) : Tag := fristEndeWochen k zustellung 2

/-- § 138 Abs 2 Satz 1 WTBG 2017: Letzter Tag der Frist von zwei Wochen für die Stellungnahme des Angezeigten, ab dem Tag, an dem ihm die Anzeige zur Kenntnis gebracht wurde (dieselbe Rechnung wie beim Einspruch). -/
def stellungnahmeFristEnde (k : Kalender) (kenntnis : Tag) : Tag := fristEndeWochen k kenntnis 2

/-- § 138 Abs 4 Satz 2 WTBG 2017 mit § 33 Abs 3 AVG: Der Einspruch ist rechtzeitig, wenn er spätestens am letzten Tag der Frist dem Zustelldienst übergeben wurde. -/
def einspruchRechtzeitig (k : Kalender) (zustellung uebergabe : Tag) : Bool :=
  rechtzeitigMitPostlauf (einspruchFristEnde k zustellung) uebergabe

/-! ## Kosten (§ 148) -/

/-- Ausgang des Disziplinarverfahrens für die Kostentragung. -/
inductive Ausgang where
  /-- Schuldspruch. -/
  | schuldspruch
  /-- Freispruch. -/
  | freispruch
  /-- Jede andere Beendigung (Einstellung, Zurücklegung). -/
  | sonstigeBeendigung
  deriving DecidableEq, Repr

/-- Wer die Kosten des Verfahrens trägt. -/
inductive Kostentraeger where
  /-- Der Angezeigte. -/
  | angezeigter
  /-- Die Kammer der Wirtschaftstreuhänder. -/
  | kammer
  deriving DecidableEq, Repr

/-- § 148 Satz 1 WTBG 2017: Bei Schuldspruch der Angezeigte, in allen anderen Fällen die Kammer. -/
def kostentraeger : Ausgang → Kostentraeger
  | .schuldspruch => .angezeigter
  | _ => .kammer

/-- (ausgewiesen: entfaltet `kostentraeger`) Nur der Schuldspruch belastet den Angezeigten. -/
theorem kosten_schuldspruch (a : Ausgang) : kostentraeger a = .angezeigter ↔ a = .schuldspruch := by
  cases a <;> simp [kostentraeger]

/-! ## Verjährung (§ 150 Z 2 WTBG 2017 mit § 31 VStG) -/

/-- § 150 Z 2 WTBG 2017: Die Verjährung der Berufsvergehen richtet sich nach § 31 VStG. -/
def verjaehrung (kalender : Option Kalender) (t : VStG.Verjaehrung.Tat) (nichtEingerechnet : Nat) (handlungen : List Tag) (erlassen : Tag) :
    VStG.Verjaehrung.Ausgang :=
  VStG.Verjaehrung.pruefe kalender t nichtEingerechnet handlungen erlassen

/-- (ausgewiesen: entfaltet `verjaehrung`) Das Modell fügt der Prüfung des VStG nichts hinzu. -/
theorem verjaehrung_ist_vstg (k : Option Kalender) (t : VStG.Verjaehrung.Tat) (n : Nat) (hs : List Tag) (e : Tag) :
    verjaehrung k t n hs e = VStG.Verjaehrung.pruefe k t n hs e := rfl

/-! ## Beispiele (fiktiv) -/

/-- Geldbußen: Ein Berufsvergehen ohne schweren Schaden kann bis 15 000 Euro bestraft werden, mit schwerem Schaden bis 30 000 Euro, aber nicht unter 2 000 Euro. -/
example :
    geldbusseImRahmen .verschwiegenheit false 50000 = true ∧ geldbusseImRahmen .verschwiegenheit false 49999 = false ∧
    geldbusseImRahmen .verschwiegenheit false 1500000 = true ∧ geldbusseImRahmen .verschwiegenheit true 3000000 = true ∧
    geldbusseImRahmen .verschwiegenheit true 3000001 = false ∧ geldbusseImRahmen .verschwiegenheit true 199999 = false := by
  decide

/-- Eine Geldbuße von 22 000 Euro bei schwerem Schaden: Ersatzuntersagung von zwei Monaten ist zulässig, von drei Monaten nicht; bei 25 000 Euro ist keine Dauer geregelt. -/
example :
    festsetzung true 2200000 2 true = .zulaessig ∧ festsetzung true 2200000 3 true = .falscheDauer 2 ∧
    festsetzung true 2500000 3 true = .nichtGeregelt ∧ festsetzung true 2200000 2 false = .nichtGleichzeitig := by
  decide

/-- Ordnungsstrafe: 1 500 Euro bei Geringfügigkeit zulässig, 1 500,01 Euro nicht, ohne Geringfügigkeit nie. -/
example : ordnungsstrafeZulaessig true 150000 = true ∧ ordnungsstrafeZulaessig true 150001 = false ∧ ordnungsstrafeZulaessig false 100 = false := by
  decide

/-- Einspruch: Der Bescheid wird am Mittwoch, 8. Juli 2026 zugestellt; die Frist endet am Mittwoch, 22. Juli 2026; Übergabe an die Post am 22. Juli rechtzeitig, am 23. Juli nicht. -/
example :
    einspruchFristEnde kalender2026 (tagNr 2026 7 8) = tagNr 2026 7 22 ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 7 8) (tagNr 2026 7 22) = true ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 7 8) (tagNr 2026 7 23) = false := by
  decide

/-- Eine Zustellung am Freitag, 26. Juni 2026 ergibt als Ende den Freitag 10. Juli 2026; bei Zustellung am Donnerstag, 17. Dezember 2026 fiele das Ende auf den 31. Dezember 2026 (ein Donnerstag, kein
    gesetzlicher Feiertag), bei Zustellung am Mittwoch, 16. Dezember 2026 auf den 30. Dezember 2026. -/
example :
    einspruchFristEnde kalender2026 (tagNr 2026 6 26) = tagNr 2026 7 10 ∧
    einspruchFristEnde kalender2026 (tagNr 2026 12 17) = tagNr 2026 12 31 := by
  decide

/-- Kosten: Der Freispruch belastet die Kammer, der Schuldspruch den Angezeigten. -/
example : kostentraeger .freispruch = .kammer ∧ kostentraeger .schuldspruch = .angezeigter ∧ kostentraeger .sonstigeBeendigung = .kammer := by
  decide

/-- Verjährung (Berufsvergehen am 2. März 2026 beendet, ohne Kalender gerechnet): Eine Verfolgungshandlung am 2. März 2027 wahrt die Jahresfrist, am 3. März 2027 nicht;
    das Erkenntnis am 2. März 2029 wahrt die Dreijahresfrist, am 3. März 2029 nicht. -/
example :
    verjaehrung none { abgeschlossen := ⟨2026, 3, 2⟩ } 0 [tagNr 2027 3 2] (tagNr 2029 3 2) = .nichtVerjaehrt ∧
    verjaehrung none { abgeschlossen := ⟨2026, 3, 2⟩ } 0 [tagNr 2027 3 3] (tagNr 2029 3 2) = .verfolgungsverjaehrt ∧
    verjaehrung none { abgeschlossen := ⟨2026, 3, 2⟩ } 0 [tagNr 2027 3 2] (tagNr 2029 3 3) = .strafbarkeitsverjaehrt ∧
    verjaehrung none { abgeschlossen := ⟨2026, 3, 2⟩ } 30 [tagNr 2027 3 2] (tagNr 2029 4 1) = .nichtVerjaehrt := by
  decide

end AustrianLawLean.WTBG.Disziplinar
