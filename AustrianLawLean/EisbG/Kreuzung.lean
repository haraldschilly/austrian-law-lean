import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EisbG.Genehmigung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Eisenbahnkreuzungen: Kosten, Auflassung und Sicherungsart (§§ 48, 49 EisbG; §§ 3, 32, 35, 37, 38, 39 EisbKrV 2012)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Eisenbahngesetz 1957 (EisbG), Gesetzesnummer 10011302: § 48
(`NOR40263679`), § 49 (`NOR40117172`). Eisenbahnkreuzungsverordnung 2012 (EisbKrV 2012, Verordnung auf Grund des § 49 EisbG),
Gesetzesnummer 20007888: § 3 (`NOR40140447`), § 32 (`NOR40140476`), § 35 (`NOR40140479`), § 37 (`NOR40140481`), § 38
(`NOR40140482`), § 39 (`NOR40280413`, Fassung ab 5. August 2026). Eine künftige Fassung dieser Bestimmungen (Kundmachung nach dem
9. Dezember 2026, Inkrafttreten ab 1. Jänner 2027) hat das RIS am 10. Dezember 2026 nicht ausgewiesen (Abfrage mit
Fassungsdatum 1. Juni 2027: dieselben Dokumentnummern, auch für die EisbKrV).

Zitate:
* **§ 48 Abs 1 EisbG** (Auszug): „Die Behörde hat auf Antrag eines zum Bau und zum Betrieb von Haupt-, Neben-, Anschluss- oder Materialbahnen
  mit beschränkt-öffentlichem Verkehr berechtigten Eisenbahnunternehmens oder eines Trägers der Straßenbaulast anzuordnen: 1. an einer
  bestehenden Kreuzung zwischen einer Haupt-, Neben-, Anschluss- oder Materialbahn mit beschränkt-öffentlichem Verkehr einerseits und einer
  Straße mit öffentlichem Verkehr andererseits die bauliche Umgestaltung der Verkehrswege, wenn dies zur besseren Abwicklung des sich
  kreuzenden Verkehrs erforderlich und den Verkehrsträgern (Eisenbahnunternehmen und Träger der Straßenbaulast) wirtschaftlich zumutbar ist;
  […] Für die Durchführung der Anordnung ist eine Frist von mindestens zwei Jahren zu setzen. Die Behörde kann diese Frist auf rechtzeitig
  gestellten Antrag verlängern“.
* **§ 48 Abs 2 EisbG:** „Sofern kein Einvernehmen über die Regelung der Kostentragung zwischen dem Eisenbahnunternehmen und dem Träger der
  Straßenbaulast erzielt wird, sind die Kosten für die bauliche Umgestaltung der bestehenden Kreuzung, für die im Zusammenhang mit der
  Auflassung schienengleicher Eisenbahnübergänge allenfalls erforderliche Umgestaltung des Wegenetzes oder allenfalls erforderliche
  Durchführung sonstiger Ersatzmaßnahmen, deren künftige Erhaltung und Inbetriebhaltung je zur Hälfte vom Eisenbahnunternehmen und dem
  Träger der Straßenbaulast zu tragen. Die Kosten für die im Zusammenhang mit der Auflassung eines schienengleichen Eisenbahnüberganges
  erforderlichen Abtragungen und allenfalls erforderlichen Absperrungen beiderseits der Eisenbahn sind zur Gänze vom Eisenbahnunternehmen zu
  tragen.“
* **§ 48 Abs 3 EisbG** (Auszug): „Falls es das Eisenbahnunternehmen oder der Träger der Straßenbaulast beantragen, hat die Behörde ohne
  Berücksichtigung der im Abs. 2 festgelegten Kostentragungsregelung zu entscheiden, […] Eine derartige Antragstellung ist nur innerhalb einer
  Frist von drei Jahren ab Rechtskraft einer Anordnung nach Abs. 1 zulässig. Bis zur rechtskräftigen Entscheidung über die vom
  Eisenbahnunternehmen und vom Träger der Straßenbaulast zu tragenden Kosten gilt die im Abs. 2 festgelegte Kostentragungsregelung.“
* **§ 49 Abs 2 EisbG:** „Über die im Einzelfall zur Anwendung kommende Sicherung hat die Behörde nach Maßgabe der örtlichen Verhältnisse und
  Verkehrserfordernisse zu entscheiden, wobei die Bestimmungen des § 48 Abs. 2 bis 4 mit der Maßgabe sinngemäß anzuwenden sind, dass die
  Kosten der Sicherungseinrichtungen für Materialbahnen, ausgenommen solche mit beschränkt-öffentlichem Verkehr, vom Eisenbahnunternehmen
  alleine zu tragen sind, sofern nicht eine andere Vereinbarung besteht oder getroffen wird.“
* **§ 3 EisbKrV 2012:** „Das Eisenbahnunternehmen hat Eisenbahnkreuzungen nach Maßgabe dieser Verordnung unabhängig davon, in welchem Ausmaß
  das Eisenbahnunternehmen und der Träger der Straßenbaulast die hieraus erwachsenden Kosten zu tragen haben, zu sichern.“
* **§ 35 Abs 1 EisbKrV 2012:** „Eine Eisenbahnkreuzung kann durch Gewährleisten des erforderlichen Sichtraumes gesichert werden, wenn 1. die
  örtlich zulässige Geschwindigkeit auf der Bahn im Bereich der Eisenbahnkreuzung nicht mehr als 80 km/h beträgt und 2. der Abstand des
  erforderlichen Sichtpunktes vom Kreuzungspunkt höchstens 400 m beträgt und der Sichtraum im erforderlichen Ausmaß vorhanden ist und 3. der
  erforderliche Sichtraum nicht durch stehende oder sich bewegende Schienenfahrzeuge eingeschränkt wird und 4. nicht mehr als ein
  Fahrstreifen für jede Fahrtrichtung der Straße vorhanden ist und 5. durchschnittlich auf der Straße täglich nicht mehr als 3000
  Kraftfahrzeuge innerhalb von 24 Stunden verkehren und 6. dem die Leichtigkeit, Flüssigkeit und Sicherheit des Verkehrs auf der Straße, die
  Beschaffenheit des sich kreuzenden Verkehrs oder die örtlichen Verhältnisse nicht entgegenstehen.“
* **§ 37 EisbKrV 2012:** „Eine Eisenbahnkreuzung kann durch Lichtzeichen gesichert werden, wenn 1. die örtlich zulässige Geschwindigkeit auf
  der Bahn im Bereich der Eisenbahnkreuzung nicht mehr als 140 km/h beträgt, 2. die Zeit zwischen dem Einschalten der Lichtzeichen und dem
  Eintreffen des Schienenfahrzeuges auf der Eisenbahnkreuzung in der Regel nicht mehr als 60 Sekunden beträgt und 3. dem die Leichtigkeit,
  Flüssigkeit und Sicherheit des Verkehrs auf der Straße, die Beschaffenheit des sich kreuzenden Verkehrs oder die örtlichen Verhältnisse
  nicht entgegenstehen.“
* **§ 38 EisbKrV 2012:** „(1) Eine Eisenbahnkreuzung ist durch Lichtzeichen mit Schranken zu sichern, wenn 1. die Eisenbahnkreuzung nicht durch
  Lichtzeichen allein gemäß § 37 gesichert werden kann oder 2. die örtlich zulässige Geschwindigkeit auf der Bahn im Bereich der
  Eisenbahnkreuzung mehr als 140 km/h, jedoch nicht mehr als 160 km/h, beträgt. (2) Die Schranken können als Halbschranken ausgeführt werden,
  wenn die in § 32 normierten Voraussetzungen vorliegen und die Zeit zwischen dem Einschalten der Lichtzeichen und dem Eintreffen des
  Schienenfahrzeuges auf der Eisenbahnkreuzung in der Regel nicht mehr als 120 Sekunden beträgt. (3) In allen anderen Fällen sind die
  Schranken als zwei- oder mehrteilige Vollschranken auszuführen.“
