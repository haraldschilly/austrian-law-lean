import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Fristen

/-!
# Abgabenbescheid, formlose Zahlungsaufforderung, Gesamtschuldner, vorläufige Festsetzung (§§ 198 bis 200 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 198 (`NOR12043972`), § 198a (`NOR40254856`), § 199
(`NOR12043973`), § 200 (`NOR40246302`), Gesetzesnummer `10003940`.

Zitate:
* **§ 198 Abs 2:** „Abgabenbescheide haben im Spruch die Art und Höhe der Abgaben, den Zeitpunkt ihrer Fälligkeit und die Grundlagen der
  Abgabenfestsetzung (Bemessungsgrundlagen) zu enthalten.“
* **§ 198a:** „Die Festsetzung einer Abgabe im Ausmaß von höchstens 300 Euro kann durch eine formlose Zahlungsaufforderung erfolgen.“
  „Die Bestreitung der Zahlungsaufforderung gilt als Antrag auf Erlassung eines Bescheides gemäß Z 2.“
* **§ 199:** „so kann gegen sie ein einheitlicher Abgabenbescheid erlassen werden“.
* **§ 200 Abs 1:** „Die Abgabenbehörde kann die Abgabe vorläufig festsetzen, wenn nach den Ergebnissen des Ermittlungsverfahrens die
  Abgabepflicht zwar noch ungewiß, aber wahrscheinlich oder wenn der Umfang der Abgabepflicht noch ungewiß ist.“
* **§ 200 Abs 2:** „Wenn die Ungewissheit beseitigt oder das Rechtsmittel rechtskräftig entschieden ist, ist die vorläufige durch eine
  endgültige Festsetzung zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §198"`, `"BAO §199"` (je die ersten fünf) und `"BAO §200"` (die ersten zehn) abgefragt; zu § 198a kein Treffer. Ausgewählt:

* **VwGH Ra 2024/13/0097** (`ECLI:AT:VWGH:2025:RA2024130097.L01`): »Es liegt also im Ermessen der Abgabenbehörde, ob Abgabenbescheide gegen alle Gesamtschuldner einheitlich erlassen werden.«
* **VwGH Ra 2022/15/0093** (`ECLI:AT:VWGH:2023:RA2022150093.L05`): »auch im Falle einer Vermietung einer Eigentumswohnung eine Ungewissheit iSd § 200 Abs. 1 BAO vorliegen, welche die Erlassung vorläufiger Bescheide rechtfertigt.«
* **VwGH 2010/15/0073** (`ECLI:AT:VWGH:2014:2010150073.X03`): »keinesfalls vor dem Zeitpunkt der Erlassung des vorläufigen Abgabenbescheides liegen kann«.
* **OGH RS0053350** (`ECLI:AT:OGH0002:1992:RS0053350`): »Liegen die Voraussetzungen nach § 200 BAO vor, so steht es im freien Ermessen der Behörde, ob sie einen vorläufigen Bescheid auch tatsächlich erläßt.«
* **OGH RS0052445** (`ECLI:AT:OGH0002:1967:RS0052445`): »Ergeht gleichzeitig mit dem Abgabenbescheid, der selbst keinen Fälligkeitstag im Spruch enthält, eine Lastschriftanzeige im sinne des § 227 Abs 4 lit a BAO, in der der Fälligkeitstag bestimmt wird, so ist diese Lastschriftanzeige insoweit ein Teil des Steuerbescheides«.


* **VfGH B37/98** (`ECLI:AT:VFGH:1998:B37.1998`): »Mit ihr wird der vorläufige Bescheid aus dem Rechtsbestand beseitigt (§200 Abs2 BAO, vgl Stoll, BAO-Kommentar, Bd 2 (1994) 2112).«

VfGH zu § 200 abgefragt (acht Treffer, die ersten drei gelesen), zu den §§ 198 bis 199 nicht. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

Keine belegte Spannung in diesem Modul.

## Befunde

