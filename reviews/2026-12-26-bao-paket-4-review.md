# Review BAO-Paket 4 (§§ 130 bis 160), Branch bao-4

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, nur gelesen, nichts gebaut. Stand 26. Dezember 2026. Pfade relativ zu `AustrianLawLean/`.

**Ergebnis: so nicht mergen.** K1: 9, K2: 9, K3: 8, K4: 7.

## Offene Fragen an den Autor
- § 153b Abs 4 Z 3: Gibt es Materialien zu ‚in den beiden Wirtschaftsjahren‘? Ich habe keine gelesen. Näher liegt ‚jedes Jahr für sich‘ (Umsatzerlöse sind eine Jahresgröße); ‚offen‘ ist vertretbar, gehört dann aber unter `## Spannungen`.
- § 156 Abs 3: Der Beginn der zwei Wochen ist gewählt (ab Anordnung). Sollte er nicht Eingabe sein?

## K1: falsches Rechtsergebnis

**K1.1 Verbrauchsteuerprüfung: Wiederholungsverbot angewendet.** `BAO/Aussenpruefung147.lean:119, 127, 137, 222`
§ 151: „Die §§ 148 bis 150 gelten nicht für Prüfungen der nach den Verbrauchsteuervorschriften zu führenden Aufzeichnungen.“
`bao_wiederholungsregelGilt .verbrauchsteuer = true` ist sogar bewiesen; `bao_auftragZulaessig .verbrauchsteuer … zeitraumGeprueft` ergibt `false`; `bao_auftragVollstaendig .verbrauchsteuer` verlangt Abgabenarten und Zeiträume. Ankündigung und Rechtsmittelausschluss kennen keine Prüfungsart.
Vorschlag: § 151 auf alle §-148-Funktionen anwenden (dort ‚nicht anwendbar‘), Satz und Beispiele ändern.

**K1.2 Prüfung nach § 99 Abs 2 FinStrG fehlt.** `BAO/Aussenpruefung147.lean:176, 222, 253`; `Fragen/SteuererklaerungUndBetriebspruefung.lean:63, 75`
§ 99 Abs 2 letzter Satz FinStrG: „Die einschränkenden Bestimmungen des § 148 Abs. 3 und 5 BAO gelten für Prüfungen gemäß diesem Absatz nicht.“
Das Modell verbietet die zweite Prüfung auch hier, und die Frage sagt ‚Nein, außer … § 148 Abs 3‘. `FinStrG/Auskunft.lean` sagt das Gegenteil (Widerspruch im Projekt). Auch der zitierte Rechtssatz RA2019160205.L03 sagt, dass § 148 Abs 5 dort nicht gilt; 2007/15/0140 allein führt in die Irre.
Vorschlag: eigene Prüfungsart; in der Antwort die Finanzstrafprüfung als Ausnahme nennen.

**K1.3 § 153j: falsche Prüfungsjahre.** `BAO/BegleitendeKontrolle153a.lean:491, 496`
„Sie umfasst die letzten drei Jahre vor der Antragstellung, für die bereits eine Abgabenerklärung abgegeben worden ist, wenn nicht bereits eine Außenprüfung stattgefunden hat.“
Das Modell filtert starr die drei Kalenderjahre vor dem Antrag. Fehlt für 2027 die Erklärung (Antrag Anfang 2028), sind es die Jahre 2024 bis 2026, nicht 2025 und 2026. Der Satz mit Ergebnis `[2026]` beweist den Fehler; 2024 fehlt.
Vorschlag: die letzten drei Jahre mit Erklärung suchen, dann geprüfte abziehen.

**K1.4 § 153g Abs 2: Antrag eines einzelnen Unternehmers endet nicht.** `BAO/BegleitendeKontrolle153a.lean:453`
„Stellt ein einzelner Unternehmer des Kontrollverbunds den Antrag, die begleitende Kontrolle zu beenden, hat das Finanzamt für Großbetriebe den Bescheid gemäß § 153d Abs. 1 insoweit abzuändern, …“
`bao_ende153g false false false false = .dauertAn`; es gibt keine Eingabe für den Einzelantrag. Die `@nicht-modelliert`-Begründung (‚bloßes Datum‘) trägt nicht: Es ist ein Anspruch.
Vorschlag: Antragsteller als `keiner | einzelner | alle`, mit Gruppe (Abs 4).

