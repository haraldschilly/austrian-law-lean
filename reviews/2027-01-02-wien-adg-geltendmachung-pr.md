# Review: Wiener ADG, Geltendmachung (`AustrianLawLean/WienADG/Geltendmachung.lean`, `AustrianLawLean/Fragen/WienADG.lean`)

Unabhängige Prüfung: zuerst Gesetzestext (20000171, Stand 2027-01-02), Änderungsgesetz LGBl. Nr. 58/2026 und die Fragen ohne Antworten, dann Modell, Prüfblatt, früheres Review. Kein Build, keine Mutationsprobe.
Übereinstimmung: 1.000 Euro neben dem Vermögensschaden (1.200 Euro im Beispiel); keine Klage nach Einigung binnen drei Monaten; Fristen alt ein bzw. drei Jahre, neu drei Jahre; Abs 1, 2, 4, 5 unverändert; Untergrenze nach Abs 5.
LGBl. Nr. 58/2026 (kundgemacht 15.12.2026) enthält **weder eine Inkrafttretens- noch eine Übergangsbestimmung**. Die offene Antwort für noch nicht verjährte Alt-Belästigungen bleibt damit vertretbar.

## Befunde

1. **Klasse 1.** `klagevoraussetzungen`, Feld `Sachlage.schlichtungEingeleitet`: Ein laufendes Verfahren ergibt `offen`.
   § 4a Abs 1: „nur geltend gemacht werden, wenn in der Sache vorher … ein Schlichtungsverfahren gemäß § 7a durchgeführt wurde“; § 7a Abs 3: „Das Schlichtungsverfahren endet mit der Einigung oder mit der Zustellung der Bestätigung“.
   Gegenbeispiel: Antrag am 1. März 2027, Klage am 5. März, noch keine Einigung, keine Bestätigung: Das Verfahren ist nicht durchgeführt, die Klage unzulässig; das Modell sagt `offen`.
   Der Felddoc liest selbst „durchgeführt = eingeleitet und mit Bestätigung abgeschlossen“ und gibt für das Gegenteil trotzdem `offen`. Das frühere Review (Befund 2) ist nur im Text erledigt.
   Ändern: Feld `schlichtungAbgeschlossen` (Bestätigung zugestellt); `false` ergibt `.unzulaessig`. `offen` nur bei zugestellter, aber der Klage nicht angeschlossener Bestätigung (`bestaetigungVorhanden = false`). Beispiel und Satz für das laufende Verfahren ergänzen.
2. **Klasse 2.** Modulkopf („Quellen“, „Geltungsbeginn“), Docstring `fassungNeu`, Prüfblatt (Tabelle 2, Gesamtbefund), `PR.md`: „Wortlaut des Änderungsgesetzes … nicht gelesen“. Das ist überholt.
   Ändern: LGBl. Nr. 58/2026 Z 3 als gelesen anführen; es enthält keine Inkrafttretens- und keine Übergangsregel; der 16.12.2026 ist der Tag nach der Kundmachung und deckt sich mit der RIS-Fassung LWI40018512.
   Den Bezug auf § 12 Abs 2 („dieses Gesetzes“ = Stammgesetz) streichen.
3. **Klasse 2.** `frage_wadg_belaestigung_neu`: „Wie lange haben Sie Zeit für die Klage? Drei Jahre“. § 4a Abs 3 nennt keinen Fristbeginn; Abs 4: „Die Einleitung des Schlichtungsverfahrens … bewirkt die Hemmung der Fristen“; Abs 5: „zumindest noch eine Frist von drei Monaten“; Abs 1 verlangt vorher die Schlichtung.
   Ändern: „Drei Jahre Verjährungsfrist (wann sie beginnt, sagt das Gesetz nicht; angenommen ist der Tag des Vorfalls). Vorher ist die Schlichtung nötig; sie hemmt die Frist, und danach bleiben mindestens drei Monate.“
