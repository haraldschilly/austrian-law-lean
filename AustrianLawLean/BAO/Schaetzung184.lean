import AustrianLawLean.Grundlagen.Wertung

/-!
# Schätzung der Grundlagen (§ 184 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 184 (`NOR12043958`), Gesetzesnummer `10003940`.

Zitate:
* **§ 184 Abs 1:** „Soweit die Abgabenbehörde die Grundlagen für die Abgabenerhebung nicht ermitteln oder berechnen kann, hat sie diese zu
  schätzen.“ „Dabei sind alle Umstände zu berücksichtigen, die für die Schätzung von Bedeutung sind.“
* **§ 184 Abs 2:** „Zu schätzen ist insbesondere dann, wenn der Abgabepflichtige über seine Angaben keine ausreichenden Aufklärungen zu
  geben vermag oder weitere Auskunft über Umstände verweigert, die für die Ermittlung der Grundlagen (Abs. 1) wesentlich sind.“
* **§ 184 Abs 3:** „Zu schätzen ist ferner, wenn der Abgabepflichtige Bücher oder Aufzeichnungen, die er nach den Abgabenvorschriften zu
  führen hat, nicht vorlegt oder wenn die Bücher oder Aufzeichnungen sachlich unrichtig sind oder solche formelle Mängel aufweisen, die
  geeignet sind, die sachliche Richtigkeit der Bücher oder Aufzeichnungen in Zweifel zu ziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §184"` abgefragt, die ersten zehn gelesen. Ausgewählt:

* **VwGH Ra 2024/13/0073** (`ECLI:AT:VWGH:2024:RA2024130073.L01`): »Die Wahl der Schätzungsmethode steht der Abgabenbehörde grundsätzlich frei.«
* **VwGH 2009/15/0223** (`ECLI:AT:VWGH:2011:2009150223.X07`): »Auch mit Hilfe der Methode des Sicherheitszuschlages soll kein anderes Ergebnis erreicht werden, als jenes, das der wahrscheinlichsten Bemessungsgrundlage nahekommt.«
* **VwGH 2006/13/0057** (`ECLI:AT:VWGH:2011:2006130057.X01`): »Der Sicherheitszuschlag muss als Schätzungsmethode sachlich und zeitlich in einer Beziehung zu den Aufzeichnungsmängeln stehen«.
* **VwGH Ra 2021/13/0014** (`ECLI:AT:VWGH:2023:RA2021130014.L01`): »Die Befugnis (Verpflichtung) zur Schätzung beruht allein auf der objektiven Voraussetzung der Unmöglichkeit die Besteuerungsgrundlagen zu ermitteln«.
* **VwGH 2013/16/0085** (`ECLI:AT:VWGH:2014:2013160085.X01`): »beschränkt das Gesetz die Möglichkeit der Schätzung iSd Subsidiaritätsprinzips«.
* **VwGH 2001/13/0022** (`ECLI:AT:VWGH:2004:2001130022.X05`): »Formelle Mängel von Büchern oder Aufzeichnungen berechtigen nur dann zu einer Schätzung, wenn sie derart schwerwiegend sind, dass das Ergebnis der Bücher bzw. Aufzeichnungen nicht mehr glaubwürdig erscheint«.
* **VwGH 97/13/0033** (`ECLI:AT:VWGH:1998:1997130033.X03`): »die sachliche Richtigkeit seiner formell mangelhaften oder unrichtigen Aufzeichnungen zu beweisen und damit der ansonsten bestehenden Schätzungsbefugnis entgegenzuwirken«.
* **VwGH 90/13/0245** (`ECLI:AT:VWGH:1993:1990130245.X06`): »Die Weigerung, gemäß § 126 BAO zu führende und nach den behördlichen Feststellungen auch tatsächlich geführte Bücher und Aufzeichnungen vorzulegen, löst die Schätzungsbefugnis aus dem Grunde des § 184 Abs 3 BAO aus.«
* **VwGH 1673/65** (`ECLI:AT:VWGH:1966:1965001673.X02`) und **83/14/0173** (`ECLI:AT:VWGH:1984:1983140173.X04`): Die Bestimmungen über die Schätzung »erfahren durch die etwaige berufliche Verschwiegenheitspflicht eines Steuerpflichtigen keinerlei Einschränkung«.
* **VwGH Ra 2026/13/0085** (`ECLI:AT:VWGH:2026:RA2026130085.L02`): »Aus einer Schätzungsbefugnis wegen mangelhafter Aufzeichnungen für einen bestimmten Zeitraum ergibt sich keine Schätzungsbefugnis für andere Zeiträume«.
* **OGH RS0053312** (`ECLI:AT:OGH0002:1994:RS0053312`): »Die in § 184 BAO statuierte Schätzung stellt grundsätzlich ein zur Wahrheitsfindung (auch) im gerichtlichen Strafverfahren taugliches Beweismittel dar.«


