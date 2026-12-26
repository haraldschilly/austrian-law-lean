import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Überstunden, Bereitschaft und Rufbereitschaft (§§ 24, 25)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 24 (`LOO40022561`, seit 1. 8. 2021), § 25 (`LOO12005941`,
seit 1. 3. 1994), Abruf vom 26. Dezember 2026. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 24 Abs 1**, Z 4: „der Vertragsbedienstete diese Überstunde spätestens innerhalb einer Woche nach der Leistung schriftlich meldet“.
* **§ 24 Abs 2**, Z 1: „im Verhältnis 1:1,5 in Freizeit auszugleichen“; Z 3: „im Verhältnis 1:1 in Freizeit auszugleichen und
  zusätzlich nach besoldungsrechtlichen Vorschriften abzugelten“.
* **§ 24 Abs 3**, Satz 1: „Dem Vertragsbediensteten ist bis zum Ende des auf die Leistung der Überstunden folgenden Monats mitzuteilen,
  auf welche Überstunden welche der Abgeltungsarten des Abs. 2 angewendet wird.“
* **§ 24 Abs 5a**, Z 2: „auf Verlangen der bzw. des Vertragsbediensteten (längstens binnen vier Wochen) bis einschließlich der achten
  Stunde 1 : 2 und ab der neunten Stunde 1 : 3 in Freizeit auszugleichen“.
* **§ 24 Abs 6**, Satz 1: „Ein Freizeitausgleich ist bis zum Ende des sechsten auf die Leistung der Überstunden folgenden Monats
  zulässig.“
* **§ 25 Abs 2**, Satz 2: „Rufbereitschaft gilt nicht als Dienstzeit.“

## Geltungsbeginn

§ 24 in der Fassung seit 1. 8. 2021. Die Fassungen von 2002, 2005 und 2009 sind nicht verglichen (die von 2019 kennt Abs 5 bis 5b nicht):
die Funktionen mit einem Leistungstag geben vor dem 1. 8. 2021 `none`; die übrigen Rechenhilfen prüfen keinen Stichtag. § 25 ist seit 1994 unverändert (Liste der Bestimmungen).

## Rechtsprechung

Abgefragt am 26. 12. 2026 (`ris.py judikatur`): Rechtssätze zu § 24 (Justiz, Vwgh) kein Treffer; Entscheidungstexte mit den Suchworten
‚Oö. LVBG UND Überstunden‘ kein Treffer.

## Befunde

* **Sonntagsüberstunden werden nicht von selbst in Freizeit ausgeglichen.** Ohne Verlangen sind sie abzugelten (Abs 5a Z 1), auf ein
  Verlangen binnen vier Wochen 1:2 bis zur achten und 1:3 ab der neunten Stunde auszugleichen (`sonntag_grenze`). Bei einem späteren
  Verlangen ist das Ergebnis offen.
* **Teilzeit:** Zusätzliche Stunden bis zur vollen Wochendienstzeit sind werktags 1:1 in Freizeit auszugleichen oder abzugelten, sonn-
  und feiertags abzugelten oder auf Verlangen 1:1,5 auszugleichen; außerhalb des Normaldienstplans sind sie abzugelten, Freizeit nur
  auf Antrag binnen einer Woche (Abs 4a, `ausserhalbNormaldienstplan`). Darüber gelten die Sätze der Vollzeit (`teilzeit_grenze`).

## Lesarten

* **Minuten** sind die kleinste Einheit; die Verhältnisse 1:1,5 und 1:3 sind ganzzahlig als Kreuzprodukt geschrieben (Zähler 3, 2).
* **Sonn- und Feiertagsstunden**: „bis einschließlich der achten Stunde“ zählt die Stunden je Tag (Lesart; der Satz nennt keinen Bezug).
* **‚(längstens binnen vier Wochen)‘** (Abs 5a Z 2, 5b Z 2) kann die Frist für das Verlangen oder die Frist für den Freizeitausgleich
  sein. Nach der ersten Lesart ist ein späteres Verlangen verspätet, nach der zweiten nicht notwendig; dafür gibt `sonntag` `offen`.
  Ein Verlangen binnen vier Wochen trägt beide Lesarten; wann dann auszugleichen ist, rechnet das Modell nicht.
