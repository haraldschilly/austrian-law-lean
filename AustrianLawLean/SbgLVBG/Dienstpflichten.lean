import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Ausbildung, Telearbeit, Dienstverhinderung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 12 (`LSB40026042`),
§ 12b (`LSB40026044`) und § 12c (`LSB40026045`, alle ab 1. 8. 2022), § 16a (`LSB40029710`, ab 1. 9. 2025) und § 21
(`LSB40027116`, ab 25. 3. 2023); Verordnung ‚Erhöhung der Bezüge der Landesbediensteten – 2026‘, Gesetzesnummer 20001601, § 7
Abs 1 (`LSB40030640`, ab 1. 7. 2026). Abruf vom 31. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

Zitate:
* **§ 12 Abs 4**: „erst nach einer praktischen Verwendung im Ausmaß von zumindest neun Monaten und der Absolvierung der
  Erstorientierung erfolgen. Sie ist binnen drei Jahren ab Dienstantritt“.
* **§ 12b Abs 1**: „darf 4 % aus dem jeweiligen Gehaltsansatz des Einkommensbandes 1, Einkommensstufe 1“; **Abs 3**: „darf 3,6 %“.
* **§ 12c Abs 2**: „für die Dauer von fünf Jahren Prüfer zu bestellen“; **Abs 6**: „aus mindestens zwei Mitgliedern“.
* **§ 16a Abs 3**: „höchstens für die Dauer von zwei Jahren vereinbart werden. Verlängerungen um jeweils höchstens zwei Jahre sind
  zulässig.“ **Abs 4**: „unter Einhaltung einer Frist von einem Monat ohne Angabe von Gründen schriftlich beendet werden.“
* **§ 21 Abs 2**: „wenn er dem Dienst länger als drei Arbeitstage fernbleibt oder der Vorgesetzte oder der Leiter der Dienststelle
  es verlangt“; „spätestens drei Monate nach Beginn der Abwesenheit vom Dienst“.
* **§ 21 Abs 1**: „hat er dies ohne Verzug seinem Vorgesetzten anzuzeigen“. **§ 16a Abs 3a**: „ist dies schriftlich zu
  begründen.“
* **§ 21 Abs 5**: „verliert er für die Dauer der Säumnis den Anspruch auf seine Bezüge bzw sein Monatseinkommen, es sei denn, er
  macht glaubhaft, dass der Erfüllung dieser Verpflichtung unabwendbare Hindernisse entgegengestanden sind.“

@nicht-modelliert 20000034/p12/abs1: Erstorientierung als Dienstpflicht; ihre Absolvierung geht nur als Voraussetzung in Abs 4 ein, eine eigene Folge rechnet das Modul nicht.
@nicht-modelliert 20000034/p12/abs2: Ziel der Ausbildung ohne Rechtsfolge.
@nicht-modelliert 20000034/p12/abs3: Gliederung der Ausbildung nach Verwaltungs- und Gesundheitsbereich; vorausgesetzt ist der Verwaltungsbereich (Lesart), für den Gesundheitsbereich wird nichts gerechnet.
@nicht-modelliert 20000034/p12/abs5: Bestätigung über die Ausbildung ohne Frist.
@nicht-modelliert 20000034/p12/abs6/satz4: Nachweis anderer Art bei Behinderung; Ermessen ohne Zahl, wer darauf angewiesen ist, erhält keine Antwort.
@nicht-modelliert 20000034/p12/abs7: Verordnungsermächtigung und Zweifelsentscheidung des Dienstgebers; Inhalt der Verordnung nicht gelesen.
@nicht-modelliert 20000034/p12b/abs1/satz2: Bemessungskriterien der Verordnung.
@nicht-modelliert 20000034/p12b/abs2: Erstorientierung: Entschädigung nur bei vergleichbarer Leistung (Wertung); der Höchstbetrag gilt sinngemäß, die Vergleichbarkeit wird nicht geprüft.
@nicht-modelliert 20000034/p12b/abs3/satz1: Die Landesregierung kann, muss aber nicht, eine Entschädigung festsetzen; ob es eine Verordnung gibt, wird nicht gerechnet.
@nicht-modelliert 20000034/p12c/abs1: Ablauf der Prüfungen und Abschlussgespräch.
@nicht-modelliert 20000034/p12c/abs2/satz2: Bestellungsvoraussetzungen durch Verordnung.
@nicht-modelliert 20000034/p12c/abs4: Abberufungsgründe; die Bestellung endet dann nach Abberufung, ob ein Grund vorliegt, rechnet das Modul nicht.
@nicht-modelliert 20000034/p12c/abs5: Ende der Bestellung durch Disziplinarstrafe oder Ausscheiden; vorausgesetzt ist, dass beides nicht eingetreten ist.
@nicht-modelliert 20000034/p12c/abs6/satz1: Bestellung der Kommissionen.
@nicht-modelliert 20000034/p12c/abs7: Auswahl der Prüfer (Sollvorschrift).
@nicht-modelliert 20000034/p12c/abs8: Weisungsfreiheit und Unterrichtungsrecht.
@nicht-modelliert 20000034/p16a/abs1/s1: Mehrkosten und Dienstmittel tragen die Bediensteten, soweit sie nicht gestellt werden; kein Betrag im Gesetz.
@nicht-modelliert 20000034/p16a/abs2: Inhalt der Vereinbarung; ihre Wirksamkeit bei fehlenden Punkten regelt das Gesetz nicht.
@nicht-modelliert 20000034/p16a/abs3a/satz1: angemessene Frist der Antwort ohne Zahl und ohne Säumnisfolge.
@nicht-modelliert 20000034/p16a/abs3a/satz2: Interessen der Bediensteten sind zu berücksichtigen; Abwägung ohne Ergebnisregel.
@nicht-modelliert 20000034/p21@LSB40027116/abs2/satz2: Untersuchungspflicht auf Anordnung; ihre Verletzung läuft in die Säumnisfolge des Abs 5 (Eingabe saeumig).
@nicht-modelliert 20000034/p21@LSB40027116/abs3: Untersuchung bei Zweifeln an der Eignung; Säumnisfolge wie Abs 2.
@nicht-modelliert 20000034/p21@LSB40027116/abs4: Beiziehung von Fachärzten durch den Amtsarzt.
@nicht-modelliert 20001601/p7/abs1: Gehaltsansätze nur als Zahl des Rechenbeispiels; der Ansatz ist Eingabe basisCent.
@nicht-modelliert 20001601/p7/abs2: Gehälter der Amtsleitung ohne Bezug zu diesem Modul.

