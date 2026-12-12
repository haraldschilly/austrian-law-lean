# Semantisches Review vom 12. Dezember 2026: PartG, Meldefristen für jedes Jahr (MeldungFristen, Fragen ParteienMeldung)

Reviewer: ein zweites KI-Agent, **aus derselben Modellfamilie wie der Autor des Pakets**, weil GPT-Agenten nicht erreichbar waren
(die Unabhängigkeit der Gegenprüfung ist damit schwächer als gewünscht). Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
und `AGENTS.md` Abschnitte 3 und 4. Keine Lean-Builds (ein Gate lief), keine Änderung außer dieser Datei.

## Gegenstand

* `AustrianLawLean/PartG/MeldungFristen.lean` (neu; Kopf, alle Sätze und Beispiele)
* `AustrianLawLean/Fragen/ParteienMeldung.lean` (neu; `frage_nachfrist_bis_jaenner`, `frage_spendenmeldung_schaltjahr`)
* Zur Prüfung der Grundlagen gelesen: `AustrianLawLean/PartG/Meldung.lean` (unverändert), `AustrianLawLean/PartG/Valorisierung.lean`
  (Beträge), `AustrianLawLean/Grundlagen/Datum.lean` (`plusMonate`, `tageImMonat`, `le`, `lt`, `monate_laenge`, `toTag_plusTage`).

## Quellen

RIS am 12. 12. 2026 über das Gate abgefragt: § 5 PartG ganz (Abs 7 Satz 3 und Abs 8 wörtlich gelesen), § 4, § 4a, § 6, § 10 PartG
(die Schlüsselsätze zu Fristen). Die Zitate in `PartG/Meldung.lean` stimmen mit dem RIS-Text überein (`NOR40245733`).
Nicht abgefragt: Judikatur (die Datei sagt zu Recht „keine“; die Sätze sind Rechnung aus dem Wortlaut).

## Prüfung der Sätze (Achse 2), mit Zahlenbeispielen in beide Richtungen

* `frist_nachfrist_form` (`MeldungFristen`): Ergebnis `⟨j+1, 9 + min 3 m, 30⟩`. Nachgerechnet: `min 3 m` ist 0 bis 3, Monat 9 bis 12,
  und September, Oktober, November, Dezember haben 30, 31, 30, 31 Tage, die Klemmregel `min 30 (tageImMonat …)` greift nie;
  `(8 + 3) / 12 = 0`, das Jahr bleibt `j+1`. Docstring und Befund stimmen (m = 3: 30. Dezember, m = 1: 30. Oktober).
* `nachfrist_vor_veroeffentlichung_allgemein`: Richtung stimmt (Frist liegt vor 1. Jänner `j+2`); der Satz ist für jedes `j` und `m`
  bewiesen und ersetzt die Prüfung 2020 bis 2040. Der Befund sagt ehrlich, dass die Grenze aus dem Gesetz (drei Monate) kommt.
* `vierter_monat_zu_spaet`: vier Monate nach 30. September `j+1` sind der 30. Jänner `j+2` (Jänner hat 31 Tage), die Veröffentlichung
  ist der 1. Jänner `j+2`; `veroeffentlichung < Frist + 4` stimmt, Richtung wie behauptet. Das Beispiel für 2027 (30. Jänner 2029 gegen
  1. Jänner 2029, drei Monate 30. Dezember 2028) rechnet nach.
* `ohne_nachfrist_keine_nachfrist`: für `m = 0` ist das Fristende mit Nachfrist gleich dem ohne; die Stufe `inNachfrist` ist unerreichbar. Stimmt.
* `termin_monoton` (mit `termin_hilfe`): behauptet „nicht verspätet bleibt nicht verspätet“ und „rechtzeitig bleibt rechtzeitig“
  bei `m ≤ m'`. Richtung stimmt (die zweite Bedingung `e ≤ 30. des Monats 9 + min 3 m` wird mit wachsendem `m` nur leichter erfüllt).
  Beispiel: Eingang 15. Oktober 2027 für 2026, `m = 0` verspätet, `m = 1` (Ende 30. Oktober) und `m = 3` in Nachfrist. Gegenrichtung
  (nicht behauptet): bei `m' < m` kann ein Eingang verspätet werden; der Satz behauptet das auch nicht.
* `aufbewahrungBis_allgemein`: `plusMonate 84` von 30. September `j+1`: `8 + 84 = 92`, Jahr `j+1+7 = j+8`, Monat `92 % 12 + 1 = 9`, Tag 30.
  Stimmt; „achtes Folgejahr“ des Berichtsjahres ist `j+8`.
