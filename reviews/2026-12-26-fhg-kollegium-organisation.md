# Review FHG: Studienberechtigung, Grade, Akkreditierung, Lehrgänge, Kollegium, Aufnahme, Gesamtprüfung (§§ 5 bis 11, 13a, 16)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Geprüft: die neuen Module unter `AustrianLawLean/FHG/` und `Fragen/FHGOrganisation.lean` gegen die Gesamtfassung des FHG (Stand 26. 12. 2026) und die
Vorfassungen. Zuerst wurden die Fragen nur aus dem Gesetzestext beantwortet, danach der Code gelesen; die Antworten der 14 Fragen stimmen überein, zur
Frage nach dem Bundesverwaltungsgericht siehe K2-5. Die Gegenbeispiele zu K2-1 bis K2-4, K2-6 und K3-2 wurden ausgewertet. Kein Gesamtbau, kein Code geändert.
Eine Rechtsprechungsabfrage wiederholt („FHG §6“, VwGH: 1 Treffer, Ro 2022/01/0010, wie im Modul beschrieben).
Pfade relativ zum Repository; `FHG/…` = `AustrianLawLean/FHG/…`.

## Ergebnis

K1: 0 · K2: 6 · K3: 5 · K4: 5

## K2: direkte sachliche Widersprüche

### K2-1 Befund zum Entwicklungsteam sagt das Gegenteil
`FHG/Akkreditierung.lean:55` (Befund), `entwicklungsteam`, `team_doppelt_offen`.
Behauptet: „Vier Personen mit Doppelqualifikation genügen nicht sicher“. `entwicklungsteam (List.replicate 4 ⟨true, true⟩) ⟨2026,8,1⟩ = some .ja`, zu Recht.
Offen ist nur `doppelTeam` (zwei mit beidem, zwei ohne).
Vorschlag: „Zwei doppelt Qualifizierte und zwei ohne Qualifikation genügen nicht sicher“, dazu ein Beispiel mit vier doppelt Qualifizierten (`.ja`).

### K2-2 Eine einzige Prüfung ergibt die Gesamtbeurteilung „bestanden“
`FHG/Studienberechtigung.lean:160`, `gesamtbeurteilung`. `gesamtbeurteilung [true] = some true`.
§ 5 Abs 5 und 13: „Die Studienberechtigungsprüfung umfasst folgende fünf Prüfungen“; „Die Gesamtbeurteilung hat auf „bestanden“ zu lauten, wenn keine
Prüfung mit „nicht bestanden“ beurteilt wurde“. Eine Gesamtbeurteilung gibt es erst, wenn die Studienberechtigungsprüfung abgelegt ist.
Vorschlag: Eingabe „alle erforderlichen Prüfungen abgelegt, anerkannt oder erlassen“ (sonst `none`); eine negative Prüfung darf weiter `some false` geben.

### K2-3 `gruppenPflicht` beantwortet eine andere Frage als Name und Docstring
`FHG/Aufnahme.lean:85`. Docstring: „Braucht der Studiengang Bewerbungsgruppen nach Vorbildung? Nur Bachelor.“ Für einen Bachelor ohne Gruppe ist das
Ergebnis `.nein`, obwohl er Gruppen braucht (§ 11 Abs 1: „Bei Bachelorstudiengängen hat eine Einteilung … zu erfolgen“). Der Wert meint „Pflicht erfüllt“.
Vorschlag: in `gruppenErfuellt` umbenennen und den Docstring ändern. Die Einteilung nach unterschiedlicher Vorbildung (mehr als die eine berufliche Gruppe)
als Annahme nennen.

### K2-4 `mbaNurErfahrung`: „offen“, wo der Weg feststehend ausgeschlossen ist
`FHG/Hochschullehrgang.lean:157`. `mbaNurErfahrung false true .ja = some .offen` (ebenso ohne Vergleichbarkeit).
§ 9 Abs 7a: „Abweichend von Abs. 7 kann … im Curriculum auch eine mehrjährige einschlägige Berufserfahrung als Zugangsvoraussetzung festgelegt werden,
sofern … nachweislich vergleichbar sind.“ Ohne Festlegung im Curriculum oder ohne nachgewiesene Vergleichbarkeit bleibt es bei Abs 7, der ein Studium
verlangt: Erfahrung allein reicht dann in keiner Lesart. „sofern“ ist notwendige Bedingung.
Vorschlag: `.nein` statt `.offen`, Beispiele anpassen.

