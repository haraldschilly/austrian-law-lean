import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LMSVG.Strafrahmen

/-!
# Maßnahmen, Beschlagnahme und Pflichten der Unternehmer (§§ 38, 39, 41 LMSVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Lebensmittelsicherheits- und Verbraucherschutzgesetz (LMSVG, Gesetzesnummer 20004546): § 38 (`NOR40279495`, ab 1. September
2026), § 39 (`NOR40279509`, ab 1. September 2026), § 41 (`NOR40095646`). Eine kundgemachte Fassung ab 1. Jänner 2027 gibt es für diese Bestimmungen nicht (Abfrage mit `--datum 2027-01-02`).

Zitate:
* **§ 38 Abs 1 Z 6 LMSVG:** „im Rahmen der Eigenkontrollen betreffend das Vorliegen von Zoonosen und Zoonosenerregern gemäß Art. 4 ff. der Richtlinie 2003/99/EG […] die Ergebnisse zu
  verwahren und unverzüglich, längstens jedoch binnen zwei Tagen, die Isolate dem gemäß § 75 zuständigen Referenzlabor zu übermitteln oder deren unverzügliche Übermittlung durch das
  untersuchende Labor unter Nennung des Unternehmens zu veranlassen.“
* **§ 39 Abs 1 LMSVG (Einleitung):** „Bei Wahrnehmung von Verstößen gegen lebensmittelrechtliche Vorschriften hat der Landeshauptmann mit Bescheid, gegebenenfalls unter einer gleichzeitig zu
  setzenden angemessenen Frist und unter Ausspruch der notwendigen Bedingungen oder Auflagen, die nach Art des Verstoßes und unter Berücksichtigung des Prinzips der Verhältnismäßigkeit
  erforderlichen Maßnahmen zur Mängelbehebung oder Risikominderung anzuordnen, wie insbesondere: […]“ (Z 1 bis 14, Schluss: „Der Unternehmer hat die Kosten der Maßnahmen zu tragen.“)
* **§ 39 Abs 2 Satz 1 LMSVG:** „Das Aufsichtsorgan kann vor der allfälligen Erlassung eines Bescheides gemäß Abs. 1, ausgenommen in den Fällen der Z 1, 2, 3, 4 und 8, den Betrieb schriftlich,
  allenfalls unter Setzung einer angemessenen Frist, zur Abstellung der wahrgenommenen Verstöße auffordern, sofern der Mangel nicht sofort an Ort und Stelle behoben wird.“
* **§ 39 Abs 3 LMSVG:** „Bei Gefahr im Verzug kann das Aufsichtsorgan mit Bescheid zu erlassende Maßnahmen nach vorhergegangener Verständigung des Unternehmers oder einer mit der
  Betriebsführung beauftragten Person auch ohne vorausgegangenes Verfahren und vor Erlassung eines förmlichen Bescheides an Ort und Stelle anordnen; hierüber ist jedoch binnen zwei Wochen ein
  schriftlicher Bescheid zu erlassen, widrigenfalls die getroffene Anordnung als aufgehoben gilt.“
* **§ 41 Abs 1 LMSVG:** „Die Aufsichtsorgane haben Waren vorläufig zu beschlagnahmen oder sicherzustellen, wenn 1. einer behördlich angeordneten Maßnahme gemäß § 39 nicht oder nicht innerhalb
  festgesetzter Frist Folge geleistet wurde und dies zum Gesundheitsschutz des Verbrauchers oder zum Schutz des Verbrauchers vor Täuschung erforderlich ist oder 2. Gesundheitsschädlichkeit
  vorliegt und der Unternehmer seiner Verantwortung gemäß § 38 Abs. 1 Z 5 nicht nachgekommen ist.“
* **§ 41 Abs 2 LMSVG:** „Liegen bei leicht verderblichen Waren die Voraussetzungen für eine vorläufige Beschlagnahme oder Sicherstellung gemäß Abs. 1 Z 2 vor, kann an Stelle solcher Maßnahmen
  die unschädliche Beseitigung der Ware durch den Unternehmer in Anwesenheit des Aufsichtsorgans erfolgen. Diese Vorgangsweise ist zu dokumentieren.“
