# Semantisches Review vom 12. Dezember 2026: Todeserklärungsgesetz 1950 und §§ 43, 44 EheG (Branch-Stand)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Prüfachsen 1 und 2, Meldekriterien, Berichtsformat) und `AGENTS.md` Abschnitt 3 (Wertungen, ehrliche Ergebnistypen,
Wortlauttreue bei Rechtssätzen, Spannungen, mutmaßliche Fehler im Gesetzestext). Den früheren Bericht zu diesem Paket
(`reviews/2026-12-12-teg-todeserklaerung.md`) habe ich erst gelesen, nachdem meine eigenen Funde feststanden; was er schon
gemeldet hat und der Branch erledigt, wiederhole ich nicht.

## Gegenstand

* `AustrianLawLean/TEG/Verschollenheit.lean`, `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `AustrianLawLean/TEG/Verfahren.lean`,
  `AustrianLawLean/EheG/Wiederverheiratung.lean` (Köpfe, alle Definitionen, Sätze und Beispiele)
* `AustrianLawLean/Fragen/Todeserklaerung.lean` (sechs Fragen), `AustrianLawLean/Faelle/Verschollen.lean` (Fall 1.15)
* Gemeinsame Dateien: `stand.json` (neue Einträge), `site/befunde.md` (Absatz „Todeserklärung“), `site/module.md` (vier
  Zeilen), `site/build.py` (zwei Einträge)
* Geprüft ist der eingecheckte Stand des Branches. Während der Prüfung lagen im Arbeitsbaum nicht eingecheckte Änderungen
  an `TEG/Todeszeitpunkt.lean`, `TEG/Verfahren.lean`, `TEG/Verschollenheit.lean`, `EheG/Wiederverheiratung.lean` und am Fall;
  sie sind nicht Gegenstand dieses Berichts (eine davon betrifft Fund 3.3).

## Werkzeuge und Quellen

* **Normtexte:** RIS-Zwischenspeicher `.ris-cache/` für §§ 1 bis 13, 18, 19, 21, 23, 24, 27a TEG (`NOR12025190` bis
  `NOR12025213`, `NOR40046955` bis `NOR40046957`), § 13 und § 18 in der Fassung bis 31. 12. 2004 (`NOR12025202`,
  `NOR12025207`), § 536 ABGB (`NOR40172820`), §§ 24, 43, 44 EheG (`NOR40112790`, `NOR12024779`, `NOR12024781`); dazu § 25
  und § 28 TEG (`NOR12025214`, `NOR12025217`) aus den abgelegten RIS-Ausgaben des Pakets. `tools/zitate.py` auf die vier
  Module: Alle Normzitate stehen wörtlich im RIS-Text; gemeldet werden nur Rechtssatz-Zitate (bekannter Fehlalarm, das
  Werkzeug prüft keine RS-Dokumente).
* **Rechtssätze:** abgelegte RIS-Ausgaben der Abfragen `TEG §1`, `§3`, `§4`, `§7`, `§9`, `§10`, `§11`, `§18`, `§21` und
  `EheG §43` (Justiz). Jedes in den Köpfen zitierte RS-Zitat habe ich dort gegen den Wortlaut gelesen; ECLI-Jahre
  verglichen.
* **Volltexte:** OGH 2 Ob 81/08p (26. 6. 2008), 7 Ob 24/15b (16. 3. 2016), 3 Ob 209/03m, 4 Ob 214/21f (25. 1. 2022),
  2 Ob 62/19k (Entscheidungstexte aus dem RIS).
* **Keine weiteren RIS-Abfragen**, kein `lake`-Lauf. Alle Rechenbeispiele (Fristgrenzen, Klemmregel, Wochentage,
  Ediktalfristen, Gegenbeispiele unten) habe ich von Hand nachgerechnet.

## Gesamturteil

* **Klasse 1: keine.** Alle Fristgrenzen stimmen in beide Richtungen: § 3 Abs 1 (`jahr + n < tag.jahr`, also ab 1. 1. des
  Jahres `y + 11` bzw. `y + 6`), der Wechsel am 80. Geburtstag, § 3 Abs 2 (Ende des Jahres des 25. Geburtstags), § 4 Abs 1
  (ab 1. 1. `e + 2`), § 4 Abs 2, § 5 Abs 1 und 2 (auch die Klemmregel 30. 11. 2025 + 3 = 28. 2. 2026, + 6 = 28. 8. 2026), § 6,
  § 7 mit RS0123934 (abgängig 14. 2. 2026, Rückkehr 15. 2. erwartet, zulässig ab 16. 2. 2027), § 18 Abs 4 (5. 1. 2026 + 42
  Tage = 16. 2. 2026; + 1 Jahr = 5. 1. 2027), § 21 Abs 3 (5. 4. 2026), § 27a Abs 2 (31. 12. 2004 / 1. 1. 2005). § 9 Abs 3
  lit a bis d ist richtig übersetzt (`y + 5` bzw. `y + 3`, 31. 12.; lit b Tag des Vermisstwerdens; lit c Ereignis, sonst
  zuerst vermisst; lit d Beginn der Lebensgefahr), § 9 Abs 4 und § 10 in `lebtVermutet` ebenso.
* **Klasse 2: zwei Funde.** Ein Rechtssatz, der § 43 Abs 2 Satz 1 EheG ausdrücklich einschränkt, fehlt, und das Modul sagt
  das Gegenteil (2.1). Ein Rechtssatz wird als Gegenposition ausgegeben, obwohl sein Wortlaut in dieselbe Richtung weist
  (2.2).
* **Klasse 3: fünf Funde**, **Klasse 4: neun Funde**.

---

## Klasse 2: Behauptung, die Gesetz oder Entscheidung nicht trägt

### 2.1 § 43 Abs 2 Satz 1 EheG gilt nach dem OGH nur nach Aufhebung der Todeserklärung; das Modul sagt „ändert nichts“

* **Datei:** `AustrianLawLean/EheG/Wiederverheiratung.lean`, `fruehereEheAufgeloest` (Docstring: „`todeserklaerungAufgehoben`
  ändert nichts“), `fruehere_ehe_bleibt_aufgeloest`, `## Befunde` („Die frühere Ehe bleibt aufgelöst, wenn nicht beide
  wussten … auch nach Aufhebung der Todeserklärung (§ 43 Abs 2)“), `## Rechtsprechung` („`EheG §43` (5 Treffer …)“, nur
  RS0056361 zitiert), `## Nicht modelliert` („Was die Todeserklärung allein (vor einer neuen Ehe) für die frühere Ehe
  bedeutet: Die §§ 43 f regeln das nicht ausdrücklich.“).
