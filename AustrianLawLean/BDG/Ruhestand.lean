import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Bundesbeamte: Übertritt und Versetzung in den Ruhestand (§§ 13, 14, 15b, 15c BDG 1979)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979)
§ 13 (`NOR40185489`), § 14 (`NOR40220666`), § 15b (`NOR40229996`), § 15c (`NOR40269716`, in Kraft seit 1. Jänner 2026), § 243a (`NOR40269718`, Übergang zu § 15c Abs 1).
Alle fünf lauten in der Fassung vom 2. Jänner 2027 gleich; eine kundgemachte künftige Fassung gibt es nicht. Das Gehalt
und die Höhe der Pension (Pensionsgesetz 1965, Abschläge, Ruhegenuss) sind nicht Gegenstand dieses Moduls (AP 133).

Zitate:
* **§ 13 Abs 1 BDG:** „Der Beamte tritt mit Ablauf des Monats, in dem er sein 65. Lebensjahr vollendet, in den Ruhestand
  („gesetzliches Pensionsalter“).“
* **§ 13 Abs 2 BDG:** „Der zuständige Bundesminister kann den Übertritt des Beamten in den Ruhestand aufschieben, falls an
  seinem Verbleiben im Dienststand ein wichtiges dienstliches Interesse besteht. Der Aufschub darf jeweils höchstens für ein
  Jahr und insgesamt für höchstens fünf Jahre ausgesprochen werden.“
* **§ 14 Abs 1 und 2 BDG:** „Die Beamtin oder der Beamte ist von Amts wegen oder auf ihren oder seinen Antrag in den Ruhestand
  zu versetzen, wenn sie oder er dauernd dienstunfähig ist. (2) Die Beamtin oder der Beamte ist dienstunfähig, wenn sie oder er
  infolge ihrer oder seiner gesundheitlichen Verfassung ihre oder seine dienstlichen Aufgaben nicht erfüllen und ihr oder ihm im
  Wirkungsbereich ihrer oder seiner Dienstbehörde kein mindestens gleichwertiger Arbeitsplatz zugewiesen werden kann, dessen
  Aufgaben sie oder er nach ihrer oder seiner gesundheitlichen Verfassung zu erfüllen imstande ist und der ihr oder ihm mit
  Rücksicht auf ihre oder seine persönlichen, familiären und sozialen Verhältnisse billigerweise zugemutet werden kann.“
* **§ 14 Abs 4 BDG:** „Die Versetzung in den Ruhestand wird mit Ablauf jenes Monats wirksam, in dem sie rechtskräftig wird.“
* **§ 14 Abs 5 Satz 1 und 2 BDG:** „Die Ruhestandsversetzung tritt nicht ein, wenn der Beamtin oder dem Beamten spätestens mit
  dem Tag vor ihrer Wirksamkeit mit ihrer oder seiner Zustimmung für die Dauer von längstens zwölf Monaten vorübergehend ein
  anderer Arbeitsplatz zugewiesen wird, dessen Anforderungen sie oder er zu erfüllen imstande ist. Mehrere aufeinander
  folgende Zuweisungen sind zulässig, sofern sie insgesamt die Dauer von zwölf Monaten nicht überschreiten.“
* **§ 14 Abs 8 BDG:** „Die Versetzung in den Ruhestand nach Abs. 4 oder 5 tritt während einer (vorläufigen) Suspendierung
  gemäß § 112 oder einer Dienstenthebung gemäß § 40 des Heeresdisziplinargesetzes 2014 – HDG 2014, BGBl. I Nr. 2/2014 (WV),
  nicht ein.“
* **§ 15b Abs 1 BDG („Schwerarbeitspension“):** „Die Beamtin oder der Beamte kann durch schriftliche Erklärung, aus dem Dienststand
  ausscheiden zu wollen, ihre oder seine Versetzung in den Ruhestand bewirken, wenn sie oder er zum Zeitpunkt der Wirksamkeit der
  Versetzung in den Ruhestand eine nach dem vollendeten 18. Lebensjahr zurückgelegte ruhegenussfähige Gesamtdienstzeit
  (pensionswirksame Zeit bei Beamtinnen und Beamten, auf die § 1 Abs. 14 des Pensionsgesetzes 1965, BGBl. Nr. 340/1965,
  anzuwenden ist) von 504 Monaten, davon mindestens 120 Schwerarbeitsmonate innerhalb der letzten 240 Kalendermonate vor dem
  Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand, aufweist. Die Versetzung in den Ruhestand kann frühestens mit
  Ablauf des Monats in Anspruch genommen werden, in dem das 60. Lebensjahr vollendet wird.“
* **§ 15b Abs 2 Satz 1 BDG:** „Ein Schwerarbeitsmonat ist jeder Kalendermonat, in dem mindestens 15 Tage Schwerarbeit vorliegen.“
* **§ 15b Abs 4 BDG:** „Die Versetzung in den Ruhestand wird mit Ablauf des Monats wirksam, den die Beamtin oder der Beamte
  bestimmt, frühestens jedoch mit Ablauf des dritten Monats, der der Abgabe der Erklärung folgt. Hat die Beamtin oder der Beamte
  keinen oder einen früheren Zeitpunkt bestimmt, so wird die Versetzung in den Ruhestand ebenfalls mit Ablauf des dritten
  Monats wirksam, der der Abgabe der Erklärung folgt.Wurde die Anzahl der Schwerarbeitsmonate noch nicht gemäß Abs. 3
  festgestellt, wird die Versetzung in den Ruhestand erst mit Ablauf des sechsten Monats wirksam, der der Abgabe der Erklärung
  folgt.“
