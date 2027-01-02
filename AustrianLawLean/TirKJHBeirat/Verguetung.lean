import AustrianLawLean.Grundlagen.Datum

/-!
# Tirol: Vergütung für die Mühewaltung der Mitglieder des Kinder- und Jugendhilfebeirates

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 2. Jänner 2027. Gesetzesnummer `20000720`, Dokumente (in Kraft seit 15. 5. 2018):
§ 1 LTI40040944 (Vergütung), § 2 LTI40040945 (Auszahlung), § 3 LTI40040946 (Inkrafttreten, Außerkrafttreten
der Verordnung LGBl. Nr. 101/2001). Die Verordnung nennt als Ermächtigung § 10 Abs 6 des Tiroler Kinder- und Jugendhilfegesetzes, LGBl. Nr. 150/2013,
zuletzt geändert LGBl. Nr. 32/2017 (Bezugsgesetz 20000550); heute steht die Vergütung in § 10 Abs 8 Satz 2 und 3, und nach
§ 10 Abs 9 gilt das für Ersatzmitglieder nur, wenn sie in Vertretung tätig werden.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Mitglieder des Beirates stehen in § 10 Abs 2 des Tiroler Kinder- und Jugendhilfegesetzes (RIS, gelesen am 2. 1. 2027): lit a Mitglied der Landesregierung, lit b und c Leiterinnen
der Organisationseinheiten, lit d drei Vertreterinnen der Bezirksverwaltungsbehörden, lit e drei Vertreterinnen der
Wissenschaft, lit f drei Vertreterinnen der privaten Kinder- und Jugendhilfe, lit g Justiz, lit h Gemeindeverband,
lit i Berufsverband der Sozialarbeit, lit j Berufsverband der Erzieherinnen und Sozialpädagoginnen, lit k Kinder- und
Jugendanwältin, lit l Landesschülervertretung.

## Geltungsbeginn

§ 3 Abs 1: Die Verordnung tritt mit dem Ablauf des Tages der Kundmachung in Kraft; die RIS-Fassung gilt seit 15. 5. 2018.
§ 3 Abs 2: Gleichzeitig tritt die Verordnung LGBl. Nr. 101/2001 (Jugendwohlfahrtsbeirat) außer Kraft. Übergangsbestimmungen gibt es nicht.
Vor dem 15. 5. 2018 sagt das Modell nichts (`verguetungAmStichtag` gibt `vorFassung`).

## Lesarten

* **Vorsitz.** § 1 sagt „einer aus diesem Kreis gewählten Vorsitzenden von 40,00 Euro“. Gelesen als Satz: Die Vorsitzende
  erhält 40,00 Euro je Sitzung **statt** 28,00 Euro, nicht beides zusammen (Beispiel `tirol_vorsitz_ersetzt`). Das ist eine Lesart;
  der Wortlaut sagt nicht ausdrücklich, dass der Betrag ersetzt, nicht erhöht.
* **„im Ausmaß von längstens 2,5 Stunden“.** Dieser Zusatz kann die Dauer begrenzen, für die vergütet wird, oder festlegen,
  dass nur Sitzungen bis 2,5 Stunden vergütet werden; er könnte auch nur den Betrag der Vorsitzenden betreffen. Der Wortlaut entscheidet das nicht. Das Modell gibt bei mehr als
  150 Minuten `offen` zurück, nie 0 und nie den vollen Betrag.
* **Teilnahme.** „pro teilgenommener Sitzung“: Wer nicht teilnimmt, bekommt 0 Euro, für diese Sitzung.
* **Stichtag.** Die Verordnung gilt ab ihrer Kundmachung (§ 3 Abs 1); die RIS-Fassung gilt seit 15. 5. 2018. Für einen
  früheren Stichtag gibt das Modell `vorFassung` zurück.

## Rechtsprechung

Abgefragt am 1. 1. 2027: Suche nach dem Titel der Verordnung in Vwgh, Lvwg und Vfgh, kein Rechtssatz. Keine Rechtsprechung im Modell.

