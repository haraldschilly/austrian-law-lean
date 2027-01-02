import AustrianLawLean.EisbG.Genehmigung
import AustrianLawLean.SbgKBBG.Bewilligung

/-!
# Eisenbahnkonzession: Antrag, Gemeinnützigkeit, Erwerb, Verlängerung, Entzug (§§ 14a bis 14f EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 14a (`NOR40176408`), § 14b (`NOR40078904`), § 14c (`NOR40263659`), § 14d (`NOR40078906`), § 14e (`NOR40078907`), § 14f (`NOR40078908`).

Wer eine Konzession braucht und wer nicht, rechnet `EisbG/Genehmigung.lean` (§ 14).

* **Antrag:** öffentliches Interesse glaubhaft machen, Finanzierung angeben, Unterlagen beilegen (§ 14a Abs 1 und 2).
* **Gemeinnützigkeit:** Ohne sie darf die Konzession nicht verliehen werden; Gemeinden und Landeshauptmann haben 30 Tage zur Stellungnahme (Abs 3).
* **Verlängerung:** Antrag spätestens sechs Monate vor Ablauf. Ist bis drei Monate vor Ablauf nicht entschieden, gilt die Konzession als um ein Jahr verlängert.
* **Entzug und Erlöschen:** Die Behörde kann nach wiederholter Ermahnung entziehen; die Konzession erlischt von selbst in den in § 14f genannten Fällen.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "EisenbahnG 1957 §…" --gericht Vwgh` und `--gericht Vfgh` sowie `ris.py judikatur "EisbG §…" --gericht Justiz` (der OGH führt das Gesetz als „EisbG“; unter „EisenbahnG 1957“ gibt es dort keine Treffer). Gelesen sind die Rechtssätze, nicht die Entscheidungstexte.
Treffer VwGH/VfGH/OGH: § 14 20/1/2, § 14a 1/0/0, § 14d 3/0/0, §§ 14b, 14c, 14e, 14f 0/0/0.

* **VwGH Ra 2023/03/0207** (ECLI:AT:VWGH:2024:RA2023030207.L01): Die Rechtsprechung zum früheren § 17 Abs 6, wonach bei erfüllten Voraussetzungen ein Rechtsanspruch auf Verlängerung besteht, ist auf § 14d übertragbar (»Diese Rechtsprechung lässt sich auf die Regelung des § 14d EisenbahnG 1957 in der geltenden Fassung, welche sich von der früheren Rechtslage lediglich durch reduzierte Versagungsgründe unterscheidet, übertragen.«). Das ist `stattgeben`.
* **VwGH 89/03/0069** (ECLI:AT:VWGH:1989:1989030069.X02): Für den Verlängerungsantrag gibt es keinen frühesten Zeitpunkt (zum früheren § 17 Abs 6). So rechnet `antragRechtzeitig`.
* **VwGH Ro 2023/03/0036** (ECLI:AT:VWGH:2024:RO2023030036.J03): „öffentliche Verkehrsinteressen“ ist weit zu verstehen; die Wertung ist Eingabe.
* **VwGH 2012/03/0148** (ECLI:AT:VWGH:2012:2012030148.X05): Die ÖBB-Infrastruktur AG braucht für Bau und Betrieb von Haupt- und Nebenbahnen nach § 51 BundesbahnG 1992 keine Konzession. Die Ausnahme für bundeseigene Bahnen (§ 14 Abs 2) greift nach diesem Rechtssatz seit der Ausgliederung der ÖBB nicht mehr. § 51 Bundesbahngesetz gilt am 2. Jänner 2027 unverändert; das Modell bildet diese Ausnahme außerhalb des Eisenbahngesetzes nicht ab.
* **VwGH 2008/03/0004** (ECLI:AT:VWGH:2011:2008030004.X01): Anrainer haben im Konzessionsverfahren keine Parteistellung; ebenso der OGH (8 Ob 515/79) für Grundeigentümer.
* Die Rechtssätze zum früheren Konkurrenzschutz (früher § 18 Abs 2) und zu Seilbahnen betreffen eine andere Fassung.

## Annahmen

* Zeitlich: Gerechnet wird die geltende Fassung. § 9b, § 12 Abs 1a, § 14c, § 15c, § 15j Abs 2, § 17 und § 17c gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar.
* Vor der Novelle BGBl I 38/2004 verliehene Konzessionen für Straßenbahnen und nicht vernetzte Nebenbahnen berechtigen weiterhin zu Verkehrsdiensten (§ 239); eine neue Berechtigung verlangt das Modell dafür nicht.
* „Wiederholte Ermahnung“ heißt mindestens zwei Ermahnungen.
* Die Fristen „sechs Monate vor“ und „drei Monate vor Ablauf“ werden vom Ablaufdatum zurückgerechnet; fällt der Tag auf einen freien Tag, ist die Rechtzeitigkeit zwischen dem vorangehenden Werktag und dem späteren Ende `offen` (wie `SbgKBBG/Bewilligung.lean`).
* Die 30 Tage zur Stellungnahme laufen ab dem Tag, an dem die Gelegenheit gegeben wird; § 33 AVG wird angewendet.
* Die Entscheidung im Verlängerungsverfahren ist mit dem Tag ihrer Erlassung (Zustellung) eingegeben.

## Nicht modelliert

* @nicht-modelliert 10011302/p14a/abs1/satz2: Inhalt des Antrags (Glaubhaftmachung, Finanzierung), ob er gelingt, ist Wertung der Behörde; als Beilage und Angabe nur im Verfahren zu prüfen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a bis 14f EisbG: Antragsunterlagen, Gemeinnützigkeit, Stellungnahme, Erwerb, Verlängerungsfiktion, Entzug, Erlöschen | `eisbg_verlaengerung_fiktion_nur_ohne_entscheidung`, `eisbg_entziehung_braucht_alle_voraussetzungen`

namespace AustrianLawLean.EisbG.Konzession

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgKBBG.Bewilligung (vorherRechtzeitig)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung fristendeAvg33)

/-! ## Antrag und Unterlagen (§ 14a Abs 1 und 2) -/

/-- Die Beilagen zum Konzessionsantrag. -/
inductive Beilage where
  | darstellungBauvorhaben
  | kostenvoranschlag
  | wirtschaftlichkeitsberechnungMitVerkehrsschaetzung
  | bauentwurf
  | bauUndBetriebsprogramm
  /-- Nur bei Hauptbahnen und vernetzten Nebenbahnen: Modalitäten des Zugangs zur Infrastruktur. -/
  | zugangsmodalitaeten
  deriving DecidableEq, Repr

/-- § 14a Abs 2: Was muss beiliegen? Bei Hauptbahnen und vernetzten Nebenbahnen kommen die Zugangsmodalitäten dazu.
    * @key 10011302/p14a/abs2/satz1
    * @key 10011302/p14a/abs2/satz2 -/
def verlangteBeilagen (hauptOderVernetzteBahn : Bool) : List Beilage :=
  [.darstellungBauvorhaben, .kostenvoranschlag, .wirtschaftlichkeitsberechnungMitVerkehrsschaetzung, .bauentwurf, .bauUndBetriebsprogramm] ++
    (if hauptOderVernetzteBahn then [.zugangsmodalitaeten] else [])

/-- § 14a Abs 2: Welche verlangten Beilagen fehlen? -/
def fehlendeBeilagen (hauptOderVernetzteBahn : Bool) (vorhanden : List Beilage) : List Beilage :=
  (verlangteBeilagen hauptOderVernetzteBahn).filter (fun b => !vorhanden.contains b)

/-- § 14a Abs 1 Satz 1: Die Verleihung ist bei der Behörde zu beantragen. Ohne Antrag keine Verleihung.
    * @key 10011302/p14a/abs1/satz1 -/
def verleihungOhneAntragAusgeschlossen (beantragt : Bool) : Wertung := if beantragt then .offen else .nein

example :
    fehlendeBeilagen false (verlangteBeilagen false) = [] ∧ fehlendeBeilagen true (verlangteBeilagen false) = [.zugangsmodalitaeten] ∧
    fehlendeBeilagen false [.bauentwurf, .kostenvoranschlag] = [.darstellungBauvorhaben, .wirtschaftlichkeitsberechnungMitVerkehrsschaetzung, .bauUndBetriebsprogramm] ∧
    verleihungOhneAntragAusgeschlossen false = .nein ∧ verleihungOhneAntragAusgeschlossen true = .offen := by decide

/-! ## Gemeinnützigkeit und Stellungnahme (§ 14a Abs 3) -/

/-- § 14a Abs 3 Satz 1: Gemeinnützigkeit: Öffentliche Interessen stehen nicht entgegen, oder das öffentliche Interesse an Bau und Betrieb überwiegt die entgegenstehenden.
    * @key 10011302/p14a/abs3/satz1 -/
def gemeinnuetzig (interessenStehenEntgegen interesseUeberwiegt : Wertung) : Wertung :=
  oder interessenStehenEntgegen.nicht interesseUeberwiegt

/-- § 14a Abs 3 Satz 1: „darf nur verliehen werden“: Ohne Gemeinnützigkeit ist die Verleihung ausgeschlossen; mit ihr ist sie damit noch nicht entschieden. -/
def verleihungNachInteressen (g : Wertung) : Wertung := if g = .nein then .nein else .offen

/-- **Gemeinnützigkeit:** Stehen Interessen entgegen und überwiegt das Bahninteresse nicht, ist die Verleihung ausgeschlossen. -/
theorem eisbg_ohne_gemeinnuetzigkeit_keine_konzession :
    verleihungNachInteressen (gemeinnuetzig .ja .nein) = .nein ∧ verleihungNachInteressen (gemeinnuetzig .ja .ja) = .offen ∧
    gemeinnuetzig .nein .nein = .ja ∧ gemeinnuetzig .ja .offen = .offen ∧ gemeinnuetzig .offen .nein = .offen ∧
    verleihungNachInteressen (gemeinnuetzig .offen .nein) = .offen := by decide

/-- Wem Gelegenheit zur Stellungnahme zu geben ist. -/
inductive Anzuhoerende where
  | landeshauptmann
  | oertlichBeruehrteGemeinden
  deriving DecidableEq, Repr

/-- § 14a Abs 3 Satz 2: Dem Landeshauptmann (wenn er nicht selbst zuständig ist) und den örtlich berührten Gemeinden.
    * @key 10011302/p14a/abs3/satz2 -/
def anzuhoeren (landeshauptmannSelbstZustaendig : Bool) : List Anzuhoerende :=
  (if landeshauptmannSelbstZustaendig then [] else [.landeshauptmann]) ++ [.oertlichBeruehrteGemeinden]

/-- § 14a Abs 3 Satz 2: Liegt die Stellungnahme am Tag `am` innerhalb der 30 Tage ab dem Tag `gelegenheit`? Vor diesem Tag `offen`. Ende nach § 33 AVG. -/
def stellungnahmeInnerhalb (gelegenheit am : Datum) : Wertung :=
  if Datum.lt am gelegenheit then .offen
  else .ofBool (Datum.le am (fristendeAvg33 (gelegenheit.plusTage 30)))

example :
    anzuhoeren false = [.landeshauptmann, .oertlichBeruehrteGemeinden] ∧ anzuhoeren true = [.oertlichBeruehrteGemeinden] ∧
    stellungnahmeInnerhalb ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .ja ∧ stellungnahmeInnerhalb ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧
    stellungnahmeInnerhalb ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ stellungnahmeInnerhalb ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel

/-! ## Dauer und Betriebseröffnung (§ 14b) -/

/-- § 14b Satz 1 und 3: Mängel des Konzessionsbescheids: Die Konzession ist für eine bestimmte Zeit zu verleihen, und eine Betriebseröffnungsfrist ist festzusetzen.
    * @key 10011302/p14b/t1/satz1
    * @key 10011302/p14b/t1/satz3 -/
def inhaltsmaengel (befristet betriebseroeffnungsfristFestgesetzt : Bool) : Nat :=
  (if befristet then 0 else 1) + (if betriebseroeffnungsfristFestgesetzt then 0 else 1)

/-- § 14b Satz 2: Die Konzessionszeit läuft ab dem Tag der Betriebseröffnung der ersten Teilstrecke. Vor der Eröffnung läuft sie nicht.
    * @key 10011302/p14b/t1/satz2 -/
def zeitLaeuft (ersteTeilstreckeEroeffnet : Option Datum) (heute : Datum) : Bool :=
  match ersteTeilstreckeEroeffnet with
  | none => false
  | some d => Datum.le d heute

example :
    inhaltsmaengel true true = 0 ∧ inhaltsmaengel false true = 1 ∧ inhaltsmaengel true false = 1 ∧ inhaltsmaengel false false = 2 ∧
    zeitLaeuft none ⟨2027, 1, 2⟩ = false ∧ zeitLaeuft (some ⟨2027, 1, 2⟩) ⟨2027, 1, 2⟩ = true ∧ zeitLaeuft (some ⟨2027, 1, 3⟩) ⟨2027, 1, 2⟩ = false := by decide

/-! ## Erwerb (§ 14c) -/

/-- Was dem Erwerber zusteht. -/
inductive Erwerbsanspruch where
  /-- Abs 1: neue Konzession für die restliche Dauer der ursprünglichen. -/
  | restdauer
  /-- Abs 2: Konzession für eine neu bemessene Zeit. -/
  | neuBemesseneZeit
  /-- § 14c gibt keinen Anspruch. -/
  | keinAnspruchNach14c
  deriving DecidableEq, Repr

/-- § 14c: Wer eine öffentliche Eisenbahn erwirbt, bekommt auf Antrag eine Konzession. `vorgaengerBrauchteKeine`: Der bisherige Eigentümer brauchte wegen § 14 Abs 2 oder anderer Bundesgesetze keine.
    * @key 10011302/p14c/abs1
    * @key 10011302/p14c/abs2 -/
def erwerbsanspruch (oeffentlicheBahn antrag vorgaengerBrauchteKeine : Bool) : Erwerbsanspruch :=
  if oeffentlicheBahn && antrag then
    (if vorgaengerBrauchteKeine then .neuBemesseneZeit else .restdauer)
  else .keinAnspruchNach14c

example :
    erwerbsanspruch true true false = .restdauer ∧ erwerbsanspruch true true true = .neuBemesseneZeit ∧
    erwerbsanspruch true false false = .keinAnspruchNach14c ∧ erwerbsanspruch false true true = .keinAnspruchNach14c := by decide

/-! ## Verlängerung (§ 14d) -/

/-- Stand des Verlängerungsverfahrens. -/
inductive Verlaengerung where
  /-- Der Antrag kam zu spät (§ 14d gibt keinen Anspruch und keine Fiktion). -/
  | verspaetet
  /-- Über den rechtzeitigen Antrag ist rechtzeitig entschieden worden. -/
  | entschieden
  /-- Rechtzeitiger Antrag, die drei Monate vor Ablauf sind noch nicht erreicht. -/
  | laeuft
  /-- Die Konzession gilt als um ein Jahr verlängert, bis `neuesEnde`. Ob eine später ergehende Entscheidung über den Antrag daran etwas ändert, sagt § 14d nicht. -/
  | fingiertBis (neuesEnde : Datum)
  /-- Rechtzeitigkeit nicht sicher oder Angaben widersprüchlich. -/
  | offen
  deriving DecidableEq, Repr

/-- § 14d Satz 1: Ist der Verlängerungsantrag rechtzeitig (spätestens sechs Monate vor Ablauf der Konzessionsdauer)? -/
def antragRechtzeitig (ablauf antrag : Datum) : Wertung := vorherRechtzeitig ablauf 6 antrag

/-- § 14d: Wie steht das Verfahren am Tag `heute`? `entschieden` ist der Tag der Erlassung der Entscheidung, sofern ergangen.
    * @key 10011302/p14d/t1/satz2 -/
def verlaengerungsstand (ablauf antrag : Datum) (entschieden : Option Datum) (heute : Datum) : Verlaengerung :=
  if Datum.lt heute antrag then .offen else
  match antragRechtzeitig ablauf antrag with
  | .nein => .verspaetet
  | .offen => .offen
  | .ja =>
    match entschieden with
    | some e =>
      if Datum.lt heute e || Datum.lt e antrag then .offen else
      match vorherRechtzeitig ablauf 3 e with
      | .ja => .entschieden
      | .nein => .fingiertBis (ablauf.plusJahre 1)
      | .offen => .offen
    | none =>
      match vorherRechtzeitig ablauf 3 heute with
      | .ja => .laeuft
      | .nein => .fingiertBis (ablauf.plusJahre 1)
      | .offen => .offen

/-- § 14d Satz 1: Besteht ein Anspruch auf Verlängerung? Dem rechtzeitigen Antrag ist stattzugeben, insoweit nicht öffentliche Verkehrsinteressen entgegenstehen. Stehen sie nur einem Teil der beantragten Dauer entgegen, ist für jeden Teil getrennt zu fragen. Bei verspätetem Antrag gibt § 14d keinen Anspruch (`nein`).
    * @key 10011302/p14d/t1/satz1 -/
def stattgeben (rechtzeitig oeffentlicheVerkehrsinteressenEntgegen : Wertung) : Wertung :=
  und rechtzeitig oeffentlicheVerkehrsinteressenEntgegen.nicht

/-- **Verlängerungsfiktion:** Sie setzt einen rechtzeitigen Antrag voraus, und es darf nicht bis drei Monate vor Ablauf entschieden worden sein. -/
theorem eisbg_verlaengerung_fiktion_nur_ohne_entscheidung :
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ none ⟨2028, 9, 29⟩ = .laeuft ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ none ⟨2028, 10, 2⟩ = .fingiertBis ⟨2029, 12, 29⟩ ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ (some ⟨2028, 9, 29⟩) ⟨2028, 11, 1⟩ = .entschieden ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ (some ⟨2028, 10, 2⟩) ⟨2028, 11, 1⟩ = .fingiertBis ⟨2029, 12, 29⟩ ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 7, 3⟩ none ⟨2028, 11, 1⟩ = .verspaetet ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ none ⟨2028, 6, 28⟩ = .offen ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ (some ⟨2028, 12, 1⟩) ⟨2028, 11, 1⟩ = .offen ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ (some ⟨2028, 6, 28⟩) ⟨2028, 11, 1⟩ = .offen ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ none ⟨2028, 6, 29⟩ = .laeuft ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ (some ⟨2028, 9, 29⟩) ⟨2028, 9, 29⟩ = .entschieden ∧
    verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ (some ⟨2028, 6, 29⟩) ⟨2028, 11, 1⟩ = .entschieden ∧
    stattgeben .ja .nein = .ja ∧ stattgeben .ja .ja = .nein ∧ stattgeben .ja .offen = .offen ∧ stattgeben .nein .nein = .nein ∧ stattgeben .offen .nein = .offen := by decide +kernel

/-! ## Entzug und Erlöschen (§§ 14e, 14f) -/

/-- § 14e: Darf die Behörde entziehen? Alle Voraussetzungen zugleich: wiederholte Ermahnung, das Verhalten lässt keine ordnungsgemäße Betriebsführung mehr zu, und dadurch ist die Verkehrssicherheit wesentlich beeinträchtigt.
    * @key 10011302/p14e/t1/satz1 -/
def entziehungZulaessig (ermahnungen : Nat) (keineOrdnungsgemaesseFuehrung sicherheitWesentlichBeeintraechtigt : Wertung) : Wertung :=
  und (.ofBool (2 ≤ ermahnungen)) (und keineOrdnungsgemaesseFuehrung sicherheitWesentlichBeeintraechtigt)

/-- § 14e: „Die Behörde kann“: Rechtmäßig entzogen ist die Konzession erst, wenn die Voraussetzungen erfüllt sind **und** die Behörde entschieden hat. Ein Bescheid ohne die Voraussetzungen ist rechtswidrig (`nein`); er wirkt trotzdem, solange er nicht aufgehoben ist. -/
def rechtmaessigEntzogen (zulaessig : Wertung) (behoerdeEntzieht : Bool) : Wertung := und zulaessig (.ofBool behoerdeEntzieht)

/-- **Entzug:** Eine Ermahnung genügt nicht, und ohne Bescheid bleibt die Konzession bestehen. -/
theorem eisbg_entziehung_braucht_alle_voraussetzungen :
    entziehungZulaessig 2 .ja .ja = .ja ∧ entziehungZulaessig 1 .ja .ja = .nein ∧ entziehungZulaessig 2 .nein .ja = .nein ∧
    entziehungZulaessig 2 .ja .nein = .nein ∧ entziehungZulaessig 2 .offen .ja = .offen ∧
    rechtmaessigEntzogen (entziehungZulaessig 3 .ja .ja) false = .nein ∧ rechtmaessigEntzogen (entziehungZulaessig 3 .ja .ja) true = .ja ∧
    rechtmaessigEntzogen (entziehungZulaessig 1 .ja .ja) true = .nein := by decide

/-- Ein Grund des Erlöschens (§ 14f). -/
inductive Erloeschensgrund where
  /-- Z 1: Zeitablauf. -/
  | zeitablauf
  /-- Z 2: Die in der Konzession festgesetzte Betriebseröffnungsfrist wurde nicht eingehalten. -/
  | betriebseroeffnungsfristVersaeumt
  /-- Z 2: Die Behörde erklärt die Konzession wegen dauernder Einstellung für erloschen (§ 28 Abs 6). Wird nur ein Streckenteil eingestellt, erlischt sie nur insoweit; hier ist die ganze Bahn gemeint. -/
  | erklaerungDauerndeEinstellung
  /-- Z 2: Entziehung der Konzession. -/
  | entziehung
  /-- Z 3: Tod oder sonstiges Erlöschen der Rechtspersönlichkeit des Inhabers. -/
  | tod
  deriving DecidableEq, Repr

/-- § 14f: Die Konzession erlischt, sobald ein Grund eingetreten ist. Die drei Fälle der Z 2 stehen nebeneinander.
    * @key 10011302/p14f/t1/satz1
    * @key 10011302/p14f/z1
    * @key 10011302/p14f/z2
    * @key 10011302/p14f/z3 -/
def erloschen (eingetreten : List Erloeschensgrund) : Bool := !eingetreten.isEmpty

example :
    erloschen [] = false ∧ erloschen [.zeitablauf] = true ∧ erloschen [.betriebseroeffnungsfristVersaeumt] = true ∧
    erloschen [.erklaerungDauerndeEinstellung] = true ∧ erloschen [.entziehung, .tod] = true := by decide

end AustrianLawLean.EisbG.Konzession
