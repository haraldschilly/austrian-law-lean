# Semantisches Review vom 12. Dezember 2026: BPGG Einstufung, Anpassung und Fragen (zweites, unabhängiges Review)

Reviewer: Claude (Sonnet), als unabhängiges zweites Review neben dem früheren Review derselben Dateien
(`reviews/2026-12-10-bpgg-einstufung-anpassung.md`). Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und
AGENTS.md Abschnitt 3 (Wortlauttreue, Lesart, ehrliche Ergebnistypen, Wertungs- und Bool-Voreinstellungen).

## Gegenstand und Stand

* `AustrianLawLean/BPGG/Einstufung.lean`, `AustrianLawLean/BPGG/Anpassung.lean` (beide neu),
  `AustrianLawLean/BPGG/Pflegegeld.lean` (Änderung im Abschnitt „Nicht modelliert“),
  `AustrianLawLean/Fragen/Pflegegeld.lean` (neu), die BPGG-Zeilen in `stand.json`, `site/befunde.md`, `site/module.md`.
* Geprüft wurde der eingecheckte Stand. Der Arbeitsbaum enthielt während des Reviews **ungeprüfte, nicht eingecheckte**
  Änderungen an `Einstufung.lean` und `Anpassung.lean` (Schnittstelle `einstufen_monoton`, `einstufen_exakt`,
  Beispiele zu den allgemeinen Sätzen). Sie sind nicht Gegenstand dieses Reviews; Fund 3.2 nennt den Zusammenhang.
* Kein `lake`/`lean` gelaufen. `tools/zitate.py` über beide Module: alle Normzitate stimmen; die neun gemeldeten
  „nicht gefunden“ sind sämtlich Rechtssatz-Zitate (das Werkzeug prüft nur Normtexte), sie wurden von Hand geprüft (unten).

## Was gegen das RIS nachgelesen wurde (alles über `ris_gate.py`)

* **Normtexte, wörtlich verglichen:** BPGG § 4 (Abs 1 bis 7), § 4a (Abs 1 bis 7), § 5 samt Anmerkungen 1 bis 7, § 18 Abs 4;
  EinstV § 1 (Abs 5 und 6), § 2, § 8, § 9; Kinder-EinstV § 1, § 2, § 4, § 8, § 9; Faktor-Verordnungen 2025, 2026, 2027
  (Art. 1, `NOR40265962`, `NOR40272341`, `NOR40281407`). Alle Zitate in den Köpfen sind wörtlich; Fassungsdatum „EinstV § 1 ab
  1. Jänner 2023“ stimmt (`§ 9 Abs 5 EinstV`).
* **Rechtssätze im Wortlaut:** RS0113004, RS0113680, RS0126109, RS0109574, RS0114271, RS0115589, RS0107432, RS0126397.
  Alle Zitate stimmen, die RS-Nummern, Geschäftszahlen und ECLI auch.
* **Volltexte:** OGH 10 ObS 45/26d vom 30. 6. 2026 (Beschluss nach § 508a ZPO, Zurückweisung mangels erheblicher Rechtsfrage)
  und OGH 10 ObS 356/99x vom 23. 5. 2000. Dass 10 ObS 45/26d in der Kette von RS0113004 steht, ist belegt: Die Geschäftszahlen des
  Rechtssatzes sind „10ObS121/99p; 10ObS45/26d“, Rechtssatzdatum 30. 6. 2026, und der Beschluss zitiert RS0113004 in Rn 4 wörtlich
  („nach § 4a Abs 4 bis 6 BPGG jedenfalls die Vollendung des dritten Lebensjahres … voraussetzt“).
* **Nachgerechnet:** Alle 49 Beträge 2020 bis 2026 aus den Anmerkungen zu § 5 Abs 1 mit den Grundbeträgen, den sieben Faktoren und der
  Jahr-für-Jahr-Rundung (Skript, alle 49 stimmen); die Beträge 2027 (213,20; 393,20; 612,70; 918,70; 1 247,90; 1 742,70; 2 290,10 Euro)
  stimmen mit `betraege2027Rechnung`. Die Titelsuche „Kalenderjahr 2027“ liefert tatsächlich nur die Ausgleichstaxe nach dem BEinstG.
