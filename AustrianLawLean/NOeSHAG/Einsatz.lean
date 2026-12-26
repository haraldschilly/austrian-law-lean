import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreich: Einsatz von Einkommen, Vermögen und Arbeitskraft (§§ 6 bis 9 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`). Dokumentnummern:
§ 6 (`LNO40083674`), § 7 (`LNO40083675`), § 8 (`LNO40083676`), alle ab 6. Jänner 2026; § 9 (`LNO40042690`, ab 1. Jänner 2020).

Zitate (wörtlich, Auszüge):
* **§ 6 Abs 2** (`LNO40083674`): „Der im Zuflussmonat nicht verbrauchte Teil der Einkünfte wächst im Folgemonat dem Vermögen (§ 7) zu.“
* **§ 7 Abs 2 Z 4** (`LNO40083675`): „verwertbaren Vermögen nach Abs. 1 bis zu einem Freibetrag in Höhe von 600 % des Netto-Ausgleichszulagenrichtsatzes für
  Alleinstehende (Schonvermögen).“
* **§ 7 Abs 3** (`LNO40083675`): „Für Leistungen, die nach drei unmittelbar aufeinander folgenden Jahren weiterhin zu gewähren sind, ist die
  grundbücherliche Sicherstellung der Ersatzforderung vorzunehmen.“
* **§ 8 Abs 2** (`LNO40083676`): „ist bei der Bemessung der Sozialhilfe insoweit zu berücksichtigen, als es den für diese Personen nach §§ 14 bis 17
  maßgebenden Richtsatz übersteigt.“
* **§ 9 Abs 6 Z 1** (`LNO40042690`): „jeweils für die ersten vier Wochen nach Beendigung des Dienstverhältnisses“
* **§ 9 Abs 7 Z 2** (`LNO40042690`): „Betreuungspflichten gegenüber Kindern haben, welche das dritte Lebensjahr noch nicht vollendet haben, und keiner
  Beschäftigung nachgehen können, weil keine geeigneten Betreuungsmöglichkeiten bestehen“

## Geltungsbeginn

§§ 6 bis 8 gelten in der modellierten Fassung ab 6. Jänner 2026, § 9 ab 1. Jänner 2020; für frühere Tage geben die Funktionen mit Stichtag `none`; die übrigen sind Rechenbausteine der genannten Fassung.
Früher (`LNO40042687` bis `LNO40042689`) fehlten die Zuordnung der Einkünfte zum Anspruchsmonat (§ 6 Abs 2), das geschützte Vermögen (§ 7 Abs 4)
und die Unzumutbarkeit der Unterhaltsverfolgung (§ 8 Abs 4). §§ 50 und 51 enthalten keine Übergangsregel zu den Novellen, ebenso wenig LGBl. Nr. 3/2026.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §N" --gericht Vwgh` für §§ 6 bis 9 (2, 0, 2, 2 Rechtssätze),
Beim VfGH heißt die Norm ‚Nö Sozialhilfe-AusführungsG‘ (2 Rechtssätze,
G 63/2024 zu § 5 und G 172/2021 zum NÖ Grundversorgungsgesetz, keiner zu den §§ 6 bis 9). Alle Rechtssätze zu früheren Fassungen; die angeführten Sätze lauten unverändert.
* **VwGH 3. Februar 2022, Ra 2020/10/0152** (`ECLI:AT:VWGH:2022:RA2020100152.L01`): Zu berücksichtigen sind die Einkünfte, die in einem Kalendermonat
  tatsächlich zufließen.
* **VwGH 7. Jänner 2025, Ra 2022/10/0107** (`ECLI:AT:VWGH:2025:RA2022100107.L01`): Deckt ein Dritter den Bedarf tatsächlich, kommt es nicht darauf an,
  dass er die Zahlung jederzeit ändern könnte.
* **VwGH 23. Mai 2023, Ra 2022/10/0062** (`ECLI:AT:VWGH:2023:RA2022100062.L03`, zum NÖ MSG; auf § 9 übertragen mit Ra 2021/10/0189,
  `ECLI:AT:VWGH:2023:RA2021100189.L01`): »Ist eine Hilfe suchende Person nicht zum Einsatz der eigenen Arbeitskraft bereit, besteht kein Anspruch …«.
* **VwGH 7. Dezember 2023, Ra 2021/10/0189** (`ECLI:AT:VWGH:2023:RA2021100189.L02`): Die Bereitschaft richtet sich nach § 9 Abs 5 und 6, nicht nach
  einem allgemeinen Verweis auf das Arbeitslosenversicherungsrecht.

## Befunde

* Getrennt angelegtes und bestätigtes Vermögen aus Schmerzengeld oder Versehrtenrenten zählt nie; vermischt wird es wie anderes Vermögen mitgezählt, der einzusetzende Betrag steigt dadurch höchstens um diesen Teil
  (`vermischt_kostet_hoechstens_das_geschuetzte`).
* Die Vier-Wochen-Sperre nach selbst verursachter Beendigung beginnt am Tag nach dem Ende und endet nach 28 Tagen (zum Beispiel beim Ende am 31. März 2026: `sperre_genau_28_tage`).

## Nicht modelliert

* Der Inhalt der Verordnung nach § 6 Abs 3 (anrechenfreie Einkommen), Bewertung der Vermögensgegenstände, ärztliche Untersuchung (§ 9 Abs 3).
* Die Zumutbarkeit einer Beschäftigung und die Arbeitsfähigkeit (§ 9 Abs 4 verweist auf das Arbeitslosenversicherungsrecht) sind Eingaben
  (`annahmeBereit` und `Lage.arbeitsfaehig`).
* @nicht-modelliert 20001239/p6/abs1: Grundsatz, dass Einkommen (auch im Ausland) berücksichtigt wird, in `vermoegenFolgemonat` vorausgesetzt.
* @nicht-modelliert 20001239/p6/abs2/satz3: Geringfügige, durch den Zahlungsverkehr bedingte Abweichungen sind eine Wertung bei der Zuordnung.
* @nicht-modelliert 20001239/p6/abs3: Verordnungsermächtigung.
* @nicht-modelliert 20001239/p8/abs3/satz2: Schutz während der Verfolgung; ob alle gebotenen Handlungen unternommen werden, ist eine Wertung ohne
  Rechenregel.
* @nicht-modelliert 20001239/p7/abs1: Grundsatz der Verwertung, in `einzusetzen` vorausgesetzt.
* @nicht-modelliert 20001239/p8/abs1: Subsidiarität, Bedarfsdeckung durch Dritte ist Tatsache (VwGH Ra 2022/10/0107).
* @nicht-modelliert 20001239/p9/abs1: allgemeine Pflicht; ihre Verletzung geht als Wertung in `bereit` ein.
* @nicht-modelliert 20001239/p9/abs2: dieselbe Pflicht trotz Beschäftigung.
* @nicht-modelliert 20001239/p9/abs3: Untersuchung auf Anordnung, Verfahren.
* @nicht-modelliert 20001239/p9/abs4: Verweis auf das Arbeitslosenversicherungsrecht für Arbeitsfähigkeit und Zumutbarkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 9 NÖ SAG (Einkommen, Schonvermögen, Leistungen Dritter, Arbeitskraft) | `sperre_genau_28_tage`, `vermischt_kostet_hoechstens_das_geschuetzte`

namespace AustrianLawLean.NOeSHAG.Einsatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung der §§ 6 bis 8. -/
def seit6 : Datum := ⟨2026, 1, 6⟩

/-- Beginn der Fassung des § 9. -/
def seit9 : Datum := ⟨2020, 1, 1⟩

/-! ## § 6 Einkommen -/

/-- § 6 Abs 2 Satz 1 und 2: Ein Einkommen zählt in dem Monat, für den der Leistungsanspruch besteht, wenn es sich einem Monat konkret
    zuordnen lässt, sonst im Zuflussmonat. Monate als fortlaufende Zahlen.
    @key p6/abs2/satz1 @key p6/abs2/satz2 -/
def anrechnungsmonat (zufluss : Nat) (anspruchsmonat : Option Nat) : Nat := anspruchsmonat.getD zufluss

/-- § 6 Abs 2 letzter Satz: Was im Zuflussmonat nicht verbraucht wird, ist im Folgemonat Vermögen (Cent).
    @key p6/abs2/satz4 -/
def vermoegenFolgemonat (vermoegen einkommen verbraucht : Nat) : Nat := vermoegen + (einkommen - verbraucht)

/-! ## § 7 Vermögen -/

/-- § 7 Abs 2 Z 4: Freibetrag (Schonvermögen): 600 % des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende, `basis` in Cent.
    @key p7/abs2/z4 -/
def schonvermoegen (basis : Nat) : Nat := 6 * basis

/-- Das Vermögen: sonstiges und solches aus den Quellen des § 7 Abs 4 (Schmerzengeld, Versehrtenrente usw.); `abgegrenzt` heißt durch
    Bestätigung eines Kreditinstituts als getrennt veranlagt nachgewiesen. -/
structure Vermoegen where
  sonstiges : Nat
  geschuetzt : Nat
  abgegrenzt : Bool

/-- § 7 Abs 1, 2 Z 4 und 4: einzusetzender Betrag am Tag `stichtag`; `none` vor dem 6. Jänner 2026. Abgegrenztes geschütztes Vermögen bleibt außer
    Betracht und zählt nicht auf das Schonvermögen.
    @key p7/abs4 @key p7/abs4/z1-6 -/
def einzusetzen (stichtag : Datum) (basis : Nat) (v : Vermoegen) : Option Nat :=
  if Datum.lt stichtag seit6 then none
  else some (v.sonstiges + (if v.abgegrenzt then 0 else v.geschuetzt) - schonvermoegen basis)

/-- Die Gegenstände des § 7 Abs 2 Z 1 bis 3 und der Rest. -/
inductive Gegenstand where
  /-- Z 1: für Erwerb oder angemessene geistig-kulturelle Bedürfnisse erforderlich. -/
  | erwerbOderKultur
  /-- Z 2: angemessener Hausrat. -/
  | hausrat
  /-- Z 3: Kraftfahrzeug; `erforderlich`: berufsbedingt oder aus besonderen Umständen. Ist es das nicht, gilt noch die Generalklausel des
      Satzes 1 (`notlageDroht`); der Freibetrag des Schonvermögens (Z 4) wird gesondert in `einzusetzen` abgezogen, auch bei `sonst`. -/
  | kraftfahrzeug (erforderlich notlageDroht : Wertung)
  /-- Abs 3 Satz 1: unbewegliches Vermögen; `dientWohnbedarf`: es deckt den unmittelbaren Wohnbedarf der Person oder ihrer
      unterhaltsberechtigten Angehörigen (Wohnvermögen). Sonst gilt die Generalklausel. -/
  | unbeweglich (dientWohnbedarf : Bool) (notlageDroht : Wertung)
  /-- Alles andere: Die Generalklausel des Satzes 1 gilt (Notlage auslösen, verlängern, Überwindung gefährden). -/
  | sonst (notlageDroht : Wertung)

/-- § 7 Abs 2 und 3 Satz 1: Darf die Verwertung verlangt werden? Beim Wohnvermögen nicht, solange es dem Wohnbedarf dient.
    @key p7/abs3/satz1 @key p7/abs2/satz1-2 @key p7/abs2/z1 @key p7/abs2/z2 @key p7/abs2/z3 -/
def verwertungVerlangt : Gegenstand → Wertung
  | .erwerbOderKultur => .nein
  | .hausrat => .nein
  | .kraftfahrzeug erforderlich droht => Wertung.und (Wertung.nicht erforderlich) (Wertung.nicht droht)
  | .unbeweglich dientWohnbedarf droht => if dientWohnbedarf then .nein else Wertung.nicht droht
  | .sonst droht => Wertung.nicht droht

/-- § 7 Abs 3 Satz 2: Nach drei unmittelbar aufeinander folgenden Jahren ist die Ersatzforderung grundbücherlich sicherzustellen. Lesart: ab
    dem dritten Jahrestag des Beginns.
    @key p7/abs3/satz2 -/
def sicherstellungFaellig (beginn t : Datum) (ununterbrochen dientWohnbedarf : Bool) : Bool :=
  ununterbrochen && dientWohnbedarf && Datum.le (beginn.plusJahre 3) t

/-! ## § 8 Leistungen Dritter -/

/-- § 8 Abs 2: Vom Einkommen eines unterhaltspflichtigen Angehörigen im Haushalt oder einer Lebensgefährtin, eines Lebensgefährten zählt,
    was dessen Richtsatz übersteigt. Für andere Mitbewohner regelt Abs 2 nichts (`none`).
    @key p8/abs2 -/
def anrechnungHaushalt (stichtag : Datum) (unterhaltspflichtigOderLebensgefaehrte : Bool) (einkommen richtsatz : Nat) : Option Nat :=
  if Datum.lt stichtag seit6 then none
  else if unterhaltspflichtigOderLebensgefaehrte then some (einkommen - richtsatz) else none

/-- § 8 Abs 4: Unzumutbar ist insbesondere die Verfolgung gesetzlicher Unterhaltsansprüche durch Personen ab dem 25. Geburtstag, die
    arbeitsunfähig sind und einen Behindertenpass haben.
    @key p8/abs4 -/
def unterhaltUnzumutbar (geburt t : Datum) (arbeitsunfaehig behindertenpass : Bool) : Bool :=
  Datum.vollendetAmAnfang geburt t 25 && arbeitsunfaehig && behindertenpass

/-- § 8 Abs 3 Satz 1 und Abs 4: Muss der Anspruch gegen Dritte verfolgt werden? `unterhalt`: es ist ein gesetzlicher Unterhaltsanspruch;
    `minderndeErfuellung`: Würde er erfüllt, wären die Leistungen der Sozialhilfe nicht oder nicht in diesem Ausmaß zu leisten.
    @key p8/abs3/satz1 -/
def mussVerfolgen (stichtag geburt : Datum) (unterhalt arbeitsunfaehig behindertenpass : Bool)
    (minderndeErfuellung offenbarAussichtslos unzumutbar : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit6 then none
  else if unterhalt && unterhaltUnzumutbar geburt stichtag arbeitsunfaehig behindertenpass then some .nein
  else some (Wertung.und minderndeErfuellung (Wertung.und (Wertung.nicht offenbarAussichtslos) (Wertung.nicht unzumutbar)))

/-! ## § 9 Arbeitskraft -/

/-- § 9 Abs 6 Z 1: die ersten vier Wochen nach dem Ende `ende` eines selbst verschuldet oder freiwillig beendeten Dienstverhältnisses.
    Lesart: 28 Tage ab dem Tag nach dem Ende; die Frist verschiebt sich nicht (an ihr hängt keine Handlung).
    @key p9/abs6/z1 -/
def inSperreNachBeendigung (ende t : Datum) : Bool := Datum.lt ende t && Datum.le t (ende.plusTage 28)

/-- § 9 Abs 5 und 6: Bereitschaft am Tag `stichtag`. `selbstBeendet` ist das Ende eines selbst verschuldet oder freiwillig beendeten Verhältnisses,
    `amsKuerzung` die laufende Kürzung oder Einstellung des AMS (Z 2), `annahmeBereit` die Bereitschaft nach Abs 5.
    @key p9/abs5 @key p9/abs6 @key p9/abs6/z2 -/
def bereit (stichtag : Datum) (selbstBeendet : Option Datum) (amsKuerzung : Bool) (annahmeBereit : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit9 then none
  else if (selbstBeendet.any (fun e => inSperreNachBeendigung e stichtag)) || amsKuerzung then some .nein
  else some annahmeBereit

/-- Die Voraussetzungen des § 9 Abs 1 und die Ausnahmen des § 9 Abs 7. -/
structure Lage where
  /-- Abs 1: arbeitsfähig (Abs 4: nach dem Arbeitslosenversicherungsrecht). -/
  arbeitsfaehig : Wertung
  /-- Abs 1: zur Aufnahme und Ausübung einer Beschäftigung berechtigt. -/
  berechtigt : Bool
  /-- Z 1: Regelpensionsalter nach dem ASVG erreicht. -/
  regelpensionsalter : Bool
  /-- Z 2: jüngstes Kind, gegen das eine Betreuungspflicht besteht. -/
  juengstesKind : Option Datum
  /-- Z 2: keine geeignete Betreuung, deshalb keine Beschäftigung möglich. -/
  keineBetreuung : Bool
  /-- Z 3: Pflegegeldstufe des überwiegend betreuten Angehörigen (0: keine). -/
  pflegestufe : Nat
  /-- Z 3: der Angehörige ist nachweislich demenziell erkrankt oder minderjährig. -/
  demenzOderMinderjaehrig : Bool
  ueberwiegendBetreut : Bool
  /-- Z 4: Sterbebegleitung oder Begleitung schwerstkranker Kinder. -/
  begleitung : Bool
  /-- Z 5: zielstrebige Ausbildung, vor dem 18. Geburtstag begonnen oder erster Lehrabschluss. -/
  ausbildung : Bool
  /-- Z 6: Grundwehr- oder Zivildienst. -/
  praesenzdienst : Bool
  /-- Z 7: Invalidität. -/
  invaliditaet : Bool
  /-- Z 8: vergleichbar gewichtige Gründe. -/
  sonstigerGrund : Wertung

/-- § 9 Abs 1 und 7: Darf der Einsatz der Arbeitskraft verlangt werden? Feststehende Ausnahmen und fehlende Voraussetzungen gehen offenen
    Fragen vor.
    @key p9/abs7 @key p9/abs7/z1-8 -/
def arbeitVerlangbar (stichtag : Datum) (l : Lage) : Option Wertung :=
  if Datum.lt stichtag seit9 then none
  else if !l.berechtigt || l.regelpensionsalter
      || (l.juengstesKind.any (fun g => !Datum.vollendetAmAnfang g stichtag 3) && l.keineBetreuung)
      || (l.ueberwiegendBetreut && (decide (3 ≤ l.pflegestufe) || (l.demenzOderMinderjaehrig && decide (1 ≤ l.pflegestufe))))
      || l.begleitung || l.ausbildung || l.praesenzdienst || l.invaliditaet
  then some .nein
  else some (Wertung.und l.arbeitsfaehig (Wertung.nicht l.sonstigerGrund))

/-! ## Beispiele und Sätze -/

example : anrechnungsmonat 5 none = 5 ∧ anrechnungsmonat 5 (some 4) = 4 := by decide
example : vermoegenFolgemonat 100 1000 800 = 300 ∧ vermoegenFolgemonat 100 1000 1200 = 100 := by decide

/-- Schonvermögen mit dem (Beispiels-)Richtsatz von 1 000 Euro: 6 000 Euro frei. -/
example : einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600000, 0, false⟩ = some 0 ∧
    einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600001, 0, false⟩ = some 1 ∧
    einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600000, 2000000, true⟩ = some 0 ∧
    einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600000, 2000000, false⟩ = some 2000000 ∧
    einzusetzen ⟨2026, 1, 5⟩ 100000 ⟨600000, 0, false⟩ = none := by decide +kernel

/-- **Befund (§ 7 Abs 4):** Fehlt der Nachweis der Abgrenzung, steigt der einzusetzende Betrag höchstens um das geschützte Vermögen, und
    nie sinkt er. -/
theorem vermischt_kostet_hoechstens_das_geschuetzte (t : Datum) (basis s g a b : Nat)
    (ha : einzusetzen t basis ⟨s, g, true⟩ = some a) (hb : einzusetzen t basis ⟨s, g, false⟩ = some b) : a ≤ b ∧ b ≤ a + g := by
  unfold einzusetzen at ha hb
  split at ha <;> simp_all
  omega

/-- Anwendung: 20 000 Euro Schmerzengeld vermischt mit 6 000 Euro Erspartem. -/
example : (0 : Nat) ≤ 2000000 ∧ (2000000 : Nat) ≤ 0 + 2000000 :=
  vermischt_kostet_hoechstens_das_geschuetzte ⟨2026, 7, 1⟩ 100000 600000 2000000 0 2000000 (by decide +kernel) (by decide +kernel)

example : verwertungVerlangt .erwerbOderKultur = .nein ∧ verwertungVerlangt .hausrat = .nein ∧
    verwertungVerlangt (.kraftfahrzeug .ja .nein) = .nein ∧ verwertungVerlangt (.kraftfahrzeug .nein .nein) = .ja ∧
    verwertungVerlangt (.kraftfahrzeug .nein .ja) = .nein ∧ verwertungVerlangt (.kraftfahrzeug .offen .nein) = .offen ∧ verwertungVerlangt (.sonst .ja) = .nein ∧
    verwertungVerlangt (.sonst .nein) = .ja ∧ verwertungVerlangt (.unbeweglich true .nein) = .nein ∧
    verwertungVerlangt (.unbeweglich false .nein) = .ja ∧ verwertungVerlangt (.unbeweglich false .offen) = .offen := by decide

/-- Beginn 1. März 2026: am 28. Februar 2029 noch keine Sicherstellung, am 1. März 2029 ja. -/
example : sicherstellungFaellig ⟨2026, 3, 1⟩ ⟨2029, 2, 28⟩ true true = false ∧
    sicherstellungFaellig ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ true true = true ∧
    sicherstellungFaellig ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ false true = false ∧
    sicherstellungFaellig ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ true false = false := by decide +kernel

example : anrechnungHaushalt ⟨2026, 7, 1⟩ true 150000 100000 = some 50000 ∧
    anrechnungHaushalt ⟨2026, 7, 1⟩ true 90000 100000 = some 0 ∧
    anrechnungHaushalt ⟨2026, 7, 1⟩ false 150000 100000 = none ∧
    anrechnungHaushalt ⟨2026, 1, 5⟩ true 150000 100000 = none := by decide +kernel

/-- § 8 Abs 4 an der Grenze: Geboren am 2. Juli 2001, 25 ab dem 2. Juli 2026. -/
example : unterhaltUnzumutbar ⟨2001, 7, 2⟩ ⟨2026, 7, 1⟩ true true = false ∧
    unterhaltUnzumutbar ⟨2001, 7, 2⟩ ⟨2026, 7, 2⟩ true true = true ∧
    unterhaltUnzumutbar ⟨2001, 7, 2⟩ ⟨2026, 7, 2⟩ false true = false ∧
    unterhaltUnzumutbar ⟨2001, 7, 2⟩ ⟨2026, 7, 2⟩ true false = false := by decide +kernel

example : mussVerfolgen ⟨2026, 7, 2⟩ ⟨2001, 7, 2⟩ true true true .ja .nein .nein = some .nein ∧
    mussVerfolgen ⟨2026, 7, 2⟩ ⟨2001, 7, 2⟩ false true true .ja .nein .nein = some .ja ∧
    mussVerfolgen ⟨2026, 7, 2⟩ ⟨1990, 1, 1⟩ true false false .ja .ja .offen = some .nein ∧
    mussVerfolgen ⟨2026, 7, 2⟩ ⟨1990, 1, 1⟩ true false false .ja .nein .offen = some .offen ∧
    mussVerfolgen ⟨2026, 7, 2⟩ ⟨1990, 1, 1⟩ true false false .nein .nein .nein = some .nein ∧
    mussVerfolgen ⟨2026, 7, 2⟩ ⟨1990, 1, 1⟩ true false false .offen .nein .nein = some .offen ∧
    mussVerfolgen ⟨2026, 1, 5⟩ ⟨1990, 1, 1⟩ true false false .ja .nein .nein = none := by decide +kernel

/-- **Befund:** Die Sperre nach Z 1 umfasst genau 28 Tage: den Endtag nicht, den 28. Tag danach noch, den 29. nicht. -/
theorem sperre_genau_28_tage :
    inSperreNachBeendigung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = false ∧ inSperreNachBeendigung ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ = true ∧
    inSperreNachBeendigung ⟨2026, 3, 31⟩ ⟨2026, 4, 28⟩ = true ∧ inSperreNachBeendigung ⟨2026, 3, 31⟩ ⟨2026, 4, 29⟩ = false := by
  decide +kernel

example : bereit ⟨2026, 4, 28⟩ (some ⟨2026, 3, 31⟩) false .ja = some .nein ∧
    bereit ⟨2026, 4, 29⟩ (some ⟨2026, 3, 31⟩) false .ja = some .ja ∧
    bereit ⟨2026, 7, 1⟩ none true .ja = some .nein ∧ bereit ⟨2026, 7, 1⟩ none false .offen = some .offen ∧
    bereit ⟨2019, 12, 31⟩ none false .ja = none := by decide +kernel

private def ohne : Lage := ⟨.ja, true, false, none, false, 0, false, false, false, false, false, false, .nein⟩

/-- Die Altersgrenze des Kindes: am Tag vor dem dritten Geburtstag befreit, am Geburtstag nicht mehr. -/
example : arbeitVerlangbar ⟨2026, 6, 30⟩ { ohne with juengstesKind := some ⟨2023, 7, 1⟩, keineBetreuung := true } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with juengstesKind := some ⟨2023, 7, 1⟩, keineBetreuung := true } = some .ja ∧
    arbeitVerlangbar ⟨2026, 6, 30⟩ { ohne with juengstesKind := some ⟨2023, 7, 1⟩ } = some .ja := by decide +kernel

/-- Pflege: Stufe 3 reicht, Stufe 2 nur bei Demenz oder Minderjährigen ab Stufe 1; ohne überwiegende Betreuung nie. -/
example : arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with ueberwiegendBetreut := true, pflegestufe := 3 } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with ueberwiegendBetreut := true, pflegestufe := 2 } = some .ja ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with ueberwiegendBetreut := true, pflegestufe := 1, demenzOderMinderjaehrig := true } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with ueberwiegendBetreut := true, pflegestufe := 0, demenzOderMinderjaehrig := true } = some .ja ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with pflegestufe := 7 } = some .ja := by decide +kernel

