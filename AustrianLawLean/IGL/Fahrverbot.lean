import AustrianLawLean.IGL.Grenzwerte
import AustrianLawLean.Grundlagen.Datum

/-!
# Immissionsschutzgesetz – Luft: Zusätzliche Maßnahmen und Fahrverbote (§ 14 Abs 1 bis 3, § 16 Abs 1 und 2)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft (IG-L, Gesetzesnummer 10011027) § 14 (`NOR40208921`), § 16 (`NOR40120338`). Eine kundgemachte künftige Fassung ab 1. Jänner 2027 gibt es nicht
(Abfrage mit `--datum 2031-01-01`); beide Fassungen sind gleich.

Zitate:
* **§ 16 Abs 1 IG-L (Satz 1):** „Bei Überschreitungen des Jahresmittelwerts für Stickstoffdioxid gemäß Anlage 1a um mehr als 10 […] oder bei mehr als 35 Überschreitungen des Tagesmittelwerts für PM 10 gemäß Anlage 1a und wenn zu erwarten ist, dass trotz Anordnung und Umsetzung von Maßnahmen gemäß §§ 13 bis 15 in der Fassung dieses Bundesgesetzes BGBl. I Nr. 77/2010 weitere Überschreitungen des Jahresmittelwerts für Stickstoffdioxid gemäß Anlage 1a um mehr als 10 […] oder mehr als 35 Überschreitungen des Tagesmittelwerts für PM 10 gemäß Anlage 1a auftreten, sind unter Beachtung der Grundsätze des § 9b Maßnahmen anzuordnen.“ Z 4: „zeitliche und räumliche Beschränkungen für Kraftfahrzeuge, ausgenommen die in Abs. 2 genannten Fahrzeuge“.
* **§ 16 Abs 1 IG-L (letzter Satz):** „Unter den selben Voraussetzungen wie bei Überschreitungen des Jahresmittelwerts für Stickstoffdioxid gemäß Anlage 1a um mehr als 10 […] oder bei mehr als 35 Überschreitungen des Tagesmittelwerts für PM 10 gemäß Anlage 1a sind bei Überschreitung der anderen in Anlage 1, 2 und 5 sowie einer Verordnung gemäß § 3 Abs. 5 enthaltenen Immissionsgrenz- bzw. -zielwerte um mehr als 50 v.H. in mehr als einem Beurteilungszeitraum zusätzlich zu den in §§ 13 bis 15 vorgesehenen Maßnahmen die in Z 1 bis 5 vorgesehenen Maßnahmen anzuordnen.“
* **§ 16 Abs 2 IG-L:** „Ausgenommen von einem Fahrverbot gemäß Abs. 1 Z 4 sind jedenfalls Fahrzeuge gemäß § 14 Abs. 2 Z 1 und 5 sowie Fahrzeuge, die 1. der unternehmerischen Versorgung mit zur Befriedigung der notwendigen Bedürfnisse des täglichen Lebens dienenden verderblichen Waren, 2. der unaufschiebbaren landwirtschaftlichen Tätigkeit für eine gesicherte Nahrungsmittelproduktion oder 3. der Versorgung mit mobilen Hilfsdiensten dienen. Weitere Ausnahmen sind erforderlichenfalls vom Landeshauptmann festzulegen.“
* **§ 14 Abs 1 IG-L (Satz 1 bis 3):** „Für Kraftfahrzeuge im Sinne des § 2 Abs. 1 Z 1 KFG 1967, BGBl. Nr. 267, oder für bestimmte Gruppen von Kraftfahrzeugen können Geschwindigkeitsbeschränkungen und zeitliche und räumliche Beschränkungen des Verkehrs angeordnet werden. Wenn derartige Beschränkungen Autobahnen oder Schnellstraßen betreffen, ist dem Bundesminister für Verkehr, Innovation und Technologie Gelegenheit zur Stellungnahme zu geben. Diese Beschränkungen auf Autobahnen oder Schnellstraßen können für bis zu drei Monate angeordnet werden.“
* **§ 14 Abs 2 IG-L (Z 1, 2, 3, 5, 6 lit a, 7, 8; Wortlaut gekürzt):** „Zeitliche und räumliche Beschränkungen sind nicht anzuwenden auf 1. die in §§ 26, 26a Abs. 1 und 4 und 27 StVO 1960, BGBl. Nr. 159, genannten Einsatzfahrzeuge, Fahrzeuge im öffentlichen Dienst, … 2. Fahrzeuge der Land- und Forstwirtschaft in Ausübung einer land- oder forstwirtschaftlichen Haupttätigkeit, 3. Fahrzeuge, für deren Benützung im Sanierungsgebiet ein im Einzelfall zu prüfendes überwiegendes öffentliches Interesse besteht und die entsprechend einer Verordnung nach Abs. 4 gekennzeichnet sind, sofern nicht in einer Verordnung gemäß § 10 für Straßenbenützung der betreffenden Art nach Abwägung der Interessen die Erteilung von Ausnahmegenehmigungen für bestimmte Gruppen von Kraftfahrzeugen wegen ihres wesentlichen Emissionsbeitrages ausgeschlossen wird, … 5. Fahrzeuge mit monovalentem Methangasantrieb oder ausschließlich elektrischem Antrieb sowie plug-in-hybrid-elektrische Fahrzeuge, die mit ausschließlich elektrischem Antrieb eine Mindestreichweite von 50 km aufweisen, 6. folgende Fahrzeuge, sofern sie den Euroklassen 5, 6 oder höher entsprechen: a) Fahrzeuge von Ärzten, Tierärzten, Bestattungsunternehmungen in Ausübung ihres Dienstes, …“ (Z 4, Z 7 und Z 8 siehe RIS: Werkverkehr N1 und N2 kleiner Unternehmen mit Kennzeichnung, Flugplätze, Ausweisinhaber § 29b StVO 1960.)
* **§ 14 Abs 3 IG-L (Satz 5 und 6):** „Die Ausnahme ist von der Behörde befristet, für Fahrzeuge gemäß Abs. 2 Z 3 höchstens für 36 Monate ab Erteilung der Ausnahme zu gewähren. Für Fahrzeuge gemäß Abs. 2 Z 4 ist die Ausnahme für Fahrzeuge der Euroklasse 0 bis 36 Monate nach Inkrafttreten dieses Bundesgesetzes und für Fahrzeuge der Euroklasse 1 und höher für jeweils 36 Monate ab Erteilung der Ausnahme zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 2007/07/0076, 24. 4. 2008, Rechtssatz `X01`** (IG-L 1997 § 10, § 14, § 16 Abs 1 Z 4, § 30 Abs 1 Z 4): „Nach § 30 Abs 1 Z 4 IG-L 1997 begeht eine Verwaltungsübertretung, wer einer gemäß § 14 und § 16 Abs 1 Z 4 erlassenen und entsprechend kundgemachten Anordnung des Maßnahmenkatalogs gemäß § 10 zuwider handelt.“ Das Modell rechnet die Ausnahmen; die Strafe steht in `IGL.Strafen`.
* **VwGH Ra 2025/11/0105, 31. 3. 2026, Rechtssatz `L02`** (IG-L 1997 § 14 Abs 2a Z 2): „Die nach § 14 IG-L angeordneten Geschwindigkeitsbeschränkungen gelten weiterhin für alle nicht von § 14 Abs. 2a Z 2 IG-L erfassten Fahrzeuge.“ Die Ausnahme für reine Elektrofahrzeuge von Geschwindigkeitsbeschränkungen (Abs 2a) ist nicht modelliert; für Geschwindigkeitsbeschränkungen gilt Abs 2a, nicht Abs 2.