* Ungleichungen und Altersgrenzen in `zuschlagStunden`, `rollstuhlNr` (`14 ≤ alter`), `sehNrAb3` (`3 ≤ alter`), `Visus.hoechstens`
  („kleiner oder gleich“ als `≤`), `runden10` (5 Cent und mehr werden aufgerundet), `Stufe` 1 bis 4 („mehr als“): richtig. Alle
  Zahlen der Beispiele (125, 145, 175 Stunden; 90 Stunden bei 40 plus 50; 612,70 Euro) nachgerechnet.
* Wertungs- und Bool-Voreinstellungen: `Fall` und `Mindestbefund` haben keine Bool-Voreinstellung; `verhaltensstoerung` und
  `rollstuhl` sind Pflichtfelder, `obereExtremitaeten` hat nur `.offen`. In Ordnung.

## Klasse 1: falsches Recht, falsches Ergebnis

Keine gefunden.

## Klasse 2: Behauptung nicht gedeckt, falsch zugeschriebener Rechtssatz

### 2.1 „Nach dem OGH nicht zulässig“: Die Addition verbietet nach RS0113680 die Gesetzesbegründung

* **Ort:** `AustrianLawLean/Fragen/Pflegegeld.lean`, Docstring von `frage_blind_keine_addition` („eine Addition der Stunden zur
  Mindesteinstufung ist nach dem OGH nicht zulässig (RS0113680)“); `site/befunde.md`, Punkt „Pflegegeld: jährlich runden zählt …“
  („wird nach dem OGH nicht mit den Stunden addiert“). Der Kopf von `Einstufung.lean` ist genauer („nach den Materialien“).
* **Rechtssatz im Wortlaut:** „In den Gesetzesmaterialien (vgl RV 1186 BlgNR 20. GP 13) ist ausdrücklich festgehalten, dass eine
  Addition der bei dieser funktionellen Beurteilung ermittelten Stundenwerte mit den der Mindesteinstufung zugrunde liegenden
  Zeitwerten nicht zulässig ist.“ Die Aussage steht also als Wiedergabe der Materialien im Rechtssatz; der Rechtssatz stützt sich auf
  die Fassung BGBl I 1998/111 (Norm „BPGG §4a idF BGBl I 1998/111“), Abs 1 bis 3 wurden danach geändert (BGBl I 2001/69). Der OGH
  stellt in 10 ObS 356/99x (Volltext) nur fest, dass die Mindesteinstufung eine höhere Stufe aus der funktionsbezogenen Beurteilung
  nicht ausschließt, und gibt die Materialien wieder.
* **Vorschlag:** In Frage und Befund „nach den Materialien, die der OGH in RS0113680 wiedergibt“; im Kopf einen Satz, dass der
  Rechtssatz zur Fassung 1998 ergangen ist und das Modell ihn auf die geltende Fassung überträgt (Lesart; Abs 7 trägt den Kern).

## Klasse 3: fehlende Grenzen, Beispiele, schwache Modellierung

### 3.1 Dezimalzahl-Lesart der Blindheit liefert im Streifen der Abweichung ein „fest“

* **Ort:** `Einstufung.lean`, `blind`, `sehNr`, `einstufen`; Befund „Dezimalzahl und Bruch sagen bei der Blindheit nicht dasselbe“;
  Annahme (6).
* **Befund:** Das Gesetz nennt in § 4a Abs 5 Dezimalzahl und Bruch mit verschiedenem Wert (`blind_lesarten_verschieden`). Das Modell
  entscheidet für die Dezimalzahl (zutreffend als **Lesart** gekennzeichnet). Für einen Visus von 2/60 mit Quadrantenanopsie gibt
  `einstufen` aber `.fest` Stufe 3 (sehbehindert), obwohl nach der Bruch-Lesart Stufe 4 gilt; ebenso für 4/60 mit Hemianopsie und
  1/55 ohne Gesichtsfeldeinschränkung in der Gegenrichtung (hier fest Stufe 4, nach dem Bruch Stufe 3). Das Ergebnis trägt die Lesart
  nirgends. AGENTS.md verlangt: „Wer eine Wertung entscheidet, nennt die Annahme dort, wo der Leser das Ergebnis liest“, und der
  Ergebnistyp hat für Unentschiedenes einen Offen-Ausgang.