* **§ 15b Abs 6 Satz 1 und 2 BDG:** „Die Erklärung nach Abs. 1 kann frühestens zwölf Monate vor dem beabsichtigten
  Wirksamkeitstermin der Ruhestandsversetzung abgegeben und bis spätestens einen Monat vor ihrem Wirksamwerden widerrufen
  werden. Diese Frist erhöht sich auf drei Monate, wenn die Beamtin oder der Beamte eine Funktion oder einen Arbeitsplatz
  innehat, die oder der nach den §§ 2 bis 4 des Ausschreibungsgesetzes 1989 – AusG, BGBl. Nr. 85/1989, auszuschreiben sind.“
* **§ 15c Abs 1 BDG („Korridorpension“):** „Die Beamtin oder der Beamte kann durch schriftliche Erklärung, aus dem Dienststand
  ausscheiden zu wollen, ihre oder seine Versetzung in den Ruhestand frühestens mit Ablauf des Monats bewirken, in dem sie oder
  er ihr oder sein 63. Lebensjahr vollendet hat, wenn sie oder er zum Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand
  eine ruhegenussfähige Gesamtdienstzeit (pensionswirksame Zeit) von 504 Monaten aufweist.“
* **§ 15c Abs 2 und 3 BDG:** „§ 15b Abs. 4 bis 6 ist sinngemäß anzuwenden. (3) Die nach Abs. 1 erforderliche ruhegenussfähige
  Gesamtdienstzeit verringert sich um die Zeiten der Kindererziehung gemäß § 25a Abs. 3 und 7 Pensionsgesetz 1965, die nicht
  ruhegenussfähig sind, jedoch um höchstens sechs Monate pro Kind. Sich überlagernde Zeiten der Kindererziehung zählen für jedes
  Kind gesondert.“
* **§ 243a BDG (Einleitung):** „§ 15c Abs. 1 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, ist auf Versetzungen in den
  Ruhestand durch Erklärung, die nach Ablauf des 31. Dezember 2025 wirksam werden, so anzuwenden, dass 1. an die Stelle des vollendeten 63.
  Lebensjahres das in der rechten Spalte genannte Alter (in vollendeten Jahren und Monaten) tritt, wenn die Beamtin oder der Beamte in dem in
  der linken Spalte genannten Zeitraum geboren ist“. Die Tabelle gibt für Geburten vor dem 1. 1. 1964 ein Alter von 62 Jahren, dann je Vierteljahr
  zwei Monate mehr bis 62 Jahre und 10 Monate (Geburt 1. 1. bis 31. 3. 1965). Z 2 ersetzt die 504 Monate bei Geburt vor dem 1. 1. 1964 durch 480, dann je
  Vierteljahr um zwei Monate mehr bis 502 Monate (Geburt 1. 7. bis 30. 9. 1966).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §13" --gericht Vwgh --text` (19 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "BDG 1979 §14" --gericht Vwgh --text` (668 Treffer, die ersten zehn gelesen).
* **VwGH 2010/12/0091 (ECLI:AT:VWGH:2011:2010120091.X01):** „Der "Übertritt in den Ruhestand" infolge Erreichens der Altersgrenze
  erfolgt ebenso wie die "Versetzung in den Ruhestand durch Erklärung" bei Vorliegen der jeweils normierten Voraussetzungen,
  ohne dass es dazu eines "konstitutiven" Bescheides der Dienstbehörde bedürfte“. Das Modell rechnet deshalb den Übertritt nach
  § 13 Abs 1 und die Wirksamkeit nach den §§ 15b, 15c aus den Daten, ohne einen Bescheid vorauszusetzen.
* **VwGH Ra 2023/12/0042 (ECLI:AT:VWGH:2025:RA2023120042.L01, Stammrechtssatz):** „Im Zusammenhang mit der Beurteilung der
  Dienstunfähigkeit eines Bediensteten kommt es nicht auf einen nach Organisationsnormen gesollten Zustand an, entscheidend sind
  vielmehr die nach Maßgabe der herrschenden Weisungslage wirksam zugewiesenen Arbeitsplatzaufgaben“. Ob jemand die Aufgaben
  nicht erfüllen kann, ist Parameter des Modells (Wertung, gestützt auf Befund und Gutachten nach § 14 Abs 3).
* **VwGH 2011/12/0007 (ECLI:AT:VWGH:2012:2011120007.X04):** „Der Antrag eines im Ruhestand befindlichen Beamten auf rückwirkende
  Ruhestandsversetzung ist mangels irgendeiner Rechtsgrundlage für eine rechtsgestaltende rückwirkende Ruhestandsversetzung
  unzulässig.“ Das Modell kennt deshalb keine Versetzung mit Wirkung vor dem Monat der Rechtskraft.
* Eine Entscheidung dazu, in welchem Monat jemand sein Lebensjahr vollendet, der am Ersten eines Monats Geburtstag hat, wurde in
  der Abfrage zu § 13 nicht gefunden (siehe die Lesart unten).

## Befunde

* **Der Erste im Monat (`erster_im_monat_geht_frueher`):** Nach der Konvention des Repositories (`Grundlagen.Lebensalter`: Ein Lebensjahr ist mit
  Ablauf des Vortags des Geburtstags vollendet, VwGH 95/08/0240) liegt die Vollendung des 65. Lebensjahres bei einem Geburtstag am
  1. Juni im Mai. Wer am 1. Juni 1962 geboren ist, tritt mit Ablauf des 31. Mai 2027 in den Ruhestand, wer am 2. Juni 1962
  geboren ist, erst mit Ablauf des 30. Juni 2027. Das ist die Anwendung der Konvention auf § 13, keine Entscheidung zu § 13: **Lesart.**