* **Quelle:** Unter denselben fünf Treffern steht OGH 3 Ob 177/49, RS0056367 (`ECLI:AT:OGH0002:1949:RS0056367`, Normen
  „EheG §43 Abs2 Satz1; EheG §104“): „Die Vorschrift des § 43 Abs 2 Satz 1 EheG gilt nur für jene Fälle, in welchen die
  Todeserklärung des ersten Ehegatten wieder aufgehoben wurde.“ Ebenfalls unter den Treffern: RS0048144
  (`ECLI:AT:OGH0002:1949:RS0048144`, Normen „ABGB §155; EheG §43; EheG §104“): „Kinder, die von der Ehegattin eines für tot
  Erklärten mehr als 302 Tage nach dem Tage geboren sind, der in der Todeserklärung als vermutlicher Todestag des Ehemannes
  festgestellt ist, gelten als unehelich, auch wenn die Mutter sich nicht wieder verehelicht hat.“
* **Tatsächlich:** Das Modell wendet „Mit der Schließung der neuen Ehe wird die frühere Ehe aufgelöst“ auf jede Lage an
  und erklärt den Parameter `todeserklaerungAufgehoben` ausdrücklich für bedeutungslos. Nach RS0056367 ist Satz 1 gerade an
  die Aufhebung gebunden. Solange die Todeserklärung besteht, beruht das Ende der früheren Ehe also nicht auf § 43 Abs 2
  Satz 1. RS0048144 deutet darauf, dass dann die Todesvermutung mit dem festgestellten Todestag maßgeblich ist
  (Folgerung des Reviewers, nicht Wortlaut des Rechtssatzes). Das Ergebnis `.ja` für eine nicht aufgehobene Todeserklärung
  kann im Ergebnis stimmen, aber nicht aus dem Grund und nicht ab dem Zeitpunkt, den Docstring, Satz und Befund nennen.
  Auch der Satz in „Nicht modelliert“, die §§ 43 f regelten die Todeserklärung allein nicht, ist wahr, verschweigt aber die
  Rechtsprechung dazu.
* **Vorschlag:** RS0056367 und RS0048144 in `## Rechtsprechung` aufnehmen. Den Docstring von `fruehereEheAufgeloest` und den
  Befund auf den Fall der aufgehobenen Todeserklärung beschränken, oder ausweisen, dass `.ja` bei nicht aufgehobener
  Todeserklärung auf der Todesvermutung (§ 9 Abs 1 TEG) beruht (Lesart). Ob daraus eine Spannung wird (Wortlaut des
  Satzes 1 ohne Einschränkung gegen den Rechtssatz, Art „Einschränkung“), sollte der Autor nach Lektüre des Wortlauts
  entscheiden. Der Fall 1.15 und `frage_wiederverheiratung` sind nicht betroffen: Dort taucht der für tot Erklärte auf, und
  die Todeserklärung wird aufgehoben.

### 2.2 RS0075687 als Gegenposition zu RS0075691 ausgegeben