## Befunde

* **Die Kinder- und Jugendanwältin bekommt nach dieser Verordnung nichts** (Beispiel `tirol_keine_verguetung_k`), obwohl sie nach § 10
  Abs 2 lit k Mitglied ist. Die Verordnung nennt die Gruppen e bis j und l; lit k fehlt in der Aufzählung.
* **Die Mitglieder nach lit a bis d (darunter die Landesregierung) bekommen nach dieser Verordnung keine Vergütung.** Das ist
  ein „nein“ aus diesem Text, kein Schweigen: Die Verordnung nennt die Gruppen, denen sie gebührt.
* **Der Betrag ist seit 2018 unverändert.** Die RIS-Fassung zeigt keine spätere Änderung. Ob ein Betrag inzwischen
  durch eine andere Verordnung angepasst wurde, ist nicht geprüft.

## Nicht modelliert

* Die Verordnung über private Kinder- und Jugendhilfeeinrichtungen (`20000867`, Modul `TirKJHEV`): Bewilligung und Betrieb,
  nichts zur Vergütung des Beirats.
* § 2 (Auszahlung durch das Land am Ende eines jeden Jahres von Amts wegen): eine Fälligkeit, keine Rechenregel.
* Der Ersatz der Barauslagen und Reisekosten (§ 10 Abs 8 Satz 1 TKJHG): nicht Gegenstand der Verordnung.
* Bestellung, Amtsdauer und Geschäftsordnung des Beirats (§ 10 TKJHG): nicht Gegenstand der Verordnung.
* Die Vergütung nach der Verordnung über den Naturschutzbeirat (20000179) und die übrigen Vergütungsverordnungen des
  Landes: eigene Gesetze mit eigenen Beträgen, nicht geprüft.

-/

-- Modultabelle: Sitzungsvergütung des Kinder- und Jugendhilfebeirates Tirol | `tirol_keine_verguetung_k`, `tirol_dauer_grenze`

namespace AustrianLawLean.TirKJHBeirat

open AustrianLawLean.Grundlagen

/-- Gruppe der Mitglieder nach § 10 Abs 2 TKJHG, benannt nach dem Buchstaben der Aufzählung. -/
inductive Gruppe where
  | a | b | c | d | e | f | g | h | i | j | k | l
  deriving DecidableEq, Repr

/-- Nach § 1 der Verordnung vergütet: Gruppen e bis j und l (nicht k, die Kinder- und Jugendanwältin). -/
def verguetet : Gruppe → Bool
  | .e | .f | .g | .h | .i | .j | .l => true
  | _ => false

/-- Ergebnis für eine Sitzung (Cent). -/
inductive Ergebnis where
  /-- Betrag in Cent (2 800 für Mitglieder, 4 000 für die gewählte Vorsitzende; 0 bei Nichtteilnahme). -/
  | betrag (cent : Nat)
  /-- Die Gruppe ist in § 1 nicht genannt: diese Verordnung gewährt keine Vergütung. -/
  | keineVerguetung
  /-- Dauer über 150 Minuten: Lesart offen, siehe Dateikopf. -/
  | offen
  /-- Stichtag vor dem 15. 5. 2018: die frühere Verordnung (LGBl. Nr. 101/2001) ist hier nicht geprüft. -/
  | vorFassung
  deriving DecidableEq, Repr

/-- Die Sitzungsvergütung (§ 1) für eine teilgenommene Sitzung: 2 800 Cent für Mitglieder,
    4 000 Cent für die aus dem Kreis gewählte Vorsitzende (Lesart: ersetzt, nicht addiert). -/
def verguetungBetrag (vorsitz : Bool) : Nat := if vorsitz then 4000 else 2800

/-- Vergütung einer Sitzung. Eingaben sind Tatsachen ohne Voreinstellung. `mitgliedOderVertretung` ist `true` für das
    Mitglied selbst und für ein Ersatzmitglied, das in Vertretung tätig wird (§ 10 Abs 9 TKJHG).
    `vorsitz` gilt nur für die aus dem Kreis gewählte Vorsitzende (§ 1, „aus diesem Kreis gewählten“). @key 20000720/p1@LTI40040944 -/
