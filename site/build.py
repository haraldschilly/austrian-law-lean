#!/usr/bin/env python3
"""Liefert die Daten der Webseite für den Bau mit Astro (`web/`, konzepte/astro-umstieg.md).

Dieses Skript schreibt kein HTML-Gerüst: Es liest Markdown, Lean-Module und JSON-Quellen, löst Platzhalter, Links und Namen
der API auf und schreibt je Seite einen Datensatz (Titel, Menüpunkt, HTML-Fragment oder Daten für eine eigene Route) nach
`web/.daten`; Astro baut daraus die Seiten (`web/dist`). Dazu legt es unter `web/.daten/statisch` ab, was Astro unverändert
übernimmt: Stil, `modus.js`, Bilder, Schriften, Diagramme, auf Wunsch die lokalisierte API-Dokumentation (`docs/`) und die
Deklarationskarte (`leanviz/`).

Seiten:`site/start.md` (Startseite), `site/befunde.md` (Befunde: je Thema eine Liste, je Befund eine Unterseite
unter `befunde/`), `site/spannungen.md`
(Wortlaut und Rechtsprechung), `site/fragen.md` (Fragen an
das Gesetz), `site/faelle.md` (Fälle), `site/praxisfaelle.md` (Praxisfälle: entschiedene Fälle, im Modell
nachgerechnet), `site/steuern.md` mit `site/steuern.json` (Übersicht aller Steuern, Abgaben und Gebühren mit
Rechtsgrundlage, Tabelle je Gruppe) und `PLAN.md`. Platzhalter
in den Quellen werden beim Bauen gefüllt, damit nichts doppelt gepflegt wird:

* `<!-- EINSTIEG -->`: Karten zur API-Dokumentation, zur Deklarationskarte und zu den Fragen,
* `<!-- BEITRAEGE -->`: Bestimmungen, Module und Pull Requests je GitHub-Konto (`site/mitarbeit.json`, Git-Geschichte),
* `<!-- AUFGABEN -->`: freigegebene Issues und Ansagen aus demselben Stand,
* `<!-- INHALT -->`: die Tabelle der Module aus `site/module.md`,
* `<!-- FRAGEN -->`: die Fragen aus `AustrianLawLean/Fragen.lean` und `AustrianLawLean/Fragen/*.lean`, mit Lean-Code,
* `<!-- FAELLE -->`: jeder Fall aus `AustrianLawLean/Faelle/`: der Dateikopf als Text, nach dem
  Sachverhalt die Fragen mit Antwort und Lean-Code,
* `<!-- PRAXISFAELLE -->`: jeder Praxisfall aus `AustrianLawLean/Praxisfaelle/`, nach Thema des ersten
  importierten Moduls geordnet; jede Unterseite zeigt den Dateikopf und nach dem Sachverhalt die nachgerechneten
  Sätze mit Lean-Code,
* `<!-- STEUERN -->`, `<!-- STEUERN_UEBERSICHT -->`, `<!-- STEUERN_LAENDER -->`, `<!-- STEUERN_KENNZAHL -->`, `<!-- KOERPERSCHAFTEN_SUMMEN -->`, `<!-- KOERPERSCHAFTEN -->`: die
  Tabellen je Gruppe (Landes- und Gemeindeabgaben je Land), die Zählung je Gruppe, die Zählung je Land und der Satz mit
  der Kennzahl aus `site/steuern.json`,
* `<!-- SPANNUNGEN -->`: die Abschnitte „## Spannungen“ aus den Dateiköpfen aller Lean-Module (Übersicht
  der Hauptthemen; darunter in `spannungen/` je Thema eine Liste, bei `SPANNUNG_TEILE` je Teil des Gesetzes, und je Spannung eine Seite),
* `<!-- FEHLER -->`: die mutmaßlichen Fehler im geltenden Gesetz (Übersicht nach Hauptthema, je Fund eine Unterseite
  unter `fehler/`; die Quelle ist je Fund eine Datei `site/fehler/<name>.md` mit Kopf aus Titel, Bestimmung, Art, Issue,
  Modul und Kurzfassung),
* `<!-- RIS_ABWEICHUNGEN -->`: Stellen, an denen der Text im RIS vom authentischen Bundesgesetzblatt abweicht (je Fund eine
  Unterseite unter `ris-abweichungen/`; Quelle je Fund `site/ris-abweichungen/<name>.md` mit Kopf aus Titel, Fundstelle, Art,
  RIS, Modul und Kurzfassung; `modul` ist eine Lean-Datei oder bei Gruppen ohne Lean-Modul das Werkzeug `tools/gesetzesgruppen.py`,
  Thema dann „Kleine Vorschriften“),
* `<!-- AUSPROBIEREN_BEISPIELE -->`: die Tabelle der Prüfungsseiten unter „Ausprobieren“ (je Seite `ausprobieren/<name>.html`:
  Liste in `site/pruefungen.json`, Gerüst `site/pruefungen/_vorlage.md`, Text `site/pruefungen/<name>.md`; die Eingabe liest
  der Bau aus der Lean-Datei, die Ausgabe aus dem Verzeichnis von `--ausprobieren`, erzeugt von `tools/pruefungen_ausgaben.sh`),
* `<!-- GRUNDRECHTE_ZAEHLUNG -->`, `<!-- GRUNDRECHTE_SCHABLONEN -->`, `<!-- GRUNDRECHTE_KATALOGE -->`: Zählung und
  Lückenliste, Prüfschablonen und die Kartenliste der Kataloge (mit den Hinweisen) der Übersicht „Grundrechte“ aus
  `site/grundrechte.json`; je Katalog eine Unterseite `grundrechte/<id>.html` mit der Tabelle seiner Einträge
  (Prüfung: `python3 tools/grundrechte_karte.py --pruefen`; Größe jeder Seite: `verify/check_seitengroesse.sh`),
* `<!-- RICHTLINIEN_GRUPPEN -->` und `<!-- RICHTLINIEN <gruppe> -->`: Gruppenübersicht und Stellentabelle je Gruppe
  aus `quellen/richtlinien/gruppen.json` und `quellen/richtlinien/<gruppe>.json` (`tools/richtlinien_seite.py`,
  Gruppenseiten und Unterseiten je Richtlinie unter `richtlinien/`),
* `<!-- STAND -->`: der Rechtsstand aus `stand.json`.

Rechtsprechung (`tools/rechtsprechung_seite.py`): Der Abschnitt `## Rechtsprechung` der Lean-Module wird aus den Lean-Dateien gelesen. Daraus entstehen
die Übersicht `rechtsprechung.html` (im Menü unter „Gesetze“), je Gesetz eine Detailseite `rechtsprechung/<kürzel>.html` (große Gesetze auf
mehreren Seiten) mit dem Wortlaut in »…« und der Einordnung je Modul, und, mit `--api-docs`, in der kopierten API-Dokumentation anstelle der
langen Liste eine kompakte Tabelle je Modul (`docs_rechtsprechung`, neben `docs_lokal`; die Lean-Dateien bleiben unverändert). Was der Parser
nicht eindeutig erkennt, bleibt Liste; der Bau gibt die Zählung mit dem Grund je unverändertem Punkt aus.

Unterseiten ohne Platzhalter: `DIAGRAMM_SEITEN` (unter `diagramme/`) und `VERWANDTE_SEITEN` (je Projekt eine Datei
`site/verwandte/<name>.md`, Ausgabe `verwandte/<name>.html`, Übersicht `site/verwandte.md`).

Verweise auf die API: Jeder Name einer Lean-Deklaration oder eines Moduls, der im Text in Code-Schrift steht
(`mietzins_monoton`, `MRG.Mietzins`), wird mit `--api-index` (Datei aus `verify/ApiIndex.lean`) beim Bauen
aufgelöst und zu einem relativen Link auf die API-Dokumentation (`docs/…#Name`). Existiert der Name nicht mehr
oder ist er mehrdeutig, bricht der Bau mit einer Fehlerliste ab (Ausnahmen: `site/code-ohne-api.txt`).
In den Codeblöcken (aus den Lean-Dateien, vom Compiler geprüft) werden Namen der Bibliothek verlinkt, soweit sie sich
eindeutig auflösen lassen (`pre_links`); was sich nicht auflösen lässt, bleibt ohne Link und ist kein Fehler.
Mit `--api-docs` wird zusätzlich geprüft, dass die Anker in der erzeugten doc-gen4-Seite stehen.

Links auf Lean-Dateien werden zu Links in die API-Dokumentation, Links zwischen den Seiten bleiben auf
der Seite, andere relative Links zeigen auf das Repository auf GitHub.

Aufruf:

    python3 site/build.py --daten web/.daten [--api-index TSV] [--ausprobieren DIR] [--api-docs DOC_DIR [--mathjax DIR]] [--leanviz DIR]
    python3 site/build.py --check-only [--api-index TSV] [--ausprobieren DIR]   # nur prüfen, nichts schreiben

`verify/bau_webseite.sh` ruft beides in der richtigen Reihenfolge auf (Daten, dann `pnpm bau` in `web/`).
`DOC_DIR` ist die Ausgabe von doc-gen4 (`docbuild/.lake/build/doc`), sie landet lokalisiert (`docs_lokal`) unter
`DATEN/statisch/docs` und damit unter `web/dist/docs`. `DIR` bei `--leanviz` ist eine LeanViz-Seite
(https://github.com/keithadler/leanviz, deren `site/` mit dem Bündel in `data/`), sie landet unter `web/dist/leanviz`.
Das Verzeichnis von `--daten` wird bei jedem Lauf neu angelegt. Braucht die Pakete `markdown` und `pygments`.
Übernommen und angepasst aus math-convex-analysis.
"""

import argparse
import functools
import datetime
import html
import json
import re
import shutil
import sys
from pathlib import Path
from typing import Callable

import markdown
from pygments import highlight
from pygments.formatters import HtmlFormatter
from pygments.lexers import Lean4Lexer
from markdown.extensions.toc import slugify as toc_slugify  # Anker wie im Inhaltsverzeichnis

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import rechtsprechung_seite  # noqa: E402  (Rechtsprechung als Tabelle und Detailseiten)
from koerperschaften import (KOERPER_GRUPPEN, koerper_ist_mindestens, koerper_laden, koerper_summen, koerper_zahl,
                             link_zahlen, ziele, zuordnung)  # noqa: E402
REPO = "https://github.com/haraldschilly/austrian-law-lean"
TITEL = "Österreichisches Recht in Lean 4"

SEITEN = [
    # (Quelle, Ausgabe); Name und Platz im Menü stehen in MENUE
    ("site/start.md", "index.html"),
    ("site/inhalt.md", "inhalt.html"),
    ("site/karte.md", "karte.html"),
    ("site/gesetze.md", "gesetze.html"),
    ("site/grundrechte.md", "grundrechte.html"),
    ("site/diagramme.md", "diagramme.html"),
    ("site/befunde.md", "befunde.html"),
    ("site/spannungen.md", "spannungen.html"),
    ("site/fehler.md", "fehler.html"),
    ("site/ris-abweichungen.md", "ris-abweichungen.html"),
    ("site/fragen.md", "fragen.html"),
    ("site/faelle.md", "faelle.html"),
    ("site/praxisfaelle.md", "praxisfaelle.html"),
    ("site/steuern.md", "steuern.html"),
    ("site/koerperschaften.md", "koerperschaften.html"),
    ("site/uebersichten.md", "uebersichten.html"),
    ("site/richtlinien.md", "richtlinien.html"),
    ("site/pruefungen.md", "pruefungen.html"),
    ("site/ausprobieren.md", "ausprobieren.html"),
    ("site/plan.md", "plan.html"),
    ("site/mitmachen.md", "mitmachen.html"),
    ("site/hall-of-fame.md", "hall-of-fame.html"),
    ("site/verwandte.md", "verwandte.html"),
    ("site/ueber.md", "ueber.html"),
    ("site/impressum.md", "impressum.html"),
]
# Übersichtsseiten (eine Alltagsfrage quer über Gesetze oder Länder), gegliedert wie das Menü „Alltag“: je Zwischentitel Zeilen
# (Quelle, Ausgabe, Name im Menü, Satz). Einzige Quelle für den Bau, das Menü „Alltag“ und die Tabellen auf `uebersichten.html`; eine
# neue Seite braucht nur eine Zeile hier. Quelle `None`: eine Hauptseite, die in `SEITEN` steht und hier ihren Platz im Menü hat.
# Reihenfolge: was vermutlich zuerst gebraucht wird, steht vorne.
UEBERSICHT_GRUPPEN = [
    ("Fristen und Behörden", [
        ("site/fristen.md", "fristen.html", "Fristen", "Wie lange haben Sie Zeit? Beschwerde, Rücktritt, Gewährleistung, Verjährung und mehr."),
        ("site/meldepflichten.md", "meldepflichten.html", "Was muss ich melden?", "Umzug, Geburt, Heirat, Todesfall: wem Sie was bis wann melden."),
        ("site/gerichte.md", "gerichte.html", "Welches Gericht?", "Welches Gericht zuständig ist, erste und nächste Instanz, und alle Gerichte nach Ländern."),
        ("site/formvorschriften.md", "formvorschriften.html", "Formvorschriften", "Mündlich, unterschrieben oder beim Notar: welche Form das Gesetz verlangt."),
        ("site/aufbewahrung.md", "aufbewahrung.html", "Aufbewahren und Löschen", "Wie lange Rechnungen, Unterlagen und Daten aufzuheben oder zu löschen sind."),
    ]),
    ("Geld", [
        ("site/betraege.md", "betraege.html", "Beträge des Jahres", "Die Euro-Beträge 2026 und 2027: Familie, Pension, Pflege, Steuern, Pfändung, Vignette."),
        (None, "steuern.html", "Steuern und Abgaben", "Jede Steuer, Abgabe und Gebühr mit Gesetz und Paragraph."),
        ("site/landesabgaben.md", "landesabgaben.html", "Abgaben in Land und Gemeinde", "Übernachten, Zweitwohnung, Hund, ORF und Bauen: die neun Länder nebeneinander."),
    ]),
    ("Familie und Alter", [
        ("site/altersgrenzen.md", "altersgrenzen.html", "Altersgrenzen", "Was ab welchem Geburtstag gilt, von der Geburt bis zur Pension."),
        ("site/jugendschutz.md", "jugendschutz.html", "Jugendschutz", "Ausgehzeiten, Alkohol, Nikotin, Übernachten: die neun Länder nebeneinander."),
        ("site/bestattung.md", "bestattung.html", "Todesfall und Bestattung", "Wer entscheidet, wie lange Zeit ist, Urne daheim: die neun Länder nebeneinander."),
    ]),
    ("Zusammenleben", [
        ("site/hunde.md", "hunde.html", "Hunde", "Leine, Listenhunde, Sachkunde, Versicherung und Meldung in allen neun Ländern."),
        ("site/laerm-betteln.md", "laerm-betteln.html", "Lärm und Betteln", "Lärm und Betteln: die neun Länder nebeneinander."),
        ("site/feiertage.md", "feiertage.html", "Feiertage", "Welches Gesetz welchen Tag als Feiertag zählt, Bund und Länder."),
        ("site/wahlen-land-gemeinde.md", "wahlen-land-gemeinde.html", "Wählen in Land und Gemeinde", "Wer darf Landtag und Gemeinderat wählen, ab wann, und reicht ein Zweitwohnsitz? Die neun Länder nebeneinander."),
    ]),
    ("Natur", [
        ("site/zelten-baeume.md", "zelten-baeume.html", "Zelten und Bäume fällen", "Zelten, Wohnmobil, Baumschutz: die neun Länder nebeneinander."),
        ("site/schutzgebiete.md", "schutzgebiete.html", "Nationalparks und Schutzgebiete", "Was darf man in Nationalparks und Naturschutzgebieten? Die Länder nebeneinander."),
        ("site/jagd-fischerei.md", "jagd-fischerei.html", "Jagen und Fischen", "Welche Karte, ab welchem Alter, Jagd auf eigenem Grund: die neun Länder nebeneinander."),
    ]),
    ("Beruf und Organisationen", [
        (None, "koerperschaften.html", "Kammern und Gesellschaften", "Was Gesetze gründen: Kammern, Universitäten, Fonds, GmbHs, mit Anzahl und Gesetz."),
        ("site/pflichtexemplare.md", "pflichtexemplare.html", "Pflichtexemplare", "Buch oder Zeitschrift herausgeben: wohin wie viele Stücke."),
    ]),
]
SEITEN += [(z[0], z[1]) for _, zeilen in UEBERSICHT_GRUPPEN for z in zeilen if z[0]]


def uebersichten_tabelle() -> str:
    """Die Tabellen der Seite `uebersichten.html` (Markdown), je Zwischentitel des Menüs „Alltag“ eine."""
    return "\n".join(
        f"## {titel}\n\n| Seite | Worum es geht |\n|---|---|\n"
        + "".join(f"| [{name}]({ausgabe}) | {satz} |\n" for _, ausgabe, name, satz in zeilen) for titel, zeilen in UEBERSICHT_GRUPPEN)


def gruppen_untermenue() -> list[tuple]:
    """Untermenü „Gleichartige Verordnungen“: zuerst „Alle Gruppen“ mit Trennstrich, dann je Gruppe aus `site/gesetzesgruppen.json`
    (Feld `menuename`, sonst `name`)."""
    gruppen = json.loads((ROOT / "site" / "gesetzesgruppen.json").read_text(encoding="utf-8"))["gruppen"]
    return [("gesetze/gruppen.html", "Alle Gruppen", True)] + [(f"gesetze/gruppen/{g['id']}.html", g.get("menuename", g["name"])) for g in gruppen]


# Das Menü: einzige Quelle für die Navigation jeder Seite und für die Übersicht auf der Startseite (`<!-- EINSTIEG -->`).
# Gruppe: (Titel, Satz auf der Startseite, Abschnitte); Abschnitt: (Zwischentitel oder "", Einträge); Eintrag: (Ziel, Name im Menü,
# Beschreibung auf der Startseite[, Untermenü]). Das Untermenü (dritte Ebene, optional) ist eine Liste von (Ziel, Name[, Trenner]); es
# klappt im Kopf seitlich auf und fehlt auf der Startseite. Trenner True zieht nach dem Eintrag einen Strich.
# Jede Hauptseite steht genau einmal im Menü (der Bau bricht sonst ab), eine neue Seite braucht also hier einen Platz. Ein Ziel mit
# Anker (`uebersichten.html#wohnen-und-miete`) zählt nicht als Platz der Seite.
MENUE = [
    ("Alltag", "Kurz nachsehen, was gilt.", [
        ("", [("uebersichten.html", "Alles auf einen Blick", "Alle Alltagsthemen auf einer Seite.")]),
        ("Lebensbereiche", [
            ("uebersichten.html#wohnen-und-miete", "Wohnen und Miete", "Mietvertrag, Kündigung, Heizkosten, Nachbarn."),
            ("uebersichten.html#arbeit", "Arbeit", "Urlaub, Krankenstand, Kündigung, Karenz."),
            ("uebersichten.html#auto-und-verkehr", "Auto und Verkehr", "Führerschein, Tempo, Section Control, Parken."),
            ("uebersichten.html#erben-und-testament", "Erben und Testament", "Testament, Verlassenschaft, Steuern."),
        ]),
    ] + [(titel, [z[1:] for z in zeilen]) for titel, zeilen in UEBERSICHT_GRUPPEN]),
    ("Fragen und Fälle", "Konkrete Fragen, gelöst mit den Regeln im Modell.", [("", [
        ("fragen.html", "Fragen", "Kurze Fragen aus dem Alltag, mit geprüfter Antwort."),
        ("pruefungen.html", "Verträge und Statuten prüfen", "Mietvertrag, Arbeitsvertrag oder Vereinsstatuten gegen zwingendes Recht."),
        ("ausprobieren.html", "Selbst ausprobieren", "Einen Vertrag selbst prüfen lassen, Schritt für Schritt."),
        ("faelle.html", "Übungsfälle", "Sachverhalte wie in einer Prüfung, gelöst über mehrere Gesetze."),
        ("praxisfaelle.html", "Echte Entscheidungen", "Entscheidungen von OGH, VwGH und VfGH, nachgerechnet und mit dem Spruch verglichen."),
    ])]),
    ("Gesetze", "Was erfasst ist und was noch fehlt.", [("", [
        ("inhalt.html", "Nach Themen", "Alle Gesetze, Bestimmungen und wichtigsten Sätze, nach Lebensbereichen."),
        ("gesetze.html", "Nach Paragraphen", "ABGB, StGB, AVG und andere, Paragraph für Paragraph."),
        ("grundrechte.html", "Grundrechte", "StGG, EMRK, B-VG und Datenschutz, mit Prüfschablonen und Lücken."),
        ("rechtsprechung.html", "Rechtsprechung", "Rechtssätze der Gerichte je Gesetz, mit Wortlaut und Einordnung in den Modulen."),
        ("richtlinien.html", "Richtlinien", "Was Verwaltungsrichtlinien sagen, getrennt vom Gesetz."),
        ("gesetze/gruppen.html", "Gleichartige Verordnungen", "Hunderte kurze Verordnungen gleicher Art, gebündelt, teils mit Österreich-Karte.",
         gruppen_untermenue()),
        ("karte.html", "Was schon erfasst ist", "Alle geltenden Gesetze als Flächen, die erfassten eingefärbt."),
    ])]),
    ("Was auffällt", "Was beim genauen Lesen der Gesetze sichtbar wird.", [("", [
        ("befunde.html", "Leicht übersehen", "Stichtage, Rundungen und Grenzfälle, die beim Lesen untergehen."),
        ("spannungen.html", "Gesetz und Gerichte", "Wo Wortlaut und Rechtsprechung auseinandergehen."),
        ("fehler.html", "Fehler im Gesetz", "Verweise ins Leere, widersprüchliche Zahlen, falsche Einheiten."),
        ("ris-abweichungen.html", "Fehler im RIS", "Wo der Text im RIS vom Bundesgesetzblatt abweicht."),
        ("diagramme.html", "Diagramme", "Fristen, Pflichten und der Stufenbau der Rechtsordnung als Bild."),
    ])]),
    ("Projekt", "Worum es geht und wie man mitmacht.", [
        ("", [
            ("ueber.html", "Über das Projekt", "Idee, Arbeitsweise, Papers und Lizenz. With a summary in English."),
            ("mitmachen.html", "Mitmachen", "Eine Aufgabe auswählen und den Auftrag für den eigenen KI-Agenten kopieren."),
            ("hall-of-fame.html", "Hall of Fame", "Wer zum Projekt beiträgt und welche Arbeiten übernommen wurden."),
            ("plan.html", "Plan", "Ziel, Stand und woran gerade gearbeitet wird."),
            ("verwandte.html", "Verwandte Projekte", "Vergleich mit Catala, L4, Offenes Recht und anderen."),
            ("impressum.html", "Impressum", "Offenlegung, Urheberrecht und Datenschutz."),
        ]),
        ("Der Lean-Code", [
            ("was-lean-beweist.html", "Was Lean beweist", "Was bewiesen ist, was geprüft wird und was offen bleibt."),
            ("docs/AustrianLawLean.html", "API-Dokumentation", "Alle Definitionen und Sätze zum Nachschlagen."),
            ("leanviz/", "Karte der Sätze", "Welcher Satz auf welchem anderen aufbaut."),
            (REPO, "GitHub", "Quellcode, Issues und Beiträge."),
        ]),
    ]),
]


def menue_eintraege() -> list[tuple[str, tuple]]:
    """Alle Einträge von `MENUE` mit dem Titel ihrer Gruppe."""
    return [(g, e) for g, _, abschnitte in MENUE for _, eintraege in abschnitte for e in eintraege]


# Unterseiten unter „Diagramme“: (Quelle, Ausgabe unter AUSGABE/). Jede Seite hat Inhaltsverzeichnis und die Navigation „Diagramme“.
DIAGRAMM_SEITEN = [
    ("site/dot.md", "diagramme/ablaeufe.html"),
    ("site/stufenbau.md", "diagramme/stufenbau.html"),
    ("site/zpo-diagramme.md", "diagramme/zpo.html"),
    ("site/stpo-diagramme.md", "diagramme/stpo.html"),
    ("site/kurzzeitvermietung-diagramm.md", "diagramme/kurzzeitvermietung.html"),
]
# Unterseiten unter „Verwandte Projekte“ (je Projekt oder Gruppe eine Seite): (Quelle, Ausgabe). Navigation „Verwandte Projekte“.
VERWANDTE_SEITEN = [
    ("site/verwandte/offenes-recht.md", "verwandte/offenes-recht.html"),
    ("site/verwandte/usa-kanada-italien.md", "verwandte/usa-kanada-italien.html"),
    ("site/verwandte/leanvidhan.md", "verwandte/leanvidhan.html"),
    ("site/verwandte/weitere-arbeiten.md", "verwandte/weitere-arbeiten.html"),
    ("site/verwandte/lean-projekte.md", "verwandte/lean-projekte.html"),
]
# Einzelne Leserseiten (im Menü unter „Projekt“).
LESER_SEITEN = [
    ("site/was-lean-beweist.md", "was-lean-beweist.html", "was-lean-beweist.html"),
]
MIT_INHALTSVERZEICHNIS = ("inhalt.html", "gesetze.html", "grundrechte.html", "befunde.html", "spannungen.html", "fehler.html", "ris-abweichungen.html", "fragen.html", "faelle.html",
                          "praxisfaelle.html", "steuern.html", "koerperschaften.html", "richtlinien.html", "pruefungen.html", "ausprobieren.html", "plan.html",
                          "verwandte.html", "ueber.html")


def link(href: str, basis: str = "") -> str:
    """Bildet einen Link der Markdown-Quellen auf einen Link der Webseite ab."""
    if re.match(r"^[a-z]+:", href) or href.startswith("#"):
        return href
    pfad, _, anker = href.partition("#")
    anker = f"#{anker}" if anker else ""
    if pfad in ("protocol.txt", "auftrag.js", "mitarbeit.json"):
        return basis + pfad
    if re.fullmatch(r"(?:dot/[a-z0-9-]+\.(?:dot|svg)|umfang\.svg)", pfad):  # Ausgaben von tools/dot_export.sh / umfang.svg
        return basis + pfad
    if pfad in ("dot.md", "dot.html"):
        return basis + "diagramme/ablaeufe.html" + anker
    for quelle, ausgabe in DIAGRAMM_SEITEN + VERWANDTE_SEITEN:
        if pfad in (quelle, Path(quelle).name):
            return basis + ausgabe + anker
    for quelle, ausgabe, _ in LESER_SEITEN:
        if pfad in (quelle, Path(quelle).name):
            return basis + ausgabe + anker
    if pfad.endswith(".html"):  # schon eine Seite der Webseite (oder docs/, leanviz/)
        return (basis + href) if not href.startswith("../") else href
    for quelle, ausgabe in SEITEN:
        if pfad in (quelle, Path(quelle).name):
            return basis + ausgabe + anker
    m = re.fullmatch(r"(AustrianLawLean(?:/[A-Za-z0-9_]+)*)\.lean", pfad)
    if m:
        return f"{basis}docs/{m.group(1)}.html{anker}"
    return f"{REPO}/blob/main/{pfad}{anker}"


LISTENPUNKT = re.compile(r"^ {0,3}(?:[-*+]|\d+\.) ")


def listen_trennen(text: str) -> str:
    """Leerzeile vor einer Liste, die direkt auf eine Absatzzeile folgt (wie GitHub es darstellt)."""
    aus: list[str] = []
    im_code = False
    for zeile in text.splitlines():
        if zeile.lstrip().startswith("```"):
            im_code = not im_code
        vorher = aus[-1] if aus else ""
        if (not im_code and LISTENPUNKT.match(zeile) and vorher.strip()
                and not LISTENPUNKT.match(vorher) and not vorher.startswith(" ")):
            aus.append("")
        aus.append(zeile)
    return "\n".join(aus) + "\n"


def module_tabelle() -> str:
    """Die Tabelle der Module mit Fließtext (`site/module.md`), ohne den Kommentar am Anfang."""
    text = (ROOT / "site" / "module.md").read_text(encoding="utf-8")
    return re.sub(r"^<!--.*?-->\s*", "", text, flags=re.S).strip()


# --- Spannungen aus den Dateiköpfen ------------------------------------------------------------

# Arten (Feld „**Art:**“ eines Eintrags) in der Reihenfolge der Seite.
SPANNUNG_ARTEN = {
    "Ergänzung": "Die Rechtsprechung ergänzt den Wortlaut",
    "Einschränkung": "Die Rechtsprechung schränkt den Wortlaut ein",
    "Analogie": "Die Rechtsprechung überträgt eine Regel auf einen ungeregelten Fall",
    "Unionsrecht": "Unionsrecht verdrängt den Wortlaut",
    "Höchstgericht": "Ein Höchstgericht und der unveränderte Wortlaut",
    "Materialien": "Materialien und Rechtsprechung oder Wortlaut gehen auseinander",
    "Gerichte": "Gerichte entscheiden verschieden",
    "Novelle": "Rechtsprechung zu einer früheren Fassung",
    "Verwaltungspraxis": "Eine Richtlinie oder ein Erlass und der Wortlaut gehen auseinander",
}


def spannungen() -> list[dict]:
    """Alle Einträge „### Titel“ unter „## Spannungen“ in den `/-! … -/`-Köpfen der Lean-Module."""
    eintraege = []
    for datei in sorted((ROOT / "AustrianLawLean").rglob("*.lean")):
        for block in re.findall(r"/-!(.*?)-/", datei.read_text(encoding="utf-8"), re.S):
            m = re.search(r"^## Spannungen[ \t]*\n(.*?)(?=^## |\Z)", block, re.S | re.M)
            if not m:
                continue
            for teil in re.split(r"^### ", m.group(1), flags=re.M)[1:]:
                titel, _, rest = teil.partition("\n")
                art = re.search(r"\*\*Art:\*\*\s*([^\n.,;—–-]+)", rest)
                art = art.group(1).strip() if art else ""
                zeile = re.search(r"\*\*Art:\*\*([^\n]*)", rest)
                gefunden = [k for k in SPANNUNG_ARTEN if zeile and k in zeile.group(1)]
                if art not in SPANNUNG_ARTEN or len(gefunden) != 1:
                    print(f"WARNUNG: Spannung „{titel.strip()}“ ({datei.relative_to(ROOT)}): "
                          f"„**Art:**“ ist {('„' + zeile.group(1).strip() + '“') if zeile else 'nicht vorhanden'}, "
                          f"verlangt ist genau ein Schlüssel aus {', '.join(SPANNUNG_ARTEN)}", file=sys.stderr)
                eintraege.append({"titel": titel.strip(), "text": rest.strip(), "art": art,
                                  "datei": str(datei.relative_to(ROOT))})
    return eintraege


# --- Themen: eine Zuordnung für alle Seiten (Inhalt, Befunde, Spannungen, Fragen, Fälle, Prüfungen) ------

# Die Gruppen 1 bis 7 sind die von Fällen und Fragen (`FALL_GRUPPEN`), 8 sammelt, was keinem Thema gehört.
THEMEN_ZUSATZ = {8: "Querschnitt und Grundlagen", 9: "Kleine Vorschriften"}

