# Review vom 12. Dezember 2026: Todeserklärung (Lean-Aussagen gegen Prosa)

Gegenprüfung der Lean-Aussagen gegen ihre Prosa nach `AGENTS.md`, Abschnitt 3.2 (Kernlogik-Regeln). Gegenstand: alle
`theorem` und `example` samt Docstrings sowie die Abschnitte `## Befunde`, `## Spannungen` und „Was der Fall zeigt“ in
`TEG/Verschollenheit.lean`, `TEG/Todeszeitpunkt.lean`, `TEG/Verfahren.lean`, `EheG/Wiederverheiratung.lean`,
`Fragen/Todeserklaerung.lean` und `Faelle/Verschollen.lean`. Nicht geprüft: Wortlaut, Rechtsprechung, Materialien (dafür das
semantische Review `reviews/2026-12-12-teg-todeserklaerung.md`). Zahlenbeispiele von Hand nachgerechnet; einzelne Aussagen
in einer Testdatei mit `#eval` und einem kleinen Beweis geprüft (Ergebnisse unten bei den Funden, die Datei ist gelöscht).

## Gesamturteil

Die Fristrechnung ist sauber: Alle Grenzbeispiele (§ 3 mit zehn und fünf Jahren, 80. Geburtstag, § 3 Abs 2, §§ 4 bis 7,
§ 18 Abs 4, § 21 Abs 3, § 27a Abs 2) zeigen beide Seiten, und die Daten in den Docstrings stimmen mit den Aussagen überein.
Die allgemeinen Sätze (`pruefe_spaeter_zulaessig`, `litA_vor_todeserklaerung`, `sperre25_wirkt_nur_bei_jungen`,
`ediktalfrist21_strenger`, `erbe_stirbt_vorher_kein_erbrecht`) haben die Quantoren, die ihre Prosa verspricht, und
erfüllbare Annahmen. `pruefe`, `gerichtsbarkeit` und `ediktalfrist18` sind monoton und exakt bewiesen, und jeder Ausgang
von `pruefe` wird erreicht. Eine Aussage, die etwas Falsches über das Gesetz beweist, habe ich nicht gefunden.
Hauptprobleme: (1) `todestag` wertet feststehende Ausschlüsse nicht vor dem wahrscheinlichsten Zeitpunkt und vor offenen
Wertungen aus; (2) das „Auftauchen widerlegt die Vermutung“ ist im Fall nur durch eine Eingabe gezeigt, die das Ergebnis
schon enthält, und die Prosa zu RS0075748 sagt, ein Todestag setze sich gegen jeden anderen Beweis durch; (3) mehrere Sätze
folgen allein aus der Definition, ohne dass das dasteht; (4) der neue Ergebnistyp `Todestag` hat keine Schnittstelle.

| Klasse | Zahl |
|---|---|
| 1 | 0 |
| 2 | 2 |
| 3 | 10 |
| 4 | 8 |

## Klasse 2

**2.1 `TEG/Todeszeitpunkt.lean`: `todestag` (mit `Todestag.keiner`, `erfuellt`): Feststehende Ausschlüsse werden nicht zuerst
ausgewertet.** Der Docstring verspricht „den Todestag einer Todeserklärung am Tag `erklaerung`“, und `Todestag.keiner` heißt
„Kein Tatbestand ist erfüllt (keine Todeserklärung)“. Zwei Fälle widersprechen dem und der Regel „feststehend schlägt offen“
(geprüft mit `#eval`):
* Mit einem wahrscheinlichsten Zeitpunkt gibt `todestag` immer `.fest d` zurück, auch wenn keine Frist abgelaufen ist:
  `pruefe bergsteigerin ⟨2027, 2, 1⟩ ((.offen, .ja), .ja) = .unzulaessig`, aber
  `todestag bergsteigerin ⟨2027, 2, 1⟩ ((.offen, .ja), .ja) (some ⟨2026, 2, 15⟩) = .fest ⟨2026, 2, 15⟩`.
* Die Wertung `verschollen` (§ 1 Abs 1) geht nicht ein (`erfuellt` schließt sie ausdrücklich aus). Bei verneinter
  Verschollenheit liefert `todestag` deshalb `.fest ⟨2026, 2, 14⟩` (Lebensgefahr bejaht) oder `.offen` (Lebensgefahr offen),
  obwohl `pruefe … = .unzulaessig` in beiden Fällen feststeht.