## Materialien (Issue 140, teilweise: 30 plus 10 oder 35 plus 10)

Keine Entscheidung eines Höchstgerichts zur Schwelle des § 16 Abs 1 für Stickstoffdioxid (VwGH-Abfrage `IG-L §16`: nur Ro 2014/07/0096 und 2007/07/0076, beide ohne Aussage zur Schwelle; VfGH: keine Treffer; Volltextsuche „Toleranzmarge Stickstoffdioxid“ bei VwGH, VfGH, Justiz: keine Treffer). Die Materialien sprechen eher für 30 plus 10, also mehr als 40 (Lesart bleibt, kein bindender Beleg):
* **ErläutRV 782 BlgNR XXIV. GP (zu BGBl. I Nr. 77/2010), zu Z 37 (§ 16):** „Im Vollzug des Gesetzes hat sich gezeigt, dass häufig selbst die Mindesterfordernisse der EU-Luftqualitätsrichtlinie mit den Maßnahmen der §§ 13 bis 15 nicht erreicht werden. Daher müssen den Vollzugsbehörden weitergehende Maßnahmen zur Verfügung stehen, die ausreichend sind, um bei Überschreitung der Immissionsgrenzwerte der Richtlinie effiziente Maßnahmen zu setzen“ (gelesen auf parlament.gv.at, `/dokument/XXIV/I/782/fname_188862.pdf`). Der Grenzwert der Richtlinie 2008/50/EG für das Kalenderjahr ist 40 µg/m³ (Anhang XI, Toleranzmarge abgebaut „bis auf 0 % am 1. Januar 2010“; gelesen auf eur-lex.europa.eu, CELEX 32008L0050). Die Erläuterung nennt die 40 nicht ausdrücklich; der Schluss auf 40 ist eine Auslegung.
* **Parallelnormen mit gleichem Wortlaut:** § 9a Abs 1 und § 20 Abs 3 nennen „des um 10 µg/m3 erhöhten Jahresmittelwertes für Stickstoffdioxid gemäß Anlage 1a“ (BGBl. I Nr. 77/2010). ErläutRV zu Z 39 (§ 20): „Dabei sind der JMW für NO2 und der TMW für PM10 erhöht und entsprechen den Mindesterfordernissen der EU- Luftqualitätsrichtlinie.“ Das BVwG rechnet bei § 20 Abs 3 mit 40 als Genehmigungsgrenzwert neben dem Grenzwert „35 μg/m³ (inklusive 5 μg/m³ Toleranzmarge)“ (BVwG 5. 12. 2022, W248 2236053-1; ebenso BVwG W248 2205132-1, 4. 8. 2020, Tabelle „NO2 JMW 30 40“). Das BVwG ist kein Höchstgericht, und es betrifft § 20, nicht § 16.
* **ErläutRV zu Z 51 (Anlage 1a):** „Die Toleranzmarge von 5 µg/m³ beim JMW für NO2 bleibt ab dem 1. Jänner 2010 unverändert erhalten.“ Die Marge gilt also fort; ob sie die Basis der „mehr als 10“ in § 16 verschiebt, sagen die Materialien nicht.

