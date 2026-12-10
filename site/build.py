#!/usr/bin/env python3
"""Baut die Webseite des Projekts.

Seiten: `site/start.md` (Startseite), `site/befunde.md` (Befunde nach Themen, je Befund eine Unterseite
unter `befunde/`), `site/spannungen.md`
(Wortlaut und Rechtsprechung), `site/fragen.md` (Fragen an
das Gesetz), `site/faelle.md` (Fälle), `site/praxisfaelle.md` (Praxisfälle: entschiedene Fälle, im Modell
nachgerechnet), `site/steuern.md` mit `site/steuern.json` (Übersicht aller Steuern, Abgaben und Gebühren mit
Rechtsgrundlage, Tabelle je Gruppe) und `PLAN.md`. Platzhalter
in den Quellen werden beim Bauen gefüllt, damit nichts doppelt gepflegt wird:

* `<!-- EINSTIEG -->`: Karten zur API-Dokumentation, zur Deklarationskarte und zu den Fragen,
* `<!-- INHALT -->`: die Tabelle der Module aus `site/module.md`,
* `<!-- FRAGEN -->`: die Fragen aus `AustrianLawLean/Fragen.lean` und `AustrianLawLean/Fragen/*.lean`, mit Lean-Code,
* `<!-- FAELLE -->`: jeder Fall aus `AustrianLawLean/Faelle/`: der Dateikopf als Text, nach dem
  Sachverhalt die Fragen mit Antwort und Lean-Code,
* `<!-- PRAXISFAELLE -->`: jeder Praxisfall aus `AustrianLawLean/Praxisfaelle/`, nach Thema des ersten
  importierten Moduls geordnet; jede Unterseite zeigt den Dateikopf und nach dem Sachverhalt die nachgerechneten
  Sätze mit Lean-Code,
* `<!-- STEUERN -->`, `<!-- STEUERN_UEBERSICHT -->`, `<!-- STEUERN_LAENDER -->`, `<!-- STEUERN_KENNZAHL -->`: die
  Tabellen je Gruppe (Landes- und Gemeindeabgaben je Land), die Zählung je Gruppe, die Zählung je Land und der Satz mit
  der Kennzahl aus `site/steuern.json`,
* `<!-- SPANNUNGEN -->`: die Abschnitte „## Spannungen“ aus den Dateiköpfen aller Lean-Module (Übersicht
  nach Hauptthema, je Spannung eine Unterseite unter `spannungen/`),
* `<!-- STAND -->`: der Rechtsstand aus `stand.json`.

Verweise auf die API: Jeder Name einer Lean-Deklaration oder eines Moduls, der im Text in Code-Schrift steht
(`mietzins_monoton`, `MRG.Mietzins`), wird mit `--api-index` (Datei aus `verify/ApiIndex.lean`) beim Bauen
aufgelöst und zu einem relativen Link auf die API-Dokumentation (`docs/…#Name`). Existiert der Name nicht mehr
oder ist er mehrdeutig, bricht der Bau mit einer Fehlerliste ab (Ausnahmen: `site/code-ohne-api.txt`).
In den Codeblöcken (aus den Lean-Dateien, vom Compiler geprüft) werden Namen der Bibliothek verlinkt, soweit sie sich
eindeutig auflösen lassen (`pre_links`); was sich nicht auflösen lässt, bleibt ohne Link und ist kein Fehler.
Mit `--api-docs` wird zusätzlich geprüft, dass die Anker in der erzeugten doc-gen4-Seite stehen.

Links auf Lean-Dateien werden zu Links in die API-Dokumentation, Links zwischen den Seiten bleiben auf
der Seite, andere relative Links zeigen auf das Repository auf GitHub.

Aufruf: python3 site/build.py AUSGABE [--api-docs DOC_DIR] [--leanviz DIR]

`DOC_DIR` ist die Ausgabe von doc-gen4 (`docbuild/.lake/build/doc`), sie landet unter `AUSGABE/docs`.
`DIR` ist eine LeanViz-Seite (https://github.com/keithadler/leanviz, deren `site/` mit dem Bündel in
`data/`), sie landet unter `AUSGABE/leanviz`. Braucht das Paket `markdown` (`pip install markdown`).
Übernommen und angepasst aus math-convex-analysis.
"""

import argparse
import datetime
import html
import json
import re
import shutil
import sys
from pathlib import Path

import markdown
from pygments import highlight
from pygments.formatters import HtmlFormatter
from pygments.lexers import Lean4Lexer

ROOT = Path(__file__).resolve().parent.parent
REPO = "https://github.com/haraldschilly/austrian-law-lean"
TITEL = "Österreichisches Recht in Lean 4"

SEITEN = [
    # (Quelle, Ausgabe, Navigation)
    ("site/start.md", "index.html", "Start"),
    ("site/inhalt.md", "inhalt.html", "Inhalt"),
    ("site/karte.md", "karte.html", "Karte"),
    ("site/befunde.md", "befunde.html", "Befunde"),
    ("site/spannungen.md", "spannungen.html", "Spannungen"),
    ("site/fragen.md", "fragen.html", "Fragen"),
    ("site/faelle.md", "faelle.html", "Fälle"),
    ("site/praxisfaelle.md", "praxisfaelle.html", "Praxisfälle"),
    ("site/steuern.md", "steuern.html", "Steuern und Abgaben"),
    ("site/pruefungen.md", "pruefungen.html", "Prüfungen"),
    ("site/ausprobieren.md", "ausprobieren.html", "Ausprobieren"),
    ("PLAN.md", "plan.html", "Plan"),
    ("site/verwandte.md", "verwandte.html", "Verwandte Projekte"),
]
MIT_INHALTSVERZEICHNIS = ("inhalt.html", "befunde.html", "spannungen.html", "fragen.html", "faelle.html",
                          "praxisfaelle.html", "steuern.html", "pruefungen.html", "ausprobieren.html", "plan.html",
                          "verwandte.html")


def link(href: str, basis: str = "") -> str:
    """Bildet einen Link der Markdown-Quellen auf einen Link der Webseite ab."""
    if re.match(r"^[a-z]+:", href) or href.startswith("#"):
        return href
    pfad, _, anker = href.partition("#")
    anker = f"#{anker}" if anker else ""
    if pfad.endswith(".html"):  # schon eine Seite der Webseite (oder docs/, leanviz/)
        return (basis + href) if not href.startswith("../") else href
    for quelle, ausgabe, _ in SEITEN:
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
                eintraege.append({"titel": titel.strip(), "text": rest.strip(), "art": art,
                                  "datei": str(datei.relative_to(ROOT))})
    return eintraege


# --- Themen: eine Zuordnung für alle Seiten (Inhalt, Befunde, Spannungen, Fragen, Fälle, Prüfungen) ------

