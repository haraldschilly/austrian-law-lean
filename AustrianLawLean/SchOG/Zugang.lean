import AustrianLawLean.SchUG.Aufsteigen

/-!
# Zugang zur Schule: Ablehnung der Aufnahme, Mittelschule, AHS, berufsbildende mittlere Schule (§§ 4, 21c, 40, 55 SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer
10009265): § 4 (`NOR40216780`), § 21c (`NOR40275489`), § 40 (`NOR40247631`; ab 1. September 2027 `NOR40275493`, dort ist
nur Abs 6 geändert, siehe `SchOG.Fassung2027`), § 55 (`NOR40212173`).

Zitate:
* **§ 4 Abs 2 SchOG:** „Die Aufnahme eines Schülers in eine öffentliche Schule darf nur abgelehnt werden, a) wenn
  der Schüler die schulrechtlichen Aufnahmsbedingungen nicht erfüllt; b) wenn der Schüler dem für die Schule
  vorgesehenen Schulsprengel nicht angehört; c) wenn für die Schule kein Schulsprengel vorgesehen ist, wegen
  Überfüllung der Schule.“
* **§ 4 Abs 4 SchOG:** „(Grundsatzbestimmung) Die Bestimmungen des Abs. 1 und 2 gelten für öffentliche
  Pflichtschulen, die keine Praxisschulen gemäß § 33a Abs. 1 sind, als Grundsatzbestimmungen.“
* **§ 21c Abs 1 SchOG:** „Die Aufnahme in die Mittelschule setzt den erfolgreichen Abschluss der 4. Stufe der
  Volksschule voraus. Die Aufnahme von Schülern mit sonderpädagogischem Förderbedarf setzt den Besuch der 4. Stufe
  der Volksschule oder der entsprechenden Stufe der Sonderschule voraus.“
* **§ 21c Abs 2 SchOG:** „Die Aufnahme in eine Mittelschule unter besonderer Berücksichtigung der musischen, der
  sportlichen oder der englischsprachigen Ausbildung setzt die im Hinblick auf die besondere Aufgabe der Sonderform
  erforderliche Eignung voraus, die durch eine Eignungsprüfung festzustellen ist.“
* **§ 21c Abs 3 SchOG:** „Eine Feststellung gemäß § 28 Abs. 2 des Schulunterrichtsgesetzes ersetzt den
  erfolgreichen Abschluss der 4. Stufe der Volksschule gemäß Abs. 1 erster Satz.“
* **§ 40 Abs 1 SchOG:** „Die Aufnahme in die 1. Klasse der allgemeinbildenden höheren Schule setzt voraus, daß die
  vierte Stufe der Volksschule erfolgreich abgeschlossen wurde und die Beurteilung in Deutsch, Lesen, Schreiben
  sowie Mathematik für die vierte Schulstufe mit „Sehr gut“ oder „Gut“ erfolgte; die Beurteilung mit
  „Befriedigend“ in diesen Pflichtgegenständen steht der Aufnahme nicht entgegen, sofern die Schulkonferenz der
  Volksschule feststellt, daß der Schüler auf Grund seiner sonstigen Leistungen mit großer Wahrscheinlichkeit den
  Anforderungen der allgemeinbildenden höheren Schule genügen wird. Aufnahmsbewerber, die diese Voraussetzung nicht
  erfüllen, haben eine Aufnahmsprüfung abzulegen. Abweichend von den vorstehenden Bestimmungen setzt die Aufnahme
  von Schülern mit sonderpädagogischem Förderbedarf den Besuch der 4. Stufe der Volksschule oder der entsprechenden
  Stufe der Sonderschule für die Aufnahme in die 1. Klasse der allgemeinbildenden höheren Schule voraus.“
* **§ 40 Abs 4 SchOG:** „Schüler der Volksschuloberstufe haben vor Aufnahme in die allgemeinbildende höhere Schule
  eine Aufnahmsprüfung abzulegen.“
