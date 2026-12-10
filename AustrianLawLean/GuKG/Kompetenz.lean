import AustrianLawLean.AerzteG.Berufspflichten

/-!
# Gehobener Dienst für Gesundheits- und Krankenpflege: Kompetenzbereich und Berufsberechtigung (§§ 13 bis 16, 27, 35 GuKG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gesundheits- und Krankenpflegegesetz (GuKG,
Gesetzesnummer 10011026): § 13 (`NOR40264586`), § 14 (`NOR40185023`), § 15 (`NOR40264587`), § 16 (`NOR40185026`), § 27
(`NOR40244593`), § 35 (`NOR40185031`). Zum Vergleich die frühere Fassung des § 14 (bis 1. August 2016, `NOR40113498`). Eine
kundgemachte künftige Fassung gibt es nicht (Abfrage von § 15 mit Fassungsdatum 1. Jänner 2028 liefert dieselbe
Dokumentnummer; für §§ 13, 14, 16, 27 und 35 mit Fassungsdatum 1. Jänner 2027 und 1. Jänner 2030 ebenso).

**Auffällig:** Die frühere Planung dieses Pakets sprach von den drei Tätigkeitsbereichen eigenverantwortlich, mitverantwortlich und
interdisziplinär. So heißt es für den gehobenen Dienst im GuKG nicht mehr (die Pflegeassistenzberufe haben weiter einen „Tätigkeitsbereich“,
§§ 83 und 83a). Bis zum 1. August 2016 hieß § 14 „Eigenverantwortlicher Tätigkeitsbereich“ („Die Ausübung des
gehobenen Dienstes für Gesundheits- und Krankenpflege umfaßt die eigenverantwortliche Diagnostik, Planung, Organisation,
Durchführung und Kontrolle aller pflegerischen Maßnahmen“); die geltende Fassung kennt den **Kompetenzbereich** mit sechs
Teilen (§ 13).

Zitate:
* **§ 13 GuKG:** „Der Kompetenzbereich des gehobenen Dienstes für Gesundheits- und Krankenpflege umfasst 1. die
  pflegerischen Kernkompetenzen (§ 14), 2. Kompetenz bei Notfällen (§ 14a), 3. Kompetenzen bei medizinischer Diagnostik und
  Therapie (§ 15), 4. Verordnung von Medizinprodukten (§ 15a) und Verordnung von Arzneimitteln (§ 15b), 5. Kompetenzen im
  multiprofessionellen Versorgungsteam (§ 16), 6. Spezialisierungen (§ 17).“
* **§ 14 Abs 1 GuKG:** „Die pflegerischen Kernkompetenzen des gehobenen Dienstes für Gesundheits- und Krankenpflege umfassen
  die eigenverantwortliche Erhebung des Pflegebedarfes sowie Beurteilung der Pflegeabhängigkeit, die Diagnostik, Planung,
  Organisation, Durchführung, Kontrolle und Evaluation aller pflegerischen Maßnahmen (Pflegeprozess) in allen Versorgungsformen
  und Versorgungsstufen, die Prävention, Gesundheitsförderung und Gesundheitsberatung im Rahmen der Pflege sowie die
  Pflegeforschung.“
* **§ 15 Abs 1 GuKG:** „Die Kompetenzen des gehobenen Dienstes für Gesundheits- und Krankenpflege bei medizinischer
  Diagnostik und Therapie umfassen die eigenverantwortliche Durchführung von bzw. Mitwirkung bei medizinisch-diagnostischen
  und medizinisch-therapeutischen Maßnahmen und Tätigkeiten zur Behandlung, Betreuung und Beratung in allen Versorgungsformen
  und Versorgungsstufen nach ärztlicher Anordnung. Für die Durchführung standardisierter diagnostischer Maßnahmen als
  Vorbereitung des medizinischen Behandlungspfads oder als Überwachungsmaßnahme einer medizinischen Behandlung kann eine
  generelle ärztliche Anordnung erfolgen.“
* **§ 15 Abs 3 GuKG:** „Nicht delegierbar gemäß Abs. 1 ist die eigenverantwortliche Durchführung von medizinischen Maßnahmen,
  1. die nicht vom Berufsbild der Gesundheits- und Krankenpflege bzw. gegebenenfalls vorliegender Höherqualifizierungen in der
  Gesundheits- und Krankenpflege erfasst sind oder 2. für deren fachgerechte Durchführung das Vorliegen einer ärztlichen
  Qualifikation bzw. berufsspezifischen Qualifikation in einem anderen Gesundheitsberuf Voraussetzung ist.“
* **§ 16 Abs 2 GuKG:** „Im multiprofessionellen Kompetenzbereich haben Angehörige des gehobenen Dienstes für Gesundheits- und
  Krankenpflege im multiprofessionellen Versorgungsteam das Vorschlags- und Mitwirkungsrecht. Sie tragen die
  Durchführungsverantwortung für alle von ihnen in diesen Bereichen gesetzten pflegerischen Maßnahmen.“