# Die Gruppen 1 bis 7 sind die von Fällen und Fragen (`FALL_GRUPPEN`), 8 sammelt, was keinem Thema gehört.
THEMEN_ZUSATZ = {8: "Querschnitt und Grundlagen"}

# Hauptthema eines Moduls nach seinem Verzeichnis (Gesetz); Ausnahmen je Datei in `THEMA_DATEI`.
# Ein neues Gesetzesverzeichnis braucht hier einen Eintrag, sonst steht es unter „Weitere“.
THEMA_GESETZ = {
    1: "EheG EPG KBGG FLAG PatVG OTPG NAeG UVG VKG AussStrG ErbStG AerzteG KAKuG GuKG UbG HeimAufG AMG ApothekenG PStG",
    2: "AMPFG AMSG APG APSG APflG ARG ASVG ASchG AUeG AVRAG AZG AlVG AngG ArbVG AuslBG BAG BEinstG BMSVG BPGG BSVG "
       "EFZG GSVG GlBG HBeG IESG KJBG MSchG SchPflG SchUG SchZG SchOG StudFG UG HSG UrlG SHGG WMG SOHAG NOeKGG "
       "WrJSchG BgldJSchG WFBG BDG GehG VBG PG1965 DHG BUAG BKUVG NVG LAG LDG PKG BezugeG",
    3: "MRG RichtWG WEG WGG HeizKG BgldBauG KBO NOeBO OoeBauO SbgBauPolG StmkBauG TBO VbgBauG WrBO GBG "
       "GrStG BWAG DMSG ElWG MaklerG GrEStG GGG WWBG Raumordnung EAVG EWG EAG",
    4: "ABGB FAGG KSchG VGG PRG VKrG EO PHG ZaDiG VZKG VersVG KHVG TKG ECG EKHG MarkSchG NOeFischG OoeFischG BWG ESAEG FMGwG "
       "NOeJagdG OoeJagdG WRG ForstG Naturschutz AWG UVPG IGL LMSVG",
    5: "AktG BAO EStG FinStrG FlexKapGG GenG GewO GmbHG IO InvFG KStG KommStG KryptowaehrungsVO UGB UStG UmgrStG UmwG WAG KMG BoerseG VAG "
       "VbVG VerG WiEReG UWG KartG WettbG PSG StiftEG OeZG BVergG GebG NoVAG MinStG NEHG ALSAG LFAbgabe LandesAbg Einfuhr PakStG FlugAbgG VersStG EKEG URG HAG BgldKFBG "
       "ElAbgG ErdgasAbgG KohleAbgG EnAbgVergG EKBSG EKBFG Energieabgaben TabStG AlkStG BierStG TabMG SchaumwStG KfzStG "
       "WKG AKG LWKammer WerbeAbgG DigiStG StabAbgG MinBestG ZuwAbgG VfGG VwGG BVwAbgV KGG PunzG FSchStG TourismusAbg GemeindeAbg AbgEO",
    6: "AVG VStG VwGVG ZustG StGB StPO JGG SMG SPG StVO FSG KFG WaffG TSchG TilgG GSpG BStMG WrParkG "
       "NOeHHG WrTHG TNRSG VOG LFG GelverkG KflG StVG BewHG EisbG",
    7: "BVG EMRK StGG DSG DSGVO NRWO PartG VAbstG VBefrG VoBG MeldeG StbG PassG AsylG NAG FPG BFAVG IFG ORFBeitrG ZDG WG "
       "AHG JN ZPO UrhG MedienG VersG RAO NO WTBG NISG EGovG KDDG Landesverfassung GOGNR",
    8: "Grundlagen Befunde Faelle Praxisfaelle Fragen Pruefungen Literatur Vermoegen Aenderungen Altersgrenzen Abgaben",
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
}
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
            teile.append(f"## {kopf}\n\n{anzahl}.\n\n{uebersicht_karten_html(drin)}\n")
    return "\n".join(teile)


def spannung_seiten() -> list[dict]:
    """Eine Unterseite je Spannung (`spannungen/<slug>.html`), Einträge wie bei `sammlung_eintraege`."""
    eintraege, vergeben = [], set()
    for e in spannungen():
        art_text = SPANNUNG_ARTEN.get(e["art"], e["art"] or "Weitere")
        modul = Path(e["datei"]).with_suffix("").as_posix().removeprefix("AustrianLawLean/")
        slug = slugify(f"{modul}-{e['titel']}")[:80].rstrip("-")
        while slug in vergeben:
            slug += "-2"
        vergeben.add(slug)
        text = re.sub(r"^\*\*Art:\*\*[^\n]*\n?", "", e["text"], flags=re.M).strip()
        zurueck = '<p class="quelle"><a href="../spannungen.html">← Alle Spannungen</a></p>\n\n'
        md = (zurueck + f"# {e['titel']}\n\n*Thema: {themen().get(modul_thema(e['datei']), 'Weitere')}*\n\n"
              f"**Art:** {art_text}\n\n{text}\n\n"
              f"Modul: [{e['datei']}]({e['datei']})\n\n" + zurueck)
        gruppe = modul_thema(e["datei"])
        eintraege.append({"sort_key": (gruppe, 0, modul, e["titel"]), "titel": e["titel"],
                          "kurz": f"{modul} · {art_text}", "rel_url": f"spannungen/{slug}.html", "md": md,
                          "quelle_datei": e["datei"]})
    return sorted(eintraege, key=lambda x: x["sort_key"])


def spannungen_md(seiten: list[dict]) -> str:
    """Übersicht für `<!-- SPANNUNGEN -->`: je Hauptthema eine Überschrift und Karten zu den Unterseiten."""
    return themen_karten_md(seiten, ("Spannung", "Spannungen")) if seiten else "*Noch keine Einträge.*"


# --- Inhalt: die Tabelle der Module, je Gesetz und Thema eine Unterseite -----------------------------


