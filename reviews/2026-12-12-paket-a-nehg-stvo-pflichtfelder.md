# Semantisches Review vom 12. Dezember 2026: Paket A (Issues #893 und #882): Pflichtfelder in `NEHG.Entlastung.Antrag` und `StVO.Geschwindigkeit.Umstaende`

Geprüft nach `AGENTS.md` (3.2, Kernlogik-Regeln, Ratchet) und `.agents/skills/semantische-pruefung/SKILL.md`; Anforderungen: `paket/issues-881-893-empfehlungen.md`, Abschnitte #893 und #882 (Option 1 und 3 (i) bzw. Option 1). Gegenstand sind die **ungestagten** Änderungen im Arbeitsbaum auf `88965ef` (11 Dateien): `NEHG/Entlastung` (sechs Felder von `Antrag` ohne Voreinstellung, neues Muster `musterAntrag`), `NEHG/Preis` (Docstring von `ausgang`, neuer Satz `ausgang_vorjahr_null`), `StVO/Geschwindigkeit` (vier Felder von `Umstaende` ohne Voreinstellung, neues Muster `gemessenErstmals`, geänderte Beweise in `erstmalig_dauer_gdw`, `vorgeschichte_nie_kuerzer`, `geschwindigkeit_allein_entscheidet_nicht` mit Hilfsaussage `hZ3`), sieben Aufruferdateien (`MinStG/Agrardiesel`, `Faelle/Tankfuellung`, `Faelle/Verkehrskontrolle`, `Faelle/Lenkerauskunft`, `Fragen`, `Fragen/Geschwindigkeit`, `Praxisfaelle/EntziehungMindestdauer`) und `verify/bool_defaults.json` (zwei Einträge entfallen, 1476 auf 1467).

Im Arbeitsbaum geändert habe ich zwei Docstrings: `AustrianLawLean/NEHG/Preis.lean` (`ausgang`: ein Zitat in „…“ war kein Normwortlaut, siehe Fund 1) und `AustrianLawLean/StVO/Geschwindigkeit.lean` (Feld `fruehereZ4BinnenVierJahren`: Bedeutung von `none` und `some false` steht jetzt im Feld, weil die Voreinstellung entfallen ist). **Keine Definition, kein Satz und kein Beweis des Autors ist geändert.** Keine git- oder gh-Schreibaktion, kein Issue; `PLAN.md`, `AGENTS.md`, `CORRECTIONS.md`, `paket/`, `paper/` unberührt.

## Gesamturteil: committen: ja

**Das Verhalten bleibt an jeder Aufrufstelle exakt erhalten; die beiden Muster geben genau die alten Voreinstellungen; die Sätze sind unverändert; `ausgang_vorjahr_null` ist richtig und als Festlegung des Modells ausgewiesen.** Kein Fund der Klasse 1, 2 oder 3. Mutationstest: **46 von 46 nicht äquivalenten Mutanten getötet** (61 Mutanten, 15 überlebende sind Invarianzaussagen oder schwache Ungleichungen, siehe unten; alle 18 Mutanten an den neuen Mustern getötet).

1. **Rechtslage (Klasse 1): kein Fund.** Prüfauftrag 2.
2. **Verhalten (Klasse 2): kein Fund.** Prüfauftrag 1: Rückrechnung aller Aufrufstellen gegen `HEAD`, 0 Abweichungen.
3. **Sätze (Klasse 3): kein Fund.** Alle Sätze unverändert; nur Namen der Argumente und Hilfsschritte der Beweise geändert (Prüfauftrag 3).
4. **Klasse 4, im Arbeitsbaum behoben:** (a) Das Zitat „durchschnittlichen Veränderung“ im neuen Docstring von `ausgang` stand in „…“, ist aber nicht Normwortlaut (§ 10 Abs 2 NEHG 2022 sagt „durchschnittliche Veränderung“); `tools/zitate.py` meldete es. Jetzt »…« mit sprachlich richtigem Satz; zugleich „kommt im Gesetz nicht vor“ zu „ist im Gesetz nicht geregelt“ (der Wortlaut sagt zum Index 0 nichts, er schließt ihn nicht aus). (b) Das Feld `fruehereZ4BinnenVierJahren` erklärte nur `some true`; mit der Voreinstellung `none` entfiel die einzige Stelle neben dem Muster, an der `none` (keine frühere Übertretung) stand; ergänzt.
5. **Klasse 4, nicht behoben (Notiz):** Das Beispiel `prognose_beispiel` (Zeile mit `fruehereZ4BinnenVierJahren := some true`, 45 km/h, Prognose 8) unterscheidet `some true` nicht von `some false`, weil beide mit Prognose 8 auf 8 Monate kommen (Mutant H21 überlebt); vorher gleich. Die Unterscheidung tragen `raser_81_im_ortsgebiet` und `vorgeschichte_nie_kuerzer`. Kein Issue.
6. **Mutationstest:** 61 Mutanten (ohne drei Kontrollläufe): **46 getötet, 15 überlebt, alle 15 Aussagen, die für beide Werte gelten** (siehe Abschnitt 4).

