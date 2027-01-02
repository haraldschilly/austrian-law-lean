import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KtnVolksbefragung.Anordnung

/-!
# Kärntner Volksbefragungsgesetz: Verlangen von Landtag und Volk, Antrag und Unterstützung (§§ 1 Abs 2, 3, 4, 5 K-VbefrG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der Fassung vom 2. Jänner 2027 (Gesetz Nr. 10000058). Dokumentnummern: § 1 `LKT40011598` (seit 1. 1. 2018),
§ 3 `LKT40011599` (seit 1. 1. 2018; davor `LKT12000455`), § 4 `LKT40012744` (seit 1. 12. 2018; davor `LKT40007509` vom 1. 9. 2012 bis
30. 11. 2018), § 5 `LKT40009605` (seit 1. 1. 2014; davor `LKT12000457`). Zitate (wörtlich, RIS):

* **§ 1 Abs 2b:** „Jedes Mitglied des Landtages darf pro Gesetzgebungsperiode nur ein Verlangen gemäß Abs. 2 lit. b unterstützen.“
* **§ 3 Abs 1:** „Die Einleitung des Verfahrens für eine Volksbefragung nach § 1 Abs. 2 lit. c ist bei der Landeswahlbehörde zu beantragen. Ein
  Antrag darf sich jeweils nur auf eine Frage im Sinne des § 2 Abs. 2 beziehen.“
* **§ 3 Abs 2:** „Der Antrag muss von mindestens 7.500 stimmberechtigten Personen, die in der Wählerevidenz der Gemeinden des Landes Kärnten
  eingetragen sind, unterstützt sein. Die erforderlichen Unterstützungserklärungen (§ 4) sind nur gültig, wenn die Bestätigung der Gemeinde
  (§ 4 Abs. 2) auf diesen Erklärungen nicht vor dem 1. Jänner des der Antragstellung auf Einleitung des Verfahrens für eine Volksbefragung
  vorangegangenen Jahres erteilt worden ist.“
* **§ 4 Abs 2:** „Die Unterstützungserklärung ist nur gültig, wenn die Gemeinde bestätigt, daß die in der Erklärung genannte Person in der
  Wählerevidenz als wahlberechtigt eingetragen ist.“
* **§ 3 Abs 4:** „Dem Antrag sind mindestens 7.500 Unterstützungserklärungen (§4) anzuschließen.“
* **§ 5 Abs 5:** „Stellt die Landeswahlbehörde fest, daß sich die Frage auf einen Gegenstand aus dem selbständigen Wirkungsbereich des Landes
  bezieht und daß die Voraussetzungen nach § 1 Abs. 3, § 2 Abs. 2 und § 3 erfüllt sind, so hat die Landesregierung die Volksbefragung
  anzuordnen.“

## Rechtsprechung

VfGH 30. 6. 2007, B1229/06, ECLI:AT:VFGH:2007:B1229.2006, Sammlungsnummer 18190: »kommen als Antragsteller für einen Antrag auf
Einleitung eines Verfahrens für eine Volksbefragung sowie als Bevollmächtigter (Stellvertreter) eines solchen Antrags nur zum Kärntner Landtag
wahlberechtigte – physische – Personen in Betracht, nicht aber eine politische Partei.« Das ist ein Rechtssatz zu § 1 und § 3 (Auslegung),
der über den Wortlaut von § 3 Abs 5 („jede Person“) hinausgeht; das Modell führt ihn als `bevollmaechtigterZulaessig`.
VfGH 9. 12. 2025, V218/2025, ECLI:AT:VFGH:2025:V218.2025: die Frage darf keine wertende Beifügung haben (siehe `Anordnung.lean`).

## Geltungsbeginn

Das Modul rechnet mit den Fassungen von § 1, § 3 und § 4 seit dem 1. 12. 2018 (§ 4) bzw. 1. 1. 2018 (§§ 1, 3). Für Anträge, die davor
eingebracht werden, gibt `antragPruefung` `offen` aus (frühere Fassungen nicht geprüft). Die Zählung der Bestätigungen
(Unterstützungserklärungen mit gültiger Bestätigung) ist eine Eingabe: das Modell prüft die Zahl, nicht jede Erklärung.
`bestaetigungFruehestens` prüft das Datum einer einzelnen Bestätigung.

## Befunde

* **Gültig ist eine Bestätigung, die ab dem 1. Jänner des Vorjahres erteilt ist (`bestaetigungFruehestens`).** Antrag im Jahr 2027: eine
  Bestätigung vom 31. 12. 2025 gilt nicht, eine vom 1. 1. 2026 gilt. Die Unterschrift selbst zählt nicht mit, wenn die Bestätigung fehlt (§ 4 Abs 2).
