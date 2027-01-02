import AustrianLawLean.BWG.Beurteilungsverfahren
import AustrianLawLean.BWG.Geltungsausnahme
import AustrianLawLean.Grundlagen.Datum

/-!
# Qualifizierte Beteiligungen an Kreditinstituten (§§ 20 bis 20b BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 20 (`NOR40281347`), § 20a (`NOR40281348`), § 20b (`NOR40281349`).

Zitate:
* **§ 20 Abs 1:** „… hat dies der FMA zuvor schriftlich unter Angabe des Umfangs der geplanten Beteiligung zusammen mit den
  Informationen gemäß § 20b Abs. 3 anzuzeigen. Die Anzeigepflicht gilt auch für gemeinsam handelnde Personen, die zusammengenommen
  eine qualifizierte Beteiligung erwerben oder erreichen würden.“
* **§ 20 Abs 4:** „Die Stimmrechte für jene Aktien oder sonstigen Anteile, die von den betreffenden Aktionären oder sonstigen
  Gesellschaftern gehalten werden, ruhen“
* **§ 20a Abs 3:** „Die FMA kann erforderlichenfalls bis spätestens zum 50. Arbeitstag des Beurteilungszeitraums (Abs. 2) schriftlich
  weitere Informationen anfordern“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen (nicht Fassung): Verordnung (EU) Nr. 575/2013, Art. 4 Abs. 1 Nr. 36 (CELLAR, 2. Jänner 2027): ‚qualifizierte
Beteiligung‘ ist das direkte oder indirekte Halten von mindestens 10 % des Kapitals oder der Stimmrechte oder eine andere
Möglichkeit, maßgeblichen Einfluss auf die Geschäftsführung auszuüben; Richtlinie 2013/36/EU, Art. 22 Abs. 1 (gleicher Aufbau
wie § 20 Abs 1).

**Zeitliche Geltung:** Diese Fassung seit 30. Oktober 2026 (BGBl. I Nr. 93/2026). § 107 Abs 123 nennt für §§ 20 und 20a
(außer §§ 20a Abs 1 und 8, 20b Abs 1 Z 5 und Abs 5) kein Übergangsrecht für schon laufende Anzeigen.

## Rechtsprechung

Alle zur Fassung BGBl. I Nr. 22/2009 oder früher ergangen.

* VwGH Ra 2015/02/0082 (ECLI:AT:VWGH:2015:RA2015020082.L01), 29.5.2015: »§ 20 BWG 1993 sieht eine Anzeigepflicht sowohl für den
  beabsichtigten direkten als auch für den beabsichtigten indirekten Erwerb vor.« Das Modell führt den Weg (direkt oder indirekt) nicht
  als Eingang; die Anteile der `Lage` sind die direkt und indirekt gehaltenen zusammen.
* VwGH Ra 2015/02/0159 (ECLI:AT:VWGH:2015:RA2015020159.L01), 11.9.2015: »Liegt ein Beschluss gemäß § 20 Abs. 2 BWG 1993 vor, ist er
  unabhängig von einem allenfalls davor gefassten Beschluss anzuzeigen.«
* VwGH Ra 2015/02/0085 (ECLI:AT:VWGH:2015:RA2015020085.L01), 29.5.2015: Dem Geschäftsführer einer erwerbenden Gesellschaft ist die
  Kenntnis der klar geregelten Anzeigepflichten und die Kontrolle eines beauftragten Dritten zuzumuten (Verschulden; Strafen sind hier nicht
  modelliert).
* VwGH 2012/17/0585 (ECLI:AT:VWGH:2013:2012170585.X01), 29.11.2013: § 70 Abs 4 BWG kann bei Wegfall der Konzessionsvoraussetzungen auch
  neben § 20 Abs 4 angewendet werden.
* VwGH 2011/17/0257 (ECLI:AT:VWGH:2013:2011170257.X01), 25.6.2013, zu § 20b Abs 1 Z 3: Die finanzielle Solidität muss auch bei einer
  juristischen Person als Beteiligter vorliegen; eine Stiftung als Mehrheitsaktionärin muss das Eigenkapital bereitstellen können.

## Spannungen

### Welche Bewilligung meint § 20 Abs 4?

**Art:** Wortlaut

**Wortlaut:** § 20 Abs 4 nennt den Erwerb „ohne eine Bewilligung gemäß § 21 Abs. 2“. § 21 Abs 2 regelt nur, welche
Vorschriften bei Bewilligungen nach § 21 Abs 1 sinngemäß gelten; die Bewilligung selbst steht in § 21 Abs 1.

**Rechtsprechung:** keine übernommen.

**Modell:** Das Modell führt den Fall als Verstoß „ohne Bewilligung“ und sagt nicht, welche Ziffer des § 21 Abs 1 gemeint ist.

## Befunde

Wer eine Anzeige nicht vorher erstattet, verliert die Stimmrechte von Gesetzes wegen, bis die FMA feststellt, dass der Erwerb
nicht untersagt worden wäre.

