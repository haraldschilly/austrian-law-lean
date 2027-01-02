import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.FristendeWerktag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Dienstrechtsgesetz 1994: Übertritt und Versetzung in den Ruhestand, Korridorpension, Wiederaufnahme (§§ 13 bis 16)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 20000360, Fassung: RIS, geltende Fassung am 2. Jänner 2027. § 13 (LKT40015346, ab 1. Jänner 2025), § 14
(LKT40015347, ab 1. März 2021), § 15a (LKT40013376), § 15b (LKT40020702, ab 1. Jänner 2026), § 16 (LKT40013378). Gelesen sind
auch die früheren Fassungen LKT40013373 (§ 13, bis 31. Dezember 2023), LKT40018551 (§ 13, 2024), LKT40013374 (§ 14),
LKT40013377, LKT40015349 und LKT40018553 (§ 15b) sowie die Übergangsbestimmung zu § 15b Abs 1, 4 und 5 in Anlage 11
Abs 3 und 4 (Wirksamwerden nach dem 1. Jänner 2026). Personenkreis: Beamte des Landes Kärnten, nicht Vertragsbedienstete und
nicht Landeslehrer (§ 1 Abs 4).

## Geltungsbeginn

Landesrecht ist im RIS erst ab 2020 historisch erfasst. § 13: Wer nach der früheren Fassung vor dem 1. Jänner 2025 übergetreten
wäre (Geburtsjahr bis 1959), trat mit Jahresende über; ab Geburtsjahr 1960 gilt der Monat der Vollendung des 65. Lebensjahres.
§ 15b: Die Wartezeit und die Widerrufsfrist hängen an der Fassung; gerechnet wird mit dem Tag der Erklärung und dem Wirksamwerden.

## Quellen

§ 13 Abs 1: „Der Beamte tritt mit Ablauf des Monats, in dem er sein 65. Lebensjahr vollendet, in den Ruhestand“. Abs 2: „Der
Aufschub darf jeweils höchstens für ein Jahr ausgesprochen werden. Ein Aufschub über den Ablauf des 70. Jahres nach dem Jahr der
Geburt des Beamten ist nicht zulässig.“

§ 14 Abs 1: „wenn er dauernd dienstunfähig ist“. Abs 5: „mit Ablauf des Monats, in dem die Entscheidung über die Versetzung in den
Ruhestand rechtskräftig wird, oder mit Ablauf des darin festgesetzten späteren Monatsletzten wirksam“.

§ 15a Abs 1 Z 1: „zum Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand seinen 780. Lebensmonat vollendet hat“.

§ 15b Abs 1: „frühestens mit Ablauf des Monats bewirken, in dem er sein 63. Lebensjahr vollendet“. Abs 2: „frühestens jedoch mit
Ablauf des sechsten Monats, der der Abgabe der Erklärung folgt“. Abs 5: „eine ruhegenussfähige Gesamtdienstzeit von 504 Monaten“.