* **Datei:** `AustrianLawLean/TEG/Verschollenheit.lean`, `## Spannungen`, „Kriegsverschollenheit ohne ‚ernstliche Zweifel an
  seinem Fortleben‘“, Absatz **Rechtsprechung**: „Dagegen geht OGH 1Ob421/49, RS0075687 …, von demselben Begriff aus“.
* **Quelle:** RS0075687 (1Ob421/49; 2Ob280/50): „1.) Im Fall der Kriegsverschollenheit darf bei Auslegung des
  Verschollenheitsbegriffes kein strengerer Maßstab angelegt werden, als in dem der Zeitverschollenheit. 2.) Vermißte, von
  denen nicht feststeht, daß sie in Kriegsgefangenschaft geraten sind, und über die die Suchabteilung des BMI nichts in
  Erfahrung bringen konnte, sind als verschollen anzusehen.“
* **Tatsächlich:** Der Rechtssatz verbietet nur einen *strengeren* Maßstab bei der Kriegsverschollenheit. Das ist mit
  RS0075691 („gilt nicht für Kriegsvermißte“, also ein milderer Maßstab) vereinbar, und Punkt 2 lässt fehlende Nachrichten
  genügen, wie RS0075691. Dass der OGH für § 4 die „ernstlichen Zweifel“ des § 1 Abs 1 verlangt, steht in keinem der
  beiden Rechtssätze. „Dagegen“ schreibt RS0075687 eine Position zu, die sein Wortlaut nicht hat (`AGENTS.md` 3.2,
  Wortlauttreue). Damit fehlt dem Modell, das bei § 4 die Wertung `Wertungen.verschollen` verlangt, jede
  Rechtsprechungsstütze. Das sagt die Spannung jetzt nicht.
* **Vorschlag:** „Dagegen“ streichen. Beide Rechtssätze als gleichgerichtet anführen, Punkt 2 mitzitieren, und im Absatz
  **Modell** sagen, dass sich die Lesart des Modells (Wortlaut des § 2 mit § 1 Abs 1) gegen beide Rechtssätze von 1949/50
  stellt. Zum ECLI siehe 4.1.

---

## Klasse 3: fehlende Grenze, fehlendes Beispiel, fehlende Kennzeichnung

### 3.1 Fristablauf am Tag der Todeserklärung; die Rechtsprechung prüft ihn bei Einleitung bzw. Antragstellung

* **Datei:** `AustrianLawLean/TEG/Verschollenheit.lean`, `pruefe` (ein einziger Tag `tag`), Kopf `## Rechtsprechung`
  („Gelesen sind die Rechtssätze, nicht die Entscheidungstexte“); `AustrianLawLean/Faelle/Verschollen.lean`,
  `fall_zulaessigkeit` (geprüft am Tag der Entscheidung `entscheidung`).
* **Quelle:** RS0075682 (im Kopf zitiert): „Für die **Einleitung** eines Todeserklärungsverfahrens ist nicht nur der Ablauf
  der … Fristen …“. OGH 2 Ob 81/08p (Volltext): „Da diese Frist bei Antragstellung bereits verstrichen war, musste dem
  Revisionsrekurs ein Erfolg versagt bleiben.“ OGH 7 Ob 24/15b: „Zudem sind keine Anhaltspunkte dafür ersichtlich, dass
  der Verschollene mehr als ein Jahr vor der Antragstellung seine Rückkehr beabsichtigt hätte.“ OGH 3 Ob 209/03m: „Das
  Todeserklärungsverfahren ist gemäß § 18 TEG einzuleiten, wenn das Gericht das Vorhandensein der gesetzlichen
  Erfordernisse der Todeserklärung als in ausreichender Weise dargetan erachtet.“ Dagegen der Wortlaut des § 3 Abs 1: „Die
  Todeserklärung ist zulässig, wenn … verstrichen sind“, und für das Alter „zur Zeit der Todeserklärung“.
* **Tatsächlich:** Das Modell prüft Frist und Alter an demselben Tag, im Fall am Tag der Entscheidung. Nach den drei
  Entscheidungen muss die Frist schon bei Antrag bzw. Einleitung abgelaufen sein. Beispiel mit der Bergsteigerin bei
  verneinter Lebensgefahr: Antrag am 1. 12. 2036, Entscheidung am 1. 6. 2037. `pruefe` am 1. 6. 2037 liefert `zulaessig`,
  nach den Entscheidungen fehlte die Frist bei Antragstellung. Im Fall selbst ändert sich nichts (Antrag 1. 3. 2027 nach dem
  16. 2. 2027). Die Wahl des Tages ist weder als Lesart gekennzeichnet noch als Spannung festgehalten. Der Kopfsatz, die
  Entscheidungstexte seien nicht gelesen, ist mit den Volltexten überholt.
