import AustrianLawLean.LandesAbg.Wohnsitzabgaben

/-!
# Wiener Dienstgeberabgabe („U-Bahn-Steuer“, Wr. Dienstgeberabgabegesetz – WDGAG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land Wien --datum 2026-12-07`, Gesetzesnummer 20000133, zuletzt geändert durch LGBl. Nr. 47/2022). Die Fassung ab
1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist gleich (gleiche Dokumente, gleiche Inkrafttretensdaten); im Landesgesetzblatt
(Landesgesetzblatt-Suche, `LgblAuth`) wurde seit 1. 1. 2025 keine Änderung gefunden.

Die Dienstgeberabgabe ist eine **Landes- und Gemeindeabgabe der Stadt Wien**: Der **Dienstgeber** zahlt für jedes Dienstverhältnis mit Beschäftigungsort in Wien
**2 Euro je Dienstnehmer und angefangene Woche**; die Einzahlungen fließen der Stadt Wien zu und sind **zur Errichtung einer Untergrundbahn zu verwenden** (§ 9).
Die Abgabe wird vom Dienstgeber selbst berechnet und bis zum 15. Tag jedes Monats für den Vormonat entrichtet; bis 31. März ist die Abgabenschuld des Vorjahres zu erklären.

| Bestimmung | Inhalt | RIS-Dokument |
|---|---|---|
| § 1 | Abgabe für das Bestehen eines Dienstverhältnisses in Wien | `LWI40002541` |
| § 2 | Beschäftigungsort, feste Arbeitsstätte, Dienstverhältnis | `LWI40002542` |
| § 3 | Befreiungen (lit a bis h) | `LWI40015633` |
| § 4, § 5 | Abgabepflichtiger, Höhe: 2 Euro je Dienstnehmer und angefangene Woche | `LWI40002544`, `LWI40002545` |
| § 6, § 7 | Entrichtung und Erklärung, Rückerstattung bei Kleinstentgelt | `LWI40015634`, `LWI40002548` |
| § 9 | Verwendung für die Untergrundbahn | `LWI40015635` |

Zitate (Wortlaut RIS):
* **§ 1 (`LWI40002541`):** „Für das Bestehen eines Dienstverhältnisses in Wien hat der Dienstgeber eine Abgabe nach den Bestimmungen dieses Gesetzes zu entrichten.“
* **§ 2 Abs 1 (`LWI40002542`):** „Ein Dienstverhältnis besteht dann in Wien, wenn der Beschäftigungsort des Dienstnehmers in Wien liegt.“
* **§ 3 (`LWI40015633`):** „Von der Abgabe sind befreit: a) Gebietskörperschaften mit Ausnahme der von ihnen verwalteten Betriebe, Unternehmungen, Anstalten, Stiftungen und Fonds; b) Dienstverhältnisse, bei denen der Dienstnehmer das 55. Lebensjahr überschritten hat;“ und „d) Lehrverhältnisse im Sinne des Berufsausbildungsgesetzes“, „e) Dienstverhältnisse, bei denen die vom Dienstnehmer zu leistende Arbeitszeit wöchentlich das Ausmaß von zehn Stunden nicht übersteigt; f) Dienstverhältnisse mit Hausbesorgern;“
  „g) Dienstverhältnisse während der Zeit, für die ein gesetzliches Beschäftigungsverbot für werdende Mütter und ein gesetzliches Beschäftigungsverbot nach der Entbindung besteht. Ebenso Dienstverhältnisse während der Zeit, für die ein auf einem gesetzlichen Anspruch beruhender Karenzurlaub gewährt wird. h) Dienstverhältnisse während der Zeit, in der der Dienstnehmer den ordentlichen oder außerordentlichen Präsenzdienst oder den Zivildienst leistet.“
* **§ 4 und § 5 (`LWI40002544`, `LWI40002545`):** „Abgabepflichtig ist jeder Dienstgeber (physische oder juristische Person), der mindestens einen Dienstnehmer im Sinne des § 1 beschäftigt.“ und „Die Abgabe beträgt für jeden Dienstnehmer und für jede angefangene Woche eines bestehenden Dienstverhältnisses 2 Euro.“
* **§ 7 Abs 1 (`LWI40002548`):** „Über Antrag ist Abgabepflichtigen die bereits geleistete Abgabe rückzuerstatten, wenn die Summe der von ihnen aus Dienstverhältnissen zu leistenden Entgelte im vorangegangenen Kalenderjahr monatlich 218,02 Euro nicht erreicht und das steuerpflichtige Einkommen im gleichen Zeitraum (Kalenderjahr) 2 180,19 Euro nicht überstiegen hat. Dieser Betrag erhöht sich für den Ehegatten oder dem eingetragenen Partner um 20 v. H. und für jede Person, für die der Abgabepflichtige kraft Gesetzes zu einer Unterhaltsleistung verpflichtet ist, um je weitere 10 v. H.“
* **§ 9 (`LWI40015635`):** „Die Einzahlungen der Abgabe fließen der Stadt Wien zu und sind zur Errichtung einer Untergrundbahn zu verwenden.“