* **7 500 sind die Grenze, nicht 7 499 (`antragGenug`).** Für Antrag und Landesverlangen gilt dieselbe Zahl (§ 1 Abs 2 lit c, § 3 Abs 2 und 4).
* **Ein Drittel ist mindestens, nicht mehr (`drittelErreicht`).** Ob die Zahl der Landtagsmitglieder durch 3 teilbar ist, ist für den Text
  unerheblich: mindestens ein Drittel heißt `3 · Unterstützer ≥ Mitglieder`. Die Zahl der Mitglieder ist Eingabe (kein fester Wert im Modell).
* **Ein Antrag, eine Frage (`antragPruefung`).** § 3 Abs 1 Satz 2 verlangt genau eine Frage; mehrere Fragen scheiden aus.
* **Feststehend schlägt offen.** Eine individuelle Entscheidung (§ 1 Abs 3) oder ein Gegenstand außerhalb des selbständigen Wirkungsbereichs
  des Landes scheidet fest aus, auch mit ausreichenden Unterschriften. Ist eines offen, ist das Ergebnis `offen`; ein festes Versagen der Zahl
  der Unterschriften oder der Fragen entscheidet `nein`.
* **Ein Mangel nur der Formulierung führt nicht zu `nein` (§ 5 Abs 3).** Entspricht die Frage nicht § 2 Abs 2 (kurz, sachlich, eindeutig, ohne
  wertende Beifügungen, Ja/Nein oder höchstens drei Möglichkeiten), regt die Landeswahlbehörde eine Änderung an; das Ergebnis ist `offen`.
* **§ 5 Abs 1: drei Monate für die Entscheidung der Landeswahlbehörde sind nicht modelliert.** Es ist eine Frist nach Überreichung, die
  Zählweise nicht modelliert (siehe `Nicht modelliert`).

**Annahmen (Lesarten):**
(1) „Mindestens ein Drittel“ der Mitglieder: Bruch wird nicht gerundet, `3 · u ≥ m`.
(2) ‚Nur ein Verlangen pro Mitglied und Gesetzgebungsperiode‘ (Abs 2b): die Zählung der Verlangen ist eine Eingabe.

## Nicht modelliert

@nicht-modelliert 10000058/p3/abs3: formale Angaben des Antrags (Anlage 1) werden nicht geprüft
@nicht-modelliert 10000058/p4/abs1: Muster der Unterstützungserklärung (Anlage 2) wird nicht geprüft
@nicht-modelliert 10000058/p4/abs2: die Bestätigung der Gemeinde ist eine Eingabe (Zahl der gültigen Erklärungen); nur ihr Datum prüft `bestaetigungFruehestens`
@nicht-modelliert 10000058/p4/abs3: Form der Erklärung (Angaben, Beglaubigung) ist nicht geprüft
@nicht-modelliert 10000058/p4/abs4: die Gemeinde bestätigt eine Person nur einmal; Zählung ist Eingabe
@nicht-modelliert 10000058/p5/abs1: drei Monate für die Entscheidung nach Überreichung; Zählweise nicht modelliert (§ 18b verweist auf § 87 K-LTWO: keine Verschiebung durch Sonntage)
@nicht-modelliert 10000058/p5/abs2: Feststellung des Gegenstandes und der Voraussetzungen ist Eingabe (`antragPruefung`), nicht geprüft
@nicht-modelliert 10000058/p5/abs3: Anregung und neue Formulierung selbst; ein Mangel der Formulierung gibt `offen` (`antragPruefung`)
@nicht-modelliert 10000058/p5/abs4: Kundmachung der Entscheidung in der Kärntner Landeszeitung
-/

-- Modultabelle: § 1 Abs 2b, § 3 K-VbefrG (Drittel, Bestätigung, 7 500 Unterschriften, Bevollmächtigte) | `nicht_eine_frage_nein`, `bestaetigungFruehestens`

namespace AustrianLawLean.KtnVolksbefragung.Antrag

open AustrianLawLean.Grundlagen

/-- § 3 Abs 5 K-VbefrG mit VfGH B1229/06: Bevollmächtigter oder Stellvertreter ist eine natürliche Person mit Wahlrecht zum Landtag
    (`natuerlichePerson`, `wahlberechtigt` und die Eintragung in die
    Wählerevidenz einer Gemeinde des Landes Kärnten, `inWaehlerevidenz`, sind Tatsachen). Eine politische Partei scheidet aus.
    @key 10000058/p3/abs5 -/
def bevollmaechtigterZulaessig (natuerlichePerson wahlberechtigt inWaehlerevidenz : Bool) : Bool :=
  natuerlichePerson && wahlberechtigt && inWaehlerevidenz

