import AustrianLawLean.FMedG.Zulaessigkeit

/-!
# Medizinisch unterstützte Fortpflanzung: Beratung und Zustimmung (§§ 7, 8 FMedG)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (Fortpflanzungsmedizingesetz, Gesetzesnummer 10003046); § 8 Abs 1 und Abs 5
lauten gleich in der Fassung am 31. 7. 2018 (Abruf mit `--datum 2018-07-31`), nur Abs 2 weicht ab. FMedG § 7
(`NOR40168494`), § 8 (`NOR40204955`). Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 7 Abs 1 FMedG:** „Der Arzt hat spätestens 14 Tage vor einer medizinisch unterstützten Fortpflanzung die Ehegatten,
  eingetragenen Partner oder Lebensgefährten oder eine dritte Person, der Eizellen entnommen werden, in einer für medizinische
  Laien verständlichen Sprache insbesondere über folgende Umstände aufzuklären und zu beraten: […] Ein allfälliger Verzicht auf
  diese ärztliche Aufklärung ist rechtsunwirksam.“
* **§ 7 Abs 4 FMedG:** „Einer medizinisch unterstützten Fortpflanzung hat eine eingehende Beratung der eingetragenen Partner
  oder Lebensgefährten durch einen Notar über die rechtlichen Folgen der Zustimmung (§ 8) voranzugehen; bei Ehegatten gilt das
  nur dann, wenn der Samen oder die Eizellen einer dritten Person verwendet werden sollen.“
* **§ 8 Abs 1 FMedG:** „Eine medizinisch unterstützte Fortpflanzung darf nur mit Zustimmung der Ehegatten, eingetragenen
  Partner oder Lebensgefährten durchgeführt werden. Die Zustimmung bedarf bei Lebensgefährten oder bei Verwendung des Samens
  oder der Eizellen einer dritten Person der Form eines Notariatsakts.“
* **§ 8 Abs 3 FMedG:** „Die Erklärung hat zu enthalten: 1. die ausdrückliche Zustimmung zur medizinisch unterstützten
  Fortpflanzung; 2. erforderlichenfalls die Zustimmung zur Verwendung des Samens oder der Eizellen einer dritten Person; 3.
  Namen, Geburtstag und -ort, Staatsangehörigkeit und Wohnort der Ehegatten, eingetragenen Partner oder Lebensgefährten sowie
  4. den Zeitraum, in dem die medizinisch unterstützte Fortpflanzung vorgenommen werden darf.“
* **§ 8 Abs 4 Satz 1 FMedG:** „Die Zustimmung zur medizinisch unterstützten Fortpflanzung kann dem Arzt gegenüber von jedem
  Ehegatten, eingetragenen Partner oder Lebensgefährten bis zum Einbringen des Samens, der Eizellen oder der
  entwicklungsfähigen Zellen in den Körper der Frau widerrufen werden.“
* **§ 8 Abs 5 FMedG:** „Die Zustimmung beider Ehegatten, eingetragenen Partner oder Lebensgefährten darf zum Zeitpunkt des
  Einbringens von Samen, Eizellen oder entwicklungsfähigen Zellen in den Körper der Frau nicht älter als zwei Jahre sein.“

## Rechtsprechung

Abfrage (RIS, 12. 12. 2026): `ris.py judikatur "FMedG §8"` (Justiz): kein Treffer; `"FortpflanzungsmedizinG"` (VfGH): die
Rechtssätze zu G14/10 und G16/2013 nennen § 8 Abs 1 nur als Gegenstand des Anlassverfahrens (gerichtliche Protokollierung der
Zustimmung nach der Fassung vor 2011), nicht als Auslegung der heutigen Form.

Abfrage (RIS, 26. 12. 2026): Justiz, Entscheidungstexte, Suchwort ‚FMedG‘: 22 Treffer, alle abgerufen. Keine der gelesenen
Stellen entscheidet, ob die Zustimmung schon beim Beginn oder erst beim Einbringen vorliegen muss. Zu § 8 berühren:

* **OGH 15. 3. 2021, 4 Ob 9/21h** (`ECLI:AT:OGH0002:2022:E131890`), zu einem Embryonentransfer ohne wirksame Zustimmung: Als
  Vater nach § 148 Abs 3 ABGB kann nur der andere Mann festgestellt werden, der in Form eines Notariatsakts zugestimmt hat
  (Umschreibung, Rn 21). § 148 ABGB ist hier nicht modelliert.
* **OGH 29. 9. 2026, 6 Ob 148/26x** (`ECLI:AT:OGH0002:2026:0060OB00148.26X.0929.000`): einstweilige Verfügung auf Herausgabe
  eingelagerter entwicklungsfähiger Zellen; eine konkrete Gefährdung war nicht bescheinigt.
* **OGH 23. 11. 2006, 8 ObA 39/06b**, und **OGH 16. 6. 2008, 8 ObA 27/08s** (Mutterschutz): Im Vorbringen wird § 8 so
  wiedergegeben, dass die Frau ihre Zustimmung bis zum Einbringen widerrufen kann.

## Befunde

* **Notar ja, Notariatsakt nein** (`ep_notar_ohne_notariatsakt`): Eingetragene Partner brauchen nach § 7 Abs 4 immer die
  Beratung durch einen Notar, die Zustimmung aber nur dann in Form eines Notariatsakts, wenn Samen oder Eizellen einer dritten
  Person verwendet werden (§ 8 Abs 1 Satz 2 nennt nur Lebensgefährten und Keimzellen Dritter). Praktisch betrifft das
  eingetragene Partner verschiedenen Geschlechts: Die Erläuterungen zur Regierungsvorlage (445 BlgNR 25. GP, zu § 8) gehen
  noch davon aus, die Zustimmung bedürfe bei eingetragenen Partnern stets der Form eines Notariatsakts, weil immer der
  Samen einer dritten Person verwendet werde (Umschreibung). Lebensgefährten brauchen beides
  immer, Ehegatten beides nur mit Keimzellen Dritter (`form_und_notar_ehe_lebensgemeinschaft`).
* **Zwei Frauen brauchen stets den Notariatsakt** (`zwei_frauen_notariatsakt`): Weil zwei Frauen den Samen einer dritten
  Person verwenden müssen, verlangt § 8 Abs 1 Satz 2 bei ihnen den Notariatsakt, auch in eingetragener Partnerschaft (der Satz setzt `keimzellenDritter`
  als wahr ein; zwei verheiratete Frauen deckt er nicht ab).
* **Vierzehn Tage, beidseitig** (`beratung_frist_grenze`, `beratung_frueher_genuegt`): Eine Beratung genau 14 Tage vor dem
  Beginn genügt, 13 Tage nicht; jede frühere Beratung genügt auch. Das Gesetz sagt „spätestens 14 Tage vor einer medizinisch
  unterstützten Fortpflanzung“; das Modell zählt ganze Kalendertage bis zum Beginn der ersten Methode nach § 1 Abs 2
  (**Lesart** für den Bezugspunkt und die Zählung: kein Wochenend- oder Feiertagsaufschub). Die Erläuterungen (445 BlgNR
  25. GP, zu § 7) nennen die 14 Tage eine „Bedenkfrist“ im Anschluss an die Beratungen.
* **Die ältere Zustimmung zählt** (`aeltere_zustimmung_zaehlt`): § 8 Abs 5 verlangt, dass die Zustimmung „beider“ nicht älter
  als zwei Jahre ist; ist nur die Erklärung eines Partners zu alt, ist das ein Mangel.