* **§ 32 Abs 1 EisbKrV 2012** (Auszug): „Für Halbschranken ist in der Regel eine Mindestbreite der Fahrbahn von mehr als 5,8 m erforderlich.“
* **§ 32 Abs 2 EisbKrV 2012** (Auszug): „[…] dürfen Halbschranken auch bei einer Mindestbreite der Fahrbahn von 5,2 m, die auf einer Länge von
  jeweils 30 m vor und nach der Eisenbahnkreuzung gegeben sein muss, errichtet werden.“
* **§ 39 Abs 1 EisbKrV 2012:** „Eine Eisenbahnkreuzung kann durch Bewachung gesichert werden, wenn 1. die örtlich zulässige Geschwindigkeit auf
  der Bahn im Bereich der Eisenbahnkreuzung nicht mehr als 80 km/h beträgt, 2. über die Eisenbahnkreuzung im Regelfall innerhalb von 24
  Stunden nicht mehr als 20 Zug- und Nebenfahrten stattfinden und 3. dem die Leichtigkeit, Flüssigkeit und Sicherheit des Verkehrs auf der
  Straße, die Beschaffenheit des sich kreuzenden Verkehrs oder die örtlichen Verhältnisse nicht entgegenstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N`. Treffer: § 48 VwGH 194, VfGH 7, Justiz 1; § 49 VwGH 126, VfGH 4, Justiz 0. Beim VwGH wurden je Norm die 100 neuesten
Rechtssätze im Anfang durchgesehen (ab 2020), engere Abfragen je Absatz brachten 191 bzw. 125 verschiedene Dokumente; die älteren wurden nicht gelesen. Die VfGH- und OGH-Treffer sind unten genannt oder abgewiesen.
* **VwGH Ra 2024/03/0114** (Auflassung, § 48 Abs 1 Z 2): Entspricht das verbleibende Wegenetz den Verkehrserfordernissen, ist die Auflassung anzuordnen, ohne die wirtschaftliche Zumutbarkeit zu prüfen; diese zählt nur für Umgestaltung
  oder Ersatzmaßnahmen (`Anordnungsfall.zumutbarkeit`).
* **VwGH Ro 2020/03/0044** (§ 48 Abs 2, 3): Treffen Straßen mehrerer Träger der Straßenbaulast zusammen, sind alle in die Kostenaufteilung einzubeziehen; Straßenbaulast ist die Baulast im engeren Sinn, nicht die Erhaltung.
* **VfGH G 179/2019** (§§ 48 Abs 2 bis 4, 49 Abs 2, Antrag abgewiesen) und **E 3506/2023:** Der Träger der Straßenbaulast muss die Anordnung der Sicherung schon dem Grunde nach bekämpfen können. **G 223/2023** (§ 48 Abs 1 Z 2, abgewiesen).
  Nicht übernommen: A4/2016, KI1/2015, KI3/2015, F1/2013 (Verfahren und Kostenersatz); OGH (1 Treffer zu § 48, Kostenentscheidung nach Selbstausführung, alte Fassung).
* **VwGH Ra 2024/03/0114** (ECLI:AT:VWGH:2026:RA2024030114.L03, Stammrechtssatz), im Wortlaut: »Ist im Fall der Auflassung einer
  Eisenbahnkreuzung keine Umgestaltung des Wegenetzes oder sonstige Ersatzmaßnahme erforderlich, sondern erschöpfen sich die zu treffenden
  Maßnahmen in den im Zusammenhang mit der Auflassung erforderlichen Abtragungen und Absperrungen, so sind diese Kosten gemäß § 48 Abs. 2
  EisenbahnG 1957 zur Gänze vom Eisenbahnunternehmen und nicht (auch nur teilweise) vom Träger der Straßenbaulast zu tragen«. Das Modell
  trägt Abtragungen und Absperrungen getrennt (`Massnahme.abtragungAbsperrung`).
* **VwGH Ro 2025/03/0007** (ECLI:AT:VWGH:2025:RO2025030007.J01), im Wortlaut: »Folglich erstreckt sich die sinngemäße Anwendung weder auf
  die im vorletzten Satz des § 48 Abs. 1 EisbG geregelte Bestimmung einer Frist für die Durchführung der baulichen Umgestaltung bzw.
  Auflassung noch auf den - mit BGBl. I Nr. 115/2024 angefügten - letzten Satz dieser Regelung«. Die Mindestfrist von zwei Jahren
  (`durchfuehrungsfristZulaessig`) gilt deshalb nur für die Anordnung nach § 48 Abs 1, nicht für die Sicherung nach § 49 Abs 2.
* **VwGH Ra 2024/03/0069** (ECLI:AT:VWGH:2026:RA2024030069.L02), im Wortlaut: »Für die Bestimmung des Trägers der Straßenbaulast kommt es nicht
  auf die Eigentumsverhältnisse an den Grundstücken, sondern vorrangig auf gesetzliche oder vertragliche Verpflichtungen zum (Um-)Bau der durch
  die Sicherungsentscheidung betroffenen Straßen an«. Wer Träger der Straßenbaulast ist, ist im Modell kein Rechenwert, sondern gehört zur
  Zuordnung der Anteile (`Anteile.strasse`).
* **VwGH Ra 2024/03/0126** (ECLI:AT:VWGH:2026:RA2024030126.L02), im Wortlaut: »Die Entscheidung über die zur Anwendung kommende Sicherung
  einer Eisenbahnkreuzung ist einerseits nach Maßgabe der §§ 35 bis 39 EisbKrV (vgl. dazu den 6. Abschnitt der EisbKrV: "Zulässigkeit der
  Sicherungsarten") und andererseits nach Maßgabe der örtlichen Verhältnisse und Verkehrserfordernisse zu treffen.« Die Zulässigkeitsprüfungen
  des Modells (`sichtraumZulaessig`, `lichtzeichenZulaessig`, `schrankenPflicht`, `bewachungZulaessig`) sind nur der erste Teil dieser Entscheidung;
  die Wertung nach den örtlichen Verhältnissen steckt im Parameter `Lage.entgegensteht`.
* **VwGH Ra 2024/03/0085** (ECLI:AT:VWGH:2025:RA2024030085.L01), im Wortlaut: »Entscheidet die Behörde gemäß § 49 Abs. 2 EisbG über die im
  Einzelfall zur Anwendung kommende Sicherung, sind die Bestimmungen des § 48 Abs. 2 bis 4 EisbG sinngemäß anzuwenden.« Das trägt die Kostenteilung
  bei der Sicherung (`sicherungskostenNachEntscheidung`).
* **VwGH Ro 2021/03/0016** (ECLI:AT:VWGH:2022:RO2021030016.J02), im Wortlaut: »Kommt es nicht zu der entsprechend § 48 Abs. 2 erster Halbsatz
  EisenbahnG 1957 im Vordergrund stehenden einvernehmlichen Regelung der Kostenfrage und will sich einer der beteiligten Verkehrsträger nicht mit
  der subsidiären gesetzlichen Regelung des § 48 Abs. 2 zweiter Halbsatz EisenbahnG 1957 "begnügen", die eine Kostenaufteilung je zur Hälfte vorsieht,
  obliegt es ihm, durch rechtzeitige Antragstellung nach § 48 Abs. 3 EisenbahnG 1957 eine andere (ihn begünstigende) Kostenaufteilung zu erwirken.«
  Die Hälfte ist die gesetzliche Auffangregel; die abweichende Aufteilung nach § 48 Abs 3 braucht einen Antrag (nicht modelliert).
* **VwGH Ra 2021/03/0091** (ECLI:AT:VWGH:2021:RA2021030091.L01), im Wortlaut: »Wird von der Behörde im "neuen" Sicherungsbescheid ausgesprochen, dass
  die bisherige Sicherungsart der Eisenbahnkreuzung beibehalten werden könne, kommt die sinngemäße Anwendung des § 48 Abs. 2 bis 4 EisenbahnG 1957 nicht
  zum Tragen«. Bei bloßer Beibehaltung der bisherigen Sicherung gibt es also keine Kostenteilung nach § 48 Abs 2 (`Sicherungsentscheidung`).
* **VwGH Ra 2020/03/0079** (ECLI:AT:VWGH:2020:RA2020030079.L04), im Wortlaut: »[…] wobei die Antragstellung nur innerhalb einer Frist von drei Jahren ab
  Rechtskraft einer behördlichen Anordnung nach § 48 Abs 1 EisenbahnG 1957 bzw - auf Grund der Verweisung in § 49 Abs 2 EisenbahnG 1957 - nach § 49 Abs 2
  EisenbahnG 1957 zulässig ist.« Die Dreijahresfrist läuft bei der Sicherung ab Rechtskraft der Entscheidung nach § 49 Abs 2; wie das Fristende zu rechnen ist,
  sagt der Rechtssatz nicht (Annahme 4).

## Befunde

* **Wer zahlt: ohne Einvernehmen die Hälfte, die Absperrung zur Gänze die Bahn (`kosten_summe`, `abtragung_traegt_eisenbahn`):** Die Anteile
  ergeben immer genau die Gesamtkosten, die Abtragungs- und Absperrungskosten trägt allein das Eisenbahnunternehmen, und nur bei der
  Umgestaltung wird geteilt; bei ungerader Centzahl bekommt das Eisenbahnunternehmen den Rest (Annahme, das Gesetz regelt die Rundung nicht). Bei
  einem Einvernehmen gilt im Modell die Vereinbarung für alle Kosten, auch für Abtragung und Absperrung (Annahme 8).
* **Sicherung: neue Entscheidung, dann ohne Vereinbarung die Hälfte; Materialbahn allein (`sicherungskostenNachEntscheidung`,
  `materialbahn_sicherung_allein`, `beibehaltung_keine_kostenteilung`):** Legt die Behörde nach § 49 Abs 2 eine Sicherung fest, gilt § 48 Abs 2 sinngemäß
  (Ra 2024/03/0085); ohne Vereinbarung trägt auf einer Materialbahn ohne beschränkt-öffentlichen Verkehr das Eisenbahnunternehmen die Sicherungskosten
  ganz, sonst teilen sich beide je zur Hälfte (Hälfte als Auffangregel nach Ro 2021/03/0016). Stellt die Behörde nur fest, dass die bisherige Sicherung
  bleiben kann, gibt es keine Kostenteilung nach § 48 Abs 2 (Ra 2021/03/0091). Für die Straßenbahn ist die sinngemäße Anwendung eine Lesart (Annahme 3).
* **Frist für die abweichende Kostenfestsetzung (`antrag_frist_grenze`):** Der Antrag nach § 48 Abs 3 ist nur binnen drei Jahren ab Rechtskraft der
  Anordnung zulässig (bei der Sicherung ab Rechtskraft der Entscheidung nach § 49 Abs 2, Ra 2020/03/0079); eine Anordnung am 15. März 2027 rechtskräftig
  lässt den Antrag bis 15. März 2030 zu, am 16. März 2030 nicht mehr (Lesart des Fristendes, siehe Annahmen).
* **Lichtzeichen allein ab 141 km/h nie, Sichtraum ab 81 km/h nie (`lichtzeichen_grenze`, `sichtraum_grenze`):** Die Grenzwerte der
  Verordnung sind beidseitig gesichert. Ab mehr als 140 km/h braucht jede Kreuzung Schranken (`schranken_ab_141`); die Z 2 des § 38 Abs 1
  fügt zu Z 1 nichts hinzu, weil § 37 Z 1 Lichtzeichen allein schon ab 141 km/h ausschließt (`schrankenPflicht_z2_gedeckt`, ausgewiesen).
  Eine Obergrenze (über 160 km/h) nennt § 38 nicht; das Modell wendet auch dort Z 1 an.

**Annahmen:** (1) Beträge in ganzen Cent. (2) Bei ungerader Centzahl trägt das Eisenbahnunternehmen den Rest (`haelfte`); das Gesetz sagt nur
„je zur Hälfte“. (3) Die sinngemäße Anwendung des § 48 Abs 2 auf die Kosten der Sicherungseinrichtungen (§ 49 Abs 2) folgt dem VwGH (Ro 2025/03/0007,
Ra 2024/03/0085, Ro 2021/03/0016); die Teilung je zur Hälfte ist die Auffangregel, die abweichende Aufteilung nach § 48 Abs 3 braucht einen Antrag (nicht
modelliert). Das Modell wendet die Hälfte auf alle Bahnarten an, die § 1 EisbKrV nennt (Haupt-, Neben-, Straßen-, Anschluss- und Materialbahn); § 48 Abs 1
nennt die Straßenbahn nicht, und ein Rechtssatz, der die Hälfte für die Straßenbahn bestätigt, wurde nicht gefunden (Lesart). (4) Das Ende der Dreijahresfrist des § 48 Abs 3 rechnet das Modell mit `plusJahre` (Tag gleicher Zahl, Klemmregel),
ohne Verschiebung bei Samstag, Sonntag und Feiertag; ob die Frist eine verfahrensrechtliche (§ 32 AVG) oder eine materiell-rechtliche ist,
ist nicht entschieden (Lesart, kein Rechtsprechungsfund). (5) „In der Regel“ in § 37 Z 2, § 38 Abs 2 und § 32 Abs 1 wird als Grenzwert
gelesen; Ausnahmen im Einzelfall sind nicht modelliert. (6) § 32 Abs 2 (5,2 m auf 30 m) gilt, wenn die Breite von mehr als 5,8 m auf 80 m
nicht vorhanden ist oder nicht mit wirtschaftlich vertretbaren Mitteln herstellbar; das Modell lässt die Breite von 5,2 m auf 30 m auch dann
genügen, wenn die Breite von mehr als 5,8 m auf 80 m gegeben ist (dann genügt ohnehin Abs 1). (7) Die Wertung „entgegenstehen“ (Leichtigkeit,
Flüssigkeit und Sicherheit des Straßenverkehrs, örtliche Verhältnisse) ist Parameter. (8) „Einvernehmen über die Regelung der Kostentragung“ (§ 48 Abs 2 Satz 1) liest das
Modell als Einvernehmen über alle Kosten: Es ersetzt auch die Regel des Satzes 2 (Abtragung und Absperrung allein durch das Eisenbahnunternehmen). Der Wortlaut des
Satzes 2 knüpft nicht an das Fehlen eines Einvernehmens an; ob eine Vereinbarung davon abweichen darf, ist ohne Rechtssatz (Lesart). (9) `kreuzungsbahn`: Ob „mit beschränkt-öffentlichem Verkehr“ nur die Materialbahn oder auch die Anschlussbahn einschränkt, ist nach dem Wortlaut nicht klar; für die Anschlussbahn ohne solchen Verkehr gibt das Modell offen. (10) Die Kostenaufteilung rechnet das Modell für zwei Beteiligte; mehrere Träger der Straßenbaulast (Ro 2020/03/0044) sind nicht modelliert.

## Nicht modelliert

* @nicht-modelliert 10011302/p48/abs3/s1/satz2: Maßstäbe der Kostenfestsetzung (Verkehrsänderung, Verbesserung, Ersparnisse, Sonderinteresse) ohne Rechenformel; Ermessen der Behörde.
* @nicht-modelliert 10011302/p48/abs4/satz1: Die Behörde kann ein Gutachten der Kommission heranziehen; Ermessen.
* @nicht-modelliert 10011302/p48/abs4/satz2: Geschäftsführung bei der Schieneninfrastruktur-Dienstleistungsgesellschaft, reine Organisation.
* @nicht-modelliert 10011302/p48/abs4/satz5: Bestellung durch den Bundesminister, reine Organisation.
* @nicht-modelliert 10011302/p48/abs4/satz8: Soll-Vorschrift zur Ortskenntnis der Straßenfachperson ohne Rechtsfolge.
* @nicht-modelliert 10011302/p48/abs4/satz9: Anspruch der Mitglieder auf Reisekosten, Barauslagen und Sitzungsgeld; Höhe nach Verordnung.
* @nicht-modelliert 10011302/p48/abs4/satz10: Verordnungsermächtigung für pauschaliertes Sitzungsgeld.
* @nicht-modelliert 10011302/p49/abs1/satz1: Verordnungsermächtigung zur Art der Sicherung; die Verordnung wird unten gerechnet.
* @nicht-modelliert 10011302/p49/abs3: Verordnungsermächtigung zu den Verhaltensregeln; siehe `EisbG/Verhalten.lean`.
* @nicht-modelliert 20007888/p3/t1: Allgemeine Sicherungspflicht ohne eigenen Tatbestand; die zulässigen Arten werden unten gerechnet.
* @nicht-modelliert 20007888/p32/abs1/satz3: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p32/abs1/satz4: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p32/abs1/satz5: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p32/abs1/satz6: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p32/abs2/satz2: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p32/abs2/satz3: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p32/abs2/satz4: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p32/abs2/satz5: Bauliche Vorgabe zur Ausführung der Fahrbahnteilung und der Schrankenbäume, kein Rechenwert.
* @nicht-modelliert 20007888/p35/abs2: Sicherung durch Sichtraum unter Bedingung im Verfahren, nicht gerechnet.
* @nicht-modelliert 20007888/p38/abs3/satz2: Besondere Ausführung vier- oder mehrteiliger Schranken, nicht gerechnet.
* @nicht-modelliert 20007888/p39/abs2: Arten der Bewachung ohne eigene Zulässigkeitsvoraussetzung.
* @nicht-modelliert 20007888/p39/abs3/satz1: Bedeutung der Armzeichen, Verhaltensregel (siehe `EisbG/Verhalten.lean`).
* @nicht-modelliert 20007888/p39/abs3/satz2: Erkennbarkeit der Zeichen, Ausführungsvorgabe.
* @nicht-modelliert 20007888/p39/abs4/satz1: Anzahl der Bewachungsorgane nach den Anforderungen, keine Zahl im Gesetz.
* @nicht-modelliert 20007888/p39/abs4/satz2: Genügen eines Bewachungsorgans bei Lichtzeichen, Einzelregel zur Ausführung.
* @nicht-modelliert 20007888/p39/abs5/satz1: Bewachung unabhängig von der Entscheidung der Behörde in den Fällen der Z 1 und 2, Störungsfall nicht modelliert.
* @nicht-modelliert 20007888/p39/abs5/z1: Störungsfall nach § 95 EisbKrV, nicht modelliert.
* @nicht-modelliert 20007888/p39/abs5/z2: Verschub bei Sicherungen nach §§ 35 und 36, nicht modelliert.
* § 8 Abs 2 EisbG (das Modell prüft nicht, ob das Gesetz für eine Materialbahn gar nicht gilt) und die Kosten über die Umsetzung der festgelegten Sicherung hinaus (Ra 2022/03/0283).
* Ob zweckgebundene Förderungen, Vereinbarungen nach § 20 oder Enteignung (Eisenbahn-Enteignungsentschädigungsgesetz) die Kostentragung
  verschieben; die Schadenersatzfolgen eines Unfalls (siehe `EKHG.Haftung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 49 EisbG; §§ 3, 32, 35, 37, 38, 39 EisbKrV; VwGH Ra 2024/03/0114, Ro 2025/03/0007, Ra 2024/03/0069, Ra 2024/03/0126, Ra 2024/03/0085, Ro 2021/03/0016, Ra 2021/03/0091, Ra 2020/03/0079 (Kostentragung bei Umgestaltung und Sicherung, Durchführungs- und Antragsfrist, Sicherungsart je Lage (Sichtraum, Lichtzeichen, Schranken, Bewachung)) | `kosten_summe`, `abtragung_traegt_eisenbahn`, `materialbahn_sicherung_allein`, `beibehaltung_keine_kostenteilung`, `durchfuehrungsfrist_grenze`, `antrag_frist_grenze`, `sichtraum_grenze`, `lichtzeichen_grenze`, `schranken_grenze`, `schranken_ab_141`, `bewachung_grenze`, `schrankenart_grenze`

