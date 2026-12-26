import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fachhochschulgesetz: Studienberechtigungsprüfung (§ 5 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 26. Dezember 2026: § 5 (`NOR40196358`, gilt seit 1. Oktober 2017).

* **§ 5 Abs 2 FHG:** „Die Studienberechtigungsprüfung kann für jene Studienrichtungsgruppen gemäß § 64a Abs. 2 UG angeboten werden, wenn ein
  Studium der jeweiligen Studienrichtungsgruppe eingerichtet ist.“
* **§ 5 Abs 3 FHG:** „Zur Studienberechtigungsprüfung sind Personen zuzulassen, die die Zulassung zu Studien einer der Studienrichtungsgruppen
  anstreben, das 20. Lebensjahr vollendet haben und eine eindeutig über die Erfüllung der allgemeinen Schulpflicht hinausgehende erfolgreiche
  berufliche oder außerberufliche Vorbildung für das angestrebte Studium nachweisen.“
* **§ 5 Abs 5 FHG:** „Die Studienberechtigungsprüfung umfasst folgende fünf Prüfungen: 1. eine schriftliche Arbeit über ein allgemeines Thema;
  2. zwei oder drei Prüfungen, die im Hinblick auf Vorkenntnisse oder Fertigkeiten für die angestrebte Studienrichtungsgruppe erforderlich sind
  (Pflichtfächer) und 3. eine oder zwei Prüfungen nach Wahl der Prüfungskandidatin oder des Prüfungskandidaten aus dem Bereich der
  angestrebten Studienrichtungsgruppe (Wahlfach oder Wahlfächer).“
* **§ 5 Abs 9 FHG:** „Das Kollegium darf höchstens vier Prüfungen anerkennen. Mindestens eine Prüfung ist an der Einrichtung zur Durchführung
  von Fachhochschul-Studiengängen oder bei gemeinsam eingerichteten Studien an einer der beteiligten Bildungseinrichtungen abzulegen.“
* **§ 5 Abs 10 FHG:** „Prüfungskandidatinnen und Prüfungskandidaten, die eine Meisterprüfung oder eine Befähigungsprüfung gemäß der
  Gewerbeordnung, BGBl. Nr. 194/1994, oder dem Land- und forstwirtschaftlichen Berufsausbildungsgesetz, BGBl. Nr. 298/1990, erfolgreich
  abgelegt haben, sind von der Ablegung der Studienberechtigungsprüfung im Wahlfach oder den Wahlfächern gemäß Abs. 5 Z 3 auf Ansuchen zu
  befreien.“
* **§ 5 Abs 12 FHG:** „Die Prüfungskandidatinnen und Prüfungskandidaten sind berechtigt, negativ beurteilte Prüfungen zweimal zu
  wiederholen. Die letzte zulässige Wiederholung ist in kommissioneller Form durchzuführen. Nach negativer Beurteilung der letzten zulässigen
  Wiederholung erlischt die Zulassung zur Studienberechtigungsprüfung für diese Studienrichtungsgruppe.“
* **§ 5 Abs 13 FHG:** „Die Gesamtbeurteilung hat auf „bestanden“ zu lauten, wenn keine Prüfung mit „nicht bestanden“ beurteilt wurde; in den
  übrigen Fällen ist sie mit „nicht bestanden“ festzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 5 lautet seit 1. Oktober 2017 so (`NOR40196358`; so auch am 31. Dezember 2020). Die Funktionen mit Stichtag geben davor `offen` bzw. `none`.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FHG §5"` bei VwGH und VfGH: 0 Treffer. Unter `"FHStG §5"` 6 VwGH-Treffer zu Förderung,
Familienbeihilfe und dem Zugang (§ 4 früherer Gliederung), keiner zur Studienberechtigungsprüfung.

## Befunde

* **Zwei Zusammensetzungen (`zusammensetzung_gdw`):** Die fünf Prüfungen gehen nur auf mit zwei Pflicht- und zwei Wahlfächern oder drei Pflicht-
  und einem Wahlfach.
* **Höchstens vier Anerkennungen (`hoechstens_vier`).** Nach Abs 9 Satz 3 ist mindestens eine Prüfung an der Einrichtung abzulegen; wie das
  mit der Befreiung nach Abs 10 zusammenwirkt, rechnet das Modell nicht.
* **Zwei Wiederholungen (`antritt_erloschen_gdw`):** Nach dem dritten negativen Antritt ist die Zulassung erloschen; der dritte Antritt ist
  kommissionell.

## Nicht modelliert

* Die Reifeprüfung selbst, die Fächer und Anforderungen (Abs 7, 8, 16: Satzung und Lehrstoff, Katalog), die Wirkung des Zeugnisses (Abs 14, 15),
  die Sperre an der Einrichtung nach dem Erlöschen (Abs 12 Sätze 4 und 5) als eigene Regel, die Bestellung der Prüferinnen und Prüfer (Abs 11),
  die Vollständigkeit der Ansuchen (Abs 4; Formvorschrift ohne genannte Rechtsfolge).
* Die sinngemäße Anwendung der §§ 13 Abs 2, 17 Abs 3 und 4 und 21 (Abs 13 Satz 3).

* @nicht-modelliert p5/abs13/satz3: Verweist auf abweichende Prüfungsmethode, Zeugnisse und Beschwerde. Die Zeugnisfrist und die
  Beschwerdefrist rechnet `FHG.Pruefungen` für Studierende; wie sie ‚sinngemäß‘ auf Prüfungskandidatinnen und -kandidaten ohne
  Studiengang passen (etwa welche Stelle statt der Studiengangsleitung), sagt das Gesetz nicht.

* @nicht-modelliert p5/abs1: Die Wirkung (Universitätsreife nach Maßgabe der Satzung) folgt der Prüfung; keine eigene Regel.
* @nicht-modelliert p5/abs2: Angebot nur bei eingerichtetem Studium: Eingabe `studiumEingerichtet` in `zulassung`.
* @nicht-modelliert p5/abs4: Inhalt des Ansuchens, Formvorschrift ohne genannte Rechtsfolge.
* @nicht-modelliert p5/abs6: Anforderung an die schriftliche Arbeit, Beurteilungsmaßstab.
* @nicht-modelliert p5/abs7: Lehrstoff, Katalog.
* @nicht-modelliert p5/abs8: Anforderungen des Wahlfachs durch das Kollegium.
* @nicht-modelliert p5/abs9/satz3: Zusammenwirken mit der Befreiung nach Abs 10 offen.
* @nicht-modelliert p5/abs11: Bestellung mindestens eines Prüfers, Organisation.
* @nicht-modelliert p5/abs14: Zeugnisse und deren Geltung, Formvorschrift.
* @nicht-modelliert p5/abs15: Folge des Abschlusses ohne weitere Voraussetzung.
* @nicht-modelliert p5/abs16: Verweist auf die Satzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 FHG: Studienberechtigungsprüfung (Zulassung ab 20, fünf Prüfungen, Anerkennung, Wiederholung) | `zulassung_alter_grenze`, `zusammensetzung_gdw`, `hoechstens_vier`, `antritt_erloschen_gdw`

namespace AustrianLawLean.FHG.Studienberechtigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 5 FHG lautet seit 1. Oktober 2017 so. -/
def abOktober2017 : Datum := ⟨2017, 10, 1⟩

/-- § 5 Abs 2, 3 und 12 FHG: Ist die Person am Tag `stichtag` zur Studienberechtigungsprüfung zuzulassen? Voraussetzungen: das Studium
    der Gruppe ist eingerichtet, die Zulassung wird angestrebt, das 20. Lebensjahr ist vollendet (§ 903 ABGB: mit Beginn des Geburtstags,
    **Lesart**), die Vorbildung ist nachgewiesen (Wertung), und die Zulassung für diese Gruppe ist an dieser Einrichtung nicht schon
    erloschen (`gesperrt`, Abs 12). Angenommen ist, dass die Einrichtung die Prüfung anbietet (Abs 2: ‚kann‘). Ob der Nachweis nach Abs 4 Z 2 (EU, EWR oder Personengruppe) eine weitere Voraussetzung ist, sagt Abs 3
    nicht: Ohne ihn ist das Ergebnis höchstens `offen` (**Lesart**). Ein feststehender Mangel schlägt die offene Wertung.

    @key p5/abs3 -/
def zulassung (studiumEingerichtet strebtAn gesperrt nachweisStaat : Bool) (geburt stichtag : Datum) (vorbildung : Wertung) : Wertung :=
  if stichtag.lt abOktober2017 then .offen
  else if !studiumEingerichtet || !strebtAn || gesperrt || !(AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geburt stichtag 20) then .nein
  else if nachweisStaat then vorbildung else vorbildung.und .offen

/-- Grenze der Altersvoraussetzung: am 20. Geburtstag ja, am Vortag nein. -/
theorem zulassung_alter_grenze :
    zulassung true true false true ⟨2006, 3, 15⟩ ⟨2026, 3, 15⟩ .ja = .ja ∧
    zulassung true true false true ⟨2006, 3, 15⟩ ⟨2026, 3, 14⟩ .ja = .nein ∧
    zulassung true true false true ⟨2004, 2, 29⟩ ⟨2024, 2, 29⟩ .ja = .ja ∧
    zulassung true true false true ⟨2006, 3, 15⟩ ⟨2026, 3, 15⟩ .offen = .offen ∧
    zulassung false true false true ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ .ja = .nein ∧
    zulassung true false false true ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ .ja = .nein ∧
    zulassung true true true true ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ .ja = .nein ∧
    zulassung true true false false ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ .ja = .offen ∧
    zulassung true true false false ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ .nein = .nein ∧
    zulassung true true false true ⟨1990, 1, 1⟩ ⟨2017, 9, 30⟩ .ja = .offen := by decide

/-- § 5 Abs 5 FHG: eine Arbeit, `pflicht` Pflichtfächer (zwei oder drei), `wahl` Wahlfächer (eine oder zwei), zusammen fünf.

    @key p5/abs5 -/
def zusammensetzung (pflicht wahl : Nat) : Bool :=
  (pflicht == 2 || pflicht == 3) && (wahl == 1 || wahl == 2) && 1 + pflicht + wahl == 5

/-- Genau zwei Zusammensetzungen sind möglich. -/
theorem zusammensetzung_gdw (p w : Nat) : zusammensetzung p w = true ↔ (p = 2 ∧ w = 2) ∨ (p = 3 ∧ w = 1) := by
  simp only [zusammensetzung, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq]
  omega

example : zusammensetzung 3 1 = true := (zusammensetzung_gdw 3 1).2 (Or.inr ⟨rfl, rfl⟩)
example : zusammensetzung 3 2 = false ∧ zusammensetzung 2 1 = false ∧ zusammensetzung 4 0 = false := by decide

/-- § 5 Abs 9 FHG: Darf das Kollegium eine weitere Prüfung anerkennen, wenn schon `bisher` anerkannt sind? Voraussetzungen: auf Antrag,
    an einer anerkannten Bildungseinrichtung positiv abgelegt, inhaltlich und umfangmäßig gleichwertig (Wertung), höchstens vier insgesamt.

    Satz 3 (mindestens eine Prüfung an der Einrichtung) rechnet die Funktion nicht.

    @key p5/abs9/satz1-2 -/
def anerkennung (antrag anerkannteEinrichtung positiv : Bool) (gleichwertig : Wertung) (bisher : Nat) : Wertung :=
  if !antrag || !anerkannteEinrichtung || !positiv || 4 ≤ bisher then .nein else gleichwertig

/-- Vier sind das Höchstmaß: Die fünfte Anerkennung ist ausgeschlossen, die vierte bei gleichwertiger positiver Prüfung zu gewähren. -/
theorem hoechstens_vier :
    anerkennung true true true .ja 3 = .ja ∧ anerkennung true true true .ja 4 = .nein ∧ anerkennung false true true .ja 0 = .nein ∧
    anerkennung true false true .ja 0 = .nein ∧ anerkennung true true false .ja 0 = .nein ∧
    anerkennung true true true .offen 0 = .offen ∧ anerkennung true true true .nein 0 = .nein := by decide

/-- § 5 Abs 10 FHG: Befreiung von den Wahlfächern auf Ansuchen nach Meister- oder Befähigungsprüfung.

    @key p5/abs10 -/
def befreitVomWahlfach (meisterOderBefaehigung ansuchen : Bool) : Bool := meisterOderBefaehigung && ansuchen

example : befreitVomWahlfach true true = true ∧ befreitVomWahlfach true false = false ∧ befreitVomWahlfach false true = false := by decide

/-- Der nächste Antritt zu einer Prüfung nach `negativ` negativen Beurteilungen. -/
inductive Antritt where
  | regulaer
  | kommissionell
  | erloschen
  deriving DecidableEq, Repr

/-- § 5 Abs 12 FHG: zwei Wiederholungen, die letzte kommissionell, danach erlischt die Zulassung für diese Studienrichtungsgruppe.

    @key p5/abs12 -/
def antritt (negativ : Nat) : Antritt :=
  if 3 ≤ negativ then .erloschen else if negativ == 2 then .kommissionell else .regulaer

/-- Die Zulassung ist genau nach dem dritten negativen Antritt erloschen. -/
theorem antritt_erloschen_gdw (n : Nat) : antritt n = .erloschen ↔ 3 ≤ n := by
  unfold antritt
  by_cases h : 3 ≤ n
  · simp [h]
  · by_cases h2 : n = 2
    · subst h2; decide
    · simp [h, h2]

example : antritt 0 = .regulaer ∧ antritt 1 = .regulaer ∧ antritt 2 = .kommissionell ∧ antritt 3 = .erloschen := by decide
example : antritt 3 = .erloschen := (antritt_erloschen_gdw 3).2 (by decide)

/-- § 5 Abs 13 FHG: „bestanden“, wenn keine Prüfung „nicht bestanden“ ist. `vollstaendig`: Alle fünf Prüfungen sind abgelegt, anerkannt
    oder durch Befreiung erledigt (Abs 5, 9, 10). Vorher gibt es keine Gesamtbeurteilung (`none`); `pruefungen` sind die beurteilten,
    jede „bestanden“ (`true`) oder „nicht bestanden“ (`false`, Satz 1). Mehr als fünf Prüfungen gibt es nicht (`none`, Abs 5).

    @key p5/abs13/satz1-2 -/
def gesamtbeurteilung (vollstaendig : Bool) (pruefungen : List Bool) : Option Bool :=
  if !vollstaendig || pruefungen.isEmpty || decide (5 < pruefungen.length) then none else some (pruefungen.all id)

/-- Eine einzige nicht bestandene Prüfung macht die Gesamtbeurteilung „nicht bestanden“. -/
theorem eine_negativ_reicht (l : List Bool) (h : false ∈ l) (hl : l.length ≤ 5) : gesamtbeurteilung true l = some false := by
  cases l with
  | nil => cases h
  | cons a t =>
    have : (a :: t).all id = false := by
      cases hb : (a :: t).all id with
      | false => rfl
      | true => exact absurd (List.all_eq_true.1 hb false h) (by decide)
    have h5 : ¬ 5 < (a :: t).length := by omega
    simp only [gesamtbeurteilung, List.isEmpty_cons, this, h5]
    rfl

example : gesamtbeurteilung true [true, true, false, true, true] = some false := eine_negativ_reicht _ (by decide) (by decide)
example : gesamtbeurteilung true [true, true, true, true, true] = some true ∧ gesamtbeurteilung true [] = none ∧
    gesamtbeurteilung false [true] = none ∧ gesamtbeurteilung true [true, true, true, true, true, true] = none := by decide

end AustrianLawLean.FHG.Studienberechtigung
