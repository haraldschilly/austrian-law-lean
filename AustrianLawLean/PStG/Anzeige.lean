import AustrianLawLean.AVG.Fristen

/-!
# Personenstandsgesetz 2013: Anzeige von Geburt und Tod, Eintragung ohne Krankenanstalt, Verwaltungsstrafe (§§ 9, 28, 36 Abs 6, 71 PStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. PStG 2013 § 9 (`NOR40258626`, seit 1. 1. 2024), § 28
(`NOR40257133`, seit 5. 12. 2023), § 36 (`NOR40257937`, seit 1. 1. 2024), § 71 (`NOR40154734`, seit 1. 1. 2014). Eine
Abfrage mit `--datum 2028-01-01` liefert für alle 81 Bestimmungen des Gesetzes dieselben Dokumentnummern; eine
kundgemachte Fassung ab dem 1. 1. 2027 gibt es nicht, und die BGBl.-Suche (`ris.py aenderungen --seit 2024-06-01 --teil alle`)
findet seit dem 1. 6. 2024 keine Kundmachung zum PStG 2013.

Zitate:
* **§ 9 Abs 1 PStG:** „Die Anzeige der Geburt hat spätestens eine Woche nach der Geburt im Datenfernverkehr durch Übermittlung an ein
  vom Auftragsverarbeiter des ZPR bezeichnetes Service (Arbeitsspeicher) zu erfolgen. Liegen die technischen Voraussetzungen dafür
  nicht vor, ist die Anzeige an die Personenstandsbehörde am Ort der Geburt zu richten.“
* **§ 9 Abs 2 PStG:** „Die Anzeige der Geburt obliegt der Reihe nach: 1. dem Leiter der Krankenanstalt, in der das Kind geboren worden
  ist; 2. dem Arzt oder der Hebamme, die bei der Geburt anwesend waren; 3. dem Vater oder dem anderen Elternteil oder der Mutter, wenn
  sie dazu innerhalb der Anzeigefrist (Abs. 1) imstande sind; 4. der Behörde oder Sicherheitsdienststelle, die Ermittlungen über die
  Geburt durchführt; 5. sonstigen Personen, die von der Geburt auf Grund eigener Wahrnehmung Kenntnis haben.“
* **§ 28 Abs 1 PStG:** „Die Anzeige des Todes hat spätestens am auf den Todesfall folgenden Werktag im Datenfernverkehr durch Übermittlung
  an ein vom Auftragsverarbeiter des ZPR bezeichnetes Service (Arbeitsspeicher) zu erfolgen. Liegen die technischen Voraussetzungen
  dafür nicht vor, ist die Anzeige an die Personenstandsbehörde am Ort des Todes zu richten.“
* **§ 28 Abs 2 PStG:** „Die Anzeige des Todes obliegt der Reihe nach: 1. dem Leiter der Krankenanstalt, in der die Person gestorben
  ist; 2. dem Arzt, der die Totenbeschau vorgenommen hat; 3. der Behörde oder der Sicherheitsdienststelle, die Ermittlungen über den
  Tod durchführt; 4. dem Ehegatten oder sonstigen Familienangehörigen oder dem eingetragenen Partner; 5. dem letzten Unterkunftgeber;
  6. sonstigen Personen, die vom Tod auf Grund eigener Wahrnehmungen Kenntnis haben.“
* **§ 36 Abs 6 Satz 1 PStG:** „Ist die Geburt oder der Tod einer Person nicht vom Leiter einer Krankenanstalt angezeigt worden, darf der
  Personenstandsfall nur eingetragen werden, wenn eine von einem Arzt oder einer Hebamme ausgestellte Geburtsbestätigung (eine ärztliche
  Todesbestätigung) vorliegt oder die Geburt (der Tod) auf Grund anderer Umstände nicht zweifelhaft ist.“
* **§ 71 Abs 1 Z 1 PStG:** „Eine Verwaltungsübertretung begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der
  ordentlichen Gerichte fallenden strafbaren Handlung bildet, 1. wer einer Pflicht nach den §§ 9, 28, 36 Abs. 5 und 6 sowie hinsichtlich
  einer Änderung des Namens oder Familienstandes der Betroffenen der Pflicht nach § 35 Abs. 3 nicht nachkommt oder in einer Anzeige,
  einem Antrag, einer Erklärung oder Auskunft einer Verwaltungsbehörde, die mit der Vollziehung dieses Bundesgesetzes betraut ist,
  vorsätzlich unwahre oder unvollständige Angaben macht; 2. wer eine Personenstandsurkunde (§ 53), sonstige Auszüge (§ 58) oder eine
  Auskunft (§ 52) gegenüber einer Verwaltungsbehörde zum Beweis seines derzeitigen Personenstandes verwendet, obwohl ihm bekannt ist
  oder bekannt sein müsste, dass die Urkunde bereits zur Zeit ihrer Ausstellung unrichtig war oder nach ihrer Ausstellung unrichtig
  geworden ist.“
* **§ 71 Abs 2 PStG:** „Eine Verwaltungsübertretung nach Abs. 1 ist mit Geldstrafe bis zu 218 Euro, eine solche nach Abs. 1 Z 2 auch mit
  dem Verfall der Urkunde zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu „PStG 2013 §9“, „§28“ und „§71“ beim VwGH, beim OGH (Justiz) und beim VfGH: jeweils 0 Treffer.
