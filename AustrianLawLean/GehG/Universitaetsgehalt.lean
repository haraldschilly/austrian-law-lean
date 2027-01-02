import AustrianLawLean.GehG.LehrpersonenGehalt
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.GehG.Grundsaetze
import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.VBG.Abfertigung
import AustrianLawLean.VBG.VertragsassistentenEntgelt

/-!
# GehG 1956 §§ 48 bis 50a, 53b, 54: Gehalt, Zulagen, Vergütung und Abfertigung der Universitätslehrer

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 48 (`NOR40274367`),
§ 48a (`NOR40274368`), § 49 (`NOR40274369`), § 49a (`NOR40168436`), § 49b (`NOR40168437`), § 50 (`NOR40274370`), § 50a (`NOR40159151`),
§ 53b (`NOR40274372`), § 54 (`NOR40133938`).

Zitate:
* **§ 48 Abs 6 GehG:** „wenn der Wissenschafter oder Künstler sich vor seiner Ernennung oder vor einer Maßnahme nach Abs. 5 schriftlich verpflichtet,
  innerhalb von drei Jahren nach seinem Dienstantritt oder einer Maßnahme nach Abs. 5 seinen Arbeitsplatz nicht aufzugeben.“
* **§ 49 Abs 2 GehG:** „die oder der eine tatsächliche Verwendungsdauer von mehr als sechs Jahren als Universitätsassistentin oder Universitätsassistent
  aufweist, gebührt eine ruhegenussfähige Dienstzulage.“ „Ab Erlangung der Lehrbefugnis als Universitätsdozent oder in jenen Fächern, in denen eine
  Habilitation nicht möglich ist, ab der Erlangung einer gleichzuwertenden Befähigung, gebührt eine erhöhte Dienstzulage.“
* **§ 50 Abs 1 GehG:** „Der Universitätsassistentin oder dem Universitätsassistenten gebührt eine Dienstalterszulage im Ausmaß des in der Tabelle
  gemäß § 56 für die Verwendungsgruppe L 1 angeführten Betrages.“
* **§ 54 Abs 3 GehG:** „so ist er verpflichtet, die Abfertigung nach Abs. 2 soweit zu erstatten, als die ihrer Berechnung zugrunde gelegte Zahl der
  Monatsbezüge höher ist als die Zahl der Monatsentgelte, die einem Vertragsbediensteten des Bundes mit gleicher für die Bemessung der Abfertigung
  anrechenbarer Dienstzeit zusteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Universitätslehrer im Sinne des § 154 BDG als Bundesbeamtinnen und Bundesbeamte (lit a Universitätsprofessoren, lit b
Universitätsdozenten, lit c Universitätsassistenten; lit d Bundeslehrer fällt nicht unter diese Paragrafen). Nicht Vertragsbedienstete
(`VBG.Vertragsprofessoren`, `VBG.Vertragsdozenten`, `VBG.VertragsassistentenEntgelt`) und nicht Angestellte der Universitäten. Beträge in Cent.

## Rechtsprechung

Abgefragt (VwGH, Norm, erste Seite): §§ 48 (7 Treffer, Kopfdaten), 49a (9, Kopfdaten), 50 (6, Rechtssätze gelesen), 50a (17, Kopfdaten), 53b (0),
54 (22, 10 Rechtssätze gelesen). Justiz und VfGH nicht abgefragt.

* **VwGH 96/12/0148:** § 54 Abs 3 begründet bei einem unmittelbaren Anschlussdienstverhältnis zum Bund nur einen Anspruch auf den gekürzten Betrag
  (keine volle Auszahlung mit späterer Rückforderung). Die Höhe ist dieselbe; das Modell rechnet die Kürzung.
* **VwGH 2004/12/0028:** § 54 Abs 3 erfasst jede Art von Bundesdienstverhältnis.
* **VwGH 92/12/0180:** Zeiten als Vertragsassistentin oder -assistent zählen bei der Abfertigung des § 54 nicht mit (ältere Fassung).
* **VwGH 2000/12/0075:** Überleitung nach § 48 Abs 11 (Stufe 13 und Dienstalterszulage); nicht gerechnet.

## Spannungen

### Welcher Betrag der Dienstalterszulage einer Universitätsassistentin
**Art:** Wortlaut
**Wortlaut:** § 50 Abs 1 verweist auf „den“ in der Tabelle des § 56 für L 1 angeführten Betrag, dort stehen zwei (kleine und große
Dienstalterszulage), und § 50 Abs 1 nennt keine Wartezeit.
**Rechtsprechung:** keine gelesen.
**Modell:** `dazAssistent` gibt `none`; `dazAssistentLesart56` rechnet die Lesart, dass auch die Wartezeiten des § 56 gelten.

