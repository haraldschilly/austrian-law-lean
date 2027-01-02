import AustrianLawLean.OoeVaeKG.Karenz

/-!
# Oö. Väter-Karenzgesetz: Adoptiv- und Pflegevater, Verhinderung der Mutter, spätere Karenz, Beschäftigung und Definitivstellung (§§ 5, 6, 8a, 11, 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Väter-Karenzgesetz, Gesetzesnummer 20000108, Fassung am 29. Dezember 2026. § 5
(`LOO40007065`) gilt seit 1. Juli 2006, § 6 (`LOO40002687`) seit 1. Jänner 2002, § 8a (`LOO40004948`) seit 1. Jänner 2003, § 11
(`LOO40025394`) und § 12 (`LOO40025395`) seit 1. Oktober 2024. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (Wortlaut der Fassung, Auslassungen mit „[…]“):
* **§ 5 Abs 4**: „Nimmt ein Beamter ein Kind nach Ablauf des 18. Lebensmonats, jedoch vor Vollendung des zweiten Lebensjahres an Kindes Statt an
  oder nimmt er es in unentgeltliche Pflege in der Absicht, es an Kindes Statt anzunehmen, kann er Karenz im Ausmaß bis zu sechs Monaten auch
  über das zweite Lebensjahr des Kindes hinaus in Anspruch nehmen.“
* **§ 5 Abs 5**: „Nimmt ein Beamter ein Kind nach Ablauf des zweiten Lebensjahres, jedoch vor Ablauf des siebenten Lebensjahres des Kindes an
  Kindes Statt an oder nimmt er es in unentgeltliche Pflege in der Absicht, es an Kindes Statt anzunehmen, hat er aus Anlass der Adoption oder
  Übernahme in unentgeltliche Pflege Anspruch auf Karenz im Ausmaß von sechs Monaten.“
* **§ 6 Abs 1**: „[…] für die Dauer der Verhinderung, längstens jedoch bis zum Ablauf des zweiten Lebensjahres des Kindes, jedenfalls eine Karenz
  zu gewähren, wenn er mit dem Kind im gemeinsamen Haushalt lebt.“
* **§ 6 Abs 2**: „Ein unvorhersehbares und unabwendbares Ereignis liegt nur vor bei:“
* **§ 8a Abs 2**: „Weiters kann der Beamte neben seinem karenzierten Dienstverhältnis für höchstens 13 Wochen im Kalenderjahr eine Beschäftigung
  über die Geringfügigkeitsgrenze hinaus beantragen. Wird Karenz nicht während des gesamten Kalenderjahres in Anspruch genommen, kann eine
  solche Beschäftigung nur im aliquoten Ausmaß gewährt werden.“
* **§ 11 Abs 1**: „Lehnt der Arbeitgeber der Mutter eine Teilzeitbeschäftigung ab und nimmt die Mutter keine Karenz für diese Zeit in Anspruch, so
  kann der Beamte für diese Zeit, längstens bis zu den im § 2 Abs. 1, 1a und 5a und § 3 Abs. 1 genannten Zeitpunkten, Karenz in Anspruch nehmen.“
* **§ 12 Abs 3**: „Während der Dauer des Kündigungsschutzes und bis zum Ablauf von vier Monaten danach kann ein Rechtsanspruch auf die
  Umwandlung eines kündbaren (provisorischen) Dienstverhältnisses in ein unkündbares (definitives) Dienstverhältnis nicht erworben werden.“

Zählweise (Annahmen, nicht im Wortlaut): Lebensmonate und Monatsfristen wie in `NOeVKG.Karenzurlaub.fristEnde`. Das Kind hat ein Lebensjahr
mit dem Ablauf des Tages vor dem Geburtstag vollendet; `nach Ablauf` des n-ten Lebensmonats ist der Tag nach dem letzten Tag der Frist.

## Geltungsbeginn

§ 5 gilt in der gerechneten Fassung seit 1. Juli 2006, § 6 seit 1. Jänner 2002, § 8a seit 1. Jänner 2003, §§ 11 und 12 seit 1. Oktober 2024.
Vor dem jeweiligen Tag geben die Funktionen der §§ 5, 8a, 11 und 12 `none`; bei § 6 prüft nur `verhinderungsEnde` die Geburt (vor 2002),
`verhinderungsAnspruch` hat keinen Tag. Die Vorfassungen sind nicht gerechnet. Die Fristen und Zeiträume hier (Sperre der Definitivstellung,
Karenzdauer) sind materielle Fristen des Dienstrechts und keine Verfahrensfristen; die COVID-19-Gesetze des Frühjahrs 2020 sind nicht
angewendet, und §§ 11 und 12 rechnen erst ab 2024.

