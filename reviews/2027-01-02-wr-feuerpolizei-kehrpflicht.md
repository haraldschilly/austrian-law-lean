# Review: Wiener Feuerpolizeigesetz 2015 (§§ 14, 16, 23)

K = `AustrianLawLean/WrFeuerpolG/Kehrpflicht.lean`, F = `AustrianLawLean/Fragen/WrFeuerpolG.lean`. Quellen: nur der übergebene Gesetzestext, INDEX.md (Fassungsdaten) und die Fälle-Datei. Nichts gebaut.

## Eigene Antworten vorab (nur aus dem Text)
- Befund: höchstens 13 Wochen = 91 Tage alt, dazu positiv, schlüssig, Stand der Technik, befugte Person, von Betreiberseite vorgelegt. 4.1.2027 reicht bis 5.4. (91), nicht 6.4. (92).
- Ankündigung: spätestens 28 Tage vor dem ersten Termin (29.3.2027: 1.3. genügt, 2.3. nicht).
- § 16: Überprüfung und positiver Befund (oder Bescheid, Abs 3); Nichtbenützung: Bekanntgabe und datierte schriftliche Bestätigung beider. § 23 Abs 3: 21 000 Euro, Ersatzfreiheitsstrafe bis 6 Wochen.
- Geltung: 16.12.2017 keine, 19.12.2017 geltende § 14-Fassung; 29.2.2024 alte, 1.3.2024 geltende § 23-Fassung.

