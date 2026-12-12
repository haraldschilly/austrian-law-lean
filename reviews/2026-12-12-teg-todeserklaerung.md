# Review: Todeserklärung (TEG §§ 1 bis 27a, § 536 ABGB, §§ 43, 44 EheG)

Datum: 12. 12. 2026. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig vom Autor.

Geprüft: `AustrianLawLean/TEG/Verschollenheit.lean`, `AustrianLawLean/TEG/Todeszeitpunkt.lean`,
`AustrianLawLean/TEG/Verfahren.lean`, `AustrianLawLean/EheG/Wiederverheiratung.lean`,
`AustrianLawLean/Fragen/Todeserklaerung.lean`, `AustrianLawLean/Faelle/Verschollen.lean`, dazu die Integration
(`stand.json`, `site/module.md`, `site/befunde.md`, `site/build.py`).

Quellen: Die abgelegten RIS-Ausgaben (Normen §§ 0 bis 29 TEG, § 536 ABGB, §§ 43, 44 EheG; Rechtssätze zu TEG §§ 1, 3,
4, 7, 9, 11, 18, 21 und EheG § 43) habe ich gelesen. Über das Gate selbst nachgelesen: § 9 TEG (geltend), § 18 TEG in
der Fassung vom 1. 6. 2004 (`NOR12025207`), § 43 EheG, § 24 EheG (`NOR40112790`), § 538 ABGB (`NOR40172823`) und
die Judikatur zu `TEG §10` (Justiz, sechs Rechtssätze). Die Stichproben stimmen mit den abgelegten Ausgaben überein.
Dazu habe ich eine Testdatei unter `/tmp` mit sechs `decide`-Gegenbeispielen gebaut (alle grün; sie stehen unten bei
den Funden).

## Ergebnis in Kürze

* Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung): **keine**. Ich habe alle Fristgrenzen in beide Richtungen
  nachgerechnet (§ 3 mit Jahresende, 80. Geburtstag, § 3 Abs 2, § 4 Abs 1 und 2, § 5 Abs 1 und 2 samt Klemmregel, § 6,
  § 7 mit RS0123934, § 18 Abs 4, § 21 Abs 3, § 27a Abs 2). Sie stimmen mit den Docstrings überein, auch die
  Wochentage (10. 3. 2024 Sonntag, 5. 1. 2026 Montag, 14. 2. 2026 Samstag).
* Klasse 2: **zwei** Funde (der Fall widerspricht seinem eigenen Sachverhalt; falscher Befund zur Herkunft der sechs Wochen).
* Klasse 3: **fünf** Funde.
* Klasse 4: **zwölf** Funde.

Die Normzitate in den Dateiköpfen sind wörtlich (Auslassungen mit „[…]“ markiert). Die Rechtssätze sind richtig
zitiert und zugeordnet, bis auf zwei falsche ECLI-Jahre (Klasse 4) und eine zu weit reichende Berufung auf RS0075700
(Klasse 3).

---

## Klasse 2: direkte sachliche Widersprüche

### 2.1 Fall 1.15: „erwirbt kein Erbrecht“, obwohl die Bergsteigerin nach dem Sachverhalt lebt

* **Datei:** `AustrianLawLean/Faelle/Verschollen.lean`, Sachverhalt Z. 17 bis 18, „Was der Fall zeigt“ Z. 34 bis 39,
  `fall_erbe_haengt_an_wertung` (Z. 92 bis 99); ebenso `site/befunde.md` Z. 310.
* **Behauptung:** „Die Bergsteigerin hat die Mutter dann nicht überlebt und erwirbt kein Erbrecht (§ 536 Abs 2 ABGB).“
  Dazu „Dieselbe Wertung, die über die Frist entscheidet, entscheidet so auch über den Erbgang“ und auf der Startseite
  „entscheidet die Wertung … so auch, ob die Verschollene ihre … Mutter beerbt“.
* **Tatsächlich:** Nach dem Sachverhalt „taucht die Bergsteigerin [2029] lebend auf“. Sie hat die Mutter (gestorben am
  1. 3. 2026) also tatsächlich überlebt. Die Todeserklärung begründet nur eine *Vermutung* (§ 9 Abs 1 TEG: „begründet
  die Vermutung“). Diese ist widerlegbar (OGH RS0075752, `ECLI:AT:OGH0002:1954:RS0075752`: „Die Vermutung des Todes
  oder des Todestages kann durch Gegenbeweis im Einzelrechtsstreit … widerlegt werden“) und nach §§ 23, 24 TEG
  aufzuheben. Nach § 536 Abs 1 ABGB erwarb sie das Erbrecht mit dem Tod der Mutter. Die Lean-Sätze rechnen nur
  `erbtVon` auf dem *vermuteten* Todestag. Die Prosa liest das als endgültige Antwort auf die Frage des Falls
  („erbt die Bergsteigerin nach ihrer Mutter“) und widerspricht damit dem Sachverhalt. Dass Aufhebung und
  Rückgabe unter „Nicht modelliert“ stehen, heilt die falsche Aussage nicht.
