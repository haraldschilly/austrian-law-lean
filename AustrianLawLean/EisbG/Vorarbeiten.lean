import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EisbG.Genehmigung

/-!
# Vorarbeiten auf fremdem Grund, Einlösung, ausländische Rechtsakte und Bewertungsstelle (§§ 40a bis 41b EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027, CC BY 4.0. § 40a (`NOR40263675`), § 40b (`NOR40078997`), § 41 (`NOR40263676`), § 41b (`NOR40176509`).

* **Vorarbeiten** für einen Bauentwurf darf der Bauherr auf fremden Liegenschaften vornehmen; er muss den verursachten Schaden ersetzen und Eigentümer oder Nutzungsberechtigte mindestens vier Wochen vorher nachweislich verständigen. Wird ihm der Zutritt verwehrt, entscheidet die Behörde.
* **Einlösung:** Der Bund kann eine Haupt- oder Nebenbahn einlösen, wenn es aus öffentlichen Verkehrsinteressen erforderlich ist und keine andere Vereinbarung besteht.
* **Ausländische Rechtsakte** aus EU, EWR und der Schweiz mit gleichem Inhalt gelten wie inländische, außer den drei genannten Arten; andere kann die Behörde auf Antrag anerkennen.

Zitate:
* **§ 40a Abs 1 EisbG:** „Zur Durchführung von Vorarbeiten zur Ausarbeitung eines Bauentwurfes für neue oder für die Veränderung bestehender Eisenbahnen oder Eisenbahnanlagen erhält der Bauherr das Recht, auf fremden Liegenschaften die zur Vorbereitung des Bauvorhabens erforderlichen Arbeiten unter möglichster Schonung fremder Rechte und Interessen vorzunehmen oder von einem Beauftragten vornehmen zu lassen. Er hat den hiedurch verursachten Schaden zu ersetzen.“
* **§ 40a Abs 2 EisbG:** „Der Bauherr hat die Eigentümer oder die Nutzungsberechtigten der betroffenen Liegenschaften mindestens vier Wochen vorher vom beabsichtigten Beginn der Vorarbeiten nachweislich zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N`. Treffer: § 40 VwGH 1; § 40a VwGH 9; § 40b keine; § 41 VwGH 21, VfGH 1; § 41b keine; Justiz überall 0.
* **VwGH Ra 2017/03/0069** (9 Rechtssätze zu § 40a): Das Recht zu den Vorarbeiten besteht von Gesetzes wegen, eine Bewilligung ist nicht nötig; gegen den Widerstand des Eigentümers darf der Bauherr erst nach der
  Entscheidung nach Abs 3 arbeiten; die Arbeiten müssen nach dem Stand der Technik zur Vorbereitung erforderlich und verhältnismäßig sein; der Widersprechende ist im Verfahren Partei; eine bloße Hausverwaltung
  kann die Rechte der Wohnungseigentümer nicht geltend machen. In `vorarbeitenRecht` steht die Erforderlichkeit, in `betretenHeute` der Duldungsfall.
* **Nicht übernommen:** § 40 VwGH 2000/03/0149 (alte Fassung zu Dampftriebfahrzeugen, heute § 43a); die 21 VwGH-Treffer und der VfGH-Treffer (B2528/94) zu § 41 betreffen den früheren § 41 (Beseitigung, heute §§ 44, 45) oder Baumschutzrecht und
  sind für die heutigen ausländischen Rechtsakte ohne Bezug.

## Spannungen

* **Ausgenommene Arten in § 41:** Satz 1 nimmt die Sicherheitsbescheinigung, das Inverkehrbringen und die Typengenehmigung „davon“ aus, also von der Gleichhaltung. Satz 2 lässt „darüber hinaus“ ausländische Rechtsakte durch Bescheid anerkennen und
  wiederholt die Ausnahme nicht. Ob für die drei Arten eine Anerkennung möglich ist, sagt § 41 nicht klar; ohne Bescheid gibt das Modell offen.

## Annahmen

* „Mindestens vier Wochen vorher“ sind hier 28 Tage zwischen dem Tag der Verständigung und dem Tag des Beginns (Tag der Verständigung = Tag, an dem sie zugeht). Ein freier Tag verlängert die Zeit nicht.
* § 41 Satz 2: Ein erteilter Anerkennungsbescheid wirkt, auch wenn er zu Unrecht ergangen ist; ob er erteilt werden durfte, ist eine andere Frage.
* Die Verständigung und der Schadenersatz sind Pflichten des Bauherrn. Ob ihr Fehlen das Betretungsrecht selbst beseitigt, sagt § 40a nicht; `betretenHeute` gibt dann offen.
* § 41 gilt in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14). Vor dem 1. November 2025 war zusätzlich die Sicherheitsbescheinigung Teil B ausgenommen (§ 243a Abs 3).

## Nicht modelliert

* Die Enteignung für die Bahn, die Entschädigung nach dem Eisenbahn-Enteignungsentschädigungsgesetz und die Höhe des Schadenersatzes nach § 40a Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40a bis 41b EisbG: Vorarbeiten auf fremdem Grund, Einlösung durch den Bund, ausländische Rechtsakte, Bewertungsstelle | `eisbg_verstaendigung_vier_wochen`, `eisbg_auslaendisch_ausgenommene_arten`

namespace AustrianLawLean.EisbG.Vorarbeiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open EisbG.Genehmigung (Bahnart)

/-! ## Vorarbeiten (§ 40a) -/

/-- § 40a Abs 1 Satz 1: Hat der Bauherr das Recht, auf einer fremden Liegenschaft zu arbeiten? `bauentwurf`: Die Arbeiten dienen der Ausarbeitung eines Bauentwurfes für neue oder für die Veränderung bestehender Eisenbahnen oder Anlagen; `erforderlich`: Sie sind zur Vorbereitung des Bauvorhabens erforderlich. „Unter möglichster Schonung“ beschränkt die Ausübung, nicht das Recht.
    * @key 10011302/p40a/abs1/satz1 -/
def vorarbeitenRecht (bauentwurf erforderlich : Wertung) : Wertung := und bauentwurf erforderlich

example : vorarbeitenRecht .ja .ja = .ja ∧ vorarbeitenRecht .nein .ja = .nein ∧ vorarbeitenRecht .ja .nein = .nein ∧ vorarbeitenRecht .ja .offen = .offen := by decide

/-- § 40a Abs 1 Satz 2: Ersatzpflicht. Der Bauherr hat den durch die Arbeiten verursachten Schaden zu ersetzen; ein Verschulden verlangt der Satz nicht. `nein` heißt: Aus § 40a folgt ohne verursachten Schaden nichts.
    * @key 10011302/p40a/abs1/satz2 -/
def schadenErsatzpflicht (schadenEingetreten durchDieVorarbeitenVerursacht : Bool) : Bool := schadenEingetreten && durchDieVorarbeitenVerursacht

/-- § 40a Abs 2: Wurde mindestens vier Wochen (28 Tage) vor dem beabsichtigten Beginn nachweislich verständigt?
    * @key 10011302/p40a/abs2 -/
def verstaendigtRechtzeitig (verstaendigt beginn : Datum) (nachweislich : Bool) : Bool :=
  nachweislich && decide (verstaendigt.toTag + 28 ≤ beginn.toTag)

/-- **Vier Wochen Vorlauf:** 28 Tage vorher genügt, 27 nicht, und ohne Nachweis genügt nichts. -/
theorem eisbg_verstaendigung_vier_wochen :
    verstaendigtRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ true = true ∧ verstaendigtRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 29⟩ true = false ∧
    verstaendigtRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 29⟩ false = false := by decide +kernel

/-- Was ein Eigentümer oder Nutzungsberechtigter beim Betreten erwarten kann. -/
inductive Betreten where
  /-- Die Arbeiten sind vom Recht nach Abs 1 gedeckt und rechtzeitig angekündigt. Gegen den Widerstand des Eigentümers darf der Bauherr erst nach der Entscheidung nach Abs 3 arbeiten (VwGH Ra 2017/03/0069). -/
  | zuDulden
  /-- § 40a gibt dafür kein Recht (keine Vorarbeiten für einen Bauentwurf oder nicht erforderlich). -/
  | keinRechtNachParagraf40a
  /-- Offen, etwa weil die Verständigung fehlt oder verspätet ist: § 40a sagt nicht, was dann mit dem Recht ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 40a Abs 1 und 2 zusammen. Ein Streit wird nach Abs 3 von der Behörde entschieden. -/
def betretenHeute (bauentwurf erforderlich : Wertung) (rechtzeitigVerstaendigt : Bool) : Betreten :=
  match vorarbeitenRecht bauentwurf erforderlich with
  | .nein => .keinRechtNachParagraf40a
  | .offen => .offen
  | .ja => if rechtzeitigVerstaendigt then .zuDulden else .offen

example : betretenHeute .ja .ja true = .zuDulden ∧ betretenHeute .ja .ja false = .offen ∧ betretenHeute .nein .ja true = .keinRechtNachParagraf40a ∧
    betretenHeute .offen .ja true = .offen := by decide

/-- § 40a Abs 3: Wird dem Bauherrn oder Beauftragten das Betreten von Liegenschaften (auch Gebäuden und eingefriedeten Grundstücken) oder die Beseitigung von Hindernissen verwehrt, entscheidet auf Antrag eines Beteiligten die Behörde über die Zulässigkeit. `false`: Ohne Verwehrung oder ohne Antrag nach Abs 3 nicht.
    * @key 10011302/p40a/abs3 -/
def behoerdeEntscheidetUeberZulaessigkeit (verwehrt antragEinesBeteiligten : Bool) : Bool := verwehrt && antragEinesBeteiligten

example : behoerdeEntscheidetUeberZulaessigkeit true true = true ∧ behoerdeEntscheidetUeberZulaessigkeit true false = false ∧
    behoerdeEntscheidetUeberZulaessigkeit false true = false ∧ schadenErsatzpflicht true true = true ∧ schadenErsatzpflicht true false = false ∧ schadenErsatzpflicht false true = false := by decide

/-! ## Einlösungsrecht des Bundes (§ 40b) -/

/-- Ergebnis zum Einlösungsrecht. -/
inductive Einloesung where
  /-- Der Bund kann (Ermessen) einlösen, im Einvernehmen der zuständigen Bundesminister. -/
  | bundKann
  /-- § 40b gibt das Recht hier nicht (andere Bahnart, Vereinbarung oder nicht erforderlich). -/
  | nichtNachParagraf40b
  /-- Die Erforderlichkeit ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 40b: Der Bund kann eine Haupt- oder Nebenbahn einlösen, soweit keine andere Vereinbarung getroffen ist, wenn öffentliche Verkehrsinteressen es erfordern.
    * @key 10011302/p40b/t1 -/
def einloesung (art : Bahnart) (andereVereinbarung : Bool) (erforderlich : Wertung) : Einloesung :=
  if andereVereinbarung || !(art = .hauptbahn || art = .vernetzteNebenbahn || art = .nichtVernetzteNebenbahn) then .nichtNachParagraf40b
  else match erforderlich with
    | .ja => .bundKann
    | .nein => .nichtNachParagraf40b
    | .offen => .offen

example : einloesung .hauptbahn false .ja = .bundKann ∧ einloesung .vernetzteNebenbahn false .ja = .bundKann ∧ einloesung .nichtVernetzteNebenbahn false .ja = .bundKann ∧
    einloesung .strassenbahn false .ja = .nichtNachParagraf40b ∧ einloesung .hauptbahn true .ja = .nichtNachParagraf40b ∧ einloesung .hauptbahn false .nein = .nichtNachParagraf40b ∧
    einloesung .hauptbahn false .offen = .offen := by decide

/-! ## Ausländische Rechtsakte (§ 41) -/

/-- Woher der Rechtsakt kommt. -/
inductive Herkunft where
  /-- EU-Mitgliedstaat, EWR-Vertragspartei oder Schweiz. -/
  | euEwrSchweiz
  /-- Ein anderer Staat. -/
  | drittstaat
  deriving DecidableEq, Repr

/-- Welche Art Rechtsakt es ist. -/
inductive Aktart where
  /-- Entspricht einer einheitlichen Sicherheitsbescheinigung. -/
  | sicherheitsbescheinigung
  /-- Entspricht einer Genehmigung für das Inverkehrbringen von Schienenfahrzeugen. -/
  | inverkehrbringen
  /-- Entspricht einer Fahrzeugtypengenehmigung. -/
  | fahrzeugtypengenehmigung
  /-- Andere Genehmigung, Bewilligung oder Rechtsakt für die Ausübung der Zugangsrechte. -/
  | andere
  deriving DecidableEq, Repr

/-- Die drei Arten, die § 41 Satz 1 von der Gleichhaltung ausnimmt. -/
def ausgenommeneArt : Aktart → Bool
  | .sicherheitsbescheinigung => true
  | .inverkehrbringen => true
  | .fahrzeugtypengenehmigung => true
  | .andere => false

/-- Wie ein ausländischer Rechtsakt wirkt. -/
inductive Auslandsakt where
  /-- Gleichgehalten kraft Gesetzes (Satz 1): ersetzt den inländischen (Satz 3). -/
  | gleichgehalten
  /-- Durch Bescheid anerkannt (Satz 2): ersetzt den inländischen (Satz 3). -/
  | anerkannt
  /-- Anerkennung durch Bescheid auf Antrag möglich (Satz 2), aber noch nicht erteilt. -/
  | anerkennungMoeglich
  /-- Nach § 41 weder gleichgehalten noch anzuerkennen: Der gleichwertige Sicherheitsstandard ist nicht belegt. -/
  | nichtNachParagraf41
  /-- Nicht entschieden: Inhalt oder Sicherheitsstandard, eine staatsvertragliche Regelung oder die Anerkennung einer ausgenommenen Art (Spannung). -/
  | offen
  deriving DecidableEq, Repr

/-- § 41: Wie wirkt ein ausländischer Rechtsakt? `inhaltlichEntsprechend`: entspricht dem nach dem EisbG erforderlichen; `staatsvertrag`: Für die Anerkennung gibt es eine staatsvertragliche Regelung; `standardBelegt`: Der Antragsteller belegt einen gleichwertigen Sicherheitsstandard; `bescheid`: Die Behörde hat anerkannt.
    * @key 10011302/p41/t1/satz1
    * @key 10011302/p41/t1/satz2
    * @key 10011302/p41/t1/satz3 -/
def auslandsakt (h : Herkunft) (a : Aktart) (inhaltlichEntsprechend standardBelegt : Wertung) (staatsvertrag bescheid : Bool) : Auslandsakt :=
  let gleich : Wertung := if h = .euEwrSchweiz ∧ ausgenommeneArt a = false then inhaltlichEntsprechend else .nein
  if gleich = .ja then .gleichgehalten
  else if bescheid then .anerkannt
  else if gleich = .offen ∨ staatsvertrag = true ∨ ausgenommeneArt a = true then .offen
  else match standardBelegt with
    | .ja => .anerkennungMoeglich
    | .nein => .nichtNachParagraf41
    | .offen => .offen

/-- **Drei Arten nie von Gesetzes wegen gleichgehalten:** Sicherheitsbescheinigung, Inverkehrbringen und Typengenehmigung gelten auch aus der EU nicht ohne Weiteres. -/
theorem eisbg_auslaendisch_ausgenommene_arten (h : Herkunft) (w s : Wertung) (v b : Bool) :
    auslandsakt h .sicherheitsbescheinigung w s v b ≠ .gleichgehalten ∧ auslandsakt h .inverkehrbringen w s v b ≠ .gleichgehalten ∧
    auslandsakt h .fahrzeugtypengenehmigung w s v b ≠ .gleichgehalten := by
  cases h <;> cases w <;> cases s <;> cases v <;> cases b <;> decide

example : auslandsakt .euEwrSchweiz .andere .ja .offen false false = .gleichgehalten ∧ auslandsakt .drittstaat .andere .ja .ja false true = .anerkannt ∧
    auslandsakt .drittstaat .andere .ja .ja false false = .anerkennungMoeglich ∧ auslandsakt .drittstaat .andere .ja .nein false false = .nichtNachParagraf41 ∧
    auslandsakt .drittstaat .andere .ja .offen false false = .offen ∧ auslandsakt .drittstaat .andere .ja .ja true false = .offen ∧
    auslandsakt .euEwrSchweiz .andere .nein .ja false true = .anerkannt ∧ auslandsakt .euEwrSchweiz .andere .nein .nein false false = .nichtNachParagraf41 ∧
    auslandsakt .euEwrSchweiz .andere .offen .nein false false = .offen ∧ auslandsakt .euEwrSchweiz .andere .offen .ja false false = .offen ∧
    auslandsakt .euEwrSchweiz .inverkehrbringen .ja .nein false false = .offen ∧ auslandsakt .drittstaat .andere .ja .nein false true = .anerkannt ∧
    auslandsakt .drittstaat .sicherheitsbescheinigung .ja .ja false false = .offen := by decide

/-! ## Bewertungsstelle (§ 41b) -/

/-- Akkreditierung der Stelle. -/
inductive Akkreditierung where
  /-- Als Konformitätsbewertungsstelle von der Akkreditierungsstelle akkreditiert. -/
  | alsKonformitaetsbewertungsstelle
  /-- Anders akkreditiert oder gar nicht. -/
  | andereOderKeine
  deriving DecidableEq, Repr

/-- § 41b: Die Tätigkeit einer Bewertungsstelle nach der Durchführungsverordnung (EU) Nr. 402/2013 darf nur ausüben, wer dafür von der Akkreditierungsstelle als Konformitätsbewertungsstelle akkreditiert ist. `false`: Die Tätigkeit darf nicht ausgeübt werden.
    * @key 10011302/p41b/t1 -/
def bewertungsstelleZulaessig (a : Akkreditierung) : Bool := a == .alsKonformitaetsbewertungsstelle

example : bewertungsstelleZulaessig .andereOderKeine = false ∧ bewertungsstelleZulaessig .alsKonformitaetsbewertungsstelle = true := by decide

end AustrianLawLean.EisbG.Vorarbeiten
