# Semantisches Review vom 26. Dezember 2026: Grundverkehr, Rechtserwerb durch Ausländer (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/OoeGVG/Auslaender.lean`, `BglGVG/Auslaender.lean`, `KGVG/Auslaender.lean`, `NoeGVG/Auslaender.lean`,
`Fragen/GrundverkehrAuslaender.lean`, Eintrag „Wohnung mieten als Ausländer“ in `site/befunde.md`.

## Prüfumfang

* Zuerst Gesetzestext und Fragen gelesen und eigene Antworten und Grenztage notiert, dann die Module verglichen; das frühere
  Review erst danach gelesen.
* Prüfblatt „ohne Einfluss“ nachgelesen: K-GVG § 17, NÖ GVG § 16, OÖ GVG §§ 16 und 17. Die Einordnung stimmt.
* Abfragen wiederholt: VwGH K-GVG § 13 (Entscheidungstexte) und Bgld. GVG § 11 (Rechtssätze) je 0 Treffer; LVwG NÖ zu § 17:
  LVwG-AV-1113/001-2019 betrifft die Stellung der Gemeinde und § 19 Z 3 lit b, keine Änderung am Modell.
* Kein Build gelaufen. Grenzen und Stichtage stimmen mit meinen Vorab-Antworten überein.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 4.**

## Klasse 2: Widerspruch zwischen Text und Aussage

**2.1 Kärnten: Freizeitwohnsitz bleibt ohne fünf Jahre nicht möglich** (`Fragen/GrundverkehrAuslaender.lean`, Docstring von
`ktn_zweite_wohnung`).
Die Antwort sagt: Ohne fünf Jahre Hauptwohnsitz „Sonst nach diesem Grund Nein; andere Gründe (Betriebsstätte, Raumordnung,
Freizeitwohnsitz) bleiben möglich“. § 15 Abs 1 lit e verlangt für den Freizeitwohnsitz selbst, dass der Erwerber „mindestens
seit fünf Jahren vor dem Rechtserwerb ununterbrochen seinen Hauptwohnsitz in Österreich gehabt hat“; auch `freizeit` prüft
`fuenfJahre`. Gerade in diesem Fall ist lit e also ausgeschlossen. Vorschlag: „Freizeitwohnsitz“ streichen.

**2.2 Oberösterreich: „bei den Organen schon die Hälfte“ gilt nur für Gesellschaften** (`OoeGVG/Auslaender.lean`,
`## Befunde`, erster Punkt).
§ 2 Abs 4 Z 3 lässt bei Gesellschaften die Hälfte der Organe genügen. Beim Verein (Z 4) braucht es beim Leitungsorgan die
Mehrheit, und eine Stiftung mit genau halb österreichischen Organen ist nach Z 5 nicht ausländisch. Das Beispiel im selben
Modul zeigt `istAuslaender (.verein 5000 5000) = false`. Vorschlag: „Bei Gesellschaften (Z 3) zählt …“.

## Klasse 3: zu weit oder Teil fehlt

**3.1 Befund „Wohnung mieten als Ausländer“** (`site/befunde.md`).
* Kärnten: „erst dann eine Genehmigung, wenn sie länger als drei Jahre dauert“ verschweigt den häufigsten Fall. Beim
  unbefristeten Mietvertrag gibt das Modell `offen` (`artPflichtig (.bestand none)`), und wer den Satz liest, kann ihn als
  „die ersten drei Jahre frei“ verstehen. Außerdem werden zusammenhängende Verträge zusammengerechnet.
* Niederösterreich: „ein gewöhnlicher Mietvertrag [braucht] keine“ lässt die Ausnahmen weg, die die Frage `noe_miete` nennt
  (§ 17 Abs 1 Z 2: eigentümerähnliche Stellung; Abs 2: derselbe wirtschaftliche Zweck).

Vorschlag: „In Kärnten braucht eine befristete Wohnungsmiete erst dann eine Genehmigung, wenn sie (zusammenhängende Verträge
zusammengerechnet) länger als drei Jahre dauert; beim unbefristeten Vertrag sagt das Gesetz es nicht ausdrücklich. In
Niederösterreich braucht ein gewöhnlicher Mietvertrag keine, außer er verschafft eine Stellung wie einem Eigentümer oder
Wohnberechtigten oder ersetzt wirtschaftlich einen Kauf.“ Dieselbe Lücke (§ 17 Abs 1 Z 2) hat der erste Punkt unter
`## Befunde` in `NoeGVG/Auslaender.lean`.