/-- Die übrigen Ausnahmen, jede für sich, und die offene Z 8. -/
example : arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with regelpensionsalter := true } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with begleitung := true } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with ausbildung := true } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with praesenzdienst := true } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with invaliditaet := true, sonstigerGrund := .offen } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with sonstigerGrund := .offen } = some .offen ∧
    arbeitVerlangbar ⟨2019, 12, 31⟩ ohne = none := by decide +kernel

/-- § 9 Abs 1: ohne Arbeitsfähigkeit oder Beschäftigungsberechtigung nie; offene Arbeitsfähigkeit bleibt offen. -/
example : arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with arbeitsfaehig := .nein, sonstigerGrund := .offen } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with berechtigt := false, arbeitsfaehig := .offen } = some .nein ∧
    arbeitVerlangbar ⟨2026, 7, 1⟩ { ohne with arbeitsfaehig := .offen } = some .offen := by decide +kernel

/-- Am ersten Tag der Fassung wird gerechnet; ein Kind mit Behinderung ist noch nicht 25, die Verfolgung also nicht kraft Abs 4 unzumutbar. -/
example : mussVerfolgen ⟨2026, 1, 6⟩ ⟨1990, 1, 1⟩ true false false .ja .nein .nein = some .ja ∧
    mussVerfolgen ⟨2026, 7, 2⟩ ⟨2016, 1, 1⟩ true true true .ja .nein .nein = some .ja := by decide +kernel

end AustrianLawLean.NOeSHAG.Einsatz
