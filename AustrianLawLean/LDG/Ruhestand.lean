import AustrianLawLean.BDG.Ruhestand

/-!
# Landeslehrer: Ruhestand, Korridorpension, Austritt und Wiederaufnahme (§§ 12, 13c, 14, 17, 121j LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 12 (`NOR40205994`), § 13c (`NOR40269702`, in Kraft seit 1. Jänner 2026), § 14 (`NOR12111985`), § 17 (`NOR12111852`), § 121j (`NOR40269704`, Übergang zu § 13c Abs 1).
Alle fünf lauten in den Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich (§ 12, § 13c, § 17 mit `--datum` geprüft); eine kundgemachte künftige Fassung gibt es nicht.
Eine Altersgrenze („Übertritt in den Ruhestand“ mit 65) kennt die RIS-Liste der geltenden Bestimmungen des LDG nicht (kein § 13); sie wird nicht modelliert.

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`.

Zitate:
* **§ 12 Abs 1 LDG:** „Der Landeslehrer ist von Amts wegen oder auf seinen Antrag in den Ruhestand zu versetzen, wenn er dauernd dienstunfähig ist.“
* **§ 12 Abs 3 LDG:** „Der Landeslehrer ist dienstunfähig, wenn er infolge seiner gesundheitlichen Verfassung seine dienstlichen Aufgaben nicht erfüllen und ihm kein mindestens gleichwertiger
  Arbeitsplatz zugewiesen werden kann, dessen Aufgaben er nach seiner gesundheitlichen Verfassung zu erfüllen imstande ist und der ihm mit Rücksicht auf seine persönlichen, familiären und
  sozialen Verhältnisse billigerweise zugemutet werden kann.“
* **§ 12 Abs 6 und 7 LDG:** „Die Versetzung in den Ruhestand wird mit Ablauf jenes Monats wirksam, in dem sie rechtskräftig wird. (7) Solange über eine zulässige und rechtzeitige Beschwerde gegen eine
  Versetzung in den Ruhestand nicht entschieden ist, gilt der Landeslehrer als beurlaubt.“
* **§ 12 Abs 8 LDG:** „Eine Versetzung in den Ruhestand nach den Abs. 1 bis 7 ist während einer (vorläufigen) 1. Suspendierung gemäß § 80 oder 2. Dienstenthebung gemäß § 40 des Heeresdisziplinargesetzes
  1985, BGBl. Nr. 294, nicht zulässig.“
* **§ 13c Abs 1 LDG („Korridorpension“):** „Die Landeslehrperson kann durch schriftliche Erklärung, aus dem Dienststand ausscheiden zu wollen, ihre Versetzung in den Ruhestand frühestens mit Ablauf
  des Monats bewirken, in dem sie ihr 63. Lebensjahr vollendet hat, wenn sie zum Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand eine ruhegenussfähige Gesamtdienstzeit
  (pensionswirksame Zeit) von 504 Monaten aufweist.“
* **§ 13c Abs 2 LDG:** „Die Versetzung in den Ruhestand wird mit Ablauf des Monats wirksam, den die Landeslehrperson bestimmt, frühestens jedoch mit Ablauf des dritten Monats, der der Abgabe der
  Erklärung folgt. Hat die Landeslehrperson keinen oder einen früheren Zeitpunkt bestimmt, so wird die Versetzung in den Ruhestand ebenfalls mit Ablauf des dritten Monats wirksam, der der Abgabe der
  Erklärung folgt.“
* **§ 13c Abs 3 LDG:** „Während einer (vorläufigen) Suspendierung nach § 80 kann eine Erklärung nach Abs. 1 nicht wirksam werden. In diesem Fall wird die Erklärung frühestens mit Ablauf des Monats
  wirksam, in dem die (vorläufige) Suspendierung geendet hat.“
* **§ 13c Abs 4 Satz 1 und 2 LDG:** „Die Erklärung nach Abs. 1 kann frühestens zwölf Monate vor dem beabsichtigten Wirksamkeitstermin der Ruhestandsversetzung abgegeben und bis spätestens einen Monat
  vor ihrem Wirksamwerden widerrufen werden. Diese Frist erhöht sich auf drei Monate für Inhaber von Leiterstellen, die gemäß § 26 neu auszuschreiben sind.“
* **§ 13c Abs 5 LDG:** „Die nach Abs. 1 erforderliche ruhegenussfähige Gesamtdienstzeit verringert sich um die Zeiten der Kindererziehung gemäß § 25a Abs. 3 und 7 Pensionsgesetz 1965 – PG 1965,
  BGBl. Nr. 340/1965, die nicht ruhegenussfähig sind, jedoch um höchstens sechs Monate pro Kind. Sich überlagernde Zeiten der Kindererziehung zählen für jedes Kind gesondert.“
* **§ 121j LDG (Einleitung):** „§ 13c Abs. 1 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, ist auf Versetzungen in den Ruhestand durch Erklärung, die nach Ablauf des 31. Dezember
  2025 wirksam werden, so anzuwenden, dass 1. an die Stelle des vollendeten 63. Lebensjahres das in der rechten Spalte genannte Alter (in vollendeten Jahren und Monaten) tritt, wenn die Landeslehrperson
  in dem in der linken Spalte genannten Zeitraum geboren ist“. Die Tabelle ist die des § 243a BDG (Alter 62 Jahre bis 62 Jahre und 10 Monate für Geburten bis 31. 3. 1965; Dienstzeit 480 bis 502
  Monate für Geburten bis 30. 9. 1966), siehe `BDG.Ruhestand.korridorAlterMonate` und `BDG.Ruhestand.korridorDienstzeitMonate`.
* **§ 14 Abs 2 und 3 LDG:** „Die Wiederaufnahme ist nur zulässig, wenn der Landeslehrer das 60. Lebensjahr noch nicht vollendet hat und es wahrscheinlich ist, daß er noch durch mindestens fünf Jahre
  seine dienstlichen Aufgaben versehen kann. (3) Der Landeslehrer hat den Dienst spätestens zwei Wochen nach Rechtskraft des Bescheides, mit dem die Wiederaufnahme in den Dienststand verfügt wird, anzutreten.“
* **§ 17 Abs 1 bis 3 LDG:** „Der Landeslehrer kann schriftlich seinen Austritt aus dem Dienstverhältnis erklären. (2) Die Austrittserklärung wird mit Ablauf des Monates wirksam, den der Landeslehrer
  bestimmt, frühestens jedoch mit Ablauf des Monates, in dem sie abgegeben wurde. Hat der Landeslehrer keinen oder einen früheren Zeitpunkt der Wirksamkeit bestimmt, so wird die Austrittserklärung
  ebenfalls mit Ablauf des Monates wirksam, in dem sie abgegeben wurde. (3) Der Landeslehrer kann die Erklärung nach Abs. 1 bis spätestens einen Monat vor ihrem Wirksamwerden widerrufen. Ein späterer
  Widerruf wird nur wirksam, wenn die Dienstbehörde ausdrücklich zugestimmt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §12" --gericht Vwgh --text` (117 Treffer, die ersten zehn gelesen); `"LDG 1984 §14"` (2 Treffer, alle gelesen): VwGH 86/12/0040: „Es besteht kein Rechtsanspruch des wegen Dienstunfähigkeit (§ 12 Abs 1 Landeslehrer-DienstrechtsG) in den Ruhestand versetzten Landeslehrers, durch Ernennung wieder in den Dienststand aufgenommen zu werden“ (Rechtslage 1986; das Modul prüft nur die Grenzen des Abs 2 und 3); `"LDG 1984 §17"` ergibt 0 Treffer.
