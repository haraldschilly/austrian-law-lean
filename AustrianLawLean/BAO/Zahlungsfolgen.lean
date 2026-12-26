import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Datum

/-! # Überweisung, Verspätungszuschlag und Anspruchszinsen (§§ 135, 135a, 204, 205, 211 BAO)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, BAO § 135 (NOR40043933), § 135a (NOR40104659), § 204 (NOR40246305), § 205 (NOR40246307), § 211 (NOR40274683).

§ 135 Satz 1 BAO (Auszug): „Abgabepflichtigen, die die Frist zur Einreichung einer Abgabenerklärung nicht wahren, kann die Abgabenbehörde einen Zuschlag bis zu 10 Prozent der festgesetzten Abgabe (Verspätungszuschlag) auferlegen, wenn die Verspätung nicht entschuldbar ist“

§ 211 Abs 2 BAO: „Erfolgt in den Fällen des Abs. 1 Z 1 die Gutschrift auf dem Konto der empfangsberechtigten Kasse zwar verspätet, aber noch innerhalb von drei Tagen nach Ablauf der zur Entrichtung einer Abgabe zustehenden Frist, so bleibt die Verspätung ohne Rechtsfolgen; in den Lauf der dreitägigen Frist sind Samstage, Sonntage, gesetzliche Feiertage, der Karfreitag und der 24. Dezember nicht einzurechnen.“

## Was das Modul rechnet

Drei getrennte Prüfungen, jede für einen einzelnen Zeitraum mit gleichbleibenden Größen:

* die Einstufung einer Überweisung nach § 211 Abs 1 Z 1 und Abs 2 (`Zahlungsfolgen.entrichtung`): rechtzeitig, innerhalb der Dreitagesfrist oder verspätet. Die Dreitagesfrist verschiebt keine Fälligkeit; die Tage zählen über `BAO.Fristen` mit dem Kalender des Aufrufers.
* der Rahmen des Verspätungszuschlags nach §§ 135 und 135a (`Zahlungsfolgen.zuschlag`), nur als rechnerische Obergrenze vor der Rundung, keine Festsetzung.
* die Anspruchszinsen für Einkommen- und Körperschaftsteuer nach § 205 (`Zahlungsfolgen.zinsen`) mit der Zinsbasis aus den Anzahlungen (`Zahlungsfolgen.basis`, `Zahlungsfolgen.gutschriftBasis`).

## Rechtsprechung

VwGH Ra 2025/15/0042 (ECLI:AT:VWGH:2026:RA2025150042.L00) zur Bedeutung entrichteter Anzahlungen; der Rechtssatz liegt nicht im Zwischenspeicher und wurde nicht gelesen. Die Ermessensentscheidung beim Zuschlag bleibt der Behörde vorbehalten.

## Befunde

* **Annahme** (`Zahlungsfolgen.zinsen`) — BAO § 205 Abs 1 und 2. Das Modell rechnet nur Einkommen- und Körperschaftsteuer; für jede andere Abgabe sagt es ‚keine Anspruchszinsen‘ (`nichtEStKSt`). Ein Bescheid vor dem 1. Oktober des Folgejahres ergibt keinen Zinszeitraum (`keinZinszeitraum`), nicht den Betrag null. Der Beginn gilt einschließlich, die Bekanntgabe ausschließlich; das ist eine Lesart der Tageszählung. Nur ein gleichbleibender Zinssatz je Rechnung: Bei Satzwechsel ist die Zeitreihe getrennt zu prüfen.
* **Annahme** (`Zahlungsfolgen.basis`) — BAO § 205 Abs 3 Satz 4 und Abs 4. Entrichtete Anzahlungen werden höchstens im Ausmaß der Nachforderung verrechnet; die Kürzung auf null ist deshalb Rechtsfolge, kein Rechenfehler. Wechselnde Anzahlungen und die Rückwirkung verminderter Anzahlungen (Abs 3 Satz 3) sind getrennt zu prüfen.
* **Annahme** (`Zahlungsfolgen.gutschriftBasis`) — BAO § 205 Abs 5. Bei Gutschriften ist nur die bereits saldierte Überzahlung anzusetzen. Eine Überzahlung über die Vorschreibung hinaus ist offen (`ueberzahlungOffen`).
* **Annahme** (`Zahlungsfolgen.entrichtung`) — BAO § 211 Abs 1 Z 1 und Abs 2. Nur Überweisung. Das Fristende ist der tatsächlich letzte Tag; fällt es auf einen freien Tag, ist die Eingabe unstimmig. Der Kalender muss die Jahre bis zum angegebenen Jahr vollständig kennen.
* **Lesart** (`Zahlungsfolgen.zuschlag`) — BAO §§ 135 und 135a. Bei Bundesabgaben von 499,95 bis 499,99 Euro und bei Landes- und Gemeindeabgaben von 5 bis 9 Cent bleibt offen, ob die Rundung nach § 204 Abs 1 die Zehnprozentgrenze nach § 135 überschreiten darf. Im zweiten Fall entfällt nach § 135a die Mindesthöhe von 50 Euro. Erst durch Aufrunden entsteht ein voller Cent. Das Ergebnis heißt dort ‚offen‘.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 110 Mutanten, 101 gültig, 98 getötet, 3 überlebt, 9 ungültig (Fehler in einer Definition).
* Die 3 Überlebenden sind gleichwertig: Die Konstante 182 im Tageszinssatz mit 181 oder 183 (der Zähler 100 mal Satz plus 182 lässt immer den Rest 2 modulo 5, der Quotient durch 365 ändert sich nie) und die Untergrenze 1999 statt 2000 beim Fristjahr (vor 2000 beginnt die Tageszählung nicht; das Fristende wird dort nicht als tatsächlich letzter Tag erkannt, das Ergebnis bleibt ‚unstimmig‘).
* Sätze ohne brechenden Mutanten: `respiro_nur_innerhalb_dreier_tage` und `rechtzeitig_nur_bis_zur_frist`; ihre Beweise folgen der Struktur von `entrichtung`, die Mutanten der Einstufung töten die Beispiele.