* **§ 41 Abs 3 LMSVG (Satz 2):** „Im Fall einer Verwaltungsübertretung erlischt die vorläufige Beschlagnahme, wenn nicht binnen vier Wochen ein Beschlagnahmebescheid erlassen wird.“
* **§ 41 Abs 4 LMSVG:** „Das Verfügungsrecht über die vorläufig beschlagnahmten oder sichergestellten Erzeugnisse steht zunächst der Behörde, der das Aufsichtsorgan angehört, und wenn der
  Verstoß eine Verwaltungsübertretung darstellt, ab Erlassung des Beschlagnahmebescheides der Behörde, die den Beschlagnahmebescheid erlassen hat, zu. Wenn der Verstoß eine gerichtlich
  strafbare Handlung darstellt, steht das Verfügungsrecht ab Einlangen des Berichtes bei der Staatsanwaltschaft dieser, ab Einbringen der Anklage dem Gericht zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §39" --gericht Vwgh` (fünf Treffer, alle gelesen), `"LMSVG §38"` und `"LMSVG §41"` (jeweils 0 Treffer; für diese beiden Bestimmungen gibt es keinen Rechtssatz im RIS).
* **VwGH 2013/10/0249 (27. 3. 2014), Rechtssatz** (`ECLI:AT:VWGH:2014:2013100249.X01`) zu § 39 Abs 1 Z 13: „Es besteht kein Rechtsanspruch auf (sofortige) bescheidmäßige Anordnung der Installierung einer
  UV-Entkeimungsanlage - und sohin einer Maßnahme iSd § 39 Abs. 1 Z. 13 LMSVG 2006.“ Das Modell leitet daraus nichts ab; es modelliert keinen Anspruch Dritter auf Maßnahmen.
* **VwGH Ro 2021/10/0001 (12. 12. 2022), Rechtssatz** (`ECLI:AT:VWGH:2022:RO2021100001.J01`) zu § 39 Abs 1 Z 1 und § 5 Abs 5 Z 2: Vorlage an den EuGH, ob Lebensmittel nur bei den Gründen des Art 14
  Abs 5 VO (EG) Nr. 178/2002 als ungeeignet gelten. Der Ausgang wurde nicht abgefragt; die Frage beeinflusst, wann ein Verstoß vorliegt, nicht die Fristen dieses Moduls.

## Befunde

* **Vor Schließung oder Verbot keine Aufforderung (`aufforderung_nicht_vor_z1_2_3_4_8`):** Das Aufsichtsorgan darf vor dem Bescheid zur Abstellung auffordern, aber nicht bei den Maßnahmen Z 1 (Einschränkung
  oder Verbot des Inverkehrbringens), 2 (Schließung), 3 (Benützung von Räumen), 4 (Entzug der Zulassung) und 8 (Rücksendung).
* **Zwei Wochen und vier Wochen sind scharfe Grenzen (`gefahr_im_verzug_frist`, `beschlagnahme_vier_wochen`):** Wird der Bescheid zu § 39 Abs 3 nicht binnen zwei Wochen erlassen, gilt die Anordnung als aufgehoben;
  wird bei Verwaltungsübertretung der Beschlagnahmebescheid nicht binnen vier Wochen erlassen, erlischt die vorläufige Beschlagnahme. Bei gerichtlich strafbarer Handlung (Sicherstellung) gibt es die
  Vier-Wochen-Frist nicht.
* **Zwei Tage für die Isolate (`isolate_zwei_tage`):** „längstens jedoch binnen zwei Tagen“ gilt neben „unverzüglich“; ein Verstoß gegen § 38 ist nach § 90 Abs 4 Z 2 strafbar, mit höchstens 35 000 Euro seit 2022
  (`LMSVG/Strafrahmen.lean`).