### Habilitation vor sechs Jahren
**Art:** Wortlaut
**Wortlaut:** § 49 Abs 2 Satz 3 gibt ab der Lehrbefugnis eine „erhöhte Dienstzulage“; ob auch ohne die sechs Jahre des Satzes 1, sagt er nicht.
**Rechtsprechung:** keine gelesen.
**Modell:** `dienstzulageAssistent` gibt bei Lehrbefugnis und höchstens sechs Jahren `offen`.

## Befunde

* Die Dienstzulage der Universitätsassistenten setzt mehr als sechs Jahre voraus; Teilzeit als Vertragsassistenz zählt zu 75 % (`gehg_uni_dienstzulage_frist`).
* Die Abfertigung nach § 54 ist nach Endigungsart gestaffelt und wird bei Wiederaufnahme binnen vier Jahren auf das Maß des Vertragsbediensteten
  gekürzt (`gehg_uni_abfertigung_erstattung`).

## Annahmen

* Die Gehaltsstufe nach Überstellung oder Ernennung wird aus den Monaten in zweijährigen Stufen gerechnet (§ 8), mit der jeweils höchsten Stufe als Grenze.
* Der Referenzbetrag (§ 3 Abs 4) ist Eingabe (`GehG.Gehaltsschema.referenzbetrag`); Rundung ab- und aufgerundet.
* Ob heute noch Ernennungen nach §§ 48 Abs 3 bis 10 oder Überstellungen nach § 48a vorkommen, ist nicht geprüft.

## Nicht modelliert

* Die Überleitungen 1998 (§ 48 Abs 11 und 12) und die Anrechnung der Dienstalterszulage: abgeschlossene Vorgänge; die Stufe danach ist Eingabe.
@nicht-modelliert p48/abs11/satz1, p48/abs11/satz2, p48/abs11/satz3, p48/abs11/satz4, p48/abs11/satz5, p48/abs12/satz1, p48/abs12/satz2: Überleitung in die Gruppe des UOG 1993 und KUOG, abgeschlossen; Stufe und Vorrückungstermin nach der Überleitung sind Eingabe
@nicht-modelliert p48a/abs4: gilt, als wäre vorher zum Universitätsassistenten ernannt worden; die hypothetische Stufe als Assistent ist Eingabe von `dozentStufeNachUeberstellung`
@nicht-modelliert p48a/abs5: Anwendung von Abs 3 auf Universitätsassistenten an Universitäten der Künste (§ 170 Abs 4 BDG); die Rechnung ist `dozentStufeNachUeberstellung`, der Personenkreis ist nicht geprüft
@nicht-modelliert p53b/abs6: Nachzahlung für das Kalenderjahr 1999 nur auf Antrag für am 1. Jänner 2000 Ausgeschiedene; verbraucht
@nicht-modelliert p53b/abs2/satz1: Einleitungssatz
@nicht-modelliert p53b/abs2/z1: § 15 Abs 1 letzter Satz (Anspruch nur bei Anspruch auf Gehalt) steht in `GehG.Nebengebuehren.anspruchImZeitraum`

Mutation (`tools/mutiere.py`): 8 Überlebende im ersten Lauf, durch Beispiele getötet; gleichwertig bleibt `7200` → `7201` in
`dienstzulageAssistent` (100·voll + 75·teil ist ein Vielfaches von 25).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 48a, 49, 49a, 49b, 50, 50a, 53b, 54 GehG 1956, VwGH 96/12/0148, 2004/12/0028, 92/12/0180 | `gehg_uni_dienstzulage_frist`, `gehg_uni_abfertigung_erstattung`, `gehg_uni_gehalt_stufen`

namespace AustrianLawLean.GehG.Universitaetsgehalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)

/-- Universitätslehrer nach § 154 BDG (lit a bis c) als Beamtinnen und Beamte, und alle anderen. -/
inductive Lehrer
  | professor | dozent | assistent | andere
  deriving DecidableEq, Repr

/-! ## Gehalt der Universitätsprofessoren (§ 48) -/

/-- Die drei Verwendungsgruppen des § 48 Abs 1: Universitätsprofessoren (UOG 1993 oder KUOG), außerordentliche und ordentliche Universitätsprofessoren. -/
inductive Professur
  | uog | ausserordentlich | ordentlich
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Gehalt in Cent je Gehaltsstufe 1, 2, …. @key p48/abs1 -/
def professorTabelle : Professur → List Nat
  | .uog => [531630, 557590, 586700, 615930, 645180, 674430, 703670, 742530, 781660, 832550, 883570, 934460, 985490]
  | .ausserordentlich => [473430, 488080, 502580, 517060, 531630, 557590, 586700, 615930, 645180, 674430, 703670, 742530, 781660, 832550, 883570]
  | .ordentlich => [615930, 645180, 674430, 703670, 742530, 781660, 832550, 883570, 934460, 985490]

/-- § 48 Abs 1: Gehalt in der Stufe; `none`: für die Stufe kein Betrag. -/
def professorGehalt (g : Professur) (stufe : Nat) : Option Nat := if stufe = 0 then none else (professorTabelle g)[stufe - 1]?

