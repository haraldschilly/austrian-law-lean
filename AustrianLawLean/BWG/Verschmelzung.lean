import AustrianLawLean.BWG.Transaktionen

/-!
# Verschmelzungen und Spaltungen von Kreditinstituten (§§ 20k bis 20p BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 20k (`NOR40281395`), § 20l (`NOR40281396`), § 20m (`NOR40281397`), § 20n (`NOR40281398`), § 20o (`NOR40281399`),
§ 20p (`NOR40281400`).

Zitate:
* **§ 20m Abs 8:** „Bevor die FMA oder die sonstige gemäß § 20l zuständige Behörde eine bewilligende oder befürwortende
  Stellungnahme abgegeben hat, hat der Abschluss des geplanten Vorgangs zu unterbleiben.“
* **§ 20m Abs 7:** „Die FMA hat von der Durchführung einer Beurteilung des geplanten Vorgangs gemäß § 20n Abs. 1 abzusehen, wenn für
  den geplanten Vorgang eine Konzession gemäß § 4 oder § 7b erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** seit 30. Oktober 2026 (BGBl. I Nr. 93/2026). Auf vorher gestellte Anträge nach § 21 Abs 1 Z 1, 6 und 7 bleibt
das alte Recht anwendbar (§ 107 Abs 123, siehe `BWG/Bewilligungen`).

## Rechtsprechung

Zu den neuen Bestimmungen ist keine Entscheidung übernommen.

## Spannungen

**Reine Wortlautfragen:**
* § 20m Abs 2 verneint die Genehmigung, wenn § 20n Abs 1 Z 1 bis 4 „nicht erfüllt“ oder Z 5 „erfüllt“ ist; Abs 2 Satz 1 hat „diese“
  ohne „Kriterien“. Das Modell liest die Kriterien.
* § 20m Abs 1 spricht vom „interessierten Erwerber“, obwohl es keinen Erwerber gibt.
* § 20m Abs 7 schließt die Beurteilung aus, wenn eine Konzession nötig ist, Abs 8 verbietet den Abschluss vor der
  Stellungnahme; was dann gilt, sagt der Text nicht. Das Modell sagt `offen`.

## Befunde

Eine Verschmelzung oder Spaltung darf erst abgeschlossen werden, wenn die Behörde zugestimmt hat; Schweigen gilt nur zwischen
Unternehmen derselben Gruppe oder desselben Verbunds als Zustimmung.

**Annahmen:** Die bare Zuzahlung wird mit dem Nennwert (sonst dem rechnerischen Wert) verglichen. Sieht anderes nationales
Recht eine abweichende Grenze vor, ist die Zulässigkeit `offen`. „Nach Annahme des Plans“: am Tag der Annahme `offen`.

## Nicht modelliert

* @nicht-modelliert p20k/t1/satz1: Vorbehalt der Verordnung (EG) Nr. 139/2004 und der Richtlinie (EU) 2017/1132.
* @nicht-modelliert p20m/abs1/satz2: Nichtanwendung des § 13 Abs 3 letzter Satz AVG.
* @nicht-modelliert p20m/abs2/satz2: Versendung des Bescheids binnen zwei Arbeitstagen (wie `Beteiligung.untersagungVersendetRechtzeitig`).
* @nicht-modelliert p20m/abs2/satz3: Abschlusstermin im Bescheid (wie § 20a Abs 2).
* @nicht-modelliert p20m/abs3/satz1, p20m/abs3/satz2: Anforderung weiterer Informationen im Ermessen, Inhalt der Anforderung.
* @nicht-modelliert p20m/abs6/satz1, p20m/abs6/satz3: Übermittlung an Gericht und Behörden.
* @nicht-modelliert p20n/abs1/s1: Überwachung des Plans durch die FMA.
* @nicht-modelliert p20n/abs2/satz1: Konsultation der Geldwäsche-Stelle.
* @nicht-modelliert p20n/abs3: Verbot, auf Marktbedürfnisse abzustellen (wie `Beteiligung.zulaessigeErwaegung`).
* @nicht-modelliert p20n/abs4/satz1, p20n/abs4/satz2, p20n/abs4/satz3: Verordnungsermächtigung der FMA.
* @nicht-modelliert p20o/abs1/satz1, p20o/abs1/z1, p20o/abs1/z2, p20o/abs1/z3, p20o/abs2/satz1, p20o/abs2/satz2: reine Zusammenarbeit der Aufsichtsbehörden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20k bis 20p BWG: Verschmelzung und Spaltung, Barzuzahlung, Anzeige, Bewilligung, Frist in der Gruppe | `bwg_zuzahlung`, `bwg_bewilligung_verschmelzung`, `bwg_anzeige_grenze`