* **§ 55 Abs 1 SchOG:** „Voraussetzung für die Aufnahme in eine berufsbildende mittlere Schule ist der erfolgreiche
  Abschluss der 8. Schulstufe. Abweichend davon setzt die Aufnahme in die einjährige Fachschule für wirtschaftliche
  Berufe für Schülerinnen und Schüler mit sonderpädagogischem Förderbedarf den Besuch der 8. Schulstufe der
  Volksschule oder der Sonderschule oder der Mittelschule voraus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH zu `SchOG §4` (drei Rechtssätze), zu `SchOG §40` (zwei Rechtssätze), zu `SchOG §21c`
(null Treffer); VfGH zu `SchOG §4` und `SchOG §40` (null Treffer).
* **VwGH 93/10/0071 (28. 6. 1993), Rechtssatz** (`ECLI:AT:VWGH:1993:1993100071.X02`): „Die Gründe, aus denen die
  Aufnahme in eine bestimmte Schule verweigert werden kann, sind im SchUG und im SchOG 1962 erschöpfend aufgezählt.“
  Das trägt `ohne_grund_keine_ablehnung`.
* **VwGH 93/10/0071, Rechtssatz** (`ECLI:AT:VWGH:1993:1993100071.X03`): „Der Umstand, daß für eine bestimmte Schule
  kein Schulsprengel besteht, stellt keinen Grund für die Verweigerung der Aufnahme in diese Schule dar, sondern
  berechtigt nach § 4 Abs 2 lit c SchOG 1962 nur iZm der Überfüllung der Schule zur Ablehnung der Aufnahme.“ Das
  trägt `kein_sprengel_allein_kein_grund`.
* **VwGH 2011/10/0173 (27. 3. 2014), Rechtssatz** (`ECLI:AT:VWGH:2014:2011100173.X01`): Die für die Aufnahme in die erste
  Klasse einer allgemeinbildenden höheren Schule „vorgesehenen Voraussetzungen gemäß § 28 Abs. 1 erster und zweiter
  Satz SchUG 1986 finden nur dann keine Anwendung, wenn es sich um die Aufnahme eines Schülers mit
  sonderpädagogischem Förderbedarf in eine Unterstufe einer allgemeinbildenden höheren Schule auf Grund des § 8a
  Abs. 1 SchPflG 1985 handelt. Diesfalls genügt gemäß § 40 Abs. 1 letzter Satz SchOG 1962 als Voraussetzung der
  Besuch der 4. Stufe der Volksschule oder der entsprechenden Stufe der Sonderschule.“ Das trägt die Bedingung
  `aufGrundSchPflG8a` in `ahsErsteKlasse` (`sonderpaed_ohne_8a_normal`).

## Befunde

* **Überfüllung nur ohne Schulsprengel (`ueberfuellung_nur_ohne_sprengel`, `sprengelangehoerig_nie_abzulehnen`):** Wer
  die Aufnahmsbedingungen erfüllt und dem vorgesehenen Schulsprengel angehört, darf auch bei überfüllter Schule nicht
  abgelehnt werden: Die Überfüllung ist nach dem Wortlaut („nur“) allein bei Schulen ohne Schulsprengel ein Grund.
* **Ein Befriedigend hängt an der Schulkonferenz (`befriedigend_ohne_konferenz`, `befriedigend_mit_konferenz`):** Mit
  „Befriedigend“ in Deutsch (mit Lesen und Schreiben) oder Mathematik in der 4. Schulstufe führt der Weg in die AHS
  nur über die Feststellung der Schulkonferenz; ohne sie bleibt die Aufnahmsprüfung. Die Mittelschule kennt keine
  Aufnahmsprüfung (`mittelschule_ohne_pruefung`): wer die 4. Stufe der Volksschule geschafft hat, wird aufgenommen.
* **Die Beurteilungsgrenze liegt zwischen „Gut“ und „Befriedigend“ (`ahs_grenze_gut_befriedigend`):** Genau an der Note
  „Gut“ endet die Aufnahme ohne weitere Voraussetzung, und mit „Genügend“ bleibt nur die Aufnahmsprüfung, auch bei
  befürwortender Schulkonferenz.