* **Befund:** Bis genau 300 Euro reicht bei Landes- und Gemeindeabgaben eine formlose Zahlungsaufforderung (`bao_formlos_grenze`).
* **Befund:** Wer die Aufforderung binnen drei Monaten ab Bekanntgabe bestreitet, bekommt einen Bescheid; wer später bestreitet und
  fristgerecht gezahlt hat, keinen (`bao_bestreiten_gilt_als_antrag`, `bao_bestreiten_zu_spaet`).

**Annahmen:** ‚ungewiss‘ und ‚wahrscheinlich‘ sind Wertungen. § 198a gilt seit 1. Jänner 2024 (§ 323 Abs 76); für frühere Aufforderungen gibt das Modul keine Antwort. Der Fälligkeitstag der
Aufforderung wird in den Bescheid übernommen; die Fristen richten sich nach § 108 Abs 3 und § 108 Abs 4 (Postlauf nicht
eingerechnet). Für die Entrichtung zählt der Tag des Eingangs. Die Verjährung nach vorläufiger
Festsetzung (§ 208 Abs 1 lit d) ist in `BAO.Verjaehrung` nicht modelliert; hier auch nicht. § 323c unterbrach nur Fristen im
Rechtsmittelverfahren, die Frist des § 198a ist keine solche.

## Nicht modelliert

* Die Berechnung der Abgabe, die Fälligkeit selbst (§ 210), die Zustellung des Bescheids, die Wirkung des vorläufigen Bescheids auf
  abgeleitete Bescheide.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 198–200 BAO (Abgabenbescheid, Zahlungsaufforderung, vorläufige Festsetzung) | `bao_formlos_grenze`, `bao_bestreiten_gilt_als_antrag`, `bao_bestreiten_zu_spaet`, `bao_bestreitungsfrist_wochenende`, `bao_vorlaeufig_beispiele`, `bao_abgabenbescheid_inhalt_beispiele`

namespace AustrianLawLean.BAO.Festsetzung198

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-! ## Abgabenbescheid (§ 198) -/

-- @nicht-modelliert p198/abs1: die Abgaben werden durch Bescheid festgesetzt, soweit nichts anderes vorgeschrieben ist

/-- § 198 Abs 2: Muss im Spruch ein Fälligkeitszeitpunkt näher angegeben werden? Nicht, wenn es keine Nachforderung gibt oder die
    Fälligkeit schon eingetreten ist und darauf hingewiesen wird.
    @key p198/abs2/satz2, p198/abs2/satz3 -/
def faelligkeitAnzugeben (nachforderung bereitsFaellig hingewiesen : Bool) : Bool :=
  nachforderung && !(bereitsFaellig && hingewiesen)

/-- § 198 Abs 2 Satz 1: Enthält der Spruch Art und Höhe, Fälligkeit (soweit nötig) und Bemessungsgrundlagen?
    @key p198/abs2/satz1 -/
def spruchVollstaendig (art hoehe faelligkeit grundlagen faelligkeitNoetig : Bool) : Bool :=
  art && hoehe && (!faelligkeitNoetig || faelligkeit) && grundlagen

/-! ## Formlose Zahlungsaufforderung (§ 198a) -/

/-- § 323 Abs 76 BAO: §§ 198a und 203a gelten seit 1. Jänner 2024. -/
def formlosInKraft (bekanntgabe : Datum) : Bool := decide (tagNr 2024 1 1 ≤ bekanntgabe.toTag)

/-- § 198a Satz 1: Ist eine formlose Zahlungsaufforderung zulässig? Bei Landes- und Gemeindeabgaben von höchstens 300 Euro
    (`betrag` in Cent). `none`: Aufforderung vor dem 1. Jänner 2024, § 198a gab es noch nicht.
    @key p198a/t1/satz1 -/
def formlosZulaessig (bekanntgabe : Datum) (betrag : Nat) (landesOderGemeindeabgabe : Bool) : Option Bool :=
  if formlosInKraft bekanntgabe then some (landesOderGemeindeabgabe && decide (betrag ≤ 30000)) else none

