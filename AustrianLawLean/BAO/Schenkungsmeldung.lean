import AustrianLawLean.BAO.Fristen

/-!
# Schenkungsmeldung und Angehörigenbegriff (§ 121a, § 25 BAO)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, Bundesabgabenordnung (Gesetzesnummer 10003940).
§ 121a (`NOR40217477`), § 25 (`NOR40112945`). Für § 121a ist eine künftige Fassung kundgemacht
(`ris.py … § 121a --datum 2028-01-01` liefert `NOR40274641`): Abs 5 verlangt dann die Übermittlung des
amtlichen elektronischen Formulars im Verfahren FinanzOnline, Abs 6 (Verordnungsermächtigung) entfällt
(Art 13 Z 19 lit b, BGBl. I Nr. 97/2025). Alles, was dieses Modul modelliert (Abs 1 bis 4, 8), ist dort
unverändert; das genaue Inkrafttreten wurde nicht geprüft.

Zitate:
* **§ 121a Abs 1 BAO:** „Schenkungen unter Lebenden (§ 3 Erbschafts- und Schenkungssteuergesetz 1955)
  sowie Zweckzuwendungen unter Lebenden (§ 4 Z 2 Erbschafts- und Schenkungssteuergesetz 1955) sind nach
  Maßgabe der folgenden Bestimmungen dem Finanzamt Österreich anzuzeigen, 1. wenn a) Bargeld,
  Kapitalforderungen, Anteile an Kapitalgesellschaften und Personenvereinigungen (Personengemeinschaften)
  ohne eigene Rechtspersönlichkeit, Beteiligungen als stiller Gesellschafter, oder b) Betriebe
  (Teilbetriebe), die der Erzielung von Einkünften gemäß § 2 Abs. 3 Z 1 bis 3 EStG 1988 dienen, oder
  c) bewegliches körperliches Vermögen und immaterielle Vermögensgegenstände erworben wurden und 2. der
  Erwerber, Geschenkgeber, Zuwendende bei freigebiger Zuwendung, Beschwerte bei Zweckzuwendung im
  Zeitpunkt des Erwerbes einen Wohnsitz, den gewöhnlichen Aufenthalt, den Sitz oder die Geschäftsleitung
  im Inland hatte.“
* **§ 121a Abs 2 BAO:** „Von der Anzeigepflicht befreit sind: a) Erwerbe im Sinn des Abs. 1 Z 1 zwischen
  Angehörigen (§ 25), wenn der gemeine Wert (§ 10 Bewertungsgesetz 1955) 50 000 Euro nicht übersteigt.
  Innerhalb von einem Jahr von derselben Person anfallende Erwerbe sind nur dann von der Anzeigepflicht
  ausgenommen, wenn die Summe der gemeinen Werte dieser Erwerbe den Betrag von 50 000 Euro nicht
  übersteigt. b) Erwerbe im Sinn des Abs. 1 Z 1 zwischen anderen Personen, wenn der gemeine Wert (§ 10
  Bewertungsgesetz 1955) 15 000 Euro nicht übersteigt. Innerhalb von fünf Jahren von derselben Person
  anfallende Erwerbe sind nur dann von der Anzeigepflicht ausgenommen, wenn die Summe der gemeinen Werte
  dieser Erwerbe den Betrag von 15 000 Euro nicht übersteigt. c) Erwerbe im Sinn des § 15 Abs. 1 Z 1
  lit. c, Z 2 sinngemäß, 6, 12, 14, 14a, 15, 20 und 21 Erbschafts- und Schenkungssteuergesetz 1955.
  d) unter das Stiftungseingangssteuergesetz fallende Zuwendungen. e) übliche Gelegenheitsgeschenke,
  soweit der gemeine Wert 1 000 Euro nicht übersteigt, und Hausrat einschließlich Wäsche und
  Kleidungsstücke. Wird durch einen anzeigepflichtigen Vorgang die Betragsgrenze der lit. a oder b
  überschritten, so sind in der Anzeige alle von der Zusammenrechnung erfassten Erwerbe anzuführen.“
* **§ 121a Abs 3 BAO:** „Zur Anzeige verpflichtet sind zur ungeteilten Hand der Erwerber,
  Geschenkgeber, Zuwendende bei freigebiger Zuwendung, Beschwerte bei Zweckzuwendung sowie
  Rechtsanwälte und Notare, die beim Erwerb oder bei der Errichtung der Vertragsurkunde über den Erwerb
  mitgewirkt haben oder die zur Erstattung der Anzeige beauftragt sind.“
* **§ 121a Abs 4 BAO:** „Die Anzeige hat binnen dreier Monate ab Erwerb zu erfolgen. Wird die
  Anzeigepflicht durch Zusammenrechnung mehrerer Erwerbe ausgelöst, ist der Erwerb für die Anzeigefrist
  maßgeblich, mit dem die Betragsgrenze der lit. a oder b erstmals überschritten wird.“
* **§ 121a Abs 8 BAO:** „Wird im Zuge von Abgabeverfahren eine Schenkung behauptet, die entgegen Abs. 1
  bis 7 nicht angezeigt wurde, so trägt der Abgabepflichtige die Beweislast für das Vorliegen der
  Schenkung.“
