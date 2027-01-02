import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bankgeheimnis und seine Ausnahmen (§ 38 BWG)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Bankwesengesetz (BWG), Gesetzesnummer `10004827`, § 38 (`NOR40278467`). Eine kundgemachte künftige
Fassung gibt es nicht (Abfrage mit `--datum 2029-06-01`: dieselbe Dokumentnummer).

Zitate:
* **§ 38 Abs 1 BWG:** „Kreditinstitute, ihre Gesellschafter, Organmitglieder, Beschäftigte sowie sonst für Kreditinstitute tätige Personen dürfen
  Geheimnisse, die ihnen ausschließlich auf Grund der Geschäftsverbindungen mit Kunden oder auf Grund des § 75 Abs. 3 anvertraut oder zugänglich gemacht worden
  sind, nicht offenbaren oder verwerten (Bankgeheimnis). Die Geheimhaltungsverpflichtung gilt zeitlich unbegrenzt.“
* **§ 38 Abs 2 BWG:** „Die Verpflichtung zur Wahrung des Bankgeheimnisses besteht nicht 1. in einem Strafverfahren gegenüber den Staatsanwaltschaften und Gerichten nach
  Maßgabe der §§ 116, 210 Abs. 3 der Strafprozeßordnung 1975 – StPO, BGBl. Nr. 631/1975, und in einem Strafverfahren wegen vorsätzlicher Finanzvergehen, ausgenommen
  Finanzordnungswidrigkeiten, gegenüber den Finanzstrafbehörden nach Maßgabe der §§ 89, 99 Abs. 6 des Finanzstrafgesetzes – FinStrG, BGBl. Nr. 129/1958; […]
  3. im Falle des Todes des Kunden gegenüber dem Abhandlungsgericht und Gerichtskommissär; 4. wenn der Kunde minderjährig oder sonst pflegebefohlen ist, gegenüber dem
  Vormundschafts- oder Pflegschaftsgericht; 5. wenn der Kunde der Offenbarung des Geheimnisses ausdrücklich zustimmt; die Zustimmung muss ihre Anwendungsfälle deutlich
  umschreiben und entweder schriftlich oder mittels einer eindeutig bestätigenden Handlung elektronisch erfolgen; 6. für allgemein gehaltene bankübliche Auskünfte über
  die wirtschaftliche Lage eines Unternehmens, wenn dieses der Auskunftserteilung nicht ausdrücklich widerspricht; 7. soweit die Offenbarung zur Klärung von
  Rechtsangelegenheiten aus dem Verhältnis zwischen Kreditinstitut und Kunden erforderlich ist; […] 9. im Fall der Verpflichtung zur Auskunftserteilung an die FMA gemäß
  dem WAG und dem BörseG; […] 11. gegenüber Abgabenbehörden des Bundes und dem Amt für Betrugsbekämpfung auf ein Auskunftsverlangen gemäß § 8 des Kontenregister- und
  Konteneinschaugesetzes – KontRegG, BGBl. I Nr. 116/2015;“ 
  2. „im Falle der Verpflichtung zur Auskunftserteilung nach § 41 Abs. 1 und 2, § 61 Abs. 1, § 93 und § 93a;“ 8. „hinsichtlich der Meldepflicht des § 25 Abs. 1 des
  Erbschafts- und Schenkungssteuergesetzes;“ 10. „für Zwecke des automatischen Informationsaustausches von Informationen über Finanzkonten gemäß dem Gemeinsamer
  Meldestandard-Gesetz – GMSG, BGBl. I Nr. 116/2015 sowie zur Erfüllung der Sorgfalts- und Meldepflichten nach dem Krypto-Meldepflichtgesetz – Krypto-MPfG, BGBl. I
  Nr. 96/2025;“ 12. „hinsichtlich der Übermittlungspflicht des § 3 KontRegG und der Auskunftserteilung nach § 4 KontRegG;“ 13. „Hinsichtlich der Meldepflicht der
  §§ 3 und 5 des Kapitalabfluss-Meldegesetzes, BGBl. I Nr. 116/2015;“ 14. „hinsichtlich der Informationsbereitstellung gemäß § 16 Abs. 6 FM-GwG und des
  Informationsaustausches gemäß § 22 Abs. 2 und § 24 Abs. 6 FM-GwG jeweils zur Verhinderung der Geldwäscherei oder Terrorismusfinanzierung;“ 15. „hinsichtlich der
  Übermittlungspflicht gemäß § 18a Abs. 8 des Umsatzsteuergesetzes 1994 – UStG 1994, BGBl. Nr. 663/1994, für die Zwecke von Art. 24b der Verordnung (EU) Nr. 904/2010;“
  16. „hinsichtlich der Informationsbereitstellung gemäß § 12 Abs. 2 und 3 des Sanktionengesetzes 2024 – SanktG 2024, BGBl. I Nr. 5/2025 und des
  Informationsaustausches gemäß § 12 Abs. 6 und § 14 Abs. 2 SanktG 2024 jeweils zur Überwachung der Einhaltung von Sanktionsmaßnahmen;“ 17. „für Zwecke der Erfüllung
  der Meldepflicht sowie des automatischen Informationsaustausches von Meldungen gemäß dem EU-Meldepflichtgesetz, BGBl. I Nr. 91/2019.“
* **§ 38 Abs 1 Satz 3 BWG:** „Werden Organen von Behörden sowie der Oesterreichischen Nationalbank bei ihrer dienstlichen Tätigkeit Tatsachen bekannt, die dem
  Bankgeheimnis unterliegen, so dürfen sie diese Tatsachen nur dann veröffentlichen oder zugänglich machen, wenn sie nicht der Geheimhaltung gemäß § 6 des
  Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024, unterliegen.“
