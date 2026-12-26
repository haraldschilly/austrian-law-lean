#!/usr/bin/env python3
"""Zählt je GitHub-Konto, wie viele Bestimmungen es als Erstes ins Projekt gebracht hat. Keine Rechtsauskunft. Siehe README.

Quelle ist allein die Git-Geschichte, ohne Netz. Eine Bestimmung aus `stand/` gehört dem Konto, in dessen Commit ihre
RIS-Dokumentnummer zuerst in `stand/` oder in einem Lean-Modul steht. Welcher Pull Request einen Commit gebracht hat,
sagen die Merge-Commits (`#N` im Titel); das Konto dazu steht in `site/mitarbeit.json`. Commits ohne Pull Request
zählen nach Autor, sonst für das Konto des Repos.

Näherung: Eine neue Fassung mit neuer Dokumentnummer zählt für das Konto, das sie nachzieht; wer eine schon
erfasste Bestimmung vertieft, bekommt sie nicht noch einmal. Dafür gibt es die Zahl der bearbeiteten Module.
"""
from __future__ import annotations

from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import re
import subprocess

from aufgaben import REPO
import stand_daten

ROOT = Path(__file__).resolve().parents[1]
ZEILE = re.compile(rb"^(?:C ([0-9a-f]{40})$|\+\+\+ b/(.+)$|\+(?!\+\+ )(.+)$)", re.M)
NUMMER = re.compile(rb"\b[A-Z]{3}[A-Z0-9_]*[0-9]{5}\w*")


def git(*args: str, root: Path = ROOT) -> bytes:
    return subprocess.run(["git", *args], cwd=root, capture_output=True, check=True).stdout


def konto_je_commit(commits: list[tuple[str, list[str], str, str, str]], konten: dict[str, list[int]]) -> dict[str, str]:
    """Commit → Konto. `commits`: (Hash, Eltern, Name, E-Mail, Titel), Eltern vor Kindern."""
    zu_pr = {nr: konto for konto, prs in konten.items() for nr in prs}
    bekannt = {konto.lower(): konto for konto in konten}
    eltern = {c[0]: c[1] for c in commits}
    konto: dict[str, str] = {}

    def vorfahren(start: str, stopp: set[str]) -> set[str]:
        gesehen, offen = set(), [start]
        while offen:
            h = offen.pop()
            if h in gesehen or h in stopp or h not in eltern:
                continue
            gesehen.add(h)
            offen += eltern[h]
        return gesehen

    for h, vor, _, _, titel in commits:  # ältere Merges zuerst: der innerste Pull Request gewinnt
        nr = next((int(n) for n in re.findall(r"#(\d+)", titel) if int(n) in zu_pr), None)
        if nr is None:
            continue
        if len(vor) > 1:
            basis = vorfahren(vor[0], set())
            for c in vorfahren(vor[1], basis):
                konto.setdefault(c, zu_pr[nr])
        elif titel.endswith(f"(#{nr})"):  # von GitHub zu einem Commit zusammengefasst
            konto.setdefault(h, zu_pr[nr])
    for h, _, name, mail, _ in commits:
        login = re.fullmatch(r"(?:\d+\+)?([^@]+)@users\.noreply\.github\.com", mail)
        konto.setdefault(h, bekannt.get(name.lower()) or (login and bekannt.get(login[1].lower())) or REPO.split("/")[0])
    return konto


def auswerten(protokolle: list[bytes], reihe: dict[str, int], konto: dict[str, str], nummern: set[str],
              module: set[str]) -> dict[str, dict[str, int]]:
    """Protokolle von `git log -p` → {Konto: {"bestimmungen": …, "module": …}}."""
    zuerst: dict[str, str] = {}
    bearbeitet: dict[str, set[str]] = {}
    for text in protokolle:
        commit = ""
        for m in ZEILE.finditer(text):
            if m[1]:
                commit = m[1].decode()
            elif m[2]:
                datei = m[2].decode("utf-8", "replace")
                if datei in module:
                    bearbeitet.setdefault(konto[commit], set()).add(datei)
            else:
                for n in NUMMER.findall(m[3]):
                    nr = n.decode("utf-8", "replace")
                    if nr in nummern and (nr not in zuerst or reihe[commit] < reihe[zuerst[nr]]):
                        zuerst[nr] = commit
    zahlen = {k: {"bestimmungen": 0, "module": len(d)} for k, d in bearbeitet.items()}
    for commit in zuerst.values():
        zahlen.setdefault(konto[commit], {"bestimmungen": 0, "module": 0})["bestimmungen"] += 1
    return zahlen


def zaehlen(konten: dict[str, list[int]], root: Path = ROOT) -> dict[str, dict[str, int]] | None:
    """Zahlen je Konto; `None` ohne vollständige Git-Geschichte (flacher Klon, Archiv)."""
    try:
        if git("rev-parse", "--is-shallow-repository", root=root).strip() != b"false":
            return None
        roh = git("log", "--topo-order", "--reverse", "--format=%H%x09%P%x09%an%x09%ae%x09%s", root=root)
    except (OSError, subprocess.CalledProcessError):
        return None
    commits = []
    for zeile in roh.decode("utf-8", "replace").split("\n")[:-1]:
        h, vor, name, mail, titel = zeile.split("\t", 4)
        commits.append((h, vor.split(), name, mail, titel))
    log = ("-c", "core.quotepath=off", "log", "--topo-order", "--reverse", "-p", "-U0", "--no-renames", "--no-color",
           "--no-ext-diff", "--src-prefix=a/", "--dst-prefix=b/", "--format=C %H", "--")
    with ThreadPoolExecutor(2) as pool:  # zwei Git-Prozesse nebeneinander: rund halbe Zeit
        protokolle = list(pool.map(lambda pfade: git(*log, *pfade, root=root),
                                   (("stand", "stand.json"), ("AustrianLawLean",))))
    nummern = {n["dokumentnummer"] for n in stand_daten.laden(root)["normen"] if n.get("dokumentnummer")}
    module = {p.relative_to(root).as_posix() for p in (root / "AustrianLawLean").rglob("*.lean")}
    return auswerten(protokolle, {c[0]: i for i, c in enumerate(commits)}, konto_je_commit(commits, konten), nummern, module)


if __name__ == "__main__":
    daten = json.loads((ROOT / "site" / "mitarbeit.json").read_text(encoding="utf-8"))
    for name, z in sorted((zaehlen(daten["beitraege"]) or {}).items(), key=lambda e: -e[1]["bestimmungen"]):
        print(f"{z['bestimmungen']:6} Bestimmungen  {z['module']:5} Module  {name}")