# Hauptthema eines Moduls nach seinem Verzeichnis (Gesetz); Ausnahmen je Datei in `THEMA_DATEI`.
# Ein neues Gesetzesverzeichnis braucht hier einen Eintrag, sonst steht es unter „Weitere“.
THEMA_GESETZ = {
    1: "AesthOpG EheG EPG KBGG EKPG FamZeitbG FMedG IVFFondsG FLAG PatVG StVfG OTPG NAeG UVG VKG AussStrG GKTG NTG ErbStG AerzteG KAKuG StKAG OoeKAG SKAG TirKAG Krankenanstalten GuKG UbG HeimAufG AMG ApothekenG BSG GSG PStG RelKEG TEG WrLBG BKJHG WKJHG KKJHG TKJHG StKJHG "
       "HebG MTDG PsychG PsychThG BgldLBG KtnBStG NOeBestG OoeLBG SbgLBG StmkLBG VbgBestG",
    2: "AMPFG AMSG KliBG WHKZG GebBremseG APG APSG APflG ARG ASVG ASchG AUeG AVRAG AZG AlVG AngG ArbVG AuslBG BAG BBG BEinstG BMSVG BPGG BSVG "
       "EFZG GSVG GlBG HBeG IESG KJBG MSchG SchPflG SchUG SchVG SchUGBKV SchZG SchOG StudFG SchBG UG FHG HG HSG UrlG SHGG WMG SOHAG NOeKGG OoeKBBG FreiwG DLSG "
       "WrKGG WrJSchG OoeLVBG BgldJSchG KOVG KGEG OFG HOG WFBG BDG GehG VBG PG1965 FeiertagsruheG DHG BUAG BKUVG NVG LAG LDG PKG BezugeG RUG BRPG HbG HeimarbG BSchEG FSVG JournG KSVFG NSchG TRDG KtnHG TirHPG WrWWPG Heimrecht "
       "UFGAE Jugendschutz KJSG NOeJG OoeJSchG SJG StJG TJG VbgKJG KKBBG TKBG VbgKBBG GemVBG SbgGVBG StmkGVBG TirGVBG BgldSHG KtnSHG NOeSHAG OoeSHG SbgSHG TMSG",
    3: "TGVG MRG RichtWG WEG BTVG WGG WrBaumSchG WWFSG HeizKG BgldBauG KBO NOeBO OoeBauO SbgBauPolG StmkBauG TBO VbgBauG WrBO GBG BauRG "
       "GrStG BWAG DMSG ElWG MaklerG GrEStG GGG WWBG Raumordnung EAVG EWG EAG LiegTeilG WKlG KlGG NOeCPG KtnCPG SbgCampG TirCampG VbgCampG BgldCampG SbgGVG StmkGVG VGVG "
       "Bauordnung WrAufzG KtnAG TirAufzHG OoeAufzG NOeAufzO BglGVG KGVG NoeGVG OoeGVG BgldWFG KtnWBFG OoeWBFG SbgWFG StmkWFG TirWFG VbgWBFG KtnStrG OoeStrG StmkStrG TirStrG NOeStrG VbgStrG SbgStrG BgldStrG StudHG",
    4: "BSpG ABGB FAGG KSchG VGG PRG VKrG TNG AStG ZivMediatG EO PHG ZaDiG VZKG VersVG KHVG VOEG TKG ECG EKHG EisbBFG MarkSchG NOeFischG OoeFischG BWG ESAEG FMGwG "
       "NOeJagdG OoeJagdG StmkFischG WRG ForstG Naturschutz AWG OoeAWG StmkAWG TirAWG UVPG IGL LMSVG "
       "BgldJagdG StmkJagdG TirJagdG VbgJagdG BgldFischG KtnFischG SbgFischG TirFischG VbgFischG WrFischG SbgJagdG KtnJG WrJagdG BgldBZG KtnBiWG OoeBZG StmkBZG TirBWG VbgBZG",
    5: "AktG BAO EStG FinStrG FlexKapGG GenG GesAusG GewO GmbHG IO InvFG KStG KommStG KryptowaehrungsVO UGB UStG UmgrStG SpaltG UmwG WAG KMG BoerseG VAG "
       "VbVG VerG WiEReG UWG KartG WettbG PSG StiftEG OeZG BVergG LandesVergabe KtnVergRSG SbgVergKG VbgVergNG BgldVergRSG StmkVergRSG GebG NoVAG MinStG NEHG ALSAG LFAbgabe LandesAbg Einfuhr PakStG FlugAbgG VersStG EKEG URG HAG BgldKFBG "
       "ElAbgG ErdgasAbgG KohleAbgG EnAbgVergG EKBSG EKBFG Energieabgaben TabStG AlkStG BierStG TabMG SchaumwStG KfzStG "
       "WrTanzG OoeTanzG StmkTanzG WKG AKG LWKammer WerbeAbgG KatFG DigiStG StabAbgG MinBestG ZuwAbgG VfGG VwGG BVwAbgV KGG PunzG TAeG ZTG FSchStG TourismusAbg GemeindeAbg AbgEO "
       "BgldBuG KtnBuG NOeBuG StmkBuG WrBuG Tanzschulen TSchischG SbgSSchG KtnSSchG KtnMSchG NOeMSchG OoeMSchG TirMSchG VbgOeffnV NOeOeffnV StmkOeffnV SbgOeffnV",
    6: "AGesVG AVG VStG VwGVG ZustG StGB StPO GSchG JGG SMG SPG StVO FSG KFG WaffG PyroTG TSchG TTG TVG TilgG StRegG GSpG BStMG WrParkG WrVG "
       "NOeVAG StmkVAG KtnVAG TirVAG VbgVAG SbgVAG NOeHHG WrTHG TNRSG VOG LFG ZLPV GelverkG KflG GuetbefG SeilbG SchFG StVG BewHG EisbG WLSG StLSG OoePolStG Landespolizeistrafrecht OoeHHG BgldLSG KtnLSiG SbgLSG TirLPG VbgLSG "
       "FSGGV LandesProstitution OoeProstG KtnProstG NOeProstG StmkProstG WrProstG WrWettG StEG",
    7: "BVG EMRK StGG DSG DSGVO NRWO GemeindeWahl SbgGWO BgldGWO StmkGWO KtnLWO LTWO SbgLTWO TirLTWO WEviG BPraesWG EuWO PartG VAbstG VBefrG VoBG MeldeG StbG PassG AsylG IntG NAG FPG BFAVG IFG UIG ORFBeitrG ZDG WG HGG "
       "AHG PolBEG JN ZPO UrhG MedienG VersG RAO NO WTBG NISG EGovG KDDG Landesverfassung GOGNR PersFrBVG GRBG StVStGermain StVWien VoGrG KtnVbegG SbgVAVbG WrVbegG "
       "GebAG VolksAG RATG GemeindeOrdnung BgldGO KtnAGO NOeGO OoeGO SbgGO StmkGO TirGO KtnPFG SbgPFG VbgPFG KtnFwG NOeFwG OoeFwG StmkFwG VbgFwG WrFwG TirLFG SbgFwG BgldFwG",
    8: "Grundlagen Befunde Faelle Praxisfaelle Fragen Pruefungen Literatur Vermoegen Aenderungen Altersgrenzen Abgaben Aufbewahrung",
    9: "Gruppen",  # die Module der kleinen Vorschriften (AustrianLawLean/Gruppen/)
}
THEMA_DATEI = {
    "ABGB/Adoption": 1, "ABGB/AdoptionEnde": 1, "ABGB/AdoptionWirkung": 1, "ABGB/Erbantritt": 1,
    "ABGB/Erbrecht": 1, "ABGB/Erbunwuerdigkeit": 1, "ABGB/Erwachsenenschutz": 1,
    "ABGB/ErwachsenenschutzBehandlung": 1, "ABGB/Name": 1, "ABGB/Obsorge": 1, "ABGB/Schenkungsanrechnung": 1,
    "ABGB/TestamentForm": 1, "ABGB/TestamentVermaechtnis": 1, "ABGB/TestamentWiderruf": 1,
    "ABGB/Testierfaehigkeit": 1, "ABGB/Unterhalt": 1, "ABGB/Gesellschaft": 5,
    "ABGB/Dienstbarkeiten": 3, "ABGB/Miteigentum": 3, "ABGB/Nachbarrecht": 3,
    "Bauordnung": 3, "Fischerei": 4, "Jagd": 4, "Hundehaltung": 6, "Jugendschutz": 2, "Sozialhilfe": 2,
    "Rundfunkabgabe": 7,
    "FLAG/BeitragLandwirtschaft": 5, "GSpG/Gluecksspielabgabe": 5, "GSpG/Abgabenschuld": 5, "GSpG/Konzessionsabgabe": 5, "GSpG/Spielbankabgabe": 5,
    "GSpG/Landesabgaben": 5,
    "ASGG/Zustaendigkeit": 2, "Gerichte/Uebersicht": 7, "Gerichte/Diagramm": 7,
    "tools/gesetzesgruppen": 9,  # das Werkzeug der kleinen Vorschriften (`RIS_ABWEICHUNG_WERKZEUGE`)
}
# ABGB: Familien-, Erwachsenenschutz- und Erbrecht (§§ 40 bis 284, 531 bis 824, 1217 bis 1266) gehören zum Thema 1, Gemeinschaft und
# Grenzen (§§ 825 bis 858) zum Thema 3; ein neues Modul aus diesen Paragraphen gehört in eine der Listen.
THEMA_DATEI |= {f"ABGB/{name}": 1 for name in (
    "Verwandtschaft Verloebnis EheLebensgemeinschaft EhegattenVertretung EhegattenMitwirkung AbstammungAllgemein "
    "VaterschaftAnerkenntnis VaterschaftFeststellung AbstammungNichtabstammung AnerkenntnisUnwirksam ObsorgeInhalt "
    "KindVermoegen KindVertretung KindEinwilligung ObsorgePflegeeltern KontakteInformation ObsorgeAnderePerson "
    "KjhtObsorgeGesetz KjhtAufgaben ObsorgeAndere KindesvermoegenAufsicht MuendelgeldAnlage MuendelsichereLiegenschaften "
    "ObsorgeHaftung ObsorgeEntschaedigung UnterhaltVerwandte ErwachsenenvertretungGrundsaetze ErwachsenenvertreterPflichten "
    "ErwachsenenvertretungBestellung ErwachsenenvertreterEntschaedigung Kuratel KuratelBesorgung ErbrechtBegriffeTitel "
    "ErbeserbenErbfaehigkeit VerlassenschaftRechtsnachfolge LetztwilligeVerfuegungAuslegung ErbeinsetzungAnteile "
    "ErbeinsetzungAnwachsung LetzterWilleVoraussetzungen LetzterWilleIrrtum TestamentVerweisGemeinschaft "
    "SchenkungTodesfallNotariatsakt ErsatzerbschaftRegeln NacherbschaftVorerbe NacherbschaftAuslegungErloeschen "
    "VermaechtnisGattungWahl VermaechtnisFremdeSacheSchuld VermaechtnisSchuldUnterhaltAusbildung "
    "VermaechtnisMoebelBehaeltnis PflegevermaechtnisGesetzlich VermaechtnisBegriffeAuslegung VermaechtnisAnfallFaelligkeit "
    "VermaechtnisFreiwerdenKuerzung EinschraenkungBedingungArten EinschraenkungBedingungErfuellung EinschraenkungBefristung "
    "EinschraenkungAuflage EinschraenkungMehrereVerfuegungen ErbfolgeAufhebungAusfall PflichtteilEnterbungVermutung "
    "ErbfolgeVerwandtschaftVermaechtnis ErbrechtUnterhalt PflichtteilErfuellungDeckung PflichtteilFaelligkeitStundung "
    "PflichtteilBerechnungAuskunft ErbantrittBindungInventar VerlassenschaftVorkehrungenGlaeubiger "
    "TestamentsvollstreckerEinantwortung ErbenHaftungErbschaftsklage EhepakteBegriff Ausstattung Guetergemeinschaft "
    "EhegattenVermoegen Erbvertrag EhepakteEnde"
).split()}
THEMA_DATEI |= {f"ABGB/{name}": 3 for name in (
    "GemeinschaftQuellenFortsetzung GemeinschaftVerwalterNutzungen TeilungDienstbarkeitUrkunden GrenzverfahrenGrenzzeichen "
    "ScheidewandGrenzeinrichtung"
).split()}
# Prüfungen nach dem geprüften Dokument (alle liegen in Pruefungen/, das Verzeichnis sagt also nichts).
PRUEFUNG_THEMA = {"Vereinsstatuten": 5, "Mietvertrag": 3, "OnlineShopAGB": 4, "Arbeitsvertrag": 2,
                  "Wohnungskaufvertrag": 3, "Gesellschaftsvertrag": 5, "Rechnung": 5, "Umlaufbeschluss": 3,
                  "Mietzins": 3, "Mietvertragscheck": 3, "Arbeitsvertragscheck": 2, "Abgabenliste": 5}
_THEMA_NACH_GESETZ = {g: nr for nr, namen in THEMA_GESETZ.items() for g in namen.split()}


def themen() -> dict[int, str]:
    return {**FALL_GRUPPEN, **THEMEN_ZUSATZ}


def modul_thema(datei: str) -> int:
    """Hauptthema einer Datei unter AustrianLawLean/ (Pfad mit oder ohne Präfix, mit oder ohne .lean)."""
    teile = Path(datei).with_suffix("").parts
    if teile and teile[0] == "AustrianLawLean":
        teile = teile[1:]
    return THEMA_DATEI.get("/".join(teile), _THEMA_NACH_GESETZ.get(teile[0] if teile else "", 10**6))


def themen_karten_md(eintraege: list[dict], einheit: tuple[str, str]) -> str:
    """Übersicht als Markdown: je Thema eine Überschrift „## Name“, die Anzahl und Karten. `einheit` ist
    (Einzahl, Mehrzahl), etwa ("Spannung", "Spannungen"). `sort_key[0]` ist das Thema."""
    teile = []
    for nr, name in list(themen().items()) + [(10**6, "Weitere")]:
        drin = [e for e in eintraege if e["sort_key"][0] == nr]
        if drin:
            kopf = name if nr == 10**6 else f"{nr}. {name}"
            anzahl = f"{len(drin)} {einheit[0] if len(drin) == 1 else einheit[1]}"
            teile.append(f"## {kopf}\n\n{anzahl}.\n\n{uebersicht_karten(drin)}\n")
    return "\n".join(teile)


# Gesetze mit so vielen Spannungen, dass sie im Hauptthema eigene Seiten bekommen: Teile nach der Gliederung des Gesetzes, je
# (letzter Paragraph des Teils, Name); beim letzten Teil `None`, dort stehen auch Artikel (Übergangsrecht).
SPANNUNG_TEILE = {
    "EO": [(87, "Exekutionstitel, Bewilligung, Einwendungen und Verfahren"), (132, "Pfandrecht an Liegenschaften und Zwangsverwaltung"),
           (240, "Zwangsversteigerung von Liegenschaften"), (288, "Bewegliche Sachen und besondere Gegenstände"),
           (345, "Forderungen und Vermögensrechte"), (369, "Handlungen, Duldungen und Unterlassungen"),
           (377, "Exekution zur Sicherstellung"), (402, "Einstweilige Verfügungen"),
           (None, "Internationales, Anfechtung und Übergangsrecht")],
    "ABGB": [(284, "Einleitung und Personenrecht"), (446, "Sachen, Besitz und Eigentum"), (530, "Pfandrecht und Dienstbarkeiten"),
             (937, "Verträge im Allgemeinen und Gewährleistung"), (1292, "Einzelne Verträge"),
             (1341, "Schadenersatz"), (1450, "Bürgschaft, Abtretung, Erfüllung und Aufhebung"), (None, "Verjährung und Übergangsrecht")],
    "GmbHG": [(14, "Errichtung der Gesellschaft"), (48, "Geschäftsführer, Aufsichtsrat und Generalversammlung"),
              (60, "Änderung des Gesellschaftsvertrags und des Kapitals"), (83, "Stammeinlagen und Geschäftsanteile"),
              (None, "Auflösung, Schlussbestimmungen und Übergangsrecht")],
    "StPO": [(209, "Grundsätze, Ermittlungsverfahren und Diversion"), (296, "Anklage und Schöffengericht"), (351, "Geschworenengericht"),
             (None, "Wiederaufnahme, Privatbeteiligte, Kosten und Vollstreckung")],
    "ZPO": [(73, "Parteien, Vertretung, Kosten und Verfahrenshilfe"), (225, "Schriftsätze, Zustellung, Fristen und Verhandlung"),
            (430, "Klage, Beweis und Urteil"), (460, "Verfahren vor den Bezirksgerichten"), (528, "Berufung, Revision und Rekurs"),
            (576, "Wiederaufnahme und besondere Verfahren"), (None, "Schiedsverfahren und Verbandsklage")],
}


def spannung_paragraphen() -> dict[str, tuple[int, str]]:
    """Modul (`EO/Vollzugsort25b`) → erster Paragraph oder Artikel in seiner Zeile von `site/module.md`: (Zahl, Text „§ 25b“).
    Artikel ordnen sich hinter die Paragraphen; ein Modul ohne Angabe fehlt."""
    aus = {}
    for z in module_tabelle().splitlines():
        m = re.match(r"^\| \[`([^`]+)\.lean`\]\([^)]*\) \| ([^|]*)", z)
        if not m:
            continue
        p = re.search(r"§§?\s*(\d+)([a-z]*)", m.group(2))
        art = re.search(r"\bArt(?:ikel)?\.?\s*(\d+)([a-z]*)", m.group(2))
        if p and not (art and art.start() < p.start()):
            aus[m.group(1)] = (int(p.group(1)), f"§ {p.group(1)}{p.group(2)}")
        elif art:
            aus[m.group(1)] = (10**5 + int(art.group(1)), f"Art. {art.group(1)}{art.group(2)}")
    return aus


def spannung_liste_seite(e: dict) -> dict:
    """Wo eine Spannung aufgelistet ist: Seite des Themas, bei Gesetzen aus `SPANNUNG_TEILE` die Seite des Teils."""
    thema = themen().get(e["thema"], "Weitere")
    ziel = {"thema_url": f"spannungen/{slugify(thema)}.html", "thema_name": thema, "teil": None}
    teile = SPANNUNG_TEILE.get(e["gesetz"])
    if teile and e["thema"] == _THEMA_NACH_GESETZ[e["gesetz"]]:
        i = next(i for i, (bis, _) in enumerate(teile) if bis is None or e["paragraph"][0] <= bis)
        ziel |= {"teil": i, "name": f"{e['gesetz']}: {teile[i][1]}", "url": f"spannungen/{slugify(e['gesetz'] + ' ' + teile[i][1])}.html"}
    else:
        ziel |= {"name": thema, "url": ziel["thema_url"]}
    return ziel


def spannung_seiten() -> list[dict]:
    """Eine Unterseite je Spannung (`spannungen/<slug>.html`), Einträge wie bei `sammlung_eintraege`."""
    eintraege, vergeben, paragraphen = [], set(), spannung_paragraphen()
    for e in spannungen():
        art_text = SPANNUNG_ARTEN.get(e["art"], e["art"] or "Weitere")
        modul = Path(e["datei"]).with_suffix("").as_posix().removeprefix("AustrianLawLean/")
        slug = slugify(f"{modul}-{e['titel']}")[:80].rstrip("-")
        while slug in vergeben:
            slug += "-2"
        vergeben.add(slug)
        text = re.sub(r"^\*\*Art:\*\*[^\n]*\n?", "", e["text"], flags=re.M).strip()
        gruppe = modul_thema(e["datei"])
        ort = {"thema": gruppe, "gesetz": modul.split("/")[0], "paragraph": paragraphen.get(modul, (10**6, ""))}
        liste = spannung_liste_seite(ort)
        zurueck = (f'<p class="quelle"><a href="../{liste["url"]}">← {html.escape(liste["name"])}</a> · '
                   '<a href="../spannungen.html">Alle Spannungen</a></p>\n\n')
        md = (zurueck + f"# {e['titel']}\n\n*Thema: {themen().get(gruppe, 'Weitere')}*\n\n"
              f"**Art:** {art_text}\n\n{text}\n\n"
              f"[Lean-Code dazu]({e['datei']})\n\n" + zurueck)
        kurz = " · ".join(x for x in (ort["paragraph"][1], modul, art_text) if x)
        eintraege.append({"sort_key": (gruppe, ort["gesetz"], ort["paragraph"][0], modul, e["titel"]), "titel": e["titel"],
                          "kurz": kurz, "rel_url": f"spannungen/{slug}.html", "md": md,
                          "quelle_datei": e["datei"], "liste": liste, **ort})
    return sorted(eintraege, key=lambda x: x["sort_key"])


def spannung_listen(seiten: list[dict]) -> list[dict]:
    """Die Listen der Spannungen: je Hauptthema eine Seite (Überschrift je Gesetz) und je Teil eines Gesetzes aus
    `SPANNUNG_TEILE` eine eigene. Jede Spannung steht auf genau einer Liste."""
    def anzahl(n: int) -> str:
        return f"{n} Spannung" if n == 1 else f"{n} Spannungen"

    def karten(eintraege: list[dict]) -> dict:
        return {"karten": {"eintraege": [{"href": f"../{e['rel_url']}", "titel": e["titel"], "kurz": e["kurz"]} for e in eintraege]}}

    alle = '<p class="quelle"><a href="../spannungen.html">← Alle Spannungen</a></p>\n\n'
    marke = '<div data-einschub="{}"></div>\n\n'
    aus = []
    for nr, name in list(themen().items()) + [(10**6, "Weitere")]:
        drin = [e for e in seiten if e["thema"] == nr]
        if not drin:
            continue
        gesetze: dict[str, list[dict]] = {}
        for e in drin:
            gesetze.setdefault(e["gesetz"], []).append(e)
        md, einschuebe, unterseiten = alle + f"# Spannungen: {name}\n\n{anzahl(len(drin))}, geordnet nach Gesetz.\n\n", [], []
        for gesetz, eintraege in sorted(gesetze.items(), key=lambda x: x[0].lower()):
            md += f"## {gesetz}\n\n{anzahl(len(eintraege))}.\n\n" + marke.format(len(einschuebe))
            if eintraege[0]["liste"]["teil"] is None:
                einschuebe.append(karten(eintraege))
                continue
            teile: dict[int, list[dict]] = {}
            for e in eintraege:
                teile.setdefault(e["liste"]["teil"], []).append(e)
            neu = []
            for _, gruppe in sorted(teile.items()):
                liste, von, bis = gruppe[0]["liste"], gruppe[0]["paragraph"][1], gruppe[-1]["paragraph"][1]
                spanne = von if von == bis else f"{von} bis {bis}"
                zurueck = (f'<p class="quelle"><a href="../{liste["thema_url"]}">← {html.escape(name)}</a> · '
                           '<a href="../spannungen.html">Alle Spannungen</a></p>\n\n')
                neu.append({"titel": liste["name"], "kurz": f"{spanne} · {anzahl(len(gruppe))}", "rel_url": liste["url"],
                            "md": zurueck + f"# Spannungen: {liste['name']}\n\n{anzahl(len(gruppe))}, geordnet nach Paragraphen "
                                  f"({spanne}).\n\n" + marke.format(0) + zurueck,
                            "einschuebe": [karten(gruppe)]})
            einschuebe.append(karten(neu))
            unterseiten += neu
        namen = sorted(gesetze, key=lambda g: -len(gesetze[g]))
        kurz = f"{anzahl(len(drin))}: {', '.join(namen[:6])}{' …' if len(namen) > 6 else ''}"
        aus += [{"titel": f"Spannungen: {name}", "karte_titel": name if nr == 10**6 else f"{nr}. {name}", "kurz": kurz, "thema": nr,
                 "rel_url": drin[0]["liste"]["thema_url"], "md": md + alle, "einschuebe": einschuebe}] + unterseiten
    doppelt = {e["rel_url"] for e in seiten} & {e["rel_url"] for e in aus}
    if doppelt or len({e["rel_url"] for e in aus}) != len(aus):
        raise SystemExit(f"FEHLER: Spannungen: Listen und Einzelseiten mit demselben Pfad: {', '.join(sorted(doppelt)) or 'Listen doppelt'}")
    return aus


def spannungen_md(seiten: list[dict], listen: list[dict]) -> str:
    """Übersicht für `<!-- SPANNUNGEN -->`: je Hauptthema eine Karte zu seiner Liste."""
    if not seiten:
        return "*Noch keine Einträge.*"
    return f"{len(seiten)} Spannungen, geordnet nach Thema.\n\n" + uebersicht_karten([e for e in listen if "thema" in e])


# --- Fehler im geltenden Gesetz: eine Datei je Fund unter site/fehler/ -------------------------------------

FEHLER_ORDNER = ROOT / "site" / "fehler"
FEHLER_FELDER = ("titel", "bestimmung", "art", "issue", "modul", "kurz")


def fehler_laden() -> list[dict]:
    """Liest `site/fehler/*.md`. Eine Datei beginnt mit einem Kopf zwischen zwei Zeilen `---` mit den Feldern
    `titel`, `bestimmung`, `art`, `issue` (Nummern mit Komma, oder `keines`), `modul` (Pfad der Lean-Datei, die den Fund
    als Spannung oder Befund trägt) und `kurz` (ein Satz für die Karte); danach folgt der Text der Seite."""
    funde = []
    for datei in sorted(FEHLER_ORDNER.glob("*.md")):
        text = datei.read_text(encoding="utf-8")
        m = re.match(r"---\n(.*?)\n---\n(.*)\Z", text, re.S)
        if not m:
            raise SystemExit(f"{datei.relative_to(ROOT)}: Kopf zwischen --- fehlt")
        kopf = {}
        for zeile in m.group(1).splitlines():
            if zeile.strip():
                schluessel, _, wert = zeile.partition(":")
                kopf[schluessel.strip()] = wert.strip()
        fehlt = [f for f in FEHLER_FELDER if not kopf.get(f)]
        if fehlt or not (ROOT / kopf["modul"]).is_file():
            raise SystemExit(f"{datei.relative_to(ROOT)}: Kopf unvollständig oder Modul nicht gefunden "
                             f"(fehlt: {', '.join(fehlt) or kopf['modul']})")
        funde.append({**kopf, "name": datei.stem, "text": m.group(2).strip()})
    return funde


def fehler_issue_md(issue: str) -> str:
    """Die Issue-Nummern eines Fundes als Links; `keines`, wenn es noch kein Issue gibt."""
    nummern = [n.strip().lstrip("#") for n in issue.split(",") if n.strip().lstrip("#").isdigit()]
    if not nummern:
        return "noch keines"
    return ", ".join(f"[#{n}]({REPO}/issues/{n})" for n in nummern)


# Abschnitte, die auf der Seite eingeklappt unter „Für Fachleute“ stehen; alle übrigen stehen offen.
FACH_ABSCHNITTE = ("Fassungsgeschichte", "Aussage der Materialien", "Was das Modell tut")


def fund_text(text: str, angaben: str, zuerst: str = "") -> str:
    """Der Text eines Fundes, für Leser geordnet: der Abschnitt `zuerst` (falls vorhanden) vorn, dann die übrigen; die
    `FACH_ABSCHNITTE` und die `angaben` (Liste mit Modul und Issue) eingeklappt am Ende. Es fällt nichts weg."""
    teile = [t.strip() for t in re.split(r"^(?=## )", text, flags=re.M) if t.strip()]
    def name(t: str) -> str:
        return t.partition("\n")[0].removeprefix("## ").strip()
    offen = sorted((t for t in teile if name(t) not in FACH_ABSCHNITTE), key=lambda t: name(t) != zuerst)
    fach = [t for t in teile if name(t) in FACH_ABSCHNITTE]
    return ("\n\n".join(offen) + '\n\n<details class="fachlich" markdown="1"><summary>Für Fachleute: Herkunft und Umsetzung in Lean</summary>\n\n'
            + "\n\n".join(fach + [angaben]) + "\n\n</details>")


def fehler_seiten() -> list[dict]:
    """Eine Unterseite je Fund (`fehler/<name>.html`), Einträge wie bei `spannung_seiten`."""
    eintraege = []
    for f in fehler_laden():
        modul = Path(f["modul"]).with_suffix("").as_posix().removeprefix("AustrianLawLean/")
        thema = modul_thema(f["modul"])
        zurueck = '<p class="quelle"><a href="../fehler.html">← Alle Funde</a></p>\n\n'
        md = (zurueck + f"# {f['titel']}\n\n*Thema: {themen().get(thema, 'Weitere')}*\n\n"
              f"**In Kürze:** {f['kurz']}\n\n"
              "*Mutmaßlicher Fehler. Wie Gerichte und Behörden damit umgehen, sagt diese Seite nicht. Keine Rechtsauskunft.*\n\n"
              f"* **Bestimmung:** {f['bestimmung']}\n* **Art des Fehlers:** {f['art']}\n\n"
              + fund_text(f["text"], f"* **Issue:** {fehler_issue_md(f['issue'])}\n* **Lean-Code:** [{f['modul']}]({f['modul']})",
                          "Was ungereimt ist")
              + "\n\n" + zurueck)
        eintraege.append({"sort_key": (thema, 0, modul, f["bestimmung"]), "titel": f["titel"],
                          "kurz": f["kurz"], "rel_url": f"fehler/{f['name']}.html", "md": md,
                          "quelle_datei": f["modul"]})
    return sorted(eintraege, key=lambda x: x["sort_key"])


RIS_ABWEICHUNG_ORDNER = ROOT / "site" / "ris-abweichungen"
RIS_ABWEICHUNG_FELDER = ("titel", "fundstelle", "art", "ris", "modul", "kurz")
# Werkzeuge, auf die `modul` statt einer Lean-Datei zeigen darf: Gruppen ohne Lean-Modul (etwa der Straßenverlauf) liest dieses Werkzeug.
RIS_ABWEICHUNG_WERKZEUGE = ("tools/gesetzesgruppen.py",)


def ris_abweichung_modul_gueltig(modul: str) -> bool:
    """`modul` ist eine vorhandene Lean-Datei unter `AustrianLawLean/` oder eines der Werkzeuge aus `RIS_ABWEICHUNG_WERKZEUGE`."""
    if modul in RIS_ABWEICHUNG_WERKZEUGE:
        return (ROOT / modul).is_file()
    return modul.startswith("AustrianLawLean/") and modul.endswith(".lean") and (ROOT / modul).is_file()


def ris_abweichungen_laden() -> list[dict]:
    """Liest `site/ris-abweichungen/*.md`: Kopf zwischen zwei Zeilen `---` mit `titel`, `fundstelle` (BGBl-Fundstelle der
    authentischen Kundmachung), `art`, `ris` (Dokumentnummer oder Gesetzesnummer im RIS), `modul` (Lean-Datei, die den Fund
    trägt, oder bei Gruppen ohne Lean-Modul das Werkzeug, das sie liest: `RIS_ABWEICHUNG_WERKZEUGE`) und `kurz`; danach der Text
    der Seite. Anders als `site/fehler/` ist hier der authentische Text richtig, nur der
    RIS-Text weicht ab."""
    funde = []
    for datei in sorted(RIS_ABWEICHUNG_ORDNER.glob("*.md")):
        text = datei.read_text(encoding="utf-8")
        m = re.match(r"---\n(.*?)\n---\n(.*)\Z", text, re.S)
        if not m:
            raise SystemExit(f"{datei.relative_to(ROOT)}: Kopf zwischen --- fehlt")
        kopf = {}
        for zeile in m.group(1).splitlines():
            if zeile.strip():
                schluessel, _, wert = zeile.partition(":")
                kopf[schluessel.strip()] = wert.strip()
        fehlt = [f for f in RIS_ABWEICHUNG_FELDER if not kopf.get(f)]
        if fehlt or not ris_abweichung_modul_gueltig(kopf["modul"]):
            raise SystemExit(f"{datei.relative_to(ROOT)}: Kopf unvollständig oder Modul nicht gefunden "
                             f"(fehlt: {', '.join(fehlt) or kopf['modul']}; erlaubt sind Lean-Dateien unter AustrianLawLean/ "
                             f"und {', '.join(RIS_ABWEICHUNG_WERKZEUGE)})")
        funde.append({**kopf, "name": datei.stem, "text": m.group(2).strip()})
    return funde


def ris_abweichung_seiten() -> list[dict]:
    """Eine Unterseite je Fund (`ris-abweichungen/<name>.html`), Einträge wie bei `fehler_seiten`."""
    eintraege = []
    for f in ris_abweichungen_laden():
        zurueck = '<p class="quelle"><a href="../ris-abweichungen.html">← Alle Abweichungen</a></p>\n\n'
        md = (zurueck + f"# {f['titel']}\n\n"
              f"**In Kürze:** {f['kurz']}\n\n"
              "*Es gilt der Text im Gesetzblatt, nicht der im RIS. Keine Rechtsauskunft.*\n\n"
              f"* **Kundmachung:** {f['fundstelle']}\n* **Art der Abweichung:** {f['art']}\n"
              f"* **Im RIS:** {f['ris']}\n\n"
              + fund_text(f["text"], f"* **{'Lean-Code' if f['modul'].endswith('.lean') else 'Werkzeug'}:** [{f['modul']}]({f['modul']})")
              + "\n\n" + zurueck)
        eintraege.append({"sort_key": (modul_thema(f["modul"]), 0, f["fundstelle"]), "titel": f["titel"],
                          "kurz": f["kurz"], "rel_url": f"ris-abweichungen/{f['name']}.html", "md": md,
                          "quelle_datei": f["modul"]})
    return sorted(eintraege, key=lambda x: x["sort_key"])


def fehler_md(seiten: list[dict]) -> str:
    """Übersicht für `<!-- FEHLER -->`: je Hauptthema eine Überschrift und Karten zu den Unterseiten."""
    return themen_karten_md(seiten, ("Fund", "Funde")) if seiten else "*Noch keine Einträge.*"


# --- Inhalt: die Tabelle der Module, je Gesetz und Thema eine Unterseite -----------------------------


def inhalt_seiten() -> tuple[str, list[dict]]:
    """Zerlegt die Tabelle der Module (`site/module.md`): Die Zeilen der Modultabelle werden nach Gesetz
    (Verzeichnis) und Thema gruppiert, je Gruppe eine Unterseite `inhalt/<slug>.html` mit den Zeilen. Die
    Übersicht zeigt Karten je Thema. Der Fließtext (`site/module-text.md`) steht nur im Repository: Was er nennt, zeigen
    die Fragen, Befunde und Module."""
    text = module_tabelle()
    zeilen = text.splitlines()
    kopf = [z for z in zeilen[:3] if z.startswith("|")][:2]
    gruppen: dict[tuple[int, str], list[str]] = {}
    for z in zeilen:
        m = re.match(r"^\| \[`([^`]+)`\]", z)
        if not m:
            continue
        datei = m.group(1)
        gesetz = datei.split("/")[0] if "/" in datei else "Allgemein"
        gruppen.setdefault((modul_thema(datei), gesetz), []).append(z)
    seiten = []
    # Modultabellen werden nicht nach Länge zerlegt (Haralds Entscheidung 15. 12. 2026, AGENTS.md 3b): eine lange Liste auf
    # einer Seite ist besser auffindbar als Teile; zerlegt wird nur nach Gesetz und Thema.
    teile = [(thema, gesetz, alle, 1, 1) for (thema, gesetz), alle in sorted(gruppen.items())]
    for thema, gesetz, reihen, teil, von in teile:
        mehrere = sum(1 for (_, g) in gruppen if g == gesetz) > 1
        titel = f"{gesetz} ({themen().get(thema, 'Weitere')})" if mehrere else gesetz
        slug = slugify(f"{gesetz}-{thema}" if mehrere else gesetz)
        if von > 1:
            titel += f", Teil {teil}"
            slug += f"-teil-{teil}"
        namen = [Path(re.match(r"^\| \[`([^`]+)`", r).group(1)).stem for r in reihen]
        kurz = (f"{len(reihen)} Dateien: " if len(reihen) != 1 else "1 Datei: ") + ", ".join(namen)
        if len(kurz) > 140:
            kurz = kurz[:140].rsplit(" ", 1)[0].rstrip(",") + " …"
        zurueck = '<p class="quelle"><a href="../inhalt.html">← Alles, was erfasst ist</a></p>\n\n'
        kopf_md = zurueck + f"# {titel}\n\n*Thema: {themen().get(thema, 'Weitere')}*\n\n"
        # Die Seite mit einer Marke statt der Tabelle, die Tabelle als Daten (`einschub_teile`)
        md = kopf_md + '<div data-einschub="0"></div>\n\n' + zurueck
        seiten.append({"sort_key": (thema, teil - 1, gesetz), "titel": titel, "kurz": kurz,
                       "rel_url": f"inhalt/{slug}.html", "md": md,
                       "einschuebe": [md_tabelle_daten("\n".join(kopf + reihen), "")],
                       "dateien": [re.match(r"^\| \[`([^`]+)`", r).group(1) for r in reihen]})
    uebersicht = themen_karten_md(seiten, ("Gesetz", "Gesetze"))
    return uebersicht, seiten


