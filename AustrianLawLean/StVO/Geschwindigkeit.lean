import AustrianLawLean.FSG.Entziehung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Geschwindigkeit: Höchstgeschwindigkeiten, Strafen und Entziehung (StVO §§ 2, 20, 99; FSG §§ 4, 7, 26)

Fassung: RIS, geltende Fassung am 4. Dezember 2026; § 2 StVO und die Zitate aus § 7 Abs 3 Z 3 FSG am
11. Dezember 2026 abgefragt (die übrigen Zitate am selben Tag unverändert wiedergefunden).
* StVO 1960 § 2 (`NOR40276985`), § 20 (`NOR40276968`), § 99 (`NOR40280099`)
* FSG § 4 (`NOR40277333`), § 7 (`NOR40236370`), § 26 (`NOR40277412`)
* Historisch, nur zum Vergleich: FSG § 7 in der Fassung vom 23. März 2004 (`NOR40030439`), dem Tag von
  VwGH 2002/11/0135 (siehe Rechtsprechung).

Zitate:
* **StVO § 20 Abs 1 Satz 1:** „Der Lenker eines Fahrzeuges hat die Fahrgeschwindigkeit den gegebenen
  oder durch Straßenverkehrszeichen angekündigten Umständen, insbesondere den Straßen-, Verkehrs- und
  Sichtverhältnissen, sowie den Eigenschaften von Fahrzeug und Ladung anzupassen.“
* **StVO § 20 Abs 2:** „Sofern die Behörde nicht gemäß § 43 eine geringere Höchstgeschwindigkeit
  erläßt oder eine höhere Geschwindigkeit erlaubt, darf der Lenker eines Fahrzeuges im Ortsgebiet
  nicht schneller als 50 km/h, auf Autobahnen nicht schneller als 130 km/h und auf den übrigen
  Freilandstraßen nicht schneller als 100 km/h fahren.“
* **StVO § 2 Abs 1 Z 15 und 16:** „Ortsgebiet: das Straßennetz innerhalb der Hinweiszeichen „Ortstafel“
  (§ 53 Z 17a) und „Ortsende“ (§ 53 Z 17b);“ „Freilandstraße: eine Straße außerhalb von Ortsgebieten;“
* **StVO § 99 Abs 2d:** Geldstrafe „von 200 bis 5000 Euro“ für den, der „die zulässige
  Höchstgeschwindigkeit um mehr als 30 km/h überschreitet“.
* **StVO § 99 Abs 2e:** Geldstrafe „von 400 bis 6000 Euro“ für den, der „die jeweils zulässige
  Höchstgeschwindigkeit im Ortsgebiet um mehr als 40 km/h oder außerhalb des Ortsgebiets um mehr als
  50 km/h überschreitet“.
* **StVO § 99 Abs 2f:** Geldstrafe „von 500 bis 7500 Euro“ für den, der „die jeweils zulässige
  Geschwindigkeit im Ortsgebiet um mehr als 60 km/h und außerhalb des Ortsgebietes um mehr als
  70 km/h überschreitet“.
* **StVO § 99 Abs 3 lit a:** „Geldstrafe bis zu 726 Euro“ für sonstige Verstöße gegen die StVO, die
  nicht nach den dort genannten Absätzen zu bestrafen sind.
* **FSG § 7 Abs 3 Z 3:** bestimmte Tatsache, wenn jemand „als Lenker eines Kraftfahrzeuges durch
  Übertretung von Verkehrsvorschriften ein Verhalten setzt, das an sich geeignet ist, besonders
  gefährliche Verhältnisse herbeizuführen, oder mit besonderer Rücksichtslosigkeit gegen die für das
  Lenken eines Kraftfahrzeuges maßgebenden Verkehrsvorschriften verstoßen hat; als Verhalten, das
  geeignet ist, besonders gefährliche Verhältnisse herbeizuführen, gelten insbesondere a. erhebliche
  Überschreitungen der jeweils zulässigen Höchstgeschwindigkeit vor Schulen, Kindergärten und
  vergleichbaren Einrichtungen sowie auf Schutzwegen oder Radfahrerüberfahrten, sowie jedenfalls
  Überschreitungen der jeweils zulässigen Höchstgeschwindigkeit im Ortsgebiet um mehr als 80 km/h oder
  außerhalb des Ortsgebiets um mehr als 90 km/h“. In der Fassung vom 23. März 2004 (`NOR40030439`,
  historisch) fehlt der Halbsatz „sowie jedenfalls …“; der erste Teil der Z 3 („ein Verhalten setzt,
  dass an sich geeignet ist, besonders gefährliche Verhältnisse herbeizuführen“) stand dort bis auf die
  Schreibung „dass“ gleich.
* **FSG § 7 Abs 3 Z 4:** bestimmte Tatsache, wenn jemand „die jeweils zulässige
  Höchstgeschwindigkeit im Ortsgebiet um mehr als 40 km/h oder außerhalb des Ortsgebiets um mehr als
  50 km/h überschritten hat und diese Überschreitung mit einem technischen Hilfsmittel festgestellt
  wurde“.
* **FSG § 26 Abs 2a:** „Im Falle der erstmaligen Begehung einer in § 7 Abs. 3 Z 3 genannten
  Übertretung hat die Entziehungsdauer mindestens sechs Monate zu betragen, sofern nicht gemäß Abs. 2
  eine längere Entziehungsdauer auszusprechen ist. Eine nach Ablauf von vier Jahren seit der letzten
  Übertretung begangene derartige Übertretung gilt als erstmalig begangen.“
* **FSG § 26 Abs 3** (Auszug): erstmalige Übertretung nach § 7 Abs 3 Z 4, sofern nicht zugleich
  Z 3 oder eine Übertretung nach § 26 Abs 1 oder 2 vorliegt: „1. ein Monat, 2. wenn die jeweils
  zulässige Höchstgeschwindigkeit im Ortsgebiet um mehr als 60 km/h oder außerhalb des Ortsgebiets
  um mehr als 70 km/h überschritten worden ist, mindestens drei Monate“; „Bei wiederholter Begehung
  einer derartigen Übertretung innerhalb von vier Jahren hat die Entziehungsdauer, sofern in keinem
  Fall eine Qualifizierung im Sinne der Z 2 gegeben ist mindestens drei Monate, sonst mindestens
  sechs Monate zu betragen.“
* **FSG § 26 Abs 4 Satz 1:** „Eine Entziehung gemäß Abs. 3 darf erst ausgesprochen werden, wenn das
  Strafverfahren in erster Instanz durch Strafbescheid abgeschlossen ist.“
* **FSG § 4 Abs 6 Z 2:** schwerer Verstoß in der Probezeit sind „mit technischen Hilfsmitteln
  festgestellte Überschreitungen einer ziffernmäßig festgesetzten erlaubten Höchstgeschwindigkeit im
  Ausmaß von a) mehr als 20 km/h im Ortsgebiet oder b) mehr als 40 km/h auf Freilandstraßen“; nach
  § 4 Abs 3 ist dann eine Nachschulung anzuordnen und die Probezeit „verlängert sich […] um ein
  weiteres Jahr“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2025/11/0097** (8. Juli 2026, `ECLI:AT:VWGH:2026:RA2025110097.L03`, Stammrechtssatz
  VwGH Ro 2025/11/0004 vom 7. April 2026): Dass zwischen der Geschwindigkeitsüberschreitung nach
  § 7 Abs 3 Z 4 FSG und der Entziehung nach § 26 Abs 3 FSG „eine gewisse Zeitspanne liegt, ist bei
  diesem Entziehungstatbestand geradezu systemimmanent“, weil nach § 26 Abs 4 erst der
  erstinstanzliche Strafbescheid abzuwarten ist. Im Modell: Der Zeitpunkt der Entziehung ändert die
  Dauer nicht (das Modell kennt keine Zeitpunkte); die Quelle steht hier, weil sie den Wortlaut des
  Abs 4 bestätigt.
* Fixe Dauer, Mindestdauer und Prognose (VwGH Ra 2025/11/0054): siehe `FSG/Entziehung.lean`.
* **VwGH 2005/11/0023** (23. Jänner 2007, `ECLI:AT:VWGH:2007:2005110023.X01`): „Die Überschreitung der
  zulässigen Höchstgeschwindigkeit erfüllt daher - für sich allein - noch nicht den Tatbestand des § 7
  Abs. 3 Z. 3 FSG 1997 (vgl. allerdings § 7 Abs. 3 Z. 4 FSG).“ Entscheidend ist, dass sie „mit
  besonderer Rücksichtslosigkeit erfolgte oder unter Umständen, die das Verhalten des Lenkers so wie in
  den § 7 Abs. 3 Z. 3 legcit demonstrativ aufgezählten Fällen als an sich geeignet erscheinen lassen,
  besonders gefährliche Verhältnisse herbeizuführen“; die Verlängerung des Bremsweges stellt „als
  physikalisch zwingende Folge noch keinen (zusätzlichen) Umstand“ dar. Im Fall war die Überschreitung um
  53 km/h „durch das Nachfahren eines Sicherheitswachebeamten und durch Messung mit einem geeichten
  Tachometer, somit unter Verwendung technischer Hilfsmittel festgestellt“ (Quelle für das Feld
  `technischGemessen`). Im Modell: `geschwindigkeit_allein_entscheidet_nicht`,
  `anwendung_vwgh_2005_11_0023`.
