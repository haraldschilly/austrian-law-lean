# Semantisches Review vom 26. Dezember 2026: BPräsWG Unterstützung, Stimmabgabe, Wahlwerbung und Wahlkosten (zweiter Durchgang vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor und vom ersten Review. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`.

## Gegenstand

`AustrianLawLean/BPraesWG/Unterstuetzung.lean`, `AustrianLawLean/BPraesWG/Stimmabgabe.lean`, `AustrianLawLean/BPraesWG/Wahlwerbung.lean`,
`AustrianLawLean/BPraesWG/Kosten.lean`, `AustrianLawLean/Fragen/BPraesStimmabgabe.lean`, die Änderungen in
`AustrianLawLean/BPraesWG/Wahlvorschlag.lean` und `AustrianLawLean/BPraesWG/Ergebnis.lean`, der Eintrag ‚Spenden an Wahlwerber‘ in
`site/befunde.md`. Dazu die Erledigung in `reviews/2026-12-26-bpraeswg-stimmabgabe.md`.

## Prüfumfang

* Zuerst Normtext, Fragen, Signaturen und Grenztage, dann Vergleich mit dem Modell; das erste Review erst danach gelesen.
* Normtext: §§ 7, 8, 10a, 10b, 11, 24a, 25 BPräsWG samt den Vorfassungen der §§ 7, 24a und 25, §§ 18, 19, 20, 24 und 28 BPräsWG,
  §§ 67 und 70 NRWO, dazu § 4a Abs 2 EStG 1988 (Verweis in § 24a Abs 5 Z 4).
* Als ‚ohne Einfluss‘ geführte Stellen nachgelesen: §§ 25a, 26a, 26b. Kein Ergebnis ist betroffen.
* Rechtsprechung: ‚BPräsWG § 7‘ beim VfGH wiederholt; WI9/2022 ist am Rechtssatz richtig wiedergegeben.
* Kein `lake build`, kein Gate: Gegenbeispiele von Hand nachgerechnet.

## Gesamturteil

Die Module stimmen in Beträgen, Fassungsgrenzen und Verneinungen mit dem Text überein; kein falsches Ergebnis gefunden. Zu ändern ist der
Eintrag in `site/befunde.md`. Ein Punkt der Erledigung des ersten Reviews ist nur zum Teil ausgeführt.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 0, Klasse 4: 5.**

## Klasse 2: Irreführend oder überzogen

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `site/befunde.md`, ‚Spenden an Wahlwerber‘ | „sind seit 2024 anonyme Spenden schon über 150 Euro verboten“ ohne den Zeitraum. § 24a Abs 8 beschränkt die Spendenregeln auf „den Zeitraum zwischen dem Stichtag der Wahl und dem Wahltag“ des letzten Wahlgangs; außerhalb gibt `annahmeVerboten` `none`. | ‚Vom Stichtag bis zur Wahl sind bei der Bundespräsidentenwahl seit 2024 anonyme Spenden schon über 150 Euro verboten, davor (ab Juli 2012) erst über 1 000 Euro.‘ |
| 2.2 | `site/befunde.md`, ebenda; `Wahlwerbung.lean`, `verbot_seit_2024_nur_strenger` | „kein Verbot, das sich nach den alten Beträgen aus den Tatsachen ergab, ist weggefallen“: Der Satz vergleicht nur die Beträge in `fest`, also Abs 5 ohne Z 5 und Z 10 und mit denselben Tatsachen. Z 5 wurde gerade geändert und ist nicht mitbewiesen (von Hand gerechnet: auch dort fällt kein feststehendes Verbot weg). Die Begriffe, auf die § 24a verweist (§ 2 Z 5 PartG, § 4a Abs 2 EStG 1988), sind nicht über die Fassungen verglichen. | Im Eintrag ‚bei den Betragsgrenzen ist keine gestiegen‘ oder ‚soweit die Verbote nur an Beträgen hängen, ist keines weggefallen‘. Wer mehr sagen will, beweist Z 5 mit (`beteiligungVerbot` alt `ja` → neu `ja`). |