## Werkzeuge und Quellen

* **RIS:** `python3 tools/ris.py "Führerscheingesetz" § 7`, `§ 26`; `"Nationales Emissionszertifikatehandelsgesetz 2022" § 24`, `§ 10` (je einmal; Fassung vom 12. 12. 2026). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Judikaturabfrage nötig (reine Modellfrage, keine neue Rechtsaussage).
* **Gelesen:** `AGENTS.md` (3.2, Ratchet), Vorlage `reviews/2026-12-12-ap204-eingriff-wertung.md`, die Abschnitte #893 und #882 in `paket/issues-881-893-empfehlungen.md`, der volle Diff der 11 Dateien, `entziehung`, `entziehungZ3`, `entziehungMitWertung`, `ausgang`, `ausgang_gdw`.
* **Verhaltensvergleich:** Skript im Scratchpad (`scratchpad/rev/rev.py`), unabhängig vom Autor: Es liest je geänderter `.lean`-Datei den Stand von `HEAD` und den Arbeitsbaum, rechnet die Umstellung zurück (`{ muster with x := v }` zu `{ x := v }`, jedes Vorkommen von `musterAntrag`/`gemessenErstmals` mit oder ohne Namensraum zu `{}`) und vergleicht die beiden Wortfolgen (`difflib`).
* **Mutationstest:** Schattenkopien außerhalb des Arbeitsbaums (`scratchpad/pa/mutpa.py` auf `scratchpad/mutlib.py`, Symlink-Overlay auf die gebauten `.olean`-Dateien; je Mutant das Modul und danach die Abnehmer als Quelldateien gegen das mutierte `.olean`; zwei Läufe gleichzeitig, `MemoryMax=4G`). Kontrolle: drei Läufe der unveränderten Dateien (`K00_ENT`, `K00_PRE`, `K00_GES`) bauen ohne Fehler.
* **Gate:** siehe unten.

## Die Prüfaufträge

### (1) Verhaltenserhalt

**Alte Voreinstellungen gegen die Muster.** `HEAD`: `Antrag`: `gasoel`, `landForstVerwendung`, `betriebsinhaber := true`, `handelsteilnehmerOhneEigenverbrauch`, `inSchwierigkeiten`, `rueckforderungOffen := false`. `musterAntrag := ⟨true, true, true, false, false, false⟩` in der Feldreihenfolge der Struktur: gleich. `HEAD`: `Umstaende`: `technischGemessen := true`, `fruehereZ4BinnenVierJahren := none`, `fruehereZ3BinnenVierJahren := false`, `zugleichAlkoholdelikt := false`. `gemessenErstmals := ⟨true, none, false, false⟩` in der Feldreihenfolge: gleich.

**Rückrechnung.** Ergebnis des Skripts nach der Rückrechnung, Wortfolge gegen `HEAD`:

| Datei | Abweichungen nach Rückrechnung |
| --- | --- |
| `Faelle/Lenkerauskunft`, `Faelle/Tankfuellung`, `Faelle/Verkehrskontrolle`, `Fragen`, `Fragen/Geschwindigkeit`, `MinStG/Agrardiesel`, `Praxisfaelle/EntziehungMindestdauer` | **0** (Wortfolge identisch zu `HEAD`) |
| `NEHG/Entlastung` | 7: die sechs entfallenen `:= true`/`:= false` und die neue Definition `musterAntrag` mit Docstring |
| `NEHG/Preis` | 2: Docstring von `ausgang` und der neue Satz `ausgang_vorjahr_null` |
| `StVO/Geschwindigkeit` | 10: die vier entfallenen Voreinstellungen, die Definition `gemessenErstmals` mit Docstring und die geänderten Beweise (`simp only [entziehung, gemessenErstmals, …]` in `erstmalig_dauer_gdw`, `simp_all [gemessenErstmals]` in `vorgeschichte_nie_kuerzer` und `geschwindigkeit_allein_entscheidet_nicht`, `hZ3`) |

Das heißt: In allen sieben Aufruferdateien ist jede Änderung genau die Ersetzung `{}` zu Muster beziehungsweise `{ x := v }` zu `{ Muster with x := v }`; nichts anderes ist verändert, kein Wert vertauscht, kein Satztext verändert. In `StVO/Geschwindigkeit` und `NEHG/Entlastung` sind **nur** Struktur, Muster, Docstrings und Beweisschritte anders. Die Sätze selbst stehen unverändert da (bis auf den Namen des Musters).

**Fremde Strukturen.** `{ x := v }` mit Zielstruktur ungleich `Umstaende`/`Antrag` (etwa `Alkohol.entziehungsdauer .abs1b {} { auchZ4bisZ6 := true }`, `StVO.Alkohol.stufe {}` in `Fragen`, `KFG.Zulassungsbesitzer.ueberlassenErlaubt … {}` in `Faelle/Lenkerauskunft`) sind unverändert (die Rückrechnung findet dort keinen Unterschied; hätte der Autor sie fälschlich umgeschrieben, ergäbe es einen Typfehler im Build).

**Übersehene Aufrufer.** `grep -rn` nach `Umstaende`, `Antrag`, `entziehung`, `entziehungMitWertung`, `schwererVerstossProbezeit`, `entlastungCent`, `berechtigt` in `AustrianLawLean`, `verify`, `tools`: alle Aufrufer außerhalb der beiden Module sind in den sieben Dateien; Importeure von `NEHG.Entlastung`: `Agrardiesel`, `Tankfuellung`, `Fragen/Kraftstoff` (letzteres hat keinen `Antrag`); Importeure von `StVO.Geschwindigkeit`: `Fragen`, `Fragen/Geschwindigkeit`, `Faelle/Verkehrskontrolle`, `Faelle/Lenkerauskunft`, `Praxisfaelle/EntziehungMindestdauer`, `StVO/Strafen` (ohne Aufruf). Es gibt keine Voreinstellung mehr; ein übersehener Aufrufer mit `{}` wäre ein Übersetzungsfehler. Der Build ist grün (2927 Jobs).

**Praxisfall.** `Praxisfaelle/EntziehungMindestdauer.umstaende` war `{ technischGemessen := true, fruehereZ4BinnenVierJahren := some false }`, jetzt `{ gemessenErstmals with … }` mit denselben zwei Feldern; `fruehereZ3BinnenVierJahren` und `zugleichAlkoholdelikt` bleiben `false` wie früher.

**Docs.** `site/*.md`, `README`, `AGENTS.md`: kein Verweis auf `{}` oder auf die Voreinstellungen; `site/module.md` nennt keinen geänderten Namen. `PLAN.md` nennt in der Zeile zu PR #892 die Hinweise („sechs Bool-Voreinstellungen in `NEHG/Entlastung.lean` `Antrag`, `NEHG.Preis.ausgang` bei `vorjahr = 0`“); das ist Verlaufsprosa und bleibt als Geschichte stehen (Aufgabe des Hauptagenten, wenn er #893 und #882 abhakt).

### (2) Rechtliche Aussagen

