import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landeslehrpersonen-Diensthoheitsgesetz (20001199): Vertretung, Disziplinarkommission, Senat

Keine Rechtsauskunft. Siehe README.

Gesetz: NÖ Landeslehrpersonen-Diensthoheitsgesetz (Gesetzesnummer 20001199), Fassung in Kraft am 2. 1. 2027 (Text aus dem RIS,
`state/topics/lehrer-diensthoheit-2/NÖ-20001199.txt`). Das Gesetz gilt für Landeslehrpersonen an Pflichtschulen und an öffentlichen
land- und forstwirtschaftlichen Berufs- und Fachschulen; modelliert sind die Regeln mit Rechenschritt oder Fristgrenze.

Fassung: § 4 (`LNO40035388`), § 7 (`LNO40080465`), § 10 (`LNO40035394`), § 11 (`LNO40035395`), § 12 (`LNO40035396`), § 13 (`LNO40080471`), Gesetzesnummer `20001199`.

## Fassungen und Geltungsbeginn

Geltungsbeginn der gerechneten Fassung: 1. 9. 2025 (§ 7). Vor diesem Tag gibt `amStichtag` `offen` aus.

* § 7 in der Fassung seit 1. 9. 2025 (LNO40080465; § 13 Abs 2: Abs 7 und 8 in der Fassung LGBl. Nr. 63/2025). Ob Abs 1 bis 6 gegenüber
  der Vorfassung (1. 1. 2019 bis 31. 8. 2025) geändert wurden, ist nicht gelesen: offen, siehe `## Nicht modelliert`.
* § 10 (LNO40035394) und § 11 (LNO40035395) in der Fassung seit 1. 1. 2019 (§ 13 Abs 1).
* § 4 (LNO40035388) seit 1. 1. 2019; § 12 (LNO40035396) Übergangsrecht 2019.

## Lesarten

* **Zeiträume in Monaten (§ 4 Abs 1 Z 2):** „bis zu zwei Monaten“ wird als Kalendermonate gelesen: Der letzte Tag des Zeitraums muss
  vor dem Tag liegen, den `Datum.plusMonate` vom Beginn aus liefert. Das ist eine Lesart, der Text nennt keine Tageszahl.
* **Fristende (§ 7 Abs 4):** Das Ende der Viermonatsfrist rechnet der Aufrufer mit `Grundlagen.Fristende`; das Modell bekommt nur,
  ob es verstrichen ist (`fristVorbei`). Nicht von Hand gerechnet.
* **Wirkung am 1. August (§ 7 Abs 5):** Der Satz nennt nur den Tag. Das Jahr der Wirkung ist Eingabe.

## Befunde

* **Nur ein Vorschlag innerhalb der Frist bindet.** Ungebunden ist die Landesregierung, wenn innerhalb der Viermonatsfrist kein Vorschlag
  erstattet wurde (`ungebunden_nur_ohne_vorschlag`). Ein Vorschlag nach Fristablauf ändert daran nichts (`ungebunden false true`).
* **Der Senat ist nur für die aufgezählten Fälle vorgeschrieben.** Ein anderer Fall bleibt `offen`, er wird nicht als Einzelrichterfall
  erklärt (`senat_sonstige_offen`); das Schweigen des Textes ist nicht „kein Senat“.
* **Ruhen ist keine Entscheidung.** `ruhtFestgestellt` sagt nur, ob die Tatsachen des Ruhens vorliegen.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: Suche nach dem Gesetzesnamen in den Entscheidungstexten des VwGH und der Landesverwaltungsgerichte
(beim VfGH nach ‚Landeslehrer-Diensthoheitsgesetz‘ mit ‚forstwirtschaftlich‘): keine Entscheidung gefunden. Nicht je Paragraph
abgefragt. Die Suche nach der Norm ‚L-DHG NÖ 2014‘ ergibt beim LVwG Treffer zu §§ 5, 9 und 14, keinen zu §§ 4, 7, 10
und 11.

