import AustrianLawLean.GOGNR.Fristen

/-!
# Gesetzgebungsverfahren im Nationalrat: erste Lesung, Zuweisung, dritte Lesung, Einspruch (§§ 69, 74, 77 GOG-NR)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Geschäftsordnungsgesetz 1975 (GOG-NR, Gesetzesnummer 10000576): § 69
(`NOR12017127`), § 74 (`NOR12012477`), § 77 (`NOR12011659`). Die Abfrage mit dem Fassungsdatum 1. Jänner 2028 liefert dieselben
Dokumentnummern: **Eine Fassung ab 2027 ist im RIS nicht kundgemacht.** (§ 84 GOG-NR, die Volksabstimmung auf Beschluss oder
Verlangen der Mehrheit, steht in `GOGNR/Minderheitsrechte.lean`.)

Zitate:
* **§ 69 Abs 3 GOG-NR:** „Gesetzesvorschläge gemäß Abs. 1 und 2 mit Ausnahme der Anträge von Abgeordneten werden nur auf Beschluß des Nationalrates in erste Lesung genommen. Ein darauf abzielender Antrag kann entweder vor Eingang in die Tagesordnung der auf die Verteilung der Vorlage folgenden Sitzung oder nach Beendigung der Verhandlungen dieser Sitzung gestellt werden.“
* **§ 69 Abs 4 Satz 1 und 2 GOG-NR:** „Über Gesetzesvorschläge von Abgeordneten (Initiativanträge) ist eine erste Lesung durchzuführen, wenn es im Antrag verlangt wird. Wird verlangt, die erste Lesung innerhalb von drei Monaten durchzuführen, ist dies bei der Erstellung der Tagesordnungen des Nationalrates zu berücksichtigen.“
* **§ 69 Abs 6 Satz 1 GOG-NR:** „In der ersten Lesung dürfen nur Anträge auf Wahl eines besonderen Ausschusses zur Vorberatung der Vorlage gestellt werden.“
* **§ 69 Abs 7 GOG-NR:** „Ist keine erste Lesung durchzuführen, weist der Präsident Volksbegehren, Regierungsvorlagen und Gesetzesanträge des Bundesrates in der auf die Verteilung der Vorlage zweitfolgenden Sitzung, Anträge von Abgeordneten in der auf die Einbringung nächstfolgenden Sitzung zu.“
* **§ 74 Abs 2 Satz 1 und Abs 3 GOG-NR:** „In der dritten Lesung können nur Anträge auf Behebung von Widersprüchen, die sich bei der Beschlußfassung in zweiter Lesung ergeben haben, gestellt werden; […] (3) Eine Debatte über Anträge in der dritten Lesung ist nur zulässig, wenn es der Nationalrat im einzelnen Fall beschließt. Die Redezeit ist bei einer solchen Debatte auf fünf Minuten beschränkt.“
* **§ 77 Abs 1 Satz 1 GOG-NR:** „Einsprüche des Bundesrates gegen Gesetzesbeschlüsse des Nationalrates werden dem Nationalrat durch den Vorsitzenden des Bundesrates schriftlich mitgeteilt (Art. 42 Abs. 3 B-VG) und vom Präsidenten in der auf die Verteilung nächstfolgenden Sitzung einem Ausschuß zugewiesen.“