* **Vorschlag:** Entweder die Blindheit als `Wertung` führen (Dezimal und Bruch ergeben beide „ja“ oder „nein“, sonst `.offen`;
  der Streifen zwischen den Lesarten wird so sichtbar, `einstufen` gibt dort `.offen .s3 .s4`), oder die Lesart als Parameter
  von `sehNr` und im Docstring von `sehNr` und `einstufen` nennen. Ein Satz mit einem Beispielfall im Streifen (2/60, Quadrantenanopsie)
  zeigt den Unterschied am Ergebnis.

### 3.2 Schnittstelle für Offen-Ausgänge fehlt im eingecheckten Stand

* **Ort:** `Einstufung.lean`, `Ergebnis` (mit Konstruktor `offen`), `entscheiden`, `im_bereich`, `fest_bleibt`.
* **Befund:** AGENTS.md 3.2 („Schnittstelle für Offen-Ausgänge“) verlangt für neue Fach-Ergebnistypen mit offenem Ausgang eine
  Instanz `Verfeinerbar`, einen Satz `Monoton` und, wo möglich, `Exakt` aus `Grundlagen.WertungSchnittstelle`, und Entscheidung
  offener Wertungen mit `entscheideWertung`. Im eingecheckten Stand importiert `Einstufung.lean` das Modul nicht; `im_bereich` und
  `fest_bleibt` sind eigene Sätze mit eigenen Hilfssätzen (`aufloesen_mono`, `zuschlag_aufloesen`). Der Arbeitsbaum enthält dazu
  ungeprüfte Ergänzungen (`einstufen_monoton`, `einstufen_exakt`); sie wurden nicht gelesen und nicht gebaut.
* **Vorschlag:** Die Ergänzung nach eigener Durchsicht und vollem Gate in den Commit nehmen; der Kopf sagt dann zu Recht
  „monoton und exakt“.

### 3.3 Rechtssatz RS0113661 (zu BPGG § 4a Abs 5) nicht gelesen und nicht genannt

* **Ort:** `Einstufung.lean`, Abschnitt „Rechtsprechung“ („13 Treffer, zehn gelesen“).
* **Befund:** Die Norm-Abfrage `BPGG §4a Abs5` liefert zusätzlich RS0113661 (OGH 10 ObS 61/00v, 10 ObS 185/00d): „Einem Blinden
  gebührt nur dann ein höheres Pflegegeld als das der Stufe 4, wenn bei ihm aufgrund funktionsbezogener Beurteilung ein Pflegebedarf
  … von durchschnittlich mehr als 180 Stunden monatlich besteht und auch die für eine Einstufung in die Pflegegeldstufen 5 bis 7 …
  jeweils vorgesehenen weiteren Voraussetzungen erfüllt sind.“ Er stützt unmittelbar `keine_addition` (150 Stunden bleiben Stufe 4)
  und `hoehere_einstufung_gebuehrt` (190 Stunden mit außergewöhnlichem Aufwand: Stufe 5). Er steht nicht im Kopf; die drei
  ungelesenen Treffer der Abfrage `BPGG §4a` sind damit eine Lücke. Der Rechtssatz nennt als Norm auch „WrEinstV allg“ und
  „§ 4 WPGG“, ist also als Rechtssatz zum Wiener Recht mit Norm BPGG § 4a Abs 5 zu kennzeichnen.
* **Vorschlag:** Im Kopf zitieren (wörtlich, mit der Einschränkung zum Wiener Recht) und als Beleg für das Zusammenspiel von
  Mindeststufe 4 und den Stufen 5 bis 7 nennen; die Abfrage mit `--anzahl 20` wiederholen und alle 13 Treffer lesen.

### 3.4 Kein Stichtag: Der Zuschlag von 45 Stunden gilt erst seit 1. Jänner 2023

* **Ort:** `Einstufung.lean`, `zuschlagStunden`, `Fall` (nur `alter`), Befund „Der Zuschlag hängt am Alter“; die Frage
  `frage_demenz_zuschlag` und `frage_fuenfzehnter_geburtstag`.
* **Befund:** § 9 Abs 5 EinstV: „§ 1 Abs. 6 in der Fassung der Verordnung BGBl. II Nr. 426/2022 tritt mit 1. Jänner 2023 in Kraft.“
  Vor diesem Tag galt ein anderer Wert (der OLG-Rechtssatz RW0000894 aus 2017 spricht von höchstens 25 Stunden). Der Kopf nennt das
  Inkrafttreten, aber Annahmen, `Fall` und Fragen enthalten keinen Stichtag: Das Modell würde den heutigen Zuschlag auf
  Stichtage vor 2023 anwenden (SKILL 2.6: „Jeder Betrag gilt ab einem Tag“).
