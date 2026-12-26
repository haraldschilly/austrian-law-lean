import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeSHAG.Einsatz

/-!
# Niederösterreich: Kürzung und Einstellung der Sozialhilfe (§§ 10, 11 und 26 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`). Dokumentnummern:
§ 11 (`LNO40083679`, ab 6. Jänner 2026), § 10 (`LNO40046400`, ab 1. Jänner 2020), § 26 (`LNO40083694`, ab 6. Jänner
2026).

Zitate (wörtlich, Auszüge):
* **§ 11 Abs 1** (`LNO40083679`): „sind die Leistungen der Sozialhilfe um 50 % zu kürzen. Die Kürzung erfolgt für die Dauer der Weigerung mindestens
  jedoch auf die Dauer von drei Monaten. Die Mindestdauer der Kürzung erhöht sich mit jeder weiteren Pflichtverletzung um vier Wochen, sofern seit der
  letzten Pflichtverletzung nicht zumindest sechs Monate vergangen sind.“
* **§ 11 Abs 1a** (`LNO40083679`): „dürfen frühestens nach Ablauf von sechs Monaten ab dem Zeitpunkt der Einstellung erneut gewährt werden“
* **§ 11 Abs 4** (`LNO40083679`): „sind die Leistungen um 25 % zu kürzen.“
* **§ 26 Abs 1** (`LNO40083694`): „sind zurückzuweisen, wenn die Hilfe suchende Person ihre Mitwirkungspflichten nach § 23 Abs. 2 trotz Hinweis auf
  die Rechtsfolgen nicht erfüllt.“
* **§ 26 Abs 3** (`LNO40083694`): „haben verhältnismäßig zu erfolgen.“

## Geltungsbeginn

§ 26 gilt in der modellierten Fassung ab 6. Jänner 2026; davor (`LNO40042707`) wurde der Antrag nach Abs 1 abgewiesen statt zurückgewiesen.
§ 11 gilt in der modellierten Fassung für Pflichtverletzungen ab 6. Jänner 2026. Davor (`LNO40042692`) war die Mindestdauer vier Wochen, jede
weitere Pflichtverletzung verlängerte sie um zwei Wochen, und Abs 1a fehlte. §§ 50 und 51 enthalten keine Übergangsregel; für Verletzungen vor dem
6. Jänner 2026 geben die Funktionen mit Stichtag `none` (die übrigen sind Rechenbausteine der genannten Fassung), auch LGBl. Nr. 3/2026 enthält keine.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §11" --gericht Vwgh` (4 Rechtssätze), beim VfGH unter dem dort gebräuchlichen Namen
‚Nö Sozialhilfe-AusführungsG‘ 2 Rechtssätze (G 63/2024 zu § 5 und G 172/2021 zum NÖ Grundversorgungsgesetz, keiner zur Kürzung). Alle zur
Fassung vor 2026, der Kern (Kürzung nur bei schon gewährter Leistung) folgt aus dem unveränderten Wortlaut ‚nach Gewährung einer Leistung‘.
* **VwGH 23. Mai 2023, Ra 2022/10/0062** (`ECLI:AT:VWGH:2023:RA2022100062.L01`): »Demnach setzt eine Kürzung von Sozialhilfeleistungen nach § 11 Abs. 1 NÖ
  SHG AusführungsG 2020 voraus, dass die fehlende Bereitschaft zum Einsatz der Arbeitskraft einen Zeitraum betrifft, für den bereits eine
  Sozialhilfeleistung zugesprochen wurde.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ob nach einer Pause von sechs Monaten die früheren Verlängerungen wegfallen oder nur die neue Verletzung nichts hinzufügt, sagt Abs 1 nicht.
  `verlaengerungen` rechnet beide Lesarten (`zwei_lesarten_nach_pause`).
* Ob neben der Kürzung nach der Maßnahme des AMS (Abs 1 Satz 4) auch die Dauer der Weigerung und die Mindestdauer (Satz 2) gelten, ist
  offen; `endeNachAms` gibt beide Enden.
* Ob die Sperre nach Abs 1a schon am Tag sechs Monate nach der Einstellung endet oder erst danach, hängt an der Zählung;
  `sperreStehtNichtEntgegen` gibt an diesem Tag `offen`.

## Befunde