/-- § 1 Abs 2b K-VbefrG: jedes Mitglied unterstützt pro Gesetzgebungsperiode nur ein Verlangen nach lit b.
    @key 10000058/p1/abs2b -/
def verlangenJeMitgliedZulaessig (anzahlVerlangen : Nat) : Bool :=
  anzahlVerlangen ≤ 1

/-- § 1 Abs 2 lit b K-VbefrG: mindestens ein Drittel der Mitglieder des Landtages verlangt die Volksbefragung.
    Lesart (Kopf): `3 · Unterstützer ≥ Mitglieder`, ohne Rundung.
    @key 10000058/p1/abs2/litb -/
def drittelErreicht (mitglieder unterstuetzer : Nat) : Bool :=
  0 < mitglieder && unterstuetzer ≤ mitglieder && mitglieder ≤ 3 * unterstuetzer

/-- § 3 Abs 2 K-VbefrG: eine Bestätigung ist nur gültig, wenn sie nicht vor dem 1. Jänner des Vorjahres der Antragstellung
    erteilt wurde. Der Vorjahres-Jänner ist `⟨antragsjahr − 1, 1, 1⟩`. Liegt die Bestätigung nach der Antragstellung, rechnet das Modell
    nicht (`none`).
    @key 10000058/p3/abs2 -/
def bestaetigungFruehestens (antragsdatum bestaetigung : Datum) : Option Bool :=
  if Datum.lt antragsdatum bestaetigung then none
  else some (Datum.le ⟨antragsdatum.jahr - 1, 1, 1⟩ bestaetigung)

/-- § 3 Abs 2 und 4 K-VbefrG: mindestens 7 500 gültige Unterstützungserklärungen. Die Zahl ist eine Eingabe; die
    Bestätigungsfrist je Erklärung prüft `bestaetigungFruehestens`.
    @key 10000058/p3/abs4
    @key 10000058/p1/abs2/litc -/
def antragGenug (gueltigeErklaerungen : Nat) : Bool :=
  7500 ≤ gueltigeErklaerungen

/-- Der Antrag nach § 3 Abs 1 bis 4 (ohne die formalen Angaben des Abs 3). Tatsachen sind Pflichtangaben. -/
structure Antrag where
  antragsdatum : Datum
  /-- VfGH B1229/06: Antragsteller sind zum Landtag wahlberechtigte physische Personen, keine politische Partei. -/
  antragstellerBerechtigt : Wertung.Wertung
  fragen : Nat
  wirkungsbereichLand : Wertung.Wertung
  individuell : Wertung.Wertung
  gueltigeErklaerungen : Nat
  antworten : Nat
  /-- § 2 Abs 2: die Frage ist kurz, sachlich, eindeutig und ohne wertende Beifügungen. -/
  formulierung : Wertung.Wertung

/-- Gesamtprüfung des Antrags, Kleene-Verknüpfung: ein festes `nein` entscheidet vor einem offenen Ausschluss (§ 1 Abs 3).
    Vor dem 1. 12. 2018 (Geltungsbeginn der Fassung von § 4) gibt das Modell `offen` aus (Stichtag, siehe Kopf).
    Geprüft werden die Voraussetzungen des § 5 Abs 5 aus den Eingaben und die
    Antragstellerschaft nach VfGH B1229/06 (`antragstellerBerechtigt`); der Bevollmächtigte (`bevollmaechtigterZulaessig`) und die formalen
    Angaben des § 3 Abs 3 gehen nicht ein; ein Mangel nur der Formulierung nach § 2 Abs 2 ergibt `offen` (§ 5 Abs 3).
    @key 10000058/p3/abs1
    @key 10000058/p5/abs5 -/
def antragPruefung (a : Antrag) : Wertung.Wertung :=
  let stichtag : Datum := ⟨2018, 12, 1⟩
  if Datum.lt a.antragsdatum stichtag then .offen else
  let frage : Wertung.Wertung := Wertung.Wertung.ofBool (a.fragen == 1)
  let individuell : Wertung.Wertung := match a.individuell with
    | .nein => .ja
    | .ja => .nein
    | .offen => .offen
  let zahl : Wertung.Wertung := Wertung.Wertung.ofBool (antragGenug a.gueltigeErklaerungen)
  let form : Wertung.Wertung :=
    match Wertung.Wertung.und a.formulierung (Wertung.Wertung.ofBool (Anordnung.antwortenZulaessig a.antworten)) with
    | .ja => .ja
    | _ => .offen
  Wertung.Wertung.und a.antragstellerBerechtigt
    (Wertung.Wertung.und (Wertung.Wertung.und (Wertung.Wertung.und frage individuell) (Wertung.Wertung.und zahl a.wirkungsbereichLand)) form)

