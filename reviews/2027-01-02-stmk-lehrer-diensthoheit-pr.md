# Review: Steiermark Landeslehrer und Musiklehrer (StLLDAG, Verordnung 20000558, StMuLG, Fragen)

Geprüft: Gesetzestexte (20000194, 20000210, 20000558), ältere Fassungen im RIS-Zwischenspeicher, Modelle und Fragen. Zuerst blind (Text und Fragen), dann Vergleich. Zitat-Prüfung: grün. Rechtsprechung (Wiederholung „Musiklehrergesetz“, VwGH-Rechtssätze): 0 Treffer. Kein Build.
Klassen: 1 falsches Ergebnis, 2 Aussage sagt mehr oder anderes als belegt, 3/4 kleiner.

## Klasse 1

**F1. `Fragen/StmkLehrerDiensthoheit.lean`, `frage_musik_leitung`.** Frage: „die Leitung einer Musikschule in der Steiermark … 12 Wochenstunden“, Antwort „Ja“. § 8 Abs 7 gilt nach § 1 nur für Personen, die bis 31. 7. 2014 aufgenommen wurden und keine Erklärung abgegeben haben (so auch `frage_musik_geltung`). Für eine 2020 aufgenommene Leitung ist das „Ja“ aus diesem Gesetz nicht belegt.
Fix: Frage und Antwort auf „eine Leitung, die unter § 1 fällt (bis 31. 7. 2014 aufgenommen, keine Erklärung)“ beschränken.

## Klasse 2

**F2. `StLLDAG/Gesetz.lean` (Kopf, `vorrangStichtag`, `Vorrang.nichtGelesen`), `frage_schulleitung_hoechstens_1000`.** Behauptet: Fassung 2013 bis 16. 8. 2021 „noch nicht gelesen“, § 1 Abs 1 und 6 „stammen aus der Fassung LGBl. Nr. 83/2021“. Die alte Fassung `LST40003022` liegt im Zwischenspeicher und ist in Tabelle und Abs 6 wortgleich; nach § 6 hat die Novelle 2021 nur Abschnittsbezeichnungen und den 2. Abschnitt eingefügt. Das Modell antwortet für ein Verfahren 2019 grundlos „nicht gelesen“.
Fix: `vorrangStichtag`, `nichtGelesen` und die Sätze dazu streichen; Kopf und Antwort: § 1 unverändert seit 22. 8. 2013.

**F3. `StMuLG/Dienstrecht.lean` und `Besoldung.lean`, Stichtag-Funktionen.** Die Stichtage folgen dem Dokumentdatum, nicht der Änderung der gerechneten Regel:
`uebergangsPauschaleStichtag` (1998): § 12 Abs 2 nennt nur § 10 Abs 1, nicht Abs 3. `leiterdienstzulagePromilleStichtag` (2002): § 12 Abs 3 nennt nur § 7 Abs 1. `befristungPruefenStichtag` (2017): § 12 Abs 4 Z 1 hebt nur § 4 Abs 4 auf. `leiterLehrverpflichtungStichtag` (2020): § 8 Abs 7 ist in `LST40003180` (1991 bis 2020) und `LST40026897` gleich.
Umgekehrt hat `tagesmassEingehalten` keinen Stichtag, und „die frühere Fassung ist nicht gelesen“ stimmt nicht mehr: `LST40003180` sagt sechs statt sieben Stunden.
Fix: Für § 8 Abs 7 den Stichtag streichen; beim Tagesmaß vor 14. 9. 2020 mit 6 rechnen; die übrigen drei Stichtage an der alten Fassung prüfen und sonst streichen; Köpfe nachziehen.

**F4. `befristungPruefen`, `befristungPruefenStichtag`.** Ohne Eingabe zu § 1: eine 2018 oder 2026 „erstmals“ begründete Anstellung liefert `rahmenEingehalten` oder `rahmenVerletzt`, obwohl wer nach dem 31. 7. 2014 erstmals aufgenommen wird, nicht unter das Gesetz fällt. Widerspricht `geltungsbereichFestgestellt` für dieselbe Person.
Fix: `Person` als Eingabe, sonst `nichtGeregelt`; Beispiel mit Stichtag anpassen.

**F5. `leiterdienstzulagePromille` (samt Stichtag-Funktion).** Für Leiter, die am 1. 9. 1991 im Dienst waren, tritt ab 151 Stunden nach § 10 Abs 3 die Pauschale „anstelle“ der Leiterdienstzulage. Bei 200 Stunden liefert die Funktion 208, § 10 Abs 3 gibt 104. Die Voraussetzung fehlt als Eingabe und im Docstring.
Fix: Eingabe `imDienstBeiInkrafttreten` (dann ab 151 keine Zulage nach § 7 Abs 2) oder die Annahme im Docstring nennen.

**F6. Kopf `Dienstrecht.lean`, „Nicht modelliert“.** „§ 3 … als Eingabe `lehrbefaehigung`“ und „§ 8a … Zahlen (höchstens drei Schulen, 30 VBÄ) als Eingaben“: Beide Eingaben gibt es nicht.
Fix: „nicht modelliert“ schreiben, oder § 8a Abs 1 (drei Schulen, 30 VBÄ, Administrativkraft) als Funktion fassen.

