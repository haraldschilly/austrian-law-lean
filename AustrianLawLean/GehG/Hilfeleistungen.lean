import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.GehG.Grundsaetze

/-!
# Bundesbeamte: Vorschuss, besondere Hilfeleistungen, Sachleistungen, Wohnungsvergütung, Nebentätigkeit (§§ 23 bis 25 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 23 (`NOR40265637`), § 23a (`NOR40206522`), § 23b (`NOR40274356`), § 23c (`NOR40274354`), § 23d (`NOR40206525`), § 23e (`NOR40206526`),
§ 23f (`NOR40206527`), § 24 (`NOR40274332`), § 24a (`NOR40274355`), § 24b (`NOR40274334`), § 24c (`NOR12102460`), § 25 (`NOR40274335`).

Personenkreis: Beamtinnen und Beamte des Bundes (§ 1 Abs 1), nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 23 Abs 1 GehG:** „Dem Beamten kann auf Antrag ein Vorschuss bis zur Höhe von höchstens 12 000 € gewährt werden, wenn er“ unverschuldet in Notlage geraten ist oder sonst
  berücksichtigungswürdige Gründe vorliegen.
* **§ 23b Abs 2 GehG:** „Ein Vorschuss nach Abs. 1 Z 1 bis 3 ist höchstens bis zum 27-fachen Referenzbetrag gemäß § 3 Abs. 4 für Heilungskosten, Schmerzengeld sowie für jenes Einkommen […] zu leisten.“
* **§ 23c Abs 4 GehG:** „Der Bund erbringt eine einmalige Geldleistung an die Hinterbliebenen in der Höhe des 45-fachen Referenzbetrages gemäß § 3 Abs. 4.“
* **§ 24a Abs 3 GehG:** „Für Beamte des Dienststandes beträgt die Grundvergütung für 1. Naturalwohnungen 75 vH, 2. Dienstwohnungen 50 vH der Bemessungsgrundlage.“

## Rechtsprechung

Abgefragt (VwGH, nur Rechtssätze): § 23a (14 Treffer), § 23b (20 Treffer, die ersten 10 mit Text gelesen); § 24a nicht ausgewertet.
* **VwGH Ro 2024/12/0016 (ECLI:AT:VWGH:2025:RO2024120016.J01):** ‚Die vorläufige Übernahme nach § 23a setzt die weiteren Voraussetzungen des § 23b voraus‘ (Umschreibung). J02: ein zuerkanntes Teil-Schmerzengeld und irgendwelche
  Heilungskosten reichen nicht für die Übernahme des gesamten Schmerzengeldes.
* **VwGH Ro 2023/12/0052 (ECLI:AT:VWGH:2025:RO2023120052.J02):** ‚Die Anerkennung des Dienstunfalls durch den Versicherungsträger ist keine Voraussetzung des § 23a‘ (Umschreibung).
* **VwGH Ra 2023/12/0145 (ECLI:AT:VWGH:2026:RA2023120145.L06):** ‚Beim Vorschuss sind die Zinsen auf Schmerzengeld und Einkommen wie im ordentlichen Rechtsweg zu bemessen‘ (Umschreibung); der Anspruch in `vorschussBetrag` schließt sie ein.

## Spannungen

**Bloße Wortlautfragen:**
* § 23a: Die „besondere Hilfeleistung“ heißt „vorläufige Übernahme von Ansprüchen“; § 23c und § 23d gewähren aber auch eine endgültige Geldleistung. Das Modell rechnet Vorschuss (§ 23b) und Leistungen (§§ 23c, 23d) getrennt.
* § 23c Abs 2: Ob die Voraussetzung des entgangenen Unterhalts auch für Ehegatten und eingetragene Partner oder nur für Kinder gilt, folgt aus dem Satzbau nicht eindeutig; gerechnet ist die Lesart für alle.

## Annahmen

* Der Referenzbetrag (§ 3 Abs 4) ist Eingabe, berechenbar nach `GehG.Gehaltsschema.referenzbetrag`.
* Beträge in Cent, gerundet kaufmännisch.

## Nicht modelliert

* § 23 Abs 2 Satz 2 Ausgestaltung des Abzugs; § 24 Abs 1 Satz 2 und 3 (Bemessung der Vergütung durch Verordnung oder im Einzelfall, Höhe als Eingabe); § 24a Abs 5 (Anpassung an den Hauptmietzins: ob absolut oder verhältnismäßig, sagt der Text nicht).

