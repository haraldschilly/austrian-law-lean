"""Offline-Tests zu Aufgabenliste und Hall of Fame. Keine Rechtsauskunft. Siehe README."""

import io
import json
import sys
import unittest
import urllib.error
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

import beitraege  # noqa: E402
import beitrag_zaehlung  # noqa: E402


STAND = "2026-12-15T12:15:00+00:00"


class BeitraegeTest(unittest.TestCase):
    def test_alle_seiten_nur_angenommene_prs_von_konten(self):
        def pr(nr, konto, art="User", angenommen=True):
            return {"number": nr, "user": {"login": konto, "type": art} if konto else None,
                    "merged_at": "2026-12-01" if angenommen else None}

        erste = [pr(nr, "eins") for nr in range(100, 0, -1)]
        zweite = [pr(101, "zwei"), pr(102, "bot", "Bot"), pr(103, None), pr(104, "drei", angenommen=False),
                  pr(105, "ghost")]
        seiten = json.dumps([erste, zweite])
        with patch("subprocess.check_output", side_effect=[seiten, "[[]]"]) as abruf:
            daten = beitraege.abholen()
        self.assertEqual(daten["beitraege"], {"eins": list(range(1, 101)), "zwei": [101]})
        self.assertEqual(daten["aufgaben"], [])
        self.assertIn("--paginate", abruf.call_args_list[0].args[0])
        self.assertIn("keine Aufgaben freigegeben", beitraege.aufgabenliste(daten))

    def test_vergleich_ohne_reinen_zeitwechsel(self):
        alt = dict(stand=STAND, revision="a", aufgaben=[], beitraege={"a": [1]})
        for delta, erwartet in [({"stand": "2026-12-16T00:00+00:00"}, False), ({"revision": "b"}, True),
                                ({"aufgaben": [{"nr": 1}]}, True), ({"beitraege": {"a": [1, 2]}}, True)]:
            with self.subTest(delta=delta), patch("urllib.request.urlopen", return_value=io.BytesIO(json.dumps(alt).encode())):
                self.assertEqual(beitraege.geaendert({**alt, **delta}), erwartet)

    def test_erstveroeffentlichung_und_netzfehler(self):
        for code in (404, 503):
            with patch("urllib.request.urlopen", side_effect=urllib.error.HTTPError("url", code, "", {}, None)):
                if code == 404:
                    self.assertTrue(beitraege.geaendert({}))
                else:
                    with self.assertRaises(urllib.error.HTTPError):
                        beitraege.geaendert({})

    def test_aufgaben_auswahl_und_sichere_titel(self):
        aufgabe = dict(art="Lean", groesse="M", titel='Prüfe <script> & "Text"', prs=[])
        liste = [dict(aufgabe, nr=1, status="reserviert", konto="eins", bis=STAND),
                 dict(aufgabe, nr=2, status="eingereicht", konto="zwei"),
                 dict(aufgabe, nr=3, status="pr", prs=["Draft #5", "PR #6"]),
                 dict(aufgabe, nr=4, status="frei")]
        html = beitraege.aufgabenliste({"stand": STAND, "aufgaben": liste})
        self.assertIn("1 von 4 frei", html)
        self.assertLess(html.index("/issues/4"), html.index("/issues/1"))
        self.assertIn("Reserviert von @eins bis 15.12.2026, 12:15 UTC", html)
        self.assertIn("Eingereicht von @zwei", html)
        self.assertIn('/pull/5">Draft #5', html)
        self.assertIn('/pull/6">PR #6', html)
        self.assertEqual(html.count("data-issue="), 1)
        self.assertIn('data-issue="4" data-art="Lean" data-groesse="M"', html)
        self.assertNotIn("<script>", html)
        self.assertIn("&lt;script&gt; &amp;", html)
        # Art und Größe je Eintrag für den Filter auf der Seite; die Trefferzeile ist ohne JavaScript leer
        self.assertEqual(html.count('data-art="Lean" data-groesse="M"><div>'), 4)
        self.assertIn('<p class="aufgaben-treffer" role="status"></p>', html)
        for delta in [dict(prs=["PR #2"]), dict(status="unbekannt"), dict(nr=-1), dict(art="Test")]:
            with self.subTest(delta=delta), self.assertRaises(ValueError):
                beitraege.aufgabenliste({"stand": STAND, "aufgaben": [{**liste[-1], **delta}]})

    def test_anzahl_reihenfolge_und_beispiel(self):
        daten = {"stand": STAND, "beitraege": {"b": [8], "a": [9], "c": [3, 5]}}
        html = beitraege.uebersicht(daten)
        self.assertIn("4 angenommene Pull Requests", html)
        self.assertLess(html.index("@c"), html.index("@a"))
        self.assertLess(html.index("@a"), html.index("@b"))
        self.assertIn("/pull/5", html)
        self.assertIn("author%3Ac", html)
        self.assertIn("<b>1</b> PR</a>", html)

    def test_fehlerhafte_daten(self):
        for konten in ({}, {"a": [1], "b": [1]}, {"a": [-1]}, {'"': [1]}, {"a": [1], "b": []}):
            with self.subTest(konten=konten), self.assertRaises(ValueError):
                beitraege.uebersicht({"stand": STAND, "beitraege": konten})

    def test_zuordnung_der_beispiele(self):
        with patch.dict(beitraege.BEISPIELE, {"konto": (10, "Beispiel")}):
            with self.assertRaises(ValueError):
                beitraege.uebersicht({"stand": STAND, "beitraege": {"konto": [11]}})

    def test_stand_offline(self):
        with patch("subprocess.check_output", side_effect=AssertionError):
            daten = beitraege.stand_lesen()
            self.assertEqual(beitraege.uebersicht(daten).count('<li>'), len(daten["beitraege"]))


