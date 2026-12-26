import AustrianLawLean.NoeGVG.Verfahren

/-!
# NÖ GVG 2007: ausländische Personen, Gleichstellung und Genehmigungspflicht (§§ 3 Z 6, 15, 17, 18, 19)

Fassung: RIS, NÖ Grundverkehrsgesetz 2007, Gesetzesnummer `20001061`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 3 (`LNO40041027`), § 15 (`LNO40012345`), § 17 (`LNO40012347`), § 18 (`LNO40041042`),
§ 19 (`LNO40012349`).

Zitate:
* **§ 3 Z 6 lit a:** „natürliche Personen, die nicht die österreichische Staatsbürgerschaft besitzen“
* **§ 15 Z 1:** „Staatsangehörige , die aufgrund des Völker- oder Gemeinschaftsrechtes österreichischen Staatsangehörigen
  gleichgestellt sind“
* **§ 17 Abs 2:** „Andere Rechtsgeschäfte bedürfen der grundverkehrsbehördlichen Genehmigung, wenn durch sie derselbe
  wirtschaftliche Zweck erreicht wird“

## Rechtsprechung

* VwGH 19. 3. 2026, Ra 2025/11/0118, `ECLI:AT:VWGH:2026:RA2025110118.L01`: Die Anforderungen der § 19 Z 3 (lit a oder
  lit b) sind »eine unabdingbare Voraussetzung für die grundverkehrsbehördliche Genehmigung« (Satz
  `ohne_interesse_und_wohnsitz_nie`).
* Zu § 19 auch `ECLI:AT:VWGH:2026:RA2025110118.L03` (das Wohnbedürfnis kann anders gedeckt werden als durch den Kauf
  eines Eigenheims); die Wertung des Landesinteresses bleibt eine Eingabe.

## Geltungsbeginn

Die Funktionen geben für Verträge vor dem 7. Mai 2019 `none` (`Verfahren.novelle2019`, § 39 Abs 3: auf früher geschlossene
Rechtsgeschäfte ist die frühere Fassung anzuwenden).

## Lesarten

* „Überwiegend“ und „in der Mehrheit“ heißt mehr als die Hälfte.
* Alle Funktionen setzen Rechtsgeschäfte unter Lebenden voraus (§ 17 Abs 1).
* § 15 Z 2: Ohne die eidesstattliche Erklärung gegenüber dem Grundbuchsgericht (oder in der Vertragsurkunde) gilt die
  Ausnahme nicht; das Modell verlangt beides, Freiheit und Erklärung.
* § 17 Abs 2: Ob derselbe wirtschaftliche Zweck erreicht wird, ist eine Wertung.

## Befunde

* Ein gewöhnlicher Mietvertrag einer ausländischen Person braucht keine Genehmigung, außer er verschafft eine Stellung wie einem Eigentümer oder Wohnberechtigten
  (§ 17 Abs 1 Z 2) oder erreicht denselben wirtschaftlichen Zweck (§ 17 Abs 2).
* Ohne Interesse des Landes oder einer Gemeinde und ohne zehn Jahre Hauptwohnsitz ist § 19 nie erfüllt
  (`ohne_interesse_und_wohnsitz_nie`).

## Nicht modelliert

* §§ 16 (Verordnung über gleichgestellte Staaten), 20 (Zuständigkeit), 22 bis 24 (Verfahren: `NoeGVG.Verfahren`).
* § 18 Abs 2 (Umgehungshandlungen) ist nur Verbot ohne eigene Rechtsfolge.
* @nicht-modelliert p3/t1: Einleitungssatz.
* @nicht-modelliert p3/z1: land- und forstwirtschaftliches Grundstück, für die anderen Abschnitte.
* @nicht-modelliert p3/z2: Landwirt, für die anderen Abschnitte.
* @nicht-modelliert p3/z3: Betrieb, für die anderen Abschnitte.
* @nicht-modelliert p3/z4: Interessent, für das Interessentenverfahren.
* @nicht-modelliert p3/litc: Förderungsfonds und Grundbesitz, für die anderen Abschnitte.
* @nicht-modelliert p19/z1: bereits modelliert in `NoeGVG.Verfahren.keinHindernisParagraph19`.
* @nicht-modelliert p19/z2: bereits modelliert in `NoeGVG.Verfahren.keinHindernisParagraph19`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Z 6, 15, 17, 19 NÖ GVG (Ausländer, Gleichstellung, Genehmigung) | `ohne_interesse_und_wohnsitz_nie`

namespace AustrianLawLean.NoeGVG.Auslaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NoeGVG.Verfahren (novelle2019 Auslaender keinHindernisParagraph19 Ausnahme18 genehmigungsfrei18)

