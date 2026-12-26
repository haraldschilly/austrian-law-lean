import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Aufzugsgesetz 1998: Anzeige, Untersagung, Baubeginn, Aufzugsprüfer, Altanlagen (§§ 4 bis 6, 13, 16)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oberösterreichisches Landesrecht, Fassung vom 26. Dezember 2026 (Gesetzesnummer 10000612), CC BY 4.0. § 4
(`LOO40023728`), § 13 (`LOO40023730`), ab 1. Jänner 2023; § 5 (`LOO12009077`), § 6 (`LOO12009078`), ab 1. Jänner 1999;
§ 16 (`LOO40009925`, ab 29. Dezember 2009). Oö. Aufzugsverordnung 2010 (Gesetzesnummer 20000603), § 1 (`LOO40019711`, ab
1. Februar 2019). Die Benützung nach § 7 rechnet `OoeAufzG.Betrieb.benuetzung`.

Zitate (wörtlich):
* **§ 5 Abs 1:** „Im Fall einer Anzeige nach § 4 Abs. 1 hat die Behörde binnen längstens acht Wochen ab Einlangen der
  vollständigen und ordnungsgemäß belegten Anzeige die Ausführung des Vorhabens zu untersagen“ … „Die Fristen sind gewahrt,
  wenn die Behörde den Bescheid am letzten Tag der Frist nachweisbar abfertigt“.
* **§ 5 Abs 2:** „Wird innerhalb der achtwöchigen Frist die Ausführung des angezeigten Vorhabens nicht untersagt oder stellt die
  Behörde schon vor Ablauf dieser Frist fest, daß Untersagungsgründe nicht gegeben sind, darf mit der Bauausführung begonnen
  werden.“
* **§ 6:** „Die Errichtung handbetriebener Aufzüge zur Güterbeförderung mit höchstens 20 kg Tragkraft bedarf weder einer
  Bewilligung noch einer Anzeige.“
* **§ 1 Z 5 Aufzugsverordnung:** „jedenfalls eine Änderung im Sinn des § 6b Abs. 2 Z 1 bis 9 der Aufzüge-Sicherheitsverordnung 2015“.
* **§ 13 Abs 6:** „Aufzugsprüfer sind aus dem Verzeichnis zu streichen, wenn sie ihre Befugnis länger als zwei Jahre nicht
  ausgeübt“.
* **§ 16 Abs 1:** „Nachträgliche Vorschreibungen sind nur zulässig, wenn sie zur Abwehr von Gefahren für das Leben oder die
  Gesundheit von Personen oder für die Sicherheit von Sachen erforderlich sind.“

## Annahmen und Lesarten

1. **Fristende.** Die acht Wochen (§ 5 Abs 1) beginnen mit dem Einlangen der vollständigen Anzeige. Ob das Ende auf
   einem Samstag, Sonntag oder Feiertag nach § 33 Abs 2 AVG rückt, ist als offene Lesart geführt: zwischen dem rechnerischen und
   dem verschobenen Tag ist das Ergebnis `offen`.
2. **‚Darf begonnen werden‘.** Vor dem Ablauf der Frist heißt das ohne Feststellung der Behörde nein; nach dem Ablauf ohne
   Untersagung ja. Andere Rechtsvorschriften bleiben außer Betracht.
3. **COVID-19.** Überschneidet die Frist den Zeitraum 22. März bis 30. April 2020 (Unterbrechung oder Verlängerung von Fristen
   nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz), ist das Ergebnis nach dem rechnerischen Ende bis 31. Dezember 2020
   `offen`; dass eine solche Frist bis dahin jedenfalls abgelaufen war, ist eine Annahme.
4. **§ 4 Abs 2.** Die Änderung der Anzahl oder Lage der Halte- oder Ladestellen ist immer wesentlich, auch eine Verringerung. Ob
   eine andere Maßnahme die Sicherheit beeinflussen kann, ist eine Wertung.
5. **§ 16 Abs 1.** ‚Nur zulässig, wenn‘ ist eine notwendige Bedingung: Fehlt die Erforderlichkeit, ist die Vorschreibung
   unzulässig; liegt sie vor, sagt das Modell nicht schon ‚zulässig‘.

