import AustrianLawLean.SbgWFG.Vertrag

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Miet-Kauf, Errichtung und Austragwohnung (§ 21 Abs 1 Z 2 bis 6, Abs 2 und 4 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 26. Dezember 2026. § 21 (`LSB40028962`), in Kraft
seit 1. Jänner 2025. Quelle aller Zitate: RIS, CC BY 4.0. Der Erwerb nach Abs 1 Z 1 mit Abs 3 steht in
`SbgWFG.Foerderungswerber.ergebnis`.

Zitate (wörtlich, Auszüge in „…“):
* **§ 21 Abs 1 Z 2 bis 6 (`LSB40028962`, Auszug):** „den Erwerb einer Miet-Kaufwohnung durch die Mieter;“ „die Errichtung von Wohnungen im Rahmen eines Baulandsicherungsmodells;“ „die Errichtung von Wohnungen oder zusätzlichen Wohnräumen durch Nachverdichtung;“ „die Errichtung von Bauernhäusern oder Austraghäusern oder einer abgeschlossenen Austragwohnung im Bauernhaus:“ „die Errichtung einer Wohnung auf unbebauten Grundstücken.“
* **§ 21 Abs 2 Z 1 und 2 (`LSB40028962`, Auszug):** „die Förderungswerber Eigentum, Wohnungseigentum, Baurecht oder Baurechtswohnungseigentum erwerben (Abs 1 Z 1 oder 2) oder zum Zeitpunkt des Förderungsansuchens über eines dieser Rechte verfügen;“ „Mindestfremdmittel zur Finanzierung des Erwerbs oder der Errichtung des Förderobjektes eingesetzt werden müssen“, „im Fall des Abs 1 Z 3 bis 6 Mindestinvestitionssummen für die Errichtungskosten erreicht werden;“
* **§ 21 Abs 2 Z 3 (`LSB40028962`, Auszug):** „im Zeitpunkt der Einbringung des Förderungsansuchens nicht länger als zwölf Monate zurückliegt:“ „der rechtsgeschäftliche Erwerb im Fall des Abs 1 Z 2“, „die Baubeginnsanzeige in den Fällen des Abs 1 Z 3, 4, 5 und 6;“
* **§ 21 Abs 2 Z 4 (`LSB40028962`, Auszug):** „bei Förderungen nach Abs 1 Z 1 und 3 im Durchschnitt der Gesamtanlage je Wohnung 400 m²;“ „bei Förderungen nach Abs 1 Z 6 das Fördergrundstück 700 m²;“
* **§ 50 Abs 3 (`LSB40030320`, Auszug):** „Das Förderungsansuchen muss in so einem Fall bis spätestens 30.6. 2025 gestellt werden und darf nach dem S.WFG 2015 noch nicht zugesichert worden sein.“
* **§ 21 Abs 4 (`LSB40028962`, Auszug):** „kann für einen Betrieb nur einmal und nur den Eigentümern eines eigenständigen, ganzjährig bewirtschafteten land- und forstwirtschaftlichen Betriebes gewährt werden“, wenn sie „begünstigte Personen, ausgenommen die Voraussetzung des § 8 Abs 1 Z 3, sind,“ „die Austragswohnung unverzüglich nach Anzeige der Vollendung der baulichen Maßnahmen (§ 17 Abs 1 Baupolizeigesetz 1997) durch die Auszügler bezogen wird“ und „die Hofübergabe an die Hofübernehmer spätestes ein Jahr nach Anzeige der Vollendung der baulichen Maßnahmen erfolgt.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025; für früher beantragte Förderungen gelten die Voraussetzungen des S.WFG 2015 (§ 50 Abs 1),
die Funktionen nehmen den Tag des Ansuchens als `stichtag` und geben davor `none`. Für die Miet-Kaufwohnung mit Kaufvertrag vor
2025 prüft `ergebnis` den § 50 Abs 3 (Ansuchen bis 30. Juni 2025, nicht nach dem S.WFG 2015 zugesichert).

## Rechtsprechung

Abgefragt (26. 12. 2026) mit den Suchworten ‚Wohnbauförderung Austragwohnung Salzburg‘ und ‚Wohnbauförderung Mietkauf
Grundstücksgröße Salzburg‘ (VwGH, LVwG, Justiz, Entscheidungstexte): je keine Treffer.

## Befunde

* **Ein Grundstück von genau 700 m² ist zu groß** (Z 4 lit b: ‚unterschreitet‘), bei der Errichtung im Baulandsicherungsmodell ebenso
  genau 400 m² je Wohnung; Miet-Kauf und Nachverdichtung kennen keine Flächengrenze (`grundstueck_grenzen`).
* **Die zwölf Monate zählen ab dem Erwerb oder der Baubeginnsanzeige** (`zwoelf_monate`).

## Nicht modelliert

* Höhe und Art des Zuschusses (§ 22) und die Mindestfremdmittel und Investitionssummen nach der Verordnung: Wertungen.
* Die Genehmigungen (§ 6): eigene Prüfung in `SbgWFG.Wohnbedarf.voraussetzungen6`. Der Wohnbedarf (§ 10) ist Teil der
  Begünstigung (`beguenstigt`), außer bei der Austragwohnung.
* § 17 Abs 1 Baupolizeigesetz 1997 (Anzeige der Vollendung): nicht geprüft.

## Lesarten

* **Lesart: Die zwölf Monate sind eine rückwärts gerechnete Grenze**; ob sie auf den nächsten Werktag rückt, sagt das Gesetz nicht:
  zwischen dem rechnerischen und dem verschobenen Ende `offen`. Fehlt das Datum
  des Ereignisses oder liegt es nach dem Ansuchen, `offen`.
* **Lesart zu Abs 4 Z 3:** Die Hofübergabe ‚spätestens‘ ein Jahr nach der Anzeige mit derselben Rechnung; ist sie noch nicht
  erfolgt, `offen` bis zum Ende der Frist, danach `nein`.
-/

-- Modultabelle: § 21 Abs 1 Z 2 bis 6, Abs 2 und 4 SWFG 2025 | `grundstueck_grenzen`, `zwoelf_monate`, `austrag_je_voraussetzung`

namespace AustrianLawLean.SbgWFG.Eigentum

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.SbgWFG.Personen (gilt)
open AustrianLawLean.SbgWFG.Vertrag (ab2000)

/-- § 21 Abs 1 Z 2 bis 6 (Z 1 steht in `SbgWFG.Foerderungswerber`). -/
inductive Art where
  /-- Z 2: Miet-Kaufwohnung durch die Mieter. -/
  | mietkauf
  /-- Z 3: Errichtung im Baulandsicherungsmodell. -/
  | baulandsicherung
  /-- Z 4: Nachverdichtung. -/
  | nachverdichtung
  /-- Z 5: Bauernhaus, Austraghaus oder Austragwohnung. -/
  | bauernhaus
  /-- Z 6: Wohnung auf unbebautem Grundstück. -/
  | unbebaut
  deriving DecidableEq, Repr

/-- Die Angaben zum Ansuchen. -/
structure Antrag where
  art : Art
  /-- § 8: begünstigte Person (ohne Unterscheidung der einzelnen Merkmale). Bei der Austragwohnung ersetzt `austragGesamt`
      diesen Wert (§ 21 Abs 4 Z 1). -/
  beguenstigt : Wertung
  /-- § 21 Abs 2 Z 1: Das Recht wird erworben (Z 2) oder besteht beim Ansuchen (Z 3 bis 6). -/
  rechtAmGrundstueck : Bool
  /-- § 21 Abs 2 Z 2 lit a: die Mindestfremdmittel werden eingesetzt. -/
  mindestfremdmittel : Wertung
  /-- § 21 Abs 2 Z 2 lit b: die Mindestinvestitionssumme wird erreicht (nur Z 3 bis 6). -/
  mindestinvestition : Wertung
  /-- § 21 Abs 2 Z 3: Tag des Erwerbs (Z 2) oder der Baubeginnsanzeige (Z 3 bis 6); `none`: noch nicht. -/
  ereignis : Option Datum
  /-- § 50 Abs 3: beim Miet-Kauf schon nach dem S.WFG 2015 zugesichert. -/
  zugesichert2015 : Bool
  /-- § 21 Abs 2 Z 4: Grundstücksfläche der Gesamtanlage (Z 3) oder des Fördergrundstücks (Z 6) in m², ohne Aufschließungs- und
      Nebenflächen. -/
  grundstueckM2 : Nat
  /-- Zahl der Wohnungen der Gesamtanlage (Z 3). -/
  wohnungen : Nat
  deriving Repr

/-- § 21 Abs 2 Z 3: Liegt das Ereignis beim Ansuchen nicht länger als zwölf Monate zurück? `offen` zwischen dem rechnerischen
    und dem verschobenen Ende, ohne Ereignis und für Tage vor 2000. -/
def zwoelfMonate (ansuchen : Datum) (ereignis : Option Datum) : Wertung :=
  match ereignis with
  | none => .offen
  | some e =>
    if !(ab2000 e && ab2000 ansuchen) then .offen
    else if Datum.le ansuchen (e.plusMonate 12) then .ja
    else if (Regel.zivilrecht.ende (argKalender .offen) (e.plusMonate 12).toTag).rechtzeitig ansuchen.toTag = .nein then .nein
    else .offen

/-- § 21 Abs 2 Z 4: die Flächengrenzen (strikt unterschritten); Z 3 im Durchschnitt je Wohnung, Z 6 für das Grundstück. Ohne
    Wohnungen keine Aussage für Z 3. -/
def grundstueckOk (art : Art) (grundstueckM2 wohnungen : Nat) : Wertung :=
  match art with
  | .baulandsicherung => if wohnungen = 0 then .offen else .ofBool (decide (grundstueckM2 < 400 * wohnungen))
  | .unbebaut => .ofBool (decide (grundstueckM2 < 700))
  | _ => .ja

/-- § 21 Abs 2 Z 2 lit b: Die Mindestinvestitionssumme zählt nur bei Z 3 bis 6. -/
def investitionWertung (a : Antrag) : Wertung :=
  if a.art = .mietkauf then .ja else a.mindestinvestition

/-- § 50 Abs 3: Beim Miet-Kauf mit Erwerb vor 2025 muss bis 30. Juni 2025 (Montag) angesucht worden sein, und es darf nach dem
    S.WFG 2015 nicht zugesichert worden sein. -/
def uebergangMietkauf (ansuchen : Datum) (a : Antrag) : Wertung :=
  if a.art = .mietkauf && a.ereignis.any (fun e => !gilt e) then
    .ofBool (Datum.le ansuchen ⟨2025, 6, 30⟩ && !a.zugesichert2015)
  else .ja

/-- § 21 Abs 1 Z 2 bis 6 mit Abs 2: Sind die Voraussetzungen erfüllt, sodass gefördert werden kann? Vor 2025 `none`. -/
def ergebnis (stichtag : Datum) (a : Antrag) : Option Wertung :=
  if !gilt stichtag then none
  else some (Wertung.und a.beguenstigt
    (Wertung.und (.ofBool a.rechtAmGrundstueck)
      (Wertung.und a.mindestfremdmittel
        (Wertung.und (investitionWertung a)
          (Wertung.und (if a.ereignis.any (fun e => Datum.lt stichtag e) then .offen else zwoelfMonate stichtag a.ereignis)
            (Wertung.und (grundstueckOk a.art a.grundstueckM2 a.wohnungen) (uebergangMietkauf stichtag a)))))))

/-! ## Austragwohnung (§ 21 Abs 4) -/

structure Austrag where
  /-- Für den Betrieb wurde schon eine Austragwohnung gefördert. -/
  schonGefoerdert : Bool
  /-- Eigentümer eines eigenständigen, ganzjährig bewirtschafteten land- und forstwirtschaftlichen Betriebs. -/
  eigentuemerDesBetriebs : Bool
  /-- Z 1: begünstigte Personen ohne die Voraussetzung des § 8 Abs 1 Z 3 (Wohnbedarf). -/
  beguenstigtOhneWohnbedarf : Wertung
  /-- Z 2: die Auszügler beziehen die Wohnung unverzüglich. -/
  einzugUnverzueglich : Wertung
  /-- Anzeige der Vollendung der baulichen Maßnahmen. -/
  vollendungsanzeige : Datum
  /-- Z 3: Tag der Hofübergabe; `none`: noch nicht. -/
  hofuebergabe : Option Datum
  deriving Repr

/-- § 21 Abs 4 Z 3: Ist die Hofübergabe rechtzeitig? Am Tag `heute` noch nicht erfolgt: `offen`, solange die Frist läuft, `nein`
    nach ihrem verschobenen Ende. -/
def hofuebergabeRechtzeitig (heute : Datum) (a : Austrag) : Wertung :=
  match a.hofuebergabe with
  | some h => zwoelfMonate h (some a.vollendungsanzeige)
  | none => if zwoelfMonate heute (some a.vollendungsanzeige) = .nein then .nein else .offen

/-- § 21 Abs 4: Die zusätzlichen Voraussetzungen der Austragwohnung; `heute` ist der Tag der Beurteilung. Vor 2025 `none`. -/
def austragwohnung (ansuchen heute : Datum) (a : Austrag) : Option Wertung :=
  if !gilt ansuchen then none
  else some (Wertung.und (.ofBool (!a.schonGefoerdert && a.eigentuemerDesBetriebs))
    (Wertung.und a.beguenstigtOhneWohnbedarf
      (Wertung.und a.einzugUnverzueglich (hofuebergabeRechtzeitig heute a))))

/-- § 21 Abs 1 Z 5, Abs 2 und 4: die Austragwohnung insgesamt. Die Begünstigung ist dabei die ohne Wohnbedarf (Abs 4 Z 1). -/
def austragGesamt (ansuchen heute : Datum) (a : Antrag) (x : Austrag) : Option Wertung :=
  match ergebnis ansuchen { a with art := .bauernhaus, beguenstigt := x.beguenstigtOhneWohnbedarf },
      austragwohnung ansuchen heute x with
  | some u, some v => some (Wertung.und u v)
  | _, _ => none

/-! ## Sätze -/

/-- § 21 Abs 2 Z 4: genau 700 m² sind zu groß, 699 nicht; 4 Wohnungen auf 1.600 m² zu groß, auf 1.599 m² nicht; ohne Grenze beim
    Miet-Kauf. -/
theorem grundstueck_grenzen :
    grundstueckOk .unbebaut 700 1 = .nein ∧ grundstueckOk .unbebaut 699 1 = .ja ∧
    grundstueckOk .baulandsicherung 1600 4 = .nein ∧ grundstueckOk .baulandsicherung 1599 4 = .ja ∧
    grundstueckOk .baulandsicherung 100 0 = .offen ∧
    grundstueckOk .mietkauf 5000 1 = .ja ∧ grundstueckOk .nachverdichtung 5000 1 = .ja ∧
    grundstueckOk .bauernhaus 5000 1 = .ja := by decide

/-- § 21 Abs 2 Z 3: Ereignis am 10. März 2025 (Montag): am 10. März 2026 noch, am 11. März nicht mehr. -/
theorem zwoelf_monate :
    zwoelfMonate ⟨2026, 3, 10⟩ (some ⟨2025, 3, 10⟩) = .ja ∧ zwoelfMonate ⟨2026, 3, 11⟩ (some ⟨2025, 3, 10⟩) = .nein ∧
    zwoelfMonate ⟨2026, 3, 10⟩ none = .offen ∧ zwoelfMonate ⟨2001, 1, 1⟩ (some ⟨1999, 6, 1⟩) = .offen := by decide +kernel

/-- § 21 Abs 2 Z 3: Endet das Jahr am Samstag (7. März 2026), ist zwischen diesem und dem Montag offen. -/
theorem zwoelf_monate_wochenende :
    zwoelfMonate ⟨2026, 3, 7⟩ (some ⟨2025, 3, 7⟩) = .ja ∧ zwoelfMonate ⟨2026, 3, 9⟩ (some ⟨2025, 3, 7⟩) = .offen ∧
    zwoelfMonate ⟨2026, 3, 10⟩ (some ⟨2025, 3, 7⟩) = .nein := by decide +kernel

/-- Errichtung auf unbebautem Grundstück mit 650 m², Baubeginnsanzeige im März 2025. -/
def beispielAntrag : Antrag :=
  ⟨.unbebaut, .ja, true, .ja, .ja, some ⟨2025, 3, 10⟩, false, 650, 1⟩

/-- § 21 Abs 1 und 2: jede Voraussetzung an einem Beispiel. -/
theorem eigentum_je_voraussetzung :
    ergebnis ⟨2026, 3, 10⟩ beispielAntrag = some .ja ∧
    ergebnis ⟨2026, 3, 10⟩ { beispielAntrag with beguenstigt := .nein } = some .nein ∧
    ergebnis ⟨2026, 3, 10⟩ { beispielAntrag with rechtAmGrundstueck := false } = some .nein ∧
    ergebnis ⟨2026, 3, 10⟩ { beispielAntrag with mindestfremdmittel := .offen } = some .offen ∧
    ergebnis ⟨2026, 3, 10⟩ { beispielAntrag with mindestinvestition := .nein } = some .nein ∧
    ergebnis ⟨2026, 3, 10⟩ { beispielAntrag with art := .mietkauf, mindestinvestition := .nein } = some .ja ∧
    ergebnis ⟨2026, 3, 11⟩ beispielAntrag = some .nein ∧
    ergebnis ⟨2026, 3, 10⟩ { beispielAntrag with grundstueckM2 := 700 } = some .nein ∧
    ergebnis ⟨2024, 12, 31⟩ beispielAntrag = none := by decide +kernel

/-- Austragwohnung mit Anzeige am 1. April 2026 und Hofübergabe am 1. April 2027. -/
def beispielAustrag : Austrag := ⟨false, true, .ja, .ja, ⟨2026, 4, 1⟩, some ⟨2027, 4, 1⟩⟩

/-- § 21 Abs 4: nur einmal je Betrieb, nur dessen Eigentümer, Hofübergabe binnen einem Jahr; noch nicht erfolgt: offen, nach
    Fristende nein. -/
theorem austrag_je_voraussetzung :
    austragwohnung ⟨2026, 1, 1⟩ ⟨2027, 5, 1⟩ beispielAustrag = some .ja ∧
    austragwohnung ⟨2026, 1, 1⟩ ⟨2027, 5, 1⟩ { beispielAustrag with schonGefoerdert := true } = some .nein ∧
    austragwohnung ⟨2026, 1, 1⟩ ⟨2027, 5, 1⟩ { beispielAustrag with eigentuemerDesBetriebs := false } = some .nein ∧
    austragwohnung ⟨2026, 1, 1⟩ ⟨2027, 5, 1⟩ { beispielAustrag with einzugUnverzueglich := .offen } = some .offen ∧
    austragwohnung ⟨2026, 1, 1⟩ ⟨2027, 5, 1⟩ { beispielAustrag with hofuebergabe := some ⟨2027, 4, 2⟩ } = some .nein ∧
    austragwohnung ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ { beispielAustrag with hofuebergabe := none } = some .offen ∧
    austragwohnung ⟨2026, 1, 1⟩ ⟨2027, 5, 1⟩ { beispielAustrag with hofuebergabe := none } = some .nein ∧
    austragwohnung ⟨2024, 1, 1⟩ ⟨2027, 5, 1⟩ beispielAustrag = none := by decide +kernel

/-- § 50 Abs 3: Miet-Kauf mit Erwerb am 1. Dezember 2024: Ansuchen am 30. Juni 2025 ja, am 1. Juli nein. -/
theorem mietkauf_altvertrag :
    ergebnis ⟨2025, 6, 30⟩ { beispielAntrag with art := .mietkauf, ereignis := some ⟨2024, 12, 1⟩ } = some .ja ∧
    ergebnis ⟨2025, 7, 1⟩ { beispielAntrag with art := .mietkauf, ereignis := some ⟨2024, 12, 1⟩ } = some .nein ∧
    ergebnis ⟨2025, 6, 30⟩ { beispielAntrag with art := .mietkauf, ereignis := some ⟨2024, 12, 1⟩, zugesichert2015 := true } =
      some .nein := by decide +kernel

/-- § 21 Abs 4 Z 1: Für die Austragwohnung zählt die Begünstigung ohne Wohnbedarf, nicht die volle. -/
theorem austrag_ohne_wohnbedarf :
    austragGesamt ⟨2026, 3, 10⟩ ⟨2027, 5, 1⟩ { beispielAntrag with beguenstigt := .nein } beispielAustrag = some .ja ∧
    austragGesamt ⟨2026, 3, 10⟩ ⟨2027, 5, 1⟩ beispielAntrag { beispielAustrag with beguenstigtOhneWohnbedarf := .nein } =
      some .nein := by decide +kernel

end AustrianLawLean.SbgWFG.Eigentum
