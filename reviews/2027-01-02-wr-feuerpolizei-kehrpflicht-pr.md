# Review vor dem PR: Wiener Feuerpolizeigesetz 2015 (§§ 14, 16, 23)

K = `AustrianLawLean/WrFeuerpolG/Kehrpflicht.lean`, F = `AustrianLawLean/Fragen/WrFeuerpolG.lean`. Gelesen: Gesetz, Wiener Kehrverordnung 2016 (KehrVO),
Wiener Feuerpolizeiverordnung 2016 (FPVO), die 14 Volltexte (Stichwortsuche). Eigene Antworten und Grenztage vorab aus dem Gesetz; nichts gebaut.

## Klasse 1
1. **K `naechsterTerminVorgesehen`, Befund „Die Folgefrist …“, Übersichtszeile Fristen: 13 Wochen gelten nicht für jede Anlage.**
   KehrVO § 2 Abs 1: viermal jährlich „unbeschadet der Bestimmungen des § 3 Abs. 2, 3 und 5“. § 3 Abs 5: „Abgasanlagen aus Formsteinen oder -rohren mit
   glatter Innenfläche samt deren Anschlussstellen … sind einmal jährlich einer Überprüfung (Hauptüberprüfung) zu unterziehen.“ § 3 Abs 2 und 3 ebenso
   (einmal bzw. zweimal, mindestens einmal). § 3 Abs 1 letzter Satz: bei nicht mehr als zwei Wohnungen Terminvereinbarungen „abweichend von der Frist
   gemäß § 14 Abs. 5“. Dazu Bescheide nach § 14 Abs 4 (KehrVO § 7). Gegenbeispiel: glattes Abgasrohr, Termin 4. 1. 2027: Modell 5. 4. 2027, richtig
   ist eine jährliche Überprüfung. Die KehrVO gilt aufgrund § 20 Z 1 bis 3 und liegt vor; „nicht gelesen“ trägt nicht.
   Behebung: KehrVO § 3 lesen; Eingabe für die Anlagenart (oder `none` außerhalb der Vierteljahresüberprüfung) und für die Terminvereinbarung;
   mindestens Annahme in Docstring, Befunden, PR-Text und Übersichtszeile („Abgasanlagen mit vier Terminen im Jahr, ohne Ausnahme nach KehrVO § 3“).
   „Nicht modelliert“ und Prüfblatt (§ 20 „no effect“) berichtigen.

## Klasse 2
2. **F `frage_befund_91_tage`, K `kehr_befund_grenze` (Docstring): welcher Befund?** § 14 Abs 2 Z 2 betrifft nur den Befund „über die ausreichende
   Verbrennungsluftzufuhr“. Frage und Antwort nennen das nicht („Der Befund darf … nicht älter als dreizehn Wochen sein“); wer den Befund nach § 16 Abs 2
   meint, hält ihn nach 13 Wochen für abgelaufen. Behebung: „Befund über die Verbrennungsluft“ in Frage, Antwort (samt „Stand der Technik“) und
   Docstring; „gültig“ durch „dem Alter nach ausreichend“ ersetzen.
3. **K Befund „Die Folgefrist läuft vom vorgesehenen Termin, nicht vom tatsächlichen (`naechster_termin_vorgesehen`)“.** Der Satz hat keinen
   tatsächlichen Tag und rechnet nur 4. 1. + 91 = 5. 4. Behebung: Satznamen dort streichen oder sagen, dass dies die Lesart der Signatur ist, kein Beweis.
4. **K `nur_alle_vier_benuetzt_nicht`, `positiver_befund_hebt_verbot`: Allaussage, Beispiele bewiesen** (3 von 16 bzw. 4 von 8 Fällen; fehlende
   Rauchfangkehrer-Bestätigung und Schriftform ungeprüft). Behebung: `∀ a b c d, giltAlsBenuetzt a b c d = false ↔ a = true ∧ b = true ∧ c = true ∧ d = true`
   und `∀ w a, untersagt true w a = false` samt `∀ w a, untersagt false w a = (w || a)`, je `by decide`.

## Klasse 3
5. **K `ankuendigungRechtzeitig`:** Ankündigung nach dem ersten Termin gibt `none`. Dass sie nicht „mindestens vier Wochen vor dem ersten Termin“ liegt,
   steht fest: `some false`. Die Begründung „unmögliche Eingabe“ trifft nicht zu, ein verspäteter Anschlag kommt vor.
