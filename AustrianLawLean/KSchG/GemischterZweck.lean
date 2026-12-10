import AustrianLawLean.KSchG.Geltungsbereich

/-!
# Gemischter Zweck: Verbraucher oder Unternehmer bei Verträgen mit beruflichem und privatem Zweck

Fassung: RIS, geltende Fassung vom 6. Dezember 2026, CC BY 4.0: Konsumentenschutzgesetz
(Gesetzesnummer `10002462`) § 1 (`NOR12041200`); Unternehmensgesetzbuch (Gesetzesnummer `10001702`)
§ 343 (`NOR40069956`) und § 344 (`NOR40069957`). Unionsrecht: EUR-Lex, deutsche Fassung, abgerufen am
6. Dezember 2026.

Zitate:
* **§ 1 Abs 1 KSchG:** „Dieses Hauptstück gilt für Rechtsgeschäfte, an denen 1. einerseits jemand, für den
  das Geschäft zum Betrieb seines Unternehmens gehört, (im folgenden kurz Unternehmer genannt) und 2.
  andererseits jemand, für den dies nicht zutrifft, (im folgenden kurz Verbraucher genannt) beteiligt
  sind.“
* **§ 343 Abs 2 UGB:** „Unternehmensbezogene Geschäfte sind alle Geschäfte eines Unternehmers, die zum
  Betrieb seines Unternehmens gehören.“
* **§ 344 UGB:** „Die von einem Unternehmer vorgenommenen Rechtsgeschäfte gelten im Zweifel als zum
  Betrieb seines Unternehmens gehörig.“
* **RL 2011/83/EU (Verbraucherrechte-RL), Erwägungsgrund 17** (ABl L 304 vom 22. 11. 2011, S. 64, Celex
  `32011L0083`): „Die Definition des Verbrauchers sollte natürliche Personen, die außerhalb ihrer
  gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit handeln, umfassen. Wird der
  Vertrag jedoch teilweise für gewerbliche und teilweise für nichtgewerbliche Zwecke abgeschlossen
  (Verträge mit doppeltem Zweck) und ist der gewerbliche Zweck im Gesamtzusammenhang des Vertrags nicht
  überwiegend, so sollte diese Person auch als Verbraucher betrachtet werden.“ Der verfügende Teil
  (Art 2 Nr 1) lautet: „Verbraucher“ ist „jede natürliche Person, die bei von dieser Richtlinie erfassten
  Verträgen zu Zwecken handelt, die außerhalb ihrer gewerblichen, geschäftlichen, handwerklichen oder
  beruflichen Tätigkeit liegen“.
* **RL (EU) 2019/771 (Warenkauf-RL), Erwägungsgrund 22** (ABl L 136 vom 22. 5. 2019, S. 28, Celex
  `32019L0771`; ersetzt die RL 1999/44/EG): „Jedoch sollte es den Mitgliedstaaten bei Verträgen mit
  doppeltem Zweck, wenn der Vertrag teilweise für gewerbliche und teilweise für nichtgewerbliche Zwecke
  geschlossen wird und der gewerbliche Zweck im Gesamtzusammenhang des Vertrags nicht überwiegend ist,
  nach wie vor freistehen, festzulegen, ob und unter welchen Bedingungen diese Person auch als
  Verbraucher betrachtet werden sollte.“ Ebenso RL (EU) 2019/770, Erwägungsgrund 17 (Celex
  `32019L0770`).

Quelle der Normzitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0; der Unionsrechtstexte:
EUR-Lex.

## Rechtsprechung

Abgefragt (alles im RIS selbst gelesen, Entscheidungstexte und Rechtssätze): `ris.py judikatur
"KSchG §1" --gericht Justiz` (67 Treffer); die Rechtssätze RS0065326, RS0062319, RS0115515, RS0065380,
RS0129424 samt Beisätzen; die Entscheidungstexte, die 7 Ob 94/14w oder EuGH C-464/01 (Gruber) zitieren
(RIS-Volltextsuche nach Fundstelle und Schlagworten, Entscheidungen ab 1. 1. 2015). Nur was im Wortlaut
steht; Folgerungen sind als **Anwendung** gekennzeichnet.
* **EuGH C-464/01, Gruber/Bay Wa, 20. 1. 2005** (Art 13 EuGVÜ, Gerichtsstand, `ECLI:EU:C:2005:32`),
  Tenor: „Eine Person, die einen Vertrag abgeschlossen hat, der sich auf einen Gegenstand bezieht, der
  für einen teils beruflich‑gewerblichen, teils nicht ihrer beruflichen oder gewerblichen Tätigkeit
  zuzurechnenden Zweck bestimmt ist, kann sich nicht auf die speziellen Zuständigkeitsvorschriften der
  Artikel 13 bis 15 EuGVÜ berufen, es sei denn, der beruflich‑gewerbliche Zweck ist derart
  nebensächlich, dass er im Gesamtzusammenhang des betreffenden Geschäftes nur eine ganz
  untergeordnete Rolle spielt, wobei die Tatsache, dass der nicht beruflich-gewerbliche Zweck
  überwiegt, ohne Bedeutung ist“. Rn 50: Ergibt sich aus den objektiven Umständen „nicht rechtlich
  hinreichend der Beweis“ eines nicht ganz untergeordneten beruflichen Zwecks, „so ist dieser Vertrag
  grundsätzlich als Verbrauchervertrag im Sinne der Artikel 13 bis 15 EuGVÜ anzusehen“; Rn 51: das
  Gericht prüft dann, ob der Verbraucher bei der anderen Partei durch sein Verhalten „den Eindruck
  erweckt hat, dass er zu beruflich‑gewerblichen Zwecken handelte“.