* **Vorschlag:** Entweder das Auftauchen aus dem Sachverhalt nehmen (dann passt die Aussage für die Vermutung) oder die
  Aussage auf „solange die Todeserklärung besteht, wird vermutet …“ beschränken und ausdrücklich sagen, dass die
  Vermutung mit dem Auftauchen widerlegt ist. Dasselbe gilt für den Startseiten-Befund.

### 2.2 Verfahren: „Die sechs Wochen des § 18 stammen aus BGBl. I Nr. 112/2003“: falsch

* **Datei:** `AustrianLawLean/TEG/Verfahren.lean`, `## Befunde` Z. 66 bis 70 (zu `ediktalfrist21_strenger`,
  `ediktalfrist_vergleich`).
* **Behauptung:** „Die sechs Wochen des § 18 stammen aus BGBl. I Nr. 112/2003; § 21 Abs 3 behielt die drei Monate.“
* **Tatsächlich:** § 18 Abs 4 in der Fassung vor 2005 (`NOR12025207`, über das Gate mit `--datum 2004-06-01`
  nachgelesen) lautet schon: „… daß nach der Einschaltung des Edikts in die amtliche Zeitung oder, … nach dem Anschlag
  des Edikts an der Gerichtstafel mindestens sechs Wochen und, wenn nicht besondere Gründe vorliegen, höchstens ein
  Jahr verstreichen muß“. Die Novelle 2003 hat nur das Ereignis geändert, mit dem die Frist beginnt (Ediktsdatei
  statt Zeitung bzw. Gerichtstafel). Die sechs Wochen und die drei Monate standen schon immer nebeneinander.
* **Vorschlag:** Den Satz streichen oder richtigstellen. Der Satz und das Beispiel selbst bleiben richtig.

---

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 Todestag nach freier Wahl des Tatbestands, trotz RS0075700 und § 8