* **Zwei Jahre, Schalttag** (`zustimmung_zwei_jahre_grenze`, `zustimmung_schalttag`): Eine Zustimmung vom 15. 3. 2025 trägt
  ein Einbringen bis einschließlich 15. 3. 2027, am 16. 3. 2027 nicht mehr. Eine Zustimmung vom 29. 2. 2024 trägt bis
  28. 2. 2026. Das Ende rechnet das Modell nach § 902 Abs 2 ABGB (`Grundlagen.Datum.plusJahre`, Klemmregel); dass „nicht
  älter als zwei Jahre“ am Jahrestag noch erfüllt ist, ist **Lesart**.
* **Späte Zustimmung ist ein Mangel** (`zustimmung_vor_beginn_grenze`, `lesart_unterschied`): § 8 Abs 1 Satz 1 (die
  Fortpflanzung „darf nur mit Zustimmung … durchgeführt werden“) verlangt die Zustimmung für die ganze Behandlung; dass sie
  deshalb schon beim Beginn vorliegen muss, ist **Lesart**. Am Tag des Beginns genügt sie (die Uhrzeit ist nicht modelliert).
  Der Gegenlesart, dass sie erst beim Einbringen vorliegen muss (§ 8 Abs 5 knüpft an diesen Zeitpunkt), folgt das Modell
  nicht. Die Höchstdauer von zwei Jahren des § 8 Abs 5 gilt daneben (`zustimmungAktuell`). Rechtsprechung zu dieser
  Reihenfolge ist nicht gefunden: RIS-Abfrage „FortpflanzungsmedizinG“ (VfGH, Rechtssätze, 26. 12. 2026) mit zwölf Treffern,
  keiner zum Zeitpunkt der Zustimmung; zu „FMedG“ (Justiz, Entscheidungstexte) siehe oben unter Rechtsprechung.
* **Verzicht ohne Wirkung** (`verzicht_aendert_nichts`): Die Prüfung liest den Verzicht auf die Aufklärung nicht; er ändert das
  Ergebnis nie (§ 7 Abs 1 letzter Satz). Ausgewiesen: Der Satz entfaltet nur die Definition.

## Nicht modelliert

* Inhalt der Aufklärung (§ 7 Abs 1 Z 1 bis 7), psychologische Beratung (§ 7 Abs 2 und 3): nur „erfolgt“ als Tatsache.
* Höchstpersönlichkeit und Entscheidungsfähigkeit (§ 8 Abs 2), Form des Widerrufs und seine Bestätigung (§ 8 Abs 4 Satz 2).
* Der Zeitraum nach § 8 Abs 3 Z 4: Das Modell prüft nur, dass er in der Erklärung steht, nicht, ob das Einbringen in ihn
  fällt.
* Reihenfolge der Tage bei `aufbewahrungZulaessig`, `Spende` und `meldungRechtzeitig` (`IVFFondsG`): Das Modell nimmt die
  Reihenfolge als Tatsache. Für die Zustimmung prüft `maengel` sie gegen den
  Beginn und gegen das Einbringen (siehe Befunde).
* Aufklärung der Eizellspenderin 14 Tage vor der Behandlung (§ 7 Abs 1): nicht modelliert.
* Uhrzeiten (Widerruf am Tag des Einbringens): Das Modell nimmt die Reihenfolge als Tatsache.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 FMedG | `ep_notar_ohne_notariatsakt`, `zwei_frauen_notariatsakt`, `beratung_frist_grenze`, `zustimmung_zwei_jahre_grenze`, `zustimmung_schalttag`, `aeltere_zustimmung_zaehlt`, `zustimmung_vor_beginn_grenze`, `lesart_unterschied`

namespace AustrianLawLean.FMedG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FMedG.Zulaessigkeit (Beziehung Paarung fremdsamen)

/-! ## Beratung (§ 7) -/

/-- § 7 Abs 1: Die ärztliche Beratung liegt spätestens 14 Tage vor der medizinisch unterstützten Fortpflanzung
    (**Lesart**: mindestens 14 Kalendertage bis zum Beginn der ersten Methode nach § 1 Abs 2, über die Tageszählung
    `Grundlagen.Datum.toTag`; sinnvoll für Daten ab 2000). -/