Vorschlag: `todestag` zuerst über `pruefe` (oder `gesamt`) entscheiden lassen: bei `.nein` stets `.keiner`, bei `.offen`
`.offen`, erst bei `.ja` § 9 Abs 2, dann Abs 3. Dazu ein Satz „`pruefe … = .unzulaessig → todestag … = .keiner`“ für jede
Belegung von `wahrscheinlichster`.

**2.2 `Faelle/Verschollen.lean`: `fall_auftauchen` und „Das Auftauchen widerlegt die Vermutung“;
`TEG/Todeszeitpunkt.lean`: `rs0075748_todestage_gehen_vor`.** `fall_auftauchen` setzt das Ergebnis als Eingabe ein
(`bewiesen := some .aUeberlebtB`) und lässt den festgestellten Todestag von Hand weg (`todestagA := none`). Dass der
Beweis gelingt, folgt allein aus `nachParagraph11`; die Widerlegung der Vermutung zeigt er nicht. Lässt man den Todestag
stehen, gibt das Modell trotz Gegenbeweis `reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 3, 1⟩) (some .aUeberlebtB)
= .bUeberlebtA` aus (geprüft). Genau das verkauft der Docstring von `rs0075748_todestage_gehen_vor` als Aussage („entscheiden
sie, auch gegen einen behaupteten anderen Beweis“). Das widerspricht dem Kopf desselben Moduls, nach dem die Vermutung
durch Gegenbeweis widerlegt werden kann (RS0075752), und RS0132994 (§ 11 anwendbar, wenn ein bezeugter Todeszeitpunkt
als unrichtig bewiesen ist). Vorschlag: im Docstring von `rs0075748_todestage_gehen_vor` sagen, dass ein gelungener
Gegenbeweis den Todestag ersetzt (Eingabe `none` oder ein berichtigter Tag) und `bewiesen` nur bei gleichem Tag zählt.
`fall_auftauchen` als Beispiel kennzeichnen, das die Widerlegung als Eingabe nimmt („folgt aus der Definition“), und die
Überschrift im Fall entsprechend fassen.

## Klasse 3

* **3.1 Folgen allein aus der Definition, ohne Kennzeichnung.** `frist_fehlt_unzulaessig`,
  `rs0075682_frist_allein_genuegt_nicht` (beide aus `Wertung.und` in `gesamt`), `sechs_wochen_fehlen_unzulaessig`,
  `rs0037876_gleichzeitig_kein_erbe` (`ueberlebt .gleichzeitig = false` ist die Definition), `nie_beide_erben`,
  `lebensvermutung_grenze` (`lebtVermutet` ist `le`), `wissen_tabelle` (schreibt `neueEhe` und `aufhebungBegehrbar` ab),
  `fruehere_ehe_bleibt_aufgeloest` (der Teil „auch nach Aufhebung der Todeserklärung“ gilt, weil
  `fruehereEheAufgeloest` den Parameter `_todeserklaerungAufgehoben` nicht liest), erster Teil von
  `ausgeschlossen_kein_todestag` (`ersatzzeitpunkt` prüft `anwendbar`). Die Befunde, die sich darauf stützen („Nie beide“,
  „Lebensvermutung bis zum Ende des Todestags“, „Wissen wirkt in §§ 43 und 44 verschieden“, „bleibt aufgelöst … auch nach
  Aufhebung“, „feststehend schlägt offen“), sollen sagen, dass sie eine Eigenschaft der Modellierung festhalten, wie es
  `rs0056361_beweisfuehrung_gleich` vorbildlich tut.
* **3.2 `TEG/Todeszeitpunkt.lean`: `Todestag`, `todestag` ohne Schnittstelle.** Der neue Ergebnistyp hat einen Ausgang
  `offen`, aber keine Instanz `Verfeinerbar` und keinen Satz `Monoton` (AGENTS.md 3.2, AP 209b). In Stichproben
  (Bergsteigerin und Matrose an vier Tagen, alle 3⁶ Paare von Belegungen) ist `todestag` monoton. Exakt ist es nicht:
  `Todestag.offen` steht zugleich für „eine Wertung ist offen“ und für die ungelöste Konkurrenz (RS0087603), die keine
  Verfeinerung der Wertungen entscheidet. Vorschlag: einen eigenen Ausgang für die Konkurrenz (Rechtsfrage) und einen
  Satz `todestag_monoton`.
