# Review: Grundverkehr, Rechtserwerb durch Ausländer (OÖ, Bgld, Ktn, NÖ)

Datum: 26. 12. 2026. Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, zweistufig: erst Wortlaut,
Fragen und Signaturen (eigene Antworten), dann die Module. Pfade unter `AustrianLawLean/`.

## Ergebnis

Die Grenzwerte stimmen mit dem Wortlaut und mit meinen vorab notierten Antworten überein: K § 15 lit b (2. 3. 2026 ja,
1. 3. 2026 nein), Bgld § 11 Abs 2 Z 2 (gleich, zum Bezugstag siehe 2.3), K § 13 lit c 36/37 Monate, Abs 3 500/501 m²,
Abs 2 lit e 49/50 %, K § 15 Abs 3, OÖ § 8 Abs 3 10 000/10 001 m², Stichtage am Vortag `none`. Keine verdrehte
Ungleichung. Ein Rechtsfehler (OÖ Pfandrecht), mehrere unmarkierte Annahmen. Die Module wurden nicht gebaut.

## Klasse 1: falsches Ergebnis

### 1.1 `OoeGVG/Auslaender.lean`, `Art.pfandrecht`, `artGenehmigungspflichtig` (Zeilen 170, 198)

§ 1 Abs 2 Z 5: „die Einräumung von Pfandrechten - ausgenommen für Banken oder Versicherungen - zu Gunsten von
Nutzungsberechtigten, ausgenommen das Pfandrecht ist unmittelbar Bestandteil eines genehmigungsbedürftigen
Rechtsgeschäfts“. Das Modell gibt für jedes Pfandrecht `true`. Gegenbeispiel: Eine Schweizer Bank, die nichts nutzt,
erhält eine Hypothek; Ergebnis `some .ja`, nach dem Text unterliegt der Vorgang dem Gesetz nicht.
Vorschlag: `pfandrecht (zugunstenNutzungsberechtigtem bankOderVersicherung teilEinesPflichtigenGeschaefts : Bool)` mit
Sätzen für jede Ausnahme. Ebenso bei Z 4 die Ausnahme der Privatzimmervermietung aufnehmen (heute weder modelliert noch
unter „Nicht modelliert“).

## Klasse 2: irreführend oder Lesart nicht markiert

### 2.1 `Fragen/GrundverkehrAuslaender.lean`, `bgld_zehn_jahre` (Zeilen 42 bis 46)

„Sie sind Schweizerin, leben seit genau zehn Jahren legal in Österreich … ohne dass ein Staatsvertrag Sie gleichstellt“
ist eine falsche Prämisse: Das Freizügigkeitsabkommen EG/Schweiz (Anhang I Art 25, nicht im RIS nachgelesen) stellt
Schweizer mit Hauptwohnsitz im Aufnahmestaat beim Immobilienerwerb gleich. Leser nehmen mit, Schweizer bräuchten die
Genehmigung. Vorschlag: „Staatsbürgerin eines Drittstaats ohne gleichstellenden Staatsvertrag“. Dasselbe im Docstring
des Beispiels `OoeGVG/Auslaender.lean` Zeile 249 („Ein Schweizer (ohne EWR) …“).

### 2.2 Alle vier `genehmigungNoetig`: „unter Lebenden“ fehlt

OÖ § 1 Abs 2, K § 13 Abs 1 und NÖ § 17 Abs 1 erfassen nur Rechtsgeschäfte bzw. Erwerbe unter Lebenden. In OÖ, K und
NÖ gibt es dafür weder Eingabe noch Hinweis (Bgld steckt es in `erwerbNach4Oder7`). Wer erbt, bekommt `.ja`.
Vorschlag: Feld oder ausdrückliche Annahme im Kopf, in den Docstrings und in der Einleitung der Fragen.

### 2.3 `BglGVG/Auslaender.lean`, `zehnJahre`, `nichtEntgegen11` (Zeile 186)

Der Text sagt „sich seit mindestens zehn Jahren legal in Österreich aufhält“ und knüpft an keinen Vertragstag (anders
K § 15: „vor Abschluss“). Das Modell entscheidet den Bezugstag Vertragsschluss und gibt `nein`, auch wenn der zehnte
Jahrestag vor der Entscheidung der Behörde liegt. Die Lesart im Kopf nennt den Vertragstag, aber keine Gegenlesart.
Vorschlag: Entscheidungstag als zweite Eingabe und `offen`, wenn beide verschieden ausgehen (oder Gegenlesart nennen und
die Frage entsprechend fassen).

