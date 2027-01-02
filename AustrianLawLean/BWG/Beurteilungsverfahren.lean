import AustrianLawLean.ESAEG.Erstattung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beurteilungszeitraum der FMA in Arbeitstagen (§§ 20a, 20d, 20m BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 20a (`NOR40281348`), § 20d (`NOR40281388`), § 20m (`NOR40281397`).

Zitate:
* **§ 20a Abs 2:** „Wird der Erwerb innerhalb des Beurteilungszeitraums von der FMA nicht schriftlich untersagt, so gilt er als genehmigt.“
* **§ 20a Abs 3:** „Die Anforderung von Informationen hemmt den Fortlauf der Beurteilungsfrist für die Dauer vom Zeitpunkt der
  Anforderung von Informationen bis zum Eingang der Antwort des interessierten Erwerbers, jedoch höchstens für 20 Arbeitstage.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** in dieser Fassung seit 30. Oktober 2026 (BGBl. I Nr. 93/2026). Die Module der drei Verfahren rechnen die
Unterschiede (Erstreckungsgründe, Genehmigung durch Schweigen).

## Rechtsprechung

Zu diesen Bestimmungen in der geltenden Fassung ist keine Entscheidung übernommen.

## Spannungen

Keine eigenen; siehe die Module der Verfahren.

## Befunde

Die Beurteilungsfrist ist in Arbeitstagen bemessen, und das Gesetz sagt nicht, welcher Tag ein Arbeitstag ist.

**Annahmen:** Arbeitstag ist Montag bis Freitag ohne die als frei mitgegebenen Tage; Tage, bei denen das strittig ist
(etwa Karfreitag, 24. oder 31. Dezember), werden als zweifelhaft mitgegeben. Das Ende wird dann zweimal gerechnet, und
ein Ereignis dazwischen ergibt `offen`. Der Tag des Anlasses zählt nicht mit. Die Hemmung zählt die Arbeitstage nach dem Tag
der Anforderung bis einschließlich des Tags des Eingangs der Antwort und verlängert das Ende um diese Zahl (höchstens 20 oder 30).
Maßgeblich für die Untersagung ist die Zustellung des Bescheids. Ein
Verfahren nach Art. 21a der Richtlinie 2013/36/EU hemmt ebenso vom Tag nach seinem Beginn bis zum Tag seines Abschlusses;
Arbeitstage, die in beide Hemmungen fallen, zählen einmal.

## Nicht modelliert

Keine eigenen Stellen; die Stellen tragen die Module der Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20a, 20d, 20m BWG: Arbeitstage, Hemmung der Frist, Genehmigung durch Schweigen | `bwg_frist_schweigen`, `bwg_frist_hemmung`, `bwg_frist_grenzen`, `bwg_frist_parallel`

namespace AustrianLawLean.BWG.Beurteilungsverfahren

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.ESAEG.Erstattung (plusArbeitstage)

/-- Die Tage, die außer Samstag und Sonntag nicht zählen. -/
structure Kalender where
  /-- Sicher arbeitsfrei. -/
  frei : List Datum
  /-- Strittig, ob Arbeitstag. -/
  zweifelhaft : List Datum
  deriving DecidableEq, Repr

/-- Alle möglicherweise freien Tage (späteres Fristende). -/
def Kalender.alle (k : Kalender) : List Datum := k.frei ++ k.zweifelhaft

/-- Liegt `tag` innerhalb der `n` Arbeitstage nach `ab`? Vor dem Anlass `offen`, zwischen den Lesarten `offen`. -/
def innerhalbArbeitstage (k : Kalender) (ab : Datum) (n : Nat) (tag : Datum) : Wertung :=
  if Datum.lt tag ab then .offen
  else if Datum.le tag (plusArbeitstage k.frei n ab) then .ja
  else if Datum.lt (plusArbeitstage k.alle n ab) tag then .nein
  else .offen

/-- Zahl der Arbeitstage nach `a` bis einschließlich `b` (frei: die Liste der freien Tage). -/
def zaehle (frei : List Datum) : Nat → Datum → Datum → Nat
  | 0, _, _ => 0
  | n + 1, d, b =>
    let e := Datum.folgetag d
    (if decide (Datum.wochentag e < 5) && !frei.contains e then 1 else 0) + zaehle frei n e b

/-- Arbeitstage nach `a` bis einschließlich `b`. -/
def arbeitstageZwischen (frei : List Datum) (a b : Datum) : Nat := zaehle frei (Datum.toTag b - Datum.toTag a) a b

/-- Eine Anforderung weiterer Informationen. -/
structure Anforderung where
  /-- Tag der schriftlichen Anforderung. -/
  angefordert : Datum
  /-- Tag des Eingangs der Antwort, falls sie eingelangt ist. -/
  antwort : Option Datum
  deriving DecidableEq, Repr

/-- Höchstdauer der Hemmung: 20 Arbeitstage, 30 nur wenn ein Erstreckungsgrund vorliegt und die FMA erstreckt hat. -/
def hemmungsHoechstdauer (erstreckungsgrund erstreckt : Bool) : Nat := if erstreckungsgrund && erstreckt then 30 else 20

/-- Steht daneben ein Verfahren nach Art. 21a der Richtlinie 2013/36/EU? -/
inductive Parallel where
  /-- Keines. -/
  | keines
  /-- Läuft seit dem genannten Tag. -/
  | laeuft (seit : Datum)
  /-- Begonnen und abgeschlossen an den genannten Tagen. -/
  | abgeschlossen (seit am : Datum)
  deriving DecidableEq, Repr

/-- Der spätere Tag. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- Der frühere Tag. -/
def frueher (a b : Datum) : Datum := if Datum.lt b a then b else a

/-- Arbeitstage von `start` bis `bis`, an denen das Parallelverfahren den Fortlauf hemmt (von seinem Beginn bis zu seinem Abschluss). -/
def paralleltage (frei : List Datum) (start : Datum) (p : Parallel) (bis : Datum) : Nat :=
  match p with
  | .keines => 0
  | .laeuft seit => arbeitstageZwischen frei (spaeter start seit) bis
  | .abgeschlossen seit am => arbeitstageZwischen frei (spaeter start seit) (frueher am bis)

/-- Der Zeitraum, in dem die (erste) Anforderung hemmt. Eine Anforderung vor Beginn, nach dem 50. Arbeitstag oder nach `heute`
    hemmt nicht; ohne Antwort läuft die Hemmung bis `heute`. Weitere Klarstellungen zählen nicht. Tage des Parallelverfahrens
    verschieben den 50. Arbeitstag. -/
def hemmzeitraum (frei : List Datum) (start : Datum) (hoechst : Nat) (a : Option Anforderung) (p : Parallel) (heute : Datum) :
    Option (Datum × Datum) :=
  match a with
  | none => none
  | some x =>
    if Datum.lt x.angefordert start then none
    else if Datum.lt (plusArbeitstage frei (50 + paralleltage frei start p x.angefordert) start) x.angefordert then none
    else if Datum.lt heute x.angefordert then none
    else some (x.angefordert, frueher (plusArbeitstage frei hoechst x.angefordert) (match x.antwort with
      | none => heute
      | some d => frueher d heute))

/-- Arbeitstage, um die die Anforderung das Ende verschiebt. -/
def hemmtage (frei : List Datum) (start : Datum) (hoechst : Nat) (a : Option Anforderung) (p : Parallel) (heute : Datum) : Nat :=
  match hemmzeitraum frei start hoechst a p heute with
  | none => 0
  | some (v, b) => arbeitstageZwischen frei v b

/-- Arbeitstage, die in beide Hemmungen fallen; sie zählen nur einmal. -/
def doppeltage (frei : List Datum) (start : Datum) (hoechst : Nat) (a : Option Anforderung) (p : Parallel) (heute : Datum) : Nat :=
  match hemmzeitraum frei start hoechst a p heute with
  | none => 0
  | some (v, b) => match p with
    | .keines => 0
    | .laeuft seit => arbeitstageZwischen frei (spaeter v seit) b
    | .abgeschlossen seit am => arbeitstageZwischen frei (spaeter v seit) (frueher b am)

/-- Der Bescheid, mit dem untersagt wird. -/
structure Untersagung where
  /-- Tag der Entscheidung. -/
  entschieden : Datum
  /-- Tag der Zustellung, falls erfolgt. -/
  zugestellt : Option Datum
  deriving DecidableEq, Repr

/-- Was am Tag `heute` gilt. -/
inductive Ergebnis where
  /-- Der Zeitraum läuft noch. -/
  | laeuft
  /-- Untersagt. -/
  | untersagt
  /-- Gilt als genehmigt, weil nicht innerhalb des Zeitraums untersagt wurde. -/
  | genehmigt
  /-- Nicht zu entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- Beginnt das Parallelverfahren, bevor der Zeitraum abgelaufen ist? Ein späteres hemmt nichts mehr. -/
def parallelRechtzeitig (frei : List Datum) (start : Datum) (hoechst : Nat) (a : Option Anforderung) (p : Parallel)
    (heute : Datum) : Bool :=
  let ohne := plusArbeitstage frei (60 + hemmtage frei start hoechst a .keines heute) start
  match p with
  | .keines => false
  | .laeuft seit => Datum.le seit ohne && Datum.le seit heute
  | .abgeschlossen seit _ => Datum.le seit ohne && Datum.le seit heute

/-- Letzter Tag des Zeitraums: 60 Arbeitstage ab der Bestätigung, verlängert um die Hemmungen. -/
def ende (frei : List Datum) (start : Datum) (hoechst : Nat) (a : Option Anforderung) (p : Parallel) (heute : Datum) : Datum :=
  if parallelRechtzeitig frei start hoechst a p heute then
    plusArbeitstage frei (60 + (hemmtage frei start hoechst a p heute + paralleltage frei start p heute -
      doppeltage frei start hoechst a p heute)) start
  else plusArbeitstage frei (60 + hemmtage frei start hoechst a .keines heute) start

/-- Ruht der Zeitraum heute wegen eines noch laufenden Parallelverfahrens? -/
def ruht (frei : List Datum) (start : Datum) (hoechst : Nat) (a : Option Anforderung) (p : Parallel) (heute : Datum) : Bool :=
  match p with
  | .keines => false
  | .laeuft _ => parallelRechtzeitig frei start hoechst a p heute
  | .abgeschlossen _ am => parallelRechtzeitig frei start hoechst a p heute && Datum.lt heute am

/-- Ergebnis am Tag `heute`. `bestaetigt`: Tag, an dem die FMA den Eingang der Anzeige und aller beizubringenden Unterlagen
    schriftlich bestätigt hat (ohne ihn steht nicht fest, ab wann die Frist läuft). -/
def ergebnis (k : Kalender) (bestaetigt : Option Datum) (p : Parallel) (hoechst : Nat) (a : Option Anforderung)
    (u : Option Untersagung) (heute : Datum) : Ergebnis :=
  match bestaetigt with
  | none => .offen
  | some b =>
    if Datum.lt heute b then .offen
    else if ruht k.frei b hoechst a p heute then
      if u.any (fun x => x.zugestellt.any (fun d => Datum.le d heute)) then .untersagt else .laeuft
    else
      let endeFrueh := ende k.frei b hoechst a p heute
      let endeSpaet := ende k.alle b hoechst a p heute
      match u.filter (fun x => Datum.le x.entschieden heute) with
      | some x =>
        match x.zugestellt.filter (fun d => Datum.le d heute) with
        | some d =>
          if Datum.le d endeFrueh then .untersagt
          else if Datum.le x.entschieden endeSpaet then .offen
          else .genehmigt
        | none =>
          if Datum.lt endeSpaet x.entschieden then .genehmigt
          else if Datum.le heute endeFrueh then .laeuft
          else .offen
      | none =>
        if Datum.lt endeSpaet heute then .genehmigt
        else if Datum.le heute endeFrueh then .laeuft
        else .offen

/-- **Schweigen:** Ist der Zeitraum ohne Untersagung vorbei, gilt der Erwerb als genehmigt; am letzten Tag läuft er noch.
    Eine zugestellte Untersagung innerhalb des Zeitraums wirkt. -/
theorem bwg_frist_schweigen :
    let k : Kalender := ⟨[], []⟩
    let b : Datum := ⟨2027, 3, 1⟩
    ergebnis k (some b) .keines 20 none none ⟨2027, 5, 24⟩ = .laeuft ∧
    ergebnis k (some b) .keines 20 none none ⟨2027, 5, 25⟩ = .genehmigt ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 20⟩, some ⟨2027, 5, 24⟩⟩) ⟨2027, 6, 1⟩ = .untersagt ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 20⟩, some ⟨2027, 5, 26⟩⟩) ⟨2027, 6, 1⟩ = .offen ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 25⟩, some ⟨2027, 5, 26⟩⟩) ⟨2027, 6, 1⟩ = .genehmigt ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 20⟩, none⟩) ⟨2027, 6, 1⟩ = .offen ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 20⟩, none⟩) ⟨2027, 5, 21⟩ = .laeuft ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 7, 1⟩, none⟩) ⟨2027, 5, 25⟩ = .genehmigt ∧
    ergebnis k none .keines 20 none none ⟨2027, 6, 1⟩ = .offen ∧
    ergebnis k (some b) .keines 20 none none ⟨2027, 2, 28⟩ = .offen := by
  decide +kernel