Wer einen Gesetzesvorschlag stellen kann (§ 69 Abs 1 und 2, mit „100 000 Stimmberechtigten oder […] je einem Sechstel der Stimmberechtigten
dreier Länder“), regelt Art 41 B-VG; das Modell übernimmt die Prüfung aus `BVG.Gesetzgebung` (`gelangtAnNationalrat`).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "GOG-NR §69"`, `"GOG-NR §74"` und `"GOG-NR §77"` beim VfGH und beim VwGH, je 0 Treffer. Keine
Rechtsprechung zu diesen Bestimmungen im RIS gefunden.

## Befunde

* **Wann eine erste Lesung stattfindet (`ersteLesung`, `erste_lesung_wann`):** Bei Volksbegehren, Regierungsvorlagen und Anträgen des Bundesrates nur auf Beschluss des Nationalrates (der Beschluss ist der einzige Weg); bei Initiativanträgen von Abgeordneten, wenn es im Antrag verlangt wird (Lesart: nur dann; § 69 Abs 3 nimmt die Anträge von Abgeordneten vom Beschluss aus und Abs 4 nennt nur das Verlangen, ein Beschluss ist dort nicht vorgesehen, ausdrücklich ausgeschlossen ist er nicht).
* **Zuweisung ohne erste Lesung (`zuweisungsTag`, `zuweisung_sitzungen`):** Initiativanträge in der nächstfolgenden Sitzung, alle anderen in der zweitfolgenden. Mit den Sitzungen am 6. Oktober, 7. Oktober und 20. Oktober 2027 wird eine am 5. Oktober verteilte Regierungsvorlage am 7. Oktober, ein am 5. Oktober eingebrachter Initiativantrag am 6. Oktober zugewiesen.
* **Drei Monate (`ersteLesungZiel`, `erste_lesung_drei_monate`):** „innerhalb von drei Monaten“ ist keine Frist, sondern eine Rücksicht bei der Erstellung der Tagesordnungen („ist dies […] zu berücksichtigen“); das Modell gibt nur den Tag an, bis zu dem die Lesung angestrebt wird (Klemmregel: 30. November 2026 → 28. Februar 2027 bei Einbringung am 30. November; 31. Mai → 31. August).
* **Anträge in der ersten und dritten Lesung (`ersteLesungAntragZulaessig`, `dritteLesungAntragZulaessig`, `antraege_lesungen`):** In der ersten Lesung nur der Antrag auf Wahl eines besonderen Ausschusses; in der dritten nur Anträge auf Behebung von Widersprüchen (Entschließungsanträge nicht mehr, Abs 2 Satz 2). Eine Debatte nur auf Beschluss und mit höchstens fünf Minuten Redezeit (`dritte_lesung_debatte`).
* **Einspruch des Bundesrates (`einspruchZuweisungstag`, `wiederholung_hebt_einspruch`):** Der Ausschuss wird in der nächstfolgenden Sitzung nach der Verteilung zugewiesen. Wiederholt der Nationalrat seinen Beschluss bei Anwesenheit von mindestens der Hälfte der Mitglieder (92 von 183), ist ein einfaches Gesetz nach Art 42 B-VG beurkundbar (`BVG.Gesetzgebung.bundesrat_kann_einfaches_gesetz_nicht_verhindern`; hier als `wiederholung_hebt_einspruch` mit der Anwesenheitsprüfung des GOG-NR verbunden).

**Annahmen und Lesarten:** (1) Sitzungen sind eine Liste von Tagen in zeitlicher Reihenfolge (Parameter); die „nächstfolgende“ Sitzung ist die erste, die nach dem Tag der Verteilung oder Einbringung liegt, die „zweitfolgende“ die zweite (**Lesart**: eine Sitzung am Tag der Verteilung selbst zählt nicht; das Gesetz sagt es nicht). (2) § 69 Abs 7: die Verteilung bei Volksbegehren, Regierungsvorlagen und Bundesratsanträgen ist ein anderer Tag als die Einbringung des Initiativantrags; das Modell nimmt in beiden Fällen denselben Parameter `verteilt`. (3) § 107 nennt § 69 Abs 4 unter den Fristen, die die tagungsfreie Zeit hemmt; weil Abs 4 Satz 2 nur eine Rücksicht bei der Erstellung der Tagesordnungen verlangt, ist die Hemmung hier nicht modelliert (**Lesart offen**; die Rechnung steht in `Fristen.endeMitHemmung`). (4) Die Zahl der Mitglieder des Bundesrates steht im Parameter `mitgliederBR`.

## Nicht modelliert

* Zweite Lesung (§§ 70 bis 73: Debatte, Abänderungs- und Zusatzanträge, Abstimmung in Teilen), Verfassungsbestimmungen (§ 74a bis 74g: Verlangen nach Art 44, Abstimmung), Staatsverträge (§ 75 f.), die Ausfertigung (§ 78) und Fristen des Ausschusses (§ 79, § 107).
* Das Verfahren nach Art 42 B-VG selbst (acht Wochen des Bundesrates, Beurkundung): siehe `BVG/Gesetzgebung.lean`.
* Initiativanträge des Bundesrates im Einzelnen (Art 41 Abs 1 B-VG: Antrag des Bundesrates, Antrag eines Drittels der Mitglieder des Bundesrates).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.Gesetzgebungsverfahren

open Grundlagen

/-! ## Wer eine erste Lesung bekommt (§ 69 Abs 3 und 4) -/

/-- Wie ein Gesetzesvorschlag an den Nationalrat gelangt (§ 69 Abs 1 und 2). -/
inductive Vorlage where
  /-- Antrag von Abgeordneten (Initiativantrag). -/
  | abgeordnete
  /-- Antrag des Bundesrates oder eines Drittels seiner Mitglieder. -/
  | bundesrat
  /-- Vorlage der Bundesregierung. -/
  | regierung
  /-- Volksbegehren. -/
  | volksbegehren
  deriving DecidableEq, Repr

/-- § 69 Abs 3 und 4: Findet eine erste Lesung statt? `beschlossen`: der Nationalrat hat sie beschlossen; `verlangt`: der
    Antrag verlangt sie. Bei Initiativanträgen zählt nur das Verlangen im Antrag, bei allen anderen nur der Beschluss. -/
def ersteLesung : Vorlage → (beschlossen verlangt : Bool) → Bool
  | .abgeordnete, _, verlangt => verlangt
  | _, beschlossen, _ => beschlossen

/-- Initiativanträge: Verlangen genügt, ein Beschluss bringt nichts (Lesart, siehe Kopf); alle anderen Vorlagen: Beschluss
    nötig, ein Verlangen im Antrag bringt nichts. -/
theorem erste_lesung_wann :
    ersteLesung .abgeordnete false true = true ∧ ersteLesung .abgeordnete true false = false ∧
    ersteLesung .regierung true false = true ∧ ersteLesung .regierung false true = false ∧
    ersteLesung .volksbegehren true false = true ∧ ersteLesung .bundesrat false false = false := by
  decide

/-- Wird bei einer Regierungsvorlage, einem Volksbegehren oder einem Bundesratsantrag keine erste Lesung beschlossen, gibt es
    keine; bei Initiativanträgen ändert der Beschluss nichts (ausgewiesen: Definitionssatz zu `ersteLesung`). -/
theorem erste_lesung_nur_auf_beschluss (v : Vorlage) (b w : Bool) (h : v ≠ .abgeordnete) : ersteLesung v b w = b := by
  cases v <;> simp_all [ersteLesung]

/-- § 69 Abs 4 Satz 2: Tag, bis zu dem die erste Lesung angestrebt wird (drei Monate nach der Einbringung); keine Frist, sondern
    eine Rücksicht bei der Erstellung der Tagesordnungen. -/
def ersteLesungZiel (eingebracht : Datum) : Datum := Datum.plusMonate eingebracht 3

/-- Einbringung am 30. November 2026: Ziel 28. Februar 2027 (Klemmregel); am 31. Mai 2027: 31. August 2027. -/
theorem erste_lesung_drei_monate :
    ersteLesungZiel ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧ ersteLesungZiel ⟨2027, 5, 31⟩ = ⟨2027, 8, 31⟩ := by
  decide

/-! ## Zuweisung (§ 69 Abs 7) -/

/-- Anzahl der Sitzungen, die nach der Verteilung vergehen, bis der Präsident zuweist: Initiativantrag die nächstfolgende
    (1), alle anderen die zweitfolgende (2). -/
def sitzungenBisZuweisung : Vorlage → Nat
  | .abgeordnete => 1
  | _ => 2

/-- Der Tag der Zuweisung: die Sitzung in der Reihe `sitzungen` (zeitlich geordnet), die nach der Verteilung als so vielte folgt
    (die Sitzung am Tag der Verteilung zählt nicht; Lesart). `none`: es gibt noch nicht genug Sitzungen. -/
def zuweisungsTag (sitzungen : List Datum) (verteilt : Datum) (v : Vorlage) : Option Datum :=
  (sitzungen.filter (fun s => Datum.lt verteilt s))[sitzungenBisZuweisung v - 1]?

/-- Sitzungen am 6., 7. und 20. Oktober 2027; Verteilung am 5. Oktober: Regierungsvorlage am 7. Oktober, Initiativantrag am
    6. Oktober; bei Verteilung am 7. Oktober liegt nur noch eine Sitzung (20. Oktober) danach: für die Regierungsvorlage
    gibt es (mit dieser Liste) noch keinen Termin. -/
theorem zuweisung_sitzungen :
    zuweisungsTag [⟨2027, 10, 6⟩, ⟨2027, 10, 7⟩, ⟨2027, 10, 20⟩] ⟨2027, 10, 5⟩ .regierung = some ⟨2027, 10, 7⟩ ∧
    zuweisungsTag [⟨2027, 10, 6⟩, ⟨2027, 10, 7⟩, ⟨2027, 10, 20⟩] ⟨2027, 10, 5⟩ .abgeordnete = some ⟨2027, 10, 6⟩ ∧
    zuweisungsTag [⟨2027, 10, 6⟩, ⟨2027, 10, 7⟩, ⟨2027, 10, 20⟩] ⟨2027, 10, 7⟩ .regierung = none := by
  decide +kernel

/-- Der Initiativantrag wird nie später zugewiesen als die Regierungsvorlage (bei derselben Verteilung): Gibt es für die
    Regierungsvorlage einen Termin, gibt es auch einen für den Initiativantrag. -/
theorem initiativantrag_nicht_spaeter (sitzungen : List Datum) (verteilt : Datum) (t : Datum)
    (h : zuweisungsTag sitzungen verteilt .regierung = some t) :
    (zuweisungsTag sitzungen verteilt .abgeordnete).isSome = true := by
  unfold zuweisungsTag at *
  simp only [sitzungenBisZuweisung] at *
  generalize sitzungen.filter (fun s => Datum.lt verteilt s) = l at *
  cases l with
  | nil => simp at h
  | cons a rest => simp

/-! ## Anträge in der ersten und dritten Lesung (§ 69 Abs 6, § 74) -/

/-- Anträge, die in den Lesungen gestellt werden können (Auswahl). -/
inductive Antrag where
  /-- Antrag auf Wahl eines besonderen Ausschusses zur Vorberatung (§ 69 Abs 6). -/
  | besondererAusschuss
  /-- Antrag auf Behebung von Widersprüchen aus der zweiten Lesung (§ 74 Abs 2). -/
  | widerspruchsbehebung
  /-- Entschließungsantrag. -/
  | entschliessung
  /-- Jeder andere Antrag (Abänderung, Zusatz, Zuweisung an einen ständigen Ausschuss). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 69 Abs 6: In der ersten Lesung dürfen nur Anträge auf Wahl eines besonderen Ausschusses gestellt werden. -/
def ersteLesungAntragZulaessig : Antrag → Bool
  | .besondererAusschuss => true
  | _ => false

/-- § 74 Abs 2: In der dritten Lesung können nur Anträge auf Behebung von Widersprüchen gestellt werden; Entschließungsanträge
    nicht (Satz 2). -/
def dritteLesungAntragZulaessig : Antrag → Bool
  | .widerspruchsbehebung => true
  | _ => false

/-- In jeder der beiden Lesungen ist genau ein Antrag zulässig, und die beiden Mengen sind verschieden; Entschließungsanträge
    sind in keiner zulässig. -/
theorem antraege_lesungen :
    ersteLesungAntragZulaessig .besondererAusschuss = true ∧ ersteLesungAntragZulaessig .widerspruchsbehebung = false ∧
    dritteLesungAntragZulaessig .widerspruchsbehebung = true ∧ dritteLesungAntragZulaessig .besondererAusschuss = false ∧
    ersteLesungAntragZulaessig .entschliessung = false ∧ dritteLesungAntragZulaessig .entschliessung = false := by
  decide

/-- § 74 Abs 3: Eine Debatte über Anträge in der dritten Lesung ist zulässig, wenn der Nationalrat sie beschließt, und dann mit
    einer Redezeit von höchstens fünf Minuten je Rede. -/
def dritteLesungDebatte (beschlossen : Bool) (redezeit : Nat) : Bool := beschlossen && decide (redezeit ≤ 5)

/-- Ohne Beschluss keine Debatte; mit Beschluss bis fünf Minuten, sechs nicht. -/
theorem dritte_lesung_debatte :
    dritteLesungDebatte false 1 = false ∧ dritteLesungDebatte true 5 = true ∧ dritteLesungDebatte true 6 = false := by
  decide

/-! ## Einspruch des Bundesrates (§ 77) -/

/-- § 77 Abs 1: Der Präsident weist den Einspruch in der nächstfolgenden Sitzung nach der Verteilung einem Ausschuss zu (die
    Sitzung am Tag der Verteilung zählt nicht; Lesart). -/
def einspruchZuweisungstag (sitzungen : List Datum) (verteilt : Datum) : Option Datum :=
  (sitzungen.filter (fun s => Datum.lt verteilt s)).head?

/-- Verteilung am 5. Oktober 2027, Sitzungen am 5. und 6. Oktober: Zuweisung am 6. Oktober. -/
theorem einspruch_zuweisung :
    einspruchZuweisungstag [⟨2027, 10, 5⟩, ⟨2027, 10, 6⟩] ⟨2027, 10, 5⟩ = some ⟨2027, 10, 6⟩ := by
  decide +kernel

/-- Der Nationalrat wiederholt den ursprünglichen Gesetzesbeschluss (Art 42 Abs 4 B-VG: Anwesenheit der Hälfte der
    Mitglieder; § 82 GOG-NR: unbedingte Mehrheit): Anwesenheit nach `Beschluesse.haelfteDa`, mehr Ja als Nein. -/
def wiederholungGueltig (anwesend ja nein : Nat) : Bool :=
  Beschluesse.haelfteDa anwesend && Beschluesse.unbedingteMehrheit ja nein

/-- Mit 92 Anwesenden und 50 zu 40: gültig; mit 91 Anwesenden nicht; bei Gleichstand nicht. -/
theorem wiederholung_grenze :
    wiederholungGueltig 92 50 40 = true ∧ wiederholungGueltig 91 50 40 = false ∧ wiederholungGueltig 92 45 45 = false := by
  decide

/-- Hat der Nationalrat gültig beschlossen und wiederholt er den Beschluss nach einem Einspruch gültig (mindestens 92
    Anwesende), ist ein einfaches Gesetz ohne Volksabstimmung beurkundbar (Art 42 B-VG, `BVG.Gesetzgebung`). -/
theorem wiederholung_hebt_einspruch (b : BVG.Gesetzgebung.Beschluss) (br : BVG.Gesetzgebung.BundesratsTeil)
    (v : BVG.Gesetzgebung.Volk) (a j n : Nat) (hb : b.verfassungsrang = false)
    (hg : BVG.Gesetzgebung.beschlussEinfach b.anwesend b.ja b.nein = true) (hbr : br.beharrung = some a)
    (hw : wiederholungGueltig a j n = true)
    (hv : BVG.Gesetzgebung.volksabstimmungErforderlich br.mitgliederBR v = false) :
    BVG.Gesetzgebung.stand b br v = .beurkundbar := by
  have ha : 2 * a ≥ Beschluesse.mitglieder := by
    simp [wiederholungGueltig, Beschluesse.haelfteDa] at hw
    omega
  exact BVG.Gesetzgebung.bundesrat_kann_einfaches_gesetz_nicht_verhindern b br v a hb hg hbr ha hv

end AustrianLawLean.GOGNR.Gesetzgebungsverfahren