## Nicht modelliert

* Andere Zahlungswege als die Überweisung, spätere Änderungen der Zahlungs- oder Zinsgrößen, Antragsverfahren (Herabsetzung nach § 205 Abs 6) und das Ermessen beim Zuschlag selbst.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10003940/p204/abs2-3: Selbstberechnung und Abzugsteuern sind hier nicht gerechnet; die Zinsen rechnen mit festgesetzten Beträgen.
@nicht-modelliert 10003940/p205/abs1/satz2: Die sinngemäße Geltung für Aufhebungen, Bescheide ohne Veranlagung und Rückzahlungsbescheide wird nicht gerechnet.
@nicht-modelliert 10003940/p205/abs1/lita: Aufhebungen sind nicht modelliert.
@nicht-modelliert 10003940/p205/abs1/litb: Bescheide, die aussprechen, dass eine Veranlagung unterbleibt, sind nicht modelliert.
@nicht-modelliert 10003940/p205/abs1/litc: Rückzahlungsbescheide sind nicht modelliert.
@nicht-modelliert 10003940/p205/abs3/satz1: Die Bekanntgabe der Anzahlung ist Eingabe (Betrag bekannt gegebener Anzahlungen).
@nicht-modelliert 10003940/p205/abs3/satz2: Die Fälligkeit bekannt gegebener Anzahlungen für die Verrechnung ist nicht modelliert.
@nicht-modelliert 10003940/p205/abs3/satz3: Die Rückwirkung verminderter Anzahlungen wird nicht gerechnet; bei wechselnden Anzahlungen ist die Zeitreihe getrennt zu prüfen.
@nicht-modelliert 10003940/p205/abs3/satz5: Die Gutschrift nicht verrechneter Anzahlungen wird nicht gerechnet.
@nicht-modelliert 10003940/p205/abs3/satz6: Die Gutschrift nach Ablauf der 48 Monate wird nicht gerechnet.
@nicht-modelliert 10003940/p205/abs5/satz2: Gutschriften bei Abzugsteuern sind nicht modelliert.
@nicht-modelliert 10003940/p205/abs6/satz1: Der Antrag auf Herabsetzung ist ein eigenes Verfahren.
@nicht-modelliert 10003940/p205/abs6/lita: Der Antrag auf Herabsetzung ist ein eigenes Verfahren.
@nicht-modelliert 10003940/p205/abs6/litb: Der Antrag auf Herabsetzung ist ein eigenes Verfahren.
@nicht-modelliert 10003940/p211/abs1/z2-5: Nur die Überweisung (Z 1) ist modelliert; Einziehung, Erlagschein, Umbuchung und Barzahlung bleiben getrennt.
@nicht-modelliert 10003940/p211/abs3-8: Electronic-Banking, SEPA, unzulässige Entrichtungsarten, fremde Zahlung und Barzahlungsgrenze sind keine Rechenregeln dieser Einstufung.
-/
-- Modultabelle: Überweisung, Verspätungszuschlag und Anspruchszinsen | `respiro_nur_innerhalb_dreier_tage`, `rechtzeitig_nur_bis_zur_frist`, `ermessen_nur_ab_mindesthoehe`, `mindestbetrag_bund_ab_50_euro`, `unbezahlte_anzahlung_mindert_nicht`, `basis_nie_ueber_differenz`, `zinsen_nur_est_kst`, `kein_zinszeitraum_vor_oktober`, `zinsen_hoechstens_48_monate`, `zinsen_ab_50_euro`, `gutschrift_nie_ueber_differenz`

namespace AustrianLawLean.BAO.Zahlungsfolgen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)

/-! ## Entrichtung durch Überweisung (§ 211 Abs 1 Z 1 und Abs 2) -/

