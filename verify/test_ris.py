#!/usr/bin/env python3
"""Offline-Tests für tools/ris.py und Konsistenzprüfung von stand.json.

Läuft ohne Netzwerkzugriff und ohne externe Abhängigkeiten:
    python3 verify/test_ris.py
"""

import json
import os
import re
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))

import ris  # noqa: E402


def _bgbl_doc(teil: str, nr: str, datum: str, kurztitel: str, titel: str | None = None) -> dict:
    return {
        "Data": {
            "Metadaten": {
                "Allgemein": {"DokumentUrl": f"https://www.ris.bka.gv.at/{nr}"},
                "Bundesrecht": {
                    "Kurztitel": kurztitel,
                    "Titel": titel or kurztitel,
                    "Eli": f"https://www.ris.bka.gv.at/eli/{nr}",
                    "BgblAuth": {
                        "Teil": teil,
                        "Bgblnummer": nr,
                        "Ausgabedatum": datum,
                        "Typ": "BG" if teil == "Teil1" else "Verordnung",
                    },
                },
            }
        }
    }


class TestRisTools(unittest.TestCase):
    def test_judikatur_params_suchworte(self):
        p = ris.judikatur_params(None, "bewegliches System", "Justiz", 10)
        self.assertEqual(p["Suchworte"], "bewegliches System")
        self.assertNotIn("Norm", p)
        p = ris.judikatur_params("ABGB §879", None, "Justiz", 10)
        self.assertEqual(p["Norm"], "ABGB §879")
        self.assertNotIn("Suchworte", p)
        p = ris.judikatur_params("ABGB §879", "sittenwidrig", "Vwgh", 10)
        self.assertEqual((p["Norm"], p["Suchworte"], p["Applikation"]), ("ABGB §879", "sittenwidrig", "Vwgh"))

    def test_judikatur_suchworte_ohne_norm(self):
        """`judikatur` ohne Norm, nur mit Suchworten: Abfrage ohne `Norm`, Kopfzeile nennt die Suchworte; ohne beides bricht das Werkzeug ab."""
        import contextlib
        import io
        from unittest import mock

        gesehen = {}

        def falsche_abfrage(endpunkt, params):
            gesehen.update(params, endpunkt=endpunkt)
            return 0, []

        out = io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
            self.assertEqual(ris.main(["judikatur", "--suchworte", "bewegliches System", "--gericht", "Vwgh", "--anzahl", "20"]), 0)
        self.assertEqual((gesehen["endpunkt"], gesehen["Applikation"], gesehen["DokumenteProSeite"]), ("Judikatur", "Vwgh", "Twenty"))
        self.assertEqual(gesehen["Suchworte"], "bewegliches System")
        self.assertNotIn("Norm", gesehen)
        self.assertIn("Suchworte 'bewegliches System' (Vwgh)", out.getvalue())
        self.assertNotIn("Norm '", out.getvalue())
        with contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit):
                ris.main(["judikatur"])

    def test_norm_nummer(self):
        self.assertEqual(ris.norm_nummer("§ 11a"), "11a")
        self.assertEqual(ris.norm_nummer("Art. 44"), "44")
        self.assertEqual(ris.norm_nummer("Artikel 15"), "15")
        self.assertEqual(ris.norm_nummer("§ 33"), "33")
        self.assertEqual(ris.norm_nummer("Art. 1 § 20"), "art1§20")
        self.assertEqual(ris.norm_nummer("Art. 2 § 20"), "art2§20")
        self.assertNotEqual(ris.norm_nummer("Art. 1 § 20"), ris.norm_nummer("Art. 2 § 20"))

    def test_klassifiziere_bgbl_erkennt_aktualisierung_und_neues_gesetz(self):
        cfg = {
            "normen": [
                {
                    "kurz": "MRG",
                    "dateien": ["AustrianLawLean/MRG/Mietvertrag.lean"],
                },
                {
                    "kurz": "EStG 1988",
                    "dateien": [
                        "AustrianLawLean/EStG/Tarif.lean",
                        "AustrianLawLean/EStG/Absetzbetraege.lean",
                    ],
                },
                {
                    "kurz": "WrJSchG 2002",
                    "land": "Wien",
                    "dateien": ["AustrianLawLean/WrJSchG/Verbote.lean"],
                },
            ]
        }
        docs = [
            _bgbl_doc("Teil1", "BGBl. I Nr. 101/2026", "2026-12-01",
                      "Änderung des Mietrechtsgesetzes und des ABGB",
                      "Bundesgesetz, mit dem das Mietrechtsgesetz geändert wird"),
            _bgbl_doc("Teil1", "BGBl. I Nr. 102/2026", "2026-12-02",
                      "Zeitungszustellungs-Förderungsgesetz – ZZFG",
                      "Bundesgesetz über die Förderung der Zeitungszustellung"),
            _bgbl_doc("Teil1", "BGBl. I Nr. 103/2026", "2026-12-02",
                      "Änderung des Schulunterrichtsgesetzes"),
            _bgbl_doc("Teil2", "BGBl. II Nr. 260/2026", "2026-08-31",
                      "Inflationsanpassungsverordnung 2027",
                      "Verordnung zum Einkommensteuergesetz 1988"),
        ]
        t1 = ris.klassifiziere_bgbl(docs, cfg, teil="1")
        self.assertEqual(len(t1), 3)
        self.assertEqual(t1[0]["art"], "aktualisierung")
        self.assertEqual(t1[0]["betrifft"], ["MRG"])
        self.assertEqual(t1[0]["dateien"], ["AustrianLawLean/MRG/Mietvertrag.lean"])
        self.assertEqual(t1[1]["art"], "neues_gesetz")
        self.assertEqual(t1[2]["art"], "novelle_unmodelliert")

        alle = ris.klassifiziere_bgbl(docs, cfg, teil="alle")
        self.assertEqual(len(alle), 4)
        self.assertEqual(alle[3]["art"], "aktualisierung")
        self.assertEqual(alle[3]["betrifft"], ["EStG 1988"])

    def test_stand_json_konsistent(self):
        pfad = os.path.join(ROOT, "stand.json")
        with open(pfad, encoding="utf-8") as f:
            cfg = json.load(f)

        self.assertIn("stand", cfg)
        self.assertIn("normen", cfg)
        gesehen = set()
        nor_re = re.compile(r"^(NOR|L[A-Z]{2})[0-9]{5,}$")
        for n in cfg["normen"]:
            self.assertRegex(n["dokumentnummer"], nor_re, f"Ungültige Dokumentnummer: {n}")
            schluessel = (n.get("land"), n["gesetzesnummer"], n["art"], n["nummer"])
            self.assertNotIn(schluessel, gesehen, f"Doppelter Eintrag in stand.json: {schluessel}")
            gesehen.add(schluessel)
            for df in n.get("dateien", []):
                voll = os.path.join(ROOT, df)
                self.assertTrue(os.path.isfile(voll), f"Datei aus stand.json fehlt: {df}")

        for j in cfg.get("judikatur", []):
            for df in j.get("dateien", []):
                voll = os.path.join(ROOT, df)
                self.assertTrue(os.path.isfile(voll), f"Judikatur-Datei aus stand.json fehlt: {df}")

    def test_gruppierte_gesetze_und_lokale_suche(self):
        cfg = {
            "normen": [
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "3"},
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "7"},
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "17"},
                {"kurz": "EStG 1988", "gesetzesnummer": "10004570", "art": "§", "nummer": "33"},
            ],
            "abdeckung": [
                {"kurz": "WrJSchG 2002", "land": "Wien", "gesetzesnummer": "20000267"},
            ],
        }
        gr = ris.gruppierte_gesetze(cfg)
        self.assertIn((None, "10002296"), gr)
        self.assertIn(("Wien", "20000267"), gr)
        self.assertNotIn((None, "10004570"), gr)

        docs = [
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR40194040"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "§ 3",
                                "Inkrafttretensdatum": "2018-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 117/2017",
                            }
                        },
                    }
                }
            },
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR40045767"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "Art. 44",
                                "Inkrafttretensdatum": "2004-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 100/2003",
                            }
                        },
                    }
                }
            },
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR40198599"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "Art. 1 § 20",
                                "Inkrafttretensdatum": "2018-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 153/2017",
                            }
                        },
                    }
                }
            },
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR99999999"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "Art. 2 § 20",
                                "Inkrafttretensdatum": "2018-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 153/2017",
                            }
                        },
                    }
                }
            },
        ]
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "§", "3")["nor"], "NOR40194040")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art", "44")["nor"], "NOR40045767")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art. 1 §", "20")["nor"], "NOR40198599")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art. 2 §", "20")["nor"], "NOR99999999")
        # Seit Dezember 2026 schreibt das RIS bei manchen Gesetzen „Art. 1 § 20“ statt „§ 20“: ohne genauen
        # Treffer wird bei mehreren Artikeln Art. 1 genommen, bei einem einzigen Paragraphen dieser.
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "§", "20")["nor"], "NOR40198599")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art. 3 §", "20"), None)
        umnummeriert = [docs[3]]  # nur „Art. 2 § 20“ vorhanden, gesucht „Art. 1 § 20“
        self.assertEqual(ris.norm_in_gesetz_suchen(umnummeriert, "Art. 1 §", "20")["nor"], "NOR99999999")
        self.assertIsNone(ris.norm_in_gesetz_suchen(docs, "Art", "20"))
        self.assertIsNone(ris.norm_in_gesetz_suchen(docs, "§", "44"))
        self.assertIsNone(ris.norm_in_gesetz_suchen(docs, "Art", "3"))


if __name__ == "__main__":
    unittest.main()