* **`musterAntrag` (Docstring):** „Gasöl in der Land- und Forstwirtschaft, Betriebsinhaber, kein Ausschluss nach § 24 Abs 4 und 5“. Gegen § 24 NEHG 2022 (`NOR40279929`): Abs 4 schließt Handelsteilnehmer für nicht selbst verwendete Energieträger aus (Feld `handelsteilnehmerOhneEigenverbrauch`), Abs 5 die Unternehmen in Schwierigkeiten (Z 1) und mit nicht befolgter Rückforderungsanordnung (Z 2). **Stimmt.** Als Annahme des Beispiels ausgewiesen.
* **`gemessenErstmals` (Docstring):** „technisch gemessen, keine frühere Übertretung nach § 7 Abs 3 Z 3 oder Z 4 binnen vier Jahren, kein zugleich begangenes Alkoholdelikt“. Gegen § 7 Abs 3 Z 4 FSG (`NOR40236370`): „… überschritten hat und diese Überschreitung mit einem technischen Hilfsmittel festgestellt wurde“; gegen § 26 FSG (`NOR40277412`): Abs 2a Satz 2 und Abs 3 Satz 2 und 3 („innerhalb von vier Jahren“, „Eine nach Ablauf von vier Jahren seit der letzten Übertretung begangene derartige Übertretung gilt als erstmalig begangen“), Abs 3 erster Satz („oder auch eine Übertretung gemäß Abs. 1 oder 2 vorliegt“, Alkohol). **Stimmt.** Die Felddocstrings (`§ 26 Abs 3 Satz 2`, `§ 26 Abs 2a Satz 2`, `§ 26 Abs 3`) sind unverändert und stimmen mit dem Gesetz überein; mein Zusatz zu `none`/`some false` beschreibt, was `entziehung` tut (`none`, dann nach Qualifikation Z 2 ein Monat oder drei Monate; `some`, dann sechs Monate bei Qualifikation einer der beiden Übertretungen, sonst drei).
* **`ausgang` (Docstring) und `ausgang_vorjahr_null`:** § 10 Abs 2 (`NOR40262181`): „… die durchschnittliche Veränderung der Energiepreise … in den ersten drei Quartalen des laufenden Jahres ab 2022 bezogen auf das vorangegangene Kalenderjahr zu ermitteln“; „Überschreitet die durchschnittliche Veränderung einen annualisierten Wert von 12,5 Prozent“, „Unterschreitet … -12,5 Prozent“. Der Wortlaut regelt einen Vorjahresindex 0 nicht; die Veränderung bezogen auf 0 ist nicht erklärt. Die Aussage „im Gesetz nicht geregelt, die Funktion ist dort total, Festlegung des Modells, kein Befund“ ist daher richtig und ehrlich. Dass jeder positive laufende Wert „als Überschreitung“ gilt, ist der Grenzwert der Formel `9 · vorjahr < 8 · laufend`, nicht Rechtsaussage. Das Zitat „Überschreitet … 12,5 Prozent“ im Docstring ist Normwortlaut mit Auslassung und wird von `tools/zitate.py` gefunden.
* **Zitate:** `python3 tools/zitate.py AustrianLawLean/NEHG/Preis.lean AustrianLawLean/NEHG/Entlastung.lean`: **OK** (nach Fund 1 behoben; vorher 1 Meldung). `tools/zitate.py AustrianLawLean/StVO/Geschwindigkeit.lean`: 20 Meldungen, **alle schon in `HEAD`** (Zitate aus VwGH-Entscheidungen, die `zitate.py` nicht prüfen kann; das Werkzeug meldet bei Urteilen ohne NOR-Nummer, wie `AGENTS.md` sagt); keine in neuem Text.

### (3) `ausgang_vorjahr_null` und die geänderten Beweise