namespace AustrianLawLean.BWG.Verschmelzung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Beurteilungsverfahren
open AustrianLawLean.BWG.Beteiligung
open AustrianLawLean.BWG.Geltungsausnahme

/-- Die Vorgänge nach § 20k Z 1 (Verschmelzung) und Z 2 (Spaltung). -/
inductive Vorgang where
  /-- Z 1 lit a: Aufnahme gegen Anteile an die Gesellschafter. -/
  | aufnahme
  /-- Z 1 lit b: Aufnahme ohne neue Anteile (eine Person hält alles oder gleiche Verhältnisse). -/
  | aufnahmeOhneNeueAnteile
  /-- Z 1 lit c: Neugründung. -/
  | verschmelzungDurchNeugruendung
  /-- Z 1 lit d: auf die Alleingesellschafterin. -/
  | aufDieMutter
  /-- Z 2 lit a: Aufspaltung auf bestehende Gesellschaften. -/
  | aufspaltung
  /-- Z 2 lit b: Aufspaltung auf neu gegründete. -/
  | aufspaltungNeugruendung
  /-- Z 2 lit c: Kombination von a und b. -/
  | aufspaltungKombiniert
  /-- Z 2 lit d: Abspaltung mit Anteilen an die Gesellschafter. -/
  | abspaltung
  /-- Z 2 lit e: Ausgliederung mit Anteilen an die gespaltene Gesellschaft. -/
  | ausgliederung
  deriving DecidableEq, Repr

/-- Ist es eine Spaltung? -/
def istSpaltung : Vorgang → Bool
  | .aufnahme => false
  | .aufnahmeOhneNeueAnteile => false
  | .verschmelzungDurchNeugruendung => false
  | .aufDieMutter => false
  | .aufspaltung => true
  | .aufspaltungNeugruendung => true
  | .aufspaltungKombiniert => true
  | .abspaltung => true
  | .ausgliederung => true

/-- Nennt die Begriffsbestimmung eine bare Zuzahlung? -/
def kenntZuzahlung : Vorgang → Bool
  | .aufnahme => true
  | .aufnahmeOhneNeueAnteile => false
  | .verschmelzungDurchNeugruendung => true
  | .aufDieMutter => false
  | .aufspaltung => true
  | .aufspaltungNeugruendung => true
  | .aufspaltungKombiniert => true
  | .abspaltung => true
  | .ausgliederung => false

/-- § 20k Z 1 und 2: Bleibt die Barzuzahlung im Rahmen? Höchstens 10 vH des Nenn- oder rechnerischen Werts; eine abweichende
    nationale Vorgabe und Zuzahlungen bei Vorgängen ohne Zuzahlung sind `offen`. * @key p20k/t1/satz2
    * @key p20k/z1/satz1
    * @key p20k/z1/lita
    * @key p20k/z1/litb
    * @key p20k/z1/litc
    * @key p20k/z1/litd
    * @key p20k/z2/satz1
    * @key p20k/z2/lita
    * @key p20k/z2/litb
    * @key p20k/z2/litc
    * @key p20k/z2/litd
    * @key p20k/z2/lite -/
def zuzahlungZulaessig (v : Vorgang) (zuzahlung anteilswert : Nat) (abweichendeNationaleVorgabe : Bool) : Wertung :=
  if zuzahlung = 0 then .ja
  else if !kenntZuzahlung v then .offen
  else if abweichendeNationaleVorgabe then .offen
  else Wertung.ofBool (decide (0 < anteilswert ∧ zuzahlung * 10 ≤ anteilswert))

/-- § 20l Satz 1: Wurde rechtzeitig angezeigt? Nach Annahme des Plans und vor Abschluss. * @key p20l/t1/satz1 -/
def anzeigeZeitpunktRichtig (planAngenommen angezeigt abschluss : Datum) : Wertung :=
  if Datum.lt abschluss planAngenommen then .offen
  else if Datum.lt angezeigt planAngenommen then .offen
  else if angezeigt = planAngenommen then .offen
  else Wertung.ofBool (Datum.lt angezeigt abschluss)