* **VwGH Ra 2016/12/0116 (ECLI:AT:VWGH:2017:RA2016120116.L01):** „Es folgt aus dem unzweideutigen Wortlaut der Bestimmung des § 12 Abs. 6 LDG 1984, dass eine rückwirkende Ruhestandsversetzung mit einem
  Wirksamkeitsbeginn vor der Rechtskraft des angefochtenen Bescheids nicht möglich ist.“ Das Modell kennt deshalb nur den Monatsletzten des Monats der Rechtskraft (`LDG.Ruhestand.versetzung`).
* **VwGH Ra 2016/12/0079 (ECLI:AT:VWGH:2017:RA2016120079.L02):** „Die maßgebliche Grenze für eine "dauernde" Dienstunfähigkeit liegt bei zwei Jahren“. Das Modell setzt die Grenze bei einer Prognose von
  mindestens 24 Monaten (`LDG.Ruhestand.dauerndAbMonaten`); ob bei genau 24 Monaten „dauernd“ vorliegt, sagt der Rechtssatz nicht: **Lesart, Issue-Kandidat.**
* **VwGH Ro 2019/12/0006 (ECLI:AT:VWGH:2020:RO2019120006.J01):** „Die dauernde Dienstunfähigkeit des Beamten ist in Bezug auf den konkret innegehabten, wirksam zugewiesenen Arbeitsplatz zu prüfen“; weiter:
  „Eine Herabsetzung der Jahresnorm bzw. Lehrverpflichtung aus beliebigem Anlass gemäß § 45 LDG 1984 kann nur über Antrag der Beamtin/des Beamten erfolgen.“ Ohne Antrag ist deshalb von einem Arbeitsplatz mit voller
  Lehrverpflichtung auszugehen (`LDG.Ruhestand.massstabLehrverpflichtung`).