* **§ 25 Abs 1 BAO:** „Angehörige im Sinn der Abgabenvorschriften sind 1. der Ehegatte; 2. die Verwandten
  in gerader Linie und die Verwandten zweiten, dritten und vierten Grades in der Seitenlinie; 3. die
  Verschwägerten in gerader Linie und die Verschwägerten zweiten Grades in der Seitenlinie; 4. die
  Wahl-(Pflege-)Eltern und die Wahl-(Pflege-)Kinder; 5. Personen, die miteinander in Lebensgemeinschaft
  leben, sowie Kinder und Enkel einer dieser Personen im Verhältnis zur anderen Person; 6. der
  eingetragene Partner.“
* **§ 25 Abs 2 und 3 BAO:** „(2) Die durch eine Ehe begründete Eigenschaft einer Person als Angehöriger
  bleibt aufrecht, auch wenn die Ehe nicht mehr besteht. (3) Abs. 1 Z 3 gilt für eingetragene Partner
  sinngemäß. Die durch eine eingetragene Partnerschaft begründete Eigenschaft einer Person als
  Angehöriger bleibt aufrecht, auch wenn die eingetragene Partnerschaft nicht mehr besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "BAO §121a" --gericht Vwgh` (3 Rechtssätze):
* **VwGH Ra 2023/13/0118 (ECLI:AT:VWGH:2024:RA2023130118.L01):** Die Schenkungsmeldung steht dem
  „Neuhervorkommen“ der darin offenbarten Tatsachen und damit der Wiederaufnahme (im Allgemeinen) nicht
  entgegen; entscheidend ist, ob der abgabenfestsetzenden Stelle der Sachverhalt bei Erlassung des
  Bescheides bekannt war. Das Modell bildet das nicht ab (siehe `BAO/Wiederaufnahme`).
* **VwGH 2007/15/0113 (ECLI:AT:VWGH:2009:2007150113.X02) und Ro 2018/13/0005 (ECLI:AT:VWGH:2018:
  RO2018130005.J06):** Bei Zuwendungen zwischen nahen Angehörigen wird das subjektive Element des
  „Bereichernwollens“ vermutet. Das betrifft den Schenkungsbegriff (nicht modelliert: das Modell nimmt
  als Parameter, dass eine Schenkung vorliegt).

## Befunde

* **Zusammenrechnung (`zusammenrechnung_loest_aus`):** Wer seiner Tochter binnen eines Jahres zweimal
  Bargeld schenkt, 40 000 und 30 000 Euro, bleibt nur beim ersten Mal anzeigefrei; mit dem zweiten
  Erwerb (zusammen 70 000 Euro, mehr als 50 000 Euro) beginnt die dreimonatige Anzeigefrist, und der
  erste Erwerb ist in der Anzeige mit anzuführen.
* **Ein Erwerb über der Grenze hat immer seine eigene Frist (`eigene_frist_bei_allein_ueber_grenze`):** Auch
  wenn frühere Erwerbe die Grenze schon durch Zusammenrechnung überschritten haben, läuft für einen Erwerb,
  der die Grenze für sich allein überschreitet, die Dreimonatsfrist ab seinem Erwerb (Abs 4 Satz 1); nur ein
  kleiner weiterer Erwerb teilt die Frist des Erwerbs, der die Grenze erstmals überschritt (Satz 2).
* **Mehr Wert nie weniger Pflicht (`mehr_wert_bleibt_anzeigepflichtig`):** Wird ein Erwerb wertvoller
  und war er anzeigepflichtig, bleibt er es (bei gleichen Vorerwerben und gleichen Merkmalen).
* **Angehörige nie strenger behandelt (`angehoerige_nie_strenger`):** Ohne Vorerwerbe ist ein Erwerb
  zwischen Angehörigen nur dann anzeigepflichtig, wenn derselbe Erwerb zwischen anderen Personen es
  auch wäre (Grenze 50 000 gegen 15 000 Euro).
* **Grundstücke und Erbfälle sind nicht erfasst (`grundstueck_nicht_erfasst`,
  `erbfall_nicht_erfasst`):** Die Meldung gilt nur für Schenkungen und Zweckzuwendungen unter Lebenden
  und nur für die Gegenstände der Z 1 lit a bis c; für Grundstücke gilt das GrEStG (siehe
  `GrEStG/Steuer`).
* **Cousin ja, Cousinenkind nein (`cousin_ja_cousinenkind_nein`):** Angehörig sind Seitenverwandte bis
  zum vierten Grad; Geschiedene bleiben Angehörige (`geschiedener_bleibt_angehoeriger`).
* **Fristende am Wochenende (`frist_beispiele`):** Die Dreimonatsfrist wird nach § 108 BAO gerechnet
  (Modul `BAO/Fristen`), also mit Klemmung am Monatsende und Verschiebung auf einen Werktag.

**Annahmen:** (1) „Innerhalb von einem Jahr (fünf Jahren) von derselben Person anfallende Erwerbe“ heißt
im Modell: Vorerwerbe von derselben Person, die höchstens ein Jahr (fünf Jahre, gerechnet nach § 108
Abs 2 BAO) vor dem betrachteten Erwerb liegen. Eine Zusammenrechnung nach dem Gesetz kann dieses Fenster
auch vom ersten Erwerb aus rechnen; das Modell fragt nur nach dem Fenster rückwärts vom jeweils
betrachteten Erwerb. (2) Vorerwerbe sind Erwerbe im Sinn des Abs 1 Z 1 (ohne Befreiung nach lit c bis e);
das prüft der Aufrufer. (3) Ob eine Schenkung vorliegt, ist ein Parameter (`Vorgang`).

## Nicht modelliert

* Der Schenkungsbegriff (§ 3 ErbStG 1955 in der in Abs 9 genannten Fassung; ABGB-Schenkung, gemischte
  Schenkung), der gemeine Wert (§ 10 BewG), Wohnsitz und gewöhnlicher Aufenthalt (Abs 1 Z 2 als
  Parameter `inlandsbezug`).
* Die Befreiungen der lit c (§ 15 ErbStG 1955) und lit d (Stiftungseingangssteuer) nur als Parameter;
  was ein „übliches Gelegenheitsgeschenk“ ist, ebenso.
* Form und Inhalt der Anzeige (Abs 5, 6), die Beweislast in Abs 8 nur als einfache Bedingung, die
  Anzeige im Fall von Rechtsanwälten und Notaren im Einzelnen.
* Die Zusammenrechnung mehrerer Erwerbe von verschiedenen Personen und die Reihenfolge, in der mehrere
  Erwerbe an einem Tag anfallen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 121a Abs 1 bis 4, 8, § 25 BAO, VwGH Ra 2023/13/0118 | `zusammenrechnung_loest_aus`, `mehr_wert_bleibt_anzeigepflichtig`, `angehoerige_nie_strenger`, `cousin_ja_cousinenkind_nein`, `frist_beispiele`

namespace AustrianLawLean.BAO.Schenkungsmeldung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-! ## Angehörige (§ 25 BAO) -/

/-- Beziehung zweier Personen im Sinn des § 25 BAO (aus Sicht des Erwerbers zum Geschenkgeber). -/
inductive Beziehung where
  /-- Ehegatte (Z 1); `geschieden`: die Ehe besteht nicht mehr (Abs 2). -/
  | ehegatte (geschieden : Bool)
  /-- Eingetragener Partner (Z 6); `aufgeloest`: die Partnerschaft besteht nicht mehr (Abs 3). -/
  | eingetragenerPartner (aufgeloest : Bool)
  /-- Verwandter in gerader Linie (Z 2). -/
  | verwandtGerade
  /-- Verwandter in der Seitenlinie im angegebenen Grad (Z 2: Geschwister 2, Onkel oder Nichte 3,
      Cousin 4). -/
  | verwandtSeitenlinie (grad : Nat)
  /-- Verschwägerter in gerader Linie (Z 3). -/
  | verschwaegertGerade
  /-- Verschwägerter in der Seitenlinie im angegebenen Grad (Z 3: nur zweiten Grades). -/
  | verschwaegertSeitenlinie (grad : Nat)
  /-- Wahl-(Pflege-)Eltern oder Wahl-(Pflege-)Kind (Z 4). -/
  | wahlPflege
  /-- Lebensgefährte (Z 5, erster Teil). -/
  | lebensgemeinschaft
  /-- Kind oder Enkel des Lebensgefährten im Verhältnis zum anderen Lebensgefährten (Z 5, zweiter Teil). -/
  | kindOderEnkelDesLebensgefaehrten
  /-- Jede andere Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 25 Abs 1 bis 3 BAO: Ist die Beziehung eine Angehörigenbeziehung?
    @key 10003940/p25/abs1/satz1
    @key 10003940/p25/abs1/z1
    @key 10003940/p25/abs1/z2
    @key 10003940/p25/abs1/z3
    @key 10003940/p25/abs1/z4
    @key 10003940/p25/abs1/z5
    @key 10003940/p25/abs1/z6
    @key 10003940/p25/abs2
    @key 10003940/p25/abs3/satz1
    @key 10003940/p25/abs3/satz2 -/
def angehoerig : Beziehung → Bool
  | .ehegatte _ => true
  | .eingetragenerPartner _ => true
  | .verwandtGerade => true
  | .verwandtSeitenlinie g => decide (2 ≤ g ∧ g ≤ 4)
  | .verschwaegertGerade => true
  | .verschwaegertSeitenlinie g => decide (g = 2)
  | .wahlPflege => true
  | .lebensgemeinschaft => true
  | .kindOderEnkelDesLebensgefaehrten => true
  | .sonstige => false

/-- § 25 Abs 2 und 3: Eine geschiedene Ehe oder aufgelöste eingetragene Partnerschaft ändert nichts. -/
theorem geschiedener_bleibt_angehoeriger :
    angehoerig (.ehegatte true) = true ∧ angehoerig (.ehegatte false) = true ∧
    angehoerig (.eingetragenerPartner true) = true := by
  decide

/-- Befund (§ 25 Abs 1 Z 2): Der Cousin (vierter Grad der Seitenlinie) ist Angehöriger, dessen Kind
    (fünfter Grad) nicht; ebenso nicht die Ehefrau des Onkels (Schwägerschaft dritten Grades in der Seitenlinie). -/
theorem cousin_ja_cousinenkind_nein :
    angehoerig (.verwandtSeitenlinie 4) = true ∧ angehoerig (.verwandtSeitenlinie 5) = false ∧
    angehoerig (.verschwaegertSeitenlinie 2) = true ∧ angehoerig (.verschwaegertSeitenlinie 3) = false := by
  decide

/-! ## Gegenstand, Vorgang und Erwerb -/

/-- Vorgang nach Abs 1 Satz 1. -/
inductive Vorgang where
  /-- Schenkung unter Lebenden. -/
  | schenkungUnterLebenden
  /-- Zweckzuwendung unter Lebenden. -/
  | zweckzuwendungUnterLebenden
  /-- Erwerb von Todes wegen (Erbanfall, Vermächtnis): nicht Gegenstand des § 121a. -/
  | erwerbVonTodesWegen
  deriving DecidableEq, Repr

/-- Gegenstand des Erwerbs nach Abs 1 Z 1. -/
inductive Gegenstand where
  /-- Lit a: Bargeld, Kapitalforderungen, Anteile, stille Beteiligungen. -/
  | bargeldForderungenAnteile
  /-- Lit b: Betriebe (Teilbetriebe) im Sinn des § 2 Abs 3 Z 1 bis 3 EStG. -/
  | betrieb
  /-- Lit c: bewegliches körperliches Vermögen und immaterielle Vermögensgegenstände. -/
  | beweglichImmateriell
  /-- Ein Grundstück: keiner der Gegenstände der Z 1 lit a bis c. -/
  | grundstueck
  deriving DecidableEq, Repr

/-- Ein früherer Erwerb von derselben Person (Wert in Cent). -/
structure Vorerwerb where
  /-- Tag des Erwerbs. -/
  datum : Datum
  /-- Gemeiner Wert in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- Der Erwerb, dessen Anzeigepflicht geprüft wird. -/
structure Erwerb where
  vorgang : Vorgang
  gegenstand : Gegenstand
  /-- Gemeiner Wert in Cent (§ 10 BewG). -/
  wertCent : Nat
  /-- Beziehung des Erwerbers zum Geschenkgeber. -/
  beziehung : Beziehung
  /-- Abs 1 Z 2: Wohnsitz, gewöhnlicher Aufenthalt, Sitz oder Geschäftsleitung im Inland. -/
  inlandsbezug : Bool
  /-- Tag des Erwerbs. -/
  erwerbstag : Datum
  /-- Frühere Erwerbe von derselben Person. -/
  vorerwerbe : List Vorerwerb := []
  /-- Abs 2 lit c: Erwerb im Sinn der dort genannten Befreiungen des § 15 ErbStG 1955 (Parameter). -/
  befreitNachErbStG15 : Bool := false
  /-- Abs 2 lit d: unter das Stiftungseingangssteuergesetz fallende Zuwendung. -/
  stiftungseingang : Bool := false
  /-- Abs 2 lit e: übliches Gelegenheitsgeschenk (Parameter). -/
  gelegenheitsgeschenk : Bool := false
  /-- Abs 2 lit e: Hausrat einschließlich Wäsche und Kleidungsstücke. -/
  hausrat : Bool := false
  deriving DecidableEq, Repr

/-! ## Betragsgrenzen und Zusammenrechnung (Abs 2 lit a und b) -/

/-- Abs 2 lit a und b: Zusammenrechnungszeitraum in Jahren (ein Jahr zwischen Angehörigen, sonst fünf). -/
def fensterJahre (b : Beziehung) : Nat := if angehoerig b then 1 else 5

/-- Abs 2 lit a und b: Betragsgrenze in Cent (50 000 Euro zwischen Angehörigen, sonst 15 000 Euro). -/
def grenzeCent (b : Beziehung) : Nat := if angehoerig b then 5000000 else 1500000

/-- Liegt der frühere Erwerb höchstens `n` Jahre vor dem späteren (Jahre nach § 108 Abs 2 BAO)? -/
def imFenster (n : Nat) (frueher spaeter : Datum) : Bool :=
  decide (frueher.toTag ≤ spaeter.toTag ∧ spaeter.toTag ≤ (plusJahre frueher n).toTag)

/-- Summe der Vorerwerbe (Cent), die im Zusammenrechnungszeitraum liegen.
    @key 10003940/p121a/abs2/lita/satz2
    @key 10003940/p121a/abs2/litb/satz2 -/
def vorsumme (e : Erwerb) : Nat :=
  ((e.vorerwerbe.filter fun v => imFenster (fensterJahre e.beziehung) v.datum e.erwerbstag).map
    (·.wertCent)).foldl (· + ·) 0

/-- Abs 2 lit a und b Satz 2: Summe der gemeinen Werte aller zusammenzurechnenden Erwerbe. -/
def zusammengerechnet (e : Erwerb) : Nat := e.wertCent + vorsumme e

/-! ## Beurteilung -/

/-- Grund, warum § 121a nicht greift. -/
inductive Nichterfasst where
  /-- Weder Schenkung noch Zweckzuwendung unter Lebenden (Abs 1 Satz 1). -/
  | keinVorgangUnterLebenden
  /-- Gegenstand nicht in Abs 1 Z 1 lit a bis c genannt (etwa Grundstück). -/
  | gegenstandNichtErfasst
  /-- Kein Inlandsbezug (Abs 1 Z 2). -/
  | keinInlandsbezug
  deriving DecidableEq, Repr

/-- Befreiung nach Abs 2. -/
inductive Befreiung where
  /-- Lit a: zwischen Angehörigen bis 50 000 Euro (auch zusammengerechnet). -/
  | angehoerigeGrenze
  /-- Lit b: zwischen anderen Personen bis 15 000 Euro (auch zusammengerechnet). -/
  | andereGrenze
  /-- Lit c: Befreiung des § 15 ErbStG 1955. -/
  | erbStG15
  /-- Lit d: Stiftungseingangssteuergesetz. -/
  | stiftungseingang
  /-- Lit e: übliches Gelegenheitsgeschenk bis 1 000 Euro. -/
  | gelegenheitsgeschenk
  /-- Lit e: Hausrat einschließlich Wäsche und Kleidungsstücke. -/
  | hausrat
  deriving DecidableEq, Repr

/-- Ergebnis der Beurteilung nach § 121a Abs 1 und 2. -/
inductive Ergebnis where
  /-- § 121a greift nicht (Abs 1). -/
  | nichtErfasst (grund : Nichterfasst)
  /-- Erfasst, aber von der Anzeigepflicht befreit (Abs 2). -/
  | befreit (grund : Befreiung)
  /-- Anzeigepflichtig. -/
  | anzeigepflichtig
  deriving DecidableEq, Repr

/-- Abs 1: Vorgang und Gegenstand und Inlandsbezug erfüllt?
    @key 10003940/p121a/abs1/satz1
    @key 10003940/p121a/abs1/z1/satz1
    @key 10003940/p121a/abs1/z1/lita
    @key 10003940/p121a/abs1/z1/litb
    @key 10003940/p121a/abs1/z1/litc
    @key 10003940/p121a/abs1/z2 -/
def erfasst (e : Erwerb) : Option Nichterfasst :=
  if e.vorgang = .erwerbVonTodesWegen then some .keinVorgangUnterLebenden
  else if e.gegenstand = .grundstueck then some .gegenstandNichtErfasst
  else if !e.inlandsbezug then some .keinInlandsbezug
  else none

/-- Abs 2: die erste zutreffende Befreiung (in der Reihenfolge lit c, d, e, a und b), aus den einzelnen
    Merkmalen: `c` lit c, `d` lit d, `g` Gelegenheitsgeschenk, `h` Hausrat, `w` Wert (Cent), `v` Summe der
    zusammenzurechnenden Vorerwerbe (Cent).
    @key 10003940/p121a/abs2/satz1
    @key 10003940/p121a/abs2/lita/satz1
    @key 10003940/p121a/abs2/litb/satz1
    @key 10003940/p121a/abs2/litc
    @key 10003940/p121a/abs2/litd
    @key 10003940/p121a/abs2/lite -/
def befreiungAus (c d g h : Bool) (w v : Nat) (b : Beziehung) : Option Befreiung :=
  if c then some .erbStG15
  else if d then some .stiftungseingang
  else if g && decide (w ≤ 100000) then some .gelegenheitsgeschenk
  else if h then some .hausrat
  else if decide (w + v ≤ grenzeCent b) then
    some (if angehoerig b then .angehoerigeGrenze else .andereGrenze)
  else none

/-- Abs 2 für einen Erwerb. -/
def befreiung (e : Erwerb) : Option Befreiung :=
  befreiungAus e.befreitNachErbStG15 e.stiftungseingang e.gelegenheitsgeschenk e.hausrat e.wertCent
    (vorsumme e) e.beziehung

/-- § 121a Abs 1 und 2: Ist der Erwerb anzuzeigen? -/
def beurteile (e : Erwerb) : Ergebnis :=
  match erfasst e with
  | some g => .nichtErfasst g
  | none =>
    match befreiung e with
    | some b => .befreit b
    | none => .anzeigepflichtig

/-- Abs 4 Satz 2: Löst genau dieser Erwerb die Anzeigepflicht erstmals aus? Die Vorerwerbe für sich
    haben die Grenze noch nicht überschritten, mit diesem Erwerb ist sie überschritten.
    @key 10003940/p121a/abs4/satz2
    @key 10003940/p121a/abs2/s1 -/
def loestErstmalsAus (e : Erwerb) : Bool :=
  decide (vorsumme e ≤ grenzeCent e.beziehung) && decide (grenzeCent e.beziehung < zusammengerechnet e)

/-- Abs 4: Beginn der Anzeigefrist. Überschreitet der Erwerb die Betragsgrenze schon für sich allein, läuft
    seine eigene Frist ab seinem Erwerb (Satz 1). Entsteht die Pflicht erst durch Zusammenrechnung, beginnt
    die Frist mit dem Erwerb, der die Grenze erstmals überschreitet (Satz 2). `none`, wenn die Pflicht nicht
    besteht oder wenn sie nur durch Zusammenrechnung entstand und schon ein früherer Erwerb die Grenze
    überschritten hat (dessen Frist läuft; das Modell kennt ihn nicht).
    @key 10003940/p121a/abs4/satz1 -/
def fristBeginn (e : Erwerb) : Option Datum :=
  if beurteile e = .anzeigepflichtig &&
      (loestErstmalsAus e || decide (grenzeCent e.beziehung < e.wertCent)) then some e.erwerbstag
  else none

/-- Befund (Abs 4 Satz 1): Ein anzeigepflichtiger Erwerb, der die Betragsgrenze schon für sich allein
    überschreitet, löst immer seine eigene Dreimonatsfrist aus, auch wenn schon frühere Erwerbe die Grenze
    durch Zusammenrechnung überschritten haben. -/
theorem eigene_frist_bei_allein_ueber_grenze (e : Erwerb) (h : beurteile e = .anzeigepflichtig)
    (hg : grenzeCent e.beziehung < e.wertCent) : fristBeginn e = some e.erwerbstag := by
  simp [fristBeginn, h, hg]

/-- Abs 4 Satz 1: Letzter Tag der Anzeigefrist, drei Monate ab Erwerb (§ 108 Abs 2 und 3 BAO). -/
def fristEndeTag (k : Kalender) (beginn : Datum) : Tag := fristEnde k (.monate 3) beginn

/-- Abs 4: Ist die Anzeige am Tag `t` rechtzeitig? -/
def rechtzeitig (k : Kalender) (beginn : Datum) (t : Tag) : Bool := decide (t ≤ fristEndeTag k beginn)

/-! ## Anzeigepflichtige Personen (Abs 3) -/

/-- Mögliche Anzeigepflichtige (Abs 3). -/
inductive Person where
  /-- Erwerber. -/
  | erwerber
  /-- Geschenkgeber, Zuwendender bei freigebiger Zuwendung, Beschwerter bei Zweckzuwendung. -/
  | geschenkgeber
  /-- Rechtsanwalt oder Notar; `mitgewirkt`: beim Erwerb oder bei der Errichtung der Vertragsurkunde
      mitgewirkt, `beauftragt`: zur Erstattung der Anzeige beauftragt. -/
  | anwaltOderNotar (mitgewirkt beauftragt : Bool)
  /-- Jede andere Person. -/
  | dritter
  deriving DecidableEq, Repr

/-- Abs 3: Ist die Person zur Anzeige verpflichtet (zur ungeteilten Hand)?
    @key 10003940/p121a/abs3 -/
def verpflichtet : Person → Bool
  | .erwerber => true
  | .geschenkgeber => true
  | .anwaltOderNotar m b => m || b
  | .dritter => false

/-- Befund (Abs 3): Erwerber und Geschenkgeber sind gleich verpflichtet, ein Notar nur mit Mitwirkung oder
    Auftrag. Ein Dritter nie. -/
theorem verpflichtete_personen :
    verpflichtet .erwerber = true ∧ verpflichtet .geschenkgeber = true ∧
    verpflichtet (.anwaltOderNotar true false) = true ∧
    verpflichtet (.anwaltOderNotar false true) = true ∧
    verpflichtet (.anwaltOderNotar false false) = false ∧ verpflichtet .dritter = false := by
  decide

/-! ## Beweislast (Abs 8) -/

/-- Abs 8: Wird eine Schenkung behauptet, die entgegen Abs 1 bis 7 nicht angezeigt wurde, trägt der
    Abgabepflichtige die Beweislast. Im Modell: die Schenkung war anzeigepflichtig und wurde nicht
    angezeigt.
    @key 10003940/p121a/abs8 -/
def beweislastBeimAbgabepflichtigen (e : Erwerb) (angezeigt : Bool) : Bool :=
  decide (beurteile e = .anzeigepflichtig) && !angezeigt

/-! ## Sätze -/

/-- Hilfssatz: Der Wert ändert nichts an Abs 1 (Vorgang, Gegenstand, Inlandsbezug). -/
theorem erfasst_wert (e : Erwerb) (w : Nat) : erfasst { e with wertCent := w } = erfasst e := by
  simp [erfasst]

/-- Hilfssatz: Der Wert ändert nichts an den zusammenzurechnenden Vorerwerben. -/
theorem vorsumme_wert (e : Erwerb) (w : Nat) : vorsumme { e with wertCent := w } = vorsumme e := rfl

/-- Hilfssatz: Ein höherer Wert macht eine Befreiung nie erst möglich. -/
theorem befreiungAus_mono (c d g h : Bool) (w w' v : Nat) (b : Beziehung) (hw : w ≤ w')
    (H : befreiungAus c d g h w v b = none) : befreiungAus c d g h w' v b = none := by
  unfold befreiungAus at H ⊢
  by_cases hc : c = true
  · simp [hc] at H
  by_cases hd : d = true
  · simp [hc, hd] at H
  by_cases hg : (g && decide (w ≤ 100000)) = true
  · simp [hc, hd, hg] at H
  have hg' : (g && decide (w' ≤ 100000)) = false := by
    revert hg; cases g <;> simp; omega
  by_cases hh : h = true
  · simp [hc, hd, hg, hh] at H
  by_cases hz : decide (w + v ≤ grenzeCent b) = true
  · simp [hc, hd, hg, hh, hz] at H
  have hz' : decide (w' + v ≤ grenzeCent b) = false := by
    revert hz; simp; omega
  simp [hc, hd, hg', hh, hz']

/-- Befund: Wird ein Erwerb wertvoller (bei gleichen Vorerwerben und Merkmalen), bleibt er
    anzeigepflichtig, wenn er es schon war. -/
theorem mehr_wert_bleibt_anzeigepflichtig (e : Erwerb) (w : Nat) (h : e.wertCent ≤ w)
    (hp : beurteile e = .anzeigepflichtig) : beurteile { e with wertCent := w } = .anzeigepflichtig := by
  have h1 : erfasst e = none := by
    revert hp; simp only [beurteile]; cases erfasst e <;> simp
  have h2 : befreiung e = none := by
    revert hp; simp only [beurteile, h1]; cases befreiung e <;> simp
  have h3 : befreiung { e with wertCent := w } = none :=
    befreiungAus_mono _ _ _ _ _ _ _ _ h h2
  simp only [beurteile, erfasst_wert, h1, h3]

/-- Hilfssatz: Gibt es zwischen Angehörigen keine Befreiung (bei gleichen Merkmalen und gleicher
    Vorerwerbssumme), gibt es sie auch zwischen anderen Personen nicht. -/
theorem befreiungAus_sonstige (c d g h : Bool) (w v : Nat) (b : Beziehung) (hb : angehoerig b = true)
    (H : befreiungAus c d g h w v b = none) : befreiungAus c d g h w v .sonstige = none := by
  have e1 : grenzeCent b = 5000000 := by simp [grenzeCent, hb]
  have e2 : grenzeCent .sonstige = 1500000 := by simp [grenzeCent, angehoerig]
  unfold befreiungAus at H ⊢
  rw [e1] at H
  rw [e2]
  by_cases hc : c = true
  · simp [hc] at H
  by_cases hd : d = true
  · simp [hc, hd] at H
  by_cases hg : (g && decide (w ≤ 100000)) = true
  · simp [hc, hd, hg] at H
  by_cases hh : h = true
  · simp [hc, hd, hg, hh] at H
  have hz : decide (w + v ≤ 5000000) = false := by
    revert H; simp [hc, hd, hg, hh]
  have hz' : decide (w + v ≤ 1500000) = false := by
    revert hz; simp; omega
  simp [hc, hd, hg, hh, hz']

/-- Befund: Ohne Vorerwerbe ist ein Erwerb zwischen Angehörigen nur dann anzeigepflichtig, wenn
    derselbe Erwerb zwischen anderen Personen es auch wäre. -/
theorem angehoerige_nie_strenger (e : Erwerb) (hv : e.vorerwerbe = []) (hb : angehoerig e.beziehung = true)
    (hp : beurteile e = .anzeigepflichtig) :
    beurteile { e with beziehung := .sonstige } = .anzeigepflichtig := by
  have h1 : erfasst e = none := by
    revert hp; simp only [beurteile]; cases erfasst e <;> simp
  have h2 : befreiung e = none := by
    revert hp; simp only [beurteile, h1]; cases befreiung e <;> simp
  have hs : vorsumme { e with beziehung := .sonstige } = vorsumme e := by simp [vorsumme, hv]
  have h3 : befreiung { e with beziehung := .sonstige } = none := by
    unfold befreiung at h2 ⊢
    rw [hs]
    exact befreiungAus_sonstige _ _ _ _ _ _ _ hb h2
  have h4 : erfasst { e with beziehung := .sonstige } = none := by simpa [erfasst] using h1
  simp only [beurteile, h3, h4]

/-- Befund (Abs 1 Satz 1, Z 1): Ein Grundstück ist nie nach § 121a anzuzeigen (bei einer Schenkung unter
    Lebenden), gleich wie viel es wert ist. -/
theorem grundstueck_nicht_erfasst (e : Erwerb) (hv : e.vorgang ≠ .erwerbVonTodesWegen)
    (hg : e.gegenstand = .grundstueck) : beurteile e = .nichtErfasst .gegenstandNichtErfasst := by
  simp [beurteile, erfasst, hv, hg]

/-- Befund (Abs 1 Satz 1): Ein Erwerb von Todes wegen (Erbanfall, Vermächtnis) ist nie anzuzeigen. -/
theorem erbfall_nicht_erfasst (e : Erwerb) (hv : e.vorgang = .erwerbVonTodesWegen) :
    beurteile e = .nichtErfasst .keinVorgangUnterLebenden := by
  simp [beurteile, erfasst, hv]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Herta (Wohnsitz im Inland) schenkt ihrer Tochter am 10. 2. 2026 40 000 Euro Bargeld. -/
def tochter1 : Erwerb :=
  { vorgang := .schenkungUnterLebenden, gegenstand := .bargeldForderungenAnteile, wertCent := 4000000,
    beziehung := .verwandtGerade, inlandsbezug := true, erwerbstag := ⟨2026, 2, 10⟩ }

/-- Am 20. 10. 2026 schenkt sie ihr nochmals 30 000 Euro; der erste Erwerb ist ein Vorerwerb. -/
def tochter2 : Erwerb :=
  { tochter1 with wertCent := 3000000, erwerbstag := ⟨2026, 10, 20⟩,
                  vorerwerbe := [⟨⟨2026, 2, 10⟩, 4000000⟩] }

/-- Am 20. 11. 2026 schenkt sie ihr nochmals 80 000 Euro; die beiden früheren Erwerbe sind Vorerwerbe. -/
def tochter3 : Erwerb :=
  { tochter1 with wertCent := 8000000, erwerbstag := ⟨2026, 11, 20⟩,
                  vorerwerbe := [⟨⟨2026, 2, 10⟩, 4000000⟩, ⟨⟨2026, 10, 20⟩, 3000000⟩] }

/-- Nicht-Leerheit und Befund: 40 000 Euro für sich sind befreit (lit a), mit den 30 000 Euro binnen eines
    Jahres sind es 70 000 Euro: anzeigepflichtig, und die Frist beginnt mit dem zweiten Erwerb. Liegt der
    zweite Erwerb erst mehr als ein Jahr nach dem ersten (1. 3. 2027), ist er wieder befreit. Ein dritter
    Erwerb von 80 000 Euro am 20. 11. 2026 überschreitet die Grenze für sich allein und hat seine eigene
    Frist, obwohl die Grenze schon durch die beiden ersten überschritten war; ein dritter von 10 000 Euro
    nicht (die Frist des zweiten gilt). -/
theorem zusammenrechnung_loest_aus :
    beurteile tochter1 = .befreit .angehoerigeGrenze ∧ fristBeginn tochter1 = none ∧
    zusammengerechnet tochter2 = 7000000 ∧ beurteile tochter2 = .anzeigepflichtig ∧
    fristBeginn tochter2 = some ⟨2026, 10, 20⟩ ∧
    beurteile { tochter2 with erwerbstag := ⟨2027, 3, 1⟩ } = .befreit .angehoerigeGrenze ∧
    beurteile tochter3 = .anzeigepflichtig ∧ fristBeginn tochter3 = some ⟨2026, 11, 20⟩ ∧
    fristBeginn { tochter3 with wertCent := 1000000 } = none := by
  decide

/-- Dieselben Beträge an einen Fremden (etwa den Nachbarn): schon 17 000 Euro in fünf Jahren sind
    anzeigepflichtig, 12 000 Euro für sich nicht (lit b). -/
theorem fremder_grenze_15000 :
    let n1 : Erwerb := { tochter1 with beziehung := .sonstige, wertCent := 1200000 }
    let n2 : Erwerb := { n1 with wertCent := 500000, erwerbstag := ⟨2028, 6, 1⟩,
                                 vorerwerbe := [⟨⟨2026, 2, 10⟩, 1200000⟩] }
    beurteile n1 = .befreit .andereGrenze ∧ beurteile n2 = .anzeigepflichtig ∧
    beurteile { n2 with beziehung := .verwandtGerade } = .befreit .angehoerigeGrenze := by
  decide

/-- Nicht-Leerheit der übrigen Ausgänge: Grundstück, Erbfall, kein Inlandsbezug (nicht erfasst);
    Gelegenheitsgeschenk bis 1 000 Euro, Hausrat, lit c und lit d (befreit). Ein Gelegenheitsgeschenk
    über 1 000 Euro (1 500 Euro) zählt nicht nach lit e, ist aber noch unter der Grenze der lit b. -/
theorem weitere_ausgaenge :
    beurteile { tochter1 with gegenstand := .grundstueck } = .nichtErfasst .gegenstandNichtErfasst ∧
    beurteile { tochter1 with vorgang := .erwerbVonTodesWegen } = .nichtErfasst .keinVorgangUnterLebenden ∧
    beurteile { tochter1 with inlandsbezug := false } = .nichtErfasst .keinInlandsbezug ∧
    beurteile { tochter1 with beziehung := .sonstige, wertCent := 90000, gelegenheitsgeschenk := true }
      = .befreit .gelegenheitsgeschenk ∧
    beurteile { tochter1 with beziehung := .sonstige, wertCent := 150000, gelegenheitsgeschenk := true }
      = .befreit .andereGrenze ∧
    beurteile { tochter1 with hausrat := true } = .befreit .hausrat ∧
    beurteile { tochter1 with befreitNachErbStG15 := true } = .befreit .erbStG15 ∧
    beurteile { tochter1 with stiftungseingang := true } = .befreit .stiftungseingang ∧
    beurteile { tochter1 with gegenstand := .betrieb, wertCent := 5000001 } = .anzeigepflichtig := by
  decide

/-- Befund (Abs 4 mit § 108 BAO): Die Dreimonatsfrist ab dem 20. 10. 2026 endet am 20. 1. 2027. Ein Erwerb
    am 30. 11. 2026 hätte rechnerisch am 28. 2. 2027 (Klemmung am Monatsende) geendet; das ist ein Sonntag,
    also endet die Frist am Montag, dem 1. 3. 2027. Eine Anzeige am 21. 1. 2027 ist verspätet. -/
theorem frist_beispiele :
    fristEndeTag {} ⟨2026, 10, 20⟩ = tagNr 2027 1 20 ∧
    fristEndeTag {} ⟨2026, 11, 30⟩ = tagNr 2027 3 1 ∧
    rechtzeitig {} ⟨2026, 10, 20⟩ (tagNr 2027 1 20) = true ∧
    rechtzeitig {} ⟨2026, 10, 20⟩ (tagNr 2027 1 21) = false := by
  decide

/-- Beweislast (Abs 8): Die nicht angezeigte, anzeigepflichtige Schenkung trifft der Abgabepflichtige;
    war sie angezeigt oder befreit, gilt die Regel nicht. -/
theorem beweislast_beispiele :
    beweislastBeimAbgabepflichtigen tochter2 false = true ∧
    beweislastBeimAbgabepflichtigen tochter2 true = false ∧
    beweislastBeimAbgabepflichtigen tochter1 false = false := by
  decide

end AustrianLawLean.BAO.Schenkungsmeldung
