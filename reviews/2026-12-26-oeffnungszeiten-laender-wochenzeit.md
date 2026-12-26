# Review: Öffnungszeiten NÖ, Salzburg, Steiermark, Vorarlberg (Wochenzeit, Sonntagsarbeit, Messen, Strafen)

Unabhängige Gegenprüfung (26. 12. 2026). Zuerst nur die Normtexte gelesen und die Fragen selbst beantwortet, dann die
neuen Module (`OeZG/Wochengrenze`, vier `Ergaenzung`, `Fragen/LandesOeffnungszeitenWoche`) verglichen. Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

1. `NOeOeffnV.Ergaenzung.nachPara4Zugelassen` mit `.ortParagraph3`, Samstage vor dem 30. 12. 2023: Ergebnis `nein`.
   Beispiel: Campingplatz, 18. 6. 2022, 19.00 Uhr (mit Lean nachgerechnet). Ursache: `samstagP3Erlaubt` ist vor diesem Tag
   falsch, weil die frühere Fassung des § 3 nicht gelesen ist. Der Kopf sagt, ab 2015 werde gerechnet, und `nein` heiße
   „nicht nach § 4“. Aus „nicht gelesen“ wird so „nein“. Behebung: für `.ortParagraph3` vor `giltP3` `offen` (mit Beispiel).
2. `SbgOeffnV.Ergaenzung.messeAusnahme` vor dem 1. 6. 2012: Eine Veranstaltung, die keine Messe ist, ergibt am
   18. 6. 2011, 19.00 Uhr `nein`. Der Kopf verspricht für frühere Tage `offen` (§ 4 erst ab diesem Tag gelesen).
   `messeImSinnDesAbs1` kennt kein Datum. Behebung: Datumsprüfung in `messeAusnahme`.

## Klasse 2 (irreführend)

3. `SbgOeffnV.Ergaenzung.messeAusnahme` verspricht „zu der Zeit nach Z 4“ und „`nein` heißt: Z 4 erlaubt es nicht“,
   rechnet aber die ganze Verordnung mit: Messe am Montag 12.00 Uhr gibt `ja` (aus § 2, nicht aus Z 4), eine Nicht-Messe
   zur selben Zeit `nein`, obwohl § 2 das Offenhalten erlaubt. Behebung: auf Samstag in der Sommerzeit bis 19.00 Uhr
   beschränken (sonst `offen`) oder Name, Docstring und Ausgang ehrlich fassen.
4. `StmkOeffnV.Ergaenzung`, Befunde: „für andere Waren überschreitet er die 72 Stunden“ (87 Stunden). Für Bäckerei und
   Krankenhaus gilt 87,5: `wochengrenze .baeckerei` und `.krankenhaus` geben für diese Woche `ja` (nachgerechnet).
   Gemeint ist „für ein gewöhnliches Geschäft“; Naturblumen anderswo sind offen.
5. Alle vier `wochengrenze`: Verkaufsstellen nach § 7 ÖZG (Bahnhof, Flughafen, Theater, Messen; „Abweichend von den
   Regelungen gemäß den §§ 4 bis 6“) und in Salzburg nach § 4 Abs 1 sind an die 72 Stunden so nicht gebunden. Eingegeben
   als `.allgemein` bekommen sie `nein`. NÖ § 1 Abs 2 lässt § 7 ausdrücklich unberührt. Die Annahme „gewöhnliche
   Verkaufsstelle nach § 4 ÖZG“ steht in keinem Kopf. Behebung: unter „Nicht modelliert“ bzw. Lesarten ausweisen.

## Klasse 3 und 4

6. `noe_sicher_ge_gesetzlich`: Docstring allgemein („die sicheren Minuten sind nie weniger“), Satz nur Montag bis Freitag.
7. `SbgOeffnV.Ergaenzung.beschaeftigungSonntag`: Jugendliche sind keine Eingabe; die Sonntagsruhe nach dem KJBG ist nicht
   ARG und steht nicht unter „Nicht modelliert“ (`frage_sbg_sonntag_personal` sagt `ja` für „Angestellte“).
8. `OeZG.Wochengrenze`, Lesart 3: Dass die Stunden am 24. und 31. 12. „jedenfalls“ zählen, ist eine Lesart. Sie stehen in
   § 6, § 4 Abs 3 nennt nur „Abs. 1 und 2“. Die Gegenlesart sollte genannt sein.
9. `## Rechtsprechung` fehlt in `OeZG.Wochengrenze` und in den Ergänzungen NÖ, Steiermark, Vorarlberg.
10. `NOeOeffnV.Ergaenzung.Fall.markt`: Mit `inListe := true` lassen sich die Sonderbedingungen für Gloggnitz und Melk
    umgehen; im Docstring sagen, dass diese beiden dort nicht einzugeben sind.

## Geprüft ohne Fund

- Selbst beantwortet und übereinstimmend: NÖ 74 Stunden `nein`; NÖ Süßwaren 74 von 75 `ja`; Salzburg voller Rahmen 87
  Stunden; Stmk Bäckerei 90 über 87,5; Stmk Naturblumen abseits des Krankenhauses offen; Vorarlberg außerhalb des
  Kerngebiets 72 Stunden aus dem ÖZG; Messe 3 bis 10 Tage, höchstens zweimal, Abs 4 notwendig, zwei Lesarten des Abs 3;
  Zeiten und Personen nach NÖ § 4 und Stmk § 10; Strafnormen.
- `urteil`: `ja` und `nein` sind bei vollständiger Wocheneingabe und gewöhnlicher Verkaufsstelle (Fund 5) schlüssig.
  Sonntage und Feiertage (auch am Samstag) zählen in der unteren Summe nicht. Vorarlberg zählt Stunden nach 19.30 Uhr
  nach dem ÖZG-Rahmen; das ist als Lesart 2 ausgewiesen.
- `tools/zitate.py` für die fünf Module: OK. Die Fragen und ihre Sätze passen zusammen.
- Prüfblatt: nachgelesen NÖ § 1 (§§ 6 und 7 ÖZG unberührt), Stmk §§ 1 und 10 (ab 2008), Vorarlberg §§ 4 und 6 (ab
  2. 8. 2003): stimmt. Abfrage „Gesamtoffenhaltezeit“ (VwGH, Rechtssätze) wiederholt: 0 Treffer.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `nachPara4Zugelassen`: Z 1 vor dem 30. Dezember 2023 gibt `offen`, mit Beispiel. |
| 2, 3 | `messeAusnahme` rechnet nur noch die Z 4 (Samstag, Sommerzeit, bis 19 Uhr, Abs 2 bis 4), vor Juni 2012 und am Feiertags-Samstag `offen`. |
| 4 | Befund der Steiermark berichtigt. |
| 5 | Annahme gewöhnliche Verkaufsstelle in `OeZG.Wochengrenze` (Lesart 4), im Salzburger Modul und bei den Fragen genannt. |
| 6 | Docstring auf Montag bis Freitag beschränkt. |
| 7 | Jugendliche unter „Nicht modelliert“ in Salzburg genannt. |
| 8 | Gegenlesart in Lesart 3 genannt. |
| 9 | Abschnitte „Rechtsprechung“ ergänzt. |
| 10 | Docstring von `Fall.markt` eingeschränkt. |