* **VwGH Ra 2022/12/0061 (ECLI:AT:VWGH:2025:RA2022120061.L04):** „Die Beurteilung der Dienstbehörde, ob Dienstfähigkeit vorliegt, ist für das VwG nicht bindend, sondern unterliegt im Beschwerdeverfahren, in dem
  der Dienstbehörde Parteistellung zukommt, einer nachprüfenden Kontrolle durch das VwG.“ Ob dauernde Dienstunfähigkeit vorliegt, ist deshalb Parameter (Wertung auf Befund und Gutachten), nicht Ergebnis des Modells.

## Befunde

* **Ruhestandsversetzung wegen Dienstunfähigkeit (`kein_ruhestand_bei_suspendierung`, `versetzung_wirksam_monatsletzter`):** Sie setzt dauernde Dienstunfähigkeit voraus (Prognose mindestens zwei Jahre
  und kein zumutbarer gleichwertiger Arbeitsplatz), tritt nie während einer (vorläufigen) Suspendierung oder Dienstenthebung ein und wird mit Ablauf des Monats wirksam, in dem sie rechtskräftig wird; bis zur
  Entscheidung über eine zulässige und rechtzeitige Beschwerde gilt der Landeslehrer als beurlaubt.
* **Maßstab Lehrverpflichtung (`massstab_ohne_antrag_voll`):** Geprüft wird der Arbeitsplatz mit der tatsächlichen, nur auf Antrag herabgesetzten Lehrverpflichtung; ohne Antrag die volle.
* **Korridorpension (`korridor_wie_bdg`, `korridor_ldg_grenzen`):** Der LDG-Text und die Übergangstabelle sind die des BDG (§ 15c, § 243a): Wer am 31. 12. 1963 geboren ist, braucht 62 Jahre und 480 Monate, wer am
  1. 1. 1964 geboren ist 62 Jahre und 2 Monate und 482 Monate, wer am 1. 10. 1966 geboren ist 63 Jahre und 504 Monate. Das Modell hat sie vom BDG übernommen; dort stand bis AP 167 für alle Jahrgänge 63 und 504 (berichtigt).
* **Suspendierung (`korridor_nie_vor_suspendierungsende`):** Eine Erklärung wird während einer (vorläufigen) Suspendierung nicht wirksam, frühestens mit Ablauf des Monats, in dem die Suspendierung geendet hat.
* **Austritt (`austritt_nie_vor_abgabemonat`):** Der Austritt wird frühestens mit Ablauf des Monats der Abgabe wirksam; ein früher gewünschter Zeitpunkt ändert das nicht.
* **Wiederaufnahme (`wiederaufnahme_alter_grenze`):** Sie ist nur zulässig, solange das 60. Lebensjahr nicht vollendet ist und die Prognose mindestens fünf weitere Dienstjahre erwarten lässt; der Dienst ist
  spätestens vierzehn Tage nach der Rechtskraft anzutreten.