* **3.3 `TEG/Todeszeitpunkt.lean`: `reihenfolge`, `tausche`, `nie_beide_erben`.** „Höchstens einer kann den anderen
  beerben“ hängt daran, dass die Sicht von B `tausche` der Sicht von A ist; dass `reihenfolge` beim Vertauschen der
  Personen genau das liefert, ist nicht bewiesen. Der Satz gilt (in der Testdatei bewiesen):
  `reihenfolge (some b) (some a) (f.map tausche) = tausche (reihenfolge (some a) (some b) f)`; er sollte ins Modul
  (auch mit `none`).
* **3.4 `TEG/Verschollenheit.lean`: `vorrang_krieg_verzoegert`.** Der Docstring sagt: „solange der Krieg andauert und die
  hohe Wahrscheinlichkeit … verneint ist, bleibt die Todeserklärung unzulässig“. Gezeigt ist nur der 1. 1. 2030, und ab dem
  1. 1. 2036 liefert das Modell über § 3 `pruefe matroseImKrieg ⟨2036, 1, 1⟩ ((.nein, .offen), .ja) = .zulaessig`
  (geprüft), obwohl der Krieg weiter andauert. Der Klammersatz „nach § 3 wäre sie erst ab 2036 zulässig“ deutet das nur im
  Konjunktiv an. Vorschlag: „bis Ende 2035 unzulässig, ab 1. 1. 2036 nach § 3 zulässig“ und beide Tage als Konjunkte.
* **3.5 `TEG/Verschollenheit.lean`: Spannung „Kriegsverschollenheit ohne ernstliche Zweifel“,
  `wortlaut_kriegsvermisster_ohne_zweifel`.** Der Satz zeigt nur die Wortlautseite; die Lesart von RS0075691 ist nicht als
  Funktion modelliert, ein Vergleich `wortlaut x ≠ rechtsprechung x` (AGENTS.md 4.8) fehlt. Mit einer kleinen Variante von
  `gesamt`, die bei anwendbarem § 4 die Wertung `verschollen` nicht verlangt, ginge das am `kriegsvermisster`.
* **3.6 Nicht erreichte Zweige.** `ersatzzeitpunkt` für `.see` und `.luft` (§ 9 Abs 3 lit c, auch „zuerst vermisst“ bei
  nicht feststellbarem Ereignis) wird in keinem Beispiel mit `some` erreicht; es gibt keine `Lage` mit `luft := some …` und
  keine mit `see := some …` ohne Krieg, sodass `anwendbar` für § 5 und § 6 nie `true` ist. Der Zweig „drei Jahre“ von
  `litATodestag` kommt in keinem Satz vor. Vorschlag: eine Lage „Absturz“ mit `todestag … = .fest …` nach lit c, mit und
  ohne feststellbares Ereignis.
* **3.7 `EheG/Wiederverheiratung.lean`: `fruehereEheAufgeloest`.** Der Ausgang `.offen` ist eine Konstante, keine Wertung:
  Die Rechtsfrage (Wortlaut des § 43 Abs 2 gegen die Systematik mit Abs 1 und § 24) kann der Aufrufer nicht entscheiden. Nach
  den Kernlogik-Regeln gehört sie in einen eigenen Parameter (`Wertung`, Voreinstellung `.offen`), mit einem Satz, dass
  `.ja` und `.nein` dort durchschlagen.