def inhalt_seiten() -> tuple[str, list[dict]]:
    """Zerlegt die Tabelle der Module (`site/module.md`): Die Zeilen der Modultabelle werden nach Gesetz
    (Verzeichnis) und Thema gruppiert, je Gruppe eine Unterseite `inhalt/<slug>.html` mit den Zeilen. Die
    Übersicht zeigt Karten je Thema, danach den Fließtext des Abschnitts."""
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
    rest = "\n".join(z for z in zeilen if not z.startswith("|")).strip()
    seiten = []
    for (thema, gesetz), reihen in sorted(gruppen.items()):
        mehrere = sum(1 for (_, g) in gruppen if g == gesetz) > 1
        titel = f"{gesetz} ({themen().get(thema, 'Weitere')})" if mehrere else gesetz
        slug = slugify(f"{gesetz}-{thema}" if mehrere else gesetz)
        namen = [Path(re.match(r"^\| \[`([^`]+)`", r).group(1)).stem for r in reihen]
        kurz = (f"{len(reihen)} Dateien: " if len(reihen) != 1 else "1 Datei: ") + ", ".join(namen)
        if len(kurz) > 140:
            kurz = kurz[:140].rsplit(" ", 1)[0].rstrip(",") + " …"
        zurueck = '<p class="quelle"><a href="../inhalt.html">← Alles, was erfasst ist</a></p>\n\n'
        md = (zurueck + f"# {titel}\n\n*Thema: {themen().get(thema, 'Weitere')}*\n\n"
              + "\n".join(kopf + reihen) + "\n\n" + zurueck)
        seiten.append({"sort_key": (thema, 0, gesetz), "titel": titel, "kurz": kurz,
                       "rel_url": f"inhalt/{slug}.html", "md": md,
                       "dateien": [re.match(r"^\| \[`([^`]+)`", r).group(1) for r in reihen]})
    uebersicht = themen_karten_md(seiten, ("Gesetz", "Gesetze"))
    if rest:
        uebersicht += "\n## Anmerkungen\n\n" + rest + "\n"
    return uebersicht, seiten


# --- Befunde: Quelle site/befunde.md, je Befund eine Unterseite ------------------------------------


