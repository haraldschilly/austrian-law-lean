# Semantisches Review vom 12. Dezember 2026: PartG-Meldefristen für jedes Jahr (zweites Review)

Reviewer: Claude (Opus), zweites Review, anderes Modell als der Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Abschnitte 2 und 3) und `AGENTS.md` Abschnitt 3 und 4 (Lesart, Befunde abgrenzen, ehrliche Ergebnistypen, Fragen). Nicht gebaut; alle
Kalenderrechnungen und Wochentage habe ich mit einem eigenen Skript nachgerechnet. Das erste Review dieses Zweigs habe ich nicht gelesen.

## Gegenstand

* `AustrianLawLean/PartG/MeldungFristen.lean` (neu): Kopf (Zitate, Rechtsprechung, Befunde, Nicht modelliert), `frist_nachfrist_form`,
  `nachfrist_vor_veroeffentlichung_allgemein`, `vierter_monat_zu_spaet`, `ohne_nachfrist_keine_nachfrist`, `termin_hilfe`, `termin_monoton`,
  `aufbewahrungBis_allgemein`, `spendenmeldungFrist_allgemein`, `berufsvertretung_vor_wahlwerbungsbericht`, `plz_impliziert_meldepflichtig`,
  `schwellen_geordnet` und die `example`-Blöcke.
* `AustrianLawLean/Fragen/ParteienMeldung.lean` (neu): `frage_nachfrist_bis_jaenner`, `frage_spendenmeldung_schaltjahr`.
* `site/befunde.md` (neue Zeile „Die Nachfrist des Rechnungshofs reicht in keinem Jahr an die Veröffentlichung heran“) und `site/module.md`
  (neue Zeile `PartG/MeldungFristen.lean`).
* Grundlage, unverändert gelesen: `AustrianLawLean/PartG/Meldung.lean` (`rechenschaftsberichtFrist`, `rechenschaftsberichtFristMitNachfrist`,
  `rechenschaftsberichtTermin`, `veroeffentlichung`, `aufbewahrungBis`, `spendenmeldungFrist`, `wahlwerbungsberichtFrist`,
  `berufsvertretungMeldeFrist`, `meldepflichtig`, `plzPflichtig`), `AustrianLawLean/Grundlagen/Datum.lean` (`plusMonate`, `plusTage`,
  `plusJahre`, `le`, `lt`, `toTag`, `monate_laenge`, `monateUntergrenze`), `AustrianLawLean/PartG/Valorisierung.lean` (`wortlaut`,
  `betraege2022` bis `betraege2026`, `betraege`).

## Quellen

* RIS über das Gate, Fassung vom 12. 12. 2026: PartG § 4 (`NOR40270451`), § 4a (`NOR40245739`), § 5 (`NOR40245733`), § 6 (`NOR40269640`),
  § 10 (`NOR40245738`). Dieselben Dokumentnummern wie im Kopf von `PartG.Meldung`.
  * § 5 Abs 7 Satz 3 im Kopf von `MeldungFristen`: stimmt Wort für Wort.
  * § 10 Abs 3 Satz 1 im Kopf: stimmt Wort für Wort (Auslassung mit „[…]“ korrekt gesetzt).
  * Die Paraphrasen in den Docstrings („vier Wochen gerechnet ab dem Wahltag“ § 4a, „innerhalb von sechs Monaten nach dem Wahltag“ § 4 Abs 2,
    „spätestens vier Wochen nach Ablauf eines Kalenderjahres“ § 6 Abs 2 Satz 1, „über € 150,-“ und „den Betrag von € 500,- übersteigen“
    § 6 Abs 2 Satz 1 und 2, Aufbewahrung § 5 Abs 8 „gemäß § 5 Abs. 7 letzter Satz erster Fall“) entsprechen dem RIS-Text.
* ABGB § 902 (`NOR12018626`) und § 903 (`NOR12018627`), nur für die Frage der Fristberechnung (Funde 3.1, 3.2). § 902 Abs 2: „Das Ende einer nach
  Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder
  Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt“; § 903 Satz 3: „Fällt der für die Abgabe einer Erklärung oder für
  eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger
  Vereinbarung, der nächstfolgende Werktag.“