**F7. Kopf `Verordnung.lean`.** „`none` heißt: … weil die Stufenfolge unter 0 sinken würde“. `abstufung` gibt dort `some 0`; `none` steht nur für Rang 0 (und vor dem Stichtag).
Fix: Satz entsprechend ersetzen und die Untergrenze 0 als Lesart nennen.

**F8. `frage_vorrueckung_zehnter_rang` (ebenso der Titel von `frage_schulleitung_hoechstens_1000`).** „Bekommt in der Steiermark die Bewerberin, die bei der Vorrückung den zehnten Rang hat, Punkte“: Es fehlt, dass es um die Leitung einer land- und forstwirtschaftlichen Schule geht, und gereiht wird nach dem „Vorrückungsstichtag“, nicht „bei der Vorrückung“. So liest es sich wie eine Gehaltsvorrückung aller Bewerberinnen.
Fix: „… um die Leitung einer land- und forstwirtschaftlichen Fachschule, beim Vorrückungsstichtag den zehnten Rang“; bei der zweiten Frage „land- und forstwirtschaftliches“ ergänzen.

## Klasse 3 und 4

- **F9 (3). `persoenlichkeitRangPunkte`, `Bewertung.z2`.** § 6 Abs 1 Schluss (400, 300, 200, je 20 weniger) ist eine einfache Rechenregel und fehlt. Wer die fünf Kriteriumspunkte addiert, gibt `vorrang` ein falsches Z 2. Ausgewiesen; Fix: `persoenlichkeitEndPunkte` ergänzen.
- **F10 (3). `frage_schulleitung_hoechstens_1000`.** Der Satz zeigt nur die Summe der Maximalwerte und ein Beispiel; `Bewertung` ist unbeschränkt (`z1c > z1` oder über 1000 wird angenommen). Fix: Schranken an `Bewertung` oder Antwort auf „die Tabelle ergibt 1 000“ stützen.
- **F11 (3). Köpfe.** `Verordnung.lean` sagt, im Zwischenspeicher liege nur § 4; dort liegen §§ 1 bis 8, die Zitat-Prüfung läuft. Die Verweise auf `fleet/state/topics/…` und `RIS-WANT.md` (auch in beiden StMuLG-Dateien) gibt es im Repository nicht. Fix: durch die Dokumentnummern ersetzen.
- **F12 (4).** `verwendungRangPunkte 0 = 0`, alle anderen Rangfunktionen geben `none`. `verwendungWert` sagt nichts zur Schulleitung an einer anderen Schulart (§ 3 Abs 1 Z 3 nennt nur die ausgeschriebene): im Docstring nennen.
- **F13 (4).** § 10 Abs 1 StMuLG (weitere Anstellungserfordernisse für Leiter bei Eintritt vor 1. 9. 1991) kann noch heute Personen betreffen; im Kopf unter „Nicht modelliert“ mit diesem Grund führen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 | Frage auf eine Leitung beschränkt, die unter § 1 fällt. |
| F2 | `vorrangStichtag` und `nichtGelesen` gestrichen; Kopf und Antwort: § 1 Abs 1 und 6 seit 22. 8. 2013 wortgleich; Notiz im Stand nachgezogen. |
| F3 | Stichtag-Funktionen zu § 4 Abs 3, § 7 Abs 2, § 8 Abs 7 und § 10 Abs 3 gestrichen (Inkrafttretensklauseln des § 12, im Kopf genannt); `tagesmassEingehalten` rechnet vor dem 14. 9. 2020 mit sechs Stunden. |
| F4 | `befristungPruefen` verlangt `Person`; außerhalb des § 1 `nichtGeregelt`. |
| F5 | `leiterdienstzulage` mit Eingabe `imDienstBeiInkrafttreten`; ab 151 Stunden `ersetzt`. |
| F6, F7 | Köpfe berichtigt; `none` nur bei Rang 0, Untergrenze 0 als Lesart bei §§ 4 und 5. |
| F8 | Beide Fragen nennen die land- und forstwirtschaftliche Schule und den Vorrückungsstichtag. |
| F9 | `persoenlichkeitEndPunkte` ergänzt. |
| F10 | Allsatz `gesamt_hoechstens_1000` mit den Gruppenschranken; `Bewertung` selbst prüft die Schranken nicht (im Doc-Kommentar genannt). |
| F11 | Verweise auf Dateien außerhalb des Repositorys durch Dokumentnummern ersetzt. |
| F12, F13 | Im Doc-Kommentar bzw. unter „Nicht modelliert“ genannt. |

Aus der Prüfung der Lean-Aussagen (`reviews/2027-01-02-bundle-volksrechte-schulen-lean-pr.md`): Punkt 4 wie F7; Punkt 5 wie F10;
Punkt 6: `verwendung_rangfolge_monat` und `vorrueckung_endet_bei_null` sind jetzt Allsätze mit Beispielen.
