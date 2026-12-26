import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Probe, Kündigung, Kündigungsfrist, Austritt

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, Abruf vom 24. Dezember 2026
(Fassung vom 2026-12-24). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Dokumentnummern in Klammern.

**Befund zur Geltung:** Nach dem RIS treten die §§ 1 bis 21, 28 bis 71 und 72 bis 75 mit 1. 7. 2027 außer Kraft (LGBl. Nr. 68/2026,
§ 87 Abs 34, Satz 2, `LSB40031547`: „Gleichzeitig wird auch der Entfall der §§ 1 bis 21, 28 bis 71 und 72 bis 75 sowie der Überschriften des 1. bis 11. Abschnittes wirksam.“). Die Fassung vom
2027-07-01 zeigt bei § 64, § 66 und § 67 nur „entfallen“. Was an ihre Stelle tritt, ist nicht gelesen. Das Modell gilt deshalb nur
für Kündigungen bis 30. 6. 2027 (`geltungsende`).

Zitate:
* **§ 66 Abs 1** (`LSB40026057`): „Der Dienstgeber kann ein Dienstverhältnis, das 1. bei in Betrieben beschäftigten Bediensteten mit
  Ausnahme von Bediensteten, die eine der im Abs 2 Z 4a genannte Ausbildung absolvieren, ununterbrochen sieben Jahre; 2. bei nicht in
  Betrieben beschäftigten Bediensteten und bei Bediensteten, die eine der im Abs 2 Z 4a genannte Ausbildung absolvieren, ununterbrochen
  zwei Jahre gedauert hat, nur schriftlich und mit Angabe eines Grundes kündigen.“
* **§ 66 Abs 2** (`LSB40026057`), Eingang: „Ein Grund, der den Dienstgeber nach Ablauf der im Abs 1 genannten Frist zur Kündigung berechtigt,
  liegt insbesondere vor, wenn […]“ (Ziffern 1 bis 9; nicht erschöpfend).
* **§ 66 Abs 3a** (`LSB40026057`): „Die Inanspruchnahme oder beabsichtigte Inanspruchnahme einer Bildungskarenz gemäß § 35a ist kein Grund,
  der den Dienstgeber zur Kündigung berechtigt.“
* **§ 67 Abs 1** (`LSB40017477`), Satz 3: „Bei der Berechnung der Kündigungsfrist ist § 60 Abs. 10 sinngemäß anzuwenden.“ (Die Staffel
  wie in den Schwesterngesetzen: 1 Woche bis 5 Monate.)
* **§ 67 Abs 2** (`LSB40017477`): „Abweichend von Abs 1 beträgt die Kündigungsfrist für Ärzte in Basisausbildung sowie für Ärzte in
  Ausbildung zum Arzt für Allgemeinmedizin innerhalb des ersten Jahres des Dienstverhältnisses einen Monat.“
* **§ 60 Abs 10** (`LSB40000677`): „Dienstzeiten in Dienstverhältnissen zu einer Gebietskörperschaft sind, wenn zwischen Beendigung eines
  solchen Dienstverhältnisses und der Aufnahme jeweils nicht mehr als sechs Wochen verstrichen sind und das jeweilige Dienstverhältnis
  durch Kündigung seitens des Dienstgebers oder durch Zeitablauf aufgelöst wurde, der Dauer des Dienstverhältnisses im Sinn der Abs. 1
  und 7 zuzurechnen.“
* **§ 64 Abs 2 und 3** (`LSB40026056`): „Ein Dienstverhältnis auf Probe kann von jedem Vertragsteil jederzeit gelöst werden.“ Und: „Eine
  entgegen den Vorschriften des § 66 ausgesprochene Kündigung ist rechtsunwirksam.“
* **§ 11 Abs 1a** (`LSB40027957`): „Ein Dienstverhältnis auf Probe kann nur für die Höchstdauer eines Monats eingegangen werden.“
* **§ 69 Abs 2 Eingang** (`LSB40017758`): „Ein wichtiger Grund, der den Dienstgeber zur vorzeitigen Auflösung des Dienstverhältnisses
  (Entlassung) berechtigt, liegt insbesondere vor, wenn […]“ (Ziffern 1 bis 6).
