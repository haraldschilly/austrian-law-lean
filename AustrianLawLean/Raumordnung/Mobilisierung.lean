import AustrianLawLean.Raumordnung.Plan
import AustrianLawLean.GemeindeAbg.Aufschliessung

/-!
# Baulandmobilisierungsabgaben der Länder (Salzburg, Burgenland, Steiermark)

Wer Bauland jahrelang unbebaut lässt, zahlt in drei Ländern dafür eine Abgabe: in Salzburg den
Infrastruktur-Bereitstellungsbeitrag (Gemeindeabgabe), im Burgenland die Baulandmobilisierungsabgabe
(gemeinschaftliche Landesabgabe, je zur Hälfte Land und Gemeinde) und in der Steiermark die Raumordnungsabgabe
(Gemeindeabgabe, nach fruchtlosem Ablauf einer Bebauungsfrist). Dieses Modul rechnet den Betrag in Cent aus einem
Sachverhalt (`berechne`) und sagt, wenn keine Abgabe anfällt, warum (`Ergebnis.keinGegenstand`).
Anschluss an die Aufschließungsabgaben: `GemeindeAbg.Aufschliessung` (dort der Oberösterreichische Erhaltungsbeitrag,
`GemeindeAbg.Aufschliessung.ooeErhaltungsbeitrag`, den die Gemeinde aus Gründen der Baulandmobilisierung bis
zum Doppelten anheben darf); die Befristung selbst steht in `Raumordnung.Befristung`.

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Die Fassung vom 1. Jänner 2027
(`ris.py gesetz ... --datum 2027-01-01`) hat in allen gelesenen Gesetzen dieselben Bestimmungen mit denselben
Dokumentnummern.

| Land | Bestimmung | RIS-Dokument |
|---|---|---|
| Salzburg | Salzburger Raumordnungsgesetz 2009 § 77b (Infrastruktur-Bereitstellungsbeitrag), § 77a (Planungskostenbeitrag, nicht modelliert) | `LSB40029645`, `LSB40025143` |
| Burgenland | Burgenländisches Raumplanungsgesetz 2019 § 24a (Baulandmobilisierungsabgabe), § 24b | `LBG40026196`, `LBG40025547` |
| Steiermark | Steiermärkisches Raumordnungsgesetz 2010 § 36 (Raumordnungsabgabe) | `LST40029418` |

Zitate (Wortlaut RIS):
* **Salzburg, § 77b (`LSB40029645`):** Abs 2: „Gegenstand der Abgabe sind unbefristete unverbaute Baulandgrundstücke, die ab dem 1. Jänner 2018 seit mehr als fünf Jahren als Bauland der Widmungskategorien gemäß § 30 Abs 1 Z 1 bis 5 und 9 ausgewiesen sind.“ „In die Fünfjahresfrist sind nicht einzurechnen und entfällt die Abgabepflicht in: 1. Zeiten von Bausperren, 2. Zeiten von Kennzeichnungen des Baulandgrundstücks als Aufschließungsgebiet, Aufschließungszone oder Vorbehaltsfläche, […]“. Abs 3: „Von der Abgabe befreit sind Gemeinden im Fall von eigenen Baulandgrundstücken im Gemeindegebiet und die Baulandsicherungsgesellschaft mbH (§ 77), anerkannte gemeinnützige Bauvereinigungen sowie Grundeigentümer, die schriftlich um eine entschädigungslose Rückwidmung ihrer Grundstücke in Grünland angesucht haben.“ Abs 4: „Bemessungsgrundlagen sind 1. das Flächenausmaß des Baulandgrundstücks und 2. die Anzahl der vollen Monate im Kalenderjahr, in denen mit einer der Widmung entsprechenden Bebauung noch nicht begonnen worden ist. Vom Flächenausmaß gemäß der Z 1 ist in den ersten 15 Jahren der Widmung des Grundstücks als Bauland, und zwar ab 1. Jänner 2018, das Flächenausmaß für den Eigenbedarf der Grundeigentümer (§ 5 Z 2) abzuziehen.“ Abs 5: „Der Abgabensatz für ein volles Kalenderjahr beträgt:“ Tabelle: bis 500 m² keine Abgabe; 501 bis 1.000 m² 1.400 Euro (Tarif 1), 1.260 (Tarif 2), 1.120 (Tarif 3), 860 (Tarif 4); 1.001 bis 1.700 m² 2.800, 2.520, 2.240, 1.720; 1.701 bis 2.400 m² 4.200, 3.780, 3.360, 2.580; 2.401 bis 3.100 m² 5.600, 5.040, 4.480, 3.440; „je weitere angefangene 700 m² + 1.400 + 1.260 + 1.120 + 860“. „Dabei gilt: 1. der Tarif 1 für Baulandgrundstücke in der Stadt Salzburg; 2. der Tarif 2 für Baulandgrundstücke in den Stadtgemeinden Bischofshofen, Hallein, Oberndorf, Neumarkt am Wallersee, Saalfelden am Steinernen Meer, Seekirchen am Wallersee, St. Johann im Pongau und Zell am See sowie in den an die Stadtgemeinde Salzburg unmittelbar angrenzenden Gemeinden; 3. der Tarif 3 für Baulandgrundstücke in den sonstigen Gemeinden des Flachgaus und Tennengaus; 4. der Tarif 4 für Baulandgrundstücke in den sonstigen Gemeinden des Pinzgaus, Pongaus und Lungaus.“ Abs 5a: „Die Landesregierung hat die im Abs 5 jeweils angeführten Beträge durch Verordnung entsprechend anzupassen, sobald sich der […] Verbraucherpreisindex […] um mehr als 5 % geändert hat.“ Abs 6: „Der Abgabenanspruch entsteht mit Ablauf des jeweiligen Kalenderjahres.“
* **Burgenland, § 24a (`LBG40026196`):** Abs 2: „Gegenstand der Abgabe sind unbebaute Baulandgrundstücke oder Teile davon, die als Bauland der Widmungskategorien gemäß § 33 Abs. 3 Z 1 bis 9 ausgewiesen sind, deren aktuelle Widmung vor mehr als fünf Jahren festgelegt wurde. Der Abgabenanspruch entsteht nicht: 1. in Zeiten von Bausperren, 2. in Zeiten von Kennzeichnungen des Baulandgrundstücks als Aufschließungsgebiet, 3. bei befristeten Baulandwidmungen bis zum Ablauf der Frist, 4. in den ersten drei Jahren ab Erlangung des Eigentums, […] 8. wenn bereits mit der Bebauung des Baulandgrundstücks begonnen und dies der Baubehörde angezeigt wurde, 9. bei einem Baulandgrundstück bis zu einem Flächenausmaß von 2 300 m 2 für Bauland gemäß § 33 Abs. 3 Z 1 bis 3, 6, 8 und 9 sowie bis zu einem Flächenausmaß von 10 000 m² für Bauland gemäß § 33 Abs. 3 Z 4, 5 und 7, a) dessen Eigentümerin oder Eigentümer das 45. Lebensjahr noch nicht vollendet hat, […]“. Abs 5: „Bemessungsgrundlagen sind: 1. das Ausmaß der im Eigentum der Abgabenschuldnerin oder des Abgabenschuldners stehenden und als Bauland gewidmeten, unbebauten Flächen im Sinne des Abs. 2, 2. die Anzahl der vollen Monate im Kalenderjahr, in denen kein Ausnahmetatbestand gemäß Abs. 2 vorliegt und 3. der Grundstückswert unter Anwendung des in der Verordnung gemäß § 24b Abs. 5 geregelten Quadratmeterpreises. Sollte der Durchschnittswert der von der Statistik Austria für die betreffende Gemeinde veröffentlichten Preise für Baulandgrundstücke der letzten fünf Jahre unter dem in einer Verordnung gemäß § 24b Abs. 5 geregelten Preis liegen, so ist ersterer anzuwenden.“ Abs 6: „Die Höhe der jährlich zu leistenden Abgabe ergibt sich aus einem Prozentsatz des Grundstückswertes. Der Prozentsatz für die Abgabe ist aus folgender Tabelle zu entnehmen:“ bis 800 m² 0,5 %; 801 bis 1.000 m² 1 %; 1.001 bis 1.200 m² 1,5 %; 1.201 bis 1.400 m² 1,8 %; 1.401 bis 1.600 m² 2 %; ab 1.601 m² 2,5 %. Abs 12: Baulandgrundstücke sind Flächen mit „1. Mindestbreite des Grundstücks und der Widmungsfläche von 9 m, […] 2. Mindesttiefe […] von 12 m; 3. Mindestgröße des Grundstücks und der Widmungsfläche von 300 m 2 ; 4. Verkehrliche Erschließung.“ Abs 4: von der Abgabe befreit sind „Gemeinden im Fall von eigenen Baulandgrundstücken im Gemeindegebiet, das Land, der Bund sowie alle sonstigen Körperschaften öffentlichen Rechts“ und bestimmte Unternehmen mit öffentlicher Beteiligung.
* **Steiermark, § 36 (`LST40029418`):** Abs 4: „Ist zum Zeitpunkt des Fristablaufes auf dem Grundstück noch kein Rohbau eines bewilligten Gebäudes im Sinn der angestrebten Nutzung fertig gestellt, gilt Folgendes: 1. Bei einer Festlegung nach Abs. 3 Z 1 ist als Berechnungsgrundlage für die Raumordnungsabgabe der von der Statistik Austria für die Gemeinde bekanntgegebene Baugrundstückpreis/m² zu diesem Zeitpunkt heranzuziehen. Die jährlich vorzuschreibende Raumordnungsabgabe beträgt 2 % des Produktes aus Baugrundstückspreis/m² und der zu mobilisierenden Grundstückfläche. 2. Bei einer Festlegung nach Abs. 3 Z 2 hat der Gemeinderat […] die Rückwidmung in Freiland zu beschließen.“ Abs 5: „Die Abgabepflicht beginnt mit dem Tag des fruchtlosen Fristablaufes und endet mit der nachweislichen Fertigstellung des Rohbaus eines bewilligten Gebäudes im Sinn der angestrebten Nutzung.“ Abs 6: „Im Rahmen einer land- und/oder forstwirtschaftlichen Nutzung wird die Raumordnungsabgabe abweichend von Abs. 5 erst fällig mit a) dem Verkauf des Grundstückes oder b) der nachweislichen Fertigstellung des Rohbaus eines bewilligten Gebäudes im Sinn der angestrebten Nutzung, wenn es eine eigenbewirtschaftete landwirtschaftliche Fläche oder eine landwirtschaftliche Fläche betrifft, die unmittelbar an die Hoflage angrenzt, und der Grundeigentümer nicht selbst die Baulandausweisung angeregt hat.“ Abs 9: „Die Raumordnungsabgabe stellt eine ausschließliche Gemeindeabgabe im Sinn des § 6 Abs. 1 Z 5 des Finanz-Verfassungsgesetzes 1948 dar.“

