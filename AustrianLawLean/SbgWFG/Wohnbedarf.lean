import AustrianLawLean.SbgWFG.Personen
import AustrianLawLean.SbgWFG.Vertrag
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Wohnbauförderungsgesetz 2025: allgemeine Voraussetzungen, Wohnbedarf und Baubeginn (§§ 6, 10 und 20 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 26. Dezember 2026. § 6 (`LSB40028947`), § 10
(`LSB40028951`), § 20 (`LSB40028961`), alle in Kraft seit 1. Jänner 2025. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 6 Abs 1 (`LSB40028947`):** „Die zur Verwirklichung der Bau- bzw Sanierungsvorhaben erforderlichen behördlichen Genehmigungen, Bewilligungen udgl müssen vorliegen.“
* **§ 6 Abs 3 (`LSB40028947`):** „Bauvereinigungen darf eine Förderung solange nicht gewährt werden, als Mängel, die von der Landesregierung nach dem Wohnungsgemeinnützigkeitsgesetz festgestellt worden sind, nicht in der für ihre Behebung bescheidmäßig festgelegten Frist behoben worden sind.“
* **§ 10 Abs 1 (`LSB40028951`, Auszug):** „Ein entsprechender Wohnbedarf ist anzunehmen:“ 1. „wenn bisher eine Mietwohnung bewohnt wurde und nunmehr eine Wohnung im Eigentum erworben werden soll;“ 2. „bei einem Wechsel von einer Mietwohnung zu einer geförderten Mietwohnung;“ 3. „wenn sonstige Gründe vorliegen, die eine den tatsächlichen Verhältnissen besser angepasste Befriedigung des Wohnbedürfnisses erwarten lassen“ 4. „wenn die Anzahl der derzeit vorhandenen Wohnräume gemäß der Z 3 zwar ausreichend ist, die tatsächliche Wohnnutzfläche die förderbare Wohnnutzfläche jedoch um 9 m² über- oder unterschreitet.“
* **§ 10 Abs 2 (`LSB40028951`, Auszug):** „In Bezug auf die Größe der bestehenden Wohnung gelten jedenfalls als ausreichend:“ (es folgt die Tabelle der Wohnräume nach Personenzahl und Haushaltsart).
* **§ 20 Abs 1 (`LSB40028961`, Auszug):** „Mit der Ausführung eines Bauvorhabens, für das um Förderung angesucht wird, darf bei Objektförderungen vor Abschluss des Förderungsvertrages nicht begonnen werden. Auf Ansuchen kann eine schriftliche Zustimmung zum vorzeitigen Baubeginn erteilt werden.“ „kann auch noch nach Baubeginn gestellt werden.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025 (§ 49 Abs 1). Nach § 50 Abs 1 Z 1 ersetzen die §§ 8 bis 10 auch für Förderungen, die vor
2025 beantragt, zugesagt oder zugesichert wurden, den § 11 S.WFG 2015; `wohnbedarf` nimmt deshalb den Tag der Beurteilung als
`stichtag` und gibt davor `none`. `voraussetzungen6` und `baubeginnZulaessig` nehmen den Tag des Ansuchens und die Förderart
(`Vertrag.Foerderart`): Wo nach § 50 Abs 1 nicht feststeht, dass die Förderungsvoraussetzungen dieses Gesetzes gelten (Ansuchen
vor 2025 und die Fenster der Z 2 bis 5, etwa eine Objektförderung mit Ansuchen im Jänner 2025 und Baubeginn bis 31. Mai 2025),
sagen beide `none`. Die Sperre des § 6 Abs 3 wird am Tag der Gewährung beurteilt.

## Rechtsprechung

Abgefragt (26. 12. 2026) mit den Suchworten ‚Wohnbauförderung Wohnbedarf Salzburg‘ (VwGH, LVwG, Justiz, Entscheidungstexte): je
keine Treffer.

## Befunde

* **Eine Mietwohnung gegen eine gemietete ungeförderte Wohnung zu tauschen, steht in keiner der Ziffern 1 und 2**: dort hilft nur ein
  sonstiger Grund (Z 3) oder die Abweichung der Fläche (Z 4) (`mietwohnung_in_miete`).
* **Die Abweichung um 9 m² trägt den Bedarf nur, wenn die Zahl der Räume ausreicht**; reicht sie nicht fest aus, ist Z 4 offen
  (`flaeche_nur_bei_raeumen`).
* **Die Zustimmung zum vorzeitigen Baubeginn kann noch nach Baubeginn beantragt werden**; liegt sie vor, ist das Verbot im Modell
  eingehalten (Lesart, `zustimmung_heilt`).

## Nicht modelliert

* § 6 Abs 2 (Voraussetzungen durch Verordnung der Landesregierung).
* § 10 Abs 1 Z 3 im Einzelnen: welche Gründe eine angepasstere Befriedigung erwarten lassen, ist eine Wertung.
* § 20 Abs 2 (aus der Zustimmung folgt kein Anspruch) und die Folge eines Verstoßes gegen Abs 1: das Gesetz nennt an dieser Stelle keine.

## Lesarten

* **Lesart: ‚Ein entsprechender Wohnbedarf ist anzunehmen‘ zählt Fälle auf, in denen er vorliegt**; sonst sagt das Modell `offen`, nicht
  ‚kein Bedarf‘.
* **Lesart: ‚um 9 m² über- oder unterschreitet‘ heißt mindestens 9 m²** (auch größere Abweichungen).
* **Lesart zu Z 4:** Der Wortlaut verweist auf die ‚Z 3‘, die aber keine Zahl von Wohnräumen nennt; das Modell liest die Zahl aus der
  Tabelle des Abs 2.
* **Lesart: Die Tabelle des Abs 2 nennt nur, was ‚jedenfalls‘ ausreicht.** Weniger Räume sind `offen`, nicht unzureichend. Die
  Tabelle hat keine Zeile für die Hausstandsgründung (anders als § 12).
* **Lesart: Eine nach Baubeginn erteilte Zustimmung deckt den früheren Beginn.** Das Gesetz sagt nur, dass das Ansuchen auch
  noch nachher gestellt werden kann und dass es eine Zustimmung geben ‚kann‘; aus ihr folgt kein Anspruch (Abs 2).
* **Lesart zu § 6 Abs 3:** Während die Behebungsfrist läuft, ist nicht gesperrt (die Mängel sind noch nicht ‚nicht in der Frist
  behoben‘).
* **Lesart: Baubeginn am Tag des Vertragsabschlusses** ist `offen` (der Wortlaut zählt nur ‚vor‘).
-/

-- Modultabelle: §§ 6, 10, 20 SWFG 2025 | `flaeche_nur_bei_raeumen`, `zustimmung_heilt`, `raeume_tabelle`

namespace AustrianLawLean.SbgWFG.Wohnbedarf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5)
open AustrianLawLean.SbgWFG.Personen (gilt Haushalt raeumeNachGroesse raeumeBesonders)
open AustrianLawLean.SbgWFG.Vertrag (Foerderart gilt2025)

