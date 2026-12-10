import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.Grundlagen.Datum

/-!
# Begründung der eingetragenen Partnerschaft (§§ 2, 4, 5, 6, 45 EPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026. EPG § 2 (`NOR40199481`), § 4 (`NOR40192576`), § 5
(`NOR40270619`, in Kraft seit 1. August 2025; die Fassung davor `NOR40199482`), § 6 (`NOR40112707`), § 45
(`NOR40270621`). Für die Verwandtschaftsgrade: § 41 ABGB (`NOR12017731`). Eine zum 1. Jänner 2027 oder später
kundgemachte Fassung dieser Paragraphen gibt es im RIS nicht (abgefragt mit `ris.py gesetz` und `--datum 2028-01-01`:
dieselben Dokumentnummern).

Zitate:
* **§ 2 EPG:** „Eine eingetragene Partnerschaft können nur zwei Personen begründen (eingetragene Partner).
  Sie verbinden sich damit zu einer Lebensgemeinschaft auf Dauer mit gegenseitigen Rechten und Pflichten.“
* **§ 4 EPG:** „Eine eingetragene Partnerschaft kann begründen, wer volljährig und entscheidungsfähig ist.“
* **§ 5 Abs 1 EPG (geltend):** „Eine eingetragene Partnerschaft darf nicht begründet werden 1. mit einer Person,
  die bereits verheiratet ist oder mit einer anderen Person eine noch aufrechte eingetragene Partnerschaft
  begründet hat; 2. zwischen Verwandten in gerader Linie, zwischen Verwandten bis zum vierten Grad der
  Seitenlinie sowie zwischen einem Adoptivkind und seinen Nachkommen sowie Verwandten bis zum vierten Grad der
  Seitenlinie einerseits und dem Adoptivelternteil andererseits, solange das durch die Adoption begründete
  Rechtsverhältnis besteht.“
* **§ 5 Abs 1 EPG (Fassung bis 31. Juli 2025):** „Eine eingetragene Partnerschaft darf nicht begründet werden
  […] 2. mit einer Person, die bereits verheiratet ist oder mit einer anderen Person eine noch aufrechte
  eingetragene Partnerschaft begründet hat; 3. zwischen Verwandten in gerader Linie und zwischen voll- oder
  halbbürtigen Geschwistern sowie zwischen einem an Kindesstatt angenommenen Kind und seinen Abkömmlingen
  einerseits und dem Annehmenden andererseits, solange das durch die Annahme begründete Rechtsverhältnis
  besteht.“
* **§ 6 Abs 1 EPG:** „Eine eingetragene Partnerschaft kann nur unter persönlicher und gleichzeitiger
  Anwesenheit beider Partner vor der im Personenstandsgesetz, BGBl. Nr. 162/1987, als sachlich zuständig
  bezeichneten Behörde begründet werden.“
* **§ 6 Abs 2 EPG:** „Die gemäß Abs. 1 zuständige Behörde protokolliert die Erklärungen der beiden Partner,
  eine eingetragene Partnerschaft begründen zu wollen, wodurch die eingetragene Partnerschaft zustande kommt.
  Die Behörde lässt das Protokoll von beiden unterschreiben.“
* **§ 6 Abs 3 EPG:** „Die eingetragene Partnerschaft kann nicht unter einer Bedingung oder Zeitbestimmung
  begründet werden.“
* **§ 45 Abs 5 EPG:** „Für das Inkrafttreten des Ehe- und Partnerschaftsrechts-Änderungsgesetzes 2025 (EPaRÄG
  2025), BGBl. I Nr. 46/2025, gilt Folgendes: 1. § 5 Abs. 1 und § 19 Abs. 3 treten mit 1. August 2025 in Kraft.
  2. § 5 Abs 1 in der Fassung vor dem EPaRÄG 2025 ist anzuwenden, wenn die eingetragene Partnerschaft vor
  Inkrafttreten des EPaRÄG 2025 begründet wurde.“