## Rechtsprechung

* **VwGH Ro 2025/13/0042 (26. 2. 2026), Rechtssatz 4 (`ECLI:AT:VWGH:2026:RO2025130042.J04`), zu § 29 und § 77b ROG 2009 (Salzburg):** „Der Infrastruktur-Bereitstellungsbeitrag bezieht sich hingegen auf (nach der neuen Rechtslage an sich nicht mehr vorgesehene) unverbaute Baulandgrundstücke, die keiner Baulandbefristung unterliegen. Die nach der neuen Rechtslage befristeten baulandgewidmeten Flächen unterliegen im Zeitraum dieser Frist keiner Abgabe, unabhängig davon, ob in diesem Zeitraum bereits eine Bebauung konkret geplant ist.“ Das ist die Regel hinter `Grund.befristet`.
* **VwGH Ro 2026/13/0007 (25. 6. 2026), Rechtssatz 1 (`ECLI:AT:VWGH:2026:RO2026130007.J01`; gleichlautend VwGH Ro 2025/13/0024 vom 17. 12. 2025, Rechtssatz 2):** „Da der Infrastruktur-Bereitstellungsbeitrag bereits ab einem Flächenausmaß von 501 m² anfällt (§ 77b Abs. 5 ROG 2009), ist anzunehmen, dass der Gesetzgeber davon ausgeht, dass bereits eine Fläche von 501 m² (grundsätzlich und im Allgemeinen) ausreicht, neben dem (tatsächlich) bebauten Teil des Grundstückes die zugehörigen Erschließungs-, Stellplatz- und Hausgartenflächen (odgl) abzudecken.“ Das Modell rechnet mit der Fläche als Eingabe (`Sbg.flaeche`: bei teilbebauten Grundstücken die unverbaute Teilfläche ohne die Zugehörflächen); die Stufe „bis 500 m² keine Abgabe“ steht im Wortlaut des Abs 5 (`sbgJahresbetragEuro`). Der Rechtssatz selbst behandelt nur die Zugehörflächen (Erschließung, Stellplätze, Hausgärten).
* **VwGH Ro 2026/13/0007, Rechtssatz 2 (`ECLI:AT:VWGH:2026:RO2026130007.J02`):** „Mit der Regelung des § 77b ROG 2009 soll Druck auf die Eigentümer von Baulandgrundstücken ausgeübt werden, auch tatsächlich eine Bebauung vorzunehmen.“ (Zweck der Regelung, Quelle, keine Rechenregel des Modells.)
* **VwGH Ro 2025/13/0042, Rechtssatz 5 (`ECLI:AT:VWGH:2026:RO2025130042.J05`; ebenso Ro 2026/13/0007, Rechtssatz 3):** „Voraussetzung für die Beitragspflicht (§ 77b ROG 2009) ist der Umstand, dass die Fläche zum Zeitpunkt des Entstehens der Abgabepflicht zur selbständigen Bebauung geeignet ist.“ Das Modell prüft die Eignung nicht; sie ist Voraussetzung der Eingabe (Annahme 5).
* **VwGH Ro 2025/13/0037 (26. 2. 2026), Rechtssatz 2 (`ECLI:AT:VWGH:2026:RO2025130037.J02`):** „Voraussetzung für die Berücksichtigung eines Eigenbedarfs im Rahmen des Infrastruktur-Bereitstellungsbeitrags ist demnach das Vorliegen eines aktuell (im zu beurteilenden Zeitraum, § 77b Abs. 4 Z 2 ROG 2009) nicht in jeder Hinsicht befriedigten Wohnbedürfnisses, welches durch die Verwendung der unverbauten Liegenschaft den aktuell bestehenden tatsächlichen Verhältnissen besser angepasst befriedigt werden kann.“ Deshalb ist der Eigenbedarf im Modell eine **Eingabe** (`eigenbedarf`), keine Rechnung.
* Zu § 24a Burgenländisches Raumplanungsgesetz und § 36 Steiermärkisches Raumordnungsgesetz wurde keine Rechtsprechung abgefragt (Lücke).