* **Datei:** `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `ersatzzeitpunkt` (Z. 126 bis 133), `todeszeitpunkt`
  (Z. 135 bis 141), `todeszeitpunkt_beispiele` (Z. 176 bis 184); `AustrianLawLean/TEG/Verschollenheit.lean`, Kopf
  Z. 60 bis 67 und `anwendbar` (Z. 300 bis 302).
* **Behauptung:** Kopf von `Verschollenheit`: „Das Modell prüft alle anwendbaren Tatbestände (`anwendbar`) und kennt keine
  Wahl des Antragstellers“. Der Docstring von `anwendbar` sagt sogar „§ 3 immer (RS0075700: kein Wahlrecht des
  Antragstellers)“.
* **Tatsächlich:** `todeszeitpunkt` nimmt den Tatbestand `tb` als freie Eingabe und prüft weder `anwendbar` noch die
  Wertungen. Bei einem Tatbestand, der nach § 8 ausgeschlossen ist, kommt so ein Todestag heraus statt `none`, und
  bei bejahter Lebensgefahr kann der Aufrufer zwischen dem Todestag nach § 3 und dem nach § 7 wählen. Das ist genau
  die Wahl, die RS0075700 verneint. Der Rechtssatz und die Massenentscheidungen von 1960/61 (RS0075723, „Abweichung von
  der bisherigen Praxis“) drehen sich gerade um die Festsetzung des Todestags. RS0087603 nennt ausdrücklich die „Wahl
  der anzuwendenden gesetzlichen Bestimmungen für die Todeserklärung, demnach auch der Feststellung des Todestages
  (§ 9 leg cit)“. Gegenbeispiele (grün mit `decide`):
  * `anwendbar matroseImKrieg .see = false`, aber `todeszeitpunkt matroseImKrieg ⟨2026, 6, 1⟩ .see none = some ⟨2025, 5, 3⟩`.
  * `pruefe bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .ja), .ja) = .zulaessig`, und für denselben Tag liefert
    `todeszeitpunkt … .allgemein none` Ende 2031, `… .gefahr none` den 14. 2. 2026.
  Außerdem ist der Docstring von `anwendbar` falsch zugeschrieben: RS0075700 sagt nicht, dass § 3 immer anwendbar ist.
  Der Kopf gibt das selbst zu („wie die Konkurrenz … aufzulösen ist, sagt der Rechtssatz nicht“). Dass § 3 neben
  §§ 4 bis 7 bleibt, ist Lesart des Modells nach § 2.
* **Vorschlag:** In `anwendbar` „§ 3 immer (Lesart nach § 2; RS0075700 verbietet nur die Wahl)“ schreiben.
  `todeszeitpunkt` sollte `none` liefern, wenn `anwendbar l tb = false`. Unter „Nicht modelliert“ gehört, welcher
  Tatbestand bei bejahter Lebensgefahr den Todestag bestimmt (offene Frage, Kandidat für ein Issue). Die Formulierung
  im Fall („Wäre sie dagegen nach § 3 … für tot erklärt worden“) passt nur, wenn die Lebensgefahr verneint ist. Der
  Satz `fall_erbe_haengt_an_wertung` verknüpft die Wertung aber gar nicht mit dem Tatbestand (siehe 3.2).

### 3.2 „Dieselbe Wertung … entscheidet so auch über den Erbgang“: nicht im Satz

* **Datei:** `AustrianLawLean/Faelle/Verschollen.lean`, Z. 34 bis 39 und `fall_erbe_haengt_an_wertung` (Z. 92 bis 99);
  `site/befunde.md` Z. 310.
* **Behauptung:** Die Wertung „Lebensgefahr“ entscheidet über den Erbgang.
* **Tatsächlich:** Der Satz rechnet zwei Todestage, deren Tatbestand (`.gefahr` bzw. `.allgemein`) der Satz selbst
  festlegt. Die Wertung `Wertungen.lebensgefahr` kommt in ihm nicht vor. Eine Funktion „Wertungen ↦ Todestag ↦ Erbe“
  gibt es nicht. Die Verknüpfung ist Prosa. Dazu kommen 2.1 und 3.3: Auch mit Verknüpfung gälte sie nur für die
  Vermutung und nur für die Voraussetzung des Überlebens.
* **Vorschlag:** Entweder eine Funktion bauen, die aus `Wertungen` den maßgeblichen Tatbestand wählt (mit `offen` als
  Ausgang), und den Satz darüber führen, oder die Prosa auf „bei bejahter Lebensgefahr wäre … festzustellen, bei
  verneinter …“ zurücknehmen.

### 3.3 `erbtVon = true` heißt nur „hat überlebt“, die Prosa sagt „erbt“

* **Datei:** `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `erbtVon` (Z. 226 bis 227), `erbe_stirbt_vorher_kein_erbrecht`
  (Z. 267 bis 274), `erbe_beispiele` (Z. 276 bis 284), `## Befunde` Z. 89 bis 91; `AustrianLawLean/Fragen/Todeserklaerung.lean`
  `frage_lawine` (Z. 57 bis 60); Fall Z. 37 bis 38.
* **Behauptung:** Der Docstring von `erbtVon` sagt richtig „A beerbt B **nur, wenn** A den B überlebt hat“ (notwendige
  Bedingung). Satz, Befund, Frage und Fall machen daraus eine hinreichende: „liegt `a` nach `b`, erbt er“, „derselbe
  Verschollene erbt, wenn der Erblasser früher starb“, „Steht dagegen fest, dass einer am Vortag des anderen starb,
  erbt der andere“, „Dann hätte sie die Mutter überlebt und geerbt“.
* **Tatsächlich:** `erbtVon` prüft nur die Reihenfolge der Tode. Ob jemand erbt, hängt zusätzlich an Berufungsgrund
  (Testament, gesetzliche Erbfolge), Erbfähigkeit (§ 538 ABGB: „Erbfähig ist, wer rechtsfähig und erbwürdig ist“),
  Erbverzicht usw. Ein Ehegatte, der durch Testament übergangen ist, „erbt“ trotz Überlebens nicht (höchstens ein
  Pflichtteil).
* **Vorschlag:** In `ueberlebt` oder `ueberlebensbedingungErfuellt` umbenennen, oder die Prosa überall auf „erfüllt die
  Voraussetzung des § 536 Abs 2 (Überleben); ob er erbt, hängt am Berufungsgrund“ ändern.

### 3.4 § 43 Abs 2 EheG „gleich, wer was wusste“: Wortlautlesart ohne Kennzeichnung, im Widerspruch zum eigenen Kopf

* **Datei:** `AustrianLawLean/EheG/Wiederverheiratung.lean`, `fruehereEheAufgeloest` (Z. 89 bis 91),
  `fruehere_ehe_bleibt_aufgeloest` (Z. 125 bis 127), `## Befunde` Z. 33 bis 34, `## Nicht modelliert` Z. 43 bis 44.
* **Behauptung:** Die frühere Ehe bleibt „für jede Lage, auch nach Aufhebung der Todeserklärung und gleich, wer was
  wusste“, aufgelöst (konstant `true`).
