# Semantische Gegenprüfung: `OoeFahrradV` (Oö. Fahrrad-Verordnung, Gesetzesnummer 20001339), 2. 1. 2027

Gelesen: Rechtstext (geltende Fassung), alter § 3, `OoeFahrradV/Zurverfuegung.lean`, `Fragen/OoeFahrrad.lean`. Nichts ausgeführt, kein Netz.

## Vergleich Schritt 1 gegen Modell
- (a) Beispielantrag: selbst „genannte Voraussetzungen erfüllt, kein Anspruch“ (kann, insbesondere). Modell gleich.
- (b) 23 Monate, 800.001 Cent, Abstand 48 (ABGB), 61 Monate: ausgeschlossen; Existenzminimum offen: nicht entschieden; 18. 3. 2026: nicht entschieden. Gleich.
- (b) 1. 1. 2027: selbst nur die Betragsgrenzen unbekannt, alle übrigen Ausschlüsse bleiben. Modell sagt immer `offen`: abweichend (Fund 1.1).
- (c) 2.400 Euro / 12 Monate / 2.000 Euro innerhalb, 2.400,01 Euro nicht. Gleich. „Zwölf Monatsbezüge“: keine zweite Rechnung (siehe 2.4).
- (d) Nicht erfasst: Fahrradbegriff § 2 Z 1, Definition Bruttomonatsbezug § 2 Z 4, Sperre § 3 Abs 1 Z 4 Satz 2, Widerruf, Abs 5, § 5.
- Fassungsgrenze 19. 3. 2026 und die Betragsgrenzen (beide einschließend) stimmen; 48/49, 60/61, 23/24 sind richtig gerichtet.

## Funde

### Klasse 1: falsches Ergebnis
1. **2027 verdeckt feststehende Ausschlüsse** (`zulassung`, `imModelliertenZeitraum`, `ab_2027_offen`). § 3 Abs 4 Satz 2 erhöht nur die
   Betragsgrenzen. 23 Monate Dienstzeit, Exekution, 61 Monate Laufzeit oder ein zweites Fahrrad am 2. 1. 2027 ergeben `offen` statt
   `ausgeschlossen`. Gegen „Feststehend schlägt offen“; der Text gilt laut Abruf am 2. 1. 2027. Offen ist nur die Preisprüfung (unter 776 Euro
   bleibt auch nach einer Erhöhung ausgeschlossen). Zudem ist so kein heutiger Antrag entscheidbar.
2. **Vertragsbedienstete können Z 7 entgehen** (`Dienstart`, `pensionsabstandZuKurz`). Der Text nennt „Vertragsbedienstete bzw. Dienstnehmer
   mit einem Dienstverhältnis, welches den Regelungen des [ABGB] unterliegt“. Vertragsbedienstete stehen unter dem Oö. LVBG, also liegt die
   Eingabe `.landesrecht` nahe; dann gilt bei Abstand 12 Monate „erfüllt“. Ob der Relativsatz auch die Vertragsbediensteten einschränkt, ist
   eine Lesart, die weder im Kopf als solche benannt noch offen gehalten ist. Konstruktornamen (etwa `beamter` / `vertraglich`) und Lesart nachziehen.
3. **Frage antwortet „Ja“ auf „Haben Sie darauf einen Anspruch?“** (`frage_ooe_fahrrad_genannt`), im nächsten Satz „keinen Anspruch“.
   Richtig: „Nein.“ Außerdem nennt die Bedingung nur Existenzminimum, Budget und Interessen; es fehlen Z 9 und die Tatsachen (Z 1, 4, 5, 6, Abs 3).

### Klasse 2: Wort verloren oder Aussage zu stark
1. **Befund zu stark** (Kopf, `ausgeschlossen_vor_offen`): „schlägt jede offene Wertung“ gilt nur 19. 3. bis 31. 12. 2026 (Hypothese `hz` fehlt im Befund).
2. **„Nie Anspruch“ ist nicht durch `beispiel_genannt` bewiesen** (Kopf, Befunde): ein Beispiel; es folgt nur aus der Form von `Zulassung`.
3. **§ 2 Z 1 angeblich Eingabe, aber kein Feld** (`Antrag`, Kopf „Nicht modelliert“): Fahrzeugart und CO2-Wert kommen nirgends vor; ein
   S-Pedelec oder E-Scooter ist nicht ausdrückbar. Als Annahme („Gegenstand ist ein Fahrrad im Sinn des § 2 Z 1“) ausweisen.
4. **„Zwölf Monatsbezüge“: laut Kopf `offen`, im Code entschieden** (`abzugInGrenze`, `zulassung`): es kommt `some true/false`, nie offen.
   Entweder als Lesart mit Gegenlesart formulieren oder wirklich offen führen.
