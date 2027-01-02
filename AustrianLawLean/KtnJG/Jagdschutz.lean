import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Jagdgesetz 2000: Bestellung der Jagdschutzorgane und Disziplinarverfolgung (§§ 45, 46, 90)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026, abgerufen am 31. Dezember 2026. Kärntner Jagdgesetz 2000,
Gesetzesnummer 20000013. Dokumentnummern: § 45 (`LKT40020197`, seit 18. März 2025), § 46 (`LKT40004220`), § 90 (`LKT40020217`, seit
18. März 2025). Frühere Fassungen: § 45 (`LKT40004219`, bis 28. Februar 2018): Bestellung auf zwei Jahre; § 45 (`LKT40012034`, 1. März 2018
bis 17. März 2025): fünf Jahre, Ende mit dem Pachtverhältnis, kein Fortdauern des Amtes. § 90 (`LKT40009364`, 1. Jänner 2014 bis
17. März 2025): Abs 1 bis 6 wie heute.

## Geltungsbeginn

Die Dauer der Bestellung wird nur für Bestellungen ab dem 1. März 2018 beantwortet, das Fortdauern des Amtes ab dem 18. März 2025, die
Verfolgungsfrist ab Verfolgungshandlungen am 1. Jänner 2014. Davor `none`. Ein Übergangsrecht zu diesen Änderungen der §§ 45 und 90
enthält Anlage 1 nicht.

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 45 Abs 2 Satz 3:** „Die Bestellung hat auf die Dauer von fünf Jahren zu erfolgen; sie gilt als auf jeweils fünf Jahre verlängert, wenn vom
  Jagdausübungsberechtigten nicht innerhalb des drittletzten oder vorletzten Monats vor Ablauf der Bestellungsdauer ein anderer Vorschlag
  gemacht wird.“
* **§ 46:** „Als Jagdschutzorgan darf nur eine eigenberechtigte Person bestellt werden, die […]“
* **§ 90 Abs 1 Satz 1:** „Vergehen der Mitglieder der Kärntner Jägerschaft gegen die Standespflichten, die nicht länger als fünf Jahre vom
  Zeitpunkt der ersten Verfolgungshandlung (Ladung, Vernehmung, Ersuchen um Vernehmung) zurückliegen, werden von einem Disziplinarrat der
  Kärntner Jägerschaft durch Disziplinarstrafen geahndet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. 1. 2027: „JagdG Krnt 2000 §45“ zwei Rechtssätze des VwGH, „§46“ keiner, „§90“ 25 Rechtssätze des VwGH (die ersten zehn
gesichtet) und sieben Entscheidungen des LVwG.
* **VwGH Ra 2015/03/0041** (3. 7. 2015, ECLI:AT:VWGH:2015:RA2015030041.L03, zur zweijährigen Dauer): Das Organ hat ein Recht auf Einhaltung
  der Bestellungsdauer; die Bestellung gilt aber nur als verlängert, wenn kein anderer Vorschlag im genannten Zeitraum erfolgt.
* **VwGH 2003/03/0212** (14. 11. 2006, ECLI:AT:VWGH:2006:2003030212.X01): Die Verjährungsbestimmungen des VStG sind im Disziplinarverfahren
  nicht anzuwenden (§ 90 Abs 8). Folgerung für das Modell (eigene): Es rechnet nur mit der Frist des Abs 1.

## Befunde

* **Das Vorschlagsfenster ist nur im mittleren Monat sicher (`ktnjg_fenster_grenzen`):** „drittletzten oder vorletzten Monat“ lässt sich als
  Zeitraum vor dem Ablauftag oder als Kalendermonate zählen; wo die Zählweisen verschieden antworten, sagt das Modell `offen`.
* **Ein Austritt lässt die Frist ruhen (`pause_verlaengert`):** Zeiten ohne Mitgliedschaft zählen nicht in die fünf Jahre, jedoch höchstens
  zehn Jahre lang.
* **Freie Tage an den Rändern (`ktnjg_fenster_freie_raender`):** Ob ein Rand des Fensters auf einen Werktag rückt, sagt das Gesetz nicht; ein
  Vorschlag unmittelbar daneben ist `offen`.

## Nicht modelliert

* § 45 Abs 1 (Vorschlag), Abs 3 bis 6 (Angelobung, Ausweis, Abzeichen, Vormerk); § 46 lit d im Einzelnen (Prüfungsgesetz); die
  österreichische Staatsbürgerschaft (lit a) ist nach dem Wortlaut verlangt, Unionsrecht ist nicht geprüft.