* **Korridorpension (`korridor_zwei_jahre_vor_65`):** Der früheste Termin der Korridorpension (63) liegt 24 Monate vor dem
  gesetzlichen Pensionsalter und der der Schwerarbeitspension (60) 60 Monate davor, jeweils bei einem Geburtstag, der nicht am
  29. Februar liegt (Beispiele). Sie verlangt 504 Monate Gesamtdienstzeit, bei Kindererziehungszeiten bis zu 6 Monate weniger je Kind
  (`korridor_erforderliche_monate_untergrenze`).
* **Übergangstabelle (`korridor_stufen_grenzen`, AP 167):** Für Erklärungen, die ab 1. 1. 2026 wirksam werden, gilt für die Geburtsjahrgänge bis
  31. 3. 1965 (Alter) und bis 30. 9. 1966 (Dienstzeit) das Alter und die Dienstzeit der Tabelle des § 243a (`korridorAlterMonate`,
  `korridorDienstzeitMonate`), nicht 63 Jahre und 504 Monate; das Modell hatte bis AP 167 für alle Jahrgänge 63 und 504 angenommen und ist
  hier berichtigt. Wirksamkeiten vor 2026 sind nicht modelliert (`Fruehpension.fruehereFassung`).
* **Aufschub (`aufschub_zulaessig`):** Der Aufschub nach § 13 Abs 2 ist je Entscheidung höchstens zwölf Monate und insgesamt höchstens
  60 Monate zulässig (`aufschub_hoechstens_fuenf_jahre`).
* **Dienstunfähigkeit (`dienstunfaehig_nur_ohne_gleichwertigen_arbeitsplatz`):** Wer dauernd nicht leisten kann, aber auf einen
  gleichwertigen zumutbaren Arbeitsplatz wechseln kann, ist nicht dienstunfähig. Die Ruhestandsversetzung tritt während einer
  Suspendierung nie ein (`kein_ruhestand_bei_suspendierung`) und wird durch eine zugestimmte Zuweisung bis zu zwölf Monate abgewendet.
* **Wirksamkeit der Erklärung (`erklaerung_wirksam_nie_vor_drei_monaten`):** Eine Erklärung nach § 15b oder § 15c wird frühestens mit
  Ablauf des dritten Monats nach der Abgabe wirksam, bei noch nicht festgestellten Schwerarbeitsmonaten des sechsten.

**Annahmen:** Zeiten sind ganze Tage und Monate. Der Aufschub verschiebt den Übertritt um die gewährten Monate. Auf die Korridorpension
wendet das Modell die Sechs-Monats-Frist des § 15b Abs 4 Satz 3 nicht an, weil es dort keine Feststellung von Schwerarbeitsmonaten
gibt (sinngemäß, § 15c Abs 2). Das ist eine Lesart ohne Rechtsprechungsfund. Die Zwölf-Monats-Grenze für die Erklärung
(§ 15b Abs 6 Satz 1) rechnet nach Monaten (`erklaerungZuFrueh`: Wirksamkeitsmonat minus Abgabemonat über 12); sie
lässt also eine Erklärung am Ersten des Monats zu, die nach dem Tag gerechnet (zwölf Monate vor dem Monatsletzten) zu früh wäre.

## Nicht modelliert

* Die Höhe von Ruhegenuss und Abschlägen (Pensionsgesetz 1965, AP 133), die Zeiten, die zur ruhegenussfähigen Gesamtdienstzeit zählen
  (§ 15b Abs 1 verweist auf § 1 Abs 14 PG 1965), und die Verordnung der Bundesregierung, was Schwerarbeit ist (§ 15b Abs 2 Satz 2).
* Die Wahrung der Anspruchsvoraussetzungen, die zum 60. Lebensjahr oder danach erfüllt waren, bei späterer Ruhestandsversetzung
  (§ 15b Abs 1 Satz 3): Das Modell prüft die Voraussetzungen stets zum Wirksamkeitstermin; die 240-Kalendermonate-Grenze für die
  Schwerarbeitsmonate (Satz 1) ist Teil der Parameter.
* Den Widerruf der Erklärung nach § 15b Abs 6 Satz 3 und 4 (später nur mit ausdrücklicher Zustimmung der Dienstbehörde;
  bei (vorläufiger) Suspendierung jederzeit; Satz 2 ist mit `widerrufBisMonat` modelliert) und die Rechtsfolgen des § 14 Abs 5
  Satz 3 und 4 (Wirksamwerden der Ruhestandsversetzung nach Ende der Zuweisung mit dem Monatsletzten).
* Die Feststellung der Schwerarbeitsmonate mit Bescheid (§ 15b Abs 3), die Wirkung der Erklärung während einer Suspendierung
  (§ 15b Abs 5) und die Übergangsrechte für Geburtsjahrgänge vor 1954 (§ 236b) und andere Altersgrenzen älterer Beamtengruppen.
* Das wichtige dienstliche Interesse (§ 13 Abs 2), die Gutachten der Versicherungsanstalt (§ 14 Abs 3), die Beurlaubung während des
  Beschwerdeverfahrens (§ 14 Abs 7), der Dienstgeberbeitrag (§ 14 Abs 6), Heeresdisziplinargesetz.
* Ob Beamte der Länder und Gemeinden, Richter (RStDG), Lehrer (Sonderregeln) oder Berufssoldaten dieselben Grenzen haben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BDG.Ruhestand

open Grundlagen
open Grundlagen.Datum

/-- Der Monatsletzte des Monats von `d`. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, tageImMonat d.jahr d.monat⟩

/-- Der Monatsindex: Jahr mal 12 plus Monat minus 1 (für Rechnen mit Monaten). -/
def monatsindex (d : Datum) : Nat := d.jahr * 12 + d.monat - 1

/-- Der Tag, an dem das `n`-te Lebensjahr vollendet ist: der Vortag des `n`-ten Geburtstags (Konvention des
    Repositories nach VwGH 95/08/0240, siehe `Grundlagen.Lebensalter`). -/
