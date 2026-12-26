# Zweite semantische Prüfung: FHG §§ 3b, 5 bis 11, 13a, 16, 27

Datum: 26. 12. 2026. Gegenstand: die neuen Module unter `AustrianLawLean/FHG/` (Akkreditierung, Aufnahme, Gesamtpruefung, Grade,
Hochschullehrgang, Kollegium, Studienberechtigung) und `AustrianLawLean/Fragen/FHGOrganisation.lean`. Maßstab: der Gesetzestext in der
Fassung vom 26. 12. 2026. Zuerst wurden eigene Antworten aus Text, Fragen und Signaturen gebildet, dann das Modell gelesen. Kein Build.

Klassen: 1 falsches Ergebnis oder falsche Aussage, 2 überzogen oder irreführend, 3 fehlende Prüfung, 4 Text.

## Ergebnis

Die Antworten aller Fragen stimmen mit dem Text überein. Ein Fund der Klasse 1.

## Funde

### 1. (Klasse 1) MBA ohne Studium und ohne Berufserfahrung ist „offen“
`AustrianLawLean/FHG/Hochschullehrgang.lean`, `zulassungMaster`.
`zulassungMaster .keiner true .nein ⟨2026, 1, 1⟩` und `zulassungMaster (.curriculumStudium 179) true .nein ⟨2026, 1, 1⟩` ergeben `.offen`.
§ 9 Abs 7 verlangt einen Studienabschluss. Der einzige Weg ohne ihn (Abs 7a) verlangt „eine mehrjährige einschlägige Berufserfahrung“.
Fehlt sie feststehend, ist die Antwort nein (feststehend schlägt offen).
Vorschlag: außerhalb der Übergangszeit in beiden Zweigen `.offen` nur bei `mba && erfahrung != .nein`, sonst `.nein`; ein Beispiel mit
`.nein` ergänzen. Für Stichtage bis 30. September 2024 bleibt `.offen` (alte Fassung nicht gelesen).

### 2. (Klasse 2) „Keine Berechtigung zum Doktorat aus dem Bachelor“
`AustrianLawLean/FHG/Grade.lean`, `## Befunde` zu `doktorat_nur_master`.
§ 6 Abs 4 nennt nur den „Abschluss eines Fachhochschul-Masterstudienganges oder eines Fachhochschul-Diplomstudienganges“. Der Satz liefert
für den Bachelor `none` (nicht geregelt), die Überschrift macht daraus ein Nein.
Vorschlag: „§ 6 Abs 4 gibt die Berechtigung nur für Master- und Diplomstudiengänge; zum Bachelor sagt er nichts“.

### 3. (Klasse 2) Gemeinsame Studien: jede Person geht zum Bundesverwaltungsgericht
`AustrianLawLean/FHG/Kollegium.lean`, `beschwerde`, `studiengangsleitung_zum_kollegium`.
`beschwerde true .studiengangsleitung .sonstige` und `… .aufnahmewerber` ergeben `some .bundesverwaltungsgericht`. § 3b Abs 6 sagt nur:
„Gegen Entscheidungen in studienrechtlichen Angelegenheiten ist eine Beschwerde an das Bundesverwaltungsgericht zulässig.“ Ob eine
Entscheidung über Aufnahmewerbende oder Dritte darunter fällt, sagt er nicht. Das Modell kennt die Eingabe „studienrechtlich“ nicht. Der
Satz belegt bei gemeinsamen Studien nur die Studierenden.
Vorschlag: eine Eingabe `studienrechtlich`, und im Zweig `gemeinsam` für `.sonstige` (und, wenn unbelegt, `.aufnahmewerber`) `none`.

### 4. (Klasse 2) Entfaltungssätze als Befunde und Schlüsselsätze
`kollegium_18`, `einvernehmen_gdw` (`Kollegium.lean`), `teile_zahl` (`Gesamtpruefung.lean`), `doktorat_nur_master` (`Grade.lean`),
`gebuehr_nur_null` (`Aufnahme.lean`). Sie rechnen nur die eigene Definition nach, sind im Docstring nicht als solche ausgewiesen und stehen
in `## Befunde` und in der Zeile `Modultabelle`.
Vorschlag: im Docstring „entfaltet die Definition“ ergänzen und sie dort nicht als Befund führen. „Stets 18 Mitglieder“ setzt außerdem
voraus, dass genug Vertreter des Lehr- und Forschungspersonals zum Auffüllen da sind.