/-- § 48 Abs 2: Das Gehalt beginnt, soweit nichts anderes bestimmt ist, mit der Gehaltsstufe 1. @key p48/abs2 -/
def anfangsstufe (abweichend : Option Nat) : Nat := abweichend.getD 1

/-- Befund: Die Tabellen haben 13, 15 und 10 Stufen; ohne Abweichung beginnt das Gehalt in Stufe 1. -/
theorem gehg_uni_gehalt_stufen :
    (professorTabelle .uog).length = 13 ∧ (professorTabelle .ausserordentlich).length = 15 ∧ (professorTabelle .ordentlich).length = 10 ∧
    professorGehalt .uog 13 = some 985490 ∧ professorGehalt .ordentlich 11 = none ∧ professorGehalt .uog 0 = none ∧ anfangsstufe none = 1 ∧
    anfangsstufe (some 4) = 4 := by decide

example : professorGehalt .uog 1 = some 531630 ∧ professorGehalt .ausserordentlich 1 = some 473430 ∧ professorGehalt .ausserordentlich 15 = some 883570 ∧
    professorGehalt .ordentlich 1 = some 615930 ∧ (professorTabelle .uog).sum = 9475390 ∧ (professorTabelle .ausserordentlich).sum = 9536590 ∧
    (professorTabelle .ordentlich).sum = 7799470 := by decide

/-- § 48 Abs 3 bis 6: Darf der Bundespräsident ein höheres Gehalt gewähren? `anlass`: Gewinnung aus dem In- oder Ausland bei der Ernennung
    (Abs 3) oder Abwehr einer Berufung ins Ausland oder einer Stellung außerhalb des Hochschulwesens (Abs 5); `notwendig`: die Gewährung ist dafür
    erforderlich (Abs 3 und 5); `verpflichtung`: schriftlich vorher zugesagt, den Arbeitsplatz drei Jahre nicht aufzugeben. Nein ohne Verpflichtung
    oder wenn nicht notwendig; nie `ja` (Ermessen des Bundespräsidenten; Abs 3 nennt nur Universitätsprofessoren und Ordentliche
    Universitätsprofessoren).
    @key p48/abs3 @key p48/abs5 @key p48/abs6 -/
def hoeheresGehalt (notwendig : Wertung) (verpflichtung : Bool) : Wertung :=
  if !verpflichtung || notwendig = .nein then .nein else .offen

/-- § 48 Abs 4: In der zweiten besoldungsrechtlichen Kategorie der Gruppe der Universitätsprofessoren (UOG 1993) ist anlässlich der Ernennung nur
    die Einstufung in die Stufen 1 bis 5 zulässig. `true`: die Einstufung ist zulässig (soweit dieser Absatz sie betrifft). @key p48/abs4 -/
def einstufungZulaessig (zweiteKategorie : Bool) (stufe : Nat) : Bool := !zweiteKategorie || (1 ≤ stufe && stufe ≤ 5)

/-- § 48 Abs 7: § 12 ist auf Universitätsprofessoren (UOG 1993) und Ordentliche Universitätsprofessoren nicht anzuwenden. @key p48/abs7 -/
def paragraf12Anwendbar (g : Professur) : Wertung := if g = .ausserordentlich then .offen else .nein

example : hoeheresGehalt .nein true = .nein ∧ hoeheresGehalt .ja false = .nein ∧ hoeheresGehalt .ja true = .offen ∧
    hoeheresGehalt .offen true = .offen ∧ einstufungZulaessig true 5 = true ∧ einstufungZulaessig true 6 = false ∧
    einstufungZulaessig true 0 = false ∧ einstufungZulaessig false 9 = true ∧ paragraf12Anwendbar .uog = .nein ∧
    paragraf12Anwendbar .ordentlich = .nein ∧ paragraf12Anwendbar .ausserordentlich = .offen := by decide

/-- Stufe und die in ihr zurückgelegten Monate, wenn `monate` Monate in der Gruppe als zurückgelegt gelten (zwei Jahre je Stufe, höchstens
    `hoechst`, § 8). -/
def stufeAusMonaten (monate hoechst : Nat) : Nat × Nat :=
  let s := min (1 + monate / 24) hoechst
  (s, monate - 24 * (s - 1))

example : stufeAusMonaten 0 15 = (1, 0) ∧ stufeAusMonaten 23 15 = (1, 23) ∧ stufeAusMonaten 24 15 = (2, 0) ∧ stufeAusMonaten 400 15 = (15, 64) := by decide

/-- § 48 Abs 8 und 9: Ernennung einer Universitätsassistentin (Abs 8) oder einer Person, die vorher nicht Assistentin war (Abs 9, über den
    gedachten Weg als Assistentin), zum außerordentlichen Universitätsprofessor: Es gebührt die Stufe, als wäre die Zeit bis zur bisherigen
    Gehaltsstufe (`zeitBisher`, Monate) in dem vier Jahre übersteigenden Ausmaß als außerordentlicher Professor zurückgelegt.
    @key p48/abs8 @key p48/abs9 -/