* **§ 27 Abs 1 GuKG:** „Zur Ausübung des gehobenen Dienstes für Gesundheits- und Krankenpflege sind Personen berechtigt, die
  1. handlungsfähig in allen Belangen im Hinblick auf die Berufsausübung sind, 2. die für die Erfüllung der Berufspflichten
  erforderliche gesundheitliche Eignung und Vertrauenswürdigkeit besitzen, 3. einen Qualifikationsnachweis (§§ 28 bis 31)
  erbringen, 4. über die für die Berufsausübung erforderlichen Kenntnisse der deutschen Sprache verfügen und 5. in das
  Gesundheitsberuferegister gemäß Gesundheitsberuferegister-Gesetz (GBRG), BGBl. I Nr. 87/2016, eingetragen sind.“
* **§ 27 Abs 2 GuKG:** „Nicht vertrauenswürdig ist jedenfalls, 1. wer wegen einer oder mehrerer mit Vorsatz begangener strafbarer
  Handlungen zu einer mehr als einjährigen Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist und 2.
  wenn nach der Eigenart der strafbaren Handlung und nach der Persönlichkeit des Verurteilten die Begehung der gleichen oder
  einer ähnlichen strafbaren Handlung bei Ausübung des gehobenen Dienstes für Gesundheits- und Krankenpflege zu befürchten
  ist.“
* **§ 35 Abs 2 GuKG:** „Eine Berufsausübung im gehobenen Dienst für Gesundheits- und Krankenpflege ist auch im Wege der
  Arbeitskräfteüberlassung nach den Bestimmungen des Arbeitskräfteüberlassungsgesetzes – AÜG, BGBl. Nr. 196/1988, unter der
  Voraussetzung zulässig, dass Beschäftiger im Sinne des § 3 Abs. 3 AÜG 1. nicht mehr als 15 v.H. des Pflegepersonals durch
  Arbeitskräfteüberlassung einsetzen sowie 2. die Pflegequalität und Pflegekontinuität nach Maßgabe der Struktur der Einrichtung
  und des Pflege- und Betreuungsbedarfs der Patienten, Klienten oder pflegebedürftigen Menschen gewährleisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GuKG §14" --gericht Justiz --text` (0 Treffer) und `"GuKG §15"` (1 Treffer).
* **OGH RS0106558** (10Ob2348/96h; 9ObA75/22b, `ECLI:AT:OGH0002:1996:RS0106558`, zu § 15 GuKG, MTD-Gesetz und KrankenpflegeG 1990):
  „Unter ärztlicher Anordnung ist keine generelle Überweisung oder Zuweisung durch den behandelnden Arzt zu verstehen, vielmehr hat die
  Anwendung der entsprechenden medizinisch-technischen Maßnahme nach eingehender Untersuchung und Beurteilung der Zustände durch den Arzt
  zu erfolgen.“ Der Rechtssatz betrifft den gehobenen medizinisch-technischen Dienst (Physiotherapie) und eine frühere Fassung; er stützt die
  Lesart, dass „ärztliche Anordnung“ mehr ist als eine generelle Zuweisung (Analogie, siehe Annahmen 5).
* **VwGH Ra 2023/11/0117** (13. 6. 2024, `ECLI:AT:VWGH:2024:RA2023110117.L01`, Rechtssatz `JWR_2023110117_20240613L01`, Entscheidungstext
  `JWT_2023110117_20240613L00`, Rn 58; Abfrage `ris.py judikatur "GuKG §15" --gericht Vwgh --text`): Antigen-Schnelltests einer
  Krankenpflegerin bei „betrieblichen Testungen“ ohne ärztliche Anordnung im Sinn von § 15 GuKG, „weil ‚generelle Delegationen‘ eines
  Arztes nicht als ärztliche Anordnung gemäß § 15 GuKG gelten (siehe RV 709 BlgNR 20. GP, 54 f.; vgl. zudem Müller/Falch in
  Neumayr/Resch/Wallner [Hrsg], Gmundner Kommentar zum Gesundheitsrecht 2, 2022, § 15 GuKG, Rn. 2)“. Der Fall betraf eine
  Diagnostik und die bis Juni 2024 geltende Fassung des § 15 (ohne Satz 2 des Abs 1; deren Abs 4 Z 20 nannte Interventionen „insbesondere
  nach Standard Operating Procedures (SOP)“). Der Gerichtshof legt „ärztliche Anordnung“ in § 15 selbst aus; Satz 1 hat die heutige Fassung
  in diesem Punkt unverändert. Eine Ausnahme von der Einzelanordnung kennt das Gesetz seither nur für standardisierte diagnostische
  Maßnahmen (Satz 2). Zur Therapie sagt die Entscheidung nichts; dass dort eine generelle Anordnung nicht genügt, ist ein Schluss aus Satz 1 und Satz 2.