/-- Der nächste Tag nach `d`, der nicht Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag oder 24. Dezember ist (`BAO.Fristen.fristEnde`
    mit einer Frist von einem Tag). -/
def naechsterTag (k : Kalender) (d : Datum) : Datum :=
  Datum.ofTag (BAO.Fristen.fristEnde k (.tage 1) d)

/-- Das Ende der Dreitagesfrist nach Fristablauf: dreimal der nächste Tag ohne Samstage, Sonntage, Feiertage, Karfreitag und 24. Dezember.
    Der Kalender `k` muss die Jahre bis `bis` kennen; sonst `none` (der Kalender weiß dort nichts von Feiertagen).
    @key 10003940/p211/abs2 -/
def respiroEnde (k : Kalender) (bis : Nat) (frist : Datum) : Option Datum :=
  let r := naechsterTag k (naechsterTag k (naechsterTag k frist))
  if r.jahr ≤ bis then some r else none

/-- Wie die Überweisung einzustufen ist. -/
inductive Zahlung where
  | rechtzeitig | respiro | verspaetet
  deriving DecidableEq, Repr

/-- Das Ergebnis: der Tag der Entrichtung (der Gutschriftstag) mit der Einstufung, eine unstimmige Eingabe (ungültiges Datum, Jahr vor 2000 oder
    ein Fristende, das selbst auf einen freien Tag fällt) oder ein Kalender, der die Jahre nicht kennt. -/
inductive Entrichtung where
  | am (tag : Datum) (z : Zahlung)
  | eingabeUnstimmig
  | kalenderOffen
  deriving DecidableEq, Repr

/-- Überweisung auf das Konto der Kasse: Die Abgabe gilt am Tag der Gutschrift als entrichtet; liegt die Gutschrift nach dem Fristende, aber
    innerhalb von drei Tagen danach, bleibt die Verspätung ohne Rechtsfolgen (Respirofrist), die Entrichtung bleibt am Gutschriftstag.
    Das Fristende `frist` ist der tatsächlich letzte Tag der Frist.
    @key 10003940/p211/abs1/satz1, 10003940/p211/abs1/z1 -/
def entrichtung (k : Kalender) (bis : Nat) (frist gutschrift : Datum) : Entrichtung :=
  if !(frist.gueltig && gutschrift.gueltig && decide (2000 ≤ frist.jahr ∧ 2000 ≤ gutschrift.jahr)) then .eingabeUnstimmig
  else if bis < frist.jahr then .kalenderOffen
  else if BAO.Fristen.fristEnde k (.tage 0) frist ≠ frist.toTag then .eingabeUnstimmig
  else if gutschrift.le frist then .am gutschrift .rechtzeitig
  else match respiroEnde k bis frist with
    | none => .kalenderOffen
    | some r => .am gutschrift (if gutschrift.le r then .respiro else .verspaetet)

/-- Innerhalb der Respirofrist heißt: nach dem Fristende und nicht nach dem Ende der drei Tage. -/
theorem respiro_nur_innerhalb_dreier_tage (k : Kalender) (bis : Nat) (f g d : Datum)
    (h : entrichtung k bis f g = .am d .respiro) :
    d = g ∧ g.le f = false ∧ ∃ r, respiroEnde k bis f = some r ∧ g.le r = true := by
  unfold entrichtung at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · cases h
        · rename_i _ _ _ hle
          split at h
          · cases h
          · rename_i r hr
            split at h
            · rename_i hgr
              cases h
              exact ⟨rfl, by simpa using hle, r, hr, hgr⟩
            · cases h

/-- ‚Rechtzeitig‘ heißt: nicht nach dem Fristende. -/
theorem rechtzeitig_nur_bis_zur_frist (k : Kalender) (bis : Nat) (f g d : Datum)
    (h : entrichtung k bis f g = .am d .rechtzeitig) : g.le f = true := by
  unfold entrichtung at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · assumption
        · split at h
          · cases h
          · split at h <;> cases h

/-! ## Verspätungszuschlag (§§ 135, 135a) -/

/-- Wessen Abgabe es ist: eine Bundesabgabe (§ 135 Satz 3, Mindestzuschlag 50 Euro) oder eine Landes- und Gemeindeabgabe (§ 135a:
    kein Mindestzuschlag). -/
inductive Ebene where | bund | landOderGemeinde
  deriving DecidableEq, Repr

/-- Der Rahmen des Zuschlags in Zehntelcent oder warum es keinen gibt. -/
inductive Rahmen where
  | ausgeschlossen | offen | ermessen (maxZehntelcent : Nat)
  deriving Repr, DecidableEq

/-- Die Abgabe in Cent, ab der 10 Prozent nach der Rundung auf volle Cent die Mindesthöhe erreichen können (Bund: 499,95 Euro,
    sonst 5 Cent). Darunter ist kein Zuschlag festzusetzen. -/
def rundungsfallAb (e : Ebene) : Nat :=
  match e with
  | .bund => 49995
  | .landOderGemeinde => 5