* **Vorschlag:** In die Annahmen: „Stichtag 1. Jänner 2023 oder später“; bei den Fragen „heute“ vermerken. Alternativ `Fall` ein
  Feld `stichtag` oder die Aussage „nur für Stichtage ab 2023“ im Docstring von `zuschlagStunden`.

### 3.5 Beispiele erreichen nicht jeden Ausgang von `sehNr` und `mindestAus`

* **Ort:** `Einstufung.lean`, `sehNr`, `mindestAus`; die Sätze `visus_grenzen`, `kind_unter_drei`, `hoehere_einstufung_gebuehrt`,
  `rollstuhl_stufen`.
* **Befund:** Der Zweig „hochgradig sehbehindert, nicht blind: Mindeststufe 3“ kommt in keinem Beispiel als Stufe vor
  (`visus_grenzen` prüft nur `sehbehindert` als Bool). Auch das Zusammenspiel `max` aus Rollstuhl und Sehen (etwa Rollstuhl mit
  Stufe 5 und Blindheit Stufe 4) hat kein Beispiel; Taubblindheit unter drei Jahren ebenso nicht. Die Nicht-Leerheitsregel verlangt
  jeden Ausgang jeder Entscheidungsfunktion.
* **Vorschlag:** `einstufen (erwachsen { minutenMonat := stunden 10 } { keinBefund with visus := ⟨1, 20⟩ }) = .fest .s3`
  (Visus 0,05 ohne Gesichtsfeldeinschränkung, mit den dazugehörigen `decide`-Prüfungen), dazu ein Fall `rollstuhl := .ja`,
  `obereExtremitaeten := .ja` und `blinderBefund` mit Ergebnis Stufe 5.

## Klasse 4: Prosa, Kleinigkeiten

### 4.1 `Pflegegeld.lean`: Satz „Der Erschwerniszuschlag ist nicht modelliert“ ist überholt

* **Ort:** `AustrianLawLean/BPGG/Pflegegeld.lean` Zeile 60 (Abschnitt „Rechtsprechung“, nach RS0126109).
* **Befund:** Der Zuschlag ist jetzt in `Einstufung.lean` modelliert (`Fall.verhaltensstoerung`); der Abschnitt „Nicht modelliert“ im
  selben Kopf wurde geändert, dieser Satz nicht. Außerdem ist der erste Aufzählungspunkt der geänderten Zeile ein Satzfragment
  („Die Richtwerte der Einstufungsverordnung für die Betreuung.“).
* **Vorschlag:** „(Der Erschwerniszuschlag steht in `AustrianLawLean.BPGG.Einstufung`.)“; das Fragment mit dem Folgesatz verbinden.

### 4.2 `nie_unter_paragraph4_und_mindeststufe` entfaltet nur die Definition und sagt es nicht

* **Ort:** `Einstufung.lean`, `nie_unter_paragraph4_und_mindeststufe`; Befund „Allgemein liegt die Einstufung … nie unter § 4 … und
  nie unter der Mindeststufe“.
* **Befund:** `nrAus` ist das `max` der beiden Größen; der Satz ist `le_max_left`/`le_max_right` nach `simp`. Das ist für den
  Leser ein Befund über die Rechtsfolge des § 4a Abs 7, in Wahrheit aber die Definition. SKILL 2.6: Sätze, die nur eine Definition
  entfalten, müssen im Docstring so ausgewiesen sein.
* **Vorschlag:** Docstring: „entfaltet nur die Definition `nrAus`; die Rechtsaussage steht in § 4a Abs 7 (zitiert im Kopf)“.

### 4.3 RS0113004: Quelle für die Übertragung auf das BPGG genauer nennen

* **Ort:** `Einstufung.lean`, Abschnitt „Rechtsprechung“ und „Spannungen“.
* **Befund:** Der zweite Satz des Rechtssatzes nennt wörtlich „§ 7 WrEinstV“ und „§ 4a Abs 4 bis 6 **WPGG**“; die Entscheidung
  10 ObS 121/99p betraf (auch) das Wiener Recht. Der erste Satz („sowohl nach den Bestimmungen des BPGG wie auch nach denen des
  WPGG“) und 10 ObS 45/26d Rn 4 und 8 tragen die Übertragung aber ausdrücklich auf § 4a Abs 4 bis 6 BPGG. Der Beschluss
  entscheidet dort einen Fall zu Abs 4 (Sehbeeinträchtigung eines Kindes, geboren Juli 2023; Pflegebedarf 26 beziehungsweise
  36 Stunden), keinen zu Abs 5 oder 6.