## Rechtsprechung

* VfGH 17. 6. 1992, G35/92 (Wr. Dienstgeberabgabegesetz §§ 1 und 4): Rechtssatz: Der Individualantrag auf Aufhebung wurde zurückgewiesen; der Antragsteller hätte die Möglichkeit, einen **Antrag auf Rückerstattung der im Wege der Selbstbemessung entrichteten Abgabe** zu stellen und darin die Verfassungswidrigkeit des Gesetzes geltend zu machen
  (zur Rückerstattung bei Kleinstentgelt nach § 7 siehe die Befunde). Zur Landeskompetenz zitiert VfGH G144/87 (1988) das Erkenntnis VfSlg. 6755/1972 („Wr. Dienstgeberabgabe“) für den Satz, dass die bundesstaatliche Ordnung bei Landesangelegenheiten einen Gleichheitsvergleich zwischen Ländern ausschließt; dieses Erkenntnis selbst wurde hier nicht gelesen.
* Die VfGH-Entscheidung B514/04 betrifft die **Bundes**-Dienstgeberabgabe für geringfügig Beschäftigte (DAG) und nicht die Wiener Abgabe. **Rechtsprechung mit Zahlen** zur Wiener Dienstgeberabgabe liegt nicht vor (kein Rechtssatz mit durchgerechnetem Betrag);
  der **Fall** (`Faelle.Landesabgaben2`) ist erfunden und kein Praxisfall.

## Befunde

* **Eine der wenigen Abgaben mit Zweckbindung im Gesetz.** Die Einzahlungen sind „zur Errichtung einer Untergrundbahn zu verwenden“ (§ 9); die Abgabe heißt daher „U-Bahn-Steuer“ (Ausgewiesen: Der Wortlaut des Gesetzes nennt keinen Namen dafür).
* **Zehn Wochenstunden sind befreit, zehn Stunden und eine Minute nicht.** Die Befreiung nach lit e gilt nur, solange die Arbeitszeit „wöchentlich das Ausmaß von zehn Stunden nicht übersteigt“; bei zehn Stunden und einer Minute ist die Abgabe voll geschuldet (`wochenstunden_grenze`).
* **Die Altersbefreiung hängt am überschrittenen 55. Lebensjahr.** Wer mit 55 Jahren (vollendet) noch im Dienstverhältnis steht, hat das 55. Lebensjahr überschritten (Lesart: die Befreiung beginnt mit dem 55. Geburtstag, nicht mit dem 56.; der Wortlaut nennt keinen Stichtag, `alter_grenze`).
* **Befreit sind Zeiten, nicht ganze Dienstverhältnisse.** Mutterschutz, Karenz, Präsenz- und Zivildienst befreien nur „während der Zeit“; für die übrigen angefangenen Wochen des Dienstverhältnisses bleibt die Abgabe geschuldet (das Modell nimmt die abgabepflichtigen Wochen als Eingabe, `wochen`).
* **Rückerstattung bei Kleinstentgelt, Erhöhung nach Lesart.** § 7 Abs 1 erhöht „dieser Betrag“ um 20 v. H. für den Ehegatten und je 10 v. H. für unterhaltsberechtigte Personen; unklar ist, ob die Entgeltgrenze (218,02 Euro monatlich) oder die Einkommensgrenze (2.180,19 Euro) oder beide gemeint sind. Das Modell erhöht **nur die Einkommensgrenze** (den letztgenannten Betrag) und rechnet die Zuschläge **zusammen** (nicht aufeinander; `rueckerstattung_lesart`). **Issue #121, teilweise (9. 12. 2026):** Die Stammfassung (LGBl. für Wien Nr. 17/1970, ausgegeben am 12. 6. 1970, § 7 Abs 1; Bild-PDF von wien.gv.at gelesen) hat denselben Satzbau mit 3000 S monatlich und 30.000 S Einkommen und schon den Satz „Dieser Betrag erhöht sich für den Ehegatten um 20 v. H.“; die Frage stellt sich also seit 1970 unverändert. Materialien enthält das Gesetzblatt nicht; die Informationsschrift der MA 6 zum Dienstgeberabgabeverfahren (wien.gv.at) behandelt § 7 nicht; im RIS gibt es keine Entscheidung zu § 7 (VfGH, VwGH, LVwG Wien). Offen bleibt die Frage.
* **Auf 2 Euro ist nichts valorisiert.** Der Betrag 2 Euro steht seit der Euro-Umstellung unverändert im Gesetz; im gelesenen Landesrecht gibt es keine Verordnungsermächtigung.

