import AustrianLawLean.VersVG.Obliegenheit
import AustrianLawLean.VersVG.Versicherungswert

/-!
# Selbst verursacht, Schaden klein halten, Rettungskosten (§§ 61 bis 63 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 61 (`NOR12026480`), § 62 (`NOR12026481`), § 63 (`NOR12026482`).

* **Selbst verursacht:** Wer den Schaden absichtlich oder grob fahrlässig herbeiführt, bekommt nichts. Leichte Fahrlässigkeit schadet nicht. Für die Haftpflichtversicherung gilt eine eigene Regel (§ 152).
* **Schaden klein halten:** Passiert etwas oder steht es unmittelbar bevor, muss man tun, was möglich und zumutbar ist, und den Weisungen des Versicherers folgen. Maßstab ist, was man ohne Versicherung vernünftigerweise getan hätte.
* **Nichts getan:** Bei Absicht zahlt der Versicherer nichts, bei grober Fahrlässigkeit den Teil, der ohnehin entstanden wäre, sonst alles.
* **Rettungskosten:** Was man dafür ausgibt, ersetzt der Versicherer, auch wenn es nichts genützt hat.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 61 bis 63 (Justiz), dazu Suche in den Entscheidungstexten.

*Selbst verursacht (§ 61)*

* **OGH RS0080378** (`ECLI:AT:OGH0002:1975:RS0080378`): Die grobe Fahrlässigkeit muss der Versicherer beweisen.
* **OGH RS0080371** (`ECLI:AT:OGH0002:1993:RS0080371`): Grob fahrlässig ist, wer »einfachste, naheliegende Überlegungen nicht« anstellt und nicht tut, was »jedermann einleuchten« muss.
* **OGH RS0030372** (`ECLI:AT:OGH0002:1979:RS0030372`): Mehrere kleine Fehler können zusammen grobe Fahrlässigkeit sein.
* **OGH RS0080407** (`ECLI:AT:OGH0002:1961:RS0080407`): Das Verhalten von Helfern, die nur auf die Sache aufpassen, wird dem Kunden nicht zugerechnet: »Die in Deutschland entwickelte Repräsentantentheorie kann aus dem VersVG nicht abgeleitet werden.«
* **OGH RS0080502** (`ECLI:AT:OGH0002:1982:RS0080502`): Eine Gesellschaft muss sich aber das Verhalten ihrer Organe zurechnen lassen, auch wenn nur eines gehandelt hat.
* **OGH RS0019473** (`ECLI:AT:OGH0002:1980:RS0019473`): Ebenso zählt, was jemand tut, der den ganzen Vertrag für den Kunden abwickelt. Die Entscheidung spricht »auch« von Vertragspflichten; das Modell wendet sie auf § 61 an (Folgerung, auch aus RS0080502, der Vertreter nennt).
* **OGH RS0080818** (`ECLI:AT:OGH0002:1986:RS0080818`): Bei einer Versicherung für jemand anderen zählen beide.
* **OGH RS0080493** (`ECLI:AT:OGH0002:1970:RS0080493`): In der Haftpflichtversicherung gilt statt § 61 die Sonderregel des § 152.

*Schaden klein halten (§ 62)*

* **OGH RS0080439** (`ECLI:AT:OGH0002:1979:RS0080439`): Maßstab ist, »wie sich der Versicherungsnehmer verständigerweise verhalten hätte, wenn er nicht versichert gewesen wäre.«
* **OGH RS0080649** (`ECLI:AT:OGH0002:1995:RS0080649`): Nur Zumutbares: Niemand muss sein gestohlenes Auto von Kriminellen zurückkaufen oder aus dem Ausland holen.
* **OGH RS0130400** (`ECLI:AT:OGH0002:2015:RS0130400`): Wer ein Ortungssystem im gestohlenen Auto nicht einschalten lässt, verletzt die Pflicht.
* **OGH RS0114948** (`ECLI:AT:OGH0002:2001:RS0114948`): Die Pflicht beginnt schon »unmittelbar vor dem Eintritt des Versicherungsfalles«.
* **OGH RS0043510** (`ECLI:AT:OGH0002:1991:RS0043510`): Der Versicherer beweist den Verstoß, der Kunde, dass er weder absichtlich noch grob fahrlässig war, oder welcher Teil des Schadens ohnehin entstanden wäre.
* **OGH RS0080656** (`ECLI:AT:OGH0002:1987:RS0080656`): Wer erfolglos um Weisungen gebeten hat, ist »weitgehend entschuldigt«.