5. **Bruttomonatsbezug ohne Definition** (`Antrag.bruttomonatCent`, `bemessung`): § 2 Z 4 Satz 1 schließt Nebengebühren und geldwerte
   Leistungen ein; weder Feld noch „Nicht modelliert“ sagen das (Eingabe des Grundgehalts schlösse zu Unrecht aus). `@key p2/z4` deckt nur Satz 2.
6. **§ 3 Abs 1 Z 4 Satz 2 fehlt** (Altersteilzeit und Sabbatical während der Laufzeit ausgeschlossen): nicht modelliert und nicht ausgewiesen,
   `@key p3/abs1` an `feststehendAusgeschlossen` beansprucht den ganzen Absatz.
7. **Ganze Monate verlieren Tage** (`laufzeitMonate`, `monateEndeBisPensionsalter`): 48 Monate und 10 Tage sind „mehr als vier Jahre“, als 48
   ausgeschlossen; 60 Monate und 15 Tage sind mehr als „bis zu fünf Jahren“, als 60 erfüllt. Rundungsregel bzw. Annahme fehlt.
8. **Fassungsvergleich unvollständig** (Kopf „Geltungsbeginn“): es fehlen die neue Anrechnung der Überlassung (Z 3, ändert Ergebnisse) und die
   Erhöhung der alten Grenzen 750/7.000 ab 1. 1. 2025 (die genannten Beträge galten so nur bis Ende 2024).

### Klasse 3: Form
1. Befund „Ungekürzte Basis“: „Abfertigung“ ohne „nach § 56 Oö. LVBG“ (auch `Leistung.abfertigung`).
2. `frage_ooe_fahrrad_teuer`: „Beträge nach dem 1. Jänner 2027“ meint Stichtage ab diesem Tag; der Stichtag der Frage fehlt.
3. Keine Beispiele an den Fassungstagen 19. 3. 2026, 31. 12. 2026 und 1. 1. 2027; eine Verschiebung von `letzterTag` um einen Tag fiele nicht auf.
4. `Antrag.stichtag` „Tag der Antragstellung oder des Beginns“: für Anträge 2026 mit Beginn 2027 ergibt das zwei Ergebnisse.

## Nicht geprüft
- Dokumentnummern, Kundmachungsdatum, Aussage zur Rechtsprechungssuche (kein RIS-Zugriff).
- Alte Fassungen der §§ 1, 2, 4, 6; Oö. GG 2001, LGG, LVBG, Fahrradverordnung.
- Übersetzung, Beweise, Gate und Mutationen (nichts ausgeführt).

## Erledigung

| Fund | Erledigung |
|---|---|
| K1.1 2027 verdeckt feststehende Ausschlüsse | erledigt: `fassungGilt` nur noch Beginn 19. März 2026; `betragsgrenzenBekannt` bis 31. Dezember 2026 gated nur die Preisprüfung; `offenBleibt` enthält die Grenzen ab 2027. Theorem `ooefahrradv_fassung_grenzen` (2027, Dienstzeit 23 → ausgeschlossen) |
| K1.2 Vertragsbedienstete können Z 7 entgehen | erledigt: Konstruktoren `beamter` / `vertragsbedienstet`; Z 7 gilt für Vertragsbedienstete und Dienstnehmer, Beamte nicht; engere Lesart im Kopf benannt |
| K1.3 Frage antwortet „Ja“ auf Anspruch | erledigt: Frage beginnt mit „Nein, einen Anspruch haben Sie nicht“; Tatsachen und Wertungen genannt |
| K2.1 Befund zu stark (Hypothese `hz`) | erledigt: Befund nennt den Zeitraum ab 19. März 2026 |
| K2.2 „Nie Anspruch“ nicht bewiesen | erledigt: Befund verweist auf den Typ `Zulassung` und `beispiel_genannt` als Form, nicht als Satz über alle Fälle |
| K2.3 § 2 Z 1 ohne Feld | erledigt: Feld `fahrradImSinn` (`false` schließt aus) |
| K2.4 Zwölf Monatsbezüge offen, im Code entschieden | teilweise: im Code bleibt die Verteilungs-Lesart, der Kopf sagt jetzt ausdrücklich, dass die Gegenlesart nicht gerechnet und nicht gesichert ist; offen in PR.md |
| K2.5 Bruttomonatsbezug ohne Definition | erledigt: Annahme im Kopf, Feld-Doc nennt § 2 Z 4 Satz 1 |
| K2.6 § 3 Abs 1 Z 4 Satz 2 fehlt, `@key p3/abs1` zu breit | erledigt: Schlüssel je Ziffer Z 1, 3 bis 9; Satz 2 unter „Nicht modelliert“ |
| K2.7 Tage gehen bei ganzen Monaten verloren | erledigt als Annahme: Eingaben sind volle Monate, Tage sind vom Aufrufer einzurechnen; Grenzfälle sind nicht gerechnet |
| K2.8 Fassungsvergleich unvollständig | erledigt: Überlassung (Z 3) und Erhöhung der alten Grenzen ab 1. Jänner 2025 im Kopf |
| K3.1 „Abfertigung“ ohne § 56 | erledigt |
| K3.2 Frage ohne Stichtag | erledigt: „Am 1. September 2026“ |
| K3.3 Grenztage ohne Beispiel | erledigt: `ooefahrradv_fassung_grenzen` (19. März, 31. Dezember 2026, 1. Jänner 2027) |
| K3.4 Stichtag zweideutig | erledigt: „Tag, an dem die Voraussetzungen geprüft werden (Annahme: Tag der Antragstellung)“ |