* **Materialien zu § 15 Abs 1 Satz 1 (Fassung 1997):** RV 709 BlgNR 20. GP, S. 54 f. (gelesen: parlament.gv.at, 709 der Beilagen XX. GP, Volltext
  S. 54 von 154 und 55 von 154): „Zum Begriff ‚ärztliche Anordnung‘ wird klargestellt, daß darunter keine generelle Delegation durch die
  behandelnde Ärztin/den behandelnden Arzt zu verstehen ist, vielmehr hat die Vornahme der diagnostischen oder therapeutischen Maßnahmen nach
  eingehender Untersuchung und Beurteilung des Zustandes der Patientin/des Patienten durch die Ärztin/den Arzt zu erfolgen.“ (S. 54); „Die
  Anordnungsverantwortung bleibt also bei der Ärztin/beim Arzt“ (S. 55). Das sind Materialien, kein bindendes Recht; der VwGH (Ra 2023/11/0117)
  macht sie sich zu eigen.
* **Materialien zur Novelle BGBl I Nr 109/2024** (in Kraft 20. 7. 2024; § 15 Abs 1 Satz 2 stammt aus dem Abänderungsantrag der Abgeordneten
  Smolle und Schallmeiner in der 272. Sitzung des Nationalrats, 4. und 5. 7. 2024, XXVII. GP; gelesen: Stenographisches Protokoll,
  parlament.gv.at/dokument/XXVII/NRSITZ/272/fnameorig_1677420.html, Begründung zu § 15 GuKG, S. 221 f.). S. 221: „Die ärztliche Anordnung für die
  medizinische Diagnostik und Therapie wird im Sinne des § 49 Abs. 3 Ärztegesetz 1998 beibehalten. Hinsichtlich bestimmter standardisierter
  diagnostischer Maßnahmen, die zur Vorbereitung des medizinischen Behandlungspfads oder als Überwachungsmaßnahme … durchzuführen sind, wie
  beispielsweise Harnstreifentests oder Blutzuckerkontrolle, ist es bereits derzeit gelebte Praxis, dass … nicht … ohne ausdrückliche
  vorhergehende ärztliche Anordnung im Einzelfall tätig werden, sondern in diesen Fällen eine generelle Anordnung ausreichend ist. … Diese
  Regelung ist als lex specialis zu § 49 Abs. 3 ÄrzteG 1998 anzusehen.“ S. 222: „Selbstredend sind ärztliche Anordnungen, die in Form von
  Standard Operating Procedures (SOP) erfolgen, weiterhin für alle in Frage kommenden Delegationsprozesse von medizinisch-diagnostischen und
  medizinisch-therapeutischen Maßnahmen grundsätzlich möglich.“ Die Materialien sagen nicht, ob eine SOP-Anordnung eine „generelle“ Anordnung im
  Sinn des Satzes 2 ist (siehe Spannungen).
Zu den Kompetenzen (§§ 13, 14 und 16) liegt dem Paket keine Rechtsprechung vor; die Einordnung der Maßnahmen im Einzelfall ist Wertung.

## Befunde

* **Ohne Anordnung keine medizinische Maßnahme (`ohne_anordnung_keine_medizinische_massnahme`):** Eine medizinische Diagnostik
  oder Therapie darf die Pflegeperson nur nach ärztlicher Anordnung durchführen (§ 15 Abs 1); für standardisierte diagnostische
  Maßnahmen kann die Anordnung generell erfolgen (für andere verlangt das Modell eine Anordnung im Einzelfall: Umkehrschluss, Annahme 5,
  `generelle_anordnung_nur_fuer_standardisierte_diagnostik`). Pflegerische Kernkompetenzen führt sie ohne Anordnung eigenverantwortlich durch
  (`kern_ohne_anordnung`).
* **Nicht delegierbar geht vor (`nicht_delegierbar_geht_vor`):** Ist eine ärztliche Qualifikation Voraussetzung oder die Maßnahme nicht vom
  Berufsbild erfasst, hilft auch eine Anordnung nicht (§ 15 Abs 3).
* **Gleichlauf mit dem Ärztegesetz (`uebertragung_gleichlauf`):** Wo das GuKG die Durchführung nach Anordnung zulässt, ist die
  Übertragung nach § 49 Abs 3 ÄrzteG nicht unzulässig, weil sie vom Tätigkeitsbereich des Gesundheitsberufs umfasst ist; wo das
  GuKG sie als nicht delegierbar ausschließt, wäre sie unzulässig (siehe `AerzteG.Berufspflichten`).
* **Höchstens 15 Prozent überlassene Kräfte (`ueberlassung_15_prozent`):** Eine Einrichtung darf bis zu 15 von 100
  Pflegekräften durch Arbeitskräfteüberlassung einsetzen, 16 nicht.
* **Vertrauenswürdigkeit (`verurteilung_ueber_einem_jahr_nie_vertrauenswuerdig`):** Wer wegen Vorsatzdelikten zu mehr als einem Jahr
  Freiheitsstrafe verurteilt ist, die Verurteilung nicht getilgt und die Wiederholung bei Ausübung des Berufs zu befürchten ist, ist
  nicht vertrauenswürdig und daher nicht berechtigt.