**Annahmen und Lesarten:**
* Der Widerruf der Erklärung (§ 13c Abs 4, § 17 Abs 3) rechnet nach Monaten (Monatsindex des Wirksamkeitsmonats minus einen beziehungsweise drei, `BDG.Ruhestand.widerrufBisMonat`): Wirksam mit Ablauf 30. 4.,
  Widerruf bis Ablauf März; nach dem Tag gerechnet (30. 4. minus ein Monat gleicher Benennung) wäre der 30. 3. der letzte Tag. Die Lesart ist nicht entschieden. **Issue-Kandidat.**
* Die Zwölf-Monats-Grenze der Erklärung (§ 13c Abs 4 Satz 1) rechnet nach Monaten wie im BDG.
* Dienstunfähigkeit ist durch zwei Angaben des Aufrufers dargestellt (Prognose in Monaten, zumutbarer gleichwertiger Arbeitsplatz). Die Dienstbehörde kann das Ergebnis nicht durch eine Zuweisung auf Zeit abwenden
  (das kennt § 14 Abs 5 BDG, nicht § 12 LDG).
* „Noch nicht vollendet“ (§ 14 Abs 2) nach der Konvention des Repositories (`Grundlagen.Lebensalter`): am Geburtstag ist das Lebensjahr vollendet.
* „Zwei Wochen nach Rechtskraft“ (§ 14 Abs 3): vierzehn Tage nach dem Tag der Rechtskraft (`Grundlagen.Datum.plusTage`); die Frist wird nicht nach § 33 Abs 2 AVG (Samstag, Sonntag, Feiertag) verschoben; ob § 33 AVG hier gilt, ist offen (keine Entscheidung gefunden): **Lesart, Issue-Kandidat.**

## Nicht modelliert

* Die Altersgrenze (siehe oben), die Höhe von Ruhegenuss und Abschlägen (Pensionsgesetz 1965), die Zeiten, die zur ruhegenussfähigen Gesamtdienstzeit zählen (`PG 1965`), die Gutachten und die Beweiswürdigung zur Dienstunfähigkeit.
* Der Widerruf nach § 13c Abs 4 Satz 3 und 4 (später nur mit ausdrücklicher Zustimmung; bei Suspendierung jederzeit) und nach § 17 Abs 3 Satz 2, die Auflösung des Dienstverhältnisses nach § 16 und der Austritt während
  eines Disziplinarverfahrens.
* Die Beurlaubung nach § 12 Abs 7 ist nur als Ergebnis ausgewiesen, nicht ihre Dauer und die Bezüge (Gehaltsgesetz); Heeresdisziplinargesetz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Ruhestand

open Grundlagen
open Grundlagen.Datum
open BDG.Ruhestand

/-! ## Versetzung in den Ruhestand wegen Dienstunfähigkeit (§ 12 LDG) -/

/-- Die maßgebliche Grenze für „dauernde“ Dienstunfähigkeit: zwei Jahre (VwGH Ra 2016/12/0079). Lesart: Eine Prognose von mindestens 24 Monaten genügt. -/
def dauerndAbMonaten : Nat := 24

/-- Ist die Prognose „dauernd“ im Sinn des § 12 Abs 1 (Prognose in Monaten, Lesart: ab 24 Monaten)? -/
def dauernd (prognoseMonate : Nat) : Bool := decide (dauerndAbMonaten ≤ prognoseMonate)

/-- § 12 Abs 3: Dienstunfähig ist, wer seine Aufgaben nach der Prognose dauernd nicht erfüllen kann und dem kein mindestens gleichwertiger zumutbarer Arbeitsplatz zugewiesen werden kann.
    Baut auf `BDG.Ruhestand.Dienstunfaehigkeit` auf (gleicher Wortlaut wie § 14 Abs 2 BDG). -/