* **Vorschlag:** In den Spannungen als Rechtsprechung zusätzlich 10 ObS 45/26d Rn 4 zitieren („nach § 4a Abs 4 bis 6 BPGG jedenfalls
  die Vollendung des dritten Lebensjahres des Kindes voraussetzt“) und vermerken, dass er (Zurückweisung mangels erheblicher
  Rechtsfrage) einen Fall zu Abs 4 betraf; die Übertragung auf Abs 5 und 6 folgt aus dem Rechtssatz und den Materialien.

### 4.4 Abfrage `BPGG §4 Abs4` liefert nur die aufgehobene Stammfassung

* **Ort:** `Einstufung.lean`, Abschnitt „Rechtsprechung“ („sieben Treffer, alle gelesen“); `stand.json`, `judikatur` „BPGG §4 Abs4“.
* **Befund:** Alle sieben Treffer (RS0114444, RS0106703, RS0109577, RS0053138, RS0109576, RS0042068 und RS0109574) betreffen den früheren
  § 4 Abs 4 („Mitteilung“ über die Differenz zur Stufe 2) beziehungsweise die Hilfe-Fixwerte; keiner betrifft den geltenden Abs 4
  (Funktionseinschränkungen der Kinder). Der Kopf sagt nicht, dass es zum Zuschlag für Kinder (Abs 3 und 4) keine gefundene
  Rechtsprechung gibt.
* **Vorschlag:** Ergebnis in den Kopf („keine Rechtsprechung zum Zuschlag nach Abs 3 und 4 gefunden; die Treffer betreffen den
  früheren Abs 4“); die Überwachung in `stand.json` mit dieser Notiz versehen.

### 4.5 „Hebt die Stufe nie ab“ falsch formuliert

* **Ort:** `Einstufung.lean`, Befund „Der Zuschlag hängt am Alter“ („Er hebt die Stufe nie ab (`zuschlag_senkt_nie`)“) und
  Docstring `mitZuschlag_mono` („Der Zuschlag hebt die Stufe nach § 4 nie ab“).
* **Befund:** Der Satz beweist, dass der Zuschlag die Stufe nie **senkt**; „abheben“ sagt das Gegenteil oder nichts.
* **Vorschlag:** „Er senkt die Stufe nie“.

### 4.6 Zuschlag für Kinder: „wenn“ als „genau dann, wenn“ nicht als Lesart ausgewiesen

* **Ort:** `Einstufung.lean`, `zuschlagGreift` (Vorschrift `2 ≤ f.funktionseinschraenkungen`).
* **Befund:** § 4 Abs 4: „Der Pauschalwert gemäß Abs. 3 ist anzuwenden, wenn behinderungsbedingt zumindest zwei voneinander
  unabhängige, schwere Funktionseinschränkungen vorliegen.“ Das Gesetz sagt „wenn“; das Modell rechnet „genau dann, wenn“. Das ist
  nach dem Wortlaut („schwerst behinderte Kinder“, Abs 3) naheliegend, aber eine Lesart.
* **Vorschlag:** In die Annahmen (3) „(Lesart: genau dann; Rechtsprechung dazu nicht gefunden)“.

### 4.7 Verhaltensstörung vermischt die Voraussetzung der Behinderung (Abs 5) mit den Faktoren (Abs 6)

* **Ort:** `Einstufung.lean`, `Fall.verhaltensstoerung` („schwere geistige oder schwere psychische Behinderung, deren Defizite sich in
  Summe als schwere Verhaltensstörung äußern“).
* **Befund:** Abs 5 verlangt eine schwere geistige oder psychische Behinderung, Abs 6 beschreibt die pflegeerschwerenden Faktoren
  („in Summe als schwere Verhaltensstörung“). RS0126109 betrifft nur Abs 6. Das Modell führt beides in einer `Wertung`; AGENTS.md
  trennt Tat- und Rechtsfrage nur, wo sie berechenbar sind, hier sind es zwei Wertungen. Der OLG-Rechtssatz RW0000894 (zu Abs 6,
  „schwer“ verlangt eine Mindestintensität, kein allzu restriktiver Maßstab) liegt unter der Norm `BPGG §4 Abs6` und steht nicht im Kopf.
