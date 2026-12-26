# Semantisches Review vom 26. Dezember 2026: Salzburger L-VBG, Urlaub, Dienstverhinderung, Abfertigung, Pflegefreistellung und Verjährung (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SbgLVBG/Urlaub.lean`, `Dienstverhinderung.lean`, `Abfertigung.lean`, `Freistellung.lean`, `AustrianLawLean/Fragen/SbgLandesbedienstete.lean`,
die geänderte Zeile in `SbgLVBG/Kuendigung.lean`.

## Prüfumfang

* Zuerst Gesetzestext (L-VBG; §§ 2, 21, 25, 44 LB-GG), Fragentexte und Signaturen gelesen und eigene Antworten und Grenztage notiert, dann mit dem
  Modell verglichen. Die Antworten auf die Fragen und die Grenztage zu §§ 23, 28, 41c, 70 und 52 stimmen überein.
* Prüfblatt: §§ 36, 40 und 41a (dort ‚no effect‘) neu gelesen, siehe 2.3 und 2.4. Rechtsprechungsabfrage wiederholt: ‚L-VBG §60‘ (Justiz, Rechtssätze)
  ohne Treffer; Entscheidungstexte ‚… UND Dienstverhinderung‘ nur 9 ObA 86/18i. Die Wiedergabe der Entscheidung im Kopf deckt sich mit ihrem Text.
* Nicht gebaut.

**Funde: Klasse 1: 1, Klasse 2: 9, Klasse 3 und 4: 10.**

## Klasse 1: Falsches Ergebnis

**1.1 § 24 Abs 3: Blinde ohne Voraussetzung des Abs 1 bekommen null**
`Urlaub.lean`, `erhoehung`.
„Ein blinder Vertragsbediensteter hat jedenfalls Anspruch auf Erhöhung des Urlaubsausmaßes um 48 Stunden.“ Der Zweig `.nein` („§ 24 Abs 1 Z 1 bis 4
nicht gegeben“) gibt `some 0`, ohne `blind` zu lesen: `erhoehung 2025 .nein none true = some 0`. Abs 3 verlangt weder Rente noch Bescheid.
Vorschlag: Bei `blind` vor dem `match` `some 96`, auch für `.nachDemErstenJuli` (oder dort mit genannter Lesart `none`); Beispiel für `.nein` und blind
im Satz `erhoehung_stufen`.

## Klasse 2: Irreführend oder unvollständig

**2.1 § 60 Abs 2 (und § 21 Abs 2 LB-GG): Voraussetzung Rente fehlt**
`Dienstverhinderung.lean`, `Schaedigung`, Zitat im Kopf.
Die Verlängerung gilt nur für eine Gesundheitsschädigung, „für die der Vertragsbedienstete eine Rente nach dem Kriegsopferversorgungsgesetz 1957 oder
dem Opferfürsorgegesetz bezieht“. Docstring und Kopf nennen nur die Minderung der Erwerbsfähigkeit; wer 70 % aus anderem Grund hat, landet so im
doppelten Zeitraum.
Vorschlag: Rente in die Docstrings von `abFuenfzig`, `abSiebzig` und `keine` und in das Zitat aufnehmen, oder als eigene Eingabe.

**2.2 § 60 Abs 1: Krankheit, die vor dem 14. Tag beginnt und darüber hinaus dauert**
`anspruchBeginnt`, `stufe`.
Beginnt die Krankheit am 10. Tag und dauert bis zum 100. Tag, gibt `stufe` für jeden `n` `some .keiner`. Der Wortlaut („frühestens 14 Tage nach
Dienstantritt durch Krankheit an der Dienstleistung verhindert“) lässt auch die Lesart zu, dass der Anspruch ab dem 14. Tag entsteht. Die Lesart
‚Vierzehn Tage‘ im Kopf behandelt diesen Fall nicht.
Vorschlag: Für Tage der Verhinderung ab Dienstantritt plus 14 den inneren Ausgang offen (`none`) und die Lesart nennen.

**2.3 § 36 Abs 1 fehlt bei der Dienstdauer; Prüfblatt falsch**
`zeitraumTage`, `vielfaches`, `pensionsfallErfuellt`.
Die Zeit eines Karenzurlaubs zählt für dauerabhängige Rechte nicht (§ 36 Abs 1, Ausnahmen Abs 2 bis 4). Kein Modul sagt, dass `dienstmonate` um diese
Zeiten zu kürzen ist. Auch § 40 Abs 4 (Kur gilt als Abwesenheit durch Krankheit) berührt § 60. Beide stehen im Prüfblatt als ‚no effect‘.
Vorschlag: § 36 Abs 1 bis 4 in die Lesart ‚Dauer‘ beider Module und unter ‚Nicht modelliert‘, § 40 Abs 4 im Docstring von `stufe` nennen.

