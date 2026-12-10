import AustrianLawLean.Grundlagen.Datum

/-!
# Bezugspyramide der obersten Organe des Bundes und der Abgeordneten (BBezG §§ 1, 2, 3, 21; BezBegrBVG §§ 1, 3)

Fassung: RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. **Die Bezugspyramide steht nicht im Bezügegesetz 1972 (Gesetzesnummer 10000513), sondern im
Bundesbezügegesetz (BBezG, Gesetzesnummer 10001475, BGBl. I Nr. 64/1997)** und im Bundesverfassungsgesetz über die Begrenzung von Bezügen
öffentlicher Funktionäre (BezBegrBVG, Gesetzesnummer 10001474); das Bezügegesetz 1972 gilt nur noch für Altfälle (§ 49e, siehe
`BezugeG/Ruhebezug.lean`). Das Verzeichnis `BezugeG/` umfasst alle drei Gesetze. BBezG § 1 (`NOR40106521`), § 2 (`NOR40024574`), § 3
(`NOR40106522`), § 21 (`NOR40279075`); BezBegrBVG § 1 (`NOR40196878`), § 3 (`NOR40134243`). Für BBezG und BezBegrBVG liefert die Abfrage mit dem
Fassungsdatum 1. Jänner 2028 dieselben Dokumentnummern; **eine eigene Fassung ab 2027 ist im RIS nicht kundgemacht.** Die Anpassung ab
1. Jänner 2027 steht schon in der geltenden Fassung des § 21 Abs 24.

