import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Pflegefreistellung, Sonderurlaub bei Kündigung, Verjährung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 39 (`LSB40027291`),
§ 52 (`LSB40000669`), § 68 (`LSB40001890`), Abruf vom 26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes
(RIS), CC BY 4.0.

Zitate:
* **§ 39 Abs 3** (`LSB40027291`): „Die Pflegefreistellung nach Abs. 1 darf im Kalenderjahr das Ausmaß der auf eine Woche
  entfallenden dienstplanmäßigen Dienstzeit des Vertragsbediensteten nicht übersteigen.“
* **§ 39 Abs 4**: eine weitere Woche, wenn der Anspruch nach Abs 1 verbraucht ist, wegen der notwendigen Pflege des im
  gemeinsamen Haushalt lebenden erkrankten Kindes, wenn „das Kind das 15. Lebensjahr noch nicht überschritten hat“. „Für Kinder,
  für die erhöhte Familienbeihilfe gemäß § 8 Abs 4 des Familienlastenausgleichsgesetzes 1967 gewährt wird, entfällt diese
  Altersgrenze.“
* **§ 39 Abs 6**: „Bruchteile von Stunden sind dabei auf volle Stunden aufzurunden.“
* **§ 52 Abs 1** (`LSB40000669`): „Der Anspruch auf Leistungen nach diesem Gesetz verjährt, wenn er nicht innerhalb von drei Jahren
  geltend gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Aufwand entstanden
  ist.“ **Abs 3**: „Was trotz Verjährung geleistet worden ist, kann nicht zurückgefordert werden.“
* **§ 52 Abs 5**: Wird nach Ablehnung oder nach zwölf Monaten ohne Entscheidung nicht „innerhalb von drei Monaten“ Klage
  eingebracht, „gilt die Unterbrechung als nicht eingetreten“.
* **§ 68 Abs 1** (`LSB40001890`): „Bei Kündigung durch den Dienstgeber ist dem Vertragsbediensteten auf sein Ansuchen während der
  Kündigungsfrist ein Sonderurlaub im Ausmaß von wöchentlich mindestens einem Fünftel der regelmäßigen Wochendienstzeit zu
  gewähren.“ **Abs 2**: nicht bei Pensionsanspruch und Bescheinigung über die vorläufige Krankenversicherung. **Abs 3**: „Abs. 2
  gilt nicht bei Kündigung wegen Inanspruchnahme einer Gleitpension gemäß § 253c ASVG.“

§ 52 steht im 8. Abschnitt, den § 41c nur auf vor 2016 begründete Dienstverhältnisse ohne Option anwendet; für die anderen
ordnet § 25 LB-GG (`LSB40017683`) dieselbe Frist von drei Jahren an, `rechtzeitigGeltend` gilt für beide.

## Geltungsbeginn

§ 39 in der gelesenen Fassung gilt seit 8. 7. 2023: Die Fassungen davor (2016, 2019) setzten in Abs 1 einen gemeinsamen Haushalt
voraus oder kannten die Ausnahme bei erhöhter Familienbeihilfe nicht. §§ 52 und 68 sind seit 2000 und 2001 unverändert. Nach
§ 87 Abs 34 (LGBl. Nr. 68/2026) entfallen die Bestimmungen mit 1. 7. 2027. `pflegeRest` und `sonderurlaubMindest` geben außerhalb
dieser Zeiträume `none`.

## Rechtsprechung

Abgefragt am 26. 12. 2026: ‚L-VBG §39‘ und ‚§52‘ (Justiz, Rechtssätze) sowie Entscheidungstexte mit ‚Salzburger
Landes-Vertragsbedienstetengesetz‘ und ‚Pflegefreistellung‘ bzw ‚Verjährung‘: kein Treffer.

## Lesarten