/-- **Hemmung und Arbeitstage:** Die erste Anforderung hemmt bis zur Antwort, höchstens 20 oder 30 Arbeitstage; ein
    strittiger freier Tag macht das Ende an dieser Stelle offen; während eines Parallelverfahrens läuft die Frist nicht. -/
theorem bwg_frist_hemmung :
    let k : Kalender := ⟨[], []⟩
    let b : Datum := ⟨2027, 3, 1⟩
    let a : Anforderung := ⟨⟨2027, 3, 8⟩, some ⟨2027, 3, 12⟩⟩
    hemmtage [] b 20 (some a) .keines ⟨2027, 6, 1⟩ = 4 ∧
    hemmtage [] b 20 (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) .keines ⟨2027, 7, 1⟩ = 20 ∧
    hemmtage [] b 30 (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) .keines ⟨2027, 7, 1⟩ = 30 ∧
    hemmtage [] b 20 (some ⟨⟨2027, 3, 8⟩, none⟩) .keines ⟨2027, 3, 10⟩ = 2 ∧
    hemmtage [] b 20 (some ⟨⟨2027, 5, 11⟩, none⟩) .keines ⟨2027, 6, 30⟩ = 0 ∧
    hemmtage [] b 20 (some ⟨⟨2027, 5, 10⟩, none⟩) .keines ⟨2027, 5, 11⟩ = 1 ∧
    hemmtage [] b 20 (some ⟨⟨2027, 2, 26⟩, none⟩) .keines ⟨2027, 3, 12⟩ = 0 ∧
    hemmungsHoechstdauer true true = 30 ∧ hemmungsHoechstdauer true false = 20 ∧ hemmungsHoechstdauer false true = 20 ∧
    ergebnis k (some b) .keines 20 (some a) none ⟨2027, 5, 28⟩ = .laeuft ∧
    ergebnis k (some b) .keines 20 (some a) none ⟨2027, 6, 1⟩ = .genehmigt ∧
    ergebnis ⟨[], [⟨2027, 4, 1⟩]⟩ (some b) .keines 20 none none ⟨2027, 5, 25⟩ = .offen ∧
    innerhalbArbeitstage ⟨[], [⟨2027, 3, 2⟩]⟩ b 1 ⟨2027, 3, 2⟩ = .ja ∧
    innerhalbArbeitstage ⟨[], [⟨2027, 3, 2⟩]⟩ b 1 ⟨2027, 3, 3⟩ = .offen ∧
    innerhalbArbeitstage ⟨[], [⟨2027, 3, 2⟩]⟩ b 1 ⟨2027, 3, 4⟩ = .nein ∧
    innerhalbArbeitstage k b 1 ⟨2027, 2, 28⟩ = .offen ∧
    ergebnis k (some b) (.laeuft ⟨2027, 3, 1⟩) 20 none none ⟨2027, 12, 1⟩ = .laeuft ∧
    ergebnis k (some b) (.laeuft ⟨2027, 3, 1⟩) 20 none (some ⟨⟨2027, 6, 1⟩, some ⟨2027, 6, 2⟩⟩) ⟨2027, 12, 1⟩ = .untersagt ∧
    ergebnis k (some b) (.abgeschlossen ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩) 20 none none ⟨2027, 8, 20⟩ = .laeuft := by
  decide +kernel