def befunde_seiten(text: str) -> tuple[str, list[dict]]:
    """Zerlegt `site/befunde.md`: Jeder Listenpunkt „- **Titel.** Text“ unter einer Überschrift „## …“ wird
    eine Unterseite `befunde/<slug>.html`; die Übersicht behält Einleitung und Überschriften und zeigt je
    Abschnitt Karten. Leere Abschnitte (etwa „Neu, noch nicht eingeordnet“) entfallen."""
    m = re.search(r"^## ", text, re.M)
    einleitung, rest = (text[:m.start()], text[m.start():]) if m else (text, "")
    uebersicht, seiten, vergeben = [einleitung.rstrip() + "\n"], [], set()
    for nr, abschnitt in enumerate(re.split(r"^(?=## )", rest, flags=re.M)):
        if not abschnitt.strip():
            continue
        kopf, _, inhalt = abschnitt.partition("\n")
        thema = kopf.removeprefix("## ").strip()
        punkte = [p for p in re.split(r"^(?=- )", inhalt, flags=re.M) if p.startswith("- ")]
        karten = []
        for punkt in punkte:
            punkt = re.sub(r"^- ", "", punkt).strip()
            mt = re.match(r"\*\*(.+?)\*\*\s*", punkt, re.S)
            titel = re.sub(r"\s+", " ", mt.group(1)).strip().rstrip(".") if mt else punkt[:80]
            koerper = punkt[mt.end():] if mt else punkt
            koerper = re.sub(r"\n[ \t]+", "\n", koerper).strip()
            slug = slugify(titel)[:80].rstrip("-") or "befund"
            while slug in vergeben:
                slug += "-2"
            vergeben.add(slug)
            zurueck = '<p class="quelle"><a href="../befunde.html">← Alle Befunde</a></p>\n\n'
            md = (zurueck + f"# {titel}\n\n*Thema: {thema}*\n\n{koerper}\n\n"
                  "Was „im Modell“ gilt, hängt an den Annahmen der jeweiligen Datei.\n\n" + zurueck)
            klar = re.sub(r"[*`]", "", re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", koerper))
            klar = re.sub(r"\s+", " ", klar).strip()
            kurz = klar if len(klar) <= 140 else klar[:140].rsplit(" ", 1)[0] + " …"
            e = {"sort_key": (nr, len(karten), titel), "titel": titel, "kurz": kurz,
                 "rel_url": f"befunde/{slug}.html", "md": md}
            karten.append(e)
            seiten.append(e)
        if karten:
            anzahl = f"{len(karten)} Befund" + ("e" if len(karten) != 1 else "")
            uebersicht.append(f"{kopf}\n\n{anzahl}.\n\n{uebersicht_karten_html(karten)}\n")
    return "\n".join(uebersicht), seiten


# --- Lean-Code mit Syntaxhervorhebung und Links ins RIS ----------------------------------------

LEAN_LEXER = Lean4Lexer()
LEAN_FORMAT = HtmlFormatter(cssclass="highlight", nobackground=True)


def lean_html(code: str) -> str:
    """Lean-Quelltext als hervorgehobenes HTML (`<div class="highlight"><pre>…</pre></div>`)."""
    return highlight(code, LEAN_LEXER, LEAN_FORMAT)


def highlight_css() -> str:
    """Farben für die Hervorhebung, hell und (bei dunklem Farbschema) dunkel."""
    hell = HtmlFormatter(style="default", nobackground=True).get_style_defs(".highlight")
    dunkel = HtmlFormatter(style="github-dark", nobackground=True).get_style_defs(".highlight")
    return ("\n/* Syntaxhervorhebung (Pygments) */\n" + hell
            + "\n@media (prefers-color-scheme: dark) {\n" + dunkel + "\n}\n")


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


def importe_aus_datei(datei: str) -> set[str]:
    """Die Module der Bibliothek, die eine Lean-Datei importiert (für Fälle, Praxisfälle, Prüfungen, Fragen)."""
    pfad = ROOT / datei
    if not datei.endswith(".lean") or not pfad.exists():
        return set()
    return set(re.findall(r"^import (AustrianLawLean\.\S+)", pfad.read_text(encoding="utf-8"), flags=re.M))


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


def md_zu_html(text: str, toc: bool = False, basis: str = "", seite: str = "",
               eigenes_modul: str = "", importe: frozenset[str] = frozenset()) -> tuple[str, str]:
    md = markdown.Markdown(extensions=["tables", "fenced_code", "toc", "sane_lists", "md_in_html"],
                           extension_configs={"toc": {"toc_depth": "2-2"}})
    body = md.convert(listen_trennen(text))
    if toc and md.toc_tokens:
        body = re.sub(r"(</h1>)", r'\1<nav class="toc"><p>Auf dieser Seite</p>' + md.toc + "</nav>",
                      body, count=1)
    body = re.sub(r'href="([^"]*)"', lambda m: f'href="{html.escape(link(html.unescape(m.group(1)), basis))}"', body)
    body = re.sub(r"<table( [^>]*)?>", r'<div class="table-wrap"><table\1>', body).replace("</table>", "</table></div>")
    body = ris_links(body)
    body = api_links(body, basis, seite, eigenes_modul, importe)
    m = re.search(r"<h1[^>]*>(.*?)</h1>", body, re.S)
    titel = html.unescape(re.sub(r"<[^>]+>", "", m.group(1))) if m else TITEL
    return titel, body


# --- Fragen aus Fragen.lean ------------------------------------------------------------------------

DOC = re.compile(r"/--(.*?)-/", re.S)


def fragen_html(hat_docs: bool, datei: Path | None = None, basis: str = "") -> str:
    """Alle Fragen einer Lean-Datei (Standard: Fragen.lean) als HTML, mit Zwischenüberschriften."""
    return "\n".join((f"<h3>{html.escape(a['titel'])}</h3>\n" if a["titel"] else "") + a["html"]
                     for a in fragen_abschnitte(hat_docs, datei, basis))


def fragen_abschnitte(hat_docs: bool, datei: Path | None = None, basis: str = "") -> list[dict]:
    """Zerlegt eine Lean-Datei (Standard: Fragen.lean) in Abschnitte (`/-! ## … -/`), Fragen und
    Hilfsdefinitionen und setzt jeden Abschnitt als HTML: `{"titel", "html", "anzahl"}`. Eine Frage ist
    eine Deklaration mit „**Frage:**“ und „**Antwort:**“ im Docstring. Was vor dem ersten Abschnitt
    steht, hat den Titel `None`."""
    datei = datei or ROOT / "AustrianLawLean" / "Fragen.lean"
    quelle = datei.read_text(encoding="utf-8")
    ns = re.search(r"^namespace (\S+)", quelle, re.M).group(1)
    quelle = quelle.split(f"namespace {ns}", 1)[1].rsplit(f"end {ns}", 1)[0]
    modul = datei.relative_to(ROOT).with_suffix("").as_posix()
    teile = [t.strip() for t in re.split(r"\n\s*\n", quelle) if t.strip()]
    abschnitte: list[dict] = [{"titel": None, "teile": [], "anzahl": 0}]
    aus: list[str] = abschnitte[0]["teile"]
    hilfen: list[str] = []

    def hilfen_ausgeben() -> None:
        if hilfen:
            aus.append('<div class="hilfen"><p class="hilfen-titel">Dazu im Modell definiert</p>'
                       + lean_html("\n\n".join(hilfen)) + "</div>")
            hilfen.clear()

    for t in teile:
        m = re.match(r"/-!\s*##\s*(.*?)\s*-/", t, re.S)
        if m:
            hilfen_ausgeben()
            abschnitte.append({"titel": m.group(1), "teile": [], "anzahl": 0})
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
                       f'{html.escape(name.group(1))}">API</a>')
            hilfen_ausgeben()
            abschnitte[-1]["anzahl"] += 1
            aus.append(
                f'<div class="frage {art}"><p class="f"><b>Frage.</b> {kursiv(frage)}</p>'
                f'<p class="a"><b>Antwort.</b> {kursiv(antwort)}</p>'
                f'<div class="satz"><p class="satz-titel">Als Lean-Satz{api}</p>{lean_html(code)}'
                f"</div></div>")
        else:
            hilfen.append(t)
    hilfen_ausgeben()
    # Was vor dem ersten Abschnitt steht (meist `open …`), gehört zum ersten Abschnitt.
    if len(abschnitte) > 1 and abschnitte[0]["anzahl"] == 0:
        abschnitte[1]["teile"][:0] = abschnitte[0]["teile"]
        abschnitte.pop(0)
    # Marke für `api_links`: von welcher Lean-Datei die folgenden Codeblöcke stammen (unsichtbar im HTML)
    marke = f"<!--api-modul:{modul}-->"
    return [{"titel": a["titel"], "html": marke + "\n".join(a["teile"]), "anzahl": a["anzahl"]}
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
                  f'<p class="quelle">Ganze Datei: <a href="{quelltext}">{datei.relative_to(ROOT).as_posix()}</a>'
                  "</p>\n</div>\n\n")
        m = re.search(rf"^## {re.escape(nach_abschnitt)}[^\n]*\n.*?(?=^## )", kopf, re.S | re.M)
        seite_md = kopf[:m.end()] + fragen + kopf[m.end():] if m else kopf + "\n\n" + fragen
        zurueck = f'<p class="quelle"><a href="../{uebersicht}">← Alle {uebersicht_titel}</a></p>\n\n'
        seite_md = zurueck + seite_md + "\n\n" + zurueck
        eintraege.append({
            "sort_key": sortier_schluessel(titel),
            "titel": titel,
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
    # Fragen.lean (Abschnitte)
    "Wahlrecht": 7, "Eigentum": 4, "Verfassungsgesetze": 7, "Jugendschutz": 2, "Einkommensteuer": 5,
    "Altersgrenzen im Bundesrecht": 2, "Vereinsrecht und Statutenprüfung": 5,
    "Nationalratswahl: Mandatsverteilung": 7, "Strafrecht (StGB)": 6,
    "Verbraucherkauf, Fernabsatz und Gewährleistung": 4, "Erbrecht und Pflichtteil": 1, "Arbeitsrecht": 2,
    "Straßenverkehr": 6, "Zuständigkeit von Bund und Ländern": 7,
    # AustrianLawLean/Fragen/<Datei>.lean
    "Dienstrecht": 2, "Strafvollzug": 6, "Rechtsberufe": 7, "Gelegenheitsverkehr": 6, "Beamtengehalt": 2, "Beamtenversicherung": 2, "Bauen": 3, "Datenschutz": 7, "Testament": 1, "Arbeitsvertragscheck": 2, "Unionsrecht": 7, "Stufenbau": 7, "Abgabenarten": 5, "Einfuhrabgaben": 5, "Kraftstoff": 5, "Kfzsteuern": 5, "Energieabgaben": 5, "Genussmittelsteuern": 5, "Gluecksspielabgaben": 5, "GemischterZweck": 4, "Mietvertragscheck": 3, "Kundgebung": 7, "KennzeichenMiete": 6, "Verjaehrungsfristen": 4, "FahrlaessigeToetung": 6, "ErbeUndStiften": 1, "Koerperverletzung": 6, "Mutterschutz": 1, "Bemessung": 2, "Zulassung": 6, "Drohnen": 6, "Vermoegen": 3, "Wegzug": 5, "Wertpapiere": 5, "Denkmalschutz": 3, "Volksbegehren": 7, "FundUndVerjaehrung": 4, "Adoption": 1, "Unfallversicherung": 2, "Krankenversicherung": 2, "Maut": 6, "Amtshaftung": 7, "Produkthaftung": 4, "Zahlungsdienste": 4, "BankenEinlagen": 4, "Verbrechensopfer": 6, "Gluecksspiel": 6, "Organspende": 1, "Asyl": 7, "Arbeitnehmerschutz": 2, "Oeffnungszeiten": 5, "Basiskonto": 4, "Wehrpflicht": 7, "Informationsfreiheit": 7, "Genossenschaftswohnung": 3, "Schenkung": 1, "Kindergarten": 2, "Grundsteuer": 3, "Kfzversicherung": 4, "Tilgung": 6, "Namensrecht": 1, "EingetragenePartnerschaft": 1, "Unterhaltsvorschuss": 1, "Weiterbildung": 2, "Behinderung": 2, "AVRAG": 2, "Finanzstrafrecht": 5, "Abgabenverfahren": 5, "Reisepass": 7, "Jagd": 4, "Pflege": 2, "AutoAbgaben": 6, "Telekom": 4, "Heizkosten": 3, "Energieausweis": 3, "Energiegemeinschaften": 3, "Parteienfinanzierung": 7, "Krypto": 5, "Suchtmittel": 6, "ORFBeitrag": 7, "Konsumentenschutz": 4, "Gewaehrleistung": 4, "Urlaub": 2, "Fischerei": 4, "Waffen": 6, "Strom": 3, "Verband": 5, "Leiharbeit": 2, "Hunde": 6, "Sozialhilfe": 2, "WMGZeitreihe": 2, "Aufenthalt": 7, "Lohnsteuer": 2, "Wettbewerb": 5, "Kartellrecht": 5, "Kapitalmarkt": 5, "VersicherungReise": 4, "Zivilprozess": 7, "Urheberrecht": 7, "Gewaltschutz": 6, "Strafprozess": 6, "Erwachsenenschutz": 1, "Familie": 1, "Gesellschaften": 5, "Gewerbe": 5, "GmbH": 5, "Digitales": 7, "Landesverfassungen": 7,
    "Umgruendung": 5, "Patientenrechte": 1, "Fremdenpolizei": 7, "Dienstnehmerhaftung": 2, "Unterbringung": 1, "Arzneimittel": 1, "Grundrechte": 7, "Immobiliengesellschaft": 5, "Insolvenz": 5, "Krankenstand": 2, "Miete": 3,
    "Nachbarn": 3, "WasserWald": 4, "Abfall": 4, "Raumordnung": 3, "Schadenersatz": 4, "Schulden": 4, "Schule": 2, "Sozialbeitraege": 2, "Kammerumlagen": 5, "Sozialversicherung": 2, "Studium": 2,
    "Unternehmenssteuern": 5, "Unternehmensabgaben": 5, "Bundesgebuehren": 5, "Tourismusabgaben": 5, "Gemeindeabgaben1": 5, "Gemeindeabgaben2": 5, "Landesabgaben1": 5, "Landesabgaben2": 5, "Abschluss1": 5, "Abschluss2": 5, "Verwaltungsverfahren": 6, "Wohnungseigentum": 3, "Wohnungskauf": 3, "LandarbeitsG": 2, "Personenstand": 1, "Schulorganisation": 2, "Lebensmittel": 4, "Lehrerdienstrecht": 2, "Pensionskasse": 2, "Nationalrat": 7, "Abgabenexekution": 5, "Eisenbahn": 6,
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
            seiten[schluessel] = {"titel": titel, "teile": [], "abschnitte": [], "anzahl": 0, "quellen": [],
                                  "gruppe": FRAGEN_GRUPPE.get(schluessel, 10**6)}
        return seiten[schluessel]

    for datei in sorted((ROOT / "AustrianLawLean" / "Fragen").glob("*.lean")):
        kopf = re.search(r"^# (?:Fragen:\s*)?(.+)$", datei.read_text(encoding="utf-8"), re.M)
        e = seite_fuer(datei.stem, kopf.group(1).strip() if kopf else datei.stem)
        e["quellen"].append(datei)
        for a in fragen_abschnitte(hat_docs, datei, basis="../"):
            e["teile"].append((f"<h2>{html.escape(a['titel'])}</h2>\n" if a["titel"] else "") + a["html"])
            e["anzahl"] += a["anzahl"]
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
        e["abschnitte"].append(titel)

    eintraege = []
    for e in seiten.values():
        slug = slugify(e["titel"])
        rel_url = f"fragen/{slug}.html"
        quellen = ", ".join(f'<a href="{REPO}/blob/main/{q.relative_to(ROOT).as_posix()}">'
                            f'{q.relative_to(ROOT).as_posix()}</a>' for q in e["quellen"])
        zurueck = '<p class="quelle"><a href="../fragen.html">← Alle Fragen</a></p>\n\n'
        md = (zurueck + f"# Fragen: {e['titel']}\n\n"
              "Jede Antwort ist ein Lean-Satz, den Lean bei jedem Bau des Projekts prüft. Die Antworten "
              "gelten im Modell, keine Rechtsauskunft.\n\n"
              f'<div class="fall-fragen">\n' + "\n".join(e["teile"]) + "\n"
              f'<p class="quelle">Quelle: {quellen}</p>\n</div>\n\n' + zurueck)
        themen = " · ".join(t for t in e["abschnitte"] if t != e["titel"])
        kurz = (f"{e['anzahl']} Fragen" if e["anzahl"] != 1 else "1 Frage") + (f": {themen}" if themen else "")
        eintraege.append({"sort_key": (e["gruppe"], 0, e["titel"]), "titel": e["titel"], "kurz": kurz,
                          "rel_url": rel_url, "md": md})
    return sorted(eintraege, key=lambda x: x["sort_key"])


def uebersicht_karten_html(eintraege: list[dict]) -> str:
    karten = [
        f'<a class="entry-card" href="{html.escape(e["rel_url"])}">'
        f'<b>{html.escape(e["titel"])}</b>'
        f'<span>{html.escape(e["kurz"])}</span></a>'
        for e in eintraege
    ]
    return f'<div class="entry">{"".join(karten)}</div>'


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
    return (f'<p class="kennzahl"><b>{alle}</b> Einträge, davon <b>{abgeschafft}</b> abgeschaffte Abgaben und '
            f"<b>{land}</b> Landes- und Gemeindeabgaben (davon {bund} Bundesgesetze, die übrigen aus den neun Ländern). "
            f"<b>Modelliert: {modelliert} von {alle}.</b> Die Zahl ist die Zahl der Zeilen dieser Liste, keine amtliche "
            f"Zählung (siehe unten).</p>")


def steuern_uebersicht(zeilen: list[dict]) -> str:
    teile = ["| Gruppe | Einträge | davon im Modell |", "|---|---|---|"]
    for gruppe in STEUER_GRUPPEN:
        drin = [z for z in zeilen if z["gruppe"] == gruppe]
        if drin:
            teile.append(f"| {gruppe} | {len(drin)} | {sum(1 for z in drin if z['module'])} |")
    alle, _, modelliert = steuern_zahlen(zeilen)
    teile.append(f"| **Zusammen** | **{alle}** | **{modelliert}** |")
    return "\n".join(teile)


def steuern_laender(zeilen: list[dict]) -> str:
    """Landes- und Gemeindeabgaben je Land (Tabelle für `steuern.md`)."""
    teile = ["| Land | Landesabgaben | Gemeindeabgaben | Zusammen |", "|---|---|---|---|"]
    summen = [0, 0]
    for land in STEUER_LAENDER:
        la = sum(1 for z in zeilen if z.get("land") == land and z["gruppe"] == "Landesabgaben")
        ge = sum(1 for z in zeilen if z.get("land") == land and z["gruppe"] == "Gemeindeabgaben")
        summen[0] += la
        summen[1] += ge
        teile.append(f"| {land} | {la} | {ge} | {la + ge} |")
    teile.append(f"| **Zusammen** | **{summen[0]}** | **{summen[1]}** | **{sum(summen)}** |")
    return "\n".join(teile)


def steuern_tabelle(drin: list[dict], modul_seiten: dict[str, str]) -> str:
    """Eine Tabelle: Name (mit „auch genannt“), Rechtsgrundlage, Satz, Erhebung, im Modell.
    Auf schmalen Bildschirmen stapelt `style.css` die Zellen (Beschriftung aus `data-label`)."""
    e = html.escape
    reihen = []
    for z in sorted(drin, key=lambda x: x["name"]):
        grundlage = "<br>".join(
            f'<a class="ris" href="{e(g["url"])}">{e(g["kurz"])} {e(g["norm"])}</a>' for g in z["grundlage"])
        satz = e(z["satz"]) if z["satz"] else '<span class="leer">nicht angegeben</span>'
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
                  f'<p class="quelle">Aufnahme in die Liste: {e(z["quelle"])}</p></details>')
        reihen.append(
            f'<tr><td data-label="Name"><b>{e(z["name"])}</b>{auch}{detail}</td>'
            f'<td data-label="Rechtsgrundlage">{grundlage}</td>'
            f'<td data-label="Satz oder Betrag">{satz}</td>'
            f'<td data-label="Erhebung und Ertrag">{erhebung}</td>'
            f'<td data-label="Im Modell">{modell}</td></tr>')
    return ('<table class="steuern"><thead><tr><th>Name</th><th>Rechtsgrundlage</th>'
            '<th>Satz oder Betrag</th><th>Erhebung und Ertrag</th><th>Im Modell</th></tr></thead><tbody>'
            + "".join(reihen) + "</tbody></table>\n")  # den Rahmen `table-wrap` setzt md_zu_html


def steuern_html(zeilen: list[dict], modul_seiten: dict[str, str]) -> str:
    """Je Gruppe eine Überschrift und eine Tabelle; die Landes- und Gemeindeabgaben je Land mit eigener
    Unterüberschrift und Tabelle."""
    e = html.escape
    teile = []
    for gruppe in STEUER_GRUPPEN:
        drin = [z for z in zeilen if z["gruppe"] == gruppe]
        if not drin:
            continue
        modelliert = sum(1 for z in drin if z["module"])
        teile.append(f"\n## {e(gruppe)}\n\n{len(drin)} Einträge, davon {modelliert} im Modell.\n")
        if gruppe in STEUER_LAND_GRUPPEN:
            for land in STEUER_LAENDER:
                im_land = [z for z in drin if z["land"] == land]
                if im_land:
                    kopf = "Bundesweit, Bundesgesetze" if land == "Bundesweit" else land
                    teile.append(f"\n### {e(kopf)}: {e(gruppe)}\n\n{len(im_land)} Einträge.\n")
                    teile.append(steuern_tabelle(im_land, modul_seiten))
        else:
            teile.append(steuern_tabelle(drin, modul_seiten))
    return "\n".join(teile)


# --- Gerüst ----------------------------------------------------------------------------------------


def einstieg(hat_docs: bool, hat_leanviz: bool) -> str:
    karten = ['<a class="entry-card" href="inhalt.html"><b>Was bisher erfasst ist</b>'
              '<span>vollständige Tabelle aller formalisierten Gesetze, Bestimmungen und wichtigsten Sätze</span></a>',
              '<a class="entry-card" href="befunde.html"><b>Befunde</b>'
              '<span>was beim Formalisieren sichtbar wird: Stichtage, Rundungen, Grenzfälle, nach Themen '
              'geordnet</span></a>',
              '<a class="entry-card" href="spannungen.html"><b>Spannungen</b>'
              '<span>wo Wortlaut, Materialien und Rechtsprechung auseinandergehen, und welcher Lesart das '
              'Modell folgt</span></a>',
              '<a class="entry-card" href="fragen.html"><b>Fragen</b>'
              '<span>eine Frage wird zur Aussage, die Antwort zum Beweis: wie das geht, mit Beispielen</span></a>',
              '<a class="entry-card" href="faelle.html"><b>Fälle</b>'
              '<span>ein Sachverhalt wie in einer Prüfung, gelöst über mehrere Gesetze und Urteile des OGH, '
              'jeder Schritt bewiesen</span></a>',
              '<a class="entry-card" href="praxisfaelle.html"><b>Praxisfälle</b>'
              '<span>entschiedene Fälle aus der echten Welt (OGH, VwGH, VfGH), im Modell nachgerechnet und mit '
              'dem Spruch verglichen</span></a>',
              '<a class="entry-card" href="steuern.html"><b>Steuern und Abgaben</b>'
              '<span>alle Steuern, Abgaben und Gebühren mit Gesetz, Paragraph und Link, und ob sie im Modell '
              'nachgerechnet sind</span></a>',
              '<a class="entry-card" href="pruefungen.html"><b>Prüfungen</b>'
              '<span>ein Dokument (etwa Vereinsstatuten) als Datenstruktur auf Vollständigkeit und '
              'Rechtskonformität geprüft</span></a>']
    if hat_docs:
        karten.append('<a class="entry-card" href="docs/AustrianLawLean.html"><b>API-Dokumentation</b>'
                      '<span>jede Datei, Definition und jeder Satz mit Aussage und Erläuterung, '
                      'erzeugt mit doc-gen4</span></a>')
    if hat_leanviz:
        karten.append('<a class="entry-card" href="leanviz/"><b>Deklarationskarte</b>'
                      '<span>alle Definitionen und Sätze als Karte: was jede verwendet und was sie verwendet, '
                      'erzeugt mit LeanViz</span></a>')
    return f'<div class="entry">{"".join(karten)}</div>'


def kennzahlen() -> str:
    stand = json.loads((ROOT / "stand.json").read_text(encoding="utf-8"))
    normen = stand.get("normen", [])
    gesetze = {(n.get("land"), n["kurz"]) for n in normen}
    lean_dateien = list((ROOT / "AustrianLawLean").rglob("*.lean"))
    saetze = sum(
        len(re.findall(r"^\s*theorem\s+", f.read_text(encoding="utf-8"), re.M))
        for f in lean_dateien
    )
    praxisfaelle = len(list((ROOT / "AustrianLawLean" / "Praxisfaelle").glob("*.lean")))
    return (
        f"{len(lean_dateien)} Lean-Module, {len(normen)} Bestimmungen aus "
        f"{len(gesetze)} Gesetzen und Verordnungen sowie {saetze} bewiesene Sätze, "
        f"darunter {praxisfaelle} Praxisfälle (entschiedene Fälle, im Modell nachgerechnet); in der Übersicht "
        f"[Steuern und Abgaben](steuern.html) stehen {steuern_kennzahl_text(steuern_laden())}"
    )


def rechtsstand() -> str:
    stand = datetime.date.fromisoformat(json.loads((ROOT / "stand.json").read_text(encoding="utf-8"))["stand"])
    monate = ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September",
              "Oktober", "November", "Dezember"]
    return f"{stand.day}. {monate[stand.month - 1]} {stand.year}"