**Annahmen:** (1) Beträge in Cent, die angefangenen Wochen sind Eingabe; die Umrechnung aus Tagen (`angefangeneWochen`) rechnet jede angefangene Woche ab dem Beginn des Dienstverhältnisses (Lesart: der Wortlaut sagt nicht, ob Kalenderwochen oder Wochen ab Beginn zählen). (2) Das Dienstverhältnis liegt in Wien, wenn der Beschäftigungsort in Wien liegt (§ 2 Abs 1); die Regeln für die Bestimmung des Beschäftigungsorts (Abs 2 und 3) sind Eingabe (`beschaeftigungsortWien`).
(3) Ein Lehrverhältnis, ein Dienstverhältnis mit Hausbesorgern und die Fälle der lit c sind je ein Merkmal (Wahrheitswert) des Dienstverhältnisses. (4) Die Arbeitszeit in Minuten je Woche (zehn Stunden = 600 Minuten).

## Nicht modelliert

* Die Bestimmung des Beschäftigungsorts im Einzelnen (§ 2 Abs 2 und 3), die Abgrenzung des Dienstverhältnisses (§ 2 Abs 4), Haftung der Vertreter (§ 6a), Vereinbarung nach § 6 Abs 3, Strafen (§ 8: bis 21.000 Euro, Meldepflichten bis 420 Euro), Fälligkeit (15. des Folgemonats) und Erklärung (31. März) außer als Hinweis, Kommunalsteuer (`GemeindeAbg`), die Befreiung nach lit c im Einzelnen (Behinderteneinstellungs-, Behinderten- und Opferfürsorgegesetz).
* Dienstgeberabgaben anderer Länder (nicht gefunden) und die Bundes-Dienstgeberabgabe nach dem DAG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LandesAbg.Dienstgeberabgabe

/-- Die Abgabe je Dienstnehmer und angefangene Woche in Cent (§ 5: 2 Euro). -/
def abgabeJeWoche : Nat := 200

/-- Ein Dienstverhältnis mit den für die Abgabe maßgebenden Merkmalen (Annahmen 2 bis 4). -/
structure Dienstverhaeltnis where
  /-- Der Beschäftigungsort liegt in Wien (§ 2 Abs 1). -/
  beschaeftigungsortWien : Bool
  /-- Alter des Dienstnehmers in vollendeten Lebensjahren. -/
  alter : Nat
  /-- Wöchentliche Arbeitszeit in Minuten. -/
  arbeitszeitMinutenWoche : Nat
  /-- Lehrverhältnis im Sinne des Berufsausbildungsgesetzes (lit d). -/
  lehrling : Bool
  /-- Dienstverhältnis mit Hausbesorgern (lit f). -/
  hausbesorger : Bool
  /-- Dienstverhältnis nach lit c (Behinderten-, Opferfürsorge- oder Behinderteneinstellungsgesetz). -/
  behindertenOderOpferfuersorge : Bool
  deriving DecidableEq, Repr

/-- Der Dienstgeber (lit a: Gebietskörperschaften mit Ausnahme der von ihnen verwalteten Betriebe, Unternehmungen, Anstalten, Stiftungen und Fonds). -/
structure Dienstgeber where
  gebietskoerperschaft : Bool
  /-- Es handelt sich um einen von der Gebietskörperschaft verwalteten Betrieb, eine Unternehmung, Anstalt, Stiftung oder einen Fonds. -/
  verwalteterBetrieb : Bool
  deriving DecidableEq, Repr

/-- § 3 lit a: Der Dienstgeber ist befreit, wenn er eine Gebietskörperschaft und kein von ihr verwalteter Betrieb ist. -/
def dienstgeberBefreit (g : Dienstgeber) : Bool := g.gebietskoerperschaft && !g.verwalteterBetrieb

/-- § 3 lit b: Der Dienstnehmer hat das 55. Lebensjahr überschritten (Lesart: ab dem 55. Geburtstag). -/
def alterBefreit (alter : Nat) : Bool := decide (55 ≤ alter)