## Befunde

* **Nur drei Länder haben eine Abgabe für unbebautes Bauland (`nur_drei_laender`):** Salzburg, Burgenland und die Steiermark; in den übrigen Ländern wurde in den gelesenen Bestimmungen keine gefunden (Niederösterreich § 20 Standortabgabe betrifft die Umwidmung in Wohnnutzung, nicht das unbebaute Bauland).
* **Die Rechnungen sind verschieden gebaut:** Salzburg zahlt einen Festbetrag je Flächenstufe und Tarif (`sbgJahresbetragEuro`, Euro je Kalenderjahr, anteilig nach Monaten); das Burgenland einen Prozentsatz vom Grundstückswert nach Flächenstufe (`bgldPromille`, der Satz gilt für die **ganze** Fläche, nicht gestaffelt: Lesart); die Steiermark pauschal 2 % von Preis mal Fläche (`stmkJahresbetrag`).
* **Befristetes Bauland ist ausgenommen (`sbg_befristet`, `bgld_befristet`):** in Salzburg (Abs 2: „unbefristete“) und im Burgenland (Abs 2 Z 3) fällt für befristetes Bauland keine Abgabe an; in der Steiermark setzt die Abgabe die Bebauungsfrist erst voraus.
* **Befreite zahlen nie (`befreit_nie_abgabe`):** Gemeinden, Baulandsicherungsgesellschaft, gemeinnützige Bauvereinigungen und Rückwidmungswillige in Salzburg; Gemeinde, Land, Bund und andere Körperschaften öffentlichen Rechts im Burgenland.
* **Salzburg: kleine Grundstücke bleiben frei (`sbg_unter_grenze`):** Nach Abzug des Eigenbedarfs bleibt bis 500 m² keine Abgabe; ab 501 m² im Tarif 4 mindestens 860 Euro im Jahr (`sbg_mindestbetrag`).
* **Burgenland: Wer unter 45 ist, zahlt für Grundstücke bis 2.300 m² (bei den Kategorien Z 4, 5, 7 bis 10.000 m²) nicht (`bgld_ausnahme_z9`; darüber nach dem Wortlaut für die ganze Fläche, nach den Materialien nur für den übersteigenden Teil, siehe Lesart Z 9);** ab 1.601 m² ist der Satz 2,5 % (`bgld_promille_tabelle`).
* **Steiermark: In der Land- und Forstwirtschaft entsteht die Abgabe, wird aber erst bei Verkauf oder Rohbau fällig (`stmk_landwirtschaft_nicht_faellig`):** `Ergebnis.nochNichtFaellig` trägt den Betrag, den die Gemeinde nach Abs 7 jährlich mitteilen muss.

**Annahmen:** (1) Flächen in ganzen Quadratmetern, Beträge in ganzen Cent, abgerundet (der Wortlaut sagt nichts zur Rundung). (2) Salzburg: Der Jahresbetrag wird für die Monate ohne Bebauungsbeginn im Kalenderjahr anteilig gerechnet (Betrag mal Monate durch zwölf, abgerundet); der Wortlaut nennt die Monate als Bemessungsgrundlage, aber keine Formel: Lesart. Die Stufe „je weitere angefangene 700 m²“ ist `1 + ⌈(Fläche − 1000) / 700⌉` Stufen (Probe an den Tabellengrenzen in `sbg_tarif_tabelle`). (3) Die Eingabe `monateSeitWidmung` ist in Salzburg die Zeit seit der Ausweisung ohne die nach Abs 2 Z 1 bis 4 nicht einzurechnenden Zeiten, im Burgenland die Zeit seit der Festlegung der aktuellen Widmung; „mehr als fünf Jahre“ heißt mehr als 60 volle Monate. (4) Die Verordnungsbeträge fehlen: In Salzburg sind die Beträge des Abs 5 nach Abs 5a durch Verordnung anzupassen, wenn sich der Verbraucherpreisindex um mehr als 5 % ändert; eine solche Verordnung wurde im RIS nicht gefunden, die Beträge sind die des Gesetzestexts. Im Burgenland ist der Quadratmeterpreis (Eingabe `preisCent`) in der Verordnung nach § 24b Abs 5 festgelegt; diese Verordnung wurde im RIS nicht gefunden. (5) Salzburg: Die Beitragspflicht setzt voraus, dass die Fläche zur selbständigen Bebauung geeignet ist (VwGH Ro 2025/13/0042, Rechtssatz 5; Ro 2026/13/0007, Rechtssatz 3); bei einem teilbebauten Grundstück ist nur die unverbaute Teilfläche ohne die Zugehörflächen Gegenstand (Ro 2026/13/0007, Rechtssatz 1 und 4). Beides ist Sache der Eingabe: `Sbg.flaeche` ist die unverbaute, selbständig bebaubare Fläche, und `monateUnbebaut` null, wenn nichts mehr abgabepflichtig ist; das Modell prüft es nicht. (6) Burgenland, Z 9: Das Modell liest die Grenze von 2.300 beziehungsweise 10.000 m² als Größe des Baulandgrundstücks; ab 2.301 m² entfällt die Ausnahme für das ganze Grundstück. Der Wortlaut „bei einem Baulandgrundstück bis zu einem Flächenausmaß von“ ließe sich auch als Freibetrag für die ersten 2.300 m² lesen (Lesart; Issue-Kandidat). (7) Steiermark, Abs 6: Das Modell bezieht die Bedingungen (eigenbewirtschaftete oder an die Hoflage angrenzende Fläche, keine eigene Anregung der Baulandausweisung) auf die ganze Fälligkeitsregel (lit. a und b); im Wortlaut stehen sie nach lit. b. (8) Steiermark: Dass die Bebauungsfrist fruchtlos abgelaufen ist und die Gemeinde die Abgabe (und nicht die Rückwidmung) festgelegt hat, sind Eingaben (siehe `Raumordnung.Befristung`).