@nicht-modelliert p23/abs1/s1: die Gewährung darf von Sicherstellungen abhängen; ob solche verlangt werden, ist Ermessen und ändert an der Zulässigkeit nichts
@nicht-modelliert p24/abs1/satz2: Bemessungsleitlinie für die Höhe (örtliche Verhältnisse, Gestehungskosten); die Vergütung ist keine Rechnung des Modells
@nicht-modelliert p24/abs1/satz3: Zuständigkeit für die Festsetzung durch Verordnung oder im Einzelfall; ohne Rechnung
@nicht-modelliert p24/abs2/satz1: Zuständigkeit für die Vergütung von Dienstkleidern; ohne Rechnung
@nicht-modelliert p24/abs2/satz4: Redaktionsvermerk zur Aufhebung früherer Absätze
@nicht-modelliert p24a/abs1/satz1: Grundpflicht zur monatlichen Vergütung für überlassene Wohnungen nach § 80 BDG 1979; ihr Umfang folgt aus Abs 2 bis 7, die Überlassung selbst ist Voraussetzung und wird nicht geprüft
@nicht-modelliert p24a/abs1/satz2: Zusammensetzung aus Grundvergütung und Anteilen; die Summe rechnet das Modell nicht, nur ihre Teile
@nicht-modelliert p24a/abs2/z1/satz1: Bemessungsgrundlage ist der vom Bund zu leistende Hauptmietzins: Eingabe der Grundvergütung
@nicht-modelliert p24a/abs2/z1/lita: Gegenstand der Z 1: Wohnungen, Eingabe
@nicht-modelliert p24a/abs2/z1/litb: Gegenstand der Z 1: sonstige Räumlichkeiten, Eingabe
@nicht-modelliert p24a/abs2/z1/s1: Bemessungsgrundlage bei gemieteten Räumlichkeiten: Eingabe
@nicht-modelliert p24a/abs2/z2: bei Eigentum des Bundes oder Erhaltungspflicht ist der erzielbare Neuvermietungs-Hauptmietzins Eingabe
@nicht-modelliert p24a/abs5/satz1: Anpassung an den Hauptmietzins: ob absolut oder verhältnismäßig, sagt der Text nicht; Folge: nach einer Mietzinsänderung rechnet das Modell die Grundvergütung nicht
@nicht-modelliert p24a/abs5/z1: wie Satz 1 (Festsetzung ab 1. April 1997)
@nicht-modelliert p24a/abs5/z2: wie Satz 1 (Mietwohnungen mit Festsetzung vor 1. April 1997)
@nicht-modelliert p24a/abs5/s1: wie Satz 1: Anpassung im Ausmaß der Mietzinsänderung
@nicht-modelliert p24b/abs3: bei Eigentumswohnungen richtet sich der Anteil nach dem Wohnungseigentumsgesetz; Folge: die Funktion für den Nutzflächenanteil gilt dafür nicht
@nicht-modelliert p24b/abs4/satz1: Verweis auf den II. Abschnitt des Heizkostenabrechnungsgesetzes mit Abweichungen; gerechnet sind nur die Abweichungen
@nicht-modelliert p24b/abs4/satz2: Fortsetzung der Verweisung auf das Heizkostenabrechnungsgesetz
@nicht-modelliert p24b/abs4/s1: Satzschluss der Aufzählung
@nicht-modelliert p24b/abs5: bei gemischt genutzten Gebäuden dürfen Pauschalbeträge festgesetzt werden (Ermessen); Folge: dann gilt nicht die Aufteilung nach Nutzfläche
@nicht-modelliert p24b/abs7: Festsetzung ähnlicher Verwendungen durch den Bundesminister; ob eine Verwendung dazu zählt, ist Eingabe
@nicht-modelliert p24c/abs1/satz3: die Vorleistung darf aufgerechnet werden; Zahlungsweg ohne Rechnung

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`: 257 Mutanten, 241 gültig, 237 getötet, 4 überlebt, alle gleichwertig (`Wertung.oder` ist symmetrisch, zweimal;
`<` statt `≤` bei gleichen Indexzahlen; 31. statt 30. Juni als Abrechnungsfrist). `neubemessungAb`, `indexBetragAb` und `abzufuehrenAnBund` haben keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 25 GehG (Vorschuss, Hilfeleistungen, Wohnungsvergütung, Nebentätigkeit) | `gehg_hilfe_vorschuss_grenzen`, `gehg_hilfe_hinterbliebene_je_einmal`, `gehg_hilfe_naturalwohnung_teurer`

namespace AustrianLawLean.GehG.Hilfeleistungen

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm folgemonatserster)

/-! ## Vorschuss und Geldaushilfe (§ 23) -/

/-- § 23 Abs 1: Höchstbetrag des Vorschusses in Cent. -/
def vorschussHoechst : Nat := 1200000

/-- § 23 Abs 1: Darf dem Beamten ein Vorschuss gewährt werden? `betrag` in Cent. `ja` heißt: die Gewährung ist zulässig (Ermessen, „kann“), kein Anspruch.
    Ohne Antrag, ohne unverschuldete Notlage und ohne sonst berücksichtigungswürdige Gründe sowie über 12 000 € ist er nicht zulässig.
    @key p23/abs1/satz1 @key p23/abs1/z1 @key p23/abs1/z2 -/
def vorschussZulaessig (antrag : Bool) (unverschuldeteNotlage sonstigeGruende : Wertung) (betrag : Nat) : Wertung :=
  if !antrag || decide (vorschussHoechst < betrag) then .nein else Wertung.oder unverschuldeteNotlage sonstigeGruende

example : vorschussZulaessig true .ja .nein 1200000 = .ja ∧ vorschussZulaessig true .nein .ja 1 = .ja ∧ vorschussZulaessig true .ja .ja 1200001 = .nein ∧
    vorschussZulaessig false .ja .ja 100 = .nein ∧ vorschussZulaessig true .nein .nein 100 = .nein ∧ vorschussZulaessig true .offen .nein 100 = .offen := by decide

/-- § 23 Abs 2 Satz 1: Ist ein Vorschuss mit dieser Tilgungsdauer (Monate) hereinzubringen? Längstens 120 Monate.
    @key p23/abs2/satz1 -/
def tilgungsdauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 120)

example : tilgungsdauerZulaessig 120 = true ∧ tilgungsdauerZulaessig 121 = false := by decide

/-- § 23 Abs 2 Satz 2: Beim Ausscheiden aus dem Dienststand sind zur Rückzahlung die zustehenden Geldleistungen heranzuziehen: höchstens der offene Rest.
    @key p23/abs2/satz2 -/
def heranzuziehenBeimAusscheiden (rest geldleistungen : Nat) : Nat := min rest geldleistungen

example : heranzuziehenBeimAusscheiden 500 200 = 200 ∧ heranzuziehenBeimAusscheiden 300 900 = 300 := by decide

/-- § 23 Abs 3: Darf eine Geldaushilfe gewährt werden? Der Text verlangt keinen Antrag.
    @key p23/abs3 -/
def geldaushilfeZulaessig (unverschuldeteNotlage sonstigeGruende : Wertung) : Wertung := Wertung.oder unverschuldeteNotlage sonstigeGruende

example : geldaushilfeZulaessig .ja .nein = .ja ∧ geldaushilfeZulaessig .nein .offen = .offen ∧ geldaushilfeZulaessig .nein .nein = .nein := by decide

/-- § 23 Abs 4: Voraussetzungen der Geldaushilfe für die Rechtsverteidigung. -/
structure Rechtsverteidigung where
  anzeigeWegenDienstlicherStraftat : Bool
  antrag : Bool
  kostenNachgewiesenUndNotwendig : Bool
  eingestellt : Bool
  freigesprochen : Bool
  deriving DecidableEq, Repr

/-- Alle Voraussetzungen erfüllt, mit Einstellung. -/
def musterVerteidigung : Rechtsverteidigung := ⟨true, true, true, true, false⟩

/-- § 23 Abs 4: Die zu gewährende Geldaushilfe in Cent: die nachgewiesenen notwendigen Kosten, höchstens das Dreifache des Referenzbetrags.
    `none`: kein Anspruch nach Abs 4 (etwa Verfahren noch offen oder Verurteilung).
    @key p23/abs4/satz1 @key p23/abs4/z2 @key p23/abs4/z2 @key p23/abs4/z3 @key p23/abs4/s1 -/
def verteidigungsaushilfe (f : Rechtsverteidigung) (kosten referenzbetrag : Nat) : Option Nat :=
  if f.anzeigeWegenDienstlicherStraftat && f.antrag && f.kostenNachgewiesenUndNotwendig && (f.eingestellt || f.freigesprochen) then
    some (min kosten (3 * referenzbetrag))
  else none

example : verteidigungsaushilfe musterVerteidigung 2000000 352235 = some 1056705 ∧ verteidigungsaushilfe musterVerteidigung 1000 352235 = some 1000 ∧
    verteidigungsaushilfe { musterVerteidigung with eingestellt := false, freigesprochen := true } 1000 352235 = some 1000 ∧
    verteidigungsaushilfe { musterVerteidigung with eingestellt := false } 1000 352235 = none ∧
    verteidigungsaushilfe { musterVerteidigung with anzeigeWegenDienstlicherStraftat := false } 1000 352235 = none ∧
    verteidigungsaushilfe { musterVerteidigung with antrag := false } 1000 352235 = none ∧
    verteidigungsaushilfe { musterVerteidigung with kostenNachgewiesenUndNotwendig := false } 1000 352235 = none := by decide

/-! ## Besondere Hilfeleistungen (§§ 23a, 23b) -/

/-- § 23a Z 1: Der Unfall. -/
inductive Unfall where
  /-- Dienstunfall nach § 90 Abs 1 B-KUVG. -/
  | dienstunfall
  /-- Arbeitsunfall nach § 175 Abs 1 ASVG. -/
  | arbeitsunfall
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 23a. -/
structure Hilfefall where
  beamtin : Bool
  unfall : Unfall
  inUnmittelbarerPflichtausuebung : Bool
  koerperverletzungOderGesundheitsschaedigung : Bool
  heilungskostenErwachsen : Bool
  /-- Erwerbsfähigkeit voraussichtlich durch so viele Kalendertage gemindert. -/
  minderungTage : Nat
  /-- Unfall im Zuge einer Ausbildung nach § 23c Abs 5 (siehe `ausbildungsunfallGleich`). -/
  ausbildungNachAbs5 : Bool
  deriving DecidableEq, Repr

/-- Beamtin mit Dienstunfall, Verletzung und Heilungskosten. -/
def musterHilfe : Hilfefall := ⟨true, .dienstunfall, true, true, true, 0, false⟩

/-- § 23a Z 1 (mit der Verweisung des § 23c Abs 1 Z 1): Dienst- oder Arbeitsunfall in unmittelbarer Ausübung der Pflichten oder
    in einer Ausbildung nach § 23c Abs 5.
    @key p23a/z1/satz1 @key p23a/z1/lita @key p23a/z1/litb @key p23a/z1/s1 -/
def unfallNach23a (f : Hilfefall) : Bool :=
  f.beamtin && f.unfall != .sonstiger && (f.inUnmittelbarerPflichtausuebung || f.ausbildungNachAbs5)

/-- § 23a: Die Grundvoraussetzungen der besonderen Hilfeleistung. Sind sie erfüllt, ist das Ergebnis `offen`: die vorläufige Übernahme gibt es nur mit den weiteren
    Voraussetzungen des § 23b (VwGH Ro 2024/12/0016), siehe `vorschussGebuehrt`. Fehlt eine, ist sie ausgeschlossen. Für Nichtbeamte sagt § 23a nichts.
    @key p23a/t1/satz1 @key p23a/z2 @key p23a/z3 -/
def hilfeleistung23a (f : Hilfefall) : Wertung :=
  if !f.beamtin then .offen
  else if unfallNach23a f && f.koerperverletzungOderGesundheitsschaedigung && (f.heilungskostenErwachsen || decide (10 ≤ f.minderungTage)) then .offen else .nein

example : hilfeleistung23a musterHilfe = .offen ∧ hilfeleistung23a { musterHilfe with heilungskostenErwachsen := false, minderungTage := 10 } = .offen ∧
    hilfeleistung23a { musterHilfe with heilungskostenErwachsen := false, minderungTage := 9 } = .nein ∧
    hilfeleistung23a { musterHilfe with unfall := .arbeitsunfall } = .offen ∧ hilfeleistung23a { musterHilfe with unfall := .sonstiger } = .nein ∧
    hilfeleistung23a { musterHilfe with inUnmittelbarerPflichtausuebung := false } = .nein ∧
    hilfeleistung23a { musterHilfe with inUnmittelbarerPflichtausuebung := false, ausbildungNachAbs5 := true } = .offen ∧
    hilfeleistung23a { musterHilfe with unfall := .sonstiger, ausbildungNachAbs5 := true } = .nein ∧
    hilfeleistung23a { musterHilfe with koerperverletzungOderGesundheitsschaedigung := false } = .nein ∧
    hilfeleistung23a { musterHilfe with beamtin := false } = .offen := by decide

/-- § 23b Z 1 bis 3: Die Grundlage für den Vorschuss. -/
inductive Grundlage where
  /-- Z 1: Beteiligung an einem Strafverfahren mit rechtskräftiger Entscheidung über Ersatzansprüche nach Prüfung ihres Bestands. -/
  | strafverfahren
  /-- Z 2: Ersatzansprüche im Zivilrechtsweg nach Prüfung rechtskräftig zugesprochen. -/
  | zivilurteil
  /-- Z 3 lit a bis d: Schädiger zurechnungsunfähig, unbekannt oder flüchtig, im Ausland mit aussichtsloser oder unzumutbarer Verfolgung, oder kein Verschulden eines Dritten. -/
  | zurechnungsunfaehig | unbekanntOderFluechtig | auslandAussichtslos | keinVerschuldenDritter
  | keine
  deriving DecidableEq, Repr

/-- § 23b Z 3: Liegt eine Lage der lit a bis d vor?
    @key p23b/z3/lita @key p23b/z3/litb @key p23b/z3/litc @key p23b/z3/litd -/
def nachZiffer3 : Grundlage → Bool
  | .zurechnungsunfaehig | .unbekanntOderFluechtig | .auslandAussichtslos | .keinVerschuldenDritter => true
  | _ => false

/-- § 23b mit § 23a: Gebührt ein Vorschuss als besondere Hilfeleistung? `schmerzengeld`: Es geht um den Vorschuss auf Schmerzengeld; dann ist die
    Mindestminderung des § 23a Z 3 nicht nötig (§ 23b Abs 2a).
    @key p23b/t1/satz1 @key p23b/z1 @key p23b/z2 @key p23b/z3/satz1 @key p23b/abs2a -/
def vorschussGebuehrt (f : Hilfefall) (g : Grundlage) (schmerzengeld : Bool) : Wertung :=
  if !f.beamtin then .offen
  else if unfallNach23a f && f.koerperverletzungOderGesundheitsschaedigung && (g != .keine) &&
      (schmerzengeld || f.heilungskostenErwachsen || decide (10 ≤ f.minderungTage)) then .ja else .nein

example : vorschussGebuehrt musterHilfe .zivilurteil false = .ja ∧ vorschussGebuehrt musterHilfe .strafverfahren false = .ja ∧
    vorschussGebuehrt musterHilfe .unbekanntOderFluechtig false = .ja ∧ vorschussGebuehrt musterHilfe .keine false = .nein ∧
    vorschussGebuehrt { musterHilfe with heilungskostenErwachsen := false } .zivilurteil true = .ja ∧
    vorschussGebuehrt { musterHilfe with heilungskostenErwachsen := false } .zivilurteil false = .nein ∧
    vorschussGebuehrt { musterHilfe with heilungskostenErwachsen := false, minderungTage := 10 } .zivilurteil false = .ja ∧
    vorschussGebuehrt { musterHilfe with heilungskostenErwachsen := false, minderungTage := 9 } .zivilurteil false = .nein ∧
    vorschussGebuehrt { musterHilfe with unfall := .sonstiger } .zivilurteil true = .nein ∧
    vorschussGebuehrt { musterHilfe with beamtin := false } .zivilurteil true = .offen ∧
    ([Grundlage.strafverfahren, .zivilurteil, .zurechnungsunfaehig, .unbekanntOderFluechtig, .auslandAussichtslos, .keinVerschuldenDritter, .keine].map nachZiffer3
      = [false, false, true, true, true, true, false]) := by decide

/-- § 23b Abs 2, 3 und 5: Der Vorschuss nach Abs 1 Z 1 bis 3 in Cent. `anspruch`: die (bei Z 1 und 2 rechtskräftig zuerkannten) Heilungskosten, Schmerzengeld und entgangenes Einkommen samt Zinsen bis
    zur rechtskräftigen Entscheidung; `gedeckt`: durch Unfallversicherung oder das Verbrechensopfergesetz gedeckt. Höchstens der 27-fache Referenzbetrag.
    @key p23b/abs2 @key p23b/abs3 @key p23b/abs5 -/
def vorschussBetrag (anspruch gedeckt referenzbetrag : Nat) : Nat := min (anspruch - gedeckt) (27 * referenzbetrag)

example : vorschussBetrag 20000000 1000000 352235 = 9510345 ∧ vorschussBetrag 5000000 1000000 352235 = 4000000 ∧ vorschussBetrag 100 200 352235 = 0 := by decide

/-- § 23b Abs 4 und 5: Ersatz durch die Dienstbehörde, wenn keine Lage nach Z 3 vorliegt und eine gerichtliche Entscheidung unzulässig ist, nicht erfolgen
    kann oder ohne Prüfung des Bestands erfolgt ist (`hindernis`). Ergebnis: Mindest- und Höchstbetrag in Cent; das Schmerzengeld ist bis zum fünffachen
    Referenzbetrag nur „möglich“, die Gesamtkosten bleiben unter der Grenze des Abs 2. `none`: Abs 4 greift nicht.
    @key p23b/abs4/satz1 @key p23b/abs4/satz2 @key p23b/abs4/satz3 -/
def ersatzAbs4 (g : Grundlage) (hindernis : Bool) (heilungUndEinkommen schmerzengeld gedeckt referenzbetrag : Nat) : Option (Nat × Nat) :=
  if nachZiffer3 g || !hindernis then none
  else
    let unten := vorschussBetrag heilungUndEinkommen gedeckt referenzbetrag
    some (unten, min (unten + min schmerzengeld (5 * referenzbetrag)) (27 * referenzbetrag))

example : ersatzAbs4 .keine true 1000000 2000000 100000 352235 = some (900000, 2661175) ∧
    ersatzAbs4 .keine true 20000000 2000000 0 352235 = some (9510345, 9510345) ∧
    ersatzAbs4 .strafverfahren true 1000 100 0 352235 = some (1000, 1100) ∧ ersatzAbs4 .unbekanntOderFluechtig true 1000 100 0 352235 = none ∧
    ersatzAbs4 .keine false 1000 100 0 352235 = none := by decide

/-- § 23b Abs 6: Auf den Bund gehen die Ansprüche gegen den Schädiger über, soweit der Bund bezahlt hat (auch bei nachträglich feststellbarem Anspruch).
    @key p23b/abs6/satz1 @key p23b/abs6/satz2 -/
def uebergangAufBund (bezahlt anspruch : Nat) : Nat := min bezahlt anspruch

example : uebergangAufBund 500 900 = 500 ∧ uebergangAufBund 900 300 = 300 := by decide

/-! ## Hinterbliebene und Dritte (§§ 23c bis 23f) -/

/-- § 23c Abs 2: Wer in Betracht kommt. -/
inductive Naheperson where
  | ehegatte | eingetragenePartnerin | kind | andere
  deriving DecidableEq, Repr

/-- § 23c Abs 2: Hinterbliebene im Sinne der §§ 23a bis 23f: Ehegatte, eingetragener Partner und Kinder, für die zu sorgen war, denen durch den Tod der
    Unterhalt entgangen ist. `sorgepflicht` zählt nur bei Kindern.
    @key p23c/abs2 -/
def istHinterbliebener (p : Naheperson) (sorgepflicht unterhaltEntgangen : Bool) : Bool :=
  unterhaltEntgangen && match p with
    | .ehegatte | .eingetragenePartnerin => true
    | .kind => sorgepflicht
    | .andere => false

example : istHinterbliebener .ehegatte false true = true ∧ istHinterbliebener .eingetragenePartnerin false true = true ∧
    istHinterbliebener .kind true true = true ∧ istHinterbliebener .kind false true = false ∧ istHinterbliebener .ehegatte false false = false ∧
    istHinterbliebener .andere true true = false := by decide

/-- § 23c Abs 1: Hat der Bund auch an Hinterbliebene zu leisten? Unfall nach § 23a Z 1, der den Tod zur Folge hatte.
    @key p23c/abs1/satz1 @key p23c/abs1/z1 @key p23c/abs1/z2 -/
def anHinterbliebene (f : Hilfefall) (todAlsFolge : Bool) : Wertung :=
  if !f.beamtin then .offen else if unfallNach23a f && todAlsFolge then .ja else .nein

example : anHinterbliebene musterHilfe true = .ja ∧ anHinterbliebene musterHilfe false = .nein ∧
    anHinterbliebene { musterHilfe with inUnmittelbarerPflichtausuebung := false } true = .nein ∧
    anHinterbliebene { musterHilfe with inUnmittelbarerPflichtausuebung := false, ausbildungNachAbs5 := true } true = .ja ∧
    anHinterbliebene { musterHilfe with unfall := .sonstiger } true = .nein ∧ anHinterbliebene { musterHilfe with beamtin := false } true = .offen := by decide

/-- § 23c Abs 5: Der Dienst- oder Arbeitsunfall in einer Ausbildung, die wegen der Notwendigkeit erfolgt, im Dienst Gefahr aufzusuchen oder zu bleiben, steht
    gleich; exekutivdienstliche Ausbildung gilt stets als solche. Für andere Ausbildungen erweitert Abs 5 nichts (`offen`).
    @key p23c/abs5/satz1 @key p23c/abs5/satz2 -/
def ausbildungsunfallGleich (gefahrenbezogeneAusbildung exekutivdienstlich : Bool) : Wertung :=
  if gefahrenbezogeneAusbildung || exekutivdienstlich then .ja else .offen

example : ausbildungsunfallGleich true false = .ja ∧ ausbildungsunfallGleich false true = .ja ∧ ausbildungsunfallGleich false false = .offen := by decide

/-- § 23c Abs 3 und 4: Die einmalige Geldleistung an die Hinterbliebenen in Cent, zur ungeteilten Hand (gleich viele Hinterbliebene ändern nichts): 45-facher
    Referenzbetrag, bevorschusste Bestattungskosten abgezogen. `hinterbliebene`: Zahl der Personen nach Abs 2.
    @key p23c/abs3 @key p23c/abs4/satz1 @key p23c/abs4/satz2 -/
def hinterbliebenenLeistung (hinterbliebene referenzbetrag bevorschussteBestattung : Nat) : Nat :=
  if hinterbliebene = 0 then 0 else 45 * referenzbetrag - bevorschussteBestattung

/-- Befund: Die Leistung hängt nicht von der Zahl der Hinterbliebenen ab, sobald es mindestens einen gibt. -/
theorem gehg_hilfe_hinterbliebene_je_einmal (n r b : Nat) (h : 1 ≤ n) : hinterbliebenenLeistung n r b = hinterbliebenenLeistung 1 r b := by
  have : n ≠ 0 := by omega
  simp [hinterbliebenenLeistung, this]

example : hinterbliebenenLeistung 1 352235 0 = 15850575 ∧ hinterbliebenenLeistung 3 352235 500000 = 15350575 ∧ hinterbliebenenLeistung 0 352235 0 = 0 := by decide

/-- § 23d: Bestattungskosten Dritter in Cent: Dritte sind Personen, die für die Bestattung aufkommen und nicht Hinterbliebene sind; gegen saldierte Rechnung
    bis zum zweifachen Referenzbetrag. Ersetzt werden die Kosten eines einfachen und würdigen Grabmals (Eingabe `kosten`). `todNachUnfall23a`: Tod durch einen Unfall
    nach § 23a Z 1. Mehrere Dritte erhalten die Leistung zur ungeteilten Hand. `none`: nach § 23d nichts.
    @key p23d/abs1 @key p23d/abs2 @key p23d/abs3 @key p23d/abs4 -/
def bestattungskostenDritte (todNachUnfall23a hinterbliebener saldierteRechnung : Bool) (kosten referenzbetrag : Nat) : Option Nat :=
  if !todNachUnfall23a || hinterbliebener || !saldierteRechnung then none else some (min kosten (2 * referenzbetrag))

example : bestattungskostenDritte true false true 900000 352235 = some 704470 ∧ bestattungskostenDritte true false true 5000 352235 = some 5000 ∧
    bestattungskostenDritte true true true 5000 352235 = none ∧ bestattungskostenDritte true false false 5000 352235 = none ∧
    bestattungskostenDritte false false true 5000 352235 = none := by decide

/-- § 23e: § 13a (Übergenuss) gilt sinngemäß für Hinterbliebene und Dritte.
    @key p23e/t1 -/
def uebergenussRegelGilt (hinterbliebener dritter : Bool) : Wertung := if hinterbliebener || dritter then .ja else .offen

/-- § 23f: Die Geldleistungen auf Grund der §§ 23a bis 23e unterliegen nicht der Einkommensteuer.
    @key p23f/t1 -/
def einkommensteuerfrei (leistungNach23aBis23e : Bool) : Wertung := if leistungNach23aBis23e then .ja else .offen

example : uebergenussRegelGilt true false = .ja ∧ uebergenussRegelGilt false true = .ja ∧ uebergenussRegelGilt false false = .offen ∧
    einkommensteuerfrei true = .ja ∧ einkommensteuerfrei false = .offen := by decide

/-- Befund: Vorschuss bis 12 000 €, Rechtsschutzaushilfe bis zum dreifachen, Vorschuss zur Hilfeleistung bis zum 27-fachen Referenzbetrag. -/
theorem gehg_hilfe_vorschuss_grenzen (kosten : Nat) (r : Nat) :
    (∀ b, vorschussHoechst < b → vorschussZulaessig true .ja .ja b = .nein) ∧
    (∀ x, verteidigungsaushilfe musterVerteidigung kosten r = some x → x ≤ 3 * r) := by
  refine ⟨fun b h => by simp [vorschussZulaessig, h], fun x h => ?_⟩
  simp [verteidigungsaushilfe, musterVerteidigung] at h
  omega

/-! ## Sachleistungen (§ 24) -/

/-- § 24 Abs 1 und 2: Werden neben dem Monatsbezug Sachleistungen gewährt, ist eine angemessene Vergütung zu leisten; Höhe durch Verordnung oder im Einzelfall,
    unter Bedachtnahme auf örtliche Verhältnisse und Gestehungskosten; sie kann aufgerechnet werden.
    @key p24/abs1/satz1 -/
def sachleistungVerguetungPflicht (nebenMonatsbezug : Bool) : Wertung := if nebenMonatsbezug then .ja else .offen

/-- § 24 Abs 2: Dienstkleider dürfen dem Beamten nur nach Ablauf der Tragdauer unentgeltlich ins Eigentum überlassen werden; danach ist es eine Entscheidung.
    @key p24/abs2/satz2 @key p24/abs2/satz3 -/
def dienstkleidUnentgeltlichInsEigentum (tragdauerAbgelaufen : Bool) : Wertung := if tragdauerAbgelaufen then .offen else .nein

example : sachleistungVerguetungPflicht true = .ja ∧ sachleistungVerguetungPflicht false = .offen ∧
    dienstkleidUnentgeltlichInsEigentum false = .nein ∧ dienstkleidUnentgeltlichInsEigentum true = .offen := by decide

/-! ## Vergütung für Dienst- und Naturalwohnungen (§ 24a) -/

/-- Die überlassene Räumlichkeit. -/
inductive Wohnart where
  | naturalwohnung | dienstwohnung
  deriving DecidableEq, Repr

/-- Wer sie benützt. -/
inductive Benuetzer where
  | dienststand
  /-- Ruhestand oder Hinterbliebene mit gestatteter Benützung (§ 80 Abs 9 BDG 1979), im gemeinsamen Haushalt bis zum Tod. -/
  | ruhestandOderHinterbliebene
  deriving DecidableEq, Repr

/-- § 24a Abs 3 und 4 und § 24b Abs 6: Die Grundvergütung in Cent je Monat; `basis` ist der Hauptmietzins (Abs 2, Eingabe). `niedrigerer`: mit Zustimmung aus
    wichtigen dienstlichen Gründen niedrigerer Hundertsatz (nur im Dienststand). `schulwart`: Dienstwohnung eines Schulwarts oder ähnlich Verwendeten wegen
    seiner Aufsichts- oder Betreuungspflicht: keine Grundvergütung. `none`: der Fall ist im Text nicht geregelt (Dienstwohnung außerhalb des Dienststands).
    @key p24a/abs2/satz1 @key p24a/abs3/satz1 @key p24a/abs3/z1 @key p24a/abs3/z2 @key p24a/abs3/s1/satz1 @key p24a/abs3/s1/satz2
    @key p24a/abs4/satz1 @key p24b/abs6 -/
def grundverguetung (b : Benuetzer) (w : Wohnart) (schulwart : Bool) (niedrigerer : Option Nat) (basis : Nat) : Option Nat :=
  if schulwart && w = .dienstwohnung && b = .dienststand then some 0
  else match b with
    | .dienststand =>
      let voll := match w with | .naturalwohnung => 75 | .dienstwohnung => 50
      some (rundeKaufm (basis * (match niedrigerer with | some n => min n voll | none => voll)) 100)
    | .ruhestandOderHinterbliebene => if w = .naturalwohnung then some basis else none

example : grundverguetung .dienststand .naturalwohnung false none 80000 = some 60000 ∧ grundverguetung .dienststand .dienstwohnung false none 80000 = some 40000 ∧
    grundverguetung .dienststand .dienstwohnung false (some 30) 80000 = some 24000 ∧ grundverguetung .dienststand .naturalwohnung false (some 90) 80000 = some 60000 ∧
    grundverguetung .dienststand .dienstwohnung true none 80000 = some 0 ∧ grundverguetung .dienststand .naturalwohnung true none 80000 = some 60000 ∧
    grundverguetung .ruhestandOderHinterbliebene .naturalwohnung false none 80000 = some 80000 ∧
    grundverguetung .ruhestandOderHinterbliebene .dienstwohnung false none 80000 = none := by decide

/-- Befund: Im Dienststand kostet eine Naturalwohnung bei gleichem Mietzins nie weniger als eine Dienstwohnung; ohne Ermäßigung mehr, wenn der Mietzins
    mindestens 4 Cent ist. -/
theorem gehg_hilfe_naturalwohnung_teurer : grundverguetung .dienststand .dienstwohnung false none 4 = some 2 ∧
    grundverguetung .dienststand .naturalwohnung false none 4 = some 3 := by decide

/-- § 24a Abs 4 Satz 2 und 3: Neubemessung für Ruhestand und Hinterbliebene wirksam ab dem Monatsersten, der auf das Ausscheiden bzw. den Tod folgt.
    @key p24a/abs4/satz2 @key p24a/abs4/satz3 -/
def neubemessungAb (ereignis : Datum) : Datum := folgemonatserster ereignis

example : neubemessungAb ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩ ∧ neubemessungAb ⟨2027, 4, 1⟩ = ⟨2027, 5, 1⟩ := by decide

/-- § 24a Abs 6 Satz 1: Ist die Veränderung des Verbraucherpreisindex zu berücksichtigen? Erst wenn sie 10 vH der Indexzahl vom Juli 1993, in der Folge 5 vH der
    zuletzt maßgebenden Indexzahl übersteigt (Indexzahlen ganzzahlig, z. B. in Zehnteln).
    @key p24a/abs6/satz1 -/
def indexaenderungBeachtlich (erstmals : Bool) (bisher neu : Nat) : Bool :=
  decide ((if neu < bisher then bisher - neu else neu - bisher) * 100 > bisher * (if erstmals then 10 else 5))

example : indexaenderungBeachtlich true 1000 1100 = false ∧ indexaenderungBeachtlich true 1000 1101 = true ∧ indexaenderungBeachtlich true 1000 899 = true ∧
    indexaenderungBeachtlich false 1000 1050 = false ∧ indexaenderungBeachtlich false 1000 1051 = true ∧ indexaenderungBeachtlich false 1000 949 = true ∧ indexaenderungBeachtlich false 1000 990 = false := by decide

/-- § 24a Abs 6 Satz 2: Rundung auf volle 10 Cent: Restbeträge unter 5 Cent entfallen, ab 5 Cent wird aufgerundet.
    @key p24a/abs6/satz2 -/
def rundungZehnCent (cent : Nat) : Nat := if cent % 10 < 5 then cent - cent % 10 else cent - cent % 10 + 10

example : rundungZehnCent 1004 = 1000 ∧ rundungZehnCent 1005 = 1010 ∧ rundungZehnCent 1000 = 1000 := by decide

/-- § 24a Abs 6 Satz 3: Die neuen Beträge gelten ab dem übernächsten Monatsersten nach der Verlautbarung.
    @key p24a/abs6/satz3 -/
def indexBetragAb (verlautbarung : Datum) : Datum := folgemonatserster (folgemonatserster verlautbarung)

example : indexBetragAb ⟨2027, 1, 15⟩ = ⟨2027, 3, 1⟩ ∧ indexBetragAb ⟨2027, 2, 1⟩ = ⟨2027, 4, 1⟩ := by decide

/-- § 24a Abs 7: Stellplätze. -/
inductive Stellplatz where
  | garage (beheizt : Bool)
  | abstellplatz (ueberdacht : Bool)
  deriving DecidableEq, Repr

/-- § 24a Abs 7: Das Benützungsentgelt in Cent; `kategoriebetrag` ist der veröffentlichte Betrag je m² einer Wohnung erster Qualität. Garage das
    Zwanzigfache, Abstellplatz das Zehnfache, unbeheizt oder nicht überdacht 80 vH. `none`: privatrechtliche Vereinbarung, dann nicht nach Abs 7.
    @key p24a/abs7/satz1 @key p24a/abs7/satz2 @key p24a/abs7/z1 @key p24a/abs7/z2 @key p24a/abs7/s1/satz1 @key p24a/abs7/s1/satz2 -/
def benuetzungsentgelt (s : Stellplatz) (privatrechtlich : Bool) (kategoriebetrag : Nat) : Option Nat :=
  if privatrechtlich then none
  else some (match s with
    | .garage h => if h then 20 * kategoriebetrag else rundeKaufm (20 * kategoriebetrag * 80) 100
    | .abstellplatz u => if u then 10 * kategoriebetrag else rundeKaufm (10 * kategoriebetrag * 80) 100)

example : benuetzungsentgelt (.garage true) false 500 = some 10000 ∧ benuetzungsentgelt (.garage false) false 500 = some 8000 ∧
    benuetzungsentgelt (.abstellplatz true) false 500 = some 5000 ∧ benuetzungsentgelt (.abstellplatz false) false 500 = some 4000 ∧
    benuetzungsentgelt (.garage true) true 500 = none := by decide

/-! ## Betriebskosten und Vorleistung (§§ 24b, 24c) -/

/-- § 24b Abs 1 und 2: Anteil an Betriebskosten und öffentlichen Abgaben nach dem Verhältnis der Nutzflächen, in voller Höhe vom Beamten zu tragen. Bei einer
    Eigentumswohnung gilt Wohnungseigentumsrecht (dann nicht dieser Anteil). `none`: unmögliche Flächen oder Schulwart-Dienstwohnung (§ 24b Abs 6 befreit).
    @key p24b/abs1 @key p24b/abs2 -/
def betriebskostenAnteil (schulwart : Bool) (kosten nutzflaeche gesamtflaeche : Nat) : Option Nat :=
  if schulwart then some 0
  else if gesamtflaeche = 0 || gesamtflaeche < nutzflaeche then none else some (rundeKaufm (kosten * nutzflaeche) gesamtflaeche)

example : betriebskostenAnteil false 100000 50 200 = some 25000 ∧ betriebskostenAnteil true 100000 50 200 = some 0 ∧
    betriebskostenAnteil false 100000 201 200 = none ∧ betriebskostenAnteil false 100000 0 0 = none ∧ betriebskostenAnteil false 100000 200 200 = some 100000 := by decide

/-- § 24b Abs 4: Heiz- und Warmwasserkosten im Verhältnis 70 zu 30; die Energiekosten zu 65 vH nach Verbrauch und 35 vH nach beheizbarer Fläche (jeweils in Cent,
    der zweite Teil als Rest).
    @key p24b/abs4/z1 @key p24b/abs4/z2 -/
def heizkostenAufteilung (kosten : Nat) : Nat × Nat := let h := rundeKaufm (kosten * 70) 100; (h, kosten - h)

def energiekostenAufteilung (kosten : Nat) : Nat × Nat := let v := rundeKaufm (kosten * 65) 100; (v, kosten - v)

example : heizkostenAufteilung 10000 = (7000, 3000) ∧ energiekostenAufteilung 10000 = (6500, 3500) ∧ heizkostenAufteilung 10001 = (7001, 3000) := by decide

/-- § 24c Abs 1: Die monatliche Vorleistung in Cent, sodass zwölf Teilbeträge den voraussichtlichen Jahresaufwand decken.
    @key p24c/abs1/satz1 @key p24c/abs1/satz2 -/
def vorleistungJeMonat (jahresaufwand : Nat) : Nat := (jahresaufwand + 11) / 12

example : vorleistungJeMonat 120000 = 10000 ∧ vorleistungJeMonat 120001 = 10001 ∧ vorleistungJeMonat 0 = 0 := by decide

/-- § 24c Abs 2 Satz 1: Betriebskosten, Abgaben sowie Heiz- und Warmwasserkosten des Kalenderjahres sind bis 30. Juni des Folgejahres abzurechnen.
    @key p24c/abs2/satz1 -/
def abrechnungRechtzeitig (jahr : Nat) (abrechnung : Datum) : Bool := le abrechnung ⟨jahr + 1, 6, 30⟩

example : abrechnungRechtzeitig 2026 ⟨2027, 6, 30⟩ = true ∧ abrechnungRechtzeitig 2026 ⟨2027, 7, 1⟩ = false := by decide

/-- § 24c Abs 2 Satz 2 und 3: Überschuss wird im Kalendermonat nach der Abrechnung erstattet, Fehlbetrag in diesem Monat entrichtet (Erstreckung aus
    Billigkeit möglich). Ergebnis: der Monat (Jahr, Monat) und der Saldo in Cent, positiv zugunsten des Beamten.
    @key p24c/abs2/satz2 @key p24c/abs2/satz3 -/
def ausgleich (abrechnung : Datum) (vorleistungen kosten : Nat) : (Nat × Nat) × Int :=
  let f := folgemonatserster abrechnung
  ((f.jahr, f.monat), (vorleistungen : Int) - kosten)

example : ausgleich ⟨2027, 6, 30⟩ 120000 100000 = ((2027, 7), 20000) ∧ ausgleich ⟨2027, 12, 1⟩ 100 150 = ((2028, 1), -50) := by decide

/-! ## Nebentätigkeit (§ 25) -/

/-- § 25 Abs 1 und 1a: Ergebnis der Vergütungsfrage. -/
inductive Nebenverguetung where
  /-- Abs 1a: anstelle der dienstlichen Aufgaben ausgeübt: keine Vergütung. -/
  | keineAnstelleDienst
  /-- Anderweitig nach Bundesgesetz oder Vertrag zu entlohnen: keine Vergütung nach Abs 1. -/
  | andereRegel
  /-- Angemessene Nebentätigkeitsvergütung (Bemessung mit Zustimmung). -/
  | angemessen
  deriving DecidableEq, Repr

/-- § 25 Abs 1 und 1a Satz 1.
    @key p25/abs1/satz1 @key p25/abs1a/satz1 -/
def nebentaetigkeitsverguetung (anstelleDienstaufgaben anderweitigZuEntlohnen : Bool) : Nebenverguetung :=
  if anstelleDienstaufgaben then .keineAnstelleDienst else if anderweitigZuEntlohnen then .andereRegel else .angemessen

example : nebentaetigkeitsverguetung true false = .keineAnstelleDienst ∧ nebentaetigkeitsverguetung true true = .keineAnstelleDienst ∧
    nebentaetigkeitsverguetung false true = .andereRegel ∧ nebentaetigkeitsverguetung false false = .angemessen := by decide

/-- Wessen Zustimmung die Bemessung braucht. -/
inductive Zustimmung where
  | bundeskanzler | finanzminister
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Satz 2 und Abs 2 Satz 2: Die Bemessung braucht die Zustimmung des Bundeskanzlers, bei Nebentätigkeit in Organen einer privaten juristischen
    Person (Vergütung aus Bundesmitteln) die des Bundesministers für Finanzen.
    @key p25/abs1/satz2 @key p25/abs2/satz2 -/
def zustimmungDurch (organEinerPrivatenJuristischenPerson : Bool) : Zustimmung :=
  if organEinerPrivatenJuristischenPerson then .finanzminister else .bundeskanzler

/-- § 25 Abs 2: Leistungen aus der Nebentätigkeit in einem Organ einer juristischen Person des privaten Rechts. -/
inductive Organleistung where
  | verguetung | sitzungsgeld | reisekostenersatz
  deriving DecidableEq, Repr

/-- § 25 Abs 2 Satz 1: An den Bund abzuführen ist die Vergütung, nicht Sitzungsgeld und Reisekostenersatz.
    @key p25/abs2/satz1 -/
def abzufuehrenAnBund (l : Organleistung) : Bool := l = .verguetung

/-- § 25 Abs 1a Satz 2 und 3: Andere Gegenleistungen in Geld oder geldwerten Vorteilen sind unzulässig; Reiseauslagen nach der Reisegebührenvorschrift gelten
    nicht als Vergütung.
    @key p25/abs1a/satz2 @key p25/abs1a/satz3 -/
def andereGegenleistungZulaessig (reiseauslagenNachRGV : Bool) : Wertung := if reiseauslagenNachRGV then .offen else .nein

example : abzufuehrenAnBund .verguetung = true ∧ abzufuehrenAnBund .sitzungsgeld = false ∧ abzufuehrenAnBund .reisekostenersatz = false ∧
    zustimmungDurch true = .finanzminister ∧ zustimmungDurch false = .bundeskanzler ∧
    andereGegenleistungZulaessig true = .offen ∧ andereGegenleistungZulaessig false = .nein := by decide

end AustrianLawLean.GehG.Hilfeleistungen