* `spendenmeldungFrist_allgemein`: 31. Dezember `k` plus 28 Tage ist der 28. Jänner `k+1`, unabhängig vom Schaltjahr
  (der Februar spielt nicht hinein). Stimmt; die Hypothese `2000 ≤ k` folgt aus der Tageszählung und ist im Satz genannt.
* `berufsvertretung_vor_wahlwerbungsbericht`: Meldung `w + 28`, Bericht `w + n` mit `n ≥ 181` (`monate_laenge`, sechs Monate); Abstand
  also mindestens 153 Tage, wie behauptet. Der Wert 153 wird erreicht: Wahltag 29. September 2030, 27. Oktober 2030 gegen
  29. März 2031 sind 4 + 30 + 31 + 31 + 28 + 29 = 153 Tage (das Beispiel). Beide Richtungen stimmen („mindestens“, nicht „höchstens“;
  der Docstring behauptet keine Schärfe der Zahl für jeden Wahltag, nur die Untergrenze).
* `plz_impliziert_meldepflichtig`: `meldeschwelle ≤ plzSchwelle` und `plzSchwelle < x` ergibt `meldeschwelle < x`. Richtung stimmt.
* `schwellen_geordnet`: 15000 ≤ 50000, 16500 ≤ 54000, 17000 ≤ 56000, 18000 ≤ 58000, jeweils wahr.

## Definitionen in `PartG/Meldung.lean` gegen den Wortlaut

* § 5 Abs 7 Satz 3: „bis zum 30. September des folgenden Jahres“, „Nachfrist von bis zu drei Monaten“: `rechenschaftsberichtFrist`,
  Deckel `min 3 …`; entspricht. Die Lesart „Nachfrist als Monatsfrist mit Klemmregel“ ist im Kopf (Befund 1) und in
  `PartG.Meldung` („Nicht modelliert“) gekennzeichnet.
* § 5 Abs 8: „sieben Jahre“, Beginn mit dem Datum nach „§ 5 Abs. 7 letzter Satz erster Fall“: `aufbewahrungBis` (30. September des
  achten Jahres). Der Docstring in `Meldung.lean` kennzeichnet die Lesart (Endtag 30. oder 29. September) ausdrücklich.
* § 6 Abs 2 Satz 1: „spätestens vier Wochen nach Ablauf eines Kalenderjahres“ (aktuelle Fassung): 28 Tage nach dem 31. Dezember; Lesart
  über „Nicht modelliert, Fristberechnung“ gekennzeichnet.
* § 4 Abs 2 („innerhalb von sechs Monaten nach dem Wahltag“), § 4a („innerhalb von vier Wochen gerechnet ab dem Wahltag“),
  § 10 Abs 3 Satz 1 („am 1. Jänner des auf das Berichtsjahr zweitfolgenden Jahres“): entsprechen dem Text.

## Funde

### Klasse 1 (verdrehte Ungleichungen, Rundung)
Keine gefunden.

### Klasse 2 (sachliche Widersprüche)
Keine gefunden.

### Klasse 3 (überzogene Behauptungen)

* **`AustrianLawLean/PartG/MeldungFristen.lean`, Dateikopf (erster Absatz nach den Zitaten), Satz zu `plz_impliziert_meldepflichtig`:**
  Der Kopf sagt, „die Schwelle der Postleitzahlpflicht liegt in keinem Jahr unter der Meldeschwelle (`plz_impliziert_meldepflichtig`)“.
  Der Satz `plz_impliziert_meldepflichtig` trägt aber die Hypothese `b.meldeschwelle ≤ b.plzSchwelle`; erst `schwellen_geordnet` belegt sie, und
  nur für `wortlaut`, `betraege2022` bis `betraege2026`. Für 2027 und später ist nichts verlautbart (`Valorisierung.betraege` liefert
  `none`), „in keinem Jahr“ ist also nicht bewiesen, und `betraege2022` ist nach `Valorisierung` für 2022 nicht das geltende Recht.
  Vorschlag: „in keinem der bekannten Jahre (Wortlaut und 2023 bis 2026), `schwellen_geordnet`; `plz_impliziert_meldepflichtig` gilt unter dieser Annahme“.
  (Der Docstring von `schwellen_geordnet` ist näher an der Wahrheit, nennt aber „Ausgangswerte des Gesetzes, 2022 bis 2026“.)

### Klasse 4 (kleinere Unschärfen)

