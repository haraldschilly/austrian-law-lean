import AustrianLawLean.PartG.Meldung

/-!
# Meldefristen des PartG für jedes Jahr (Vertiefung zu `PartG.Meldung`)

Fassung: wie `PartG.Meldung` (RIS, geltende Fassung am 9. Dezember 2026; § 4 `NOR40270451`, § 4a `NOR40245739`, § 6 `NOR40269640`, Wortlaut dort). § 5 Abs 7 Satz 3 PartG (`NOR40245733`): „Die Meldung an den Rechnungshof hat in einem maschinenlesbaren und offenen Dateiformat bis zum 30. September des folgenden Jahres zu erfolgen und kann vom Rechnungshof im Falle eines begründeten Ersuchens der Partei oder aus eigenem um eine Nachfrist von bis zu drei Monaten verlängert werden.“
§ 10 Abs 3 Satz 1 PartG (`NOR40245738`): „Die übermittelten Rechenschaftsberichte sind samt der Anlage zu den Gliederungen (§ 5 Abs. 1), […] auf der Website des Rechnungshofs am 1. Jänner des auf das Berichtsjahr zweitfolgenden Jahres mit dem Hinweis auf eine allenfalls noch anhängige Prüfung zu veröffentlichen.“

`PartG.Meldung` rechnet die Fristen und prüft `nachfrist_vor_veroeffentlichung` nur für die Jahre 2020 bis 2040. Dieses Modul beweist die Aussagen für jedes Berichtsjahr, ohne `PartG.Meldung` zu ändern: die Frist samt Nachfrist hat die geschlossene Form 30. des Monats 9 + Nachfrist (`frist_nachfrist_form`), die Nachfrist liegt vor der Veröffentlichung und eine vierte Monatsnachfrist läge dahinter (`vierter_monat_zu_spaet`, die Deckelung bei drei Monaten ist also an der Veröffentlichung scharf), die Terminstufen sind in der gewährten Nachfrist monoton (`termin_monoton`), die Funktion `spendenmeldungFrist` ergibt für jedes Kalenderjahr ab 2000 den 28. Jänner des Folgejahres (`spendenmeldungFrist_allgemein`; rechtlich gilt die Jahresmeldung nach `PartG.Meldung` erst für Kalenderjahre ab 2026), die Aufbewahrung endet für jedes Jahr am 30. September des achten Folgejahres (Lesart von `aufbewahrungBis`, `aufbewahrungBis_allgemein`), die Meldung der Berufsvertretungen liegt immer vor dem Wahlwerbungsbericht (`berufsvertretung_vor_wahlwerbungsbericht`) und die Schwelle der Postleitzahlpflicht liegt in keiner bekannten Zeile der Beträge (Wortlaut und die Tabellenzeilen 2022 bis 2026) unter der Meldeschwelle (`schwellen_geordnet`; `plz_impliziert_meldepflichtig` gilt unter dieser Annahme für jede Einzelspende).

## Rechtsprechung

Keine: `PartG.Meldung` nennt als einzige Entscheidung VwGH Ro 2023/03/0029 (ECLI:AT:VWGH:2023:RO2023030029.J05), die zu den Fristen nichts sagt. Abgefragt am 12. 12. 2026: `ris.py judikatur "PartG 2012 §10" --gericht Vwgh` (15 Treffer, 10 gezeigt; nach den Normenlisten zu § 10 Abs 1 und 5 bis 8 und zu § 6 alter Fassung, keiner zu § 10 Abs 3 oder zu Fristen). Die Sätze hier sind Rechnung aus dem Wortlaut.

## Befunde

