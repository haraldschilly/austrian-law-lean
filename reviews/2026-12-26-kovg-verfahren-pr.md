Inoffiziell, keine Rechtsauskunft.

# Semantisches Review: KOVG Krankenversicherung, Auszahlung, Verfahren (zweite Durchsicht vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor und vom ersten Review. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`.

## Gegenstand und Umfang

* `AustrianLawLean/KOVG/Krankenversicherung.lean`, `AustrianLawLean/KOVG/Auszahlung.lean`, `AustrianLawLean/KOVG/Verfahren.lean`,
  `AustrianLawLean/KOVG/Frist.lean`, `AustrianLawLean/Fragen/KriegsopferVerfahren.lean`.
* Zuerst Normtext, Fragen und Signaturen, dann das Modell, zuletzt das erste Review und die Änderungen danach.
* Dazu gelesen: KOVG §§ 6, 51, 52, 54, 66, 78, 91b, 94; VwGVG § 7; AVG § 61.
* Rechtsprechung: Abfragen ‚KOVG § 62‘ und ‚KOVG § 74‘ beim VwGH wiederholt; die zitierten Sätze stehen so in den Rechtssätzen.
* Kein `lake build`.

## Gesamturteil

Keine verdrehte Ungleichung, keine falsche Rundung. Die nachgerechneten Grenztage (17./18. April 2026, 8. Juni 2026, Monatsenden,
29. Februar) und die Beiträge 2020 bis 2026 stimmen. Offen sind Voraussetzungen, die fehlen, und Prosa, die weiter reicht als Text oder Satz.

## Klasse 1

Kein Fund.

## Klasse 2

Kein Fund.

## Klasse 3: fehlende Voraussetzungen und überzogene Behauptungen

### 3.1 `Verfahren.rechtsmittel`, `Verfahren.fristWahrt`: Gegenstand des Bescheids fehlt

§ 93 Abs 1 erfasst Bescheide ‚über die Anerkennung einer Gesundheitsschädigung als Dienstbeschädigung oder über einen auf dieses
Bundesgesetz gestützten Versorgungsanspruch‘. Die sechs Wochen des Abs 3 gelten für diese Rechtsmittel. Weder `Bescheidart` noch eine
Annahme nennt das. Beispiel: ein Bescheid über die Ersatzpflicht (§ 54 Abs 3) entscheidet nach dem Wortlaut über keinen
Versorgungsanspruch (§ 6); für die Beschwerde gälten dann vier Wochen (§ 7 Abs 4 VwGVG). Das Modell sagt am 30. Tag und später
sicher `ja`. Behebung: Eingabe oder ausdrückliche Voraussetzung ‚Bescheid nach § 93 Abs 1‘, sonst `none`; mindestens als Annahme und im
Docstring.

### 3.2 `Krankenversicherung.versicherung`, `beginnVorlaeufig`, `frage_doppelt_versichert`: ‚gesetzliche‘ Krankenversicherung

§ 70 nimmt nur aus, wer ‚bei einem Träger der gesetzlichen Krankenversicherung versichert‘ ist (ebenso § 71 Abs 2). Docstring von
`versicherung` (‚auf Grund anderer gesetzlicher Vorschriften krankenversichert‘) und die Antwort der Frage (‚bei einem
Krankenversicherungsträger‘) lassen ‚Träger der gesetzlichen‘ weg. Die Frage sagt ‚über meinen Beruf krankenversichert‘: Das kann auch
eine Krankenfürsorgeeinrichtung eines Landes oder einer Gemeinde sein, die nach allgemeinem Verständnis kein solcher Träger ist
(nicht im RIS nachgelesen). Behebung: Wortlaut ‚bei einem Träger der gesetzlichen Krankenversicherung‘ in Docstrings, Feldbeschreibung,
Frage und Antwort.

### 3.3 `Auszahlung.sonderzahlungCent`: `pauschale_ausgenommen` ist leer (Behebung zu 3.5 des ersten Reviews greift nicht)

`_pauschaleCent` wird nicht gelesen; `renteCent` ist schon als Betrag ohne Pauschale festgelegt. Der Satz folgt mit `rfl` und bliebe
auch richtig, wenn das Pauschale zur Rente gehörte: Der Abzug nach § 109 kommt im Modell nicht vor. Befund und
`frage_sonderzahlung` (‚samt Kleider- und Wäschepauschale‘) stützen sich darauf. `AGENTS.md` lässt Parameter, die die Funktion nicht
liest, nicht als Modell gelten. Behebung: Eingabe sind die Rentengebührnisse samt Pauschale und das Pauschale, Ergebnis ist die
Differenz; Beispiel `80000 2000 = some 78000`, Frage und Befund anpassen.

