import AustrianLawLean.Grundlagen.Datum

/-!
# Apothekengesetz: ärztliche Hausapotheken (§§ 28, 29, 30 ApoG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (für 2027 und 2028 keine kundgemachte Änderung dieser Paragraphen), CC BY 4.0. Apothekengesetz (ApoG, Gesetzesnummer 10010169; im RIS „ApG 1907“): § 28 (`NOR40180740`), § 29 (`NOR40180741`), § 30 (`NOR40076139`).

Zitate:
* **§ 29 Abs 1 ApoG:** „Die Bewilligung zur Haltung einer ärztlichen Hausapotheke ist einem Arzt für Allgemeinmedizin auf Antrag zu erteilen, wenn 1. dieser in einem dem § 342 Abs. 1 entsprechenden Vertragsverhältnis steht, oder als Arzt für Allgemeinmedizin an einer
  Gruppenpraxis, die in einem Vertragsverhältnis nach § 342 Abs. 1 ASVG steht, beteiligt ist, 2. sich in der Gemeinde, in welcher der Arzt seinen Berufssitz hat, keine öffentliche Apotheke befindet, und 3. der Berufssitz des Arztes von der Betriebsstätte der öffentlichen Apotheke
  mehr als sechs Straßenkilometer entfernt ist. In einem Zeitraum, während dessen ein Gesamtvertrag gemäß § 341 ASVG nicht besteht, findet Z 1 keine Anwendung.“
* **§ 29 Abs 1a ApoG:** „Die Bewilligung zur Haltung einer ärztlichen Hausapotheke ist auf Antrag dem Nachfolger eines Arztes für Allgemeinmedizin mit Hausapothekenbewilligung abweichend von Abs. 1 Z 2 oder 3 zu erteilen, wenn der Nachfolger in einem Vertragsverhältnis zu einem
  Träger der Krankenversicherung nach Abs. 1 Z 1 steht und die Entfernung zwischen dem Berufssitz des hausapothekenführenden Arztes und der Betriebsstätte der nächstgelegenen öffentlichen Apotheke mehr als vier Straßenkilometer beträgt.“
* **§ 29 Abs 1b und 2 ApoG:** „Entfällt die Entfernungsvoraussetzung gemäß § 28 Abs. 3 oder gemäß Abs. 1a auf Grund der Verlegung des Berufssitzes des hausapothekenführenden Arztes, so hat die Behörde die Bewilligung zur Haltung einer ärztlichen Hausapotheke von Amts wegen oder auf Antrag
  des betroffenen Konzessionsinhabers zurückzunehmen.“ „Verlegt ein Arzt für Allgemeinmedizin seinen Berufssitz in eine andere Gemeinde, so erlischt die für den vorherigen Berufssitz erteilte Bewilligung zur Haltung einer ärztlichen Hausapotheke.“
* **§ 29 Abs 3 ApoG:** „Die Bewilligung zur Haltung einer ärztlichen Hausapotheke ist nach Maßgabe des Abs. 4 bei Neuerrichtung einer öffentlichen Apotheke zurückzunehmen, wenn 1. die Wegstrecke zwischen dem Berufssitz des Arztes und der Betriebsstätte der neu errichteten öffentlichen Apotheke vier
  Straßenkilometer nicht überschreitet, und 2. sich die ärztliche Hausapotheke weder in einer Gemeinde gemäß § 10 Abs. 2 Z 1 noch in einer Gemeinde gemäß § 10 Abs. 3 befindet.“
* **§ 29 Abs 4 ApoG:** „Der Inhaber der neu errichteten öffentlichen Apotheke ist verpflichtet, den Zeitpunkt der Inbetriebnahme der Apotheke der Behörde mitzuteilen. Die Behörde hat die Zurücknahme der Hausapothekenbewilligung auf Antrag des Inhabers der öffentlichen Apotheke mit Bescheid so rechtzeitig
  auszusprechen, dass die Einstellung des Hausapothekenbetriebes drei Jahre nach Rechtskraft des Bescheides erfolgt, mit dem die Konzession für die öffentliche Apotheke erteilt wurde. Wird die öffentliche Apotheke nach diesem Zeitpunkt in Betrieb genommen, ist die Hausapothekenbewilligung so
  zurückzunehmen, dass die Inbetriebnahme der öffentlichen Apotheke und die Einstellung des Hausapothekenbetriebes zum selben Zeitpunkt erfolgen.“
