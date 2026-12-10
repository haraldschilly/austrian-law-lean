import AustrianLawLean.GOGNR.Beschluesse
import AustrianLawLean.Landesverfassung.Untersuchung

/-!
# Minderheitsrechte im Nationalrat: Verlangen mit Mindestzahl (§§ 26, 33, 43, 46, 66, 67, 84, 85, 86 GOG-NR)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Geschäftsordnungsgesetz 1975 (GOG-NR, Gesetzesnummer 10000576): § 26
(`NOR40166714`), § 33 (`NOR40166723`), § 43 (`NOR40166727`), § 46 (`NOR12015924`), § 66 (`NOR12017126`), § 67 (`NOR40166730`),
§ 84 (`NOR12011663`), § 85 (`NOR12008362`), § 86 (`NOR12008363`). Für alle neun Bestimmungen liefert die Abfrage mit dem
Fassungsdatum 1. Jänner 2028 dieselbe Dokumentnummer: **Eine Fassung ab 2027 ist im RIS nicht kundgemacht.**

Zitate:
* **§ 26 Abs 4 GOG-NR:** „Jeder Antrag muß mit Einrechnung des Antragstellers (der Antragsteller) von mindestens fünf Abgeordneten unterstützt sein.“
* **§ 33 Abs 1 GOG-NR:** „Der Nationalrat kann aufgrund eines schriftlichen Antrags, der unter Einrechnung des Antragstellers (der Antragsteller) von mindestens fünf Abgeordneten unterstützt sein muss, einen Beschluss auf Einsetzung eines Untersuchungsausschusses fassen. Darüber hinaus ist auf Verlangen von mindestens 46 seiner Mitglieder ein Untersuchungsausschuss einzusetzen.“
* **§ 33 Abs 4 Satz 2 bis 5 GOG-NR:** „Fünf Abgeordnete können eine solche verlangen. Die Debatte erfolgt nach Erledigung der Tagesordnung und richtet sich nach den §§ 57a und 57b. Von Abgeordneten, die demselben Klub angehören, kann nur ein solches Verlangen pro Sitzungswoche eingebracht werden. Wird ein solches Verlangen von Abgeordneten mehrerer Klubs unterstützt, ist es dem Klub, dem der Erstunterzeichner angehört, anzurechnen.“
* **§ 33 Abs 9 Satz 1 GOG-NR:** „Insoweit der Geschäftsordnungsausschuss ein Verlangen gemäß Abs. 1 nicht für gänzlich oder teilweise unzulässig erachtet, gilt der Untersuchungsausschuss mit Beginn der Behandlung des Berichts als in diesem Umfang eingesetzt und die Beschlüsse gemäß § 3 Abs. 5 VO-UA werden wirksam.“
* **§ 43 Abs 3 Satz 1 GOG-NR:** „Unbeschadet der Bestimmungen betreffend die Debatte zur Geschäftsbehandlung (§ 59 Abs. 3) können fünf Abgeordnete vor Eingang in die Tagesordnung schriftlich eine Debatte über Anträge gemäß Abs. 1 oder 2 verlangen.“
* **§ 46 Abs 2 Satz 2 GOG-NR:** „Wenn es die Bundesregierung oder mindestens ein Drittel der Abgeordneten oder der Bundesrat verlangt, ist der Bundespräsident verpflichtet, den Nationalrat zu einer außerordentlichen Tagung einzuberufen, und zwar so, daß der Nationalrat spätestens binnen zwei Wochen nach Eintreffen des Verlangens beim Bundespräsidenten zusammentritt.“
* **§ 46 Abs 6 GOG-NR:** „Der Präsident ist innerhalb einer Tagung verpflichtet, eine Sitzung einzuberufen, und zwar so, daß der Nationalrat innerhalb von acht Tagen – Samstage, Sonn- und Feiertage nicht eingerechnet – zusammentritt, wenn dies unter Angabe eines Themas 20 Abgeordnete verlangen, wobei jeder Abgeordnete ein solches Verlangen nur einmal im Jahr unterstützen darf. Gehören einem Klub weniger als 20 Abgeordnete an, so kann ein solches Verlangen einmal pro Jahr dennoch gültig gestellt werden, wenn dieses von allen Abgeordneten, die einem solchen Klub angehören, unterstützt wird. Auch in diesem Fall darf kein Abgeordneter mehr als ein solches Verlangen unterstützen.“
* **§ 46 Abs 7 GOG-NR:** „Der Präsident ist innerhalb einer Tagung verpflichtet, eine Sitzung innerhalb derselben Frist wie in Abs. 6 einzuberufen, wenn dies von einem Drittel der Abgeordneten oder der Bundesregierung verlangt wird.“
* **§ 66 Abs 4 Satz 1 GOG-NR:** „Wenn wenigstens 20 Abgeordnete vor Eingang in das Abstimmungsverfahren schriftlich die Durchführung einer namentlichen Abstimmung verlangen, ist diesem Verlangen ohne weiteres stattzugeben.“
* **§ 66 Abs 6 Satz 1 GOG-NR:** „Wenn dies fünf Abgeordnete verlangen, hat die geheime Abstimmung in Wahlzellen zu erfolgen.“
* **§ 67 Abs 1 GOG-NR:** „Wenn ein Fünftel der Abgeordneten es schriftlich verlangt, ist die Abstimmung 1. über eine Entschließung, durch die der Bundesregierung oder einzelnen ihrer Mitglieder das Vertrauen versagt werden soll (Art. 74 Abs. 1 B-VG), und 2. über einen Gesetzesvorschlag betreffend die Auflösung des Nationalrates (Art. 29 Abs. 2 B-VG) auf den zweitnächsten Werktag zu vertagen.“
* **§ 84 Abs 1 GOG-NR:** „Jeder Gesetzesbeschluß des Nationalrates ist nach Beendigung des Verfahrens gemäß Art. 42 B-VG, jedoch vor seiner Beurkundung durch den Bundespräsidenten, einer Volksabstimmung zu unterziehen, wenn der Nationalrat es beschließt oder die Mehrheit der Abgeordneten es verlangt.“
* **§ 85 GOG-NR:** „Eine Teiländerung der Bundesverfassung ist nach Beendigung des Verfahrens gemäß Art. 42 B-VG, jedoch vor der Beurkundung durch den Bundespräsidenten, einer Abstimmung des gesamten Bundesvolkes zu unterziehen, wenn dies von einem Drittel der Abgeordneten verlangt wird.“
* **§ 86 Abs 1 Satz 1 GOG-NR:** „Ein Drittel der Abgeordneten kann gemäß Art. 140 Abs. 1 B-VG begehren, daß entweder ein Bundesgesetz seinem ganzen Inhalte nach oder daß bestimmte Stellen eines solchen Gesetzes vom Verfassungsgerichtshof als verfassungswidrig aufgehoben werden.“