namespace AustrianLawLean.EisbG.Kreuzung

open Grundlagen
open Grundlagen.Datum
open EisbG.Genehmigung (Bahnart)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Kostentragung (§ 48 Abs 2, § 49 Abs 2) -/

/-- Die Anteile an einem Betrag in Cent: das Eisenbahnunternehmen und der Träger der Straßenbaulast. -/
structure Anteile where
  eisenbahn : Nat
  strasse : Nat
  deriving DecidableEq, Repr

/-- Die Summe der Anteile. -/
def Anteile.summe (a : Anteile) : Nat := a.eisenbahn + a.strasse

/-- Je zur Hälfte (§ 48 Abs 2 Satz 1). Bei ungerader Centzahl trägt das Eisenbahnunternehmen den Rest (Annahme, siehe Dateikopf). -/
def haelfte (k : Nat) : Anteile := ⟨k - k / 2, k / 2⟩

/-- Die Kosten einer Maßnahme an einer Kreuzung. -/
structure Massnahme where
  /-- Bauliche Umgestaltung der Kreuzung, Umgestaltung des Wegenetzes, sonstige Ersatzmaßnahmen samt künftiger Erhaltung und
      Inbetriebhaltung (§ 48 Abs 2 Satz 1). -/
  umgestaltung : Nat
  /-- Abtragungen und Absperrungen beiderseits der Eisenbahn im Zusammenhang mit der Auflassung (§ 48 Abs 2 Satz 2). -/
  abtragungAbsperrung : Nat
  deriving DecidableEq, Repr