* **Vorschlag:** Entweder die Zusammenlegung ausdrücklich als Vereinfachung in „Nicht modelliert“ oder „Annahmen“ nennen,
  oder zwei Felder führen.

### 4.8 `Mindestbefund.taub` und `inkontinenz` als `Bool`

* **Ort:** `Einstufung.lean`, `Mindestbefund`.
* **Befund:** „Hörvermögen so hochgradig eingeschränkt, daß eine verbale und akustische Kommunikation mit der Umwelt nicht möglich
  ist“ (§ 4a Abs 6) enthält eine Wertung; ein `Bool` schließt `.offen` aus. Keine Voreinstellung, daher regelkonform; es ist
  ehrlicher, als Tatsache aus dem Gutachten zu kennzeichnen (Annahmen) oder als `Wertung` zu führen.
* **Vorschlag:** Im Docstring „Feststellung des Gutachtens“ ergänzen.

### 4.9 Gegenprobe `additionGegenprobe`: Zeitwerte ohne Beleg

* **Ort:** `Einstufung.lean`, `additionGegenprobe` (Stufe 3: 120 Stunden und eine Minute, 4: 160 Stunden und eine Minute, 5: 180
  Stunden und eine Minute).
* **Befund:** Die Werte sind „der kleinste Wert, der die Stufe trägt“ und im Docstring so erklärt; was die Materialien (RV 1186 BlgNR
  20. GP 13) unter „Zeitwerten der Mindesteinstufung“ verstehen, wurde nicht gelesen. Der Ausgang des Beispiels (Stufe 5) hängt
  nicht daran (es genügen mehr als 30 Stunden), die Formulierung „die verbotene Addition ergäbe Stufe 5“ in Frage und Befund ist
  aber eine Aussage über das Verbotene.
* **Vorschlag:** „bei Zeitwerten von mindestens 31 Stunden“ oder die Materialien lesen und die Zeitwerte belegen.

### 4.10 Frage zu 2027: „Ja“ ohne Vorbehalt im ersten Satz

* **Ort:** `Fragen/Pflegegeld.lean`, `frage_pflegegeld_2027`.
* **Befund:** Die Antwort beginnt mit „Ja, nach der Rechnung des § 5 Abs 2 BPGG“ und nennt dann, dass die Verordnung nach § 5 Abs 3
  noch fehlt (der Vorbehalt steht, die Rechnung ist richtig: 592,60 mal 1,034 = 612,7484, gerundet 612,70). § 5 Abs 3 Satz 2 sieht
  ausdrücklich Rückwirkung vor.
* **Vorschlag:** Erster Satz „Nach der Rechnung des § 5 Abs 2 voraussichtlich ja“.

### 4.11 Anpassung: „Die Verordnungen rechnen nach dem Gesetz“ ist am BPGG-Anmerkungstext belegt

* **Ort:** `Anpassung.lean`, Befund „Die Verordnungen rechnen nach dem Gesetz (`regel_trifft_verordnungen`)“.
* **Befund:** Verglichen werden die Beträge in den Anmerkungen zu § 5 Abs 1 mit der Rechnung; die Verordnungen von 2020 bis 2025 mit
  den Beträgen (BGBl. II Nr. 348/2019, 576/2020, 590/2021, 459/2022, 407/2023, 417/2024) wurden nicht gelesen (nur Art. 3 § 1 der
  Verordnung BGBl. II Nr. 263/2025 im Modul `Pflegegeld`). Die Rechnung stimmt mit allen 49 Beträgen (von mir nachgerechnet); die Aussage
  über „die Verordnungen“ ist eine über die Anmerkungen.
* **Vorschlag:** „Die in den Anmerkungen zu § 5 Abs 1 genannten Beträge“.

### 4.12 Beispiele verlassen sich auf Voreinstellungen von `Pflegebedarf`

* **Ort:** `Einstufung.lean`, `demenzFall`, `kindFall`, `jugendFall`, `erwachsen` und die Sätze mit `{ minutenMonat := … }`.
* **Befund:** `Pflegegeld.Pflegebedarf` (bestehendes Modul) hat `dauertSechsMonate := true` und weitere Voreinstellungen; die neuen
  Beispiele setzen sie stillschweigend voraus. AGENTS.md verlangt für neue Module, Voreinstellungen von Beispielen in
  ausdrücklichen `muster`-/`beispiel`-Definitionen zu führen. Der Ratchet betrifft den Bestand, `Fall` und `Mindestbefund` sind ohne Verstoß.