**Annahmen:** (1) „Mehr als einjährig“ heißt mehr als zwölf Monate. (2) Lesart zu § 35 Abs 2: Die Berechnungsbasis der 15 v.H. ist das
gesamte Pflegepersonal der Einrichtung einschließlich der überlassenen Kräfte (der Wortlaut „des Pflegepersonals“ sagt es nicht
ausdrücklich); es gibt keine Rechtsprechung dazu. Issue #127, teilweise: Der Ausschussbericht 959 BlgNR 22. GP nennt
die Grenze „je Einrichtung“ und „auch“ je „Organisationseinheiten bzw. Suborganisationseinheiten“ (siehe Spannungen); zur Frage, ob die überlassenen
Kräfte im Nenner stehen, sagen Wortlaut und Materialien nichts. Das Modell rechnet nur auf Ebene der Einrichtung. (3) Die Einstufung einer Maßnahme (Kern, medizinische Diagnostik und Therapie,
multiprofessionell) und ob sie „vom Berufsbild erfasst“ ist, sind Wertungen (Parameter). (4) Z 1 und Z 2 des § 27 Abs 2 werden als
gemeinsame Voraussetzung gelesen („und“). (5) Lesart zu § 15 Abs 1 Satz 2: Der Wortlaut sagt nur, dass für standardisierte diagnostische
Maßnahmen „eine generelle ärztliche Anordnung erfolgen“ kann; dass für jede andere medizinische Maßnahme (Therapie, nicht standardisierte
Diagnostik) eine generelle Anordnung nicht genügt, ist ein Umkehrschluss, den das Modell zieht (`Zulaessigkeit.anordnungFehlt`). Nach
RS0106558 (zum früheren Recht und zu einem anderen Gesundheitsberuf) ist die Anordnung keine generelle Zuweisung. Issue #126, teilweise: Nach
VwGH Ra 2023/11/0117 (13. 6. 2024, Rn 58) gelten „generelle Delegationen“ eines Arztes nicht als ärztliche Anordnung gemäß § 15 GuKG; die
Materialien 1997 und 2024 stützen das (siehe Rechtsprechung), und eine ausdrückliche generelle Anordnung kennt das Gesetz nur für standardisierte
Diagnostik (Satz 2). Offen bleibt, wie weit ärztliche Anordnungen „in Form von Standard Operating Procedures (SOP)“ (Materialien 2024, S. 222)
bei Therapie tragen: ob eine schriftliche Standardanordnung einer Station (Infusion bei Dehydratation) eine Einzelanordnung ersetzt, entscheiden
weder Gesetz noch Rechtsprechung. Die VwGH-Entscheidung erging zur Fassung vor 2024 und zu einer Diagnostik; zu Satz 2 der heutigen Fassung
gibt es keine Entscheidung.

## Spannungen

### Standard Operating Procedures bei Therapie: Materialien lassen SOP-Anordnungen zu, der Wortlaut nennt die generelle Anordnung nur für Diagnostik
**Art:** Materialien

**Wortlaut:** § 15 Abs 1 GuKG: „Für die Durchführung standardisierter diagnostischer Maßnahmen als Vorbereitung des medizinischen Behandlungspfads oder als Überwachungsmaßnahme einer medizinischen Behandlung kann eine generelle ärztliche Anordnung erfolgen.“ (`NOR40264587`)

**Materialien:** Abänderungsantrag zu BGBl I Nr 109/2024, Stenographisches Protokoll 272. Sitzung NR XXVII. GP, S. 222: „Selbstredend sind ärztliche Anordnungen, die in Form von Standard Operating Procedures (SOP) erfolgen, weiterhin für alle in Frage kommenden Delegationsprozesse von medizinisch-diagnostischen und medizinisch-therapeutischen Maßnahmen grundsätzlich möglich.“

**Rechtsprechung:** VwGH Ra 2023/11/0117, 13. 6. 2024, Rn 58 (zur Fassung vor 2024, Diagnostik): „generelle Delegationen“ eines Arztes gelten „nicht als ärztliche Anordnung gemäß § 15 GuKG“.

**Modell:** Folgt dem Wortlaut und dem VwGH: Eine generelle Anordnung genügt nur für standardisierte Diagnostik (`generelle_anordnung_nur_fuer_standardisierte_diagnostik`); eine SOP, die den Einzelfall nicht erfasst, ist als `Anordnung.generell` eingeordnet. Eine SOP, die der Arzt für den einzelnen Patienten in Kraft setzt, ist als `Anordnung.einzelfall` zu modellieren (Wertung).

### Höchstanteil von 15 v.H. überlassenem Pflegepersonal: Die Materialien erstrecken ihn auch auf Organisationseinheiten, der Wortlaut nennt nur „des Pflegepersonals“
**Art:** Materialien

**Wortlaut:** § 35 Abs 2 Z 1 GuKG: „nicht mehr als 15 v.H. des Pflegepersonals durch Arbeitskräfteüberlassung einsetzen“ (`NOR40185031`)