* **§ 69 Abs 5** (`LSB40017758`): „Ein wichtiger Grund, der den Dienstnehmer zur vorzeitigen Auflösung des Dienstverhältnisses (Austritt)
  berechtigt, liegt insbesondere vor, wenn der Vertragsbedienstete zur Dienstleistung unfähig wird oder die Dienstleistung ohne Schaden
  für seine Gesundheit nicht mehr fortsetzen kann.“

Nicht im Wortlaut zitiert: § 66 Abs 2a (Kündigung aus Z 4a nur innerhalb eines Jahres ab Diplom), Abs 2b (Pensionsanfall bei Frauen),
Abs 4 (Anfechtung nach dem LPVG binnen sechs Monaten), § 64 Abs 1 (Enden), § 69 Abs 3 und 4 (strafgerichtliches Urteil, Staatsbürgerschaft).

## Geltungsbeginn

Die Fassungen (RIS-Angaben „ab“ in der Liste, Abruf 24. 12. 2026): § 11 seit 1. 3. 2024, § 9 seit 8. 7. 2023, § 60 seit 1. 1. 2000,
§ 64 und § 66 seit 1. 8. 2022, § 67 seit 1. 1. 2015, § 69 seit 1. 1. 2016, § 70 seit 1. 8. 2020. Alle diese Bestimmungen sind bis
30. 6. 2027 in Geltung („bis“ in der Liste). § 66 Abs 1 und 2 sind gegenüber einer Fassung vom 1. 1. 2020 im Wesentlichen gleich; die
Änderung (Z 4 gestrichen, LGBl. Nr. 48/2022) betrifft die Ziffer 4 (nicht modelliert). Für Kündigungen vor dem 1. 8. 2022 (Fassung
von § 66 und § 64) sagt das Modell nichts; ab 1. 7. 2027 ebenfalls nichts (`kuendigungsErgebnisAm`).

## Lesarten

* **In Betrieben beschäftigt.** Ob der Vertragsbedienstete „in Betrieben“ beschäftigt ist, sagt der Text nicht; das Modell nimmt es als
  Tatsache (Eingabe `inBetrieb`, Pflicht).
* **Ausbildung nach Z 4a.** Wer eine der Ausbildungen nach Ziffer 4a absolviert, hat die Zwei-Jahres-Schutzfrist; die Eingabe
  `ausbildungZ4a` ist eine Tatsache.
* **Frist für Ärzte.** Die Frist von einem Monat (§ 67 Abs 2) gilt im ersten Jahr des Dienstverhältnisses; die Eingabe
  `arztErstesJahr` ist Pflicht.
* **Zählweise.** Die Dauer ist eine Zahl voller Monate, wie im NÖ Modell (Lesart). Ein Monat ist mit Ablauf des
  Vortags des Monatstages vollendet (wie in `VBG.Beendigung`): Beginn am 15. Jänner, sechs Monate also ab dem 15. Juli; am
  14. Juli gilt noch die kürzere Frist. Gegenlesart: Der letzte Tag zählt schon mit.
* **Grund.** Die Ziffern 1 bis 9 sind Beispiele („insbesondere“); ob ein sonst nicht genannter Umstand ein Grund ist, ist eine Wertung.
* **Unwirksamkeit (§ 64 Abs 3).** Die Kündigung ist „rechtsunwirksam“; anders als im Oberösterreichischen Gesetz steht hier kein Satz,
  dass sie bis zur gerichtlichen Feststellung wirkt. Das Modell gibt `unwirksam`. Ob und wie lange der Mangel geltend gemacht werden
  muss, sagt das Ergebnis nicht: Nach § 66 Abs 4 kann bei Bediensteten, auf die das Landes-Personalvertretungsgesetz anzuwenden ist,
  die Kündigung nur innerhalb von sechs Monaten ab Zugang vor Gericht angefochten werden.
* **Befristung.** Für befristete Verhältnisse gibt das Modell `offen`, aber erst nach den feststehenden Mängeln: § 66 Abs 1 ist nicht
  auf unbefristete Verhältnisse beschränkt (Lesart).
* **Stichtag.** `kuendigungsErgebnisAm` nimmt den Tag des Ausspruchs als maßgeblich (Lesart).
* **Bildungskarenz (§ 66 Abs 3a).** Stützt sich die Kündigung allein auf die Bildungskarenz, ist kein Grund gegeben (Eingabe
  `nurBildungskarenz`).