## Befunde

* **Adoption zwischen 18 Monaten und zwei Jahren: bis zu sechs Monate auch über den zweiten Geburtstag hinaus** (`karenzStufe_grenzen`,
  `endeBeiBeginnMitUebernahme_beispiele` für einen Beginn mit der Übernahme); zwischen zwei und sieben Jahren sechs Monate, ab sieben Jahren nichts aus § 5.
* **Beschäftigung über der Geringfügigkeitsgrenze: 13 Wochen nur bei Karenz im ganzen Kalenderjahr** (`beschaeftigungNichtUeberAliquot`);
  anteilig wird ohne Rundung verglichen.

## Nicht modelliert

* § 5 Abs 1: ‚allein oder mit seiner Ehegattin‘, ‚unentgeltliche Pflege‘ und ‚in der Absicht, es an Kindes Statt anzunehmen‘ sind vorausgesetzt;
  die Voraussetzungen der §§ 2 bis 4 (Haushalt) bleiben Eingaben.
* § 5 Abs 2 (Beginn: Tag der Annahme oder Übernahme) und Abs 3 (‚unverzüglich‘).
* § 6 Abs 4 (‚unverzüglich‘), Abs 5 (§ 12 ist anzuwenden).
* § 8 (sonstige Bezüge und Urlaub): Verweise auf das Oö. MSchG, keine eigene Rechenregel.
* § 8a Abs 1: Die Geringfügigkeitsgrenze nach § 5 Abs 2 Z 2 ASVG ist Eingabe, nicht als Betrag gerechnet.
* § 11 Abs 1 und 2: die übrigen Voraussetzungen der §§ 2 und 3 (gemeinsamer Haushalt, Mindestdauer) und ‚unverzüglich‘.
* § 12 Abs 1 Z 1 bis 3 im Einzelnen (siehe `OoeVaeKG.Karenz`).
-/

-- Modultabelle: §§ 5, 6, 8a, 11, 12 Abs 3 und 4 Oö. VKG (Adoption, Verhinderung, Beschäftigung, Definitivstellung), keine Entscheidung | `karenzStufe_grenzen`, `endeBeiBeginnMitUebernahme_beispiele`, `beschaeftigungNichtUeberAliquot`

namespace AustrianLawLean.OoeVaeKG.Adoption

open AustrianLawLean.Grundlagen
open AustrianLawLean.NOeVKG.Karenzurlaub (fristEnde)

/-- Geltungsbeginn der gerechneten Fassung der §§ 11 und 12 (LGBl. Nr. 79/2024), dieselbe wie bei den §§ 2 bis 4. -/
def geltungsbeginn : Datum := AustrianLawLean.OoeVaeKG.Karenz.fassungsbeginn

/-! ## Adoptiv- und Pflegevater (§ 5) -/

/-- Welche Karenz ein Beamter nach dem Alter des Kindes bei Annahme oder Übernahme hat. -/
inductive Stufe where
  /-- Bis zum Ablauf des 18. Lebensmonats: wie bei der Geburt (§§ 2 bis 4). -/
  | wieBeiGeburt
  /-- Danach und vor dem zweiten Geburtstag: bis zu sechs Monate, auch über das zweite Lebensjahr hinaus (Abs 4). -/
  | bisSechsMonate
  /-- Nach dem zweiten und vor Ablauf des siebenten Lebensjahres: sechs Monate (Abs 5). -/
  | sechsMonate
  /-- Danach: kein Anspruch aus § 5. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 5 Abs 1, 4 und 5: Stufe nach dem Alter am Tag der Annahme oder Übernahme. `none` vor dem 1. Juli 2006 und für eine Übernahme vor der Geburt.
Lesart: Der Ablauf des n-ten Lebensmonats ist der letzte Tag der Frist `fristEnde`; am Geburtstag selbst ist das Lebensjahr abgelaufen.