/-- § 20l Satz 2: Wer ist bei einer Spaltung zuständig? Die Behörde des Unternehmens, das den Vorgang durchführt; sonst die des
    hervorgehenden Unternehmens. `true` heißt: die FMA ist zuständig. * @key p20l/t1/satz2 -/
def fmaZustaendig (v : Vorgang) (fmaBeaufsichtigtDurchfuehrendes fmaBeaufsichtigtHervorgehendes : Bool) : Bool :=
  if istSpaltung v then fmaBeaufsichtigtDurchfuehrendes else fmaBeaufsichtigtHervorgehendes

/-- § 20m Abs 1 Satz 1: Bestätigung binnen zehn Arbeitstagen. * @key p20m/abs1/satz1 -/
def bestaetigungVorgang (k : Kalender) (vollstaendig bestaetigt : Datum) : Wertung :=
  innerhalbArbeitstage k vollstaendig 10 bestaetigt

/-- § 20m Abs 7: Muss die FMA von der Beurteilung absehen? Wenn eine Konzession nach § 4 oder § 7b nötig ist.
    * @key p20m/abs7 -/
def beurteilungEntfaellt (konzession4Noetig konzession7bNoetig : Bool) : Bool := konzession4Noetig || konzession7bNoetig

/-- § 20m Abs 4 Satz 5: Darf die FMA von der Beurteilung absehen? Nur bei einer Verschmelzung in Gruppe oder Verbund.
    * @key p20m/abs4/satz5 -/
def absehenBeiVerschmelzung (v : Vorgang) (nurGruppeOderVerbund : Bool) : Bool := !istSpaltung v && nurGruppeOderVerbund

/-- § 20n Abs 1: Die Kriterien. Z 1 bis 4 müssen erfüllt sein, Z 5 (Geldwäsche-Verdacht) darf nicht erfüllt sein.
    * @key p20n/abs1/satz1
    * @key p20n/abs1/z1
    * @key p20n/abs1/z2
    * @key p20n/abs1/z3
    * @key p20n/abs1/z4
    * @key p20n/abs1/z5
    * @key p20n/abs2/satz2 -/
def untersagungsgrundVorgang (ansehen solidez aufsichtsanforderungen planRealistisch : Wertung) (geldwaescheVerdacht : Wertung)
    (unvollstaendigTrotzAnforderung : Bool) : Wertung :=
  [ansehen.nicht, solidez.nicht, aufsichtsanforderungen.nicht, planRealistisch.nicht, geldwaescheVerdacht].foldl Wertung.oder
    (Wertung.ofBool unvollstaendigTrotzAnforderung)

/-- Was die FMA zu tun hat. -/
inductive Bescheid where
  /-- Untersagen. -/
  | untersagen
  /-- Bewilligen. -/
  | bewilligen
  /-- Nicht zu entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 20m Abs 2 Satz 1: Besteht kein Untersagungsgrund, muss die FMA bewilligen. * @key p20m/abs2/satz1 -/
def bescheidVorgang (grund : Wertung) : Bescheid :=
  match grund with
  | .ja => .untersagen
  | .nein => .bewilligen
  | .offen => .offen

/-- § 20m Abs 4 und 5: Gibt es einen 60-Arbeitstage-Zeitraum? Nur wenn nur Unternehmen derselben Gruppe oder desselben
    Verbunds unter konsolidierter Aufsicht beteiligt sind. * @key p20m/abs4/satz1
    * @key p20m/abs4/satz2
    * @key p20m/abs4/satz3
    * @key p20m/abs4/satz4
    * @key p20m/abs5/satz1
    * @key p20m/abs5/z1
    * @key p20m/abs5/z2 -/
def gruppenErgebnis (k : Kalender) (nurGruppeOderVerbund : Bool) (bestaetigt : Option Datum) (drittlandBezug fiuAustauschNoetig
    erstreckt : Bool) (a : Option Anforderung) (u : Option Untersagung) (heute : Datum) : Option Ergebnis :=
  if !nurGruppeOderVerbund then none
  else some (ergebnis k bestaetigt .keines (hemmungsHoechstdauer (drittlandBezug || fiuAustauschNoetig) erstreckt) a u heute)

