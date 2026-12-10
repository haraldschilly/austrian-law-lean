import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Uhrzeit

/-!
# Abgabenexekutionsordnung: Zeit des Vollzugs und Vollzugsbeschwerde (§§ 9, 6a AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 9 (`NOR40124333`),
§ 6a (`NOR40246270`), § 1 (`NOR40218043`). Eine Abfrage mit `--datum 2027-06-01` liefert dieselben Dokumentnummern; eine
kundgemachte künftige Fassung gibt es nicht.

Wann darf der Vollstrecker kommen, und wie wehrt sich, wer sich durch den Vollzug beschwert fühlt? Die Fristen rechnet die
AbgEO nicht selbst; sie ordnet in § 1 die Anwendung der BAO an, auch im Vollstreckungsverfahren (damit gelten die
Fristregeln des § 108 BAO, `BAO.Fristen`).

Zitate:
* **§ 9 AbgEO:** „An Samstagen, Sonntagen und gesetzlichen Feiertagen sowie von 22 bis 6 Uhr dürfen
  Vollstreckungshandlungen nur 1. in dringenden Fällen, insbesondere wenn der Zweck der Vollstreckung nicht anders
  erreicht werden kann, oder 2. wenn ein Vollstreckungsversuch an einem Werktag zur Tageszeit erfolglos war,
  vorgenommen werden.“
* **§ 6a AbgEO:** „Wer sich durch einen Vorgang des Vollstreckungsvollzugs, insbesondere durch eine Amtshandlung des
  Vollstreckers für beschwert erachtet, kann dagegen eine Vollzugsbeschwerde bei der Vollstreckungsbehörde erheben. Die
  Vollzugsbeschwerde ist innerhalb von 14 Tagen nach Kenntnis vom Vollstreckungsvollzug einzubringen.“
* **§ 1 Satz 2 AbgEO:** „Soweit sich aus diesem Bundesgesetz nicht anderes ergibt, sind die Bestimmungen der
  Bundesabgabenordnung auch im Vollstreckungsverfahren anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §9" --gericht Vwgh --text` und `ris.py judikatur "AbgEO §6a" --gericht Vwgh --text`:
jeweils null Treffer. Auch zu `BAO §108` gibt es Rechtsprechung (siehe `BAO.Fristen`), aber keine, die die Frist des § 6a
AbgEO ausdrücklich behandelt. „Keine Rechtsprechung gefunden“ heißt hier nur: bei diesen Abfragen nichts.

## Befunde

* **Vier Ausgänge für die Tageszeit (`zeit_beispiele`):** Zur regulären Zeit ist jede Vollstreckungshandlung zulässig; in
  der Sperrzeit (Samstag, Sonntag, Feiertag, 22 bis 6 Uhr) nur in dringenden Fällen oder nach einem erfolglosen Versuch
  zur Tageszeit an einem Werktag; sonst unzulässig. Ein früherer Versuch, der selbst in der Sperrzeit lag, öffnet nichts
  (`versuch_in_sperrzeit_hilft_nicht`).
* **Dringlichkeit ist ein Parameter:** Ob ein Fall dringend ist, ist unbestimmter Rechtsbegriff; das Modell fragt nur
  danach (`dringend`).
* **Die Sperrzeit hat zwei scharfe Grenzen (`sperrzeit_grenze`):** 21:59 Uhr ist noch Tageszeit, 22:00 Uhr schon Sperrzeit;
  6:00 Uhr ist (nach der Modellentscheidung der Bibliothek, beide Grenzen eingeschlossen) noch Sperrzeit, 6:01 Uhr nicht.
* **Vollzugsbeschwerde:** Die 14 Tage laufen ab Kenntnis; am 14. Tag ist die Beschwerde noch rechtzeitig, am 15. nicht mehr
  (`vollzugsbeschwerde_grenze`); fällt das Ende auf einen freien Tag, endet die Frist am nächsten Werktag
  (`vollzugsbeschwerde_verschoben`, § 108 Abs 3 BAO über § 1 AbgEO).

## Annahmen und Lesarten