**K1.5 § 153c Abs 1: ‚für‘ die letzten fünf Jahre wird zu ‚innerhalb‘.** `BAO/BegleitendeKontrolle153a.lean:393`
„…ist eine Außenprüfung … durchzuführen, wenn für die letzten fünf Jahre vor der Antragstellung nicht bereits eine Außenprüfung stattgefunden hat.“
Parameter und Doc fragen, ob in den letzten fünf Jahren eine Prüfung stattfand. Eine 2026 durchgeführte Prüfung der Jahre 2016 bis 2018 würde die neue Prüfung entfallen lassen.
Vorschlag: Eingabe ‚für die letzten fünf Jahre bereits geprüft‘; Voraussetzung ‚Liegen diese Voraussetzungen vor‘ ergänzen.

**K1.6 § 153a: begleitende Kontrolle schon mit Antrag und § 153b.** `BAO/BegleitendeKontrolle153a.lean:204`
Sie braucht den Bescheid nach § 153d (Zuverlässigkeit, „auch alle übrigen Voraussetzungen“) und beginnt erst im Folgejahr. `bao_statt_aussenpruefung true true = true` schließt die Außenprüfung zu früh aus.
Vorschlag: Bescheid und Beginn als Voraussetzung, oder Funktion streichen.

**K1.7 Vertreter und Erben: keine Anzeigepflicht.** `BAO/Offenlegung138.lean:129, 151, 191`
§ 80 Abs 1: „Die zur Vertretung juristischer Personen berufenen Personen und die gesetzlichen Vertreter natürlicher Personen haben alle Pflichten zu erfüllen, die den von ihnen Vertretenen obliegen …“ (Abs 2: Vermögensverwalter). § 19 Abs 1: Bei Gesamtrechtsnachfolge gehen die Pflichten über.
Geschäftsführer, gesetzlicher Vertreter, Verwalter und Erbe fallen unter `.sonstiger` und bekommen `.nein` (§§ 139, 140) bzw. keine Mitwirkungspflicht. Auch der zitierte Rechtssatz 2006/15/0004 nennt § 80 Abs 1.
Vorschlag: Fälle `vertreter`, `gesamtrechtsnachfolger` ergänzen; `.sonstiger` als ‚offen‘.

**K1.8 Frage zur Erklärungsfrist: falscher Alarm und halbe Regel.** `Fragen/SteuererklaerungUndBetriebspruefung.lean:19`
‚Ihre Einkommensteuererklärung für 2026‘: Wer nur die Arbeitnehmerveranlagung beantragt, hat fünf Jahre (§ 41 Abs 2 EStG). Und § 42 Abs 1 EStG: „Die Übermittlung der Steuererklärung hat elektronisch zu erfolgen.“ Papier nur, wenn das mangels Technik unzumutbar ist (ebenso § 21 Abs 4 UStG, § 24 KStG). Die Antwort stellt beides als freie Wahl dar.
Vorschlag: Frage auf Erklärungspflichtige einschränken; ‚Wenn Sie zur Erklärung verpflichtet sind: bis 30. Juni 2027 über FinanzOnline. Auf Papier nur, wenn Ihnen das nicht zumutbar ist, dann bis 30. April. Den Antrag auf Arbeitnehmerveranlagung können Sie fünf Jahre lang stellen.‘

**K1.9 Quote: betriebliche Feststellungserklärungen nicht bis 31. März.** `BAO/Erklaerung133.lean:296`; `site/befunde.md:814`
§ 4 Abs 3 Quotenregelungsverordnung (BGBl II 370/2023): „Von den Quotenerklärungen, die eine Abgabenerklärung für die Feststellung betrieblicher Einkünfte enthalten, sind mindestens 50% bis zum Abgabetermin 2 und 100% bis zum Abgabetermin 3 einzureichen.“ Das sind der 30. November des Folgejahres und der 31. Jänner des zweitfolgenden Jahres.
`bao_quotenfrist` gibt für `.feststellung188` den 31. März: falsche Entwarnung. Die Verordnung ist nirgends zitiert, obwohl § 134a Abs 5 auf sie verweist. Sie enthält auch die Prozentsätze (20 % bis 31.10., 40 % bis 30.11., 60 % bis 31.1., 80 % bis Ende Februar, 100 % bis 31.3., je als Anteil des Vertreters), die Nachfrist bis 30. Juni (§ 6 Abs 2) und die Abberufung (§§ 5, 6).
Vorschlag: für die Feststellung ‚offen‘ oder eigene Art mit 31. Jänner; Verordnung zitieren.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2.1** `BAO/Erklaerung133.lean:227` Abweisung ohne ausreichende Nachfrist ergibt `none`, auch wenn die gesetzliche Frist noch läuft (abgewiesen im März, Frist 30. April). Eine Abweisung verkürzt die gesetzliche Frist nicht. Vorschlag: liegt `regel` mindestens eine Woche nach Bekanntgabe (oder überhaupt danach), mindestens `regel` ausgeben. Auch `Fragen/…:28` ‚Wann die Frist dann endet, sagt der Text nicht‘ braucht diese Einschränkung.