* § 90 Abs 3 bis 5 und 7, 8 (Organe, Verfahren); die Wahl der Strafe nach Abs 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 46 und 90 Kärntner Jagdgesetz 2000: Bestellung der Jagdschutzorgane (fünf Jahre, Vorschlagsfenster), Disziplinarfrist der Jägerschaft | `ktnjg_fenster_grenzen`, `pause_verlaengert`

namespace AustrianLawLean.KtnJG.Jagdschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## Voraussetzungen (§ 46) -/

/-- Die vorgeschlagene Person. -/
structure Bewerber where
  eigenberechtigt : Bool
  oesterreichischeStaatsbuergerschaft : Bool
  eignungUndVerlaesslichkeit : Wertung
  gueltigeJagdkarte : Bool
  berufsjaegerOderJagdaufseher : Bool
  gewaehrDurchWohnsitzUndBeruf : Wertung

/-- § 46: Erfüllt die Person alle Voraussetzungen?
    @key 20000013/p46 -/
def bestellbar (b : Bewerber) : Wertung :=
  und (ofBool (b.eigenberechtigt && b.oesterreichischeStaatsbuergerschaft && b.gueltigeJagdkarte && b.berufsjaegerOderJagdaufseher))
    (und b.eignungUndVerlaesslichkeit b.gewaehrDurchWohnsitzUndBeruf)

/-- Muster: eine geeignete Person. -/
def musterBewerber : Bewerber :=
  { eigenberechtigt := true, oesterreichischeStaatsbuergerschaft := true, eignungUndVerlaesslichkeit := .ja, gueltigeJagdkarte := true,
    berufsjaegerOderJagdaufseher := true, gewaehrDurchWohnsitzUndBeruf := .ja }

theorem ktnjg_voraussetzungen_einzeln :
    bestellbar musterBewerber = ja ∧ bestellbar { musterBewerber with eigenberechtigt := false } = nein ∧
      bestellbar { musterBewerber with oesterreichischeStaatsbuergerschaft := false } = nein ∧
      bestellbar { musterBewerber with gueltigeJagdkarte := false } = nein ∧
      bestellbar { musterBewerber with berufsjaegerOderJagdaufseher := false } = nein ∧
      bestellbar { musterBewerber with eignungUndVerlaesslichkeit := offen } = offen ∧
      bestellbar { musterBewerber with gewaehrDurchWohnsitzUndBeruf := nein } = nein := by decide

/-- § 45 Abs 2 Satz 2: Darf nicht bestellt werden? Fehlende Voraussetzung nach § 46, nebenberuflich statt des vorgesehenen hauptberuflichen
    Organs, oder der Schutz ist schon ausreichend gewährleistet (Wertung). `nein` heißt nur: dieser Satz hindert nicht.
    @key 20000013/p45/abs2/satz2 -/
def bestellungGehindert (b : Bewerber) (nebenberuflichStattHauptberuflich : Bool) (schutzBereitsGewaehrleistet : Wertung) : Wertung :=
  oder (nicht (bestellbar b)) (oder (ofBool nebenberuflichStattHauptberuflich) schutzBereitsGewaehrleistet)

theorem hindernisse :
    bestellungGehindert musterBewerber false nein = nein ∧ bestellungGehindert musterBewerber true nein = ja ∧
      bestellungGehindert musterBewerber false offen = offen ∧
      bestellungGehindert { musterBewerber with gueltigeJagdkarte := false } false nein = ja := by decide

/-! ## Dauer und Verlängerung (§ 45 Abs 2 Satz 3) -/

/-- Beginn der Fassung mit fünfjähriger Bestellung. -/
def geltungsbeginnFuenfJahre : Datum := ⟨2018, 3, 1⟩

/-- § 45 Abs 2 Satz 3: rechnerischer Ablauf der Bestellungsdauer (fünf Jahre). `none` für Bestellungen vor dem 1. März 2018.
    @key 20000013/p45/abs2/satz3 -/
def ablauf (bestellt : Datum) : Option Datum :=
  if Datum.lt bestellt geltungsbeginnFuenfJahre then none else some (Datum.plusJahre bestellt 5)

/-- Monatszähler für die Zählung in Kalendermonaten. -/
def monatsZahl (d : Datum) : Nat := 12 * d.jahr + d.monat

/-- Fällt `tag` in den drittletzten oder vorletzten Monat vor dem Ablauf `ende`? Drei Zählweisen: Zeiträume vor dem Ablauftag
    (ab drei Monate davor bis vor einem Monat davor), die zwei Kalendermonate vor dem Ablaufmonat, oder der Ablaufmonat als nicht
    mitgezählt (dritter und zweiter Kalendermonat davor). `ja` nach allen, `nein` nach keiner, sonst `offen`. -/
