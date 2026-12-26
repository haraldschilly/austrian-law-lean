# Zweite Gegenprüfung: Öffnungszeiten NÖ, Salzburg, Steiermark, Vorarlberg (Wochenzeit, Sonntagsarbeit, Messen)

26. 12. 2026. Zuerst Normtexte, Fragen und Signaturen (die Antworten der Fragen standen dabei im selben Kommentar und waren
sichtbar), eigene Antworten und Grenztage, dann der Vergleich mit dem Modell. Die erste Gegenprüfung wurde erst danach
gelesen. Kein Build; die Zahlen sind von Hand nachgerechnet. Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

1. `SbgOeffnV.Ergaenzung.messeAusnahme` (`AustrianLawLean/SbgOeffnV/Ergaenzung.lean`): Das Zeitfenster ist
   `zwischen 0.00 und 19.00 Uhr`. Eine Messe am Samstag um 3.00 Uhr ergibt `ja`. § 4 Abs 1 Z 4 nennt nur das Ende („an
   Samstagen während der Sommerzeit … bis 19:00 Uhr“) „Unbeschadet des § 2“, und § 2 Abs 1 Z 2 beginnt um 6.00 Uhr. Das
   bestehende `SbgOeffnV.allgemeinErlaubt` rechnet für Z 4 nur 18.01 bis 19.00 Uhr. Behebung: vor 6.00 Uhr nicht `ja`
   (Untergrenze 6.00 Uhr, davor `offen`), mit Beispiel.

## Klasse 2 (überzogen oder irreführend)

2. `StmkOeffnV/Ergaenzung.lean`, `## Befunde`, erster Punkt: „Für Süßwaren liegt der volle Rahmen der Werktagszeiten …
   (87 Stunden) noch unter … 87,5 Stunden …, ebenso für Bäckereien und am Krankenhaus“. Der volle Rahmen der Bäckerei ab
   5.30 Uhr sind 90 Stunden (so der nächste Punkt und `stmk_baeckerei_90_stunden_nein`). Am Krankenhaus sind es mit
   Samstag bis 19.30 Uhr (§ 1 Abs 3) 88,5 Stunden. Behebung: „Die Woche 6 bis 21 und Samstag 6 bis 18 Uhr (87 Stunden)
   liegt für Süßwaren, Bäckereien und am Krankenhaus unter 87,5 Stunden; mit den eigenen früheren oder längeren Zeiten
   (Bäckerei 90, Krankenhaus 88,5) nicht mehr.“
3. `SbgOeffnV.Ergaenzung.beschaeftigungSonntag` und `StmkOeffnV.Ergaenzung.nachPara10Gedeckt`: An einem Montag bzw. bei
   `inRuhe := false` kommt `nein`. § 10 Sbg spricht nur von „Sonn- und Feiertagen“, § 10 Abs 1 Stmk nur von der
   „Wochenend- und Feiertagsruhe“; außerhalb regeln sie nichts. Das Beispiel zu § 10 Sbg sagt „in einem sonstigen
   Geschäft und am Montag nicht“ (darf nicht beschäftigt werden), was für den Montag falsch ist. Behebung: außerhalb des
   Anwendungsfalls `offen` (Sbg: Werktag; Stmk: `!inRuhe`), Docstrings anpassen.
4. `Fragen.LandesOeffnungszeitenWoche.frage_noe_ab_fuenf_uhr`: Die Frage sagt nur „mein Geschäft“. Für ein
   Süßwarengeschäft ist dieselbe Woche (74 Stunden, Grenze 75, § 2 Abs 5) `ja`; der Kopf der Datei schließt nur Bahnhof,
   Flughafen, Theater und Messestand aus. Behebung: „ein Geschäft, das keine Süßwaren verkauft“ (etwa „Modegeschäft“).
5. `frage_sbg_sonntag_personal`: `ja` für „Angestellte“. Jugendliche sind keine Eingabe; die Sonntagsruhe nach dem KJBG
   ist nicht geprüft (steht nur im Modul unter `## Nicht modelliert`). „Wintersportort“ meint nur die in § 7 Abs 3
   aufgezählten Orte. Behebung: „erwachsene Angestellte“ und „in einem in der Verordnung genannten Wintersportort (etwa
   Kaprun)“.

## Klasse 3 (fehlende Prüfung)

6. `NOeOeffnV.Ergaenzung.fallErfuellt`, `.gloggnitz`: § 4 Z 2 verlangt den „Sonntag des Christkönigsfestes“. Der Tag
   wird nur als Sonn- oder Feiertag geprüft; am 8. 12. 2026 (Dienstag) mit `christkoenigSonntag := true` kommt `ja`.
   Behebung: `d.wochentag == 6` verlangen, Beispiel.
7. `StmkOeffnV.Ergaenzung.wochengrenze` (`.suesswaren`, `.krankenhaus`): Die sicher zählenden Minuten erreichen höchstens
   87 Stunden, `nein` ist also nie möglich. Am Krankenhaus stehen die Samstagszeit bis 19.30 Uhr und die 87,5 Stunden im
   selben Satz (§ 1 Abs 3); zählte die Zeit nach 18 Uhr nicht, hätte die Grenze dort keine Wirkung. Mindestens in
   Lesart 2 nennen oder sie beim Krankenhaus mitzählen (wie NÖ). Gleiches Argument für § 2 Abs 3 und 4 Sbg: Abs 4 steht
   im selben Paragraphen nach den Samstagszeiten bis 20 Uhr; „lässt der Text offen“ (Lesart 1) als eigene vorsichtige
   Lesart kennzeichnen.
