import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz 1988 (10000264): Kommission, Beschluss, Sonderurlaub, Pensionsbehörde

Keine Rechtsauskunft. Siehe README.

Gesetz: Oö. Land- u. forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz 1988 (Gesetzesnummer 10000264). Text aus dem RIS,
`state/topics/lehrer-diensthoheit-2/OÖ-10000264.txt`, Fassung in Kraft am 2. 1. 2027. Das Gesetz gilt für Lehrpersonen an öffentlichen
land- und forstwirtschaftlichen Berufs- und Fachschulen in Oberösterreich.

Fassung: § 1c (`LOO40019920`), § 2 (`LOO40019916`), § 2a (`LOO40019921`), § 2b (`LOO40019922`), § 5 (`LOO40027117`, in Kraft 1. 1. 2027), Gesetzesnummer `10000264`.

## Fassungen und Geltungsbeginn

Geltungsbeginn der gerechneten Fassung: 1. 9. 2019 (§ 2 bis § 2b, § 1c). Vor diesem Tag gibt `amStichtag` `offen` aus.

* § 2 Abs 3 bis 5, § 2a und § 2b sind seit 1. 9. 2019 in Kraft (LGBl. Nr. 47/2019, Art. XII Abs 1 Z 3). Die Fassungen 2014 bis 2019 und 1988 bis 2013
  (Vorfassungen) sind nicht verglichen: Die Regeln der Kommission
  (Zusammensetzung, Beschluss) sind hier nur für die Fassung ab 1. 9. 2019 gerechnet.
* § 1c Abs 1 Z 1 lit a (Sonderurlaub bis drei Tage je Schuljahr) ist seit 1. 9. 2019 in Kraft (LOO40019920).
* § 5 Abs 6 (Pensionsbehörde) gilt seit 1. 1. 2027 in der Fassung LGBl. Nr. 62/2026: Für den Personenkreis des Abs 3 (am 1. 9. 2019 im
  Ruhestand, samt Hinterbliebenen) ist bis 31. 12. 2026 die Landesregierung Behörde nach dem Pensionsgesetz 1965, ab 1. 1. 2027 die
  Bildungsdirektion. Das Geltungsdatum ist die Grenze der Funktion.

## Lesarten

* **Beschlussfähigkeit (§ 2 Abs 5 erster Satz):** „Zur Beschlussfähigkeit ist die Anwesenheit der Mitglieder gemäß Abs. 3 erforderlich.“ Gelesen als notwendige Bedingung: Fehlt ein Mitglied, ist der Beschluss nicht gültig (`nein`); sind alle vier da,
  bleibt es bei `offen`, denn der Satz nennt keine weiteren Voraussetzungen.
* **Vollzähligkeit der Stimmen:** „Stimmenthaltung ist nicht zulässig.“ Das Modell rechnet die Stimmen so, dass Ja und Nein zusammen
  die vier Mitglieder ergeben; eine andere Summe ist eine unmögliche Eingabe und gibt `offen`.
* **Stimmengleichheit:** „Bei Stimmengleichheit entscheidet die Stimme der bzw. des Vorsitzenden.“: Der Beschluss gilt mit der Stimme
  des Vorsitzes (`vorsitzStimmeJa`).

## Befunde

* **Ohne Beschlussfähigkeit kein `ja`.** Die Beschlussfähigkeit prüft nur die Zahl der Anwesenden, nicht die Personen; die Zusammensetzung nach Abs 3 wird getrennt gezählt (`zusammensetzungFestgestellt`). Ohne Beschlussfähigkeit gibt der Beschluss nie `ja` (`beschluss_ohne_faehigkeit_nie_ja`).
* **Keine Tie-Regel für andere Gremien.** Die Regel der Stimmengleichheit gilt nur für dieses Gremium. Die Steiermark
  (`StmkLFDHG.beschlussDk`) lehnt bei Gleichstand ab; Zahlen aus einem anderen Gesetz werden hier nicht übertragen.
* **Der Sonderurlaub ist an den Grund gebunden.** Ohne plötzlichen und unaufschiebbaren Grund gibt die Schulleitung ihn nicht
  (`sonderurlaub_ohne_grund_nein`). Der Höchstbetrag von drei Tagen je Schuljahr gilt für alle Tage des Schuljahres zusammen.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: Suche nach dem Gesetzesnamen in den Entscheidungstexten des VwGH und der Landesverwaltungsgerichte
