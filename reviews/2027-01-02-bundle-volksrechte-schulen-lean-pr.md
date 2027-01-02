# Review der Lean-Aussagen: Bündel Volksrechte, Schulen, Lehrer, Wien ADG, Feuerpolizei, Ölfeuerung (2. 1. 2027)

Geprüft: nur die Lean-Aussagen der neuen Dateien gegen `upstream/main`, nicht das Recht. Keine `Bool := true/false`-Voreinstellungen gefunden.
Pfade ohne `AustrianLawLean/`. Zählung: Klasse 2: 12, Klasse 3: 7, Klasse 4: 5.

## Klasse 2 (sagt mehr als bewiesen oder gerechnet)

1. `WrPetitionen/Voraussetzungen.lean`, `unterstuetzungFrist`: Fällt der Jahrestag auf Sa/So/Feiertag, ist **jeder** spätere Tag `offen` (`⟨2027,1,2⟩`, `⟨2035,6,1⟩` ergibt `offen`, mit `#eval` geprüft). Docstring und Befund sagen: danach `nein`, nur der nächste Werktag `offen`. Fix: nächsten Werktag berechnen (vorhandener Baustein `Grundlagen.Fristende`), `offen` nur bis dahin, sonst `nein`; Beispiel `⟨2028,1,4⟩ = .nein`.
2. Ebd., Befund zu § 3 Abs 1: „Dann ist das Ergebnis nicht `nein`, sondern offen“. Es gibt keine solche Eingabe; `petitionAusschussPflicht 499 .offen = .nein`. Fix: Satz ersetzen durch „Die Vorabentscheidung ist nicht modelliert; `petitionAusschussPflicht` betrifft nur die Behandlungspflicht.“
3. `KtnVolksbefragung/Antrag.lean`, `antragPruefung` (`@key p5/abs5`, „sind hier die Prüfung“): Weder der selbständige Wirkungsbereich noch die wertende Beifügung (§ 2 Abs 2) wird geprüft; `ja` ist trotzdem möglich. Fix: beide als `Wertung`-Pflichtfelder in `Antrag` und in die Konjunktion, oder Tag entfernen und Docstring einschränken.
4. `StLLDAG/Verordnung.lean`, Modulkopf: `none` heiße, die Stufenfolge würde unter 0 sinken, und `some 0` gebe „der Text selbst an“. `abstufung` liefert außer bei Rang 0 immer `some` (auch `some 0` durch `Nat`-Subtraktion). Fix: Kopf auf „`none` nur bei Rang 0; Untergrenze 0 ist eine Lesart“.
5. `Fragen/StmkLehrerDiensthoheit.lean`, `frage_schulleitung_hoechstens_1000`: Antwort „Nein, nie mehr als 1 000“; bewiesen sind Tabellensumme und ein Musterwert (`⟨2000,0,0,0⟩.gesamt = 2000` ist möglich). Fix: Bewertung je Kriterium (`Kriterium → Nat`, `≤ maxPunkte`) und Allsatz, oder Antwort auf „die Höchstpunkte der Tabelle ergeben 1 000“.
6. `StLLDAG/Verordnung.lean`, `verwendung_rangfolge_monat` („dieselben Monate“) und `vorrueckung_endet_bei_null` („bleibt dort“): bewiesen für 1 Monat bzw. Rang 6 und 7. Fix: `∀ m, 0 < m → …` bzw. `∀ r, 6 ≤ r → vorrueckungPunkte r = some 0`.
7. `OoeLFSchG/Berufsschulpflicht.lean`, `minderjaehrig_neben` (auch Modultabelle): beweist nur `≠ .selbst`, nichts über „neben“; „nicht selbst verantwortlich“ widerspricht dem Befund „selbst neben den Erziehungsberechtigten verantwortlich“. Fix: Satz mit beiden Fällen (`verantwortlich true e false = .erziehungsberechtigte`, `… true = .lehrberechtigter`), Name `minderjaehrig_nie_allein`, Docstring: „daneben“ steckt nur in der Bedeutung der Konstruktoren.
8. `WienADG/Geltendmachung.lean`, `belaestigung_vor_aenderung_offen` (Modultabelle): Docstring allgemein, Satz nur für den 1. 6. 2026. Fix: `∀ d, d.lt fassungNeu = true → verjaehrungJahre .belaestigung d = none`.
9. `WrFeuerpolG/Kehrpflicht.lean`, `nur_alle_vier_benuetzt_nicht`, `positiver_befund_hebt_verbot`, `befund_vor_geltungsbeginn`: Docstrings/Befunde allgemein („fehlt eines der vier“, „ein positiver Befund hebt auf“, „vor dem Beginn“), bewiesen sind Einzelfälle (bei den vier fehlen `rauchfang = false` und `schriftlich = false`). Fix: `∀ r b s d, giltAlsBenuetzt r b s d = false ↔ r ∧ b ∧ s ∧ d`; `∀ w a, untersagt true w a = false`; `∀ b p, p.lt geltungsbeginn14 = true → … = none`.
10. Ebd., `naechster_termin_vorgesehen`, Befund „vom vorgesehenen Termin, nicht vom tatsächlichen“: eine Einzelrechnung; die Funktion kennt keinen tatsächlichen Tag. Fix: Befund als Bauweise/Lesart formulieren („die Funktion nimmt nur den vorgesehenen Termin“), ohne Satzbeleg.
11. `WrOelG/Lagerung.lean`, Befund „Die Nachbargrenze gilt immer“: unter 300 l und bei Altanlagen wird sie nicht geprüft, kein Allsatz. Fix: „in den Klassen a bis c“ mit Satz `x.dNachbar < nachbargrenzeM k → aussenErgebnis x = .unzulaessig`.
12. `Fragen/VolksbefragungKaernten.lean`, `frage_ktnvbefr_bauschbetrag`: Antwort „Offen“, Satz liefert die feste Zahl; das Modell hat keinen offenen Ausgang (`Kosten.lean` rechnet 1,50 Euro als ganzen Ersatz). Fix: Antwort „Im Modell 45 000 Euro (Lesart: ganzer Ersatz; Drittel-Lesart nicht gerechnet)“ oder `Wertung`/Lesart-Parameter.