/-- § 20m Abs 8: Darf der Vorgang abgeschlossen werden? Mit bewilligender Stellungnahme ja; sonst nur, wenn in Gruppe oder
    Verbund der Zeitraum ohne Untersagung vorbei ist (Fiktion). Ist eine Konzession nötig (Abs 7), gibt es keine Beurteilung und
    damit keine Stellungnahme: `offen`. Für die Sonderstellungen des § 3 ist das Ergebnis `offen` (die Frage nach dem Abschluss
    stellt sich dort nicht nach diesen Bestimmungen). * @key p20m/abs8/satz1
    * @key p20m/abs8/satz2 -/
def abschlussZulaessig (s : Sonderstellung) (bewilligt nurGruppeOderVerbund konzessionNoetig : Bool)
    (ergebnisInGruppe : Option Ergebnis) : Wertung :=
  if s != .keine then .offen
  else if bewilligt then .ja
  else if konzessionNoetig then .offen
  else if !nurGruppeOderVerbund then .nein
  else match ergebnisInGruppe with
    | none => .offen
    | some .genehmigt => .ja
    | some .laeuft => .nein
    | some .untersagt => .nein
    | some .offen => .offen

/-- § 20m Abs 6 Satz 2: Eintragung im Firmenbuch nur mit rechtskräftigem Bescheid in Urschrift oder beglaubigter Abschrift.
    * @key p20m/abs6/satz2 -/
def firmenbuchEintragbar (rechtskraeftig urschriftOderBeglaubigteAbschrift : Bool) : Bool :=
  rechtskraeftig && urschriftOderBeglaubigteAbschrift

/-- § 20p: Muss die FMA Maßnahmen ergreifen? Soweit sie zuständig ist, bei fehlender Anzeige oder Abschluss ohne vorherige
    Genehmigung. * @key p20p/t1 -/
def massnahmenVorgang (s : Sonderstellung) (fmaZustaendigkeit ohneAnzeige ohneGenehmigungAbgeschlossen : Bool) : Wertung :=
  unter s (Wertung.ofBool (fmaZustaendigkeit && (ohneAnzeige || ohneGenehmigungAbgeschlossen)))

/-! ## Beispiele -/

/-- **Zuzahlung:** höchstens 10 vH; ohne Zuzahlungsregel oder mit abweichendem Recht `offen`. -/
theorem bwg_zuzahlung :
    zuzahlungZulaessig .aufnahme 10 100 false = .ja ∧ zuzahlungZulaessig .aufnahme 11 100 false = .nein ∧
    zuzahlungZulaessig .aufnahme 11 100 true = .offen ∧ zuzahlungZulaessig .aufspaltung 10 100 false = .ja ∧
    zuzahlungZulaessig .aufDieMutter 1 100 false = .offen ∧ zuzahlungZulaessig .aufnahmeOhneNeueAnteile 1 100 false = .offen ∧
    zuzahlungZulaessig .ausgliederung 1 100 false = .offen ∧ zuzahlungZulaessig .ausgliederung 0 100 false = .ja ∧
    zuzahlungZulaessig .abspaltung 1 0 false = .nein ∧
    [Vorgang.aufnahme, .aufnahmeOhneNeueAnteile, .verschmelzungDurchNeugruendung, .aufDieMutter].any istSpaltung = false ∧
    [Vorgang.aufspaltung, .aufspaltungNeugruendung, .aufspaltungKombiniert, .abspaltung, .ausgliederung].all istSpaltung = true ∧
    [Vorgang.aufnahme, .verschmelzungDurchNeugruendung, .aufspaltung, .aufspaltungNeugruendung, .aufspaltungKombiniert,
      .abspaltung].all kenntZuzahlung = true ∧
    [Vorgang.aufnahmeOhneNeueAnteile, .aufDieMutter, .ausgliederung].any kenntZuzahlung = false := by
  decide +kernel

/-- **Bewilligung und Abschluss:** Kein Abschluss ohne Bewilligung; in der Gruppe wirkt das Schweigen, außerhalb nicht;
    Maßnahmen nur bei Zuständigkeit. -/