* **VwGH 2002/11/0135** (23. März 2004, `ECLI:AT:VWGH:2004:2002110135.X01`; welche Fassung am Tag des angefochtenen Bescheids
  galt, ist nicht abgefragt, die am Tag der Entscheidung geltende ist `NOR40030439`):
  Für Z 3 ist es „im Gegensatz zu der in § 7 Abs. 3 Z 4 FSG 1997 geregelten - auch nicht wesentlich, ob
  die Überschreitung der Geschwindigkeit mit einem technischen Hilfsmittel gemessen wurde“; ein solches
  Verhalten „wird verwirklicht, wenn im Ortsgebiet auf einer Straße mit einer Mehrzahl von
  Hauseinfahrten und mehreren abgestellten Fahrzeugen eine gravierend hohe Geschwindigkeit (hier: rund
  die doppelte der im Ortsgebiet zulässigen) eingehalten wird“. Im Modell als **Anwendung** auf das
  heutige Recht: `anwendung_vwgh_2002_11_0135`.
* **VwGH Ra 2018/11/0187** (14. November 2018, `ECLI:AT:VWGH:2018:RA2018110187.L04`): „Dass diese
  Judikatur nicht auf die Rechtslage nach der FSG-Novelle BGBl. I Nr. 117/2010 zu übertragen wäre, ist […]
  nicht zu erkennen“; zu dieser Judikatur: „Geschwindigkeitsexzesse hat der VwGH
  bereits dann als gegeben angesehen, wenn im Ortsgebiet die erlaubte Höchstgeschwindigkeit von 50 km/h
  um 50 km/h überschritten wurde […] oder außerhalb des Ortsgebiets die erlaubte Höchstgeschwindigkeit
  von 100 km/h um 67 km/h überschritten wurde“.
* **VwGH Ra 2024/11/0062** (24. Juni 2024, `ECLI:AT:VWGH:2024:RA2024110062.L01`), zur heutigen Fassung mit
  „jedenfalls“: Die „in § 7 Abs. 3 Z 3 lit. a FSG bloß demonstrativ genannten Überschreitungen der
  jeweils zulässigen Höchstgeschwindigkeit, die jedenfalls geeignet sind, besonders gefährliche
  Verhältnisse herbeizuführen“, lassen „nicht den Schluss“ zu, bei einer Fahrgeschwindigkeit „von ca. 30
  bis 40 km/h könne ein "Wheelie" keinesfalls diese Eignung aufweisen“. Der Fall betrifft kein
  Geschwindigkeitsdelikt. Dass unter der „jedenfalls“-Schwelle auch eine bloße Überschreitung samt
  Umständen unter Z 3 fallen kann, ist daher **Lesart**, gestützt auf das „insbesondere“ im Wortlaut, auf
  diesen Rechtssatz, auf VwGH Ra 2025/11/0136 (unten) und auf die ältere Rechtsprechung oben (Anwendung auf
  die heutige Fassung). Im Modell:
  Unter der „jedenfalls“-Schwelle ist Z 3 eine Wertung (`entziehungMitWertung`), über ihr ist sie
  gleichgültig (`wertung_gleichgueltig_ueber_jedenfalls`).
* **VwGH Ra 2025/11/0136** (28. Juli 2026, `ECLI:AT:VWGH:2026:RA2025110136.L01`): „Es ist darauf hinzuweisen,
  dass die Aufzählung der Verhaltensweisen, die geeignet sind, besonders gefährliche Verhältnisse
  herbeizuführen und damit eine bestimmte Tatsache iSd § 7 Abs. 1 FSG begründen, in § 7 Abs. 3 Z 3 FSG
  lediglich eine demonstrative ist“. Die unmittelbarste Stütze der Lesart oben; dass gerade eine bloße
  Überschreitung samt Umständen unter der „jedenfalls“-Schwelle darunterfällt, sagt auch dieser Rechtssatz
  nicht ausdrücklich.
* **VwGH Ra 2020/11/0229** (4. März 2021, `ECLI:AT:VWGH:2021:RA2020110229.L01`): Ein „Wheelie“-Überholmanöver
  „in Verbindung mit dem Überfahren der Sperrlinie (nach den Feststellungen noch dazu im Bereich eines
  Schutzweges) und der erheblichen Geschwindigkeitsüberschreitung“ als Verhalten nach Z 3 zu werten,
  „bewegt sich … innerhalb der Leitlinien der hg. Judikatur“. Ein Beispiel für Umstände neben der
  Geschwindigkeit, die das Modell nur gesammelt als Wertung kennt.
* Abgefragt am 11. Dezember 2026: `ris.py judikatur "FSG §7" --gericht Vwgh` mit den Suchworten
  „Messtoleranz“ (kein Treffer, Messtoleranzen bleiben nicht modelliert), „Geschwindigkeitsüberschreitung
  besonders gefährliche Verhältnisse“ (2 Treffer) und „Höchstgeschwindigkeit demonstrativ“ (3 Treffer).

## Befunde

* **Autobahn gegen Ortsgebiet bei 41 km/h zu schnell (`autobahn_und_ortsgebiet_41_zu_schnell`):**
  Bei technischer Messung, erster Übertretung, ohne Alkohol und ohne Umstände nach § 7 Abs 3 Z 3 FSG (die Felder von
  `Umstaende` und Annahme 4): Im Ortsgebiet (91 statt 50 km/h) ist das § 99 Abs 2e StVO und die Lenkberechtigung ist für einen
  Monat zu entziehen; auf der Autobahn (171 statt 130 km/h) ist es § 99 Abs 2d StVO ohne Entziehung.
* **Probeführerschein (`probefuehrerschein_21_im_ortsgebiet`):** 21 km/h zu schnell im Ortsgebiet
  ist nur eine Übertretung nach § 99 Abs 3 lit a StVO, aber in der Probezeit ein schwerer Verstoß:
  Nachschulung und ein weiteres Jahr Probezeit.
* **Stufen monoton (`mehr_ueberschreitung_nie_mildere_stufe`):** Wer schneller fährt, fällt bei
  gleicher Straßenart nie in eine mildere Strafstufe.
* **Unter den Schwellen keine Entziehung (`unter_schwelle_keine_entziehung`):** Bis einschließlich
  40 km/h im Ortsgebiet und 50 km/h außerhalb gibt es aus der Geschwindigkeit allein keine bestimmte
  Tatsache und damit keine Entziehung nach § 26 FSG, wenn keine Umstände nach § 7 Abs 3 Z 3 dazukommen
  (Annahme 4; mit solchen Umständen siehe `entziehungMitWertung`).
* **Ab 81 bzw. 91 km/h zu schnell (`raser_81_im_ortsgebiet`):** besonders gefährliche Verhältnisse
  (§ 7 Abs 3 Z 3 lit a), mindestens sechs Monate (§ 26 Abs 2a), auch ohne technisches Hilfsmittel.
* **Alle Grenzen beidseitig (`strafstufe_grenzen_ortsgebiet`, `strafstufe_grenzen_ausserhalb`,
  `entziehung_grenzen_ortsgebiet`, `entziehung_grenzen_ausserhalb`, `probezeit_grenzen`):** 30/31, 40/41
  bzw. 50/51, 60/61 bzw. 70/71, 80/81 bzw. 90/91 km/h und für die Probezeit 20/21 bzw. 40/41 km/h; für jede
  Überschreitung beschreiben `strafstufe_abs2f_gdw`, `mindestens_abs2e_gdw`, `mindestens_abs2d_gdw` und
  `keine_strafstufe_gdw` die Stufen vollständig.
* **Aus der Geschwindigkeit allein Entziehung nur mit § 99 Abs 2e oder 2f StVO (`entziehung_nur_mit_abs2e`,
  `gemessen_entziehung_gdw`):** Jede Entziehung, die `entziehung` aus der Geschwindigkeit ableitet, trifft
  mit der Strafstufe des § 99 Abs 2e oder 2f StVO zusammen, nie mit Abs 2d oder 3 lit a. Das gilt unter
  Annahme 4 (keine Umstände nach § 7 Abs 3 Z 3 FSG unterhalb der „jedenfalls“-Schwelle); mit solchen
  Umständen, etwa einer erheblichen Überschreitung vor einer Schule, kann es auch bei Abs 2d mindestens sechs
  Monate geben (`entziehungMitWertung`). Ist technisch gemessen, gilt auch die Umkehrung. Bei der ersten
  Übertretung ohne Alkohol, technisch gemessen und unter Annahme 4, bedeutet Abs 2e genau einen Monat, Abs 2f
  bis zur „jedenfalls“-Schwelle mindestens drei Monate, darüber mindestens sechs (`erstmalig_dauer_gdw`,
  `z3_immer_abs2f`).
* **Mehr Tempo, nie kürzer (`schneller_nie_kuerzer`):** Unter Annahme 4, ohne Alkoholdelikt und ohne
  frühere Übertretung nach § 7 Abs 3 Z 3 macht eine größere Überschreitung die ausgesprochene Entziehung bei gleicher Prognose
  nie kürzer (die Prognose über die Mindestdauer hinaus wie in `FSG.Entziehung.ausgesprocheneDauer`, dort für
  § 26 Abs 2a und Abs 3 außer Satz 2 als Analogie gekennzeichnet; Beispiel mit Prognose acht Monate:
  `prognose_beispiel`); ebenso eine Vorgeschichte nach Z 4 (`vorgeschichte_nie_kuerzer`) und die technische Messung
  (`messung_nie_kuerzer`). Mit früherer Übertretung nach Z 3 lässt sich der Vergleich im Modell nicht
  ziehen, weil § 26 die Wiederholung nicht regelt (`wiederholung_z3_grenze_des_modells`).