* Ohne Maßnahme des AMS endet die Kürzung nach dem Modell nie vor der Mindestdauer, auch wenn die Weigerung nur einen Tag dauert
  (`kuerzungsende_ist_mindestende_oder_weigerungsende`); jede weitere Verletzung, seit deren Vorgängerin nicht sechs Monate vergangen sind, verlängert die Mindestdauer nach Abs 1 um 28 Tage
  (`mindestende_monoton`). Bei einer Maßnahme des AMS bleibt das Ende offen (`endeNachAms`).
* Wer nach § 9 Abs 7 vom Einsatz der Arbeitskraft ausgenommen ist, dem wird wegen der Arbeitskraft nichts gekürzt (`kuerzungArbeitskraft`);
  ein offener Ausnahmegrund führt zu keiner Kürzung.
* Den vorherigen Zuspruch verlangen nur Abs 1 und 3 (‚nach Gewährung einer Leistung‘), nicht die Kürzung nach Abs 4.
* Eine Sperre des AMS wird durch die Sozialhilfe nicht ausgeglichen, außer die Person ist nach § 9 Abs 7 vom Einsatz befreit
  (`ams_sperre_hebt_sozialhilfe_nie`, nachgerechnet aus der Definition).

## Nicht modelliert

* Die Wertung, ob eine Weigerung oder eine Verletzung vorliegt, und die Aufteilung zwischen Abs 1 Satz 4 und Abs 2.
* Ob Abs 3 (Vermittelbarkeit) auch die Ausnahmen des § 9 Abs 7 übernimmt, sagt der Text nicht; ob die Pflicht die Person trifft, ist Eingabe.
* @nicht-modelliert 20001239/p11/abs1/satz5: ausnahmsweise weitergehende Kürzung oder Einstellung, Befugnis im Einzelfall ohne Rechenregel.
* @nicht-modelliert 20001239/p10/abs1: Pflicht zu Maßnahmen für Vermittelbarkeit; ihre Verletzung ist Eingabe (`Art.vermittelbarkeit`).
* @nicht-modelliert 20001239/p10/abs2: Befugnis zum Angebot gemeinnütziger Hilfstätigkeiten; ihre Ablehnung geht als Verletzung in Abs 3 ein.

* @nicht-modelliert 20001239/p26/abs3: Verhältnismäßigkeit ist eine Wertung ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 26 NÖ SAG (Kürzung 50 und 25 %, Mindestdauer, Wiedergewährung, AMS) | `kuerzungsende_ist_mindestende_oder_weigerungsende`, `ams_sperre_hebt_sozialhilfe_nie`

namespace AustrianLawLean.NOeSHAG.Kuerzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung des § 11. -/
def seit : Datum := ⟨2026, 1, 6⟩

/-- Die Art der Pflichtverletzung: Abs 1 (Arbeitskraft, auch über Abs 3 die Pflichten nach § 10) oder Abs 4 (§ 16c IntG, schuldhaft). -/
inductive Art where
  | arbeitskraft
  /-- Abs 3: Verletzung der Pflicht nach § 10 Abs 1 oder wiederholte Ablehnung oder Abbruch einer Hilfstätigkeit: nach Abs 1 vorzugehen. -/
  | vermittelbarkeit
  | integration
  deriving DecidableEq

/-- § 11 Abs 1, 3 und 4: Kürzung in Prozent.
    @key p11/abs1/satz1 @key p11/abs4/satz1 @key p11/abs3 -/
def prozent : Art → Nat
  | .arbeitskraft => 50
  | .vermittelbarkeit => 50
  | .integration => 25

/-- § 11 Abs 1, 3 und 4: Kommt die Kürzung wegen einer begangenen Verletzung in Betracht? `pflichtTrifft`: Die verletzte Pflicht trifft die
    Person. Bei der Arbeitskraft sind das die Voraussetzungen des § 9 Abs 1 und 7 (`Einsatz.arbeitVerlangbar`, `kuerzungArbeitskraft`); bei der
    Vermittelbarkeit die Pflicht nach § 10 Abs 1, bei Abs 4 die nach § 16c IntG. Abs 1 und 3 verlangen eine Verletzung ‚nach Gewährung einer
    Leistung‘: ohne schon zugesprochene Leistung `nein` (Ra 2022/10/0062: dann ist über den Anspruch zu entscheiden). Abs 4 (§ 16c IntG) nennt
    diese Voraussetzung nicht. `none` vor dem 6. Jänner 2026.
    @key p11/abs1/satz1 -/
