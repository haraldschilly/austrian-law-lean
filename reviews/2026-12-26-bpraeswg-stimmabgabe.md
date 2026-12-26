# Semantisches Review vom 26. Dezember 2026: BPräsWG Unterstützung, Stimmabgabe, Wahlwerbung und Wahlkosten (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/BPraesWG/Unterstuetzung.lean`, `AustrianLawLean/BPraesWG/Stimmabgabe.lean`, `AustrianLawLean/BPraesWG/Wahlwerbung.lean`,
`AustrianLawLean/BPraesWG/Kosten.lean`, `AustrianLawLean/Fragen/BPraesStimmabgabe.lean`; die Änderungen in `AustrianLawLean/BPraesWG/Wahlvorschlag.lean` und
`AustrianLawLean/BPraesWG/Ergebnis.lean`.

## Prüfumfang

* Zuerst Fragen, Signaturen, Normtext und Grenztage, dann Vergleich mit dem Modell.
* Normtext: §§ 7, 8, 10a, 10b, 11, 24a, 25 BPräsWG samt Vorfassungen (§ 7 `NOR40245545`), §§ 19, 24, 28 BPräsWG, §§ 67, 70, 123 NRWO; wegen der Spendersummen § 2 FBG.
* Als „ohne Einfluss“ geführte Stellen nachgelesen: §§ 4, 26a, 26b (§ 26 dazu). Kein Ergebnis ist betroffen.
* Rechtsprechung: ‚BPräsWG § 24a‘ bei VfGH und VwGH wiederholt (je 0 Rechtssätze, wie angegeben); WI9/2022 (§ 7) und WI6/2016 (§ 10a) am Rechtssatz nachgelesen, beide richtig wiedergegeben.
* Kein `lake build`, kein `#eval`: Die Gegenbeispiele sind von Hand nachgerechnet.
* Die wörtlichen Zitate in den Köpfen stimmen (Stichprobe von Hand, `tools/zitate.py` nicht gelaufen).

## Gesamturteil

Noch nicht fertig: Die Spendenfunktionen und zwei Fragen übergehen den Zeitraum des § 24a Abs 8, obwohl der Kopf ihn zitiert. Beträge, Fassungsgrenzen und Verweise auf die NRWO stimmen sonst mit dem Text überein.

**Funde: Klasse 1: 1, Klasse 2: 7, Klasse 3: 6, Klasse 4: 2.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `BPraesWG/Wahlwerbung.lean`, `annahmeVerboten`, `ausweispflichtig`, `sponsoringOffenzulegen`, `inseratOffenzulegen`, `grenzeUeberschritten`; `Fragen`, `frage_anonyme_spende`, `frage_ausweisen_600` | § 24a Abs 8: Ausgabengrenze, Spendenregeln (Abs 2, 3, 5) und Offenlegung von Sponsoring und Inseraten gelten nur für den Zeitraum zwischen Stichtag und letztem Wahltag. Die Funktionen antworten für jeden Tag seit 2012 mit `ja`/`true`, `imZeitraum` ist nirgends angeschlossen, die Docstrings nennen die Annahme nicht. Die Frage sagt für eine ‚Spende im Jahr 2028‘ unbedingt „Nein“. Der Satz rechnet mit dem 1. 1. 2028; die Fragendatei nimmt selbst den 22. 2. 2028 als Stichtag an, der Tag liegt also davor, und § 24a Abs 5 verbietet die Spende dort nicht. | Zeitraum als Eingabe (`imZeitraum` verknüpfen, außerhalb `none`) oder in jedem Docstring und in beiden Antworten die Annahme ‚im Zeitraum des Abs 8‘ nennen und die Beispieltage in einen angenommenen Zeitraum legen. Abs 4 ist in Abs 8 nicht genannt: dort offen lassen. |

