import AustrianLawLean.Grundlagen.Datum

/-!
# Valorisierung der Gebühren für Kontrollen (§ 62 Abs 2, § 64 Abs 4 und 6, § 66 Abs 2 LMSVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0, und die **bereits kundgemachte Fassung ab 1. Jänner 2027** (Abfrage mit `--datum 2027-01-02`; beide Fassungen sind modelliert).
Lebensmittelsicherheits- und Verbraucherschutzgesetz (LMSVG, Gesetzesnummer 20004546):
* § 62: 25. 4. 2017 bis 31. 12. 2023 `NOR40192360`, 1. 1. 2024 bis 31. 12. 2026 `NOR40259018` (Gebühr der Agentur nach Tarif, keine Valorisierung), ab 1. 1. 2027 `NOR40279512` (neu: Abs 2, Valorisierung). Bis 24. 4. 2017 regelte § 62
  etwas anderes (Verwaltungsabgaben für die Zulassung von Kontrollstellen, `NOR40122315`, ab 1. 1. 2016 `NOR40176712` mit Valorisierung in Abs 3); diese Fassungen sind nicht modelliert;
* § 64: bis 31. 12. 2015 `NOR40163938` (keine Valorisierung), 1. 1. 2016 bis 31. 12. 2021 `NOR40176714`, 1. 1. 2022 bis 31. 12. 2026 `NOR40240883`, ab 1. 1. 2027 `NOR40279513` (Abs 6: die Valorisierung gibt es seit 1. 1. 2016, neu ab 2027 die Rundung);
* § 66: bis 31. 12. 2015 `NOR40122319` (keine Valorisierung), 1. 1. 2016 bis 31. 12. 2021 `NOR40176715`, 1. 1. 2022 bis 31. 12. 2023 `NOR40240884`, 1. 1. 2024 bis 31. 12. 2026 `NOR40259019`, ab 1. 1. 2027 `NOR40279499` (Abs 2: die Valorisierung gibt es seit 1. 1. 2016,
  neu ab 2027 die Rundung);
* § 95 Abs 25, 36, 40 und 41 (`NOR40279515`, Abs 40 und 41 ab 30. 7. 2026) ordnen das Inkrafttreten an.
Die Daten der Fassungswechsel wurden durch Abfrage von `ris.py ... --datum` am 9. 12. 2026 ermittelt (zuerst Fassungen vom 1. 1. 2013, 31. 12. 2015, 1. 6. 2016, 31. 12. 2023, 9. 12. 2026, 2. 1. 2027, dann Halbierung der Zeiträume).

Zitate:
* **§ 95 Abs 25 LMSVG (Auszug):** „[…] § 61 Abs. 4, § 61a Abs. 3, § 62 Abs. 3, § 63 Abs. 4, § 64 Abs. 6 und § 66 in der Fassung des genannten Bundesgesetzes [BGBl. I Nr. 144/2015] treten mit 1. Jänner 2016 in Kraft. Grundlage für die erstmalige Valorisierung ist der
  Verbraucherpreisindex für den Monat Juni 2015.“
* **§ 95 Abs 36 LMSVG (Auszug):** „[…] § 62, § 66 Abs. 1 und 2 […] jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 171/2023 treten mit 1. Jänner 2024 in Kraft.“
* **§ 95 Abs 41 LMSVG:** „Die §§ 62, 64 Abs. 6 und 66 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 75/2026 treten mit 1. Jänner 2027 in Kraft.“
* **§ 64 Abs 6 LMSVG (Fassung bis 31. 12. 2026):** „Gebühren gemäß Abs. 4 verändern sich jährlich mit Beginn eines jeden Kalenderjahres in dem Maß, das sich aus der Veränderung des
  Verbraucherpreisindex 2010 oder des an seine Stelle tretenden Index im Zeitraum von Juni des vorvergangenen Jahres bis Juni des der Valorisierung vorangegangenen Kalenderjahres ergibt, wenn die
  Indexerhöhung mehr als 2% beträgt. Ist dies nicht der Fall, ist diese Indexerhöhung im Folgejahr bzw. in den Folgejahren dafür, ob und in welcher Höhe eine Änderung gemäß dem ersten Satz eintritt,
  maßgeblich. Die sich ändernden Beträge sind von der Bundesministerin für Gesundheit auf volle 10 Cent kaufmännisch zu runden und auf der Homepage des Bundesministeriums für Gesundheit kundzumachen.
  Die kundgemachten Beträge bilden die Ausgangsbasis für die nächste Valorisierung.“