**K2.2** `BAO/Erklaerung133.lean:169, 287, 319` Keine Geltungsgrenze: `bao_erklaerungsfrist` rechnet April/Juni für jedes Jahr. Bis mindestens Anfang 2003 lautete § 134 Abs 1 (NOR12043908) „bis zum Ende des Monates März jedes Jahres“, ohne elektronische Verlängerung; Juni-Regel erst mit NOR40047409. Für 2020 gab es zudem Erstreckungen (nicht geprüft). Und `bao_quote_ab_2023` samt Doc ‚Die Quote gibt es erst ab 2023‘ ist nicht gedeckt: § 323 Abs 77 sagt nur, ab wann § 134a gilt; davor ist es ‚nicht erfasst‘, nicht `false`.

**K2.3** `BAO/Nachschau144.lean:126` § 145 Abs 1: „unterliegen … auch dann der Nachschau, wenn die Vermutung besteht“. ‚Auch dann‘ ist hinreichend; `false .nein = .nein` ist ein Umkehrschluss. Außerdem fehlt der Zweck (Verbrauchsteuern, Ein- und Ausgangsabgaben) als Eingabe.

**K2.4** `BAO/Nachschau144.lean:189, 194` § 146b Abs 2 Satz 3 („hievon in Kenntnis zu setzen“) hat keine Rechtsfolge, ist hier aber Ausschlussgrund; `informiert = false` nimmt Befugnis und Mitwirkungspflicht weg (CONTRIBUTING: Ordnungsvorschrift ist kein Ausschlussgrund). Vorschlag: als Pflicht der Organe ausgeben.

**K2.5** `BAO/Beistand158.lean:165` `.anderes = false`: § 158 Abs 4g erlaubt Abgabenbehörden des Bundes die Einsicht in Daten der Finanzstrafbehörden („sind berechtigt, automationsunterstützt in die Daten der Finanzstrafbehörden Einsicht zu nehmen“); andere Gesetze öffnen weitere Register. Vorschlag: `none` für anderes, Abs 4g rechnen (dessen `@nicht-modelliert` ‚kein Anspruch‘ trägt nicht, Abs 4 ist gleich gebaut).

**K2.6** `BAO/Beistand158.lean:189` § 158 Abs 4h erfasst nur „Änderungen von Grundbuchseintragungen im Sinn des § 80 Abs. 5 Z 1 BewG 1955 oder von Pfandrechten, vorbehaltenen Pfandrechten oder Wohnungseigentum“. Das Modell nimmt jede Eintragung als meldepflichtig.

**K2.7** `BAO/BegleitendeKontrolle153a.lean:240` Rechtskraft oder Tat nach dem Antragstag ergibt `.ja` (‚in den fünf Jahren vor der Antragstellung‘). Unmögliche bzw. unbeachtliche Eingabe abfangen.

**K2.8** `BAO/BegleitendeKontrolle153a.lean:412` § 153e Abs 1 umfasst nur Pflichten „in die Zuständigkeit des Finanzamtes für Großbetriebe“. `bao_umfasst153e false = true` ohne diese Voraussetzung.

**K2.9** `Fragen/…:96` ‚Ohne beides nicht‘: § 160 Abs 1 nimmt Vormerkungen und Eintragungen nach §§ 13, 15, 16 LiegTeilG aus; der Käufer kann ohne Bescheinigung vorgemerkt werden (OGH RS0004542, Beisatz T2, 3 Ob 237/22g). Das Modell kennt `ausgenommen`, die Antwort nicht. Vorschlag: ‚Als Eigentümer nein … Eine bloße Vormerkung geht auch ohne.‘

## K3: fehlende Prüfung

