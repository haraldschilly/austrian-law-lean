import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Anbringenweg

/-!
# Anbringen, Mängel und Vertretung in FinanzOnline (§§ 83a bis 86b BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026 und Fassung ab 1. Jänner 2027, CC BY 4.0, Bundesabgabenordnung
(Gesetzesnummer `10003940`): § 83a (`NOR40274627`), § 84 (`NOR40115711`), § 85 (`NOR40104644`, bis 31. 12. 2026;
`NOR40274628`, ab 2027), § 85a (`NOR40145145`, bis 31. 12. 2026), § 86 (`NOR12043859`, bis 31. 12. 2026; `NOR40274629`,
ab 2027), § 86a (`NOR40254846`, bis 31. 12. 2026), § 86b (`NOR40104645`, bis 31. 12. 2026; `NOR40274631`, ab 2027).

Zitate:
* **§ 83a Abs 1 BAO:** „Eine Person im Sinn des § 83 Abs. 1 Z 1, die außer Einkünften aus nichtselbständiger Arbeit keine Einkünfte erzielt, die gemäß § 41 Abs. 1 EStG 1988 zu veranlagen sind, kann sich unentgeltlich von einer volljährigen und voll handlungsfähigen Person für sämtliche Handlungen im Verfahren FinanzOnline vertreten lassen. Eine solche Person darf höchstens vier Personen vertreten. Das Setzen von Vertretungshandlungen ist ausschließlich bei Verwendung des E-ID möglich.“
* **§ 83a Abs 2 BAO:** „Der Nachweis einer Vollmacht im Sinn des Abs. 1 erfolgt 1. durch Übermittlung einer Vollmacht auf dem dafür vorgesehenen amtlichen Vordruck oder 2. durch die Verwendung des E-ID nach den Bestimmungen des § 5 E-GovG in Verbindung mit § 9 der Stammzahlenregisterbehördenverordnung 2022, BGBl. II Nr. 240/2022. Im Fall der Z 1 reicht die Übermittlung einer Kopie eines händisch unterfertigten Originaldokuments als Nachweis, solange die Abgabenbehörde nicht die Übermittlung des Originaldokuments verlangt. Die Übermittlung hat ausschließlich im Verfahren FinanzOnline in der eigens dafür vorgesehenen Funktion zu erfolgen.“
* **§ 83a Abs 3 BAO:** „Die Abgabenbehörde hat Personen als Bevollmächtigte abzulehnen, die eine Person aufgrund einer Vollmacht im Sinn des Abs. 1 vertritt, ohne die Voraussetzungen des Abs. 1 und 2 zu erfüllen. § 84 Abs. 1 letzter Satz und Abs. 2 ist anzuwenden.“
* **§ 84 Abs 1 und 2 BAO:** „Die Abgabenbehörde hat solche Personen (Personengesellschaften) als Bevollmächtigte abzulehnen, die die Vertretung anderer geschäftsmäßig, wenn auch unentgeltlich betreiben, ohne hiezu befugt zu sein. Gleichzeitig ist der Vollmachtgeber von der Ablehnung in Kenntnis zu setzen.“ „Das von einer abgelehnten Person (Personengesellschaft) in Sachen des Vollmachtgebers nach der Ablehnung schriftlich oder mündlich Vorgebrachte ist ohne abgabenrechtliche Wirkung.“
* **§ 85 Abs 2 BAO** (bis 31. 12. 2026): „Mängel von Eingaben (Formgebrechen, inhaltliche Mängel, Fehlen einer Unterschrift) berechtigen die Abgabenbehörde nicht zur Zurückweisung; inhaltliche Mängel liegen nur dann vor, wenn in einer Eingabe gesetzlich geforderte inhaltliche Angaben fehlen. Sie hat dem Einschreiter die Behebung dieser Mängel mit dem Hinweis aufzutragen, daß die Eingabe nach fruchtlosem Ablauf einer gleichzeitig zu bestimmenden angemessenen Frist als zurückgenommen gilt; werden die Mängel rechtzeitig behoben, gilt die Eingabe als ursprünglich richtig eingebracht.“
* **§ 85 Abs 3 BAO** (bis 31. 12. 2026): „Die Abgabenbehörde hat mündliche Anbringen der im Abs. 1 bezeichneten Art entgegenzunehmen, a) wenn dies die Abgabenvorschriften vorsehen, oder b) wenn dies für die Abwicklung des Abgabenverfahrens zweckmäßig ist, oder c) wenn die Schriftform dem Einschreiter nach seinen persönlichen Verhältnissen nicht zugemutet werden kann. Zur Entgegennahme mündlicher Anbringen ist die Abgabenbehörde nur während der für den Parteienverkehr bestimmten Amtsstunden verpflichtet, die bei der Abgabenbehörde durch Anschlag kundzumachen sind.“
* **§ 85 Abs 4 und 5 BAO** (bis 31. 12. 2026): „Wird ein Anbringen (Abs. 1 oder 3) nicht vom Abgabepflichtigen selbst vorgebracht, ohne daß sich der Einschreiter durch eine schriftliche Vollmacht ausweisen kann und ohne daß § 83 Abs. 4 Anwendung findet, gelten für die nachträgliche Beibringung der Vollmacht die Bestimmungen des Abs. 2 sinngemäß.“ „Der Einschreiter hat auf Verlangen der Abgabenbehörde eine beglaubigte Übersetzung einem Anbringen (Abs. 1 oder 3) beigelegter Unterlagen beizubringen.“
* **§ 85a BAO** (bis 31. 12. 2026): „Die Abgabenbehörden sind verpflichtet, über Anbringen (§ 85) der Parteien ohne unnötigen Aufschub zu entscheiden.“
* **§ 86 BAO** (bis 31. 12. 2026): „Anbringen, die nicht unter § 85 Abs. 1 fallen, können mündlich vorgebracht werden, soweit nicht die Wichtigkeit oder der Umfang des Anbringens Schriftlichkeit erfordert, in welchem Fall § 85 Abs. 3 mit Ausnahme von lit. a und b sinngemäß anzuwenden ist.“
* **§ 86a Abs 1 Satz 3 und 4 BAO** (bis 31. 12. 2026): „Die für schriftliche Anbringen geltenden Bestimmungen sind auch in diesen Fällen mit der Maßgabe anzuwenden, daß das Fehlen einer Unterschrift keinen Mangel darstellt.“ „Die Abgabenbehörde und das Verwaltungsgericht können jedoch, wenn es die Wichtigkeit des Anbringens zweckmäßig erscheinen läßt, dem Einschreiter die unterschriebene Bestätigung des Anbringens mit dem Hinweis auftragen, daß dieses nach fruchtlosem Ablauf einer gleichzeitig zu bestimmenden angemessenen Frist als zurückgenommen gilt.“
* **§ 86 Abs 1 BAO** (ab 1. 1. 2027): „Mängel von schriftlichen Anbringen (Formgebrechen, inhaltliche Mängel, fehlende Identifizierung des Einschreiters) berechtigen die Abgabenbehörde nicht zur Zurückweisung; das gilt auch für mündliche Anbringen, über die gemäß § 87 eine Niederschrift aufgenommen worden ist.“ „Inhaltliche Mängel liegen nur dann vor, wenn in einem Anbringen gesetzlich geforderte inhaltliche Angaben fehlen.“ „Die Abgabenbehörde hat dem Einschreiter die Behebung dieser Mängel binnen angemessener Frist aufzutragen. Dabei ist der Einschreiter darauf hinzuweisen, dass nach fruchtlosem Ablauf der Frist das Anbringen als zurückgenommen gilt. Werden die Mängel rechtzeitig behoben, gilt das Anbringen als ursprünglich richtig eingebracht.“
* **§ 86b BAO** (bis 31. 12. 2026): „Für Landes- und Gemeindeabgaben gilt abweichend von § 86a Folgendes: Anbringen, für die Abgabenvorschriften Schriftlichkeit vorsehen oder gestatten, können in jeder technisch möglichen Form eingebracht werden, mit E-Mail jedoch nur insoweit, als für den elektronischen Verkehr zwischen der Behörde und den Parteien (§ 78) nicht besondere Übermittlungsformen vorgesehen sind. Etwaige technische Voraussetzungen oder organisatorische Beschränkungen des elektronischen Verkehrs zwischen der Behörde und den Parteien sind im Internet bekannt zu machen.“ Ab 2027 weicht er von § 85 ab; neuer Satz: „§ 85 Abs. 1 letzter Satz und Abs. 4 ist nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §85 Abs2`) am 26. Dezember 2026; gelesen wurden die ersten zehn von 157 Treffern.
Zu §§ 83a, 84, 86 und 86b wurde nichts eigens abgefragt.

* VwGH Ra 2024/15/0079 (ECLI:AT:VWGH:2026:RA2024150079.L02): »Wird ein solcher nicht fristgerecht erfüllt, gilt die Beschwerde als zurückgenommen«.
* VwGH Ra 2025/15/0002 (ECLI:AT:VWGH:2025:RA2025150002.L05): »kommt ein Vorgehen nach § 85 Abs. 2 BAO nicht mehr in Betracht«, wenn die Beschwerde ein sachlich erledigbares Anfechtungssubstrat enthält. Diese Schwelle setzt das Modell nicht um.
* VwGH Ra 2025/15/0002 (ECLI:AT:VWGH:2025:RA2025150002.L06): »Diese Bestimmung sieht telefonische Anbringen nicht vor, sodass telefonische Mitteilungen auch keine "mündlichen" Anbringen im Sinne des § 85 BAO sind«. Ein telefonischer Antrag auf Fristverlängerung hemmt also nichts.

## Befunde

* **Wegen eines Mangels wird eine Eingabe nie zurückgewiesen; sie gilt erst als zurückgenommen, wenn die Behörde die Behebung aufgetragen hat, auf diese Folge hingewiesen hat und die angemessene Frist erfolglos abgelaufen ist (`bao_ohne_auftrag_nie_zurueckgenommen`, `bao_behoben_gilt_ursprung`).**
* **Befund:** Wer bis Ende 2026 über FinanzOnline, Fax oder einen anderen zugelassenen Weg einbringt, dem fehlt ohne Unterschrift nichts; bei wichtigen Anbringen kann die Behörde
  aber eine unterschriebene Bestätigung verlangen (`bao_mangel_beispiele`, `bao_bestaetigung_beispiele`).
* **Ab 1. Jänner 2027 zählt auch die fehlende Identifizierung als Mangel, und mündliche Anbringen nimmt die Behörde nur noch in drei Fällen an (`bao_muendlich_fassungen`).**

## Annahmen und Lesarten

* Die Frist setzt die Behörde in Tagen, Wochen oder Monaten; sie läuft ab der Zustellung des Auftrags (§§ 108, 109). Ob sie
  angemessen ist, ist eine Wertung.
* Fehlt im Auftrag der Hinweis auf die Folge, ist die Rücknahme `offen`: Der Text verlangt den Hinweis, sagt aber nicht, was
  ohne ihn geschieht.
* Ob Eingaben ohne Identifizierung bis 2026 oder ohne Unterschrift ab 2027 als Mangel zählen, ist `offen`: Jede Fassung nennt
  nur eines von beiden.
* Ein mündliches Anbringen im Sinn des Modells ist kein Telefonat (VwGH Ra 2025/15/0002); Telefonate bildet es nicht ab.

## Nicht modelliert

* Ob eine Frist zur Mängelbehebung im Beschwerdeverfahren im Frühjahr 2020 unterbrochen war (§ 323c Abs 1 BAO), ist offen: `stand`
  rechnet ohne Unterbrechung.
* § 85a und § 85 Abs 6 („ohne unnötigen Aufschub“) sind eine Wertung; Fristen dafür gibt es hier keine (Säumnisbeschwerde:
  `BAO.Beschwerde`). § 86a ist ab 2027 eine Verordnungsermächtigung.

@nicht-modelliert p83a/abs2/satz1: Einleitung des Nachweises ohne eigene Rechtsfolge, die Ziffern sind unten gerechnet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83a, 84, 85, 85a, 86, 86b BAO (Vertretung in FinanzOnline, Ablehnung unbefugter Vertreter, mündliche Anbringen, Mängelbehebung bis 2026 und ab 2027) | `bao_vier_vertretene`, `bao_ohne_auftrag_nie_zurueckgenommen`, `bao_behoben_gilt_ursprung`, `bao_muendlich_fassungen`, `bao_bestaetigung_beispiele`

namespace AustrianLawLean.BAO.Anbringen83a

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)

/-- Welche Fassung der §§ 85 und 86 gilt. -/
inductive Fassung where
  /-- Bis 31. Dezember 2026. -/
  | bis2026
  /-- Ab 1. Jänner 2027. -/
  | ab2027
  deriving DecidableEq, Repr

/-- § 323 Abs 88 BAO: Die neuen §§ 85 bis 86b gelten ab dem 1. Jänner 2027. -/
def fassung (tag : Datum) : Fassung :=
  if Datum.lt tag AustrianLawLean.BAO.Anbringenweg.neueFassungAb then .bis2026 else .ab2027

/-! ## Vertretung in FinanzOnline (§ 83a) -/

/-- Was für die unentgeltliche Vertretung in FinanzOnline zu prüfen ist. -/
structure Vertretung83a where
  /-- Der Vertretene ist eine Person nach § 83 Abs 1 Z 1. -/
  personNach83 : Bool
  /-- Er hat außer Lohneinkünften keine Einkünfte, die nach § 41 Abs 1 EStG 1988 zu veranlagen sind. -/
  nurLohn : Bool
  /-- Die Vertretung ist unentgeltlich. -/
  unentgeltlich : Bool
  /-- Die Vertretungsperson ist volljährig und voll handlungsfähig. -/
  volljaehrigHandlungsfaehig : Bool
  /-- So viele Personen vertritt die Vertretungsperson nach dieser Vollmacht (diese mitgezählt). -/
  anzahlVertretene : Nat
  /-- Die Vertretungshandlung wird mit E-ID gesetzt. -/
  mitEID : Bool
  deriving DecidableEq, Repr

/-- § 83a: Erster Tag, an dem die Bestimmung gilt: 1. Jänner 2026, wenn die technischen Voraussetzungen vorliegen; laut BMF
    seit 8. Jänner 2026 (§ 323 Abs 89 BAO). -/
def vertretungAb : Datum := ⟨2026, 1, 8⟩

/-- § 83a Abs 1: Höchstzahl der Personen, die jemand so vertreten darf. -/
def hoechstzahlVertretene : Nat := 4

/-- § 83a Abs 1: Darf so vertreten werden? Vor Geltung der Bestimmung nein.
    @key 10003940/p83a/abs1/satz1
    @key 10003940/p83a/abs1/satz2
    @key 10003940/p83a/abs1/satz3 -/
def vertretungZulaessig (tag : Datum) (v : Vertretung83a) : Bool :=
  !Datum.lt tag vertretungAb && v.personNach83 && v.nurLohn && v.unentgeltlich && v.volljaehrigHandlungsfaehig
    && decide (v.anzahlVertretene ≤ hoechstzahlVertretene) && v.mitEID

/-- Wie die Vollmacht nachgewiesen wird. -/
inductive Nachweis where
  /-- Amtlicher Vordruck; `original`: das Original (sonst die Kopie eines händisch unterfertigten Originals). -/
  | vordruck (original : Bool)
  /-- Verwendung des E-ID. -/
  | eid
  deriving DecidableEq, Repr

/-- § 83a Abs 2: Genügt der Nachweis? `originalVerlangt`: Die Behörde hat das Original verlangt. `inFunktion`: Die Vollmacht
    wurde in der dafür vorgesehenen FinanzOnline-Funktion übermittelt.
    @key 10003940/p83a/abs2/z1
    @key 10003940/p83a/abs2/z2
    @key 10003940/p83a/abs2/s1/satz1
    @key 10003940/p83a/abs2/s1/satz2 -/
def nachweisGenuegt (originalVerlangt inFunktion : Bool) : Nachweis → Bool
  | .vordruck original => inFunktion && (original || !originalVerlangt)
  | .eid => true

/-- § 83a Abs 3: Muss die Behörde die Vertretung ablehnen? Die Voraussetzungen der Abs 1 und 2 sind nicht erfüllt. Vor Geltung
    der Bestimmung (`vertretungAb`) gibt es die Regel nicht (`none`).
    @key 10003940/p83a/abs3/satz1
    @key 10003940/p83a/abs3/satz2 -/
def ablehnung83a (tag : Datum) (v : Vertretung83a) (originalVerlangt inFunktion : Bool) (n : Nachweis) : Option Bool :=
  if Datum.lt tag vertretungAb then none
  else some (!(vertretungZulaessig tag v && nachweisGenuegt originalVerlangt inFunktion n))

/-- Ein Musterfall: Die Tochter vertritt die Mutter, deren vierte Vertretene. -/
def musterVertretung : Vertretung83a := ⟨true, true, true, true, 4, true⟩

/-- **Befund:** Vier Vertretene gehen, der fünfte nicht; ohne E-ID, gegen Entgelt, ohne Volljährigkeit oder mit anderen
    veranlagungspflichtigen Einkünften auch nicht. -/
theorem bao_vier_vertretene :
    let t : Datum := ⟨2026, 12, 26⟩
    let m := musterVertretung
    vertretungZulaessig t m = true ∧ vertretungZulaessig t { m with anzahlVertretene := 5 } = false ∧
    vertretungZulaessig t { m with mitEID := false } = false ∧ vertretungZulaessig t { m with unentgeltlich := false } = false ∧
    vertretungZulaessig t { m with volljaehrigHandlungsfaehig := false } = false ∧
    vertretungZulaessig t { m with nurLohn := false } = false ∧ vertretungZulaessig t { m with personNach83 := false } = false ∧
    vertretungZulaessig ⟨2026, 1, 7⟩ m = false ∧ vertretungZulaessig ⟨2026, 1, 8⟩ m = true := by
  decide

/-- **Befund:** Eine Kopie des händisch unterschriebenen Vordrucks genügt, bis die Behörde das Original verlangt; übermittelt
    wird nur in der eigenen FinanzOnline-Funktion. -/
theorem bao_nachweis_beispiele :
    nachweisGenuegt false true (.vordruck false) = true ∧ nachweisGenuegt true true (.vordruck false) = false ∧
    nachweisGenuegt true true (.vordruck true) = true ∧ nachweisGenuegt false false (.vordruck false) = false ∧
    nachweisGenuegt true false .eid = true ∧
    ablehnung83a ⟨2026, 12, 26⟩ musterVertretung false true (.vordruck false) = some false ∧
    ablehnung83a ⟨2026, 12, 26⟩ { musterVertretung with anzahlVertretene := 5 } false true .eid = some true ∧
    ablehnung83a ⟨2026, 1, 7⟩ musterVertretung false true .eid = none ∧
    ablehnung83a ⟨2026, 1, 8⟩ musterVertretung false true .eid = some false := by
  decide

/-! ## Geschäftsmäßige Vertretung ohne Befugnis (§ 84) -/

/-- § 84 Abs 1: Muss die Behörde ablehnen? Vertritt geschäftsmäßig (auch unentgeltlich) und ist dazu nicht befugt.
    @key 10003940/p84/abs1/satz1 -/
def ablehnung84 (geschaeftsmaessig : Wertung) (befugt : Bool) : Wertung :=
  Wertung.und geschaeftsmaessig (Wertung.ofBool (!befugt))

/-- § 84 Abs 1 Satz 2: Mit der Ablehnung ist der Vollmachtgeber zu verständigen.
    @key 10003940/p84/abs1/satz2 -/
def vollmachtgeberZuVerstaendigen (abgelehnt : Bool) : Bool := abgelehnt

/-- § 84 Abs 2: Hat ein Vorbringen der abgelehnten Person abgabenrechtliche Wirkung? Nach der Ablehnung, in Sachen des
    Vollmachtgebers, nein. Für anderes sagt der Text nichts (`none`).
    @key 10003940/p84/abs2 -/
def vorbringenWirkt (abgelehnt nachAblehnung inSacheDesVollmachtgebers : Bool) : Option Bool :=
  if abgelehnt && nachAblehnung && inSacheDesVollmachtgebers then some false else none

theorem bao_ablehnung_beispiele :
    ablehnung84 .ja false = .ja ∧ ablehnung84 .ja true = .nein ∧ ablehnung84 .nein false = .nein ∧
    ablehnung84 .offen false = .offen ∧ vollmachtgeberZuVerstaendigen (ablehnung84 .ja false == .ja) = true ∧
    vorbringenWirkt true true true = some false ∧ vorbringenWirkt true false true = none ∧
    vorbringenWirkt true true false = none := by
  decide

/-! ## Mündliche Anbringen (§§ 85 Abs 3, 86) -/

/-- Warum jemand mündlich vorbringen will. -/
structure Muendlich where
  /-- Die Abgabenvorschriften sehen es vor. -/
  vorgesehen : Bool
  /-- Es ist für die Abwicklung zweckmäßig. -/
  zweckmaessig : Wertung
  /-- Die Schriftform ist dem Einschreiter persönlich nicht zumutbar. -/
  unzumutbar : Wertung
  /-- Es ist während der Amtsstunden für den Parteienverkehr. -/
  inAmtsstunden : Bool
  deriving DecidableEq, Repr

/-- § 85 Abs 3: Muss die Behörde das mündliche Anbringen (der Art nach § 85 Abs 1) entgegennehmen? Ohne Fall der Liste sagt
    die Fassung bis 2026 nichts (`offen`), die ab 2027 sagt „nur“ (`nein`). Außerhalb der Amtsstunden besteht keine
    Pflicht.
    @key 10003940/p85/abs3/satz1
    @key 10003940/p85/abs3/lita
    @key 10003940/p85/abs3/litb
    @key 10003940/p85/abs3/litc/satz1
    @key 10003940/p85/abs3/litc/satz2 -/
def mussEntgegennehmen (f : Fassung) (m : Muendlich) : Wertung :=
  if !m.inAmtsstunden then .nein
  else
    let fall := Wertung.oder (Wertung.ofBool m.vorgesehen) (Wertung.oder m.zweckmaessig m.unzumutbar)
    match fall, f with
    | .nein, .bis2026 => .offen
    | w, _ => w

/-- § 86 (bis 2026): Anbringen, die nicht unter § 85 Abs 1 fallen, können mündlich vorgebracht werden, soweit nicht
    Wichtigkeit oder Umfang Schriftlichkeit erfordern; dann nur, wenn die Schriftform unzumutbar ist (§ 85 Abs 3 lit c).
    Ab 2027 regelt § 86 die Mängel; für diese Frage bleibt die Antwort `offen`.
    @key 10003940/p86/t1 -/
def andereMuendlich (f : Fassung) (schriftlichkeitErforderlich unzumutbar : Wertung) : Wertung :=
  match f with
  | .bis2026 => Wertung.oder (Wertung.nicht schriftlichkeitErforderlich) unzumutbar
  | .ab2027 => .offen

theorem bao_muendlich_fassungen :
    let m : Muendlich := ⟨false, .nein, .nein, true⟩
    mussEntgegennehmen .bis2026 m = .offen ∧ mussEntgegennehmen .ab2027 m = .nein ∧
    mussEntgegennehmen .ab2027 { m with vorgesehen := true } = .ja ∧
    mussEntgegennehmen .bis2026 { m with zweckmaessig := .ja } = .ja ∧
    mussEntgegennehmen .bis2026 { m with unzumutbar := .offen } = .offen ∧
    mussEntgegennehmen .ab2027 { m with vorgesehen := true, inAmtsstunden := false } = .nein ∧
    andereMuendlich .bis2026 .nein .nein = .ja ∧ andereMuendlich .bis2026 .ja .nein = .nein ∧
    andereMuendlich .bis2026 .ja .ja = .ja ∧ andereMuendlich .bis2026 .offen .nein = .offen ∧
    andereMuendlich .ab2027 .nein .nein = .offen := by
  decide

/-! ## Mängel und Mängelbehebung (§ 85 Abs 2 bis 2026, § 86 ab 2027) -/

/-- Die Mängel, die die beiden Fassungen aufzählen. -/
inductive Mangel where
  | formgebrechen
  /-- Inhaltlicher Mangel; `gesetzlichGefordert`: Es fehlt eine Angabe, die das Gesetz verlangt. -/
  | inhaltlich (gesetzlichGefordert : Bool)
  | unterschriftFehlt
  | identifizierungFehlt
  deriving DecidableEq, Repr

/-- § 85 Abs 2 (bis 2026) und § 86 Abs 1 Satz 1 und 2 (ab 2027): Ist es ein Mangel, der zur Behebung führt? Inhaltliche
    Mängel nur, wenn gesetzlich geforderte Angaben fehlen. `weg86a`: Das Anbringen wurde auf einem nach § 86a Abs 1 zugelassenen
    Weg eingebracht; dort ist eine fehlende Unterschrift bis 2026 kein Mangel.
    @key 10003940/p85/abs2/satz1
    @key 10003940/p86/t1
    @key 10003940/p86a/abs1/satz3 -/
def istMangel (f : Fassung) (weg86a : Bool) : Mangel → Wertung
  | .formgebrechen => .ja
  | .inhaltlich g => Wertung.ofBool g
  | .unterschriftFehlt => match f with | .bis2026 => Wertung.ofBool (!weg86a) | .ab2027 => .offen
  | .identifizierungFehlt => match f with | .bis2026 => .offen | .ab2027 => .ja

/-- Der Mängelbehebungsauftrag. -/
structure Auftrag where
  /-- Zustellung des Auftrags: Beginn der Frist. -/
  zugestellt : Datum
  /-- Die gesetzte Frist. -/
  frist : AustrianLawLean.BAO.Fristen.Frist
  /-- Er nennt die Folge „gilt als zurückgenommen“. -/
  hinweis : Bool
  /-- Die Frist ist angemessen. -/
  angemessen : Wertung
  deriving Repr

/-- Letzter Tag der Behebungsfrist (§§ 108, 109 BAO). -/
def behebungsEnde (k : Kalender) (a : Auftrag) : Tag := AustrianLawLean.BAO.Fristen.fristEnde k a.frist a.zugestellt

/-- Der Stand eines mangelhaften Anbringens. -/
inductive Stand where
  /-- Ohne Auftrag läuft keine Frist. -/
  | ohneAuftrag
  /-- Die Frist läuft noch. -/
  | laeuft
  /-- Rechtzeitig behoben: gilt als ursprünglich richtig eingebracht. -/
  | ursprungRichtig
  /-- Gilt als zurückgenommen. -/
  | zurueckgenommen
  /-- Der Text entscheidet es nicht (Hinweis fehlt oder Frist fraglich). -/
  | offen
  deriving DecidableEq, Repr

/-- § 85 Abs 2 Satz 2 bzw. § 86 Abs 1 Satz 3 bis 5: Stand am Tag `heute`. `behoben`: die Behebung mit Übergabe an die Post
    und Einlangen (§ 108 Abs 4). Mit dem Hinweis und einer angemessenen Frist gilt das Anbringen nach fruchtlosem Ablauf als
    zurückgenommen.
    @key 10003940/p85/abs2/satz2 -/
def stand (k : Kalender) (auftrag : Option Auftrag) (behoben : Option AustrianLawLean.BAO.Fristen.Einbringung)
    (heute : Tag) : Stand :=
  match auftrag with
  | none => .ohneAuftrag
  | some a =>
    let ende := behebungsEnde k a
    let ok := match behoben with
      | some e => AustrianLawLean.BAO.Fristen.rechtzeitig ende e false == AustrianLawLean.BAO.Fristen.Rechtzeitig.rechtzeitig
      | none => false
    if ok then .ursprungRichtig
    else if heute ≤ ende then .laeuft
    else if a.hinweis && a.angemessen == .ja then .zurueckgenommen
    else .offen

/-- § 85 Abs 2 Satz 1, § 86 Abs 1 Satz 1: Darf die Behörde wegen eines solchen Mangels zurückweisen? Nein. Gerechnet nur für
    Mängel, die feststehen. -/
def zurueckweisungWegenMangels (f : Fassung) (weg86a : Bool) (m : Mangel) : Option Bool :=
  if istMangel f weg86a m == .ja then some false else none

/-- § 86a Abs 1 Satz 4 (bis 2026): Stand eines Anbringens, zu dem die unterschriebene Bestätigung aufgetragen ist. Die Folge
    „zurückgenommen“ setzt voraus, dass die Wichtigkeit des Anbringens den Auftrag zweckmäßig erscheinen lässt; sonst `offen`.
    `bestaetigt`: die unterschriebene Bestätigung. `ursprungRichtig` heißt hier: rechtzeitig bestätigt. Ab 2027 ist § 86a eine
    Verordnungsermächtigung (`none`).
    @key 10003940/p86a/abs1/satz4 -/
def bestaetigungsStand (f : Fassung) (k : Kalender) (wichtigkeitZweckmaessig : Wertung) (auftrag : Option Auftrag)
    (bestaetigt : Option AustrianLawLean.BAO.Fristen.Einbringung) (heute : Tag) : Option Stand :=
  match f with
  | .ab2027 => none
  | .bis2026 =>
    some <| match stand k auftrag bestaetigt heute with
      | .zurueckgenommen => if wichtigkeitZweckmaessig == .ja then .zurueckgenommen else .offen
      | s => s

/-- **Befund:** Ohne Auftrag gilt das Anbringen nie als zurückgenommen. -/
theorem bao_ohne_auftrag_nie_zurueckgenommen (k : Kalender) (b : Option AustrianLawLean.BAO.Fristen.Einbringung)
    (t : Tag) : stand k none b t = .ohneAuftrag := rfl

/-- **Befund:** Wer rechtzeitig behebt, steht so, als wäre das Anbringen von Anfang an richtig gewesen, ganz gleich, wann
    gefragt wird. -/
theorem bao_behoben_gilt_ursprung (k : Kalender) (a : Auftrag) (e : AustrianLawLean.BAO.Fristen.Einbringung) (t : Tag)
    (h : AustrianLawLean.BAO.Fristen.rechtzeitig (behebungsEnde k a) e false = AustrianLawLean.BAO.Fristen.Rechtzeitig.rechtzeitig) :
    stand k (some a) (some e) t = .ursprungRichtig := by
  simp [stand, h]

/-- Zwei Wochen ab Freitag 4. Dezember 2026: Ende Freitag 18. Dezember. Am 18. läuft die Frist noch, am 19. gilt das
    Anbringen als zurückgenommen; die Post vom 18. (Einlangen 22.) rettet es. Ohne Hinweis oder mit fraglicher Frist bleibt
    es offen. -/
theorem bao_maengel_beispiele :
    let a : Auftrag := ⟨⟨2026, 12, 4⟩, .wochen 2, true, .ja⟩
    let p : AustrianLawLean.BAO.Fristen.Einbringung := ⟨tagNr 2026 12 18, some (tagNr 2026 12 22)⟩
    let spaet : AustrianLawLean.BAO.Fristen.Einbringung := ⟨tagNr 2026 12 19, some (tagNr 2026 12 22)⟩
    behebungsEnde kalender2026 a = tagNr 2026 12 18 ∧
    stand kalender2026 (some a) none (tagNr 2026 12 18) = .laeuft ∧
    stand kalender2026 (some a) none (tagNr 2026 12 19) = .zurueckgenommen ∧
    stand kalender2026 (some a) (some p) (tagNr 2027 1 8) = .ursprungRichtig ∧
    stand kalender2026 (some a) (some spaet) (tagNr 2027 1 8) = .zurueckgenommen ∧
    stand kalender2026 (some { a with hinweis := false }) none (tagNr 2026 12 19) = .offen ∧
    stand kalender2026 (some { a with angemessen := .offen }) none (tagNr 2026 12 19) = .offen := by
  decide

/-- Mängel je Fassung: Die fehlende Unterschrift nennt nur die alte, die fehlende Identifizierung nur die neue. -/
theorem bao_mangel_beispiele :
    fassung ⟨2026, 12, 31⟩ = .bis2026 ∧ fassung ⟨2027, 1, 1⟩ = .ab2027 ∧
    istMangel .bis2026 false .unterschriftFehlt = .ja ∧ istMangel .bis2026 true .unterschriftFehlt = .nein ∧
    istMangel .ab2027 false .identifizierungFehlt = .ja ∧
    istMangel .ab2027 false .unterschriftFehlt = .offen ∧ istMangel .ab2027 true .unterschriftFehlt = .offen ∧
    istMangel .bis2026 false .identifizierungFehlt = .offen ∧
    istMangel .bis2026 false (.inhaltlich true) = .ja ∧ istMangel .bis2026 false (.inhaltlich false) = .nein ∧
    istMangel .ab2027 false .formgebrechen = .ja ∧
    zurueckweisungWegenMangels .bis2026 false .formgebrechen = some false ∧
    zurueckweisungWegenMangels .bis2026 false (.inhaltlich false) = none ∧
    zurueckweisungWegenMangels .bis2026 true .unterschriftFehlt = none := by
  decide

/-- Bestätigung nach § 86a Abs 1 Satz 4, Auftrag wie in `bao_maengel_beispiele`. -/
theorem bao_bestaetigung_beispiele :
    let a : Auftrag := ⟨⟨2026, 12, 4⟩, .wochen 2, true, .ja⟩
    bestaetigungsStand .bis2026 kalender2026 .ja (some a) none (tagNr 2026 12 18) = some .laeuft ∧
    bestaetigungsStand .bis2026 kalender2026 .ja (some a) none (tagNr 2026 12 19) = some .zurueckgenommen ∧
    bestaetigungsStand .bis2026 kalender2026 .offen (some a) none (tagNr 2026 12 19) = some .offen ∧
    bestaetigungsStand .bis2026 kalender2026 .nein (some a) none (tagNr 2026 12 19) = some .offen ∧
    bestaetigungsStand .bis2026 kalender2026 .ja none none (tagNr 2026 12 19) = some .ohneAuftrag ∧
    bestaetigungsStand .ab2027 kalender2026 .ja (some a) none (tagNr 2026 12 19) = none := by
  decide

/-- § 85 Abs 4 bzw. § 86 Abs 2: Gelten für die nachträgliche Vollmacht die Regeln der Mängelbehebung? Wenn ein anderer
    vorbringt, ohne sich ausweisen zu können; bis 2026 auch nicht im Fall des § 83 Abs 4.
    @key 10003940/p85/abs4 -/
def vollmachtNachzureichen (f : Fassung) (fremder kannSichAusweisen fall83Abs4 : Bool) : Bool :=
  fremder && !kannSichAusweisen && !(f == .bis2026 && fall83Abs4)

/-- § 85 Abs 5: Die Übersetzung ist beizubringen, wenn die Behörde sie verlangt.
    @key 10003940/p85/abs5 -/
def uebersetzungBeizubringen (verlangt : Bool) : Bool := verlangt

theorem bao_vollmacht_beispiele :
    vollmachtNachzureichen .bis2026 true false false = true ∧ vollmachtNachzureichen .bis2026 true false true = false ∧
    vollmachtNachzureichen .ab2027 true false true = true ∧ vollmachtNachzureichen .ab2027 true true false = false ∧
    vollmachtNachzureichen .bis2026 false false false = false ∧ uebersetzungBeizubringen true = true ∧
    uebersetzungBeizubringen false = false := by
  decide

/-! ## Identifizierung ab 2027 (§ 85 Abs 4) und Landes- und Gemeindeabgaben (§ 86b) -/

/-- Auf welchem Weg eingebracht wird und womit sich der Einschreiter ausweist. -/
inductive Einbringungsart where
  /-- Elektronisch; `portal`: Anmeldung im Portal, `signatur`: qualifizierte elektronische Signatur. -/
  | elektronisch (portal signatur : Bool)
  /-- Post oder persönlich; `unterschrift`: eigenhändige Unterschrift. -/
  | postOderPersoenlich (unterschrift : Bool)
  /-- Mündlich; `lichtbildausweis`: amtlicher Lichtbildausweis. -/
  | muendlich (lichtbildausweis : Bool)
  deriving DecidableEq, Repr

/-- § 85 Abs 4 (ab 2027): Ist der Einschreiter identifiziert? Bis 2026 gibt es die Regel nicht, und für Landes- und
    Gemeindeabgaben gilt Abs 4 nicht (§ 86b letzter Satz); beides `none`. -/
def identifiziert (f : Fassung) (landesOderGemeindeabgabe : Bool) (a : Einbringungsart) : Option Bool :=
  if f == .bis2026 || landesOderGemeindeabgabe then none
  else some <| match a with
    | .elektronisch p s => p || s
    | .postOderPersoenlich u => u
    | .muendlich l => l

theorem bao_identifizierung_beispiele :
    identifiziert .ab2027 false (.elektronisch true false) = some true ∧ identifiziert .ab2027 false (.elektronisch false true) = some true ∧
    identifiziert .ab2027 false (.elektronisch false false) = some false ∧
    identifiziert .ab2027 false (.postOderPersoenlich true) = some true ∧
    identifiziert .ab2027 false (.postOderPersoenlich false) = some false ∧ identifiziert .ab2027 false (.muendlich true) = some true ∧
    identifiziert .ab2027 false (.muendlich false) = some false ∧ identifiziert .ab2027 true (.muendlich false) = none ∧
    identifiziert .ab2027 true (.elektronisch true true) = none ∧ identifiziert .ab2027 true (.postOderPersoenlich true) = none ∧
    identifiziert .bis2026 false (.postOderPersoenlich true) = none := by
  decide

/-- § 86b: Kann ein Anbringen zu Landes- oder Gemeindeabgaben so eingebracht werden? Schriftlichkeit vorgesehen oder
    gestattet: jede technisch mögliche Form; E-Mail nur, soweit für den elektronischen Verkehr nicht besondere Formen
    vorgesehen sind. Sonst sagt der Paragraf nichts (`none`).
    @key 10003940/p86b/t1/satz1 -/
def landesanbringen (schriftlichVorgesehen email besondereFormenVorgesehen : Bool) : Option Bool :=
  if schriftlichVorgesehen then some (!(email && besondereFormenVorgesehen)) else none

theorem bao_landesanbringen_beispiele :
    landesanbringen true true false = some true ∧ landesanbringen true true true = some false ∧
    landesanbringen true false true = some true ∧ landesanbringen false true false = none := by
  decide

/-! @nicht-modelliert 10003940/p86b/t1/satz2: Bekanntmachung im Internet, ohne Rechtsfolge im Wortlaut. -/

/-! ## Entscheidungspflicht (§ 85a, ab 2027 § 85 Abs 6) -/

/-- § 85a: Ist die Behörde im Verzug mit der Entscheidung? Sie muss „ohne unnötigen Aufschub“ entscheiden; das ist eine
    Wertung.
    @key 10003940/p85a/t1 -/
def entscheidungspflichtVerletzt (ohneUnnoetigenAufschub : Wertung) : Wertung := Wertung.nicht ohneUnnoetigenAufschub

theorem bao_aufschub_beispiele :
    entscheidungspflichtVerletzt .nein = .ja ∧ entscheidungspflichtVerletzt .ja = .nein ∧
    entscheidungspflichtVerletzt .offen = .offen := by
  decide

end AustrianLawLean.BAO.Anbringen83a
