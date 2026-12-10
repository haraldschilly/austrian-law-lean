import AustrianLawLean.SchOG.Zugang

/-!
# Übertritt in die AHS und in die berufsbildende mittlere Schule: Aufnahmsprüfung je Fach (§ 40 Abs 2, 3, § 55 Abs 1a SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer
10009265): § 40 (`NOR40247631`; ab 1. September 2027 `NOR40275493`, Abs 2 und 3 unverändert, siehe `SchOG.Fassung2027`), § 55
(`NOR40212173`), § 58 (`NOR12126518`, nur Abs 3a, siehe Annahme 3a).

Zitate:
* **§ 40 Abs 2 SchOG:** „Eine Schülerin oder ein Schüler der Mittelschule, die oder der 1. die 1. Klasse erfolgreich
  abgeschlossen hat und in den Pflichtgegenständen Deutsch, Mathematik und Lebende Fremdsprache nicht schlechter als
  mit „Gut“ beurteilt wird oder 2. die 2. oder 3. Klasse erfolgreich abgeschlossen hat und in allen
  leistungsdifferenzierten Pflichtgegenständen gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren
  Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wird, ist berechtigt, zu Beginn des folgenden Schuljahres
  in die nächsthöhere Klasse einer allgemeinbildenden höheren Schule überzutreten. Aus jenen Pflichtgegenständen, in
  denen die Voraussetzungen nicht erfüllt werden, ist eine Aufnahmsprüfung abzulegen.“
* **§ 40 Abs 3 SchOG:** „Eine Schülerin oder ein Schüler, die oder der 1. die 4. Klasse der Mittelschule erfolgreich
  abgeschlossen hat und in allen leistungsdifferenzierten Pflichtgegenständen gemäß dem höheren Leistungsniveau oder
  gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wird oder 2. die Polytechnische
  Schule auf der 9. Schulstufe erfolgreich abgeschlossen hat und in allen leistungsdifferenzierten Pflichtgegenständen
  gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ und in
  den übrigen Pflichtgegenständen nicht schlechter als mit „Befriedigend“ beurteilt wird, ist berechtigt, in die 5.
  Klasse einer allgemeinbildenden höheren Schule überzutreten. Aufnahmsbewerberinnen und Aufnahmsbewerber, die diese
  Voraussetzungen nicht erfüllen, haben aus jenen Pflichtgegenständen, in denen die Voraussetzungen nicht erfüllt
  werden, eine Aufnahmsprüfung abzulegen. Eine Aufnahmsprüfung ist jedenfalls in der Fremdsprache abzulegen, die die
  Schülerin oder der Schüler bisher nicht besucht hat, wenn diese in der angestrebten Klasse der allgemeinbildenden
  höheren Schule weiterführend unterrichtet wird.“
* **§ 55 Abs 1a SchOG:** „Zusätzlich zum erfolgreichen Abschluss der 8. Schulstufe setzt die Aufnahme in eine
  mindestens dreijährige berufsbildende mittlere Schule von Schülerinnen und Schülern der Mittelschule eine
  Beurteilung gemäß dem Leistungsniveau „Standard AHS“ oder eine Beurteilung gemäß dem Leistungsniveau „Standard“
  nicht schlechter als mit „Befriedigend“ voraus. Aufnahmsbewerberinnen und Aufnahmsbewerber der Mittelschule haben
  aus jenen leistungsdifferenzierten Pflichtgegenständen, in denen die vorstehenden Voraussetzungen nicht erfüllt
  werden, eine Aufnahmsprüfung abzulegen. Ebenso haben Aufnahmsbewerberinnen und Aufnahmsbewerber der 8. Stufe der
  Volksschule eine Aufnahmsprüfung abzulegen. Eine Aufnahmsprüfung entfällt nach erfolgreichem Abschluss der 1. Klasse
  einer berufsbildenden mittleren Schule oder der Polytechnischen Schule auf der 9. Schulstufe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH und VfGH zu `SchOG §40 Abs2`, `SchOG §40 Abs3` und `SchOG §55` (jeweils null Treffer);
die beiden VwGH-Rechtssätze zu § 40 Abs 1 (2011/10/0173) stehen bei `SchOG.Zugang`. Zu Abs 2, 3 und § 55 Abs 1a ist keine
Rechtsprechung gefunden worden.

Materialien (keine Rechtsprechung): ErläutRV 373 BlgNR XXVI. GP (BGBl. I Nr. 101/2018), Zu Z 31 und Zu Z 34, siehe Annahme 1.

## Befunde

