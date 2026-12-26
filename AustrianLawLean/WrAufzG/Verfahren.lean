import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Aufzugsgesetz 2006: wesentliche Änderung, Verfahren bis zum Betrieb, Übergang (§§ 3, 5 bis 8, 21, 26)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Landesrecht, Fassung vom 26. Dezember 2026 (Gesetzesnummer 20000022), CC BY 4.0. § 3 (`LWI40016309`),
§ 5 (`LWI40016311`), § 6 (`LWI40016312`), § 8 (`LWI40016313`), § 21 (`LWI40016322`), § 26 (`LWI40016342`), alle ab
14. November 2023; § 7 (`LWI40000539`, ab 1. Jänner 2014).

Zitate (wörtlich):
* **§ 3 Abs 4:** „Folgende Änderungen von Aufzügen sind wesentlich:“ … „1. die Erhöhung der Nennlast oder der Masse des
  Lastträgers um mehr als 10 vH; 2. die Erhöhung der Nenngeschwindigkeit um mehr als 10 vH; 3. die Erhöhung der Förderhöhe
  um mehr als 0,25 m; 4. die Erhöhung der Anzahl oder die Änderung der Lage der Schachtzugänge (Höhenänderungen bis 0,25 m
  bleiben unberücksichtigt)“.
* **§ 5 Abs 3:** „Nach Vorliegen des Gutachtens über die Vorprüfung darf mit der Bauausführung des Aufzuges begonnen werden.“
* **§ 7 Abs 3:** „Einer Anzeige bedürfen nicht: 1. andere als wesentliche Änderungen eines Aufzuges; 2. der Austausch
  gleichartiger Bauteile eines Aufzuges.“
* **§ 8:** „so ist der Betrieb des neu errichteten oder wesentlich geänderten Aufzuges zulässig“.
* **§ 21 Abs 1:** „Bei Vorliegen einer bereits rechtskräftig erteilten Baubewilligung ist für die Erstattung einer Anzeige nach
  § 7 der Anschluss eines Gutachtens über die Abnahmeprüfung gemäß § 6 Abs. 4 ausreichend“.
* **§ 26 Abs 2:** „Die Anforderungen des § 9 Abs. 16 Z 1 zweiter Satz gelten nur für Treppenschrägaufzüge, wenn diese nach dem
  Inkrafttreten der Novelle LGBl. für Wien Nr. 28/2023 neu errichtet werden.“

## Annahmen und Lesarten

1. **Geschlossene Aufzählung.** § 3 Abs 4 und 5 zählen die wesentlichen Änderungen auf (‚Folgende Änderungen … sind wesentlich‘);
   das Modell behandelt eine nicht aufgezählte Änderung eines Aufzugs nicht. Der Austausch gleichartiger Bauteile ist nach § 7
   Abs 3 Z 2 ohne Anzeige und im Modell nicht wesentlich, solange er keinen Tatbestand des Abs 4 erfüllt.
2. **Nur Erhöhungen.** Z 1 bis 3 nennen nur die Erhöhung; eine Verringerung erfüllt diese Ziffern nicht (sie kann aber unter eine
   andere Ziffer fallen, etwa Z 10 oder Z 13).
3. **Z 4, Höhenänderungen.** Eine reine Höhenänderung eines Schachtzugangs bis 250 mm bleibt unberücksichtigt, jede andere
   Lageänderung zählt.
4. **§ 6 Abs 4 Z 2.** Buchstabe a gilt für neu errichtete, Buchstabe b für umgebaute, schon vor dem Umbau CE-gekennzeichnete
   Aufzüge; für den Umbau eines Aufzugs ohne CE-Kennzeichnung verlangt Z 2 nichts (Lesart).
5. **§ 26.** ‚Bestehend‘ ist, was vor dem 14. November 2023 errichtet war.