* **Tatsächlich:** Der Wortlaut des Abs 2 hat keine Ausnahme. Die Systematik spricht aber dagegen, dass die frühere
  Ehe auch dann aufgelöst wird, wenn beide Ehegatten der neuen Ehe das Überleben kannten. § 43 Abs 1 nimmt diesen
  Fall ausdrücklich vom Schutz aus („es sei denn, daß beide Ehegatten bei der Eheschließung wissen …“). Die Nichtigkeit
  wegen Doppelehe setzt nach § 24 EheG voraus, dass ein Teil „zur Zeit ihrer Schließung mit einer dritten Person in
  gültiger Ehe … lebte“ (`NOR40112790`). Löste die neue Ehe die alte auch bei beiderseitigem Wissen auf, liefe die
  Ausnahme in Abs 1 leer. Der eigene Abschnitt „Nicht modelliert“ setzt genau diese Nichtigkeit voraus („Die
  Nichtigkeit der neuen Ehe nach den allgemeinen Regeln (Doppelehe), wenn beide wussten“). Das verträgt sich nicht
  mit `fruehereEheAufgeloest ⟨_, true, true, true⟩ _ = true` (Gegenbeispiel grün mit `decide`). Rechtsprechung zum
  bösgläubigen Fall habe ich im RIS nicht gesucht. RS0103313 (BGH 1953) betrifft die Strafbarkeit, nicht die
  Auflösung.
* **Vorschlag:** Den Befund auf „wenn nicht beide wussten“ beschränken oder für den Fall beiderseitigen Wissens
  `offen` bzw. einen eigenen Ausgang vorsehen und den Unterschied zwischen Wortlaut und Systematik als Spannung oder
  Lesart festhalten (mit Websuche nach Lehre und Judikatur zum bösgläubigen Fall, vor einem Issue).

### 3.5 Gleicher Todestag schlägt eine bewiesene Reihenfolge; § 9 Abs 4 auf Sterbeurkunden übertragen

* **Datei:** `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `ausTodestagen` (Z. 210 bis 214), `reihenfolge` (Z. 220 bis 224).
* **Behauptung:** Docstring: „am selben Tag ist nach § 9 Abs 4 für beide das Ende des Tages maßgeblich, also derselbe
  Zeitpunkt“, ausdrücklich auch für Sterbeurkunden (RS0132994).
* **Tatsächlich:** § 9 Abs 4 gilt nur, wenn „die Todeszeit nur dem Tage nach festgestellt“ ist, also für den Beschluss
  über die Todeserklärung. Eine Sterbeurkunde mit Uhrzeit beweist nach RS0132994 die Zeitpunkte voll, und zwei Tode
  am selben Tag können dann eine Reihenfolge haben. Im Modell wird auch eine ausdrücklich bewiesene Reihenfolge
  verworfen: `reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) (some .aUeberlebtB) = .gleichzeitig` (grün). Daraus
  folgt „keiner erbt“. Ein Ergebnis „gleichzeitig“ gegen einen vorhandenen Beweis ist kein ehrlicher Ausgang.
  „Nicht modelliert“ nennt nur, dass Uhrzeiten fehlen, nicht dass ein eingegebener Beweis überstimmt wird.
* **Vorschlag:** Am selben Tag `nachParagraph11 bewiesen` verwenden (oder einen Ausgang „Reihenfolge innerhalb des Tages
  offen“), und § 9 Abs 4 nur für Todeserklärungen anführen.

---

## Klasse 4: kleinere Unschärfen

### 4.1 Falsche ECLI-Jahre

* `AustrianLawLean/TEG/Todeszeitpunkt.lean` Z. 44: RS0075755 hat `ECLI:AT:OGH0002:1952:RS0075755` (abgelegte Ausgabe und
  Gate, `TEG §10`), nicht `…:1951:…`.
* `AustrianLawLean/TEG/Todeszeitpunkt.lean` Z. 47: RS0075723 hat `ECLI:AT:OGH0002:1960:RS0075723`, nicht `…:1961:…`.

### 4.2 `site/build.py`: Der Eintrag in `FRAGEN_GRUPPE` greift nicht

* `site/build.py` Z. 820: Schlüssel `"Todeserklärung und Verschollenheit"`. `fragen_seiten` sucht aber mit dem
  Dateinamen (`seite_fuer(datei.stem, …)`, also `"Todeserklaerung"`), vgl. `"Familienzeitbonus"` und `"Monatsfrist"`.
  So fällt die Seite in die Gruppe `10**6` statt in Gruppe 1. Richtig wäre `"Todeserklaerung": 1`.

### 4.3 RS0075682 auf §§ 4 bis 6 ausgedehnt

* `AustrianLawLean/TEG/Verschollenheit.lean`, `rs0075682_frist_allein_genuegt_nicht` (Z. 413 bis 421): Der Satz gilt für
  jede feste Frist (`fristFest`, also auch § 4 Abs 1, § 5, § 6). Der Rechtssatz spricht nur von den Fristen „gemäß § 3
  TEG“. Für § 4 steht RS0075691 sogar dagegen (die eigene Spannung). Die Ausdehnung folgt aus § 2 mit § 1 Abs 1
  (Wortlaut), nicht aus dem Rechtssatz. Im Docstring „RS0075682 (zu § 3); für §§ 4 bis 6 Wortlaut des § 2“ schreiben.
  In der Spannung könnte zusätzlich RS0075687 Pkt 1 stehen („Im Fall der Kriegsverschollenheit darf bei Auslegung des
  Verschollenheitsbegriffes kein strengerer Maßstab angelegt werden, als in dem der Zeitverschollenheit“, im
  abgefragten Ergebnis zu `TEG §4`). Er geht bei § 4 von demselben Verschollenheitsbegriff aus.

### 4.4 „Verschwinden vor dem 15. Lebensjahr“ trifft die Bedingung des Satzes nicht

* `AustrianLawLean/TEG/Verschollenheit.lean`, `## Befunde` Z. 119 bis 122 und `site/module.md`
  (`sperre25_wirkt_nur_bei_jungen`): Die Bedingung im Satz ist kalendarisch, `geburt.jahr + 15 ≤ y`, also ein letztes
  Lebenszeichen im Jahr des 15. Geburtstags oder später. „Vor dem 15. Lebensjahr“ hieße vor dem 14. Geburtstag.
  Gegenbeispiel: Geburt 1. 12. 2000, letztes Lebenszeichen Jänner 2015, dann 14 Jahre alt: Die Sperre wirkt nach dem
  Satz nicht, nach der Überschrift („wirkt nur bei Verschwinden vor dem 15. Lebensjahr“) wäre der Fall gemeint.
  Überschrift auf „bei einem letzten Lebenszeichen vor dem Jahr des 15. Geburtstags“ ändern (der Text darunter sagt es
  richtig).