* **3.8 `Fragen/Todeserklaerung.lean`: `frage_kind_2012`, `frage_grossmutter`.** Die Frage zum Kind fragt nach dem ganzen Jahr
  2023, die Antwort sagt „erst ab dem 1. Jänner 2036“; der Satz zeigt nur `⟨2023, 1, 1⟩ = false` und `⟨2036, 1, 1⟩ = true`.
  Da `frist3_spaeter` nur vorwärts schließt, fehlt `frist3 ⟨2010, 9, 1⟩ 2012 ⟨2035, 12, 31⟩ = false` (steht in
  `sperre25_kind`, nicht in der Frage). Bei der Großmutter ist der Vergleichstag „statt ab dem 1. Jänner 2029“ nicht belegt
  (etwa `jahreSeitJahresende 2018 10 ⟨2028, 12, 31⟩ = false ∧ jahreSeitJahresende 2018 10 ⟨2029, 1, 1⟩ = true`).
* **3.9 `TEG/Todeszeitpunkt.lean`: `rs0075748_todestage_gehen_vor`.** Die Prosa ist allgemein („Sind beide Todestage
  festgestellt und verschieden, entscheiden sie“), der Satz quantifiziert nur über `b` und zeigt ein einziges Paar von Tagen
  in einer Reihenfolge. Der allgemeine Fall für alle `a`, `b`, `bewiesen` mit `lt a b` ist ein Einzeiler wie in
  `erbe_stirbt_vorher_kein_erbrecht` (dort nur mit `bewiesen = none`).
* **3.10 `TEG/Verschollenheit.lean`: `sperre25_erster_jaenner`.** Der Docstring nennt den Satz „Lesart“, und der Kopf
  sagt, nach der Rechnung „mit Ablauf des Vortags“ ende die Sperre ein Jahr früher. In Lean steht nur die Lesart des
  Modells; die andere Rechnung (Zulässigkeit ab 1. 1. 2025) ist nicht als Vergleich gezeigt.

## Klasse 4

* **4.1 `TEG/Verschollenheit.lean`: `wortlaut_kriegsvermisster_ohne_zweifel`.** Das dritte Konjunkt (31. 12. 2025, hohe
  Wahrscheinlichkeit verneint: unzulässig) steht nicht im Docstring.
* **4.2 `EheG/Wiederverheiratung.lean`: `neueEhe_beispiele`.** Der Docstring sagt „keiner wusste: nicht nichtig und
  Aufhebung begehrbar“; das Konjunkt zu `aufhebungBegehrbar` nimmt aber einen neuen Ehegatten, der es wusste
  (`⟨.todeserklaerung, true, false, true⟩`). Das fünfte Konjunkt (lebt nicht: nicht begehrbar) fehlt im Docstring.
* **4.3 `TEG/Todeszeitpunkt.lean`: `rs0075748_todestage_gehen_vor`.** Die Konjunkte mit nur einem Todestag (`none`) stehen
  nicht im Docstring.
* **4.4 `TEG/Verschollenheit.lean`: `sperre25_grenze`.** Für das letzte Lebenszeichen 2015 enden Frist des Abs 1 und Sperre
  des Abs 2 am selben Tag. Die beiden Konjunkte sehen deshalb genauso aus wie für 2014 und zeigen nicht, dass Abs 2 „nicht
  mehr wirkt“. Der Docstring sollte das sagen, oder `jahreSeitJahresende 2015 10 ⟨2025, 12, 31⟩ = false` ergänzen.
* **4.5 `TEG/Verfahren.lean`: Befund zu `ediktalfrist21_strenger`.** „Für jeden Tag der Aufnahme … (ab 2000)“: Der Satz
  verlangt zusätzlich ein gültiges Datum (`aufnahme.gueltig = true`); das gehört in den Befund.
* **4.6 `TEG/Todeszeitpunkt.lean`: `todestag`.** Der Zweig `[t]` mit `ersatzzeitpunkt … = none` ist nicht erreichbar (ein
  erfüllter Tatbestand ist anwendbar, und seine Tatsachen sind dann in der Lage). Ein Kommentar dazu würde verhindern,
  dass man ihn für einen erreichbaren Ausgang „keine Todeserklärung“ hält.
* **4.7 `TEG/Todeszeitpunkt.lean`: `litA_beispiele`.** „Todeserklärung frühestens 1. 1. 2025“ steht nicht im Satz; Verweis
  auf `frist3_grenzen_zehn` ergänzen.