def beratungRechtzeitig (beratung eingriff : Datum) : Bool :=
  decide (Datum.toTag beratung + 14 ≤ Datum.toTag eingriff)

/-- § 7 Abs 4: Eine Beratung durch einen Notar ist nötig bei eingetragenen Partnern und Lebensgefährten immer, bei Ehegatten
    nur mit Keimzellen Dritter. -/
def notarBeratungNoetig (b : Beziehung) (keimzellenDritter : Bool) : Bool :=
  match b with
  | .eingetragenePartnerschaft | .lebensgemeinschaft => true
  | .ehe => keimzellenDritter
  | .keine => false

/-- § 8 Abs 1 Satz 2: Form eines Notariatsakts bei Lebensgefährten oder bei Keimzellen Dritter. -/
def notariatsaktNoetig (b : Beziehung) (keimzellenDritter : Bool) : Bool :=
  b == .lebensgemeinschaft || keimzellenDritter

/-! ## Zustimmung (§ 8) -/

/-- § 8 Abs 5: Die Zustimmung ist beim Einbringen nicht älter als zwei Jahre (Ende nach § 902 Abs 2 ABGB mit Klemmregel;
    **Lesart**: am Jahrestag noch erfüllt). -/
def zustimmungAktuell (zustimmung einbringen : Datum) : Bool :=
  Datum.le einbringen (Datum.plusJahre zustimmung 2)

/-- § 8 Abs 1 Satz 1 („darf nur mit Zustimmung … durchgeführt werden“): Die Zustimmung liegt nicht nach dem Beginn der
    Behandlung, also der ersten Methode nach § 1 Abs 2 (`beginn`). **Lesart**: Das Gesetz sagt nicht ausdrücklich, zu welchem
    Zeitpunkt die Zustimmung vorliegen muss; der Satz verlangt sie für die ganze Behandlung. Gleicher Tag wie der Beginn
    genügt (die Uhrzeit ist nicht modelliert). Die Gegenlesart, dass die Zustimmung erst beim Einbringen vorliegen muss
    (§ 8 Abs 5 knüpft an diesen Zeitpunkt), übernimmt das Modell nicht (`lesart_unterschied`). -/
def zustimmungVorBeginn (zustimmung beginn : Datum) : Bool :=
  Datum.le zustimmung beginn

/-- § 8 Abs 3: die vier Inhalte der Erklärung (Z 2 nur „erforderlichenfalls“, also bei Keimzellen Dritter). -/
structure Erklaerung where
  /-- Z 1: ausdrückliche Zustimmung zur medizinisch unterstützten Fortpflanzung. -/
  ausdruecklicheZustimmung : Bool
  /-- Z 2: Zustimmung zur Verwendung von Samen oder Eizellen einer dritten Person. -/
  zustimmungDritte : Bool
  /-- Z 3: Namen, Geburtstag und -ort, Staatsangehörigkeit, Wohnort. -/
  personalien : Bool
  /-- Z 4: Zeitraum, in dem die Fortpflanzung vorgenommen werden darf. -/
  zeitraum : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 3: Die Erklärung enthält alles, was im Fall nötig ist. -/
def erklaerungVollstaendig (e : Erklaerung) (keimzellenDritter : Bool) : Bool :=
  e.ausdruecklicheZustimmung && (!keimzellenDritter || e.zustimmungDritte) && e.personalien && e.zeitraum