**Annahmen:** Die FMA handelt nur, soweit nicht die Europäische Zentralbank zuständig ist (§ 77d Abs 1 BWG). Den Erwerb qualifizierter
Beteiligungen an Kreditinstituten im Sinn der Verordnung (EU) Nr. 1024/2013 beurteilt die Zentralbank; angezeigt wird bei der
nationalen Behörde, die einen Beschlussentwurf vorlegt (dort Art. 4 Abs 1 lit c und Art. 15). „FMA“ steht im Modell auch für die
Zentralbank, soweit diese entscheidet. Für Förder-Kreditinstitute und Investmentgeschäft gilt `BWG.Geltungsausnahme`; das Verfahren (§ 20a) setzt voraus, dass die
Anzeigepflicht besteht. Die Anteile sind nach dem Börsegesetz 2018 zugerechnet (§ 20 Abs 7). Anteile in Hundertstel Prozent. Der erstmalige
Erwerb einer qualifizierten Beteiligung ist anzeigepflichtig (das stützt Abs 1 Satz 2, Abs 3); der Nachsatz „mit der Folge“ gilt
für die Erhöhung. Wer genau auf einer Schwelle steht und darüber hinausgeht: `offen` (Wortlaut „erreichen oder überschreiten“); § 21 Abs 1 Z 2 sagt dagegen ‚jedes Erreichen, Überschreiten‘,
dort zählt dieser Fall (`BWG/Bewilligungen`).

## Nicht modelliert

* @nicht-modelliert p20a/abs1/satz2: Nichtanwendung des § 13 Abs 3 letzter Satz AVG auf Hinweise zu fehlenden Unterlagen.
* @nicht-modelliert p20a/abs2/satz5: die Verlängerung des Abschlusstermins liegt im Ermessen der FMA.
* @nicht-modelliert p20a/abs2/satz7: Begründungsinhalt des Bescheids.
* @nicht-modelliert p20a/abs2/satz8: Bedingungen und Auflagen im Bescheid.
* @nicht-modelliert p20a/abs2/satz9: Veröffentlichung im Ermessen der FMA (§ 22c FMABG).
* @nicht-modelliert p20a/abs5/satz1, p20a/abs5/z1, p20a/abs5/z2, p20a/abs5/z3: Zusammenarbeit der Aufsichtsbehörden.
* @nicht-modelliert p20a/abs6/satz1, p20a/abs6/satz2: Informationsaustausch der Behörden.
* @nicht-modelliert p20b/abs1/z1, p20b/abs1/z2, p20b/abs1/z3, p20b/abs1/z4: Inhalt der Eignungsprüfung; gerechnet wird, dass ein Kriterium mit vernünftigen Gründen die Untersagung trägt (§ 20a Abs 2), die Beurteilung jedes Kriteriums ist Eingabe.
* @nicht-modelliert p20b/abs3/satz1, p20b/abs3/satz2, p20b/abs3/satz3, p20b/abs3/satz4, p20b/abs3/satz5: Verordnungsermächtigung der FMA zur Liste der Unterlagen.
* @nicht-modelliert p20b/abs4: Gebot der Gleichbehandlung mehrerer Erwerber.
* @nicht-modelliert p20/abs5/satz1, p20/abs5/satz2, p20/abs5/z1, p20/abs5/z2: Welche Maßnahme bei welcher Gefahr, steht im Ermessen der FMA (die Aufzählung ist offen: „insbesondere“); gerechnet ist nur das gerichtliche Ruhen.
* @nicht-modelliert p20b/abs5/satz1: Konsultation der Geldwäsche-Stelle als innerer Behördenschritt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 20a, 20b BWG: wer eine Bankbeteiligung vorher anzeigen muss, wann die Stimmrechte ruhen, Verfahren der FMA | `bwg_anzeige_schwellen`, `bwg_ruhen`, `bwg_untersagungsgrund`, `bwg_schwellen_genau`

namespace AustrianLawLean.BWG.Beteiligung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Beurteilungsverfahren
open AustrianLawLean.BWG.Geltungsausnahme

/-- Die Beteiligung eines Erwerbers oder der gemeinsam handelnden Personen. Anteile in Hundertstel Prozent (1000 = 10 vH). -/
structure Lage where
  /-- Anteil an den Stimmrechten. -/
  stimmen : Nat
  /-- Anteil am Kapital. -/
  kapital : Nat
  /-- Andere Möglichkeit maßgeblichen Einflusses. -/
  einfluss : Wertung
  /-- Das Kreditinstitut ist sein Tochterunternehmen. -/
  tochter : Bool
  deriving DecidableEq, Repr

/-- Anteil von gemeinsam handelnden Personen: zusammengenommen. * @key p20/abs1/satz2 -/
def zusammen (a b : Lage) : Lage :=
  ⟨a.stimmen + b.stimmen, a.kapital + b.kapital, a.einfluss.oder b.einfluss, a.tochter || b.tochter⟩