* **Je Fach, nicht pauschal (`pruefung_nur_in_defizitfaechern`):** Wer in nur einem leistungsdifferenzierten Fach „Gut“
  verfehlt, legt nur dort die Aufnahmsprüfung ab; die übrigen Fächer bleiben unberührt. Die Berechtigung zum Übertritt
  gibt es genau dann, wenn kein Fach mit Defizit übrig bleibt (`berechtigt_gdw_kein_defizit`).
* **Aus der Polytechnischen Schule ist es strenger als aus der Mittelschule (`poly_strenger_als_mittelschule`):** Wer aus der
  Polytechnischen Schule ohne Prüfung übertreten darf, dürfte es mit denselben Noten auch aus der 4. Klasse der Mittelschule,
  denn für die übrigen Pflichtgegenstände verlangt das Gesetz dort zusätzlich mindestens „Befriedigend“.
* **Noch nicht besuchte Fremdsprache zählt immer (`nicht_besuchte_fremdsprache`):** Das Fach, das die Schülerin bisher nicht
  besucht hat und das in der AHS weiterführend unterrichtet wird, ist auch bei lauter „Sehr gut“ prüfungspflichtig.
* **Berufsbildende mittlere Schule:** Mit „Standard AHS“ ist jede Note genug, mit „Standard“ erst „Befriedigend“ oder
  besser (`bms_niveau_grenze`); aus der 8. Stufe der Volksschule gibt es immer eine Aufnahmsprüfung, nach der 1. Klasse einer
  BMS oder der Polytechnischen Schule nie (`bms_herkunft`).

**Annahmen:** (1) Der Wortlaut der Abs 2 und 3 setzt dieselbe Schwelle („nicht schlechter als mit Gut“) „gemäß dem höheren
Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau“; das Modell rechnet daher mit der Note allein, das
Leistungsniveau ändert die Schwelle nicht. *Issue #189, teilweise:* Keine Entscheidung, aber die Materialien lesen den Wortlaut ebenso (ErläutRV 373 BlgNR XXVI. GP, Zu Z 31 (§ 40 Abs. 2 und 3), Seite 4: „… in allen leistungsdifferenzierten Pflichtgegenständen gemäß dem Leistungsniveau „Standard AHS“ oder gemäß dem Leistungsniveau „Standard“ nicht schlechter als mit „Gut“ beurteilt wurden“ (Abs 2) und „… gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wurden“ (Abs 3)). Anders als in § 55 Abs 1a, wo „Standard AHS“ jede Note genügt (`bms_niveau_grenze`), nennt § 40 die Schwelle „Gut“ für beide Niveaus. Materialien binden Gerichte nicht; eine Entscheidung von VwGH oder VfGH zu § 40 Abs 2 oder 3 gibt es nicht (null Treffer). (2) Die
relevanten Fächer liefert der Aufrufer: Bei der 1. Klasse (Abs 2 Z 1) Deutsch, Mathematik und Lebende Fremdsprache, sonst alle
leistungsdifferenzierten Pflichtgegenstände (6. bis 8. Schulstufe: Deutsch, Mathematik, Lebende Fremdsprache). (3) Ein
„Standard AHS“-Beurteilung genügt nach dem Wortlaut unabhängig von der Note (§ 55 Abs 1a); dass der erfolgreiche Abschluss
der 8. Schulstufe zugleich verlangt wird, schließt „Nicht genügend“ im Regelfall aus (Ausnahmen nach dem
Schulunterrichtsgesetz sind nicht modelliert). (3a) § 55 Abs 1a gilt für die „mindestens dreijährige“ BMS; für eine ein- oder zweijährige BMS gibt `bmsUebertritt` nur
`berechtigt` aus, weil Abs 1a nichts verlangt. Andere Aufnahmebedingungen in den Bestimmungen über die einzelnen BMS (etwa die Eignungsprüfung an
kunstgewerblichen Fachschulen nach § 58 Abs 3a: „An den kunstgewerblichen Fachschulen ist durch eine Eignungsprüfung festzustellen, ob der
Aufnahmsbewerber den Anforderungen der zu vermittelnden Berufsausbildung in künstlerischer Hinsicht entspricht“) sind nicht modelliert. (4) Eine Aufnahmsprüfung aus der 8. Stufe der Volksschule hat keine
Fächerliste (`aufnahmsprueungAllgemein`).

## Nicht modelliert