## Geltungsbeginn

Die Paragraphen gelten in den gelesenen Fassungen seit dem genannten Tag und entfallen nach § 87 Abs 34 L-VBG mit 1. 7. 2027.
Funktionen mit `stichtag` geben außerhalb dieser Zeiträume `none`. Ein Ende, das die Funktionen nennen (`abschlussEnde`,
`telearbeitEnde`), kann nach dem 30. 6. 2027 liegen; was dann mit dem Rest der Frist geschieht, ist nicht geprüft. § 12 Abs 4 gilt nach § 87 Abs 16 nur für Dienstverhältnisse, die
nach dem Inkrafttreten von LGBl. Nr. 54/2021 abgeschlossen wurden (Fassung des § 12 ab 1. 7. 2021), davor `none`. Nach § 87 Abs 18
gilt eine zuvor vereinbarte Telearbeit als Telearbeit im Sinn des § 16a.

## Lesarten

* **Drei Jahre ab Dienstantritt und die Fristen des § 16a** werden in ganzen Monaten gerechnet; die Monatsfrist der Kündigung der
  Telearbeit nach der Art der übrigen Module. Ob eine Kündigung der Vereinbarung auf ein Monatsende oder taggenau wirkt, sagt der
  Text nicht: gerechnet wird taggenau. Das Ende der Kündigungsfrist ist ein bloßer Zeitablauf und wird nicht auf einen Werktag
  verschoben (Gegenlesart: Verschiebung nach § 903 ABGB).
* **‚Länger als drei Arbeitstage‘:** vier oder mehr Arbeitstage.
* **Urlaub von mehr als drei Monaten** (§ 12c Abs 3): Der letzte Urlaubstag liegt am oder nach dem Tag, der drei Monate nach dem
  ersten dieselbe Zahl trägt.
* **Nur Verwaltungsbereich.** Die berufsbegleitende Ausbildung samt Dreijahresfrist gibt es nach § 12 Abs 3 Z 1 nur für
  Vertragsbedienstete des Verwaltungsbereichs; `ausbildungMoeglich` und `abschlussEnde` setzen das voraus. Wer die frühere
  Ausbildung nach § 87 Abs 19 fertig machte, ist nicht erfasst.
* **Prüfer** (§ 12c): Bestellungen vor dem 1. 8. 2022 sind nicht gerechnet. Die fünf Jahre können innerhalb der gelesenen
  Fassung (bis 30. 6. 2027) nicht ablaufen. Bei Bestellung am 29. 2. 2024 läge das Ende nach § 902 ABGB eher am 28. 2. 2029 als am 27. 2.;
  auch das liegt nach der Fassung.
* **Frühjahr 2020.** § 21 ist in der gelesenen Fassung erst seit 25. 3. 2023 modelliert; die Verlängerung von Fristen im Frühjahr
  2020 (COVID-19) spielt für die Funktionen dieses Moduls keine Rolle.
* **Drei Monate für die Anordnung der Untersuchung** (§ 21 Abs 2) sind eine Befristung für den Dienstgeber; nach dem rechnerischen Ende
  bis zum verschobenen Tag ist offen, ob sie sich verschiebt (beide Enden gerechnet).
