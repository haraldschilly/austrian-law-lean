# Review vor dem PR: FMedG §§ 7, 8, Zustimmung vor dem Beginn der Behandlung (26. 12. 2026)

Gegenprüfung durch eine frische Sitzung (Claude). Geprüft: `AustrianLawLean/FMedG/Verfahren.lean` samt Änderung an `maengel`
und `AustrianLawLean/Fragen/FMedGVerfahren.lean`. Nicht gebaut. Keine Rechtsauskunft.

## Ergebnis

Die neue Prüfung ist vom Wortlaut getragen und als Lesart gekennzeichnet. Die Änderung an `maengel` ist sichtbar (neuer
Konstruktor, Docstrings, Befund). Keine verdrehte Ungleichung. Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 4.

## Funde

- **F1, Klasse 2**, `Verfahren.lean`, Befund ‚Späte Zustimmung ist ein Mangel‘: Der Satz ‚Ob § 8 Abs 5 … eine eigene Grenze
  setzt, bleibt offen‘ ist falsch. § 8 Abs 5 setzt ausdrücklich eine Grenze (höchstens zwei Jahre alt beim Einbringen), und
  `zustimmungAktuell` setzt sie um. Offen ist nur, ob aus Abs 5 folgt, dass es genügt, wenn die Zustimmung erst beim Einbringen
  vorliegt. Vorschlag: ‚Ob aus § 8 Abs 5 folgt, dass die Zustimmung erst beim Einbringen vorliegen muss (Gegenlesart), ist
  nicht entschieden; das Modell folgt ihr nicht.‘ Dieselbe Aussage in der PR-Beschreibung mitändern. Im Docstring von
  `zustimmungVorBeginn` ebenso nur die eine Gegenlesart nennen (‚nur bis zum Einbringen‘), nicht ‚ob … oder …, ist eine
  Gegenlesart‘.
- **F2, Klasse 3**, `Verfahren.lean`, ‚Nicht modelliert‘: ‚Für die Zustimmung prüft `zustimmungVorBeginn` sie‘ gilt nur, wenn
  `beginn` nicht nach `einbringen` liegt; das prüft niemand. Gegenbeispiel:
  `{ muster with beginn := ⟨2027, 3, 25⟩, zustimmungZweiter := ⟨2027, 3, 22⟩ }` (Einbringen am 20. 3.) ergibt `maengel = []`,
  obwohl die Zustimmung nach dem Einbringen datiert ist. Vorschlag: `maengel` prüft zusätzlich `Datum.le zustimmung
  a.einbringen` (unter beiden Lesarten ein Mangel), oder die Annahme `beginn ≤ einbringen` steht unter ‚Nicht modelliert‘ und
  im Docstring des Feldes.
- **F3, Klasse 3**, `Fragen/FMedGVerfahren.lean`, `frage_zustimmung_am_beginntag`: ‚Ja, im Modell. Der Tag genügt‘ sagt nicht,
  dass nach der Lesart eine erst nach dem Beginn unterschriebene Zustimmung auch am selben Tag nicht reicht. Vorschlag:
  ‚Ja, wenn sie vor dem Beginn unterschrieben wird; das Modell vergleicht nur Tage und prüft die Uhrzeit nicht.‘
- **F4, Klasse 4**, Befund: Als Schlüsselsatz steht `nach_beginn_mangel_gdw`, der laut eigenem Docstring nur die Definition
  entfaltet (AGENTS.md: nicht als Schlüsselsatz). Vorschlag: `zustimmung_vor_beginn_grenze` nennen.
- **F5, Klasse 4**: Für die fest verdrahtete Lesart fehlt ein benannter Satz, der den Unterschied zur Gegenlesart zeigt
  (`zustimmung_vor_beginn_grenze` zeigt nur die Grenze von `Datum.le`). Vorschlag:
  `theorem lesart_unterschied : maengel { muster with zustimmungZweiter := ⟨2027, 3, 19⟩ } = [.zustimmungNachBeginn] ∧
  Datum.le ⟨2027, 3, 19⟩ muster.einbringen = true`.
- **F6, Klasse 4**: `CORRECTIONS.md` hat keine Zeile zur geschärften Lesart (vorher: kein Mangel; nachher:
  `zustimmungNachBeginn`). Die Verlaufssätze in Befund und Docstrings (‚blieb bisher unbemerkt‘, ‚Die vorige Fassung dieses
  Moduls‘) gehören dorthin.
- **F7, Klasse 4**, `frage_zustimmung_zu_alt`: Die Frage spricht allgemein von mehr als drei Jahren und ‚heute‘, bewiesen ist
  ein Datenpaar. Vorschlag: die Daten nennen (Zustimmung 1. 3. 2024, Einbringen 20. 3. 2027).

## Geprüft ohne Fund

- Lesart: § 8 Abs 1 Satz 1 bindet die Durchführung der Fortpflanzung an die Zustimmung; § 8 Abs 4 (Widerruf bis zum
  Einbringen) setzt eine schon erteilte Zustimmung voraus. Zusätzliche Stütze, im Modul nicht genannt: § 23 Abs 1 Z 1 lit e
  stellt die Durchführung ohne Vorliegen der nach § 8 Abs 1 erforderlichen Zustimmungen unter Verwaltungsstrafe.
- Widerruf (§ 8 Abs 4) und Notariatsakt (§ 8 Abs 1 Satz 2) sind unverändert; die neue Prüfung berührt sie nicht.
- Fassungen: § 8 in der Fassung am 31. 7. 2018 weicht in den verglichenen Absätzen nur in Abs 2 ab. Übergang: § 26 Abs 3
  (§§ 6 bis 8 in der Fassung BGBl I 35/2015) und Art 39 Abs 6 BGBl I 111/2010 ändern an der neuen Prüfung für die
  Beispieldaten nichts.
- Die bisherigen Sätze: In `maengel_beispiele` und `aeltere_zustimmung_zaehlt` liegen alle Zustimmungen vor dem Beginn.
- Rechtsprechung: Die VfGH-Abfrage ‚FortpflanzungsmedizinG‘ (Rechtssätze) wiederholt: 12 Treffer, zehn angezeigt; nach Datum,
  Geschäftszahl und Normen keiner erkennbar zum Zeitpunkt der Zustimmung (Texte hier nicht gelesen).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 | Behoben: Befund und Docstring nennen nur die eine Gegenlesart (erst beim Einbringen) und die Grenze des § 8 Abs 5. |
| F2 | Behoben: `maengel` prüft gegen `spaetestens` (Beginn, bei späterer Angabe das Einbringen); Beispiel dazu. |
| F3 | Behoben: Antwort mit ‚wenn sie vor dem Beginn unterschrieben wird‘. |
| F4 | Behoben: Befund nennt `zustimmung_vor_beginn_grenze` und `lesart_unterschied`. |
| F5 | Behoben: Satz `lesart_unterschied`. |
| F6 | Behoben: Zeile in `CORRECTIONS.md`; Verlaufssätze aus Befund und Docstrings entfernt. |
| F7 | Behoben: Frage nennt die Daten. |