* Judikatur: `judikatur "PartG 2012 §10" --gericht Vwgh` (15 Treffer, 10 gezeigt: Ro 2023/03/0029, Ro 2021/03/0002, Ro 2021/03/0025; nach den
  Normenlisten zu § 10 Abs 1 und 5 bis 8 und zu § 6 Abs 4 alter Fassung, keiner zu § 10 Abs 3 oder zu Fristen). Die Angabe „Rechtsprechung: Keine“
  im Kopf ist damit nicht widerlegt.

## Nachgerechnet und in Ordnung

* **`frist_nachfrist_form`:** `plusMonate ⟨j+1, 9, 30⟩ k` mit `k = min 3 m ≤ 3` bleibt im Jahr `j+1` (`8 + k ≤ 11`), Monat `9 + k`, Tag
  `min 30 (tageImMonat …)` = 30, weil September bis Dezember 30 oder 31 Tage haben. Richtig, für jedes `j` und jedes `m`, ohne Hypothese.
* **`nachfrist_vor_veroeffentlichung_allgemein`:** `⟨j+1, 9+k, 30⟩` liegt streng vor `⟨j+2, 1, 1⟩`. Richtige Richtung (`lt`), Allsatz ohne
  Hypothese; er deckt die Prüfung 2020 bis 2040 in `PartG.Meldung.nachfrist_vor_veroeffentlichung` ab.
* **`vierter_monat_zu_spaet`:** `plusMonate ⟨j+1, 9, 30⟩ 4 = ⟨j+2, 1, 30⟩`, und `⟨j+2, 1, 1⟩` liegt davor. Richtige Richtung. Der Satz rechnet
  mit `plusMonate` direkt, nicht mit `rechenschaftsberichtFristMitNachfrist j 4` (das wäre wegen der Deckelung der 30. Dezember); der Docstring
  sagt das richtig („die das Gesetz nicht erlaubt“).
* **Beispiel 2027:** 30. 12. 2028, 30. 1. 2029, 1. 1. 2029 stimmen.
* **`ohne_nachfrist_keine_nachfrist`:** Mit `m = 0` sind beide Grenzen gleich, der zweite Zweig ist nie erreichbar. Richtig.
* **`termin_monoton`:** Teil 1 (nicht verspätet bei `m` ⇒ nicht verspätet bei `m' ≥ m`) braucht `h`; Teil 2 (rechtzeitig bleibt rechtzeitig)
  hängt von `m` nicht ab, der Docstring sagt das. Zusammen ergibt das Monotonie in der Ordnung verspätet < in Nachfrist < rechtzeitig, wie der
  Befund behauptet. Das Beispiel (15. 10. 2027: verspätet, in Nachfrist, in Nachfrist; Ende bei einem Monat 30. 10.) stimmt.
* **`aufbewahrungBis_allgemein`:** `plusMonate ⟨j+1, 9, 30⟩ 84`: `8 + 84 = 92`, Jahr `j+1+7 = j+8`, Monat 9, Tag 30. Richtig; die Lesart
  (30. statt 29. September) ist im Docstring und im Kopf als Lesart von `aufbewahrungBis` markiert.
* **`spendenmeldungFrist_allgemein`:** 31. Dezember plus 28 Tage ist der 28. Jänner, gleich ob Schaltjahr (der Februar wird nicht berührt).
  Hypothese `2000 ≤ k` wegen `toTag`, im Kopf unter „Nicht modelliert“ genannt. Beispiele 2027, 2029, 2101 stimmen. Zur rechtlichen Reichweite
  siehe 2.1.