## Nicht modelliert

* § 1 (Anwendungsbereich), § 2 (Dienstpostenplan, Verordnung über Berufsschullehrpersonen als Erzieher), § 3 (Bildungsdirektion als
  Auffangzuständigkeit), § 4 Abs 1 Z 1, 3 bis 9 (Jahresnorm, ärztliche Bescheinigung, Nebenbeschäftigung, Ehrengeschenk,
  Pflegefreistellung, Dienstreise, Bericht, Fortbildung: Zuständigkeiten ohne Rechenregel), § 4 Abs 1 letzter Satz und Abs 2
  (Vertragsbedienstete, Schulcluster: Verweis auf das LVG).
* § 5 (Begutachtungskommission nach § 26a LDG: Verweis mit Maßgaben), § 6 (Zuständigkeit der Disziplinarkommission).
* § 7 Abs 4 zweiter Satz (Landesbedienstete statt einer Lehrperson) und § 11 Abs 7 zweiter Satz (Ende des Amts mit dem Erkenntnis).
* § 7 Abs 1 bis 3 außer der Ausschlussregel (Zusammensetzung nach Schulart, Vorschlagsrechte der Zentralausschüsse), § 7 Abs 6 (Ersatzmitglieder,
  Reihenfolge), § 7 Abs 7 bis 9 (Unabhängigkeit, Aufsicht, Reisekosten), § 8 (Erlöschen der Funktion und Abberufung), § 9 (Disziplinaranwalt),
  § 10 Abs 2 (Auskunftspersonen).
* § 11 Abs 3 bis 5 (Mitwirkung der Laienrichter, Nominierung, einheitlicher Senat), § 11 Abs 8 (Mitteilungspflicht).
* § 12 (Anhängige Verfahren, Übergangsbestimmungen 2019), § 13 Abs 2 (Inkrafttreten § 7 Abs 7 und 8).
* Das Fristende nach § 7 Abs 4 und § 10 Abs 1 (Fristen des Aufrufers, siehe Lesarten).
* Die Vorfassung des § 7 (1. 1. 2019 bis 31. 8. 2025) ist nicht verglichen.
* Verordnung 20000503 über die Beschäftigung von Berufsschullehrpersonen als Erzieher (§ 2 Z 2): nicht modelliert; sie bestimmt, wer Erzieher sein darf, und setzt keine Frist oder Rechtsfolge, die hier gerechnet wird.

-/

-- Modultabelle: NÖ Landeslehrpersonen-Diensthoheitsgesetz: Vertretung, Bestellung und Funktionsdauer der Disziplinarkommission, Senat, Einladung | `senat_sonstige_offen`, `ungebunden_nur_ohne_vorschlag`
namespace AustrianLawLean.NoeLLDHG.Kommission

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Vertretung durch die Schulleitung an Pflichtschulen (§ 4 Abs 1 Z 2; die Vorschrift nennt nur Pflichtschulen, nicht die
    land- und forstwirtschaftlichen Schulen): Ein Zeitraum, der den Tag erreicht, an dem zwei Monate ab Beginn vollendet sind (beide Tage eingerechnet), oder eine Zahl über drei Landeslehrpersonen
    liegt außerhalb der Bestimmung (`nein`). Innerhalb der Grenzen sagt die Bestimmung allein nichts zu einem Ja (`offen`), denn
    „bis zu“ nennt eine Grenze. -/
def vertretungWertung (beginn ende : Datum) (personen : Nat) : Wertung :=
  if Datum.le (Datum.plusMonate beginn 2) ende || 3 < personen then .nein else .offen

/-- Ausgewiesen: Zwei Monate ab dem 1. Jänner 2027 enden am 28. Februar 2027 (letzter Tag); bis dahin gilt die Grenze. -/
example : vertretungWertung ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ 3 = .offen := by decide

/-- Ausgewiesen: Am 1. März 2027 als letztem Tag ist die Grenze überschritten. -/
example : vertretungWertung ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ 1 = .nein := by decide