* **Vorschlag:** Den Tag in `pruefe` als Lesart ausweisen („Frist am Tag `tag`; nach RS0075682, 2 Ob 81/08p, 7 Ob 24/15b
  muss sie schon bei Antrag bzw. Einleitung abgelaufen sein“). Besser zwei Tage trennen: Frist am Antragstag, Alter nach § 3
  Abs 1 am Tag der Todeserklärung. Wortlaut gegen Rechtsprechung als Spannung (Art „Einschränkung“) eintragen.

### 3.2 Die Lesart der 80 Jahre in § 9 Abs 3 lit a: Der Todestag springt mit dem Entscheidungstag zwei Jahre zurück

* **Datei:** `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `litAErklaerung`, `## Befunde` („Die 80 Jahre in § 9 Abs 3 lit a:
  zwei Lesarten“).
* **Quelle:** § 9 Abs 3 lit a: „das Ende des fünften Jahres oder, wenn der Verschollene das achtzigste Lebensjahr vollendet
  hätte, des dritten Jahres nach dem letzten Jahre …“ (`NOR12025198`); § 3 Abs 1 „zur Zeit der Todeserklärung“
  (`NOR12025192`).
* **Tatsächlich:** Nach der Lesart des Modells hängt der *vermutete Todestag* davon ab, an welchem Tag das Gericht
  entscheidet. Geburt 15. 6. 1946, letztes Lebenszeichen 2010: `frist3` ist am 14. 6. und am 15. 6. 2026 erfüllt (2020 <
  2026), aber `litAErklaerung ⟨1946, 6, 15⟩ ⟨2026, 6, 14⟩ 2010 = ⟨2015, 12, 31⟩` und `litAErklaerung ⟨1946, 6, 15⟩ ⟨2026, 6,
  15⟩ 2010 = ⟨2013, 12, 31⟩`. Ein Tag später entschieden, wird derselbe Mensch zwei Jahre früher, mit 67 statt 69, für tot
  vermutet, und zwar wegen eines Alters von 80, das er beim vermuteten Tod nicht hatte. Der Befund nennt als Gegengrund nur
  § 10. Dieser Sprung ist das stärkere Argument und fehlt. Auch ein Satz dazu fehlt (`litA_lesarten_verschieden` zeigt nur
  zwei Lesarten an einem Tag).
* **Vorschlag:** Einen Satz mit diesem Paar (14. 6. / 15. 6. 2026) ergänzen und den Sprung im Befund nennen. Da beide
  Lesarten Gründe haben und keine Rechtsprechung gefunden ist, die Frage nach `AGENTS.md` 4.6 als Issue stellen (vorher
  Websuche nach Lehre und Materialien zu § 9 VerschG 1939).

### 3.3 `todestag` gibt mit einem wahrscheinlichsten Zeitpunkt einen Todestag aus, auch ohne zulässige Todeserklärung

* **Datei:** `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `todestag` (erster Zweig `| some d => .fest d`), `Todestag.keiner`
  („Kein Tatbestand ist erfüllt (keine Todeserklärung)“).
* **Tatsächlich:** Der Zweig für § 9 Abs 2 wird vor jeder Prüfung der Tatbestände genommen. Gegenbeispiel aus der
  Definition: `todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .nein), .ja) (some ⟨2026, 2, 15⟩) = .fest ⟨2026, 2, 15⟩`,
  obwohl bei verneinter Lebensgefahr am 27. 4. 2027 kein Tatbestand erfüllt ist (`todestag_beispiele` liefert für dieselbe
  Lage ohne Zeitpunkt `.keiner`). Ebenso bei offener Lebensgefahr: `.fest` statt `.offen`. „Keine Todeserklärung“ erscheint
  als fester Todestag. Das widerspricht „ehrliche Ergebnistypen“ und „feststehend schlägt offen“ (`AGENTS.md` 3.2).
* **Vorschlag:** Erst prüfen, ob ein Tatbestand erfüllt oder offen ist (bzw. `pruefe`), und nur bei feststehender
  Zulässigkeit den wahrscheinlichsten Zeitpunkt nehmen. Dazu ein Beispiel für `.keiner` und `.offen` mit `some d`.

### 3.4 Die Spannung zu § 536 ABGB ist nach dem eigenen Eintrag keine

* **Datei:** `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `## Spannungen` („Gleichzeitig Verstorbene beerben einander nicht,
  obwohl § 536 Abs 2 ABGB nur das Vorversterben nennt“), `wortlautKeinErbrecht`, `wortlaut_ne_rechtsprechung_gleichzeitig`.
* **Tatsächlich:** Der Eintrag sagt selbst, dass sich aus § 536 Abs 1 ABGB („mit dem Tod des Verstorbenen“) und § 538 ABGB
  „dasselbe Ergebnis begründen“ lässt. Eine Spannung verlangt nach `AGENTS.md` Punkt 8, dass „der Wortlaut allein anders
  ausgeht als die Rechtsprechung“. Hier geht nur ein herausgeschnittener Absatz anders aus. Dazu erging RS0037876 (1967) zur
  alten Fassung des § 536, und auch 2 Ob 62/19k betrifft einen Tod im Jahr 2014, also altes Recht. Der Eintrag erscheint so
  auf der Seite „Spannungen“, und der Satzname behauptet „Wortlaut ≠ Rechtsprechung“.