* **`berufsvertretung_vor_wahlwerbungsbericht`:** `toTag w + 28 + 153 = toTag w + 181 ≤ toTag (plusMonate w 6)` nach `monate_laenge`
  (`monateUntergrenze 6 = 181`). Richtige Richtung, Hypothesen `gueltig` und `2000 ≤ w.jahr` sind im Kopf genannt. Die Nebenrechnung im Docstring
  (Wahltag mitgezählt: 27 Tage, Abstand mindestens 154) stimmt. Im Beispiel (Wahltag 29. 9. 2030) ist der Abstand vom 27. 10. 2030 zum 29. 3. 2031
  genau 153 Tage: Die Schranke ist scharf (siehe 4.3).
* **`plz_impliziert_meldepflichtig`:** Transitivität von `≤` und `<`; Richtung richtig („über“ als `<` in beiden Funktionen, wie im Wortlaut).
* **`schwellen_geordnet`:** 150/500, 150/500, 150/500, 165/540, 170/560, 180/580 Euro: überall Meldeschwelle ≤ Postleitzahlschwelle. Zur Liste
  siehe 4.2.
* **`frage_nachfrist_bis_jaenner`:** Lean beweist `∀ m`, Ende ≤ 30. 12. 2027, und Gleichheit bei `m = 3`; daraus folgt „nicht im Jänner 2028
  fällig“. Die Antwort „Nein“ trifft die Frage, die Deckelung ist als „im Modell“ gekennzeichnet.
* **`site/module.md`:** Alle sechs genannten Namen existieren in `PartG.MeldungFristen` und passen zur Beschreibung.

## Klasse 1: Falsches Recht oder falsches Ergebnis

Keine. Keine Ungleichung ist verdreht, keine Rundung betroffen.

## Klasse 2: Behauptung nicht gedeckt

### 2.1 „Die Spendenmeldung fällt für jedes Kalenderjahr ab 2000 auf den 28. Jänner“: rechtlich erst ab dem Kalenderjahr 2026

* **Dateien und Deklarationen:** `AustrianLawLean/PartG/MeldungFristen.lean`, Kopf (Absatz unter den Zitaten: „die Spendenmeldung fällt für jedes
  Kalenderjahr ab 2000 auf den 28. Jänner (`spendenmeldungFrist_allgemein`)“), Docstring `spendenmeldungFrist_allgemein` („Die Spendenmeldung nach
  § 6 Abs 2 Satz 1 PartG ist für jedes Kalenderjahr ab 2000 am 28. Jänner des Folgejahres fällig“), „Nicht modelliert“ zweiter Punkt;
  `AustrianLawLean/Fragen/ParteienMeldung.lean`, `frage_spendenmeldung_schaltjahr` („Der 28. Jänner ist in jedem Kalenderjahr ab 2000 der Stichtag“).
* **Befund:** Die Grenze 2000 kommt aus der Tageszählung (`Datum.toTag`), nicht aus dem Gesetz. Als Aussage über § 6 Abs 2 PartG ist sie falsch:
  Das PartG 2012 (BGBl. I Nr. 56/2012) gibt es erst seit 2012, und nach dem Kopf von `PartG.Meldung` („Nicht modelliert“) verlangte § 6 Abs 2 bis
  30. Juni 2025 die Meldung vier Wochen nach Ablauf eines Kalender**viertel**jahres; `spendenmeldungFrist` gilt dort ausdrücklich „nur für
  Kalenderjahre ab 2026“. Das neue Modul und die Frage widersprechen damit dem Grundmodul. Der Lean-Satz selbst ist richtig (er spricht über die
  Funktion), Docstring, Kopf und Antwort sprechen über das Gesetz.
* **Vorschlag:** Docstring: „`spendenmeldungFrist` ergibt für jedes Kalenderjahr ab 2000 (Tageszählung) den 28. Jänner des Folgejahres; als Frist
  des § 6 Abs 2 Satz 1 in der Fassung ab 1. 7. 2025 gilt das für Kalenderjahre ab 2026 (für 2025 offen, siehe `PartG.Meldung`)“. Ebenso im Kopf und
  unter „Nicht modelliert“ (die rechtliche Grenze 2026 neben die technische Grenze 2000 stellen). In der Frage: „in jedem Kalenderjahr ab 2026“.
  Wahlweise die Hypothese auf `2026 ≤ k` schärfen; die Beispiele 2026, 2028, 2100 bleiben gültig.