* **Unverzüglichkeit der Kündigung.** `wirksam` setzt voraus, dass der Dienstgeber nicht unbegründet zugewartet hat; sonst kann das
  Kündigungsrecht verwirkt sein. Zum Vertragsbedienstetengesetz 1948 sagt der OGH (RS0028543): »Eine Kündigung nach dem VBG ist vom
  Arbeitgeber unverzüglich auszusprechen, nachdem ihm der Kündigungsgrund bekannt geworden ist.« Für das Salzburger Gesetz ist das eine Analogie. Bei Dauertatbeständen gilt das nur
  eingeschränkt. Das Modell prüft das nicht (kein Eingabefeld); ebenso wenig `VBG.Beendigung`.
* **Besonderer Kündigungsschutz** (Eingabe `besondererSchutz`): `ja` heißt, dass ein zusätzlicher Schutz greift. Dann gibt das Modell eine
  sonst wirksame Kündigung als `offen` aus, weil es dessen Voraussetzungen nicht prüft; ebenso bei `offen`. Die Gesetze stehen unter
  ‚Nicht modelliert‘.
* **Unter der Schutzfrist.** `VBG.Beendigung` antwortet vor einem Jahr `zulaessig` (kein Verbot, Form und Grund noch nicht erforderlich).
  Dieses Modell antwortet bei gleichem Wortlaut der Regel `nichtGeregelt`: Es prüft nur die Bindung an Form und Grund und sagt über andere
  Schranken nichts.

## Rechtsprechung

Abgefragt am 25. 12. 2026 in den Rechtssätzen (`ris.py judikatur ‚L-VBG § 66‘` und `§ 67`, Justiz und Vwgh): je kein Treffer. In den
Entscheidungstexten (Justiz, Suchworte ‚Salzburger Landes-Vertragsbedienstetengesetz UND Kündigung‘): ein Treffer, OGH 9 ObA 86/18i,
17. 12. 2018 (§ 60 Abs 9 L-VBG, Ende nach einem Jahr Krankheit, mit § 8a BEinstG; dass eine Kündigung ohne Zustimmung des
Behindertenausschusses unwirksam ist, war unstrittig und nicht Gegenstand des Rekurses). Offen: die Auslegung der Schutzfrist für
Ausbildungen nach Z 4a.

## Befunde

* **Die Schutzfrist hängt an der Betriebszugehörigkeit** (`nichtGeregelt_vor_schutzfrist`): sieben Jahre in Betrieben, zwei Jahre sonst (und bei Z 4a).
* **Ärzte im ersten Jahr** haben eine Frist von einem Monat, solange weniger als zwölf volle Monate gelaufen sind (`arzt_erstes_jahr_ein_monat`); danach gilt die Staffel (`sbglvbg_frist_monoton`).
* **Probe ist jederzeit lösbar** (§ 64 Abs 2), wie in Oberösterreich; die Probe ist höchstens einen Monat (§ 11 Abs 1a), was das Modell
  nicht rechnet (Eingabe).
* **Formfehler sind rechtsunwirksam** (`formfehler_unwirksam`, § 64 Abs 3). Anders als § 51 Abs 3 des Oö. Gesetzes sagt der Text nichts
  über eine Wirkung bis zur gerichtlichen Feststellung; § 66 Abs 4 befristet die Anfechtung für Bedienstete mit Personalvertretung.

## Nicht modelliert

* § 66 Abs 2 Ziffern 1 bis 9 (Gründe): nur der allgemeine Grund als Wertung; Z 4a und Abs 2a (ein Jahr ab Diplom).
* Besonderer Kündigungsschutz (zusätzlich zu § 66, § 66 Abs 3; Eingabe `besondererSchutz`): Mutterschutz nach dem MSchG (§ 72 L-VBG
  sinngemäß, in Betrieben unmittelbar; `MSchG.Mutterschutz`, `MSchG.KarenzSchutz`), Väterkarenz nach dem VKG (§ 72 sinngemäß; `VKG.Karenz`),
  begünstigte Behinderte nach § 8 BEinstG (`BEinstG.Kuendigung`); Präsenz- und Zivildienst: § 1 Abs 2 APSG nimmt Landesbedienstete aus, eine
  Salzburger Regel ist nicht gefunden; Personalvertretung ist nicht geprüft.