def seite(titel: str, body: str, aktuell: str, hat_docs: bool, hat_leanviz: bool,
          basis: str = "") -> str:
    nav = [f'<a href="{basis}{a}"{" class=current" if a == aktuell else ""}>{n}</a>' for _, a, n in SEITEN]
    if hat_docs:
        nav.append(f'<a href="{basis}docs/index.html">API-Dokumentation</a>')
    if hat_leanviz:
        nav.append(f'<a href="{basis}leanviz/">Deklarationskarte</a>')
    nav.append(f'<a href="{REPO}">GitHub</a>')
    kopf = TITEL if titel == TITEL else f"{titel} · {TITEL}"
    return f"""<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(kopf)}</title>
<link rel="stylesheet" href="{basis}style.css">
</head>
<body>
<header>
  <a class="brand" href="{basis}index.html">{TITEL}</a>
  <nav>{' '.join(nav)}</nav>
</header>
<div class="hinweis">Inoffizielles Hobbyprojekt, keine Rechtsauskunft.
  <a href="{basis}index.html#haftungsausschluss">Haftungsausschluss</a></div>
<main>
{body}
</main>
<footer>
  Inoffiziell, keine Rechtsauskunft. Rechtsstand {rechtsstand()}. Erzeugt aus dem Repository
  <a href="{REPO}">haraldschilly/austrian-law-lean</a>, Apache-2.0.
  Gesetzestexte: RIS, CC BY 4.0.
</footer>
</body>
</html>
"""


