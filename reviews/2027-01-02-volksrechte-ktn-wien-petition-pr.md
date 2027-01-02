# Review: Kärntner Volksbefragung und Wiener Petitionen (zweite, unabhängige Prüfung)

Datum: 2. 1. 2027. Dateien: `KtnVolksbefragung/{Anordnung,Antrag,Kosten}`, `WrPetitionen/Voraussetzungen`,
`Fragen/{VolksbefragungKaernten,PetitionenWien}`. Erst blind aus den Gesetzestexten gerechnet, dann mit dem Modell verglichen.
Die mit „ausgeführt“ bezeichneten Ergebnisse wurden mit `#eval` nachgeprüft. Inoffiziell, keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

1. `unterstuetzungFrist`: Fällt der Jahrestag auf Samstag, Sonntag oder Feiertag, ist **jeder** spätere Tag `offen`. Ausgeführt:
   veröffentlicht 2. 1. 2027, am 1. 6. 2035 `offen`. Art. I § 1 Abs 5: „bis zum Ablauf eines Jahres“. Behebung: den nächsten Werktag
   berechnen (Bausteine aus `Grundlagen/Fristende`), `offen` nur bis dahin, danach `nein`; Beispiel am übernächsten Werktag.
2. `unterstuetzungFrist`: Die genannte Lesart (§ 33 Abs 2 AVG) kennt auch Karfreitag und 24. Dezember, der Code nicht. Ausgeführt:
   veröffentlicht 26. 3. 2026, am 30. 3. 2027 `nein`; veröffentlicht 24. 12. 2026, am 27. 12. 2027 `nein`. Behebung wie 1.
3. `unterstuetzungFrist` hat keinen Stichtag: veröffentlicht 3. 5. 2021, am 3. 1. 2022 `ja` nach der Fassung 2023. Die anderen
   Fassungen sind laut Kopf ungeprüft. Behebung: Veröffentlichung vor dem 1. 1. 2023 ergibt `offen`.
4. `petitionAusschussPflicht`, `frage_wrpet_quorum`: Art. II verlangt Behandlung auch bei „Angelegenheit der Gesetzgebung oder
   Verwaltung des Landes Wien“. Eine Landesangelegenheit mit 500 Unterschriften ergibt `nein` (ausgeführt), `zustaendigeStelle` sagt
   zugleich `land`. Behebung: Eingabe `landesangelegenheit`, Pflicht = Quorum und (Gemeinde oder Land); Antwort ergänzen.
5. `anordnung`: „aus dem selbständigen Wirkungsbereich des Landes“ (§ 1 Abs 1, § 5 Abs 2 und 5) ist keine Eingabe; ein
   Landtagsbeschluss über eine Bundessache ergibt `pflicht`, ebenso `antragPruefung` `ja`. Behebung: Eingabe `wirkungsbereichLand :
   Wertung` in beiden. „von besonderer Bedeutung“ (§ 1 Abs 1) steht weder als Annahme noch unter „Nicht modelliert“.
6. `antragPruefung`: § 5 Abs 5 verlangt auch „§ 2 Abs. 2“ (kurz, sachlich, eindeutig, ohne wertende Beifügungen). Nur die Zahl der
   Antworten wird geprüft; ein Antrag mit wertender Frage ergibt `ja`. Behebung: Eingabe zur Formulierung; bei Mangel nur der Form
   `offen` (§ 5 Abs 3, Änderungsanregung), nicht `nein`.
7. `kundmachungRechtzeitig` wendet § 18b (erst seit 20. 10. 2026) auf alle Abstimmungen ab 2000 an. Ausgeführt: Abstimmung 4. 1. 2026,
   Kundmachung Montag 24. 11. 2025 (Grenze Sonntag 23. 11.) ergibt `nein`. Behebung: vor dem 20. 10. 2026 `offen`, wenn die Grenze auf
   einen Samstag, Sonntag oder Feiertag fällt und die Kundmachung am nächsten Werktag liegt; Übergang im Kopf nennen.

Die Funde 4 und 5 stehen schon im ersten Review als Klasse 1 „offen“ und sind nicht behoben.

## Klasse 2 (mehr behauptet als belegt)

8. `frage_ktnvbefr_kundmachung`: „durch den Bürgermeister oder die Landesregierung“. § 2 Abs 6 setzt die sechs Wochen nur für die
   Kundmachung „auch vom Bürgermeister“; für das Landesgesetzblatt nennt er keine Frist. Die Antwort beginnt zudem mit „Ja, wenn“ auf
   „Wie lange“. Behebung: „Der Bürgermeister muss sie spätestens sechs Wochen vor dem Abstimmungstag ortsüblich kundmachen.“
9. `frage_ktnvbefr_bauschbetrag` antwortet „Offen“, der Satz beweist 45 000 Euro. § 18 Abs 3 nennt den Bauschbetrag den
   „Kostenersatz nach Abs. 2“: Die Gemeinde bekommt 1,50 Euro je Person, ob man das „Drittel“ nennt oder nicht; die zwei „Lesarten“
   führen zum selben Zahlbetrag. Behebung: Antwort 45 000 Euro; Befund in `Kosten` entsprechend fassen.