* Befristung (§ 11, § 64 Abs 1 Z 7): nur `offen`; keine Prüfung, ob eine Kündigungsmöglichkeit vereinbart ist.
* Geltung ab 1. 7. 2027: das Modell sagt nichts (`kuendigungsErgebnisAm` liefert `none`).
* § 66 Abs 2b (Kündigung weiblicher Vertragsbediensteter bei Pensionsanfall: wirksam erst mit dem Anfall).
* § 66 Abs 4 (Anfechtung nach dem LPVG binnen sechs Monaten: Fristberechnung mit dem Kalender).
* § 67 Abs 1 Satz 1: die Staffel ist wörtlich gleich der des NÖ-Gesetzes; sie ist hier erneut formalisiert (Abweichungen: keine).
* Die Entlassung (§ 69 Abs 2) mit ihren Gründen.
* § 67 Abs 1 Satz 2: das Ende der Kündigungsfrist mit dem Ablauf einer Woche oder eines Kalendermonats wird nicht gerechnet.
* § 69 Abs 3 und 4 (strafgerichtliches Urteil, Staatsbürgerschaft), § 64 Abs 1 (andere Enden) und Abs 4 (Entgeltfortzahlung).
* § 70 (Abfertigung): siehe `SbgLVBG.Abfertigung`.
-/

-- Modultabelle: §§ 11 Abs 1a, 60 Abs 10, 64, 66, 67, 69 Abs 5 L-VBG 2000 (Probe, Kündigung, Frist, Austritt; Geltung bis 30. 6. 2027) | `nichtGeregelt_vor_schutzfrist`, `formfehler_unwirksam`, `arzt_erstes_jahr_ein_monat`

namespace AustrianLawLean.SbgLVBG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Kündigungsfrist nach § 67 Abs 1: in Wochen (endet mit dem Ablauf einer Woche) oder in Monaten (endet mit dem Ablauf eines
Kalendermonats). -/
inductive Frist where
  /-- Frist in Wochen. -/
  | wochen (n : Nat)
  /-- Frist in Monaten. -/
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 67 Abs 1 Satz 1: Staffel nach der Dauer des Dienstverhältnisses in vollen Monaten (Lesart, siehe Kopf). -/
def kuendigungsfrist (monate : Nat) : Frist :=
  if monate < 6 then .wochen 1
  else if monate < 12 then .wochen 2
  else if monate < 24 then .monate 1
  else if monate < 60 then .monate 2
  else if monate < 120 then .monate 3
  else if monate < 180 then .monate 4
  else .monate 5

/-- Volle Kalendermonate vom `beginn` an, die am Tag `ende` schon abgelaufen sind (Lesart, siehe Kopf): Gibt es im
Zielmonat den Tag mit der Zahl des `beginn`, endet der Monat am Tag davor (15. Jänner bis 14. Juli); fehlt dieser Tag, endet er
mit dem letzten Tag des Monats (31. Jänner 2020 bis 29. Februar 2020). Voll ist er erst mit dem Ablauf dieses Tages, er zählt also
ab dem Tag danach. Die Suche reicht bis 400 Monate. -/
def vollendeteMonate (beginn ende : AustrianLawLean.Grundlagen.Datum) : Nat :=
  ((List.range 400).filter (fun n =>
    let t := AustrianLawLean.Grundlagen.Datum.plusMonate beginn (n + 1)
    AustrianLawLean.Grundlagen.Datum.lt (if t.tag = beginn.tag then AustrianLawLean.Grundlagen.Datum.vortag t else t) ende)).length

/-- Kündigungsfrist zum Tag des Ausspruchs: die Monate, die an diesem Tag schon abgelaufen sind, dann die Staffel (§ 67 Abs 1). -/
def kuendigungsfristZum (beginn ende : AustrianLawLean.Grundlagen.Datum) : Frist :=
  kuendigungsfrist (vollendeteMonate beginn ende)