/-- Wer von gemeinsam Handelnden anzeigt, ist gleich: alle, mehrere oder jeder einzeln. * @key p20/abs1/satz3 -/
def anzeigeGemeinsamGenuegt (einzeln mehrere alle : Bool) : Bool := einzeln || mehrere || alle

/-- Qualifizierte Beteiligung: ab 10 vH der Stimmrechte oder des Kapitals oder bei maßgeblichem Einfluss. -/
def qualifiziert (l : Lage) : Wertung :=
  if 1000 ≤ l.stimmen ∨ 1000 ≤ l.kapital then .ja else l.einfluss

/-- Die Schwellen 20, 30, 50 vH, auf einen Anteil angewandt: Erreichen oder Überschreiten. -/
def schwelleErreicht (vorher nachher t : Nat) : Wertung :=
  if vorher < t ∧ t ≤ nachher then .ja
  else if vorher = t ∧ t < nachher then .offen
  else .nein

/-- § 20 Abs 1: Muss der beschlossene Erwerb oder die Erhöhung vorher angezeigt werden? * @key p20/abs1/satz1 -/
def anzeigepflichtErwerb (s : Sonderstellung) (vorher nachher : Lage) : Wertung :=
  let erstmals : Wertung := (qualifiziert vorher).nicht.und (qualifiziert nachher)
  let stufe : Wertung :=
    [2000, 3000, 5000].foldl (fun w t =>
      w.oder ((schwelleErreicht vorher.stimmen nachher.stimmen t).oder (schwelleErreicht vorher.kapital nachher.kapital t)))
      Wertung.nein
  let tochter : Wertung := Wertung.ofBool (!vorher.tochter && nachher.tochter)
  unter s (erstmals.oder ((stufe.oder tochter).und (qualifiziert nachher)))

/-- Unterschreiten einer Schwelle. -/
def schwelleUnterschritten (vorher nachher t : Nat) : Bool := decide (t ≤ vorher ∧ nachher < t)

/-- § 20 Abs 2: Muss die beschlossene Aufgabe oder das Unterschreiten vorher angezeigt werden? Der Verlust der Stellung als
    Mutterunternehmen ist keine der „Grenzen“ und für sich `offen`. * @key p20/abs2 -/
def anzeigepflichtAufgabe (s : Sonderstellung) (vorher nachher : Lage) : Wertung :=
  let aufgabe : Wertung := (qualifiziert vorher).und (qualifiziert nachher).nicht
  let stufe : Wertung := Wertung.ofBool
    ([2000, 3000, 5000].any (fun t =>
      schwelleUnterschritten vorher.stimmen nachher.stimmen t || schwelleUnterschritten vorher.kapital nachher.kapital t))
  let tochterweg : Wertung := if vorher.tochter && !nachher.tochter then .offen else .nein
  unter s ((aufgabe.oder (stufe.und (qualifiziert vorher))).oder tochterweg)

/-- Wurde vorher (und schriftlich) angezeigt? Anzeige am Tag des Vollzugs: `offen`. * @key p20/abs1/satz1 -/
def zuvorAngezeigt (schriftlich : Bool) (angezeigt : Option Datum) (vollzug : Datum) : Wertung :=
  match angezeigt with
  | none => .nein
  | some a =>
    if !schriftlich then .nein
    else if Datum.lt a vollzug then .ja
    else if a = vollzug then .offen
    else .nein

/-- § 20 Abs 3: Muss die Bank der FMA anzeigen? Sobald sie Kenntnis hat. * @key p20/abs3 -/
def bankMussAnzeigen (s : Sonderstellung) (aenderungAnBeteiligungOderSchwelle kenntnis : Bool) : Wertung :=
  unter s (Wertung.ofBool (aenderungAnBeteiligungOderSchwelle && kenntnis))

/-- Die Fälle des § 20 Abs 4 Satz 1. -/
inductive Verstoss where
  /-- Die vorherige Anzeige des Erwerbs wurde nicht erstattet. -/
  | keineAnzeige
  /-- Die vorherige Anzeige der Aufgabe oder des Unterschreitens wurde nicht erstattet. -/
  | keineAnzeigeDerAufgabe
  /-- Erwerb entgegen einer Untersagung (§ 20a Abs 2). -/
  | gegenUntersagung
  /-- Erwerb während des Beurteilungszeitraums (§ 20a Abs 1). -/
  | imBeurteilungszeitraum
  /-- Erwerb ohne Bewilligung gemäß § 21 Abs 2. -/
  | ohneBewilligung
  deriving DecidableEq, Repr

/-- § 20 Abs 4 Satz 1: Muss die FMA geeignete Maßnahmen ergreifen? * @key p20/abs4/satz1 -/
def fmaMussEinschreiten (s : Sonderstellung) (v : Option Verstoss) : Wertung := unter s (Wertung.ofBool v.isSome)