**Lesart Burgenland, Z 9 (Schwelle oder Freibetrag; gestützt auf Materialien, keine Entscheidung):** Das Modell behandelt die Grenze von 2 300 m² beziehungsweise
10 000 m² als **Schwelle** (bis zur Grenze kein Abgabenanspruch; darüber für die ganze Fläche). Der Wortlaut („bei einem Baulandgrundstück bis zu einem
Flächenausmaß von 2 300 m²“) bleibt mehrdeutig. Die Erläuterungen zum Gesetzesbeschluss des Burgenländischen Landtags vom 14. Dezember 2023 (Mitteilung des
Amtes der Bgld. Landesregierung an das Bundeskanzleramt vom 18. 12. 2023, Zahl VDL/L.L116-10043-10-2023, https://www.bundeskanzleramt.gv.at/dam/jcr:579cd86a-7950-4f17-9419-9d133f751e39/86_13_bei_NB.pdf;
nicht die Regierungsvorlage im Landtag selbst) sagen zu Z 1 (§ 24a Abs 2 Z 9): „Mit dieser Bestimmung erfolgt lediglich eine Konkretisierung dahingehend, dass der
bislang verwendete Begriff des „ortsüblichen Ausmaßes“ mit 2 300 m2 für Baulandgrundstücke der Kategorien Wohngebiet, Dorfgebiet, Geschäftsgebiet, gemischtes
Baugebiet, Sondergebiet und Baugebiet für förderbaren Wohnbau festgelegt wird. […] Für größere Grundstücke entsteht für den 2 300 m2 bzw. 10 000 m² übersteigenden
Teil ein Abgabenanspruch des Landes.“ Danach wäre die Grenze ein **Freibetrag**: Bei 2 500 m² wären nur 200 m² abgabepflichtig. Materialien binden die Gerichte nicht, und der
Wortlaut („Der Abgabenanspruch entsteht nicht: … bei einem Baulandgrundstück bis zu …“) trägt diese Lesart nicht allein; das Modell bleibt deshalb bei der Schwelle.
Offen bleibt außerdem, ob bei der Freibetragslesart der Prozentsatz des Abs 6 nach der Gesamtfläche des Grundstücks oder nach der abgabepflichtigen Teilfläche zu wählen
ist; die Materialien sagen dazu nichts. Für Grundstücke bis zur Grenze stimmen beide Lesarten überein (kein Abgabenanspruch).

*Issue #148, teilweise (Abruf 9. 12. 2026):* Im Gesetzestext selbst stehen Stellen, die zur Freibetragslesart passen, sie aber nicht entscheiden. (a) Abs 2 erster Satz
(`LBG40026196`): „Gegenstand der Abgabe sind unbebaute Baulandgrundstücke oder Teile davon“, und Abs 5 Z 1: Bemessungsgrundlage ist „das Ausmaß der im Eigentum der
Abgabenschuldnerin oder des Abgabenschuldners stehenden und als Bauland gewidmeten, unbebauten Flächen im Sinne des Abs. 2“; die Abgabe kann also an einem Teil eines
Grundstücks ansetzen. (b) Abs 2 Z 10 (derselben Bestimmung) spricht ausdrücklich vom „vom Abgabenanspruch nicht umfasste Flächenausmaß“ und nimmt die Erweiterungsfläche „bis zu
einem Flächenausmaß des Grundstücks“ der bestehenden Betriebsanlage aus; dort ist die Grenze erkennbar ein Freibetrag, mit derselben Wendung „bis zu einem Flächenausmaß“ wie in Z 9.
Die Parallele ist ein Wortlautindiz, kein Beleg für Z 9, da Z 10 den Freibetrag mit „nicht umfasste“ zusätzlich sagt. (c) Abs 7 vierter Satz lässt Ausnahmen durch Verordnung für „konkrete
Teile des Baulands“ zu. Gegen den Freibetrag spricht weiterhin: „Der Abgabenanspruch entsteht nicht … bei einem Baulandgrundstück bis zu einem Flächenausmaß von“ knüpft am Grundstück an
(Abs 12: Grundstücke sind Teile einer Katastralgemeinde mit eigener Nummer), und lit. a und b sprechen von „einem Baulandgrundstück“ pro Person. Abs 12 Satz 2 sagt zusätzlich: „Baulandgrundstücke sind Grundstücke oder Teile davon (Widmungsflächen)“. Danach kann sich die Grenze auf die Widmungsfläche als Teil eines Grundstücks beziehen; auch das entscheidet nicht zwischen Schwelle und Freibetrag (Lesart). Rechtsprechung: Die Volltextsuche
„Baulandmobilisierungsabgabe“ in Lvwg (2 Treffer), Vwgh und Vfgh (je 0) und `ris.py judikatur "RPG 2019 §24a"` ergaben nur LVwG Burgenland E 303/16/2026.021/004 vom 21. 9. 2026
(`LVWGT_BU_20260921_E_303_16_2026_021_004_00`, ein Grundstück mit 1633,99 m², Beschwerde abgewiesen; Z 9 wird nur wegen des 45. Lebensjahrs erwähnt, die Flächengrenze von 2 300 m² nicht angewandt; die Entscheidung betrifft verfassungsrechtliche
Bedenken); der zweite Treffer (E 006/15/2026.001/006) ist eine wasserrechtliche Entscheidung ohne Bezug. Die Regierungsvorlage im Landtag Burgenland war nicht erreichbar (Host
nicht freigegeben). Das Modell bleibt bei der Schwelle.

## Nicht modelliert