## Befunde
1. **Klasse 1, sicher.** F `frage_ankuendigung_vier_wochen`: „Bei einer Ankündigung am 28. März wären es 27 Tage“. Bei erstem Termin 29.3. ist das 1 Tag. Der Satz `ankuendigung_grenze` hält die Ankündigung (1.3.) fest und verschiebt den Termin auf den 28.3.
2. **Klasse 1, sicher.** K `ankuendigungRechtzeitig`: Ankündigung nach dem ersten Termin gibt `none`. § 14 Abs 6: „mindestens vier Wochen vor dem ersten Termin“. Das steht fest: `some false`, nicht offen.
3. **Klasse 1, sicher.** K Kopf, Rechtsprechung: Suche nach „§ 14“ und „14 Abs“ in den 14 Volltexten, „kein Treffer“. Falsch: Die Fälle-Datei hat mehrere Treffer, u. a. VGW-011/075/7567/2025 (Auftrag nach § 13 Abs 1 und § 14 Abs 1; „§§ 14 Abs. 1, 2 und 5“), VGW-101/042/10516/2024, VGW-011/009/17646/2024. Suche neu machen und die Stellen lesen.
4. **Klasse 2, sicher.** K: § 14 Abs 5 Satz 2 („vom Beginn der den vorgesehenen Zeitpunkt beinhaltenden Kalenderwoche bis zum Ablauf der darauffolgenden Kalenderwoche“) ist ein berechenbares Fenster (Montag der Terminwoche bis Sonntag der Folgewoche). Es fehlt und steht nicht unter „Nicht modelliert“.
5. **Klasse 1, sicher.** K Docstring `naechsterTerminVorgesehen` und Befunde: „eine frühere Überprüfung“ verschiebt nicht. Satz 2 erlaubt auch spätere (bis Ende der Folgewoche); „frühere“ steht nicht im Text.
6. **Klasse 2, sicher.** K „Nicht modelliert“: „§ 14 Abs 6 zweiter Satz, Abs 7 …: Form, keine Frist“. Abs 7 Satz 2 hat eine Frist („mindestens vier Wochen“), die `ankuendigungRechtzeitig` laut Docstring umsetzt. Widerspruch. Abs 6 Satz 2 ist eine Betreiberpflicht (ungehinderte Durchführung), eigener Grund nötig. Die Unterscheidung mehr als zwei Wohneinheiten (Anschlag) oder sonst (Verständigung der Eigentümer) fehlt.
7. **Klasse 2, sicher.** K: § 14 Abs 1 Satz 2 und 3 (vier Termine, mindestens einmal jährlich kehren und Verbrennungsluft prüfen) fehlen und sind nicht genannt (nur Satz 1 steht dort).
8. **Klasse 2, sicher.** F `frage_befund_91_tage` („Reicht … ein Befund“, „Ja“) und K `befundAktuell`: geprüft wird nur das Alter. § 14 Abs 2 Z 2 verlangt „positiver, schlüssiger und dem Stand der Technik entsprechender Befund einer befugten Person“, vorgelegt. Auch ein negativer Befund bekäme „Ja“. Frage einschränken („dem Alter nach“) oder Eingaben ergänzen.
9. **Klasse 2, sicher.** K Kopf „Geltungsbeginn“: „Die Funktionen mit `Datum`-Argument geben vor dem Beginn … `none`“. `naechsterTerminVorgesehen` hat keine Sperre und liefert immer ein Datum.
10. **Klasse 2, sicher.** K Kopf: Befunde nennen `geldstrafe_hoechstens`, ebenso die Modultabelle; der Satz heißt `kehr_geldstrafe_hoechstens` (der Name ohne Präfix gehört zu `KtnRDG`). Er zeigt nur Wert und `none`, nicht „Obergrenze“.
11. **Klasse 2, sicher.** K `nur_alle_vier_benuetzt_nicht`: „nur alle vier“ ist mit 3 von 16 Fällen nicht bewiesen (fehlende Rauchfang-Bestätigung, fehlende Schriftform ungeprüft). Allsatz beweisen. Ebenso `positiver_befund_hebt_verbot` (4 von 8).
12. **Klasse 2, sicher.** K `untersagt`: § 16 Abs 3 „Diese Feststellung gilt als Befund gemäß Abs. 2.“ Docstring sagt nicht, dass `befundPositiv` den Bescheid einschließt und sonst den Befund der Rauchfangkehrerin meint (Abs 2 Satz 2).
13. **Klasse 2, ziemlich sicher.** K „Nicht modelliert“: § 16 Abs 4 („mindestens einmal jährlich“), Abs 5 (Frist nächster Termin) und § 13a Abs 1 („bis zum Ende des dritten Folgemonats“) sind berechenbar; „offen für eine spätere Fassung“ und „ohne eigene Zahl, außer …“ sind keine Gründe. § 23 Abs 5 ist kein „Straftatbestand“, sondern begrenzt § 33a VStG auf zwei Fälle.
14. **Klasse 2, ziemlich sicher.** K „Anwendung“ und „Nicht modelliert“: Die Kehrverordnung bestimme, wann überprüft wird, „§ 13a Abs 3 verweist darauf“; die Termine stünden dort. § 13a Abs 3 betrifft nur die Datenerfassung; den Rhythmus regelt § 14 Abs 1 und 5 selbst. (Verordnung nicht geprüft.)
15. **Klasse 3.** F `frage_wiederinbetriebnahme_ohne_befund`: „nur den Stillstand bestätigt“ (Rauchfangkehrerin allein) heißt nach § 16 Abs 1: Anlage gilt weiter als benützt. Die Antwort „Nein“ setzt die Bestätigung beider mit Datum voraus; so formulieren. „Gasheizung“ ist nicht „Abgasanlage“.
16. **Klasse 3.** 29.3.2027 ist Ostermontag (unglückliches Beispiel). „damit sie … gelten“ sagt der Text nicht. `befund_nach_pruefung_offen`: „offen“ für einen bei der Prüfung noch nicht vorhandenen Befund; besser als unzulässige Eingabe benennen. „Für jedes Datum“ (`befund_zu_alt`) gilt nur ab 19.12.2017 und Befund vor Prüfung. `ersatzFreiheitsstrafeHoechstWochen` ist eine Konstante ohne Satz und ohne Datumssperre.

## Nebenbei (nicht bewertet)
§ 23 Abs 5 nennt „§ 14 Abs. 6 erster Fall“, § 23 Abs 1 stellt aber § 14 Abs 6 gar nicht unter Strafe (nur Abs 1, 3, 5). Möglicher Textfehler, vor einer Meldung prüfen.