### 3.4 Kopf `Verfahren`, `## Befunde`: Umkehrschluss zur Vorstellung

‚Die Fristeinhaltung durch Einbringung beim Bundesverwaltungsgericht gilt nur für die Beschwerde, nicht für die Vorstellung‘. Der Satz
`vorstellung_beim_bvwg` zeigt `none`, also nicht geregelt. Die Formulierung in `site/befunde.md` (‚schweigt‘) ist richtig. Behebung: im
Kopf ebenso: ‚§ 93 Abs 3 sagt das nur für die Beschwerde; für die Vorstellung gibt das Modell keine Antwort.‘

### 3.5 `Auszahlung.innehaltenStaatsbuergerschaft`, `auslandsueberweisung`: Wohnsitz im Ausland fehlt

§ 100 Abs 3 betrifft ‚die außerhalb Österreichs ansässigen Versorgungsberechtigten‘, Abs 2 die Berechtigten nach Abs 1 (Wohnsitz oder
dauernder Aufenthalt im Ausland). Beides ist weder Eingabe noch genannte Voraussetzung; für jemanden im Inland sagt
`innehaltenStaatsbuergerschaft` nach sechs Monaten `ja`. Behebung: Voraussetzung in Docstring und Annahmen nennen oder als Eingabe
führen.

## Klasse 4: kleinere Punkte

1. Die Köpfe sagen, die Funktionen gäben für frühere Tage `none`. `nachzahlungAusgeschlossen`, `bemessungsMde`,
   `elternEinkommenZusatz` (§ 64a erst seit 1. 7. 2005), `nachAnrechnungCent`, `innehaltenLebensbestaetigung`, `teilbetragTermine`,
   `teilbetragHundertstelCent` und `aufschiebend` haben keinen Stichtag. Satz auf die Funktionen mit Stichtag einschränken.
2. `fristWahrt`: `nein` setzt eine richtige Rechtsmittelbelehrung voraus. Nach § 61 Abs 3 AVG gilt eine längere angegebene Frist, nach
   Abs 4 bei falscher Behördenangabe auch die Einbringung bei der angegebenen Behörde. Als Annahme im Kopf nennen.
3. `beginnVorlaeufig`: § 71 Abs 2 setzt einen Antrag auf Hinterbliebenenrente voraus (die Bescheinigung ‚gleichzeitig oder nachher‘);
   nicht genannt.
4. Annahme (1) in `Auszahlung`: VwGH 81/09/0015 erging zu einer stationären Untersuchung für eine Entscheidung nach § 18. Die
   Anwendung auf jede stationäre Untersuchung als Analogie kennzeichnen.
5. `bescheidAufAntrag`: Ein Antrag vor der Auszahlung ergibt `ja`; § 86 Abs 1 sagt ‚nach der Auszahlung‘. Als Lesart nennen oder offen
   lassen.
6. `innehaltenStaatsbuergerschaft`: `erklaerung` ist der Tag des Einlangens, in den anderen Fristfunktionen zählt bei Postaufgabe der Tag
   der Übergabe (§ 33 Abs 3 AVG). Dass hier das Einlangen maßgebt (‚liegt … nicht vor‘), ist eine Lesart und sollte so dastehen.

## Prüfblatt

§§ 78, 91b und 94 nachgelesen: Zuständigkeit, Datenverarbeitung, Senatsbesetzung; ‚keine Folge‘ ist vertretbar.

## Erledigung

| Fund | Behandlung |
|---|---|
| 3.1 (§ 93 Abs 1) | `rechtsmittel` und `fristWahrt` haben die Eingabe `ueberVersorgung`; sonst `none`. |
| 3.2 (Träger) | Frage, Antwort und Kopftexte verwenden den Wortlaut des § 70. |
| 3.3 (Pauschale) | Eingabe sind die Gebührnisse samt Pauschale, Ergebnis ohne es (800 Euro mit 20 Euro ergibt 780 Euro). |
| 3.4 (Befundtext) | An `vorstellung_beim_bvwg` angeglichen. |
| 3.5 (Auslandswohnsitz) | Als Annahme im Kopf genannt. |
| Klasse 4 | Funktionen ohne Stichtag genannt; Rechtsmittelbelehrung, Antrag auf Versorgung, Analogie zu VwGH 81/09/0015 und Einlangenstag als Annahmen; Antrag vor der Auszahlung ist `offen`. |