6. **Anwendungsbereich** nach § 1 ist vorausgesetzt (auch die Ausnahmen des § 1 Abs 2).
7. **§ 4 Abs 2 Satz 2.** Die Oö. Aufzugsverordnung 2010 nennt ‚jedenfalls‘ die Änderungen des § 6b Abs 2 Z 1 bis 9 ASV 2015; ob eine
   Änderung darunter fällt, ist Eingabe (`asvFall`). Die Fassungen der Verordnung vor dem 1. Februar 2019 sind nicht gelesen (dann
   `offen`, wenn das Gesetz selbst nicht schon ‚wesentlich‘ sagt).

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 1999 (§ 19 Abs 1); vor diesem Tag geben die Funktionen `none`. § 4 lautet seit 1. Jänner
2023 (LGBl. Nr. 111/2022) um die Einbringung in Papier oder elektronisch ergänzt (§ 4 Abs 5 bis 7); die Regeln über Anzeige,
wesentliche Änderung und Untersagung waren in der Fassung bis 31. Dezember 2022 (`LOO12009076`)
dieselben. Die Funktionen `pruefervoraussetzungen` und `nachtraeglicheVorschreibung` prüfen keinen Stichtag. Die Fassung des § 13 davor (`LOO40017941`) führte das Verzeichnis anders (Amtliche Linzer Zeitung statt Internet),
die Qualifikationen und die Streichung waren gleich. § 16 Abs 1a (Verordnung über die sicherheitstechnische Prüfung, seit
29. Dezember 2009) steht in `OoeAufzG.Sicherheitspruefung`.

## Rechtsprechung

Abfrage ‚AufzugsG OÖ 1998‘ (Vwgh und Lvwg): 0 Treffer. Unter ‚AufzugsG OÖ‘ stehen drei Rechtssätze des VwGH aus 1995 und 1997
(ECLI:AT:VWGH:1997:1996060083.X01, ECLI:AT:VWGH:1997:1996060083.X02, ECLI:AT:VWGH:1995:1994060159.X01), die zum früheren Recht
ergingen und hier nicht herangezogen werden.

## Spannungen

Keine bekannt.

## Befunde

* Eine Änderung der Zahl der Haltestellen ist in Oberösterreich auch dann wesentlich, wenn Haltestellen wegfallen
  (`haltestellen_immer_wesentlich`).

## Nicht modelliert

* § 4 Abs 3 und 5 bis 7 (Beilagen, Einbringung), § 5 Abs 1 Satz 2 (Auflagen) und Abs 3, § 7 (siehe `OoeAufzG.Betrieb`).
* § 13 Abs 2, 3, 5, 7 und 8 (Berufsanerkennung, Nachweise, Verzeichnisse, persönliche Prüfung), § 16 Abs 2 und 3.
* Die inhaltliche Prüfung nach § 3 (ob untersagt werden muss).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 6, 13, 16 Oö. Aufzugsgesetz 1998 (Anzeige, Untersagungsfrist, Baubeginn, Aufzugsprüfer, Altanlagen) | `verfahren`, `baubeginn`, `haltestellen_immer_wesentlich`

namespace AustrianLawLean.OoeAufzG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten des Gesetzes (§ 19 Abs 1). -/
def inKraft : Datum := ⟨1999, 1, 1⟩

/-! ## Anzeigepflicht und wesentliche Änderung (§§ 4 und 6) -/

/-- Welcher Weg für die Errichtung eines Aufzugs gilt. -/
inductive Weg where
  /-- § 6: weder Bewilligung noch Anzeige. -/
  | ohneVerfahren
  /-- § 4 Abs 4 und § 5 Abs 3: in den Einreichunterlagen mitberücksichtigt; Entscheidung zugleich mit dem Bauverfahren. -/
  | imBauverfahren
  /-- § 4 Abs 1: eigene Anzeige. -/
  | anzeige
  deriving DecidableEq, Repr

/-- § 6, § 4 Abs 4, § 4 Abs 1: der Weg für die Errichtung. -/
def verfahren (tag : Datum) (handbetrieben nurGueter : Bool) (tragkraftKg : Nat) (imGebaeudeprojekt : Bool) : Option Weg :=
  if tag.lt inKraft then none
  else some (if handbetrieben && nurGueter && decide (tragkraftKg ≤ 20) then .ohneVerfahren
    else if imGebaeudeprojekt then .imBauverfahren else .anzeige)