/-- § 20 Abs 4 Satz 2: Ruhen die Stimmrechte von Gesetzes wegen? Bis die FMA feststellt, dass der Erwerb nicht untersagt worden
    wäre, oder dass der Grund der erfolgten Untersagung nicht mehr besteht. Beide Endgründe betreffen einen Erwerb; ob die
    Stimmrechte auch bei unterlassener Anzeige einer Aufgabe ruhen, ist `offen`. * @key p20/abs4/satz2
    * @key p20/abs4/z1
    * @key p20/abs4/z2 -/
def stimmrechteRuhen (s : Sonderstellung) (v : Option Verstoss)
    (waereNichtUntersagtFestgestellt grundWeggefallenFestgestellt : Bool) : Wertung :=
  let beendet := waereNichtUntersagtFestgestellt || grundWeggefallenFestgestellt
  unter s (match v with
    | none => .nein
    | some .keineAnzeigeDerAufgabe => if beendet then .nein else .offen
    | some .keineAnzeige => Wertung.ofBool (!beendet)
    | some .gegenUntersagung => Wertung.ofBool (!beendet)
    | some .imBeurteilungszeitraum => Wertung.ofBool (!beendet)
    | some .ohneBewilligung => Wertung.ofBool (!beendet))

/-- Die ruhenden Stimmrechte: alle Anteile, die die betreffenden Aktionäre halten. -/
def ruhendeAnteile (ruhen : Bool) (gehalten : Nat) : Nat := if ruhen then gehalten else 0

/-- Dauer eines vom Gericht angeordneten Ruhens. -/
inductive Dauer where
  /-- Für die Dauer der Gefahr (lit a). -/
  | dauerDerGefahr
  /-- Bis zum Kauf durch Dritte nach Nichtuntersagung (lit b). -/
  | bisZumVerkauf
  deriving DecidableEq, Repr

/-- Ruhen die Stimmrechte nach einer Anordnung des Gerichts? Ohne Anordnung nie (auch nicht bei Gefahr).
    * @key p20/abs5/z3/satz1
    * @key p20/abs5/z3/lita
    * @key p20/abs5/z3/litb
    * @key p20/abs5/z3/s1 -/
def gerichtlichesRuhen (angeordnet : Option Dauer) (endeDerGefahrFestgestellt anDritteNachNichtuntersagungVerkauft : Bool) : Bool :=
  match angeordnet with
  | none => false
  | some .dauerDerGefahr => !endeDerGefahrFestgestellt
  | some .bisZumVerkauf => !anDritteNachNichtuntersagungVerkauft

/-- § 20 Abs 6 Satz 1 und 2: Wer bestellt einen Treuhänder? Das Gericht zugleich mit seiner Anordnung; im Fall des Abs 4
    muss die FMA die Bestellung beantragen, sobald ihr das Ruhen bekannt wird. * @key p20/abs6/satz1
    * @key p20/abs6/satz2 -/
def treuhaenderSchritt (angeordnet : Bool) (ruhtNachAbs4 fmaBekannt : Bool) : Bool × Bool := (angeordnet, ruhtNachAbs4 && fmaBekannt)

/-- § 20 Abs 6 Satz 3 und 4: Wer haftet für Auslagen und Vergütung? Zur ungeteilten Hand: die Bank und die betroffenen
    Anteilseigner. * @key p20/abs6/satz3
    * @key p20/abs6/satz4 -/
def haftetFuerTreuhaender (kreditinstitut betroffenerAnteilseigner : Bool) : Bool := kreditinstitut || betroffenerAnteilseigner

/-- § 20 Abs 6 Satz 5 und 6: Rechtsmittel gegen den Vergütungsbeschluss: Rekurs der Verpflichteten; gegen die Entscheidung des
    Oberlandesgerichts kein weiterer Rechtszug. * @key p20/abs6/satz5
    * @key p20/abs6/satz6 -/
def rechtsmittelGegenVerguetung (verpflichtet gegenOberlandesgericht : Bool) : Bool := verpflichtet && !gegenOberlandesgericht

/-- Wofür werden die Stimmrechte festgestellt? -/
inductive Zweck where
  /-- §§ 20 bis 20b und § 21 Abs 1 Z 2. -/
  | eigentuemerbestimmungen
  /-- § 4 Abs 3 Z 5 und § 5 Abs 1 Z 3 (Konzession). -/
  | konzession
  deriving DecidableEq, Repr

/-- Aktien aus einer Übernahme oder Platzierung mit fester Übernahmeverpflichtung (§ 1 Z 3 lit f WAG 2018). -/
structure Emission where
  /-- Gehalten von einer Wertpapierfirma oder einem Kreditinstitut. -/
  vonFirmaOderInstitut : Bool
  /-- Infolge der Übernahme oder festen Platzierung. -/
  ausEmissionMitFesterUebernahme : Bool
  /-- Ausgeübt oder benutzt, um in die Geschäftsführung einzugreifen. -/
  eingegriffen : Bool
  /-- Erworben am. -/
  erworben : Datum
  /-- Veräußert am, falls schon. -/
  veraeussert : Option Datum
  deriving DecidableEq, Repr