* Salzburg: die Widmungskategorien (§ 30 Abs 1 Z 1 bis 5 und 9: nur dafür gibt es die Abgabe; Eingabe), die selbständige Bebaubarkeit und die Zugehörflächen (Annahme 5), der Eigenbedarf (§ 5 Z 2, Eingabe), die Fünfzehnjahresfrist für den Abzug (der Abzug gilt nur „in den ersten 15 Jahren der Widmung des Grundstücks als Bauland, und zwar ab 1. Jänner 2018“: Eingabe), die Ausnahmen nach Abs 2 Z 3 und 4 (Vereinbarung, fehlender Bebauungsplan; hier in der Eingabe `monateSeitWidmung`), Abgabenerklärung bis 15. Mai, Abs 6a; der Planungskostenbeitrag nach § 77a (eine andere Abgabe, bei Neuausweisung).
* Burgenland: die Widmungskategorien (§ 33 Abs 3 Z 1 bis 9: Eingabe), die Ausnahme Z 10 (Erweiterungsfläche gewerblicher Betriebe), Z 9 lit. b (eigene Kinder und Enkel), die Zusammenfassung benachbarter Grundstücke zu einer Einheit (Abs 13, 14), persönliche Ausnahmen und Härtefälle (Abs 7), die Änderung der Prozentsätze durch Verordnung (Abs 7), das Verfahren (Informationsschreiben, vier Wochen) und die Nachforderung nach Abs 9.
* Steiermark: Grundeinlöse (§ 36 Abs 5), Übergang der Abgabepflicht beim Verkauf (Abs 8), die Verwendung der Erträge (Abs 9).
* Niederösterreich, Oberösterreich, Tirol, Vorarlberg, Kärnten, Wien: in den gelesenen Bestimmungen keine solche Abgabe; weitere Gesetze (Abgabengesetze der Länder, Grundsteuer) wurden nicht durchsucht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Raumordnung.Mobilisierung

open Grundlagen

/-- Die Mobilisierungsabgabe des Landes (Salzburg § 77b, Burgenland § 24a, Steiermark § 36); `none`: in den gelesenen Bestimmungen keine. -/
inductive Abgabe
  | infrastrukturBereitstellung
  | baulandmobilisierung
  | raumordnungsabgabe
  deriving DecidableEq, Repr

/-- Welche Abgabe das Land kennt. -/
def abgabeVon : Bundesland → Option Abgabe
  | .salzburg => some .infrastrukturBereitstellung
  | .burgenland => some .baulandmobilisierung
  | .steiermark => some .raumordnungsabgabe
  | .wien | .niederoesterreich | .oberoesterreich | .tirol | .vorarlberg | .kaernten => none

/-- Warum keine Abgabe anfällt. -/
inductive Grund
  /-- Befreite Person (Salzburg § 77b Abs 3, Burgenland § 24a Abs 4) oder, im Burgenland, Ausnahme nach Abs 2 Z 4 bis 10, die der Sachverhalt geltend macht. -/
  | befreit
  /-- Befristetes Bauland (Salzburg § 77b Abs 2 „unbefristete“, Burgenland § 24a Abs 2 Z 3). -/
  | befristet
  /-- Die Fünfjahresfrist seit der Widmung ist noch nicht abgelaufen. -/
  | fristNichtAbgelaufen
  /-- In keinem Monat des Jahres ohne Bebauungsbeginn beziehungsweise ohne Ausnahmetatbestand (Bemessungsgrundlage null), oder, in der Steiermark, Rohbau fertig. -/
  | bebaut
  /-- Salzburg: Nach Abzug des Eigenbedarfs höchstens 500 m². -/
  | unterGrenze
  /-- Burgenland: kein Baulandgrundstück im Sinn des § 24a Abs 12 (unter 300 m² oder Kriterien nicht erfüllt). -/
  | keinBaulandgrundstueck
  /-- Burgenland: Ausnahme Z 9 (unter 45 Jahre, Fläche bis zur Grenze). -/
  | ausnahmeZ9
  /-- Steiermark: Die Gemeinde hat bei der Fristsetzung die entschädigungslose Rückwidmung festgelegt (Abs 3 Z 2), nicht die Abgabe. -/
  | rueckwidmungFestgelegt
  /-- Steiermark: Die Bebauungsfrist ist nicht fruchtlos abgelaufen. -/
  | keineFristVerstrichen
  deriving DecidableEq, Repr

/-- Ergebnis der Berechnung: ein Typ, kein Bool und keine bloße Zahl. -/
inductive Ergebnis
  /-- Keine Abgabe, mit Grund. -/
  | keinGegenstand (grund : Grund)
  /-- Die Abgabe für das Kalenderjahr in Cent, fällig. -/
  | betrag (cent : Nat)
  /-- Steiermark § 36 Abs 6: Der Betrag entsteht, ist aber erst bei Verkauf oder Rohbau fällig. -/
  | nochNichtFaellig (cent : Nat)
  deriving DecidableEq, Repr

/-- Salzburg: Tarif nach der Lage der Gemeinde (§ 77b Abs 5 Z 1 bis 4). -/
inductive Tarif
  | t1 | t2 | t3 | t4
  deriving DecidableEq, Repr

/-- Der Betrag je Stufe in Euro (Tarif 1: 1.400, Tarif 2: 1.260, Tarif 3: 1.120, Tarif 4: 860). -/
def stufeEuro : Tarif → Nat
  | .t1 => 1400 | .t2 => 1260 | .t3 => 1120 | .t4 => 860

/-- Salzburg § 77b Abs 5: Jahresbetrag in Euro für die Fläche (nach Abzug des Eigenbedarfs, ganze m²): bis 500 m² nichts, bis 1.000 m² eine Stufe, dann je weitere angefangene 700 m² eine Stufe mehr (1.001 bis 1.700: zwei Stufen, und so weiter). -/
def sbgJahresbetragEuro (t : Tarif) (flaecheM2 : Nat) : Nat :=
  if flaecheM2 ≤ 500 then 0
  else if flaecheM2 ≤ 1000 then stufeEuro t
  else stufeEuro t * (1 + (flaecheM2 - 1000 + 699) / 700)

/-- Burgenland § 24a Abs 6: Prozentsatz in Promille (0,5 % = 5, 1 % = 10, 1,5 % = 15, 1,8 % = 18, 2 % = 20, 2,5 % = 25). -/
def bgldPromille (flaecheM2 : Nat) : Nat :=
  if flaecheM2 ≤ 800 then 5
  else if flaecheM2 ≤ 1000 then 10
  else if flaecheM2 ≤ 1200 then 15
  else if flaecheM2 ≤ 1400 then 18
  else if flaecheM2 ≤ 1600 then 20
  else 25

/-- Steiermark § 36 Abs 4 Z 1: 2 % von Preis (Cent je m²) mal Fläche (m²), abgerundet auf Cent. -/
def stmkJahresbetrag (preisCent flaecheM2 : Nat) : Nat := preisCent * flaecheM2 * 2 / 100