/-- § 48 Abs 2: Wer trägt welche Kosten? Mit Einvernehmen gilt die Vereinbarung für alle Kosten (Lesart, Annahme 8: der Satz 2 des Abs 2 knüpft nicht an das Fehlen
    eines Einvernehmens an), sonst die Hälfte der Umgestaltungskosten für jeden Teil und die Abtragungs- und Absperrungskosten zur Gänze das Eisenbahnunternehmen.
    * @key 10011302/p48/abs2/satz1
    * @key 10011302/p48/abs2/satz2 -/
def kosten (m : Massnahme) (einvernehmen : Option Anteile) : Anteile :=
  match einvernehmen with
  | some a => a
  | none =>
    let h := haelfte m.umgestaltung
    ⟨h.eisenbahn + m.abtragungAbsperrung, h.strasse⟩

/-- Befund: Ohne Einvernehmen ergeben die Anteile genau die Gesamtkosten; es geht nichts verloren und nichts doppelt. -/
theorem kosten_summe (m : Massnahme) :
    (kosten m none).summe = m.umgestaltung + m.abtragungAbsperrung := by
  simp only [kosten, Anteile.summe, haelfte]
  omega

/-- Befund (§ 48 Abs 2 Satz 2): Der Straßenbaulastträger zahlt für Abtragung und Absperrung nichts; sie erhöhen seinen Anteil nie. -/
theorem abtragung_traegt_eisenbahn (u a : Nat) :
    (kosten ⟨u, a⟩ none).strasse = u / 2 ∧ (kosten ⟨u, a⟩ none).eisenbahn = (u - u / 2) + a := by
  simp [kosten, haelfte]

/-- Befund: Die Hälften unterscheiden sich um höchstens einen Cent. -/
theorem haelfte_fast_gleich (k : Nat) : (haelfte k).strasse ≤ (haelfte k).eisenbahn ∧ (haelfte k).eisenbahn ≤ (haelfte k).strasse + 1 := by
  simp only [haelfte]
  omega