* **Uhrzeit:** Die Grenzen „von 22 bis 6 Uhr“ sind in der Bibliothek einschließlich beider Grenzen modelliert (`Grundlagen.Uhrzeit`).
  Das Gesetz sagt nicht, ob 22:00 Uhr und 6:00 Uhr selbst noch dazugehören (Lesart, keine Rechtsprechung gefunden).
* **Feiertage:** Ein „gesetzlicher Feiertag“ ist ein Tag der Liste des Kalenders, der nicht in `keineFeiertage` steht (Karfreitag
  und 24. Dezember sind es nicht). Welche Tage das sind, liefert der Aufrufer.
* **„Werktag“ in Z 2:** Das Modell nimmt als Werktag des früheren Versuchs jeden Tag außerhalb der Sperrzeit (kein Samstag,
  Sonntag, Feiertag); Z 2 verlangt „zur Tageszeit“, die Zeit außerhalb von 22 bis 6 Uhr (Lesart).
* **Beschwerdefrist:** Die Rechnung folgt § 108 BAO (Beginn nicht mitgerechnet; Ende verschoben). Ob für die Einbringung der
  Postlauf nach § 108 Abs 4 BAO zählt oder das Einlangen maßgeblich ist, ist ein Parameter (`einlangenMassgeblich`; VwGH
  Ro 2024/16/0009 zu § 108 Abs 4 BAO im Modul `BAO.Fristen`).

## Nicht modelliert

* Was ein „Vorgang des Vollstreckungsvollzugs“ ist, die Entscheidung über die Vollzugsbeschwerde, die Beschwerde nach der
  BAO gegen Bescheide des Vollstreckungsverfahrens (siehe `AbgEO.Einstellung`), die Befugnisse des Vollstreckers (§ 6) und
  die Zeiten für andere Zustellungen als die Vollstreckungshandlung.
* Sonderregeln für Personen mit völkerrechtlicher Immunität (§ 10 AbgEO).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Vollzug

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen (Uhrzeit)

/-! ## Zeit der Vollstreckungshandlung (§ 9) -/

/-- Ein Zeitpunkt: Tag (Zählung ab dem 1. Jänner 2000) und Uhrzeit. -/
structure Zeitpunkt where
  tag : Tag
  uhrzeit : Uhrzeit
  deriving DecidableEq

/-- Ein Samstag, Sonntag oder gesetzlicher Feiertag (§ 9). Karfreitag und der 24. Dezember sind keine gesetzlichen
    Feiertage (`keineFeiertage` des Kalenders). -/
def ruhetag (k : Kalender) (t : Tag) : Bool :=
  decide (5 ≤ wtNr t) || (k.freieTage.contains t && !k.keineFeiertage.contains t)

/-- „Von 22 bis 6 Uhr“ (§ 9), beide Grenzen eingeschlossen (Modellentscheidung, siehe Kopf). -/
def nachts (u : Uhrzeit) : Bool := Uhrzeit.zwischen (Uhrzeit.um 22 0) (Uhrzeit.um 6 0) u

/-- Die Sperrzeit des § 9: Samstag, Sonntag, gesetzlicher Feiertag oder 22 bis 6 Uhr. -/
def sperrzeit (k : Kalender) (z : Zeitpunkt) : Bool := ruhetag k z.tag || nachts z.uhrzeit

/-- Ergebnis für eine Vollstreckungshandlung zu einer bestimmten Zeit. -/
inductive Vollstreckungszeit where
  /-- Außerhalb der Sperrzeit: ohne weitere Voraussetzung zulässig. -/
  | regulaer
  /-- In der Sperrzeit, zulässig als dringender Fall (Z 1). -/
  | ausnahmeDringend
  /-- In der Sperrzeit, zulässig nach einem erfolglosen Versuch an einem Werktag zur Tageszeit (Z 2). -/
  | ausnahmeNachErfolglosemVersuch
  /-- In der Sperrzeit und ohne Ausnahmegrund: nicht zulässig. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 9 AbgEO. `dringend`: ein dringender Fall (unbestimmter Rechtsbegriff, Parameter). `fruehererVersuch`: Zeitpunkt
    eines früheren, erfolglosen Vollstreckungsversuchs (`none`: es gab keinen). Z 2 verlangt, dass der Versuch an einem
    Werktag zur Tageszeit stattfand, also außerhalb der Sperrzeit. -/