def aoStufeNachErnennung (zeitBisher : Nat) : Nat × Nat := stufeAusMonaten (zeitBisher - 48) 15

/-- § 48 Abs 10: Ernennung eines außerordentlichen zum ordentlichen Universitätsprofessor: Zeit bis zur bisherigen Stufe, dazu die in der höchsten
    ao-Stufe (15) verbrachte Zeit bis zu vier Jahren, im zwölf Jahre übersteigenden Ausmaß; die §§ 8 und 10 gelten, gehemmte Zeiten sind schon
    abgezogen. @key p48/abs10/satz1 @key p48/abs10/satz2 @key p48/abs10/satz3 -/
def oStufeNachErnennung (zeitBisher zeitInHoechsterAoStufe : Nat) : Nat × Nat :=
  stufeAusMonaten (zeitBisher + min zeitInHoechsterAoStufe 48 - 144) 10

example : aoStufeNachErnennung 48 = (1, 0) ∧ aoStufeNachErnennung 72 = (2, 0) ∧ aoStufeNachErnennung 24 = (1, 0) ∧
    oStufeNachErnennung 336 60 = (10, 24) ∧ oStufeNachErnennung 336 48 = (10, 24) ∧ oStufeNachErnennung 168 0 = (2, 0) ∧
    oStufeNachErnennung 144 24 = (2, 0) ∧ oStufeNachErnennung 100 0 = (1, 0) := by decide

example : einstufungZulaessig true 1 = true ∧ aoStufeNachErnennung 480 = (15, 96) := by decide

/-! ## Universitätsdozenten (§ 48a) -/

/-- § 48a Abs 1: Gehalt des Universitätsdozenten (§ 154 lit b BDG) in Cent, Stufen 1 bis 17. @key p48a/abs1 -/
def dozentTabelle : List Nat :=
  [358210, 368970, 397470, 465250, 491810, 518330, 544980, 571520, 598150, 624680, 651360, 677860, 705830, 738940, 775770, 812750, 840440]

/-- § 48a Abs 1: Gehalt in der Stufe. -/
def dozentGehalt (stufe : Nat) : Option Nat := if stufe = 0 then none else dozentTabelle[stufe - 1]?

/-- § 48a Abs 3: Bei der Überstellung einer Universitätsassistentin mit der Lehrbefugnis zur Universitätsdozentin gebührt die Stufe, als wäre die
    Zeit bis zur bisherigen Gehaltsstufe (`zeit`, Monate) als Dozentin zurückgelegt. Ohne Lehrbefugnis nichts nach diesem Absatz.
    @key p48a/abs3 -/
def dozentStufeNachUeberstellung (lehrbefugnis : Bool) (zeit : Nat) : Option (Nat × Nat) :=
  if lehrbefugnis then some (stufeAusMonaten zeit 17) else none

example : dozentTabelle.length = 17 ∧ dozentGehalt 1 = some 358210 ∧ dozentGehalt 17 = some 840440 ∧ dozentGehalt 18 = none ∧
    dozentGehalt 0 = none ∧ dozentTabelle.sum = 10142320 ∧ dozentStufeNachUeberstellung true 72 = some (4, 0) ∧
    dozentStufeNachUeberstellung false 72 = none ∧ dozentStufeNachUeberstellung true 500 = some (17, 116) := by decide

/-! ## Universitätsassistenten (§ 49) -/

/-- § 49 Abs 1: Gehalt der Universitätsassistentin in Cent wie bei Lehrpersonen der Gruppe L 1. @key p49/abs1 -/
def assistentGehalt (stufe : Nat) : Option Nat := LehrpersonenGehalt.gehalt .l1 stufe

/-- § 49 Abs 2 Satz 1 und 2: Steht die Dienstzulage zu? `vollMonate`: Monate als Universitätsassistentin und als vollbeschäftigte
    Vertragsassistentin; `teilMonate`: Monate als teilbeschäftigte Vertragsassistentin (75 %). Mehr als sechs Jahre: 100·voll + 75·teil > 7200.
    Mit Lehrbefugnis und höchstens sechs Jahren offen (siehe Spannungen). Nur Beamtinnen und Beamte.
    @key p49/abs2/satz1 @key p49/abs2/satz2 -/
def dienstzulageAssistent (l : Lehrer) (vollMonate teilMonate : Nat) (lehrbefugnis : Bool) : Wertung :=
  if l ≠ .assistent then .offen
  else if 7200 < 100 * vollMonate + 75 * teilMonate then .ja
  else if lehrbefugnis then .offen else .nein