**K3.1** `BAO/Erklaerung133.lean:221` § 134 Abs 2 verlangt einen **begründeten** Antrag; die Voraussetzung fehlt. VwGH 1930/74 (ebenso 3411/79): Der bloße Hinweis auf allgemeine Umstände ist kein begründeter Antrag. Ein solcher ‚unerledigter‘ Antrag trägt im Modell trotzdem bis zum vorgeschlagenen Ende. Bei `.teilweiseBis` (Z. 224) wird das Datum ausgegeben, obwohl die eigene Spannung die Abweisung samt Nachfrist offen lässt.

**K3.2** Funktionen ohne Rechnung bzw. mit totem Parameter: `bao_zuschlagsBasis` (`_wer` ohne Wirkung, `Erklaerung133.lean:380`; der Satz `bao_basis_haftungspflichtiger` ist damit leer), `bao_ablehnung158` (gibt die Eingabe zurück), `bao_abgesondertesRechtsmittel148` (Eingabe ‚ist Rechtsmittel‘; Prüfungsart fehlt), `bao_vorherigePruefung` (Verneinung der Eingabe), `bao_auftragKontrolljahr` (die acht Gründe haben keine Wirkung; die Beschränkung der lit c fehlt).

**K3.3** `BAO/Nachschau144.lean:277` § 156 Abs 1 betrifft „verbrauchsteuerpflichtige Gegenstände“; diese Voraussetzung fehlt, jede Sache ungeklärter Herkunft wird verwahrbar.

**K3.4** `BAO/BegleitendeKontrolle153a.lean:305` Die Gruppenpflicht des Abs 2 Satz 2 geht nicht in die Voraussetzungen ein; die antragstellende Privatstiftung muss laut Z 4 selbst im Gutachten sein, geprüft werden nur die Einträge in `verbund`.

**K3.5** Übergangsrecht begleitende Kontrolle: § 323 Abs 55 (in Kraft 1. Jänner 2019; Pilotteilnehmer mit Antrag bis 30. Juni 2019 bzw. Stiftungen bis 31. Dezember 2019 ohne die Umsatzgrenze) fehlt im Modul und in den Annahmen.

**K3.6** `BAO/Beistand158.lean:249` Flexible Kapitalgesellschaft vor 2024 ist eine unmögliche Eingabe, liefert ‚darf gelöscht werden‘ und wird als Grenzfall bewiesen. `anderer = true` heißt nur ‚§ 160 Abs 3 hindert nicht‘ (Europäische Gesellschaft u. a. nicht bedacht). OGH RS0122483 (6 Ob 146/06y): keine Bescheinigung für die Löschung einer im Heimatstaat nicht mehr bestehenden ausländischen Gesellschaft; das gehört unter `## Spannungen` oder ins Modell. OGH wurde gar nicht abgefragt (11 Rechtssätze zu § 160, etwa RS0130134 zur Privatstiftung, RS0119024 zum Rechtsträgerwechsel).

**K3.7** `@nicht-modelliert` p153h/abs3/satz2 (‚gilt § 148 Abs. 3a sinngemäß‘) ist ein rechenbarer Verweis auf eine vorhandene Funktion.

**K3.8** Rechtsprechungslücken: §§ 130 bis 133, 135 bis 137, 140, 142, 151, 154 bis 157, 159 nicht abgefragt; bei § 134 nur 10 von 30 Rechtssätzen, bei § 148 10 von 45, § 143 10 von 41. Die ungelesenen Treffer zu § 134 enthalten die Entscheidungen zum ‚begründeten Antrag‘ (K3.1).

## K4: Text

**K4.1** `site/befunde.md:814` ‚Die Frist für die Steuererklärung‘ gilt nur für Einkommen-, Körperschaft-, Umsatzsteuer und Feststellung; ‚Steuerberatung‘ und ‚Quote‘ ohne Vorbehalt (K1.9). `befunde.md:815` braucht die Finanzstrafprüfung (K1.2).

**K4.2** `Fragen/…:75` ‚Der Auftrag soll … angekündigt werden‘: angekündigt wird die Außenprüfung. ‚Offen‘ und ‚nach dem Modell kürzer‘ ist für Laien unverständlich. Vorschlag: ‚Offen. Die Prüfung soll möglichst eine Woche vorher angekündigt werden; drei Tage allein machen sie noch nicht rechtswidrig.‘ Die Satzart stimmt, die Sprache nicht.

**K4.3** `Fragen/…:84` ‚Nein, nicht nach § 144‘ kann als Entwarnung gelesen werden. Ein Satz dazu: ‚Bei Verdacht eines Finanzvergehens gibt es andere Befugnisse.‘

