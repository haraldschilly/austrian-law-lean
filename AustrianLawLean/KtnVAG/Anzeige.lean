import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Veranstaltungsgesetz 2010: Antrags- und Versagungsfristen, Strafrahmen (§§ 6, 15, 30)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 14. Dezember 2026, Gesetzesnummer 20000230
(„StF: LGBl. Nr. 27/2011“, Änderungen bis LGBl. Nr. 14/2026). Dokumentnummern der geltenden Fassung (Einzelansicht,
RIS, 14. Dezember 2026): § 6 LKT40011783 und § 15 LKT40011790 (ab 1. November 2017), § 30 LKT40020973 (ab
11. März 2026). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 6 Abs 1: „Einer Bewilligung bedürfen, sofern sie nicht vom Anwendungsbereich dieses Gesetzes ausgenommen
sind, folgende Veranstaltungen:“, etwa lit b „Veranstaltungen, zu denen während des gesamten
Veranstaltungszeitraums der jeweiligen Veranstaltung mehr als 20.000 Besucher oder Teilnehmer erwartet werden“ oder die
gleichzeitig „von 20.000 Besuchern oder Teilnehmern innerhalb der Veranstaltungsstätte besucht werden können“ (hier ohne
„mehr als“, anders als in der ersten Alternative und in § 2 Z 8 des Steiermärkischen Veranstaltungsgesetzes) (lit h ist entfallen). Die Buchstaben a bis j werden hier nicht einzeln modelliert; die Einordnung nach Gruppe ist Eingabe.

§ 15 Abs 1: Der Antrag muss „bei Veranstaltungen nach § 6 Abs. 1 lit. i und j spätestens vierzehn Tage, […]
bei Veranstaltungen nach § 6 Abs. 1 lit. d, e, f, g und h spätestens einen Monat […] bei Veranstaltungen nach
§ 6 Abs. 1 lit. a, b und c spätestens zwei Monate vor dem geplanten Beginn der Veranstaltung bei der
zuständigen Behörde einlangen.“

§ 15 Abs 4: „Ist die Behörde der Ansicht, dass die Voraussetzungen zur Versagung der Veranstaltung vorliegen, hat
sie“ lit a „die Bewilligung von Anträgen nach § 6 Abs. 1 lit. i und j innerhalb von 10 Tagen,“ lit b „[…] innerhalb
von drei Wochen und“ lit c „[…] innerhalb von sechs Wochen ab Einlangen des Antrages mit Bescheid zu versagen.“

§ 16 Abs 4 (in `KtnVAG.Verfahren.fristbeginn` modelliert, ändert den Beginn; Gesamtansicht des Gesetzes im RIS, 14. Dezember 2026): Die Fristen nach
§ 15 beginnen erst mit dem rechtzeitigen Einlangen eines mängelfreien und vollständigen Antrags, und ordnet die Behörde
weitere Unterlagen an (§ 16 Abs 3), erst mit deren Vorlage; die Behörde darf die
Entscheidungsfrist nach § 15 einmal angemessen verlängern.

§ 30 Abs 1 lit a: Verwaltungsübertretung, wer „bewilligungspflichtige Veranstaltungen ohne Bewilligung oder
abweichend von dieser durchführt“; § 30 Abs 2: „mit Geldstrafe bis zu 7260 Euro zu bestrafen.“

Das Gesetz gilt nur für **öffentliche** Veranstaltungen (§ 1 Abs 1) und nimmt viele Arten ganz aus (§ 1 Abs 2). Beides
setzt das Modell voraus und prüft es nicht.