* **OGH 7 Ob 94/14w, 18. 2. 2015** („Fertigparkett“; `ECLI:AT:OGH0002:2015:0070OB00094.14W.0218.000`),
  Pkt 1.2: „Nach der Rechtsprechung des EuGH (zur Auslegung des Art 13 Abs 1 EuGVÜ) ist bei gemischter
  privater und gewerblicher Tätigkeit ein Geschäft nur dann als Verbrauchergeschäft anzusehen, wenn der
  berufliche Zweck so nebensächlich ist, dass er im Gesamtzusammenhang nur eine ganz untergeordnete
  Rolle spielt“; „Dies steht im Einklang mit der Wertung des österreichischen Gesetzgebers, wonach
  gemäß § 344 UGB von einem Unternehmer vorgenommene Rechtsgeschäfte im Zweifel als zum Betrieb seines
  Unternehmens gehörig gelten.“ Zum Sachverhalt (Versicherungsmakler, Fertigparkett in drei Räumen,
  einer davon sein Arbeitszimmer): „Damit ist keinesfalls davon auszugehen, dass der
  beruflich-gewerbliche Zweck des Parkettankaufs, [...] ganz untergeordnet ist.“ Entschieden wurde
  daran nur, ob die richtlinienkonforme Auslegung des § 932 ABGB für den Kläger beansprucht werden kann
  (Pkt 1.3: nein). Der OGH stellte keine Vorlagefrage.
* **OGH RS0065326** (zu § 1 Abs 1 Z 1 KSchG und § 344 UGB, jüngste Entscheidung im Rechtssatz
  8 Ob 46/17y vom 25. 10. 2017): „Geschäfte, die ein Unternehmer abschließt, gelten im Zweifel als zum
  Betrieb seines Unternehmens gehörig.“ Beisatz T2 (seit 5 Ob 113/09t vom 24. 11. 2009; 6 Ob 93/12p;
  7 Ob 94/14w; 8 Ob 46/17y): „Ist eine Zuordnung zum Unternehmen nicht eindeutig herstellbar oder liegt ein
  Geschäft sowohl im privaten als auch im Unternehmensinteresse, kommt § 344 UGB zum Tragen“. Beisatz T3:
  das Gruber-Kriterium („ganz untergeordnete Rolle“). Beisatz T5: Ob der berufliche Zweck „tatsächlich nur
  eine ganz untergeordnete Rolle spielt, hängt ausschließlich von den Umständen des Einzelfalls ab“.
* **OGH 5 Ob 113/09t, 24. 11. 2009** (Reparatur eines Oldtimer-Pkw durch einen Architekten, der ihn auch
  beruflich nutzte; kein Kauf, kein Zweckanteil festgestellt; entscheidend war, dass „gänzlich oder doch fast
  ausschließlich“ private Verwendung nicht einmal behauptet wurde): Zu den Hilfs- und Nebengeschäften eines Unternehmers zählt
  „auch ein für Unternehmenszwecke eines Freiberuflers verwendetes Kraftfahrzeug“.
* **OGH RS0062319** (zu § 344 UGB): „Die Vermutung des § 344 Abs 1 HGB wird nur dadurch widerlegt, dass
  nachgewiesen wird, dass das Geschäft nach objektiven Kriterien (Verkehrsauffassung) ein Privatgeschäft
  war, und dass dieser private Charakter dem Kontrahenten auch erkennbar war.“
* **OGH RS0115515** (zu § 1 Abs 1 Z 2 KSchG, § 30b KSchG; 4 Ob 135/01h, 7 Ob 190/12k, 4 Ob 121/19a): „Gehört
  ein Geschäft nämlich teils zur privaten, teils zur unternehmerischen Sphäre, so ist es zur Gänze als
  Unternehmensgeschäft zu werten.“ **OGH 4 Ob 121/19a, 24. 9. 2019**, Pkt 2 (zwei Geräte, eines für den
  Vater privat): „Gehört aber ein Geschäft teils zur privaten, teils zur unternehmerischen Sphäre, so
  ist es zur Gänze als Unternehmensgeschäft zu werten (RS0115515; vgl RS0065380, RS0112255 [T2]).“
* **OGH RS0065380** (zu § 1 Abs 2 KSchG): Wer nicht als Unternehmer auftritt, ist prima facie als
  Verbraucher anzusehen; wenn der klagende Unternehmer die selbständige Tätigkeit des Vertragspartners nachweist, hat dieser (der sich auf die Verbrauchereigenschaft beruft) zu beweisen,
  „dass das konkrete Geschäft nicht beim Betrieb seines Unternehmens, sondern im Bereich der
  Privatsphäre abgeschlossen worden ist, weil gleich der Vermutung des § 344 HGB davon ausgegangene
  werden darf, dass jedes Geschäft eines Unternehmers im Zweifel im Unternehmensbereich abgeschlossen
  wird.“
* **OGH 6 Ob 119/21z, 22. 12. 2021** (Verbrauchergerichtsstand, Art 17 EuGVVO; ebenso 6 Ob 146/21w,
  8 Ob 71/21f, 5 Ob 223/21m): Das Gruber-Kriterium gilt unverändert; „Ein non liquet geht nach der
  Rechtsprechung des EuGH zu Lasten des Vertragspartners des Verbrauchers“; „Ausgehend von einem
  einheitlichen Rechtsverhältnis kommt eine kompetenzrechtliche Aufteilung in einen unter das
  allgemeine Zuständigkeitsrecht fallenden und einen unter den Verbrauchergerichtsstand zu
  subsumierenden Teil nicht in Betracht“.
* **EuGH C-570/21, 8. 6. 2023** (Klausel-RL 93/13/EWG, Kreditvertrag mit doppeltem Zweck; Wortlaut und
  Folgerungen bei der Spannung zur Verbraucherrechte-RL): Verbraucher auch bei teils beruflichem Zweck, wenn dieser „nicht überwiegt“;
  Gruber (Gerichtsstand) nicht übertragbar (Rn 51).
* **OGH 9 Ob 20/26w, 18. 3. 2026** (Verbandsklage, Strombezugsverträge von Prosumern; im Rechtssatz RS0065380 geführt):
  Rn 13: „Maßgeblich ist letztlich, dass sich eine selbständige wirtschaftliche Tätigkeit in Bezug auf das konkrete Rechtsgeschäft als
  unternehmerisch darstellt“ (RS0065309). Es geht um die Unternehmereigenschaft der Kunden (§ 1 Abs 2 KSchG), nicht um die
  Zuordnung eines Geschäfts mit gemischtem Zweck; zu Gruber oder zur Gänze schweigt die Entscheidung.