* **Freizeitausgleich (Abs 6)** ist ein spätestes Datum für den Ausgleich und keine Erklärung an jemanden: Ob es an einem freien Tag
  rückt, ist offen (zwischen dem rechnerischen und dem verschobenen Tag `offen`). Die Mitteilung nach Abs 3 rückt (Lesart).
* **Teilzeit an Sonn- und Feiertagen**: Wie sich Abs 4a und Abs 5b überschneiden und ab wann die vier Wochen für das Verlangen laufen,
  sagt der Text nicht ausdrücklich.
* **Ende der Mitteilungsfrist**: Art 5 EuFrÜb wie bei Handlungsfristen (Lesart); die Wochenfrist für die Meldung
  verschiebt sich ebenso, die Verlängerung bei Verhinderung nach Abs 1 Z 4 ist eine Eingabe in Tagen.

## Nicht modelliert

* Abs 4b (flexible Arbeitszeitmodelle) und § 23 Abs 3; was ein Zeitguthaben aus Gleitzeit ist (Abs 7 Z 2 und 3 nur als Art).
* Die Höhe der Abgeltung nach den besoldungsrechtlichen Vorschriften.
* Der unionsrechtliche Begriff der Arbeitszeit (Rufbereitschaft, § 25 Abs 2) ist nicht geprüft.
* **Vertragslehrpersonen** (§ 61 Abs 2, § 68: Mehrdienstleistungen nach § 61 GehG) und die nach § 2 ausgenommenen Gruppen: die Funktionen
  gelten für sie nicht; das ist vorausgesetzt.
* § 25 Abs 1: ob Bereitschaft oder Journaldienst Dienstzeit ist; der Satz nennt es nicht (`istDienstzeit` gibt `none`).
-/

-- Modultabelle: §§ 24, 25 OÖ LVBG, Überstunden und Rufbereitschaft | `sonntag_grenze`, `teilzeit_grenze`

namespace AustrianLawLean.OoeLVBG.Ueberstunden

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Der Tag, ab dem die modellierte Fassung des § 24 gilt. -/
def stichtag24 : Datum := ⟨2021, 8, 1⟩

/-- § 24 Abs 1: die vier Voraussetzungen, unter denen eine nicht angeordnete Stunde einer angeordneten gleichsteht. -/
structure NichtAngeordnet where
  /-- Z 1: Kein zur Anordnung Befugter war erreichbar. -/
  befugterNichtErreichbar : Wertung
  /-- Z 2: Die Leistung war zur Abwehr eines Schadens unverzüglich notwendig. -/
  unverzueglichNotwendig : Wertung
  /-- Z 3: Die Notwendigkeit geht nicht auf vermeidbare Umstände der oder des Bediensteten zurück. -/
  nichtVermeidbar : Wertung
  /-- Tag der Leistung. -/
  leistung : Datum
  /-- Tag der schriftlichen Meldung, falls erstattet. -/
  meldung : Option Datum
  /-- Tage, um die sich die Frist wegen eines unabwendbaren Ereignisses verlängert. -/
  verhinderungsTage : Nat

/-- § 24 Abs 1 Z 4: Ist die Meldung binnen einer Woche (verlängert um die Verhinderung) erstattet? `meldung = none` heißt: bis zum
    Ende der Frist wurde nichts gemeldet (abgeschlossener Zeitraum); eine noch laufende Woche erfasst die Funktion nicht.
    @key 10000420/p24/abs1/z4 -/
def meldungRechtzeitig (n : NichtAngeordnet) (k : Fristkalender) : Wertung :=
  match n.meldung with
  | none => .nein
  | some m => (Regel.zivilrecht.ende k (n.leistung.plusTage (7 + n.verhinderungsTage)).toTag).rechtzeitig m.toTag