def kuerzungTrifft (tat : Datum) (leistungZugesprochen : Bool) (art : Art) (pflichtTrifft : Wertung) : Option Wertung :=
  if Datum.lt tat seit then none
  else some (Wertung.und (Wertung.ofBool (art == .integration || leistungZugesprochen)) pflichtTrifft)

/-- § 11 Abs 1, 3 und 4: die gekürzte Leistung in Cent, wenn die Kürzung feststeht (`kuerzungTrifft` gibt `ja`); sonst `none`, auch bei offener
    Pflicht. Gerundet wird nicht (Ergebnis als `Rat`).
    @key p11/abs1/satz1 -/
def gekuerzt (tat : Datum) (leistungZugesprochen : Bool) (art : Art) (pflichtTrifft : Wertung) (betrag : Nat) : Option Rat :=
  match kuerzungTrifft tat leistungZugesprochen art pflichtTrifft with
  | some .ja => some ((betrag : Rat) * ((100 - prozent art : Nat) : Rat) / 100)
  | _ => none

/-- § 11 Abs 1 mit § 9 Abs 1 und 7: die gekürzte Leistung bei nicht eingesetzter Arbeitskraft; die Ausnahmen des § 9 Abs 7 und die
    Voraussetzungen des Abs 1 kommen aus `Einsatz.arbeitVerlangbar`.
    @key p11/abs1/satz1 -/
def kuerzungArbeitskraft (tat : Datum) (leistungZugesprochen : Bool) (lage : Einsatz.Lage) (betrag : Nat) : Option Rat :=
  (Einsatz.arbeitVerlangbar tat lage).bind fun pflicht => gekuerzt tat leistungZugesprochen .arbeitskraft pflicht betrag

/-- § 11 Abs 1 Satz 2 und 3, Abs 4 Satz 2 und 3: erster Tag nach der Mindestdauer: drei Monate ab `beginn`, zuzüglich je weiterer
    Pflichtverletzung vier Wochen (Abs 1) oder ein Monat (Abs 4).
    @key p11/abs1/satz3 @key p11/abs4/satz3 -/
def mindestende (art : Art) (beginn : Datum) (weitere : Nat) : Datum :=
  match art with
  | .integration => beginn.plusMonate (3 + weitere)
  | _ => (beginn.plusMonate 3).plusTage (28 * weitere)

/-- § 11 Abs 1 Satz 2 und Abs 4 Satz 2: erster Tag ohne Kürzung: die Weigerung oder Verletzung dauert bis vor `weigerungsende`, mindestens aber
    bis zur Mindestdauer. `none` vor dem 6. Jänner 2026.
    @key p11/abs1/satz2 @key p11/abs4/satz2 -/
def kuerzungsende (art : Art) (tat beginn weigerungsende : Datum) (weitere : Nat) : Option Datum :=
  if Datum.lt tat seit then none
  else
    let m := mindestende art beginn weitere
    some (if Datum.lt m weigerungsende then weigerungsende else m)

/-- Sind seit der früheren Verletzung nicht sechs Monate vergangen? -/
def innerhalbSechsMonate (frueher spaeter : Datum) : Bool := Datum.lt spaeter (frueher.plusMonate 6)

/-- Zahl der Verlängerungen aus den Tagen der Pflichtverletzungen (aufsteigend): Lesart A (jede weitere Verletzung innerhalb von sechs Monaten
    nach der vorigen fügt eine hinzu, frühere bleiben), Lesart B (nach einer Pause beginnt die Zählung neu).
    @key p11/abs1/satz3 -/
def verlaengerungenA : List Datum → Nat
  | [] => 0
  | [_] => 0
  | a :: b :: rest => (if innerhalbSechsMonate a b then 1 else 0) + verlaengerungenA (b :: rest)

/-- Die Zahl der Glieder am Anfang einer absteigend sortierten Liste, die je innerhalb von sechs Monaten nach dem nächsten liegen. -/
def kette : List Datum → Nat
  | a :: b :: rest => if innerhalbSechsMonate b a then 1 + kette (b :: rest) else 0
  | _ => 0