Rechtsprechung: abgefragt im RIS am 14. Dezember 2026 (OGD-API) nach dem Normkürzel des RIS, `VeranstaltungsG Krnt 2010`
(unter dem Gesetzestitel findet die Suche nichts): VwGH 3 Dokumente zu einem Beschluss, LVwG keines. Zu § 6, § 15 und § 30
Abs 2 wurde keine Entscheidung gefunden. Der Beschluss (VwGH 13. 2. 2024, Ra 2024/02/0025,
ECLI:AT:VWGH:2024:RA2024020025.L00) betrifft § 33 Abs 7 (Weitergeltung von Altbewilligungen) und das Verbot am Karfreitag nach
§ 8 Abs 3 in der damaligen Fassung. Dieses ausnahmslose Verbot hat der VfGH mit Ablauf des 31. Dezember 2025 aufgehoben
(11. 12. 2024, G 110/2024, ECLI:AT:VFGH:2024:G110.2024); seit LGBl. Nr. 14/2026 gilt am Karfreitag ein eingeschränktes Verbot (§ 8 Abs 4).
Schlussbestimmungen gelesen: § 33 betrifft das Inkrafttreten der
Stammfassung (2011) und anhängige Verfahren; § 6, § 15 und § 30 stehen in der Fassung LGBl. Nr. 65/2017 bzw. 14/2026.

## Befunde

* **Die Frist richtet sich nach der Gruppe, nicht nach der Größe allein:** Für die Gruppen a bis c ist der Antrag
  zwei Monate, für d bis h einen Monat und für i und j vierzehn Tage vorher einzureichen (`antragsfrist`).
* **Die Versagungsfrist ist für jede Gruppe kürzer als die Antragszeit:** Langt ein vollständiger, mängelfreier
  Antrag rechtzeitig ein, ordnet die Behörde keine weiteren Unterlagen an und verlängert sie die Frist nicht (§ 16 Abs 3
  und Abs 4), endet die Versagungsfrist vor dem Beginn (`versagung_in_antragszeit`, mit der kürzesten Länge der Monate, ohne
  Verschiebung des Fristendes, Annahmen 1 und 3).
* **Keine Monatsfrist ist in Tagen festgelegt:** Die Fristen nach Monaten bleiben als `Frist.monate`, die
  Umrechnung ist nur eine Untergrenze (Annahme 1): ein Monat mindestens 28 Tage, zwei Monate mindestens 59 Tage.

## Annahmen und Lesarten

1. **Lesart Monat:** Für die Rechnung „in Tagen“ zählen `n` Monate mit ihrer kürzesten Länge
   `Datum.monateUntergrenze n` (ein Monat 28 Tage, zwei Monate 59 Tage; `tageMindest`). Für die Rechnung vorwärts ist
   diese Schranke in `Datum.monate_laenge` bewiesen und scharf (`Datum.monate_untergrenze_erreicht`). Das Gesetz zählt
   rückwärts vom Beginn („vor dem geplanten Beginn“); auch dann ist die Frist nicht kürzer: Liegt der Tag gleicher
   Zahl im früheren Monat, ist es dieselbe Spanne wie vorwärts, und fehlt er (etwa der 31.), liegt der letzte Tag
   jenes Monats noch früher. Die Schranke ist für den Satz `versagung_in_antragszeit` die ungünstigste Annahme. Ob
   Monatsfristen nach § 32 AVG zu rechnen sind, ist hier nicht modelliert.
2. **Gruppen als Eingabe:** Welche Buchstaben des § 6 Abs 1 eine Veranstaltung erfüllt, ist eine Tatfrage und
   wird als `Kategorie` eingegeben. Die Gruppen a bis c, d bis h und i bis j sind nach § 15 zusammengefasst.