def dienstunfaehigLdg (prognoseMonate : Nat) (gleichwertigerArbeitsplatzZumutbar : Bool) : Bool :=
  dienstunfaehig ⟨dauernd prognoseMonate, gleichwertigerArbeitsplatzZumutbar⟩

/-- Grenze der Dauer: Bei einer Prognose von 23 Monaten liegt keine dauernde Dienstunfähigkeit vor, bei 24 (Lesart) und 25 schon; ein zumutbarer Arbeitsplatz schließt sie immer aus. -/
theorem dauernd_grenze :
    dienstunfaehigLdg 23 false = false ∧ dienstunfaehigLdg 24 false = true ∧ dienstunfaehigLdg 25 false = true ∧
    dienstunfaehigLdg 120 true = false := by
  decide

/-- Der Maßstab der Prüfung (VwGH Ro 2019/12/0006): die tatsächliche, nur auf Antrag herabgesetzte Lehrverpflichtung in Prozent der vollen; ohne Antrag 100. -/
def massstabLehrverpflichtung (herabsetzungBeantragt : Bool) (herabgesetztProzent : Nat) : Nat :=
  if herabsetzungBeantragt then herabgesetztProzent else 100

/-- Befund: Ohne Antrag auf Herabsetzung ist von der vollen Lehrverpflichtung auszugehen, gleich was eine Herabsetzung betragen hätte. -/
theorem massstab_ohne_antrag_voll (p : Nat) : massstabLehrverpflichtung false p = 100 := by
  simp [massstabLehrverpflichtung]

/-- Ergebnis der Prüfung einer Ruhestandsversetzung wegen Dienstunfähigkeit. -/
inductive Versetzung where
  /-- Nicht dienstunfähig im Sinn des § 12 Abs 3: keine Versetzung. -/
  | nichtDienstunfaehig
  /-- Während einer (vorläufigen) Suspendierung oder Dienstenthebung nicht zulässig (Abs 8). -/
  | nichtZulaessigSuspendiert
  /-- Beschwerde anhängig: der Landeslehrer gilt bis zur Entscheidung als beurlaubt, die Versetzung wird noch nicht wirksam (Abs 7). -/
  | beurlaubtBisEntscheidung
  /-- Die Versetzung wird mit Ablauf dieses Tages (Monatsletzter des Monats der Rechtskraft) wirksam (Abs 6). -/
  | wirksamMitAblauf (tag : Datum)
  deriving DecidableEq, Repr

/-- § 12 Abs 1, 6, 7 und 8: Prüfung der Versetzung bei Rechtskraft am `rechtskraft`. -/
def versetzung (prognoseMonate : Nat) (gleichwertigerArbeitsplatzZumutbar suspendiert beschwerdeAnhaengig : Bool) (rechtskraft : Datum) : Versetzung :=
  if !dienstunfaehigLdg prognoseMonate gleichwertigerArbeitsplatzZumutbar then .nichtDienstunfaehig
  else if suspendiert then .nichtZulaessigSuspendiert
  else if beschwerdeAnhaengig then .beurlaubtBisEntscheidung
  else .wirksamMitAblauf (monatsletzter rechtskraft)

/-- Befund: Während einer Suspendierung (oder Dienstenthebung nach dem Heeresdisziplinargesetz) tritt die Versetzung wegen Dienstunfähigkeit nie ein. -/
theorem kein_ruhestand_bei_suspendierung (p : Nat) (g b : Bool) (rk : Datum) (h : dienstunfaehigLdg p g = true) :
    versetzung p g true b rk = .nichtZulaessigSuspendiert := by
  simp [versetzung, h]

/-- Befund: Die Versetzung wirkt nie vor der Rechtskraft: Der Wirksamkeitstag ist der Monatsletzte des Monats der Rechtskraft, also nicht vor dem Tag der Rechtskraft. -/
theorem versetzung_wirksam_monatsletzter (rk : Datum) :
    versetzung 36 false false false rk = .wirksamMitAblauf (monatsletzter rk) := by
  simp [versetzung, dienstunfaehigLdg, dienstunfaehig, dauernd, dauerndAbMonaten]