* **§ 64 Abs 6 Satz 3 LMSVG (Fassung ab 1. 1. 2027):** „Die sich ändernden Beträge sind von der Bundesministerin für Gesundheit auf zwei Kommastellen kaufmännisch zu runden und auf der Homepage
  des Bundesministeriums für Gesundheit kundzumachen.“ (Sätze 1, 2 und 4 wie bisher.)
* **§ 66 Abs 2 Satz 3 LMSVG (bis 31. 12. 2026):** „Die sich ändernden Beträge sind von der Agentur auf volle 10 Cent kaufmännisch zu runden und auf der Homepage der Agentur kundzumachen.“
  Ab 1. 1. 2027: „[…] von der Agentur auf zwei Kommastellen kaufmännisch zu runden […]“. Sätze 1, 2 und 4 gleichlautend mit § 64 Abs 6.
* **§ 62 Abs 2 LMSVG (neu ab 1. 1. 2027), Satz 1 und 3:** „Gebühren gemäß Abs. 1 verändern sich jährlich mit Beginn eines jeden Kalenderjahres in dem Maß, das sich aus der Veränderung des
  Verbraucherpreisindex 2010 oder des an seine Stelle tretenden Index im Zeitraum von Juni des vorvergangenen Jahres bis Juni des der Valorisierung vorangegangenen Kalenderjahres ergibt, wenn die
  Indexerhöhung mehr als 2% beträgt.“ „Die sich ändernden Beträge sind von der Agentur auf zwei Kommastellen kaufmännisch zu runden und auf der Homepage der Agentur kundzumachen.“
* **§ 64 Abs 4 LMSVG (Auszug):** „Der Bundesminister für Gesundheit hat […] für Betriebe, die mehr als 1000 Großvieheinheiten Säugetiere oder 150 000 Stück Geflügel jährlich schlachten oder die
  jährlich mehr als 250 Tonnen Wildfleisch in Wildbearbeitungsbetrieben bearbeiten, oder Zerlegungsbetriebe, die jährlich mehr als 250 Tonnen Fleisch zerlegen, die Gebühr für […] durch Verordnung
  festzusetzen.“
* **§ 64 Abs 2 Satz 1 LMSVG:** „Gebühren gemäß Abs. 1 sind Landes(Gemeinde)abgaben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §64"`, `"LMSVG §66"`, `"LMSVG §62"` (jeweils `--gericht Vwgh`: 0 Treffer) und `"LMSVG §64" --gericht Justiz` (0 Treffer). **Es gibt keinen Rechtssatz** zu diesen Bestimmungen im RIS; die Sätze folgen allein
dem Wortlaut, und die Lesarten stehen unter „Annahmen“.

## Befunde

* **Die Rundung ändert sich am 1. 1. 2027 von zehn Cent auf einen Cent (`rundung_stichtag_2027`):** Derselbe Index und derselbe Ausgangsbetrag ergeben bis 31. 12. 2026 einen auf 10 Cent, ab 1. 1. 2027 einen auf 1 Cent gerundeten
  Betrag (Beispiel: 87,50 Euro, Index 1000 auf 1033: 90,40 Euro bei Valorisierung 2026, 90,39 Euro bei Valorisierung 2027).
* **Genau zwei Prozent reichen nicht (`schwelle_mehr_als_zwei_prozent`):** Nur eine Erhöhung von **mehr als** 2 % ändert den Betrag; bei genau 2 % bleibt er und die Erhöhung wird im Folgejahr mitgezählt. Ein Index von 1020 auf Basis 1000 ändert nichts, 1021 schon.
* **Erhöhungen unter der Schwelle summieren sich (`folgejahr_summiert`):** Zwei Jahre mit je 1,5 % lösen im zweiten Jahr die Anpassung aus, weil der Basisindex nach der Nichtanpassung unverändert bleibt (Lesart des Folgejahrs, Annahme 3).
* **Die Valorisierung des § 62 gibt es erst ab 2027 (`valorisierung_p62_erst_2027`):** Für die Gebühren der Agentur nach § 62 kennt die Fassung vom 25. 4. 2017 bis 31. 12. 2026 keine Valorisierung; § 62 Abs 2 gilt ab 1. 1. 2027. Die Valorisierung in § 64 Abs 6 und § 66 Abs 2 gibt es seit
  1. 1. 2016 (davor nicht); neu ab 2027 ist dort nur die Rundung.