* **Die Höchstbeträge des § 12b** vergleichen ohne Rundung.

## Rechtsprechung

Gesucht am 31. Dezember 2026 im RIS (Norm ‚Slbg LVBG 2000‘ bei VwGH und OGH; Suchwörter ‚Salzburg‘, ‚Vertragsbedienstete‘ und
‚Telearbeit‘ beim OGH): keine Entscheidung zu den §§ 12, 12b, 12c, 16a oder 21.

## Befunde

* **Wer die Verhinderung nicht sofort anzeigt, verliert die Bezüge für die Säumnis**, außer ein unabwendbares Hindernis wird
  glaubhaft gemacht; wird trotz Anregung keine Telearbeit vereinbart, ist das schriftlich zu begründen
  (`sbgDp_anzeige_und_ablehnung`).
* **Ohne Verpflichtung zur Datensicherheit keine Telearbeit** (`sbgDp_telearbeit_ohne_datensicherheit`). Ein Anspruch auf
  Telearbeit folgt auch aus erfüllten Bedingungen nicht: Sie ‚kann‘ nur vereinbart werden.
* **Der Prüfer bekommt höchstens 3,6 %, der Vortragende 4 % je Vortragsstunde:** Mit dem Betrag der Einkommensstufe 1 im
  Einkommensband 1 ab 1. 7. 2026 (2.550,90 €) sind das 91,83 € und 102,03 € (`sbgDp_hoechstbetraege`).

## Nicht modelliert

* § 12 Abs 6 letzter Satz (Nachweis anderer Art bei körperlicher Behinderung).
* § 12 Abs 1 bis 3, 5 und 7, § 12a, § 12b Abs 2, § 12c Abs 1, 4, 5 (Abberufung und Ende der Bestellung), 7 und 8 (Organisation, Ermessen, Verordnungen).
* § 16a Abs 2 (Inhalt der Vereinbarung), Abs 3a Satz 1 und 2 (angemessene Frist, Berücksichtigung der Interessen), die Mehrkosten und
  Dienstmittel nach dem Schlussteil des Abs 1.
* § 21 Abs 1 letzter Halbsatz (Grund bescheinigen auf Verlangen) und Abs 3 bis 4 (Zweifel an der Eignung, Heranziehung von
  Fachärzten). Die Säumnisfolge des Abs 5 gilt auch für diese Pflichten (`bezuegeBeiSaeumnis`).
* Die Höhe der Entschädigung selbst (Verordnung der Landesregierung zu § 12b). Eine Titelsuche im RIS am 1. Jänner 2027 fand keine
  solche Verordnung für das Land (nur eine für die Gemeinden); das ist kein Beleg, dass es keine gibt.
-/

-- Modultabelle: §§ 12, 12b, 12c, 16a, 21 L-VBG 2000 (Ausbildung, Prüfer, Telearbeit, Krankenmeldung) | `sbgDp_telearbeit_ohne_datensicherheit`, `sbgDp_hoechstbetraege`, `sbgDp_saeumnis`, `sbglvbg_frist_abgelaufen_bis_juni_2027`

namespace AustrianLawLean.SbgLVBG.Dienstpflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.Grundlagen.Kuendigungstermin (monatsfrist)

/-- Gilt am `stichtag` die gelesene Fassung? `ab` ist ihr Inkrafttreten; das Ende ist der 30. 6. 2027 (§ 87 Abs 34). -/
def inFassung (ab stichtag : Datum) : Bool := Datum.le ab stichtag && Datum.le stichtag ⟨2027, 6, 30⟩

/-! ## § 12: berufsbegleitende Ausbildung -/

/-- § 12 Abs 4 Satz 1: Darf die berufsbegleitende Ausbildung (außer der schriftlichen oder praktischen Arbeit) erfolgen?
@key 20000034/p12/abs4/satz1 -/
def ausbildungMoeglich (praktischeMonate : Nat) (erstorientierungAbsolviert : Bool) : Bool :=
  decide (9 ≤ praktischeMonate) && erstorientierungAbsolviert

/-- § 12 Abs 4 Satz 2: Ende der Dreijahresfrist ab Dienstantritt; `none` für vor dem 1. 7. 2021 abgeschlossene Verträge (dort die
frühere Fassung) und außerhalb der Fassung. Zwingende persönliche oder dienstliche Gründe können entgegenstehen.
@key 20000034/p12/abs4/satz2 -/
def abschlussEnde (stichtag vertragAb dienstantritt : Datum) : Option Ende :=
  if !inFassung ⟨2022, 8, 1⟩ stichtag || Datum.lt vertragAb ⟨2021, 7, 1⟩ then none
  else some (monatsfrist dienstantritt 36)

