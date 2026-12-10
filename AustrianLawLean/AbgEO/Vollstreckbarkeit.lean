import AustrianLawLean.BAO.Fristen

/-!
# Abgabenexekutionsordnung: Exekutionstitel, Verfahrensweg und Hemmung der Einbringung (§§ 3, 4 AbgEO; §§ 227, 229, 230 BAO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 3
(`NOR40218045`) und § 4 (`NOR40218046`); Bundesabgabenordnung (BAO) § 227 (`NOR40246311`), § 229 (`NOR40145080`) und
§ 230 (`NOR40246313`). Eine Abfrage der AbgEO mit `--datum 2027-06-01` liefert dieselbe Liste von Bestimmungen und
Dokumentnummern wie die Abfrage vom 10. Dezember 2026; `ris.py aenderungen` meldet keine kundgemachte Änderung der AbgEO
ab 2027. **Künftige Fassung der BAO:** Für § 227 BAO gibt es ab 1. Jänner 2027 eine neue Dokumentnummer (`NOR40274686`,
Fassung bis 31. Dezember 2026: `NOR40246311`); der Textvergleich beider Fassungen zeigt nur eine Änderung in Abs 4 lit a
(der Verweis „§ 98 Abs. 2“ wird „§ 99 Abs. 3“). Abs 2 (Mahnfrist, Zustellungsvermutung), den dieses Modul rechnet, ist
unverändert; Abs 4 lit a ist nicht modelliert. Für § 229 und § 230 BAO (und § 108 BAO) gibt es keine künftige Fassung.

Die AbgEO regelt, wie die Abgabenbehörde fällige Abgaben zwangsweise einbringt. Dieses Modul zeigt die Weichen davor:
Was ist der Titel (Rückstandsausweis), welche Vollstreckungsart darf die Abgabenbehörde selbst durchführen, und wann darf
sie sie nicht einleiten oder fortsetzen (Hemmung der Einbringung).

Zitate:
* **§ 3 Abs 2 AbgEO:** „Eine Vollstreckung auf bewegliche körperliche Sachen, auf grundbücherlich nicht sichergestellte
  Geldforderungen und auf Ansprüche auf Herausgabe und Leistung beweglicher körperlicher Sachen kann im
  abgabenbehördlichen oder gerichtlichen Vollstreckungsverfahren durchgeführt werden.“
* **§ 3 Abs 3 AbgEO:** „Bei allen übrigen Vollstreckungsarten ist nur ein gerichtliches Vollstreckungsverfahren
  zulässig. Die Durchführung eines solchen Verfahrens schließt die gleichzeitige Durchführung eines abgabenbehördlichen
  oder gerichtlichen Vollstreckungsverfahrens gemäß Abs. 2 nicht aus.“
* **§ 4 AbgEO:** „Als Exekutionstitel für die Vollstreckung von Abgabenansprüchen kommen die über Abgaben ausgestellten
  Rückstandsausweise in Betracht.“
* **§ 229 BAO:** „Als Grundlage für die Einbringung ist über die vollstreckbar gewordenen Abgabenschuldigkeiten ein
  Rückstandsausweis elektronisch oder in Papierform auszustellen. Dieser hat Namen und Anschrift des Abgabepflichtigen,
  den Betrag der Abgabenschuld, zergliedert nach Abgabenschuldigkeiten, und den Vermerk zu enthalten, daß die
  Abgabenschuld vollstreckbar geworden ist (Vollstreckbarkeitsklausel). Der Rückstandsausweis ist Exekutionstitel für das
  finanzbehördliche und gerichtliche Vollstreckungsverfahren.“
* **§ 227 Abs 2 BAO:** „Die Mahnung wird durch Zustellung eines Mahnschreibens (Mahnerlagscheines) vollzogen, in dem der
  Abgabepflichtige unter Hinweis auf die eingetretene Vollstreckbarkeit aufgefordert wird, die Abgabenschuld binnen zwei
  Wochen, von der Zustellung an gerechnet, zu bezahlen (Mahnklausel). Ein Nachweis der Zustellung des Mahnschreibens ist
  nicht erforderlich; bei Postversand wird die Zustellung des Mahnschreibens am dritten Tag nach der Aufgabe zur Post
  vermutet.“
* **§ 230 Abs 1 BAO:** „Wenn eine vollstreckbar gewordene Abgabenschuldigkeit gemäß § 227 eingemahnt werden muß, dürfen
  Einbringungsmaßnahmen erst nach ungenütztem Ablauf der Mahnfrist eingeleitet werden. Ferner dürfen, wenn die
  Abgabenbehörde eine Abgabenschuldigkeit einmahnt, ohne daß dies erforderlich gewesen wäre, innerhalb der Mahnfrist
  Einbringungsmaßnahmen weder eingeleitet noch fortgesetzt werden.“