@key 20000108/p5/abs1
@key 20000108/p5/abs4
@key 20000108/p5/abs5 -/
def karenzStufe (geburt uebernahme : Datum) : Option Stufe :=
  if Datum.lt uebernahme ⟨2006, 7, 1⟩ || Datum.lt uebernahme geburt then none
  else if Datum.le uebernahme (fristEnde geburt 18) then some .wieBeiGeburt
  else if Datum.le uebernahme (fristEnde geburt 24) then some .bisSechsMonate
  else if Datum.le uebernahme (fristEnde geburt 84) then some .sechsMonate
  else some .keiner

theorem karenzStufe_grenzen :
    karenzStufe ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = some .wieBeiGeburt ∧
    karenzStufe ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = some .bisSechsMonate ∧
    karenzStufe ⟨2027, 3, 1⟩ ⟨2029, 2, 28⟩ = some .bisSechsMonate ∧
    karenzStufe ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = some .sechsMonate ∧
    karenzStufe ⟨2027, 3, 1⟩ ⟨2034, 2, 28⟩ = some .sechsMonate ∧
    karenzStufe ⟨2027, 3, 1⟩ ⟨2034, 3, 1⟩ = some .keiner ∧
    karenzStufe ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧
    karenzStufe ⟨2005, 3, 1⟩ ⟨2006, 6, 30⟩ = none ∧
    karenzStufe ⟨2005, 3, 1⟩ ⟨2006, 7, 1⟩ = some .wieBeiGeburt := by decide +kernel

/-- Letzter Tag der Karenz in den Stufen mit sechs Monaten, wenn sie mit dem Tag der Übernahme beginnt: sechs Monate ab diesem Tag, nach
Abs 4 und 5 also auch über den zweiten Geburtstag hinaus. Kein spätestmögliches Ende: Nach Abs 2 kann die Karenz auch im Anschluss an eine
Karenz der Mutter beginnen und endet dann später. `none` für die Stufe ‚wie bei der Geburt‘ (Ende nach §§ 2 und 3) und ohne Anspruch.

@key 20000108/p5/abs4
@key 20000108/p5/abs5 -/
def endeBeiBeginnMitUebernahme (geburt uebernahme : Datum) : Option Datum :=
  match karenzStufe geburt uebernahme with
  | some .bisSechsMonate | some .sechsMonate => some (fristEnde uebernahme 6)
  | _ => none

theorem endeBeiBeginnMitUebernahme_beispiele :
    endeBeiBeginnMitUebernahme ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ = some ⟨2029, 6, 30⟩ ∧
    endeBeiBeginnMitUebernahme ⟨2027, 3, 1⟩ ⟨2030, 5, 15⟩ = some ⟨2030, 11, 14⟩ ∧
    endeBeiBeginnMitUebernahme ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = none ∧
    endeBeiBeginnMitUebernahme ⟨2027, 3, 1⟩ ⟨2035, 1, 1⟩ = none := by decide +kernel

/-- § 5 Abs 2: Die Karenz beginnt mit dem Tag der Annahme oder Übernahme oder im Anschluss an eine Karenz der Mutter; früher nicht. `false` für
einen Beginn vor der Übernahme, `true` heißt nur, dass Abs 2 nicht entgegensteht.

@key 20000108/p5/abs2 -/
def beginnNichtVorUebernahme (uebernahme beginn : Datum) : Option Bool :=
  if Datum.lt uebernahme ⟨2006, 7, 1⟩ then none else some (Datum.le uebernahme beginn)

example : beginnNichtVorUebernahme ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧ beginnNichtVorUebernahme ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = some false ∧
    beginnNichtVorUebernahme ⟨2006, 6, 30⟩ ⟨2006, 8, 1⟩ = none := by decide +kernel

/-! @nicht-modelliert 20000108/p5/abs3: ‚unverzüglich‘ ist eine Wertung; die Gewährung trotz Fristablaufs liegt beim Dienstgeber. -/

/-! ## Verhinderung der Mutter (§ 6) -/

/-- Was die Mutter an der Betreuung hindert (§ 6 Abs 2 Z 1 bis 5). -/
inductive Ereignis where
  | tod
  | heilanstalt
  | haft
  | schwereErkrankung
  | wegfallHaushaltOderBetreuung
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 6 Abs 2: Nur die fünf genannten Ereignisse sind unvorhersehbar und unabwendbar (‚nur […] bei‘). -/
def Ereignis.genannt : Ereignis → Bool
  | .anderes => false
  | _ => true