/-- § 24 Abs 1: Gilt die Stunde als Überstunde? Alle vier Voraussetzungen zugleich. `none`: Leistung vor dem 1. 8. 2021.
    @key 10000420/p24/abs1 -/
def gleichgehalten (n : NichtAngeordnet) (k : Fristkalender) : Option Wertung :=
  if Datum.lt n.leistung stichtag24 = true then none
  else some (Wertung.und n.befugterNichtErreichbar
    (Wertung.und n.unverzueglichNotwendig (Wertung.und n.nichtVermeidbar (meldungRechtzeitig n k))))

/-- § 24 Abs 2: die Abgeltungsarten. -/
inductive Abgeltungsart where
  /-- Z 1: Freizeit 1:1,5. -/
  | freizeit
  /-- Z 2: Geld nach Besoldungsrecht. -/
  | geld
  /-- Z 3: Freizeit 1:1 und zusätzlich Geld. -/
  | gemischt
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Z 1 und 3: die Minuten Freizeitausgleich für `minuten` werktägliche Überstunden; Z 2 gibt keine Freizeit. Die halben
    Minuten werden nicht gerundet (Ergebnis in halben Minuten). @key 10000420/p24/abs2 -/
def freizeitHalbeMinuten (art : Abgeltungsart) (minuten : Nat) : Nat :=
  match art with
  | .freizeit => 3 * minuten
  | .geld => 0
  | .gemischt => 2 * minuten

/-- § 24 Abs 4: zusätzliche Dienstleistung bei Teilzeit in Minuten: die Minuten bis zur vollen Wochendienstzeit und die darüber.
    `none`: keine Teilzeit (die Wochendienstzeit erreicht oder übersteigt die volle). -/
def teilzeitAufteilung (wochenMinuten vollzeitMinuten zusatzMinuten : Nat) : Option (Nat × Nat) :=
  if vollzeitMinuten ≤ wochenMinuten then none
  else
    let bisVoll := vollzeitMinuten - wochenMinuten
    some (min zusatzMinuten bisVoll, zusatzMinuten - bisVoll)

/-- § 24 Abs 4: Freizeit in halben Minuten bei Teilzeit: bis zur vollen Wochendienstzeit 1:1 (angeordneter Ausgleich in Freizeit,
    Z 1), darüber nach der angeordneten Abgeltungsart des Abs 2 (`art`). `none`: keine Teilzeit. @key 10000420/p24/abs4 -/
def teilzeitFreizeitHalbeMinuten (art : Abgeltungsart) (wochenMinuten vollzeitMinuten zusatzMinuten : Nat) : Option Nat :=
  (teilzeitAufteilung wochenMinuten vollzeitMinuten zusatzMinuten).map fun a => 2 * a.1 + freizeitHalbeMinuten art a.2

/-- § 24 Abs 5 (Stunden außerhalb der Nachtzeit sind vor Nachtstunden auszugleichen): Gehört die Stunde (Beginn 0 bis 23) zur Nachtzeit?
    @nicht-modelliert 10000420/p24/abs5: modelliert ist nur, welche Stunden zur Nachtzeit zählen; die Reihenfolge des Ausgleichs setzt eine Liste der Stunden voraus und ist nicht bearbeitet
    @nicht-modelliert 10000420/p24/abs4b: Abweichung bei flexiblen Arbeitszeitmodellen nach § 23 Abs 3; nicht bearbeitet -/
def nachtzeit (beginnStunde : Nat) : Bool := decide (22 ≤ beginnStunde ∨ beginnStunde < 6)

/-- Die Art, in der zusätzliche Stunden außerhalb des Normaldienstplans abgegolten werden. -/
inductive Ausgleich4a where
  /-- Nach besoldungsrechtlichen Vorschriften. -/
  | geld
  /-- Durch Freizeit (auf Antrag). -/
  | freizeit
  deriving DecidableEq, Repr