### 5. (Klasse 3) Rechtsprechung des Bundesverwaltungsgerichts nicht abgefragt
`Grade.lean` und `Kollegium.lean`, `## Rechtsprechung`; Prüfblatt Abschnitt 3.
Gegen Nostrifizierungen geht die Beschwerde an das BVwG (§ 10 Abs 6), abgefragt wurden nur VwGH und VfGH. `"FHG §10"` bei `Bvwg` hat 3
Treffer, alle zu § 6 Abs 6 (teils auch Abs 7) und § 10 Abs 4 Z 4: W128 2318001-2 (27. 4. 2026), W227 2291800-2 (21. 4. 2026),
W129 2312499-1 (12. 12. 2025). Sie behandeln die grundsätzliche und volle Gleichwertigkeit und zitieren ErlRV 234 BlgNR 27. GP. Ihre
Aussagen wurden hier nur in Stichproben gelesen; ein Widerspruch zum Modell fiel dabei nicht auf.
Vorschlag: lesen und im Kopf nennen.

### 6. (Klasse 3) § 8 Abs 4 Sätze 4 und 5 fehlen
`AustrianLawLean/FHG/Akkreditierung.lean`, `entwicklungsteam`.
„Im Falle der Akkreditierung haben mindestens vier Personen des mit der Entwicklung betrauten Personenkreises im Studiengang haupt- oder
nebenberuflich zu lehren. Von diesen müssen zwei … durch Habilitation … ausgewiesen sein und zwei über den Nachweis einer Tätigkeit …
verfügen.“ Eine Rechenregel mit Zahlen, weder modelliert noch als nicht modelliert geführt. Ein Team, das im Antrag genügt, aber später
nicht lehrt, bleibt unbemerkt.
Vorschlag: `entwicklungsteam` auf die Lehrenden anwenden (eigene Funktion oder Docstring) oder `@nicht-modelliert` mit Grund.

### 7. (Klasse 3) Sätze ohne Zuordnung und ein zu weiter Schlüssel
`python3 tools/stellen.py` warnt unter anderem: § 10 Abs 3 Z 1 Satz 5 („Wiederholte Wiederbestellungen sind zulässig.“) und Satz 6, § 10
Abs 3 Z 2, 5, 7, 8, 11, § 10 Abs 2 Sätze 2, 3, 5, § 11 Abs 1 Sätze 2, 3, 6, § 6 Abs 2 Sätze 3, 4, § 9 Abs 7 Sätze 2 bis 4, § 9 Abs 7a
Sätze 2, 3 (Satz 3 ist in `ects` über `mbaNach7a` modelliert, aber nicht getaggt), § 5 Abs 13 Sätze 1, 3, § 8 Abs 2 Z 1, 2, 4.
`Studienberechtigung.anerkennung` trägt `@key p5/abs9` für den ganzen Absatz, obwohl Satz 3 (mindestens eine Prüfung an der Einrichtung)
laut `## Befunde` nicht gerechnet wird.
Vorschlag: Tags bzw. `@nicht-modelliert` je Satz; `@key p5/abs9/satz1-2` und Satz 3 begründet ausnehmen.

### 8. (Klasse 3, gering) Angebot der Studienberechtigungsprüfung
`Studienberechtigung.lean`, `zulassung`. Nach § 5 Abs 2 „kann“ die Prüfung angeboten werden, wenn ein Studium eingerichtet ist. Bietet die
Fachhochschule sie nicht an, liefert die Funktion trotzdem `.ja`.
Vorschlag: eine Eingabe „wird angeboten“ oder die Annahme im Docstring nennen.

### 9. (Klasse 4) Frage zur Einsicht ist unscharf
`Fragen/FHGOrganisation.lean`, `frage_einsicht_zu_spaet`. § 11 Abs 3 befristet das Verlangen, nicht den Anspruch: Wer rechtzeitig verlangt
hat, hat auch am 16. Juni Anspruch.
Vorschlag: „Die Bewerberin verlangt erst am 16. Juni 2026 Einsicht. Muss sie ihr gewährt werden?“