* **VfGH B689/70** (`ECLI:AT:VFGH:1972:B689.1972`): »Aus der Befolgung der Verschwiegenheitspflicht durch den Abgabepflichtigen kann die Schätzungsbefugnis nicht abgeleitet werden.«
* **VfGH B370/95** (`ECLI:AT:VFGH:1996:B370.1995`): »weil sich die Höhe des Sicherheitszuschlags danach zu richten hat, in welchem Ausmaß sich die Annahme, daß bei mangelhaften, vor allem unvollständigen Aufzeichnungen nicht nur die nachgewiesenermaßen nicht verbuchten Vorgänge, sondern auch noch weitere Vorgänge gleicher Art nicht verbucht worden sind, im konkreten Fall rechtfertigen läßt.«

VfGH zu § 184 abgefragt (zwölf Treffer, die ersten drei gelesen; B370/95 aus der Abfrage zu § 188). Ergänzend gezielt mit Suchworten
abgefragt: Unmöglichkeit, Verschwiegenheitspflicht, Weigerung, Gegenbeweis. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

### Schätzung, obwohl sich die Grundlagen ermitteln lassen
**Art:** Gerichte
**Wortlaut:** § 184 Abs 1 BAO ordnet die Schätzung an, ‚soweit‘ nicht ermittelt oder berechnet werden kann; Abs 2 und 3 sagen ‚Zu schätzen ist‘, wenn Aufklärung fehlt oder Bücher nicht vorgelegt werden, ohne die Ermittelbarkeit zu nennen.
**Rechtsprechung:** Für die Unmöglichkeit als alleinige Voraussetzung VwGH Ra 2021/13/0014 (2023), `ECLI:AT:VWGH:2023:RA2021130014.L01`: »beruht allein auf der objektiven Voraussetzung der Unmöglichkeit die Besteuerungsgrundlagen zu ermitteln«, ebenso 2013/16/0085 (2014), `ECLI:AT:VWGH:2014:2013160085.X01`, und 2001/13/0022 (2004), `ECLI:AT:VWGH:2004:2001130022.X05`. Dagegen 90/13/0245 (1993), `ECLI:AT:VWGH:1993:1990130245.X06`: Die verweigerte Vorlage geführter Bücher »löst die Schätzungsbefugnis aus dem Grunde des § 184 Abs 3 BAO aus«, und die Behörde muss nicht aus anderen Unterlagen rekonstruieren. `BAO.Schaetzung184.pruefe` sagt bei ermittelbaren Grundlagen und einem Fall der Abs 2 oder 3 deshalb ‚offen‘.

### Schätzung trotz Verschwiegenheitspflicht
**Art:** Einschränkung
**Wortlaut:** § 184 Abs 2 und 3 BAO ordnen die Schätzung an, wenn Auskunft verweigert wird oder Bücher nicht vorgelegt werden, ohne nach dem Grund zu fragen.
**Rechtsprechung:** VfGH B689/70 (1972), `ECLI:AT:VFGH:1972:B689.1972`: »Aus der Befolgung der Verschwiegenheitspflicht durch den Abgabepflichtigen kann die Schätzungsbefugnis nicht abgeleitet werden.« VwGH 1673/65 (1966), `ECLI:AT:VWGH:1966:1965001673.X02`, und 83/14/0173 (1984), `ECLI:AT:VWGH:1984:1983140173.X04`: Die Schätzungsbestimmungen »erfahren durch die etwaige berufliche Verschwiegenheitspflicht eines Steuerpflichtigen keinerlei Einschränkung«. Vereinbar ist beides über die Unmöglichkeit: Die befolgte Pflicht allein begründet keine Schätzung, lassen sich die Grundlagen ihretwegen nicht ermitteln, wird trotzdem geschätzt.

### Sicherheitszuschlag
**Art:** Ergänzung
**Wortlaut:** § 184 BAO ordnet die Schätzung an und verlangt, alle bedeutsamen Umstände zu berücksichtigen; einen Sicherheitszuschlag nennt er nicht.
**Rechtsprechung:** VwGH 2009/15/0223 (2011), `ECLI:AT:VWGH:2011:2009150223.X07`: »Der Sicherheitszuschlag hat ebenso wie andere Schätzungskomponenten nicht Strafcharakter«. Das Modul rechnet keinen Zuschlag.

## Befunde

