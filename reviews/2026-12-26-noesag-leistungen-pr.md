# Zweite Gegenprüfung: NÖ SAG, §§ 4 bis 17, 26, 28 (26. Dezember 2026)

Geprüft: `NOeSHAG/Berechtigung`, `Einsatz`, `Kuerzung`, `Leistungen`, `Deckel`, `Ruhen` und `Fragen/SozialhilfeNiederoesterreich` gegen die Texte der §§ 4 bis 9, 11, 12, 14, 16, 17, 26, 28, 50, 51. Die Fragen und Grenztage wurden zuerst aus dem Gesetzestext beantwortet, dann das Modell gelesen, erst danach das erste Review.
Stichproben „ohne Wirkung“: §§ 3, 23, 24 (dazu 21) nachgelesen; die Einstufung trägt. Rechtsprechung erneut abgefragt: §§ 5, 9, 11 und 14 (VwGH).
Die Ausgaben zu Nr. 1 bis 3 sind mit `#eval` nachgerechnet. Die Grenztage zu § 9 Abs 6 und 7, § 8 Abs 4, § 11 Abs 1 und 1a, § 12 Abs 9, § 17 und § 28 Abs 3 stimmen.

Klassen: 1 falsches Ergebnis, 2 fehlende Voraussetzung oder sichere Antwort, wo sie offen ist, 3 Behauptung weiter als der Beweis, 4 Kleinigkeit.