4. **Klasse 3.** `frage_wadg_klage_einigung`: Der Satz setzt `nachAHG := false`, die Frage sagt es nicht (beim Anspruch nach dem AHG antwortet das Modell `offen`). Ändern: „Ihr Anspruch wird nicht nach dem Amtshaftungsgesetz entschieden.“ ergänzen.
5. **Klasse 3.** Modultabellen-Zeile (Modul und `site/module.md`): `klage_nach_einigung_unzulaessig` gibt es nicht. Ändern: `einigung_schliesst_klage_aus`, danach `tools/module_erzeugen.py`.
6. **Klasse 3.** Lesarten: Nicht unterschieden wird, ob die alte Jahresfrist am 16.12.2026 schon abgelaufen war (Belästigung vom 1. Juni 2025, ohne Hemmung) oder noch lief (1. Juni 2026: bis mindestens 1. Juni 2027 jedenfalls offen für die Klage, ohne Rücksicht auf die neue Frist).
   Für die erste Gruppe spricht die allgemeine Regel des § 5 ABGB (keine Rückwirkung) gegen ein Wiederaufleben; das ist eine Einordnung, nicht im W-ADG geregelt und hier ohne Rechtssatz zur Verlängerung.
   Ändern: im Kopf unter „Lesarten“ beide Gruppen nennen; die Antwort zum 1. Juni 2026 um „ein Jahr steht jedenfalls offen“ ergänzen (Beginn-Lesart wie oben).
7. **Klasse 4.** `mindestEndeNachBestaetigung`: Der 10. April 2027 im Beispiel ist ein Samstag. Die Untergrenze stimmt, ein Hinweis „Ende verschiebt sich hier voraussichtlich auf Montag, nicht gerechnet“ fehlt (`Grundlagen/Fristende.lean` wird nicht benutzt).
8. **Klasse 4.** `frage_wadg_schadenersatz_mindestbetrag`: „wegen Ihrer Herkunft“ kann auch die Staatsangehörigkeit meinen, die § 2 Abs 6 grundsätzlich ausnimmt. Ändern: „wegen Ihrer ethnischen Zugehörigkeit“.
9. **Klasse 4.** „Nicht modelliert“ nennt §§ 1, 7, 7b und 8 bis 11 nicht (etwa die Zweimonatsfrist in § 10a Abs 5). `andere_drei_jahre` gilt laut Satz für jeden Tag, auch vor den gelesenen Fassungen (vor 2013).

## Prüfblatt und Suche

* § 1, § 6, § 11 („no effect“) nachgelesen: für die modellierten Funktionen richtig.
* Wiederholte Abfrage „Wiener Antidiskriminierungsgesetz“ (Justiz, Rechtssätze): 0 Treffer, wie angegeben.
* Zur Alt-Frist gesucht: RS0008705 betrifft nur die **Verkürzung** einer laufenden Frist (neue Länge, Lauf ab Inkrafttreten); zur Verlängerung wurde in zwei Abfragen kein passender zivilrechtlicher Rechtssatz gefunden (Entscheidungstexte nicht durchsucht).
* Verordnungen zum Gesetz (`verwandt.py`): nichts gefunden.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Klasse 1) | Feld heißt `schlichtungAbgeschlossen`; `false` ergibt `.unzulaessig`, mit Beispiel für das laufende Verfahren. |
| 2 (Klasse 2) | Kopf, Docstring `fassungNeu`, Prüfblatt und PR-Text: LGBl. Nr. 58/2026 gelesen, ohne Inkrafttretens- und Übergangsregel; Bezug auf § 12 Abs 2 gestrichen. |
| 3 (Klasse 2) | Antwort nennt Beginn, Schlichtung, Hemmung und die drei Monate. |
| 4 | Frage nennt den Ausschluss des Amtshaftungsfalls. |
| 5 | Modultabelle nennt `einigung_schliesst_klage_aus`. |
| 6 | Lesarten nennen beide Gruppen; Antwort zum 1. Juni 2026 nennt das eine Jahr. Für abgelaufene Fristen bleibt `none`, weil die Hemmung keine Eingabe ist. |
| 7 | Docstring nennt den Samstag. |
| 8 | Frage spricht von ethnischer Zugehörigkeit; statt Vermieter ein Bereich, für den das Gesetz gilt. |
| 9 | §§ 1, 7, 7b, 8 bis 11 unter „Nicht modelliert“; Docstring `andere_drei_jahre` eingeschränkt. |
| Lean-Aussagen 8 | `belaestigung_vor_aenderung_offen` gilt für jeden Tag vor dem 16.12.2026, mit Beispiel. |