/-! ## § 10 Abs 2: ausreichende Zahl der Wohnräume -/

/-- § 10 Abs 2: die Zahl der Wohnräume, die für den Haushalt jedenfalls ausreicht. Die Zeile Hausstandsgründung des § 12 gibt es
    hier nicht. Bei Alleinerziehern, deren Haushalt größer ist als die Zeile mit fünf Räumen, zählt das Modell „für jede weitere
    Person 1 Wohnraum mehr“ dazu (die höhere Lesart, damit `ja` in jeder Lesart stimmt). -/
def raeumeGenug (h : Haushalt) : Nat :=
  let h' := { h with hausstandsgruendung := false }
  let unten := max (raeumeNachGroesse h'.personen) (raeumeBesonders h')
  if h.alleinerziehend && (decide (3 ≤ h.kinder) || decide (2 ≤ h.kinder) && decide (1 ≤ h.weitere))
  then max unten (5 + (h.kinder + h.weitere - 3)) else unten

/-- § 10 Abs 2: Sind die vorhandenen Räume ausreichend? Erreicht ihre Zahl die Tabelle, `ja`; sonst `offen` (die Tabelle nennt nur,
    was jedenfalls ausreicht). -/
def raeumeAusreichend (vorhandeneRaeume : Nat) (h : Haushalt) : Wertung :=
  if raeumeGenug h ≤ vorhandeneRaeume then .ja else .offen