* **Vorschlag:** `beispielBedarf (h : Nat) : Pflegebedarf := { minutenMonat := stunden h, dauertSechsMonate := true }` und in den
  Beispielen verwenden.

## Geprüft und in Ordnung

* Alle Altersgrenzen und Schwellen beidseitig abgesichert (`zuschlag_alter_grenzen`, `rollstuhl_stufen`, `kind_unter_drei`,
  `visus_grenzen` für alle acht Schwellen, `hilfe_und_betreuung_grenze`, `kinder_zwei_einschraenkungen`, `runden10_grenze`).
* `blind_lesarten_verschieden`: 1/60 < 0,02, 2/60 > 0,03, 4/60 > 0,06, 6/60 = 0,1; die Beispiele 1/55, 2/60, 4/60 stimmen.
* `fuenfzehnter_geburtstag` (175, 145, 100 Stunden → Stufe 4, 3, 2) und die Einschränkung („Grundbedarf bleibt gleich“) richtig
  ausgewiesen; ebenso `zuschlag_demenz`, `hilfe_mit_zuschlag_oder_mindeststufe`, `offen_beispiele`.
* `einmal_runden_anders`: fünf von sieben Stufen weichen um genau 10 Cent ab, wie behauptet.
* Ehrlichkeit der Ergebnistypen: `einstufen` hat einen Offen-Ausgang; „feststehend schlägt offen“ (fehlende sechs Monate und
  `kindFall` mit offener Verhaltensstörung geben fest); 2028 liefert `none`, kein hochgerechneter Wert.
* `stand.json`: `NOR`-Nummern und Gesetzesnummern der Einträge (BPGG § 4a, § 18, EinstV § 1 und § 2, Kinder-EinstV § 1 und § 8,
  Faktor-Verordnungen) passen zu den Köpfen; `site/module.md` nennt nur vorhandene Sätze; `site/befunde.md` stimmt in den Zahlen
  (49 Beträge, fünf von sieben, 50 Stunden Hilfe; Stufe 4 statt 5).
* Hinweis zum Gate: `PLAN.md` ist in diesem Satz von Änderungen nicht angefasst (AGENTS.md 2: „`PLAN.md` … aktualisieren“); es
  enthält allerdings keinen offenen Punkt zu BPGG, der abzuhaken wäre.

## Nicht geprüft

* Ob eine Verordnung nach § 5 Abs 3 für 2027 am 12. Dezember 2026 schon kundgemacht ist (über Titelsuche „Kalenderjahr 2027“: nein).
* Die Wortlaute der Faktor-Verordnungen 2020 bis 2024 (nur über die 49 Beträge); `NOR40265962` (2025), `NOR40272341` (2026),
  `NOR40281407` (2027) gelesen.
* Die Materialien (RV 1186 BlgNR 20. GP) und das Schrifttum (Greifeneder/Liebhart).
* Webseitenbau (`verify/check_links.sh`), Namensauflösung der Code-Schrift in den Köpfen, Lean-Beweise (kein Build).
* Die nicht eingecheckten Änderungen im Arbeitsbaum (siehe oben).

Keine Rechtsauskunft. Siehe README.

## Zusammenfassung