| Nr | Kl. | Datei, Deklaration | Befund und Gesetz | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Berechtigung.personenkreis` (`sonstigerTitel`, `angehoeriger`) | Steht eine zwingende Gleichstellung fest (`unionsOderVoelkerrecht = .ja`), kommt vor fünf Jahren `ja`, nach fünf Jahren `offen`: `.sonstigerTitel ⟨2025,1,1⟩ .ja` ergibt `ja`, `⟨2020,1,1⟩ .ja` ergibt `offen`; ebenso `.angehoeriger false`. Längerer Aufenthalt verschlechtert die Antwort. Die Verpflichtung gilt ohne Wartefrist (§ 4 Abs 1 SH-GG, „unbeschadet zwingender völkerrechtlicher oder unionsrechtlicher Verpflichtungen“). Entstanden mit der Erledigung von Nr. 9 des ersten Reviews. | `.ja` vor der Fünfjahresprüfung zurückgeben; `sonstiger_titel_nach_fuenf_jahren_offen` mit Hypothese `recht ≠ .ja`; Beispiel an beiden Seiten. |
| 2 | 1 | `Kuerzung.endeNachAms` | Die Mindestdauer ist fest mit `mindestende .arbeitskraft beginn 0` gerechnet. § 11 Abs 1: „Die Mindestdauer der Kürzung erhöht sich mit jeder weiteren Pflichtverletzung um vier Wochen“. Bei zwei weiteren Verletzungen und 42 Tagen AMS ab 1. März 2026 nennt das Modell als spätes Ende den 1. Juni, die Mindestdauer läuft aber bis vor den 27. Juli. | Parameter `weitere` führen. |
| 3 | 2 | `Einsatz.verwertungVerlangt` (`kraftfahrzeug`) | Ist das Fahrzeug nicht berufsbedingt oder aus besonderen Umständen erforderlich, kommt sicher `ja`. § 7 Abs 2: „Die Verwertung von Vermögen darf nicht verlangt werden, wenn dadurch eine Notlage erst ausgelöst, verlängert oder deren Überwindung gefährdet werden könnte. Dies ist insbesondere anzunehmen bei:“. Die Z 1 bis 4 sind Beispiele; die Generalklausel und das Schonvermögen (Z 4) gelten auch für dieses Fahrzeug. | `kraftfahrzeug` zusätzlich `notlageDroht` führen; im Docstring sagen, dass der Freibetrag gesondert gilt (`einzusetzen`), auch für `sonst`. |
| 4 | 2 | `Leistungen.weiterOhneUnterbrechung`, `Ruhen.bescheidAntragRechtzeitig` | Das Datum des Antrags ist laut Docstring der Tag des Einlangens; danach kommt sicher `nein`. Soweit § 33 AVG gilt (das Modell lässt AVG oder EuFrÜb offen), wird der Postlauf nicht eingerechnet (§ 33 Abs 3 Z 1 AVG, `NOR40254631`: „die Tage von der Übergabe an einen Zustelldienst im Sinne des § 2 Z 7 ZustG zur Übermittlung an die Behörde bis zum Einlangen bei dieser (Postlauf)“). Ein rechtzeitig aufgegebener, später eingelangter Antrag ist dann nicht sicher verspätet. | Zweites Datum (Übergabe an die Post) oder `offen`, wenn fristgerecht aufgegeben; mindestens als Annahme nennen. |
| 5 | 3 | Fragen `weigerung_eine_woche` | „mindestens jedoch drei Monate“ steht als sichere Regel. Hat das AMS eine Maßnahme verhängt (bei einer abgelehnten Stelle naheliegend), folgt die Kürzung nach § 11 Abs 1 deren Gesamtdauer, und `endeNachAms` lässt das Ende offen. Die Antwort nennt nur den Fall ohne Maßnahme (Nr. 7 des ersten Reviews nur zum Teil erledigt). | Satz ergänzen: Mit Maßnahme des AMS kann die Dauer abweichen und ist im Modell offen. |
| 6 | 3 | Fragen `selbstkuendigung`; `Einsatz.bereit` | „Nein“ ohne Vorbehalt. Wer nach § 9 Abs 7 ausgenommen ist, von dem darf der Einsatz nicht verlangt werden; `bereit` kennt die Ausnahme nicht. Die Frage („Kann ich … sagen, dass ich zur Arbeit bereit bin?“) ist zudem für Laien schwer verständlich und nennt die Folge nicht. | Vorbehalt „außer Sie sind nach § 9 Abs 7 ausgenommen“; Frage etwa „Gelte ich am 15. April als arbeitsbereit?“. |
| 7 | 3 | `Einsatz` Befunde, `vermischt_kostet_hoechstens_das_geschuetzte` | „vermischt zählt es voll“: Auch vermischt gilt das Schonvermögen. `einzusetzen` mit Richtsatz 1 000 Euro, nur 5 000 Euro Schmerzengeld, nicht abgegrenzt, ergibt 0. „zählt nie“ und „voll“ beweist der Satz nicht (er zeigt `a ≤ b ≤ a + g`). | „vermischt wird es wie anderes Vermögen mitgezählt, der einzusetzende Betrag steigt höchstens um diesen Teil“. |
| 8 | 3 | `Einsatz` Befunde, `sperre_genau_28_tage` | Der Befund ist allgemein, der Satz prüft nur das Ende 31. März 2026 an vier Tagen. | Allgemein beweisen (über `toTag`) oder „zum Beispiel“ schreiben. |
| 9 | 3 | `Kuerzung` Befunde, `mindestende_monoton` | „jede weitere Verletzung verlängert die Mindestdauer nach Abs 1 um 28 Tage“ lässt die Bedingung weg: „sofern seit der letzten Pflichtverletzung nicht zumindest sechs Monate vergangen sind“. Der Satz handelt nur vom Zähler `weitere`. | Bedingung im Befund nennen. |
| 10 | 3 | `Berechtigung.grundversorgung_statt_sozialhilfe` | Docstring „nie einen Anspruch, auch bei sicherer Notlage“, der Satz verlangt `notlage = .ja` und `dauernderAufenthaltNOe = .ja`; für offene Werte ist nichts bewiesen, obwohl es gilt. | Beide Hypothesen streichen. |
| 11 | 3 | `Leistungen` Befunde, `erwachsene_wie_grundsatzgesetz` | „Die Sätze für Erwachsene sind dieselben wie die Höchstsätze“ gilt laut Satz erst ab zwei Volljährigen; für eine Person im Haushalt stehen 700 gegen 1 000 (Beispiel in derselben Datei). | „ab zwei Volljährigen“. |
| 12 | 4 | Fragen | Nur die ersten zwei der 16 Fragen nennen Niederösterreich; die übrigen sind, einzeln gefunden, keinem Land zuzuordnen (Sozialhilfe ist je Land verschieden). | „in Niederösterreich“ in Frage oder Antwort. |
| 13 | 4 | `Deckel.freibetrag_sprengt_deckel` | Der Name nennt den Freibetrag, der Satz handelt von der Untergrenze des § 16 Abs 4. | `untergrenze_ohne_umlegung_sprengt_deckel`, Befund nachziehen. |
| 14 | 4 | `Leistungen.zuschlagBehinderung` | Tag `@key p14/abs1/z4`; die Funktion setzt § 14 Abs 1 Z 5 um. | `z5`. |
| 15 | 4 | `Deckel.untergrenzen_sprengen_deckel`, `befreite_unberuehrt`, `Kuerzung.ams_sperre_hebt_sozialhilfe_nie` | Entfalten eine Definition bzw. rechnen 1 750 < 1 800, stehen aber als Befund. | Im Docstring als ausgewiesen kennzeichnen. |
| 16 | 4 | `Ruhen` Kopf, `Einsatz` Kopf, `Leistungen` Beispiel | Leerer Aufzählungspunkt unter „Nicht modelliert“; das Zitat zu Ra 2022/10/0062 (L03) bricht ohne „…“ vor „auf Bedarfsorientierte Mindestsicherung“ ab; der Beispielkommentar nennt ein Ende am 3. April, das kein Beispiel prüft. | Berichtigen. |

Erstes Review: Die Erledigungen zu Nr. 1 bis 6, 8 und 10 bis 17 stehen in den Dateien. Nr. 7 siehe oben Nr. 5, Nr. 9 siehe Nr. 1.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben: `personenkreis` gibt bei feststehender Gleichstellung vor der Fünfjahresprüfung `ja`; `sonstiger_titel_nach_fuenf_jahren_offen` setzt `recht ≠ .ja` voraus; Beispiele. |
| 2 | Behoben: `endeNachAms` führt `weitere`; Beispiel mit zwei weiteren Verletzungen. |
| 3 | Behoben: `Gegenstand.kraftfahrzeug` führt `notlageDroht`; Schonvermögen im Docstring genannt. |
| 4 | Behoben: `weiterOhneUnterbrechung` und `bescheidAntragRechtzeitig` führen `rechtzeitigAufgegeben` (dann `offen`). |
| 5, 6, 12 | Fragen ergänzt: Maßnahme des AMS, Ausnahme § 9 Abs 7, verständlichere Frage, Niederösterreich in jeder Frage. |
| 7 bis 11 | Befunde und `grundversorgung_statt_sozialhilfe` berichtigt (Hypothesen gestrichen, Bedingungen genannt). |
| 13 | Umbenannt zu `untergrenze_ohne_umlegung_sprengt_deckel`. |
| 14 | Unverändert: Das Werkzeug `stellen` führt die Z 5 im Text der Z 4 mit (kein eigener Schlüssel); der Docstring nennt Z 5. |
| 15, 16 | Als Nachrechnung gekennzeichnet; Kopf, Zitat und Beispielkommentar berichtigt. |