* **§ 38 Abs 4 BWG:** „Die Bestimmungen der Abs. 1 bis 3 gelten auch für Finanzinstitute und Unternehmen der Vertragsversicherung bezüglich § 75 Abs. 3 und für
  Sicherungseinrichtungen, ausgenommen die gemäß den §§ 93 bis 93b erforderliche Zusammenarbeit mit anderen Sicherungssystemen sowie Einlagensicherungseinrichtungen
  und Anlegerentschädigungssystemen.“
* **§ 38 Abs 3 BWG:** „Ein Kreditinstitut kann sich auf das Bankgeheimnis insoweit nicht berufen, als die Offenbarung des Geheimnisses zur Feststellung seiner eigenen
  Abgabepflicht erforderlich ist.“
* **§ 38 Abs 6 BWG:** „Ist für die Erbringung von Bankgeschäften mit dem Kunden die Verwendung von Fernkommunikationsmitteln vereinbart, so kann das Schriftlichkeitserfordernis
  für die Entbindung vom Bankgeheimnis durch den Kunden gemäß Abs. 2 Z 5 abweichend von § 886 ABGB durch die starke Kundenauthentifizierung gemäß § 4 Z 28 ZaDiG 2018
  erfüllt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: „BWG §38“ und „BWG 1993 §38“ (Justiz 31, VwGH 22, VfGH 0 Rechtssätze), alle im Text gelesen.
* **OGH RS0013538 (1 Ob 609/93 u. a., ECLI:AT:OGH0002:1993:RS0013538):** »Dem Kunden und nach seinem Tod dem zur Vertretung des Nachlasses bestellten
  Verlassenschaftskurator ist das Kreditinstitut jederzeit zur Auskunft über den Stand der Konten oder über Einzelheiten der Geschäftsbeziehung verpflichtet.«
  Das Bankgeheimnis gilt also nicht gegenüber dem Kunden: `Anfrager.kunde` und `Anfrager.nachlassvertreter` ergeben `Ergebnis.kundeAuskunft`.
* **OGH RS0102509 (7 Ob 610/95 u. a., ECLI:AT:OGH0002:1996:RS0102509):** »Der Beweis der Kundeneigenschaft obliegt demjenigen, der sich darauf gegenüber der Bank
  beruft und Auskunft erhalten will.« Fehlt der Nachweis, ist das Ergebnis `Ergebnis.nachweisFehlt`.
* **OGH RS0134594 (10 Ob 43/23f, ECLI:AT:OGH0002:2023:RS0134594):** »Kann die Kundeneigenschaft von jener Person, die sich gegenüber der Bank darauf beruft, nicht
  nachgewiesen werden, ist die Bank vertraglich nicht zur Auskunft über die aktuellen Einlage- bzw Buchstände verpflichtet.«
* **OGH RS0130973 (2 Ob 183/15y u. a., ECLI:AT:OGH0002:2016:RS0130973):** »§ 38 Abs 2 Z 3 BWG differenziert nicht zwischen Geheimnissen des verstorbenen Kunden und
  solchen anderer Personen, die Berufung der Bank auf das Bankgeheimnis wird dadurch gegenüber dem Gerichtskommissär und dem Abhandlungsgericht grundsätzlich
  ausgeschlossen. Mit dem Hinweis auf Rechte Dritter oder von Kontomitinhabern kann die Auskunft nicht verweigert werden […].« Das Modell wertet den Einwand eines Mitinhabers
  in keinem Fall (`mitinhaber_einwand_egal`); der Rechtssatz betrifft aber nur die Ausnahme der Z 3 (Abhandlungsgericht und Gerichtskommissär). Bei den anderen Ausnahmen
  (etwa der Zustimmung nur eines Kontoinhabers nach Z 5) ist das eine Annahme des Moduls (siehe Nicht modelliert).
* **Issue #143, teilweise (Zustimmung nur eines Mitinhabers nach Z 5, keine einschlägige Entscheidung gefunden):** Gesucht im RIS (Justiz, Volltext zu Bankgeheimnis, Gemeinschaftskonto, Kontomitinhaber, Mitinhaber, Oderkonto; Norm BWG § 38 Abs 2 Z 5): kein Rechtssatz und keine Entscheidung, die
  die Zustimmung nur eines von mehreren Mitinhabern zur Offenbarung betrifft. Nur mittelbare Anhaltspunkte, keine Entscheidung der Frage und kein Rechtsprechungssatz des Moduls:
  **OGH RS0017339 (3 Ob 610/90 u. a., ECLI:AT:OGH0002:1990:RS0017339):** »Die Einzelverfügungsberechtigung erstreckt sich aber nur auf die jeweiligen Forderungen gegen die Bank und nicht auf das Kontovertragsverhältnis.« Das spricht
  Verfügungen über Forderungen an, nicht die Offenbarung von Daten; ein Schluss auf Z 5 wäre Analogie. **OGH RS0106969 (7 Ob 2299/96f, ECLI:AT:OGH0002:1997:RS0106969):** »Bei Beurteilung einer das Bankgeheimnis aufhebenden Erklärung als wirksam kommt es darauf an, ob für den Kunden die Reichweite seines Verzichtes auf das Bankgeheimnis objektiv überschaubar ist.«
  (zur Wirksamkeit der Erklärung des Kunden, nicht zum Mitinhaber). **OGH 6 Ob 287/08m (16. 4. 2009):** „… eine Auskunftserteilung durch die Bank jedenfalls insoweit nicht verweigert werden kann, als durch die Auskunft nicht in die Rechte der Kontomitinhaber des Erblassers eingegriffen wird“ (Verlassenschaftsgericht, Z 3);
  weiter geht RS0130973 (2 Ob 183/15y u. a., siehe oben), wonach Z 3 »nicht zwischen Geheimnissen des verstorbenen Kunden und solchen anderer Personen« differenziert. Der Wortlaut der Z 5 nennt „der Kunde“ im Singular und regelt Mitinhaber nicht. Das Modell bleibt bei der Lesart, den Widerspruch nicht zu werten; offen.

