import AustrianLawLean.AVG.Fristen

/-!
# Verjährung im Verwaltungsstrafverfahren (§§ 31, 32 VStG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. VStG § 31 (`NOR40205633`), § 32 (`NOR40205634`).
Zu § 49a Abs 6 VStG (Anonymverfügung, keine Verfolgungshandlung) siehe `VStG/Strafverfahren.lean`.

Zitate:
* **§ 31 Abs 1 VStG:** „Die Verfolgung einer Person ist unzulässig, wenn gegen sie binnen einer Frist
  von einem Jahr keine Verfolgungshandlung (§ 32 Abs. 2) vorgenommen worden ist. Diese Frist ist von dem
  Zeitpunkt zu berechnen, an dem die strafbare Tätigkeit abgeschlossen worden ist oder das strafbare
  Verhalten aufgehört hat; ist der zum Tatbestand gehörende Erfolg erst später eingetreten, so läuft die
  Frist erst von diesem Zeitpunkt.“
* **§ 31 Abs 2 VStG:** „Die Strafbarkeit einer Verwaltungsübertretung erlischt durch Verjährung. Die
  Verjährungsfrist beträgt drei Jahre und beginnt in dem in Abs. 1 genannten Zeitpunkt. In die
  Verjährungsfrist werden nicht eingerechnet: 1. die Zeit, während deren nach einer gesetzlichen
  Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann; 2. die Zeit, während deren
  wegen der Tat gegen den Täter ein Strafverfahren bei der Staatsanwaltschaft, beim Gericht oder bei
  einer anderen Verwaltungsbehörde geführt wird; 3. die Zeit, während deren das Verfahren bis zur
  rechtskräftigen Entscheidung einer Vorfrage ausgesetzt ist; 4. die Zeit eines Verfahrens vor dem
  Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen
  Union.“
* **§ 31 Abs 3 VStG:** „Eine Strafe darf nicht mehr vollstreckt werden, wenn seit ihrer rechtskräftigen
  Verhängung drei Jahre vergangen sind. In die Verjährungsfrist werden nicht eingerechnet: 1. die Zeit
  eines Verfahrens vor dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem
  Gerichtshof der Europäischen Union; 2. Zeiten, in denen die Strafvollstreckung unzulässig, ausgesetzt,
  aufgeschoben oder unterbrochen war; 3. Zeiten, in denen sich der Bestrafte im Ausland aufgehalten
  hat.“
* **§ 32 Abs 2 VStG:** „Verfolgungshandlung ist jede von einer Behörde gegen eine bestimmte Person als
  Beschuldigten gerichtete Amtshandlung (Ladung, Vorführungsbefehl, Vernehmung, Ersuchen um Vernehmung,
  Beratung, Strafverfügung u. dgl.), und zwar auch dann, wenn die Behörde zu dieser Amtshandlung nicht
  zuständig war, die Amtshandlung ihr Ziel nicht erreicht oder der Beschuldigte davon keine Kenntnis
  erlangt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "VStG §31" --gericht Vwgh` (1585 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "VStG §31 Abs1" / "VStG §32 Abs2" --gericht Vwgh` (nach „Samstag“, „Feiertag“,
„§ 33 AVG“ durchsucht, am 4. Dezember 2026 mit jeweils bis zu 100 Treffern erneut: in den Rechtssätzen
keine Aussage zu § 33 Abs 2 AVG; gefunden in den Entscheidungstexten, siehe die vier folgenden Erkenntnisse).
* **VwGH Ra 2017/17/0456 (6. 9. 2018, Entscheidungstext; betrifft nicht § 31 VStG, sondern das Außerkrafttreten des Straferkenntnisses nach 15 Monaten, § 43 Abs 1 VwGVG, mit Hemmung von 114 Tagen nach § 86a VfGG; § 43 VwGVG ist nicht modelliert; die Fristrechnung mit § 33 Abs 2 AVG ist dieselbe):**
  „Unter Hinzurechnung des Hemmungszeitraumes von 114 Tagen endete die Frist daher am Samstag, dem
  23. April 2017. Gemäß § 33 Abs. 2 AVG ist jedoch, wenn das Ende der Frist auf einen Samstag fällt, der
  nächste Tag, der kein Samstag, Sonntag oder gesetzlicher Feiertag, Karfreitag oder 24. Dezember ist, als
  letzter Tag der Frist anzusehen. Dies ist im vorliegenden Fall Montag, der 24. April 2017“
  (ECLI:AT:VWGH:2018:RA2017170456.L00).