* **OGH RS0129424** (zu § 932 Abs 2 ABGB; 9 Ob 64/13x, 7 Ob 94/14w, 3 Ob 213/15t, 1 Ob 209/16s,
  5 Ob 118/21w, 3 Ob 200/25w, 9 Ob 9/26b): Die „richtlinienkonforme Auslegung des § 932 Abs 2 ABGB ist auf Verträge zwischen
  Unternehmern und Verbrauchern (§ 1 KschG) beschränkt“ („gespaltene Auslegung“: das ist etwas anderes
  als die Aufspaltung eines Vertrags nach Zwecken).

**Ob der OGH seit 2015 dabei geblieben ist:** Soweit die genannten Abfragen reichen, hat der OGH bis
Dezember 2026 weder das Überwiegen als Maßstab für § 1 KSchG übernommen noch das Gruber-Kriterium für
das Verbrauchergeschäft aufgegeben noch sich mit der Gegenansicht auseinandergesetzt. Er bleibt bei
(a) dem Gruber-Kriterium im Gerichtsstand (6 Ob 119/21z und die drei Parallelentscheidungen vom
November und Dezember 2021), (b) § 344 UGB beim materiellen Verbrauchergeschäft (jüngste im Rechtssatz RS0065326 geführte
Entscheidung 8 Ob 46/17y, 2017; sie betrifft eine GmbH & Co KG, wiederholt nur § 344 UGB [Beisatz T2] und nennt Gruber nicht; das
Gruber-Kriterium [Beisatz T3] tragen im Rechtssatz nur 5 Ob 113/09t und 6 Ob 238/10h, im Entscheidungstext wendet es zuletzt
7 Ob 94/14w an, 2015) und (c) dem Satz „zur Gänze als
Unternehmensgeschäft“ (4 Ob 121/19a, 2019). Eine Entscheidung, die die Frage ausdrücklich unter
Hinweis auf Erwägungsgrund 17 der Verbraucherrechte-RL behandelt, wurde nicht gefunden (Suche nach
„Erwägungsgrund 17“, „Überwiegensregel“, „Dual-use“; die Suche ist keine Vollständigkeitsgarantie).
Nur zwei Entscheidungen benutzen das Wort („Dual Use“), beide vom OLG Wien: 11 R 8/25i (11. 6. 2025,
§ 344 UGB und Gruber-Kriterium in der Linie von RS0065326) und 16 R 58/26f (29. 6. 2026, Art 17 EuGVVO).

## Spannungen

### Der Wortlaut des § 1 KSchG nennt keine Schwelle, die Rechtsprechung kennt zwei verschiedene
**Art:** Höchstgericht

**Wortlaut:** § 1 Abs 1 Z 1 und 2 KSchG: Unternehmer ist, „für den das Geschäft zum Betrieb seines
Unternehmens gehört“, Verbraucher, „für den dies nicht zutrifft“ (`NOR12041200`). Ob ein teils privates,
teils berufliches Geschäft „zum Betrieb gehört“, sagt der Text nicht.

**Rechtsprechung:** OGH 4 Ob 121/19a, 24. 9. 2019: Ein Geschäft, das „teils zur privaten, teils zur
unternehmerischen Sphäre“ gehört, „ist es zur Gänze als Unternehmensgeschäft zu werten“ (RS0115515).
Dagegen OGH 7 Ob 94/14w, 18. 2. 2015, Pkt 1.2, und RS0065326 [T3]: Verbrauchergeschäft, wenn der berufliche
Zweck „im Gesamtzusammenhang nur eine ganz untergeordnete Rolle spielt“.

**Modell:** Die Lesart `ausschliesslichkeit` entspricht dem ersten, die Lesart `vernachlaessigbar` mit
der Wertung `grenzePromille` dem zweiten Satz. Auf demselben Zweckanteil (etwa 5 Prozent beruflich bei
Grenze 10 Prozent) kommen sie zu verschiedenen Ergebnissen (`lesarten_nicht_gleich`,
`beispiel_ausschliesslich_gegen_vernachlaessigbar`). Das Modell entscheidet nicht, welche gilt; die
Entscheidungen nennen einander nicht.

### Im Zweifel: § 344 UGB sagt Unternehmer, EuGH Gruber im Gerichtsstand sagt Verbraucher
**Art:** Unionsrecht

**Wortlaut:** § 344 UGB: Die von einem Unternehmer vorgenommenen Rechtsgeschäfte „gelten im Zweifel als
zum Betrieb seines Unternehmens gehörig“ (`NOR40069957`).

**Rechtsprechung:** OGH RS0065326 [T2]: „Ist eine Zuordnung zum Unternehmen nicht eindeutig herstellbar
oder liegt ein Geschäft sowohl im privaten als auch im Unternehmensinteresse, kommt § 344 UGB zum
Tragen“; widerlegt wird nur bei objektiver Privatheit, die dem Kontrahenten „auch erkennbar war“
(RS0062319). Dagegen EuGH C-464/01, Rn 50 (Gerichtsstand): Fehlt der Beweis eines nicht ganz
untergeordneten beruflichen Zwecks, „ist dieser Vertrag grundsätzlich als Verbrauchervertrag [...]
anzusehen“, und der OGH wendet das im Gerichtsstand an (6 Ob 119/21z: „Ein non liquet geht [...] zu Lasten
des Vertragspartners des Verbrauchers“). **Einschränkung:** Nach Rn 46 (und 6 Ob 119/21z unmittelbar davor)
obliegt der Person, die sich auf den Verbrauchergerichtsstand beruft, der Beweis, dass der berufliche Zweck „nur eine
ganz untergeordnete Rolle spielt“; der Gegensatz zu § 344 UGB betrifft deshalb nur die Lage, in der objektiv kein nicht
ganz untergeordneter beruflicher Zweck bewiesen ist, nicht jeden Zweifel (die Beweislage ist nicht modelliert).

**Modell:** `zweifel344` und `zweifelGruber` geben bei demselben Beweisstand entgegengesetzte Ergebnisse
(`zweifel_gegensaetzlich`). Der OGH begründet die Gruber-Linie im Fertigparkett-Fall zugleich mit § 344 UGB
(Pkt 1.2, „im Einklang mit der Wertung“); das Modell bildet beides nebeneinander ab, ohne es aufzulösen.