/-! ## § 10 Abs 1: Wohnbedarf -/

/-- § 10 Abs 1 Z 1 und 2: was statt der bisherigen Wohnung beschafft werden soll. -/
inductive Vorhaben where
  /-- Eine Wohnung im Eigentum erwerben. -/
  | eigentumErwerben
  /-- Eine geförderte Mietwohnung beziehen. -/
  | gefoerderteMietwohnung
  /-- Etwas anderes, etwa eine Errichtung oder eine ungeförderte Mietwohnung. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Lage zur Beurteilung des Wohnbedarfs. Flächen in ganzen Quadratmetern. -/
structure Lage where
  /-- Bisher wird eine Mietwohnung bewohnt. -/
  bisherMiete : Bool
  vorhaben : Vorhaben
  /-- § 10 Abs 1 Z 3: sonstige Gründe für eine besser angepasste Befriedigung des Wohnbedürfnisses. -/
  sonstigeGruende : Wertung
  vorhandeneRaeume : Nat
  haushalt : Haushalt
  /-- § 10 Abs 1 Z 4: tatsächliche Wohnnutzfläche. -/
  tatsaechlichM2 : Nat
  /-- § 10 Abs 1 Z 4 mit § 11: förderbare Wohnnutzfläche. -/
  foerderbarM2 : Nat
  deriving Repr

/-- § 10 Abs 1 Z 4: Die tatsächliche Fläche weicht um mindestens 9 m² von der förderbaren ab. -/
def flaecheWeichtAb (tatsaechlich foerderbar : Nat) : Bool :=
  decide (foerderbar + 9 ≤ tatsaechlich) || decide (tatsaechlich + 9 ≤ foerderbar)

/-- § 10 Abs 1 Z 1, 2 und 4: die feststehenden Gründe und Z 4 mit der Raumzahl. -/
def grundZ124 (l : Lage) : Wertung :=
  Wertung.oder (.ofBool (l.bisherMiete && decide (l.vorhaben = .eigentumErwerben)))
    (Wertung.oder (.ofBool (l.bisherMiete && decide (l.vorhaben = .gefoerderteMietwohnung)))
      (Wertung.und (raeumeAusreichend l.vorhandeneRaeume l.haushalt) (.ofBool (flaecheWeichtAb l.tatsaechlichM2 l.foerderbarM2))))

/-- § 10 Abs 1: Ist ein Wohnbedarf anzunehmen? `ja`, wenn eine Ziffer erfüllt ist, sonst `offen` (nie `nein`: die Aufzählung sagt
    nicht, wann keiner besteht). Vor 2025 keine Aussage. -/
def wohnbedarf (stichtag : Datum) (l : Lage) : Option Wertung :=
  if !gilt stichtag then none
  else some (match Wertung.oder (grundZ124 l) l.sonstigeGruende with
    | .ja => .ja
    | _ => .offen)

/-! ## § 6: allgemeine Förderungsvoraussetzungen -/