# --- Befunde: Quelle site/befunde.md, je Befund eine Unterseite ------------------------------------
#
# Eine Unterseite zeigt den Text des Befunds und dazu, was sich aus dem Repository ergibt: die Deklarationen, die der Text in
# Code-Schrift nennt (über den API-Index aufgelöst), ihren Lean-Code mit Link auf Doku und Quelltext, die Module dieser
# Deklarationen, die betroffenen Normen (aus `stand.json`: die Normen des Moduls, die der Text nennt), den Wortlaut aus dem Kopf
# des Moduls, den Eintrag im Register der Befunde (`Befunde/Register.lean`) und die Meldung bei Offenes Recht. Erfunden wird
# nichts: Was sich nicht zuordnen lässt, fehlt auf der Seite.

BEFUND_WAS = ("Ein **Befund** hält fest, was man beim bloßen Lesen eines Gesetzes leicht übersieht, etwa einen Stichtag, eine "
              "Rundung oder eine Lücke. [Alle Befunde](befunde.html)")
BEFUND_DEKL = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable)\s+)*"
                         r"(theorem|lemma|def|abbrev|structure|inductive|instance|class)\s+([^\s:({\[]+)")
BEFUND_ART = {"theorem": "Satz", "lemma": "Satz", "def": "Definition", "abbrev": "Definition", "structure": "Struktur",
              "inductive": "Typ", "instance": "Instanz", "class": "Klasse"}
BEFUND_MAX_ZEILEN = 30   # längere Definitionen zeigt die Seite nur mit ihrer Signatur


@functools.cache
def lean_zeilen(datei: str) -> list[str]:
    pfad = ROOT / datei
    return pfad.read_text(encoding="utf-8").splitlines() if pfad.is_file() else []


def modul_datei(modul: str) -> str:
    """`AustrianLawLean.GebG.Mietvertrag` → `AustrianLawLean/GebG/Mietvertrag.lean`."""
    return modul.replace(".", "/") + ".lean"


@functools.cache
def modul_kopf(datei: str) -> str:
    """Der Dateikopf (`/-! … -/` am Anfang) einer Lean-Datei als Text."""
    m = re.search(r"/-!(.*?)-/", "\n".join(lean_zeilen(datei)), re.S)
    return m.group(1) if m else ""


def modul_titel(datei: str) -> str:
    m = re.search(r"^#\s+(.+)$", modul_kopf(datei), re.M)
    return m.group(1).strip() if m else ""


def bis_zuweisung(code: str) -> str:
    """Die Aussage eines Satzes ohne Beweis: alles vor dem ersten `:=` außerhalb von Klammern, das nicht zu einem `let` gehört."""
    tiefe, offene_let, i = 0, 0, 0
    while i < len(code):
        c = code[i]
        if c in "([{⟨":
            tiefe += 1
        elif c in ")]}⟩":
            tiefe -= 1
        elif tiefe == 0 and re.match(r"\blet\b", code[i:]) and (i == 0 or not (code[i - 1].isalnum() or code[i - 1] == "_")):
            offene_let += 1
        elif tiefe == 0 and code.startswith(":=", i):
            if offene_let:
                offene_let -= 1
            else:
                return code[:i].rstrip() + " := …"
        i += 1
    return code


def deklaration_finden(voll: str, modul: str) -> dict | None:
    """Sucht die Deklaration `voll` (voller Name) in der Datei ihres Moduls: Zeilen (ab 1), Art, Code mit Docstring. Satz: nur
    die Aussage; Definition, Struktur, Typ: ganz, wenn kurz, sonst nur die Signatur. `None`, wenn sie nicht in einer eigenen
    Zeile steht (Konstruktor, Feld, erzeugte Deklaration)."""
    datei = modul_datei(modul)
    zeilen = lean_zeilen(datei)
    teile = voll.split(".")
    for k in range(len(teile) - 1, 0, -1):
        kurz = ".".join(teile[-k:])
        start = next((i for i, z in enumerate(zeilen) if (m := BEFUND_DEKL.match(z)) and m.group(2) == kurz), None)
        if start is not None:
            break
    else:
        return None
    art = BEFUND_DEKL.match(zeilen[start]).group(1)
    ende = start + 1
    while ende < len(zeilen) and zeilen[ende].strip():
        ende += 1
    anfang = start
    if start > 0 and zeilen[start - 1].rstrip().endswith("-/"):
        j = start - 1
        while j > 0 and not zeilen[j].lstrip().startswith("/--"):
            j -= 1
        if zeilen[j].lstrip().startswith("/--"):
            anfang = j
    doc, code = "\n".join(zeilen[anfang:start]), "\n".join(zeilen[start:ende])
    if art in ("theorem", "lemma", "instance"):
        code = bis_zuweisung(code)
    elif ende - start > BEFUND_MAX_ZEILEN:
        kopf = bis_zuweisung(code) if art in ("def", "abbrev") else "\n".join(zeilen[start:start + 1])
        code = kopf if kopf.endswith("…") else kopf + "\n  -- … (gekürzt, ganzer Text im Quelltext)"
    return {"voll": voll, "modul": modul, "datei": datei, "art": art, "von": anfang + 1, "bis": ende,
            "code": (doc + "\n" if doc else "") + code}


def lesart_typen(datei: str, code: str) -> list[str]:
    """Typen im Modul, deren Name „Lesart“ enthält und die der Code verwendet (die Lesarten eines Befunds)."""
    namen = []
    for z in lean_zeilen(datei):
        m = re.match(r"inductive\s+([A-Za-z0-9_]*Lesart[A-Za-z0-9_]*)", z)
        if m and re.search(rf"\b{re.escape(m.group(1))}\b", code):
            namen.append(m.group(1))
    return namen


def stand_gesamt() -> dict:
    """Der Rechtsstand als ein Objekt (`stand/`, `tools/stand_daten.py`); jedes Mal frisch geladen."""
    sys.path.insert(0, str(ROOT / "tools"))
    import stand_daten
    return stand_daten.laden(ROOT)


@functools.cache
def stand_normen() -> list[dict]:
    return stand_gesamt()["normen"]


ZITAT_NR = re.compile(r"(§§?|Art\.?)\s*(\d+[a-z]?)((?:\s*(?:,|und|bis|–|-)\s*\d+[a-z]?\b)*)"
                      r"(?:\s+(?:Tarifpost|TP)\s+\d+)?(?:\s+Abs\.?\s*(\d+[a-z]?))?")


def zitierte_stellen(text: str) -> dict[tuple[str, str], set[str]]:
    """Die im Text genannten Stellen: (Art, Nummer) → genannte Absätze (`§ 33 Tarifpost 5 Abs 4` → {("§", "33"): {"4"}})."""
    stellen: dict[tuple[str, str], set[str]] = {}
    for m in ZITAT_NR.finditer(text):
        art = "Art" if m.group(1).startswith("Art") else "§"
        nummern = [m.group(2)] + re.findall(r"\d+[a-z]?", m.group(3) or "")
        for i, nr in enumerate(nummern):
            absaetze = stellen.setdefault((art, nr), set())
            if i == 0 and m.group(4):
                absaetze.add(m.group(4))
    return stellen


def norm_name(n: dict) -> str:
    if n.get("anzeige"):
        return n["anzeige"]
    art = "Art." if n.get("art", "§").startswith("Art") else "§"
    return f"{n['kurz']} {art} {n['nummer']}"


@functools.cache
def _normen_je_datei() -> dict[str, list[int]]:
    """Datei → Stellen der Normen in `stand_normen()`, die sie zitieren (aufsteigend; `befund_normen` wird je Befund gerufen)."""
    je_datei: dict[str, list[int]] = {}
    for i, n in enumerate(stand_normen()):
        for d in set(n.get("dateien", [])):
            je_datei.setdefault(d, []).append(i)
    return je_datei


def befund_normen(dateien: list[str], text: str) -> tuple[list[dict], bool]:
    """Die Normen aus `stand.json`, die eine der Dateien zitiert und die der Text nennt (Paragraph oder Artikel; nennt der Text
    ein Gesetzeskürzel, nur die Normen dieses Gesetzes). Nennt der Text keine davon, alle Normen der Dateien; der zweite Wert
    sagt, ob die Auswahl aus dem Text stammt."""
    stellen = zitierte_stellen(text)
    je_datei = _normen_je_datei()
    stellen_der_normen = sorted({i for d in dateien for i in je_datei.get(d, [])})   # Reihenfolge wie in stand_normen()
    alle = [n for n in (stand_normen()[i] for i in stellen_der_normen) if n.get("dokumentnummer")]
    genannt = [n for n in alle if ("Art" if n.get("art", "§").startswith("Art") else "§", n["nummer"]) in stellen]
    mit_kuerzel = [n for n in genannt if re.search(rf"(?<![\w-]){re.escape(n['kurz'].split()[0])}(?![\w-])", text)]
    if mit_kuerzel:
        genannt = mit_kuerzel
    gesehen, aus = set(), []
    for n in genannt or alle:
        if n["dokumentnummer"] not in gesehen:
            gesehen.add(n["dokumentnummer"])
            aus.append(n)
    return aus, bool(genannt)


def kopf_zitate(datei: str) -> list[dict]:
    """Die Wortlaut-Zitate im Kopf eines Moduls: Listenpunkte und Absätze mit „…“, deren Anfang eine Stelle nennt
    (`**§ 27g Abs 1 KSchG:** „…“`, `**Abs 4:** „…“`, `§ 33 Abs 1: „…“`). Nennt der Anfang keinen Paragraphen, gilt der des
    vorigen Zitats oder, wenn der Titel des Moduls genau einen nennt, dieser."""
    kopf = modul_kopf(datei)
    vor_abschnitten = re.split(r"^## ", kopf, maxsplit=1, flags=re.M)[0]
    bloecke = re.split(r"\n\s*\n|\n(?=\* )", vor_abschnitten)
    titel_stellen = zitierte_stellen(modul_titel(datei))
    vorig = set(titel_stellen) if len(titel_stellen) == 1 else set()
    aus = []
    for b in bloecke:
        b = re.sub(r"\s*\n\s*", " ", b.strip()).removeprefix("* ").strip()
        if "„" not in b:
            continue
        m = re.match(r"(\*\*[^*]+\*\*|(?:§|Art\.?|Abs\.?)[^„:]{0,80}:)", b)
        if not m:
            continue
        marke = m.group(1)
        if not re.search(r"§|\bArt\b|\bAbs\b", marke) or re.search(r"\bRz\b", marke):
            continue  # nur Gesetzesstellen; Richtlinien (`GebR 2025 Rz 1346`) und Rechtsprechung sind kein Wortlaut des Gesetzes
        stellen = zitierte_stellen(marke)
        if stellen:
            vorig = set(stellen)
        absaetze = set(re.findall(r"Abs\.?\s*(\d+[a-z]?)", marke))
        aus.append({"text": b, "stellen": set(stellen) or set(vorig), "absaetze": absaetze})
    return aus


def befund_wortlaut(dateien: list[str], normen: list[dict], text: str) -> list[tuple[str, str]]:
    """Die Zitate aus den Köpfen der Module zu den Normen, die der Text nennt; nennt der Text einen Absatz, nur Zitate dieses
    Absatzes (und solche ohne Absatz). Ergebnis: (Datei, Zitat als Markdown)."""
    stellen = zitierte_stellen(text)
    gesucht = {("Art" if n.get("art", "§").startswith("Art") else "§", n["nummer"]) for n in normen} & set(stellen)
    aus = []
    for d in dateien:
        for z in kopf_zitate(d):
            treffer = z["stellen"] & gesucht
            if not treffer:
                continue
            absaetze = set().union(*(stellen[s] for s in treffer))
            if absaetze and z["absaetze"] and not (absaetze & z["absaetze"]):
                continue
            aus.append((d, z["text"]))
    return aus


@functools.cache
def register_eintraege() -> list[dict]:
    """Das Register der Befunde aus `AustrianLawLean/Befunde/Register.lean`: die Einträge der Liste `belegte` (Art, Titel, Normen,
    Modul, Satz, Offenes Recht) und aus der Tabelle im Kopf der Satz des Moduls, auf den sich der Registersatz stützt."""
    quelle = "\n".join(lean_zeilen("AustrianLawLean/Befunde/Register.lean"))
    stuetze, arten = {}, {}
    for m in re.finditer(r"^\| ([^|]+?) \|[^|]*\| `(befund_\w+)` \| `([^`]+)` \|", quelle, re.M):
        arten[m.group(2)] = m.group(1).strip()
        stuetze[m.group(2)] = "AustrianLawLean." + m.group(3)
    eintraege = []
    for m in re.finditer(r'\{ art := \.(\w+), titel := "([^"]*)",\s*normen := \[([^\]]*)\], modul := "([^"]*)",\s*'
                         r'satz := "([^"]*)", offenesRecht := (none|some "([^"]*)") \}', quelle):
        satz = m.group(5)
        kurz = satz.rsplit(".", 1)[-1]
        eintraege.append({"art": arten.get(kurz, m.group(1)), "titel": m.group(2),
                          "normen": re.findall(r'"([^"]*)"', m.group(3)), "modul": m.group(4), "satz": satz,
                          "stuetze": stuetze.get(kurz), "offenes_recht": m.group(7)})
    return eintraege


def inhalt_seite(datei: str, modul_seiten: dict[str, str]) -> str | None:
    """Die Seite unter „Inhalt“ mit der Tabelle der Module zum Gesetz einer Lean-Datei (`site/module.md`)."""
    return modul_seiten.get(datei.removeprefix("AustrianLawLean/"))


def api_link_html(voll: str, text: str) -> str:
    """Link auf die Doku einer Deklaration (Pfad ab der Wurzel der Webseite; `link` setzt die Basis davor)."""
    modul = API.modul[voll] if API is not None and voll in API.modul else voll.rsplit(".", 1)[0]
    return (f'<a class="apiref" href="docs/{modul.replace(".", "/")}.html#{html.escape(voll, quote=True)}">'
            f"<code>{html.escape(text)}</code></a>")


def quelltext_url(datei: str, von: int | None = None, bis: int | None = None) -> str:
    zeilen = f"#L{von}-L{bis}" if von else ""
    return f"{REPO}/blob/main/{datei}{zeilen}"


def befund_bausteine(titel: str, koerper: str, rel_url: str, modul_seiten: dict[str, str],
                     nor_seiten: dict[str, str]) -> dict:
    """Die Abschnitte einer Befund-Unterseite unter dem Text (Markdown mit HTML) und die Normen für die Karte. Ohne API-Index
    (`--api-index`) bleiben nur die Abschnitte, die ohne Auflösung der Namen auskommen."""
    _, body = md_zu_html(f"**{titel}.** {koerper}", basis="../", seite=rel_url)
    dekl: list[str] = []
    module: list[str] = []
    for m in re.finditer(r'href="\.\./docs/(AustrianLawLean/[A-Za-z0-9_/]+)\.html(?:#([^"]+))?"', body):
        modul = m.group(1).replace("/", ".")
        voll = html.unescape(m.group(2) or "")
        if voll.startswith("AustrianLawLean.") and voll not in dekl:
            dekl.append(voll)
        if modul not in module:
            module.append(modul)
    offenes_recht = list(dict.fromkeys(re.findall(r"https://offenesrecht\.at/#/code/befund/\d+", koerper)))
    register = [r for r in register_eintraege()
                if r["satz"] in dekl or (r["stuetze"] and r["stuetze"] in dekl) or r["offenes_recht"] in offenes_recht]
    if 0 < len(register) <= 3:  # Registersatz (Form der Befundart, Lesarten) und Modulsatz, auf den er sich stützt
        for r in register:
            for n in (r["satz"], r["stuetze"]):
                if n and n not in dekl and API is not None and n in API.modul:
                    dekl.append(n)
                    if API.modul[n] not in module:
                        module.append(API.modul[n])
    for r in register:
        modul = "AustrianLawLean." + r["modul"]
        if (ROOT / modul_datei(modul)).is_file() and modul not in module:
            module.append(modul)
        if r["offenes_recht"] and r["offenes_recht"] not in offenes_recht:
            offenes_recht.append(r["offenes_recht"])
    dateien = [modul_datei(m) for m in module if (ROOT / modul_datei(m)).is_file()]
    norm_dateien = [d for d in dateien if not d.startswith(("AustrianLawLean/Befunde/", "AustrianLawLean/Grundlagen/"))]
    teile: list[str] = []

    # Normen und Wortlaut
    normen, aus_text = befund_normen(norm_dateien, koerper)
    if register:  # die Normen der Registereinträge (mit Dokumentnummer) gehören dazu, auch wenn der Text sie nicht nennt
        nach_nr = {n["dokumentnummer"]: n for n in stand_normen() if n.get("dokumentnummer")}
        if not aus_text:
            normen, aus_text = [], True
        for r in register:
            for s in r["normen"]:
                m = re.search(r"\((NOR\d{8})\)", s)
                if m and m.group(1) not in {n["dokumentnummer"] for n in normen}:
                    normen.append(nach_nr.get(m.group(1))
                                  or {"dokumentnummer": m.group(1), "dateien": [], "anzeige": s[:m.start()].strip()})
    if normen and (aus_text or len(normen) <= 10):
        zeilen = []
        for n in normen:
            nr = n["dokumentnummer"]
            ziele = [f"Wortlaut im RIS: `{nr}`"]
            if nr in nor_seiten:
                ziele.append(f"[Gesetz im Projekt]({nor_seiten[nr]})")
            else:
                seite_modul = next((inhalt_seite(d, modul_seiten) for d in n.get("dateien", [])
                                    if d in norm_dateien and inhalt_seite(d, modul_seiten)), None)
                if seite_modul:
                    ziele.append(f"[Lean-Code zum Gesetz]({seite_modul})")
            notiz = f" ({n['notiz']})" if n.get("notiz") and len(n["notiz"]) <= 120 else ""
            zeilen.append(f"- **{norm_name(n)}**{notiz}: " + " · ".join(ziele))
        teile.append("## Betroffene Bestimmungen\n\n" + "\n".join(zeilen))
    elif normen:
        seiten_modul = sorted({(Path(d).parts[1].removesuffix(".lean"), s) for d in norm_dateien if (s := inhalt_seite(d, modul_seiten))})
        verweis = " und ".join(f"[Lean-Code zu {g}]({s})" for g, s in seiten_modul[:2])
        teile.append(f"## Betroffene Bestimmungen\n\nDer Befund stützt sich auf {len(normen)} Bestimmungen"
                     + (f" ({verweis})." if verweis else "."))
    wortlaut = befund_wortlaut(norm_dateien, [n for n in normen if "nummer" in n] if aus_text else [], koerper)
    if wortlaut:
        bloecke = []
        for d in dict.fromkeys(d for d, _ in wortlaut):
            zitate = '<div class="befund-wortlaut" markdown="1">\n\n' + "\n\n".join("> " + z for dd, z in wortlaut if dd == d) + "\n\n</div>"
            bloecke.append(f"<!--api-modul:{d.removesuffix('.lean')}-->\n\n{zitate}\n\n"
                           f'<p class="quelle">Quelle: RIS, CC BY 4.0.</p>')
        teile.append("## Wortlaut\n\n" + "\n\n".join(bloecke))

    # Lean-Code
    funde = []
    for voll in dekl:
        if API is None or voll not in API.modul:
            continue
        f = deklaration_finden(voll, API.modul[voll])
        if f:
            funde.append(f)
    for modul in module:  # Typen der Lesarten, die der Code verwendet, vorneweg
        datei = modul_datei(modul)
        code = "\n".join(f["code"] for f in funde if f["datei"] == datei)
        for name in reversed(lesart_typen(datei, code) if code else []):
            voll = next((k for k in (API.kandidaten(name) if API else []) if API.modul[k] == modul), None)
            if voll and not any(f["voll"] == voll for f in funde) and (f := deklaration_finden(voll, modul)):
                funde.insert(0, f)
    if funde:
        bloecke = []
        for f in funde:
            kurz = f["voll"].removeprefix(f["modul"] + ".")
            titel = (f'{BEFUND_ART.get(f["art"], f["art"])} {api_link_html(f["voll"], kurz)} '
                     f'<span class="quelle">in {html.escape(f["modul"].removeprefix("AustrianLawLean."))} · '
                     f'<a href="{quelltext_url(f["datei"], f["von"], f["bis"])}">Quelltext</a></span>')
            bloecke.append(f'<div class="befund-lean"><!--api-modul:{f["datei"].removesuffix(".lean")}-->'
                           f'<p class="satz-titel">{titel}</p>{lean_html(f["code"])}</div>')
        saetze = sum(1 for f in funde if f["art"] in ("theorem", "lemma"))
        teile.append('<details class="lean-code"><summary>Lean-Code zu diesem Befund</summary>\n' + "\n".join(bloecke) + "\n</details>")
    else:
        saetze = 0

    # Herkunft und Stand
    punkte = []
    for d in dateien:
        name = d.removeprefix("AustrianLawLean/").removesuffix(".lean")
        titel = modul_titel(d)
        fassung = re.search(r"[Gg]eltende Fassung am (\d{1,2}\. \w+ \d{4})", modul_kopf(d))
        punkte.append(f"- **Lean-Code:** [{name}]({d})" + (f": {titel}" if titel else "")
                      + (f"; Rechtsstand: {fassung.group(1)}" if fassung else ""))
    for u in offenes_recht:
        punkte.append(f"- **Auch gemeldet bei Offenes Recht:** [Befund {u.rsplit('/', 1)[-1]}]({u}) "
                      "([über die Plattform](verwandte/offenes-recht.html))")
    for r in register:
        geklaert = re.search(r"\((geklärt durch [^)]*)\)", r["titel"])
        satz = r["satz"].rsplit(".", 1)[-1]
        stuetze = (f", gestützt auf {api_link_html(r['stuetze'], r['stuetze'].removeprefix('AustrianLawLean.'))}"
                   if r["stuetze"] and API is not None and r["stuetze"] in API.modul else "")
        normen_r = ", ".join(r["normen"])
        punkte.append(f"- **Register der Befunde:** {html.escape(r['art'])}, „{html.escape(r['titel'])}“ ({normen_r}); "
                      f"Satz {api_link_html(r['satz'], satz) if API is not None and r['satz'] in API.modul else f'`{satz}`'}{stuetze}"
                      + (f". *{geklaert.group(1).capitalize()}.*" if geklaert else ""))
    if saetze:
        punkte.append(f"- **Bewiesen:** {saetze} {'Satz' if saetze == 1 else 'Sätze'}")
    elif funde:
        punkte.append("- **Berechnet**, ohne eigenen Beweis")
    if punkte:
        teile.append("## Nachweis\n\n" + "\n".join(punkte))
    karte = ", ".join(dict.fromkeys(norm_name(n) for n in normen[:3])) if aus_text else ""
    return {"md": "\n\n".join(teile), "karte": karte, "dateien": norm_dateien}


def nor_seiten_aus(gesetze_liste: list[dict]) -> dict[str, str]:
    """Dokumentnummer → Seite des Gesetzes im Projekt (Tabellenseiten aus `tools/gesetze_seite.py`)."""
    aus: dict[str, str] = {}
    for s in gesetze_liste:
        if s.get("tiefe") == 2:
            for nr in re.findall(r"/(NOR\d{8})/", s["md"]):
                aus.setdefault(nr, s["rel_url"])
    return aus


def befund_ort(ueberschrift: str, dateien: list[str]) -> tuple[int, str]:
    """(Hauptthema, Gesetz) eines Befunds. Unter einer Überschrift „N. Thema“ von `site/befunde.md` gilt dieses Thema, sonst
    (Abschnitt „Neu, noch nicht eingeordnet“) das häufigste Thema der Module, die der Text belegt; bei Gleichstand das des
    zuerst genannten. Das Gesetz ist das Verzeichnis des ersten Moduls, das zum Thema gehört; ohne Modul „Übergreifend“."""
    eigene = [d for d in dateien if modul_thema(d) != 8]
    m = re.match(r"(\d+)\. ", ueberschrift)
    if m:
        nr = int(m.group(1))
        if themen().get(nr) != ueberschrift[m.end():].strip():
            raise SystemExit(f"FEHLER: site/befunde.md: „{ueberschrift}“ ist kein Hauptthema (themen() in site/build.py)")
    else:
        gezaehlt = [modul_thema(d) for d in eigene]
        nr = max(dict.fromkeys(gezaehlt), key=gezaehlt.count) if gezaehlt else 8
    passend = [d for d in eigene if modul_thema(d) == nr] or eigene
    return nr, Path(passend[0]).with_suffix("").parts[1] if passend else "Übergreifend"


def ohne_satznamen(text: str) -> str:
    """Der Text eines Befunds ohne die Lean-Namen in Klammern (`(`satz_a`, `satz_b`)` oder am Ende einer Klammer): Die Seite
    zeigt diese Sätze eingeklappt darunter. Namen, die im Satz selbst stehen, bleiben."""
    name = r"(?:(?:Satz|Sätze|siehe) )?`[A-Za-z][\w.']*`"
    liste = rf"{name}(?:(?:,| und|;|, und)\s+{name})*"
    text = re.sub(rf"\s*\({liste}\)", "", text)
    return re.sub(rf"[,;]\s+{liste}(?=\))", "", text)


