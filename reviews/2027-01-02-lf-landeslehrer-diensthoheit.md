# Review: lf-landeslehrer-diensthoheit (NÖ, OÖ, Slbg, Stmk)

Gegen den Gesetzestext der vier Dateien. Judikatur und LLDG/LDG nicht geprüft.

## Klasse 1
1. NoeLLDHG `ungebunden`, §7 Abs 4: „innerhalb von vier Monaten nach der Aufforderung“. Das Modell lässt jeden Vorschlag binden, auch den verspäteten. Fall: Vorschlag im 6. Monat, `ungebunden true true = .nein`, richtig `.ja`. Befund „Die Bindung bei Vorschlag ist nie aufgehoben“, `ungebunden_nur_ohne_vorschlag` und Lesart „egal wann“ widersprechen dem Text.
2. OoeLFDHG `ohneBindung`, §2a Abs 6: „nicht binnen zwei Monaten nach der Wahl“. Derselbe Fehler: gültiger Vorschlag nach 3 Monaten gibt `.nein`, richtig `.ja` (der Text ordnet dann „ohne Bindung“ an).
3. OoeLFDHG `lehrervertreterWaehlbar`, §2a Abs 7: „in einem öffentlich-rechtlichen Dienstverhältnis stehende“ fehlt. Fall: unbescholtene Vertragslehrperson im Dienststand gibt `.offen`, richtig `.nein`.
4. SbgLFDHG `beschlussSbg`/`beschlussfaehigSbg`, §8 Abs 2: quorumfähig sind nur „Mitgliedern (Ersatzmitgliedern)“; beim privaten Schulerhalter stimmt „außerdem“ sein Vertreter mit. Dieser Fall fehlt (auch in „Nicht modelliert“). Fall: 2 Mitglieder + Vertreter, alle Ja: `beschlussSbg 3 3 0 = .ja`, richtig `.nein`.
5. StmkLFDHG `strafeZuzaehlung`, §4 Abs 5: „die Stimmen für die strengste Strafe jenen für die nächstmildere … zuzuzählen“. Stimmen für die (nicht einstimmige) Entlassung haben keinen Platz und fehlen damit auch im Nenner. Fall: 2 Entlassung, 1 Geldstrafe, 2 Verweis: `strafeZuzaehlung [1,2] = some 1` (Verweis); mit Zuzählung der Entlassungsstimmen hat die Geldstrafe 3 von 5. Befund sagt „bleibt offen“, die Funktion antwortet trotzdem bestimmt.
6. NoeLLDHG `imAmt`: prüft weder Beginn noch §8 (Tod, Verzicht, Disziplinarstrafe, Dienstende, Abberufung) und sagt `.ja`. Fall: `imAmt ⟨2020,1,1⟩ (nominellesEnde 2022) false = .ja` (Bestellung wirkt erst 1.8.2022). Am 1.8.2027 mit neu bestellter Kommission (Wirkung 1. August) ebenfalls `.ja`.

