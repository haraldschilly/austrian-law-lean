# Semantische Gegenprüfung: K-DRG 1994, Ruhestand, Auflösung, Abfertigung, Jubiläum, Urlaubsersatz (2. Jänner 2027)

Geprüft: `KtnDRG/Ruhestand.lean`, `Beendigung.lean`, `Abfertigung.lean`, `Jubilaeum.lean`, `Fragen/KtnDienstrechtEnde.lean`
gegen den Gesetzestext (Gesetzesnummer 20000360, §§ 13 bis 16, 20 bis 22, 149, 165, 165a, 170a, 171, 172, Übergang zu § 15b) und
die früheren Fassungen. Zusätzlich: § 15 in der Fassung vom 1. Juni 2024 (LKT40015348); VwGH zu § 14 wiederholt (24 Treffer);
VwGH zu 62015CJ0341 (2 Treffer). §§ 1 und 22a nachgelesen. Die Verordnungen neben dem Gesetz (Aufwertungszahlen,
Ergänzungszulage, Ausbildungen) berühren das Paket nicht. Die Beispiele zu Klasse 1 und 2 sind, soweit sie Funktionsaufrufe
nennen, mit `#eval` nachgerechnet (außer 2.3 und 2.6, die aus dem Code gelesen sind). Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

### 1.1 Die Jahresfrist für die Erklärung gilt im Modell auch vor 2025
`Ruhestand.wirktBei` (Zeile 232 ff.), damit `korridorWirksam`.
§ 15b Abs 4 Satz 1 („Die Erklärung nach Abs. 1 kann frühestens ein Jahr vor Vollendung … abgegeben werden“) steht erst in der
Fassung ab 1. Jänner 2025 (LKT40018553). LKT40013377 und LKT40015349 kennen keine solche Grenze. `frueh` wird immer gerechnet.
Beispiel: geboren 15. März 1962, Erklärung 10. Jänner 2022 für Ende September 2023 (738. Lebensmonat), K-DRG. Ausgabe `nein`,
richtig `ja`.
Vorschlag: `frueh` nur bei Abgabe ab 1. Jänner 2025, davor `.ja`; Beispiel dazu.

### 1.2 Leitungsfunktion: sechs Monate Wartezeit fehlen (alter § 15b Abs 2a)
`Ruhestand.wartezeitAm`, `Erklaerung`, `korridorWirksam`, `korridorMonat`.
Abs 2a (LKT40013377, LKT40015349, bis 31. Dezember 2024): Bei Beamten mit Leitungsfunktion nach § 13 K-OG wird die Versetzung
„frühestens mit Ablauf des sechsten Monats, der der Abgabe der Erklärung folgt“ wirksam. Das Modell kennt die Leitungsfunktion nur
beim Widerruf.
Beispiel: geboren 10. Jänner 1961, Erklärung 5. April 2022, Leitungsfunktion. Ausgabe `ja` mit Wirksamkeit Juli 2022
(`wirksamBei e 3`), richtig frühestens Ende Oktober 2022.
Vorschlag: Feld `leitungsfunktion` in `Erklaerung`, `wartezeitAm` vor 2025 mit sechs Monaten in diesem Fall.

### 1.3 Urlaubsersatz vor März 2021 bei vorzeitigem Ruhestand durch Erklärung
`Jubilaeum.demGrundeNach` (Zeile 151).
`demGrundeNach ⟨2020,6,30⟩ .vorzeitigAufAntrag false false = false`. Das folgt dem alten Wortlaut (§ 170a Abs 2 Z 2,
LKT40013571), aber VwGH 20. 12. 2022, Ra 2021/12/0040 (zum Tiroler Recht): »Allein der Umstand, dass der Beamte durch Erklärung
vorzeitig in den Ruhestand trat, führt nicht dazu, dass er keinen Anspruch auf Urlaubsersatzleistung hätte (vgl. EuGH 20. Juli
2016, C-341/15, Maschek).« Das Unionsrecht betrifft den unionsrechtlichen Mindesturlaub (vier Wochen; VwGH Ro 2020/12/0013).
Vorschlag: vor März 2021 für diesen Fall (und den Austritt, dort als Analogie bzw. C-233/20) keinen flachen Ausschluss, sondern
`offen`, dazu ein Eintrag `## Spannungen` und ein Praxis- oder Rechtsprechungssatz.

## Klasse 2 (überzogene oder fehlende Bedingung)