### K2-5 § 3b Abs 6 ändert den Beschwerdeweg; Prüfblatt „no effect“ trifft nicht zu
`FHG/Kollegium.lean:204` (`beschwerde`), `frage_beschwerde_studentin`, PRUEFBLATT Abschnitt 1 (§ 3b).
§ 3b Abs 6: „Im Falle der Beteiligung an einem gemeinsam eingerichteten Studium mit einer Universität oder Pädagogischen Hochschule finden die
studienrechtlichen Bestimmungen des Universitätsgesetzes 2002 … bzw. des Hochschulgesetzes 2005 … Anwendung. Gegen Entscheidungen in studienrechtlichen
Angelegenheiten ist eine Beschwerde an das Bundesverwaltungsgericht zulässig.“
Gegenbeispiel: Studentin eines solchen Studiums; Modell und Frage sagen ohne Vorbehalt Kollegium, nicht Bundesverwaltungsgericht. Auch die Regeln der
§§ 11 bis 21 gelten dort nicht ohne Weiteres. § 3b Abs 3 überlässt außerdem Zuständigkeiten und Satzung der Vereinbarung.
Vorschlag: Eingabe `gemeinsamMitUniOderPH` in `beschwerde` (dann Bundesverwaltungsgericht bzw. `none`, je nach Entscheidung), Vorbehalt in Frage,
Modulköpfen (auch Aufnahme, Gesamtprüfung) und Prüfblatt.

### K2-6 `zulassungMaster`: „nein“ ohne Studium trotz Abs 7a und § 27 Abs 20
`FHG/Hochschullehrgang.lean:133`. `zulassungMaster .keiner .ja ⟨2024,8,1⟩ = some .nein`.
(a) MBA und EMBA können nach Abs 7a allein mit Berufserfahrung zugänglich sein; die Funktion hat keinen Vorbehalt dafür.
(b) § 27 Abs 20: „Die Zulassung zu einem Hochschullehrgang gemäß § 9 Abs. 7 letzter Satz in der Fassung des BGBI. I Nr. 177/2021, ist bis längstens
30. September 2024 zulässig.“ Vom 1. 7. bis 30. 9. 2024 kann also eine Zulassung nach altem Recht offenstehen. Der Modulkopf erwähnt Abs 20, die Funktion
nicht; `FHG/Kollegium.lean:81` sagt zu p27/abs20 sogar „ohne Wirkung auf die modellierten Fassungen“; das Prüfblatt führt Abs 20 als „handled“.
Vorschlag: für `.keiner` `.offen`, wenn der Lehrgang ein (E)MBA ist oder der Stichtag bis 30. 9. 2024 liegt (Grenztage 30. 9./1. 10. 2024 testen); den
Vermerk zu p27/abs20 berichtigen. Der Inhalt der Fassung 177/2021 wurde nicht gelesen.

## K3: überzogene Behauptungen, fehlende Voraussetzungen

### K3-1 `zulassung` hat nicht „alle Voraussetzungen“
`FHG/Studienberechtigung.lean:86`. § 5 Abs 12: „Eine neuerliche Zulassung zur Studienberechtigungsprüfung für diese Studienrichtungsgruppe an der
betreffenden Einrichtung … ist ausgeschlossen.“ Wer dreimal negativ war, erhält im Modell dennoch `.ja`. Auch der Nachweis nach Abs 4 Z 2 (EU/EWR oder
Personengruppenverordnung) fehlt; ob er Zulassungsvoraussetzung ist, ist eine Lesart, die genannt gehört.
Vorschlag: Eingabe `gesperrt` (feststehend `.nein`); Staatsangehörigkeit als Eingabe oder ausgewiesene Annahme; Docstring anpassen.

### K3-2 `ects`: „in Ausnahmefällen“ fehlt
`FHG/Hochschullehrgang.lean:88`. § 9 Abs 2: „kann in Ausnahmefällen weniger ECTS-Anrechnungspunkte betragen, wenn …“. `ects .master 30 .ja false = some .ja`:
Vergleichbarkeit allein genügt im Modell. Vorschlag: zweite Wertung `ausnahmefall`, mit `vergleichbar` durch „und“ verbunden.

### K3-3 Bedingungen der Grade MBA, EMBA, LL.M. als „Katalog“ ausgeschlossen
`FHG/Hochschullehrgang.lean:62` (`@nicht-modelliert p9/abs8`). Abs 8 Z 3 bis 5 verleihen diese Grade nur, „sofern Zugangsbedingungen, Umfang und
Anforderungen mit … mehrerer fachlich in Frage kommender ausländischer …Masterstudien nachweislich vergleichbar sind“. Das ist eine Voraussetzung, kein
Katalog. Vorschlag: kleine Funktion (Bereich, Vergleichbarkeit) oder die Lücke ehrlich begründen.