6. **F `frage_ankuendigung_vier_wochen`:** „Reicht es“ mit „Ja“ übergeht KehrVO § 17 Abs 1: Die Hauptkehrung ist „nochmals spätestens eine Woche vor dem
   Termin durch Anschlag gesondert bekanntzugeben“ (Häuser mit mehr als zwei Einheiten). In Antwort und „Nicht modelliert“ nennen.
7. **K `giltAlsBenuetzt`:** § 16 Abs 1 setzt „Wird eine Abgasanlage nicht benützt“ voraus; vier `true` geben „nicht benützt“ auch für eine tatsächlich
   benützte. Annahme in den Docstring; „stellen sie still“ streichen. KehrVO § 8 Abs 1 verlangt die Bestätigung „im Kontrollbuch“: nennen.

## Klasse 4
8. K „möglicher Textfehler“ (§ 23 Abs 5, § 14 Abs 6): § 23 Abs 1 straft auch Verstöße gegen Verordnungen; KehrVO §§ 12 und 17 mit § 22 decken Zutritt und
   Anschlag. Dazuschreiben oder Vermutung streichen.
9. K „Nicht modelliert“ zur FPVO („ob die Verordnung die Ergebnisse ändert, ist offen“): §§ 2 bis 11 regeln Lagerung, Feuerstätten, Verbrennungsluft
   und Verbrennen im Freien; keine Frist oder Strafhöhe der modellierten Funktionen ändert sich. Ebenso „KehrVO nicht gelesen“ nach Fund 1 anpassen.
10. Übersichtszeile Beträge „seit 1. März 2024“ liest sich als neuer Betrag; frühere Fassungen sind nicht gelesen („Fassung seit 1. März 2024“).
11. PR-Text nennt `reviews/2026-01-02-…`, die Datei heißt `2027-01-02-…`. Prüfblatt „‚§ 14‘ ohne Treffer“ stimmt nicht: Volltext
    ECLI:AT:LVWGWI:2025:VGW.011.075.7567.2025 zitiert § 14 und KehrVO § 3 Abs 5 (stützt Fund 1).

## Geprüft und ohne Fund
- `tools/zitate.py`: OK. Rechtsprechungssatz zu § 16 Abs 2 wörtlich im Volltext; VwGH-Abfrage „FPolG Wr 2015“ wiederholt: 18 Treffer.
- 91/92 Tage, 28/27 Tage, 21 000 Euro, sechs Wochen, `none` vor Geltungsbeginn; Antworten 1 und 4 decken sich mit der eigenen Lösung.
- `untersagt` entspricht § 16 Abs 2 Satz 3 und 4, mit Abs 3 als Eingabe. Nachgelesen: §§ 17 Abs 2 und 22 ohne Wirkung auf die Funktionen.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | Behoben: Eingabe `Terminregel`; bei Ausnahme `none` (`keine_dreizehn_wochen_bei_abweichung`). Kehrverordnung §§ 2, 3, 17 zitiert und im Bestand; Befund, Nicht-modelliert und Übersichtszeile berichtigt. |
| 2 | Behoben: Frage, Antwort und Befund nennen den Befund über die Verbrennungsluftzufuhr; „gültig“ ersetzt. |
| 3 | Behoben: Befund als Lesart ohne Satzbeleg. |
| 4 | Behoben: beide Sätze sind Allsätze, mit Beispielen; ebenso `befund_vor_geltungsbeginn`. |
| 5 | Behoben: Ankündigung nach dem ersten Termin gibt `some false`. |
| 6 | Behoben: Antwort und Nicht-modelliert nennen die zweite Bekanntgabe der Hauptkehrung. |
| 7 | Behoben: Annahme und Kontrollbuch im Docstring. |
| 8 | Vermutung gestrichen. |
| 9 | Behoben: Feuerpolizeiverordnung und Kehrverordnung im Abschnitt Nicht modelliert neu gefasst. |
| 10 | Behoben: „Fassung seit 1. März 2024“. |
| 11 | Behoben: Dateiname im PR-Text; Nachtrag im Prüfblatt; Hinweis zur Entscheidung im Modulkopf. |
