import AustrianLawLean.HeimAufG.Freiheitsbeschraenkung
import AustrianLawLean.UbG.Kontrolle

/-!
# Gerichtliche Überprüfung der Freiheitsbeschränkung: Antrag, Anhörung, Entscheidung, Rekurs, Fortdauer (§§ 11, 12, 13, 15, 16, 19 HeimAufG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer 20003231): § 11 (`NOR40192839`), § 12 (`NOR40254165`), § 13 (`NOR40116533`), § 15 (`NOR40116535`),
§ 16 (`NOR40116536`), § 19 (`NOR40116538`). Alle sechs lauten auch in der Fassung vom 1. Jänner 2030 gleich (`--datum 2030-01-01`, geprüft für §§ 12, 13, 15, 19); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 11 Abs 1 HeimAufG:** „Der Bewohner, sein Vertreter, seine Vertrauensperson und der Leiter der Einrichtung sind berechtigt, einen Antrag auf gerichtliche Überprüfung einer Freiheitsbeschränkung zu stellen. Sofern der Antrag nicht von der Vertrauensperson des Bewohners
  gestellt wird, sind deren Name und Adresse im Antrag anzugeben.“ **Abs 3 Satz 1:** „Soweit im Folgenden nichts anderes bestimmt wird, sind auf das Verfahren die allgemeinen Bestimmungen des Außerstreitgesetzes anzuwenden.“
* **§ 12 Abs 1 Satz 1 HeimAufG:** „Das Gericht hat sich binnen sieben Tagen ab dem Einlangen des Antrags einen persönlichen Eindruck vom Bewohner in der Einrichtung zu verschaffen.“
* **§ 13 Abs 1 HeimAufG:** „Hat das Gericht die Anhörung nicht mit einer mündlichen Verhandlung verbunden, so hat es am Schluss der Anhörung über die vorläufige Zulässigkeit der Freiheitsbeschränkung zu entscheiden. Gelangt das Gericht zum Ergebnis, dass die Voraussetzungen der Freiheitsbeschränkung vorliegen, so hat es diese vorläufig bis zur Entscheidung nach § 15 Abs. 1 für zulässig zu erklären
  und eine mündliche Verhandlung anzuberaumen, die spätestens innerhalb von 14 Tagen nach der Anhörung stattzufinden hat.“ **Abs 2:** „Gelangt das Gericht hingegen zum Ergebnis, dass die Voraussetzungen der Freiheitsbeschränkung nicht vorliegen, so hat es diese für unzulässig zu erklären. In diesem Fall ist die Freiheitsbeschränkung sofort aufzuheben, es sei denn, dass der Leiter der Einrichtung in der Anhörung gegen diesen
  Beschluss einen Rekurs anmeldet und dass das Gericht diesem Rekurs sogleich aufschiebende Wirkung zuerkennt. […] Der Rekurs ist innerhalb von drei Tagen auszuführen.“
* **§ 15 Abs 2 Satz 1 HeimAufG:** „Erklärt das Gericht die Freiheitsbeschränkung für zulässig, so hat es hiefür im Beschluss eine bestimmte, sechs Monate nicht übersteigende Frist zu setzen und die näheren Umstände sowie das zulässige Ausmaß der Freiheitsbeschränkung unter möglichster Schonung des Bewohners genau zu bestimmen.“ **Abs 3 Satz 1:** „Erklärt das Gericht die Freiheitsbeschränkung für unzulässig, so ist diese sofort
  aufzuheben, es sei denn, dass der Leiter der Einrichtung in der Verhandlung gegen diesen Beschluss einen Rekurs anmeldet und dass das Gericht diesem Rekurs sogleich aufschiebende Wirkung zuerkennt.“ **Abs 4 Satz 1:** „Das Gericht hat, wenn die Freiheitsbeschränkung noch andauert, den Beschluss innerhalb von sieben Tagen schriftlich auszufertigen.“
* **§ 16 Abs 1 HeimAufG:** „Gegen den Beschluss, mit dem eine Freiheitsbeschränkung für zulässig erklärt wird, können der Bewohner, sein Vertreter und seine Vertrauensperson innerhalb von 14 Tagen ab Zustellung Rekurs erheben.“ **Abs 2 Satz 1:** „Gegen den Beschluss, mit dem eine Freiheitsbeschränkung für unzulässig erklärt wird, kann der Leiter der Einrichtung innerhalb von sieben Tagen ab Zustellung Rekurs erheben.“
  **Abs 3:** „Das Recht zur Rekursbeantwortung steht nur dem Bewohner, seinem Vertreter und seiner Vertrauensperson gegen Rechtsmittel des Leiters der Einrichtung zu. Die Rekursbeantwortung ist innerhalb von sieben Tagen ab Zustellung des Rechtsmittels einzubringen.“