## Klasse 4: Prüfung und Prosa

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | `Kosten.lean`, `saetze`; `Stimmabgabe.lean`, `ausgabe`, `kuvertfarbe`, `verzeichnisZulaessig`, `strafrahmen` | Fund 4.2 des ersten Reviews ist als erledigt geführt, die Grenztage fehlen aber: 1. 10. 2011, 12./13. 7. 2017, 31. 3./1. 4. 2022, 31. 3./1. 4. 2023; der 1. 1. 2024 bei den drei Funktionen der Stimmabgabe; der 1. 1. 2002 und der 1. 1. 2004 bei `strafrahmen`. Ein um einen Tag verschobenes Datum bliebe unbemerkt. | Beidseitige Beispiele. |
| 4.2 | `Fragen`, `frage_gemeinde_entschaedigung`; `Kosten.lean`, `saetze` | Die Antwort lautet „Offen. Nach dem am 26. Dezember 2026 abgerufenen Text ja“; für Laien bleibt unklar, ob es 6 680 Euro sind. | ‚Nach heutigem Stand ja: 6 680 Euro. Steigt der Verbraucherpreisindex um mehr als zehn Prozent, ändert sich der Satz (§ 25 Abs 2).‘ |
| 4.3 | `Fragen`, `frage_anonyme_spende`, `frage_ausweisen_600` | „Angenommen ist eine Wahl mit Stichtag 22. Februar und Wahltag 23. April 2028 (Abs 8)“ sagt nicht, warum das zählt: Die Regel gilt nur in diesem Zeitraum. | ‚Die Regel gilt für Spenden zwischen Stichtag und Wahltag (§ 24a Abs 8); angenommen ist …‘ |
| 4.4 | `Stimmabgabe.lean`, `tatGiltAb`, Kopf ‚Geltungsbeginn‘ | § 28 Abs 2 und 3 nennen das Inkrafttreten der Fassungen von § 11 Abs 7 und 8, nicht den ersten Tag der Strafbarkeit; die frühere Fassung ist nicht geprüft. | ‚Beginn der modellierten Fassung‘. |
| 4.5 | `Wahlwerbung.lean`, `beteiligungVerbot` | Docstring zur Vorfassung: „Erreicht erst die Summe beider 25 %, ist das Ergebnis `offen`“. `offen` ist es auch, wenn der mittelbare Anteil allein 25 % erreicht (`direkt = 0`, `indirekt = 3000`). | ‚Erreicht der unmittelbare Anteil allein 25 % nicht, wohl aber mit dem mittelbaren, …‘ |

## Nachprüfung der Erledigung des ersten Reviews

Am Code bestätigt: 1.1, 2.1 bis 2.7, 3.1, 3.3, 3.4, 3.6, 4.1; 3.2 (Importe und Einträge im Stand) stichprobenweise. 3.5 ist nur im Docstring
von `Rahmen` eingeschränkt (`verfall` bleibt für jede Handlung des Abs 7 `true`); vertretbar, weil dort steht, welche Stimmzettel gemeint
sind. 4.2 nur zum Teil (oben 4.1).

## Nicht bemängelt

Fassungsgrenzen 5. 7. 2012 und 1. 1. 2024 und alle Beträge des § 24a; die fünf Satzpaare des § 25; der Tod eines Wahlwerbers vor dem 37. Tag
als `none`; Vertretungsbestätigung und zweiter Ersatzstimmzettel als `offen`; § 67 Abs 3 und § 70 Abs 1 NRWO; Kuvertfarben; die übrigen
Antworten in den Fragen.

Keine Rechtsauskunft.


## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2.1 | Zeitraum Stichtag bis Wahl und Juli 2012 im Befund ergänzt |
| 2.2 | Befund auf Verbote eingeschränkt, die an Beträgen hängen |
| 4.1 | Grenztage zu `satz`, `ausgabe`, `kuvertfarbe`, `verzeichnisZulaessig`, `strafrahmen` ergänzt |
| 4.2 | Antwort verständlicher gefasst |
| 4.3 | Zeitraum in beiden Antworten genannt |
| 4.4 | „Beginn der modellierten Fassung“ |
| 4.5 | Docstring von `beteiligungVerbot` berichtigt |