/-- Ausgewiesen: Vier Landeslehrpersonen überschreiten die Grenze von drei. -/
example : vertretungWertung ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 4 = .nein := by decide

/-- Ungebunden bei der Bestellung der Disziplinarkommission (§ 7 Abs 4): Ist innerhalb der Viermonatsfrist kein Vorschlag
    erstattet und ist die Frist verstrichen, ist die Landesregierung nicht gebunden (`ja`). Ein Vorschlag innerhalb der Frist bindet (`nein`). Sonst `offen`.
    Das Ende der Frist bestimmt der Aufrufer mit `Grundlagen.Fristende`. -/
def ungebunden (vorschlagInFrist fristVorbei : Bool) : Wertung :=
  if vorschlagInFrist then .nein
  else if fristVorbei then .ja
  else .offen

/-- Ausgewiesen: Ein erstatteter Vorschlag bindet, auch nach Fristablauf. -/
example : ungebunden true true = .nein := by decide

/-- Ausgewiesen: Ohne Vorschlag und nach Fristablauf ist die Landesregierung ungebunden. -/
example : ungebunden false true = .ja := by decide

/-- Ausgewiesen: Ungebunden ist nur, wer keinen Vorschlag hat. -/
theorem ungebunden_nur_ohne_vorschlag (f : Bool) :
    ungebunden true f ≠ .ja := by
  unfold ungebunden
  simp

/-- Bestellung der Mitglieder nach § 7 Abs 1 Z 3 (§ 7 Abs 3 zweiter Satz): Ein Ausschlussgrund nach § 8 Abs 1 oder ein anhängiges Verfahren
    zur Beendigung des Dienstverhältnisses schließt die Bestellung aus (`nein`). Sonst sagt der Satz allein nichts zu einem Ja. -/
def bestellungWertung (ausschlussgrund verfahrenAnhaengig : Bool) : Wertung :=
  if ausschlussgrund || verfahrenAnhaengig then .nein else .offen

/-- Ausgewiesen: Ein Ausschlussgrund verhindert die Bestellung. -/
example : bestellungWertung true false = .nein := by decide

/-- Ausgewiesen: Ein anhängiges Verfahren zur Beendigung verhindert sie ebenso. -/
example : bestellungWertung false true = .nein := by decide

/-- Nominelles Ende der fünfjährigen Funktionsdauer (§ 7 Abs 5): Die Bestellung wirkt vom 1. August des Jahres `jahr` und gilt fünf
    Jahre. Die Mitglieder nehmen ihre Aufgaben nach dem Ablauf bis zur Neubestellung noch wahr (`imAmt`). -/
def nominellesEnde (jahr : Nat) : Datum :=
  Datum.vortag (Datum.plusJahre ⟨jahr, 8, 1⟩ 5)

/-- Ausgewiesen: Die Funktion, die am 1. August 2022 beginnt, endet nominell am 31. Juli 2027 (letzter Tag). -/
example : nominellesEnde 2022 = ⟨2027, 7, 31⟩ := by decide

/-- Im Amt (§ 7 Abs 5 zweiter Satz, § 8 Abs 1): Vor dem Beginn und nach einem Erlöschen (Tatsache) ist das Mitglied nicht im Amt (`nein`).
    Innerhalb der Periode ist es im Amt (`ja`). Danach bleibt es im Amt, bis eine neue Kommission bestellt ist: ohne Neubestellung `ja`,
    mit Neubestellung `nein`. `erloschen` meint die Gründe des § 8 außer dem Ablauf der Bestellungsdauer. -/
def imAmt (beginn heute ende : Datum) (erloschen neubestellt : Bool) : Wertung :=
  if erloschen || Datum.lt heute beginn then .nein
  else if Datum.le heute ende then .ja
  else if neubestellt then .nein
  else .ja

/-- Ausgewiesen: Am letzten Tag der Periode ist das Mitglied im Amt. -/
example : imAmt ⟨2022, 8, 1⟩ ⟨2027, 7, 31⟩ (nominellesEnde 2022) false false = .ja := by decide