* **§ 30 Abs 1 ApoG:** „Die Bewilligung zur Haltung einer ärztlichen Hausapotheke berechtigt einen praktischen Arzt zur Verabreichung von Arzneimitteln an die in seiner Behandlung stehenden Personen, sofern die Behandlung nicht an einem Ort, an dem eine öffentliche Apotheke vorhanden ist, oder im Umkreis
  von vier Straßenkilometern, gemessen von der Betriebsstätte einer öffentlichen Apotheke, stattfindet. Die zweitgenannte Einschränkung gilt nicht für innerhalb dieses Umkreises rechtmäßig bestehende ärztliche Hausapotheken.“
* **§ 30 Abs 1a ApoG:** „Abs. 1 gilt für ärztliche Hausapotheken, die gemäß § 29 Abs. 4 noch in Betrieb bleiben dürfen, mit der Maßgabe, dass der zu ihrem Betrieb berechtigte Arzt auch zur Verabreichung von Arzneimitteln an die in seiner Behandlung stehenden Personen berechtigt ist, wenn sich der Sitz der
  Hausapotheke an einem Ort befindet, an dem eine öffentliche Apotheke vorhanden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ApG §29" --gericht Vwgh` und `"ApG §28"`, 9. Dezember 2026.
* **VwGH, Ra 2019/10/0196** (9. November 2020), ECLI:AT:VWGH:2020:RA2019100196.L04, zu § 29 Abs 1: „Bei Erfüllung der Voraussetzungen des § 29 Abs. 1 ApG 1907 besteht ein Rechtsanspruch auf Erteilung der Bewilligung zur Haltung einer ärztlichen Hausapotheke (vgl. VwGH 28.1.2008, 2006/10/0152).“ Das Ergebnis `anspruch` bildet das ab.
* **VwGH, Ra 2022/10/0168** (10. Februar 2026), ECLI:AT:VWGH:2026:RA2022100168.L01, zu § 29 Abs 1a: „Der Wortlaut von § 29 Abs. 1a Apothekengesetz stellt darauf ab, dass es auf den Berufssitz des hausapothekenführenden Arztes, also den Vorgänger des Antragstellers ankommt.“ Das Modul misst die Entfernung beim Nachfolger deshalb vom Berufssitz des Vorgängers (`Antrag.entfernungMeter`).
* **VwGH, Ro 2019/10/0003** (27. März 2019), ECLI:AT:VWGH:2019:RO2019100003.J02, zu § 29 Abs 1a: „ist unter der in § 29 Abs. 1a ApG 1907 genannten "Betriebsstätte der nächstgelegenen öffentlichen Apotheke" bereits die im rechtskräftig abgeschlossenen Apothekenkonzessionsverfahren bzw. Standorterweiterungsverfahren bewilligte (noch nicht faktisch in Betrieb stehende) Betriebsstätte einer öffentlichen Apotheke
  zu verstehen“. Die Entfernung zählt deshalb auch zu einer rechtskräftig bewilligten, noch nicht betriebenen Apotheke (Annahme des Moduls: sinngemäß auch für Abs 1 Z 3 und § 28 Abs 3, auf den der Rechtssatz verweist).

## Annahmen (Lesart)