* **§ 19 Abs 1 HeimAufG:** „Beabsichtigt die anordnungsbefugte Person, die Freiheitsbeschränkung nicht mit dem Ablauf der gerichtlich festgesetzten Frist aufzuheben, so hat sie hievon rechtzeitig unter Angabe der Gründe für die länger dauernde Freiheitsbeschränkung den Leiter der Einrichtung sowie in sinngemäßer Anwendung des § 7 Abs. 1 erster Satz den Bewohner zu verständigen.
  Der Leiter der Einrichtung hat hievon spätestens 14 Tage vor Ablauf der Frist die Vertreter und die Vertrauensperson des Bewohners unter Angabe der Gründe zu verständigen.“ **Abs 3:** „Im Beschluss, mit dem eine länger dauernde Freiheitsbeschränkung für zulässig erklärt wird, kann das Gericht eine Frist festsetzen, die ein Jahr nicht übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Fristen

Wie beim UbG (siehe `UbG.Fristen`): Die Fristen laufen „binnen“ oder „ab“ einem Ereignis; das Modell zählt den Ereignistag nicht mit (§ 125 Abs 1 ZPO) und verschiebt ein auf einen Samstag, Sonntag, Feiertag oder Karfreitag fallendes Ende auf den nächsten anderen Tag (§ 126 Abs 2 ZPO),
weil § 11 Abs 3 HeimAufG das Außerstreitgesetz für anwendbar erklärt und § 23 Abs 1 AußStrG die Fristregeln der ZPO (ausgenommen § 222 ZPO) sinngemäß anordnet (keine Regel des HeimAufG selbst; Lesart ist nur das „sinngemäß“ im Einzelnen). Die Höchstdauer der Frist nach § 15 Abs 2 und § 19 Abs 3 (sechs Monate, ein Jahr) ist eine vom Gericht zu setzende Frist und wird ohne Verschiebung gerechnet.

## Rechtsprechung

Abgefragt: `ris.py judikatur "HeimAufG §15" --gericht Justiz --text` (fünf Treffer; die Rechtssätze zu § 15 Abs 4 betreffen die Feststellung nach Aufhebung, nicht modelliert).
* **OGH RS0132278** (7 Ob 141/18p, ECLI:AT:OGH0002:2018:RS0132278): „Die Frist des § 15 Abs 2 HeimAufG ist ab dem Zeitpunkt zu berechnen zu dem der Beschluss über die Zulässigerklärung der Freiheitsbeschränkung mündlich zu verkünden ist.“ Das Modell rechnet die sechs Monate daher ab dem Tag der mündlichen Verkündung
  (`hoechstesEnde`), nicht ab der Anordnung der Freiheitsbeschränkung (Rechtsprechungssatz, anders als bei § 26 Abs 2 UbG, der ab Beginn der Unterbringung rechnet).
* **OGH RS0132722** (7 Ob 80/19v, ECLI:AT:OGH0002:2019:RS0132722): „Das Gericht hat die näheren Umstände sowie das zulässige Ausmaß der Freiheitsbeschränkungen genau zu bestimmen. Die zulässige Freiheitsbeschränkung ist daher materiell, etwa nach der Art des Eingriffs, seiner Intensität, der täglichen Dauer etc möglichst exakt festzulegen.“
  Das ist eine Anforderung an den Inhalt des Beschlusses, nicht an die Frist; nicht modelliert.
* **OGH RS0123718** (ECLI:AT:OGH0002:2008:RS0123718): „Ein Rekurs des Leiters der Einrichtung gegen eine Entscheidung, die eine freiheitsbeschränkende Maßnahme für unzulässig erklärt, ist nur zulässig, wenn das Rechtsmittel (in Anlehnung an die Vorbildbestimmung des § 28 iVm § 26 UbG) in der mündlichen Verhandlung angemeldet wurde.“
  Das Modell hat dafür den Parameter angemeldet bei `rekurs` (Rechtsprechungssatz zu § 15 Abs 3 und § 16 Abs 2).

## Befunde

* **Gegenüber dem UbG gilt im Heim die längere Frist, aber dieselbe Struktur (`anhoerung_heim_nicht_frueher_als_ubg`, `beschluss_heim_laenger_als_ubg_beispiel`):** Die Anhörung ist binnen sieben Tagen ab Einlangen nötig (UbG: vier Tage ab Kenntnis, `UbG.Kontrolle.anhoerungSpaetestens`),
  der Beschluss darf höchstens sechs Monate gelten (UbG: drei, `UbG.Kontrolle.hoechstesEnde`); die mündliche Verhandlung folgt in beiden Gesetzen innerhalb von 14 Tagen nach der Anhörung, der Rekurs gegen „zulässig“ in beiden Gesetzen binnen 14 Tagen ab Zustellung.