* Die Aufnahmsprüfung selbst, Wiederholung und Zeitpunkt (Schulunterrichtsgesetz), die Ausnahme für Schüler mit
  sonderpädagogischem Förderbedarf (§ 40 Abs 2 und 3 enthalten sie nicht in dieser Form, nur Abs 2 letzter Satz), die
  Sonderformen (§ 40 Abs 6), Schüler der Sonderschule, ausländische Zeugnisse, die Aufnahme in mindestens dreijährige
  BMS bei Aufstieg aus einer anderen Schulart (z. B. AHS-Unterstufe), die Eignungsprüfung der kunstgewerblichen Fachschulen (§ 58 Abs 3a).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Uebertritt

open AustrianLawLean.SchUG.Aufsteigen (Note)

/-- Folge der Aufnahmsvoraussetzungen beim Übertritt. „Fehlt“ heißt nicht „Prüfung“: Wer das Schuljahr nicht erfolgreich
    abgeschlossen hat, tritt nicht über (und legt keine Aufnahmsprüfung als Ersatz ab). -/
inductive Folge where
  /-- Berechtigt zum Übertritt ohne Aufnahmsprüfung. -/
  | berechtigt
  /-- Aufnahmsprüfung aus den genannten Fächern. -/
  | aufnahmsprueung (faecher : List String)
  /-- Aufnahmsprüfung ohne Fächerliste (ganze Prüfung). -/
  | aufnahmsprueungAllgemein
  /-- Voraussetzung nicht erfüllt, Übertritt in dieser Form nicht vorgesehen. -/
  | voraussetzungFehlt
  deriving DecidableEq, Repr

/-- Herkunftsschule beim Übertritt in die AHS: Klasse der Mittelschule (1 bis 4) oder Polytechnische Schule (9. Schulstufe). -/
inductive Herkunft where
  | mittelschule (klasse : Nat)
  | polytechnischeSchule
  deriving DecidableEq, Repr

/-- Zeugnis des Bewerbers (alle Felder ohne Voreinstellung). -/
structure Zeugnis where
  /-- Die Klasse bzw. Schulstufe ist erfolgreich abgeschlossen. -/
  erfolgreichAbgeschlossen : Bool
  /-- Die maßgeblichen Pflichtgegenstände mit Note: bei der 1. Klasse Deutsch, Mathematik und Lebende Fremdsprache, sonst alle
      leistungsdifferenzierten Pflichtgegenstände („nicht schlechter als Gut“). -/
  relevanteFaecher : List (String × Note)
  /-- Die übrigen Pflichtgegenstände mit Note (nur bei der Polytechnischen Schule maßgeblich: Beurteilung nicht schlechter als
      „Befriedigend“). -/
  uebrigeFaecher : List (String × Note)
  /-- Pflichtgegenstände, die in der AHS weiterführend unterrichtet, aber bisher nicht besucht wurden (§ 40 Abs 2
      Satz 3, Abs 3 Satz 4). -/
  nichtBesuchtWeiterfuehrend : List String

/-- Die Fächer, deren Note schlechter ist als die Schwelle (Zahlenwert über `schwelle`). -/
def faecherUeber (schwelle : Nat) (fs : List (String × Note)) : List String :=
  (fs.filter (fun p => schwelle < p.2.wert)).map (·.1)

/-- Aus einer Fächerliste die Folge: leer = berechtigt, sonst Aufnahmsprüfung aus diesen Fächern. -/
def ausDefiziten (l : List String) : Folge :=
  if l.isEmpty then .berechtigt else .aufnahmsprueung l

/-- § 40 Abs 2 und 3: Übertritt von der Mittelschule (1. bis 4. Klasse) oder der Polytechnischen Schule in die AHS.
    Voraussetzung ist der erfolgreiche Abschluss; die Aufnahmsprüfung ist aus jenen Fächern abzulegen, in denen „Gut“ (bzw.
    bei den übrigen Fächern der Polytechnischen Schule „Befriedigend“) verfehlt wird, und aus den noch nicht besuchten
    weiterführenden Fächern. -/
def uebertritt (h : Herkunft) (z : Zeugnis) : Folge :=
  match h with
  | .mittelschule k =>
      if k < 1 || 4 < k || !z.erfolgreichAbgeschlossen then .voraussetzungFehlt
      else ausDefiziten (faecherUeber 2 z.relevanteFaecher ++ z.nichtBesuchtWeiterfuehrend)
  | .polytechnischeSchule =>
      if !z.erfolgreichAbgeschlossen then .voraussetzungFehlt
      else ausDefiziten (faecherUeber 2 z.relevanteFaecher ++ faecherUeber 3 z.uebrigeFaecher ++
        z.nichtBesuchtWeiterfuehrend)