* **§ 41 ABGB:** „Die Grade der Verwandtschaft zwischen zwey Personen sind nach der Zahl der Zeugungen,
  mittelst welcher in der geraden Linie eine derselben von der andern, und in der Seitenlinie beyde von ihrem
  nächsten gemeinschaftlichen Stamme abhängen, zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EPG §4"`, `"EPG §5"` (beim Gericht `Justiz`): keine Treffer. Rechtsprechung zur
Begründung der eingetragenen Partnerschaft ist im RIS nicht verzeichnet.

## Befunde

* **Dieselbe Fähigkeit wie bei der Ehe (`partnerschaftsfaehig_iff`):** § 4 EPG und § 1 EheG lauten gleich;
  wer 18 und entscheidungsfähig ist, kann beides, wer minderjährig ist, keines (`minderjaehrig_nie_zulaessig`).
* **Seit 1. August 2025 weiter verboten (`vetter_nach_fassung`, `neue_fassung_verbietet_mehr`):** Die Fassung
  bis 31. Juli 2025 verbot Verwandte in gerader Linie und Geschwister (zweiter Grad der Seitenlinie), die
  geltende Fassung Verwandte bis zum vierten Grad der Seitenlinie (Cousins und Cousinen stehen im vierten Grad)
  und bezieht Verwandte des Adoptivkindes bis zum vierten Grad der Seitenlinie in das Adoptionsverbot ein. Was
  die alte Fassung verbot, verbietet die neue auch; umgekehrt nicht.
* **Welche Fassung gilt (`fassung_nach_begruendung`):** Wurde die Partnerschaft vor dem 1. August 2025
  begründet, ist nach § 45 Abs 5 Z 2 die alte Fassung des § 5 Abs 1 anzuwenden; sonst die geltende.
* **Alle Voraussetzungen zusammen (`zulaessig_iff`):** Die Begründung ist nur zulässig, wenn zwei Personen
  beteiligt sind, beide partnerschaftsfähig sind, kein Begründungshindernis besteht und die Form eingehalten
  wird; jeder Mangel liefert ein eigenes Ergebnis.

**Annahmen:** (1) Das Alter ist in vollendeten Jahren gegeben. (2) Der Grad der Seitenlinie ist nach § 41 ABGB
gezählt und gegeben (Geschwister: zweiter Grad, Onkel und Nichte: dritter Grad, Cousins: vierter Grad).
(3) Ob eine Adoption noch besteht (§ 5 Abs 1 Z 2 letzter Satzteil), steht in `Adoption`: ein beendetes
Adoptionsverhältnis gilt als `Adoption.keine`. (4) „Verwandten bis zum vierten Grad der Seitenlinie“ im Adoptionssatz
liest das Modell als Verwandte **des Adoptivkindes** (**Lesart**; der Wortlaut sagt nicht, wessen Verwandte gemeint
sind, Rechtsprechung dazu wurde nicht gefunden).

## Spannungen

### Der Verweis in § 5 Abs 2 auf „Abs. 1 Z 2“ wurde 2025 nicht nachgezogen
**Art:** Materialien

**Wortlaut:** § 5 Abs 2 EPG, unverändert vor und nach dem 1. August 2025 (`NOR40199482`, `NOR40270619`): „Das
Verbot des Abs. 1 Z 2 steht einer Wiederholung der Begründung der eingetragenen Partnerschaft nicht entgegen, wenn
die eingetragenen Partner Zweifel an der Gültigkeit oder dem Fortbestand ihrer eingetragenen Partnerschaft
hegen.“ Abs 1 Z 2 ist bis 31. Juli 2025 das Verbot der Doppelbindung, seither das Verwandtschaftsverbot. Das
EPaRÄG 2025 (BGBl. I Nr. 46/2025, Art 2 Z 1) ändert nur Abs 1: „§ 5 Abs. 1 lautet: …“.

**Materialien:** ErläutRV 97 BlgNR XXVIII. GP, zu § 5 Abs 1 EPG (nicht bindend): „Die vorgeschlagene Z 1
entspricht unverändert der geltenden Z 2.“ Zu § 5 Abs 2 sagen die Erläuterungen nichts.