6. **Eine Änderung je Aufruf.** `wesentlich` prüft die genannte Art der Änderung. Ein Umbau kann mehrere Ziffern berühren: Wer
   etwa einen Schachtzugang entfallen lässt, erfüllt nicht die Erhöhung der Anzahl, kann aber die Lage ändern (Z 4), Schutzräume
   verringern (Z 10) oder die Zugänglichkeit einschränken (Z 13); dafür sind diese Arten eigens einzugeben.
7. **Anwendungsbereich** nach § 1 ist vorausgesetzt.

## Geltungsbeginn

Gerechnet wird ab dem 14. November 2023 (LGBl. Nr. 28/2023). Die Fassung davor (§ 3 `LWI40000535`) kannte nur die Ziffern 1 bis
14 des § 3 Abs 4: Z 15 (Ort des Antriebs oder der Steuerung) ist neu, die übrigen lauteten im Wesentlichen gleich (‚Fahrkorb‘
statt ‚Lastträger‘). § 5 kannte die Entscheidung der Marktüberwachungsbehörde nicht, § 6 nur die gesetzmäßige Ausführung und die
Mängelfreiheit, § 8 verlangte nicht ausdrücklich die vollständige Belegung. Für davor liegende Tage geben die Funktionen mit Stichtag `none`; `abnahmeGutachtenGenuegt`, `auflageEntfaellt` und
`novellenanforderungGilt` prüfen keinen.
Nach § 26 Abs 1 gelten für Verfahren, die am 14. November 2023 anhängig waren, die bisherigen Bestimmungen; die Verfahrensfunktionen
setzen voraus, dass das Verfahren später begonnen hat.

## Rechtsprechung

Abfrage ‚AufzugsG Wr 2006‘ (Vwgh: 2 Treffer, Lvwg: 5 Treffer): VwGH 10. Dezember 2025, Ra 2022/05/0150 (ECLI:AT:VWGH:2025:RA2022050150.L03,
Grundrechte im Strafverfahren), VwGH 17. Dezember 2015, Ra 2015/05/0080 (ECLI:AT:VWGH:2015:RA2015050080.L01, Maßnahmen zu § 22);
keiner betrifft §§ 3, 5 bis 8, 21 oder 26. Die Entscheidungen des Verwaltungsgerichts Wien betreffen
vor allem §§ 13 und 22; VGW-011/030/33336/2014 nennt auch §§ 1, 17 und 20.

## Spannungen

Keine bekannt.

## Befunde

* Eine Verringerung der Förderhöhe erfüllt in Wien keine der Ziffern 1 bis 3 (`foerderhoehe_senken_nicht_wesentlich`); in Tirol ist
  dieselbe Änderung wesentlich (`TirAufzHG.Verfahren.tir_wien_foerderhoehe_senken`).
* Die Altfälle mit rechtskräftiger Baubewilligung brauchen für die Anzeige nur das Gutachten über die Abnahmeprüfung, wenn während
  der Bauausführung nichts Wesentliches geändert wurde und das Gutachten darauf Bezug nimmt.

## Nicht modelliert

* § 4 (Inhalt der Unterlagen), § 9 (technische Anforderungen), § 21 Abs 2 bis 4 (Fortgelten von Befähigungen und Bewilligungen
  ohne eigene Rechnung), Abs 6 (steht als Prüfstichtag in `WrAufzG.Pruefung`).
* §§ 16a bis 19 (Berufsanerkennung, Behörden), § 25.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5 bis 8, 21, 26 Wiener Aufzugsgesetz 2006 (wesentliche Änderung, Vorprüfung, Abnahme, Anzeige, Übergang) | `wesentlich`, `foerderhoehe_senken_nicht_wesentlich`, `auflageEntfaellt`

namespace AustrianLawLean.WrAufzG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung (LGBl. Nr. 28/2023). -/
def fassungAb : Datum := ⟨2023, 11, 14⟩

/-! ## Wesentliche Änderungen (§ 3 Abs 4 und 5) -/

/-- Änderungen an einem Aufzug, je mit den Maßen, die der Text nennt (Gewichte in Kilogramm, Geschwindigkeit in Millimetern je
    Sekunde, Längen in Millimetern). -/