Weitere Rechtssätze (nicht modelliert; sie widersprechen dem Modell nicht):
* **OGH RS0115218:** Nach der damaligen Fassung setzte eine Entbindung die Unterschrift des Kunden voraus; eine Klausel in AGB erweckt den irreführenden Eindruck,
  sie werde dadurch Vertragsinhalt. Seit der Novelle genügt auch eine eindeutig bestätigende elektronische Handlung (Z 5).
* **OGH RS0128520, RS0131821:** Die Abtretung einer nicht titulierten Kreditforderung an einen Zessionar ohne Bankgeheimnis ohne Zustimmung verstößt gegen § 38.
* **OGH RS0105909:** Z 1 verlangt einen unmittelbaren und konkreten Konnex zwischen dem Verdacht und den geschützten Informationen (`massgabeErfuellt`).
* **VwGH 94/17/0297:** Gesetzliche Auskunftspflichten wie die devisenrechtliche des § 20 DevG können das Bankgeheimnis auch ohne Ausnahme in § 38 durchbrechen
  (`Anfrager.dritter` mit `geheimnisGilt` ist dann nicht das Ende der Prüfung).
* **OGH RS0131824:** Offenbarung ist »die Mitteilung an eine Person […], der das Geheimnis bisher nicht bekannt oder zumindest nicht sicher bekannt war«.
* **OGH RS0129871:** Klagt die Bank frühere Organe auf Schadenersatz, steht ihr das Bankgeheimnis nicht entgegen; die Öffentlichkeit ist dann (teilweise) auszuschließen.
* **OGH RS0111077, RS0108971:** Die Ausnahmen der Z 3 und Z 1 gelten auch gegenüber ausländischen Abhandlungsgerichten (Rechtshilfe) und für ausländische Strafverfahren.
* **VwGH 2007/15/0120:** Konten Dritter darf die Finanzstrafbehörde nur einsehen, wenn der Verdacht gegen den Beschuldigten mit ihnen in sachlichem Zusammenhang steht.
* **VwGH 96/15/0267:** Was die Behörde durch eine Beschlagnahme beim Rechtsanwalt der Bank erfährt, darf nicht zum Nachteil des Kunden herangezogen werden.
* **LG Klagenfurt RKL0000036:** Bilder der Überwachungskamera eines Geldausgabeautomaten unterliegen nicht dem Bankgeheimnis.

## Befunde

* **Wer den Kunden fragt, fragt nie einen Dritten (`kunde_nie_geheimnis`):** Gegenüber dem Kunden (und nach seinem Tod dem Nachlassvertreter) gibt es kein Bankgeheimnis, sofern er die Kundeneigenschaft nachweist.
* **Ohne Ausnahme gilt das Geheimnis (`geheimnis_gilt_nur_ohne_ausnahme`):** Das Ergebnis `geheimnisGilt` kommt nur vor, wenn der Fragende kein Kunde ist und keine Ausnahme des Abs 2 oder 3 vorliegt. Ein Dritter ohne
  Zustimmung bekommt keine Auskunft (`bwg_beispiel_pruefung`).
* **Die Zustimmung (Z 5) wirkt nur mit Form (`zustimmung_formlos_unwirksam`, `ska_nur_bei_fernkommunikation`):** Ausdrücklich, mit deutlich umschriebenen Anwendungsfällen und schriftlich oder mit eindeutig bestätigender Handlung elektronisch.
  Die starke Kundenauthentifizierung ersetzt die Schriftlichkeit nur, wenn Fernkommunikationsmittel vereinbart sind (Abs 6).
* **Das Abhandlungsgericht fragt nach dem Tod des Kunden (`abhandlung_nach_tod`):** Ausnahme Z 3, unabhängig vom Einwand eines Mitinhabers (OGH RS0130973).
* **Finanzstrafbehörde nur bei vorsätzlichem Finanzvergehen (`finanzstrafbehoerde_nur_vorsatz`):** Bei bloßer Finanzordnungswidrigkeit gilt die Ausnahme der Z 1 nicht; es bleibt beim Geheimnis, wenn auch keine andere Ausnahme zutrifft (im Beispiel keine).
* **Ausgewiesen:** `kunde_nie_geheimnis`, `kunde_ohne_nachweis`, `zustimmung_formlos_unwirksam`, `ska_nur_bei_fernkommunikation` und `mitinhaber_einwand_egal` entfalten die Definitionen `pruefung` und `zustimmungGueltig` (das Feld `mitinhaberWiderspricht` wird nie gelesen); die Aussage steckt in der Übersetzung des Wortlauts.