**2.4 § 25 Abs 1 Z 3 und Abs 2, § 41a Abs 7: Urlaubsausmaß ist zu kürzen**
`Urlaub.lean`, `ausmass`, ‚Nicht modelliert‘.
Endet das Dienstverhältnis, „ist das Ausmaß des Erholungsurlaubes aliquot zu kürzen“. Der Kopf beschreibt § 25 nur als Neuberechnung bei Änderung des
Beschäftigungsausmaßes. Wer `ausmass` mit `entschaedigung` verbindet, rechnet im Austrittsjahr den vollen Anspruch ab. § 41a Abs 7 kürzt in den Jahren
der Freistellung (im Prüfblatt ‚no effect‘).
Vorschlag: Beide Kürzungen unter ‚Nicht modelliert‘ und im Docstring von `ausmass` nennen.

**2.5 § 70 Abs 5: `alterErreicht` gibt es nicht**
`Abfertigung.lean`, Lesart ‚Geschlecht und Alter‘, `Pensionsfall.alter`, `pensionsfallErfuellt`.
Der Kopf nennt eine Eingabe `alterErreicht`, die nirgends existiert. `pensionsfallErfuellt .alter 120 = true` gilt unabhängig vom Alter; nur der
Konstruktorkommentar setzt es voraus. Ebenso prüft bei `.langeVersicherung`, `.ohneMindestdauer` und `.gleitpension` nichts den Pensionsanlass selbst.
Vorschlag: Eingabe `alterErreicht` ergänzen (Gegenbeispiel `false`), oder den Kopf ändern: Die Wahl des Konstruktors setzt den Anlass voraus.

**2.6 § 42 Abs 1: Bemessung von Abfertigung und Entschädigung**
`Abfertigung.lean`, `betrag`; `Urlaub.lean`, `bemessung`.
Zum Monatsentgelt zählen mehrere Zulagen und jene nach § 57; bei der Abfertigung sind „die Spitalsärztezulage und die Pflegezulage nicht zu
berücksichtigen“. Keiner der Docstrings sagt das; „letztes volles Monatsentgelt“ lädt dazu ein, sie mitzurechnen.
Vorschlag: In beide Docstrings und ins Zitat aufnehmen (§ 42 gilt im 8. Abschnitt; für LB-GG-Fälle gesondert kennzeichnen).

**2.7 § 84 Abs 8 fehlt bei der Verjährung**
`Freistellung.lean`, `rechtzeitigGeltend`; Prüfblatt (‚79-82, 84 keine Übergangsregel‘).
§ 84 Abs 8 nimmt für Ansprüche aus Zeiten vor dem 18. Lebensjahr den Zeitraum ab 11. November 2014 von der Frist des § 52 aus. ‚Nicht modelliert‘ nennt
nur § 83 Abs 6 und § 85 Abs 6. Für solche Ansprüche kann das `.nein` falsch sein.
Vorschlag: § 84 Abs 8 ergänzen und im Docstring von `rechtzeitigGeltend` auf die drei Ausnahmen hinweisen.

**2.8 § 39 Abs 4: Altersgrenze nicht verbunden**
`pflegeRest`, `kindAlterPasst`.
`pflegeRest` gibt mit `zweiteWoche = true` die zweite Woche, ohne Alter oder erhöhte Familienbeihilfe zu lesen; der Docstring erklärt `zweiteWoche` nur
mit dem gemeinsamen Haushalt. `kindAlterPasst` wird nirgends verwendet.
Vorschlag: `zweiteWoche` durch die Eingaben Haushalt, `unterFuenfzehn`, `erhoehteFamilienbeihilfe` ersetzen und `kindAlterPasst` darin aufrufen.

**2.9 § 60 Abs 10 gilt nicht für § 21 LB-GG**
`Dienstverhinderung.lean`, Kopf und `stufe`.
`stufe` rechnet beide Rechtsgrundlagen und „nimmt die angerechneten Monate als Eingabe“ (Abs 10). § 21 LB-GG (`LSB40027971`) endet mit Abs 9 und hat
keine solche Anrechnung. Der Kopfsatz zu Abs 2 bis 9 ist richtig, der Hinweis auf Abs 10 nicht für beide.
Vorschlag: Sagen, dass Abs 10 nur für `lvbg60` gilt; ob das LB-GG anderswo anrechnet, ist nicht gelesen.

## Klasse 3 und 4: Kleinigkeiten