### Die Verbraucherrechte-RL empfiehlt das Überwiegen, die Warenkauf-RL stellt es den Mitgliedstaaten frei
**Art:** Unionsrecht

**Wortlaut:** § 1 Abs 1 KSchG (siehe oben) enthält weder „überwiegend“ noch „untergeordnet“.

**Rechtsprechung:** Erwägungsgrund 17 RL 2011/83/EU (nur Erwägungsgrund; im verfügenden Teil Art 2 Nr 1
steht keine Mischklausel): „[...] und ist der gewerbliche Zweck im Gesamtzusammenhang des Vertrags nicht
überwiegend, so sollte diese Person auch als Verbraucher betrachtet werden.“ Für den Warenkauf und die
digitalen Leistungen sagt Erwägungsgrund 22 RL (EU) 2019/771 (ebenso Erwägungsgrund 17 RL (EU) 2019/770),
es solle den Mitgliedstaaten „nach wie vor freistehen, festzulegen, ob und unter welchen Bedingungen
diese Person auch als Verbraucher betrachtet werden sollte“. § 1 Abs 1 VGG (`NOR40237862`) verweist für
Waren auf „Verbrauchern (§ 1 KSchG)“. **Issue #111, teilweise:** Zur Klausel-RL 93/13/EWG hat der EuGH
entschieden (C-570/21, 8. 6. 2023, Kreditvertrag; EUR-Lex, deutsche Fassung, am 9. 12. 2026 gelesen,
Celex `62021CJ0570`), Art 2 Buchst b RL 93/13 sei so auszulegen, dass eine Person unter den Verbraucherbegriff fällt,
die einen Vertrag abgeschlossen hat, „der teilweise für eine mit ihrer gewerblichen oder beruflichen
Tätigkeit zusammenhängende Verwendung und teilweise für eine nicht mit dieser Tätigkeit zusammenhängende
Verwendung bestimmt ist, wenn der gewerbliche oder berufliche Zweck derart gering ist, dass er im
Gesamtzusammenhang dieses Vertrags nicht überwiegt“ (Tenor Nr 1). Rn 51: Die „enge Auslegung des Begriffs
des Verbrauchers, die im Urteil Gruber zur Bestimmung des Anwendungsbereichs der [...] abweichenden
Zuständigkeitsvorschriften [...] vorgenommen wurde“, könne „nicht entsprechend auf den Begriff des
Verbrauchers im Sinne von Art. 2 Buchst. b der Richtlinie 93/13 erstreckt werden“. Rn 44 beruft sich dafür auf
Erwägungsgrund 17 der RL 2011/83. Das betrifft die Klausel-RL, nicht § 1 KSchG und nicht den Warenkauf; ob und wie der
OGH das auf § 1 Abs 1 KSchG (etwa § 6 KSchG als Umsetzung der RL 93/13) überträgt, ist offen: In den
RIS-Abfragen (Rechtssätze zu KSchG § 1, UGB § 344, RS0065326, RS0115515, RS0065380; Entscheidungen bis Dezember 2026) und per
Websuche wurde keine OGH-Entscheidung gefunden, die C-570/21 zitiert (keine Vollständigkeitsgarantie,
die RIS-Schnittstelle durchsucht keine Entscheidungstexte). Zu 9 Ob 20/26w (18. 3. 2026, Strombezugsverträge von
Prosumern) siehe Rechtsprechung: keine Aussage zum gemischten Zweck.

**Modell:** Das Modell nimmt die Wertung (`Wertung`, `Lesart`) als Parameter und setzt kein Unionsrecht
voraus. `ueberwiegen_gegen_vernachlaessigbar` zeigt, dass die Lesarten bei einem Anteil zwischen Grenze und
der Hälfte auseinandergehen; welche das Unionsrecht verlangt, ist nicht entschieden.

## Befunde

* **Eine Zahl, drei Lesarten (`verbraucherGanz`):** Ausschließlichkeit, Vernachlässigbarkeit und
  Überwiegen sind Schwellen auf demselben Zweckanteil (0, `grenzePromille`, 500 Promille). Die
  Ausschließlichkeit ist die Vernachlässigbarkeit mit Grenze 0 (`ausschliesslichkeit_ist_grenze_null`).
* **Die Verbrauchermengen sind verschachtelt, aber nur unter einer Annahme:** Was die Ausschließlichkeit
  zum Verbraucher macht, macht auch die Vernachlässigbarkeit dazu, und was diese dazu macht, auch das
  Überwiegen (`inklusion_kette`), vorausgesetzt „ganz untergeordnet“ heißt höchstens die Hälfte
  (`grenzePromille ≤ 500`); bei Grenze 600 gilt es nicht (`beispiel_inklusion_ohne_annahme`).
* **Monotonie (`monoton_beruflicher_anteil`, `monoton_grenze`):** Mehr beruflicher Zweck macht nie zum
  Verbraucher; eine großzügigere Wertung nie zum Unternehmer.
* **Abwärtsverträglich mit `KSchG.Geltungsbereich`:** Beim rein privaten Geschäft ist die Partei in
  jeder Lesart Verbraucher (außer als öffentlich-rechtliche Person, `abwaerts_privat`), beim rein
  beruflichen (Grenze unter 1000 Promille) hängt das Ergebnis nur noch von den übrigen Merkmalen ab
  (`abwaerts_beruflich`). `geschaeftGehoertZumBetrieb` ist der Sonderfall 0 oder 1000 Promille
  (`bool_ist_sonderfall`).
* **Fertigparkett, Pkw (Anwendung, Zahlen angenommen):** Bei 333 Promille (ein Raum von dreien, Flächen
  nicht festgestellt) bleibt der Kläger bei jeder Grenze unter 333 Unternehmer und nur beim Überwiegen
  Verbraucher (`fertigparkett_je_nach_lesart`); beim Pkw eines Freiberuflers mit 200 Promille ebenso
  (`pkw_je_nach_lesart`).
* **Aufspaltung ist eine vierte Antwort, keine Schwelle (`einordnungMitAufspaltung`):** Bei teilbarer
  Leistung und gemischtem Zweck teilt sie den Vertrag, sonst fällt sie auf eine Lesart zurück
  (`aufspaltung_nur_bei_teilbarkeit`, `aufspaltung_fertigparkett`).