/-- Lesart B: nur die ununterbrochene Kette bis zur letzten Verletzung zählt. -/
def verlaengerungenB (tage : List Datum) : Nat := kette tage.reverse

/-- Die Zahl der Verlängerungen, wenn beide Lesarten gleich sind, sonst `none` (offen). -/
def verlaengerungen (tage : List Datum) : Option Nat :=
  if verlaengerungenA tage = verlaengerungenB tage then some (verlaengerungenA tage) else none

/-- Der spätere zweier Tage. -/
def spaeterer (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- § 11 Abs 1 Satz 4: Hat das AMS eine Maßnahme nach § 10 AlVG verhängt, ist die Kürzung für deren Gesamtdauer (in Tagen) zu verfügen. Ob
    daneben Satz 2 gilt (Dauer der Weigerung, mindestens drei Monate und Verlängerungen), ist offen: Das erste Ende folgt nur dem AMS, das zweite
    ist der späteste aller drei Tage. `weigerungsende`: erster Tag ohne Weigerung, `none` bei noch laufender Weigerung (dann ist das zweite Ende
    offen, `none`).
    @key p11/abs1/satz4 -/
def endeNachAms (tat beginn : Datum) (weigerungsende : Option Datum) (amsTage weitere : Nat) : Option (Datum × Option Datum) :=
  if Datum.lt tat seit then none
  else
    let a := beginn.plusTage amsTage
    let m := mindestende .arbeitskraft beginn weitere
    some (a, weigerungsende.map fun w => spaeterer a (spaeterer m w))

/-- § 11 Abs 1a: Nach gänzlicher Einstellung darf erneut frühestens nach sechs Monaten gewährt werden, außer die Person weist nach, dass die
    Gründe beseitigt sind. `ja` heißt nur, dass diese Sperre nicht entgegensteht; die übrigen Voraussetzungen der Leistung sind nicht geprüft.
    Am Tag sechs Monate nach der Einstellung offen.
    @key p11/abs1a -/
def sperreStehtNichtEntgegen (einstellung t : Datum) (gruendeBeseitigtNachgewiesen : Bool) : Option Wertung :=
  if Datum.lt einstellung seit then none
  else if gruendeBeseitigtNachgewiesen then some .ja
  else
    let g := einstellung.plusMonate 6
    some (if Datum.lt g t then .ja else if Datum.lt t g then .nein else .offen)

/-- § 11 Abs 2: Sozialhilfe neben einer Kürzung oder Einstellung des AMS: nur in dem Ausmaß, das ohne diese gebühren würde, also mit dem
    ungekürzten AMS-Bezug als Einkommen; bei Umständen nach § 9 Abs 7 mit dem tatsächlichen. Das ist nur die Obergrenze des Abs 2: Daneben gilt die
    Person nach § 9 Abs 6 Z 2 als nicht bereit (`Einsatz.bereit`); hat sie ihre Arbeitskraft nicht eingesetzt, richtet sich die Dauer der
    Kürzung nach Abs 1 Satz 4 (`endeNachAms`).
    @key p11/abs2 -/
def beiAmsSperre (tat : Datum) (befreit : Bool) (richtsatz amsUngekuerzt amsGekuerzt : Nat) : Option Nat :=
  if Datum.lt tat seit then none
  else some (richtsatz - (if befreit then amsGekuerzt else amsUngekuerzt))

/-! ## § 26 Zurückweisung, Kürzung oder Einstellung bei Pflichtverletzung -/

/-- § 26 Abs 1: Der Antrag ist zurückzuweisen, wenn die Mitwirkung nach § 23 Abs 2 trotz Hinweis auf die Rechtsfolgen nicht erfüllt wird.
    `none` vor dem 6. Jänner 2026.
    @key p26/abs1 -/
def antragZurueckzuweisen (stichtag : Datum) (mitwirkungVerweigert hingewiesen : Bool) : Option Bool :=
  if Datum.lt stichtag seit then none else some (mitwirkungVerweigert && hingewiesen)

/-- Die Gründe des § 26 Abs 2. -/
inductive Grund where
  /-- Z 1: zweckwidrige Verwendung trotz Ermahnung, Sachleistungen kommen nicht in Betracht. -/
  | zweckwidrig (ermahnt sachleistungMoeglich : Bool)
  /-- Z 2: Mitwirkungs-, Anzeige-, Rückerstattungs-, Auskunfts- oder Kostenersatzpflicht verletzt, nachweislich aufmerksam gemacht. -/
  | pflicht (aufmerksamGemacht : Bool)

/-- § 26 Abs 2: Sind bereits zuerkannte Leistungen mit Bescheid zu kürzen oder einzustellen? Höhe und Verhältnismäßigkeit (Abs 3) sind nicht
    modelliert.
    @key p26/abs2 @key p26/abs2/z1 @key p26/abs2/z2 -/
def zuKuerzenOderEinzustellen (stichtag : Datum) : Grund → Option Bool
  | .zweckwidrig ermahnt sach => if Datum.lt stichtag seit then none else some (ermahnt && !sach)
  | .pflicht gewarnt => if Datum.lt stichtag seit then none else some gewarnt

/-! ## Beispiele und Sätze -/

example : prozent .arbeitskraft = 50 ∧ prozent .vermittelbarkeit = 50 ∧ prozent .integration = 25 := by decide

/-- 800 Euro: um 50 % auf 400 Euro, um 25 % auf 600 Euro; ein Cent bei ungeradem Betrag bleibt als halber Cent. -/
example : gekuerzt ⟨2026, 2, 1⟩ true .arbeitskraft .ja 80000 = some 40000 ∧
    gekuerzt ⟨2026, 2, 1⟩ true .integration .ja 80000 = some 60000 ∧ gekuerzt ⟨2026, 2, 1⟩ false .arbeitskraft .ja 80000 = none ∧
    gekuerzt ⟨2026, 2, 1⟩ false .vermittelbarkeit .ja 80000 = none ∧ gekuerzt ⟨2026, 2, 1⟩ false .integration .ja 80000 = some 60000 ∧
    gekuerzt ⟨2026, 1, 5⟩ true .arbeitskraft .ja 80000 = none ∧ gekuerzt ⟨2026, 1, 6⟩ true .arbeitskraft .ja 1 = some (1 / 2) ∧
    gekuerzt ⟨2026, 2, 1⟩ true .arbeitskraft .offen 80000 = none ∧ gekuerzt ⟨2026, 2, 1⟩ true .arbeitskraft .nein 80000 = none ∧
    gekuerzt ⟨2026, 2, 1⟩ false .integration .offen 80000 = none := by decide +kernel

example : kuerzungTrifft ⟨2026, 2, 1⟩ false .arbeitskraft .ja = some .nein ∧ kuerzungTrifft ⟨2026, 2, 1⟩ true .arbeitskraft .ja = some .ja ∧
    kuerzungTrifft ⟨2026, 2, 1⟩ false .integration .ja = some .ja ∧ kuerzungTrifft ⟨2026, 2, 1⟩ true .vermittelbarkeit .offen = some .offen ∧
    kuerzungTrifft ⟨2026, 2, 1⟩ false .vermittelbarkeit .offen = some .nein ∧
    kuerzungTrifft ⟨2026, 1, 5⟩ true .arbeitskraft .ja = none := by decide +kernel

/-- Mit einem Kind unter drei Jahren ohne Betreuungsplatz wird nichts gekürzt, mit Platz schon; offene Arbeitsfähigkeit kürzt nicht. -/
example : kuerzungArbeitskraft ⟨2026, 2, 1⟩ true
      ⟨.ja, true, false, some ⟨2024, 1, 1⟩, true, 0, false, false, false, false, false, false, .nein⟩ 80000 = none ∧
    kuerzungArbeitskraft ⟨2026, 2, 1⟩ true
      ⟨.ja, true, false, some ⟨2024, 1, 1⟩, false, 0, false, false, false, false, false, false, .nein⟩ 80000 = some 40000 ∧
    kuerzungArbeitskraft ⟨2026, 2, 1⟩ true
      ⟨.offen, true, false, none, false, 0, false, false, false, false, false, false, .nein⟩ 80000 = none := by decide +kernel

/-- Beginn 1. März 2026: mindestens bis 1. Juni, mit einer weiteren Verletzung bis 29. Juni (Abs 1), bei § 16c IntG bis 1. Juli (Abs 4). -/
example : mindestende .arbeitskraft ⟨2026, 3, 1⟩ 0 = ⟨2026, 6, 1⟩ ∧ mindestende .vermittelbarkeit ⟨2026, 3, 1⟩ 1 = ⟨2026, 6, 29⟩ ∧
    mindestende .integration ⟨2026, 3, 1⟩ 1 = ⟨2026, 7, 1⟩ := by decide +kernel

example : kuerzungsende .arbeitskraft ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ 0 = some ⟨2026, 6, 1⟩ ∧
    kuerzungsende .arbeitskraft ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ 0 = some ⟨2026, 9, 1⟩ ∧
    kuerzungsende .arbeitskraft ⟨2026, 1, 5⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ 0 = none := by decide +kernel

/-- **Befund:** Die Kürzung endet nie vor der Mindestdauer und nie vor dem Ende der Weigerung. -/
theorem kuerzungsende_ist_mindestende_oder_weigerungsende (art : Art) (tat beginn w : Datum) (n : Nat) (e : Datum)
    (h : kuerzungsende art tat beginn w n = some e) :
    (e = mindestende art beginn n ∧ Datum.lt (mindestende art beginn n) w = false) ∨ (e = w ∧ Datum.lt (mindestende art beginn n) w = true) := by
  unfold kuerzungsende at h
  split at h
  · cases h
  · simp only [Option.some.injEq] at h
    subst h
    split <;> simp_all

example : ((⟨2026, 6, 1⟩ : Datum) = mindestende .arbeitskraft ⟨2026, 3, 1⟩ 0 ∧
    Datum.lt (mindestende .arbeitskraft ⟨2026, 3, 1⟩ 0) ⟨2026, 3, 2⟩ = false) ∨ ((⟨2026, 6, 1⟩ : Datum) = ⟨2026, 3, 2⟩ ∧
    Datum.lt (mindestende .arbeitskraft ⟨2026, 3, 1⟩ 0) ⟨2026, 3, 2⟩ = true) :=
  kuerzungsende_ist_mindestende_oder_weigerungsende .arbeitskraft ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ 0 ⟨2026, 6, 1⟩ (by decide +kernel)

/-- **Befund:** Jede weitere Verletzung verlängert die Mindestdauer um genau 28 Tage (Abs 1). -/
theorem mindestende_monoton (beginn : Datum) (n : Nat) :
    Datum.toTag (mindestende .arbeitskraft beginn (n + 1)) = Datum.toTag (mindestende .arbeitskraft beginn n) + 28 := by
  simp only [mindestende, Datum.toTag_plusTage]
  omega

example : Datum.toTag (mindestende .arbeitskraft ⟨2026, 3, 1⟩ 2) = Datum.toTag (mindestende .arbeitskraft ⟨2026, 3, 1⟩ 1) + 28 :=
  mindestende_monoton _ _

/-- Drei Verletzungen in Folge: zwei Verlängerungen in beiden Lesarten. -/
example : verlaengerungen [⟨2026, 2, 1⟩, ⟨2026, 3, 1⟩, ⟨2026, 4, 1⟩] = some 2 ∧ verlaengerungen [⟨2026, 2, 1⟩] = some 0 ∧
    verlaengerungen [] = some 0 ∧ verlaengerungen [⟨2026, 2, 1⟩, ⟨2026, 8, 1⟩] = some 0 ∧
    verlaengerungen [⟨2026, 2, 1⟩, ⟨2026, 7, 31⟩] = some 1 := by decide +kernel

/-- **Spannung des Wortlauts:** Zwei Verletzungen nahe beieinander, dann eine nach mehr als sechs Monaten: Lesart A behält eine
    Verlängerung, Lesart B nicht. -/
theorem zwei_lesarten_nach_pause :
    verlaengerungenA [⟨2026, 2, 1⟩, ⟨2026, 3, 1⟩, ⟨2027, 1, 1⟩] = 1 ∧ verlaengerungenB [⟨2026, 2, 1⟩, ⟨2026, 3, 1⟩, ⟨2027, 1, 1⟩] = 0 ∧
    verlaengerungen [⟨2026, 2, 1⟩, ⟨2026, 3, 1⟩, ⟨2027, 1, 1⟩] = none := by decide +kernel

/-- AMS-Sperre von 42 Tagen ab 1. März 2026: nach dem AMS bis 12. April, mit Mindestdauer bis 1. Juni, bei Weigerung bis September bis dahin;
    bei noch laufender Weigerung ist das zweite Ende offen. -/
example : endeNachAms ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 3, 8⟩) 42 0 = some (⟨2026, 4, 12⟩, some ⟨2026, 6, 1⟩) ∧
    endeNachAms ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 9, 1⟩) 42 0 = some (⟨2026, 4, 12⟩, some ⟨2026, 9, 1⟩) ∧
    endeNachAms ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ none 42 0 = some (⟨2026, 4, 12⟩, none) ∧
    endeNachAms ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 3, 8⟩) 180 0 = some (⟨2026, 8, 28⟩, some ⟨2026, 8, 28⟩) ∧
    endeNachAms ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 3, 8⟩) 42 2 = some (⟨2026, 4, 12⟩, some ⟨2026, 7, 27⟩) ∧
    endeNachAms ⟨2026, 1, 5⟩ ⟨2026, 3, 1⟩ none 42 0 = none := by decide +kernel

