# Review: lf-landeslehrer-diensthoheit (NÖ, OÖ, Slbg, Stmk)

Blind gerechnet: ungebunden ja; Bestellung nein; OÖ 3 von 4 nein; 2:2 mit Vorsitz ja; Entlassung 4:1 nein; [1,1,1] mittlere Strafe; Slbg zwei Fehlsitzungen ja; zwei Anwesende nein. Alle acht Fragen stimmen mit dem Modell.
Grenzfälle blind: 1.1.-1.3. über zwei Monate; fünf Jahre ab 1.8.2022 bis 31.7.2027; dringende mündliche Einladung ohne Nachweis: Text verlangt ihn nicht klar (offen).
Nicht geprüft: LLDG 1985 (ris.py fand den Titel nicht). Kein lake/lean-Lauf.

## Klasse 1
Keine.

## Klasse 2
1. `NoeLLDHG.einladungWertung`, § 10 Abs 1: `einladungWertung 0 true false = .nein`. Satz 4: „In dringenden Fällen kann die Einberufung kurzfristig (auch mündlich) vorgenommen werden.“ Dass der Nachweis auch dann gilt, ist eine fest verdrahtete Lesart gegen „auch mündlich“. Fix: `.nein` nur bei `!dringend && (tage < 7 || !nachweislich)`, sonst `.offen`; Beispiel und Docstring anpassen.
2. `NoeLLDHG`, Kopf `## Lesarten`, gegen `vertretungWertung`: Der Kopf sagt, das Ende dürfe „höchstens den Tag erreichen, den `Datum.plusMonate` … liefert“; der Code sagt bei Erreichen `.nein` (1.1. bis 1.3.). Fix: „muss vor dem Tag liegen“. (Prüfblatt Abschnitt 5 ist ebenfalls veraltet: „1. 3. offen“.)
3. Alle vier Köpfe, `## Rechtsprechung`: „Abfrage … steht aus; siehe `RIS-WANT.md`“. Die Datei gibt es im Repository nicht, und laut Prüfblatt Abschnitt 4 wurde am 2.1. abgefragt (0 Treffer nach Gesetzesnamen). Fix: die tatsächlichen Abfragen und das Ergebnis nennen, Verweis streichen.
4. `SbgLFDHG`, `## Nicht modelliert`: „§ 3, § 5 und § 6 (aufgehoben seit 2014)“. § 5 gilt (LSB40022849, Koordination, steht eine Zeile davor). Fix: „§ 3 und § 6“ (§ 5 alt durch neuen § 5 ersetzt).

## Klasse 3
5. `OoeLFDHG` Kopf, `## Fassungen`: „Bis 31. 12. 2026 ist die Landesregierung Behörde … ab 1. 1. 2027 die Bildungsdirektion“ ohne Personenkreis. § 5 Abs 6 gilt nur für den Kreis des Abs 3 (wer am 1.9.2019 im Ruhestand war, samt Hinterbliebenen). Fix: Einschränkung ergänzen.
6. `StmkLFDHG.funktionsEndeStmk`: immer vier Jahre ab Bestellung. § 6 Abs 6: Nachbestellung nur „auf die Dauer der restlichen Funktionsperiode“. Fall: Periode ab 1.9.2025, Nachbestellung 1.9.2027: Modell 31.8.2031, richtig 31.8.2029. Fix: Argument als Beginn der Periode benennen und Nachbestellung im Docstring sagen.
7. `StmkLFDHG.lehrervertreterWaehlbar`: § 6 Abs 3 („müssen disziplinär unbescholten sein“) fehlt als Eingabe und auch unter `## Nicht modelliert` (OÖ hat die Eingabe). Fix: `unbescholten` ergänzen.
8. `StmkLFDHG.beschlussDk` gegen `entlassungStmk`: `beschlussDk true 5 4 1 = .ja`, für einen Entlassungsantrag falsch (`entlassungStmk 1 = .nein`). Fix: im Docstring „nicht für die Strafe der Entlassung“.
9. `StmkLFDHG.strafeZuzaehlung`: Entlassungsstimmen ohne Mehrheit geben `none`, der Text entscheidet aber: Kommt keine einfache Mehrheit zustande, werden die Stimmen der strengsten Strafe der nächstmilderen zugezählt. Fall: 1 Entlassung, 2, 2: `strafeZuzaehlung 1 [2,2] = none`, nach Wortlaut Platz 0 (3 von 5). Nur bei Mehrheit ohne Einstimmigkeit ist offen vertretbar. Fix: bei `2 * e ≤ total` die e Stimmen dem Platz 0 zuschlagen; Befund anpassen. Außerdem ist „nicht einstimmig ist (`entlassungStimmen > 0`)“ falsch: Auch Einstimmigkeit (5, [0,0]) gibt `none`.
10. `SbgLFDHG.abberufungGeboten`: § 7 Abs 9 zweiter Satz ist eine Pflicht mit zwei klaren Tatbeständen (gesundheitlich unfähig; Pflichten grob verletzt oder vernachlässigt). Grobe Verletzung ohne Abs-5-Fall gibt `.offen` statt `.ja`. Fix: zwei Eingaben; mindestens unter `## Nicht modelliert` auch den zweiten Satz nennen (dort nur der erste).
11. „No effect“ neu gelesen: Stmk § 2 Abs 1 lit b und Abs 3 (Ersuchen bei Zuweisung „über drei Monate“, Stammschule), OÖ § 2b Abs 3 (zwei Wochen ab Beschlussfassung), OÖ § 2a Abs 8 zweiter Satz (Lehrervertreter bis zur Neubestellung im Amt; NÖ-Gegenstück ist modelliert) haben Rechenschritte. Fix: modellieren oder ehrlich als „nicht modelliert“ mit Grund führen.