/-- Die Abgabe in Cent, ab der 10 Prozent ohne Rundung die Mindesthöhe erreichen (Bund: 500 Euro, sonst 10 Cent). Zwischen
    `rundungsfallAb` und dieser Grenze bleibt offen, ob die Rundung die Zehnprozentgrenze überschreiten darf. -/
def mindestAbgabe (e : Ebene) : Nat :=
  match e with
  | .bund => 50000
  | .landOderGemeinde => 10

/-- Der Rahmen des Verspätungszuschlags: nur bei Verspätung, nur wenn sie nicht entschuldbar ist (`none`: noch nicht beurteilt) und nur,
    wenn der Zuschlag mindestens die Mindesthöhe erreichen kann. Rechnerische Obergrenze vor Rundung (10 Prozent der Abgabe in
    Zehntelcent), keine Festsetzung.
    @key 10003940/p135/t1/satz1, 10003940/p135/t1/satz3, 10003940/p135a/t1 -/
def zuschlag (e : Ebene) (spaet : Bool) (entschuldbar : Option Bool) (abgabeCent : Nat) : Rahmen :=
  if !spaet || abgabeCent < rundungsfallAb e then .ausgeschlossen else match entschuldbar with
  | none => .offen
  | some true => .ausgeschlossen
  | some false => if abgabeCent < mindestAbgabe e then .offen else .ermessen abgabeCent

/-- Ob ein vorgeschlagener Zuschlag in Cent festgesetzt werden darf: bei Bundesabgaben ab 50 Euro, sonst ab einem Cent. -/
def mindestbetrag (e : Ebene) (vorschlagCent : Nat) : Bool :=
  vorschlagCent > 0 && (e == .landOderGemeinde || decide (5000 ≤ vorschlagCent))

/-- Ein Ermessensrahmen besteht nur bei Verspätung, ohne Entschuldigung und ab der Mindesthöhe der Abgabe. -/
theorem ermessen_nur_ab_mindesthoehe (e : Ebene) (spaet : Bool) (en : Option Bool) (a m : Nat)
    (h : zuschlag e spaet en a = .ermessen m) :
    spaet = true ∧ en = some false ∧ m = a ∧ mindestAbgabe e ≤ a := by
  unfold zuschlag at h
  split at h
  · cases h
  · rename_i hn
    split at h
    · cases h
    · cases h
    · split at h
      · cases h
      · rename_i hge
        cases h
        refine ⟨?_, rfl, rfl, by omega⟩
        cases spaet <;> simp_all

/-- Bei Bundesabgaben darf ein Zuschlag nur festgesetzt werden, wenn er 50 Euro erreicht; bei Landes- und Gemeindeabgaben genügt ein Cent. -/
theorem mindestbetrag_bund_ab_50_euro (v : Nat) :
    (mindestbetrag .bund v = true ↔ 5000 ≤ v) ∧ (mindestbetrag .landOderGemeinde v = true ↔ 0 < v) := by
  simp only [mindestbetrag]
  constructor <;> simp <;> omega

/-! ## Anspruchszinsen (§ 205) -/

/-- Die Abgabenart: nur Einkommen- und Körperschaftsteuer lösen Anspruchszinsen aus. -/
inductive Abgabenart where | einkommensteuer | koerperschaftsteuer | andere
  deriving DecidableEq, Repr

/-- Die Richtung der Differenz: eine Nachforderung mit bekannt gegebenen und davon entrichteten Anzahlungen, oder eine Gutschrift mit dem
    entrichteten Teil. -/
inductive Richtung where
  | nachforderung (bekannt bezahlt : Nat)
  /-- Bereits saldierter entrichteter Teil der Differenz, keine Bruttozahlung. -/
  | gutschrift (entrichteterTeil : Nat)
  deriving Repr, DecidableEq

/-- Die Zinsbasis in Cent. Nachforderung: Die Differenz, vermindert um die entrichteten Anzahlungen (nicht über die bekannt gegebenen
    hinaus); mehr als die Nachforderung wird nicht verrechnet, die Basis wird dann null (§ 205 Abs 3 Satz 4). Gutschrift: nur der
    entrichtete Teil der Differenz (Abs 5).
    @key 10003940/p205/abs3/satz4, 10003940/p205/abs4/satz1, 10003940/p205/abs4/satz2, 10003940/p205/abs5/satz1 -/
def basis (differenz : Nat) : Richtung → Nat
  | .nachforderung b p => differenz - min b p
  | .gutschrift n => min differenz n

/-- Die Basis liegt nie über der Differenz. -/
theorem basis_nie_ueber_differenz (d : Nat) (r : Richtung) : basis d r ≤ d := by
  cases r <;> simp [basis] <;> omega

