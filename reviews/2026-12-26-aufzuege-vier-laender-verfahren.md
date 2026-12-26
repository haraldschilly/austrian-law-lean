# Semantische Gegenprüfung: Aufzugsrecht Wien, Oberösterreich, Tirol, Niederösterreich, Verfahren

Geprüft: `WrAufzG/Verfahren.lean`, `OoeAufzG/Verfahren.lean`, `TirAufzHG/Verfahren.lean`, `NOeAufzO/Verfahren.lean`,
`Fragen/AufzuegeVerfahren.lean` und die drei geänderten Modulköpfe in `NOeAufzO`. Die Antworten auf die Fragen und Randtage
wurden vorher allein aus den RIS-Texten (Fassung vom 26. Dezember 2026) bestimmt. Sie stimmen mit den Ergebnissen der Module
überein. Die Abweichungen liegen neben diesen Fällen.

Klassen: 1 falsches Ergebnis, 2 irreführend oder fehlende Voraussetzung, 3 Prosa und Benennung, 4 kleinere Unschärfe.

## Klasse 1

### 1.1 `OoeAufzG.Verfahren.benuetzung`: aus ‚offen‘ wird ‚verboten‘

Die Funktion fragt `inDerFrist e tag == .nein`. Ein `offen` fällt dadurch in denselben Zweig wie `ja` (Frist läuft noch).

* Ende am Samstag: `benuetzung (some ⟨2027,1,9⟩) ⟨2027,3,8⟩ false false false` ergibt `verboten`. `baubeginn` mit denselben
  Daten ergibt `offen`.
* COVID: `inDerFrist` bleibt nach dem rechnerischen Ende für jeden späteren Tag `offen`.
  `benuetzung (some ⟨2020,2,3⟩) ⟨2027,1,1⟩ false false false` ergibt `verboten`, fast sieben Jahre nach der Anzeige. Auch mit
  jeder denkbaren Verlängerung wäre die Frist abgelaufen.

Beide Werte wurden mit `#eval` nachgerechnet. Vorschlag: `Benuetzung` um einen offenen Ausgang ergänzen (bei mängelfreiem Befund
etwa ‚mindestens provisorisch‘). Den COVID-Fall zeitlich begrenzen: Nach einem sicher späten Tag ist das Ergebnis `nein`. Die
Begrenzung wirkt auch auf `baubeginn` und `untersagungFristgerecht`, die für 2027 heute noch `offen` liefern.

## Klasse 2

### 2.1 Anwendungsbereich fehlt in allen vier neuen Modulen

Die Schwestermodule `Pruefung.lean` nennen den Anwendungsbereich als Annahme, die neuen `Verfahren.lean` nicht (Wien, OÖ, Tirol
gar nicht; NÖ nur für Betriebsanlagen).

* NÖ § 1 Abs 2: Für Treppenschrägaufzüge innerhalb von Wohnungen gilt nur § 3. `bewilligungspflichtig … .einbau` sagt `ja`.
* OÖ § 1 Abs 2: Ausgenommen sind Betriebsstätten (Gewerberecht und andere) und Treppenschrägaufzüge in Kleinhausbauten bis
  0,15 m/s. `verfahren` sagt `anzeige`.
* Tirol § 1 Abs 2 (unter anderem gewerbliche Betriebsanlagen, Güter-Hubtische) und Wien § 1 Abs 1 ebenso.

Vorschlag: je Modul die Annahme in den Kopf, für NÖ § 1 Abs 2 ausdrücklich.

### 2.2 `Fragen.AufzuegeVerfahren.ooe_gueteraufzug_25kg`: Antwort zu weit

‚Ohne Anzeige geht das nur bis 20 kg (§ 6)‘ ist falsch. Nach § 4 Abs 4 entfällt die Anzeige unabhängig von der Tragkraft, wenn
der Aufzug mit einem Gebäudevorhaben errichtet wird **und** in dessen Projekts- und Einreichunterlagen mitberücksichtigt ist. Das
‚Nein‘ gilt nur außerhalb dieses Falls. Der zweite Satz der Antwort und der Docstring von `Weg.imBauverfahren` lassen zudem die
zweite Voraussetzung weg.