def vollendungstag (geb : Datum) (n : Nat) : Datum := vortag (geburtstag geb n)

/-- Der Folgetag des Vortags eines gültigen Datums (ab dem Jahr 1) ist das Datum selbst. -/
theorem folgetag_vortag (d : Datum) (hd : d.gueltig = true) (hj : 0 < d.jahr) : folgetag (vortag d) = d := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at hj h1 h2 h3 h4
  unfold vortag folgetag
  by_cases ht : 1 < t
  · have hlt : t - 1 < tageImMonat j m := by omega
    simp [ht, hlt]
    omega
  · have ht1 : t = 1 := by omega
    subst ht1
    by_cases hm : 1 < m
    · have hlast : ¬ (tageImMonat j (m - 1) < tageImMonat j (m - 1)) := Nat.lt_irrefl _
      have hm12 : m - 1 < 12 := by omega
      simp [hm, hlast, hm12]
      omega
    · have hm1 : m = 1 := by omega
      subst hm1
      simp [tageImMonat]
      omega

/-- Der Tag, an dem man vollendet hat, ist der Tag, bis zu dessen Ablauf die Vollendung nach `vollendetBisAblauf` eintritt
    (für einen gültigen Geburtstag ab dem Jahr 1). -/
theorem vollendungstag_vollendet (geb : Datum) (n : Nat) (hg : (geburtstag geb n).gueltig = true)
    (hj : 0 < (geburtstag geb n).jahr) :
    vollendetBisAblauf geb (vollendungstag geb n) n = true := by
  unfold vollendetBisAblauf vollendungstag
  rw [folgetag_vortag _ hg hj]
  simp [le]

/-! ## Übertritt in den Ruhestand (§ 13 BDG) -/

/-- § 13 Abs 1: Das gesetzliche Pensionsalter. -/
def gesetzlichesPensionsalter : Nat := 65

/-- § 13 Abs 1 BDG: Der letzte Tag im Dienststand ohne Aufschub: der Monatsletzte des Monats, in dem das 65. Lebensjahr vollendet
    wird. -/
def letzterDiensttagOhneAufschub (geb : Datum) : Datum :=
  monatsletzter (vollendungstag geb gesetzlichesPensionsalter)

/-- § 13 Abs 1 und 2 BDG: Der letzte Tag im Dienststand bei einem Aufschub um `aufschubMonate` Monate (die Entscheidung des
    Ministers ist der Parameter). -/
def letzterDiensttag (geb : Datum) (aufschubMonate : Nat) : Datum :=
  monatsletzter (plusMonate (vollendungstag geb gesetzlichesPensionsalter) aufschubMonate)

/-- Status eines Beamten an einem Stichtag. -/
inductive Status where
  /-- Im Dienststand. -/
  | dienststand
  /-- Im Ruhestand. -/
  | ruhestand
  deriving DecidableEq, Repr

/-- Status am `stichtag` nach § 13 Abs 1 und 2: im Ruhestand ab dem Tag nach dem letzten Tag des Dienststands. -/
def status (geb : Datum) (aufschubMonate : Nat) (stichtag : Datum) : Status :=
  if lt (letzterDiensttag geb aufschubMonate) stichtag then .ruhestand else .dienststand

/-- § 13 Abs 2 Satz 2: Zulässigkeit der Aufschübe: jeder höchstens zwölf Monate, zusammen höchstens 60 Monate. -/
def aufschubZulaessig (einzelne : List Nat) : Bool :=
  einzelne.all (· ≤ 12) && decide (einzelne.sum ≤ 60)

/-- Befund: Der Aufschub ist je Entscheidung höchstens zwölf Monate und insgesamt höchstens fünf Jahre zulässig;
    eine Entscheidung über 13 Monate oder sechs Entscheidungen zu zwölf Monaten sind es nicht. -/
theorem aufschub_zulaessig :
    aufschubZulaessig [12, 12, 12, 12, 12] = true ∧ aufschubZulaessig [13] = false ∧
    aufschubZulaessig [12, 12, 12, 12, 12, 1] = false ∧ aufschubZulaessig [] = true := by
  decide

/-- Befund: Ist der Aufschub zulässig, so beträgt er insgesamt höchstens fünf Jahre. -/
theorem aufschub_hoechstens_fuenf_jahre (l : List Nat) (h : aufschubZulaessig l = true) : l.sum ≤ 60 := by
  unfold aufschubZulaessig at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Der Monatsletzte hat den Tag 1 des Folgemonats als Folgetag. -/
theorem folgetag_monatsletzter_tag (d : Datum) : (folgetag (monatsletzter d)).tag = 1 := by
  unfold folgetag monatsletzter
  simp only [Nat.lt_irrefl, ite_false]
  split <;> rfl

/-- Befund (**Lesart**): Wer am Ersten eines Monats geboren ist, tritt einen Monat früher in den Ruhestand als jemand, der am
    Zweiten geboren ist: Das 65. Lebensjahr ist mit Ablauf des Vortags des Geburtstags vollendet. Geburt 1. 6. 1962: letzter
    Diensttag 31. 5. 2027; Geburt 2. 6. 1962: 30. 6. 2027; Geburt 15. 5. 1962: 31. 5. 2027. -/
theorem erster_im_monat_geht_frueher :
    letzterDiensttagOhneAufschub ⟨1962, 6, 1⟩ = ⟨2027, 5, 31⟩ ∧
    letzterDiensttagOhneAufschub ⟨1962, 6, 2⟩ = ⟨2027, 6, 30⟩ ∧
    letzterDiensttagOhneAufschub ⟨1962, 5, 15⟩ = ⟨2027, 5, 31⟩ := by
  decide

