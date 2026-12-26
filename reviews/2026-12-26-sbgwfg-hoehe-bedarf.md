# Review: SbgWFG 2025, §§ 6, 10, 13, 14, 20, 21 Abs 1 Z 2 bis 6, Abs 2 und 4, 33, 34, 39 Abs 4

Unabhängige Gegenprüfung: zuerst eigene Antworten aus dem Gesetzestext (RIS, Fassung 25./26. 12. 2026, § 13 auch in der Fassung bis 31. 1. 2026), dann Vergleich mit dem Modell. Keine Rechtsauskunft.

## Umfang

`AustrianLawLean/SbgWFG/Wohnbedarf.lean`, `Einkommen.lean`, `Einstellung.lean`, `Eigentum.lean`, die geänderten Köpfe von `Foerderungswerber`, `Mietwohnung`, `Vertrag`, `Wohnbeihilfe` und die acht neuen Fragen in `AustrianLawLean/Fragen/WohnbaufoerderungSalzburg.lean`. `tools/zitate.py` auf den vier neuen Modulen: OK. Die Ergebnisse zu F1, F2, F3, F5 und F10 sind per `#eval` bestätigt. Den ganzen Gate-Lauf habe ich nicht wiederholt.

## Klasse 1: falsches Ergebnis

**F1. `Wohnbedarf.voraussetzungen6` / `maengelSperre`: die Sperre wird am Tag des Ansuchens geprüft.** § 6 Abs 3 sagt, eine Förderung „darf … solange nicht gewährt werden“. Maßgeblich ist der Tag der Gewährung. Die Funktion nimmt `ansuchen` zugleich als Grenze nach § 50 und als Tag, an dem die Mängelfrist abgelaufen ist oder nicht. Gegenbeispiel: Frist bis 2. 3. 2026, nie behoben, Ansuchen 1. 3. 2026: `some .ja`. Jede Gewährung nach dem 2. 3. ist aber gesperrt. Vorschlag: zwei Parameter (`ansuchen`, `gewaehrung`).

**F2. `Eigentum.ergebnis`, Miet-Kauf nach § 50 Abs 3.** Bei einem Kaufvertrag vor 2025 (Kaufpreisbildung nach dem S.WFG 2015) muss das Ansuchen bis 30. 6. 2025 gestellt sein. `ergebnis ⟨2025,8,1⟩ { art := .mietkauf, ereignis := some ⟨2024,12,1⟩, … }` ergibt `some .ja`. Der Kopf sagt zwar, das werde nicht geprüft, das Ergebnis ist trotzdem ein sicheres `ja`. Vorschlag: bei `.mietkauf` mit Ereignis vor 2025 und Ansuchen nach dem 30. 6. 2025 `nein` (oder mindestens `offen`), mit Grenzsatz 30. 6./1. 7.

## Klasse 2: fehlende Voraussetzung oder nicht ausgewiesene Lesart

**F3. `Einkommen.unterhaltKind`, Doppelresidenz.** Der Satz „Bei gemeinsamer Obsorge (Doppelresidenz) und durch das Gericht festgelegtem hauptsächlichen Aufenthalt ist mindestens … der Hälfte“ steht ohne die Bedingung „nicht verfolgt oder ohne Gericht“. `unterhaltKind 10000 50000 false true` ergibt 10000, nach dem Wortlaut allein 25000. Ob der Satz nur den vorigen ergänzt, ist eine Lesart. Sie steht nirgends; entweder offen lassen oder ausweisen.

**F4. `Einkommen.unterhaltKind`: „dauernd getrenntlebender Eltern“ fehlt.** Der Mindestbedarf gilt nach Satz 2 der lit b nur für Kinder dauernd getrenntlebender Eltern. Weder Parameter noch Docstring nennen das.

**F5. `Einkommen.unterhaltEhegatte`: kein Anspruch als Voraussetzung.** Lit a setzt einen Unterhaltsanspruch voraus („Wird ein solcher Anspruch … nicht entsprechend verfolgt“). Die Funktion setzt auch ohne Anspruch 250 € an. Außerdem nennt der Text bei der Nichtverfolgung den „getrenntlebenden“ Ehegatten; der Docstring erstreckt das ohne Hinweis auf geschiedene. Die Frage `frage_unterhalt_nicht_verfolgt` antwortet „Ja“ ohne die Bedingung, dass ein Anspruch besteht.

**F6. `frage_vorzeitiger_baubeginn` sagt mehr als das Gesetz.** Die Antwort „Ja“ lässt weg: das Verbot trifft nur Objektförderungen (eine Privatperson beim Eigenheim ist nicht betroffen, das Ansuchen um Zustimmung also nicht nötig); die Zustimmung „kann“ erteilt werden; aus ihr folgt kein Förderungsanspruch (§ 20 Abs 2). Dass eine nachträgliche Zustimmung den früheren Beginn heilt, ist außerdem eine Lesart (der Text sagt nur, das Ansuchen könne „auch noch nach Baubeginn gestellt werden“) und gehört unter `## Lesarten` von `Wohnbedarf`.