/-- Eine nur bekannt gegebene, nicht entrichtete Anzahlung mindert die Zinsbasis nicht (§ 205 Abs 4 Satz 2). -/
theorem unbezahlte_anzahlung_mindert_nicht (d b : Nat) : basis d (.nachforderung b 0) = d := by
  simp [basis]

/-- Die Basis einer Gutschrift im einfachen Vorauszahlungsfall ohne weitere Verrechnungen. -/
inductive Gutschrift where
  | cent (n : Nat)
  | nachforderungStattGutschrift
  | ueberzahlungOffen
  deriving DecidableEq, Repr

/-- Die Zinsbasis einer Gutschrift aus Vorauszahlungen in Cent: Die Differenz zu Gunsten ist die Vorschreibung abzüglich der Festsetzung; verzinst
    wird nur der Teil, den die Entrichtung über die Festsetzung hinaus deckt (§ 205 Abs 5 Satz 1). Ist die Festsetzung höher als die
    Vorschreibung, liegt eine Nachforderung vor; ist mehr entrichtet als vorgeschrieben (freiwillige Überzahlung), bleibt der Fall offen. -/
def gutschriftBasis (vorgeschrieben entrichtet festgesetzt : Nat) : Gutschrift :=
  if vorgeschrieben < festgesetzt then .nachforderungStattGutschrift
  else if vorgeschrieben < entrichtet then .ueberzahlungOffen
  else .cent (basis (vorgeschrieben - festgesetzt) (.gutschrift (entrichtet - festgesetzt)))

/-- Die Basis einer Gutschrift liegt nie über der Differenz zu Gunsten. -/
theorem gutschrift_nie_ueber_differenz (v e f n : Nat) (h : gutschriftBasis v e f = .cent n) : n ≤ v - f := by
  unfold gutschriftBasis at h
  split at h
  · cases h
  · split at h
    · cases h
    · cases h
      exact basis_nie_ueber_differenz _ _

/-- Das Ergebnis: der Betrag in Cent, der unter 50 Euro nicht festzusetzende Betrag, kein Zinszeitraum, eine andere Abgabe, ein offener
    Zinssatz oder eine unstimmige Eingabe. -/
inductive Anspruchszinsen where
  | betragCent (cent : Nat)
  | nichtFestzusetzen
  | keinZinszeitraum
  | nichtEStKSt
  | satzOffen
  | eingabeUnstimmig
  deriving DecidableEq, Repr

/-- Die Anspruchszinsen für die Differenz eines Bescheids über die Abgabe des Jahres `jahr`: ab 1. Oktober des Folgejahres bis zur
    Bekanntgabe des Bescheids, höchstens 48 Monate, zu 2 Prozent über dem Basiszinssatz. Der Basiszinssatz `bp` in Basispunkten ist
    Eingabe und gilt für den ganzen Zeitraum (kein Satzwechsel). Beginn einschließlich, Bekanntgabe ausschließlich (Lesart der
    Tageszählung); Tageszinssatz in Hundertstel eines Promille auf vier Stellen gerundet; Endsumme in Cent kaufmännisch gerundet; unter 50 Euro
    nicht festzusetzen. Die Richtung bestimmt die Zinsbasis (`basis`). Ein Gesamtsatz unter null bleibt offen.
    @key 10003940/p205/abs1/satz1, 10003940/p205/abs2/satz1, 10003940/p205/abs2/satz2, 10003940/p205/abs2/satz3, 10003940/p204/abs1, 10003940/p204/abs4 -/
def zinsen (art : Abgabenart) (jahr : Nat) (bescheid : Datum) (bp : Int) (differenz : Nat) (r : Richtung) : Anspruchszinsen :=
  if art == .andere then .nichtEStKSt
  else if !(bescheid.gueltig && decide (2000 ≤ jahr)) then .eingabeUnstimmig
  else if bp < -200 then .satzOffen
  else
    let start : Datum := ⟨jahr + 1, 10, 1⟩
    if bescheid.toTag ≤ start.toTag then .keinZinszeitraum
    else
      let tage := min bescheid.toTag (start.plusMonate 48).toTag - start.toTag
      let satz := ((bp + 200).toNat * 100 + 182) / 365
      let cent := (basis differenz r * satz * tage + 500000) / 1000000
      if cent < 5000 then .nichtFestzusetzen else .betragCent cent

/-- Anspruchszinsen gibt es nur bei Einkommen- und Körperschaftsteuer. -/
theorem zinsen_nur_est_kst (a : Abgabenart) (j : Nat) (b : Datum) (bp : Int) (d : Nat) (r : Richtung) (c : Nat)
    (h : zinsen a j b bp d r = .betragCent c) : a ≠ .andere := by
  intro ha
  subst ha
  simp [zinsen] at h

