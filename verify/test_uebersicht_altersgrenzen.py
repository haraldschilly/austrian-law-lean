#!/usr/bin/env python3
"""Die Zellen der Seite site/altersgrenzen.md gegen das Lean-Modul `Altersgrenzen/Uebersicht.lean` (Alter, Zeitpunkt, Thema,
Abschnitte nach Alter samt Sprungleiste, Staffel) und gegen die hier festgehaltenen Belege und Texte je Zeile."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/altersgrenzen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Altersgrenzen/Uebersicht.lean").read_text(encoding="utf-8")

AB_WANN = {"vorGeburt": "schon vor der Geburt", "geburtstag": "am Geburtstag", "tagDanach": "am Tag danach", "wahltag": "am Wahltag",
           "schuljahr": "1. September", "monatsende": "Monatsende", "stichtag": "Monatserster danach",
           "umGeburtstag": "um den Geburtstag", "september": "im September",
           "monatsbeginn": "ab Monatsbeginn", "jahresbeginn": "zu Jahresbeginn", "eintragungsende": "am letzten Eintragungstag",
           "betriebsversammlung": "am Tag der Betriebsversammlung", "ausschreibung": "am Tag der Ausschreibung"}
fehler: list[str] = []

# Je Zeile: Kennung, Linktexte (Paragraph), Dokumentnummern (bei Unionsrecht CELEX), Modulpfad(e) und Prüfsumme der ganzen Zeile samt
# Adressen. Jede Adresse muss außerdem die übliche Form zu ihrer Nummer haben (`adresse`). Alter und Zeitpunkt stehen nur im Modul
# (`alter`, `beginn`). Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ("ungeboren", "§ 22 ABGB", "NOR12017712", "ABGB/Rechtsfaehigkeit", "0e5d214ae6"),
    ("karenz", "§ 15 + § 15a + § 15b Mutterschutzgesetz", "NOR40255811 NOR40255812 NOR40255813", "MSchG/Mutterschutz", "9a625ce290"),
    ("familienbeihilfeStufe", "§ 8 Familienlastenausgleichsgesetz", "NOR40269646", "FLAG/Familienbeihilfe", "e1902cad4e"),
    ("kindergartenpflicht", "Burgenland + Kärnten + Niederösterreich + Oberösterreich + Salzburg + Steiermark + Tirol + Vorarlberg + Wien", "LBG40026986 LKT40017880 LNO40064971 LOO40019756 LSB40030582 LST40036585 LTI40051531 LVB40043028 LWI40013501", "Altersgrenzen/Uebersicht", "acd238342c"),
    ("schulbeginn", "§ 2 Schulpflichtgesetz", "NOR40197105", "SchPflG/Schulpflicht", "30bca3152b"),
    ("familienbeihilfeSchulstart", "§ 8 Familienlastenausgleichsgesetz", "NOR40269646", "FLAG/Familienbeihilfe", "9e22c89fee"),
    ("genehmigtesGeschaeft", "§ 865 ABGB", "NOR40193077", "ABGB/Geschaeftsfaehigkeit", "f6a8f0342a"),
    ("fischerkarte", "Fischereigesetze der Länder", "", "Altersgrenzen/Uebersicht", "d0a39247a4"),
    ("elternteilzeit", "§ 15h Mutterschutzgesetz + § 15j Mutterschutzgesetz", "NOR40255815 NOR40178140", "MSchG/Mutterschutz", "f166dbc149"),
    ("radfahrausweis", "§ 65 Straßenverkehrsordnung", "NOR40276988", "StVO/Alter", "309655b4c4"),
    ("religionAnhoeren", "§ 2 Kindererziehungsgesetz", "NOR12121494", "RelKEG/Kindererziehung", "3e2706a511"),
    ("pflegeSpital", "§ 16 Urlaubsgesetz", "NOR40255835", "UrlG/Pflegefreistellung", "de94734d73"),
    ("religionNichtGegenWillen", "§ 5 Kindererziehungsgesetz", "NOR12121497", "RelKEG/Kindererziehung", "3bbaf26eec"),
    ("fingerabdruck", "§ 8 Passgesetz", "NOR40105904", "PassG/Ausstellung", "ac46d4039e"),
    ("radAllein", "§ 65 + § 68a Straßenverkehrsordnung", "NOR40276988 NOR40276991", "StVO/Alter", "e12514b574"),
    ("feuerwerkF1", "§ 15 Pyrotechnikgesetz", "NOR40113770", "PyroTG/Altersgrenzen", "edb87ce648"),
    ("pflegeKind", "§ 16 Urlaubsgesetz", "NOR40255835", "UrlG/Pflegefreistellung", "ea0feca987"),
    ("radhelm", "§ 68 Straßenverkehrsordnung", "NOR40276989", "StVO/Alter", "b2daf594c6"),
    ("leichteArbeit", "§ 5a Kinder- und Jugendbeschäftigungsgesetz", "NOR40122532", "KJBG/Altersgrenzen", "815f23d8ef"),
    ("eigenesGeld", "§ 170 ABGB", "NOR40146782", "ABGB/Geschaeftsfaehigkeit", "87bba773a0"),
    ("dienstvertrag", "§ 171 ABGB", "NOR40146783", "ABGB/Geschaeftsfaehigkeit", "74619f2275"),
    ("notarTestament", "§ 569 ABGB", "NOR40279765", "ABGB/Testierfaehigkeit", "d6489ea3be"),
    ("religionSelbst", "§ 5 Kindererziehungsgesetz", "NOR12121497", "RelKEG/Kindererziehung", "c56cfb2cbf"),
    ("behandlung", "§ 173 ABGB", "NOR40192988", "ABGB/KindEinwilligung", "fdafba75e6"),
    ("deliktsfaehig", "§ 176 ABGB", "NOR40192989", "ABGB/KindEinwilligung", "a7d0e8cb17"),
    ("strafmuendig", "§ 4 Jugendgerichtsgesetz", "NOR40093020", "JGG/Strafmuendigkeit", "572962b630"),
    ("verwaltungsstraf", "§ 4 Verwaltungsstrafgesetz", "NOR40034169", "WrJSchG/Strafen", "b20934d257"),
    ("passSelbst", "§ 8 + § 19 Passgesetz", "NOR40105904 NOR40235254", "PassG/Ausstellung", "59bc6b52a3"),
    ("onlineEinwilligung", "§ 4 Datenschutzgesetz", "NOR40212006", "DSG/Grundrecht", "46b0eb661f"),
    ("aufenthaltstitelAusfolgung", "§ 19 Niederlassungs- und Aufenthaltsgesetz", "NOR40277976", "NAG/Titel", "b25065c30a"),
    ("deutschVorZuzug", "§ 21a Niederlassungs- und Aufenthaltsgesetz", "NOR40277981", "NAG/Titel", "903e4ca917"),
    ("schutzUnmuendige", "§ 206 + § 207 StGB", "NOR40152325 NOR40152326", "StGB/SexuelleIntegritaet", "af41f6b23f"),
    ("alleinflugSegel", "Segelflug-Verordnung (EU) + Ballon-Verordnung (EU)", "02018R1976-20211115 02018R0395-20211115", "ZLPV/Mindestalter", "745d3be45e"),
    ("verfahrenSelbst", "§ 104 Außerstreitgesetz", "NOR40147051", "AussStrG/MinderjaehrigeImVerfahren", "d3c79741ae"),
    ("mindestsicherungTirol", "§ 29 Tiroler Mindestsicherungsgesetz", "LTI40039855", "TMSG/Verfahren", "3135998638"),
    ("abstammungAuskunft", "§ 20 Fortpflanzungsmedizingesetz", "NOR40168506", "FMedG/Spende", "5b7c090dae"),
    ("idAustria", "§ 4a E-Government-Gesetz", "NOR40263222", "EGovG/Identifikation", "3eaa0eb872"),
    ("piercing", "§ 2 Piercing- und Tätowierverordnung", "NOR40100339", "GewO/Koerper", "fdeb1deccb"),
    ("kindersitz", "§ 106 Kraftfahrgesetz", "NOR40251915", "KFG/Kindersitz", "dc4d1b02ce"),
    ("staatsbuergerschaft", "§ 27 Staatsbürgerschaftsgesetz", "NOR40205578", "StbG/Verlust", "3317534deb"),
    ("ebikeHelm", "§ 68 Straßenverkehrsordnung", "NOR40276989", "StVO/Alter", "00da27a89a"),
    ("moped", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "c7ccf2aa0e"),
    ("jugendlich", "§ 2 Kinder- und Jugendbeschäftigungsgesetz", "NOR40044558", "KJBG/Altersgrenzen", "4a0d414e5c"),
    ("schulpflichtEnde", "§ 3 Schulpflichtgesetz", "NOR12121401", "SchPflG/Schulpflicht", "9b5847fa28"),
    ("paragleiter", "§ 3 ZLPV", "NOR40180637", "ZLPV/Mindestalter", "1dd8dbbc12"),
    ("feuerwehr", "Feuerwehrgesetze der Länder", "", "Altersgrenzen/Uebersicht", "5bf0352a78"),
    ("integrationskurs", "§ 4 Integrationsgesetz", "NOR40244536", "IntG/Zielgruppen", "860c55b088"),
    ("schilehrerKaernten", "§ 9 Kärntner Schischulgesetz", "LKT40016794", "KtnSSchG/Ausbildung", "57f0856089"),
    ("waehlenNR", "Art 26 B-VG", "NOR40188240", "NRWO/Wahlrecht", "b5746a7493"),
    ("waehlenEU", "§ 10 Europawahlordnung", "NOR40245521", "EuWO/Wahlrecht", "1c7a110cd4"),
    ("waehlenLandtag", "Art 95 B-VG + Wählen in Land und Gemeinde", "NOR40180898", "Landesverfassung/Wahlrecht", "e875c18945"),
    ("gemeindeWaehlen", "Gemeindewahlordnungen der Länder", "", "Wahlen/Uebersicht", "b3a55fe68e"),
    ("motorradA1", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "dde47f3fcc"),
    ("traktor", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "82171149e0"),
    ("vergehenPrivileg", "§ 4 Jugendgerichtsgesetz", "NOR40093020", "JGG/Strafmuendigkeit", "767f26b2a1"),
    ("schutz207b", "§ 207b StGB", "NOR40173698", "StGB/SexuelleIntegritaet", "0870898be9"),
    ("alkohol", "neun Jugendschutzgesetze", "", "Jugendschutz", "e106e1b76c"),
    ("segelschein", "Segelflug-Verordnung (EU) + Ballon-Verordnung (EU) + Pilotenverordnung (EU)", "02018R1976-20211115 02018R0395-20211115 02011R1178-20260430", "ZLPV/Mindestalter", "26d66b6ca0"),
    ("fernpilot", "Art 9 Drohnenverordnung (EU)", "02019R0947-20250501", "ZLPV/Mindestalter", "14cbd3b8ab"),
    ("jagdkarte", "Jagdgesetze der Länder", "", "Altersgrenzen/Uebersicht", "b41acc1013"),
    ("tattoo", "§ 2 Piercing- und Tätowierverordnung", "NOR40100339", "GewO/Koerper", "f022a52ed4"),
    ("schoenheit", "§ 7 Ästhetik-Operationen-Gesetz", "NOR40205124", "AesthOpG/Altersgrenze", "f716efc834"),
    ("feuerwerkF2", "§ 15 + § 38 Pyrotechnikgesetz", "NOR40113770 NOR40167843", "PyroTG/Altersgrenzen", "a21d60d702"),
    ("betriebsratWaehlen", "§ 52 Arbeitsverfassungsgesetz", "NOR40229115", "ArbVG/Wahlrecht", "f8472e1603"),
    ("volksbegehren", "§ 7 Volksbegehrengesetz", "NOR40188250", "VoBG/Eintragung", "76c1a2bb54"),
    ("familienbeihilfeAntrag", "§ 10 Familienlastenausgleichsgesetz", "NOR40169865", "FLAG/Familienbeihilfe", "9c2211fbdb"),
    ("rollerHelm", "§ 68a Straßenverkehrsordnung", "NOR40276991", "StVO/Alter", "2d858e731e"),
    ("aufsichtRad", "§ 65 + § 68a Straßenverkehrsordnung", "NOR40276988 NOR40276991", "StVO/Alter", "49369194c2"),
    ("ausgehzeiten", "neun Jugendschutzgesetze", "", "Jugendschutz/Uebersicht", "7813a35754"),
    ("naechtigung", "§ 26 Salzburger Jugendgesetz + § 16 Tiroler Jugendgesetz", "LSB12014033 LTI40038244", "SJG/Aufenthalt TJG/Aufenthalt", "c8908f330e"),
    ("tierAbgabe", "§ 12 Tierschutzgesetz", "NOR40245985", "TSchG/Hundehaltung", "510cae59c8"),
    ("hundHalten", "§ 3 Oö. Hundehaltegesetz + § 5a Wiener Tierhaltegesetz", "LOO40025292 LWI40016668", "OoeHHG/Hundehaltung WrTHG/Hundefuehrschein", "a5df9e2a4c"),
    ("schilehrerSalzburg", "§ 17 + § 18 + § 18a Salzburger Schischulgesetz", "LSB40015422 LSB12013342 LSB40015437", "SbgSSchG/Ausbildung", "a62f484b5b"),
    ("l17", "§ 19 Führerscheingesetz", "NOR40277409", "FSG/Mindestalter", "6bda9f8b4a"),
    ("wehrpflicht", "§ 10 Wehrgesetz", "NOR40218180", "WG/Wehrpflicht", "75d68ad211"),
    ("privatpilot", "Pilotenverordnung (EU) + § 3 ZLPV", "02011R1178-20260430 NOR40180637", "ZLPV/Mindestalter", "71c2476c93"),
    ("sozialjahr", "§ 7 Freiwilligengesetz", "NOR40254763", "FreiwG/Sozialjahr", "3ece6ec7a0"),
    ("kinderbetreuungTirol", "§ 29 Tiroler Kinderbildungs- und Kinderbetreuungsgesetz", "LTI40051532", "TKBG/Personal", "4e162f067c"),
    ("volljaehrig", "§ 21 ABGB", "NOR40192976", "ABGB/Geschaeftsfaehigkeit", "5d7ca8d7af"),
    ("lehrvertrag", "§ 171 ABGB", "NOR40146783", "ABGB/Geschaeftsfaehigkeit", "a171c30b2f"),
    ("eigenhaendigTestament", "§ 569 ABGB", "NOR40279765", "ABGB/Testierfaehigkeit", "ae844ab10b"),
    ("ehe", "§ 1 Ehegesetz", "NOR40270601", "EheG/Ehefaehigkeit", "4b7c00f837"),
    ("waehlbarNR", "Art 26 B-VG", "NOR40188240", "NRWO/Wahlrecht", "40b29ff7e1"),
    ("auto", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "8ad2f242cd"),
    ("motorradA2", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "21093d5549"),
    ("lkwC1", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "8df332be00"),
    ("spielbank", "§ 25 Glücksspielgesetz", "NOR40250726", "GSpG/Spielbank", "cee48b72fe"),
    ("tabak", "§ 2b Tabakgesetz + Jugendschutz", "NOR40279792", "TNRSG/Jugendliche", "d2eabdc85f"),
    ("schusswaffe", "§ 11 Waffengesetz", "NOR40271899", "WaffG/Dokumente", "55bfda516f"),
    ("drohneBetreiber", "§ 24j Luftfahrtgesetz", "NOR40280183", "LFG/Betrieb", "bd3d8ee0af"),
    ("berufspilot", "Pilotenverordnung (EU)", "02011R1178-20260430", "ZLPV/Mindestalter", "cf0ad2cec9"),
    ("betriebsratWaehlbar", "§ 53 Arbeitsverfassungsgesetz", "NOR40123091", "ArbVG/Wahlrecht", "816000ec72"),
    ("gewerbe", "§ 8 Gewerbeordnung", "NOR40032551", "GewO/Voraussetzungen8", "fed8f2471e"),
    ("beamte", "§ 4 Beamten-Dienstrechtsgesetz", "NOR40185488", "BDG/Ernennung", "e37df412bf"),
    ("wanderfuehrerVbg", "§ 23 Vorarlberger Bergführergesetz", "LVB40039724", "VbgBergfG/Wanderfuehrer", "fff46590fb"),
    ("assistenzKinderbetreuungVbg", "§ 14 Vorarlberger Kinderbildungs- und -betreuungsgesetz", "LVB40043017", "VbgKBBG/Personal", "2ed064e9e2"),
    ("bergsportfuehrerSbg", "§ 9 + § 10 Salzburger Bergsportführergesetz", "LSB40015805 LSB40015806", "SbgBSFG/Ausbildung", "ff075a54bd"),
    ("lebendspende", "§ 8 Organtransplantationsgesetz", "NOR40144657", "OTPG/Lebendspende", "d386ef9399"),
    ("sterbeverfuegung", "§ 6 Sterbeverfügungsgesetz", "NOR40279540", "StVfG/Errichtung", "b546ed8da4"),
    ("keimzellspende", "§ 2b + § 13 Fortpflanzungsmedizingesetz", "NOR40168513 NOR40204956", "FMedG/Spende", "1ba118fa0b"),
    ("spitalsbeitrag", "§ 27a Krankenanstaltengesetz", "NOR40190593", "KAKuG/Kostenbeitrag", "828dfb415d"),
    ("feuerwerkF3", "§ 15 + § 17 + § 28 Pyrotechnikgesetz", "NOR40113770 NOR40113772 NOR40167835", "PyroTG/Altersgrenzen", "21d6029f3c"),
    ("solarium", "§ 1 Solarien-Verordnung", "NOR40116925", "GewO/Koerper", "d49fc9480c"),
    ("landtagWaehlbar", "Art 95 B-VG + Wählen in Land und Gemeinde", "NOR40180898", "Landesverfassung/Wahlrecht", "8d1ac2a5d4"),
    ("gemeindeWaehlbar", "Gemeindewahlordnungen der Länder", "", "Wahlen/Uebersicht", "8461c11039"),
    ("wetten", "§ 19 Wiener Wettengesetz + § 25 Wiener Wettengesetz", "LWI40012705 LWI40012683", "WrWettG/Spielerschutz", "235c6475b7"),
    ("bordellZutritt", "§ 8 Kärntner Prostitutionsgesetz + § 8 Oö. Sexualdienstleistungsgesetz + § 10 Steiermärkisches Prostitutionsgesetz", "LKT40008312 LOO40018709 LST40033178", "KtnProstG/Betrieb", "e6129802c5"),
    ("ausbildungspflichtEnde", "§ 3 Ausbildungspflichtgesetz", "NOR40262640", "APflG/Ausbildungspflicht", "ecddad03a1"),
    ("arbeitsschutzEnde", "§ 3 Kinder- und Jugendbeschäftigungsgesetz", "NOR12113234", "KJBG/Altersgrenzen", "d84f4dd2ab"),
    ("familienbeihilfeGrund", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "c1fd3af79b"),
    ("mitversicherungOhneGrund", "§ 123 + § 260 ASVG", "NOR40275019 NOR40276438", "ASVG/Kindeseigenschaft", "76df6e105e"),
    ("nachtruhe", "§ 17 Kinder- und Jugendbeschäftigungsgesetz", "NOR40044560", "KJBG/Altersgrenzen", "14626d6682"),
    ("unterhaltsvorschuss", "§ 2 Unterhaltsvorschussgesetz", "NOR40047133", "UVG/Voraussetzungen", "bac5ae9021"),
    ("hundGefaehrlich", "§ 19 Salzburger Landessicherheitsgesetz + § 22 Burgenländisches Landes-Sicherheitsgesetz", "LSB40014148 LBG40020813", "SbgLSG/Hundehaltung BgldLSG/Hundehaltung", "86e818e98f"),
    ("bestattung", "§ 13 + § 14 Kärntner Bestattungsgesetz + § 15 Salzburger + § 17 Steiermärkisches Leichenbestattungsgesetz", "LKT40013037 LKT40017354 LSB40020416 LST40000218", "KtnBStG/Bestimmung SbgLBG/Bestimmung StmkLBG/Angehoerige", "5ffcc3bfee"),
    ("berufsreife", "§ 4 Berufsreifeprüfungsgesetz", "NOR40192070", "BRPG/Zugang", "501d19c6aa"),
    ("motorradAVorbesitz", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "6f2a068578"),
    ("studienberechtigungFH", "§ 5 Fachhochschulgesetz", "NOR40196358", "FHG/Studienberechtigung", "036822d8f6"),
    ("jungerErwachsenerEnde", "§ 1 Jugendgerichtsgesetz", "NOR40221713", "JGG/Strafmuendigkeit", "72832d14f3"),
    ("lkw", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "fbdfb21eb1"),
    ("waffenKategorieC", "§ 35 Waffengesetz", "NOR40271917", "WaffG/Dokumente", "c8ca72397e"),
    ("linienpilot", "Pilotenverordnung (EU)", "02011R1178-20260430", "ZLPV/Mindestalter", "b04273143a"),
    ("jugendhilfeEnde", "§ 33 Wiener + § 31 Steiermärkisches + § 5 Tiroler + § 48 Kärntner Kinder- und Jugendhilfegesetz", "LWI40004875 LST40014817 LTI40045528 LKT40008934", "WKJHG/JungeErwachsene StKJHG/JungeErwachsene TKJHG/JungeErwachsene KKJHG/JungeErwachsene", "0f70371ae3"),
    ("schischuleKaernten", "§ 9a Kärntner Schischulgesetz", "LKT40016795", "KtnSSchG/Ausbildung", "8b50c806ed"),
    ("motorradADirekt", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "67b9264772"),
    ("bus", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "cab704a9d8"),
    ("familienbeihilfeEnde", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "ba0e589f15"),
    ("fischereiausschussWien", "§ 32 Wiener Fischereigesetz", "LWI40015038", "WrFischG/Ausschuss", "068d26ca9f"),
    ("familienbeihilfeBehindert", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "7817e76716"),
    ("waffenbesitzkarte", "§ 21 Waffengesetz", "NOR40271908", "WaffG/Dokumente", "b70ad23780"),
    ("adoption", "§ 193 ABGB", "NOR40168299", "ABGB/Adoption", "53f819d90e"),
    ("arbeitslosUnter25", "§ 14 Arbeitslosenversicherungsgesetz", "NOR40210695", "AlVG/Arbeitslosengeld", "bd0e6e495c"),
    ("geschworene", "§ 1 Geschworenen- und Schöffengesetz", "NOR12035404", "GSchG/Berufung", "84a8d73399"),
    ("sterilisation", "§ 90 StGB", "NOR40281263", "StGB/Gefaehrdung", "8ac8655f66"),
    ("mitversicherungEnde", "§ 123 ASVG", "NOR40275019", "ASVG/Kindeseigenschaft", "d1b4907706"),
    ("waisenpensionEnde", "§ 252 ASVG", "NOR40264354", "ASVG/Kindeseigenschaft", "65f4450b9d"),
    ("mediator", "§ 9 Zivilrechts-Mediations-Gesetz", "NOR40041414", "ZivMediatG/Eintragung", "489a5f5077"),
    ("verjaehrung", "§ 58 StGB", "NOR40234378", "StGB/Verjaehrungsablauf", "36ba94fef9"),
    ("studienbeihilfe", "§ 6 Studienförderungsgesetz", "NOR40244259", "StudFG/Beihilfe", "41a64181fb"),
    ("bundespraesident", "Art 60 B-VG", "NOR40235171", "BPraesWG/Wahlvorschlag", "1e994a9653"),
    ("zivildienstEnde", "§ 7 + § 21 Zivildienstgesetz", "NOR40263249 NOR40221549", "ZDG/Dauer", "a4c0ef9110"),
    ("grundwehrdienstEnde", "§ 20 Wehrgesetz", "NOR40218184", "WG/Wehrpflicht", "b0dea981c9"),
    ("schulbeihilfe", "§ 2 Schülerbeihilfengesetz", "NOR40153546", "SchBG/Anspruch", "4c5315e148"),
    ("jungfamilieTirol", "§ 2 Tiroler Wohnbauförderungsgesetz", "LTI40051020", "TirWFG/Gleichstellung", "feedf8cf65"),
    ("arbeitslos39", "§ 18 Arbeitslosenversicherungsgesetz", "NOR40262564", "AlVG/Arbeitslosengeld", "0ee3a17300"),
    ("ivfFrau", "§ 4 IVF-Fonds-Gesetz", "NOR40235176", "IVFFondsG/Anspruch", "53801099bf"),
    ("eizellenDritter", "§ 3 Fortpflanzungsmedizingesetz", "NOR40168491", "FMedG/Zulaessigkeit", "aa15d7ead1"),
    ("wehrpflichtEnde", "§ 10 Wehrgesetz", "NOR40218180", "WG/Wehrpflicht", "adf52181af"),
    ("arbeitslos52", "§ 18 Arbeitslosenversicherungsgesetz", "NOR40262564", "AlVG/Arbeitslosengeld", "da04f9a724"),
    ("ivfPartner", "§ 4 IVF-Fonds-Gesetz", "NOR40235176", "IVFFondsG/Anspruch", "2f1e188008"),
    ("schwerarbeit", "§ 4 Pensionsgesetz (APG)", "NOR40269794", "APG/Pension", "71c932e16b"),
    ("regelpensionFrauen", "§ 16 Abs 6 APG", "NOR40274909", "APG/Pension", "a3777a047d"),
    ("abfertigungSelbstkuendigung", "§ 56 Oö. Landes-Vertragsbedienstetengesetz + § 70 Salzburger Landes-Vertragsbedienstetengesetz", "LOO40015984 LSB40024180", "OoeLVBG/Abfertigung SbgLVBG/Abfertigung", "7df68e570e"),
    ("korridor", "§ 38 Pensionsgesetz (APG)", "NOR40269795", "APG/Pension", "2c99290fc6"),
    ("regelpensionMaenner", "§ 253 ASVG", "NOR40043193", "APG/Pension", "320243bcbd"),
    ("geschworeneEnde", "§ 1 Geschworenen- und Schöffengesetz", "NOR12035404", "GSchG/Berufung", "d2b9eadd39"),
    ("beamteRuhestand", "§ 13 Beamten-Dienstrechtsgesetz", "NOR40185489", "BDG/Ruhestand", "0466c6cd8d"),
]
# Alle Zahlen (auch Zahlwörter) der Texte unter der Tabelle, ohne die Verweisziele
ZAHLEN = "13 drei 12 vier 207 16 18 18 212 16 0 250 9 31 18 21 18 170 24 27 18 27 25 16 2025 62 65 27 17 1965 2026 138 40 2 148 00 3 171 80 10 200 40 19 8 vier 7 39 52 drei 20 17 16 15 15 16 15 15 16 17 18 16 18 10 9 18 18 14 5 31 1 2 31 65 29 28 903 16 6 1963 60 1964 60 6 1964 61 1965 61 6 1965 62 1966 62 6 1966 63 1967 63 6 1967 64 1968 64 6 1968 65 neun 16 18 vier 18"

# Prüfsumme der Seite ohne die Tabellen der Abschnitte: Einleitung, Sprungleiste, Überschriften, Ländertabelle, Hinweise,
# Verweise. Wer sie ändert, trägt den neuen Wert ein.
REST = "de4302c4fe28cf5b"

# Die Abschnitte der Seite: Kennung im Modul, Überschrift, Text in der Sprungleiste, Anker
ABSCHNITTE = [("bis13", "Bis 13 Jahre", "Bis 13", "bis-13-jahre"), ("mit14", "14 Jahre", "14", "14-jahre"),
              ("von15bis17", "15 bis 17 Jahre", "15 bis 17", "15-bis-17-jahre"), ("mit18", "18 Jahre", "18", "18-jahre"),
              ("von19bis28", "19 bis 28 Jahre", "19 bis 28", "19-bis-28-jahre"), ("ab30", "Ab 30 Jahren", "Ab 30", "ab-30-jahren")]
THEMEN = {"familieRecht": "Familie und Recht", "schuleAusbildung": "Schule und Ausbildung", "arbeit": "Arbeit", "verkehr": "Verkehr",
          "gesundheitKoerper": "Gesundheit und Körper", "waehlenStaat": "Wählen und Staat", "freizeit": "Freizeit",
          "geldPension": "Geld und Pension"}


def im_abschnitt(a: int) -> str:
    """Wie `abschnitt` im Modul."""
    return "bis13" if a <= 13 else "mit14" if a == 14 else "von15bis17" if a <= 17 else "mit18" if a == 18 else "von19bis28" if a <= 28 else "ab30"


# Verweise auf Abschnitte der Seite: Linktext und Ziel
ANKER = {"Fischereigesetze der Länder": "#feuerwehr-jagd-und-fischerei", "Feuerwehrgesetze der Länder": "#feuerwehr-jagd-und-fischerei",
         "Jagdgesetze der Länder": "#feuerwehr-jagd-und-fischerei", "neun Jugendschutzgesetze": "#jugendschutz-alkohol-und-tabak",
         "Jugendschutz": "#jugendschutz-alkohol-und-tabak",
         "Gemeindewahlordnungen der Länder": "wahlen-land-gemeinde.html", "Wählen in Land und Gemeinde": "wahlen-land-gemeinde.html",
         "Tabelle": "#regelpensionsalter-der-frauen"}
# Verweise in den Tabellen auf andere Seiten, deren Linktext anderswo auf einen Abschnitt zeigt
ZEILEN_ANKER = {"Fischereigesetze der Länder": "jagd-fischerei.html#fischen", "Jagdgesetze der Länder": "jagd-fischerei.html#jagen",
                "neun Jugendschutzgesetze": "jugendschutz.html#wie-lange-darf-man-allein-drauen-sein"}
LAND = "https://www.ris.bka.gv.at/Dokumente/Landesnormen/"


def adresse(url: str, text: str) -> bool:
    """Hat die Adresse genau die übliche Form zu ihrer Nummer, oder ist sie der Anker zum Linktext?"""
    if url.startswith("#") or ".html" in url and not url.startswith("http"):
        return url in (ANKER.get(text), ZEILEN_ANKER.get(text))
    if text == "Modell":
        return bool(re.fullmatch(r"AustrianLawLean/[\w/]+\.lean", url))
    return bool(re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/(NOR\d+)/\1\.html", url)
                or re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/Landesnormen/((?:L[A-Z]{2})\d+)/\1\.html", url)
                or re.fullmatch(r"https://eur-lex\.europa\.eu/legal-content/DE/TXT/\?uri=CELEX:[0-9A-Z-]+", url))


def abschnitt(anfang: str, ende: str) -> str:
    return MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]


zeilen = re.findall(r"^  \| (\w+)$", abschnitt("inductive Zeile", "deriving"), re.M)
alter = {n: int(a) for n, a in re.findall(r"^  \| \.(\w+) => (\d+)$", abschnitt("def alter ", "/-- Wann"), re.M)}
beginn = dict(re.findall(r"^  \| \.(\w+) => \.(\w+)$", abschnitt("def beginn ", "/-- Die Zeilen, die nur"), re.M))


def tabelle(kopf: str) -> list[list[str]]:
    zellen = []
    start = SEITE.index(kopf)
    for z in SEITE[start:].splitlines()[2:]:
        if not z.startswith("|"):
            break
        zellen.append([c.strip() for c in z.strip("|").split("|")])
    return zellen


def abschnittstabelle(titel: str) -> list[list[str]]:
    start = SEITE.index(f"\n## {titel}\n")
    ende = SEITE.index("\n## ", start + 1)
    teil = SEITE[start:ende]
    kopf = "| Alter | Thema | Was sich ändert | Ab wann | Gesetz und Modell |"
    return [[c.strip() for c in z.strip("|").split("|")] for z in teil[teil.index(kopf):].split("\n\n")[0].splitlines()[2:]]


thema_block = abschnitt("def thema ", "/-! ## Zeilen, die noch")
thema = {}
for namen, t_name in re.findall(r"^  \| (\.\w+(?:\s*\|\s*\.\w+)*) => \.(\w+)$", thema_block, re.M):
    for n in re.findall(r"\w+", namen):
        thema[n] = t_name

haupt: list[list[str]] = []
jeder_abschnitt = {}
for kennung, titel, kurz, anker in ABSCHNITTE:
    zellen = abschnittstabelle(titel)
    jeder_abschnitt[kennung] = len(zellen)
    start = len(haupt)
    for name, z in zip(zeilen[start:start + len(zellen)], zellen):
        if im_abschnitt(alter.get(name, -1)) != kennung:
            fehler.append(f"{name}: steht im Abschnitt „{titel}“")
        if len(z) != 5:
            fehler.append(f"{name}: {len(z)} Zellen")
        elif z[1] != THEMEN.get(thema.get(name, "")):
            fehler.append(f"{name}: Thema {z[1]!r} statt {THEMEN.get(thema.get(name, ''))!r}")
    haupt += zellen
    soll_zahl = re.search(rf"theorem anzahl_{kennung} : \(zeilenIn \.{kennung}\)\.length = (\d+) ", MODUL)
    if not soll_zahl or int(soll_zahl[1]) != len(zellen):
        fehler.append(f"Abschnitt „{titel}“: {len(zellen)} Zeilen, Modul {soll_zahl and soll_zahl[1]}")
    if f"[{kurz} ({len(zellen)})](#{anker})" not in SEITE:
        fehler.append(f"Sprungleiste: „{kurz} ({len(zellen)})“ fehlt oder zeigt woandershin")
if SEITE.count("| Alter | Thema |") != len(ABSCHNITTE):
    fehler.append("Die Seite hat nicht sechs Tabellen nach Alter")

if len(haupt) != len(zeilen):
    fehler.append(f"Seite hat {len(haupt)} Zeilen, das Modul {len(zeilen)}")
for name, z in zip(zeilen, haupt):
    if len(z) != 5:
        continue
    if z[0] != str(alter.get(name)):
        fehler.append(f"{name}: Alter {z[0]} statt {alter.get(name)}")
    soll = AB_WANN[beginn.get(name, "geburtstag")]
    if z[3] != soll:
        fehler.append(f"{name}: „Ab wann“ {z[3]!r} statt {soll!r}")
    pfade = re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", z[4])
    fehler += [f"{name}: {p} gibt es nicht" for p in pfade if not (ROOT / p).is_file()]

if [s[0] for s in SOLL] != zeilen:
    fehler.append("Die Liste SOLL und die Zeilen des Moduls haben verschiedene Kennungen oder Reihenfolge")
for soll_zeile, z in zip(SOLL, haupt):
    name, paragraph, nor, pfad, pruefsumme = soll_zeile
    labels = " + ".join(l for l, _ in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", z[-1]) if l != "Modell")
    ist = (labels, " ".join(a or b for a, b in re.findall(r"/((?:NOR|L[A-Z]{2})\d+)/|CELEX:([0-9A-Z-]+)", z[-1])),
           " ".join(re.findall(r"\(AustrianLawLean/([\w/]+)\.lean\)", z[-1])),
           hashlib.sha256(("| " + " | ".join(z) + " |").encode()).hexdigest()[:10])
    for text, url in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", " ".join(z)):
        if not adresse(url, text):
            fehler.append(f"{name}: Adresse {url!r} hat nicht die übliche Form zu {text!r}")
    for was, i, s in zip(("Paragraph", "Dokumentnummer", "Modulpfad", "Zeile"), ist, (paragraph, nor, pfad, pruefsumme)):
        if i != s:
            fehler.append(f"{name}: {was} der Zeile geändert ({i!r} statt {s!r})")

# Alles außer den Tabellen der Abschnitte
ohne_tabellen = re.sub(r"\| Alter \| Thema \|.*?\n\n", "", SEITE, flags=re.S)
ist_rest = hashlib.sha256(ohne_tabellen.encode()).hexdigest()[:16]
if ist_rest != REST:
    fehler.append(f"Text außerhalb der Tabellen nach Alter geändert ({ist_rest} statt {REST})")

# Ländertabelle: jede Zelle gegen die Zahl im Modul (`feuerwehrAlter`) und die hier festgehaltene Nummer. Jagd- und
# Fischerkarte stehen auf site/jagd-fischerei.md; ihre Zahlen müssen zu `jagdAlter` und `fischAlter` passen.
LAENDER = [("Burgenland", "burgenland", "LBG40021940"), ("Kärnten", "kaernten", "LKT40015519"),
           ("Niederösterreich", "niederoesterreich", "LNO40080361"), ("Oberösterreich", "oberoesterreich", "LOO40025506"),
           ("Salzburg", "salzburg", "LSB40020768"), ("Steiermark", "steiermark", "LST40036512"), ("Tirol", "tirol", "LTI40048029"),
           ("Vorarlberg", "vorarlberg", "LVB40003642"), ("Wien", "wien", "LWI40012570")]


def laenderzahlen(funktion: str, ende: str) -> dict:
    """Die Zweige `| .land => some n` (oder `none`, `| _ => some n`) der Funktion im Modul."""
    zweige = dict(re.findall(r"^  \| (\.\w+|_) => (some \d+|none)$", abschnitt(f"def {funktion} ", ende), re.M))
    return {l[1]: zweige.get("." + l[1], zweige.get("_")) for l in LAENDER}


zahlen = {f: laenderzahlen(f, e) for f, e in (("fischAlter", "/-- Mindestalter für die Jagdkarte"),
                                             ("jagdAlter", "/-- Mindestalter für den aktiven"),
                                             ("feuerwehrAlter", "/-- Fischereigesetze, je Land"))}
land_ist = tabelle("| Land | Feuerwehr aktiv |")
if len(land_ist) != len(LAENDER):
    fehler.append(f"Ländertabelle: {len(land_ist)} Zeilen statt {len(LAENDER)}")
for z, (titel, land, nummer) in zip(land_ist, LAENDER):
    wert = zahlen["feuerwehrAlter"].get(land)
    text = "im Gesetz nicht geregelt" if wert == "none" else wert.split()[1] if wert else "?"
    soll_zellen = [titel, f"[{text}]({LAND}{nummer}/{nummer}.html)"]
    if z != soll_zellen:
        fehler.append(f"{titel}: Ländertabelle {z} statt {soll_zellen}")

JF = (ROOT / "site/jagd-fischerei.md").read_text(encoding="utf-8")
jagen, fischen = JF[JF.index("## Jagen"):], JF[JF.index("## Fischen"):JF.index("## Jagen")]
for titel, land, _ in LAENDER:
    jagd = re.search(rf"^\| {titel} \| [^|]+ \| (\d+)", jagen, re.M)
    if not jagd or zahlen["jagdAlter"][land] != f"some {jagd[1]}":
        fehler.append(f"{titel}: Jagdalter auf jagd-fischerei.md passt nicht zum Modul")
    fisch = re.search(rf"^\| {titel} \| [^|]+ \| ([^|]+) \|", fischen, re.M)
    wert = zahlen["fischAlter"][land]
    muster = {"niederoesterreich": r"Unter 14", "vorarlberg": rf"Unter {wert.split()[-1]} keine Erlaubnis"}
    if not fisch or not re.search(muster.get(land, rf"Karte ab {wert.split()[-1]}\b"), fisch[1]):
        fehler.append(f"{titel}: Fischeralter auf jagd-fischerei.md passt nicht zum Modul")
kurs = re.search(r"def fischerkursMindestalter : Nat := (\d+)",
                 (ROOT / "AustrianLawLean/NOeFischG/Fischerkarte.lean").read_text(encoding="utf-8"))
if not kurs or f"Fischerkurs erst ab {kurs[1]} zu" not in SEITE:
    fehler.append("Niederösterreich: Kursalter der Seite passt nicht zum Modul")

# Zahlen der Texte unter der Tabelle
unten = re.sub(r"\]\([^)]*\)", "]", SEITE[SEITE.index("## Was Sie außerdem wissen sollten"):])
ist_zahlen = " ".join(re.findall(r"\d+|\b(?:zwei|drei|vier|fünf|sechs|sieben|acht|neun|zehn|zwölf)\b", unten))
if ist_zahlen != ZAHLEN:
    fehler.append(f"Zahlen unter der Tabelle geändert: {ist_zahlen!r} statt {ZAHLEN!r}")

# Staffel der Frauen: (Geburtsdatum, Monate) im Modul gegen die zweite Tabelle
staffel = [int(m) for m in re.findall(r",\s*(\d+)\)", abschnitt("def frauenStaffel", "theorem frauen_staffel"))]
frauen = []
for z in tabelle("| Geboren |"):
    m = re.fullmatch(r"(\d+)(?: Jahre(?: (\d+) Monate)?)?", z[1])
    frauen.append(12 * int(m[1]) + int(m[2] or 0) if m else None)
if frauen != staffel:
    fehler.append(f"Staffel: Seite {frauen}, Modul {staffel}")

# Geburtszeiträume der zweiten Tabelle gegen die Monatsgrenzen des Moduls
MONATE = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
grenzen = [(int(j), int(m)) for j, m in re.findall(r"⟨(\d+), (\d+)⟩", abschnitt("def frauenStaffel", "theorem frauen_staffel"))]
soll_zeit = [f"bis {MONATE[grenzen[0][1] - 1]} {grenzen[0][0]}"]
for (j, m), (j2, m2) in zip(grenzen[1:], grenzen[2:]):
    jahr_bis, monat_bis = (j2, m2 - 1) if m2 > 1 else (j2 - 1, 12)
    von = MONATE[m - 1] if j == jahr_bis else f"{MONATE[m - 1]} {j}"
    soll_zeit.append(f"{von} bis {MONATE[monat_bis - 1]} {jahr_bis}")
soll_zeit.append(f"ab {MONATE[grenzen[-1][1] - 1]} {grenzen[-1][0]}")
ist_zeit = [z[0] for z in tabelle("| Geboren |")]
if ist_zeit != soll_zeit:
    fehler.append(f"Geburtszeiträume: Seite {ist_zeit}, Modul {soll_zeit}")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(haupt)} Zeilen in {len(ABSCHNITTE)} Abschnitten, {len(land_ist)} Länder und {len(staffel)} Stufen stimmen mit dem Modul überein")