### 2.4 `BglGVG/Auslaender.lean`: Verweisfehler im Gesetz still korrigiert

§ 11 Abs 1 verweist für ausländische Staatsangehörige auf „§ 2 Abs. 3“ (das ist die ökologische Nutzung; gemeint ist
Abs 7). § 1 Abs 3 Z 2 verweist auf „§ 2 Abs. 1 … Abs. 2“ statt auf Abs 2 und 5. Das Modell liest Abs 7 bzw. das
Gemeinte, ohne es zu sagen. Vorschlag: unter „Lesarten“ nennen; nach Prüfung der Fassungsgeschichte als mutmaßlichen
Textfehler vormerken (AGENTS 3, Punkt 8a).

### 2.5 `KGVG/Auslaender.lean`, `Art.bestand (monate : Nat)` (Zeile 127)

Der häufigste Fall, der unbefristete Mietvertrag, ist nicht darstellbar, und ob er „drei Jahre übersteigt“, sagt der
Text nicht. Außerdem geht „36 Monate und ein Tag“ verloren. Vorschlag: Konstruktor `unbefristet` mit `offen` (oder mit
belegter Lesart) und Dauer in Tagen oder mit Datum von und bis.

### 2.6 `NoeGVG/Auslaender.lean`, `ohne_interesse_und_wohnsitz_nie` (Zeile 178)

„Rechtsprechungssatz“, obwohl L01 selbst sagt, das ergebe sich „bereits aus dem eindeutigen Wortlaut“. Nach AGENTS 3.2
ist das kein Rechtsprechungssatz. Vorschlag: Bezeichnung streichen, Entscheidung als Quelle im Kopf lassen.

## Klasse 3: kleiner

1. `KGVG/Auslaender.lean`, `ausnahme` (Zeile 161): § 13 Abs 3 („Vergrößerung“, „Grundstückskauf“) befreit im Modell jede
   Art, auch Bestand, Baurecht oder Fruchtgenuss. Auf `.eigentum` beschränken.
2. `KGVG/Auslaender.lean`, `Gleichstellung.inAusuebung : Option Nat` (Zeile 95): magische Zahlen; `some 7` wird still wie
   „keine“ behandelt. Aufzählungstyp wie `OoeGVG.Freiheit`.
3. `KGVG/Auslaender.lean`, `auflagenfristZulaessig` (Zeile 270): Die Bebauungsfrist gilt nur bei Eigentumsübertragung an
   unbebauten Grundstücken nach § 3 Abs 2 lit a Z 1 und ist eine andere Auflage als die Verwendungsauflage. `unbebaut`
   sagt das nicht; Name oder Docstring schärfen.
4. Alle vier `istAuslaender`/`istAuslaendisch` und K `gemeinsamMitInlaenderAnteil`: Anteile als `Nat`-Prozent. 50,5 %
   ist nicht darstellbar, und abgerundet wird ein Ausländer zum Inländer. Hausregel: `Rat` oder Zähler und Nenner.
5. `OoeGVG/Auslaender.lean`, `ausgenommen` (Zeile 131): § 9 Abs 2 letzter Satz fragt, ob der Inlandswohnsitz in Ausübung
   der Arbeitnehmerfreizügigkeit oder Niederlassungsfreiheit besteht. Das Modell liest das aus der einen Freiheit, auf
   die der Erwerb gestützt wird; Arbeitnehmer mit Wohnsitz, die sich beim Kauf auf Kapitalverkehr stützen, bekommen
   `offen`. Eigene Eingabe für den Grund des Wohnsitzes.
6. `OoeGVG/Auslaender.lean`, Kopf: Rechtssätze ohne ECLI (`ECLI:AT:OGH0002:2015:RS0130383`, `…RS0130384`). RS0130384
   ergeht zu § 8 Abs 2 Z 2; seine Verwendung für § 9 (`freizeitAbsichtDesErwerbers`) ist eine Analogie und so zu nennen.
7. `NoeGVG/Auslaender.lean`, `genehmigungNoetig`: `verhaeltnis.stichtag` (Adoption) ist vom Vertragstag unabhängig, und
   `fremd` trägt ein festes Datum. Ein Vertrag kann mit einem fremden Beurteilungstag gerechnet werden.

## Klasse 4: Prosa

