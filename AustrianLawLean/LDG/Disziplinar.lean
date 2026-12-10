import AustrianLawLean.BDG.Disziplinar

/-!
# Landeslehrer: Disziplinarstrafen und Verjährung (§§ 70, 72, 123 Abs 99 LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 70 (`NOR40265447`, in Kraft seit 1. Jänner 2025; davor `NOR40172304`), § 72 (`NOR40265448`, in Kraft seit 1. Jänner 2025; davor `NOR40160322`), § 123 Abs 99 (`NOR40277183`).
§ 70 und § 72 lauten in den Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich (mit `--datum` geprüft); eine kundgemachte künftige Fassung gibt es nicht.

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`; die zur Durchführung des Disziplinarverfahrens berufene Behörde bestimmt der Landesgesetzgeber
(Art 14 Abs 4 lit a B-VG; § 72 Abs 1 spricht deshalb von der „landesgesetzlich hierzu berufenen Behörde“). Der Wortlaut der neuen Fassung von § 70 Abs 1 und § 72 Abs 1 folgt dem BDG (§ 92 Abs 1, § 94 Abs 1):
Das Modul verwendet deshalb die Rechnung von `BDG.Disziplinar` und weist die Gleichheit aus (`ab_2025_wie_bdg`, `geldleistung_neu_wie_bdg`).

Zitate:
* **§ 70 Abs 1 LDG (seit 1. 1. 2025):** „Disziplinarstrafen sind 1. der Verweis, 2. die Geldbuße bis zur Höhe eines Monatsbezugs, 3. die Geldstrafe in der Höhe von mehr als einem Monatsbezug bis zu fünf Monatsbezügen,
  4. die Entlassung.“
* **§ 70 Abs 1 LDG (bis 31. 12. 2024):** „Disziplinarstrafen sind 1. der Verweis, 2. die Geldbuße bis zur Höhe eines halben Monatsbezuges, 3. die Geldstrafe in der Höhe von einem Monatsbezug bis zu fünf Monatsbezügen, 4. die Entlassung.“
* **§ 70 Abs 2 Satz 1 und 2 LDG (seit 1. 1. 2025):** „In den Fällen des Abs. 1 Z 2 und 3 ist von dem Monatsbezug auszugehen, der dem Landeslehrer auf Grund seiner besoldungsrechtlichen Stellung im Zeitpunkt der Fällung des
  Disziplinarerkenntnisses bzw. im Zeitpunkt der Verhängung der Disziplinarverfügung gebührt. Gebührt der Landeslehrperson zum maßgebenden Zeitpunkt kein Monatsbezug, so ist vom letzten der Landeslehrperson
  gebührenden Monatsbezug auszugehen.“
* **§ 70 Abs 2 Satz 3 LDG:** „Allfällige Kürzungen des Monatsbezuges sind bei der Strafbemessung nicht zu berücksichtigen.“
* **§ 72 Abs 1 LDG (seit 1. 1. 2025):** „Die Landeslehrperson darf wegen einer Dienstpflichtverletzung nicht mehr bestraft werden, wenn gegen sie nicht 1. innerhalb von sechs Monaten, gerechnet von dem Zeitpunkt, zu dem
  der zur Durchführung des Disziplinarverfahrens berufenen Behörde die Dienstpflichtverletzung zur Kenntnis gelangt ist, eine Disziplinarverfügung erlassen oder eine Anzeige an die landesgesetzlich hierzu berufene
  Behörde erstattet wurde; 2. innerhalb von einem Jahr, gerechnet von dem Zeitpunkt, zu dem der zur Durchführung des Disziplinarverfahrens berufenen Behörde die Dienstpflichtverletzung zur Kenntnis gelangt ist,
  vor der von der landesgesetzlich hierzu berufenen Behörde ein Disziplinarverfahren eingeleitet wurde; 3. innerhalb von drei Jahren, gerechnet von dem Zeitpunkt der Beendigung der Dienstpflichtverletzung, eine
  Disziplinarverfügung erlassen oder ein Disziplinarverfahren vor der landesgesetzlich hierzu berufenen Behörde eingeleitet wurde.“
* **§ 72 Abs 1a und 4 LDG:** „Drei Jahre nach der an den beschuldigten Landeslehrer erfolgten Zustellung der Entscheidung, gegen ihn ein Disziplinarverfahren durchzuführen, darf eine Disziplinarstrafe nicht mehr
  verhängt werden.“ „Hat der Sachverhalt, der einer Dienstpflichtverletzung zugrunde liegt, zu einer strafgerichtlichen Verurteilung geführt und ist die strafrechtliche Verjährungsfrist länger als die im Abs. 1 Z 3
  genannte Frist, so tritt an die Stelle dieser Frist die strafrechtliche Verjährungsfrist.“
* **§ 72 Abs 2 Einleitung LDG:** „Der Lauf der in Abs. 1 und 1a genannten Fristen wird - sofern der der Dienstpflichtverletzung zugrundeliegende Sachverhalt Gegenstand der Anzeige oder eines der folgenden Verfahren ist -
  gehemmt 1. für die Dauer eines Verfahrens vor dem Verfassungs- oder Verwaltungsgerichtshof, 2. für die Dauer eines Strafverfahrens nach der StPO“.
* **§ 123 Abs 99 LDG:** „Auf Dienstpflichtverletzungen, die bis zum Ablauf des 31. Dezember 2024 begangen werden, ist weiterhin § 70 Abs. 2 in der bis dahin geltenden Fassung anzuwenden. Auf Dienstpflichtverletzungen, die
  der zur Durchführung des Disziplinarverfahrens berufenen Behörde bis zum Ablauf des 31. Dezember 2024 zur Kenntnis gelangen, ist weiterhin § 72 in der bis dahin geltenden Fassung anzuwenden. Auf Disziplinarverfahren,
  die von der landesgesetzlich zur Durchführung des Disziplinarverfahrens berufenen Behörde bis zum Ablauf des 31. Dezember 2024 eingeleitet werden, ist weiterhin § 86 Abs. 2 in der bis dahin geltenden Fassung anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. (Das Zitat der Fassung bis 31. 12. 2024 stammt aus `ris.py … --datum 2024-12-31`; `zitate.py` prüft die frühere NOR nicht, weil sie hier nur im Fließtext steht.)

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §72" --gericht Vwgh --text` (27 Treffer, die ersten zehn gelesen) und `"LDG 1984 §70"` (63 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2025/09/0091 (ECLI:AT:VWGH:2026:RA2025090091.L05):** „Der Gesetzgeber stellt beim Beginn des Fristenlaufs der Verjährungsfrist nach § 72 Abs. 1 Z 1 LDG 1984 auf die Kenntnis der Dienstpflichtverletzung durch die "zur
  Durchführung des Disziplinarverfahrens berufene Behörde" ab.“ Welche Behörde das ist, bestimmt der Landesgesetzgeber; das Modell nimmt den Tag der Kenntnis als Angabe (`BDG.Disziplinar.Verfolgung.kenntnis`).
* **VwGH Ra 2024/09/0028 (ECLI:AT:VWGH:2024:RA2024090028.L03):** „Das Verfolgungs- und Bestrafungshindernis der Verjährung ist von Amts wegen wahrzunehmen“. Das Modell prüft deshalb die Verjährung bei jeder Strafentscheidung.
* **VwGH Ra 2024/09/0028 (ECLI:AT:VWGH:2024:RA2024090028.L02):** „Wie der VwGH bereits zur insoweit vergleichbaren Bestimmung des § 94 Abs. 1 Z 1 BDG 1979 festgehalten hat, reicht in Ansehung des auf eine bestimmte Bezugsperson
  abgestimmten Tatbestandsmerkmals "gegen ihn" die Zustellung des Einleitungsbeschlusses innerhalb der sechsmonatigen Frist an den Disziplinaranwalt oder an die Dienstbehörde nicht aus, um den Eintritt der
  Verfolgungsverjährung gegenüber den einer Dienstpflichtverletzung beschuldigten Beamten zu verhindern“. Die Rechtssätze beziehen sich auf die Fassung bis 31. 12. 2024 (Abs 1 Z 1 alt: Disziplinarverfügung erlassen **oder Disziplinarverfahren eingeleitet** innerhalb von sechs Monaten). In der neuen Fassung steht
  die Einleitung in Z 2 (ein Jahr), Z 1 nennt Disziplinarverfügung und Anzeige; das Merkmal „gegen sie“ steht im Einleitungssatz aller drei Ziffern. Dass der Rechtssatz für die Einleitung nach Z 2 neu gilt, ist eine
  Übertragung auf die geänderte Fassung (Lesart); das Modell übernimmt die Rechnung des BDG, in dem § 94 Abs 1 gleich gebaut ist.
* **VwGH Ra 2020/09/0051 (ECLI:AT:VWGH:2020:RA2020090051.L03):** „Während nach § 32 Abs. 1 StGB Grundlage für die Bemessung der Strafe die Schuld des Täters ist, ist nach § 71 Abs. 1 LDG 1984 das Maß für die Höhe der
  (Disziplinar-)Strafe die Schwere der Dienstpflichtverletzung.“ Die Strafbemessung ist Wertung und nicht modelliert; das Modul prüft nur den Rahmen (`LDG.Disziplinar.geldleistung`).
* **VwGH Ra 2022/09/0043 (ECLI:AT:VWGH:2022:RA2022090043.L06):** „Auf eine allfällig bereits mögliche Ruhestandsversetzung des Beamten ist im Disziplinarverfahren nicht Rücksicht zu nehmen“. Ruhestand siehe `LDG.Ruhestand`.

## Befunde

* **Strafrahmen (`strafrahmen_grenzen`, `luecke_nur_in_alter_fassung`):** Seit 1. 1. 2025: Geldbuße bis einschließlich eines Monatsbezugs, Geldstrafe über einem bis einschließlich fünf Monatsbezügen. Bis 31. 12. 2024: Geldbuße bis zu
  einem halben Monatsbezug, Geldstrafe **von** einem bis fünf Monatsbezügen. Damit hatte die alte Fassung eine Lücke: Beträge über einem halben und unter einem Monatsbezug waren keine zulässige Geldleistung. Die neue kennt sie nicht.
* **Monatsbezug (`monatsbezug_fassungen`):** Seit der neuen Fassung (für Dienstpflichtverletzungen ab 1. 1. 2025) gilt bei fehlendem Monatsbezug der letzte gebührende; für Dienstpflichtverletzungen bis 31. 12. 2024 bleibt es bei
  der alten Fassung des Abs 2 (keine solche Regel).
* **Verjährung (`verjaehrung_gate`, `verjaehrung_beispiele`):** Auf Dienstpflichtverletzungen, die der Behörde ab 1. 1. 2025 zur Kenntnis gelangen, gilt die Rechnung des BDG (sechs Monate für Verfügung oder Anzeige, ein Jahr für die
  Einleitung, drei Jahre ab Ende der Dienstpflichtverletzung oder die längere strafrechtliche Frist, drei Jahre nach Zustellung der Einleitungsentscheidung für die Strafe, gehemmt für die Dauer der Verfahren nach Abs 2 und 3);
  bei Kenntnis bis 31. 12. 2024 bleibt die alte Fassung des § 72 anzuwenden.

**Annahmen und Lesarten:**
* **Welcher Strafrahmen für Taten vor 2025?** § 123 Abs 99 ordnet die alte Fassung nur für § 70 **Abs 2**, § 72 und § 86 Abs 2 an. Für § 70 **Abs 1** gibt es keine Übergangsregel. Das Modell nimmt deshalb den **Zeitpunkt der
  Strafentscheidung** (ab 1. 1. 2025 neue Fassung, davor alte). Ob für Taten vor 2025 die mildere Fassung gilt (etwa Art 7 EMRK), sagt der Text nicht; die neue Obergrenze der Geldbuße (ein ganzer statt ein halber Monatsbezug) ist
  strenger. **Lesart, Issue-Kandidat.**
* Die Fassung für den Monatsbezug nach Abs 2 richtet sich nach dem Tag der Dienstpflichtverletzung (Abs 99 Satz 1: „begangen“), die für die Verjährung nach dem Tag der Kenntnis (Satz 2: „zur Kenntnis gelangen“). Das Modell folgt dem Wortlaut.
  Bei Dauer- oder Fortsetzungsdelikten („bis zum Ablauf des 31. Dezember 2024 begangen“) kann das zweifelhaft sein; nicht modelliert. **Lesart.**
* Die Hemmung (Abs 2, 2a, 3) ist als Anzahl gehemmter Tage Angabe des Aufrufers (nicht überlappend), wie im BDG.
* Die Rechnung der Fristen (Tag gleicher Benennung, `Grundlagen.Datum.plusMonate`, `plusJahre`) ist die des BDG-Moduls. Eine Verschiebung des Fristendes nach § 33 Abs 2 AVG (Samstag, Sonntag, Feiertag) wird nicht angewendet; ob § 33 AVG für diese materiellrechtlichen Verjährungsfristen gilt, wurde nicht geprüft und ist offen (Lesart, keine Entscheidung gefunden). **Issue-Kandidat.**

## Nicht modelliert

* Die alte Fassung des § 72 (bis 31. 12. 2024, mit Verlängerung der Sechs-Monats-Frist um sechs Monate bei Ermittlungen im Auftrag der Disziplinarkommission): Das Modell meldet `alteFassungNichtModelliert`.
* Die Strafbemessung (§ 71), die Disziplinarverfügung (§ 100), das Verfahren vor der Disziplinarkommission (§§ 91 ff), die Suspendierung (§ 112), die Auszahlung gekürzter Bezüge und die Folgen für das Dienstverhältnis
  (§ 16 Abs 1 Z 3a, Z 4: `LDG.Ernennung`, `Auflösung`); die Disziplinarstrafen für Landeslehrer des Ruhestandes (§ 74).
* Das Landesrecht, das Behörden und Verfahren regelt (Art 14 Abs 4 lit a B-VG, Landeslehrer-Diensthoheitsgesetze).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Disziplinar

open Grundlagen
open Grundlagen.Datum

/-! ## Strafrahmen (§ 70 Abs 1 LDG) -/

/-- Welche Geldleistung zu einem Betrag (in Cent) gehört, bei Monatsbezug `monatsbezug` (in Cent). -/
inductive Geldleistung where
  /-- Geldbuße. -/
  | geldbusse
  /-- Geldstrafe. -/
  | geldstrafe
  /-- Nur in der Fassung bis 31. 12. 2024: Der Betrag liegt über einem halben und unter einem Monatsbezug und ist keine zulässige Geldleistung. -/
  | luecke
  /-- Über fünf Monatsbezüge: keine zulässige Disziplinarstrafe. -/
  | ueberHoechstmass
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Z 2 und 3 LDG in der Fassung bis 31. 12. 2024: Geldbuße bis zu einem halben Monatsbezug, Geldstrafe von einem bis fünf Monatsbezügen. -/
def geldleistungAlt (betrag monatsbezug : Nat) : Geldleistung :=
  if 2 * betrag ≤ monatsbezug then .geldbusse
  else if betrag < monatsbezug then .luecke
  else if betrag ≤ 5 * monatsbezug then .geldstrafe
  else .ueberHoechstmass

/-- § 70 Abs 1 Z 2 und 3 LDG in der Fassung seit 1. 1. 2025: wie § 92 Abs 1 BDG (`BDG.Disziplinar.geldstrafenart`). -/
def geldleistungNeu (betrag monatsbezug : Nat) : Geldleistung :=
  match BDG.Disziplinar.geldstrafenart betrag monatsbezug with
  | .geldbusse => .geldbusse
  | .geldstrafe => .geldstrafe
  | .ueberHoechstmass => .ueberHoechstmass

/-- Die Geldleistung nach der Fassung zum Zeitpunkt der Strafentscheidung (Lesart: Abs 99 sagt zu Abs 1 nichts; ab 1. 1. 2025 die neue Fassung, davor die alte). -/
def geldleistung (entscheidung : Datum) (betrag monatsbezug : Nat) : Geldleistung :=
  if le ⟨2025, 1, 1⟩ entscheidung then geldleistungNeu betrag monatsbezug else geldleistungAlt betrag monatsbezug

/-- Befund: Die neue Fassung ist die des BDG (ausgewiesen: Definition). -/
theorem geldleistung_neu_wie_bdg (b m : Nat) :
    (geldleistungNeu b m = .geldbusse ↔ BDG.Disziplinar.geldstrafenart b m = .geldbusse) ∧
    (geldleistungNeu b m = .geldstrafe ↔ BDG.Disziplinar.geldstrafenart b m = .geldstrafe) := by
  unfold geldleistungNeu
  cases BDG.Disziplinar.geldstrafenart b m <;> simp

/-- Grenzen auf beiden Seiten, bei einem Monatsbezug von 3 000,00 € (300 000 Cent): Neue Fassung: 300 000 Cent (genau ein Monatsbezug) Geldbuße, 300 001 Geldstrafe, 1 500 000 (fünf Monatsbezüge) Geldstrafe,
    1 500 001 darüber. Alte Fassung: 150 000 (ein halber) Geldbuße, 150 001 Lücke, 299 999 Lücke, 300 000 Geldstrafe, 1 500 000 Geldstrafe, 1 500 001 darüber. Entscheidung am 31. 12. 2024 alt, am 1. 1. 2025 neu. -/
theorem strafrahmen_grenzen :
    geldleistungNeu 300000 300000 = .geldbusse ∧ geldleistungNeu 300001 300000 = .geldstrafe ∧
    geldleistungNeu 1500000 300000 = .geldstrafe ∧ geldleistungNeu 1500001 300000 = .ueberHoechstmass ∧
    geldleistungAlt 150000 300000 = .geldbusse ∧ geldleistungAlt 150001 300000 = .luecke ∧
    geldleistungAlt 299999 300000 = .luecke ∧ geldleistungAlt 300000 300000 = .geldstrafe ∧
    geldleistungAlt 1500000 300000 = .geldstrafe ∧ geldleistungAlt 1500001 300000 = .ueberHoechstmass ∧
    geldleistung ⟨2024, 12, 31⟩ 200000 300000 = .luecke ∧ geldleistung ⟨2025, 1, 1⟩ 200000 300000 = .geldbusse := by
  decide

/-- Befund: Die Lücke gibt es nur in der alten Fassung: Bei einer Entscheidung ab 1. 1. 2025 ist nie ein Betrag in der Lücke; in der alten Fassung bei jedem Monatsbezug ab 3 Cent ein Betrag (ein halber plus 1 Cent). -/
theorem luecke_nur_in_alter_fassung :
    (∀ (e : Datum) (b m : Nat), le ⟨2025, 1, 1⟩ e = true → geldleistung e b m ≠ .luecke) ∧
    (∀ m : Nat, 3 ≤ m → ∃ b, geldleistungAlt b m = .luecke) := by
  constructor
  · intro e b m he
    simp only [geldleistung, he, ite_true]
    unfold geldleistungNeu
    cases BDG.Disziplinar.geldstrafenart b m <;> simp
  · intro m hm
    refine ⟨m / 2 + 1, ?_⟩
    unfold geldleistungAlt
    have h1 : ¬ 2 * (m / 2 + 1) ≤ m := by omega
    have h2 : m / 2 + 1 < m := by omega
    simp [h1, h2]

/-! ## Maßgeblicher Monatsbezug (§ 70 Abs 2 LDG) -/

/-- § 70 Abs 2: Der maßgebliche Monatsbezug in Cent. `begangen` ist der Tag der Dienstpflichtverletzung (§ 123 Abs 99 Satz 1), `aktuell` der zum Zeitpunkt der Fällung des Disziplinarerkenntnisses beziehungsweise der Verhängung der
    Disziplinarverfügung gebührende Monatsbezug (`none`: es gebührt keiner), `letzter` der letzte gebührende. Für Dienstpflichtverletzungen bis 31. 12. 2024 bleibt es bei der alten Fassung des Abs 2: ohne gebührenden Monatsbezug
    gibt es keinen (`none`). Seit der neuen Fassung gilt dann der letzte gebührende. -/
def massgeblicherMonatsbezug (begangen : Datum) (aktuell : Option Nat) (letzter : Nat) : Option Nat :=
  if le begangen ⟨2024, 12, 31⟩ then aktuell else some (BDG.Disziplinar.massgeblicherMonatsbezug aktuell letzter)

/-- Befund: Bei einer Dienstpflichtverletzung am 31. 12. 2024 und fehlendem Monatsbezug gibt es keinen maßgeblichen (alte Fassung), bei einer am 1. 1. 2025 den letzten gebührenden (neu); gebührt ein Monatsbezug, ist es der aktuelle. -/
theorem monatsbezug_fassungen :
    massgeblicherMonatsbezug ⟨2024, 12, 31⟩ none 300000 = none ∧ massgeblicherMonatsbezug ⟨2025, 1, 1⟩ none 300000 = some 300000 ∧
    massgeblicherMonatsbezug ⟨2024, 12, 31⟩ (some 310000) 300000 = some 310000 ∧ massgeblicherMonatsbezug ⟨2025, 1, 1⟩ (some 310000) 300000 = some 310000 := by
  decide

/-! ## Verjährung (§ 72 LDG) -/

/-- Ergebnis der Verjährungsprüfung nach der Fassung. -/
inductive Verjaehrung where
  /-- Die Dienstpflichtverletzung ist der Behörde bis 31. 12. 2024 zur Kenntnis gelangt: Die alte Fassung des § 72 bleibt anzuwenden (§ 123 Abs 99); sie ist nicht modelliert. -/
  | alteFassungNichtModelliert
  /-- Die Dienstpflichtverletzung ist der Behörde ab 1. 1. 2025 zur Kenntnis gelangt: das Ergebnis nach der Rechnung des BDG. -/
  | neu (p : BDG.Disziplinar.Verjaehrungspruefung)
  deriving DecidableEq, Repr

/-- § 72 Abs 1 bis 4 und § 123 Abs 99 Satz 2: Prüfung, ob die Verfolgung wegen der Strafentscheidung am Tag `strafentscheidung` noch zulässig ist. -/
def pruefeVerjaehrung (v : BDG.Disziplinar.Verfolgung) (strafentscheidung : Datum) : Verjaehrung :=
  if le v.kenntnis ⟨2024, 12, 31⟩ then .alteFassungNichtModelliert
  else .neu (BDG.Disziplinar.pruefeVerjaehrung v strafentscheidung)

/-- Befund: Bei Kenntnis ab 1. 1. 2025 ist das Ergebnis genau das des BDG (ausgewiesen: Definition). -/
theorem ab_2025_wie_bdg (v : BDG.Disziplinar.Verfolgung) (s : Datum) (h : le v.kenntnis ⟨2024, 12, 31⟩ = false) :
    pruefeVerjaehrung v s = .neu (BDG.Disziplinar.pruefeVerjaehrung v s) := by
  simp [pruefeVerjaehrung, h]

/-- Befund: Bei Kenntnis bis 31. 12. 2024 gibt das Modell nie ein Ergebnis nach der neuen Fassung. -/
theorem verjaehrung_gate (v : BDG.Disziplinar.Verfolgung) (s : Datum) (h : le v.kenntnis ⟨2024, 12, 31⟩ = true) :
    pruefeVerjaehrung v s = .alteFassungNichtModelliert := by
  simp [pruefeVerjaehrung, h]

/-- Beispiele (alle Ausgänge). Felder von `BDG.Disziplinar.Verfolgung`: Kenntnis, Ende, Weg, Verfügung oder Anzeige, Einleitung, Zustellung der Einleitung, Hemmungstage, strafrechtliche Verjährung.
    Kenntnis 1. 3. 2025: sechs Monate enden am 1. 9. 2025 (Verfügung am 1. 9. verjährungsunterbrechend, am 2. 9. nicht, mit einem gehemmten Tag doch); Einleitung bis 1. 3. 2026 (Z 2), nicht am 2. 3. 2026;
    Strafe bis drei Jahre nach Zustellung der Einleitung (10. 3. 2026): bis 10. 3. 2029, nicht am 11. 3. 2029; Kenntnis am 31. 12. 2024: alte Fassung, am 1. 1. 2025 neue. -/
theorem verjaehrung_beispiele :
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfuegung, some ⟨2025, 9, 1⟩, none, none, 0, none⟩ ⟨2025, 10, 1⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfuegung, some ⟨2025, 9, 2⟩, none, none, 0, none⟩ ⟨2025, 10, 1⟩ = .neu .verjaehrtZ1SechsMonate ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfuegung, some ⟨2025, 9, 2⟩, none, none, 1, none⟩ ⟨2025, 10, 1⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 1⟩, some ⟨2026, 3, 10⟩, 0, none⟩ ⟨2029, 3, 10⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 2⟩, some ⟨2026, 3, 10⟩, 0, none⟩ ⟨2029, 3, 10⟩ = .neu .verjaehrtZ2EinJahr ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 1⟩, some ⟨2026, 3, 10⟩, 0, none⟩ ⟨2029, 3, 11⟩ = .neu .verjaehrtAbs1a ∧
    pruefeVerjaehrung ⟨⟨2024, 12, 31⟩, ⟨2024, 12, 1⟩, .disziplinarverfuegung, some ⟨2025, 1, 15⟩, none, none, 0, none⟩ ⟨2025, 2, 1⟩ = .alteFassungNichtModelliert ∧
    pruefeVerjaehrung ⟨⟨2025, 1, 1⟩, ⟨2024, 12, 1⟩, .disziplinarverfuegung, some ⟨2025, 1, 15⟩, none, none, 0, none⟩ ⟨2025, 2, 1⟩ = .neu .verfolgbar := by
  decide

end AustrianLawLean.LDG.Disziplinar