**Annahmen:** (1) „Deutsch, Lesen, Schreiben“ in § 40 Abs 1 wird als eine Note (`deutsch`) modelliert; das Gesetz nennt
die drei Wörter in einer Aufzählung, wie sie der Lehrplan der Volksschule als Pflichtgegenstände führt, ist hier nicht
geprüft. (2) Wer die 4. Stufe der Volksschule nicht erfolgreich abgeschlossen hat, erfüllt „diese Voraussetzung“
nicht und hat nach dem Wortlaut („Aufnahmsbewerber, die diese Voraussetzung nicht erfüllen, haben eine Aufnahmsprüfung
abzulegen“) die Aufnahmsprüfung abzulegen; ob die Aufnahmsprüfung auch den fehlenden Abschluss ersetzen kann, sagt
das Gesetz nicht (Lesart, keine Rechtsprechung gefunden). (3) Das Gesetz verlangt nicht, dass die Schulkonferenz
mehrere Fächer einzeln prüft; `schulkonferenzBefuerwortet` ist ein einziger Parameter (unbestimmter Rechtsbegriff
„mit großer Wahrscheinlichkeit“). (4) Der Ersatz nach § 21c Abs 3 gilt wörtlich nur für den ersten Satz des Abs 1, nicht für
Schüler mit sonderpädagogischem Förderbedarf (zweiter Satz).

## Nicht modelliert