/-- Was nach der formlosen Zahlungsaufforderung geschieht. Ein Bescheid hat den Fälligkeitstag der Aufforderung (`faellig`). -/
inductive Bescheid where
  /-- Ein Bescheid ist zu erlassen. -/
  | muss (faellig : Tag)
  /-- Ein Bescheid ist zu erlassen, es kann aber davon abgesehen werden. -/
  | kannAbsehen (faellig : Tag)
  /-- Kein Bescheid. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 198a Z 2: Ist der Antrag (oder die Bestreitung) rechtzeitig? Drei Monate ab Bekanntgabe der Aufforderung; Postlauf wird nicht
    eingerechnet.
    @key p198a/z2 -/
def antragRechtzeitig (k : Kalender) (bekanntgabe : Datum) (e : Einbringung) : Rechtzeitig :=
  rechtzeitig (fristEnde k (.monate 3) bekanntgabe) e false

/-- Wurde eine Eingabe (Antrag oder Bestreitung) rechtzeitig eingebracht? -/
def fristgerecht (k : Kalender) (bekanntgabe : Datum) (e : Option Einbringung) : Bool :=
  match e with
  | some x => antragRechtzeitig k bekanntgabe x == .rechtzeitig
  | none => false

/-- § 198a Satz 2 und Schlussteil: `antrag`: Antrag auf Bescheid; `bestreitung`: Bestreitung (gilt als Antrag nach Z 2 und muss daher
    ebenfalls binnen drei Monaten erfolgen); `vollFristgerecht`: fristgerecht zur Gänze entrichtet; `entrichtetAm`: Tag der späteren
    vollen Entrichtung; `faellig`: Fälligkeitstag der Aufforderung. `none`: vor dem 1. Jänner 2024.
    @key p198a/t1/satz2, p198a/z1, p198a/z2, p198a/s1/satz1, p198a/s1/satz2, p198a/s1/satz3 -/
def bescheidNachAufforderung (k : Kalender) (bekanntgabe : Datum) (antrag bestreitung : Option Einbringung)
    (vollFristgerecht : Bool) (entrichtetAm : Option Tag) (faellig : Tag) : Option Bescheid :=
  if !formlosInKraft bekanntgabe then none
  else some (
    if fristgerecht k bekanntgabe antrag || fristgerecht k bekanntgabe bestreitung then .muss faellig
    else if vollFristgerecht then .keiner
    else match entrichtetAm with
      | some t => if t ≤ fristEnde k (.monate 3) bekanntgabe then .kannAbsehen faellig else .muss faellig
      | none => .muss faellig)

/-! ## Gesamtschuldner (§ 199) -/

/-- § 199: Darf ein einheitlicher Bescheid ergehen? Gegen mehrere Gesamtschuldner, auch wenn nicht alle die Abgabe im Innenverhältnis
    tragen. Ob, steht im Ermessen.
    @key p199/t1 -/
def einheitlicherBescheidZulaessig (gesamtschuldner : Nat) : Bool := decide (2 ≤ gesamtschuldner)

/-! ## Vorläufige Festsetzung (§ 200) -/

/-- § 200 Abs 1 Satz 1 und 2: Darf vorläufig festgesetzt werden? Abgabepflicht ungewiss, aber wahrscheinlich; Umfang ungewiss; oder
    wegen einer offenen Rechtsfrage in einer anhängigen Beschwerde derselben Partei ungewiss. Ob, steht im Ermessen.
    @key p200/abs1/satz1, p200/abs1/satz2 -/
def vorlaeufigZulaessig (pflichtUngewissWahrscheinlich umfangUngewiss rechtsfrageInBeschwerdeDerPartei : Wertung) : Wertung :=
  Wertung.oder pflichtUngewissWahrscheinlich (Wertung.oder umfangUngewiss rechtsfrageInBeschwerdeDerPartei)