def zulaessig (k : Kalender) (z : Zeitpunkt) (dringend : Bool) (fruehererVersuch : Option Zeitpunkt) :
    Vollstreckungszeit :=
  if sperrzeit k z = false then .regulaer
  else if dringend = true then .ausnahmeDringend
  else match fruehererVersuch with
    | some v => if sperrzeit k v = false then .ausnahmeNachErfolglosemVersuch else .unzulaessig
    | none => .unzulaessig

/-- Beispiele (Kalender 2026/27) mit allen vier Ausgängen. Montag, 7. Dezember 2026, 10:00 Uhr: regulär. Samstag,
    5. Dezember, 10:00 Uhr: ohne Grund unzulässig, dringend zulässig, und nach einem erfolglosen Versuch am Freitag,
    4. Dezember, 14:00 Uhr zulässig. -/
theorem zeit_beispiele :
    let mo : Zeitpunkt := ⟨tagNr 2026 12 7, Uhrzeit.um 10 0⟩
    let sa : Zeitpunkt := ⟨tagNr 2026 12 5, Uhrzeit.um 10 0⟩
    let fr : Zeitpunkt := ⟨tagNr 2026 12 4, Uhrzeit.um 14 0⟩
    zulaessig kalender2026 mo false none = .regulaer ∧
    zulaessig kalender2026 sa false none = .unzulaessig ∧
    zulaessig kalender2026 sa true none = .ausnahmeDringend ∧
    zulaessig kalender2026 sa false (some fr) = .ausnahmeNachErfolglosemVersuch := by
  decide

/-- Grenzen der Sperrzeit am Montag, 7. Dezember 2026: 21:59 Uhr noch nicht, 22:00 Uhr schon; 6:00 Uhr noch (beide
    Grenzen eingeschlossen), 6:01 Uhr nicht mehr. -/
theorem sperrzeit_grenze :
    sperrzeit kalender2026 ⟨tagNr 2026 12 7, Uhrzeit.um 21 59⟩ = false ∧
    sperrzeit kalender2026 ⟨tagNr 2026 12 7, Uhrzeit.um 22 0⟩ = true ∧
    sperrzeit kalender2026 ⟨tagNr 2026 12 7, Uhrzeit.um 6 0⟩ = true ∧
    sperrzeit kalender2026 ⟨tagNr 2026 12 7, Uhrzeit.um 6 1⟩ = false := by
  decide

/-- Feiertag und Karfreitag: Dienstag, 8. Dezember 2026 (Mariä Empfängnis) ist Ruhetag, Freitag, 3. April 2026 (Karfreitag) und
    Donnerstag, 24. Dezember 2026 sind es nicht. -/
theorem ruhetage_beispiele :
    ruhetag kalender2026 (tagNr 2026 12 8) = true ∧ ruhetag kalender2026 (tagNr 2026 4 3) = false ∧
    ruhetag kalender2026 (tagNr 2026 12 24) = false ∧ ruhetag kalender2026 (tagNr 2026 12 6) = true := by
  decide

/-- Befund: Ein früherer Versuch, der selbst in der Sperrzeit lag (hier an einem Samstag), öffnet die Sperrzeit nicht. -/
theorem versuch_in_sperrzeit_hilft_nicht :
    zulaessig kalender2026 ⟨tagNr 2026 12 6, Uhrzeit.um 10 0⟩ false
        (some ⟨tagNr 2026 12 5, Uhrzeit.um 10 0⟩) = .unzulaessig := by
  decide

/-- Befund: Außerhalb der Sperrzeit ist jede Handlung zulässig, wie auch immer Dringlichkeit und Versuch liegen. -/
theorem regulaer_unabhaengig (k : Kalender) (z : Zeitpunkt) (d : Bool) (v : Option Zeitpunkt)
    (h : sperrzeit k z = false) : zulaessig k z d v = .regulaer := by
  simp [zulaessig, h]