* **Befund:** Wer Bücher, die er führen muss, nicht vorlegt, obwohl sich die Grundlagen anders ermitteln ließen, bekommt vom Modell
  keine Antwort, weil die Gerichte uneins sind (`bao_keine_buecher`); wer nicht führen muss, fällt nicht unter diesen Fall.
* **Befund:** Formelle Buchmängel tragen keine Schätzung, wenn die sachliche Richtigkeit bewiesen wird (`bao_gegenbeweis_maengel`).
* **Befund:** Die Schätzung betrifft nur den Teil, der sich nicht ermitteln lässt (‚Soweit‘, `bao_nur_der_fehlende_teil`).

**Annahmen:** ‚ausreichend‘, ‚wesentlich‘, ‚sachlich unrichtig‘, die Eignung formeller Mängel und der Beweis ihrer sachlichen
Richtigkeit (97/13/0033) sind Wertungen. Zu formellen Mängeln verlangt 2001/13/0022, dass sie so schwer sind, dass das Ergebnis der
Bücher nicht mehr glaubwürdig erscheint; das gehört in die Wertung ‚geeignet‘. Das Modul sagt nur, ob zu
schätzen ist, nicht wie hoch. ‚Verweigert‘ und ‚nicht vorgelegt‘ meinen kein Verhalten, das eine gesetzliche
Verschwiegenheitspflicht gebietet (VfGH B689/70). Ein Sicherheitszuschlag steht nicht im Gesetz (nur Rechtsprechung).

## Nicht modelliert