* **Wer nach dem Bundestarif zahlt (`bundestarif_schwelle`):** Betriebe mit **mehr als** 1000 Großvieheinheiten Säugetiere oder 150 000 Stück Geflügel im Jahr, mehr als 250 Tonnen Wildfleisch, oder Zerlegungsbetriebe mit mehr als 250 Tonnen Fleisch; genau 1000 oder 250
  genügt nicht.

## Annahmen

(1) Indexwerte als `Nat` in Zehnteln (Indexzahl 123,4 = 1234); Beträge in Cent. Welcher Index an die Stelle des VPI 2010 tritt, ist nicht modelliert. (2) Die Rundung nach der Fassung, die zu Beginn des Kalenderjahres der Valorisierung (1. Jänner) gilt:
bis zum Jahr 2026 auf 10 Cent, ab 2027 auf zwei Kommastellen (Lesart; das Gesetz nennt den Zeitpunkt nicht ausdrücklich, aber die Valorisierung geschieht „mit Beginn eines jeden Kalenderjahres“). (3) Der Satz zum Folgejahr (Satz 2) heißt: Die nicht
umgesetzte Erhöhung bleibt in der Basis; der Basisindex bleibt unverändert, bis eine Anpassung erfolgt (Lesart; Prüfung auf Kumulation, keine Rechtsprechung). (4) Die erste Valorisierung nach § 62 Abs 2 erfolgt am 1. 1. 2027 mit Index Juni 2025 und Juni 2026 (Lesart:
„vorvergangenes“ und „vorangegangenes“ Jahr nach Wortlaut; Übergangsregel nicht gefunden). (5) „Kaufmännisch runden“ heißt: ab der Hälfte aufrunden (Lesart des Rundens: 0,5 → auf). (6) Das Modell rechnet die Rundung nach den Fassungen ab 2016 (bis 2026 auf 10 Cent); die Fassungen von § 64 und § 66 ab 1. 1. 2016 haben in Abs 6 bzw Abs 2 dieselbe Valorisierungsregel (Sätze 1 und 2 und Rundung auf 10 Cent), weitere Änderungen betrafen andere Absätze oder Verweise
(nicht Zeile für Zeile verglichen). (7) Die Ausgangsbeträge und die kundgemachten Beträge der Agentur und des Bundesministeriums wurden **nicht gelesen**
(Homepage nicht abgefragt); alle Beträge im Modell sind Beispiele.

## Nicht modelliert