/-- Die Tatsachen des Verfahrens vor dem Einbringen. -/
structure Ablauf where
  beziehung : Beziehung
  keimzellenDritter : Bool
  /-- § 7 Abs 1: Tag der ärztlichen Beratung. -/
  aerztlicheBeratung : Datum
  /-- § 7 Abs 1: Verzicht auf die Aufklärung erklärt (rechtsunwirksam). -/
  verzichtErklaert : Bool
  /-- § 7 Abs 4: Beratung durch einen Notar erfolgt. -/
  notarBeratung : Bool
  /-- § 8 Abs 1 Satz 2: Zustimmung in Form eines Notariatsakts. -/
  notariatsakt : Bool
  /-- Tag der Zustimmungserklärung des einen Partners (§ 8 Abs 5: „Die Zustimmung beider“). -/
  zustimmungErster : Datum
  /-- Tag der Zustimmungserklärung des anderen Partners. -/
  zustimmungZweiter : Datum
  /-- § 8 Abs 3: Inhalt der Erklärung. -/
  erklaerung : Erklaerung
  /-- § 8 Abs 4: Ein Partner hat vor dem Einbringen widerrufen. -/
  widerrufen : Bool
  /-- § 7 Abs 1: Beginn der medizinisch unterstützten Fortpflanzung, die erste Methode nach § 1 Abs 2 (bei der
      In-vitro-Fertilisation die Vereinigung außerhalb des Körpers, bei der Insemination das Einbringen). Dass dieser Tag
      der Bezugspunkt der 14 Tage ist (und nicht das Einbringen oder die Entnahme), ist **Lesart**. -/
  beginn : Datum
  /-- § 8 Abs 4 und 5: Tag des Einbringens in den Körper der Frau. -/
  einbringen : Datum
  deriving DecidableEq, Repr

/-- Was im Verfahren fehlt. -/
inductive Mangel where
  /-- § 7 Abs 1: Beratung nicht spätestens 14 Tage vorher. -/
  | beratungZuSpaet
  /-- § 7 Abs 4: Beratung durch einen Notar fehlt. -/
  | notarBeratungFehlt
  /-- § 8 Abs 1 Satz 2: Notariatsakt fehlt. -/
  | formFehlt
  /-- § 8 Abs 3: Inhalt unvollständig. -/
  | inhaltFehlt
  /-- § 8 Abs 5: Die Zustimmung eines Partners ist älter als zwei Jahre. -/
  | zustimmungZuAlt
  /-- § 8 Abs 1 Satz 1 (**Lesart**, siehe `zustimmungVorBeginn`): Die Zustimmung eines Partners ist nach dem Beginn der
      Behandlung datiert, oder nach dem Einbringen, falls `beginn` später als `einbringen` angegeben ist (dann unter
      beiden Lesarten ein Mangel). -/
  | zustimmungNachBeginn
  /-- § 8 Abs 4: Zustimmung widerrufen. -/
  | widerrufen
  deriving DecidableEq, Repr

/-- Der späteste Tag der Zustimmung: der Beginn der Behandlung; ist er nach dem Einbringen angegeben (der Sache nach nicht
    möglich), das Einbringen. -/
def spaetestens (a : Ablauf) : Datum := if Datum.le a.beginn a.einbringen then a.beginn else a.einbringen

/-- §§ 7, 8: die Liste der Mängel in den modellierten Punkten (leer heißt: keiner dieser Mängel; der Verzicht auf die
    Aufklärung wird nicht gelesen, § 7 Abs 1 letzter Satz). -/
def maengel (a : Ablauf) : List Mangel :=
  (if beratungRechtzeitig a.aerztlicheBeratung a.beginn then [] else [.beratungZuSpaet]) ++
  (if notarBeratungNoetig a.beziehung a.keimzellenDritter && !a.notarBeratung then [.notarBeratungFehlt] else []) ++
  (if notariatsaktNoetig a.beziehung a.keimzellenDritter && !a.notariatsakt then [.formFehlt] else []) ++
  (if erklaerungVollstaendig a.erklaerung a.keimzellenDritter then [] else [.inhaltFehlt]) ++
  (if zustimmungAktuell a.zustimmungErster a.einbringen && zustimmungAktuell a.zustimmungZweiter a.einbringen then []
    else [.zustimmungZuAlt]) ++
  (if zustimmungVorBeginn a.zustimmungErster (spaetestens a) && zustimmungVorBeginn a.zustimmungZweiter (spaetestens a)
    then [] else [.zustimmungNachBeginn]) ++
  (if a.widerrufen then [.widerrufen] else [])