## Befunde

* **Das Fahrverbot nach § 16 hat weniger gesetzliche Ausnahmen als die Beschränkung nach § 14 (`ausnahme16_enger`):** § 16 Abs 2 nennt „jedenfalls“ nur die Fahrzeuge des § 14 Abs 2 Z 1 und 5 und drei weitere Gruppen; zu den übrigen Ausnahmen des § 14 Abs 2 (Z 2, 3, 4, 6, 7, 8) sagt § 16 Abs 2 nichts, weitere Ausnahmen legt der Landeshauptmann fest. Das Modell gibt dafür das offene Ergebnis `verordnungMassgebend` aus und rechnet sie nicht als ausgenommen.
* **Zwei Schwellen für PM 10 (`zusatzmassnahmen_pm10`):** Beim PM-10-Tagesmittelwert gilt für zusätzliche Maßnahmen die Zahl 35 (nicht die 25 der Anlage 1a ab 2010); siehe `IGL.Grenzwerte.pm10_zulaessige_tage`. Der Wortlaut des § 16 Abs 1 verweist zwar für die Überschreitung auf die Anlage 1a, nennt aber ausdrücklich „mehr als 35“.
* **Ohne Prognose keine Pflicht (`ohne_prognose_keine_pflicht`):** Zusätzliche Maßnahmen setzen voraus, dass trotz der Maßnahmen nach §§ 13 bis 15 weitere Überschreitungen zu erwarten sind (Prognose, Eingabe).
* **Andere Schadstoffe (`andere_schadstoffe_150_prozent`):** Mehr als 50 v.H. über dem Grenzwert, also mehr als das Eineinhalbfache, in mehr als einem Beurteilungszeitraum; per Kreuzmultiplikation `3 · g < 2 · m`.
* **Die Ausnahme dauert höchstens 36 Monate (`ausnahme_ende_beispiele`):** Das Ende liegt kalendermäßig 36 Monate nach der Erteilung (mit Klemmregel am Monatsende, z. B. Erteilung am 29. 2. 2028: 28. 2. 2031). „Höchstens“ steht im Wortlaut nur für Fahrzeuge nach Abs 2 Z 3; für Z 4 (Euroklasse 1 und höher) ist die Ausnahme „für jeweils 36 Monate ab Erteilung … zu gewähren“, für Euroklasse 0 gilt eine feste Frist ab Inkrafttreten (nicht modelliert).