/-- § 49 Abs 2: Wer trägt die Kosten der Sicherungseinrichtungen, wenn die Behörde eine Sicherung festlegt (siehe `sicherungskostenNachEntscheidung`)? Ohne Vereinbarung:
    Materialbahn ohne beschränkt-öffentlichen Verkehr das Eisenbahnunternehmen allein, sonst nach § 48 Abs 2 sinngemäß je zur Hälfte (Ra 2024/03/0085, Ro 2021/03/0016;
    für die Straßenbahn Lesart, siehe Annahme 3).
    * @key 10011302/p49/abs2 -/
def sicherungskosten (art : Bahnart) (beschraenktOeffentlich : Bool) (k : Nat) (vereinbarung : Option Anteile) : Anteile :=
  match vereinbarung with
  | some a => a
  | none => if art = .materialbahn && !beschraenktOeffentlich then ⟨k, 0⟩ else haelfte k

/-- Befund (§ 49 Abs 2): Eine Materialbahn ohne beschränkt-öffentlichen Verkehr zahlt die Sicherung allein (ohne Vereinbarung). -/
theorem materialbahn_sicherung_allein (k : Nat) :
    sicherungskosten .materialbahn false k none = ⟨k, 0⟩ := by
  simp [sicherungskosten]

/-- Was die Behörde im Verfahren nach § 49 Abs 2 über die Sicherung entschieden hat. -/
inductive Sicherungsentscheidung where
  /-- Die Behörde legt die Ausgestaltung der Sicherung im Einzelfall fest (auch wenn sie einer früheren vergleichbar ist). -/
  | neueSicherungFestgelegt
  /-- Die Behörde stellt nur fest, dass die bisherige Sicherung beibehalten werden kann. -/
  | bisherigeSicherungBeibehalten
  deriving DecidableEq, Repr

/-- § 49 Abs 2 mit § 48 Abs 2: Die Kostenregel greift nur bei einer neuen Sicherungsentscheidung (Ra 2024/03/0085, Ra 2021/03/0091). `none`
    heißt: keine Kostenteilung nach § 48 Abs 2 bis 4, nicht „die Bahn zahlt“ und nicht „die Straße zahlt“. -/
def sicherungskostenNachEntscheidung (e : Sicherungsentscheidung) (art : Bahnart) (beschraenktOeffentlich : Bool) (k : Nat)
    (vereinbarung : Option Anteile) : Option Anteile :=
  match e with
  | .neueSicherungFestgelegt => some (sicherungskosten art beschraenktOeffentlich k vereinbarung)
  | .bisherigeSicherungBeibehalten => none

/-- Befund (Ra 2021/03/0091): Bei bloßer Beibehaltung der bisherigen Sicherung gibt es keine Kostenteilung, welche Bahnart und welche Kosten auch im Spiel sind. -/
theorem beibehaltung_keine_kostenteilung (art : Bahnart) (b : Bool) (k : Nat) (v : Option Anteile) :
    sicherungskostenNachEntscheidung .bisherigeSicherungBeibehalten art b k v = none := rfl

/-- Beispiele (beide Ausgänge): Neue Sicherung für 60 000 Cent: Hälfte; bloße Beibehaltung: keine Teilung. -/
example :
    sicherungskostenNachEntscheidung .neueSicherungFestgelegt .hauptbahn false 60000 none = some ⟨30000, 30000⟩ ∧
    sicherungskostenNachEntscheidung .neueSicherungFestgelegt .materialbahn false 60000 none = some ⟨60000, 0⟩ ∧
    sicherungskostenNachEntscheidung .bisherigeSicherungBeibehalten .hauptbahn false 60000 none = none := by
  decide

/-- Beispiele (alle Ausgänge): 100 000 Cent Umgestaltung und 20 000 Cent Absperrung: Eisenbahn 70 000, Straße 50 000; ein vereinbarter Anteil geht
    vor; die Sicherung für 60 000 Cent teilt sich 30 000 zu 30 000, bei ungerader Zahl bekommt die Bahn den Cent; eine Materialbahn mit
    beschränkt-öffentlichem Verkehr teilt, ohne diesen zahlt sie allein. -/
example :
    kosten ⟨100000, 20000⟩ none = ⟨70000, 50000⟩ ∧
    kosten ⟨100000, 20000⟩ (some ⟨10000, 110000⟩) = ⟨10000, 110000⟩ ∧
    kosten ⟨1, 0⟩ none = ⟨1, 0⟩ ∧
    sicherungskosten .hauptbahn false 60000 none = ⟨30000, 30000⟩ ∧
    sicherungskosten .strassenbahn false 60001 none = ⟨30001, 30000⟩ ∧
    sicherungskosten .materialbahn true 60000 none = ⟨30000, 30000⟩ ∧
    sicherungskosten .materialbahn false 60000 none = ⟨60000, 0⟩ ∧
    sicherungskosten .materialbahn false 60000 (some ⟨30000, 30000⟩) = ⟨30000, 30000⟩ := by
  decide

/-! ## Fristen (§ 48 Abs 1 und 3) -/

/-- § 48 Abs 1: Für die Durchführung der Anordnung ist eine Frist von mindestens zwei Jahren (24 Monate) zu setzen.
    * @key 10011302/p48/abs1/s1/satz2 -/
def durchfuehrungsfristZulaessig (monate : Nat) : Bool := decide (24 ≤ monate)

/-- Grenzfälle: 24 Monate (genau zwei Jahre) reichen, 23 nicht. -/
theorem durchfuehrungsfrist_grenze :
    durchfuehrungsfristZulaessig 24 = true ∧ durchfuehrungsfristZulaessig 23 = false := by decide

/-- § 48 Abs 3: Der Antrag auf abweichende Kostenfestsetzung ist nur binnen drei Jahren ab Rechtskraft der Anordnung zulässig (nach § 48 Abs 1 oder, bei der Sicherung, nach
    § 49 Abs 2: Ra 2020/03/0079). Letzter Tag ist der Tag, der durch seine Zahl der Rechtskraft drei Jahre später entspricht (Lesart, siehe Annahme 4; fällt er auf einen
    Samstag, Sonntag oder Feiertag, verschiebt das Modell nicht). -/
def antragsfristEnde (rechtskraft : Datum) : Datum := plusJahre rechtskraft 3

/-- Ist der Antrag am `tag` noch rechtzeitig?
    * @key 10011302/p48/abs3/s1/satz3 -/
def antragRechtzeitig (rechtskraft tag : Datum) : Bool := le tag (antragsfristEnde rechtskraft)

/-- Grenzfälle: Rechtskraft am 15. März 2027: Antrag am 15. März 2030 rechtzeitig, am 16. März 2030 nicht mehr. -/
theorem antrag_frist_grenze :
    antragRechtzeitig ⟨2027, 3, 15⟩ ⟨2030, 3, 15⟩ = true ∧ antragRechtzeitig ⟨2027, 3, 15⟩ ⟨2030, 3, 16⟩ = false := by decide

/-- Beispiel: Fällt der Rechtskrafttag auf den 29. Februar (2028), endet die Frist nach der Klemmregel am 28. Februar 2031. -/
example : antragsfristEnde ⟨2028, 2, 29⟩ = ⟨2031, 2, 28⟩ := by decide

/-! ## Anordnung der Umgestaltung und Auflassung (§ 48 Abs 1 bis 4, § 49 Abs 1) -/

/-- Die Maßnahme mit ihrer eigenen Voraussetzung. -/
inductive Anordnungsfall where
  /-- Z 1: bauliche Umgestaltung an einer bestehenden Kreuzung; `erforderlich` zur besseren Abwicklung des sich kreuzenden Verkehrs. -/
  | umgestaltung (erforderlich : Wertung)
  /-- Z 2: Auflassung schienengleicher Übergänge in einem Gemeindegebiet; `netzEntspricht`: Das verbleibende oder umzugestaltende Wegenetz und die Ersatzmaßnahmen genügen den Verkehrserfordernissen. `massnahmenNoetig`: Dafür muss das Wegenetz umgestaltet oder ersetzt werden; nur dann kommt es auf die wirtschaftliche Zumutbarkeit an (VwGH Ra 2024/03/0114). -/
  | auflassung (netzEntspricht : Wertung) (massnahmenNoetig : Bool)
  deriving DecidableEq, Repr