/-- **Grenztage:** Der Tag des Anlasses liegt innerhalb; Samstag, Sonntag und freie Tage zählen nicht; am Tag der Bestätigung,
    der Zustellung und des Fristendes gilt jeweils schon das Ereignis. -/
theorem bwg_frist_grenzen :
    let k : Kalender := ⟨[], []⟩
    let b : Datum := ⟨2027, 3, 1⟩
    innerhalbArbeitstage k b 1 b = .ja ∧
    arbeitstageZwischen [] ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ = 1 ∧ arbeitstageZwischen [⟨2027, 3, 8⟩] ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ = 0 ∧
    hemmtage [] b 20 (some ⟨b, none⟩) .keines ⟨2027, 3, 3⟩ = 2 ∧
    hemmtage [] b 20 (some ⟨⟨2027, 3, 8⟩, none⟩) .keines ⟨2027, 3, 5⟩ = 0 ∧
    ergebnis k (some b) .keines 20 none none b = .laeuft ∧
    ergebnis k (some b) (.laeuft ⟨2027, 3, 1⟩) 20 none (some ⟨⟨2027, 6, 1⟩, some ⟨2027, 6, 2⟩⟩) ⟨2027, 6, 2⟩ = .untersagt ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 20⟩, some ⟨2027, 5, 20⟩⟩) ⟨2027, 5, 20⟩ = .untersagt ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 24⟩, some ⟨2027, 5, 26⟩⟩) ⟨2027, 6, 1⟩ = .offen ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 24⟩, none⟩) ⟨2027, 6, 1⟩ = .offen ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 5, 20⟩, none⟩) ⟨2027, 5, 24⟩ = .laeuft ∧
    ergebnis k (some b) .keines 20 none (some ⟨⟨2027, 6, 1⟩, none⟩) ⟨2027, 6, 2⟩ = .genehmigt := by
  decide +kernel