/-- § 20 Abs 7: Bleiben die Stimmrechte oder Kapitalanteile nach dieser Ausnahme außer Betracht? Sie gilt nur für die
    Eigentümerbestimmungen und setzt voraus, dass nicht eingegriffen und binnen eines Jahres veräußert wird. Läuft das Jahr noch
    ohne Veräußerung: `offen`. `nein` heißt nur, dass diese Ausnahme nicht greift; andere Ausnahmen kann das Börsegesetz 2018
    vorsehen (§ 130 Abs 2 bis 4), die hier nicht gerechnet sind. * @key p20/abs7 -/
def emissionAusserBetracht (z : Zweck) (e : Emission) (heute : Datum) : Wertung :=
  if z = .konzession ∨ e.vonFirmaOderInstitut = false ∨ e.ausEmissionMitFesterUebernahme = false ∨ e.eingegriffen = true then .nein
  else
    let fristende := e.erworben.plusMonate 12
    match e.veraeussert.filter (fun d => Datum.le d heute) with
    | some d => if Datum.le d fristende then .ja else .nein
    | none => if Datum.lt fristende heute then .nein else .offen

/-! ## Verfahren (§ 20a) -/

/-- § 20a Abs 1: Bestätigung des Eingangs binnen zehn Arbeitstagen nach der vollständigen Anzeige.
    * @key p20a/abs1/satz1 -/
def bestaetigungRechtzeitig (k : Kalender) (vollstaendig bestaetigt : Datum) : Wertung :=
  innerhalbArbeitstage k vollstaendig 10 bestaetigt

/-- § 20a Abs 4: Darf die FMA die Hemmung auf bis zu 30 Arbeitstage erstrecken? * @key p20a/abs4/satz1
    * @key p20a/abs4/z1
    * @key p20a/abs4/z2 -/
def erstreckungsgrund (ausserhalbEwrAnsaessigOderBeaufsichtigt nichtUnterAufsichtsrichtlinien : Bool) : Bool :=
  ausserhalbEwrAnsaessigOderBeaufsichtigt || nichtUnterAufsichtsrichtlinien

/-- § 20a Abs 2, 3, 7: Was gilt am Tag `heute` für den angezeigten Erwerb? * @key p20a/abs2/satz1
    * @key p20a/abs2/satz3
    * @key p20a/abs3/satz1
    * @key p20a/abs3/satz2
    * @key p20a/abs3/satz3
    * @key p20a/abs3/satz4
    * @key p20a/abs7/satz1
    * @key p20a/abs7/satz2 -/
def erwerbsErgebnis (k : Kalender) (bestaetigt : Option Datum) (p : Parallel) (grund erstreckt : Bool) (a : Option Anforderung)
    (u : Option Untersagung) (heute : Datum) : Ergebnis :=
  ergebnis k bestaetigt p (hemmungsHoechstdauer grund erstreckt) a u heute

/-- § 20a Abs 2 Satz 2: Ist der Untersagungsbescheid rechtzeitig versendet? Binnen zwei Arbeitstagen nach der Entscheidung.
    * @key p20a/abs2/satz2 -/
def untersagungVersendetRechtzeitig (k : Kalender) (entschieden versendet : Datum) : Wertung :=
  innerhalbArbeitstage k entschieden 2 versendet

/-- § 20a Abs 2 Satz 4: Darf die FMA bei Nichtuntersagung einen Termin für den Abschluss vorschreiben? * @key p20a/abs2/satz4 -/
def abschlussTerminZulaessig (untersagt : Bool) : Bool := !untersagt

/-- § 20a Abs 2 Satz 6: Muss die FMA auch bei Nichtuntersagung einen Bescheid ausstellen? * @key p20a/abs2/satz6 -/
def bescheidPflicht (untersagt antragDesErwerbers : Bool) : Bool := !untersagt && antragDesErwerbers

/-- § 20a Abs 8: Muss die FMA die negative Stellungnahme der Geldwäsche-Stelle berücksichtigen? Wenn sie binnen 30
    Arbeitstagen nach dem Antrag einlangt. * @key p20a/abs8 -/
def negativeStellungnahmeBeachtlich (k : Kalender) (antrag eingelangt : Datum) : Wertung :=
  innerhalbArbeitstage k antrag 30 eingelangt

/-! ## Kriterien (§ 20b) -/

/-- Worauf sich die FMA stützt. -/
inductive Erwaegung where
  /-- Vernünftige Gründe aus einem der Kriterien Z 1 bis 5. -/
  | kriterium
  /-- Die wirtschaftlichen Bedürfnisse des Marktes. -/
  | marktbeduerfnis
  deriving DecidableEq, Repr