* **Erbschaftssteuer nur noch in Altfällen (`bwg_bankgeheimnis_meldungen`):** Die Meldepflicht des § 25 Abs 1 ErbStG, für die Z 8 das Bankgeheimnis öffnet, ist
  nach § 34 Abs 1 Z 14 ErbStG nur mehr auf Vorgänge anzuwenden, für die die Steuerschuld vor dem 1. August 2008 entstanden ist.

**Annahmen:** Die Verfahrensvoraussetzungen (Maßgabe der §§ 116, 210 Abs 3 StPO, der §§ 89, 99 Abs 6 FinStrG, des § 8 KontRegG und die Verpflichtung zur Auskunftserteilung an die FMA) prüft das Modell
nicht, sie sind im Feld `massgabeErfuellt` Angaben des Aufrufers. „Ausnahme“ heißt: Die Verpflichtung zur Wahrung besteht nicht, die Bank darf offenbaren; ob sie dazu verpflichtet ist, ordnet die jeweils zugrunde liegende Norm an
(Ergebnis `darfOffenbaren`).

## Nicht modelliert

* @nicht-modelliert 10004827/p38/abs5: Verfassungsbestimmung über das Quorum für Änderungen durch den Nationalrat.
* Ob die Auskunfts-, Melde- oder Übermittlungspflicht selbst besteht, auf die die Z 2, 8, 10, 12 bis 17 verweisen: Das ist die Eingabe `pflichtBesteht` von `meldeausnahme`.
* Ob der Widerspruch eines Kontomitinhabers bei anderen Ausnahmen als Z 3 zählt, etwa wenn nur ein Mitinhaber nach Z 5 zustimmt: Das Modell wertet ihn nie (RS0130973 betrifft nur Z 3).
* Die Verfassungsbestimmung des Abs 5, der Verwertungsbegriff und die Frage, wer Dritter ist (etwa Konto-Mitinhaber, Bevollmächtigte), die Haftung
  bei Verstößen (§ 101 BWG) und die Reichweite des Auskunftsanspruchs des Kunden gegen die Bank (siehe OGH RS0134594).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 38 BWG, OGH RS0013538, RS0102509, RS0134594, RS0130973 | `bwg_bankgeheimnis_verpflichtete`, `bwg_bankgeheimnis_meldungen`, `kunde_nie_geheimnis`, `geheimnis_gilt_nur_ohne_ausnahme`, `zustimmung_formlos_unwirksam`, `ska_nur_bei_fernkommunikation`, `mitinhaber_einwand_egal`

namespace AustrianLawLean.BWG.Bankgeheimnis

open Grundlagen.Wertung

/-- Wer fragt? -/
inductive Anfrager where
  /-- Der Kunde selbst (kein Dritter). -/
  | kunde
  /-- Nach dem Tod des Kunden der zur Vertretung des Nachlasses bestellte Verlassenschaftskurator (OGH RS0013538). -/
  | nachlassvertreter
  /-- Staatsanwaltschaft oder Strafgericht (Z 1, erster Halbsatz). -/
  | strafverfolgung
  /-- Finanzstrafbehörde (Z 1, zweiter Halbsatz). -/
  | finanzstrafbehoerde
  /-- Abhandlungsgericht oder Gerichtskommissär (Z 3). -/
  | abhandlung
  /-- Vormundschafts- oder Pflegschaftsgericht (Z 4). -/
  | pflegschaft
  /-- Finanzmarktaufsicht (Z 9). -/
  | fma
  /-- Abgabenbehörde des Bundes oder Amt für Betrugsbekämpfung (Z 11). -/
  | abgabenbehoerde
  /-- Jeder andere Dritte. -/
  | dritter
  deriving DecidableEq, Repr

/-- In welcher Form liegt die Zustimmung des Kunden vor? -/
inductive Form where
  /-- Schriftlich. -/
  | schriftlich
  /-- Elektronisch, durch eine eindeutig bestätigende Handlung. -/
  | elektronischBestaetigt
  /-- Starke Kundenauthentifizierung nach § 4 Z 28 ZaDiG 2018 (§ 38 Abs 6: ersetzt die Schriftlichkeit bei vereinbarter Fernkommunikation). -/
  | starkeKundenauthentifizierung
  /-- Formlos (etwa mündlich). -/
  | formlos
  deriving DecidableEq, Repr

/-- Die Zustimmung des Kunden nach Z 5. Alle Felder sind Angaben des Aufrufers. -/
structure Zustimmung where
  /-- Eine Zustimmung liegt vor. -/
  vorhanden : Bool
  /-- Die Zustimmung ist ausdrücklich. -/
  ausdruecklich : Bool
  /-- Die Zustimmung umschreibt ihre Anwendungsfälle deutlich. -/
  faelleUmschrieben : Bool
  /-- Form der Zustimmung. -/
  form : Form
  /-- Für Bankgeschäfte mit dem Kunden ist die Verwendung von Fernkommunikationsmitteln vereinbart (Abs 6). -/
  fernkommunikationVereinbart : Bool
  deriving DecidableEq, Repr