Rechtsprechung zur Anzeigefrist, zur Reihenfolge der Anzeigepflichtigen oder zur Strafe nach § 71 wurde nicht gefunden; das Modell
setzt den Wortlaut um. Zum Fristende an einem Samstag, Sonntag oder Feiertag (Issue #181, gelöst) tragen drei Quellen:
* **Europäisches Übereinkommen über die Berechnung von Fristen, BGBl. Nr. 254/1983, Art 1 Abs 1** (`NOR12010622`): „Dieses Übereinkommen ist auf die Berechnung von Fristen auf dem Gebiet des Zivil-, Handels- und Verwaltungsrechts einschließlich des diese Gebiete betreffenden Verfahrensrechts anzuwenden, soweit diese Fristen festgesetzt worden sind a) durch Gesetz, von einem Gericht oder einer Verwaltungsbehörde“; **Art 5** (`NOR12010626`): „Samstage, Sonntage und gesetzliche Feiertage werden bei der Berechnung einer Frist mitgezählt. Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt.“ Österreichs Erklärung nach Art 1 Abs 2 (`NOR40232557`) schließt Art 3 Abs 1 und Art 5 nur „auf Fristen in Angelegenheiten – der Wahlen zu den allgemeinen Vertretungskörpern und den gesetzlichen beruflichen Interessenvertretungen, und – der Volksabstimmungen und Volksbegehren“ aus; das Personenstandsrecht ist nicht ausgenommen.
* **VwGH 14. 12. 1995, 95/18/0786** (`JWT_1995180786_19951214X00`, Erkenntnis zur vierwöchigen Frist des § 6 Abs 3 AufG): „Da es sich bei der vierwöchigen Frist des § 6 Abs. 3 erster Satz Aufenthaltsgesetz (idF. vor der Novelle BGBl. Nr. 351/1995) um eine materiell rechtliche Frist handelt (vgl. etwa das hg. Erkenntnis vom 17. November 1994, Zl. 94/18/0748), kommt zwar nicht die nur für verfahrensrechtliche Fristen geltende Bestimmung des § 33 Abs. 2 AVG, wohl aber Art. 5 des Europäischen Übereinkommens über die Berechnung von Fristen samt Erklärung der Republik Österreich, BGBl. Nr. 254/1983, zur Anwendung“; die Frist wird verlängert, „daß sie den nächstfolgenden Werktag einschließt“ (so auch VwGH 18. 5. 1995, 95/18/0850). Der OGH folgt dem (1 Ob 9/03k, 25. 3. 2003, `JJT_20030325_OGH0002_0010OB00009_03K0000_000`, Punkt 4. 4.): Der VwGH löste die Frage dahin, „dass sich die Frist […] auf den nächstfolgenden Werktag verlängerte, wenn der letzte Fristtag auf einen Samstag, Sonntag, gesetzlichen Feiertag […] fiel“; der Ablauf einer materiell-rechtlichen Frist des Verwaltungsrechts sei „an sich in analoger Anwendung der §§ 902 f ABGB zu ermitteln, soweit es an spezifischen verwaltungsrechtlichen Regeln mangelt“ (Rechtssatz RS0117587, `ECLI:AT:OGH0002:2003:RS0117587`).
* **OGH RS0060996** (`ECLI:AT:OGH0002:1991:RS0060996`, 5 Ob 100/90 ua, Normen Eur Fristenübk Art 1 und Art 5, GBG): „Fällt aber der letzte Tag einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen solchen Tag, so wird die Frist dahin verlängert, dass sie den nächstfolgenden Werktag einschließt.“
Zu einer Frist des PStG selbst gibt es keine Entscheidung (jeweils 0 Treffer zu „PStG 2013 §9“, „§13“, „§28“, „§29“ bei VwGH, OGH, VfGH).

## Spannungen

### Die Anzeigefrist des § 9 Abs 1 PStG verlängert sich bei Fristende an einem Samstag, Sonntag oder Feiertag, obwohl der Wortlaut nur „spätestens eine Woche nach der Geburt“ sagt
**Art:** Ergänzung

**Wortlaut:** § 9 Abs 1 PStG: „Die Anzeige der Geburt hat spätestens eine Woche nach der Geburt […] zu erfolgen.“ (`NOR40258626`)

**Rechtsprechung:** VwGH 14. 12. 1995, 95/18/0786 (zum AufG; keine Entscheidung zum PStG): Bei einer materiell rechtlichen Frist komme Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen zur Anwendung; fällt der letzte Tag auf einen Samstag, Sonntag oder gesetzlichen Feiertag, „so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt“. Die Übertragung auf die Anzeige nach dem PStG ist unsere Schlussfolgerung aus dem Wortlaut der Art 1 Abs 1 und Art 5 (Fristen des Verwaltungsrechts, durch Gesetz festgesetzt, vor deren Ablauf eine Handlung vorzunehmen ist).

**Modell:** `geburtsanzeigeRechtzeitig` rechnet mit dem verschobenen Ende (`geburtsanzeigeLetzterTag`); `geburtsanzeige_sonntag` zeigt den Unterschied zum bloßen Wortlaut: Geburt am Sonntag, 6. 12. 2026, Anzeige am Montag, 14. 12. 2026: rechtzeitig, obwohl `geburtsanzeigeEnde` der 13. 12. ist.

## Annahmen (Lesart)

