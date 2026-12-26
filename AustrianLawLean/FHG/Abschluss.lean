import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fachhochschulgesetz: Abschluss, Noten, Bachelor- und Masterarbeit (§ 3 Abs 2 Z 6, §§ 17 und 19 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 25. Dezember 2026: § 3 (`NOR40278442`), § 17 (`NOR40225392`),
§ 19 (`NOR40225394`). Frühere Fassungen am 31. Dezember 2020: § 17 (`NOR40129981`), § 19 (`NOR40129983`).

* **§ 3 Abs 2 Z 6 FHG:** „Der Studienabschluss in einem Fachhochschul-Masterstudiengang setzt eine positiv beurteilte Masterarbeit und eine
  abschließende Gesamtprüfung voraus. In Fachhochschul-Bachelorstudiengängen sind im Rahmen von Lehrveranstaltungen eine Bachelorarbeit oder
  mehrere Bachelorarbeiten abzufassen.“ und „die abschließende Bachelorprüfung besteht aus einer Gesamtprüfung.“
* **§ 17 Abs 1 FHG:** „Die Beurteilung der Prüfungen und eigenständigen schriftlichen Arbeiten hat nach dem österreichischen Notensystem 1
  bis 5 zu erfolgen. Wenn diese Form der Beurteilung unmöglich oder unzweckmäßig ist, hat die positive Beurteilung „mit Erfolg
  teilgenommen“ oder „anerkannt“ zu lauten. Im negativen Fall gelten die Regelungen für die Wiederholung von Leistungsnachweisen für
  Lehrveranstaltungen mit immanentem Prüfungscharakter.“
* **§ 17 Abs 2 FHG** (Gesamtprüfungen): „Bestanden: für die positiv bestandene Prüfung; Mit gutem Erfolg bestanden: für eine deutlich über dem
  Durchschnitt liegende Prüfungsleistung; Mit ausgezeichnetem Erfolg bestanden: für eine herausragende Prüfungsleistung.“
* **§ 19 Abs 2 FHG:** „Die Approbation der Masterarbeit ist Voraussetzung für die Zulassung zur kommissionellen Prüfung. Eine nicht
  approbierte Masterarbeit ist zur Korrektur und Wiedervorlage innerhalb einer festzusetzenden Frist zurückzuweisen.“
* **§ 19 Abs 3 FHG:** „Die positiv beurteilte Masterarbeit ist durch Übergabe an die Bibliothek der Fachhochschule zu veröffentlichen.
  Anlässlich der Ablieferung der Master- oder Diplomarbeit ist die Verfasserin oder der Verfasser berechtigt, den Ausschluss der Benützung der
  abgelieferten Exemplare für längstens fünf Jahre nach Ablieferung zu beantragen. Dem Antrag ist stattzugeben, wenn die oder der Studierende
  glaubhaft macht, dass wichtige rechtliche oder wirtschaftliche Interessen der oder des Studierenden gefährdet sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassungen von § 3 Abs 2 Z 6, § 17 Abs 2 und § 19 gelten seit 1. Jänner 2021 (§ 26 Abs 11 FHG). `masterAbschluss`, `bachelorAbschluss`
und `sperre` haben einen Stichtag (davor `offen` bzw. `none`): Z 6 beschrieb den Abschluss davor anders (Gesamtprüfung aus Arbeit und
kommissioneller Prüfung). Bei `sperre` ist es der Tag der Ablieferung ab 1. März 2012: § 19 Abs 3 lautet seither gleich (bis auf
‚des Erhalters‘). `zulassungGesamtpruefung`, `beurteilungZulaessig` und
`gesamtnote` haben keinen: § 17 Abs 1 und § 19 Abs 2 lauten für die Masterarbeit und die Skala am 31. Dezember 2020 gleich, und die drei
Stufen des § 17 Abs 2 ebenso. Fachhochschul-Diplomstudiengänge waren bis 31. Dezember 2021 nach der früheren Fassung
abzuschließen (§ 27 Abs 17 FHG) und kommen nicht vor.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "FHG §19"` und `"FHStG §19"` bei VwGH, Justiz, VfGH und LVwG, `"FHG §17"` bei VwGH und Justiz:
jeweils 0 Treffer.

## Befunde

* **Ohne Approbation keine kommissionelle Prüfung (`ohne_approbation_nein`):** Die Approbation ist notwendig, nicht hinreichend.
* **Sperre der Masterarbeit (`sperre_grenze`):** Längstens fünf Jahre nach Ablieferung; eine beantragte Sperre bis zum fünften Jahrestag ist zulässig, einen
  Tag später nicht. Ob dann auf fünf Jahre gekürzt wird, sagt der Text nicht (Ergebnis `laengerAlsZulaessig`).
* **Glaubhaftmachung (`sperre_stattgeben_gdw`):** Stattzugeben ist, wenn die Arbeit positiv beurteilt ist (**Lesart**, siehe `sperre`), der Antrag anlässlich der Ablieferung
  kommt, die Dauer innerhalb der fünf Jahre liegt und die Gefährdung glaubhaft ist.
* **Ersatzbeurteilung (`beurteilungZulaessig`):** Wo Noten unmöglich oder unzweckmäßig sind, muss die **positive** Beurteilung „mit Erfolg
  teilgenommen“ oder „anerkannt“ lauten; für die negative nennt der Text kein Wort (`offen`).
* **Gesamtprüfung (`gesamtnote`):** Drei positive Stufen, die am Durchschnitt und an ‚herausragend‘ hängen, beide Wertungen.

## Nicht modelliert

* § 17 Abs 1 Satz 3 (im negativen Fall gelten die Regeln für immanente Lehrveranstaltungen; diese in `FHG.Antritte.immanent`).
* Die Zeugnisse (§ 17 Abs 3, 4; die Frist steht in `FHG.Pruefungen`), Sammelzeugnisse.
* Ob eine Bachelorarbeit „im Rahmen von Lehrveranstaltungen“ abgefasst ist, die Inhalte der Curricula (§ 3 Abs 2 Z 6 Satz 3) und die
  Prüfungsteile der Gesamtprüfung (§ 16 Abs 1 und 2 in `FHG.Gesamtpruefung`).
* § 19 Abs 1 (gemeinsame Bearbeitung eines Themas „ist zulässig, wenn die Leistungen … gesondert beurteilbar bleiben“): Ob die
  Bedingung auch notwendig ist, entscheidet der Wortlaut nicht; nicht modelliert.
* Die Festsetzung der Korrekturfrist nach Abs 2 (Ermessen) und die Übergabe an die Bibliothek selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 2 Z 6, §§ 17, 19 FHG: Abschlussvoraussetzungen, Noten, Sperre der Masterarbeit | `ohne_approbation_nein`, `sperre_grenze`, `sperre_stattgeben_gdw`, `gesamtnote_monoton`

namespace AustrianLawLean.FHG.Abschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- § 3 Abs 2 Z 6 Satz 1 FHG: Sind die gesetzlichen Voraussetzungen des Master-Abschlusses erfüllt? Beides ist notwendig; ob sonst alles
    erbracht ist (Curriculum), sagt Z 6 nicht (`offen`). -/
def masterAbschluss (arbeitPositiv gesamtpruefungBestanden : Bool) (stichtag : Datum) : Wertung :=
  if stichtag.lt ⟨2021, 1, 1⟩ then .offen else if arbeitPositiv && gesamtpruefungBestanden then .offen else .nein

/-- § 3 Abs 2 Z 6 Satz 2 und 3 FHG: Bachelor. Die Arbeiten sind abzufassen (der Text verlangt für den Bachelor keine „positiv beurteilte“
    Arbeit), und die Gesamtprüfung ist die Bachelorprüfung. -/
def bachelorAbschluss (arbeitAbgefasst gesamtpruefungBestanden : Bool) (stichtag : Datum) : Wertung :=
  if stichtag.lt ⟨2021, 1, 1⟩ then .offen else if arbeitAbgefasst && gesamtpruefungBestanden then .offen else .nein

/-- Fehlt eine der beiden Leistungen, gibt es keinen Abschluss (ab 2021). -/
theorem abschluss_beispiele :
    masterAbschluss false true ⟨2026, 1, 1⟩ = .nein ∧ masterAbschluss true false ⟨2026, 1, 1⟩ = .nein ∧
    masterAbschluss true true ⟨2026, 1, 1⟩ = .offen ∧ masterAbschluss false true ⟨2020, 12, 31⟩ = .offen ∧
    bachelorAbschluss false true ⟨2026, 1, 1⟩ = .nein ∧ bachelorAbschluss true false ⟨2026, 1, 1⟩ = .nein ∧
    bachelorAbschluss true true ⟨2026, 1, 1⟩ = .offen ∧ bachelorAbschluss false true ⟨2020, 12, 31⟩ = .offen := by decide

/-- § 19 Abs 2 Satz 1 FHG: Zulassung zur kommissionellen Prüfung im Masterstudium, soweit es auf die Arbeit ankommt. Ohne Approbation
    nein (Satz 2: Die Arbeit geht zur Korrektur und Wiedervorlage mit Frist zurück); mit ihr entscheidet der Rest (`offen`). -/
def zulassungGesamtpruefung (approbiert : Bool) : Wertung := if approbiert then .offen else .nein

/-- Die Approbation ist notwendig. -/
theorem ohne_approbation_nein (a : Bool) : zulassungGesamtpruefung a = .nein ↔ a = false := by
  cases a <;> decide

example : zulassungGesamtpruefung false = .nein := (ohne_approbation_nein false).2 rfl

/-- Ergebnis eines Sperrantrags. -/
inductive Sperre where
  /-- Dem Antrag ist stattzugeben. -/
  | stattgeben
  /-- § 19 Abs 3 räumt hier keinen Antrag ein (nicht anlässlich der Ablieferung). -/
  | keinAntragsrecht
  /-- Beantragte Dauer über fünf Jahre nach Ablieferung; ob gekürzt wird, sagt der Text nicht. -/
  | laengerAlsZulaessig
  /-- Gefährdung nicht glaubhaft: Die Pflicht zur Stattgabe besteht nicht. -/
  | keinAnspruchAufStattgabe
  /-- Die Glaubhaftmachung ist noch offen. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Sperre := Verfeinerbar.flach .offen

/-- Beginn der modellierten Fassung. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- § 19 Abs 3 lautet seit 1. März 2012 gleich (bis auf ‚des Erhalters‘, `NOR40129983`). -/
def abMaerz2012 : Datum := ⟨2012, 3, 1⟩

/-- § 19 Abs 3 FHG: Sperre bis zum Tag `bis`, beantragt anlässlich der Ablieferung am Tag `ablieferung`. Feststehende Ausschlüsse gehen der
    Wertung vor. **Lesart:** Die „Ablieferung“ ist die Übergabe der positiv beurteilten Arbeit nach Satz 1; Satz 2 selbst nennt die
    Beurteilung nicht, deshalb ist eine nicht positiv beurteilte Arbeit `offen` (ohne glaubhafte Gefährdung jedenfalls keine Stattgabe).
    Die Höchstdauer endet mit dem fünften Jahrestag der Ablieferung (Zeitablauf ohne Handlung, nicht verschoben, **Lesart**).
    `none`: Ablieferung vor dem 1. März 2012 oder unmögliche Eingabe (`bis` vor der Ablieferung). -/
def sperre (positivBeurteilt beiAblieferung : Bool) (ablieferung bis : Datum) (gefaehrdungGlaubhaft : Wertung) : Option Sperre :=
  if ablieferung.lt abMaerz2012 || bis.lt ablieferung then none
  else some <|
    if !beiAblieferung then .keinAntragsrecht
    else if !(bis.le (ablieferung.plusJahre 5)) then .laengerAlsZulaessig
    else match gefaehrdungGlaubhaft with
      | .ja => if positivBeurteilt then .stattgeben else .offen
      | .nein => .keinAnspruchAufStattgabe
      | .offen => .offen

/-- Höchstdauer beidseitig: Ablieferung 15. März 2026, Sperre bis 15. März 2031 zulässig, bis 16. März 2031 nicht. -/
theorem sperre_grenze :
    sperre true true ⟨2026, 3, 15⟩ ⟨2031, 3, 15⟩ .ja = some .stattgeben ∧
    sperre true true ⟨2026, 3, 15⟩ ⟨2031, 3, 16⟩ .ja = some .laengerAlsZulaessig ∧
    sperre true true ⟨2024, 2, 29⟩ ⟨2029, 2, 28⟩ .ja = some .stattgeben ∧
    sperre true true ⟨2024, 2, 29⟩ ⟨2029, 3, 1⟩ .ja = some .laengerAlsZulaessig := by decide

/-- Jeder Ausgang und der Stichtag. -/
theorem fhg_sperre_beispiele :
    sperre false true ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ .ja = some .offen ∧
    sperre false true ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ .nein = some .keinAnspruchAufStattgabe ∧
    sperre true true ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ .ja = none ∧
    sperre true false ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ .ja = some .keinAntragsrecht ∧
    sperre true true ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ .nein = some .keinAnspruchAufStattgabe ∧
    sperre true true ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ .offen = some .offen ∧
    sperre true true ⟨2012, 2, 29⟩ ⟨2013, 1, 1⟩ .ja = none ∧
    sperre true true ⟨2012, 3, 1⟩ ⟨2013, 1, 1⟩ .ja = some .stattgeben := by decide

/-- Stattzugeben ist genau dann, wenn alle vier Voraussetzungen vorliegen. -/
theorem sperre_stattgeben_gdw (p b : Bool) (a e : Datum) (g : Wertung) (ha : a.lt abMaerz2012 = false) (he : e.lt a = false) :
    sperre p b a e g = some .stattgeben ↔ p = true ∧ b = true ∧ e.le (a.plusJahre 5) = true ∧ g = .ja := by
  unfold sperre
  cases p <;> cases b <;> cases h : e.le (a.plusJahre 5) <;> cases g <;> simp [ha, he]

example : sperre true true ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ .ja = some .stattgeben :=
  (sperre_stattgeben_gdw _ _ _ _ _ (by decide) (by decide)).2 (by decide)

/-- Wird die Glaubhaftmachung entschieden, verfeinert sich das Ergebnis. -/
theorem sperre_monoton (p b : Bool) (a e : Datum) :
    Monoton (fun g => (sperre p b a e g).getD .offen) := by
  intro x y h
  show (sperre p b a e x).getD .offen = .offen ∨ (sperre p b a e x).getD .offen = (sperre p b a e y).getD .offen
  unfold sperre
  rcases h with rfl | rfl
  · cases ha : a.lt abMaerz2012 <;> cases hb : e.lt a <;> cases p <;> cases b <;> cases he : e.le (a.plusJahre 5) <;> cases y <;> simp
  · exact Or.inr rfl

/-- Eine Beurteilung nach § 17 Abs 1. -/
inductive Beurteilung where
  | note (n : Nat)
  | mitErfolgTeilgenommen
  | anerkannt
  deriving DecidableEq, Repr

/-- § 17 Abs 1 FHG: Darf die Beurteilung so lauten? `ziffernUnmoeglichOderUnzweckmaessig` ist eine Wertung. Die Noten 1 bis 5 gelten,
    solange Ziffern möglich und zweckmäßig sind; sonst muss die positive Beurteilung mit Worten lauten. Die negative Ersatzbeurteilung
    nennt der Text nicht (Note 5 dann `offen`). Die abschließende Gesamtprüfung ist nicht erfasst (Stufen des § 17 Abs 2). -/
def beurteilungZulaessig (b : Beurteilung) (ziffernUnmoeglichOderUnzweckmaessig : Wertung) : Wertung :=
  match b with
  | .note n =>
      if decide (1 ≤ n ∧ n ≤ 5) then
        if n = 5 then (if ziffernUnmoeglichOderUnzweckmaessig = .nein then .ja else .offen)
        else ziffernUnmoeglichOderUnzweckmaessig.nicht
      else .nein
  | _ => ziffernUnmoeglichOderUnzweckmaessig

/-- Notenskala beidseitig und die Ersatzbeurteilung. -/
theorem fhg_beurteilung_beispiele :
    beurteilungZulaessig (.note 1) .nein = .ja ∧ beurteilungZulaessig (.note 4) .nein = .ja ∧
    beurteilungZulaessig (.note 5) .nein = .ja ∧ beurteilungZulaessig (.note 0) .nein = .nein ∧
    beurteilungZulaessig (.note 6) .nein = .nein ∧ beurteilungZulaessig (.note 2) .ja = .nein ∧
    beurteilungZulaessig (.note 5) .ja = .offen ∧ beurteilungZulaessig .anerkannt .ja = .ja ∧
    beurteilungZulaessig .mitErfolgTeilgenommen .nein = .nein := by decide

/-- Wird die Zweckmäßigkeit entschieden, verfeinert sich das Ergebnis. -/
theorem beurteilung_monoton (b : Beurteilung) : Monoton (beurteilungZulaessig b) := by
  intro x y h
  rcases h with rfl | rfl
  · cases b with
    | note n =>
        unfold beurteilungZulaessig
        by_cases h1 : decide (1 ≤ n ∧ n ≤ 5) = true
        · by_cases h2 : n = 5
          · subst h2; cases y <;> exact Or.inl rfl
          · simp only [h1, h2, ite_true, ite_false]; cases y <;> exact Or.inl rfl
        · simp only [h1, Bool.false_eq_true, ite_false]; exact Or.inr rfl
    | mitErfolgTeilgenommen => exact Or.inl rfl
    | anerkannt => exact Or.inl rfl
  · exact Or.inr rfl

/-- Ergebnis einer Gesamtprüfung nach § 17 Abs 2. -/
inductive Gesamtnote where
  | nichtBestanden
  | bestanden
  | gutemErfolg
  | ausgezeichnetemErfolg
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Gesamtnote := Verfeinerbar.flach .offen

/-- § 17 Abs 2 FHG: Die Stufe einer Gesamtprüfung. `herausragend` und `deutlichUeberDurchschnitt` sind Wertungen; „herausragend“ genügt
    für die höchste Stufe, der Text verlangt dafür nichts weiter. -/
def gesamtnote (bestanden : Bool) (herausragend deutlichUeberDurchschnitt : Wertung) : Gesamtnote :=
  if !bestanden then .nichtBestanden
  else match herausragend, deutlichUeberDurchschnitt with
    | .ja, _ => .ausgezeichnetemErfolg
    | .nein, .ja => .gutemErfolg
    | .nein, .nein => .bestanden
    | .nein, .offen => .offen
    | .offen, _ => .offen

/-- Jeder Ausgang. -/
theorem gesamtnote_beispiele :
    gesamtnote false .ja .ja = .nichtBestanden ∧ gesamtnote true .ja .nein = .ausgezeichnetemErfolg ∧
    gesamtnote true .nein .ja = .gutemErfolg ∧ gesamtnote true .nein .nein = .bestanden ∧
    gesamtnote true .nein .offen = .offen ∧ gesamtnote true .offen .nein = .offen := by decide

/-- Werden offene Wertungen entschieden, verfeinert sich die Stufe (in jeder der beiden Wertungen). -/
theorem gesamtnote_monoton (b : Bool) (h d : Wertung) :
    Monoton (fun x => gesamtnote b x d) ∧ Monoton (fun y => gesamtnote b h y) := by
  constructor
  · intro x y hxy
    rcases hxy with rfl | rfl
    · show gesamtnote b .offen d = .offen ∨ gesamtnote b .offen d = gesamtnote b y d
      cases b <;> cases d <;> cases y <;> simp [gesamtnote]
    · exact Or.inr rfl
  · intro x y hxy
    rcases hxy with rfl | rfl
    · show gesamtnote b h .offen = .offen ∨ gesamtnote b h .offen = gesamtnote b h y
      cases b <;> cases h <;> cases y <;> simp [gesamtnote]
    · exact Or.inr rfl

example : gesamtnote true .offen .ja = .offen := by decide

end AustrianLawLean.FHG.Abschluss