/-! ## Sätze -/

/-- **Satz (§ 7 Abs 4 gegen § 8 Abs 1):** Eingetragene Partner ohne Keimzellen Dritter brauchen die Beratung durch einen Notar,
    aber keinen Notariatsakt. -/
theorem ep_notar_ohne_notariatsakt :
    notarBeratungNoetig .eingetragenePartnerschaft false = true ∧
    notariatsaktNoetig .eingetragenePartnerschaft false = false := by
  decide

/-- **Satz:** Lebensgefährten brauchen Notar und Notariatsakt immer; Ehegatten beides genau dann, wenn Keimzellen Dritter
    verwendet werden. -/
theorem form_und_notar_ehe_lebensgemeinschaft (k : Bool) :
    notarBeratungNoetig .lebensgemeinschaft k = true ∧ notariatsaktNoetig .lebensgemeinschaft k = true ∧
    notarBeratungNoetig .ehe k = k ∧ notariatsaktNoetig .ehe k = k := by
  cases k <;> decide

/-- **Satz (zwei Frauen):** Ist für zwei Frauen der Samen eines Dritten nach § 3 Abs 2 zulässig (eingetragene Partnerschaft
    oder Lebensgemeinschaft) und wird er daher verwendet, braucht die Zustimmung stets die Form eines Notariatsakts und es
    braucht stets die Beratung durch einen Notar. Teilweise ausgewiesen: Der Notariatsakt folgt schon aus den Keimzellen
    Dritter, die Notarberatung aus der Beziehung. -/
theorem zwei_frauen_notariatsakt (b : Beziehung) (s : Bool)
    (h : fremdsamen b .zweiFrauen s = .zulaessig) :
    notariatsaktNoetig b true = true ∧ notarBeratungNoetig b true = true := by
  cases b <;> simp_all [fremdsamen, notariatsaktNoetig, notarBeratungNoetig]

/-- **Satz (Frist des § 7 Abs 1, beidseitig):** Beratung am 1. 3. 2027: Eingriff am 15. 3. 2027 (14 Tage später) genügt, am
    14. 3. 2027 (13 Tage) nicht. -/
theorem beratung_frist_grenze :
    beratungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧
    beratungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ = false := by
  decide

/-- **Satz (frühere Beratung genügt, alle Daten):** Liegt eine Beratung rechtzeitig, liegt jede frühere (nach der Tageszählung)
    auch rechtzeitig. -/
theorem beratung_frueher_genuegt (b b' e : Datum) (hb : Datum.toTag b' ≤ Datum.toTag b)
    (h : beratungRechtzeitig b e = true) : beratungRechtzeitig b' e = true := by
  simp only [beratungRechtzeitig, decide_eq_true_eq] at h ⊢
  omega

/-- **Satz (zwei Jahre, beidseitig):** Zustimmung am 15. 3. 2025: Einbringen am 15. 3. 2027 noch, am 16. 3. 2027 nicht mehr. -/
theorem zustimmung_zwei_jahre_grenze :
    zustimmungAktuell ⟨2025, 3, 15⟩ ⟨2027, 3, 15⟩ = true ∧
    zustimmungAktuell ⟨2025, 3, 15⟩ ⟨2027, 3, 16⟩ = false := by
  decide

/-- **Satz (Schalttag):** Zustimmung am 29. 2. 2024: Das Ende fällt auf den 28. 2. 2026 (§ 902 Abs 2 ABGB, der Tag fehlt im
    letzten Monat); der 1. 3. 2026 ist zu spät. -/
theorem zustimmung_schalttag :
    zustimmungAktuell ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = true ∧
    zustimmungAktuell ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = false := by
  decide