* **`ausgang_vorjahr_null (l : Nat) : ausgang 0 l = if 0 < l then .halbiert else .unveraendert`.** Mathematisch: `9 · 0 < 8 · l` gilt genau für `0 < l`; sonst ist `8 · l < 7 · 0` falsch (nichts ist kleiner als 0) und das Ergebnis `.unveraendert`. Der Beweis (`by_cases`, `omega`, `simp`) ist kurz und stimmt. Der Satz ist ein Sonderfall von `ausgang_gdw` (für jeden Index), aber nicht überflüssig: er sagt es für den Rand ausdrücklich. Der Docstring weist ihn als „Festlegung des Modells, kein Befund“ aus. Nicht leer: Mutanten P3 bis P6 (siehe unten) werden vom Satz selbst getötet.
* **`erstmalig_dauer_gdw`:** `gemessenErstmals` in die `simp only`-Liste aufgenommen, damit `entziehung s u gemessenErstmals` zu `entziehung s u ⟨true, none, false, false⟩` entfaltet; **Satz unverändert** (nur `{}` zu `gemessenErstmals`).
* **`vorgeschichte_nie_kuerzer`:** `simp_all [gemessenErstmals]` statt `simp_all`; Satz unverändert (`{ gemessenErstmals with technischGemessen := t, … }` für `{ technischGemessen := t, … }`).
* **`geschwindigkeit_allein_entscheidet_nicht` mit `hZ3`:** `hZ3 : entziehungZ3 { gemessenErstmals with technischGemessen := t } = .dauer (.mindestens 6)`. Richtig: `entziehungZ3` fragt zuerst `zugleichAlkoholdelikt` (`false`), dann `fruehereZ3BinnenVierJahren` (`false`), dann `.dauer (.mindestens 6)` (gelesen in `entziehungZ3`). Der frühere Schritt `entziehungZ3` in der `simp only`-Liste (`HEAD`) entfaltete dieselbe Definition; `hZ3` ersetzt das und hält `gemessenErstmals` lesbar. Satz unverändert (Aussage: bei `0 < u ≤ schwelleZ3 s` ist das Ergebnis bei offener Wertung genau `.offen (entziehung …) (.dauer (.mindestens 6))`; die Messung ändert nichts).
* **Sätze insgesamt:** In allen elf Dateien stimmen die Aussagetexte von Sätzen und Beispielen nach der Rückrechnung mit `HEAD` überein (Prüfauftrag 1); kein Satz ist schwächer, kein Beispiel durch eine triviale Aussage ersetzt.

### (4) Mutationstest

**61 Mutanten** (eine Ersetzung je Mutant), dazu drei Kontrollläufe (`K00`, unverändert: alle bauen).

| Gruppe | Mutanten | getötet | überlebt |
| --- | --- | --- | --- |
| `musterAntrag`: je ein Feld des Tupels gekippt (A1 bis A6: `gasoel`, `landForstVerwendung`, `betriebsinhaber`, `handelsteilnehmerOhneEigenverbrauch`, `inSchwierigkeiten`, `rueckforderungOffen`) | 6 | 6 | 0 |
| `gemessenErstmals`: `technischGemessen` falsch (G1), `fruehereZ4BinnenVierJahren` als `some false` (G2) und `some true` (G3), `fruehereZ3BinnenVierJahren` wahr (G4), `zugleichAlkoholdelikt` wahr (G5) | 5 | 5 | 0 |
| `ausgang` und `ausgang_vorjahr_null`: `<` zu `≤` (P1, P2), Ausgang des Satzes `.halbiert`/`.angehoben` vertauscht (P3), Bedingung `0 < l` zu `1 < l` (P4), `.unveraendert` als `.halbiert` (P5), Konstante in `ausgang` verschoben (P6, P7) | 7 | 7 | 0 |
| Überschreibungen in `entlastung_nur_betriebsinhaber` (B1 bis B6: je der Wert des Feldes gekippt) | 6 | 6 | 0 |
| Überschreibungen in den Aufruferdateien außerhalb der beiden Module (`Faelle/Verkehrskontrolle`, `Fragen/Geschwindigkeit`, `Praxisfaelle/EntziehungMindestdauer`, `Faelle/Tankfuellung`; C…) | 8 | 6 | 2 (C-`Fragen/Geschwindigkeit` 02 und 03) |
| Überschreibungen in `StVO/Geschwindigkeit` (H01 bis H29: Wert des Feldes in jeder `{ gemessenErstmals with … }`-Stelle gekippt, außer bei Variablen `t`, `f`) | 29 | 16 | 13 |
| **Summe** | **61** | **46** | **15** |

