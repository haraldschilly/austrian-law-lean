# Semantische Gegenprüfung: Pflegekindergeld, Jugendhilferat und Übertragung (Vorarlberg), Beiratsvergütung (Tirol), 2. Jänner 2027

Geprüft: `VbgPflegekindergeldV/Pflegekindergeld.lean`, `VbgKJHRGO/Sitzungen.lean`, `VbgKJHUebertragung/Zustaendigkeit.lean`, `TirKJHBeirat/Verguetung.lean`, `Fragen/KinderJugendhilfeGremien.lean` gegen die Verordnungstexte (`20000418`, `20000420`, `20000421`, `20000720`), Vlbg KJHG (`20000417`), § 10 TKJHG und § 29 KJHG zu früheren Stichtagen. Nicht gebaut; vier `#eval` gegen den vorhandenen Build. Keine Rechtsauskunft.

## Unabhängig beantwortet (vor dem Öffnen der Module)

März-Geburtstag: ja, ganzer März. Kinderbetreuungsgeld: nein (442, im Jänner 2026 noch 435). Beginn am 16.: nein, 450 von 900 Euro. Nachzahlung im Folgemonat: ja. Unterstützung nach § 27 Abs 3 im Jahr 2027 und Tageseltern Ende 2026: Bezirkshauptmannschaft. 7 von 15: nicht beschlussfähig. Antrag 12 Tage vorher: muss nicht aufgenommen werden. Kraft Funktion bestellt: keine Entschädigung. Tiroler Anwältin (lit k): keine Vergütung. Drei Stunden: offen. Dabei als Prüfstellen notiert: § 29 Abs 7 gibt es im geltenden KJHG nicht, die „Abschnitte 4 bis 6“ ebenso wenig; Ersatzmitglieder in Tirol; höchstens 15 Mitglieder. Alle Antworten stimmen mit den Fragen überein.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (sachlicher Widerspruch)

**1. Die Ausnahme „§ 29 mit Ausnahme des Abs. 7“ läuft ins Leere, das Modell überträgt die ausgenommene Materie.** `uebertragen`, `zustaendigkeit`, Satz `ueb_adoption_ausnahme`. § 29 KJHG hat seit LGBl. Nr. 44/2025 nur Abs 1 bis 6 (`LVB40045235`); der frühere Abs 7 (grenzüberschreitende Adoption, `LVB40005946`) ist wortgleich Abs 6. Gegenbeispiel: `zustaendigkeit ⟨2027,1,2⟩ 29 6 = .bezirkshauptmannschaft`, während der Satz für den nicht vorhandenen Abs 7 „bleibt bei der Landesregierung“ beweist. Vorschlag: ab der neuen Fassung von § 29 für Abs 6 ein offener Ausgang (Wortlaut: übertragen; erkennbar gemeint: ausgenommen), Abs 7 „gibt es nicht“; Spannung bzw. Eintrag unter `site/fehler/` mit Issue. Dasselbe prüfen für § 1 Abs 2 „Abschnitten 4 bis 6“: das KJHG hat fünf Abschnitte, § 33 Abs 5 sagt „3 bis 5“.

**2. COVID-Regel macht jedes späte „nein“ zu „offen“, ohne Ende.** `mitFruehjahr2020`, `einberufungBinnenDrei`, `niederschriftFrist`. Docstring: „offen (bis zum verlängerten Ende)“; der Code kennt kein verlängertes Ende. Gegenbeispiel: `einberufungBinnenDrei ⟨2020,4,1⟩ ⟨2025,1,1⟩ = .offen`, `niederschriftFrist ⟨2020,3,10⟩ ⟨2026,1,1⟩ = .offen`. Vorschlag: spätestes Ende unter Hemmung oder Unterbrechung rechnen, danach `nein`.

**3. Unmögliche Mitgliederzahlen gehen durch; § 2 GO ist nicht „keine Rechenregel“.** `beschlussfaehigAm`, `einberufungspflicht`; PRUEFBLATT Zeile § 2. § 2 Abs 1 (und § 8 Abs 4 KJHG) ergibt höchstens 15 Mitglieder. Gegenbeispiel: `beschlussfaehigAm ⟨2027,1,2⟩ 40 20 true false = some true`. Vorschlag: `none` bei `15 < mitglieder`, Grenzsatz 15/16.

**4. Tirol: Ersatzmitglieder nur bei Vertretung.** `verguetung`. § 10 Abs 9 TKJHG: Der Anspruch gilt für Ersatzmitglieder nur, „wenn sie in Vertretung von Mitgliedern tätig werden“. Gegenbeispiel: Ersatzmitglied der lit e sitzt neben dem Mitglied, `verguetung .e false true 90 = .betrag 2800`. Vorschlag: Eingabe Mitglied / vertretendes / nicht vertretendes Ersatzmitglied.

## Klasse 3 (überzogen, fehlende Fälle)