### 4.5 Jahr der Vollendung bei Geburt am 1. Jänner (§ 3 Abs 2)

* `AustrianLawLean/TEG/Verschollenheit.lean`, `sperre25Vorbei` (Z. 179 bis 182), Lesarten Z. 134 bis 135: Mit
  `vollendetAmAnfang` ist das 25. Lebensjahr bei Geburt am 1. 1. 2000 am 1. 1. 2025 vollendet. Die Sperre dauert dann
  bis Ende 2025: `frist3 ⟨2000, 1, 1⟩ 2010 ⟨2025, 1, 1⟩ = false` (grün). Rechnet man die Vollendung mit dem Ablauf des
  Vortags (31. 12. 2024, 24 Uhr), liegt sie im Jahr 2024, und die Sperre endet ein Jahr früher. Die Konvention ist im
  Kopf genannt, ihre Wirkung auf § 3 Abs 2 bei Geburt am 1. Jänner nicht. Ein Satz dazu oder eine Zeile unter „Lesarten“
  genügt.

### 4.6 Rahmen des Vorlaufs: falsche Ermessenseingabe schließt § 5 Abs 2 ganz aus

* `AustrianLawLean/TEG/Verschollenheit.lean`, `frist5` (Z. 233 bis 236): Liegt `vorlaufMonate` außerhalb von 3 bis 12,
  läuft die Frist des § 5 nie ab. `frist5 ⟨none, ⟨2025, 1, 10⟩, 2, ⟨2025, 1, 20⟩⟩ ⟨2090, 1, 1⟩ = false` (grün), obwohl
  jedenfalls das gesetzliche Jahr gälte. `pruefe` macht daraus fest „unzulässig“ (sofern keine andere Frist läuft).
  Besser: außerhalb des Rahmens mit zwölf Monaten rechnen oder die Eingabe als `Option` mit „kein zulässiger Vorlauf“
  getrennt melden. Dass das Gericht nur in ganzen Monaten verkürzen kann, ist ebenfalls eine Vereinfachung; sie gehört
  unter „Nicht modelliert“.

### 4.7 § 10 und die Lesart der 80 Jahre in § 9 Abs 3 lit a