* **§ 230 Abs 2 BAO:** „Während einer gesetzlich zustehenden oder durch Bescheid zuerkannten Zahlungsfrist dürfen
  Einbringungsmaßnahmen nicht eingeleitet oder fortgesetzt werden.“
* **§ 230 Abs 3 BAO:** „Wurde ein Ansuchen um Zahlungserleichterungen (§ 212 Abs. 1) vor dem Ablauf der für die
  Entrichtung einer Abgabe zur Verfügung stehenden Frist oder während der Dauer eines diese Abgabe betreffenden
  Zahlungsaufschubes im Sinn des § 212 Abs. 2 zweiter Satz eingebracht, so dürfen Einbringungsmaßnahmen bis zur
  Erledigung des Ansuchens nicht eingeleitet werden; dies gilt nicht, wenn es sich bei der Zahlungsfrist um eine
  Nachfrist gemäß § 212 Abs. 3 erster oder zweiter Satz handelt.“
* **§ 230 Abs 4 BAO:** „Wurde ein Ansuchen um Zahlungserleichterungen nach dem im Abs. 3 bezeichneten Zeitpunkt
  eingebracht, so kann die Abgabenbehörde dem Ansuchen aufschiebende Wirkung hinsichtlich der Maßnahmen zur Einbringung
  zuerkennen“ […]
* **§ 230 Abs 5 BAO:** „Wurden Zahlungserleichterungen bewilligt, so dürfen Einbringungsmaßnahmen während der Dauer des
  Zahlungsaufschubes weder eingeleitet noch fortgesetzt werden. Erlischt eine bewilligte Zahlungserleichterung infolge
  Nichteinhaltung eines Zahlungstermines oder infolge Nichterfüllung einer in den Bewilligungsbescheid aufgenommenen
  Bedingung (Terminverlust), so sind Einbringungsmaßnahmen hinsichtlich der gesamten vom Terminverlust betroffenen
  Abgabenschuld zulässig.“ […]
* **§ 230 Abs 6 BAO:** „Wurde ein Antrag auf Aussetzung der Einhebung gestellt, so dürfen Einbringungsmaßnahmen
  hinsichtlich der davon nach Maßgabe des § 212 a Abs. 1, 2 lit. b, 2a und 3 letzter Satz betroffenen Abgaben bis zu
  seiner Erledigung weder eingeleitet noch fortgesetzt werden.“
* **§ 230 Abs 7 BAO:** „Kommen während der Zeit, in der gemäß Abs. 1 bis 6 Einbringungsmaßnahmen nicht eingeleitet oder
  fortgesetzt werden dürfen Umstände hervor die die Einbringung einer Abgabe gefährden oder zu erschweren drohen, so
  dürfen Einbringungsmaßnahmen durchgeführt werden, wenn spätestens bei Vornahme der Vollstreckungshandlung ein Bescheid
  zugestellt wird, der die Gründe der Gefährdung oder Erschwerung der Einbringung anzugeben hat (Vollstreckungsbescheid).
  Mit der Zustellung dieses Bescheides treten bewilligte Zahlungserleichterungen außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §4" --gericht Vwgh --text` (neun Rechtssätze) und `ris.py judikatur "BAO §230"