**Materialien:** Ausschussbericht 959 BlgNR 22. GP (Gesundheitsausschuss, 25. 5. 2005; gelesen: parlament.gv.at/dokument/XXII/I/959/fnameorig_042881.html). Zum Abänderungsantrag: „Aus fachlicher Sicht wird eine Herabsetzung des in der Regierungsvorlage vorgesehenen Höchstanteils von einem Drittel an überlassenem Pflegepersonal je Einrichtung unter Bedachtnahme auf die Gewährleistung der Pflegequalität und Pflegekontinuität auf 15 % für erforderlich erachtet.“ In der vom Gesundheitsausschuss mit Stimmenmehrheit beschlossenen Feststellung „Zu Artikel 1 Z 11 und 24 (§§ 35 Abs. 2 und 90 Abs. 2 GuKG)“: „Unter Bedachtnahme auf die Pflegequalität und -kontinuität geht der Gesundheitsausschuss allerdings davon aus, dass der für den Personaleinsatz im Wege der Arbeitskräfteüberlassung normierte Höchstanteil von 15 Prozent des Pflegepersonals sich nicht nur auf eine Einrichtung insgesamt, sondern auch auf deren einzelne Organisationseinheiten bzw. Suborganisationseinheiten erstreckt.“ Davor steht: „Aus verfassungsrechtlicher Sicht sind zwar organisationsrechtliche Regelungen in einem Bundesgesetz nicht möglich.“

**Rechtsprechung:** keine gefunden (`ris.py judikatur "GuKG §35"`: Justiz kein Treffer; VwGH zwei Rechtssätze, Ra 2018/12/0042 und 2009/09/0004, die § 35 in anderem Zusammenhang nennen, Besoldung und Ausländerbeschäftigung).

**Modell:** `ueberlassungsquoteOk` rechnet nur auf Ebene der Einrichtung, bezogen auf das gesamte Pflegepersonal. Die Lesart der Materialien (zusätzlich je Organisationseinheit) ist nicht modelliert; sie wäre die Anwendung derselben Funktion auf jede Organisationseinheit. Die Materialien binden nicht wie der Wortlaut; ob Gerichte ihnen folgen, ist offen.

## Nicht modelliert

* § 15 Abs 2 (der Umfang der Kompetenzen folgt aus Ausbildung, Weiterbildung und Höherqualifizierung; im Modell der Wahrheitswert
  `imBerufsbild`),
* Die Kompetenz bei Notfällen (§ 14a), die Verordnung von Medizinprodukten und Arzneimitteln (§§ 15a, 15b), die Spezialisierungen
  (§§ 17 bis 22b), die Weiterübertragung an Pflegeassistenz und andere (§ 15 Abs 4 und 5), die Qualifikationsnachweise im Einzelnen
  (§§ 28 bis 31, Ausland, EWR), das Gesundheitsberuferegister (GBRG), die Berufsausübung als freiberufliche Tätigkeit (§ 36) und die
  Haftung.
* Der Kompetenzbereich der Pflegeassistenzberufe (§§ 82 bis 83a).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GuKG.Kompetenz

/-! ## Kompetenzbereich (§§ 13 bis 16) -/

/-- Der Kompetenzbereich, dem eine Maßnahme zuzuordnen ist (§ 13 Z 1, 3 und 5; die anderen Teile sind nicht modelliert). -/
inductive Bereich where
  /-- § 14: pflegerische Kernkompetenzen. -/
  | kernkompetenz
  /-- § 15: medizinische Diagnostik und Therapie. -/
  | medizinischeDiagnostikTherapie
  /-- § 16: multiprofessionelles Versorgungsteam. -/
  | multiprofessionell
  deriving DecidableEq, Repr

/-- Die ärztliche Anordnung. -/
inductive Anordnung where
  /-- Keine Anordnung. -/
  | keine
  /-- Eine Anordnung für den Einzelfall. -/
  | einzelfall
  /-- Eine generelle Anordnung (§ 15 Abs 1 Satz 2). -/
  | generell
  deriving DecidableEq, Repr

/-- Die Maßnahme mit den Merkmalen, auf die es ankommt. Keine Voreinstellungen. -/
structure Massnahme where
  /-- Der Kompetenzbereich. -/
  bereich : Bereich
  /-- Die ärztliche Anordnung. -/
  anordnung : Anordnung
  /-- § 15 Abs 1 Satz 2: Die Maßnahme ist eine standardisierte diagnostische Maßnahme als Vorbereitung des medizinischen
      Behandlungspfads oder als Überwachungsmaßnahme einer medizinischen Behandlung (Wertung). -/
  standardisierteDiagnostik : Bool
  /-- § 15 Abs 3 Z 1: Die Maßnahme ist vom Berufsbild der Gesundheits- und Krankenpflege (gegebenenfalls einer
      Höherqualifizierung) erfasst (Wertung). -/
  imBerufsbild : Bool
  /-- § 15 Abs 3 Z 2: Für die fachgerechte Durchführung ist eine ärztliche oder berufsspezifische Qualifikation in einem
      anderen Gesundheitsberuf Voraussetzung (Wertung). -/
  andereQualifikationNoetig : Bool
  deriving DecidableEq, Repr