**K4.4** `BAO/BegleitendeKontrolle153a.lean:139` Befund: ‚mit Abgabepflichtigen im Inland‘ ist falsch (Sitz, Geschäftsleitung, Wohnsitz oder Betriebsstätte im Inland); Zuverlässigkeit und Bescheid fehlen; ‚in beiden Vorjahren‘ widerspricht dem eigenen ‚offen‘. Ein Abschnitt `## Spannungen` zu den 40 Millionen fehlt.

**K4.5** `BAO/BegleitendeKontrolle153a.lean:6, 505` ‚Verlegung der Kontrolle‘ bzw. ‚Wie die Verlegung endet‘: gemeint ist die Begleitung der Unternehmensübertragung.

**K4.6** `BAO/BegleitendeKontrolle153a.lean:376` Doc nennt `alterInTagen` und `dreiJahre`, die es nicht gibt; ‚aktuell‘ sagt mehr als geprüft wird (§ 153f Abs 5: auch bei wesentlichen Änderungen zu erneuern).

**K4.7** `site/fristen.md:216` ‚Die Fristen für die Steuererklärung sind hier nicht erfasst‘ ist überholt. Vorschlag: den Punkt ersetzen durch ‚Die Fristen für die Steuererklärung stehen in der Tabelle oben.‘ und zwei Zeilen (Werte aus den Sätzen; Spalten an die Zieltabelle anpassen):
- ‚Steuererklärung (Einkommen-, Körperschaft-, Umsatzsteuer, Feststellung) | bis Ende Juni über FinanzOnline; Papier nur bei Unzumutbarkeit, dann Ende April | Folgejahr; für 2026: Mittwoch, 30. Juni 2027 (Papier: Freitag, 30. April 2027) | nächster Werktag | Verspätungszuschlag bis 10 % möglich, unter 50 Euro keiner | §§ 134, 135 BAO‘
- ‚Dasselbe mit Steuerberatung in der Quote | 31. März des zweitfolgenden Jahres, bei Verlängerung 30. Juni; betriebliche Feststellung früher | für 2025: Mittwoch, 31. März 2027 | nächster Werktag | Abberufung | § 134a BAO, Quotenregelungsverordnung‘
Die Arbeitnehmerveranlagung (5 Jahre) steht dort schon. Zur Jahresabschluss-Frist kein Widerspruch.

## Wortvergleich

‚stimmt‘ heißt: Parameter, und/oder, Ausnahmen und Folge passen zur Stelle.