/-- Der anzuwendende Quadratmeterpreis im Burgenland: der Verordnungspreis, oder der Durchschnitt der Statistik Austria der letzten fünf Jahre, wenn dieser niedriger ist (§ 24a Abs 5 letzter Satz). -/
def bgldPreis (verordnungCent : Nat) (statistikCent : Option Nat) : Nat :=
  match statistikCent with
  | some s => min verordnungCent s
  | none => verordnungCent

/-- Sachverhalt Salzburg (§ 77b). -/
structure Sbg where
  /-- Tarif der Gemeinde. -/
  tarif : Tarif
  /-- Fläche des Baulandgrundstücks in m² (bei teilbebauten Grundstücken die unverbaute, selbständig bebaubare Teilfläche ohne Zugehörflächen; Eingabe, siehe Annahme 5 im Dateikopf). -/
  flaeche : Nat
  /-- Abzuziehende Fläche für den Eigenbedarf (§ 77b Abs 4; Eingabe, 0: kein Eigenbedarf). -/
  eigenbedarf : Nat
  /-- Volle Monate seit der Ausweisung als Bauland, ohne die nach Abs 2 Z 1 bis 4 nicht einzurechnenden Zeiten. -/
  monateSeitWidmung : Nat
  /-- Volle Monate des Kalenderjahres, in denen mit einer widmungsgemäßen Bebauung noch nicht begonnen war, ohne die Monate, in denen die Abgabepflicht nach Abs 2 Z 1 bis 4 entfällt (Bausperre, Kennzeichnung, Vereinbarung, fehlender Bebauungsplan; Eingabe, höchstens 12). -/
  monateUnbebaut : Nat
  /-- Befristete Baulandwidmung. -/
  befristet : Bool
  /-- Befreit (Gemeinde, Baulandsicherungsgesellschaft, gemeinnützige Bauvereinigung, Rückwidmungsansuchen). -/
  befreit : Bool
  deriving DecidableEq, Repr

/-- Sachverhalt Burgenland (§ 24a). -/
structure Bgld where
  /-- Fläche des Baulandgrundstücks in m². -/
  flaeche : Nat
  /-- Die Kriterien des Abs 12 Z 1, 2, 4 (Breite, Tiefe, Erschließung) sind erfüllt. -/
  kriterien : Bool
  /-- Quadratmeterpreis nach der Verordnung zu § 24b Abs 5 in Cent (Eingabe). -/
  preisCent : Nat
  /-- Durchschnittspreis der Statistik Austria der letzten fünf Jahre in Cent, falls bekannt. -/
  statistikCent : Option Nat
  /-- Volle Monate seit der Festlegung der aktuellen Widmung. -/
  monateSeitWidmung : Nat
  /-- Volle Monate des Kalenderjahres ohne Ausnahmetatbestand nach Abs 2 Z 1 bis 8 (höchstens 12). -/
  monateOhneAusnahme : Nat
  /-- Befristete Baulandwidmung. -/
  befristet : Bool
  /-- Abgabenschuldner ist befreit (Abs 4: Gemeinde, Land, Bund, Körperschaften öffentlichen Rechts). -/
  befreit : Bool
  /-- Der Eigentümer hat das 45. Lebensjahr noch nicht vollendet (Abs 2 Z 9 lit. a). -/
  unter45 : Bool
  /-- Das Bauland gehört zu den Kategorien § 33 Abs 3 Z 4, 5 oder 7 (Grenze 10.000 statt 2.300 m²). -/
  grosseKategorie : Bool
  deriving DecidableEq, Repr

/-- Sachverhalt Steiermark (§ 36). -/
structure Stmk where
  /-- Zu mobilisierende Grundstücksfläche in m². -/
  flaeche : Nat
  /-- Baugrundstückspreis je m² der Statistik Austria in Cent. -/
  preisCent : Nat
  /-- Die Bebauungsfrist ist fruchtlos abgelaufen. -/
  fristAbgelaufen : Bool
  /-- Festgelegt wurde die Raumordnungsabgabe (Abs 3 Z 1), nicht die Rückwidmung (Z 2). -/
  abgabeFestgelegt : Bool
  /-- Der Rohbau eines bewilligten Gebäudes ist fertig. -/
  rohbauFertig : Bool
  /-- Land- oder forstwirtschaftliche Nutzung nach Abs 6 (eigenbewirtschaftet oder an die Hoflage angrenzend, Eigentümer hat die Baulandausweisung nicht angeregt). -/
  landwirtschaft : Bool
  deriving DecidableEq, Repr

/-- Der Sachverhalt je Land. -/
inductive Fall
  | salzburg (s : Sbg)
  | burgenland (b : Bgld)
  | steiermark (s : Stmk)
  deriving DecidableEq, Repr

/-- Das Land des Sachverhalts. -/
def Fall.land : Fall → Bundesland
  | .salzburg _ => .salzburg
  | .burgenland _ => .burgenland
  | .steiermark _ => .steiermark

/-- Salzburg § 77b: Betrag für das Kalenderjahr. Befreit, befristet, Frist nicht abgelaufen, bebaut, unter der Grenze: kein Gegenstand; sonst Jahresbetrag mal Monate durch zwölf (abgerundet, in Cent). -/
def sbg (s : Sbg) : Ergebnis :=
  if s.befreit then .keinGegenstand .befreit
  else if s.befristet then .keinGegenstand .befristet
  else if s.monateSeitWidmung ≤ 60 then .keinGegenstand .fristNichtAbgelaufen
  else if s.monateUnbebaut = 0 then .keinGegenstand .bebaut
  else if sbgJahresbetragEuro s.tarif (s.flaeche - s.eigenbedarf) = 0 then .keinGegenstand .unterGrenze
  else .betrag (sbgJahresbetragEuro s.tarif (s.flaeche - s.eigenbedarf) * 100 * min s.monateUnbebaut 12 / 12)

/-- Burgenland § 24a: Betrag für das Kalenderjahr. -/
def bgld (b : Bgld) : Ergebnis :=
  if b.befreit then .keinGegenstand .befreit
  else if b.befristet then .keinGegenstand .befristet
  else if b.flaeche < 300 ∨ b.kriterien = false then .keinGegenstand .keinBaulandgrundstueck
  else if b.monateSeitWidmung ≤ 60 then .keinGegenstand .fristNichtAbgelaufen
  else if b.unter45 = true ∧ b.flaeche ≤ (if b.grosseKategorie then 10000 else 2300) then
    .keinGegenstand .ausnahmeZ9
  else if b.monateOhneAusnahme = 0 then .keinGegenstand .bebaut
  else .betrag (b.flaeche * bgldPreis b.preisCent b.statistikCent * bgldPromille b.flaeche *
      min b.monateOhneAusnahme 12 / 12000)