if __name__ == "__main__":
    unittest.main()

    def test_reihung_nach_bestimmungen(self):
        daten = {"stand": STAND, "beitraege": {"a": [1, 2, 3], "b": [4], "c": [5]}}
        html = beitraege.uebersicht(daten, {"a": {"bestimmungen": 0, "module": 1}, "b": {"bestimmungen": 1234, "module": 2}})
        self.assertLess(html.index("@b"), html.index("@a"))
        self.assertLess(html.index("@a"), html.index("@c"))
        self.assertIn("<b>1.234</b> Bestimmungen<small>2 Module · ", html)
        self.assertIn("<b>1</b> Modul<small>", html)
        self.assertNotIn("0 Bestimmungen", html)

    def test_konto_je_commit(self):
        # main: 1 - 5 - 6; Zweig von „eins“: 1 - 2 - 4 mit dem eingemischten Zweig 3 von „zwei“; 7 ohne Pull Request
        commits = [("1", [], "Wer", "w@x", "Anfang"), ("3", ["1"], "Wer", "w@x", "innen"),
                   ("2", ["1"], "Wer", "w@x", "außen"), ("4", ["2", "3"], "Wer", "w@x", "Merge PR #2: innen"),
                   ("5", ["1"], "Wer", "w@x", "Nachtrag zu #1"), ("6", ["5", "4"], "Wer", "w@x", "Merge #1 von eins"),
                   ("7", ["6"], "Neu", "12+Zwei@users.noreply.github.com", "direkt"),
                   ("8", ["7"], "Wer", "w@x", "alles in einem (#1)")]
        konto = beitrag_zaehlung.konto_je_commit(commits, {"eins": [1], "zwei": [2]})
        besitzer = beitraege.REPO.split("/")[0]
        self.assertEqual(konto, {"1": besitzer, "2": "eins", "3": "zwei", "4": "eins", "5": besitzer, "6": besitzer,
                                 "7": "zwei", "8": "eins"})

    def test_erster_commit_zaehlt(self):
        a, b = "a" * 40, "b" * 40
        stand = f'C {b}\n+++ b/stand/X.json\n+  "dokumentnummer": "NOR12345678",\n+ "NOR99999999"\n'.encode()
        lean = f"C {a}\n+++ b/L/X.lean\n+/-- NOR12345678 -/\n-NOR87654321\nC {b}\n+++ b/L/X.lean\n+LOO40012345\n".encode()
        zahlen = beitrag_zaehlung.auswerten([stand, lean], {a: 0, b: 1}, {a: "eins", b: "zwei"},
                                            {"NOR12345678", "NOR87654321", "LOO40012345"}, {"L/X.lean"})
        self.assertEqual(zahlen, {"eins": {"bestimmungen": 1, "module": 1}, "zwei": {"bestimmungen": 1, "module": 1}})

    def test_ohne_geschichte(self):
        with patch.object(beitrag_zaehlung, "git", return_value=b"true\n"):
            self.assertIsNone(beitrag_zaehlung.zaehlen({"eins": [1]}))