**Muster und Pflichtfelder:** alle 18 Mutanten der Gruppen A, G und P sowie die sechs der Gruppe B sind getötet, meist in der Datei des Moduls selbst (`decide` widerlegt die Aussage), also durch Sätze, die die Aussage tragen.

**Die 15 Überlebenden, einzeln.** Keiner ist eine Lücke des Pakets (CGeschw02 und CGeschw03 sind Zeilen 57 und 65 in `Fragen/Geschwindigkeit`); alle betreffen Sätze oder Beispiele, die **für beide Werte** wahr sind und vor dem Paket genauso standen:

* **Invarianzbeispiele (die Messung oder die frühere Z 3 ändert nichts):** H01, H05, H07 (81 km/h im Ortsgebiet beziehungsweise 91 km/h außerhalb mit `technischGemessen := false`: oberhalb der „jedenfalls“-Schwelle der Z 3 lit a braucht es keine Messung, der Satz gilt auch mit `true`), H09 (61 km/h mit früherer Z 3: Z 3 greift im Ortsgebiet erst über 80 km/h, bei 61 km/h rechnet `entziehung` nach Z 4; der Wert des Feldes ändert das Ergebnis dort nicht), H16 (35 km/h: keine Entziehung, gemessen oder nicht), H19 (81 km/h), H25 und CGeschw02 (Wertung `ja`: `entziehungZ3` hängt nicht an der Messung), CGeschw03 (95 km/h auf der Autobahn, über der Schwelle der Z 3 lit a von 90 km/h: keine Messung nötig, Aussage der Frage), H27 (53 km/h, Wertung `nein`, frühere Z 3: `entziehung` rechnet nach Z 4, die frühere Z 3 betrifft nur den Z-3-Zweig). Der Zweck dieser Beispiele ist gerade, dass das Ergebnis vom Wert des Feldes **nicht** abhängt; ein Mutant, der den Wert kippt, ändert deshalb die Wahrheit nicht. Die Unterscheidung für die Feldwerte tragen die gleichnamigen Sätze mit Wert `gemessenErstmals`.
* **Schwache Ungleichungen:** H12, H13 (`vorgeschichte_nie_kuerzer`, `a ≤ b ∧ b ≤ c`: vertauschte Werte für `b` und `c` erhalten `b ≤ c`), H14, H15 (`messung_nie_kuerzer`, `a ≤ b`: gleiche Werte für `a` und `b` erhalten `a ≤ b`). Die Sätze sind richtig, aber gegen diese Verschiebungen blind; die konkreten Werte sagen die Beispiele `raser_81_im_ortsgebiet` (Zeilen mit `some false`/`some true` bei 45 km/h: H02 und H03 töten) und `prognose_beispiel` (H17, H18, H20, H22 töten).
* **H21:** `prognose_beispiel`, 45 km/h mit `some true` und Prognose 8: `some false` gibt auch 8 (Mindestdauer 3 gegen 6, Prognose 8 überwiegt in beiden Fällen). Die Unterscheidung des Feldwerts liegt bei `raser_81_im_ortsgebiet` (H03 getötet).

Von den nicht überlebenden Überschreibungen in den Aufruferdateien kippt jede ein Ergebnis (Mutanten C… getötet in `Faelle/Verkehrskontrolle` 146, `Fragen/Geschwindigkeit` 58, `Praxisfaelle/EntziehungMindestdauer` 58 und 65, `Faelle/Tankfuellung` 140).

**Das Fehlen der Voreinstellung selbst** prüft kein Lean-Satz, sondern das Gate (`verify/kernlogik.py`, `verify/check_sources.sh`: Ratchet in `verify/bool_defaults.json`, jede neue Voreinstellung in diesen zwei Dateien wäre ein Fehler, weil ihr Bestand 0 und nicht mehr gelistet ist). Auch der Typ prüft es: Ein `{}` oder ein `{ x := v }` ohne die anderen Felder ist ein Übersetzungsfehler.

**Axiome:** `verify/Axioms.lean` ganz, keine Aufrufe von `native_decide`.