/-- Steiermark § 36: Jahresbetrag, wenn die Bebauungsfrist fruchtlos abgelaufen und die Abgabe festgelegt ist und noch kein Rohbau steht; in der Land- und Forstwirtschaft nicht fällig. -/
def stmk (s : Stmk) : Ergebnis :=
  if s.fristAbgelaufen = false then .keinGegenstand .keineFristVerstrichen
  else if s.abgabeFestgelegt = false then .keinGegenstand .rueckwidmungFestgelegt
  else if s.rohbauFertig then .keinGegenstand .bebaut
  else if s.landwirtschaft then .nochNichtFaellig (stmkJahresbetrag s.preisCent s.flaeche)
  else .betrag (stmkJahresbetrag s.preisCent s.flaeche)

/-- Die Berechnung der Abgabe für das Kalenderjahr aus dem Sachverhalt. -/
def berechne : Fall → Ergebnis
  | .salzburg s => sbg s
  | .burgenland b => bgld b
  | .steiermark s => stmk s

/-- Befund: Nur Salzburg, das Burgenland und die Steiermark haben eine Abgabe für unbebautes Bauland (in den gelesenen Bestimmungen). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem nur_drei_laender (land : Bundesland) :
    (abgabeVon land).isSome = true ↔ (land = .salzburg ∨ land = .burgenland ∨ land = .steiermark) := by
  cases land <;> decide

/-- Befund: Die Tabelle des § 77b Abs 5 an den Stufengrenzen (Euro je Jahr). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem sbg_tarif_tabelle :
    sbgJahresbetragEuro .t1 500 = 0 ∧ sbgJahresbetragEuro .t1 501 = 1400 ∧ sbgJahresbetragEuro .t1 1000 = 1400 ∧
    sbgJahresbetragEuro .t1 1001 = 2800 ∧ sbgJahresbetragEuro .t1 1700 = 2800 ∧
    sbgJahresbetragEuro .t1 1701 = 4200 ∧ sbgJahresbetragEuro .t1 2400 = 4200 ∧
    sbgJahresbetragEuro .t1 2401 = 5600 ∧ sbgJahresbetragEuro .t1 3100 = 5600 ∧
    sbgJahresbetragEuro .t1 3101 = 7000 ∧ sbgJahresbetragEuro .t1 3800 = 7000 ∧ sbgJahresbetragEuro .t1 3801 = 8400 ∧
    sbgJahresbetragEuro .t2 1001 = 2520 ∧ sbgJahresbetragEuro .t2 2401 = 5040 ∧
    sbgJahresbetragEuro .t3 1701 = 3360 ∧ sbgJahresbetragEuro .t3 3101 = 5600 ∧
    sbgJahresbetragEuro .t4 501 = 860 ∧ sbgJahresbetragEuro .t4 1001 = 1720 ∧
    sbgJahresbetragEuro .t4 1701 = 2580 ∧ sbgJahresbetragEuro .t4 2401 = 3440 := by
  decide

/-- Befund: Je größer die Fläche, desto höher (nie niedriger) der Salzburger Jahresbetrag. -/
theorem sbg_monoton (t : Tarif) {f g : Nat} (h : f ≤ g) :
    sbgJahresbetragEuro t f ≤ sbgJahresbetragEuro t g := by
  have key : ∀ f, sbgJahresbetragEuro t f = stufeEuro t *
      (if f ≤ 500 then 0 else if f ≤ 1000 then 1 else 1 + (f - 1000 + 699) / 700) := by
    intro f
    unfold sbgJahresbetragEuro
    by_cases h1 : f ≤ 500
    · simp [h1]
    · by_cases h2 : f ≤ 1000
      · simp [h1, h2]
      · simp [h1, h2]
  rw [key f, key g]
  apply Nat.mul_le_mul_left
  repeat' split
  all_goals omega

/-- Befund: Bis 500 m² nach Abzug des Eigenbedarfs fällt in Salzburg keine Abgabe an; ab 501 m² im Tarif 4 mindestens 860 Euro im Jahr. -/
theorem sbg_unter_grenze (t : Tarif) (f : Nat) (h : f ≤ 500) : sbgJahresbetragEuro t f = 0 := by
  simp [sbgJahresbetragEuro, h]

/-- Befund: Ab 501 m² beträgt der Salzburger Jahresbetrag in jedem Tarif mindestens 860 Euro (der niedrigste Tarif 4 mit 860 Euro für die erste Stufe). -/
theorem sbg_mindestbetrag (t : Tarif) (f : Nat) (h : 501 ≤ f) : 860 ≤ sbgJahresbetragEuro t f := by
  have hu : 860 ≤ stufeEuro t := by cases t <;> decide
  unfold sbgJahresbetragEuro
  split
  · omega
  · split
    · exact hu
    · exact Nat.le_trans hu (Nat.le_mul_of_pos_right _ (by omega))

/-- Befund: Befristetes Bauland löst in Salzburg keine Abgabe aus (`Grund.befristet`; VwGH Ro 2025/13/0042, Rechtssatz 4). -/
theorem sbg_befristet (s : Sbg) (h : s.befreit = false) (hb : s.befristet = true) :
    sbg s = .keinGegenstand .befristet := by
  simp [sbg, h, hb]

/-- Befund: Befristetes Bauland löst im Burgenland keine Abgabe aus (§ 24a Abs 2 Z 3). -/
theorem bgld_befristet (b : Bgld) (h : b.befreit = false) (hb : b.befristet = true) :
    bgld b = .keinGegenstand .befristet := by
  simp [bgld, h, hb]

/-- Befund: Befreite zahlen in Salzburg und im Burgenland nie. -/
theorem befreit_nie_abgabe (s : Sbg) (b : Bgld) (hs : s.befreit = true) (hb : b.befreit = true) :
    sbg s = .keinGegenstand .befreit ∧ bgld b = .keinGegenstand .befreit := by
  simp [sbg, bgld, hs, hb]

/-- Befund: Burgenland, Tabelle des Abs 6 an den Grenzen (Promille). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem bgld_promille_tabelle :
    bgldPromille 800 = 5 ∧ bgldPromille 801 = 10 ∧ bgldPromille 1000 = 10 ∧ bgldPromille 1001 = 15 ∧
    bgldPromille 1200 = 15 ∧ bgldPromille 1201 = 18 ∧ bgldPromille 1400 = 18 ∧ bgldPromille 1401 = 20 ∧
    bgldPromille 1600 = 20 ∧ bgldPromille 1601 = 25 := by
  decide

/-- Befund: Der Burgenländische Prozentsatz steigt mit der Fläche (nie niedriger). -/
theorem bgld_promille_monoton {f g : Nat} (h : f ≤ g) : bgldPromille f ≤ bgldPromille g := by
  unfold bgldPromille
  repeat' split
  all_goals omega