/-- § 12 Abs 4 Satz 2: Ist die Frist am `stichtag` abgelaufen, ohne dass zwingende Gründe entgegenstehen? Ob die Ausbildung
abgeschlossen ist, fragt die Funktion nicht; `offen`, wenn zwingende Gründe offen sind, und für Tage nach dem 30. 6. 2027. -/
def fristAbgelaufen (stichtag : Datum) (ende : Ende) (zwingendeGruende : Wertung) : Wertung :=
  if stichtag.jahr < 2000 || Datum.lt ⟨2027, 6, 30⟩ stichtag then .offen
  else if Datum.toTag stichtag ≤ ende.spaet then
    if Datum.toTag stichtag ≤ ende.frueh then .nein else .offen
  else match zwingendeGruende with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- § 12 Abs 6: Anrechnung anderer Ausbildungen. `dienstpruefungAndererKoerperschaft` ersetzt die Ausbildung; eine
Prüfung, die Voraussetzung der Verwendung ist, kann nicht angerechnet werden. -/
inductive Anrechnung where
  | ersetzt
  | nachErmessen
  | nichtAnrechenbar
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 6 Satz 1 bis 3. `gleichwertigeGruppe` (Satz 1): Die Dienstprüfung ist für eine entsprechende gleichwertige
Verwendungs- oder Besoldungsgruppe vorgesehen. `gleichwertigeAusbildung` (Satz 2): Mit der Anrechnung ist eine gleichwertige
Ausbildung gewährleistet. Ob Satz 3 auch die Ersetzung nach Satz 1 ausschließt, sagt der Text nicht (`offen`).
@key 20000034/p12/abs6/satz1
@key 20000034/p12/abs6/satz2
@key 20000034/p12/abs6/satz3 -/
def anrechnung (voraussetzungDerVerwendung dienstpruefungAndererKoerperschaft : Bool)
    (gleichwertigeGruppe gleichwertigeAusbildung : Wertung) : Anrechnung :=
  if voraussetzungDerVerwendung then
    if dienstpruefungAndererKoerperschaft ∧ gleichwertigeGruppe ≠ .nein then .offen else .nichtAnrechenbar
  else if dienstpruefungAndererKoerperschaft ∧ gleichwertigeGruppe = .ja then .ersetzt
  else if dienstpruefungAndererKoerperschaft ∧ gleichwertigeGruppe = .offen then .offen
  else match gleichwertigeAusbildung with
    | .ja => .nachErmessen
    | .nein => .nichtAnrechenbar
    | .offen => .offen

/-! ## § 12b und § 12c: Entschädigungen und Prüfer -/

/-- § 12b Abs 1: Entschädigung je Vortragsstunde höchstens 4 % des Gehaltsansatzes (Cent).
@key 20000034/p12b/abs1/satz1
@key 20000034/p12b/abs1/satz3 -/
def vortragsEntschaedigungZulaessig (stichtag : Datum) (oeffentlichBedienstet : Bool) (basisCent betragCent : Nat) :
    Option Bool :=
  if !inFassung ⟨2022, 8, 1⟩ stichtag || !oeffentlichBedienstet then none else some (decide (betragCent * 100 ≤ 4 * basisCent))

/-- § 12b Abs 3: Entschädigung der Prüfer höchstens 3,6 % des Gehaltsansatzes (Cent).
@key 20000034/p12b/abs3/satz2 -/
def prueferEntschaedigungZulaessig (stichtag : Datum) (basisCent betragCent : Nat) : Option Bool :=
  if !inFassung ⟨2022, 8, 1⟩ stichtag then none else some (decide (betragCent * 1000 ≤ 36 * basisCent))

/-- § 12c Abs 2: Die Bestellung zum Prüfer gilt fünf Jahre (bis zum Tag vor dem fünften Jahrestag).
@key 20000034/p12c/abs2/satz1 -/
def prueferBestellt (bestellungsTag tag : Datum) : Option Bool :=
  if !inFassung ⟨2022, 8, 1⟩ tag || Datum.lt bestellungsTag ⟨2022, 8, 1⟩ then none
  else some (Datum.le bestellungsTag tag && Datum.lt tag (Datum.plusJahre bestellungsTag 5))

/-- § 12c Abs 3: Ruht die Bestellung? `urlaub`: erster und letzter Tag eines Urlaubs, Ruhen bei mehr als drei Monaten, und nur
während dieses Urlaubs.
@key 20000034/p12c/abs3 -/
def bestellungRuht (stichtag : Datum) (disziplinarverfahren suspendiert ausserDienst praesenzOderZivildienst : Bool)
    (urlaub : Option (Datum × Datum)) : Option Bool :=
  if !inFassung ⟨2022, 8, 1⟩ stichtag then none
  else some (disziplinarverfahren || suspendiert || ausserDienst || praesenzOderZivildienst ||
    (match urlaub with
      | some (erster, letzter) =>
          Datum.le (erster.plusMonate 3) letzter && Datum.le erster stichtag && Datum.le stichtag letzter
      | none => false))