/-- § 20b Abs 2: Darf auf die Erwägung abgestellt werden? * @key p20b/abs2 -/
def zulaessigeErwaegung : Erwaegung → Bool
  | .kriterium => true
  | .marktbeduerfnis => false

/-- § 20b Abs 1, § 20a Abs 2: Gibt es einen Untersagungsgrund? Vernünftige Gründe aus einem Kriterium oder unvollständige
    Informationen. * @key p20b/abs1/satz1
    * @key p20b/abs1/z5
    * @key p20a/abs2/satz1 -/
def untersagungsgrund (ausKriterien : List Wertung) (informationenUnvollstaendig : Bool) : Wertung :=
  ausKriterien.foldl Wertung.oder (Wertung.ofBool informationenUnvollstaendig)

/-- § 20b Abs 5 Satz 2: Kann die FMA wegen des Sitzstaats untersagen? Drittland mit hohem Risiko, mit strategischen Mängeln
    oder unter Sanktionen und nach Einschätzung der FMA die Fähigkeit des Erwerbers beeinträchtigt. * @key p20b/abs5/satz2
    * @key p20b/abs5/z1
    * @key p20b/abs5/z2
    * @key p20b/abs5/z3
    * @key p20b/abs5/s1 -/
def untersagungWegenSitzstaat (inDrittland hohesRisiko strategischeMaengel sanktionen : Bool) (beeintraechtigt : Wertung) :
    Wertung :=
  (Wertung.ofBool (inDrittland && (hohesRisiko || strategischeMaengel || sanktionen))).und beeintraechtigt

/-! ## Beispiele -/

private def kein (s k : Nat) : Lage := ⟨s, k, .nein, false⟩

/-- **Schwellen:** Erstmals 10 vH, dann 20, 30, 50 vH oder Tochter. Genau 20 zu 25 ist `offen`, eine Erhöhung ohne Schwelle nicht
    anzeigepflichtig; gemeinsam Handelnde werden zusammengerechnet; Aufgabe und Unterschreiten ebenso. -/
theorem bwg_anzeige_schwellen :
    anzeigepflichtErwerb .keine (kein 900 900) (kein 1000 900) = .ja ∧
    anzeigepflichtErwerb .keine (kein 900 900) (kein 999 999) = .nein ∧
    anzeigepflichtErwerb .keine (kein 1500 1500) (kein 1999 1999) = .nein ∧
    anzeigepflichtErwerb .keine (kein 1500 1500) (kein 2000 1500) = .ja ∧
    anzeigepflichtErwerb .keine (kein 1500 1500) (kein 1500 3100) = .ja ∧
    anzeigepflichtErwerb .keine (kein 2500 2500) (kein 4999 4999) = .ja ∧
    anzeigepflichtErwerb .keine (kein 3100 3100) (kein 4999 4999) = .nein ∧
    anzeigepflichtErwerb .keine (kein 4000 4000) (kein 5000 4000) = .ja ∧
    anzeigepflichtErwerb .keine (kein 2000 1500) (kein 2500 1500) = .offen ∧
    anzeigepflichtErwerb .keine (kein 1500 1500) ⟨1600, 1500, .nein, true⟩ = .ja ∧
    anzeigepflichtErwerb .keine ⟨500, 500, .nein, false⟩ ⟨500, 500, .ja, false⟩ = .ja ∧
    anzeigepflichtErwerb .keine (kein 0 0) (zusammen (kein 600 600) (kein 500 500)) = .ja ∧
    (zusammen (kein 600 600) (kein 500 500)) = kein 1100 1100 ∧
    anzeigepflichtAufgabe .keine (kein 1500 1500) (kein 900 900) = .ja ∧
    anzeigepflichtAufgabe .keine (kein 2000 2000) (kein 1999 2000) = .ja ∧
    anzeigepflichtAufgabe .keine (kein 2500 2500) (kein 2000 2000) = .nein ∧
    anzeigepflichtAufgabe .keine (kein 1900 1900) (kein 1500 1500) = .nein ∧
    anzeigepflichtAufgabe .keine (kein 900 900) (kein 0 0) = .nein ∧
    anzeigepflichtAufgabe .keine ⟨1500, 1500, .nein, true⟩ ⟨1500, 1500, .nein, false⟩ = .offen ∧
    anzeigepflichtErwerb .foerderKreditinstitut (kein 900 900) (kein 1000 900) = .nein ∧
    anzeigepflichtErwerb .investmentgeschaeft (kein 900 900) (kein 1000 900) = .offen ∧
    anzeigepflichtAufgabe .foerderKreditinstitut (kein 1500 1500) (kein 900 900) = .nein ∧
    anzeigepflichtAufgabe .investmentgeschaeft (kein 1500 1500) (kein 900 900) = .offen := by
  decide

/-- **Anzeige und Ruhen:** Ohne Anzeige ruhen die Stimmrechte bis zur Feststellung; das gerichtliche Ruhen setzt eine Anordnung
    voraus. Die Anzeige am Vollzugstag ist offen. -/
