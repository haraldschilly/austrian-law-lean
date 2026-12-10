import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Vertragsbedienstete des Bundes: Entgeltfortzahlung bei Krankheit, Kündigung und Kündigungsfristen (§§ 24, 32, 33 VBG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer 10008115)
§ 24 (`NOR40145409`), § 32 (`NOR40249705`), § 33 (`NOR12108372`). Alle drei lauten für das Fassungsdatum 1. Juni 2027 gleich (gleiche Dokumentnummern); eine kundgemachte
künftige Fassung gibt es nicht.

Zitate:
* **§ 24 Abs 1 VBG:** „Ist der Vertragsbedienstete nach Antritt des Dienstes durch Unfall oder Krankheit an der Dienstleistung verhindert, ohne daß er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit
  herbeigeführt hat, so behält er den Anspruch auf das Monatsentgelt bis zur Dauer von 42 Kalendertagen, wenn aber das Dienstverhältnis fünf Jahre gedauert hat, bis zur Dauer von 91 Kalendertagen, und wenn
  es 10 Jahre gedauert hat, bis zur Dauer von 182 Kalendertagen.“
* **§ 24 Abs 2 VBG (Auszug):** „[…] wenn die Minderung der Erwerbsfähigkeit mindestens 50 vH beträgt, derart, daß das Ausmaß der auf solche Schädigungen zurückzuführenden Dienstverhinderungen nur zu zwei Dritteln auf
  die im Abs. 1 angeführten Zeiträume angerechnet wird, wenn jedoch die Minderung der Erwerbsfähigkeit mindestens 70 vH beträgt, derart, daß das Ausmaß der auf solche Schädigungen zurückzuführenden Dienstverhinderungen
  nur zur Hälfte auf die im Abs. 1 angeführten Zeiträume angerechnet wird.“ (Voraussetzung: Rente nach dem Kriegsopferversorgungsgesetz 1957 oder dem Opferfürsorgegesetz.)
* **§ 24 Abs 3 VBG:** „Dauert die Dienstverhinderung über die in den Abs. 1 und 2 bestimmten Zeiträume hinaus an, so gebührt den Vertragsbediensteten für die gleichen Zeiträume die Hälfte des Monatsentgeltes.“
* **§ 24 Abs 5 VBG:** „Tritt innerhalb von sechs Monaten nach Wiederantritt des Dienstes abermals eine Dienstverhinderung durch Krankheit oder infolge desselben Unfalles ein, so gilt sie als Fortsetzung der früheren
  Dienstverhinderung.“
* **§ 24 Abs 7 VBG:** „Wird der Vertragsbedienstete nach Antritt des Dienstes durch andere wichtige, seine Person betreffende Gründe ohne sein Verschulden an der Dienstleistung verhindert, so gebühren ihm das Monatsentgelt
  für die ersten 15 Kalendertage in voller Höhe, für weitere 15 Kalendertage in halber Höhe.“
* **§ 24 Abs 9 Satz 1 bis 4 VBG:** „Haben Dienstverhinderungen wegen Unfall oder Krankheit oder aus den Gründen des Abs. 7 ein Jahr gedauert, so endet das Dienstverhältnis mit Ablauf dieser Frist, es sei denn, daß vorher seine
  Fortsetzung vereinbart wurde. Bei der Berechnung der einjährigen Frist gilt eine Dienstverhinderung, die innerhalb von sechs Monaten nach Wiederantritt des Dienstes eintritt, als Fortsetzung der früheren Dienstverhinderung.
  Der Dienstgeber hat den Vertragsbediensteten spätestens drei Monate vor Ablauf der Frist nachweislich vom bevorstehenden Ende des Dienstverhältnisses gemäß Satz 1 zu verständigen. Erfolgt die nachweisliche Verständigung
  später, so endet das Dienstverhältnis drei Monate nach dieser Verständigung, sofern der Vertragsbedienstete bis dahin den Dienst nicht wieder angetreten hat und vor Ablauf dieser Frist auch keine Verlängerung des
  Dienstverhältnisses vereinbart worden ist.“
* **§ 24 Abs 10 VBG:** „Dienstzeiten in Dienstverhältnissen zu einer Gebietskörperschaft sind, wenn zwischen Beendigung eines solchen Dienstverhältnisses und der Aufnahme jeweils nicht mehr als sechs Wochen verstrichen sind und
  das jeweilige Dienstverhältnis durch Kündigung seitens des Dienstgebers oder durch Zeitablauf aufgelöst wurde, der Dauer des Dienstverhältnisses im Sinne der Abs. 1 und 7 zuzurechnen.“