/-- § 12c Abs 6: Kommission mit mindestens zwei Mitgliedern.
@key 20000034/p12c/abs6/satz2 -/
def kommissionVollstaendig (stichtag : Datum) (mitglieder : Nat) : Option Bool :=
  if !inFassung ⟨2022, 8, 1⟩ stichtag then none else some (decide (2 ≤ mitglieder))

/-! ## § 16a: Telearbeit -/

/-- § 16a Abs 1 Z 1 bis 4 und die Vorbedingung der entgegenstehenden Interessen. -/
structure Telearbeit where
  entgegenstehendeInteressen : Wertung
  bewaehrt : Wertung
  ergebnisKontrolle : Wertung
  verpflichtungDatensicherheit : Bool
  gewaehrTechnik : Bool

/-- § 16a Abs 1, 5: Steht einer Vereinbarung nichts entgegen? Regelmäßige Telearbeit verlangt alle Bedingungen; die anlassbezogene
(nicht regelmäßige, einzelne Tage) nach Abs 5 weicht nur von der Regelmäßigkeit und von Abs 3 ab. Ein `ja` ist nie ein Anspruch.
@key 20000034/p16a/abs1/satz1
@key 20000034/p16a/abs1/z1
@key 20000034/p16a/abs1/z2
@key 20000034/p16a/abs1/z3
@key 20000034/p16a/abs1/z4
@key 20000034/p16a/abs5 -/
def telearbeitVereinbar (stichtag : Datum) (t : Telearbeit) : Option Wertung :=
  if !inFassung ⟨2025, 9, 1⟩ stichtag then none
  else some <|
    match t.entgegenstehendeInteressen, t.bewaehrt, t.ergebnisKontrolle with
    | .nein, .ja, .ja => if t.verpflichtungDatensicherheit && t.gewaehrTechnik then .ja else .nein
    | .ja, _, _ => .nein
    | _, .nein, _ => .nein
    | _, _, .nein => .nein
    | _, _, _ => if t.verpflichtungDatensicherheit && t.gewaehrTechnik then .offen else .nein

/-- § 16a Abs 3: Vereinbarung vom ersten bis zum letzten Tag höchstens zwei Jahre; anlassbezogene Telearbeit (Abs 5) ist davon
ausgenommen.
@key 20000034/p16a/abs3/satz1
@key 20000034/p16a/abs3/satz2 -/
def dauerZulaessig (regelmaessig : Bool) (erster letzter : Datum) : Option Bool :=
  if !inFassung ⟨2025, 9, 1⟩ erster then none else some (!regelmaessig || Datum.lt letzter (erster.plusJahre 2))

/-- § 16a Abs 4: ordentliche Beendigung mit einer Frist von einem Monat, schriftlich; `none` außerhalb der Fassung.
@key 20000034/p16a/abs4/satz1 -/
def telearbeitEnde (stichtag zugang : Datum) (schriftlich : Bool) : Option Datum :=
  if !inFassung ⟨2025, 9, 1⟩ stichtag || !schriftlich then none else some (zugang.plusMonate 1)

/-- § 16a Abs 4 Satz 2 und 3: Sofortiger Rücktritt des Dienstgebers bei einem Verstoß; bei Wegfall des Grundes endet die
Vereinbarung von selbst.
@key 20000034/p16a/abs4/satz2
@key 20000034/p16a/abs4/satz3 -/
def sofortBeendet (stichtag : Datum) (dienstgeberTrittZurueck verstoss grundWeggefallen : Bool) : Option Bool :=
  if !inFassung ⟨2025, 9, 1⟩ stichtag then none
  else some ((dienstgeberTrittZurueck && verstoss) || grundWeggefallen)

/-! ## § 21: Dienstverhinderung -/

/-- § 21 Abs 2 Satz 1: Ist eine ärztliche Bescheinigung vorzulegen?
@key 20000034/p21@LSB40027116/abs2/satz1 -/
def bescheinigungNoetig (stichtag : Datum) (arbeitstageFern : Nat) (verlangt : Bool) : Option Bool :=
  if !inFassung ⟨2023, 3, 25⟩ stichtag then none else some (decide (3 < arbeitstageFern) || verlangt)

/-- § 21 Abs 2 Satz 3: Ist die Anordnung der Untersuchung am `tag` rechtzeitig? Frist drei Monate nach Beginn der Abwesenheit.
@key 20000034/p21@LSB40027116/abs2/satz3 -/
def untersuchungRechtzeitig (beginn tag : Datum) : Option Wertung :=
  if !inFassung ⟨2023, 3, 25⟩ tag || beginn.jahr < 2000 then none
  else some <|
    let rechnerisch := beginn.plusMonate 3
    let e := monatsfrist beginn 3
    if Datum.toTag tag ≤ Datum.toTag rechnerisch then .ja
    else if Datum.toTag tag ≤ e.spaet then .offen
    else .nein