**Annahmen:** (1) Die Messwerte sind ganze µg/m³ ohne Anwendung der Rundungsregel der Anlage 6 (Eingabe nach Anlage 6; die Stufe „um mehr als 10“ ist `Grenzwert.no2Jmw.wert + 10 < Messwert`, also über 40: Grenzwert 30 ohne die Toleranzmarge der Fußnote **) der Anlage 1a; ob § 16 Abs 1 auf dem Grenzwert 30 oder auf 35 mit Toleranzmarge aufbaut, ist nicht entschieden: **Lesart**, durch die Materialien (Abschnitt Materialien) gestützt, aber nicht durch ein Höchstgericht entschieden; Issue 140, teilweise; siehe `IGL.Grenzwerte`). (2) Die Prognose und die Zuordnung eines Fahrzeugs zu einer Gruppe des § 14 Abs 2 (z. B. „Haupttätigkeit“, „Einzelfall geprüft“) sind Eingaben. (3) „Ab Erteilung der Ausnahme“ ist der Tag der Erteilung (Eingabe), 36 Monate kalendermäßig, ohne Verschiebung auf einen Werktag (das Gesetz ordnet nichts an). (4) Die bis zu drei Monate dauernden Beschränkungen auf Autobahnen und Schnellstraßen rechnen ab dem Tag der Anordnung (Lesart).

## Nicht modelliert

* Die Maßnahmen Z 1 bis 3 und 5 des § 16 Abs 1 (Emissionsgrenzwerte, Brennstoffverbote, Stoffverbote), die Ausnahmen der Geschwindigkeitsbeschränkungen (§ 14 Abs 2a), die Verkehrsbeeinflussungsanlagen (Abs 6a bis 6d), die Kennzeichnung (Abs 4), die Prüfung durch die Bezirksverwaltungsbehörde (Abs 3 im Übrigen), die Kundmachung (§ 14 Abs 6, § 16 Abs 3), Hilfe der Straßenaufsicht (Abs 5, 7), das Verhältnis zu den Grundsätzen des § 9b, die Verhältnismäßigkeit der Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IGL.Fahrverbot

open AustrianLawLean.Grundlagen
open AustrianLawLean.IGL.Grenzwerte

/-- Ausgang der Prüfung der zusätzlichen Maßnahmen nach § 16 Abs 1. -/
inductive Folge where
  /-- Zusätzliche Maßnahmen (Z 1 bis 5, darunter Fahrverbote) sind anzuordnen. -/
  | zusaetzlichAnzuordnen
  /-- Nur die Maßnahmen der §§ 13 bis 15; die Voraussetzungen des § 16 Abs 1 liegen nicht vor. -/
  | nurGrundmassnahmen
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 1: Stickstoffdioxid-Jahresmittelwert um mehr als 10 µg/m³ über 30 (also mehr als 40; **Lesart**, ohne die Toleranzmarge der Anlage 1a Fußnote **): Mit der Marge, die `IGL.Grenzwerte` für die Überschreitung rechnet, wären es mehr als 45; Issue 140), oder mehr als 35 PM-10-Überschreitungstage; und es ist zu erwarten, dass trotz der Maßnahmen nach §§ 13 bis 15 weitere solche Überschreitungen auftreten (`prognose`). -/
def zusatzmassnahmen (no2Jmw pm10Tage : Nat) (prognose : Bool) : Folge :=
  if prognose && (decide (Grenzwert.no2Jmw.wert + 10 < no2Jmw) || decide (35 < pm10Tage)) then .zusaetzlichAnzuordnen
  else .nurGrundmassnahmen

