# Nachprüfung: Kärntner Volksbefragung und Wiener Petitionen (2. 1. 2027)

Gegenstand: `KtnVolksbefragung/{Anordnung,Antrag,Kosten}`, `WrPetitionen/Voraussetzungen`, beide Fragendateien. Zuerst blind aus dem Gesetzestext,
dann gegen das Modell. Die Antworten auf die Fragen stimmen im Ergebnis mit der blinden Lösung überein. Kein Build, Funde aus dem Code gelesen.

## Klasse 1 (falsches Ergebnis)

1. `Anordnung.lean`, `Verordnung.frageOhneWertung` / `verordnungPruefung`. § 2 Abs 2: „möglichst kurz, sachlich und eindeutig, ohne wertende Beifügungen“.
   Geprüft wird nur die Beifügung: Eine mehrdeutige oder unsachliche Frage ohne wertenden Zusatz ergibt `ja`. Die Schwesterfunktion `antragPruefung`
   führt alle vier Merkmale (`formulierung`). Behebung: Feld zu `formulierung` mit diesem Inhalt erweitern (oder je Merkmal eine Wertung);
   Docstring, Beispiel und `frage_ktnvbefr_wertung` mitziehen.
2. `Voraussetzungen.lean`, `weiterbehandlungPflicht`, Parameter `erschienen`. § 3 Abs 3 lädt „nach deren freier Wahl zur schriftlichen oder mündlichen
   Erläuterung“; die Pflicht entfällt nur, wenn man der Einladung „nicht nach“kommt. Docstring („nur, wenn … erscheint“) und Befund („ohne Erscheinen“)
   verlangen Erscheinen: Wer die schriftliche Erläuterung wählt und schickt, ist nicht erschienen, mit `.nein` also keine Pflicht mehr. Behebung:
   Parameter `nachgekommen` (schriftlich oder mündlich, selbst oder Vertretung), Docstring und Befund ebenso.
3. `Antrag.lean`, `bevollmaechtigterZulaessig`. § 3 Abs 5: Person, „die in der Wählerevidenz einer Gemeinde des Landes Kärnten eingetragen ist“. Diese
   Voraussetzung ist keine Eingabe; `true true` gilt auch ohne Eintragung. Behebung: dritte Eingabe `inWaehlerevidenz` (neben B1229/06), mit Beispiel.

## Klasse 2 (Aussage sagt mehr, als das Modell hat)

4. `Anordnung.lean`, Docstring `Verordnung`: „Der Inhalt nach § 2 Abs 1 lit a bis d (Frage, Gebiet, Tag, Stichtag) sind die Felder dieser Struktur.“
   Ein Feld für das Abstimmungsgebiet (lit b) und eines dafür, dass eine Frage enthalten ist (lit a), gibt es nicht; ohne Gebiet kommt `ja` heraus.
   Behebung: Pflichtfelder ergänzen oder Satz auf „lit c und d; Frage nur nach Form, Gebiet nicht geprüft“ ändern und `p2/abs1` so ausweisen.

## Klasse 3

5. `Anordnung.lean`, `beispielVerordnung` („erfüllt alle Voraussetzungen“): Kundmachung am 22. 1. 2027, Anordnung am 1. 2. 2027. Eine Verordnung kann
   nicht vor ihrem Erlass kundgemacht werden; `verordnungPruefung` gibt dafür `ja`. Behebung: Kundmachung vor `anordnungstag` (und Abstimmungstag vor
   Anordnung) abfangen, Anordnungstag des Beispiels auf z. B. 15. 1. 2027 setzen (Stichtag mit).
6. `Voraussetzungen.lean`, `zustaendigeStelle`: `499 .nein .offen` gibt `offen`, obwohl beide Auflösungen `nichtErfasst` ergeben; ebenso gibt
   `499 .ja .ja` `offen`, obwohl Art. II ohne Z 1 nicht greift (`gemeinde`). Behebung: bei `quorumErreicht = false` den Landeszweig zuerst ausscheiden.
7. `Antrag.lean`, `antragPruefung` („Geprüft werden die Voraussetzungen des § 5 Abs 5“): Antragsteller (B1229/06) und Bevollmächtigter gehen nicht ein,
   ein Antrag einer Partei ergibt `ja`. Schon aus der früheren Prüfung bekannt und offen. Behebung: Eingabe verdrahten oder im Docstring ausnehmen.

## Klasse 4

8. `Voraussetzungen.lean`, Annahme (2) („endet am Jahrestag“) gegen `unterstuetzungFrist`: Auch an einem Werktags-Jahrestag kommt `offen` (Dienstag
   4. 1. 2028), obwohl er nach der genannten Lesart noch zählt. Entweder dort `ja` oder die Gegenlesart (Vortag) in der Annahme nennen.
9. `Kosten.lean`, Kopf: „Lesart, siehe unten“ zeigt ins Leere; „die VfGH-Rechtssätze … erwähnen den Bauschbetrag nicht“ neben „Vfgh-Abfragen nicht
   gelaufen“. Die Vfgh-Abfrage ‚Volksbefragung UND Bauschbetrag‘ ergibt jetzt 0 Treffer (nur Rechtssätze); so eintragen. Zudem entscheidet
   `bauschbetragFuer` nach dem Tag der Abstimmung (12. 1. 2025 ergibt `none`, gezahlt wird bis acht Wochen später): als Lesart nennen.
10. `Fragen/VolksbefragungKaernten.lean`, `frage_ktnvbefr_wertung`: Die Beifügung nannte laut Rechtssatz ‚Schutz der Natur und des Landschaftsbildes‘,
    nicht „nur den Naturschutz“.

## Geprüft ohne Fund

Fassungen 2018 (§§ 1, 3 gegen die Stände von 2017: damals 15 000, kein Landtagsweg; Modell `offen`), Art. 43 K-LVG, § 87 K-LTWO (Sonntag 24. 1. 2027),
Alters-, Zahlen- und Datumsgrenzen, Bauschbetrag 45 000 Euro, Rechtssätze V218/2025 und B1229/06, Abfrage ‚Volksbefragung UND Kärnten‘ (Vfgh, 3
Treffer wie im Prüfblatt). Prüfblatt §§ 8, 9, 19 (ohne Wirkung): nichts gefunden, was ein modelliertes Ergebnis ändert.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Feld `formulierung` mit dem ganzen Merkmal des § 2 Abs 2 (kurz, sachlich, eindeutig, ohne wertende Beifügungen) statt `frageOhneWertung`. |
| 2 | Parameter `nachgekommen` (schriftlich oder mündlich, selbst oder Vertretung); Docstring und Befund angepasst. |
| 3 | `bevollmaechtigterZulaessig` hat die dritte Eingabe `inWaehlerevidenz`, mit Beispiel. |
| 4 | Pflichtfelder `frageEnthalten` und `gebietEnthalten`; Docstring angepasst. |
| 5 | Kundmachung oder Abstimmung vor der Anordnung ergibt `offen`; Beispiel auf Anordnung 15. 1. 2027 umgestellt. |
| 6 | `zustaendigeStelle` scheidet Art. II ohne 500 Unterschriften zuerst aus. |
| 7 | Pflichtfeld `antragstellerBerechtigt` (B1229/06) in `Antrag`; der Bevollmächtigte ist im Docstring ausgenommen. |
| 8 | Gegenlesart (Vortag) in Annahme (2) genannt. |
| 9 | Kopf berichtigt, Abfrage beim Vfgh eingetragen, Abstimmungstag als Lesart genannt. |
| 10 | Antwort nennt Natur und Landschaftsbild. |