/-! ## Ausländische Person (§ 3 Z 6) -/

/-- § 3 Z 6 lit a bis e; Anteile in Hundertstelprozent (5000 ist die Hälfte). -/
inductive Erwerber where
  | mensch (oesterreicher : Bool)
  /-- lit b: juristische Person; `sitzImAusland` oder überwiegend ausländischer Besitz der Anteile. -/
  | juristisch (sitzImAusland : Bool) (auslandsAnteile : Nat)
  /-- lit c: eingetragene Personengesellschaft. -/
  | personengesellschaft (auslandsVermoegen : Nat)
  /-- lit d: Verein. -/
  | verein (auslaendischeMitglieder : Nat)
  /-- lit e: Stiftung oder Fonds; `auslaendischeVerwaltung`: Verwaltung ausschließlich oder überwiegend ausländisch. -/
  | stiftung (auslandsBeguenstigt : Nat) (auslaendischeVerwaltung : Bool)
  deriving DecidableEq, Repr

/-- § 3 Z 6: Ist der Erwerber eine ausländische Person?
    @key p3/z6 -/
def istAuslaendisch : Erwerber → Bool
  | .mensch oe => !oe
  | .juristisch sitz anteile => sitz || decide (5000 < anteile)
  | .personengesellschaft v => decide (5000 < v)
  | .verein m => decide (5000 < m)
  | .stiftung b verwaltung => decide (5000 < b) || verwaltung

/-- § 3 Z 6 lit b bis e: Die Hälfte genügt nicht, eine überwiegend ausländische Verwaltung der Stiftung schon. -/
theorem haelfte_genuegt_nicht : istAuslaendisch (.juristisch false 5000) = false
    ∧ istAuslaendisch (.verein 5000) = false ∧ istAuslaendisch (.personengesellschaft 5000) = false
    ∧ istAuslaendisch (.stiftung 5000 false) = false ∧ istAuslaendisch (.stiftung 0 true) = true
    ∧ istAuslaendisch (.juristisch false 5100) = true := by decide

/-! ## Gleichstellung (§ 15) -/

/-- § 15: die Umstände. -/
structure Gleichstellung where
  /-- Z 1: aufgrund des Völker- oder Gemeinschaftsrechts gleichgestellter Staatsangehöriger. -/
  staatsangehoerigGleichgestellt : Wertung
  /-- Z 2: juristische Person, Personengesellschaft, Verein, Stiftung oder Fonds beruft sich auf Niederlassungs-,
  Dienstleistungs- oder Kapitalverkehrsfreiheit. -/
  freiheitBerufen : Bool
  /-- Z 2: eidesstattliche Erklärung vor dem Grundbuchsgericht (oder in der Vertragsurkunde). -/
  erklaerung : Bool

/-- § 15: Gelten die Bestimmungen über ausländische Personen nicht?
    @key p15 -/
def gleichgestellt (mensch : Bool) (g : Gleichstellung) : Wertung :=
  if mensch then g.staatsangehoerigGleichgestellt
  else if g.freiheitBerufen && g.erklaerung then .ja else .nein

/-- § 15 Z 2: Ohne Erklärung nützt die Berufung auf eine Freiheit nicht. -/
theorem erklaerung_noetig (w : Wertung) : gleichgestellt false ⟨w, true, false⟩ = .nein
    ∧ gleichgestellt false ⟨w, true, true⟩ = .ja ∧ gleichgestellt true ⟨w, false, false⟩ = w := by
  simp [gleichgestellt]

/-! ## Genehmigungspflicht (§§ 17, 18) -/

/-- § 17 Abs 1: Art des Rechtserwerbs. -/
inductive Art where
  /-- Z 1: Eigentum. -/
  | eigentum
  /-- Z 2: Fruchtgenuss, Gebrauch, Wohnung oder ähnliche Überlassung. -/
  | nutzungsrecht
  /-- Z 3: Baurecht oder Bauwerk auf fremdem Grund. -/
  | baurecht
  /-- Ein anderes Rechtsgeschäft (etwa ein gewöhnlicher Mietvertrag). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 2: Fällt das Geschäft darunter? Andere Rechtsgeschäfte nur bei demselben wirtschaftlichen Zweck.
    @key p17/abs1 -/
def artPflichtig : Art → Wertung → Wertung
  | .anderes, derselbeZweck => derselbeZweck
  | _, _ => .ja

/-- § 17 Abs 2: Umgehungsgeschäfte zählen, sonstige nicht (ausgewiesen: folgt unmittelbar aus der Definition).
    @key p17/abs2 -/
theorem umgehung (w : Wertung) : artPflichtig .anderes w = w ∧ artPflichtig .eigentum w = .ja := by
  exact ⟨rfl, rfl⟩