/-- Einstellung am 1. März 2026: am 31. August steht die Sperre entgegen, am 1. September ist es offen, ab 2. September steht sie nicht
    entgegen; mit Nachweis sofort nicht. -/
example : sperreStehtNichtEntgegen ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ false = some .nein ∧
    sperreStehtNichtEntgegen ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ false = some .offen ∧
    sperreStehtNichtEntgegen ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ false = some .ja ∧
    sperreStehtNichtEntgegen ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true = some .ja ∧
    sperreStehtNichtEntgegen ⟨2025, 12, 1⟩ ⟨2026, 9, 2⟩ false = none := by decide +kernel

/-- **Befund (§ 11 Abs 2), aus der Definition ausgewiesen:** Die Sperre des AMS erhöht die Sozialhilfe nie, solange keine Befreiung nach § 9 Abs 7 vorliegt. -/
theorem ams_sperre_hebt_sozialhilfe_nie (tat : Datum) (richtsatz u g : Nat) (h : Datum.lt tat seit = false) :
    beiAmsSperre tat false richtsatz u g = some (richtsatz - u) ∧ beiAmsSperre tat false richtsatz u u = beiAmsSperre tat false richtsatz u g := by
  simp [beiAmsSperre, h]

example : beiAmsSperre ⟨2026, 2, 1⟩ false 100000 70000 30000 = some 30000 :=
  (ams_sperre_hebt_sozialhilfe_nie ⟨2026, 2, 1⟩ 100000 70000 30000 (by decide +kernel)).1

