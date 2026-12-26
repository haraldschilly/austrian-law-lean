# Semantisches Review vom 26. Dezember 2026: Schülerbeihilfe, Einkommen und Unterrichtsmonate (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SchBG/Einkommen.lean`, `SchBG/Unterrichtsmonate.lean`, `Fragen/SchuelerbeihilfeEinkommen.lean`.

## Prüfumfang

* Zuerst Gesetzestext (§§ 3, 4, 5, 6, 9, 11, 11a, 23a, 26) und Fragen ohne Antworten gelesen und eigene Antworten notiert, dann verglichen.
* BVwG W128 2100151-1 und VwGH 94/10/0152 im Entscheidungstext gelesen. Prüfblatt: §§ 17, 22, 23b nachgelesen; Abfrage § 5 (Vwgh, Bvwg)
  wiederholt, je 0 Rechtssätze wie angegeben.
* Kein Build gelaufen. Grenzen (10 % und zwölf Monate, 14/15 Tage, halber Monat, 620 Euro, § 6, neun Zehntel, Jahresbeträge) stimmen.

**Funde: Klasse 1: 1, Klasse 2: 0, Klasse 3: 1, Klasse 4: 7.**

## Klasse 1: Falsches Ergebnis

**1.1 § 5 Z 1: „wiederkehrend“ wird auch für § 112 Z 1 verlangt** (`Einkommen.lean`, `hinzurechnungZ1`, `hinzurechnungZ1EngeLesart`,
`enge_lesart_rechnet_einmalige_hinzu`, Kopf „Lesarten“ 1).
Wortlaut (`NOR12128491`): ‚… Z 25, Z 27 und Z 28, sofern es sich dabei um wiederkehrende Leistungen handelt, und § 112 Z 1 EStG 1988‘.
Der Halbsatz steht **vor** „und § 112 Z 1“, nicht am Ende der Aufzählung, wie der Kopf behauptet. Er kann § 112 Z 1 nicht erfassen.
Gegenbeispiel: `hinzurechnungZ1 2026 .paragraph112Z1 false false 100000 = some 0`; nach dem Text sind 100 000 Cent hinzuzurechnen.
Die „Gegenlesart, er betreffe nur § 112 Z 1“ ist gerade die eine, die der Satzbau ausschließt; Funktion und Satz dazu sind verkehrt.
Vorschlag: Bedingung nur auf den Katalog des § 3 Abs 1 anwenden, § 112 Z 1 immer hinzurechnen. Falls eine Lesart bleibt:
Bezug nur auf das letzte Glied (Z 28) gegen Bezug auf die ganze Liste des § 3 Abs 1. Beispiel `.paragraph112Z1 false` ergänzen.

## Klasse 3: Überzogene oder unvollständige Aussage

**3.1 Reichweite von BVwG W128 2100151-1** (`Unterrichtsmonate.lean`, `Monat`, `## Spannungen`, `## Nicht modelliert`; `frage_kurzer_september`).
Zitat wortgleich und tragend (Schwelle vor Halbmonatsregel). Derselbe Beschluss sagt aber auch: Die Zahl der Unterrichtsmonate richtet sich
nach dem Schulzeitgesetz bzw. Organisationsstatut, nicht nach der Lage der Ferien oder der stundenplanmäßigen Aufteilung, und die Kürzung soll
nur Schulen treffen, deren Unterrichtsjahr schulzeitrechtlich kürzer als zehn Monate ist (mit ErläutRV 371 BlgNR XII. GP). Das fehlt.
Wer in `unterrichtsTage` den tatsächlichen Stundenplan eingibt, rechnet anders als das Gericht. Vorschlag: im Kopf und bei `Monat` nennen.

## Klasse 4: Kleinigkeiten

**4.1** `Einkommen.lean`, Beispiel unter `hinzurechnungZ1`: „Pflegegeld nie“ gilt nur für § 3 Abs 1 Z 3 lit a
(`… (.paragraph3 4 (some 'a')) true true 500 = some 500`). Dass die Ausnahme nur an Z 3 lit a hängt, ist zudem nicht als Lesart genannt.
**4.2** `Einkommen.lean`, Kopf: § 5 fehlt unter „Zitate“ (hätte 1.1 sichtbar gemacht).
**4.3** `Unterrichtsmonate.lean`, `## Spannungen`: Wortlaut und Entscheidung gehen nicht auseinander; nach AGENTS.md eine Wortlautfrage
(fetter Einleitungssatz), kein `###`-Eintrag. Es ist ein Beschluss mit Aufhebung und Zurückverweisung; das steht nirgends.
**4.4** `frage_einkommen_gesunken`: „10 Prozent“ ohne Bezugsgröße (gegenüber dem sonst nachzuweisenden Einkommen, etwa des Vorjahres).
**4.5** `frage_ferialjob`: Nur Stipendien **ohne Gegenleistung** zählen in den Höchstbetrag. Für Laien fehlt, dass bei Lohneinkünften für
2026/27 (Antrag 2026) das Jahr 2025 zählt (§ 4 Abs 2); der Sommer 2026 ist es nicht.
**4.6** § 23b (Schulversuche zur neuen Oberstufe: Fassung BGBl. I Nr. 9/2012) fehlt in beiden Modulen unter „Nicht modelliert“;
im Prüfblatt steht er ohne Begründung bei „ohne Wirkung“.
**4.7** Prüfblatt: § 17 Abs 1 wendet § 3 Abs 4 auf Erhöhungsanträge sinngemäß an, also nicht „ohne Wirkung“ auf die Schätzung; ein Hinweis
bei `schaetzungPflicht` genügt. § 22: zu Recht ohne Wirkung.

## Ohne Befund

VwGH 94/10/0152 (zur Schätzung nach § 3 Abs 3 alt: Einkommen nach § 4 Abs 1 mit §§ 5 und 6) ist richtig wiedergegeben und richtig nicht als
Rechtsprechungssatz geführt. Die übrigen Fragen beginnen mit Ja oder Nein, stimmen mit der eigenen Antwort überein und nennen ihre Annahmen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben: § 112 Z 1 wird immer hinzugerechnet; „wiederkehrend“ gilt für die Bezüge aus § 3 Abs 1; Gegenlesart „nur Z 28“ mit Satz (`hinzurechnungZ1`, `hinzurechnungZ1EngeLesart`, `enge_lesart_rechnet_einmalige_hinzu`). |
| 3.1 | Ergänzt: Monatszahl nach Schulzeitgesetz bzw. Organisationsstatut im Kopf und unter „Nicht modelliert“. |
| 4.1 | Lesart 1 nennt, dass die Ausnahme nur bei Z 3 lit a gilt. |
| 4.2 | § 5 unter „Zitate“ ergänzt. |
| 4.3 | Eintrag steht jetzt unter „Rechtsprechung“, mit Aufhebung und Zurückverweisung; kein Spannungs-Eintrag mehr. |
| 4.4, 4.5 | Fragen ergänzt. |
| 4.6 | § 23b unter „Nicht modelliert“. |
| 4.7 | Prüfblatt berichtigt (§ 17 Abs 1). |