**3.2 Kärnten: Ausnahmen nach § 13 Abs 2 lit b, d und e befreien jede Art** (`KGVG/Auslaender.lean`, `ausnahme`).
Lit d betrifft Geschäfte eines Miteigentümers bei Aufhebung der Gemeinschaft oder Änderung der Quoten, lit e den gemeinsamen
Erwerb „zur Begründung von Miteigentum“, lit b die Liegenschaftsteilung. Im Modell ergibt zum Beispiel
`genehmigungNoetig … .baurecht ⟨false, false, false, false, some 5000, none⟩` `some .nein`. Die Arrondierung ist schon auf
`.eigentum` beschränkt. Vorschlag: lit e (und lit d) ebenso auf `art == .eigentum` beschränken, mit Grenzbeispiel. Für
`NoeGVG` gilt Ähnliches bei § 18 Abs 1 Z 4 („Eigentum … übertragen wird“): `genehmigungsfrei18 { liegenschaftsteilung }`
befreit auch Baurecht und Nutzungsrecht; in `genehmigungNoetig` abfangen oder als Annahme nennen.

**3.3 Niederösterreich: sicheres Nein ohne die nötigen Annahmen** (`Fragen/GrundverkehrAuslaender.lean`, `noe_neun_jahre`).
Die Frage sagt nicht, dass kein gleichstellendes Recht (§ 15) und keine Ausnahme (§ 18) vorliegt. Wer als
Drittstaatsangehöriger gemeinsam mit dem österreichischen Ehegatten kauft, braucht keine Genehmigung. „Wohnen seit neun
Jahren“ sollte außerdem „Hauptwohnsitz“ heißen. Vorschlag: „… ohne gleichstellendes Recht, haben seit neun Jahren den
Hauptwohnsitz in Österreich und wollen allein ein Haus kaufen.“

## Klasse 4: Prosa

1. `Fragen`, `bgld_zehn_jahre`: „Fehlt am Vertragstag noch ein Tag und wird auch bis zur Entscheidung nichts daraus“ ist
   schwer verständlich. Vorschlag: „Sind die zehn Jahre auch am Tag der Entscheidung noch nicht voll, ist die Antwort Nein;
   werden sie erst während des Verfahrens voll, ist sie offen.“
2. `BglGVG/Auslaender.lean`, `## Befunde`: „Zehn Jahre legaler Aufenthalt ersetzen das Landesinteresse“ lässt die Bedingung
   weg, dass kein wichtiges öffentliches Interesse beeinträchtigt wird (§ 11 Abs 2 Z 2).
3. `OoeGVG/Auslaender.lean`, `ewr_freizeit`: Der Docstring spricht von Arbeitnehmern und Niedergelassenen, die erste Aussage
   nimmt aber `some .kapital` mit `wohnsitzInAusuebung`. Vorschlag: `some f`.
4. `KGVG/Auslaender.lean`, Feld `Ausnahmen.angehoerige`: Der Nachsatz der lit c fehlt („auch dann, wenn der Ehegatte oder
   eingetragene Partner einer dieser Personen gemeinsam mit dieser erwirbt“). Wer so kauft, setzt sonst `false`.


## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2.1 | Freizeitwohnsitz aus der Aufzählung entfernt |
| 2.2 | Befund auf Gesellschaften eingeschränkt |
| 3.1 | Befund auf der Webseite und im NÖ-Modul um unbefristeten Vertrag, Zusammenrechnung und § 17 Abs 1 Z 2 ergänzt |
| 3.2 | Kärnten: lit d und e nur beim Eigentum; NÖ: § 18 Abs 1 Z 4 nur beim Eigentum; Beispiele ergänzt |
| 3.3 | Frage ergänzt (keine Gleichstellung, Hauptwohnsitz, Erwerb allein) |
| 4 (bgld_zehn_jahre) | Satz umformuliert |
| 4 (Bgld Befunde) | Öffentliches Interesse ergänzt |
| 4 (ewr_freizeit) | Satz gilt für jede Freiheit |
| 4 (angehoerige) | Letzter Halbsatz von lit c ergänzt |

## Nachtrag: letzte Durchsicht vor dem PR

| Fund | Was getan wurde |
|---|---|
| K-GVG § 6 lit b: Ob ein ausländischer Sitz, eine ausländische Hauptverwaltung oder Hauptniederlassung allein genügt, ist nicht eindeutig; das Feld `bindungInOesterreich` legte die engere Lesart nahe | Unter Lesarten genannt; ob lit b zutrifft, ist Eingabe |
| K-GVG § 13 Abs 1 lit b und c: Die Dreijahresgrenze gilt nicht für eine Überlassung mit einer Stellung wie einem Eigentümer | Modulkopf, Frage `ktn_miete` und Befund der Webseite auf den gewöhnlichen Mietvertrag eingeschränkt |
