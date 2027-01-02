import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Organgeschäfte (§ 28 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 28 (`NOR40234577`).

Zitate:
* **§ 28 BWG:**
  * § 28 Abs 1 Satz 1: „Ein Kreditinstitut darf mit“
  * § 28 Abs 1 Z 1: „seinen Geschäftsleitern,“
  * § 28 Abs 1 Z 2: „seinen Vorstandsmitgliedern, sofern es die Rechtsform einer Genossenschaft hat,“
  * § 28 Abs 1 Z 3: „den Mitgliedern seines Aufsichtsrates oder sonstiger nach Gesetz oder Satzung zuständiger Aufsichtsorgane,“
  * § 28 Abs 1 Z 4: „den gesetzlichen Vertretern und leitenden Angestellten in von ihm beherrschten und herrschenden Unternehmen,“
  * § 28 Abs 1 Z 5: „Ehegatten, Lebensgefährten im Sinne von § 72 Abs. 2 StGB, Kindern, Wahl- und Pflegekindern einer in Z 1 bis 4 genannten Person, hinsichtlich der Z 4 jedoch nur gesetzliche Vertreter, oder“
  * § 28 Abs 1 Z 6: „Dritten, die für Rechnung einer in Z 1 bis 5 genannten Person handeln,“
  * § 28 Abs 1 Schlussteil Satz 1: „Rechtsgeschäfte direkt oder indirekt nur auf Grund eines einstimmigen Beschlusses aller Geschäftsleiter und mit Zustimmung des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans abschließen.“
  * § 28 Abs 1 Schlussteil Satz 2: „Bei Beschlußfassungen über Organgeschäfte hat der Betroffene kein Stimmrecht.“
  * § 28 Abs 1 Schlussteil Satz 3: „Die Beschlüsse haben bei Krediten auch die Verzinsung und die Rückzahlung zu regeln.“
  * § 28 Abs 1 Schlussteil Satz 4: „Bei Arbeitnehmern des Kreditinstitutes, deren Ehegatten und minderjährigen Kindern ist eine Zustimmung des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans nur für Kredite und Vorschüsse erforderlich; Z 6 ist anzuwenden.“
  * § 28 Abs 2 Satz 1: „Nicht unter die Vorschrift des Abs. 1 fallen“
  * § 28 Abs 2 Z 1: „Kredite und Vorschüsse, deren Gesamtausmaß ein Viertel des Jahresbezuges nicht übersteigt;“
  * § 28 Abs 2 Z 2: „andere Rechtsgeschäfte, bei denen das angemessene Entgelt ein Viertel des Jahresbezuges nicht übersteigt oder weniger als 5 000 Euro beträgt;“
  * § 28 Abs 2 Z 3: „Dauerschuldverhältnisse, bei denen das angemessene Entgelt jährlich kapitalisiert ein Viertel des Jahresbezuges nicht übersteigt;“
  * § 28 Abs 2 Z 4: „Bankgeschäfte des täglichen Lebens zu marktüblichen Bedingungen.“
  * § 28 Abs 3: „Ist ein Geschäftsleiter, ein wirtschaftlicher Eigentümer (§ 24 BAO) oder ein Mitglied eines geschäftsführenden Organes des Kreditinstitutes oder einer der in Abs. 1 Z 5 genannten Angehörigen dieser Personen gleichzeitig Geschäftsleiter, wirtschaftlicher Eigentümer oder Mitglied eines geschäftsführenden Organes eines Unternehmens, so dürfen Rechtsgeschäfte mit diesem Unternehmen nur auf Grund der Zustimmung des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorganes des Kreditinstitutes geschlossen werden. Abs. 2 ist anzuwenden.“
  * § 28 Abs 4 Satz 1: „Die Zustimmung nach den Abs. 1 und 3 kann für bestimmte Rechtsgeschäfte oder Arten von Rechtsgeschäften für ein Jahr im voraus erteilt werden.“
  * § 28 Abs 4 Satz 2: „Dem Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan ist über jedes dieser Rechtsgeschäfte sowie jeden dieser Kredite und Vorschüsse mindestens einmal jährlich zu berichten.“
  * § 28 Abs 4 Satz 3: „Die Berichterstattung über Rechtsgeschäfte mit leitenden Angestellten gemäß Abs. 1 Z 4, deren Angehörige gemäß Abs. 1 Z 5 und über Kredite und Vorschüsse an Arbeitnehmer kann auch in aggregierter Form erfolgen; auf Wunsch eines Mitglieds des Aufsichtsorgans ist jedoch über einzelne Rechtsgeschäfte, Kredite und Vorschüsse Auskunft zu erteilen.“
  * § 28 Abs 5 Satz 1: „Werden entgegen Abs. 1, 3 und 4 Organgeschäfte geschlossen, so sind gewährte Kredite und Vorschüsse ohne Rücksicht auf entgegenstehende Vereinbarungen unverzüglich zurückzuzahlen, wenn nicht der einstimmige Beschluß der Geschäftsleiter und die Zustimmung des Aufsichtsrates oder sonst nach Gesetz oder Satzung zuständigen Aufsichtsorganes nachträglich erfolgt.“
  * § 28 Abs 5 Satz 2: „Die Geschäftsleiter und die Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorganes haften persönlich als Gesamtschuldner für die Rückzahlung der Kredite oder Vorschüsse, wenn diese entgegen den Vorschriften der Abs. 1, 3 und 4 mit ihrem Wissen und ohne ihren Widerspruch gewährt werden.“
  * § 28 Abs 5 Satz 3: „Bei einer Schädigung des Kreditinstitutes aus anderen entgegen den Vorschriften der Abs. 1, 3 und 4 mit ihrem Wissen und ohne ihren Widerspruch abgeschlossenen Rechtsgeschäften haften die genannten Personen ebenfalls zur gesamten Hand, wenn nicht der einstimmige Beschluß der Geschäftsleiter und die Zustimmung des Aufsichtsrates oder sonst nach Gesetz oder Satzung zuständigen Aufsichtsorganes nachträglich erfolgt.“
  * § 28 Abs 6 Satz 1: „Kreditinstitute haben Daten über Kredite, die an die folgenden Personen vergeben werden, angemessen zu dokumentieren:“
  * § 28 Abs 6 Z 1: „Geschäftsleiter des Kreditinstituts,“
  * § 28 Abs 6 Z 2: „Mitglieder des Aufsichtsrates oder sonstiger nach Gesetz oder Satzung zuständiger Aufsichtsorgane des Kreditinstituts,“
  * § 28 Abs 6 Z 3: „Ehegatten, Lebensgefährten gemäß § 72 Abs. 2 StGB, Kinder, Wahl- und Pflegekinder oder Elternteile einer der in den Z 1 oder 2 genannten Personen,“
  * § 28 Abs 6 Z 4: „gewerbliche Unternehmen, an denen eine der in den Z 1 bis 3 genannten Personen eine qualifizierte Beteiligung von 10 vH oder mehr des Kapitals oder der Stimmrechte hält oder in dem eine der in den Z 1 bis 3 genannten Personen wesentlichen Einfluss nehmen kann oder in dem eine der in den Z 1 bis 3 genannten Personen der Geschäftsleitung, dem Aufsichtsrat oder dem höheren Management angehört.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. § 28: keine Rechtssätze. Volltextsuche „§ 28 BWG“ (Justiz): 4 Entscheidungen; VwGH: keine; „KWG §17“ (Vorgänger,
Justiz, Rechtssätze): keine.

* **OGH 1 Ob 238/03m** (17. Oktober 2003): Ein Kredit an den Aufsichtsratsvorsitzenden, den der Aufsichtsrat nach § 28 BWG
  genehmigt hatte; die Vorinstanzen hatten die Voraussetzungen als erfüllt festgestellt, die Revision wurde zurückgewiesen.
* **OGH 3 Ob 77/03z** (17. Dezember 2003): Ob Forderungen aus genehmigungspflichtigen Organkrediten iSd § 17 KWG bzw § 28 BWG
  zustehen, war dort nicht zu beurteilen.
* **OGH 6 Ob 135/12i** (27. Februar 2013): Zu einem Zustimmungsvorbehalt in einer Stiftungsurkunde: Wäre § 28 BWG sein Vorbild,
  hätte man den Wortlaut leicht übernehmen können; § 28 BWG betrifft nur Kreditinstitute.
* **OGH 9 ObA 43/15m** (24. Juni 2015): erwähnt »Eigengeschäfte iSd § 28 BWG« im Sachverhalt.

Zur Wirksamkeit eines Organgeschäfts ohne Beschluss nichts gefunden.

## Spannungen

### Arbeitnehmer stehen nicht in der Liste der Personen

**Art:** Wortlaut

**Wortlaut:** § 28 Abs 1 zählt in Z 1 bis 6 die Personen auf, mit denen Geschäfte den Beschluss und die Zustimmung brauchen.
  Arbeitnehmer stehen nicht darin. Satz 4 sagt trotzdem, bei ihnen, ihren Ehegatten und minderjährigen Kindern sei eine Zustimmung
  nur für Kredite und Vorschüsse erforderlich. Ob damit auch für sie der einstimmige Beschluss aller Geschäftsleiter nötig ist,
  sagt der Satz nicht.
**Rechtsprechung:** Keine gefunden.

**Modell:** Bei Arbeitnehmerkrediten ist ohne Zustimmung des Aufsichtsrats `nein`, ohne Geschäftsleiterbeschluss `offen`; andere
  Geschäfte mit Arbeitnehmern sind mit Beschluss zulässig, ohne ihn `offen`.

### Wessen Jahresbezug?

**Art:** Wortlaut

**Wortlaut:** Abs 2 misst an „ein Viertel des Jahresbezuges“, ohne zu sagen, wessen Bezug das ist. Bei Angehörigen oder bei
  Personen ohne Bezug (etwa Kindern) gibt es keinen eigenen.
**Rechtsprechung:** Keine gefunden.

**Modell:** Der maßgebliche Jahresbezug ist Eingabe. Fehlt er, ist das Ergebnis `offen`, soweit es auf ihn ankommt.

### Haftung für die Rückzahlung bei nachträglicher Zustimmung

**Art:** Wortlaut

**Wortlaut:** Abs 5 lässt die Rückzahlungspflicht und die Haftung für Schäden bei nachträglichem Beschluss und Zustimmung
  entfallen. Beim Satz über die Haftung für die Rückzahlung der Kredite und Vorschüsse steht diese Einschränkung nicht.
**Rechtsprechung:** Keine gefunden.

**Modell:** `haftetFuerRueckzahlung` ist nach nachträglichem Beschluss und Zustimmung `offen`.

## Befunde

§ 28 sagt nicht, ob ein Organgeschäft ohne die Beschlüsse unwirksam ist; er ordnet nur bei Krediten und Vorschüssen die sofortige
Rückzahlung an und regelt die Haftung.

**Annahmen:** Beträge in Cent. Dass eine Person unter eine Ziffer fällt, ein Unternehmen beherrscht ist, jemand für fremde Rechnung
handelt oder die Bedingungen marktüblich sind, sind Eingaben. Der Gesamtbetrag der Kredite eines Betroffenen ist Eingabe; bei
Dauerschuldverhältnissen zählt nur die kapitalisierte Jahressumme (Z 3), nicht die 5 000-Euro-Grenze der Z 2. Ein Jahr im Voraus
(Abs 4) endet mit dem Tag gleicher Zahl ein Jahr später.

## Nicht modelliert

* @nicht-modelliert p28/abs1/s1/satz3: Inhalt der Beschlüsse bei Krediten (Verzinsung, Rückzahlung); als Eingabe `konditionenGeregelt`.
* @nicht-modelliert p28/abs4/satz2, p28/abs4/satz3: Berichte an den Aufsichtsrat, mindestens jährlich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 BWG: welche Geschäfte mit Organen, Angehörigen und Arbeitnehmern Beschluss und Zustimmung brauchen, Rückzahlung, Haftung, Dokumentation | `bwg_organ_personen`, `bwg_organ_ausnahmen`, `bwg_organ_zulaessig`, `bwg_organ_unternehmen`, `bwg_organ_folgen`, `bwg_organ_dokumentation`

namespace AustrianLawLean.BWG.Organgeschaefte

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-! ## Personen (Abs 1 Z 1 bis 6) -/

/-- Wer mit dem Institut das Geschäft schließt. -/
inductive Person where
  | geschaeftsleiter
  /-- Vorstandsmitglied, das nicht Geschäftsleiter ist; zählt nur, wenn das Institut eine Genossenschaft ist. Der Vorstand einer
      Aktiengesellschaft führt die Geschäfte und ist `geschaeftsleiter` (§ 2 Z 1). -/
  | vorstandsmitglied
  /-- Mitglied des Aufsichtsrats oder eines anderen Aufsichtsorgans. -/
  | aufsichtsratsmitglied
  /-- Gesetzlicher Vertreter in einem vom Institut beherrschten oder es beherrschenden Unternehmen. -/
  | vertreterVerbunden
  /-- Leitender Angestellter in einem solchen Unternehmen. -/
  | leitenderAngestellterVerbunden
  /-- Ehegatte, Lebensgefährte, Kind, Wahl- oder Pflegekind einer Person der Z 1 bis 3. -/
  | angehoerigerOrgan
  /-- Derselbe Angehörige eines gesetzlichen Vertreters eines verbundenen Unternehmens. -/
  | angehoerigerVertreter
  /-- Angehöriger eines leitenden Angestellten eines verbundenen Unternehmens. -/
  | angehoerigerLeitender
  /-- Handelt für Rechnung einer Person der Z 1 bis 5. -/
  | strohmann
  /-- Arbeitnehmer des Instituts. -/
  | arbeitnehmer
  /-- Ehegatte oder minderjähriges Kind eines Arbeitnehmers. -/
  | angehoerigerArbeitnehmer
  /-- Handelt für Rechnung eines Arbeitnehmers oder seiner Ehegatten oder minderjährigen Kinder. -/
  | strohmannArbeitnehmer
  /-- Niemand davon, etwa ein Elternteil oder ein Geschwister. -/
  | sonst
  deriving DecidableEq, Repr

/-- Die Gruppe, in die eine Person fällt. -/
inductive Gruppe where
  | organ | arbeitnehmer | keine
  deriving DecidableEq, Repr

/-- § 28 Abs 1: In welche Gruppe fällt die Person?
    * @key p28/abs1/satz1
    * @key p28/abs1/z1
    * @key p28/abs1/z2
    * @key p28/abs1/z3
    * @key p28/abs1/z4
    * @key p28/abs1/z5
    * @key p28/abs1/z6 -/
def gruppe (genossenschaft : Bool) : Person → Gruppe
  | .geschaeftsleiter => .organ
  | .vorstandsmitglied => if genossenschaft then .organ else .keine
  | .aufsichtsratsmitglied => .organ
  | .vertreterVerbunden => .organ
  | .leitenderAngestellterVerbunden => .organ
  | .angehoerigerOrgan => .organ
  | .angehoerigerVertreter => .organ
  | .angehoerigerLeitender => .keine
  | .strohmann => .organ
  | .arbeitnehmer => .arbeitnehmer
  | .angehoerigerArbeitnehmer => .arbeitnehmer
  | .strohmannArbeitnehmer => .arbeitnehmer
  | .sonst => .keine

/-! ## Geschäft und Ausnahmen (Abs 2) -/

/-- Das Geschäft und seine Höhe in Cent. -/
inductive Geschaeft where
  /-- Kredit oder Vorschuss; `gesamt`: Gesamtausmaß. -/
  | kredit (gesamt : Nat)
  /-- Anderes Rechtsgeschäft mit angemessenem Entgelt. -/
  | anderes (entgelt : Nat)
  /-- Dauerschuldverhältnis; `jahresentgelt`: angemessenes Entgelt jährlich kapitalisiert. -/
  | dauerschuld (jahresentgelt : Nat)
  /-- Bankgeschäft des täglichen Lebens; `marktueblich`: zu marktüblichen Bedingungen. -/
  | taeglich (marktueblich : Bool)
  deriving DecidableEq, Repr

/-- Ist das Geschäft ein Kredit oder Vorschuss? -/
def istKredit : Geschaeft → Bool
  | .kredit _ => true
  | .anderes _ => false
  | .dauerschuld _ => false
  | .taeglich _ => false

/-- § 28 Abs 2: Ist das Geschäft ausgenommen? `jahresbezug`: der maßgebliche Jahresbezug (`none`: unbekannt). `ja` und `nein`
    sind die Antwort der jeweiligen Ziffer; ohne Bezug `offen`, soweit es auf ihn ankommt. Ein Alltagsgeschäft zu anderen als
    marktüblichen Bedingungen ist `offen`, weil sein Betrag hier fehlt.
    * @key p28/abs2/satz1
    * @key p28/abs2/z1
    * @key p28/abs2/z2
    * @key p28/abs2/z3
    * @key p28/abs2/z4 -/
def ausgenommen (jahresbezug : Option Nat) : Geschaeft → Wertung
  | .kredit gesamt => (match jahresbezug with
    | some j => Wertung.ofBool (decide (4 * gesamt ≤ j))
    | none => .offen)
  | .anderes entgelt => if entgelt < 500000 then .ja else (match jahresbezug with
    | some j => Wertung.ofBool (decide (4 * entgelt ≤ j))
    | none => .offen)
  | .dauerschuld jahresentgelt => (match jahresbezug with
    | some j => Wertung.ofBool (decide (4 * jahresentgelt ≤ j))
    | none => .offen)
  | .taeglich marktueblich => if marktueblich then .ja else .offen

/-! ## Beschluss und Zustimmung (Abs 1) -/

/-- Was vorliegt. -/
structure Beschluss where
  /-- Einstimmiger Beschluss aller (nicht betroffenen) Geschäftsleiter. -/
  geschaeftsleiterEinstimmig : Bool
  /-- Zustimmung des Aufsichtsrats oder sonst zuständigen Aufsichtsorgans. -/
  aufsichtsrat : Bool
  /-- Der Betroffene hat mitgestimmt. -/
  betroffenerStimmte : Bool
  /-- Bei Krediten: Verzinsung und Rückzahlung sind geregelt. -/
  konditionenGeregelt : Bool

/-- Genügt der Beschluss, wenn er nötig ist? Bei Organpersonen braucht es alle vier; der Beschluss mit Stimme des Betroffenen
    ist `offen`. Bei Arbeitnehmern siehe die Spannung. -/
def beschlussGenuegt (g : Gruppe) (geschaeft : Geschaeft) (b : Beschluss) : Wertung :=
  let konditionen : Bool := !istKredit geschaeft || b.konditionenGeregelt
  match g with
  | .organ =>
    if !(b.geschaeftsleiterEinstimmig && b.aufsichtsrat && konditionen) then .nein
    else if b.betroffenerStimmte then .offen else .ja
  | .arbeitnehmer =>
    if istKredit geschaeft && !(b.aufsichtsrat && konditionen) then .nein
    else if !b.geschaeftsleiterEinstimmig || b.betroffenerStimmte then .offen else .ja
  | .keine => .ja

/-- § 28 Abs 1 und 2: Erfüllt das Geschäft die Anforderungen des § 28? Für Personen, die nicht erfasst sind, `offen` (andere
    Regeln sind nicht geprüft); bei ausgenommenen Geschäften `ja`.
    * @key p28/abs1/s1/satz1
    * @key p28/abs1/s1/satz2
    * @key p28/abs1/s1/satz4 -/
def genuegtParagraph28 (investment : Bool) (u : Umfang) (genossenschaft : Bool) (p : Person) (geschaeft : Geschaeft)
    (jahresbezug : Option Nat) (b : Beschluss) : Wertung :=
  if gilt investment u .organgeschaeft != .ja then .offen
  else if gruppe genossenschaft p == .keine then .offen
  else (ausgenommen jahresbezug geschaeft).oder (beschlussGenuegt (gruppe genossenschaft p) geschaeft b)

/-! ## Unternehmen mit gemeinsamen Personen (Abs 3) -/

/-- § 28 Abs 3: Braucht das Geschäft mit dem Unternehmen die Zustimmung des Aufsichtsrats? `verflochten`: ein Geschäftsleiter,
    wirtschaftlicher Eigentümer, Mitglied eines geschäftsführenden Organs oder deren Angehöriger ist dort Geschäftsleiter,
    wirtschaftlicher Eigentümer oder Mitglied eines geschäftsführenden Organs. * @key p28/abs3 -/
def unternehmenZustimmungNoetig (investment : Bool) (u : Umfang) (verflochten : Bool) (geschaeft : Geschaeft)
    (jahresbezug : Option Nat) : Wertung :=
  unter investment u .organgeschaeft (if verflochten then (ausgenommen jahresbezug geschaeft).nicht else .nein)

/-! ## Vorausgenehmigung (Abs 4) -/

/-- § 28 Abs 4 Satz 1: Deckt eine im Voraus erteilte Zustimmung den Abschluss? Für bestimmte Geschäfte oder Arten, höchstens
    ein Jahr. * @key p28/abs4/satz1 -/
def vorauszustimmungDeckt (erteilt abschluss : Datum) (geschaeftBestimmt : Bool) : Bool :=
  geschaeftBestimmt && Datum.le erteilt abschluss && Datum.le abschluss (Datum.plusMonate erteilt 12)

/-! ## Folgen bei Verstoß (Abs 5) -/

/-- § 28 Abs 5 Satz 1: Sind Kredite und Vorschüsse sofort zurückzuzahlen? `nachtraeglich`: einstimmiger Beschluss und
    Zustimmung sind nachträglich erfolgt. * @key p28/abs5/satz1 -/
def sofortZurueckzuzahlen (geschaeft : Geschaeft) (entgegen nachtraeglich : Bool) : Bool :=
  istKredit geschaeft && entgegen && !nachtraeglich

/-- § 28 Abs 5 Satz 2: Haftet ein Geschäftsleiter oder Aufsichtsratsmitglied persönlich für die Rückzahlung? Nur bei Wissen
    und ohne Widerspruch; nach nachträglicher Zustimmung `offen` (Spannung). * @key p28/abs5/satz2 -/
def haftetFuerRueckzahlung (geschaeft : Geschaeft) (entgegen wissen widersprochen nachtraeglich : Bool) : Wertung :=
  if !(istKredit geschaeft && entgegen && wissen && !widersprochen) then .nein
  else if nachtraeglich then .offen else .ja

/-- § 28 Abs 5 Satz 3: Haftung für die Schädigung aus anderen Geschäften. * @key p28/abs5/satz3 -/
def haftetFuerSchaden (geschaeft : Geschaeft) (entgegen geschaedigt wissen widersprochen nachtraeglich : Bool) : Bool :=
  !istKredit geschaeft && entgegen && geschaedigt && wissen && !widersprochen && !nachtraeglich

/-! ## Dokumentation (Abs 6) -/

/-- Wessen Kredit. -/
inductive Kreditnehmer where
  | geschaeftsleiter
  | aufsichtsratsmitglied
  /-- Ehegatte, Lebensgefährte, Kind, Wahl- oder Pflegekind oder Elternteil eines Geschäftsleiters oder Aufsichtsratsmitglieds. -/
  | angehoeriger
  /-- Gewerbliches Unternehmen; `beteiligungZehn`: qualifizierte Beteiligung von mindestens 10 vH, `einfluss`: wesentlicher
      Einfluss, `organ`: Sitz in Geschäftsleitung, Aufsichtsrat oder höherem Management (jeweils einer der Personen). -/
  | unternehmen (beteiligungZehn einfluss organ : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 28 Abs 6: Sind die Daten des Kredits zu dokumentieren?
    * @key p28/abs6/satz1
    * @key p28/abs6/z1
    * @key p28/abs6/z2
    * @key p28/abs6/z3
    * @key p28/abs6/z4 -/
def dokumentationspflicht (investment : Bool) (u : Umfang) : Kreditnehmer → Wertung
  | .geschaeftsleiter => unter investment u .organgeschaeft .ja
  | .aufsichtsratsmitglied => unter investment u .organgeschaeft .ja
  | .angehoeriger => unter investment u .organgeschaeft .ja
  | .unternehmen beteiligung einfluss organ => unter investment u .organgeschaeft (Wertung.ofBool (beteiligung || einfluss || organ))
  | .andere => unter investment u .organgeschaeft .nein

/-! ## Beispiele -/

private def alles : Beschluss := ⟨true, true, false, true⟩
private def jb : Option Nat := some 10000000

/-- **Personenkreis:** Bei leitenden Angestellten verbundener Unternehmen zählen die Angehörigen nicht; ein Vorstand zählt nur
    bei der Genossenschaft. -/
theorem bwg_organ_personen :
    gruppe false .geschaeftsleiter = .organ ∧ gruppe false .angehoerigerLeitender = .keine ∧
    gruppe false .angehoerigerVertreter = .organ ∧ gruppe false .leitenderAngestellterVerbunden = .organ ∧
    gruppe false .vorstandsmitglied = .keine ∧ gruppe true .vorstandsmitglied = .organ ∧
    gruppe false .strohmann = .organ ∧ gruppe false .arbeitnehmer = .arbeitnehmer ∧ gruppe false .sonst = .keine := by
  decide

/-- **Grenzen:** Ein Kredit von genau einem Viertel des Jahresbezugs (100 000 Euro, also 25 000 Euro) ist ausgenommen, ein Cent
    mehr nicht; 4 999,99 Euro sind ein kleines Geschäft, 5 000 Euro nur bei höchstens einem Viertel. -/
theorem bwg_organ_ausnahmen :
    ausgenommen jb (.kredit 2500000) = .ja ∧ ausgenommen jb (.kredit 2500001) = .nein ∧
    ausgenommen none (.kredit 1) = .offen ∧
    ausgenommen none (.anderes 499999) = .ja ∧ ausgenommen none (.anderes 500000) = .offen ∧
    ausgenommen jb (.anderes 2500000) = .ja ∧ ausgenommen jb (.anderes 2500001) = .nein ∧
    ausgenommen jb (.dauerschuld 2500000) = .ja ∧ ausgenommen jb (.dauerschuld 2500001) = .nein ∧
    ausgenommen none (.dauerschuld 1) = .offen ∧
    ausgenommen none (.taeglich true) = .ja ∧ ausgenommen jb (.taeglich false) = .offen := by
  decide

/-- **Organkredit:** Nur mit einstimmigem Beschluss, Zustimmung und geregelten Konditionen; ohne eines davon nein. Für
    Arbeitnehmer braucht ein Kredit die Zustimmung, ein anderes Geschäft nicht. -/
theorem bwg_organ_zulaessig :
    genuegtParagraph28 false .keine false .geschaeftsleiter (.kredit 5000000) jb alles = .ja ∧
    genuegtParagraph28 false .keine false .geschaeftsleiter (.kredit 5000000) jb { alles with aufsichtsrat := false } = .nein ∧
    genuegtParagraph28 false .keine false .geschaeftsleiter (.kredit 5000000) jb { alles with geschaeftsleiterEinstimmig := false } = .nein ∧
    genuegtParagraph28 false .keine false .geschaeftsleiter (.kredit 5000000) jb { alles with konditionenGeregelt := false } = .nein ∧
    genuegtParagraph28 false .keine false .geschaeftsleiter (.anderes 5000000) jb { alles with konditionenGeregelt := false } = .ja ∧
    genuegtParagraph28 false .keine false .angehoerigerOrgan (.kredit 5000000) jb { alles with betroffenerStimmte := true } = .offen ∧
    genuegtParagraph28 false .keine false .geschaeftsleiter (.kredit 2000000) jb ⟨false, false, false, false⟩ = .ja ∧
    genuegtParagraph28 false .keine false .arbeitnehmer (.kredit 5000000) jb { alles with aufsichtsrat := false } = .nein ∧
    genuegtParagraph28 false .keine false .arbeitnehmer (.anderes 5000000) jb { alles with aufsichtsrat := false } = .ja ∧
    genuegtParagraph28 false .keine false .arbeitnehmer (.kredit 5000000) jb { alles with geschaeftsleiterEinstimmig := false } = .offen ∧
    genuegtParagraph28 false .keine false .sonst (.kredit 5000000) jb alles = .offen ∧
    genuegtParagraph28 false .ganz false .geschaeftsleiter (.kredit 5000000) jb alles = .offen ∧
    genuegtParagraph28 false .keine true .vorstandsmitglied (.kredit 5000000) jb alles = .ja ∧
    genuegtParagraph28 false .keine true .vorstandsmitglied (.kredit 5000000) jb { alles with aufsichtsrat := false } = .nein ∧
    beschlussGenuegt .keine (.kredit 1) ⟨false, false, false, false⟩ = .ja := by
  decide

/-- **Unternehmen:** Nur bei Verflechtung und nicht ausgenommenem Geschäft braucht es die Zustimmung; eine Vorauszustimmung
    wirkt ein Jahr (vom 1. März 2027 bis 1. März 2028, nicht am 2. März). -/
theorem bwg_organ_unternehmen :
    unternehmenZustimmungNoetig false .keine true (.anderes 5000000) jb = .ja ∧
    unternehmenZustimmungNoetig false .keine true (.anderes 400000) jb = .nein ∧
    unternehmenZustimmungNoetig false .keine false (.anderes 5000000) jb = .nein ∧
    unternehmenZustimmungNoetig false .keine true (.kredit 5000000) none = .offen ∧
    vorauszustimmungDeckt ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ true = true ∧ vorauszustimmungDeckt ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ true = false ∧
    vorauszustimmungDeckt ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ true = false ∧ vorauszustimmungDeckt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ false = false ∧
    vorauszustimmungDeckt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ true = true := by
  decide +kernel

/-- **Folgen:** Kredit ohne Zustimmung: sofort zurück, außer bei nachträglicher Zustimmung; die Haftung braucht Wissen und
    fehlenden Widerspruch. -/
theorem bwg_organ_folgen :
    sofortZurueckzuzahlen (.kredit 1) true false = true ∧ sofortZurueckzuzahlen (.kredit 1) true true = false ∧
    sofortZurueckzuzahlen (.anderes 1) true false = false ∧ sofortZurueckzuzahlen (.kredit 1) false false = false ∧
    haftetFuerRueckzahlung (.kredit 1) true true false false = .ja ∧
    haftetFuerRueckzahlung (.kredit 1) true false false false = .nein ∧
    haftetFuerRueckzahlung (.kredit 1) true true true false = .nein ∧
    haftetFuerRueckzahlung (.kredit 1) true true false true = .offen ∧
    haftetFuerSchaden (.anderes 1) true true true false false = true ∧ haftetFuerSchaden (.anderes 1) true true true false true = false ∧
    haftetFuerSchaden (.anderes 1) true false true false false = false ∧ haftetFuerSchaden (.anderes 1) true true false false false = false ∧
    haftetFuerSchaden (.kredit 1) true true true false false = false ∧
    sofortZurueckzuzahlen (.dauerschuld 1) true false = false ∧ sofortZurueckzuzahlen (.taeglich false) true false = false := by
  decide

/-- **Dokumentation:** Auch Elternteile zählen; Unternehmen nur mit Beteiligung, Einfluss oder Organstellung. -/
theorem bwg_organ_dokumentation :
    dokumentationspflicht false .keine .angehoeriger = .ja ∧ dokumentationspflicht false .keine .andere = .nein ∧
    dokumentationspflicht false .keine (.unternehmen false false false) = .nein ∧
    dokumentationspflicht false .keine (.unternehmen true false false) = .ja ∧
    dokumentationspflicht false .keine (.unternehmen false false true) = .ja ∧
    dokumentationspflicht false .ganz .geschaeftsleiter = .nein ∧
    dokumentationspflicht false .keine .geschaeftsleiter = .ja ∧ dokumentationspflicht false .keine .aufsichtsratsmitglied = .ja ∧
    dokumentationspflicht false .ganz .aufsichtsratsmitglied = .nein := by
  decide

end AustrianLawLean.BWG.Organgeschaefte