1. **Fristende (Issue #181, gelöst):** Das PStG ordnet keine Fristberechnung an. „Spätestens eine Woche nach der Geburt“ wird so gerechnet: Der Tag der
   Geburt zählt nicht mit, die Frist endet am Tag der nächsten Woche mit derselben Benennung, das sind sieben Tage nach der Geburt (`geburtsanzeigeEnde`, rechnerisches
   Ende; Lesart nach § 902 Abs 2 ABGB, ebenso Art 4 Abs 1 des Fristenübereinkommens, „Tag der letzten Woche, der dem dies a quo im Namen entspricht“). Fällt dieser Tag auf einen Samstag, Sonntag oder
   gesetzlichen Feiertag, verlängert sich die Frist auf den nächstfolgenden Werktag (`geburtsanzeigeLetzterTag`), und zwar unmittelbar nach **Art 5 des Europäischen Übereinkommens über
   die Berechnung von Fristen** (BGBl. Nr. 254/1983), das die Berechnung von Fristen des Verwaltungsrechts erfasst, die durch Gesetz festgesetzt sind (Art 1 Abs 1), und das Österreich nur für Wahlen und
   Volksabstimmungen ausgeschlossen hat; die Anzeige ist eine Handlung, die vor Ablauf der Frist vorzunehmen ist. Der VwGH wendet Art 5 auf materiell-rechtliche Fristen des Verwaltungsrechts an (95/18/0786, 95/18/0850); § 903 Satz 3 ABGB muss
   dafür nicht herangezogen werden (er sagt dasselbe: „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag“).
   Ob die Anzeigefrist materiell-rechtlich oder verfahrensrechtlich ist, ist nicht entschieden; im zweiten Fall verschöbe § 33 Abs 2 AVG sie ebenso, aber zusätzlich bei Karfreitag und 24. Dezember. Das Modell nimmt den
   Kalender als Parameter (`AVG.Fristen.Kalender`, `verschiebe`): Wer Art 5 folgt, nimmt Karfreitag (notifizierter Feiertag) und lässt den 24. Dezember aus der Liste, sonst gilt die Liste des § 33 Abs 2 AVG.
   Beispiel: Geburt am Sonntag, 6. 12. 2026: rechnerisches Ende Sonntag, 13. 12.; letzter Tag Montag, 14. 12. (`geburtsanzeige_sonntag`). Dasselbe gilt für die 14 Tage in `Zustaendigkeit` und die 40 Tage in `Vornamen`.
   Nicht entschieden ist nur, ob die Anzeige am letzten Tag nur während der gewöhnlichen Amts- oder Geschäftsstunden möglich ist (Art 3 Abs 2): Uhrzeiten sind nicht modelliert.
2. **Werktag:** „Am auf den Todesfall folgenden Werktag“ (§ 28 Abs 1): Das PStG sagt nicht, ob der Samstag ein Werktag ist; es nennt
   auch keine Feiertage. Der Werktagsbegriff ist deshalb Parameter (`werktag : Tag → Bool`); die Beispiele zeigen beide Lesarten
   (`werktagMoSa`: Samstag ist Werktag; `werktagMoFr`: Montag bis Freitag, beide ohne gesetzliche Feiertage, aus `AVG.Fristen`). Rechtsprechung zum
   Samstag als Werktag im PStG: keine. Die Feiertage der Beispiele sind die des Beispielkalenders `AVG.Fristen.kalender2026`.
3. **Der folgende Werktag** ist der erste Werktag nach dem Tag des Todes (`folgenderWerktag`); stirbt jemand an einem Freitag, ist es je
   nach Lesart der Samstag oder der Montag.
4. **„Der Reihe nach“:** Anzeigepflichtig ist die erste Person der Liste, die es im Fall gibt; die Umstände (Krankenanstalt, anwesender Arzt,
   Imstandesein) sind Parameter.
5. **Verspätete Anzeige:** § 9 Abs 1 und § 28 Abs 1 legen die Pflicht samt Frist fest („hat spätestens … zu erfolgen“). Das Modell liest eine verspätete
   Anzeige als Nichterfüllung der Pflicht im Sinn des § 71 Abs 1 Z 1 (`Verstoss.anzeigeVerletzt`); eine Entscheidung dazu wurde nicht gefunden (siehe oben,
   keine Rechtsprechung zu § 71).

## Befunde

* **Eine Woche sind sieben Tage (`geburtsanzeige_grenze`):** Ist der siebte Tag nach der Geburt ein Werktag, ist die Anzeige an diesem Tag noch rechtzeitig, am achten nicht
  mehr (Lesart, siehe oben). Fällt der siebte Tag auf einen Samstag, Sonntag oder Feiertag, endet die Frist am nächsten Werktag (`geburtsanzeige_sonntag`,
  `geburtsanzeige_feiertag`; Art 5 des Fristenübereinkommens, Annahme 1). Gilt nur für die Wochenfrist des § 9 Abs 1; die Todesanzeige hängt am „Werktag“ (Annahme 2).
* **Der Werktagsbegriff entscheidet die Todesanzeige (`todesanzeige_freitag`):** Stirbt jemand am Freitag, 4. Dezember 2026, ist die Anzeige
  nach der Lesart „Samstag ist Werktag“ bis Samstag, 5. Dezember, fällig, nach der Lesart „Montag bis Freitag“ erst bis Montag, 7. Dezember.
  Das Gesetz entscheidet das nicht.
* **Vorrang der Krankenanstalt (`geburtsanzeiger_krankenanstalt`, `todesanzeiger_krankenanstalt`):** Wurde das Kind in einer Krankenanstalt
  geboren (die Person in einer gestorben), obliegt die Anzeige deren Leiter, gleichgültig, wer sonst anwesend ist.
* **Strafrahmen (`strafrahmen_grenze`, `sanktion_hoechstens_218_euro`):** Die Geldstrafe beträgt bis zu 218 Euro (21 800 Cent), 21 800 Cent
  sind noch zulässig, 21 801 nicht; die Verwaltungsübertretung entfällt, wenn die Tat gerichtlich strafbar ist (`gerichtlich_keine_uebertretung`).
  Nur die Verwendung einer unrichtigen Urkunde führt auch zum Verfall der Urkunde (`verfall_nur_bei_urkunde`).
* **Eintragung ohne Krankenanstalt (`ohne_krankenanstalt_braucht_bestaetigung`):** Ohne Anzeige des Leiters einer Krankenanstalt darf der
  Personenstandsfall nur eingetragen werden, wenn eine ärztliche Bestätigung vorliegt oder kein Zweifel besteht (Abs 6 verbietet sonst; das ist
  eine Voraussetzung, keine Pflicht zur Eintragung).

## Nicht modelliert

* Die elektronische Anzeige im Datenfernverkehr (Abs 1 Satz 1, Abs 4 mit E-ID), die Papieranzeige, die Statistikübermittlung (§ 9 Abs 5, § 28
  Abs 5) und der Inhalt der Anzeige (§ 9 Abs 3). Uhrzeiten: Die Fristen laufen nach ganzen Tagen.
* Wer im Einzelfall „imstande“ ist (§ 9 Abs 2 Z 3) und wer Kenntnis „auf Grund eigener Wahrnehmung“ hat: Parameter.
* Verschulden, Verfolgungsverjährung, Strafbemessung innerhalb des Rahmens und das Verfahren nach dem VStG (`Strafe` ist der Rahmen, keine Strafzumessung).
* Das Gericht ist für Totgeburten und Todeserklärungen nicht modelliert (§ 29, § 33).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PStG.Anzeige

open AustrianLawLean.AVG.Fristen

/-! ## Geburtsanzeige (§ 9 PStG) -/

/-- Der erste Tag ab `t` (einschließlich), für den `werktag` wahr ist; höchstens `f` Tage werden geprüft (Termination). -/
def ersterWerktagAb (werktag : Tag → Bool) : Nat → Tag → Tag
  | 0, t => t
  | f + 1, t => if werktag t then t else ersterWerktagAb werktag f (t + 1)

/-- § 9 Abs 1 Satz 1 PStG: Die Anzeige der Geburt hat „spätestens eine Woche nach der Geburt“ zu erfolgen: Lesart sieben Tage
    (Annahme 1). -/
def geburtsfristTage : Nat := 7

/-- § 9 Abs 1 Satz 1 PStG: Letzter Tag der Anzeigefrist: sieben Tage nach der Geburt (der Geburtstag zählt nicht mit; Lesart wie
    § 902 Abs 2 ABGB, Annahme 1). `geburt` ist die Tageszahl des Geburtstags. -/
def geburtsanzeigeEnde (geburt : Tag) : Tag := geburt + geburtsfristTage

/-- § 9 Abs 1 Satz 1 PStG: Letzter Tag der Anzeigefrist nach Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen (BGBl. Nr. 254/1983): Fällt das
    rechnerische Ende (`geburtsanzeigeEnde`) auf einen Samstag, Sonntag oder Feiertag des Kalenders `k`, so ist es der nächstfolgende Tag, der keiner dieser Tage ist
    (`AVG.Fristen.verschiebe`; Annahme 1, Issue #181). -/
def geburtsanzeigeLetzterTag (k : Kalender) (geburt : Tag) : Tag :=
  verschiebe k maxVerschiebung (geburtsanzeigeEnde geburt)

/-- § 9 Abs 1 PStG: Die Anzeige, die am Tag `eingang` bei der Behörde (oder dem Service) einlangt, ist rechtzeitig, wenn dieser Tag nicht
    nach dem letzten Tag der Frist (`geburtsanzeigeLetzterTag`) liegt. Vorausgesetzt ist `geburt ≤ eingang`. -/
def geburtsanzeigeRechtzeitig (k : Kalender) (geburt eingang : Tag) : Bool :=
  decide (eingang ≤ geburtsanzeigeLetzterTag k geburt)

/-- Wer von den Umständen her als Anzeigender der Geburt in Betracht kommt (§ 9 Abs 2 Z 1 bis 5 PStG). -/
inductive Anzeigender where
  /-- Z 1: der Leiter der Krankenanstalt, in der das Kind geboren worden ist. -/
  | krankenanstalt
  /-- Z 2: der Arzt oder die Hebamme, die bei der Geburt anwesend waren. -/
  | arztOderHebamme
  /-- Z 3: der Vater oder der andere Elternteil oder die Mutter, wenn sie innerhalb der Anzeigefrist imstande sind. -/
  | elternteil
  /-- Z 4: die Behörde oder Sicherheitsdienststelle, die Ermittlungen über die Geburt durchführt. -/
  | behoerde
  /-- Z 5: sonstige Personen, die von der Geburt auf Grund eigener Wahrnehmung Kenntnis haben. -/
  | sonstige
  /-- Keiner der fünf Fälle liegt vor: das Gesetz nennt niemanden (nicht: niemand muss anzeigen, sondern: das Modell kennt keinen
      Anzeigepflichtigen). -/
  | niemandGenannt
  deriving DecidableEq, Repr

/-- Die Umstände einer Geburt für § 9 Abs 2 PStG. -/
structure Geburtsumstaende where
  /-- Das Kind ist in einer Krankenanstalt geboren worden (deren Leiter ist anzeigepflichtig). -/
  inKrankenanstalt : Bool
  /-- Ein Arzt oder eine Hebamme war bei der Geburt anwesend. -/
  arztOderHebammeAnwesend : Bool
  /-- Vater, anderer Elternteil oder Mutter sind innerhalb der Anzeigefrist zur Anzeige imstande. -/
  elternteilImstande : Bool
  /-- Eine Behörde oder Sicherheitsdienststelle ermittelt über die Geburt. -/
  behoerdeErmittelt : Bool
  /-- Eine sonstige Person kennt die Geburt aus eigener Wahrnehmung. -/
  sonstigeWissen : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 2 PStG: Die Anzeige obliegt „der Reihe nach“ der ersten Person der Liste, die es im Fall gibt (Annahme 4). -/
def geburtsanzeiger (g : Geburtsumstaende) : Anzeigender :=
  if g.inKrankenanstalt then .krankenanstalt
  else if g.arztOderHebammeAnwesend then .arztOderHebamme
  else if g.elternteilImstande then .elternteil
  else if g.behoerdeErmittelt then .behoerde
  else if g.sonstigeWissen then .sonstige
  else .niemandGenannt

/-! ## Todesanzeige (§ 28 PStG) -/

/-- Wer von den Umständen her als Anzeigender des Todes in Betracht kommt (§ 28 Abs 2 Z 1 bis 6 PStG). -/
inductive Todesanzeiger where
  /-- Z 1: der Leiter der Krankenanstalt, in der die Person gestorben ist. -/
  | krankenanstalt
  /-- Z 2: der Arzt, der die Totenbeschau vorgenommen hat. -/
  | arztTotenbeschau
  /-- Z 3: die Behörde oder Sicherheitsdienststelle, die Ermittlungen über den Tod durchführt. -/
  | behoerde
  /-- Z 4: der Ehegatte oder sonstige Familienangehörige oder der eingetragene Partner. -/
  | angehoerigerOderPartner
  /-- Z 5: der letzte Unterkunftgeber. -/
  | unterkunftgeber
  /-- Z 6: sonstige Personen, die vom Tod auf Grund eigener Wahrnehmungen Kenntnis haben. -/
  | sonstige
  /-- Keiner der sechs Fälle liegt vor: das Modell kennt keinen Anzeigepflichtigen. -/
  | niemandGenannt
  deriving DecidableEq, Repr

/-- Die Umstände eines Todesfalls für § 28 Abs 2 PStG. -/
structure Todesumstaende where
  /-- Die Person ist in einer Krankenanstalt gestorben. -/
  inKrankenanstalt : Bool
  /-- Ein Arzt hat die Totenbeschau vorgenommen. -/
  arztTotenbeschau : Bool
  /-- Eine Behörde oder Sicherheitsdienststelle ermittelt über den Tod. -/
  behoerdeErmittelt : Bool
  /-- Ein Ehegatte, Familienangehöriger oder eingetragener Partner ist vorhanden. -/
  angehoerigerOderPartner : Bool
  /-- Ein letzter Unterkunftgeber ist vorhanden. -/
  unterkunftgeber : Bool
  /-- Eine sonstige Person kennt den Tod aus eigener Wahrnehmung. -/
  sonstigeWissen : Bool
  deriving DecidableEq, Repr

/-- § 28 Abs 2 PStG: Die Anzeige des Todes obliegt „der Reihe nach“ der ersten Person der Liste, die es im Fall gibt. -/
def todesanzeiger (t : Todesumstaende) : Todesanzeiger :=
  if t.inKrankenanstalt then .krankenanstalt
  else if t.arztTotenbeschau then .arztTotenbeschau
  else if t.behoerdeErmittelt then .behoerde
  else if t.angehoerigerOderPartner then .angehoerigerOderPartner
  else if t.unterkunftgeber then .unterkunftgeber
  else if t.sonstigeWissen then .sonstige
  else .niemandGenannt

/-- Der erste Werktag nach dem Tag `tod` (Annahme 3): der Todestag selbst zählt nicht. Es werden höchstens 14 Tage geprüft; mehr als
    14 aufeinanderfolgende Nicht-Werktage gibt es nicht. -/
def folgenderWerktag (werktag : Tag → Bool) (tod : Tag) : Tag :=
  ersterWerktagAb werktag 14 (tod + 1)

/-- § 28 Abs 1 Satz 1 PStG: Letzter Tag der Anzeigefrist: der auf den Todesfall folgende Werktag. -/
def todesanzeigeEnde (werktag : Tag → Bool) (tod : Tag) : Tag :=
  folgenderWerktag werktag tod

/-- § 28 Abs 1 PStG: Die Anzeige, die am Tag `eingang` einlangt, ist rechtzeitig, wenn dieser Tag nicht nach dem Fristende liegt. -/
def todesanzeigeRechtzeitig (werktag : Tag → Bool) (tod eingang : Tag) : Bool :=
  decide (eingang ≤ todesanzeigeEnde werktag tod)

/-! ## Eintragung ohne Anzeige der Krankenanstalt (§ 36 Abs 6 PStG) -/

/-- Ergebnis der Prüfung nach § 36 Abs 6 Satz 1 PStG. -/
inductive Abs6 where
  /-- Abs 6 steht der Eintragung nicht entgegen (ob sie sonst zulässig ist, regelt Abs 6 nicht). -/
  | stehtNichtEntgegen
  /-- Abs 6 verbietet die Eintragung: keine Anzeige durch einen Krankenhausleiter, keine Bestätigung, Zweifel. -/
  | verbietetEintragung
  deriving DecidableEq, Repr

/-- § 36 Abs 6 Satz 1 PStG: Ist die Geburt oder der Tod nicht vom Leiter einer Krankenanstalt angezeigt worden, darf der Personenstandsfall
    nur eingetragen werden, wenn eine Bestätigung eines Arztes oder einer Hebamme vorliegt oder die Geburt (der Tod) auf Grund anderer
    Umstände nicht zweifelhaft ist. -/
def abs6 (krankenanstaltHatAngezeigt bestaetigungVorliegt nichtZweifelhaft : Bool) : Abs6 :=
  if krankenanstaltHatAngezeigt || bestaetigungVorliegt || nichtZweifelhaft then .stehtNichtEntgegen
  else .verbietetEintragung

/-! ## Verwaltungsstrafe (§ 71 PStG) -/

/-- Die Verstöße des § 71 Abs 1 PStG. -/
inductive Verstoss where
  /-- Z 1: Eine Pflicht nach § 9 oder § 28 (Anzeige von Geburt oder Tod) wird nicht erfüllt. -/
  | anzeigeVerletzt
  /-- Z 1: Eine Pflicht nach § 36 Abs 5 oder 6 (Beweismittel vorlegen, Auskunft geben, Bestätigung ausstellen oder übergeben) wird nicht
      erfüllt. -/
  | beweismittelPflichtVerletzt
  /-- Z 1: Die Pflicht nach § 35 Abs 3, eine im Ausland eingetretene Änderung des Namens oder Familienstandes zu melden, wird nicht erfüllt. -/
  | auslandsaenderungNichtGemeldet
  /-- Z 1: Unwahre oder unvollständige Angaben gegenüber der Behörde; strafbar nur bei Vorsatz (`vorsaetzlich`). -/
  | unwahreAngaben (vorsaetzlich : Bool)
  /-- Z 2: Verwendung einer Personenstandsurkunde, eines Auszugs oder einer Auskunft zum Beweis des Personenstandes, obwohl bekannt ist
      oder bekannt sein müsste, dass sie unrichtig war oder geworden ist (`kenntnisOderKennenMuessen`). -/
  | urkundeUnrichtigVerwendet (kenntnisOderKennenMuessen : Bool)
  deriving DecidableEq, Repr

/-- Der Rahmen der Sanktion nach § 71 Abs 2 PStG. -/
inductive Sanktion where
  /-- Keine Verwaltungsübertretung nach § 71 (gerichtlich strafbar, oder der Tatbestand ist nicht erfüllt). -/
  | keineUebertretung
  /-- Geldstrafe bis zu dem genannten Betrag in Cent. -/
  | geldstrafeBis (cent : Nat)
  /-- Geldstrafe bis zu dem genannten Betrag in Cent und Verfall der Urkunde (nur Abs 1 Z 2). -/
  | geldstrafeBisUndVerfall (cent : Nat)
  deriving DecidableEq, Repr

/-- § 71 Abs 2 PStG: „Geldstrafe bis zu 218 Euro“, in Cent. -/
def hoechststrafeCent : Nat := 21800

/-- § 71 Abs 2 PStG: Eine Geldstrafe von `cent` Cent liegt im Rahmen („bis zu“: der Höchstbetrag selbst ist zulässig). -/
def geldstrafeZulaessig (cent : Nat) : Bool := decide (cent ≤ hoechststrafeCent)

/-- § 71 Abs 1 und 2 PStG: Der Rahmen der Sanktion. Bildet die Tat den Tatbestand einer gerichtlich strafbaren Handlung
    (`gerichtlichStrafbar`), liegt keine Verwaltungsübertretung vor. Verfall der Urkunde nur bei Z 2. -/
def sanktion (gerichtlichStrafbar : Bool) (v : Verstoss) : Sanktion :=
  if gerichtlichStrafbar then .keineUebertretung
  else
    match v with
    | .anzeigeVerletzt => .geldstrafeBis hoechststrafeCent
    | .beweismittelPflichtVerletzt => .geldstrafeBis hoechststrafeCent
    | .auslandsaenderungNichtGemeldet => .geldstrafeBis hoechststrafeCent
    | .unwahreAngaben vorsaetzlich =>
        if vorsaetzlich then .geldstrafeBis hoechststrafeCent else .keineUebertretung
    | .urkundeUnrichtigVerwendet kenntnis =>
        if kenntnis then .geldstrafeBisUndVerfall hoechststrafeCent else .keineUebertretung

/-! ## Sätze -/

/-- § 9 Abs 1: Eine Woche sind sieben Tage; ist der siebte Tag nach der Geburt kein freier Tag, ist die Anzeige an diesem Tag noch rechtzeitig, am achten nicht mehr (Lesart). -/
theorem geburtsanzeige_grenze (k : Kalender) (geburt : Tag) (h : frei k (geburt + 7) = false) :
    geburtsanzeigeRechtzeitig k geburt (geburt + 7) = true ∧
    geburtsanzeigeRechtzeitig k geburt (geburt + 8) = false := by
  have hl : geburtsanzeigeLetzterTag k geburt = geburt + 7 := by
    simpa [geburtsanzeigeLetzterTag, geburtsanzeigeEnde, geburtsfristTage, maxVerschiebung] using
      werktag_bleibt k 13 (geburt + 7) h
  simp [geburtsanzeigeRechtzeitig, hl]

/-- Das verschobene Ende liegt nie vor dem rechnerischen Ende (die Verlängerung macht die Frist nie kürzer). -/
theorem letzter_tag_nie_frueher (k : Kalender) (geburt : Tag) :
    geburtsanzeigeEnde geburt ≤ geburtsanzeigeLetzterTag k geburt :=
  verschiebe_nie_frueher k maxVerschiebung _

/-- Beispiel (Nicht-Leerheit zu `geburtsanzeige_grenze`): Geburt am Freitag, 4. 12. 2026 (siebter Tag: Freitag, 11. 12., kein freier Tag): Anzeige am 4. 12. und am 11. 12. rechtzeitig,
    am 12. 12. nicht. -/
theorem geburtsanzeige_beispiel :
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 4) (tagNr 2026 12 4) = true ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 4) (tagNr 2026 12 11) = true ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 4) (tagNr 2026 12 12) = false := by
  decide

