import AustrianLawLean.LDG.Lehrverpflichtung

/-!
# Landeslehrer: Mehrdienstleistung, Zeitkonto und Unterrichtsverpflichtung der Leiter (§§ 50, 51 LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 50 (`NOR40274460`), § 51 (`NOR40229819`). Beide lauten in den Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich (mit `--datum` geprüft);
eine kundgemachte künftige Fassung gibt es nicht. (Der Verweis in § 50 Abs 1 und 3 auf § 43 Abs 2 bleibt in beiden Fassungen des § 43 gültig; Abs 2a des § 43 spielt hier keine Rolle.)

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`.

Zitate:
* **§ 50 Abs 1 Satz 1 LDG:** „Für jede gehaltene Unterrichtsstunde, mit der auf Grund der am Beginn des Unterrichtsjahres erstellten Lehrfächerverteilung bzw. Diensteinteilung durch dauernde
  Unterrichtserteilung das höchste in § 43 Abs. 1 Z 1 vorgesehene oder das in § 43 Abs. 2 festgelegte Stundenausmaß überschritten wird, gebührt dem Landeslehrer anstelle der in den §§ 16 bis 18
  Gehaltsgesetz 1956, BGBl. Nr. 54, angeführten Nebengebühren eine besondere Vergütung gemäß Abs. 5.“
* **§ 50 Abs 1 Satz 2:** „Sofern sich aus schulzeitrechtlichen oder kalendermäßigen Gründen (abweichend von der Dauer eines Schuljahres im Regelfall) eine Überschreitung des höchsten in § 43 Abs. 1 Z 1
  vorgesehenen Stundenausmaßes ergibt, besteht jedoch kein Anspruch auf die besondere Vergütung.“
* **§ 50 Abs 3 Satz 1:** „Für jede gehaltene Unterrichtsstunde, mit der auf Grund einer unbedingt erforderlichen Änderung der Lehrfächerverteilung bzw. Diensteinteilung während des Schuljahres
  (insbesondere wegen der Vertretung eines an der Erfüllung seiner lehramtlichen Pflichten gehinderten Lehrers) durch dauernde Unterrichtserteilung das dem Lehrer zugewiesene Stundenausmaß gemäß § 43
  Abs. 1 Z 1 überschritten wird, gebührt dem Landeslehrer anstelle der in den §§ 16 bis 18 des Gehaltsgesetzes 1956 angeführten Nebengebühren eine besondere Vergütung gemäß Abs. 5.“
* **§ 50 Abs 4 Satz 1:** „Für jede gehaltene Unterrichtsstunde, mit der durch Unterrichtserteilung wegen der Vertretung eines vorübergehend an der Erfüllung seiner lehramtlichen Pflichten gehinderten
  Lehrers das Stundenausmaß gemäß § 43 Abs. 3 Z 3 überschritten wird, gebührt dem Landeslehrer anstelle der in den §§ 16 bis 18 des Gehaltsgesetzes 1956 angeführten Nebengebühren eine besondere Vergütung
  gemäß Abs. 5.“
* **§ 50 Abs 5 LDG:** „Die besondere Vergütung gemäß den Abs. 1 bis 4 gebührt jeweils im Ausmaß von 1,30 vH des Gehaltes des Landeslehrers. Für die Berechnung dieser Vergütung sind die Ergänzungszulagen,
  Teuerungszulagen, Dienstalterszulagen und die Dienstzulagen nach § 58 Abs. 4 bis 7, § 59a Abs. 1 bis 5a, § 60 und § 115 des Gehaltsgesetzes 1956 dem Gehalt zuzurechnen.“
* **§ 50 Abs 6 LDG:** „Ist die Jahresnorm des Landeslehrers auf Grund der §§ 44, 45, 46, 46a oder 46c herabgesetzt, so tritt an die Stelle des in den Abs. 1 bis 4 genannten jeweiligen Ausmaßes an
  Unterrichtsstunden das der Herabsetzung der Jahresnorm entsprechende aliquote Ausmaß an Unterrichtsstunden.“
* **§ 50 Abs 9 LDG:** „Abweichend vom Abs. 1 bis 3 gebührt die Vergütung für dauernde Mehrdienstleistungen auch im Falle einer Abwesenheit des Lehrers wegen Erkrankung oder Pflegefreistellung, doch
  vermindert sich die auf die betreffende Woche entfallende Vergütung um ein Fünftel für jeden Tag, an dem der Lehrer in dieser Woche aus den angeführten Gründen vom Dienst abwesend ist. Bei einem Lehrer,
  der an bis zu sechs Tagen in der Woche Unterricht zu erteilen hat, vermindert sich die Vergütung in einem solchen Fall um ein Sechstel.“
* **§ 50 Abs 12 und 13 LDG:** „Der Landeslehrer kann durch Erklärung bewirken, dass Mehrdienstleistungen, die mit einer Vergütung gemäß Abs. 1 bis 4 abzugelten wären, zur Gänze oder zu einem bestimmten
  Hundertsatz nicht zu vergüten sind, sondern mit der Zahl von Unterrichtsstunden seinem Zeitkonto gutgeschrieben werden (Teilgutschrift). (13) Die Erklärung gemäß Abs. 12 bezieht sich auf ein
  Unterrichtsjahr. Sie ist bis 30. September des betreffenden Unterrichtsjahres abzugeben und ist unwiderruflich.“
* **§ 50 Abs 15 LDG (Z 1, Z 3 Satz 2, Z 4 Satz 1):** „Der Landeslehrer muss zum Zeitpunkt des Beginns des Verbrauchs das 50. Lebensjahr bereits vollendet haben.“ „Der Antrag kann nur bis 1. März des
  vorangehenden Unterrichtsjahres gestellt werden.“ „Der Verbrauch hat im Rahmen einer Herabsetzung der Jahresnorm für ein ganzes Schuljahr im Ausmaß von 50 bis 100 vH zu erfolgen.“
* **§ 51 Abs 1 Z 1 LDG:** „720 Jahresstunden für lehrplanmäßigen Unterricht und die damit in Zusammenhang stehende gesetzliche Aufsichtspflicht (Unterrichtsverpflichtung)“.
* **§ 51 Abs 2 LDG:** „Die Unterrichtsverpflichtung gemäß Abs. 1 Z 1 vermindert sich beim Leiter einer Volksschule um 36 Jahresstunden für die Leitung der gesamten Schule und um 36 Jahresstunden je
  Klasse, bei angeschlossenen Sonderschulklassen oder Klassen einer Polytechnischen Schule für jede derartige Klasse um 54 Jahresstunden. Darüber hinaus vermindert sich die Unterrichtsverpflichtung des
  Leiters einer Volksschule um 36 Jahresstunden für fünf bis zehn in der Volksschule unterrichtete Kinder mit sonderpädagogischem Förderbedarf. Liegt die Anzahl dieser Kinder über zehn, so vermindert sich
  die Unterrichtsverpflichtung überdies für eine Anzahl von je ein bis fünf weiterer solcher Kinder um weitere 18 Jahresstunden.“
* **§ 51 Abs 3 und 5 LDG:** „Beim Leiter einer Mittelschule, einer Polytechnischen Schule sowie einer Sonderschule vermindert sich die Unterrichtsverpflichtung um 72 Jahresstunden für die Leitung der
  gesamten Schule und um 54 Jahresstunden für jede Klasse.“ „Darüber hinaus vermindert sich die Unterrichtsverpflichtung beim Leiter einer Volksschule um 18 Jahresstunden, beim Leiter einer Mittelschule,
  einer Polytechnischen Schule sowie einer Sonderschule um 27 Jahresstunden für jede Schülergruppe im Betreuungsbereich ganztägiger Schulformen.“
* **§ 51 Abs 6 LDG:** „Abweichend von den Abs. 1 bis 5 sind Leiter von allgemein bildenden Pflichtschulen mit mehr als sieben Klassen von der regelmäßigen Unterrichtserteilung befreit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §50" --gericht Vwgh --text` (67 Treffer, die ersten zehn gelesen) und `"LDG 1984 §51"` (13 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2016/12/0005 (ECLI:AT:VWGH:2016:RA2016120005.L03):** „§ 50 Abs. 3 LDG 1984 stellt auf vertretungsbedingte Dauermehrdienstleistungen ab, während Abs. 4 legcit Einzelsupplierungen zum
  Gegenstand hat.“ Das Modell unterscheidet deshalb die drei Fälle (`LDG.Mehrdienst.Fall`).
* **VwGH Ra 2016/12/0005 (ECLI:AT:VWGH:2016:RA2016120005.L05):** „Einem Lehrer gebührt nach § 50 Abs. 3 LDG 1984 für jede auf Grund einer während des Schuljahrs insbesondere wegen der Notwendigkeit der
  Vertretung eines verhinderten Lehrers unbedingt erforderlichen Änderung der Lehrfächerverteilung gehaltene Unterrichtsstunde, wodurch durch dauernde Unterrichtserteilung sowohl das dem Lehrer
  zugewiesene Stundenausmaß gemäß § 43 Abs. 1 Z 1 LDG 1984 als auch die Jahresnorm überschritten werden, eine besondere Vergütung nach § 50 Abs. 5 LDG 1984.“ Und: „Demgegenüber führen Einzelsupplierungen
  nach Abs. 4 des § 50 LDG 1984 für einen Lehrer erst dann zu nach Abs. 5 legcit zu vergütenden Mehrdienstleistungen, wenn das Stundenausmaß gemäß § 43 Abs. 3 Z 3 LDG 1984 überschritten wird.“ Das Modell
  verlangt deshalb im Fall des Abs 3 beide Überschreitungen (`LDG.Mehrdienst.anspruch`); der Gesetzestext nennt nur das Stundenausmaß. Der Rechtssatz sagt, wann der Anspruch gebührt; dass er bei nicht überschrittener Jahresnorm entfällt (`keinAnspruchJahresnorm`), steht dort nicht wörtlich und ist Umkehrschluss (Lesart).
* **VwGH Ro 2015/12/0002 (ECLI:AT:VWGH:2017:RO2015120002.J01):** „Für die Zuordnung zu den in § 43 Abs. 1 Z. 1 LDG 1984 vorgesehenen Kategorien von Landeslehrern ist nicht deren Verwendungsgruppe, sondern
  deren konkrete Verwendung an einer bestimmten Schule maßgeblich“. Die Obergrenze (`grenze`) ist deshalb die der Schule der Verwendung.

* **VwGH Ro 2015/12/0016 (ECLI:AT:VWGH:2016:RO2015120016.J02):** „Der eindeutige Gesetzeswortlaut […] des § 51 Abs. 6 LDG 1984 beschränkt sich darauf, die dort umschriebenen Schulleiter von der regelmäßigen Unterrichtserteilung zu befreien. Daraus wiederum folgt, dass diese Leiter nicht etwa schon auf Grund ihrer diesbezüglichen Stellung von der Verpflichtung zur Erfüllung der Jahresnorm befreit sind“.
  `Leiterverpflichtung.befreit` bedeutet deshalb nur: keine regelmäßige Unterrichtserteilung, nicht: keine Jahresnorm.
* **VwGH 2011/12/0090 (ECLI:AT:VWGH:2012:2011120090.X01):** „Dem LDG 1984 ist das Konzept einer auf Grund dienstrechtlicher Anrechnungsnormen fiktiv ermittelten "negativen Lehrverpflichtung", welche schon für sich genommen einen Anspruch auf Abgeltung von Mehrdienstleistungen auslöst, fremd“;
  die Vergütung nach § 50 Abs 1 setze „jedenfalls eine "gehaltene Unterrichtsstunde" voraus“. Das Modell zählt deshalb gehaltene Stunden (`Stunden.gehalten`), nicht rechnerische Überschreitungen durch die Minderungen des § 51.

## Befunde

* **Anspruch je Fall (`anspruch_grenzen`, `abs3_beide_ueberschreitungen`):** Abs 1: ab der ersten Stunde über das höchste Ausmaß (außer aus schulzeitrechtlichen oder kalendermäßigen Gründen); Abs 3: ab der ersten
  Stunde über das zugewiesene Ausmaß, wenn auch die Jahresnorm überschritten ist (VwGH; dass sonst kein Anspruch besteht, ist ein Umkehrschluss, Lesart); Abs 4: erst über 20 Stunden Vertretung nach § 43 Abs 3 Z 3.
* **Betrag (`verguetung_beispiel`):** 1,30 vH des Gehaltes einschließlich der genannten Zulagen je Stunde: bei 3 000,00 € (300 000 Cent) 39,00 € (3 900 Cent). Das Gesetz regelt keine Rundung: Das Modell
  rechnet exakt in Zehntausendstel Cent (`LDG.Mehrdienst.verguetungZehntausendstel`) und gibt in Cent abgerundet an (Lesart).
* **Erkrankung (`abwesenheit_woche`):** Die Wochenvergütung vermindert sich um ein Fünftel (bei bis zu sechs Unterrichtstagen ein Sechstel) je Abwesenheitstag; bei Abwesenheit an allen Tagen der Woche entfällt sie.
* **Zeitkonto (`erklaerung_frist_grenze`, `verbrauch_voraussetzungen`):** Die Erklärung ist bis einschließlich 30. 9. des Unterrichtsjahres abzugeben; der Verbrauch setzt das vollendete 50. Lebensjahr am Beginn,
  einen Antrag bis einschließlich 1. 3. des Jahres vor dem Verbrauchsschuljahr und ein Ausmaß von 50 bis 100 vH voraus.
* **Leiter (`leiter_volksschule_beispiele`, `leiter_befreit_ab_acht`):** Eine Volksschule mit vier Klassen: 720 − 36 − 4 · 36 = 540 Jahresstunden Unterrichtsverpflichtung; ab acht Klassen ist der Leiter
  befreit. Die Stufen der Kinder mit sonderpädagogischem Förderbedarf: 4 Kinder 0, 5 bis 10 Kinder 36, 11 bis 15 Kinder 54, 16 bis 20 Kinder 72 (`foerderminderung_stufen`).

**Annahmen und Lesarten:**
* Der Betrag nach Abs 5 ist abgerundet; der Wortlaut nennt keine Rundung. **Lesart.**
* Abs 3: Der Anspruch entfällt, wenn zwar das zugewiesene Ausmaß, nicht aber die Jahresnorm überschritten ist (`keinAnspruchJahresnorm`): Umkehrschluss aus VwGH Ra 2016/12/0005 (L05), dessen Rechtssatz nur den Anspruch bei beiden Überschreitungen ausspricht. **Lesart, Issue-Kandidat.**
* Die aliquote Grenze nach Abs 6 gibt das Modell nur an, wenn sie ganz ist (`LDG.Mehrdienst.aliquoteGrenze`); sonst `none` (Rundung nicht geregelt).
* Die Wochenvergütung nach Abs 9 wird bei Lehrern, die „an bis zu sechs Tagen in der Woche Unterricht zu erteilen“ haben, durch sechs, sonst durch fünf geteilt (Zehntausendstel Cent, abgerundet bei Brüchen, die nicht aufgehen: **Lesart**).
* „Bis 30. September des betreffenden Unterrichtsjahres“ (Abs 13): einschließlich des 30. September; nach unten (früheres Datum) ist die Frist nicht begrenzt (Wortlaut). „Bis 1. März des vorangehenden
  Unterrichtsjahres“ (Abs 15 Z 3): für einen Verbrauch im Schuljahr, das im Kalenderjahr `y` beginnt, einschließlich 1. März `y`. **Lesart.**
* Die Klassenzahl für Abs 6 zählt reguläre und angeschlossene Sonder- und Polytechnik-Klassen zusammen; die Gleichstellung nach Abs 8 (zwei Gruppen der Tagesbetreuung als eine Klasse) rechnet das Modell nicht.
* Die Abbuchung bei Verbrauch (Abs 15 Z 5) rechnet das Modell in Hundertstel Jahresstunden (Ausmaß mal Prozentsatz); Zwölftel je Monat und 1/360 je Tag sind nicht modelliert.

## Nicht modelliert

* Die Vergütung bei Teilbeschäftigung nach § 43 Abs 1 drittletzter Satz (Abs 2), die Vergütung bei Schulveranstaltungen (Abs 7), die Anordnungsbeschränkung an Volksschulen (Abs 8), die Nichtanwendung des § 61 GehG (Abs 10),
  die nebengebührenzulagenrechtliche Behandlung (Abs 11), die Ansparphase (Abs 14), das Absehen von der Nachbesetzung (Abs 15a), die gänzliche Freistellung (Abs 16), die Vergütung nicht verbrauchter Stunden (Abs 17),
  die Verordnungsermächtigung (Abs 18) und die Dienstzulagen nach dem Gehaltsgesetz.
* Die Leiter mit Mitleitung (§ 51 Abs 6a, § 27 Abs 2), die Supplierverpflichtung (Abs 7), die Anordnung der Freistellung bei vier bis sieben Klassen (Abs 9), Schulcluster-Leitung (Abs 10).
* Mehrdienst an Berufsschulen (§ 52 Abs 11 ff: `LDG.Berufsschule`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Mehrdienst

open Grundlagen
open Grundlagen.Datum

/-! ## Mehrdienstvergütung (§ 50 Abs 1 bis 6 und 9 LDG) -/

/-- Die drei Fälle von Mehrdienstleistung nach § 50 (VwGH Ra 2016/12/0005). -/
inductive Fall where
  /-- Abs 1: dauernde Unterrichtserteilung auf Grund der Lehrfächerverteilung am Beginn des Unterrichtsjahres. -/
  | dauerndAmBeginn
  /-- Abs 3: dauernde Unterrichtserteilung auf Grund einer unbedingt erforderlichen Änderung während des Schuljahres. -/
  | dauerndWaehrendSchuljahr
  /-- Abs 4: Einzelsupplierung bei vorübergehender Verhinderung. -/
  | einzelsupplierung
  deriving DecidableEq, Repr

/-- Die Angaben für die Prüfung des Anspruchs. Alle Felder sind Angaben des Aufrufers. -/
structure Stunden where
  /-- Die gehaltenen Unterrichtsstunden (Jahresstunden) im betrachteten Zeitraum. -/
  gehalten : Nat
  /-- Die Grenze in Jahresstunden: Abs 1 das höchste Ausmaß nach § 43 Abs 1 Z 1 oder § 43 Abs 2 (bei Herabsetzung aliquot, Abs 6); Abs 3 das zugewiesene Ausmaß; Abs 4 das Ausmaß nach § 43 Abs 3 Z 3. -/
  grenze : Nat
  /-- Abs 3: Auch die Jahresnorm ist überschritten (VwGH Ra 2016/12/0005). -/
  jahresnormUeberschritten : Bool
  /-- Abs 1 Satz 2: Die Überschreitung ergibt sich aus schulzeitrechtlichen oder kalendermäßigen Gründen. -/
  schulzeitGrund : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Anspruchs auf die besondere Vergütung. -/
inductive Anspruch where
  /-- Die Grenze ist nicht überschritten: kein Anspruch. -/
  | keinAnspruchNichtUeberschritten
  /-- Abs 1 Satz 2: Überschreitung aus schulzeitrechtlichen oder kalendermäßigen Gründen: kein Anspruch. -/
  | keinAnspruchSchulzeit
  /-- Abs 3: Die Jahresnorm ist nicht überschritten: kein Anspruch (Umkehrschluss aus VwGH Ra 2016/12/0005, Lesart). -/
  | keinAnspruchJahresnorm
  /-- Anspruch für so viele Stunden. -/
  | stunden (n : Nat)
  deriving DecidableEq, Repr

/-- § 50 Abs 1, 3 und 4: Anspruch auf die besondere Vergütung nach dem Fall. -/
def anspruch (f : Fall) (s : Stunden) : Anspruch :=
  if s.gehalten ≤ s.grenze then .keinAnspruchNichtUeberschritten
  else match f with
    | .dauerndAmBeginn => if s.schulzeitGrund then .keinAnspruchSchulzeit else .stunden (s.gehalten - s.grenze)
    | .dauerndWaehrendSchuljahr => if s.jahresnormUeberschritten then .stunden (s.gehalten - s.grenze) else .keinAnspruchJahresnorm
    | .einzelsupplierung => .stunden (s.gehalten - s.grenze)

/-- Grenzen: Ab der ersten Stunde über der Grenze (793 bei 792) Anspruch für eine Stunde, bei genau der Grenze keiner; die schulzeitrechtlichen Gründe schließen nur den Fall des Abs 1 aus;
    Einzelsupplierungen erst über der Grenze von 20 Stunden. -/
theorem anspruch_grenzen :
    anspruch .dauerndAmBeginn ⟨793, 792, true, false⟩ = .stunden 1 ∧
    anspruch .dauerndAmBeginn ⟨792, 792, true, false⟩ = .keinAnspruchNichtUeberschritten ∧
    anspruch .dauerndAmBeginn ⟨793, 792, true, true⟩ = .keinAnspruchSchulzeit ∧
    anspruch .einzelsupplierung ⟨21, 20, false, false⟩ = .stunden 1 ∧
    anspruch .einzelsupplierung ⟨20, 20, false, false⟩ = .keinAnspruchNichtUeberschritten ∧
    anspruch .einzelsupplierung ⟨25, 20, false, true⟩ = .stunden 5 := by
  decide

/-- Befund (VwGH Ra 2016/12/0005): Im Fall des Abs 3 besteht der Anspruch, wenn zugleich das zugewiesene Ausmaß und die Jahresnorm überschritten sind; das Modell nimmt (Umkehrschluss, Lesart), dass er sonst nicht besteht. -/
theorem abs3_beide_ueberschreitungen :
    anspruch .dauerndWaehrendSchuljahr ⟨25, 22, true, false⟩ = .stunden 3 ∧
    anspruch .dauerndWaehrendSchuljahr ⟨25, 22, false, false⟩ = .keinAnspruchJahresnorm ∧
    anspruch .dauerndWaehrendSchuljahr ⟨22, 22, true, false⟩ = .keinAnspruchNichtUeberschritten := by
  decide

/-- Befund: Ein Anspruch besteht nie für mehr Stunden, als über der Grenze gehalten wurden, und nie, wenn die Grenze nicht überschritten ist. -/
theorem anspruch_hoechstens_ueberschreitung (f : Fall) (s : Stunden) (n : Nat) (h : anspruch f s = .stunden n) :
    n = s.gehalten - s.grenze ∧ s.grenze < s.gehalten := by
  unfold anspruch at h
  split at h
  · cases h
  · rename_i hn
    have hlt : s.grenze < s.gehalten := by omega
    refine ⟨?_, hlt⟩
    cases f
    · simp only at h
      split at h
      · cases h
      · injection h with h; omega
    · simp only at h
      split at h
      · injection h with h; omega
      · cases h
    · simp only at h
      injection h with h; omega

/-- § 50 Abs 6: Die aliquote Grenze bei einer auf `prozent` vH herabgesetzten Jahresnorm: `grenze * prozent / 100`, nur wenn ganz (sonst `none`; die Rundung ist nicht geregelt). -/
def aliquoteGrenze (grenze prozent : Nat) : Option Nat :=
  if grenze * prozent % 100 = 0 then some (grenze * prozent / 100) else none

/-- Beispiele: 792 bei 50 vH ergibt 396, bei 100 vH 792; 791 bei 50 vH ist nicht ganz (395,5): `none`. -/
example : aliquoteGrenze 792 50 = some 396 ∧ aliquoteGrenze 792 100 = some 792 ∧ aliquoteGrenze 791 50 = none := by decide

/-- § 50 Abs 5: Die Bemessungsgrundlage in Cent: Gehalt zuzüglich der genannten Zulagen (Ergänzungszulagen, Teuerungszulagen, Dienstalterszulagen, Dienstzulagen). -/
def basis (gehaltCent zulagenCent : Nat) : Nat := gehaltCent + zulagenCent

/-- § 50 Abs 5: Die Vergütung je Stunde, exakt in Zehntausendstel Cent: 1,30 vH = 130 Zehntausendstel der Bemessungsgrundlage. -/
def verguetungZehntausendstel (basisCent : Nat) : Nat := basisCent * 130

/-- Die Vergütung je Stunde in Cent, abgerundet (Lesart; § 50 regelt keine Rundung). -/
def verguetungCent (basisCent : Nat) : Nat := verguetungZehntausendstel basisCent / 10000

/-- Beispiele: 3 000,00 € Gehalt und 100,00 € Zulagen: Bemessungsgrundlage 310 000 Cent; 1,30 vH = 4 030 Cent = 40,30 € je Stunde; bei 3 000,00 € allein 3 900 Cent; ein Gehalt von 1 234,56 € (123 456 Cent)
    ergibt 1 604,928 Cent, abgerundet 1 604. -/
theorem verguetung_beispiel :
    verguetungCent (basis 300000 10000) = 4030 ∧ verguetungCent 300000 = 3900 ∧
    verguetungZehntausendstel 123456 = 16049280 ∧ verguetungCent 123456 = 1604 := by
  decide

/-- Befund: Die abgerundete Vergütung weicht von der exakten um weniger als einen Cent ab: `10000 * verguetungCent ≤ exakt < 10000 * (verguetungCent + 1)`. -/
theorem verguetung_rundung (b : Nat) :
    10000 * verguetungCent b ≤ verguetungZehntausendstel b ∧ verguetungZehntausendstel b < 10000 * (verguetungCent b + 1) := by
  unfold verguetungCent
  omega

/-- § 50 Abs 9: Die Wochenvergütung bei Abwesenheit wegen Erkrankung oder Pflegefreistellung, in Zehntausendstel Cent: `stunden` Vergütungsstunden der Woche, `abwesendTage` Abwesenheitstage der Woche,
    `sechsUnterrichtstage` sagt, ob der Lehrer an bis zu sechs Tagen in der Woche Unterricht zu erteilen hat (dann Sechstel, sonst Fünftel je Tag). Abgerundet, wenn die Teilung nicht aufgeht. -/
def wochenverguetung (basisCent stunden abwesendTage : Nat) (sechsUnterrichtstage : Bool) : Nat :=
  let nenner := if sechsUnterrichtstage then 6 else 5
  verguetungZehntausendstel basisCent * stunden * (nenner - min abwesendTage nenner) / nenner

/-- Befund: Ohne Abwesenheit die volle Vergütung, mit einem Tag um ein Fünftel (Sechstel) weniger, an allen Tagen der Woche keine: Bei Bemessungsgrundlage 300 000 Cent, 4 Stunden: 156 000 000 Zehntausendstel Cent (= 15 600 Cent);
    ein Tag (Fünftel) 124 800 000; fünf Tage 0; bei Sechstel mit einem Tag 130 000 000. -/
theorem abwesenheit_woche :
    wochenverguetung 300000 4 0 false = 156000000 ∧ wochenverguetung 300000 4 1 false = 124800000 ∧
    wochenverguetung 300000 4 5 false = 0 ∧ wochenverguetung 300000 4 7 false = 0 ∧
    wochenverguetung 300000 4 1 true = 130000000 := by
  decide

/-! ## Zeitkonto (§ 50 Abs 12 bis 15 LDG) -/

/-- Abs 13: Die Erklärung der Teilgutschrift für das Unterrichtsjahr, das im Kalenderjahr `jahr` beginnt, ist bis einschließlich 30. September `jahr` abzugeben. -/
def erklaerungRechtzeitig (jahr : Nat) (abgabe : Datum) : Bool := le abgabe ⟨jahr, 9, 30⟩

/-- Grenze: Am 30. 9. 2026 noch rechtzeitig, am 1. 10. 2026 nicht (Unterrichtsjahr 2026/27). -/
theorem erklaerung_frist_grenze :
    erklaerungRechtzeitig 2026 ⟨2026, 9, 30⟩ = true ∧ erklaerungRechtzeitig 2026 ⟨2026, 10, 1⟩ = false := by
  decide

/-- Ergebnis der Prüfung des Verbrauchs von Zeitkontostunden. -/
inductive Verbrauch where
  /-- Die Voraussetzungen sind erfüllt (bei einem Antrag zu bewilligen, wenn dem keine wichtigen dienstlichen Interessen entgegenstehen oder der Verbrauch sonst nicht möglich wäre). -/
  | zulaessig
  /-- Das 50. Lebensjahr ist am Beginn des Verbrauchs nicht vollendet (Z 1). -/
  | zuJung
  /-- Der Antrag kam nach dem 1. März des vorangehenden Unterrichtsjahres (Z 3). -/
  | antragVerspaetet
  /-- Das Ausmaß liegt nicht zwischen 50 und 100 vH (Z 4). -/
  | ausmassFalsch
  deriving DecidableEq, Repr

/-- § 50 Abs 15 Z 1, 3 und 4: Prüfung für einen Verbrauch ab `beginn`, im Schuljahr, das im Kalenderjahr `schuljahr` beginnt; `geb` ist der Geburtstag, `prozent` das Ausmaß der Herabsetzung (für ein ganzes Schuljahr). -/
def verbrauch (geb beginn antrag : Datum) (schuljahr prozent : Nat) : Verbrauch :=
  if !vollendetAmAnfang geb beginn 50 then .zuJung
  else if !le antrag ⟨schuljahr, 3, 1⟩ then .antragVerspaetet
  else if prozent < 50 || 100 < prozent then .ausmassFalsch
  else .zulaessig

/-- Grenzen: Geburt 1. 9. 1976: Am Verbrauchsbeginn 1. 9. 2026 (50. Geburtstag) zulässig, am 31. 8. 2026 noch nicht; Antrag am 1. 3. 2026 für das Schuljahr 2026/27 rechtzeitig, am 2. 3. 2026 nicht;
    50 und 100 vH zulässig, 49 und 101 nicht. -/
theorem verbrauch_voraussetzungen :
    verbrauch ⟨1976, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ 2026 50 = .zulaessig ∧
    verbrauch ⟨1976, 9, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 3, 1⟩ 2026 50 = .zuJung ∧
    verbrauch ⟨1976, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 3, 2⟩ 2026 50 = .antragVerspaetet ∧
    verbrauch ⟨1976, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ 2026 100 = .zulaessig ∧
    verbrauch ⟨1976, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ 2026 49 = .ausmassFalsch ∧
    verbrauch ⟨1976, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ 2026 101 = .ausmassFalsch := by
  decide

/-- Abs 15 Z 5: Die abzubuchende Menge in Hundertstel Jahresstunden: Höchstausmaß der Unterrichtsverpflichtung (`hoechstausmass`, Jahresstunden) mal Ausmaß in vH (100 vH: die ganze Verpflichtung). -/
def abbuchungHundertstel (hoechstausmass prozent : Nat) : Nat := hoechstausmass * prozent

/-- Beispiele: Eine volle Freistellung eines Volksschullehrers bucht 792 Jahresstunden (79 200 Hundertstel) ab, eine halbe 396; eines Mittelschullehrers 756. -/
example : abbuchungHundertstel 792 100 = 79200 ∧ abbuchungHundertstel 792 50 = 39600 ∧ abbuchungHundertstel 756 100 = 75600 := by decide

/-! ## Unterrichtsverpflichtung der Leiter (§ 51 LDG) -/

/-- Die Art der geleiteten Schule für § 51 Abs 2 und 3. -/
inductive Schulart where
  /-- Volksschule (Abs 2). -/
  | volksschule
  /-- Mittelschule, Polytechnische Schule oder Sonderschule (Abs 3). -/
  | mittelschuleOderPtsOderSonderschule
  deriving DecidableEq, Repr

/-- Die Angaben zur Schule. Alle Felder sind Angaben des Aufrufers. -/
structure Schule where
  /-- Die Schulart. -/
  art : Schulart
  /-- Die Zahl der (regulären) Klassen. -/
  klassen : Nat
  /-- Die Zahl der an die Volksschule angeschlossenen Sonderschulklassen oder Klassen einer Polytechnischen Schule (Abs 2). -/
  sonderklassen : Nat
  /-- Die Zahl der in der Volksschule unterrichteten Kinder mit sonderpädagogischem Förderbedarf. -/
  foerderkinder : Nat
  /-- Volksschule mit zweisprachigem Unterricht nach den Minderheiten-Schulgesetzen (weitere 72 Jahresstunden). -/
  zweisprachig : Bool
  /-- Die Zahl der Schülergruppen im Betreuungsbereich ganztägiger Schulformen (Abs 5). -/
  gruppen : Nat
  deriving DecidableEq, Repr

/-- § 51 Abs 2 Satz 2 und 3: Die Minderung für Kinder mit sonderpädagogischem Förderbedarf: unter fünf Kinder keine, fünf bis zehn 36 Jahresstunden, über zehn Kinder weitere 18 für je ein bis fünf weitere Kinder. -/
def foerderminderung (kinder : Nat) : Nat :=
  if kinder < 5 then 0
  else if kinder ≤ 10 then 36
  else 36 + 18 * ((kinder - 10 + 4) / 5)

/-- Befund (Stufen an den Grenzen): 4 Kinder 0, 5 und 10 Kinder 36, 11 und 15 Kinder 54, 16 und 20 Kinder 72, 21 Kinder 90. -/
theorem foerderminderung_stufen :
    foerderminderung 4 = 0 ∧ foerderminderung 5 = 36 ∧ foerderminderung 10 = 36 ∧ foerderminderung 11 = 54 ∧
    foerderminderung 15 = 54 ∧ foerderminderung 16 = 72 ∧ foerderminderung 20 = 72 ∧ foerderminderung 21 = 90 := by
  decide

/-- § 51 Abs 2, 3 und 5: Die Minderung der Unterrichtsverpflichtung des Leiters in Jahresstunden. -/
def minderung (s : Schule) : Nat :=
  match s.art with
  | .volksschule =>
    36 + 36 * s.klassen + 54 * s.sonderklassen + foerderminderung s.foerderkinder + (if s.zweisprachig then 72 else 0) + 18 * s.gruppen
  | .mittelschuleOderPtsOderSonderschule => 72 + 54 * s.klassen + 27 * s.gruppen

/-- Ergebnis für die Unterrichtsverpflichtung des Leiters. -/
inductive Leiterverpflichtung where
  /-- Die Unterrichtsverpflichtung beträgt so viele Jahresstunden (720 weniger Minderung, höchstens bis 0). -/
  | unterricht (jahresstunden : Nat)
  /-- Befreit von der regelmäßigen Unterrichtserteilung (mehr als sieben Klassen, Abs 6). -/
  | befreit
  deriving DecidableEq, Repr

/-- § 51 Abs 1 bis 3, 5 und 6: Die Unterrichtsverpflichtung des Leiters. Die Klassenzahl für Abs 6 ist die Summe aus regulären und angeschlossenen Klassen (Lesart). -/
def leiterverpflichtung (s : Schule) : Leiterverpflichtung :=
  if 7 < s.klassen + s.sonderklassen then .befreit else .unterricht (720 - minderung s)

/-- Beispiele (Volksschule): 4 Klassen: 720 − 36 − 144 = 540; mit 5 förderbedürftigen Kindern 504; mit zweisprachigem Unterricht und einer Betreuungsgruppe 540 − 72 − 18 = 450; 7 Klassen: 720 − 36 − 252 = 432;
    8 Klassen befreit. Mittelschule mit 4 Klassen: 720 − 72 − 216 = 432; Minderung größer als 720 ergibt 0 (7 Klassen mit vielen Gruppen). -/
theorem leiter_volksschule_beispiele :
    leiterverpflichtung ⟨.volksschule, 4, 0, 0, false, 0⟩ = .unterricht 540 ∧
    leiterverpflichtung ⟨.volksschule, 4, 0, 5, false, 0⟩ = .unterricht 504 ∧
    leiterverpflichtung ⟨.volksschule, 4, 0, 0, true, 1⟩ = .unterricht 450 ∧
    leiterverpflichtung ⟨.volksschule, 7, 0, 0, false, 0⟩ = .unterricht 432 ∧
    leiterverpflichtung ⟨.volksschule, 8, 0, 0, false, 0⟩ = .befreit ∧
    leiterverpflichtung ⟨.volksschule, 5, 3, 0, false, 0⟩ = .befreit ∧
    leiterverpflichtung ⟨.volksschule, 4, 1, 0, false, 0⟩ = .unterricht 486 ∧
    leiterverpflichtung ⟨.mittelschuleOderPtsOderSonderschule, 4, 0, 0, false, 0⟩ = .unterricht 432 ∧
    leiterverpflichtung ⟨.mittelschuleOderPtsOderSonderschule, 7, 0, 0, false, 12⟩ = .unterricht 0 := by
  decide

/-- Befund: Ab acht Klassen ist der Leiter befreit, bis sieben Klassen nie; die Minderung kann die Verpflichtung nie unter 0 drücken (Abs 6 greift ab acht Klassen, dazwischen Rest ab 0). -/
theorem leiter_befreit_ab_acht (s : Schule) :
    (7 < s.klassen + s.sonderklassen → leiterverpflichtung s = .befreit) ∧
    (s.klassen + s.sonderklassen ≤ 7 → ∃ n, leiterverpflichtung s = .unterricht n ∧ n ≤ 720) := by
  unfold leiterverpflichtung
  constructor
  · intro h; simp [h]
  · intro h
    have h' : ¬ 7 < s.klassen + s.sonderklassen := by omega
    exact ⟨720 - minderung s, by simp [h'], by omega⟩

end AustrianLawLean.LDG.Mehrdienst