*Rettungskosten (§ 63)*

* **OGH RS0114949** (`ECLI:AT:OGH0002:2001:RS0114949`): Der Schaden muss unmittelbar bevorgestanden haben, oder man durfte es annehmen. Es zählt die Lage in diesem Augenblick, nicht, ob es geholfen hat.
* **OGH RS0114950** (`ECLI:AT:OGH0002:2001:RS0114950`): Vor einem Reh oder Hirsch auszuweichen ist »grundsätzlich« Rettung. Vor Hasen, Mardern oder Füchsen »in der Regel« nicht.
* **OGH RS0080436** (`ECLI:AT:OGH0002:1989:RS0080436`): Ersetzt wird jeder Nachteil, den die Rettung nach sich zieht. Erspartes wird abgezogen.
* **OGH RS0080451** (`ECLI:AT:OGH0002:1972:RS0080451`): Muss der Versicherer den Schaden selbst nicht zahlen, zahlt er auch die Rettungskosten nicht.
* **OGH 7 Ob 195/22k** (`ECLI:AT:OGH0002:2023:0070OB00195.22K.0322.000`): § 63 darf der Vertrag ändern. Die Kosten sind »grundsätzlich mit der Versicherungssumme begrenzt«; »In der Regel nicht« zählen Kosten der Erhaltung, wenn sie nicht der Abwehr eines unmittelbar drohenden Schadens dienen.

## Befunde

* **Ganz oder gar nicht** (`versvg_rettung_selbst_verursacht`): Bei grober Fahrlässigkeit entfällt bei § 61 die ganze Leistung. Beim Schadenmindern (§ 62) bleibt der Teil, der ohnehin entstanden wäre.
* **Absicht wiegt hier schwerer als im Vertrag** (`versvg_rettung_folge`): Bei vertraglichen Pflichten nach dem Schaden kann man auch bei Absicht meist noch beweisen, dass der Verstoß nichts geändert hat; nicht aber, wer die Leistung oder die Aufklärung beeinflussen wollte (§ 6 Abs 3). § 62 Abs 2 gibt diesen Beweis nur bei grober Fahrlässigkeit.
* **Auf Weisung auch über die Summe** (`versvg_rettung_kosten`): Hat der Versicherer die Rettung angeordnet, zahlt er sie, auch wenn mit dem Schaden zusammen mehr herauskommt als die Versicherungssumme.
* **Zu niedrig versichert heißt auch: weniger Rettungskosten** (`versvg_rettung_kosten`).

## Auslegung

* **Widersprüchliche Weisungen mehrerer Versicherer:** Dann genügt pflichtgemäßes eigenes Ermessen (§ 62 Abs 1 Satz 2).
* **Weisungen einholen** muss man nur, wenn die Umstände es erlauben.
* **Weisung befolgt, aber nicht mehr:** Ob man daneben noch andere zumutbare Maßnahmen treffen musste, sagt § 62 nicht ausdrücklich: `offen`.
* **Ausweichen vor einem kleinen Tier** ist »in der Regel« nicht geboten. Ausnahmen sind möglich, darum `offen`.
* **Rettungskosten auf Weisung** werden im Modell immer als geboten angesehen; der Kunde muss folgen (Folgerung).
* **Erstes Risiko:** § 63 Abs 2 verweist auf die Kürzung nach § 56; ist diese ausgeschlossen, wird auch hier nicht gekürzt (Folgerung).
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

Seit 6. April 1959 unverändert.

## Nicht modelliert