theorem bwg_bewilligung_verschmelzung :
    let k : Kalender := ⟨[], []⟩
    let b : Datum := ⟨2027, 3, 1⟩
    gruppenErgebnis k false (some b) false false false none none ⟨2028, 1, 1⟩ = none ∧
    gruppenErgebnis k true (some b) false false false none none ⟨2027, 5, 25⟩ = some .genehmigt ∧
    gruppenErgebnis k true (some b) true false true (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) none ⟨2027, 7, 5⟩ = some .laeuft ∧
    gruppenErgebnis k true (some b) false true true (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) none ⟨2027, 7, 6⟩ = some .genehmigt ∧
    gruppenErgebnis k true (some b) false false true (some ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩) none ⟨2027, 6, 22⟩ = some .genehmigt ∧
    abschlussZulaessig .keine true false false none = .ja ∧ abschlussZulaessig .keine false false false (some .genehmigt) = .nein ∧
    abschlussZulaessig .keine false true false (some .genehmigt) = .ja ∧ abschlussZulaessig .keine false true false (some .laeuft) = .nein ∧
    abschlussZulaessig .keine false true false (some .untersagt) = .nein ∧
    abschlussZulaessig .keine false true false (some .offen) = .offen ∧ abschlussZulaessig .keine false true false none = .offen ∧
    abschlussZulaessig .keine false false true none = .offen ∧ abschlussZulaessig .keine false true true (some .genehmigt) = .offen ∧
    abschlussZulaessig .foerderKreditinstitut true false false none = .offen ∧
    firmenbuchEintragbar true true = true ∧ firmenbuchEintragbar false true = false ∧ firmenbuchEintragbar true false = false ∧
    massnahmenVorgang .keine true true false = .ja ∧ massnahmenVorgang .keine true false true = .ja ∧
    massnahmenVorgang .keine true false false = .nein ∧ massnahmenVorgang .keine false true true = .nein ∧
    massnahmenVorgang .foerderKreditinstitut true true true = .nein := by
  decide +kernel

/-- **Anzeige, Zuständigkeit und Beurteilung:** nach Planannahme und vor Abschluss; bei Spaltungen zählt das durchführende
    Unternehmen; ein nicht erfülltes Kriterium Z 1 bis 4 oder ein Verdacht untersagt. -/
theorem bwg_anzeige_verschmelzung :
    anzeigeZeitpunktRichtig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .ja ∧
    anzeigeZeitpunktRichtig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen ∧
    anzeigeZeitpunktRichtig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 4, 1⟩ = .offen ∧
    anzeigeZeitpunktRichtig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧
    anzeigeZeitpunktRichtig ⟨2027, 5, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .offen ∧
    fmaZustaendig .aufspaltung true false = true ∧ fmaZustaendig .aufspaltung false true = false ∧
    fmaZustaendig .aufnahme false true = true ∧ fmaZustaendig .aufnahme true false = false ∧
    bestaetigungVorgang ⟨[], []⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    bestaetigungVorgang ⟨[], []⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    beurteilungEntfaellt true false = true ∧ beurteilungEntfaellt false true = true ∧ beurteilungEntfaellt false false = false ∧
    absehenBeiVerschmelzung .aufnahme true = true ∧ absehenBeiVerschmelzung .aufspaltung true = false ∧
    absehenBeiVerschmelzung .aufnahme false = false ∧
    untersagungsgrundVorgang .ja .ja .ja .ja .nein false = .nein ∧ untersagungsgrundVorgang .nein .ja .ja .ja .nein false = .ja ∧
    untersagungsgrundVorgang .ja .nein .ja .ja .nein false = .ja ∧ untersagungsgrundVorgang .ja .ja .nein .ja .nein false = .ja ∧
    untersagungsgrundVorgang .ja .ja .ja .nein .nein false = .ja ∧ untersagungsgrundVorgang .ja .ja .ja .ja .ja false = .ja ∧
    untersagungsgrundVorgang .ja .ja .ja .ja .nein true = .ja ∧ untersagungsgrundVorgang .offen .ja .ja .ja .nein false = .offen ∧
    bescheidVorgang .ja = .untersagen ∧ bescheidVorgang .nein = .bewilligen ∧ bescheidVorgang .offen = .offen := by
  decide +kernel

/-- **Anzeigezeit genau:** Ist der Vorgang am Tag der Planannahme abgeschlossen, ist eine spätere Anzeige verspätet. -/
theorem bwg_anzeige_grenze :
    anzeigeZeitpunktRichtig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.BWG.Verschmelzung