/-- **Satz (Verzicht unbeachtlich, § 7 Abs 1 letzter Satz):** Ausgewiesen: `maengel` liest das Feld nicht. -/
theorem verzicht_aendert_nichts (a : Ablauf) (v : Bool) : maengel { a with verzichtErklaert := v } = maengel a := rfl

/-- **Satz (Widerruf schlägt alles):** Ein Widerruf vor dem Einbringen ist stets ein Mangel, wie vollständig das übrige
    Verfahren auch ist. -/
theorem widerruf_stets_mangel (a : Ablauf) (h : a.widerrufen = true) : Mangel.widerrufen ∈ maengel a := by
  simp [maengel, h]

/-- Musterablauf: Ehe, Keimzellen Dritter, alles rechtzeitig und in Form. -/
def muster : Ablauf where
  beziehung := .ehe
  keimzellenDritter := true
  aerztlicheBeratung := ⟨2027, 3, 1⟩
  verzichtErklaert := false
  notarBeratung := true
  notariatsakt := true
  zustimmungErster := ⟨2027, 2, 1⟩
  zustimmungZweiter := ⟨2027, 2, 3⟩
  erklaerung := { ausdruecklicheZustimmung := true, zustimmungDritte := true, personalien := true, zeitraum := true }
  widerrufen := false
  beginn := ⟨2027, 3, 18⟩
  einbringen := ⟨2027, 3, 20⟩

/-- Nicht-Leerheit: der Musterablauf hat keinen Mangel; jeder Mangel wird an einer Abwandlung erreicht. -/
theorem maengel_beispiele :
    maengel muster = [] ∧
    maengel { muster with aerztlicheBeratung := ⟨2027, 3, 5⟩ } = [.beratungZuSpaet] ∧
    maengel { muster with aerztlicheBeratung := ⟨2027, 3, 4⟩ } = [] ∧
    maengel { muster with notarBeratung := false } = [.notarBeratungFehlt] ∧
    maengel { muster with notariatsakt := false } = [.formFehlt] ∧
    maengel { muster with erklaerung := { muster.erklaerung with zustimmungDritte := false } } = [.inhaltFehlt] ∧
    maengel { muster with erklaerung := { muster.erklaerung with ausdruecklicheZustimmung := false } } = [.inhaltFehlt] ∧
    maengel { muster with erklaerung := { muster.erklaerung with personalien := false } } = [.inhaltFehlt] ∧
    maengel { muster with erklaerung := { muster.erklaerung with zeitraum := false } } = [.inhaltFehlt] ∧
    maengel { muster with zustimmungErster := ⟨2025, 3, 19⟩ } = [.zustimmungZuAlt] ∧
    maengel { muster with zustimmungZweiter := ⟨2025, 3, 19⟩ } = [.zustimmungZuAlt] ∧
    maengel { muster with widerrufen := true } = [.widerrufen] ∧
    maengel { muster with keimzellenDritter := false, notarBeratung := false, notariatsakt := false,
                          erklaerung := { muster.erklaerung with zustimmungDritte := false } } = [] := by
  decide

/-- **Satz (Zustimmung beider, § 8 Abs 5):** Maßgeblich ist jede der beiden Erklärungen, also die ältere: Erklärungen vom
    1. 3. 2025 und 1. 3. 2026, Einbringen am 1. 6. 2027: Die jüngere wäre noch aktuell, die ältere nicht; das ist ein Mangel. -/
theorem aeltere_zustimmung_zaehlt :
    zustimmungAktuell ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ = true ∧
    Mangel.zustimmungZuAlt ∈ maengel { muster with
      zustimmungErster := ⟨2025, 3, 1⟩, zustimmungZweiter := ⟨2026, 3, 1⟩, aerztlicheBeratung := ⟨2027, 5, 1⟩,
      beginn := ⟨2027, 5, 30⟩, einbringen := ⟨2027, 6, 1⟩ } := by
  decide

/-- **Satz (Zustimmung am Tag des Beginns, beidseitig):** Eine Zustimmung am Tag des Beginns genügt, eine am folgenden Tag
    nicht (**Lesart**, siehe `zustimmungVorBeginn`). -/