**F7. `Eigentum`, `## Nicht modelliert`: falsche Zusage zu § 6.** Dort steht, die Genehmigungen (§ 6) seien „in `beguenstigt` enthalten“. `beguenstigt` ist § 8; die Genehmigungen gehören nicht dazu. `ergebnis` kann also `ja` sagen, obwohl § 6 Abs 1 nicht erfüllt ist. Vorschlag: Satz berichtigen oder `voraussetzungen6` verknüpfen.

**F8. `Eigentum.ergebnis` für die Austragwohnung.** § 21 Abs 4 Z 1 verlangt begünstigte Personen ohne § 8 Abs 1 Z 3 (Wohnbedarf). `ergebnis` mit `.bauernhaus` verlangt `beguenstigt` nach § 8 im Ganzen, `austragwohnung` hat `beguenstigtOhneWohnbedarf`. Kein Docstring sagt, wie beide zu verbinden sind; wer `ergebnis` mit dem § 8-Wert eines Auszüglers ohne Wohnbedarf füttert, erhält `nein`.

**F9. `Wohnbedarf.maengelSperre`: laufende Frist.** „Solange die Frist läuft nein“ ist eine Lesart (auch während der Frist sind die Mängel noch nicht behoben). Sie fehlt unter `## Lesarten`.

**F10. `Einstellung.kuendigungszinsen`: unter einem Jahr null.** § 39 Abs 4 lässt die Zinsen ab dem Tag der Kündigung laufen. Die Lesart „je volles Jahr“ liefert für die ersten Monate `some 0`, also ein sicheres „keine Zinsen“, wo der Text nur die Zählweise offen lässt. Vorschlag: nach Monaten oder Tagen rechnen, oder für angebrochene Jahre `none` mit eigenem Parameter.

## Klasse 3: Beleg

**F11. `Eigentum`, `## Rechtsprechung`.** Die Suchworte (‚Wohnbedarf‘, ‚Einkommen Unterhalt‘) betreffen § 21 nicht. „zur Eigentumsförderung nach Abs 1 Z 2 bis 6 nichts gefunden“ ist damit nicht belegt. Eine Suche ‚Salzburg Wohnbauförderung Baubeginnsanzeige‘ (LVwG, Entscheidungstexte) ergab hier 0 Treffer; für die anderen Gerichte fehlt eine passende Abfrage.

## Klasse 4: Prosa

**F12. `frage_grundstueck_700`.** „Nein“ gilt, wenn die 700 m² der Grundstücksbedarf sind. Aufschließungs- und Nebenflächen, die der Gesamtanlage dienen, zählen nach § 21 Abs 2 Z 4 nicht mit; die Antwort sollte das sagen.

**F13. `frage_unterhalt_nicht_verfolgt`.** „Nicht im Fall des § 14 Abs 1 Z 2 lit a“ versteht ein Leser nicht. Gemeint ist das Haushaltseinkommen der Eigentümer oder Mieter nach dem Zugang zur Förderung.

## Geprüft ohne Fund

* § 10 Abs 2 Tabelle, 9 m² (als Lesart ausgewiesen), § 10 Abs 1 nie `nein`.
* § 13 Abs 1 Z 1 bis 3, Stichtag 31. 1./1. 2. 2026, die Ausschlüsse des Abs 2; § 14.
* § 21 Abs 2 Z 3 (10./11. 3. 2026; Samstag 7. 3.: Montag offen), Z 4 (399/400, 699/700), Abs 4 Z 3.
* § 33 Abs 2 und 3, § 34 Abs 2, 3, 4, 6 bis 8.
* Prüfblatt: §§ 24, 30 und 38 (früher „no effect“ bzw. Verordnung) nachgelesen, kein Widerspruch zu den neuen Modulen (§ 38 erlaubt in Katastrophen und Epidemien auf Ansuchen das Absehen von Voraussetzungen; Ermessen bei Abänderung bestehender Verträge). Judikaturabfrage ‚Wohnbeihilfe Einstellung Salzburg‘ (Suchworte, Entscheidungstexte) wiederholt: VwGH 2, LVwG 7 wie angegeben.

## Erledigung

| Fund | Behandlung |
|---|---|
| F1 | `voraussetzungen6` hat einen eigenen Tag der Gewährung; Satz `sperre_am_tag_der_gewaehrung`. |
| F2 | `uebergangMietkauf` (§ 50 Abs 3) in `ergebnis`, Feld `zugesichert2015`, Satz `mietkauf_altvertrag`. |
| F3 | Doppelresidenz bei ordnungsgemäß festgesetztem Unterhalt unter der Hälfte: `none`, als Lesart genannt. |
| F4 | Eingabe `elternGetrennt`. |
| F5 | Eingaben `anspruch`, `geschieden`; Nichtverfolgung gegen Geschiedene nicht geregelt; Frage umformuliert. |
| F6 | Frage und Befund sagen, was offen bleibt; die nachträgliche Heilung ist als Lesart genannt. |
| F7 | „Nicht modelliert“ richtiggestellt. |
| F8 | `austragGesamt` verbindet beide Prüfungen mit der Begünstigung ohne Wohnbedarf. |
| F9 | Als Lesart genannt. |
| F10 | Ergebnistyp `Zinsen` mit `unterEinemJahr` und `keineRegel`. |
| F11 | Neue Abfragen zu Austragwohnung und Miet-Kauf (je keine Treffer), im Kopf genannt. |
| F12, F13 | Fragen ergänzt und in Alltagssprache gefasst. |
