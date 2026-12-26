import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundespräsidentenwahl: Stimmabgabe im Wahllokal, Wahlkuverts und Stimmzettelvergehen (§§ 10a, 10b, 11 BPräsWG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, § 10a (`NOR40250962`), § 10b (`NOR40250972`) und § 11 (`NOR40250963`) des Bundespräsidentenwahlgesetzes
1971 (Gesetzesnummer 10000494), § 67 (`NOR40088050`) und § 70 (`NOR40250851`) der Nationalrats-Wahlordnung 1992
(Gesetzesnummer 10001199), abgerufen am 26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes
(RIS), CC BY 4.0. Die Briefwahl steht in `BPraesWG/Briefwahl.lean`, die Stimmzettel in `BPraesWG/Stimmzettel.lean`.

* § 10a Abs 1 Satz 1: „Der Wähler hat sich bei der Stimmabgabe zunächst entsprechend auszuweisen (§§ 67 und 70 Abs. 1
  NRWO).“
* § 67 Abs 3 NRWO: „Besitzt der Wähler eine Urkunde oder Bescheinigung der in Abs. 2 bezeichneten Art nicht, so ist er
  dennoch zur Abstimmung zuzulassen, wenn er der Mehrheit der Mitglieder der Wahlbehörde persönlich bekannt ist und kein
  Einspruch gemäß § 71 Abs. 1 erhoben wird.“
* § 10a Abs 2: Der Wahlkartenwähler bekommt den inliegenden Stimmzettel samt Wahlkuvert; „Hat ein Wahlkartenwähler
  diesen Stimmzettel jedoch nicht mehr zur Verfügung, so ist ihm ein neuer amtlicher Stimmzettel auszufolgen. Gleiches
  gilt für das Wahlkuvert.“
* § 10a Abs 5 Satz 1: „Ist dem Wähler beim Ausfüllen des amtlichen Stimmzettels ein Fehler unterlaufen, so ist ihm auf
  sein Verlangen ein weiterer Stimmzettel auszufolgen.“
* § 10b Abs 1 und 2: blaue Wahlkuverts, für einen zweiten Wahlgang „beige-farbene Wahlkuverts“.
* § 11 Abs 7: „Wer unbefugt amtliche Stimmzettel oder wer dem amtlichen Stimmzettel gleiche oder ähnliche Stimmzettel in
  Auftrag gibt, herstellt, vertreibt oder verteilt, begeht eine Verwaltungsübertretung und ist, wenn darin keine
  strenger zu bestrafende Handlung gelegen ist, von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 218 Euro, im
  Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen zu bestrafen.“ Die Stimmzettel können
  „für verfallen erklärt werden, ohne Rücksicht darauf, wem sie gehören.“
* § 11 Abs 8: „Der Strafe nach Abs. 7 unterliegt auch, wer unbefugt amtliche Stimmzettel, die zur Ausgabe für die Wahl
  bestimmt sind, auf irgendeine Weise kennzeichnet.“

## Geltungsbeginn

§ 28 Abs 16: § 10a Abs 2 und 7 und § 10b in der Fassung BGBl. I Nr. 7/2023 mit 1. Jänner 2024; § 28 Abs 2: § 11 Abs 7
mit 1. Jänner 2002; Abs 3: § 11 Abs 8 mit 1. Jänner 2004. `ausgabe`, `kuvertfarbe` und `verzeichnisZulaessig` antworten vor 2024, die Strafen
vor dem jeweiligen Tag nicht (`none`).

## Rechtsprechung

* **VfGH 1. 7. 2016, WI6/2016** (ECLI:AT:VFGH:2016:WI6.2016): Dass § 10a Abs 1 iVm § 67 NRWO im Wahllokal verlangt,
  dass die Identität »einwandfrei« ersichtlich ist, während für die Briefwahl (Ausstellung der Wahlkarte) die
  »Glaubhaftmachung« genügt, verstößt nicht gegen den Gleichheitssatz. Abgefragt (26. 12. 2026): VfGH 1 Rechtssatz,
  VwGH 0; § 11: keiner.

## Nicht modelliert

* § 10a Abs 4 (Ablauf in der Wahlzelle), Abs 6 (Vermerk im Abstimmungsverzeichnis) und Abs 7 Z 4 (die Ausdrucke sind das
  Abstimmungsverzeichnis); der Aufdruck „Bitte dieses Kuvert nicht zukleben!“ und die Kosten der Kuverts (§ 10b Abs 3).
* Ob der Stimmzettel nach § 10a Abs 5 auch bei einem zweiten Fehler zu ersetzen ist (`ersatzStimmzettel`: `offen`).
* § 11 Abs 1 bis 6 (Inhalt, Format, Übermittlung und Reserven der Stimmzettel), die Verfolgungsverjährung und die
  Strafbemessung nach dem VStG.
-/

-- Modultabelle: §§ 10a, 10b, 11 Abs 7 und 8 BPräsWG (Ausweisen, Ausgabe, Ersatzstimmzettel, Kuverts, Stimmzettelvergehen) | `wahlkartenwaehler_ohne_urkunde_nie_ja`

namespace AustrianLawLean.BPraesWG.Stimmabgabe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ausweisen (§ 10a Abs 1 mit §§ 67, 70 NRWO) -/

/-- Tatsachen an der Wahlbehörde. -/
structure Ausweis where
  /-- Urkunde oder amtliche Bescheinigung, aus der die Identität einwandfrei ersichtlich ist (§ 67 Abs 1 und 2) -/
  urkunde : Bool
  /-- der Mehrheit der Mitglieder der Wahlbehörde persönlich bekannt (§ 67 Abs 3) -/
  bekannt : Bool
  /-- Einspruch nach § 71 Abs 1 NRWO erhoben -/
  einspruch : Bool
  /-- Wahlkartenwähler -/
  wahlkarte : Bool

/-- § 67 NRWO: Zulassung zur Abstimmung, soweit die Identität betroffen ist. Für Wahlkartenwähler verlangt § 70 Abs 1
    eine Urkunde; ob § 67 Abs 3 auch für sie gilt, ist `offen`. -/
def ausgewiesen (a : Ausweis) : Wertung :=
  if a.urkunde then (if a.einspruch then .offen else .ja)
  else if a.bekannt && !a.einspruch then (if a.wahlkarte then .offen else .ja)
  else .nein

/-- **Satz (§ 67 Abs 3 NRWO):** Ohne Urkunde genügt die persönliche Bekanntheit bei der Mehrheit, wenn niemand Einspruch
    erhebt (nicht für Wahlkartenwähler). -/
theorem bekannt_ohne_urkunde : ausgewiesen ⟨false, true, false, false⟩ = .ja ∧ ausgewiesen ⟨false, true, true, false⟩ = .nein ∧
    ausgewiesen ⟨false, false, false, false⟩ = .nein ∧ ausgewiesen ⟨false, true, false, true⟩ = .offen := by
  decide

/-- **Satz (§ 70 Abs 1 NRWO):** Ein Wahlkartenwähler ohne Urkunde ist im Modell nie sicher ausgewiesen. -/
theorem wahlkartenwaehler_ohne_urkunde_nie_ja (a : Ausweis) (h1 : a.urkunde = false) (h2 : a.wahlkarte = true) :
    ausgewiesen a ≠ .ja := by
  cases a with
  | mk u b e w => cases b <;> cases e <;> simp_all [ausgewiesen]

example : ausgewiesen ⟨false, true, false, true⟩ ≠ .ja := wahlkartenwaehler_ohne_urkunde_nie_ja _ rfl rfl

/-- Mit Urkunde zugelassen; mit Einspruch entscheidet nicht dieses Modell (§ 71 NRWO). -/
example : ausgewiesen ⟨true, false, false, false⟩ = .ja ∧ ausgewiesen ⟨true, false, true, true⟩ = .offen := by
  decide

/-! ## Ausgabe von Stimmzettel und Kuvert (§ 10a Abs 1, 2 und 5, § 10b) -/

/-- Was der Wahlleiter neu ausfolgt: Stimmzettel, Kuvert. -/
structure Ausgabe where
  neuerStimmzettel : Bool
  neuesKuvert : Bool
  deriving DecidableEq

/-- § 10a Abs 1 und 2: Ein Wähler aus dem Wählerverzeichnis bekommt beides. Ein Wahlkartenwähler verwendet den bei der
    Wahlkarte ausgefolgten Stimmzettel und das Kuvert und bekommt nur, was er nicht mehr hat. Vor 2024 keine Antwort. -/
def ausgabe (tag : Datum) (wahlkarte hatStimmzettel hatKuvert : Bool) : Option Ausgabe :=
  if tag.lt ⟨2024, 1, 1⟩ then none
  else if !wahlkarte then some ⟨true, true⟩
  else some ⟨!hatStimmzettel, !hatKuvert⟩

/-- Ausgewiesen (§ 10a Abs 2): Hat der Wahlkartenwähler den Stimmzettel nicht mehr, so ist ein neuer auszufolgen. -/
theorem wahlkarte_ohne_stimmzettel_neu (k : Bool) : (ausgabe ⟨2028, 4, 23⟩ true false k).map (·.neuerStimmzettel) = some true := by
  cases k <;> decide

example : ausgabe ⟨2028, 4, 23⟩ false true true = some ⟨true, true⟩ ∧ ausgabe ⟨2028, 4, 23⟩ true true true = some ⟨false, false⟩ ∧
    ausgabe ⟨2028, 4, 23⟩ true true false = some ⟨false, true⟩ ∧ ausgabe ⟨2023, 12, 31⟩ true true true = none := by
  decide

/-- § 10a Abs 5: Ist ein weiterer Stimmzettel auszufolgen? `ja` nach einem Fehler auf Verlangen; `bereitsErsetzt` zählt
    frühere Ersatzstimmzettel. Sonst, und bei einem weiteren Fehler, sagt der Text nichts (`offen`). -/
def ersatzStimmzettel (fehler verlangt : Bool) (bereitsErsetzt : Nat) : Wertung :=
  if fehler && verlangt && bereitsErsetzt == 0 then .ja else .offen

example : ersatzStimmzettel true true 0 = .ja ∧ ersatzStimmzettel true true 1 = .offen ∧ ersatzStimmzettel true false 0 = .offen ∧
    ersatzStimmzettel false true 0 = .offen := by
  decide

/-- Farbe des Wahlkuverts. -/
inductive Farbe where
  | blau
  | beige
  deriving DecidableEq

/-- § 10b Abs 1 und 2: blau im ersten, beige-farben im zweiten Wahlgang. Vor 2024 keine Antwort. -/
def kuvertfarbe (tag : Datum) (zweiterWahlgang : Bool) : Option Farbe :=
  if tag.lt ⟨2024, 1, 1⟩ then none else some (if zweiterWahlgang then .beige else .blau)

example : kuvertfarbe ⟨2028, 4, 23⟩ false = some .blau ∧ kuvertfarbe ⟨2028, 5, 21⟩ true = some .beige ∧
    kuvertfarbe ⟨2022, 10, 9⟩ false = none := by
  decide

/-! ## Elektronisches Abstimmungsverzeichnis (§ 10a Abs 7) -/

/-- Die Maßgaben der Z 1 bis 3 und 5, die während des Betriebs prüfbar sind. -/
structure Verzeichnis where
  /-- Z 1: Aufbau wie Muster Anlage 5 zur NRWO -/
  aufbau : Bool
  /-- Z 2: Daten ausschließlich auf einem externen Datenträger -/
  externerDatentraeger : Bool
  /-- Z 2: der Datenträger wird nach dem Wahlvorgang vernichtet -/
  vernichtung : Bool
  /-- Z 3: je voller Seite ein Papierausdruck -/
  ausdruck : Bool
  /-- Z 5: Einsicht für Mitglieder, Vertrauenspersonen, Wahlzeugen und Akkreditierte -/
  einsicht : Bool

/-- § 10a Abs 7: Ist der Betrieb am Tag `tag` zulässig, soweit die Maßgaben betroffen sind? Vor 2024 keine Antwort. -/
def verzeichnisZulaessig (tag : Datum) (v : Verzeichnis) : Option Bool :=
  if tag.lt ⟨2024, 1, 1⟩ then none
  else some (v.aufbau && v.externerDatentraeger && v.vernichtung && v.ausdruck && v.einsicht)

/-- Ein Verzeichnis, das alle Maßgaben einhält. -/
def musterVerzeichnis : Verzeichnis := ⟨true, true, true, true, true⟩

example : verzeichnisZulaessig ⟨2028, 4, 23⟩ musterVerzeichnis = some true ∧
    verzeichnisZulaessig ⟨2022, 10, 9⟩ musterVerzeichnis = none ∧
    verzeichnisZulaessig ⟨2028, 4, 23⟩ { musterVerzeichnis with aufbau := false } = some false ∧
    verzeichnisZulaessig ⟨2028, 4, 23⟩ { musterVerzeichnis with externerDatentraeger := false } = some false ∧
    verzeichnisZulaessig ⟨2028, 4, 23⟩ { musterVerzeichnis with vernichtung := false } = some false ∧
    verzeichnisZulaessig ⟨2028, 4, 23⟩ { musterVerzeichnis with ausdruck := false } = some false ∧
    verzeichnisZulaessig ⟨2028, 4, 23⟩ { musterVerzeichnis with einsicht := false } = some false := by
  decide

/-- Schritte bei Ausfall einer unterstützenden EDV-Komponente (Z 6), in der Reihenfolge des Textes. -/
inductive Schritt where
  | unterbrechen
  | namenAusWaehlerverzeichnisRekonstruieren
  | inPapierverzeichnisEintragen
  | ohneElektronikFortsetzen
  deriving DecidableEq

/-- § 10a Abs 7 Z 6 (seit 2024). -/
def beiAusfall : List Schritt :=
  [.unterbrechen, .namenAusWaehlerverzeichnisRekonstruieren, .inPapierverzeichnisEintragen, .ohneElektronikFortsetzen]

/-! ## Stimmzettelvergehen (§ 11 Abs 7 und 8) -/

/-- Die Handlungen der Abs 7 und 8. -/
inductive Tat where
  /-- Abs 7: unbefugt amtliche, gleiche oder ähnliche Stimmzettel in Auftrag geben, herstellen, vertreiben, verteilen -/
  | herstellenOderVerteilen
  /-- Abs 8: unbefugt zur Ausgabe bestimmte amtliche Stimmzettel kennzeichnen -/
  | kennzeichnen
  deriving DecidableEq

/-- Höchstmaß: Geldstrafe in Cent, Ersatzfreiheitsstrafe in Tagen; `verfall`: Abs 7 Satz 2 erlaubt den Verfall
    unbefugt hergestellter oder ähnlicher Stimmzettel (nicht jedes vertriebenen). -/
structure Rahmen where
  geldCent : Nat
  ersatzTage : Nat
  verfall : Bool
  deriving DecidableEq

/-- Beginn der modellierten Fassung je Handlung (§ 28 Abs 2 und 3). -/
def tatGiltAb : Tat → Datum
  | .herstellenOderVerteilen => ⟨2002, 1, 1⟩
  | .kennzeichnen => ⟨2004, 1, 1⟩

/-- § 11 Abs 7 und 8: Strafrahmen nach diesem Gesetz. `none`: vor dem Geltungsbeginn, befugt oder strenger strafbar
    (dann gilt nicht § 11, was sonst gilt, sagt er nicht). Der Verfall steht in Abs 7 Satz 2 für unbefugt hergestellte und
    ähnliche Stimmzettel; für das Kennzeichnen allein nennt er keinen. -/
def strafrahmen (t : Tat) (tag : Datum) (befugt strengerStrafbar : Bool) : Option Rahmen :=
  if tag.lt (tatGiltAb t) || befugt || strengerStrafbar then none
  else some ⟨21800, 14, t == .herstellenOderVerteilen⟩

example : strafrahmen .herstellenOderVerteilen ⟨2028, 4, 1⟩ false false = some ⟨21800, 14, true⟩ ∧
    strafrahmen .kennzeichnen ⟨2028, 4, 1⟩ false false = some ⟨21800, 14, false⟩ ∧
    strafrahmen .kennzeichnen ⟨2028, 4, 1⟩ true false = none ∧ strafrahmen .kennzeichnen ⟨2028, 4, 1⟩ false true = none ∧
    strafrahmen .kennzeichnen ⟨2003, 12, 31⟩ false false = none ∧
    strafrahmen .herstellenOderVerteilen ⟨2001, 12, 31⟩ false false = none := by
  decide

/-- Grenztage: 1. Jänner 2024 sowie Beginn der modellierten Strafbestimmungen 2002 und 2004. -/
example : ausgabe ⟨2024, 1, 1⟩ false true true = some ⟨true, true⟩ ∧ kuvertfarbe ⟨2024, 1, 1⟩ false = some .blau ∧
    kuvertfarbe ⟨2023, 12, 31⟩ false = none ∧ verzeichnisZulaessig ⟨2024, 1, 1⟩ musterVerzeichnis = some true ∧
    verzeichnisZulaessig ⟨2023, 12, 31⟩ musterVerzeichnis = none ∧
    strafrahmen .herstellenOderVerteilen ⟨2002, 1, 1⟩ false false = some ⟨21800, 14, true⟩ ∧
    strafrahmen .kennzeichnen ⟨2004, 1, 1⟩ false false = some ⟨21800, 14, false⟩ := by
  decide

end AustrianLawLean.BPraesWG.Stimmabgabe