* `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `litAErklaerung` (Z. 115 bis 119), `lebtVermutet` (Z. 188 bis 190), Befund
  Z. 82 bis 86: § 10 verweist „solange ein Verschollener nicht für tot erklärt ist“ auf den Zeitpunkt des § 9 Abs 3.
  Für ihn gibt es keinen Tag der Todeserklärung. Die Lesart des Modells („Bezug wie in § 3: Tag der Todeserklärung“)
  lässt § 10 bei Verschollenen über 80 also ohne Bezugstag. Das ist ein Argument gegen die Lesart oder zumindest eine
  Lücke, und es gehört in den Befund zu den zwei Lesarten. Die Vergleichslesart `litATodestag` ist außerdem zirkulär,
  wenn der 80. Geburtstag zwischen dem Ende des dritten und dem des fünften Jahres liegt (bei Prüfung am Ende des
  fünften Jahres käme das dritte heraus und umgekehrt). Das Modell prüft am Ende des dritten Jahres, ohne das zu sagen.
  `lebtVermutet` schreibt § 10 und RS0075755 zusammen, obwohl § 10 *vor* und RS0075755 *nach* der Todeserklärung gilt
  (Tag im Beschluss). Die Funktion passt für beides, der Docstring sollte die beiden Fälle trennen.

### 4.8 Headline „immer“ bei `litA_vor_todeserklaerung`

* `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `## Befunde` Z. 77: „Der vermutete Todestag liegt immer vor dem frühesten Tag
  der Todeserklärung“. Der Satz gilt nur für § 9 Abs 3 lit a mit der Lesart des Modells und ohne wahrscheinlichsten
  Zeitpunkt (Abs 2). Für einen wahrscheinlichsten Zeitpunkt nach § 9 Abs 2 folgt das nicht. Die Überschrift sollte
  „bei allgemeiner Verschollenheit ohne Ermittlungsergebnis“ enthalten (der Text darunter tut es).

### 4.9 Spannung zu § 536 ABGB: Die Wortlautseite lässt § 538 ABGB aus

* `AustrianLawLean/TEG/Todeszeitpunkt.lean`, `## Spannungen` Z. 59 bis 73, `wortlautKeinErbrecht`: Als „Wortlaut“ dient
  nur § 536 Abs 2. § 536 Abs 1 (Erwerb „mit dem Tod des Verstorbenen“) und § 538 ABGB („Erbfähig ist, wer rechtsfähig
  und erbwürdig ist“) gehören zum Wortlaut dazu. Wer gleichzeitig stirbt, ist im Zeitpunkt des Erbanfalls nicht mehr
  rechtsfähig. Ob danach überhaupt eine Spannung bleibt, ist fraglich. Mindestens sollte der Eintrag § 538 nennen und
  die Gegenüberstellung als „nur Abs 2“ kennzeichnen.

### 4.10 Verfahren: Monotonie-Satz nennt `gerichtsbarkeit` nicht; RS0075785 übersehen

* `AustrianLawLean/TEG/Verfahren.lean`, `gerichtsbarkeit_monoton_exakt` (Z. 142 bis 147): Der Satz handelt von
  `fun w => Wertung.oder (Wertung.ofBool b) w`, nicht von `gerichtsbarkeit`. Die Verbindung zur Funktion steht nur in
  der Prosa. Besser wäre `Monoton (fun w => gerichtsbarkeit { a with erheblichImInland := w })`.
* Rechtsprechung Z. 49 bis 62: Das Ergebnis zu `TEG §18` enthält RS0075785 (`ECLI:AT:OGH0002:1948:RS0075785`): „Im
  Verfahren zur Beweisführung des Todes von Kriegsverschollenen kann vom Ediktalverfahren Umgang genommen werden.“
  Der Rechtssatz schränkt den Befund „Die Beweisführung des Todes hat die längere Mindestfrist“ ein (Altrecht, vgl.
  § 28). Er gehört mindestens als Quelle in den Kopf.

### 4.11 Verschollenheit: lokale Instanz statt `instance : Verfeinerbar Ergebnis`; ein Beispiel-Docstring zu weit

* `AustrianLawLean/TEG/Verschollenheit.lean` Z. 379: `letI := Verfeinerbar.flach Ergebnis.offen` nur im Satz. AGENTS.md
  3.2 verlangt für neue Ergebnistypen mit Offen-Ausgang eine Instanz (Vorbild `HGG/Familienunterhalt.lean`, Z. 701).
* `bergsteigerin_ausgaenge` (Z. 656 bis 659): „Am 15. 2. 2027 ist sie unzulässig, gleich wie die Wertungen ausfallen“.
  Gezeigt ist nur eine Belegung. Die Aussage folgt aus `frist_fehlt_unzulaessig`. Den Satz dort anwenden oder den
  Docstring auf die gezeigte Belegung beschränken.

### 4.12 EheG und Startseite: kleinere Punkte

* `AustrianLawLean/EheG/Wiederverheiratung.lean`, `rs0056361_beweisfuehrung_gleich` (Z. 135 bis 141): Der Satz ist `rfl`,
  denn `Lage.grundlage` wird nirgends gelesen. Er gehört als *ausgewiesen* gekennzeichnet, sonst wirkt er wie ein
  Befund über den Rechtssatz.