/-- § 4 Abs 2: die Gründe, aus denen eine Änderung wesentlich ist. -/
structure Massnahme where
  /-- Anzahl oder Lage der Halte- oder Ladestellen ändern sich. -/
  haltestellen : Bool
  /-- Ob sie geeignet ist, die Stand-, Brand- oder Betriebssicherheit zu beeinflussen. -/
  sicherheit : Wertung
  /-- Ob sie den Verwendungszweck betrifft. -/
  verwendungszweck : Bool
  /-- Ob sie eine Änderung nach § 6b Abs 2 Z 1 bis 9 ASV 2015 ist (§ 1 Z 5 Oö. Aufzugsverordnung 2010). -/
  asvFall : Bool

/-- § 4 Abs 2: wesentlich, wenn eine der drei Voraussetzungen vorliegt oder die Verordnung die Änderung jedenfalls so einordnet. -/
def wesentlich (tag : Datum) (m : Massnahme) : Option Wertung :=
  if tag.lt inKraft then none
  else some (Wertung.oder (Wertung.oder (Wertung.ofBool (m.haltestellen || m.verwendungszweck)) m.sicherheit)
    (if m.asvFall then (if tag.lt ⟨2019, 2, 1⟩ then .offen else .ja) else .nein))

/-! ## Die achtwöchige Untersagungsfrist (§ 5 Abs 1 und 2, § 7 Abs 1) -/

/-- Der rechnerische letzte Tag der acht Wochen nach dem Einlangen der vollständigen Anzeige. -/
def fristEnde (einlangen : Datum) : Datum := einlangen.plusTage 56

/-- Ob die Frist in den Zeitraum der COVID-19-Fristenregeln des Jahres 2020 reicht. -/
def covid (einlangen : Datum) : Bool :=
  !((⟨2020, 4, 30⟩ : Datum).lt einlangen) && !(fristEnde einlangen).lt ⟨2020, 3, 22⟩