/-- Die Voraussetzung des Falls. -/
def Anordnungsfall.voraussetzung : Anordnungsfall → Wertung
  | .umgestaltung w => w
  | .auflassung w _ => w

/-- Kommt es auf die wirtschaftliche Zumutbarkeit an? Bei der Auflassung ohne erforderliche Maßnahmen am Wegenetz nicht. -/
def Anordnungsfall.zumutbarkeit (zumutbar : Wertung) : Anordnungsfall → Wertung
  | .umgestaltung _ => zumutbar
  | .auflassung _ true => zumutbar
  | .auflassung _ false => .ja

/-- Wer den Anstoß gibt. -/
inductive Anstoss where
  /-- Antrag eines zum Bau und Betrieb berechtigten Eisenbahnunternehmens oder eines Trägers der Straßenbaulast. -/
  | antragBerechtigter
  /-- Von Amts wegen. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Gehört die Bahn zu den Kreuzungsbahnen? Straßenbahnen nennt die Bestimmung nicht; ob „mit beschränkt-öffentlichem Verkehr“ auch die Anschlussbahn einschränkt, ist nach dem Wortlaut nicht klar (dann offen).
    * @key 10011302/p48/abs1/satz1 -/
def kreuzungsbahn (art : Bahnart) (beschraenktOeffentlicherVerkehr : Bool) : Wertung :=
  match art with
  | .hauptbahn => .ja
  | .vernetzteNebenbahn => .ja
  | .nichtVernetzteNebenbahn => .ja
  | .anschlussbahn => if beschraenktOeffentlicherVerkehr then .ja else .offen
  | .materialbahn => .ofBool beschraenktOeffentlicherVerkehr
  | .strassenbahn => .nein

example : kreuzungsbahn .hauptbahn false = .ja ∧ kreuzungsbahn .anschlussbahn false = .offen ∧ kreuzungsbahn .materialbahn false = .nein ∧
    kreuzungsbahn .materialbahn true = .ja ∧ kreuzungsbahn .strassenbahn true = .nein ∧ kreuzungsbahn .vernetzteNebenbahn false = .ja ∧
    kreuzungsbahn .nichtVernetzteNebenbahn false = .ja ∧ kreuzungsbahn .anschlussbahn true = .ja := by decide

/-- Ergebnis zur Anordnung. -/
inductive Anordnungsergebnis where
  /-- Die Behörde hat anzuordnen. -/
  | anzuordnen
  /-- Sie kann unter denselben Voraussetzungen von Amts wegen anordnen. -/
  | kannVonAmtsWegen
  /-- § 48 Abs 1 trägt keine Anordnung. -/
  | nichtNachAbs1
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 1 Z 1, Z 2 und Schlussteil Satz 1: `fall` trägt die Voraussetzung der Z 1 oder Z 2, `zumutbar` die wirtschaftliche Zumutbarkeit für beide Verkehrsträger.
    * @key 10011302/p48/abs1/z1
    * @key 10011302/p48/abs1/z2
    * @key 10011302/p48/abs1/s1/satz1 -/
def anordnung (art : Bahnart) (beschraenktOeffentlich strasseOeffentlich : Bool) (anstoss : Anstoss) (fall : Anordnungsfall) (zumutbar : Wertung) : Anordnungsergebnis :=
  match und (kreuzungsbahn art beschraenktOeffentlich) (und (.ofBool strasseOeffentlich) (und fall.voraussetzung (fall.zumutbarkeit zumutbar))) with
  | .nein => .nichtNachAbs1
  | .offen => .offen
  | .ja => match anstoss with
    | .antragBerechtigter => .anzuordnen
    | .vonAmtsWegen => .kannVonAmtsWegen

example : anordnung .hauptbahn false true .antragBerechtigter (.umgestaltung .ja) .ja = .anzuordnen ∧
    anordnung .hauptbahn false true .vonAmtsWegen (.auflassung .ja true) .ja = .kannVonAmtsWegen ∧
    anordnung .strassenbahn false true .antragBerechtigter (.umgestaltung .ja) .ja = .nichtNachAbs1 ∧
    anordnung .hauptbahn false false .antragBerechtigter (.umgestaltung .ja) .ja = .nichtNachAbs1 ∧
    anordnung .hauptbahn false true .antragBerechtigter (.auflassung .nein true) .offen = .nichtNachAbs1 ∧
    anordnung .hauptbahn false true .antragBerechtigter (.auflassung .ja false) .nein = .anzuordnen ∧
    anordnung .hauptbahn false true .antragBerechtigter (.auflassung .ja true) .nein = .nichtNachAbs1 ∧
    anordnung .hauptbahn false true .antragBerechtigter (.umgestaltung .ja) .offen = .offen ∧
    anordnung .anschlussbahn true true .antragBerechtigter (.umgestaltung .ja) .ja = .anzuordnen ∧
    anordnung .anschlussbahn false true .antragBerechtigter (.umgestaltung .ja) .ja = .offen := by decide

/-- § 48 Abs 1 Schlussteil Satz 3: Kann die Behörde die Durchführungsfrist verlängern? Auf rechtzeitig gestellten Antrag (Lesart: gestellt, bevor die Frist abgelaufen ist). `ja` heißt Ermessen, kein Anspruch.
    * @key 10011302/p48/abs1/s1/satz3 -/