### 2.3 `OoeAufzG.Verfahren.benuetzung`: provisorische Benützung ohne jede Anzeige

`benuetzung none … befundMaengelfrei := true` ergibt `provisorisch`. § 7 Abs 4 nennt zwar nur den mängelfreien Befund, begrenzt
aber bis zur ‚Versagung‘ oder ‚Untersagung‘ und setzt damit nach dem Zusammenhang (Abs 1: Fertigstellungsanzeige) ein Verfahren
voraus. Das ist eine Lesart, die weder in den Annahmen steht noch `offen` ist.

Dazu fehlt die Voraussetzung, dass der Aufzug eigens angezeigt wurde: Für Aufzüge nach § 4 Abs 4 gelten nach § 7 Abs 2 die
§§ 42 bis 44 der Oö. Bauordnung, nicht die Frist des Abs 1. ‚Nicht modelliert‘ nennt Abs 2, die Funktion aber nicht.

### 2.4 `wesentlich` in OÖ und NÖ: die Verordnung fehlt

OÖ § 4 Abs 2 Satz 2 (die Landesregierung kann regeln, welche Änderungen jedenfalls anzuzeigen sind) und NÖ § 4 Abs 3 (sie hat
festzulegen, welche Maßnahmen wesentlich sind) kommen weder als Eingabe noch als Annahme noch unter ‚Nicht modelliert‘ vor.
`OoeAufzG.Verfahren.wesentlich` und `NOeAufzO.Verfahren.nachP4` sagen trotzdem `nein`.

### 2.5 `TirAufzHG.Verfahren.prueferQualifiziert`: zeitlicher Zusammenhang fehlt

§ 16 Abs 2 lit b: ‚Die praktische Erfahrung muss in einem zeitlichen Zusammenhang mit der Ausbildung stehen‘. Das ist weder
Eingabe noch Annahme; ‚Nicht modelliert‘ nennt nur Abs 3 bis 10 und 12. Lange zurückliegende Ausbildung ohne Zusammenhang ergibt
`true`.

### 2.6 `WrAufzG.Verfahren.wesentlich` und `anzeigepflichtig`: ‚nein‘ je Ziffer

Die Funktion prüft nur die eine Ziffer, die der Konstruktor benennt, heißt aber ‚wesentlich‘. `.foerderhoehe 9000 8000` ergibt
`some false`, und `anzeigepflichtig … false` ebenso. Eine Verkürzung um einen Meter ändert in der Regel die Lage eines
Schachtzugangs (Z 4) oder die Schachtmaße (Z 10). `.anzahlZugaenge 4 3` ergibt `false`, obwohl der Wegfall eines Zugangs als
‚Änderung der Lage‘ (Z 4) oder als Einschränkung der Zugänglichkeit (Z 13) gelesen werden kann; diese Lesart steht nicht in den
Annahmen. Vorschlag: im Docstring ‚erfüllt diese Ziffer‘ sagen oder die Änderung als Bündel von Merkmalen führen, und die Lesart
zum Wegfall nennen. Die Antwort der Frage zur Förderhöhe selbst ist richtig.

## Klasse 3

* `OoeAufzG.Verfahren`, Befunde: ‚An keinem Tag ist beides sicher‘ gilt nur ohne Feststellung der Behörde. Der Satz
  `untersagung_und_baubeginn_nie_beide_sicher` setzt `feststellung := false`; mit Feststellung sind vor Fristablauf beide `ja`.
* `WrAufzG.Verfahren`, Rechtsprechung: ‚Die fünf Entscheidungen des Verwaltungsgerichts Wien betreffen §§ 13 und 22‘. Die
  wiederholte Abfrage (5 Treffer) zeigt bei VGW-011/030/33336/2014 auch §§ 1, 17 Abs 1 und 20. Richtig bleibt, dass keine die
  §§ 3, 5 bis 8, 21 oder 26 nennt.
* `WrAufzG.Verfahren.betriebZulaessig`: ‚Vorher ist der Aufzug zu sperren (§ 13 Abs 3 Z 5)‘ lässt Abs 3a weg (ohne
  augenscheinliche Gefahr kann von der sofortigen Sperre abgesehen werden).
