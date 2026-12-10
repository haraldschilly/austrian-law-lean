import AustrianLawLean.SchOG.Schulstufen
import AustrianLawLean.SchOG.Mindestzahlen

/-!
# Klassenschülerzahl und Mindestzahlen: Wer legt sie fest, und was galt bis 31. August 2018? (§§ 8a, 14, 21h, 33, 43, 51, 57, 71 SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer 10009265):
§ 8a (`NOR40212149`), § 14 (`NOR40197664`), § 21h (`NOR40212159`), § 33 (`NOR40197672`), § 43 (`NOR40228131`), § 51
(`NOR40197673`), § 57 (`NOR40244968`), § 71 (`NOR40244970`). Zum Vergleich die Fassung vom 31. August 2018 (historisch):
§ 14 (`NOR40197617`), § 33 (`NOR40197643`), § 43 (`NOR40150855`), § 51 (`NOR40197651`). Diese Zahlen standen in § 14 und § 33 seit
9. August 2008 und in § 43 seit 1. September 2008 (RIS, Fassungen vom 8./9. 8. und 31. 8./1. 9. 2008; davor „darf 30 nicht übersteigen“, in
§ 43 ohne Unterschied von Unter- und Oberstufe); § 51 hatte 30 und 20 schon vorher. Die Zahlen der Fassungen vom 1. 1. 2009 bis 1. 1. 2017,
vom 15. 9. 2017 und vom 31. 8. 2018 sind gleich (Stichtage gelesen, nicht jede Zwischenfassung).

Zitate (geltende Fassung):
* **§ 14 Satz 1 SchOG:** „Die Zahl der Schülerinnen und Schüler in einer Volksschulklasse ist vom Schulleiter oder von der
  Schulleiterin unter Bedachtnahme auf die Erfordernisse der Pädagogik und der Sicherheit, auf den Förderbedarf der
  Schülerinnen und Schüler, auf die räumlichen Möglichkeiten und auf die mögliche Belastung der Lehrpersonen sowie nach
  Maßgabe der der Schule gemäß § 8a Abs. 3 zugeteilten Lehrpersonalressourcen festzulegen.“ Im Wesentlichen gleich lautet der Satz (mit der jeweiligen
  Schulart statt „Volksschulklasse“) in § 21h (Mittelschule), § 33 (Polytechnische Schule), § 43 Abs 1 (AHS), § 51 (Berufsschule), § 57
  (berufsbildende mittlere Schule) und § 71 (berufsbildende höhere Schule), jeweils mit „§ 8a Abs. 2 ist anzuwenden.“; in § 43 Abs 1, § 57 und
  § 71 steht zusätzlich die Zahl der ein Modul besuchenden Studierenden an Sonderformen mit modularer Unterrichtsorganisation.
* **§ 8a Abs 2 Satz 1 SchOG:** „Die Festlegungen gemäß Abs. 1 sind unter Bedachtnahme auf allfällige allenfalls notwendige
  Änderungen auf Grund des § 8h Abs. 2 dem Schulforum oder dem Schulgemeinschaftsausschuss oder bei Schulclustern dem
  Schulclusterbeirat spätestens sechs Wochen vor dem Ende des Unterrichtsjahres, das dem betreffenden Schuljahr vorangeht, zur
  Kenntnis zu bringen.“
* **§ 8a Abs 2 Satz 3 SchOG:** „Kann ein Einvernehmen nicht hergestellt werden, so kann das Schulforum bzw. der
  Schulgemeinschaftsausschuss bzw. der Schulclusterbeirat mit einer Anwesenheit und einer Mehrheit von zumindest zwei Dritteln
  der stimmberechtigten Mitglieder die Entscheidung des Schulleiters oder der Schulleiterin bis spätestens vier Wochen vor dem
  Ende des dem betreffenden Schuljahr vorangehenden Unterrichtsjahres der Bildungsdirektion zur Prüfung und Entscheidung
  vorlegen.“
* **§ 8a Abs 2 Satz 4 und 5 SchOG:** „Dieser Vorlage an die Bildungsdirektion kommt keine aufschiebende Wirkung zu. Die Bildungsdirektion hat im
  Einvernehmen mit dem jeweils zuständigen Zentralausschuss […] bis zum Ende des genannten Unterrichtsjahres zu entscheiden.“