theorem zustimmung_vor_beginn_grenze :
    zustimmungVorBeginn ⟨2027, 3, 18⟩ ⟨2027, 3, 18⟩ = true ∧
    zustimmungVorBeginn ⟨2027, 3, 19⟩ ⟨2027, 3, 18⟩ = false := by
  decide

/-- **Ausweis (Reihenfolge):** `maengel` nennt `zustimmungNachBeginn` genau dann, wenn eine der beiden Zustimmungen nach dem
    Tag `spaetestens` liegt. Der Satz entfaltet die Definition von `maengel`. -/
theorem nach_beginn_mangel_gdw (a : Ablauf) :
    Mangel.zustimmungNachBeginn ∈ maengel a ↔
      (zustimmungVorBeginn a.zustimmungErster (spaetestens a) = false ∨
        zustimmungVorBeginn a.zustimmungZweiter (spaetestens a) = false) := by
  unfold maengel
  cases h1 : zustimmungVorBeginn a.zustimmungErster (spaetestens a) <;>
    cases h2 : zustimmungVorBeginn a.zustimmungZweiter (spaetestens a) <;>
    split <;> split <;> split <;> split <;> split <;> split <;> simp_all

/-- **Satz (Lesart gegen Gegenlesart):** Zustimmung am 19. 3. 2027, Beginn am 18. 3., Einbringen am 20. 3.: Das Modell nennt
    den Mangel, obwohl die Zustimmung beim Einbringen schon vorliegt. -/
theorem lesart_unterschied :
    maengel { muster with zustimmungZweiter := ⟨2027, 3, 19⟩ } = [.zustimmungNachBeginn] ∧
    Datum.le ⟨2027, 3, 19⟩ muster.einbringen = true := by
  decide

/-- Zustimmung nach dem Einbringen bleibt ein Mangel, auch wenn der Beginn später angegeben ist. -/
example : maengel { muster with beginn := ⟨2027, 3, 25⟩, zustimmungZweiter := ⟨2027, 3, 22⟩ } = [.zustimmungNachBeginn] := by
  decide

/-! ## Anwendungen der allgemeinen Sätze auf Beispieldaten -/

/-- Nicht-Leerheit: Zustimmung des zweiten Partners am 19. 3. 2027, einen Tag nach dem Beginn (18. 3.), ist der einzige Mangel
    des Musterablaufs; am Tag des Beginns ist es keiner. -/
example : maengel { muster with zustimmungZweiter := ⟨2027, 3, 19⟩ } = [.zustimmungNachBeginn] ∧
    maengel { muster with zustimmungZweiter := ⟨2027, 3, 18⟩ } = [] := by
  decide

/-- `zwei_frauen_notariatsakt`: zwei Frauen in Lebensgemeinschaft. -/
example : notariatsaktNoetig .lebensgemeinschaft true = true ∧ notarBeratungNoetig .lebensgemeinschaft true = true :=
  zwei_frauen_notariatsakt .lebensgemeinschaft false rfl

/-- `beratung_frueher_genuegt`: Genügt eine Beratung am 1. 3. 2027 für einen Eingriff am 15. 3. 2027, genügt auch eine am
    10. 2. 2027. -/
example : beratungRechtzeitig ⟨2027, 2, 10⟩ ⟨2027, 3, 15⟩ = true :=
  beratung_frueher_genuegt ⟨2027, 3, 1⟩ _ _ (by decide) (by decide)

/-- `widerruf_stets_mangel` und `verzicht_aendert_nichts` am Musterablauf. -/
example : Mangel.widerrufen ∈ maengel { muster with widerrufen := true } ∧
    maengel { muster with verzichtErklaert := true } = maengel muster :=
  ⟨widerruf_stets_mangel _ rfl, verzicht_aendert_nichts muster true⟩

end AustrianLawLean.FMedG.Verfahren
