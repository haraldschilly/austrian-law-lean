import AustrianLawLean.GOGNR.Fristen

/-!
# Ordnungsbestimmungen: Ruf zur Sache, Ordnungsruf, Wortentzug (§§ 101, 102, 103 GOG-NR)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Geschäftsordnungsgesetz 1975 (GOG-NR, Gesetzesnummer 10000576): § 101
(`NOR12008376`), § 102 (`NOR40166739`), § 103 (`NOR12008378`). Die Abfrage mit dem Fassungsdatum 1. Jänner 2028 liefert dieselben
Dokumentnummern: **Eine Fassung ab 2027 ist im RIS nicht kundgemacht.**

Zitate:
* **§ 101 GOG-NR:** „(1) Abschweifungen von der Sache ziehen den Ruf des Präsidenten „zur Sache“ nach sich. (2) Nach dem dritten Rufe „zur Sache“ kann der Präsident dem Redner das Wort entziehen.“
* **§ 102 Abs 1 GOG-NR:** „Wenn jemand, der zur Teilnahme an den Verhandlungen des Nationalrates berechtigt ist, den Anstand oder die Würde des Nationalrates verletzt, beleidigende Äußerungen gebraucht, Anordnungen des Präsidenten nicht Folge leistet oder gegen Geheimhaltungsverpflichtungen aufgrund des Informationsordnungsgesetzes verstößt, spricht der Präsident die Missbilligung darüber durch den Ruf „zur Ordnung“ aus.“
* **§ 102 Abs 2 und 3 GOG-NR:** „Der Präsident kann in einem solchen Falle einen Redner unterbrechen oder ihm das Wort auch völlig entziehen. (3) Wurde einem Abgeordneten ein Ordnungsruf in kurzer Aufeinanderfolge zum wiederholten Mal erteilt, kann der Präsident zugleich verfügen, daß Wortmeldungen desselben für den Rest der Sitzung nicht entgegengenommen werden.“
* **§ 103 Abs 2 GOG-NR:** „Wenn jemand, der zur Teilnahme an den Verhandlungen des Nationalrates berechtigt ist, Anlaß zum Ordnungsruf gegeben hat, kann dieser vom Präsidenten des Nationalrates auch am Schluß derselben Sitzung oder am Beginn der nächsten Sitzung nachträglich ausgesprochen und auch von jedem zur Teilnahme an den Verhandlungen Berechtigten gefordert werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "GOG-NR §101"`, `"GOG-NR §102"` und `"GOG-NR §103"` beim VfGH und beim VwGH, je 0 Treffer. Keine
Rechtsprechung zu diesen Bestimmungen im RIS gefunden.

## Befunde

* **Wortentzug wegen Abschweifung erst nach dem dritten Ruf (`massnahmen`, `wortentzug_erst_nach_dem_dritten_ruf`):** Der erste und zweite Ruf „zur Sache“ lassen nur den Ruf zu, nach dem dritten kann der Präsident das Wort entziehen (**kann**: Ermessen; das Modell gibt die zulässigen Maßnahmen an, nicht die gewählte).
* **Ordnungsruf und Folgen (`massnahmen_ordnungsverletzung`):** Bei einer Verletzung des Anstands oder der Würde sind Ordnungsruf, Unterbrechung und Wortentzug möglich (§ 102 Abs 2: „in einem solchen Falle“); die Sperre für den Rest der Sitzung (Abs 3) erst, wenn der Ordnungsruf „in kurzer Aufeinanderfolge zum wiederholten Mal“ erteilt wurde (`wortmeldesperre_erst_beim_zweiten_ordnungsruf`: der erste Ordnungsruf einer Sitzung genügt nicht, der zweite ja).
* **Nachträglicher Ordnungsruf (`nachtraeglichZulaessig`, `nachtraeglich_grenzen`):** Am Schluss derselben Sitzung oder am Beginn der nächsten; am Beginn der übernächsten nicht mehr.

**Annahmen und Lesarten:** (1) „in kurzer Aufeinanderfolge zum wiederholten Mal“ wird als Zahl der Ordnungsrufe derselben Sitzung gelesen (Parameter `ordnungsrufe`: schon erteilte Ordnungsrufe einschließlich des jetzigen); ob und wann „kurz“ eine Sitzung überschreitet, **entscheidet das Modell nicht**. (2) „Wiederholt“ ist ab dem zweiten Mal erfüllt (Lesart; das Gesetz nennt keine Zahl). (3) Der Anlass des Verstoßes gegen Geheimhaltungsverpflichtungen aufgrund des Informationsordnungsgesetzes ist von diesem Modell nicht eigens abgebildet (jede Ordnungsverletzung hat dieselben Maßnahmen). (4) Sitzungen sind durchnummeriert (Parameter).

## Nicht modelliert

* Ordnungsgelder: § 7a Bundesbezügegesetz (`NOR40166621`, siehe `BezugeG/Anfall.lean`) verweist auf „die gemäß den Bestimmungen des Bundesgesetzes über die Geschäftsordnung des Nationalrates festgesetzten Ordnungsgelder“. Im Hauptteil des GOG-NR (§§ 101 bis 103) gibt es kein Ordnungsgeld; § 54 Abs 2 der Verfahrensordnung für parlamentarische Untersuchungsausschüsse (VO-UA, Anlage 1 zum GOG-NR) sieht in Untersuchungsausschüssen bei fortgesetzter Verletzung des Informationsordnungsgesetzes ein Ordnungsgeld von 500 bis 1 000 Euro vor. Die VO-UA ist nicht Teil dieses Verzeichnisses. (Die Anlage 1 hat eine künftige Fassung: Die Abfrage mit dem Fassungsdatum 1. Jänner 2028 liefert eine andere Dokumentnummer; der Unterschied, den ein Textvergleich zeigt, ist § 17 Abs 1 (das Wort Medienvertretern entfällt im Satz über den Zutritt bei der Anhörung von Auskunftspersonen und Sachverständigen); § 54 ist unverändert. Das Hauptgesetz hat sonst keine künftige Fassung.)
* Das Verlangen eines Rufs „zur Sache“ oder „zur Ordnung“ durch einen anderen Teilnehmer (§ 103 Abs 1; der Präsident entscheidet ohne Berufung an den Nationalrat), Ausschluss von Besuchern (§ 104 ff.) und das Verfahren bei Ordnungsverstößen in Ausschüssen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.Ordnungsruf

/-! ## Maßnahmen -/

/-- Was der Präsident tun kann (bei „kann“ ein Ermessen). -/
inductive Massnahme where
  /-- Ruf „zur Sache“ (§ 101 Abs 1). -/
  | rufZurSache
  /-- Ruf „zur Ordnung“ (§ 102 Abs 1). -/
  | rufZurOrdnung
  /-- Unterbrechung des Redners (§ 102 Abs 2). -/
  | unterbrechung
  /-- Wortentzug (§ 101 Abs 2, § 102 Abs 2). -/
  | wortentzug
  /-- Keine Wortmeldungen für den Rest der Sitzung (§ 102 Abs 3). -/
  | wortmeldesperre
  deriving DecidableEq, Repr

/-- Anlass des Einschreitens. -/
inductive Anlass where
  /-- Abschweifung von der Sache (§ 101): `rufe` ist die Zahl der Rufe „zur Sache“ einschließlich des jetzigen. -/
  | abschweifung (rufe : Nat)
  /-- Verletzung von Anstand oder Würde, Beleidigung, Missachtung von Anordnungen (§ 102 Abs 1): `ordnungsrufe` ist die Zahl der
      Ordnungsrufe einschließlich des jetzigen. -/
  | ordnungsverletzung (ordnungsrufe : Nat)

/-- Die zulässigen Maßnahmen. -/
def massnahmen : Anlass → List Massnahme
  | .abschweifung rufe =>
    Massnahme.rufZurSache :: (if 3 ≤ rufe then [Massnahme.wortentzug] else [])
  | .ordnungsverletzung ordnungsrufe =>
    [Massnahme.rufZurOrdnung, Massnahme.unterbrechung, Massnahme.wortentzug] ++
      (if 2 ≤ ordnungsrufe then [Massnahme.wortmeldesperre] else [])

/-- Der erste und zweite Ruf „zur Sache“ erlauben nur den Ruf, der dritte auch den Wortentzug. -/
theorem wortentzug_erst_nach_dem_dritten_ruf :
    massnahmen (.abschweifung 1) = [.rufZurSache] ∧ massnahmen (.abschweifung 2) = [.rufZurSache] ∧
    massnahmen (.abschweifung 3) = [.rufZurSache, .wortentzug] := by
  decide

/-- Der Ruf „zur Sache“ ist bei jeder Abschweifung zulässig, der Wortentzug nur ab dem dritten Ruf (ausgewiesen: Definitionssatz
    zu `massnahmen`). -/
theorem wortentzug_nur_ab_drei (n : Nat) :
    Massnahme.wortentzug ∈ massnahmen (.abschweifung n) ↔ 3 ≤ n := by
  unfold massnahmen
  by_cases h : 3 ≤ n <;> simp [h]

/-- Bei einer Ordnungsverletzung sind Ordnungsruf, Unterbrechung und Wortentzug möglich, die Sperre für den Rest der Sitzung
    erst ab dem zweiten Ordnungsruf. -/
theorem massnahmen_ordnungsverletzung :
    massnahmen (.ordnungsverletzung 1) = [.rufZurOrdnung, .unterbrechung, .wortentzug] ∧
    massnahmen (.ordnungsverletzung 2) = [.rufZurOrdnung, .unterbrechung, .wortentzug, .wortmeldesperre] := by
  decide

/-- Die Wortmeldesperre ist nur ab dem zweiten Ordnungsruf möglich, und dann immer (ausgewiesen: Definitionssatz zu `massnahmen`). -/
theorem wortmeldesperre_erst_beim_zweiten_ordnungsruf (n : Nat) :
    Massnahme.wortmeldesperre ∈ massnahmen (.ordnungsverletzung n) ↔ 2 ≤ n := by
  unfold massnahmen
  by_cases h : 2 ≤ n <;> simp [h]

/-- Bei jedem Anlass ist wenigstens eine Maßnahme zulässig. -/
theorem immer_eine_massnahme (a : Anlass) : massnahmen a ≠ [] := by
  cases a <;> simp [massnahmen] <;> split <;> simp

/-! ## Nachträglicher Ordnungsruf (§ 103 Abs 2) -/

/-- Zeitpunkt, zu dem ein nachträglicher Ordnungsruf ausgesprochen oder gefordert wird. -/
inductive Zeitpunkt where
  /-- Schluss der Sitzung Nummer `n`. -/
  | schluss (n : Nat)
  /-- Beginn der Sitzung Nummer `n`. -/
  | beginn (n : Nat)
  deriving DecidableEq, Repr

/-- Der Anlass lag in Sitzung `anlassSitzung`: nachträglich ist der Ordnungsruf am Schluss derselben Sitzung oder am Beginn
    der nächsten möglich. -/
def nachtraeglichZulaessig (anlassSitzung : Nat) : Zeitpunkt → Bool
  | .schluss n => decide (n = anlassSitzung)
  | .beginn n => decide (n = anlassSitzung + 1)

/-- Anlass in Sitzung 12: Schluss von 12 und Beginn von 13 ja, Beginn von 14 und Schluss von 13 nicht. -/
theorem nachtraeglich_grenzen :
    nachtraeglichZulaessig 12 (.schluss 12) = true ∧ nachtraeglichZulaessig 12 (.beginn 13) = true ∧
    nachtraeglichZulaessig 12 (.beginn 14) = false ∧ nachtraeglichZulaessig 12 (.schluss 13) = false := by
  decide

end AustrianLawLean.GOGNR.Ordnungsruf