(beim VfGH nach ‚Landeslehrer-Diensthoheitsgesetz‘ mit ‚forstwirtschaftlich‘): keine Entscheidung gefunden. Nicht je Paragraph
abgefragt.

## Nicht modelliert

* § 1 (Zuständigkeit der Bildungsdirektion, Gastlehrpersonen, Praktikanten), § 1a (Dienstpostenplan, Aufnahme, Begründung von
  Dienstverhältnissen, Leiterauswahl nach Bundesrecht, Abs 3 ohne Stimmrecht, Abs 4 Durchführungsverordnungen), § 1b
  (Aufsichts- und Weisungsrecht), § 1c Abs 1 Z 1 lit b (Pflegefreistellung), Z 2 (Brandschutz), Abs 2 (Diensteinteilung).
* § 2 Abs 1 (Aufgaben der Kommission nach § 74 LLDG), Abs 2 (Ausnahmen beim Disziplinarverfahren), Abs 3 (Zusammensetzung) nur als
  Zählung gerechnet (`zusammensetzungFestgestellt`), Abs 4 (Disziplinaranwalt).
* § 2a Abs 1 bis 4 (Vorschläge des Zentralausschusses, Mandatsverhältnisse, Ersatzmitglieder, Zustimmungserklärungen), § 2a Abs 8
  bis 10 (Funktionsperiode, Unabhängigkeit, Ausscheiden bei Wegfall der Voraussetzungen).
* § 2a Abs 6 (Bestellung ohne Bindung nach zwei Monaten): nur als Tatsache gerechnet (`ohneBindung`), das Fristende nicht.
* § 2b (Mitwirkung der Bildungsdirektion, zwei Wochen für das schriftliche Erkenntnis): Frist (zwei Wochen, Fristende beim Aufrufer): nicht gerechnet.
* § 2a Abs 8 zweiter Satz (Lehrervertreter bleiben bis zur Neubestellung im Amt) ist nicht gerechnet.
* § 2c (Gleichbehandlung, Verweis auf das Oö. LDHG), § 3 (Leiterobjektivierung: Testverfahren als Auswahlkriterium), § 3a (Verweisungen).
* § 4 und § 5 Abs 1 bis 5 (Übergangsrecht 2013 und 2019), Art. XII (Inkrafttreten).
* Verordnungen 20000785 und 20000787 über die Wahl der Personalvertreterinnen und Personalvertreter für die Landeslehrer: nicht gerechnet; sie regeln die Wahl der Personalvertretung, nicht die Diensthoheit.

-/

-- Modultabelle: Oö. Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz: Kommission, Beschluss, Sonderurlaub, Pensionsbehörde | `beschluss_ohne_faehigkeit_nie_ja`, `sonderurlaub_ohne_grund_nein`
namespace AustrianLawLean.OoeLFDHG.Kommission

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Zusammensetzung der Disziplinar- und Leistungsfeststellungskommission (§ 2 Abs 3): Zwei rechtskundige Mitglieder (darunter der
    Vorsitz) und zwei Lehrervertreterinnen bzw. Lehrervertreter. Die Tatsache wird gezählt; ob die Personen ordentlich bestellt sind,
    prüft das Modell nicht. -/
def zusammensetzungFestgestellt (rechtskundige lehrervertreter : Nat) : Bool :=
  rechtskundige == 2 && lehrervertreter == 2

/-- Ausgewiesen: Die Besetzung nach § 2 Abs 3 ist festgestellt. -/
example : zusammensetzungFestgestellt 2 2 = true := by decide

/-- Ausgewiesen: Ein fehlender Lehrervertreter verletzt die Zusammensetzung. -/
example : zusammensetzungFestgestellt 2 1 = false := by decide

/-- Beschlussfähigkeit (§ 2 Abs 5): Notwendig ist die Anwesenheit aller vier Mitglieder nach Abs 3. Fehlt eines, ist der Beschluss
    nicht gültig (`nein`). Sind alle da, bleibt es bei `offen`. Mehr als vier Anwesende sind eine unmögliche Eingabe (`offen`). -/
def beschlussfaehigOoe (anwesend : Nat) : Wertung :=
  if anwesend < 4 then .nein else .offen

/-- Ausgewiesen: Drei von vier Mitgliedern reichen nicht. -/
example : beschlussfaehigOoe 3 = .nein := by decide