/-- **Parallelverfahren:** Es hemmt nur von seinem Beginn bis zu seinem Abschluss; die Tage davor zählen. Beginnt es erst nach
    Ablauf, ändert es nichts. Tage, an denen zugleich eine Anforderung hemmt, zählen einmal. -/
theorem bwg_frist_parallel :
    let k : Kalender := ⟨[], []⟩
    let b : Datum := ⟨2027, 3, 1⟩
    let a : Anforderung := ⟨⟨2027, 3, 8⟩, some ⟨2027, 3, 12⟩⟩
    let p : Parallel := .abgeschlossen ⟨2027, 4, 5⟩ ⟨2027, 4, 30⟩
    let q : Parallel := .abgeschlossen ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩
    paralleltage [] b p ⟨2027, 6, 1⟩ = 19 ∧ paralleltage [] b p ⟨2027, 4, 9⟩ = 4 ∧
    ergebnis k (some b) p 20 none none ⟨2027, 4, 20⟩ = .laeuft ∧
    ergebnis k (some b) p 20 none none ⟨2027, 6, 18⟩ = .laeuft ∧
    ergebnis k (some b) p 20 none none ⟨2027, 6, 21⟩ = .genehmigt ∧
    ergebnis k (some b) (.laeuft ⟨2027, 6, 1⟩) 20 none none ⟨2027, 6, 10⟩ = .genehmigt ∧
    ergebnis k (some b) (.laeuft ⟨2027, 5, 24⟩) 20 none none ⟨2027, 5, 29⟩ = .laeuft ∧
    ergebnis k (some b) (.laeuft ⟨2027, 5, 20⟩) 20 none none ⟨2027, 5, 19⟩ = .laeuft ∧
    doppeltage [] b 20 (some a) q ⟨2027, 6, 1⟩ = 2 ∧ doppeltage [] b 20 (some a) (.laeuft ⟨2027, 3, 10⟩) ⟨2027, 6, 1⟩ = 2 ∧
    ergebnis k (some b) q 20 (some a) none ⟨2027, 6, 2⟩ = .laeuft ∧
    ergebnis k (some b) q 20 (some a) none ⟨2027, 6, 3⟩ = .genehmigt ∧
    hemmtage [] b 20 (some ⟨⟨2027, 5, 12⟩, some ⟨2027, 5, 14⟩⟩) q ⟨2027, 6, 1⟩ = 2 ∧
    ergebnis ⟨[], [⟨2027, 4, 1⟩]⟩ (some b) .keines 20 none (some ⟨⟨2027, 5, 24⟩, none⟩) ⟨2027, 5, 25⟩ = .offen := by
  decide +kernel