inductive Aenderung where
  /-- Z 1: Nennlast oder Masse des Lastträgers, alt und neu. -/
  | nennlastOderMasse (alt neu : Nat)
  /-- Z 2: Nenngeschwindigkeit. -/
  | nenngeschwindigkeit (alt neu : Nat)
  /-- Z 3: Förderhöhe. -/
  | foerderhoehe (altMm neuMm : Nat)
  /-- Z 4: Anzahl der Schachtzugänge. -/
  | anzahlZugaenge (alt neu : Nat)
  /-- Z 4: Lage eines Zugangs; `nurHoehe` mit der Höhenänderung in Millimetern, sonst jede andere Lageänderung. -/
  | zugangHoehe (mm : Nat)
  | zugangLageSonst
  /-- Z 5: Art der Schachttüren; begehbare Flächen beeinträchtigt oder Brandschutzausführung geändert. -/
  | schachttuerArt (flaechenOderBrandschutz : Bool)
  /-- Z 6: Abmessungen der Schachttüren, Abweichung in Millimetern. -/
  | schachttuerMass (abweichungMm : Nat)
  /-- Z 7 bis 9: Art der Benützung, Antriebsart, Lage der Gegengewichtsfahrbahn. -/
  | benuetzungsart
  | antriebsart
  | gegengewichtsbahn
  /-- Z 10: Schachtkopfhöhe oder Schachtgrubentiefe. -/
  | schachtmass (schutzraumVerringert : Bool)
  /-- Z 11 und 12: Triebwerks- oder Rollenraum, Lage, Entfall, Zugang, Maße. -/
  | triebwerksraum
  /-- Z 13: Einschränkung der Zugänglichkeit zu Ladestellen. -/
  | zugaenglichkeit
  /-- Z 14: Beanspruchung von Schacht und Gebäude gegenüber den Angaben bei der Errichtung. -/
  | beanspruchung (errichtung neu : Nat)
  /-- Z 15: Ort des Antriebs oder der Steuerung. -/
  | antriebsOderSteuerungsort
  /-- § 7 Abs 3 Z 2: Austausch gleichartiger Bauteile. -/
  | gleichartigerAustausch
  deriving DecidableEq, Repr

/-- Die Prüfung nach § 3 Abs 4 Z 1 bis 15 ohne Stichtag. ‚Mehr als 10 vH‘ heißt `10 * neu > 11 * alt`. -/
def erfuelltZiffer : Aenderung → Bool
  | .nennlastOderMasse a n => decide (10 * n > 11 * a)
  | .nenngeschwindigkeit a n => decide (10 * n > 11 * a)
  | .foerderhoehe a n => decide (n > a + 250)
  | .anzahlZugaenge a n => decide (n > a)
  | .zugangHoehe mm => decide (mm > 250)
  | .zugangLageSonst => true
  | .schachttuerArt b => b
  | .schachttuerMass mm => decide (mm > 50)
  | .benuetzungsart => true
  | .antriebsart => true
  | .gegengewichtsbahn => true
  | .schachtmass v => v
  | .triebwerksraum => true
  | .zugaenglichkeit => true
  | .beanspruchung a n => decide (10 * n > 11 * a)
  | .antriebsOderSteuerungsort => true
  | .gleichartigerAustausch => false

/-- Ob eine Änderung eines Aufzugs am Tag `stichtag` wesentlich ist (§ 3 Abs 4); `none` vor dem 14. November 2023. -/
def wesentlich (stichtag : Datum) (a : Aenderung) : Option Bool :=
  if stichtag.lt fassungAb then none else some (erfuelltZiffer a)

/-- Änderungen von Fahrtreppen und Fahrsteigen (§ 3 Abs 5): vier wesentliche, sonstige nicht aufgezählt. -/
inductive Fahrtreppe where
  | geschwindigkeit
  | traggeruest
  | balustrade
  | einbauort
  | gleichartigerAustausch
  deriving DecidableEq, Repr