def befunde_seiten(text: str, modul_seiten: dict[str, str] | None = None,
                   nor_seiten: dict[str, str] | None = None) -> tuple[str, list[dict], list[dict]]:
    """Zerlegt `site/befunde.md`: Jeder Listenpunkt „- **Titel.** Text“ unter einer Überschrift „## …“ wird
    eine Unterseite `befunde/<slug>.html`. Ergebnis: (Übersicht: Einleitung und je Hauptthema eine Karte, Unterseiten, Listen je
    Hauptthema mit einer Überschrift je Gesetz). Unter dem Text jeder Unterseite stehen Normen, Wortlaut, Lean-Code, Herkunft
    und Stand (`befund_bausteine`)."""
    def anzahl(n: int) -> str:
        return f"{n} Befund" if n == 1 else f"{n} Befunde"

    m = re.search(r"^## ", text, re.M)
    einleitung, rest = (text[:m.start()], text[m.start():]) if m else (text, "")
    seiten, vergeben = [], set()
    for abschnitt in re.split(r"^(?=## )", rest, flags=re.M):
        kopf, _, inhalt = abschnitt.partition("\n")
        ueberschrift = kopf.removeprefix("## ").strip()
        for punkt in (p for p in re.split(r"^(?=- )", inhalt, flags=re.M) if p.startswith("- ")):
            punkt = re.sub(r"^- ", "", punkt).strip()
            mt = re.match(r"\*\*(.+?)\*\*\s*", punkt, re.S)
            titel = re.sub(r"\s+", " ", mt.group(1)).strip().rstrip(".") if mt else punkt[:80]
            koerper = punkt[mt.end():] if mt else punkt
            koerper = re.sub(r"\n[ \t]+", "\n", koerper).strip()
            slug = slugify(titel)[:80].rstrip("-") or "befund"
            while slug in vergeben:
                slug += "-2"
            vergeben.add(slug)
            rel_url = f"befunde/{slug}.html"
            b = befund_bausteine(titel, koerper, rel_url, modul_seiten or {}, nor_seiten or {})
            nr, gesetz = befund_ort(ueberschrift, b["dateien"])
            thema = themen().get(nr, "Weitere")
            thema_url = f"befunde/{slugify('Thema ' + thema)}.html"
            zurueck = (f'<p class="quelle"><a href="../{thema_url}">← {html.escape(thema)}</a> · '
                       '<a href="../befunde.html">Alle Befunde</a></p>\n\n')
            md = (zurueck + f"# {titel}\n\n<div class=\"befund-was\" markdown=\"1\">\n{BEFUND_WAS}\n</div>\n\n*Thema: {thema}*\n\n"
                  f"{ohne_satznamen(koerper)}\n\n{b['md']}\n\n"
                  "Keine Rechtsauskunft.\n\n" + zurueck)
            klar = re.sub(r"[*`]", "", re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", ohne_satznamen(koerper)))
            klar = re.sub(r"\s+", " ", klar).strip()
            grenze = 140 - (len(b["karte"]) + 3 if b["karte"] else 0)
            kurz = klar if len(klar) <= grenze else klar[:grenze].rsplit(" ", 1)[0] + " …"
            if b["karte"]:
                kurz = f"{b['karte']} · {kurz}"
            seiten.append({"sort_key": (nr, gesetz == "Übergreifend", gesetz.lower(), len(seiten)), "titel": titel, "kurz": kurz,
                           "rel_url": rel_url, "md": md, "thema": nr, "gesetz": gesetz, "thema_url": thema_url})
    seiten.sort(key=lambda e: e["sort_key"])

    alle = '<p class="quelle"><a href="../befunde.html">← Alle Befunde</a></p>\n\n'
    listen = []
    for nr, name in list(themen().items()) + [(10**6, "Weitere")]:
        gesetze: dict[str, list[dict]] = {}
        for e in seiten:
            if e["thema"] == nr:
                gesetze.setdefault(e["gesetz"], []).append(e)
        if not gesetze:
            continue
        zahl = sum(map(len, gesetze.values()))
        md, einschuebe = alle + f"# Befunde: {name}\n\n{anzahl(zahl)}, geordnet nach Gesetz.\n\n", []
        for gesetz, drin in gesetze.items():
            md += f'## {gesetz}\n\n<div data-einschub="{len(einschuebe)}"></div>\n\n'
            einschuebe.append({"karten": {"eintraege": [{"href": f"../{e['rel_url']}", "titel": e["titel"], "kurz": e["kurz"]}
                                                        for e in drin]}})
        namen = sorted((g for g in gesetze if g != "Übergreifend"), key=lambda g: -len(gesetze[g]))
        kurz = anzahl(zahl) + (f": {', '.join(namen[:6])}{' …' if len(namen) > 6 else ''}" if namen else "")
        listen.append({"titel": f"Befunde: {name}", "karte_titel": name if nr == 10**6 else f"{nr}. {name}", "kurz": kurz,
                       "rel_url": f"befunde/{slugify('Thema ' + name)}.html", "md": md + alle, "einschuebe": einschuebe})
    if {e["rel_url"] for e in seiten} & {e["rel_url"] for e in listen}:
        raise SystemExit("FEHLER: Befunde: Liste und Einzelseite mit demselben Pfad")
    uebersicht = f"{einleitung.rstrip()}\n\n{anzahl(len(seiten))}, geordnet nach Thema.\n\n{uebersicht_karten(listen)}\n"
    return uebersicht, seiten, listen


# --- Lean-Code mit Syntaxhervorhebung und Links ins RIS ----------------------------------------

LEAN_LEXER = Lean4Lexer()
LEAN_FORMAT = HtmlFormatter(cssclass="highlight", nobackground=True)


def lean_html(code: str) -> str:
    """Lean-Quelltext als hervorgehobenes HTML (`<div class="highlight"><pre>…</pre></div>`)."""
    if CHECK_ONLY:
        return f'<div class="highlight"><pre>{html.escape(code)}</pre></div>'
    return highlight(code, LEAN_LEXER, LEAN_FORMAT)


# Pygments umschließt jedes Zeichen mit einem <span>. Farben hat nur, was `site/style.css` (Abschnitt „Lean-Code“) nennt
# (Schlüsselwörter k…, Kommentare c…, Texte s…, Zahlen m…, Sorten wie `Prop` kt); der Rest wäre nur Ballast.
SPAN_OHNE_FARBE = re.compile(r'<span class="(?!k|c|s|m)[a-z0-9]+">([^<]*)</span>')


def ohne_ballast(body: str) -> str:
    """Entfernt die <span> ohne Farbe aus den Codeblöcken (nach `api_links`, das die Klassen der Namen noch braucht) und die
    Zeilenumbrüche zwischen den Zellen der Tabellen."""
    body = re.sub(r"(</?(?:table|thead|tbody|tr|td|th)(?: [^>]*)?>)\n(?=</?(?:table|thead|tbody|tr|td|th)\b)", r"\1", body)
    return re.sub(r'<div class="highlight"><pre>.*?</pre>', lambda m: SPAN_OHNE_FARBE.sub(r"\1", m.group(0)), body, flags=re.S)


# RIS-Dokumentnummern: NOR… (Bundesrecht) und L??… (Landesrecht), wie in tools/zitate.py
RIS_LAND = {"LWI": "LrW", "LNO": "LrNO", "LOO": "LrOO", "LSB": "LrSbg", "LST": "LrStmk", "LTI": "LrT",
            "LVB": "LrVbg", "LKT": "LrK", "LBG": "LrBgld"}
RIS_NR = re.compile(r"\b(NOR\d{8}|(?:" + "|".join(RIS_LAND) + r")\d{8})\b")


def ris_url(nr: str) -> str:
    if nr.startswith("NOR"):
        return f"https://www.ris.bka.gv.at/Dokumente/Bundesnormen/{nr}/{nr}.html"
    return f"https://www.ris.bka.gv.at/Dokumente/{RIS_LAND[nr[:3]]}/{nr}/{nr}.html"


def ris_links(body: str) -> str:
    """Macht Dokumentnummern im Fließtext (auch in `<code>`) zu Links auf den RIS-Text; Codeblöcke
    (`<pre>`) und bestehende Links bleiben unberührt."""
    teile = re.split(r"(<pre\b.*?</pre>|<a\b.*?</a>)", body, flags=re.S)
    for i in range(0, len(teile), 2):
        teile[i] = re.sub(r"<code>(" + RIS_NR.pattern + r")</code>",
                          lambda m: f'<a class="ris" href="{ris_url(m.group(1))}"><code>{m.group(1)}</code></a>',
                          teile[i])
        teile[i] = re.sub(r"(?<![\w>/=\"])" + RIS_NR.pattern + r"(?![\w<])",
                          lambda m: f'<a class="ris" href="{ris_url(m.group(1))}">{m.group(1)}</a>', teile[i])
    return "".join(teile)


# --- Verweise auf die API ------------------------------------------------------------------------------

DATEIARTIG = re.compile(r"\.(lean|md|py|sh|json|tsv|tex|yml|yaml|html|css|toml|txt|js|pdf|png|svg)$")
NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_'.]*")
# Ein Name, der nach einem Deklarationsnamen aussieht (snake_case, camelCase, `Typ.name`); nur für solche ist
# ein nicht auffindbarer Name ein Fehler. Einzelne Wörter (`Art`, `Lesart`, Gesetzeskürzel) werden verlinkt,
# wenn es sie gibt, sonst nicht beanstandet.
NAMENSFORM = re.compile(r"_|^[a-z][A-Za-z0-9]*[A-Z]|^[A-Z][A-Za-z0-9]*\.[A-Za-z_]")
KEIN_API_NAME = re.compile(r"[A-Z]{2,6}_?\d[A-Za-z0-9_]*")  # Dokumentnummern des RIS (NOR…, JWR_…, JJT_…)
CODE_EINHEIT = re.compile(r"(<pre\b.*?</pre>|<a\b.*?</a>|<code>.*?</code>)", re.S)


class ApiIndex:
    """Die Deklarationen der Bibliothek und ihrer Abhängigkeiten (`verify/ApiIndex.lean`) und ihre Stelle in der
    API-Dokumentation. `verweis` liefert den relativen Link oder wirft `KeyError`, wenn der Name nicht (mehr)
    existiert; mit `docs` wird zusätzlich geprüft, dass die Dokumentation die Deklaration wirklich enthält."""

    def __init__(self, tsv: Path, docs: Path | None):
        self.modul: dict[str, str] = {}
        self.module: set[str] = set()
        for zeile in tsv.read_text(encoding="utf-8").splitlines():
            name, _, rest = zeile.partition("\t")
            modul, _, art = rest.partition("\t")
            if name and modul and art == "modul":
                self.module.add(name)
            elif name and modul:
                self.modul[name] = modul
        self.module_suffix: dict[str, list[str]] = {}
        for name in self.module:
            if name.startswith("AustrianLawLean."):
                teile = name.split(".")
                for i in range(1, len(teile)):
                    self.module_suffix.setdefault(".".join(teile[i:]), []).append(name)
        self.suffix: dict[str, list[str]] = {}
        for name in self.modul:
            if name.startswith("AustrianLawLean."):
                teile = name.split(".")
                for i in range(1, len(teile)):
                    self.suffix.setdefault(".".join(teile[i:]), []).append(name)
        self.docs = docs
        self._anker: dict[str, set[str]] = {}

    def kandidaten(self, text: str) -> list[str]:
        """Alle Deklarationen, die `text` bezeichnen kann: der volle Name oder ein Ende eines Namens der Bibliothek."""
        if text in self.modul:
            return [text]
        return self.suffix.get(text, [])

    def module_zu(self, text: str) -> list[str]:
        """Die Module, die `text` bezeichnen kann (voller Modulname oder ein Ende davon, etwa `MRG.Mietzins`)."""
        if text in self.module:
            return [text]
        return self.module_suffix.get(text, [])

    def anker_vorhanden(self, name: str) -> bool:
        if self.docs is None:
            return True
        modul = self.modul[name]
        if modul not in self._anker:
            datei = self.docs / (modul.replace(".", "/") + ".html")
            self._anker[modul] = ({html.unescape(m) for m in re.findall(r'id="([^"]+)"', datei.read_text(encoding="utf-8"))}
                                  if datei.exists() else set())
        return name in self._anker[modul]

    def verweis(self, name: str, basis: str) -> str:
        modul = self.modul[name]
        return f"{basis}docs/{modul.replace('.', '/')}.html#{html.escape(name, quote=True)}"

    def modul_verweis(self, modul: str, basis: str) -> str:
        return f"{basis}docs/{modul.replace('.', '/')}.html"


API: ApiIndex | None = None
API_FEHLER: list[str] = []
CHECK_ONLY: bool = False
# Namen in `<code>`, die wie Deklarationsnamen aussehen, aber keine sind (Variablen im Text, Bezeichner anderer
# Programme): eine Zeile je Name in `site/code-ohne-api.txt` (Kommentare mit `#`).
API_AUSNAHMEN: set[str] = set()


def api_ausnahmen_laden() -> set[str]:
    datei = ROOT / "site" / "code-ohne-api.txt"
    if not datei.exists():
        return set()
    return {z.split("#")[0].strip() for z in datei.read_text(encoding="utf-8").splitlines() if z.split("#")[0].strip()}


def kontext_module(einheit: str, eigenes_modul: str) -> set[str]:
    """Module, von denen ein Absatz, Listenpunkt oder eine Tabellenzeile handelt: Links in die API-Dokumentation,
    Dateipfade (`KfzStG/Berechnung.lean`, Linktext `KfzStG/Berechnung`) und das eigene Modul der Seite."""
    kontext: set[str] = set()
    if eigenes_modul:
        kontext.add(eigenes_modul)
    for m in re.findall(r"docs/(AustrianLawLean/[A-Za-z0-9_/]+)\.html", einheit):
        kontext.add(m.replace("/", "."))
    for m in re.findall(r"(?<![\w/.])((?:AustrianLawLean/)?[A-Za-z][A-Za-z0-9_]*(?:/[A-Za-z][A-Za-z0-9_]*)+)(?:\.lean)?(?![\w/])", re.sub(r"<[^>]+>", " ", einheit)):
        kontext.add(("" if m.startswith("AustrianLawLean/") else "AustrianLawLean/") + m)
    return {k.replace("/", ".") for k in kontext}


def modul_aus_datei(datei: str) -> str:
    return datei.removesuffix(".lean").replace("/", ".") if datei.endswith(".lean") else ""


@functools.cache
def importe_aus_datei(datei: str) -> frozenset[str]:
    """Die Module der Bibliothek, die eine Lean-Datei importiert (für Fälle, Praxisfälle, Prüfungen, Fragen). Je Datei einmal gelesen
    (die Aufrufer fragen für jeden Absatz einer Seite)."""
    pfad = ROOT / datei
    if not datei.endswith(".lean") or not pfad.exists():
        return frozenset()
    return frozenset(re.findall(r"^import (AustrianLawLean\.\S+)", pfad.read_text(encoding="utf-8"), flags=re.M))


PRE_NAME = re.compile(r'<span class="(?:n|nf|nn|nc|na|nv)">([^<]+)</span>'
                      r'((?:<span class="(?:bp|o|p)">\.</span><span class="(?:n|nf|nn|nc|na|nv)">[^<]+</span>)*)')
PRE_TEIL = re.compile(r'<span class="[a-z]+">([^<]*)</span>')


def pre_links(block: str, basis: str, eigenes_modul: str, importe: frozenset[str], kontext: set[str]) -> str:
    """Verlinkt die Namen der API in einem hervorgehobenen Codeblock (`<pre>`). Der Code stammt aus Lean-Dateien, die
    der Compiler geprüft hat; ein Name, der sich nicht eindeutig auflösen lässt (Variable, Kern- oder Bibliotheksname,
    mehrdeutig), bleibt deshalb ohne Link und ist kein Fehler. Nur Namen von der Form eines Deklarationsnamens oder
    Typen mit großem Anfangsbuchstaben werden aufgelöst, damit eine lokale Variable `n` nicht auf ein Feld `X.n` zeigt;
    Namen hinter einem Punkt (`x.feld`, `.konstruktor`) bleiben unverlinkt."""
    assert API is not None
    api = API

    klartext = html.unescape(re.sub(r"<[^>]+>", "", block))
    # `open A.B in` im Block: das Modul `A.B` gehört zum Kontext
    for geoeffnet in re.findall(r"<span class=\"kn\">open</span>((?:<span class=\"[a-z]+\">[^<]*</span>)+?)(?:<span class=\"k\">in</span>|\n)", block):
        text = "".join(html.unescape(t) for t in PRE_TEIL.findall(geoeffnet)).strip()
        for name in text.split():
            kontext.update(api.module_zu(name))

    def ersetze(m: re.Match[str]) -> str:
        if block[max(0, m.start() - 20):m.start()].endswith('.</span>'):
            return m.group(0)
        text = "".join(html.unescape(t) for t in PRE_TEIL.findall(m.group(0)))
        if not NAME.fullmatch(text):
            return m.group(0)
        k = [n for n in api.kandidaten(text) if n.startswith("AustrianLawLean.")]  # Kern und Bibliotheken bleiben ohne Link
        eigene = [n for n in k if api.modul[n] == eigenes_modul]
        importiert = [n for n in k if api.modul[n] in importe]
        im_kontext = [n for n in k if api.modul[n] in kontext]
        if not (NAMENSFORM.search(text) or (text[0].isupper() and len(text) > 3)):
            # ein einfaches kleingeschriebenes Wort (`streitwert`) nur, wenn es eindeutig im eigenen, einem
            # importierten oder einem geöffneten Modul steht und lang genug ist, um keine Variable zu sein
            if len(text) < 8:
                return m.group(0)
            if re.search(r"(?:\blet|\bfun|[∀∃(,])\s*" + re.escape(text) + r"\s*(?::|:=|=>|,|\))", klartext):
                return m.group(0)  # im Block selbst als Variable gebunden
            k = next((c for c in (eigene, importiert, im_kontext) if len(c) == 1), [])
        elif len(k) > 1:
            k = next((c for c in (eigene, importiert, im_kontext) if len(c) == 1), k)
        if len(k) != 1 or not api.anker_vorhanden(k[0]):
            return m.group(0)
        return f'<a class="apiref" href="{api.verweis(k[0], basis)}">{m.group(0)}</a>'

    return PRE_NAME.sub(ersetze, block)


def api_links(body: str, basis: str, seite: str, eigenes_modul: str = "", importe: frozenset[str] = frozenset()) -> str:
    """Macht jede `<code>`-Angabe, die einen Namen der API bezeichnet, zum Link auf deren Dokumentation.

    Ein Name ist ein voller Name (`AustrianLawLean.OTPG.Verstorbene.boten_annahme_nur_auslegung`) oder ein Ende davon
    (`boten_annahme_nur_auslegung`, `Quelle.weisung`), ebenso ein Modul (`MRG.Mietzins`). Gibt es mehrere Deklarationen,
    entscheidet das Modul, von dem der Absatz, Listenpunkt oder die Tabellenzeile handelt (`kontext_module`) oder ein
    eindeutiger anderer Name darin. Ein Name von der Form eines Deklarationsnamens, den es nicht gibt oder der
    mehrdeutig bleibt, ist ein Fehler (`API_FEHLER`); `main` bricht dann mit einem Fehlerstatus ab."""
    if API is None:
        return body
    api = API

    def kandidat(teil: str) -> str | None:
        m = re.fullmatch(r"<code>(.*)</code>", teil, re.S)
        if not m:
            return None
        text = html.unescape(m.group(1))
        if (not NAME.fullmatch(text) or DATEIARTIG.search(text) or KEIN_API_NAME.fullmatch(text)
                or text in API_AUSNAHMEN):
            return None
        return text

    einheiten = re.split(r"(?=<li>|<li |<p>|<p |<tr>|<tr |<h[1-6][ >]|<pre\b)", body)
    aus: list[str] = []
    for einheit in einheiten:
        marke = re.findall(r"<!--api-modul:([A-Za-z0-9_/]+)-->", einheit)
        if marke:  # ab hier stammen die Codeblöcke aus dieser Lean-Datei
            eigenes_modul = marke[-1].replace("/", ".")
            importe = frozenset(importe_aus_datei(marke[-1] + ".lean"))
        teile = CODE_EINHEIT.split(einheit)
        kontext = kontext_module(einheit, eigenes_modul)
        eindeutig = {}
        for i in range(1, len(teile), 2):
            text = kandidat(teile[i])
            if text and len(api.kandidaten(text)) == 1:
                eindeutig[i] = api.kandidaten(text)[0]
                kontext.add(api.modul[eindeutig[i]])
        for i in range(1, len(teile), 2):
            if teile[i].startswith("<pre"):
                if CHECK_ONLY:
                    klartext = html.unescape(re.sub(r"<[^>]+>", "", teile[i]))
                    for geoeffnet in re.findall(r"(?m)^\s*open[ \t]+([^\n]+?)(?=[ \t]+in\b|$)", klartext):
                        for name in geoeffnet.split():
                            kontext.update(api.module_zu(name))
                else:
                    teile[i] = pre_links(teile[i], basis, eigenes_modul, importe, kontext)
                continue
            text = kandidat(teile[i])
            if not text:
                continue
            k = api.kandidaten(text)
            if len(k) > 1:  # das eigene Modul der Seite, sonst das Modul des Absatzes entscheidet
                eigene = [n for n in k if api.modul[n] == eigenes_modul]
                importiert = [n for n in k if api.modul[n] in importe]
                im_kontext = [n for n in k if api.modul[n] in kontext]
                k = next((c for c in (eigene, importiert, im_kontext) if len(c) == 1), k)
            if len(k) == 1:
                if api.anker_vorhanden(k[0]):
                    teile[i] = f'<a class="apiref" href="{api.verweis(k[0], basis)}">{teile[i]}</a>'
                else:
                    API_FEHLER.append(f"{seite}: `{text}`: {k[0]} fehlt in der API-Dokumentation ({api.modul[k[0]]})")
                continue
            if not k:
                module = api.module_zu(text)
                if len(module) == 1:
                    teile[i] = f'<a class="apiref" href="{api.modul_verweis(module[0], basis)}">{teile[i]}</a>'
                    continue
                if len(module) > 1 and NAMENSFORM.search(text):
                    API_FEHLER.append(f"{seite}: `{text}` ist mehrdeutig ({len(module)} Module); mit Gesetzeskürzel qualifizieren")
                    continue
            if len(k) > 1 and NAMENSFORM.search(text):
                API_FEHLER.append(f"{seite}: `{text}` ist mehrdeutig ({len(k)} Deklarationen, z. B. "
                                  f"{', '.join(sorted(k)[:3])}); im Text mit dem Modul qualifizieren (`Modul.name`)")
            elif not k and NAMENSFORM.search(text):
                API_FEHLER.append(f"{seite}: `{text}` gibt es in der API nicht (mehr)")
        aus.append("".join(teile))
    return "".join(aus)


# Markdown-Tabellen, die sortier- und filterbar werden (`web/src/scripts/tabelle.ts`, AGENTS.md 3c): Kopfzeile → Filter je Spalte
SORTIERBARE_MD_TABELLEN = {("Alter", "Thema", "Was sich ändert", "Ab wann", "Gesetz und Modell"): ("zahl", "wahl", "text", "wahl", "text"),
                           ("Datei", "Bestimmungen", "Beispiele für Sätze"): ("text", "text", "text"),
                           ("Bereich", "Merkmal", "Offenes Recht", "dieses Projekt"): ("wahl", "text", "text", "text"),
                           ("Land", "Karte und Erlaubnis", "Prüfung", "Alter und Kinder", "Gastkarte", "Gesetz und Modell"): ("text",) * 6,
                           ("Land", "Prüfung", "Mindestalter", "Gastkarte", "Gesetz und Modell"): ("text",) * 5,
                           ("Land", "Eigenjagd ab", "Haus mit Zaun um Hof oder Garten", "Zaun um Wiese oder Feld", "Wildschaden melden bis",
                            "Gesetz und Modell"): ("text",) * 6}


def md_tabellen_sortierbar(body: str) -> str:
    """Setzt Klasse `sortierbar` und `data-filter` an Markdown-Tabellen mit einer Kopfzeile aus `SORTIERBARE_MD_TABELLEN`."""
    def ersetzen(m: re.Match) -> str:
        koepfe = re.findall(r"<th(?: [^>]*)?>(.*?)</th>", m.group(1), re.S)
        filter_ = SORTIERBARE_MD_TABELLEN.get(tuple(html.unescape(re.sub(r"<[^>]+>", "", k)).strip() for k in koepfe))
        if not filter_:
            return m.group(0)
        ths = "".join(f'<th data-filter="{f}">{k}</th>' if f else f"<th>{k}</th>" for k, f in zip(koepfe, filter_))
        return f'<table class="sortierbar">\n<thead>\n<tr>{ths}</tr>'
    return re.sub(r"<table>\s*<thead>\s*<tr>(.*?)</tr>", ersetzen, body, flags=re.S)


def md_tabelle_daten(md: str, klasse: str = "") -> dict:
    """Eine Markdown-Tabelle (Kopf, Trennzeile, Zeilen) als Einschub für `Tabelle.astro`: Spalten (sortier- und filterbar, wenn
    der Kopf in `SORTIERBARE_MD_TABELLEN` steht, wie `md_tabellen_sortierbar`), Zellen als HTML wie im Markdown-Ergebnis (Links
    noch wie in den Quellen; `einschub_teile` löst sie zeilenweise auf wie im HTML der Seite). Ein Kopf mit Auszeichnung (Links)
    kommt zusätzlich als `html`."""
    body = markdown.Markdown(extensions=["tables"]).convert(md)
    if re.search(r"<t[hd] [^>]*style=", body):  # Ausrichtung (`---:`) kennt Tabelle.astro nicht
        raise SystemExit("FEHLER (Daten für Astro): Markdown-Tabelle mit ausgerichteten Spalten geht nicht als Einschub")
    koepfe_html = re.findall(r"<th(?: [^>]*)?>(.*?)</th>", body, re.S)
    koepfe = [html.unescape(re.sub(r"<[^>]+>", "", k)).strip() for k in koepfe_html]
    filter_ = SORTIERBARE_MD_TABELLEN.get(tuple(koepfe))
    tbody = body.split("<tbody>", 1)[1]
    zeilen = [{"zellen": re.findall(r"<td(?: [^>]*)?>(.*?)</td>", z, re.S)} for z in re.findall(r"<tr>(.*?)</tr>", tbody, re.S)]
    if any(len(z["zellen"]) != len(koepfe) for z in zeilen):
        raise SystemExit(f"FEHLER (Daten für Astro): Tabelle mit Kopf {koepfe}: Zeile mit falscher Zahl von Zellen")
    spalten = [{"titel": k, "filter": f, **({"html": h} if "<" in h else {})}
               for k, h, f in zip(koepfe, koepfe_html, filter_ or [None] * len(koepfe))]
    return {"tabelle": {"klasse": klasse, "labels": False, "sortierbar": filter_ is not None, "spalten": spalten, "zeilen": zeilen}}


def md_tabelle_einschub(md: str) -> str:
    """Markdown-Tabelle eines Platzhalters als Einschub (`md_tabelle_daten`)."""
    return einschub(md_tabelle_daten(md))


def fragment_aufloesen(body: str, basis: str, seite: str, eigenes_modul: str = "", importe: frozenset[str] = frozenset()) -> str:
    """Die Schritte nach Markdown: Links der Quellen auf Ziele der Seite (`link`), Dokumentnummern auf das RIS, Namen in
    Code-Schrift auf die API. Auch für HTML-Teile, die als Daten zu Astro gehen (dieselbe Seite, also derselbe `basis`)."""
    body = re.sub(r'(href|src)="([^"]*)"',
                  lambda m: f'{m.group(1)}="{html.escape(link(html.unescape(m.group(2)), basis))}"', body)
    body = ris_links(body)
    return ohne_ballast(api_links(body, basis, seite, eigenes_modul, importe))


def md_zu_html(text: str, toc: bool = False, basis: str = "", seite: str = "",
               eigenes_modul: str = "", importe: frozenset[str] = frozenset()) -> tuple[str, str]:
    md = markdown.Markdown(extensions=["tables", "fenced_code", "toc", "sane_lists", "md_in_html"],
                           extension_configs={"toc": {"toc_depth": "2-2"}})
    body = md.convert(listen_trennen(text))
    if toc and md.toc_tokens:
        body = re.sub(r"(</h1>)", r'\1<details class="toc" open><summary>Inhalt</summary>' + md.toc + "</details>",
                      body, count=1)
    body = md_tabellen_sortierbar(body)
    body = re.sub(r"<table( [^>]*)?>", r'<div class="table-wrap"><table\1>', body).replace("</table>", "</table></div>")
    body = fragment_aufloesen(body, basis, seite, eigenes_modul, importe)
    m = re.search(r"<h1[^>]*>(.*?)</h1>", body, re.S)
    titel = html.unescape(re.sub(r"<[^>]+>", "", m.group(1))) if m else TITEL
    return titel, body


# --- Fragen aus Fragen.lean ------------------------------------------------------------------------

DOC = re.compile(r"/--(.*?)-/", re.S)


# Fragen, zu denen es ein Bild gibt: Name des Satzes -> (Seite, Linktext). Docstrings können keine Links tragen (sie stehen auch in der API).
FRAGE_BILDER = {"airbnb_eigentumswohnung": ("diagramme/kurzzeitvermietung.html", "Als Entscheidungsbaum ansehen")}


def fragen_html(hat_docs: bool, datei: Path | None = None, basis: str = "") -> str:
    """Alle Fragen einer Lean-Datei (Standard: Fragen.lean) als HTML, mit Zwischenüberschriften."""
    return "\n".join((f"<h3>{html.escape(a['titel'])}</h3>\n" if a["titel"] else "") + a["html"]
                     for a in fragen_abschnitte(hat_docs, datei, basis))


def fragen_abschnitte(hat_docs: bool, datei: Path | None = None, basis: str = "") -> list[dict]:
    """Zerlegt eine Lean-Datei (Standard: Fragen.lean) in Abschnitte (`/-! ## … -/`), Fragen und
    Hilfsdefinitionen und setzt jeden Abschnitt als HTML: `{"titel", "html", "anzahl"}`. Eine Frage ist
    eine Deklaration mit „**Frage:**“ und „**Antwort:**“ im Docstring. Was vor dem ersten Abschnitt
    steht, hat den Titel `None`. Ein Block `/-! ## Hinweis … -/` (ohne Leerzeile) ist kein Abschnitt: Sein Text nach der ersten
    Zeile steht als Absatz vor den Fragen der Seite."""
    datei = datei or ROOT / "AustrianLawLean" / "Fragen.lean"
    quelle = datei.read_text(encoding="utf-8")
    ns = re.search(r"^namespace (\S+)", quelle, re.M).group(1)
    quelle = quelle.split(f"namespace {ns}", 1)[1].rsplit(f"end {ns}", 1)[0]
    modul = datei.relative_to(ROOT).with_suffix("").as_posix()
    teile = [t.strip() for t in re.split(r"\n\s*\n", quelle) if t.strip()]
    abschnitte: list[dict] = [{"titel": None, "teile": [], "anzahl": 0, "fragen": []}]
    aus: list[str] = abschnitte[0]["teile"]
    hilfen: list[str] = []
    hinweise: list[str] = []

    def hilfen_ausgeben() -> None:
        if hilfen:
            if not all(re.match(r"(?:open|set_option) ", h) for h in hilfen):
                aus.append('<details class="hilfen lean-code"><summary>Lean-Code: Begriffe zu den folgenden Fragen</summary>'
                           + lean_html("\n\n".join(hilfen)) + "</details>")
            hilfen.clear()

    for t in teile:
        m = re.match(r"/-!\s*##\s*(.*?)\s*-/", t, re.S)
        if m and m.group(1).partition("\n")[0].strip() == "Hinweis":
            text = " ".join(m.group(1).partition("\n")[2].split())
            hinweise.append(f'<p class="a"><b>Hinweis.</b> {kursiv(text)}</p>')
            continue
        if m:
            hilfen_ausgeben()
            abschnitte.append({"titel": m.group(1), "teile": [], "anzahl": 0, "fragen": []})
            aus = abschnitte[-1]["teile"]
            continue
        doc = DOC.search(t)
        name = re.search(r"\b(?:theorem|def|inductive|example)\s+([^\s:({]+)", t)
        if doc and "**Frage:**" in doc.group(1):
            text = " ".join(doc.group(1).split())
            frage, _, antwort = text.partition("**Antwort:**")
            frage = frage.replace("**Frage:**", "").strip()
            antwort = antwort.strip()
            art = "ja" if antwort.startswith("Ja") else "nein" if antwort.startswith("Nein") else "offen"
            code = DOC.sub("", t).replace("\n\n", "\n").strip()
            code = re.sub(r"\n\s*\n", "\n", code)
            api = ""
            if hat_docs and name:
                api = (f' <a class="api" href="{basis}docs/{modul}.html#{ns}.'
                       f'{html.escape(name.group(1))}">Nachschlagen</a>')
            bild = ""
            if name and name.group(1) in FRAGE_BILDER:
                seite, linktext = FRAGE_BILDER[name.group(1)]
                bild = f'<p class="a"><a href="{basis}{seite}">{html.escape(linktext)}</a></p>'
            hilfen_ausgeben()
            abschnitte[-1]["anzahl"] += 1
            anker = f' id="{html.escape(name.group(1))}"' if name else ""
            abschnitte[-1]["fragen"].append((frage.replace("`", ""), name.group(1) if name else ""))
            aus.append(
                f'<div class="frage {art}"{anker}><p class="f"><b>Frage.</b> {kursiv(frage)}</p>'
                f'<p class="a"><b>Antwort.</b> {kursiv(antwort)}</p>{bild}'
                f'<details class="satz lean-code"><summary>Lean-Code</summary>{api}{lean_html(code)}'
                f"</details></div>")
        else:
            hilfen.append(t)
    hilfen_ausgeben()
    # Was vor dem ersten Abschnitt steht (meist `open …`), gehört zum ersten Abschnitt.
    if len(abschnitte) > 1 and abschnitte[0]["anzahl"] == 0:
        abschnitte[1]["teile"][:0] = abschnitte[0]["teile"]
        abschnitte.pop(0)
    abschnitte[0]["teile"][:0] = hinweise
    # Marke für `api_links`: von welcher Lean-Datei die folgenden Codeblöcke stammen (unsichtbar im HTML)
    marke = f"<!--api-modul:{modul}-->"
    return [{"titel": a["titel"], "html": marke + "\n".join(a["teile"]), "anzahl": a["anzahl"], "fragen": a["fragen"]}
            for a in abschnitte if a["teile"]]


def datei_slug(datei: Path) -> str:
    """Bildet einen Lean-Dateinamen auf eine sprechende URL ab (z. B. `EinbruchUndNotwehr` → `einbruch-und-notwehr`)."""
    s = re.sub(r"([a-z0-9])([A-Z])", r"\1-\2", datei.stem)
    s = re.sub(r"([A-Z]+)([A-Z][a-z])", r"\1-\2", s)
    return s.lower()


def sammlung_eintraege(hat_docs: bool, ordner: str, unterordner: str, nach_abschnitt: str,
                       uebersicht: str, uebersicht_titel: str) -> list[dict]:
    """Bereitet alle Dateien in `AustrianLawLean/<ordner>/` für Übersichtskarten und eigene Unterseiten auf."""
    eintraege = []
    for datei in sorted((ROOT / "AustrianLawLean" / ordner).glob("*.lean")):
        quelle = datei.read_text(encoding="utf-8")
        kopf = re.search(r"/-!(.*?)-/", quelle, re.S).group(1).strip()
        kopf = re.sub(r"^Keine Rechtsauskunft\. Siehe README\.$", "", kopf, flags=re.M).strip()
        zeilen = kopf.splitlines()
        titel = re.sub(r"^#\s*", "", zeilen[0]).strip() if zeilen else datei.stem
        # Kurzfassung für die Übersichtskarte: erster Absatz nach der Überschrift (bzw. im Sachverhalt)
        kurz_match = re.search(r"(?:^##\s+[^\n]+\n\n|^#\s+[^\n]+\n\n)([^\n#][^\n]*(?:\n[^\n#][^\n]*)*)", kopf, re.M)
        kurz = " ".join(kurz_match.group(1).split()) if kurz_match else ""
        kurz = re.sub(r"\*\*([^*]+)\*\*", r"\1", kurz)
        if len(kurz) > 220:
            kurz = kurz[:217].rsplit(" ", 1)[0] + " …"
        slug = datei_slug(datei)
        rel_url = f"{unterordner}/{slug}.html"
        quelltext = f"{REPO}/blob/main/{datei.relative_to(ROOT).as_posix()}"
        fragen = (f"## Fragen und Antworten\n\n<div class=\"fall-fragen\">\n"
                  f"{fragen_html(hat_docs, datei, basis='../')}\n"
                  f'<p class="quelle"><a href="{quelltext}">Lean-Code zu diesem Fall</a>'
                  "</p>\n</div>\n\n")
        m = re.search(rf"^## {re.escape(nach_abschnitt)}[^\n]*\n.*?(?=^## )", kopf, re.S | re.M)
        seite_md = kopf[:m.end()] + fragen + kopf[m.end():] if m else kopf + "\n\n" + fragen
        zurueck = f'<p class="quelle"><a href="../{uebersicht}">← Alle {uebersicht_titel}</a></p>\n\n'
        seite_md = zurueck + seite_md + "\n\n" + zurueck
        eintraege.append({
            "sort_key": sortier_schluessel(titel),
            "titel": titel,
            # Auf der Übersicht „Fälle“ steht der Zusatz „Fall: “ vor jedem unnummerierten Titel doppelt (Seitentitel, Größenwächter 3b)
            "karte_titel": re.sub(r"^Fall: ", "", titel) if ordner == "Faelle" else titel,
            "kurz": kurz,
            "rel_url": rel_url,
            "md": seite_md,
            "quelle_datei": str(datei.relative_to(ROOT)),
        })
    return sorted(eintraege, key=lambda x: x["sort_key"])


# Themengruppen der Fälle: Ein Fall heißt „Fall N.M“, N ist die Gruppe, M die Nummer darin.
# Ein neuer Fall bekommt die Gruppe, zu der er gehört, und die nächste freie Nummer darin.
FALL_GRUPPEN = {
    1: "Familie und Erbe",
    2: "Ausbildung, Arbeit und Soziales",
    3: "Wohnen und Bauen",
    4: "Kauf, Eigentum und Schulden",
    5: "Unternehmen und Steuern",
    6: "Strafe und Verwaltung",
    7: "Staat und Bürger",
}


def praxisfall_thema(datei: Path) -> int:
    """Thema eines Praxifalls: das Hauptthema des ersten Moduls, das die Datei importiert (Praxisfälle liegen
    alle in `Praxisfaelle/`, das Verzeichnis sagt also nichts). Ohne Import: 8 (Querschnitt)."""
    m = re.search(r"^import AustrianLawLean\.(\S+)", datei.read_text(encoding="utf-8"), re.M)
    return modul_thema(m.group(1).replace(".", "/")) if m else 8


def sortier_schluessel(titel: str) -> tuple:
    """„Fall 2.10: …“ vor „Fall 10.1: …“: nach den Zahlen im Titel, nicht nach dem Text."""
    m = re.match(r"^\S+ (\d+)(?:\.(\d+))?\b", titel)
    if m:
        return (int(m.group(1)), int(m.group(2) or 0), titel)
    return (10**6, 0, titel)


# Fragen: jede Datei unter AustrianLawLean/Fragen/ und jeder Abschnitt von Fragen.lean wird eine
# Unterseite. Abschnitte von Fragen.lean zu einem Thema, das schon eine eigene Datei hat, kommen auf
# deren Seite. Die Gruppen sind dieselben wie bei den Fällen.
FRAGEN_ZU_DATEI = {"Wohnungseigentum": "Wohnungseigentum", "Mietrecht": "Miete"}
FRAGEN_GRUPPE = {
    "SteuerbescheidUndBuecher": 5,  # AustrianLawLean/Fragen/SteuerbescheidUndBuecher.lean (wie Abgabenverfahren)
    "Gerichte": 7,  # AustrianLawLean/Fragen/Gerichte.lean (Welches Gericht?)
    "Formvorschriften": 4,  # AustrianLawLean/Fragen/Formvorschriften.lean
    "AbfallGemeinden": 4,
    "Meldungen": 7,  # AustrianLawLean/Fragen/Meldungen.lean (wie Meldepflicht)
    "SchaetzungUndZeugenImSteuerverfahren": 5,  # AustrianLawLean/Fragen/SchaetzungUndZeugenImSteuerverfahren.lean (BAO §§ 161 bis 203a)
    "BetraegeDesJahres": 2,  # AustrianLawLean/Fragen/BetraegeDesJahres.lean
    "WahlenLandGemeinde": 7,  # AustrianLawLean/Fragen/WahlenLandGemeinde.lean
    "Schutzgebiete": 3,  # AustrianLawLean/Fragen/Schutzgebiete.lean (Nationalparks, Naturschutzgebiete)
    "JagdGrundstueck": 4,  # AustrianLawLean/Fragen/JagdGrundstueck.lean (Jagd auf eigenem Grund, Gastkarte)
    "Feiertage": 2,  # AustrianLawLean/Fragen/Feiertage.lean
    "Verwaltungsstrafverfahren": 6,  # AustrianLawLean/Fragen/Verwaltungsstrafverfahren.lean (wie Verwaltungsverfahren)
    "Aufbewahren": 5,  # AustrianLawLean/Fragen/Aufbewahren.lean (Aufheben und Löschen)
    "Alltagsfristen": 6,  # AustrianLawLean/Fragen/Alltagsfristen.lean
    "Opferfuersorge": 2,  # AustrianLawLean/Fragen/Opferfuersorge.lean
    "AlltagAlter": 1,  # AustrianLawLean/Fragen/AlltagAlter.lean (Radfahren, Feuerwerk, Tattoo)
    "AlterAbWann": 1,  # AustrianLawLean/Fragen/AlterAbWann.lean (Mitversicherung, Religion)
    "Zivildienst": 7,  # AustrianLawLean/Fragen/Zivildienst.lean (wie Wehrpflicht)
    "Aufzugsbetrieb": 2,  # AustrianLawLean/Fragen/Aufzugsbetrieb.lean (Landesrecht: Betrieb von Aufzügen)
    "AufzuegeVerfahren": 2,  # AustrianLawLean/Fragen/AufzuegeVerfahren.lean (Landesrecht: Einbau und Umbau von Aufzügen)
    "FamilienbeihilfeAnspruch": 1,  # AustrianLawLean/Fragen/FamilienbeihilfeAnspruch.lean
    "WWFSGMietzins": 3,  # AustrianLawLean/Fragen/WWFSGMietzins.lean (wie Wohnen und Bauen)
    "RuecktrittFreieTage": 4,  # AustrianLawLean/Fragen/RuecktrittFreieTage.lean (wie Konsumentenschutz)
    "KarenzSchutz": 1,  # AustrianLawLean/Fragen/KarenzSchutz.lean (wie Mutterschutz)
    "SchischulenLaender": 2,  # AustrianLawLean/Fragen/SchischulenLaender.lean
    "SchischulVerband": 2,  # AustrianLawLean/Fragen/SchischulVerband.lean
    "SchischulenBetrieb": 2,  # AustrianLawLean/Fragen/SchischulenBetrieb.lean
    "Koerpermaterial": 1,  # AustrianLawLean/Fragen/Koerpermaterial.lean (wie Organspende)
    "BlutEinrichtungen": 1,  # AustrianLawLean/Fragen/BlutEinrichtungen.lean (wie Koerpermaterial)
    "LandesVergaberechtsschutz": 5,  # AustrianLawLean/Fragen/LandesVergaberechtsschutz.lean (wie BVergG)
    "VergabeGebuehren": 5,  # AustrianLawLean/Fragen/VergabeGebuehren.lean (wie LandesVergaberechtsschutz)
    "KtnSHGVerfahren": 2,  # AustrianLawLean/Fragen/KtnSHGVerfahren.lean (wie SozialhilfeKaernten)
    "OoeLandesbedienstete": 2,  # AustrianLawLean/Fragen/OoeLandesbedienstete.lean (Landesrecht: Vertragsbedienstete Oberösterreich)
    "OoeLandesbedienstete2": 2,  # AustrianLawLean/Fragen/OoeLandesbedienstete2.lean (Landesrecht: Vertragsbedienstete Oberösterreich, Teil 2)
    "Vertragsbedienstete": 2,  # AustrianLawLean/Fragen/Vertragsbedienstete.lean (Landesrecht: Landes-Vertragsbedienstete)
    "SbgLandesbedienstete": 2,  # AustrianLawLean/Fragen/SbgLandesbedienstete.lean (Landesrecht: Vertragsbedienstete Salzburg)
    "Tierrecht": 6,  # AustrianLawLean/Fragen/Tierrecht.lean
    "Tierversuche": 6,  # AustrianLawLean/Fragen/Tierversuche.lean
    "Tiertransport": 6,  # AustrianLawLean/Fragen/Tiertransport.lean
    "Alleinerziehende": 2,  # AustrianLawLean/Fragen/Alleinerziehende.lean
    "Angehoerigenbuergschaft": 4,  # AustrianLawLean/Fragen/Angehoerigenbuergschaft.lean (wie Konsumentenschutz)
    "LandesVolksbegehren": 7,  # AustrianLawLean/Fragen/LandesVolksbegehren.lean (Kärnten, Salzburg, Wien)
    "VolksrechteLaender": 7,  # AustrianLawLean/Fragen/VolksrechteLaender.lean (Kärnten, Salzburg, Wien)
    "LandesOeffnungszeiten": 2,  # AustrianLawLean/Fragen/LandesOeffnungszeiten.lean (Landesrecht: Öffnungszeiten)
    "BergsportSalzburg": 2,  # AustrianLawLean/Fragen/BergsportSalzburg.lean
    "Bergfuehrer": 2, "BergwanderSchulen": 2, "Ortsbild": 2, "OrtsbildVerfahren": 2, "Rettungsdienst3": 2, "RettungsdienstVertiefung": 2, "Rettungsdienst4": 2, "Krankenanstalten": 1, "KrankenanstaltenPatienten": 1, "KrankenanstaltenOoe": 1, "SchischulenPflichten": 2, "SchischulenBegleiter": 2,  # Landesrecht: Bergführer, Ortsbildschutz, Rettungsdienst; Spital wie KAKuG
    "LandesOeffnungszeitenWoche": 2,  # AustrianLawLean/Fragen/LandesOeffnungszeitenWoche.lean (Landesrecht: Wochenzeit)
    "OoeKinderbetreuung": 2,  # AustrianLawLean/Fragen/OoeKinderbetreuung.lean
    "Kinderbetreuung": 2,  # AustrianLawLean/Fragen/Kinderbetreuung.lean (Besuchspflicht Salzburg, Steiermark, Burgenland)
    "Aufzuege": 2,  # AustrianLawLean/Fragen/Aufzuege.lean (Landesrecht: Aufzüge und Hebeanlagen)
    "Haftentschaedigung": 6,
    "Jugendstrafrecht": 6,  # AustrianLawLean/Fragen/Jugendstrafrecht.lean
    "OGAnmeldungBeteiligung": 5, "OGGesellschafterpflichtenAllaussagen": 5, "OGGeschaeftsfuehrungAllaussagen": 5, "OGGewinn": 5, "UmlaufvermoegenAllaussagen": 5, "AnhangAngabenAllaussagen": 5, "Konzernabschluss": 5, "AssoziierteAllaussagen": 5,
    # Lohnsteuer (§§ 69 bis 82a, 96, 128, 129 EStG) und Umsatzsteuer: Allaussagen
    "AbfuhrHaftungAllaussagen": 2, "ArbeitgebererklaerungAllaussagen": 2, "JahresausgleichAllaussagen": 2,
    "LohnkontoEinbehaltungAllaussagen": 2, "LohnsteuerBesondereAllaussagen": 2, "KapitalertragsteuerAbfuhr": 5,
    "UStGSonderregelungenAllaussagen": 5, "VeranlagungAllaussagen": 5,
    "Mediation": 4, "Grundstuecksteilung": 3, "Journalisten": 2, "JournalistenVertraege": 2, "Katastrophenfonds": 5, "KatFGFeuerwehr": 5,
    "Register": 6,  # AustrianLawLean/Fragen/Register.lean (Strafregister, Strafrecht)
    # Fragen.lean (Abschnitte)
    "Wahlrecht": 7, "Eigentum": 4, "Verfassungsgesetze": 7, "Jugendschutz": 2, "Einkommensteuer": 5,
    "Altersgrenzen im Bundesrecht": 2, "Vereinsrecht und Statutenprüfung": 5,
    "Nationalratswahl: Mandatsverteilung": 7, "Strafrecht (StGB)": 6,
    "Kinderschutz": 1,  # AustrianLawLean/Fragen/Kinderschutz.lean
    "JungeErwachsene": 1,  # AustrianLawLean/Fragen/JungeErwachsene.lean (Kinder- und Jugendhilfe)
    "JungeErwachsene2": 1,  # AustrianLawLean/Fragen/JungeErwachsene2.lean (Kinder- und Jugendhilfe, Tirol und Steiermark)
    "PflegeverhaeltnisseStmkTirol": 1,  # AustrianLawLean/Fragen/PflegeverhaeltnisseStmkTirol.lean (Kinder- und Jugendhilfe, Pflege)
    "FamilienbeihilfeVerlaengerung": 1,  # AustrianLawLean/Fragen/FamilienbeihilfeVerlaengerung.lean
    "Familienzeitbonus": 1,  # AustrianLawLean/Fragen/Familienzeitbonus.lean
    "Kinderwunsch": 1,  # AustrianLawLean/Fragen/Kinderwunsch.lean
    "FMedGVerfahren": 1,  # AustrianLawLean/Fragen/FMedGVerfahren.lean
    "KaerntnerJugendschutz": 2,  # AustrianLawLean/Fragen/KaerntnerJugendschutz.lean
    "LandesVeranstaltungen": 6,  # AustrianLawLean/Fragen/LandesVeranstaltungen.lean
    "LandesVeranstaltungenRest": 6,  # AustrianLawLean/Fragen/LandesVeranstaltungenRest.lean
    "SbgVeranstaltungsrecht": 6,  # AustrianLawLean/Fragen/SbgVeranstaltungsrecht.lean
    "VeranstaltungenTirolVorarlberg": 6,  # AustrianLawLean/Fragen/VeranstaltungenTirolVorarlberg.lean
    "LandesProstitution": 7,  # AustrianLawLean/Fragen/LandesProstitution.lean
    "ProstitutionLaender": 7,  # AustrianLawLean/Fragen/ProstitutionLaender.lean
    "ProstitutionVerfahren": 7,  # AustrianLawLean/Fragen/ProstitutionVerfahren.lean
    "ProstitutionBetrieb": 7,  # AustrianLawLean/Fragen/ProstitutionBetrieb.lean
    "Entschaedigungen": 1,  # AustrianLawLean/Fragen/Entschaedigungen.lean
    "Tanzschulen": 5,  # AustrianLawLean/Fragen/Tanzschulen.lean
    "TanzschulenAusbau": 5,  # AustrianLawLean/Fragen/TanzschulenAusbau.lean
    "Musikschulen": 5,  # AustrianLawLean/Fragen/Musikschulen.lean
    "MusikschulenFoerderung": 5,  # AustrianLawLean/Fragen/MusikschulenFoerderung.lean
    "Feuerwehr": 6, "Jagdgesetze": 4, "Bienen": 4, "BienenWanderung": 4,
    "FeuerwehrLaender": 6, "FeuerwehrVertiefung": 6,  # AustrianLawLean/Fragen/FeuerwehrLaender.lean
    "GemeindeVertragsbedienstete": 2,  # AustrianLawLean/Fragen/GemeindeVertragsbedienstete.lean
    "GemeindedienstUrlaubAufloesung": 2,  # AustrianLawLean/Fragen/GemeindedienstUrlaubAufloesung.lean
    "GemeindeBediensteteBezug": 2,  # AustrianLawLean/Fragen/GemeindeBediensteteBezug.lean
    "GemeindeBediensteteTirol": 2,  # AustrianLawLean/Fragen/GemeindeBediensteteTirol.lean
    "TirGemeindedienst": 2,  # AustrianLawLean/Fragen/TirGemeindedienst.lean
    "Todeserklaerung": 1,  # AustrianLawLean/Fragen/Todeserklaerung.lean
    "Gemeindevorstand": 7,  # AustrianLawLean/Fragen/Gemeindevorstand.lean
    "GemeindeSitzung": 7, "Gemeindehaushalt": 7,  # AustrianLawLean/Fragen/GemeindeSitzung.lean (Landesrecht: Gemeindeorgane)
    "GemeindeVolksrechte": 7,  # AustrianLawLean/Fragen/GemeindeVolksrechte.lean (Landesrecht: Gemeindeorgane)
    "Verschollenheitsfristen": 1,  # AustrianLawLean/Fragen/Verschollenheitsfristen.lean
    "Verbraucherkauf, Fernabsatz und Gewährleistung": 4, "Erbrecht und Pflichtteil": 1, "Arbeitsrecht": 2,
    "Straßenverkehr": 6, "Zuständigkeit von Bund und Ländern": 7,
    "Monatsfrist": 6,  # AustrianLawLean/Fragen/Monatsfrist.lean
    "Bautraeger": 3,  # AustrianLawLean/Fragen/Bautraeger.lean
    "Teilzeitnutzung": 4,  # AustrianLawLean/Fragen/Teilzeitnutzung.lean
    "TimesharingDokument": 4,  # AustrianLawLean/Fragen/TimesharingDokument.lean
    "StartUpBeteiligung": 2,  # AustrianLawLean/Fragen/StartUpBeteiligung.lean (Arbeitnehmerbesteuerung)
    "Streitbeilegung": 4,  # AustrianLawLean/Fragen/Streitbeilegung.lean
    "StreitbeilegungFristen": 4,  # AustrianLawLean/Fragen/StreitbeilegungFristen.lean
    "AStGStellen": 4,  # AustrianLawLean/Fragen/AStGStellen.lean
    "Baurecht": 3,  # AustrianLawLean/Fragen/Baurecht.lean
    "Rechtsanwaltstarif": 7,  # AustrianLawLean/Fragen/Rechtsanwaltstarif.lean
    "Heeresgebuehren": 7,  # AustrianLawLean/Fragen/Heeresgebuehren.lean
    "HeeresgebuehrenLeistungen": 7,  # AustrianLawLean/Fragen/HeeresgebuehrenLeistungen.lean
    "BeitragsgrundlageAllaussagen": 2,  # AustrianLawLean/Fragen/BeitragsgrundlageAllaussagen.lean
    "Hinterbliebenenrenten": 2,  # AustrianLawLean/Fragen/Hinterbliebenenrenten.lean
    "NotarAmt": 7,  # AustrianLawLean/Fragen/NotarAmt.lean
    # AustrianLawLean/Fragen/<Datei>.lean
    "VeranstaltungsBetrieb": 6,  # AustrianLawLean/Fragen/VeranstaltungsBetrieb.lean
    "Veranstaltungen": 6, "Grundverkehr": 3, "Rettungsdienst": 2, "Nachtschwerarbeit": 2, "Zeugengebuehr": 7, "Volksanwaltschaft": 7, "Kuenstler": 2,
    "NotariatstarifWeitere": 1, "KleingartenFristen": 3, "KleingartenRueckforderung": 3, "BPGGAnspruchsuebergang": 2, "PflegegeldUeberleitung1993": 2, "SozialhilfeKaernten": 2, "Jahresfrist": 2, "JahresfristObergrenze": 2, "VwGGAufwandersatzAllaussagen": 7, "KorruptionAllaussagen": 6, "UnterlassungVerhinderungAllaussagen": 6, "VolksanwaltschaftAllaussagen": 7, "RechnungshofPruefung": 7, "VerbrechensopferAntrag": 6, "Staatsbuergerschaft": 7, "Landtagswahl": 7, "Meldepflicht": 7, "Dienstrecht": 2, "Strafvollzug": 6, "Rechtsberufe": 7, "Gelegenheitsverkehr": 6, "Beamtengehalt": 2, "Beamtenversicherung": 2, "Bauen": 3, "BauenZaunPv": 3, "Kleingarten": 3, "Datenschutz": 7, "Testament": 1, "TestamentZerstoerung": 1, "Notargebuehren": 1, "Notariatstarif": 1, "Teuerungszuschuesse": 2, "Studentenheim": 3, "GrundverkehrDrei": 3, "Arbeitsvertragscheck": 2, "Unionsrecht": 7, "Stufenbau": 7, "Abgabenarten": 5, "Einfuhrabgaben": 5, "Flugabgabe": 5, "Kraftstoff": 5, "Kfzsteuern": 5, "KfzsteuernAllaussagen": 5, "Energieabgaben": 5, "Genussmittelsteuern": 5, "Biersteuer": 5, "Gluecksspielabgaben": 5, "GemischterZweck": 4, "Mietvertragscheck": 3, "Kundgebung": 7, "KennzeichenMiete": 6, "Verjaehrungsfristen": 4, "FahrlaessigeToetung": 6, "ErbeUndStiften": 1, "Koerperverletzung": 6, "Mutterschutz": 1, "Bemessung": 2, "Zulassung": 6, "Pickerl": 6, "Drohnen": 6, "Vermoegen": 3, "Wegzug": 5, "Wertpapiere": 5, "Denkmalschutz": 3, "Volksbegehren": 7, "Bundespraesidentenwahl": 7, "BPraesWahlTag": 7, "Waehlerevidenz": 7, "WaehlerevidenzVerlegung": 7, "Europawahl": 7, "EuropawahlAblauf": 7, "FundUndVerjaehrung": 4, "Adoption": 1, "Unfallversicherung": 2, "Krankenversicherung": 2, "Maut": 6, "Amtshaftung": 7, "Produkthaftung": 4, "Zahlungsdienste": 4, "BankenEinlagen": 4, "Verbrechensopfer": 6, "Gluecksspiel": 6, "Organspende": 1, "Asyl": 7, "Arbeitnehmerschutz": 2, "Oeffnungszeiten": 5, "Basiskonto": 4, "Wehrpflicht": 7, "Informationsfreiheit": 7, "Genossenschaftswohnung": 3, "Schenkung": 1, "Kindergarten": 2, "Kinderbildung": 2, "Hausbesorger": 2, "BundesbahnPensionen": 2, "WienFischfang": 4, "Heimarbeit": 2, "Schlechtwetter": 2, "WienerKindergarten": 2, "Grundsteuer": 3, "Kfzversicherung": 4, "Tilgung": 6, "Namensrecht": 1, "EingetragenePartnerschaft": 1, "Unterhaltsvorschuss": 1, "Weiterbildung": 2, "Freiwilligendienst": 2, "Freiwilligenorganisation": 2, "Dienstleistungsscheck": 2, "Behinderung": 2, "Behindertenpass": 2, "GlBG": 2, "AVRAG": 2, "Finanzstrafrecht": 5, "Abgabenverfahren": 5, "Reisepass": 7, "Jagd": 4, "Pflege": 2, "Pflegegeld": 2, "AutoAbgaben": 6, "Telekom": 4, "Heizkosten": 3, "Energieausweis": 3, "Energiegemeinschaften": 3, "Parteienfinanzierung": 7, "ParteienMeldung": 7, "ParteienSpendenGrenzen": 7, "LandesParteienfoerderung": 7, "Krypto": 5, "Suchtmittel": 6, "ORFBeitrag": 7, "Konsumentenschutz": 4, "KuendigungDauerschuld": 4, "Gewaehrleistung": 4, "Urlaub": 2, "Fischerei": 4, "Waffen": 6, "Strom": 3, "Verband": 5, "Leiharbeit": 2, "Hunde": 6, "HundeLaender": 6, "HundefuehrenNoe": 6, "Sozialhilfe": 2, "WMGZeitreihe": 2, "WMGMindeststandards": 2, "Wohnbaufoerderungsbeitrag": 3, "Aufenthalt": 7, "AuslBGPunkte": 7, "Lohnsteuer": 2, "Absetzbetraege": 2, "Wettbewerb": 5, "Kartellrecht": 5, "Kapitalmarkt": 5, "VersicherungReise": 4, "Zivilprozess": 7, "Urheberrecht": 7, "Gewaltschutz": 6, "Strafprozess": 6, "Schoeffen": 6, "Erwachsenenschutz": 1, "Familie": 1, "KinderbetreuungsgeldAllaussagen": 1, "Gesellschaften": 5, "Gewerbe": 5, "GmbH": 5, "GmbHGruendung": 5, "GleichbehandlungRahmen": 2, "Digitales": 7, "Landesverfassungen": 7, "Freiheit": 7, "FairesVerfahren": 7, "Meinung": 7, "VersammlungUndVerein": 7, "WohnungUndGeheimnis": 7, "FamilieUndEhe": 7, "GlaubeUndBildung": 7, "Kopftuchverbot": 7, "Minderheitenrechte": 7, "EigentumErwerbFreizuegigkeit": 7, "Campingplatz": 3, "CampingplatzWeitere": 3, "CampingplatzVerfahren": 3, "SammlungenPflichten": 6, "LandesAbfall": 4, "CampingplatzKtnNoe": 3, "CampingplatzBgld": 3,  # AustrianLawLean/Fragen/LandesAbfall.lean (Landesrecht: Abfallwirtschaft)
     "JugendschutzLaender": 2, "JugendschutzAusgehzeiten": 2, "OoeJugendschutzAllaussagen": 2, "Kleingartengesetz": 3, "ElternKindPass": 1, "KinderbildungEinrichtung": 2, "SozialhilfeLaender": 2, "SozialhilfeLaender3": 2, "SozialhilfeAnsprueche": 2, "KinderbildungAusnahmen": 2, "KinderbetreuungVorarlberg": 2, "MindestsicherungTirol": 2, "WohnbaufoerderungVier": 3, "Kinderzuschlag": 2, "Altersteilzeitgeld": 2, "PraemienAllaussagen": 5, "Lebensalter": 1, "VersicherungBeendigung": 4, "JugendschutzGrenzminute": 2, "Verkehrsrecht": 6, "AuslegungWortlaut": 7, "WohnbauBestand": 3, "SchlechtwetterVerfahren": 2, "WohnbaufoerderungSalzburg": 3,
    "WohnbauAusnahmen": 3,  # AustrianLawLean/Fragen/WohnbauAusnahmen.lean
    "VereinsbetriebUndSteuervertretung": 5,  # AustrianLawLean/Fragen/VereinsbetriebUndSteuervertretung.lean
    "DraussenUebersicht": 3,  # AustrianLawLean/Fragen/DraussenUebersicht.lean (wie Nachbarn)
    "SozialhilfeOberoesterreich": 2,  # AustrianLawLean/Fragen/SozialhilfeOberoesterreich.lean
    "SozialhilfeNiederoesterreich": 2,  # AustrianLawLean/Fragen/SozialhilfeNiederoesterreich.lean
    "JugendschutzUebersicht": 2,  # AustrianLawLean/Fragen/JugendschutzUebersicht.lean
    "EuropawahlWahltag": 7,  # AustrianLawLean/Fragen/EuropawahlWahltag.lean
    "HeimarbeitTarife": 2,  # AustrianLawLean/Fragen/HeimarbeitTarife.lean
    "KleingartenAnlagen": 3,  # AustrianLawLean/Fragen/KleingartenAnlagen.lean
    "Gesellschafterdarlehen": 5,  # AustrianLawLean/Fragen/Gesellschafterdarlehen.lean
    "Gesellschafterausschluss": 5,  # AustrianLawLean/Fragen/Gesellschafterausschluss.lean
    "Abgabenhaftung": 5,  # AustrianLawLean/Fragen/Abgabenhaftung.lean (BAO §§ 6 bis 41a: Haftung, Wohnsitz, Gemeinnützigkeit)
    "Umgruendung": 5, "Spaltung": 5, "Patientenrechte": 1, "Fremdenpolizei": 7, "Dienstnehmerhaftung": 2, "Unterbringung": 1, "Arzneimittel": 1, "Grundrechte": 7, "Immobiliengesellschaft": 5, "Privatstiftung": 5, "Insolvenz": 5, "Krankenstand": 2, "Miete": 3, "Betriebsrat": 2, "Betriebsratsschutz": 2, "Kuendigungsverfahren": 2, "Betriebsratswahl": 2, "Betriebsvereinbarung": 2, "Sterbeverfuegung": 1, "Gemeindewahl": 7,
    "KleingartenAufkuendigung": 3,  # AustrianLawLean/Fragen/KleingartenAufkuendigung.lean
    "Firmenkrise": 5,  # AustrianLawLean/Fragen/Firmenkrise.lean
    "VersicherungFeuer": 4,  # AustrianLawLean/Fragen/VersicherungFeuer.lean
    "VersicherungPraemie": 4,  # AustrianLawLean/Fragen/VersicherungPraemie.lean
    "VersicherungHaftpflichtRechtsschutz": 4,  # AustrianLawLean/Fragen/VersicherungHaftpflichtRechtsschutz.lean
    "VersicherungSchaden": 4,  # AustrianLawLean/Fragen/VersicherungSchaden.lean
    "VersicherungTierTransport": 4,  # AustrianLawLean/Fragen/VersicherungTierTransport.lean
    "Versicherungsvertrag": 4,  # AustrianLawLean/Fragen/Versicherungsvertrag.lean
    "Schifffahrt": 6,  # AustrianLawLean/Fragen/Schifffahrt.lean
    "Behindertengremien": 2,  # AustrianLawLean/Fragen/Behindertengremien.lean
    "Genossenschaften": 5,  # AustrianLawLean/Fragen/Genossenschaften.lean
    "OoeUferschutz": 4, "Nachbarn": 3, "Fahrgastrechte": 4, "WasserWald": 4, "Abfall": 4, "Raumordnung": 3, "Schadenersatz": 4, "Schulden": 4, "Schule": 2, "Sozialbeitraege": 2, "Bauernbeitraege": 2, "Arbeitslosenversicherung": 2, "AltersteilzeitUebergang": 2, "KontrollmeldungAllaussagen": 2, "KrankenversicherungLeistungsbezugAllaussagen": 2, "LeistungshoeheAllaussagen": 2, "NotstandshilfeAllaussagen": 2, "PensionsleistungenAllaussagen": 2, "PflegekarenzVersicherung": 2, "RueckforderungAllaussagen": 2, "Kammerumlagen": 5, "Sozialversicherung": 2, "Studium": 2, "PaedagogischeHochschule": 2, "Integration": 7, "FischereiSteiermark": 4, "FreieBerufeZugang": 5, "Fachhochschule": 2, "FHGOrganisation": 2, "Schischulen": 2, "OehBeitrag": 2, "Schuelerbeihilfe": 2, "SchuelerbeihilfeBezuege": 2, "SchuelerbeihilfeVerfahren": 2, "Berufsreifepruefung": 2, "BerufsreifepruefungAnerkennung": 2, "Zeitkarte": 4, "BauenGrenzen": 3, "Gesundheitsberufe": 1, "GesundheitsberufePflichten": 1, "ErstattungGesamt": 2, "MietAltvertraege": 3,
    "StrassenPflichten": 3,  # AustrianLawLean/Fragen/StrassenPflichten.lean (Anrainerpflichten, Maut, Enteignungsverfahren)
    "Psychologenberuf": 1,  # AustrianLawLean/Fragen/Psychologenberuf.lean
    "PsychotherapieAusbildung": 1,
    "MtdBerufsausuebung": 1,  # AustrianLawLean/Fragen/MtdBerufsausuebung.lean
    "BerufsreifepruefungLehrgang": 2,  # AustrianLawLean/Fragen/BerufsreifepruefungLehrgang.lean
    "FSVGPensionsfonds": 2,  # AustrianLawLean/Fragen/FSVGPensionsfonds.lean
    "TirMindestsicherungVerfahren": 2,  # AustrianLawLean/Fragen/TirMindestsicherungVerfahren.lean
    "Unternehmenssteuern": 5, "Erdgasabgabe": 5, "KommunalsteuerAllaussagen": 5, "Unternehmensabgaben": 5, "Bundesgebuehren": 5, "Tourismusabgaben": 5, "Landesabgabenuebersicht": 5, "Vergnuegungssteuer": 5, "Abfallgebuehren": 5, "Kohleabgabe": 5, "Gemeindeabgaben1": 5, "Gemeindeabgaben2": 5, "Gebuehrengruende": 5, "Gemeindegrundabgabe": 5, "Landesabgaben1": 5, "Landesabgaben2": 5, "Sonderabgaben": 5, "Windkraftabgabe": 5, "Naturabgaben": 5, "Verwaltungsabgaben": 5, "Jagdabgaben": 5, "Landesumlagen": 5, "Abschluss1": 5, "Abschluss2": 5, "Verwaltungsverfahren": 6, "Wohnungseigentum": 3, "Wohnungskauf": 3, "LandarbeitsG": 2, "Urlaubskarenz": 2, "Personenstand": 1, "Schulorganisation": 2, "Schulversuche": 2, "Lebensmittel": 4, "Lehrerdienstrecht": 2, "Pensionskasse": 2, "Nationalrat": 7, "Freiberufler": 2, "FsvgBeitragAllaussagen": 2, "Abgabenexekution": 5, "Eisenbahn": 6, "PensionskasseErtrag": 2, "EisenbahnkreuzungAllgemein": 6, "Paketsteuer": 5, "Umweltinformation": 7,
    "Verwaltungsstrafe": 6,  # AustrianLawLean/Fragen/Verwaltungsstrafe.lean
    "Kurabgabe": 5,  # AustrianLawLean/Fragen/Kurabgabe.lean
    "Unfall": 6, "Fahrregeln": 6, "Parken": 6, "HaltenParkenAllgemein": 6, "Lenkberechtigung": 6, "Vormerkungen": 6, "FuehrerscheinKlassen": 6, "Fahrpruefung": 6, "Geschwindigkeit": 6, "Gleichheit": 7,
    "Pflichten": 4, "FischereiLaender": 4, "FischereiVertiefung": 4, "FischereiReviere": 4, "Baumschutz": 3, "Wohnbaufoerderung": 3, "WohnbaufoerderungLaender": 3, "Grundverkehr4": 3, "GrundverkehrVerfahren": 3, "Wetten": 6, "Bausparen": 4, "JagdLaender": 4, "Bestattung": 1, "BestattungLaender": 1, "BestattungRest": 1, "VerwaltungspraxisWohnung": 5, "VerwaltungspraxisWertpapiere": 5, "VerwaltungspraxisWegzug": 5,
    "WettenBewilligung": 6,  # AustrianLawLean/Fragen/WettenBewilligung.lean
    "BestattungUebersicht": 1,  # AustrianLawLean/Fragen/BestattungUebersicht.lean
    "BestattungGrabStrafen": 1,  # AustrianLawLean/Fragen/BestattungGrabStrafen.lean
    "BestattungGrabStmkKtn": 1,  # AustrianLawLean/Fragen/BestattungGrabStmkKtn.lean
    "StudentenheimEntgelt": 3,  # AustrianLawLean/Fragen/StudentenheimEntgelt.lean
    "LandesParteienfoerderungAusbau": 7,  # AustrianLawLean/Fragen/LandesParteienfoerderungAusbau.lean
    "WildschadenWest": 4,  # AustrianLawLean/Fragen/WildschadenWest.lean
    "BausparkassenAufsicht": 4,  # AustrianLawLean/Fragen/BausparkassenAufsicht.lean
    "WildschadenSbgKtnWien": 4,  # AustrianLawLean/Fragen/WildschadenSbgKtnWien.lean
    "Jagdpacht": 4,  # AustrianLawLean/Fragen/Jagdpacht.lean
    "StrafregisterAuskunft": 6,  # AustrianLawLean/Fragen/StrafregisterAuskunft.lean
    "WaldBegriff": 4, "WaldFlaechen": 4, "DienstgeberabgabeAllgemein": 5, "NationalratAnfragen": 7, "NationalratAblauf": 7, "Kriegsopfer": 2, "KriegsopferHinterbliebene": 2, "KriegsopferVerfahren": 2, "Heimopfer": 2, "HeimopferVerfahren": 2,
    "Buschenschank": 5,  # AustrianLawLean/Fragen/Buschenschank.lean
    "BuschenschankBetrieb": 5,  # AustrianLawLean/Fragen/BuschenschankBetrieb.lean
    "Landespolizeistrafrecht": 6,  # AustrianLawLean/Fragen/Landespolizeistrafrecht.lean
    "PolizeistrafTatbestaende": 6,  # AustrianLawLean/Fragen/PolizeistrafTatbestaende.lean
    "Strassen": 3,  # AustrianLawLean/Fragen/Strassen.lean (Bauen neben Landesstraßen)
    "StrassenRest": 3,  # AustrianLawLean/Fragen/StrassenRest.lean (Bauen neben Landesstraßen, vier weitere Länder)
    "StrassenAnrainerOst": 3,  # AustrianLawLean/Fragen/StrassenAnrainerOst.lean (Nachbarn an Straßen in drei Ländern)
    "StrassenEnteignung": 3,  # AustrianLawLean/Fragen/StrassenEnteignung.lean (Enteignung für Landesstraßen)
    "StrassenKtnVbg": 3,  # AustrianLawLean/Fragen/StrassenKtnVbg.lean (Straßen in Kärnten und Vorarlberg)
    "Heime": 2,  # AustrianLawLean/Fragen/Heime.lean (Landes-Heimrecht: Anzeigen, Fristen, Anwendungsbereich)
    "HeimeVertiefung": 2,  # AustrianLawLean/Fragen/HeimeVertiefung.lean (wie Heime)
    # Wiener Garagengesetz (Stellplätze, Ladepunkte, Aufstiegshilfe): wie Parken
    "Garagen": 6,
    "GaragenUmfang": 6,
    "GaragenTechnik": 6,
    "Flurverfassung": 2,  # AustrianLawLean/Fragen/Flurverfassung.lean (Landesrecht: Flurverfassung, Zusammenlegung und Agrargemeinschaften)
    "FlurverfassungAbfindung": 2,  # AustrianLawLean/Fragen/FlurverfassungAbfindung.lean (Landesrecht: Abfindung in der Zusammenlegung)
    "Schuelervertretung": 2,  # AustrianLawLean/Fragen/Schuelervertretung.lean (wie Schulrecht)
    "SchulNebengesetze": 2,  # AustrianLawLean/Fragen/SchulNebengesetze.lean (Schülervertretung, Schulen für Berufstätige; wie Kindergarten)
    "NOeLandesbedienstete": 2,  # AustrianLawLean/Fragen/NOeLandesbedienstete.lean (wie Vertragsbedienstete)
    "ZivildienstBezuege": 7,  # AustrianLawLean/Fragen/ZivildienstBezuege.lean
    "FamilienzeitbonusPersonen": 1,  # AustrianLawLean/Fragen/FamilienzeitbonusPersonen.lean
    "SteuererklaerungUndBetriebspruefung": 5,  # AustrianLawLean/Fragen/SteuererklaerungUndBetriebspruefung.lean
}


def slugify(text: str) -> str:
    t = text.lower()
    for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
        t = t.replace(a, b)
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


def fragen_seiten(hat_docs: bool) -> list[dict]:
    """Unterseiten für die Fragen: eine je Datei in AustrianLawLean/Fragen/ und eine je Abschnitt von
    Fragen.lean. Einträge wie bei `sammlung_eintraege`, dazu `gruppe`."""
    seiten: dict[str, dict] = {}

    def seite_fuer(schluessel: str, titel: str) -> dict:
        if schluessel not in seiten:
            seiten[schluessel] = {"titel": titel, "teile": [], "abschnitte": [], "anzahl": 0, "quellen": [], "fragen": [],
                                  "gruppe": FRAGEN_GRUPPE.get(schluessel, 10**6)}
        return seiten[schluessel]

    for datei in sorted((ROOT / "AustrianLawLean" / "Fragen").glob("*.lean")):
        kopf = re.search(r"^# (?:Fragen:\s*)?(.+)$", datei.read_text(encoding="utf-8"), re.M)
        e = seite_fuer(datei.stem, kopf.group(1).strip() if kopf else datei.stem)
        e["quellen"].append(datei)
        for a in fragen_abschnitte(hat_docs, datei, basis="../"):
            e["teile"].append((f"<h2>{html.escape(a['titel'])}</h2>\n" if a["titel"] else "") + a["html"])
            e["anzahl"] += a["anzahl"]
            e["fragen"] += a["fragen"]
            if a["titel"]:
                e["abschnitte"].append(a["titel"])
    haupt = ROOT / "AustrianLawLean" / "Fragen.lean"
    for a in fragen_abschnitte(hat_docs, haupt, basis="../"):
        titel = a["titel"] or "Weitere Fragen"
        e = seite_fuer(FRAGEN_ZU_DATEI.get(titel, titel), titel)
        if haupt not in e["quellen"]:
            e["quellen"].append(haupt)
        e["teile"].append(f"<h2>{html.escape(titel)}</h2>\n" + a["html"])
        e["anzahl"] += a["anzahl"]
        e["fragen"] += a["fragen"]
        e["abschnitte"].append(titel)

    eintraege = []
    for e in seiten.values():
        slug = slugify(e["titel"])
        rel_url = f"fragen/{slug}.html"
        quellen = ", ".join(f'<a href="{REPO}/blob/main/{q.relative_to(ROOT).as_posix()}">'
                            f'{q.stem}</a>' for q in e["quellen"])
        zurueck = '<p class="quelle"><a href="../fragen.html">← Alle Fragen</a></p>\n\n'
        md = (zurueck + f"# Fragen: {e['titel']}\n\n"
              "Jede Antwort ist mit Lean geprüft, aber keine Rechtsauskunft.\n\n"
              f'<div class="fall-fragen">\n' + "\n".join(e["teile"]) + "\n"
              f'<p class="quelle">Lean-Code: {quellen}</p>\n</div>\n\n' + zurueck)
        themen = " · ".join(t for t in e["abschnitte"] if t != e["titel"])
        kurz = (f"{e['anzahl']} Fragen" if e["anzahl"] != 1 else "1 Frage") + (f": {themen}" if themen else "")
        eintraege.append({"sort_key": (e["gruppe"], 0, e["titel"]), "titel": e["titel"], "kurz": kurz,
                          "rel_url": rel_url, "md": md, "fragen": e["fragen"],
                          "quellen_dateien": [q.relative_to(ROOT).as_posix() for q in e["quellen"]]})
    return sorted(eintraege, key=lambda x: x["sort_key"])


# Während eine Seite entsteht, sammelt diese Liste ihre Einschübe: Erzeuger von Tabellen, Karten und Blöcken aus Daten schreiben
# eine Marke in den Text (`einschub`), `einschub_teile` setzt die Seite daraus zusammen (Teile für `web/src/pages/[...pfad].astro`).
EINSCHUEBE: list[dict] | None = None


def einschub(daten: dict) -> str:
    """Merkt `daten` (`{"tabelle": …}`, `{"karten": …}` oder ein Block) als Einschub der Seite, die gerade entsteht, und gibt die
    Marke zurück. Außerhalb einer Seite (dort wird nur die Liste der Unterseiten gebraucht) wird nichts gemerkt."""
    if EINSCHUEBE is None:
        return ""
    EINSCHUEBE.append(daten)
    return f'\n<div data-einschub="{len(EINSCHUEBE) - 1}"></div>\n'


def uebersicht_karten(eintraege: list[dict]) -> str:
    """Übersichtskarten (`web/src/components/Karten.astro`) zu Unterseiten."""
    return einschub({"karten": {"eintraege": [{"href": e["rel_url"], "titel": e.get("karte_titel", e["titel"]), "kurz": e["kurz"]}
                                              for e in eintraege]}})


def kursiv(text: str) -> str:
    """Text einer Frage oder Antwort als HTML; `**Wort**` wird fett, `*Wort*` kursiv."""
    t = re.sub(r"\*\*([^*]+?)\*\*", r"<b>\1</b>", html.escape(text))
    return re.sub(r"\*(\w[^*]*?)\*", r"<i>\1</i>", t)


# --- Steuern und Abgaben: Daten in site/steuern.json -------------------------------------------------

# Feste Liste der Gruppen (Reihenfolge der Seite); `verify/check_sources.sh` (Regel 6) prüft dieselbe Liste.
STEUER_GRUPPEN = [
    "Steuern vom Einkommen und Ertrag",
    "Steuern vom Umsatz, Verkehr und Vermögen",
    "Verbrauchsteuern und Umweltabgaben",
    "Zölle",
    "Gebühren, Verwaltungsabgaben und Beiträge des Bundes",
    "Sozialversicherungsbeiträge und Lohnnebenkosten",
    "Kammerumlagen und Pflichtbeiträge",
    "Landesabgaben",
    "Gemeindeabgaben",
    "Abgeschaffte Abgaben",
]
STEUER_ABGESCHAFT = STEUER_GRUPPEN[-1]
# Gruppen, in denen jede Zeile ein Pflichtfeld `land` hat (ein Land oder "Bundesweit"); `verify/check_sources.sh` prüft
# Gruppen und Länder gegen diese Listen.
STEUER_LAND_GRUPPEN = ["Landesabgaben", "Gemeindeabgaben"]
STEUER_LAENDER = ["Bundesweit", "Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg",
                  "Steiermark", "Tirol", "Vorarlberg", "Wien"]


def steuern_laden() -> list[dict]:
    return json.loads((ROOT / "site" / "steuern.json").read_text(encoding="utf-8"))


def steuern_zahlen(zeilen: list[dict]) -> tuple[int, int, int]:
    """(alle Zeilen, davon abgeschaffte, davon im Modell)."""
    return (len(zeilen), sum(1 for z in zeilen if z["gruppe"] == STEUER_ABGESCHAFT),
            sum(1 for z in zeilen if z["module"]))


def steuern_kennzahl_text(zeilen: list[dict]) -> str:
    alle, abgeschafft, modelliert = steuern_zahlen(zeilen)
    return (f"{alle} Steuern, Abgaben und Gebühren mit Rechtsgrundlage (davon {abgeschafft} abgeschafft); "
            f"modelliert: {modelliert} von {alle}")


def steuern_kennzahl(zeilen: list[dict]) -> str:
    alle, abgeschafft, modelliert = steuern_zahlen(zeilen)
    land = sum(1 for z in zeilen if z["gruppe"] in STEUER_LAND_GRUPPEN)
    bund = sum(1 for z in zeilen if z["gruppe"] in STEUER_LAND_GRUPPEN and z["land"] == "Bundesweit")
    daten = {"steuernKennzahl": {"alle": alle, "abgeschafft": abgeschafft, "land": land, "bund": bund, "modelliert": modelliert}}
    return einschub(daten)


def steuern_uebersicht(zeilen: list[dict]) -> str:
    teile = ["| Gruppe | Einträge | davon im Modell |", "|---|---|---|"]
    for gruppe in STEUER_GRUPPEN:
        drin = [z for z in zeilen if z["gruppe"] == gruppe]
        if drin:
            url = f"steuern/{slugify(gruppe)}.html"
            teile.append(f"| [{gruppe}]({url}) | {len(drin)} | {sum(1 for z in drin if z['module'])} |")
    alle, _, modelliert = steuern_zahlen(zeilen)
    teile.append(f"| **Zusammen** | **{alle}** | **{modelliert}** |")
    return md_tabelle_einschub("\n".join(teile))


def steuern_laender(zeilen: list[dict]) -> str:
    """Landes- und Gemeindeabgaben je Land (Tabelle für `steuern.md`)."""
    url_la = f"steuern/{slugify('Landesabgaben')}.html"
    url_ge = f"steuern/{slugify('Gemeindeabgaben')}.html"
    teile = [f"| Land | [Landesabgaben]({url_la}) | [Gemeindeabgaben]({url_ge}) | Zusammen |", "|---|---|---|---|"]
    summen = [0, 0]
    for land in STEUER_LAENDER:
        la = sum(1 for z in zeilen if z.get("land") == land and z["gruppe"] == "Landesabgaben")
        ge = sum(1 for z in zeilen if z.get("land") == land and z["gruppe"] == "Gemeindeabgaben")
        summen[0] += la
        summen[1] += ge
        la_cell = f"[{la}]({url_la}#{slugify(land)})" if la else "0"
        ge_cell = f"[{ge}]({url_ge}#{slugify(land)})" if ge else "0"
        teile.append(f"| {land} | {la_cell} | {ge_cell} | {la + ge} |")
    teile.append(f"| **Zusammen** | **{summen[0]}** | **{summen[1]}** | **{sum(summen)}** |")
    return md_tabelle_einschub("\n".join(teile))


def satz_teilen(text: str, grenze: int = 60) -> tuple[str, str | None]:
    """Teilt eine lange Satz-/Betragsangabe in Vorschau (rund zwei Zeilen) und Rest; kurze bleiben ganz."""
    if len(text) <= grenze:
        return text, None
    schnitt = max(text.rfind(" ", 30, grenze), text.rfind(";", 30, grenze), text.rfind(",", 30, grenze))
    if schnitt < 30:
        schnitt = grenze
    return text[:schnitt].rstrip(" ,;:"), text[schnitt:].lstrip()


def kuerze_satz(text: str, grenze: int = 60) -> str:
    """Zeigt bei langen Satz-/Betragsangaben nur ~2 Zeilen Vorschau und klappt den Rest per „mehr …“ auf."""
    e = html.escape
    if not text:
        return '<span class="leer">nicht angegeben</span>'
    kurz, rest = satz_teilen(text, grenze)
    if rest is None:
        return e(kurz)
    return (f'{e(kurz)} …'
            f'<details class="satz-mehr"><summary>mehr …</summary><p>{e(rest)}</p></details>')


def steuern_tabelle(drin: list[dict], modul_seiten: dict[str, str]) -> str:
    """Eine Tabelle: Name (mit „auch genannt“), Rechtsgrundlage, Satz, Erhebung, im Modell.
    Auf schmalen Bildschirmen stapelt `style.css` die Zellen (die Beschriftung steht dort je Spalte)."""
    e = html.escape
    reihen = []
    for z in sorted(drin, key=lambda x: x["name"]):
        grundlage = "<br>".join(
            f'<a class="ris" href="{e(g["url"])}">{e(g["kurz"])} {e(g["norm"])}</a>' for g in z["grundlage"])
        satz = kuerze_satz(z["satz"])
        erhebung = e(z["erhebung"]) if z["erhebung"] else '<span class="leer">nicht angegeben</span>'
        if z["module"]:
            links = []
            for m in z["module"]:
                datei = m.removeprefix("AustrianLawLean/")
                ziel = modul_seiten.get(datei, f"{REPO}/blob/main/{m}")
                links.append(f'<a href="{e(ziel)}">{e(datei.removesuffix(".lean"))}</a>')
            modell = "<br>".join(links)
            if z["satzname"]:
                modell += f'<br><span class="satzname">Definition oder Satz: <code>{e(z["satzname"])}</code></span>'
        else:
            modell = '<span class="leer">nicht modelliert</span>'
        im_modell = "modelliert" if z["module"] else "nicht modelliert"   # Auswahlfilter der Spalte (web/src/scripts/tabelle.ts)
        auch = ""
        belege = ""
        if z.get("volksmund"):
            namen = ", ".join(f"„{e(n)}“" for n in z["volksmund"])
            auch = f'<span class="volksmund">auch genannt (im Sprachgebrauch): {namen}</span>'
            belege = ("<p class=\"quelle\">Beleg für den Namen im Sprachgebrauch: "
                      + "; ".join(e(q) for q in z["volksmund_quelle"]) + "</p>")
        detail = (f'<details><summary>Anmerkung und Quelle</summary>'
                  f'{"<p>" + e(z["anmerkung"]) + "</p>" if z["anmerkung"] else ""}'
                  f'{belege}'
                  f'<p class="quelle">Quelle: {e(z["quelle"])}</p></details>')
        reihen.append(
            f'<tr><td><b>{e(z["name"])}</b>{auch}{detail}</td>'
            f'<td>{grundlage}</td>'
            f'<td>{satz}</td>'
            f'<td>{erhebung}</td>'
            f'<td data-wahl="{im_modell}">{modell}</td></tr>')
    return (STEUERN_KOPF + "".join(reihen) + "</tbody></table>\n")  # den Rahmen `table-wrap` setzt md_zu_html


# Kopf der Steuertabellen: sortier- und filterbar (web/src/scripts/tabelle.ts, AGENTS.md 3c); dasselbe in web/src/pages/steuern/[gruppe].astro
STEUERN_KOPF = ('<table class="steuern sortierbar"><thead><tr><th data-filter="text">Name</th><th data-filter="text">Rechtsgrundlage</th>'
                '<th data-filter="text">Satz oder Betrag</th><th data-filter="text">Erhebung und Ertrag</th>'
                '<th data-filter="wahl">Im Modell</th></tr></thead><tbody>')


def ris_text(text: str, davor: str = " ") -> str:
    """Freitext als HTML mit Links auf Dokumentnummern des RIS, wie ihn `ris_links` im Fluss der Seite setzt (`davor`: das
    Zeichen vor dem Text im alten HTML, es entscheidet, ob eine Nummer am Anfang verlinkt wird)."""
    return ris_links(davor + html.escape(text))[len(davor):]


def steuer_zeile_daten(z: dict, modul_seiten: dict[str, str], pfad: str) -> dict:
    """Eine Zeile der Steuertabelle als Daten für Astro (konzepte/astro-umstieg.md, U3). Freitext kommt als HTML mit RIS-Links,
    der Name aus `satzname` mit dem Ziel in der API, aufgelöst wie im HTML (`api_links` über dieselbe Zeile)."""
    if RIS_NR.search(z["name"]):
        raise SystemExit(f"FEHLER (Steuern): Dokumentnummer im Namen {z['name']!r}; der Bau mit Astro verlinkt sie dort nicht")
    satzname = None
    if z["module"] and z["satzname"]:
        zeile = api_links(steuern_tabelle([z], modul_seiten), "", pfad)
        m = re.search(r'<a class="apiref" href="([^"]+)"><code>' + re.escape(html.escape(z["satzname"])) + "</code>", zeile)
        satzname = {"name": z["satzname"], "href": html.unescape(m.group(1)) if m else None}
    kurz, rest = satz_teilen(z["satz"]) if z["satz"] else ("", None)
    return {
        "name": z["name"], "volksmund": z.get("volksmund") or [],
        "belege": "; ".join(ris_text(q, " ") for q in z["volksmund_quelle"]) if z.get("volksmund") else None,
        "anmerkung": ris_text(z["anmerkung"], ">") if z["anmerkung"] else None,
        "quelle": ris_text(z["quelle"], " "),
        "grundlage": [{"href": g["url"], "text": f'{g["kurz"]} {g["norm"]}'} for g in z["grundlage"]],
        "satz": {"kurz": ris_text(kurz, ">"), "rest": ris_text(rest, ">") if rest is not None else None} if z["satz"] else None,
        "erhebung": ris_text(z["erhebung"], ">") if z["erhebung"] else None,
        "module": [{"name": m.removeprefix("AustrianLawLean/").removesuffix(".lean"),
                    "href": modul_seiten.get(m.removeprefix("AustrianLawLean/"), f"{REPO}/blob/main/{m}")} for m in z["module"]],
        "satzname": satzname,
    }


def steuern_daten(zeilen: list[dict], modul_seiten: dict[str, str]) -> list[dict]:
    """Die Seiten `steuern/<gruppe>.html` als Daten (wie `steuern_seiten`)."""
    seiten = []
    for gruppe in STEUER_GRUPPEN:
        drin = [z for z in zeilen if z["gruppe"] == gruppe]
        if not drin:
            continue
        pfad = f"steuern/{slugify(gruppe)}.html"
        def abschnitt(zs: list[dict], land: str | None) -> dict:
            return {"anker": slugify(land) if land else None,
                    "kopf": ("Bundesweit, Bundesgesetze" if land == "Bundesweit" else land) if land else None,
                    "zeilen": [steuer_zeile_daten(z, modul_seiten, pfad) for z in sorted(zs, key=lambda x: x["name"])]}
        if gruppe in STEUER_LAND_GRUPPEN:
            abschnitte = [abschnitt([z for z in drin if z["land"] == land], land) for land in STEUER_LAENDER
                          if any(z["land"] == land for z in drin)]
        else:
            abschnitte = [abschnitt(drin, None)]
        seiten.append({"id": slugify(gruppe), "pfad": pfad, "gruppe": gruppe, "n": len(drin),
                       "modelliert": sum(1 for z in drin if z["module"]), "abschnitte": abschnitte})
    return seiten


# --- Gerüst ----------------------------------------------------------------------------------------


def menue(hat_docs: bool, hat_leanviz: bool) -> list[tuple[str, str, list[tuple[str, list[tuple]]]]]:
    """`MENUE` ohne die Seiten, die in diesem Bau fehlen (API-Dokumentation, Deklarationskarte)."""
    def da(ziel: str) -> bool:
        return (hat_docs or not ziel.startswith("docs/")) and (hat_leanviz or not ziel.startswith("leanviz/"))
    return [(g, satz, [(titel, [e for e in eintraege if da(e[0])]) for titel, eintraege in abschnitte]) for g, satz, abschnitte in MENUE]


def menue_pruefen() -> None:
    """Jede Hauptseite steht genau einmal im Menü (außer der Startseite, dorthin führt das Logo)."""
    ziele = [e[0] for _, e in menue_eintraege()]
    unter = [z for _, e in menue_eintraege() for z, *_ in (e[3] if len(e) > 3 else [])]
    for z in {z for z in unter if unter.count(z) > 1}:
        raise SystemExit(f"FEHLER: {z} steht mehrfach in einem Untermenü von MENUE (site/build.py)")
    for _, ausgabe, *_ in [*SEITEN, *LESER_SEITEN]:
        if ausgabe != "index.html" and ziele.count(ausgabe) != 1:
            raise SystemExit(f"FEHLER: {ausgabe} steht {ziele.count(ausgabe)}-mal in MENUE (site/build.py), erwartet: genau einmal")


def einstieg(hat_docs: bool, hat_leanviz: bool) -> str:
    """Die Übersicht der Startseite: je Gruppe des Menüs ein Abschnitt mit ihren Seiten. „Alltag“ hat viele Seiten: Dort stehen
    unter Zwischentiteln nur die Namen (Klasse `kompakt`), die Sätze dazu auf `uebersichten.html`."""
    def gruppe(g: str, satz: str, abschnitte: list) -> str:
        kompakt = sum(len(e) for _, e in abschnitte) > 12
        teile = "".join(
            "<div>" + (f"<h3>{titel}</h3>" if titel else "") + "<ul>"
            + "".join(f'<li><a href="{z}">{n}</a>{"" if kompakt else f" <span>{kurz}</span>"}</li>' for z, n, kurz, *_ in eintraege)
            + "</ul></div>" for titel, eintraege in abschnitte)
        return f'<section{" class=" + chr(34) + "kompakt" + chr(34) if kompakt else ""}><h2>{g}</h2><p>{satz}</p><div class="abschnitte">{teile}</div></section>'
    gruppen = menue(hat_docs, hat_leanviz)
    return '<div class="wege">' + "".join(gruppe(*g) for g in gruppen) + "</div>"


# Zählung der bewiesenen Sätze: dieselbe wie in tools/paper_zahlen.py (auch `private theorem` und `@[simp] theorem`),
# damit Startseite, die Seite „Was Lean hier beweist“ und das Paper dieselbe Zahl nennen.
SATZ_RE = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected)\s+)*(?:theorem|lemma)\s", re.M)