## Klasse 4
12. Fragen `lf_frage_sbg_abberufung_ja`: „§ 7 Abs 5 Nr 3“ statt „Z 3“ (Befund 19 des früheren Reviews, hier nicht umgesetzt; die übrigen stichprobenartig geprüften Korrekturen 1 bis 12, 14 sind im Code).
13. `StmkLFDHG` Kopf: „§ 3 Abs 6 und § 4 Abs 5 … (… § 8 Abs 3)“: § 8 Abs 3 nennt § 4 Abs 5 nicht (nur der Vermerk bei § 4). „§ 4 Abs 1 bis 3“ steht unter `## Nicht modelliert`, Abs 3 ist aber `beschlussfaehig`. „die Vorfassungen … ist“ → „sind“.
14. `SbgLFDHG.beschlussSbg`: keine Obergrenze (`beschlussSbg 9 0 9 0 = .ja`, Kommission hat vier); Stmk fängt das ab. `OoeLFDHG.beschlussOoe true 4 0 false = .ja` trotz Nein des Vorsitzes bei null Nein-Stimmen. Fix: unmögliche Eingaben `.offen`.
15. `StmkLFDHG.beschlussLf`: Wer nach § 3 Abs 3 nicht tätig werden darf, ist „anwesend“, stimmt aber nicht; Docstring: `anwesend` = Stimmberechtigte.
16. `NoeLLDHG` Kopf: „offen, siehe `## Nicht modelliert`“ (Vorfassung § 7): dort steht dazu nichts. `imAmt`: § 8 Abs 1 Z 3 (Erlöschen mit Ablauf) darf nicht als `erloschen` gesetzt werden, sonst gegen § 7 Abs 5 Satz 2; im Docstring sagen.
17. Bundesrecht: LDG § 27 Abs 1a ist aufgehoben (BGBl. I Nr. 143/2024, NOR40277179); NÖ § 4 Abs 1 Z 2 verweist noch darauf, § 27 Abs 1 erlaubt jetzt die abweichende Landesregel. Im Kopf erwähnen.

# Zweite Gegenprüfung: Lean-Aussagen

Nur gelesen (kein Build). Beispielwerte sind aus den Definitionen abgeleitet, nicht ausgeführt. Klasse 1 = falsches Ergebnis/Satz, 4 = Kleinigkeit.

## Klasse 2

1. `NoeLLDHG.einladungWertung` (auch Beispiel „auch bei Dringlichkeit“): `einladungWertung 0 true false = .nein`. § 10 Abs 1 erlaubt in dringenden Fällen die mündliche Einberufung; ob sie „nachweislich“ sein muss, sagt der Text dort nicht. Eine offene Lesart bekommt ein sicheres Nein (der Docstring sagt selbst „auch mündlich“).
   Fix: `if !dringend && (tageVorSitzung < 7 || !nachweislich) then .nein else .offen`; Beispiel `0 true false = .offen`.