## Zweite Gegenprüfung (frischer Gutachter)

### Gegenprüfung: `OoeFahrradV` (Oö. Fahrrad-Verordnung, Gesetzesnummer 20001339)

Gelesen: §§ 1 bis 6 (geltende Fassung), alte §§ 3 und 4, `AustrianLawLean/OoeFahrradV/Zurverfuegung.lean`, `AustrianLawLean/Fragen/OoeFahrrad.lean`. Nichts ausgeführt, kein Netz.

#### Klasse 1: falsches Ergebnis

1. **Ab 2027 ist ein Preis unter 776 Euro `offen` statt `ausgeschlossen`** (`kaufpreisAusserhalb`, `offenBleibt`, `zulassung`).
   § 3 Abs 4 Satz 2: Die Grenzen „erhöhen sich“. Ein Preis unter 776 Euro liegt damit erst recht unter der neuen Untergrenze.
   Beispiel: `{ beispielAntrag with stichtag := ⟨2027, 1, 2⟩, kaufpreisCent := 50000, aufwandsbeitragCent := 50000 }` ergibt `offen`.
   Vorschlag: Untergrenze ab Fassungsbeginn immer prüfen, nur die Obergrenze (und Preise nahe 776) ab 2027 offen; Satz dazu.
   `reviews/2027-01-02-ooe-fahrrad-dienstrecht.md` (K1.1) hat diesen Fall genannt; die Erledigung setzt ihn nicht um.

#### Klasse 2: Bedingung verloren oder Aussage zu stark

1. **Erste Frage verschweigt die Versicherung** (`frage_ooe_fahrrad_genannt`, `beispielAntrag`). 2.400 Euro / 12 Monate sind bei
   2.000 Euro Bezug genau 10 %. § 2 Z 2 und § 4 Abs 1 Satz 2 rechnen Versicherungskosten in den Aufwandsbeitrag, § 5 Abs 3 verlangt
   eine Versicherung. Ohne ausgleichenden Dienstgeberbeitrag liegt der Abzug also über 10 % und der Antrag ist ausgeschlossen. Die Antwort
   („können erfüllt sein, wenn keine der Tatsachen dagegen spricht und … bejaht“) nennt weder die 10 % noch den angenommenen
   Aufwandsbeitrag (auch Z 9 fehlt). Vorschlag: Bezug höher wählen (etwa 3.000 Euro) oder den Gesamtbetrag samt Versicherung in die Frage schreiben.

#### Klasse 3: Lücken

1. **Ganze Monate ohne Rundungsrichtung** (Kopf „Annahme, Zeiträume“): „Tage in die Monatszahl einrechnen“ sagt nicht wie. Bei Z 3
   muss abgerundet werden, bei Z 7 (48 Monate und ein Tag ist „mehr als vier Jahre“) und bei der Laufzeit (60 Monate und ein Tag ist mehr als
   fünf Jahre) aufgerundet. Eine Zeile je Feld genügt.
2. **Keine Zeile in den Übersichten:** Die Preisgrenzen 776 und 8.000 Euro stehen in keiner Datei unter `site/beitraege/betraege/`
   (AGENTS.md, „Übersichtsseiten mitziehen“).

#### Klasse 4: Prosa

1. `Fragen/OoeFahrrad.lean`, Kopf: „Die Betragsgrenzen gelten bis 31. Dezember 2026“. Sie gelten weiter und werden erhöht; bekannt ist ihre Höhe nur bis dahin.
2. `frage_ooe_fahrrad_2027`: „Bis dahin gilt die Grenze von 8.000 Euro“ passt nicht zum gerechneten Stichtag 2. Jänner 2027, den die Frage nicht nennt.
   Besser: „Am 2. Jänner 2027 … Bis 31. Dezember 2026 galten 8.000 Euro.“ „Dieser Satz“ meint den Erhöhungsprozentsatz.
