# Zweitlesung vom 26. Dezember 2026: Schülerbeihilfe, Einkommen und Unterrichtsmonate

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten, unabhängig vom Autor. Geprüft nach
`.agents/skills/semantische-pruefung/SKILL.md`.

## Gegenstand und Umfang

`AustrianLawLean/SchBG/Einkommen.lean`, `SchBG/Unterrichtsmonate.lean`, `Fragen/SchuelerbeihilfeEinkommen.lean`,
die Änderungen in `SchBG/Hoehe.lean`, `SchBG/Besondere.lean` und der Eintrag in `site/befunde.md`.

* Zuerst Gesetzestext und Fragen gelesen und eigene Antworten samt Grenzwerten notiert, dann das Modell. Das
  frühere Review `reviews/2026-12-26-schbg-einkommen.md` erst danach.
* §§ 1, 1a, 20, 22, 23b und 26 nachgelesen.
* Volltextsuche ‚Schülerbeihilfengesetz UND "zehn Monaten"‘ (Bvwg) wiederholt: 6 Treffer wie angegeben; das
  Zitat aus W128 2100151-1 stimmt wörtlich.
* Kein Build gelaufen.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 6.** Grenzen (10 Prozent und zwölf Monate, 14 und 15
Tage, halber Monat, 620 Euro, § 6, neun Zehntel) und die acht Antworten stimmen mit den eigenen überein.

## Klasse 3: Überzogene oder unvollständige Aussage

**3.1 BVwG W277 2316443-1 fehlt** (`Unterrichtsmonate.lean`: `Monat`, `zehntel`, `## Rechtsprechung`;
`frage_neun_monate`). Die Entscheidung vom 24. März 2026 (ECLI:AT:BVWG:2026:W277.2316443.1.00) ist unter den
sechs Treffern der genannten Suche und entscheidet zu § 9 Abs 5: Vom Lehrplan vorgeschriebene Pflichtpraktika
während des Unterrichtsjahres zählen zum Unterricht. Die Bildungsdirektion hatte die Praktikumszeit abgezogen.
Wer `unterrichtsTage` ohne Praktikumszeiten eingibt, bekommt eine Kürzung, die das Gericht verneint. Vorschlag:
im Abschnitt `## Rechtsprechung` und bei `Monat` nennen.

**3.2 Befund auf der Webseite ohne die Ausnahme** (`site/befunde.md`, ‚Schülerbeihilfe: Kurze Monate …‘). Der Satz
‚bei neun Monaten zählen nur jene, die mindestens zur Hälfte Unterricht haben‘ gilt nicht, wenn das
Unterrichtsjahr nur wegen einer Reife-, Diplom- oder Abschlussprüfung oder einer Ferialpraxis verkürzt ist
(§ 9 Abs 5 letzter Satz; `zehntel … true = some 10`). `halbmonat_erst_unter_der_schwelle` hat nur `false`.
Vorschlag: ‚(außer das Jahr ist nur wegen Matura, Abschlussprüfung oder Ferialpraxis kürzer)‘ ergänzen.

**3.3 „immer“ und „nie“ an einzelnen Werten** (`Einkommen.lean`). `ferialarbeit_grenze`: ‚was ausschließlich in
Ferien liegt … zählt immer‘, bewiesen ist nur `istFerialarbeit true false 100`. `schaetzungPflicht_grenze`: ‚eine
saisonale Verminderung auf null nie‘, bewiesen ist ein Zahlenfall. Vorschlag: Allsätze ergänzen
(`∀ u t, istFerialarbeit true u t = true`; `∀ sj b e m, schaetzungPflicht sj b e m .saisonal ≠ some true`) oder die
Wörter streichen.

## Klasse 4: Kleinigkeiten

**4.1** `zehntel`: Die Schwelle prüft `10 ≤ ms.length`. Ein Eintrag `⟨30, 0⟩` zählt dabei mit:
`zehntel 2026 (⟨30, 0⟩ :: List.replicate 9 beispielVoll) false` ergibt `some 10` statt `some 9`. Dass Monate ohne
Unterricht nicht in der Liste stehen, sagt nur der Docstring von `Monat`. Vorschlag: vor dem Zählen auf
`0 < unterrichtsTage` filtern.
**4.2** `frage_neun_monate`: ‚Abschlussprüfung oder Ferialpraxis‘ lässt Reife- und Diplomprüfung weg. Für Laien ist
die Matura der wichtigste Fall. Vorschlag: ‚Matura, Diplom- oder Abschlussprüfung oder Ferialpraxis‘.
**4.3** `Einkommen.lean`, `einkommen`: ‚Einkommen nach dem SchBG‘, aber weder § 4 Abs 4 noch § 23a werden
abgezogen, und `ausserBetracht` und `keineEinkuenfte` sind nicht angeschlossen. Nirgends steht, dass `estg` schon
bereinigt sein muss. Vorschlag: im Docstring und unter „Nicht modelliert“ sagen.
**4.4** `Einkommen.lean`: § 23b fehlt weiterhin (das frühere Review meldet ihn als ergänzt; er steht nur in
`Unterrichtsmonate.lean`). Der Kopf sagt, § 26 enthalte keine Übergangsregel, nach der altes Recht weiter gilt;
§ 23b ordnet für Schulversuche zur neuen Oberstufe die Fassung BGBl. I Nr. 9/2012 an.
**4.5** `Einkommen.lean`, `## Geltungsbeginn`: Für § 4 ist § 26 Abs 2, 6 und 7 angegeben; die geltende Fassung mit
1. September 2022 ordnet § 26 Abs 22 Z 1 (§ 4 Abs 4) an.
**4.6** `Einkommen.lean`, Lesart 1: Als Gegenlesart ist nur ‚nur Z 28‘ genannt. Näher am Satzbau liegt, dass sich
‚sofern …‘ auf die mit ‚sowie‘ angehängte Gruppe Z 25, Z 27 und Z 28 bezieht. Vorschlag: diese Lesart mitnennen.


## Erledigung

| Fund | Was getan wurde |
|---|---|
| 3.1 | BVwG W277 2316443-1 im RIS gelesen; unter Rechtsprechung und bei `Monat` genannt |
| 3.2 | Ausnahme im Befund auf der Webseite ergänzt |
| 3.3 | Die beiden Docstrings auf die bewiesenen Werte eingeschränkt |
| 4.1 | `zehntel`: Monate ohne Unterrichtstage zählen nicht zur Schwelle |
| 4.2 | Antwort nennt Matura und Diplomprüfung |
| 4.3 | Docstring von `einkommen` und „Nicht modelliert“ sagen, dass `estg` schon vermindert einzugeben ist |
| 4.4 | § 23b unter „Nicht modelliert“; Satz zum Übergangsrecht auf die modellierten Bestimmungen begrenzt |
| 4.5 | Fundstelle § 26 berichtigt |
| 4.6 | Zweite Gegenlesart genannt |