/-- § 16 Abs 1 letzter Satz: Andere Immissionsgrenz- oder -zielwerte `g` um mehr als 50 v.H. überschritten (`3 · g < 2 · m`) in mehr als einem Beurteilungszeitraum, unter derselben Prognose. -/
def zusatzmassnahmenAndere (g m : Nat) (beurteilungszeitraeume : Nat) (prognose : Bool) : Folge :=
  if prognose && decide (3 * g < 2 * m) && decide (1 < beurteilungszeitraeume) then .zusaetzlichAnzuordnen
  else .nurGrundmassnahmen

/-- Fahrzeugkategorien, die § 14 Abs 2 und § 16 Abs 2 unterscheiden (Auswahl; die Zuordnung ist Eingabe). -/
inductive Fahrzeug where
  /-- § 14 Abs 2 Z 1: Einsatzfahrzeuge, öffentlicher Dienst, Straßendienst, Müllabfuhr usw. -/
  | einsatzUndOeffentlich
  /-- § 14 Abs 2 Z 2: Land- und Forstwirtschaft in Ausübung einer Haupttätigkeit. -/
  | landForstHaupttaetigkeit
  /-- § 14 Abs 2 Z 3: überwiegendes öffentliches Interesse im Sanierungsgebiet; `gekennzeichnet`: nach der Verordnung gekennzeichnet; `ausgeschlossen`: Die Verordnung nach § 10 schließt die Ausnahme für diese Gruppe wegen ihres Emissionsbeitrags aus. -/
  | ueberwiegendesInteresse (gekennzeichnet ausgeschlossen : Bool)
  /-- § 14 Abs 2 Z 4: Fahrzeuge der Klassen N1 und N2 im Werkverkehr (Güterbeförderungsgesetz § 10) im Sanierungsgebiet durch Unternehmer mit höchstens 4 Lastkraftwagen; `gekennzeichnet`: nach der Verordnung nach Abs 4 gekennzeichnet (die übrigen Kriterien sind im Einzelfall zu prüfen, Eingabe). -/
  | werkverkehrKleinunternehmen (gekennzeichnet : Bool)
  /-- § 14 Abs 2 Z 5: monovalenter Methangasantrieb, rein elektrisch oder Plug-in-Hybrid mit mindestens 50 km elektrischer Reichweite. -/
  | emobil
  /-- § 14 Abs 2 Z 6: Ärzte, Tierärzte, Bestatter, Personenbeförderung, Ladetätigkeit, Kombinierter Verkehr; Euroklasse. -/
  | berufsfahrzeug (euroklasse : Nat)
  /-- § 14 Abs 2 Z 7: Flugplätze mit Betriebspflicht. -/
  | flugplatz
  /-- § 14 Abs 2 Z 8: Inhaber eines Ausweises nach § 29b StVO 1960. -/
  | ausweis29b
  /-- § 16 Abs 2 Z 1: unternehmerische Versorgung mit verderblichen Waren. -/
  | verderblicheWaren
  /-- § 16 Abs 2 Z 2: unaufschiebbare landwirtschaftliche Tätigkeit. -/
  | unaufschiebbareLandwirtschaft
  /-- § 16 Abs 2 Z 3: mobile Hilfsdienste. -/
  | mobileHilfsdienste
  /-- Ein Fahrzeug, bei dem keines der hier aufgezählten Merkmale zutrifft (Eingabe: der Aufrufer ordnet jedes zutreffende Merkmal einzeln zu; es steht für „kein Merkmal angegeben“, nicht dafür, dass das Gesetz keine Ausnahme kennt). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung der Ausnahme. -/