* **Vorschlag:** Den Eintrag aus `## Spannungen` nehmen und als Hinweis unter `## Rechtsprechung` führen
  („RS0037876 ergänzt § 536 Abs 2; aus Abs 1 mit § 538 folgt dasselbe“). Den Satz umbenennen (etwa
  „abs2_allein_ne_rechtsprechung“) und als Vergleich nur mit Abs 2 ausweisen.

### 3.5 Verweis auf § 13 Abs. 2: Fehler-Seite und Issue fehlen; bei § 23 ist der maßgebliche Antrag offen

* **Datei:** `AustrianLawLean/TEG/Verfahren.lean`, `tegBestandAm`, `verweis23Abs2`, `verweis_13_abs2_teilweise_leer`,
  `## Befunde` („für ältere Verfahren trifft er“); `site/befunde.md` (Absatz „Todeserklärung“, letzter Satz).
* **Quelle:** § 23 Abs 1: Antrag „bei dem Gerichte, das die Todeserklärung in erster Instanz ausgesprochen hat“; § 23 Abs 2:
  „Das Gericht (§ 13 Abs. 2) entscheidet …“ (`NOR12025212`); § 27a Abs 2: neuer § 13 für „Verfahren, bei denen der
  verfahrenseinleitende Antrag nach dem 31. Dezember 2004 eingebracht worden ist“ (`NOR40046957`); alter § 13 Abs 2: „Die
  Verhandlung und Entscheidung obliegt einem Einzelrichter.“ (`NOR12025202`).
* **Tatsächlich:** (a) Ein Verweis ins Leere ist nach `AGENTS.md` 8a ein mutmaßlicher Fehler im geltenden Text. Dafür
  verlangt die Regel ein Issue und eine Seite `site/fehler/<name>.md`. Beides fehlt; der Befund steht nur auf der
  Startseite. (b) Für § 23 legt `tegBestandAm` den Bestand nach dem Tag „des verfahrenseinleitenden Antrags“ fest, ohne zu
  sagen, welcher Antrag gemeint ist. Wird 2026 die Aufhebung einer Todeserklärung von 1990 beantragt, ist nach § 23 Abs 1
  das Landesgericht zuständig, das damals entschieden hat. Gerade dort hätte die Einzelrichter-Regel noch Sinn. Ob § 27a
  Abs 2 auf den Aufhebungsantrag oder auf den ursprünglichen Antrag abstellt, sagt das Gesetz nicht ausdrücklich. Das
  Modell nimmt stillschweigend den Aufhebungsantrag.
* **Vorschlag:** Issue und Fehler-Seite anlegen (Wortlaut vorher `NOR12025202`, nachher `NOR40046955`, betroffen § 21
  Abs 2, § 23 Abs 2, über § 25 auch die Aufhebung einer Beweisführung des Todes, siehe 4.2). Im Docstring von `tegBestandAm`
  festhalten, dass bei § 23 der Aufhebungsantrag zählt (Lesart), und das Beispiel „Todeserklärung vor 2005, Aufhebung
  danach“ als offenen Punkt nennen.

---

## Klasse 4: kleinere Unschärfen

### 4.1 ECLI-Jahr von RS0075687

`AustrianLawLean/TEG/Verschollenheit.lean`, `## Spannungen`: `ECLI:AT:OGH0002:1950:RS0075687`. Im RIS steht
`ECLI:AT:OGH0002:1949:RS0075687` (erste Entscheidung 1Ob421/49). Alle anderen ECLI-Jahre in den vier Modulen stimmen.

### 4.2 Weitere Verweise auf geänderte Stellen

`AustrianLawLean/TEG/Verfahren.lean`: § 25 TEG erklärt die §§ 23 und 24 für die Beweisführung des Todes „sinngemäß“
anwendbar (`NOR12025214`) und übernimmt damit den Verweis auf § 13 Abs. 2. § 28 Abs 1 verweist auf die „Einschaltung des
Edikts (§ 18 Abs. 3) in die für amtliche Kundmachungen bestimmte Zeitung“ (`NOR12025217`). Seit 2005 kennt § 18 Abs 3 nur
die Ediktsdatei (Übergangsrecht § 27a Abs 3). Beides gehört in die Verweisprüfung oder unter „Nicht modelliert“ (§ 28 ist
dort als Übergangsrecht genannt, der Verweis nicht).

### 4.3 § 1 Abs 2 TEG weder modelliert noch als nicht modelliert genannt