/-- § 3 Abs 5. -/
def fahrtreppeWesentlich (stichtag : Datum) : Fahrtreppe → Option Bool
  | a => if stichtag.lt fassungAb then none else some (match a with
    | .gleichartigerAustausch => false
    | _ => true)

/-- § 3 Abs 3 und § 7 Abs 1 und 3: eine Anzeige braucht die Errichtung und die wesentliche Änderung, sonst nichts. -/
def anzeigepflichtig (stichtag : Datum) (neuErrichtet : Bool) (a : Aenderung) : Option Bool :=
  (wesentlich stichtag a).map (fun w => neuErrichtet || w)

/-! ## Vorprüfung, Abnahmeprüfung, Betrieb (§§ 5, 6, 8) -/

/-- § 5 Abs 2 und 3: Wird das Gutachten über die Vorprüfung ausgestellt? Nur, wenn das Gesetz eingehalten ist und bei einem neuen
    Personenaufzug mit verringerten Schutzräumen die Entscheidung der Marktüberwachungsbehörde vorliegt. Erst mit dem Gutachten
    darf mit der Bauausführung begonnen werden (§ 5 Abs 2); das rechnet diese Funktion nicht. -/
def vorpruefungsgutachten (stichtag : Datum) (gesetzEingehalten neuerPersonenaufzugVerringerterSchutzraum entscheidungVorhanden :
    Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (gesetzEingehalten && (!neuerPersonenaufzugVerringerterSchutzraum || entscheidungVorhanden))

/-- Woran § 6 Abs 4 Z 2 unterscheidet. -/
inductive Anlage where
  | neu
  | umbauVorherCE
  | umbauOhneCE
  deriving DecidableEq, Repr

/-- Die Feststellungen des Aufzugsprüfers nach § 6 Abs 4 Z 1 bis 5. -/
structure Abnahme where
  gesetzEingehalten : Bool
  anlage : Anlage
  /-- EU- oder EG-Konformitätserklärung des Montagebetriebs (Neubau) bzw. seine Konformitätserklärung (Umbau). -/
  konformitaetserklaerung : Bool
  ceKennzeichnung : Bool
  betriebsanleitung : Bool
  /-- Neuer Personenaufzug mit verringerten Schutzräumen jenseits der Endstellungen (Z 4). -/
  verringerterSchutzraum : Bool
  marktueberwachung : Bool
  maengelfrei : Bool

/-- § 6 Abs 4: Das Gutachten über die Abnahmeprüfung ist auszustellen, wenn alle Ziffern erfüllt sind. -/
def abnahmeGutachten (stichtag : Datum) (a : Abnahme) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (a.gesetzEingehalten
    && (a.anlage == .umbauOhneCE || (a.konformitaetserklaerung && a.ceKennzeichnung))
    && a.betriebsanleitung
    && (!(a.anlage == .neu && a.verringerterSchutzraum) || a.marktueberwachung)
    && a.maengelfrei)

/-- § 8: Zulässig ist der Betrieb mit der vollständig belegten Anzeige nach § 7 samt Abnahmegutachten. Eine Wartefrist kennt der
    Text nicht. Wird vorher betrieben, ist zu sperren (§ 13 Abs 3 Z 5; von der sofortigen Sperre kann nach Abs 3a abgesehen werden). -/
def betriebZulaessig (stichtag : Datum) (anzeigeVollstaendig gutachtenAngeschlossen : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none else some (anzeigeVollstaendig && gutachtenAngeschlossen)

/-! ## Übergang (§§ 21 und 26) -/

/-- § 21 Abs 1 Satz 3: Beim Altverfahren mit rechtskräftiger Baubewilligung (vor dem Inkrafttreten des Gesetzes) genügt das
    Gutachten über die Abnahmeprüfung, wenn während der Bauausführung nichts Wesentliches geändert wurde und das Gutachten darauf
    ausdrücklich Bezug nimmt. `false` heißt: die Erleichterung greift nicht, es gilt § 7 Abs 1. -/
def abnahmeGutachtenGenuegt (altbewilligung wesentlichGeaendert gutachtenNimmtBezug : Bool) : Bool :=
  altbewilligung && !wesentlichGeaendert && gutachtenNimmtBezug

/-- § 21 Abs 5: die Auflagen alter Bewilligungsbescheide, die wegfallen können. -/
inductive Auflage where
  /-- Namhaftmachung oder Wohnort von Aufzugswärtern. -/
  | waerterNamhaftmachung
  /-- Hinweistafeln, wer im Falle einer Notbefreiung zu verständigen ist. -/
  | hinweistafeln
  /-- Parallele Notrufeinrichtungen in Stiegenhäusern oder Einheiten. -/
  | paralleleNotrufe
  /-- Schlüsselkästchen im Zugang zu Triebwerksräumen, falls durch einen Schlüsseltresor beim Liegenschaftszugang ersetzt. -/
  | schluesselkaestchen (tresorErsetzt : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 21 Abs 5: Für bestehende Aufzüge mit Fernnotrufsystem nach dem Stand der Technik und Notbefreiung durch ein
    Betreuungsunternehmen (§ 15) finden die genannten Auflagen keine Anwendung mehr. -/
def auflageEntfaellt (bestehend fernnotrufStandDerTechnik befreiungDurchUnternehmen : Bool) (a : Auflage) : Bool :=
  bestehend && fernnotrufStandDerTechnik && befreiungDurchUnternehmen && (match a with
    | .waerterNamhaftmachung => true
    | .hinweistafeln => true
    | .paralleleNotrufe => true
    | .schluesselkaestchen t => t
    | .sonstige => false)

/-- § 26 Abs 2 bis 4: Die Anforderungen des § 9 Abs 16 Z 1 zweiter Satz, § 12 Abs 3a Z 11 und Abs 3b Z 9 gelten nur für
    Anlagen, die nach dem Inkrafttreten der Novelle neu errichtet werden. Dass die Anlage zu der Art gehört, für die die jeweilige
    Anforderung geschrieben ist, ist vorausgesetzt. -/
def novellenanforderungGilt (errichtet : Datum) : Bool := !errichtet.lt fassungAb

/-! ## Sätze -/

/-- § 3 Abs 4 Z 3: Wer die Förderhöhe verringert oder gleich lässt, erfüllt Z 3 nie. -/
theorem foerderhoehe_senken_nicht_wesentlich (stichtag : Datum) (alt neu : Nat) (h : stichtag.lt fassungAb = false) (hn : neu ≤ alt) :
    wesentlich stichtag (.foerderhoehe alt neu) = some false := by
  simp [wesentlich, h, erfuelltZiffer]; omega

/-- § 3 Abs 4 Z 1: Ist eine Erhöhung wesentlich, so ist es auch jede größere. -/
theorem nennlast_monoton (stichtag : Datum) (a n m : Nat) (h : wesentlich stichtag (.nennlastOderMasse a n) = some true) (hm : n ≤ m) :
    wesentlich stichtag (.nennlastOderMasse a m) = some true := by
  simp [wesentlich, erfuelltZiffer] at h ⊢
  exact ⟨h.1, by omega⟩

/-- § 3 Abs 3 und § 7: Eine Neuerrichtung ist immer anzeigepflichtig. -/
theorem neuerrichtung_immer_anzeige (stichtag : Datum) (a : Aenderung) (h : stichtag.lt fassungAb = false) :
    anzeigepflichtig stichtag true a = some true := by
  simp [anzeigepflichtig, wesentlich, h]

/-- § 6 Abs 4 Z 5: Ohne Mängelfreiheit gibt es kein Abnahmegutachten. -/
theorem kein_gutachten_mit_mangel (stichtag : Datum) (a : Abnahme) (h : stichtag.lt fassungAb = false) (hm : a.maengelfrei = false) :
    abnahmeGutachten stichtag a = some false := by
  simp [abnahmeGutachten, h, hm]

/-- § 21 Abs 5: Ohne Betreuungsunternehmen für die Notbefreiung bleibt jede Auflage aufrecht. -/
theorem auflage_bleibt_ohne_unternehmen (b f : Bool) (a : Auflage) : auflageEntfaellt b f false a = false := by
  simp [auflageEntfaellt]

/-! ## Beispiele -/

example : wesentlich ⟨2027, 1, 1⟩ (.nennlastOderMasse 1000 1100) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.nennlastOderMasse 1000 1101) = some true := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.foerderhoehe 9000 9250) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.foerderhoehe 9000 9251) = some true := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.zugangHoehe 250) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.zugangHoehe 251) = some true := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.schachttuerMass 50) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.schachttuerMass 51) = some true := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.nenngeschwindigkeit 1000 1101) = some true := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.anzahlZugaenge 4 3) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.anzahlZugaenge 4 5) = some true := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.beanspruchung 100 110) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.schachtmass false) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.schachttuerArt false) = some false := by decide
example : wesentlich ⟨2027, 1, 1⟩ .gleichartigerAustausch = some false := by decide
example : wesentlich ⟨2023, 11, 13⟩ .antriebsart = none := by decide
example : wesentlich ⟨2023, 11, 14⟩ .antriebsOderSteuerungsort = some true := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ .balustrade = some true := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ .gleichartigerAustausch = some false := by decide
example : vorpruefungsgutachten ⟨2027, 1, 1⟩ true true false = some false := by decide
example : vorpruefungsgutachten ⟨2027, 1, 1⟩ true false false = some true := by decide