inductive Ausnahme where
  /-- Das Fahrzeug ist nach dem Gesetz ausgenommen. -/
  | ausgenommen
  /-- Das Fahrzeug ist nach dem Gesetz nicht ausgenommen. -/
  | nichtAusgenommen
  /-- Das Gesetz entscheidet nicht; weitere Ausnahmen legt der Landeshauptmann fest (§ 16 Abs 2 letzter Satz). -/
  | verordnungMassgebend
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Ausnahmen von zeitlichen und räumlichen Beschränkungen nach § 14 (nicht von Geschwindigkeitsbeschränkungen) für ein Fahrzeug mit dem angegebenen Merkmal. Z 3 und Z 4 brauchen die Kennzeichnung (Z 3 darf nicht durch die Verordnung ausgeschlossen sein), Z 6 die Euroklasse 5 oder höher. `nichtAusgenommen` heißt nur: Dieses Merkmal begründet keine Ausnahme nach § 14 Abs 2; hat das Fahrzeug mehrere Merkmale (etwa ein Lieferwagen für verderbliche Waren im Werkverkehr), ist jedes einzeln zu prüfen. Die Merkmale des § 16 Abs 2 Z 1 bis 3 gehören nicht zu § 14 Abs 2. -/
def ausnahme14 : Fahrzeug → Ausnahme
  | .einsatzUndOeffentlich => .ausgenommen
  | .landForstHaupttaetigkeit => .ausgenommen
  | .ueberwiegendesInteresse gekennzeichnet ausgeschlossen =>
      if gekennzeichnet && !ausgeschlossen then .ausgenommen else .nichtAusgenommen
  | .werkverkehrKleinunternehmen gekennzeichnet => if gekennzeichnet then .ausgenommen else .nichtAusgenommen
  | .emobil => .ausgenommen
  | .berufsfahrzeug e => if 5 ≤ e then .ausgenommen else .nichtAusgenommen
  | .flugplatz => .ausgenommen
  | .ausweis29b => .ausgenommen
  | _ => .nichtAusgenommen

/-- § 16 Abs 2: Ausnahmen vom Fahrverbot nach § 16 Abs 1 Z 4: „jedenfalls“ die Fahrzeuge des § 14 Abs 2 Z 1 und 5 und die drei Gruppen des § 16 Abs 2; für alle anderen entscheidet die Verordnung des Landeshauptmanns. -/
def ausnahme16 : Fahrzeug → Ausnahme
  | .einsatzUndOeffentlich => .ausgenommen
  | .emobil => .ausgenommen
  | .verderblicheWaren => .ausgenommen
  | .unaufschiebbareLandwirtschaft => .ausgenommen
  | .mobileHilfsdienste => .ausgenommen
  | _ => .verordnungMassgebend

/-- § 14 Abs 3: Das Ende der höchstens 36 Monate dauernden Ausnahme (kalendermäßig mit Klemmregel). -/
def ausnahmeEnde (erteilt : Datum) : Datum := Datum.plusMonate erteilt 36

/-- § 14 Abs 1 Satz 3: Das Ende einer bis zu drei Monate dauernden Beschränkung auf Autobahnen und Schnellstraßen (Lesart: ab Anordnung). -/
def autobahnBeschraenkungEnde (angeordnet : Datum) : Datum := Datum.plusMonate angeordnet 3

/-- Die Schwellen der zusätzlichen Maßnahmen: Stickstoffdioxid-Jahresmittel 40 ist noch nicht genug, 41 genügt; 35 PM-10-Tage sind nicht genug, 36 genügen. -/
theorem zusatzmassnahmen_pm10 :
    zusatzmassnahmen 41 0 true = .zusaetzlichAnzuordnen ∧ zusatzmassnahmen 40 0 true = .nurGrundmassnahmen ∧
    zusatzmassnahmen 0 36 true = .zusaetzlichAnzuordnen ∧ zusatzmassnahmen 0 35 true = .nurGrundmassnahmen ∧
    zusatzmassnahmen 0 26 true = .nurGrundmassnahmen := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `zusatzmassnahmen`.) Ohne Prognose weiterer Überschreitungen gibt es keine Pflicht zu zusätzlichen Maßnahmen, auch bei hohen Werten. -/
theorem ohne_prognose_keine_pflicht (no2 tage : Nat) :
    zusatzmassnahmen no2 tage false = .nurGrundmassnahmen := by
  simp [zusatzmassnahmen]