/-- Art 5 Fristenübereinkommen, Issue #181 (Sonntag): Geburt am Sonntag, 6. 12. 2026. Das rechnerische Ende ist Sonntag, der 13. 12.; letzter Tag ist Montag, der 14. 12.:
    Anzeige am 13. und 14. 12. rechtzeitig, am 15. 12. nicht. Ohne die Verlängerung wäre der 14. 12. verspätet (`geburtsanzeigeEnde`). -/
theorem geburtsanzeige_sonntag :
    geburtsanzeigeEnde (tagNr 2026 12 6) = tagNr 2026 12 13 ∧
    geburtsanzeigeLetzterTag kalender2026 (tagNr 2026 12 6) = tagNr 2026 12 14 ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 13) = true ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 14) = true ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 15) = false := by
  decide

/-- Art 5 (Samstag und Feiertag): Geburt am Samstag, 5. 12. 2026: rechnerisches Ende Samstag, 12. 12., letzter Tag Montag, 14. 12. Geburt am Dienstag, 1. 12. 2026: rechnerisches Ende
    ist Dienstag, der 8. 12. (Mariä Empfängnis), letzter Tag Mittwoch, der 9. 12.; am 10. 12. ist die Anzeige verspätet. -/
theorem geburtsanzeige_feiertag :
    geburtsanzeigeLetzterTag kalender2026 (tagNr 2026 12 5) = tagNr 2026 12 14 ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 5) (tagNr 2026 12 14) = true ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 5) (tagNr 2026 12 15) = false ∧
    geburtsanzeigeLetzterTag kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 9 ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 9) = true ∧
    geburtsanzeigeRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 10) = false := by
  decide