| Funktion | Stelle | Urteil |
|---|---|---|
| bao_barfesthaltung | §§ 131 Abs 1 Z 2 lit b, c; 131a Z 1 | stimmt |
| bao_landesbuecherErfasst | § 131a Z 1 Satz 2 | stimmt |
| bao_erleichterungMoeglich131a | § 131a Z 2 | stimmt |
| bao_kassenpflichtAusgenommen, bao_erstmaligeKassenpflicht | § 132b | stimmt |
| bao_erklaerungspflicht, bao_formGewahrt, bao_angaben133 | § 133 | stimmt |
| bao_spaeter | Hilfsfunktion | stimmt |
| bao_erklaerungsfrist | § 134 Abs 1 | heute stimmt; K2.2 |
| bao_nachfristPflicht, bao_nachfristGenuegt | § 134 Abs 2 | stimmt |
| bao_fristNachAntrag | § 134 Abs 2 | K2.1, K3.1 |
| bao_quoteOffen | § 134a Abs 1, 2 | heute stimmt (Verordnungsvoraussetzungen als Eingaben); K2.2 |
| bao_quotenfrist | § 134a Abs 1, 3, 4 | K1.9 |
| bao_einreichung, bao_zuschlagBeiQuote, bao_zuschlagNachFrist | §§ 134a, 135 | stimmt |
| bao_zuschlagsBasis | § 135 Satz 1, 2 | K3.2 |
| bao_wertbegruendung, bao_unterlagen137 | §§ 136, 137 | stimmt |
| bao_beweismass | § 138 Abs 1 | stimmt (Lesart mit VwGH) |
| bao_vorlage138 | § 138 Abs 2 | stimmt |
| bao_offenlegungGilt, bao_anzeigepflicht139 | §§ 139, 140 | K1.7 |
| bao_mitwirkt141, bao_betretenDulden, bao_pflichten141 | § 141 | K1.7; sonst stimmt |
| bao_pflichten142 | § 142 | stimmt |
| bao_auskunft143, bao_zeugengebuehr143 | § 143 | stimmt |
| bao_nachschauZulaessig, bao_erlaubt144 | § 144 | stimmt |
| bao_nachschau145 | § 145 | K2.3 |
| bao_pflichten146 | § 146 | stimmt |
| bao_betretung146a | § 146a | stimmt |
| bao_identitaetsfeststellung, bao_mitwirkung146b | § 146b | K2.4 |
| bao_verschluss154 | § 154 | stimmt |
| bao_ueberwachung155, bao_massnahmen155, bao_aufhebung155 | § 155 | stimmt |
| bao_sicherung156 | § 156 Abs 1, 2 | K3.3 |
| bao_aufhebung156 | § 156 Abs 3 | Beginn gewählt, ausgewiesen |
| bao_abgesondertesRechtsmittel156 | § 156 Abs 4 | stimmt |
| bao_pruefungMoeglich | § 147 Abs 1 | stimmt |
| bao_wiederholungsregelGilt, bao_auftragVollstaendig | §§ 147 Abs 2, 148, 151 | K1.1 |
| bao_abschlussregelnGelten, bao_berichtUndAbschrift | §§ 147 Abs 2, 150, 151 | stimmt |
| bao_beginnOrdnungsgemaess, bao_abgesondertesRechtsmittel148 | § 148 Abs 1, 4 | § 151 fehlt (K1.1) |
| bao_neuerlicherAuftrag, bao_auftragZulaessig | § 148 Abs 3 | K1.1, K1.2 |
| bao_auftragKontrolljahr | § 148 Abs 3a | K3.2 |
| bao_ankuendigung | § 148 Abs 5 | K1.1, K1.2 |
| bao_schlussbesprechung, bao_ladung149 | § 149 | stimmt |
| bao_statt_aussenpruefung | § 153a | K1.6 |
| bao_umsatz153b | § 153b Abs 4 Z 3 | Lesart offen |
| bao_innerhalb, bao_strafeSchliesstAus | § 153b Abs 4 Z 2 | K2.7 |
| bao_jeder153b, bao_einer153b, bao_voraussetzungen153b | § 153b Abs 1, 4 | K3.4 |
| bao_gruppeVollstaendig153b, bao_antragszeitpunkt, bao_verbunden | § 153b Abs 2, 3, 5 | stimmt |
| bao_gutachtenAktuell | § 153b Abs 7 | K4.6 |
| bao_vorherigePruefung | § 153c Abs 1 | K1.5 |
| bao_bescheid153c, bao_beginn153d | §§ 153c, 153d | stimmt |
| bao_umfasst153e | § 153e | K2.8 |
| bao_offenlegen153f, bao_besprechungenGenug, bao_auftrag153f | § 153f | stimmt |
| bao_ende153g | § 153g | K1.4 |
| bao_uebertragungsantrag | § 153h Abs 1 | stimmt (‚nur Angehörige‘ steckt in ‚Gegenstand erfasst‘) |
| bao_antragForm153i, bao_zustaendig153i, bao_unterzeichnet153i | § 153i | stimmt |
| bao_pruefungsjahre153j | § 153j Abs 2 Z 1 | K1.3 |
| bao_erledigung153j, bao_offenlegen153k, bao_ende153l, bao_vonPruefungAusgenommen153h | §§ 153j, 153k, 153l, 153h Abs 3 | stimmt |
| bao_ablehnung158, bao_notarpflicht159 | §§ 158 Abs 2, 159 | stimmt |
| bao_einsicht158 | § 158 Abs 4 | K2.5 |
| bao_naechsterWerktag, bao_meldung158_4h | § 158 Abs 4h | K2.6 |
| bao_eintragung160, bao_erteilung160 | § 160 Abs 1, 4 | stimmt |
| bao_loeschung160 | § 160 Abs 3 | K3.6 |

## Antworten auf die Fragen
- **0:** Unter `stand/` nur Zusätze, alle in den Köpfen genannten Dokumentnummern sind vorhanden. `@key` stehen an den passenden Funktionen, ausgenommen dort, wo die Funktion die Regel nicht rechnet (K3.2, K1.1: § 151 wird nicht auf § 148 angewendet).
- **1:** 272 Wortzitate der sieben Köpfe stimmen mit dem Normtext überein. § 158 Abs 4h (ab 2027) gelesen (K2.6).
- **4, Identitätsfeststellung:** § 146b nennt keine Festnahme, nur Mitwirkung und Duldung der unmittelbaren Durchsetzung; Grundrechtsfragen sind weder modelliert noch erwähnt.
- **7, Frühjahr 2020:** § 323c Abs 1 betrifft nur Fristen im ordentlichen Rechtsmittelverfahren; die Ausnahme ist richtig ausgewiesen.
- **Grenztage von Hand:** 30.4., 30.6. und 31.3.2027, 2.5.2028, 10.5.2027, 15.3.2027, 8./9./11.1.2027: richtig. `kalender2026` deckt 2027 ab.