/-- Die Angaben zu § 6 Abs 1 und 3. -/
structure Allgemein where
  /-- Abs 1: die erforderlichen behördlichen Genehmigungen und Bewilligungen liegen vor. -/
  genehmigungen : Bool
  /-- Abs 3: Der Förderungswerber ist eine Bauvereinigung. -/
  bauvereinigung : Bool
  /-- Abs 3: letzter Tag der bescheidmäßig festgelegten Frist zur Behebung von WGG-Mängeln (`none`: keine solchen Mängel
      festgestellt). -/
  maengelfristBis : Option Datum
  /-- Abs 3: die Mängel sind innerhalb der Frist behoben worden. -/
  behobenInFrist : Bool
  /-- Abs 3: die Mängel sind behoben, aber erst nach der Frist. -/
  behobenSpaeter : Bool
  deriving Repr

/-- § 6 Abs 3: Ist die Förderung einer Bauvereinigung wegen nicht behobener Mängel gesperrt? Solange die Frist läuft nein; danach
    `ja`, außer die Mängel wurden rechtzeitig behoben. Für Tage vor 2000 `offen`. Verspätet behoben ist `offen` („nicht in der … Frist behoben“ passt auch
    dann noch). Die Frist endet am nächsten Werktag, wo ihr Ende auf Samstag, Sonntag oder Feiertag fällt. -/
def maengelSperre (stichtag : Datum) (a : Allgemein) : Wertung :=
  match a.maengelfristBis with
  | none => .nein
  | some f =>
    if !a.bauvereinigung || a.behobenInFrist then .nein
    else if decide (f.jahr < 2000) || decide (stichtag.jahr < 2000) then .offen
    else
      let abgelaufen := Wertung.nicht ((endeAvgOderArt5 f).rechtzeitig stichtag.toTag)
      if a.behobenSpaeter then Wertung.und abgelaufen .offen else abgelaufen

/-- § 6 Abs 1 und 3: Darf in Hinblick auf § 6 gewährt werden? `art` und `ansuchen` bestimmen nach § 50 Abs 1, ob die
    Förderungsvoraussetzungen dieses Gesetzes gelten; die Sperre des Abs 3 („darf … nicht gewährt werden“) wird am Tag
    `gewaehrung` beurteilt. Sonst und bei Fristen vor 2000 keine Aussage. -/
def voraussetzungen6 (art : Foerderart) (ansuchen gewaehrung : Datum) (a : Allgemein) : Option Wertung :=
  if gilt2025 .foerderungsvoraussetzungen art ansuchen false ≠ .ja || a.maengelfristBis.any (fun d => decide (d.jahr < 2000)) then none
  else some (Wertung.und (.ofBool a.genehmigungen) (Wertung.nicht (maengelSperre gewaehrung a)))

/-! ## § 20: Baubeginn -/

/-- § 20 Abs 1: Ist der Baubeginn mit dem Verbot vereinbar? Bei anderen als Objektförderungen (`art`) gilt das Verbot nicht
    (`ja`). Bei einer Objektförderung, deren `art` den Baubeginn trägt, ist er ab dem Tag nach dem Vertragsabschluss erlaubt; ein
    früherer Beginn braucht die schriftliche Zustimmung, die auch nachträglich erteilt werden kann (`zustimmung`: liegt sie jetzt
    vor?). Am Tag des Vertrags selbst `offen`. Ein Verstoß hat im Gesetz hier keine genannte Folge. Steht nach § 50 Abs 1 nicht
    fest, dass dieses Gesetz gilt, keine Aussage. -/
def baubeginnZulaessig (art : Foerderart) (ansuchen : Datum) (zustimmung : Bool) (vertrag : Datum) : Option Wertung :=
  if gilt2025 .foerderungsvoraussetzungen art ansuchen false ≠ .ja then none
  else some (match art with
    | .objekt baubeginn =>
      if zustimmung || Datum.lt vertrag baubeginn then .ja
      else if baubeginn == vertrag then .offen
      else .nein
    | _ => .ja)

/-! ## Sätze -/