/-- Beispiele: Der Status wechselt am Tag nach dem letzten Diensttag; ein Aufschub um zwölf Monate verschiebt ihn. -/
example :
    status ⟨1962, 5, 15⟩ 0 ⟨2027, 5, 31⟩ = .dienststand ∧
    status ⟨1962, 5, 15⟩ 0 ⟨2027, 6, 1⟩ = .ruhestand ∧
    status ⟨1962, 5, 15⟩ 12 ⟨2027, 6, 1⟩ = .dienststand ∧
    status ⟨1962, 5, 15⟩ 12 ⟨2028, 6, 1⟩ = .ruhestand := by
  decide

/-- Befund: Der Ruhestand beginnt immer an einem Monatsersten (der Tag nach einem Monatsletzten). -/
theorem ruhestand_beginnt_am_monatsersten (geb : Datum) (aufschub : Nat) :
    (folgetag (letzterDiensttag geb aufschub)).tag = 1 := by
  unfold letzterDiensttag
  exact folgetag_monatsletzter_tag _

/-! ## Versetzung wegen Dienstunfähigkeit (§ 14 BDG) -/

/-- Sachverhalt für die Dienstunfähigkeit (§ 14 Abs 1 und 2). -/
structure Dienstunfaehigkeit where
  /-- Die Beamtin oder der Beamte kann infolge der gesundheitlichen Verfassung die dienstlichen Aufgaben dauernd nicht
      erfüllen (Befund und Gutachten nach Abs 3). -/
  dauerndNichtErfuellbar : Bool
  /-- Es kann ein mindestens gleichwertiger Arbeitsplatz im Wirkungsbereich der Dienstbehörde zugewiesen werden, dessen
      Aufgaben nach der Gesundheit erfüllbar sind und der billigerweise zumutbar ist (Abs 2). -/
  gleichwertigerArbeitsplatzZumutbar : Bool
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 2: dauernd dienstunfähig. -/
def dienstunfaehig (d : Dienstunfaehigkeit) : Bool :=
  d.dauerndNichtErfuellbar && !d.gleichwertigerArbeitsplatzZumutbar

/-- Befund: Dienstunfähig ist nur, wer die Aufgaben dauernd nicht erfüllen kann und keinen gleichwertigen, zumutbaren
    Arbeitsplatz erhalten kann. -/
theorem dienstunfaehig_nur_ohne_gleichwertigen_arbeitsplatz (d : Dienstunfaehigkeit)
    (h : dienstunfaehig d = true) : d.gleichwertigerArbeitsplatzZumutbar = false := by
  unfold dienstunfaehig at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.2

/-- Eine vorübergehende Zuweisung eines anderen Arbeitsplatzes nach § 14 Abs 5. -/
structure Zuweisung where
  /-- Tag der Zuweisung. -/
  am : Datum
  /-- Insgesamt zugewiesene Dauer in Monaten (mehrere aufeinanderfolgende Zuweisungen zusammen). -/
  monate : Nat
  /-- Die Beamtin oder der Beamte hat zugestimmt. -/
  zugestimmt : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Ruhestandsversetzung wegen Dienstunfähigkeit. -/
inductive Ruhestandsversetzung where
  /-- Nicht dienstunfähig: keine Versetzung. -/
  | nichtDienstunfaehig
  /-- Die Versetzung ist mit Ablauf dieses Monatsletzten wirksam (Abs 4). -/
  | wirksamMitAblauf (tag : Datum)
  /-- Die Versetzung tritt wegen einer (vorläufigen) Suspendierung nicht ein (Abs 8). -/
  | nichtEingetretenSuspendiert
  /-- Sie tritt wegen einer zugestimmten Zuweisung für höchstens zwölf Monate nicht ein (Abs 5). -/
  | abgewendetDurchZuweisung
  deriving DecidableEq, Repr

/-- § 14 Abs 4, 5 und 8: Wirkung der Versetzung bei Rechtskraft am Tag `rechtskraft`. Die Zuweisung wendet die Versetzung nur ab,
    wenn sie spätestens am Tag vor der Wirksamkeit (dem Monatsletzten) erfolgt, zugestimmt ist und höchstens zwölf Monate dauert. -/
def versetzungWegenDienstunfaehigkeit (d : Dienstunfaehigkeit) (rechtskraft : Datum) (suspendiert : Bool)
    (z : Option Zuweisung) : Ruhestandsversetzung :=
  if !dienstunfaehig d then .nichtDienstunfaehig
  else if suspendiert then .nichtEingetretenSuspendiert
  else match z with
    | some zw =>
      if zw.zugestimmt && le zw.am (monatsletzter rechtskraft) && zw.monate ≤ 12 then .abgewendetDurchZuweisung
      else .wirksamMitAblauf (monatsletzter rechtskraft)
    | none => .wirksamMitAblauf (monatsletzter rechtskraft)

/-- Befund: Während einer Suspendierung tritt die Ruhestandsversetzung wegen Dienstunfähigkeit nie ein. -/
theorem kein_ruhestand_bei_suspendierung (d : Dienstunfaehigkeit) (rk : Datum) (z : Option Zuweisung)
    (h : dienstunfaehig d = true) :
    versetzungWegenDienstunfaehigkeit d rk true z = .nichtEingetretenSuspendiert := by
  simp [versetzungWegenDienstunfaehigkeit, h]

/-- Beispiele (alle vier Ausgänge): Die Rechtskraft am 10. 3. 2027 führt zur Wirkung mit Ablauf des 31. 3. 2027; eine
    zugestimmte Zuweisung am 20. 3. für zehn Monate wendet sie ab, eine für 13 Monate nicht. -/
example :
    let d : Dienstunfaehigkeit := ⟨true, false⟩
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false none = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ true none = .nichtEingetretenSuspendiert ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 20⟩, 10, true⟩) = .abgewendetDurchZuweisung ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 20⟩, 13, true⟩) = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 4, 1⟩, 6, true⟩) = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit ⟨true, true⟩ ⟨2027, 3, 10⟩ false none = .nichtDienstunfaehig := by
  decide