## Klasse 3: Fehlende Abgrenzung, ungekennzeichnete Lesart

### 3.1 Die Befunde „nie“ und „in keinem Jahr“ hängen an der fehlenden Verschiebung über freie Tage; das Beispieljahr 2027 kippt

* **Dateien und Deklarationen:** `AustrianLawLean/PartG/MeldungFristen.lean`, Befund 2 im Kopf („Der Rechnungshof kann nie so verlängern, dass die
  Frist nach der Veröffentlichung endet … für jedes Berichtsjahr“), Docstrings `nachfrist_vor_veroeffentlichung_allgemein` und
  `vierter_monat_zu_spaet` („scharf“); `AustrianLawLean/Fragen/ParteienMeldung.lean`, `frage_nachfrist_bis_jaenner` und `frage_spendenmeldung_schaltjahr`.
* **Befund:** Ob für diese Fristen eine Verschiebung über freie Tage gilt, lässt `PartG.Meldung` ausdrücklich offen („Ob für die Meldung an den
  Rechnungshof die Regel des § 33 Abs 2 AVG gilt, ist hier nicht entschieden“). Im neuen Kopf steht das nur mittelbar unter „Nicht modelliert“
  („die Berechnung ohne Verschiebung über freie Tage“), nicht bei den Befunden und nicht in den Antworten; nur `site/befunde.md` nennt es. Gerade die
  Beispiele des Pakets treffen freie Tage (nachgerechnet):
  * **Berichtsjahr 2027** (das `example` zu `frist_nachfrist_form`): Der 30. September 2028 ist ein Samstag, der 30. Dezember 2028 ein Samstag, der
    31. Dezember ein Sonntag, der 1. Jänner 2029 Neujahr. Mit einer Regel, die Samstag, Sonntag und Feiertag überspringt (wie § 33 Abs 2 AVG),
    endet die längste Nachfrist am Dienstag, 2. Jänner 2029, **nach** der Veröffentlichung am 1. Jänner 2029. Mit § 903 Satz 3 ABGB allein (nur
    Sonntag und Feiertag) bleibt es beim Samstag, 30. Dezember 2028. Dasselbe Muster wiederholt sich (30. Dezember ein Samstag: 2034, 2045).
  * **`frage_spendenmeldung_schaltjahr`:** Der 28. Jänner 2029 ist ein Sonntag. Schon nach § 903 Satz 3 ABGB (falls anwendbar) träte Montag, 29. Jänner
    2029 an seine Stelle. Die Antwort „Ja, bis 28. Jänner 2029 … der Stichtag“ steht ohne Vorbehalt.
  Der Befund „nie“ gilt also nur im Modell ohne Verschiebung, und das ist dort nicht gesagt, wo der Leser ihn liest (`AGENTS.md` 3.2: „Befunde klar
  abgrenzen“).
* **Vorschlag:** Befund 2 im Kopf: „… im Modell ohne Verschiebung über freie Tage; gälte eine Regel wie § 33 Abs 2 AVG, endete die längste Nachfrist
  für das Berichtsjahr 2027 erst am 2. Jänner 2029, nach der Veröffentlichung.“ In beiden Fragen ein Halbsatz „im Modell ohne Verschiebung über
  Samstag, Sonntag und Feiertag; der 28. Jänner 2029 ist ein Sonntag“. Als Satz in Lean wenigstens die Wochentage
  (`Datum.wochentag ⟨2028, 12, 30⟩ = 5 ∧ Datum.wochentag ⟨2029, 1, 28⟩ = 6`), besser mit `AVG.Fristen.verschiebe` und einem Kalender mit Neujahr 2029
  das Gegenbeispiel `verschiebe … (Datum.toTag ⟨2028, 12, 30⟩) = Datum.toTag ⟨2029, 1, 2⟩`. Eintrag unter `## Spannungen` ist nicht nötig (keine
  Entscheidung), aber die Frage passt zu einem Issue (Gilt § 33 Abs 2 AVG oder § 903 ABGB samt Fristenlaufhemmung für die Fristen der §§ 5 und 6 PartG?).