/-- Befund: Genau sechs Jahre genügen nicht; Teilzeit als Vertragsassistenz zählt nur zu 75 %. -/
theorem gehg_uni_dienstzulage_frist :
    dienstzulageAssistent .assistent 72 0 false = .nein ∧ dienstzulageAssistent .assistent 73 0 false = .ja ∧
    dienstzulageAssistent .assistent 0 96 false = .nein ∧ dienstzulageAssistent .assistent 0 97 false = .ja ∧
    dienstzulageAssistent .assistent 60 16 false = .nein ∧ dienstzulageAssistent .assistent 60 17 false = .ja ∧
    dienstzulageAssistent .assistent 72 0 true = .offen ∧ dienstzulageAssistent .dozent 100 0 false = .offen := by decide

example : dienstzulageAssistent .assistent 71 2 false = .ja := by decide

/-- § 49 Abs 2 Satz 4 und Abs 2a: Dienstzulage in Cent, ohne und mit Lehrbefugnis, Gehaltsstufen 1 bis 16. -/
def zulageTabelle : List (Nat × Nat) :=
  [(12280, 44070), (18640, 58370), (26570, 66460), (26730, 66600), (26570, 66600), (26730, 66890), (26860, 67010), (26860, 67010),
   (26860, 67010), (26860, 67010), (26860, 67010), (26860, 68470), (26860, 74950), (29490, 85400), (37280, 93050), (37280, 93050)]

/-- § 49 Abs 2a: Beträge für nach § 169c Abs 1 Übergeleitete bis zum Erreichen der Zielstufe. -/
def zulageTabelle2a : List (Nat × Nat) :=
  [(15890, 55770), (26570, 66460), (26730, 66600), (26570, 66600), (26570, 66890), (26860, 67010), (26860, 67010), (26860, 67010),
   (26860, 67010), (26860, 67010), (26860, 67150), (26860, 72360), (27010, 82760), (37280, 93050), (37280, 93050), (37280, 93050)]

/-- § 49 Abs 2 Satz 3 und 4 und Abs 2a: Betrag der (erhöhten) Dienstzulage der Stufe; `none`: Stufe außerhalb 1 bis 16. @key p49/abs2/satz3
    @key p49/abs2/satz4 @key p49/abs2a -/
def dienstzulageBetrag (stufe : Nat) (lehrbefugnis uebergeleitetVorZielstufe : Bool) : Option Nat :=
  if stufe = 0 then none
  else ((if uebergeleitetVorZielstufe then zulageTabelle2a else zulageTabelle)[stufe - 1]?).map
    (fun z => if lehrbefugnis then z.2 else z.1)

example : dienstzulageBetrag 1 false false = some 12280 ∧ dienstzulageBetrag 1 true false = some 44070 ∧
    dienstzulageBetrag 1 false true = some 15890 ∧ dienstzulageBetrag 13 true true = some 82760 ∧ dienstzulageBetrag 16 true false = some 93050 ∧
    dienstzulageBetrag 17 false false = none ∧ dienstzulageBetrag 0 false false = none ∧ zulageTabelle.length = 16 ∧ zulageTabelle2a.length = 16 ∧
    (zulageTabelle.map (·.1)).sum = 429590 ∧ (zulageTabelle.map (·.2)).sum = 1118960 ∧ (zulageTabelle2a.map (·.1)).sum = 449200 ∧
    (zulageTabelle2a.map (·.2)).sum = 1158790 := by decide

/-! ## Forschungszulage und Aufwandsentschädigung (§§ 49a, 49b) -/

/-- § 49a Abs 1 und 3: Forschungszulage in Cent (ab-, aufgerundet) vom Referenzbetrag (§ 3 Abs 4): Professoren und Dozenten 17,45 %, Assistenten
    10,91 %; für andere `none`. Die Ansprüche nach § 49 Abs 2 bleiben daneben. @key p49a/abs1/satz1 @key p49a/abs3 @key p49a/abs2 -/
def forschungszulage (l : Lehrer) (referenz : Nat) : Option (Nat × Nat) :=
  match l with
  | .professor | .dozent => some (abUndAuf (referenz * 1745) 10000)
  | .assistent => some (abUndAuf (referenz * 1091) 10000)
  | .andere => none

/-- § 49a Abs 1 Satz 2: Abgegolten sind alle zeitlichen und mengenmäßigen Mehrleistungen, ausgenommen die ärztlichen Journal- und
    Bereitschaftsdienste (gleicher Wortlaut wie § 54a Abs 1 VBG). @key p49a/abs1/satz2 -/
def abgegolten (m : VBG.VertragsassistentenEntgelt.Mehrleistung) : Wertung := VBG.VertragsassistentenEntgelt.abgegolten true m

/-- § 49a Abs 1 Satz 3: 71,35 % der Forschungszulage gelten als Abgeltung für zeitliche Mehrleistungen. @key p49a/abs1/satz3 -/
def zeitlicherAnteil (zulage : Nat) : Nat × Nat := VBG.VertragsassistentenEntgelt.zeitlicherAnteil zulage

