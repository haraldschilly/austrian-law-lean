import AustrianLawLean.Grundlagen.Datum

/-!
# Immissionsschutzgesetz – Luft: Grenzwerte, Überschreitung und Alarmwerte (§ 3, Anlagen 1, 4 und 6, § 26a)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft (IG-L, BGBl. I Nr. 115/1997, Gesetzesnummer 10011027) § 3 (`NOR40192299`), Anlage 1 (`NOR40192316`), Anlage 4 (`NOR40120352`), Anlage 6 (`NOR40192318`), § 26a (`NOR40019222`). Eine kundgemachte künftige Fassung ab 1. Jänner 2027 gibt es nicht
(Abfrage mit `--datum 2031-01-01`); beide Fassungen sind gleich.

Zitate:
* **§ 3 Abs 1 IG-L:** „Im gesamten Bundesgebiet gelten die unter Bedachtnahme auf die einschlägigen wissenschaftlichen Erkenntnisse in den Anlagen 1 und 2 festgelegten Immissionsgrenzwerte zum dauerhaften Schutz der menschlichen Gesundheit.“ **Abs 2:** „Für die Luftschadstoffe Schwefeldioxid und Stickstoffdioxid gelten im gesamten Bundesgebiet die in Anlage 4 festgelegten Alarmwerte.“
* **Anlage 1a (Auszug):** „Als Immissionsgrenzwert der Konzentration zum dauerhaften Schutz der menschlichen Gesundheit in ganz Österreich gelten die Werte in nachfolgender Tabelle“ (µg/m³; Kohlenstoffmonoxid mg/m³): Schwefeldioxid HMW 200, TMW 120; Kohlenstoffmonoxid MW8 10; Stickstoffdioxid HMW 200, JMW 30; PM 10 TMW 50, JMW 40; Blei in PM 10 JMW 0,5; Benzol JMW 5. Fußnote *** zu PM 10 TMW: „Pro Kalenderjahr ist die folgende Zahl von Überschreitungen zulässig: ab Inkrafttreten des Gesetzes bis 2004: 35; von 2005 bis 2009: 30; ab 2010: 25.“ **Anlage 1b:** „Als Immissionsgrenzwert der Konzentration von PM 2,5 gilt der Wert von 25 […] als Mittelwert während eines Kalenderjahres (Jahresmittelwert).“ (Einheit µg/m³)
* **Anlage 1a Fußnote **) (Stickstoffdioxid JMW, RIS `NOR40192316`, Fassung unverändert seit 26. 4. 2017):** „Der Immissionsgrenzwert von 30 µg/m 3 ist ab 1. Jänner 2012 einzuhalten. […] Die Toleranzmarge von 5 µg/m 3 gilt gleich bleibend ab 1. Jänner 2010. Im Jahr 2012 ist eine Evaluierung der Wirkung der Toleranzmarge für die Jahre 2010 und 2011 durchzuführen. Auf Grundlage dieser Evaluierung hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft im Einvernehmen mit dem Bundesminister für Wirtschaft, Familie und Jugend gegebenenfalls den Entfall der Toleranzmarge mit Verordnung anzuordnen.“ Eine Verordnung zum Entfall steht nicht im RIS (Titelsuche ergebnislos). Behörden rechnen mit 35 µg/m³ (Stadt Wien, Luftgütebericht: „Der Wert setzt sich aus dem Grenzwert von 30 µg/m 3 und einer Toleranzmarge von 5 µg/m 3 zusammen. […] Das ist bisher nicht erfolgt, der Grenzwert beträgt daher 35 µg/m 3 .“; Sekundärquelle). Ein nicht kundgemachter Entwurf einer Neufassung (IG-L 2027) soll die Marge nach der Recherche zum Issue abschaffen; das ist nicht Rechtslage und nicht abgebildet.
* **Anlage 4:** „Als Alarmwerte gelten nachfolgende Werte: Schwefeldioxid: 500 […] als gleitender Dreistundenmittelwert gemessen. Stickstoffdioxid: 400 […] als gleitender Dreistundenmittelwert gemessen.“ (Einheit µg/m³)
* **Anlage 6 lit a:** „Eine Überschreitung eines Immissionsgrenzwerts eines bestimmten Luftschadstoffes liegt unter Berücksichtigung der festgelegten Überschreitungsmöglichkeiten und Toleranzmargen dann vor, wenn bei einem Immissionsgrenzwert auch nur ein Messwert oder ein errechneter Wert numerisch größer als der Immissionsgrenzwert ist. Ein Messwert ist dann größer als der Immissionsgrenzwert, wenn die letzte Stelle des Immissionsgrenzwerts um die Ziffer „1“ überschritten wird; sind die Messwerte um eine Stelle genauer angegeben, ist der Immissionsgrenzwert überschritten, wenn diese Stelle größer/gleich der Ziffer „5“ ist.“
* **Anlage 6 lit c (Auszug):** „Mindestanzahl der gültigen Halbstundenmittelwerte (HMW) bzw. Tagesmittelwerte (TMW) zur Berechnung von Kennwerten: Kennwert Mindestanzahl der HMW Dreistundenmittelwert (MW3) 4 Achtstundenmittelwert (MW8) 12 Tagesmittelwert (TMW) 40 … Kennwert Mindestanzahl der TMW Jahresmittelwert (JMW) 90% […] während des Jahres“ (mit Fußnote 1: „Um systematische Einflüsse (Tagesgang) zu vermeiden, sind in diesem Fall mehr als 75% der HMW des Tages erforderlich.“, bezogen auf den Tagesmittelwert).
* **§ 26a Abs 1 IG-L:** „Der Landeshauptmann hat auf Grund der Überschreitung eines Alarmwerts gemäß Anlage 4 die Bevölkerung in dem betroffenen Gebiet über das Vorliegen dieser Überschreitung zu informieren.“ **Abs 4:** „Sobald die Alarmwerte gemäß Anlage 4 an allen Messstellen innerhalb eines Belastungsgebietes nicht mehr überschritten werden, hat der Landeshauptmann die Bevölkerung darüber in gleicher Weise zu informieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "IG-L §3" --gericht Vwgh --text`, `... "IG-L §14"`. Zu den Grenzwerten der Anlage 1 und zur Rundungsregel der Anlage 6 wurde in den gelesenen Rechtssätzen keine Entscheidung gefunden; das Modell folgt dem Wortlaut. (Zur Zielsetzung des IG-L: VwGH Ra 2025/11/0105, 31. 3. 2026, Rechtssatz `L01`: „… werden mit dem Straftatbestand nach dem IG-L im Wesentlichen Ziele des Umweltschutzes verfolgt“; das Modell macht daraus keine Rechenregel.)

## Befunde

* **Genau am Grenzwert ist keine Überschreitung (`gleich_ist_keine_ueberschreitung`)**; erst der Wert, der die letzte Stelle um 1 übersteigt, überschreitet. Ist der Messwert eine Stelle genauer angegeben, genügt die Ziffer 5: 50,5 µg/m³ überschreiten den Tagesmittelwert von 50, 50,4 nicht (`halbe_stelle`). Gerechnet wird in ganzen Zahlen (Zehntel), ohne Rundung.
* **Zulässige Überschreitungen von PM 10 beim Tagesmittelwert (`pm10_zulaessige_tage`):** Nach der Anlage 1a ab 2010 25 Tage; die Zahl 35 steht in § 16 Abs 1 und § 9a (siehe `IGL.Fahrverbot`). Das Modell nimmt für den Grenzwert die Anlage 1a (25 Tage) und führt die 35 als eigene Schwelle des § 16.
* **Jahresmittel braucht 90 % der Tagesmittelwerte (`jmw_datenverfuegbarkeit`):** In einem Jahr mit 365 Tagen sind 329 gültige Tagesmittelwerte nötig (90 % sind 328,5; auf ganze Tage aufgerundet), im Schaltjahr 330 (90 % von 366 sind 329,4).
* **Alarm endet erst, wenn alle Messstellen unter dem Alarmwert sind (`alarmende_alle_messstellen`).**

**Annahmen:** (1) Die Messwerte sind Eingaben in der Einheit der letzten Stelle des Grenzwerts (bei Blei Zehntel µg/m³, sonst ganze Einheiten); ein um eine Stelle genauerer Messwert ist in einem Zehntel dieser Einheit angegeben. (2) Die Anlage 6 lit a gilt nach ihrem Wortlaut für Immissionsgrenzwerte; für Alarmwerte wird sie sinngemäß angewendet (Annahme; § 7 Abs 2 sagt dasselbe für den AEI). (3) Ob ein Messwert gültig ist und ob eine Messstelle nach § 5 betrieben wird, ist Eingabe. (4) Der Schaltjahrbezug des Jahresmittels folgt `Grundlagen.Datum.schaltjahr`. (5) **Toleranzmarge Stickstoffdioxid (Lesart, gestützt auf Wortlaut und Behördenpraxis, keine Entscheidung):** Der Grenzwert des Jahresmittelwerts bleibt 30 µg/m³; für die Überschreitung zählt nach Anlage 6 lit a („unter Berücksichtigung der festgelegten Überschreitungsmöglichkeiten und Toleranzmargen“), § 2 Abs 13 („Toleranzmarge im Sinne dieses Bundesgesetzes bezeichnet das Ausmaß, in dem der Immissionsgrenzwert innerhalb der in Anlage 1 festgesetzten Fristen überschritten werden darf, ohne die Erstellung von Statuserhebungen (§ 8) und Programmen (§ 9a) zu bedingen“) und der Fußnote **) die Toleranzmarge von 5 µg/m³, die „gleich bleibend ab 1. Jänner 2010“ gilt und mangels Entfalls-Verordnung weitergilt: Überschritten ist der Wert also erst ab 36 µg/m³ (`Grenzwert.toleranzmarge`, `Grenzwert.ueberschreitungsschwelle`, `no2_toleranzmarge`). Gegenlesart: Dieselbe Fußnote sagt, der Grenzwert von 30 µg/m³ sei „ab 1. Jänner 2012 einzuhalten“; wer das als Ende der Marge liest, rechnet mit 31. Die Verordnung zum Entfall steht nicht im RIS, die Behörden rechnen mit 35 (Sekundärquelle). Ob § 16 Abs 1 („um mehr als 10 […] gemäß Anlage 1a“) auf 30 oder 35 aufbaut, ist nicht entschieden; `IGL.Fahrverbot` rechnet mit dem Grenzwert 30 (**Lesart**, keine Entscheidung; die Materialien ErläutRV 782 BlgNR XXIV. GP zu Z 37 und Z 39 sprechen eher für 30 plus 10, siehe dort, Issue 140, teilweise).

## Nicht modelliert

* Die Anlage 2 (weitere Immissionsgrenzwerte), die Anlagen 5, 5a bis 5c (Zielwerte), 7 und 8 (AEI), der Schwefeldioxid-Sonderfall der Fußnote *) (drei Halbstundenmittelwerte pro Tag bis 350 µg/m³, höchstens 48 im Kalenderjahr), die Grenzwerte für Arsen, Kadmium, Nickel und Benzo(a)pyren (Anlage 1a, ng/m³), Kennwerte wie Winter- und Perzentilwerte, die Verordnungsermächtigung des § 3 Abs 5, das Messkonzept (§ 4) und die Messstellen (§ 5).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IGL.Grenzwerte

open AustrianLawLean.Grundlagen

/-- Die Immissionsgrenzwerte der Anlagen 1a und 1b, die das Modell kennt (Auswahl). -/
inductive Grenzwert where
  /-- Schwefeldioxid, Halbstundenmittelwert (200 µg/m³; Sonderregel der Fußnote nicht modelliert). -/
  | so2Hmw
  /-- Schwefeldioxid, Tagesmittelwert (120 µg/m³). -/
  | so2Tmw
  /-- Kohlenstoffmonoxid, Achtstundenmittelwert (10 mg/m³). -/
  | coMw8
  /-- Stickstoffdioxid, Halbstundenmittelwert (200 µg/m³). -/
  | no2Hmw
  /-- Stickstoffdioxid, Jahresmittelwert (30 µg/m³, dazu Toleranzmarge 5 µg/m³: überschritten erst ab mehr als 35 µg/m³). -/
  | no2Jmw
  /-- PM 10, Tagesmittelwert (50 µg/m³, mit zulässigen Überschreitungen). -/
  | pm10Tmw
  /-- PM 10, Jahresmittelwert (40 µg/m³). -/
  | pm10Jmw
  /-- PM 2,5, Jahresmittelwert (25 µg/m³, Anlage 1b). -/
  | pm25Jmw
  /-- Blei in PM 10, Jahresmittelwert (0,5 µg/m³; Einheit hier 0,1 µg/m³, also 5). -/
  | bleiJmw
  /-- Benzol, Jahresmittelwert (5 µg/m³). -/
  | benzolJmw
  deriving DecidableEq, Repr

/-- Der Zahlenwert des Grenzwerts in der Einheit seiner letzten angegebenen Stelle. -/
def Grenzwert.wert : Grenzwert → Nat
  | .so2Hmw => 200
  | .so2Tmw => 120
  | .coMw8 => 10
  | .no2Hmw => 200
  | .no2Jmw => 30
  | .pm10Tmw => 50
  | .pm10Jmw => 40
  | .pm25Jmw => 25
  | .bleiJmw => 5
  | .benzolJmw => 5

/-- Die Toleranzmarge, die zum Grenzwert hinzukommt (Anlage 1a Fußnote **): für den Stickstoffdioxid-Jahresmittelwert 5 µg/m³ (gleich bleibend ab 1. Jänner 2010; die in der
    Fußnote vorgesehene Verordnung zum Entfall ist nicht ergangen), sonst 0. -/
def Grenzwert.toleranzmarge : Grenzwert → Nat
  | .no2Jmw => 5
  | _ => 0

/-- Der Wert, ab dem eine Überschreitung vorliegt: Grenzwert plus Toleranzmarge (Anlage 6 lit a: „unter Berücksichtigung der … Toleranzmargen“); die Überschreitung
    verlangt einen Messwert darüber (siehe `ueberschreitet`). -/
def Grenzwert.ueberschreitungsschwelle (gw : Grenzwert) : Nat := gw.wert + gw.toleranzmarge

/-- Wie genau der Messwert angegeben ist: in der Einheit der letzten Stelle des Grenzwerts oder um eine Stelle genauer (Zehntel dieser Einheit). -/
inductive Genauigkeit where
  | gleich
  | eineStelleMehr
  deriving DecidableEq, Repr

/-- Anlage 6 lit a: Ein Messwert ist größer als der Grenzwert, wenn die letzte Stelle um 1 überschritten wird; bei einer Stelle mehr, wenn diese Stelle mindestens 5 ist. Der Messwert ist in der Einheit seiner Genauigkeit angegeben. -/
def ueberschreitet (g : Nat) (messwert : Nat) : Genauigkeit → Bool
  | .gleich => decide (g < messwert)
  | .eineStelleMehr => decide (10 * g + 5 ≤ messwert)

/-- Überschreitet der Messwert den Grenzwert nach Anlage 6 lit a, unter Berücksichtigung der Toleranzmarge (Stickstoffdioxid-Jahresmittelwert: ab mehr als 35 µg/m³)? -/
def Grenzwert.ueberschritten (gw : Grenzwert) (messwert : Nat) (gen : Genauigkeit) : Bool :=
  ueberschreitet gw.ueberschreitungsschwelle messwert gen

/-- Anlage 1a Fußnote ***: Zulässige Überschreitungen des PM-10-Tagesmittelwerts je Kalenderjahr: bis 2004: 35, 2005 bis 2009: 30, ab 2010: 25. -/
def pm10ZulaessigeTage (jahr : Nat) : Nat :=
  if jahr ≤ 2004 then 35 else if jahr ≤ 2009 then 30 else 25

/-- Der Grenzwert des PM-10-Tagesmittelwerts ist in einem Kalenderjahr überschritten, wenn mehr Tage über 50 µg/m³ liegen, als zulässig sind. -/
def pm10TmwUeberschritten (jahr tageUeberGrenzwert : Nat) : Bool :=
  decide (pm10ZulaessigeTage jahr < tageUeberGrenzwert)

/-- Anlage 6 lit c: Ein Tagesmittelwert braucht mindestens 40 gültige Halbstundenmittelwerte. -/
def tmwBerechenbar (gueltigeHmw : Nat) : Bool := decide (40 ≤ gueltigeHmw)

/-- Anlage 6 lit c: Ein Achtstundenmittelwert braucht mindestens 12 gültige Halbstundenmittelwerte. -/
def mw8Berechenbar (gueltigeHmw : Nat) : Bool := decide (12 ≤ gueltigeHmw)

/-- Die Tage des Kalenderjahres. -/
def tageImJahr (jahr : Nat) : Nat := if Datum.schaltjahr jahr then 366 else 365

/-- Anlage 6 lit c: Ein Jahresmittelwert braucht gültige Tagesmittelwerte an mindestens 90 % der Tage des Jahres (ohne Rundung: `9 · Tage ≤ 10 · gültige`). -/
def jmwBerechenbar (jahr gueltigeTmw : Nat) : Bool := decide (9 * tageImJahr jahr ≤ 10 * gueltigeTmw)

/-- Die Schadstoffe, für die Anlage 4 Alarmwerte festlegt. -/
inductive Alarmstoff where
  | schwefeldioxid
  | stickstoffdioxid
  deriving DecidableEq, Repr

/-- Anlage 4: Alarmwert als gleitender Dreistundenmittelwert in µg/m³. -/
def Alarmstoff.alarmwert : Alarmstoff → Nat
  | .schwefeldioxid => 500
  | .stickstoffdioxid => 400

/-- Der Alarmwert ist überschritten (Annahme 2: nach der Regel der Anlage 6 lit a, in ganzen µg/m³). -/
def alarmUeberschritten (s : Alarmstoff) (mw3 : Nat) : Bool := ueberschreitet s.alarmwert mw3 .gleich

/-- § 26a Abs 4: Die Information über das Ende des Alarms ist erst zu geben, wenn der Alarmwert an allen Messstellen des Belastungsgebiets nicht mehr überschritten wird (`true` je Messstelle: überschritten). -/
def alarmEnde (ueberschrittenJeMessstelle : List Bool) : Bool := ueberschrittenJeMessstelle.all (fun b => !b)

/-- Genau der Grenzwert ist keine Überschreitung; ein Zähler darüber schon (ganze Einheit). -/
theorem gleich_ist_keine_ueberschreitung (gw : Grenzwert) :
    gw.ueberschritten gw.ueberschreitungsschwelle .gleich = false ∧ gw.ueberschritten (gw.ueberschreitungsschwelle + 1) .gleich = true := by
  cases gw <;> decide

/-- Toleranzmarge beim Stickstoffdioxid-Jahresmittelwert (Anlage 1a Fußnote **): Der Grenzwert bleibt 30 µg/m³, überschritten ist er erst ab 36 µg/m³; 35 µg/m³ genau
    (30 plus Marge 5) sind keine Überschreitung. Die anderen Grenzwerte haben keine Marge (PM 10 Tagesmittelwert: 51 überschreitet, 50 nicht). -/
theorem no2_toleranzmarge :
    Grenzwert.no2Jmw.wert = 30 ∧ Grenzwert.no2Jmw.toleranzmarge = 5 ∧
    Grenzwert.no2Jmw.ueberschritten 30 .gleich = false ∧ Grenzwert.no2Jmw.ueberschritten 35 .gleich = false ∧
    Grenzwert.no2Jmw.ueberschritten 36 .gleich = true ∧
    Grenzwert.pm10Tmw.ueberschritten 50 .gleich = false ∧ Grenzwert.pm10Tmw.ueberschritten 51 .gleich = true := by
  decide

/-- Bei einer Stelle mehr: 50,4 überschreitet den PM-10-Tagesmittelwert nicht, 50,5 schon (in Zehnteln: 504 und 505); ebenso Blei: 0,50 nicht, 0,55 schon (in Hundertsteln: 50 und 55). -/
theorem halbe_stelle :
    Grenzwert.pm10Tmw.ueberschritten 504 .eineStelleMehr = false ∧ Grenzwert.pm10Tmw.ueberschritten 505 .eineStelleMehr = true ∧
    Grenzwert.bleiJmw.ueberschritten 54 .eineStelleMehr = false ∧ Grenzwert.bleiJmw.ueberschritten 55 .eineStelleMehr = true := by
  decide

/-- Die Regel ist monoton: Ein größerer Messwert überschreitet immer, wenn ein kleinerer schon überschreitet. -/
theorem ueberschreitet_monoton (g m n : Nat) (h : m ≤ n) (gen : Genauigkeit) :
    ueberschreitet g m gen = true → ueberschreitet g n gen = true := by
  cases gen <;> simp [ueberschreitet] <;> omega

/-- Verträglichkeit der beiden Genauigkeiten: Ein um eine Stelle genauer angegebener Messwert, der überschreitet, liegt (auf die Einheit des Grenzwerts abgeschnitten) nicht unter dem Grenzwert. -/
theorem genauer_impliziert_nicht_kleiner (g m : Nat) (h : ueberschreitet g m .eineStelleMehr = true) : g ≤ m / 10 := by
  simp [ueberschreitet] at h
  omega

/-- Zulässige PM-10-Überschreitungstage nach Jahr: 2004: 35; 2005 bis 2009: 30; ab 2010: 25. Im Jahr 2027 sind 25 Tage zulässig: 25 Tage überschreiten den Grenzwert nicht, 26 schon. -/
theorem pm10_zulaessige_tage :
    pm10ZulaessigeTage 2004 = 35 ∧ pm10ZulaessigeTage 2005 = 30 ∧ pm10ZulaessigeTage 2009 = 30 ∧ pm10ZulaessigeTage 2010 = 25 ∧
    pm10TmwUeberschritten 2027 25 = false ∧ pm10TmwUeberschritten 2027 26 = true := by
  decide

/-- Die zulässige Zahl nimmt mit den Jahren nie zu. -/
theorem pm10_zulaessig_monoton (a b : Nat) (h : a ≤ b) : pm10ZulaessigeTage b ≤ pm10ZulaessigeTage a := by
  unfold pm10ZulaessigeTage
  by_cases h1 : a ≤ 2004 <;> by_cases h2 : a ≤ 2009 <;> by_cases h3 : b ≤ 2004 <;> by_cases h4 : b ≤ 2009 <;>
    simp [h1, h2, h3, h4] <;> omega

/-- Datenverfügbarkeit: Tagesmittelwert ab 40 gültigen Halbstundenmittelwerten (39 nicht); Achtstundenmittelwert ab 12; Jahresmittelwert 2027 (365 Tage): 329 gültige Tagesmittelwerte (328 nicht), im Schaltjahr 2028 (366 Tage): 330 (329 nicht). -/
theorem jmw_datenverfuegbarkeit :
    tmwBerechenbar 39 = false ∧ tmwBerechenbar 40 = true ∧ mw8Berechenbar 11 = false ∧ mw8Berechenbar 12 = true ∧
    tageImJahr 2027 = 365 ∧ tageImJahr 2028 = 366 ∧
    jmwBerechenbar 2027 328 = false ∧ jmwBerechenbar 2027 329 = true ∧
    jmwBerechenbar 2028 329 = false ∧ jmwBerechenbar 2028 330 = true := by
  decide

/-- Alarmwerte: Schwefeldioxid 500, Stickstoffdioxid 400 (gleitender Dreistundenmittelwert); genau der Alarmwert überschreitet nicht. Der Alarm endet erst, wenn keine Messstelle mehr überschreitet. -/
theorem alarmende_alle_messstellen :
    alarmUeberschritten .schwefeldioxid 500 = false ∧ alarmUeberschritten .schwefeldioxid 501 = true ∧
    alarmUeberschritten .stickstoffdioxid 400 = false ∧ alarmUeberschritten .stickstoffdioxid 401 = true ∧
    alarmEnde [false, false, false] = true ∧ alarmEnde [false, true, false] = false ∧ alarmEnde [] = true := by
  decide

end AustrianLawLean.IGL.Grenzwerte