/-- Grenzen der Monatszählung mit Datum: der Monat vom 15. Jänner endet mit Ablauf des 14. Juli; am 14. Juli sind es fünf, am 15. Juli sechs volle Monate. -/
theorem sbg_monate_grenze_datum :
    vollendeteMonate ⟨2020, 1, 15⟩ ⟨2020, 7, 14⟩ = 5 ∧ vollendeteMonate ⟨2020, 1, 15⟩ ⟨2020, 7, 15⟩ = 6 := by
  decide

/-- Monatsende (Lesart, siehe `vollendeteMonate`): fehlt der Tag im Zielmonat, ist der Monat erst mit Ablauf des Monatsletzten voll. -/
theorem sbg_monatsende_datum :
    vollendeteMonate ⟨2020, 1, 31⟩ ⟨2020, 2, 29⟩ = 0 ∧ vollendeteMonate ⟨2020, 1, 31⟩ ⟨2020, 3, 1⟩ = 1 ∧
    vollendeteMonate ⟨2020, 8, 31⟩ ⟨2021, 2, 28⟩ = 5 ∧ vollendeteMonate ⟨2020, 8, 31⟩ ⟨2021, 3, 1⟩ = 6 := by
  decide

/-- § 67 Abs 2: Ärzte in Basisausbildung oder Ausbildung zum Arzt für Allgemeinmedizin im ersten Jahr: ein Monat. -/
def fristMitArzt (monate : Nat) (arztErstesJahr : Bool) : Frist :=
  if arztErstesJahr && decide (monate < 12) then .monate 1 else kuendigungsfrist monate

/-- Rangzahl zur Ordnung der Fristen: jede Wochenfrist liegt unter jeder Monatsfrist (ausgewiesen). -/
def Frist.rang : Frist → Nat
  | .wochen n => n
  | .monate m => 100 + m

/-- § 60 Abs 10 („zuzurechnen“, über § 67 Abs 1 sinngemäß): eine frühere Dienstzeit bei einer Gebietskörperschaft. Alle Angaben
sind Eingaben. -/
structure Vordienst where
  /-- Volle Monate des früheren Dienstverhältnisses. -/
  monate : Nat
  /-- Kalendertage zwischen Beendigung des früheren und Aufnahme des jetzigen Dienstverhältnisses. -/
  luecke : Nat
  /-- Das frühere Dienstverhältnis stand bei einer Gebietskörperschaft. -/
  gebietskoerperschaft : Bool
  /-- Das frühere Dienstverhältnis wurde durch Kündigung des Dienstgebers oder durch Zeitablauf aufgelöst. -/
  kuendigungOderZeitablauf : Bool

/-- „nicht mehr als sechs Wochen“: höchstens 42 Kalendertage (Lesart). -/
def Vordienst.anrechenbar (v : Vordienst) : Bool :=
  v.gebietskoerperschaft && v.kuendigungOderZeitablauf && decide (v.luecke ≤ 42)

/-- Kündigungsfrist mit Anrechnung (§ 60 Abs 10 über § 67 Abs 1). Die Staffel zählt das jetzige Dienstverhältnis; die frühere Dienstzeit
kommt nur dazu, wenn sie anrechenbar ist. -/
def fristMitAnrechnung (eigene : Nat) : Option Vordienst → Frist
  | none => kuendigungsfrist eigene
  | some v => if v.anrechenbar then kuendigungsfrist (eigene + v.monate) else kuendigungsfrist eigene

/-- Schutzfrist des § 66 Abs 1: sieben Jahre bei in Betrieben Beschäftigten, zwei Jahre sonst und bei Ausbildung nach Z 4a. -/
def schutzfristMonate (inBetrieb ausbildungZ4a : Bool) : Nat :=
  if inBetrieb && !ausbildungZ4a then 84 else 24