/-- Der Sachverhalt der Anfrage. Alle Felder sind Angaben des Aufrufers. -/
structure Sachverhalt where
  /-- Wer fragt. -/
  anfrager : Anfrager
  /-- Das Geheimnis wurde der Bank ausschließlich auf Grund der Geschäftsverbindung mit Kunden oder auf Grund des § 75 Abs 3 anvertraut oder zugänglich gemacht (Abs 1). -/
  ausGeschaeftsverbindung : Bool
  /-- Der Anfragende hat die Kundeneigenschaft nachgewiesen (OGH RS0102509). -/
  kundeneigenschaftNachgewiesen : Bool
  /-- Die in der Norm genannten Verfahrensvoraussetzungen (StPO, FinStrG, KontRegG, Auskunftspflicht an die FMA) sind erfüllt. -/
  massgabeErfuellt : Bool
  /-- Das Finanzstrafverfahren betrifft ein vorsätzliches Finanzvergehen, kein Finanzordnungswidrigkeit. -/
  vorsatzFinanzvergehen : Bool
  /-- Der Kunde ist verstorben (Z 3). -/
  kundeVerstorben : Bool
  /-- Der Kunde ist minderjährig oder sonst pflegebefohlen (Z 4). -/
  kundePflegebefohlen : Bool
  /-- Die Zustimmung des Kunden (Z 5). -/
  zustimmung : Zustimmung
  /-- Es geht um eine allgemein gehaltene, bankübliche Auskunft über die wirtschaftliche Lage eines Unternehmens (Z 6). -/
  bankuebAuskunftUnternehmen : Bool
  /-- Das Unternehmen hat der Auskunftserteilung ausdrücklich widersprochen (Z 6). -/
  unternehmenWiderspricht : Bool
  /-- Die Offenbarung ist zur Klärung von Rechtsangelegenheiten aus dem Verhältnis zwischen Kreditinstitut und Kunden erforderlich (Z 7). -/
  rechtsangelegenheitErforderlich : Bool
  /-- Die Offenbarung ist zur Feststellung der eigenen Abgabepflicht des Kreditinstituts erforderlich (Abs 3). -/
  eigeneAbgabepflicht : Bool
  /-- Eine der hier nicht einzeln modellierten Ausnahmen (Z 2, 8, 10, 12 bis 17) trifft zu. -/
  sonstigeAusnahme : Bool
  /-- Ein Kontomitinhaber oder Dritter widerspricht der Auskunft (im Modell ohne Bedeutung für das Ergebnis; gedeckt durch OGH RS0130973 nur für die Ausnahme der Z 3, sonst Annahme). -/
  mitinhaberWiderspricht : Bool
  deriving DecidableEq, Repr

/-- Auf welche Stelle des § 38 stützt sich die Ausnahme? `abs2 0` steht für die hier nicht einzeln modellierten Ziffern (Z 2, 8, 10, 12 bis 17). -/
inductive Grund where
  /-- Eine Ziffer des Abs 2. -/
  | abs2 (z : Nat)
  /-- Abs 3: eigene Abgabepflicht des Kreditinstituts. -/
  | abs3
  deriving DecidableEq, Repr

/-- Ehrliches Ergebnis: Auskunft an den Kunden, Ausnahme vom Geheimnis, Geheimnis, kein Geheimnis oder fehlender Nachweis sind verschieden. -/
inductive Ergebnis where
  /-- Kein Bankgeheimnis im Sinn des Abs 1 (nicht ausschließlich auf Grund der Geschäftsverbindung bekannt). -/
  | keinBankgeheimnis
  /-- Der Kunde (oder sein Nachlassvertreter) hat seine Kundeneigenschaft nachgewiesen: Die Bank ist zur Auskunft verpflichtet (OGH RS0013538). -/
  | kundeAuskunft
  /-- Die Kundeneigenschaft ist nicht nachgewiesen: keine Auskunftspflicht (OGH RS0134594). -/
  | nachweisFehlt
  /-- Die Verpflichtung zur Wahrung des Bankgeheimnisses besteht nicht (Abs 2 oder 3): Die Bank darf offenbaren. -/
  | darfOffenbaren (g : Grund)
  /-- Das Bankgeheimnis gilt: Die Bank darf nicht offenbaren. -/
  | geheimnisGilt
  deriving DecidableEq, Repr

/-- Ist die Zustimmung nach Z 5 und Abs 6 wirksam? Die Schriftlichkeit kann durch die starke Kundenauthentifizierung nur bei vereinbarter Fernkommunikation erfüllt werden.
    * @key 10004827/p38/abs2/z5
    * @key 10004827/p38/abs6 -/
def zustimmungGueltig (z : Zustimmung) : Bool :=
  z.vorhanden && z.ausdruecklich && z.faelleUmschrieben &&
    (match z.form with
      | .schriftlich => true
      | .elektronischBestaetigt => true
      | .starkeKundenauthentifizierung => z.fernkommunikationVereinbart
      | .formlos => false)

/-- Die erste zutreffende Ausnahme des Abs 2 oder 3, in der Reihenfolge der Ziffern.
    * @key 10004827/p38/abs2/satz1
    * @key 10004827/p38/abs2/z1
    * @key 10004827/p38/abs2/z3
    * @key 10004827/p38/abs2/z4
    * @key 10004827/p38/abs2/z6
    * @key 10004827/p38/abs2/z7
    * @key 10004827/p38/abs2/z9
    * @key 10004827/p38/abs2/z11
    * @key 10004827/p38/abs3 -/
def ausnahmeGrund (s : Sachverhalt) : Option Grund :=
  if s.anfrager = .strafverfolgung && s.massgabeErfuellt then some (.abs2 1)
  else if s.anfrager = .finanzstrafbehoerde && s.massgabeErfuellt && s.vorsatzFinanzvergehen then some (.abs2 1)
  else if s.anfrager = .abhandlung && s.kundeVerstorben then some (.abs2 3)
  else if s.anfrager = .pflegschaft && s.kundePflegebefohlen then some (.abs2 4)
  else if zustimmungGueltig s.zustimmung then some (.abs2 5)
  else if s.anfrager = .dritter && s.bankuebAuskunftUnternehmen && !s.unternehmenWiderspricht then some (.abs2 6)
  else if s.rechtsangelegenheitErforderlich then some (.abs2 7)
  else if s.anfrager = .fma && s.massgabeErfuellt then some (.abs2 9)
  else if s.anfrager = .abgabenbehoerde && s.massgabeErfuellt then some (.abs2 11)
  else if s.sonstigeAusnahme then some (.abs2 0)
  else if s.eigeneAbgabepflicht then some .abs3
  else none