/-- Ist eine Handlung am Tag `tag` noch innerhalb der Frist? `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen,
    dazwischen und im COVID-Fall danach `offen`. -/
def inDerFrist (einlangen tag : Datum) : Wertung :=
  if covid einlangen && (fristEnde einlangen).lt tag && !(⟨2020, 12, 31⟩ : Datum).lt tag then .offen
  else rechtzeitigMitOderOhneVerschiebung (fristEnde einlangen) tag

/-- § 5 Abs 1 letzter Satz: Die Untersagung wahrt die Frist, wenn der Bescheid spätestens am letzten Tag nachweisbar abgefertigt
    wird. -/
def untersagungFristgerecht (einlangen abfertigung : Datum) : Option Wertung :=
  if einlangen.lt inKraft then none else some (inDerFrist einlangen abfertigung)

/-- § 5 Abs 2: Darf am Tag `tag` mit der Bauausführung begonnen werden? `feststellung`: die Behörde hat vor Ablauf festgestellt,
    dass Untersagungsgründe nicht gegeben sind. `untersagt`: sie hat fristgerecht untersagt. -/
def baubeginn (einlangen tag : Datum) (untersagt feststellung : Bool) : Option Wertung :=
  if einlangen.lt inKraft then none
  else some (if untersagt then .nein else if feststellung then .ja else Wertung.nicht (inDerFrist einlangen tag))

/-! ## Aufzugsprüfer (§ 13 Abs 1, 2 und 6) -/

/-- Die Befähigungen nach § 13 Abs 1 Z 1 bis 3 und die jedenfalls ausreichende nach Abs 2 Satz 2. -/
inductive Befaehigung where
  | ziviltechniker
  | diplompruefung
  | htl
  | studiumDreiJahre
  deriving DecidableEq, Repr

/-- Die verlangte praktische Verwendung im Aufzugsbau, in Monaten (‚mindestens‘). -/
def praxisMonate : Befaehigung → Nat
  | .ziviltechniker => 12
  | .diplompruefung => 24
  | .htl => 36
  | .studiumDreiJahre => 12

/-- § 13 Abs 1, 2 und 4: die Befähigung und die verlangte Praxis; wirtschaftlich unabhängig von Bau- und
    Instandhaltungsunternehmen. Die Bestellung nach Bundes- oder anderem Landesrecht (§ 13 Abs 5) ist nicht eingerechnet, sie
    gilt ohne weiteres als Bestellung. -/
def pruefervoraussetzungen (b : Befaehigung) (praxis : Nat) (wirtschaftlichAbhaengig : Bool) : Bool :=
  decide (praxisMonate b ≤ praxis) && !wirtschaftlichAbhaengig

/-- § 13 Abs 6: Streichung aus dem Verzeichnis, wenn die Befugnis länger als zwei Jahre nicht ausgeübt wurde, gegen die Pflichten
    verstoßen wurde oder sich der Prüfer als nicht genügend sachkundig erwiesen hat. -/
def zuStreichen (zuletztAusgeuebt tag : Datum) (pflichtverstoss nichtSachkundig : Bool) : Option Bool :=
  if tag.lt inKraft then none
  else some ((zuletztAusgeuebt.plusJahre 2).lt tag || pflichtverstoss || nichtSachkundig)

/-! ## Altanlagen (§ 16 Abs 1) -/

/-- § 16 Abs 1: Aufzüge, deren Einbau vor dem 1. Jänner 1999 bewilligt oder angezeigt wurde, müssen der Bewilligung oder Anzeige
    entsprechen; nachträgliche Vorschreibungen sind nur bei Erforderlichkeit zulässig. `none`: die Bestimmung betrifft den Aufzug
    nicht. -/
def nachtraeglicheVorschreibung (bewilligt : Datum) (erforderlich : Wertung) : Option Wertung :=
  if bewilligt.lt inKraft then
    some (match erforderlich with
      | .nein => .nein
      | _ => .offen)
  else none

/-! ## Sätze -/

/-- § 6 und § 4: Nur handbetriebene Güteraufzüge bis 20 kg fallen aus dem Verfahren. -/
theorem ohne_verfahren_nur_bei_kleinem_gueteraufzug (tag : Datum) (h n : Bool) (kg : Nat) (g : Bool)
    (hv : verfahren tag h n kg g = some .ohneVerfahren) : h = true ∧ n = true ∧ kg ≤ 20 := by
  unfold verfahren at hv
  split at hv
  · simp at hv
  · split at hv
    · rename_i hc; simp [Bool.and_eq_true] at hc; exact ⟨hc.1.1, hc.1.2, hc.2⟩
    · split at hv <;> simp at hv

/-- § 4 Abs 2: Eine Änderung der Haltestellen ist unabhängig von der Wertung zur Sicherheit wesentlich. -/
theorem haltestellen_immer_wesentlich (tag : Datum) (w : Wertung) (z a : Bool) (h : tag.lt inKraft = false) :
    wesentlich tag ⟨true, w, z, a⟩ = some .ja := by
  cases w <;> cases a <;> cases htag : tag.lt ⟨2019, 2, 1⟩ <;> simp [wesentlich, h, htag, Wertung.oder, Wertung.ofBool]

/-- § 5 Abs 1 und 2: Am selben Tag ist nie beides sicher, dass die Untersagung noch rechtzeitig ist und dass mit dem Bau
    begonnen werden darf, weil die Frist abgelaufen ist. -/
theorem untersagung_und_baubeginn_nie_beide_sicher (e t : Datum) (h : e.lt inKraft = false) :
    ¬(untersagungFristgerecht e t = some .ja ∧ baubeginn e t false false = some .ja) := by
  unfold untersagungFristgerecht baubeginn
  simp [h]
  intro hu
  rw [hu]; decide

/-- § 13 Abs 1: Mehr Praxis schadet nie. -/
theorem pruefer_monoton (b : Befaehigung) (p q : Nat) (a : Bool) (h : pruefervoraussetzungen b p a = true) (hq : p ≤ q) :
    pruefervoraussetzungen b q a = true := by
  simp [pruefervoraussetzungen] at h ⊢
  exact ⟨by omega, h.2⟩

/-! ## Beispiele -/


example : verfahren ⟨2027, 1, 1⟩ true true 20 false = some .ohneVerfahren := by decide
example : verfahren ⟨2027, 1, 1⟩ true true 21 false = some .anzeige := by decide
example : verfahren ⟨2027, 1, 1⟩ false true 10 false = some .anzeige := by decide
example : verfahren ⟨2027, 1, 1⟩ true false 10 true = some .imBauverfahren := by decide
example : verfahren ⟨1998, 12, 31⟩ true true 10 false = none := by decide
example : wesentlich ⟨2027, 1, 1⟩ ⟨false, .offen, false, false⟩ = some .offen := by decide
example : wesentlich ⟨2027, 1, 1⟩ ⟨false, .nein, false, false⟩ = some .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ ⟨false, .nein, true, false⟩ = some .ja := by decide

example : wesentlich ⟨2027, 1, 1⟩ ⟨false, .nein, false, true⟩ = some .ja := by decide
example : wesentlich ⟨2019, 1, 31⟩ ⟨false, .nein, false, true⟩ = some .offen := by decide
example : wesentlich ⟨2019, 1, 31⟩ ⟨true, .nein, false, true⟩ = some .ja := by decide

-- Anzeige vollständig am Montag, 4. Jänner 2027: acht Wochen später ist Montag, 1. März 2027.
example : fristEnde ⟨2027, 1, 4⟩ = ⟨2027, 3, 1⟩ := by decide +kernel
example : baubeginn ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ false false = some .nein := by decide +kernel
example : baubeginn ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ false false = some .ja := by decide +kernel
example : baubeginn ⟨2027, 1, 4⟩ ⟨2027, 1, 10⟩ false true = some .ja := by decide +kernel
example : baubeginn ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ true false = some .nein := by decide +kernel
example : untersagungFristgerecht ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ = some .ja := by decide +kernel
example : untersagungFristgerecht ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ = some .nein := by decide +kernel
-- Ende am Samstag, 6. März 2027: bis Montag, 8. März, offen.
example : fristEnde ⟨2027, 1, 9⟩ = ⟨2027, 3, 6⟩ := by decide +kernel
example : untersagungFristgerecht ⟨2027, 1, 9⟩ ⟨2027, 3, 8⟩ = some .offen := by decide +kernel
example : untersagungFristgerecht ⟨2027, 1, 9⟩ ⟨2027, 3, 9⟩ = some .nein := by decide +kernel
-- Anzeige im Februar 2020: die Frist reicht in den COVID-Zeitraum.
example : untersagungFristgerecht ⟨2020, 2, 3⟩ ⟨2020, 4, 30⟩ = some .offen := by decide +kernel
example : untersagungFristgerecht ⟨2020, 2, 3⟩ ⟨2020, 3, 30⟩ = some .ja := by decide +kernel


example : baubeginn ⟨2020, 2, 3⟩ ⟨2027, 1, 1⟩ false false = some .ja := by decide +kernel
example : pruefervoraussetzungen .htl 36 false = true := by decide
example : pruefervoraussetzungen .htl 35 false = false := by decide
example : pruefervoraussetzungen .ziviltechniker 12 true = false := by decide
example : pruefervoraussetzungen .diplompruefung 24 false = true := by decide
example : pruefervoraussetzungen .studiumDreiJahre 11 false = false := by decide
example : zuStreichen ⟨2024, 5, 1⟩ ⟨2026, 5, 1⟩ false false = some false := by decide +kernel
example : zuStreichen ⟨2024, 5, 1⟩ ⟨2026, 5, 2⟩ false false = some true := by decide +kernel
example : zuStreichen ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ true false = some true := by decide +kernel
example : zuStreichen ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ false true = some true := by decide +kernel
example : nachtraeglicheVorschreibung ⟨1998, 12, 31⟩ .nein = some .nein := by decide
example : nachtraeglicheVorschreibung ⟨1998, 12, 31⟩ .ja = some .offen := by decide
example : nachtraeglicheVorschreibung ⟨1999, 1, 1⟩ .nein = none := by decide

/-! Grenztage und Randwerte -/
example : wesentlich ⟨2019, 2, 1⟩ ⟨false, .nein, false, true⟩ = some .ja := by decide +kernel

end AustrianLawLean.OoeAufzG.Verfahren