# --- Ausprobieren: der Mietvertrags-Check mit Eingabe, Befehl und echter Ausgabe ---------------------------

AUSPROBIEREN_MODUL = ROOT / "AustrianLawLean" / "Pruefungen" / "Mietvertragscheck.lean"
AUSPROBIEREN_BEISPIEL = ROOT / "site" / "beispiele" / "MeinVertrag.lean"
AUSPROBIEREN_DEFS = ("zinsAltbauWien", "beispielVertrag", "musterVertrag")


def code_block(text: str, sprache: str) -> str:
    zaun = "~~~~" if "```" in text else "```"
    return f"{zaun}{sprache}\n{text.rstrip()}\n{zaun}"


def lean_defs(datei: Path, namen: tuple[str, ...]) -> str:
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
    """Die `#eval`-Befehle einer Lean-Datei samt Fortsetzungszeilen."""
    zeilen = datei.read_text(encoding="utf-8").splitlines()
    aus, drin = [], False
    for z in zeilen:
        if z.startswith("#eval"):
            drin = True
        elif not z.startswith(" "):
            drin = False
        if drin:
            aus.append(z)
    return "\n".join(aus)


def ausprobieren_ersetzen(text: str, ausgaben: Path | None) -> str:
    """Füllt die Platzhalter von site/ausprobieren.md. `ausgaben` enthält `mietvertragscheck.txt` und
    `meinvertrag.txt`, die Ausgaben von `lake env lean` auf den beiden Dateien (in der CI erzeugt)."""
    if "<!-- AUSPROBIEREN_" not in text:
        return text
    text = text.replace("<!-- AUSPROBIEREN_LEAN -->", code_block(lean_defs(AUSPROBIEREN_MODUL, AUSPROBIEREN_DEFS), "lean"))
    text = text.replace("<!-- AUSPROBIEREN_EVAL -->", code_block(lean_evals(AUSPROBIEREN_MODUL), "lean"))
    text = text.replace("<!-- AUSPROBIEREN_MEIN_QUELLE -->",
                        code_block(AUSPROBIEREN_BEISPIEL.read_text(encoding="utf-8"), "lean"))
    if ausgaben is None:
        hinweis = ("*Die Ausgabe erzeugt Lean beim Bau der Webseite (`site/build.py --ausprobieren`); "
                   "in diesem Bau fehlt sie.*")
        return re.sub(r"<!-- AUSPROBIEREN_[A-Z_0-9]+ -->", hinweis, text)
    mv = (ausgaben / "mietvertragscheck.txt").read_text(encoding="utf-8")
    teile = re.split(r"(?m)^(?=PRÜFBERICHT:)", mv)
    formular, berichte = teile[0], teile[1:]
    if not formular.startswith("MIETVERTRAG") or len(berichte) != 3:
        raise SystemExit("Ausprobieren: unerwartete Ausgabe des Mietvertrags-Checks "
                         f"({len(berichte)} Berichte statt 3)")
    text = text.replace("<!-- AUSPROBIEREN_FORMULAR -->", code_block(formular, "text"))
    for i, b in enumerate(berichte, 1):
        text = text.replace(f"<!-- AUSPROBIEREN_BERICHT_{i} -->", code_block(b, "text"))
    mein = (ausgaben / "meinvertrag.txt").read_text(encoding="utf-8")
    return text.replace("<!-- AUSPROBIEREN_MEIN_AUSGABE -->", code_block(mein, "text"))