/-- Liegt die Bekanntgabe nicht nach dem 1. Oktober des Folgejahres, gibt es keinen Zinszeitraum (und nicht den Betrag null). -/
theorem kein_zinszeitraum_vor_oktober (a : Abgabenart) (j : Nat) (b : Datum) (bp : Int) (d : Nat) (r : Richtung)
    (ha : a ≠ .andere) (hg : b.gueltig = true) (hj : 2000 ≤ j) (hs : -200 ≤ bp)
    (h : b.toTag ≤ (Datum.mk (j + 1) 10 1).toTag) : zinsen a j b bp d r = .keinZinszeitraum := by
  have h1 : (a == .andere) = false := by cases a <;> simp_all
  have h2 : (b.gueltig && decide (2000 ≤ j)) = true := by simp [hg, hj]
  have h3 : ¬ bp < -200 := by omega
  simp [zinsen, h1, h2, h3, h]

/-- Nach 48 Monaten wachsen die Zinsen nicht mehr: Zwei Bescheide, die beide nach dem Ende von 48 Monaten ab dem 1. Oktober des Folgejahres
    bekannt gegeben werden, haben dieselben Zinsen. -/
theorem zinsen_hoechstens_48_monate (a : Abgabenart) (j : Nat) (b1 b2 : Datum) (bp : Int) (d : Nat) (r : Richtung)
    (hg1 : b1.gueltig = true) (hg2 : b2.gueltig = true)
    (h1 : ((Datum.mk (j + 1) 10 1).plusMonate 48).toTag ≤ b1.toTag)
    (h2 : ((Datum.mk (j + 1) 10 1).plusMonate 48).toTag ≤ b2.toTag)
    (hs : (Datum.mk (j + 1) 10 1).toTag < ((Datum.mk (j + 1) 10 1).plusMonate 48).toTag) :
    zinsen a j b1 bp d r = zinsen a j b2 bp d r := by
  have e1 : min b1.toTag ((Datum.mk (j + 1) 10 1).plusMonate 48).toTag = ((Datum.mk (j + 1) 10 1).plusMonate 48).toTag :=
    Nat.min_eq_right h1
  have e2 : min b2.toTag ((Datum.mk (j + 1) 10 1).plusMonate 48).toTag = ((Datum.mk (j + 1) 10 1).plusMonate 48).toTag :=
    Nat.min_eq_right h2
  have n1 : ¬ b1.toTag ≤ (Datum.mk (j + 1) 10 1).toTag := by omega
  have n2 : ¬ b2.toTag ≤ (Datum.mk (j + 1) 10 1).toTag := by omega
  simp [zinsen, hg1, hg2, n1, n2, e1, e2]

/-- Ein ausgegebener Betrag erreicht 50 Euro (§ 205 Abs 2 Satz 2). -/
theorem zinsen_ab_50_euro (a : Abgabenart) (j : Nat) (b : Datum) (bp : Int) (d : Nat) (r : Richtung) (c : Nat)
    (h : zinsen a j b bp d r = .betragCent c) : 5000 ≤ c := by
  unfold zinsen at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · dsimp only at h
        split at h
        · cases h
        · split at h
          · cases h
          · rename_i hc
            cases h
            omega

/-! ## Beispiele -/

/-- Die Überweisung: Fristende Mittwoch, 23. Dezember 2026. Die Gutschrift am selben Tag ist rechtzeitig; der 24. Dezember, der 25. und
    26. (Feiertage), der 27. (Sonntag) sind frei, die drei zählenden Tage sind der 28., 29. und 30. Dezember; am 31. ist die Frist
    verspätet. Ein Fristende auf einen freien Tag, ein ungültiges Datum und ein Jahr, das der Kalender nicht kennt. -/
example :
    entrichtung kalender2026 2027 ⟨2026, 12, 23⟩ ⟨2026, 12, 23⟩ = .am ⟨2026, 12, 23⟩ .rechtzeitig ∧
    entrichtung kalender2026 2027 ⟨2026, 12, 23⟩ ⟨2026, 12, 28⟩ = .am ⟨2026, 12, 28⟩ .respiro ∧
    entrichtung kalender2026 2027 ⟨2026, 12, 23⟩ ⟨2026, 12, 30⟩ = .am ⟨2026, 12, 30⟩ .respiro ∧
    entrichtung kalender2026 2027 ⟨2026, 12, 23⟩ ⟨2026, 12, 31⟩ = .am ⟨2026, 12, 31⟩ .verspaetet ∧
    entrichtung kalender2026 2027 ⟨2026, 12, 24⟩ ⟨2026, 12, 28⟩ = .eingabeUnstimmig ∧
    entrichtung kalender2026 2027 ⟨2026, 12, 23⟩ ⟨2026, 2, 30⟩ = .eingabeUnstimmig ∧
    entrichtung kalender2026 2027 ⟨2028, 12, 22⟩ ⟨2028, 12, 22⟩ = .kalenderOffen := by
  decide +kernel

/-- Die Dreitagesfrist über das Wochenende: Fristende Freitag, 4. Dezember 2026. Samstag und Sonntag zählen nicht, der 8. Dezember (Dienstag)
    ist Feiertag: Die drei Tage sind Montag, 7., Mittwoch, 9., und Donnerstag, 10. Dezember. -/