/-- Ausgewiesen: Alle vier Mitglieder sind anwesend. -/
example : beschlussfaehigOoe 4 = .offen := by decide

/-- Beschluss (§ 2 Abs 5 zweiter bis vierter Satz): Einfache Stimmenmehrheit; bei Stimmengleichheit entscheidet die Stimme des
    Vorsitzes. Ohne Beschlussfähigkeit gibt es keinen Beschluss (`nein`). Stimmen, die nicht genau vier ergeben, sind
    unmöglich (`offen`), ebenso eine Stimme des Vorsitzes, die niemand abgegeben hat. `vorsitzStimmeJa` ist die Stimme des Vorsitzes.
    Ein `ja` setzt voraus, dass außer der Anwesenheit nichts fehlt (Lesart). -/
def beschlussOoe (beschlussfaehig : Bool) (ja nein : Nat) (vorsitzStimmeJa : Bool) : Wertung :=
  if !beschlussfaehig then .nein
  else if ja + nein ≠ 4 || (vorsitzStimmeJa && ja == 0) || (!vorsitzStimmeJa && nein == 0) then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else if vorsitzStimmeJa then .ja
  else .nein

/-- Ausgewiesen: Drei Ja-Stimmen beschließen, wenn alle vier anwesend sind. -/
example : beschlussOoe true 3 1 false = .ja := by decide

/-- Ausgewiesen: Zwei zu zwei entscheidet der Vorsitz; stimmt er mit Nein, ist der Antrag abgelehnt. -/
example : beschlussOoe true 2 2 false = .nein := by decide

/-- Ausgewiesen: Zwei zu zwei und eine Ja-Stimme des Vorsitzes beschließen. -/
example : beschlussOoe true 2 2 true = .ja := by decide

/-- Ausgewiesen: Ohne Beschlussfähigkeit gibt es nie einen Beschluss. -/
theorem beschluss_ohne_faehigkeit_nie_ja (ja nein : Nat) (v : Bool) :
    beschlussOoe false ja nein v ≠ .ja := by
  unfold beschlussOoe
  simp

/-- Stimmenthaltung ist nicht zulässig: Eine Stimmenzahl ungleich vier ist unmöglich (`offen`), auch wenn die Mehrheit klar wäre. -/
example : beschlussOoe true 3 0 true = .offen := by decide

/- Vier Ja-Stimmen und ein Nein des Vorsitzes passen nicht zusammen. -/
example : beschlussOoe true 4 0 false = .offen := by decide

/-- Vorschlag der Lehrervertreterinnen und Lehrervertreter (§ 2a Abs 5 bis 7): Eine Person, die nicht unbescholten ist, kein öffentlich-rechtliches
    Dienstverhältnis zum Land hat oder nicht im Dienststand steht, kann nicht bestellt werden (`nein`). Sonst sagt der Satz allein nichts zu einem Ja (`offen`). -/
def lehrervertreterWaehlbar (unbescholten oeffentlichRechtlich imDienststand : Bool) : Wertung :=
  if unbescholten && oeffentlichRechtlich && imDienststand then .offen else .nein

/-- Ausgewiesen: Eine unbescholtene Lehrperson im Dienststand ist nicht ausgeschlossen. -/
example : lehrervertreterWaehlbar true true true = .offen := by decide

/-- Ausgewiesen: Eine Lehrperson ohne Dienststand ist nicht wählbar. -/
example : lehrervertreterWaehlbar true true false = .nein := by decide

/-- Bestellung ohne Bindung an Vorschläge (§ 2a Abs 6): Ist innerhalb der Zweimonatsfrist kein Vorschlag erstattet und ist die Frist verstrichen,
    ist die Bildungsdirektion ohne Bindung an Vorschläge (`ja`). Ein Vorschlag innerhalb der Frist bindet (`nein`). Sonst `offen`. Das Fristende
    bestimmt der Aufrufer mit `Grundlagen.Fristende`. -/
def ohneBindung (vorschlagInFrist fristVorbei : Bool) : Wertung :=
  if vorschlagInFrist then .nein
  else if fristVorbei then .ja
  else .offen

/-- Ausgewiesen: Ein gültiger Vorschlag bindet, auch nach Fristablauf. -/
example : ohneBindung true true = .nein := by decide

/-- Ausgewiesen: Ohne gültigen Vorschlag und nach Fristablauf ist die Bildungsdirektion frei. -/
example : ohneBindung false true = .ja := by decide