/-! ## Beispiele und Sätze -/

/-- Beispiel: eine politische Partei kann nicht Bevollmächtigte sein (VfGH B1229/06), auch wenn sie wahlberechtigt wäre. -/
example : bevollmaechtigterZulaessig false true true = false := by decide
example : bevollmaechtigterZulaessig true true false = false := by decide
example : bevollmaechtigterZulaessig true true true = true := by decide

/-- Beispiel: 36 Mitglieder, 12 Unterstützer reichen, 11 nicht (Grenze beider Seiten; 36 ist nur ein Beispiel). -/
example : drittelErreicht 36 12 = true := by decide
example : drittelErreicht 36 11 = false := by decide

/-- Beispiel: Antrag im Jahr 2027. Eine Bestätigung vom 31. 12. 2025 gilt nicht, vom 1. 1. 2026 gilt. -/
example : bestaetigungFruehestens ⟨2027, 5, 10⟩ ⟨2025, 12, 31⟩ = some false := by decide
example : bestaetigungFruehestens ⟨2027, 5, 10⟩ ⟨2026, 1, 1⟩ = some true := by decide
example : bestaetigungFruehestens ⟨2027, 5, 10⟩ ⟨2027, 5, 11⟩ = none := by decide

/-- Eine Bestätigung vom 30. 12. 2026 gilt für einen Antrag am 2. 1. 2027: das Vorjahr reicht, es gibt keine Tagesgrenze. -/
example : bestaetigungFruehestens ⟨2027, 1, 2⟩ ⟨2026, 12, 30⟩ = some true := by decide

/-- Beispiel: 7 499 Unterstützungserklärungen reichen nicht, 7 500 reichen. -/
example : antragGenug 7499 = false := by decide
example : antragGenug 7500 = true := by decide

/-- Beispiel: ein Antrag mit einer Frage und 7 500 Erklärungen, dem nichts entgegensteht. Mit zwei Fragen scheidet er aus (§ 3 Abs 1 Satz 2). -/
def beispielAntrag : Antrag :=
  { antragsdatum := ⟨2027, 5, 10⟩, antragstellerBerechtigt := .ja, fragen := 1, wirkungsbereichLand := .ja, individuell := .nein, gueltigeErklaerungen := 7500,
    antworten := 2, formulierung := .ja }

example : antragPruefung beispielAntrag = .ja := by decide
example : antragPruefung { beispielAntrag with fragen := 2 } = .nein := by decide

/-- Ein Antrag einer politischen Partei scheidet aus (VfGH B1229/06). -/
example : antragPruefung { beispielAntrag with antragstellerBerechtigt := .nein } = .nein := by decide

/-- Feststehend schlägt offen: ein festes Versagen der Zahl (7 499) entscheidet „nein“, auch wenn die Ausschlussfrage offen ist. -/
example : antragPruefung { beispielAntrag with gueltigeErklaerungen := 7499, individuell := .offen } = .nein := by decide

/-- Eine wertende Frage: die Behörde regt eine Änderung an, `offen` (§ 5 Abs 3). Eine Bundessache: `nein`. -/
example : antragPruefung { beispielAntrag with formulierung := .nein } = .offen := by decide
example : antragPruefung { beispielAntrag with wirkungsbereichLand := .nein } = .nein := by decide

/-- Bezieht sich der Antrag auf mehr oder weniger als eine Frage, ist er seit dem 1. 12. 2018 unzulässig: `nein`, gleich was die anderen
    Eingaben sagen, weil ein festes `nein` entscheidet. -/
theorem nicht_eine_frage_nein (a : Antrag) (h : a.fragen ≠ 1) (t : Datum.lt a.antragsdatum ⟨2018, 12, 1⟩ = false) :
    antragPruefung a = .nein := by
  have hf : (a.fragen == 1) = false := beq_false_of_ne h
  unfold antragPruefung
  simp only [t, hf]
  cases a.antragstellerBerechtigt <;> cases a.individuell <;> cases a.wirkungsbereichLand <;> cases antragGenug a.gueltigeErklaerungen <;>
    cases a.formulierung <;> cases Anordnung.antwortenZulaessig a.antworten <;> rfl

example : antragPruefung { beispielAntrag with fragen := 2 } = .nein :=
  nicht_eine_frage_nein _ (by decide) (by decide)

/-- Eine offene Ausschlussfrage bei ausreichender Zahl bleibt offen. -/
example : antragPruefung { beispielAntrag with individuell := .offen } = .offen := by decide

end AustrianLawLean.KtnVolksbefragung.Antrag