/-- Eine Kündigung des Dienstgebers. Ohne Voreinstellung: jede Angabe ist Pflicht. -/
structure Kuendigung where
  /-- Ununterbrochene Dauer des Dienstverhältnisses in vollen Monaten. -/
  dauerMonate : Nat
  /-- In Betrieben beschäftigt (§ 66 Abs 1 Z 1). -/
  inBetrieb : Bool
  /-- Ausbildung nach § 66 Abs 2 Z 4a (Zwei-Jahres-Schutz). -/
  ausbildungZ4a : Bool
  /-- Schriftlich. -/
  schriftlich : Bool
  /-- Mit Angabe eines Grundes. -/
  grundAngegeben : Bool
  /-- Das Dienstverhältnis ist befristet: § 64 Abs 1 Z 7 lässt es mit Zeitablauf enden; für die Kündigung befristeter Verhältnisse
  sagt der Text nur, dass eine Kündigungsmöglichkeit vereinbart sein muss (Lesart: `offen`). -/
  befristet : Bool
  /-- Die Kündigung stützt sich allein auf eine Bildungskarenz (§ 66 Abs 3a). -/
  nurBildungskarenz : Bool
  /-- Ob der Grund vorliegt (§ 66 Abs 2, nicht erschöpfend): eine Wertung. -/
  grundVorliegend : Wertung
  /-- Ein zusätzlicher besonderer Kündigungsschutz greift (Mutterschaft, Karenz, Behinderung und weitere, siehe Kopf). -/
  besondererSchutz : Wertung

/-- Ergebnis für eine Kündigung des Dienstgebers. `nichtGeregelt`: die Schutzfrist des § 66 Abs 1 ist noch nicht erreicht; es heißt
nicht „erlaubt“. `unwirksam`: rechtsunwirksam nach § 64 Abs 3 (zur Geltendmachung siehe § 66 Abs 4, im Kopf). -/
inductive Ergebnis where
  /-- Die Schutzfrist des § 66 Abs 1 ist noch nicht erreicht. -/
  | nichtGeregelt
  /-- Rechtsunwirksam nach § 64 Abs 3. -/
  | unwirksam
  /-- Die Kündigung wirkt, weil Form, Angabe und Grund vorliegen und kein besonderer Kündigungsschutz greift. Annahme: Der Dienstgeber hat
  nicht unbegründet zugewartet (Verwirkung, siehe Kopf). -/
  | wirksam
  /-- Der Grund ist eine offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Schnittstelle: `offen` ist der einzige nicht entschiedene Ausgang. -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- Kündigung des Dienstgebers (§ 66 Abs 1 und 2, § 64 Abs 3). Reihenfolge: die Schutzfrist, dann die feststehenden Mängel (Form,
Angabe, § 66 Abs 3a, fehlender Grund), dann die Befristung (`offen`, Lesart), dann Grund und besonderer Kündigungsschutz. -/
def kuendigungsErgebnis (k : Kuendigung) : Ergebnis :=
  if k.dauerMonate < schutzfristMonate k.inBetrieb k.ausbildungZ4a then .nichtGeregelt
  else if !k.schriftlich || !k.grundAngegeben then .unwirksam
  else if k.nurBildungskarenz then .unwirksam
  else if k.grundVorliegend = .nein then .unwirksam
  else if k.befristet then .offen
  else if k.grundVorliegend = .ja ∧ k.besondererSchutz = .nein then .wirksam
  else .offen

/-- Probe (§ 11 Abs 1a, § 64 Abs 2): Eine Probe ist höchstens einen Monat; im Probeverhältnis kann jeder Teil jederzeit lösen. -/
def probeAufloesung (aufProbe : Bool) : Option Ergebnis :=
  if aufProbe then some .wirksam else none


/-- Austritt (§ 69 Abs 5): Dienstunfähigkeit ist ein ausdrücklich genannter Fall; ohne ihn bleibt es `offen`. -/
def austrittBegruendet (dienstunfaehig gesundheitUnmoeglich : Bool) : Wertung :=
  if dienstunfaehig || gesundheitUnmoeglich then .ja else .offen

/-- Der Stichtag `JJJJMMTT`: Beginn der geprüften Fassung (1. 8. 2022). -/
def geprueftAb : Nat := 20220801

/-- Ende der Geltung nach dem RIS: 30. 6. 2027 (LGBl. Nr. 68/2026, § 87 Abs 34). -/
def geltungsende : Nat := 20270630

/-- Ergebnis zu einem Stichtag: außerhalb der geprüften Geltung `none`, sonst das Ergebnis des Wortlauts. -/
def kuendigungsErgebnisAm (stichtag : Nat) (k : Kuendigung) : Option Ergebnis :=
  if stichtag < geprueftAb ∨ geltungsende < stichtag then none else some (kuendigungsErgebnis k)

/-! ## Sätze -/

