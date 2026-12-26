# Review: NÖ SAG, Anspruch, Einsatz, Kürzung, Leistungen, Deckel, Ruhen (26. Dezember 2026)

Geprüft: sechs Module unter `AustrianLawLean/NOeSHAG/` und `Fragen/SozialhilfeNiederoesterreich.lean` gegen §§ 4 bis 17, 26, 28, 50, 51 (Fassung 26. 12. 2026), erst die Fragen ohne Modell beantwortet, dann die Module gelesen. Nicht gebaut.
Stichproben: §§ 3, 19, 27 (dazu 21, 25) nachgelesen; Rechtsprechung § 12 (11 Rechtssätze) und § 28 (0, wie angegeben) abgefragt.
Grenztage § 9 Abs 6, § 11, § 11 Abs 1a, § 12 Abs 9, § 8 Abs 4 stimmen mit der eigenen Rechnung; § 17 Abs 3 nicht (Nr. 4). Rechtssatz-Zitate: kein Fehlzitat gefunden.

| Nr | Kl. | Datei, Deklaration | Befund und Gesetz | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | Fragen `vor_zuspruch`; `Kuerzung.gekuerzt` | „Nein“ gilt nur für § 11 Abs 1 und 3. Abs 2 (AMS) und Abs 4 (IntG, 25 %) verlangen keine Gewährung („sind die Leistungen um 25 % zu kürzen“). `gekuerzt … false .integration` gibt `none`; Ra 2022/10/0062 betrifft Abs 1. | Zuspruch nur für `.arbeitskraft`/`.vermittelbarkeit` verlangen; Antwort auf Abs 1 einschränken, Abs 2 und 4 nennen. |
| 2 | 1 | `Einsatz.Lage`, `arbeitVerlangbar` | § 9 Abs 1: „Arbeitsfähige Personen, die zur Aufnahme und Ausübung einer Beschäftigung berechtigt sind“. Beides fehlt als Eingabe: für arbeitsunfähige, nicht invalide Personen oder ohne Berechtigung kommt `ja`. Der Kopf sagt, Arbeitsfähigkeit sei Eingabe; sie ist es nicht. | Zwei Felder (Wertung bzw. Bool), feststehendes Fehlen ergibt `nein`. |
| 3 | 1 | `Leistungen.weiterOhneUnterbrechung`; Fragen `verspaeteter_antrag` | § 12 Abs 9: „ist bei Vorliegen der Anspruchsvoraussetzungen die Sozialhilfe ohne Unterbrechung der Leistung weiter zu gewähren“. Die Voraussetzung fehlt; Ergebnis `ja` ohne sie. | Eingabe `voraussetzungen : Wertung`; Antwort ergänzen. |
| 4 | 1 | `Leistungen.restMonate` | § 17 Abs 3: „erst nach Ablauf von 5 Jahren ab dem Ende der Bezugsdauer“. Ende 31. 3. 2026: die Frist läuft bis einschließlich 31. 3. 2031, das Modell gibt schon an diesem Tag 12. Gleiches im Beispiel mit 1. 3. 2031. | `Datum.lt` statt `le` (oder an dem Tag offen, wie bei `wiedergewaehrung`). |
| 5 | 2 | Fragen `kind_drei_jahre` | „Ja“ sagt zu viel: ohne Betreuungsplatz bleiben Z 8 und die Zumutbarkeit nach § 9 Abs 4 (AlVG, Betreuungspflichten); das Modell setzt Z 8 im Satz fest auf `.nein`. | Antwort mit „Offen“ beginnen oder „Die Ausnahme nach Z 2 endet“. |
| 6 | 2 | Fragen `freibetrag_nach_einem_monat` | „seit März“: bei Bezug ab 15. 3. ist am 1. 4. kein Monat voll (§ 17 Abs 1), also nein. Auch die Fünfjahressperre (Abs 3) fehlt. | „seit 1. März“ und „erstmals“ in die Frage. |
| 7 | 2 | `Kuerzung.beiAmsSperre`; Fragen `ams_sperre`, `weigerung_eine_woche` | Während der AMS-Sperre gilt man nach § 9 Abs 6 Z 2 als nicht bereit; für noch nicht zuerkannte Zeiträume besteht dann nach Ra 2022/10/0062 (L04) kein Anspruch, für zuerkannte gilt § 11 Abs 1 Satz 4. „wird in dem Ausmaß gezahlt“ überzeichnet. `weigerung_eine_woche` verschweigt den AMS-Fall (`endeNachAms`). | Antworten ergänzen; im Docstring sagen, dass Abs 2 nur die Obergrenze gibt. |
| 8 | 2 | `Berechtigung.personenkreis` (`ewr`) | Familienangehörige eines Arbeitnehmers ohne eigene Erwerbseigenschaft erhalten festes `nein` (Unionsrecht: Art 24 RL 2004/38). Arbeitnehmer in den ersten drei Monaten erhalten `offen`, die Lesart ist nirgends genannt (der Satz „in den genannten Fällen“ erlaubt `ja`). Fragen `unionsbuerger_ohne_arbeit` nennt die fortwirkende Arbeitnehmereigenschaft nicht. | Feld für abgeleitetes Recht, Lesart unter Spannungen nennen, Frage ergänzen. |
| 9 | 2 | `Berechtigung.personenkreis` (`angehoeriger`) | Unter fünf Jahren festes `nein`, ohne den Vorbehalt unions- oder völkerrechtlicher Pflichten, den `sonstigerTitel` führt. | Gleichen Parameter führen. |
| 10 | 2 | `Leistungen.lebensunterhalt`, `wohnHoechstbetrag` | § 14 Abs 2 teilt nur „Leistungen nach Abs. 1 Z 1 und Z 2“ 60/40; die Zuschläge Z 4, 5 sind Lebensunterhalt. `richtsatzErwachsen` enthält sie; hintereinander angewendet wird der Wohnhöchstbetrag zu hoch (1 210 ergibt 484 statt 400). | Funktionen auf den Grundbetrag ohne Zuschläge beziehen und das im Typ oder Docstring festlegen. |
| 11 | 2 | `Deckel.kuerzePerson` | Keine Umlegung der durch Abs 4 entfallenen Kürzung, obwohl Abs 2 verlangt, „dass ihre Summe den Prozentsatz gemäß Abs. 1 ergibt“. Als Lesart genannt, aber fest verdrahtet. | Gegenlesart daneben rechnen oder bei Greifen der Untergrenze offen. |
| 12 | 3 | `Kuerzung` Befund, `nie_kuerzer_als_drei_monate` | „Jede Kürzung dauert mindestens drei Monate“ ist falsch: `endeNachAms` lässt 6 Wochen offen. Der Satz beweist nur „Ende = Mindestende oder Weigerungsende“. | Umbenennen, Befund auf Fälle ohne AMS-Maßnahme beschränken. |
| 13 | 3 | `schutzBeimVerfolgen`, `wohnvermoegenGeschont`, `weitergehendZulaessig` | Identitäten mit `@key` (AGENTS: „eine Identität sind kein Modell“). | Mit den Voraussetzungen modellieren oder `@nicht-modelliert`. |
| 14 | 3 | `Berechtigung.anspruch`; Befund zu `ausschluss_vor_offen` | § 5 Abs 1 „nach Maßgabe dieses Abschnittes“: `anspruch` prüft §§ 6 bis 11 nicht. Befund nennt Asylverfahren und subsidiären Schutz; der Satz deckt nur Haft und Hauptwohnsitz. | Docstring einschränken. |
| 15 | 3 | `Leistungen` Rechtsprechung, Prüfblatt | § 12 nicht abgefragt: es fehlen Ra 2022/10/0115 (§ 12 Abs 9: NÖ anders als OÖ) und Ra 2020/10/0134 (Wohnbedarf vorrangig als Sachleistung). Ra 2020/10/0111 verwirft die Gegenlesart zum Wohnzuschuss ausdrücklich und fehlt. | Ergänzen. |
| 16 | 3 | Köpfe `Leistungen`, `Einsatz`, `Ruhen` | `weiterohneUnterbrechung` (Tippfehler, bricht vermutlich `check_links`) und „Abs 3“ statt Abs 9; „für frühere Tage geben die Funktionen `none`“ stimmt nicht (`ruhtAusland`, `wohnbedarfRuht`, `satzKind`, `verwertungVerlangt` u. a.). | Berichtigen. |
| 17 | 4 | `Ruhen`, Tag `p28/abs1/z3/satz1` | `@nicht-modelliert` mit Begründung „ist … modelliert“. | `@key`. |

