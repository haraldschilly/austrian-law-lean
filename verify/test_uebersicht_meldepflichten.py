#!/usr/bin/env python3
"""Die Zellen der Seite site/meldepflichten.md gegen das Lean-Modul `Meldepflichten/Uebersicht.lean` (Fristen der Zeilen, die
Aussagen aller Sätze wörtlich) und
gegen die hier festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen. `--summen` druckt neue Prüfsummen."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/meldepflichten.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Meldepflichten/Uebersicht.lean").read_text(encoding="utf-8")
KOPF = "| Was ist passiert | Wem melden | Bis wann | Wer muss | Gesetz und Modell |"
ABSCHNITTE = ["Umzug", "Kind", "Heirat, Scheidung, Name", "Arbeit und Krankheit", "Änderungen bei Leistungen", "Todesfall",
              "Fund, Schenkung, Verlust"]
ZEILEN_JE_ABSCHNITT = [9, 9, 7, 7, 6, 6, 17]

# (Abschnitt, Zeile in diesem Abschnitt ab 1) → (Satz des Moduls, was er enthalten muss, was in „Bis wann“ stehen muss).
# Zeilen ohne Eintrag stützen sich nur auf den RIS-Verweis (siehe SOLL_NUR_RIS).
AUS_MODUL = {
    (0, 1): ("umzug_anmelden", "(10 + 3) = .rechtzeitig", "innerhalb von drei Tagen"),
    (0, 2): ("umzug_abmelden", "(10 - 3) = true", "drei Tage davor bis drei Tage danach"),
    (0, 3): ("umzug_ummelden", "⟨2027, 4, 10⟩ = .ja", "binnen eines Monats"),
    (0, 4): ("umzug_unterkunftgeber", ".tage 14", "binnen 14 Tagen"),
    (0, 5): ("umzug_auto", ".anzeigen (.wochen 1)", "binnen einer Woche"),
    (0, 6): ("umzug_auto", "true false = .abmelden", "Eine Frist nennt die Bestimmung nicht"),
    (0, 7): ("umzug_orf", "some .unverzueglich", "unverzüglich"),
    (0, 8): ("umzug_ams", "tagNr 2026 12 14", "spätestens eine Woche"),
    (0, 9): ("umzug_versicherung", ".wochen 2", "binnen zwei Wochen"),
    (1, 1): ("kind_anzeige", "100 + 7", "eine Woche nach der Geburt"),
    (1, 2): ("kind_vornamen", "= 40", "40 Tagen"),
    (1, 3): ("kind_meldezettel", "(10 + 3) = .rechtzeitig", "innerhalb von drei Tagen"),
    (1, 4): ("kind_familienbeihilfe", "100 - 60", "fünf Jahre"),
    (1, 5): ("kind_kbg", "fruehesterBeginn 182 = 0", "182 Tage"),
    (1, 6): ("kind_familienzeit", "antragRechtzeitig 122 = false", "121 Tagen"),
    (1, 7): ("kind_papamonat", ".monate 3", "drei Monate"),
    (1, 8): ("kind_karenz", ".wochen 8", "8 Wochen nach der Geburt"),
    (1, 9): ("kind_karenz_teilen", "monateVorEnde 3", "drei Monate vor Ende"),
    (2, 1): ("heirat_melderegister", "false = none", "Sie melden nichts"),
    (2, 2): ("heirat_melderegister", "some (.monate 1)", "binnen eines Monats"),
    (2, 3): ("heirat_auto", "= .keine", "Keine Anzeige"),
    (2, 4): ("heirat_reisepass", "eintragungUnrichtig := true", "zu entziehen"),
    (2, 5): ("familienbeihilfe_meldefrist", "tagNr 2026 12 4", "binnen eines Monats"),
    (2, 6): ("heirat_pension", ".wochen 2", "binnen zwei Wochen"),
    (2, 7): ("verlust_unverzueglich", "NAG.Meldungen.verlustFrist = .unverzueglich", "unverzüglich"),
    (3, 1): ("arbeit_krankmeldung", "meldeFrist = .unverzueglich", "ohne Verzug"),
    (3, 2): ("arbeit_schwanger", ".unverzueglich", "bekannt ist"),
    (3, 3): ("arbeit_achtwochen", "⟨2026, 12, 22⟩ = true", "vierten Woche"),
    (3, 4): ("arbeit_zuverdienst", "false .ja = .nein", "unverzüglich"),
    (3, 5): ("arbeit_aenderung", "tagNr 2026 12 14", "binnen einer Woche"),
    (3, 6): ("arbeit_ausland", "tagNr 2026 12 14", "spätestens binnen einer Woche"),
    (3, 7): ("arbeit_selbstaendig", "some (.monate 1)", "binnen einem Monat"),
    (4, 1): ("familienbeihilfe_meldefrist", "tagNr 2026 12 4", "binnen eines Monats"),
    (4, 2): ("leistungen_kbg", "+ 14) .ja = .ja", "zwei Wochen nach dem Ereignis"),
    (4, 3): ("leistungen_pflegegeld", "tagNr 2026 12 30", "binnen vier Wochen"),
    (4, 4): ("leistungen_pension", ".tage 7", "binnen sieben Tagen"),
    (4, 5): ("leistungen_ausgleichszulage", ".erwerb = .tage 7", "binnen zwei Wochen"),
    (4, 6): ("leistungen_studienbeihilfe", ".wochen 2", "binnen zwei Wochen"),
    (5, 1): ("tod_anzeige", "werktagMoFr", "folgenden Werktag"),
    (5, 3): ("tod_auto", "todFrist = none", "Eine Frist nennt die Bestimmung nicht"),
    (5, 4): ("tod_waffen", "some .unverzueglich", "unverzüglich"),
    (5, 5): ("tod_kind", "+ 31)", "31 Tagen"),
    (5, 6): ("tod_miete", "verzichtetBinnen14Tagen := true", "binnen 14 Tagen"),
    (6, 1): ("fund_anzeige", "1001 false false = true", "10 Euro"),
    (6, 2): ("fund_schenkung", "tagNr 2026 4 15", "drei Monaten"),
    (6, 3): ("verlust_unverzueglich", "FSG.Meldungen.verlustFrist = .unverzueglich", "höchstens acht Wochen"),
    (6, 4): ("verlust_unverzueglich", "KFG.Meldungen.verlustFrist = .unverzueglich", "unverzüglich"),
    (6, 5): ("verlust_unverzueglich", "vorlageZurEntwertung true = true", "zur Entwertung vorlegen"),
    (6, 6): ("fund_passverlust", "verlustBekanntgeben", "Verlust bekannt geben"),
    (6, 7): ("verlust_unverzueglich", "NAG.Meldungen.verlustFrist", "unverzüglich"),
    (6, 8): ("verlust_unverzueglich", "WaffG.Meldungen.verlustFrist", "unverzüglich"),
    (6, 9): ("fund_schaden", ".unverzueglich", "unverzüglich"),
    (6, 10): ("fund_doppelversicherung", "false true true = false", "unverzüglich, mit Namen und Versicherungssumme"),
    (6, 11): ("fund_verkauf", "VersVG.Transport.mussMelden .verkauf = some false", "Nicht nötig bei Ware mit Transportversicherung"),
    (6, 12): ("fund_brand", "⟨2026, 10, 9⟩ false = .nein", "binnen drei Tagen"),
    (6, 13): ("fund_hagel", "⟨2026, 7, 13⟩ false = .nein", "binnen vier Tagen"),
    (6, 14): ("fund_tier", "true false true = true", "unverzüglich, sobald Sie davon wissen"),
    (6, 15): ("fund_schiff", "true true false = true", "auch wenn Sie selbst nichts bekommen"),
    (6, 16): ("fund_haftpflicht", "⟨2026, 10, 14⟩ false = .nein", "binnen einer Woche absenden"),
    (6, 17): ("fund_geschaedigt", "⟨2026, 10, 21⟩ ⟨2026, 10, 21⟩ false (.text true) = .nein", "binnen zwei Wochen ankommen"),
}
# Zeilen ohne Satz im Übersichtsmodul: nur der RIS-Verweis, ohne Modell.
SOLL_NUR_RIS = {(5, 2)}

# Die Aussagen aller Sätze wörtlich (Leerraum zusammengezogen): Wer eine Konjunktion streicht oder ändert, fällt hier auf.
SOLL_SAETZE = {
    "umzug_anmelden": "MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧ MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet",
    "umzug_abmelden": "MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 - 3) = true ∧ MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 3) = true ∧ MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 4) = false",
    "umzug_ummelden": "MeldeG.Meldepflicht.ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ = .ja ∧ MeldeG.Meldepflicht.ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein",
    "umzug_unterkunftgeber": "MeldeG.Amtswege.unterkunftgeberFrist true false = some (.tage 14)",
    "umzug_auto": "KFG.Meldungen.aenderungsFolge false false = .anzeigen (.wochen 1) ∧ KFG.Meldungen.aenderungsFolge false true = .keine ∧ KFG.Meldungen.aenderungsFolge true false = .abmelden",
    "umzug_orf": "ORFBeitrG.Meldung.meldeFrist false = some .unverzueglich ∧ ORFBeitrG.Meldung.meldeFrist true = none",
    "umzug_ams": "AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14",
    "umzug_versicherung": "ASVG.Meldungen.meldeFrist .sonstige .wohnsitz = .wochen 2",
    "kind_anzeige": "PStG.Anzeige.geburtsanzeigeEnde 100 = 100 + 7",
    "kind_vornamen": "PStG.Vornamen.vornamenFristTage = 40",
    "kind_meldezettel": "MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧ MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet",
    "kind_familienbeihilfe": "FLAG.Familienbeihilfe.ersterBezugsmonat 100 0 = 100 - 60",
    "kind_kbg": "KBGG.PauschalesKinderbetreuungsgeldKonto.fruehesterBeginn (182 + 1) = 1 ∧ KBGG.PauschalesKinderbetreuungsgeldKonto.fruehesterBeginn 182 = 0",
    "kind_familienzeit": "FamZeitbG.Anspruch.antragRechtzeitig 121 = true ∧ FamZeitbG.Anspruch.antragRechtzeitig 122 = false",
    "kind_papamonat": "VKG.Meldungen.frist .vorankuendigungPapamonat = .monate 3 ∧ VKG.Meldungen.frist .geburt = .unverzueglich ∧ VKG.Meldungen.frist .antrittPapamonat = .wochen 1 ∧ VKG.Meldungen.papamonatMitteilungen true = [.geburt, .antrittPapamonat]",
    "kind_karenz": "MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 5⟩ = true ∧ MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 6⟩ = false ∧ MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 2⟩ = true ∧ MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 3⟩ = false ∧ VKG.Meldungen.frist .karenz = .wochen 8",
    "kind_karenz_teilen": "MSchG.Meldungen.teilungsFrist false 6 = .monateVorEnde 3 ∧ MSchG.Meldungen.teilungsFrist true 2 = .bisEndeSchutzfrist ∧ VKG.Meldungen.teilungsFrist false 6 = .monateVorEnde 3 ∧ VKG.Meldungen.teilungsFrist true 2 = .bisEndeSchutzfrist ∧ MSchG.Meldungen.verlaengerungVorlaufMonate 6 = 3 ∧ MSchG.Meldungen.verlaengerungVorlaufMonate 2 = 2 ∧ VKG.Meldungen.verlaengerungVorlaufMonate 6 = 3 ∧ VKG.Meldungen.verlaengerungVorlaufMonate 2 = 2 ∧ MSchG.Meldungen.spaeterAntrittVorlaufMonate false = some 3 ∧ VKG.Meldungen.spaeterAntrittVorlaufMonate false = some 3",
    "heirat_melderegister": "MeldeG.Amtswege.aenderungsFrist false = none ∧ MeldeG.Amtswege.aenderungsFrist true = some (.monate 1)",
    "heirat_auto": "KFG.Meldungen.aenderungsFolge false true = .keine",
    "heirat_reisepass": "PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ { eintragungUnrichtig := true } ⟨2027, 1, 1⟩ = true ∧ PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ {} ⟨2027, 1, 1⟩ = false",
    "familienbeihilfe_meldefrist": "FLAG.Rueckforderung.meldefristEnde kalender2026 ⟨2026, 11, 4⟩ = some (tagNr 2026 12 4)",
    "heirat_pension": "ASVG.Meldungen.meldeFrist .pension .bezug = .wochen 2",
    "arbeit_krankmeldung": "EFZG.Meldung.meldeFrist = .unverzueglich ∧ EFZG.Krankenstand.entgeltTageNachSaeumnis 10 3 = 7",
    "arbeit_schwanger": "MSchG.Meldungen.schwangerschaftsFrist = .unverzueglich",
    "arbeit_achtwochen": "MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 16⟩ = true ∧ MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 22⟩ = true ∧ MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 15⟩ = false ∧ MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 23⟩ = false",
    "arbeit_zuverdienst": "AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt false .ja = .nein ∧ AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt true .ja = .ja",
    "arbeit_aenderung": "AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14",
    "arbeit_ausland": "AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14 ∧ AlVG.Ruhen.auslandNachsicht false .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .nein ∧ AlVG.Ruhen.auslandNachsicht true .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja",
    "arbeit_selbstaendig": "GSVG.Meldung.meldeFrist true false = some (.monate 1) ∧ BAO.Anzeigen.anzeigeFrist true false = some (.monate 1)",
    "leistungen_kbg": "KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 14) .ja = .ja ∧ KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 15) .ja = .nein",
    "leistungen_pflegegeld": "BPGG.AnrechnungRuhenRueckforderung.anzeigeEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 30)",
    "leistungen_pension": "ASVG.Meldungen.meldeFrist .pension .erwerb = .tage 7 ∧ ASVG.Meldungen.meldeFrist .krankenWochenRehaWiedereingliederung .erwerb = .tage 7 ∧ ASVG.Meldungen.meldeFrist .knappschaftOderWaisenpension .erwerb = .wochen 2",
    "leistungen_ausgleichszulage": "ASVG.Meldungen.ausgleichszulageFrist .pension .bezug = .wochen 2 ∧ ASVG.Meldungen.ausgleichszulageFrist .pension .erwerb = .tage 7",
    "leistungen_studienbeihilfe": "StudFG.Meldung.meldeFrist false false true = some (.wochen 2)",
    "tod_anzeige": "PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoFr kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = true ∧ PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoSa kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = false",
    "tod_waffen": "WaffG.Meldungen.erbfallFrist true false false = some .unverzueglich",
    "tod_kind": "KBGG.MitteilungBerichtigungRueckforderung.absehenTod .art5 (Grundlagen.Fristende.argKalender .nein) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 31) false = .abzusehen",
    "tod_auto": "KFG.Meldungen.todFrist = none",
    "tod_miete": "MRG.Eintritt.trittEin {} { verhaeltnis := .ehegatte, dringendesWohnbeduerfnis := .ja, verzichtetBinnen14Tagen := true } = .nein ∧ MRG.Eintritt.trittEin {} { verhaeltnis := .ehegatte, dringendesWohnbeduerfnis := .ja } = .ja",
    "fund_anzeige": "ABGB.Fund.anzeigepflicht 1001 false false = true ∧ ABGB.Fund.anzeigepflicht 1000 false false = false",
    "fund_schenkung": "BAO.Schenkungsmeldung.grenzeCent (.ehegatte false) = 5000000 ∧ BAO.Schenkungsmeldung.grenzeCent .sonstige = 1500000 ∧ BAO.Schenkungsmeldung.fristEndeTag kalender2026 ⟨2026, 1, 15⟩ = tagNr 2026 4 15 ∧ BAO.Schenkungsmeldung.fristBeginn BAO.Schenkungsmeldung.tochter2 = some ⟨2026, 10, 20⟩",
    "fund_schaden": "VersVG.Anzeige.anzeigeFrist = .unverzueglich",
    "fund_doppelversicherung": "VersVG.Doppelversicherung.richtigGemeldet true true true = true ∧ VersVG.Doppelversicherung.richtigGemeldet false true true = false ∧ VersVG.Doppelversicherung.richtigGemeldet true false true = false ∧ VersVG.Doppelversicherung.richtigGemeldet true true false = false",
    "fund_verkauf": "VersVG.Veraeusserung.leistung { VersVG.Veraeusserung.vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 14⟩ } = some .voll ∧ VersVG.Veraeusserung.leistung { VersVG.Veraeusserung.vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 15⟩ } = some .nichts ∧ VersVG.Transport.mussMelden .verkauf = some false ∧ VersVG.Tier.vertragEndet .kauf false = .ja",
    "fund_brand": "VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 8⟩ false = .ja ∧ VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ false = .nein ∧ VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ true = .ja",
    "fund_hagel": "VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 10⟩ false = .ja ∧ VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 13⟩ false = .nein ∧ VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 13⟩ true = .ja",
    "fund_tier": "VersVG.Tier.mussMelden true true false = true ∧ VersVG.Tier.mussMelden true false true = true ∧ VersVG.Tier.mussMelden true false false = false ∧ VersVG.Tier.mussMelden false true true = false",
    "fund_schiff": "VersVG.Schiff.mussMelden true true false = true ∧ VersVG.Schiff.mussMelden true false false = false ∧ VersVG.Schiff.mussMelden false true true = false",
    "fund_haftpflicht": "VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .vorfall ⟨2026, 10, 6⟩ ⟨2026, 10, 13⟩ false = .ja ∧ VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .forderung ⟨2026, 10, 6⟩ ⟨2026, 10, 14⟩ false = .nein ∧ VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .verfahren ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ false = .nein ∧ VersVG.HaftpflichtMeldung.mussMelden .forderung [.vorfall] = .ja",
    "fund_geschaedigt": "VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ ⟨2026, 10, 20⟩ false (.text true) = .ja ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ ⟨2026, 10, 21⟩ false (.text true) = .offen ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 21⟩ ⟨2026, 10, 21⟩ false (.text true) = .nein ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ true ⟨2026, 10, 5⟩ ⟨2026, 10, 19⟩ ⟨2026, 10, 19⟩ false (.text true) = .nein ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2010, 1, 1⟩ false ⟨2026, 10, 5⟩ ⟨2026, 10, 6⟩ ⟨2026, 10, 6⟩ true (.text true) = .nein",
    "fund_passverlust": "PassG.Meldung.verlustSchritt false = .verlustBekanntgeben ∧ PassG.Meldung.verlustSchritt true = .anzeigebestaetigungVorlegen",
    "verlust_unverzueglich": "FSG.Meldungen.verlustFrist = .unverzueglich ∧ KFG.Meldungen.verlustFrist = .unverzueglich ∧ PassG.Meldung.wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ ⟨2027, 1, 1⟩ = some .unverzueglich ∧ PassG.Meldung.vorlageZurEntwertung true = true ∧ NAG.Meldungen.verlustFrist = .unverzueglich ∧ WaffG.Meldungen.verlustFrist = .unverzueglich",
}

# SHA-256 (10 Stellen) je Tabellenzeile in Seitenreihenfolge. Wer eine Zeile ändert, ändert sie hier mit (nach neuem Lesen).
SOLL_ZEILEN: list[str] = ["d904e5c57b", "2ec30970c0", "a3bc44c180", "441ae91afb", "1dd3119597", "3dc5bcec56", "c7082c88a2", "a1f524109a", "d4bfe4b3d4", "bdc849ad14", "d9f0a6b8a4", "5cc1e9a8a7", "cc82314d76", "369fa77755", "c1e5bdb39b", "4d5c71ee2c", "23ddac8a70", "aa5180a0ec", "01aa3c137e", "9e6a22ab77", "1c2ec8adc7", "78483890fc", "99684e5262", "b8344f016c", "0fed6e0af9", "00a8e8fb8a", "3861d8ac55", "eb722d772c", "8ea0fe411c", "f65828ae64", "f1138c623a", "1691afa48c", "694b0192ba", "0d4ee66c58", "1d18a51169", "cb65f34e68", "354a9d4bf5", "150604934e", "2803ff97b1", "63c56956b0", "4aeccc3311", "3e038eaf50", "92025e55b2", "9556515eb5", "d7a7ac5b10", "aecab24930", "380fa1cd18", "a1a9580a6f", "8bb65e9a3e", "b15e8b7059", "ff909230d1", "c452d7bade", "654fc5f180", "67e2e18f0a", "4cedf0c2bb", "53e5779079", "711acfcc5f", "58bcfecd1f", "0881ee1823", "741cd3efe5", "914b6e08c9"]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Hinweise, Verweise, Zahlen).
SOLL_REST = "64803e2301"


def summe(s: str) -> str:
    return hashlib.sha256(s.encode("utf-8")).hexdigest()[:10]


def abschnitte() -> list[tuple[str, list[str]]]:
    aus = []
    for block in re.split(r"^## ", SEITE, flags=re.M)[1:]:
        titel, rest = block.split("\n", 1)
        aus.append((titel, [z for z in rest.split("\n") if z.startswith("|")]))
    return aus


def main() -> None:
    fehler: list[str] = []
    abs_ = abschnitte()
    if [t for t, _ in abs_] != ABSCHNITTE:
        fehler.append(f"Abschnitte: {[t for t, _ in abs_]}")
    zeilen: list[tuple[int, int, str]] = []
    for i, (titel, tz) in enumerate(abs_):
        if tz[:2] != [KOPF, "|---|---|---|---|---|"]:
            fehler.append(f"{titel}: Spaltenköpfe geändert")
        if i < len(ZEILEN_JE_ABSCHNITT) and len(tz) - 2 != ZEILEN_JE_ABSCHNITT[i]:
            fehler.append(f"{titel}: {len(tz) - 2} Zeilen statt {ZEILEN_JE_ABSCHNITT[i]}")
        zeilen += [(i, n, z) for n, z in enumerate(tz[2:], 1)]
    rest = "\n".join(z for z in SEITE.split("\n") if not z.startswith("|"))
    if "--summen" in sys.argv:
        print([summe(z) for _, _, z in zeilen])
        print(summe(rest))
        return
    if [summe(z) for _, _, z in zeilen] != SOLL_ZEILEN:
        neu = [summe(z) for _, _, z in zeilen]
        ab = [f"{ABSCHNITTE[a]} Zeile {n}" for k, (a, n, _) in enumerate(zeilen) if k >= len(SOLL_ZEILEN) or SOLL_ZEILEN[k] != neu[k]]
        fehler.append(f"Tabellenzeilen geändert: {ab[:6]} (Anzahl {len(neu)} statt {len(SOLL_ZEILEN)})")
    if summe(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert")

    for a, n, z in zeilen:
        zellen = [c.strip() for c in z.strip("|").split(" | ")]
        if len(zellen) != 5:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: {len(zellen)} Zellen")
            continue
        _, _, wann, _, gesetz = zellen
        satz = AUS_MODUL.get((a, n))
        if satz is None:
            if (a, n) not in SOLL_NUR_RIS:
                fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: weder Satz noch als reine RIS-Zeile geführt")
            continue
        name, im_satz, im_text = satz
        m = re.search(rf"^theorem {name}\b.*?(?=^/--|^theorem|^/-!|^end )", MODUL, re.M | re.S)
        if not m or im_satz not in m.group(0):
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: Satz {name} enthält `{im_satz}` nicht")
        if im_text not in wann:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: „{im_text}“ fehlt in „Bis wann“")
        if "[Modell](" not in gesetz:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: kein Modell-Verweis")

    ist = {n: " ".join(a.split()) for n, a in re.findall(r"^theorem (\w+)\s*:\s*(.*?)\s*:=\s*by\b", MODUL, re.M | re.S)}
    for name in sorted(set(ist) | set(SOLL_SAETZE)):
        if ist.get(name) != SOLL_SAETZE.get(name):
            fehler.append(f"Satz {name}: Aussage weicht von SOLL_SAETZE ab")
    stand = {e["dokumentnummer"] for p in (ROOT / "stand").glob("*.json")
             for e in json.loads(p.read_text(encoding="utf-8")).get("normen", [])}
    for url, nor1, nor2 in re.findall(r"\((https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/(NOR\d+)/(NOR\d+)\.html)\)", SEITE):
        if nor1 != nor2 or nor1 not in stand:
            fehler.append(f"RIS-Adresse: {url} (nicht in stand/ oder Nummern verschieden)")
    for url in re.findall(r"\]\((https?://[^)]*)\)", SEITE):
        if not re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/NOR\d+/NOR\d+\.html", url):
            fehler.append(f"fremde oder unvollständige Adresse: {url}")
    for pfad in re.findall(r"\]\((AustrianLawLean/[^)]*)\)", SEITE):
        if not (ROOT / pfad).is_file():
            fehler.append(f"Modul fehlt: {pfad}")

    if fehler:
        print("\n".join(fehler))
        sys.exit(1)
    print(f"OK: meldepflichten.md, {len(zeilen)} Zeilen gegen Meldepflichten/Uebersicht.lean und Prüfsummen")


if __name__ == "__main__":
    main()