* Wann etwas grob fahrlässig ist; die Funktionen fragen danach.
* Vertragliche Regeln, die § 61 zugunsten des Kunden ändern, und Pflichten nach dem Vertrag (`VersVG.Obliegenheit`).
* Zurechnung nach Verkehrsrecht bei Kfz-Haftpflicht und § 152.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61 bis 63 VersVG (Herbeiführen des Versicherungsfalls, Rettungspflicht, Rettungskosten), OGH RS0080407, RS0080439, RS0114950, 7 Ob 195/22k | `versvg_rettung_selbst_verursacht`, `versvg_rettung_wer`, `versvg_rettung_pflicht`, `versvg_rettung_folge`, `versvg_rettung_kosten`, `versvg_rettung_wild`

namespace AustrianLawLean.VersVG.Rettung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Anzeigepflicht (Leistung gemeinsam)
open AustrianLawLean.VersVG.Obliegenheit (Verschulden herbeifuehrung)
open AustrianLawLean.VersVG.Versicherungswert (anteilig)

/-! ## Selbst verursacht -/

/-- Wer den Schaden herbeigeführt hat. -/
inductive Wer where
  /-- Der Kunde selbst, bei einer Gesellschaft eines ihrer Organe. -/
  | kunde
  /-- Bei einer Versicherung für jemand anderen: der Versicherte, um dessen Leistung es geht. -/
  | versicherter
  /-- Jemand, der den ganzen Vertrag für den Kunden abwickelt. -/
  | bevollmaechtigter
  /-- Andere, denen der Kunde die Sache anvertraut hat: Angestellte, Verwandte, Lenker. -/
  | helfer
  deriving DecidableEq, Repr

/-- **§ 61 mit OGH RS0080407, RS0080502, RS0019473, RS0080818:** Wird das Verhalten dieser Person dem Kunden zugerechnet? -/
def zugerechnet : Wer → Bool
  | .helfer => false
  | _ => true

/-- **§ 61:** Ist der Versicherer frei, weil der Schaden absichtlich oder grob fahrlässig herbeigeführt wurde? In der Haftpflichtversicherung gilt § 152: kein Ergebnis.

* @key p61/t1/satz1 -/
def freiNach61 (haftpflicht : Bool) (w : Wer) (v : Verschulden) : Option Bool :=
  if haftpflicht then none else some (zugerechnet w && herbeifuehrung v)

/-! ## Schaden klein halten -/

/-- Was der Versicherer angeordnet hat. -/
inductive Weisung where
  /-- Nichts, und danach zu fragen war nicht möglich oder wurde erfolglos versucht. -/
  | keine
  /-- Nichts, weil der Kunde nicht gefragt hat, obwohl er konnte. -/
  | nichtGefragt
  /-- Eine zumutbare Weisung, die der Kunde befolgt hat. -/
  | befolgt
  /-- Eine zumutbare Weisung, die der Kunde nicht befolgt hat. -/
  | missachtet
  /-- Mehrere Versicherer haben Gegensätzliches angeordnet. -/
  | widerspruch
  deriving DecidableEq, Repr

/-- Der Versicherungsfall ist eingetreten oder steht unmittelbar bevor. -/
structure Lage where
  /-- Es gab eine mögliche und zumutbare Maßnahme, die ein vernünftiger Mensch auch ohne Versicherung getroffen hätte. -/
  massnahmeMoeglich : Bool
  /-- Der Kunde hat sie getroffen. -/
  getroffen : Bool
  /-- Was der Versicherer dazu gesagt hat. -/
  weisung : Weisung
  deriving DecidableEq, Repr

/-- **§ 62 Abs 1:** Hat der Kunde seine Pflicht verletzt? Hat er eine Weisung befolgt, aber eine weitere zumutbare Maßnahme unterlassen: `offen`.

* @key p62/abs1/satz1
* @key p62/abs1/satz2 -/
def verletzt (l : Lage) : Wertung :=
  let unterlassen := l.massnahmeMoeglich && !l.getroffen
  match l.weisung with
  | .befolgt => if unterlassen then .offen else .nein
  | .missachtet | .nichtGefragt => .ja
  | .keine | .widerspruch => Wertung.ofBool unterlassen