/-- Was die Pflegeperson tun darf. -/
inductive Zulaessigkeit where
  /-- Eigenverantwortlich ohne Anordnung (pflegerische Kernkompetenz, § 14). -/
  | eigenverantwortlich
  /-- Durchführung nach ärztlicher Anordnung (§ 15 Abs 1). -/
  | nachAnordnung
  /-- Eine nötige ärztliche Anordnung fehlt (§ 15 Abs 1); die Maßnahme darf nicht durchgeführt werden. -/
  | anordnungFehlt
  /-- Nicht delegierbar (§ 15 Abs 3): nicht vom Berufsbild erfasst oder andere Qualifikation nötig. -/
  | nichtDelegierbar
  /-- Mitwirkung im Team mit Vorschlags- und Mitwirkungsrecht und Durchführungsverantwortung für die eigenen Maßnahmen
      (§ 16 Abs 2). -/
  | mitwirkungImTeam
  deriving DecidableEq, Repr

/-- § 15 Abs 3: Die Maßnahme ist nicht delegierbar. -/
def Massnahme.nichtDelegierbar (m : Massnahme) : Bool := !m.imBerufsbild || m.andereQualifikationNoetig

/-- Die Maßnahme ist vom Tätigkeitsbereich des Gesundheitsberufs umfasst (für § 49 Abs 3 ÄrzteG). -/
def Massnahme.imTaetigkeitsbereich (m : Massnahme) : Bool := m.imBerufsbild && !m.andereQualifikationNoetig

/-- §§ 14 bis 16: Die Kernkompetenz führt die Pflegeperson eigenverantwortlich durch; im multiprofessionellen Bereich wirkt
    sie mit; medizinische Diagnostik und Therapie nur, wenn die Maßnahme delegierbar ist und eine Anordnung vorliegt (für
    standardisierte diagnostische Maßnahmen genügt eine generelle Anordnung, sonst nur eine für den Einzelfall). -/
def zulaessigkeit (m : Massnahme) : Zulaessigkeit :=
  match m.bereich with
  | .kernkompetenz => .eigenverantwortlich
  | .multiprofessionell => .mitwirkungImTeam
  | .medizinischeDiagnostikTherapie =>
    if m.nichtDelegierbar then .nichtDelegierbar
    else match m.anordnung with
      | .keine => .anordnungFehlt
      | .einzelfall => .nachAnordnung
      | .generell => if m.standardisierteDiagnostik then .nachAnordnung else .anordnungFehlt

/-- Befund (§ 15 Abs 1): Eine medizinische Maßnahme ohne ärztliche Anordnung ist nie als „nach Anordnung“ zulässig. -/
theorem ohne_anordnung_keine_medizinische_massnahme (m : Massnahme)
    (hb : m.bereich = .medizinischeDiagnostikTherapie) (ha : m.anordnung = .keine) :
    zulaessigkeit m ≠ .nachAnordnung := by
  simp [zulaessigkeit, hb, ha]
  split <;> simp

/-- Befund (§ 14): Pflegerische Kernkompetenzen führt die Pflegeperson ohne ärztliche Anordnung eigenverantwortlich durch. -/
theorem kern_ohne_anordnung (m : Massnahme) (hb : m.bereich = .kernkompetenz) :
    zulaessigkeit m = .eigenverantwortlich := by
  simp [zulaessigkeit, hb]

/-- Befund (§ 15 Abs 3): Ist die Maßnahme nicht delegierbar, hilft auch eine Anordnung nicht. -/
theorem nicht_delegierbar_geht_vor (m : Massnahme) (hb : m.bereich = .medizinischeDiagnostikTherapie)
    (hd : m.nichtDelegierbar = true) : zulaessigkeit m = .nichtDelegierbar := by
  simp [zulaessigkeit, hb, hd]

/-- Befund (§ 15 Abs 1 Satz 2, **Lesart** durch Umkehrschluss aus Satz 2, siehe Annahmen 5; der VwGH hat in Ra 2023/11/0117, Rn 58, zur Fassung vor 2024
    „generelle Delegationen“ als keine ärztliche Anordnung gewertet, die Entscheidung betraf Diagnostik): Eine generelle Anordnung genügt nur für
    standardisierte diagnostische Maßnahmen (ausgewiesen: entfaltet `zulaessigkeit`). -/
theorem generelle_anordnung_nur_fuer_standardisierte_diagnostik (m : Massnahme)
    (hb : m.bereich = .medizinischeDiagnostikTherapie) (hd : m.nichtDelegierbar = false)
    (hg : m.anordnung = .generell) :
    zulaessigkeit m = .nachAnordnung ↔ m.standardisierteDiagnostik = true := by
  cases h : m.standardisierteDiagnostik <;> simp [zulaessigkeit, hb, hd, hg, h]