* **Entfernungen:** in Metern Straßenstrecke. „mehr als sechs Straßenkilometer“ heißt mehr als 6 000 m, „mehr als vier“ mehr als 4 000 m; „nicht überschreitet“ (Abs 3) und „im Umkreis von vier Straßenkilometern“ (§ 30) heißen höchstens 4 000 m. Gibt es keine öffentliche Apotheke, ist die Entfernung `none`; dann sind Entfernungsvoraussetzungen erfüllt.
* **Gesamtvertrag (Abs 1 Satz 2):** Der Satz steht in Abs 1 und nimmt nur die Z 1 des Abs 1 aus; beim Nachfolger nach Abs 1a (Verweis „nach Abs. 1 Z 1“) wird das Vertragsverhältnis stets verlangt (Lesart; Issue #154, teilweise: Der Satz 2 stand schon in § 29 Abs 1 (Fassung vor BGBl. I Nr. 30/2016, NOR40076137), als Abs 1a mit dem Verweis „nach Abs. 1 Z 1“ eingefügt wurde (Initiativantrag 1601/A XXV. GP, wortgleich mit dem späteren Abs 1a); die Begründung des Antrags und der Ausschussbericht 1089 d.B. XXV. GP äußern sich zum Gesamtvertrag nicht. Rechtsprechung des VwGH, VfGH oder LVwG dazu wurde im RIS nicht gefunden; offen).
* **Nachfolger:** Abs 1a „abweichend von Abs. 1 Z 2 oder 3“ ersetzt beide Voraussetzungen durch die Entfernung von mehr als 4 000 m.
* **Abs 4, Einstellung:** der Tag, drei Jahre nach Rechtskraft der Konzession (Jahrestag mit Klemmregel, Lesart wie in `AMG.Zulassung.gueltigBis`), oder, wenn die Apotheke später in Betrieb geht, der Tag der Inbetriebnahme. Ob an diesem Tag oder erst mit dessen Ablauf eingestellt wird, sagt das Gesetz nicht; hier: der Einstellungstag ist der genannte Tag.
* **Übergangsbetrieb (§ 30 Abs 1a):** Eine nach § 29 Abs 4 noch in Betrieb bleibende Hausapotheke gilt als rechtmäßig bestehend; auch die Umkreis-Einschränkung des § 30 Abs 1 Satz 2 gilt für sie nicht (Lesart, der Abs 1a nennt nur den Ort mit Apotheke; keine Rechtsprechung).
* **Abs 3 und 4:** Die Zurücknahme erfolgt „auf Antrag des Inhabers der öffentlichen Apotheke“; das Modul sagt nur, ob und wann sie zurückzunehmen ist, wenn der Antrag gestellt ist.

## Befunde

Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`verlegung_andere_gemeinde_erlischt`); die übrigen Sätze und die Beispiele zeigen mehr.

* **Einstellung nie vor drei Jahren (`einstellung_nicht_vor_drei_jahren`):** Der Hausapothekenbetrieb endet nie früher als drei Jahre nach Rechtskraft der Konzession.
* **Einstellung nie vor der Inbetriebnahme (`einstellung_nicht_vor_inbetriebnahme`):** Er endet nie vor der Inbetriebnahme der neuen Apotheke.
* **Grenze 6 000 m (`sechs_kilometer_genau_nicht`):** Genau 6 000 m genügen für Abs 1 Z 3 nicht; 6 001 m genügen; für den Nachfolger genügen 4 001 m.
* **Verlegung in andere Gemeinde (`verlegung_andere_gemeinde_erlischt`):** Die Bewilligung erlischt nach Abs 2, unabhängig von der Entfernung.

## Nicht modelliert