/-- § 3 lit e: Die wöchentliche Arbeitszeit übersteigt zehn Stunden (600 Minuten) nicht. -/
def geringfuegigBefreit (minutenWoche : Nat) : Bool := decide (minutenWoche ≤ 600)

/-- Ist das Dienstverhältnis (ohne die zeitabhängigen Befreiungen lit g und h) nach § 3 befreit? -/
def dienstverhaeltnisBefreit (d : Dienstverhaeltnis) : Bool :=
  alterBefreit d.alter || geringfuegigBefreit d.arbeitszeitMinutenWoche || d.lehrling || d.hausbesorger ||
    d.behindertenOderOpferfuersorge

/-- Das Dienstverhältnis ist abgabepflichtig: Beschäftigungsort in Wien und keine Befreiung nach § 3 lit b bis f. -/
def abgabepflichtig (d : Dienstverhaeltnis) : Bool :=
  d.beschaeftigungsortWien && !dienstverhaeltnisBefreit d

/-- Die Abgabe in Cent für ein Dienstverhältnis des Dienstgebers `g` und `wochen` abgabepflichtige angefangene Wochen (§ 5). -/
def abgabe (g : Dienstgeber) (d : Dienstverhaeltnis) (wochen : Nat) : Nat :=
  if dienstgeberBefreit g then 0 else if abgabepflichtig d then abgabeJeWoche * wochen else 0

/-- Die Abgabe eines Dienstgebers für alle seine Dienstverhältnisse (jedes mit den abgabepflichtigen angefangenen Wochen), in Cent. -/
def abgabeBetrieb (g : Dienstgeber) (dv : List (Dienstverhaeltnis × Nat)) : Nat :=
  (dv.map (fun p => abgabe g p.1 p.2)).foldl (· + ·) 0

/-- Angefangene Wochen aus Tagen des Dienstverhältnisses: jede angefangene Woche ab Beginn zählt (Annahme 1). -/
def angefangeneWochen (tage : Nat) : Nat := (tage + 6) / 7

/-- § 7 Abs 1: Entgeltgrenze für die Rückerstattung in Cent je Monat (218,02 Euro). -/
def entgeltGrenze : Nat := 21802

/-- § 7 Abs 1: Einkommensgrenze je Kalenderjahr in Cent (2.180,19 Euro). -/
def einkommensGrenzeBasis : Nat := 218019

/-- Die Einkommensgrenze mit Zuschlägen: 20 v. H. für Ehegatten oder eingetragenen Partner, je 10 v. H. für unterhaltsberechtigte Personen, zusammengerechnet (Annahme: Lesart). -/
def einkommensGrenze (ehegatte : Bool) (unterhaltsPersonen : Nat) : Nat :=
  einkommensGrenzeBasis * (100 + (if ehegatte then 20 else 0) + 10 * unterhaltsPersonen) / 100

/-- § 7 Abs 1: Die Rückerstattung steht zu, wenn das monatliche Entgelt die Entgeltgrenze nicht erreicht und das Einkommen die Einkommensgrenze nicht übersteigt. -/
def rueckerstattung (entgeltMonat einkommenJahr : Nat) (ehegatte : Bool) (unterhaltsPersonen : Nat) : Bool :=
  decide (entgeltMonat < entgeltGrenze) && decide (einkommenJahr ≤ einkommensGrenze ehegatte unterhaltsPersonen)

/-! ## Abgabe und Befreiungen -/

/-- Beispiel (erfundene Zahlen): ein Unternehmen, 30-jähriger Dienstnehmer, 40 Stunden, 52 Wochen: 104 Euro. -/
def beispielNormal : Dienstverhaeltnis := ⟨true, 30, 2400, false, false, false⟩

/-- Ein Unternehmen ist nicht befreit. -/
def unternehmen : Dienstgeber := ⟨false, false⟩

/-- § 5: 2 Euro je Dienstnehmer und angefangene Woche: 52 Wochen ergeben 104 Euro. -/
theorem abgabe_52_wochen : abgabe unternehmen beispielNormal 52 = 10400 := by decide

/-- § 2 Abs 1: Ohne Beschäftigungsort in Wien keine Abgabe. -/
theorem nicht_in_wien : abgabe unternehmen { beispielNormal with beschaeftigungsortWien := false } 52 = 0 := by decide

/-- § 3 lit b: Befreit ab dem 55. Geburtstag (Lesart), nicht davor. -/
theorem alter_grenze : alterBefreit 54 = false ∧ alterBefreit 55 = true ∧
    abgabe unternehmen { beispielNormal with alter := 58 } 52 = 0 := by decide