/-- § 24 Abs 4a: Teilzeit, Stunden außerhalb des Normaldienstplans oder Rahmens bis zur vollen Wochendienstzeit: Geld, außer die
    Freizeit wird binnen einer Woche beantragt. `none`: Leistung vor dem 1. 8. 2021 oder die Verschiebung der Woche ist offen.
    @key 10000420/p24/abs4a -/
def ausserhalbNormaldienstplan (leistung : Datum) (antrag : Option Datum) (k : Fristkalender) : Option Ausgleich4a :=
  if Datum.lt leistung stichtag24 = true then none
  else
    match antrag with
    | none => some .geld
    | some a =>
      match (Regel.zivilrecht.ende k (leistung.plusTage 7).toTag).rechtzeitig a.toTag with
      | .ja => some .freizeit
      | .nein => some .geld
      | .offen => none

/-- § 24 Abs 4a: Antrag am siebten Tag wirkt, am achten nicht. -/
theorem ooe_lvbg_ausserhalb_grenze :
    ausserhalbNormaldienstplan ⟨2026, 3, 2⟩ none (argKalender .offen) = some .geld ∧
    ausserhalbNormaldienstplan ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) (argKalender .offen) = some .freizeit ∧
    ausserhalbNormaldienstplan ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) (argKalender .offen) = some .geld := by decide +kernel

/-- § 24 Abs 5a Z 2 und 5b: Freizeit in halben Minuten für Sonn- und Feiertagsüberstunden auf Verlangen: 1:2 bis zur achten Stunde
    (480 Minuten), 1:3 ab der neunten; Teilzeit bis zur vollen Wochendienstzeit 1:1,5. -/
def sonntagHalbeMinuten (teilzeitBisVoll : Bool) (minuten : Nat) : Nat :=
  if teilzeitBisVoll then 3 * minuten
  else 4 * min minuten 480 + 6 * (minuten - 480)

/-- Die Art, in der Sonn- und Feiertagsüberstunden ausgeglichen werden. -/
inductive Sonntagsausgleich where
  /-- Abs 5a Z 1 und 5b Z 1: Abgeltung in Geld. -/
  | geld
  /-- Z 2: Freizeit, in halben Minuten. -/
  | freizeit (halbeMinuten : Nat)
  /-- Verlangen nach den vier Wochen: beide Lesarten der Klammer führen zu verschiedenen Folgen oder die Verschiebung ist strittig. -/
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 5a und 5b: Ohne Verlangen Geld, auf ein Verlangen binnen vier Wochen Freizeit (oder eine andere Aufteilung im
    flexiblen Modell, hier nicht modelliert), bei einem späteren Verlangen `offen` (zwei Lesarten der Klammer). `none`: Leistung vor
    dem 1. 8. 2021. @key 10000420/p24/abs5a @key 10000420/p24/abs5b -/
def sonntag (leistung : Datum) (verlangen : Option Datum) (teilzeitBisVoll : Bool) (minuten : Nat) (k : Fristkalender) :
    Option Sonntagsausgleich :=
  if Datum.lt leistung stichtag24 = true then none
  else
    match verlangen with
    | none => some .geld
    | some v =>
      match (Regel.zivilrecht.ende k (leistung.plusTage 28).toTag).rechtzeitig v.toTag with
      | .ja => some (.freizeit (sonntagHalbeMinuten teilzeitBisVoll minuten))
      | _ => some .offen

/-- Der letzte Tag des `n`-ten auf den Monat von `d` folgenden Monats. -/
def monatsendeNach (d : Datum) (n : Nat) : Datum :=
  let erster : Datum := ⟨d.jahr, d.monat, 1⟩
  let m := erster.plusMonate n
  ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- Der letzte Tag einer Frist des § 24 Abs 3 und 6: Ende des `monate`-ten folgenden Monats oder die spätere Erstreckung mit
    Zustimmung (`erstrecktBis`); eine Erstreckung verkürzt nie. -/
def fristEnde (monate : Nat) (leistung : Datum) (erstrecktBis : Option Datum) : Datum :=
  let gesetzlich := monatsendeNach leistung monate
  match erstrecktBis with
  | some b => if Datum.lt gesetzlich b = true then b else gesetzlich
  | none => gesetzlich