* **§ 8a Abs 4 Satz 1 SchOG:** „Für Privatschulen steht die Festlegung der Mindestzahlen nach Abs. 1 dem Schulerhalter zu.“
* **§ 8a Abs 3 Satz 3 SchOG:** „Für öffentliche Pflichtschulen gelten § 8 lit. k iVm den §§ 14, 21, 21h und 33 sowie die §§ 27 und 51, jeweils in der am
  31. August 2018 geltenden Fassung, als Grundlage für die Berechnung und Zuweisung der Lehrpersonalressourcen an die Schulen.“
* **§ 8a Abs 3 Satz 5 und 6 SchOG:** „Die mit BGBl. I Nr. 138/2017 eingeführten schulautonomen Gestaltungsmöglichkeiten bei der
  Unterrichtsorganisation, insbesondere die Festlegung der Klassenschüler-, Eröffnungs- und Teilungszahlen, dürfen jedoch zu keiner Änderung dieser
  Bemessung führen. Die §§ 43, 57 und 71, jeweils in der am 31. August 2018 geltenden Fassung, gelten ebenfalls als Grundlage für die Berechnung und
  Zuweisung der Lehrpersonalressourcen an die Schulen.“

Zitate (Fassung vom 31. August 2018, historisch):
* **§ 14 Abs 1 Satz 1 SchOG (bis 31. 8. 2018, Grundsatzbestimmung):** „Die Zahl der Schüler in einer Volksschulklasse – ausgenommen
  die Vorschulklasse – hat 25 als Richtwert zu betragen und darf 10 nicht unterschreiten.“
* **§ 33 Satz 1 SchOG (bis 31. 8. 2018, Grundsatzbestimmung):** „Die Klassenschülerzahl an der Polytechnischen Schule hat 25 als
  Richtwert zu betragen und soll 20 nicht unterschreiten.“
* **§ 43 Abs 1 Satz 1 SchOG (bis 31. 8. 2018):** „Die Klassenschülerzahl an der allgemein bildenden höheren Schule darf in der
  Unterstufe 25 und in der Oberstufe 30 nicht übersteigen und soll jeweils 20 nicht unterschreiten.“
* **§ 51 Abs 1 SchOG (bis 31. 8. 2018, Grundsatzbestimmung):** „Die Klassenschülerzahl an der Berufsschule darf 30 nicht übersteigen
  und soll 20 nicht unterschreiten“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH und VfGH zu `SchOG §8a`, `SchOG §43` und `SchOG §49` (je null Treffer); zu den Zahlen der
Klassenschülerzahl und zum Verfahren nach § 8a Abs 2 gibt es keine Entscheidung im RIS.

## Befunde

* **Keine gesetzliche Klassenschülerzahl mehr (`ab2018_kein_gesetzlicher_wert`, `jede_schulart_schulleitung`):** Seit 1. September 2018
  nennt das SchOG in den Bestimmungen über die Klassenschülerzahl (§§ 14, 21h, 33, 43, 51, 57, 71) keine Zahl; die Schulleitung legt die Klassenschülerzahl für jede
  Schulart des Modells fest, unter Bedachtnahme auf Pädagogik, Sicherheit, Förderbedarf, Raum und Lehrpersonalressourcen. Das Modell darf also keine Höchstzahl
  wie 25 oder 30 als Grenze der Klasse ausgeben. Vom 1. September 2008 bis 31. August 2018 galten die Richtwerte und Höchstzahlen
  (`alt_volksschule_grenzen`, `alt_berufsschule_grenzen`); davor galten andere, die das Modell nicht rechnet (`vor2008_nicht_modelliert`).
* **Die Zahlen von 2018 gelten als Berechnungsgrundlage weiter (Wortlaut, nicht modelliert):** § 8a Abs 3 lässt für öffentliche Pflichtschulen die §§ 14, 21, 21h,
  27, 33 und 51 (und für die übrigen Schulen die §§ 43, 57 und 71) „in der am 31. August 2018 geltenden Fassung“ als Grundlage für die Berechnung und Zuweisung der
  Lehrpersonalressourcen gelten; die schulautonome Festlegung der Klassenschülerzahlen darf die Bemessung nicht ändern. Die alten Zahlen sind damit keine Grenze für die
  Klasse, wirken aber in der Bemessung der Lehrpersonenwochenstunden fort. Das Modell rechnet diese Bemessung nicht.
* **Dieselbe Klasse, verschiedene Fassungen (`fassungen_unterscheiden_sich`):** Eine Volksschulklasse mit 26 Kindern lag 2018 über dem
  Richtwert (Abweichung durch die Behörde nötig), seit 2018 hat das Gesetz keine Zahl dazu; die Fassung entscheidet das Datum
  (`fassungAm`).