--gericht Vwgh --text` (die ersten zehn von 54); beide Fragen betreffen Verwaltungsrecht, daher der VwGH. Zu § 3 AbgEO
gibt es bei den abgefragten Normen keinen Rechtssatz, der den Verfahrensweg betrifft.
* **VwGH 2000/15/0141** (ECLI:AT:VWGH:2002:2000150141.X01), im Wortlaut: „Rückstandsausweise bilden als Exekutionstitel die
  Grundlage der finanzbehördlichen und gerichtlichen Vollstreckung. Sie sind öffentliche Urkunden über Bestand und
  Vollstreckbarkeit von Abgabeschulden, nicht aber Bescheide“.
* **VwGH 96/17/0454** (ECLI:AT:VWGH:1997:1996170454.X01), im Wortlaut: „Der Rückstandsausweis muß die Person des
  Verpflichteten sowie die Art und den Umfang der geschuldeten Leistung eindeutig bezeichnen.“
* **VwGH Ra 2019/16/0154** (ECLI:AT:VWGH:2019:RA2019160154.L01), im Wortlaut: „Nach dem eindeutigen und
  unmissverständlichen Wortlaut des § 230 Abs. 3 BAO entfaltet ein Ansuchen um Zahlungserleichterung nur dann die Wirkung
  der Hemmung von Einbringungsmaßnahmen und damit nach dem ebenso eindeutigen Wortlaut des § 217 Abs. 4 lit. b BAO die
  Wirkung, dass Säumniszuschläge für Abgabenschuldigkeiten insoweit nicht zu entrichten sind, wenn das Ansuchen um
  Zahlungserleichterungen vor dem Ablauf der für die Entrichtung einer Abgabe zur Verfügung stehenden Frist eingebracht
  wurde.“ (So auch Ra 2022/13/0076, ECLI:AT:VWGH:2024:RA2022130076.L03.)
* **VwGH Ro 2019/16/0001** (ECLI:AT:VWGH:2020:RO2019160001.J06), im Wortlaut: „Die Bestimmung des § 230 Abs. 6 BAO
  bewirkt noch keinen Zahlungsaufschub, sondern hemmt lediglich die Einbringung.“
* **VwGH Ra 2020/16/0158** (ECLI:AT:VWGH:2021:RA2020160158.L03), im Wortlaut: „Die mit dem Antrag auf Aussetzung
  verbundene Wirkung der Hemmung der Einbringung nach § 230 Abs. 6 BAO besteht ab dem Zeitpunkt der Antragstellung“.

**Anwendung (nicht im Wortlaut der Rechtssätze):** Das Modell setzt die Hemmung des Abs 6 ab dem Tag des Antrags an
(`aussetzungBeantragt`).

## Befunde

* **Nur bei Sachen und Geldforderungen kann die Abgabenbehörde selbst vollstrecken (`weg_beweglich`,
  `weg_liegenschaft`):** Für Fahrnis, nicht im Grundbuch sichergestellte Geldforderungen (Lohn, Konto) und Ansprüche auf
  Herausgabe beweglicher Sachen stehen beide Wege offen; für alles andere, etwa die Liegenschaft, bleibt nur das Gericht
  (`weg_gerichtlich_oder_beide`).
* **Einleiten und Fortsetzen sind nicht dasselbe (`ansuchen_haelt_nur_einleiten`):** Ein rechtzeitiges Ansuchen um
  Zahlungserleichterung hindert nach Abs 3 nur das Einleiten von Einbringungsmaßnahmen; eine schon laufende Pfändung darf
  fortgesetzt werden. Bei Bewilligung (Abs 5) und Aussetzungsantrag (Abs 6) ist auch das Fortsetzen gehemmt
  (`bewilligung_haelt_beides`). Nie ist das Fortsetzen strenger gehemmt als das Einleiten
  (`fortsetzen_gehemmt_dann_auch_einleiten`).
* **Ein Vollstreckungsbescheid hebt jede Hemmung auf, wenn die Einbringung gefährdet ist
  (`vollstreckungsbescheid_hebt_hemmung_auf`):** Gefährdung allein genügt nicht, es braucht den zugestellten Bescheid
  (`gefaehrdung_ohne_bescheid_gehemmt`).
* **Ein verspätetes Ansuchen hemmt von selbst nichts (`spaetes_ansuchen_ohne_wirkung`):** Nur die Zuerkennung der
  aufschiebenden Wirkung (Ermessen der Behörde, Abs 4, Parameter) hemmt.
* **Mahnfrist:** Die Mahnfrist läuft zwei Wochen ab der vermuteten Zustellung, das ist der dritte Tag nach der Aufgabe zur
  Post (`mahnfrist_beispiele`); am Endtag ist sie noch offen, am Tag danach abgelaufen (`mahnfrist_grenze`).

## Annahmen und Lesarten

* Die Mahnfrist rechnet das Modell nach den Fristregeln der BAO (§ 108: Tag des Ereignisses nicht mitgerechnet, Ende am
  Tag gleicher Benennung, Verschiebung bei Samstag, Sonntag, Feiertag, Karfreitag und 24. Dezember). § 227 Abs 2 BAO sagt
  das nicht eigens; § 108 BAO gilt für die in der BAO bestimmten Fristen. **Lesart**: Eine Rechtsprechungsstelle, die die
  Verschiebung gerade für die Mahnfrist bestätigt, wurde nicht gefunden (abgefragt: `ris.py judikatur "BAO §227"
  --gericht Vwgh`, die ersten zehn von 19 Rechtssätzen; keiner betrifft die Fristrechnung).
* Eine Mahnung, die nach § 227 Abs 4 BAO nicht erforderlich ist, steht im Modell als `nichtErforderlich`; welche Fälle das
  sind, entscheidet der Aufrufer (Abs 4 lit a bis g).
* `aufschiebendeWirkungZuerkannt` (Abs 4) ist ein Parameter: Ob die Behörde sie zuerkennt, ist Ermessen.

## Nicht modelliert

* Die Ausstellung des Rückstandsausweises selbst (wann Abgaben vollstreckbar sind: § 226 BAO), Einwendungen gegen den
  Titel (§§ 12, 13, 15 AbgEO, siehe `AbgEO.Einstellung`), Rückstandsausweis und Vollstreckbarkeitsbestätigung für Abgaben
  der Länder und Gemeinden (§ 2 Abs 2 lit d AbgEO), das Verfahren zur Erlangung eines Vermögensverzeichnisses (§ 3 Abs 3
  Satz 3, § 31a AbgEO).
* Die Wirkung einer Zahlungserleichterung auf Verzinsung und Verjährung (§ 212 Abs 2, § 238 BAO), die Nachfrist nach § 212
  Abs 3 BAO im Einzelnen (im Modell der Fall `beantragtInNachfrist`), Sicherstellung (§ 232 BAO, siehe
  `AbgEO.Zusammentreffen`).
* Der Antrag nach § 214 Abs 5 BAO, der nach § 230 Abs 4 BAO wie ein spätes Ansuchen aufschiebende Wirkung bekommen kann, und
  die Frist von zwei Wochen nach Verständigung vom Terminverlust, vor der kein Rückstandsausweis ausgestellt werden darf, wenn der
  Terminverlust nicht auf einem versäumten Zahlungstermin beruht (§ 230 Abs 5 Satz 3 BAO).
* Der Verkauf gepfändeter Sachen mit Zustimmung des Abgabenschuldners bei erheblichem Wertverlust „ungeachtet einer
  Einbringungshemmung (§ 230 BAO) und auch vor Eintritt der Vollstreckbarkeit“ (§ 41a AbgEO): Die Hemmung in `einbringung`
  gilt dafür nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Vollstreckbarkeit

open AustrianLawLean.AVG.Fristen

/-! ## Verfahrensweg (§ 3 AbgEO) -/

/-- Die Art der Vollstreckung nach § 3 Abs 2 und 3 AbgEO. Die ersten drei Arten nennt Abs 2; alles andere ist
    „übrige Vollstreckungsart“ im Sinn des Abs 3. Liegenschaft und grundbücherlich sichergestellte Forderung sind
    Beispiele für Abs 3, die `uebrige` nennt den Rest (etwa Rechte). -/
inductive Art where
  /-- Bewegliche körperliche Sachen (Abs 2). -/
  | beweglicheSachen
  /-- Grundbücherlich nicht sichergestellte Geldforderungen, etwa Lohn oder Kontoguthaben (Abs 2). -/
  | geldforderungOhneGrundbuch
  /-- Ansprüche auf Herausgabe und Leistung beweglicher körperlicher Sachen (Abs 2). -/
  | herausgabeBeweglicher
  /-- Liegenschaft (Abs 3: übrige Vollstreckungsart). -/
  | liegenschaft
  /-- Grundbücherlich sichergestellte Geldforderung (Abs 3: übrige Vollstreckungsart). -/
  | forderungImGrundbuch
  /-- Sonstige Vollstreckungsarten (Abs 3). -/
  | uebrige
  deriving DecidableEq, Repr

/-- Der Verfahrensweg: Ergebnis des § 3. -/
inductive Weg where
  /-- Abgabenbehördliches oder gerichtliches Verfahren (Abs 2). -/
  | abgabenbehoerdlichOderGerichtlich
  /-- Nur gerichtliches Verfahren (Abs 3 Satz 1). -/
  | nurGerichtlich
  deriving DecidableEq, Repr

/-- § 3 Abs 2 und 3 Satz 1 AbgEO: Welcher Weg steht für die Art der Vollstreckung offen? -/
def Art.weg : Art → Weg
  | .beweglicheSachen => .abgabenbehoerdlichOderGerichtlich
  | .geldforderungOhneGrundbuch => .abgabenbehoerdlichOderGerichtlich
  | .herausgabeBeweglicher => .abgabenbehoerdlichOderGerichtlich
  | .liegenschaft => .nurGerichtlich
  | .forderungImGrundbuch => .nurGerichtlich
  | .uebrige => .nurGerichtlich

/-- § 3 Abs 2: Fahrnis, Lohn und Konto sowie Herausgabeansprüche kann die Abgabenbehörde selbst vollstrecken. -/
theorem weg_beweglich :
    Art.weg .beweglicheSachen = .abgabenbehoerdlichOderGerichtlich ∧
    Art.weg .geldforderungOhneGrundbuch = .abgabenbehoerdlichOderGerichtlich ∧
    Art.weg .herausgabeBeweglicher = .abgabenbehoerdlichOderGerichtlich := by
  decide

/-- § 3 Abs 3: Für die Liegenschaft und die übrigen Vollstreckungsarten bleibt nur das Gericht. -/
theorem weg_liegenschaft :
    Art.weg .liegenschaft = .nurGerichtlich ∧ Art.weg .forderungImGrundbuch = .nurGerichtlich ∧
    Art.weg .uebrige = .nurGerichtlich := by
  decide

/-- Befund: Nur die drei Arten des Abs 2 stehen auch der Abgabenbehörde offen; jede andere Art ist nur gerichtlich. -/
theorem weg_gerichtlich_oder_beide (a : Art) :
    a.weg = .abgabenbehoerdlichOderGerichtlich ↔
      (a = .beweglicheSachen ∨ a = .geldforderungOhneGrundbuch ∨ a = .herausgabeBeweglicher) := by
  cases a <;> simp [Art.weg]

/-! ## Der Titel: Rückstandsausweis (§ 4 AbgEO, § 229 BAO) -/

/-- Die Angaben eines Rückstandsausweises, soweit § 229 BAO sie verlangt. Jede Angabe ist eigens zu belegen, es gibt
    keine Voreinstellung. -/
structure Rueckstandsausweis where
  /-- Name und Anschrift des Abgabepflichtigen sind angegeben. -/
  nameUndAnschrift : Bool
  /-- Der Betrag ist nach Abgabenschuldigkeiten zergliedert. -/
  betragZergliedert : Bool
  /-- Der Vermerk, dass die Abgabenschuld vollstreckbar geworden ist (Vollstreckbarkeitsklausel). -/
  klausel : Bool
  deriving DecidableEq, Repr

/-- Was an einem Rückstandsausweis fehlt (§ 229 Satz 2 BAO). -/
inductive Fehlt where
  | nameUndAnschrift
  | betragZergliedert
  | klausel
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung eines Rückstandsausweises auf die Angaben des § 229 BAO. -/
inductive Titel where
  /-- Alle Angaben des § 229 Satz 2 BAO sind vorhanden. -/
  | tauglich
  /-- Eine Angabe fehlt (die erste fehlende wird genannt). Die Folge (Einwendung nach § 13, Berichtigung nach § 15
      AbgEO) ist nicht modelliert. -/
  | mangelhaft (fehlt : Fehlt)
  deriving DecidableEq, Repr

/-- § 229 Satz 2 BAO: Der Rückstandsausweis hat Namen und Anschrift, den nach Schuldigkeiten zergliederten Betrag und
    die Vollstreckbarkeitsklausel zu enthalten. -/
def Rueckstandsausweis.pruefe (r : Rueckstandsausweis) : Titel :=
  if !r.nameUndAnschrift then .mangelhaft .nameUndAnschrift
  else if !r.betragZergliedert then .mangelhaft .betragZergliedert
  else if !r.klausel then .mangelhaft .klausel
  else .tauglich

/-- Alle drei Ausgänge: Ein vollständiger Ausweis ist tauglich, ohne Klausel mangelhaft, ohne Namen und Anschrift
    mangelhaft, ohne zergliederten Betrag mangelhaft. -/
theorem ausweis_beispiele :
    Rueckstandsausweis.pruefe ⟨true, true, true⟩ = .tauglich ∧
    Rueckstandsausweis.pruefe ⟨true, true, false⟩ = .mangelhaft .klausel ∧
    Rueckstandsausweis.pruefe ⟨false, true, true⟩ = .mangelhaft .nameUndAnschrift ∧
    Rueckstandsausweis.pruefe ⟨true, false, true⟩ = .mangelhaft .betragZergliedert := by
  decide

/-- Befund: Tauglich ist ein Rückstandsausweis genau dann, wenn alle drei Angaben vorhanden sind. -/
theorem tauglich_gdw (r : Rueckstandsausweis) :
    r.pruefe = .tauglich ↔ (r.nameUndAnschrift = true ∧ r.betragZergliedert = true ∧ r.klausel = true) := by
  rcases r with ⟨a, b, c⟩
  cases a <;> cases b <;> cases c <;> simp [Rueckstandsausweis.pruefe]

/-! ## Mahnfrist (§ 227 Abs 2 BAO) -/

/-- Letzter Tag der Mahnfrist (§ 227 Abs 2 BAO): zwei Wochen ab der Zustellung; bei Postversand gilt die Zustellung am
    dritten Tag nach der Aufgabe zur Post als vermutet. Die Fristrechnung ist die des § 108 BAO (`bao_wie_avg`,
    Lesart, siehe Kopf). -/
def mahnfristEnde (k : Kalender) (aufgabeZurPost : Datum) : Tag :=
  fristEndeWochen k (aufgabeZurPost.toTag + 3) 2

/-- Die Mahnfrist ist am Tag `tag` abgelaufen, wenn `tag` nach ihrem Endtag liegt („ungenütztem Ablauf“, § 230 Abs 1). -/
def mahnfristAbgelaufen (k : Kalender) (aufgabeZurPost : Datum) (tag : Tag) : Bool :=
  decide (mahnfristEnde k aufgabeZurPost < tag)

/-- Beispiele (Kalender 2026/27): Aufgabe zur Post am Freitag, 4. Dezember 2026: vermutete Zustellung Montag, 7. Dezember,
    Ende Montag, 21. Dezember. Aufgabe am Mittwoch, 9. Dezember: Zustellung Samstag, 12. Dezember, das rechnerische
    Ende fällt auf Samstag, 26. Dezember (Feiertag), verschoben auf Montag, 28. Dezember. -/
theorem mahnfrist_beispiele :
    mahnfristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2026 12 21 ∧
    mahnfristEnde kalender2026 ⟨2026, 12, 9⟩ = tagNr 2026 12 28 := by
  decide

/-- Grenze (§ 230 Abs 1): Am Endtag, dem 21. Dezember 2026, ist die Mahnfrist noch offen, am 22. Dezember abgelaufen. -/
theorem mahnfrist_grenze :
    mahnfristAbgelaufen kalender2026 ⟨2026, 12, 4⟩ (tagNr 2026 12 21) = false ∧
    mahnfristAbgelaufen kalender2026 ⟨2026, 12, 4⟩ (tagNr 2026 12 22) = true := by
  decide

/-! ## Hemmung der Einbringung (§ 230 BAO) -/

/-- Was die Abgabenbehörde tun will: Einbringungsmaßnahmen einleiten oder eine schon begonnene fortsetzen. -/
inductive Massnahme where
  | einleiten
  | fortsetzen
  deriving DecidableEq, Repr

/-- Stand der Mahnung (§ 227, § 230 Abs 1 BAO). -/
inductive Mahnung where
  /-- Eine Mahnung ist nicht erforderlich (§ 227 Abs 4) oder keine offen. -/
  | nichtErforderlich
  /-- Die Schuld ist einzumahnen, die Mahnfrist ist aber noch nicht (ungenützt) abgelaufen, oder es wurde noch nicht
      gemahnt (Abs 1 Satz 1). -/
  | erforderlichOffen
  /-- Die erforderliche Mahnfrist ist ungenützt abgelaufen. -/
  | erforderlichAbgelaufen
  /-- Es wurde gemahnt, ohne dass es nötig war, und die Mahnfrist läuft (Abs 1 Satz 2). -/
  | unnoetigeMahnungLaeuft
  deriving DecidableEq, Repr

/-- Stand eines Ansuchens um Zahlungserleichterung (§ 230 Abs 3 bis 5, § 212 BAO). -/
inductive Erleichterung where
  /-- Kein Ansuchen und keine Bewilligung. -/
  | keine
  /-- Ansuchen vor Ablauf der Zahlungsfrist oder während eines Zahlungsaufschubs eingebracht, noch nicht erledigt
      (Abs 3). -/
  | beantragtRechtzeitig
  /-- Ansuchen nach dem Zeitpunkt des Abs 3, der Behörde hat aufschiebende Wirkung zuerkannt (Abs 4). -/
  | beantragtSpaetMitWirkung
  /-- Ansuchen nach dem Zeitpunkt des Abs 3, aufschiebende Wirkung nicht zuerkannt (Abs 4, Ermessen). -/
  | beantragtSpaetOhneWirkung
  /-- Ansuchen während einer Nachfrist nach § 212 Abs 3 BAO (Ausnahme am Ende des Abs 3). -/
  | beantragtInNachfrist
  /-- Zahlungserleichterung bewilligt, Zahlungsaufschub läuft (Abs 5 Satz 1). -/
  | bewilligt
  /-- Terminverlust: bewilligte Zahlungserleichterung erloschen (Abs 5 Satz 2). -/
  | terminverlust
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Abgabenschuld, wenn Einbringungsmaßnahmen anstehen. Keine Voreinstellungen. -/
structure Sachlage where
  /-- Die Abgabenschuldigkeit ist vollstreckbar geworden (§ 226 BAO). -/
  vollstreckbar : Bool
  /-- Stand der Mahnung. -/
  mahnung : Mahnung
  /-- Eine gesetzlich zustehende oder durch Bescheid zuerkannte Zahlungsfrist läuft (Abs 2). -/
  zahlungsfristLaeuft : Bool
  /-- Stand des Ansuchens um Zahlungserleichterung. -/
  erleichterung : Erleichterung
  /-- Ein Antrag auf Aussetzung der Einhebung ist gestellt und noch nicht erledigt (Abs 6, ab Antragstellung). -/
  aussetzungBeantragt : Bool
  /-- Es sind Umstände hervorgekommen, die die Einbringung gefährden oder zu erschweren drohen (Abs 7). -/
  gefaehrdung : Bool
  /-- Ein Vollstreckungsbescheid ist spätestens bei der Vollstreckungshandlung zugestellt (Abs 7). -/
  vollstreckungsbescheid : Bool
  deriving DecidableEq, Repr

/-- Der Grund einer Hemmung der Einbringung. -/
inductive Hemmung where
  | mahnfrist
  | zahlungsfrist
  | ansuchenZahlungserleichterung
  | aufschiebendeWirkung
  | bewilligteZahlungserleichterung
  | aussetzung
  deriving DecidableEq, Repr

/-- Der Grund, der nach Abs 1 bis 6 die Maßnahme hemmt, falls einer vorliegt (der erste in der Reihenfolge der Absätze). -/
def hemmung (s : Sachlage) (m : Massnahme) : Option Hemmung :=
  if s.mahnung = .unnoetigeMahnungLaeuft then some .mahnfrist
  else if s.mahnung = .erforderlichOffen ∧ m = .einleiten then some .mahnfrist
  else if s.zahlungsfristLaeuft = true then some .zahlungsfrist
  else if s.erleichterung = .beantragtRechtzeitig ∧ m = .einleiten then some .ansuchenZahlungserleichterung
  else if s.erleichterung = .beantragtSpaetMitWirkung then some .aufschiebendeWirkung
  else if s.erleichterung = .bewilligt then some .bewilligteZahlungserleichterung
  else if s.aussetzungBeantragt = true then some .aussetzung
  else none

/-- Ergebnis für eine Einbringungsmaßnahme. -/
inductive Einbringung where
  /-- Die Schuld ist nicht vollstreckbar: keine Einbringungsmaßnahme (§ 226 BAO). -/
  | nichtVollstreckbar
  /-- Es besteht keine Hemmung. -/
  | zulaessig
  /-- Gehemmt durch den genannten Grund. -/
  | gehemmt (grund : Hemmung)
  /-- Trotz der Hemmung zulässig, weil wegen Gefährdung ein Vollstreckungsbescheid zugestellt ist (Abs 7). -/
  | zulaessigMitVollstreckungsbescheid (grund : Hemmung)
  deriving DecidableEq, Repr

/-- § 230 Abs 1 bis 7 BAO: Darf die Maßnahme gesetzt werden? -/
def einbringung (s : Sachlage) (m : Massnahme) : Einbringung :=
  if s.vollstreckbar = false then .nichtVollstreckbar
  else match hemmung s m with
    | none => .zulaessig
    | some g =>
      if s.gefaehrdung = true ∧ s.vollstreckungsbescheid = true then .zulaessigMitVollstreckungsbescheid g
      else .gehemmt g

/-- Eine Grundlage ohne jede Hemmung. -/
def frei : Sachlage :=
  { vollstreckbar := true, mahnung := .nichtErforderlich, zahlungsfristLaeuft := false, erleichterung := .keine,
    aussetzungBeantragt := false, gefaehrdung := false, vollstreckungsbescheid := false }

/-- Befund: Was nicht vollstreckbar ist, wird nie eingebracht, wie auch immer der Rest liegt. -/
theorem ohne_vollstreckbarkeit_nie (s : Sachlage) (m : Massnahme) (h : s.vollstreckbar = false) :
    einbringung s m = .nichtVollstreckbar := by
  simp [einbringung, h]

/-- Befund: Ohne Hemmungsgrund ist jede Maßnahme zulässig (vorausgesetzt, die Schuld ist vollstreckbar). -/
theorem ohne_hemmung_zulaessig (s : Sachlage) (m : Massnahme) (hv : s.vollstreckbar = true)
    (h : hemmung s m = none) : einbringung s m = .zulaessig := by
  simp [einbringung, hv, h]

/-- Befund (§ 230 Abs 3 gegen Abs 5): Ein rechtzeitiges Ansuchen hindert nur das Einleiten, nicht das Fortsetzen
    schon laufender Maßnahmen. -/
theorem ansuchen_haelt_nur_einleiten :
    einbringung { frei with erleichterung := .beantragtRechtzeitig } .einleiten
        = .gehemmt .ansuchenZahlungserleichterung ∧
    einbringung { frei with erleichterung := .beantragtRechtzeitig } .fortsetzen = .zulaessig := by
  decide

/-- Befund (§ 230 Abs 5 und 6): Eine bewilligte Zahlungserleichterung und ein Aussetzungsantrag hemmen beides. -/
theorem bewilligung_haelt_beides :
    einbringung { frei with erleichterung := .bewilligt } .einleiten = .gehemmt .bewilligteZahlungserleichterung ∧
    einbringung { frei with erleichterung := .bewilligt } .fortsetzen = .gehemmt .bewilligteZahlungserleichterung ∧
    einbringung { frei with aussetzungBeantragt := true } .einleiten = .gehemmt .aussetzung ∧
    einbringung { frei with aussetzungBeantragt := true } .fortsetzen = .gehemmt .aussetzung := by
  decide

/-- Befund: Das Fortsetzen ist nie strenger gehemmt als das Einleiten: Hemmt ein Grund das Fortsetzen, hemmt er auch das
    Einleiten. -/
theorem fortsetzen_gehemmt_dann_auch_einleiten (s : Sachlage) (g : Hemmung)
    (h : hemmung s .fortsetzen = some g) : ∃ g', hemmung s .einleiten = some g' := by
  rcases s with ⟨v, m, z, e, a, ge, b⟩
  cases m <;> cases z <;> cases e <;> cases a <;>
    simp_all [hemmung]

/-- Befund (§ 230 Abs 7): Ein Vollstreckungsbescheid wegen Gefährdung hebt jede Hemmung auf (bei vollstreckbarer
    Schuld). -/
theorem vollstreckungsbescheid_hebt_hemmung_auf (s : Sachlage) (m : Massnahme) (g : Hemmung)
    (hv : s.vollstreckbar = true) (hh : hemmung s m = some g) (hg : s.gefaehrdung = true)
    (hb : s.vollstreckungsbescheid = true) :
    einbringung s m = .zulaessigMitVollstreckungsbescheid g := by
  simp [einbringung, hv, hh, hg, hb]

/-- Befund: Die Gefährdung allein genügt nicht, es braucht den zugestellten Bescheid. -/
theorem gefaehrdung_ohne_bescheid_gehemmt :
    einbringung { frei with erleichterung := .bewilligt, gefaehrdung := true } .fortsetzen
        = .gehemmt .bewilligteZahlungserleichterung ∧
    einbringung { frei with erleichterung := .bewilligt, gefaehrdung := true, vollstreckungsbescheid := true }
        .fortsetzen = .zulaessigMitVollstreckungsbescheid .bewilligteZahlungserleichterung := by
  decide

/-- Befund (§ 230 Abs 4 und 5 Satz 2, Rechtsprechung Ra 2019/16/0154): Ein verspätetes Ansuchen, ein Ansuchen in der
    Nachfrist und ein Terminverlust hemmen von selbst nichts; nur die zuerkannte aufschiebende Wirkung hemmt. -/
theorem spaetes_ansuchen_ohne_wirkung :
    einbringung { frei with erleichterung := .beantragtSpaetOhneWirkung } .einleiten = .zulaessig ∧
    einbringung { frei with erleichterung := .beantragtInNachfrist } .einleiten = .zulaessig ∧
    einbringung { frei with erleichterung := .terminverlust } .fortsetzen = .zulaessig ∧
    einbringung { frei with erleichterung := .beantragtSpaetMitWirkung } .fortsetzen = .gehemmt .aufschiebendeWirkung := by
  decide

/-- Die weiteren Ausgänge der Hemmung (Abs 1 und 2) und die Nicht-Vollstreckbarkeit: Die Mahnfrist hemmt nur das
    Einleiten, eine unnötige Mahnung beides; eine Zahlungsfrist hemmt beides; eine abgelaufene Mahnfrist hemmt nichts;
    ohne Vollstreckbarkeit geschieht nichts. -/
theorem mahnung_und_zahlungsfrist :
    einbringung { frei with mahnung := .erforderlichOffen } .einleiten = .gehemmt .mahnfrist ∧
    einbringung { frei with mahnung := .erforderlichOffen } .fortsetzen = .zulaessig ∧
    einbringung { frei with mahnung := .unnoetigeMahnungLaeuft } .fortsetzen = .gehemmt .mahnfrist ∧
    einbringung { frei with mahnung := .erforderlichAbgelaufen } .einleiten = .zulaessig ∧
    einbringung { frei with zahlungsfristLaeuft := true } .fortsetzen = .gehemmt .zahlungsfrist ∧
    einbringung { frei with vollstreckbar := false } .einleiten = .nichtVollstreckbar := by
  decide

end AustrianLawLean.AbgEO.Vollstreckbarkeit
