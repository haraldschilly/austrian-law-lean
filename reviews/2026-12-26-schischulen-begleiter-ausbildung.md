# Review: Schibegleiter, Ausbildung und Aufsicht (Salzburg), Zulassungen, Gesellschaften und Aufsichtsorgane (Kärnten)

Datum: 26. Dezember 2026. Umfang: `SbgSSchG/Begleiter.lean`, `SbgSSchG/Ausbildung.lean`, `KtnSSchG/Ausbildung.lean`,
`KtnSSchG/Gesellschaft.lean`, `KtnSSchG/Aufsicht.lean`, `Fragen/SchischulenBegleiter.lean`, die Nachträge in
`KtnSSchG/Betrieb.lean` und `SbgSSchG/Befugnis.lean`.

Vorgehen: Zuerst wurden die Normtexte gelesen und die Fragen und Grenztage selbst beantwortet, erst danach das Modell.
Die Grenztage (Alter 15, 16 und 18, Unterlage drei Monate, Fortbildung 2023 bis 2027, zwei Wochen, vier Wochen) stimmen
mit dem Modell überein, ebenso die Ja- oder Nein-Antworten der Fragen (zu den Zusätzen siehe Fund 6 und 7). Die Abfrage
‚SchischulG Slbg‘ (VwGH) wurde wiederholt: 29 Rechtssätze, keiner zu den §§ 4, 4a, 17 bis 20 oder 22 bis 27. Aus dem
Prüfblatt wurden § 36 Abs 4a und 6, § 37 Abs 9 (Salzburg) und die Anlage (Kärnten) nachgelesen: kein abweichendes
Ergebnis.

## Klasse 1 (falsches Rechtsergebnis)

**1. Verzicht mit späterem Wirksamkeitstermin (`KtnSSchG.Aufsicht.erlischt`).** § 17 Abs 4 K-SSchG: Der Verzicht wird mit
dem Einlangen der schriftlichen Erklärung „wirksam“, „sofern in der Verzichtserklärung nicht ein späterer Zeitpunkt
angegeben ist“. Das Modell kennt nur `verzicht : Bool`. Gegenbeispiel: Verzicht am 1. März mit Wirkung 30. Juni;
`erlischt ⟨2026, 4, 1⟩ false false true` gibt `some true`. Abs 4 fehlt auch unter ‚Nicht modelliert‘ (genannt ist nur
Abs 1). Vorschlag: Einlangen und angegebenen Zeitpunkt als Eingaben führen und `@key 10000216/p17/abs4` setzen.

## Klasse 2 (wesentlich)

**2. Gesellschaft ohne Bewilligung (`KtnSSchG.Gesellschaft.darfAusueben`).** Die Funktion antwortet auf die Frage, ob die
Gesellschaft die Schilehrertätigkeit ausüben darf, allein nach dem Geschäftsführer mit `some ja`. Der Betrieb einer
Schischule braucht eine Bewilligung (§ 1 Abs 1 K-SSchG) samt den sachlichen Anforderungen (§ 4); § 5 Abs 1 regelt eigens
den Antrag einer Gesellschaft. Die Bewilligung ist weder Eingabe noch genannte Annahme. Vorschlag: Eingabe
`bewilligung`, oder Name und Docstring auf die Anforderungen an den Geschäftsführer beschränken und ‚Nicht modelliert‘
ergänzen.

**3. Zehn Wochen als 70 Tage (`SbgSSchG.Begleiter.praxisGenug`, Feld `Bewerber.praxisTage`).** § 22 Abs 2 lit c und
§ 26a Abs 2 lit c verlangen eine „zehnwöchige Tätigkeit“. Das Feld heißt ‚Tage als Lehrkraft‘. Wer zehn Wochen zu je
sechs Tagen unterrichtet hat und 60 eingibt, erhält `nein`. Die Lesart ist genannt, aber kein Satz benennt die
Gegenlesart, und `sbg_begleiter_praxis_grenze` legt 69 als zu wenig fest. Vorschlag: Eingabe ausdrücklich als
Kalendertage der Tätigkeit (einschließlich freier Tage) bezeichnen oder in Wochen führen; für Zählungen in Arbeitstagen
`offen`.

## Klasse 3 (kleiner)

**4. Wertungen als `Bool`.** `Begleiter.Verhalten.voraussetzungWeg` (Wegfall etwa der Verlässlichkeit oder Eignung),
`Aufsicht.widerrufen (voraussetzungWeg : Bool)` und in `untersagungOffenSteht` die Merkmale ‚ungerechtfertigt‘ und
‚mangelhaft‘ sind Wertungen. `SbgSSchG.Erloeschen.entziehen` führt den entsprechenden Umstand als `Wertung`. Eine offene
Verlässlichkeit lässt sich hier nicht eingeben.

**5. Nachsicht bei kurzer Vorpraxis (`SbgSSchG.Ausbildung.praxisErbracht`).** `waehrend = 2`, `davor = 3` gibt `nein`.
§ 18 Abs 3 sagt „Bis zu vier Monate … bei Nachweis einer entsprechenden Praxis“, nicht, dass höchstens die Dauer der
Vorpraxis nachgesehen wird. Für `0 < davor` und zu kurze Vorpraxis wäre `offen` richtig; die Lesart ist derzeit fest
verdrahtet (`sbg_praxis_grenze`).