* **Unter 81 bzw. 91 km/h entscheiden die Umstände (`geschwindigkeit_allein_entscheidet_nicht`):** Die
  „jedenfalls“-Schwelle der Z 3 lit a ist keine Untergrenze (Lesart nach dem „insbesondere“ im Wortlaut,
  VwGH 2005/11/0023, Ra 2018/11/0187 und Ra 2024/11/0062, siehe Rechtsprechung). Bei erstmaliger
  Übertretung ohne Alkohol bleibt für jede Überschreitung von mindestens 1 km/h bis dorthin offen, ob es
  keine Entziehung, einen Monat oder mindestens drei Monate (ohne Umstände nach Z 3) oder mindestens sechs
  Monate (mit ihnen) gibt; die Geschwindigkeit allein entscheidet es nicht. 50 km/h zu schnell im Ortsgebiet
  bei Hauseinfahrten und parkenden Autos ergab beim VwGH Z 3 (`anwendung_vwgh_2002_11_0135`).
* **Offen-Ausgang nach der Schnittstelle (`entziehungMitWertung_monoton_exakt`,
  `entziehungMitWertung_offen_gdw`):** Wer die Wertung nach Z 3 entscheidet, macht aus „offen“ eines der beiden
  mitgeführten Ergebnisse und ändert nie ein feststehendes; offen ist das Ergebnis genau dann, wenn `ja` und
  `nein` verschieden ausgehen.

**Annahmen:** (1) Zwischen § 99 Abs 2d, 2e und 2f StVO verdrängt im Modell die höhere Stufe die
niedrigere. (2) Autobahnen zählen zu den Freilandstraßen, also gilt § 4 Abs 6 Z 2 lit b FSG auch dort
(Lesart, gestützt auf § 2 Abs 1 Z 16 StVO, „Freilandstraße: eine Straße außerhalb von Ortsgebieten“, und
auf § 20 Abs 2 StVO, „auf den übrigen Freilandstraßen“; die StVO-Begriffe auf das FSG zu übertragen, ist
selbst Lesart). Eine Autobahn innerhalb eines Ortsgebiets kennt das Modell nicht. (3) **Lesart:** Die zulässige
Höchstgeschwindigkeit ist eine ziffernmäßig festgesetzte (allgemeine Grenze des § 20 Abs 2 oder
verordnete Grenze); zu „ziffernmäßig festgesetzten“ in § 4 Abs 6 Z 2 FSG fand sich beim VwGH keine Entscheidung
(Volltextsuche am 12. Dezember 2026: 0 Treffer). (4) `entziehung` zieht § 7 Abs 3 Z 3 FSG nur über die „jedenfalls“-Schwelle der lit a
heran, nimmt also an, dass keine weiteren Umstände (Ort, Aufmerksamkeit, Rücksichtslosigkeit) eine
Übertretung nach Z 3 ergeben. Wer diese Wertung offen lassen oder bejahen will, verwendet
`entziehungMitWertung`; mit der Wertung `nein` rechnet sie wie `entziehung` (`wertung_nein_ist_entziehung`).
(5) `ausgesprocheneMonate` zählt „keine Entziehung“ als null Monate, um Ergebnisse vergleichen zu können.

## Nicht modelliert

* Die **angepasste Geschwindigkeit** nach § 20 Abs 1 StVO (Wertung, nicht berechenbar), Verordnungen
  nach § 20 Abs 2a, 3 und § 43 StVO (die verordnete Grenze ist ein Parameter), Fahrzeugarten mit
  eigenen Grenzen (z. B. Lkw, Anhänger, KFG und Verordnungen).
* § 99 Abs 2 lit c StVO (besonders gefährliche Verhältnisse, besondere Rücksichtslosigkeit; siehe
  `StVO/Strafen.lean`), die übrigen Fälle des § 7 Abs 3 Z 3 FSG (Schulen, Schutzwege, Straßenrennen) im
  Einzelnen (sie gehen nur gesammelt als Wertung in `entziehungMitWertung` ein), Messtoleranzen,
  Organmandate und Anonymverfügungen, Strafbemessung, Beschlagnahme und Verfall von Fahrzeugen.