/-! ## Versetzung in den Ruhestand durch Erklärung (§§ 15b, 15c BDG) -/

/-- § 15b Abs 2: Ein Schwerarbeitsmonat ist ein Kalendermonat mit mindestens 15 Tagen Schwerarbeit. -/
def istSchwerarbeitsmonat (tageSchwerarbeit : Nat) : Bool := decide (15 ≤ tageSchwerarbeit)

/-- Zahl der Schwerarbeitsmonate in den letzten 240 Kalendermonaten (§ 15b Abs 1): Die Liste enthält die Tage mit
    Schwerarbeit je Kalendermonat, jüngster Monat zuerst. Nur die ersten 240 Einträge zählen. -/
def schwerarbeitsmonate (tageJeMonat : List Nat) : Nat :=
  ((tageJeMonat.take 240).filter istSchwerarbeitsmonat).length

/-- Beispiel: 14 Tage zählen nicht, 15 Tage zählen; Einträge nach dem 240. Monat zählen nicht. -/
example :
    schwerarbeitsmonate [14, 15, 31, 0, 15] = 3 ∧
    schwerarbeitsmonate (List.replicate 240 0 ++ [20, 20]) = 0 := by
  decide

/-- Ergebnis der Prüfung einer Erklärung nach § 15b oder § 15c. -/
inductive Fruehpension where
  /-- Die Voraussetzungen liegen vor; die Versetzung ist mit Ablauf dieses Monats (Monatsindex) wirksam. -/
  | wirksam (monatsindex : Nat)
  /-- Das erforderliche Lebensjahr ist zum Wirksamkeitsmonat noch nicht vollendet. -/
  | alterNochNichtErreicht
  /-- Es fehlen Monate an der Gesamtdienstzeit. -/
  | gesamtdienstzeitFehlt (fehlend : Nat)
  /-- Es fehlen Schwerarbeitsmonate (nur § 15b). -/
  | schwerarbeitFehlt (fehlend : Nat)
  /-- Die Erklärung wurde mehr als zwölf Monate vor dem Wirksamkeitstermin abgegeben (§ 15b Abs 6). -/
  | erklaerungZuFrueh
  /-- Die Versetzung würde vor dem 1. 1. 2026 wirksam; die frühere Fassung des § 15c (62 Jahre, 480 Monate) ist nicht modelliert. -/
  | fruehereFassung
  deriving DecidableEq, Repr

/-- § 15b Abs 4 (und § 15c Abs 2): Der Monat (Monatsindex), mit dessen Ablauf die Versetzung wirksam wird. `abgabe` ist der Monat
    der Abgabe, `gewuenscht` der bestimmte Monat. Frühestens der dritte Monat nach der Abgabe, bei nicht festgestellten
    Schwerarbeitsmonaten der sechste (`festgestellt = false`). -/
def wirksamMonat (abgabe : Nat) (gewuenscht : Option Nat) (festgestellt : Bool) : Nat :=
  let fruehest := abgabe + (if festgestellt then 3 else 6)
  match gewuenscht with
  | none => fruehest
  | some g => max fruehest g

/-- Befund: Eine Erklärung wird nie vor Ablauf des dritten Monats nach der Abgabe wirksam, bei noch nicht festgestellten
    Schwerarbeitsmonaten nicht vor dem sechsten. -/
theorem erklaerung_wirksam_nie_vor_drei_monaten (abgabe : Nat) (g : Option Nat) (f : Bool) :
    abgabe + 3 ≤ wirksamMonat abgabe g f ∧ (f = false → abgabe + 6 ≤ wirksamMonat abgabe g f) := by
  unfold wirksamMonat
  cases f <;> cases g <;> simp <;> omega

/-- § 15b Abs 6 Satz 2: Letzter Monat (Monatsindex), in dem die Erklärung ohne Zustimmung widerrufen werden kann: einen Monat vor
    dem Wirksamwerden, drei Monate bei einer ausschreibungspflichtigen Funktion. -/
def widerrufBisMonat (wirksam : Nat) (ausschreibungspflichtig : Bool) : Nat :=
  wirksam - (if ausschreibungspflichtig then 3 else 1)

/-- Das früheste Wirksamkeitsmonat nach dem Alter `n`: der Monat der Vollendung des `n`-ten Lebensjahres (Monatsindex). -/
def fruehestensMonat (geb : Datum) (n : Nat) : Nat := monatsindex (vollendungstag geb n)

/-- § 15b Abs 1 BDG („Schwerarbeitspension“): Prüfung der Erklärung. `gesamtdienstzeit` ist die ruhegenussfähige Gesamtdienstzeit
    nach dem 18. Lebensjahr in Monaten, `schwerarbeit` die Schwerarbeitsmonate in den letzten 240 Kalendermonaten, `abgabe` der
    Monat der Abgabe (Monatsindex) und `gewuenscht` der bestimmte Monat. -/
def schwerarbeitspension (geb : Datum) (gesamtdienstzeit schwerarbeit abgabe : Nat) (gewuenscht : Option Nat)
    (festgestellt : Bool) : Fruehpension :=
  let w := wirksamMonat abgabe gewuenscht festgestellt
  if 12 < w - abgabe then .erklaerungZuFrueh
  else if w < fruehestensMonat geb 60 then .alterNochNichtErreicht
  else if gesamtdienstzeit < 504 then .gesamtdienstzeitFehlt (504 - gesamtdienstzeit)
  else if schwerarbeit < 120 then .schwerarbeitFehlt (120 - schwerarbeit)
  else .wirksam w