* Ebenda, `Lage.fuerTotErklaerterLebt` (Z. 64): ein einziger Wert für zwei Zeitpunkte. § 43 Abs 1 meint die
  Eheschließung („bei der Eheschließung“, „noch lebt“), § 44 Abs 1 das Begehren („Lebt … noch“). Stirbt der für tot
  Erklärte nach der neuen Heirat, gehen beide auseinander. Das gehört unter „Nicht modelliert“ oder in zwei Felder.
* `site/befunde.md` Z. 310: „sonst nach § 3 erst nach zehn Jahren“. Gemeint sind zehn Jahre ab Ende des Jahres der
  letzten Nachricht, im Fall also erst ab 1. 1. 2037, fast elf Jahre. „als Todestag gilt dann der Beginn der
  Lebensgefahr oder das Ende des fünften Jahres“ gilt nur ohne wahrscheinlichsten Zeitpunkt (§ 9 Abs 2). Beides
  gehört in den Befund. Zur Erbaussage siehe 2.1 und 3.2.

---

## Ohne Befund geprüft

* **§ 3 „seit dem Ende des Jahres“** (`jahreSeitJahresende`: `jahr + n < tag.jahr`): Die Lesart ist vertretbar und
  gekennzeichnet. Der Ablauf des 31. 12. des Jahres `jahr + n` passt zu § 4 Abs 1 und § 9 Abs 3 lit a („Ende des …
  Jahres“). Alle Grenzbeispiele stimmen (31. 12. 2024 nein, 1. 1. 2025 ja; 80. Geburtstag 14. 6. nein, 15. 6. ja).
* **§ 5 Abs 2 zweistufig:** Die Lesart ist vertretbar und gekennzeichnet. Die Rechnung 30. 11. 2025 + 3 = 28. 2. 2026,
  + 6 = 28. 8. 2026 gegen 30. 8. 2026 in einem Schritt stimmt.
* **§ 9 Abs 3 lit a:** Die Lesart (Bezug auf den Tag der Todeserklärung) ist gekennzeichnet, `litA_lesarten_verschieden`
  stimmt (1. 6. 1945: Ende 2023 gegen Ende 2025). Zur Lücke bei § 10 siehe 4.7.
* **§ 12 Z 4:** „A oder (B und C)“ ist vertretbar („entweder … oder …“) und gekennzeichnet, das Gegenbeispiel stimmt.
* **§ 18 Abs 4 und § 21 Abs 3:** 5. 1. 2026 + 42 Tage = 16. 2. 2026, + 3 Monate = 5. 4. 2026, + 1 Jahr = 5. 1. 2027.
  Beide Grenzen sind beidseitig belegt. „Feststehend schlägt offen“ (`sechs_wochen_fehlen_unzulaessig`) stimmt. Der
  Beginn und die fehlende Höchstfrist in § 21 Abs 3 sind als Lesart gekennzeichnet.
* **Verweisprüfung § 13 Abs. 2:** Das Übergangsrecht (§ 27a Abs 2) ist vor dem Befund geprüft, wie AGENTS.md 3.4
  verlangt. Die Grenze 31. 12. 2004 / 1. 1. 2005 stimmt.
* **Kernlogik:** keine `Bool := true/false`-Voreinstellung in den neuen Strukturen. Einzige Voreinstellung einer
  Wertung ist `erheblichImInland : Wertung := .offen`. Keine Projektion einer Wertung auf `Bool`. Die Fristen werden
  vor den Wertungen ausgewertet (`frist_fehlt_unzulaessig`). `pruefe` ist monoton und exakt.
* **Fragen:** Alle sechs Antworten stimmen mit den Sätzen überein (Vater 2015: 1. 1. 2026; Großmutter: 1. 1. 2024
  statt 1. 1. 2029; Kind 2012: 1. 1. 2036; Flugzeug: 6. 7. 2026; Wiederverheiratung). Nur bei `frage_lawine` heißt
  „erbt“ zu viel (3.3). Die Fachbegriffe des Gesetzes sind verwendet.

---

## Erledigung