/-- § 3 lit e: Zehn Stunden (600 Minuten) sind befreit, zehn Stunden und eine Minute (601) nicht. -/
theorem wochenstunden_grenze : geringfuegigBefreit 600 = true ∧ geringfuegigBefreit 601 = false ∧
    abgabe unternehmen { beispielNormal with arbeitszeitMinutenWoche := 601 } 10 = 2000 := by decide

/-- § 3 lit d, f und c: Lehrlinge, Hausbesorger und Dienstverhältnisse nach lit c sind befreit. -/
theorem weitere_befreiungen :
    abgabe unternehmen { beispielNormal with lehrling := true } 52 = 0 ∧
    abgabe unternehmen { beispielNormal with hausbesorger := true } 52 = 0 ∧
    abgabe unternehmen { beispielNormal with behindertenOderOpferfuersorge := true } 52 = 0 := by decide

/-- § 3 lit a: Eine Gebietskörperschaft ist befreit, ein von ihr verwalteter Betrieb nicht. -/
theorem gebietskoerperschaft :
    abgabe ⟨true, false⟩ beispielNormal 52 = 0 ∧ abgabe ⟨true, true⟩ beispielNormal 52 = 10400 := by decide

/-- Die Abgabe ist null, wenn keine Woche abgabepflichtig ist. -/
theorem keine_woche_keine_abgabe (g : Dienstgeber) (d : Dienstverhaeltnis) : abgabe g d 0 = 0 := by
  unfold abgabe
  split <;> try rfl
  split <;> simp [abgabeJeWoche]

/-- Die Abgabe ist ein Vielfaches von 2 Euro: jede angefangene Woche bringt 200 Cent (oder null, wenn befreit). -/
theorem abgabe_vielfaches (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) :
    abgabe g d w = 0 ∨ abgabe g d w = 200 * w := by
  unfold abgabe abgabeJeWoche
  split
  · exact Or.inl rfl
  · split
    · exact Or.inr rfl
    · exact Or.inl rfl

/-- Die Umrechnung aus Tagen: sieben Tage sind eine Woche, acht Tage zwei angefangene Wochen (Lesart: Wochen ab Beginn). -/
theorem wochen_aus_tagen :
    angefangeneWochen 7 = 1 ∧ angefangeneWochen 8 = 2 ∧ angefangeneWochen 1 = 1 ∧ angefangeneWochen 0 = 0 := by decide

/-- Beispiel (erfundene Zahlen): Betrieb mit sechs Dienstverhältnissen. A: 30 Jahre, 40 Stunden, 52 Wochen; B: 58 Jahre; C: Lehrling; D: 8 Stunden; E: Beschäftigungsort außerhalb Wiens;
F: 25 Jahre, 20 Stunden, 26 Wochen. Abgabepflichtig sind A und F: 104 Euro und 52 Euro, zusammen 156 Euro. -/
theorem betrieb_beispiel :
    abgabeBetrieb unternehmen
      [ (beispielNormal, 52)
      , ({ beispielNormal with alter := 58 }, 52)
      , ({ beispielNormal with lehrling := true }, 52)
      , ({ beispielNormal with arbeitszeitMinutenWoche := 480 }, 52)
      , ({ beispielNormal with beschaeftigungsortWien := false }, 52)
      , ({ beispielNormal with alter := 25, arbeitszeitMinutenWoche := 1200 }, 26) ] = 15600 := by decide

/-! ## Rückerstattung bei Kleinstentgelt -/

/-- § 7: Die Einkommensgrenze steigt um 20 v. H. für den Ehegatten und je 10 v. H. für Unterhaltsberechtigte (zusammengerechnet, Lesart). Grundbetrag 2.180,19 Euro, mit Ehegatten und zwei Kindern
um 40 v. H. auf 3.052,26 Euro (abgerundet auf ganze Cent). -/
theorem rueckerstattung_lesart :
    einkommensGrenze false 0 = 218019 ∧ einkommensGrenze true 0 = 261622 ∧ einkommensGrenze true 2 = 305226 := by decide

/-- Beispiel (erfundene Zahlen): Entgelt 200 Euro im Monat und Einkommen 2.000 Euro: Rückerstattung; Entgelt genau 218,02 Euro: keine („nicht erreicht“). -/
theorem rueckerstattung_beispiele :
    rueckerstattung 20000 200000 false 0 = true ∧ rueckerstattung 21802 200000 false 0 = false ∧
    rueckerstattung 20000 218019 false 0 = true ∧ rueckerstattung 20000 218020 false 0 = false ∧
    rueckerstattung 20000 218020 true 0 = true := by decide

end AustrianLawLean.LandesAbg.Dienstgeberabgabe