def imFensterRechnerisch (ende tag : Datum) : Wertung :=
  let a := Datum.le ende (Datum.plusMonate tag 3) && Datum.lt (Datum.plusMonate tag 1) ende
  let b := decide (monatsZahl tag + 2 = monatsZahl ende) || decide (monatsZahl tag + 1 = monatsZahl ende)
  let c := decide (monatsZahl tag + 3 = monatsZahl ende) || decide (monatsZahl tag + 2 = monatsZahl ende)
  if a && b && c then ja else if a || b || c then offen else nein

/-- Die freien Tage (§ 33 Abs 2 AVG) unmittelbar vor oder nach `tag`, je nach Schritt `weiter`. -/
def freieNachbarn (weiter : Datum → Datum) (tag : Datum) : List Datum :=
  ([weiter tag, weiter (weiter tag), weiter (weiter (weiter tag)), weiter (weiter (weiter (weiter tag))),
    weiter (weiter (weiter (weiter (weiter tag))))]).takeWhile (fun d => fristendeAvg33 d != d)

/-- Das Fenster samt der offenen Lesart, dass ein Rand auf einem freien Tag auf den nächsten (Ende) oder vorigen (Beginn) Werktag rückt:
    Ein rechnerisches `nein` wird `offen`, wenn ein unmittelbar angrenzender freier Tag nicht sicher außerhalb liegt. -/
def imFenster (ende tag : Datum) : Wertung :=
  match imFensterRechnerisch ende tag with
  | .nein =>
    if (freieNachbarn Datum.vortag tag ++ freieNachbarn Datum.folgetag tag).any (fun d => decide (imFensterRechnerisch ende d ≠ Wertung.nein))
    then offen else nein
  | x => x

/-- Ablauf 15. Jänner 2034: Montag, 2. Jänner 2034 (nach dem freien 31. Dezember) und Freitag, 30. September 2033 (vor dem freien
    1. Oktober) sind `offen`, Dienstag, 3. Jänner und Donnerstag, 29. September `nein`. -/
theorem ktnjg_fenster_freie_raender :
    imFenster ⟨2034, 1, 15⟩ ⟨2034, 1, 2⟩ = offen ∧ imFenster ⟨2034, 1, 15⟩ ⟨2034, 1, 3⟩ = nein ∧
      imFenster ⟨2034, 1, 15⟩ ⟨2033, 9, 30⟩ = offen ∧ imFenster ⟨2034, 1, 15⟩ ⟨2033, 9, 29⟩ = nein := by decide +kernel

/-- Bestellt am 15. Jänner 2027, Ablauf 15. Jänner 2032: November 2031 ist nach jeder Zählung im Fenster; Oktober und Dezember sind offen,
    September 2031 und Jänner 2032 außerhalb. -/
theorem ktnjg_fenster_grenzen :
    ablauf ⟨2027, 1, 15⟩ = some ⟨2032, 1, 15⟩ ∧ imFenster ⟨2032, 1, 15⟩ ⟨2031, 11, 10⟩ = ja ∧
      imFenster ⟨2032, 1, 15⟩ ⟨2031, 10, 20⟩ = offen ∧ imFenster ⟨2032, 1, 15⟩ ⟨2031, 12, 10⟩ = offen ∧
      imFenster ⟨2032, 1, 15⟩ ⟨2031, 9, 30⟩ = nein ∧ imFenster ⟨2032, 1, 15⟩ ⟨2032, 1, 2⟩ = nein := by decide +kernel

/-- § 45 Abs 2 Satz 3: Gilt die Bestellung als um fünf Jahre verlängert? Nur ein anderer Vorschlag im Fenster hindert das; ein Vorschlag
    außerhalb (oder keiner) lässt die Verlängerung eintreten. `none` für Bestellungen vor dem 1. März 2018.
    @key 20000013/p45/abs2/satz3 `bestellt` ist der Beginn des laufenden Fünfjahreszeitraums; spätere Verlängerungen rechnet ein neuer Aufruf mit diesem Beginn. -/
def verlaengert (bestellt : Datum) (andererVorschlag : Option Datum) : Option Wertung :=
  (ablauf bestellt).map (fun ende =>
    match andererVorschlag with
    | none => ja
    | some t => nicht (imFenster ende t))