**5. Erster Monat meist ohne Antwort.** `ersterMonat`. Bei 802, 902 und 1142 Euro geht der Anteil nur auf, wenn `31 − t` durch 3 teilbar ist: `ersterMonat 80200 15 = none`, obwohl der Anspruch (16/30) feststeht; `none` heißt hier zugleich „Tag 31“ und „kein Tag“. Vorschlag: Anteil als `Rat` ausgeben, nur die Rundung offen lassen.

**6. Antwortzeilen ohne Satz.** `gremien_frage_antrag_vorlauf`: „In der Sitzung selbst kann der Punkt noch mit zwei Dritteln aufgenommen werden“ beweist der Satz nicht, und die Bedingung „am Beginn der Sitzung beantragt“ (§ 5 Abs 2) fehlt. `jugendhilfe_frage_unterstuetzung`: „nur die Festlegung der Höhe … bleibt“ zeigt nur `ueb_pflegekindergeld_absatz2`, der Satz der Frage prüft allein Abs 3. Vorschlag: Konjunktionen ergänzen, Wortlaut nachziehen.

**7. Nicht genannt.** Ersatz der Barauslagen und Reisekosten (§ 10 Abs 8 Satz 1 TKJHG) und § 4 KJHG (Aufenthalt in Vorarlberg als Voraussetzung jeder Leistung, von `monatsbetrag` nicht gefragt) fehlen unter „Nicht modelliert“ bzw. als Annahme. Der Befund „auch wenn der Geburtstag am Monatsletzten liegt“ steht auf einem Zahlenbeispiel (`hoeherer_betrag_ganzer_monat`).

## Klasse 4 (Unschärfen)

**8.** `niederschriftGenehmigt`: Docstring „§ 6 Abs 4 Satz 2“, richtig Satz 1. `genugAnwesend` trägt `@key …/p2…/abs1`, bildet die Zusammensetzung aber nicht ab. Lesart „Fristen in Tagen“: „Samstag … nicht entschieden“, `vorlaufEnde` entscheidet den Samstag (keine Verschiebung). Tiroler Kopf: die Vergütung steht heute in § 10 Abs 8 (nicht Abs 6, „Abs 3 bis 6“ ist veraltet). Köpfe nennen interne Dateien (`state/topics/…`, Cache-Datei). `nachzahlungRechtzeitig` nimmt Monat 0 und 13 an.

## PRUEFBLATT und Judikatur

§ 1 GO (Aufgabe): zu Recht ohne Rechenregel. § 2 GO: nein, siehe Fund 3. § 2 Tirol: „am Ende eines jeden Jahres“ ist eine Fälligkeit wie die modellierte in § 2 der Pflegekindergeldverordnung; vertretbar, aber uneinheitlich. Wiederholt: Suchworte „Pflegekindergeld UND Vorarlberg“, LVwG 1 Treffer (LVwG-371-1/2021-R20), VwGH 0; stimmt mit dem Kopf überein. `ABGLEICH.md` zu § 29 übernimmt „Abs 7“ ohne Blick ins Gesetz (Fund 1).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `zustaendigkeit`: § 29 Abs 6 seit 5. 9. 2025 `verweisOffen`, Abs 7 `nichtGeregelt`, davor wie bisher; `ueb_adoption_ausnahme` neu. Im Kopf beschrieben. Der Verweis auf „Abschnitte 4 bis 6“ steht unter „Nicht modelliert“. Ein Eintrag unter `site/fehler/` braucht ein Issue und ist offen. |
| 2 | `mitFruehjahr2020` begrenzt auf eine ab 1. 5. 2020 neu laufende Frist; `kjhr_fruehjahr_2020`. |
| 3 | `hoechstMitglieder`, `none` über 15; `kjhr_hoechstens_fuenfzehn`; Prüfblatt berichtigt. |
| 4 | `verguetung` hat die Eingabe `mitgliedOderVertretung`; `tirol_ersatz_ohne_vertretung`. |
| 5 | `dreissigstel` gibt den gezählten Anteil auch ohne ganze Cent; `ersterMonat` rundet weiterhin nicht. |
| 6 | Beide Fragen beweisen jetzt, was die Antwort sagt; „am Beginn der Sitzung“ ergänzt. |
| 7 | Barauslagen und § 4 KJHG genannt; `stufe_tag_egal` allgemein bewiesen. |
| 8 | Satznummer, `@key`, Samstag, Ermächtigung in Tirol und interne Pfade berichtigt; `nachzahlungRechtzeitig` weist Monat 0 und 13 ab. § 2 Tirol bleibt ohne Rechenregel: „am Ende eines jeden Jahres“ nennt keinen Tag. |


## Zweite Gegenprüfung (frischer Gutachter)

### Zweite Gegenprüfung: Pflegekindergeld, Jugendhilferat, Übertragung (Vorarlberg), Beiratsvergütung (Tirol)