/-- § 21 Abs 1 mit Abs 5: Bleiben die Bezüge, wenn die Verhinderung (Krankheit oder ein anderer wichtiger Grund) dem
Vorgesetzten `ohneVerzugAngezeigt` oder nicht angezeigt wurde? Ohne Anzeige entfallen sie für die Dauer der Säumnis, außer
unabwendbare Hindernisse werden glaubhaft gemacht. `none` außerhalb der Fassung.
@key 20000034/p21@LSB40027116/abs1 -/
def bezuegeBeiAnzeige (stichtag : Datum) (ohneVerzugAngezeigt unabwendbarGlaubhaft : Wertung) : Option Wertung :=
  if !inFassung ⟨2023, 3, 25⟩ stichtag then none
  else some <|
    match ohneVerzugAngezeigt with
    | .ja => .ja
    | .nein => unabwendbarGlaubhaft
    | .offen => if unabwendbarGlaubhaft = .ja then .ja else .offen

/-- § 16a Abs 3a Satz 3: Muss der Dienstgeber schriftlich begründen, dass trotz Anregung keine Vereinbarung zustande kam?
`none` außerhalb der Fassung.
@key 20000034/p16a/abs3a/satz3 -/
def ablehnungZuBegruenden (stichtag : Datum) (angeregt vereinbart : Bool) : Option Bool :=
  if !inFassung ⟨2025, 9, 1⟩ stichtag then none else some (angeregt && !vereinbart)

/-- § 21 Abs 5: Bezüge für die Dauer der Säumnis. `none` außerhalb der Fassung.
@key 20000034/p21@LSB40027116/abs5 -/
def bezuegeBeiSaeumnis (stichtag : Datum) (saeumig : Bool) (unabwendbarGlaubhaft : Wertung) : Option Wertung :=
  if !inFassung ⟨2023, 3, 25⟩ stichtag then none
  else some <|
    if !saeumig then .ja
    else unabwendbarGlaubhaft

/-! ## Sätze -/

/-- § 16a Abs 1 Z 3: Ohne Verpflichtung zur Datensicherheit scheidet die Telearbeit aus, auch wenn alles andere offen ist. -/
theorem sbgDp_telearbeit_ohne_datensicherheit (s : Datum) (t : Telearbeit) (h : inFassung ⟨2025, 9, 1⟩ s = true)
    (hv : t.verpflichtungDatensicherheit = false) : telearbeitVereinbar s t = some .nein := by
  cases hi : t.entgegenstehendeInteressen <;> cases hb : t.bewaehrt <;> cases he : t.ergebnisKontrolle <;>
    simp [telearbeitVereinbar, h, hv, hi, hb, he]

/-- Bei Säumnis ohne unabwendbares Hindernis entfallen die Bezüge. -/
theorem sbgDp_saeumnis (s : Datum) (h : inFassung ⟨2023, 3, 25⟩ s = true) :
    bezuegeBeiSaeumnis s true .nein = some .nein ∧ ∀ w, bezuegeBeiSaeumnis s false w = some .ja := by
  refine ⟨by simp [bezuegeBeiSaeumnis, h], fun w => by simp [bezuegeBeiSaeumnis, h]⟩

/-- Wer die Verhinderung sofort anzeigt, behält die Bezüge; wer es ohne unabwendbares Hindernis nicht tut, verliert sie;
ist die Anregung zur Telearbeit abgelehnt, ist zu begründen, sonst nicht. -/
theorem sbgDp_anzeige_und_ablehnung :
    bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .ja .nein = some .ja ∧ bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .nein .nein = some .nein ∧
    bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .nein .ja = some .ja ∧ bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .nein .offen = some .offen ∧
    bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .offen .ja = some .ja ∧ bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .offen .nein = some .offen ∧
    bezuegeBeiAnzeige ⟨2023, 3, 24⟩ .ja .ja = none ∧ bezuegeBeiAnzeige ⟨2027, 7, 1⟩ .ja .ja = none ∧
    ablehnungZuBegruenden ⟨2027, 1, 1⟩ true false = some true ∧ ablehnungZuBegruenden ⟨2027, 1, 1⟩ true true = some false ∧
    ablehnungZuBegruenden ⟨2027, 1, 1⟩ false false = some false ∧ ablehnungZuBegruenden ⟨2025, 8, 31⟩ true false = none ∧
    ablehnungZuBegruenden ⟨2025, 9, 1⟩ true false = some true ∧ bezuegeBeiAnzeige ⟨2023, 3, 25⟩ .ja .ja = some .ja := by
  decide +kernel