@functools.cache
def _lean_module_und_saetze() -> tuple[int, int]:
    """(Zahl der Lean-Module, Zahl der bewiesenen Sätze): `kennzahlen` wird für jede Seite mit der Kennzahl gerufen (je Lauf 24-mal),
    die rund 3 000 Dateien müssen dafür nur einmal gelesen werden."""
    lean_dateien = list((ROOT / "AustrianLawLean").rglob("*.lean"))
    return len(lean_dateien), sum(len(SATZ_RE.findall(f.read_text(encoding="utf-8"))) for f in lean_dateien)


@functools.cache
def _gesetze_zahl() -> int:
    return len({(n.get("land"), n["kurz"]) for n in stand_normen()})


# --- Körperschaften und Gesellschaften: Daten in site/koerperschaften.json ----------------------------

def koerper_menge(zeilen: list[dict]) -> str:
    vor = "mindestens " if koerper_ist_mindestens(zeilen) else ""
    return vor + koerper_zahl(koerper_summen(zeilen)[1])


def koerper_uebersicht(zeilen: list[dict]) -> str:
    reihen = []
    for gruppe in KOERPER_GRUPPEN:
        drin = [z for z in zeilen if z["gruppe"] == gruppe]
        arten, _, ohne = koerper_summen(drin)
        reihen.append(f'<tr><td><a href="#{toc_slugify(gruppe, "-")}">{html.escape(gruppe)}</a></td><td>{arten}</td>'
                      f'<td>{koerper_menge(drin)}</td><td>{ohne}</td></tr>')
    arten, _, ohne = koerper_summen(zeilen)
    reihen.append(f'<tr><td><b>Zusammen</b></td><td><b>{arten}</b></td><td><b>{koerper_menge(zeilen)}</b></td>'
                  f'<td><b>{ohne}</b></td></tr>')
    gemeinden = sum(z["anzahl"] for z in zeilen if z["typ"] == "Gemeinden")
    return ('<table class="koerperschaften-summen"><thead><tr><th>Gruppe</th><th>Arten</th><th>Gezählte Einrichtungen</th>'
            '<th>Arten ohne Zahl</th></tr></thead><tbody>' + "".join(reihen) + "</tbody></table>\n\n"
            f"Von den gezählten Einrichtungen sind {koerper_zahl(gemeinden)} Gemeinden. „Mindestens“ heißt: Es kann mehr "
            "geben, als wir gefunden haben.")