Gegen die Verordnungstexte (`20000418`, `20000420`, `20000421`, `20000720`), frühere Fassungen und Teile des Vlbg KJHG
aus dem Zwischenspeicher. Nicht gebaut, RIS nicht abgefragt. Keine Rechtsauskunft.
Nicht nachprüfbar (Text nicht im Zwischenspeicher): §§ 27 und 33 Vlbg KJHG, § 10 TKJHG (Buchstaben lit a bis l, Abs 8 und 9).

#### Vorab beantwortet (ohne Antworten und Rümpfe)
März-Geburtstag: ganzer März höher. Kinderbetreuungsgeld: Abzug (Jänner 2026 435, ab Februar 442). Beginn am 16.:
15/30. Nachzahlung im Folgemonat: ja. Tageseltern Ende 2026: BH. 7 von 15: nein. Antrag 12 Tage vorher: kein Muss,
aber § 5 Abs 2. Kraft Funktion: nein. Drei Stunden in Tirol: offen. Keine Abweichung im Ergebnis.
Grenzen (10 und 21 Tage zurück, 2/3 von 15 = 10, Hälfte = 8, Richtsätze je Februar, Geburt am Ersten) stimmen.

#### Klasse 1
Kein Fund.

#### Klasse 2
Kein Fund.

#### Klasse 3
**1. COVID-Regel ohne Begründung auf Fristen des Rates angewendet.** `mitFruehjahr2020`, `einberufungBinnenDrei`,
`niederschriftFrist`. Der Kopf sagt nur, sie sei „angewendet“, nicht warum das COVID-19-VwBG (nach seinem Titel für
Verwaltungsverfahren) Einberufung und Niederschrift eines Beirats erfasst. `einberufungBinnenDrei ⟨2020,4,1⟩
⟨2020,5,22⟩ = .offen`, nach der GO allein wäre es „nein“. Vorschlag: als offene Lesart mit Gegenlesart unter
„Lesarten“ führen oder streichen.

#### Klasse 4
**2.** `TirKJHBeirat`, `## Befunde`: „Die Landesregierung und die Amtsleitungen (lit a bis d)“. Nach dem Dateikopf ist
lit d „drei Vertreterinnen der Bezirksverwaltungsbehörden“, keine Amtsleitung.

**3.** `kjhr_allfaelliges_nie`: „der sonstige Punkt schon“ (einen Beschluss tragen) sagt mehr als `beschlussVerboten
.sonstiger = false`; der Docstring der Definition sagt selbst das Gegenteil („heißt nur, dass dieser Absatz nicht
entgegensteht“). Der Befund „bei jeder Zahl von Stimmen“: die Funktion liest keine Stimmen.

**4.** Fragen beweisen nicht alles, was die Antwort sagt: `jugendhilfe_frage_tageseltern` (nichts zu 2027),
`pflege_frage_geburtstagsmonat` („statt 802“), `gremien_frage_beschlussfaehig` („bei 15 also acht“). Je eine
Konjunktion genügt.

**5.** `pflege_frage_kinderbetreuungsgeld` fragt nach „2026“, die Antwort nennt nur „ab Februar 2026 … 442 Euro“;
im Jänner 2026 sind es 435 Euro (`kbgAbzug`).

**6.** `VbgKJHRGO`, `## Geltungsbeginn`: „Vor diesem Tag sagt das Modell nichts“ gilt nur für `beschlussfaehigAm`;
`einberufungBinnenDrei`, `antragRechtzeitig`, `niederschriftFrist`, `anspruch` antworten auch für 2012.

**7.** `TirKJHBeirat`, Lesart „längstens 2,5 Stunden“: Es fehlt die grammatisch mögliche dritte Lesart, dass der
Zusatz nur zum Betrag der Vorsitzenden gehört (dann 28 Euro auch bei 180 Minuten). `offen` bleibt richtig.

**8.** `TirKJHBeirat`, `## Befunde`: „im Nachtlauf nicht geprüft“ ist ein interner Ausdruck.

#### PRUEFBLATT, drei Abschnitte „ohne Wirkung“ nachgelesen
§ 1 GO (Aufgabe): zu Recht. § 3 Abs 3 GO (Ersatzmitglied verständigen): Pflicht ohne genannte Folge, zu Recht.
§ 5 Abs 3 und 5 GO: Abs 5 ist Verfahren. Abs 3 („unzulässig“) hat eine Rechtsfolge wie der modellierte Abs 4;
die Begründung „ohne Rechtsfolge“ trägt nicht ganz (Klasse 4, mit Fund 3 erledigbar).

#### Vergleich mit `reviews/2027-01-02-jugendhilfe-gremien-vlbg-tirol-fertig.md`
Die dortigen Funde sind, soweit oben nicht genannt, im Code erledigt. Neu sind 1 bis 8.

## Erledigung der zweiten Gegenprüfung

| Fund | Erledigung |
|---|---|
| 1 | Als offene Lesart mit Gegenlesart unter „Lesarten“ geführt. |
| 2 bis 8 | Behoben (Befunde, Docstring, Fragen, Geltungsbeginn, Lesart zu 2,5 Stunden). |