* 3.1 `Dienstverhinderung.lean`, ‚Nicht modelliert‘: „Abs 4 außer dem Ende des Anspruchs mit dem Dienstverhältnis“. Auch das Ende ist nicht modelliert;
  keine Funktion nimmt das Ende des Dienstverhältnisses. Streichen oder `none`-Fall ergänzen.
* 3.2 `bezugAmTag`, `stufe`: Der Docstring soll sagen, dass `n` die Tage früherer Verhinderungen mitzählt, die nach Abs 5 fortgesetzt werden.
* 3.3 `familienfallErfuellt`, `.karenzEnde`: Vorwärts gerechnet mit Klemmen am Monatsende gilt eine Kündigung am 30. 11. 2025 als drei Monate vor dem
  28. 2. 2026; rückwärts gerechnet wäre der 28. 11. der letzte Tag. Als offene Lesart führen oder im Kopf mit Beispiel nennen.
* 3.4 `Freistellung.lean`: ‚Geltungsbeginn‘ lässt die Bestimmungen mit 1. 7. 2027 entfallen, `rechtzeitigGeltend` antwortet aber auch danach (für § 25
  LB-GG vertretbar, für § 52 nicht). Auch `verbrauchImAnfang`, `nichtAnzurechnen`, `entschaedigung`, `uebergenuss`, `andererGrund` und `betrag` haben
  keinen Stichtag; das im Kopf sagen.
* 3.5 `klagefristStichtag`: rechnerischer Tag ohne Hinweis, was an einem freien Tag gilt. Im Docstring nennen.
* 3.6 `Fragen`, `frage_urlaub_43`: „240 Stunden gibt es ab 2027“ ist nicht bewiesen (`grundausmass 2027 … = none`). Als Wortlaut des § 23 Abs 2
  kennzeichnen. `frage_neue_abfertigung`: „ab einem Beginn ab 2003“.
* 3.7 `uebernahme_nie_abfertigung`: ‚nie‘ gilt nur für Beginn 1998 und Ende 30. 6. 2025; der Docstring nennt ‚Abs 2 und 4‘, Abs 4 spielt keine Rolle.
* 3.8 `endeNachEinemJahr`, `gerettet`: Die Rettung durch Wiederantritt nennt der Text nur für die verspätete Verständigung. Docstring trennen.
* 4.1 Den vier Modulen fehlt der Abschnitt `## Befunde` (AGENTS.md, Mindestumfang).
* 4.2 Die neuen Module stehen noch nicht in `AustrianLawLean.lean` und `site/module.md`, der Stand in `stand/` ist nicht ergänzt. Vor dem Gate
  integrieren.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `Urlaub.erhoehung`: blinde Bedienstete erhalten auch ohne Grundlage nach Abs 1 die 48 Stunden; Beispiel ergänzt. |
| 2.1 | Rente nach KOVG oder Opferfürsorgegesetz in `Schaedigung` und im Kopfzitat. |
| 2.2 | `Dienstverhinderung.stufe`: eine zu früh begonnene Krankheit ist ab dem 14. Tag offen. |
| 2.3 | § 36 Abs 1 bei `dienstmonate` (beide Module) und § 40 Abs 4 im Kopf; Prüfblatt berichtigt. |
| 2.4 | § 25 und § 41a Abs 7 unter „Nicht modelliert“; `entschaedigung` verlangt die schon gekürzten Stunden. |
| 2.5 | `pensionsfallErfuellt` hat die Eingabe `alterErreicht`. |
| 2.6 | § 42 Abs 1 bei `bemessung` und im Kopf der Abfertigung. |
| 2.7 | `rechtzeitigGeltend` gibt bei Ansprüchen aus Vordienstzeiten `none`. |
| 2.8 | `pflegeRest` liest Haushalt, Alter und erhöhte Familienbeihilfe. |
| 2.9 | Anrechnung nach § 60 Abs 10 nur für § 60. |
| 3.1, 3.2, 3.3, 3.5 | Doc-Kommentare und Kopf berichtigt. |
| 3.4 | `rechtzeitigGeltend` gibt für Leistungen nach dem 30. 6. 2027 `none`; die übrigen genannten Funktionen sind reine Rechenschritte ohne Tag. |
| 3.6, 3.7 | Fragetexte berichtigt, Satz in `uebernahme_ohne_abfertigung` umbenannt und Docstring eingeschränkt. |
| 3.8 | `endeNachEinemJahr` führt Fortsetzungsvereinbarung und Wiederantritt getrennt. |
| 4.1 | `## Befunde` in den vier Modulen. |
| 4.2 | Integration (Module, Tabelle, Stand) folgt als eigener Schritt. |
