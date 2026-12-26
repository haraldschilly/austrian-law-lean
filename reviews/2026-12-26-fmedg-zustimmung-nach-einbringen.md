# Review: FMedG §§ 7, 8, Zustimmung nach dem Einbringen (26. 12. 2026)

## Ergebnis

Die neue Prüfung ist für den Kernfall richtig: Eine nach dem Einbringen datierte Zustimmung ist ein Mangel. Sie greift aber zu kurz,
weil § 8 Abs 1 die ganze Behandlung an die Zustimmung bindet, nicht erst das Einbringen (F1). Die Aussagen über das frühere Verhalten,
über die Fassung 2018 und über die bisherigen Sätze treffen zu. Funde: Klasse 1: 1, Klasse 2: 1, Klasse 3: 2. Keine Rechtsauskunft.

## Funde

- **F1, Klasse 1**, `AustrianLawLean/FMedG/Verfahren.lean:121-127` (dazu 202-203, 228-230): § 8 Abs 1 Satz 1 sagt, die
  medizinisch unterstützte Fortpflanzung „darf nur mit Zustimmung … durchgeführt werden“. Sie beginnt laut Feld `beginn` (Zeile 165-168) mit
  der ersten Methode nach § 1 Abs 2. Verglichen wird aber nur mit `einbringen`: `{ muster with zustimmungZweiter := ⟨2027, 3, 19⟩ }`
  (Beginn 18. 3., etwa Befruchtung außerhalb des Körpers, Einbringen 20. 3.) ergibt `maengel = []`, obwohl am 18. 3. ohne Zustimmung
  behandelt wurde. Abs 4 (Widerruf bis zum Einbringen) und Abs 5 (Alter beim Einbringen) verschieben diesen Zeitpunkt nicht.
  Vorschlag: auch gegen `beginn` prüfen (eigener Mangel), oder die Lesart „erst zum Einbringen“ mit dieser Gegenlesart und einem
  Beispiel ausweisen (dann Klasse 2).
- **F2, Klasse 2**, `AustrianLawLean/Fragen/FMedGVerfahren.lean:24-26`: Die Frage „Reicht das?“ wird mit „Ja, im Modell“ beantwortet.
  Nach dem Gesetz reicht die Zustimmung am selben Tag nur, wenn sie vor dem Einbringen (nach F1: vor Beginn der Behandlung) erteilt ist.
  Die Antwort sagt nur, dass das Modell die Uhrzeit nicht kennt, nicht, dass eine danach unterschriebene Zustimmung nicht genügt.
- **F3, Klasse 3**, `Verfahren.lean:122-124` und 230-231: Die Markierung **Lesart** ist ehrlich, nennt aber keine Gegenlesart
  (früherer Zeitpunkt: Beginn der Behandlung; gleicher Tag: offen, solange die Reihenfolge unbekannt ist).
  „Am Tag des Einbringens genügt sie“ setzt voraus, dass sie vorher erteilt wurde; diese Annahme fehlt im Satz.
- **F4, Klasse 3**, `Verfahren.lean:87` und 225: `nach_einbringen_mangel_gdw` entfaltet nur die Definition von `maengel`
  (Docstring: „Ausgewiesen“), steht aber als Schlüsselsatz in Modultabelle und Befund. Nach AGENTS.md soll das nicht so sein;
  `zustimmung_vor_einbringen_grenze` wäre der passendere Name.

## Geprüft ohne Fund

- Befund „Späte Zustimmung“: `zustimmungAktuell` ist für eine spätere Zustimmung wahr (Einbringen liegt vor Datum plus zwei Jahre);
  die frühere Liste hatte dafür keinen Mangel. Beides stimmt.
- Fassung: § 8 Abs 1 und Abs 5 lauten in beiden Quelldateien gleich; der Unterschied liegt in Abs 2.
- Frage 1: „Nein“ entspricht Gesetz und Modell. Frage 3: „Nein“ ebenso (1. 3. 2024 bis 20. 3. 2027, `zustimmungZuAlt`).
  Alle drei Antworten beginnen mit Ja oder Nein.
- „Übrige Sätze unverändert und gültig“: Alle Zustimmungsdaten in `maengel_beispiele` und `aeltere_zustimmung_zaehlt` liegen vor dem
  jeweiligen Einbringen, der neue Listenteil ist dort leer. `verzicht_aendert_nichts` und `widerruf_stets_mangel` sind allgemein.
- Nicht gebaut: Lean wurde in diesem Review nicht ausgeführt.

## Schritt 1 (eigene Antworten, vor dem Modell)

- (a) Zustimmung nach dem Einbringen datiert: Behandlung nicht erlaubt (§ 8 Abs 1 Satz 1), keine nachträgliche Heilung im Text.
- (b) Am Tag des Einbringens: genügt, wenn sie vor dem Akt erteilt ist; der Tag allein entscheidet das nicht.
- (c) Zwei Jahre: am Jahrestag noch „nicht älter“ (Auslegung), am Tag danach zu alt. Abs 5 sagt nichts über eine spätere Zustimmung.
- Gegenfall: Behandlung beginnt vor dem Einbringen, Zustimmung kommt dazwischen (ergab F1).
- Einschränkung: Vor Schritt 1 waren die Zitate im Modulkopf über eine Suche sichtbar, die auch Zeilen der Befunde zeigte.

## Quellen geprüft

- `FMedG-8-aktuell.txt` (NOR40204955), `FMedG-8-Fassung-2018-07-31.txt` (NOR40168495).
- § 7 Abs 1, § 8 Abs 1, 3, 4, 5 laut Zitaten im Kopf von `Verfahren.lean`; `diff.txt`; beide Lean-Dateien.
- § 1 Abs 2 nur nach der Wiedergabe im Docstring von `beginn`.
- Nicht geprüft (kein Abruf erlaubt): die RIS-Abfragen zur Rechtsprechung mit Trefferzahlen im Befund.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 | Behoben: geprüft wird gegen den Beginn der Behandlung. |
| F2 | Behoben: Antwort am Beginntag nennt die Reihenfolge. |
| F3 | Behoben: Gegenlesart genannt. |
| F4 | Behoben: Schlüsselsatz ist `zustimmung_vor_beginn_grenze`, nicht der ausgewiesene Satz. |