/-- §§ 17 und 18: Braucht der Erwerb die Genehmigung der Landesregierung? `frei` sind die Ausnahmen des § 18
    (`Verfahren.genehmigungsfrei18`); Z 4 (Liegenschaftsteilung) befreit nur die Übertragung von Eigentum. `stichtag` ist der Vertragstag; `none` vor dem 7. Mai 2019.
    @key p17/abs1 -/
def genehmigungNoetig (stichtag : Datum) (e : Erwerber) (g : Gleichstellung) (art : Art) (derselbeZweck : Wertung)
    (verhaeltnis : Ausnahme18) : Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else if !istAuslaendisch e || genehmigungsfrei18 
      { verhaeltnis with stichtag := stichtag, liegenschaftsteilung := verhaeltnis.liegenschaftsteilung && art == .eigentum } then some .nein
  else some (Wertung.und (artPflichtig art derselbeZweck)
    (Wertung.nicht (gleichgestellt (match e with | .mensch _ => true | _ => false) g)))

/-- Inländer und Ausnahmen nach § 18 brauchen nie eine Genehmigung. -/
theorem frei_wenn (stichtag : Datum) (e : Erwerber) (g : Gleichstellung) (art : Art) (z : Wertung) (v : Ausnahme18)
    (hs : Datum.lt stichtag novelle2019 = false) (h : istAuslaendisch e = false ∨ genehmigungsfrei18 
      { v with stichtag := stichtag, liegenschaftsteilung := v.liegenschaftsteilung && art == .eigentum } = true) :
    genehmigungNoetig stichtag e g art z v = some .nein := by
  unfold genehmigungNoetig
  rcases h with h | h <;> simp [hs, h]

/-- Kein Verhältnis nach § 18. -/
def fremd : Ausnahme18 := ⟨false, none, false, none, ⟨2026, 3, 2⟩, false, false, false⟩

/-- Beispiel: Ein US-Bürger kauft ein Haus (Genehmigung), mietet gewöhnlich (keine) und kauft mit seiner österreichischen
    Ehefrau gemeinsam (keine). -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, false, false⟩ .eigentum .nein fremd = some .ja
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, false, false⟩ .anderes .nein fremd = some .nein
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, false, false⟩ .eigentum .nein
        ⟨true, none, false, none, ⟨2026, 3, 2⟩, false, false, false⟩ = some .nein
    ∧ genehmigungNoetig ⟨2019, 5, 6⟩ (.mensch false) ⟨.nein, false, false⟩ .eigentum .nein fremd = none
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.offen, false, false⟩ .eigentum .nein fremd = some .offen := by
  decide +kernel

/-- Beispiel zu `frei_wenn`. -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch true) ⟨.offen, false, false⟩ .eigentum .offen fremd = some .nein :=
  frei_wenn _ _ _ _ _ _ (by decide +kernel) (Or.inl rfl)

/-! ## Die Voraussetzung des § 19 Z 3 -/

/-- § 19 Z 3 und VwGH Ra 2025/11/0118 (`ECLI:AT:VWGH:2026:RA2025110118.L01`): Ohne Interesse des Landes
    oder einer Gemeinde und ohne zehn Jahre Hauptwohnsitz ist § 19 nie erfüllt, mag auch sonst nichts entgegenstehen.
    @key p19/t1 -/
theorem ohne_interesse_und_wohnsitz_nie (a : Auslaender) (h1 : a.landesinteresse = .nein) (h2 : a.hauptwohnsitzJahre < 10) :
    keinHindernisParagraph19 a = .nein := by
  have h3 : ¬ 10 ≤ a.hauptwohnsitzJahre := by omega
  unfold keinHindernisParagraph19
  split
  · rfl
  · simp [h1, Wertung.und, Wertung.nicht]
    cases a.interessenBeeintraechtigt <;> rfl

/-- Beispiel zu `ohne_interesse_und_wohnsitz_nie`: neun Jahre Hauptwohnsitz, unbescholten, ohne Landesinteresse. -/
example : keinHindernisParagraph19 ⟨.nein, 0, false, .nein, 9⟩ = .nein :=
  ohne_interesse_und_wohnsitz_nie _ rfl (by decide)

/-- § 18 Abs 1 Z 4: Die Liegenschaftsteilung befreit die Übertragung von Eigentum, nicht das Baurecht. -/
example : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, false, false⟩ .eigentum .nein
        { fremd with liegenschaftsteilung := true } = some .nein
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, false, false⟩ .baurecht .nein
        { fremd with liegenschaftsteilung := true } = some .ja := by
  decide +kernel

end AustrianLawLean.NoeGVG.Auslaender
