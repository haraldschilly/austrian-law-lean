# Review: Wiener ADG, Geltendmachung (`AustrianLawLean/WienADG/Geltendmachung.lean`, `AustrianLawLean/Fragen/WienADG.lean`, PRUEFBLATT.md)

Geprüft gegen den Gesetzestext (Gesetzesnummer 20000171, Stand 2027-01-02) und die Fassungen von §§ 4, 4a, 7a bis 2026-12-15; zuerst ohne das Modell beantwortet.
Übereinstimmung: Mindestbetrag 1.000 Euro neben dem Vermögensschaden; Klage unzulässig ohne Schlichtung und nach Einigung binnen drei Monaten; drei Jahre ab 2026-12-16; Belästigung davor offen; Untergrenze nach Abs 5.

## Befunde

1. **Klasse 1.** Docstring `klagevoraussetzungen`: „Nach dem Amtshaftungsgesetz gilt § 4a nicht“. Der Vorbehalt steht nur im Satz über die Schlichtung:
   § 4a Abs 1: „Soweit über Ansprüche nach diesem Gesetz nicht nach den Bestimmungen des Amtshaftungsgesetzes (AHG), BGBl. Nr. 20/1949, in der Fassung BGBl. I Nr. 194/1999, zu entscheiden ist, können diese bei den ordentlichen Gerichten nur geltend gemacht werden, wenn …“.
   Abs 3 lautet ohne Vorbehalt: „Für die gerichtliche Geltendmachung eines Anspruchs aus diesem Gesetz gilt eine Verjährungsfrist von drei Jahren.“ So rechnet auch `verjaehrungJahre` (kein AHG-Parameter, Widerspruch zum Docstring).
   Ändern: Das Schlichtungserfordernis (Abs 1, und damit die Klageschranke des Abs 2) gilt dort nicht; über Abs 3 bis 5 sagt der Vorbehalt nichts.
2. **Klasse 1.** `Sachlage.schlichtungEingeleitet` und `klagevoraussetzungen`: Das Gesetz verlangt mehr als die Einleitung. § 4a Abs 1: „… nur geltend gemacht werden, wenn in der Sache vorher bei der Stelle zur Bekämpfung von Diskriminierungen ein Schlichtungsverfahren gemäß § 7a durchgeführt wurde.“
   § 7a Abs 3: „Das Schlichtungsverfahren endet mit der Einigung oder mit der Zustellung der Bestätigung …“. Ein gestern beantragtes, noch laufendes Verfahren (keine Einigung, keine Bestätigung) ergibt im Modell `offen` statt unzulässig.
   Die Antwort von `frage_wadg_klage_schlichtung` nennt als Grund „weil das Schlichtungsverfahren eingeleitet wurde“.
   Ändern: Feld für „durchgeführt/beendet“ (oder laufendes Verfahren als eigener Fall), Antwort auf „durchgeführt“ umstellen; `offen` nur für beendetes Verfahren ohne beigelegte Bestätigung.
3. **Klasse 1.** Modulkopf „## Geltungsbeginn“, Docstring `fassungNeu`, Prüfblatt Tabelle 1 (§ 12): Der 2026-12-16 wird auf „§ 12 Abs 2“ gestützt. § 12 Abs 2: „Die übrigen Bestimmungen dieses Gesetzes treten mit dem der Kundmachung folgenden Tag in Kraft.“
   „Dieses Gesetzes“ ist das Stammgesetz, nicht die Novelle LGBl. Nr. 58/2026; auch das Fehlen einer Übergangsregel in § 12 sagt über die Novelle nichts.
   Ändern: Datum auf die RIS-Fassungsangabe (LWI40018512, in Kraft ab 2026-12-16) stützen; Inkrafttretens- und Übergangsrecht der Novelle als nicht gelesen bezeichnen.
4. **Klasse 2.** `frage_wadg_belaestigung_alt` und Modulkopf „Lesarten“ behaupten „Das Gesetz sagt nicht, welche Frist … gilt“ bzw. „trifft das Gesetz keine Übergangsregel“, obwohl das Änderungsgesetz nach dem Modulkopf nicht gelesen ist.
   Der Satz in § 4a Abs 3 (oben, Befund 1) trägt nur: Der konsolidierte Text sagt es nicht. Ändern: so formulieren.
5. **Klasse 2.** Die drei Klage- und Fristfragen lassen Bedingungen weg. `frage_wadg_klage_schlichtung` und `…_einigung` setzen stillschweigend `nachAHG := false` (§ 4a Abs 1: „Soweit über Ansprüche nach diesem Gesetz nicht nach den Bestimmungen des Amtshaftungsgesetzes … zu entscheiden ist“); bei Diskriminierung durch Land oder Gemeinde ist das nicht selbstverständlich.
   `frage_wadg_belaestigung_neu` antwortet auf „Wie lange haben Sie Zeit für die Klage?“ nur „Drei Jahre“: Es fehlen Abs 4 („Die Einleitung des Schlichtungsverfahrens (§ 7a Abs. 2) bewirkt die Hemmung der Fristen zur gerichtlichen Geltendmachung.“), Abs 5 und das Schlichtungserfordernis.
6. **Klasse 2.** `Anspruchsart`: Ob eine sexuelle Belästigung unter `.belaestigung` oder `.andere` fällt, bleibt ungesagt; vor dem 2026-12-16 hängt daran `none` oder `some 3`.
   § 2 Abs 1 führt sie getrennt („Weiters ist … auch jede sexuelle Belästigung (§ 3 Abs. 4) … verboten“), die alte Fassung von Abs 3 nannte nur den „Anspruchs aus einer Belästigung“. Ändern: als offene Lesart ausweisen.