3. Kopf: „Abruf am 1. Jänner 2027, in Kraft am 2. Jänner 2027“ ist unverständlich.
4. Kopf „Geltungsbeginn“: nennt `LOO40025786` als alten § 4 und sagt dann, diese Fassung sei nicht gelesen. Im Zwischenspeicher liegt sie;
   sie unterscheidet sich, soweit gesehen, nur im Wort ‚Jobrad‘.
5. Kopf, Lesart § 4 Abs 1 Satz 3: „zwölf Bezüge statt des Monatsbezugs“ und „nahe der Grenze falsch“ sind nicht nachvollziehbar. Der Zusatz
   sagt, dass auf zwölf Bezüge je Jahr verteilt wird (nicht auf Sonderzahlungen, vgl. § 4 Abs 2); genau das rechnet `abzugInGrenze`.
6. Kopf „Rechtsprechung“: Gesucht wurde nur Vwgh, Lvwg, Vfgh, nicht Justiz (Arbeitsgerichte für Vertragsbedienstete). Der Satz „wäre eine Auslegung im Sinn des Modells“ ist unverständlich.
7. `fassungsbeginn` (`@nicht-modelliert p6`) und Kopf § 6: „der Tag ist eine Eingabe“; eine solche Eingabe gibt es nicht.
8. „Nicht modelliert“ § 1: `dienstart` ordnet nicht den Geltungsbereich zu; § 1 wird gar nicht geprüft.
9. `nur_sonstige_gekuerzt`, `ooefahrradv_ausserhalb_offen`, `ausgeschlossen_nur_feststehend`, `ausgeschlossen_vor_offen` entfalten nur die
   Definition, sind aber nicht so ausgewiesen (drei davon stehen als Beleg in den Befunden).
10. Docstrings `Zulassung` und `zulassung`: „§ 3 Abs 1 bis 3“, geprüft wird auch Abs 4. `ooefahrradv_fassung_grenzen`: „Januar“ statt „Jänner“.

#### Ohne Fund
Richtung und Grenzwerte (23/24, 48/49, 60/61, 10 %, 776/8.000 bis 2026, 19. März 2026), `abzug_monoton`, die Angaben zur alten Fassung von § 3.
Prüfblatt ‚no effect‘: § 3 Abs 2 Satz 3 und § 6 halten; § 5 hält nicht ganz (Abs 3, siehe Klasse 2). § 43a Oö. GG 2001 wurde nicht gelesen.

## Erledigung der zweiten Gegenprüfung

| Fund | Erledigung |
|---|---|
| Klasse 1.1 | Behoben: `kaufpreisAusserhalb` prüft die Untergrenze immer; Satz in `ooefahrradv_fassung_grenzen`. |
| Klasse 2.1 | Behoben: die Frage nennt den Aufwandsbeitrag samt Versicherung und die 10 %. |
| Klasse 3.1 | Behoben: Rundungsrichtung der Monate im Kopf. |
| Klasse 3.2 | Keine Zeile: die Seite „Beträge“ führt Jahresspalten, der Wert für 2027 steht nicht im Text. |
| Klasse 4.1 bis 4.8, 4.10 | Behoben (Prosa in Kopf, Docstrings und Fragen). |
| Klasse 4.9 | Die vier Sätze sind als ausgewiesen gekennzeichnet. |

## Endkontrolle: Betragsgrenzen ab 2027

| Fund | Erledigung |
|---|---|
| Klasse 1: Ein Kaufpreis von 8.500 Euro am 2. Jänner 2027 war `offen`, auch in der Frage. Der Betrag, an dem die Erhöhung hängt (§ 32 Abs 3 Z 2 Oö. GG 2001), ist kundgemacht: 3.402,9 Euro bis 30. Juni 2026 (`LOO40025717`), 3.515,2 Euro ab 1. Juli 2026 (`LOO40026732`), 3.555,6 Euro ab 1. August 2027 (`LOO40027303`, LGBl. Nr. 115/2026). Nach jeder Lesart liegt die Obergrenze 2027 unter 8.360 Euro. | Behoben: `kaufpreisInGrenzen` rechnet 2027 mit beiden Ausgangswerten und antwortet nur dazwischen `offen`; Sätze `kaufpreis_obergrenze_2027`, `kaufpreis_untergrenze_2027`, `ooefahrradv_2027_zu_teuer`. Ab 2028 bleibt der Preis offen. |
| Ein Preis zwischen 776 und 800 Euro oder knapp über 8.000 Euro hängt 2027 an der Lesart von „erhöhen sich ab 1. Jänner 2027“. | Als Lesart im Kopf ausgewiesen; offene Frage. |