theorem ktnjg_verlaengerung_beispiele :
    verlaengert ⟨2027, 1, 15⟩ none = some ja ∧ verlaengert ⟨2027, 1, 15⟩ (some ⟨2031, 11, 10⟩) = some nein ∧
      verlaengert ⟨2027, 1, 15⟩ (some ⟨2032, 1, 2⟩) = some ja ∧ verlaengert ⟨2027, 1, 15⟩ (some ⟨2031, 12, 10⟩) = some offen ∧
      verlaengert ⟨2018, 2, 28⟩ none = none := by decide +kernel

/-! ## Ende und Fortdauer (§ 45 Abs 2 Satz 4 bis 6) -/

/-- § 45 Abs 2 Satz 4: Endet die Bestellung vorzeitig? Wechsel des Jagdausübungsberechtigten (bei der Gemeindejagd: Ende des Pachtverhältnisses),
    Verzicht oder Widerruf. `none` vor dem 18. März 2025 (der Satz lautete anders).
    @key 20000013/p45/abs2/satz4 -/
def endetVorzeitig (tag : Datum) (gemeindejagd wechselJagdberechtigter pachtverhaeltnisBeendet verzicht widerruf : Bool) : Option Bool :=
  if Datum.lt tag ⟨2025, 3, 18⟩ then none
  else some ((if gemeindejagd then pachtverhaeltnisBeendet else wechselJagdberechtigter) || verzicht || widerruf)

theorem ktnjg_ende_beispiele :
    endetVorzeitig ⟨2027, 1, 10⟩ true true false false false = some false ∧ endetVorzeitig ⟨2027, 1, 10⟩ true false true false false = some true ∧
      endetVorzeitig ⟨2027, 1, 10⟩ false true false false false = some true ∧
      endetVorzeitig ⟨2027, 1, 10⟩ false false true false false = some false ∧
      endetVorzeitig ⟨2027, 1, 10⟩ false false false true false = some true ∧
      endetVorzeitig ⟨2027, 1, 10⟩ true false false false true = some true ∧
      endetVorzeitig ⟨2025, 3, 17⟩ true false true false false = none := by decide +kernel

/-- § 45 Abs 2 Satz 5: Ist zu widerrufen? Nachträglich ein Umstand, der die Bestellung ausgeschlossen hätte, oder wiederholte
    Gesetzesverletzung.
    @key 20000013/p45/abs2/satz5 -/
def widerrufPflicht (ausschlussUmstand wiederholtVerletzt : Wertung) : Wertung := oder ausschlussUmstand wiederholtVerletzt

theorem ktnjg_widerruf_beispiele : widerrufPflicht nein ja = ja ∧ widerrufPflicht offen nein = offen ∧ widerrufPflicht nein nein = nein := by decide

/-- § 45 Abs 2 Satz 6: Dauert das Amt nach Ende der Bestellung fort? Außer beim Widerruf bis zur rechtskräftigen Bestellung eines neuen Organs.
    `none` vor dem 18. März 2025 (die Fassung davor kannte diesen Satz nicht).
    @key 20000013/p45/abs2/satz6 -/
def amtDauertFort (tag : Datum) (widerrufen nachfolgerRechtskraeftig : Bool) : Option Bool :=
  if Datum.lt tag ⟨2025, 3, 18⟩ then none else some (!widerrufen && !nachfolgerRechtskraeftig)

theorem amt_beispiele :
    amtDauertFort ⟨2027, 1, 10⟩ false false = some true ∧ amtDauertFort ⟨2027, 1, 10⟩ true false = some false ∧
      amtDauertFort ⟨2027, 1, 10⟩ false true = some false ∧ amtDauertFort ⟨2025, 3, 17⟩ false false = none := by decide +kernel

/-! ## Disziplinarverfolgung (§ 90) -/

/-- § 90 Abs 2: Liegt ein Vergehen gegen die Standespflichten vor? Wiederholte oder gröbliche Übertretung jagdrechtlicher Vorschriften,
    Missachtung der Weidgerechtigkeit oder Verletzung von Satzungen und Interessen der Jägerschaft.
    @key 20000013/p90/abs2 -/
def standesvergehen (wiederholtOderGroeblich weidgerechtigkeitMissachtet satzungOderInteressenVerletzt : Wertung) : Wertung :=
  oder wiederholtOderGroeblich (oder weidgerechtigkeitMissachtet satzungOderInteressenVerletzt)

theorem vergehen_beispiele :
    standesvergehen nein ja nein = ja ∧ standesvergehen nein nein nein = nein ∧ standesvergehen offen nein nein = offen := by decide

/-- § 90 Abs 1 Satz 1 und 2: letzter Tag, an dem die erste Verfolgungshandlung gesetzt werden kann: fünf Jahre nach der Tat, verlängert um
    die Tage ohne Mitgliedschaft, höchstens um zehn Jahre. `none` für Taten vor dem Jahr 2000 (die Tagezählung beginnt dort). -/