`AustrianLawLean/TEG/Verschollenheit.lean`, `Wertungen.verschollen` (nur § 1 Abs 1), `## Nicht modelliert`. § 1 Abs 2
(„Verschollen ist nicht, wessen Tod nach den Umständen nicht zweifelhaft ist.“) ist zitiert, kommt im Modell aber nicht vor.
Entweder in die Wertung aufnehmen (Docstring) oder unter „Nicht modelliert“ nennen, mit Hinweis auf § 21 (Beweisführung
des Todes).

### 4.4 Konkurrenz der Tatbestände: RS0075723 und RS0075747 übersehen

`AustrianLawLean/TEG/Todeszeitpunkt.lean`, `## Rechtsprechung` (RS0075723 „Bestätigt den Wortlaut des § 9 Abs 3 lit d“),
`konkurrenz_offen`, `## Nicht modelliert`. RS0075723 stammt teils aus denselben Entscheidungen wie RS0087603 (6Ob27/61,
6Ob25/61, 6Ob130/61). Sein Beispiel betrifft KZ-Opfer, bei denen die Frist des § 3 längst abgelaufen war, und setzt als
Todestag den Beginn der Lebensgefahr fest („nicht der 08.05.1945, sondern der Zeitpunkt der Einlieferung im Jahre
1942“). Er gehört damit zur Konkurrenzfrage, nicht bloß zur Bestätigung des Wortlauts. RS0075747 (2R250/19, zum alten § 24
ABGB): „Beim Zutreffen mehrerer der im § 24 ABGB aufgestellten Voraussetzungen ist als vermuteter Todestag derjenige
anzunehmen, an welchem die Vermutung des Todes zuerst gegeben war.“ Beide sprechen nicht gegen den Ausgang `offen`, gehören
aber in den Befund zur Konkurrenz und in ein Issue zur Frage, welcher Tatbestand den Todestag bestimmt.

### 4.5 „Gleichmäßig ungewiss“ gegen „hohe Wahrscheinlichkeit“

`AustrianLawLean/TEG/Verschollenheit.lean`, `Wertungen.verschollen`, `## Rechtsprechung`. RS0075677 (3Ob209/61): „Es kommt
darauf an, ob Leben und Tod des Vermißten für einen denkenden Menschen gleichmäßig ungewiß sind“. RS0075682 und 4 Ob 214/21f
verlangen „eine hohe Wahrscheinlichkeit für ihr Ableben“; eine gleich große Wahrscheinlichkeit genüge nicht. 4 Ob 214/21f
grenzt 3 Ob 209/61 ausdrücklich ab (dort machte eine Gefahrenlage den Tod „wahrscheinlicher … als dessen Fortleben“). Die
Wertung ist richtig als Parameter modelliert. Der Maßstab der Rechtsprechung, mit dieser Abgrenzung, gehört in den Docstring
oder als Spannung (Art „Gerichte“) in den Kopf.

### 4.6 Wie eine widerlegte Todesvermutung eingegeben wird

`AustrianLawLean/TEG/Todeszeitpunkt.lean`, `reihenfolge`, `rs0075748_todestage_gehen_vor` („auch gegen einen behaupteten
anderen Beweis“). Das Feld heißt `bewiesen`, wird aber bei zwei verschiedenen Tagen nicht gelesen. Nach 2 Ob 62/19k fällt der
volle Beweis weg, „wenn (positiv) bewiesen wird, dass der in der Sterbeurkunde genannte Zeitpunkt nicht zutrifft“. Wird kein
anderer Zeitpunkt bewiesen, greift § 11. Im Modell geschieht das nur, wenn der Aufrufer den Tag weglässt (`none`), wie es
`fall_auftauchen` tut. Der Docstring von `reihenfolge` sollte das sagen (Widerlegung nach RS0075752 bzw. § 292 Abs 2 ZPO:
Tag als `none` eingeben). Sonst liest sich „entscheiden sie“ als unwiderlegbar.

### 4.7 Neuer Ergebnistyp `Todestag` ohne `Verfeinerbar`-Instanz und Monotonie-Satz

`AustrianLawLean/TEG/Todeszeitpunkt.lean`, `Todestag`, `todestag`. `AGENTS.md` 3.2 (Schnittstelle für Offen-Ausgänge)
verlangt für neue Fach-Ergebnistypen mit offenem Ausgang eine Instanz `Verfeinerbar` und einen Satz `… : Monoton …`. Beides
fehlt. Exaktheit gilt nicht, weil `offen` auch die ungeklärte Konkurrenz meint; das sollte der Docstring sagen.

### 4.8 Antragslegitimation nicht genannt

`AustrianLawLean/TEG/Verfahren.lean`, `## Nicht modelliert`. Nach 3 Ob 209/03m hat das Antragsrecht „nur der, auf dessen
Rechte und Pflichten der Tod des Verschollenen Einfluss übt“. Das Modell setzt einen berechtigten Antrag voraus (im Fall der
Ehemann), ohne es zu sagen. Eine Zeile unter „Nicht modelliert“ genügt.