/-- § 10 Abs 2: die Zeilen der Tabelle. -/
theorem raeume_tabelle :
    raeumeGenug ⟨1, false, true, false, false, 0, 0⟩ = 2 ∧ raeumeGenug ⟨1, true, false, false, false, 0, 0⟩ = 3 ∧
    raeumeGenug ⟨3, false, false, false, false, 1, 1⟩ = 3 ∧ raeumeGenug ⟨4, false, false, false, false, 2, 1⟩ = 4 ∧
    raeumeGenug ⟨3, false, false, true, false, 2, 0⟩ = 4 ∧ raeumeGenug ⟨3, false, false, false, true, 2, 0⟩ = 4 ∧
    raeumeGenug ⟨5, false, false, false, false, 3, 1⟩ = 5 ∧ raeumeGenug ⟨7, false, false, false, false, 5, 1⟩ = 7 ∧
    raeumeGenug ⟨4, false, false, false, true, 3, 0⟩ = 5 := by decide

/-- Ehepaar mit zwei Kindern in einer Mietwohnung mit vier Zimmern und 90 m², förderbar 90 m². -/
def beispielLage : Lage :=
  { bisherMiete := true, vorhaben := .eigentumErwerben, sonstigeGruende := .nein, vorhandeneRaeume := 4,
    haushalt := ⟨4, false, false, false, false, 2, 1⟩, tatsaechlichM2 := 90, foerderbarM2 := 90 }

/-- § 10 Abs 1 Z 1 und 2: Die Miete gegen Eigentum oder eine geförderte Miete zu tauschen, trägt den Bedarf. -/
theorem wechsel_traegt :
    wohnbedarf ⟨2026, 3, 1⟩ beispielLage = some .ja ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .gefoerderteMietwohnung } = some .ja := by decide

/-- § 10 Abs 1: Der Tausch gegen eine ungeförderte Mietwohnung steht in keiner Ziffer. -/
theorem mietwohnung_in_miete :
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .anderes } = some .offen ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with bisherMiete := false, vorhaben := .anderes } = some .offen ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .anderes, sonstigeGruende := .ja } = some .ja ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with bisherMiete := false } = some .offen := by decide

/-- § 10 Abs 1 Z 4: Abweichung um genau 9 m² trägt den Bedarf, um 8 m² nicht; reicht die Raumzahl nicht fest aus, ist es offen. -/
theorem flaeche_nur_bei_raeumen :
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .anderes, tatsaechlichM2 := 99 } = some .ja ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .anderes, tatsaechlichM2 := 81 } = some .ja ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .anderes, tatsaechlichM2 := 98 } = some .offen ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .anderes, tatsaechlichM2 := 82 } = some .offen ∧
    wohnbedarf ⟨2026, 3, 1⟩ { beispielLage with vorhaben := .anderes, tatsaechlichM2 := 99, vorhandeneRaeume := 3 } = some .offen := by
  decide

/-- § 10: vor 2025 keine Aussage. -/
theorem vor_2025 : wohnbedarf ⟨2024, 12, 31⟩ beispielLage = none ∧ wohnbedarf ⟨2025, 1, 1⟩ beispielLage = some .ja := by decide

/-- Bauvereinigung mit Frist bis 2. März 2026 (Montag), Genehmigungen vorhanden. -/
def beispielMaengel : Allgemein :=
  { genehmigungen := true, bauvereinigung := true, maengelfristBis := some ⟨2026, 3, 2⟩, behobenInFrist := false,
    behobenSpaeter := false }