## Klasse 2
7. Zeiträume um einen Tag zu weit: `vertretungWertung` (§4 Abs 1 Z 2), `urlaubLaenger` (Slbg §7 Abs 4), `nominellesEnde` (NÖ §7 Abs 5), `funktionsEndeStmk` (§6 Abs 1). Ist `ende` der letzte Tag, so sind 1.1. bis 1.4. drei Monate und ein Tag: Modell `false`, richtig „mehr als drei Monate“; 1.1. bis 1.3. ist mehr als „bis zu zwei Monaten“ (Modell `.offen`). Fünf Jahre ab 1.8.2022 enden am 31.7.2027. Keine Deklaration sagt, dass `ende` der Tag nach dem Zeitraum wäre.
8. NoeLLDHG `imAmt`, §7 Abs 5: „auch nach dem Ablauf … bis zur Bestellung der neuen Disziplinarkommission wahrzunehmen“. `neubestellt = false` heißt nicht bestellt; Modell `.offen` statt `.ja` (ohne §8-Gründe).
9. SbgLFDHG Befund „Keine Abberufung ohne Grund … nur vorgeschrieben, wenn einer der Fälle des Abs 5 vorliegt“: falsch, §7 Abs 9 schreibt sie auch bei grober Pflichtverletzung vor („Sie hat ein Mitglied … abzuberufen“). Die Lesart im selben Kopf sagt das selbst.
10. Fehlende Voraussetzungen (nie falsches Ja, aber `.offen` statt `.nein`): `besetzungSbg` ohne „die Landesbedienstete sein müssen“; `einladungWertung` ohne „nachweislich“.
11. StmkLFDHG `beschlussLf`/`beschlussDk`: Anwesende ungeprüft. `beschlussLf true 0 0 0 true = .ja` (Quorum verlangt mindestens drei Personen, die Kommissionen haben höchstens fünf).
12. Fragen `lf_frage_stmk_entlassung_nein`: „Sechs Mitglieder stimmen dafür, eines dagegen“ sind sieben; die Disziplinarkommission (§4 Abs 2) hat höchstens fünf.
13. „Nicht modelliert“: Stmk §2 Abs 3 (Dienstzuweisung „über drei Monate“, Stammschule) und OÖ §2b Abs 3 („innerhalb von zwei Wochen“) sind rechenbar; „kein Rechenschritt“ trägt nicht.

## Klasse 3
14. Fragen `lf_frage_stmk_strafe_mittel`: Antwort beginnt mit „Die mittlere Strafe“, nicht mit Ja, Nein oder Offen.
15. Alle vier Köpfe: „Jede Antwort über einen Tag läuft über diese Funktion“ (`amStichtag`). Keine Entscheidungsfunktion und keine Frage ruft sie auf; `imAmt`, `vertretungWertung`, `urlaubLaenger` antworten auch vor dem Geltungsbeginn.
16. StmkLFDHG Kopf: „Die Verweisungen auf das LLDG 1985 … gelten in der Fassung … BGBl. I Nr. 102/2018“: Im Stmk-Text gibt es keine solche Regel (sie steht in OÖ §3a und Slbg §11).
17. StmkLFDHG Kopf: §3 Abs 4 und §4 Abs 4 „in der Fassung LGBl. Nr. 87/2013“: §8 Abs 3 nennt nur §3 Abs 3 und 6 und §4 Abs 1 (dazu den Vermerk bei §4 Abs 5).
18. SbgLFDHG „Nicht modelliert“: „§ 6 (Ahndung nach § 77 LLDG)“: §6 ist aufgehoben (§12 Abs 6); die Ahndung steht in §4.
19. SbgLFDHG Befund: Ersatz „§ 7 Abs 3 dritter Satz“ ist der vierte Satz. Frage: „§ 7 Abs 5 Nr 3“ statt Z 3, „ordnungsgemäßer“ Einladung fehlt.
20. OoeLFDHG: §2a Abs 7 steht unter „Nicht modelliert“, ist aber modelliert. `pensionsbehoerde`: Personenkreis ist der Ruhestand „im Zeitpunkt des Inkrafttretens“ (1.9.2019), nicht „bereits im Ruhestand“. `ohneBindung`: „darf“ statt „hat … zu bestellen“. Befund „ja braucht alle Regeln zugleich“: Zusammensetzung geht nicht ein.
21. NoeLLDHG: §7 Abs 4 zweiter Satz (Landesbedienstete statt Lehrperson) und §11 Abs 7 zweiter Satz (Amtsende) fehlen in „Nicht modelliert“. `bestellungWertung`: §7 Abs 3 gilt nur für die Mitglieder nach Abs 1 Z 3. Frage „an niemanden gebunden“ meint „an keinen Vorschlag“. `laienrichterWertung`: „Wahl“ statt Nominierung.