def fristVerlaengerbar (fristEnde antragGestellt : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung fristEnde antragGestellt

/-- § 48 Abs 2 Satz 3: Die Art allenfalls erforderlicher Absperrungen ist im Einvernehmen festzulegen: Steht sie fest?
    * @key 10011302/p48/abs2/satz3 -/
def absperrungsartFestgelegt (eisenbahnStimmtZu strassenbaulastStimmtZu : Bool) : Bool := eisenbahnStimmtZu && strassenbaulastStimmtZu

/-- § 48 Abs 3 Satz 1, Z 1 und 2 und Schlussteil Satz 1: Entscheidet die Behörde ohne Rücksicht auf die Hälfteregel, welche Kosten (Z 1: technische Anpassung der Umgestaltung im Ausstrahlungsbereich; Z 2: Wegenetz und Ersatzmaßnahmen) in die Teilungsmasse gehören und wer wie viel trägt? Nur auf rechtzeitigen Antrag eines der beiden Verkehrsträger.
    * @key 10011302/p48/abs3/satz1
    * @key 10011302/p48/abs3/z1
    * @key 10011302/p48/abs3/z2
    * @key 10011302/p48/abs3/s1/satz1 -/
def entscheidungNachAbs3 (antragEinesTraegers antragRechtzeitig : Bool) : Bool := antragEinesTraegers && antragRechtzeitig

/-- § 48 Abs 3 Schlussteil Satz 4: Bis zur rechtskräftigen Entscheidung über die Kosten gilt die Regel des Abs 2.
    * @key 10011302/p48/abs3/s1/satz4 -/
def kostenregelBisEntscheidung (m : Massnahme) (einvernehmen : Option Anteile) (rechtskraeftigNachAbs3 : Option Anteile) : Anteile :=
  match rechtskraeftigNachAbs3 with
  | some a => a
  | none => kosten m einvernehmen

example : kostenregelBisEntscheidung ⟨100, 20⟩ none none = ⟨70, 50⟩ ∧ kostenregelBisEntscheidung ⟨100, 20⟩ none (some ⟨10, 110⟩) = ⟨10, 110⟩ ∧
    entscheidungNachAbs3 true true = true ∧ entscheidungNachAbs3 true false = false ∧ entscheidungNachAbs3 false true = false ∧
    fristVerlaengerbar ⟨2029, 3, 15⟩ ⟨2029, 3, 15⟩ = .ja ∧ fristVerlaengerbar ⟨2029, 3, 15⟩ ⟨2029, 3, 16⟩ = .nein ∧ absperrungsartFestgelegt true true = true ∧
    absperrungsartFestgelegt true false = false ∧ absperrungsartFestgelegt false true = false := by decide +kernel

/-- Die Sachverständigenkommission nach § 48 Abs 4. -/
structure Kommission where
  mitgliederOhneVorsitz : Nat
  ersatzmitgliederJeMitglied : Bool
  vorsitzRechtskundig : Bool
  fachpersonEisenbahn : Bool
  fachpersonStrasse : Bool
  deriving DecidableEq, Repr

/-- § 48 Abs 4 Satz 3, 4, 6 und 7: Vorsitz und zwei Mitglieder, je ein Ersatzmitglied, Vorsitz rechtskundig, je eine Fachperson für Eisenbahn und Straße.
    * @key 10011302/p48/abs4/satz3
    * @key 10011302/p48/abs4/satz4
    * @key 10011302/p48/abs4/satz6
    * @key 10011302/p48/abs4/satz7 -/
def kommissionRichtigBesetzt (k : Kommission) : Bool :=
  k.mitgliederOhneVorsitz == 2 && k.ersatzmitgliederJeMitglied && k.vorsitzRechtskundig && k.fachpersonEisenbahn && k.fachpersonStrasse

example : kommissionRichtigBesetzt ⟨2, true, true, true, true⟩ = true ∧ kommissionRichtigBesetzt ⟨1, true, true, true, true⟩ = false ∧
    kommissionRichtigBesetzt ⟨2, false, true, true, true⟩ = false ∧ kommissionRichtigBesetzt ⟨2, true, false, true, true⟩ = false ∧
    kommissionRichtigBesetzt ⟨2, true, true, false, true⟩ = false ∧ kommissionRichtigBesetzt ⟨2, true, true, true, false⟩ = false := by decide

/-- Was auf der Straße angebracht wird. -/
inductive Strassengegenstand where
  | sicherheitseinrichtung
  /-- Verkehrszeichen, auch Geschwindigkeitsbeschränkungstafeln. -/
  | verkehrszeichen
  | anderes
  deriving DecidableEq, Repr

/-- § 49 Abs 1 Satz 2: Müssen die Straßenverwaltungen die Anbringung kostenlos dulden? `offen` für anderes: Der Satz nennt es nicht.
    * @key 10011302/p49/abs1/satz2 -/
def kostenlosZuDulden : Strassengegenstand → Wertung
  | .sicherheitseinrichtung => .ja
  | .verkehrszeichen => .ja
  | .anderes => .offen

example : kostenlosZuDulden .sicherheitseinrichtung = .ja ∧ kostenlosZuDulden .verkehrszeichen = .ja ∧ kostenlosZuDulden .anderes = .offen := by decide

/-! ## Zulässige Arten der Sicherung (§§ 35, 37, 38, 39 EisbKrV 2012) -/

/-- Die Merkmale einer Eisenbahnkreuzung, auf die die §§ 35 bis 39 EisbKrV abstellen. -/
structure Lage where
  /-- Örtlich zulässige Geschwindigkeit auf der Bahn im Bereich der Kreuzung in km/h. -/
  bahnKmh : Nat
  /-- Abstand des erforderlichen Sichtpunktes vom Kreuzungspunkt in Metern (§ 35 Abs 1 Z 2). -/
  sichtpunktM : Nat
  /-- Der Sichtraum ist im erforderlichen Ausmaß vorhanden (Z 2). -/
  sichtraumVorhanden : Bool
  /-- Der erforderliche Sichtraum wird nicht durch stehende oder sich bewegende Schienenfahrzeuge eingeschränkt (Z 3). -/
  sichtraumFrei : Bool
  /-- Zahl der Fahrstreifen für jede Fahrtrichtung der Straße (Z 4). -/
  fahrstreifenJeRichtung : Nat
  /-- Durchschnittlich verkehrende Kraftfahrzeuge je 24 Stunden (Z 5). -/
  kfzJeTag : Nat
  /-- Zeit zwischen dem Einschalten der Lichtzeichen und dem Eintreffen des Schienenfahrzeuges in Sekunden (§ 37 Z 2, § 38 Abs 2). -/
  zeitBisZugSek : Nat
  /-- Breite der Fahrbahn in Zentimetern, die auf 80 m vor und nach der Kreuzung gegeben ist (§ 32 Abs 1). -/
  breite80Cm : Nat
  /-- Breite der Fahrbahn in Zentimetern, die auf 30 m vor und nach der Kreuzung gegeben ist (§ 32 Abs 2). -/
  breite30Cm : Nat
  /-- Zug- und Nebenfahrten über die Kreuzung innerhalb von 24 Stunden im Regelfall (§ 39 Abs 1 Z 2). -/
  fahrtenJeTag : Nat
  /-- Der Wertung, dass Leichtigkeit, Flüssigkeit und Sicherheit des Verkehrs auf der Straße, die Beschaffenheit des sich kreuzenden Verkehrs oder die
      örtlichen Verhältnisse entgegenstehen (Parameter; Z 6, § 37 Z 3, § 39 Abs 1 Z 3). -/
  entgegensteht : Bool
  deriving DecidableEq, Repr

/-- § 35 Abs 1 EisbKrV: Die Sicherung durch Gewährleisten des erforderlichen Sichtraumes ist zulässig, wenn alle sechs Voraussetzungen vorliegen.
    * @key 20007888/p35/abs1/satz1
    * @key 20007888/p35/abs1/z1
    * @key 20007888/p35/abs1/z2
    * @key 20007888/p35/abs1/z3
    * @key 20007888/p35/abs1/z4
    * @key 20007888/p35/abs1/z5
    * @key 20007888/p35/abs1/z6 -/
def sichtraumZulaessig (l : Lage) : Bool :=
  decide (l.bahnKmh ≤ 80) && decide (l.sichtpunktM ≤ 400) && l.sichtraumVorhanden && l.sichtraumFrei &&
    decide (l.fahrstreifenJeRichtung ≤ 1) && decide (l.kfzJeTag ≤ 3000) && !l.entgegensteht

/-- § 37 EisbKrV: Die Sicherung durch Lichtzeichen ist zulässig bei höchstens 140 km/h, in der Regel höchstens 60 Sekunden und wenn nichts entgegensteht.
    * @key 20007888/p37/t1/satz1
    * @key 20007888/p37/z1
    * @key 20007888/p37/z2
    * @key 20007888/p37/z3 -/
def lichtzeichenZulaessig (l : Lage) : Bool :=
  decide (l.bahnKmh ≤ 140) && decide (l.zeitBisZugSek ≤ 60) && !l.entgegensteht

/-- § 38 Abs 1 EisbKrV: Eine Kreuzung ist durch Lichtzeichen mit Schranken zu sichern, wenn Lichtzeichen allein nicht zulässig sind (Z 1) oder die
    Geschwindigkeit mehr als 140, aber höchstens 160 km/h beträgt (Z 2).
    * @key 20007888/p38/abs1/satz1
    * @key 20007888/p38/abs1/z1
    * @key 20007888/p38/abs1/z2 -/
def schrankenPflicht (l : Lage) : Bool :=
  !lichtzeichenZulaessig l || (decide (140 < l.bahnKmh) && decide (l.bahnKmh ≤ 160))

/-- § 39 Abs 1 EisbKrV: Die Sicherung durch Bewachung ist zulässig bei höchstens 80 km/h, im Regelfall höchstens 20 Zug- und Nebenfahrten in
    24 Stunden und wenn nichts entgegensteht (Abs 5, die Ausnahmen vom Abs 1, ist nicht modelliert).
    * @key 20007888/p39/abs1/satz1
    * @key 20007888/p39/abs1/z1
    * @key 20007888/p39/abs1/z2
    * @key 20007888/p39/abs1/z3 -/
def bewachungZulaessig (l : Lage) : Bool :=
  decide (l.bahnKmh ≤ 80) && decide (l.fahrtenJeTag ≤ 20) && !l.entgegensteht

/-- Die Ausführung der Schranken nach § 38 Abs 2 und 3. -/
inductive Schrankenart where
  /-- § 38 Abs 2: Halbschranken können ausgeführt werden. -/
  | halbschrankenMoeglich
  /-- § 38 Abs 3: In allen anderen Fällen sind zwei- oder mehrteilige Vollschranken auszuführen. -/
  | vollschranken
  deriving DecidableEq, Repr

/-- § 38 Abs 2 mit § 32 EisbKrV: Halbschranken sind möglich, wenn die Fahrbahn auf 80 m mehr als 5,8 m (580 cm) breit ist oder auf 30 m mindestens
    5,2 m (520 cm) (§ 32 Abs 2) und die Zeit bis zum Zug in der Regel höchstens 120 Sekunden beträgt. Sonst Vollschranken (Abs 3).
    * @key 20007888/p38/abs2
    * @key 20007888/p38/abs3/satz1
    * @key 20007888/p32/abs1/satz1
    * @key 20007888/p32/abs1/satz2
    * @key 20007888/p32/abs2/satz1 -/
def schrankenart (l : Lage) : Schrankenart :=
  if (decide (580 < l.breite80Cm) || decide (520 ≤ l.breite30Cm)) && decide (l.zeitBisZugSek ≤ 120) then .halbschrankenMoeglich
  else .vollschranken

/-- Eine Kreuzung ohne Besonderheiten: Bahn 60 km/h, Sichtpunkt 100 m, ein Fahrstreifen je Richtung, 2 000 Kraftfahrzeuge je Tag, Zeit bis zum Zug
    45 Sekunden, Fahrbahn 6 m breit, 10 Fahrten je Tag. -/
def beispielLage : Lage := ⟨60, 100, true, true, 1, 2000, 45, 600, 600, 10, false⟩

/-- Grenzfälle (§ 35 Abs 1): Bei 80 km/h (nicht mehr als 80) ist der Sichtraum zulässig, bei 81 nicht; Sichtpunkt 400 m zulässig, 401 nicht; ein
    Fahrstreifen zulässig, zwei nicht; 3 000 Kraftfahrzeuge zulässig, 3 001 nicht. -/
theorem sichtraum_grenze :
    sichtraumZulaessig { beispielLage with bahnKmh := 80 } = true ∧ sichtraumZulaessig { beispielLage with bahnKmh := 81 } = false ∧
    sichtraumZulaessig { beispielLage with sichtpunktM := 400 } = true ∧ sichtraumZulaessig { beispielLage with sichtpunktM := 401 } = false ∧
    sichtraumZulaessig { beispielLage with fahrstreifenJeRichtung := 1 } = true ∧
    sichtraumZulaessig { beispielLage with fahrstreifenJeRichtung := 2 } = false ∧
    sichtraumZulaessig { beispielLage with kfzJeTag := 3000 } = true ∧ sichtraumZulaessig { beispielLage with kfzJeTag := 3001 } = false := by
  decide

/-- Grenzfälle (§ 37): 140 km/h zulässig, 141 nicht; 60 Sekunden zulässig, 61 nicht. -/
theorem lichtzeichen_grenze :
    lichtzeichenZulaessig { beispielLage with bahnKmh := 140 } = true ∧ lichtzeichenZulaessig { beispielLage with bahnKmh := 141 } = false ∧
    lichtzeichenZulaessig { beispielLage with zeitBisZugSek := 60 } = true ∧
    lichtzeichenZulaessig { beispielLage with zeitBisZugSek := 61 } = false := by
  decide

/-- Grenzfälle (§ 38 Abs 1): Bei 140 km/h sind Lichtzeichen allein zulässig und Schranken nicht Pflicht; bei 141 km/h sind Schranken Pflicht. -/
theorem schranken_grenze :
    schrankenPflicht { beispielLage with bahnKmh := 140 } = false ∧ schrankenPflicht { beispielLage with bahnKmh := 141 } = true := by
  decide

/-- Befund (§ 38 Abs 1 Z 1 mit § 37 Z 1): Bei mehr als 140 km/h braucht jede Kreuzung Lichtzeichen mit Schranken, welche Werte die übrigen Merkmale
    auch haben. -/
theorem schranken_ab_141 (l : Lage) (h : 140 < l.bahnKmh) : schrankenPflicht l = true := by
  have : decide (l.bahnKmh ≤ 140) = false := by simp; omega
  simp [schrankenPflicht, lichtzeichenZulaessig, this]

/-- Ausgewiesen: Die Z 2 des § 38 Abs 1 (mehr als 140, höchstens 160 km/h) fügt zur Z 1 nichts hinzu, weil Lichtzeichen allein ab 141 km/h nach
    § 37 Z 1 schon unzulässig sind (Folge der Definitionen). -/
theorem schrankenPflicht_z2_gedeckt (l : Lage) (h : 140 < l.bahnKmh ∧ l.bahnKmh ≤ 160) : !lichtzeichenZulaessig l = true := by
  have : decide (l.bahnKmh ≤ 140) = false := by simp; omega
  simp [lichtzeichenZulaessig, this]

/-- Grenzfälle (§ 39 Abs 1): 20 Fahrten je Tag zulässig, 21 nicht; 80 km/h zulässig, 81 nicht. -/
theorem bewachung_grenze :
    bewachungZulaessig { beispielLage with fahrtenJeTag := 20, bahnKmh := 80 } = true ∧
    bewachungZulaessig { beispielLage with fahrtenJeTag := 21, bahnKmh := 80 } = false ∧
    bewachungZulaessig { beispielLage with fahrtenJeTag := 20, bahnKmh := 81 } = false := by
  decide

/-- Grenzfälle (§ 38 Abs 2, § 32): Fahrbahn 580 cm auf 80 m reicht nicht (mehr als 5,8 m ist verlangt), 581 cm reicht; auf 30 m genügen 520 cm, 519 cm
    nicht; 120 Sekunden reichen, 121 nicht. -/
theorem schrankenart_grenze :
    schrankenart { beispielLage with breite80Cm := 580, breite30Cm := 400 } = .vollschranken ∧
    schrankenart { beispielLage with breite80Cm := 581, breite30Cm := 400 } = .halbschrankenMoeglich ∧
    schrankenart { beispielLage with breite80Cm := 400, breite30Cm := 520 } = .halbschrankenMoeglich ∧
    schrankenart { beispielLage with breite80Cm := 400, breite30Cm := 519 } = .vollschranken ∧
    schrankenart { beispielLage with zeitBisZugSek := 120 } = .halbschrankenMoeglich ∧
    schrankenart { beispielLage with zeitBisZugSek := 121 } = .vollschranken := by
  decide

/-- Nicht-Leerheit: Die Beispielkreuzung erfüllt alle Voraussetzungen von Sichtraum, Lichtzeichen und Bewachung; mit Einschränkung (`entgegensteht`)
    oder zu vielen Kraftfahrzeugen fällt die Zulässigkeit weg. -/
example :
    sichtraumZulaessig beispielLage = true ∧ lichtzeichenZulaessig beispielLage = true ∧ schrankenPflicht beispielLage = false ∧
    bewachungZulaessig beispielLage = true ∧ schrankenart beispielLage = .halbschrankenMoeglich ∧
    sichtraumZulaessig { beispielLage with entgegensteht := true } = false ∧
    lichtzeichenZulaessig { beispielLage with entgegensteht := true } = false ∧
    schrankenPflicht { beispielLage with entgegensteht := true } = true ∧
    bewachungZulaessig { beispielLage with entgegensteht := true } = false ∧
    sichtraumZulaessig { beispielLage with sichtraumFrei := false } = false ∧
    sichtraumZulaessig { beispielLage with sichtraumVorhanden := false } = false := by
  decide

end AustrianLawLean.EisbG.Kreuzung