### (5) Docs, PLAN, Site

* `site/module.md`: Zeilen zu `NEHG/Entlastung.lean`, `NEHG/Preis.lean`, `StVO/Geschwindigkeit.lean` nennen Sätze, die alle noch existieren (nichts umbenannt). `ausgang_vorjahr_null` ist ein Randsatz, kein Hauptsatz; ich habe ihn nicht in die Liste aufgenommen.
* `verify/bool_defaults.json`: `NEHG/Entlastung.lean` (6) und `StVO/Geschwindigkeit.lean` (3) entfernt; Summe 1476 − 9 = **1467**, das Gate meldet „1467 Bool-Voreinstellungen in 267 Dateien (Bestand 1467)“. Die Liste hat 267 statt 269 Dateien, das Gate zählt 267.
* `PLAN.md`: in der Zeile zu PR #892 stehen die beiden Hinweise (Verlaufsprosa); der Hauptagent hakt #893 und #882 ab und trägt den neuen Bestand 1467 ein (Aufgabe des Hauptagenten, nicht von mir geändert).

## Offen, ohne Folgen für den Commit

* **PLAN:** Bestand der Bool-Voreinstellungen 1476 auf 1467 und Abhaken von #893/#882 (Hauptagent). Die Schlusszeile von #893 an Harald („Antwort für Issue“) gilt erst nach dem Review und dem Push (`AGENTS.md`, Issues).
* **Notiz zu H21** (Prosa der Beispiele): siehe Fund 5, kein Issue.

## Issue-Kandidaten

Keine. Die im Paket gewählte Option 1 für `Antrag` lässt `inSchwierigkeiten` als `Bool` (Option 2 des Pakets, `Wertung`, ist dort begründet verworfen: die Leitlinien-Kriterien sind überwiegend Tatsachen); das Review findet keinen neuen Grund dagegen.

## CORRECTIONS.md-Kandidat

**Keiner.** Kein veröffentlichtes Ergebnis ändert sich: Die Rückrechnung zeigt, dass jede Aufrufstelle denselben Sachverhalt (die alten Voreinstellungen) wie vorher ausdrückt und dass kein Satz oder Beispiel verändert ist; `ausgang` ist unverändert (nur ein Docstring und ein Satz über das Verhalten bei 0, der das bisherige Verhalten ausweist). Es ist ein Abbau eines stillen Defaults (Klasse 4, Prosa und Form), keine inhaltliche Korrektur an einem veröffentlichten Modell (`AGENTS.md`: „Reine Prosa-Korrekturen (Klasse 4) gehören nicht hinein“). Damit stimmt die Empfehlung (e) im Paket („keine CORRECTIONS-Zeile“).

## Gate

Von mir gelaufen, nach allen meinen Änderungen, im echten Baum (`source ~/scratch/lean/env.sh`, `BEGRENZT_MAX=5G`):

* `tools/begrenzt.sh lake build AustrianLawLean --wfail`: **grün** (2927 Jobs, 0 Warnungen).
* `verify/check_sources.sh`: **OK: Quellen** (Kernlogik: 1467 Bool-Voreinstellungen in 267 Dateien, Bestand 1467, 0 harte Verstöße, 1 Warnung in `KMG/Prospektverfahren`, nicht aus diesem Paket).
* `tools/begrenzt.sh lake env lean verify/Axioms.lean`: **OK**, 201 832 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: **OK** (19 Tests).
* `verify/check_snapshots.sh`: **OK**, Ausgaben aller Prüfungsseiten stimmen mit den Schnappschüssen überein.
* `verify/check_links.sh`: **OK**, alle Verweise auf die API auflösbar (181 326 Einträge).
* `python3 verify/kernlogik.py`: 1467 (Bestand 1467), 0 harte Verstöße, 1 Warnung (alt).
* `python3 tools/zitate.py AustrianLawLean/NEHG/Preis.lean AustrianLawLean/NEHG/Entlastung.lean`: **OK: Zitate**.
* Die Arbeitsverzeichnisse der Mutanten sind gelöscht; keine eigenen Prozesse übrig.