/-- Prüfung des Bankgeheimnisses.
    * @key 10004827/p38/abs1/satz1
    * @key 10004827/p38/abs1/satz2 -/
def pruefung (s : Sachverhalt) : Ergebnis :=
  if !s.ausGeschaeftsverbindung then .keinBankgeheimnis
  else if s.anfrager = .kunde || s.anfrager = .nachlassvertreter then
    (if s.kundeneigenschaftNachgewiesen then .kundeAuskunft else .nachweisFehlt)
  else
    match ausnahmeGrund s with
    | some g => .darfOffenbaren g
    | none => .geheimnisGilt

/-- Ein Dritter ohne Ausnahme und ohne Zustimmung. -/
def dritterOhneGrund : Sachverhalt :=
  { anfrager := .dritter, ausGeschaeftsverbindung := true, kundeneigenschaftNachgewiesen := false,
    massgabeErfuellt := false, vorsatzFinanzvergehen := false, kundeVerstorben := false, kundePflegebefohlen := false,
    zustimmung := { vorhanden := false, ausdruecklich := false, faelleUmschrieben := false, form := .formlos, fernkommunikationVereinbart := false },
    bankuebAuskunftUnternehmen := false, unternehmenWiderspricht := false, rechtsangelegenheitErforderlich := false,
    eigeneAbgabepflicht := false, sonstigeAusnahme := false, mitinhaberWiderspricht := false }

/-- Wer nach § 38 zum Schweigen verpflichtet ist. -/
inductive Person where
  /-- Das Kreditinstitut, seine Gesellschafter, Organmitglieder, Beschäftigten und sonst für es tätige Personen. -/
  | kreditinstitut
  /-- Finanzinstitut oder Unternehmen der Vertragsversicherung. -/
  | finanzinstitutOderVersicherung
  /-- Sicherungseinrichtung. -/
  | sicherungseinrichtung
  /-- Anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ist die Person an das Bankgeheimnis gebunden? `bezug75Abs3`: die Kenntnis stammt aus § 75 Abs 3 (nur für Finanzinstitute und
    Versicherer maßgeblich). `sicherungsZusammenarbeit`: die Zusammenarbeit einer Sicherungseinrichtung nach §§ 93 bis 93b. Für
    andere Personen sagt § 38 nichts.
    * @key 10004827/p38/abs4 -/
def gebunden (p : Person) (bezug75Abs3 sicherungsZusammenarbeit : Bool) : Wertung :=
  match p with
  | .kreditinstitut => .ja
  | .finanzinstitutOderVersicherung => if bezug75Abs3 then .ja else .offen
  | .sicherungseinrichtung => if sicherungsZusammenarbeit then .nein else .ja
  | .anderer => .offen

/-- Darf eine Behörde oder die Oesterreichische Nationalbank eine dienstlich bekannt gewordene, vom Bankgeheimnis erfasste Tatsache
    veröffentlichen oder zugänglich machen? Nein, wenn sie der Geheimhaltung nach § 6 IFG unterliegt; sonst ist nur dieser
    Verbotsgrund verneint.
    * @key 10004827/p38/abs1/satz3 -/
def behoerdeDarfVeroeffentlichen (unterliegtIfgGeheimhaltung : Wertung) : Wertung :=
  match unterliegtIfgGeheimhaltung with
  | .ja => .nein
  | .nein => .offen
  | .offen => .offen

/-- Die Ausnahmen, die an eine Melde-, Auskunfts- oder Übermittlungspflicht anknüpfen. -/
inductive Meldezweck where
  /-- Z 2: Auskunft nach § 41 Abs 1 und 2, § 61 Abs 1, §§ 93, 93a BWG. -/
  | auskunftNachBwg
  /-- Z 8: § 25 Abs 1 ErbStG. -/
  | erbschaftssteuer
  /-- Z 10: Gemeinsamer Meldestandard (GMSG). -/
  | gmsg
  /-- Z 10: Krypto-Meldepflichtgesetz. -/
  | kryptoMeldepflicht
  /-- Z 12: §§ 3 und 4 KontRegG. -/
  | kontenregister
  /-- Z 13: §§ 3 und 5 Kapitalabfluss-Meldegesetz. -/
  | kapitalabfluss
  /-- Z 14: Informationen nach dem FM-GwG gegen Geldwäscherei und Terrorismusfinanzierung. -/
  | geldwaesche
  /-- Z 15: § 18a Abs 8 UStG 1994. -/
  | umsatzsteuer
  /-- Z 16: Sanktionengesetz 2024. -/
  | sanktionen
  /-- Z 17: EU-Meldepflichtgesetz. -/
  | euMeldepflicht
  deriving DecidableEq, Repr

/-- Beginn der Anwendung der Krypto-Meldepflicht in Z 10 (§ 107 Abs 119). -/
def abKrypto : Grundlagen.Datum := ⟨2026, 1, 1⟩