* **Beschlagnahme ist Pflicht, wenn eine Ziffer erfüllt ist (`beschlagnahme_pflicht`):** „haben […] zu beschlagnahmen“; nur bei leicht verderblichen Waren der Z 2 kann stattdessen die unschädliche Beseitigung erfolgen.
* **Das Verfügungsrecht wechselt mit dem Verfahrensstand (`verfuegungsrecht_wechsel`):** zunächst die Behörde des Aufsichtsorgans; danach bei Verwaltungsübertretung die Bescheidbehörde, bei gerichtlich strafbarer
  Handlung die Staatsanwaltschaft und mit der Anklage das Gericht.

## Annahmen

(1) Fristen sind Lesarten: Die Frist beginnt am Tag nach der Anordnung beziehungsweise Beschlagnahme und endet mit dem Ablauf des Tages gleicher Benennung (zwei Wochen = 14 Tage, vier Wochen = 28 Tage); das Modell rechnet ohne Verschiebung bei Samstag, Sonntag
oder Feiertag. Ob § 33 Abs 2 AVG auf diese behördlichen Fristen anzuwenden ist, ist offen (im RIS zu § 39 und § 41 LMSVG kein Rechtssatz gefunden, siehe Rechtsprechung); fiele das Fristende auf einen solchen Tag, könnte der Bescheid nach der anderen Lesart einen Tag oder mehr später ergehen. In den Beispielen (Fall) endet
die Frist an einem Montag. „Binnen […] erlassen“ heißt: Der Bescheid ist am letzten Tag der Frist oder davor erlassen (Tag
der Erlassung, nicht Zustellung; Lesart). (2) Die zwei Tage in § 38 Abs 1 Z 6 beginnen mit dem Vorliegen der Ergebnisse (Lesart; das Gesetz nennt keinen Beginn). (3) Ob Gefahr im Verzug vorliegt, ob die Maßnahme
verhältnismäßig ist und ob Gesundheitsschädlichkeit vorliegt, sind Parameter. (4) Fällt die Tat in die Zuständigkeit der Gerichte, ist „gerichtlich strafbar“ ein Parameter.

## Nicht modelliert

* Die 14 Maßnahmen nach Abs 1 im Einzelnen (nur Z 1 bis 4 und 8 für die Aufforderung), die Zuständigkeit des Landeshauptmanns und der Gemeinden (§ 25), Rechtsmittel, aufschiebende Wirkung, Kostenersatz.
* Die Abs 5 bis 9 des § 41 (Bescheinigung, Verbleib im Betrieb, Bewahrung, Proben während der Beschlagnahme), § 40 (Revision), §§ 42, 43 (Information, Öffentlichkeit), § 45 (Sofortmaßnahmen).
* Die Pflichten des § 38 im Einzelnen (Dulden, Unterstützen, Einsicht, Auskünfte), die Verordnungsermächtigung nach Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Massnahmen

open AustrianLawLean.Grundlagen

/-! ## Aufforderung vor dem Bescheid (§ 39 Abs 2) -/

/-- § 39 Abs 2: Darf das Aufsichtsorgan den Betrieb vor dem Bescheid zur Abstellung auffordern? Nicht bei den Maßnahmen Z 1, 2, 3, 4 und 8 des Abs 1. `z` ist die Ziffer der Maßnahme (1 bis 14). -/
def aufforderungMoeglich (z : Nat) : Bool :=
  decide (1 ≤ z) && decide (z ≤ 14) && !(z == 1 || z == 2 || z == 3 || z == 4 || z == 8)

/-- Befund: Z 1, 2, 3, 4 und 8 keine Aufforderung; Z 5 bis 7 und 9 bis 14 ja; Ziffern außerhalb 1 bis 14 gibt es nicht. -/
theorem aufforderung_nicht_vor_z1_2_3_4_8 :
    aufforderungMoeglich 1 = false ∧ aufforderungMoeglich 2 = false ∧ aufforderungMoeglich 3 = false ∧
    aufforderungMoeglich 4 = false ∧ aufforderungMoeglich 8 = false ∧
    aufforderungMoeglich 5 = true ∧ aufforderungMoeglich 7 = true ∧ aufforderungMoeglich 9 = true ∧
    aufforderungMoeglich 14 = true ∧ aufforderungMoeglich 0 = false ∧ aufforderungMoeglich 15 = false := by
  decide