/-- Die Lage nach § 6 Abs 1. -/
structure Verhinderung where
  ereignis : Ereignis
  /-- ‚für eine nicht bloß verhältnismäßig kurze Zeit‘. -/
  nichtNurKurz : Wertung.Wertung
  /-- ‚verhindert, das Kind selbst zu betreuen‘. -/
  kannNichtSelbstBetreuen : Wertung.Wertung
  /-- Satz 1 und 2: Das Kind hat das zweite Lebensjahr nicht vollendet, oder die Mutter nimmt zulässigerweise danach Karenz. -/
  innerhalbAltersgrenze : Bool
  /-- Der Vater lebt mit dem Kind im gemeinsamen Haushalt. -/
  gemeinsamerHaushalt : Bool
  /-- § 6 Abs 3: bereits Karenz verbraucht oder Teilzeit angetreten, beendet oder angesucht. -/
  bereitsKarenzOderTeilzeit : Bool

/-- § 6 Abs 1 bis 3: Anspruch auf Verhinderungskarenz. `ja` und `offen` nur bei einem genannten Ereignis und gemeinsamem Haushalt.

@key 20000108/p6@LOO40002687/abs1
@key 20000108/p6@LOO40002687/abs2
@key 20000108/p6@LOO40002687/abs3 -/
def verhinderungsAnspruch (v : Verhinderung) : Wertung.Wertung :=
  if !v.ereignis.genannt || !v.gemeinsamerHaushalt || !v.innerhalbAltersgrenze then .nein
  else Wertung.Wertung.und v.nichtNurKurz v.kannNichtSelbstBetreuen

/-- § 6 Abs 3: Verbrauchte Karenz oder angesuchte Teilzeit schadet nicht. -/
theorem karenz_oder_teilzeit_unerheblich (e : Ereignis) (w b : Wertung.Wertung) (a h : Bool) :
    verhinderungsAnspruch ⟨e, w, b, a, h, true⟩ = verhinderungsAnspruch ⟨e, w, b, a, h, false⟩ := rfl

/-- Muster: Die Mutter ist für längere Zeit im Spital, der Vater lebt mit dem Kind. -/
def musterSpital : Verhinderung := ⟨.heilanstalt, .ja, .ja, true, true, false⟩

example : verhinderungsAnspruch musterSpital = .ja ∧ verhinderungsAnspruch { musterSpital with ereignis := .anderes } = .nein ∧
    verhinderungsAnspruch { musterSpital with gemeinsamerHaushalt := false } = .nein ∧
    verhinderungsAnspruch { musterSpital with nichtNurKurz := .offen } = .offen ∧
    verhinderungsAnspruch { musterSpital with kannNichtSelbstBetreuen := .nein } = .nein ∧
    verhinderungsAnspruch { musterSpital with innerhalbAltersgrenze := false } = .nein ∧
    (∀ e ∈ [Ereignis.tod, .haft, .schwereErkrankung, .wegfallHaushaltOderBetreuung],
      verhinderungsAnspruch { musterSpital with ereignis := e } = .ja) := by decide +kernel

/-- § 6 Abs 1: Bis wann längstens? Die Dauer der Verhinderung, höchstens bis zum Ablauf des zweiten Lebensjahres. Nimmt die Mutter
‚zulässigerweise‘ Karenz nach dem zweiten Lebensjahr (Satz 2), gilt ‚dasselbe‘; dann ist diese Kappung nach dem Text nicht sinnvoll, und
die Grenze ist nicht genannt (`none`). `none` auch für Geburten vor dem 1. Jänner 2002.

@key 20000108/p6@LOO40002687/abs1 -/
def verhinderungsEnde (geburt endeVerhinderung : Datum) (mutterKarenzUeberZweiJahre : Bool) : Option Datum :=
  if Datum.lt geburt ⟨2002, 1, 1⟩ || mutterKarenzUeberZweiJahre then none
  else if Datum.le endeVerhinderung (fristEnde geburt 24) then some endeVerhinderung
  else some (fristEnde geburt 24)

example : verhinderungsEnde ⟨2027, 3, 1⟩ ⟨2028, 1, 31⟩ false = some ⟨2028, 1, 31⟩ ∧
    verhinderungsEnde ⟨2027, 3, 1⟩ ⟨2030, 1, 31⟩ false = some ⟨2029, 2, 28⟩ ∧
    verhinderungsEnde ⟨2027, 3, 1⟩ ⟨2030, 1, 31⟩ true = none ∧
    verhinderungsEnde ⟨2001, 12, 31⟩ ⟨2002, 1, 31⟩ false = none := by decide +kernel