### 2.1 § 16: Wiederaufnahme auf § 14 beschränkt
`Ruhestand.wiederaufnahmeNichtAusgeschlossen`.
§ 16 Abs 1: „… wieder in den Dienststand aufgenommen werden, wenn er im Fall des § 14 Abs. 1 seine Dienstfähigkeit wieder erlangt
hat.“ Der Satz nennt eine Bedingung für den Fall des § 14, er beschränkt die Wiederaufnahme nicht ausdrücklich auf diesen Fall.
`… ⟨1975,1,1⟩ ⟨2027,1,10⟩ false .ja .ja .ja = .nein`. Der Docstring („Nur zulässig, wenn die Versetzung nach § 14 Abs 1
erfolgte“) gibt eine Lesart als Wortlaut aus.
Vorschlag: ohne Dienstunfähigkeit entfällt nur das Erfordernis der wiedererlangten Dienstfähigkeit; will das Modell die enge
Lesart behalten, dann `offen` statt `nein` und als Lesart nennen.

### 2.2 Urlaubsersatz bei Entlassung: flaches „nein“ ohne Unionsrecht
`demGrundeNach`, Frage zum Urlaub.
§ 170a Abs 2 Z 2 ist richtig abgeschrieben. EuGH C-233/20 (job-medium) steht aber dem Verlust der Ersatzleistung wegen der Art der
Beendigung entgegen; die Module `TirGVBG/Ende.lean` und `StmkGVBG/Ende.lean` führen das. Hier fehlt jeder Hinweis, und die Frage
sagt „bei Entlassung oder Amtsverlust gibt es nichts“.
Vorschlag: `## Spannungen` (Unionsrecht, Übertragung auf Entlassung und Amtsverlust als Analogie gekennzeichnet); in der Frage
„nach dem Wortlaut“.

### 2.3 Vor März 2021: „sonst“ und „tod“ immer `true`
`demGrundeNach`. LKT40013571 Abs 1 gibt die Leistung nur, „als der Beamte das Unterbleiben des Verbrauchs … nicht zu vertreten
hat“; Abs 2 nennt Fälle mit „insbesondere“. Aus „kein Fall des Abs 2“ folgt also nicht „gebührt“. Beispiel:
`demGrundeNach ⟨2020,6,30⟩ .sonst false false = true`, auch wenn der Beamte den Urlaub aus eigenem Verschulden nicht genommen hat.
Vorschlag: Eingabe `zuVertreten : Wertung` mit Dreiwert-Ergebnis oder der Vorbehalt im Docstring und `offen`.

### 2.4 Offen, wo jede Lesart gleich ausgeht
`Ruhestand.wirktBei` und `amtswegigZulaessig`.
(a) Geboren 30. Juni 1965: `korridorLebensmonat = none` macht alles `offen`, auch wenn die Erklärung nicht schriftlich ist
(`nein` steht fest) oder das Wirksamwerden Ende Dezember 2029 liegt (über 64 Jahre, nach jeder Lesart erfüllt).
(b) `amtswegigZulaessig ⟨1953,1,2⟩ (2027*12) .ja .ja = .offen`: 738 und 739 Lebensmonate sind beide längst vollendet. Das
Beispiel bei Zeile 155 ff. schreibt dieses Ergebnis fest.
Vorschlag: bei `none` beide Zeilenwerte rechnen (738 und 740 bzw. 738 und 739) und nur bei Abweichung `offen`; `schriftlich`
davor prüfen.

### 2.5 Korridorpension und Versetzung nach dem Übertritt
`korridorWirksam` gegen `uebertrittMonat` (§ 13 Abs 1).
`korridorWirksam { musterErklaerung with abgabe := ⟨2034,1,10⟩, bestimmt := some (2035*12) } = .ja`, obwohl
`uebertrittMonat ⟨1969,3,20⟩` März 2034 ergibt: Ab dann ist der Beamte kraft Gesetzes im Ruhestand. Ohne Aufschub (§ 13 Abs 2)
kann die Erklärung nichts mehr bewirken.
Vorschlag: nach dem Übertrittsmonat `offen` (Aufschub als Eingabe) oder als Annahme nennen.

### 2.6 Abfertigung: Probezeit und Austritt schließen sich in der Eingabe aus
`Abfertigung.Ausscheiden`, `gebuehrt`. § 171 Abs 2 lit a („während der Probezeit gelöst“) gilt auch für den Austritt mit Anlass
nach Abs 3. Wer in der Probezeit austritt, kann nur eines angeben; mit `.freiwilligerAustritt` und Anlass kommt `ja`.
Vorschlag: `probezeit` als eigene Eingabe neben der Art des Ausscheidens.