Zitate:
* **§ 2 Abs 1 und 2 BBezG:** „Der Ausgangsbetrag für die Bezüge der Organe ist der monatliche Bezug eines Mitgliedes des Nationalrates und beträgt 7 418,62 €. (2) Die Anpassung des Ausgangsbetrages richtet sich nach § 3 des Bundesverfassungsgesetzes über die Begrenzung von Bezügen öffentlicher Funktionäre, BGBl. I Nr. 64/1997.“
* **§ 3 Abs 1 BBezG (Auszug):** „Die Bezüge betragen für 1. den Bundespräsidenten 280%, 2. den Bundeskanzler 250%, […] 12. ein Mitglied des Nationalrates 100%, […] 17. ein Mitglied des Bundesrates 50% des Ausgangsbetrages nach § 2.“
* **§ 3 Abs 2 BBezG:** „Hätte ein Organ gleichzeitig Anspruch auf mehrere Bezüge nach Abs. 1, gebührt ihm nur der jeweils höchste Bezug.“
* **§ 21 Abs 23 BBezG:** „Die in § 2 Abs. 2 vorgesehene Anpassung des Ausgangsbetrages gemäß § 3 des Bundesverfassungsgesetzes über die Begrenzung von Bezügen öffentlicher Funktionäre, BGBl. I Nr. 64/1997, entfällt bis 31. Dezember 2026 für Bezüge der in § 3 Abs. 1 genannten Organe.“
* **§ 21 Abs 24 BBezG:** „Die in § 2 Abs. 2 vorgesehene Anpassung des Ausgangsbetrages gemäß § 3 des Bundesverfassungsgesetzes über die Begrenzung von Bezügen öffentlicher Funktionäre, BGBl. I Nr. 64/1997, entfällt bis 31. Dezember 2027 für die Bezüge der in § 3 Abs. 1 genannten Organe. Stattdessen erfolgt die Anpassung des Ausgangsbetrags ab 1. Jänner 2027 mit dem Anpassungsfaktor 1,01.“
* **§ 1 Abs 1 BezBegrBVG (Auszug):** „Für Funktionen in Ländern und Gemeinden werden, bezogen auf einen Ausgangsbetrag von 7 418,62 € (monatlicher Bezug eines Mitgliedes des Nationalrates), folgende monatliche Bezüge als Obergrenzen festgelegt: 1. für einen Landeshauptmann 200%, […] 10. für einen Abgeordneten zum Landtag 80%.“
* **§ 3 Abs 1 Satz 3 BezBegrBVG:** „Bei der Rundung sind Restbeträge von weniger als 5 Cent zu vernachlässigen und Restbeträge von 5 Cent und mehr auf volle 10 Cent aufzurunden („kaufmännische Rundung“).“
* **§ 3 Abs 2 Satz 2 und 3 BezBegrBVG:** „Der Bundesminister für Arbeit, Soziales und Konsumentenschutz hat dem Präsidenten des Rechnungshofes den für die Anpassung der Pensionen aus der gesetzlichen Sozialversicherung für das jeweils folgende Jahr geltenden Anpassungsfaktor mitzuteilen. Der niedrigere der beiden Faktoren ist der Anpassungsfaktor gemäß Abs. 1.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "BBezG §1"`, `"BBezG §3"`, `"BezBegrBVG §1"`, `"BezBegrBVG §3"` beim VfGH und beim VwGH: je 0 Treffer. Keine
Rechtsprechung zu diesen Bestimmungen im RIS gefunden.

## Befunde

* **Der Ausgangsbetrag steht zweimal im Gesetz und ist nicht der geltende Betrag:** BBezG § 2 und BezBegrBVG § 1 nennen 7 418,62 €, in
  § 2 Abs 2 verweist das BBezG für die Anpassung auf § 3 BezBegrBVG. Der Rechnungshofpräsident kundmacht jährlich den Anpassungsfaktor und die
  Beträge, gerundet auf 10 Cent; der **geltende** Ausgangsbetrag steht nicht im Gesetzestext des RIS. Das Modell nimmt den geltenden Ausgangsbetrag in Cent als Parameter (`bezug`).
  **Die Kundmachung nennt seit 2024 drei verschiedene Ausgangsbeträge** (Kundmachung der Präsidentin des Rechnungshofes vom 3. Dezember 2025, auf rechnungshof.gv.at,
  nicht im RIS): I für die Länder (§ 1 BezBegrBVG), II für die Organe nach § 3 Abs 1 Z 1 bis 11 BBezG und III für die Organe nach Z 12 bis 17 (darunter das Mitglied des
  Nationalrates). Der Grund sind die Abweichungen in § 21 Abs 19 bis 21 BBezG, die für Z 1 bis 11 und Z 12 bis 17 verschieden sind. Die Kundmachung nennt für 2026 nach
  der damals geltenden Rechtslage die angepassten Ausgangsbeträge 9 793,41 € (II) und 10 630,88 € (III); der Bundeskanzler wird mit 250% von II gerechnet (24 483,50 €), das Mitglied
  des Nationalrates mit 100% von III (10 630,90 €). Ein einziger Parameter `ausgang` für alle Organe (so rechnet `bezug`) stimmt daher nur, wenn alle drei Beträge gleich
  sind (wie bei den Grundbeträgen im Gesetz); für die geltenden Beträge nimmt `bezugKundmachung` den Ausgangsbetrag je Gruppe (`gruppe`, `kundmachung_beispiel`). Die
  Beträge sind ein Beispiel aus der Kundmachung, nicht aus dem RIS; ob sie dem tatsächlich gebührenden Bezug entsprechen (Nullrunde 2026 nach § 21 Abs 23), ist hier nicht
  geprüft.
* **Der Betrag der Pyramide (`bezug`, `bezugskette_nr_basis`):** Das Mitglied des Nationalrates erhält 100% des Ausgangsbetrages, mit dem Grundbetrag 7 418,62 € gerundet 7 418,60 € (741 860 Cent); der Bundespräsident 280%: 20 772,136 € gerundet 20 772,10 € (`bundespraesident_betrag`).
* **Rangfolge (`rang_bundespraesident_hoechster`, `bezug_monoton`):** Kein Organ erhält mehr als 280%, und ein höherer Hundertsatz ergibt nie einen niedrigeren Betrag. Das Landeshauptmann-Maximum von 200% des BezBegrBVG entspricht dem Bundesminister (`landesobergrenzen_unter_dem_bund`).
* **Mehrere Ansprüche (`hoechsterBezug`, `mehrere_bezuege`):** Ein Mitglied des Nationalrates, das zugleich Präsident (210%) und Klubobmann (170%) ist, erhält nur 210%. Das Modell vergleicht die Hundertsätze; weil Z 1 bis 11 und Z 12 bis 17 verschiedene Ausgangsbeträge haben können (siehe oben), ist das nur so lange derselbe Vergleich wie der der Beträge, als der Betrag der Z 12 bis 17 nicht das 1,6-fache des Ausgangsbetrags der Z 1 bis 11 übersteigt (Lesart).
* **Nullrunde 2026, Faktor 1,01 am 1. Jänner 2027 (`anpassungswirkung`, `nullrunde_2026`, `anpassung_2027`):** § 21 Abs 23 lässt die Anpassung bis 31. Dezember 2026 entfallen; Abs 24 lässt sie bis 31. Dezember 2027 entfallen und setzt „stattdessen“ ab 1. Jänner 2027 den Faktor 1,01. **Lesart:** Der Faktor 1,01 wirkt am 1. Jänner 2027 einmal; die nächste Anpassung wirkt am 1. Jänner 2028 und folgt dem regulären Verfahren (der niedrigere von Inflations- und Pensionsanpassungsfaktor, `regelfaktor`). Der Wortlaut („entfällt bis 31. Dezember 2027“ und „stattdessen … ab 1. Jänner 2027“) sagt das nicht ausdrücklich; wer „bis 31. Dezember 2027“ auf die Anpassung mit Wirksamkeit 1. Jänner 2028 bezieht, kommt zu einer weiteren Nullrunde. Das Modell entscheidet das nicht. Beispiel: Aus dem Grundbetrag 7 418,62 € ergibt der Faktor 1,01 gerundet 7 492,80 € für ein Mitglied des Nationalrates (illustrativ; der geltende Betrag 2026 ist ein anderer).
* **Termine der Anpassung (`kundmachung_vor_wirksamkeit`):** Der Präsident des Rechnungshofes kundmacht den Faktor bis 5. Dezember und er wirkt am 1. Jänner des Folgejahres; die Kundmachung liegt immer vor der Wirksamkeit.
* **Auszahlung neben Ruhebezügen (`auszahlungNachRuhebezug`, `ruhebezug_mindert_bezug`):** § 3 Abs 3 BBezG zahlt den Bezug nur in dem Ausmaß aus, um den er die Summe der Ruhebezüge übersteigt.

**Annahmen und Lesarten:** (1) Der Faktor wird auf den ungerundeten Ausgangsbetrag angewandt, gerundet wird erst der Betrag der Funktion (§ 3 Abs 1 Satz 2 BezBegrBVG: „die sich hieraus für die […] genannten Funktionen ergebenden Beträge, gerundet auf 10 Cent“); ob ein bereits kundgemachter, gerundeter Ausgangsbetrag weiter angepasst wird, sagt das Gesetz nicht. (2) Faktoren stehen als Bruch `fz / fn`. (2a) `bezug` rechnet mit einem Ausgangsbetrag für alle Organe (so wie das Gesetz mit dem Betrag von 7 418,62 €); die geltenden Beträge sind nach Gruppen verschieden (`bezugKundmachung`). (3) Der Bezug nach § 3 Abs 3 Satz 2 BBezG (Erhöhung bei Anwendung des BezBegrBVG) ist nicht modelliert. (4) Die Bezüge gebühren vierzehnmal (§ 1 Abs 5 BezBegrBVG für Landesfunktionen; für Bundesorgane § 5 BBezG, siehe `BezugeG/Anfall.lean`).

## Nicht modelliert

* Die Höchstzahl von zwei Bezügen und die Kürzung des zweiten Bezuges nach BezBegrBVG §§ 4 bis 6 sowie Einkommensbericht und Offenlegung (§§ 8 und 9).
* Die Abstufung der Landesbezüge innerhalb der Obergrenzen (§ 1 Abs 2 BezBegrBVG) und die Gemeindefunktionäre.
* Die Berechnung des Inflationsfaktors (Verbraucherpreisindex) und des Pensionsanpassungsfaktors: beide sind Parameter von `regelfaktor`.
* Die Sonderfälle für Mitglieder des Europäischen Parlaments (§ 23 BBezG) und Amtswohnung (§ 8 BBezG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BezugeG.Pyramide

open Grundlagen

/-! ## Rundung auf 10 Cent -/

/-- Kaufmännische Rundung des Bruchs `a / b` Cent auf volle 10 Cent: Restbeträge unter 5 Cent entfallen, ab 5 Cent wird
    aufgerundet (§ 3 Abs 1 BezBegrBVG, § 7 Abs 3 BBezG). -/
def rundeZehn (a b : Nat) : Nat := (a + 5 * b) / (10 * b) * 10

/-- Beispiele: 7 418,62 € wird zu 7 418,60 €; 7 418,65 € zu 7 418,70 €; der Bruch 1 / 2 Cent bleibt 0. -/
theorem runde_zehn_beispiele :
    rundeZehn 741862 1 = 741860 ∧ rundeZehn 741865 1 = 741870 ∧ rundeZehn 1 2 = 0 := by
  decide

/-- Die Rundung ist im Zähler monoton. -/
theorem runde_zehn_mono (a a' b : Nat) (h : a ≤ a') : rundeZehn a b ≤ rundeZehn a' b := by
  unfold rundeZehn
  exact Nat.mul_le_mul_right 10 (Nat.div_le_div_right (by omega))

/-! ## Die Pyramide (§ 3 Abs 1 BBezG) -/

/-- Organe nach § 3 Abs 1 BBezG (Z 13 ist aufgehoben). -/
inductive Organ where
  | bundespraesident
  | bundeskanzler
  /-- Z 3 lit a: Vizekanzler mit Betrauung mit der Leitung eines Ressorts. -/
  | vizekanzlerMitRessort
  /-- Z 3 lit b: Vizekanzler ohne Ressort. -/
  | vizekanzlerOhneRessort
  | praesidentNationalrat
  | bundesminister
  | praesidentRechnungshof
  /-- Z 7: Staatssekretär, der mit der Besorgung bestimmter Aufgaben betraut ist. -/
  | staatssekretaerMitAufgaben
  /-- Z 8: zweiter und dritter Präsident des Nationalrates. -/
  | zweiterDritterPraesident
  | klubobmann
  /-- Z 10: Staatssekretär ohne bestimmte Aufgaben. -/
  | staatssekretaerOhneAufgaben
  | volksanwalt
  | mitgliedNationalrat
  | praesidentBundesrat
  | stellvertreterBundesrat
  | fraktionsvorsitzenderBundesrat
  | mitgliedBundesrat
  deriving DecidableEq, Repr

/-- Hundertsatz des Ausgangsbetrages (§ 3 Abs 1 BBezG). -/
def prozent : Organ → Nat
  | .bundespraesident => 280
  | .bundeskanzler => 250
  | .vizekanzlerMitRessort => 220
  | .vizekanzlerOhneRessort => 200
  | .praesidentNationalrat => 210
  | .bundesminister => 200
  | .praesidentRechnungshof => 180
  | .staatssekretaerMitAufgaben => 180
  | .zweiterDritterPraesident => 170
  | .klubobmann => 170
  | .staatssekretaerOhneAufgaben => 160
  | .volksanwalt => 160
  | .mitgliedNationalrat => 100
  | .praesidentBundesrat => 100
  | .stellvertreterBundesrat => 70
  | .fraktionsvorsitzenderBundesrat => 70
  | .mitgliedBundesrat => 50

/-- Grundbetrag des Ausgangsbetrages in Cent (§ 2 Abs 1 BBezG und § 1 Abs 1 BezBegrBVG: 7 418,62 €). -/
def grundbetrag : Nat := 741862

/-- Monatlicher Bezug in Cent: `ausgang` (geltender Ausgangsbetrag in Cent, Parameter), mit dem Anpassungsfaktor `fz / fn`
    angepasst, mal Hundertsatz, gerundet auf 10 Cent. -/
def bezug (ausgang fz fn : Nat) (o : Organ) : Nat := rundeZehn (ausgang * fz * prozent o) (fn * 100)

/-- Gruppen der Ausgangsbeträge nach der Kundmachung des Rechnungshofes: II für § 3 Abs 1 Z 1 bis 11, III für Z 12 bis 17. -/
inductive Gruppe where
  | zweite
  | dritte
  deriving DecidableEq, Repr

/-- Die Gruppe des Organs: Z 1 bis 11 (zweite) oder Z 12 bis 17 (dritte). -/
def gruppe : Organ → Gruppe
  | .mitgliedNationalrat => .dritte
  | .praesidentBundesrat => .dritte
  | .stellvertreterBundesrat => .dritte
  | .fraktionsvorsitzenderBundesrat => .dritte
  | .mitgliedBundesrat => .dritte
  | _ => .zweite

/-- Monatlicher Bezug in Cent mit den Ausgangsbeträgen der Kundmachung: `ausII` für die Organe der Z 1 bis 11, `ausIII` für die der
    Z 12 bis 17 (Parameter, Cent). -/
def bezugKundmachung (ausII ausIII fz fn : Nat) (o : Organ) : Nat :=
  bezug (match gruppe o with | .zweite => ausII | .dritte => ausIII) fz fn o

/-- Beispiel aus der Kundmachung vom 3. Dezember 2025 (Rechnungshof, nicht im RIS): II = 9 793,41 €, III = 10 630,88 €: Bundeskanzler 24 483,50 € (250% von II,
    24 483,525 € gerundet), Mitglied des Nationalrates 10 630,90 €, Mitglied des Bundesrates 5 315,40 € (50% von III). Ein einziger Ausgangsbetrag (III) für alle
    gäbe dem Bundeskanzler 26 577,20 €: Die Gruppen sind zu unterscheiden. Beispiel der Rechnung, keine Aussage über den gebührenden Bezug. -/
theorem kundmachung_beispiel :
    bezugKundmachung 979341 1063088 1 1 .bundeskanzler = 2448350 ∧ bezugKundmachung 979341 1063088 1 1 .mitgliedNationalrat = 1063090 ∧
    bezugKundmachung 979341 1063088 1 1 .mitgliedBundesrat = 531540 ∧ bezug 1063088 1 1 .bundeskanzler = 2657720 := by
  decide

/-- Mit dem Grundbetrag ohne Anpassung: Mitglied des Nationalrates 7 418,60 €, Mitglied des Bundesrates 3 709,30 € (50%),
    der zweite Präsident des Nationalrates 170% = 12 611,654 € gerundet 12 611,70 €. -/
theorem bezugskette_nr_basis :
    bezug grundbetrag 1 1 .mitgliedNationalrat = 741860 ∧ bezug grundbetrag 1 1 .mitgliedBundesrat = 370930 ∧
    bezug grundbetrag 1 1 .zweiterDritterPraesident = 1261170 := by
  decide

/-- Der Bundespräsident: 280% von 7 418,62 € = 20 772,136 €, gerundet 20 772,10 €. -/
theorem bundespraesident_betrag : bezug grundbetrag 1 1 .bundespraesident = 2077210 := by
  decide

/-- Der Bundespräsident hat den höchsten Hundertsatz: Kein Organ erhält mehr als 280%. -/
theorem rang_bundespraesident_hoechster (o : Organ) : prozent o ≤ prozent .bundespraesident := by
  cases o <;> decide

/-- Ein höherer Hundertsatz ergibt nie einen niedrigeren Bezug (bei demselben Ausgangsbetrag und Faktor). -/
theorem bezug_monoton (ausgang fz fn : Nat) (o p : Organ) (h : prozent o ≤ prozent p) :
    bezug ausgang fz fn o ≤ bezug ausgang fz fn p := by
  unfold bezug
  exact runde_zehn_mono _ _ _ (Nat.mul_le_mul_left _ h)

/-- Nichtleerheit: Jedes Organ hat einen Bezug über null (mit dem Grundbetrag). -/
theorem bezug_positiv (o : Organ) : 0 < bezug grundbetrag 1 1 o := by
  cases o <;> decide

/-! ## Mehrere Ansprüche (§ 3 Abs 2) -/

/-- Der höchste Hundertsatz unter mehreren Funktionen (Abs 2: „gebührt ihm nur der jeweils höchste Bezug“); ohne Funktion 0. -/
def hoechsterBezug (organe : List Organ) : Nat := (organe.map prozent).foldl max 0

/-- Präsident des Nationalrates und Klubobmann: 210%; Abgeordneter und Bundesratsmitglied: 100%. -/
theorem mehrere_bezuege :
    hoechsterBezug [.mitgliedNationalrat, .praesidentNationalrat, .klubobmann] = 210 ∧
    hoechsterBezug [.mitgliedNationalrat, .mitgliedBundesrat] = 100 ∧ hoechsterBezug [] = 0 := by
  decide

/-! ## Anrechnung von Ruhebezügen (§ 3 Abs 3 Satz 1) -/

/-- Der Bezug ist nur in dem Ausmaß auszuzahlen, um den er die Summe der Ruhebezüge übersteigt (Cent). -/
def auszahlungNachRuhebezug (bezug summeRuhebezuege : Nat) : Nat := bezug - summeRuhebezuege

/-- Ein Ruhebezug mindert den Bezug; übersteigt er ihn, bleibt nichts auszuzahlen; ohne Ruhebezug voller Bezug. -/
theorem ruhebezug_mindert_bezug :
    auszahlungNachRuhebezug 741860 500000 = 241860 ∧ auszahlungNachRuhebezug 741860 800000 = 0 ∧
    auszahlungNachRuhebezug 741860 0 = 741860 := by
  decide

/-! ## Anpassung (§ 3 BezBegrBVG, § 21 Abs 23 und 24 BBezG) -/

/-- Der Anpassungsfaktor als Bruch `(fz, fn)` mit Wirksamkeit 1. Jänner des Jahres `j`: 2026 keiner (Faktor 1), 2027 der
    Faktor 1,01 nach § 21 Abs 24; für andere Jahre `none` (das reguläre Verfahren, Parameter). Lesart siehe Kopf. -/
def anpassungswirkung (j : Nat) : Option (Nat × Nat) :=
  if j = 2026 then some (1, 1) else if j = 2027 then some (101, 100) else none

/-- Das reguläre Verfahren (§ 3 Abs 2): der niedrigere von Inflations- und Pensionsanpassungsfaktor (Zehntausendstel). -/
def regelfaktor (inflation pension : Nat) : Nat := min inflation pension

/-- Der Regelfaktor ist nie höher als einer der beiden Faktoren. -/
theorem regelfaktor_nicht_hoeher (i p : Nat) : regelfaktor i p ≤ i ∧ regelfaktor i p ≤ p := by
  unfold regelfaktor
  omega

/-- 2026 keine Anpassung (Faktor 1), 2027 der Faktor 1,01, für 2028 keiner im Gesetz (das reguläre Verfahren, Parameter).
    Ausgewiesen: Definitionssatz, der die Tabelle des § 21 Abs 23 und 24 wiedergibt. -/
theorem nullrunde_2026 :
    anpassungswirkung 2026 = some (1, 1) ∧ anpassungswirkung 2027 = some (101, 100) ∧ anpassungswirkung 2028 = none := by
  decide

/-- 2027 der Faktor 1,01: Aus dem Grundbetrag wird für ein Mitglied des Nationalrates 7 492,80 € (749 280 Cent), für
    den Bundespräsidenten 20 979,90 € (illustrativ). -/
theorem anpassung_2027 :
    anpassungswirkung 2027 = some (101, 100) ∧ bezug grundbetrag 101 100 .mitgliedNationalrat = 749280 ∧
    bezug grundbetrag 101 100 .bundespraesident = 2097990 := by
  decide

/-- Der Faktor 1,01 erhöht den Bezug jedes Organs (nicht unter dem Bezug mit Faktor 1). -/
theorem anpassung_2027_erhoeht (ausgang : Nat) (o : Organ) :
    bezug ausgang 1 1 o ≤ bezug ausgang 101 100 o := by
  unfold bezug rundeZehn
  have e1 : ausgang * 1 * prozent o = ausgang * prozent o := by rw [Nat.mul_one]
  have e2 : ausgang * 101 * prozent o = ausgang * prozent o * 101 := Nat.mul_right_comm _ _ _
  rw [e1, e2]
  generalize ausgang * prozent o = x
  omega

/-- Kundmachung bis 5. Dezember, Wirksamkeit am 1. Jänner des Folgejahres: Die Kundmachung liegt immer davor. -/
theorem kundmachung_vor_wirksamkeit (j : Nat) :
    Datum.lt ⟨j, 12, 5⟩ ⟨j + 1, 1, 1⟩ = true := by
  simp [Datum.lt]

/-! ## Obergrenzen der Länder (§ 1 BezBegrBVG) -/

/-- Funktionen in den Ländern mit einer Obergrenze (Auswahl der Z 1 bis 10). -/
inductive Landesfunktion where
  | landeshauptmann
  | landeshauptmannStellvertreter
  | mitgliedLandesregierung
  | landtagsabgeordneter
  deriving DecidableEq, Repr

/-- Obergrenze in Hundertsteln des Ausgangsbetrages (§ 1 Abs 1 Z 1 bis 3 und 10 BezBegrBVG). -/
def landesprozent : Landesfunktion → Nat
  | .landeshauptmann => 200
  | .landeshauptmannStellvertreter => 190
  | .mitgliedLandesregierung => 180
  | .landtagsabgeordneter => 80

/-- Ein Landesbezug (Cent) hält die Obergrenze ein, wenn er den auf 10 Cent gerundeten Höchstbetrag nicht übersteigt. -/
def landesbezugZulaessig (ausgang : Nat) (f : Landesfunktion) (landesbezug : Nat) : Bool :=
  decide (landesbezug ≤ rundeZehn (ausgang * landesprozent f) 100)

/-- Mit dem Grundbetrag: Landeshauptmann bis 14 837,20 € (200%), Landtagsabgeordneter bis 5 934,90 € (80%: 5 934,896 € gerundet);
    5 934,91 € überschreitet. -/
theorem landesobergrenzen :
    landesbezugZulaessig grundbetrag .landeshauptmann 1483720 = true ∧
    landesbezugZulaessig grundbetrag .landeshauptmann 1483730 = false ∧
    landesbezugZulaessig grundbetrag .landtagsabgeordneter 593490 = true ∧
    landesbezugZulaessig grundbetrag .landtagsabgeordneter 593491 = false := by
  decide

/-- Keine Landesobergrenze liegt über der des Bundesministers (200%). -/
theorem landesobergrenzen_unter_dem_bund (f : Landesfunktion) : landesprozent f ≤ prozent .bundesminister := by
  cases f <;> decide

end AustrianLawLean.BezugeG.Pyramide