* **Fünfzehntes Lebensjahr.** Ob ‚noch nicht überschritten‘ vor dem 15. Geburtstag endet oder erst mit dem 16. (dieselbe Frage
  wie beim zwölften Lebensjahr im LDG, Issue #275), bleibt offen: Zwischen den beiden Geburtstagen gibt `kindAlterPasst` `offen`
  und `pflegeRest` `none`, wenn es darauf ankommt (`kind_fuenfzehn_offen`).
* **Verjährung am freien Tag.** Ob sich das Ende auf den nächsten Werktag verschiebt (§ 903 ABGB), ist offen: beide Enden werden
  gerechnet.
* **Zeiten der COVID-Hemmung.** Liegt die Frist zwischen 22. 3. und 30. 4. 2020, sagt das Modell nichts.

## Befunde

* Die zweite Woche Pflegefreistellung verdoppelt das Höchstausmaß (`pflege_zweite_woche`); bei erhöhter Familienbeihilfe entfällt die
  Altersgrenze.

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* § 39 Abs 1 und 2 (Gründe und nahe Angehörige), Abs 5 (Stückelung), Abs 7 (Urlaub ohne Vereinbarung).
* § 52 Abs 2 (Übergenüsse), Abs 4 (Hemmung und Unterbrechung nach bürgerlichem Recht); Abs 5 nur die Frist für die Klage.
* Die Berechnung der nicht anzurechnenden Zeiten aus § 83 Abs 6, § 84 Abs 8 und § 85 Abs 6 (`rechtzeitigGeltend` gibt dort
  `none`).
-/

-- Modultabelle: §§ 39 Abs 3, 4, 6, 52, 68 L-VBG 2000 (Pflegefreistellung, Verjährung, Sonderurlaub bei Kündigung) | `pflege_zweite_woche`, `verjaehrung_drei_jahre`, `sonderurlaub_fuenftel`

namespace AustrianLawLean.SbgLVBG.Freistellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 39 Abs 4: Ist das Kind noch im Alter, oder wird erhöhte Familienbeihilfe gewährt? `alter` in vollendeten Lebensjahren; mit
15 ist es offen. -/
def kindAlterPasst (alter : Nat) (erhoehteFamilienbeihilfe : Bool) : Wertung :=
  if erhoehteFamilienbeihilfe || alter < 15 then .ja else if alter = 15 then .offen else .nein

/-- § 39 Abs 3 und 4: Höchstausmaß in halben Stunden im Kalenderjahr. `wochenstunden` ist die dienstplanmäßige Dienstzeit einer
Woche (bei Teilzeit schon vermindert). `zweiteWoche`: das Kind ist erfasst (im gemeinsamen Haushalt, Abs 4 Z 2). -/
def pflegeHoechstausmass (wochenstunden : Nat) (zweiteWoche : Bool) : Nat :=
  2 * wochenstunden * (if zweiteWoche then 2 else 1)

/-- § 39 Abs 3 und 4: noch verfügbare halbe Stunden. `kindImHaushaltErkrankt`: ein Kind im Sinn des Abs 4 Z 2 im gemeinsamen
Haushalt ist erkrankt und zu pflegen; `alter` sind seine vollendeten Lebensjahre. `none`: vor dem 8. 7. 2023, nach dem
30. 6. 2027, oder das Kind ist 15 und davon hängt das Ergebnis ab. -/
def pflegeRest (tag : Datum) (wochenstunden verbraucht : Nat)
    (kindImHaushaltErkrankt : Bool) (alter : Nat) (erhoehteFamilienbeihilfe : Bool) : Option Nat :=
  if Datum.lt tag ⟨2023, 7, 8⟩ || Datum.lt ⟨2027, 6, 30⟩ tag then none
  else
    let eine := pflegeHoechstausmass wochenstunden false - verbraucht
    let zwei := pflegeHoechstausmass wochenstunden true - verbraucht
    if !kindImHaushaltErkrankt then some eine
    else match kindAlterPasst alter erhoehteFamilienbeihilfe with
      | .ja => some zwei
      | .nein => some eine
      | .offen => if eine = zwei then some eine else none

/-- § 39 Abs 6: verbrauchte Stunden nach einer Änderung des Beschäftigungsausmaßes umrechnen, auf volle Stunden aufgerundet. -/
def umrechnen (verbrauchtStunden altWoche neuWoche : Nat) : Option Nat :=
  if altWoche = 0 then none else some ((verbrauchtStunden * neuWoche + altWoche - 1) / altWoche)

/-- § 68: Mindestausmaß des Sonderurlaubs in Stunden je Woche der Kündigungsfrist. `none` außerhalb der Fassung (ab 2001 bis
30. 6. 2027). -/
def sonderurlaubMindest (tag : Datum) (dienstgeberKuendigt ansuchen pensionsanspruch bescheinigung gleitpension : Bool)
    (wochenstunden : Nat) : Option Rat :=
  if Datum.lt tag ⟨2001, 1, 1⟩ || Datum.lt ⟨2027, 6, 30⟩ tag then none
  else some <|
    if !dienstgeberKuendigt || !ansuchen || (pensionsanspruch && bescheinigung && !gleitpension) then 0
    else (wochenstunden : Rat) / 5

/-- § 52 Abs 1: rechnerisches Ende, drei Jahre nach der Leistung oder dem Aufwand. -/
def verjaehrungsStichtag (leistung : Datum) : Datum :=
  Datum.plusJahre leistung 3

/-- § 52 Abs 1: Ist die Geltendmachung am `tag` rechtzeitig? Fällt das Ende auf einen freien Tag, ist die Verschiebung offen.
`vordienstAnspruch`: Anspruch aus neu berücksichtigten Vordienstzeiten, für den Zeiten nicht angerechnet werden (§ 83 Abs 6,
§ 84 Abs 8, § 85 Abs 6). `nein` setzt voraus, dass die Verjährung weder gehemmt noch unterbrochen war
(§ 52 Abs 4, nicht modelliert). `none`: ein solcher Anspruch, eine Frist über die Hemmung 2020 oder eine Leistung nach dem
30. 6. 2027. -/
def rechtzeitigGeltend (leistung tag : Datum) (vordienstAnspruch : Bool) : Option Wertung :=
  let ende := verjaehrungsStichtag leistung
  if vordienstAnspruch || Datum.lt ⟨2027, 6, 30⟩ leistung ||
      (Datum.lt leistung ⟨2020, 5, 1⟩ && Datum.le ⟨2020, 3, 22⟩ ende) then none
  else some (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende tag)

/-- § 52 Abs 5: Die Unterbrechung bleibt nur bestehen, wenn binnen drei Monaten nach der abschlägigen Entscheidung (oder nach
Ablauf der zwölf Monate) Klage eingebracht wird. `ablauf`: dieser Tag. Rechnerischer Tag; die Verschiebung an freien Tagen ist
nicht gerechnet. -/
def klagefristStichtag (ablauf : Datum) : Datum :=
  Datum.plusMonate ablauf 3

/-- § 39 Abs 3 und 4: bei 40 Wochenstunden eine Woche (80 halbe Stunden), für das Kind zwei. -/
theorem pflege_zweite_woche :
    pflegeRest ⟨2025, 3, 1⟩ 40 0 false 5 false = some 80 ∧ pflegeRest ⟨2025, 3, 1⟩ 40 80 true 14 false = some 80 ∧
    pflegeRest ⟨2025, 3, 1⟩ 40 80 true 16 false = some 0 ∧ pflegeRest ⟨2025, 3, 1⟩ 40 80 true 16 true = some 80 ∧
    pflegeRest ⟨2025, 3, 1⟩ 40 80 false 5 false = some 0 ∧ pflegeRest ⟨2023, 7, 7⟩ 40 0 false 5 false = none := by
  decide

/-- § 39 Abs 4: Mit 15 Jahren hängt die zweite Woche an der Lesart. -/
theorem kind_fuenfzehn_offen :
    kindAlterPasst 14 false = .ja ∧ kindAlterPasst 15 false = .offen ∧ kindAlterPasst 16 false = .nein ∧
    pflegeRest ⟨2025, 3, 1⟩ 40 80 true 15 false = none := by
  decide

/-- Ausgewiesen (entfaltet nur die Definition). § 39 Abs 3: Die zweite Woche verdoppelt das Höchstausmaß, für jede Wochenstundenzahl. -/
theorem pflege_doppelt (w : Nat) : pflegeHoechstausmass w true = 2 * pflegeHoechstausmass w false := by
  simp [pflegeHoechstausmass, Nat.mul_comm]

/-- Beispiel zu `pflege_doppelt`. -/
example : pflegeHoechstausmass 30 true = 2 * pflegeHoechstausmass 30 false := pflege_doppelt 30

/-- § 39 Abs 6: 13 verbrauchte Stunden von 40 auf 30 sind 9,75, also 10. -/
theorem umrechnung_aufgerundet :
    umrechnen 13 40 30 = some 10 ∧ umrechnen 20 40 20 = some 10 ∧ umrechnen 1 0 40 = none := by
  decide

/-- § 68: ein Fünftel, außer bei Pensionsanspruch mit Bescheinigung; die Gleitpension hebt die Ausnahme auf. -/
theorem sonderurlaub_fuenftel :
    sonderurlaubMindest ⟨2025, 3, 1⟩ true true false false false 40 = some 8 ∧
    sonderurlaubMindest ⟨2025, 3, 1⟩ true true true true false 40 = some 0 ∧
    sonderurlaubMindest ⟨2025, 3, 1⟩ true true true true true 40 = some 8 ∧
    sonderurlaubMindest ⟨2025, 3, 1⟩ true true true false false 40 = some 8 ∧
    sonderurlaubMindest ⟨2025, 3, 1⟩ false true false false false 40 = some 0 ∧
    sonderurlaubMindest ⟨2027, 7, 1⟩ true true false false false 40 = none := by
  decide +kernel

/-- § 52 Abs 1: Endet die Frist an einem Freitag (27. 2. 2026), ist der Montag danach zu spät; endet sie am Montag, ist er
rechtzeitig; endet sie an einem Sonntag (1. 3. 2026), ist der Montag offen; Fristen über das Frühjahr 2020 bleiben
unbeantwortet. -/
theorem verjaehrung_drei_jahre :
    rechtzeitigGeltend ⟨2023, 2, 27⟩ ⟨2026, 3, 2⟩ false = some .nein ∧
    rechtzeitigGeltend ⟨2023, 3, 2⟩ ⟨2026, 3, 2⟩ false = some .ja ∧
    rechtzeitigGeltend ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ false = some .offen ∧
    rechtzeitigGeltend ⟨2023, 2, 27⟩ ⟨2026, 3, 2⟩ true = none ∧
    rechtzeitigGeltend ⟨2019, 5, 1⟩ ⟨2022, 5, 1⟩ false = none := by
  decide +kernel

/-- § 52 Abs 5: Klagefrist drei Monate, am Monatsende geklemmt. -/
theorem sbg_klagefrist_beispiel :
    klagefristStichtag ⟨2025, 1, 15⟩ = ⟨2025, 4, 15⟩ ∧ klagefristStichtag ⟨2024, 11, 30⟩ = ⟨2025, 2, 28⟩ := by
  decide

end AustrianLawLean.SbgLVBG.Freistellung