/-- Ausgewiesen: Nach dem nominellen Ende und ohne Neubestellung bleibt es im Amt. -/
example : imAmt ⟨2022, 8, 1⟩ ⟨2027, 9, 1⟩ (nominellesEnde 2022) false false = .ja := by decide

/-- Ausgewiesen: Nach dem Ende und mit Neubestellung, oder nach einem Erlöschen, ist es nicht im Amt. -/
example : imAmt ⟨2022, 8, 1⟩ ⟨2027, 9, 1⟩ (nominellesEnde 2022) false true = .nein ∧
    imAmt ⟨2022, 8, 1⟩ ⟨2025, 1, 1⟩ (nominellesEnde 2022) true false = .nein := by decide

/-- Ausgewiesen: Vor dem Beginn der Wirkung ist das Mitglied nicht im Amt. -/
example : imAmt ⟨2022, 8, 1⟩ ⟨2022, 7, 31⟩ (nominellesEnde 2022) false false = .nein := by decide

/-- Senat (§ 11 Abs 1 und 2): Die aufgezählten Angelegenheiten entscheidet ein Senat (`ja`). Andere Fälle nennt der Text nicht;
    sie bleiben `offen` (der Text schließt den Senat nicht aus, er ordnet ihn nur nicht an). -/
inductive Senatsfall where
  /-- § 11 Abs 1 Z 1: Versetzung in den Ruhestand wegen Dienstunfähigkeit von Amts wegen. -/
  | ruhestandDienstunfaehig
  /-- § 11 Abs 1 Z 2: Versetzung in den Ruhestand aus wichtigen dienstlichen Interessen von Amts wegen. -/
  | ruhestandDienstlich
  /-- § 11 Abs 1 Z 3: Kündigung des provisorischen Dienstverhältnisses. -/
  | kuendigungProvisorisch
  /-- § 11 Abs 1 Z 4: Entlassung wegen mangelnden Arbeitserfolges. -/
  | entlassungArbeitserfolg
  /-- § 11 Abs 1 Z 5: Auswahl von Schul- und Clusterleitungen. -/
  | auswahlLeitung
  /-- § 11 Abs 2 Z 1: Beschwerde gegen Entlassung oder Verlust aller Rechte aus dem Dienstverhältnis. -/
  | entlassungOderVerlustBeschwerde
  /-- § 11 Abs 2 Z 2: Beschwerde des Disziplinaranwalts gegen ein Erkenntnis. -/
  | disziplinaranwaltBeschwerde
  /-- Jeder andere Fall. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Senatspflicht (§ 11 Abs 1, Abs 2): ja für die aufgezählten Fälle, sonst `offen`. -/
def senatPflichtig : Senatsfall → Wertung
  | .sonstige => .offen
  | _ => .ja

/-- Ausgewiesen: Für einen Fall, den der Text nicht nennt, sagt das Modell nicht „kein Senat“. -/
theorem senat_sonstige_offen : senatPflichtig .sonstige = .offen := rfl

/-- Ausgewiesen: Die Beschwerde des Disziplinaranwalts braucht den Senat. -/
example : senatPflichtig .disziplinaranwaltBeschwerde = .ja := by decide

/-- Laienrichter (§ 11 Abs 6): Nominiert werden dürfen nur Personen mit mindestens fünf Jahren Berufserfahrung (`beginn` ist der Beginn
    der Berufserfahrung, `heute` der Stichtag) und ohne anhängiges Disziplinarverfahren oder Kündigungsverfahren. Eine Verletzung
    schließt die Wahl aus (`nein`). Sonst `offen`. -/
def laienrichterWertung (beginn heute : Datum) (disziplinarverfahren kuendigungsverfahren : Bool) : Wertung :=
  if Datum.lt heute (Datum.vortag (Datum.plusJahre beginn 5)) || disziplinarverfahren || kuendigungsverfahren then .nein else .offen