/-- Musterfall: ein neuer Aufzug mit allen Nachweisen. -/
def musterAbnahme : Abnahme := ⟨true, .neu, true, true, true, false, false, true⟩

example : abnahmeGutachten ⟨2027, 1, 1⟩ musterAbnahme = some true := by decide
example : abnahmeGutachten ⟨2027, 1, 1⟩ { musterAbnahme with ceKennzeichnung := false } = some false := by decide
example : abnahmeGutachten ⟨2027, 1, 1⟩
    { musterAbnahme with anlage := .umbauOhneCE, ceKennzeichnung := false, konformitaetserklaerung := false }
    = some true := by decide
example : abnahmeGutachten ⟨2027, 1, 1⟩ { musterAbnahme with verringerterSchutzraum := true } = some false := by decide
example : abnahmeGutachten ⟨2027, 1, 1⟩ { musterAbnahme with anlage := .umbauVorherCE, verringerterSchutzraum := true }
    = some true := by decide
example : abnahmeGutachten ⟨2027, 1, 1⟩ { musterAbnahme with betriebsanleitung := false } = some false := by decide
example : abnahmeGutachten ⟨2027, 1, 1⟩ { musterAbnahme with gesetzEingehalten := false } = some false := by decide
example : betriebZulaessig ⟨2027, 1, 1⟩ true true = some true := by decide
example : betriebZulaessig ⟨2027, 1, 1⟩ false true = some false := by decide
example : betriebZulaessig ⟨2027, 1, 1⟩ true false = some false := by decide
example : abnahmeGutachtenGenuegt true false true = true := by decide
example : abnahmeGutachtenGenuegt true true true = false := by decide
example : abnahmeGutachtenGenuegt true false false = false := by decide
example : auflageEntfaellt true true true .hinweistafeln = true := by decide
example : auflageEntfaellt true true true (.schluesselkaestchen false) = false := by decide
example : auflageEntfaellt true true true .sonstige = false := by decide
example : auflageEntfaellt false true true .paralleleNotrufe = false := by decide
example : novellenanforderungGilt ⟨2023, 11, 13⟩ = false := by decide
example : novellenanforderungGilt ⟨2023, 11, 14⟩ = true := by decide

end AustrianLawLean.WrAufzG.Verfahren