/-- Vorrang der Krankenanstalt (§ 9 Abs 2 Z 1): ist das Kind in einer Krankenanstalt geboren, obliegt die Anzeige deren Leiter, was immer
    sonst der Fall ist. -/
theorem geburtsanzeiger_krankenanstalt (g : Geburtsumstaende) (h : g.inKrankenanstalt = true) :
    geburtsanzeiger g = .krankenanstalt := by
  simp [geburtsanzeiger, h]

/-- Niemand ist genannt genau dann, wenn kein einziger der fünf Umstände vorliegt. -/
theorem geburtsanzeiger_niemand_iff (g : Geburtsumstaende) :
    geburtsanzeiger g = .niemandGenannt ↔
      (g.inKrankenanstalt = false ∧ g.arztOderHebammeAnwesend = false ∧ g.elternteilImstande = false ∧
        g.behoerdeErmittelt = false ∧ g.sonstigeWissen = false) := by
  unfold geburtsanzeiger
  cases g.inKrankenanstalt <;> cases g.arztOderHebammeAnwesend <;> cases g.elternteilImstande <;>
    cases g.behoerdeErmittelt <;> cases g.sonstigeWissen <;> simp

/-- Jeder Ausgang von `geburtsanzeiger` wird erreicht. -/
theorem geburtsanzeiger_ausgaenge :
    geburtsanzeiger ⟨true, false, false, false, false⟩ = .krankenanstalt ∧
    geburtsanzeiger ⟨false, true, true, true, true⟩ = .arztOderHebamme ∧
    geburtsanzeiger ⟨false, false, true, true, true⟩ = .elternteil ∧
    geburtsanzeiger ⟨false, false, false, true, true⟩ = .behoerde ∧
    geburtsanzeiger ⟨false, false, false, false, true⟩ = .sonstige ∧
    geburtsanzeiger ⟨false, false, false, false, false⟩ = .niemandGenannt := by
  decide