* Wiederholte Übertretungen nach § 7 Abs 3 Z 3 FSG binnen vier Jahren (nicht in § 26 geregelt) und
  das Zusammentreffen mit Alkoholdelikten (dann § 26 Abs 1 oder 2, siehe `StVO/Alkohol.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVO.Geschwindigkeit

open FSG.Entziehung

/-- Straßenart nach § 20 Abs 2 StVO. -/
inductive Strassenart where
  | ortsgebiet
  | autobahn
  /-- Die übrigen Freilandstraßen. -/
  | freilandstrasse
  deriving DecidableEq, Repr

/-- Liegt die Straße im Ortsgebiet? -/
def Strassenart.imOrtsgebiet : Strassenart → Bool
  | .ortsgebiet => true
  | _ => false

/-- Allgemeine Höchstgeschwindigkeit in km/h nach § 20 Abs 2 StVO. -/
def allgemeineHoechstgeschwindigkeit : Strassenart → Nat
  | .ortsgebiet => 50
  | .autobahn => 130
  | .freilandstrasse => 100

/-- Zulässige Höchstgeschwindigkeit: eine nach § 43 StVO verordnete Grenze (Parameter) geht der
    allgemeinen Grenze vor. -/
def zulaessig (s : Strassenart) (verordnet : Option Nat := none) : Nat :=
  verordnet.getD (allgemeineHoechstgeschwindigkeit s)

/-- Strafstufe nach § 99 StVO. -/
inductive Strafstufe where
  | keineUeberschreitung
  /-- § 99 Abs 3 lit a: bis 726 Euro. -/
  | abs3litA
  /-- § 99 Abs 2d: mehr als 30 km/h. -/
  | abs2d
  /-- § 99 Abs 2e: mehr als 40 (Ortsgebiet) bzw. 50 km/h (außerhalb). -/
  | abs2e
  /-- § 99 Abs 2f: mehr als 60 (Ortsgebiet) bzw. 70 km/h (außerhalb). -/
  | abs2f
  deriving DecidableEq, Repr

/-- Rang einer Strafstufe, zum Vergleichen. -/
def Strafstufe.rang : Strafstufe → Nat
  | .keineUeberschreitung => 0
  | .abs3litA => 1
  | .abs2d => 2
  | .abs2e => 3
  | .abs2f => 4

/-- Schwelle für § 99 Abs 2e StVO und § 7 Abs 3 Z 4 FSG. -/
def schwelle2e (s : Strassenart) : Nat := if s.imOrtsgebiet then 40 else 50

/-- Schwelle für § 99 Abs 2f StVO und § 26 Abs 3 Z 2 FSG. -/
def schwelle2f (s : Strassenart) : Nat := if s.imOrtsgebiet then 60 else 70

/-- Schwelle für § 7 Abs 3 Z 3 lit a FSG (besonders gefährliche Verhältnisse). -/
def schwelleZ3 (s : Strassenart) : Nat := if s.imOrtsgebiet then 80 else 90

/-- Strafstufe nach der Überschreitung in km/h (§ 99 Abs 2d, 2e, 2f, 3 lit a StVO). -/
def strafstufe (s : Strassenart) (ueberschreitung : Nat) : Strafstufe :=
  if schwelle2f s < ueberschreitung then .abs2f
  else if schwelle2e s < ueberschreitung then .abs2e
  else if 30 < ueberschreitung then .abs2d
  else if 0 < ueberschreitung then .abs3litA
  else .keineUeberschreitung

/-- Strafrahmen in Euro: (Untergrenze, Obergrenze); § 99 Abs 3 nennt keine Untergrenze (0). -/
def strafrahmen : Strafstufe → Nat × Nat
  | .keineUeberschreitung => (0, 0)
  | .abs3litA => (0, 726)
  | .abs2d => (200, 5000)
  | .abs2e => (400, 6000)
  | .abs2f => (500, 7500)

/-- Befund: Wer bei gleicher Straßenart schneller fährt, fällt nie in eine mildere Strafstufe. -/
theorem mehr_ueberschreitung_nie_mildere_stufe (s : Strassenart) (u₁ u₂ : Nat) (h : u₁ ≤ u₂) :
    (strafstufe s u₁).rang ≤ (strafstufe s u₂).rang := by
  cases s <;>
  simp only [strafstufe, schwelle2e, schwelle2f, Strassenart.imOrtsgebiet] <;>
  simp only [↓reduceIte, Bool.false_eq_true] <;>
  repeat' split
  all_goals simp only [Strafstufe.rang] <;> omega

/-! ## Entziehung (FSG §§ 7, 26) und Probeführerschein (FSG § 4) -/

/-- Umstände der Messung und Vorgeschichte. -/
structure Umstaende where
  /-- § 7 Abs 3 Z 4, § 4 Abs 6 Z 2 FSG: mit einem technischen Hilfsmittel festgestellt. -/
  technischGemessen : Bool
  /-- § 26 Abs 3 Satz 2: frühere Übertretung nach § 7 Abs 3 Z 4 innerhalb von vier Jahren;
      `none`, wenn es keine gab, `some true`, wenn sie qualifiziert (Z 2) war, sonst `some false`. -/
  fruehereZ4BinnenVierJahren : Option Bool
  /-- § 26 Abs 2a Satz 2: frühere Übertretung nach § 7 Abs 3 Z 3 innerhalb von vier Jahren. -/
  fruehereZ3BinnenVierJahren : Bool
  /-- § 26 Abs 3: zugleich eine Übertretung nach § 26 Abs 1 oder 2 (Alkohol). -/
  zugleichAlkoholdelikt : Bool
  deriving DecidableEq, Repr

/-- Umstände der Beispiele (Annahme des Beispiels): technisch gemessen, keine frühere Übertretung nach § 7 Abs 3 Z 3 oder Z 4
    binnen vier Jahren, kein zugleich begangenes Alkoholdelikt. -/
def gemessenErstmals : Umstaende := ⟨true, none, false, false⟩

/-- Ergebnis für die Lenkberechtigung. -/
inductive Entziehung where
  /-- Keine bestimmte Tatsache nach § 7 Abs 3 Z 3 lit a oder Z 4 FSG aus der Geschwindigkeit. -/
  | keineBestimmteTatsache
  /-- Entziehung mit der gesetzlichen Dauer nach § 26 FSG. -/
  | dauer (d : EntziehungsDauer)
  /-- Zugleich ein Alkoholdelikt: Dauer nach § 26 Abs 1 oder 2 (siehe `StVO/Alkohol.lean`). -/
  | nachAlkoholregel
  deriving DecidableEq, Repr

/-- Entziehung wegen Geschwindigkeitsüberschreitung nach § 7 Abs 3 Z 3 lit a und Z 4, § 26 Abs 2a
    und 3 FSG. -/
def entziehung (s : Strassenart) (ueberschreitung : Nat) (u : Umstaende) : Entziehung :=
  let z3 := schwelleZ3 s < ueberschreitung
  let z4 := schwelle2e s < ueberschreitung && u.technischGemessen
  let qualifiziert := schwelle2f s < ueberschreitung
  if !z3 && !z4 then .keineBestimmteTatsache
  else if u.zugleichAlkoholdelikt then .nachAlkoholregel
  else if z3 then
    -- § 26 Abs 2a: erstmalig mindestens sechs Monate; Wiederholung binnen vier Jahren nicht in § 26
    if u.fruehereZ3BinnenVierJahren then .dauer .nichtIn26Geregelt else .dauer (.mindestens 6)
  else
    match u.fruehereZ4BinnenVierJahren with
    | none => if qualifiziert then .dauer (.mindestens 3) else .dauer (.fix 1)
    | some frueherQualifiziert =>
      if qualifiziert || frueherQualifiziert then .dauer (.mindestens 6) else .dauer (.mindestens 3)

/-- Schwerer Verstoß in der Probezeit nach § 4 Abs 6 Z 2 FSG (Folge nach § 4 Abs 3: Nachschulung,
    Probezeit plus ein Jahr). Autobahnen zählen als Freilandstraßen (Annahme 2). -/
def schwererVerstossProbezeit (s : Strassenart) (ueberschreitung : Nat) (u : Umstaende) : Bool :=
  u.technischGemessen && (if s.imOrtsgebiet then 20 < ueberschreitung else 40 < ueberschreitung)

/-- Befund: 41 km/h zu schnell, technisch gemessen, erstmalig. Im Ortsgebiet § 99 Abs 2e StVO und
    ein Monat Entziehung; auf der Autobahn § 99 Abs 2d StVO ohne Entziehung. -/
theorem autobahn_und_ortsgebiet_41_zu_schnell :
    zulaessig .ortsgebiet + 41 = 91 ∧ strafstufe .ortsgebiet 41 = .abs2e ∧
    entziehung .ortsgebiet 41 gemessenErstmals = .dauer (.fix 1) ∧
    zulaessig .autobahn + 41 = 171 ∧ strafstufe .autobahn 41 = .abs2d ∧
    entziehung .autobahn 41 gemessenErstmals = .keineBestimmteTatsache := by
  decide

/-- Befund: 21 km/h zu schnell im Ortsgebiet (71 statt 50) ist nur § 99 Abs 3 lit a StVO, in der
    Probezeit aber ein schwerer Verstoß (Nachschulung, ein Jahr mehr Probezeit). Auf der Autobahn
    wären 21 km/h keiner. -/
theorem probefuehrerschein_21_im_ortsgebiet :
    strafstufe .ortsgebiet 21 = .abs3litA ∧ strafrahmen .abs3litA = (0, 726) ∧
    schwererVerstossProbezeit .ortsgebiet 21 gemessenErstmals = true ∧
    entziehung .ortsgebiet 21 gemessenErstmals = .keineBestimmteTatsache ∧
    schwererVerstossProbezeit .autobahn 21 gemessenErstmals = false ∧
    schwererVerstossProbezeit .autobahn 41 gemessenErstmals = true := by
  decide

/-- Befund: Bis einschließlich 40 km/h im Ortsgebiet bzw. 50 km/h außerhalb gibt es aus der
    Geschwindigkeit allein keine Entziehung, gleich wie gemessen wurde und wie die Vorgeschichte ist. Das gilt
    für `entziehung`, also unter Annahme 4; mit Umständen nach § 7 Abs 3 Z 3 FSG siehe `entziehungMitWertung`. -/
theorem unter_schwelle_keine_entziehung (s : Strassenart) (ueberschreitung : Nat) (u : Umstaende)
    (h : ueberschreitung ≤ schwelle2e s) :
    entziehung s ueberschreitung u = .keineBestimmteTatsache := by
  have h3 : ¬ (schwelleZ3 s < ueberschreitung) := by
    cases s <;> simp [schwelleZ3, schwelle2e, Strassenart.imOrtsgebiet] at h ⊢ <;> omega
  have h4 : ¬ (schwelle2e s < ueberschreitung) := by omega
  simp [entziehung, h3, h4]

/-- Befund: 81 km/h zu schnell im Ortsgebiet (131 statt 50): § 99 Abs 2f StVO und besonders
    gefährliche Verhältnisse, mindestens sechs Monate Entziehung, auch ohne technisches Hilfsmittel.
    Bei 61 km/h zu schnell sind es mindestens drei Monate (§ 26 Abs 3 Z 2). -/
theorem raser_81_im_ortsgebiet :
    strafstufe .ortsgebiet 81 = .abs2f ∧ strafrahmen .abs2f = (500, 7500) ∧
    entziehung .ortsgebiet 81 gemessenErstmals = .dauer (.mindestens 6) ∧
    entziehung .ortsgebiet 81 { gemessenErstmals with technischGemessen := false } = .dauer (.mindestens 6) ∧
    entziehung .ortsgebiet 61 gemessenErstmals = .dauer (.mindestens 3) ∧
    entziehung .ortsgebiet 45 { gemessenErstmals with fruehereZ4BinnenVierJahren := some false } = .dauer (.mindestens 3) ∧
    entziehung .ortsgebiet 45 { gemessenErstmals with fruehereZ4BinnenVierJahren := some true } = .dauer (.mindestens 6) := by
  decide

/-! ## Grenzen beidseitig

Zu jeder Schwelle der letzte Wert, der noch passt, und der erste, der nicht mehr passt (kleinste Einheit des
Modells: 1 km/h). Autobahn und übrige Freilandstraße haben dieselben Schwellen (`schwelle2e`, `schwelle2f`,
`schwelleZ3` unterscheiden nur „im Ortsgebiet“ und „außerhalb“). -/

/-- § 99 Abs 3 lit a, 2d, 2e, 2f StVO im Ortsgebiet: 0 und 1 km/h, 30 und 31, 40 und 41, 60 und 61. -/
theorem strafstufe_grenzen_ortsgebiet :
    strafstufe .ortsgebiet 0 = .keineUeberschreitung ∧ strafstufe .ortsgebiet 1 = .abs3litA ∧
    strafstufe .ortsgebiet 30 = .abs3litA ∧ strafstufe .ortsgebiet 31 = .abs2d ∧
    strafstufe .ortsgebiet 40 = .abs2d ∧ strafstufe .ortsgebiet 41 = .abs2e ∧
    strafstufe .ortsgebiet 60 = .abs2e ∧ strafstufe .ortsgebiet 61 = .abs2f := by
  decide

/-- § 99 Abs 3 lit a, 2d, 2e, 2f StVO außerhalb des Ortsgebiets (Autobahn und übrige Freilandstraße):
    0 und 1 km/h, 30 und 31, 50 und 51, 70 und 71. -/
theorem strafstufe_grenzen_ausserhalb (s : Strassenart) (h : s.imOrtsgebiet = false) :
    strafstufe s 0 = .keineUeberschreitung ∧ strafstufe s 1 = .abs3litA ∧
    strafstufe s 30 = .abs3litA ∧ strafstufe s 31 = .abs2d ∧
    strafstufe s 50 = .abs2d ∧ strafstufe s 51 = .abs2e ∧
    strafstufe s 70 = .abs2e ∧ strafstufe s 71 = .abs2f := by
  cases s <;> simp [Strassenart.imOrtsgebiet] at h <;> decide

/-- § 7 Abs 3 Z 4, § 26 Abs 3 Z 1 und 2, § 7 Abs 3 Z 3 lit a mit § 26 Abs 2a FSG im Ortsgebiet, erstmalig und
    technisch gemessen: 40 und 41 km/h (keine Entziehung, ein Monat), 60 und 61 (ein Monat, mindestens drei),
    80 und 81 (mindestens drei, mindestens sechs). Ohne technisches Hilfsmittel nach `entziehung` (Annahme 4:
    keine Umstände nach § 7 Abs 3 Z 3) erst ab 81 km/h; mit solchen Umständen auch darunter, siehe
    `anwendung_vwgh_2002_11_0135`. -/
theorem entziehung_grenzen_ortsgebiet :
    entziehung .ortsgebiet 40 gemessenErstmals = .keineBestimmteTatsache ∧
    entziehung .ortsgebiet 41 gemessenErstmals = .dauer (.fix 1) ∧
    entziehung .ortsgebiet 60 gemessenErstmals = .dauer (.fix 1) ∧
    entziehung .ortsgebiet 61 gemessenErstmals = .dauer (.mindestens 3) ∧
    entziehung .ortsgebiet 80 gemessenErstmals = .dauer (.mindestens 3) ∧
    entziehung .ortsgebiet 81 gemessenErstmals = .dauer (.mindestens 6) ∧
    entziehung .ortsgebiet 80 { gemessenErstmals with technischGemessen := false } = .keineBestimmteTatsache ∧
    entziehung .ortsgebiet 81 { gemessenErstmals with technischGemessen := false } = .dauer (.mindestens 6) := by
  decide

/-- Dieselben Grenzen außerhalb des Ortsgebiets (Autobahn und übrige Freilandstraße): 50 und 51, 70 und 71,
    90 und 91 km/h; ohne technisches Hilfsmittel nach `entziehung` (Annahme 4) erst ab 91 km/h. -/
theorem entziehung_grenzen_ausserhalb (s : Strassenart) (h : s.imOrtsgebiet = false) :
    entziehung s 50 gemessenErstmals = .keineBestimmteTatsache ∧
    entziehung s 51 gemessenErstmals = .dauer (.fix 1) ∧
    entziehung s 70 gemessenErstmals = .dauer (.fix 1) ∧
    entziehung s 71 gemessenErstmals = .dauer (.mindestens 3) ∧
    entziehung s 90 gemessenErstmals = .dauer (.mindestens 3) ∧
    entziehung s 91 gemessenErstmals = .dauer (.mindestens 6) ∧
    entziehung s 90 { gemessenErstmals with technischGemessen := false } = .keineBestimmteTatsache ∧
    entziehung s 91 { gemessenErstmals with technischGemessen := false } = .dauer (.mindestens 6) := by
  cases s <;> simp [Strassenart.imOrtsgebiet] at h <;> decide

/-- § 4 Abs 6 Z 2 FSG: schwerer Verstoß in der Probezeit ab 21 km/h im Ortsgebiet und ab 41 km/h auf
    Freilandstraßen (Autobahn nach Annahme 2 eingeschlossen); 20 und 40 km/h sind es noch nicht. Ohne
    technisches Hilfsmittel nie. -/
theorem probezeit_grenzen :
    schwererVerstossProbezeit .ortsgebiet 20 gemessenErstmals = false ∧
    schwererVerstossProbezeit .ortsgebiet 21 gemessenErstmals = true ∧
    schwererVerstossProbezeit .freilandstrasse 40 gemessenErstmals = false ∧
    schwererVerstossProbezeit .freilandstrasse 41 gemessenErstmals = true ∧
    schwererVerstossProbezeit .autobahn 40 gemessenErstmals = false ∧
    schwererVerstossProbezeit .autobahn 41 gemessenErstmals = true ∧
    schwererVerstossProbezeit .ortsgebiet 100 { gemessenErstmals with technischGemessen := false } = false := by
  decide

/-! ## Die Strafstufen für jede Überschreitung -/

/-- **Satz:** § 99 Abs 2f StVO genau dann, wenn die Überschreitung über 60 km/h (Ortsgebiet) bzw. 70 km/h
    (außerhalb) liegt, für jede Überschreitung. -/
theorem strafstufe_abs2f_gdw (s : Strassenart) (u : Nat) :
    strafstufe s u = .abs2f ↔ schwelle2f s < u := by
  cases s <;> simp only [strafstufe, schwelle2e, schwelle2f, Strassenart.imOrtsgebiet] <;>
    simp only [↓reduceIte, Bool.false_eq_true] <;> (repeat' split) <;> simp <;> omega

/-- **Satz:** Mindestens § 99 Abs 2e StVO (Rang 3: Abs 2e oder 2f) genau dann, wenn die Überschreitung über
    40 km/h (Ortsgebiet) bzw. 50 km/h (außerhalb) liegt. -/
theorem mindestens_abs2e_gdw (s : Strassenart) (u : Nat) :
    3 ≤ (strafstufe s u).rang ↔ schwelle2e s < u := by
  cases s <;> simp only [strafstufe, schwelle2e, schwelle2f, Strassenart.imOrtsgebiet] <;>
    simp only [↓reduceIte, Bool.false_eq_true] <;> (repeat' split) <;> simp [Strafstufe.rang] <;> omega

/-- **Satz:** Mindestens § 99 Abs 2d StVO (Rang 2) genau dann, wenn die Überschreitung über 30 km/h liegt, auf
    jeder Straßenart. -/
theorem mindestens_abs2d_gdw (s : Strassenart) (u : Nat) :
    2 ≤ (strafstufe s u).rang ↔ 30 < u := by
  cases s <;> simp only [strafstufe, schwelle2e, schwelle2f, Strassenart.imOrtsgebiet] <;>
    simp only [↓reduceIte, Bool.false_eq_true] <;> (repeat' split) <;> simp [Strafstufe.rang] <;> omega

/-- **Satz:** Jede Überschreitung ist strafbar: keine Strafstufe genau dann, wenn nicht überschritten wurde. -/
theorem keine_strafstufe_gdw (s : Strassenart) (u : Nat) :
    strafstufe s u = .keineUeberschreitung ↔ u = 0 := by
  cases s <;> simp only [strafstufe, schwelle2e, schwelle2f, Strassenart.imOrtsgebiet] <;>
    simp only [↓reduceIte, Bool.false_eq_true] <;> (repeat' split) <;> simp <;> omega

/-! ## Gleichlauf von § 99 StVO und §§ 7, 26 FSG -/

/-- **Satz (Gleichlauf):** Leitet das Modell aus der Geschwindigkeit eine Entziehung ab (oder verweist es auf die
    Alkoholregel), so liegt immer zugleich eine Übertretung nach § 99 Abs 2e oder 2f StVO vor, für jede
    Überschreitung und alle Felder von `Umstaende`. Das gilt für `entziehung`, also unter Annahme 4 (keine
    Umstände nach § 7 Abs 3 Z 3 FSG unterhalb der „jedenfalls“-Schwelle); mit der Wertung `ja` gibt
    `entziehungMitWertung` auch bei § 99 Abs 2d StVO eine Entziehung. Grund: Die Schwellen des § 7 Abs 3 Z 4 FSG sind die des § 99 Abs 2e StVO,
    die „jedenfalls“-Schwellen der Z 3 lit a (80 und 90 km/h) liegen darüber. -/
theorem entziehung_nur_mit_abs2e (s : Strassenart) (u : Nat) (umst : Umstaende)
    (h : entziehung s u umst ≠ .keineBestimmteTatsache) : 3 ≤ (strafstufe s u).rang := by
  rw [mindestens_abs2e_gdw]
  apply Classical.byContradiction
  intro hn
  exact h (unter_schwelle_keine_entziehung s u umst (by omega))

/-- **Satz (Gleichlauf, technisch gemessen):** Ist die Überschreitung mit einem technischen Hilfsmittel
    festgestellt, folgt aus der Geschwindigkeit nach `entziehung` (Annahme 4) genau dann eine Entziehung (oder
    der Verweis auf die Alkoholregel), wenn die Strafe nach § 99 Abs 2e oder 2f StVO zu bemessen ist. -/
theorem gemessen_entziehung_gdw (s : Strassenart) (u : Nat) (umst : Umstaende)
    (ht : umst.technischGemessen = true) :
    entziehung s u umst ≠ .keineBestimmteTatsache ↔ 3 ≤ (strafstufe s u).rang := by
  rw [mindestens_abs2e_gdw]
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    exact h (unter_schwelle_keine_entziehung s u umst (by omega))
  · intro hu
    simp only [entziehung, ht, hu, decide_true, Bool.and_true, Bool.not_true, Bool.and_false,
      Bool.false_eq_true, ↓reduceIte, ne_eq]
    split <;> (try split) <;> (try split) <;> (try split) <;> simp

/-- **Satz:** Wer die „jedenfalls“-Schwelle des § 7 Abs 3 Z 3 lit a FSG überschreitet, fällt immer unter § 99
    Abs 2f StVO (80 > 60 und 90 > 70). -/
theorem z3_immer_abs2f (s : Strassenart) (u : Nat) (h : schwelleZ3 s < u) : strafstufe s u = .abs2f := by
  rw [strafstufe_abs2f_gdw]
  cases s <;> simp [schwelleZ3, schwelle2f, Strassenart.imOrtsgebiet] at h ⊢ <;> omega

/-- **Satz (erstmalig, technisch gemessen, ohne Alkohol, unter Annahme 4):** Ein Monat Entziehung (§ 26 Abs 3 Z 1 FSG) genau dann,
    wenn die Strafe nach § 99 Abs 2e StVO zu bemessen ist; mindestens drei Monate (§ 26 Abs 3 Z 2) genau dann,
    wenn § 99 Abs 2f StVO gilt und die „jedenfalls“-Schwelle der Z 3 lit a nicht überschritten ist; mindestens
    sechs Monate (§ 26 Abs 2a) genau oberhalb dieser Schwelle. -/
theorem erstmalig_dauer_gdw (s : Strassenart) (u : Nat) :
    (entziehung s u gemessenErstmals = .dauer (.fix 1) ↔ strafstufe s u = .abs2e) ∧
    (entziehung s u gemessenErstmals = .dauer (.mindestens 3) ↔ strafstufe s u = .abs2f ∧ u ≤ schwelleZ3 s) ∧
    (entziehung s u gemessenErstmals = .dauer (.mindestens 6) ↔ schwelleZ3 s < u) := by
  cases s <;>
  simp only [entziehung, gemessenErstmals, strafstufe, schwelle2e, schwelle2f, schwelleZ3, Strassenart.imOrtsgebiet] <;>
  simp only [↓reduceIte, Bool.false_eq_true] <;> (repeat' split) <;> simp_all <;> omega

/-! ## Mehr Tempo, mehr Vorgeschichte, nie kürzer -/

/-- Ausgesprochene Entziehung in Monaten bei der Prognose `p` der Behörde (`FSG.Entziehung.ausgesprocheneDauer`):
    keine Entziehung zählt als null Monate (Lesart, um Ergebnisse vergleichen zu können); `none` bei der
    Alkoholregel und außerhalb des § 26 FSG (das Modell kennt die Dauer dort nicht). -/
def ausgesprocheneMonate (e : Entziehung) (p : Nat) : Option Nat :=
  match e with
  | .keineBestimmteTatsache => some 0
  | .dauer d => ausgesprocheneDauer d p
  | .nachAlkoholregel => none

/-- Hilfssatz: Ohne Alkoholdelikt und ohne frühere Übertretung nach § 7 Abs 3 Z 3 hängt das Ergebnis nur von drei
    Wahrheitswerten ab; die Rangfolge der Ergebnisse in Monaten. -/
private def stufenMonate (p : Nat) (z3 z4 q : Bool) (f : Option Bool) : Nat :=
  if !z3 && !z4 then 0
  else if z3 then max 6 p
  else match f with
    | none => if q then max 3 p else 1
    | some fq => if q || fq then max 6 p else max 3 p

private theorem monate_eq (s : Strassenart) (u : Nat) (umst : Umstaende) (p : Nat)
    (ha : umst.zugleichAlkoholdelikt = false) (hz : umst.fruehereZ3BinnenVierJahren = false) :
    ausgesprocheneMonate (entziehung s u umst) p =
      some (stufenMonate p (decide (schwelleZ3 s < u)) (decide (schwelle2e s < u) && umst.technischGemessen)
        (decide (schwelle2f s < u)) umst.fruehereZ4BinnenVierJahren) := by
  rcases umst with ⟨t, f4, f3, a⟩
  simp only at ha hz
  subst ha hz
  by_cases h1 : schwelleZ3 s < u <;> by_cases h2 : schwelle2e s < u <;> by_cases h3 : schwelle2f s < u <;>
    cases t <;> rcases f4 with _ | ⟨_ | _⟩ <;>
    simp [entziehung, stufenMonate, ausgesprocheneMonate, ausgesprocheneDauer, h1, h2, h3]

/-- **Satz (mehr Tempo, nie kürzer):** Für `entziehung`, also unter Annahme 4 (keine Umstände nach § 7 Abs 3 Z 3
    unterhalb der „jedenfalls“-Schwelle): Ohne Alkoholdelikt und ohne frühere Übertretung nach § 7 Abs 3 Z 3 FSG
    binnen vier Jahren führt eine größere Überschreitung bei gleicher Straßenart, gleichen Umständen und gleicher
    Prognose der Behörde nie zu einer kürzeren ausgesprochenen Entziehung, für jede Überschreitung und jede
    Prognose. Beide Ergebnisse sind bestimmt (`some`). Die Voraussetzungen sind nötig: siehe
    `wiederholung_z3_grenze_des_modells`. -/
theorem schneller_nie_kuerzer (s : Strassenart) (u₁ u₂ : Nat) (umst : Umstaende) (p : Nat)
    (ha : umst.zugleichAlkoholdelikt = false) (hz : umst.fruehereZ3BinnenVierJahren = false)
    (h : u₁ ≤ u₂) :
    ∃ m₁ m₂, ausgesprocheneMonate (entziehung s u₁ umst) p = some m₁ ∧
      ausgesprocheneMonate (entziehung s u₂ umst) p = some m₂ ∧ m₁ ≤ m₂ := by
  refine ⟨_, _, monate_eq s u₁ umst p ha hz, monate_eq s u₂ umst p ha hz, ?_⟩
  have h3 : schwelle2e s < schwelle2f s ∧ schwelle2f s < schwelleZ3 s := by
    cases s <;> simp [schwelle2e, schwelle2f, schwelleZ3, Strassenart.imOrtsgebiet]
  cases umst.technischGemessen <;> cases umst.fruehereZ4BinnenVierJahren with
  | none => simp only [stufenMonate] <;> (repeat' split) <;> simp_all <;> omega
  | some fq => cases fq <;> simp only [stufenMonate] <;> (repeat' split) <;> simp_all <;> omega

/-- **Grenze des Modells:** Mit einer früheren Übertretung nach § 7 Abs 3 Z 3 FSG binnen vier Jahren gibt das
    Modell bei 61 km/h zu schnell im Ortsgebiet mindestens drei Monate aus, bei 81 km/h aber keine Dauer: Die
    wiederholte Übertretung nach Z 3 regelt § 26 nicht (§ 25 FSG mit Wertung nach § 7 Abs 4, nicht modelliert).
    Der Satz `schneller_nie_kuerzer` lässt sich daher für diese Vorgeschichte im Modell nicht aussprechen; das
    sagt nichts darüber, ob die Behörde dann kürzer entziehen dürfte. -/
theorem wiederholung_z3_grenze_des_modells :
    ausgesprocheneMonate (entziehung .ortsgebiet 61 { gemessenErstmals with fruehereZ3BinnenVierJahren := true }) 0 = some 3 ∧
    entziehung .ortsgebiet 81 { gemessenErstmals with fruehereZ3BinnenVierJahren := true } = .dauer .nichtIn26Geregelt ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 81 { gemessenErstmals with fruehereZ3BinnenVierJahren := true }) 0 = none := by
  decide

/-- **Satz (Vorgeschichte, nie kürzer, unter Annahme 4):** Eine frühere Übertretung nach § 7 Abs 3 Z 4 FSG binnen vier Jahren
    (§ 26 Abs 3 Satz 2) verlängert die ausgesprochene Entziehung oder lässt sie gleich, eine frühere qualifizierte
    (Z 2) noch einmal; für jede Straßenart, Überschreitung, Messung und Prognose, ohne Alkoholdelikt und ohne
    frühere Übertretung nach Z 3. -/
theorem vorgeschichte_nie_kuerzer (s : Strassenart) (u p : Nat) (t : Bool) :
    ∃ a b c,
      ausgesprocheneMonate (entziehung s u { gemessenErstmals with technischGemessen := t }) p = some a ∧
      ausgesprocheneMonate (entziehung s u
        { gemessenErstmals with technischGemessen := t, fruehereZ4BinnenVierJahren := some false }) p = some b ∧
      ausgesprocheneMonate (entziehung s u
        { gemessenErstmals with technischGemessen := t, fruehereZ4BinnenVierJahren := some true }) p = some c ∧
      a ≤ b ∧ b ≤ c := by
  refine ⟨_, _, _, monate_eq _ _ _ p rfl rfl, monate_eq _ _ _ p rfl rfl, monate_eq _ _ _ p rfl rfl, ?_⟩
  cases t <;> simp only [stufenMonate] <;> (repeat' split) <;> simp_all [gemessenErstmals] <;> omega

/-- **Satz (Messung, unter Annahme 4):** Eine Messung mit technischem Hilfsmittel macht die ausgesprochene Entziehung nie kürzer als
    ohne; für jede Straßenart, Überschreitung, Vorgeschichte nach Z 4 und Prognose, ohne Alkoholdelikt und ohne
    frühere Übertretung nach Z 3. -/
theorem messung_nie_kuerzer (s : Strassenart) (u p : Nat) (f : Option Bool) :
    ∃ a b,
      ausgesprocheneMonate (entziehung s u
        { gemessenErstmals with technischGemessen := false, fruehereZ4BinnenVierJahren := f }) p = some a ∧
      ausgesprocheneMonate (entziehung s u
        { gemessenErstmals with technischGemessen := true, fruehereZ4BinnenVierJahren := f }) p = some b ∧
      a ≤ b := by
  refine ⟨_, _, monate_eq _ _ _ p rfl rfl, monate_eq _ _ _ p rfl rfl, ?_⟩
  cases f with
  | none => simp only [stufenMonate] <;> (repeat' split) <;> simp_all <;> omega
  | some fq => cases fq <;> simp only [stufenMonate] <;> (repeat' split) <;> simp_all <;> omega

/-- Beispiel zu `schneller_nie_kuerzer`, `vorgeschichte_nie_kuerzer` und `messung_nie_kuerzer` mit einer Prognose
    von acht Monaten, erstmalig, ohne Alkohol, im Ortsgebiet: 45 km/h zu schnell bleibt bei einem Monat (§ 26 Abs 3
    Z 1, fester Zeitraum), 61 und 81 km/h geben acht Monate (die Prognose geht über die Mindestdauer von drei bzw.
    sechs Monaten hinaus), 35 km/h keine. Mit qualifizierter Vorgeschichte nach Z 4 sind es bei 45 km/h mindestens sechs
    Monate (§ 26 Abs 3 Satz 2), mit der Prognose acht; ohne technische Messung bleibt es bei 61 km/h ohne Entziehung. -/
theorem prognose_beispiel :
    ausgesprocheneMonate (entziehung .ortsgebiet 35 { gemessenErstmals with technischGemessen := true }) 8 = some 0 ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 45 { gemessenErstmals with technischGemessen := true }) 8 = some 1 ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 61 { gemessenErstmals with technischGemessen := true }) 8 = some 8 ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 81 { gemessenErstmals with technischGemessen := true }) 8 = some 8 ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 45
      { gemessenErstmals with technischGemessen := true, fruehereZ4BinnenVierJahren := some true }) 8 = some 8 ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 61 { gemessenErstmals with technischGemessen := false }) 8 = some 0 := by
  decide

/-- Nicht-Leerheit (Review PR #879, zwei überlebende Mutanten): Ohne Überschreitung ist der Strafrahmen leer
    (0, 0); trifft die Geschwindigkeit mit einem Alkoholdelikt zusammen, kennt das Modell die Dauer nicht (`none`),
    für jede Prognose, denn § 26 Abs 1 und 2 FSG sind dort nicht modelliert (`StVO/Alkohol.lean`). -/
example : strafrahmen .keineUeberschreitung = (0, 0) ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 61 { gemessenErstmals with zugleichAlkoholdelikt := true }) 0 = none ∧
    ausgesprocheneMonate (entziehung .ortsgebiet 61 { gemessenErstmals with zugleichAlkoholdelikt := true }) 8 = none := by
  decide

/-! ## Besonders gefährliche Verhältnisse unterhalb der „jedenfalls“-Schwelle (§ 7 Abs 3 Z 3 FSG)

`entziehung` zieht § 7 Abs 3 Z 3 FSG nur über die „jedenfalls“-Schwelle der lit a heran (Annahme 4). Nach der
Rechtsprechung ist diese Aufzählung demonstrativ, und darunter entscheiden die Umstände: Das ist eine Wertung.
`entziehungMitWertung` führt sie als Parameter vom Typ `Grundlagen.Wertung.Wertung`. -/

open Grundlagen.Wertung

/-- Entziehung bei einer Übertretung nach § 7 Abs 3 Z 3 FSG: erstmalig mindestens sechs Monate (§ 26 Abs 2a);
    die Wiederholung binnen vier Jahren regelt § 26 nicht; mit Alkoholdelikt § 26 Abs 1 oder 2. -/
def entziehungZ3 (umst : Umstaende) : Entziehung :=
  if umst.zugleichAlkoholdelikt then .nachAlkoholregel
  else if umst.fruehereZ3BinnenVierJahren then .dauer .nichtIn26Geregelt
  else .dauer (.mindestens 6)

/-- Ergebnis mit der Wertung nach § 7 Abs 3 Z 3 FSG. -/
inductive ErgebnisMitWertung where
  /-- Das Ergebnis steht fest. -/
  | fest (e : Entziehung)
  /-- Das Ergebnis hängt an der offenen Wertung: `ohneZ3`, wenn die Umstände keine Übertretung nach § 7 Abs 3
      Z 3 ergeben, `mitZ3`, wenn doch. -/
  | offen (ohneZ3 mitZ3 : Entziehung)
  deriving DecidableEq, Repr

/-- Entziehung wegen Geschwindigkeitsüberschreitung mit der Wertung `z3`: Ergibt das Verhalten (die Überschreitung
    samt ihren Umständen) eine Übertretung nach § 7 Abs 3 Z 3 FSG (besonders gefährliche Verhältnisse oder
    besondere Rücksichtslosigkeit)? Über der „jedenfalls“-Schwelle der Z 3 lit a ist das Gesetz selbst
    entschieden und die Wertung ohne Bedeutung; darunter gilt bei `ja` § 26 Abs 2a, bei `nein` das Modell
    `entziehung`, bei `offen` beides als `ErgebnisMitWertung.offen`, wenn es sich unterscheidet. Ohne
    Überschreitung (`u = 0`) kann die Wertung nur ein anderes Verhalten betreffen (etwa § 20 Abs 1 StVO, nicht
    modelliert); `geschwindigkeit_allein_entscheidet_nicht` setzt daher `0 < u` voraus. -/
def entziehungMitWertung (s : Strassenart) (u : Nat) (umst : Umstaende) (z3 : Wertung) :
    ErgebnisMitWertung :=
  if schwelleZ3 s < u then .fest (entziehung s u umst)
  else match z3 with
    | .ja => .fest (entziehungZ3 umst)
    | .nein => .fest (entziehung s u umst)
    | .offen =>
      if entziehung s u umst = entziehungZ3 umst then .fest (entziehung s u umst)
      else .offen (entziehung s u umst) (entziehungZ3 umst)

/-- **Satz:** Über der „jedenfalls“-Schwelle rechnet `entziehung` schon nach § 7 Abs 3 Z 3 FSG, für alle Umstände. -/
theorem ueber_jedenfalls_wie_z3 (s : Strassenart) (u : Nat) (umst : Umstaende) (h : schwelleZ3 s < u) :
    entziehung s u umst = entziehungZ3 umst := by
  simp [entziehung, entziehungZ3, h]

/-- Ausgewiesen (folgt aus der Definition): Über der „jedenfalls“-Schwelle ist die Wertung gleichgültig
    („jedenfalls“), für jede Wertung. -/
theorem wertung_gleichgueltig_ueber_jedenfalls (s : Strassenart) (u : Nat) (umst : Umstaende) (w : Wertung)
    (h : schwelleZ3 s < u) : entziehungMitWertung s u umst w = .fest (entziehung s u umst) := by
  simp [entziehungMitWertung, h]

/-- Ausgewiesen: Mit der Wertung `nein` ist das Ergebnis das von `entziehung`; `entziehung` ist also das Modell
    für den Fall, dass die Umstände keine Übertretung nach Z 3 ergeben (Annahme 4). -/
theorem wertung_nein_ist_entziehung (s : Strassenart) (u : Nat) (umst : Umstaende) :
    entziehungMitWertung s u umst .nein = .fest (entziehung s u umst) := by
  unfold entziehungMitWertung; split <;> rfl

/-- **Satz (bestimmt bleibt bestimmt):** Steht das Ergebnis bei offener Wertung schon fest, ergibt jede
    Entscheidung der Wertung dasselbe. -/
theorem offen_fest_bleibt (s : Strassenart) (u : Nat) (umst : Umstaende) (e : Entziehung) (w : Wertung)
    (h : entziehungMitWertung s u umst .offen = .fest e) : entziehungMitWertung s u umst w = .fest e := by
  by_cases hz : schwelleZ3 s < u
  · simp only [entziehungMitWertung, hz, ↓reduceIte] at h ⊢
    exact h
  · by_cases hg : entziehung s u umst = entziehungZ3 umst
    · simp only [entziehungMitWertung, hz, hg, ↓reduceIte, ErgebnisMitWertung.fest.injEq] at h ⊢
      cases w <;> simp [h]
    · simp [entziehungMitWertung, hz, hg] at h

/-! ### Schnittstelle für den Offen-Ausgang (`Grundlagen.WertungSchnittstelle`) -/

open Grundlagen.WertungSchnittstelle in
/-- `ErgebnisMitWertung` mit der Informationsordnung der Schnittstelle: `offen e₁ e₂` wird durch sich selbst, `fest e₁`
    und `fest e₂` verfeinert, `fest e` nur durch sich selbst; entschieden heißt `fest`. Nicht flach, weil der Offen-Ausgang
    die beiden möglichen Ergebnisse mitführt. -/
instance : Verfeinerbar ErgebnisMitWertung :=
  ⟨fun a b => a = b ∨ ∃ e₁ e₂, a = .offen e₁ e₂ ∧ (b = .fest e₁ ∨ b = .fest e₂),
   fun a => ∃ e, a = .fest e⟩

open Grundlagen.WertungSchnittstelle in
/-- Ausgewiesen: Die entschiedenen Werte (`fest`) sind maximal. -/
theorem ergebnisMitWertung_maximal : EntschiedenMaximal ErgebnisMitWertung := by
  refine ⟨fun x => Or.inl rfl, fun x y hx h => ?_⟩
  obtain ⟨e, rfl⟩ := hx
  rcases h with h | ⟨_, _, h, _⟩
  · exact h.symm
  · cases h

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Monotonie und Exaktheit, Schnittstelle):** Für jede Straßenart, Überschreitung und alle Umstände ist
    `entziehungMitWertung` als Funktion der Wertung nach § 7 Abs 3 Z 3 FSG monoton (wer die Wertung entscheidet, macht aus
    `offen` eines der beiden mitgeführten Ergebnisse und ändert nie ein feststehendes) und ihr Offen-Ausgang exakt (`ja`
    und `nein` führen dann zu verschiedenen feststehenden Ergebnissen). -/
theorem entziehungMitWertung_monoton_exakt (s : Strassenart) (u : Nat) (umst : Umstaende) :
    Monoton (entziehungMitWertung s u umst) ∧ Exakt (entziehungMitWertung s u umst) := by
  constructor
  · intro w w' h
    rcases h with h | h
    · subst h
      by_cases hz : schwelleZ3 s < u
      · exact Or.inl (by simp [entziehungMitWertung, hz])
      · by_cases hg : entziehung s u umst = entziehungZ3 umst
        · refine Or.inl ?_
          cases w' <;> simp [entziehungMitWertung, hz, hg]
        · cases w' with
          | offen => exact Or.inl rfl
          | ja => exact Or.inr ⟨entziehung s u umst, entziehungZ3 umst, by simp [entziehungMitWertung, hz, hg],
              Or.inr (by simp [entziehungMitWertung, hz])⟩
          | nein => exact Or.inr ⟨entziehung s u umst, entziehungZ3 umst, by simp [entziehungMitWertung, hz, hg],
              Or.inl (by simp [entziehungMitWertung, hz])⟩
    · subst h
      exact Or.inl rfl
  · intro w ho
    have hz : ¬ schwelleZ3 s < u := fun hz => ho ⟨entziehung s u umst, by simp [entziehungMitWertung, hz]⟩
    have hg : entziehung s u umst ≠ entziehungZ3 umst := fun hg =>
      ho ⟨entziehung s u umst, by cases w <;> simp [entziehungMitWertung, hz, hg]⟩
    have hw : w = .offen := by
      cases w with
      | offen => rfl
      | ja => exact absurd ⟨entziehungZ3 umst, by simp [entziehungMitWertung, hz]⟩ ho
      | nein => exact absurd ⟨entziehung s u umst, by simp [entziehungMitWertung, hz]⟩ ho
    subst hw
    refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ⟨entziehungZ3 umst, by simp [entziehungMitWertung, hz]⟩,
      ⟨entziehung s u umst, by simp [entziehungMitWertung, hz]⟩, ?_⟩
    simp only [entziehungMitWertung, hz, ↓reduceIte]
    rintro (h | ⟨_, _, h, _⟩)
    · exact hg (ErgebnisMitWertung.fest.inj h).symm
    · cases h

open Grundlagen.WertungSchnittstelle in
/-- **Satz (offen genau bei zwei verschiedenen Entscheidungen):** `entziehungMitWertung` ist genau dann nicht
    entschieden, wenn zwei Entscheidungen der Wertung zu verschiedenen feststehenden Ergebnissen führen (aus
    `entziehungMitWertung_monoton_exakt` mit `WertungSchnittstelle.offen_gdw`). -/
theorem entziehungMitWertung_offen_gdw (s : Strassenart) (u : Nat) (umst : Umstaende) (w : Wertung) :
    ¬ Verfeinerbar.Entschieden (entziehungMitWertung s u umst w) ↔
      ∃ w1 w2 : Wertung, Verfeinerbar.Verfeinert w w1 ∧ Verfeinerbar.Verfeinert w w2 ∧
        Verfeinerbar.Entschieden (entziehungMitWertung s u umst w1) ∧
        Verfeinerbar.Entschieden (entziehungMitWertung s u umst w2) ∧
        entziehungMitWertung s u umst w1 ≠ entziehungMitWertung s u umst w2 :=
  offen_gdw ergebnisMitWertung_maximal (entziehungMitWertung_monoton_exakt s u umst).1
    (entziehungMitWertung_monoton_exakt s u umst).2 w

/-- Beispiel: 50 km/h zu schnell im Ortsgebiet, technisch gemessen, erstmalig: Bei offener Wertung ist das Ergebnis nicht
    entschieden; `ja` (mindestens sechs Monate) und `nein` (ein Monat) sind die beiden verschiedenen Entscheidungen. -/
example : entziehungMitWertung .ortsgebiet 50 gemessenErstmals .offen = .offen (.dauer (.fix 1)) (.dauer (.mindestens 6)) ∧
    entziehungMitWertung .ortsgebiet 50 gemessenErstmals .ja = .fest (.dauer (.mindestens 6)) ∧
    entziehungMitWertung .ortsgebiet 50 gemessenErstmals .nein = .fest (.dauer (.fix 1)) := by decide

/-- **Rechtsprechungssatz (VwGH 2005/11/0023):** „Die Überschreitung der zulässigen Höchstgeschwindigkeit erfüllt
    daher - für sich allein - noch nicht den Tatbestand“ des § 7 Abs 3 Z 3 FSG; es kommt auf die Umstände an.
    Der Rechtssatz betrifft die Fassung vor der Novelle 2010, nach VwGH Ra 2018/11/0187 gilt er weiter; dass
    er auch unter der heutigen „jedenfalls“-Schwelle gilt, ist Lesart (VwGH Ra 2024/11/0062: Aufzählung
    „bloß demonstrativ“, siehe Dateikopf). Im Modell: Bei erstmaliger
    Übertretung ohne Alkohol bleibt das Ergebnis für jede Überschreitung von 1 bis 80 km/h (Ortsgebiet) bzw. 90
    km/h (außerhalb) offen, gleich wie gemessen wurde; die Geschwindigkeit allein entscheidet es nicht. -/
theorem geschwindigkeit_allein_entscheidet_nicht (s : Strassenart) (u : Nat) (t : Bool)
    (_hu : 0 < u) (h : u ≤ schwelleZ3 s) :
    entziehungMitWertung s u { gemessenErstmals with technischGemessen := t } .offen =
      .offen (entziehung s u { gemessenErstmals with technischGemessen := t }) (.dauer (.mindestens 6)) := by
  have hz : ¬ schwelleZ3 s < u := by omega
  have hne : entziehung s u { gemessenErstmals with technischGemessen := t } ≠ .dauer (.mindestens 6) := by
    intro he
    have h6 : ausgesprocheneMonate (entziehung s u { gemessenErstmals with technischGemessen := t }) 0 = some 6 := by
      rw [he]; rfl
    rw [monate_eq s u _ 0 rfl rfl] at h6
    have h3 : schwelle2e s < schwelle2f s ∧ schwelle2f s < schwelleZ3 s := by
      cases s <;> simp [schwelle2e, schwelle2f, schwelleZ3, Strassenart.imOrtsgebiet]
    revert h6
    simp only [stufenMonate, Option.some.injEq]
    cases t <;> (repeat' split) <;> simp_all [gemessenErstmals] <;> omega
  have hZ3 : entziehungZ3 { gemessenErstmals with technischGemessen := t } = .dauer (.mindestens 6) := by
    simp [entziehungZ3, gemessenErstmals]
  simp only [entziehungMitWertung, hz, ↓reduceIte, hZ3]
  simp [hne]

/-- Anwendung von VwGH 2002/11/0135 (23. März 2004; am Tag der Entscheidung hatte Z 3 noch keine „jedenfalls“-Schwelle, siehe Dateikopf): Im Ortsgebiet „rund
    die doppelte der im Ortsgebiet zulässigen“ Geschwindigkeit, also etwa 50 km/h zu schnell, mit gefährlichen
    Umständen (Hauseinfahrten, abgestellte Fahrzeuge, verminderte Aufmerksamkeit). Nach heutigem Recht: mit der
    Wertung `ja` mindestens sechs Monate (§ 26 Abs 2a), mit `nein` und technischer Messung ein Monat (§ 26 Abs 3
    Z 1), ohne technische Messung keine Entziehung aus der Geschwindigkeit; offen bleibt beides. -/
theorem anwendung_vwgh_2002_11_0135 :
    entziehungMitWertung .ortsgebiet 50 gemessenErstmals .ja = .fest (.dauer (.mindestens 6)) ∧
    entziehungMitWertung .ortsgebiet 50 { gemessenErstmals with technischGemessen := false } .ja = .fest (.dauer (.mindestens 6)) ∧
    entziehungMitWertung .ortsgebiet 50 gemessenErstmals .nein = .fest (.dauer (.fix 1)) ∧
    entziehungMitWertung .ortsgebiet 50 { gemessenErstmals with technischGemessen := false } .nein = .fest .keineBestimmteTatsache ∧
    entziehungMitWertung .ortsgebiet 50 gemessenErstmals .offen = .offen (.dauer (.fix 1)) (.dauer (.mindestens 6)) := by
  decide

/-- Anwendung von VwGH 2005/11/0023 (23. Jänner 2007): 53 km/h zu schnell, durch Nachfahren mit geeichtem
    Tachometer „somit unter Verwendung technischer Hilfsmittel festgestellt“. Die Behörde hatte für Z 3 nur die
    Dämmerung angeführt; der Rechtssatz entscheidet die Wertung nicht, sondern rechnet bedingt: Wären die
    Voraussetzungen der Z 3 nicht erfüllt, wäre das Verhalten „gegebenenfalls nur unter § 7 Abs. 3 Z. 4 FSG
    1997 zu subsumieren“. Diese Bedingung ist hier die Wertung `nein`. Nach heutigem § 26 Abs 3 Z 1 FSG dann
    ein Monat, im Ortsgebiet wie außerhalb (die Rechtssatzfassung nennt die Straßenart nicht). Mit einer früheren Übertretung nach Z 3 binnen vier Jahren
    bleibt es bei der Wertung `nein` beim Monat, mit Alkoholdelikt gilt die Alkoholregel. -/
theorem anwendung_vwgh_2005_11_0023 (s : Strassenart) :
    entziehungMitWertung s 53 gemessenErstmals .nein = .fest (.dauer (.fix 1)) ∧
    entziehungMitWertung s 53 { gemessenErstmals with fruehereZ3BinnenVierJahren := true } .nein = .fest (.dauer (.fix 1)) ∧
    entziehungMitWertung s 53 { gemessenErstmals with zugleichAlkoholdelikt := true } .offen = .fest .nachAlkoholregel := by
  cases s <;> decide

/-- Nicht-Leerheit: `ErgebnisMitWertung.offen` mit Alkoholdelikt, wenn die Geschwindigkeit allein keine bestimmte
    Tatsache ist (Ortsgebiet, 30 km/h zu schnell): ohne Z 3 keine Entziehung aus der Geschwindigkeit, mit Z 3 die
    Alkoholregel. -/
example :
    entziehungMitWertung .ortsgebiet 30 { gemessenErstmals with zugleichAlkoholdelikt := true } .offen =
      .offen .keineBestimmteTatsache .nachAlkoholregel := by
  decide

end AustrianLawLean.StVO.Geschwindigkeit