/-! @nicht-modelliert 20000108/p6@LOO40002687/abs4: ‚unverzüglich‘ ist eine Wertung.
@nicht-modelliert 20000108/p6@LOO40002687/abs5: Verweis auf § 12; der Kündigungsschutz steht in § 12 Abs 1 Z 3 (`OoeVaeKG.Karenz`). -/

/-! ## Beschäftigung während der Karenz (§ 8a) -/

/-- § 8a Abs 1: eine geringfügige Beschäftigung, deren Entgelt im Kalendermonat den Betrag des § 5 Abs 2 Z 2 ASVG (`grenze`, in Cent, Eingabe)
nicht übersteigt. `false` heißt nur, dass Abs 1 sie nicht erfasst (Abs 2 kommt in Frage). `none` vor 2003.

@key 20000108/p8a/abs1 -/
def geringfuegigNebenKarenz (tag : Datum) (entgelt grenze : Nat) : Option Bool :=
  if Datum.lt tag ⟨2003, 1, 1⟩ then none else some (decide (entgelt ≤ grenze))

example : geringfuegigNebenKarenz ⟨2027, 1, 1⟩ 55110 55110 = some true ∧ geringfuegigNebenKarenz ⟨2027, 1, 1⟩ 55111 55110 = some false ∧
    geringfuegigNebenKarenz ⟨2002, 12, 31⟩ 100 55110 = none := by decide +kernel

/-- § 8a Abs 2: Steht das anteilige Höchstausmaß einer Beschäftigung über der Geringfügigkeitsgrenze im Kalenderjahr nicht entgegen? Die 13 Wochen
(91 Tage) werden im Verhältnis der Karenztage zu den Tagen des Jahres gekürzt, verglichen ohne Rundung. `true` heißt nur, dass das Ausmaß nicht
entgegensteht (beantragen ist kein Anspruch). `none` für unmögliche Eingaben (Jahr mit anderer Länge als 365 oder 366 Tagen, mehr
Karenztage als Jahrestage). Lesart: ‚aliquot‘ nach Tagen.

@key 20000108/p8a/abs2 -/
def beschaeftigungNichtUeberAliquot (beantragteTage karenzTage jahresTage : Nat) : Option Bool :=
  if (jahresTage != 365 && jahresTage != 366) || jahresTage < karenzTage then none
  else some (decide (beantragteTage * jahresTage ≤ 91 * karenzTage))

example : beschaeftigungNichtUeberAliquot 91 365 365 = some true ∧ beschaeftigungNichtUeberAliquot 92 365 365 = some false ∧
    beschaeftigungNichtUeberAliquot 45 182 365 = some true ∧ beschaeftigungNichtUeberAliquot 46 182 365 = some false ∧
    beschaeftigungNichtUeberAliquot 91 366 366 = some true ∧ beschaeftigungNichtUeberAliquot 1 0 365 = some false ∧
    beschaeftigungNichtUeberAliquot 1 366 365 = none ∧ beschaeftigungNichtUeberAliquot 1 100 100 = none := by decide +kernel

/-! ## Spätere Karenz nach Ablehnung der Teilzeit der Mutter (§ 11) -/

/-- Welche Grenze der Karenzdauer nach § 2 oder § 3 gilt. -/
inductive Grenze where
  /-- § 2 Abs 1: Ablauf des 22. Lebensmonats. -/
  | regel
  /-- § 2 Abs 1a und 5a, § 3 Abs 1: Ablauf des 24. Lebensmonats. -/
  | verlaengert
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Bis wann längstens kann der Beamte Karenz nehmen, wenn der Arbeitgeber der Mutter ihre Teilzeit ablehnt und sie keine Karenz für
diese Zeit nimmt? `none` ohne diese beiden Voraussetzungen oder für Geburten vor dem 1. Oktober 2024. Die Karenz ist ‚für diese Zeit‘:
`zeitEnde` ist das Ende der Zeit, für die die Mutter die Teilzeit begehrt hatte.

@key 20000108/p11/abs1 -/
def spaetereKarenzBis (geburt zeitEnde : Datum) (art : Grenze) (mutterTeilzeitAbgelehnt mutterKeineKarenz : Bool) : Option Datum :=
  if Datum.lt geburt geltungsbeginn || !mutterTeilzeitAbgelehnt || !mutterKeineKarenz then none
  else
    let grenze := fristEnde geburt (match art with | .regel => 22 | .verlaengert => 24)
    some (if Datum.le zeitEnde grenze then zeitEnde else grenze)