/-- Befund: Der anzuwendende Preis im Burgenland ist nie höher als der Verordnungspreis. -/
theorem bgld_preis_hoechstens_verordnung (v : Nat) (s : Option Nat) : bgldPreis v s ≤ v := by
  cases s <;> simp [bgldPreis, Nat.min_le_left]

/-- Befund: Burgenland, Ausnahme Z 9: Wer unter 45 ist, zahlt für ein Grundstück bis 2.300 m² (großes Bauland: 10.000 m²) nichts, wenn die Voraussetzungen des Abs 2 und 12 sonst vorliegen. (Für größere Grundstücke rechnet das Modell die ganze Fläche als abgabepflichtig; die Erläuterungen zum Gesetzesbeschluss sprechen für einen Freibetrag, siehe Lesart Z 9 im Kopf.) -/
theorem bgld_ausnahme_z9 (b : Bgld) (h1 : b.befreit = false) (h2 : b.befristet = false) (h3 : 300 ≤ b.flaeche)
    (h4 : b.kriterien = true) (h5 : 60 < b.monateSeitWidmung) (h6 : b.unter45 = true)
    (h7 : b.flaeche ≤ (if b.grosseKategorie then 10000 else 2300)) :
    bgld b = .keinGegenstand .ausnahmeZ9 := by
  have h3' : ¬ b.flaeche < 300 := by omega
  have h5' : ¬ b.monateSeitWidmung ≤ 60 := by omega
  simp [bgld, h1, h2, h3', h4, h5', h6, h7]

/-- Befund: Steiermark: In der Land- und Forstwirtschaft entsteht derselbe Betrag, ist aber `nochNichtFaellig`. -/
theorem stmk_landwirtschaft_nicht_faellig (s : Stmk) (h1 : s.fristAbgelaufen = true) (h2 : s.abgabeFestgelegt = true)
    (h3 : s.rohbauFertig = false) (h4 : s.landwirtschaft = true) :
    stmk s = .nochNichtFaellig (stmkJahresbetrag s.preisCent s.flaeche) ∧
      stmk { s with landwirtschaft := false } = .betrag (stmkJahresbetrag s.preisCent s.flaeche) := by
  simp [stmk, h1, h2, h3, h4]

/-- Befund: Die Steiermärkische Abgabe ist 2 % des Grundstückswertes: bei 1.000 m² zu 200 Euro je m² (20.000 Cent) sind es 4.000 Euro im Jahr (400.000 Cent). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem stmk_zwei_prozent : stmkJahresbetrag 20000 1000 = 400000 := by decide

/-- Beispiele für alle Ausgänge von `sbg` (Nicht-Leerheit): Tarif 3, 1.500 m² Bauland, 70 Monate seit der Widmung, 12 Monate unbebaut: Jahresbetrag 2.240 Euro; ein Eigenbedarf von 600 m² lässt 900 m² (1.120 Euro); 6 Monate anteilig 1.120 Euro. -/
theorem sbg_beispiele :
    sbg ⟨.t3, 1500, 0, 70, 12, false, false⟩ = .betrag 224000 ∧
    sbg ⟨.t3, 1500, 600, 70, 12, false, false⟩ = .betrag 112000 ∧
    sbg ⟨.t3, 1500, 600, 70, 6, false, false⟩ = .betrag 56000 ∧
    sbg ⟨.t3, 1500, 0, 70, 12, true, false⟩ = .keinGegenstand .befristet ∧
    sbg ⟨.t3, 1500, 0, 70, 12, false, true⟩ = .keinGegenstand .befreit ∧
    sbg ⟨.t3, 1500, 0, 60, 12, false, false⟩ = .keinGegenstand .fristNichtAbgelaufen ∧
    sbg ⟨.t3, 1500, 0, 70, 0, false, false⟩ = .keinGegenstand .bebaut ∧
    sbg ⟨.t3, 600, 200, 70, 12, false, false⟩ = .keinGegenstand .unterGrenze := by
  decide

/-- Beispiele für alle Ausgänge von `bgld` (Nicht-Leerheit): 1.500 m², Preis 100 Euro je m² (10.000 Cent), 12 Monate: 2 % von 150.000 Euro = 3.000 Euro; 9 Monate: 2.250 Euro; Statistik Austria niedriger (80 Euro): 2.400 Euro; ein Eigentümer unter 45 ist bis 2.300 m² ausgenommen. -/
theorem bgld_beispiele :
    bgld ⟨1500, true, 10000, none, 70, 12, false, false, false, false⟩ = .betrag 300000 ∧
    bgld ⟨1500, true, 10000, none, 70, 9, false, false, false, false⟩ = .betrag 225000 ∧
    bgld ⟨1500, true, 10000, some 8000, 70, 12, false, false, false, false⟩ = .betrag 240000 ∧
    bgld ⟨1500, true, 10000, none, 70, 12, false, false, true, false⟩ = .keinGegenstand .ausnahmeZ9 ∧
    bgld ⟨2500, true, 10000, none, 70, 12, false, false, true, false⟩ = .betrag 625000 ∧
    bgld ⟨2500, true, 10000, none, 70, 12, false, false, true, true⟩ = .keinGegenstand .ausnahmeZ9 ∧
    bgld ⟨1500, true, 10000, none, 70, 12, true, false, false, false⟩ = .keinGegenstand .befristet ∧
    bgld ⟨1500, true, 10000, none, 70, 12, false, true, false, false⟩ = .keinGegenstand .befreit ∧
    bgld ⟨250, true, 10000, none, 70, 12, false, false, false, false⟩ = .keinGegenstand .keinBaulandgrundstueck ∧
    bgld ⟨1500, true, 10000, none, 60, 12, false, false, false, false⟩ = .keinGegenstand .fristNichtAbgelaufen ∧
    bgld ⟨1500, true, 10000, none, 70, 0, false, false, false, false⟩ = .keinGegenstand .bebaut := by
  decide

/-- Beispiele für alle Ausgänge von `stmk` (Nicht-Leerheit): 1.200 m², 180 Euro je m² (18.000 Cent): 2 % von 216.000 Euro = 4.320 Euro im Jahr. -/
theorem stmk_beispiele :
    stmk ⟨1200, 18000, true, true, false, false⟩ = .betrag 432000 ∧
    stmk ⟨1200, 18000, true, true, false, true⟩ = .nochNichtFaellig 432000 ∧
    stmk ⟨1200, 18000, true, true, true, false⟩ = .keinGegenstand .bebaut ∧
    stmk ⟨1200, 18000, true, false, false, false⟩ = .keinGegenstand .rueckwidmungFestgelegt ∧
    stmk ⟨1200, 18000, false, true, false, false⟩ = .keinGegenstand .keineFristVerstrichen := by
  decide

end AustrianLawLean.Raumordnung.Mobilisierung