7. **Klasse 2.** „Nicht modelliert“ nennt § 5 nicht, und das Prüfblatt führt ihn als „no effect“. § 5: „… glaubhaft gemacht, so hat die beklagte Partei zu beweisen, dass keine Verletzung des Verbotes der Diskriminierung (§ 2) oder von Benachteiligungen (§ 4 Abs. 3) vorgelegen hat.“
   Er kann den Ausgang einer Klage entscheiden. Ebenso fehlt § 4 Abs 1 Satz 3 (Anspruchsgegner: „Der Schadenersatzanspruch besteht gegen folgende Personen:“), obwohl `@key 20000171/p4/abs1` den ganzen Absatz beansprucht.
8. **Klasse 3.** Modulkopf: „die Eingabe `entstanden`“, der Parameter heißt `stichtag`; „Die Funktionen unten kennen daher einen Stichtag“ trifft nur `verjaehrungJahre`; „Beträge und Verfahren im Einzelnen: § 2 (Begriffe und Gründe) …“ ist verrutscht.
9. **Klasse 3.** Kopf der Fragen kündigt „Fragen zu Schadenersatz und Klage“ an; eine Frage zum Schadenersatz (§ 4 Abs 1: „mindestens jedoch auf 1.000 Euro“) fehlt.

## Prüfblatt

* § 5 (no effect): siehe Befund 7. § 11 (no effect): Beschreibung „Landesverwaltung, Ämter“ ist falsch; § 11 heißt „Umsetzung von Unionsrecht“. Das Ergebnis „no effect“ stimmt.
* Spalte frühere Fassungen: LWI40003252 gilt ab 2013-01-01 (2014 ist nur ein Datum im RIS-Kopf); eine eigene ungelesene Fassung „2013 bis 2014“ zeigt die Versionstabelle nicht. Ungelesen ist die Zeit vor 2013, für die `verjaehrungJahre` trotzdem antwortet.
* § 7a: Neu ist auch der letzte Satz von Abs 2; „§§ … 7a … gelesen“ und „§ 7a nicht gelesen im Detail“ widersprechen sich.
* Rechtsprechungstabelle (0 Treffer, plausibel): Das Modul behauptet nichts Gegenteiliges, hat aber keinen Abschnitt „## Rechtsprechung“, der die Suche nennt. Die Grenztage zu 2026-12-15/16 stimmen mit dem Modul.

## Nicht geprüft

* Keine RIS- oder Web-Abfrage: Trefferzahlen, Kundmachungsdatum und Inhalt von LGBl. Nr. 58/2026 sind nicht nachgeprüft.
* Kein Build, keine Gates, keine Mutationsprobe; Fassungen vor 2013 und das AHG nicht gelesen.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Kl. 1, 1: AHG-Vorbehalt galt für die ganze Klage | Bestätigt. `klagevoraussetzungen`: bei `nachAHG` jetzt `offen` (nur die Schlichtungspflicht entfällt); Konstruktor `nichtGeregelt` entfernt; Docstring, Beispiel und ABGLEICH angepasst. |
| Kl. 1, 2: laufendes Schlichtungsverfahren | Bestätigt. Felddoku nennt die Lesart „durchgeführt = eingeleitet und mit Bestätigung abgeschlossen“; Frage 1 nennt „durchgeführt“ und „abgeschlossen“. |
| Kl. 1, 3: In-Kraft-Treten aus § 12 Abs 2 des Stammgesetzes | Bestätigt. Geltungsbeginn und Kommentar nennen jetzt die RIS-Fassungsliste (LWI40018512); das In-Kraft-Treten des Änderungsgesetzes LGBl. Nr. 58/2026 bleibt offen. |
| Kl. 2, 4: „Das Gesetz sagt nicht“ zu bestimmt | Bestätigt; der Satz nennt jetzt „der gelesene Gesetzestext“ bzw. die offene Übergangsfrage. |
| Kl. 2, 5: Fragen ohne Bedingungen | Frage 1 nennt den Ausschluss des AHG und die Abgeschlossenheit; Frage 3 (Belästigung vor 2026-12-16) ist `offen` und nennt die Hemmung nicht. Hemmung bleibt nicht modelliert (siehe Befund 6). |
| Kl. 2, 6: sexuelle Belästigung (§ 3 Abs 4) | Bestätigt. Im Kopf unter „Nicht modelliert“ als offen: weder `belaestigung` noch `andere` zugeordnet. |
| Kl. 2, 7: § 5 und § 4 Abs 1 Satz 3 fehlen | Bestätigt. Unter „Nicht modelliert“ aufgenommen. |
| Kl. 3: `entstanden` gegen `stichtag` | Bestätigt. Kopf auf `stichtag` umgestellt. |
| Kl. 3: Schadenersatz-Frage fehlt | Frage 5 ergänzt (`frage_wadg_schadenersatz_mindestbetrag`, § 4 Abs 1 mit Vermögensschaden neben Entschädigung). |
| Prüfblatt: § 11 „Landesverwaltung, Ämter“ | Bestätigt: nicht gelesen. Im Prüfblatt jetzt „nicht gelesen (nur Stichwort)“; keine Aussage. |
| Prüfblatt: „2013 bis 2014“ | Bestätigt: die Tabelle zeigt LWI40003252 ab 2013-01-01. Der Satz ist im Prüfblatt korrigiert. |
| Prüfblatt: § 7a widersprüchlich | Bestätigt. Jetzt einheitlich „gelesen“; Abs 2a und Abs 4 neu genannt. |