## Rechtsprechung (geprüft)
Die in `Offenlegung138`, `Aussenpruefung147`, `Nachschau144`, `Beistand158` und `Erklaerung133` zitierten VwGH-Rechtssätze an den Dokumenten nachgelesen (Rechtssätze, nicht die Volltexte der Erkenntnisse): Wortlaut und Zuordnung tragen, mit den genannten Einschränkungen (2007/15/0140: K1.2). 85/14/0007 ist als Aussage zu § 144 eine Übertragung; 2012/15/0041 spricht zu § 20 Abs 1 Z 3 EStG, die Verallgemeinerung ist im Text als ‚hier‘ gekennzeichnet.
Eigene Suche: VwGH zu § 153b und § 134a, VfGH zu §§ 134a, 153b, 158: keine Treffer (bestätigt). VfGH zu § 131b: G 606/2015, G 586/2015, G 53/2016 (Registrierkasse; berührt dieses Paket nicht unmittelbar). VwGH Ra 2025/15/0111 und Ra 2025/15/0041 (2026): fehlendes Vorweisen des Prüfungsauftrags, kein Verwertungsverbot; passend zu § 148 Abs 1, nicht zitiert.

## Werkzeuge
`stellen.py --streng` (geänderte Dateien): 200/200 Absätze, 490/490 Sätze, 0 Fehler. `hinweise.py`: 0 Fehler. `zitate.py --offline`: OK, aber 23 Dokumente ohne Text im Zwischenspeicher. `zitate_gate.py`, `check_sources.sh --ohne-tests`: ohne Fehler. `kernlogik.py`: 0 harte Verstöße. Doppelte Satznamen: keine.

## Nicht geprüft
Kein Bau, keine Mutation (die 30 überlebenden Mutanten nur nach Beschreibung: Vertauschen bei `Wertung.und/oder` ist gleichwertig; die übrigen nicht nachgerechnet). Keine Gesetzesmaterialien. Volltexte der Erkenntnisse nicht gelesen. BFG, LVwG nicht durchsucht. VwGH zu §§ 131, 135 nur Trefferlisten. `site/build.py` nicht ausgeführt (Änderung: eine neue Gruppenzeile). Erstreckungsverordnungen zu den Erklärungsfristen nicht gesucht.

## Erledigung

Alle 33 Befunde wurden am Normtext geprüft und halten. Stand 26. Dezember 2026.

### K1
* **K1.1** § 151 wirkt auf alle Funktionen des § 148: Für Prüfungen nach den Verbrauchsteuervorschriften geben sie nichts aus
  (`none` bzw. ‚nicht anwendbar‘).
* **K1.2** Eigene Prüfungsart für § 99 Abs 2 FinStrG: § 148 Abs 3 und 5 gelten dort nicht; die Antwort nennt die Ausnahme.
* **K1.3** § 153j sucht die letzten drei Jahre mit abgegebener Erklärung und zieht dann die geprüften ab.
* **K1.4** § 153g kennt den Antrag eines einzelnen Unternehmers, mit und ohne Gruppe; der Bescheid ist insoweit abzuändern.
* **K1.5** Eingabe ist, ob ‚für‘ die letzten fünf Jahre bereits geprüft wurde; dazu die Voraussetzungen.
* **K1.6** Die Außenprüfung entfällt erst mit Bescheid und Beginn der begleitenden Kontrolle.
* **K1.7** Vertreter und Vermögensverwalter (§ 80) und Gesamtrechtsnachfolger (§ 19) sind eigene Fälle aus den vorhandenen Modulen;
  sonstige Personen sind `offen`.
