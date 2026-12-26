# Semantisches Review vom 26. Dezember 2026: Salzburger L-VBG, zweite Prüfung vor dem Pull Request

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SbgLVBG/Urlaub.lean`, `Dienstverhinderung.lean`, `Abfertigung.lean`, `Freistellung.lean`, `AustrianLawLean/Fragen/SbgLandesbedienstete.lean`,
die geänderte Zeile in `SbgLVBG/Kuendigung.lean`.

## Prüfumfang

* Zuerst Gesetzestext, Fragen und Signaturen gelesen und eigene Antworten und Grenztage notiert, dann mit dem Modell verglichen; danach das frühere
  Review `reviews/2026-12-26-sbglvbg-urlaub-entgelt.md`. Dessen Funde werden hier nicht wiederholt.
* Prüfblatt: §§ 29, 31 und 72 (dort ‚no effect‘) neu gelesen; für die modellierten Ergebnisse bestätigt.
* Rechtsprechungsabfrage wiederholt: Entscheidungstexte ‚Salzburger Landes-Vertragsbedienstetengesetz UND Dienstverhinderung‘: nur 9 ObA 86/18i.
* Nicht gebaut.

**Funde: Klasse 1: 1, Klasse 2: 2, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

**1.1 § 28: Verfall ohne Unionsrecht**
`Urlaub.lean`, `verfallen`, `gebuehrtEntschaedigung` (Eingabe `verfallen`); `Fragen`, `frage_urlaub_verfall`.
`verfallen 2024 0 .nein ⟨2026, 1, 2⟩ = some .ja` gilt, ohne dass gefragt wird, ob der Dienstgeber zum Verbrauch aufgefordert und auf den Verfall
hingewiesen hat. Für den Mindesturlaub von vier Wochen (Art 7 RL 2003/88) steht das dem automatischen Erlöschen entgegen (EuGH 6. 11. 2018,
C-684/16). Die Frage antwortet dennoch „Ja, in Salzburg verfällt er“, und eine daraus folgende Urlaubsentschädigung würde verneint. `StmkGVBG/Urlaub.lean`
und `TirGVBG/Urlaub.lean` behandeln denselben Wortlaut anders (dort auch VwGH Ro 2020/12/0013); weder Kopf noch Prüfblatt erwähnen das Unionsrecht.
Vorschlag: Nach dem Muster `StmkGVBG.Urlaub.verfallen` die Eingaben `hingewirkt : Wertung` und `mindesturlaub : Bool`; nach dem Verfallstag für den
Mindesturlaub nur bei `.ja` das Ergebnis `.ja`, sonst `.offen`. Abschnitt `## Spannungen`, Beispiel, Antwort der Frage anpassen (Aufforderung als
Voraussetzung nennen).

## Klasse 2: Irreführend oder unvollständig

**2.1 § 70 Abs 3 Z 1 bis 4: Sechsmonatsfrist ohne Kalender**
`Abfertigung.lean`, `familienfallErfuellt`.
Geburt am 12. 1. 2025: Die sechs Monate enden am Samstag, 12. 7. 2025. Eine Kündigung am Montag, 14. 7. 2025, ergibt `false`. Die Kündigung ist eine
fristgebundene Erklärung; ob sich das Ende verschiebt (§ 903 ABGB), lässt das Modell bei der Verjährung offen, hier entscheidet es still dagegen.
AGENTS.md (‚Fristen nie von Hand rechnen‘) verlangt den Kalender und ein Beispiel mit freiem Tag. Eine Lesart dazu steht nicht im Kopf.
Vorschlag: Für `.ehe` und `.kind` die Frist über `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung` rechnen (Ergebnis `Wertung`, Kalender als
Annahme genannt) und das Beispiel 12./14. 7. 2025 als `offen` aufnehmen.

**2.2 § 39 Abs 4: „das 15. Lebensjahr noch nicht überschritten“ still entschieden**
`Freistellung.lean`, Lesart ‚Fünfzehntes Lebensjahr‘, `kindAlterPasst`, `pflegeRest`.
Das Modell legt ‚vor dem 15. Geburtstag‘ fest. Für dieselbe Wendung führt `LDG/Freistellung.lean` zwei Lesarten (`LesartZwoelf`, Issue #275: bis zum
Geburtstag oder ein Jahr länger). Kein Satz zeigt hier den Unterschied, wie es AGENTS.md für eine festgelegte Lesart verlangt; bei einem
15-jährigen Kind gibt `pflegeRest` ein klares „keine zweite Woche“.
Vorschlag: Alterseingabe als `Wertung` (15 Jahre alt: `.offen`) oder beide Lesarten wie im LDG, mit Beispiel und Verweis auf Issue #275.

## Klasse 4: Kleinigkeiten

* 4.1 `pflege_doppelt` (steht in `## Befunde`) und `sterbekosten_haelfte` (Schlüsselsatz in der Modultabelle) entfalten nur die Definition. Als solche
  kennzeichnen und aus Befund und Tabelle nehmen (etwa `pflege_zweite_woche`, `abfertigung_beispiele` nennen); `uebernahme_ohne_abfertigung` ebenso
  kennzeichnen.
* 4.2 `endeNachEinemJahr`: ‚spätestens drei Monate vor Ablauf‘ wird vorwärts mit Klemmen am Monatsende gerechnet. Bei Ablauf am 28. 2. 2026 gilt eine
  Verständigung am 30. 11. 2025 als rechtzeitig, rückwärts gerechnet wäre der 28. 11. der letzte Tag. Als Lesart nennen (wie bei der Karenz in § 70).
* 4.3 `rechtzeitigGeltend`: `some .nein` setzt voraus, dass die Verjährung nicht gehemmt oder früher unterbrochen war (§ 52 Abs 4). Das steht nur
  unter ‚Nicht modelliert‘; in den Docstring aufnehmen.
* 4.4 `stufe`: Beginnt ein Unfall (oder nach § 21 LB-GG eine Krankheit) vor dem Dienstantritt, greift der Zweig mit der 14-Tage-Grenze, die für diese
  Fälle nicht gilt (ab Dienstantritt plus 14 `none`, davor `keiner`). Docstring ergänzen oder die Grenze für diese Fälle beim Dienstantritt ziehen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `Urlaub.verfallen` hat die Eingaben `mindesturlaub` und `hingewirkt`; Abschnitt `## Spannungen` (C-684/16), Satz `verfall_ohne_aufforderung_offen`, Frage angepasst. |
| 2.1 | `familienfallErfuellt` gibt eine `Wertung` und rechnet die Sechsmonatsfrist mit Kalender; Beispiel 14. 7. 2025 `offen`; Lesart im Kopf. |
| 2.2 | `kindAlterPasst` nimmt vollendete Jahre; mit 15 `offen`, `pflegeRest` dann `none`, wenn es darauf ankommt (`kind_fuenfzehn_offen`, Issue #275). |
| 4.1 | Drei Sätze als ausgewiesen gekennzeichnet; Befund und Modultabelle nennen andere Sätze. |
| 4.2 | `endeNachEinemJahr` zählt vom Ablauf zurück und von der Verständigung vorwärts; wo das Ergebnis davon abhängt, `none`. Beispiel zum 30. 11. |
| 4.3 | Docstring von `rechtzeitigGeltend` ergänzt. |
| 4.4 | `stufe` zieht die Grenze bei Unfall und § 21 LB-GG beim Dienstantritt; Lesart im Kopf. |