/-- Die Pflicht zu zusätzlichen Maßnahmen wächst mit den Werten (Stickstoffdioxid und Tage). -/
theorem zusatzmassnahmen_monoton (a b c d : Nat) (ha : a ≤ b) (hc : c ≤ d) (p : Bool)
    (h : zusatzmassnahmen a c p = .zusaetzlichAnzuordnen) : zusatzmassnahmen b d p = .zusaetzlichAnzuordnen := by
  unfold zusatzmassnahmen at h ⊢
  cases p <;> simp at h ⊢ <;> omega

/-- Andere Schadstoffe: Bei Grenzwert 50 sind 75 (genau das Eineinhalbfache) nicht „mehr als 50 v.H.“, 76 schon; in nur einem Beurteilungszeitraum genügt es nicht. -/
theorem andere_schadstoffe_150_prozent :
    zusatzmassnahmenAndere 50 75 2 true = .nurGrundmassnahmen ∧ zusatzmassnahmenAndere 50 76 2 true = .zusaetzlichAnzuordnen ∧
    zusatzmassnahmenAndere 50 76 1 true = .nurGrundmassnahmen ∧ zusatzmassnahmenAndere 50 76 2 false = .nurGrundmassnahmen := by
  decide

/-- Z 4 (Werkverkehr, gekennzeichnet) ist nach § 14 ausgenommen, nach § 16 nicht kraft Gesetzes; ohne Kennzeichnung nicht ausgenommen. -/
theorem werkverkehr_z4 :
    ausnahme14 (.werkverkehrKleinunternehmen true) = .ausgenommen ∧ ausnahme14 (.werkverkehrKleinunternehmen false) = .nichtAusgenommen ∧
    ausnahme16 (.werkverkehrKleinunternehmen true) = .verordnungMassgebend := by
  decide

/-- Elektrofahrzeuge sind in beiden Regelungen ausgenommen; das Berufsfahrzeug mit Euro 5 ist von der Beschränkung nach § 14 ausgenommen, vom Fahrverbot nach § 16 aber nicht kraft Gesetzes (die Verordnung des Landeshauptmanns entscheidet), mit Euro 4 gar nicht. -/
theorem ausnahme16_enger :
    ausnahme14 .emobil = .ausgenommen ∧ ausnahme16 .emobil = .ausgenommen ∧
    ausnahme14 (.berufsfahrzeug 5) = .ausgenommen ∧ ausnahme16 (.berufsfahrzeug 5) = .verordnungMassgebend ∧
    ausnahme14 (.berufsfahrzeug 4) = .nichtAusgenommen ∧
    ausnahme14 (.ueberwiegendesInteresse true false) = .ausgenommen ∧ ausnahme14 (.ueberwiegendesInteresse false false) = .nichtAusgenommen ∧
    ausnahme14 (.ueberwiegendesInteresse true true) = .nichtAusgenommen ∧
    ausnahme16 .verderblicheWaren = .ausgenommen ∧ ausnahme14 .verderblicheWaren = .nichtAusgenommen ∧
    ausnahme16 .sonstiges = .verordnungMassgebend := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `ausnahme14` und `ausnahme16`.) Die Fahrzeuge des § 14 Abs 2 Z 1 und 5 sind nach beiden Bestimmungen „jedenfalls“ ausgenommen. -/
theorem jedenfalls_ausgenommen (f : Fahrzeug) (h : f = .einsatzUndOeffentlich ∨ f = .emobil) :
    ausnahme14 f = .ausgenommen ∧ ausnahme16 f = .ausgenommen := by
  rcases h with rfl | rfl <;> decide

/-- Die Ausnahme dauert höchstens 36 Monate: Erteilung 31. 3. 2027 gibt das Ende 31. 3. 2030; Erteilung 29. 2. 2028 das Ende 28. 2. 2031 (Klemmregel); drei Monate Autobahnbeschränkung ab 30. 11. 2027: Ende am 29. 2. 2028 (Schaltjahr, Klemmregel). -/
theorem ausnahme_ende_beispiele :
    ausnahmeEnde ⟨2027, 3, 31⟩ = ⟨2030, 3, 31⟩ ∧ ausnahmeEnde ⟨2028, 2, 29⟩ = ⟨2031, 2, 28⟩ ∧
    autobahnBeschraenkungEnde ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ := by
  decide +kernel

end AustrianLawLean.IGL.Fahrverbot
