import AustrianLawLean.EisbG.Verhalten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verhalten im Bahnbereich und Kameras am Bahnübergang (§§ 46 bis 47c, 50 EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027, CC BY 4.0. § 46 (`NOR40079004`), § 47 (`NOR40228485`), § 47a (`NOR40079006`), § 47b (`NOR40079007`), § 47c (`NOR40079008`), § 50 (`NOR40263680`).

* **In den Anlagen** ist störendes Verhalten verboten (§ 46), betreten darf man nur bestimmte Stellen, mit Erlaubniskarte oder als berechtigtes Organ (§ 47).
* **Haftung** (§ 47 Abs 4): Wer ohne Erlaubniskarte betreten darf und verunglückt, hat Ansprüche gegen das Eisenbahnunternehmen nur bei unerlaubtem Vorsatz oder grober Fahrlässigkeit.
* **Kameras** am Bahnübergang (§ 50) nur für drei Übertretungen: Rotlicht, Höchstgeschwindigkeit (punktuell gemessen) und „Halt“.

Zitate:
* **§ 46 EisbG** (Satz 2): „Insbesondere ist verboten, Eisenbahnanlagen, eisenbahntechnische Einrichtungen und Schienenfahrzeuge zu beschädigen, zu besteigen oder zu verunreinigen, unbefugt Gegenstände auf die Fahrbahn zu legen, sonstige Fahrthindernisse anzubringen, Weichen umzustellen, Fahrleitungsschalter zu betätigen, Alarm zu erregen oder Signale zu geben.“
* **§ 47 Abs 4 EisbG** (Satz 2): „Eisenbahnbedienstete eines Eisenbahnunternehmens haften ~ unbeschadet der Rückgriffsansprüche des Eisenbahnunternehmens ~ für den von ihnen verursachten Schaden nur dann, wenn sie ihn vorsätzlich herbeigeführt haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N`. Treffer: § 46 VwGH 1; § 47 Justiz 1; § 47a VwGH 10, Justiz 2; § 47b VwGH 2; § 47c keine; § 50 VwGH 3 (alle VfGH 0).
* **OGH RS0130136** (9 Ob 59/14p): § 47 Abs 1 schützt das Infrastrukturunternehmen vor Schäden durch unbefugtes Betreten. **OGH RS0143804** (9 Ob 22/26i): Die Nutzungsbedingungen nach § 47a sind ein privatrechtlicher Akt und vor den ordentlichen Gerichten überprüfbar.
  **OGH RS0129710** (5 Ob 30/14v): Vor 1941 ersessene Rechte an nicht-öffentlichen Übergängen bleiben; danach gibt es keine Ersitzung mehr.
* **VwGH Ra 2019/03/0038, Ro 2023/03/0027** (§ 47a): Die Bedingungen legt das Unternehmen fest, nicht die Behörde; nicht-öffentliche Übergänge liegen an nicht-öffentlichen Wegen. **Ra 2019/03/0035:** Feststellungsinteresse.
* **VwGH Ro 2022/03/0039** (§§ 46, 47b): § 46 richtet sich an alle, § 47b an die Bahnbenützenden; § 47b Abs 1 beschränkt sich nicht auf unmittelbare Beeinträchtigungen.
* **Nicht übernommen:** die übrigen VwGH-Rechtssätze zu § 47a (Zuständigkeit) und die 3 zu § 50 (1277/79, 1952/76, 0419/62: Eisenbahnnebenbetriebe nach altem § 50).

## Spannungen

* **„Unbefugt“ in § 46 Satz 2:** Das Wort steht vor den Gegenständen auf der Fahrbahn; ob es auch die folgenden Handlungen (Weichen, Fahrleitungsschalter, Alarm, Signale) beschränkt, sagt der Satz nicht eindeutig. Bei befugtem Handeln gibt das Modell deshalb offen.

## Annahmen

* § 47 Abs 4 wird auf die Personen gelesen, die ohne Erlaubniskarte berechtigt sind (Satz 1), auch Satz 2 (Haftung der Bediensteten nur bei Vorsatz); für alle anderen regelt Abs 4 nichts.
* § 50 gilt in der Fassung BGBl I 115/2024 (Abs 1 bis 3) erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14).

## Nicht modelliert

* @nicht-modelliert 10011302/p47c/t1: Verordnungsermächtigung, das Verhalten näher zu bestimmen.
* Das Verhalten an Eisenbahnkreuzungen (§ 49 Abs 3 mit EisbKrV) steht in `EisbG/Verhalten.lean`, die Strafen in `EisbG/Strafen.lean`, die Haftung nach anderen Gesetzen (EKHG, ABGB) außerhalb.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46 bis 47c, 50 EisbG: störendes Verhalten, Betreten und Haftung gegenüber Berechtigten, nicht-öffentliche Übergänge, Bahnbenützende, Kameras | `eisbg_organe_nur_dienstlich`, `eisbg_kamera_nur_drei_zwecke`

namespace AustrianLawLean.EisbG.Bahnbereich

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open EisbG.Verhalten (betretenGestattet)

/-! ## Störendes Verhalten (§ 46) -/

/-- Die in Satz 2 genannten Handlungen und sonstiges Verhalten. -/
inductive Handlung where
  /-- Beschädigen, Besteigen oder Verunreinigen von Anlagen, Einrichtungen oder Fahrzeugen. -/
  | beschaedigenBesteigenVerunreinigen
  /-- Gegenstände auf die Fahrbahn legen, sonstige Fahrthindernisse anbringen, Weichen umstellen, Fahrleitungsschalter betätigen, Alarm erregen oder Signale geben; `unbefugt` kommt von außen. -/
  | eingriffInDenBetrieb (unbefugt : Bool)
  /-- Anderes Verhalten; Wertung, ob es den Betrieb oder Verkehr stört. -/
  | sonstiges (stoert : Wertung)
  deriving DecidableEq, Repr

/-- Ergebnis zu § 46. -/
inductive Verhaltensergebnis where
  /-- § 46 verbietet es. -/
  | verboten
  /-- § 46 verbietet es nicht (außerhalb der Anlagen oder nicht störend). -/
  | nichtVonParagraf46
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 46: Störendes Verhalten innerhalb der Eisenbahnanlagen ist verboten.
    * @key 10011302/p46/t1/satz1
    * @key 10011302/p46/t1/satz2 -/
def stoerendesVerhalten (innerhalbDerAnlagen : Bool) : Handlung → Verhaltensergebnis
  | h =>
    if !innerhalbDerAnlagen then .nichtVonParagraf46
    else match h with
      | .beschaedigenBesteigenVerunreinigen => .verboten
      | .eingriffInDenBetrieb unbefugt => if unbefugt then .verboten else .offen
      | .sonstiges stoert => match stoert with
        | .ja => .verboten
        | .nein => .nichtVonParagraf46
        | .offen => .offen

example : stoerendesVerhalten true .beschaedigenBesteigenVerunreinigen = .verboten ∧ stoerendesVerhalten true (.eingriffInDenBetrieb true) = .verboten ∧
    stoerendesVerhalten true (.eingriffInDenBetrieb false) = .offen ∧ stoerendesVerhalten false .beschaedigenBesteigenVerunreinigen = .nichtVonParagraf46 ∧
    stoerendesVerhalten true (.sonstiges .ja) = .verboten ∧ stoerendesVerhalten true (.sonstiges .nein) = .nichtVonParagraf46 ∧
    stoerendesVerhalten true (.sonstiges .offen) = .offen := by decide

/-! ## Betreten (§ 47 Abs 1 bis 3, 5) -/

/-- § 47 Abs 2 Satz 1: Wer zur Ausübung seiner Dienstobliegenheiten ohne Erlaubniskarte betreten darf. -/
inductive Organ where
  | gericht
  | verwaltungsbehoerde
  | volksanwaltschaft
  | oeffentlicherSicherheitsdienst
  | finanzpolizei
  | bundesheer
  /-- Keine dieser Stellen. -/
  | keines
  deriving DecidableEq, Repr

/-- § 47 Abs 2: Darf die Person die Anlage ohne Erlaubniskarte betreten? Die Organe der genannten Stellen, wenn und solange es zur Ausübung ihrer Dienstobliegenheiten erforderlich ist (Satz 1), und wer unter eine von der Behörde im öffentlichen Interesse festgesetzte Ausnahme fällt (Satz 2).
    * @key 10011302/p47/abs2/satz1
    * @key 10011302/p47/abs2/satz2 -/
def ohneKarteBerechtigt (organ : Organ) (dienstlichErforderlich behoerdlicheAusnahme : Bool) : Bool :=
  behoerdlicheAusnahme || (organ != .keines && dienstlichErforderlich)

/-- **Organe nur solange es der Dienst verlangt.** -/
theorem eisbg_organe_nur_dienstlich (o : Organ) : ohneKarteBerechtigt o false false = false := by
  cases o <;> decide

example : ohneKarteBerechtigt .gericht true false = true ∧ ohneKarteBerechtigt .verwaltungsbehoerde true false = true ∧ ohneKarteBerechtigt .volksanwaltschaft true false = true ∧
    ohneKarteBerechtigt .oeffentlicherSicherheitsdienst true false = true ∧ ohneKarteBerechtigt .finanzpolizei true false = true ∧
    ohneKarteBerechtigt .bundesheer true false = true ∧ ohneKarteBerechtigt .keines true false = false ∧ ohneKarteBerechtigt .keines false true = true := by decide

/-- § 47 Abs 1, 2 und 5: Steht § 47 dem Betreten nicht entgegen? Im Verkehrsraum einer öffentlichen Straße gilt er nicht (Abs 5), an bestimmten Stellen und mit Erlaubniskarte ist es gestattet (Abs 1), Organe und Ausnahmen nach Abs 2.
    * @key 10011302/p47/abs1
    * @key 10011302/p47/abs5 -/
def betreten (imStrassenVerkehrsraum bestimmteStelle erlaubniskarte ohneKarteBerechtigt : Bool) : Bool :=
  betretenGestattet imStrassenVerkehrsraum bestimmteStelle erlaubniskarte || ohneKarteBerechtigt

example : betreten false false false false = false ∧ betreten false false false true = true ∧ betreten false true false false = true ∧ betreten true false false false = true := by decide

/-- § 47 Abs 3: Wer ohne Erlaubniskarte betreten darf, muss sich durch Dienstlegitimation oder Bescheinigung der Dienststelle ausweisen. `true`: Er muss sich noch ausweisen. Im Verkehrsraum einer öffentlichen Straße gilt das nicht (Abs 5).
    * @key 10011302/p47/abs3 -/
def ausweisungspflicht (ohneKarteBerechtigt imStrassenVerkehrsraum ausgewiesen : Bool) : Bool := ohneKarteBerechtigt && !imStrassenVerkehrsraum && !ausgewiesen

example : ausweisungspflicht true false false = true ∧ ausweisungspflicht true false true = false ∧ ausweisungspflicht false false false = false ∧ ausweisungspflicht true true false = false := by decide

/-! ## Haftung gegenüber den ohne Karte Berechtigten (§ 47 Abs 4) -/

/-- Verschulden bei der unerlaubten Handlung oder Unterlassung. -/
inductive Verschulden where
  | vorsatz
  | grobeFahrlaessigkeit
  /-- Leichte Fahrlässigkeit oder keines. -/
  | geringer
  deriving DecidableEq, Repr

/-- Ergebnis der Haftungsfrage. -/
inductive Haftung where
  /-- § 47 Abs 4 lässt den Anspruch nicht zu. -/
  | ausgeschlossen
  /-- Abs 4 steht nicht entgegen; die übrigen Voraussetzungen (Schaden, Zurechnung, Höhe) richten sich nach anderem Recht. -/
  | nichtAusgeschlossen
  /-- Abs 4 betrifft den Fall nicht (keine Person, die ohne Karte berechtigt ist, oder Anlage im Straßenraum nach Abs 5). -/
  | nichtNachAbs4
  deriving DecidableEq, Repr

/-- § 47 Abs 4 Satz 1: Anspruch gegen das Eisenbahnunternehmen nur, wenn der Unfall aus einer unerlaubten vorsätzlichen oder grob fahrlässigen Handlung oder Unterlassung des Unternehmens oder eines Bediensteten folgt.
    * @key 10011302/p47/abs4/satz1 -/
def haftungUnternehmen (ohneKarteBerechtigt imStrassenVerkehrsraum unerlaubt : Bool) (v : Verschulden) : Haftung :=
  if !ohneKarteBerechtigt || imStrassenVerkehrsraum then .nichtNachAbs4
  else if unerlaubt && (v == .vorsatz || v == .grobeFahrlaessigkeit) then .nichtAusgeschlossen
  else .ausgeschlossen

/-- § 47 Abs 4 Satz 2: Der Eisenbahnbedienstete haftet den Personen nur bei Vorsatz (Rückgriff des Unternehmens bleibt unberührt).
    * @key 10011302/p47/abs4/satz2 -/
def haftungBediensteter (ohneKarteBerechtigt imStrassenVerkehrsraum : Bool) (v : Verschulden) : Haftung :=
  if !ohneKarteBerechtigt || imStrassenVerkehrsraum then .nichtNachAbs4
  else if v == .vorsatz then .nichtAusgeschlossen
  else .ausgeschlossen

example : haftungUnternehmen true false true .grobeFahrlaessigkeit = .nichtAusgeschlossen ∧ haftungUnternehmen true false true .vorsatz = .nichtAusgeschlossen ∧
    haftungUnternehmen true false true .geringer = .ausgeschlossen ∧ haftungUnternehmen true false false .vorsatz = .ausgeschlossen ∧
    haftungUnternehmen false false true .vorsatz = .nichtNachAbs4 ∧ haftungUnternehmen true true true .vorsatz = .nichtNachAbs4 ∧
    haftungBediensteter true false .vorsatz = .nichtAusgeschlossen ∧ haftungBediensteter true false .grobeFahrlaessigkeit = .ausgeschlossen ∧
    haftungBediensteter false false .vorsatz = .nichtNachAbs4 ∧ haftungBediensteter true true .vorsatz = .nichtNachAbs4 := by decide

/-! ## Nicht-öffentliche Eisenbahnübergänge (§ 47a) -/

/-- Ergebnis zur Benützung. -/
inductive Uebergangsbenuetzung where
  | erlaubt
  | verboten
  /-- Bedingungen nicht eingehalten, aber dem Wegeberechtigten nicht bekannt gemacht: § 47a sagt nicht, was dann gilt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 47a: Nur Berechtigte und nur unter den vom Unternehmen aus Sicherheitsgründen vorgeschriebenen Bedingungen.
    * @key 10011302/p47a/t1 -/
def nichtOeffentlicherUebergang (berechtigt bedingungenEingehalten wegeberechtigtemBekannt : Bool) : Uebergangsbenuetzung :=
  if !berechtigt then .verboten
  else if bedingungenEingehalten then .erlaubt
  else if wegeberechtigtemBekannt then .verboten
  else .offen

example : nichtOeffentlicherUebergang true true false = .erlaubt ∧ nichtOeffentlicherUebergang false true true = .verboten ∧
    nichtOeffentlicherUebergang true false true = .verboten ∧ nichtOeffentlicherUebergang true false false = .offen := by decide

/-! ## Bahnbenützende (§ 47b) -/

/-- Was ein Bahnbenützender tut. -/
inductive Benuetzung where
  /-- Folgt einer dienstlichen Anordnung eines Aufsichtsorgans nicht (Abs 1). -/
  | anordnungNichtBefolgt
  /-- Steigt an anderer Stelle oder auf der anderen Seite als der bestimmten ein oder aus (Abs 2). -/
  | einAusAnFalscherStelle
  /-- Während das Fahrzeug fährt: Außentüren öffnen, Trittbretter betreten, auf offenen ungesicherten Plattformen verweilen, ein- oder aussteigen (Abs 3). -/
  | waehrendDerFahrt
  /-- Gegenstände aus dem Fahrzeug werfen (Abs 4). -/
  | gegenstaendeWerfen
  /-- Verhalten, das Sicherheit, Ordnung oder Rücksicht verletzt (Abs 1, Wertung). -/
  | verletztSicherheitOderRuecksicht (verletzt : Wertung)
  deriving DecidableEq, Repr

/-- § 47b: Ist das Verhalten eines Bahnbenützenden verboten?
    * @key 10011302/p47b/abs1
    * @key 10011302/p47b/abs2
    * @key 10011302/p47b/abs3
    * @key 10011302/p47b/abs4 -/
def benuetzungVerboten : Benuetzung → Wertung
  | .anordnungNichtBefolgt => .ja
  | .einAusAnFalscherStelle => .ja
  | .waehrendDerFahrt => .ja
  | .gegenstaendeWerfen => .ja
  | .verletztSicherheitOderRuecksicht w => w

example : benuetzungVerboten .anordnungNichtBefolgt = .ja ∧ benuetzungVerboten .einAusAnFalscherStelle = .ja ∧ benuetzungVerboten .waehrendDerFahrt = .ja ∧
    benuetzungVerboten .gegenstaendeWerfen = .ja ∧ benuetzungVerboten (.verletztSicherheitOderRuecksicht .nein) = .nein := by decide

/-! ## Bildverarbeitende technische Einrichtungen (§ 50) -/

/-- Wofür die Einrichtung dient. -/
inductive Zweck where
  /-- Z 1: Missachtung eines Rotlichtzeichens einer Sicherungsanlage. -/
  | rotlicht
  /-- Z 2: Überschreitung einer ziffernmäßig festgesetzten Höchstgeschwindigkeit. -/
  | tempo
  /-- Z 3: Missachtung des Vorschriftszeichens „Halt“. -/
  | halt
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wer die Einrichtung verwendet. -/
inductive Anwender where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  | andere
  deriving DecidableEq, Repr

/-- § 50 Abs 1: Darf diese Behörde die Einrichtung für diesen Zweck am schienengleichen Eisenbahnübergang verwenden? `lpdGebiet`: Der Übergang liegt in einer Gemeinde, für die die Landespolizeidirektion Sicherheitsbehörde erster Instanz ist; dort darf nur sie, sonst nur die Bezirksverwaltungsbehörde. `verordnungsverstoss`: Es geht um die Feststellung eines Verstoßes gegen eine Verordnung nach § 49 Abs 3 durch Verkehrsteilnehmer; `punktmessung`: bei Z 2 wird die Geschwindigkeit an einem Punkt gemessen; `stellenAnhaltenFest`: bei Z 3 wird festgestellt, ob angehalten wurde. `false` heißt: § 50 Abs 1 erlaubt es nicht; andere Rechtsgrundlagen sind nicht geprüft.
    * @key 10011302/p50/abs1/satz1
    * @key 10011302/p50/abs1/z1
    * @key 10011302/p50/abs1/z2
    * @key 10011302/p50/abs1/z3
    * @key 10011302/p50/abs1/s1/satz1
    * @key 10011302/p50/abs1/s1/satz2 -/
def kameraErlaubt (a : Anwender) (lpdGebiet anUebergang verordnungsverstoss : Bool) (z : Zweck) (punktmessung stellenAnhaltenFest : Bool) : Bool :=
  (match a with
   | .bezirksverwaltungsbehoerde => !lpdGebiet
   | .landespolizeidirektion => lpdGebiet
   | .andere => false) && anUebergang && verordnungsverstoss &&
    (match z with
     | .rotlicht => true
     | .tempo => punktmessung
     | .halt => stellenAnhaltenFest
     | .anderes => false)

/-- **Kameras nur für drei Übertretungen:** Für andere Zwecke gibt § 50 nichts her, und Tempo nur mit punktueller Messung. -/
theorem eisbg_kamera_nur_drei_zwecke (a : Anwender) (g u v p s : Bool) : kameraErlaubt a g u v .anderes p s = false := by
  simp [kameraErlaubt]

example : kameraErlaubt .bezirksverwaltungsbehoerde false true true .rotlicht false false = true ∧ kameraErlaubt .landespolizeidirektion true true true .tempo true false = true ∧
    kameraErlaubt .bezirksverwaltungsbehoerde false true true .tempo false false = false ∧ kameraErlaubt .bezirksverwaltungsbehoerde false true true .halt false true = true ∧
    kameraErlaubt .bezirksverwaltungsbehoerde false true true .halt false false = false ∧ kameraErlaubt .andere false true true .rotlicht false false = false ∧
    kameraErlaubt .bezirksverwaltungsbehoerde false false true .rotlicht false false = false ∧ kameraErlaubt .bezirksverwaltungsbehoerde false true false .rotlicht false false = false ∧
    kameraErlaubt .bezirksverwaltungsbehoerde true true true .rotlicht false false = false ∧ kameraErlaubt .landespolizeidirektion false true true .rotlicht false false = false := by decide

/-- § 50 Abs 2 Satz 1: Daten, die zur Identifizierung geeignet sind, dürfen nur bei einer festgestellten Übertretung ermittelt werden.
    * @key 10011302/p50/abs2/satz1 -/
def datenErmittlungZulaessig (uebertretungFestgestellt : Bool) (z : Zweck) : Bool := uebertretungFestgestellt && z != .anderes

/-- Was mit den Daten einer erfassten Person geschieht. -/
inductive Personendaten where
  /-- Nichts zu veranlassen: Die Person wurde nicht erfasst. -/
  | nichtErfasst
  /-- Verwaltungsübertretung begangen: Die Daten sind nach Abs 3 zu verwenden. -/
  | betroffen
  /-- Unbeteiligte: ohne unnötigen Verzug nicht rückführbar unkenntlich machen. -/
  | unkenntlichMachen
  deriving DecidableEq, Repr

/-- § 50 Abs 2 Satz 2: Personen, die keine Verwaltungsübertretung begangen haben und deren bildgebende Erfassung technisch nicht auszuschließen ist.
    * @key 10011302/p50/abs2/satz2 -/
def personendaten (erfasst uebertretungBegangen : Bool) : Personendaten :=
  if !erfasst then .nichtErfasst
  else if uebertretungBegangen then .betroffen
  else .unkenntlichMachen

/-- § 50 Abs 3: Verwendung ausschließlich zur Identifizierung und nur für das Verwaltungsstrafverfahren wegen einer der drei Übertretungen.
    * @key 10011302/p50/abs3 -/
def datenVerwendungZulaessig (zurIdentifizierung fuerVerwaltungsstrafverfahren : Bool) (z : Zweck) : Bool :=
  zurIdentifizierung && fuerVerwaltungsstrafverfahren && z != .anderes

example : datenErmittlungZulaessig true .rotlicht = true ∧ datenErmittlungZulaessig false .rotlicht = false ∧ datenErmittlungZulaessig true .anderes = false ∧
    personendaten true false = .unkenntlichMachen ∧ personendaten true true = .betroffen ∧ personendaten false true = .nichtErfasst ∧ datenVerwendungZulaessig true true .halt = true ∧
    datenVerwendungZulaessig false true .halt = false ∧ datenVerwendungZulaessig true false .tempo = false ∧ datenVerwendungZulaessig true true .anderes = false := by decide

/-- § 50 Abs 4: Ob ein zum Bau und Betrieb berechtigtes Eisenbahnunternehmen eine Einrichtung einzubauen hat, entscheidet die Behörde im Einzelfall (Satz 1); ist sie eingerichtet, ist sie den Behörden zugänglich zu machen (Satz 2), und die Träger der Straßenbaulast dulden die Anbringung auf Straßengrund kostenlos (Satz 3).
    * @key 10011302/p50/abs4/satz1
    * @key 10011302/p50/abs4/satz2
    * @key 10011302/p50/abs4/satz3 -/
structure Kamerapflichten where
  /-- Das Eisenbahnunternehmen hat sie einzurichten. -/
  einrichten : Bool
  /-- Sie ist den Behörden zugänglich zu machen. -/
  zugaenglich : Bool
  /-- Der Träger der Straßenbaulast duldet die Anbringung auf Straßengrund kostenlos. -/
  duldung : Bool
  deriving DecidableEq, Repr

/-- Die Pflichten nach § 50 Abs 4. -/
def kamerapflichten (behoerdeAngeordnet berechtigtesUnternehmen eingerichtet aufStrassengrund : Bool) : Kamerapflichten :=
  ⟨behoerdeAngeordnet && berechtigtesUnternehmen, eingerichtet, aufStrassengrund⟩

example : kamerapflichten true true true true = ⟨true, true, true⟩ ∧ kamerapflichten true false false false = ⟨false, false, false⟩ ∧
    kamerapflichten false true false true = ⟨false, false, true⟩ := by decide

end AustrianLawLean.EisbG.Bahnbereich