2. `SbgLFDHG.beschlussSbg`: unmögliche Eingaben geben ein sicheres Ja, z. B. `beschlussSbg 40 0 30 10 = .ja`, `beschlussSbg 4 5 9 0 = .ja` (Kommission: 4 Mitglieder, § 7 Abs 2; § 8 Abs 2: „ein“ Vertreter des Schulerhalters). Die steirischen Funktionen deckeln bei 5, hier fehlt das.
   Fix: `4 < anwesend || 1 < vertreter` → `.offen`, mit Beispielen.
3. `OoeLFDHG.beschlussOoe`/`beschlussfaehigOoe`, `SbgLFDHG.beschlussSbg`/`beschlussfaehigSbg`: Die Beschlussfähigkeit ist bei voller Anwesenheit `.offen` („keine weiteren Voraussetzungen genannt“), der Beschluss antwortet aber sicher `.ja` (Sbg: `beschlussfaehigSbg 3 = .offen`, `beschlussSbg 3 0 2 1 = .ja`). Bei OÖ muss der Aufrufer `.offen` still zu `true` machen (Bool-Parameter).
   Fix: Docstring/Lesart: „`.ja` des Beschlusses unter der Annahme, dass außer der Anwesenheit nichts fehlt“, auch in der Frage `lf_frage_ooe_gleichstand_ja`; oder Beschluss nimmt die `Wertung` und gibt bei `.offen` höchstens `.offen`.
4. `SbgLFDHG` Kopf, Befund „Die Besetzung ist fest … Mehr oder weniger als vier Mitglieder ist nie richtig.“: „nie“ ohne ∀-Satz, auch kein Beispiel mit 3 oder 5.
   Fix: `theorem besetzung_nicht_vier (n l r t m) (h : n ≠ 4) : besetzungSbg n l r t m = .nein`, im Befund nennen.
5. `StmkLFDHG.entlassung_nie_ja`, Befund „Einstimmigkeit ist eine notwendige Bedingung (`entlassung_nie_ja`)“: Der Satz zeigt nur „nie `.ja`“ (auch `fun _ => .offen` erfüllt ihn), nicht die Notwendigkeit, und er entfaltet nur die Definition.
   Fix: `∀ n, 0 < n → entlassungStmk n = .nein` beweisen und im Befund zitieren; `entlassung_nie_ja` als „Ausgewiesen“ führen.

## Klasse 3

6. Befunde mit reinen Definitionsentfaltungen als Schlüsselsatz: `ungebunden_nur_ohne_vorschlag`, `abberufung_nur_mit_grund`, `beschluss_ohne_faehigkeit_nie_ja`, `sonderurlaub_ohne_grund_nein`, `senat_sonstige_offen` (rfl). Fix: im Befund als „im Modell so festgelegt“ formulieren. Zusätzlich verspricht „Nur ein Vorschlag innerhalb der Frist bindet“ die Richtung „nur“, die der Satz nicht zeigt (bewiesen: ein Vorschlag führt nie zu `.ja`).
7. `NoeLLDHG` Kopf, Lesart § 4: „darf höchstens den Tag erreichen“; der Code gibt beim Erreichen `.nein` (`Datum.le … ende`). Fix: „muss vor diesem Tag enden“.
8. `NoeLLDHG.laienrichterWertung`: `⟨2020,1,1⟩ → ⟨2024,12,31⟩` gibt sicher `.nein`, obwohl bei Mitzählen beider Tage (so bei `vertretungWertung` und `urlaubLaenger`) fünf Jahre voll sind. Fix: Vergleich gegen `vortag (plusJahre beginn 5)` oder diesen einen Tag `.offen`.
9. `NoeLLDHG.imAmt`: kein Beispiel für `neubestellt = true` oder `erloschen = true` nach Periodenende (Grenze einseitig). Außerdem nennt § 8 Abs 1 Z 3 den Ablauf der Bestellungsdauer als Erlöschen; wer dafür `erloschen` setzt, erhält `.nein` gegen § 7 Abs 5. Fix: zwei Beispiele; Docstring „`erloschen` ohne Z 3“.
10. `StmkLFDHG.strafeZuzaehlung`: Docstring „Entlassung, die nicht einstimmig ist (`entlassungStimmen > 0`)“: auch die einstimmige (`5 []`) gibt `none`. Unmögliche Stimmzahlen geben eine sichere Strafe (`0 [10,10] = some 1`). Fix: Docstring anpassen; Summe über 5 → `none`.
11. Satzzählung § 4 Abs 5: Die Zuzählung ist der dritte Satz, nicht der vierte (Satz 4 = Entlassung). Betrifft Lesart, `zuzaehlenAb`, `strafeZuzaehlung`, `lf_frage_stmk_strafe_mittel`.
12. `OoeLFDHG` Befund 1: „Die Zusammensetzung nach Abs 3 geht in die Beschlussfähigkeit nicht ein“ widerspricht der Lesart (Anwesenheit der Mitglieder gemäß Abs. 3). Gemeint: die Funktion prüft nur die Zahl, nicht die Personen. Fix: so schreiben.