def koerper_fundstelle(x: dict) -> str:
    e = html.escape
    ort = "" if x["land"] == "Bund" else f' ({e(x["land"])})'
    return f'<a class="ris" href="{e(ris_url(x["dok"]))}">{e(x["gesetz"])} {e(x["paragraph"])}</a>{ort}'


def koerper_tabelle(drin: list[dict], z_links: dict) -> str:
    """Typ | Anzahl | Gesetz | Webseite; Namen, Wortlaut und Quelle der Zahl zum Aufklappen."""
    e = html.escape
    reihen = []
    for z in drin:
        namen = ""
        if z["namen"]:
            web_je = z.get("namen_web") or {}
            namen = ("<details><summary>Namen</summary><ul>"
                     + "".join(f'<li><a href="{e(web_je[n])}">{e(n)}</a></li>' if n in web_je else f"<li>{e(n)}</li>"
                               for n in z["namen"]) + "</ul></details>")
        quelle = e(z["anzahl_quelle"])
        if z["anzahl_url"]:
            quelle = f'<a href="{e(z["anzahl_url"])}">{quelle}</a>, abgerufen am {e(koerper_datum(z["stand"]))}'
        anm = f'<p>{e(z["anmerkung"])}</p>' if z["anmerkung"] else ""
        detail = ("<details><summary>Wortlaut</summary>"
                  f'<p>„{e(z["rechtsform"])}“</p>{anm}<p class="quelle">Anzahl: {quelle}</p></details>')
        alle = [z] + z["weitere"]
        if len(alle) <= 3:
            grundlage = "<br>".join(koerper_fundstelle(x) for x in alle)
        else:
            grundlage = (f"{len(alle)} Fundstellen<details><summary>zeigen</summary><ul>"
                         + "".join(f"<li>{koerper_fundstelle(x)}</li>" for x in alle) + "</ul></details>")
        lean, bei_uns = ziele(z, z_links)
        code = [f'<a href="{e(href)}" title="{e(name)}">Lean{f" {i}" if len(lean) > 1 else ""}</a>'
                for i, (href, name) in enumerate(lean, 1)]
        code += [f'<a href="{e(href)}">Gesetz bei uns{f": {e(kurz)}" if len(bei_uns) > 1 else ""}</a>'
                 for href, kurz in bei_uns]
        if code:
            grundlage += f'<div class="code-links">{" · ".join(code)}</div>'
        if z["anzahl"] is None:
            anzahl = '<td data-wert="-1"><span class="leer">nicht erhoben</span></td>'
        else:
            vor = "mindestens " if z.get("mindestens") else ""
            anzahl = f'<td data-wert="{z["anzahl"]}">{vor}{koerper_zahl(z["anzahl"])}</td>'
        web = ""
        if z["webseite"]:
            host = z["webseite"].split("//", 1)[1].rstrip("/").removeprefix("www.")
            web = f'<a href="{e(z["webseite"])}">{e(host)}</a>'
        reihen.append(f'<tr><td><b>{e(z["typ"])}</b>{namen}{detail}</td>{anzahl}<td>{grundlage}</td><td>{web}</td></tr>')
    return ('<table class="koerperschaften sortierbar"><thead><tr><th data-filter="text">Typ</th>'
            '<th data-art="zahl">Anzahl</th><th data-filter="text">Gesetz mit Paragraph</th>'
            '<th data-filter="text">Webseite</th></tr></thead><tbody>' + "".join(reihen) + "</tbody></table>")


def koerper_datum(iso: str) -> str:
    jahr, monat, tag = iso.split("-")
    return f"{int(tag)}. {int(monat)}. {jahr}"


def koerper_listen(zeilen: list[dict]) -> str:
    z_links = zuordnung()
    lean, nur_gesetz, _ = link_zahlen(zeilen, z_links)
    teile = [f"Der Link „Lean“ führt zu unserem Programmcode, der die genannte Bestimmung erfasst. Das gibt es bei "
             f"{koerper_zahl(lean)} von {koerper_zahl(len(zeilen))} Zeilen. „Gesetz bei uns“ steht bei "
             f"{koerper_zahl(nur_gesetz)} weiteren: Dort ist anderes aus dem Gesetz erfasst, nicht diese Bestimmung."]
    for gruppe, satz in KOERPER_GRUPPEN.items():
        teile.append(f"## {gruppe}")
        if satz:
            teile.append(satz)
        drin = [z for z in zeilen if z["gruppe"] == gruppe]
        for abschnitt in dict.fromkeys(z["abschnitt"] for z in drin):
            teile.append(f"### {abschnitt}")
            teile.append(koerper_tabelle([z for z in drin if z["abschnitt"] == abschnitt], z_links))
    return "\n\n".join(teile)


def kennzahlen() -> str:
    normen = stand_normen()   # gleiche Daten wie `stand_gesamt()["normen"]`, nur nicht für jede Seite neu geladen
    module_zahl, saetze = _lean_module_und_saetze()
    praxisfaelle = len(list((ROOT / "AustrianLawLean" / "Praxisfaelle").glob("*.lean")))
    return (
        f"{module_zahl} Lean-Module, {len(normen)} Bestimmungen aus "
        f"{_gesetze_zahl()} Gesetzen und Verordnungen sowie {saetze} bewiesene Sätze, "
        f"darunter {praxisfaelle} Praxisfälle (entschiedene Fälle, im Modell nachgerechnet); in der Übersicht "
        f"[Steuern und Abgaben](steuern.html) stehen {steuern_kennzahl_text(steuern_laden())}"
    )


@functools.cache
def _stand_datum() -> str:
    return stand_gesamt()["stand"]


def rechtsstand() -> str:
    stand = datetime.date.fromisoformat(_stand_datum())
    monate = ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September",
              "Oktober", "November", "Dezember"]
    return f"{stand.day}. {monate[stand.month - 1]} {stand.year}"


def _zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ")


def was_lean_beweist_zahlen(praxisfaelle: list[dict], spannung_liste: list[dict], fehler_liste: list[dict]) -> str:
    """Tabelle für `<!-- WAS_LEAN_BEWEIST_ZAHLEN -->`: Kennzahlen direkt aus den Quellen gezählt."""
    lean_dateien = list((ROOT / "AustrianLawLean").rglob("*.lean"))
    satz_re = SATZ_RE
    beispiel_re = re.compile(r"^\s*example\b", re.M)
    saetze = beispiele = 0
    for f in lean_dateien:
        t = f.read_text(encoding="utf-8")
        saetze += len(satz_re.findall(t))
        beispiele += len(beispiel_re.findall(t))
    stand = stand_gesamt()
    normen = stand.get("normen", [])
    gesetze = {(n.get("land"), n["kurz"]) for n in normen}
    reviews = list((ROOT / "reviews").glob("*.md"))
    zeilen = [
        "| | Anzahl |",
        "|---|---:|",
        f"| Bewiesene Sätze | {_zahl(saetze)} |",
        f"| Nachgerechnete Beispiele | {_zahl(beispiele)} |",
        f"| Zitierte Bestimmungen (aus {_zahl(len(gesetze))} Gesetzen und Verordnungen) | {_zahl(len(normen))} |",
        f"| Berichte vom Gegenlesen | {_zahl(len(reviews))} |",
        f"| Nachgerechnete [Praxisfälle](praxisfaelle.html) | {_zahl(len(praxisfaelle))} |",
        f"| Offene [Spannungen](spannungen.html) | {_zahl(len(spannung_liste))} |",
        f"| Mutmaßliche [Fehler im Gesetz](fehler.html) | {_zahl(len(fehler_liste))} |",
    ]
    return "\n".join(zeilen)


# Jede Seite als Datensatz für den Bau mit Astro (`web/`, konzepte/astro-umstieg.md). `art` sagt, wer die Seite in Astro baut:
# "text" mit dem HTML-Fragment aus Python (`body`) oder mit Einschüben (`teile`), sonst eine eigene Route aus eigenen Daten (U3).
DATEN_SEITEN: list[dict] = []
DATEN_GESETZE: dict = {}   # aus tools/gesetze_seite.py: je Gesetz die Seite mit ihren Einheiten, dazu die Liste aller Gesetze
DATEN_STEUERN: list[dict] = []   # je Steuergruppe eine Seite (steuern_daten)
DATEN_GRUNDRECHTE: list[dict] = []   # je Katalog eine Seite (grundrechte_daten)
DATEN_UMFANG: dict = {}   # Daten der Umfangskarte (karte.html), als statische Datei nachgeladen (tools/umfang_karte.py, karte_daten)


def eintragen(titel: str, aktuell: str, pfad: str = "", art: str = "text", body: str | None = None,
              teile: list[dict] | None = None) -> None:
    """Trägt eine Seite ins Register ein (`seiten.json`). `aktuell` ist die Hauptseite im Menü, `pfad` die Seite selbst
    (Standard: `aktuell`); `bereich` steht in der Suche neben dem Titel: bei einer Hauptseite die Gruppe des Menüs, sonst der Name
    ihrer Hauptseite."""
    haupt = not pfad or pfad == aktuell
    bereich = next((g if haupt else e[1] for g, e in menue_eintraege() if e[0] == aktuell), "")
    DATEN_SEITEN.append({"pfad": pfad or aktuell, "titel": titel, "aktuell": aktuell, "bereich": bereich, "art": art,
                         **({"teile": teile} if teile is not None else {"body": body} if art == "text" else {})})