### 2.7 Jubiläumszuwendung: Auszahlung vor dem Jubiläum
`Jubilaeum.auszahlungsMonat`. § 165 Abs 6 schiebt nur hinaus („darf … erst“).
`auszahlungsMonat (2030*12+8) (some (2030*12+1)) none` ergibt Juli 2030, also vor dem Jubiläum im September 2030.
Vorschlag: `naechsterJaennerOderJuli (max anlass (endeFreistellung.getD anlass))`.

## Klasse 3 (Prosa, Tests)

1. Frage zur Korridorpension (`Fragen`, Zeile 19): Gefragt wird „für Ende März 2032“, `musterErklaerung` hat aber
   `bestimmt := none`. Mit `bestimmt = März 2032` wirkt auch die Erklärung vom August 2031 (`ja`). Das zweite Konjunkt beweist nur
   den Fall ohne bestimmten Monat; dort scheitert Februar 2032 am Alter, nicht an der Sechsmonatsfrist. Vorschlag: im Text „ohne
   genannten Monat“ und den Grund (noch nicht 63) nennen.
2. `rueckforderbarTrotzVerjaehrung` ist eine Konstante, `ruhestandAufgeloestDisziplinar` eine Identität (AGENTS.md: kein Modell).
   Vorschlag: mit Eingaben modellieren oder als nicht modelliert mit Grund führen.
3. `ersatz_ist_nie_negativ` spricht über `offeneStunden`, nicht über `ersatz`, steht aber so in der Modultabelle. Vorschlag:
   `offeneStunden_nie_negativ`.
4. § 22a ist mit „keine Frist oder Zahl“ ausgelassen, ordnet aber Rechtsfolgen an (Dienstpflichten ruhen, Bezüge entfallen).
   Vorschlag: kleine Funktion je Grund (lit a, lit b).
5. § 15 (Versetzung durch Erklärung, 780. Lebensmonat samt Tabelle, bis 31. Dezember 2024, LKT40015348) fehlt auch unter
   `## Nicht modelliert`, obwohl das Paket die alten Fassungen von §§ 13, 15b und 170a rechnet. Vorschlag: nennen.
6. `entschaedigungMoeglich`: § 165a Abs 1 verlangt Ausscheiden „durch Versetzung in den Ruhestand“ (oder Tod). Der Parameter
   `ruhestandOderTod` lädt dazu ein, auch den Übertritt nach § 13 mit `true` anzugeben. Vorschlag: `versetzungOderTod` und im
   Docstring sagen, dass der Übertritt kein solcher Fall ist (Lesart).

## Klasse 4 (Kosmetik)

1. `uebertrittMonat` antwortet auch für Übertritte vor 2020 fest, die übrigen Funktionen dort `offen`.
2. Frage zum Urlaub: „außer Krankheit oder Unfall“ lässt das Gebrechen weg.
3. Frage zur Höhe: „nach zwölf Dienstjahren“ statt ‚ruhegenussfähige Gesamtdienstzeit‘ (§ 172 Abs 2).

## Ohne Fund

Tabelle zu § 15a und beide Übergangstabellen zu § 15b (Randtage), § 20 Abs 1 bis 5 (Schlussteil, ein Jahr, sechs Monate,
Ausnahmen), §§ 21 und 22, § 172 Faktoren, § 165a Stufen, § 170a Abs 3 bis 6, Fristende der Verjährung. Nicht gebaut oder
verändert außer dieser Datei.

## Erledigung

| Fund | Behandlung |
|---|---|
| 1.1 Ein-Jahres-Grenze vor 2025 | `wirktBei` wendet sie nur auf Erklärungen ab 1. Jänner 2025 an |
| 1.2 Früherer Abs 2a (Leitungsfunktion) | Feld `leitungsfunktion`; `wartezeitAm` rechnet bis 2024 sechs Monate; Beispiel |
| 1.3 VwGH Ra 2021/12/0040 | `demGrundeNach` gibt beim vorzeitigen Ruhestand `offen`; Eintrag unter Spannungen |
| 2.1 § 16 außerhalb der Dienstunfähigkeit | `offen` statt `nein`, Lesart genannt |
| 2.2 C-233/20 bei Entlassung und Amtsverlust | `offen`, Spannung als Analogie, Frage angepasst |
| 2.3 Vertretenmüssen vor März 2021 | Eingabe `sonstZuVertreten` |
| 2.4 `offen`, wo alle Lesarten übereinstimmen | 30. Juni 1965 und 2. Jänner 1953 werden mit beiden Werten gerechnet |
| 2.5 bestimmter Monat nach dem Übertritt | höchstens `offen` |
| 2.6 Probezeit | eigene Eingabe `waehrendProbezeit` |
| 2.7 Auszahlung vor dem Jubiläum | `max` aus Anlass und Ende der Freistellung |
| 3 Korridorfrage | Frage nennt ‚ohne späteren Termin‘, Antwort den Grund |
| 3 Konstante und Identität | beide Funktionen entfernt, Stellen als nicht modelliert mit Grund |
| 3 Name `ersatz_ist_nie_negativ` | `offeneStunden_nie_negativ` |
| 3 § 22a, § 15 | unter Nicht modelliert genannt |
| 3 `ruhestandOderTod` | Parameter `versetzungInRuhestandOderTod` |
| 4 Übertritt vor 2020 | `none` bis Jahrgang 1954 |
| 4 Fragen | ‚Gebrechen‘ und ‚ruhegenussfähige Gesamtdienstzeit‘ ergänzt |