### 3.2 Die benannte Lesart ist die falsche: nicht die Klemmregel, sondern der Beginn der Nachfrist trägt das Ergebnis, mit einem Tag Spielraum

* **Dateien und Deklarationen:** `AustrianLawLean/PartG/MeldungFristen.lean`, Befund 1 im Kopf („Gilt unter der Lesart des Modells, dass die Frist …
  als Monatsfrist mit Klemmregel gerechnet wird“), Docstring `frist_nachfrist_form`; `AustrianLawLean/Fragen/ParteienMeldung.lean`,
  `frage_nachfrist_bis_jaenner` („also höchstens bis 30. Dezember 2027“).
* **Befund:** Der Befund sagt selbst, dass die Klemmregel nie greift; als Lesart benannt ist also etwas, das das Ergebnis nicht beeinflusst. Was das
  Ergebnis trägt, ist der Zeitpunkt, ab dem die drei Monate laufen. Das Modell rechnet ab dem 30. September (`plusMonate` auf `rechenschaftsberichtFrist`);
  das entspricht § 902 Abs 2 ABGB, wenn man als „Ereignis, mit dem der Lauf der Frist beginnt“ den Ablauf des 30. September nimmt. Das PartG ordnet
  keine Berechnung an. Lässt man die Nachfrist am 1. Oktober beginnen (erster Tag nach der Frist), endet sie nach derselben Regel am 1. Jänner, also
  am Tag der Veröffentlichung, und `nachfrist_vor_veroeffentlichung_allgemein` (strenges `lt`) gälte nicht mehr; liest man „bis zum 30. September“
  plus drei Monate als Monatsende, ist es der 31. Dezember (der Befund hält). Der Satz hat also nur einen Tag Spielraum (31. Dezember), und die
  Antwort der Frage nennt den 30. Dezember ohne Lesart.
* **Vorschlag:** In Befund 1 und im Docstring von `frist_nachfrist_form` die Lesart richtig benennen: „Lesart: die Nachfrist wird an das Ende der
  Frist (30. September) angehängt und nach § 902 Abs 2 ABGB gerechnet (Ereignis 30. September); das PartG sagt dazu nichts. Zwischen Ende der
  längsten Nachfrist und Veröffentlichung liegt nur der 31. Dezember.“ In der Antwort der Frage „im Modell höchstens bis 30. Dezember 2027“.

### 3.3 „Jede gewährte Nachfrist“ heißt im Satz „jede Zahl ganzer Monate“

* **Dateien und Deklarationen:** `AustrianLawLean/PartG/MeldungFristen.lean`, Befund 2 („für jedes Berichtsjahr und jede gewährte Nachfrist“),
  Kopf („die Deckelung bei drei Monaten ist also an der Veröffentlichung scharf“), Docstring `vierter_monat_zu_spaet`;
  `AustrianLawLean/Fragen/ParteienMeldung.lean`, `frage_nachfrist_bis_jaenner` („das gilt für jede gewährte Dauer“).
* **Befund:** `rechenschaftsberichtFristMitNachfrist` nimmt nur ganze Monate (`gewaehrteMonate : Nat`). Der Rechnungshof kann nach dem Wortlaut („von
  bis zu drei Monaten“) auch eine Nachfrist bis zu einem Tag gewähren, der kein Monatsschritt ist (etwa bis 15. November). Für solche Nachfristen
  sagt kein Satz etwas; das Ergebnis gilt zwar auch für sie, folgt aber nicht aus `∀ m : Nat`. „Scharf“ ist die Deckelung nur in Monatsschritten
  (in Tagen bleibt der 31. Dezember, siehe 3.2).