# --- API-Dokumentation ohne fremde Server ------------------------------------------------------------

# doc-gen4 bindet MathJax, ein Polyfill und zwei Schriften von CDNs ein. Der Datenschutzabschnitt (site/impressum.md) sagt
# aber: Beim Öffnen einer Seite wird nichts von fremden Servern geladen. `docs_lokal` ersetzt sie und prüft das Ergebnis.
DOCS_MATHJAX = re.compile(r'<script([^>]*) src="https://cdn\.jsdelivr\.net/npm/mathjax@3/es5/tex-mml-chtml\.js">')
DOCS_POLYFILL = re.compile(r'<script[^>]* src="https://cdnjs\.cloudflare\.com/polyfill/[^"]*">\s*</script>')
DOCS_WURZEL = re.compile(r'<link rel="stylesheet" href="([^"]*)style\.css"')
DOCS_IMPORT = re.compile(r"@import url\('https://cdnjs\.cloudflare\.com/ajax/libs/(?:lato-font|juliamono)/[^']*'\);\s*")
DOCS_FREMD = re.compile(r"""<(?:script|img|iframe|source|video|audio)\b[^>]*\bsrc="(?:https?:)?//[^"]*"|<link\b[^>]*\bhref="(?:https?:)?//[^"]*\"""")
CSS_FREMD = re.compile(r"""(?:@import\s+(?:url\()?|url\()\s*['"]?(?:https?:)?//[^'")]*""")
DOCS_SCHRIFTEN = """@font-face { font-family: 'Lato Medium'; src: url(../schriften/source-sans-3.woff2) format('woff2'); font-weight: 200 900; }
@font-face { font-family: 'JuliaMono'; src: url(../schriften/lean-mono.woff2) format('woff2'); font-weight: 400; }
@font-face { font-family: 'JuliaMono'; src: url(../schriften/lean-mono-fett.woff2) format('woff2'); font-weight: 700; }
"""


def docs_lokal(docs: Path, mathjax: Path | None) -> None:
    """Ersetzt in der kopierten API-Dokumentation alles, was von fremden Servern käme. Bleibt etwas übrig, bricht der Bau ab."""
    if mathjax is not None:
        shutil.copytree(mathjax, docs / "mathjax", dirs_exist_ok=True)
    rest: list[str] = []
    for f in docs.rglob("*.html"):
        alt = f.read_text(encoding="utf-8")
        t = DOCS_POLYFILL.sub("", alt)
        wurzel = DOCS_WURZEL.search(t)
        if mathjax is not None and wurzel:
            t = DOCS_MATHJAX.sub(lambda m: f'<script{m.group(1)} src="{wurzel.group(1)}mathjax/tex-mml-chtml.js">', t)
        rest += [f"{f.relative_to(docs)}: {m}" for m in DOCS_FREMD.findall(t)]
        if t != alt:
            f.write_text(t, encoding="utf-8")
    for f in docs.rglob("*.css"):
        alt = f.read_text(encoding="utf-8")
        t, anzahl = DOCS_IMPORT.subn("", alt)
        if anzahl:
            f.write_text(DOCS_SCHRIFTEN + t, encoding="utf-8")
        rest += [f"{f.relative_to(docs)}: {m}" for m in CSS_FREMD.findall(t)]
    if rest:
        raise SystemExit(f"FEHLER: Die API-Dokumentation lädt {len(rest)}-mal von fremden Servern (docs_lokal in site/build.py anpassen; "
                         "für MathJax: tools/mathjax_holen.sh und --mathjax):\n  " + "\n  ".join(rest[:20]))


def docs_rechtsprechung(docs: Path, rs: "rechtsprechung_seite.Daten") -> dict:
    """Ersetzt in der kopierten API-Dokumentation die lange Liste „Rechtsprechung“ im Modulkopf durch eine Tabelle
    (`tools/rechtsprechung_seite.py`); die Lean-Dateien bleiben, wie sie sind. Listenpunkte, die der Parser nicht eindeutig
    erkennt, bleiben als Liste unter der Tabelle. Gibt die Zählung zurück."""
    return rechtsprechung_seite.docs_umstellen(docs, rs)


# --- Ausprobieren: eine Seite je Prüfung mit Eingabe, Befehl und echter Ausgabe (site/pruefungen.json) ---------

PRUEFUNGEN_JSON = ROOT / "site" / "pruefungen.json"
PRUEFUNGEN_ORDNER = ROOT / "site" / "pruefungen"
PRUEFUNG_FELDER = ("name", "titel", "nummer", "datei", "beginn", "defs", "berichte", "kurz")
ABSCHNITT = re.compile(r"(?m)^<!-- ABSCHNITT ([a-z_0-9]+) -->\n")
BERICHT_KOPF = re.compile(r"(?m)^(?=PRÜFBERICHT:)")
KLAUSEL_KOPF = re.compile(r"(?m)^(?=KLAUSELTEXT)")
# Ausgabe, die nur der Schnappschuss prüft (verify/check_snapshots.sh): ab der ersten Zeile `ZUSATZ-SCHNAPPSCHUSS` steht sie
# nicht auf der Webseite, die zugehörigen `#eval`-Zeilen beginnen hinter einer Zeile `-- NUR SCHNAPPSCHUSS` in der Lean-Datei
# (Issue #903: Zweige von `formularText`).
ZUSATZ_KOPF = re.compile(r"(?m)^ZUSATZ-SCHNAPPSCHUSS")
NUR_SCHNAPPSCHUSS = "-- NUR SCHNAPPSCHUSS"
LEAN_MELDUNG = re.compile(r"(?m)^\S+\.lean:\d+:\d+: (?:error|warning)")
ZAHLWORT = {1: "einen Prüfbericht", 2: "zwei Prüfberichte", 3: "drei Prüfberichte", 4: "vier Prüfberichte",
            5: "fünf Prüfberichte"}


def code_block(text: str, sprache: str) -> str:
    zaun = "~~~~" if "```" in text else "```"
    return f"{zaun}{sprache}\n{text.rstrip()}\n{zaun}"


def lean_defs(datei: Path, namen: tuple[str, ...] | list[str]) -> str:
    """Die Definitionen `namen` aus einer Lean-Datei, jede samt ihrem Docstring, bis zur nächsten Leerzeile."""
    zeilen = datei.read_text(encoding="utf-8").splitlines()
    bloecke = []
    for name in namen:
        start = next((i for i, z in enumerate(zeilen) if re.match(rf"def {re.escape(name)}\b", z)), None)
        if start is None:
            raise SystemExit(f"Ausprobieren: `def {name}` fehlt in {datei}")
        anfang = start
        if anfang > 0 and zeilen[anfang - 1].rstrip().endswith("-/"):
            while anfang > 0 and not zeilen[anfang].lstrip().startswith("/--"):
                anfang -= 1
        ende = start
        while ende < len(zeilen) and zeilen[ende].strip():
            ende += 1
        bloecke.append("\n".join(zeilen[anfang:ende]))
    return "\n\n".join(bloecke)


def lean_evals(datei: Path) -> str:
    """Die `#eval`-Befehle einer Lean-Datei samt Fortsetzungszeilen (bis zu einer Zeile `-- NUR SCHNAPPSCHUSS`)."""
    zeilen = datei.read_text(encoding="utf-8").splitlines()
    aus, drin = [], False
    for z in zeilen:
        if z.startswith(NUR_SCHNAPPSCHUSS):
            break
        if z.startswith("#eval"):
            drin = True
        elif not z.startswith(" "):
            drin = False
        if drin:
            aus.append(z)
    return "\n".join(aus)


def pruefungen_liste() -> list[dict]:
    """Die Liste der Prüfungsseiten aus `site/pruefungen.json`, geprüft: Felder, Dateien, eindeutige Namen und dass die
    Nummer zum Kopf des Moduls („# Prüfung N“) passt."""
    seiten = json.loads(PRUEFUNGEN_JSON.read_text(encoding="utf-8"))["seiten"]
    namen: set[str] = set()
    for s in seiten:
        fehlt = [f for f in PRUEFUNG_FELDER if f not in s]
        if fehlt:
            raise SystemExit(f"{PRUEFUNGEN_JSON.name}: Seite {s.get('name', '?')}: Feld(er) fehlen: {', '.join(fehlt)}")
        if s["name"] in namen:
            raise SystemExit(f"{PRUEFUNGEN_JSON.name}: Name {s['name']} kommt doppelt vor")
        namen.add(s["name"])
        datei = ROOT / s["datei"]
        dateien = [datei] + ([ROOT / s["beispiel"]["datei"]] if "beispiel" in s else [])
        for d in dateien:
            if not d.is_file():
                raise SystemExit(f"{PRUEFUNGEN_JSON.name}: Seite {s['name']}: Datei {d.relative_to(ROOT)} gibt es nicht")
        m = re.search(r"(?m)^# Prüfung (\d+)\b", datei.read_text(encoding="utf-8"))
        if not m or int(m.group(1)) != s["nummer"]:
            raise SystemExit(f"{PRUEFUNGEN_JSON.name}: Seite {s['name']}: Nummer {s['nummer']} passt nicht zum Kopf "
                             f"von {s['datei']} (dort: {m.group(0) if m else 'keine Prüfungsnummer'})")
    return sorted(seiten, key=lambda s: s["nummer"])


def ausgabe_lesen(ausgaben: Path, dateiname: str, s: dict, beginn: str) -> str:
    """Liest die Ausgabe einer Seite und bricht mit klarer Meldung ab, wenn sie fehlt, Lean-Meldungen enthält oder
    nicht mit `beginn` anfängt."""
    pfad = ausgaben / dateiname
    wo = f"Ausprobieren, Seite {s['name']}"
    if not pfad.is_file():
        raise SystemExit(f"{wo}: erwartete Ausgabe {pfad} fehlt; erzeugen mit "
                         f"`tools/pruefungen_ausgaben.sh {ausgaben} {s['name']}`")
    text = pfad.read_text(encoding="utf-8")
    if m := LEAN_MELDUNG.search(text):
        raise SystemExit(f"{wo}: {dateiname} enthält eine Meldung von Lean statt der Ausgabe: "
                         f"{text[m.start():m.start() + 120].splitlines()[0]}")
    if not text.startswith(beginn):
        raise SystemExit(f"{wo}: {dateiname} sollte mit „{beginn}“ beginnen, beginnt aber mit „{text[:40].splitlines()[0] if text else ''}“")
    return text


def pruefung_abschnitte(s: dict) -> dict[str, str]:
    """Der Text der Seite aus `site/pruefungen/<name>.md`, geteilt an den Zeilen `<!-- ABSCHNITT name -->`."""
    pfad = PRUEFUNGEN_ORDNER / f"{s['name']}.md"
    if not pfad.is_file():
        raise SystemExit(f"Ausprobieren: {pfad.relative_to(ROOT)} fehlt (Text der Seite {s['name']})")
    text = pfad.read_text(encoding="utf-8")
    teile = ABSCHNITT.split(text)
    if teile[0].strip():
        raise SystemExit(f"{pfad.relative_to(ROOT)}: Text vor dem ersten `<!-- ABSCHNITT … -->`")
    abschnitte = {teile[i]: teile[i + 1].strip() for i in range(1, len(teile), 2)}
    n = len(s["berichte"])
    erwartet = ["einleitung", "gesetze", "formular_text", "lean_text", "nachwort"]
    erlaubt = set(erwartet) | {"klauseln"} | {f"bericht_{i}" for i in range(1, n + 1)}
    fehlt = [e for e in erwartet[:4] if e not in abschnitte]
    if fehlt or set(abschnitte) - erlaubt:
        raise SystemExit(f"{pfad.relative_to(ROOT)}: Abschnitte fehlen ({', '.join(fehlt) or '-'}) oder sind unbekannt "
                         f"({', '.join(sorted(set(abschnitte) - erlaubt)) or '-'})")
    return abschnitte


def pruefung_seite(s: dict, vorlage: str, ausgaben: Path | None) -> dict:
    """Baut die Markdown-Quelle einer Seite aus Vorlage, Text, Lean-Datei und Ausgabe. Eintrag wie bei `fehler_seiten`."""
    datei = ROOT / s["datei"]
    abschnitte = pruefung_abschnitte(s)
    anzahl = len(s["berichte"])
    modul_name = Path(s["datei"]).with_suffix("").as_posix().replace("/", ".")
    text = {"titel": s["titel"], "nummer": str(s["nummer"]), "name": s["name"], "modul_pfad": s["datei"],
            "modul_name": modul_name, "modul_seite": f"pruefungen/{datei_slug(datei)}.html",
            "anzahl_berichte": ZAHLWORT.get(anzahl, f"{anzahl} Prüfberichte"),
            "einleitung": abschnitte["einleitung"], "gesetze": abschnitte["gesetze"],
            "formular_ueberschrift": s.get("formular_ueberschrift", "Das Dokument, wie die Parteien es lesen"),
            "formular_text": abschnitte["formular_text"], "lean_text": abschnitte["lean_text"],
            "nachwort": abschnitte.get("nachwort", ""),
            "klauseln_abschnitt": ("### So könnten die Klauseln lauten\n\n" + abschnitte["klauseln"] + "\n\n{{klauseln}}"
                                   if "klauseln" in abschnitte else ""),
            "berichte": "\n\n".join(f"### {titel}\n\n" + (abschnitte.get(f"bericht_{i}", "") + "\n\n").lstrip()
                                     + f"{{{{bericht_{i}}}}}" for i, titel in enumerate(s["berichte"], 1))}
    code = {"lean": code_block(lean_defs(datei, s["defs"]), "lean"), "evals": code_block(lean_evals(datei), "lean")}
    beispiel = s.get("beispiel")
    if beispiel:
        code["beispiel_quelle"] = code_block((ROOT / beispiel["datei"]).read_text(encoding="utf-8"), "lean")
    fehlend = ("*Die Ausgabe erzeugt Lean beim Bau der Webseite (`site/build.py --ausprobieren`); "
               "in diesem Bau fehlt sie.*")
    if ausgaben is None:
        for k in ["formular", "klauseln", "beispiel_ausgabe"] + [f"bericht_{i}" for i in range(1, anzahl + 1)]:
            code[k] = fehlend
    else:
        roh = ausgabe_lesen(ausgaben, f"{s['name']}.txt", s, s["beginn"])
        teile = BERICHT_KOPF.split(ZUSATZ_KOPF.split(roh, maxsplit=1)[0])
        formular, berichte = teile[0], teile[1:]
        # Optionaler Wortlaut vor dem ersten Prüfbericht, ab der Zeile „KLAUSELTEXT“: eigener Abschnitt der Seite.
        formular, *klauseln = KLAUSEL_KOPF.split(formular, maxsplit=1)
        if bool(klauseln) != ("klauseln" in abschnitte):
            raise SystemExit(f"Ausprobieren, Seite {s['name']}: Ausgabe „KLAUSELTEXT“ und Abschnitt `klauseln` gehören zusammen")
        if klauseln:
            code["klauseln"] = code_block(klauseln[0], "text")
        if len(berichte) != anzahl:
            raise SystemExit(f"Ausprobieren, Seite {s['name']}: {s['name']}.txt hat {len(berichte)} Prüfberichte "
                             f"(Zeilen mit „PRÜFBERICHT:“), site/pruefungen.json erwartet {anzahl} "
                             f"({'; '.join(s['berichte'])}). Die #eval-Zeilen in {s['datei']} und die Liste müssen übereinstimmen.")
        if formular.startswith("PRÜFBERICHT:") or not formular.strip():
            raise SystemExit(f"Ausprobieren, Seite {s['name']}: {s['name']}.txt hat kein Formular vor dem ersten Prüfbericht")
        code["formular"] = code_block(formular, "text")
        for i, b in enumerate(berichte, 1):
            code[f"bericht_{i}"] = code_block(b, "text")
        if beispiel:
            code["beispiel_ausgabe"] = code_block(
                ausgabe_lesen(ausgaben, f"{s['name']}-beispiel.txt", s, beispiel["beginn"]), "text")
    md = re.sub(r"\{\{([a-z_0-9]+)\}\}", lambda m: text.get(m.group(1), m.group(0)), vorlage)
    md = re.sub(r"\{\{([a-z_0-9]+)\}\}",
                lambda m: code[m.group(1)] if m.group(1) in code else m.group(0), md)
    if m := re.search(r"\{\{[a-z_0-9]*\}\}", md):
        raise SystemExit(f"Ausprobieren, Seite {s['name']}: Platzhalter {m.group(0)} nicht gefüllt "
                         "(site/pruefungen/_vorlage.md oder der Text der Seite)")
    return {"sort_key": (s["nummer"],), "titel": f"Ausprobieren: {s['titel']}", "kurz": s["kurz"],
            "rel_url": f"ausprobieren/{s['name']}.html", "md": md, "quelle_datei": s["datei"],
            "nummer": s["nummer"], "name": s["name"]}


def ausprobieren_seiten(ausgaben: Path | None) -> list[dict]:
    vorlage = (PRUEFUNGEN_ORDNER / "_vorlage.md").read_text(encoding="utf-8")
    return [pruefung_seite(s, vorlage, ausgaben) for s in pruefungen_liste()]


def ausprobieren_tabelle(seiten: list[dict]) -> str:
    """Tabelle für `<!-- AUSPROBIEREN_BEISPIELE -->`: je Seite Prüfung, Link und ein Satz."""
    zeilen = ["| Prüfung | Beispiel mit Ausgabe | Was geprüft wird |", "|---|---|---|"]
    zeilen += [f"| {e['nummer']} | [{e['titel'].removeprefix('Ausprobieren: ')}]({e['rel_url']}) | {e['kurz']} |"
               for e in seiten]
    return md_tabelle_einschub("\n".join(zeilen))


def grundrechte_seiten(fragen: list[dict], faelle: list[dict], praxisfaelle: list[dict]
                       ) -> tuple[dict[str, Callable[[], str]], list[dict]]:
    """Die drei Blöcke der Übersicht „Grundrechte“ (als Erzeuger, die Einschübe setzen) und je Katalog eine Unterseite
    `grundrechte/<id>.html` (`site/grundrechte.json`, Erzeugung in `tools/grundrechte_karte.py`). Links auf Fragen, Fälle und
    Praxisfälle zeigen auf die Unterseiten, die dieser Bau erzeugt; ein Ziel, das es nicht gibt, bricht den Bau ab."""
    sys.path.insert(0, str(ROOT / "tools"))
    import grundrechte_karte as gk
    ziele = {"fragen": {}, "faelle": {}, "praxisfaelle": {}}
    for e in fragen:
        for q in e.get("quellen_dateien", []):
            ziele["fragen"].setdefault(q.removeprefix("AustrianLawLean/"), e["rel_url"])
    for art, liste in (("faelle", faelle), ("praxisfaelle", praxisfaelle)):
        for e in liste:
            ziele[art][e["quelle_datei"].removeprefix("AustrianLawLean/")] = e["rel_url"]

    class BauUrls(gk.Urls):
        def _ziel(self, art: str, datei: str, standard: str) -> str:
            return ziele[art].get(datei, standard)

        def fall(self, datei: str) -> str:
            return self._ziel("faelle", datei, super().fall(datei))

        def praxisfall(self, datei: str) -> str:
            return self._ziel("praxisfaelle", datei, super().praxisfall(datei))

        def fragen(self, datei: str) -> str:
            return self._ziel("fragen", datei, super().fragen(datei))

    urls = BauUrls()
    erzeuger: dict[str, Callable[[], str]] = {
        "ZAEHLUNG": lambda: gk.seite_zaehlung(urls, einschub=einschub),
        "SCHABLONEN": lambda: gk.seite_schablonen(urls, einschub=einschub),
        "KATALOGE": lambda: gk.seite_kataloge(urls, einschub=einschub)}
    global EINSCHUEBE
    bloecke = []  # Text und Einschübe der Blöcke, nur für die Prüfung der Links
    for f in erzeuger.values():
        EINSCHUEBE = []
        bloecke += [f(), EINSCHUEBE]
    EINSCHUEBE = None
    unterseiten = gk.katalog_seiten(urls)
    vorhanden = {e["rel_url"] for liste in (fragen, faelle, praxisfaelle) for e in liste}
    for quelle, daten in [("grundrechte.md", bloecke)] + [(u["rel_url"], u["daten"]) for u in unterseiten]:
        for h in verweise(daten):
            if re.match(r"(?:fragen|faelle|praxisfaelle)/", h) and h.split("#")[0] not in vorhanden:
                API_FEHLER.append(f"{quelle}: Link auf eine Seite, die es nicht gibt: {h.split('#')[0]}")
    ziele = {u["rel_url"] for u in unterseiten}
    for h in verweise(bloecke):  # Verweise der Übersicht auf Einträge: die Unterseite muss es geben
        if h.startswith("grundrechte/") and h.split("#")[0] not in ziele:
            API_FEHLER.append(f"grundrechte.md: Link auf eine Seite, die es nicht gibt: {h.split('#')[0]}")
    return erzeuger, [{"sort_key": (n,), "titel": u["titel"], "kurz": u["kurz"], "rel_url": u["rel_url"], "quelle_datei": "",
                       "daten": u["daten"]} for n, u in enumerate(unterseiten)]


def verweise(daten: object) -> list[str]:
    """Alle Linkziele in Text und Daten: `href="…"` in HTML-Teilen und Werte von Schlüsseln `href`."""
    if isinstance(daten, str):
        return [html.unescape(h) for h in re.findall(r'href="([^"]*)"', daten)]
    if isinstance(daten, dict):
        return [h for k, v in daten.items() for h in ([v] if k == "href" and isinstance(v, str) else verweise(v))]
    if isinstance(daten, list):
        return [h for x in daten for h in verweise(x)]
    return []


def zeilen_aufloesen(zeilen: list[dict], basis: str, seite: str) -> list[dict]:
    """Zellen (HTML mit Links wie in den Quellen) einer Tabelle für Astro auflösen, Zeile für Zeile wie im HTML der Seite (eine
    Zeile ist eine Einheit für den Zusammenhang mehrdeutiger Namen in `api_links`)."""
    aus = []
    for z in zeilen:
        kopf = f'<tr id="{z["id"]}">' if z.get("id") else "<tr>"
        reihe = fragment_aufloesen(kopf + "".join(f"<td>{c}</td>" for c in z["zellen"]) + "</tr>", basis, seite)
        zellen = re.findall(r"<td>(.*?)</td>", reihe, re.S)
        if len(zellen) != len(z["zellen"]):
            raise SystemExit(f"FEHLER (Daten für Astro): {seite}: {len(zellen)} statt {len(z['zellen'])} Zellen in einer Zeile")
        aus.append({**z, "zellen": zellen})
    return aus


EINSCHUB_MARKE = re.compile(r'<div data-einschub="(\d+)"></div>')


def einschub_teile(md: str, einschuebe: list[dict], toc: bool, basis: str, seite: str,
                   eigenes_modul: str = "", importe: frozenset[str] = frozenset()) -> tuple[str, list[dict]]:
    """Eine Textseite für Astro: Titel und der Text (Markdown mit Marken `<div data-einschub="N"></div>` statt der Tabellen,
    Karten und Blöcke) in HTML-Teilen, dazwischen je Einschub die Daten für `Tabelle.astro`, `Karten.astro` usw."""
    titel, body = md_zu_html(md, toc=toc, basis=basis, seite=seite, eigenes_modul=eigenes_modul, importe=importe)
    teile, pos = [], 0
    for m in EINSCHUB_MARKE.finditer(body):
        e = einschuebe[int(m.group(1))]
        if "tabelle" in e:
            spalten = [{**s, "html": fragment_aufloesen(s["html"], basis, seite)} if "html" in s else s for s in e["tabelle"]["spalten"]]
            e = {"tabelle": {**e["tabelle"], "spalten": spalten, "zeilen": zeilen_aufloesen(e["tabelle"]["zeilen"], basis, seite)}}
        teile += [{"html": body[pos:m.start()]}, e]
        pos = m.end()
    if len(teile) != 2 * len(einschuebe):
        raise SystemExit(f"FEHLER (Daten für Astro): {seite}: {len(teile) // 2} von {len(einschuebe)} Einschüben im HTML gefunden")
    return titel, teile + [{"html": body[pos:]}]


def grundrechte_daten(liste: list[dict]) -> list[dict]:
    """Die Katalogseiten als Daten für Astro: Gerüst, Spalten und Navigation als Daten, Einleitung und Zellen als HTML mit
    aufgelösten Links (Fließtext mit Modulen, RIS und API; Namen in Code-Schrift zeilenweise aufgelöst wie im HTML)."""
    sys.path.insert(0, str(ROOT / "tools"))
    import grundrechte_karte as gk
    aus = []
    for u in liste:
        d = dict(u["daten"])
        d["einleitung"] = fragment_aufloesen(d["einleitung"], "../", d["pfad"])
        d["zeilen"] = zeilen_aufloesen(d["zeilen"], "../", d["pfad"])
        d["spalten"] = [{"titel": s, "filter": f} for s, f in zip(gk.SPALTEN, gk.SPALTEN_FILTER)]
        aus.append(d)
    return aus


def umfang_karte_block() -> str:
    """Interaktive Karte (Treemap) aller geltenden RIS-Dokumente je Gesetz; Daten aus `site/umfang.json`
    (`tools/ris_umfang.py`) und `stand.json`, Daten der Karte aus `tools/umfang_karte.py`: ein Einschub für
    `Umfangskarte.astro` und die Daten als eigene Datei (`DATEN_UMFANG`, nachgeladen)."""
    if not (ROOT / "site" / "umfang.json").exists():
        return "<p><em>Die Zählung (site/umfang.json) fehlt noch.</em></p>"
    sys.path.insert(0, str(ROOT / "tools"))
    import gesetze_gliederung
    import gesetze_seite
    import umfang_karte
    umfang = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))
    stand = stand_gesamt()
    liste = json.loads((ROOT / "site" / "gesetze" / "liste.json").read_text(encoding="utf-8"))["gesetze"]
    seiten = {g["gesetzesnummer"]: f"gesetze/{gesetze_seite.gesetz_seitenname(g['kurz'])}.html" for g in liste
              if (ROOT / "site" / "gesetze" / f"{gesetze_gliederung.dateiname(g['kurz'])}.json").exists()}
    DATEN_UMFANG.update(umfang_karte.karte_daten(umfang, stand, seiten))
    return einschub({"umfangKarte": {"daten": "umfang-karte.json"}})


def kataloge_block() -> str:
    """`<!-- KATALOGE -->` auf karte.html: beide Anteile und die Tabellen aus `site/katalog.json` (tools/katalog.py, `seite`)."""
    sys.path.insert(0, str(ROOT / "tools"))
    import katalog as kt
    import umfang_karte
    gesetze = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    daten = kt.laden()
    dk = umfang_karte.Deckung(stand_gesamt(), {(g["kreis"], g["gesetzesnummer"]) for g in gesetze})
    return kt.seite(kt.kennzahlen(gesetze, dk.anzahl, daten, dk.dokumente), daten, gesetze)


# --- Seite „Abläufe als Diagramme“ (AP 200): DOT-Texte und Lean-Auszüge aus den Dateien -----------

DOT_DATEI = re.compile(r"[a-z0-9-]+")
DEKLARATION = r"(?:(?:private|protected|noncomputable)\s+)*(?:def|theorem|structure|inductive|abbrev|instance|example|lemma)\s+"


def dot_text(name: str) -> str:
    """Der DOT-Text `site/dot/<name>.dot` als einfacher Codeblock (ohne Hervorhebung). Eine fehlende Datei ist ein Fehler."""
    datei = ROOT / "site" / "dot" / f"{name}.dot"
    if not DOT_DATEI.fullmatch(name) or not datei.exists():
        API_FEHLER.append(f"dot.md: DOT-Datei site/dot/{name}.dot fehlt (tools/dot_export.sh)")
        return ""
    return f'<div class="highlight"><pre>{html.escape(datei.read_text(encoding="utf-8").rstrip())}</pre></div>'


def lean_auszug(spec: str) -> str:
    """Auszug aus einer Lean-Datei: `Datei#name1,name2@` liefert die Deklarationen `name1`, `name2` (ab der Zeile mit
    `def`/`theorem`/… bis zur nächsten Leerzeile, ohne Docstring; `@`: nur die Aussage ohne Beweis) als hervorgehobenen Code. Eine Deklaration, die es nicht
    gibt, ist ein Fehler, damit die Seite nicht veraltet."""
    datei, _, namen = spec.partition("#")
    pfad = ROOT / datei
    if not pfad.exists():
        API_FEHLER.append(f"dot.md: Lean-Datei {datei} fehlt")
        return ""
    zeilen = pfad.read_text(encoding="utf-8").splitlines()
    teile: list[str] = []
    for name in namen.split(","):
        nur_aussage = name.strip().endswith("@")  # `name@`: nur die Aussage, der Beweis wird durch „…“ ersetzt
        name = name.strip().rstrip("@")
        muster = re.compile(DEKLARATION + re.escape(name.strip()) + r"(?![A-Za-z0-9_'.])")
        start = next((i for i, z in enumerate(zeilen) if muster.match(z)), None)
        if start is None:
            API_FEHLER.append(f"dot.md: Deklaration {name.strip()} nicht in {datei}")
            continue
        ende = start + 1
        while ende < len(zeilen) and zeilen[ende].strip():
            ende += 1
        auszug = "\n".join(zeilen[start:ende])
        if nur_aussage and ":=" in auszug:
            auszug = auszug.split(":=", 1)[0].rstrip() + " := …"
        teile.append(auszug)
    return lean_html("\n\n".join(teile))


def svg_inline(name: str, beschreibung: str) -> str:
    """Das SVG `site/dot/<name>.svg` **eingebettet** (nicht als `<img>`), damit die Links der Knoten klickbar sind: ohne Kopf,
    Doctype, Kommentare und `<title>`, `xlink:href` als `href`, Größe über `viewBox` (`max-width`), Textalternative als
    `aria-label`. Die Links gehen über `fragment_aufloesen` und sind danach relativ zur Seite (`verify/check_links.sh` prüft sie).
    Zusätzlich folgt eine einklappbare Verweistabelle mit denselben Zielen als Text (`verweis_tabelle`).
    Damit eine Seite mehrere SVG tragen kann, ohne dass eine `id` doppelt vorkommt, steht der Name des Bildes vor jeder `id` des SVG (Graphviz vergibt
    `graph0`, `node1`, `a_node1`, … in jedem Bild neu; Verweise innerhalb des SVG auf `id`s gibt es nicht). Die Hinweistexte (`xlink:title` an den Links, bei
    Graphviz aus `tooltip=`) werden zu einem `<title>` im Link, das der Browser beim Darüberfahren zeigt (ein Attribut `title` am `<a>` im SVG zeigt er nicht);
    ein wörtlicher Zeilenumbruch (Backslash und n) in der Beschriftung einer Kante wird zum Leerzeichen."""
    datei = ROOT / "site" / "dot" / f"{name}.svg"
    if not DOT_DATEI.fullmatch(name) or not datei.exists():
        API_FEHLER.append(f"SVG-Datei site/dot/{name}.svg fehlt (Platzhalter `<!-- SVG:{name}|… -->`; tools/dot_export.sh)")
        return ""
    svg = datei.read_text(encoding="utf-8")
    svg = re.sub(r"<\?xml.*?\?>|<!DOCTYPE.*?>|<!--.*?-->|<title>.*?</title>", "", svg, flags=re.S)
    svg = re.sub(r'\bid="([^"]*)"', lambda m: f'id="{name}-{m.group(1)}"', svg)
    svg = re.sub(r'<a ([^>]*?) xlink:title="([^"]*)">', lambda m: f'<a {m.group(1)}><title>{m.group(2).replace(chr(92) + "n", " ")}</title>', svg)
    svg = svg.replace("xlink:href=", "href=")
    svg = re.sub(r' xmlns:xlink="[^"]*"', "", svg)
    m = re.search(r'<svg width="([\d.]+)pt" height="([\d.]+)pt"', svg)
    breite = float(m.group(1)) if m else 600.0
    svg = re.sub(r'<svg width="[^"]*" height="[^"]*"',
                 f'<svg class="dot-svg{" breit" if breite / 0.75 > 1500 else ""}" style="width:{breite / 0.75:.0f}px" role="group" aria-label="{html.escape(beschreibung, quote=True)}"', svg, count=1)
    svg = "\n".join(z for z in svg.splitlines() if z.strip())
    # Ein Bild, das breiter ist als die Spalte, scrollt seitlich: Tastaturnutzer brauchen dafür einen Fokuspunkt.
    scroll = ' tabindex="0"' if breite / 0.75 > 640 else ""
    return f'<div class="dot-bild"{scroll}>\n{svg}\n</div>\n\n{verweis_tabelle(name)}'