## Zweite Gegenprüfung (frischer Gutachter)

### Semantische Gegenprüfung (zweite Runde): K-DRG 1994 §§ 13 bis 16, 20 bis 22, 149, 165, 165a, 170a bis 172

Gegen die Texte in `.ris-cache/` und den Übergang im Anhang (LKT40021134). Nichts gebaut; alle Ausgaben sind aus dem Code gelesen, nicht ausgewertet. Keine Rechtsauskunft.

#### Klasse 1 (falsches Ergebnis)
1.1 `KtnDRG.Ruhestand.wirktBei` / `korridorWirksam`: Die Sperre „nach dem Übertritt höchstens offen“ entfällt für am Monatsersten Geborene, weil `uebertrittMonat` dort `none` ist.
Beispiel: Geburt 1. 3. 1969, Abgabe 10. 9. 2031, `bestimmt := some (2040*12)` → `.ja`; der Übertritt liegt im Februar oder März 2034. Vorschlag: bei `none` mit dem späteren der beiden Lesarten-Monate prüfen.

#### Klasse 2 (fehlende Bedingung, Aussage weiter als der Beweis oder das Modell)
2.1 `Ruhestand.amtswegigZulaessig`: kein Vergleich mit § 13. `amtswegigZulaessig ⟨1962,5,15⟩ (2040*12) .ja .ja = .ja`, obwohl der Beamte seit Mai 2027 kraft Gesetzes im Ruhestand ist.
`korridorWirksam` gibt im selben Fall höchstens `.offen`. Vorschlag: dieselbe Übertrittssperre (780. Lebensmonat und 65. Lebensjahr fallen zusammen).
2.2 Frage `frage_ktn_korridor`: „im März 1969 geboren … im August 2031 … darum nicht“ gilt nicht für den 1. 3. 1969. Das 63. Lebensjahr ist dann je nach Lesart schon am 29. 2. 2032 vollendet;
`korridorWirksam { musterErklaerung with geburt := ⟨1969,3,1⟩, abgabe := ⟨2031,8,10⟩ }` ist `.offen`. Vorschlag: „am 20. März 1969 geboren“.
2.3 Kopf `KtnDRG/Ruhestand.lean`, Lesarten: „Widerruf und Wartezeit bei einer Erklärung vor 2025, die ab 2025 wirkt: … wo die Fassungen verschieden ausgehen, ist die Antwort offen.“ Für den Widerruf stimmt das nicht:
`widerrufWirkt` kennt nur den Tag des Widerrufs. `widerrufWirkt ⟨2025,1,5⟩ (2025*12+3) false false false = .nein` (alte Frist 3 Monate: rechtzeitig), `⟨2024,11,30⟩ (2025*12+2)` = `.ja` (6 Monate: zu spät).
Vorschlag: Satz auf die Wartezeit beschränken und die Widerrufslesart (Fassung am Tag des Widerrufs) nennen, oder beide Fristen rechnen.