* **Die Nachfrist endet in jedem Jahr am 30. des Monats (`frist_nachfrist_form`):** Die Klemmregel greift hier nie, weil September, Oktober, November und Dezember mindestens 30 Tage haben; mit drei Monaten Nachfrist ist das Ende der 30. Dezember des Folgejahres. Gilt unter der Lesart des Modells, dass die Nachfrist „von bis zu drei Monaten“ in ganzen Monaten an das Fristende 30. September angehängt wird (Ende am Tag mit derselben Zahl, wie § 902 Abs 2 ABGB es für Monatsfristen vorsieht; `PartG.Meldung`, „Nicht modelliert“), ohne Verschiebung über Samstag, Sonntag oder Feiertag.
* **Im Modell endet die Frist mit Nachfrist nie nach der Veröffentlichung (`nachfrist_vor_veroeffentlichung_allgemein`)**, für jedes Berichtsjahr und jede in ganzen Monaten gewährte Nachfrist. Mit vier Monaten läge das Ende nach der Veröffentlichung (`vierter_monat_zu_spaet`); das Gesetz begrenzt aber selbst auf drei Monate, der Befund ist also nur, dass die Höchstdauer des Gesetzes vor der Veröffentlichung endet. Der Abstand ist knapp (30. Dezember gegen 1. Jänner) und hängt an der Lesart des ersten Befunds: Würden Fristenden über Samstag, Sonntag und Feiertag verschoben (etwa nach dem Muster des § 33 Abs 2 AVG, dessen Geltung hier offen ist), gälte das nicht in jedem Jahr; für das Berichtsjahr 2027 ist der 30. Dezember 2028 ein Samstag und der 1. Jänner 2029 ein Feiertag.
* **Mehr Nachfrist macht keinen Eingang schlechter (`termin_monoton`)** und ohne Nachfrist gibt es die Stufe „in Nachfrist“ nicht (`ohne_nachfrist_keine_nachfrist`). Das ist eine Eigenschaft des Modells aus dem Wortlaut (Ordnung der Fristenden), keine Aussage über die Sanktionen (`PartG.Sanktionen`).

## Nicht modelliert

* Alles, was `PartG.Meldung` „Nicht modelliert“ nennt: die Rechtslage vor dem 1. Juli 2025, die Pflichtigkeit, die Berechnung ohne Verschiebung über freie Tage und der Inhalt der Berichte.
* Nachfristen, die nicht in ganzen Monaten bemessen sind (Wochen, ein festes Datum): Die Sätze über „jede gewährte Nachfrist“ meinen jede Zahl ganzer Monate (`gewaehrteMonate`).
* Die Sätze `spendenmeldungFrist_allgemein` und `berufsvertretung_vor_wahlwerbungsbericht` für Jahre vor 2000 (die Tageszählung in `Grundlagen.Datum` beginnt 2000); die übrigen Sätze gelten für jedes Jahr.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.MeldungFristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.PartG.Meldung
open AustrianLawLean.PartG.Valorisierung

/-- Geschlossene Form des Fristendes mit Nachfrist (§ 5 Abs 7 Satz 3 PartG): für jedes Berichtsjahr und jede
    gewährte Nachfrist (in Monaten; über drei Monate wird bei drei gedeckelt) ist es der 30. des Monats `9 + min 3 m`
    des Folgejahres. Die Klemmregel von `Datum.plusMonate` greift nie. -/
theorem frist_nachfrist_form (j m : Nat) :
    rechenschaftsberichtFristMitNachfrist j m = ⟨j + 1, 9 + min 3 m, 30⟩ := by
  have h : min 3 m = 0 ∨ min 3 m = 1 ∨ min 3 m = 2 ∨ min 3 m = 3 := by omega
  rcases h with h | h | h | h <;>
    simp [rechenschaftsberichtFristMitNachfrist, rechenschaftsberichtFrist, Datum.plusMonate,
      Datum.tageImMonat, h]

/-- **Für jedes Berichtsjahr und jede in ganzen Monaten gewährte Nachfrist** liegt das Fristende mit Nachfrist vor der Veröffentlichung
    am 1. Jänner des zweitfolgenden Jahres (§ 10 Abs 3 Satz 1 PartG); im Modell ohne Verschiebung über freie Tage (Befunde im Kopf). Ersetzt die Prüfung der Jahre 2020 bis 2040 in
    `PartG.Meldung.nachfrist_vor_veroeffentlichung`. -/
