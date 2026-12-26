import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Anfall, Auszahlung, Verjährung, Übergenuss (§§ 20, 21, 21a, 21b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 20 (`LOO40003776`, seit 1. 9. 2002), § 21 (`LOO40007967`,
seit 1. 8. 2007), § 21a (`LOO40003778`, seit 1. 9. 2002), § 21b (`LOO40010078`, seit 1. 10. 2009), Abruf vom 26. Dezember 2026.
Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 20 Abs 1**: „Die nachstehenden Absätze gelten nur für Vertragsbedienstete, auf die das Oö. GG 2001 nicht anzuwenden ist.“
  (ebenso § 21 Abs 1, § 21a Abs 1 und § 21b Abs 1).
* **§ 20 Abs 3**, letzter Satz: „für die ersten drei Monate dieses Zeitraumes hat die Einrechnung zu unterbleiben.“
* **§ 21 Abs 1a**: „am 15. jedes Monats oder, wenn dieser Tag kein Arbeitstag ist, am vorhergehenden Arbeitstag für den laufenden
  Kalendermonat, spätestens aber am Ende des Dienstverhältnisses auszuzahlen“.
* **§ 21 Abs 2**, Satz 3: „Scheidet ein Vertragsbediensteter vor Ablauf eines Kalendervierteljahres aus dem Dienstverhältnis aus, so ist
  die Sonderzahlung binnen einem Monat nach Beendigung des Dienstverhältnisses auszubezahlen.“
* **§ 21a Abs 3**, Z 1: „wenn der Vertragsbedienstete innerhalb von drei Monaten nach Erhalt einer endgültigen abschlägigen Entscheidung
  des Dienstgebers keine Klage einbringt“.
* **§ 21b Abs 2**: „Zu Unrecht empfangene Leistungen (Übergenüsse) sind, soweit sie nicht im guten Glauben empfangen worden sind, dem
  Land zu ersetzen.“

## Geltungsbeginn

Die Fassungen vor den oben genannten Tagen sind nicht verglichen; die Auszahlungstage, `unterbrechungBleibt` und `ersatzpflichtig`
prüfen den maßgeblichen Tag und geben davor `none`; die Rechenhilfen `anteil`, `austrittsentgelt` und `sonderzahlungBeiAusscheiden` prüfen
nichts.
Sonderregeln zur Verjährung: § 82 Abs 5 und § 84 Abs 5 rechnen bestimmte Zeiträume nicht an (Vorrückungsstichtag, Vordienstzeiten in
der europäischen Integration); das Modell kennt sie nicht (Eingabe `nochNichtVerjaehrt`).

## Rechtsprechung

Abgefragt am 26. 12. 2026 (`ris.py judikatur`): Rechtssätze zu § 21a (Justiz, Vwgh) kein Treffer. OGH 9 ObA 13/21h, 29. 4. 2021
(ECLI:AT:OGH0002:2021:009OBA00013.21H.0429.000) spricht zu § 21a Abs 2 nur am Rand (kein Wertungswiderspruch zu § 51 Abs 6).

## Befunde

* **Nicht für alle.** Die vier Paragraphen gelten nur, wenn das Oö. GG 2001 nicht anzuwenden ist; die Funktionen mit der Eingabe
  `gg2001` geben dann `none`.
* **Zahltag.** Fällt der 15. auf Samstag, Sonntag oder Feiertag, wird am Arbeitstag davor ausbezahlt
  (`auszahltag_beispiele`).
* **Unterbrechung der Verjährung fällt weg**, wenn nach einer Ablehnung oder nach zwölf Monaten Schweigen nicht binnen drei Monaten
  geklagt wird (`ooe_lvbg_unterbrechung_beispiele`).

## Lesarten

* **Arbeitstag**: nicht Samstag, Sonntag oder Feiertag (`ARG.Feiertage`); der Karfreitag zählt als Arbeitstag, weil § 83 Abs 2
  Dienstzeiteinschränkungen zum Karfreitag für nichtig erklärt.
* **Klagefristen** (§ 21a Abs 3): Art 5 EuFrÜb wie bei Handlungsfristen; bei offener Notifikation des Karfreitags zwischen zwei Tagen.
* **Frühjahr 2020:** Die drei Monate sind eine Frist, in der bei Gericht zu klagen ist; die Zeit vom 22. März bis 30. April 2020 wird nach
  § 2 1. COVID-19-JuBG nicht eingerechnet (`Grundlagen.HemmungFruehjahr2020`). Die zwölf Monate des Dienstgebers sind keine solche Frist.
* **‚Binnen einem Monat nach Beendigung‘** (§ 21 Abs 2): der Tag im folgenden Monat (`Datum.plusMonate`), ohne Verschiebung.

## Nicht modelliert

* Geltung: § 2 (ausgenommene Gruppen) ist vorausgesetzt; die Auszahlung der Jahresentlohnung der Vertragslehrer II L (§ 67) ist eine eigene Regel.
* § 20 Abs 2 und 5 (Wirksamwerden von Änderungen, Kinderbeihilfe sinngemäß), § 20 Abs 1a (Beginn mit Dienstantritt als Tatsache).
* § 21 Abs 1a Halbsatz 2 (vorzeitige Auszahlung), Abs 4 bis 6 (Konto, Überweisung ins Ausland).
* § 21a Abs 1a und 2: Fristdauer und Hemmung nach dem ABGB (nur `nochNichtVerjaehrt`).
* § 21b Abs 3 bis 6 (Abzug, Raten, Rang, Stundung, Verminderung beim Tod).
-/

-- Modultabelle: §§ 20, 21, 21a, 21b OÖ LVBG, Auszahlung, Verjährung, Übergenuss | `auszahltag_beispiele`, `ooe_lvbg_unterbrechung_beispiele`

namespace AustrianLawLean.OoeLVBG.Auszahlung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Die modellierte Fassung des § 21 gilt seit 1. 8. 2007. -/
def stichtag21 : Datum := ⟨2007, 8, 1⟩

/-- Die modellierte Fassung des § 21a gilt seit 1. 9. 2002. -/
def stichtag21a : Datum := ⟨2002, 9, 1⟩

/-- Die modellierte Fassung des § 21b gilt seit 1. 10. 2009. -/
def stichtag21b : Datum := ⟨2009, 10, 1⟩

/-- Ein freier Tag für die Auszahlung: Samstag, Sonntag oder Feiertag. -/
def keinArbeitstag (t : Nat) : Bool :=
  decide (5 ≤ (Datum.ofTag t).wochentag) || ARG.Feiertage.istFeiertag (Datum.ofTag t)

/-- § 21 Abs 1a und 2: der Auszahlungstag, der vorhergehende Arbeitstag, wenn `tag` keiner ist. -/
def vorhergehenderArbeitstag (tag : Datum) : Datum :=
  Datum.ofTag (rueckVerschiebeP keinArbeitstag 10 tag.toTag)

/-- § 21 Abs 1a: der Auszahlungstag des Monatsentgelts und der Kinderbeihilfe: der 15. des Monats (oder der Arbeitstag davor), aber
    spätestens das Ende des Dienstverhältnisses. `none`: Oö. GG 2001 anzuwenden oder Monat vor August 2007.
    @key 10000420/p21/abs1a
    @nicht-modelliert 10000420/p20/abs1: Geltung nur ohne Oö. GG 2001; als Eingabe `gg2001` in den Funktionen mit diesem Parameter geführt
    @nicht-modelliert 10000420/p20/abs1a: Beginn des Entgeltanspruchs mit dem Dienstantritt; nicht bearbeitet
    @nicht-modelliert 10000420/p20/abs2: Wirksamkeitstag bei Änderungen des Monatsentgelts; nicht bearbeitet
    @nicht-modelliert 10000420/p20/abs5: sinngemäße Anwendung auf die Kinderbeihilfe; nicht bearbeitet
    @nicht-modelliert 10000420/p21/abs1: Geltung nur ohne Oö. GG 2001; als Eingabe `gg2001` geführt
    @nicht-modelliert 10000420/p21/abs3: entfallen
    @nicht-modelliert 10000420/p21/abs4: Pflicht zum Konto, Kontoführung und Gebühren; nicht bearbeitet
    @nicht-modelliert 10000420/p21/abs5: Zeitpunkt der Gutschrift bei Überweisung; nicht bearbeitet
    @nicht-modelliert 10000420/p21/abs6: Überweisung ins Ausland; nicht bearbeitet -/
def auszahltagEntgelt (gg2001 : Bool) (jahr monat : Nat) (ende : Option Datum) : Option Datum :=
  if gg2001 ∨ Datum.lt ⟨jahr, monat, 15⟩ stichtag21 = true then none
  else
    let t := vorhergehenderArbeitstag ⟨jahr, monat, 15⟩
    some (match ende with
      | some e => if Datum.lt e t = true then e else t
      | none => t)

/-- § 21 Abs 2: der Auszahlungstag der Sonderzahlung eines Kalendervierteljahres (1 bis 4): 15. März, Juni, September, November, oder der
    Arbeitstag davor. `none`: Oö. GG 2001, Quartal außer 1 bis 4 oder vor 2008. @key 10000420/p21/abs2 -/
def auszahltagSonderzahlung (gg2001 : Bool) (jahr quartal : Nat) : Option Datum :=
  if gg2001 ∨ jahr < 2008 then none
  else
    match quartal with
    | 1 => some (vorhergehenderArbeitstag ⟨jahr, 3, 15⟩)
    | 2 => some (vorhergehenderArbeitstag ⟨jahr, 6, 15⟩)
    | 3 => some (vorhergehenderArbeitstag ⟨jahr, 9, 15⟩)
    | 4 => some (vorhergehenderArbeitstag ⟨jahr, 11, 15⟩)
    | _ => none

/-- § 21 Abs 2 Satz 3: beim Ausscheiden vor Ablauf des Vierteljahres binnen einem Monat nach Beendigung. -/
def sonderzahlungBeiAusscheiden (beendigung : Datum) : Datum := beendigung.plusMonate 1

/-- § 20 Abs 4: der Anteil eines Monatsentgelts (in Cent) für `tage` Kalendertage eines Monats mit `tageImMonat` Tagen. Keine Rundung:
    der Text nennt keine. `none`: unmögliche Eingabe (kein Tag im Monat oder mehr Tage als der Monat hat). @key 10000420/p20/abs4 -/
def anteil (monatsentgeltCent tage tageImMonat : Nat) : Option Rat :=
  if tageImMonat = 0 ∨ tageImMonat < tage then none
  else some ((monatsentgeltCent : Rat) * (tage : Rat) / (tageImMonat : Rat))

/-- § 20 Abs 3 Satz 2 und 3: das Entgelt bei einem vom Dienstgeber verschuldeten vorzeitigen Austritt für die Monate bis zum
    hypothetischen Ende. `erspart` sind die je Monat einzurechnenden Beträge; die ersten drei Monate bleiben unberührt.
    @key 10000420/p20/abs3/satz2 @key 10000420/p20/abs3/z2
    @nicht-modelliert 10000420/p20/abs3/satz1: Ende des Entgeltanspruchs mit dem Dienstverhältnis; das Ende ist Eingabe (`auszahltagEntgelt`), eine eigene Rechnung gibt es nicht
    @nicht-modelliert 10000420/p20/abs3/z1: das hypothetische Ende eines befristeten Dienstverhältnisses ist Eingabe: die Zahl der Monate in `erspart` -/
def austrittsentgelt (monatsentgeltCent : Nat) (erspart : List Nat) : Nat :=
  (erspart.zipIdx.map fun (e, i) => if i < 3 then monatsentgeltCent else monatsentgeltCent - e).sum

/-- § 21b Abs 2: Ersatz eines Übergenusses. `gutglaeubig` ist eine Wertung; `none`: Oö. GG 2001 oder Empfang vor dem 1. 10. 2009.
    @key 10000420/p21b/abs2
    @nicht-modelliert 10000420/p21b/abs1: Geltung nur ohne Oö. GG 2001; als Eingabe `gg2001` geführt
    @nicht-modelliert 10000420/p21b/abs3: Hereinbringung durch Abzug, Raten und Gerichtsweg; nicht bearbeitet
    @nicht-modelliert 10000420/p21b/abs4: Vorrang der Ersatzforderung; nicht bearbeitet
    @nicht-modelliert 10000420/p21b/abs5: Stundung und Abstandnahme (Ermessen); nicht bearbeitet
    @nicht-modelliert 10000420/p21b/abs6: Kürzung einmaliger Leistungen beim Tod; nicht bearbeitet -/
def ersatzpflichtig (gg2001 : Bool) (empfang : Datum) (gutglaeubig : Wertung) : Option Wertung :=
  if gg2001 ∨ Datum.lt empfang stichtag21b = true then none else some (Wertung.nicht gutglaeubig)

/-- § 21a Abs 2 und 3: Angaben zu einem schriftlich geltend gemachten Anspruch. -/
structure Geltendmachung where
  /-- Tag der schriftlichen Geltendmachung. -/
  geltend : Datum
  /-- War der Anspruch dabei noch nicht verjährt? -/
  nochNichtVerjaehrt : Wertung
  /-- Tag, an dem eine endgültige abschlägige Entscheidung zugegangen ist. -/
  abschlaegig : Option Datum
  /-- Tag, an dem eine endgültige stattgebende Entscheidung zugegangen ist. -/
  stattgegeben : Option Datum
  /-- Tag der Klage. -/
  klage : Option Datum

/-- Ist die Klage bis zum Ende von drei Monaten nach `ab` eingebracht (nach Art 5 EuFrÜb verschoben, mit der Hemmung im Frühjahr 2020)? Ohne
    Klage: `offen`, solange die Frist am Tag `heute` läuft, danach `nein`. -/
def klageNach (klage : Option Datum) (ab heute : Datum) (k : Fristkalender) : Wertung :=
  let e := HemmungFruehjahr2020.endeMonate .zivilrecht k ab (fun d => d.plusMonate 3)
  match klage with
  | some t => e.rechtzeitig t.toTag
  | none => Wertung.und (e.rechtzeitig heute.toTag) .offen

/-- § 21a Abs 2 und 3: Bleibt die Unterbrechung durch die schriftliche Geltendmachung bestehen (am Tag `heute`)? Z 1: drei Monate nach
    abschlägiger Entscheidung; Z 2: keine Entscheidung binnen zwölf Monaten und keine Klage binnen drei Monaten danach. Ein Zuerkennen
    binnen zwölf Monaten nimmt die Unterbrechung nicht weg; ein späteres ändert an Z 2 nichts (Lesart). `none`: Oö. GG 2001 oder Geltendmachung vor dem 1. 9. 2002.
    @key 10000420/p21a/abs2 @key 10000420/p21a/abs3
    @nicht-modelliert 10000420/p21a/abs1: Geltung nur ohne Oö. GG 2001; als Eingabe `gg2001` geführt
    @nicht-modelliert 10000420/p21a/abs1a: Verweis auf die Verjährung des ABGB; nur als Eingabe `nochNichtVerjaehrt` -/
def unterbrechungBleibt (gg2001 : Bool) (g : Geltendmachung) (heute : Datum) (k : Fristkalender) : Option Wertung :=
  if gg2001 ∨ Datum.lt g.geltend stichtag21a = true then none
  else
    let jahr := g.geltend.plusJahre 1
    let zuSpaetEntschieden : Bool :=
      (match g.abschlaegig with | some d => Datum.lt jahr d | none => true) &&
      (match g.stattgegeben with | some d => Datum.lt jahr d | none => true)
    let z2 : Wertung := if zuSpaetEntschieden && Datum.lt jahr heute then klageNach g.klage jahr heute k else .ja
    let z1 : Wertung := match g.abschlaegig with
      | some d => klageNach g.klage d heute k
      | none => .ja
    some (Wertung.und g.nochNichtVerjaehrt (Wertung.und z1 z2))

/-! ## Sätze -/

/-- § 21 Abs 1a: 15. 11. 2026 ist ein Sonntag, also 13. 11.; 15. 8. 2026 (Feiertag, Samstag) also 14. 8.; ein Arbeitstag bleibt. -/
theorem auszahltag_beispiele :
    auszahltagEntgelt false 2026 11 none = some ⟨2026, 11, 13⟩ ∧
    auszahltagEntgelt false 2026 8 none = some ⟨2026, 8, 14⟩ ∧
    auszahltagEntgelt false 2026 7 none = some ⟨2026, 7, 15⟩ ∧
    auszahltagEntgelt false 2026 3 none = some ⟨2026, 3, 13⟩ ∧
    auszahltagEntgelt false 2026 7 (some ⟨2026, 7, 10⟩) = some ⟨2026, 7, 10⟩ ∧
    auszahltagEntgelt true 2026 7 none = none ∧
    auszahltagEntgelt false 2007 7 none = none := by decide +kernel

/-- § 21 Abs 2: die vier Termine der Sonderzahlung 2026 (15. März ein Sonntag, 15. November ein Sonntag). -/
theorem sonderzahlung_beispiele :
    auszahltagSonderzahlung false 2026 1 = some ⟨2026, 3, 13⟩ ∧
    auszahltagSonderzahlung false 2026 2 = some ⟨2026, 6, 15⟩ ∧
    auszahltagSonderzahlung false 2026 3 = some ⟨2026, 9, 15⟩ ∧
    auszahltagSonderzahlung false 2026 4 = some ⟨2026, 11, 13⟩ ∧
    auszahltagSonderzahlung false 2026 5 = none ∧
    auszahltagSonderzahlung true 2026 1 = none ∧
    sonderzahlungBeiAusscheiden ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ := by decide +kernel

/-- § 20 Abs 4 und 3: Anteil für 10 von 31 Tagen bei 3 100 Euro; die ersten drei Monate ohne Einrechnung, der vierte mit, nie unter 0. -/
theorem anteil_und_austritt :
    anteil 310000 10 31 = some 100000 ∧ anteil 310000 32 31 = none ∧ anteil 310000 0 0 = none ∧
    austrittsentgelt 100 [100, 100, 100, 30] = 370 ∧
    austrittsentgelt 100 [0, 0, 0, 500] = 300 ∧
    austrittsentgelt 100 [] = 0 := by decide +kernel

/-- § 20 Abs 3: Ohne Einsparungen ist das Austrittsentgelt das Entgelt der Monate. -/
theorem austritt_ohne_einsparung (m : Nat) : austrittsentgelt m [0, 0, 0, 0] = 4 * m := by
  simp [austrittsentgelt, List.zipIdx]; omega

example : austrittsentgelt 250000 [0, 0, 0, 0] = 1000000 := austritt_ohne_einsparung _

/-- Ein Muster: Geltendmachung am 1. 2. 2026. -/
def muster : Geltendmachung :=
  { geltend := ⟨2026, 2, 1⟩, nochNichtVerjaehrt := .ja, abschlaegig := none, stattgegeben := none, klage := none }

/-- § 21a Abs 3: Klage drei Monate nach Ablehnung; zwölf Monate Schweigen und drei weitere; Zuerkennung schadet nicht; verjährt bei der
    Geltendmachung: keine Unterbrechung; offen, solange eine Frist läuft und noch nicht geklagt ist, danach nein. -/
theorem ooe_lvbg_unterbrechung_beispiele :
    unterbrechungBleibt false { muster with abschlaegig := some ⟨2026, 4, 1⟩, klage := some ⟨2026, 7, 1⟩ } ⟨2026, 8, 1⟩
      (argKalender .offen) = some .ja ∧
    unterbrechungBleibt false { muster with abschlaegig := some ⟨2026, 4, 1⟩, klage := some ⟨2026, 7, 2⟩ } ⟨2026, 8, 1⟩
      (argKalender .offen) = some .nein ∧
    unterbrechungBleibt false { muster with abschlaegig := some ⟨2026, 4, 1⟩ } ⟨2026, 8, 1⟩ (argKalender .offen) = some .nein ∧
    unterbrechungBleibt false { muster with abschlaegig := some ⟨2026, 4, 1⟩ } ⟨2026, 5, 1⟩ (argKalender .offen) = some .offen ∧
    unterbrechungBleibt false muster ⟨2027, 1, 31⟩ (argKalender .offen) = some .ja ∧
    unterbrechungBleibt false muster ⟨2027, 5, 3⟩ (argKalender .offen) = some .offen ∧
    unterbrechungBleibt false muster ⟨2027, 5, 4⟩ (argKalender .offen) = some .nein ∧
    unterbrechungBleibt false { muster with klage := some ⟨2027, 5, 3⟩ } ⟨2027, 6, 1⟩ (argKalender .offen) = some .ja ∧
    unterbrechungBleibt false { muster with klage := some ⟨2027, 5, 4⟩ } ⟨2027, 6, 1⟩ (argKalender .offen) = some .nein ∧
    unterbrechungBleibt false { muster with stattgegeben := some ⟨2026, 3, 1⟩ } ⟨2028, 1, 1⟩ (argKalender .offen) = some .ja ∧
    unterbrechungBleibt false { muster with nochNichtVerjaehrt := .nein } ⟨2026, 3, 1⟩ (argKalender .offen) = some .nein ∧
    unterbrechungBleibt true muster ⟨2026, 3, 1⟩ (argKalender .offen) = none := by decide +kernel

/-- § 21a Abs 3 mit § 2 1. COVID-19-JuBG: Ablehnung am 1. Februar 2020, die drei Monate werden um 40 Tage länger (10. Juni 2020); eine
    Klage am 1. Juni 2020 ist rechtzeitig, am 11. Juni nicht. -/
theorem klagefrist_2020 :
    unterbrechungBleibt false { muster with geltend := ⟨2019, 12, 1⟩, abschlaegig := some ⟨2020, 2, 1⟩, klage := some ⟨2020, 6, 1⟩ }
      ⟨2020, 7, 1⟩ (argKalender .offen) = some .ja ∧
    unterbrechungBleibt false { muster with geltend := ⟨2019, 12, 1⟩, abschlaegig := some ⟨2020, 2, 1⟩, klage := some ⟨2020, 6, 10⟩ }
      ⟨2020, 7, 1⟩ (argKalender .offen) = some .ja ∧
    unterbrechungBleibt false { muster with geltend := ⟨2019, 12, 1⟩, abschlaegig := some ⟨2020, 2, 1⟩, klage := some ⟨2020, 6, 11⟩ }
      ⟨2020, 7, 1⟩ (argKalender .offen) = some .nein := by decide +kernel

/-- § 21b Abs 2: guter Glaube schützt, offen bleibt offen. -/
theorem uebergenuss_beispiele :
    ersatzpflichtig false ⟨2026, 1, 1⟩ .ja = some .nein ∧ ersatzpflichtig false ⟨2026, 1, 1⟩ .nein = some .ja ∧
    ersatzpflichtig false ⟨2026, 1, 1⟩ .offen = some .offen ∧ ersatzpflichtig true ⟨2026, 1, 1⟩ .nein = none ∧
    ersatzpflichtig false ⟨2009, 9, 30⟩ .nein = none := by decide

/-! Grenztage und Randwerte -/
example : (anteil 300000 30 30).isSome = true := by decide +kernel

end AustrianLawLean.OoeLVBG.Auszahlung