* **§ 32 Abs 1 VBG:** „Der Dienstgeber kann ein Dienstverhältnis, das ununterbrochen ein Jahr gedauert hat, nur schriftlich und mit Angabe des Grundes kündigen.“
* **§ 32 Abs 2 VBG (Auszug):** „Ein Grund, der den Dienstgeber nach Ablauf der im Abs. 1 genannten Frist zur Kündigung berechtigt, liegt insbesondere vor, wenn der Vertragsbedienstete 1. seine Dienstpflicht gröblich verletzt,
  sofern nicht die Entlassung in Frage kommt, 2. sich für die Erfüllung der dienstlichen Aufgaben als gesundheitlich ungeeignet erweist, […] 4. aus Gründen, die er zu vertreten hat oder die in seiner Person gelegen sind,
  a) eine Grundausbildung nach § 67 in den Entlohnungsgruppen aa) v1 und v2 in den ersten vier Jahren, bb) v3 und h1 in den ersten beiden Jahren und cc) v4, h2 und h3 im ersten Jahr des Dienstverhältnisses nicht absolviert […]
  5. handlungsunfähig wird, […] 7. vor dem Zeitpunkt der Beendigung des Dienstverhältnisses das für Leistungen aus dem Versicherungsfall des Alters in der gesetzlichen Pensionsversicherung für männliche Versicherte vorgeschriebene
  Anfallsalter erreicht hat, 8. das 65. Lebensjahr vollendet hat, und einen Anspruch auf einen Ruhegenuß aus einem öffentlichen Dienstverhältnis hat oder mit Erfolg geltend machen kann.“
* **§ 32 Abs 4 VBG:** „Der Dienstgeber kann das Dienstverhältnis des Vertragsbediensteten auch wegen einer Änderung des Arbeitsumfanges, der Organisation des Dienstes oder der Arbeitsbedingungen kündigen, wenn eine
  Weiterbeschäftigung in einer seiner Einstufung entsprechenden Verwendung im Versetzungsbereich seiner Personalstelle nicht möglich ist, es sei denn, die Kündigungsfrist würde in einem Zeitpunkt enden, in dem er das 50. Lebensjahr
  vollendet und bereits zehn Jahre in diesem Dienstverhältnis zugebracht hat.“
* **§ 32 Abs 5 VBG:** „Ein Vertragsbediensteter darf nicht wegen Bedarfsmangels (Abs. 4) gekündigt werden, wenn er im Rahmen seines Dienstverhältnisses 1. mit einer zeitlich begrenzten Funktion oder 2. dauernd mit einer der
  Bewertungsgruppe 4 der Funktionsgruppe v1 zugeordneten Funktion betraut ist oder betraut war.“
* **§ 32 Abs 7 VBG (Auszug):** „Eine Vertragsbedienstete oder ein Vertragsbediensteter darf nicht aufgrund der Beantragung, Inanspruchnahme oder Ausübung 1. einer Telearbeit nach § 5c, 2. einer Herabsetzung der regelmäßigen
  Wochendienstzeit zur Betreuung eines Kindes […] 6. einer Pflegefreistellung nach § 29f gekündigt werden.“
* **§ 33 VBG:** „Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche, 6 Monaten 2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate,
  15 Jahren 5 Monate. Sie hat, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Woche, wenn sie nach Monaten bemessen ist, mit dem Ablauf eines Kalendermonates zu enden. Bei der Berechnung der Kündigungsfrist ist
  § 24 Abs. 10 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VBG §24"`, `"VBG §32"` und `"VBG §33"` mit `--gericht Justiz` (der OGH entscheidet über Vertragsbedienstete, weil das Dienstverhältnis privatrechtlich ist), mit Text gelesen.
* **OGH RS0134585 (8 ObA 56/23b), zu § 24 Abs 9:** „Die Zusammenrechnung von Krankenstandszeiten setzt nicht voraus, dass die Krankenstände dieselbe medizinische Ursache haben.“ Das Modell fragt deshalb bei der Fortsetzung der Dienstverhinderung (`istFortsetzung`) nicht nach der Ursache.
* **OGH RS0134584 (8 ObA 56/23b), zu § 24 Abs 9:** „Die Verständigungspflicht dient dem Schutz des Vertragsbediensteten, der dadurch die Chance haben soll, rechtzeitig Maßnahmen zu ergreifen, um den Dienst vor Ablauf der Jahresfrist wieder antreten zu können, oder zumindest eine vertragliche
  Verlängerung des Dienstverhältnisses bis zu seiner Gesundung zu erwirken.“ Das Modell lässt die Verständigung deshalb das Ende nie vorverlegen (`ende_nie_vor_fristablauf`).
* **OGH RS0129049 (9 ObA 66/13s u. a.), zu § 24 Abs 9:** „Das dem öffentlichen Dienstgeber in § 24 Abs 9 VBG eingeräumte Ermessen (Kann‑Bestimmung), auf die automatische Beendigung des Dienstverhältnisses bei Langzeitkrankenständen zu dringen, ist von nachvollziehbaren Gesichtspunkten getragen.“
  `endeNachJahr` gibt also nur den Tag an, an dem das Dienstverhältnis endet, **wenn** der Dienstgeber auf die Beendigung dringt; ob er es tut, ist nicht modelliert.