example : respiroEnde kalender2026 2027 ⟨2026, 12, 4⟩ = some ⟨2026, 12, 10⟩ ∧
    respiroEnde kalender2026 2027 ⟨2026, 12, 23⟩ = some ⟨2026, 12, 30⟩ ∧
    respiroEnde kalender2026 2026 ⟨2026, 12, 30⟩ = none := by
  decide +kernel

/-- Der Zuschlag an den Grenzen: Bund 499,94 Euro ausgeschlossen, ab 499,95 offen, ab 500 Euro der Rahmen; Land oder Gemeinde: 4 Cent
    ausgeschlossen, 5 bis 9 Cent offen, ab 10 Cent der Rahmen. Entschuldbar ausgeschlossen, nicht beurteilt offen, keine Verspätung ausgeschlossen. -/
example : zuschlag .bund true (some false) 49994 = .ausgeschlossen ∧
    zuschlag .bund true (some false) 49995 = .offen ∧
    zuschlag .bund true (some false) 49999 = .offen ∧
    zuschlag .bund true (some false) 50000 = .ermessen 50000 ∧
    zuschlag .landOderGemeinde true (some false) 4 = .ausgeschlossen ∧
    zuschlag .landOderGemeinde true (some false) 5 = .offen ∧
    zuschlag .landOderGemeinde true (some false) 9 = .offen ∧
    zuschlag .landOderGemeinde true (some false) 10 = .ermessen 10 ∧
    zuschlag .landOderGemeinde true (some true) 5 = .ausgeschlossen ∧
    zuschlag .landOderGemeinde false (some false) 9 = .ausgeschlossen ∧
    zuschlag .bund true none 100000 = .offen ∧
    zuschlag .bund true (some true) 100000 = .ausgeschlossen ∧
    zuschlag .bund false none 100000 = .ausgeschlossen := by
  decide +kernel

/-- Die Mindesthöhe: Bund 49,99 Euro nicht, 50 Euro ja; Land oder Gemeinde ab einem Cent, null Cent nie. -/
example : mindestbetrag .bund 4999 = false ∧ mindestbetrag .bund 5000 = true ∧ mindestbetrag .bund 0 = false ∧
    mindestbetrag .landOderGemeinde 0 = false ∧ mindestbetrag .landOderGemeinde 1 = true := by
  decide +kernel

/-- Die Basis: Eine nicht entrichtete Anzahlung mindert nichts; eine entrichtete bis zur bekannt gegebenen Höhe; mehr als die Nachforderung
    wird nicht verrechnet. Die Basis einer Gutschrift ist der entrichtete Teil. -/
example : basis 50000 (.nachforderung 10000 0) = 50000 ∧ basis 50000 (.nachforderung 10000 10000) = 40000 ∧
    basis 50000 (.nachforderung 10000 20000) = 40000 ∧ basis 5000 (.nachforderung 10000 10000) = 0 ∧
    basis 50000 (.gutschrift 20000) = 20000 ∧ basis 50000 (.gutschrift 70000) = 50000 := by
  decide +kernel

/-- Die Gutschrift aus Vorauszahlungen: 10 000 Euro vorgeschrieben, 8 000 entrichtet, 4 000 festgesetzt: Differenz 6 000, entrichteter Teil
    4 000. Mit weniger entrichtet als festgesetzt: nichts. Eine höhere Festsetzung ist eine Nachforderung; mehr entrichtet als vorgeschrieben bleibt offen. -/
example : gutschriftBasis 1000000 800000 400000 = .cent 400000 ∧
    gutschriftBasis 1000000 300000 400000 = .cent 0 ∧
    gutschriftBasis 1000000 1000000 400000 = .cent 600000 ∧
    gutschriftBasis 1000000 1000001 400000 = .ueberzahlungOffen ∧
    gutschriftBasis 1000000 800000 1000001 = .nachforderungStattGutschrift ∧
    gutschriftBasis 1000000 800000 1000000 = .cent 0 := by
  decide +kernel

/-- Die Zinsen bei 500 000 Euro Differenz und 1,65 Prozent Basiszinssatz (165 Basispunkte): Ein Bescheid vom 20. Dezember 2025 für 2025
    (vor dem 1. Oktober 2026) oder genau am 1. Oktober 2026 ergibt keinen Zinszeitraum. Ein Tag Zinsen sind 50 Euro, mit einer
    entrichteten Anzahlung von 100 Euro weniger, also unter 50 Euro: nicht festzusetzen. Eine andere Abgabe löst keine Zinsen aus; ein
    Zinssatz unter null bleibt offen; ein ungültiges Datum und ein Jahr vor 2000 sind unstimmig. -/