/-- Die Höchstbeträge mit 2.550,90 € aus der Bezügeverordnung 2026 (Einkommensband 1, Stufe 1). -/
theorem sbgDp_hoechstbetraege :
    vortragsEntschaedigungZulaessig ⟨2027, 1, 1⟩ true 255090 10203 = some true ∧
    vortragsEntschaedigungZulaessig ⟨2027, 1, 1⟩ true 255090 10204 = some false ∧
    prueferEntschaedigungZulaessig ⟨2027, 1, 1⟩ 255090 9183 = some true ∧
    prueferEntschaedigungZulaessig ⟨2027, 1, 1⟩ 255090 9184 = some false ∧
    vortragsEntschaedigungZulaessig ⟨2022, 7, 31⟩ true 255090 1 = none ∧
    vortragsEntschaedigungZulaessig ⟨2027, 1, 1⟩ false 255090 20000 = none := by decide +kernel

/-- Je höher der Ansatz, desto mehr ist zulässig. -/
theorem sbgDp_hoechstbetraege_monoton (s : Datum) (o : Bool) (a b v : Nat) (h : a ≤ b)
    (hz : vortragsEntschaedigungZulaessig s o a v = some true) : vortragsEntschaedigungZulaessig s o b v = some true := by
  unfold vortragsEntschaedigungZulaessig at hz ⊢
  split at hz
  · cases hz
  · rename_i hs
    rw [ite_eq_right hs]
    simp only [Option.some.injEq, decide_eq_true_eq] at hz ⊢
    omega

def musterTele : Telearbeit :=
  { entgegenstehendeInteressen := .nein, bewaehrt := .ja, ergebnisKontrolle := .ja, verpflichtungDatensicherheit := true,
    gewaehrTechnik := true }

theorem sbgDp_telearbeit_beispiele :
    telearbeitVereinbar ⟨2027, 1, 1⟩ musterTele = some .ja ∧
    telearbeitVereinbar ⟨2027, 1, 1⟩ { musterTele with gewaehrTechnik := false } = some .nein ∧
    telearbeitVereinbar ⟨2027, 1, 1⟩ { musterTele with bewaehrt := .offen } = some .offen ∧
    telearbeitVereinbar ⟨2027, 1, 1⟩ { musterTele with entgegenstehendeInteressen := .ja } = some .nein ∧
    telearbeitVereinbar ⟨2027, 1, 1⟩ { musterTele with ergebnisKontrolle := .nein } = some .nein ∧
    telearbeitVereinbar ⟨2025, 8, 31⟩ musterTele = none ∧ telearbeitVereinbar ⟨2027, 7, 1⟩ musterTele = none ∧
    dauerZulaessig true ⟨2027, 1, 1⟩ ⟨2028, 12, 31⟩ = some true ∧
    dauerZulaessig true ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ = some false ∧ dauerZulaessig false ⟨2027, 1, 1⟩ ⟨2029, 12, 31⟩ = some true ∧
    dauerZulaessig true ⟨2025, 8, 31⟩ ⟨2026, 1, 1⟩ = none ∧
    telearbeitEnde ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true = some ⟨2027, 2, 4⟩ ∧
    telearbeitEnde ⟨2027, 1, 30⟩ ⟨2027, 1, 30⟩ true = some ⟨2027, 2, 28⟩ ∧
    telearbeitEnde ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ false = none ∧
    sofortBeendet ⟨2027, 1, 1⟩ true true false = some true ∧ sofortBeendet ⟨2027, 1, 1⟩ false true false = some false ∧
    sofortBeendet ⟨2027, 1, 1⟩ false false true = some true ∧ sofortBeendet ⟨2025, 8, 31⟩ true true true = none := by
  decide +kernel

theorem sbgDp_ausbildung_beispiele :
    ausbildungMoeglich 9 true = true ∧ ausbildungMoeglich 8 true = false ∧ ausbildungMoeglich 9 false = false ∧
    abschlussEnde ⟨2027, 1, 1⟩ ⟨2021, 6, 30⟩ ⟨2024, 1, 2⟩ = none ∧
    abschlussEnde ⟨2027, 1, 1⟩ ⟨2021, 7, 1⟩ ⟨2024, 1, 4⟩ = some (.am (Datum.toTag ⟨2027, 1, 4⟩)) ∧
    fristAbgelaufen ⟨2027, 1, 4⟩ (.am (Datum.toTag ⟨2027, 1, 4⟩)) .nein = .nein ∧
    fristAbgelaufen ⟨2027, 1, 5⟩ (.am (Datum.toTag ⟨2027, 1, 4⟩)) .nein = .ja ∧
    fristAbgelaufen ⟨2027, 1, 5⟩ (.am (Datum.toTag ⟨2027, 1, 4⟩)) .ja = .nein ∧
    fristAbgelaufen ⟨2027, 1, 5⟩ (.am (Datum.toTag ⟨2027, 1, 4⟩)) .offen = .offen ∧
    anrechnung true true .ja .ja = .offen ∧ anrechnung true true .nein .ja = .nichtAnrechenbar ∧
    anrechnung true false .ja .ja = .nichtAnrechenbar ∧ anrechnung false true .ja .nein = .ersetzt ∧
    anrechnung false true .nein .ja = .nachErmessen ∧ anrechnung false true .nein .nein = .nichtAnrechenbar ∧
    anrechnung false true .offen .ja = .offen ∧ anrechnung false false .nein .ja = .nachErmessen ∧
    anrechnung false false .nein .offen = .offen := by decide +kernel