* Die Parteistellung im Verfahren, die Gutachten (§ 10 Abs 7), Gründe der Entziehung außerhalb des Entfernungsfalls, Abs 5 bis 7 (Ablöse der Vorräte, Preis, Rechtsweg), Abs 8 (Filialapotheke berührt Bewilligungen nicht), § 28 Abs 2 (Hausapotheken „in der Regel“ in Gemeinden mit weniger als zwei besetzten Vertragsstellen; das Gesetz sagt „in der Regel“) und Abs 3 (Konzession in einer solchen Gemeinde: Ermessen und Entfernung mehr als sechs Straßenkilometer, hier wie Abs 1 Z 3 behandelt), § 30 Abs 2 und 3 (Rezept, Pflicht zur Abgabe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ApothekenG.Hausapotheke

open AustrianLawLean.Grundlagen (Datum)

/-- § 29 Abs 1 Z 3: Mindestentfernung zur öffentlichen Apotheke: mehr als 6 000 Straßenmeter. -/
def entfernungHausapothekeMeter : Nat := 6000

/-- § 29 Abs 1a, Abs 3, § 30 Abs 1: Entfernung von vier Straßenkilometern (4 000 Straßenmeter). -/
def vierKilometerMeter : Nat := 4000

/-- Antrag auf Bewilligung einer ärztlichen Hausapotheke (§ 29 Abs 1, 1a). -/
structure Antrag where
  /-- Abs 1 Z 1: Vertragsverhältnis nach § 342 Abs 1 ASVG oder Beteiligung an einer Gruppenpraxis mit solchem Vertragsverhältnis. -/
  kassenvertrag : Bool
  /-- Abs 1 Satz 2: Ein Gesamtvertrag nach § 341 ASVG besteht (sonst findet Z 1 keine Anwendung). -/
  gesamtvertragBesteht : Bool
  /-- Abs 1 Z 2: In der Gemeinde des Berufssitzes befindet sich eine öffentliche Apotheke. -/
  apothekeInGemeinde : Bool
  /-- Entfernung des Berufssitzes (beim Nachfolger: des Vorgängers) zur Betriebsstätte der nächsten öffentlichen Apotheke in Straßenmetern; `none` wenn es keine gibt. -/
  entfernungMeter : Option Nat
  /-- Abs 1a: Der Antragsteller ist Nachfolger eines Arztes für Allgemeinmedizin mit Hausapothekenbewilligung. -/
  nachfolger : Bool
  deriving Repr

/-- Ergebnis der Prüfung nach § 29 Abs 1, 1a. -/
inductive Bewilligung where
  /-- Die Voraussetzungen sind erfüllt: Es besteht ein Rechtsanspruch auf die Bewilligung (VwGH Ra 2019/10/0196). -/
  | anspruch
  /-- Abs 1 Z 1 fehlt: kein Vertragsverhältnis (bei bestehendem Gesamtvertrag). -/
  | keinVertrag
  /-- Abs 1 Z 2 fehlt: In der Gemeinde befindet sich eine öffentliche Apotheke. -/
  | apothekeInGemeinde
  /-- Abs 1 Z 3 fehlt: Berufssitz höchstens 6 000 m von der Apotheke entfernt. -/
  | zuNah
  /-- Abs 1a: Beim Nachfolger beträgt die Entfernung höchstens 4 000 m. -/
  | zuNahNachfolger
  deriving DecidableEq, Repr

/-- Ist die Entfernung größer als `grenze` Meter? Gibt es keine Apotheke, ja. -/
def mehrAls (e : Option Nat) (grenze : Nat) : Bool :=
  match e with
  | some m => grenze < m
  | none => true

/-- § 29 Abs 1 und 1a: Prüfung der Voraussetzungen der Hausapothekenbewilligung. -/
def pruefe (a : Antrag) : Bewilligung :=
  if a.nachfolger then
    if !a.kassenvertrag then .keinVertrag
    else if !mehrAls a.entfernungMeter vierKilometerMeter then .zuNahNachfolger
    else .anspruch
  else
    if a.gesamtvertragBesteht && !a.kassenvertrag then .keinVertrag
    else if a.apothekeInGemeinde then .apothekeInGemeinde
    else if !mehrAls a.entfernungMeter entfernungHausapothekeMeter then .zuNah
    else .anspruch

/-- Ergebnis einer Verlegung des Berufssitzes (§ 29 Abs 1b, 2). -/
inductive Verlegung where
  /-- Abs 2: Verlegung in eine andere Gemeinde, die Bewilligung erlischt. -/
  | erloschen
  /-- Abs 1b: Die Entfernungsvoraussetzung entfällt, die Bewilligung ist zurückzunehmen. -/
  | zuruecknehmen
  /-- Die Bewilligung bleibt bestehen. -/
  | bleibt
  deriving DecidableEq, Repr

/-- § 29 Abs 1b, 2: Folgen der Verlegung des Berufssitzes. `nachfolgerBewilligung`: Die Bewilligung beruht auf Abs 1a (Grenze 4 000 m), sonst Grenze 6 000 m (§ 28 Abs 3); `neueEntfernungMeter`: Entfernung des neuen Sitzes zur nächsten öffentlichen Apotheke. -/
def verlegung (andereGemeinde nachfolgerBewilligung : Bool) (neueEntfernungMeter : Option Nat) : Verlegung :=
  if andereGemeinde then .erloschen
  else if mehrAls neueEntfernungMeter (if nachfolgerBewilligung then vierKilometerMeter else entfernungHausapothekeMeter) then .bleibt
  else .zuruecknehmen

/-- Ergebnis der Prüfung nach § 29 Abs 3. -/
inductive Ruecknahme where
  /-- Abs 3 Z 1 fehlt: Die Wegstrecke zur neuen Apotheke überschreitet vier Straßenkilometer, nicht zurückzunehmen. -/
  | wegstreckeZuLang
  /-- Abs 3 Z 2: Die Hausapotheke befindet sich in einer Gemeinde nach § 10 Abs 2 Z 1 oder Abs 3 (Ein-Arzt-Gemeinde): nicht zurückzunehmen. -/
  | einArztGemeinde
  /-- Zurückzunehmen; Einstellung des Hausapothekenbetriebes an diesem Tag (Abs 4). -/
  | zurueckAm (einstellung : Datum)
  deriving DecidableEq, Repr

/-- § 29 Abs 4: Der Tag der Einstellung des Hausapothekenbetriebes: drei Jahre nach Rechtskraft der Konzession, bei späterer Inbetriebnahme der Tag der Inbetriebnahme. -/
def einstellung (rechtskraft : Datum) (inbetriebnahme : Option Datum) : Datum :=
  match inbetriebnahme with
  | some i => if Datum.lt (Datum.plusJahre rechtskraft 3) i then i else Datum.plusJahre rechtskraft 3
  | none => Datum.plusJahre rechtskraft 3

/-- § 29 Abs 3, 4: Zurücknahme der Hausapothekenbewilligung bei Neuerrichtung einer öffentlichen Apotheke, wenn der Inhaber sie beantragt. -/
def ruecknahme (wegstreckeMeter : Nat) (einArztGemeinde : Bool) (rechtskraft : Datum) (inbetriebnahme : Option Datum) : Ruecknahme :=
  if vierKilometerMeter < wegstreckeMeter then .wegstreckeZuLang
  else if einArztGemeinde then .einArztGemeinde
  else .zurueckAm (einstellung rechtskraft inbetriebnahme)

/-- Ergebnis der Prüfung nach § 30 Abs 1, 1a. -/
inductive Verabreichung where
  /-- Die Verabreichung ist von der Bewilligung gedeckt. -/
  | erlaubt
  /-- Die Behandlung findet an einem Ort mit öffentlicher Apotheke statt (Abs 1 erster Teil). -/
  | ortMitApotheke
  /-- Die Behandlung findet im Umkreis von vier Straßenkilometern einer öffentlichen Apotheke statt (Abs 1 zweiter Teil). -/
  | umkreis
  deriving DecidableEq, Repr

/-- § 30 Abs 1, 1a: Darf der Arzt Arzneimittel an Personen in seiner Behandlung verabreichen? `ortMitApotheke`: Die Behandlung findet an einem Ort mit öffentlicher Apotheke statt; `entfernungMeter`: Entfernung des Behandlungsortes von der Betriebsstätte der nächsten öffentlichen Apotheke;
    `bestehendRechtmaessig`: rechtmäßig bestehende Hausapotheke innerhalb des Umkreises (Satz 2); `uebergang`: Die Hausapotheke darf nach § 29 Abs 4 noch in Betrieb bleiben (Abs 1a). Eine solche Hausapotheke besteht noch rechtmäßig (sie darf in Betrieb bleiben), die
    Umkreis-Einschränkung des Satzes 2 gilt für sie deshalb ebenfalls nicht (Lesart: der Wortlaut des Abs 1a nennt nur den Ort mit Apotheke). -/
def verabreichung (ortMitApotheke : Bool) (entfernungMeter : Option Nat) (bestehendRechtmaessig uebergang : Bool) : Verabreichung :=
  if ortMitApotheke && !uebergang then .ortMitApotheke
  else if !mehrAls entfernungMeter vierKilometerMeter && !(bestehendRechtmaessig || uebergang) && entfernungMeter.isSome then .umkreis
  else .erlaubt

/-- Befund: Der Hausapothekenbetrieb endet nie früher als drei Jahre nach Rechtskraft der Konzession. -/
theorem einstellung_nicht_vor_drei_jahren (rk : Datum) (inb : Option Datum) :
    Datum.le (Datum.plusJahre rk 3) (einstellung rk inb) = true := by
  cases inb with
  | none => simp [einstellung, Datum.le]
  | some i =>
    by_cases h : Datum.lt (Datum.plusJahre rk 3) i = true
    · have e : einstellung rk (some i) = i := by simp [einstellung, h]
      rw [e]
      simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
      omega
    · have e : einstellung rk (some i) = Datum.plusJahre rk 3 := by simp [einstellung, h]
      rw [e]
      simp [Datum.le]

/-- Befund: Der Hausapothekenbetrieb endet nie vor der Inbetriebnahme der neuen Apotheke. -/
theorem einstellung_nicht_vor_inbetriebnahme (rk i : Datum) :
    Datum.le i (einstellung rk (some i)) = true := by
  by_cases h : Datum.lt (Datum.plusJahre rk 3) i = true
  · have e : einstellung rk (some i) = i := by simp [einstellung, h]
    rw [e]
    simp [Datum.le]
  · have e : einstellung rk (some i) = Datum.plusJahre rk 3 := by simp [einstellung, h]
    rw [e]
    simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
    omega

/-- Befund: Bei Verlegung in eine andere Gemeinde erlischt die Bewilligung, unabhängig von Entfernung und Art der Bewilligung. (ausgewiesen: entfaltet die Definition) -/
theorem verlegung_andere_gemeinde_erlischt (n : Bool) (e : Option Nat) : verlegung true n e = .erloschen := by
  simp [verlegung]

/-- Befund: Genau 6 000 m genügen für Abs 1 Z 3 nicht, 6 001 m genügen; für den Nachfolger genügen 4 001 m und genau 4 000 m nicht. -/
theorem sechs_kilometer_genau_nicht :
    mehrAls (some 6000) entfernungHausapothekeMeter = false ∧ mehrAls (some 6001) entfernungHausapothekeMeter = true ∧
    mehrAls (some 4000) vierKilometerMeter = false ∧ mehrAls (some 4001) vierKilometerMeter = true := by
  decide

/-- Antrag im Normalfall: Vertrag, keine Apotheke in der Gemeinde, 7 500 m. -/
def normalfall : Antrag where
  kassenvertrag := true
  gesamtvertragBesteht := true
  apothekeInGemeinde := false
  entfernungMeter := some 7500
  nachfolger := false

/-- Beispiele (fiktive Zahlen), jeder Ausgang einmal: Anspruch; kein Vertrag; ohne Gesamtvertrag trotzdem Anspruch; Apotheke in der Gemeinde; 6 000 m zu nah; Nachfolger mit 5 000 m (Anspruch trotz Apotheke in der Gemeinde); Nachfolger mit 4 000 m zu nah; Nachfolger ohne Vertrag. -/
theorem pruefe_beispiele :
    pruefe normalfall = .anspruch ∧
    pruefe { normalfall with kassenvertrag := false } = .keinVertrag ∧
    pruefe { normalfall with kassenvertrag := false, gesamtvertragBesteht := false } = .anspruch ∧
    pruefe { normalfall with apothekeInGemeinde := true } = .apothekeInGemeinde ∧
    pruefe { normalfall with entfernungMeter := some 6000 } = .zuNah ∧
    pruefe { normalfall with entfernungMeter := none } = .anspruch ∧
    pruefe { normalfall with nachfolger := true, apothekeInGemeinde := true, entfernungMeter := some 5000 } = .anspruch ∧
    pruefe { normalfall with nachfolger := true, entfernungMeter := some 4000 } = .zuNahNachfolger ∧
    pruefe { normalfall with nachfolger := true, kassenvertrag := false, entfernungMeter := some 5000 } = .keinVertrag := by
  decide

/-- Beispiele zur Verlegung des Berufssitzes: andere Gemeinde; gleiche Gemeinde, 5 000 m (Grenze 6 000 m, zurückzunehmen); 7 000 m (bleibt); beim Nachfolger genügen 5 000 m. -/
theorem verlegung_beispiele :
    verlegung true false (some 9000) = .erloschen ∧
    verlegung false false (some 5000) = .zuruecknehmen ∧
    verlegung false false (some 7000) = .bleibt ∧
    verlegung false true (some 5000) = .bleibt ∧
    verlegung false true (some 4000) = .zuruecknehmen := by
  decide

/-- Beispiele zu Abs 3 und 4 (fiktive Daten): Rechtskraft der Konzession am 15. März 2026; Inbetriebnahme am 1. Oktober 2028 (vor Ablauf der drei Jahre): Einstellung am 15. März 2029; Inbetriebnahme erst am 1. Juli 2029: Einstellung am 1. Juli 2029; Wegstrecke 4 500 m: nicht zurückzunehmen;
    Ein-Arzt-Gemeinde: nicht zurückzunehmen. -/
theorem ruecknahme_beispiele :
    ruecknahme 3500 false ⟨2026, 3, 15⟩ (some ⟨2028, 10, 1⟩) = .zurueckAm ⟨2029, 3, 15⟩ ∧
    ruecknahme 3500 false ⟨2026, 3, 15⟩ (some ⟨2029, 7, 1⟩) = .zurueckAm ⟨2029, 7, 1⟩ ∧
    ruecknahme 3500 false ⟨2026, 3, 15⟩ none = .zurueckAm ⟨2029, 3, 15⟩ ∧
    ruecknahme 4000 false ⟨2026, 3, 15⟩ none = .zurueckAm ⟨2029, 3, 15⟩ ∧
    ruecknahme 4500 false ⟨2026, 3, 15⟩ none = .wegstreckeZuLang ∧
    ruecknahme 3500 true ⟨2026, 3, 15⟩ none = .einArztGemeinde ∧
    einstellung ⟨2024, 2, 29⟩ none = ⟨2027, 2, 28⟩ := by
  decide

/-- Beispiele zu § 30: Behandlung an einem Ort mit Apotheke: nicht erlaubt; 3 000 m von einer Apotheke, ohne Ausnahme: nicht erlaubt; 3 000 m, aber rechtmäßig bestehende Hausapotheke: erlaubt; 8 000 m: erlaubt; Ort mit Apotheke bei Übergangsbetrieb nach § 29 Abs 4: erlaubt (auch ohne die Angabe „rechtmäßig bestehend“, weil der Übergangsbetrieb rechtmäßig ist; Lesart). -/
theorem verabreichung_beispiele :
    verabreichung true (some 0) false false = .ortMitApotheke ∧
    verabreichung false (some 3000) false false = .umkreis ∧
    verabreichung false (some 3000) true false = .erlaubt ∧
    verabreichung false (some 8000) false false = .erlaubt ∧
    verabreichung true (some 0) true true = .erlaubt ∧
    verabreichung true (some 0) false true = .erlaubt := by
  decide

end AustrianLawLean.ApothekenG.Hausapotheke