* **K1.8** Frage nur für Erklärungspflichtige: elektronisch bis 30. Juni, Papier nur bei Unzumutbarkeit, Arbeitnehmerveranlagung fünf Jahre.
* **K1.9** Quotenregelungsverordnung (BGBl II 370/2023) gelesen, zitiert und modelliert: Abgabetermine, Anteile (betriebliche Feststellung
  50 % bis 30. November, 100 % bis 31. Jänner), Nachfrist und Abberufung. Unter `stand/` ergänzt. Nicht modelliert: §§ 2, 3, 5 und 7.

### K2
* **K2.1** Eine Abweisung verkürzt die gesetzliche Frist nicht; ohne ausreichende Nachfrist gilt sie ‚frühestens‘ an diesem Tag.
* **K2.2** Fristen erst ab Veranlagungsjahr 2009, Quote erst ab 2023; davor ‚nicht erfasst‘ (`none`).
* **K2.3** § 145: Zweck ist Eingabe; ohne Vermutung folgt kein `nein`.
* **K2.4** Die Verständigung nach § 146b ist eine Pflicht der Organe, kein Ausschlussgrund.
* **K2.5** § 158 Abs 4: andere Register sind `none`; die Einsicht in Finanzstrafdaten (Abs 4g) ist modelliert.
* **K2.6** § 158 Abs 4h nur für die dort genannten Änderungen.
* **K2.7** Verurteilung oder Tat nach dem Antragstag zählt nicht als ‚in den fünf Jahren vor der Antragstellung‘; das Ergebnis ist offen.
* **K2.8** § 153e nur in die Zuständigkeit des Finanzamtes für Großbetriebe.
* **K2.9** Antwort nennt Eigentum und bloße Vormerkung getrennt.

### K3
* **K3.1** Der begründete Antrag ist Voraussetzung; bei teilweiser Verlängerung nur ‚frühestens‘.
* **K3.2** Die fünf Funktionen rechnen jetzt selbst oder wurden entfernt (§ 135 Satz 2 steht als `@nicht-modelliert`).
* **K3.3** § 156 nur für verbrauchsteuerpflichtige Gegenstände.
* **K3.4** Gruppenpflicht und das Gutachten der Privatstiftung gehen in die Voraussetzungen ein.
* **K3.5** Übergangsrecht § 323 Abs 55 (Pilotteilnehmer) modelliert.
* **K3.6** Flexible Kapitalgesellschaft vor 2024 und unbedachte Rechtsformen ergeben kein `ja`; die Rechtsprechung des OGH steht im Modul.
* **K3.7** Der Verweis auf § 148 Abs 3a ist modelliert.
* **K3.8** Gelesen: VwGH zum begründeten Antrag und zu § 148, OGH zu § 160, je eine Suche zu §§ 131, 132, 135, 143. Alle übrigen
  Lücken der Liste bleiben offen.

### K4
* **K4.1** bis **K4.3** `site/befunde.md` und die Antworten neu geschrieben.
* **K4.4** Befund berichtigt, `## Spannungen` zu den 40 Millionen (Wortlautfrage).
* **K4.5**, **K4.6** Text und Doc berichtigt; wesentliche Änderungen sind Eingabe.
* **K4.7** Tabelle zur Steuererklärung in `site/fristen.md`, als eigene Tabelle unter ‚Behörde und Steuer‘, weil die Haupttabellen Zeile
  für Zeile an `Alltagsfristen/Uebersicht.lean` hängen; der Seitentest prüft sie zeichengenau samt Daten.

### Offene Fragen
* § 153b Abs 4 Z 3: Die Erläuterungen (ErlRV 190 BlgNR 26. GP) sprechen von den ‚letzten beiden vollendeten Wirtschaftsjahren‘ und
  knüpfen an § 221 Abs 2 UGB an, entscheiden aber nicht zwischen ‚je Jahr‘ und ‚zusammen‘. Bleibt `offen`.
* § 156 Abs 3: Der Beginn der zwei Wochen ist jetzt Eingabe.

### Mutation der neuen und geänderten Funktionen
44 Funktionen der sechs geänderten Module, `mutiere.py -j 1`; keine Funktion ohne Satz, der einen Mutanten bricht. Nach zwei
zusätzlichen Grenzsätzen (Quotentermine ohne Verschiebung, Antrag am 1. Jänner 2019) überleben nur:
* vertauschte Argumente bei `Wertung.und`, `Wertung.oder` und `bao_spaeter` (kommutativ);
* Monat 0 statt 1 in `tagNr` (derselbe Tag);
* die Suchweite in `bao_pruefungsjahre153j` (19 oder 21 statt 20 Jahre zurück): eine gewählte Schranke, keine Regel des Gesetzes.