* **Der Fristbeginn ist verschieden (`hoechstesEnde`):** § 26 Abs 2 UbG rechnet drei Monate ab Beginn der Unterbringung, § 15 Abs 2 HeimAufG nennt keinen Beginn; der OGH rechnet ab der mündlichen Verkündung (RS0132278). Der Beginn der Freiheitsbeschränkung ist für die Höchstdauer ohne Belang.
* **Aufschub nur mit beiden Voraussetzungen (`aufschub_nur_mit_beiden`):** Wie im UbG bleibt die Freiheitsbeschränkung nur, wenn der Leiter in der Anhörung oder Verhandlung Rekurs anmeldet und das Gericht aufschiebende Wirkung zuerkennt (§ 13 Abs 2, § 15 Abs 3); sonst ist sie sofort aufzuheben. Das Modell verwendet dafür `UbG.Kontrolle.folgeUnzulaessig`.
* **Rekurs des Leiters nur mit Anmeldung (`leiter_rekurs_nur_mit_anmeldung`):** Ohne Anmeldung in der Verhandlung gibt es keinen Rekurs des Leiters (RS0123718); der Wortlaut des § 16 Abs 2 verlangt sie nicht.
* **Die Vertrauensperson des Bewohners rekurriert gegen „zulässig“ und beantwortet den Rekurs des Leiters (`rekurs_beispiele`):** Anders als im UbG, wo § 28 nur Patient und Vertreter nennt, ist die Vertrauensperson im HeimAufG ausdrücklich genannt (§ 16 Abs 1 und 3).
* **Fortdauer: Die Mitteilung an den Vertreter braucht den 14. Tag vor Ablauf (`mitteilung_vierzehn_tage_vor_ablauf`):** Der Leiter hat spätestens 14 Tage vor Ablauf der Frist zu verständigen; das UbG nennt vier Tage (`UbG.Fortdauer.mitteilungSpaetestens`). Ob 14 Tage vor Ablauf „am“ oder „vor“ dem Tag gerechnet wird, sagt der Wortlaut nicht: das Modell rechnet ablauf minus 14 Tage als letzten Tag.