* Die Schätzungsmethode (Zurechnung, Vergleich, Kalkulation), die Höhe und ein Sicherheitszuschlag, die Begründung der Schätzung im
  Bescheid, die Schätzung nach § 184 im Finanzstrafverfahren (`FinStrG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 184 BAO (Schätzung) | `bao_keine_buecher`, `bao_gegenbeweis_maengel`, `bao_nur_der_fehlende_teil`, `bao_schaetzung_beispiele`

namespace AustrianLawLean.BAO.Schaetzung184

open AustrianLawLean.Grundlagen.Wertung

/-- Die Umstände eines Falls zur Frage, ob geschätzt werden muss. -/
structure Lage where
  /-- Die Grundlagen lassen sich nicht ermitteln oder berechnen. -/
  nichtErmittelbar : Wertung
  /-- Der Abgabepflichtige vermag über seine Angaben keine ausreichende Aufklärung zu geben. -/
  keineAufklaerung : Wertung
  /-- Er verweigert weitere Auskunft über Umstände, die für die Grundlagen wesentlich sind. Keine Verweigerung, wenn eine gesetzliche
      Verschwiegenheitspflicht die Auskunft verbietet (VfGH B689/70). -/
  auskunftVerweigert : Wertung
  /-- Er muss Bücher oder Aufzeichnungen nach den Abgabenvorschriften führen. -/
  buchfuehrungspflichtig : Bool
  /-- Er legt sie nicht vor, ohne dass eine gesetzliche Verschwiegenheitspflicht die Vorlage verbietet. -/
  nichtVorgelegt : Bool
  /-- Die Bücher oder Aufzeichnungen sind sachlich unrichtig. -/
  sachlichUnrichtig : Wertung
  /-- Formelle Mängel, die geeignet sind, die sachliche Richtigkeit zu bezweifeln. -/
  formelleMaengelGeeignet : Wertung
  /-- Die sachliche Richtigkeit der formell mangelhaften Aufzeichnungen ist bewiesen (VwGH 97/13/0033). -/
  richtigkeitBewiesen : Wertung
  deriving DecidableEq, Repr

/-- § 184 Abs 2: Aufklärung fehlt oder Auskunft über Wesentliches wird verweigert.
    @key p184/abs2 -/
def abs2 (l : Lage) : Wertung := Wertung.oder l.keineAufklaerung l.auskunftVerweigert

/-- § 184 Abs 3: Zu führende Bücher nicht vorgelegt, sachlich unrichtig oder mit formellen Mängeln, die die Richtigkeit bezweifeln
    lassen; formelle Mängel zählen nicht, wenn die sachliche Richtigkeit bewiesen ist (VwGH 97/13/0033).
    @key p184/abs3 -/
def abs3 (l : Lage) : Wertung :=
  Wertung.oder (Wertung.ofBool (l.buchfuehrungspflichtig && l.nichtVorgelegt))
    (Wertung.oder l.sachlichUnrichtig (Wertung.und l.formelleMaengelGeeignet (Wertung.nicht l.richtigkeitBewiesen)))

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Es ist zu schätzen. -/
  | zuSchaetzen
  /-- Keiner der genannten Gründe liegt vor; § 184 Abs 1 bis 3 ordnet keine Schätzung an. -/
  | keinGenannterGrund
  /-- Die Ermittelbarkeit ist offen, oder ein Fall der Abs 2 oder 3 trifft auf ermittelbare Grundlagen (Gerichte uneins). -/
  | offen
  deriving DecidableEq, Repr

/-- § 184: Ist zu schätzen? Ja, wenn die Grundlagen nicht ermittelbar sind (Abs 1). Sind sie es, liegt ohne Fall der Abs 2 oder 3 kein
    Grund vor; mit einem solchen Fall bleibt es offen (VwGH Ra 2021/13/0014 gegen 90/13/0245, siehe Spannungen). Nie ‚zu schätzen‘
    ohne Unmöglichkeit.
    @key p184/abs1/satz1, p184/abs2, p184/abs3 -/
def pruefe (l : Lage) : Ergebnis :=
  match l.nichtErmittelbar with
  | .ja => .zuSchaetzen
  | .nein => (match Wertung.oder (abs2 l) (abs3 l) with
      | .nein => .keinGenannterGrund
      | _ => .offen)
  | .offen => .offen

/-- § 184 Abs 1 Satz 1: ‚Soweit‘ nicht ermittelbar: Von den Grundlagen (in Cent) wird nur der Teil geschätzt, den die Behörde nicht
    ermitteln oder berechnen kann.
    @key p184/abs1/satz1 -/
def zuSchaetzenderTeil (gesamt ermittelt : Nat) : Nat := gesamt - ermittelt

/-- § 184 Abs 1 Satz 2: Die Schätzung hat alle bedeutsamen Umstände zu berücksichtigen (`fehlend`: Anzahl der bedeutsamen Umstände,
    die nicht berücksichtigt wurden).
    @key p184/abs1/satz2 -/
def alleUmstaende (fehlend : Nat) : Bool := fehlend == 0

/-- Ein Fall ohne jeden Schätzungsgrund (Beispiel). -/
def musterLage : Lage := ⟨.nein, .nein, .nein, true, false, .nein, .nein, .nein⟩

theorem bao_schaetzung_beispiele :
    pruefe musterLage = .keinGenannterGrund ∧ pruefe { musterLage with nichtErmittelbar := .ja } = .zuSchaetzen ∧
    pruefe { musterLage with nichtErmittelbar := .offen } = .offen ∧
    pruefe { musterLage with keineAufklaerung := .ja } = .offen ∧ pruefe { musterLage with auskunftVerweigert := .ja } = .offen ∧
    pruefe { musterLage with sachlichUnrichtig := .ja } = .offen ∧ pruefe { musterLage with formelleMaengelGeeignet := .ja } = .offen ∧
    pruefe { musterLage with sachlichUnrichtig := .offen } = .offen ∧ alleUmstaende 0 = true ∧ alleUmstaende 1 = false := by
  decide

/-- Befund (§ 184 Abs 3): Nicht vorgelegte Pflichtbücher bei ermittelbaren Grundlagen bleiben offen; sind die Grundlagen nicht
    ermittelbar, ist zu schätzen. Ohne Buchführungspflicht ist es kein Fall des Abs 3. -/
theorem bao_keine_buecher :
    pruefe { musterLage with nichtVorgelegt := true } = .offen ∧
    pruefe { musterLage with nichtVorgelegt := true, nichtErmittelbar := .ja } = .zuSchaetzen ∧
    pruefe { musterLage with nichtVorgelegt := true, buchfuehrungspflichtig := false } = .keinGenannterGrund := by
  decide

/-- Rechtsprechungssatz (VwGH 97/13/0033): Ist die sachliche Richtigkeit bewiesen, sind formelle Mängel kein Fall des Abs 3. -/
theorem bao_gegenbeweis_maengel :
    abs3 { musterLage with formelleMaengelGeeignet := .ja, richtigkeitBewiesen := .ja } = .nein ∧
    pruefe { musterLage with formelleMaengelGeeignet := .ja, richtigkeitBewiesen := .ja } = .keinGenannterGrund ∧
    abs3 { musterLage with formelleMaengelGeeignet := .ja, richtigkeitBewiesen := .offen } = .offen := by
  decide

theorem bao_nur_der_fehlende_teil :
    zuSchaetzenderTeil 1000000 900000 = 100000 ∧ zuSchaetzenderTeil 1000000 1000000 = 0 ∧ zuSchaetzenderTeil 1000000 0 = 1000000 := by
  decide

end AustrianLawLean.BAO.Schaetzung184