/-- Beispiele (alle vier Ausgänge): Rechtskraft am 10. 3. 2027 führt zur Wirkung mit Ablauf des 31. 3. 2027; während einer Suspendierung nicht; mit anhängiger Beschwerde ist der Landeslehrer beurlaubt;
    bei Prognose von 12 Monaten (kein „dauernd“) keine Versetzung. -/
example :
    versetzung 36 false false false ⟨2027, 3, 10⟩ = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzung 36 false true false ⟨2027, 3, 10⟩ = .nichtZulaessigSuspendiert ∧
    versetzung 36 false false true ⟨2027, 3, 10⟩ = .beurlaubtBisEntscheidung ∧
    versetzung 12 false false false ⟨2027, 3, 10⟩ = .nichtDienstunfaehig ∧
    versetzung 36 false false false ⟨2028, 2, 10⟩ = .wirksamMitAblauf ⟨2028, 2, 29⟩ := by
  decide

/-! ## Korridorpension (§ 13c LDG mit § 121j) -/

/-- § 13c Abs 1 bis 5 mit § 121j: Prüfung der Erklärung der Korridorpension. Wortlaut und Übergangstabelle sind die des BDG (§ 15c, § 243a); die Rechnung ist `BDG.Ruhestand.korridorpension`
    (Alter nach `BDG.Ruhestand.korridorAlterMonate`, Dienstzeit nach `BDG.Ruhestand.korridorDienstzeitMonate`). -/
def korridorpension (geb : Datum) (gesamtdienstzeit abgabe : Nat) (gewuenscht : Option Nat) (kindererziehungJeKind : List Nat) : Fruehpension :=
  BDG.Ruhestand.korridorpension geb gesamtdienstzeit abgabe gewuenscht kindererziehungJeKind

/-- § 13c Abs 3: Während einer (vorläufigen) Suspendierung kann die Erklärung nicht wirksam werden; sie wird frühestens mit Ablauf des Monats wirksam, in dem die Suspendierung geendet hat.
    `suspendierungEnde` ist der Monatsindex des Monats, in dem sie endet (`none`: keine Suspendierung). Ist die Erklärung noch nicht wirksam (Alter, Dienstzeit), bleibt das Ergebnis. -/
def korridorMitSuspendierung (geb : Datum) (gesamtdienstzeit abgabe : Nat) (gewuenscht : Option Nat) (kindererziehungJeKind : List Nat)
    (suspendierungEnde : Option Nat) : Fruehpension :=
  match korridorpension geb gesamtdienstzeit abgabe gewuenscht kindererziehungJeKind, suspendierungEnde with
  | .wirksam w, some e => .wirksam (max w e)
  | r, _ => r

/-- Befund: Die Korridorpension des LDG rechnet wie die des BDG (gleicher Wortlaut, gleiche Übergangstabelle); ausgewiesen (Definition). -/
theorem korridor_wie_bdg (geb : Datum) (z a : Nat) (g : Option Nat) (l : List Nat) :
    korridorpension geb z a g l = BDG.Ruhestand.korridorpension geb z a g l := rfl

/-- Befund: Die Übergangstabelle an ihren Grenzen im LDG: Geburt 31. 12. 1963 braucht 62 Jahre und 480 Monate, Geburt 1. 1. 1964 62 Jahre und 2 Monate und 482 Monate, Geburt 1. 10. 1966 63 Jahre und
    504 Monate. Der früheste Wirksamkeitsmonat von 31. 12. 1963 (Vollendung 30. 12. 2025) ist der Dezember 2025; also ist wegen § 121j nur noch eine Wirksamkeit ab Jänner 2026 modelliert. -/