def verfolgungBis (tat : Datum) (tageOhneMitgliedschaft : Nat) : Option Datum :=
  if Datum.lt tat ⟨2000, 1, 1⟩ then none
  else
    let fuenf := Datum.plusJahre tat 5
    let hoechstens := (Datum.plusJahre tat 15).toTag - fuenf.toTag
    some (Datum.plusTage fuenf (min tageOhneMitgliedschaft hoechstens))

/-- § 90 Abs 1: Kann das Vergehen noch verfolgt werden, wenn die erste Verfolgungshandlung am Tag `verfolgung` gesetzt wird? `ja` bis zum
    letzten Tag. Fällt er auf einen freien Tag, ist der Aufschub bis zum nächsten Werktag offen; ebenso bis zu 40 Tage länger, wenn die Frist
    den Zeitraum vom 22. März bis 30. April 2020 berührt (§ 2 Abs 1 Z 3 COVID-19-VwBG). `none` vor dem 1. Jänner 2014.
    @key 20000013/p90/abs1 -/
def verfolgbar (tat verfolgung : Datum) (tageOhneMitgliedschaft : Nat) : Option Wertung :=
  if Datum.lt verfolgung ⟨2014, 1, 1⟩ then none
  else if Datum.lt verfolgung tat then some offen
  else match verfolgungBis tat tageOhneMitgliedschaft with
  | none => some offen
  | some bis =>
    let covid := Datum.le tat ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ bis
    let spaet := fristendeAvg33 (if covid then Datum.plusTage bis 40 else bis)
    some (if Datum.le verfolgung bis then ja else if Datum.le verfolgung spaet then offen else nein)

/-- Tat am 10. März 2027: bis 10. März 2032 ja, am 11. März nein. -/
theorem ktnjg_fuenf_jahre_grenze :
    verfolgbar ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ 0 = some ja ∧ verfolgbar ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ 0 = some nein ∧
      verfolgbar ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ 0 = some offen ∧ verfolgbar ⟨2008, 1, 1⟩ ⟨2013, 12, 31⟩ 0 = none := by decide +kernel

theorem pause_verlaengert :
    verfolgbar ⟨2027, 3, 10⟩ ⟨2032, 3, 20⟩ 10 = some ja ∧ verfolgbar ⟨2027, 3, 10⟩ ⟨2032, 3, 23⟩ 10 = some nein ∧
      verfolgungBis ⟨2027, 3, 10⟩ 100000 = some ⟨2042, 3, 10⟩ := by decide +kernel

/-- Berührt die Frist das Frühjahr 2020, bleibt sie bis 40 Tage nach dem rechnerischen Ende `offen`. -/
theorem ktnjg_covid_offen :
    verfolgbar ⟨2017, 1, 10⟩ ⟨2022, 2, 1⟩ 0 = some offen ∧ verfolgbar ⟨2017, 1, 10⟩ ⟨2022, 3, 1⟩ 0 = some nein := by decide +kernel

/-! ## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p45/abs1: Inhalt des Vorschlags.
* @nicht-modelliert 20000013/p45/abs2/satz1: Zuständigkeit und Grundlage der Bestellung.
* @nicht-modelliert 20000013/p45/abs2/satz7: Verständigung des bisherigen Organs.
* @nicht-modelliert 20000013/p45/abs2/satz8: Einziehung von Abzeichen und Ausweis.
* @nicht-modelliert 20000013/p45/abs2/satz9: Aufforderung zu neuem Vorschlag.
* @nicht-modelliert 20000013/p45/abs3: Angelobung und Ausweis.
* @nicht-modelliert 20000013/p45/abs4: Inhalt des Abzeichens.
* @nicht-modelliert 20000013/p45/abs5: Tragen und Vorweisen.
* @nicht-modelliert 20000013/p45/abs6: Vormerk.
* @nicht-modelliert 20000013/p90/abs1/satz3: Sitz des Disziplinarrats.
* @nicht-modelliert 20000013/p90/abs3: Disziplinaranwalt.
* @nicht-modelliert 20000013/p90/abs4: Zusammensetzung des Disziplinarrats.
* @nicht-modelliert 20000013/p90/abs5: Verfahrensablauf.
* @nicht-modelliert 20000013/p90/abs6: Wahl der Disziplinarstrafe (Ermessen).
* @nicht-modelliert 20000013/p90/abs7: entfallen.
* @nicht-modelliert 20000013/p90/abs8: Anwendung des AVG.
-/

end AustrianLawLean.KtnJG.Jagdschutz