/-- § 49b: Aufwandsentschädigung vom Referenzbetrag: Professoren und Dozenten 4 %, Assistenten 3,5 %. @key p49b/t1/satz1 @key p49b/t1/satz2 -/
def aufwandsentschaedigung (l : Lehrer) (referenz : Nat) : Option (Nat × Nat) :=
  match l with
  | .professor | .dozent => some (abUndAuf (referenz * 400) 10000)
  | .assistent => some (abUndAuf (referenz * 350) 10000)
  | .andere => none

example : forschungszulage .professor 352235 = some (61465, 61466) ∧ forschungszulage .dozent 100000 = some (17450, 17450) ∧
    forschungszulage .assistent 100000 = some (10910, 10910) ∧ forschungszulage .andere 100000 = none ∧
    aufwandsentschaedigung .professor 100000 = some (4000, 4000) ∧ aufwandsentschaedigung .assistent 100000 = some (3500, 3500) ∧
    aufwandsentschaedigung .dozent 100001 = some (4000, 4001) ∧ aufwandsentschaedigung .andere 100000 = none ∧
    abgegolten .zeitlich = .ja ∧ abgegolten .mengenmaessig = .ja ∧ abgegolten .journalOderBereitschaft = .nein ∧
    zeitlicherAnteil 10000 = (7135, 7135) := by decide

/-! ## Dienstalterszulage (§ 50) -/

/-- § 50 Abs 2 und 4: Dienstalterszulage der Universitätsprofessorin (§ 154 lit a BDG) in Cent nach `monate` im Dienststand in der höchsten
    Gehaltsstufe (gehemmte Zeiten nach §§ 8, 10 schon abgezogen): ab 48 Monaten 1 062 €, sonst 0. @key p50/abs2/satz1 @key p50/abs2/satz2
    @key p50/abs4 -/
def dazProfessor (monate : Nat) : Nat := if 48 ≤ monate then 106200 else 0

/-- § 50 Abs 3: Dienstalterszulage der Universitätsdozentin: 140,30 € ab zwei, 557,70 € ab vier Jahren in der höchsten Gehaltsstufe.
    @key p50/abs3/satz1 @key p50/abs3/satz2 @key p50/abs3/satz3 @key p50/abs3/satz4 -/
def dazDozent (monate : Nat) : Nat := if 48 ≤ monate then 55770 else if 24 ≤ monate then 14030 else 0

/-- § 50 Abs 1: Dienstalterszulage der Universitätsassistentin „im Ausmaß des in der Tabelle gemäß § 56 für die Verwendungsgruppe L 1 angeführten Betrages“: die
    Tabelle nennt zwei Beträge, welcher gemeint ist, sagt der Absatz nicht (siehe Spannungen); ohne Lesart kein Betrag. @key p50/abs1 -/
def dazAssistent (_monate : Nat) : Option Nat := none

/-- Lesart zu § 50 Abs 1: auch die Wartezeiten und die beiden Beträge des § 56 für L 1 gelten. -/
def dazAssistentLesart56 (monate : Nat) : Nat := LehrpersonenGehalt.dienstalterszulage .l1 monate

example : dazProfessor 47 = 0 ∧ dazProfessor 48 = 106200 ∧ dazDozent 23 = 0 ∧ dazDozent 24 = 14030 ∧ dazDozent 47 = 14030 ∧
    dazDozent 48 = 55770 ∧ dazAssistent 100 = none ∧ dazAssistentLesart56 24 = 14030 ∧ dazAssistentLesart56 48 = 55910 := by decide

/-! ## Besondere Dienstalterszulage (§ 50a) -/

/-- § 50a Abs 4: Zeiten vergleichbarer Verwendung an ausländischen Universitäten, die bei den 15 Jahren mitzählen: in EWR-Staaten (Z 1), in der
    Türkei nach dem 31. Dezember 1979 (Z 2), in der Schweiz (Z 3), alle in Monaten. @key p50a/abs4/satz1 @key p50a/abs4/z1 @key p50a/abs4/z2
    @key p50a/abs4/z3 @key p50a/abs4/s1 -/
def dienstzeit15 (oesterreich ewr tuerkeiNach1979 schweiz : Nat) : Nat := oesterreich + ewr + tuerkeiNach1979 + schweiz

/-- § 50a Abs 1 und 2: Besondere Dienstalterszulage in Cent, in Höhe der Dienstalterszulage des § 50 Abs 4 (die Erhöhung nach § 48 Abs 3 und 5 gilt für sie nicht): 15 Jahre
    Dienstzeit als Professorin (`dienstzeit`, Monate, siehe `dienstzeit15`) und vier Jahre im Dienststand im Bezug der Dienstalterszulage
    (`bezug`). @key p50a/abs1 @key p50a/abs2 -/
def besondereDaz (dienstzeit bezug : Nat) : Nat := if 180 ≤ dienstzeit && 48 ≤ bezug then 106200 else 0

/-- § 50a Abs 3: Mit dem Anfall vermindert sich eine nach der Fassung bis 28. Februar 1998 zuerkannte Kollegiengeldabgeltung um das Siebenfache
    der besonderen Dienstalterszulage, höchstens auf die nach §§ 51, 51a gebührende (`neu`). @key p50a/abs3 -/