## Geprüft und richtig
- Die sechs Zitate im Kopf (§ 14 Abs 2 Z 2, Abs 5, Abs 6; § 16 Abs 1, Abs 2 Satz 3; § 23 Abs 3) stimmen wörtlich.
- 91 Tage und Grenze 5./6.4.2027; 28/27 Tage im Satz `ankuendigung_grenze`; 2 100 000 Cent; 6 Wochen; `none` am 16.12.2017 und 29.2.2024 mit dokumentierten Vorfassungen. Daten der §§ 14, 16, 23 passen zum INDEX.
- Die Lesart „Woche = 7 Tage“ ist gekennzeichnet und vertretbar. `giltAlsBenuetzt` und die Wahrheitstafel von `untersagt` entsprechen dem Text.
- LVwG-Zitat zu § 16 Abs 2 (2.6.2025, ECLI) steht wörtlich in der Fälle-Datei; Trefferzahlen passen zum INDEX.
- Antworten „Nein/Ja/21 000“ stimmen jeweils mit dem Funktionswert überein.

## Erledigung

| Nr. | Befund | Was geschehen ist |
| --- | --- | --- |
| 1 | Frage: „Ankündigung am 28. März“ verwechselt Ankündigung und ersten Termin | geändert (`Fragen/WrFeuerpolG.lean`) |
| 2 | `ankuendigungRechtzeitig` gibt `none` bei Ankündigung nach dem ersten Termin, der Review wünscht `some false` | nicht geändert: eine Ankündigung nach dem Termin ist eine unmögliche Eingabe und wird nach den Regeln des Repos als `none` ausgegeben |
| 3 | Rechtsprechung: „kein Treffer“ für § 14 sei falsch; VGW-011/075/7567/2025 nenne § 14 | geprüft: die Normangaben der Kopfzeilen nennen dort § 13 Abs 1, nicht § 14; Kopf korrigiert und die Fundstellen genannt |
| 4 | „frühere Überprüfung“ steht nicht im Text (Abs 5 Satz 2 erlaubt auch spätere) | geändert: Befunde-Abschnitt nennt die Kalenderwoche bis zur Folgewoche |
| 5 | Kalenderwochenfenster fehlt unter „Nicht modelliert“ | ergänzt |
| 6 | Abs 7 ist nicht „Form, keine Frist“ | geändert: Vierwochenfrist des Abs 7 als dieselbe Funktion genannt |
| 7 | § 14 Abs 1 Satz 2 und 3 ungenannt | ergänzt |
| 8 | `befundAktuell` prüft nur das Alter; „Ja“ zu weit | Docs und Befunde-Abschnitt; Frage 2 nennt die Voraussetzungen |
| 9 | `naechsterTerminVorgesehen` ohne Geltungsbeginn | geändert: gibt `none` vor 19. 12. 2017; Satz auf `some` angepasst |
| 10 | Befunde und Modultabelle nennen den alten Satznamen | geändert auf `kehr_geldstrafe_hoechstens`, `kehr_befund_grenze` |
| 11 | Sätze decken nur Beispiele, keine Allsätze | offen: `befund_zu_alt` als Allsatz gefasst; Wahrheitstafeln bleiben Beispiele und sind so benannt |
| 12 | `untersagt`: Bescheid nach § 16 Abs 3 fehlt in der Erklärung | Docstring ergänzt |
| 13 | § 16 Abs 4/5 und Frist § 13a ohne Grund | Begründung unter „Nicht modelliert“; § 23 Abs 5 richtig beschrieben; möglicher Textfehler vermerkt |
| 14 | Kehrverordnung-Satz ungenau | geändert: § 13a Abs 3 verknüpft Datenerfassung mit Hauptkehrung; Verordnung nicht gelesen |
| 15 | Frage 1: „Gasheizung“, nur Stillstand bestätigt | geändert: Abgasanlage, ohne positiven Befund; Bescheid nach § 16 Abs 3 genannt |
| 16 | 29. März 2027 ist Ostermontag; „damit sie gelten“; Konstante ohne Satz | Frage angepasst, Lesart zu Kalendertagen genannt; Konstante als Angabe belassen |
| Nebenbei | § 23 Abs 5 nennt § 14 Abs 6, Abs 1 nicht | als möglicher Textfehler vermerkt, nicht gemeldet |