* **OGH RS0082225 (4 Ob 112/79 u. a.), zu § 32 Abs 2:** „Ob eine Kündigung nach § 32 Abs 2 VBG berechtigt ist, ist nach dem Zeitpunkt der Kündigungserklärung zu beurteilen“; die Wertung `grundVorhanden` gilt also für diesen Zeitpunkt.
* **OGH RS0105940 (8 ObA 2152/96w u. a.), zu § 32 Abs 2 Z 1:** das Verhalten muss „‚gröblich‘ die Dienstpflichten verletzend sein und somit über bloß geringfügige Ordnungswidrigkeiten hinausgehen“ (bei der Kündigung muss die Weiterbeschäftigung nicht schlechthin unzumutbar sein, anders als bei der Entlassung). Wertung, nicht modelliert.
* **OGH RS0028543 (9 ObA 157/88 u. a.):** „Eine Kündigung nach dem VBG ist vom Arbeitgeber unverzüglich auszusprechen, nachdem ihm der Kündigungsgrund bekannt geworden ist.“ Der Verlust des Kündigungsrechts durch Zuwarten ist nicht modelliert.
* **OGH RS0028839 (4 Ob 6/76 u. a.), zu § 33:** betrifft die ungerechtfertigte Entlassung (Wahlrecht des Dienstnehmers), nicht die Berechnung der Frist. Zum Fristende bei Wochenfristen (§ 33 Satz 2) wurde keine Entscheidung gefunden (Lesart 2; Issue #125, teilweise).
* **OGH RS0028145 (4 Ob 18/75 u. a., ECLI:AT:OGH0002:1975:RS0028145, JJR_19750422_OGH0002_0040OB00018_7500000_002), zu § 902 ABGB, Issue #125, teilweise:** „Für die Berechnung der in § 20 AngG der Dauer nach festgelegten Kündigungsfristen ist § 902 ABGB maßgeblich, wobei dessen Abs 2 nur sinngemäß anzuwenden ist“; „Der Tag der Kündigungserklärung ist nicht der letzte Tag der Frist, sondern jener, der den Lauf der Frist auslöst.“ Die Entscheidung betrifft das Angestelltengesetz, nicht § 33 VBG; dass auch § 33 Satz 2 VBG nach § 902 Abs 2 ABGB (Ende am Tag, der „nach seiner Benennung“ dem Tag des Fristbeginns entspricht) zu lesen ist, wäre eine Analogie, vom OGH für § 33 VBG nicht ausgesprochen.
* **Parallelnormen der Länder (Issue #125, teilweise; Gesetzgeber, keine Rechtsprechung):** Die Wiener Vertragsbedienstetenordnung 1995 sagt in § 43 Abs 2 (LWI40000984) ausdrücklich: „mit dem Ablauf eines Samstags“; das Wiener Bedienstetengesetz sagt in § 130 Abs 2 (LWI40012009): „mit dem Ablauf einer Woche ab Zugang der Kündigung“. Der Wortlaut von § 33 VBG („mit dem Ablauf einer Woche“) und von § 54 Abs 1 Oö. Landes-Vertragsbedienstetengesetz (LOO40015981) nennt weder einen Wochentag noch eine Kalenderwoche, anders als beim Monat („Kalendermonates“). Das spräche eher für sieben Tage ab Zugang (eigene Wertung, keine Quelle), entscheidet für den Bund aber nichts.

## Befunde

* **Die Höchstdauer der vollen Entgeltfortzahlung steigt mit der Dienstzeit (`hoechstdauerTage_mono`):** 42, ab fünf Jahren 91, ab zehn Jahren 182 Kalendertage; danach die gleiche Zahl an Tagen zur Hälfte
  (`krankenstand_beispiele`). Insgesamt also höchstens das Doppelte der Zahl.
* **Eine Rente nach dem Kriegsopferversorgungsgesetz streckt den Anspruch (`rentenverbrauch_nie_mehr_als_tage`):** Bei einer Minderung der Erwerbsfähigkeit von mindestens 50 vH zählen die darauf beruhenden Tage nur zu zwei Dritteln,
  ab 70 vH nur zur Hälfte (Modell in Sechsteltagen, ohne Rundung).
* **Ein Jahr Krankenstand beendet das Dienstverhältnis (`endeNachJahr_beispiele`):** Ohne rechtzeitige nachweisliche Verständigung endet es erst drei Monate nach der Verständigung; die Verständigung kann das Ende also nie vorverlegen
  (`ende_nie_vor_fristablauf`).
* **Bis zu einem Jahr Dienstverhältnis keine Form und kein Grund (`kuendigung_unter_einem_jahr_formfrei`):** Ab einem Jahr genügt auch ein vorliegender Grund nicht, wenn er nicht angegeben ist oder die Kündigung nicht schriftlich ist
  (`kuendigung_ab_einem_jahr_braucht_form`). Wer wegen Telearbeit, Pflegefreistellung und dergleichen gekündigt wird, ist stets zu Unrecht gekündigt (`verbotener_grund_geht_vor`).
* **Altersschutz bei Bedarfskündigung (`bedarfskuendigung_geschuetzt_ab_50_und_10`):** Wer am Ende der Frist das 50. Lebensjahr vollendet hat und zehn Jahre im Dienstverhältnis ist, kann nicht wegen Bedarfsmangels gekündigt werden.
* **Fristen (`kuendigungsfrist_mono`, `kuendigungsende_wochen_beispiel`, `kuendigungsende_monate_beispiel`):** Je länger das Dienstverhältnis, desto länger die Frist; sie endet bei Wochen an einem Sonntag, bei Monaten am Monatsletzten.

**Lesarten:**
1. Die Dauer des Dienstverhältnisses wird in ganzen Monaten gemessen; ein Monat ist vollendet mit Ablauf des Vortags des Monatstages (wie die Vorrückung in `GehG.Gehaltsschema`).
2. Eine Wochenfrist beginnt am Tag nach dem Zugang der Kündigung und endet mit dem Ablauf des Sonntags, der auf den Tag `Zugang + 7 · n` fällt oder mit diesem zusammenfällt (§ 33 Satz 2: „mit dem Ablauf einer Woche“); eine Monatsfrist mit dem Monatsletzten des Monats, in den
   `Zugang + n Monate` (mit Klemmregel) fällt. Ob § 33 Satz 2 die Kalenderwoche oder jede nach dem Zugang beginnende Woche meint, ist nicht entschieden (Issue #125, teilweise: Der Wortlaut nennt anders als beim Monat keine „Kalender“woche, und Wien sagt in der Vertragsbedienstetenordnung „Samstag“, im Bedienstetengesetz „ab Zugang“, siehe Abschnitt Rechtsprechung; eine bindende Entscheidung fehlt).
3. Das Ende nach einem Jahr Dienstverhinderung (Abs 9): Die Jahresfrist beginnt am ersten Tag der Verhinderung und endet mit Ablauf des Vortags des Jahrestages; die Verständigungsfrist von drei Monaten beginnt dagegen am Tag nach der Verständigung
   (Ablauf des Tages, der drei Monate danach der Zahl nach entspricht).
4. Eine neue Verhinderung gilt als Fortsetzung, wenn sie bis zum Tag eintritt, der sechs Monate nach dem Wiederantritt der Zahl nach entspricht (einschließlich).
5. Abs 2 Z 4 lit a (Frist der Grundausbildung): Die Verlängerungen des Abs 3 und die Bemessung in vollen Jahren ab Dienstbeginn sind nicht modelliert (nur die Grundfrist).

## Nicht modelliert

* Die Höhe des Entgelts je Kalendertag in der Krankheit (das Gesetz sagt „das Monatsentgelt“ beziehungsweise „die Hälfte“; die Tagesrechnung des Monats fehlt im Wortlaut) und der Anspruch auf Krankengeld nach dem ASVG für die Zeit ohne Entgelt.
* Die Verlängerung der Fortzahlung bei Dienstunfall (Abs 6, Ermessen), das Beschäftigungsverbot nach dem Mutterschutzgesetz (Abs 8), das Verschulden (Vorsatz, grobe Fahrlässigkeit) an der Dienstverhinderung.
* Die Zurechnung von Vordienstzeiten nach Abs 10 (die Dauer ist ein Parameter), die Kündigungsbeschränkungen bei Niederkunft (Abs 6, MSchG), die Beweislast (Abs 9) und die schriftliche Begründung auf Verlangen (Abs 8).
* Die Kündigung durch den Vertragsbediensteten (Abs 1 spricht nur den Dienstgeber an), die Entlassung (§ 34), befristete Dienstverhältnisse, Probemonat und das Verfahren vor dem Personalvertretungsorgan.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VBG.Beendigung

open Grundlagen
open Grundlagen.Datum

/-! ## Entgeltfortzahlung (§ 24) -/

/-- § 24 Abs 1 VBG: Die Höchstdauer in Kalendertagen, für die das volle Monatsentgelt bei Krankheit oder Unfall fortgezahlt wird, nach der Dauer des Dienstverhältnisses in ganzen Monaten
    (fünf Jahre sind 60, zehn Jahre 120 Monate). -/
def hoechstdauerTage (dauerMonate : Nat) : Nat :=
  if 120 ≤ dauerMonate then 182 else if 60 ≤ dauerMonate then 91 else 42

/-- Befund: Wer länger im Dienst ist, hat nie weniger Tage Anspruch. -/
theorem hoechstdauerTage_mono (a b : Nat) (h : a ≤ b) : hoechstdauerTage a ≤ hoechstdauerTage b := by
  unfold hoechstdauerTage
  repeat' split
  all_goals omega

/-- Der Entgeltanspruch an einem Krankenstandstag. -/
inductive Anspruch where
  | voll
  | halb
  | keiner
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 3 VBG: Der Anspruch an einem Tag, wenn davor schon `verbrauchSechstel` Sechstel Tage der Höchstdauer verbraucht sind: Solange weniger als die Höchstdauer verbraucht ist, das volle Monatsentgelt, danach für die gleiche Zahl
    von Tagen die Hälfte, dann keiner. Sechsteltage, damit die Anrechnung nach Abs 2 (zwei Drittel, die Hälfte) ohne Rundung rechnet. -/
def anspruchAm (dauerMonate verbrauchSechstel : Nat) : Anspruch :=
  if verbrauchSechstel < 6 * hoechstdauerTage dauerMonate then .voll
  else if verbrauchSechstel < 12 * hoechstdauerTage dauerMonate then .halb
  else .keiner

/-- § 24 Abs 2 VBG: Der Verbrauch in Sechsteltagen für `tage` Tage Dienstverhinderung wegen einer Gesundheitsschädigung, für die eine Rente nach dem Kriegsopferversorgungsgesetz 1957 oder dem Opferfürsorgegesetz bezogen wird,
    bei einer Minderung der Erwerbsfähigkeit von `mde` vH: ab 70 zur Hälfte (3 Sechstel je Tag), ab 50 zu zwei Dritteln (4 Sechstel), sonst voll (6 Sechstel). -/
def rentenVerbrauchSechstel (tage mde : Nat) : Nat :=
  if 70 ≤ mde then 3 * tage else if 50 ≤ mde then 4 * tage else 6 * tage

/-- Befund: Die Rentenanrechnung zählt nie mehr als die Tage selbst. -/
theorem rentenverbrauch_nie_mehr_als_tage (tage mde : Nat) : rentenVerbrauchSechstel tage mde ≤ 6 * tage := by
  unfold rentenVerbrauchSechstel
  repeat' split
  all_goals omega

/-- Beispiele (alle Ausgänge): 42 Tage voll und 42 Tage halb bei kurzer Dienstzeit; mit zehn Jahren 182; ein Tag nach der doppelten Höchstdauer kein Anspruch mehr; mit 70 vH Minderung der Erwerbsfähigkeit reichen die 42 Tage doppelt so weit. -/
theorem krankenstand_beispiele :
    anspruchAm 10 (6 * 41) = .voll ∧ anspruchAm 10 (6 * 42) = .halb ∧ anspruchAm 10 (6 * 83) = .halb ∧ anspruchAm 10 (6 * 84) = .keiner ∧
    anspruchAm 60 (6 * 90) = .voll ∧ anspruchAm 60 (6 * 91) = .halb ∧ anspruchAm 120 (6 * 181) = .voll ∧ anspruchAm 120 (6 * 182) = .halb ∧
    anspruchAm 10 (rentenVerbrauchSechstel 80 70) = .voll ∧ anspruchAm 10 (rentenVerbrauchSechstel 84 70) = .halb := by
  decide

/-- § 24 Abs 7 VBG: Der Anspruch am `n`-ten Tag (ab 0) einer Dienstverhinderung aus anderen wichtigen persönlichen Gründen: die ersten 15 Kalendertage voll, die weiteren 15 halb, dann keiner. -/
def anspruchAndererGrund (verbrauchteTage : Nat) : Anspruch :=
  if verbrauchteTage < 15 then .voll else if verbrauchteTage < 30 then .halb else .keiner

/-- Beispiele (alle Ausgänge). -/
example : anspruchAndererGrund 14 = .voll ∧ anspruchAndererGrund 15 = .halb ∧ anspruchAndererGrund 29 = .halb ∧ anspruchAndererGrund 30 = .keiner := by decide

/-- § 24 Abs 5 VBG (**Lesart 4**): Eine neue Dienstverhinderung (Beginn `neuerBeginn`) gilt als Fortsetzung der früheren, wenn sie spätestens an dem Tag beginnt, der sechs Monate nach dem Wiederantritt der Zahl nach entspricht. -/
def istFortsetzung (wiederantritt neuerBeginn : Datum) : Bool := le neuerBeginn (plusMonate wiederantritt 6)

/-- Beispiele (beide Ausgänge): Wiederantritt am 1. 3. 2026; Beginn am 1. 9. 2026 gilt noch als Fortsetzung, am 2. 9. 2026 nicht mehr. -/
example : istFortsetzung ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = true ∧ istFortsetzung ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ = false := by decide

/-- § 24 Abs 9 Satz 1 VBG (**Lesart 3**): Der Ablauf der Jahresfrist einer Dienstverhinderung, die am `beginn` anfing: der Vortag des Jahrestages. -/
def fristablaufJahr (beginn : Datum) : Datum := vortag (plusJahre beginn 1)

/-- § 24 Abs 9 Satz 3 und 4 VBG (**Lesart 3**): Der Tag, an dem das Dienstverhältnis nach einem Jahr Dienstverhinderung endet: mit Ablauf der Jahresfrist, wenn der Dienstgeber spätestens drei Monate vorher nachweislich verständigt hat;
    sonst drei Monate nach der Verständigung (wenn der Vertragsbedienstete bis dahin den Dienst nicht wieder angetreten hat und keine Verlängerung vereinbart wurde; beides ist hier vorausgesetzt). -/
def endeNachJahr (beginn verstaendigung : Datum) : Datum :=
  if le (plusMonate verstaendigung 3) (fristablaufJahr beginn) then fristablaufJahr beginn else plusMonate verstaendigung 3

/-- Hilfssatz: Liegt `a` nicht vor oder auf `b`, so liegt `b` vor oder auf `a`. -/
theorem le_of_le_eq_false (a b : Datum) (h : le a b = false) : le b a = true := by
  simp only [le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_false_iff_not, decide_eq_true_eq, beq_iff_eq, beq_eq_false_iff_ne, ne_eq] at h ⊢
  omega

/-- Befund: Das Dienstverhältnis endet nie vor Ablauf der Jahresfrist. -/
theorem ende_nie_vor_fristablauf (beginn v : Datum) : le (fristablaufJahr beginn) (endeNachJahr beginn v) = true := by
  unfold endeNachJahr
  by_cases h : le (plusMonate v 3) (fristablaufJahr beginn) = true
  · simp only [h, ite_true]
    simp [le]
  · simp only [h]
    exact le_of_le_eq_false _ _ (by simpa using h)

/-- Beispiele (beide Ausgänge): Beginn der Verhinderung am 1. 1. 2026, Ablauf am 31. 12. 2026. Verständigung am 30. 9. 2026 (drei Monate vorher, bis 31. 12. noch rechtzeitig): Ende am 31. 12. 2026. Verständigung erst am 15. 11. 2026: Ende am 15. 2. 2027. -/
theorem endeNachJahr_beispiele :
    fristablaufJahr ⟨2026, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧
    endeNachJahr ⟨2026, 1, 1⟩ ⟨2026, 9, 30⟩ = ⟨2026, 12, 31⟩ ∧
    endeNachJahr ⟨2026, 1, 1⟩ ⟨2026, 11, 15⟩ = ⟨2027, 2, 15⟩ := by
  decide

/-! ## Kündigung durch den Dienstgeber (§ 32) -/

/-- Das Ergebnis der Prüfung einer Dienstgeberkündigung nach § 32. -/
inductive Kuendigung where
  /-- Zulässig: kein Verbot, Form und Grund erfüllt oder noch nicht erforderlich. -/
  | zulaessig
  /-- Nicht zulässig, weil wegen eines verbotenen Grundes (Abs 7) gekündigt wird. -/
  | verbotenerGrund
  /-- Nicht zulässig, weil nach einem Jahr nicht schriftlich oder ohne Angabe des Grundes (Abs 1). -/
  | formmangel
  /-- Nicht zulässig, weil nach einem Jahr kein Grund (Abs 2, 4) vorliegt. -/
  | ohneGrund
  deriving DecidableEq, Repr

/-- § 32 Abs 1 und 7 VBG: Die Prüfung einer Dienstgeberkündigung. `dauerMonate` ist die ununterbrochene Dauer des Dienstverhältnisses in ganzen Monaten, `grundVorhanden` die Wertung, ob ein Kündigungsgrund nach Abs 2 oder 4 vorliegt
    (nicht modelliert, Parameter), `verbotenerGrund` ob die Kündigung wegen Telearbeit, Kinderbetreuungsteilzeit, Pflegeteilzeit, Nebenbeschäftigung, Frühkarenz, Pflegefreistellung oder eines Informationsverlangens erfolgt (Abs 7). -/
def dienstgeberKuendigung (dauerMonate : Nat) (schriftlich grundAngegeben grundVorhanden verbotenerGrund : Bool) : Kuendigung :=
  if verbotenerGrund then .verbotenerGrund
  else if dauerMonate < 12 then .zulaessig
  else if !schriftlich || !grundAngegeben then .formmangel
  else if !grundVorhanden then .ohneGrund
  else .zulaessig

/-- Befund: Vor einem Jahr Dauer kann der Dienstgeber (ohne verbotenen Grund) ohne Form und ohne Grund kündigen. -/
theorem kuendigung_unter_einem_jahr_formfrei (d : Nat) (h : d < 12) (s a g : Bool) :
    dienstgeberKuendigung d s a g false = .zulaessig := by
  unfold dienstgeberKuendigung
  simp [h]

/-- Befund: Ab einem Jahr ist die Kündigung ohne Schriftform oder ohne Angabe des Grundes unzulässig, auch wenn ein Grund vorliegt. -/
theorem kuendigung_ab_einem_jahr_braucht_form (d : Nat) (h : 12 ≤ d) (s a : Bool) (hf : (!s || !a) = true) :
    dienstgeberKuendigung d s a true false = .formmangel := by
  unfold dienstgeberKuendigung
  simp [Nat.not_lt.mpr h, hf]

/-- Befund: Ein verbotener Grund (Abs 7) macht die Kündigung stets unzulässig, gleich welche Dauer und Form. -/
theorem verbotener_grund_geht_vor (d : Nat) (s a g : Bool) :
    dienstgeberKuendigung d s a g true = .verbotenerGrund := by
  simp [dienstgeberKuendigung]

/-- Beispiele (alle Ausgänge): 8 Monate formlos zulässig; 18 Monate mit Form und Grund zulässig, ohne Schriftform, ohne Angabe, ohne Grund jeweils nicht. -/
theorem kuendigung_beispiele :
    dienstgeberKuendigung 8 false false false false = .zulaessig ∧
    dienstgeberKuendigung 18 true true true false = .zulaessig ∧
    dienstgeberKuendigung 18 false true true false = .formmangel ∧
    dienstgeberKuendigung 18 true false true false = .formmangel ∧
    dienstgeberKuendigung 18 true true false false = .ohneGrund := by
  decide

/-- Die Entlohnungsgruppen, für die § 32 Abs 2 Z 4 lit a VBG eine Frist für die Grundausbildung nennt. -/
inductive GrundausbildungGruppe where
  | v1
  | v2
  | v3
  | h1
  | v4
  | h2
  | h3
  deriving DecidableEq, Repr

/-- § 32 Abs 2 Z 4 lit a VBG: Die Grundfrist in Jahren ab Dienstbeginn, nach der der Dienstgeber wegen nicht absolvierter Grundausbildung kündigen darf, je Entlohnungsgruppe (Verlängerungen nach Abs 3 nicht modelliert). -/
def grundausbildungFristJahre : GrundausbildungGruppe → Nat
  | .v1 | .v2 => 4
  | .v3 | .h1 => 2
  | .v4 | .h2 | .h3 => 1

/-- Befund: Wer in der Gruppe v1 oder v2 eingestuft ist, hat doppelt so lang wie in v3 oder h1 und viermal so lang wie in v4, h2 oder h3. -/
theorem grundausbildungFrist_staffelung :
    grundausbildungFristJahre .v1 = 2 * grundausbildungFristJahre .v3 ∧ grundausbildungFristJahre .v3 = 2 * grundausbildungFristJahre .v4 := by
  decide

/-- § 32 Abs 4 und 5 VBG: Ist eine Kündigung wegen Bedarfsmangels (Änderung des Arbeitsumfangs, der Organisation oder der Arbeitsbedingungen) möglich? `weiterbeschaeftigungMoeglich`: Weiterbeschäftigung in einer Verwendung nach der
    Einstufung im Versetzungsbereich der Personalstelle; `alterVollendet50` und `zehnJahreImDienst`: gelten am Ende der Kündigungsfrist; `geschuetzteFunktion`: Abs 5 (zeitlich begrenzte Funktion oder dauernd Bewertungsgruppe 4 der
    Funktionsgruppe v1). -/
def bedarfskuendigungMoeglich (weiterbeschaeftigungMoeglich alterVollendet50 zehnJahreImDienst geschuetzteFunktion : Bool) : Bool :=
  !weiterbeschaeftigungMoeglich && !(alterVollendet50 && zehnJahreImDienst) && !geschuetzteFunktion

/-- Befund: Wer am Ende der Frist das 50. Lebensjahr vollendet hat und zehn Jahre im Dienstverhältnis ist, kann nicht wegen Bedarfsmangels gekündigt werden. -/
theorem bedarfskuendigung_geschuetzt_ab_50_und_10 (w f : Bool) : bedarfskuendigungMoeglich w true true f = false := by
  simp [bedarfskuendigungMoeglich]

/-- Befund: Besteht eine Weiterbeschäftigung, ist die Bedarfskündigung nie möglich. -/
theorem bedarfskuendigung_nie_bei_weiterbeschaeftigung (a z f : Bool) : bedarfskuendigungMoeglich true a z f = false := by
  simp [bedarfskuendigungMoeglich]

/-- § 32 Abs 2 Z 8 VBG: Der Kündigungsgrund der Vollendung des 65. Lebensjahres mit Anspruch auf Ruhegenuss aus einem öffentlichen Dienstverhältnis liegt am `tag` vor, wenn die Person bis zu diesem Tag das 65. Lebensjahr vollendet hat und
    den Anspruch hat oder mit Erfolg geltend machen kann. -/
def kuendigungsgrundAlter65 (geb tag : Datum) (ruhegenussanspruch : Bool) : Bool :=
  vollendetBisAblauf geb tag 65 && ruhegenussanspruch

/-- Beispiele (alle Ausgänge): Geburtstag 10. 6. 1961: vollendet mit Ablauf des 9. 6. 2026; am 9. 6. 2026 ja (mit Anspruch), am 8. 6. 2026 nein; ohne Anspruch nie. -/
theorem kuendigungsgrundAlter65_beispiele :
    kuendigungsgrundAlter65 ⟨1961, 6, 10⟩ ⟨2026, 6, 9⟩ true = true ∧ kuendigungsgrundAlter65 ⟨1961, 6, 10⟩ ⟨2026, 6, 8⟩ true = false ∧
    kuendigungsgrundAlter65 ⟨1961, 6, 10⟩ ⟨2026, 6, 9⟩ false = false := by
  decide

/-! ## Kündigungsfristen (§ 33) -/

/-- Die Frist nach § 33 VBG. -/
inductive Frist where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 33 Satz 1 VBG: Die Kündigungsfrist nach der Dauer des Dienstverhältnisses in ganzen Monaten (weniger als 6 Monate: 1 Woche; 6 Monate: 2 Wochen; 1 Jahr: 1 Monat; 2 Jahre: 2 Monate; 5 Jahre: 3; 10 Jahre: 4; 15 Jahre: 5 Monate). -/
def kuendigungsfrist (dauerMonate : Nat) : Frist :=
  if 180 ≤ dauerMonate then .monate 5
  else if 120 ≤ dauerMonate then .monate 4
  else if 60 ≤ dauerMonate then .monate 3
  else if 24 ≤ dauerMonate then .monate 2
  else if 12 ≤ dauerMonate then .monate 1
  else if 6 ≤ dauerMonate then .wochen 2
  else .wochen 1

/-- Eine grobe Ordnungshilfe für den Vergleich von Fristen (Woche: 7 Tage, Monat: 30 Tage); keine Rechtsregel. -/
def Frist.grobTage : Frist → Nat
  | .wochen n => 7 * n
  | .monate n => 30 * n

/-- Befund: Je länger das Dienstverhältnis dauert, desto länger (nie kürzer) ist die Kündigungsfrist. -/
theorem kuendigungsfrist_mono (a b : Nat) (h : a ≤ b) : (kuendigungsfrist a).grobTage ≤ (kuendigungsfrist b).grobTage := by
  unfold kuendigungsfrist
  repeat' split
  all_goals (simp only [Frist.grobTage]; omega)

/-- Der Monatsletzte des Monats von `d`. -/
def monatsletzterTag (d : Datum) : Datum := ⟨d.jahr, d.monat, tageImMonat d.jahr d.monat⟩

/-- § 33 Satz 2 VBG (**Lesart 2**): Das Ende der Kündigungsfrist bei Zugang der Kündigung am `zugang`: bei Wochen der Sonntag, der auf `zugang + 7 · n Tage` fällt oder darauf folgt; bei Monaten der Monatsletzte des Monats von
    `zugang + n Monate` (Klemmregel). -/
def kuendigungsende (zugang : Datum) (f : Frist) : Datum :=
  match f with
  | .monate n => monatsletzterTag (plusMonate zugang n)
  | .wochen n =>
      let e := plusTage zugang (7 * n)
      plusTage e (6 - wochentag e)

/-- Befund: Bei einer Monatsfrist ist das Ende nie vor dem Tag, der `n` Monate nach dem Zugang liegt, und stets ein Monatsletzter. -/
theorem kuendigungsende_monate_nach_zugang (z : Datum) (n : Nat) :
    le (plusMonate z n) (kuendigungsende z (.monate n)) = true ∧
    (folgetag (kuendigungsende z (.monate n))).tag = 1 := by
  constructor
  · simp [kuendigungsende, monatsletzterTag, le, plusMonate, Nat.min_le_right]
  · unfold kuendigungsende monatsletzterTag folgetag
    simp only [Nat.lt_irrefl, ite_false]
    split <;> rfl

set_option maxRecDepth 100000 in
/-- Beispiele: Kündigung am Mittwoch, 9. 12. 2026 (Dienstverhältnis 3 Monate, Frist 1 Woche) endet am Sonntag, 20. 12. 2026 (der 16. 12. ist ein Mittwoch, der Sonntag danach der 20.); mit 14 Monaten (1 Monat) am Mittwoch, 9. 12. 2026
    endet die Frist am 31. 1. 2027. -/
theorem kuendigungsende_wochen_beispiel :
    wochentag ⟨2026, 12, 9⟩ = 2 ∧ kuendigungsende ⟨2026, 12, 9⟩ (kuendigungsfrist 3) = ⟨2026, 12, 20⟩ ∧
    wochentag (kuendigungsende ⟨2026, 12, 9⟩ (kuendigungsfrist 3)) = 6 := by
  decide

set_option maxRecDepth 100000 in
/-- Beispiele zur Monatsfrist: Zugang 9. 12. 2026 mit 14 Monaten Dauer: Ende 31. 1. 2027; Zugang 31. 12. 2026 mit Frist von zwei Monaten (Klemmregel auf den 28. 2.): Ende 28. 2. 2027. -/
theorem kuendigungsende_monate_beispiel :
    kuendigungsende ⟨2026, 12, 9⟩ (kuendigungsfrist 14) = ⟨2027, 1, 31⟩ ∧ kuendigungsende ⟨2026, 12, 31⟩ (.monate 2) = ⟨2027, 2, 28⟩ := by
  decide

/-- Beispiel (alle Fristen): die Staffel an den Grenzen. -/
theorem kuendigungsfrist_staffel :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧ kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 24 = .monate 2 ∧ kuendigungsfrist 60 = .monate 3 ∧ kuendigungsfrist 120 = .monate 4 ∧ kuendigungsfrist 180 = .monate 5 := by
  decide

end AustrianLawLean.VBG.Beendigung