theorem nachfrist_vor_veroeffentlichung_allgemein (j m : Nat) :
    (rechenschaftsberichtFristMitNachfrist j m).lt (veroeffentlichung j) = true := by
  rw [frist_nachfrist_form]
  simp [Datum.lt, veroeffentlichung]

/-- Die Deckelung bei drei Monaten ist an der Veröffentlichung scharf, in ganzen Monaten gezählt: Eine Nachfrist von vier Monaten (die das Gesetz
    nicht erlaubt) läge in jedem Berichtsjahr nach der Veröffentlichung; der 30. Jänner des zweitfolgenden Jahres liegt nach dem 1. Jänner. -/
theorem vierter_monat_zu_spaet (j : Nat) :
    (veroeffentlichung j).lt ((rechenschaftsberichtFrist j).plusMonate 4) = true := by
  simp [Datum.lt, veroeffentlichung, rechenschaftsberichtFrist, Datum.plusMonate, Datum.tageImMonat]

/-- Beispiel zu `frist_nachfrist_form` und `vierter_monat_zu_spaet` für das Berichtsjahr 2027: 30. Dezember 2028
    mit drei Monaten; vier Monate wären der 30. Jänner 2029, nach der Veröffentlichung am 1. Jänner 2029. -/
example :
    rechenschaftsberichtFristMitNachfrist 2027 3 = ⟨2028, 12, 30⟩ ∧
    (rechenschaftsberichtFrist 2027).plusMonate 4 = ⟨2029, 1, 30⟩ ∧ veroeffentlichung 2027 = ⟨2029, 1, 1⟩ := by
  decide

/-- Ohne gewährte Nachfrist gibt es die Stufe „in Nachfrist“ nicht: Der Eingang ist rechtzeitig oder verspätet. -/
theorem ohne_nachfrist_keine_nachfrist (j : Nat) (e : Datum) :
    rechenschaftsberichtTermin j 0 e ≠ .inNachfrist := by
  have h : rechenschaftsberichtFristMitNachfrist j 0 = rechenschaftsberichtFrist j := by
    rw [frist_nachfrist_form]; simp [rechenschaftsberichtFrist]
  unfold rechenschaftsberichtTermin
  rw [h]
  by_cases h1 : e.le (rechenschaftsberichtFrist j) = true <;> simp [h1]

/-- Hilfssatz zu `termin_monoton`: die Dreiteilung rechtzeitig, in Nachfrist, verspätet ist monoton, wenn die zweite
    Bedingung bei längerer Nachfrist nur leichter erfüllt wird. -/