/-- § 243a Z 1 BDG: Das für die Korridorpension erforderliche Lebensalter in Monaten (statt 63 Jahren = 756 Monate): 744 (62 Jahre) bei Geburt vor dem 1. 1. 1964,
    dann je Vierteljahr zwei Monate mehr (746, 748, 750, 752, 754), ab Geburt am 1. 4. 1965 756. -/
def korridorAlterMonate (geb : Datum) : Nat :=
  if lt geb ⟨1964, 1, 1⟩ then 744
  else if lt geb ⟨1964, 4, 1⟩ then 746
  else if lt geb ⟨1964, 7, 1⟩ then 748
  else if lt geb ⟨1964, 10, 1⟩ then 750
  else if lt geb ⟨1965, 1, 1⟩ then 752
  else if lt geb ⟨1965, 4, 1⟩ then 754
  else 756

/-- § 243a Z 2 BDG: Die für die Korridorpension erforderliche ruhegenussfähige Gesamtdienstzeit in Monaten (statt 504): 480 bei Geburt vor dem 1. 1. 1964,
    dann je Vierteljahr zwei Monate mehr (482 bis 502), ab Geburt am 1. 10. 1966 504. -/
def korridorDienstzeitMonate (geb : Datum) : Nat :=
  if lt geb ⟨1964, 1, 1⟩ then 480
  else if lt geb ⟨1964, 4, 1⟩ then 482
  else if lt geb ⟨1964, 7, 1⟩ then 484
  else if lt geb ⟨1964, 10, 1⟩ then 486
  else if lt geb ⟨1965, 1, 1⟩ then 488
  else if lt geb ⟨1965, 4, 1⟩ then 490
  else if lt geb ⟨1965, 7, 1⟩ then 492
  else if lt geb ⟨1965, 10, 1⟩ then 494
  else if lt geb ⟨1966, 1, 1⟩ then 496
  else if lt geb ⟨1966, 4, 1⟩ then 498
  else if lt geb ⟨1966, 7, 1⟩ then 500
  else if lt geb ⟨1966, 10, 1⟩ then 502
  else 504

/-- Befund: Die Stufen der Übergangstabelle liegen zwischen 62 Jahren und 63 Jahren (744 bis 756 Monate) und zwischen 480 und 504 Monaten. -/
theorem korridor_stufen_zwischen (geb : Datum) :
    744 ≤ korridorAlterMonate geb ∧ korridorAlterMonate geb ≤ 756 ∧
    480 ≤ korridorDienstzeitMonate geb ∧ korridorDienstzeitMonate geb ≤ 504 := by
  unfold korridorAlterMonate korridorDienstzeitMonate
  repeat' split
  all_goals omega

/-- Befund: Grenzen der Tabelle auf beiden Seiten: Der letzte Tag eines Vierteljahres gehört noch zur Stufe, der Folgetag zur nächsten. -/
theorem korridor_stufen_grenzen :
    korridorAlterMonate ⟨1963, 12, 31⟩ = 744 ∧ korridorAlterMonate ⟨1964, 1, 1⟩ = 746 ∧
    korridorAlterMonate ⟨1964, 3, 31⟩ = 746 ∧ korridorAlterMonate ⟨1964, 4, 1⟩ = 748 ∧
    korridorAlterMonate ⟨1965, 3, 31⟩ = 754 ∧ korridorAlterMonate ⟨1965, 4, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1963, 12, 31⟩ = 480 ∧ korridorDienstzeitMonate ⟨1964, 1, 1⟩ = 482 ∧
    korridorDienstzeitMonate ⟨1966, 9, 30⟩ = 502 ∧ korridorDienstzeitMonate ⟨1966, 10, 1⟩ = 504 := by
  decide

/-- Der früheste Wirksamkeitsmonat nach einem Alter in Monaten: der Monat (Monatsindex) des Tages vor dem Tag, der `m` Monate nach der Geburt dieselbe Zahl trägt. -/
def fruehestensMonatMonate (geb : Datum) (m : Nat) : Nat := monatsindex (vortag (plusMonate geb m))

/-- § 15c Abs 3 BDG: Die erforderliche Gesamtdienstzeit der Korridorpension in Monaten: der Wert der Tabelle (`korridorDienstzeitMonate`, 504 für Geburten ab 1. 10. 1966)
    weniger die nicht ruhegenussfähigen Zeiten der Kindererziehung, je Kind höchstens sechs Monate. Die Liste enthält je Kind die Monate. -/
def korridorErforderlicheMonate (geb : Datum) (kindererziehungJeKind : List Nat) : Nat :=
  korridorDienstzeitMonate geb - (kindererziehungJeKind.map (fun m => min m 6)).sum

/-- Die Summe der auf sechs begrenzten Zeiten ist höchstens sechs mal die Zahl der Kinder. -/
theorem summe_begrenzt (l : List Nat) : (l.map (fun m => min m 6)).sum ≤ 6 * l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have : min a 6 ≤ 6 := Nat.min_le_right _ _
    omega

/-- Befund: Die Korridorpension verlangt höchstens den Tabellenwert (höchstens 504 Monate), und bei `k` Kindern nie weniger als dieser Wert minus `6k`. -/
theorem korridor_erforderliche_monate_untergrenze (geb : Datum) (l : List Nat) :
    korridorDienstzeitMonate geb - 6 * l.length ≤ korridorErforderlicheMonate geb l ∧
    korridorErforderlicheMonate geb l ≤ korridorDienstzeitMonate geb ∧ korridorErforderlicheMonate geb l ≤ 504 := by
  have := summe_begrenzt l
  have h := (korridor_stufen_zwischen geb).2.2.2
  unfold korridorErforderlicheMonate
  omega

