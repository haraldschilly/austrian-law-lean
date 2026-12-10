import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Personenstandsgesetz 2013: Zuständigkeit für Eintragungen (§§ 1, 10, 19, 26, 29, 35, 66 PStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. PStG 2013 § 1 (`NOR40147071`), § 10 (`NOR40147081`), § 19
(`NOR40147090`), § 26 (`NOR40189616`), § 29 (`NOR40147100`), § 35 (`NOR40257146`, seit 1. 9. 2024), § 66 (`NOR40189631`). Eine Abfrage mit
`--datum 2028-01-01` liefert für alle 81 Bestimmungen des Gesetzes dieselben Dokumentnummern; eine kundgemachte Fassung ab dem 1. 1. 2027 gibt es nicht
(`ris.py aenderungen --seit 2024-06-01 --teil alle` findet keine Kundmachung zum PStG 2013).

Zitate:
* **§ 1 Abs 2 PStG:** „Personenstandsfälle sind Geburt, Eheschließung, Begründung einer eingetragenen Partnerschaft und Tod.“
* **§ 10 PStG:** „(1) Die Eintragung erfolgt bei der Personenstandsbehörde am Ort der Geburt. (2) Lässt sich der Ort der Geburt einer
  aufgefundenen Person nicht ermitteln, gilt als Geburtsort der Ort der Auffindung. (3) Lässt sich der Ort der Geburt einer in einem
  Verkehrsmittel geborenen Person nicht ermitteln, gilt als Geburtsort der Ort, an dem die Person aus dem Verkehrsmittel gebracht wird.“
* **§ 19 PStG:** „(1) Sowohl die Ermittlung der Ehefähigkeit als auch die Eheschließung kann bei jeder Personenstandsbehörde im Bundesgebiet
  vorgenommen werden. (2) Werden mit der Ermittlung der Ehefähigkeit und der Eheschließung unterschiedliche Personenstandsbehörden befasst, so hat die
  Personenstandsbehörde, vor der die Ehe geschlossen wird, die Ehefähigkeit der Verlobten nur bei berechtigten Zweifeln nochmals zu prüfen.“
* **§ 26 Abs 1 und 2 PStG** (eingetragene Partnerschaft, wortgleich in der Sache): „Sowohl die Ermittlung der Fähigkeit, eine eingetragene
  Partnerschaft begründen zu können, als auch die Begründung der eingetragenen Partnerschaft kann bei jeder Personenstandsbehörde im Bundesgebiet
  vorgenommen werden.“ „[…] so hat die Personenstandsbehörde, vor der die eingetragene Partnerschaft begründet wird, die Fähigkeit, eine eingetragene
  Partnerschaft zu begründen, nur bei berechtigten Zweifeln nochmals zu prüfen.“
* **§ 29 Abs 1 bis 3 PStG:** „(1) Die Eintragung des Todesfalles einschließlich der Totgeburt erfolgt bei jener Personenstandsbehörde, bei der die
  Eintragung zuerst begehrt wird. Wurde innerhalb von 14 Tagen nach dem Zeitpunkt des Todes keine Eintragung begehrt, ist die Personenstandsbehörde am
  Ort des Todes zuständig. (2) Lässt sich der Ort des Todes einer aufgefundenen Person nicht ermitteln, gilt als Sterbeort der Ort der Auffindung.
  (3) Lässt sich der Ort des Todes einer in einem Verkehrsmittel gestorbenen Person nicht ermitteln, gilt als Sterbeort der Ort, an dem die Person aus dem
  Verkehrsmittel gebracht wird.“
* **§ 35 Abs 1 PStG:** „Jeder im Inland eingetretene Personenstandsfall sowie Änderungen, Ergänzungen und Berichtigungen des Personenstandes sind
  einzutragen.“
* **§ 35 Abs 2 PStG:** „Ein im Ausland eingetretener Personenstandsfall ist einzutragen, wenn der Personenstandsfall betrifft: 1. einen österreichischen
  Staatsbürger; 2. einen Staatenlosen oder eine Person ungeklärter Staatsangehörigkeit, wenn sie ihren gewöhnlichen Aufenthalt im Inland haben; 3. eine Person,
  die Flüchtling im Sinne der Konvention über die Rechtsstellung der Flüchtlinge, BGBl. Nr. 55/1955, und des Protokolls über die Rechtsstellung der Flüchtlinge,
  BGBl. Nr. 78/1974, ist, wenn sie ihren Wohnsitz, mangels eines solchen ihren gewöhnlichen Aufenthalt im Inland hat oder eine Person, deren Beziehungen zu ihrem
  Heimatstaat aus vergleichbar schwerwiegenden Gründen abgebrochen sind, wenn sie ihren Wohnsitz, mangels eines solchen ihren gewöhnlichen Aufenthalt im Inland hat
  und eine Eintragung beantragt.“
* **§ 35 Abs 4 PStG:** „Auf Geburten und Todesfälle, die sich auf einem zur Führung der Flagge der Republik Österreich berechtigten Seeschiff auf hoher See
  ereignen, ist Abs. 2 anzuwenden; die Einschränkung auf die in diesem Absatz angeführten Personen entfällt.“
* **§ 35 Abs 5 PStG:** „Die in Abs. 2, 3 und 4 angeführten Personenstandsfälle sind von jener Personenstandsbehörde einzutragen, bei der diese bekannt gegeben
  werden. Mitteilungen im Wege einer österreichischen Vertretungsbehörde haben an jene Personenstandsbehörde zu ergehen, bei der beim Betroffenen oder bei einem
  Elternteil des Betroffenen ein Anknüpfungspunkt im Inland (Hauptwohnsitz, Personenstandsfall) besteht. Besteht ein derartiger Anknüpfungspunkt nicht, hat die
  Mitteilung an die Gemeinde Wien zu ergehen.“
* **§ 66 Abs 1 bis 3 PStG:** „(1) Kann die Herkunft und der Name einer Person nicht ermittelt werden, hat der Landeshauptmann einen gebräuchlichen Familiennamen und
  Vornamen festzusetzen. (2) Das gleiche gilt für den Familiennamen, wenn eine im § 35 Abs. 2 angeführte Person bekannter Herkunft keinen Familiennamen hat oder dieser
  nicht ermittelt werden kann. Ist die Person unter einem Namen bekannt, ist dieser auf Antrag als Familienname festzusetzen. (3) Zuständig ist der Landeshauptmann,
  in dessen Amtsbereich die Person ihren gewöhnlichen Aufenthalt hat. Hat sie keinen gewöhnlichen Aufenthalt im Inland, ist der Landeshauptmann von Wien zuständig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu „PStG 2013 §10“, „§29“, „§66“ (VwGH, OGH, VfGH): jeweils 0 Treffer; zu „§14“, „§17“, „§19“ (Ehe) ebenfalls 0. Zu „PStG 2013 §35“
(VwGH) gibt es 20 Treffer; die gelesenen betreffen die Eintragungspflicht des Geschlechts im Zentralen Personenstandsregister (§ 35 Abs 1 mit §§ 40 bis 42) und stehen
in `PStG/Berichtigung.lean`. Rechtsprechung zu den Auslandsfällen des § 35 Abs 2 bis 5 wurde in dieser Abfrage nicht gefunden.

## Annahmen (Lesart)

1. **§ 35 Abs 2 Z 3:** Der Satzbau lässt zwei Lesarten zu, ob das Erfordernis „und eine Eintragung beantragt“ nur für die zweite Gruppe (Personen mit abgebrochenen
   Beziehungen zum Heimatstaat) oder auch für Flüchtlinge gilt. Das Modell folgt dem Satzbau („oder eine Person, […] wenn sie […] und eine Eintragung beantragt“): Der Antrag
   ist nur für die zweite Gruppe verlangt (`auslandsfall`). Rechtsprechung dazu wurde nicht gefunden.
2. **§ 29 Abs 1:** „Innerhalb von 14 Tagen nach dem Zeitpunkt des Todes“ wird nach ganzen Tagen gerechnet: Ein Begehren am Tag der Frist (Todestag plus 14 Tage) ist noch
   innerhalb. Das PStG ordnet keine Fristberechnung an. Fällt das Ende der 14 Tage (Todestag plus 14) auf einen Samstag, Sonntag oder Feiertag, verlängert sich die Frist auf den nächstfolgenden Werktag
   (`todesfristLetzterTag`): Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983, gilt für Fristen des Verwaltungsrechts, die durch Gesetz festgesetzt sind und vor deren Ablauf eine
   Handlung (hier: das Begehren) vorzunehmen ist; zu Quelle, VwGH 95/18/0786 und Vorbehalten siehe `PStG/Anzeige.lean`, Annahme 1 (Issue #181, gelöst). Uhrzeiten bleiben außer Betracht. Es zählt nur das erste Begehren.
3. **§ 35 Abs 5:** Hat der Betroffene oder ein Elternteil mehrere verschiedene Anknüpfungspunkte im Inland, sagt das Gesetz nicht, welcher zählt; das Modell gibt dann
   `mehrdeutig` mit allen zurück.

## Befunde

* **Todesfall: Wer zuerst fragt, hat die Zuständigkeit, aber nur 14 Tage lang (`todeseintragung_grenze`):** Wird die Eintragung eines Todesfalls bei einer anderen
  Behörde als der am Sterbeort am 14. Tag nach dem Tod begehrt, ist diese zuständig; am 15. Tag ist es die Behörde am Ort des Todes. Endet die Frist an einem Samstag, Sonntag oder Feiertag
  (Tod am Sonntag, 6. 12. 2026: 14. Tag Sonntag, 20. 12.), reicht ein Begehren bis zum nächsten Werktag, Montag, 21. 12. (`todeseintragung_sonntag`).
* **Ehe und Partnerschaft: jede Behörde im Bundesgebiet (`zweitpruefung_beispiele`):** Die Behörde, vor der geschlossen wird, prüft die Ehefähigkeit nochmals nur,
  wenn sie nicht dieselbe wie die ermittelnde ist und berechtigte Zweifel bestehen (`keine_zweitpruefung_bei_gleicher_behoerde`).
* **Auslandsfälle (`auslandsfall_beispiele`):** Im Ausland eingetretene Fälle sind einzutragen bei österreichischen Staatsbürgern, bei Staatenlosen und Personen ungeklärter
  Staatsangehörigkeit mit gewöhnlichem Aufenthalt im Inland und bei Flüchtlingen mit Wohnsitz oder gewöhnlichem Aufenthalt im Inland; ein ausländischer Staatsangehöriger
  ohne Flüchtlingseigenschaft fällt nicht darunter (`keinePflicht` heißt: § 35 Abs 2 verlangt es nicht). Auf einem österreichischen Seeschiff auf hoher See gilt der Personenkreis
  bei Geburten und Todesfällen nicht (`seeschiff_geburt_immer`).
* **Wien als Auffangbehörde (`vertretungsbehoerde_ohne_anknuepfung_wien`, `landeshauptmann_ohne_aufenthalt_wien`):** Ohne Anknüpfungspunkt im Inland geht die Mitteilung an die Gemeinde
  Wien; ohne gewöhnlichen Aufenthalt im Inland ist der Landeshauptmann von Wien für die Namensfestsetzung zuständig.

## Nicht modelliert

* Die Bestimmung der Personenstandsbehörde aus der Gemeinde (Standesamtsverbände, §§ 3 bis 6), die Anknüpfung im Fall einer Totgeburt und der Zeitpunkt des Todes (Uhrzeit).
* Wer „Flüchtling im Sinne der Konvention“ ist und wann „vergleichbar schwerwiegenden Gründen“ vorliegen, die Dauer des gewöhnlichen Aufenthalts: Parameter.
* Das Verfahren der Namensfestsetzung (§ 66 Abs 4: Widerruf, Verfahren, Rechtsmittel nach § 4: Beschwerde an das Landesverwaltungsgericht) und § 66 Abs 2 Satz 2 („Ist die Person unter einem Namen bekannt, ist dieser auf Antrag als Familienname festzusetzen.“).
* Eheschließung und Partnerschaft auf einem Seeschiff: § 35 Abs 4 nennt nur Geburten und Todesfälle; das Modell wendet dort § 35 Abs 2 an (Modellannahme, nicht im Wortlaut).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PStG.Zustaendigkeit

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen

/-- Eine Gemeinde, die Personenstandsbehörde ist (§ 3 PStG), als Name. -/
abbrev Gemeinde := String

/-- Die Personenstandsfälle (§ 1 Abs 2 PStG). -/
inductive Personenstandsfall where
  | geburt
  | eheschliessung
  | partnerschaft
  | tod
  deriving DecidableEq, Repr

/-! ## Ort der Geburt und des Todes (§ 10, § 29 Abs 2 und 3 PStG) -/

/-- Wie der Ort eines Ereignisses (Geburt, Tod) bestimmt ist. -/
inductive Ortsangabe where
  /-- Der Ort ist ermittelt. -/
  | ermittelt (gemeinde : Gemeinde)
  /-- Der Ort ist bei einer aufgefundenen Person nicht zu ermitteln: Ort der Auffindung. -/
  | aufgefunden (auffindung : Gemeinde)
  /-- Der Ort ist bei einer im Verkehrsmittel geborenen oder gestorbenen Person nicht zu ermitteln: Ort, an dem sie aus dem Verkehrsmittel gebracht wird. -/
  | verkehrsmittel (ausgebracht : Gemeinde)
  deriving DecidableEq, Repr

/-- § 10 Abs 2 und 3, § 29 Abs 2 und 3 PStG: Der maßgebliche Ort (Geburtsort bzw. Sterbeort). Ausgewiesen: Definitionssatz. -/
def ereignisort : Ortsangabe → Gemeinde
  | .ermittelt g => g
  | .aufgefunden g => g
  | .verkehrsmittel g => g

/-- § 10 Abs 1 PStG: Die Eintragung der Geburt erfolgt bei der Personenstandsbehörde am Ort der Geburt. -/
def geburtseintragung (o : Ortsangabe) : Gemeinde := ereignisort o

/-! ## Eintragung des Todes (§ 29 Abs 1 PStG) -/

/-- Das erste Begehren auf Eintragung eines Todesfalls: bei welcher Behörde, an welchem Tag. -/
structure Begehren where
  /-- Die Personenstandsbehörde, bei der die Eintragung begehrt wird. -/
  behoerde : Gemeinde
  /-- Der Tag des Begehrens. -/
  tag : Tag
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Satz 2 PStG: Frist in Tagen nach dem Zeitpunkt des Todes. -/
def todesfristTage : Nat := 14

/-- § 29 Abs 1 Satz 2 PStG: Letzter Tag der Frist: Todestag plus 14 Tage, bei einem Samstag, Sonntag oder Feiertag des Kalenders `k` der nächstfolgende Tag, der keiner dieser Tage ist
    (Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen; Annahme 2, Issue #181). -/
def todesfristLetzterTag (k : Kalender) (tod : Tag) : Tag :=
  verschiebe k maxVerschiebung (tod + todesfristTage)

/-- § 29 Abs 1 PStG: Die zuständige Behörde für die Eintragung des Todes. Wurde die Eintragung innerhalb von 14 Tagen nach dem Tod bei einer Behörde zuerst begehrt, ist sie
    zuständig; wurde in der Frist keine Eintragung begehrt, die Behörde am Ort des Todes (`todesort`). Annahme 2: Es zählt das erste Begehren; ein Begehren am letzten Tag der Frist
    (`todesfristLetzterTag`) ist noch innerhalb der Frist. -/
def todeseintragung (k : Kalender) (todesort : Gemeinde) (tod : Tag) (erstes : Option Begehren) : Gemeinde :=
  match erstes with
  | some b => if b.tag ≤ todesfristLetzterTag k tod then b.behoerde else todesort
  | none => todesort

/-! ## Zweitprüfung bei Ehe und Partnerschaft (§ 19 Abs 2, § 26 Abs 2 PStG) -/

/-- Ergebnis der Frage, ob die Behörde, vor der die Ehe geschlossen (die Partnerschaft begründet) wird, die Fähigkeit nochmals zu prüfen hat. -/
inductive Zweitpruefung where
  /-- Die Behörde hat die Ehefähigkeit (die Fähigkeit, eine eingetragene Partnerschaft zu begründen) nochmals zu prüfen. -/
  | erforderlich
  /-- Die Behörde hat sie nicht nochmals zu prüfen. -/
  | entfaellt
  deriving DecidableEq, Repr

/-- § 19 Abs 2, § 26 Abs 2 PStG: Werden unterschiedliche Behörden befasst, ist nur bei berechtigten Zweifeln nochmals zu prüfen. Bei derselben Behörde stellt sich die Frage nicht. -/
def zweitpruefung (ermittelnde trauende : Gemeinde) (berechtigteZweifel : Bool) : Zweitpruefung :=
  if ermittelnde != trauende && berechtigteZweifel then .erforderlich else .entfaellt

/-! ## Eintragung von Auslandsfällen (§ 35 Abs 1, 2, 4, 5 PStG) -/

/-- Wo der Personenstandsfall eingetreten ist. -/
inductive Eintrittsort where
  /-- Im Inland (§ 35 Abs 1). -/
  | inland
  /-- Im Ausland (§ 35 Abs 2). -/
  | ausland
  /-- Auf einem zur Führung der österreichischen Flagge berechtigten Seeschiff auf hoher See (§ 35 Abs 4). -/
  | seeschiffHoheSee
  deriving DecidableEq, Repr

/-- Die Angaben zur Person für § 35 Abs 2 PStG. -/
structure Person where
  /-- Österreichischer Staatsbürger (Z 1). -/
  oesterreicher : Bool
  /-- Staatenlos oder ungeklärter Staatsangehörigkeit (Z 2). -/
  staatenlosOderUngeklaert : Bool
  /-- Gewöhnlicher Aufenthalt im Inland (Z 2). -/
  gewoehnlicherAufenthaltInland : Bool
  /-- Flüchtling im Sinne der Genfer Flüchtlingskonvention und des Protokolls (Z 3, erste Gruppe). -/
  fluechtling : Bool
  /-- Beziehungen zum Heimatstaat aus vergleichbar schwerwiegenden Gründen abgebrochen (Z 3, zweite Gruppe). -/
  beziehungenAbgebrochen : Bool
  /-- Wohnsitz, mangels eines solchen gewöhnlicher Aufenthalt im Inland (Z 3). -/
  wohnsitzOderAufenthaltInland : Bool
  /-- Die Person hat die Eintragung beantragt (Z 3, zweite Gruppe; Annahme 1). -/
  eintragungBeantragt : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Eintragungspflicht. -/
inductive Auslandsfall where
  /-- Der Personenstandsfall ist einzutragen. -/
  | einzutragen
  /-- § 35 verlangt die Eintragung nicht (das heißt nicht: sie ist verboten). -/
  | keinePflicht
  deriving DecidableEq, Repr

/-- § 35 Abs 2 PStG: Der Personenkreis für im Ausland eingetretene Fälle (Z 1 bis 3; Annahme 1). -/
def imPersonenkreis (p : Person) : Bool :=
  p.oesterreicher
    || (p.staatenlosOderUngeklaert && p.gewoehnlicherAufenthaltInland)
    || (p.fluechtling && p.wohnsitzOderAufenthaltInland)
    || (p.beziehungenAbgebrochen && p.wohnsitzOderAufenthaltInland && p.eintragungBeantragt)

/-- § 35 Abs 1, 2 und 4 PStG: Ist der Personenstandsfall einzutragen? Im Inland immer (Abs 1). Im Ausland, wenn die Person zum Personenkreis des Abs 2 gehört. Bei einer Geburt
    oder einem Tod auf einem österreichischen Seeschiff auf hoher See entfällt die Einschränkung auf den Personenkreis (Abs 4); andere Fälle auf dem Seeschiff (Eheschließung,
    Partnerschaft) regelt Abs 4 nicht, das Modell wendet dort Abs 2 an. -/
def auslandsfall (ort : Eintrittsort) (fall : Personenstandsfall) (p : Person) : Auslandsfall :=
  match ort with
  | .inland => .einzutragen
  | .ausland => if imPersonenkreis p then .einzutragen else .keinePflicht
  | .seeschiffHoheSee =>
      if fall == .geburt || fall == .tod || imPersonenkreis p then .einzutragen else .keinePflicht

/-- Die Behörde, an die eine Mitteilung im Wege einer Vertretungsbehörde zu richten ist (§ 35 Abs 5 Satz 2 und 3 PStG). -/
inductive Empfaenger where
  /-- Genau eine Personenstandsbehörde. -/
  | genau (gemeinde : Gemeinde)
  /-- Mehrere verschiedene Anknüpfungspunkte: Das Gesetz sagt nicht, welcher zählt (Annahme 3). -/
  | mehrdeutig (gemeinden : List Gemeinde)
  deriving DecidableEq, Repr

/-- § 35 Abs 5 PStG: Die Mitteilung geht an die Behörde, bei der beim Betroffenen oder bei einem Elternteil ein Anknüpfungspunkt im Inland (Hauptwohnsitz, Personenstandsfall) besteht;
    ohne Anknüpfungspunkt an die Gemeinde Wien. Die Liste enthält die Gemeinden aller Anknüpfungspunkte. -/
def vertretungsbehoerdeMitteilung (anknuepfungen : List Gemeinde) : Empfaenger :=
  match anknuepfungen with
  | [] => .genau "Wien"
  | g :: rest => if rest.all (· == g) then .genau g else .mehrdeutig (g :: rest)

/-! ## Landeshauptmann für die Namensfestsetzung (§ 66 PStG) -/

/-- Welche Namen der Landeshauptmann festsetzt. -/
inductive Festsetzung where
  /-- Familienname und Vorname (Abs 1: Herkunft und Name nicht zu ermitteln). -/
  | familienUndVorname
  /-- Nur der Familienname (Abs 2: Person des § 35 Abs 2 mit bekannter Herkunft, aber ohne oder mit nicht ermittelbarem Familiennamen). -/
  | nurFamilienname
  /-- Keine Festsetzung nach § 66 Abs 1 oder 2. -/
  | keine
  deriving DecidableEq, Repr

/-- § 66 Abs 1 und 2 PStG: Was der Landeshauptmann festsetzt. -/
def festsetzung (herkunftUndNameUnermittelt familiennameFehltOderUnermittelt inPersonenkreis : Bool) : Festsetzung :=
  if herkunftUndNameUnermittelt then .familienUndVorname
  else if familiennameFehltOderUnermittelt && inPersonenkreis then .nurFamilienname
  else .keine

/-- § 66 Abs 3 PStG: Zuständig ist der Landeshauptmann des Landes, in dem die Person ihren gewöhnlichen Aufenthalt hat; ohne gewöhnlichen Aufenthalt im Inland der
    Landeshauptmann von Wien (`none`: kein gewöhnlicher Aufenthalt im Inland). -/
def landeshauptmann (aufenthalt : Option Bundesland) : Bundesland :=
  match aufenthalt with
  | some l => l
  | none => .wien

/-! ## Sätze -/

/-- § 10 Abs 2 und 3: Bei einer aufgefundenen Person und bei einer im Verkehrsmittel geborenen Person ist es der Ort der Auffindung bzw. der Ausbringung (ausgewiesen: Definitionssatz). -/
theorem geburtsort_fiktion :
    geburtseintragung (.ermittelt "Graz") = "Graz" ∧
    geburtseintragung (.aufgefunden "Villach") = "Villach" ∧
    geburtseintragung (.verkehrsmittel "Wien") = "Wien" := by
  decide

/-- § 29 Abs 1: Wurde in der Frist nichts begehrt, ist die Behörde am Ort des Todes zuständig. -/
theorem todeseintragung_ohne_begehren (k : Kalender) (todesort : Gemeinde) (tod : Tag) :
    todeseintragung k todesort tod none = todesort := rfl

/-- § 29 Abs 1: Frist von 14 Tagen, beidseitig. Tod am 4. 12. 2026 in Linz. Ein Begehren in Salzburg am 18. 12. 2026 (dem 14. Tag) macht Salzburg zuständig; am 19. 12. 2026 (dem 15. Tag)
    ist die Behörde in Linz zuständig. -/
theorem todeseintragung_grenze :
    todeseintragung kalender2026 "Linz" (tagNr 2026 12 4) (some ⟨"Salzburg", tagNr 2026 12 18⟩) = "Salzburg" ∧
    todeseintragung kalender2026 "Linz" (tagNr 2026 12 4) (some ⟨"Salzburg", tagNr 2026 12 19⟩) = "Linz" := by
  decide

/-- Ein Begehren innerhalb der Frist bei der Behörde am Todesort selbst ändert nichts am Ergebnis; ein Begehren am Todestag bei einer anderen Behörde macht sie zuständig. -/
theorem todeseintragung_beispiele :
    todeseintragung kalender2026 "Linz" (tagNr 2026 12 4) (some ⟨"Wels", tagNr 2026 12 4⟩) = "Wels" ∧
    todeseintragung kalender2026 "Linz" (tagNr 2026 12 4) (some ⟨"Linz", tagNr 2026 12 5⟩) = "Linz" ∧
    todeseintragung kalender2026 "Linz" (tagNr 2026 12 4) none = "Linz" := by
  decide

/-- § 29 Abs 1 mit Art 5 Fristenübereinkommen (Issue #181): Tod am Sonntag, 6. 12. 2026 in Linz. Der 14. Tag ist Sonntag, der 20. 12.; letzter Tag ist Montag, der 21. 12.
    Ein Begehren in Salzburg am 21. 12. macht Salzburg zuständig, am 22. 12. ist es Linz; ohne die Verlängerung (rechnerisch 20. 12.) wäre schon der 21. 12. zu spät. -/
theorem todeseintragung_sonntag :
    todesfristLetzterTag kalender2026 (tagNr 2026 12 6) = tagNr 2026 12 21 ∧
    todeseintragung kalender2026 "Linz" (tagNr 2026 12 6) (some ⟨"Salzburg", tagNr 2026 12 21⟩) = "Salzburg" ∧
    todeseintragung kalender2026 "Linz" (tagNr 2026 12 6) (some ⟨"Salzburg", tagNr 2026 12 22⟩) = "Linz" := by
  decide

/-- § 19 Abs 2: Bei derselben Behörde gibt es keine Zweitprüfung, auch bei Zweifeln. -/
theorem keine_zweitpruefung_bei_gleicher_behoerde (g : Gemeinde) (z : Bool) :
    zweitpruefung g g z = .entfaellt := by
  simp [zweitpruefung]

/-- § 19 Abs 2, § 26 Abs 2: Alle Ausgänge. Ermittlung in Graz, Trauung in Wien: nur bei berechtigten Zweifeln eine Zweitprüfung. -/
theorem zweitpruefung_beispiele :
    zweitpruefung "Graz" "Wien" true = .erforderlich ∧
    zweitpruefung "Graz" "Wien" false = .entfaellt ∧
    zweitpruefung "Wien" "Wien" true = .entfaellt := by
  decide

/-- Eine Person ohne jedes Merkmal des § 35 Abs 2 (etwa ein ausländischer Staatsangehöriger ohne Flüchtlingseigenschaft). -/
def fremde : Person :=
  { oesterreicher := false, staatenlosOderUngeklaert := false, gewoehnlicherAufenthaltInland := true,
    fluechtling := false, beziehungenAbgebrochen := false, wohnsitzOderAufenthaltInland := true,
    eintragungBeantragt := true }

/-- § 35 Abs 1, 2 und 4: Alle Ausgänge. Im Inland immer einzutragen; im Ausland bei österreichischen Staatsbürgern, bei Flüchtlingen mit Wohnsitz im Inland, bei Personen mit abgebrochenen
    Beziehungen nur mit Antrag (Annahme 1); nicht bei einem ausländischen Staatsangehörigen. -/
theorem auslandsfall_beispiele :
    auslandsfall .inland .geburt fremde = .einzutragen ∧
    auslandsfall .ausland .eheschliessung { fremde with oesterreicher := true } = .einzutragen ∧
    auslandsfall .ausland .tod { fremde with fluechtling := true } = .einzutragen ∧
    auslandsfall .ausland .tod { fremde with fluechtling := true, wohnsitzOderAufenthaltInland := false } = .keinePflicht ∧
    auslandsfall .ausland .tod { fremde with beziehungenAbgebrochen := true, eintragungBeantragt := true } = .einzutragen ∧
    auslandsfall .ausland .tod { fremde with beziehungenAbgebrochen := true, eintragungBeantragt := false } = .keinePflicht ∧
    auslandsfall .ausland .geburt { fremde with staatenlosOderUngeklaert := true } = .einzutragen ∧
    auslandsfall .ausland .geburt { fremde with staatenlosOderUngeklaert := true, gewoehnlicherAufenthaltInland := false } = .keinePflicht ∧
    auslandsfall .ausland .geburt fremde = .keinePflicht := by
  decide

/-- § 35 Abs 4: Auf einem österreichischen Seeschiff auf hoher See sind Geburt und Tod immer einzutragen, auch für Personen außerhalb des Personenkreises; eine Eheschließung
    dort nur für den Personenkreis des Abs 2 (Modell). -/
theorem seeschiff_geburt_immer (p : Person) :
    auslandsfall .seeschiffHoheSee .geburt p = .einzutragen ∧
    auslandsfall .seeschiffHoheSee .tod p = .einzutragen := by
  simp [auslandsfall]

/-- Im Ausland ist ein Fall (außerhalb des Seeschiffs) nur einzutragen, wenn die Person zum Personenkreis des Abs 2 gehört; im Inland genügt der Fall (Abs 1). -/
theorem ausland_nur_mit_personenkreis (fall : Personenstandsfall) (p : Person)
    (h : auslandsfall .ausland fall p = .einzutragen) : imPersonenkreis p = true := by
  simp only [auslandsfall] at h
  cases hp : imPersonenkreis p <;> simp_all

/-- § 35 Abs 5: Ohne Anknüpfungspunkt Wien; ein Anknüpfungspunkt (auch mehrfach dieselbe Gemeinde) macht diese zuständig; verschiedene Gemeinden: mehrdeutig. -/
theorem vertretungsbehoerde_ohne_anknuepfung_wien :
    vertretungsbehoerdeMitteilung [] = .genau "Wien" ∧
    vertretungsbehoerdeMitteilung ["Graz"] = .genau "Graz" ∧
    vertretungsbehoerdeMitteilung ["Graz", "Graz"] = .genau "Graz" ∧
    vertretungsbehoerdeMitteilung ["Graz", "Linz"] = .mehrdeutig ["Graz", "Linz"] := by
  decide

/-- § 66 Abs 1 und 2: Alle Ausgänge. -/
theorem festsetzung_beispiele :
    festsetzung true false false = .familienUndVorname ∧
    festsetzung false true true = .nurFamilienname ∧
    festsetzung false true false = .keine ∧
    festsetzung false false true = .keine := by
  decide

/-- § 66 Abs 3: Ohne gewöhnlichen Aufenthalt im Inland ist der Landeshauptmann von Wien zuständig, sonst der des Aufenthaltslandes. -/
theorem landeshauptmann_ohne_aufenthalt_wien :
    landeshauptmann none = .wien ∧ landeshauptmann (some .tirol) = .tirol := by
  decide

end AustrianLawLean.PStG.Zustaendigkeit
