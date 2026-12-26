Inoffiziell, keine Rechtsauskunft.

# Zweite Gegenprüfung: Aufzugsrecht Wien, Oberösterreich, Tirol, Niederösterreich, Verfahren

Geprüft: `WrAufzG/Verfahren.lean`, `OoeAufzG/Verfahren.lean`, `TirAufzHG/Verfahren.lean`, `NOeAufzO/Verfahren.lean`,
`Fragen/AufzuegeVerfahren.lean` und die geänderten Modulköpfe in `NOeAufzO`, gegen die RIS-Texte (Fassung vom 26. Dezember
2026) samt Vorfassungen. Zuerst wurden die Normtexte gelesen, dann das Modell; die Antworttexte der Fragendatei waren dabei
schon sichtbar. Die erste Gegenprüfung wurde erst danach gelesen. Lean wurde nicht ausgeführt, die genannten Werte folgen aus
dem Lesen der Definitionen.

Ergebnis: Die Antworten auf die Fragen und die geprüften Randtage stimmen. Kein Fund der Klasse 1.

Klassen: 1 falsches Ergebnis, 2 irreführend oder fehlende Voraussetzung, 3 Prosa und Benennung, 4 kleinere Unschärfe.

## Klasse 2

### 2.1 `NOeAufzO.Verfahren.betriebsregelnGelten`: ‚ja‘ ab 2026 allein aus dem Wegfall des Ausschlusses

Für `betriebsanlage = true` liefert die Funktion ab 1. Jänner 2026 `some true`. § 15 nF sagt nur, dass keine Bewilligung nach
§ 4 Abs 1 erforderlich ist (Abs 1) und dass gewerberechtlich betriebene Anlagen erst nach dem Ende des Gewerberechts als
bewilligt gelten (Abs 2). Dass Überprüfung, Betreuung und Sperre durch die Baubehörde nun für diese Anlagen gelten, steht
nirgends. Die Hebeanlagen-Betriebsverordnung 2009 (§ 1, `NOR40107231`) regelt Betrieb und Prüfung überwachungsbedürftiger
Hebeanlagen auf Bundesebene. Der Kopf nennt selbst, dass der Vorrang von Bundesrecht nicht geprüft ist. Der Befund ‚kehrt sich
beides um‘, der Satz `betriebsanlage_vorher_nachher` und ‚seit 2026 ist es umgekehrt‘ sind damit weiter als der Text.

Vorschlag: Ergebnis als `Wertung`, für Betriebsanlagen ab 2026 `offen`; Befund auf ‚der ausdrückliche Ausschluss ist
entfallen‘ beschränken. Die Kopfsätze in `Betrieb`, `Pruefung` und `Sicherheitspruefung` entsprechend prüfen.

### 2.2 `OoeAufzG.Verfahren.benuetzung`: Tage vor dem Einlangen der Anzeige

Im Zweig `some e` wird nicht geprüft, ob `tag` vor `e` liegt; `inDerFrist` sagt dann `ja`.
`benuetzung (some ⟨2027,1,4⟩) ⟨2027,1,1⟩ false false true` ergibt `provisorisch`, derselbe Sachstand am selben Tag als
`benuetzung none …` ergibt `offen`. Annahme 8 führt die provisorische Benützung vor der Anzeige als offen. Mit
`feststellung := true` ergibt ein Tag vor der Anzeige `erlaubt`; `baubeginn` liefert in derselben Lage `ja`.

Vorschlag: Für `tag.lt e` wie bei `none` entscheiden (und in `baubeginn` `nein`), dazu je ein Beispiel.

## Klasse 3

* `Fragen.AufzuegeVerfahren.wien_betrieb_mit_anzeige`: ‚Genügt die Anzeige …? Ja.‘ gilt nur für § 8. Ohne Aufzugswärter oder
  Betreuungsunternehmen ist trotzdem zu sperren (§ 12 Abs 1, § 13 Abs 3 Z 4). Vorschlag: die Antwort auf § 8 beschränken und die
  Betreuungspflicht nennen.
* `WrAufzG.Verfahren.vorpruefungsgutachten`: Der Docstring sagt, mit dem Bau dürfe begonnen werden, wenn das Gutachten
  vorliegt. Die Funktion beantwortet, ob es zu erstellen ist, nicht ob es vorliegt.

## Klasse 4

* Die Aussage ‚vor diesem Tag geben die Funktionen `none`‘ ist in den Köpfen zu weit: Wien (`abnahmeGutachtenGenuegt`,
  `auflageEntfaellt`, `novellenanforderungGilt`), OÖ (`pruefervoraussetzungen`, `nachtraeglicheVorschreibung`), Tirol
  (`giltWeiter`). In Tirol liefert vor 2020 auch `widerruf` `none`, genannt ist nur `prueferQualifiziert`. In NÖ soll
  `inspektionsstelle…` erst ab 2026 rechnen, `inspektionsstelleUnabhaengig` hat keinen Stichtag.
* `TirAufzHG.Verfahren.Aenderung.stellenHoehe`: § 4 Abs 2 lit a nennt die ‚Erhöhung der Anzahl oder der Lage‘. Das Modell zählt
  jede Höhenänderung über 250 mm, also auch eine Absenkung. Diese Lesart fehlt in Annahme 2.
* `NOeAufzO.Verfahren`: Der Titel nennt § 20, Abs 2 (Fortgelten von Prüfern und Wärtern) ist weder modelliert noch unter
  ‚Nicht modelliert‘ genannt.

## Stichprobe zum Prüfblatt

Wien § 10, Oö. § 17 und Tirol § 18 erneut gelesen: ohne eigene Rechnung, wie angegeben. Die Judikaturabfrage
‚AufzugsG Wr 2006‘ (VwGH: 2, LVwG: 5 Treffer) wurde wiederholt und bestätigt den Kopf.

## Erledigung

| Fund | Behandlung |
|---|---|
| Klasse 2.1 (NÖ Betriebsanlagen) | `betriebsregelnGelten` liefert jetzt `Wertung`, für Betriebsanlagen ab 2026 `offen`; Befund, Kopftext, Beispiele, Satz `betriebsanlage_vorher_nachher` und `site/befunde.md` angepasst. |
| Klasse 2.2 (Oö. Tag vor dem Einlangen) | `benuetzung` entscheidet vor dem Einlangen wie ohne Anzeige; zwei Beispiele ergänzt. |
| Klasse 3 (Wiener Frage) | Antwort auf § 8 beschränkt, Aufzugswärter bzw. Betreuungsunternehmen genannt. |
| Klasse 3 (`vorpruefungsgutachten`) | Docstring sagt jetzt, dass die Funktion die Ausstellung prüft. |
| Klasse 4 (Stichtage) | Kopftexte nennen die Funktionen ohne Stichtag. |
| Klasse 4 (Tirol lit a) | Als Lesart in Annahme 2 genannt. |
| Klasse 4 (NÖ § 20 Abs 2) | Unter „Nicht modelliert“ genannt. |