theorem korridor_ldg_grenzen :
    korridorpension ⟨1963, 12, 31⟩ 480 (monatsindex ⟨2025, 10, 1⟩) none [] = .wirksam (monatsindex ⟨2026, 1, 1⟩) ∧
    korridorpension ⟨1963, 12, 31⟩ 479 (monatsindex ⟨2025, 10, 1⟩) none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1964, 1, 1⟩ 481 (monatsindex ⟨2026, 1, 1⟩) none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1964, 1, 1⟩ 482 (monatsindex ⟨2026, 1, 1⟩) none [] = .wirksam (monatsindex ⟨2026, 4, 1⟩) ∧
    korridorpension ⟨1966, 10, 1⟩ 503 (monatsindex ⟨2029, 6, 1⟩) none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1966, 10, 1⟩ 504 (monatsindex ⟨2029, 6, 1⟩) none [] = .wirksam (monatsindex ⟨2029, 9, 1⟩) ∧
    korridorpension ⟨1966, 10, 1⟩ 504 (monatsindex ⟨2029, 5, 1⟩) none [] = .alterNochNichtErreicht := by
  decide

/-- Befund: Mit einer Suspendierung wird die Erklärung nie vor dem Ende des Monats wirksam, in dem die Suspendierung geendet hat. -/
theorem korridor_nie_vor_suspendierungsende (geb : Datum) (z a : Nat) (g : Option Nat) (l : List Nat) (e w : Nat)
    (h : korridorMitSuspendierung geb z a g l (some e) = .wirksam w) : e ≤ w := by
  unfold korridorMitSuspendierung at h
  generalize korridorpension geb z a g l = r at h
  cases r <;> simp at h <;> omega

/-- Beispiele (Geburt 15. 5. 1964: 62 Jahre und 4 Monate, 484 Monate; Abgabe Juni 2026, Wirksamkeit September 2026): Eine Suspendierung bis Dezember 2026 verschiebt auf Dezember 2026; endete sie
    schon im August, bleibt es beim September; ohne Suspendierung bleibt es; fehlt die Dienstzeit, bleibt dieses Ergebnis. -/
example :
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) none [] (some (monatsindex ⟨2026, 12, 1⟩)) = .wirksam (monatsindex ⟨2026, 12, 1⟩) ∧
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) none [] (some (monatsindex ⟨2026, 8, 1⟩)) = .wirksam (monatsindex ⟨2026, 9, 1⟩) ∧
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) none [] none = .wirksam (monatsindex ⟨2026, 9, 1⟩) ∧
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 483 (monatsindex ⟨2026, 6, 1⟩) none [] (some (monatsindex ⟨2026, 12, 1⟩)) = .gesamtdienstzeitFehlt 1 := by
  decide

/-- § 13c Abs 4 Satz 1 und 2: Letzter Monat (Monatsindex), in dem die Erklärung ohne Zustimmung widerrufen werden kann: einen Monat vor dem Wirksamwerden, drei Monate bei einer nach § 26 neu auszuschreibenden Leiterstelle.
    Die Rechnung ist `BDG.Ruhestand.widerrufBisMonat`. -/
def widerrufBisMonat (wirksam : Nat) (leiterstelle : Bool) : Nat := BDG.Ruhestand.widerrufBisMonat wirksam leiterstelle

/-- Befund: Die Widerrufsfrist beträgt einen Monat, bei einer auszuschreibenden Leiterstelle drei: Wirksam mit Ablauf Juli 2027 (Monatsindex 7): Widerruf bis Juni, bei Leiterstelle bis April. -/
theorem widerruf_grenzen :
    widerrufBisMonat (monatsindex ⟨2027, 7, 1⟩) false = monatsindex ⟨2027, 6, 1⟩ ∧
    widerrufBisMonat (monatsindex ⟨2027, 7, 1⟩) true = monatsindex ⟨2027, 4, 1⟩ := by
  decide

/-! ## Austritt (§ 17 LDG) -/

/-- § 17 Abs 2: Der Monat (Monatsindex), mit dessen Ablauf die Austrittserklärung wirksam wird: der bestimmte Monat, frühestens der Monat der Abgabe; ohne oder mit früherem Zeitpunkt der Monat der Abgabe. -/
def austrittWirksamMonat (abgabe : Nat) (bestimmt : Option Nat) : Nat :=
  match bestimmt with
  | none => abgabe
  | some b => max abgabe b