* **Mehrheit und Fristen für den Einspruch (`vorlage_braucht_alles`):** Das Schulforum kann die Festlegung der Schulleitung nur
  vorlegen, wenn mindestens zwei Drittel der stimmberechtigten Mitglieder anwesend sind und zustimmen, und bis vier Wochen
  vor dem Ende des Unterrichtsjahres; sonst bleibt es bei der Entscheidung der Schulleitung. Die Vorlage hat keine aufschiebende
  Wirkung (Wortlaut, nicht modelliert).

**Annahmen:** (1) „Spätestens sechs Wochen vor dem Ende des Unterrichtsjahres“ und „vier Wochen“: Das Gesetz ordnet keine Fristrechnung
an; das Modell nimmt 42 bzw. 28 ganze Tage vor dem Tag, an dem das Unterrichtsjahr endet (Lesart). (2) Das Unterrichtsjahr endet an dem Tag, den die
Eingabe `ende` nennt (Lesart: der letzte Unterrichtstag). Nach § 2 Abs 2 Z 1 lit c SchZG (`NOR40244978`) endet das zweite Semester mit dem Beginn der Hauptferien,
und die Hauptferien beginnen an einem Samstag (Z 2, `SchZG.Schuljahr`); wer den Samstag als Ende nimmt, verschiebt alle Grenzen der Beispiele um einen Tag. (3) „mit einer Anwesenheit und einer Mehrheit von
zumindest zwei Dritteln der stimmberechtigten Mitglieder“ wird so gelesen, dass sowohl die Zahl der Anwesenden als auch die der Zustimmenden mindestens
zwei Drittel der stimmberechtigten Mitglieder insgesamt beträgt. (4) Die Fassung vom 1. September 2008 bis 31. August 2018 wird nur für Volksschule,
Polytechnische Schule, AHS und Berufsschule gerechnet; die Vorschulklasse (höchstens 20, mindestens 10) und die Vergrößerung um 20 vH in der AHS
sind nicht modelliert.

## Nicht modelliert