/-- § 24 Abs 3: Mitteilung der Abgeltungsart bis Ende des folgenden Monats (eine Erklärung; das Ende rückt nach Art 5 EuFrÜb).
    `none`: Leistung vor dem 1. 8. 2021. @key 10000420/p24/abs3 -/
def mitteilungRechtzeitig (leistung mitteilung : Datum) (erstrecktBis : Option Datum) (k : Fristkalender) : Option Wertung :=
  if Datum.lt leistung stichtag24 = true then none
  else some ((Regel.zivilrecht.ende k (fristEnde 1 leistung erstrecktBis).toTag).rechtzeitig mitteilung.toTag)

/-- § 24 Abs 6: Freizeitausgleich bis Ende des sechsten folgenden Monats. Ob dieses späteste Datum an einem freien Tag rückt, sagt
    der Text nicht: zwischen dem rechnerischen und dem verschobenen Tag `offen`. `none`: Leistung vor dem 1. 8. 2021.
    @key 10000420/p24/abs6 -/
def ausgleichRechtzeitig (leistung ausgleich : Datum) (erstrecktBis : Option Datum) : Option Wertung :=
  if Datum.lt leistung stichtag24 = true then none
  else some (rechtzeitigMitOderOhneVerschiebung (fristEnde 6 leistung erstrecktBis) ausgleich)

/-- § 24 Abs 7: Zeiten, die keine Überstunden sind. -/
inductive Keine where
  /-- Z 1: vom Bediensteten angestrebte Einarbeitung. -/
  | einarbeitung
  /-- Z 2: Gleitzeitguthaben bis zur übertragbaren Höhe. -/
  | gleitzeitguthaben
  /-- Z 3: Zeiten einer flexiblen Dienstzeitgestaltung unter den Voraussetzungen der lit a bis c. -/
  | flexibel
  /-- Z 4: Reisezeiten. -/
  | reisezeit
  /-- Eine andere Zeit (Anordnung oder Abs 1 ist gesondert zu prüfen). -/
  | andere
  deriving DecidableEq, Repr

/-- § 24 Abs 7: Scheidet die Art aus? @key 10000420/p24/abs7 -/
def keineUeberstunde : Keine → Bool
  | .andere => false
  | _ => true

/-- § 25: die Arten des Aufenthalts außerhalb der Dienststunden. -/
inductive Aufenthalt where
  /-- Abs 1: Bereitschaft oder Journaldienst. -/
  | bereitschaftOderJournaldienst
  /-- Abs 2: Rufbereitschaft ohne Heranziehung. -/
  | rufbereitschaft
  /-- Abs 2 Satz 3: während der Rufbereitschaft zum Dienst herangezogen. -/
  | rufbereitschaftEinsatz
  deriving DecidableEq, Repr

/-- § 25: Ist die Zeit Dienstzeit? Für Bereitschaft und Journaldienst sagt Abs 1 nichts (`none`). @key 10000420/p25/abs1
    @key 10000420/p25/abs2 -/
def istDienstzeit : Aufenthalt → Option Bool
  | .bereitschaftOderJournaldienst => none
  | .rufbereitschaft => some false
  | .rufbereitschaftEinsatz => some true

/-! ## Sätze -/

/-- Ein Muster: alle Voraussetzungen erfüllt, Meldung nach fünf Tagen. -/
def muster : NichtAngeordnet :=
  { befugterNichtErreichbar := .ja, unverzueglichNotwendig := .ja, nichtVermeidbar := .ja, leistung := ⟨2026, 3, 2⟩,
    meldung := some ⟨2026, 3, 7⟩, verhinderungsTage := 0 }