/-- **Grenztage des Parallelverfahrens:** Beginnt es am letzten Tag des (durch eine Anforderung verlängerten) Zeitraums, hemmt es
    noch, einen Tag später nicht mehr. Am Tag seines Abschlusses ruht der Zeitraum nicht mehr. -/
theorem bwg_frist_parallel_grenzen :
    let b : Datum := ⟨2027, 3, 1⟩
    let a : Anforderung := ⟨⟨2027, 3, 8⟩, some ⟨2027, 3, 12⟩⟩
    let h : Datum := ⟨2027, 6, 1⟩
    let p : Parallel := .abgeschlossen ⟨2027, 5, 20⟩ ⟨2027, 5, 26⟩
    paralleltage [] b (.laeuft ⟨2027, 3, 8⟩) ⟨2027, 3, 10⟩ = 2 ∧
    hemmzeitraum [] b 20 (some ⟨⟨2027, 3, 8⟩, none⟩) .keines ⟨2027, 3, 8⟩ = some (⟨2027, 3, 8⟩, ⟨2027, 3, 8⟩) ∧
    doppeltage [] b 20 (some a) .keines h = 0 ∧
    parallelRechtzeitig [] b 20 none .keines h = false ∧
    parallelRechtzeitig [] b 20 none (.laeuft ⟨2027, 5, 25⟩) h = false ∧
    parallelRechtzeitig [] b 20 (some a) (.laeuft ⟨2027, 5, 26⟩) h = true ∧
    parallelRechtzeitig [] b 20 none (.laeuft ⟨2027, 5, 20⟩) ⟨2027, 5, 20⟩ = true ∧
    parallelRechtzeitig [] b 20 none (.abgeschlossen ⟨2027, 5, 25⟩ ⟨2027, 5, 26⟩) h = false ∧
    parallelRechtzeitig [] b 20 none (.abgeschlossen ⟨2027, 5, 24⟩ ⟨2027, 5, 26⟩) h = true ∧
    parallelRechtzeitig [] b 20 none p ⟨2027, 5, 20⟩ = true ∧
    ruht [] b 20 none p ⟨2027, 5, 25⟩ = true ∧ ruht [] b 20 none p ⟨2027, 5, 26⟩ = false := by
  decide +kernel

end AustrianLawLean.BWG.Beurteilungsverfahren