def verguetung (gruppe : Gruppe) (mitgliedOderVertretung vorsitz teilgenommen : Bool) (dauerMinuten : Nat) : Ergebnis :=
  if verguetet gruppe = false ∨ mitgliedOderVertretung = false then .keineVerguetung
  else if teilgenommen = false then .betrag 0
  else if 150 < dauerMinuten then .offen
  else .betrag (verguetungBetrag (vorsitz && verguetet gruppe))

/-- Vergütung am Stichtag; vor dem 15. 5. 2018 (Beginn der RIS-Fassung) sagt das Modell nichts (`vorFassung`). @key 20000720/p3@LTI40040946/abs1 @nicht-modelliert 20000720/p3@LTI40040946/abs2: Außerkrafttreten der Verordnung LGBl. Nr. 101/2001: keine Rechenregel @nicht-modelliert 20000720/p2@LTI40040945: Auszahlung am Jahresende durch das Land: Fälligkeit, keine Rechenregel -/
def verguetungAmStichtag (stichtag : Datum) (gruppe : Gruppe) (mitgliedOderVertretung vorsitz teilgenommen : Bool) (dauerMinuten : Nat) :
    Ergebnis :=
  if Datum.toTag stichtag < Datum.toTag ⟨2018, 5, 15⟩ then .vorFassung
  else verguetung gruppe mitgliedOderVertretung vorsitz teilgenommen dauerMinuten

/-! ## Beispiele und Sätze -/

/-- Beispiel: Ein Mitglied aus Gruppe e, 90 Minuten, nicht Vorsitz: 28,00 Euro. -/
theorem tirol_mitglied_e : verguetung .e true false true 90 = .betrag 2800 := by decide

/-- Beispiel: Die aus dem Kreis gewählte Vorsitzende (Gruppe f): 40,00 Euro und nicht 68,00 Euro. -/
theorem tirol_vorsitz_ersetzt : verguetung .f true true true 120 = .betrag 4000 := by decide

/-- Beispiel: Die Kinder- und Jugendanwältin (lit k) bekommt nichts nach dieser Verordnung. -/
theorem tirol_keine_verguetung_k : verguetung .k true false true 90 = .keineVerguetung := by decide

/-- Beispiel: Die Landesregierung (lit a) als Mitglied bekommt nichts, auch nicht als Vorsitz (Vorsitz nur aus dem Kreis). -/
theorem tirol_keine_verguetung_a : verguetung .a true true true 90 = .keineVerguetung := by decide

/-- Beispiel: Nicht teilgenommen: 0 Cent, egal wie lang die Sitzung gedauert hätte. -/
theorem tirol_nicht_teilgenommen : verguetung .e true false false 400 = .betrag 0 := by decide

/-- Beispiel: 150 Minuten sind noch vergütet, 151 Minuten sind offen (Lesart des Zusatzes „längstens 2,5 Stunden“). -/
theorem tirol_dauer_grenze :
    verguetung .e true false true 150 = .betrag 2800 ∧ verguetung .e true false true 151 = .offen := by decide

/-- Beispiel: Ein Ersatzmitglied der Gruppe e, das niemanden vertritt, bekommt nichts (§ 10 Abs 9 TKJHG). -/
theorem tirol_ersatz_ohne_vertretung : verguetung .e false false true 90 = .keineVerguetung := by decide

/-- Beispiel: Vor dem 15. 5. 2018 sagt das Modell nichts, am 15. 5. 2018 gilt der Betrag. -/
theorem tirol_stichtag_grenze :
    verguetungAmStichtag ⟨2018, 5, 14⟩ .e true false true 90 = .vorFassung ∧
      verguetungAmStichtag ⟨2018, 5, 15⟩ .e true false true 90 = .betrag 2800 := by decide

end AustrianLawLean.TirKJHBeirat