example : beiAmsSperre ⟨2026, 2, 1⟩ true 100000 70000 30000 = some 70000 ∧ beiAmsSperre ⟨2026, 1, 1⟩ true 100000 70000 30000 = none := by
  decide +kernel

example : antragZurueckzuweisen ⟨2026, 3, 1⟩ true true = some true ∧ antragZurueckzuweisen ⟨2026, 3, 1⟩ true false = some false ∧
    antragZurueckzuweisen ⟨2026, 3, 1⟩ false true = some false ∧ antragZurueckzuweisen ⟨2026, 1, 5⟩ true true = none := by decide

example : zuKuerzenOderEinzustellen ⟨2026, 3, 1⟩ (.zweckwidrig true false) = some true ∧
    zuKuerzenOderEinzustellen ⟨2026, 3, 1⟩ (.zweckwidrig true true) = some false ∧
    zuKuerzenOderEinzustellen ⟨2026, 3, 1⟩ (.zweckwidrig false false) = some false ∧
    zuKuerzenOderEinzustellen ⟨2026, 3, 1⟩ (.pflicht true) = some true ∧
    zuKuerzenOderEinzustellen ⟨2026, 3, 1⟩ (.pflicht false) = some false ∧
    zuKuerzenOderEinzustellen ⟨2026, 1, 5⟩ (.pflicht true) = none := by decide

/-- Am 6. Jänner 2026 wird schon gerechnet. -/
example : endeNachAms ⟨2026, 1, 6⟩ ⟨2026, 3, 1⟩ none 42 0 = some (⟨2026, 4, 12⟩, none) ∧
    sperreStehtNichtEntgegen ⟨2026, 1, 6⟩ ⟨2026, 1, 7⟩ true = some .ja := by decide +kernel

end AustrianLawLean.NOeSHAG.Kuerzung