def kollegiengeldNachDaz (alt neu daz : Nat) : Nat := if daz = 0 then alt else max (alt - 7 * daz) (min alt neu)

example : dienstzeit15 100 40 24 16 = 180 ∧ besondereDaz 179 48 = 0 ∧ besondereDaz 180 47 = 0 ∧ besondereDaz 180 48 = 106200 ∧
    kollegiengeldNachDaz 1000000 100000 106200 = 256600 ∧ kollegiengeldNachDaz 1000000 500000 106200 = 500000 ∧
    kollegiengeldNachDaz 1000000 100000 0 = 1000000 ∧ kollegiengeldNachDaz 400000 500000 106200 = 400000 := by decide

example : kollegiengeldNachDaz 1000 0 1 = 993 := by decide

/-! ## Vergütung für ärztliche Aufgaben (§ 53b) -/

/-- § 53b Abs 1: Vergütung in Cent für die Mitwirkung nach § 155 Abs 5 BDG von Assistenten und Dozenten in ärztlicher oder zahnärztlicher
    Verwendung; erhöht auf 761,30 € für die Dauer einer die Arbeitszeitgrenzen voll ausschöpfenden Vereinbarung nach § 3 Abs 4 und § 4 KA-AZG.
    Sonst `none`. @key p53b/abs1/satz1 @key p53b/abs1/satz2 @key p53b/abs1/satz3 -/
def verguetung (l : Lehrer) (aerztlich mitwirkung vollausschoepfend : Bool) : Option Nat :=
  if (l = .assistent || l = .dozent) && aerztlich && mitwirkung then some (if vollausschoepfend then 76130 else 55770) else none

/-- § 53b Abs 4: Bei Herabsetzung der Wochendienstzeit (§§ 50a, 50b, 50e, 50g BDG) oder Teilzeit nach MSchG oder VKG im Ausmaß, das der
    Wochendienstzeit entspricht (`teil` von `voll` Stunden), ab- und aufgerundet; ohne Maßnahme voll. Die Verringerung wirkt für die Dauer der
    Maßnahme, abweichend von Abs 3. @key p53b/abs4/satz1 @key p53b/abs4/z1 @key p53b/abs4/z2 @key p53b/abs4/z3 @key p53b/abs4/s1/satz1
    @key p53b/abs4/s1/satz2 -/
def verguetungBeiTeilzeit (v : Nat) (massnahme : Bool) (teil voll : Nat) : Option (Nat × Nat) :=
  if !massnahme then some (v, v) else if voll = 0 || voll < teil then none else some (abUndAuf (v * teil) voll)

example : verguetungBeiTeilzeit 55770 true 40 40 = some (55770, 55770) := by decide

/-- § 53b Abs 2 Z 2: Ruhen bei Unterbleiben der Mitwirkung für mehr als einen Monat wie bei § 15 Abs 5; Freistellungen nach § 160 BDG mit Bezügen
    wie die dort genannten Zeiten (`ausgenommeneTage`). @key p53b/abs2/z2/satz1 @key p53b/abs2/z2/lita @key p53b/abs2/z2/litb -/
def ruhen (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) :=
  Nebengebuehren.ruhenszeitraum beginn letzterTag ausgenommeneTage

/-- § 53b Abs 3 Satz 1 bis 3: Wirksamwerden: mit dem auf den maßgebenden Tag folgenden Monatsersten, am Monatsersten selbst mit diesem Tag; der
    Anfall (`anfall`) auch mit dem Monatsersten, wenn der Tag nach dem Ersten, aber nicht nach dem ersten Arbeitstag des Monats liegt. Maßgebend
    ist der Tag des Ereignisses. @key p53b/abs3/satz1 @key p53b/abs3/satz2 @key p53b/abs3/satz3 -/
def wirksam (anfall : Bool) (ereignis ersterArbeitstag : Datum) : Datum :=
  if anfall && le ereignis ersterArbeitstag then Bezuege.monatserster ereignis else Bezuege.wirksamAb ereignis

/-- § 53b Abs 3 Satz 4: Die §§ 12c bis 13 über Kürzung und Entfall der Bezüge bleiben unberührt. @key p53b/abs3/satz4 -/
def kuerzungBleibt (paragraf12cBis13Anwendbar : Bool) : Wertung := if paragraf12cBis13Anwendbar then .ja else .offen

example : verguetung .assistent true true false = some 55770 ∧ verguetung .dozent true true true = some 76130 ∧
    verguetung .professor true true false = none ∧ verguetung .assistent false true false = none ∧ verguetung .assistent true false false = none ∧
    verguetungBeiTeilzeit 55770 true 20 40 = some (27885, 27885) ∧ verguetungBeiTeilzeit 55770 true 30 40 = some (41827, 41828) ∧
    verguetungBeiTeilzeit 55770 false 20 40 = some (55770, 55770) ∧ verguetungBeiTeilzeit 55770 true 41 40 = none ∧
    verguetungBeiTeilzeit 55770 true 0 0 = none ∧ kuerzungBleibt true = .ja ∧ kuerzungBleibt false = .offen := by decide