/-- Hilfssatz: Zum Tätigkeitsbereich gehört, was nicht „nicht delegierbar“ ist. -/
theorem imTaetigkeitsbereich_eq (m : Massnahme) : m.imTaetigkeitsbereich = !m.nichtDelegierbar := by
  unfold Massnahme.imTaetigkeitsbereich Massnahme.nichtDelegierbar
  cases m.imBerufsbild <;> cases m.andereQualifikationNoetig <;> rfl

/-- Hilfssatz: Nach Anordnung ist nur eine delegierbare Maßnahme zulässig. -/
theorem nachAnordnung_delegierbar (m : Massnahme) (hb : m.bereich = .medizinischeDiagnostikTherapie)
    (h : zulaessigkeit m = .nachAnordnung) : m.nichtDelegierbar = false := by
  cases hd : m.nichtDelegierbar
  · rfl
  · simp [zulaessigkeit, hb, hd] at h

/-- Hilfssatz: „Nicht delegierbar“ im Ergebnis gibt es nur für eine nicht delegierbare Maßnahme. -/
theorem nichtDelegierbar_ergebnis (m : Massnahme) (hb : m.bereich = .medizinischeDiagnostikTherapie)
    (h : zulaessigkeit m = .nichtDelegierbar) : m.nichtDelegierbar = true := by
  cases hd : m.nichtDelegierbar
  · cases ha : m.anordnung <;> simp_all [zulaessigkeit] <;> split at h <;> simp at h
  · rfl

/-- Befund (§ 15 Abs 1 und 3 GuKG, § 49 Abs 3 ÄrzteG): Wo das GuKG die Durchführung nach Anordnung zulässt, ist die Übertragung
    nach dem Ärztegesetz nicht unzulässig; wo sie nicht delegierbar ist, ist sie unzulässig. -/
theorem uebertragung_gleichlauf (m : Massnahme) (hb : m.bereich = .medizinischeDiagnostikTherapie)
    (a : Bool) :
    (zulaessigkeit m = .nachAnordnung →
      AerzteG.Berufspflichten.uebertragung m.imTaetigkeitsbereich a ≠ .unzulaessig) ∧
    (zulaessigkeit m = .nichtDelegierbar →
      AerzteG.Berufspflichten.uebertragung m.imTaetigkeitsbereich a = .unzulaessig) := by
  constructor
  · intro h
    have hd := nachAnordnung_delegierbar m hb h
    simp only [imTaetigkeitsbereich_eq, hd]
    cases a <;> simp [AerzteG.Berufspflichten.uebertragung]
  · intro h
    have hd := nichtDelegierbar_ergebnis m hb h
    simp [imTaetigkeitsbereich_eq, hd, AerzteG.Berufspflichten.uebertragung]

/-- Eine Infusion nach Einzelanordnung: medizinische Therapie, vom Berufsbild erfasst. -/
def infusion : Massnahme :=
  { bereich := .medizinischeDiagnostikTherapie, anordnung := .einzelfall, standardisierteDiagnostik := false,
    imBerufsbild := true, andereQualifikationNoetig := false }

/-- Beispiele für alle Ausgänge von `zulaessigkeit`. -/
example :
    zulaessigkeit { infusion with bereich := .kernkompetenz } = .eigenverantwortlich ∧
    zulaessigkeit infusion = .nachAnordnung ∧
    zulaessigkeit { infusion with anordnung := .keine } = .anordnungFehlt ∧
    zulaessigkeit { infusion with andereQualifikationNoetig := true } = .nichtDelegierbar ∧
    zulaessigkeit { infusion with bereich := .multiprofessionell } = .mitwirkungImTeam ∧
    zulaessigkeit { infusion with anordnung := .generell } = .anordnungFehlt ∧
    zulaessigkeit { infusion with anordnung := .generell, standardisierteDiagnostik := true } = .nachAnordnung := by
  decide

/-! ## Berufsberechtigung (§ 27) -/

/-- Die Bewerberin oder der Bewerber. Keine Voreinstellungen. -/
structure Bewerber where
  /-- Abs 1 Z 1: Handlungsfähigkeit in allen Belangen im Hinblick auf die Berufsausübung. -/
  handlungsfaehig : Bool
  /-- Abs 1 Z 2: gesundheitliche Eignung (Wertung). -/
  gesundheitlichGeeignet : Bool
  /-- Abs 1 Z 2: Vertrauenswürdigkeit im Übrigen (Wertung); Abs 2 kommt dazu. -/
  vertrauenswuerdigImUebrigen : Bool
  /-- Abs 1 Z 3: Qualifikationsnachweis nach §§ 28 bis 31. -/
  qualifikationsnachweis : Bool
  /-- Abs 1 Z 4: erforderliche Kenntnisse der deutschen Sprache. -/
  deutschKenntnisse : Bool
  /-- Abs 1 Z 5: Eintragung im Gesundheitsberuferegister. -/
  eingetragen : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis. -/