10. `zustaendigeStelle`: `nein` (keine Landesangelegenheit) ergibt `gemeinde`, auch für eine Bundessache; Z 1 (Voraussetzung in
    Art. II) ist keine Eingabe. Behebung: Gemeinde- und Landesfrage getrennt, sonst „nicht erfasst“; mit Fund 4 zusammenlegen.
11. Kopf von `WrPetitionen`, Befund zu § 3 Abs 1: „Dann ist das Ergebnis nicht `nein`, sondern offen“. Keine Funktion tut das
    (`petitionAusschussPflicht 499 .ja = .nein`). Behebung: Satz streichen und sagen, dass die Vorabentscheidung nicht modelliert ist.
12. Kopf und Doc zu `kundmachungRechtzeitig`: Das ‚…‘-Zitat zu § 87 Abs 1 K-LTWO ist nicht der Wortlaut. Richtig (LKT40021291):
    „Der Beginn und Lauf einer in diesem Gesetze vorgesehenen Frist wird durch Sonntage oder andere gesetzliche Feiertage nicht
    behindert. Das gleiche gilt für Samstage und den Karfreitag.“ Behebung: so zitieren und die Quelle im Stand führen.

## Klasse 3 und 4

13. (3) Art. I § 1 Abs 1 Satz 2 (einbringende Person, Zustelladresse) fehlt im Modell und unter „Nicht modelliert“.
14. (3) `frage_wrpet_quorum`: § 3 Abs 1 erlaubt vorab die Entscheidung über „die Voraussetzung nach § 1 Abs. 1 Z 2“, nicht allgemein
    über die „Zulässigkeit“. Gleich so im Befund.
15. (4) Köpfe von `Kosten` und `WrPetitionen` verweisen auf „Arbeitsmappe“ und „Prüfblatt“, die nicht im Repository liegen. `Antrag`:
    „siehe Abschnitt oben“, der Abschnitt folgt darunter.
16. (4) `bestaetigungFruehestens` nimmt eine Bestätigung nach der Antragstellung an (unmögliche Eingabe).
17. (4) Die zwei »…«-Zitate (VfGH) waren hier nicht am Text prüfbar (`hinweise.py`: „nicht prüfbar“).

## Geprüft ohne Fund

Grenzen 7 499/7 500, Bestätigung 31. 12. 2025/1. 1. 2026, Drittel, Wahltag und Feiertag (§ 2 Abs 3), Alter 16 am Geburtstag, Nebenwohnsitz,
1,50 Euro ab 16. 1. 2025. §§ 8, 9 und 19 K-VbefrG („keine Wirkung“) nachgelesen. Abfrage „Volksbefragung Bauschbetrag“ (Vfgh): 0 Treffer.
Keine weitere Verordnung zu den beiden Gesetzen gefunden (`verwandt.py` kennt die Ordner nicht; Themenordner gelesen).

## Erledigung

Jeder Fund wurde am Normtext nachgeprüft.

| Fund | Erledigung |
| --- | --- |
| 1, 2 | behoben: `offen` nur vom Jahrestag bis zum nächsten Werktag (`fristendeAvg33`, mit Karfreitag und 24. Dezember), danach `nein` |
| 3 | behoben: vor dem 1. 1. 2023 veröffentlicht `offen` |
| 4 | behoben: `petitionAusschussPflicht` nimmt Gemeinde- oder Landesangelegenheit; Satz `unter_500_keine_pflicht` |
| 5 | behoben: Eingabe `wirkungsbereichLand` in Anordnung, Verordnung und Antrag; ‚besondere Bedeutung‘ als Annahme benannt |
| 6 | behoben: Eingabe `formulierung`; ein Mangel nur der Formulierung (auch der Zahl der Antworten) ergibt `offen` (§ 5 Abs 3) |
| 7 | behoben: vor dem 20. 10. 2026 ist eine Kundmachung bis zum nächsten Werktag nach einer freien Grenze `offen` |
| 8, 9 | behoben: beide Fragen neu gefasst (nur Bürgermeister; 45 000 Euro) |
| 10 | behoben: `zustaendigeStelle` nimmt Unterschriften, Gemeinde- und Landesfrage; sonst „nicht erfasst“ |
| 11, 14 | behoben: Befund auf die Vorabentscheidung über § 1 Abs 1 Z 2 beschränkt |
| 12 | behoben: wörtliches Zitat mit `LKT40021291`, Norm im Stand |
| 13, 15 | behoben |
| 16 | behoben: Bestätigung nach der Antragstellung `none` |
| 17 | offen: die VfGH-Sätze sind vom Werkzeug nicht prüfbar, unverändert |

Aus der Prüfung der Lean-Aussagen zu diesen Modulen: Punkte 1, 2, 3 und 12 sind mit den Funden 1, 11, 5/6 und 9 erledigt; je ein
Allsatz in Anordnung (`individuell_ausgeschlossen`), Antrag (`nicht_eine_frage_nein`) und Petitionen (`unter_500_keine_pflicht`); der
Tag `@key art2` steht an `zustaendigeStelle`.