**Annahmen und Lesarten:** Der Beginn der Jahresfrist des § 19 Abs 3 ist offen: Das Modell rechnet sie ab dem Ablauf der bisherigen Frist (Parameter `ablaufBisherigeFrist`, `laengerDauernd`), nicht ab der Verkündung wie bei § 15 Abs 2 (RS0132278); die Lesart folgt daraus, dass die Verlängerung an die bisherige Frist anschließt. Der Wortlaut nennt keinen Beginn, und zu § 19 HeimAufG fand das RIS (`ris.py judikatur "HeimAufG §19" --gericht Justiz --text`) keine Rechtsprechung
(Issue #129, teilweise: keine Entscheidung zu § 19 Abs 3 gefunden, auch nicht in der Volltextsuche nach HeimAufG; aber zwei Fundstellen, die gegen die Lesart „ab Ablauf der bisherigen Frist“ sprechen können).
Erstens ordnet § 19 Abs 2 letzter Satz an: „Auf das Verfahren zur Überprüfung einer länger dauernden Freiheitsbeschränkung sind die §§ 11 bis 18 anzuwenden.“ (NOR40116538); damit gilt auch § 15 (Verkündung des Beschlusses), und für die Frist des § 15 Abs 2 rechnet der OGH ab der Verkündung (RS0132278). Zweitens sagen die Materialien zu § 19 (ErläutRV 353 BlgNR 22. GP, Zu § 19, zur Stammfassung BGBl I 11/2004):
„Auf das gerichtliche Verfahren zur Überprüfung der Voraussetzungen einer länger dauernden Freiheitsbeschränkung sind im Übrigen die §§ 11 bis 18 anzuwenden. Das Gericht kann in einem solchen Fall eine längere Frist festsetzen. Diese darf aber den Zeitraum von einem Jahr nicht übersteigen.“
Beides nennt keinen Beginn der Jahresfrist und entscheidet die Frage nicht (Materialien sind keine bindende Quelle; die Schlussfolgerung „ab Verkündung“ wäre eine eigene Auslegung). OGH 7 Ob 141/18p (RS0132278, JJT_20180717_OGH0002_0070OB00141_18P0000_000) spricht nur über § 15 Abs 2; er erwähnt § 19 nur so, dass die „längstmögliche Frist, für welche die Maßnahme zulässig und binnen welcher eine Überprüfung im Sinne des § 19 HeimAufG vorzunehmen ist“, bei unterbliebener Verkündung später enden würde, und verweist für die Fristberechnung ab Verkündung (auch „§ 19 HeimAufG Anm 18“, „§ 19 HeimAufG Rz 9“) auf Schrifttum (Barth/Engel; Höllwerth in Gitschthaler/Höllwerth), das hier nur als Hinweis, nicht als Beleg dient.
Das Modell bleibt bei der Lesart; ein Beschluss, der die Jahresfrist ab der Verkündung zählt, wäre eine mögliche Gegenlesart (Beispiel: Beschluss verkündet am 14. 7. 2027, bisherige Frist bis 2. 8. 2027: Ende 14. 7. 2028 statt 2. 8. 2028; `fortdauer_beispiele` rechnet ab dem bisherigen Fristende, nicht ab der Verkündung). Die Rechnung ohne Verschiebung bei Fristende am Wochenende ist ebenfalls Lesart, denn das Gericht setzt die Frist selbst.

## Nicht modelliert

* Die Zuständigkeit (§ 11 Abs 2), die Kostentragung durch den Bund, die Anhörung im Einzelnen (wen das Gericht hört, Sachverständige, Videokonferenz nach § 12 Abs 3), die mündliche Verhandlung (§ 14), das Rekursverfahren (§ 17: Entscheidung binnen 14 Tagen), die Rekursbeantwortung gegen andere Rechtsmittel, die Feststellung nach Aufhebung (§ 18), die Inhalte des Beschlusses (RS0132722), Auflagen (§ 15 Abs 2 Satz 2).
* Ob die Anhörung mit einer mündlichen Verhandlung verbunden wurde (dann folgt § 13 Abs 1 nicht): das Modell prüft die erste Entscheidung nur für den Fall ohne Verbindung.
* Die Verständigung des Bewohners nach § 19 Abs 1 Satz 1 (sinngemäß § 7 Abs 1 erster Satz), das Antragsverfahren nach Abs 2 (Mitteilung des Vertreters, Einleitung von Amts wegen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HeimAufG.Gericht

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UbG.Fristen (fristendeTage)
open AustrianLawLean.UbG.Kontrolle (Folge folgeUnzulaessig Inhalt Recht)
open AustrianLawLean.HeimAufG.Freiheitsbeschraenkung (Sachverhalt Zulaessigkeit zulaessigkeit)

/-! ## Antrag (§ 11 Abs 1) -/

/-- Wer einen Antrag stellen will. -/
inductive Beteiligter where
  /-- Der Bewohner. -/
  | bewohner
  /-- Der Vertreter des Bewohners. -/
  | vertreter
  /-- Die Vertrauensperson des Bewohners. -/
  | vertrauensperson
  /-- Der Leiter der Einrichtung. -/
  | leiter
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Antragsberechtigung. -/
inductive Antrag where
  /-- Der Antrag ist von einer berechtigten Person gestellt und vollständig. -/
  | zulaessig
  /-- Berechtigt, aber Name und Adresse der Vertrauensperson fehlen (§ 11 Abs 1 Satz 2, wenn der Antrag nicht von ihr selbst stammt). -/
  | vertrauenspersonNichtAngegeben
  /-- Diese Person ist nicht antragsberechtigt. -/
  | nichtBerechtigt
  deriving DecidableEq, Repr

/-- § 11 Abs 1 HeimAufG: Antragsberechtigt sind der Bewohner, sein Vertreter, seine Vertrauensperson und der Leiter der Einrichtung; wenn nicht die Vertrauensperson selbst den Antrag stellt, sind deren Name und Adresse im Antrag anzugeben. -/
def antrag (wer : Beteiligter) (vertrauenspersonAngegeben : Bool) : Antrag :=
  match wer with
  | .andere => .nichtBerechtigt
  | .vertrauensperson => .zulaessig
  | _ => if vertrauenspersonAngegeben = true then .zulaessig else .vertrauenspersonNichtAngegeben

/-- § 11 Abs 1: Außer den vier genannten Personen ist niemand antragsberechtigt (ausgewiesen: entfaltet `antrag`). -/
theorem nur_die_vier_berechtigt (w : Beteiligter) (v : Bool) :
    antrag w v = .nichtBerechtigt ↔ w = .andere := by
  cases w <;> cases v <;> simp [antrag]

/-! ## Anhörung binnen sieben Tagen (§ 12 Abs 1) und erste Entscheidung (§ 13) -/

/-- § 12 Abs 1 Satz 1: Spätestens an diesem Tag hat sich das Gericht einen persönlichen Eindruck vom Bewohner zu verschaffen: sieben Tage ab dem Einlangen des Antrags (Ereignistag nicht mitgezählt, Verschiebung bei freiem Tag, siehe Kopf). -/
def anhoerungSpaetestens (eingelangt : Nat) : Nat := fristendeTage eingelangt 7

/-- § 13 Abs 1: Spätestens an diesem Tag hat die mündliche Verhandlung stattzufinden: 14 Tage nach der Anhörung. -/
def verhandlungSpaetestens (anhoerung : Nat) : Nat := fristendeTage anhoerung 14

/-- § 13 Abs 2 letzter Satz: Spätestens an diesem Tag ist der Rekurs auszuführen: drei Tage ab der Anhörung, in der er angemeldet wurde (Lesart: der Wortlaut nennt den Beginn nicht). -/
def rekursAusfuehrungSpaetestens (anhoerung : Nat) : Nat := fristendeTage anhoerung 3

/-- Ergebnis der Entscheidung nach der Anhörung (ohne Verbindung mit der mündlichen Verhandlung). -/
inductive ErsteEntscheidung where
  /-- § 13 Abs 1: Vorläufig bis zur Entscheidung nach § 15 Abs 1 für zulässig erklärt; die mündliche Verhandlung hat spätestens an diesem Tag stattzufinden. -/
  | vorlaeufigZulaessig (verhandlungSpaetestens : Nat)
  /-- § 13 Abs 2: Für unzulässig erklärt, mit der Folge. -/
  | unzulaessig (folge : Folge)
  deriving DecidableEq, Repr

/-- § 13 HeimAufG: Entscheidung am Schluss der Anhörung am Tag `anhoerung`; die Voraussetzungen beurteilt das Gericht nach § 4 (`zulaessigkeit`), Rekursanmeldung und aufschiebende Wirkung sind Parameter. -/
def ersteEntscheidung (anhoerung : Nat) (s : Sachverhalt) (rekurs aufschub : Bool) : ErsteEntscheidung :=
  if zulaessigkeit s = .zulaessig then .vorlaeufigZulaessig (verhandlungSpaetestens anhoerung)
  else .unzulaessig (folgeUnzulaessig rekurs aufschub)

/-- Die Anhörung nach dem HeimAufG liegt nie vor der Anhörung nach dem UbG bei gleichem Ausgangstag: Sieben Tage enden nicht früher als vier. -/
theorem anhoerung_heim_nicht_frueher_als_ubg (t : Nat) :
    UbG.Kontrolle.anhoerungSpaetestens t ≤ anhoerungSpaetestens t :=
  UbG.Fristen.fristende_tage_mono t (by decide)

/-- Das Ende der Sieben-Tages-Frist liegt nie vor dem rechnerischen Endtag (Einlangen plus sieben Tage). -/
theorem anhoerung_nie_vor_ablauf (t : Nat) : t + 7 ≤ anhoerungSpaetestens t :=
  UbG.Fristen.fristende_nie_frueher t 7

/-- § 13 Abs 1, 2: Die Freiheitsbeschränkung wird nur „vorläufig zulässig“, wenn die Voraussetzungen des § 4 vorliegen; ohne sie lautet das Ergebnis nie „zulässig“ (ausgewiesen: entfaltet `ersteEntscheidung`). -/
theorem ohne_voraussetzungen_nie_zulaessig (a : Nat) (s : Sachverhalt) (hs : zulaessigkeit s ≠ .zulaessig) (r b : Bool) (e : Nat) :
    ersteEntscheidung a s r b ≠ .vorlaeufigZulaessig e := by
  simp [ersteEntscheidung, hs]

/-- § 13 Abs 2: Die Freiheitsbeschränkung bleibt nach „unzulässig“ nur, wenn der Leiter Rekurs anmeldet und das Gericht aufschiebende Wirkung zuerkennt (wie im UbG). -/
theorem aufschub_nur_mit_beiden (a g : Bool) :
    folgeUnzulaessig a g = .bleibtBisRekursentscheidung ↔ a = true ∧ g = true :=
  UbG.Kontrolle.aufschub_nur_mit_beiden a g

/-! ## Beschluss (§ 15) und schriftliche Ausfertigung -/

/-- § 15 Abs 2: Das äußerste Ende der Frist nach der mündlichen Verkündung: sechs Monate ab dem Tag der Verkündung (RS0132278; derselbe Tag sechs Monate später, Klemmung am Monatsende, ohne Verschiebung). -/
def hoechstesEnde (verkuendung : Datum) : Nat := (Datum.plusMonate verkuendung 6).toTag

/-- Ergebnis des Beschlusses am Schluss der mündlichen Verhandlung. -/
inductive Beschluss where
  /-- Für zulässig erklärt, mit einer Frist bis zu diesem Tag (höchstens sechs Monate ab Verkündung). -/
  | zulaessigBis (ende : Nat)
  /-- Die festgesetzte Frist würde sechs Monate ab Verkündung übersteigen (§ 15 Abs 2): Im Modell kein zulässiger Beschluss. -/
  | fristZuLang
  /-- Für unzulässig erklärt, mit der Folge (§ 15 Abs 3). -/
  | unzulaessig (folge : Folge)
  deriving DecidableEq, Repr

/-- § 15 HeimAufG: Beschluss am Schluss der mündlichen Verhandlung (verkündet am Tag verkuendung): bei Voraussetzungen des § 4 zulässig mit Frist festgesetztBis (höchstens sechs Monate ab Verkündung), sonst unzulässig. -/
def beschluss (s : Sachverhalt) (verkuendung : Datum) (festgesetztBis : Nat) (rekurs aufschub : Bool) : Beschluss :=
  if zulaessigkeit s = .zulaessig then
    if festgesetztBis ≤ hoechstesEnde verkuendung then .zulaessigBis festgesetztBis else .fristZuLang
  else .unzulaessig (folgeUnzulaessig rekurs aufschub)

/-- § 15 Abs 2: Ein zulässiger Beschluss setzt nie eine Frist über sechs Monate ab Verkündung fest. -/
theorem beschluss_hoechstens_sechs_monate (s : Sachverhalt) (v : Datum) (f : Nat) (r a : Bool) (e : Nat)
    (h : beschluss s v f r a = .zulaessigBis e) : e ≤ hoechstesEnde v := by
  unfold beschluss at h
  split at h
  · split at h
    · cases h; assumption
    · cases h
  · cases h

/-- Sind die Voraussetzungen nicht erfüllt, kann der Beschluss nie „zulässig“ lauten (ausgewiesen: entfaltet `beschluss`). -/
theorem beschluss_ohne_voraussetzungen_nie_zulaessig (s : Sachverhalt) (hs : zulaessigkeit s ≠ .zulaessig) (v : Datum) (f : Nat) (r a : Bool) (e : Nat) :
    beschluss s v f r a ≠ .zulaessigBis e := by
  simp [beschluss, hs]

/-- § 15 Abs 4 Satz 1: Spätestens an diesem Tag ist der Beschluss schriftlich auszufertigen, wenn die Freiheitsbeschränkung noch andauert: sieben Tage ab der Verkündung. -/
def ausfertigungSpaetestens (verkuendung : Nat) : Nat := fristendeTage verkuendung 7

/-! ## Rekurs (§ 16) -/

/-- § 16 Abs 1 und 2 HeimAufG: Das Rekursrecht und seine Frist, wenn der Beschluss am Tag `zustellung` zugestellt wurde. Bewohner, Vertreter und Vertrauensperson haben 14 Tage gegen „zulässig“; der Leiter hat sieben Tage gegen „unzulässig“,
    aber nur, wenn er den Rekurs in der Verhandlung angemeldet hat (angemeldet, RS0123718). -/
def rekurs (wer : Beteiligter) (inhalt : Inhalt) (zustellung : Nat) (angemeldet : Bool) : Recht :=
  match inhalt, wer with
  | .zulaessig, .bewohner => .bis (fristendeTage zustellung 14)
  | .zulaessig, .vertreter => .bis (fristendeTage zustellung 14)
  | .zulaessig, .vertrauensperson => .bis (fristendeTage zustellung 14)
  | .unzulaessig, .leiter => if angemeldet = true then .bis (fristendeTage zustellung 7) else .keinRecht
  | _, _ => .keinRecht

/-- § 16 Abs 3: Das Recht zur Rekursbeantwortung haben nur Bewohner, Vertreter und Vertrauensperson, gegen den Rekurs des Leiters, binnen sieben Tagen ab Zustellung des Rechtsmittels. -/
def beantwortung (wer : Beteiligter) (zustellungDesRekurses : Nat) : Recht :=
  match wer with
  | .bewohner => .bis (fristendeTage zustellungDesRekurses 7)
  | .vertreter => .bis (fristendeTage zustellungDesRekurses 7)
  | .vertrauensperson => .bis (fristendeTage zustellungDesRekurses 7)
  | _ => .keinRecht

/-- RS0123718: Der Leiter hat gegen „unzulässig“ ein Rekursrecht genau dann, wenn er den Rekurs in der Verhandlung angemeldet hat (ausgewiesen: entfaltet `rekurs`). -/
theorem leiter_rekurs_nur_mit_anmeldung (z : Nat) :
    rekurs .leiter .unzulaessig z false = .keinRecht ∧ ∃ e, rekurs .leiter .unzulaessig z true = .bis e :=
  ⟨by simp [rekurs], fristendeTage z 7, by simp [rekurs]⟩

/-- Bewohner und Leiter haben nur gegen den jeweils beschwerenden Beschluss ein Rekursrecht: Der Bewohner nicht gegen „unzulässig“, der Leiter nicht gegen „zulässig“ (ausgewiesen: entfaltet `rekurs`). -/
theorem rekurs_nur_gegen_beschwerenden_beschluss (z : Nat) (a : Bool) :
    rekurs .bewohner .unzulaessig z a = .keinRecht ∧ rekurs .leiter .zulaessig z a = .keinRecht := by
  simp [rekurs]

/-! ## Länger dauernde Freiheitsbeschränkung (§ 19) -/

/-- § 19 Abs 1 Satz 2: Spätestens an diesem Tag hat der Leiter die Vertreter und die Vertrauensperson zu verständigen: 14 Tage vor Ablauf der Frist (Lesart: ablauf minus 14, ohne Verschiebung). -/
def mitteilungSpaetestens (ablauf : Nat) : Nat := ablauf - 14

/-- Ergebnis eines Beschlusses über die länger dauernde Freiheitsbeschränkung. -/
inductive Fortdauer where
  /-- Für zulässig erklärt, mit einer Frist bis zu diesem Tag (höchstens ein Jahr). -/
  | zulaessigBis (ende : Nat)
  /-- Die festgesetzte Frist würde ein Jahr übersteigen (§ 19 Abs 3). -/
  | fristZuLang
  /-- Für unzulässig erklärt. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 19 Abs 3: Das äußerste Ende der Frist bei länger dauernder Freiheitsbeschränkung: ein Jahr ab dem Ablauf der bisherigen Frist (Lesart, siehe die Annahmen im Dateikopf; ohne Verschiebung). -/
def hoechstesEndeFortdauer (ablaufBisherigeFrist : Datum) : Nat := (Datum.plusMonate ablaufBisherigeFrist 12).toTag

/-- § 19 HeimAufG: Beschluss über die länger dauernde Freiheitsbeschränkung: Bei Voraussetzungen des § 4 zulässig mit Frist festgesetztBis (höchstens ein Jahr ab dem Ablauf der bisherigen Frist), sonst unzulässig. -/
def laengerDauernd (s : Sachverhalt) (ablaufBisherigeFrist : Datum) (festgesetztBis : Nat) : Fortdauer :=
  if zulaessigkeit s = .zulaessig then
    if festgesetztBis ≤ hoechstesEndeFortdauer ablaufBisherigeFrist then .zulaessigBis festgesetztBis else .fristZuLang
  else .unzulaessig

/-- § 19 Abs 3: Ein zulässiger Beschluss setzt nie eine Frist über ein Jahr ab dem Ablauf der bisherigen Frist fest. -/
theorem fortdauer_hoechstens_ein_jahr (s : Sachverhalt) (a : Datum) (f e : Nat) (h : laengerDauernd s a f = .zulaessigBis e) :
    e ≤ hoechstesEndeFortdauer a := by
  unfold laengerDauernd at h
  split at h
  · split at h
    · cases h; assumption
    · cases h
  · cases h

/-- Die Mitteilung liegt vor dem Ablauf der Frist, wenn der Ablauf mehr als 14 Tage nach dem Ausgangspunkt der Zählung liegt (kein Rückwärtsrechnen unter Null). -/
theorem mitteilung_vierzehn_tage_vor_ablauf (ablauf : Nat) (h : 14 ≤ ablauf) : mitteilungSpaetestens ablauf + 14 = ablauf := by
  simp [mitteilungSpaetestens]
  omega

/-! ## Beispiele (jeder Ausgang) -/

/-- Ein Sachverhalt, der alle Voraussetzungen des § 4 erfüllt, und einer ohne Gefährdung. -/
def voll : Sachverhalt := ⟨true, false, true, true, true, false⟩

/-- Ein Sachverhalt ohne ernstliche Gefährdung. -/
def ohneGefahr : Sachverhalt := ⟨true, false, false, true, true, false⟩

/-- Alle Ausgänge der Antragsberechtigung. -/
theorem antrag_beispiele :
    antrag .bewohner true = .zulaessig ∧ antrag .vertreter false = .vertrauenspersonNichtAngegeben ∧
    antrag .vertrauensperson false = .zulaessig ∧ antrag .leiter true = .zulaessig ∧ antrag .andere true = .nichtBerechtigt := by
  decide

/-- Antrag eingelangt Dienstag 12. Jänner 2027: Anhörung spätestens Dienstag 19. Jänner; Anhörung Dienstag 19. Jänner: Verhandlung spätestens Dienstag 2. Februar; Rekurs auszuführen binnen drei Tagen ab Anhörung: Freitag 22. Jänner. -/
theorem fristen_beispiele :
    anhoerungSpaetestens (tagNr 2027 1 12) = tagNr 2027 1 19 ∧
    verhandlungSpaetestens (tagNr 2027 1 19) = tagNr 2027 2 2 ∧
    rekursAusfuehrungSpaetestens (tagNr 2027 1 19) = tagNr 2027 1 22 ∧
    ausfertigungSpaetestens (tagNr 2027 2 2) = tagNr 2027 2 9 := by
  decide

/-- Alle Ausgänge der ersten Entscheidung: vorläufig zulässig, unzulässig mit sofortiger Aufhebung, unzulässig mit Aufschub. -/
theorem ersteEntscheidung_beispiele :
    ersteEntscheidung (tagNr 2027 1 19) voll false false = .vorlaeufigZulaessig (tagNr 2027 2 2) ∧
    ersteEntscheidung (tagNr 2027 1 19) ohneGefahr false false = .unzulaessig .sogleichAufheben ∧
    ersteEntscheidung (tagNr 2027 1 19) ohneGefahr true true = .unzulaessig .bleibtBisRekursentscheidung := by
  decide

/-- Alle Ausgänge des Beschlusses. Verkündung Dienstag 2. Februar 2027: Höchstes Ende Montag 2. August 2027. Eine Frist bis Freitag 30. Juli ist zulässig, bis Dienstag 3. August zu lang. Beim UbG wären es nur drei Monate (2. Mai 2027). -/
theorem beschluss_beispiele :
    hoechstesEnde ⟨2027, 2, 2⟩ = tagNr 2027 8 2 ∧
    beschluss voll ⟨2027, 2, 2⟩ (tagNr 2027 7 30) false false = .zulaessigBis (tagNr 2027 7 30) ∧
    beschluss voll ⟨2027, 2, 2⟩ (tagNr 2027 8 3) false false = .fristZuLang ∧
    beschluss ohneGefahr ⟨2027, 2, 2⟩ (tagNr 2027 7 30) false false = .unzulaessig .sogleichAufheben ∧
    beschluss ohneGefahr ⟨2027, 2, 2⟩ (tagNr 2027 7 30) true true = .unzulaessig .bleibtBisRekursentscheidung := by
  decide

/-- Der Höchstzeitraum beträgt im Heim sechs, in der psychiatrischen Abteilung drei Monate: bei gleichem Ausgangstag endet die Heimfrist später. -/
theorem beschluss_heim_laenger_als_ubg_beispiel :
    UbG.Kontrolle.hoechstesEnde ⟨2027, 2, 2⟩ = tagNr 2027 5 2 ∧ UbG.Kontrolle.hoechstesEnde ⟨2027, 2, 2⟩ < hoechstesEnde ⟨2027, 2, 2⟩ := by
  decide

/-- Rekurs: Zustellung Mittwoch 3. Februar 2027: Der Bewohner, der Vertreter und die Vertrauensperson können bis Mittwoch 17. Februar Rekurs erheben; der Leiter bis Mittwoch 10. Februar, aber nur mit Anmeldung; die Beantwortung
    des Rekurses des Leiters (zugestellt Donnerstag 11. Februar) bis Donnerstag 18. Februar; der Leiter hat kein Beantwortungsrecht. -/
theorem rekurs_beispiele :
    rekurs .bewohner .zulaessig (tagNr 2027 2 3) false = .bis (tagNr 2027 2 17) ∧
    rekurs .vertreter .zulaessig (tagNr 2027 2 3) false = .bis (tagNr 2027 2 17) ∧
    rekurs .vertrauensperson .zulaessig (tagNr 2027 2 3) false = .bis (tagNr 2027 2 17) ∧
    rekurs .leiter .unzulaessig (tagNr 2027 2 3) true = .bis (tagNr 2027 2 10) ∧
    rekurs .leiter .unzulaessig (tagNr 2027 2 3) false = .keinRecht ∧
    rekurs .leiter .zulaessig (tagNr 2027 2 3) true = .keinRecht ∧
    beantwortung .vertrauensperson (tagNr 2027 2 11) = .bis (tagNr 2027 2 18) ∧
    beantwortung .leiter (tagNr 2027 2 11) = .keinRecht := by
  decide

/-- Alle Ausgänge der länger dauernden Freiheitsbeschränkung. Bisherige Frist bis Montag 2. August 2027: Höchstes Ende Mittwoch 2. August 2028; die Mitteilung an Vertreter und Vertrauensperson spätestens am 19. Juli 2027. -/
theorem fortdauer_beispiele :
    hoechstesEndeFortdauer ⟨2027, 8, 2⟩ = tagNr 2028 8 2 ∧
    laengerDauernd voll ⟨2027, 8, 2⟩ (tagNr 2028 7 31) = .zulaessigBis (tagNr 2028 7 31) ∧
    laengerDauernd voll ⟨2027, 8, 2⟩ (tagNr 2028 8 3) = .fristZuLang ∧
    laengerDauernd ohneGefahr ⟨2027, 8, 2⟩ (tagNr 2028 7 31) = .unzulaessig ∧
    mitteilungSpaetestens (tagNr 2027 8 2) = tagNr 2027 7 19 := by
  decide

end AustrianLawLean.HeimAufG.Gericht