* **VwGH Ra 2021/17/0092 (15. 9. 2021, Entscheidungstext):** „Die Frist für die Strafbarkeitsverjährung
  endete somit - aufgrund des Fristablaufes am Sonntag, dem 11. April 2021, - am Montag, dem 12. April 2021
  (vgl. zur Berechnung der Fristen VwSlg. 12.570 A/1987; vgl. zur Anwendbarkeit des § 33 Abs. 2 AVG auf die
  Verjährungsfristen des § 31 VStG VwSlg. 9758 A/1979 […])“ (ECLI:AT:VWGH:2021:RA2021170092.L00); ebenso
  VwGH Ro 2022/02/0026 (8. 5. 2025: Fristablauf am Sonntag, Fristende am Montag).
* **VwGH 2007/02/0271 (30. 11. 2007, Entscheidungstext, Frist des Abs 1, damals sechs Monate):** Die erste
  Verfolgungshandlung „hätte im Hinblick auf den Tattag 29. Juli 2004 somit spätestens am 31. Jänner 2005
  erfolgen müssen, weil der 29. Jänner 2005 ein Samstag war (vgl. § 32 Abs. 2 iVm 33 Abs. 2 AVG).“
* **VwGH 94/17/0162 (22. 2. 1999, Entscheidungstext, Verfolgungsverjährung):** „Nach § 32 AVG hätte demnach
  die Frist am 28. August 1993 geendet. Der 28. August 1993 war jedoch ein Samstag, sodaß gemäß § 33 Abs. 2
  AVG die Frist an diesem Tag nicht endete, sondern erst am folgenden Montag, dem 30. August 1993.“
  Dass dies auch bei einem Fristende an einem Feiertag, Karfreitag oder 24. Dezember gilt, folgt aus dem
  Wortlaut des § 33 Abs 2 AVG (Anwendung, keine eigene Aussage der Erkenntnisse).
* **VwGH Ro 2022/02/0026 (Stammrechtssatz Ra 2016/02/0150):** „Gemäß § 31 Abs. 2 VStG […] tritt
  Strafbarkeitsverjährung ein, wenn das Straferkenntnis bzw. das dieses bestätigende Erkenntnis des VwG
  erst nach Ablauf von drei Jahren, gerechnet ab dem in Abs. 1 genannten Zeitpunkt (Tatzeit), erlassen
  wird. Die Frist des § 31 Abs. 2 VStG ist nur dann gewahrt, wenn das Straferkenntnis […] innerhalb der
  dort genannten dreijährigen Frist gegenüber dem Beschuldigten rechtswirksam erlassen wurde […]“
  (ECLI:AT:VWGH:2025:RO2022020026.J01). Als erlassen gilt die Entscheidung des Verwaltungsgerichts,
  wenn sie dem Beschuldigten rechtswirksam zugestellt oder mündlich verkündet wird. Das Modell prüft
  deshalb den Tag der rechtswirksamen Zustellung (`erlassen`) gegen das Ende der drei Jahre.
* **VwGH Ra 2026/17/0013:** Bei einem Dauerdelikt deckt die Bestrafung alle bis zur Zustellung des
  erstinstanzlichen Straferkenntnisses gesetzten Einzeltathandlungen ab; das gilt auch bei einer
  unbekämpft gebliebenen Strafverfügung (ECLI:AT:VWGH:2026:RA2026170013.L02). Dauerdelikte sind nicht
  modelliert (die Tat hat einen Beginn der Frist, den der Aufrufer angibt).