theorem sbgDp_pruefer_beispiele :
    prueferBestellt ⟨2022, 9, 1⟩ ⟨2027, 6, 30⟩ = some true ∧ prueferBestellt ⟨2022, 8, 1⟩ ⟨2027, 6, 30⟩ = some true ∧
    prueferBestellt ⟨2022, 9, 1⟩ ⟨2022, 8, 31⟩ = some false ∧ prueferBestellt ⟨2022, 7, 31⟩ ⟨2027, 1, 1⟩ = none ∧
    bestellungRuht ⟨2027, 1, 1⟩ false false false false (some (⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩)) = some false ∧
    bestellungRuht ⟨2027, 1, 1⟩ false false false false (some (⟨2027, 1, 1⟩, ⟨2027, 4, 1⟩)) = some true ∧
    bestellungRuht ⟨2027, 1, 1⟩ false false false false (some (⟨2027, 5, 1⟩, ⟨2027, 9, 30⟩)) = some false ∧
    bestellungRuht ⟨2027, 1, 1⟩ false false false false (some (⟨2026, 8, 1⟩, ⟨2026, 12, 31⟩)) = some false ∧
    bestellungRuht ⟨2027, 1, 1⟩ true false false false none = some true ∧
    bestellungRuht ⟨2027, 1, 1⟩ false true false false none = some true ∧
    bestellungRuht ⟨2027, 1, 1⟩ false false true false none = some true ∧
    bestellungRuht ⟨2027, 1, 1⟩ false false false true none = some true ∧
    kommissionVollstaendig ⟨2027, 1, 1⟩ 2 = some true ∧ kommissionVollstaendig ⟨2027, 1, 1⟩ 1 = some false := by decide +kernel

theorem sbgDp_krankmeldung_beispiele :
    bescheinigungNoetig ⟨2027, 1, 1⟩ 3 false = some false ∧ bescheinigungNoetig ⟨2027, 1, 1⟩ 4 false = some true ∧
    bescheinigungNoetig ⟨2027, 1, 1⟩ 1 true = some true ∧ bescheinigungNoetig ⟨2023, 3, 24⟩ 4 true = none ∧
    untersuchungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ = some .ja ∧
    untersuchungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ = some .offen ∧
    untersuchungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 4, 6⟩ = some .nein ∧
    untersuchungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ = none ∧
    bezuegeBeiSaeumnis ⟨2027, 1, 1⟩ true .ja = some .ja ∧ bezuegeBeiSaeumnis ⟨2027, 1, 1⟩ true .offen = some .offen ∧
    bezuegeBeiSaeumnis ⟨2023, 3, 24⟩ true .nein = none := by decide +kernel

example : telearbeitVereinbar ⟨2027, 2, 1⟩ { musterTele with verpflichtungDatensicherheit := false } = some .nein :=
  sbgDp_telearbeit_ohne_datensicherheit _ _ (by decide) rfl

example : bezuegeBeiSaeumnis ⟨2027, 2, 1⟩ true .nein = some .nein := (sbgDp_saeumnis _ (by decide)).1

example : vortragsEntschaedigungZulaessig ⟨2027, 1, 1⟩ true 300000 10000 = some true :=
  sbgDp_hoechstbetraege_monoton _ true 255090 300000 10000 (by decide) (by decide +kernel)

/-- Ob eine Ausbildungsfrist abgelaufen ist, wird ab 1. Juli 2027 nicht mehr beantwortet. -/
theorem sbglvbg_frist_abgelaufen_bis_juni_2027 :
    fristAbgelaufen ⟨2027, 6, 30⟩ (.am (Datum.toTag ⟨2027, 1, 4⟩)) .nein = .ja ∧
    fristAbgelaufen ⟨2027, 7, 1⟩ (.am (Datum.toTag ⟨2027, 1, 4⟩)) .nein = .offen := by decide +kernel

/-- Ränder: vor 2000 offen, ab 2000 gerechnet; zwischen frühem und spätem Fristende offen. -/
example :
    fristAbgelaufen ⟨1999, 12, 31⟩ (.am (Datum.toTag ⟨1999, 1, 4⟩)) .nein = .offen ∧
    fristAbgelaufen ⟨2000, 1, 1⟩ (.am (Datum.toTag ⟨1999, 1, 4⟩)) .nein = .ja ∧
    fristAbgelaufen ⟨2027, 1, 5⟩ (.offen (Datum.toTag ⟨2027, 1, 4⟩) (Datum.toTag ⟨2027, 1, 5⟩)) .nein = .offen := by
  decide +kernel

end AustrianLawLean.SbgLVBG.Dienstpflichten