Prüfblatt: §§ 3, 19 sind zu Recht ohne eigene Regel. § 27 Abs 1 (rückwirkende Neubemessung und Einstellung) ist nicht „ohne Wirkung“ auf Beträge; besser „nicht modelliert“ mit Grund.

## Erledigung

Jeder Fund wurde gegen den Normtext geprüft; alle wurden bearbeitet.

| Nr | Erledigung |
|---|---|
| 1 | Behoben: `Kuerzung.gekuerzt` verlangt den Zuspruch nur für `.arbeitskraft` und `.vermittelbarkeit`; Frage `vor_zuspruch` auf Abs 1 eingeschränkt, Abs 4 genannt. |
| 2 | Behoben: `Einsatz.Lage.arbeitsfaehig` und `Lage.berechtigt`, mit Beispielen. |
| 3 | Behoben: `Leistungen.weiterOhneUnterbrechung` nimmt `voraussetzungen`; Frage ergänzt. |
| 4 | Behoben: `Leistungen.restMonate` mit `Datum.lt`, Beispiel an der Grenze. |
| 5 | Behoben: Frage `kind_drei_jahre` fragt nur nach der Ausnahme der Z 2 (Antwort Nein). |
| 6 | Behoben: Frage `freibetrag_nach_einem_monat` nennt 1. März, erstmals, ohne Unterbrechung. |
| 7 | Behoben: Docstring `beiAmsSperre` (nur Obergrenze), Fragen `ams_sperre` und `weigerung_eine_woche` ergänzt. |
| 8 | Behoben: `Status.ewr` führt die Erwerbseigenschaft als `Wertung`; die Lesart zu den ersten drei Monaten steht unter Spannungen; Frage ergänzt. |
| 9 | Behoben: `Status.angehoeriger` führt `unionsOderVoelkerrecht`. |
| 10 | Behoben: Parameter heißt `grundbetrag` (ohne Zuschläge), im Docstring festgelegt. |
| 11 | Behoben: `Deckel.gekuerzt` nimmt `ohneUmlegung`; greift die Untergrenze ohne diese Bejahung, `none`. Neuer Satz `untergrenzen_sprengen_deckel`. |
| 12 | Behoben: Satz heißt `kuerzungsende_ist_mindestende_oder_weigerungsende`, Befund auf Fälle ohne AMS-Maßnahme beschränkt. |
| 13 | Behoben: die drei Identitäten sind entfernt, die Stellen `@nicht-modelliert`. |
| 14 | Behoben: Docstring `anspruch` und Befund eingeschränkt. |
| 15 | Behoben: Rechtsprechung zu § 12 im Kopf von `Leistungen` und im Prüfblatt. |
| 16 | Behoben: Tippfehler, Absatznummer und Aussage zum Stichtag. |
| 17 | Behoben: das widersprüchliche `@nicht-modelliert` ist gestrichen, `@key p28/abs1/z3` bleibt. |

§ 27 steht jetzt unter „Nicht modelliert“ (`Leistungen`) und im Prüfblatt.