/-- Befund: Jede Ausnahme setzt die Sperrzeit voraus: Wer nicht regulär handelt, handelt in der Sperrzeit. -/
theorem ausnahme_nur_in_sperrzeit (k : Kalender) (z : Zeitpunkt) (d : Bool) (v : Option Zeitpunkt)
    (h : zulaessig k z d v ≠ .regulaer) : sperrzeit k z = true := by
  by_cases hs : sperrzeit k z = false
  · exact absurd (regulaer_unabhaengig k z d v hs) h
  · simpa using hs

/-! ## Vollzugsbeschwerde (§ 6a) -/

/-- Letzter Tag der Frist für die Vollzugsbeschwerde: 14 Tage nach der Kenntnis vom Vollstreckungsvollzug (§ 6a Satz 2
    AbgEO, § 108 Abs 1 und 3 BAO über § 1 AbgEO). -/
def vollzugsbeschwerdeEnde (k : Kalender) (kenntnis : Datum) : Tag :=
  BAO.Fristen.fristEnde k (.tage 14) kenntnis

/-- Ist die Vollzugsbeschwerde rechtzeitig eingebracht? `einlangenMassgeblich`: ob das Einlangen bei der
    Vollstreckungsbehörde zählt (sonst zählt die Übergabe zur Post, § 108 Abs 4 BAO). -/
def vollzugsbeschwerdeRechtzeitig (k : Kalender) (kenntnis : Datum) (e : BAO.Fristen.Einbringung)
    (einlangenMassgeblich : Bool) : BAO.Fristen.Rechtzeitig :=
  BAO.Fristen.rechtzeitig (vollzugsbeschwerdeEnde k kenntnis) e einlangenMassgeblich

/-- Grenze (§ 6a Satz 2): Kenntnis am Freitag, 4. Dezember 2026: letzter Tag ist Freitag, der 18. Dezember; an diesem Tag
    zur Post gegeben und eingelangt: rechtzeitig. Am Montag, dem 21. Dezember, eingelangt: verspätet (bei Maßgeblichkeit
    des Einlangens), und zur Post am 19. Dezember (dem 15. Tag): verspätet. -/
theorem vollzugsbeschwerde_grenze :
    vollzugsbeschwerdeEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2026 12 18 ∧
    vollzugsbeschwerdeRechtzeitig kalender2026 ⟨2026, 12, 4⟩
      ⟨tagNr 2026 12 18, some (tagNr 2026 12 18)⟩ true = .rechtzeitig ∧
    vollzugsbeschwerdeRechtzeitig kalender2026 ⟨2026, 12, 4⟩
      ⟨tagNr 2026 12 19, some (tagNr 2026 12 21)⟩ false = .verspaetet ∧
    vollzugsbeschwerdeRechtzeitig kalender2026 ⟨2026, 12, 4⟩
      ⟨tagNr 2026 12 18, some (tagNr 2026 12 21)⟩ false = .rechtzeitig ∧
    vollzugsbeschwerdeRechtzeitig kalender2026 ⟨2026, 12, 4⟩
      ⟨tagNr 2026 12 18, some (tagNr 2026 12 21)⟩ true = .verspaetet ∧
    vollzugsbeschwerdeRechtzeitig kalender2026 ⟨2026, 12, 4⟩
      ⟨tagNr 2026 12 18, none⟩ false = .nichtEingelangt := by
  decide

/-- Verschiebung (§ 108 Abs 3 BAO): Kenntnis am Donnerstag, 10. Dezember 2026: der 24. Dezember ist frei (ebenso der
    25. und 26. Dezember und der Sonntag), die Frist endet am Montag, dem 28. Dezember 2026. -/
theorem vollzugsbeschwerde_verschoben :
    vollzugsbeschwerdeEnde kalender2026 ⟨2026, 12, 10⟩ = tagNr 2026 12 28 := by
  decide

end AustrianLawLean.AbgEO.Vollzug