### 4.9 Startseite: § 7 ohne § 1

`site/befunde.md`, Absatz „Todeserklärung“: „kann nach § 7 TEG ein Jahr nach dem Ende der Lebensgefahr für tot erklärt
werden, wenn das Gericht eine Lebensgefahr bejaht“. Es fehlt die zweite Wertung, die Verschollenheit (ernstliche Zweifel am
Fortleben, § 1 Abs 1), die `fall_zulaessigkeit` voraussetzt („Lebensgefahr und Verschollenheit bejaht“). „… und ernstliche
Zweifel an ihrem Fortleben bejaht“ ergänzen.

---

## Ohne Befund geprüft

* **§ 9 TEG:** lit a bis d, Abs 2 vor Abs 3 (RS0075686), Abs 4 (Tagesende) und die Ausgabe `none` für einen nach § 8
  ausgeschlossenen Tatbestand (`ausgeschlossen_kein_todestag`) stimmen mit dem Wortlaut überein. `litA_vor_todeserklaerung`
  sagt in Worten, was der Satz beweist. Die Lesart der 80 Jahre ist gekennzeichnet (zu ihrer Begründung 3.2).
  `litA_lesarten_verschieden` (Ende 2023 gegen Ende 2025) und die Bemerkung zur Vergleichslesart („jeweils andere“) habe ich
  nachgerechnet.
* **§ 10:** `lebtVermutet` bis einschließlich Todestag, mit § 9 Abs 4 und RS0075755 („bis zu dem … bezeichneten Tag“)
  vereinbar. Die Lücke vor der Todeserklärung ist offen benannt.
* **§ 11 und § 536 ABGB:** `nachParagraph11`, `ueberlebt` (notwendige, nicht hinreichende Bedingung, so ausgewiesen),
  `nie_beide_erben`, `erbe_stirbt_vorher_kein_erbrecht` (beide Richtungen), `frage_lawine` (15. 2. nach 14. 2.: A überlebt B).
  RS0075748, RS0132994 und RS0037876 sind wörtlich zitiert. Die tagesgenaue Vereinfachung gegenüber 2 Ob 62/19k (dort
  9:31 Uhr und 10:50 Uhr am selben Tag) ist benannt und über die Eingabe `bewiesen` gelöst.
* **§ 13 Abs. 2:** Der Befund selbst stimmt. Der geltende § 13 (`NOR40046955`) hat keine Absätze; § 21 Abs 2 und § 23 Abs 2
  stehen unverändert seit 1951. Das Übergangsrecht (§ 27a Abs 2) ist vor dem Befund geprüft, wie `AGENTS.md` 3.4 verlangt.
  Die Grenze 31. 12. 2004 / 1. 1. 2005 ist beidseitig belegt. Zu den Lücken siehe 3.5 und 4.2.
* **§ 18 Abs 4 und § 21 Abs 3:** Die sechs Wochen sind als 42 Tage ab dem Tag nach der Aufnahme gerechnet (Ende frühestens
  am gleichen Wochentag sechs Wochen später). Die Höchstfrist ist mit Wertung, „feststehend schlägt offen“ ist bewiesen
  (`sechs_wochen_fehlen_unzulaessig`). `ediktalfrist21_strenger` stimmt (drei Monate mindestens 89 Tage > 42). Fall: 8. 3. bis
  26. 4. 2027 sind genau sieben Wochen (§ 18 eingehalten, § 21 nicht). Der Befund zur Herkunft der sechs Wochen ist jetzt
  richtig (`NOR12025207`: schon vor 2005 „mindestens sechs Wochen“).
* **§ 12:** Die Klammerung „A oder (B und C)“ ist als Lesart gekennzeichnet, das Gegenbeispiel stimmt. Z 3 ist eine Wertung
  mit sichtbarer Voreinstellung `.offen`, `gerichtsbarkeit_monoton_exakt` handelt von `gerichtsbarkeit`.
* **§§ 43, 44 EheG:** `neueEhe` („beide“ wissen), `aufhebungBegehrbar` (nur das Wissen des früheren Ehegatten),
  `neueEheNachAufhebungMoeglich` (zu Lebzeiten nur mit ihm) entsprechen dem Wortlaut. `wissen_tabelle` deckt alle vier
  Belegungen. Der Offen-Ausgang bei beiderseitigem Wissen ist als Lesart gekennzeichnet. Zu § 43 Abs 2 siehe 2.1.
* **Rechtssätze:** Alle in den Köpfen wörtlich zitierten Rechtssätze (RS0075682, RS0075678, RS0075700, RS0087603, RS0123934,
  RS0075717, RS0123932, RS0075681, RS0130756, RS0075691, RS0075748, RS0132994, RS0075752, RS0037876, RS0075755, RS0008116,
  RS0075723, RS0075686, RS0068459, RS0077025, RS0007491, RS0075785, RS0075787, RS0056361) stehen so im RIS. RS0123934 wird
  als Anwendung, nicht als Wortlaut ausgegeben. Die Volltexte von 2 Ob 81/08p und 7 Ob 24/15b tragen die Rechtssätze, die das
  Modul ihnen zuschreibt (RS0075717, RS0123932, RS0123934, RS0130756).