inductive Berechtigung where
  /-- Zur Ausübung berechtigt. -/
  | berechtigt
  /-- Alle Voraussetzungen außer der Eintragung im Gesundheitsberuferegister sind erfüllt. -/
  | eintragungFehlt
  /-- Nicht berechtigt (eine andere Voraussetzung fehlt). -/
  | nichtBerechtigt
  deriving DecidableEq, Repr

/-- § 27 Abs 2: „Nicht vertrauenswürdig ist jedenfalls“, wer wegen vorsätzlicher strafbarer Handlungen zu einer mehr als
    einjährigen Freiheitsstrafe (mehr als zwölf Monate) verurteilt ist, solange die Verurteilung nicht getilgt ist, und
    wenn die Begehung der gleichen oder einer ähnlichen Handlung bei Ausübung des Berufs zu befürchten ist. -/
def jedenfallsNichtVertrauenswuerdig (vorsatz : Bool) (freiheitsstrafeMonate : Nat) (getilgt wiederholungZuBefuerchten : Bool) :
    Bool :=
  vorsatz && decide (12 < freiheitsstrafeMonate) && !getilgt && wiederholungZuBefuerchten

/-- § 27 Abs 1: Berechtigt ist, wer alle fünf Voraussetzungen erfüllt; ohne die Eintragung allein fehlt nur die Eintragung. -/
def berechtigung (b : Bewerber) (jedenfallsNichtVertrauenswuerdig : Bool) : Berechtigung :=
  if b.handlungsfaehig && b.gesundheitlichGeeignet && (b.vertrauenswuerdigImUebrigen && !jedenfallsNichtVertrauenswuerdig) &&
      b.qualifikationsnachweis && b.deutschKenntnisse then
    (if b.eingetragen then .berechtigt else .eintragungFehlt)
  else .nichtBerechtigt

/-- Befund (§ 27 Abs 2): Wer jedenfalls nicht vertrauenswürdig ist, ist nicht berechtigt. -/
theorem verurteilung_ueber_einem_jahr_nie_vertrauenswuerdig (b : Bewerber) :
    berechtigung b true = .nichtBerechtigt := by
  simp [berechtigung]

/-- Befund (§ 27 Abs 1 Z 5): Ohne Eintragung im Gesundheitsberuferegister ist man nie „berechtigt“. -/
theorem ohne_eintragung_nie_berechtigt (b : Bewerber) (j : Bool) (h : b.eingetragen = false) :
    berechtigung b j ≠ .berechtigt := by
  unfold berechtigung
  split <;> simp [h]

/-- Beispiele (§ 27 Abs 2): Eine Verurteilung zu genau zwölf Monaten genügt nicht, zu 13 Monaten bei nicht getilgter Verurteilung und
    befürchteter Wiederholung schon; ist die Verurteilung getilgt, nicht. -/
example :
    jedenfallsNichtVertrauenswuerdig true 12 false true = false ∧
    jedenfallsNichtVertrauenswuerdig true 13 false true = true ∧
    jedenfallsNichtVertrauenswuerdig true 13 true true = false := by
  decide

/-- Eine Bewerberin, die alle Voraussetzungen erfüllt. -/
def pflegerin : Bewerber :=
  { handlungsfaehig := true, gesundheitlichGeeignet := true, vertrauenswuerdigImUebrigen := true,
    qualifikationsnachweis := true, deutschKenntnisse := true, eingetragen := true }

/-- Beispiele für alle Ausgänge von `berechtigung`. -/
example :
    berechtigung pflegerin false = .berechtigt ∧
    berechtigung { pflegerin with eingetragen := false } false = .eintragungFehlt ∧
    berechtigung { pflegerin with deutschKenntnisse := false } false = .nichtBerechtigt := by
  decide

/-! ## Arbeitskräfteüberlassung (§ 35 Abs 2) -/

/-- § 35 Abs 2 Z 1: Der Beschäftiger setzt „nicht mehr als 15 v.H. des Pflegepersonals“ durch Arbeitskräfteüberlassung ein
    (Lesart: bezogen auf das gesamte Pflegepersonal einschließlich der überlassenen Kräfte). -/
def ueberlassungsquoteOk (ueberlassene gesamtesPflegepersonal : Nat) : Bool :=
  decide (100 * ueberlassene ≤ 15 * gesamtesPflegepersonal)

/-- Befund (§ 35 Abs 2 Z 1): Bei 100 Pflegekräften dürfen 15 überlassen sein, 16 nicht. -/
theorem ueberlassung_15_prozent :
    ueberlassungsquoteOk 15 100 = true ∧ ueberlassungsquoteOk 16 100 = false := by
  decide

/-- Befund (§ 35 Abs 2 Z 1): Wird die Quote bei `u` überlassenen Kräften eingehalten, dann auch bei weniger. -/
theorem weniger_ueberlassene_bleibt_ok (u u' g : Nat) (h : u' ≤ u) (hu : ueberlassungsquoteOk u g = true) :
    ueberlassungsquoteOk u' g = true := by
  simp [ueberlassungsquoteOk] at hu ⊢
  omega

end AustrianLawLean.GuKG.Kompetenz