**6. `frage_sbg_kurs`: ‚ab 2027 ist sie jedenfalls nicht mehr erfüllt‘.** Das gilt nur ohne Aufschub und ohne
Schischulbewilligung. Mit Aufschub gibt `fortbildung` am 1. März 2027 `ja`, mit Schischulbewilligung `befreit`
(beides in `sbg_begleiter_fortbildung_grenze`). Die Annahmen gehören in die Antwort.

**7. `frage_ktn_gmbh_befugnis` gibt eine Lesart als sicher aus.** Dass die Anordnungsbefugnis auch beim Organmitglied (so
der Satz, `.organ`) verlangt ist, ist laut Befund eine Lesart; weder die Antwort noch der Docstring von `darfAusueben`
sagen das. Die Frage nennt auch die Stellung nicht.

**8. Zwei Wochen: Absenden oder Einlangen (`auskunftRechtzeitig`).** Ob `tag` der Tag der Absendung oder des Einlangens
ist, bleibt ungesagt. Nach § 33 Abs 3 AVG zählen Tage des Postlaufs nicht; wer am 14. Tag aufgibt, darf nicht nach dem
Einlangen beurteilt werden, soweit diese Regel gilt. Als Annahme nennen oder offen führen.

## Klasse 4 (Prosa und Abdeckung)

9. Befund ‚Ein nur mangelhaft besuchter Kurs zählt beim Begleiter‘ liest sich als ‚gilt als besucht‘. Gemeint ist: Er
   eröffnet die Untersagung.
10. Befund ‚abseits bei acht‘: Acht gilt nur pistennah; ‚abseits‘ meint in `frage_sbg_abseits` das Gelände darüber
    hinaus, wofür `gruppeZulaessig` `none` gibt.
11. § 4 Abs 2 Satz 2 (sinngemäße Geltung der §§ 13 Abs 3 und 14) ist nicht modelliert, steht nicht unter ‚Nicht
    modelliert‘, und `@key 10001085/p4/abs2` deckt den ganzen Absatz. Auch dass die Anzeige nach § 3 Abs 3 in der
    Eingabe `ausnahme` stecken muss, ist nicht gesagt.
12. ‚Geltungsbeginn‘ (Begleiter) sagt, die Funktionen gäben vor dem 1. Dezember 2018 `none`; `darfUebernehmen`,
    `untersagungOffenSteht` und `praxisGenug` haben keinen Stichtag.
13. `KtnSSchG/Schischulbewilligung.lean`, ‚Nicht modelliert‘: ‚die Anzeigefrist von vier Wochen nicht‘ ist veraltet
    (`KtnSSchG.Gesellschaft.anzeigeRechtzeitig`).
14. `ktn_gesellschaft_anzeige_grenze` prüft nur den Werktag; der beschriebene offene Zeitraum bei freiem Tag hat hier
    kein Beispiel.
15. `unterlageAktuell` gibt für ein Ausstellungsdatum nach der Einbringung `ja`.
16. `frage_ktn_fuenfzehn` nennt die Fertigkeiten (§ 9 Abs 2) nicht, die der Satz mit `ja` voraussetzt. Beim
    Snowboardbegleiter (§ 26b) sagt `fortbildung` nicht, ob `schischulbewilligung` sinngemäß die Snowboardschulbewilligung
    meint.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `KtnSSchG.Aufsicht.verzichtWirksam` (§ 17 Abs 4: Einlangen, späterer Zeitpunkt) mit Satz `ktn_organ_verzicht_grenze`; `erlischt` nimmt den wirksamen Verzicht. |
| 2 | `darfAusueben` heißt jetzt `KtnSSchG.Gesellschaft.geschaeftsfuehrerGenuegt`; Bewilligung und § 4 stehen als nicht geprüft im Docstring und unter „Nicht modelliert“. |
| 3 | `praxisTage`, `alpinTage` und `praxisGenug` sind als Kalendertage der Tätigkeit bezeichnet (Lesart). |
| 4 | `voraussetzungWeg`, `bedarfWeg`, „ungerechtfertigt“ und „mangelhaft“ sind Wertungen. |
| 5 | `praxisErbracht`: reicht die Vorpraxis rechnerisch nicht, ist die Nachsicht `offen`; ohne Vorpraxis `nein`. |
| 6 | Antwort von `frage_sbg_kurs` nennt Aufschub und Schischulbewilligung. |
| 7 | Frage nennt die Stellung; Lesart im Docstring und in der Antwort. |
| 8 | Docstring von `auskunftRechtzeitig` sagt, welcher Tag zählt. |
| 9, 10 | Befunde neu formuliert. |
| 11 | `@key` nur auf § 4 Abs 2 Satz 1; Satz 2 und die Anzeige unter „Nicht modelliert“. |
| 12 | „Geltungsbeginn“ nennt die Funktionen ohne Stichtag. |
| 13 | Verweis in `KtnSSchG/Schischulbewilligung.lean` nachgezogen. |
| 14 | Beispiel für den offenen Zeitraum in `ktn_gesellschaft_anzeige_grenze`. |
| 15 | `unterlageAktuell`: Ausstellung nach Einbringung ergibt `none`. |
| 16 | Antwort von `frage_ktn_fuenfzehn` nennt die Fertigkeiten; Lesart zur Schischulbewilligung im Docstring von `fortbildung`. |