/-- Befund: Der Austritt wird nie vor Ablauf des Monats der Abgabe wirksam, auch wenn ein früherer Zeitpunkt bestimmt wurde; ein späterer bestimmter Monat gilt. -/
theorem austritt_nie_vor_abgabemonat (abgabe : Nat) (b : Option Nat) :
    abgabe ≤ austrittWirksamMonat abgabe b ∧ (∀ x, b = some x → abgabe ≤ x → austrittWirksamMonat abgabe b = x) := by
  cases b <;> simp [austrittWirksamMonat] <;> omega

/-- Beispiele: Abgabe im März 2027: ohne Zeitpunkt, mit früherem (Jänner) und mit dem Abgabemonat wird der Austritt mit Ablauf März wirksam; mit Juni mit Ablauf Juni. -/
example :
    let marz := monatsindex ⟨2027, 3, 1⟩
    austrittWirksamMonat marz none = marz ∧ austrittWirksamMonat marz (some (monatsindex ⟨2027, 1, 1⟩)) = marz ∧
    austrittWirksamMonat marz (some marz) = marz ∧ austrittWirksamMonat marz (some (monatsindex ⟨2027, 6, 1⟩)) = monatsindex ⟨2027, 6, 1⟩ := by
  decide

/-- § 17 Abs 3 Satz 1: Letzter Monat (Monatsindex), in dem der Austritt ohne Zustimmung widerrufen werden kann: einen Monat vor dem Wirksamwerden. -/
def austrittWiderrufBisMonat (wirksam : Nat) : Nat := wirksam - 1

/-- Grenze: Wirksam mit Ablauf März 2027: Widerruf bis Ablauf Februar 2027. -/
example : austrittWiderrufBisMonat (monatsindex ⟨2027, 3, 1⟩) = monatsindex ⟨2027, 2, 1⟩ := by decide

/-! ## Wiederaufnahme in den Dienststand (§ 14 LDG) -/

/-- Ergebnis der Prüfung einer Wiederaufnahme in den Dienststand. -/
inductive Wiederaufnahme where
  /-- Die Wiederaufnahme ist zulässig; der Dienst ist spätestens an diesem Tag anzutreten (Abs 3). -/
  | zulaessig (dienstantrittSpaetestens : Datum)
  /-- Das 60. Lebensjahr ist schon vollendet. -/
  | alterUeberschritten
  /-- Die Prognose lässt weniger als fünf Dienstjahre erwarten. -/
  | prognoseZuKurz
  /-- Die Dienstfähigkeit ist nicht wiedererlangt (Abs 1). -/
  | nichtDienstfaehig
  deriving DecidableEq, Repr

/-- § 14 Abs 1 bis 3: Prüfung der Wiederaufnahme am `stichtag` (Tag der Rechtskraft des Bescheides); `dienstjahreErwartet` die Prognose in vollen Jahren (Wertung, Parameter). -/
def wiederaufnahme (geb stichtag : Datum) (dienstfaehigWieder : Bool) (dienstjahreErwartet : Nat) : Wiederaufnahme :=
  if !dienstfaehigWieder then .nichtDienstfaehig
  else if vollendetAmAnfang geb stichtag 60 then .alterUeberschritten
  else if dienstjahreErwartet < 5 then .prognoseZuKurz
  else .zulaessig (plusTage stichtag 14)

set_option maxRecDepth 100000 in
/-- Grenze des Alters: Wer am Tag der Rechtskraft den 60. Geburtstag hat (geboren 10. 3. 1967, Rechtskraft 10. 3. 2027), hat das Lebensjahr nach der Konvention des Repositories schon vollendet;
    am Vortag (9. 3. 2027) nicht; bei fünf Jahren Prognose genügt, bei vier nicht. Dienstantritt: vierzehn Tage nach der Rechtskraft. -/
theorem wiederaufnahme_alter_grenze :
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 10⟩ true 5 = .alterUeberschritten ∧
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 9⟩ true 5 = .zulaessig ⟨2027, 3, 23⟩ ∧
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 9⟩ true 4 = .prognoseZuKurz ∧
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 9⟩ false 5 = .nichtDienstfaehig := by
  decide

end AustrianLawLean.LDG.Ruhestand
