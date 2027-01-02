import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichten der Eisenbahn: Vorkehrungen, Einstellung aus Sicherheitsgründen, Zustellung, Verkehrsanlagen, Zäune (§§ 19, 19b, 19d, 20, 20a EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 19 (`NOR40263663`), § 19b (`NOR40078941`), § 19d (`NOR40228448`), § 20 (`NOR40078943`), § 20a (`NOR40078944`).

* **Wer baut und betreibt,** muss die Bahn sicher bauen, erhalten und betreiben, für geeignete Bedienstete sorgen, befugten Personen eine gefahrlose Benützung ermöglichen und Schäden an öffentlichem und privatem Gut verhüten. Wer nur Verkehrsdienste erbringt, hat entsprechende Pflichten für Fahrzeuge und Anlagen (§ 19).
* **Ist der Betrieb nicht mehr sicher,** muss die Behörde ihn ganz oder teilweise einstellen, aber nur, wenn andere Maßnahmen nicht genügen; wieder fahren darf man nur mit Bewilligung (§ 19b).
* **Gestörte Straßen und Wasserläufe** stellt die Bahn auf ihre Kosten wieder her; Zäune, die aus Sicherheitsgründen nötig sind, bezahlt sie auch. Eine Vereinbarung geht vor (§§ 20, 20a).

Rechte Dritter aus § 19 gegen die Bahn auf Schadenersatz (Verkehrssicherungspflicht) entscheidet die Rechtsprechung mit Zivilrecht; dieses Modul rechnet nur, was das Gesetz selbst anordnet.

## Rechtsprechung

Abfrage am 2. Jänner 2027, RIS-Rechtssätze zu den Normen `EisenbahnG 1957 §19`, `§19b`, `§19d`, `§20`, `§20a` (VwGH, VfGH) und `EisbG §…` (OGH).

* **Sicherungspflicht bis zur Auflassung** (VwGH Ra 2025/03/0012, `ECLI:AT:VWGH:2025:RA2025030012.L05`): »Diese Sicherungspflicht besteht solange, bis eine Eisenbahn aufgelassen ist«. Sie gilt auch während einer Einstellung nach § 19b oder § 28, dann bezogen auf den Bestand, nicht auf den Betrieb; ebenso VwGH Ro 2021/03/0031 (`ECLI:AT:VWGH:2022:RO2021030031.J01`), auch zum Schutz von Leben und Gesundheit.
* **Schutz auch vor Immissionen, keine Parteistellung daraus** (VwGH 2008/03/0108, `ECLI:AT:VWGH:2009:2008030108.X02`; 95/03/0017, `ECLI:AT:VWGH:1995:1995030017.X02`): Nach VwGH 95/03/0017 ist aus § 19 Abs 2 »keine Parteistellung im eisenbahnrechtlichen Baugenehmigungsverfahren ableitbar«; Auflagen sind von Amts wegen vorzuschreiben (VwGH 90/03/0038).
* **§ 20, Vereinbarung zuerst** (VwGH 2012/03/0003, `ECLI:AT:VWGH:2014:2012030003.X01`): Die Behörde entscheidet über die Übernahme erst, wenn keine Vereinbarung besteht und die Übernahme verweigert wird; die Baugenehmigung hängt davon nicht ab.
* **§ 20a** (VwGH 95/03/0215, `ECLI:AT:VWGH:1999:1995030215.X02`, zum gleichlautenden früheren § 20 Abs 3): Eine Abweichung vom bestehenden Zustand nimmt das Eisenbahnunternehmen vor; »die Kosten der Herstellung, Erhaltung und Erneuerung sind« bei erforderlicher Abweichung vom Verursacher zu tragen. Landesrecht über Weidezäune verpflichtet die Bahn nicht weiter (VwGH 1911/75).

Nicht übernommen: Die Entscheidungen des OGH zur verschuldensunabhängigen Haftung und zum Ausschluss der §§ 364 ff ABGB (RS0121183, RS0037960, RS0130587) betreffen den früheren Haftungssatz des § 19 oder das Nachbarrecht; der heutige Wortlaut enthält keine Haftung. Entscheidungen zum Lärmschutz nach der SchIV, zu Abgaben (VfGH B116/2012), zum Anschlussbahnvertrag und zu Verfahrensfragen betreffen keine hier gerechnete Pflicht.

## Annahmen

* § 19 Abs 1 Z 3 und Abs 3 Z 3 gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar.
* § 20 Abs 1: „Den Teil, um den die Erhaltungs- und Erneuerungskosten durch den Bau der Eisenbahn vergrößert worden sind“ wird als Unterschied zwischen den Kosten danach und davor gerechnet; sinken die Kosten, trägt die Bahn nichts.
* §§ 20, 20a: „soweit eine andere Vereinbarung besteht“ ist je Kostenart eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10011302/p19/abs4/satz1: Verordnungsermächtigung zur Erfüllung der Sicherheitsanforderungen.
* @nicht-modelliert 10011302/p19/abs4/satz2: Verordnungsermächtigung zu Ausbildung und Prüfung der Bediensteten.
* @nicht-modelliert 10011302/p19/abs5/satz1: Verordnungsermächtigung und -pflicht zu den grundlegenden Anforderungen.
* @nicht-modelliert 10011302/p19/abs5/satz2: Mitteilung der Verordnung an die Europäische Kommission, Behördenaufgabe.
* @nicht-modelliert 10011302/p19/abs6/satz1: Verzeichnisse in Verordnungen zu Normen und technischen Regelungen; Inhalt der Verordnungen ist nicht modelliert.
* @nicht-modelliert 10011302/p19/abs6/satz2: Anpassung dieser Verzeichnisse durch Kundmachung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 19b, 19d, 20, 20a EisbG: Vorkehrungen der Eisenbahn, Einstellung aus Sicherheitsgründen, Zustellbevollmächtigter, Kosten gestörter Straßen und der Zäune | `eisbg_schaeden_auch_nach_stilllegung`, `eisbg_einstellung_nur_ohne_mildere_massnahme`, `eisbg_zaun_zahlt_die_bahn`

namespace AustrianLawLean.EisbG.Vorkehrungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vorkehrungspflichten (§ 19) -/

/-- Wozu das Eisenbahnunternehmen berechtigt ist. Beides zugleich ist möglich. -/
structure Berechtigung where
  /-- Zum Bau und zum Betrieb einer Eisenbahn berechtigt (§ 19 Abs 1 und 2). -/
  bauUndBetrieb : Bool
  /-- Zur Erbringung von Eisenbahnverkehrsdiensten berechtigt (§ 19 Abs 3). -/
  verkehrsdienste : Bool
  /-- Inhaber einer dauernd betriebseingestellten, noch nicht aufgelassenen Eisenbahn oder eines solchen Teiles (§ 29 Abs 1 Satz 2). -/
  stillgelegtNichtAufgelassen : Bool
  deriving DecidableEq, Repr

/-- Die Pflichten aus § 19 Abs 1 bis 3; jede hat auch das ‚notwendige Vorkehrungen treffen‘. -/
inductive Pflicht where
  /-- Abs 1 Z 1: die Eisenbahn mit Anlagen und Betriebsmitteln sicher bauen, erhalten, ergänzen und nach den Genehmigungen betreiben. -/
  | bahnBauenErhaltenBetreiben
  /-- Abs 1 Z 2 und Abs 3 Z 2: geeignete und zuverlässige Eisenbahnbedienstete einsetzen. -/
  | bedienstetGeeignetZuverlaessig
  /-- Abs 1 Z 3 und Abs 3 Z 3: gefahrlose Benutzung und Betretung durch befugte Personen. -/
  | gefahrloseBenutzung
  /-- Abs 2: keine Schäden an öffentlichem und privatem Gut durch Bau, Bestand oder Betrieb. -/
  | keineSchaedenAnGut
  /-- Abs 3 Z 1: Fahrzeuge, Anlagen und Betriebsmittel für den Verkehr sicher bauen, erhalten, ergänzen und betreiben. -/
  | fahrzeugeBauenErhaltenBetreiben
  deriving DecidableEq, Repr

/-- § 19 Abs 1 bis 3, § 29 Abs 1 Satz 2: Welche Pflichten hat das Unternehmen?
    * @key 10011302/p19/abs1/satz1
    * @key 10011302/p19/abs1/z1
    * @key 10011302/p19/abs1/z2
    * @key 10011302/p19/abs1/z3
    * @key 10011302/p19/abs1/s1
    * @key 10011302/p19/abs2
    * @key 10011302/p19/abs3/satz1
    * @key 10011302/p19/abs3/z1
    * @key 10011302/p19/abs3/z2
    * @key 10011302/p19/abs3/z3
    * @key 10011302/p19/abs3/s1
    * @key 10011302/p29/abs1/satz2 -/
def pflichten (b : Berechtigung) : List Pflicht :=
  (if b.bauUndBetrieb then [.bahnBauenErhaltenBetreiben, .bedienstetGeeignetZuverlaessig, .gefahrloseBenutzung] else []) ++
  (if b.bauUndBetrieb || b.stillgelegtNichtAufgelassen then [.keineSchaedenAnGut] else []) ++
  (if b.verkehrsdienste then [.fahrzeugeBauenErhaltenBetreiben] ++
    (if b.bauUndBetrieb then [] else [.bedienstetGeeignetZuverlaessig, .gefahrloseBenutzung]) else [])

/-- **Nach der Stilllegung bleibt nur der Schutz vor Schäden:** Solange nicht aufgelassen ist, trifft den Inhaber § 19 Abs 2, sonst nichts aus § 19 Abs 1. -/
theorem eisbg_schaeden_auch_nach_stilllegung :
    pflichten ⟨false, false, true⟩ = [.keineSchaedenAnGut] ∧ pflichten ⟨false, false, false⟩ = [] ∧
    pflichten ⟨true, false, false⟩ = [.bahnBauenErhaltenBetreiben, .bedienstetGeeignetZuverlaessig, .gefahrloseBenutzung, .keineSchaedenAnGut] ∧
    pflichten ⟨false, true, false⟩ = [.fahrzeugeBauenErhaltenBetreiben, .bedienstetGeeignetZuverlaessig, .gefahrloseBenutzung] ∧
    pflichten ⟨true, true, false⟩ = [.bahnBauenErhaltenBetreiben, .bedienstetGeeignetZuverlaessig, .gefahrloseBenutzung, .keineSchaedenAnGut,
      .fahrzeugeBauenErhaltenBetreiben] := by decide

/-- § 19 Abs 1 Z 3, Abs 3 Z 3: Erfasst die Pflicht zur gefahrlosen Benutzung diese Person? Nur, wer zur Benutzung oder Betretung befugt ist und im Rahmen der Befugnis handelt. -/
def z3Erfasst (befugt imRahmenDerBefugnis : Bool) : Bool := befugt && imRahmenDerBefugnis

example : z3Erfasst true true = true ∧ z3Erfasst true false = false ∧ z3Erfasst false true = false := by decide

/-! ## Einstellung aus Sicherheitsgründen (§ 19b) -/

/-- Wodurch die Sicherheit nicht mehr gegeben ist. -/
inductive Anlass where
  /-- Abs 1, erster Fall: Der Betrieb der Bahn ist wegen des Zustandes der Bahn nicht mehr sicher. -/
  | bahnbetriebWegenBahnzustand
  /-- Abs 1, zweiter Fall: Der Betrieb von Schienenfahrzeugen ist wegen des Zustandes der Bahn nicht mehr sicher. -/
  | fahrzeugbetriebWegenBahnzustand
  /-- Abs 2: Der Fahrzeugbetrieb ist wegen des Zustandes oder der Führung der Fahrzeuge nicht mehr sicher. -/
  | fahrzeugeOderFuehrung
  deriving DecidableEq, Repr

/-- Was eingestellt wird, gegen wen. -/
inductive Verfuegung where
  /-- Der Betrieb der Bahn, gegen das zum Betrieb der Bahn berechtigte Unternehmen. -/
  | bahnbetriebEinstellen
  /-- Der Schienenfahrzeugbetrieb, gegen das zum Betrieb der Bahn berechtigte Unternehmen. -/
  | fahrzeugbetriebGegenBahnunternehmen
  /-- Der Schienenfahrzeugbetrieb, gegen das zum Fahrzeugbetrieb berechtigte Unternehmen. -/
  | fahrzeugbetriebGegenFahrzeugunternehmen
  /-- Andere Maßnahmen genügen. -/
  | andereMassnahmen
  /-- Die Sicherheit ist gegeben; § 19b ordnet nichts an. -/
  | keineAnordnung
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 19b Abs 1 Satz 1, Abs 2 Satz 1: Was hat die Behörde zu verfügen? Eingestellt wird (ganz oder teilweise), nur wenn andere Maßnahmen die Sicherheit nicht gewährleisten.
    * @key 10011302/p19b/abs1/satz1
    * @key 10011302/p19b/abs2/satz1 -/
def einstellung (anlass : Anlass) (sicherheitGegeben andereMassnahmenGenuegen : Wertung) : Verfuegung :=
  match sicherheitGegeben, andereMassnahmenGenuegen with
  | .ja, _ => .keineAnordnung
  | .nein, .ja => .andereMassnahmen
  | .nein, .nein =>
    match anlass with
    | .bahnbetriebWegenBahnzustand => .bahnbetriebEinstellen
    | .fahrzeugbetriebWegenBahnzustand => .fahrzeugbetriebGegenBahnunternehmen
    | .fahrzeugeOderFuehrung => .fahrzeugbetriebGegenFahrzeugunternehmen
  | _, _ => .offen

/-- **Einstellen darf die Behörde nur, wenn Milderes nicht reicht:** Genügen andere Maßnahmen, wird nicht eingestellt, und wer die Bahn oder nur die Fahrzeuge betreibt, ist der Adressat. -/
theorem eisbg_einstellung_nur_ohne_mildere_massnahme :
    einstellung .bahnbetriebWegenBahnzustand .nein .nein = .bahnbetriebEinstellen ∧
    einstellung .fahrzeugbetriebWegenBahnzustand .nein .nein = .fahrzeugbetriebGegenBahnunternehmen ∧
    einstellung .fahrzeugeOderFuehrung .nein .nein = .fahrzeugbetriebGegenFahrzeugunternehmen ∧
    einstellung .fahrzeugeOderFuehrung .nein .ja = .andereMassnahmen ∧ einstellung .bahnbetriebWegenBahnzustand .ja .nein = .keineAnordnung ∧
    einstellung .bahnbetriebWegenBahnzustand .nein .offen = .offen ∧ einstellung .bahnbetriebWegenBahnzustand .offen .nein = .offen := by decide

/-- § 19b Abs 1 Satz 2, Abs 2 Satz 2: Wieder aufgenommen werden darf der eingestellte Betrieb nur mit Bewilligung. `true` heißt: nach § 19b verboten.
    * @key 10011302/p19b/abs1/satz2
    * @key 10011302/p19b/abs2/satz2 -/
def wiederaufnahmeVerboten (eingestellt bewilligt : Bool) : Bool := eingestellt && !bewilligt

example : wiederaufnahmeVerboten true false = true ∧ wiederaufnahmeVerboten true true = false ∧ wiederaufnahmeVerboten false false = false := by decide

/-- § 19b Abs 1 Satz 3, Abs 2 Satz 3: Die Bewilligung ist zu erteilen, wenn die Sicherheit gewährleistet ist. Für den anderen Fall sagt der Satz nicht, dass sie zu versagen wäre. -/
inductive Wiederaufnahmebewilligung where
  | zuErteilen
  | keineErteilungspflicht
  | offen
  deriving DecidableEq, Repr

/-- § 19b Abs 1 Satz 3, Abs 2 Satz 3.
    * @key 10011302/p19b/abs1/satz3
    * @key 10011302/p19b/abs2/satz3 -/
def wiederaufnahmebewilligung (sicherheitGewaehrleistet : Wertung) : Wiederaufnahmebewilligung :=
  match sicherheitGewaehrleistet with
  | .ja => .zuErteilen
  | .nein => .keineErteilungspflicht
  | .offen => .offen

example : wiederaufnahmebewilligung .ja = .zuErteilen ∧ wiederaufnahmebewilligung .nein = .keineErteilungspflicht ∧
    wiederaufnahmebewilligung .offen = .offen := by decide

/-- Was verfügt wurde und nun fortgilt. -/
inductive Anordnungsart where
  /-- Die Einstellung selbst. -/
  | einstellungVerfuegt
  /-- Andere Maßnahmen an Stelle der Einstellung. -/
  | andereMassnahmeVerfuegt
  deriving DecidableEq, Repr

/-- Was aus einer Verfügung wird, wenn die Gründe wegfallen. -/
inductive Fortgang where
  /-- Die Behörde hat die Verfügung aufzuheben. -/
  | aufzuheben
  /-- Der Betrieb darf nur mit Bewilligung wieder aufgenommen werden, auch wenn die Gründe weg sind. -/
  | wiederaufnahmeNurMitBewilligung
  /-- § 19b verlangt keine Aufhebung. -/
  | keineAufhebungspflicht
  | offen
  deriving DecidableEq, Repr

/-- § 19b Abs 1 Satz 4, Abs 2 Satz 4: Andere Maßnahmen sind aufzuheben, wenn die Gründe weg sind; die Einstellung endet nicht von selbst.
    * @key 10011302/p19b/abs1/satz4
    * @key 10011302/p19b/abs2/satz4 -/
def fortgang (a : Anordnungsart) (gruendeWeggefallen : Wertung) : Fortgang :=
  match a, gruendeWeggefallen with
  | .einstellungVerfuegt, _ => .wiederaufnahmeNurMitBewilligung
  | .andereMassnahmeVerfuegt, .ja => .aufzuheben
  | .andereMassnahmeVerfuegt, .nein => .keineAufhebungspflicht
  | .andereMassnahmeVerfuegt, .offen => .offen

example : fortgang .einstellungVerfuegt .ja = .wiederaufnahmeNurMitBewilligung ∧ fortgang .andereMassnahmeVerfuegt .ja = .aufzuheben ∧
    fortgang .andereMassnahmeVerfuegt .nein = .keineAufhebungspflicht ∧ fortgang .andereMassnahmeVerfuegt .offen = .offen := by decide

/-! ## Zustellung (§ 19d) -/

/-- § 19d Abs 1: Wann ist eine Änderung der Zustelladresse der Behörde bekannt zu geben?
    * @key 10011302/p19d/abs1 -/
def adressaenderungMelden (eisenbahnunternehmen zustelladresseGeaendert : Bool) : Bool := eisenbahnunternehmen && zustelladresseGeaendert

example : adressaenderungMelden true true = true ∧ adressaenderungMelden true false = false ∧ adressaenderungMelden false true = false := by decide

/-- § 19d Abs 2 Satz 1: Muss ein Eisenbahnverkehrsunternehmen einen Zustellbevollmächtigten namhaft machen?
    * @key 10011302/p19d/abs2/satz1 -/
def bevollmaechtigterNoetig (verkehrsunternehmen dienstImInland zustelladresseImInland : Bool) : Bool :=
  verkehrsunternehmen && dienstImInland && !zustelladresseImInland

example : bevollmaechtigterNoetig true true false = true ∧ bevollmaechtigterNoetig true true true = false ∧
    bevollmaechtigterNoetig true false false = false ∧ bevollmaechtigterNoetig false true false = false := by decide

/-- Wer bevollmächtigt werden soll. -/
inductive Bevollmaechtigter where
  /-- Z 1: eine andere natürliche Person. -/
  | natuerlichePerson (hauptwohnsitzImInland : Bool)
  /-- Z 2: eine andere juristische Person oder eingetragene Personengesellschaft. -/
  | gesellschaft (befugterVertreterMitHauptwohnsitzImInland : Bool)
  deriving DecidableEq, Repr

/-- § 19d Abs 2 Z 1 und 2 mit dem Schlussteil Satz 1: Taugt die Person als Empfangsbevollmächtigte?
    * @key 10011302/p19d/abs2/z1
    * @key 10011302/p19d/abs2/z2
    * @key 10011302/p19d/abs2/s1/satz1 -/
def taugtAlsBevollmaechtigter : Bevollmaechtigter → Bool
  | .natuerlichePerson w => w
  | .gesellschaft v => v

example : taugtAlsBevollmaechtigter (.natuerlichePerson true) = true ∧ taugtAlsBevollmaechtigter (.natuerlichePerson false) = false ∧
    taugtAlsBevollmaechtigter (.gesellschaft true) = true ∧ taugtAlsBevollmaechtigter (.gesellschaft false) = false := by decide

/-- § 19d Abs 2 Schlussteil Satz 2: Über den Triebfahrzeugführer kann einem Eisenbahnverkehrsunternehmen ohne Zustelladresse in Österreich wirksam zugestellt werden. Sonst sagt der Satz nichts.
    * @key 10011302/p19d/abs2/s1/satz2 -/
def zustellungUeberTriebfahrzeugfuehrer (verkehrsunternehmen zustelladresseImInland : Bool) : Wertung :=
  if verkehrsunternehmen && !zustelladresseImInland then .ja else .offen

example : zustellungUeberTriebfahrzeugfuehrer true false = .ja ∧ zustellungUeberTriebfahrzeugfuehrer true true = .offen ∧
    zustellungUeberTriebfahrzeugfuehrer false false = .offen := by decide

/-! ## Verkehrsanlagen und Wasserläufe (§ 20) -/

/-- Die Kostenarten des § 20 Abs 1. -/
inductive Verkehrsanlagenkosten where
  /-- Wiederherstellung der gestörten Anlage oder des Wasserlaufs. -/
  | wiederherstellung
  /-- Erhaltung und Erneuerung, soweit sie ohne die Bahn auch anfielen. -/
  | erhaltungBisherigerTeil
  /-- Der durch den Bau der Bahn vergrößerte Teil. -/
  | erhaltungVergroesserung
  /-- Erste Herstellung eines früher nicht vorhandenen Baus. -/
  | neuerBauHerstellung
  /-- Erhaltung und Erneuerung eines früher nicht vorhandenen Baus. -/
  | neuerBauErhaltung
  deriving DecidableEq, Repr

/-- Wer zahlt. -/
inductive Traeger where
  | eisenbahn
  /-- Wer bisher erhalten und erneuern musste. -/
  | bisherVerpflichteter
  /-- Die Aufteilung folgt der Vereinbarung. -/
  | nachVereinbarung
  deriving DecidableEq, Repr

/-- § 20 Abs 1: Wer trägt welche Kosten? Die Wiederherstellung richtet sich nach dem Ergebnis des Baugenehmigungsverfahrens. Eine andere Vereinbarung geht vor.
    * @key 10011302/p20/abs1/satz1
    * @key 10011302/p20/abs1/satz2
    * @key 10011302/p20/abs1/satz3
    * @key 10011302/p20/abs1/satz4
    * @key 10011302/p20/abs1/satz5 -/
def kostentraeger (andereVereinbarung : Bool) (k : Verkehrsanlagenkosten) : Traeger :=
  if andereVereinbarung then .nachVereinbarung else
  match k with
  | .erhaltungBisherigerTeil => .bisherVerpflichteter
  | .wiederherstellung | .erhaltungVergroesserung | .neuerBauHerstellung | .neuerBauErhaltung => .eisenbahn

example : kostentraeger false .wiederherstellung = .eisenbahn ∧ kostentraeger false .erhaltungBisherigerTeil = .bisherVerpflichteter ∧
    kostentraeger false .erhaltungVergroesserung = .eisenbahn ∧ kostentraeger false .neuerBauHerstellung = .eisenbahn ∧
    kostentraeger false .neuerBauErhaltung = .eisenbahn ∧ kostentraeger true .wiederherstellung = .nachVereinbarung := by decide

/-- § 20 Abs 1 Satz 2 und 3: Aufteilung der laufenden Erhaltungs- und Erneuerungskosten in Cent, `(bisher Verpflichteter, Eisenbahn)`, wenn nichts vereinbart ist. -/
def erhaltungAufteilen (kostenOhneBahn kostenMitBahn : Nat) : Nat × Nat :=
  (min kostenOhneBahn kostenMitBahn, kostenMitBahn - kostenOhneBahn)

/-- Die beiden Anteile ergeben zusammen die Kosten, die tatsächlich anfallen. -/
theorem eisbg_erhaltung_anteile (a b : Nat) : (erhaltungAufteilen a b).1 + (erhaltungAufteilen a b).2 = b := by
  unfold erhaltungAufteilen; simp only; omega

example : erhaltungAufteilen 100000 130000 = (100000, 30000) ∧ erhaltungAufteilen 100000 100000 = (100000, 0) ∧
    erhaltungAufteilen 100000 80000 = (80000, 0) := by decide

/-- Was nach der Wiederherstellung geschieht. -/
inductive Uebergabe where
  /-- Förmlich übergeben. -/
  | foermlichUebergeben
  /-- Die Behörde entscheidet über Umfang der Übernahme und die künftige Erhaltung. -/
  | behoerdeEntscheidet
  /-- Es gilt, was vereinbart ist; eine Entscheidung nach Abs 2 ist nicht vorgesehen. -/
  | nachVereinbarung
  deriving DecidableEq, Repr

/-- § 20 Abs 2: Was geschieht mit der wiederhergestellten Anlage? Die Behörde entscheidet erst, wenn keine Vereinbarung besteht und die Übernahme verweigert wird (VwGH 2012/03/0003).
    * @key 10011302/p20/abs2/satz1
    * @key 10011302/p20/abs2/satz2 -/
def uebergabe (andereVereinbarung uebernahmeVerweigert : Bool) : Uebergabe :=
  if andereVereinbarung then .nachVereinbarung else if uebernahmeVerweigert then .behoerdeEntscheidet else .foermlichUebergeben

example : uebergabe false false = .foermlichUebergeben ∧ uebergabe false true = .behoerdeEntscheidet ∧ uebergabe true true = .nachVereinbarung ∧
    uebergabe true false = .nachVereinbarung := by decide

/-! ## Einfriedungen und Schutzbauten (§ 20a) -/

/-- Wer eine spätere Änderung verursacht hat. -/
inductive Verursacher where
  | eisenbahn
  /-- Der Nachbar oder eine andere Person als die Bahn. -/
  | andere
  | unbekannt
  deriving DecidableEq, Repr

/-- Wer die Kosten von Zaun oder Schutzbau trägt. -/
inductive Zaunkosten where
  | eisenbahn
  | verursacher
  /-- Aus Sicherheitsgründen nicht erforderlich: § 20a verlangt keinen Zaun. -/
  | keinePflicht
  | nachVereinbarung
  | offen
  deriving DecidableEq, Repr

/-- § 20a: Wer trägt Herstellung, Erhaltung und Erneuerung? `spaetereAbweichung` ist `some v`, wenn sich später eine Abweichung vom bestehenden Zustand als erforderlich erweist, mit dem Verursacher `v`; `erforderlich` sagt, ob der Zaun aus Sicherheitsgründen nötig ist (im Baugenehmigungsverfahren festgestellt). Eine andere Vereinbarung geht vor.
    * @key 10011302/p20a/t1/satz1
    * @key 10011302/p20a/t1/satz2
    * @key 10011302/p20a/t1/satz3
    * @key 10011302/p20a/t1/satz4 -/
def zaunkosten (andereVereinbarung : Bool) (spaetereAbweichung : Option Verursacher) (erforderlich : Wertung) : Zaunkosten :=
  if andereVereinbarung then .nachVereinbarung else
  match spaetereAbweichung with
  | some .eisenbahn => .eisenbahn
  | some .andere => .verursacher
  | some .unbekannt => .offen
  | none =>
    match erforderlich with
    | .ja => .eisenbahn
    | .nein => .keinePflicht
    | .offen => .offen

/-- **Den Zaun zur Bahn zahlt die Bahn,** wenn er aus Sicherheitsgründen nötig ist und nichts anderes vereinbart wurde; spätere Änderungen zahlt der Verursacher. -/
theorem eisbg_zaun_zahlt_die_bahn :
    zaunkosten false none .ja = .eisenbahn ∧ zaunkosten false none .nein = .keinePflicht ∧ zaunkosten false none .offen = .offen ∧
    zaunkosten false (some .andere) .nein = .verursacher ∧ zaunkosten false (some .eisenbahn) .nein = .eisenbahn ∧
    zaunkosten false (some .unbekannt) .ja = .offen ∧ zaunkosten true none .ja = .nachVereinbarung := by decide

end AustrianLawLean.EisbG.Vorkehrungen