Ohne Fund: NÖ Senatsfälle §11 Abs 1 und 2 (sonstige offen); §10 Abs 1 Grenze 7 Tage und Dringlichkeit; §11 Abs 6 fünf Jahre und Verfahren; §11 Abs 7 Ruhen; OÖ §2 Abs 5 Quorum, Mehrheit, Stimmengleichheit, Zusammensetzungszahl; §1c Sonderurlaub (Grund, 3 Tage); §5 Abs 6 Stichtag 31.12.2026/1.1.2027; Stmk §3 Abs 3, 4, 6, §4 Abs 3, 4 und Entlassungs-Einstimmigkeit, Zuzählung ohne Entlassungsstimmen, §6 Abs 1 lit b und Abs 5a; Slbg §7 Abs 4 Ruhensfälle, Abs 5 vier Gründe, §8 Abs 2 Zahl drei und Abs 3 Gleichstand.

## Erledigung

Alle Befunde 1 bis 21 sind nachgeprüft. Geändert wurde im Modell und im Text; danach das Gate erneut durchlaufen.

| Befund | Erledigung |
| --- | --- |
| 1 | `ungebunden` nach dem Fristinhalt: Bindung nur durch einen Vorschlag innerhalb der Frist (`vorschlagInFrist`); Beispiel und Befund geändert |
| 2 | `ohneBindung` ebenso (`vorschlagInFrist`) |
| 3 | `lehrervertreterWaehlbar` mit `oeffentlichRechtlich` |
| 4 | `beschlussSbg` mit `vertreter`: Vertreter zählen zur Stimmenzahl, nicht zum Quorum; Beispiel aufgenommen |
| 5 | `strafeZuzaehlung` mit `entlassungStimmen`: nicht einstimmige Entlassung ergibt `none` |
| 6 | `imAmt` mit `beginn` und `erloschen`: Beginn und §-8-Gründe als Eingaben |
| 7 | Zeiträume beide Endtage eingerechnet: `vertretungWertung`, `urlaubLaenger`, `nominellesEnde` (Endtag 31. 7.), `funktionsEndeStmk` (Endtag 31. 8.); Beispiele geändert |
| 8 | `imAmt`: nach dem Ende ohne Neubestellung bleibt das Mitglied im Amt (`ja`) |
| 9 | Slbg-Befund: Abberufung nach Abs 5 und Abs 9 getrennt benannt |
| 10 | `besetzungSbg` mit `landesbedienstet`; `einladungWertung` mit `nachweislich` |
| 11 | `beschlussLf` und `beschlussDk`: weniger als drei oder mehr als fünf Anwesende |
| 12 | Frage Stmk: vier Mitglieder dafür, eines dagegen (Kommission hat höchstens fünf) |
| 13 | Nicht modelliert begründet (Frist nicht gerechnet, Zuständigkeit); Stmk-§ 2-Zuweisung bleibt ungerechnet |
| 14 | Frage Stmk-Strafausmaß beginnt mit „Ja.“ |
| 15 | Stichtag-Text korrigiert: die übrigen Funktionen prüfen den Stichtag nicht (Hinweis an den Aufrufer) |
| 16 | LLDG-Verweis mit Fassungsangabe im Stmk-Kopf entfernt |
| 17 | Fassungsvermerk 87/2013 auf § 3 Abs 6 und § 4 Abs 5 (§ 8 Abs 3) begrenzt |
| 18 | Slbg: § 3, § 5, § 6 als aufgehoben seit 2014 (§ 12 Abs 6), Ahndung in § 4 |
| 19 | Slbg § 7 Abs 3 vierter Satz; Frage mit „ordnungsgemäß eingeladen“ |
| 20 | OÖ § 2a Abs 7 aus „Nicht modelliert“ gestrichen; Personenkreis § 5 Abs 3 am 1. 9. 2019; `ohneBindung` mit „ist … zu bestellen“; Befund zur Zusammensetzung korrigiert |
| 21 | NÖ: § 7 Abs 4 zweiter Satz und § 11 Abs 7 zweiter Satz in „Nicht modelliert“; `bestellungWertung` nennt Abs 1 Z 3; Frage „keinen Vorschlag“. „Wahl“ statt „Nominierung“ nicht geändert: § 11 Abs 6 spricht von nominieren. |