example :
    zinsen .einkommensteuer 2025 ⟨2025, 12, 20⟩ 165 50000000 (.gutschrift 50000000) = .keinZinszeitraum ∧
    zinsen .koerperschaftsteuer 2025 ⟨2026, 10, 1⟩ 165 50000000 (.gutschrift 50000000) = .keinZinszeitraum ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ 165 50000000 (.nachforderung 10000 0) = .betragCent 5000 ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ 165 50000000 (.nachforderung 10000 10000) = .nichtFestzusetzen ∧
    zinsen .andere 2025 ⟨2026, 10, 2⟩ 165 50000000 (.gutschrift 50000000) = .nichtEStKSt ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ (-201) 50000000 (.gutschrift 50000000) = .satzOffen ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ (-200) 50000000 (.gutschrift 50000000) = .nichtFestzusetzen ∧
    zinsen .einkommensteuer 2025 ⟨2026, 2, 30⟩ 165 50000000 (.gutschrift 50000000) = .eingabeUnstimmig ∧
    zinsen .einkommensteuer 1999 ⟨2026, 10, 2⟩ 165 50000000 (.gutschrift 50000000) = .eingabeUnstimmig := by
  decide +kernel

/-- Nach 48 Monaten ab dem 1. Oktober 2026 (also ab dem 1. Oktober 2030) wachsen die Zinsen nicht mehr; vorher wachsen sie. -/
example :
    zinsen .einkommensteuer 2025 ⟨2030, 10, 1⟩ 165 50000000 (.gutschrift 50000000) =
      zinsen .einkommensteuer 2025 ⟨2031, 10, 1⟩ 165 50000000 (.gutschrift 50000000) ∧
    zinsen .einkommensteuer 2025 ⟨2029, 10, 1⟩ 165 50000000 (.gutschrift 50000000) ≠
      zinsen .einkommensteuer 2025 ⟨2031, 10, 1⟩ 165 50000000 (.gutschrift 50000000) := by
  decide +kernel

/-- Die Ränder der Überweisung: Jahr 2000 (der Beginn der Tageszählung) ist gültig, 1999 nicht (bei Frist und Gutschrift); ein Kalender bis 2026 genügt für das Fristende 2026, nicht für
    ein Fristende 2027; endet der Kalender vor dem Ende der Dreitagesfrist, ist das Ergebnis offen; das Ende der Dreitagesfrist im letzten Jahr des Kalenders ist noch gültig. -/
example :
    entrichtung ({} : Kalender) 2027 ⟨2000, 1, 3⟩ ⟨2000, 1, 3⟩ = .am ⟨2000, 1, 3⟩ .rechtzeitig ∧
    entrichtung ({} : Kalender) 2027 ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = .eingabeUnstimmig ∧
    entrichtung ({} : Kalender) 2027 ⟨2000, 1, 3⟩ ⟨1999, 12, 31⟩ = .eingabeUnstimmig ∧
    entrichtung kalender2026 2026 ⟨2026, 12, 23⟩ ⟨2026, 12, 23⟩ = .am ⟨2026, 12, 23⟩ .rechtzeitig ∧
    entrichtung kalender2026 2026 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ = .kalenderOffen ∧
    entrichtung kalender2026 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 4⟩ = .kalenderOffen ∧
    respiroEnde kalender2026 2027 ⟨2026, 12, 30⟩ = some ⟨2027, 1, 5⟩ ∧
    respiroEnde kalender2026 2026 ⟨2026, 12, 30⟩ = none := by
  decide +kernel

/-- Die Rechnung der Zinsen an den Rundungsrändern: Bei einem Tag und einem Tageszinssatz von 0,0001 Prozent (Gesamtsatz 0,02 Prozent, also −198 Basispunkte) ergibt die Basis
    54 800 499 999 Cent noch 54 800 Cent (der Rest fehlt einen Cent zur Aufrundung), 54 800 500 000 Cent aber 54 801 Cent; mit 54 800 499 000 beziehungsweise 54 799 530 000 Cent
    zeigt sich der Divisor. Basiszinssatz und Zuschlag von 2 Prozent: bei 1,66 Prozent beträgt der Tageszinssatz 0,0100 Prozent, bei 1,67 Prozent 0,0101 Prozent. Bei
    18 Prozent Gesamtsatz zeigt sich die Teilung durch 365 Tage. -/
example :
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ (-198) 54800499999 (.gutschrift 54800499999) = .betragCent 54800 ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ (-198) 54800500000 (.gutschrift 54800500000) = .betragCent 54801 ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ (-198) 54800499000 (.gutschrift 54800499000) = .betragCent 54800 ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ (-198) 54799530000 (.gutschrift 54799530000) = .betragCent 54800 ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ 166 500000000 (.gutschrift 500000000) = .betragCent 50000 ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 2⟩ 167 500000000 (.gutschrift 500000000) = .betragCent 50500 ∧
    zinsen .einkommensteuer 2025 ⟨2026, 10, 3⟩ 1800 50000000 (.gutschrift 50000000) = .betragCent 54800 := by
  decide +kernel

end AustrianLawLean.BAO.Zahlungsfolgen