/-- Vorrang der Krankenanstalt beim Tod (§ 28 Abs 2 Z 1). -/
theorem todesanzeiger_krankenanstalt (t : Todesumstaende) (h : t.inKrankenanstalt = true) :
    todesanzeiger t = .krankenanstalt := by
  simp [todesanzeiger, h]

/-- Jeder Ausgang von `todesanzeiger` wird erreicht. -/
theorem todesanzeiger_ausgaenge :
    todesanzeiger ⟨true, true, true, true, true, true⟩ = .krankenanstalt ∧
    todesanzeiger ⟨false, true, true, true, true, true⟩ = .arztTotenbeschau ∧
    todesanzeiger ⟨false, false, true, true, true, true⟩ = .behoerde ∧
    todesanzeiger ⟨false, false, false, true, true, true⟩ = .angehoerigerOderPartner ∧
    todesanzeiger ⟨false, false, false, false, true, true⟩ = .unterkunftgeber ∧
    todesanzeiger ⟨false, false, false, false, false, true⟩ = .sonstige ∧
    todesanzeiger ⟨false, false, false, false, false, false⟩ = .niemandGenannt := by
  decide

/-- Der erste Werktag ab `t` liegt nicht vor `t`. -/
theorem ersterWerktagAb_ge (w : Tag → Bool) : ∀ (f t : Nat), t ≤ ersterWerktagAb w f t := by
  intro f
  induction f with
  | zero => intro t; simp [ersterWerktagAb]
  | succ f ih =>
    intro t
    by_cases h : w t = true
    · simp [ersterWerktagAb, h]
    · have := ih (t + 1)
      simp only [ersterWerktagAb, h]
      simp at h ⊢
      omega