* **Vorschlag:** Einen Satz über jedes Datum innerhalb der Höchstgrenze ergänzen, etwa
  `theorem jede_nachfrist_vor_veroeffentlichung (j : Nat) (d : Datum) (h : d.le (rechenschaftsberichtFristMitNachfrist j 3) = true) : d.lt (veroeffentlichung j) = true`,
  und im Text „jede in ganzen Monaten gewährte Nachfrist“ bzw. „scharf in ganzen Monaten“ schreiben; „Nicht modelliert“ um „Nachfrist in Tagen“ ergänzen.

## Klasse 4: Prosa und Form

### 4.1 „keine Lücke zur Veröffentlichung“ lässt sich umgekehrt lesen

* **Datei:** `AustrianLawLean/PartG/MeldungFristen.lean`, Befund 2 („der Befund ist also nur, dass die Grenze des Gesetzes keine Lücke zur
  Veröffentlichung lässt“).
* „Keine Lücke“ klingt nach „Nachfrist und Veröffentlichung stoßen aneinander“; gemeint ist, dass die Höchstgrenze nie über die Veröffentlichung
  hinausreicht. **Vorschlag:** „… dass die Höchstgrenze des Gesetzes nie über die Veröffentlichung hinausreicht (dazwischen liegt im Modell der
  31. Dezember)“.

### 4.2 `schwellen_geordnet`: 2022 ist kein „bekanntes Jahr“ für diese Schwellen; der Satz läuft über eine Liste statt über `betraege`

* **Datei und Deklaration:** `AustrianLawLean/PartG/MeldungFristen.lean`, `schwellen_geordnet` und Kopf („in keinem der bekannten Jahre (Wortlaut und
  2022 bis 2026)“).
* Nach dem Docstring von `betraege2022` sind die Schwellen dort nur mit dem heutigen Wortlaut gefüllt, „für 2022 war das nicht das geltende Recht“, und
  `betraege 2022 = none`. Die Liste enthält `betraege2022` trotzdem als bekanntes Jahr. **Vorschlag:** Kopf und Docstring „Wortlaut und 2023 bis 2026“;
  die Aussage an `betraege` binden: `∀ j b, betraege j = some b → b.meldeschwelle ≤ b.plzSchwelle` (Fallunterscheidung über `j`, dann `decide`) plus
  `wortlaut.meldeschwelle ≤ wortlaut.plzSchwelle`. Dann folgt `plz_impliziert_meldepflichtig` für jedes Jahr mit verlautbarten Beträgen ohne Liste.

### 4.3 `berufsvertretung_vor_wahlwerbungsbericht`: Schranke scharf, Beispiel zeigt nur `≤`; „liegt vor dem Wahlwerbungsbericht“

* **Datei und Deklarationen:** `berufsvertretung_vor_wahlwerbungsbericht`, das folgende `example`, Kopf („die Meldung der Berufsvertretungen liegt immer
  vor dem Wahlwerbungsbericht“).
* Im Beispiel (Wahltag 29. 9. 2030) beträgt der Abstand genau 153 Tage; die Untergrenze wird also erreicht. Das `example` beweist nur `≤` über den Satz
  selbst und zeigt das nicht. Außerdem vergleicht der Satz zwei Fristenden für verschiedene Verpflichtete (gesetzliche berufliche Vertretungen, Parteien),
  nicht Meldung und Bericht. **Vorschlag:** Beispiel als Gleichung `Datum.toTag (berufsvertretungMeldeFrist ⟨2030, 9, 29⟩) + 153 = Datum.toTag
  (wahlwerbungsberichtFrist ⟨2030, 9, 29⟩)` (mit `decide`), Docstring „die Schranke 153 ist scharf (Beispiel)“; im Kopf „die Frist der Berufsvertretungen
  endet immer mindestens 153 Tage vor der Frist für den Wahlwerbungsbericht“.

### 4.4 `frage_nachfrist_bis_jaenner`: Veröffentlichungsdatum nur in der Prosa