§ 16 Abs 2: „Die Wiederaufnahme ist nur zulässig, wenn der Beamte das 60. Lebensjahr noch nicht vollendet hat“. Abs 3: „spätestens
zwei Wochen nach Rechtskraft der Entscheidung“.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "DienstrechtsG Krnt 1994 §14" --gericht Vwgh --text` (24 Rechtssätze); für §§ 13,
15a, 15b und 16 je 0 Treffer.
* Zu § 14 verlangt der VwGH, dass die Dienstbehörde die Zuweisung eines mindestens gleichwertigen Arbeitsplatzes prüft, und
  verwehrt die Ruhestandsversetzung, wenn die Dauer der Dienstunfähigkeit allein darauf beruht, dass der Vorgesetzte gebotene
  Fürsorgemaßnahmen unterlassen hat. Das Modell führt dafür zwei Eingaben (`ersatzarbeitsplatzGeprueft`, `dauerNurDurchUnterlassen`).

## Lesarten

* **Vollendung eines Lebensjahres** (Tag vor dem Geburtstag oder Geburtstag): Hängt der Monat davon ab (Geburt am Ersten), ist das
  Ergebnis `none` oder `offen`.
* **Lebensmonat:** vollendet am Monatstag der Geburt im Zielmonat oder am Vortag; dieselbe Behandlung.
* **Wartezeit bei einer Erklärung vor 2025, die ab 2025 wirkt:** Eine Übergangsregel dazu ist nicht gefunden; wo die Fassungen
  verschieden ausgehen, ist die Antwort `offen`.
* **Widerrufsfrist:** Maßgeblich ist die Fassung am Tag des Widerrufs.

## Befunde

* **Lücke in der Übergangstabelle zu § 15b (`korridor_luecke_30_juni_1965`):** Die erste Zeile lautet ‚Vor dem 30. Juni 1965‘, die
  zweite beginnt am 1. Juli 1965. Wer am 30. Juni 1965 geboren ist, fällt in keine Zeile; das Modell antwortet dort `none`.
* **Überschneidung in der Tabelle zu § 15a (`amtswegig_ueberschneidung`):** Der 2. Jänner 1953 steht in der Zeile ‚Bis 2.1.1953‘
  (738) und in der Zeile ‚2.1.1953 – 1.3.1953‘ (739).

## Nicht modelliert

§ 15 (Versetzung durch Erklärung, bis 31. Dezember 2024 in Kraft; Wortlaut nicht gelesen), § 14 Abs 2 und 4 (entfallen), § 15a und § 15b während der Maßnahmen nach § 114 nur als Aufschub (Inhalt des § 114 nicht
modelliert); der Widerruf während einer solchen Maßnahme ist jederzeit möglich und steht als Eingabe. Die Rahmenzeit nach § 82
für Erklärende (Anlage zum Übergang, Abs 5) steht in `KtnDRG.Freistellungen`.
-/

-- Modultabelle: §§ 13 bis 16 K-DRG 1994 (Ruhestand der Kärntner Landesbeamten, Korridorpension, Übergangstabellen) | `korridor_luecke_30_juni_1965`, `korridor_ab_1972`

set_option autoImplicit false

namespace AustrianLawLean.KtnDRG.Ruhestand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Monate seit Jahr 0: Jänner eines Jahres ist `jahr * 12`. -/
def monatsIndex (d : Datum) : Nat := d.jahr * 12 + d.monat - 1

/-- Der Monat, in dem das `n`-te Lebensjahr vollendet wird; `none`, wenn die Zählweise entscheidet. -/
def vollendungsMonat (geburt : Datum) (n : Nat) : Option Nat :=
  Vollendung.eindeutig (fun l => monatsIndex (Vollendung.tag l geburt n))

/-- **§ 13 Abs 1:** Monat, mit dessen Ablauf der Übertritt eintritt. Bis Geburtsjahr 1959 nach der früheren Fassung mit Ende des
    65. Jahres nach dem Geburtsjahr, ab 1960 mit Ablauf des Monats der Vollendung des 65. Lebensjahres. Bis Jahrgang 1954
    (Übertritt vor 2020, Wortlaut nicht erfasst) `none`.
    @key 20000360/p13@LKT40015346/abs1 -/
def uebertrittMonat (geburt : Datum) : Option Nat :=
  if geburt.jahr ≤ 1954 then none
  else if geburt.jahr ≤ 1959 then some ((geburt.jahr + 65) * 12 + 11) else vollendungsMonat geburt 65

/-- **§ 13 Abs 2:** Ein Aufschub: wichtiges dienstliches Interesse, höchstens zwölf Monate je Ausspruch, nicht über den Ablauf des
    70. Jahres nach dem Geburtsjahr. `endMonat` ist der Monat, bis zu dessen Ablauf aufgeschoben wird.
    @key 20000360/p13@LKT40015346/abs2 -/
def aufschubZulaessig (geburt : Datum) (dauerMonate endMonat : Nat) (interesse : Wertung) : Wertung :=
  interesse.und (Wertung.ofBool (decide (dauerMonate ≤ 12 ∧ endMonat ≤ (geburt.jahr + 70) * 12 + 11)))

/-- Tatsachen und Wertungen zur Dienstunfähigkeit nach § 14 Abs 1 und 3. -/
structure Dienstfaehigkeit where
  kannAufgabenNichtErfuellen : Wertung
  gleichwertigerArbeitsplatz : Wertung
  dortErfuellbar : Wertung
  billigerweiseZumutbar : Wertung
  dauernd : Wertung
  /-- Hat die Behörde die Zuweisung eines anderen Arbeitsplatzes geprüft (VwGH zu § 14 Abs 3)? -/
  ersatzarbeitsplatzGeprueft : Wertung
  /-- Beruht die Dauer allein auf unterlassener Fürsorge des Vorgesetzten (VwGH zu § 14)? -/
  dauerNurDurchUnterlassen : Wertung

/-- **§ 14 Abs 3:** dienstunfähig, wer die Aufgaben nicht erfüllen kann und keinen mindestens gleichwertigen, erfüllbaren und
    zumutbaren Arbeitsplatz erhalten kann.
    @key 20000360/p14@LKT40015347/abs3
    @nicht-modelliert 20000360/p14@LKT40015347/abs2: entfallen.
    @nicht-modelliert 20000360/p14@LKT40015347/abs4: entfallen. -/
def dienstunfaehig (f : Dienstfaehigkeit) : Wertung :=
  f.kannAufgabenNichtErfuellen.und
    (f.gleichwertigerArbeitsplatz.und (f.dortErfuellbar.und f.billigerweiseZumutbar)).nicht

/-- **§ 14 Abs 1:** Voraussetzung der Versetzung: dauernd dienstunfähig. Die Rechtsprechung verlangt die Prüfung eines anderen
    Arbeitsplatzes und schließt eine Dauer aus, die allein auf unterlassener Fürsorge beruht.
    @key 20000360/p14@LKT40015347/abs1 -/
def versetzungWegenDienstunfaehigkeit (f : Dienstfaehigkeit) : Wertung :=
  (dienstunfaehig f).und (f.dauernd.und (f.ersatzarbeitsplatzGeprueft.und f.dauerNurDurchUnterlassen.nicht))

/-- **§ 14 Abs 5 und 6:** Wirksam mit Ablauf des Monats der Rechtskraft oder eines darin festgesetzten späteren Monats; während
    einer Maßnahme nach § 114 tritt die Wirkung nicht ein (`none`: Ende der Maßnahme offen).
    @key 20000360/p14@LKT40015347/abs5
    @key 20000360/p14@LKT40015347/abs6 -/
def wirksamMonat (rechtskraft : Nat) (festgesetzt : Option Nat) (massnahmeLaeuft : Bool) : Option Nat :=
  if massnahmeLaeuft then none else some (max rechtskraft (festgesetzt.getD rechtskraft))

/-- Frühester Monat, mit dessen Ablauf der Übertritt nach § 13 in Betracht kommt (bei Geburt am Ersten der Vormonat; bis
    Geburtsjahr 1959 das Jahresende). Nach ihm ist eine Versetzung höchstens `offen`. -/
def uebertrittSperreAb (geburt : Datum) : Nat :=
  if geburt.jahr ≤ 1959 then (geburt.jahr + 65) * 12 + 11
  else monatsIndex (Datum.vortag (Datum.plusJahre geburt 65))

/-! ## § 15a: Versetzung von Amts wegen -/

/-- **§ 15a Abs 4:** Der Lebensmonat, der an die Stelle des 780. tritt. `none` für den 2. Jänner 1953, der in zwei Zeilen steht. -/
def amtswegigLebensmonat (geburt : Datum) : Option Nat :=
  if geburt = ⟨1953, 1, 2⟩ then none
  else if geburt.lt ⟨1953, 1, 2⟩ then some 738
  else
    let m := (geburt.jahr - 1953) * 12 + geburt.monat - 1
    let m' := if geburt.tag = 1 then m - 1 else m
    some (min (739 + m' / 2) 780)

/-- Ist der `n`-te Lebensmonat mit Ablauf des Monats `wirksam` vollendet? Vollendung am Monatstag oder am Vortag. -/
def lebensmonatVollendet (geburt : Datum) (n wirksam : Nat) : Wertung :=
  let t := Datum.plusMonate geburt n
  if monatsIndex t ≤ wirksam then .ja
  else if monatsIndex (Datum.vortag t) ≤ wirksam then .offen else .nein

/-- **§ 15a Abs 1:** dienstliches Interesse nach § 38 Abs 4 Z 1, 3, 4 oder 5, Lebensmonat bei Wirksamkeit und die für den vollen
    Ruhegenuss nötige Gesamtdienstzeit. `wirksam` ist der in der Entscheidung festgesetzte Monat (Abs 2). Liegt er nach dem Übertritt nach
    § 13, ist die Antwort höchstens `offen`.
    @key 20000360/p15a/abs1
    @key 20000360/p15a/abs2
    @key 20000360/p15a/abs4 -/
def amtswegigZulaessig (geburt : Datum) (wirksam : Nat) (interesse volleDienstzeit : Wertung) : Wertung :=
  let stichtag := 2020 * 12
  let sperre : Wertung := if uebertrittSperreAb geburt < wirksam then .offen else .ja
  if wirksam < stichtag then .offen
  else sperre.und <| match amtswegigLebensmonat geburt with
  | none =>
    let a := lebensmonatVollendet geburt 738 wirksam
    let b := lebensmonatVollendet geburt 739 wirksam
    interesse.und (volleDienstzeit.und (if a = b then a else .offen))
  | some n => interesse.und (volleDienstzeit.und (lebensmonatVollendet geburt n wirksam))

/-- **§ 15a Abs 3:** Während einer Maßnahme nach § 114 wirkt die Versetzung frühestens mit Ablauf des Monats, in dem die Maßnahme
    geendet hat.
    @key 20000360/p15a/abs3 -/
def amtswegigWirksam (festgesetzt : Nat) (massnahmeEndMonat : Option Nat) : Nat :=
  match massnahmeEndMonat with
  | none => festgesetzt
  | some e => max festgesetzt e

/-! ## § 15b: Korridorpension -/

/-- Welchem Pensionsrecht der Beamte unterliegt (§ 15b Abs 5). -/
inductive Pensionsrecht where
  | kdrg
  | kpg2010
  deriving DecidableEq, Repr

/-- Nummer des Vierteljahres seit Jänner 1965. -/
def quartal (geburt : Datum) : Nat := (geburt.jahr - 1965) * 4 + (geburt.monat - 1) / 3

/-- **Übergangsbestimmung zu § 15b Abs 1, 4 und 5 (Wirksamwerden nach dem 1. Jänner 2026):** Alter in Monaten, das an die Stelle
    des 63. Lebensjahres tritt. `none` für den 30. Juni 1965, den keine Zeile erfasst. -/
def korridorAlterMonate (geburt : Datum) : Option Nat :=
  if geburt.lt ⟨1965, 6, 30⟩ then some 738
  else if geburt = ⟨1965, 6, 30⟩ then none
  else some (min (738 + 2 * (quartal geburt - 1)) 756)

/-- **Übergangsbestimmung zu § 15b Abs 5:** Monate ruhegenussfähiger Gesamtdienstzeit statt 504 (Kärntner Pensionsgesetz 2010). -/
def korridorDienstzeit (geburt : Datum) : Option Nat :=
  if geburt.lt ⟨1965, 6, 30⟩ then some 450
  else if geburt = ⟨1965, 6, 30⟩ then none
  else some (min (450 + 2 * (quartal geburt - 1)) 504)

/-- Wartezeit des Abs 2 in Monaten nach der Fassung, die am Tag `d` gilt: bis 28. Februar 2021 der folgende Monat, dann der dritte,
    seit 1. Jänner 2025 der sechste. Bis 31. Dezember 2024 der sechste auch für Beamte mit einer Leitungsfunktion nach § 13
    des Objektivierungsgesetzes (früherer Abs 2a). -/
def wartezeitAm (d : Datum) (leitungsfunktion : Bool) : Nat :=
  if d.lt ⟨2025, 1, 1⟩ then (if leitungsfunktion then 6 else if d.lt ⟨2021, 3, 1⟩ then 1 else 3) else 6

/-- Lebensmonat der Korridorpension, wenn sie mit Ablauf des Monats `wirksam` wirksam werden soll: vor 2026 der 738. (beim
    Pensionsgesetz 2010 der 744.), ab Jänner 2026 die Übergangstabelle (Wirksamkeit ‚nach Ablauf des 1. Jänner 2026‘). -/
def korridorLebensmonat (p : Pensionsrecht) (geburt : Datum) (wirksam : Nat) : Option Nat :=
  if wirksam < 2026 * 12 then some (match p with | .kdrg => 738 | .kpg2010 => 744)
  else korridorAlterMonate geburt

/-- Dienstzeit, die beim Pensionsgesetz 2010 nötig ist (`none`: nicht bestimmbar). -/
def korridorNoetigeDienstzeit (geburt : Datum) (wirksam : Nat) : Option Nat :=
  if wirksam < 2026 * 12 then some 450 else korridorDienstzeit geburt

/-- Eine schriftliche Erklärung nach § 15b Abs 1. -/
structure Erklaerung where
  geburt : Datum
  recht : Pensionsrecht
  abgabe : Datum
  /-- Der vom Beamten bestimmte Monat, falls einer bestimmt ist. -/
  bestimmt : Option Nat
  /-- Ruhegenussfähige Gesamtdienstzeit in Monaten zum Wirksamwerden (nur Pensionsgesetz 2010). -/
  dienstzeitMonate : Nat
  schriftlich : Bool
  /-- Mit einer Leitungsfunktion nach § 13 Kärntner Objektivierungsgesetz betraut (früherer Abs 2a). -/
  leitungsfunktion : Bool

/-- **§ 15b Abs 2:** Der Monat, mit dessen Ablauf die Versetzung wirksam wird, bei der Wartezeit `w`. -/
def wirksamBei (e : Erklaerung) (w : Nat) : Nat :=
  max (monatsIndex e.abgabe + w) (e.bestimmt.getD 0)

/-- **§ 15b Abs 4 Satz 1:** Die Erklärung kann frühestens ein Jahr vor Vollendung des `n`-ten Lebensmonats abgegeben werden,
    also ab dem Monatstag (oder dem Vortag, Lesart) des `n - 12`-ten. -/
def fruehestensErklaerbar (geburt : Datum) (n : Nat) (abgabe : Datum) : Wertung :=
  let t := Datum.plusMonate geburt (n - 12)
  if t.le abgabe then .ja else if (Datum.vortag t).le abgabe then .offen else .nein

/-- Wirkt die Erklärung bei der Wartezeit `w`: rechtzeitig nach Abs 4 abgegeben, Alter und Dienstzeit erfüllt. -/
def wirktBei (e : Erklaerung) (w : Nat) : Wertung :=
  let m := wirksamBei e w
  let bei := fun (n d : Nat) =>
    let alter := lebensmonatVollendet e.geburt n m
    let frueh := if e.abgabe.lt ⟨2025, 1, 1⟩ then .ja else fruehestensErklaerbar e.geburt n e.abgabe
    let dienst : Wertung :=
      match e.recht with
      | .kdrg => .ja
      | .kpg2010 => Wertung.ofBool (decide (d ≤ e.dienstzeitMonate))
    (Wertung.ofBool e.schriftlich).und (alter.und (frueh.und dienst))
  let ergebnis :=
    match korridorLebensmonat e.recht e.geburt m, korridorNoetigeDienstzeit e.geburt m with
    | some n, some d => bei n d
    | _, _ =>
      let a := bei 738 450
      let b := bei 756 504
      if a = b then a else .offen
  if uebertrittSperreAb e.geburt < m then (Wertung.ofBool e.schriftlich).und (ergebnis.und .offen) else ergebnis

/-- **§ 15b Abs 1, 2, 4 erster Satz und 5:** Kann die Erklärung die Versetzung bewirken? Die Wartezeit wird nach der Fassung am Tag
    der Erklärung und nach der am Wirksamwerden geltenden gerechnet; weichen die Ergebnisse ab, ist die Antwort `offen`.
    Ein `nein` wegen des Alters heißt: nicht mit Ablauf des nach Abs 2 berechneten Monats. Ob die Erklärung dann zu einem
    späteren Monat wirkt, sagt der Text nicht. Liegt der Monat nach dem Übertritt nach § 13, ist die Antwort höchstens `offen`
    (Aufschub möglich). Die Grenze ‚frühestens ein Jahr vorher‘ gilt für Erklärungen ab 1. Jänner 2025; davor stand sie nicht im
    Gesetz.
    @key 20000360/p15b/abs1
    @key 20000360/p15b/abs2
    @key 20000360/p15b/abs5 -/
def korridorWirksam (e : Erklaerung) : Wertung :=
  let w₁ := wartezeitAm e.abgabe e.leitungsfunktion
  let m₁ := wirksamBei e w₁
  let w₂ := wartezeitAm ⟨m₁ / 12, m₁ % 12 + 1, 1⟩ e.leitungsfunktion
  let a := wirktBei e w₁
  let b := wirktBei e w₂
  if a = b ∧ wirksamBei e w₁ = wirksamBei e w₂ then a else .offen

/-- **§ 15b Abs 3:** Während einer Maßnahme nach § 114 wird die Erklärung frühestens mit Ablauf des Monats wirksam, in dem die
    Maßnahme geendet hat. `none`, wenn die Wartezeit der beiden Fassungen zu verschiedenen Monaten führt.
    @key 20000360/p15b/abs3 -/
def korridorMonat (e : Erklaerung) (massnahmeEndMonat : Option Nat) : Option Nat :=
  let m₁ := wirksamBei e (wartezeitAm e.abgabe e.leitungsfunktion)
  let m₂ := wirksamBei e (wartezeitAm ⟨m₁ / 12, m₁ % 12 + 1, 1⟩ e.leitungsfunktion)
  if m₁ = m₂ then some (amtswegigWirksam m₁ massnahmeEndMonat) else none

/-- Widerrufsfrist in Monaten vor dem Wirksamwerden nach der Fassung am Tag des Widerrufs: bis 31. Dezember 2024 drei Monate, mit
    Leitungsfunktion nach § 13 des Objektivierungsgesetzes sechs, seither sechs. -/
def widerrufMonate (widerruf : Datum) (leitungsfunktion : Bool) : Nat :=
  if widerruf.lt ⟨2025, 1, 1⟩ then (if leitungsfunktion then 6 else 3) else 6

/-- **§ 15b Abs 4 Sätze 2 bis 4:** Wirkt ein Widerruf? Rechtzeitig, wenn zwischen dem Monat des Widerrufs und dem Wirksamwerden
    (Monatsende `wirksam`) mindestens die Frist in vollen Monaten liegt; sonst nur mit ausdrücklicher Zustimmung der Dienstbehörde;
    während einer Maßnahme nach § 114 jederzeit. Ist der letzte Tag der Frist frei, ist die Antwort bis zum nächsten Werktag
    `offen` (Verschiebung einer rückwärts gerechneten Frist: Lesart). Liegt das Fristende zwischen 22. März und 30. April 2020,
    wird ein `nein` zu `offen`.
    @key 20000360/p15b/abs4 -/
def widerrufWirkt (widerruf : Datum) (wirksam : Nat) (leitungsfunktion massnahme zugestimmt : Bool) : Wertung :=
  let a := wirksam + 1 - widerrufMonate widerruf leitungsfunktion
  let letzter := Datum.toTag ⟨a / 12, a % 12 + 1, 1⟩ - 1
  if massnahme || zugestimmt then .ja
  else if Datum.toTag widerruf ≤ letzter then .ja
  else if Datum.toTag widerruf ≤ Fristende.werktagAvg letzter then .offen
  else if Datum.toTag ⟨2020, 3, 22⟩ ≤ letzter ∧ letzter ≤ Datum.toTag ⟨2020, 4, 30⟩ then .offen else .nein

/-! ## § 16: Wiederaufnahme in den Dienststand -/

/-- **§ 16 Abs 1 und 2:** Nach einer Versetzung nach § 14 Abs 1 muss die Dienstfähigkeit wieder erlangt sein; ob § 16 auch
    andere Ruhestandsbeamte erfasst (‚im Fall des § 14 Abs. 1‘), ist offen. Außerdem nötig: dienstliche Gründe, ein Alter unter 60 Jahren und die Wahrscheinlichkeit von noch mindestens fünf Dienstjahren. Ein
    `ja` heißt nur, dass § 16 nicht entgegensteht; die Behörde ‚kann‘ ernennen.
    @key 20000360/p16/abs1
    @key 20000360/p16/abs2 -/
def wiederaufnahmeNichtAusgeschlossen (geburt am : Datum) (wegenDienstunfaehigkeit : Bool)
    (wiederDienstfaehig dienstlicheGruende fuenfJahreWahrscheinlich : Wertung) : Wertung :=
  let unter60 : Wertung :=
    Vollendung.einig (fun l => am.lt (Vollendung.tag l geburt 60))
  (if wegenDienstunfaehigkeit then wiederDienstfaehig else .offen).und
    (dienstlicheGruende.und (unter60.und fuenfJahreWahrscheinlich))

/-- **§ 16 Abs 3:** Dienstantritt spätestens zwei Wochen nach Rechtskraft: `ja` bis zum vierzehnten Tag, `offen` bis zum nächsten
    Werktag, wenn dieser Tag frei ist (Verschiebung nach § 33 Abs 2 AVG eine Lesart), danach `nein`.
    Vor 2020 (kein historisch erfasster Wortlaut) und wenn die Frist das Frühjahr 2020 berührt (Unterbrechung nach dem
    COVID-19-Verwaltungsrechtlichen Begleitgesetz), ist eine Verspätung nicht sicher.
    @key 20000360/p16/abs3 -/
def dienstantrittRechtzeitig (rechtskraft antritt : Datum) : Wertung :=
  let ende := Datum.plusTage rechtskraft 14
  let t := Datum.toTag ende
  if rechtskraft.lt ⟨2020, 1, 1⟩ then .offen
  else if Datum.toTag antritt ≤ t then .ja
  else if rechtskraft.lt ⟨2020, 5, 1⟩ && Datum.le ⟨2020, 3, 22⟩ ende then .offen
  else if Datum.toTag antritt ≤ Fristende.werktagAvg t then .offen else .nein

/-! ## Beispiele und Sätze -/

/-- Wer am 30. Juni 1965 geboren ist, fällt in keine Zeile der Übergangstabelle; die Tage davor und danach haben eine Antwort. -/
theorem korridor_luecke_30_juni_1965 :
    korridorAlterMonate ⟨1965, 6, 29⟩ = some 738 ∧ korridorAlterMonate ⟨1965, 6, 30⟩ = none
      ∧ korridorAlterMonate ⟨1965, 7, 1⟩ = some 740 := by decide

/-- Ab Geburtsdatum 1. Juli 1967 gilt das 63. Lebensjahr (756 Monate), davor weniger. -/
theorem korridor_tabelle_ende :
    korridorAlterMonate ⟨1967, 6, 30⟩ = some 754 ∧ korridorAlterMonate ⟨1967, 7, 1⟩ = some 756 := by decide

/-- Ab Geburtsjahr 1972 gilt für alle 756 Monate und 504 Monate Dienstzeit. -/
theorem korridor_ab_1972 (g : Datum) (h : 1972 ≤ g.jahr) : korridorAlterMonate g = some 756 ∧ korridorDienstzeit g = some 504 := by
  have hl : g.lt ⟨1965, 6, 30⟩ = false := by
    simp only [Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_imp, decide_eq_false_iff_not, beq_iff_eq]
    omega
  have hne : g ≠ ⟨1965, 6, 30⟩ := by
    intro e; rw [e] at h; exact absurd h (by decide)
  have hq : 28 ≤ quartal g := by unfold quartal; omega
  constructor
  · unfold korridorAlterMonate
    rw [ite_eq_right (by rw [hl]; decide), ite_eq_right hne]
    congr 1; omega
  · unfold korridorDienstzeit
    rw [ite_eq_right (by rw [hl]; decide), ite_eq_right hne]
    congr 1; omega

example : korridorAlterMonate ⟨1975, 3, 4⟩ = some 756 := (korridor_ab_1972 ⟨1975, 3, 4⟩ (by decide)).1

/-- Die Tabelle zu § 15a an beiden Enden und an der doppelt belegten Grenze. -/
theorem amtswegig_ueberschneidung :
    amtswegigLebensmonat ⟨1953, 1, 1⟩ = some 738 ∧ amtswegigLebensmonat ⟨1953, 1, 2⟩ = none
      ∧ amtswegigLebensmonat ⟨1953, 1, 3⟩ = some 739 ∧ amtswegigLebensmonat ⟨1953, 3, 1⟩ = some 739
      ∧ amtswegigLebensmonat ⟨1953, 3, 2⟩ = some 740 ∧ amtswegigLebensmonat ⟨1959, 11, 1⟩ = some 779
      ∧ amtswegigLebensmonat ⟨1959, 11, 2⟩ = some 780 ∧ amtswegigLebensmonat ⟨1975, 1, 5⟩ = some 780 := by decide

/-- Übertritt: geboren 1959 mit Jahresende 2024; geboren 1960 mit Ende des Geburtsmonats 2025; am 1. eines Monats offen. -/
example : uebertrittMonat ⟨1959, 3, 10⟩ = some (2024 * 12 + 11) ∧ uebertrittMonat ⟨1960, 3, 10⟩ = some (2025 * 12 + 2)
    ∧ uebertrittMonat ⟨1960, 3, 1⟩ = none ∧ uebertrittMonat ⟨1960, 1, 1⟩ = none := by decide +kernel

/-- Aufschub: ein Jahr bis Ende 2045 bei Geburt 1975 ja, dreizehn Monate oder bis Jänner 2046 nein. -/
example : aufschubZulaessig ⟨1975, 5, 5⟩ 12 (2045 * 12 + 11) .ja = .ja ∧ aufschubZulaessig ⟨1975, 5, 5⟩ 13 (2045 * 12) .ja = .nein
    ∧ aufschubZulaessig ⟨1975, 5, 5⟩ 12 (2046 * 12) .ja = .nein ∧ aufschubZulaessig ⟨1975, 5, 5⟩ 12 (2045 * 12) .offen = .offen := by
  decide

/-- Dienstunfähig nur ohne zumutbaren gleichwertigen Arbeitsplatz. -/
def musterDienstunfaehig : Dienstfaehigkeit :=
  ⟨.ja, .nein, .nein, .nein, .ja, .ja, .nein⟩

example : versetzungWegenDienstunfaehigkeit musterDienstunfaehig = .ja
    ∧ versetzungWegenDienstunfaehigkeit { musterDienstunfaehig with
        gleichwertigerArbeitsplatz := .ja, dortErfuellbar := .ja, billigerweiseZumutbar := .ja } = .nein
    ∧ versetzungWegenDienstunfaehigkeit { musterDienstunfaehig with dauerNurDurchUnterlassen := .ja } = .nein
    ∧ versetzungWegenDienstunfaehigkeit { musterDienstunfaehig with ersatzarbeitsplatzGeprueft := .offen } = .offen := by decide

example : wirksamMonat (2027 * 12 + 2) none false = some (2027 * 12 + 2)
    ∧ wirksamMonat (2027 * 12 + 2) (some (2027 * 12 + 5)) false = some (2027 * 12 + 5)
    ∧ wirksamMonat (2027 * 12 + 2) none true = none := by decide

/-- Von Amts wegen: geboren 15. Mai 1962, 780. Lebensmonat im Mai 2027. -/
example : amtswegigZulaessig ⟨1962, 5, 15⟩ (2027 * 12 + 4) .ja .ja = .ja
    ∧ amtswegigZulaessig ⟨1962, 5, 15⟩ (2027 * 12 + 3) .ja .ja = .nein
    ∧ amtswegigZulaessig ⟨1962, 5, 1⟩ (2027 * 12 + 3) .ja .ja = .offen
    ∧ amtswegigZulaessig ⟨1953, 1, 2⟩ (2027 * 12) .ja .ja = .offen
    ∧ amtswegigZulaessig ⟨1953, 1, 2⟩ (2027 * 12) .nein .ja = .nein := by decide +kernel

example : amtswegigWirksam 24300 (some 24303) = 24303 ∧ amtswegigWirksam 24300 none = 24300 := by decide

/-- Geboren 20. März 1969 (Korridoralter 63, also März 2032); Erklärung im September 2031 wirkt im März 2032. -/
def musterErklaerung : Erklaerung :=
  { geburt := ⟨1969, 3, 20⟩, recht := .kdrg, abgabe := ⟨2031, 9, 10⟩, bestimmt := none, dienstzeitMonate := 0,
    schriftlich := true, leitungsfunktion := false }

example : korridorWirksam musterErklaerung = .ja ∧ wirksamBei musterErklaerung 6 = 2032 * 12 + 2
    ∧ korridorWirksam { musterErklaerung with abgabe := ⟨2031, 8, 10⟩ } = .nein
    ∧ korridorWirksam { musterErklaerung with abgabe := ⟨2031, 3, 20⟩, bestimmt := some (2032 * 12 + 2) } = .ja
    ∧ korridorWirksam { musterErklaerung with abgabe := ⟨2031, 2, 10⟩, bestimmt := some (2032 * 12 + 2) } = .nein
    ∧ korridorWirksam { musterErklaerung with schriftlich := false } = .nein := by decide +kernel

/-- Für am Monatsersten Geborene bleibt nach dem Übertritt nichts sicher (Vormonat oder Monat): Korridor und amtswegige
    Versetzung sind dann höchstens `offen`. -/
example : korridorWirksam ⟨⟨1969, 3, 1⟩, .kdrg, ⟨2031, 9, 10⟩, some (2040 * 12), 0, true, false⟩ = .offen
    ∧ amtswegigZulaessig ⟨1962, 5, 15⟩ (2040 * 12) .ja .ja = .offen := by decide +kernel

/-- Leitungsfunktion bis 2024: sechs Monate Wartezeit; 2022 abgegeben ohne die Ein-Jahres-Grenze. -/
example : korridorWirksam ⟨⟨1961, 1, 10⟩, .kdrg, ⟨2022, 4, 5⟩, some (2022 * 12 + 6), 0, true, true⟩ = .ja
    ∧ wirksamBei ⟨⟨1961, 1, 10⟩, .kdrg, ⟨2022, 4, 5⟩, none, 0, true, true⟩ (wartezeitAm ⟨2022, 4, 5⟩ true) = 2022 * 12 + 9
    ∧ korridorWirksam ⟨⟨1962, 3, 15⟩, .kdrg, ⟨2022, 1, 10⟩, some (2023 * 12 + 8), 0, true, false⟩ = .ja := by decide +kernel

/-- Ein bestimmter Monat nach dem Übertritt nach § 13 bleibt offen. -/
example : korridorWirksam { musterErklaerung with abgabe := ⟨2031, 3, 20⟩, bestimmt := some (2035 * 12) } = .offen := by
  decide +kernel

/-- Kärntner Pensionsgesetz 2010: Geburt März 1969 braucht 480 Monate Dienstzeit. -/
example : korridorDienstzeit ⟨1969, 3, 20⟩ = some 480
    ∧ korridorWirksam { musterErklaerung with recht := .kpg2010, dienstzeitMonate := 480 } = .ja
    ∧ korridorWirksam { musterErklaerung with recht := .kpg2010, dienstzeitMonate := 479 } = .nein := by decide +kernel

example : korridorMonat musterErklaerung none = some (2032 * 12 + 2)
    ∧ korridorMonat musterErklaerung (some (2032 * 12 + 5)) = some (2032 * 12 + 5) := by decide +kernel

/-- Widerruf: Bei Wirksamwerden Ende März 2032 endet die Frist mit 30. September 2031 (Dienstag). Für Wirksamwerden Ende
    Dezember 2024 reichen ohne Leitungsfunktion drei Monate. -/
example : widerrufWirkt ⟨2031, 9, 30⟩ (2032 * 12 + 2) false false false = .ja
    ∧ widerrufWirkt ⟨2031, 10, 1⟩ (2032 * 12 + 2) false false false = .nein
    ∧ widerrufWirkt ⟨2031, 10, 1⟩ (2032 * 12 + 2) false true false = .ja
    ∧ widerrufWirkt ⟨2031, 10, 1⟩ (2032 * 12 + 2) false false true = .ja
    ∧ widerrufWirkt ⟨2024, 9, 30⟩ (2024 * 12 + 11) false false false = .ja
    ∧ widerrufWirkt ⟨2024, 9, 30⟩ (2024 * 12 + 11) true false false = .nein := by decide +kernel

/-- Endet die Widerrufsfrist an einem Samstag (31. Mai 2031 bei Wirksamwerden Ende November 2031), ist der Montag offen. -/
example : widerrufWirkt ⟨2031, 5, 31⟩ (2031 * 12 + 10) false false false = .ja
    ∧ widerrufWirkt ⟨2031, 6, 2⟩ (2031 * 12 + 10) false false false = .offen
    ∧ widerrufWirkt ⟨2031, 6, 4⟩ (2031 * 12 + 10) false false false = .nein := by decide +kernel

/-- Frühestens ein Jahr vorher: Bei Geburt 20. März 1969 und 756 Monaten ab 20. März 2031 (am Vortag offen). -/
example : fruehestensErklaerbar ⟨1969, 3, 20⟩ 756 ⟨2031, 3, 20⟩ = .ja ∧ fruehestensErklaerbar ⟨1969, 3, 20⟩ 756 ⟨2031, 3, 19⟩ = .offen
    ∧ fruehestensErklaerbar ⟨1969, 3, 20⟩ 756 ⟨2031, 3, 18⟩ = .nein := by decide

/-- Wiederaufnahme nur unter 60. -/
example : wiederaufnahmeNichtAusgeschlossen ⟨1970, 6, 10⟩ ⟨2030, 6, 8⟩ true .ja .ja .ja = .ja
    ∧ wiederaufnahmeNichtAusgeschlossen ⟨1970, 6, 10⟩ ⟨2030, 6, 11⟩ true .ja .ja .ja = .nein
    ∧ wiederaufnahmeNichtAusgeschlossen ⟨1970, 6, 10⟩ ⟨2030, 6, 9⟩ true .ja .ja .ja = .offen
    ∧ wiederaufnahmeNichtAusgeschlossen ⟨1970, 6, 10⟩ ⟨2030, 6, 8⟩ false .ja .ja .ja = .offen := by decide +kernel

/-- Dienstantritt: Rechtskraft Freitag 1. Jänner 2027, vierzehnter Tag Freitag 15. Jänner. -/
example : dienstantrittRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ = .ja ∧ dienstantrittRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 16⟩ = .nein
    ∧ dienstantrittRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 18⟩ = .offen
    ∧ dienstantrittRechtzeitig ⟨2019, 12, 31⟩ ⟨2020, 1, 14⟩ = .offen
    ∧ dienstantrittRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 20⟩ = .offen := by decide +kernel

end AustrianLawLean.KtnDRG.Ruhestand