## Spannungen

### Die Hemmung nach § 31 Abs 2 Z 4 VStG bei Abtretung durch den VfGH wird in der Rechtsprechung verschieden gezählt
**Art:** Höchstgericht

**Wortlaut:** § 31 Abs 2 VStG: „In die Verjährungsfrist werden nicht eingerechnet: […] 4. die Zeit eines Verfahrens vor dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen Union.“ (`NOR40205633`).

**Rechtsprechung:** VwGH Ra 2021/17/0092, 15. 9. 2021, Randzahl 20 (Entscheidungstext): Die Zeit eines Verfahrens vor dem VfGH und nach Abtretung vor dem VwGH, „sohin die Zeit vom Einlangen der […] Beschwerde beim Verfassungsgerichtshof am selben Tag bis zur Zustellung des Erkenntnisses des Verwaltungsgerichtshofes […] an das LVwG am 16. März 2020“, wird nicht eingerechnet (365 Tage in einem Stück). Dagegen VwGH Ra 2021/02/0198, 27. 1. 2022 (RIS `JWR_2021020198_20220127L06`): „Bis zur Vorlage der Revision an den VwGH läuft die Verjährung weiter, um ab dem Tag der Vorlage bis zur Zustellung des aufhebenden Erkenntnisses des VwGH an das VwG wieder gehemmt zu sein. Die Zeiten, die nicht in die Verjährungsfrist eingerechnet werden, sind demnach im Falle einer Abtretung für das Verfahren beim Verfassungs- und beim Verwaltungsgerichtshof jeweils getrennt zu berechnen.“