/-- Die Grenzen der Staffel beidseitig (§ 67 Abs 1). -/
theorem sbglvbg_frist_grenzen :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧
    kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 23 = .monate 1 ∧ kuendigungsfrist 24 = .monate 2 ∧
    kuendigungsfrist 59 = .monate 2 ∧ kuendigungsfrist 60 = .monate 3 ∧
    kuendigungsfrist 119 = .monate 3 ∧ kuendigungsfrist 120 = .monate 4 ∧
    kuendigungsfrist 179 = .monate 4 ∧ kuendigungsfrist 180 = .monate 5 := by
  decide

/-- Monotonie der Staffel: eine längere Dauer verkürzt die Frist nie (Rangordnung `Frist.rang`). -/
theorem sbglvbg_frist_monoton (a b : Nat) (h : a ≤ b) :
    (kuendigungsfrist a).rang ≤ (kuendigungsfrist b).rang := by
  unfold kuendigungsfrist
  repeat' split
  all_goals simp only [Frist.rang]
  all_goals omega

/-- Ärzte im ersten Jahr (weniger als zwölf volle Monate): ein Monat (§ 67 Abs 2); ab dem zwölften Monat gilt wieder die Staffel. -/
theorem arzt_erstes_jahr_ein_monat : fristMitArzt 11 true = .monate 1 ∧ fristMitArzt 11 false = .wochen 2 ∧
    fristMitArzt 30 true = kuendigungsfrist 30 := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Schutzfrist: sieben Jahre in Betrieben (84 Monate), zwei Jahre sonst und bei Z 4a (24 Monate). -/
theorem schutz_sieben_zwei :
    schutzfristMonate true false = 84 ∧ schutzfristMonate false false = 24 ∧ schutzfristMonate true true = 24 := by
  decide

/-- Vor der Schutzfrist schweigt § 66 Abs 1 (`nichtGeregelt`), auch bei Formfehlern. -/
theorem nichtGeregelt_vor_schutzfrist :
    kuendigungsErgebnis { dauerMonate := 83, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .nein, besondererSchutz := .nein } = .nichtGeregelt := by
  decide

/-- Formfehler: rechtsunwirksam, nicht bis zur Feststellung wirksam (§ 64 Abs 3), auch wenn der Grund feststeht. -/
theorem formfehler_unwirksam :
    kuendigungsErgebnis { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := true, nurBildungskarenz := false, grundVorliegend := .ja, besondererSchutz := .nein } = .unwirksam := by
  decide

/-- Bildungskarenz allein ist kein Grund (§ 66 Abs 3a): `unwirksam`, auch wenn die übrigen Angaben stimmen. -/
theorem bildungskarenz_kein_grund :
    kuendigungsErgebnis { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := true, grundAngegeben := true, nurBildungskarenz := true, grundVorliegend := .ja, besondererSchutz := .nein } = .unwirksam := by
  decide

/-- Beispiel, das alle Annahmen erfüllt: 90 Monate in Betrieben, schriftlich mit Grund, Grund liegt vor: wirksam. -/
theorem sbg_beispiel_wirksam :
    kuendigungsErgebnis { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := true, grundAngegeben := true, nurBildungskarenz := false, grundVorliegend := .ja, besondererSchutz := .nein } = .wirksam := by
  decide

