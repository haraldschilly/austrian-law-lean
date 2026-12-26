import AustrianLawLean.FinStrG.Zeugen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zwangs-, Ordnungs- und Mutwillensstrafen (§§ 111 bis 112a BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026 und Fassung ab 1. Jänner 2027, CC BY 4.0, Bundesabgabenordnung
(Gesetzesnummer `10003940`): § 111 (`NOR40263544`, bis 31. 12. 2026; `NOR40274638`, ab 2027), § 112 (`NOR40093316`),
§ 112a (`NOR40093317`, bis 31. 12. 2026; `NOR40274639`, ab 2027).

Zitate:
* **§ 111 Abs 1 und 2 BAO:** „Die Abgabenbehörden sind berechtigt, die Befolgung ihrer Anordnungen zur Erbringung von Leistungen, die sich wegen ihrer besonderen Beschaffenheit durch einen Dritten nicht bewerkstelligen lassen, durch Verhängung einer Zwangsstrafe zu erzwingen.“ „Zu solchen Leistungen gehört auch die elektronische Übermittlung von Anbringen und Unterlagen, wenn eine diesbezügliche Verpflichtung besteht.“ (nur bis 2026) „Bevor eine Zwangsstrafe festgesetzt wird, muß der Verpflichtete unter Androhung der Zwangsstrafe mit Setzung einer angemessenen Frist zur Erbringung der von ihm verlangten Leistung aufgefordert werden. Die Aufforderung und die Androhung müssen schriftlich erfolgen, außer wenn Gefahr im Verzug ist.“
* **§ 111 Abs 3 BAO:** „Die einzelne Zwangsstrafe darf den Betrag von 5 000 Euro nicht übersteigen.“
* **§ 112 Abs 1, 3 und 4 BAO:** „Das Organ einer Abgabenbehörde, das eine Amtshandlung leitet, hat für die Aufrechterhaltung der Ordnung und für die Wahrung des Anstandes zu sorgen.“ „Die gleiche Ordnungsstrafe kann die Abgabenbehörde gegen Personen verhängen, die sich in schriftlichen Eingaben einer beleidigenden Schreibweise bedienen.“ „Die Verhängung einer Ordnungsstrafe schließt die strafgerichtliche Verfolgung wegen derselben Handlung nicht aus.“
* **§ 112a BAO** (bis 31. 12. 2026) und **§ 112a Abs 1 BAO** (ab 2027): „Gegen Personen, die offenbar mutwillig die Tätigkeit der Abgabenbehörde in Anspruch nehmen oder in der Absicht der Verschleppung der Angelegenheit unrichtige Angaben machen, kann die Abgabenbehörde eine Mutwillensstrafe bis 700 Euro verhängen.“
* **§ 112a Abs 2 BAO** (ab 1. 1. 2027): „Gegen Personen, die ein Anbringen entgegen der ausdrücklichen Verpflichtung zur elektronischen Übermittlung zwar auf einem gemäß § 85 zugelassenen Weg aber nicht elektronisch übermitteln, kann die Abgabenbehörde im Wiederholungsfall eine Mutwillensstrafe bis 700 Euro verhängen. Bevor eine Mutwillensstrafe festgesetzt wird, muss der Verpflichtete unter Androhung der Mutwillensstrafe im Wiederholungsfall schriftlich zur Einhaltung seiner Verpflichtung aufgefordert worden sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 112 Abs 2 und 5 (Ermahnung, Ordnungsstrafe, Disziplinaranzeige) und den Höchstbetrag der Zwangsstrafe rechnet
`FinStrG.Zeugen`; hier werden beide verwendet. Auch die Zwangsstrafe wegen Ausbleibens nach § 91 Abs 3 rechnet `FinStrG.Zeugen`; der
Satz `bao_zwangsstrafe_ausbleiben` steht hier, `bao_zwangsstrafe_wie_zeugen` zeigt, dass beide Rechnungen dasselbe sagen.

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §111`) am 26. Dezember 2026; gelesen wurden die ersten zehn von 89 Treffern. Zu
§§ 112 und 112a wurde nichts eigens abgefragt.

* VwGH Ra 2023/13/0017 (ECLI:AT:VWGH:2024:RA2023130017.L07): »Der Zweck der Zwangsstrafe liegt nicht in der Bestrafung einer Person«.
* VwGH Ra 2023/13/0017 (ECLI:AT:VWGH:2024:RA2023130017.L01): »ist daher zu prüfen, ob derartige gesetzliche Befugnisse vorliegen und ob allenfalls Verweigerungsrechte der Anordnung der Behörde entgegenstehen«.
* VwGH Ra 2023/13/0017 (ECLI:AT:VWGH:2024:RA2023130017.L06): »Die Verhängung einer Zwangsstrafe ist nur unzulässig, wenn die Leistung unmöglich, die Erfüllung unzumutbar oder bereits erfolgt wäre«.
* VfGH B410/85 (20. März 1986, ECLI:AT:VFGH:1986:B410.1985): »Art6 MRK ist mithin auf Zwangsstrafen nach §56 Abs2 FinStrG iVm. §111 BAO überhaupt nicht anwendbar.« Der Fall betraf die Auskunft einer Bank, also eines Dritten.
* VwGH 88/16/0126 (27. Oktober 1988, ECLI:AT:VWGH:1988:1988160126.X02), zum Beschuldigten in der mündlichen Verhandlung im Finanzstrafverfahren: »allerdings steht es ihm in Ansehung des Grundsatzes "nemo tenetur se ipsum accusare" frei, sich zu dem ihm zur Last gelegten Finanzvergehen zu äußern oder zur Sache nichts auszusagen«.
* VwGH Ra 2026/16/0055 (ECLI:AT:VWGH:2026:RA2026160055.L04): »Die Strittigkeit des Bestehens einer Abgabepflicht steht der Verhängung einer Zwangsstrafe nicht entgegen«.

## Spannungen

### Zur Mitwirkung darf gestraft werden, der Beschuldigte darf zu seinem Finanzvergehen schweigen
**Art:** Einschränkung

**Wortlaut:** § 111 Abs 1 BAO erlaubt Zwangsstrafen, um ‚Anordnungen zur Erbringung von Leistungen‘ durchzusetzen, und nennt kein Schweigerecht.

**Rechtsprechung:** VwGH Ra 2023/13/0017 (12. Juni 2024), `ECLI:AT:VWGH:2024:RA2023130017.L01`: »ist daher zu prüfen, ob derartige gesetzliche Befugnisse
vorliegen und ob allenfalls Verweigerungsrechte der Anordnung der Behörde entgegenstehen« (zum Wortlaut vor dem 20. Juli 2024). VfGH B410/85 (20. März
1986), `ECLI:AT:VFGH:1986:B410.1985`: »Art6 MRK ist mithin auf Zwangsstrafen nach §56 Abs2 FinStrG iVm. §111 BAO überhaupt nicht anwendbar.« VwGH
88/16/0126 (27. Oktober 1988): Dem Beschuldigten steht es in der mündlichen Verhandlung im Finanzstrafverfahren frei, »zur Sache nichts auszusagen«.

**Modell:** rechnet ein Verweigerungsrecht nicht selbst; es gehört zur Eingabe `erzwingbar` in `darfFestsetzen`. Ob ein Verdächtiger im
Abgabenverfahren zur Mitwirkung gezwungen werden darf, sagt keine der genannten Entscheidungen; die Rechtsprechung des EGMR ist nicht
ausgewertet.

## Befunde

* **Befund:** Eine Zwangsstrafe darf das Finanzamt nur festsetzen, wenn die Leistung nach Fristablauf noch fehlt und erzwungen werden kann, möglich und zumutbar ist
  (`bao_zwangsstrafe_nur_bei_ausstehender_leistung`); ob es dann straft, liegt in seinem Ermessen.
* **Vor jeder Zwangsstrafe braucht es eine Aufforderung mit angemessener Frist und Androhung; mehr als 5 000 Euro darf eine einzelne Strafe nie betragen (`bao_zwangsstrafe_nur_nach_androhung`, `bao_zwangsstrafe_grenze`).**
* **Ab 1. Jänner 2027 droht für das wiederholte Nicht-elektronisch-Einreichen eine Mutwillensstrafe bis 700 Euro (`bao_elektronisch_2027`).**

## Annahmen und Lesarten

* Ob die Androhung einen Betrag nennen muss, ist offen: Der VwGH hat es in einem Disziplinarfall verlangt (90/09/0181); ohne
  Betrag antwortet das Modell `offen`, ebenso bei mehr als angedroht.
* Ob eine Frist angemessen ist und ob eine Leistung durch Dritte erbracht werden kann, sind Wertungen.
* Zwangsstrafe, Mutwillensstrafe und Ordnungsstrafe wegen Schreibweise sind Ermessen: Das Modell sagt, ob die Behörde sie verhängen
  darf, nicht, ob sie es tut.
* Ob eine Leistung möglich und zumutbar ist, sind Wertungen (Eingaben).

## Nicht modelliert

@nicht-modelliert p112/abs1: Aufgabe des Amtsorgans ohne eigene Rechtsfolge
@nicht-modelliert p112/abs2: gerechnet in FinStrG.Zeugen.ordnungsstrafe

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111, 112, 112a BAO (Zwangsstrafe, Ordnungsstrafe für Schreibweise, Mutwillensstrafe) | `bao_zwangsstrafe_nur_nach_androhung`, `bao_zwangsstrafe_grenze`, `bao_zwangsstrafe_nur_bei_ausstehender_leistung`, `bao_elektronisch_2027`, `bao_ordnungsstrafe_stufen`

namespace AustrianLawLean.BAO.Strafen111

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FinStrG.Zeugen (Androhung zwangsstrafeHoechstens Ordnungsfolge)

/-- Die beiden Fassungen: bis 31. Dezember 2026 und ab 1. Jänner 2027. -/
inductive Fassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-! ## Zwangsstrafe (§ 111) -/

/-- § 111 Abs 1 Satz 1: Lässt sich die Anordnung durch Zwangsstrafe durchsetzen? Nur wenn eine gesetzliche Befugnis besteht und
    die Leistung sich durch Dritte nicht erbringen lässt.
    @key 10003940/p111/abs1/satz1 -/
def erzwingbar (befugnis durchDritteErsetzbar : Wertung) : Wertung :=
  Wertung.und befugnis (Wertung.nicht durchDritteErsetzbar)

/-- § 111 Abs 1 Satz 2 (bis 2026): Gehört die elektronische Übermittlung zu den erzwingbaren Leistungen? Wenn dazu eine
    Verpflichtung besteht. Ab 2027 fehlt der Satz, und was Satz 1 dazu sagt, bleibt offen (`none`).
    @key 10003940/p111/abs1/satz2 -/
def elektronischeUebermittlungErzwingbar (f : Fassung) (verpflichtet : Bool) : Option Bool :=
  if f == .bis2026 && verpflichtet then some true else none

/-- Was der Festsetzung vorausging. -/
structure Aufforderung where
  angedroht : Androhung
  angemesseneFrist : Wertung
  schriftlich : Bool
  gefahrImVerzug : Bool
  deriving DecidableEq, Repr

/-- Der Stand bei der Festsetzung. Die Leistung ist nach Ablauf der gesetzten Frist noch nicht erbracht; `erzwingbar` ist das Ergebnis
    von `erzwingbar` (einschließlich allfälliger Verweigerungsrechte), `moeglich` und `zumutbar` sind Wertungen
    (VwGH Ra 2023/13/0017). -/
structure Lage where
  nachFristNichtErbracht : Bool
  erzwingbar : Wertung
  moeglich : Wertung
  zumutbar : Wertung
  deriving DecidableEq, Repr

/-- § 111 Abs 2 und 3: Passt die Aufforderung zu einer Strafe von `euro`? Nach Androhung mit angemessener Frist, schriftlich außer bei
    Gefahr im Verzug, höchstens 5 000 Euro. Wie in `FinStrG.Zeugen` bleibt eine Androhung ohne Betrag und eine höhere als die angedrohte
    Strafe offen (VwGH 90/09/0181).
    @key 10003940/p111/abs2/satz1
    @key 10003940/p111/abs2/satz2
    @key 10003940/p111/abs3 -/
def aufforderungTraegt (a : Aufforderung) (euro : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool ((a.schriftlich || a.gefahrImVerzug) && decide (euro ≤ zwangsstrafeHoechstens))) <|
    Wertung.und a.angemesseneFrist <| match a.angedroht with
      | .keine => .nein
      | .ohneBetrag => .offen
      | .mitBetrag b => if euro ≤ b then .ja else .offen

/-- § 111: Darf eine Zwangsstrafe von `euro` festgesetzt werden? Ja heißt: sie darf, die Behörde hat Ermessen. -/
def darfFestsetzen (a : Aufforderung) (euro : Nat) (l : Lage) : Wertung :=
  Wertung.und (aufforderungTraegt a euro) <| Wertung.und l.erzwingbar <| Wertung.und l.moeglich <|
    Wertung.und l.zumutbar (Wertung.ofBool l.nachFristNichtErbracht)

/-- Eine ordentliche Aufforderung. -/
def musterAufforderung : Aufforderung := ⟨.mitBetrag 5001, .ja, true, false⟩

/-- Die Leistung fehlt nach Fristablauf, ist erzwingbar, möglich und zumutbar. -/
def musterLage : Lage := ⟨true, .ja, .ja, .ja⟩

theorem bao_zwangsstrafe_beispiele :
    erzwingbar .ja .nein = .ja ∧ erzwingbar .nein .nein = .nein ∧ erzwingbar .ja .ja = .nein ∧ erzwingbar .ja .offen = .offen ∧
    elektronischeUebermittlungErzwingbar .bis2026 true = some true ∧ elektronischeUebermittlungErzwingbar .bis2026 false = none ∧
    elektronischeUebermittlungErzwingbar .ab2027 true = none ∧
    darfFestsetzen { musterAufforderung with schriftlich := false } 500 musterLage = .nein ∧
    darfFestsetzen { musterAufforderung with schriftlich := false, gefahrImVerzug := true } 500 musterLage = .ja ∧
    darfFestsetzen { musterAufforderung with angemesseneFrist := .nein } 500 musterLage = .nein ∧
    darfFestsetzen { musterAufforderung with angemesseneFrist := .offen } 500 musterLage = .offen ∧
    darfFestsetzen { musterAufforderung with angedroht := .ohneBetrag } 500 musterLage = .offen ∧
    darfFestsetzen { musterAufforderung with angedroht := .mitBetrag 500 } 500 musterLage = .ja ∧
    darfFestsetzen { musterAufforderung with angedroht := .mitBetrag 500 } 501 musterLage = .offen ∧
    darfFestsetzen { musterAufforderung with angedroht := .keine } 500 musterLage = .nein ∧
    darfFestsetzen musterAufforderung 500 { musterLage with nachFristNichtErbracht := false } = .nein ∧
    darfFestsetzen musterAufforderung 500 { musterLage with erzwingbar := .nein } = .nein ∧
    darfFestsetzen musterAufforderung 500 { musterLage with moeglich := .nein } = .nein ∧
    darfFestsetzen musterAufforderung 500 { musterLage with zumutbar := .offen } = .offen := by
  decide

/-- **Befund (§ 111 Abs 3):** 5 000 Euro sind noch zulässig, ein Euro mehr nicht. -/
theorem bao_zwangsstrafe_grenze :
    darfFestsetzen musterAufforderung 5000 musterLage = .ja ∧ darfFestsetzen musterAufforderung 5001 musterLage = .nein := by
  decide

/-- **Satz (§ 111 Abs 2):** Ohne Androhung keine Zwangsstrafe, in keiner Höhe und in keiner Lage. -/
theorem bao_zwangsstrafe_nur_nach_androhung (a : Aufforderung) (euro : Nat) (l : Lage) (h : a.angedroht = .keine) :
    darfFestsetzen a euro l = .nein := by
  have : aufforderungTraegt a euro = .nein := by
    cases hf : a.angemesseneFrist <;> cases hs : (a.schriftlich || a.gefahrImVerzug) && decide (euro ≤ zwangsstrafeHoechstens) <;>
      simp [aufforderungTraegt, h, hf, hs, Wertung.ofBool, Wertung.und]
  simp [darfFestsetzen, this, Wertung.und]

/-- **Satz (VwGH Ra 2023/13/0017):** Ist die Leistung nach Fristablauf erbracht, gibt es keine Zwangsstrafe. -/
theorem bao_zwangsstrafe_nur_bei_ausstehender_leistung (a : Aufforderung) (euro : Nat) (l : Lage)
    (h : l.nachFristNichtErbracht = false) : darfFestsetzen a euro l = .nein := by
  unfold darfFestsetzen
  rw [h]
  cases aufforderungTraegt a euro <;> cases l.erzwingbar <;> cases l.moeglich <;> cases l.zumutbar <;> rfl

/-- § 91 Abs 3: Zwangsstrafe wegen Ausbleibens, gerechnet in `FinStrG.Zeugen.zwangsstrafe`: nur bei Verpflichtung, Androhung in
    der Vorladung und Zustellung zu eigenen Handen. Eine Androhung ohne Betrag und ein höherer als der angedrohte Betrag bleiben
    offen (VwGH 90/09/0181). -/
theorem bao_zwangsstrafe_ausbleiben :
    let z := AustrianLawLean.FinStrG.Zeugen.zwangsstrafe
    z .nein (.mitBetrag 500) true 500 = .ja ∧ z .ja (.mitBetrag 500) true 500 = .nein ∧ z .nein .keine true 500 = .nein ∧
    z .nein (.mitBetrag 500) false 500 = .nein ∧ z .nein .ohneBetrag true 500 = .offen := by
  decide

/-- **Satz:** Bei einer schriftlichen Androhung mit angemessener Frist und ausstehender Leistung rechnen `FinStrG.Zeugen.zwangsstrafe`
    und `darfFestsetzen` gleich; dort kommen Entschuldigung und Zustellung zu eigenen Handen dazu. -/
theorem bao_zwangsstrafe_wie_zeugen (e : Wertung) (an : Androhung) (eigen : Bool) (euro : Nat) :
    AustrianLawLean.FinStrG.Zeugen.zwangsstrafe e an eigen euro =
      Wertung.und (Wertung.nicht e) (Wertung.und (Wertung.ofBool eigen) (darfFestsetzen ⟨an, .ja, true, false⟩ euro musterLage)) := by
  by_cases h : euro ≤ zwangsstrafeHoechstens <;> cases eigen <;> cases e <;> cases an with
    | keine => simp [AustrianLawLean.FinStrG.Zeugen.zwangsstrafe, darfFestsetzen, aufforderungTraegt, musterLage, h, Wertung.ofBool, Wertung.und, Wertung.nicht]
    | ohneBetrag => simp [AustrianLawLean.FinStrG.Zeugen.zwangsstrafe, darfFestsetzen, aufforderungTraegt, musterLage, h, Wertung.ofBool, Wertung.und, Wertung.nicht]
    | mitBetrag b =>
      by_cases hb : euro ≤ b <;>
        simp [AustrianLawLean.FinStrG.Zeugen.zwangsstrafe, darfFestsetzen, aufforderungTraegt, musterLage, h, hb, Wertung.ofBool, Wertung.und, Wertung.nicht]

/-! ## Ordnungsstrafe (§ 112) -/

/-- § 112 Abs 3 und 5: Was folgt aus einer beleidigenden Schreibweise in Eingaben? Eine Ordnungsstrafe bis 700 Euro; wer als
    öffentliches Organ oder berufsmäßiger Parteienvertreter einschreitet und einem Disziplinarrecht untersteht
    (`disziplinarGebunden`), wird stattdessen angezeigt. Ohne beleidigende Schreibweise nichts (`none`).
    @key 10003940/p112/abs3
    @key 10003940/p112/abs5 -/
def schreibweiseFolge (beleidigend disziplinarGebunden : Bool) : Option Ordnungsfolge :=
  if !beleidigend then none else if disziplinarGebunden then some .anzeige else some (.strafeBis 700)

/-- § 112 Abs 4: Ist die strafgerichtliche Verfolgung noch möglich? Ja, soweit die Handlung strafbar ist, auch wenn schon eine
    Ordnungsstrafe verhängt wurde.
    @key 10003940/p112/abs4 -/
def gerichtlichVerfolgbar (_ordnungsstrafeVerhaengt strafbar : Bool) : Bool := strafbar

/-- **Befund (§ 112):** Ermahnen, androhen, dann bis 700 Euro oder Anzeige an die Disziplinarbehörde; die Strafverfolgung bleibt. -/
theorem bao_ordnungsstrafe_stufen :
    AustrianLawLean.FinStrG.Zeugen.ordnungsstrafe ⟨true, true, false⟩ = .strafeBis 700 ∧
    AustrianLawLean.FinStrG.Zeugen.ordnungsstrafe ⟨true, true, true⟩ = .anzeige ∧
    schreibweiseFolge true false = some (.strafeBis 700) ∧ schreibweiseFolge true true = some .anzeige ∧
    schreibweiseFolge false false = none ∧ schreibweiseFolge false true = none ∧
    gerichtlichVerfolgbar true true = true ∧ gerichtlichVerfolgbar false true = true ∧
    gerichtlichVerfolgbar true false = false := by
  decide

/-! ## Mutwillensstrafe (§ 112a) -/

/-- Höchstbetrag der Mutwillensstrafe in Euro. -/
def mutwillensstrafeHoechstens : Nat := 700

/-- § 112a (Abs 1 ab 2027): Darf eine Mutwillensstrafe von `euro` verhängt werden? Bei offenbar mutwilliger Inanspruchnahme oder
    unrichtigen Angaben in Verschleppungsabsicht, höchstens 700 Euro.
    @key 10003940/p112a/t1 -/
def mutwillensstrafeZulaessig (mutwillig verschleppungsFalschangaben : Wertung) (euro : Nat) : Wertung :=
  Wertung.und (Wertung.oder mutwillig verschleppungsFalschangaben) (Wertung.ofBool (decide (euro ≤ mutwillensstrafeHoechstens)))

/-- Die Voraussetzungen der Mutwillensstrafe für nicht elektronisch übermittelte Anbringen (ab 2027). -/
structure Papierfall where
  verpflichtetElektronisch : Bool
  zugelassenerWeg : Bool
  elektronisch : Bool
  wiederholung : Bool
  /-- Vorher schriftlich unter Androhung der Strafe im Wiederholungsfall aufgefordert. -/
  vorherAufgefordert : Bool
  deriving DecidableEq, Repr

/-- § 112a Abs 2 (ab 2027): Darf die Strafe von `euro` verhängt werden? Bis 2026 gibt es die Regel nicht (`none`). -/
def elektronischStrafeZulaessig (f : Fassung) (p : Papierfall) (euro : Nat) : Option Bool :=
  match f with
  | .bis2026 => none
  | .ab2027 => some (p.verpflichtetElektronisch && p.zugelassenerWeg && !p.elektronisch && p.wiederholung &&
      p.vorherAufgefordert && decide (euro ≤ mutwillensstrafeHoechstens))

/-- Ein Wiederholungsfall nach schriftlicher Aufforderung. -/
def musterPapierfall : Papierfall := ⟨true, true, false, true, true⟩

/-- **Befund (ab 2027):** Alle Voraussetzungen müssen zusammenkommen; die Grenze liegt bei 700 Euro. -/
theorem bao_elektronisch_2027 :
    elektronischStrafeZulaessig .bis2026 musterPapierfall 100 = none ∧
    elektronischStrafeZulaessig .ab2027 musterPapierfall 700 = some true ∧
    elektronischStrafeZulaessig .ab2027 musterPapierfall 701 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with verpflichtetElektronisch := false } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with zugelassenerWeg := false } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with elektronisch := true } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with wiederholung := false } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with vorherAufgefordert := false } 100 = some false := by
  decide

theorem bao_mutwillen_beispiele :
    mutwillensstrafeZulaessig .ja .nein 700 = .ja ∧ mutwillensstrafeZulaessig .nein .ja 1 = .ja ∧
    mutwillensstrafeZulaessig .ja .nein 701 = .nein ∧ mutwillensstrafeZulaessig .nein .nein 100 = .nein ∧
    mutwillensstrafeZulaessig .offen .nein 100 = .offen := by
  decide

end AustrianLawLean.BAO.Strafen111