1. `Fragen`, `ktn_miete`: „Aufeinanderfolgende Verträge werden zusammengerechnet“ gilt nur bei tatsächlichem oder
   zeitlichem Zusammenhang zwischen denselben Parteien bzw. Angehörigen im gemeinsamen Haushalt.
2. `Fragen`, `ktn_zweite_wohnung`: „Sonst Nein“ gilt nur, wenn auch lit c bis e nicht greifen; das gehört dazu.
3. `Fragen`, `noe_miete`: Auch § 17 Abs 1 Z 2 („jede sonstige Überlassung“ mit eigentümerähnlicher Stellung) erfasst
   Mietverträge, nicht nur das Umgehungsgeschäft nach Abs 2.
4. Allen vier Modulen fehlt der Abschnitt `## Befunde` (AGENTS 2, Quelle B).
5. `NoeGVG/Auslaender.lean` Zeilen 47 und 48: § 19 Z 1 und 2 stehen als `@nicht-modelliert`, obwohl sie in
   `Verfahren.keinHindernisParagraph19` modelliert sind. `umgehung` (Zeile 136) ist `rfl` und nicht so ausgewiesen;
   ebenso `BglGVG.onkel_nur_als_erbe`.
6. `KGVG/Auslaender.lean`, „Geltungsbeginn“: § 36 (anhängige Verfahren nach dem Gesetz von 1994) begründet nichts zu
   Verträgen vor 2022.
7. PRUEFBLATT: K §§ 4 und 5 sind nicht ohne Einfluss. § 15 Abs 1 lit b verweist ausdrücklich auf § 4 („Wohnsitz“), und
   § 5 bestimmt den Freizeitwohnsitz in lit e. Im Modulkopf als Eingabe nennen.

## Nachgeprüfte Quellen

* OGH, Abfrage „GVG OÖ 1994 §8“ wiederholt: genau RS0130383 und RS0130384 (7 Ob 13/15k). Die Zitate stimmen.
* VwGH Ra 2025/11/0118, L01 bis L03: Zitat und Inhalt stimmen.
* PRUEFBLATT, drei Stellen nachgelesen: K § 17 (nur §§ 19 bis 30 nach fünf Jahren, Genehmigungspflicht unberührt:
  stimmt), Bgld § 6 (nur „ungeachtet des § 4“: stimmt), K §§ 4 und 5 (siehe 4.7).

## Erledigung

| Befund | Was geschah |
|---|---|
| 1.1 | `OoeGVG/Auslaender`: Pfandrecht mit den drei Voraussetzungen der Z 5, Bestandnahme mit Privatzimmer-Ausnahme; Satz `bank_und_privatzimmer`. |
| 2.1 | Frage und Beispiel sprechen von Drittstaatsangehörigen. |
| 2.2 | Als Lesart je Modul: nur Rechtserwerbe unter Lebenden. |
| 2.3 | `zehnJahre` rechnet mit Vertrags- und Entscheidungstag, dazwischen `offen`. |
| 2.4 | Die beiden Verweise in § 11 Abs 1 und § 1 Abs 3 stehen im Kopf von `BglGVG/Auslaender`. |
| 2.5 | Dauer in Monaten und Tagen, unbestimmte Dauer `offen`. |
| 2.6 | Nicht mehr Rechtsprechungssatz genannt. |
| 3.1 | Arrondierung nur beim Eigentumserwerb. |
| 3.2 | Aufzählungstyp `Freiheit`. |
| 3.3 | Docstring und Parametername nennen die Bebauungsfrist nach § 3 Abs 2 lit a Z 1. |
| 3.4 | Anteile in Hundertstelprozent. |
| 3.5 | Eigene Eingabe `wohnsitzInAusuebung`. |
| 3.6 | ECLI ergänzt, die Übertragung auf § 9 als Analogie bezeichnet. |
| 3.7 | Der Tag der Ausnahme nach § 18 ist der Vertragstag. |
| 4.1 bis 4.3 | Antworten der Fragen ergänzt. |
| 4.4 | `## Befunde` in allen vier Modulen. |
| 4.5 | Begründung der `@nicht-modelliert`-Zeilen geschärft, unmittelbare Sätze als ausgewiesen gekennzeichnet. |
| 4.6 | Satz zu § 36 gestrichen. |
| 4.7 | Prüfblatt berichtigt (K §§ 4 und 5 wirken auf § 15). |