## Klasse 4

13. `StmkLFDHG.wichtigerGrundStmk`: kein Beispiel mit Ausgang `.offen` (`.offen false false`).
14. Monatsende: `vertretungWertung ⟨2026,12,31⟩ ⟨2027,2,28⟩` = `.nein`, `urlaubLaenger ⟨2026,11,30⟩ ⟨2027,2,28⟩` = `true`; durch die Klemmregel einen Tag streng. Als Lesart nennen.
15. `OoeLFDHG.pensionsbehoerde true ⟨1990,1,1⟩ = some .landesregierung`: sichere Antwort vor dem Geltungsbeginn. Fix: dort `none`.
16. Die vier `Kommission`-Module haben keine Zeile `-- Modultabelle:`.

Unused parameters: keine gefunden. Stimmengrenze 5 in `beschlussLf`/`beschlussDk` passt zu § 3 Abs 1 und § 4 Abs 2.

## Erledigung

| Fund | Erledigung |
|---|---|
| Recht 1, Lean 1 (dringende Einberufung) | `einladungWertung`: ohne Nachweis nur bei nicht dringender Einladung `nein`. |
| Recht 2, Lean 7 | Lesart zu § 4 sagt jetzt „vor dem Tag“. |
| Recht 3 | Rechtsprechung: die tatsächlichen Abfragen und ihr Ergebnis; Verweis auf eine nicht vorhandene Datei gestrichen. |
| Recht 4 | „§ 3 und § 6 (aufgehoben)“. |
| Recht 5 bis 8 | Personenkreis der Pensionsbehörde; Nachbestellung im Docstring; `lehrervertreterWaehlbar` mit Unbescholtenheit; `beschlussDk` nicht für die Entlassung. |
| Recht 9, Lean 10 | `strafeZuzaehlung`: Entlassungsstimmen ohne Mehrheit zählen bei der nächstmilderen Strafe (Lesart); mehr als fünf Stimmen `none`. |
| Recht 10 | `abberufungGeboten` mit den zwei Fällen des § 7 Abs 9. |
| Recht 11 | Ungerechnete Fristschritte unter „Nicht modelliert“ genannt. |
| Recht 12, 13, Lean 11, 12 | Zitierweise, Satznummer (dritter Satz) und Befundtexte berichtigt. |
| Recht 14, Lean 2, 3 | Unmögliche Stimmzahlen `offen`; die Annahme hinter einem `ja` steht im Docstring. |
| Recht 16, Lean 8, 9 | Vorfassung § 7 genannt; Laienrichter-Grenze um einen Tag; Beispiele und Hinweis zu `imAmt`. |
| Lean 4, 5 | Sätze `besetzung_nicht_vier` und `entlassung_mit_gegenstimme_nein`. |
| Lean 13, 15, 16 | Beispiel für `offen`; vor dem 1. September 2019 `none`; Zeilen der Modultabelle ergänzt. |
| Recht 15, 17, Lean 6, 14 | Nicht geändert: Hinweise ohne anderes Ergebnis (17: nicht selbst geprüft). |
