import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Familienhospiz, Frühkarenz, Pflegekarenz (§§ 47a, 47b, 49a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 47a (`LOO40022567`, seit 1. 8. 2021), § 47b (`LOO40024130`,
seit 1. 8. 2022), § 49a (`LOO40025410`, seit 1. 10. 2024), Abruf vom 26. Dezember 2026. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 47a Abs 1**: „für einen bestimmten, drei Monate nicht übersteigenden Zeitraum“; „wobei die Gesamtdauer der Maßnahmen pro
  Anlassfall sechs Monate nicht überschreiten darf“.
* **§ 47a Abs 3**: „innerhalb von fünf Arbeitstagen, über die Verlängerung innerhalb von zehn Arbeitstagen ab Einlangen des Ansuchens
  zu entscheiden“.
* **§ 47a Abs 4**, Satz 2: „Der bestimmte Zeitraum im Sinn des Abs. 1 erster Satz darf abweichend vom Abs. 1 fünf Monate nicht
  übersteigen; die Gesamtdauer im Sinn des Abs. 1 letzter Satz darf abweichend vom Abs. 1 neun Monate nicht übersteigen.“
* **§ 47b Abs 1**, Satz 1: „im Mindestausmaß von einer Woche bis zum Höchstausmaß von einem Monat zu gewähren“; Abs 3 Satz 1:
  „spätestens zwei Monate vor dem beabsichtigten Antritt zu melden“.
* **§ 49a Abs 1**: „Vertragsbedienstete, deren Dienstverhältnis ununterbrochen drei Monate gedauert hat“; „für die Dauer von mindestens
  einem Monat bis zu drei Monaten“; „Während der Pflegeteilzeit dürfen zehn Wochenstunden nicht unterschritten werden.“
* **§ 49a Abs 3**, letzter Satz: „Die Rückkehr darf frühestens zwei Wochen nach der Meldung des Eintritts der im ersten Satz genannten
  Gründe erfolgen.“

## Geltungsbeginn

Frühere Fassungen, gelesen zum Vergleich: § 47a zum 1. 1. 2019 (ohne Kinder der Lebensgemeinschaft und ohne weitere Therapien), § 47b
zum 1. 1. 2019 (‚Vaterschaftsfrühkarenz‘) und zum 1. 1. 2022 (nur mit gemeinsamem Haushalt), § 49a zum 1. 1. 2022 und zum 1. 1. 2024
(Untersagung anders formuliert). Die Funktionen mit einem Datum geben vor dem Stichtag ihrer Vorschrift (1. 8. 2021, 1. 8. 2022, 1. 10. 2024) `none`; die Rechenhilfen ohne Datum prüfen keinen.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (`ris.py judikatur`): Rechtssätze zu § 47a, § 47b und § 49a (Justiz, Vwgh) kein Treffer.

## Befunde

* **Für schwerst erkrankte Kinder länger:** fünf statt drei Monate je Zeitraum, neun statt sechs insgesamt (`ooe_lvbg_hospiz_grenzen`).
* **Meldung der Frühkarenz:** zwei Monate vor Antritt; bei wichtigen persönlichen Gründen bis eine Woche vorher (`fruehkarenz_meldung`).

## Lesarten

* **Annahme** (§ 47b Abs 2): „im Ausmaß des Abs. 1“ wird auf die Länge (`laenge`) bezogen; ein spätestes Ende nennt der Text nicht,
  `imZeitfenster` antwortet `offen`.
* **Verlängerung** (§ 47b Abs 1 Satz 2): Ob die weiteren vier Wochen über den dritten Lebensmonat hinausgehen dürfen, ist `offen`.
* **Monatsende**: Fehlt der Tag im Zielmonat, ist der letzte Tag dieses Monats selbst der letzte Tag.
* **Monate** in Fristen und Höchstdauern: Tag des Beginns plus Monate, minus ein Tag ist der letzte Tag (`letzterTag`).
* **Vollendung des dritten Lebensmonats** (§ 47b Abs 1): der Tag vor dem entsprechenden Tag drei Monate nach der Geburt.
* **‚zwei Monate vor‘** und **‚eine Woche vor‘** dem Antritt: zurückberechnet, zwischen zwei Lesarten offen (`Fristfunktion.rueckwaerts`).

## Nicht modelliert

* § 47a Abs 2 (Glaubhaftmachung), Abs 3 (die Zählung der Arbeitstage ist Eingabe), Abs 5 bis 8 (Geldzuwendung, Geltung für alle
  vertraglich Bediensteten, Richtlinien), Abs 9 Satz 2 (vorzeitige Beendigung auf Antrag).
* Geltung: vorausgesetzt ist eine Person, für die das Gesetz gilt (§ 2; § 47a Abs 8 erweitert § 47a auf alle vertraglich Bediensteten
  außer § 2 Abs 2 Z 1 und 3); Vertragslehrpersonen wenden den 1. Abschnitt sinngemäß an (§ 61 Abs 2).
* § 49a Abs 1 Satz 3 und 4: die dienst- und besoldungsrechtlichen Wirkungen der Verweise auf § 48a Abs 4 und § 48 Abs 4; modelliert
  sind nur die Unwirksamkeit (`inSperrzeit`, ganzer Zeitraum) und die Abfertigungsbasis (`OoeLVBG.Abfertigung.Bezugsfall`). Fällt nur
  ein Teil der Zeit in eine solche Lage, ist das nicht gerechnet.
-/

-- Modultabelle: §§ 47a, 47b, 49a OÖ LVBG, Familienhospiz, Früh- und Pflegekarenz | `ooe_lvbg_hospiz_grenzen`, `pflegekarenz_voraussetzungen`

namespace AustrianLawLean.OoeLVBG.Familienfreistellung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Die modellierte Fassung des § 47a gilt seit 1. 8. 2021. -/
def stichtagHospiz : Datum := ⟨2021, 8, 1⟩

/-- Die modellierte Fassung des § 47b gilt seit 1. 8. 2022. -/
def stichtagFruehkarenz : Datum := ⟨2022, 8, 1⟩

/-- Die modellierte Fassung des § 49a gilt seit 1. 10. 2024. -/
def stichtagPflege : Datum := ⟨2024, 10, 1⟩

/-- Der letzte Tag eines Zeitraums von `monate` Monaten, der am `beginn` anfängt. -/
def letzterTag (beginn : Datum) (monate : Nat) : Datum :=
  let e := beginn.plusMonate monate
  if e.tag < beginn.tag then e else e.vortag

/-- § 47a: der Anlass. -/
inductive Anlass where
  /-- Abs 1: Sterbebegleitung eines nahen Angehörigen. -/
  | sterbebegleitung
  /-- Abs 4: Betreuung eines schwerst erkrankten Kindes. -/
  | krankesKind
  /-- Abs 4 letzter Satz: weitere medizinisch notwendige Therapie, nachdem die Maßnahme voll ausgeschöpft wurde (höchstens zweimal). -/
  | weitereTherapie
  deriving DecidableEq, Repr

/-- § 47a: die Höchstdauer in Monaten des ersten Zeitraums und insgesamt je Anlassfall. -/
def hoechstdauer : Anlass → Nat × Nat
  | .sterbebegleitung => (3, 6)
  | .krankesKind => (5, 9)
  | .weitereTherapie => (9, 9)

/-- § 47a Abs 1 und 4: Liegt die Dauer einer Maßnahme von `monate` im Rahmen, wenn der Anlassfall schon `bisher` Monate genützt hat? Geprüft
    wird nur die Dauer, nicht Ansuchen, Angehörigeneigenschaft oder Glaubhaftmachung. `verlaengerung` ist falsch beim ersten Zeitraum (dann
    ist `bisher` 0 vorausgesetzt und wird nicht gelesen), `therapienBisher` die schon bezogenen weiteren Therapien. Eine weitere Therapie
    setzt voraus, dass die neun Monate voll ausgeschöpft sind (`bisher`). Null Monate und eine Verlängerung ohne bisherige Zeit liegen
    nicht im Rahmen. `none`: Ansuchen vor dem 1. 8. 2021.
    @key 10000420/p47a/abs1 @key 10000420/p47a/abs4
    @nicht-modelliert 10000420/p47a/abs2: Glaubhaftmachung und Bescheinigung; Beweisfrage, nicht bearbeitet
    @nicht-modelliert 10000420/p47a/abs5: Geldzuwendungen nach Richtlinien; nicht bearbeitet
    @nicht-modelliert 10000420/p47a/abs6: kein Rechtsanspruch auf Geldzuwendungen; nicht bearbeitet
    @nicht-modelliert 10000420/p47a/abs7: Auftrag, Richtlinien zu erlassen
    @nicht-modelliert 10000420/p47a/abs8: erweiterter Personenkreis abweichend von § 2; wer Vertragsbediensteter ist, ist vorausgesetzt -/
def hospizDauerImRahmen (ansuchen : Datum) (anlass : Anlass) (verlaengerung : Bool) (monate bisher therapienBisher : Nat) : Option Bool :=
  if Datum.lt ansuchen stichtagHospiz = true then none
  else
    some (decide (0 < monate) && match anlass with
      | .weitereTherapie => decide (monate ≤ 9 ∧ 9 ≤ bisher ∧ therapienBisher < 2)
      | a =>
        if verlaengerung then decide (0 < bisher ∧ bisher + monate ≤ (hoechstdauer a).2)
        else decide (monate ≤ (hoechstdauer a).1))

/-- § 47a Abs 3: Ist rechtzeitig entschieden worden? `arbeitstage` ab Einlangen. @key 10000420/p47a/abs3 -/
def entscheidungRechtzeitig (verlaengerung : Bool) (arbeitstage : Nat) : Bool :=
  decide (arbeitstage ≤ (if verlaengerung then 10 else 5))

/-- § 47a Abs 9: Ist der Wegfall des Grundes binnen zwei Wochen gemeldet? @key 10000420/p47a/abs9/satz1
    @nicht-modelliert 10000420/p47a/abs9/satz3: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p47a/abs9/satz4: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p47a/abs9/satz5: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm. -/
def wegfallGemeldet (wegfall meldung : Datum) (k : Fristkalender) : Option Wertung :=
  if Datum.lt wegfall stichtagHospiz = true then none
  else some ((Regel.zivilrecht.ende k (wegfall.plusTage 14).toTag).rechtzeitig meldung.toTag)

/-- § 47a Abs 9 Satz 2: Darf der Dienstgeber auf Antrag die vorzeitige Beendigung verfügen (‚kann‘)? `none`: Antrag vor dem 1. 8. 2021.
    @key 10000420/p47a/abs9/satz2 -/
def beendigungAufAntragMoeglich (antragstag : Datum) (antrag : Bool) (dienstlicheInteressen : Wertung) : Option Wertung :=
  if Datum.lt antragstag stichtagHospiz = true then none
  else some (Wertung.und (Wertung.ofBool antrag) (Wertung.nicht dienstlicheInteressen))

/-- § 47b: Das Kind ist geboren oder angenommen. -/
inductive Kind where
  /-- Geburt. -/
  | geburt (tag : Datum)
  /-- Adoption oder unentgeltliche Pflege: Geburtstag des Kindes, Tag der Annahme oder Übernahme, gemeinsamer Haushalt. -/
  | annahme (geboren uebernommen : Datum) (gemeinsamerHaushalt : Bool)
  deriving DecidableEq, Repr

/-- § 47b Abs 1 und 2: Liegt die Frühkarenz von `antritt` bis `ende` im zulässigen Zeitraum? Geburt: ab der Geburt bis zur Vollendung des
    dritten Lebensmonats; beginnt sie bis dahin und endet höchstens vier Wochen später, ist offen, ob die Verlängerung darüber
    hinausgehen darf; ein späterer Antritt ist ausgeschlossen, weil die weiteren Wochen nur eine laufende Frühkarenz verlängern. Am
    zweiten Geburtstag des angenommenen Kindes bleibt es `offen`. Annahme: Kind
    unter zwei Jahren, gemeinsamer Haushalt, frühestens ab der Übernahme; ein spätestes Ende nennt der Text dafür nicht (`offen`).
    `none`: Antritt vor dem 1. 8. 2022. @key 10000420/p47b/abs1/satz1 @key 10000420/p47b/abs2 -/
def imZeitfenster (k : Kind) (antritt ende : Datum) : Option Wertung :=
  if Datum.lt antritt stichtagFruehkarenz = true then none
  else
    some (match k with
      | .geburt g =>
        if Datum.le g antritt = false || Datum.lt ende antritt || Datum.lt (letzterTag g 3) antritt then .nein
        else if Datum.le ende (letzterTag g 3) then .ja
        else if ende.toTag ≤ (letzterTag g 3).toTag + 28 then .offen
        else .nein
      | .annahme g u haushalt =>
        if haushalt && Datum.le u (g.plusJahre 2) && Datum.le u antritt && Datum.le antritt ende then .offen else .nein)

/-- § 47b Abs 1: die Länge der Frühkarenz. Mindestens eine Woche, höchstens ein Monat; darüber hinaus bis zu vier weitere Wochen, wenn
    nicht dienstliche Gründe entgegenstehen. -/
inductive Laenge where
  /-- Kürzer als eine Woche. -/
  | zuKurz
  /-- Im Grundanspruch (bis ein Monat). -/
  | anspruch
  /-- Verlängerung; `ja`, wenn keine dienstlichen Gründe entgegenstehen. -/
  | verlaengerung (gewaehrt : Wertung)
  /-- Über den Monat und vier Wochen hinaus. -/
  | zuLang
  deriving DecidableEq, Repr

/-- § 47b Abs 1: die Einordnung der gewünschten Länge `antritt` bis `ende` (beide Tage eingerechnet).
    @key 10000420/p47b/abs1 -/
def laenge (antritt ende : Datum) (dienstlicheGruende : Wertung) : Option Laenge :=
  if Datum.lt antritt stichtagFruehkarenz = true then none
  else
  let tage := ende.toTag + 1 - antritt.toTag
  let monatEnde := (letzterTag antritt 1).toTag
  some (if tage < 7 then .zuKurz
    else if ende.toTag ≤ monatEnde then .anspruch
    else if ende.toTag ≤ monatEnde + 28 then .verlaengerung (Wertung.nicht dienstlicheGruende)
    else .zuLang)

/-- § 47b Abs 3: Ist die Meldung rechtzeitig (zwei Monate, bei wichtigen persönlichen Gründen bis eine Woche vor dem Antritt)?
    `none`: Antritt vor dem 1. 8. 2022. @key 10000420/p47b/abs3 -/
def meldungRechtzeitig (antritt meldung : Datum) (wichtigeGruende : Wertung) (k : Fristkalender) : Option Wertung :=
  if Datum.lt antritt stichtagFruehkarenz = true then none
  else
    let vorZwei : Datum := (Datum.mk (antritt.jahr - 1) antritt.monat antritt.tag).plusMonate 10
    let regel := (Fristfunktion.rueckwaerts.ende k vorZwei.toTag).rechtzeitig meldung.toTag
    let woche := (Fristfunktion.rueckwaerts.ende k (antritt.toTag - 7)).rechtzeitig meldung.toTag
    some (Wertung.oder regel (Wertung.und wichtigeGruende woche))

/-- § 47b Abs 5: je Person und Kind nur einmal. @key 10000420/p47b/abs5
    @nicht-modelliert 10000420/p47b/abs4: dienst- und besoldungsrechtliche Gleichstellung mit der Karenz nach dem VKG; nicht bearbeitet -/
def nochNichtBezogen (bisher : Nat) : Bool := decide (bisher = 0)

/-- § 49a: die Voraussetzungen eines Ansuchens. -/
structure Pflegeantrag where
  /-- Tag des Antritts. -/
  antritt : Datum
  /-- Ist die gepflegte Person eine nahe Angehörige oder ein naher Angehöriger im Sinn des § 47a? -/
  naherAngehoeriger : Bool
  /-- Wird die Maßnahme zum Zweck der Pflege oder Betreuung beantragt? -/
  zurPflege : Bool
  /-- Fällt die ganze Zeit in ein Beschäftigungsverbot, eine Karenz nach MSchG oder VKG, einen Präsenz- oder Zivildienst (§ 48a
      Abs 4 erster Satz sinngemäß; nur für die Pflegekarenz)? -/
  inSperrzeit : Bool
  /-- Ununterbrochene Dauer des Dienstverhältnisses in Monaten. -/
  dienstMonate : Nat
  /-- Schriftlich angesucht. -/
  schriftlich : Bool
  /-- Pflegegeldstufe des Angehörigen beim Antritt (0, wenn keines gebührt). -/
  stufe : Nat
  /-- Demenziell erkrankt oder minderjährig. -/
  dementOderMinderjaehrig : Bool
  /-- Gewünschte Dauer in Monaten. -/
  monate : Nat
  /-- Wochenstunden bei Pflegeteilzeit; `none` bei Pflegekarenz. -/
  teilzeitStunden : Option Nat
  /-- Schon für diesen Angehörigen in Anspruch genommen. -/
  schonBezogen : Bool
  /-- Pflegegeldstufe bei der früheren Inanspruchnahme. -/
  fruehereStufe : Nat
  /-- Schon einmal neuerlich in Anspruch genommen. -/
  schonErneuert : Bool
  /-- Die andere Maßnahme für dieselbe Person wurde bereits angetreten. -/
  andereAngetreten : Bool
  /-- Stehen wichtige dienstliche Interessen entgegen? -/
  dienstlicheInteressen : Wertung

/-- § 49a Abs 1 und 2: Die förmlichen Voraussetzungen (ohne die Untersagung): Angehörigeneigenschaft, Zweck, Dienstdauer, Schriftform, Pflegegeldstufe (3, bei Demenz
    oder Minderjährigen 1), Dauer ein bis drei Monate, Teilzeit mindestens zehn Stunden, Einmaligkeit mit der Ausnahme der wesentlichen
    Erhöhung, keine Kombination der beiden Maßnahmen. -/
def formellErfuellt (a : Pflegeantrag) : Bool :=
  a.naherAngehoeriger && a.zurPflege && decide (3 ≤ a.dienstMonate) && a.schriftlich && decide ((if a.dementOderMinderjaehrig then 1 else 3) ≤ a.stufe) &&
  decide (1 ≤ a.monate ∧ a.monate ≤ 3) && (match a.teilzeitStunden with | none => true | some s => decide (10 ≤ s)) &&
  (!a.schonBezogen || (decide (a.fruehereStufe < a.stufe) && !a.schonErneuert)) && !a.andereAngetreten

/-- § 49a: Besteht ein Anspruch? Die Untersagung setzt wichtige dienstliche Interessen voraus. Bei der Pflegekarenz (nicht bei der
    Pflegeteilzeit) ist die Genehmigung für die Zeit in einer Sperrzeit unwirksam. `none`: Antritt vor dem 1. 10. 2024.
    @key 10000420/p49a/abs1/satz1-2 @key 10000420/p49a/abs1/satz3 @key 10000420/p49a/abs2
    @nicht-modelliert 10000420/p49a/abs1/satz4: Verweis auf § 48 Abs 4 (Anrechnung eines Karenzurlaubs für das Besoldungsdienstalter); das Besoldungsdienstalter ist nicht Gegenstand dieser Module
    @nicht-modelliert 10000420/p49a/abs1/satz5: Pflicht zur schriftlichen Begründung ohne genannte Rechtsfolge
    @nicht-modelliert 10000420/p49a/abs1/satz6: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm.
    @nicht-modelliert 10000420/p49a/abs1/satz7: Anmerkung des RIS (Novellenangabe), keine Rechtsnorm. -/
def pflegekarenz (a : Pflegeantrag) : Option Wertung :=
  if Datum.lt a.antritt stichtagPflege = true then none
  else if a.inSperrzeit && a.teilzeitStunden.isNone then some .nein
  else some (if formellErfuellt a then Wertung.nicht a.dienstlicheInteressen else .nein)

/-- § 49a Abs 3: Der Grund der vorzeitigen Rückkehr. -/
inductive Rueckkehrgrund where
  /-- Z 1: Aufnahme in stationäre Pflege oder Betreuung. -/
  | stationaer
  /-- Z 2: nicht nur vorübergehende Übernahme durch eine andere Betreuungsperson. -/
  | andereBetreuung
  /-- Z 3: Tod. -/
  | tod
  deriving DecidableEq, Repr

/-- § 49a Abs 3: Ist eine vorzeitige Rückkehr am Tag `rueckkehr` zulässig? Frühestens zwei Wochen nach der Meldung und nur ohne
    entgegenstehende wichtige dienstliche Interessen; die drei Gründe sind gleichwertig. @key 10000420/p49a/abs3 -/
def rueckkehrZulaessig (grund : Option Rueckkehrgrund) (meldung rueckkehr : Datum) (dienstlicheInteressen : Wertung) : Option Wertung :=
  if Datum.lt meldung stichtagPflege = true then none
  else
    some (match grund with
      | none => .nein
      | some _ =>
        if meldung.toTag + 14 ≤ rueckkehr.toTag then Wertung.nicht dienstlicheInteressen else .nein)

/-! ## Sätze -/

/-- § 47a: die Höchstdauern auf beiden Seiten; weitere Therapie nur zweimal; alte Fassung `none`. -/
theorem ooe_lvbg_hospiz_grenzen :
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .sterbebegleitung false 3 0 0 = some true ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .sterbebegleitung false 4 0 0 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .sterbebegleitung true 3 3 0 = some true ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .sterbebegleitung true 4 3 0 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .krankesKind false 5 0 0 = some true ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .krankesKind false 6 0 0 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .krankesKind true 4 5 0 = some true ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .krankesKind true 5 5 0 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .weitereTherapie false 9 9 1 = some true ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .weitereTherapie false 9 9 2 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .weitereTherapie false 10 9 0 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .weitereTherapie false 9 8 0 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .sterbebegleitung false 0 0 0 = some false ∧
    hospizDauerImRahmen ⟨2026, 1, 1⟩ .sterbebegleitung true 1 0 0 = some false ∧
    hospizDauerImRahmen ⟨2021, 7, 31⟩ .sterbebegleitung false 1 0 0 = none := by decide

/-- § 47a Abs 3 und 9: fünf und zehn Arbeitstage; zwei Wochen Meldefrist. -/
theorem hospiz_fristen :
    entscheidungRechtzeitig false 5 = true ∧ entscheidungRechtzeitig false 6 = false ∧ entscheidungRechtzeitig true 10 = true ∧
    entscheidungRechtzeitig true 11 = false ∧
    wegfallGemeldet ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ (argKalender .offen) = some .ja ∧
    wegfallGemeldet ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ (argKalender .offen) = some .nein ∧
    wegfallGemeldet ⟨2021, 7, 31⟩ ⟨2021, 8, 2⟩ (argKalender .offen) = none ∧
    beendigungAufAntragMoeglich ⟨2026, 3, 2⟩ true .nein = some .ja ∧ beendigungAufAntragMoeglich ⟨2026, 3, 2⟩ true .offen = some .offen ∧
    beendigungAufAntragMoeglich ⟨2026, 3, 2⟩ true .ja = some .nein ∧ beendigungAufAntragMoeglich ⟨2026, 3, 2⟩ false .nein = some .nein := by
  decide +kernel

/-- § 47b Abs 1 und 2: Geburt am 1. 6. 2026: Ende 31. 8. ja, bis vier Wochen später offen, danach nein; Annahme nur unter zwei Jahren,
    das Ende offen; Geburt am 30. 11. 2025: Ende am 28. 2. 2026. -/
theorem fruehkarenz_fenster :
    imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ ⟨2026, 8, 31⟩ = some .ja ∧
    imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ ⟨2026, 9, 28⟩ = some .offen ∧
    imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ ⟨2026, 9, 29⟩ = some .nein ∧
    imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 8, 31⟩ ⟨2026, 9, 20⟩ = some .offen ∧
    imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 9, 1⟩ ⟨2026, 9, 20⟩ = some .nein ∧
    imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩ ⟨2026, 8, 1⟩ = some .nein ∧
    imZeitfenster (.geburt ⟨2025, 11, 30⟩) ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩ = some .ja ∧
    imZeitfenster (.annahme ⟨2024, 6, 2⟩ ⟨2026, 6, 1⟩ true) ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .offen ∧
    imZeitfenster (.annahme ⟨2024, 6, 1⟩ ⟨2026, 6, 1⟩ true) ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .offen ∧
    imZeitfenster (.annahme ⟨2024, 5, 31⟩ ⟨2026, 6, 1⟩ true) ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧
    imZeitfenster (.annahme ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ false) ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧
    imZeitfenster (.geburt ⟨2022, 6, 1⟩) ⟨2022, 7, 1⟩ ⟨2022, 7, 31⟩ = none ∧
    imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 6, 20⟩ ⟨2026, 6, 19⟩ = some .nein := by decide +kernel

/-- § 47b Abs 1: sechs Tage zu kurz, sieben bis ein Monat Anspruch, bis vier Wochen mehr Verlängerung. -/
theorem fruehkarenz_laenge :
    laenge ⟨2026, 6, 1⟩ ⟨2026, 6, 6⟩ .nein = some .zuKurz ∧
    laenge ⟨2026, 6, 1⟩ ⟨2026, 6, 7⟩ .nein = some .anspruch ∧
    laenge ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ .nein = some .anspruch ∧
    laenge ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ .nein = some (.verlaengerung .ja) ∧
    laenge ⟨2026, 6, 1⟩ ⟨2026, 7, 28⟩ .offen = some (.verlaengerung .offen) ∧
    laenge ⟨2026, 6, 1⟩ ⟨2026, 7, 29⟩ .nein = some .zuLang ∧
    laenge ⟨2022, 7, 31⟩ ⟨2022, 8, 20⟩ .nein = none := by decide +kernel

/-- § 47b Abs 3 an Monatsenden: zwei Monate vor dem 29. 4. 2027 ist spätestens Ende Februar 2027, vor dem 29. 4. 2028 der 29. 2. 2028. -/
theorem fruehkarenz_meldung_monatsende :
    meldungRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 2, 26⟩ .nein (argKalender .offen) = some .ja ∧
    meldungRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 3, 1⟩ .nein (argKalender .offen) = some .nein ∧
    meldungRechtzeitig ⟨2028, 4, 29⟩ ⟨2028, 2, 29⟩ .nein (argKalender .offen) = some .ja ∧
    meldungRechtzeitig ⟨2028, 4, 29⟩ ⟨2028, 3, 1⟩ .nein (argKalender .offen) = some .nein := by decide +kernel

/-- § 47b Abs 3: Antritt am 15. 7. 2026: zwei Monate davor ist der 15. 5. (Freitag); mit wichtigen Gründen genügt eine Woche. -/
theorem fruehkarenz_meldung :
    meldungRechtzeitig ⟨2026, 7, 15⟩ ⟨2026, 5, 15⟩ .nein (argKalender .offen) = some .ja ∧
    meldungRechtzeitig ⟨2026, 7, 15⟩ ⟨2026, 5, 16⟩ .nein (argKalender .offen) = some .nein ∧
    meldungRechtzeitig ⟨2026, 7, 15⟩ ⟨2026, 7, 8⟩ .ja (argKalender .offen) = some .ja ∧
    meldungRechtzeitig ⟨2026, 7, 15⟩ ⟨2026, 7, 9⟩ .ja (argKalender .offen) = some .nein ∧
    meldungRechtzeitig ⟨2022, 7, 15⟩ ⟨2022, 5, 1⟩ .nein (argKalender .offen) = none ∧
    nochNichtBezogen 0 = true ∧ nochNichtBezogen 1 = false := by decide +kernel

/-- Ein Muster: drei Monate Dienst, Stufe 3, zwei Monate Pflegekarenz. -/
def muster : Pflegeantrag :=
  { antritt := ⟨2026, 1, 1⟩, naherAngehoeriger := true, zurPflege := true, inSperrzeit := false, dienstMonate := 3, schriftlich := true, stufe := 3, dementOderMinderjaehrig := false, monate := 2,
    teilzeitStunden := none, schonBezogen := false, fruehereStufe := 0, schonErneuert := false, andereAngetreten := false,
    dienstlicheInteressen := .nein }

/-- § 49a: jede förmliche Voraussetzung auf beiden Seiten. -/
theorem pflegekarenz_voraussetzungen :
    pflegekarenz muster = some .ja ∧
    pflegekarenz { muster with naherAngehoeriger := false } = some .nein ∧
    pflegekarenz { muster with zurPflege := false } = some .nein ∧
    pflegekarenz { muster with inSperrzeit := true } = some .nein ∧
    pflegekarenz { muster with inSperrzeit := true, teilzeitStunden := some 10 } = some .ja ∧
    pflegekarenz { muster with dienstMonate := 2 } = some .nein ∧
    pflegekarenz { muster with schriftlich := false } = some .nein ∧
    pflegekarenz { muster with stufe := 2 } = some .nein ∧
    pflegekarenz { muster with stufe := 1, dementOderMinderjaehrig := true } = some .ja ∧
    pflegekarenz { muster with stufe := 0, dementOderMinderjaehrig := true } = some .nein ∧
    pflegekarenz { muster with monate := 0 } = some .nein ∧
    pflegekarenz { muster with monate := 4 } = some .nein ∧
    pflegekarenz { muster with teilzeitStunden := some 10 } = some .ja ∧
    pflegekarenz { muster with teilzeitStunden := some 9 } = some .nein ∧
    pflegekarenz { muster with schonBezogen := true, fruehereStufe := 3, stufe := 4 } = some .ja ∧
    pflegekarenz { muster with schonBezogen := true, fruehereStufe := 3, stufe := 3 } = some .nein ∧
    pflegekarenz { muster with schonBezogen := true, fruehereStufe := 3, stufe := 4, schonErneuert := true } = some .nein ∧
    pflegekarenz { muster with andereAngetreten := true } = some .nein ∧
    pflegekarenz { muster with dienstlicheInteressen := .offen } = some .offen ∧
    pflegekarenz { muster with dienstlicheInteressen := .ja } = some .nein ∧
    pflegekarenz { muster with antritt := ⟨2024, 9, 30⟩ } = none := by decide +kernel

/-- § 49a: Ohne die förmlichen Voraussetzungen gibt es nie einen Anspruch, gleich wie die dienstlichen Interessen liegen. -/
theorem formfehler_nein (a : Pflegeantrag) (h : formellErfuellt a = false) (hd : Datum.lt a.antritt stichtagPflege = false) :
    pflegekarenz a = some .nein := by
  unfold pflegekarenz
  rw [hd, h]
  cases a.inSperrzeit && a.teilzeitStunden.isNone <;> rfl

example : pflegekarenz { muster with stufe := 2 } = some .nein := formfehler_nein _ (by decide) (by decide)

/-- § 49a Abs 3: Rückkehr frühestens zwei Wochen nach der Meldung. -/
theorem rueckkehr_grenze :
    rueckkehrZulaessig (some .tod) ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ .nein = some .ja ∧
    rueckkehrZulaessig (some .stationaer) ⟨2026, 3, 1⟩ ⟨2026, 3, 14⟩ .nein = some .nein ∧
    rueckkehrZulaessig (some .andereBetreuung) ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ .offen = some .offen ∧
    rueckkehrZulaessig none ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ .nein = some .nein ∧
    rueckkehrZulaessig (some .tod) ⟨2024, 9, 30⟩ ⟨2024, 11, 1⟩ .nein = none := by decide +kernel

/-! Grenztage und Randwerte -/
example : hospizDauerImRahmen ⟨2021, 8, 1⟩ .weitereTherapie false 1 9 0 = some true := by decide +kernel
example : hospizDauerImRahmen ⟨2026, 1, 1⟩ .sterbebegleitung true 1 1 0 = some true := by decide +kernel
example : beendigungAufAntragMoeglich ⟨2021, 8, 1⟩ true .nein = some .ja := by decide +kernel
example : formellErfuellt { muster with monate := 1 } = true ∧ formellErfuellt { muster with monate := 3 } = true ∧
    formellErfuellt { muster with monate := 0 } = false ∧ formellErfuellt { muster with monate := 4 } = false := by decide +kernel

end AustrianLawLean.OoeLVBG.Familienfreistellung