/-- **§ 62 Abs 2:** Was zahlt der Versicherer noch? `groesser`: Der Schaden wurde dadurch größer, oder das Gegenteil ist nicht bewiesen.

* @key p62/abs2/satz1
* @key p62/abs2/satz2 -/
def leistung (l : Lage) (v : Verschulden) (groesser : Bool) : Leistung :=
  let folge : Leistung := match v with
    | .vorsatz => .nichts
    | .groberFahrlaessigkeit => if groesser then .soweit else .voll
    | _ => .voll
  match verletzt l with
  | .nein => .voll
  | .ja => folge
  | .offen => gemeinsam .voll folge

/-! ## Rettungskosten -/

/-- Rettungskosten bei einem Versicherungsfall. Beträge in Cent. -/
structure Aufwand where
  /-- Kosten und Nachteile durch die Rettung, abzüglich des Ersparten. -/
  betrag : Nat
  /-- Der Kunde durfte sie den Umständen nach für geboten halten. -/
  geboten : Wertung
  /-- Vom Versicherer angeordnet. -/
  aufWeisung : Bool
  deriving DecidableEq, Repr

/-- **§ 63:** Was der Versicherer von den Rettungskosten ersetzt, neben der übrigen `entschaedigung`. `gedeckt`: Er muss für diesen Schaden an sich zahlen. `wert`: Versicherungswert oder Taxe; bei erstem Risiko die Summe selbst. Auf Verlangen muss er den Betrag vorschießen. `none`: Es ist offen, ob der Kunde die Kosten für geboten halten durfte.

* @key p63/abs1/satz1
* @key p63/abs1/satz2
* @key p63/abs1/satz3
* @key p63/abs2/satz1 -/
def ersatz (a : Aufwand) (gedeckt : Bool) (summe wert entschaedigung : Nat) : Option Nat :=
  if !gedeckt then some 0
  else
    let betrag := anteilig a.betrag summe wert
    if a.aufWeisung then some betrag
    else match a.geboten with
      | .ja => some (min betrag (summe - entschaedigung))
      | .nein => some 0
      | .offen => none

/-- **OGH RS0114949, RS0114950:** Durfte der Lenker das Ausweichen vor einem Tier für geboten halten? `drohteOderDurfteAnnehmen`: Der Zusammenstoß stand unmittelbar bevor, oder er durfte das ohne grobe Fahrlässigkeit annehmen; beweisen muss es der Kunde. Bei Rehen und Hirschen ist es dann grundsätzlich so, bei kleinen Tieren in der Regel nicht (`offen`). -/
def ausweichenGeboten (drohteOderDurfteAnnehmen grossesTier : Bool) : Wertung :=
  if !drohteOderDurfteAnnehmen then .nein else if grossesTier then .ja else .offen

/-! ## Sätze -/

/-- **Selbst verursacht:** Absicht und grobe Fahrlässigkeit kosten alles, leichte Fahrlässigkeit nichts. In der Haftpflichtversicherung gilt eine andere Regel. -/
theorem versvg_rettung_selbst_verursacht :
    freiNach61 false .kunde .vorsatz = some true ∧ freiNach61 false .kunde .groberFahrlaessigkeit = some true ∧
    freiNach61 false .kunde .leichteFahrlaessigkeit = some false ∧ freiNach61 false .kunde .unverschuldet = some false ∧
    freiNach61 true .kunde .groberFahrlaessigkeit = none := by decide

/-- **Wer zählt:** Lässt ein Verwandter den Herd an, bleibt der Schutz des Kunden. Der Versicherte steht dem Kunden gleich. -/
theorem versvg_rettung_wer :
    freiNach61 false .helfer .groberFahrlaessigkeit = some false ∧ freiNach61 false .versicherter .groberFahrlaessigkeit = some true ∧
    freiNach61 false .bevollmaechtigter .groberFahrlaessigkeit = some true ∧ freiNach61 false .bevollmaechtigter .leichteFahrlaessigkeit = some false := by
  decide