8. `OeZG.Wochengrenze.gesetzlich`: Die Lesart, dass die Stunden des § 6 am 24. und 31. 12. „jedenfalls“ zählen,
   entscheidet der Code (`nein` möglich), obwohl die Gegenlesart im Kopf steht; kein Satz zeigt den Unterschied
   (AGENTS.md, ‚Offene Lesarten nicht im Code entscheiden‘). Behebung: Beispiel mit beiden Lesarten oder diese Tage nur
   in der oberen Summe.
9. `## Rechtsprechung` (fünf Module) und Prüfblatt Nr. 3: Es wurde nur mit Wörtern gesucht. Die Abfrage nach der Norm
   (VwGH, VfGH, Justiz; Rechtssätze) findet Treffer: VfGH G66/11 (14. 6. 2012) und G107/2013 (3. 3. 2015) zu §§ 3 bis 5
   ÖZG (Verbot am Samstag nach 18 Uhr und am Sonntag), VwGH 2006/11/0153 (§ 5), Ra 2024/11/0033 (§§ 1, 2 Z 1). In den
   gezeigten Rechtssätzen (Stichwortprüfung; bei VwGH „ÖffnungszeitenG 2003“ 10 von 29 gezeigt) nichts zur Zählung der
   72 Stunden oder zu den vier Verordnungen; Justiz zu §§ 4, 4a und zu den Verordnungsnamen 0. Behebung: Abschnitte so
   fassen („zur Wochenzeit keine gefunden“, mit den Normabfragen).

## Klasse 4 (Text)

10. `frage_vbg_ausserhalb`: „nicht im Ortskern“ ist nicht dasselbe wie „nicht als Kerngebiet gewidmet“ (§ 4 Abs 3 Vbg,
    Flächenwidmungsplan).

## Die Korrekturen der ersten Gegenprüfung

| Fund dort | Nachgelesen |
|---|---|
| 1 (NÖ Z 1 vor 30. 12. 2023) | umgesetzt, mit Beispiel. |
| 2, 3 (`messeAusnahme`) | Datum und Beschränkung auf Samstag umgesetzt; Untergrenze 0.00 Uhr neu falsch (Fund 1 oben). |
| 4 (Befund Steiermark) | nicht ausreichend: Bäckerei und Krankenhaus weiterhin falsch (Fund 2). |
| 5 (gewöhnliche Verkaufsstelle) | umgesetzt; bei der NÖ-Frage fehlt der Ausschluss der Süßwaren (Fund 4). |
| 6, 8, 10 | umgesetzt (zu 8 siehe Fund 8). |
| 7 (Jugendliche) | im Modul genannt, in der Frage nicht (Fund 5). |
| 9 (`## Rechtsprechung`) | Abschnitte da, Suche unvollständig (Fund 9). |

## Geprüft ohne Fund

- Selbst beantwortet, gleich: NÖ 74 Stunden (gewöhnliches Geschäft) `nein`, Süßwaren `ja`; Salzburg 87 Stunden `nein`;
  Stmk Bäckerei 90 `nein`, Naturblumen abseits `offen`, Abschlussarbeiten bis 19 Uhr; Vorarlberg 72 Stunden aus dem ÖZG.
- Grenztage: 1. 1. 2008, 1. 1. 2015, 1. 6. 2012, 30. 12. 2023, Kirchschlag 13.00/13.01, Rosenau 15. 11./22. 11.
- `urteil_ja_iff`, `urteil_nein_iff`, `wochenUrteil_cons_nie_ja`, `noe_sicher_ge_gesetzlich`, `noe_fruehe_stunde_zaehlt`,
  `noe_suesswaren_drei_stunden_mehr`, `messeaehnlich_lesarten`, `vbg_zweiundsiebzig_stunden`: Docstrings passen.
- Prüfblatt, als „wirkt nicht“ geführt und nachgelesen: NÖ § 1, NÖ § 5 und § 7, Stmk § 11a: stimmt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `messeAusnahme` gibt vor 6.00 Uhr `offen`; Beispiel ergänzt. |
| 2 | Befund in `StmkOeffnV/Ergaenzung.lean` auf die gerechnete Woche beschränkt, 90 und 88,5 Stunden genannt. |
| 3 | `beschaeftigungSonntag` an Werktagen und `nachPara10Gedeckt` außerhalb der Ruhe: `offen`. |
| 4, 5 | Fragen mit den Annahmen (keine Süßwaren; erwachsene Angestellte; in der Verordnung genannter Ort). |
| 6 | Gloggnitz verlangt einen Sonntag. |
| 7 | In den Lesarten genannt. |
| 8 | Beispiel zur Lesart am 24. Dezember mit genannter Gegenlesart. |
| 9 | Abschnitte zur Rechtsprechung nennen die Abfrage nach der Norm und ihre Treffer. |
| 10 | Frage auf die Widmung als Kerngebiet bezogen. |