| Fund | Was geändert ist |
|---|---|
| 2.1 | `Faelle/Verschollen.lean`: Frage und „Was der Fall zeigt“ sprechen von der Vermutung der Todeserklärung; neuer Punkt und Satz `fall_auftauchen` (das Auftauchen widerlegt die Vermutung, RS0075752 im Kopf von `TEG/Todeszeitpunkt.lean` zitiert); Befund auf `site/befunde.md` entsprechend neu gefasst. |
| 2.2 | `TEG/Verfahren.lean`, Befunde: Satz über die Herkunft der sechs Wochen richtiggestellt (beide Mindestfristen schon vor 2005; die Novelle änderte nur den Beginn, `NOR12025207` als historische Fassung in `stand.json`). |
| 3.1 | `TEG/Todeszeitpunkt.lean`: `ersatzzeitpunkt` liefert `none` für nicht anwendbare Tatbestände (`ausgeschlossen_kein_todestag`); neue Funktion `todestag` mit Ergebnis `Todestag` (`fest`, `offen`, `keiner`): Todestag des einzigen erfüllten Tatbestands, offen bei offener Wertung oder Konkurrenz mehrerer erfüllter Tatbestände (RS0087603, `konkurrenz_offen`); `todeszeitpunkt` entfällt. `TEG/Verschollenheit.lean`, `anwendbar`: „§ 3 immer“ als Lesart nach § 2 gekennzeichnet, RS0075700 nur für das fehlende Wahlrecht. |
| 3.2 | `Faelle/Verschollen.lean`: `fall_todestag_haengt_an_wertung` führt den Todestag jetzt über `todestag` mit den Wertungen (bejaht, offen, verneint); Prosa entsprechend. |
| 3.3 | `erbtVon` in `ueberlebt` umbenannt (Docstring: notwendige Bedingung, Berufungsgrund und Erbfähigkeit nicht modelliert); Befunde, `erbe_stirbt_vorher_kein_erbrecht`, `erbe_beispiele`, `frage_lawine` und Fall sagen „überlebt“ bzw. „kann erben, wenn berufen“. |
| 3.4 | `EheG/Wiederverheiratung.lean`: `fruehereEheAufgeloest` hat jetzt den Typ `Wertung`; wussten beide Ehegatten der neuen Ehe, ist das Ergebnis `offen` (Wortlaut gegen Systematik mit § 43 Abs 1 und § 24 EheG, § 24 im Kopf zitiert, als Lesart gekennzeichnet); `fruehere_ehe_bleibt_aufgeloest` mit dieser Bedingung. |
| 3.5 | `reihenfolge`: am selben Tag entscheidet der eingegebene andere Beweis, sonst § 11 (`rs0075748_todestage_gehen_vor` zeigt beide Fälle); § 9 Abs 4 nur noch für Todeserklärungen angeführt, unter „Nicht modelliert“ erklärt. |
| 4.1 | ECLI von RS0075755 (1952) und RS0075723 (1960) berichtigt. |
| 4.2 | `site/build.py`: Schlüssel `"Todeserklaerung"` in `FRAGEN_GRUPPE`. |
| 4.3 | Docstring von `rs0075682_frist_allein_genuegt_nicht`: RS0075682 nur zu § 3, für §§ 4 bis 6 Wortlaut des § 2; RS0075687 in der Spannung ergänzt. |
| 4.4 | Überschrift und Docstring: „letztes Lebenszeichen vor dem Jahr des 15. Geburtstags“. |
| 4.5 | Lesart zur Geburt am 1. Jänner im Kopf, Satz `sperre25_erster_jaenner`. |
| 4.6 | `vorlauf`: außerhalb des Rahmens rechnet das Modell mit dem gesetzlichen Jahr; `frist5_abs2_grenzen` angepasst; ganze Monate unter „Nicht modelliert“. |
| 4.7 | Befund zu den zwei Lesarten nennt die Lücke bei § 10 und dass `litATodestag` am Ende des dritten Jahres prüft; Docstring von `lebtVermutet` trennt § 10 (vor) und RS0075755 (nach der Todeserklärung). |
| 4.8 | Überschrift des Befunds auf „bei allgemeiner Verschollenheit ohne Ermittlungsergebnis“ beschränkt. |
| 4.9 | Spannung nennt § 536 Abs 1 und § 538 ABGB (zitiert, `NOR40172823`) und kennzeichnet die Gegenüberstellung als „nur Abs 2“. |
| 4.10 | `gerichtsbarkeit_monoton_exakt` handelt jetzt von `gerichtsbarkeit`; RS0075785 im Kopf von `TEG/Verfahren.lean` und im Befund zur Ediktalfrist. |
| 4.11 | `instance : Verfeinerbar Ergebnis` in `TEG/Verschollenheit.lean`; Docstring von `bergsteigerin_ausgaenge` auf die gezeigte Belegung beschränkt mit Verweis auf `frist_fehlt_unzulaessig`. |
| 4.12 | `rs0056361_beweisfuehrung_gleich` als *ausgewiesen* gekennzeichnet; zwei Zeitpunkte von `fuerTotErklaerterLebt` unter „Nicht modelliert“; Startseiten-Befund nennt „zehn Jahre ab dem Ende des Jahres der letzten Nachricht“ und „ohne wahrscheinlichsten Zeitpunkt“. |

Keine Rechtsauskunft. Siehe README.