/-- Gibt es im Prüffenster einen Werktag, so ist der Fund ein Werktag. -/
theorem ersterWerktagAb_werktag (w : Tag → Bool) :
    ∀ (f t : Nat), (∃ k, k < f ∧ w (t + k) = true) → w (ersterWerktagAb w f t) = true := by
  intro f
  induction f with
  | zero => intro t ⟨k, hk, _⟩; omega
  | succ f ih =>
    intro t ⟨k, hk, hw⟩
    by_cases h : w t = true
    · simp [ersterWerktagAb, h]
    · have hk0 : k ≠ 0 := by
        intro h0
        subst h0
        exact h hw
      have hex : ∃ j, j < f ∧ w (t + 1 + j) = true :=
        ⟨k - 1, by omega, by
          have : t + 1 + (k - 1) = t + k := by omega
          rw [this]; exact hw⟩
      simp only [ersterWerktagAb, h]
      simp at h ⊢
      exact ih (t + 1) hex

/-- Das Ende der Todesanzeigefrist liegt nach dem Todestag (Befund): der Todestag selbst zählt nicht. -/
theorem todesanzeigeEnde_nach_tod (w : Tag → Bool) (tod : Tag) : tod < todesanzeigeEnde w tod :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self tod) (ersterWerktagAb_ge w 14 (tod + 1))

/-- Ist einer der nächsten 14 Tage ein Werktag, so endet die Frist an einem Werktag. -/
theorem todesanzeigeEnde_ist_werktag (w : Tag → Bool) (tod : Tag)
    (h : ∃ k, k < 14 ∧ w (tod + 1 + k) = true) : w (todesanzeigeEnde w tod) = true :=
  ersterWerktagAb_werktag w 14 (tod + 1) h