| Klasse | Anzahl | Funde |
|--------|--------|-------|
| 1 (falsches Recht, falsches Ergebnis) | 0 | |
| 2 (Behauptung nicht gedeckt) | 1 | 2.1 |
| 3 (fehlende Grenzen, schwache Modellierung) | 5 | 3.1 bis 3.5 |
| 4 (Prosa) | 12 | 4.1 bis 4.12 |

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `frage_blind_keine_addition` und `site/befunde.md`: „nach den Gesetzesmaterialien, die der OGH in RS0113680 wiedergibt“. Kopf von `BPGG/Einstufung.lean`: Der Rechtssatz nennt die Fassung BGBl. I Nr. 111/1998 als Norm; die Übertragung auf die geltende Fassung ist als Lesart ausgewiesen. Docstring von `additionGegenprobe` ebenso. |
| 3.1 | Nicht als Wertung umgebaut: Ob Dezimalzahl oder Bruch gilt, ist eine Rechtsfrage zum Wortlaut, keine Wertung im Einzelfall; das Modell folgt der Dezimalzahl als gekennzeichnete Lesart (Annahme 6). Sichtbar gemacht, wo der Leser das Ergebnis liest: Docstrings von `sehNr` und `einstufen`, neue Definition `sehNrBruch` und Satz `blind_lesart_am_ergebnis` (2/60 mit Quadrantenanopsie: im Modell fest Stufe 3, nach dem Bruch Mindeststufe 4; 1/55 umgekehrt), Kopf (Befund zur Blindheit). Die Frage steht im PR unter „Offene Fragen“. |
| 3.2 | Bei der Endprüfung ergänzt: `Verfeinerbar`-Instanz für `Ergebnis`, `ergebnis_maximal`, `einstufen_monoton`, `einstufen_exakt`, Beispiel zu `WertungSchnittstelle.offen_gdw`; ganzer Gate danach. |
| 3.3 | RS0113661 im RIS nachgelesen und im Kopf zitiert (mit dem Hinweis, dass er zum Wiener Recht ergangen ist), als Stütze von `keine_addition` und `hoehere_einstufung_gebuehrt`; auch in `frage_blind_keine_addition`. |
| 3.4 | Annahme 8: Stichtag ab 1. Jänner 2023, mit wörtlichem Zitat von § 9 Abs 5 EinstV (`NOR40253941`, in `stand.json`). |
| 3.5 | Satz `mindeststufe_ausgaenge`: hochgradig sehbehindert (1/20) fest Stufe 3; Rollstuhl mit oberen Extremitäten und blind: Stufe 5 (Maximum, keine Summe); taubblind mit zwei Jahren 0, mit drei Jahren 5. |
| 4.1 | `BPGG/Pflegegeld.lean`: „(Der Erschwerniszuschlag steht in `AustrianLawLean.BPGG.Einstufung`.)“; das Satzfragment verbunden. |
| 4.2 | `nie_unter_paragraph4_und_mindeststufe` als „Ausgewiesen“ gekennzeichnet (entfaltet `nrAus`), ebenso im Kopf. |
| 4.3 | Kopf zitiert jetzt auch den zweiten Satz von RS0113004 und sagt, dass er das WPGG nennt, der Rechtssatz aber zu BPGG § 4a Abs 4 bis 6 indiziert ist. Die Kette 10 ObS 121/99p; 10 ObS 45/26d (30. 6. 2026) ist im RIS bestätigt; Einzelheiten aus dem Volltext des Beschlusses sind nicht übernommen. |
| 4.4 | Kopf: Die Treffer zu „BPGG §4 Abs4“ betreffen den früheren Abs 4; zum Zuschlag für Kinder keine Rechtsprechung gefunden. Notiz in `stand.json`. |
| 4.5 | „senkt die Stufe nie“ (Kopf und Hilfssatz). |
| 4.6 | Annahme 3: „genau dann, wenn“ als Lesart des „wenn“ in § 4 Abs 4. |
| 4.7 | Annahme 7: Zusammenlegung von Abs 5 und Abs 6 in einer Wertung als Vereinfachung ausgewiesen. |
| 4.8 | Docstrings von `inkontinenz` und `taub` und Annahme 9: Feststellungen des Gutachtens. |
| 4.9 | Docstring von `additionGegenprobe`: Zeitwerte der Materialien nicht gelesen; für das Beispiel genügt jeder Zeitwert über 30 Stunden. |
| 4.10 | `frage_pflegegeld_2027`: „Ja, nach der Rechnung des § 5 Abs 2 BPGG voraussichtlich (festgestellt ist der Betrag noch nicht)“. |
| 4.11 | Befund im Kopf von `BPGG/Anpassung.lean`: „Die festgestellten Beträge folgen der Rechnung des Gesetzes“. |
| 4.12 | Nicht geändert: Die Voreinstellungen gehören zur bestehenden Struktur `Pflegegeld.Pflegebedarf`; die Beispiele stehen in eigenen Definitionen (`demenzFall`, `jugendFall`, `kindFall`, `erwachsen`), und `ohne_sechs_monate_keine_stufe` setzt `dauertSechsMonate := false` ausdrücklich. |

Zusätzlich bei der Endprüfung: zu jedem allgemeinen Satz in `BPGG/Anpassung.lean` und `BPGG/Einstufung.lean` ein `example`, das ihn auf Beträge oder Fälle anwendet.