def verweis_tabelle(name: str) -> str:
    """Zu einem Diagramm eine einklappbare Tabelle: je Knoten die Beschriftung, der Link auf die Lean-Deklaration (`URL`) und, wo
    es einen gibt, der auf den Gesetzestext im RIS (`ris`), gelesen aus `site/dot/<name>.dot`. Das ist auch die Textalternative zum Bild."""
    zeilen = []
    for z in (ROOT / "site" / "dot" / f"{name}.dot").read_text(encoding="utf-8").splitlines():
        if not z.lstrip().startswith('"') or "[label=" not in z or "->" in z or "URL=" not in z:
            continue
        label = re.search(r'\[label="((?:[^"\\]|\\.)*)"', z).group(1).replace("\\n", " ").replace('\\"', '"')
        url = re.search(r'URL="([^"]*)"', z).group(1)
        ris = re.search(r'ris="([^"]*)"', z)
        lean = f'<a href="{html.escape(url)}">{"Lean" if url.startswith("docs/") else "Abschnitt"}</a>'
        gesetz = f' · <a href="{html.escape(ris.group(1))}">RIS</a>' if ris else ""
        zeilen.append(f"<tr><td>{html.escape(label)}</td><td>{lean}{gesetz}</td></tr>")
    kopf = "<tr><th>Knoten</th><th>Links</th></tr>"
    return (f'<details class="verweise"><summary>Alle Knoten als Liste ({len(zeilen)} Links)</summary>'
            f'<table>{kopf}{"".join(zeilen)}</table></details>{uebergaenge_liste(name)}')


def uebergaenge_liste(name: str) -> str:
    """Zu einem Diagramm eine einklappbare Liste der Übergänge (`Von → Nach: Beschriftung`), gelesen aus den Kantenzeilen von `site/dot/<name>.dot`: die Kanten
    des Bildes (Fristen, ja/nein) als Text. Bei sehr vielen Kanten (das Verweisbild) entfällt sie."""
    zeilen = (ROOT / "site" / "dot" / f"{name}.dot").read_text(encoding="utf-8").splitlines()
    def text(roh: str) -> str:
        return roh.replace("\\n", " ").replace('\\"', '"')
    knoten = {m.group(1): text(m.group(2)) for z in zeilen if (m := re.match(r'\s*"((?:[^"\\]|\\.)*)" \[label="((?:[^"\\]|\\.)*)"', z))}
    kanten = [m for z in zeilen if (m := re.match(r'\s*"((?:[^"\\]|\\.)*)" -> "((?:[^"\\]|\\.)*)" \[label="((?:[^"\\]|\\.)*)"', z))]
    if not kanten or len(kanten) > 60:
        return ""
    punkte = "".join(f"<li>{html.escape(knoten.get(m.group(1), m.group(1)))} → {html.escape(knoten.get(m.group(2), m.group(2)))}: {html.escape(text(m.group(3)))}</li>" for m in kanten)
    return f'<details class="verweise"><summary>Alle Übergänge als Liste ({len(kanten)})</summary><ul>{punkte}</ul></details>'


def zpo_ohne_verweis() -> str:
    """Die Module der ZPO ohne Verweis zu oder von einem anderen Modul (`ZPO/DiagrammVerweiseDaten.lean`, erzeugt von `tools/zpo_verweise.py`),
    als Liste von Links auf ihre Seiten in der API-Dokumentation. Sie stehen nicht im Diagramm `zpo-verweise`."""
    daten = (ROOT / "AustrianLawLean" / "ZPO" / "DiagrammVerweiseDaten.lean").read_text(encoding="utf-8")
    module_teil, _, verweise_teil = daten.partition("def verweise")
    namen = re.findall(r'\{ name := "([A-Za-z0-9]+)", bestimmungen := "([^"]*)"', module_teil)
    beteiligt = set(re.findall(r'(?:von|nach) := "([A-Za-z0-9]+)"', verweise_teil))
    links = [f'<a href="docs/AustrianLawLean/ZPO/{n}.html">{html.escape(b)} ({n})</a>' for n, b in namen if n not in beteiligt]
    return f"<p>{'; '.join(links)}.</p>" if links else "<p>Keine.</p>"


def stpo_ohne_verweis() -> str:
    """Die Abschnitte der StPO, die im Diagramm `stpo-verweise` nicht vorkommen: Daten aus `StPO/DiagrammVerweiseDaten.lean`, gezeichnete Knoten aus `site/dot/stpo-verweise.dot`."""
    daten = (ROOT / "AustrianLawLean" / "StPO" / "DiagrammVerweiseDaten.lean").read_text(encoding="utf-8")
    abschnitte = re.findall(r'\{ name := "([a-z0-9]+)", beschriftung := "([^"]*)"', daten)
    gezeichnet = set(re.findall(r'^\s*"([a-z0-9]+)" \[label=', (ROOT / "site" / "dot" / "stpo-verweise.dot").read_text(encoding="utf-8"), flags=re.M))
    namen = [html.escape(b.replace("\\n", " ")) for n, b in abschnitte if n not in gezeichnet]
    return f"<p>{'; '.join(namen)}.</p>" if namen else "<p>Keine.</p>"


def dot_platzhalter(text: str) -> str:
    """Ersetzt `<!-- DOT:name -->` durch den DOT-Text, `<!-- SVG:name|Beschreibung -->` durch das eingebettete SVG
    (`svg_inline`) und `<!-- LEAN:Datei#namen -->` durch den Lean-Auszug."""
    text = re.sub(r"<!-- DOT:([^ ]+) -->", lambda m: dot_text(m.group(1)), text)
    text = re.sub(r"<!-- SVG:([a-z0-9-]+)\|(.*?) -->", lambda m: svg_inline(m.group(1), m.group(2)), text)
    text = text.replace("<!-- ZPO_OHNE_VERWEIS -->", zpo_ohne_verweis())
    if "<!-- STPO_OHNE_VERWEIS -->" in text:
        text = text.replace("<!-- STPO_OHNE_VERWEIS -->", stpo_ohne_verweis())
    return re.sub(r"<!-- LEAN:([^ ]+) -->", lambda m: lean_auszug(m.group(1)), text)


def statisch_kopieren(ziel: Path) -> None:
    """Dateien, die Astro unverändert übernimmt (`publicDir`: Stil, `modus.js`, Bilder, Schriften, Rechtsstand). Die Skripte
    der Seiten bündelt Vite aus `web/src/scripts/`."""
    ziel.mkdir(parents=True, exist_ok=True)
    for datei in ("style.css", "logo.svg", "favicon.svg", "modus.js", "auftrag.js", "mitarbeit.json"):
        shutil.copy(ROOT / "site" / datei, ziel / datei)
    shutil.copytree(ROOT / "site" / "schriften", ziel / "schriften", dirs_exist_ok=True)
    # der Rechtsstand als eine Datei zum Herunterladen, wie vor der Aufteilung nach Gesetzen
    sys.path.insert(0, str(ROOT / "tools"))
    import stand_daten
    (ziel / "stand.json").write_text(stand_daten.formatieren(stand_daten.laden(ROOT)), encoding="utf-8")
    shutil.copy(ROOT / "protocol.txt", ziel / "protocol.txt")
    if (ROOT / "site" / "umfang.json").exists():  # das Bild frisch zeichnen, damit es dieselben Zahlen führt wie die Seite
        import umfang_karte
        umfang = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))
        (ziel / "umfang.svg").write_text(umfang_karte.zeichnen(umfang, stand_daten.laden(ROOT)), encoding="utf-8")
    if (ROOT / "site" / "dot").is_dir():  # Diagramme der Seite dot.html (tools/dot_export.sh)
        shutil.copytree(ROOT / "site" / "dot", ziel / "dot", dirs_exist_ok=True)
    # Weiterleitung für bisherige Links auf dot.html
    (ziel / "dot.html").write_text(
        '<!DOCTYPE html><html lang="de"><head><meta charset="utf-8">'
        '<meta http-equiv="refresh" content="0; url=diagramme/ablaeufe.html">'
        '<title>Weiterleitung</title></head><body>'
        '<p>Weiterleitung nach <a href="diagramme/ablaeufe.html">Diagramme / Abläufe</a>.</p></body></html>\n',
        encoding="utf-8",
    )
    # GitHub Pages soll kein Jekyll über die Ausgabe von doc-gen4 laufen lassen
    (ziel / ".nojekyll").write_text("", encoding="utf-8")


def suche_sprungziele() -> list[tuple[str, str, str]]:
    """Ziele des Menüs, die nicht im Register der Seiten stehen, als (Titel, Ziel, Bereich): Lebensbereiche auf `uebersichten.html`
    und die Seiten der Gruppen (die baut Astro aus eigenen Daten)."""
    aus = [(e[1], e[0], g) for g, e in menue_eintraege() if "#" in e[0]]
    for g, e in menue_eintraege():
        if len(e) > 3:
            aus += [(e[1], e[0], g)] + [(u[1], u[0], e[1]) for u in e[3] if u[0] != e[0]]
    return aus


def suche_stichworte() -> dict[str, str]:
    """Zusätzliche Suchwörter je Ziel: `site/suche.json` und der Name im Menü (der Titel einer Seite ist oft ein anderer). Ein Ziel,
    das es nicht gibt, bricht den Bau ab."""
    worte = json.loads((ROOT / "site" / "suche.json").read_text(encoding="utf-8"))["stichworte"]
    namen = {e[0]: e[1] for _, e in menue_eintraege()}
    bekannt = {s["pfad"] for s in DATEN_SEITEN} | {z for _, z, _ in suche_sprungziele()}
    if fremd := sorted(set(worte) - bekannt):
        raise SystemExit(f"FEHLER: site/suche.json nennt Seiten, die es nicht gibt: {', '.join(fremd)}")
    return {z: " ".join(x for x in (namen.get(z, ""), worte.get(z, "")) if x) for z in {*namen, *worte}}


def suche_daten(fragen: list[dict]) -> tuple[list, list]:
    """Zwei Verzeichnisse der Suche, die erst bei Bedarf geladen werden (web/src/scripts/suche.ts): die Fragen, je Seite
    `[Titel, Pfad, [[Frage, Anker], …]]`, und die Paragraphen, je Gesetz `[Kürzel, Titel, [[Pfad, "§ 1|§ 2|…"], …]]`."""
    def stellen(reihen: list[dict]) -> str:
        return "|".join(r["nr"] for r in reihen if r["art"] == "zeile")
    return ([[e["titel"], e["rel_url"], [list(f) for f in e["fragen"]]] for e in fragen if e["fragen"]],
            [[g["kurz"], g["titel"], [[t["pfad"], stellen(t["reihen"])] for t in g["einheiten"]]
              + ([[g["pfad"], stellen(g["tabelle"])]] if g.get("tabelle") else [])] for g in DATEN_GESETZE["gesetze"]])


def daten_schreiben(ziel: Path, hat_docs: bool, hat_leanviz: bool, fragen: list[dict]) -> None:
    """Daten für den Bau mit Astro (`web/`): Seiten und Menü als JSON. Das Schema steht in `web/src/content.config.ts`."""
    ziel.mkdir(parents=True, exist_ok=True)
    stichworte = suche_stichworte()
    for name, daten in zip(("suche-fragen", "suche-paragraphen"), suche_daten(fragen)):
        (ziel / "statisch" / f"{name}.json").write_text(json.dumps(daten, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")

    def eintrag(e: tuple) -> dict:
        unter = [{"ziel": u[0], "name": u[1], **({"trenner": True} if len(u) > 2 and u[2] else {})} for u in (e[3] if len(e) > 3 else [])]
        return {"ziel": e[0], "name": e[1], **({"unter": unter} if unter else {})}
    gruppen = [{"titel": g, "abschnitte": [{"titel": titel, "eintraege": [eintrag(e) for e in eintraege]} for titel, eintraege in abschnitte]}
               for g, _, abschnitte in menue(hat_docs, hat_leanviz)]
    allgemein = {"format": 1, "titel": TITEL, "repo": REPO, "rechtsstand": rechtsstand(), "menue": gruppen,
                 "suchziele": [[titel, z, bereich, stichworte.get(z, "")] for titel, z, bereich in suche_sprungziele()]}
    (ziel / "allgemein.json").write_text(json.dumps(allgemein, ensure_ascii=False, indent=1), encoding="utf-8")
    seiten = [{"id": s["pfad"], "nr": nr, **s, **({"stichworte": stichworte[s["pfad"]]} if s["pfad"] in stichworte else {})}
              for nr, s in enumerate(DATEN_SEITEN)]  # nr: Reihenfolge des Baus (Suche)
    (ziel / "seiten.json").write_text(json.dumps(seiten, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    (ziel / "gesetze").mkdir(exist_ok=True)
    for g in DATEN_GESETZE["gesetze"]:
        (ziel / "gesetze" / f"{g['id']}.json").write_text(json.dumps(g, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    (ziel / "steuern").mkdir(exist_ok=True)
    for s in DATEN_STEUERN:
        (ziel / "steuern" / f"{s['id']}.json").write_text(json.dumps(s, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    (ziel / "grundrechte").mkdir(exist_ok=True)
    for k in DATEN_GRUNDRECHTE:
        (ziel / "grundrechte" / f"{k['id']}.json").write_text(json.dumps(k, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    if DATEN_UMFANG:  # nachgeladen von web/src/scripts/umfangkarte.ts, darum als statische Datei
        (ziel / "statisch" / "umfang-karte.json").write_text(json.dumps(DATEN_UMFANG, ensure_ascii=False, separators=(",", ":")),
                                                             encoding="utf-8")
    (ziel / "gesetze-alle.json").write_text(json.dumps(DATEN_GESETZE["alle"], ensure_ascii=False, separators=(",", ":")),
                                            encoding="utf-8")
    (ziel / "sachgebiete").mkdir(exist_ok=True)
    for sg in DATEN_GESETZE.get("sachgebiete", []):
        (ziel / "sachgebiete" / f"{sg['id']}.json").write_text(
            json.dumps(sg, ensure_ascii=False, separators=(",", ":")), encoding="utf-8"
        )
    sys.path.insert(0, str(ROOT / "tools"))
    import gesetzesgruppen  # Seiten der Gruppen kleiner Gesetze (gesetze/gruppen/<id>.html): eigenes Werkzeug, nur Daten
    try:
        gesetzesgruppen.daten_schreiben(ziel, ROOT)
    except ValueError as exc:
        raise SystemExit(f"FEHLER (Gesetzesgruppen): {exc}") from exc


def daten_leeren(ziel: Path) -> None:
    """Legt das Verzeichnis der Daten neu an. Gelöscht wird nur, was nach einem früheren Lauf aussieht (leer oder mit
    `allgemein.json`), damit ein Tippfehler im Aufruf kein fremdes Verzeichnis leert."""
    if ziel.exists():
        if not ziel.is_dir() or (any(ziel.iterdir()) and not (ziel / "allgemein.json").is_file()):
            raise SystemExit(f"FEHLER: {ziel} ist kein Verzeichnis der Daten (allgemein.json fehlt); nichts gelöscht")
        shutil.rmtree(ziel)
    ziel.mkdir(parents=True)


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--daten", type=Path, default=None,
                   help="Verzeichnis für die Daten des Baus mit Astro (web/.daten); wird neu angelegt")
    p.add_argument("--check-only", action="store_true",
                   help="Prüft Links und API-Verweise ohne Syntaxhervorhebung und ohne Dateien zu schreiben")
    p.add_argument("--api-docs", type=Path, default=None,
                   help="Ausgabe von doc-gen4; prüft die Anker der API-Verweise darin und legt sie lokalisiert nach DATEN/statisch/docs")
    p.add_argument("--mathjax", type=Path, default=None,
                   help="Verzeichnis aus tools/mathjax_holen.sh; die API-Dokumentation lädt MathJax dann von der eigenen Seite")
    p.add_argument("--leanviz", type=Path, default=None, help="LeanViz-Seite; landet unter DATEN/statisch/leanviz")
    p.add_argument("--ausprobieren", type=Path, default=None,
                   help="Verzeichnis mit den Ausgaben von `lake env lean` für die Seiten unter „Ausprobieren“ "
                        "(<name>.txt je Seite aus site/pruefungen.json; erzeugt von tools/pruefungen_ausgaben.sh)")
    p.add_argument("--api-index", type=Path, default=None,
                   help="Ausgabe von `lake env lean --run verify/ApiIndex.lean`; macht Namen in <code> zu Links auf die API")
    a = p.parse_args()
    if a.check_only == (a.daten is not None):
        p.error("genau eines von --daten und --check-only angeben")
    if a.check_only and (a.leanviz is not None or a.mathjax is not None):
        p.error("--leanviz und --mathjax nur mit --daten")
    global API, API_AUSNAHMEN, CHECK_ONLY, EINSCHUEBE
    CHECK_ONLY = a.check_only
    if a.api_index is not None:
        API = ApiIndex(a.api_index, a.api_docs)
        API_AUSNAHMEN = api_ausnahmen_laden()
    menue_pruefen()
    hat_docs = a.api_docs is not None
    hat_leanviz = a.leanviz is not None
    try:
        rs = rechtsprechung_seite.lade(ROOT)
    except ValueError as exc:
        raise SystemExit(f"FEHLER (Rechtsprechung): {exc}") from exc
    rs_zaehlung: dict | None = None   # Zählung der Umstellung in der API-Dokumentation (nur mit --daten und --api-docs)
    if a.daten is not None:
        daten_leeren(a.daten)
        statisch = a.daten / "statisch"
        statisch_kopieren(statisch)
        if hat_docs:
            shutil.copytree(a.api_docs, statisch / "docs")
            docs_lokal(statisch / "docs", a.mathjax)
            rs_zaehlung = docs_rechtsprechung(statisch / "docs", rs)
        if hat_leanviz:
            shutil.copytree(a.leanviz, statisch / "leanviz")

    fragen = fragen_seiten(hat_docs)
    faelle = sammlung_eintraege(hat_docs, "Faelle", "faelle", "Sachverhalt", "faelle.html", "Fälle")
    praxisfaelle = sammlung_eintraege(hat_docs, "Praxisfaelle", "praxisfaelle", "Sachverhalt",
                                      "praxisfaelle.html", "Praxisfälle")
    for e in praxisfaelle:  # Praxisfälle nach dem Thema des ersten importierten Moduls, innerhalb nach Nummer
        e["sort_key"] = (praxisfall_thema(ROOT / e["quelle_datei"]),) + tuple(e["sort_key"][:2]) + (e["titel"],)
    praxisfaelle.sort(key=lambda e: e["sort_key"])
    pruefungen = sammlung_eintraege(hat_docs, "Pruefungen", "pruefungen", "Geprüftes Musterdokument",
                                    "pruefungen.html", "Prüfungen")
    ausprobieren_liste = ausprobieren_seiten(a.ausprobieren)
    for e in pruefungen:  # Link von der Seite einer Prüfung auf ihr Beispiel mit Ausgabe
        for b in ausprobieren_liste:
            if b["quelle_datei"] == e["quelle_datei"]:
                zurueck = e["md"].split("\n", 1)[0]
                e["md"] = e["md"].replace(zurueck, zurueck + '\n\n<p class="quelle">Mit Eingabe, Befehl und echter Ausgabe: '
                                          f'<a href="../{b["rel_url"]}">{b["titel"]}</a></p>', 1)
    spannung_liste = spannung_seiten()
    spannung_uebersichten = spannung_listen(spannung_liste)
    fehler_liste = fehler_seiten()
    ris_abweichung_liste = ris_abweichung_seiten()
    grundrechte_bloecke, grundrechte_liste = grundrechte_seiten(fragen, faelle, praxisfaelle)
    DATEN_GRUNDRECHTE.extend(grundrechte_daten(grundrechte_liste))
    sys.path.insert(0, str(ROOT / "tools"))
    import richtlinien_seite
    try:
        richtlinien_gruppen_md, richtlinien_gruppen_map, richtlinien_register, richtlinien_liste = (
            richtlinien_seite.baue_richtlinien_seiten(ROOT)
        )
    except ValueError as exc:
        raise SystemExit(f"FEHLER (Richtlinien): {exc}") from exc
    import gesetze_seite
    try:
        # Seiten der Fälle, Praxisfälle, Prüfungen und Fragen, die einen Paragraphen zitieren: die Zahlen der Spalte „Lean-Module“
        # auf den Seiten unter gesetze/ werden Links (Pfad der Lean-Datei → Seite und Titel)
        modul_ziele: dict[str, dict] = {}
        for liste in (faelle, praxisfaelle, pruefungen):
            for e in liste:
                modul_ziele[e["quelle_datei"]] = {"href": e["rel_url"], "titel": e["titel"]}
        for e in fragen:
            for q in e.get("quellen_dateien", []):
                modul_ziele.setdefault(q, {"href": e["rel_url"], "titel": f"Fragen: {e['titel']}"})
        # Fragen.lean steht auf mehreren Seiten (je Abschnitt eine) und Befunde/Register.lean auf allen Seiten der Befunde:
        # diese beiden Dateien zeigen auf die Übersicht
        modul_ziele["AustrianLawLean/Fragen.lean"] = {"href": "fragen.html", "titel": "Fragen"}
        modul_ziele["AustrianLawLean/Befunde/Register.lean"] = {"href": "befunde.html", "titel": "Befunde"}
        _, gesetze_liste, gesetze_zahlen = gesetze_seite.baue(ROOT, modul_ziele)
        DATEN_GESETZE.update(
            gesetze=[d["daten"] for d in gesetze_zahlen["detail"]],
            alle=gesetze_zahlen["alle_daten"],
            sachgebiete=gesetze_zahlen["sachgebiete_daten"],
        )
    except ValueError as exc:
        raise SystemExit(f"FEHLER (Gesetze): {exc}") from exc
    inhalt_liste = inhalt_seiten()[1]
    for e in pruefungen:  # Prüfungen nach Thema, innerhalb nach Nummer
        e["sort_key"] = (PRUEFUNG_THEMA.get(Path(e["quelle_datei"]).stem, 10**6),) + tuple(e["sort_key"])
    pruefungen.sort(key=lambda e: e["sort_key"])
    steuer_zeilen = steuern_laden()
    modul_seiten = {d: s["rel_url"] for s in inhalt_liste for d in s["dateien"]}
    nor_seiten = nor_seiten_aus(gesetze_liste)
    _, befunde_liste, befunde_listen = befunde_seiten((ROOT / "site" / "befunde.md").read_text(encoding="utf-8"),
                                                      modul_seiten, nor_seiten)
    DATEN_STEUERN.extend(steuern_daten(steuer_zeilen, modul_seiten))

    def seite_text(quelle: str) -> str:
        """Der Markdown-Text einer Hauptseite mit allen Platzhaltern gefüllt; Übersichten, Tabellen und Karten setzen dabei
        Einschübe (`einschub`)."""
        if quelle == "site/befunde.md":
            text = befunde_seiten((ROOT / "site" / "befunde.md").read_text(encoding="utf-8"), modul_seiten,
                                  nor_seiten)[0]
        else:
            text = (ROOT / quelle).read_text(encoding="utf-8")
        # Übersichten nur erzeugen, wo ihr Platzhalter steht (jede erzeugte Übersicht setzt Einschübe)
        if "<!-- INHALT -->" in text:
            text = text.replace("<!-- INHALT -->", inhalt_seiten()[0])
        for marke, liste, einheit in (("PRUEFUNGEN", pruefungen, ("Prüfung", "Prüfungen")),
                                      ("FRAGEN", fragen, ("Fragenseite", "Fragenseiten")),
                                      ("FAELLE", faelle, ("Fall", "Fälle")),
                                      ("PRAXISFAELLE", praxisfaelle, ("Praxisfall", "Praxisfälle"))):
            if f"<!-- {marke} -->" in text:
                text = text.replace(f"<!-- {marke} -->", themen_karten_md(liste, einheit))
        if "<!-- DOT:" in text or "<!-- LEAN:" in text or "<!-- SVG:" in text or "<!-- ZPO_OHNE_VERWEIS" in text:
            text = dot_platzhalter(text)
        platzhalter = {
            "GESETZE_TABELLE": lambda: einschub({"gesetzeUebersicht": {}}),
            "STEUERN_KENNZAHL": lambda: steuern_kennzahl(steuer_zeilen),
            "STEUERN_UEBERSICHT": lambda: steuern_uebersicht(steuer_zeilen),
            "STEUERN_LAENDER": lambda: steuern_laender(steuer_zeilen),
            "KOERPERSCHAFTEN_SUMMEN": lambda: koerper_uebersicht(koerper_laden()),
            "KOERPERSCHAFTEN": lambda: koerper_listen(koerper_laden()),
            "AUSPROBIEREN_BEISPIELE": lambda: ausprobieren_tabelle(ausprobieren_liste),
            "UMFANG_KARTE": umfang_karte_block,
            "KATALOGE": kataloge_block,
            "UEBERSICHTEN": uebersichten_tabelle,
            **{f"GRUNDRECHTE_{name}": block for name, block in grundrechte_bloecke.items()},
        }
        for name, erzeugen in platzhalter.items():  # nur erzeugen, wo der Platzhalter steht (jeder setzt Einschübe)
            if f"<!-- {name} -->" in text:
                text = text.replace(f"<!-- {name} -->", erzeugen())
        text = text.replace("<!-- KENNZAHLEN -->", kennzahlen())
        text = text.replace("<!-- STAND -->", rechtsstand())
        if "<!-- SPANNUNGEN -->" in text:
            text = text.replace("<!-- SPANNUNGEN -->", spannungen_md(spannung_liste, spannung_uebersichten))
        if "<!-- FEHLER -->" in text:
            text = text.replace("<!-- FEHLER -->", fehler_md(fehler_liste))
        if "<!-- RIS_ABWEICHUNGEN -->" in text:
            text = text.replace("<!-- RIS_ABWEICHUNGEN -->", uebersicht_karten(ris_abweichung_liste) if ris_abweichung_liste
                                else "*Noch keine Einträge.*")
        if "<!-- RICHTLINIEN_GRUPPEN -->" in text:
            text = text.replace("<!-- RICHTLINIEN_GRUPPEN -->", richtlinien_gruppen_md)
        if "<!-- RICHTLINIEN " in text:
            try:
                text = richtlinien_seite.ersetze_richtlinien_platzhalter(
                    text, richtlinien_gruppen_map, richtlinien_register, einschub=einschub, quelle_name=quelle
                )
            except ValueError as exc:
                raise SystemExit(f"FEHLER (Richtlinien): {exc}") from exc
        return text

    import beitraege
    mitarbeit = beitraege.stand_lesen()

    def beitrag_zahlen() -> dict | None:
        """Bestimmungen und Module je Konto aus der Git-Geschichte (rund 15 Sekunden); ohne sie zeigt die Seite nur die PRs."""
        import beitrag_zaehlung
        zahlen = beitrag_zaehlung.zaehlen(mitarbeit["beitraege"])
        if zahlen is None:
            print("Hall of Fame: keine vollständige Git-Geschichte, nur Pull Requests gezählt", file=sys.stderr)
        return zahlen

    def nach_md(body: str) -> str:
        """Platzhalter, die erst im HTML ersetzt werden (Startseite)."""
        body = body.replace("<!-- EINSTIEG -->", einstieg(hat_docs, hat_leanviz))
        if "<!-- ABSTIMMUNG -->" in body:  # Beispiele der Startseite; der Code kommt aus den Lean-Dateien
            beispiel = (ROOT / "site" / "abstimmung.html").read_text(encoding="utf-8")
            beispiel = re.sub(r"<!-- LEAN (\S+) -->",
                              lambda m: ohne_ballast(lean_auszug("AustrianLawLean/" + m.group(1))), beispiel)
            body = body.replace("<!-- ABSTIMMUNG -->", beispiel)
        if "<!-- BEITRAEGE -->" in body:
            body = body.replace("<!-- BEITRAEGE -->", beitraege.uebersicht(mitarbeit, beitrag_zahlen()))
        if "<!-- AUFGABEN -->" in body:
            body = body.replace("<!-- AUFGABEN -->", beitraege.aufgabenliste(mitarbeit))
        return body

    for quelle, ausgabe in SEITEN:
        EINSCHUEBE = []
        text = seite_text(quelle)
        einschuebe, EINSCHUEBE = EINSCHUEBE, None
        titel, teile = einschub_teile(text, einschuebe, ausgabe in MIT_INHALTSVERZEICHNIS, "", ausgabe)
        teile = [{"html": nach_md(x["html"])} if "html" in x else x for x in teile]
        if einschuebe:
            eintragen(titel, ausgabe, teile=teile)
        else:
            eintragen(titel, ausgabe, body=teile[0]["html"])

    # Eigene Unterseiten (je Fall, Prüfung, Frage, Spannung …); Steuern und Grundrechte baut Astro aus eigenen Daten
    for sammlung, aktuell in ((faelle, "faelle.html"), (praxisfaelle, "praxisfaelle.html"),
                              (pruefungen, "pruefungen.html"),
                              (fragen, "fragen.html"), (spannung_uebersichten + spannung_liste, "spannungen.html"),
                              (fehler_liste, "fehler.html"),
                              (ris_abweichung_liste, "ris-abweichungen.html"),
                              (grundrechte_liste, "grundrechte.html"),
                              (ausprobieren_liste, "ausprobieren.html"),
                              (befunde_listen + befunde_liste, "befunde.html"),
                              (inhalt_liste, "inhalt.html"),
                              ([{"titel": s["gruppe"], "rel_url": s["pfad"]} for s in DATEN_STEUERN], "steuern.html"),
                              (richtlinien_liste, "richtlinien.html")):
        for e in sammlung:
            if aktuell in ("steuern.html", "grundrechte.html"):
                eintragen(e["titel"], aktuell, pfad=e["rel_url"], art=aktuell.removesuffix(".html"))
                continue
            modul = modul_aus_datei(e.get("quelle_datei", ""))
            importe = frozenset(importe_aus_datei(e.get("quelle_datei", "")))
            if e.get("einschuebe"):  # Text mit Tabellen aus Daten (Marken im Markdown)
                titel, teile = einschub_teile(e["md"], e["einschuebe"], True, "../", e["rel_url"], modul, importe)
                eintragen(titel, aktuell, pfad=e["rel_url"], teile=teile)
            else:
                titel, body = md_zu_html(e["md"], toc=True, basis="../", seite=e["rel_url"], eigenes_modul=modul, importe=importe)
                eintragen(titel, aktuell, pfad=e["rel_url"], body=body)

    # Seiten „Gesetze“: je Gesetz eine Gliederung (tiefe 1) und Tabellen je Einheit (tiefe 2), tools/gesetze_seite.py
    for e in gesetze_liste:
        if e["rel_url"].startswith("gesetze/sachgebiet/"):
            art = "gesetze-sachgebiet"
        else:
            art = f"gesetz-{e['tiefe']}"
        eintragen(e["titel"], "gesetze.html", pfad=e["rel_url"], art=art)

    # Unterseiten unter Diagramme (DIAGRAMM_SEITEN) und Verwandte Projekte (VERWANDTE_SEITEN)
    for quelle, ausgabe in DIAGRAMM_SEITEN:
        titel, body = md_zu_html(dot_platzhalter((ROOT / quelle).read_text(encoding="utf-8")), toc=True, basis="../", seite=ausgabe)
        eintragen(titel, "diagramme.html", pfad=ausgabe, body=body)
    for quelle, ausgabe in VERWANDTE_SEITEN:
        titel, body = md_zu_html((ROOT / quelle).read_text(encoding="utf-8"), toc=True, basis="../", seite=ausgabe)
        eintragen(titel, "verwandte.html", pfad=ausgabe, body=body)
    # Einzelne Leserseiten ohne Eintrag in der Kopfnavigation
    for quelle, ausgabe, aktuell in LESER_SEITEN:
        l_text = (ROOT / quelle).read_text(encoding="utf-8")
        l_text = l_text.replace("<!-- KENNZAHLEN -->", kennzahlen())
        l_text = l_text.replace("<!-- STAND -->", rechtsstand())
        if "<!-- WAS_LEAN_BEWEIST_ZAHLEN -->" in l_text:
            l_text = l_text.replace(
                "<!-- WAS_LEAN_BEWEIST_ZAHLEN -->",
                was_lean_beweist_zahlen(praxisfaelle, spannung_liste, fehler_liste),
            )
        titel, body = md_zu_html(l_text, toc=True, seite=ausgabe)
        eintragen(titel, aktuell, body=body)

    # Rechtsprechung: Übersicht und je Gesetz eine Detailseite (tools/rechtsprechung_seite.py). Wo die API-Dokumentation umgestellt wurde,
    # zeigt der Link zurück auf die Zeile der Tabelle des Moduls, sonst auf den Abschnitt „Rechtsprechung“ der Seite.
    rs_umgestellt = rs_zaehlung["umgestellt"] if rs_zaehlung is not None else None
    for s in rechtsprechung_seite.seiten_html(
            rs, lambda v: v.anker if rs_umgestellt is None or v.modul.name in rs_umgestellt else "Rechtsprechung"):
        eintragen(s["titel"], "rechtsprechung.html", pfad=s["rel_url"], body=s["body"])
    eintragen("Rechtsprechung", "rechtsprechung.html", body=rechtsprechung_seite.uebersicht_html(rs))
    print(rechtsprechung_seite.zaehlung_text(rs, rs_zaehlung))

    pfade = [s["pfad"] for s in DATEN_SEITEN]
    doppelt = sorted({x for x in pfade if pfade.count(x) > 1})
    if doppelt:
        raise SystemExit(f"FEHLER: Seiten doppelt erzeugt: {doppelt}")
    if a.daten is not None:
        daten_schreiben(a.daten, hat_docs, hat_leanviz, fragen)

    if API_FEHLER:
        print(f"FEHLER: {len(API_FEHLER)} Verweise auf die API sind nicht auflösbar:", file=sys.stderr)
        for f in sorted(set(API_FEHLER)):
            print("  " + f, file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