* **Datei und Deklaration:** `AustrianLawLean/Fragen/ParteienMeldung.lean`, `frage_nachfrist_bis_jaenner`.
* Die Antwort nennt „Die Veröffentlichung erfolgt am 1. Jänner 2028 (§ 10 Abs 3 PartG)“; der Satz enthält das nicht. **Vorschlag:** Konjunktion
  `(rechenschaftsberichtFristMitNachfrist 2026 3).lt (veroeffentlichung 2026) = true ∧ veroeffentlichung 2026 = ⟨2028, 1, 1⟩` ergänzen (oder
  `nachfrist_vor_veroeffentlichung_allgemein 2026 3` verwenden).

### 4.5 Kopf: Zitate und Dokumentnummern für § 4 Abs 2, § 4a und § 6 Abs 2 fehlen; Judikaturabfrage nicht genannt

* **Datei:** `AustrianLawLean/PartG/MeldungFristen.lean`, Kopf.
* Der Kopf zitiert nur § 5 Abs 7 Satz 3 und § 10 Abs 3 Satz 1, die Sätze stützen sich aber auch auf § 4 Abs 2, § 4a und § 6 Abs 2 Satz 1 und 2
  („Fassung: wie `PartG.Meldung`“). Unter „Rechtsprechung“ steht keine eigene Abfrage für die Kernnormen dieses Moduls. **Vorschlag:** Die drei
  Dokumentnummern (`NOR40270451`, `NOR40245739`, `NOR40269640`) mit Verweis auf die Zitate in `PartG.Meldung` nennen; unter „Rechtsprechung“ die Abfrage
  `judikatur "PartG 2012 §10" --gericht Vwgh` (15 Treffer, keiner zu § 10 Abs 3 oder zu Fristen) eintragen.

### 4.6 Sätze, die nur Definitionen ausrechnen, sind nicht als solche ausgewiesen

* **Deklarationen:** `aufbewahrungBis_allgemein`, `plz_impliziert_meldepflichtig` (bloße Transitivität), auch `vierter_monat_zu_spaet` (ein `simp`).
* Die Skill-Regel verlangt, dass solche Sätze im Docstring als Entfaltung gekennzeichnet sind; im Kopf erscheint die Aufbewahrung in der Aufzählung
  der Ergebnisse. **Vorschlag:** Je ein Halbsatz „entfaltet nur die Definition (Lesart in `aufbewahrungBis`)“ bzw. „folgt aus der Ordnung der
  Schwellen“.

### 4.7 `site/befunde.md`: kein Satzname, „endet der Rechenschaftsbericht“

* **Datei:** `site/befunde.md`, Zeile „Die Nachfrist des Rechnungshofs reicht in keinem Jahr an die Veröffentlichung heran“.
* Die Nachbarzeilen nennen die tragenden Sätze in Code-Schrift, diese nicht; „endet der Rechenschaftsbericht“ meint die Frist. **Vorschlag:** „… endet die
  Frist für den Rechenschaftsbericht … (`PartG.MeldungFristen.nachfrist_vor_veroeffentlichung_allgemein`, `PartG.MeldungFristen.vierter_monat_zu_spaet`)“;
  den Vorbehalt aus 3.1 und 3.2 („ohne Verschiebung über freie Tage; Nachfrist ab dem 30. September gerechnet“) behalten bzw. ergänzen.

## Zusammenfassung

| Klasse | Anzahl | Funde |
|---|---|---|
| 1 (falsches Recht / Ergebnis) | 0 | |
| 2 (Behauptung nicht gedeckt) | 1 | 2.1 Spendenmeldung „für jedes Kalenderjahr ab 2000“: rechtlich erst ab 2026, Widerspruch zu `PartG.Meldung` |
| 3 (fehlende Abgrenzung, Lesart) | 3 | 3.1 „nie“ hängt an fehlender Verschiebung über freie Tage (Berichtsjahr 2027: 2. 1. 2029 nach der Veröffentlichung; 28. 1. 2029 ist ein Sonntag); 3.2 benannte Lesart (Klemmregel) trägt nichts, der Beginn der Nachfrist trägt alles, nur ein Tag Spielraum; 3.3 „jede Nachfrist“ nur in ganzen Monaten |
| 4 (Prosa, Form) | 7 | 4.1 „keine Lücke“; 4.2 2022 kein bekanntes Jahr, Liste statt `betraege`; 4.3 Schranke 153 scharf, Beispiel nur `≤`; 4.4 Veröffentlichungsdatum nicht im Fragesatz; 4.5 Dokumentnummern und Judikaturabfrage im Kopf; 4.6 Entfaltungssätze nicht ausgewiesen; 4.7 `site/befunde.md` ohne Satznamen |