* **Im Zweifel gibt es zwei Antworten (`zweifel_gegensaetzlich`):** siehe Spannungen.

## Nicht modelliert

* Wie der Zweckanteil zu bestimmen ist (Fläche, Nutzungsstunden, Kosten, „Gesamtbewertung“ nach Inhalt, Art
  und Zweck des Vertrags und den objektiven Umständen, Gruber Rn 47): Er ist ein Eingabewert in Promille.
  Auch ob das Geschäft für den Vertragspartner erkennbar war (Gruber Rn 48 bis 52, RS0062319), kommt nur
  als Wahrheitswert in `zweifel344` und `zweifelGruber` vor; ein Zusammenhang mit dem Zweckanteil wird
  nicht hergestellt.
* Die Wertung „ganz untergeordnet“ (`Wertung.grenzePromille`) ist ein Parameter, kein Zahlenwert der
  Rechtsprechung; die Beispiele verwenden 100 Promille nur zur Illustration.
* Die Überwiegensgrenze von 500 Promille ist die schlichte Lesart von „nicht überwiegend“ (bei Gleichstand
  gilt der Vertrag als nicht überwiegend beruflich); eine Gesamtabwägung ist das nicht.
* Beweislast im Prozess (RS0065264, RS0065380: wer den Schutz des KSchG will, muss ihn behaupten und
  beweisen), Gründungsgeschäfte (§ 1 Abs 3 KSchG, siehe `Geltungsbereich`), Arbeitnehmer und juristische
  Personen, die Frage, wer überhaupt Unternehmer ist (`Geltungsbereich.Partei`).
* Die Rechtsfolgen (Verbrauchergerichtsstand, Gewährleistung, Klauselkontrolle, Rücktrittsrechte): Das
  Modul sagt nur, ob das Geschäft als Verbrauchergeschäft gilt. Die Fälle mit unterschiedlichen
  Rechtsfolgen je Teil (Aufspaltung) sind nur als Ergebniskonstruktor abgebildet.