/-- Der Grund ist eine offene Wertung: `offen`, nicht `nein`. -/
theorem sbg_beispiel_offen :
    kuendigungsErgebnis { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := true, grundAngegeben := true, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = .offen := by
  decide

/-- Anrechnung: eine anrechenbare frühere Dienstzeit zählt zur eigenen (§ 60 Abs 10 über § 67 Abs 1). -/
theorem sbg_anrechnung_beispiel :
    fristMitAnrechnung 10 (some { monate := 14, luecke := 30, gebietskoerperschaft := true, kuendigungOderZeitablauf := true })
      = .monate 2 := by
  decide

/-- Nicht anrechenbar bei einer Lücke von 43 Tagen: Es zählt nur die eigene Dauer. -/
theorem anrechnung_luecke_43 :
    fristMitAnrechnung 10 (some { monate := 14, luecke := 43, gebietskoerperschaft := true, kuendigungOderZeitablauf := true })
      = .wochen 2 := by
  decide

/-- Greift besonderer Kündigungsschutz oder ist das offen, gibt das Modell die Kündigung nicht als wirksam aus. -/
theorem sbg_schutz_nie_wirksam (k : Kuendigung) (h : k.besondererSchutz ≠ .nein) : kuendigungsErgebnis k ≠ .wirksam := by
  unfold kuendigungsErgebnis
  repeat' split
  all_goals simp_all

/-- Mit feststehendem Schutz bleibt eine sonst wirksame Kündigung `offen`. -/
theorem sbg_schutz_offen :
    kuendigungsErgebnis { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := true, grundAngegeben := true, nurBildungskarenz := false, grundVorliegend := .ja, besondererSchutz := .ja } = .offen ∧
    kuendigungsErgebnis { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := true, grundAngegeben := true, nurBildungskarenz := false, grundVorliegend := .ja, besondererSchutz := .offen } = .offen := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Probe: jederzeit lösbar, ohne Schriftform und ohne Grund (§ 64 Abs 2). -/
theorem sbg_probe_jederzeit : probeAufloesung true = some .wirksam ∧ probeAufloesung false = none := by
  decide


/-- Ausgewiesen (entfaltet die Definition). Zweiter Fall des § 69 Abs 5: Dienstleistung ohne Schaden für die Gesundheit nicht mehr möglich: `ja`. -/
theorem sbg_austritt_gesundheit : austrittBegruendet false true = .ja := by
  decide

/-- Ausgewiesen (entfaltet die Definition). -/
theorem sbg_austritt_ohne_beispiel_offen : austrittBegruendet false false = .offen := by
  decide

/-- Nach dem Ende der Geltung (1. 7. 2027) sagt das Modell nichts: `none`. -/
theorem nach_geltungsende_none (k : Kuendigung) : kuendigungsErgebnisAm 20270701 k = none := by
  simp [kuendigungsErgebnisAm, geltungsende]

/-- Die Schutzfristen beidseitig am Ergebnis: 83 und 84 Monate in Betrieben, 23 und 24 sonst und bei einer Ausbildung nach Z 4a. -/
theorem sbg_schutzfrist_ergebnis_grenzen :
    kuendigungsErgebnis { dauerMonate := 83, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = .nichtGeregelt ∧
    kuendigungsErgebnis { dauerMonate := 84, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = .unwirksam ∧
    kuendigungsErgebnis { dauerMonate := 23, befristet := false, inBetrieb := false, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = .nichtGeregelt ∧
    kuendigungsErgebnis { dauerMonate := 24, befristet := false, inBetrieb := false, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = .unwirksam ∧
    kuendigungsErgebnis { dauerMonate := 23, befristet := false, inBetrieb := true, ausbildungZ4a := true, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = .nichtGeregelt ∧
    kuendigungsErgebnis { dauerMonate := 24, befristet := false, inBetrieb := true, ausbildungZ4a := true, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = .unwirksam := by
  decide

/-- Geltungszeitraum beidseitig: vom 1. 8. 2022 bis zum 30. 6. 2027. -/
theorem sbg_geltung_grenzen :
    kuendigungsErgebnisAm 20220731 { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = none ∧
    (kuendigungsErgebnisAm 20220801 { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein }).isSome = true ∧
    (kuendigungsErgebnisAm 20270630 { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein }).isSome = true ∧
    kuendigungsErgebnisAm 20270701 { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .offen, besondererSchutz := .nein } = none := by
  decide

/-- Arztfrist am zwölften Monat: ab zwölf vollen Monaten gilt die Staffel. -/
theorem arzt_zwoelfter_monat : fristMitArzt 12 true = .monate 1 ∧ fristMitArzt 12 true = kuendigungsfrist 12 := by
  decide

/-- Monotonie im Grund: eine entschiedene Wertung ändert ein schon entschiedenes Ergebnis nicht und macht kein entschiedenes offen. -/
theorem sbg_grund_monoton (k : Kuendigung) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => kuendigungsErgebnis { k with grundVorliegend := w }) := by
  intro a b h
  rcases h with rfl | rfl
  · cases b <;> simp only [kuendigungsErgebnis] <;> repeat' split
    all_goals first | exact Or.inl rfl | exact Or.inr rfl | simp_all
  · exact Or.inr rfl

end AustrianLawLean.SbgLVBG.Kuendigung