## Klasse 2: Irreführend oder überzogen

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `Unterstuetzung.lean`, `unterschreibenAm`, `erscheinen_vor_stichtag`, Befunde; `Fragen`, `frage_vor_dem_stichtag` | WI9/2022 erging zur Fassung bis 2023 (der Kopf sagt das). § 7 Abs 2 verlangt seit 2024 das Erscheinen „vor der am Stichtag zur Führung der Wählerevidenz zuständigen Gemeindebehörde“. Der Satz gilt aber ausdrücklich nur für Tage ab 2024 (`h3`), Befund und Antwort sagen ohne Vorbehalt „Ja“. | Befund und Antwort: ‚nach VfGH WI9/2022 zur früheren Fassung‘; begründen, warum die Einfügung daran nichts ändert, oder als Lesart mit Gegenlesart führen. |
| 2.2 | `Kosten.lean`, `saetze`, `satz`; `Fragen`, `frage_gemeinde_entschaedigung` | Abs 2 ändert den Satz seit 2025 jährlich (bei mehr als zehn Prozent). `saetze` gibt für jeden künftigen Wahltag, auch 2040, sicher `some (167, 250)`. Die Antwort beginnt mit „Offen für spätere Anpassungen, nach dem abgerufenen Text aber“ (kaum verständlich), der Satz beweist einen festen Betrag. | Antwort: ‚Offen. Ohne Kundmachung nach Abs 2 wären es 6 680 Euro.‘ Den Stand der Tabelle im Docstring von `saetze` nennen oder nach dem Abrufstand `none` bzw. einen Eingabesatz vorsehen. |
| 2.3 | `Wahlwerbung.lean`, `summenZiffer`, `Herkunft` | Z 2 erfasst alle „im Firmenbuch eingetragenen natürlichen und juristischen Personen“. Privatstiftungen und Sparkassen stehen im Firmenbuch (§ 2 Z 8 und 9 FBG). Z 1 nimmt Z 2 aus, Z 3 nimmt Z 4 aus, zwischen Z 2 und Z 4 sagt der Text keinen Vorrang. `verbandAnstaltStiftungFonds` gibt still `some 4`; der Docstring nennt nur den (im Firmenbuch nicht vorkommenden) Verein. | Konstruktor mit `imFirmenbuch`; bei Überschneidung `none`, als offene Lesart im Kopf. |
| 2.4 | `Wahlwerbung.lean`, Kopf ‚Geltungsbeginn‘ | „Jede Funktion mit Beträgen bekommt den Tag […] vor dem 5. Juli 2012 antwortet sie nicht“. `grenzeUeberschritten` (7 Millionen) und `strafe` (20 000 Euro) haben keinen Tag. | Tag ergänzen oder den Satz auf die Schwellen der Abs 3, 4, 5 und 7 beschränken. |
| 2.5 | `Wahlwerbung.lean`, `obergrenze_ohne_strafsatz_in_abs6`, `ohne_vorsatz_keine_uebertretung`; `Stimmabgabe.lean`, `wahlkarte_ohne_stimmzettel_neu` | Die Sätze entfalten nur die Definition (`inAbs6`, `strafe`, `ausgabe`), sind nicht so gekennzeichnet und stehen als Schlüsselsätze in Befunden bzw. Modultabelle (AGENTS.md 3.2). | Im Docstring als Entfaltung ausweisen und aus Modultabelle und Befund nehmen oder durch Sätze mit Gehalt ersetzen. |
| 2.6 | `Unterstuetzung.lean`, `doppelt_zaehlt_nie_mehr` | Name und Befund sagen „nie mehr“; bewiesen ist nur `gezaehlt [p, p] = 1`. | Allsatz (`p ∈ l → gezaehlt (p :: l) = gezaehlt l`) oder umbenennen und ‚zum Beispiel‘ schreiben. |
| 2.7 | `Unterstuetzung.lean`, `naechster_stellvertreter` | Docstring: „Der erste nicht gehinderte Stellvertreter tritt ein“. Bewiesen ist nur der Fall, dass schon der erste Stellvertreter nicht gehindert ist (`true :: false :: rest`). | Allgemein über `List.replicate k true ++ false :: rest` beweisen oder den Docstring einschränken. |

## Klasse 3: Lücke oder Robustheit

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `Wahlwerbung.lean`, `Spende.direktProzent`, `beteiligungVerbot` | Seit 2024 schadet jeder unmittelbare Anteil. Ein Anteil von 0,5 % ist als `Nat` nur als 0 eingebbar und ergibt `nein`. | Feld in kleinerer Einheit (Hundertstelprozent) oder eigene Tatsache ‚unmittelbar beteiligt‘. |
| 3.2 | `AustrianLawLean.lean`, `site/module.md`, `stand/BPraesWG-10000494.json` | Die vier neuen Module und die Fragendatei sind nicht importiert und nicht in der Modultabelle; für §§ 10a, 10b, 24a, 25 fehlen Einträge im Stand. | Integration (`tools/integrieren.py --eintraege`, `tools/module_erzeugen.py`, Hashes) vor dem PR, danach das ganze Gate. |
| 3.3 | `Unterstuetzung.lean`, `unterschreibenAm` | Kein Ende: Auch nach dem 37. Tag vor dem Wahltag oder nach der Wahl `ja`. | Obergrenze als Eingabe, danach `offen`, oder im Docstring sagen, dass die Einreichfrist nicht geprüft ist. |
| 3.4 | `Unterstuetzung.lean`, `neuerVorschlagZulaessig`, `ergaenzungZulaessig` | „zulässig“, obwohl nur Person, Zahl und (bei der Ergänzung) Tag geprüft sind; Auslöser (Tod, Verzicht, Verlust der Wählbarkeit), Zustimmung und § 7 Abs 7 Z 1 fehlen. Nur der erste Docstring sagt das. | Namen auf die geprüften Merkmale beschränken, Docstring der Ergänzung ergänzen. |
| 3.5 | `Stimmabgabe.lean`, `strafrahmen` | `verfall = true` für jede Handlung des Abs 7. Abs 7 Satz 2 nennt nur unbefugt hergestellte, gleiche und ähnliche Stimmzettel; wer echte, befugt hergestellte unbefugt verteilt, ist davon nicht klar erfasst. | Eingabe zur Art der Stimmzettel oder Einschränkung im Docstring. |
| 3.6 | `Unterstuetzung.lean`, `altunterstuetzerNeueBestaetigung` | Eine Konstante `offen` ist kein Modell (AGENTS.md 3.2). | Die Frage nur im Kopf führen. |