example : spaetereKarenzBis ⟨2027, 3, 1⟩ ⟨2028, 6, 30⟩ .regel true true = some ⟨2028, 6, 30⟩ ∧
    spaetereKarenzBis ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ .regel true true = some ⟨2028, 12, 31⟩ ∧
    spaetereKarenzBis ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ .verlaengert true true = some ⟨2029, 2, 28⟩ ∧
    spaetereKarenzBis ⟨2027, 3, 1⟩ ⟨2028, 6, 30⟩ .regel false true = none ∧
    spaetereKarenzBis ⟨2027, 3, 1⟩ ⟨2028, 6, 30⟩ .regel true false = none ∧
    spaetereKarenzBis ⟨2024, 9, 30⟩ ⟨2025, 6, 30⟩ .regel true true = none := by decide +kernel

/-! @nicht-modelliert 20000108/p11/abs2: ‚unverzüglich‘ nach der Ablehnung ist eine Wertung. -/

/-! ## Kündigungsschutz und Definitivstellung (§ 12 Abs 2 bis 4) -/

/-! @nicht-modelliert 20000108/p12/abs1: Dauer in `OoeVaeKG.Karenz.kuendigungsschutzEnde`; welche Fälle der Z 1 bis 3 gelten, ist nicht gerechnet. -/

/-- § 12 Abs 2 und 3: Bis wann kann ein Rechtsanspruch auf Definitivstellung nicht erworben werden? Bis zum Ablauf von vier Monaten nach dem Ende des
Kündigungsschutzes (`schutzEnde`, letzter Tag, etwa aus `OoeVaeKG.Karenz.kuendigungsschutzEnde`). `none` für ein Schutzende vor dem 1. Oktober 2024.
Lesart: Die vier Monate beginnen am Tag nach dem letzten Schutztag (`fristEnde` ab dem Folgetag).

@key 20000108/p12/abs3 -/
def definitivstellungGesperrtBis (schutzEnde : Datum) : Option Datum :=
  if Datum.lt schutzEnde geltungsbeginn then none
  else some (fristEnde (schutzEnde.plusTage 1) 4)

example : definitivstellungGesperrtBis ⟨2029, 1, 28⟩ = some ⟨2029, 5, 28⟩ ∧ definitivstellungGesperrtBis ⟨2024, 9, 30⟩ = none ∧
    definitivstellungGesperrtBis ⟨2024, 10, 1⟩ = some ⟨2025, 2, 1⟩ := by decide +kernel

/-- § 12 Abs 2: Endet die Karenz nach § 2 Abs 7 vorzeitig, endet der Schutz jedenfalls vier Wochen nach diesem Ende: dieselbe Rechnung wie beim
regulären Ende.

@key 20000108/p12/abs2 -/
def schutzEndeBeiVorzeitigemEnde (karenzEndeTag : Datum) : Option Datum :=
  AustrianLawLean.OoeVaeKG.Karenz.kuendigungsschutzEnde karenzEndeTag

example : schutzEndeBeiVorzeitigemEnde ⟨2027, 6, 1⟩ = some ⟨2027, 6, 29⟩ := by decide +kernel

/-- § 12 Abs 4: Wird nach Abs 3 aufgeschoben, wirkt die Definitivstellung auf den Zeitpunkt zurück, in dem sie ohne die Aufschiebung erfolgt
wäre (`ohneAufschub`). `none` vor dem 1. Oktober 2024.

@key 20000108/p12/abs4 -/
def definitivstellungWirktAb (ohneAufschub tatsaechlich : Datum) : Option Datum :=
  if Datum.lt tatsaechlich geltungsbeginn then none
  else some (if Datum.le ohneAufschub tatsaechlich then ohneAufschub else tatsaechlich)

example : definitivstellungWirktAb ⟨2028, 1, 1⟩ ⟨2029, 5, 29⟩ = some ⟨2028, 1, 1⟩ ∧
    definitivstellungWirktAb ⟨2029, 6, 1⟩ ⟨2029, 5, 29⟩ = some ⟨2029, 5, 29⟩ ∧
    definitivstellungWirktAb ⟨2024, 1, 1⟩ ⟨2024, 9, 30⟩ = none := by decide +kernel

end AustrianLawLean.OoeVaeKG.Adoption