/-- § 15c Abs 1 BDG („Korridorpension“) mit § 243a: Prüfung der Erklärung (Alter und Dienstzeit nach der Tabelle, bei Geburten ab 1. 4. 1965 63 Jahre, ab 1. 10. 1966
    504 Monate, abzüglich Kindererziehung). Wirksamkeit vor dem 1. 1. 2026: frühere Fassung, nicht modelliert. -/
def korridorpension (geb : Datum) (gesamtdienstzeit abgabe : Nat) (gewuenscht : Option Nat)
    (kindererziehungJeKind : List Nat) : Fruehpension :=
  let w := wirksamMonat abgabe gewuenscht true
  if w < monatsindex ⟨2026, 1, 1⟩ then .fruehereFassung
  else if 12 < w - abgabe then .erklaerungZuFrueh
  else if w < fruehestensMonatMonate geb (korridorAlterMonate geb) then .alterNochNichtErreicht
  else if gesamtdienstzeit < korridorErforderlicheMonate geb kindererziehungJeKind then
    .gesamtdienstzeitFehlt (korridorErforderlicheMonate geb kindererziehungJeKind - gesamtdienstzeit)
  else .wirksam w

/-- Befund: Der früheste Termin der Korridorpension liegt bei Geburt ab 1. 4. 1965 (63 Jahre) 24 Monate vor dem Übertritt nach § 13 (65), der der
    Schwerarbeitspension (60) 60 Monate davor; Beispiele für verschiedene Geburtstage (nicht 29. Februar). -/
theorem korridor_zwei_jahre_vor_65 :
    fruehestensMonatMonate ⟨1965, 6, 1⟩ (korridorAlterMonate ⟨1965, 6, 1⟩) + 24 = fruehestensMonat ⟨1965, 6, 1⟩ 65 ∧
    fruehestensMonatMonate ⟨1966, 5, 15⟩ (korridorAlterMonate ⟨1966, 5, 15⟩) + 24 = fruehestensMonat ⟨1966, 5, 15⟩ 65 ∧
    fruehestensMonatMonate ⟨1967, 12, 31⟩ (korridorAlterMonate ⟨1967, 12, 31⟩) + 24 = fruehestensMonat ⟨1967, 12, 31⟩ 65 ∧
    fruehestensMonat ⟨1962, 5, 15⟩ 60 + 60 = fruehestensMonat ⟨1962, 5, 15⟩ 65 ∧
    fruehestensMonat ⟨1962, 1, 1⟩ 60 + 60 = fruehestensMonat ⟨1962, 1, 1⟩ 65 := by
  decide

/-- Beispiele (Geburt 15. 5. 1964: nach der Tabelle 62 Jahre und 4 Monate, also Vollendung im September 2026, und 484 Monate Dienstzeit; Abgabe im Juni 2026):
    Korridorpension mit 484 Monaten wirksam mit Ablauf September 2026 (dritter Monat nach Abgabe). Mit 483 Monaten fehlt einer; mit einem Kind
    und 6 Monaten Kindererziehung genügen 478. Zu früh: Abgabe im Mai 2026 lässt das Alter noch nicht erreicht (Wirksamkeit August 2026, Vollendungsmonat
    ist September). Eine Erklärung 14 Monate vor dem Wunschtermin ist zu früh; eine Wirksamkeit vor 2026 ist nicht modelliert. Geburt 31. 12. 1963: 62 Jahre
    (Dezember 2025) und 480 Monate; Geburt 10. 3. 1967: 63 Jahre und 504 Monate. -/
example :
    let jun := monatsindex ⟨2026, 6, 1⟩
    let sep := monatsindex ⟨2026, 9, 1⟩
    korridorpension ⟨1964, 5, 15⟩ 484 jun none [] = .wirksam sep ∧
    korridorpension ⟨1964, 5, 15⟩ 483 jun none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1964, 5, 15⟩ 478 jun none [6] = .wirksam sep ∧
    korridorpension ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 5, 1⟩) none [] = .alterNochNichtErreicht ∧
    korridorpension ⟨1964, 5, 15⟩ 484 jun (some (monatsindex ⟨2027, 8, 1⟩)) [] = .erklaerungZuFrueh ∧
    korridorpension ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2025, 6, 1⟩) none [] = .fruehereFassung ∧
    korridorpension ⟨1963, 12, 31⟩ 480 (monatsindex ⟨2025, 10, 1⟩) none [] = .wirksam (monatsindex ⟨2026, 1, 1⟩) ∧
    korridorpension ⟨1967, 3, 10⟩ 504 (monatsindex ⟨2029, 12, 1⟩) none [] = .wirksam (monatsindex ⟨2030, 3, 1⟩) ∧
    korridorpension ⟨1967, 3, 10⟩ 503 (monatsindex ⟨2029, 12, 1⟩) none [] = .gesamtdienstzeitFehlt 1 := by
  decide

/-- Beispiele der Schwerarbeitspension (alle Ausgänge): Geburt 15. 5. 1966, Vollendung des 60. Lebensjahres im Mai 2026;
    Abgabe im September 2026, Wirksamkeit mit Ablauf Dezember 2026 (dritter Monat nach Abgabe) bei festgestellten
    Schwerarbeitsmonaten, im März 2027 sonst. -/
example :
    let sep := monatsindex ⟨2026, 9, 1⟩
    let dez := monatsindex ⟨2026, 12, 1⟩
    let maerz := monatsindex ⟨2027, 3, 1⟩
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep none true = .wirksam dez ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep none false = .wirksam maerz ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 500 120 sep none true = .gesamtdienstzeitFehlt 4 ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 100 sep none true = .schwerarbeitFehlt 20 ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 (monatsindex ⟨2025, 11, 1⟩) none true = .alterNochNichtErreicht ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep (some (monatsindex ⟨2027, 12, 1⟩)) true = .erklaerungZuFrueh := by
  decide

end AustrianLawLean.BDG.Ruhestand