Die zitierten Sätze von § 5 Abs 7 und § 10 Abs 3 stimmen mit dem RIS, alle Allsätze beweisen, was ihre Formeln sagen, und keine Ungleichung ist verdreht.
Die Funde betreffen die Reichweite: Was im Modell für jedes Jahr gilt, wird an mehreren Stellen als Aussage über das Gesetz formuliert, ohne die beiden
Annahmen (keine Verschiebung über freie Tage, Nachfrist ab dem 30. September) dort zu nennen.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Spendenmeldung „ab 2000“ | Kopf, Docstring von `spendenmeldungFrist_allgemein` und Frage sagen jetzt, dass die Grenze 2000 aus der Tageszählung kommt und die Jahresmeldung rechtlich erst für Kalenderjahre ab 2026 gilt (Übergangsjahr 2025 nach `PartG.Meldung`). |
| 3.1 Verschiebung über freie Tage | Befund und Docstring von `nachfrist_vor_veroeffentlichung_allgemein` nennen die Annahme; der Befund nennt das Gegenbeispiel 2027 (30. 12. 2028 Samstag, 1. 1. 2029 Feiertag). Die Frage zur Spendenmeldung rechnet jetzt mit 2032 (28. 1. 2033, ein Freitag); die Frage zur Nachfrist nennt den Wochentag (30. 12. 2027, Donnerstag). Ein Satz mit Verschiebung ist nicht hinzugefügt: Ob § 33 Abs 2 AVG oder § 903 ABGB gilt, lässt `PartG.Meldung` offen. |
| 3.2 Lesart der Nachfrist | Der erste Befund nennt jetzt die tragende Lesart (Nachfrist in ganzen Monaten an den 30. September angehängt, wie § 902 Abs 2 ABGB), der zweite den knappen Abstand; die Frage verweist darauf. |
| 3.3 nur ganze Monate | „in ganzen Monaten“ in Befund, Docstrings und Frage; neuer Punkt unter „Nicht modelliert“. Kein neuer Satz über beliebige Daten. |
| 4.1 „keine Lücke“ | umformuliert („die Höchstdauer des Gesetzes endet vor der Veröffentlichung“). |
| 4.2 `schwellen_geordnet` | Docstring und Kopf sprechen von Zeilen der Beträge und nennen, dass `Valorisierung.betraege` für 2022 nichts festlegt. Der Satz selbst bleibt. |
| 4.3 153 Tage | zweites Beispiel mit Gleichheit (genau 153 Tage); Docstring nennt, dass zwei verschiedene Pflichtige verglichen werden. |
| 4.4 Veröffentlichung in der Frage | `frage_nachfrist_bis_jaenner` beweist jetzt auch `veroeffentlichung 2026 = 1. 1. 2028`. |
| 4.5 Dokumentnummern, Judikatur | Kopf nennt § 4 `NOR40270451`, § 4a `NOR40245739`, § 6 `NOR40269640` und die Abfrage zu § 10 (vom Bearbeiter wiederholt, gleiches Ergebnis). |
| 4.6 Entfaltungen | `aufbewahrungBis_allgemein` und `plz_impliziert_meldepflichtig` als „Ausgewiesen“ markiert; `vierter_monat_zu_spaet` bleibt als Schärfe der Deckelung, Docstring sagt „in ganzen Monaten gezählt“. |
| 4.7 Startseite | Zeile in `site/befunde.md` nennt die Sätze, sagt „Frist für den Rechenschaftsbericht“ und nennt die Annahmen. |