theorem bwg_ruhen :
    let d : Datum := ⟨2027, 5, 10⟩
    stimmrechteRuhen .keine (some .keineAnzeige) false false = .ja ∧ stimmrechteRuhen .keine (some .gegenUntersagung) false true = .nein ∧
    stimmrechteRuhen .keine (some .imBeurteilungszeitraum) true false = .nein ∧ stimmrechteRuhen .keine none false false = .nein ∧
    stimmrechteRuhen .keine (some .ohneBewilligung) false false = .ja ∧
    stimmrechteRuhen .keine (some .gegenUntersagung) false false = .ja ∧
    stimmrechteRuhen .keine (some .imBeurteilungszeitraum) false false = .ja ∧
    stimmrechteRuhen .keine (some .keineAnzeigeDerAufgabe) false false = .offen ∧
    stimmrechteRuhen .keine (some .keineAnzeigeDerAufgabe) true false = .nein ∧
    stimmrechteRuhen .foerderKreditinstitut (some .keineAnzeige) false false = .nein ∧
    stimmrechteRuhen .investmentgeschaeft (some .keineAnzeige) false false = .offen ∧
    ruhendeAnteile true 1500 = 1500 ∧ ruhendeAnteile false 1500 = 0 ∧
    fmaMussEinschreiten .keine (some .ohneBewilligung) = .ja ∧ fmaMussEinschreiten .keine none = .nein ∧
    fmaMussEinschreiten .keine (some .keineAnzeigeDerAufgabe) = .ja ∧
    fmaMussEinschreiten .foerderKreditinstitut (some .keineAnzeige) = .nein ∧
    gerichtlichesRuhen none false false = false ∧ gerichtlichesRuhen (some .dauerDerGefahr) false true = true ∧
    gerichtlichesRuhen (some .dauerDerGefahr) true false = false ∧ gerichtlichesRuhen (some .bisZumVerkauf) true false = true ∧
    gerichtlichesRuhen (some .bisZumVerkauf) false true = false ∧
    treuhaenderSchritt true false false = (true, false) ∧ treuhaenderSchritt false true true = (false, true) ∧
    treuhaenderSchritt false true false = (false, false) ∧
    haftetFuerTreuhaender false true = true ∧ haftetFuerTreuhaender true false = true ∧ haftetFuerTreuhaender false false = false ∧
    rechtsmittelGegenVerguetung true false = true ∧ rechtsmittelGegenVerguetung true true = false ∧
    rechtsmittelGegenVerguetung false false = false ∧
    anzeigeGemeinsamGenuegt true false false = true ∧ anzeigeGemeinsamGenuegt false false false = false ∧
    anzeigeGemeinsamGenuegt false true false = true ∧ anzeigeGemeinsamGenuegt false false true = true ∧
    bankMussAnzeigen .keine true true = .ja ∧ bankMussAnzeigen .keine true false = .nein ∧ bankMussAnzeigen .keine false true = .nein ∧
    bankMussAnzeigen .foerderKreditinstitut true true = .nein ∧
    zuvorAngezeigt true (some ⟨2027, 5, 9⟩) d = .ja ∧ zuvorAngezeigt true (some d) d = .offen ∧
    zuvorAngezeigt true (some ⟨2027, 5, 11⟩) d = .nein ∧ zuvorAngezeigt false (some ⟨2027, 5, 9⟩) d = .nein ∧
    zuvorAngezeigt true none d = .nein := by
  decide

/-- **Zählung der Emissionsaktien:** Nur bei den Eigentümerbestimmungen, ohne Eingriff und mit Veräußerung binnen eines Jahres
    bleiben sie außer Betracht. -/
theorem bwg_emission_ausser_betracht :
    let e : Emission := ⟨true, true, false, ⟨2027, 2, 1⟩, some ⟨2028, 2, 1⟩⟩
    emissionAusserBetracht .eigentuemerbestimmungen e ⟨2028, 3, 1⟩ = .ja ∧ emissionAusserBetracht .konzession e ⟨2028, 3, 1⟩ = .nein ∧
    emissionAusserBetracht .eigentuemerbestimmungen { e with veraeussert := some ⟨2028, 2, 2⟩ } ⟨2028, 3, 1⟩ = .nein ∧
    emissionAusserBetracht .eigentuemerbestimmungen { e with veraeussert := none } ⟨2028, 2, 1⟩ = .offen ∧
    emissionAusserBetracht .eigentuemerbestimmungen { e with veraeussert := none } ⟨2028, 2, 2⟩ = .nein ∧
    emissionAusserBetracht .eigentuemerbestimmungen { e with eingegriffen := true } ⟨2027, 3, 1⟩ = .nein ∧
    emissionAusserBetracht .eigentuemerbestimmungen { e with vonFirmaOderInstitut := false } ⟨2027, 3, 1⟩ = .nein ∧
    emissionAusserBetracht .eigentuemerbestimmungen { e with ausEmissionMitFesterUebernahme := false } ⟨2027, 3, 1⟩ = .nein ∧
    emissionAusserBetracht .eigentuemerbestimmungen { e with veraeussert := some ⟨2027, 6, 1⟩ } ⟨2027, 5, 1⟩ = .offen := by
  decide +kernel