def umfang_karte_block() -> str:
    """Interaktive Karte (Treemap) aller geltenden RIS-Dokumente je Gesetz; Daten aus `site/umfang.json`
    (`tools/ris_umfang.py`) und `stand.json`; Zeichnung in `tools/umfang_karte.py`."""
    if not (ROOT / "site" / "umfang.json").exists():
        return "<p><em>Die Zählung (site/umfang.json) fehlt noch.</em></p>"
    sys.path.insert(0, str(ROOT / "tools"))
    import umfang_karte
    umfang = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))
    stand = json.loads((ROOT / "stand.json").read_text(encoding="utf-8"))
    return umfang_karte.interaktiv(umfang, stand)


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("ausgabe", type=Path)
    p.add_argument("--api-docs", type=Path, default=None)
    p.add_argument("--leanviz", type=Path, default=None)
    p.add_argument("--ausprobieren", type=Path, default=None,
                   help="Verzeichnis mit den Ausgaben von `lake env lean` für die Seite „Ausprobieren“ "
                        "(mietvertragscheck.txt, meinvertrag.txt)")
    p.add_argument("--api-index", type=Path, default=None,
                   help="Ausgabe von `lake env lean --run verify/ApiIndex.lean`; macht Namen in <code> zu Links auf die API")
    a = p.parse_args()
    global API, API_AUSNAHMEN
    if a.api_index is not None:
        API = ApiIndex(a.api_index, a.api_docs)
        API_AUSNAHMEN = api_ausnahmen_laden()
    aus: Path = a.ausgabe
    aus.mkdir(parents=True, exist_ok=True)
    hat_docs = a.api_docs is not None
    if hat_docs:
        shutil.copytree(a.api_docs, aus / "docs", dirs_exist_ok=True)
    hat_leanviz = a.leanviz is not None
    if hat_leanviz:
        shutil.copytree(a.leanviz, aus / "leanviz", dirs_exist_ok=True)
    (aus / "style.css").write_text((ROOT / "site" / "style.css").read_text(encoding="utf-8") + highlight_css(),
                                   encoding="utf-8")
    shutil.copy(ROOT / "stand.json", aus / "stand.json")
    if (ROOT / "site" / "umfang.svg").exists():
        shutil.copy(ROOT / "site" / "umfang.svg", aus / "umfang.svg")

    fragen = fragen_seiten(hat_docs)
    faelle = sammlung_eintraege(hat_docs, "Faelle", "faelle", "Sachverhalt", "faelle.html", "Fälle")
    praxisfaelle = sammlung_eintraege(hat_docs, "Praxisfaelle", "praxisfaelle", "Sachverhalt",
                                      "praxisfaelle.html", "Praxisfälle")
    for e in praxisfaelle:  # Praxisfälle nach dem Thema des ersten importierten Moduls, innerhalb nach Nummer
        e["sort_key"] = (praxisfall_thema(ROOT / e["quelle_datei"]),) + tuple(e["sort_key"][:2]) + (e["titel"],)
    praxisfaelle.sort(key=lambda e: e["sort_key"])
    pruefungen = sammlung_eintraege(hat_docs, "Pruefungen", "pruefungen", "Geprüftes Musterdokument",
                                    "pruefungen.html", "Prüfungen")
    spannung_liste = spannung_seiten()
    inhalt_text, inhalt_liste = inhalt_seiten()
    for e in pruefungen:  # Prüfungen nach Thema, innerhalb nach Nummer
        e["sort_key"] = (PRUEFUNG_THEMA.get(Path(e["quelle_datei"]).stem, 10**6),) + tuple(e["sort_key"])
    pruefungen.sort(key=lambda e: e["sort_key"])
    befunde_text, befunde_liste = befunde_seiten((ROOT / "site" / "befunde.md").read_text(encoding="utf-8"))
    steuer_zeilen = steuern_laden()
    modul_seiten = {d: s["rel_url"] for s in inhalt_liste for d in s["dateien"]}
    steuern_tabellen = steuern_html(steuer_zeilen, modul_seiten)

    for quelle, ausgabe, _ in SEITEN:
        text = befunde_text if quelle == "site/befunde.md" else (ROOT / quelle).read_text(encoding="utf-8")
        text = text.replace("<!-- INHALT -->", inhalt_text)
        text = text.replace("<!-- PRUEFUNGEN -->", themen_karten_md(pruefungen, ("Prüfung", "Prüfungen")))
        text = text.replace("<!-- FRAGEN -->", themen_karten_md(fragen, ("Fragenseite", "Fragenseiten")))
        text = text.replace("<!-- FAELLE -->", themen_karten_md(faelle, ("Fall", "Fälle")))
        text = text.replace("<!-- PRAXISFAELLE -->", themen_karten_md(praxisfaelle, ("Praxisfall", "Praxisfälle")))
        text = text.replace("<!-- STEUERN_KENNZAHL -->", steuern_kennzahl(steuer_zeilen))
        text = text.replace("<!-- STEUERN_UEBERSICHT -->", steuern_uebersicht(steuer_zeilen))
        text = text.replace("<!-- STEUERN_LAENDER -->", steuern_laender(steuer_zeilen))
        text = text.replace("<!-- STEUERN -->", steuern_tabellen)
        text = text.replace("<!-- KENNZAHLEN -->", kennzahlen())
        text = text.replace("<!-- STAND -->", rechtsstand())
        text = ausprobieren_ersetzen(text, a.ausprobieren)
        if "<!-- SPANNUNGEN -->" in text:
            text = text.replace("<!-- SPANNUNGEN -->", spannungen_md(spannung_liste))
        titel, body = md_zu_html(text, toc=ausgabe in MIT_INHALTSVERZEICHNIS, seite=ausgabe)
        body = body.replace("<!-- EINSTIEG -->", einstieg(hat_docs, hat_leanviz))
        if "<!-- UMFANG_KARTE -->" in body:
            body = body.replace("<!-- UMFANG_KARTE -->", umfang_karte_block())
        (aus / ausgabe).write_text(seite(titel, body, ausgabe, hat_docs, hat_leanviz), encoding="utf-8")

    # Eigene Unterseiten pro Fall und pro Prüfung
    for sammlung, aktuell in ((faelle, "faelle.html"), (praxisfaelle, "praxisfaelle.html"),
                              (pruefungen, "pruefungen.html"),
                              (fragen, "fragen.html"), (spannung_liste, "spannungen.html"),
                              (befunde_liste, "befunde.html"),
                              (inhalt_liste, "inhalt.html")):
        for e in sammlung:
            ziel = aus / e["rel_url"]
            ziel.parent.mkdir(parents=True, exist_ok=True)
            titel, body = md_zu_html(e["md"], toc=True, basis="../", seite=e["rel_url"],
                                     eigenes_modul=modul_aus_datei(e.get("quelle_datei", "")),
                                     importe=frozenset(importe_aus_datei(e.get("quelle_datei", ""))))
            ziel.write_text(seite(titel, body, aktuell, hat_docs, hat_leanviz, basis="../"), encoding="utf-8")

    if API_FEHLER:
        print(f"FEHLER: {len(API_FEHLER)} Verweise auf die API sind nicht auflösbar:", file=sys.stderr)
        for f in sorted(set(API_FEHLER)):
            print("  " + f, file=sys.stderr)
        sys.exit(1)

    # GitHub Pages soll kein Jekyll über die Ausgabe von doc-gen4 laufen lassen
    (aus / ".nojekyll").write_text("", encoding="utf-8")


if __name__ == "__main__":
    main()