* Die Aufnahmsprüfung selbst (Inhalt, Termin, Wiederholung: das Schulunterrichtsgesetz), die Landes-Ausführungsgesetze
  zu den Schulsprengeln (wer einem Schulsprengel angehört, ist Landesrecht; das Modell nimmt es als Eingabe), die
  Aufnahme in Sonderformen der AHS (§ 40 Abs 6), Aufnahme in die Übergangsstufe (§ 40 Abs 5), Privatschulen
  (§ 4 Abs 3), die Feststellung nach § 28 Abs 2 SchUG und der Begriff „Aufnahmsbedingungen“ (Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Zugang

open AustrianLawLean.SchUG.Aufsteigen (Note)

/-! ## § 4 Abs 2: Ablehnung der Aufnahme -/

/-- Lage der Bewerbung zum Schulsprengel (Landesrecht, als Eingabe): für die Schule ist keiner vorgesehen, oder
    einer ist vorgesehen und der Schüler gehört ihm an bzw. nicht an. -/
inductive Sprengel where
  | keiner
  | angehoerig
  | nichtAngehoerig
  deriving DecidableEq, Repr

/-- Die drei Ablehnungsgründe des § 4 Abs 2 lit a bis c. -/
inductive Ablehnungsgrund where
  | aufnahmsbedingung
  | sprengel
  | ueberfuellung
  deriving DecidableEq, Repr

/-- Eine Bewerbung um Aufnahme in eine öffentliche Schule (alle Felder ohne Voreinstellung). -/
structure Bewerbung where
  /-- Erfüllt der Schüler die schulrechtlichen Aufnahmsbedingungen (lit a)? -/
  erfuelltAufnahmsbedingungen : Bool
  /-- Lage zum Schulsprengel (lit b, c). -/
  sprengel : Sprengel
  /-- Ist die Schule überfüllt (lit c)? -/
  ueberfuellt : Bool

/-- § 4 Abs 2 lit a bis c: die Gründe, aus denen die Aufnahme abgelehnt werden darf. lit a: Aufnahmsbedingungen nicht
    erfüllt; lit b: ein Schulsprengel ist vorgesehen und der Schüler gehört ihm nicht an; lit c: für die Schule ist kein
    Schulsprengel vorgesehen und die Schule ist überfüllt. -/
def ablehnungsgruende (b : Bewerbung) : List Ablehnungsgrund :=
  (if !b.erfuelltAufnahmsbedingungen then [Ablehnungsgrund.aufnahmsbedingung] else []) ++
  (if b.sprengel == Sprengel.nichtAngehoerig then [Ablehnungsgrund.sprengel] else []) ++
  (if b.sprengel == Sprengel.keiner && b.ueberfuellt then [Ablehnungsgrund.ueberfuellung] else [])

/-- § 4 Abs 2: Darf die Aufnahme abgelehnt werden? Nur, wenn mindestens ein Grund vorliegt. -/
def darfAblehnen (b : Bewerbung) : Bool := !(ablehnungsgruende b).isEmpty

/-- Befund (VwGH 93/10/0071, Rechtssatz X02, Gründe erschöpfend aufgezählt): Liegt keiner der drei Gründe vor, darf die
    Aufnahme nicht abgelehnt werden. *Ausgewiesen:* entfaltet die Definition `darfAblehnen`; der Satz des VwGH steckt in der Liste der Gründe. -/
theorem ohne_grund_keine_ablehnung (b : Bewerbung) (h : ablehnungsgruende b = []) :
    darfAblehnen b = false := by
  simp [darfAblehnen, h]

/-- Befund (VwGH 93/10/0071, Rechtssatz X03): Ein fehlender Schulsprengel allein ist kein Ablehnungsgrund; ohne
    Überfüllung und bei erfüllten Aufnahmsbedingungen darf nicht abgelehnt werden. -/
theorem kein_sprengel_allein_kein_grund :
    darfAblehnen { erfuelltAufnahmsbedingungen := true, sprengel := .keiner, ueberfuellt := false } = false := by
  decide

/-- Befund: Die Überfüllung ist nur bei Schulen ohne Schulsprengel ein Grund (lit c). -/
theorem ueberfuellung_nur_ohne_sprengel (b : Bewerbung) (h : b.sprengel ≠ Sprengel.keiner) :
    Ablehnungsgrund.ueberfuellung ∉ ablehnungsgruende b := by
  obtain ⟨a, s, u⟩ := b
  cases s <;> simp_all [ablehnungsgruende] <;> cases a <;> simp

/-- Befund: Wer die Aufnahmsbedingungen erfüllt und dem vorgesehenen Schulsprengel angehört, darf auch bei überfüllter
    Schule nicht abgelehnt werden. -/
theorem sprengelangehoerig_nie_abzulehnen (ue : Bool) :
    darfAblehnen { erfuelltAufnahmsbedingungen := true, sprengel := .angehoerig, ueberfuellt := ue } = false := by
  cases ue <;> decide

/-- Beispiele für jeden Ausgang und jeden Grund: nicht erfüllte Bedingung, fremder Sprengel, Überfüllung ohne
    Sprengel. -/
theorem ablehnung_beispiele :
    ablehnungsgruende { erfuelltAufnahmsbedingungen := false, sprengel := .angehoerig, ueberfuellt := false } =
      [.aufnahmsbedingung] ∧
    ablehnungsgruende { erfuelltAufnahmsbedingungen := true, sprengel := .nichtAngehoerig, ueberfuellt := false } =
      [.sprengel] ∧
    ablehnungsgruende { erfuelltAufnahmsbedingungen := true, sprengel := .keiner, ueberfuellt := true } =
      [.ueberfuellung] ∧
    darfAblehnen { erfuelltAufnahmsbedingungen := true, sprengel := .angehoerig, ueberfuellt := true } = false := by
  decide

/-! ## Gemeinsamer Ergebnistyp der Aufnahmsvoraussetzungen -/

/-- Ergebnis der Prüfung der Aufnahmsvoraussetzungen. „Nicht erfüllt“ heißt nicht „zulässig“ und nicht „Prüfung
    abzulegen“; eine abzulegende Prüfung ist ein eigener Ausgang. -/
inductive Ergebnis where
  /-- Die Voraussetzungen sind erfüllt. -/
  | erfuellt
  /-- Es ist eine Aufnahmsprüfung abzulegen (§ 40). -/
  | aufnahmsprueungAbzulegen
  /-- Es ist eine Eignungsprüfung abzulegen (§ 21c Abs 2). -/
  | eignungspruefungAbzulegen
  /-- Die Voraussetzungen sind nicht erfüllt und das Gesetz sieht hier keine Prüfung als Ersatz vor. -/
  | nichtErfuellt
  deriving DecidableEq, Repr

/-- Stand einer Eignungsprüfung. -/
inductive Pruefung where
  | nichtAbgelegt
  | bestanden
  | nichtBestanden
  deriving DecidableEq, Repr

/-! ## § 21c: Mittelschule -/

/-- Eine Bewerbung um Aufnahme in die Mittelschule (alle Felder ohne Voreinstellung). -/
structure MsBewerber where
  /-- 4. Stufe der Volksschule erfolgreich abgeschlossen. -/
  vierteStufeErfolgreich : Bool
  /-- Sonderpädagogischer Förderbedarf. -/
  sonderpaedagogisch : Bool
  /-- 4. Stufe der Volksschule oder entsprechende Stufe der Sonderschule besucht. -/
  vierteStufeBesucht : Bool
  /-- Feststellung nach § 28 Abs 2 SchUG liegt vor. -/
  feststellungSchUG28Abs2 : Bool
  /-- Sonderform mit musischer, sportlicher oder englischsprachiger Ausbildung. -/
  sonderform : Bool
  /-- Stand der Eignungsprüfung. -/
  eignung : Pruefung

/-- § 21c Abs 1 und 3: Ist die Voraussetzung der 4. Stufe erfüllt? Mit sonderpädagogischem Förderbedarf genügt der Besuch;
    sonst der erfolgreiche Abschluss, den die Feststellung nach § 28 Abs 2 SchUG ersetzt. -/
def mittelschuleStufe4 (b : MsBewerber) : Bool :=
  if b.sonderpaedagogisch then b.vierteStufeBesucht else b.vierteStufeErfolgreich || b.feststellungSchUG28Abs2

/-- § 21c Abs 1 bis 3: Aufnahmsvoraussetzungen der Mittelschule. Eine Aufnahmsprüfung gibt es nicht; in Sonderformen
    (Abs 2) ist die Eignung durch eine Eignungsprüfung festzustellen. -/
def mittelschule (b : MsBewerber) : Ergebnis :=
  if !mittelschuleStufe4 b then .nichtErfuellt
  else if !b.sonderform then .erfuellt
  else
    match b.eignung with
    | .bestanden => .erfuellt
    | .nichtAbgelegt => .eignungspruefungAbzulegen
    | .nichtBestanden => .nichtErfuellt

/-- Befund: Die Mittelschule verlangt nie eine Aufnahmsprüfung. *Ausgewiesen:* entfaltet die Definition `mittelschule`. -/
theorem mittelschule_ohne_pruefung (b : MsBewerber) : mittelschule b ≠ .aufnahmsprueungAbzulegen := by
  unfold mittelschule
  split <;> try (intro h; cases h; done)
  split <;> try (intro h; cases h; done)
  split <;> intro h <;> cases h

/-- Beispiele: Regelfall, Sonderform ohne Prüfung, Feststellung nach § 28 Abs 2 SchUG ohne Abschluss, fehlender Abschluss,
    sonderpädagogischer Förderbedarf mit Besuch. -/
theorem mittelschule_beispiele :
    mittelschule { vierteStufeErfolgreich := true, sonderpaedagogisch := false, vierteStufeBesucht := true,
                   feststellungSchUG28Abs2 := false, sonderform := false, eignung := .nichtAbgelegt } = .erfuellt ∧
    mittelschule { vierteStufeErfolgreich := true, sonderpaedagogisch := false, vierteStufeBesucht := true,
                   feststellungSchUG28Abs2 := false, sonderform := true, eignung := .nichtAbgelegt } =
      .eignungspruefungAbzulegen ∧
    mittelschule { vierteStufeErfolgreich := true, sonderpaedagogisch := false, vierteStufeBesucht := true,
                   feststellungSchUG28Abs2 := false, sonderform := true, eignung := .nichtBestanden } = .nichtErfuellt ∧
    mittelschule { vierteStufeErfolgreich := false, sonderpaedagogisch := false, vierteStufeBesucht := true,
                   feststellungSchUG28Abs2 := true, sonderform := false, eignung := .nichtAbgelegt } = .erfuellt ∧
    mittelschule { vierteStufeErfolgreich := false, sonderpaedagogisch := false, vierteStufeBesucht := true,
                   feststellungSchUG28Abs2 := false, sonderform := false, eignung := .nichtAbgelegt } = .nichtErfuellt ∧
    mittelschule { vierteStufeErfolgreich := false, sonderpaedagogisch := true, vierteStufeBesucht := true,
                   feststellungSchUG28Abs2 := false, sonderform := false, eignung := .nichtAbgelegt } = .erfuellt := by
  decide

/-! ## § 40 Abs 1 und 4: allgemeinbildende höhere Schule -/

/-- Eine Bewerbung um Aufnahme in die 1. Klasse der AHS (alle Felder ohne Voreinstellung). -/
structure AhsBewerber where
  /-- 4. Stufe der Volksschule erfolgreich abgeschlossen. -/
  vierteStufeErfolgreich : Bool
  /-- Beurteilung in „Deutsch, Lesen, Schreiben“ für die 4. Schulstufe. -/
  deutsch : Note
  /-- Beurteilung in Mathematik für die 4. Schulstufe. -/
  mathematik : Note
  /-- Die Schulkonferenz der Volksschule hat die Eignung nach § 40 Abs 1 Satz 1 zweiter Halbsatz festgestellt. -/
  schulkonferenzBefuerwortet : Bool
  /-- Sonderpädagogischer Förderbedarf. -/
  sonderpaedagogisch : Bool
  /-- Die Aufnahme erfolgt auf Grund des § 8a Abs 1 SchPflG 1985 (Förderbedarf in der Schule gedeckt). -/
  aufGrundSchPflG8a : Bool
  /-- 4. Stufe der Volksschule oder entsprechende Stufe der Sonderschule besucht. -/
  vierteStufeBesucht : Bool

/-- § 40 Abs 1: Aufnahme in die 1. Klasse der AHS. Mit sonderpädagogischem Förderbedarf auf Grund des § 8a Abs 1 SchPflG 1985
    genügt der Besuch der 4. Stufe (VwGH 2011/10/0173); sonst muss die 4. Stufe erfolgreich abgeschlossen sein, und
    Deutsch und Mathematik müssen „Sehr gut“ oder „Gut“ sein, oder „Befriedigend“ mit Feststellung der Schulkonferenz;
    wer die Voraussetzung nicht erfüllt, hat eine Aufnahmsprüfung abzulegen. -/
def ahsErsteKlasse (b : AhsBewerber) : Ergebnis :=
  if b.sonderpaedagogisch && b.aufGrundSchPflG8a then
    (if b.vierteStufeBesucht then .erfuellt else .nichtErfuellt)
  else if b.vierteStufeErfolgreich && b.deutsch.wert ≤ 2 && b.mathematik.wert ≤ 2 then .erfuellt
  else if b.vierteStufeErfolgreich && b.deutsch.wert ≤ 3 && b.mathematik.wert ≤ 3 && b.schulkonferenzBefuerwortet then
    .erfuellt
  else .aufnahmsprueungAbzulegen

/-- § 40 Abs 4: Schüler der Volksschuloberstufe haben vor der Aufnahme in die AHS eine Aufnahmsprüfung abzulegen. -/
def ahsAusVolksschuloberstufe : Ergebnis := .aufnahmsprueungAbzulegen

/-- Hilfsbewerber ohne sonderpädagogischen Förderbedarf. -/
def regelBewerber (d m : Note) (konferenz : Bool) : AhsBewerber :=
  { vierteStufeErfolgreich := true, deutsch := d, mathematik := m, schulkonferenzBefuerwortet := konferenz,
    sonderpaedagogisch := false, aufGrundSchPflG8a := false, vierteStufeBesucht := true }

/-- Hilfsbewerber mit sonderpädagogischem Förderbedarf und „Genügend“ in Deutsch; `auf8a` sagt, ob die Aufnahme auf
    Grund des § 8a Abs 1 SchPflG 1985 erfolgt, `besucht`, ob die 4. Stufe besucht wurde. -/
def sonderBewerber (auf8a besucht : Bool) : AhsBewerber :=
  { vierteStufeErfolgreich := true, deutsch := .genuegend, mathematik := .gut, schulkonferenzBefuerwortet := false,
    sonderpaedagogisch := true, aufGrundSchPflG8a := auf8a, vierteStufeBesucht := besucht }

/-- Befund (beidseitig): „Gut“ in beiden Fächern reicht ohne Konferenz; „Befriedigend“ in einem Fach braucht sie. -/
theorem ahs_grenze_gut_befriedigend :
    ahsErsteKlasse (regelBewerber .gut .gut false) = .erfuellt ∧
    ahsErsteKlasse (regelBewerber .gut .befriedigend false) = .aufnahmsprueungAbzulegen := by decide

/-- Befund: Mit „Befriedigend“ ohne Feststellung der Schulkonferenz bleibt die Aufnahmsprüfung. -/
theorem befriedigend_ohne_konferenz :
    ahsErsteKlasse (regelBewerber .befriedigend .gut false) = .aufnahmsprueungAbzulegen := by decide

/-- Befund: Mit „Befriedigend“ und Feststellung der Schulkonferenz ist die Voraussetzung erfüllt. -/
theorem befriedigend_mit_konferenz :
    ahsErsteKlasse (regelBewerber .befriedigend .befriedigend true) = .erfuellt := by decide

/-- Befund: „Genügend“ in Deutsch oder Mathematik führt auch bei befürwortender Schulkonferenz zur Aufnahmsprüfung
    (die Konferenz kann nur „Befriedigend“ ausgleichen). -/
theorem genuegend_auch_mit_konferenz :
    ahsErsteKlasse (regelBewerber .genuegend .sehrGut true) = .aufnahmsprueungAbzulegen ∧
    ahsErsteKlasse (regelBewerber .sehrGut .genuegend true) = .aufnahmsprueungAbzulegen := by decide

/-- Befund (VwGH 2011/10/0173, Rechtssatz X01): Ohne die Aufnahme auf Grund des § 8a Abs 1 SchPflG 1985 gelten auch bei
    sonderpädagogischem Förderbedarf die normalen Voraussetzungen; der bloße Besuch der 4. Stufe genügt dann nicht. -/
theorem sonderpaed_ohne_8a_normal :
    ahsErsteKlasse (sonderBewerber false true) = .aufnahmsprueungAbzulegen ∧
    ahsErsteKlasse (sonderBewerber true true) = .erfuellt ∧
    ahsErsteKlasse (sonderBewerber true false) = .nichtErfuellt := by decide

/-- Beispiel: Wer die 4. Stufe nicht erfolgreich abgeschlossen hat, hat nach dem Wortlaut die Aufnahmsprüfung abzulegen
    (Annahme 2 im Dateikopf). -/
theorem ohne_abschluss_pruefung :
    ahsErsteKlasse { (regelBewerber .sehrGut .sehrGut true) with vierteStufeErfolgreich := false } =
      .aufnahmsprueungAbzulegen := by decide

/-- § 40 Abs 4 und Abs 1: Aus der Volksschuloberstufe immer Aufnahmsprüfung, aus der 4. Stufe der Volksschule mit guten Noten nicht. -/
theorem ahs_herkunft_unterschied :
    ahsAusVolksschuloberstufe = .aufnahmsprueungAbzulegen ∧
    ahsErsteKlasse (regelBewerber .sehrGut .sehrGut false) = .erfuellt := by decide

/-! ## § 55 Abs 1: berufsbildende mittlere Schule -/

/-- § 55 Abs 1: Aufnahme in eine berufsbildende mittlere Schule. Erfolgreicher Abschluss der 8. Schulstufe; abweichend
    genügt für die einjährige Fachschule für wirtschaftliche Berufe bei sonderpädagogischem Förderbedarf der Besuch der
    8. Schulstufe der Volksschule, der Sonderschule oder der Mittelschule. -/
def bmsAufnahme (achteStufeErfolgreich sonderpaedagogisch einjaehrigeFachschuleWirtschaft achteStufeBesucht : Bool) :
    Ergebnis :=
  if sonderpaedagogisch && einjaehrigeFachschuleWirtschaft then
    (if achteStufeBesucht then .erfuellt else .nichtErfuellt)
  else if achteStufeErfolgreich then .erfuellt
  else .nichtErfuellt

/-- § 55 Abs 1 beidseitig: Nur der erfolgreiche Abschluss der 8. Schulstufe führt in die BMS; der bloße Besuch genügt nur für
    die einjährige Fachschule für wirtschaftliche Berufe bei sonderpädagogischem Förderbedarf. -/
theorem bms_aufnahme_grenze :
    bmsAufnahme true false false true = .erfuellt ∧ bmsAufnahme false false false true = .nichtErfuellt ∧
    bmsAufnahme false true true true = .erfuellt ∧ bmsAufnahme false true false true = .nichtErfuellt ∧
    bmsAufnahme false true true false = .nichtErfuellt := by decide

end AustrianLawLean.SchOG.Zugang