* **Kernlogik:** keine `Bool := true/false`-Voreinstellung in neuen Strukturen, keine stille Projektion einer Wertung auf
  `Bool` (die Filter in `todestag` fangen `offen` vorher ab). Die Fristen werden vor den Wertungen ausgewertet
  (`frist_fehlt_unzulaessig`), `pruefe_monoton_exakt` und `pruefe_spaeter_zulaessig` sagen, was ihre Docstrings sagen.
* **Fragen:** Alle sechs Antworten stimmen mit den Sätzen überein und verwenden die Fachbegriffe des Gesetzes.
* **`stand.json`, `site/module.md`, `site/build.py`:** Dokumentnummern und historische Fassungen stimmen. Der Schlüssel
  `"Todeserklaerung"` in `FRAGEN_GRUPPE` trifft den Dateinamen, `TEG` steht in `THEMA_GESETZ`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

Jeder Fund ist gegen das RIS geprüft (Rechtssätze RS0056367, RS0048144, RS0075687, RS0075691 im Wortlaut abgerufen).

| Fund | Was geschehen ist |
|---|---|
| 2.1 | Bestätigt und behoben: `EheG/Wiederverheiratung.lean` zitiert RS0056367 und RS0048144; `fruehereEheAufgeloest` liest `todeserklaerungAufgehoben`: Lebt der für tot Erklärte und ist die Todeserklärung nicht aufgehoben, ist das Ergebnis `offen` (Vermutung des § 9 Abs 1 TEG, nicht modelliert). `fruehere_ehe_bleibt_aufgeloest`, Befund und Docstring sind angepasst. Frage und Fall nehmen die aufgehobene Todeserklärung und bleiben gleich. |
| 2.2 | Bestätigt und behoben: RS0075687 steht jetzt als gleichgerichtet in der Spannung, mit beiden Sätzen; das Modell sagt, dass keine Entscheidung gefunden wurde, die bei § 4 ernstliche Zweifel verlangt. ECLI-Jahr 1949 (4.1) berichtigt. |
| 3.1 | Behoben: Lesart im Kopf von `TEG/Verschollenheit.lean`: `pruefe` prüft am angegebenen Tag; für die Einleitung (RS0075682, 2Ob81/08p) ist deren Tag anzugeben; dank `pruefe_spaeter_zulaessig` bleibt eine dann zulässige Todeserklärung zulässig. |
| 3.2 | Behoben: neuer Satz `litA_sprung_am_achtzigsten` (Geburt 15. 6. 1946, letztes Lebenszeichen 2010: Ende 2015 gegen Ende 2013) und ein Satz im Befund. Als offene Frage im Text des Beitrags genannt. |
| 3.3 | Behoben (siehe Lean-Review 2.1): `todestag` prüft zuerst `pruefe`. |
| 3.4 | Nicht geändert: Der Eintrag vergleicht ausdrücklich nur den Wortlaut des Abs 2 und sagt selbst, dass Abs 1 mit § 538 dasselbe Ergebnis begründen kann; als Art „Ergänzung“ bleibt er stehen. |
| 3.5 | (a) Kein Issue und keine Fehler-Seite: Das Issue legt der Maintainer an; der Fund steht im Text des Beitrags unter „Offene Fragen“. (b) Behoben: Docstring von `tegBestandAm` nennt den Aufhebungsantrag als Lesart und den Fall vor 2005 als offen. |
| 4.1 | Behoben. |
| 4.2 | Behoben: §§ 25 und 28 Abs 1 unter „Nicht modelliert“ in `TEG/Verfahren.lean`. |
| 4.3 | Behoben: § 1 Abs 2 unter „Nicht modelliert“ in `TEG/Verschollenheit.lean` (Teil der Wertung). |
| 4.4 | Nicht geändert: RS0075723 und RS0075747 stützen den Ausgang `offen` nicht und widersprechen ihm nicht; RS0075747 betrifft § 24 ABGB alt. Als offene Frage im Text des Beitrags genannt. |
| 4.5 | Behoben: Maßstab (RS0075682, 4Ob214/21f „genau so wahrscheinlich“) unter „Nicht modelliert“ beim § 1 genannt. |
| 4.6 | Behoben: Docstring von `reihenfolge`. |
| 4.7 | Behoben: `Verfeinerbar Todestag`, `todestag_monoton`. |
| 4.8 | Behoben: Antragslegitimation (3Ob209/03m) unter „Nicht modelliert“ in `TEG/Verfahren.lean`. |
| 4.9 | Behoben in `site/befunde.md`. |