/-- **Pflicht:** Tun, was möglich ist, und Weisungen einholen und befolgen. Wer niemanden erreicht oder Gegensätzliches hört, handelt nach eigenem Ermessen. Ob nach einer befolgten Weisung noch mehr nötig war, ist offen. -/
theorem versvg_rettung_pflicht :
    verletzt ⟨true, false, .keine⟩ = .ja ∧ verletzt ⟨true, true, .keine⟩ = .nein ∧ verletzt ⟨false, false, .keine⟩ = .nein ∧
    verletzt ⟨true, true, .missachtet⟩ = .ja ∧ verletzt ⟨true, true, .nichtGefragt⟩ = .ja ∧ verletzt ⟨true, false, .befolgt⟩ = .offen ∧
    verletzt ⟨true, true, .befolgt⟩ = .nein ∧ verletzt ⟨false, false, .befolgt⟩ = .nein ∧
    verletzt ⟨true, true, .widerspruch⟩ = .nein ∧ verletzt ⟨true, false, .widerspruch⟩ = .ja := by decide

/-- **Folge:** Absicht kostet alles, auch wenn sie nichts geändert hat. Bei grober Fahrlässigkeit bleibt, was ohnehin entstanden wäre. Leichte Fahrlässigkeit schadet nicht. -/
theorem versvg_rettung_folge :
    let l : Lage := ⟨true, false, .keine⟩
    leistung l .vorsatz false = .nichts ∧ leistung l .vorsatz true = .nichts ∧ leistung l .groberFahrlaessigkeit true = .soweit ∧
    leistung l .groberFahrlaessigkeit false = .voll ∧ leistung l .leichteFahrlaessigkeit true = .voll ∧ leistung l .unverschuldet true = .voll ∧
    leistung { l with getroffen := true } .vorsatz true = .voll ∧ leistung { l with weisung := .befolgt } .vorsatz true = .offen ∧
    leistung { l with weisung := .befolgt } .leichteFahrlaessigkeit true = .voll := by decide

/-- **Kosten:** 2.000 Euro Rettung bei 9.000 Euro Schaden und 10.000 Euro Summe: ersetzt werden 1.000, auf Weisung alles. Bei halber Deckung gibt es auch hier nur die Hälfte, und nichts, wenn der Schaden nicht versichert ist. -/
theorem versvg_rettung_kosten :
    let a : Aufwand := ⟨200000, .ja, false⟩
    ersatz a true 1000000 1000000 900000 = some 100000 ∧ ersatz { a with aufWeisung := true } true 1000000 1000000 900000 = some 200000 ∧
    ersatz a true 1000000 1000000 0 = some 200000 ∧ ersatz { a with geboten := .nein } true 1000000 1000000 0 = some 0 ∧
    ersatz { a with geboten := .nein, aufWeisung := true } true 1000000 1000000 0 = some 200000 ∧ ersatz a true 1000000 2000000 0 = some 100000 ∧
    ersatz { a with aufWeisung := true } true 1000000 2000000 950000 = some 100000 ∧ ersatz { a with aufWeisung := true } false 1000000 1000000 0 = some 0 ∧
    ersatz { a with geboten := .offen } true 1000000 1000000 0 = none ∧ ersatz { a with geboten := .offen } false 1000000 1000000 0 = some 0 := by
  decide

/-- **Wild:** Ausweichen vor dem Reh ist Rettung, wenn der Zusammenstoß drohte oder man das annehmen durfte. Vor dem Hasen ist es das in der Regel nicht; das Modell lässt es offen. -/
theorem versvg_rettung_wild :
    ausweichenGeboten true true = .ja ∧ ausweichenGeboten true false = .offen ∧ ausweichenGeboten false true = .nein ∧ ausweichenGeboten false false = .nein := by decide

end AustrianLawLean.VersVG.Rettung