/-- Ausgewiesen: Zwei Tage vor dem fünften Jahrestag sind fünf Jahre noch nicht voll, am Tag davor (beide Endtage gezählt) schon. -/
example : laienrichterWertung ⟨2020, 1, 1⟩ ⟨2024, 12, 30⟩ false false = .nein ∧
    laienrichterWertung ⟨2020, 1, 1⟩ ⟨2024, 12, 31⟩ false false = .offen := by decide

/-- Ausgewiesen: Am fünften Jahrestag ohne Verfahren ist die Voraussetzung erfüllt (`offen`: weitere Voraussetzungen fehlen). -/
example : laienrichterWertung ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ false false = .offen := by decide

/-- Ruhen des Amts eines Laienrichters (§ 11 Abs 7): Es ruht von der Einleitung des Disziplinarverfahrens bis zu dessen Abschluss
    und während einer (vorläufigen) Suspendierung. `disziplinarVerfahrenLaeuft` ist die Tatsache ‚eingeleitet und noch nicht abgeschlossen‘. -/
def ruhtFestgestellt (disziplinarVerfahrenLaeuft suspendiert : Bool) : Bool :=
  disziplinarVerfahrenLaeuft || suspendiert

/-- Ausgewiesen: Ein laufendes Verfahren lässt das Amt ruhen. -/
example : ruhtFestgestellt true false = true := by decide

/-- Einladung zur Disziplinarkommission (§ 10 Abs 1): Mindestens eine Woche vorher, nachweislich. In dringenden Fällen kann die
    Einladung kurzfristig, auch mündlich, erfolgen: dann sagt der Satz nichts zur Frist (`offen`). Unterschreitet eine nicht dringende
    Einladung die sieben Tage oder fehlt ihr der Nachweis, ist sie nicht gesetzmäßig (`nein`). Ob auch die dringende Einladung
    nachweislich sein muss, sagt der Satz nicht (`offen`). -/
def einladungWertung (tageVorSitzung : Nat) (dringend nachweislich : Bool) : Wertung :=
  if !dringend && (tageVorSitzung < 7 || !nachweislich) then .nein else .offen

/-- Ausgewiesen: Sechs Tage vorher reicht nicht, wenn die Sitzung nicht dringend ist. -/
example : einladungWertung 6 false true = .nein := by decide

/-- Ausgewiesen: Sieben Tage vorher genügt der Frist. -/
example : einladungWertung 7 false true = .offen := by decide

/-- Ausgewiesen: Eine dringende Sitzung kann auch am selben Tag einberufen werden. -/
example : einladungWertung 0 true true = .offen := by decide

/-- Ausgewiesen: Ohne Nachweis ist die nicht dringende Einladung nicht gesetzmäßig; bei der dringenden bleibt es offen. -/
example : einladungWertung 9 false false = .nein ∧ einladungWertung 0 true false = .offen := by decide

/-- Stichtag: Die Antwort gilt für die Fassung ab `geltungsbeginn`. Für einen früheren Tag sagt das Modell nichts, dort
    steht `offen`. Die übrigen Funktionen prüfen den Stichtag nicht; der Aufrufer legt ihre Antwort damit auf den Tag. -/
def amStichtag (geltungsbeginn stichtag : Datum) (w : Wertung) : Wertung :=
  if Datum.lt stichtag geltungsbeginn then .offen else w

/-- Ausgewiesen: Vor dem Geltungsbeginn 2025-09-01 bleibt es bei `offen`, auch wenn die Antwort `ja` wäre. -/
example : amStichtag ⟨2025,9,1⟩ ⟨2000,1,1⟩ .ja = .offen := by decide

/-- Ausgewiesen: Am Geltungsbeginn selbst gilt die Antwort. -/
example : amStichtag ⟨2025,9,1⟩ ⟨2025,9,1⟩ .nein = .nein := by decide

end AustrianLawLean.NoeLLDHG.Kommission