/-- § 6 Abs 3: am letzten Tag der Frist noch keine Sperre, am Tag danach schon; rechtzeitig behoben nie, verspätet offen. -/
theorem swfg_sperre_grenzen :
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ beispielMaengel = some .ja ∧
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 3⟩ beispielMaengel = some .nein ∧
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 3⟩ { beispielMaengel with behobenInFrist := true } = some .ja ∧
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 3⟩ { beispielMaengel with behobenSpaeter := true } = some .offen ∧
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 3⟩ { beispielMaengel with bauvereinigung := false } = some .ja ∧
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 3⟩ { beispielMaengel with maengelfristBis := none } = some .ja ∧
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 3⟩ { beispielMaengel with genehmigungen := false, maengelfristBis := none } = some .nein := by
  decide +kernel

/-- § 6 Abs 3: Fällt das Fristende auf einen Samstag (7. März 2026), läuft die Frist bis Montag, 9. März. -/
theorem sperre_wochenende :
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 9⟩ { beispielMaengel with maengelfristBis := some ⟨2026, 3, 7⟩ } = some .ja ∧
    voraussetzungen6 .eigentum ⟨2026, 1, 1⟩ ⟨2026, 3, 10⟩ { beispielMaengel with maengelfristBis := some ⟨2026, 3, 7⟩ } = some .nein := by
  decide +kernel

/-- § 6 Abs 3: Ein Ansuchen innerhalb der Frist hilft nicht, wenn erst nach ihr gewährt wird. -/
theorem sperre_am_tag_der_gewaehrung :
    voraussetzungen6 .eigentum ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ beispielMaengel = some .ja ∧
    voraussetzungen6 .eigentum ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ beispielMaengel = some .nein := by decide +kernel

/-- § 20 Abs 1: Die nachträgliche Zustimmung heilt den früheren Beginn; ohne sie ist er unzulässig. -/
theorem zustimmung_heilt :
    baubeginnZulaessig (.objekt ⟨2026, 4, 1⟩) ⟨2026, 1, 1⟩ false ⟨2026, 5, 1⟩ = some .nein ∧
    baubeginnZulaessig (.objekt ⟨2026, 4, 1⟩) ⟨2026, 1, 1⟩ true ⟨2026, 5, 1⟩ = some .ja ∧
    baubeginnZulaessig .eigentum ⟨2026, 1, 1⟩ false ⟨2026, 5, 1⟩ = some .ja ∧
    baubeginnZulaessig (.objekt ⟨2026, 5, 1⟩) ⟨2026, 1, 1⟩ false ⟨2026, 5, 1⟩ = some .offen ∧
    baubeginnZulaessig (.objekt ⟨2026, 5, 2⟩) ⟨2026, 1, 1⟩ false ⟨2026, 5, 1⟩ = some .ja ∧
    baubeginnZulaessig (.objekt ⟨2026, 4, 1⟩) ⟨2024, 12, 31⟩ false ⟨2026, 5, 1⟩ = none := by decide

/-- § 50 Abs 1 Z 3: Objektförderung mit Ansuchen im Jänner 2025 und Baubeginn bis 31. Mai 2025 steht unter dem S.WFG 2015; das
    Modell sagt dort weder zu § 6 noch zu § 20 etwas. -/
theorem altrecht_fenster :
    baubeginnZulaessig (.objekt ⟨2025, 3, 1⟩) ⟨2025, 1, 15⟩ false ⟨2025, 6, 1⟩ = none ∧
    voraussetzungen6 (.objekt ⟨2025, 3, 1⟩) ⟨2025, 1, 15⟩ ⟨2025, 6, 1⟩ { beispielMaengel with genehmigungen := false } = none ∧
    baubeginnZulaessig (.objekt ⟨2025, 7, 1⟩) ⟨2025, 1, 15⟩ false ⟨2025, 8, 1⟩ = some .nein := by decide

/-- § 6 Abs 3: Für eine Frist vor 2000 rechnet das Modell nicht. -/
theorem sperre_vor_2000 :
    maengelSperre ⟨2026, 3, 1⟩ { beispielMaengel with maengelfristBis := some ⟨1999, 3, 1⟩ } = .offen := by decide

end AustrianLawLean.SbgWFG.Wohnbedarf