* **`AustrianLawLean/Fragen/ParteienMeldung.lean`, `frage_spendenmeldung_schaltjahr`:** Die Frage ist eine Wann-Frage
  („Bis wann muss sie dem Rechnungshof melden?“), die Antwort beginnt mit „Bis 28. Jänner 2029“, nicht mit Ja oder Nein. Andere Fragen im
  Repo verwenden auch Wie-viel-Fragen, es ist also kein Verstoß gegen eine Repo-Regel, aber die Vorgabe dieses Auftrags (Ja/Nein) ist
  nicht erfüllt. Vorschlag: „Muss sie bis zum 28. Jänner 2029 melden, obwohl 2028 ein Schaltjahr ist?“ mit Antwort „Ja, …“.
  `frage_nachfrist_bis_jaenner` beginnt dagegen mit „Nein“ und ist vom Satz gedeckt (`∀ m`, Ende höchstens 30. Dezember 2027, und genau
  dieses Ende bei drei Monaten); die Fachbegriffe stimmen („Nachfrist von bis zu drei Monaten“, Veröffentlichung am 1. Jänner des zweitfolgenden Jahres).
  Anmerkung: Die Stärke des `∀ m` kommt aus dem Deckel `min 3` im Modell, der den Gesetzeswortlaut („bis zu drei Monate“) abbildet;
  die Antwort sagt dies („im Modell“), der Befund im Kopf auch.
* **`AustrianLawLean/PartG/MeldungFristen.lean`, Dateikopf („Nicht modelliert“):** „Die Fristen für Jahre vor 2000“ sind nicht modelliert. Das trifft nur
  `spendenmeldungFrist_allgemein` und `berufsvertretung_vor_wahlwerbungsbericht` (Tageszählung); `frist_nachfrist_form`, `aufbewahrungBis_allgemein`,
  `nachfrist_vor_veroeffentlichung_allgemein` und `termin_monoton` gelten für jedes Jahr ohne diese Grenze. Vorschlag: den Satz auf die zwei Sätze einengen.
* **`AustrianLawLean/PartG/MeldungFristen.lean`, Dateikopf und `aufbewahrungBis_allgemein`:** Der Kopf nennt die Aufbewahrung „am 30. September des
  achten Folgejahres“ ohne Hinweis auf die Lesart; der Docstring des Satzes nennt sie („Lesart von `aufbewahrungBis`“), nicht aber die Alternative
  (29. September, weil die Frist „mit“ dem Datum beginnt), die `PartG.Meldung` nennt. Vorschlag: im Kopf „(Lesart, siehe `aufbewahrungBis`)“ ergänzen.
* **`AustrianLawLean/PartG/MeldungFristen.lean`, `berufsvertretung_vor_wahlwerbungsbericht`:** „vier Wochen gerechnet ab dem Wahltag“ wird als 28 Tage
  nach dem Wahltag gelesen; wer den Wahltag mitzählt, kommt auf 27 Tage (der Abstand wäre mindestens 154). Die Lesart ist nur allgemein in
  `PartG.Meldung` („Fristberechnung“) gekennzeichnet; ein Hinweis im Docstring wäre hilfreich. Die behauptete Untergrenze 153 bleibt in beiden Lesarten richtig.

## Verbotenes

`sorry`, `axiom`, `native_decide`: in beiden Dateien nicht vorhanden (per Suche geprüft). Beweise nutzen `decide`, `simp`, `omega` auf kleinen Fällen;
`schwellen_geordnet` und die Beispiele sind kleine `decide`-Aufrufe. Die Dateien sind in `AustrianLawLean.lean`, `stand.json` und
`site/module.md` eingetragen.

## Ergebnis

Alle Sätze beweisen, was ihr Docstring behauptet, einschließlich Richtung und Schärfe der Zahl 153; die zugrunde liegenden Definitionen entsprechen
dem RIS-Wortlaut, die Lesarten sind (mit den genannten Ergänzungen) gekennzeichnet. Keine Funde der Klassen 1 und 2, ein Fund der Klasse 3 (Kopf
überzieht „in keinem Jahr“), vier der Klasse 4.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, Kopf „in keinem Jahr“ | Kopf nennt jetzt die bekannten Jahre (`schwellen_geordnet`) und die Annahme von `plz_impliziert_meldepflichtig`. |
| Klasse 4, `frage_spendenmeldung_schaltjahr` ohne Ja/Nein | Frage als Ja/Nein-Frage umformuliert, Antwort beginnt mit „Ja“. |
| Klasse 4, „Nicht modelliert“ Jahre vor 2000 | auf die zwei betroffenen Sätze eingeengt. |
| Klasse 4, Lesart der Aufbewahrung im Kopf | „Lesart von `aufbewahrungBis`“ ergänzt. |
| Klasse 4, Lesart „vier Wochen ab dem Wahltag“ | Docstring von `berufsvertretung_vor_wahlwerbungsbericht` nennt 28 gegen 27 Tage. |