/-- Der nächste Schritt nach einem vorläufigen Bescheid. -/
inductive Schritt where
  /-- Die vorläufige Festsetzung bleibt. -/
  | bleibtVorlaeufig
  /-- Sie darf durch einen anderen vorläufigen Bescheid ersetzt werden. -/
  | vorlaeufigDurchVorlaeufigenZulaessig
  /-- Sie ist durch eine endgültige zu ersetzen. -/
  | ersetzen
  /-- Der vorläufige Bescheid ist zum endgültigen zu erklären. -/
  | erklaeren
  deriving DecidableEq, Repr

/-- § 200 Abs 1 Satz 3 und Abs 2: `erledigt`: die Ungewissheit ist beseitigt oder das Rechtsmittel rechtskräftig entschieden;
    `teilweiseBeseitigt`: nur zum Teil beseitigt; `berichtigungsgrund`: es ergibt sich ein Grund zur Berichtigung.
    @key p200/abs1/satz3, p200/abs2/satz1, p200/abs2/satz2 -/
def nachVorlaeufigem (erledigt teilweiseBeseitigt berichtigungsgrund : Bool) : Schritt :=
  if erledigt then (if berichtigungsgrund then .ersetzen else .erklaeren)
  else if teilweiseBeseitigt then .vorlaeufigDurchVorlaeufigenZulaessig else .bleibtVorlaeufig

-- @nicht-modelliert p200/abs2/satz3: Anmerkung zum aufgehobenen Abs 3

/-- Die Art des Bescheids. -/
inductive Bescheidart where
  /-- Abgabenbescheid. -/
  | abgabe
  /-- Bescheid, dass eine Veranlagung unterbleibt. -/
  | veranlagungUnterbleibt
  /-- Bescheid, dass eine Abgabe nicht festgesetzt wird. -/
  | abgabeNichtFestgesetzt
  /-- Ein anderer Bescheid. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 200 Abs 4: Für welche Bescheide gelten `vorlaeufigZulaessig` und `nachVorlaeufigem`? Für Abgabenbescheide und sinngemäß für die in
    Abs 4 genannten; für andere sagt § 200 nichts (`none`).
    @key p200/abs4 -/
def vorlaeufigRegelnAnwendbar (art : Bescheidart) : Option Bool :=
  match art with
  | .abgabe | .veranlagungUnterbleibt | .abgabeNichtFestgesetzt => some true
  | .sonstiger => none

/-- Welche Behörde den endgültigen Bescheid erlässt. -/
inductive Behoerde where
  /-- Die für den vorläufigen Bescheid zuständige (oder ohne Beschwerde zuständig gewesene). -/
  | fuerVorlaeufigenZustaendige
  /-- Die zuletzt zuständig gewordene. -/
  | zuletztZustaendige
  deriving DecidableEq, Repr

/-- § 200 Abs 5: Zuständigkeit für den endgültigen oder endgültig erklärenden Bescheid.
    @key p200/abs5/satz1, p200/abs5/satz2 -/
def endgueltigZustaendig (zustaendigkeitUebergegangen : Bool) : Behoerde :=
  if zustaendigkeitUebergegangen then .zuletztZustaendige else .fuerVorlaeufigenZustaendige

/-! ## Beispiele -/

theorem bao_formlos_grenze :
    formlosZulaessig ⟨2026, 3, 2⟩ 30000 true = some true ∧ formlosZulaessig ⟨2026, 3, 2⟩ 30001 true = some false ∧
    formlosZulaessig ⟨2026, 3, 2⟩ 30000 false = some false ∧ formlosZulaessig ⟨2024, 1, 1⟩ 100 true = some true ∧
    formlosZulaessig ⟨2023, 12, 31⟩ 100 true = none := by
  decide