/-- § 24 Abs 1: ohne eine der Voraussetzungen keine Überstunde; die Wochenfrist auf beiden Seiten; die Verlängerung wirkt. -/
theorem gleichgehalten_beispiele :
    gleichgehalten muster (argKalender .offen) = some .ja ∧
    gleichgehalten { muster with befugterNichtErreichbar := .nein } (argKalender .offen) = some .nein ∧
    gleichgehalten { muster with nichtVermeidbar := .offen } (argKalender .offen) = some .offen ∧
    gleichgehalten { muster with meldung := some ⟨2026, 3, 9⟩ } (argKalender .offen) = some .ja ∧
    gleichgehalten { muster with meldung := some ⟨2026, 3, 10⟩ } (argKalender .offen) = some .nein ∧
    gleichgehalten { muster with meldung := some ⟨2026, 3, 10⟩, verhinderungsTage := 1 } (argKalender .offen) = some .ja ∧
    gleichgehalten { muster with meldung := none } (argKalender .offen) = some .nein ∧
    gleichgehalten { muster with leistung := ⟨2021, 7, 31⟩, meldung := some ⟨2021, 8, 2⟩ } (argKalender .offen) = none := by
  decide +kernel

/-- § 24 Abs 1 Z 4: Ohne schriftliche Meldung gilt die Stunde nicht als Überstunde, auch wenn die übrigen Voraussetzungen offen sind. -/
theorem ohne_meldung_nein (n : NichtAngeordnet) (k : Fristkalender) (h : n.meldung = none)
    (hd : Datum.lt n.leistung stichtag24 = false) : gleichgehalten n k = some .nein := by
  unfold gleichgehalten
  rw [hd]
  simp only [meldungRechtzeitig, h]
  cases n.befugterNichtErreichbar <;> cases n.unverzueglichNotwendig <;> cases n.nichtVermeidbar <;> rfl

example : gleichgehalten { muster with meldung := none } (argKalender .offen) = some .nein :=
  ohne_meldung_nein _ _ rfl (by decide)

/-- § 24 Abs 2: 1:1,5 (90 Minuten je Stunde), 1:1 mit Geld, nur Geld. -/
theorem verhaeltnisse :
    freizeitHalbeMinuten .freizeit 60 = 180 ∧ freizeitHalbeMinuten .gemischt 60 = 120 ∧ freizeitHalbeMinuten .geld 60 = 0 := by decide

/-- § 24 Abs 4: Teilzeit 20 von 40 Stunden (1200 von 2400 Minuten): 20 Stunden bis zur Vollzeit 1:1, die 21. Stunde nach der
    Abgeltungsart (1:1,5, nur Geld, oder 1:1 und Geld). Eine Wochenzeit von 22,8 Stunden sind 1368 Minuten; ohne Teilzeit `none`. -/
theorem teilzeit_grenze :
    teilzeitFreizeitHalbeMinuten .freizeit 1200 2400 1200 = some 2400 ∧
    teilzeitFreizeitHalbeMinuten .freizeit 1200 2400 1260 = some (2400 + 180) ∧
    teilzeitFreizeitHalbeMinuten .geld 1200 2400 1260 = some 2400 ∧
    teilzeitFreizeitHalbeMinuten .gemischt 1200 2400 1260 = some (2400 + 120) ∧
    teilzeitAufteilung 1368 2400 1260 = some (1032, 228) ∧ teilzeitAufteilung 2400 2400 60 = none := by decide

/-- § 24 Abs 5a Z 2: die neunte Stunde wird mit 1:3 ausgeglichen. -/
theorem sonntag_grenze :
    sonntagHalbeMinuten false 480 = 1920 ∧ sonntagHalbeMinuten false 540 = 1920 + 360 ∧ sonntagHalbeMinuten true 540 = 1620 := by
  decide

/-- § 24 Abs 5a: Vier Wochen nach dem 1. 3. 2026 ist Sonntag, der 29. 3.; das Verlangen am Montag, 30. 3., ist noch rechtzeitig, am 31. 3.
    ist das Ergebnis offen; ohne Verlangen Geld; alte Fassung `none`. -/