#### Klasse 3 (Prosa, Lesarten, Gleichlauf)
3.1 `Ruhestand.korridorMonat` rechnet nur mit der Wartezeit am Tag der Erklärung: Abgabe November 2024 → Februar 2025 als feste Zahl, während `korridorWirksam` wegen 3 oder 6 Monaten `.offen` gibt.
3.2 `widerrufWirkt`: Die Unterbrechung im Frühjahr 2020 hängt am Tag des Widerrufs (`< 1. 5. 2020`), nicht wie in `dienstantrittRechtzeitig` und `rueckerstattungVerjaehrt` am Fristende.
Frist bis 31. 3. 2020 (3 Monate, Wirksamwerden Juni 2020), Widerruf 4. 5. 2020 → `.nein`. Umgekehrt sind auch klar rechtzeitige Widerrufe vor Mai 2020 `.offen`; der Docstring sagt beides nicht.
3.3 `frage_ktn_urlaubsersatz`: „Wird Ihr nicht verbrauchter Urlaub ausbezahlt? Ja“ lässt den verfallenen Urlaub weg (§ 170a Abs 3: „nicht verbrauchter und nicht verfallener Anspruch“). Auch „unmissverständlich“ beim Hinwirken fehlt.
3.4 `frage_ktn_abfertigung_kind`: Die Bedingungen nennen die Probezeit nicht (§ 171 Abs 2 lit a); der Satz setzt sie still auf `false`.
3.5 `frage_ktn_verjaehrung`: „vor mehr als drei Jahren … Ja, wenn nichts gehemmt“ gilt nicht am nächsten Werktag nach einem freien Fristende: `verjaehrt ⟨2027,2,9⟩ ⟨2030,2,11⟩ .nein = .offen`. Auch das Frühjahr 2020 bleibt offen.
3.6 `Beendigung.imSperrzeitraum`, `Abfertigung.rueckzuerstatten`: Ende 30. 9. plus sechs Monate endet am 30. 3.; der 31. 3. ist ein festes `nein`. Bei Monatsenden ist „bis Ende März“ vertretbar (bei § 20 als Lesart genannt, aber nicht offen geführt; bei § 172 Abs 4 gar nicht genannt).

#### Klasse 4 (Kosmetik)
4.1 `KtnDRG/Jubilaeum.lean`, letztes `ausmass`-Beispiel: Docstring „halbes Jahr 2027 (182 von 365 Tagen) und voller Urlaub davon verbraucht“, das Beispiel rechnet nichts davon.
4.2 `korridorLebensmonat`: „ab Februar 2026 die Übergangstabelle; der Jänner 2026 … gehört dazu“ widerspricht sich; der Code nimmt die Tabelle ab Jänner 2026.
4.3 `wiederaufnahmeNichtAusgeschlossen`: Satzbau „Außerdem nötig: dienstliche Gründe, das 60. Lebensjahr nicht vollendet ist …“.
4.4 Zeile in `site/beitraege/altersgrenzen/KtnDRG.md`: „mit Ende des Monats, in dem Sie 65 werden“; für am Monatsersten Geborene lässt das Modell den Monat offen.
4.5 `demGrundeNach` vor März 2021: `.tod` und `.sonst` können `.ja` sein, obwohl die alte Fassung keinen Abs 7 (Erben) hat; auch dass Austritt und Entlassung dort `.offen` sind, steht weder im Docstring noch in den Spannungen.
4.6 `auszahlungsMonat`: § 165 Abs 6 nennt nur das Ende von Karenzurlaub und Außerdienststellung; dass Karenz und Hospizfreistellung ebenso zählen, ist eine ungenannte Lesart.
4.7 `verjaehrt`: Art VIII Abs 5 (LGBl 81/2021) rechnet bei nachgerechneten Vordienstzeiten den Zeitraum ab 8. 5. 2019 nicht an; nur pauschal unter „Sonderregeln“ erwähnt, ein `.ja` kann dort falsch sein.

#### Prüfblatt
Nachgesehen: § 22a (Text deckt „gelesen, nicht modelliert“), §§ 20 bis 22 und § 171 („keine frühere Fassung“: im Stand je nur ein Dokument). Kein Widerspruch. Die Rechtsprechungstreffer sind nicht nachgeprüft (kein RIS).
Bei „COVID“ fehlt § 15b Abs 4 (siehe 3.2). Die Funde der ersten Runde sind eingearbeitet; 2.5 dort nur unvollständig (hier 1.1).

## Erledigung der zweiten Gegenprüfung

| Fund | Erledigung |
|---|---|
| 1.1, 2.1 | Behoben: `uebertrittSperreAb` gilt in `korridorWirksam` und `amtswegigZulaessig`, auch bei Geburt am Monatsersten; Beispiel ergänzt. |
| 2.2, 2.3 | Behoben: Frage nennt den 20. März 1969; Lesart zum Widerruf gesondert. |
| 3.1 | Behoben: `korridorMonat` gibt `none`, wenn die Fassungen verschiedene Monate ergeben. |
| 3.2 | Behoben: rechtzeitige Widerrufe sind `ja`; ein `nein` wird bei Fristende im Frühjahr 2020 zu `offen`. |
| 3.3 bis 3.5 | Behoben: Fragen ergänzt. |
| 3.6 | Keine Änderung: Das Monatsende der Frist richtet sich nach der Zahl des Anfangstags (§ 32 Abs 2 AVG, § 902 Abs 2 ABGB). |
| 4.1 bis 4.7 | Behoben (Docstrings, Kopf, Übersichtszeile). |