/-- Besteht das Bankgeheimnis für diesen Meldezweck nicht? `ja`, wenn die genannte Pflicht im Fall besteht (bei der
    Erbschaftssteuer nur für Vorgänge mit Steuerschuld vor dem 1. August 2008, `altfallErbschaftssteuer`; bei der
    Krypto-Meldepflicht ab 1. Jänner 2026). Sonst `offen`, weil eine andere Ausnahme greifen kann.
    * @key 10004827/p38/abs2/z2
    * @key 10004827/p38/abs2/z8
    * @key 10004827/p38/abs2/z10
    * @key 10004827/p38/abs2/z12
    * @key 10004827/p38/abs2/z13
    * @key 10004827/p38/abs2/z14
    * @key 10004827/p38/abs2/z15
    * @key 10004827/p38/abs2/z16
    * @key 10004827/p38/abs2/z17 -/
def meldeausnahme (z : Meldezweck) (pflichtBesteht altfallErbschaftssteuer : Bool) (tag : Grundlagen.Datum) : Wertung :=
  if !pflichtBesteht then .offen
  else match z with
    | .erbschaftssteuer => if altfallErbschaftssteuer then .ja else .offen
    | .kryptoMeldepflicht => if Grundlagen.Datum.lt tag abKrypto then .offen else .ja
    | .auskunftNachBwg => .ja
    | .gmsg => .ja
    | .kontenregister => .ja
    | .kapitalabfluss => .ja
    | .geldwaesche => .ja
    | .umsatzsteuer => .ja
    | .sanktionen => .ja
    | .euMeldepflicht => .ja

/-! ## Sätze -/

/-- Der Kunde (mit Nachweis der Kundeneigenschaft) erhält Auskunft; das Geheimnis gilt ihm gegenüber nie. -/
theorem kunde_nie_geheimnis (s : Sachverhalt) (h1 : s.ausGeschaeftsverbindung = true) (h2 : s.anfrager = .kunde ∨ s.anfrager = .nachlassvertreter)
    (h3 : s.kundeneigenschaftNachgewiesen = true) : pruefung s = .kundeAuskunft := by
  unfold pruefung
  rcases h2 with h2 | h2 <;> simp [h1, h2, h3]

/-- Ohne Nachweis der Kundeneigenschaft keine Auskunftspflicht (OGH RS0102509, RS0134594). -/
theorem kunde_ohne_nachweis (s : Sachverhalt) (h1 : s.ausGeschaeftsverbindung = true) (h2 : s.anfrager = .kunde ∨ s.anfrager = .nachlassvertreter)
    (h3 : s.kundeneigenschaftNachgewiesen = false) : pruefung s = .nachweisFehlt := by
  unfold pruefung
  rcases h2 with h2 | h2 <;> simp [h1, h2, h3]

/-- Das Geheimnis gilt nur, wenn es ein Bankgeheimnis ist, der Fragende nicht der Kunde ist und keine Ausnahme vorliegt. -/
theorem geheimnis_gilt_nur_ohne_ausnahme (s : Sachverhalt) (h : pruefung s = .geheimnisGilt) :
    s.ausGeschaeftsverbindung = true ∧ s.anfrager ≠ .kunde ∧ s.anfrager ≠ .nachlassvertreter ∧ ausnahmeGrund s = none := by
  unfold pruefung at h
  by_cases h1 : s.ausGeschaeftsverbindung = true
  · by_cases h2 : s.anfrager = .kunde ∨ s.anfrager = .nachlassvertreter
    · rcases h2 with h2 | h2 <;> simp [h1, h2] at h <;> split at h <;> simp at h
    · have h3 : ¬ (s.anfrager = .kunde) := fun e => h2 (Or.inl e)
      have h4 : ¬ (s.anfrager = .nachlassvertreter) := fun e => h2 (Or.inr e)
      refine ⟨h1, h3, h4, ?_⟩
      simp [h1, h3, h4] at h
      cases hg : ausnahmeGrund s with
      | none => rfl
      | some g => simp [hg] at h
  · simp [h1] at h

/-- Eine Zustimmung ohne Form (formlos) ist unwirksam. -/
theorem zustimmung_formlos_unwirksam (z : Zustimmung) (h : z.form = .formlos) : zustimmungGueltig z = false := by
  simp [zustimmungGueltig, h]

/-- Die starke Kundenauthentifizierung ersetzt die Schriftlichkeit nur bei vereinbarter Fernkommunikation (Abs 6). -/
theorem ska_nur_bei_fernkommunikation (z : Zustimmung) (h : z.form = .starkeKundenauthentifizierung) (hf : z.fernkommunikationVereinbart = false) :
    zustimmungGueltig z = false := by
  simp [zustimmungGueltig, h, hf]

/-- Der Einwand eines Mitinhabers ändert das Ergebnis nicht; ausgewiesen: Das Feld wird in `pruefung` nie gelesen. Gedeckt durch OGH RS0130973 nur für die Ausnahme der Z 3, für andere Anfrager ist das eine Annahme des Moduls. -/
theorem mitinhaber_einwand_egal (s : Sachverhalt) (b : Bool) : pruefung { s with mitinhaberWiderspricht := b } = pruefung s := by
  rfl

/-- Nach dem Tod des Kunden darf das Abhandlungsgericht Auskunft verlangen, auch wenn ein Mitinhaber widerspricht (Z 3). -/
theorem abhandlung_nach_tod :
    pruefung { dritterOhneGrund with anfrager := .abhandlung, kundeVerstorben := true, mitinhaberWiderspricht := true } = .darfOffenbaren (.abs2 3) := by
  decide

