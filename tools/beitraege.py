#!/usr/bin/env python3
"""Aufgabenliste und Hall of Fame aus GitHub. Keine Rechtsauskunft. Siehe README.

Der Bau liest site/mitarbeit.json offline. Nur --aktualisieren und --vergleich brauchen Netz.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import html
import json
import os
import re
import urllib.error
import urllib.request
from pathlib import Path

import aufgaben
from aufgaben import REPO

STAND_URL = "https://lean-hat-recht.at/mitarbeit.json"
DATEI = Path(__file__).resolve().parents[1] / "site" / "mitarbeit.json"
# Redaktionelle Beispiele. Neue Konten erscheinen auch ohne eigenen Kurztext.
BEISPIELE = {
    "mnoebauer": (417, "Altersgrenzen im Dienstrecht"),
    "haraldschilly": (1078, "Gesetze sortieren und filtern"),
    "caterpillr": (1063, "Veranstaltungsrecht in drei Bundesländern"),
    "pzauner": (738, "Offene Wertungen bei Adoption und Datenschutz"),
}


def zeit(wert: str) -> str:
    datum = datetime.fromisoformat(wert)
    if datum.tzinfo is None:
        raise ValueError("Zeitzone fehlt")
    return datum.astimezone(timezone.utc).strftime("%d.%m.%Y, %H:%M UTC")


def mehrzahl(n: int, eins: str, viele: str) -> str:
    return f"{n:,}".replace(",", ".") + f" {eins if n == 1 else viele}"


def uebersicht(daten: dict, zahlen: dict[str, dict[str, int]] | None = None) -> str:
    """Liste der Konten, gereiht nach Bestimmungen (`tools/beitrag_zaehlung.py`); ohne diese Zahlen nach Pull Requests."""
    zahlen = zahlen or {}
    datum = zeit(daten["stand"])
    konten = daten["beitraege"]
    nummern = [nr for prs in konten.values() for nr in prs]
    if not nummern or any(type(nr) is not int or nr <= 0 for nr in nummern) or len(set(nummern)) != len(nummern):
        raise ValueError("Fehlende, ungültige oder doppelte PR-Nummern")
    liste = [f'<p class="beitrag-stand">{mehrzahl(len(nummern), "angenommener Pull Request", "angenommene Pull Requests")}'
             f' · Stand {datum}</p>', '<ol class="beitraege">']

    def rang(eintrag: tuple[str, list[int]]) -> tuple:
        z = zahlen.get(eintrag[0], {})
        return -z.get("bestimmungen", 0), -z.get("module", 0), -len(eintrag[1]), eintrag[0].lower()

    for konto, prs in sorted(konten.items(), key=rang):
        if not re.fullmatch(r"[a-zA-Z0-9-]+", konto) or not prs:
            raise ValueError(f"GitHub-Konto oder PR-Liste prüfen: {konto!r}")
        nr, titel = BEISPIELE.get(konto, (max(prs), "Beispiel ansehen"))
        if nr not in prs:
            raise ValueError(f"Beispiel #{nr} gehört nicht zu {konto}")
        suche = f"https://github.com/{REPO}/pulls?q=is%3Apr+is%3Amerged+author%3A{konto}"
        z = zahlen.get(konto, {})
        teile = [mehrzahl(z["bestimmungen"], "Bestimmung", "Bestimmungen")] if z.get("bestimmungen") else []
        teile += [mehrzahl(z["module"], "Modul", "Module")] if z.get("module") else []
        teile.append(f'<a href="{suche}">{mehrzahl(len(prs), "PR", "PRs")}</a>')
        # die erste Zahl groß, der Rest klein darunter
        teile[0] = re.sub(r"([\d.]+)( \w+(?:</a>)?)$", r"<b>\1</b>\2", teile[0])
        rest = f'<small>{" · ".join(teile[1:])}</small>' if teile[1:] else ""
        liste.append(f'<li><div><a class="konto" href="https://github.com/{konto}">@{konto}</a>'
                     f'<a class="werk" href="https://github.com/{REPO}/pull/{nr}">{html.escape(titel)} · #{nr}</a></div>'
                     f'<div class="anzahl">{teile[0]}{rest}</div></li>')
    return "\n".join(liste + ["</ol>"])


def aufgabenliste(daten: dict) -> str:
    """Issue-Titel nur als Text und erst nach der Markdown-Verarbeitung einsetzen."""
    eintraege = daten["aufgaben"]
    frei = sum(a["status"] == "frei" for a in eintraege)
    stand = f'<p class="beitrag-stand">{frei} von {len(eintraege)} frei · Stand {zeit(daten["stand"])}</p>'
    if not eintraege:
        return (f'<p class="beitrag-stand">Stand {zeit(daten["stand"])}</p>'
                '<p class="aufgaben-leer">Derzeit hat das Projektteam keine Aufgaben freigegeben. '
                f'<a href="https://github.com/{REPO}/issues/new?template=aufgabe.md">Aufgabe vorschlagen</a></p>')

    zeilen = [stand, '<label class="aufgaben-filter" hidden><input type="checkbox"> Nur freie Aufgaben</label>',
              '<p class="aufgaben-treffer" role="status"></p>', '<ul class="aufgaben">']
    for a in sorted(eintraege, key=lambda a: a["status"] != "frei"):
        nr, art, groesse = a["nr"], a["art"], a["groesse"]
        if type(nr) is not int or nr <= 0 or art not in aufgaben.ARTEN or groesse not in aufgaben.GROESSEN:
            raise ValueError("Ungültige Aufgabe")
        zustand = a["status"]
        knopf = ""
        if zustand == "frei" and not a["prs"]:
            beschriftung = "Frei"
            knopf = (f'<button type="button" hidden data-issue="{nr}" data-art="{art}" data-groesse="{groesse}" '
                     f'aria-label="Aufgabe #{nr} auswählen">Auswählen</button>')
        elif zustand == "reserviert":
            beschriftung = f'Reserviert von @{html.escape(a["konto"])} bis {zeit(a["bis"])}'
        elif zustand == "eingereicht":
            beschriftung = f'Eingereicht von @{html.escape(a["konto"])}'
        elif zustand == "pr" and a["prs"]:
            beschriftung = "PR offen"
        else:
            raise ValueError("Ungültiger Aufgabenstatus")
        for pr in a["prs"]:
            treffer = re.fullmatch(r"(?:Draft|PR) #([1-9][0-9]*)", pr)
            if not treffer:
                raise ValueError("Ungültiger PR-Verweis")
            beschriftung += f' · <a href="https://github.com/{REPO}/pull/{treffer[1]}">{pr}</a>'
        zeilen.append(f'<li data-status="{zustand}" data-art="{art}" data-groesse="{groesse}"><div><span>{art} · {groesse}</span>'
                      f'<a class="aufgaben-titel" href="https://github.com/{REPO}/issues/{nr}">'
                      f'#{nr} {html.escape(a["titel"])}</a><span>{beschriftung}</span></div>{knopf}</li>')
    return "\n".join(zeilen + ['</ul>'])


def abholen() -> dict:
    konten: dict[str, list[int]] = {}
    for pr in aufgaben.seiten("pulls?state=closed&per_page=100"):
        if (pr["merged_at"] and pr["user"] and pr["user"]["type"] == "User"
                and pr["user"]["login"] != "ghost"):
            konten.setdefault(pr["user"]["login"], []).append(pr["number"])
    liste = aufgaben.liste()
    daten = {"stand": datetime.now(timezone.utc).isoformat(timespec="minutes"),
             "aufgaben": liste, "beitraege": {k: sorted(n) for k, n in sorted(konten.items())}}
    if os.getenv("GITHUB_SHA"):
        daten["revision"] = os.environ["GITHUB_SHA"]
    uebersicht(daten)
    aufgabenliste(daten)
    return daten


def stand_lesen() -> dict:
    return json.loads(DATEI.read_text(encoding="utf-8"))


def geaendert(neu: dict) -> bool:
    """Beim Zeitplan nur bei geändertem Inhalt oder noch unveröffentlichtem Commit bauen."""
    try:
        with urllib.request.urlopen(STAND_URL, timeout=30) as antwort:
            alt = json.load(antwort)
    except urllib.error.HTTPError as fehler:
        if fehler.code == 404:
            return True
        raise
    return any(alt.get(k) != neu.get(k) for k in ("revision", "aufgaben", "beitraege"))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    modus = parser.add_mutually_exclusive_group()
    modus.add_argument("--aktualisieren", action="store_true", help="öffentliche GitHub-Daten neu abrufen")
    modus.add_argument("--vergleich", action="store_true", help="mit dem veröffentlichten Stand vergleichen")
    args = parser.parse_args()
    if args.vergleich:
        print("true" if geaendert(abholen()) else "false")
    elif args.aktualisieren:
        daten = abholen()
        DATEI.write_text(json.dumps(daten, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    else:
        daten = stand_lesen()
        print(aufgabenliste(daten))
        print(uebersicht(daten))