/-! ## Gefahr im Verzug (§ 39 Abs 3) -/

/-- Bestand einer Anordnung an Ort und Stelle. -/
inductive Bestand where
  /-- Die Frist läuft noch, der Bescheid steht aus: Die Anordnung gilt vorläufig. -/
  | giltVorlaeufig
  /-- Der Bescheid wurde binnen der Frist erlassen. -/
  | durchBescheidErsetzt
  /-- Kein Bescheid binnen der Frist: Die Anordnung gilt als aufgehoben. -/
  | giltAlsAufgehoben
  deriving DecidableEq, Repr

/-- Letzter Tag, an dem der Bescheid erlassen werden kann: `n` Tage nach dem Tag der Anordnung (Lesart, Annahme 1). -/
def fristEnde (angeordnet : Datum) (tage : Nat) : Datum := Datum.plusTage angeordnet tage

/-- § 39 Abs 3: Bestand der Anordnung. `bescheid`: Tag der Erlassung des Bescheides, falls er erlassen wurde; `heute`: der Tag der Beurteilung. -/
def bestandGefahrImVerzug (angeordnet : Datum) (bescheid : Option Datum) (heute : Datum) : Bestand :=
  match bescheid with
  | some b => if Datum.le b (fristEnde angeordnet 14) then .durchBescheidErsetzt else .giltAlsAufgehoben
  | none => if Datum.le heute (fristEnde angeordnet 14) then .giltVorlaeufig else .giltAlsAufgehoben

/-- Befund (beidseitig): Anordnung am Montag 7. 12. 2026. Bescheid am 21. 12. 2026 (letzter Tag): ersetzt; am 22. 12.: aufgehoben. Ohne Bescheid am 21. 12.: vorläufig, am 22. 12.: aufgehoben. -/
theorem gefahr_im_verzug_frist :
    bestandGefahrImVerzug ⟨2026, 12, 7⟩ (some ⟨2026, 12, 21⟩) ⟨2026, 12, 30⟩ = .durchBescheidErsetzt ∧
    bestandGefahrImVerzug ⟨2026, 12, 7⟩ (some ⟨2026, 12, 22⟩) ⟨2026, 12, 30⟩ = .giltAlsAufgehoben ∧
    bestandGefahrImVerzug ⟨2026, 12, 7⟩ none ⟨2026, 12, 21⟩ = .giltVorlaeufig ∧
    bestandGefahrImVerzug ⟨2026, 12, 7⟩ none ⟨2026, 12, 22⟩ = .giltAlsAufgehoben := by
  decide

/-! ## Beschlagnahme (§ 41) -/

/-- Anlass einer Beschlagnahme nach Abs 1. Keine Voreinstellung. -/
structure Anlass where
  /-- Z 1: Eine behördlich angeordnete Maßnahme nach § 39 wurde nicht oder nicht innerhalb der Frist befolgt. -/
  massnahmeNichtBefolgt : Bool
  /-- Z 1: Die Beschlagnahme ist zum Gesundheitsschutz oder zum Schutz vor Täuschung erforderlich. -/
  zumSchutzErforderlich : Bool
  /-- Z 2: Gesundheitsschädlichkeit liegt vor. -/
  gesundheitsschaedlich : Bool
  /-- Z 2: Der Unternehmer ist seiner Verantwortung nach § 38 Abs 1 Z 5 nicht nachgekommen. -/
  verantwortungNichtNachgekommen : Bool
  /-- Die Ware ist leicht verderblich (Abs 2). -/
  leichtVerderblich : Bool
  deriving DecidableEq, Repr