### 10. (Klasse 4) „Eine Studierende“ bei der Studienberechtigungsprüfung
`frage_studienberechtigung_dritter_antritt`. Wer diese Prüfung ablegt, ist Prüfungskandidatin, noch nicht Studierende. Außerdem belegt der in
`## Befunde` genannte `antritt_erloschen_gdw` nicht, dass der dritte Antritt kommissionell ist (das steht nur in einem `example`).

### 11. (Klasse 4) Kopftexte
* `Akkreditierung.lean`: Die Vorfassung des § 8 unterschied sich auch in Abs 4 („facheinschlägig“ neu; die Sätze über die auskunftgebende
  Person und über den Ersatz ausscheidender Personen entfallen), nicht nur in Abs 3, 6 und 7.
* `Kollegium.lean`: `@nicht-modelliert p27/abs18` und `abs19` sagen „ohne Wirkung auf die modellierten Fassungen“. Nach Abs 19 gilt für
  Aufgenommene die Vorfassung weiter, was `Hochschullehrgang.lean` selbst sagt. Grund anpassen.

## Weitere Kontrollen

* Prüfblatt, „no effect“, neu gelesen: § 8a (verweist auf § 8 Abs 2, keine eigene Rechnung), § 23 (Berichtswesen; Abs 2 hat die Frist „bis
  Ende März“, liegt außerhalb des Umfangs), § 23a (Entfall der Datenschutz-Folgenabschätzung). Kein Einfluss auf die Ergebnisse.
* Rechtsprechung wiederholt: `"FHStG §6"` VwGH 2 Treffer, `"FHG §6"` VwGH 1, `"FHStG §10"` VwGH 2, wie im Prüfblatt.
  `"FHG §10"`, `"FHStG §5"`, `"FHStG §11"` bei Justiz und `"Fachhochschul-Studiengesetz §10"` VwGH: 0.
* Grenztage nachgerechnet (20. Geburtstag, Einsicht 15. und 14. März, 1./2. 1. 2021, 30. 9./1. 10. 2024, 31. 12. 2027): keine Abweichung.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `zulassungMaster`: außerhalb der Übergangszeit `nein`, wenn Studium und Berufserfahrung fehlen; Beispiele ergänzt. |
| 2 | Befund in `FHG/Grade.lean` umformuliert: Abs 4 sagt zum Bachelor nichts. |
| 3 | `beschwerde` hat die Eingabe `studienrechtlich`; sonst bei gemeinsamen Studien `none`. |
| 4 | Entfaltende Sätze gekennzeichnet und aus Befunden und Modultabelle genommen. |
| 5 | BVwG-Treffer in `FHG/Grade.lean` und `FHG/Kollegium.lean` genannt, als nicht verwertet. |
| 6 | `lehrendeGenug` rechnet § 8 Abs 4 Sätze 4 und 5. |
| 7 | Tag zu § 5 Abs 9 auf Satz 1 und 2 begrenzt, Satz 3 als nicht modelliert geführt; die übrigen Warnungen der Stellenprüfung bleiben offen. |
| 8 | Annahme im Docstring von `zulassung`: die Einrichtung bietet die Prüfung an. |
| 9, 10 | Fragen umformuliert. |
| 11 | Köpfe von `FHG/Akkreditierung.lean` und `FHG/Kollegium.lean` berichtigt. |

## Nachtrag der Endkontrolle

* § 9 Abs 7 (Berufserfahrung): Die Materialien waren nicht gelesen. ErläutRV 945 BlgNR XXVII. GP, 16, sprechen dafür, dass die
  Berufserfahrung bei jedem Studienabschluss verlangt ist; ErläutRV 2504 BlgNR XXVII. GP, 24, sagen dazu nichts. In Kopf, Frage und
  Befund ergänzt; das Ergebnis bleibt `offen`, weil der Wortlaut beide Lesarten trägt.
* Drei Entscheidungen des BVwG zu § 10 Abs 4 Z 4 (W128 2318001-2, W227 2291800-2, W129 2312499-1) gesichtet: kein Widerspruch zu einem
  gerechneten Ergebnis. Der Satz im Kopf von `FHG/Aufnahme.lean`, die Fachhochschule sei keine Behörde nach AVG, war zu weit und ist
  berichtigt.
* `antragZulaessig` und `lehrendeGenug`: Reichweite im Doc-Kommentar klargestellt (§ 6 Abs 6 Satz 1; § 8 Abs 4 Satz 5).