/-- Befund: Die Berechtigung zum Übertritt gibt es genau dann, wenn der Abschluss vorliegt und kein Fach mit Defizit (und
    kein noch nicht besuchtes weiterführendes Fach) übrig bleibt (Mittelschule, 1. bis 4. Klasse). *Ausgewiesen:* entfaltet
    die Definition. -/
theorem berechtigt_gdw_kein_defizit (k : Nat) (z : Zeugnis) (hk : 1 ≤ k ∧ k ≤ 4) :
    uebertritt (.mittelschule k) z = .berechtigt ↔
      (z.erfolgreichAbgeschlossen = true ∧
        faecherUeber 2 z.relevanteFaecher ++ z.nichtBesuchtWeiterfuehrend = []) := by
  obtain ⟨h1, h2⟩ := hk
  have e1 : (k < 1 || 4 < k) = false := by simp; omega
  unfold uebertritt ausDefiziten
  simp only [e1, Bool.false_or]
  cases hz : z.erfolgreichAbgeschlossen <;> simp

/-- Befund: Mit „Gut“ in allen leistungsdifferenzierten Fächern und besuchter Fremdsprache gibt es keine Prüfung;
    verfehlt ein Fach „Gut“ (hier Mathematik mit „Befriedigend“), ist nur aus diesem Fach zu prüfen. -/
theorem pruefung_nur_in_defizitfaechern :
    uebertritt (.mittelschule 4)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [("Deutsch", .gut), ("Mathematik", .gut),
            ("Englisch", .sehrGut)], uebrigeFaecher := [], nichtBesuchtWeiterfuehrend := [] } = .berechtigt ∧
    uebertritt (.mittelschule 4)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [("Deutsch", .gut), ("Mathematik", .befriedigend),
            ("Englisch", .sehrGut)], uebrigeFaecher := [], nichtBesuchtWeiterfuehrend := [] } =
      .aufnahmsprueung ["Mathematik"] := by decide

/-- Befund (beidseitig): „Gut“ ist noch genug, „Befriedigend“ nicht mehr (Mittelschule, 2. Klasse, ein Fach). -/
theorem gut_grenze :
    uebertritt (.mittelschule 2)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [("Deutsch", .gut)], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } = .berechtigt ∧
    uebertritt (.mittelschule 2)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [("Deutsch", .befriedigend)], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } = .aufnahmsprueung ["Deutsch"] := by decide

/-- Befund (Abs 3 Z 2, beidseitig): In den übrigen Pflichtgegenständen der Polytechnischen Schule ist „Befriedigend“
    noch genug, „Genügend“ nicht mehr. -/
theorem poly_uebrige_grenze :
    uebertritt .polytechnischeSchule
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [("Deutsch", .gut)],
          uebrigeFaecher := [("Geschichte", .befriedigend)], nichtBesuchtWeiterfuehrend := [] } = .berechtigt ∧
    uebertritt .polytechnischeSchule
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [("Deutsch", .gut)],
          uebrigeFaecher := [("Geschichte", .genuegend)], nichtBesuchtWeiterfuehrend := [] } =
      .aufnahmsprueung ["Geschichte"] := by decide

/-- Befund: Die noch nicht besuchte, in der AHS weiterführend unterrichtete Fremdsprache ist auch bei lauter „Sehr gut“ zu
    prüfen (§ 40 Abs 3 Satz 4). -/
theorem nicht_besuchte_fremdsprache :
    uebertritt (.mittelschule 4)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [("Deutsch", .sehrGut)], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := ["Latein"] } = .aufnahmsprueung ["Latein"] := by decide

/-- Befund: Ohne erfolgreichen Abschluss (oder mit einer Klasse außerhalb von 1 bis 4) gibt es keine Berechtigung und
    keine Aufnahmsprüfung als Ersatz. -/
theorem ohne_abschluss :
    uebertritt (.mittelschule 3)
        { erfolgreichAbgeschlossen := false, relevanteFaecher := [], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } = .voraussetzungFehlt ∧
    uebertritt (.mittelschule 5)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } = .voraussetzungFehlt := by decide

/-- Befund: Wer aus der Polytechnischen Schule ohne Prüfung übertreten darf, darf es mit denselben Noten auch aus der 4. Klasse
    der Mittelschule; die Polytechnische Schule stellt zusätzliche Anforderungen an die übrigen Fächer. -/