/-- Sonderurlaub durch die Schulleitung (§ 1c Abs 1 Z 1 lit a): Nur wenn der Grund plötzlich auftritt und der Urlaub unaufschiebbar
    ist, und höchstens bis zu drei Tage je Schuljahr. `tageInsgesamt` zählt alle Tage dieses Schuljahres einschließlich des
    beantragten. Ohne den Grund (`nein`) oder über drei Tage (`nein`) ist die Schulleitung nicht zuständig; sonst `offen`. -/
def sonderurlaub (ploetzlichUnaufschiebbar : Bool) (tageInsgesamt : Nat) : Wertung :=
  if !ploetzlichUnaufschiebbar || 3 < tageInsgesamt then .nein else .offen

/-- Ausgewiesen: Drei Tage im Schuljahr mit plötzlichem Grund sind noch möglich. -/
example : sonderurlaub true 3 = .offen := by decide

/-- Ausgewiesen: Der vierte Tag liegt über dem Höchstausmaß. -/
example : sonderurlaub true 4 = .nein := by decide

/-- Ausgewiesen: Ohne plötzlichen und unaufschiebbaren Grund ist die Schulleitung nicht zuständig. -/
example : sonderurlaub false 1 = .nein := by decide

/-- Sonderurlaub ohne den Grund ist niemals ein `ja` der Schulleitung. -/
theorem sonderurlaub_ohne_grund_nein (t : Nat) : sonderurlaub false t = .nein := by
  unfold sonderurlaub
  simp

/-- Behörde nach dem Pensionsgesetz 1965 (§ 5 Abs 3 und 6). -/
inductive Pensionsbehoerde where
  /-- Oö. Landesregierung (bis 31. 12. 2026). -/
  | landesregierung
  /-- Bildungsdirektion (ab 1. 1. 2027). -/
  | bildungsdirektion
  deriving DecidableEq, Repr

/-- Pensionsbehörde (§ 5 Abs 3 und 6): Für den Personenkreis des Abs 3 (am 1. 9. 2019 im Ruhestand, auch Hinterbliebene) wechselt die
    Zuständigkeit am 1. 1. 2027 von der Landesregierung zur Bildungsdirektion. Außerhalb des Personenkreises regelt diese Norm nichts
    (`none`), ebenso vor dem 1. 9. 2019. -/
def pensionsbehoerde (personenkreis : Bool) (datum : Datum) : Option Pensionsbehoerde :=
  if !personenkreis || Datum.lt datum ⟨2019, 9, 1⟩ then none
  else if Datum.le datum ⟨2026, 12, 31⟩ then some .landesregierung
  else some .bildungsdirektion

/-- Ausgewiesen: Am 31. 12. 2026 ist noch die Landesregierung zuständig. -/
example : pensionsbehoerde true ⟨2026, 12, 31⟩ = some .landesregierung := by decide

/-- Ausgewiesen: Am 1. 1. 2027 ist die Bildungsdirektion zuständig. -/
example : pensionsbehoerde true ⟨2027, 1, 1⟩ = some .bildungsdirektion := by decide

/-- Ausgewiesen: Außerhalb des Personenkreises sagt § 5 Abs 6 nichts (`none`). -/
example : pensionsbehoerde false ⟨2027, 1, 1⟩ = none := by decide

/-- Stichtag: Die Antwort gilt für die Fassung ab `geltungsbeginn`. Für einen früheren Tag sagt das Modell nichts, dort
    steht `offen`. Die übrigen Funktionen prüfen den Stichtag nicht; der Aufrufer legt ihre Antwort damit auf den Tag. -/
def amStichtag (geltungsbeginn stichtag : Datum) (w : Wertung) : Wertung :=
  if Datum.lt stichtag geltungsbeginn then .offen else w

/-- Ausgewiesen: Vor dem Geltungsbeginn 2019-09-01 bleibt es bei `offen`, auch wenn die Antwort `ja` wäre. -/
example : amStichtag ⟨2019,9,1⟩ ⟨2000,1,1⟩ .ja = .offen := by decide

/-- Ausgewiesen: Am Geltungsbeginn selbst gilt die Antwort. -/
example : amStichtag ⟨2019,9,1⟩ ⟨2019,9,1⟩ .nein = .nein := by decide

end AustrianLawLean.OoeLFDHG.Kommission