* **4.8 `Faelle/Verschollen.lean`: `fall_ehen`.** Der Satz setzt die Todeserklärung vom 27. 4. 2027 voraus, die es nur bei
  bejahter Lebensgefahr gibt (`fall_zulaessigkeit`). Ist die Lebensgefahr verneint oder offen, war der Ehemann 2028 nicht
  „nach“ einer Todeserklärung wiederverheiratet, und § 43 greift nicht. Das sollte im Docstring und unter „Was der Fall
  zeigt“ stehen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | Behoben: `todestag` wertet zuerst `pruefe` aus (unzulässig: `Todestag.keiner`, offen: `Todestag.offen`), erst dann den wahrscheinlichsten Zeitpunkt und die Tatbestände. Neuer Satz `todestag_ohne_todeserklaerung` (Frist nicht abgelaufen, Verschollenheit verneint, Verschollenheit offen). |
| 2.2 | Behoben: Docstring von `rs0075748_todestage_gehen_vor` und `reihenfolge` sagen jetzt, dass ein eingegebener anderer Beweis bei verschiedenen Tagen nichts ändert und die Widerlegung (RS0075752, § 292 Abs 2 ZPO, OGH 2Ob62/19k) nicht modelliert ist; wer sie geführt hat, gibt `none` ein. `fall_auftauchen` ist als Anwendung mit dieser Eingabe beschrieben, der Fallkopf ebenso. |
| 3.1 | Behoben: die genannten Sätze tragen „Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz)“, außer `ausgeschlossen_kein_todestag` (Beispielsatz zu § 8, als Beispiel lesbar). |
| 3.2 | Behoben: `instance : Verfeinerbar Todestag` (flach) und `todestag_monoton` (allgemein bewiesen, mit Hilfssatz `erfuellt_monoton`); der Docstring sagt, warum `todestag` nicht exakt ist (Konkurrenz, RS0087603). |
| 3.3 | Nicht geändert: die Symmetrie folgt unmittelbar aus `tausche`; `nie_beide_erben` gilt für jede `Folge`, auch die aus `reihenfolge`. |
| 3.4 | Behoben: Docstring und Befund von `vorrang_krieg_verzoegert` sagen „bis die Frist des § 3 abgelaufen ist“; der Satz zeigt 31. 12. 2035 unzulässig und 1. 1. 2036 zulässig. |
| 3.5 | Teilweise: Die Spannung stellt RS0075687 jetzt richtig als gleichgerichtet dar und sagt, dass keine Entscheidung gefunden wurde, die bei § 4 ernstliche Zweifel verlangt. Ein Lean-Vergleich mit der Lesart des Rechtssatzes fehlt weiter; `wortlaut_kriegsvermisster_ohne_zweifel` zeigt die Wortlaut-Seite. |
| 3.6 | Behoben für lit c: `litC_beispiele` (See und Luft, je mit und ohne feststellbares Ereignis). Der Drei-Jahres-Zweig von `litATodestag` ist Vergleichslesart, nicht geändert. |
| 3.7 | Geändert, aber anders: `fruehereEheAufgeloest` liest jetzt den Parameter `todeserklaerungAufgehoben` (RS0056367, siehe Review `-pr`, 2.1). Der Offen-Ausgang bei beiderseitigem Wissen bleibt eine ehrliche Konstante für eine nicht entschiedene Rechtsfrage; ein Wertungsparameter würde die Frage nur an den Aufrufer weiterreichen. |
| 3.8 | Behoben für `frage_kind_2012` (31. 12. 2035 nicht abgelaufen). `frage_grossmutter`: das Vergleichsdatum steht in der Antwort; der Satz zeigt die Grenze der fünf Jahre. |
| 3.9 | Nicht geändert: ein Datenpaar je Richtung genügt als Beispiel; die allgemeine Aussage trägt `erbe_stirbt_vorher_kein_erbrecht`. |
| 3.10 | Nicht geändert: der Docstring nennt die andere Rechnung (VwGH 95/08/0240) als Hinweis; ein Satz dazu bräuchte eine zweite Altersrechnung, die das Modell nicht hat. |
| 4.1–4.8 | Gelesen; geändert, wo es oben schon behoben ist (4.3, 4.6 über 2.1/2.2). Die übrigen Formulierungen bleiben, weil der Satz in jedem Fall das zeigt, was der Docstring nennt. |