* Der Gebührentarif im Einzelnen (§ 66 Abs 1, § 57 AVG), die Verordnung nach § 64 Abs 4, die Höhe der Gebühren nach Landesrecht (Abs 3, Grundsatzbestimmung; Landes(Gemeinde)abgabe, Vorschuss „am letzten Werktag vor der Untersuchung“), Kostentragung (Abs 5).
* Die Gebühren nach §§ 61, 63 (Ausfuhrberechtigung), die Gebühren für Kontrollen nach der VO (EU) 2017/625 Kapitel VI und Anhang IV.
* Welche Beträge am 9. 12. 2026 tatsächlich gelten (Verordnung und Homepage nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Valorisierung

open AustrianLawLean.Grundlagen

/-- Die Fassungen der Rundungsbestimmung. -/
inductive Fassung where
  /-- Bis 31. 12. 2026: auf volle 10 Cent. -/
  | bis2026
  /-- Ab 1. 1. 2027: auf zwei Kommastellen (ganze Cent). -/
  | ab2027
  deriving DecidableEq, Repr

/-- Die Fassung am Tag `d`. -/
def fassungAm (d : Datum) : Fassung :=
  if Datum.lt d ⟨2027, 1, 1⟩ then .bis2026 else .ab2027

/-- Die Rundungseinheit in Cent. -/
def rundungseinheitCent : Fassung → Nat
  | .bis2026 => 10
  | .ab2027 => 1

/-- Kaufmännisch runden: `n / d` (in Cent) auf ein Vielfaches von `u` Cent, ab der Hälfte auf. Die Berechnung `u * ((2 * n + u * d) / (2 * u * d))` ist die ganzzahlige Form von `u * ⌊n / (u * d) + 1/2⌋`. -/
def rundeKaufmaennisch (n d u : Nat) : Nat := u * ((2 * n + u * d) / (2 * u * d))

/-- Der Stand einer Gebühr: der kundgemachte Betrag und der Indexstand (Zehntel), der die Basis der nächsten Valorisierung bildet. -/
structure Stand where
  betragCent : Nat
  basisIndex : Nat
  deriving DecidableEq, Repr

/-- Eine Valorisierung zum 1. Jänner: Der neue Index (Juni des vorangegangenen Jahres) liegt um mehr als 2 % über dem Basisindex (`50 * neu > 51 * basis`); dann Betrag mal neu durch Basis, gerundet nach der
    Fassung am 1. Jänner, und neuer Basisindex; sonst unverändert. `none`, wenn der Basisindex 0 ist (der Quotient wäre nicht definiert). -/
def valorisiere (f : Fassung) (s : Stand) (neuerIndex : Nat) : Option Stand :=
  if s.basisIndex = 0 then none
  else if 51 * s.basisIndex < 50 * neuerIndex then
    some ⟨rundeKaufmaennisch (s.betragCent * neuerIndex) s.basisIndex (rundungseinheitCent f), neuerIndex⟩
  else some s

/-- Befund (beidseitig, Stichtag): Derselbe Betrag 87,50 Euro (8750 Cent), Basisindex 1000, neuer Index 1033: bis 2026 auf 10 Cent (90,40 Euro), ab 2027 auf 1 Cent (90,39 Euro, 8750 × 1033 / 1000 = 9038,75 Cent). -/
theorem rundung_stichtag_2027 :
    (valorisiere (fassungAm ⟨2026, 1, 1⟩) ⟨8750, 1000⟩ 1033).map (·.betragCent) = some 9040 ∧
    (valorisiere (fassungAm ⟨2027, 1, 1⟩) ⟨8750, 1000⟩ 1033).map (·.betragCent) = some 9039 ∧
    fassungAm ⟨2026, 12, 31⟩ = .bis2026 ∧ fassungAm ⟨2027, 1, 1⟩ = .ab2027 := by
  decide

/-- Befund (beidseitig): Auf Basis 1000 ändert ein Index von 1020 (genau 2 %) nichts, ein Index von 1021 ändert den Betrag. -/
theorem schwelle_mehr_als_zwei_prozent :
    valorisiere .ab2027 ⟨10_000, 1000⟩ 1020 = some ⟨10_000, 1000⟩ ∧
    valorisiere .ab2027 ⟨10_000, 1000⟩ 1021 = some ⟨10_210, 1021⟩ ∧
    valorisiere .ab2027 ⟨10_000, 1000⟩ 1019 = some ⟨10_000, 1000⟩ ∧
    valorisiere .ab2027 ⟨10_000, 0⟩ 1021 = none := by
  decide

/-- Befund (Lesart, Annahme 3): Erhöhung um 1,5 % (1000 auf 1015): keine Änderung; im Folgejahr noch einmal 1,5 % (1015 auf 1030, gegenüber dem Basisindex 1000 sind das 3 %): Änderung mit dem
    Index 1030. Der Basisindex bleibt dabei 1000 bis zur Anpassung. -/
theorem folgejahr_summiert :
    (valorisiere .ab2027 ⟨10_000, 1000⟩ 1015).bind (fun s => valorisiere .ab2027 s 1030) = some ⟨10_300, 1030⟩ := by
  decide

/-- Die Gebühren, deren Valorisierung dieses Modul regelt. -/
inductive Gebuehr where
  /-- § 62: Tätigkeiten der Agentur in Vollziehung bestimmter Bestimmungen (Abs 2: Valorisierung ab 1. 1. 2027). -/
  | paragraph62
  /-- § 64 Abs 4 und 6: Schlachttier- und Fleischuntersuchung in Großbetrieben (Verordnung des Bundesministers). -/
  | paragraph64
  /-- § 66: Gebührentarif der Agentur. -/
  | paragraph66
  deriving DecidableEq, Repr

/-- Gibt es am Stichtag eine Valorisierungsregel für die Gebühr? `none`: Die Fassung am Stichtag ist nicht modelliert (vor 1. 1. 2013 für §§ 64 und 66; vor 25. 4. 2017 für § 62, das damals die Zulassung von Kontrollstellen
    betraf). § 64 und § 66 haben die Regel seit 1. 1. 2016, § 62 erst ab 1. 1. 2027. -/
def valorisierungsregel (g : Gebuehr) (stichtag : Datum) : Option Bool :=
  match g with
  | .paragraph62 =>
    if Datum.lt stichtag ⟨2017, 4, 25⟩ then none
    else some (!Datum.lt stichtag ⟨2027, 1, 1⟩)
  | .paragraph64 | .paragraph66 =>
    if Datum.lt stichtag ⟨2013, 1, 1⟩ then none else some (!Datum.lt stichtag ⟨2016, 1, 1⟩)

/-- Befund (beidseitig): § 62 hat am 31. 12. 2026 keine Valorisierungsregel, am 1. 1. 2027 schon (vor dem 25. 4. 2017 ist § 62 nicht modelliert); §§ 64 und 66 haben sie am 31. 12. 2026 und am 1. 1. 2027, seit dem 1. 1. 2016 (am 31. 12. 2015 nicht;
    vor dem 1. 1. 2013 nicht modelliert). -/
theorem valorisierung_p62_erst_2027 :
    valorisierungsregel .paragraph62 ⟨2026, 12, 31⟩ = some false ∧ valorisierungsregel .paragraph62 ⟨2027, 1, 1⟩ = some true ∧
    valorisierungsregel .paragraph62 ⟨2023, 12, 31⟩ = some false ∧ valorisierungsregel .paragraph62 ⟨2017, 4, 24⟩ = none ∧
    valorisierungsregel .paragraph64 ⟨2026, 12, 31⟩ = some true ∧ valorisierungsregel .paragraph64 ⟨2027, 1, 1⟩ = some true ∧
    valorisierungsregel .paragraph66 ⟨2026, 12, 31⟩ = some true ∧
    valorisierungsregel .paragraph64 ⟨2016, 1, 1⟩ = some true ∧ valorisierungsregel .paragraph66 ⟨2015, 12, 31⟩ = some false ∧
    valorisierungsregel .paragraph66 ⟨2012, 12, 31⟩ = none := by
  decide

/-- § 64 Abs 4: Wird die Gebühr für diesen Betrieb vom Bundesminister festgesetzt (Bundestarif)? Mehr als 1000 Großvieheinheiten Säugetiere oder 150 000 Stück Geflügel jährlich geschlachtet, mehr als 250 Tonnen
    Wildfleisch bearbeitet oder (Zerlegungsbetrieb) mehr als 250 Tonnen Fleisch zerlegt. -/
def bundestarif (grossvieheinheiten gefluegelStueck wildfleischTonnen : Nat) (zerlegungsbetrieb : Bool) (zerlegtTonnen : Nat) : Bool :=
  decide (1000 < grossvieheinheiten) || decide (150_000 < gefluegelStueck) || decide (250 < wildfleischTonnen) ||
    (zerlegungsbetrieb && decide (250 < zerlegtTonnen))

/-- Befund (beidseitig): Genau 1000 Großvieheinheiten, 150 000 Stück Geflügel, 250 Tonnen Wildfleisch und 250 Tonnen Zerlegung begründen den Bundestarif nicht, eine Einheit mehr schon. -/
theorem bundestarif_schwelle :
    bundestarif 1000 0 0 false 0 = false ∧ bundestarif 1001 0 0 false 0 = true ∧
    bundestarif 0 150_000 0 false 0 = false ∧ bundestarif 0 150_001 0 false 0 = true ∧
    bundestarif 0 0 250 false 0 = false ∧ bundestarif 0 0 251 false 0 = true ∧
    bundestarif 0 0 0 true 250 = false ∧ bundestarif 0 0 0 true 251 = true ∧
    bundestarif 0 0 0 false 300 = false := by
  decide

end AustrianLawLean.LMSVG.Valorisierung