/-- Was die Aufsichtsorgane tun müssen. -/
inductive Vorgehen where
  /-- Vorläufige Beschlagnahme beziehungsweise Sicherstellung ist zu verfügen. -/
  | beschlagnahmen
  /-- Statt der Beschlagnahme kann der Unternehmer die Ware in Anwesenheit des Aufsichtsorgans unschädlich beseitigen (Abs 2; Dokumentation Pflicht). -/
  | beschlagnahmenOderUnschaedlichBeseitigen
  /-- Keine Pflicht nach Abs 1; das heißt nicht, dass keine andere Maßnahme (§ 39) zulässig wäre. -/
  | keinePflichtNachAbs1
  deriving DecidableEq, Repr

/-- § 41 Abs 1 und 2 (Lesart Annahme 3: Z 1 geht vor, wenn beide Ziffern zutreffen). -/
def vorgehen (a : Anlass) : Vorgehen :=
  if a.massnahmeNichtBefolgt && a.zumSchutzErforderlich then .beschlagnahmen
  else if a.gesundheitsschaedlich && a.verantwortungNichtNachgekommen then
    (if a.leichtVerderblich then .beschlagnahmenOderUnschaedlichBeseitigen else .beschlagnahmen)
  else .keinePflichtNachAbs1

/-- Befund: Beide Ziffern lösen die Pflicht aus; Z 1 braucht Nichtbefolgung und Erforderlichkeit, Z 2 braucht Gesundheitsschädlichkeit und die Verletzung der Verantwortung; nur bei Z 2 und leicht
    verderblicher Ware die Alternative. -/
theorem beschlagnahme_pflicht :
    vorgehen ⟨true, true, false, false, false⟩ = .beschlagnahmen ∧
    vorgehen ⟨true, false, false, false, false⟩ = .keinePflichtNachAbs1 ∧
    vorgehen ⟨false, false, true, true, false⟩ = .beschlagnahmen ∧
    vorgehen ⟨false, false, true, false, false⟩ = .keinePflichtNachAbs1 ∧
    vorgehen ⟨false, false, true, true, true⟩ = .beschlagnahmenOderUnschaedlichBeseitigen ∧
    vorgehen ⟨true, true, true, true, true⟩ = .beschlagnahmen ∧
    vorgehen ⟨false, false, false, false, false⟩ = .keinePflichtNachAbs1 := by
  decide

/-- Art des Verstoßes (Abs 3). -/
inductive Verstoss where
  | verwaltungsuebertretung
  | gerichtlichStrafbar
  deriving DecidableEq, Repr

/-- Bestand der vorläufigen Beschlagnahme beziehungsweise Sicherstellung. -/
inductive BeschlagnahmeBestand where
  | besteht
  | erloschen
  deriving DecidableEq, Repr

/-- § 41 Abs 3 Satz 2: Bei Verwaltungsübertretung erlischt die vorläufige Beschlagnahme, wenn nicht binnen vier Wochen ein Beschlagnahmebescheid erlassen wird. Bei gerichtlich strafbarer Handlung gibt es
    keine solche Frist (Sicherstellung). -/
def beschlagnahmeBestand (v : Verstoss) (beschlagnahmt : Datum) (bescheid : Option Datum) (heute : Datum) : BeschlagnahmeBestand :=
  match v with
  | .gerichtlichStrafbar => .besteht
  | .verwaltungsuebertretung =>
    match bescheid with
    | some b => if Datum.le b (fristEnde beschlagnahmt 28) then .besteht else .erloschen
    | none => if Datum.le heute (fristEnde beschlagnahmt 28) then .besteht else .erloschen

/-- Befund (beidseitig): Beschlagnahme am Montag 7. 12. 2026; Bescheid am 4. 1. 2027 (28 Tage später, letzter Tag): besteht; am 5. 1. 2027: erloschen; bei gerichtlicher Strafbarkeit besteht sie
    ohne Frist. -/