example : wirksam true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = ⟨2027, 3, 1⟩ ∧ wirksam true ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = ⟨2027, 3, 1⟩ ∧
    wirksam true ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧ wirksam false ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧
    wirksam false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = ⟨2027, 3, 1⟩ ∧ ruhen ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧
    ruhen ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩) := by decide +kernel

/-! ## Abfertigung (§ 54) -/

/-- Endigungsart des Dienstverhältnisses der Universitätsassistentin: Ablauf der Bestellungsdauer (§ 175 BDG), im Zusammenhang mit § 189 BDG, oder
    Zeitablauf von Gesetzes wegen (§ 177 Abs 3 BDG); anderes. -/
inductive Ende
  | bestellungsdauer | bestellungsdauer189 | zeitablauf177 | sonst
  deriving DecidableEq, Repr

/-- § 54 Abs 1 und 2: Zahl der Monatsbezüge der Abfertigung und ob die Dienstzulage nach § 49 Abs 2 außer Betracht bleibt. `verwendung`:
    tatsächliche Verwendungsdauer in Monaten (ohne Vertragsassistenz, VwGH 92/12/0180). `none`: andere Endigung, § 54 sagt nichts.
    @key p54/abs1 @key p54/abs2/satz1 @key p54/abs2/z1 @key p54/abs2/z2/satz1 @key p54/abs2/z2/lita @key p54/abs2/z2/litb @key p54/abs2/z3 -/
def monatsbezuege (l : Lehrer) (e : Ende) (verwendung : Nat) : Option (Nat × Bool) :=
  if l ≠ .assistent then none
  else match e with
    | .bestellungsdauer => some (6, false)
    | .bestellungsdauer189 => if verwendung ≤ 72 then some (6, false) else some (8, true)
    | .zeitablauf177 => some (10, false)
    | .sonst => none

/-- § 54 Abs 3 Satz 1: Zu erstattende Monatsbezüge, wenn die ehemalige Assistentin binnen vier Jahren nach dem Ende wieder in den Bundesdienst oder in
    ein Arbeitsverhältnis zu einer Universität aufgenommen wird: die Zahl der Abfertigung abzüglich des Vielfachen eines Vertragsbediensteten mit
    gleicher anrechenbarer Dienstzeit (§ 84 Abs 4 VBG, `VBG.Abfertigung.vielfaches`). Sonst 0. `none`: Aufnahme vor dem Ende.
    @key p54/abs3/satz1 -/
def erstattungsMonate (monate dienstzeit : Nat) (ende : Datum) (aufnahme : Datum) (bundesdienstOderUniversitaet : Bool) : Option Nat :=
  if lt aufnahme ende then none
  else if !bundesdienstOderUniversitaet || lt (plusJahre ende 4) aufnahme then some 0
  else some (monate - (VBG.Abfertigung.vielfaches dienstzeit).getD 0)

/-- § 54 Abs 3 Satz 2: Der Erstattungsbetrag wird nach § 13a Abs 2 bis 4 sinngemäß hereingebracht. @key p54/abs3/satz2 -/
def hereinbringen (abzugMoeglich leistetErsatz : Bool) : Grundsaetze.Hereinbringung := Grundsaetze.hereinbringung abzugMoeglich leistetErsatz

/-- Befund: Die Staffel der Abfertigung und die Kürzung auf das Maß des Vertragsbediensteten bei Wiederaufnahme binnen vier Jahren. -/
theorem gehg_uni_abfertigung_erstattung :
    monatsbezuege .assistent .bestellungsdauer189 72 = some (6, false) ∧ monatsbezuege .assistent .bestellungsdauer189 73 = some (8, true) ∧
    erstattungsMonate 10 96 ⟨2027, 1, 31⟩ ⟨2031, 1, 31⟩ true = some 7 ∧ erstattungsMonate 10 96 ⟨2027, 1, 31⟩ ⟨2031, 2, 1⟩ true = some 0 ∧
    erstattungsMonate 6 24 ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ true = some 6 := by decide +kernel

example : monatsbezuege .assistent .bestellungsdauer 10 = some (6, false) ∧ monatsbezuege .assistent .zeitablauf177 10 = some (10, false) ∧
    monatsbezuege .assistent .sonst 10 = none ∧ monatsbezuege .dozent .bestellungsdauer 10 = none ∧
    erstattungsMonate 6 96 ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ false = some 0 ∧ erstattungsMonate 6 96 ⟨2027, 1, 31⟩ ⟨2026, 12, 1⟩ true = none ∧
    hereinbringen true false = .abzug ∧ hereinbringen false true = .zumErsatzVerhalten ∧ hereinbringen false false = .vvg := by decide +kernel

end AustrianLawLean.GehG.Universitaetsgehalt