/-- Befund: Der Werktagsbegriff entscheidet über die Todesanzeige. Tod am Freitag, 4. Dezember 2026: nach der Lesart „Samstag ist Werktag“
    endet die Frist am Samstag, 5. Dezember; nach der Lesart „Montag bis Freitag“ am Montag, 7. Dezember. Eine Anzeige am Sonntag, 6. Dezember
    ist nach der ersten Lesart zu spät, nach der zweiten rechtzeitig. -/
theorem todesanzeige_freitag :
    todesanzeigeEnde (werktagMoSa kalender2026) (tagNr 2026 12 4) = tagNr 2026 12 5 ∧
    todesanzeigeEnde (werktagMoFr kalender2026) (tagNr 2026 12 4) = tagNr 2026 12 7 ∧
    todesanzeigeRechtzeitig (werktagMoSa kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 6) = false ∧
    todesanzeigeRechtzeitig (werktagMoFr kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 6) = true := by
  decide

/-- Grenzen der Todesanzeige (Lesart „Montag bis Freitag“): Tod am Mittwoch, 9. Dezember 2026: Anzeige am Donnerstag, 10. Dezember noch rechtzeitig,
    am Freitag, 11. Dezember nicht mehr. Tod am Montag, 7. Dezember: Der Dienstag, 8. Dezember ist ein Feiertag, der Mittwoch, 9. Dezember
    der folgende Werktag. -/
theorem todesanzeige_grenze :
    todesanzeigeRechtzeitig (werktagMoFr kalender2026) (tagNr 2026 12 9) (tagNr 2026 12 10) = true ∧
    todesanzeigeRechtzeitig (werktagMoFr kalender2026) (tagNr 2026 12 9) (tagNr 2026 12 11) = false ∧
    todesanzeigeEnde (werktagMoFr kalender2026) (tagNr 2026 12 7) = tagNr 2026 12 9 := by
  decide

/-- § 36 Abs 6: Ohne Anzeige der Krankenanstalt und ohne Bestätigung darf nur eingetragen werden, wenn die Geburt oder der Tod nicht zweifelhaft
    ist; fehlt auch das, verbietet Abs 6 die Eintragung. Alle Ausgänge. -/
theorem ohne_krankenanstalt_braucht_bestaetigung :
    abs6 false false false = .verbietetEintragung ∧
    abs6 false true false = .stehtNichtEntgegen ∧
    abs6 false false true = .stehtNichtEntgegen ∧
    abs6 true false false = .stehtNichtEntgegen := by
  decide

/-- § 71 Abs 2: Höchststrafe 218 Euro: 21 800 Cent sind noch zulässig, 21 801 nicht (Grenze beidseitig). -/
theorem strafrahmen_grenze :
    geldstrafeZulaessig 21800 = true ∧ geldstrafeZulaessig 21801 = false := by
  decide

/-- Der Rahmen einer Geldstrafe nach `sanktion` überschreitet nie 218 Euro (ausgewiesen: folgt aus der Definition). -/
theorem sanktion_hoechstens_218_euro (g : Bool) (v : Verstoss) (c : Nat)
    (h : sanktion g v = .geldstrafeBis c ∨ sanktion g v = .geldstrafeBisUndVerfall c) :
    geldstrafeZulaessig c = true := by
  unfold sanktion at h
  cases g <;> cases v <;> simp_all [geldstrafeZulaessig, hoechststrafeCent] <;>
    first | omega | (rename_i b; cases b <;> simp_all)

/-- Ist die Tat gerichtlich strafbar, liegt nie eine Verwaltungsübertretung nach § 71 vor (Abs 1: „wenn die Tat nicht den Tatbestand einer in die
    Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet“). -/
theorem gerichtlich_keine_uebertretung (v : Verstoss) : sanktion true v = .keineUebertretung := by
  simp [sanktion]

/-- Verfall der Urkunde gibt es nur bei der Verwendung einer unrichtigen Urkunde (§ 71 Abs 1 Z 2, Abs 2). -/
theorem verfall_nur_bei_urkunde (g : Bool) (v : Verstoss) (c : Nat)
    (h : sanktion g v = .geldstrafeBisUndVerfall c) : ∃ k, v = .urkundeUnrichtigVerwendet k := by
  cases g with
  | true => simp [sanktion] at h
  | false =>
    cases v with
    | anzeigeVerletzt => simp [sanktion] at h
    | beweismittelPflichtVerletzt => simp [sanktion] at h
    | auslandsaenderungNichtGemeldet => simp [sanktion] at h
    | unwahreAngaben b => cases b <;> simp [sanktion] at h
    | urkundeUnrichtigVerwendet b => exact ⟨b, rfl⟩

/-- Nicht-Leerheit: Jeder Ausgang von `sanktion` wird erreicht. Beispiele: Anzeige versäumt; unwahre Angaben ohne Vorsatz sind keine
    Übertretung; unrichtige Urkunde verwendet: Geldstrafe und Verfall; gerichtlich strafbare Tat: keine Übertretung. -/
theorem sanktion_beispiele :
    sanktion false .anzeigeVerletzt = .geldstrafeBis 21800 ∧
    sanktion false (.unwahreAngaben false) = .keineUebertretung ∧
    sanktion false (.unwahreAngaben true) = .geldstrafeBis 21800 ∧
    sanktion false (.urkundeUnrichtigVerwendet true) = .geldstrafeBisUndVerfall 21800 ∧
    sanktion false (.urkundeUnrichtigVerwendet false) = .keineUebertretung ∧
    sanktion true .anzeigeVerletzt = .keineUebertretung := by
  decide

end AustrianLawLean.PStG.Anzeige