* Ob die Verbrauchereigenschaft nach dem Recht der Union einheitlich zu bestimmen ist (offene Frage; der EuGH
  hat nur für die Klausel-RL 93/13 entschieden, C-570/21, siehe Spannungen; für den Warenkauf ist keine
  Entscheidung des EuGH bekannt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KSchG.GemischterZweck

open Geltungsbereich

/-! ## Zweckanteil und Wertung -/

/-- Der berufliche Anteil des Zwecks eines Geschäfts in Promille (0 bis 1000). 0 heißt rein privat, 1000
    rein beruflich. Der Anteil ist eine Eingabe: Das Modell sagt nicht, wie er aus Fläche, Nutzung oder
    Kosten zu bestimmen ist (EuGH C-464/01 Rn 47: Gesamtbewertung nach Inhalt, Art und Zweck des Vertrags
    und den objektiven Umständen). -/
structure Zweckanteil where
  /-- Beruflicher Anteil in Promille. -/
  promille : Nat
  /-- Höchstens 1000. -/
  le : promille ≤ 1000
  deriving DecidableEq, Repr

/-- Zweckanteil aus einer beliebigen Zahl; Werte über 1000 werden auf 1000 gekappt. -/
def Zweckanteil.ofNat (n : Nat) : Zweckanteil := ⟨min n 1000, Nat.min_le_right _ _⟩

/-- Rein privater Zweck (0 Promille). -/
def Zweckanteil.rein : Zweckanteil := ⟨0, by decide⟩

/-- Rein beruflicher Zweck (1000 Promille). -/
def Zweckanteil.beruflich : Zweckanteil := ⟨1000, by decide⟩

/-- Die Wertung, wie weit der berufliche Zweck zurückstehen muss, um noch „ganz untergeordnet“ zu sein
    (EuGH C-464/01, OGH 7 Ob 94/14w): bis zu welchem beruflichen Anteil in Promille. Das Gesetz und die
    Rechtsprechung nennen keine Zahl (RS0065326 [T5]: „hängt ausschließlich von den Umständen des
    Einzelfalls ab“); sie ist deshalb ein Parameter. -/
structure Wertung where
  /-- Höchster beruflicher Anteil in Promille, der noch als „ganz untergeordnet“ gilt. -/
  grenzePromille : Nat
  deriving DecidableEq, Repr

/-! ## Die Lesarten (§ 1 Abs 1 Z 1 und 2 KSchG) -/

/-- Die drei Lesarten, wann ein Geschäft mit gemischtem Zweck ein Verbrauchergeschäft ist. -/
inductive Lesart where
  /-- Nur rein privates Handeln: Jeder berufliche Anteil macht zum Unternehmer. OGH RS0115515: „zur Gänze
      als Unternehmensgeschäft zu werten“. -/
  | ausschliesslichkeit
  /-- Vernachlässigbarkeit: Verbraucher, solange der berufliche Zweck „nur eine ganz untergeordnete Rolle
      spielt“ (EuGH C-464/01, Tenor; OGH 7 Ob 94/14w Pkt 1.2). -/
  | vernachlaessigbar
  /-- Überwiegen: Verbraucher, solange der berufliche Zweck „im Gesamtzusammenhang des Vertrags nicht
      überwiegend ist“ (Erwägungsgrund 17 Satz 2 RL 2011/83/EU). -/
  | ueberwiegen
  deriving DecidableEq, Repr

/-- Verbraucher beim ganzen Geschäft nach der gewählten Lesart: Das Geschäft gehört nicht zum Betrieb
    (§ 1 Abs 1 Z 2 KSchG: „für den dies nicht zutrifft“). Ausschließlichkeit: kein beruflicher Anteil;
    Vernachlässigbarkeit: höchstens die Grenze der Wertung; Überwiegen: höchstens die Hälfte (bei 500
    Promille überwiegt der berufliche Zweck nicht). -/
def verbraucherGanz (l : Lesart) (w : Wertung) (z : Zweckanteil) : Bool :=
  match l with
  | .ausschliesslichkeit => decide (z.promille = 0)
  | .vernachlaessigbar => decide (z.promille ≤ w.grenzePromille)
  | .ueberwiegen => decide (z.promille ≤ 500)

/-- Das Ergebnis der Einordnung eines Geschäfts mit gemischtem Zweck. `gespalten` heißt: Der private Teil
    ist Verbrauchergeschäft, der berufliche Teil Unternehmergeschäft (Aufspaltung bei teilbarer
    Leistung). -/
inductive Einordnung where
  /-- Das ganze Geschäft ist ein Verbrauchergeschäft. -/
  | gesamtVerbraucher
  /-- Das ganze Geschäft gehört zum Betrieb. -/
  | gesamtUnternehmer
  /-- Der Vertrag wird nach Zwecken geteilt. -/
  | gespalten
  deriving DecidableEq, Repr

/-- Einordnung des ganzen Geschäfts nach einer Lesart (ohne Aufspaltung). -/
def einordnung (l : Lesart) (w : Wertung) (z : Zweckanteil) : Einordnung :=
  if verbraucherGanz l w z then .gesamtVerbraucher else .gesamtUnternehmer

/-- Aufspaltung bei teilbarer Leistung (Lehre; Kronthaler und Schwangler, RdW 2016, nur nach der Wiedergabe bei
    Huber, ALJ 2018, Fn 154 [dort „RdW 2016, 251“], im Original nicht gelesen; hier nur als Lesart). Die
    Rechtsprechung folgt dem nicht: 4 Ob 121/19a (zwei Geräte in einem Geschäft, eines privat: „zur Gänze als
    Unternehmensgeschäft“) und 6 Ob 119/21z (keine Aufteilung im Verbrauchergerichtsstand). Ist die Leistung teilbar und der Zweck wirklich gemischt (weder 0 noch 1000
    Promille), wird der Vertrag geteilt; sonst gilt die Rückfalllesart. -/
def einordnungMitAufspaltung (rueckfall : Lesart) (w : Wertung) (teilbar : Bool) (z : Zweckanteil) :
    Einordnung :=
  if teilbar && decide (0 < z.promille) && decide (z.promille < 1000) then .gespalten
  else einordnung rueckfall w z

/-- Ob ein Teil des Vertrags Verbrauchergeschäft ist: beim Ganzen nach der Einordnung, beim gespaltenen
    Vertrag der private Teil ja, der berufliche Teil nein. -/
def teilIstVerbrauchergeschaeft (e : Einordnung) (privaterTeil : Bool) : Bool :=
  match e with
  | .gesamtVerbraucher => true
  | .gesamtUnternehmer => false
  | .gespalten => privaterTeil

/-- Anschluss an `KSchG.Geltungsbereich`: Die Partei mit dem Merkmal „Geschäft gehört zum Betrieb“,
    das jetzt aus Lesart, Wertung und Zweckanteil folgt statt von außen gesetzt zu werden. -/
def mitZweck (p : Partei) (l : Lesart) (w : Wertung) (z : Zweckanteil) : Partei :=
  { p with geschaeftGehoertZumBetrieb := !verbraucherGanz l w z }

/-! ## § 344 UGB und der Zweifel -/

/-- § 344 UGB in der Lesart der Rechtsprechung (RS0065326 [T2], RS0062319): Besteht Zweifel über die
    Zuordnung (`zweifel`), gilt das Geschäft als zum Betrieb gehörig (`some true`); die Vermutung ist
    widerlegt (`some false`), wenn das Geschäft objektiv ein Privatgeschäft war und das dem Kontrahenten
    erkennbar war. Ohne Zweifel greift die Vermutung nicht (`none`): Dann entscheiden die Tatsachen. -/
def vermutung344 (zweifel objektivPrivat erkennbar : Bool) : Option Bool :=
  if zweifel then some (!(objektivPrivat && erkennbar)) else none

/-- Der Zweifel nach § 344 UGB, ausgedrückt als Verbrauchergeschäft: `some true` heißt Verbraucher. -/
def zweifel344 (zweifel objektivPrivat erkennbar : Bool) : Option Bool :=
  (vermutung344 zweifel objektivPrivat erkennbar).map (fun b => !b)

/-- EuGH C-464/01 Rn 50 und 51 für den Gerichtsstand: Fehlt der Beweis eines nicht ganz untergeordneten
    beruflichen Zwecks (`beweisFehlt`), ist der Vertrag grundsätzlich Verbrauchervertrag, es sei denn, der
    Verbraucher hat bei der anderen Partei den Eindruck beruflichen Handelns erweckt (`eindruck`). Ist der
    Beweis erbracht, greift die Regel nicht (`none`). -/
def zweifelGruber (beweisFehlt eindruck : Bool) : Option Bool :=
  if beweisFehlt then some (!eindruck) else none

/-! ## Sätze -/

/-- Die Ausschließlichkeit ist die Vernachlässigbarkeit mit Grenze 0. -/
theorem ausschliesslichkeit_ist_grenze_null (w : Wertung) (z : Zweckanteil) :
    verbraucherGanz .ausschliesslichkeit w z = verbraucherGanz .vernachlaessigbar ⟨0⟩ z := by
  simp [verbraucherGanz]

/-- Was die Ausschließlichkeit zum Verbraucher macht, macht auch die Vernachlässigbarkeit dazu
    (bei jeder Wertung). -/
theorem inklusion_ausschliesslich_vernachlaessigbar (w : Wertung) (z : Zweckanteil)
    (h : verbraucherGanz .ausschliesslichkeit w z = true) :
    verbraucherGanz .vernachlaessigbar w z = true := by
  simp [verbraucherGanz] at h ⊢
  omega

/-- Was die Vernachlässigbarkeit zum Verbraucher macht, macht auch das Überwiegen dazu, wenn „ganz
    untergeordnet“ höchstens die Hälfte bedeutet (Annahme der Wertung, nicht des Gesetzes). -/
theorem inklusion_vernachlaessigbar_ueberwiegen (w : Wertung) (hw : w.grenzePromille ≤ 500)
    (z : Zweckanteil) (h : verbraucherGanz .vernachlaessigbar w z = true) :
    verbraucherGanz .ueberwiegen w z = true := by
  simp [verbraucherGanz] at h ⊢
  omega

/-- Die Kette der Verbrauchermengen: Ausschließlichkeit ⊆ Vernachlässigbarkeit ⊆ Überwiegen. -/
theorem inklusion_kette (w : Wertung) (hw : w.grenzePromille ≤ 500) (z : Zweckanteil)
    (h : verbraucherGanz .ausschliesslichkeit w z = true) :
    verbraucherGanz .vernachlaessigbar w z = true ∧ verbraucherGanz .ueberwiegen w z = true :=
  have h2 := inklusion_ausschliesslich_vernachlaessigbar w z h
  ⟨h2, inklusion_vernachlaessigbar_ueberwiegen w hw z h2⟩

/-- Mehr beruflicher Zweck macht nie zum Verbraucher: Ist das Geschäft mit dem größeren beruflichen Anteil
    Verbrauchergeschäft, dann auch das mit dem kleineren (jede Lesart, jede Wertung). -/
theorem monoton_beruflicher_anteil (l : Lesart) (w : Wertung) (z z' : Zweckanteil)
    (h : z.promille ≤ z'.promille) (hv : verbraucherGanz l w z' = true) :
    verbraucherGanz l w z = true := by
  cases l <;> simp [verbraucherGanz] at hv ⊢ <;> omega

/-- Eine großzügigere Wertung („ganz untergeordnet“ reicht weiter) macht nie zum Unternehmer. -/
theorem monoton_grenze (w w' : Wertung) (h : w.grenzePromille ≤ w'.grenzePromille) (z : Zweckanteil)
    (hv : verbraucherGanz .vernachlaessigbar w z = true) :
    verbraucherGanz .vernachlaessigbar w' z = true := by
  simp [verbraucherGanz] at hv ⊢
  omega

/-- Abwärtsverträglichkeit, privat: Beim rein privaten Geschäft ist die Partei in jeder Lesart und bei
    jeder Wertung Verbraucher, außer sie ist eine juristische Person des öffentlichen Rechts
    (§ 1 Abs 2 Satz 2 KSchG). -/
theorem abwaerts_privat (p : Partei) (l : Lesart) (w : Wertung) :
    istUnternehmer (mitZweck p l w Zweckanteil.rein) = p.oeffentlichRechtlich := by
  cases l <;> simp [istUnternehmer, mitZweck, verbraucherGanz, Zweckanteil.rein]

/-- Abwärtsverträglichkeit, beruflich: Beim rein beruflichen Geschäft (Grenze unter 1000 Promille) ist
    das Ergebnis genau das der Partei mit `geschaeftGehoertZumBetrieb := true`. -/
theorem abwaerts_beruflich (p : Partei) (l : Lesart) (w : Wertung) (hw : w.grenzePromille < 1000) :
    mitZweck p l w Zweckanteil.beruflich = { p with geschaeftGehoertZumBetrieb := true } := by
  cases l <;> simp [mitZweck, verbraucherGanz, Zweckanteil.beruflich] <;>
    exact decide_eq_false (by omega)

/-- Das bisherige `Bool` der `Geltungsbereich` ist der Sonderfall 0 oder 1000 Promille: Zu jedem Wert gibt
    es einen Zweckanteil, bei dem `mitZweck` genau diesen Wert setzt (jede Lesart, Grenze unter 1000). -/
theorem bool_ist_sonderfall (p : Partei) (l : Lesart) (w : Wertung) (hw : w.grenzePromille < 1000)
    (b : Bool) : ∃ z : Zweckanteil, mitZweck p l w z = { p with geschaeftGehoertZumBetrieb := b } := by
  cases b
  · exact ⟨Zweckanteil.rein, by cases l <;> simp [mitZweck, verbraucherGanz, Zweckanteil.rein]⟩
  · exact ⟨Zweckanteil.beruflich, abwaerts_beruflich p l w hw⟩

/-- Der Wortlaut legt die Lesart nicht fest: Es gibt Zweckanteile, bei denen Ausschließlichkeit und
    Überwiegen verschieden entscheiden (bei jeder Wertung). -/
theorem lesarten_nicht_gleich (w : Wertung) :
    ∃ z : Zweckanteil, verbraucherGanz .ausschliesslichkeit w z ≠ verbraucherGanz .ueberwiegen w z :=
  ⟨⟨300, by decide⟩, by simp [verbraucherGanz]⟩

/-- Aufspaltung gibt es nur bei teilbarer Leistung. -/
theorem aufspaltung_nur_bei_teilbarkeit (r : Lesart) (w : Wertung) (z : Zweckanteil) :
    einordnungMitAufspaltung r w false z ≠ .gespalten := by
  simp [einordnungMitAufspaltung, einordnung]
  split <;> simp

/-- Beim rein privaten oder rein beruflichen Geschäft ändert die Aufspaltung nichts. -/
theorem aufspaltung_rein_unveraendert (r : Lesart) (w : Wertung) (t : Bool) (z : Zweckanteil)
    (h : z.promille = 0 ∨ z.promille = 1000) :
    einordnungMitAufspaltung r w t z = einordnung r w z := by
  unfold einordnungMitAufspaltung
  rcases h with h | h <;> simp [h]

/-- Beim gespaltenen Vertrag ist der private Teil Verbrauchergeschäft, der berufliche nicht. -/
theorem gespalten_teile :
    teilIstVerbrauchergeschaeft .gespalten true = true ∧
    teilIstVerbrauchergeschaeft .gespalten false = false := by decide

/-- Im Zweifel gibt es zwei Antworten: Wo es nach § 344 UGB (ohne Widerlegung) heißt „gehört zum
    Betrieb“, heißt es nach EuGH Gruber Rn 50 (ohne erweckten Eindruck) „Verbrauchervertrag“. -/
theorem zweifel_gegensaetzlich :
    zweifel344 true false false = some false ∧ zweifelGruber true false = some true := by decide

/-- Die Vermutung des § 344 UGB greift ohne Zweifel nicht. -/
theorem kein_zweifel_keine_vermutung (o e : Bool) : vermutung344 false o e = none := rfl

/-- Die Vermutung wird nur widerlegt, wenn das Geschäft objektiv privat war und das dem Kontrahenten
    erkennbar war (RS0062319). -/
theorem vermutung_nur_bei_objektiv_und_erkennbar (o e : Bool) :
    vermutung344 true o e = some false ↔ (o = true ∧ e = true) := by
  cases o <;> cases e <;> simp [vermutung344]

/-! ## Nicht-Leerheit: Beispiele -/

/-- Eine Illustration für die Wertung „ganz untergeordnet“: 100 Promille. Keine Zahl der
    Rechtsprechung. -/
def wertung100 : Wertung := ⟨100⟩

/-- Fertigparkett (OGH 7 Ob 94/14w): ein Zimmer von dreien beruflich genutzt, hier als Drittel gezählt
    (333 Promille). Die Flächen sind im Urteil nicht festgestellt; die Zahl ist angenommen. -/
def fertigparkett : Zweckanteil := ⟨333, by decide⟩

/-- Pkw eines Freiberuflers, auch für Berufsfahrten genutzt (angenommen: 200 Promille). -/
def pkwFreiberufler : Zweckanteil := ⟨200, by decide⟩

/-- Eine Fotokamera für Urlaub und gelegentliche Aufträge (angenommen: 50 Promille). -/
def kamera : Zweckanteil := ⟨50, by decide⟩

example : verbraucherGanz .ausschliesslichkeit wertung100 kamera = false := by decide
example : verbraucherGanz .vernachlaessigbar wertung100 kamera = true := by decide
example : verbraucherGanz .ueberwiegen wertung100 kamera = true := by decide
example : verbraucherGanz .ausschliesslichkeit wertung100 Zweckanteil.rein = true := by decide
example : verbraucherGanz .ueberwiegen wertung100 Zweckanteil.beruflich = false := by decide

/-- Dieselbe Zahl, verschiedene Antworten: Ausschließlichkeit gegen Vernachlässigbarkeit (Kamera). -/
theorem beispiel_ausschliesslich_gegen_vernachlaessigbar :
    einordnung .ausschliesslichkeit wertung100 kamera = .gesamtUnternehmer ∧
    einordnung .vernachlaessigbar wertung100 kamera = .gesamtVerbraucher := by decide

/-- Vernachlässigbarkeit gegen Überwiegen, wo der berufliche Anteil zwischen Grenze und Hälfte liegt. -/
theorem ueberwiegen_gegen_vernachlaessigbar :
    einordnung .vernachlaessigbar wertung100 ⟨400, by decide⟩ = .gesamtUnternehmer ∧
    einordnung .ueberwiegen wertung100 ⟨400, by decide⟩ = .gesamtVerbraucher := by decide

/-- Die Annahme `grenzePromille ≤ 500` der Inklusion ist nötig: Bei Grenze 600 ist ein Geschäft mit 550
    Promille beruflich vernachlässigbar, aber überwiegend beruflich. -/
theorem beispiel_inklusion_ohne_annahme :
    verbraucherGanz .vernachlaessigbar ⟨600⟩ ⟨550, by decide⟩ = true ∧
    verbraucherGanz .ueberwiegen ⟨600⟩ ⟨550, by decide⟩ = false := by decide

/-- Fertigparkett: Bei jeder Grenze unter 333 Promille (der OGH hielt den beruflichen Zweck für
    „keinesfalls [...] ganz untergeordnet“) ist der Käufer Unternehmer; nur beim Überwiegen Verbraucher. -/
theorem fertigparkett_je_nach_lesart (w : Wertung) (hw : w.grenzePromille < 333) :
    einordnung .ausschliesslichkeit w fertigparkett = .gesamtUnternehmer ∧
    einordnung .vernachlaessigbar w fertigparkett = .gesamtUnternehmer ∧
    einordnung .ueberwiegen w fertigparkett = .gesamtVerbraucher := by
  have h : ¬ 333 ≤ w.grenzePromille := by omega
  simp [einordnung, verbraucherGanz, fertigparkett, h]

/-- Pkw eines Freiberuflers: Bei jeder Grenze unter 200 Promille Unternehmer, außer beim Überwiegen. -/
theorem pkw_je_nach_lesart (w : Wertung) (hw : w.grenzePromille < 200) :
    einordnung .vernachlaessigbar w pkwFreiberufler = .gesamtUnternehmer ∧
    einordnung .ueberwiegen w pkwFreiberufler = .gesamtVerbraucher := by
  have h : ¬ 200 ≤ w.grenzePromille := by omega
  simp [einordnung, verbraucherGanz, pkwFreiberufler, h]

/-- Aufspaltung beim Fertigparkett, wenn die Leistung als teilbar gilt: Der Vertrag wird geteilt; ohne
    Teilbarkeit gilt die Rückfalllesart. -/
theorem aufspaltung_fertigparkett :
    einordnungMitAufspaltung .vernachlaessigbar wertung100 true fertigparkett = .gespalten ∧
    einordnungMitAufspaltung .vernachlaessigbar wertung100 false fertigparkett = .gesamtUnternehmer ∧
    einordnungMitAufspaltung .ueberwiegen wertung100 false fertigparkett = .gesamtVerbraucher := by decide

/-- Abwärtsverträglich, Beispiel: Die Küchenstudio-Inhaberin mit dem Geschäft rein beruflich bleibt in
    jeder Lesart Unternehmerin, ein Gründungsgeschäft bleibt Verbrauchergeschäft. -/
example : istUnternehmer (mitZweck kuechenstudio .ueberwiegen wertung100 Zweckanteil.beruflich) = true := by
  decide

example : istUnternehmer (mitZweck kuechenstudio .vernachlaessigbar wertung100 kamera) = false := by
  decide

example : istUnternehmer (mitZweck kuechenstudio .ausschliesslichkeit wertung100 kamera) = true := by
  decide

example : istUnternehmer (mitZweck gruenderin .ueberwiegen wertung100 Zweckanteil.beruflich) = false := by
  decide

/-- Beispiele für die Entscheidungsfunktionen des Zweifels (jeder Ausgang). -/
example : vermutung344 true false false = some true := by decide
example : vermutung344 true true true = some false := by decide
example : vermutung344 true true false = some true := by decide
example : vermutung344 false true true = none := by decide
example : zweifelGruber true true = some false := by decide
example : zweifelGruber false false = none := by decide

end AustrianLawLean.KSchG.GemischterZweck