### K3-4 „mindestens eine selbst abzulegen“ folgt nicht; Antrag fehlt
`FHG/Studienberechtigung.lean:46` und `anerkennung`. `hoechstens_vier` zeigt nur die Höchstzahl der Anerkennungen. Mit Befreiung von zwei Wahlfächern
(Abs 10) und drei Anerkennungen bliebe keine Prüfung abzulegen, obwohl Abs 9 Satz 3 verlangt: „Mindestens eine Prüfung ist an der Einrichtung …
abzulegen.“ Außerdem sind Prüfungen „auf Antrag“ anzuerkennen; `anerkennung` hat diese Eingabe nicht (anders als `befreitVomWahlfach`).
Vorschlag: Eingaben `antrag` und Zahl der Befreiungen (Grenze: anerkannt plus befreit höchstens vier), Befund danach formulieren.

### K3-5 `nichtAnrechnen`: `some false` aus Schweigen
`FHG/Aufnahme.lean:156`. Ohne technisches Problem gilt Z 3 nicht (so der Docstring); das Ergebnis `some false` liest sich als „ist anzurechnen“, obwohl
etwa § 21 einen Antritt auch aus anderem Grund nicht zählen lässt. Bei Verschulden gibt die Funktion richtig `none`.
Vorschlag: auch ohne Problem `none`.

## K4: kleinere Unschärfen

1. `berufsnachweisNoetig`, `erweiterteZusammenarbeitNoetig` (Identität) und `wiederholbar` (`decide (0 ≤ bisher)`, konstant) sind nach AGENTS.md kein
   Modell; mindestens für `wiederholbar` ein Satz über alle `bisher`.
2. `persoenliche_eignung_nie` (`FHG/Aufnahme.lean:142`) heißt „nie“, beweist aber nur ein Datum. Allsatz beweisen oder umbenennen.
3. `@key p16/abs1` und `p16/abs2` decken ganze Absätze, die „kommissionelle Prüfung vor einem facheinschlägigen Prüfungssenat“ ist nicht abgebildet:
   auf Satz bzw. Ziffern einschränken oder als Annahme nennen.
4. Prüfblatt: § 9 (ebenso §§ 7, 13a) ohne Rechtsprechungsabfrage, obwohl § 9 die Lesarten trägt; nachholen oder begründen.
5. `zulassungBachelorProfessional`: Der Docstring sollte wie bei `zulassungMaster` sagen, dass weitere Voraussetzungen des Curriculums nicht geprüft werden.

## Prüfblatt und Grenztage

* „no effect“ stichprobenweise neu gelesen: § 3b (unzutreffend, K2-5), § 8a (zutreffend; Verlängerung nach § 8 Abs 2 bringt keine neue Regel),
  § 23a (zutreffend).
* Stichtage gegen die Vorfassungen: keine Abweichung außer K2-6. Grenzen 20. Geburtstag, 60/61 Zehntelstunden, 179/180/181 und 119/120/121 ECTS,
  59/60 ECTS, Einsichtsfrist 15./16. 6. 2026, § 27 Abs 16 (1./2. 1. 2021) und Abs 24 (31. 12. 2027/1. 1. 2028) stimmen.

## Erledigung

| Fund | Erledigt |
|---|---|
| K2-1 | Befund in `FHG/Akkreditierung` berichtigt, Beispiel mit vier doppelt Qualifizierten ergänzt. |
| K2-2 | `gesamtbeurteilung` verlangt die Vollständigkeit aller Prüfungen, sonst `none`. |
| K2-3 | `gruppenPflicht` heißt `gruppenErfuellt`, Docstring angepasst. |
| K2-4 | `mbaNurErfahrung` ergibt ohne Vorsehung oder Vergleichbarkeit `nein`. |
| K2-5 | `beschwerde` kennt das gemeinsam eingerichtete Studium (§ 3b Abs 6); Frage mit dieser Annahme. |
| K2-6 | `zulassungMaster`: Abs 7a (`mba`) und § 27 Abs 20 ergeben `offen`; die Angabe zu § 27 Abs 20 berichtigt. |
| K3-1 | `zulassung`: Sperre nach Abs 12 und Nachweis nach Abs 4 Z 2 (als Lesart `offen`). |
| K3-2 | `ects`: Ausnahmefall als zweite Wertung. |
| K3-3 | Begründung zu § 9 Abs 8 nennt die nicht modellierte Vergleichbarkeitsbedingung. |
| K3-4 | Befund zu Abs 9 zurückgenommen; `anerkennung` verlangt den Antrag. |
| K3-5 | `nichtAnrechnen` ergibt ohne technisches Problem `none`. |
| K4 | Identitäts- und Konstantenfunktionen entfernt (mit Begründung unter „Nicht modelliert“); `persoenliche_eignung_nie` für alle Tage; Abfragen zu §§ 7, 9, 13a nachgeholt (je 0 Treffer); Vorbehalte zu § 16 und § 9 Abs 6 ergänzt. |