/-- Bekanntgabe 2. März 2026; die Frist endet am 2. Juni 2026. -/
theorem bao_bestreiten_gilt_als_antrag :
    bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none (some ⟨tagNr 2026 6 2, some (tagNr 2026 6 5)⟩) true none 100 =
      some (.muss 100) ∧
    bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ (some ⟨tagNr 2026 6 2, some (tagNr 2026 6 5)⟩) none true none 100 =
      some (.muss 100) ∧
    bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none none true none 100 = some .keiner ∧
    bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none none false (some (tagNr 2026 6 2)) 100 = some (.kannAbsehen 100) ∧
    bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none none false (some (tagNr 2026 6 3)) 100 = some (.muss 100) ∧
    bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none none false none 100 = some (.muss 100) ∧
    bescheidNachAufforderung kalender2026 ⟨2023, 12, 1⟩ none none false none 100 = none := by
  decide

/-- Befund: Die Bestreitung am 3. Juni 2026 ist verspätet; nach fristgerechter Zahlung ergeht kein Bescheid. -/
theorem bao_bestreiten_zu_spaet :
    bescheidNachAufforderung kalender2026 ⟨2026, 3, 2⟩ none (some ⟨tagNr 2026 6 3, some (tagNr 2026 6 5)⟩) true none 100 =
      some .keiner := by
  decide

/-- Die drei Monate ab 15. Mai 2026 enden am Samstag, 15. August (Feiertag); letzter Tag ist Montag, 17. August. -/
theorem bao_bestreitungsfrist_wochenende :
    antragRechtzeitig kalender2026 ⟨2026, 5, 15⟩ ⟨tagNr 2026 8 17, some (tagNr 2026 8 20)⟩ = .rechtzeitig ∧
    antragRechtzeitig kalender2026 ⟨2026, 5, 15⟩ ⟨tagNr 2026 8 18, some (tagNr 2026 8 20)⟩ = .verspaetet ∧
    antragRechtzeitig kalender2026 ⟨2026, 9, 24⟩ ⟨tagNr 2026 12 28, some (tagNr 2026 12 30)⟩ = .rechtzeitig ∧
    antragRechtzeitig kalender2026 ⟨2026, 9, 24⟩ ⟨tagNr 2026 12 29, some (tagNr 2026 12 30)⟩ = .verspaetet := by
  decide

theorem bao_vorlaeufig_beispiele :
    vorlaeufigZulaessig .nein .nein .nein = .nein ∧ vorlaeufigZulaessig .ja .nein .nein = .ja ∧
    vorlaeufigZulaessig .nein .ja .nein = .ja ∧ vorlaeufigZulaessig .nein .nein .ja = .ja ∧
    vorlaeufigZulaessig .offen .nein .nein = .offen ∧
    nachVorlaeufigem false false false = .bleibtVorlaeufig ∧ nachVorlaeufigem false false true = .bleibtVorlaeufig ∧
    nachVorlaeufigem false true false = .vorlaeufigDurchVorlaeufigenZulaessig ∧
    nachVorlaeufigem true true true = .ersetzen ∧ nachVorlaeufigem true false false = .erklaeren ∧
    vorlaeufigRegelnAnwendbar .abgabe = some true ∧ vorlaeufigRegelnAnwendbar .veranlagungUnterbleibt = some true ∧
    vorlaeufigRegelnAnwendbar .abgabeNichtFestgesetzt = some true ∧ vorlaeufigRegelnAnwendbar .sonstiger = none ∧
    endgueltigZustaendig true = .zuletztZustaendige ∧ endgueltigZustaendig false = .fuerVorlaeufigenZustaendige := by
  decide

theorem bao_abgabenbescheid_inhalt_beispiele :
    faelligkeitAnzugeben true false false = true ∧ faelligkeitAnzugeben false false false = false ∧
    faelligkeitAnzugeben true true true = false ∧ faelligkeitAnzugeben true true false = true ∧
    faelligkeitAnzugeben true false true = true ∧ spruchVollstaendig true true false true false = true ∧
    spruchVollstaendig true true false true true = false ∧ spruchVollstaendig true true true false true = false ∧
    spruchVollstaendig false true true true true = false ∧ spruchVollstaendig true false true true true = false ∧
    einheitlicherBescheidZulaessig 2 = true ∧ einheitlicherBescheidZulaessig 1 = false := by
  decide

end AustrianLawLean.BAO.Festsetzung198
