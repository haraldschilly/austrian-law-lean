# Review: Wiener Ölfeuerungsgesetz 2006, Lagerung (§§ 9, 10, 24 Abs 3 und 4)

## Prüfung
Geprüft: `AustrianLawLean/WrOelG/Lagerung.lean` und `AustrianLawLean/Fragen/WrOelG.lean`. Zuerst eigene Antworten aus dem Normtext (§§ 1, 2, 9, 10, 24), dann Vergleich. Kein Lake-Lauf, Rechtsprechung nicht nachgesucht.
In Ordnung: Wortlaut der Zitate; 60/61 l, 20 l, 300 l, 1 000 l, 5 000 l, 50 kW, 2 m bzw. 60 cm; Klassengrenzen 300, 100 000/100 001, 200 000 l; Abstände 1/5/12, 5/10/25, Nachbar 12/25 m; keine Bool-Voreinstellung; `altanlageErgebnis` gibt nie `zulaessig` oder `unzulaessig`; beide Sätze beweisen, was ihr Docstring sagt (Satz unter 300 l: siehe Befund 4).

## Befunde
(L = `WrOelG/Lagerung.lean`, F = `Fragen/WrOelG.lean`)

### Klasse 1 (falsche Antwort)
1. L:97-103, 147-153: lit a, b, c sind alternative Erlaubnisse („darf … nach Maßgabe folgender Bestimmungen“), auch der Öllagerraum bleibt offen. Jede Funktion sagt `unzulaessig`, wenn nur ihre litera nicht passt (500 l in der Wohneinheit, im Raum nach lit b erlaubt; 250 l in Wanne im Aufenthaltsraum, nach lit a erlaubt, `raumErgebnis` sagt nein). Fix: eigener Ausgang „nach dieser litera nicht gedeckt“ oder eine Gesamtprüfung über alle Wege.
2. L:102-103: § 2 Z 9 „Lagerbehälter: ein Behälter, in dem Öl gelagert wird“; § 12 Abs 14 lit c nennt Kanister als Lagerbehälter. 100 l in 20-l-Kanistern in einer Auffangwanne fallen nach dem Wortlaut unter lit a Z 2, das Modell sagt `unzulaessig`. Fix: Eingabe Wanne auch für Kanister (dann Z 2) oder `nichtGeregelt` als benannte Lesart.
3. L:99: Bei Kanistern und Behälter zugleich immer `nichtGeregelt`, auch wenn der Verstoß feststeht (500 l Kanister ohne Wanne plus 10 l; Behälter 400 l; Behälter ungeschützt). Fix: feststehende Verstöße zuerst (unter Beachtung von Befund 2), offen nur die Frage der Addition.
4. L:219, 278-282, Befund L:31: „Außerhalb von Gebäuden darf Öl in oberirdischen Lagerbehältern nur im Industriegebiet und auf Lagerplätzen und Ländeflächen gelagert werden“. Die 300 l stehen erst bei den Abständen. 100 l außerhalb dieser Flächen liefern `nichtGeregelt`, „§ 10 sagt nichts“ ist zu weit. Fix: Ortsprüfung vor der Mengenklasse (`unzulaessig`; Gegenlesart nennen), Satz und Text anpassen.
5. L:217-226: `zulaessig` ohne Nachbargrenze (§ 10 Abs 2: 12 bzw. 25 m) und nur für ein einziges Objekt; 2 m zum Nachbarn und 1 m zur Wand gilt als zulässig. Fix: Abstände zu allen Objektarten und zur Nachbargrenze als Pflichtfelder (oder Ergebnis ausdrücklich „Abstand zu diesem Objekt genügt“).
6. L:223, Befund L:33: Die Schutzzone ist kein 25-m-Abstand zu jedem Objekt. Verboten sind brennbare Gegenstände und Stoffe sowie Gebäude mit Aufenthaltsräumen, zur Lagerung brennbarer Stoffe oder mit nicht feuerbeständigen Außenwänden. Eine feuerbeständige Mauer in 10 m wird fälschlich `unzulaessig`. Fix: Eingabe, ob in der Zone etwas Verbotenes steht.
7. L:125-143: lit c Z 4 verlangt Behälter „doppelwandig mit Leckanzeigesystem und Außenbehältern aus Stahlblech …“ oder gleichwertig. Das Feld `aussenStahlblechOderGleichwertig` lässt Doppelwand und Leckanzeige weg; L:124 behauptet alle sechs Bedingungen. Fix: eigenes Pflichtfeld.
8. L:111-114: lit b Z 7 nennt auch Kanaleinläufe und nicht zur Raumbeleuchtung gehörende elektrische Anlagen; Z 4 auch „aus nicht brennbaren Baustoffen“. Die Feldnamen lassen das weg (Steckdose im Raum: trotzdem `zulaessig`). Fix: Felder ergänzen bzw. vollständig benennen und dokumentieren.
9. F:36-37: „Muss ich umbauen?“ wird praktisch mit nein beantwortet. Nach § 24 Abs 3 gelten §§ 5 Abs 2 bis 5, 6 bis 8, 16, 20 Abs 4 und 5, 21 teils doch; Abs 5 verlangt Nachrüstung (einwandige unterirdische Behälter oder nicht einsehbare Leitungen; Überfüllsicherung), Abs 2 unter Umständen eine andere Heizölart. Fix: „Offen.“ und diese Pflichten nennen.