**Modell:** Abs 2 ist nicht modelliert (siehe unten). Nach der Normgeschichte meinte der Verweis das Verbot der
Doppelbindung, das seit 1. August 2025 in Z 1 steht; nach dem Wortlaut verweist er jetzt auf das
Verwandtschaftsverbot. Rechtsprechung dazu gibt es im RIS nicht (Justiz, VwGH, VfGH). Issue #167, teilweise.

## Nicht modelliert

* Die Wiederholung der Begründung bei Zweifeln an Gültigkeit oder Fortbestand (§ 5 Abs 2): Der Absatz
  verweist auf „Abs. 1 Z 2“, das ist in der geltenden Fassung das Verwandtschaftsverbot, in der Fassung bis
  31. Juli 2025 das Verbot der Doppelbindung; wie der Absatz zu lesen ist, ist eine offene Auslegungsfrage
  (Normgeschichte und Materialien unter „Spannungen“, Issue #167).
* Was „Lebensgemeinschaft auf Dauer“ ist (§ 2 Satz 2), die Zuständigkeit der Behörde nach dem
  Personenstandsgesetz, die Beurkundung im Einzelnen, das Verfahren; das Versprechen, eine Partnerschaft zu
  begründen, ist nicht einklagbar (§ 3, nicht modelliert).
* Die Folgen eines Mangels (Nichtigkeit): siehe `EPG.Nichtigkeit`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EPG.Begruendung

open Grundlagen

/-! ## Partnerschaftsfähigkeit (§ 4) -/

/-- § 4 EPG: Partnerschaftsfähig ist, wer volljährig (§ 21 Abs 2 ABGB) und entscheidungsfähig ist. -/
def partnerschaftsfaehig (alter : Nat) (entscheidungsfaehig : Bool) : Bool :=
  EheG.Ehefaehigkeit.ehefaehig alter entscheidungsfaehig

/-- Befund: Partnerschaftsfähig ist genau, wer mindestens 18 ist und entscheidungsfähig
    (ausgewiesen: gleicht `EheG.Ehefaehigkeit.ehefaehig_iff`, § 4 EPG und § 1 EheG lauten gleich). -/
theorem partnerschaftsfaehig_iff (alter : Nat) (e : Bool) :
    partnerschaftsfaehig alter e = true ↔ 18 ≤ alter ∧ e = true :=
  EheG.Ehefaehigkeit.ehefaehig_iff alter e

/-! ## Begründungshindernisse (§ 5 Abs 1) -/

/-- Welche Fassung des § 5 Abs 1 EPG anzuwenden ist (§ 45 Abs 5). -/
inductive Fassung where
  /-- Fassung bis 31. Juli 2025 (`NOR40199482`): Z 2 Doppelbindung, Z 3 gerade Linie und Geschwister,
      Adoption nur zwischen Adoptivkind samt Abkömmlingen und Annehmendem. -/
  | bisJuli2025
  /-- Fassung seit 1. August 2025 (`NOR40270619`): Z 1 Doppelbindung, Z 2 gerade Linie, Seitenlinie bis zum
      vierten Grad, Adoption einschließlich Seitenlinie des Adoptivkindes. -/
  | seitAugust2025
  deriving DecidableEq, Repr

/-- § 45 Abs 5 Z 1 und 2 EPG: Wurde die Partnerschaft vor dem 1. August 2025 begründet, gilt für § 5 Abs 1
    die alte Fassung, sonst die geltende. -/
def fassungNachBegruendung (begruendet : Datum) : Fassung :=
  if Datum.lt begruendet ⟨2025, 8, 1⟩ then .bisJuli2025 else .seitAugust2025

/-- Verwandtschaft zweier Personen (Linie und Grad nach § 41 ABGB). -/
inductive Verwandtschaft where
  /-- Nicht verwandt (auch Verschwägerte sind im Modell `keine`). -/
  | keine
  /-- Verwandte in gerader Linie. -/
  | geradeLinie
  /-- Verwandte der Seitenlinie im angegebenen Grad (Geschwister 2, Cousins 4). -/
  | seitenlinie (grad : Nat)
  deriving DecidableEq, Repr

/-- Adoptionsverhältnis zwischen den beiden Personen, solange das durch die Adoption begründete
    Rechtsverhältnis besteht (§ 5 Abs 1). Ein beendetes Verhältnis ist `keine`. -/
inductive Adoption where
  /-- Keine Adoption zwischen ihnen (oder beendet). -/
  | keine
  /-- Das Adoptivkind oder dessen Nachkomme einerseits, der Adoptivelternteil andererseits. -/
  | kindOderNachkomme
  /-- Ein Verwandter des Adoptivkindes bis zum vierten Grad der Seitenlinie einerseits, der
      Adoptivelternteil andererseits (erst seit 1. August 2025 verboten). -/
  | seitenverwandterBis4
  deriving DecidableEq, Repr

/-- Das Begründungshindernis nach § 5 Abs 1 EPG, das im Einzelfall vorliegt. -/
inductive Hindernis where
  /-- Keines. -/
  | keines
  /-- Einer ist bereits verheiratet oder mit einer anderen Person in aufrechter eingetragener
      Partnerschaft. -/
  | doppelbindung
  /-- Verwandtschaft, die die Fassung verbietet. -/
  | verwandtschaft
  /-- Adoptionsverhältnis, das die Fassung verbietet. -/
  | adoption
  deriving DecidableEq, Repr

/-- § 5 Abs 1 EPG in der Fassung `f`. `doppelbindung`: einer der beiden ist bereits verheiratet oder hat
    mit einer anderen Person eine noch aufrechte eingetragene Partnerschaft begründet. Die Prüfreihenfolge
    (Doppelbindung, Verwandtschaft, Adoption) ist eine Festlegung des Modells; das Gesetz ordnet sie nicht
    an. -/
def hindernis (f : Fassung) (doppelbindung : Bool) (v : Verwandtschaft) (a : Adoption) : Hindernis :=
  if doppelbindung then .doppelbindung
  else if (match f, v with
      | _, .geradeLinie => true
      | .bisJuli2025, .seitenlinie g => g == 2
      | .seitAugust2025, .seitenlinie g => decide (g ≤ 4)
      | _, .keine => false) then .verwandtschaft
  else if (match f, a with
      | _, .kindOderNachkomme => true
      | .seitAugust2025, .seitenverwandterBis4 => true
      | _, _ => false) then .adoption
  else .keines

/-- Befund (Vergleich der Fassungen): Wer nur in der Seitenlinie im vierten Grad verwandt ist (Cousin und
    Cousine), durfte nach der Fassung bis 31. Juli 2025 eine Partnerschaft begründen, seit 1. August 2025
    nicht mehr; Geschwister durften nie. -/
theorem vetter_nach_fassung :
    hindernis .bisJuli2025 false (.seitenlinie 4) .keine = .keines ∧
    hindernis .seitAugust2025 false (.seitenlinie 4) .keine = .verwandtschaft ∧
    hindernis .bisJuli2025 false (.seitenlinie 2) .keine = .verwandtschaft ∧
    hindernis .seitAugust2025 false (.seitenlinie 2) .keine = .verwandtschaft := by
  decide

/-- Befund: Die neue Fassung verbietet alles, was die alte verbot: Liegt nach der Fassung bis 31. Juli 2025
    ein Hindernis vor, liegt auch nach der geltenden Fassung eines vor (nicht umgekehrt, siehe
    `vetter_nach_fassung`). -/
theorem neue_fassung_verbietet_mehr (d : Bool) (v : Verwandtschaft) (a : Adoption)
    (h : hindernis .bisJuli2025 d v a ≠ .keines) : hindernis .seitAugust2025 d v a ≠ .keines := by
  unfold hindernis at *
  cases d
  · cases v with
    | keine => cases a <;> simp_all
    | geradeLinie => simp_all
    | seitenlinie g =>
      cases a <;> simp_all <;>
        (by_cases h2 : g = 2 <;> by_cases h4 : g ≤ 4 <;> simp_all <;> first | omega | (split <;> simp))
  · simp_all

/-- Beispiele: Jedes Ergebnis kommt vor; Adoptiveltern und Seitenverwandter des Adoptivkindes. -/
example :
    hindernis .seitAugust2025 false .keine .keine = .keines ∧
    hindernis .seitAugust2025 true .keine .keine = .doppelbindung ∧
    hindernis .seitAugust2025 false .geradeLinie .keine = .verwandtschaft ∧
    hindernis .seitAugust2025 false .keine .kindOderNachkomme = .adoption ∧
    hindernis .bisJuli2025 false .keine .seitenverwandterBis4 = .keines ∧
    hindernis .seitAugust2025 false .keine .seitenverwandterBis4 = .adoption := by
  decide

/-- Beispiele zur Fassung nach dem Tag der Begründung: am 31. Juli 2025 begründet gilt die alte Fassung,
    am 1. August 2025 die geltende. -/
theorem fassung_nach_begruendung :
    fassungNachBegruendung ⟨2025, 7, 31⟩ = .bisJuli2025 ∧
    fassungNachBegruendung ⟨2025, 8, 1⟩ = .seitAugust2025 ∧
    fassungNachBegruendung ⟨2027, 3, 12⟩ = .seitAugust2025 := by
  decide

/-! ## Form (§ 6) und Gesamtprüfung -/

/-- Die Form der Begründung nach § 6 EPG. -/
structure Form where
  /-- Beide Partner sind persönlich und gleichzeitig anwesend (Abs 1). -/
  anwesendBeide : Bool
  /-- Vor der im Personenstandsgesetz als sachlich zuständig bezeichneten Behörde (Abs 1). -/
  zustaendigeBehoerde : Bool
  /-- Die Behörde hat die Erklärungen protokolliert und beide haben das Protokoll unterschrieben
      (Abs 2). -/
  protokolliertUndUnterschrieben : Bool
  /-- Die Partnerschaft soll unter einer Bedingung oder Zeitbestimmung begründet werden (Abs 3). -/
  bedingungOderZeit : Bool
  deriving DecidableEq, Repr

/-- Die Form genügt § 6 Abs 1 bis 3. -/
def formGewahrt (f : Form) : Bool :=
  f.anwesendBeide && f.zustaendigeBehoerde && f.protokolliertUndUnterschrieben && !f.bedingungOderZeit

/-- Eine beteiligte Person. -/
structure Person where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat
  /-- Entscheidungsfähig (Wertung, Parameter). -/
  entscheidungsfaehig : Bool
  /-- Bereits verheiratet oder mit einer anderen Person in aufrechter eingetragener Partnerschaft
      (§ 5 Abs 1 Z 1 geltend, Z 2 früher). -/
  doppelbindung : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung, ob die Begründung zulässig ist. „Unzulässig“ heißt nur, dass das Gesetz die
    Begründung nicht zulässt; ob eine trotzdem begründete Partnerschaft nichtig ist, regelt § 19
    (`EPG.Nichtigkeit`). -/
inductive Pruefung where
  /-- Alle Voraussetzungen der §§ 2, 4, 5 und 6 liegen vor. -/
  | zulaessig
  /-- Es sind nicht genau zwei Personen (§ 2). -/
  | nichtZweiPersonen
  /-- Mindestens einer ist nicht partnerschaftsfähig (§ 4). -/
  | nichtPartnerschaftsfaehig
  /-- Ein Begründungshindernis nach § 5 Abs 1. -/
  | hindernis (h : Hindernis)
  /-- Die Form ist nicht gewahrt (§ 6). -/
  | formfehler
  deriving DecidableEq, Repr

/-- Prüfung der Begründung nach §§ 2, 4, 5 Abs 1 und 6 EPG. `beteiligte`: Zahl der Personen, die die
    Partnerschaft begründen wollen (§ 2); `a`, `b`: die beiden Personen; `v`, `ad`: ihre Verwandtschaft und
    ein Adoptionsverhältnis; `f`: die Fassung des § 5 Abs 1 (§ 45 Abs 5, siehe `fassungNachBegruendung`);
    `form`: die Form. Die Prüfreihenfolge ist eine Festlegung des Modells. -/
def pruefe (beteiligte : Nat) (a b : Person) (f : Fassung) (v : Verwandtschaft) (ad : Adoption)
    (form : Form) : Pruefung :=
  if beteiligte ≠ 2 then .nichtZweiPersonen
  else if !(partnerschaftsfaehig a.alter a.entscheidungsfaehig &&
            partnerschaftsfaehig b.alter b.entscheidungsfaehig) then .nichtPartnerschaftsfaehig
  else if hindernis f (a.doppelbindung || b.doppelbindung) v ad ≠ .keines then
    .hindernis (hindernis f (a.doppelbindung || b.doppelbindung) v ad)
  else if !formGewahrt form then .formfehler
  else .zulaessig

/-- Befund: Die Begründung ist genau dann zulässig, wenn zwei Personen beteiligt sind, beide
    partnerschaftsfähig sind, kein Begründungshindernis vorliegt und die Form gewahrt ist. -/
theorem zulaessig_iff (n : Nat) (a b : Person) (f : Fassung) (v : Verwandtschaft) (ad : Adoption)
    (form : Form) :
    pruefe n a b f v ad form = .zulaessig ↔
      (n = 2 ∧ partnerschaftsfaehig a.alter a.entscheidungsfaehig = true ∧
        partnerschaftsfaehig b.alter b.entscheidungsfaehig = true ∧
        hindernis f (a.doppelbindung || b.doppelbindung) v ad = .keines ∧ formGewahrt form = true) := by
  unfold pruefe
  by_cases h1 : n = 2
  · simp only [h1, ne_eq, not_true_eq_false, ite_false]
    cases ha : partnerschaftsfaehig a.alter a.entscheidungsfaehig <;>
    cases hb : partnerschaftsfaehig b.alter b.entscheidungsfaehig <;>
    cases hh : hindernis f (a.doppelbindung || b.doppelbindung) v ad <;>
    cases hf : formGewahrt form <;> simp
  · simp [h1]

/-- Befund: Wer minderjährig ist, kann nie eine eingetragene Partnerschaft zulässig begründen, auch nicht
    mit gerichtlicher Genehmigung: das Gesetz kennt keine Ausnahme von § 4. -/
theorem minderjaehrig_nie_zulaessig (n : Nat) (a b : Person) (f : Fassung) (v : Verwandtschaft)
    (ad : Adoption) (form : Form) (h : a.alter < 18) : pruefe n a b f v ad form ≠ .zulaessig := by
  intro hz
  have := (zulaessig_iff n a b f v ad form).1 hz
  have h2 := (partnerschaftsfaehig_iff a.alter a.entscheidungsfaehig).1 this.2.1
  omega

/-- Beispiele zur Nicht-Leerheit: jeder Ausgang kommt vor. -/
example :
    let p : Person := ⟨30, true, false⟩
    let form : Form := ⟨true, true, true, false⟩
    pruefe 2 p p .seitAugust2025 .keine .keine form = .zulaessig ∧
    pruefe 3 p p .seitAugust2025 .keine .keine form = .nichtZweiPersonen ∧
    pruefe 2 ⟨17, true, false⟩ p .seitAugust2025 .keine .keine form = .nichtPartnerschaftsfaehig ∧
    pruefe 2 ⟨30, false, false⟩ p .seitAugust2025 .keine .keine form = .nichtPartnerschaftsfaehig ∧
    pruefe 2 p ⟨30, true, true⟩ .seitAugust2025 .keine .keine form = .hindernis .doppelbindung ∧
    pruefe 2 p p .seitAugust2025 (.seitenlinie 3) .keine form = .hindernis .verwandtschaft ∧
    pruefe 2 p p .seitAugust2025 .keine .kindOderNachkomme form = .hindernis .adoption ∧
    pruefe 2 p p .seitAugust2025 .keine .keine ⟨true, true, true, true⟩ = .formfehler ∧
    pruefe 2 p p .seitAugust2025 .keine .keine ⟨true, false, true, false⟩ = .formfehler := by
  decide

end AustrianLawLean.EPG.Begruendung