* `WrAufzG.Verfahren.nennlast_monoton`: Der Docstring sagt ‚Genau über 10 vH wird die Änderung wesentlich‘; bewiesen ist nur die
  Monotonie.
* `WrAufzG.Verfahren.anforderungGilt`: Der Parameter `Novellenanforderung` wird nicht gelesen (Scheinparameter).
* `TirAufzHG.Verfahren.htl_erfahrung_genuegt_immer`: Eine höhere technische Lehranstalt ist keine ‚Fachschule‘.

## Klasse 4

* `NOeAufzO.Verfahren.abnahme`: Nach § 6 Abs 4 hindern geringfügige Abweichungen mit nachgereichten Unterlagen das Gutachten
  nicht. Die Eingabe `bewilligungsgemaess` sollte das sagen.
* `NOeAufzO.Verfahren.bestellungEndet`: § 12 Abs 8 Satz 2 gilt nur für die Bestellung durch die Landesregierung; der Docstring
  nennt das nicht. Z 2 (Funktion) und Z 4 (Akkreditierung nicht ausgeübt) teilen sich ein Datum.
* `OoeAufzG.Verfahren.pruefervoraussetzungen`: Die Bestellung nach Bundesrecht oder einem anderen Land gilt nach § 13 Abs 5 als
  Bestellung; das fehlt auch unter ‚Nicht modelliert‘.
* `TirAufzHG.Verfahren.betreuungVermerkt`: Ein fehlender Vermerk lässt sich nicht eingeben (`vermerk` ist Pflichtdatum).
* Einbindung: Die neuen Module stehen noch nicht in `AustrianLawLean.lean` und `site/module.md`
  (`python3 tools/module_erzeugen.py --pruefen` schlägt fehl); `stand/` nennt sie in den Aufzugsdateien nicht.

## Ohne Fund

Die Grenzwerte (mehr als 10 vH, mehr als 0,25 m, mehr als 50 mm, höchstens 20 kg, mehr als zwei Jahre, Praxiszeiten), die
Randtage (OÖ 1./2. März und 6. bis 9. März 2027, 1./2. Mai 2026; NÖ 31. Dezember 2025/1. Jänner 2026; Tirol Vermerk am Tag der
Inbetriebnahme; Wien 13./14. November 2023), § 15 NÖ alt und neu samt den drei Kopfkorrekturen und die verglichenen Vorfassungen.

Aus dem Prüfblatt nachgeprüft: Wien § 4 und NÖ § 5 ohne Wirkung. Bei OÖ § 1 bis 3 trifft ‚ohne Wirkung‘ für § 1 nicht zu, bei
NÖ § 1 auch nicht (2.1).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | `OoeAufzG.Verfahren.benuetzung` hat den Ausgang `offen`; Beispiele für den 8. März 2027 und die Anzeige 2020. Die COVID-Unsicherheit in `inDerFrist` endet mit 31. Dezember 2020 (als Annahme genannt). |
| 2.1 | Anwendungsbereich (§ 1) in allen vier Köpfen als Annahme; für NÖ mit § 1 Abs 2. |
| 2.2 | Frage zum Güteraufzug nennt die Voraussetzung der Einreichunterlagen und § 4 Abs 4. |
| 2.3 | Benützung ohne vollständige Anzeige ist `offen`; § 7 Abs 2 als Annahme. |
| 2.4 | Verordnungen nach OÖ § 4 Abs 2 Satz 2 und NÖ § 4 Abs 3 als Annahme (nicht gelesen). |
| 2.5 | `prueferQualifiziert` verlangt den zeitlichen Zusammenhang (§ 16 Abs 2 lit b). |
| 2.6 | Wien: eine Art der Änderung je Aufruf, Wegfall eines Zugangs als Annahme. |
| 3 | Befund OÖ eingeschränkt; Rechtsprechung Wien berichtigt; § 13 Abs 3a genannt; Docstrings berichtigt; der ungelesene Parameter entfällt (`novellenanforderungGilt`). |
| 4 | § 6 Abs 4, § 13 Abs 5 und die Bestellung durch die Landesregierung in den Docstrings; `betreuungVermerkt` nimmt einen fehlenden Vermerk. |
| Einbindung | Mit den Integrationsdateien erzeugt. |