### Klasse 2 (irreführend)
10. L:180-195: Lit b Z 3 nennt nur „Wänden von Gebäuden in nicht brandabschnittsbildender Ausführung und zu brennbaren Lagerungen“, lit a Z 3 „sonstigen Wänden“. Das gemeinsame `sonstigesOderBrennbar` verlangt in Klasse b auch für andere Wände 25 m. Fix: Objektarten je Klasse, Rest `nichtGeregelt`.
11. L:160-163: `oellagerraumErgebnis` hat keine Eingabe, ob im Öllagerraum gelagert wird; 500 l irgendwo im Haus ergeben `zulaessig`. Fix: Eingabe ergänzen oder als reine Höchstmengenprüfung benennen.
12. L:97-229: Die Funktionen nach §§ 9, 10 kennen § 24 Abs 3 nicht und geben Altanlagen `unzulaessig`; L:21 sagt, der Fall sei „abgetrennt“. Fix: verbinden oder im Docstring die Annahme „keine Altanlage“ nennen.
13. L:21: „ob eine andere Änderung genügt, sagt Abs 4 nicht“. Abs 4 Satz 2 regelt jede andere Änderung: Unterlagen und Abnahmebefund. Fix: so wiedergeben.

### Klasse 3 (Kleinigkeiten)
14. F:29, F:37: Antworten beginnen nicht mit Ja, Nein oder Offen. Fix: Fragen als Ja/Nein stellen. F:15 „der Kanister“ statt „die Kanister“.
15. L:11 kürzt die Z 1 ohne […]. L:38-41 „Wortlautfragen“ sind nicht verständlich bzw. keine. L:50 „beide Fristen sind keine Rechtsfolge“ stimmt nicht. L:155 `wohneinheitAm` setzt nur lit a um, nicht Abs 1. L:48 verweist auf „Nachbarmodule“, im Ordner `WrOelG` liegt nur dieses Modul.

## Ergebnis
9 Befunde Klasse 1, 4 Klasse 2, 2 Klasse 3 (Sammelpunkte). Vor dem Commit beheben: 1 bis 9.

## Erledigung

Der Prüfer hat die Befunde gegen Normtext und Code geprüft. Alle neun Befunde der Klasse 1 sind bestätigt; die Antwort ist die Überarbeitung des Moduls.

| Befund | Erledigung |
| --- | --- |
| 1 (eine litera erlaubt, andere nicht) | § 9 ist aus dem Paket genommen (Befund im Abschnitt „Nicht modelliert“). Die Abstandsfunktionen sind nach Klassen getrennt, die Summe bildet `kombiniere`. |
| 2 (Kanister als Lagerbehälter) | Entfällt mit § 9; im Abschnitt „Nicht modelliert“ als offen benannt. |
| 3 (Kanister und Behälter zugleich) | Entfällt mit § 9. |
| 4 (Ort nach den Mengen) | `aussenErgebnis` prüft den Ort zuerst, für jede Menge (`ort_pflicht`). |
| 5 (Nachbargrenze und alle Objekte) | Abstände zu allen vier Objektarten und zur Nachbargrenze gehen in `kombiniere` ein. Fehlendes Objekt ist `none`. |
| 6 (Schutzzone kein Abstand) | Klasse c nimmt die Schutzzone als Eingabe `schutzzoneFrei` (`schutzzone_pflicht`). |
| 7 (lit c Z 4) | Entfällt mit § 9. |
| 8 (lit b Z 7 und Z 4) | Entfällt mit § 9. |
| 9 (Frage zum Umbau „Nein“) | Frage auf „Offen“ gestellt, die Pflichten aus § 24 Abs 3 sind benannt. |

Klasse 2: Befund 10 (Objektarten je Klasse) ist umgesetzt: „sonstige Wände“ hat in Klasse b keinen Abstand und ergibt `nichtGeregelt`. Befund 11 entfällt mit § 9. Befund 12 (Altanlagen) ist umgesetzt: `aussenMitUebergang` verbindet § 24 Abs 3 mit § 10. Befund 13 (Abs 4) ist richtiggestellt; Satz 2 steht in „Nicht modelliert“.

Klasse 3: Befund 14 (Fragen mit Ja, Nein, Offen) ist umgesetzt. Befund 15: die Zitate sind gekürzt mit „[…]“ bezeichnet; die Verweise auf Nachbarmodule sind entfernt; „Wortlautfragen“ bleiben nur für § 10.

Nicht erledigt: keine. Rechtsprechung wurde durch den Prüfer nicht nachgesucht; im Modul steht die Titelsuche ohne Treffer.