## Klasse 4: Prüfung und Prosa

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | `Wahlwerbung.lean`, `fest`, `annahmeVerboten` | Kein Beispiel für `parteiBildung`, `koerperschaft`, `gemeinnuetzigOderSport` und `vorteilserwartung := .ja`; ein Streichen dieser Glieder bliebe unbemerkt. | Je ein Beispiel. |
| 4.2 | `Kosten.lean`, `saetze`; `Stimmabgabe.lean`, `ausgabe`, `kuvertfarbe`, `verzeichnisZulaessig`, `strafrahmen` | Grenztage nur teilweise belegt: es fehlen 12./13. 7. 2017, 31. 3./1. 4. 2022 und 2023; der 1. 1. 2024 bei den drei Funktionen der Stimmabgabe; der 1. 1. 2002 und 1. 1. 2004 bei `strafrahmen`. | Beidseitige Beispiele. |

## Nicht bemängelt

Fassungsgrenzen 5. 7. 2012 und 1. 1. 2024 samt allen Beträgen des § 24a; die fünf Satzpaare des § 25 einschließlich der Anmerkungen; § 67 Abs 3 NRWO; § 10a Abs 2 und 5 (zweiter Fehler als `offen`); Kuvertfarben; 17 Uhr am 37. und Frist am 34. Tag; Fristenden nach § 24a Abs 9 und § 25 Abs 3 (kein Aufschub über § 24 Abs 1 BPräsWG mit § 123 Abs 1 NRWO, im Docstring als Anwendung ausgewiesen).

Keine Rechtsauskunft.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | `annahmeVerboten`, `ausweispflichtig`, `sponsoringOffenzulegen` und `inseratOffenzulegen` nehmen Stichtag, letzten Wahltag und Tag (`nachAbs8`: außerhalb `none`, Randtage offen, soweit nicht sicher „nein“). Abs 4 ist in Abs 8 nicht genannt und bleibt ohne Zeitraum. Bei `grenzeUeberschritten` steht die Annahme (nur Ausgaben im Zeitraum) im Docstring. Die Fragen nennen Tag, Stichtag und Wahltag. |
| 2.1 | Satz, Befund und Frage sagen, dass WI9/2022 zur Fassung vor 2024 erging und hier angewandt wird. |
| 2.2 | `satz` sagt im Docstring, dass spätere Anpassungen nicht enthalten sind; die Frage beginnt mit „Offen“. |
| 2.3 | `Herkunft.verbandAnstaltStiftungFonds` hat das Merkmal Firmenbuch; dort gibt `summenZiffer` `none`. |
| 2.4 | Der Satz im Kopf von `Wahlwerbung` nennt die Funktionen mit Fassungstag. |
| 2.5 | Die entfaltenden Sätze sind als ausgewiesen gekennzeichnet und stehen nicht mehr in Modultabelle oder als Satz im Befund; neu `verbot_seit_2024_nur_strenger` und `wahlkartenwaehler_ohne_urkunde_nie_ja`. |
| 2.6 | `doppelt_zaehlt_nie_mehr` für jede Liste. |
| 2.7 | `naechster_stellvertreter` für jede Zahl gehinderter Personen. |
| 3.1 | Anteile in Hundertstelprozent (`Spende.direkt`, `Spende.indirekt`). |
| 3.2 | Folgt mit dem Integrationsstand. |
| 3.3 | Docstring von `unterschreibenAm`: nichts über die Rechtzeitigkeit nach § 7 Abs 1. |
| 3.4 | Umbenannt in `neuerVorschlagBefugnisUndZahl` und `ergaenzungPersonFristZahl`. |
| 3.5 | Docstring von `Rahmen`: welche Stimmzettel verfallen können. |
| 3.6 | Die Konstante ist entfernt; die Frage bleibt als Wortlautfrage im Kopf. |
| 4.1, 4.2 | Beispiele für alle Verbotsgründe und beide Seiten der Beträge ergänzt. |