theorem beschlagnahme_vier_wochen :
    beschlagnahmeBestand .verwaltungsuebertretung ⟨2026, 12, 7⟩ (some ⟨2027, 1, 4⟩) ⟨2027, 2, 1⟩ = .besteht ∧
    beschlagnahmeBestand .verwaltungsuebertretung ⟨2026, 12, 7⟩ (some ⟨2027, 1, 5⟩) ⟨2027, 2, 1⟩ = .erloschen ∧
    beschlagnahmeBestand .verwaltungsuebertretung ⟨2026, 12, 7⟩ none ⟨2027, 1, 4⟩ = .besteht ∧
    beschlagnahmeBestand .verwaltungsuebertretung ⟨2026, 12, 7⟩ none ⟨2027, 1, 5⟩ = .erloschen ∧
    beschlagnahmeBestand .gerichtlichStrafbar ⟨2026, 12, 7⟩ none ⟨2027, 6, 1⟩ = .besteht := by
  decide

/-- Wer über die Ware verfügen darf (Abs 4). -/
inductive Verfuegung where
  /-- Zunächst die Behörde, der das Aufsichtsorgan angehört. -/
  | behoerdeDesAufsichtsorgans
  /-- Die Behörde, die den Beschlagnahmebescheid erlassen hat. -/
  | behoerdeDesBescheids
  | staatsanwaltschaft
  | gericht
  deriving DecidableEq, Repr

/-- § 41 Abs 4: Das Verfügungsrecht. -/
def verfuegungsrecht (v : Verstoss) (bescheidErlassen berichtBeiStaatsanwaltschaft angeklagt : Bool) : Verfuegung :=
  match v with
  | .verwaltungsuebertretung => if bescheidErlassen then .behoerdeDesBescheids else .behoerdeDesAufsichtsorgans
  | .gerichtlichStrafbar =>
    if angeklagt then .gericht else if berichtBeiStaatsanwaltschaft then .staatsanwaltschaft else .behoerdeDesAufsichtsorgans

/-- Befund: Wechsel des Verfügungsrechts mit dem Verfahrensstand. -/
theorem verfuegungsrecht_wechsel :
    verfuegungsrecht .verwaltungsuebertretung false false false = .behoerdeDesAufsichtsorgans ∧
    verfuegungsrecht .verwaltungsuebertretung true false false = .behoerdeDesBescheids ∧
    verfuegungsrecht .gerichtlichStrafbar false false false = .behoerdeDesAufsichtsorgans ∧
    verfuegungsrecht .gerichtlichStrafbar false true false = .staatsanwaltschaft ∧
    verfuegungsrecht .gerichtlichStrafbar false true true = .gericht := by
  decide

/-! ## Isolate (§ 38 Abs 1 Z 6) -/

/-- § 38 Abs 1 Z 6: Letzter Tag der Übermittlung der Isolate: zwei Tage nach dem Vorliegen der Ergebnisse (Lesart, Annahme 2). -/
def isolateFristEnde (ergebnisse : Datum) : Datum := Datum.plusTage ergebnisse 2

/-- Befund (beidseitig): Ergebnisse am 7. 12. 2026; Übermittlung am 9. 12. rechtzeitig, am 10. 12. zu spät; ein Verstoß ist Abs 4 Z 2 von § 90, bis 35 000 Euro ab 2022, 70 000 Euro im Wiederholungsfall. -/
theorem isolate_zwei_tage :
    Datum.le ⟨2026, 12, 9⟩ (isolateFristEnde ⟨2026, 12, 7⟩) = true ∧
    Datum.le ⟨2026, 12, 10⟩ (isolateFristEnde ⟨2026, 12, 7⟩) = false ∧
    AustrianLawLean.LMSVG.Strafrahmen.hoechststrafeCent .ab2022 .abs4 false = 3_500_000 ∧
    AustrianLawLean.LMSVG.Strafrahmen.hoechststrafeCent .ab2022 .abs4 true = 7_000_000 := by
  decide

end AustrianLawLean.LMSVG.Massnahmen