/-- Gegenüber der Finanzstrafbehörde nur bei vorsätzlichem Finanzvergehen. -/
theorem finanzstrafbehoerde_nur_vorsatz :
    pruefung { dritterOhneGrund with anfrager := .finanzstrafbehoerde, massgabeErfuellt := true, vorsatzFinanzvergehen := false } = .geheimnisGilt ∧
    pruefung { dritterOhneGrund with anfrager := .finanzstrafbehoerde, massgabeErfuellt := true, vorsatzFinanzvergehen := true } = .darfOffenbaren (.abs2 1) := by
  decide

/-- Jeder Ausgang der Prüfung kommt vor. -/
theorem bwg_beispiel_pruefung :
    -- ein Dritter ohne Ausnahme
    pruefung dritterOhneGrund = .geheimnisGilt ∧
    -- der Kunde mit Nachweis
    pruefung { dritterOhneGrund with anfrager := .kunde, kundeneigenschaftNachgewiesen := true } = .kundeAuskunft ∧
    -- der Anfragende kann die Kundeneigenschaft nicht nachweisen
    pruefung { dritterOhneGrund with anfrager := .kunde } = .nachweisFehlt ∧
    -- kein Geheimnis im Sinn des Abs 1
    pruefung { dritterOhneGrund with ausGeschaeftsverbindung := false } = .keinBankgeheimnis ∧
    -- schriftliche Zustimmung des Kunden
    pruefung { dritterOhneGrund with zustimmung :=
      { vorhanden := true, ausdruecklich := true, faelleUmschrieben := true, form := .schriftlich, fernkommunikationVereinbart := false } } =
        .darfOffenbaren (.abs2 5) ∧
    -- Zustimmung nur formlos: Geheimnis gilt
    pruefung { dritterOhneGrund with zustimmung :=
      { vorhanden := true, ausdruecklich := true, faelleUmschrieben := true, form := .formlos, fernkommunikationVereinbart := false } } =
        .geheimnisGilt ∧
    -- bankübliche Auskunft über ein Unternehmen: nur ohne Widerspruch
    pruefung { dritterOhneGrund with bankuebAuskunftUnternehmen := true } = .darfOffenbaren (.abs2 6) ∧
    pruefung { dritterOhneGrund with bankuebAuskunftUnternehmen := true, unternehmenWiderspricht := true } = .geheimnisGilt ∧
    -- eigene Abgabepflicht des Kreditinstituts
    pruefung { dritterOhneGrund with eigeneAbgabepflicht := true } = .darfOffenbaren .abs3 := by
  decide

/-- **Verpflichtete und Behörden:** das Institut und seine Leute; Finanzinstitute und Versicherer beim § 75 Abs 3;
    Sicherungseinrichtungen außer in der Zusammenarbeit nach §§ 93 bis 93b; Behörden nur ohne IFG-Geheimhaltung. -/
theorem bwg_bankgeheimnis_verpflichtete :
    gebunden .kreditinstitut false false = .ja ∧ gebunden .finanzinstitutOderVersicherung true false = .ja ∧
    gebunden .finanzinstitutOderVersicherung false false = .offen ∧ gebunden .sicherungseinrichtung false false = .ja ∧
    gebunden .sicherungseinrichtung false true = .nein ∧ gebunden .anderer true false = .offen ∧
    behoerdeDarfVeroeffentlichen .ja = .nein ∧ behoerdeDarfVeroeffentlichen .nein = .offen ∧
    behoerdeDarfVeroeffentlichen .offen = .offen := by
  decide

/-- **Meldezwecke:** nur mit bestehender Pflicht; Erbschaftssteuer nur im Altfall; Krypto ab 2026; und die Prüfung
    `pruefung` nimmt die Ausnahme über `sonstigeAusnahme` auf. -/
theorem bwg_bankgeheimnis_meldungen :
    meldeausnahme .auskunftNachBwg true false ⟨2027, 1, 2⟩ = .ja ∧ meldeausnahme .auskunftNachBwg false false ⟨2027, 1, 2⟩ = .offen ∧
    meldeausnahme .erbschaftssteuer true false ⟨2027, 1, 2⟩ = .offen ∧ meldeausnahme .erbschaftssteuer true true ⟨2027, 1, 2⟩ = .ja ∧
    meldeausnahme .gmsg true false ⟨2027, 1, 2⟩ = .ja ∧ meldeausnahme .kryptoMeldepflicht true false ⟨2026, 1, 1⟩ = .ja ∧
    meldeausnahme .kryptoMeldepflicht true false ⟨2025, 12, 31⟩ = .offen ∧ meldeausnahme .kontenregister true false ⟨2027, 1, 2⟩ = .ja ∧
    meldeausnahme .kapitalabfluss true false ⟨2027, 1, 2⟩ = .ja ∧ meldeausnahme .geldwaesche true false ⟨2027, 1, 2⟩ = .ja ∧
    meldeausnahme .umsatzsteuer true false ⟨2027, 1, 2⟩ = .ja ∧ meldeausnahme .sanktionen true false ⟨2027, 1, 2⟩ = .ja ∧
    meldeausnahme .euMeldepflicht true false ⟨2027, 1, 2⟩ = .ja ∧
    pruefung { dritterOhneGrund with sonstigeAusnahme := meldeausnahme .gmsg true false ⟨2027, 1, 2⟩ == .ja } = .darfOffenbaren (.abs2 0) := by
  decide

end AustrianLawLean.BWG.Bankgeheimnis