Die Quoren des B-VG selbst (Art 43, Art 44 Abs 3, Art 140 Abs 1 Z 2) stehen in `BVG/Gesetzgebung.lean`; die Minderheitsrechte der Länder bei Untersuchungsausschüssen in `Landesverfassung/Untersuchung.lean`. Dieses Modul wiederholt sie nicht, sondern vergleicht (`bund_ein_viertel`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "GOG-NR §33" --gericht Vfgh` (3 Treffer, gelesen). Alle drei betreffen Verfahren nach Art 138b B-VG zu einzelnen Untersuchungsausschüssen. Der Rechtssatz mit Bezug zur Einsetzung (VfGH UA1/2024 vom 29. 2. 2024, `ECLI:AT:VFGH:2024:UA1.2024`, Sammlungsnummer 20665): „Die Einsetzung eines Untersuchungsausschusses bzw die Festlegung des Untersuchungsgegenstandes ist auch dann rechtswirksam, wenn der Untersuchungsgegenstand gegen die Bestimmungen des Art53 B‑VG verstoßen sollte; ein im Lichte des Art53 B‑VG unzulässiger Untersuchungsgegenstand bewirkt daher nicht dessen absolute Nichtigkeit.“ Das Modell übernimmt daraus nur, dass die Frage, ob der Untersuchungsgegenstand verfassungswidrig ist, den Eintritt der Einsetzung nicht verändert (`verfassungswidriger_gegenstand_aendert_nichts`); über die Rechtmäßigkeit einzelner Beschlüsse (Art 138b B-VG, VO-UA) sagt das Modell nichts. Die weiteren Treffer (UA2/2021 `ECLI:AT:VFGH:2021:UA2.2021`, UA4/2020 `ECLI:AT:VFGH:2021:UA4.2020`) betreffen Persönlichkeitsrechte und die Begründung eines Bestreitungsbeschlusses, keine Minderheitsrechte nach den hier modellierten Schwellen. Zu den übrigen Bestimmungen dieses Moduls (§§ 26, 43, 46, 66, 67, 84 bis 86) wurde keine Rechtsprechung abgefragt; die Abfragen zu § 82 (siehe `GOGNR/Beschluesse.lean`) ergaben null Treffer.

## Befunde

* **Ein Viertel genügt für einen Untersuchungsausschuss, ein Drittel für eine außerordentliche Tagung (`untersuchungsausschuss_unter_drittel`):** Das Verlangen auf Einsetzung braucht 46 der 183 Mitglieder (ein Viertel, aufgerundet, `bund_ein_viertel`), die Einberufung einer außerordentlichen Tagung, die Vertagung nach § 85, das Begehren nach § 86 und das Sitzungsverlangen nach § 46 Abs 7 jeweils 61 (ein Drittel).
* **Fünf Abgeordnete reichen für Anträge, Debatten und Wahlzellen (`erforderlich_grenze`), 20 für eine namentliche Abstimmung oder eine Sitzung:** Das Verlangen nach § 46 Abs 6 ist mit 20 Abgeordneten gültig, mit 19 nicht; Klubs mit weniger als 20 Mitgliedern können es einmal im Jahr stellen, wenn alle Mitglieder unterschreiben (`sitzung_klub_alle`).
* **Jede Schwelle ist beidseitig gesichert (`erforderlich_grenze`):** Für jedes Recht gilt es mit der erforderlichen Zahl und nicht mit einer weniger; mit mehr Unterstützern geht ein Recht nie verloren (`ausgeuebt_mono`).
* **Keine Minderheit kann die Volksabstimmung nach Art 43 verlangen (`minderheit_nicht_mehrheit`):** § 84 Abs 1 verlangt die Mehrheit der Abgeordneten (92); alle anderen Rechte liegen darunter.
* **Verlangen und Klub (`debatte_verlangen`, `angerechnet_an_klub`):** Ein Verlangen auf Debatte nach § 33 Abs 4 ist nur zulässig, wenn der Klub in der Sitzungswoche noch keines eingebracht hat; wird es von mehreren Klubs unterstützt, wird es dem Klub des Erstunterzeichners angerechnet, sonst dem des nächsten Unterzeichners mit Klub.

**Annahmen und Lesarten:** (1) Die Zahl der Abgeordneten ist 183 (`BVG.Verfassungsgesetz.mitglieder`). „Ein Drittel“, „ein Viertel“ und „ein Fünftel“ rechnet das Modell mit der kleinsten ganzen Zahl, die den Bruchteil erreicht (aufgerundet, `Landesverfassung.Untersuchung.mindestzahl`); nur für das Viertel nennt § 33 Abs 1 selbst die Zahl 46. Für das Fünftel in § 67 Abs 1 (37) und das Drittel (61) ist das eine Lesart des Wortlauts („ein Fünftel der Abgeordneten“); eine Rundungsregel steht im GOG-NR nicht. (2) **Mehrheit der Abgeordneten (§ 84 Abs 1):** mehr als die Hälfte der 183, das sind 92. (3) Die Unterstützer zählen einschließlich des Antragstellers („mit Einrechnung“, § 26 Abs 4, § 33 Abs 1); bei den Verlangen der anderen Paragraphen (fünf Abgeordnete können verlangen) zählen alle Verlangenden. (4) Die Einsetzung eines Untersuchungsausschusses aufgrund eines Verlangens setzt voraus, dass der Geschäftsordnungsausschuss das Verlangen nicht für unzulässig erachtet (§ 33 Abs 9); ob es unzulässig ist, ist ein Parameter (Rechtsfrage, `ausschussHaeltFuerUnzulaessig`). (5) **§ 46 Abs 6:** „einem Klub“ liest das Modell als einem einzigen Klub mit weniger als 20 Mitgliedern, dessen Mitglieder alle unterstützen; ob das Verlangen eines solchen Klubs auch gültig ist, wenn einzelne Mitglieder bereits ein anderes Verlangen unterstützt haben, entscheidet das Modell nach dem Wortlaut („darf kein Abgeordneter mehr als ein solches Verlangen unterstützen“): nein (`jede_unterstuetzung_erstmalig`).

## Nicht modelliert

* Die Fristen der Verlangen (zwei Wochen, acht Tage ohne Samstage, Sonn- und Feiertage; vier Wochen bei Untersuchungsausschüssen): siehe `GOGNR/Fristen.lean`; die Verfahrensordnung für parlamentarische Untersuchungsausschüsse (VO-UA, Anlage 1 zum GOG-NR) ist ein eigenes Gesetz und nicht Teil dieses Moduls.
* Die weiteren Verlangen von fünf Abgeordneten (§§ 74a, 92, 93, 97a): siehe `GOGNR/Anfragen.lean`; die weiteren Minderheitsrechte der Geschäftsordnung (Verlangen von 20 Abgeordneten nach § 66 Abs 2 auf namentliche Aufnahme der Stimmen in das Protokoll, Antrag auf geheime Abstimmung).
* Wer zu einem Klub gehört (§ 7); die Prüfung der Unterschriften; die Unterstützungsfrage durch Erheben von den Sitzen (§ 26 Abs 5).
* Die Auswirkungen der Verlangen auf Mehrheitsbeschlüsse (etwa die Beschlussfassung über die Volksabstimmung selbst).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.Minderheitsrechte

open Beschluesse (mitglieder)
open Landesverfassung.Untersuchung (mindestzahl)

/-- Rechte, die eine bestimmte Zahl von Abgeordneten ausüben können. -/
inductive Recht where
  /-- § 33 Abs 1 Satz 2: Verlangen auf Einsetzung eines Untersuchungsausschusses (46 Mitglieder). -/
  | untersuchungsausschussVerlangen
  /-- § 33 Abs 1 Satz 1, § 26 Abs 4: Antrag auf Einsetzung eines Untersuchungsausschusses (fünf Abgeordnete unterstützen, der Nationalrat beschließt). -/
  | untersuchungsausschussAntrag
  /-- § 26 Abs 4: Unterstützung eines Selbständigen Antrages. -/
  | selbstaendigerAntrag
  /-- § 33 Abs 4 und § 43 Abs 3: Verlangen einer Debatte (Untersuchungsausschuss, Fristsetzung). -/
  | debatteVerlangen
  /-- § 66 Abs 6: geheime Abstimmung in Wahlzellen. -/
  | wahlzellen
  /-- § 66 Abs 4: namentliche Abstimmung. -/
  | namentlicheAbstimmung
  /-- § 46 Abs 6: Einberufung einer Sitzung unter Angabe eines Themas (20 Abgeordnete). -/
  | sitzungVerlangen
  /-- § 46 Abs 2 und 7: außerordentliche Tagung, Sitzung auf Verlangen eines Drittels. -/
  | ausserordentlicheTagung
  /-- § 67 Abs 1: Vertagung der Abstimmung über ein Misstrauensvotum oder die Auflösung des Nationalrates (ein Fünftel). -/
  | vertagung
  /-- § 85: Volksabstimmung über eine Teiländerung der Bundesverfassung (ein Drittel). -/
  | volksabstimmungTeilaenderung
  /-- § 86 Abs 1: Begehren auf Aufhebung eines Bundesgesetzes durch den Verfassungsgerichtshof (ein Drittel). -/
  | gesetzespruefung
  /-- § 84 Abs 1: Verlangen einer Volksabstimmung nach Art 43 B-VG (Mehrheit der Abgeordneten). -/
  | volksabstimmungMehrheit
  deriving DecidableEq, Repr

/-- Mindestzahl der Abgeordneten, die das Recht ausüben können (183 Mitglieder). -/
def erforderlich : Recht → Nat
  | .untersuchungsausschussVerlangen => 46
  | .untersuchungsausschussAntrag => 5
  | .selbstaendigerAntrag => 5
  | .debatteVerlangen => 5
  | .wahlzellen => 5
  | .namentlicheAbstimmung => 20
  | .sitzungVerlangen => 20
  | .ausserordentlicheTagung => mindestzahl 1 3 mitglieder
  | .vertagung => mindestzahl 1 5 mitglieder
  | .volksabstimmungTeilaenderung => mindestzahl 1 3 mitglieder
  | .gesetzespruefung => mindestzahl 1 3 mitglieder
  | .volksabstimmungMehrheit => mitglieder / 2 + 1

/-- Eine Gruppe von `n` Abgeordneten kann das Recht ausüben (Mindestzahl erreicht). -/
def ausgeuebt (r : Recht) (n : Nat) : Bool := decide (erforderlich r ≤ n)

/-- Die Zahl 46 in § 33 Abs 1 ist ein Viertel von 183 (aufgerundet, wie bei den Ländern). -/
theorem bund_ein_viertel : mindestzahl 1 4 mitglieder = 46 ∧ mindestzahl 1 4 mitglieder = erforderlich .untersuchungsausschussVerlangen := by
  decide

/-- Die Schwellen in Zahlen (183 Mitglieder): ein Drittel 61, ein Fünftel 37, Mehrheit 92. -/
theorem schwellen_in_zahlen :
    erforderlich .ausserordentlicheTagung = 61 ∧ erforderlich .vertagung = 37 ∧
    erforderlich .volksabstimmungMehrheit = 92 ∧ erforderlich .gesetzespruefung = 61 := by
  decide

/-- Zu jedem Recht: mit der erforderlichen Zahl ausgeübt, mit einem Abgeordneten weniger nicht (beidseitig gesichert). -/
theorem erforderlich_grenze (r : Recht) :
    ausgeuebt r (erforderlich r) = true ∧ ausgeuebt r (erforderlich r - 1) = false := by
  cases r <;> decide

/-- Mit mehr Unterstützern geht kein Recht verloren. -/
theorem ausgeuebt_mono (r : Recht) (n m : Nat) (h : n ≤ m) (hn : ausgeuebt r n = true) : ausgeuebt r m = true := by
  simp only [ausgeuebt, decide_eq_true_eq] at hn ⊢
  omega

/-- Außer der Volksabstimmung nach Art 43 (Mehrheit der Abgeordneten) liegt jedes Recht unter der Mehrheit:
    das sind echte Minderheitsrechte. -/
theorem minderheit_nicht_mehrheit (r : Recht) (h : r ≠ .volksabstimmungMehrheit) :
    erforderlich r < erforderlich .volksabstimmungMehrheit := by
  cases r <;> first | exact absurd rfl h | decide

/-- Ein Viertel genügt für den Untersuchungsausschuss, für die außerordentliche Tagung braucht es ein Drittel:
    46 sind weniger als 61. -/
theorem untersuchungsausschuss_unter_drittel :
    erforderlich .untersuchungsausschussVerlangen < erforderlich .ausserordentlicheTagung := by
  decide

/-- Die beiden Schwellen, an denen Fünferrechte und Zwanzigerrechte hängen, im Vergleich: Wahlzellen (5) gegen
    namentliche Abstimmung (20). -/
theorem fuenf_gegen_zwanzig :
    ausgeuebt .wahlzellen 5 = true ∧ ausgeuebt .namentlicheAbstimmung 5 = false ∧
    ausgeuebt .namentlicheAbstimmung 20 = true ∧ ausgeuebt .namentlicheAbstimmung 19 = false := by
  decide

/-! ## Sitzung auf Verlangen (§ 46 Abs 6) -/

/-- § 46 Abs 6: Das Verlangen einer Sitzung unter Angabe eines Themas ist gültig, wenn
    * jeder Unterstützer es im Jahr nur einmal unterstützt (`erstmalig`), und
    * es 20 Abgeordnete verlangen oder ein Klub mit weniger als 20 Mitgliedern (`klub = some k`) es einmal im Jahr
      stellt, wobei alle Mitglieder dieses Klubs unterstützen (`unterstuetzer = k`). -/
def sitzungVerlangenGueltig (unterstuetzer : Nat) (klub : Option Nat) (erstmalig klubSchonImJahr : Bool) : Bool :=
  erstmalig &&
    (decide (20 ≤ unterstuetzer) ||
      match klub with
      | some k => decide (0 < k ∧ k < 20 ∧ unterstuetzer = k) && !klubSchonImJahr
      | none => false)

/-- Grenzen: 20 Abgeordnete verlangen eine Sitzung, 19 ohne Klub nicht. -/
theorem sitzung_grenze :
    sitzungVerlangenGueltig 20 none true false = true ∧ sitzungVerlangenGueltig 19 none true false = false := by
  decide

/-- Ein Klub mit 8 Mitgliedern kann es mit allen 8 Unterschriften einmal im Jahr verlangen, nicht mit 7 und nicht ein
    zweites Mal; ein Klub mit 20 Mitgliedern fällt unter die Regel für 20. -/
theorem sitzung_klub_alle :
    sitzungVerlangenGueltig 8 (some 8) true false = true ∧ sitzungVerlangenGueltig 7 (some 8) true false = false ∧
    sitzungVerlangenGueltig 8 (some 8) true true = false ∧ sitzungVerlangenGueltig 20 (some 20) true true = true := by
  decide

/-- § 46 Abs 6: Jeder Abgeordnete darf ein solches Verlangen nur einmal im Jahr unterstützen. Hat ein Unterstützer schon ein
    anderes Verlangen unterstützt, ist das Verlangen ungültig, auch mit 20 oder mehr Unterstützern. -/
theorem jede_unterstuetzung_erstmalig (u : Nat) (k : Option Nat) (b : Bool) :
    sitzungVerlangenGueltig u k false b = false := by
  simp [sitzungVerlangenGueltig]

/-! ## Verlangen einer Debatte und Klub (§ 33 Abs 4, § 43 Abs 3) -/

/-- § 33 Abs 4 Satz 2 und 4, § 43 Abs 3: Fünf Abgeordnete können die Debatte verlangen, doch von Abgeordneten desselben
    Klubs nur ein Verlangen pro Sitzungswoche (`bisherDesKlubs`: schon eingebrachte Verlangen des Klubs in der Woche). -/
def debatteVerlangenZulaessig (verlangende bisherDesKlubs : Nat) : Bool :=
  ausgeuebt .debatteVerlangen verlangende && decide (bisherDesKlubs = 0)

/-- Fünf Verlangende genügen, vier nicht; ist das Kontingent des Klubs in der Woche verbraucht, ist ein weiteres
    Verlangen unzulässig. -/
theorem debatte_verlangen :
    debatteVerlangenZulaessig 5 0 = true ∧ debatteVerlangenZulaessig 4 0 = false ∧
    debatteVerlangenZulaessig 5 1 = false := by
  decide

/-- § 33 Abs 4 Satz 5 und 6: Wird das Verlangen von Abgeordneten mehrerer Klubs unterstützt, ist es dem Klub des
    Erstunterzeichners anzurechnen; gehört dieser keinem Klub an, gilt das für den Zweitunterzeichner und so weiter.
    Die Liste enthält je Unterzeichner in der Reihenfolge der Unterschriften den Klub (`none`: klublos). -/
def angerechnetAnKlub (unterzeichner : List (Option Nat)) : Option Nat :=
  unterzeichner.findSome? id

/-- Klub 3 hat den Erstunterzeichner: ihm wird angerechnet, auch wenn Klub 2 mitunterschreibt; ist der
    Erstunterzeichner klublos, zählt der Zweitunterzeichner; nur Klublose: keinem Klub. -/
theorem angerechnet_an_klub :
    angerechnetAnKlub [some 3, some 2, none] = some 3 ∧ angerechnetAnKlub [none, some 2, some 3] = some 2 ∧
    angerechnetAnKlub [none, none] = none := by
  decide

/-! ## Einsetzung eines Untersuchungsausschusses (§ 33 Abs 1 und 9) -/

/-- Auf welchem Weg ein Untersuchungsausschuss eingesetzt wird. -/
inductive Einsetzung where
  /-- Auf Verlangen von mindestens 46 Mitgliedern (§ 33 Abs 1 Satz 2). -/
  | aufVerlangen
  /-- Durch Beschluss des Nationalrates aufgrund eines unterstützten Antrags (§ 33 Abs 1 Satz 1). -/
  | aufBeschluss
  /-- Weder noch. -/
  | nichtEingesetzt
  deriving DecidableEq, Repr

/-- § 33 Abs 1: `verlangende` Mitglieder, `antragsUnterstuetzer` (einschließlich der Antragsteller), `beschluss`: der
    Nationalrat hat die Einsetzung beschlossen (mit der Mehrheit nach § 82 Abs 1). Das Verlangen wirkt, wenn es der
    Geschäftsordnungsausschuss nicht für unzulässig erachtet (`ausschussHaeltFuerUnzulaessig`, Abs 9). Ob der
    Untersuchungsgegenstand mit Art 53 B-VG vereinbar ist (`gegenstandVerfassungswidrig`), ändert den Weg nicht
    (VfGH UA1/2024). -/
def einsetzungsweg (verlangende antragsUnterstuetzer : Nat) (beschluss ausschussHaeltFuerUnzulaessig
    gegenstandVerfassungswidrig : Bool) : Einsetzung :=
  let _ := gegenstandVerfassungswidrig
  if ausgeuebt .untersuchungsausschussVerlangen verlangende && !ausschussHaeltFuerUnzulaessig then .aufVerlangen
  else if ausgeuebt .untersuchungsausschussAntrag antragsUnterstuetzer && beschluss then .aufBeschluss
  else .nichtEingesetzt

/-- Jeder Weg kommt vor: 46 Verlangende, 45 nicht (dann nur über den Antrag mit Beschluss), und mit 4 Unterstützern
    ohne Verlangen gar nicht. -/
theorem einsetzungswege :
    einsetzungsweg 46 0 false false false = .aufVerlangen ∧ einsetzungsweg 45 5 true false false = .aufBeschluss ∧
    einsetzungsweg 45 5 false false false = .nichtEingesetzt ∧ einsetzungsweg 45 4 true false false = .nichtEingesetzt ∧
    einsetzungsweg 46 5 true true false = .aufBeschluss := by
  decide

/-- Nach VfGH UA1/2024 ist die Einsetzung auch bei einem Verstoß des Untersuchungsgegenstandes gegen Art 53 B-VG rechtswirksam
    (keine absolute Nichtigkeit). Ausgewiesen: Definitionssatz zu `einsetzungsweg`, das den Parameter nicht verwendet; der Satz
    beweist nur diese Konstruktion, nicht den Rechtssatz. Ob das Verlangen vom Geschäftsordnungsausschuss für ganz oder teilweise
    unzulässig erklärt wird (`ausschussHaeltFuerUnzulaessig`, § 33 Abs 9, Art 138b Abs 1 Z 1 B-VG), bleibt ein eigener Parameter und
    kann die Einsetzung verhindern. -/
theorem verfassungswidriger_gegenstand_aendert_nichts (v a : Nat) (b h : Bool) :
    einsetzungsweg v a b h true = einsetzungsweg v a b h false := by
  simp [einsetzungsweg]

end AustrianLawLean.GOGNR.Minderheitsrechte