/-- **Fristen und Untersagung:** Zehn Arbeitstage Bestätigung, zwei für den Bescheid, 30 für die Stellungnahme; Marktbedarf zählt
    nicht; ein Kriterium oder Lücken tragen die Untersagung. -/
theorem bwg_untersagungsgrund :
    let k : Kalender := ⟨[], []⟩
    bestaetigungRechtzeitig k ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ bestaetigungRechtzeitig k ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    untersagungVersendetRechtzeitig k ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ = .ja ∧
    untersagungVersendetRechtzeitig k ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = .nein ∧
    negativeStellungnahmeBeachtlich k ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = .ja ∧
    negativeStellungnahmeBeachtlich k ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = .nein ∧
    erstreckungsgrund true false = true ∧ erstreckungsgrund false true = true ∧ erstreckungsgrund false false = false ∧
    abschlussTerminZulaessig false = true ∧ abschlussTerminZulaessig true = false ∧
    bescheidPflicht false true = true ∧ bescheidPflicht false false = false ∧ bescheidPflicht true true = false ∧
    zulaessigeErwaegung .kriterium = true ∧ zulaessigeErwaegung .marktbeduerfnis = false ∧
    untersagungsgrund [.nein, .nein] false = .nein ∧ untersagungsgrund [.nein, .ja] false = .ja ∧
    untersagungsgrund [.nein, .offen] false = .offen ∧ untersagungsgrund [.nein] true = .ja ∧
    untersagungWegenSitzstaat true true false false .ja = .ja ∧ untersagungWegenSitzstaat true false true false .offen = .offen ∧
    untersagungWegenSitzstaat true false false true .ja = .ja ∧ untersagungWegenSitzstaat true false false false .ja = .nein ∧
    untersagungWegenSitzstaat false true true true .ja = .nein := by
  decide +kernel

/-- **Genehmigung durch Schweigen beim Erwerb:** nach 60 Arbeitstagen, mit Erstreckung später. -/
theorem bwg_erwerb_schweigen :
    let k : Kalender := ⟨[], []⟩
    let b : Datum := ⟨2027, 3, 1⟩
    let a : Anforderung := ⟨⟨2027, 3, 8⟩, some ⟨2027, 6, 30⟩⟩
    erwerbsErgebnis k (some b) .keines false false none none ⟨2027, 5, 25⟩ = .genehmigt ∧
    erwerbsErgebnis k (some b) .keines false true (some a) none ⟨2027, 6, 21⟩ = .laeuft ∧
    erwerbsErgebnis k (some b) .keines false true (some a) none ⟨2027, 6, 22⟩ = .genehmigt ∧
    erwerbsErgebnis k (some b) .keines true true (some a) none ⟨2027, 7, 5⟩ = .laeuft ∧
    erwerbsErgebnis k (some b) .keines true true (some a) none ⟨2027, 7, 6⟩ = .genehmigt := by
  decide +kernel

/-- **Genaue Schwellen:** Auch das Kapital allein zählt ab 10 vH; bei 30 und 50 vH kommt es auf den Punkt an, beim Unterschreiten
    ebenso; gemeinsam Handelnde rechnen Einfluss und Tochter zusammen; eine Veräußerung am Tag selbst zählt schon. -/
theorem bwg_schwellen_genau :
    (zusammen ⟨0, 0, .ja, true⟩ ⟨0, 0, .nein, false⟩) = ⟨0, 0, .ja, true⟩ ∧
    qualifiziert ⟨900, 1000, .nein, false⟩ = .ja ∧ qualifiziert ⟨1000, 900, .nein, false⟩ = .ja ∧
    schwelleErreicht 2000 2000 2000 = .nein ∧
    anzeigepflichtErwerb .keine (kein 2500 2500) (kein 3000 2500) = .ja ∧
    anzeigepflichtErwerb .keine (kein 2500 2500) (kein 2999 2999) = .nein ∧
    anzeigepflichtAufgabe .keine (kein 3000 3000) (kein 2999 3000) = .ja ∧
    anzeigepflichtAufgabe .keine (kein 2999 2999) (kein 2500 2500) = .nein ∧
    anzeigepflichtAufgabe .keine (kein 5000 5000) (kein 4999 5000) = .ja ∧
    anzeigepflichtAufgabe .keine (kein 4999 4999) (kein 4000 4000) = .nein ∧
    anzeigepflichtAufgabe .keine (kein 1500 2500) (kein 1500 1500) = .ja ∧
    emissionAusserBetracht .eigentuemerbestimmungen ⟨true, true, false, ⟨2027, 2, 1⟩, some ⟨2027, 6, 1⟩⟩ ⟨2027, 6, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.BWG.Beteiligung