theorem sonntag_beispiele :
    sonntag ⟨2026, 3, 1⟩ (some ⟨2026, 3, 30⟩) false 60 (argKalender .offen) = some (.freizeit 240) ∧
    sonntag ⟨2026, 3, 1⟩ (some ⟨2026, 3, 31⟩) false 60 (argKalender .offen) = some .offen ∧
    sonntag ⟨2026, 3, 1⟩ none false 60 (argKalender .offen) = some .geld ∧
    sonntag ⟨2021, 7, 25⟩ none false 60 (argKalender .offen) = none := by decide +kernel

/-- § 24 Abs 5: Nachtzeit 22 bis 6 Uhr. -/
theorem ooe_lvbg_nacht_grenzen :
    nachtzeit 22 = true ∧ nachtzeit 5 = true ∧ nachtzeit 6 = false ∧ nachtzeit 21 = false := by decide

/-- § 24 Abs 3 und 6: Leistung im März 2026: Mitteilung bis 30. 4. 2026 (Donnerstag), Ausgleich bis 30. 9. 2026 (Mittwoch); mit
    Erstreckung später. -/
theorem ooe_lvbg_fristen_beispiele :
    monatsendeNach ⟨2026, 3, 15⟩ 1 = ⟨2026, 4, 30⟩ ∧ monatsendeNach ⟨2026, 8, 31⟩ 6 = ⟨2027, 2, 28⟩ ∧
    mitteilungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 30⟩ none (argKalender .offen) = some .ja ∧
    mitteilungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 1⟩ none (argKalender .offen) = some .nein ∧
    mitteilungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 29⟩ (some ⟨2026, 5, 29⟩) (argKalender .offen) = some .ja ∧
    ausgleichRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 7, 1⟩) = some .ja ∧
    ausgleichRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 9, 30⟩ none = some .ja ∧
    ausgleichRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 10, 1⟩ none = some .nein ∧
    ausgleichRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 10, 1⟩ (some ⟨2026, 10, 30⟩) = some .ja ∧
    ausgleichRechtzeitig ⟨2026, 8, 15⟩ ⟨2027, 2, 28⟩ none = some .ja ∧
    ausgleichRechtzeitig ⟨2026, 8, 15⟩ ⟨2027, 3, 1⟩ none = some .offen ∧
    ausgleichRechtzeitig ⟨2026, 8, 15⟩ ⟨2027, 3, 2⟩ none = some .nein := by decide +kernel

/-- § 24 Abs 7 und § 25: Einarbeitung und Reisezeit sind keine Überstunden; Rufbereitschaft ist keine Dienstzeit. -/
theorem ooe_lvbg_arten_beispiele :
    keineUeberstunde .einarbeitung = true ∧ keineUeberstunde .gleitzeitguthaben = true ∧ keineUeberstunde .flexibel = true ∧
    keineUeberstunde .reisezeit = true ∧ keineUeberstunde .andere = false ∧
    istDienstzeit .rufbereitschaft = some false ∧ istDienstzeit .rufbereitschaftEinsatz = some true ∧
    istDienstzeit .bereitschaftOderJournaldienst = none := by decide

/-! Grenztage und Randwerte -/
example : sonntag ⟨2021, 8, 1⟩ none false 60 (argKalender .offen) = some .geld := by decide +kernel
example : sonntag ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) false 60 (argKalender .offen) = some (.freizeit (sonntagHalbeMinuten false 60)) := by
  decide +kernel
example : sonntag ⟨2026, 3, 2⟩ (some ⟨2026, 3, 31⟩) false 60 (argKalender .offen) = some .offen := by decide +kernel
example : sonntag ⟨2026, 3, 4⟩ (some ⟨2026, 4, 1⟩) false 60 (argKalender .offen) = some (.freizeit (sonntagHalbeMinuten false 60)) := by
  decide +kernel
example : (mitteilungRechtzeitig ⟨2021, 8, 1⟩ ⟨2021, 8, 2⟩ none (argKalender .offen)).isSome = true := by decide +kernel
example : (ausgleichRechtzeitig ⟨2021, 8, 1⟩ ⟨2021, 8, 2⟩ none).isSome = true := by decide +kernel

end AustrianLawLean.OoeLVBG.Ueberstunden
