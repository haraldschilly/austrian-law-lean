# Review: Kärntner Volksbefragung (K-VbefrG, Bauschbetrag 20000964) und Wiener Petitionen

Datum: 2. 1. 2027. Dateien: `AustrianLawLean/KtnVolksbefragung/{Anordnung,Antrag,Kosten}.lean`,
`AustrianLawLean/WrPetitionen/Voraussetzungen.lean`, `AustrianLawLean/Fragen/{VolksbefragungKaernten,PetitionenWien}.lean`.
Der Reviewer (frischer Unteragent, zwei Schritte: erst Gesetzestext, dann Modell) hat unabhängig gerechnet.

## Erledigung

| Klasse | Fund | Erledigung |
| --- | --- | --- |
| 1 | § 18b K-VbefrG verweist auf § 87 Abs 1 K-LTWO (Sonntage hindern den Lauf nicht); die Kundmachungsfrist war nach AVG-Lesart verschoben | behoben: `kundmachungRechtzeitig` ohne Verschiebung (`Fristfunktion.zeitablauf`); Sonntagsbeispiele angepasst |
| 1 | Wien Art. I § 1 Abs 5: Jahrestag auf Sonntag, nächster Werktag möglich, Ergebnis `nein` am 3. 1. 2028 zu sicher | behoben: `offen`, wenn der Jahrestag Samstag, Sonntag oder Feiertag ist (Lesart AVG § 33 Abs 2); Beispiel und Frage angepasst |
| 1 | Wien Art. II (Landesangelegenheit) fehlt in `petitionAusschussPflicht` | offen, siehe `PR.md` |
| 1 | `ausschussVorabOffen` gab `ja` bei Quorum, der Docstring sagt `offen` | behoben: Funktion entfernt, Vorabentscheidung als `Nicht modelliert` |
| 1 | § 3 Abs 3: Erscheinen hebt die Pflicht auf, aber ohne Hinweis war `offen` | behoben: Erscheinen zuerst geprüft (`weiterbehandlungPflicht`) |
| 1 | § 5 Abs 5 K-VbefrG: Wirkungsbereich und Frage-Wertung fehlen in `antragPruefung`; Bundessache als Landtagsbeschluss ergibt `pflicht` | offen, siehe `PR.md` |
| 2 | Frage Kärnten zu Bauschbetrag: Antwort „Offen“ beachtet nicht, dass Kostenersatz nach Abs 2 das Drittel ist | offen (Lesart im Modul), siehe `PR.md` |
| 2 | Frühere Quoren (§ 1: 15 000 vor 2018) und Fassung der Jahresfrist in Wien (2014) | Fassung vor 2018 bzw. 2023 ist `offen`; die Jahresfrist-Fassung von 2014 nicht geprüft, siehe `PR.md` |
| 2 | Antragsteller und Bevollmächtigter: Parteien nicht ausgeschlossen (B1229/06) | `bevollmaechtigterZulaessig` vorhanden, nicht in `antragPruefung` verdrahtet; offen, siehe `PR.md` |
| 2 | § 3 Abs 5 Eintragung im Wählerverzeichnis ist keine Eingabe | offen, siehe `PR.md` |
| 2 | `drittelErreicht 0 0` war `true` | behoben: 0 < Mitglieder und Unterstützer ≤ Mitglieder |
| 3 | Beispiel „Mittwoch 10. 3. 2027“ als Abstimmungstag (kein Sonntag) | behoben: Sonntag 7. 3. 2027 |
| 3 | Antworten begannen mit „Ja,“ bei Wahl/Zahl-Fragen | behoben |
| 3 | Verweise auf `PRUEFBLATT.md` (nicht im Repo) | behoben |
| 4 | „Art. I §§ 1, 3, 5“ (§ 5 nicht modelliert) | behoben |
| 4 | Überschrift „nicht im Stimmverzeichnis“ widerspricht dem Text | behoben |

Unabhängig bestätigt: Grenztage für Kärnten (3. 1., 5. 1., 6. 1., 10. 3., 7. 3., Bestätigung 2025/2026, 7 499/7 500) und Wien (Alter, Nebenwohnsitz, 2. 1. 2028).