## Klasse 3

- `WienADG/Geltendmachung.lean`, Modultabelle: `klage_nach_einigung_unzulaessig` gibt es nicht; richtig `einigung_schliesst_klage_aus` (sonst scheitert die Namensauflösung der Webseite).
- Reine Entfaltungen ohne „ausgewiesen“ in Modultabelle/Befunden: `achtzehnter_endet`, `arbeit_keine_rechtfertigung` (KrntLSchG), `vorher_erfuellt_nicht_pflichtig`, `befugnis_keine_pflicht` (OoeLFSchG), `pflichtig_nur_sprache`, `naechster_termin_vorgesehen`, `ankuendigung_grenze`, `kehr_befund_grenze`, `kehr_geldstrafe_hoechstens`. Fix: Docstring „ausgewiesen“, in der Tabelle einen Allsatz nennen. `kehr_geldstrafe_hoechstens` beweist keine Obergrenze: Befundverweis streichen.
- `KtnVolksbefragung/Anordnung.lean`, `Antrag.lean`, `WrPetitionen/Voraussetzungen.lean`: kein einziger Satz; Modultabelle führt Definitionen als Beispielsätze. Fix: je ein Allsatz (z. B. `individuell = .ja → anordnung … = .ausgeschlossen` ab 2018; `gueltige < 500 → petitionAusschussPflicht … = .nein`).
- `Anordnung.lean`, Docstring `Anlass`: „ohne den Anlass lit c“, der Typ hat aber `volksverlangen`. Klammer streichen.
- `OoeLFSchG`, `befugnis_keine_pflicht`: allgemeiner Docstring, ein einziger Fall. Fix: `∀ j, befreiung true j .nein .ja = .befugnis`.
- `KrntLSchG`, `neu_ohne_altersgrenze`: „an jedem Tag der Lehre“, Satz über `pflichtNeu` ohne Tag. Fix: über `pflichtAm t` mit `neuAb.le t` und Lehrbeginn nicht nach `t`.
- `WrOelG`, `Aussen`: eine brennbare Lagerung im Feld `dGebaeudewandOderBrennbar` ergibt in Klasse a `nichtGeregelt`, obwohl lit a Z 3 sie nennt. Fix: Feld `dBrennbar` getrennt oder Felddokumentation und Beispiel.

## Klasse 4

- Nie erreicht oder ohne Beispiel: `stichtagZulaessig`/`antwortenZulaessig = false`, `verlangenJeMitgliedZulaessig`, `individuell = .ja` in `antragPruefung`; in `WrOelG` die Felder `dWandMitOeffnung`, `dSonstigeWand`, `dGebaeudewandOderBrennbar` und damit `nichtGeregelt` aus einem Abstand; `beiGemeinde = false`; `weiterbehandlungPflicht … = .ja`.
- Allgemeine Sätze werden nirgends auf konkrete Daten angewandt (Beispiele rechnen nur die Funktionen). Je Hauptsatz ein `example` mit Anwendung.
- Fragen: `frage_ktnvbefr_kundmachung` fragt „wie lange vorher“, Antwort beginnt mit „Ja“; `frage_aussen_abstand` nennt die Schutzzone, die bei 150 000 l nicht zählt.
- `WrPetitionen`: Docstring und `@key art2` stehen am Typ statt an `zustaendigeStelle`; `quorumErreicht` spricht von `ja`/`nein`, ist aber `Bool`.
- `StLLDAG/Gesetz.lean`, `Bewertung`: unmögliche Werte (über Höchstpunkten, `z1c > z1`) werden gereiht. `schulweg_ueber_120_nie_nein` gilt für alle `m`: Name anpassen.

## Erledigung

Vor dem Beitrag wurden die Definitionen noch einmal gegen den Normtext gelesen.

| Fund | Erledigung |
| --- | --- |
| Klasse 2, 1 bis 12 | Behoben; die Einzelheiten stehen in den Berichten der sechs Pakete (Abschnitt „Erledigung“). |
| Klasse 3, `Anlass` | Klammer gestrichen. |
| Klasse 3, übrige | In den Paketen behoben (Allsätze, „ausgewiesen“, Modultabellen, eigenes Feld für brennbare Lagerungen). |
| Klasse 4 | Zum Teil behoben: Beispiele für die Abstandsfelder, Fragen neu gefasst. Unmögliche Punktwerte fängt `Bewertung` nicht ab (im Doc-Kommentar genannt). |

Beim Lesen kamen dazu: `WrOelG`, Ortsregel unter 300 l jetzt als Lesart mit Gegenlesart und § 1 Abs 3 genannt, die Frage zum Garten nennt
1 000 l; die Übersichtszeile zur Kärntner Berufsschule nennt auch den Lehrherrn und eigenberechtigte Lehrlinge; Doc-Kommentare in `Antrag` und
`Kosten` berichtigt; Fragen mit „Sie“ und ohne Hinweise auf das Modell.