3. **Keine Verschiebung des Fristendes:** Nach § 33 Abs 2 AVG verschiebt sich ein Fristende an einem Samstag, Sonntag,
   Feiertag, Karfreitag oder 24. Dezember auf den nächsten anderen Tag. Das Modell rechnet ohne diese Regel. Gilt sie auch
   für die Versagungsfrist, trägt der Befund zur Versagungsfrist für lit i und j nicht immer: Langt der Antrag für den
   2. April 2024 am 19. März ein, fällt der zehnte Tag auf den Karfreitag und das Fristende auf den Dienstag nach Ostern,
   also auf den Tag des Beginns. Für die beiden anderen Gruppen reicht der Abstand immer. Offen ist auch, ob statt § 33
   Abs 2 AVG Art 5 des Europäischen Fristenübereinkommens gilt (Issue #934 fragt das für andere Verwaltungsfristen).

## Nicht modelliert

* Die Tatbestände des § 6 Abs 1 lit a bis j im Einzelnen (Tourneebetrieb, Motorsport, Peep-Shows, Tierschauen,
  Pratermäßige Veranstaltungen).
* §§ 1, 2, 3, 7 und 8 (Geltung, Ausnahmen, freie Veranstaltungen, Verbotstage) stehen in `KtnVAG.Geltung`; §§ 4, 6 Abs 4, 12,
  15 Abs 2 und 4 bis 8 und § 16 Abs 4 (Verlässlichkeit, Bewilligung, Stätten, Entscheidungsfristen, Genehmigungsfiktion) in
  `KtnVAG.Verfahren`. Dieses Modul zählt die Versagungsfrist ab Einlangen; verschiebt § 16 Abs 4 den Beginn, gilt
  `KtnVAG.Verfahren.fristbeginn`.
* §§ 9, 10, 13, 17, 20, 22 und 33 stehen in `KtnVAG.Betrieb`; nicht modelliert sind § 11, § 14, § 19, § 21 und § 23 bis § 26.
* § 15 Abs 1 letzter Satz (die Behörde darf einen verspäteten Antrag zurückweisen oder trotzdem behandeln).
* § 30 Abs 1 lit b bis n im Einzelnen. Rahmen, Versuch und Subsidiarität stehen in `KtnVAG.Betrieb.strafbar30`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 15, 30 Kärntner Veranstaltungsgesetz 2010 | `antragsfrist`, `versagungsfrist`, `versagung_in_antragszeit`

namespace AustrianLawLean.KtnVAG.Anzeige

/-- Gruppe der Veranstaltung nach § 15 Abs 1 (Zusammenfassung der Buchstaben des § 6 Abs 1):
`ij` für lit i und j, `defgh` für lit d bis h, `abc` für lit a bis c. -/
inductive Kategorie where
  | ij
  | defgh
  | abc
  deriving DecidableEq, Repr

/-- Eine Frist in ihrer Einheit, wie das Gesetz sie nennt. -/
inductive Frist where
  | tage (n : Nat)
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 15 Abs 1: der Antrag muss einlangen: lit a (i, j) vierzehn Tage, lit b (d bis h) einen Monat,
lit c (a bis c) zwei Monate vor dem geplanten Beginn. -/
def antragsfrist : Kategorie → Frist
  | .ij => .tage 14
  | .defgh => .monate 1
  | .abc => .monate 2

/-- § 15 Abs 4: die Behörde hat, wenn die Voraussetzungen zur Versagung vorliegen, innerhalb von
lit a (i, j) 10 Tagen, lit b (d bis h) drei Wochen, lit c (a bis c) sechs Wochen ab Einlangen mit Bescheid
zu versagen. -/
def versagungsfrist : Kategorie → Frist
  | .ij => .tage 10
  | .defgh => .wochen 3
  | .abc => .wochen 6

/-- Lesart (Annahme 1): `n` Monate mit ihrer kürzesten Länge (`Datum.monateUntergrenze`: ein Monat 28 Tage, zwei
Monate 59 Tage), eine Woche sind 7 Tage. -/
def tageMindest : Frist → Nat
  | .tage n => n
  | .wochen n => 7 * n
  | .monate n => Grundlagen.Datum.monateUntergrenze n

/-- § 15 Abs 1 lit c und § 15 Abs 4 lit c: zwei Monate sind mindestens 59 Tage; sechs Wochen sind 42 Tage.
Definitionsentfaltung (ausgewiesen). -/
theorem abc_fristen : tageMindest (antragsfrist .abc) = 59 ∧ tageMindest (versagungsfrist .abc) = 42 := by
  decide

/-- § 15 Abs 1: Ein Antrag, der `tage` Tage vor Beginn einlangt, ist **sicher verspätet**, wenn er auch die
Mindestdauer der Frist (Annahme 1: ein Monat mindestens 28, zwei Monate mindestens 59 Tage) unterschreitet. Das Gegenteil
heißt nicht „rechtzeitig“: die Monate können länger sein, das Modell rechnet sie nach dem Kalender nicht aus. Ob die
Behörde einen verspäteten Antrag zurückweist oder trotzdem behandelt (§ 15 Abs 1 letzter Satz), ist nicht modelliert. -/
def antragSicherVerspaetet (k : Kategorie) (tage : Nat) : Bool :=
  decide (tage < tageMindest (antragsfrist k))

/-- § 15 Abs 1: die Grenzen der sicheren Verspätung beidseitig: 13/14 (ij), 27/28 (defgh), 58/59 (abc). Ab der
Mindestdauer ist das Modell nicht mehr sicher (Kalendermonate). -/
theorem antrag_sicher_verspaetet_grenzen :
    antragSicherVerspaetet .ij 13 = true ∧ antragSicherVerspaetet .ij 14 = false ∧
      antragSicherVerspaetet .defgh 27 = true ∧ antragSicherVerspaetet .defgh 28 = false ∧
      antragSicherVerspaetet .abc 58 = true ∧ antragSicherVerspaetet .abc 59 = false := by
  decide

/-- Die Versagungsfrist ist in jeder Gruppe kürzer als die kürzeste Antragszeit: Läuft sie ab dem Einlangen eines
rechtzeitigen Antrags (vollständig und mängelfrei, ohne Verlängerung nach § 16 Abs 4 und ohne Verschiebung nach § 33 Abs 2
AVG, Annahme 3), endet sie vor dem Beginn. -/
theorem versagung_in_antragszeit (k : Kategorie) :
    tageMindest (versagungsfrist k) < tageMindest (antragsfrist k) := by
  cases k <;> decide

/-- Anwendung von `versagung_in_antragszeit` auf die Gruppe lit d bis h: drei Wochen (21 Tage) gegen mindestens einen
Monat (28 Tage). -/
example : tageMindest (versagungsfrist .defgh) = 21 ∧ tageMindest (antragsfrist .defgh) = 28 ∧
    tageMindest (versagungsfrist .defgh) < tageMindest (antragsfrist .defgh) :=
  ⟨by decide, by decide, versagung_in_antragszeit .defgh⟩

/-- § 15 Abs 1: die Antragsfristen in Tagen (Definitionsentfaltung, ausgewiesen), mit der Lesart aus Annahme 1: vierzehn
Tage (ij), ein Monat mindestens 28 Tage (defgh), zwei Monate mindestens 59 Tage (abc). -/
theorem antragsfrist_werte :
    tageMindest (antragsfrist .ij) = 14 ∧ tageMindest (antragsfrist .defgh) = 28 ∧
      tageMindest (antragsfrist .abc) = 59 := by
  decide

/-- § 15 Abs 4: die Versagungsfristen in Tagen (Definitionsentfaltung, ausgewiesen): zehn Tage (ij), drei Wochen (defgh),
sechs Wochen (abc). -/
theorem versagungsfrist_werte :
    tageMindest (versagungsfrist .ij) = 10 ∧ tageMindest (versagungsfrist .defgh) = 21 ∧
      tageMindest (versagungsfrist .abc) = 42 := by
  decide

/-- Beispiel: die Gruppe abc hat sechs Wochen (42 Tage) Versagungszeit; kam der Antrag 59 Tage vor Beginn (die
kürzeste Länge von zwei Monaten), endet sie 17 Tage vor Beginn. -/
example : tageMindest (versagungsfrist .abc) + 17 = tageMindest (antragsfrist .abc) := by decide

/-- § 30 Abs 2: Geldstrafe bis zu 7 260 Euro. -/
def hoechstStrafeEuro : Nat := 7260

example : hoechstStrafeEuro = 7260 := by decide

end AustrianLawLean.KtnVAG.Anzeige