theorem termin_hilfe (A B B' : Prop) [Decidable A] [Decidable B] [Decidable B'] (h : B → B') :
    ((if A then Termin.rechtzeitig else if B then Termin.inNachfrist else Termin.verspaetet) ≠ .verspaetet →
      (if A then Termin.rechtzeitig else if B' then Termin.inNachfrist else Termin.verspaetet) ≠ .verspaetet) ∧
    ((if A then Termin.rechtzeitig else if B then Termin.inNachfrist else Termin.verspaetet) = .rechtzeitig →
      (if A then Termin.rechtzeitig else if B' then Termin.inNachfrist else Termin.verspaetet) = .rechtzeitig) := by
  by_cases hA : A <;> by_cases hB : B <;> by_cases hB' : B' <;> simp_all

/-- **Monotonie in der Nachfrist:** Für jedes Berichtsjahr und jeden Eingang gilt: Ist der Eingang bei `m` Monaten
    Nachfrist nicht verspätet, so ist er es auch bei `m' ≥ m` nicht, und was bei `m` rechtzeitig ist, ist bei jedem `m'`
    rechtzeitig (die Frist ohne Nachfrist hängt von `m` nicht ab). -/
theorem termin_monoton (j m m' : Nat) (e : Datum) (h : m ≤ m') :
    (rechenschaftsberichtTermin j m e ≠ .verspaetet → rechenschaftsberichtTermin j m' e ≠ .verspaetet) ∧
    (rechenschaftsberichtTermin j m e = .rechtzeitig → rechenschaftsberichtTermin j m' e = .rechtzeitig) := by
  unfold rechenschaftsberichtTermin
  rw [frist_nachfrist_form, frist_nachfrist_form]
  simp only [rechenschaftsberichtFrist, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq]
  apply termin_hilfe
  intro hb
  omega

/-- Beispiel zu `termin_monoton`: Ein Eingang am 15. Oktober 2027 für das Berichtsjahr 2026 ist ohne Nachfrist verspätet,
    mit einem Monat Nachfrist (Ende 30. Oktober) in Nachfrist, mit drei Monaten ebenso. -/
example :
    rechenschaftsberichtTermin 2026 0 ⟨2027, 10, 15⟩ = .verspaetet ∧
    rechenschaftsberichtTermin 2026 1 ⟨2027, 10, 15⟩ = .inNachfrist ∧
    rechenschaftsberichtTermin 2026 3 ⟨2027, 10, 15⟩ = .inNachfrist := by
  decide

/-- Die Aufbewahrungsfrist (§ 5 Abs 8 PartG, Lesart von `aufbewahrungBis`) endet für jedes Berichtsjahr am 30. September
    des achten Folgejahres. Ausgewiesen: entfaltet nur die Definition, für jedes Jahr statt für Einzelwerte. -/
theorem aufbewahrungBis_allgemein (j : Nat) : aufbewahrungBis j = ⟨j + 8, 9, 30⟩ := by
  simp [aufbewahrungBis, rechenschaftsberichtFrist, Datum.plusJahre, Datum.plusMonate, Datum.tageImMonat]

/-- Die Funktion `spendenmeldungFrist` (§ 6 Abs 2 Satz 1 PartG: vier Wochen nach Ablauf des Kalenderjahres) ergibt für jedes
    Kalenderjahr ab 2000 den 28. Jänner des Folgejahres, gleichgültig, ob das Kalenderjahr oder das Folgejahr ein Schaltjahr ist.
    Die Grenze 2000 kommt aus der Tageszählung von `Grundlagen.Datum`; rechtlich gilt die Jahresmeldung erst für Kalenderjahre
    ab 2026 (`PartG.Meldung`, „Nicht modelliert“: bis 30. Juni 2025 vierteljährlich). Ohne Verschiebung über freie Tage. -/
theorem spendenmeldungFrist_allgemein (k : Nat) (h : 2000 ≤ k) :
    spendenmeldungFrist k = ⟨k + 1, 1, 28⟩ := by
  unfold spendenmeldungFrist Datum.plusTage
  have hs := Datum.tageVorJahr_succ k h
  have : Datum.toTag ⟨k, 12, 31⟩ + 28 = Datum.toTag ⟨k + 1, 1, 28⟩ := by
    simp only [Datum.toTag, Datum.tageVorMonat]
    cases hk : Datum.schaltjahr k <;> simp [hk] at hs ⊢ <;> omega
  rw [this]
  exact Datum.ofTag_toTag _ (by simp [Datum.gueltig, Datum.tageImMonat]) (by simp only; omega)

/-- Beispiele zu `spendenmeldungFrist_allgemein`: 28. Jänner 2027, 28. Jänner 2029 (2028 ist ein Schaltjahr) und 28. Jänner 2101. -/
example : spendenmeldungFrist 2026 = ⟨2027, 1, 28⟩ ∧ spendenmeldungFrist 2028 = ⟨2029, 1, 28⟩ ∧
    spendenmeldungFrist 2100 = ⟨2101, 1, 28⟩ :=
  ⟨spendenmeldungFrist_allgemein _ (by decide), spendenmeldungFrist_allgemein _ (by decide),
    spendenmeldungFrist_allgemein _ (by decide)⟩

/-- Die Meldung der gesetzlichen beruflichen Vertretungen (§ 4a PartG: vier Wochen ab dem Wahltag) fällt für jeden
    gültigen Wahltag ab 2000 vor das Ende der Frist für den Wahlwerbungsbericht (§ 4 Abs 2 PartG: sechs Monate), und zwar
    um mindestens 153 Tage (sechs Monate sind mindestens 181 Tage, `Datum.monate_laenge`). Lesart: „vier Wochen gerechnet ab dem Wahltag“ sind 28 Tage nach dem Wahltag; zählt der Wahltag mit, wären es 27 Tage und der Abstand mindestens 154, die Untergrenze 153 bleibt richtig. -/
theorem berufsvertretung_vor_wahlwerbungsbericht (w : Datum) (hw : w.gueltig = true) (h2000 : 2000 ≤ w.jahr) :
    Datum.toTag (berufsvertretungMeldeFrist w) + 153 ≤ Datum.toTag (wahlwerbungsberichtFrist w) := by
  have h := (Datum.monate_laenge w 6 hw h2000).1
  have h6 : Datum.monateUntergrenze 6 = 181 := by decide
  unfold berufsvertretungMeldeFrist wahlwerbungsberichtFrist
  rw [Datum.toTag_plusTage]
  omega

/-- Beispiel: Wahltag 29. September 2030: 27. Oktober 2030 gegen 29. März 2031, genau 153 Tage; die Untergrenze wird also erreicht.
    Verglichen werden die Fristenden zweier verschiedener Pflichtiger (Berufsvertretung, Partei), nicht zwei Meldungen derselben Stelle. -/
example : Datum.toTag (berufsvertretungMeldeFrist ⟨2030, 9, 29⟩) + 153 ≤
    Datum.toTag (wahlwerbungsberichtFrist ⟨2030, 9, 29⟩) :=
  berufsvertretung_vor_wahlwerbungsbericht _ (by decide) (by decide)

/-- Zum selben Beispiel: Der Abstand ist genau 153 Tage. -/
example : Datum.toTag (wahlwerbungsberichtFrist ⟨2030, 9, 29⟩) =
    Datum.toTag (berufsvertretungMeldeFrist ⟨2030, 9, 29⟩) + 153 := by
  decide

/-- Die Pflicht zur Meldung der Postleitzahl folgt aus der Pflicht zur Meldung überhaupt, wenn die Schwelle des § 6 Abs 2
    Satz 2 nicht unter der des Satzes 1 liegt. Ausgewiesen: folgt aus den Definitionen und der Annahme allein. -/
theorem plz_impliziert_meldepflichtig (b : Betraege) (h : b.meldeschwelle ≤ b.plzSchwelle) (x : Nat) :
    plzPflichtig b x = true → meldepflichtig b x = true := by
  simp only [plzPflichtig, meldepflichtig, decide_eq_true_eq]
  omega

/-- In keiner bekannten Zeile der Beträge (Ausgangswerte des Gesetzes und die Tabellenzeilen `betraege2022` bis `betraege2026`;
    für 2022 ist `Valorisierung.betraege` nicht festgelegt) liegt die Schwelle der Postleitzahl
    unter der Meldeschwelle; damit gilt `plz_impliziert_meldepflichtig` für jede Einzelspende. -/
theorem schwellen_geordnet :
    ∀ b ∈ [wortlaut, betraege2022, betraege2023, betraege2024, betraege2025, betraege2026],
      b.meldeschwelle ≤ b.plzSchwelle := by
  decide

/-- Review-Ergänzung (Mutationstest, Lücke in `PartG.Meldung`): Die Meldepflicht für Geldspenden zwischen Stichtag und Wahltag gilt erst über 2 500 Euro
    (§ 6 Abs 3 PartG) und nur für Geldspenden: 2 500 Euro genau sind nicht meldepflichtig, 2 500,01 Euro schon, eine Sachspende nie. -/
example : wahlkampfMeldepflichtig true 250000 = false ∧ wahlkampfMeldepflichtig true 250001 = true ∧
    wahlkampfMeldepflichtig false 250001 = false := by decide

end AustrianLawLean.PartG.MeldungFristen