theorem poly_strenger_als_mittelschule (z : Zeugnis)
    (h : uebertritt .polytechnischeSchule z = .berechtigt) : uebertritt (.mittelschule 4) z = .berechtigt := by
  unfold uebertritt ausDefiziten at h ⊢
  cases hz : z.erfolgreichAbgeschlossen <;> simp [hz] at h ⊢
  exact ⟨h.1, h.2.2⟩

/-! ## § 55 Abs 1a: berufsbildende mittlere Schule -/

/-- Leistungsniveau der Mittelschule in den leistungsdifferenzierten Pflichtgegenständen (§ 21b Abs 2). -/
inductive Niveau where
  | standard
  | standardAHS
  deriving DecidableEq, Repr

/-- Beurteilung eines leistungsdifferenzierten Pflichtgegenstandes. -/
structure Beurteilung where
  fach : String
  niveau : Niveau
  note : Note

/-- § 55 Abs 1a Satz 1: Die Voraussetzung ist erfüllt mit einer Beurteilung gemäß „Standard AHS“ oder gemäß „Standard“ nicht
    schlechter als „Befriedigend“. -/
def bmsNiveauErfuellt (b : Beurteilung) : Bool := b.niveau == .standardAHS || b.note.wert ≤ 3

/-- Herkunft des Bewerbers für eine mindestens dreijährige berufsbildende mittlere Schule. -/
inductive Herkunft55 where
  | mittelschule
  | volksschule8
  | bmsErsteKlasseOderPolytechnischeSchule
  deriving DecidableEq, Repr

/-- § 55 Abs 1 und 1a: Aufnahme in eine berufsbildende mittlere Schule mit `dauer` Schulstufen. Abs 1a gilt für mindestens
    dreijährige. Aus der Mittelschule: Aufnahmsprüfung aus den Fächern, in denen die Voraussetzung nicht erfüllt ist; aus der
    8. Stufe der Volksschule: Aufnahmsprüfung; nach der 1. Klasse einer BMS oder der Polytechnischen Schule: keine. -/
def bmsUebertritt (dauer : Nat) (h : Herkunft55) (erfolgreich8 : Bool) (bs : List Beurteilung) : Folge :=
  if !erfolgreich8 then .voraussetzungFehlt
  else if dauer < 3 then .berechtigt
  else
    match h with
    | .bmsErsteKlasseOderPolytechnischeSchule => .berechtigt
    | .volksschule8 => .aufnahmsprueungAllgemein
    | .mittelschule => ausDefiziten ((bs.filter (fun b => !bmsNiveauErfuellt b)).map (·.fach))

/-- Befund (beidseitig): Mit „Standard AHS“ genügt jede Note, mit „Standard“ erst „Befriedigend“; „Genügend“ im Niveau „Standard“
    führt zur Prüfung in diesem Fach. -/
theorem bms_niveau_grenze :
    bmsUebertritt 5 .mittelschule true [⟨"Deutsch", .standardAHS, .genuegend⟩, ⟨"Mathematik", .standard, .befriedigend⟩] =
      .berechtigt ∧
    bmsUebertritt 5 .mittelschule true [⟨"Deutsch", .standardAHS, .genuegend⟩, ⟨"Mathematik", .standard, .genuegend⟩] =
      .aufnahmsprueung ["Mathematik"] := by decide

/-- Befund: Herkunft und Dauer: Aus der 8. Stufe der Volksschule immer Aufnahmsprüfung (bei mindestens dreijähriger BMS), nach
    der 1. Klasse einer BMS oder der Polytechnischen Schule nie; eine ein- oder zweijährige BMS verlangt nach § 55 Abs 1a nur den Abschluss
    (andere Aufnahmebedingungen, etwa § 58 Abs 3a, sind nicht modelliert, Annahme 3a). -/
theorem bms_herkunft :
    bmsUebertritt 3 .volksschule8 true [] = .aufnahmsprueungAllgemein ∧
    bmsUebertritt 3 .bmsErsteKlasseOderPolytechnischeSchule true [] = .berechtigt ∧
    bmsUebertritt 2 .volksschule8 true [] = .berechtigt ∧
    bmsUebertritt 3 .mittelschule false [] = .voraussetzungFehlt := by decide

/-- Beidseitig an der Dauer: Dreijährig ist der erste Fall mit Abs 1a, zweijährig der letzte ohne. -/
theorem bms_dauer_grenze :
    bmsUebertritt 2 .volksschule8 true [] = .berechtigt ∧ bmsUebertritt 3 .volksschule8 true [] = .aufnahmsprueungAllgemein := by
  decide

end AustrianLawLean.SchOG.Uebertritt