* Die Verteilung der Lehrpersonenwochenstunden (§ 8a Abs 3), die Festlegung durch Landesbehörden für Pflichtschulen vor 2018,
  Klassenschülerzahlen der Sonderschulen (§§ 25 bis 27), die Mindestzahlen der Absätze 1 Z 1 bis 7 (schulautonom, keine Zahl im
  Gesetz), die Prüfung und Entscheidung der Bildungsdirektion im Einzelnen, die Fristen, die sich aus § 8a Abs 2 Satz 5 für die
  Bildungsdirektion ergeben (nur als `bildungsdirektionRechtzeitig`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Festlegung

open AustrianLawLean.Grundlagen AustrianLawLean.SchOG.Schulstufen AustrianLawLean.SchOG.Mindestzahlen

/-- Wer eine Zahl nach § 8a Abs 1 oder die Klassenschülerzahl festlegt. -/
inductive Zustaendig where
  | schulleitung
  | schulerhalter
  deriving DecidableEq, Repr

/-- § 14, § 21h, § 33, § 43 Abs 1, § 51, § 57, § 71: Die Klassenschülerzahl legt die Schulleitung fest; § 8a Abs 4 gilt für die
    Mindestzahlen nach Abs 1 an Privatschulen (hier nicht gemeint). -/
def klassenschuelerzahlZustaendig : Schulart → Zustaendig := fun _ => .schulleitung

/-- § 8a Abs 1 und 4: Mindestzahlen für alternative Pflichtgegenstände, Freigegenstände, Förderunterricht und Gruppen legt an öffentlichen
    Schulen die Schulleitung fest, an Privatschulen der Schulerhalter. -/
def mindestzahlZustaendig (privatschule : Bool) : Zustaendig := if privatschule then .schulerhalter else .schulleitung

/-- Befund: An öffentlichen Schulen jeder Schulart des Modells legt die Schulleitung die Klassenschülerzahl fest. *Ausgewiesen:*
    entfaltet die Definition. -/
theorem jede_schulart_schulleitung :
    alle.all (fun a => klassenschuelerzahlZustaendig a == .schulleitung) = true := by decide

/-- § 8a Abs 4 beidseitig: Die Mindestzahl an Privatschulen legt der Schulerhalter fest, an öffentlichen Schulen die Schulleitung. -/
theorem mindestzahl_zustaendig_beispiele :
    mindestzahlZustaendig true = .schulerhalter ∧ mindestzahlZustaendig false = .schulleitung := by decide

/-! ## Die Fassung bis 31. August 2018 -/

/-- Fassung der Klassenschülerzahl-Bestimmungen. -/
inductive Fassung where
  /-- Vor dem 1. September 2008: andere Zahlen (§ 14 und § 33 bis 8. August 2008 „darf 30 nicht übersteigen“, § 43 bis 31. August 2008
      ohne Unterschied von Unter- und Oberstufe); nicht modelliert. -/
  | frueher
  /-- Vom 1. September 2008 bis 31. August 2018: Richtwerte und Höchstzahlen im Gesetz. -/
  | bis2018
  /-- Ab 1. September 2018: Die Schulleitung legt fest. -/
  | ab2018
  deriving DecidableEq, Repr

/-- Welche Fassung gilt am Tag `d`? Die geltende ab 1. September 2018; die mit den Zahlen von 2018 ab 1. September 2008 (an diesem Tag galten sie in
    allen vier Paragraphen), davor andere Zahlen (`frueher`, nicht modelliert). -/
def fassungAm (d : Datum) : Fassung :=
  if Datum.lt d ⟨2018, 9, 1⟩ then (if Datum.lt d ⟨2008, 9, 1⟩ then .frueher else .bis2018) else .ab2018

/-- Klassenarten, für die das Modell die Fassung bis 31. August 2018 rechnet. -/
inductive Klassenart where
  | volksschule
  | polytechnischeSchule
  | ahsUnterstufe
  | ahsOberstufe
  | berufsschule
  deriving DecidableEq, Repr

/-- Lage einer Klasse gegenüber den Zahlen des Gesetzes. -/
inductive Lage where
  | imRahmen
  /-- Mehr als der Richtwert (Volksschule, Polytechnische Schule): Abweichung durch die Behörde. -/
  | richtwertUeberschritten
  /-- Mehr als die Höchstzahl (AHS, Berufsschule): „darf nicht übersteigen“. -/
  | hoechstzahlUeberschritten
  /-- Weniger als die Mindestzahl, die nicht unterschritten werden darf (Volksschule: 10). -/
  | mindestzahlUnterschritten
  /-- Weniger als der Sollwert („soll nicht unterschreiten“, 20). -/
  | sollwertUnterschritten
  /-- Das Gesetz nennt keine Zahl (ab 1. September 2018). -/
  | keinGesetzlicherWert
  /-- Vor dem 1. September 2008: andere Zahlen, vom Modell nicht gerechnet (heißt nicht „im Rahmen“). -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Fassung bis 31. August 2018: § 14 Abs 1 (Volksschule: Richtwert 25, nicht unter 10), § 33 (Polytechnische Schule: Richtwert 25, soll
    20 nicht unterschreiten), § 43 Abs 1 (AHS: Unterstufe höchstens 25, Oberstufe höchstens 30, soll jeweils 20 nicht
    unterschreiten), § 51 Abs 1 (Berufsschule: höchstens 30, soll 20 nicht unterschreiten). -/
def lageAlt (k : Klassenart) (schueler : Nat) : Lage :=
  match k with
  | .volksschule =>
      if schueler < 10 then .mindestzahlUnterschritten
      else if 25 < schueler then .richtwertUeberschritten else .imRahmen
  | .polytechnischeSchule =>
      if schueler < 20 then .sollwertUnterschritten
      else if 25 < schueler then .richtwertUeberschritten else .imRahmen
  | .ahsUnterstufe =>
      if schueler < 20 then .sollwertUnterschritten
      else if 25 < schueler then .hoechstzahlUeberschritten else .imRahmen
  | .ahsOberstufe =>
      if schueler < 20 then .sollwertUnterschritten
      else if 30 < schueler then .hoechstzahlUeberschritten else .imRahmen
  | .berufsschule =>
      if schueler < 20 then .sollwertUnterschritten
      else if 30 < schueler then .hoechstzahlUeberschritten else .imRahmen

/-- Die Lage einer Klasse nach der Fassung, die am Tag `d` galt. Ab 1. September 2018 gibt es keinen gesetzlichen Wert, vor dem 1. September 2008
    rechnet das Modell nicht. -/
def lageAm (d : Datum) (k : Klassenart) (schueler : Nat) : Lage :=
  match fassungAm d with
  | .frueher => .nichtModelliert
  | .bis2018 => lageAlt k schueler
  | .ab2018 => .keinGesetzlicherWert

/-- Befund: Ab dem 1. September 2018 hat keine Klasse mehr eine Zahl des Gesetzes, an die sie sich halten müsste: Das Modell sagt
    „kein gesetzlicher Wert“, nie „im Rahmen“. *Ausgewiesen:* entfaltet die Definition. -/
theorem ab2018_kein_gesetzlicher_wert (d : Datum) (h : Datum.lt d ⟨2018, 9, 1⟩ = false) (k : Klassenart) (n : Nat) :
    lageAm d k n = .keinGesetzlicherWert := by
  simp [lageAm, fassungAm, h]

/-- Befund (beidseitig, Volksschule bis 31. 8. 2018): Richtwert 25 noch im Rahmen, 26 darüber; 10 noch im Rahmen, 9 darunter. -/
theorem alt_volksschule_grenzen :
    lageAlt .volksschule 25 = .imRahmen ∧ lageAlt .volksschule 26 = .richtwertUeberschritten ∧
    lageAlt .volksschule 10 = .imRahmen ∧ lageAlt .volksschule 9 = .mindestzahlUnterschritten := by decide

/-- Befund (beidseitig, Berufsschule, AHS bis 31. 8. 2018): Höchstzahl 30 (AHS Unterstufe 25) noch im Rahmen, eins mehr darüber; Sollwert
    20 noch im Rahmen, 19 darunter. -/
theorem alt_berufsschule_grenzen :
    lageAlt .berufsschule 30 = .imRahmen ∧ lageAlt .berufsschule 31 = .hoechstzahlUeberschritten ∧
    lageAlt .berufsschule 20 = .imRahmen ∧ lageAlt .berufsschule 19 = .sollwertUnterschritten ∧
    lageAlt .ahsUnterstufe 25 = .imRahmen ∧ lageAlt .ahsUnterstufe 26 = .hoechstzahlUeberschritten ∧
    lageAlt .ahsOberstufe 30 = .imRahmen ∧ lageAlt .ahsOberstufe 31 = .hoechstzahlUeberschritten ∧
    lageAlt .polytechnischeSchule 25 = .imRahmen ∧ lageAlt .polytechnischeSchule 26 = .richtwertUeberschritten ∧
    lageAlt .polytechnischeSchule 19 = .sollwertUnterschritten := by decide

/-- Befund: Vor dem 1. September 2008 rechnet das Modell nicht: Am 31. August 2008 hatte § 43 noch keinen Unterschied von Unter- und Oberstufe (eine AHS-Unterstufenklasse
    mit 26 Kindern wäre nach den Zahlen von 2018 über der Höchstzahl gewesen), am 1. September 2008 gelten die Zahlen von 2018; eine Volksschulklasse mit 27 Kindern
    war am 1. Jänner 2005 nach dem damaligen Höchstwert von 30 im Rahmen, nach den Zahlen von 2018 über dem Richtwert. -/
theorem vor2008_nicht_modelliert :
    lageAm ⟨2008, 8, 31⟩ .ahsUnterstufe 26 = .nichtModelliert ∧
    lageAm ⟨2008, 9, 1⟩ .ahsUnterstufe 26 = .hoechstzahlUeberschritten ∧
    lageAm ⟨2005, 1, 1⟩ .volksschule 27 = .nichtModelliert ∧
    lageAlt .volksschule 27 = .richtwertUeberschritten := by decide

/-- Befund: Dieselbe Volksschulklasse mit 26 Kindern: am 31. August 2018 über dem Richtwert, am 1. September 2018 ohne gesetzlichen Wert. -/
theorem fassungen_unterscheiden_sich :
    lageAm ⟨2018, 8, 31⟩ .volksschule 26 = .richtwertUeberschritten ∧
    lageAm ⟨2018, 9, 1⟩ .volksschule 26 = .keinGesetzlicherWert ∧
    fassungAm ⟨2018, 8, 31⟩ = .bis2018 ∧ fassungAm ⟨2018, 9, 1⟩ = .ab2018 := by decide

/-! ## § 8a Abs 2: Verfahren bei Meinungsverschiedenheit -/

/-- Liegt `d` spätestens `n` ganze Tage vor dem Tag `ende`? Rechnung über die Tageszahl (Lesart, Annahme 1). -/
def spaetestensTageVor (ende d : Datum) (n : Nat) : Bool := decide (Datum.toTag d + n ≤ Datum.toTag ende)

/-- § 8a Abs 2 Satz 1: Die Festlegung ist dem Schulforum spätestens sechs Wochen (42 Tage) vor dem Ende des Unterrichtsjahres zur
    Kenntnis zu bringen. -/
def kenntnisRechtzeitig (ende d : Datum) : Bool := spaetestensTageVor ende d 42

/-- § 8a Abs 2 Satz 3: Die Vorlage an die Bildungsdirektion bis spätestens vier Wochen (28 Tage) vor dem Ende des Unterrichtsjahres. -/
def vorlageRechtzeitig (ende d : Datum) : Bool := spaetestensTageVor ende d 28

/-- § 8a Abs 2 Satz 3: Anwesenheit und Mehrheit von zumindest zwei Dritteln der stimmberechtigten Mitglieder (Annahme 3). -/
def vorlageMehrheit (anwesend zustimmend mitglieder : Nat) : Bool :=
  zweiDrittel anwesend mitglieder && zweiDrittel zustimmend mitglieder

/-- Folge der Meinungsverschiedenheit. -/
inductive Folge where
  /-- Die Bildungsdirektion prüft und entscheidet (bis zum Ende des Unterrichtsjahres). -/
  | bildungsdirektionEntscheidet
  /-- Die Entscheidung der Schulleitung bleibt, die Vorlage ist unzulässig oder verspätet. -/
  | entscheidungSchulleitungBleibt
  deriving DecidableEq, Repr

/-- § 8a Abs 2 Satz 3: Vorlage an die Bildungsdirektion nur rechtzeitig und mit der Mehrheit (die weiteren Voraussetzungen, dass das Schulforum nicht
    einverstanden ist und kein Einvernehmen hergestellt werden konnte, setzt die Funktion als gegeben voraus). -/
def folgeNachVorlage (ende vorlage : Datum) (anwesend zustimmend mitglieder : Nat) : Folge :=
  if vorlageRechtzeitig ende vorlage && vorlageMehrheit anwesend zustimmend mitglieder then .bildungsdirektionEntscheidet
  else .entscheidungSchulleitungBleibt

/-- § 8a Abs 2 Satz 5: Die Bildungsdirektion entscheidet bis zum Ende des Unterrichtsjahres. -/
def bildungsdirektionRechtzeitig (ende entscheidung : Datum) : Bool := Datum.le entscheidung ende

/-- Beispiel (Lesart, Annahme 2): Das Unterrichtsjahr endet am Freitag, 3. Juli 2026. Sechs Wochen davor ist der 22. Mai 2026, vier Wochen davor der 5. Juni 2026. -/
theorem kenntnis_grenze :
    kenntnisRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 5, 22⟩ = true ∧ kenntnisRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 5, 23⟩ = false := by decide

/-- Beispiel (beidseitig): Vorlage am 5. Juni 2026 noch rechtzeitig, am 6. Juni nicht mehr. -/
theorem vorlage_grenze :
    vorlageRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 6, 5⟩ = true ∧ vorlageRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 6, 6⟩ = false := by decide

/-- Befund: Die Vorlage an die Bildungsdirektion braucht beides, Frist und Zweidrittelmehrheit (bei 15 stimmberechtigten Mitgliedern 10
    Anwesende und 10 Zustimmende; 9 reichen nicht). -/
theorem vorlage_braucht_alles :
    folgeNachVorlage ⟨2026, 7, 3⟩ ⟨2026, 6, 5⟩ 10 10 15 = .bildungsdirektionEntscheidet ∧
    folgeNachVorlage ⟨2026, 7, 3⟩ ⟨2026, 6, 6⟩ 10 10 15 = .entscheidungSchulleitungBleibt ∧
    folgeNachVorlage ⟨2026, 7, 3⟩ ⟨2026, 6, 5⟩ 10 9 15 = .entscheidungSchulleitungBleibt ∧
    folgeNachVorlage ⟨2026, 7, 3⟩ ⟨2026, 6, 5⟩ 9 10 15 = .entscheidungSchulleitungBleibt := by decide

/-- Beispiel (beidseitig): Entscheidung der Bildungsdirektion am Ende des Unterrichtsjahres noch rechtzeitig, am Tag danach nicht. -/
theorem bildungsdirektion_grenze :
    bildungsdirektionRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 7, 3⟩ = true ∧
    bildungsdirektionRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 7, 4⟩ = false := by decide

end AustrianLawLean.SchOG.Festlegung