**Stand der Suche (Issue #115, teilweise):** Die Zählung von Ra 2021/17/0092 ist dort nicht begründet: Randzahl 20 übernimmt sie mit „Wie in der Revision zutreffend ausgeführt“ (Entscheidungstext `JWT_2021170092_20210915L00`; Rechtssatz `JWR_2021170092_20210915L03`: „Es wird die Zeit eines Verfahrens vor dem VfGH sowie nach Abtretung der Beschwerde an den VwGH die Zeit des Verfahrens vor dem VwGH gemäß § 31 Abs. 2 Z 4 VStG nicht in die Strafbarkeitsverjährungsfrist eingerechnet“, ohne Aussage zur Zeit zwischen Abtretung und Vorlage). Ra 2021/02/0198 (Entscheidungstext `JWT_2021020198_20220127L00`) begründet die getrennte Zählung mit dem Wortlaut der Z 4 (Randzahl 22: „kann nach dem Wortlaut des § 31 Abs. 2 Z 4 VStG („die Zeit eines Verfahrens vor dem Verwaltungsgerichtshof“) dieser Zeitraum nicht in die Verjährungsfrist eingerechnet werden“) und zitiert Ra 2021/17/0092 nur für Beginn und Ende der Hemmung (Randzahl 17: Zustellung des aufhebenden Erkenntnisses an die belangte Behörde), nicht zur Zählung. Eine ausdrückliche Abkehr von Ra 2021/17/0092 steht in keiner Entscheidung. Spätere Entscheidungen übernehmen den Stammrechtssatz nur im ersten Satz (VwGH Ro 2022/02/0020, 5. 11. 2024, `JWR_2022020020_20241105J01`; Ra 2022/12/0046, 27. 5. 2024; Ra 2022/16/0034, 19. 9. 2023: jeweils „GRS wie Ra 2021/02/0198 E 27. Jänner 2022 RS 6 (hier nur der erste Satz)“); die getrennte Zählung selbst ist damit nur in Ra 2021/02/0198 ausgesprochen. Das Modell entscheidet die Zählweise weiterhin nicht (siehe **Modell**); entschieden ist die Frage nicht.

**Modell:** `pruefe` nimmt die nicht eingerechneten Tage als Eingabe und entscheidet die Zählweise nicht. Wie viel davon abhängt, zeigt `hemmung_tage_entscheiden`: Mit den 405 Tagen von Ra 2021/17/0092 (Praxisfall 1) ist ein Straferkenntnis vom 12. 4. 2021 rechtzeitig, mit 403 Tagen wäre es verjährt. Ob die spätere Zählweise dort weniger Tage ergäbe, hängt am Tag der Vorlage der Revision, den der Text nicht nennt; der Praxisfall setzt die Tage des Gerichts ein und prüft nur die Verschiebung des Fristendes.

## Befunde

* **Ein Jahr für die erste Verfolgungshandlung, drei Jahre für das Straferkenntnis
  (`jahr_und_drei_jahre`):** Wird gegen den Täter binnen eines Jahres keine Verfolgungshandlung gesetzt,
  ist die Verfolgung unzulässig; auch bei rechtzeitiger Verfolgungshandlung erlischt die Strafbarkeit
  nach drei Jahren.
* **Spätere Handlungen retten nichts (`spaetere_handlung_ohne_wirkung`).** Eine Verfolgungshandlung nach
  Ablauf des ersten Jahres ändert nichts.
* **Zeiten nach § 31 Abs 2 verlängern nur die drei Jahre (`hemmung_nur_dritte_frist`):** Ruhen,
  Strafverfahren bei einer anderen Stelle, Vorfrage und Höchstgerichtsverfahren gelten nach dem
  Wortlaut für die „Verjährungsfrist“ des Abs 2 (drei Jahre), nicht für das eine Jahr des Abs 1. Der Satz
  beweist beides: mehr nicht eingerechnete Tage rücken das Ende der drei Jahre nie nach vorn, und der
  Ausgang „Verfolgungsverjährung“ hängt von den eingerechneten Tagen nicht ab (die Jahresfrist hat keinen
  solchen Parameter).
* **Wochenende am Fristende (`fristende_samstag`):** Das eine Jahr ab dem Freitag 4. Dezember 2026 endet
  rechnerisch am Samstag 4. Dezember 2027. **§ 33 Abs 2 AVG verschiebt die Frist auf Montag**, den
  6. Dezember 2027 (VwGH 2007/02/0271, 94/17/0162 zur Verfolgungsverjährung; Ra 2021/17/0092
  zur Strafbarkeitsverjährung; Ra 2017/17/0456 zum Außerkrafttreten nach § 43 VwGVG); die Verfolgungshandlung am Montag ist also rechtzeitig (`fristende_samstag`).
  Die Rechnung ohne Verschiebung (`kalender = none`) bleibt als Vergleich im Modell; mit Verschiebung ist das
  Ende nie früher (`verschiebung_nie_frueher`). Maßgeblich ist `some kalender`.
* **Die Anonymverfügung ist keine Verfolgungshandlung (`anonymverfuegung_unterbricht_nicht`),** die
  Strafverfügung, Ladung und Vernehmung schon. Die Organstrafverfügung (§ 50 VStG) kennt das Modell nicht
  (kein Konstruktor von `Amtshandlung`).

**Annahmen:** Die Zeit der Tat ist ein Datum (Tag der Tat oder später eingetretener Erfolg). Die Nichteinrechnung
nach Abs 2 und 3 wird als Zahl von Tagen eingegeben.

## Nicht modelliert

* Dauerdelikte, Tatzeit bei Unterlassung, Unterbrechung durch „taugliche“ Verfolgungshandlung (eine
  Verfolgungshandlung wirkt nur, wenn sie die Tat ausreichend konkretisiert, § 44a VStG; hier Eingabe),
  Sonderfristen in anderen Gesetzen, Verjährung von Ersatzfreiheitsstrafen.
* Wann ein Verfahren „geführt wird“ (Abs 2 Z 2) oder die Strafvollstreckung unzulässig ist
  (Abs 3 Z 2): Eingabe als Tage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VStG.Verjaehrung

open AustrianLawLean.AVG.Fristen

/-- Die Tat: der Zeitpunkt, von dem an die Fristen laufen (§ 31 Abs 1 Satz 2). -/
structure Tat where
  /-- Tag, an dem die strafbare Tätigkeit abgeschlossen wurde oder das strafbare Verhalten
      aufgehört hat. -/
  abgeschlossen : Datum
  /-- Tag, an dem ein zum Tatbestand gehörender Erfolg erst später eingetreten ist. -/
  erfolgSpaeter : Option Datum := none
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Satz 2 VStG: Beginn der Fristen. Ist der Erfolg erst später eingetreten, läuft die Frist
    erst von diesem Zeitpunkt. -/
def Tat.beginn (t : Tat) : Datum :=
  match t.erfolgSpaeter with
  | some e => e
  | none => t.abgeschlossen

/-- Amtshandlungen der Behörde gegen eine Person (Auswahl). -/
inductive Amtshandlung where
  /-- Ladung als Beschuldigter. -/
  | ladung
  /-- Vernehmung als Beschuldigter (auch Aufforderung zur Rechtfertigung u. dgl.). -/
  | vernehmung
  /-- Strafverfügung (§ 47). -/
  | strafverfuegung
  /-- Anonymverfügung (§ 49a): keine Verfolgungshandlung (§ 49a Abs 6 Satz 1). -/
  | anonymverfuegung
  deriving DecidableEq, Repr

/-- § 32 Abs 2 VStG und § 49a Abs 6 Satz 1 VStG: Eine Amtshandlung ist eine Verfolgungshandlung, wenn sie
    gegen eine bestimmte Person als Beschuldigten gerichtet ist; die Anonymverfügung ist keine. -/
def istVerfolgungshandlung (a : Amtshandlung) (gegenBestimmtenBeschuldigten : Bool) : Bool :=
  gegenBestimmtenBeschuldigten &&
    match a with
    | .anonymverfuegung => false
    | _ => true

/-- § 31 Abs 1 VStG: Letzter Tag der Frist von einem Jahr. `some k`: mit Verschiebung nach § 33 Abs 2 AVG,
    wenn das Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember fällt (so rechnet der
    VwGH, siehe Dateikopf); `kalender = none`: ohne Verschiebung (rein § 32 Abs 2 AVG), nur noch Vergleichswert. -/
def verfolgungsfristEnde (kalender : Option Kalender) (t : Tat) : Tag :=
  match kalender with
  | none => (plusJahre t.beginn 1).toTag
  | some k => verschiebe k maxVerschiebung (plusJahre t.beginn 1).toTag

/-- § 31 Abs 2 VStG: Letzter Tag der Frist von drei Jahren, verlängert um die nicht eingerechneten
    Zeiten (Z 1 bis 4, als Zahl von Tagen). -/
def strafbarkeitsfristEnde (t : Tat) (nichtEingerechnet : Nat) : Tag :=
  (plusJahre t.beginn 3).toTag + nichtEingerechnet

/-- § 31 Abs 2 VStG mit § 33 Abs 2 AVG: Letzter Tag der Dreijahresfrist, wenn das rechnerische Ende auf einen
    Samstag, Sonntag oder freien Tag fällt, am nächsten Tag, der keiner davon ist (VwGH Ra 2021/17/0092,
    Randzahl 21, Entscheidungstext, dazu kein Rechtssatz im RIS; VwSlg 9758 A/1979 zur Anwendbarkeit auf
    § 31 VStG; ebenso VwGH Ro 2022/02/0026). `kalender = none`: ohne
    Verschiebung (`strafbarkeitsfristEnde`). Behoben am 7. Dezember 2026 (Praxisfall 1): `pruefe` verschob
    zuvor nur die Jahresfrist des Abs 1, nicht die Frist des Abs 2. -/
def strafbarkeitsfristEndeKal (kalender : Option Kalender) (t : Tat) (nichtEingerechnet : Nat) : Tag :=
  match kalender with
  | none => strafbarkeitsfristEnde t nichtEingerechnet
  | some k => verschiebe k maxVerschiebung (strafbarkeitsfristEnde t nichtEingerechnet)

/-- § 31 Abs 1 VStG: Wurde binnen der Frist von einem Jahr eine Verfolgungshandlung gesetzt? Die Liste
    enthält die Tage der Verfolgungshandlungen gegen den Beschuldigten. -/
def verfolgungszeitig (kalender : Option Kalender) (t : Tat) (handlungen : List Tag) : Bool :=
  handlungen.any fun h => decide (t.beginn.toTag ≤ h) && decide (h ≤ verfolgungsfristEnde kalender t)

/-- Der Ausgang der Verjährungsprüfung. -/
inductive Ausgang where
  /-- Die Bestrafung ist nicht verjährt. -/
  | nichtVerjaehrt
  /-- Verfolgungsverjährung: binnen eines Jahres keine Verfolgungshandlung (§ 31 Abs 1). -/
  | verfolgungsverjaehrt
  /-- Strafbarkeitsverjährung: das Straferkenntnis wurde erst nach drei Jahren erlassen (§ 31 Abs 2). -/
  | strafbarkeitsverjaehrt
  deriving DecidableEq, Repr

/-- § 31 Abs 1 und 2 VStG: Ist die Bestrafung zulässig? `erlassen` ist der Tag, an dem das
    Straferkenntnis (oder die bestätigende Entscheidung des Verwaltungsgerichts) dem Beschuldigten
    rechtswirksam zugestellt oder verkündet wurde (VwGH Ro 2022/02/0026). -/
def pruefe (kalender : Option Kalender) (t : Tat) (nichtEingerechnet : Nat) (handlungen : List Tag)
    (erlassen : Tag) : Ausgang :=
  if !verfolgungszeitig kalender t handlungen then .verfolgungsverjaehrt
  else if strafbarkeitsfristEndeKal kalender t nichtEingerechnet < erlassen then .strafbarkeitsverjaehrt
  else .nichtVerjaehrt

/-- § 31 Abs 3 VStG: Letzter Tag, an dem eine rechtskräftig verhängte Strafe noch vollstreckt werden darf
    (drei Jahre ab rechtskräftiger Verhängung, verlängert um die nicht eingerechneten Zeiten). -/
def vollstreckungsfristEnde (rechtskraft : Datum) (nichtEingerechnet : Nat) : Tag :=
  (plusJahre rechtskraft 3).toTag + nichtEingerechnet

/-- § 31 Abs 3 VStG: Darf am Tag `heute` noch vollstreckt werden? -/
def vollstreckbar (rechtskraft : Datum) (nichtEingerechnet : Nat) (heute : Tag) : Bool :=
  decide (heute ≤ vollstreckungsfristEnde rechtskraft nichtEingerechnet)

/-- Die Tat vom Freitag 4. Dezember 2026 (Fall 6.3, Verkehrskontrolle). -/
def tat20261204 : Tat := { abgeschlossen := ⟨2026, 12, 4⟩ }

/-- Befund: Ein Jahr für die erste Verfolgungshandlung, drei Jahre für die Erlassung des Straferkenntnisses.
    Strafverfügung am 14. Dezember 2026 (Verfolgungshandlung): Straferkenntnis am 15. April 2027 ist
    zulässig. Erste Handlung erst am 20. Dezember 2027: Verfolgungsverjährung. Straferkenntnis erst am
    10. Dezember 2029, obwohl die Verfolgungshandlung rechtzeitig war: Strafbarkeitsverjährung. -/
theorem jahr_und_drei_jahre :
    pruefe none tat20261204 0 [tagNr 2026 12 14] (tagNr 2027 4 15) = .nichtVerjaehrt ∧
    pruefe none tat20261204 0 [tagNr 2027 12 20] (tagNr 2028 1 15) = .verfolgungsverjaehrt ∧
    pruefe none tat20261204 0 [tagNr 2026 12 14] (tagNr 2029 12 10) = .strafbarkeitsverjaehrt ∧
    pruefe none tat20261204 0 [tagNr 2026 12 14] (tagNr 2029 12 4) = .nichtVerjaehrt ∧
    pruefe none tat20261204 0 [] (tagNr 2027 4 15) = .verfolgungsverjaehrt := by
  decide

/-- Befund: Eine Verfolgungshandlung nach Ablauf des ersten Jahres ändert nichts an der Frage, ob
    rechtzeitig verfolgt wurde. -/
theorem spaetere_handlung_ohne_wirkung (kal : Option Kalender) (t : Tat) (h : Tag) (hs : List Tag)
    (hspaet : verfolgungsfristEnde kal t < h) :
    verfolgungszeitig kal t (h :: hs) = verfolgungszeitig kal t hs := by
  have : ¬ (h ≤ verfolgungsfristEnde kal t) := Nat.not_le.mpr hspaet
  simp [verfolgungszeitig, List.any_cons, this]

/-- Befund: Die nicht eingerechneten Zeiten verlängern nur die drei Jahre: mehr Tage machen die
    Dreijahresfrist nie kürzer, und ob Verfolgungsverjährung (Jahresfrist) eingetreten ist, hängt von den
    nicht eingerechneten Tagen nicht ab. -/
theorem hemmung_nur_dritte_frist (t : Tat) (n m : Nat) (h : n ≤ m) :
    strafbarkeitsfristEnde t n ≤ strafbarkeitsfristEnde t m ∧
    ∀ (kal : Option Kalender) (hs : List Tag) (e : Tag),
      (pruefe kal t n hs e = .verfolgungsverjaehrt ↔ pruefe kal t m hs e = .verfolgungsverjaehrt) := by
  refine ⟨?_, ?_⟩
  · unfold strafbarkeitsfristEnde
    exact Nat.add_le_add_left h _
  · intro kal hs e
    unfold pruefe
    by_cases h1 : verfolgungszeitig kal t hs = true
    · simp only [h1]
      simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      constructor <;> intro hh <;> exfalso <;> revert hh <;> split <;> simp
    · simp [h1]

/-- Befund: Mit Verschiebung nach § 33 Abs 2 AVG ist das Ende der Jahresfrist nie früher als ohne. -/
theorem verschiebung_nie_frueher (k : Kalender) (t : Tat) :
    verfolgungsfristEnde none t ≤ verfolgungsfristEnde (some k) t := by
  simp only [verfolgungsfristEnde]
  exact verschiebe_nie_frueher k maxVerschiebung _

/-- Befund: Das Jahr ab dem Freitag 4. Dezember 2026 endet am Samstag 4. Dezember 2027; nach § 33 Abs 2 AVG
    (so der VwGH, siehe Dateikopf) am Montag 6. Dezember 2027. Eine Verfolgungshandlung am Montag
    6. Dezember 2027 ist also rechtzeitig; ohne die Verschiebung (reine Vergleichsrechnung) wäre sie es nicht. -/
theorem fristende_samstag :
    wtNr (verfolgungsfristEnde none tat20261204) = 5 ∧
    verfolgungsfristEnde none tat20261204 = tagNr 2027 12 4 ∧
    verfolgungsfristEnde (some kalender2026) tat20261204 = tagNr 2027 12 6 ∧
    verfolgungszeitig none tat20261204 [tagNr 2027 12 6] = false ∧
    verfolgungszeitig (some kalender2026) tat20261204 [tagNr 2027 12 6] = true := by
  decide

/-- Befund (Praxisfall 1): Auch die Dreijahresfrist des Abs 2 wird nach § 33 Abs 2 AVG verschoben, nie nach
    vorn; und ein Straferkenntnis, das am ersten Werktag nach einem Sonntag als Fristende zugestellt wird,
    ist nicht verjährt, ohne Verschiebung wäre es das. Tat beendet am 2. 3. 2017, 405 Tage nicht eingerechnet:
    rechnerisches Ende Sonntag 11. 4. 2021. -/
theorem strafbarkeit_verschiebung :
    (∀ (k : Kalender) (t : Tat) (n : Nat),
      strafbarkeitsfristEnde t n ≤ strafbarkeitsfristEndeKal (some k) t n) ∧
    wtNr (strafbarkeitsfristEnde { abgeschlossen := ⟨2017, 3, 2⟩ } 405) = 6 ∧
    pruefe none { abgeschlossen := ⟨2017, 3, 2⟩ } 405 [tagNr 2017 3 20] (tagNr 2021 4 12)
      = .strafbarkeitsverjaehrt ∧
    pruefe (some {}) { abgeschlossen := ⟨2017, 3, 2⟩ } 405 [tagNr 2017 3 20] (tagNr 2021 4 12)
      = .nichtVerjaehrt := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro k t n
    simp only [strafbarkeitsfristEndeKal]
    exact verschiebe_nie_frueher k maxVerschiebung _
  all_goals decide

/-- Befund (Spannung zur Zählung der Hemmung, siehe Dateikopf): Das Ergebnis hängt an der Zahl der nicht
    eingerechneten Tage. Dieselbe Tat (beendet am 2. 3. 2017) und derselbe Erlassungstag (12. 4. 2021): Mit 405 Tagen
    ist das Straferkenntnis rechtzeitig, mit 403 Tagen (Fristende Freitag, 9. 4. 2021) verjährt. -/
theorem hemmung_tage_entscheiden :
    pruefe (some {}) { abgeschlossen := ⟨2017, 3, 2⟩ } 405 [tagNr 2017 3 20] (tagNr 2021 4 12)
      = .nichtVerjaehrt ∧
    wtNr (strafbarkeitsfristEnde { abgeschlossen := ⟨2017, 3, 2⟩ } 403) = 4 ∧
    pruefe (some {}) { abgeschlossen := ⟨2017, 3, 2⟩ } 403 [tagNr 2017 3 20] (tagNr 2021 4 12)
      = .strafbarkeitsverjaehrt := by
  decide

/-- Befund: Die Anonymverfügung unterbricht die Verjährung nicht, die Strafverfügung, Ladung und
    Vernehmung schon (wenn sie gegen eine bestimmte Person als Beschuldigten gerichtet sind). -/
theorem anonymverfuegung_unterbricht_nicht :
    istVerfolgungshandlung .anonymverfuegung true = false ∧
    istVerfolgungshandlung .strafverfuegung true = true ∧
    istVerfolgungshandlung .ladung true = true ∧
    istVerfolgungshandlung .vernehmung true = true ∧
    istVerfolgungshandlung .strafverfuegung false = false := by
  decide

/-- Beispiel für spät eingetretenen Erfolg und die Vollstreckungsverjährung: Die Fristen laufen vom
    späteren Erfolg (30. Juni 2027) an; eine am 15. Mai 2027 rechtskräftig verhängte Strafe darf bis zum
    15. Mai 2030 vollstreckt werden, bei 100 Tagen Höchstgerichtsverfahren bis 23. August 2030. -/
example :
    ({ abgeschlossen := ⟨2026, 12, 4⟩, erfolgSpaeter := some ⟨2027, 6, 30⟩ } : Tat).beginn = ⟨2027, 6, 30⟩ ∧
    vollstreckbar ⟨2027, 5, 15⟩ 0 (tagNr 2030 5 15) = true ∧
    vollstreckbar ⟨2027, 5, 15⟩ 0 (tagNr 2030 5 16) = false ∧
    vollstreckbar ⟨2027, 5, 15⟩ 100 (tagNr 2030 8 23) = true ∧
    vollstreckbar ⟨2027, 5, 15⟩ 100 (tagNr 2030 8 24) = false := by
  decide

end AustrianLawLean.VStG.Verjaehrung
