import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Familienbeihilfe nach dem Kalender: Altersstufen und Altersgrenzen im Monat (§§ 8 Abs 2, 10 Abs 2 FLAG 1967)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (§ 8 ist am 1. Jänner 2027 unverändert: Abfrage mit
Stichtag 1. Jänner 2027 liefert dieselbe Dokumentnummer), CC BY 4.0. FLAG 1967 § 2 (`NOR40280887`), § 5
(`NOR40269644`), § 8 (`NOR40269646`), § 10 (`NOR40169865`).

`FLAG.Familienbeihilfe` rechnet mit vollendeten Lebensjahren als ganzer Zahl. Das Gesetz knüpft aber an
Kalendermonate an: Die höhere Altersstufe gilt „ab Beginn des Kalendermonats, in dem“ das Kind das Lebensjahr
vollendet, und der Anspruch beginnt und erlischt monatsweise. Dieses Modul rechnet beides aus dem
Geburtsdatum (`Grundlagen.Datum.geburtstag`, § 902 Abs 2 ABGB, mit der Schalttag-Regel).

Zitate:
* **§ 8 Abs 2 FLAG** (`NOR40269646`): „Die Familienbeihilfe beträgt monatlich ab 1. Jänner 2026 a) 138,4 € für jedes Kind ab
  Beginn des Kalendermonats der Geburt, b) 148 € für jedes Kind ab Beginn des Kalendermonats, in dem es das
  3. Lebensjahr vollendet, c) 171,8 € für jedes Kind ab Beginn des Kalendermonats, in dem es das 10. Lebensjahr
  vollendet, d) 200,4 € für jedes Kind ab Beginn des Kalendermonats, in dem es das 19. Lebensjahr vollendet.“
* **§ 10 Abs 2 FLAG** (`NOR40169865`): „Die Familienbeihilfe wird vom Beginn des Monats gewährt, in dem die Voraussetzungen für
  den Anspruch erfüllt werden. Der Anspruch auf Familienbeihilfe erlischt mit Ablauf des Monats, in dem eine
  Anspruchsvoraussetzung wegfällt oder ein Ausschließungsgrund hinzukommt.“
* **§ 5 Abs 1 Satz 2 FLAG** (`NOR40269644`, Auszug): „Übersteigt das zu versteuernde Einkommen (§ 33 Abs. 1 EStG 1988) eines
  Kindes in einem Kalenderjahr, das nach dem Kalenderjahr liegt, in dem das Kind das 19. Lebensjahr vollendet hat,
  den Betrag von 17 212 €, so verringert sich die Familienbeihilfe“.
* **§ 2 Abs 1 lit b FLAG** (`NOR40280887`, Auszug): „für volljährige Kinder, die das 24. Lebensjahr noch nicht vollendet haben
  und die für einen Beruf ausgebildet […] werden“; lit h (Auszug): „für volljährige Kinder, die erheblich
  behindert sind (§ 8 Abs. 5), das 25 Lebensjahr noch nicht vollendet haben“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (12. 12. 2026): `ris.py judikatur "FamLAG 1967 §10 Abs2" --gericht Vwgh` (37 Treffer, 20 gelesen),
`ris.py judikatur "FamLAG 1967 §2" --suchworte "Geburtstag" --gericht Vwgh` (ein Treffer: 2601/77).

* **VwGH Ra 2023/16/0125, 28. 8. 2025** (`ECLI:AT:VWGH:2025:RA2023160125.L01`), Rechtssatz: „Werden somit die
  Voraussetzungen für den Anspruch auf Familienbeihilfe nicht bereits mit Beginn eines Monats, sondern erst im
  Laufe dieses Monats erfüllt, entsteht der Anspruch dennoch bereits mit Beginn dieses Monats. Fallen - im
  umgekehrten Fall - die Voraussetzungen für den Anspruch auf Familienbeihilfe nicht erst mit Ende eines Monats,
  sondern schon im Laufe dieses Monats weg, erlischt der Anspruch dennoch erst mit Ablauf dieses Monats.“
  Darauf beruht `altersgrenzeImMonat`: Der Monat, in dem die Altersgrenze erreicht wird, zählt noch ganz.
* **VwGH Ra 2018/16/0003, 26. 4. 2018** (`ECLI:AT:VWGH:2018:RA2018160003.L01`), Rechtssatz: „Der gesetzlich
  festgelegte Anspruchszeitraum ist der Monat. Das Bestehen des Familienbeihilfenanspruchs für ein Kind kann
  somit von Monat zu Monat anders zu beurteilen sein“. Deshalb rechnet das Modell mit Monaten
  (`monatsnummer`), nicht mit Tagen.
* **VwGH 2601/77, 29. 9. 1978** (`ECLI:AT:VWGH:1978:1977002601.X01`, Normen unter anderem FamLAG 1967 § 2,
  § 5 Abs 1, § 10 Abs 2), Rechtssatz: „Ein Lebensjahr wird am Geburtstag vollendet, sodaß der an die Vollendung
  des Geburtsjahres anknüpfende Rechtsverlust erst mit Ende dieses Tages (24 Uhr) eintritt“. Das ist die Lesart
  `Vollendung.amGeburtstag`. Der Rechtssatz sagt nichts über die Altersstufen des § 8 Abs 2; sie nach ihm zu
  rechnen, ist eine **Anwendung**.
* **VwGH 95/08/0240, 19. 3. 1996** (`ECLI:AT:VWGH:1996:1995080240.X02`, zu Karenzurlaubserweiterungsgesetz und
  AlVG; Wortlaut in `Grundlagen.Lebensalter`): „Demnach ist das zweite Lebensjahr des Kindes mit Ablauf des dem
  zweiten Geburtstag VORANGEHENDEN Tages vollendet.“ Für ein am Ersten eines Monats geborenes Kind ist dieser
  Vortag der letzte Tag des Vormonats. Der Rechtssatz nennt 2601/77 ausdrücklich als abweichend („anders E
  29.9.1978, 2601/1977, VwSlg 5301 F/1978, ergangen zu § 5 Abs 1 FamLAG“). Seine Wendung, die Frist ende
  „um 0,00 Uhr des nach § 902 Abs 2 ABGB errechneten letzten Tages“, betrifft das Ende der Frist des § 31 AlVG,
  nicht die Zuordnung der Vollendung zu einem Monat.

## Lesarten

**Zuordnung der Vollendung zu einem Monat.** Bei Geburt am Ersten eines Monats gehen die beiden Entscheidungen beim
Monat auseinander: Nach 2601/77 (zum FamLAG) wird das Lebensjahr am Geburtstag vollendet, also im Monat des
Geburtstags; nach dem Wortlaut von 95/08/0240 (zum AlVG) „mit Ablauf des dem […] Geburtstag VORANGEHENDEN Tages“,
also mit dem Ende des letzten Tags des Vormonats. Eine Entscheidung, die die Frage für § 8 Abs 2 oder § 10 Abs 2
FLAG und am Monatsersten geborene Kinder beantwortet, wurde nicht gefunden (RIS-Abfragen oben; eine Websuche nach
den Durchführungsrichtlinien zum FLAG ergab keinen Text). Das Modell rechnet nach `Vollendung.amGeburtstag` (Monat
des Geburtstags), weil 2601/77 zum FamLAG ergangen ist; die Übertragung auf die Altersstufen und Altersgrenzen ist
eine **Anwendung**. Die Gegenlesart `Vollendung.mitAblaufVortag` ordnet die Vollendung dem Monat des Vortags zu
(Übertragung des Wortlauts von 95/08/0240 auf das FLAG, eine **Analogie**). Sie passt zur Konvention des
Repositories in `Grundlagen.Lebensalter`: Dort hat ein am 1. September geborenes Kind das Lebensjahr „bis zum
31. August“ vollendet (`vollendetBisAblauf`); überträgt man das auf Kalendermonate, fällt die Vollendung bei Geburt
am Ersten in den Vormonat. Dieses Modul weicht für das FLAG davon ab und rechnet beide Lesarten (siehe
`## Spannungen`). `lesarten_genau_am_ersten` zeigt für jedes gültige Geburtsdatum: Beide Lesarten
ergeben denselben Monat, außer bei Geburt am Ersten eines Monats, dann liegt der Monat nach `mitAblaufVortag`
genau einen Monat früher (`lesarten_erster_maerz`). Bei Geburt am 1. Jänner verschiebt die Gegenlesart auch das
Kalenderjahr, in dem das 19. Lebensjahr vollendet wird, und damit das erste Jahr der Kürzung nach § 5 Abs 1 um
ein ganzes Jahr (`kuerzungsjahr_erster_jaenner`).

## Spannungen

### Ein am Ersten geborenes Kind vollendet das Lebensjahr nach der einen Entscheidung im Monat des Geburtstags, nach der anderen im Vormonat
**Art:** Gerichte

**Wortlaut:** § 8 Abs 2 FLAG (`NOR40269646`): „ab Beginn des Kalendermonats, in dem es das 3. Lebensjahr vollendet“;
§ 10 Abs 2 FLAG (`NOR40169865`): „Der Anspruch auf Familienbeihilfe erlischt mit Ablauf des Monats, in dem eine
Anspruchsvoraussetzung wegfällt“.

**Rechtsprechung:** VwGH 2601/77, 29. 9. 1978 (`ECLI:AT:VWGH:1978:1977002601.X01`, zum FamLAG): „Ein Lebensjahr wird
am Geburtstag vollendet, sodaß der an die Vollendung des Geburtsjahres anknüpfende Rechtsverlust erst mit Ende
dieses Tages (24 Uhr) eintritt“. VwGH 95/08/0240, 19. 3. 1996 (`ECLI:AT:VWGH:1996:1995080240.X02`, zu AlVG und
Karenzurlaubserweiterungsgesetz): „Demnach ist das zweite Lebensjahr des Kindes mit Ablauf des dem zweiten
Geburtstag VORANGEHENDEN Tages vollendet.“, mit dem Zusatz „anders E 29.9.1978, 2601/1977, VwSlg 5301 F/1978,
ergangen zu § 5 Abs 1 FamLAG“.

**Modell:** Das Modell folgt für das FLAG 2601/77 (`Vollendung.amGeburtstag`) und rechnet die Gegenlesart
`Vollendung.mitAblaufVortag` mit. Der Unterschied: `lesarten_genau_am_ersten` (genau bei Geburt am Ersten eines
Monats, dann ein Monat), `lesarten_erster_maerz` (Stufe ab 3 und Altersgrenze 24 bei Geburt am 1. März) und
`kuerzungsjahr_erster_jaenner` (erstes Jahr der Kürzung nach § 5 Abs 1 bei Geburt am 1. Jänner).

## Befunde

* **Die Altersstufe wechselt genau im Monat der Vollendung (`stufenwechsel`):** Für jedes gültige Geburtsdatum
  und beide Lesarten gilt im Monat, in dem das Kind das 3., 10. oder 19. Lebensjahr vollendet, schon der höhere
  Betrag (148 €, 171,80 €, 200,40 €), im Monat davor noch der niedrigere. Ein Kind, das am 31. eines Monats
  Geburtstag hat, bekommt den höheren Betrag also für den ganzen Monat, obwohl es erst am letzten Tag älter wird.
* **Übereinstimmung mit dem Modell nach ganzen Jahren (`grundbetrag_wie_lebensalter_am_monatsende`):** Nach der
  Lesart `amGeburtstag` ist der Betrag eines Monats genau `grundbetragCent` des Lebensalters am letzten Tag dieses
  Monats, für jedes gültige Geburtsdatum und jeden Monat ab dem Geburtsmonat. Das Lebensalter am Monatsersten
  reicht dafür nicht (`erster_des_monats_reicht_nicht`).
* **Die zwei Lesarten der Vollendung trennen genau die am Ersten Geborenen (`lesarten_genau_am_ersten`):** siehe
  „Lesarten“. Für das Kalenderjahr der Vollendung (§ 5 Abs 1) trennen sie genau die am 1. Jänner Geborenen
  (`vollendungsjahr_formel`). Für ein am 29. Februar geborenes Kind fallen die Lesarten zusammen: Sein Geburtstag ist in
  Nicht-Schaltjahren der 28. Februar (§ 902 Abs 2 ABGB), nie ein Monatserster (`neunundzwanzigster_februar`).
* **Letzter Monat der Altersgrenze (`altersgrenze_letzter_monat`, `altersgrenze_monate`):** Die Altersgrenze von
  24 Jahren (§ 2 Abs 1 lit b) lässt den Anspruch bis einschließlich des Monats der Vollendung zu, nicht länger.
  Vom Geburtsmonat bis dahin sind es nach `amGeburtstag` für jedes Kind 289 Kalendermonate; nach
  `mitAblaufVortag` für ein am Ersten geborenes Kind 288. Das ist nur die Altersgrenze; die übrigen
  Voraussetzungen (Berufsausbildung, Studienzeit, Leistungsnachweis) stehen in `FLAG.Familienbeihilfe.anspruch`.
* **Der Stichtag der Altersgrenzen von `FLAG.Familienbeihilfe.anspruch` (`anspruchImMonat_wie_lebensalter_vormonatsende`,
  Issue #886):** `anspruchImMonat` rechnet den Anspruch im Monat aus dem Geburtsdatum. Nach der Lesart `amGeburtstag` ist das
  genau `anspruch` mit dem Lebensalter am letzten Tag des Vormonats als `Kind.alter`; nach `mitAblaufVortag` mit dem am
  Monatsersten (`anspruchImMonat_wie_lebensalter_monatserster`). Für Geburtstage am 2. bis 31. eines Monats sind beide
  Stichtage dasselbe Alter, bei Geburt am Monatsersten nicht (`anspruchImMonat_erster_maerz`).

## Nicht modelliert

* Die Erhöhung für August (§ 8 Abs 8): Ob „das 16. Lebensjahr noch nicht vollendet hat“ auf das ganze
  Kalenderjahr oder auf den August zu beziehen ist, sagt der Wortlaut nicht; keine Rechtsprechung dazu gesucht.
* Beginn und Ende des Anspruchs aus anderen Gründen als dem Alter (Beginn und Ende einer Berufsausbildung,
  Haushaltszugehörigkeit, Ausschließungsgründe); § 10 Abs 2 gilt für sie ebenso, das Modul rechnet nur die
  Altersgrenzen.
* Die Rechnung der Kürzung nach § 5 Abs 1 (dort ist § 10 Abs 2 ausdrücklich nicht anzuwenden; siehe
  `FLAG.Familienbeihilfe.jahresbeihilfeNachKuerzungCent`); dieses Modul rechnet nur, ab welchem Kalenderjahr sie
  greift (`nachJahrDerVollendung`).
* Monate vor dem Jahr 1 und Geburtsdaten, die keine Kalendertage sind (`Datum.gueltig`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FLAG.Kalender

open Grundlagen Grundlagen.Datum FLAG.Familienbeihilfe

/-- Ein Kalendermonat als fortlaufende Zahl: Jahr mal 12 plus Monat (Monat 1 bis 12). Der Monat danach hat die
    Nummer plus eins, auch über den Jahreswechsel (Dezember `j * 12 + 12` = `(j + 1) * 12`, Jänner danach
    `(j + 1) * 12 + 1`). Ausgewiesen: reine Zählung. -/
def monatsnummer (jahr monat : Nat) : Nat := jahr * 12 + monat

/-- Der Kalendermonat, in den ein Tag fällt, als `monatsnummer`. -/
def monatVon (d : Datum) : Nat := monatsnummer d.jahr d.monat

/-- In welchen Kalendermonat fällt die Vollendung eines Lebensjahres? Zwei Lesarten (siehe „Lesarten“ im Kopf). -/
inductive Vollendung where
  /-- Lesart des Modells: der Monat des Geburtstags. VwGH 2601/77 (zum FamLAG): „Ein Lebensjahr wird am Geburtstag
      vollendet“ (Anwendung auf § 8 Abs 2 und § 10 Abs 2). -/
  | amGeburtstag
  /-- Gegenlesart: der Monat des Vortags. Nach VwGH 95/08/0240 (zum AlVG) ist das Lebensjahr „mit Ablauf des dem
      […] Geburtstag VORANGEHENDEN Tages“ vollendet; die Übertragung auf das FLAG ist eine Analogie, für das FLAG hat
      das kein Gericht entschieden, und 95/08/0240 nennt 2601/77 (zum FamLAG) als abweichend. -/
  | mitAblaufVortag
  deriving DecidableEq, Repr

/-- Der Tag, in dessen Lauf (oder mit dessen Ablauf) das `n`-te Lebensjahr nach der Lesart `r` vollendet ist. -/
def vollendungstag (r : Vollendung) (geb : Datum) (n : Nat) : Datum :=
  match r with
  | .amGeburtstag => geburtstag geb n
  | .mitAblaufVortag => vortag (geburtstag geb n)

/-- § 8 Abs 2, § 10 Abs 2 FLAG: der Kalendermonat, „in dem“ das Kind das `n`-te Lebensjahr vollendet, als
    `monatsnummer`. -/
def vollendungsmonat (r : Vollendung) (geb : Datum) (n : Nat) : Nat :=
  monatVon (vollendungstag r geb n)

/-- Um wie viele Monate die Lesart `r` den Vollendungsmonat gegenüber dem Monat des Geburtstags vorverlegt: nur
    nach `mitAblaufVortag` und nur bei Geburt am Ersten eines Monats um einen. -/
def vorverlegung (r : Vollendung) (geb : Datum) : Nat :=
  match r with
  | .amGeburtstag => 0
  | .mitAblaufVortag => if geb.tag = 1 then 1 else 0

/-- Hilfssatz: Der Geburtstag (§ 902 Abs 2 ABGB) fällt genau dann auf einen Monatsersten, wenn das Kind an einem
    Monatsersten geboren ist (jeder Monat hat mindestens 28 Tage). -/
theorem geburtstag_tag_eins (geb : Datum) (n : Nat) (hg : geb.gueltig = true) :
    (geburtstag geb n).tag = 1 ↔ geb.tag = 1 := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have h28 := (tageImMonat_28_31 (geb.jahr + n) geb.monat hg.1.1.1 hg.1.1.2).1
  dsimp only [geburtstag]
  omega

/-- Hilfssatz: Der Vortag eines Monatsersten liegt im Vormonat (auch über den Jahreswechsel), der Vortag jedes
    anderen Tages im selben Monat. -/
theorem monatVon_vortag (d : Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) (hj : 1 ≤ d.jahr) (ht : 1 ≤ d.tag) :
    monatVon (vortag d) = monatVon d - (if d.tag = 1 then 1 else 0) := by
  obtain ⟨j, m, t⟩ := d
  simp only at h1 h2 hj ht ⊢
  unfold vortag monatVon monatsnummer
  by_cases ht1 : t = 1
  · subst ht1
    by_cases hm : 1 < m
    · simp [hm]; omega
    · have : m = 1 := by omega
      subst this
      simp; omega
  · have : 1 < t := by omega
    simp [this, ht1]

/-- **Geschlossene Formel** für den Vollendungsmonat: Monat des Geburtstags im Jahr `Geburtsjahr + n`, nach
    `mitAblaufVortag` bei Geburt am Ersten einen Monat früher. Für jedes gültige Geburtsdatum ab dem Jahr 1. -/
theorem vollendungsmonat_formel (r : Vollendung) (geb : Datum) (n : Nat) (hg : geb.gueltig = true)
    (hj : 1 ≤ geb.jahr) :
    vollendungsmonat r geb n = monatsnummer (geb.jahr + n) geb.monat - vorverlegung r geb := by
  have ht := geburtstag_tag_eins geb n hg
  have hgv := geburtstag_gueltig geb n hg
  have hm : monatVon (geburtstag geb n) = monatsnummer (geb.jahr + n) geb.monat := rfl
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgv
  cases r with
  | amGeburtstag =>
    simp [vollendungsmonat, vollendungstag, vorverlegung, hm]
  | mitAblaufVortag =>
    simp only [vollendungsmonat, vollendungstag, vorverlegung]
    have hj' : 1 ≤ (geburtstag geb n).jahr := by simp [geburtstag]; omega
    rw [monatVon_vortag _ hgv.1.1.1 hgv.1.1.2 hj' hgv.1.2, hm]
    by_cases h1 : geb.tag = 1
    · simp [h1, ht.mpr h1]
    · have : ¬ (geburtstag geb n).tag = 1 := fun h => h1 (ht.mp h)
      simp [h1, this]

/-- **Befund (Lesarten):** Die zwei Lesarten ergeben denselben Vollendungsmonat, außer bei Geburt am Ersten
    eines Monats; dann liegt er nach `mitAblaufVortag` genau einen Monat früher. Für jedes gültige
    Geburtsdatum und jedes Lebensjahr. -/
theorem lesarten_genau_am_ersten (geb : Datum) (n : Nat) (hg : geb.gueltig = true) (hj : 1 ≤ geb.jahr) :
    (geb.tag ≠ 1 → vollendungsmonat .mitAblaufVortag geb n = vollendungsmonat .amGeburtstag geb n) ∧
    (geb.tag = 1 → vollendungsmonat .mitAblaufVortag geb n + 1 = vollendungsmonat .amGeburtstag geb n) := by
  rw [vollendungsmonat_formel _ _ _ hg hj, vollendungsmonat_formel _ _ _ hg hj]
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  simp only [vorverlegung, monatsnummer]
  constructor
  · intro h; simp [h]
  · intro h; simp only [h, ite_true]; omega

/-! ## Altersstufen (§ 8 Abs 2) -/

/-- § 8 Abs 2 FLAG: die Altersstufe, nach der sich der Betrag im Monat `k` (`monatsnummer`) richtet: 19 ab dem
    Monat, in dem das 19. Lebensjahr vollendet wird (lit d), sonst 10 (lit c), sonst 3 (lit b), sonst 0 (lit a,
    ab dem Monat der Geburt). Für Monate vor dem Geburtsmonat besteht kein Anspruch; das prüft die Funktion
    nicht. -/
def stufenalter (r : Vollendung) (geb : Datum) (k : Nat) : Nat :=
  if vollendungsmonat r geb 19 ≤ k then 19
  else if vollendungsmonat r geb 10 ≤ k then 10
  else if vollendungsmonat r geb 3 ≤ k then 3
  else 0

/-- § 8 Abs 2 FLAG: Grundbetrag für das Kind im Monat `k` in Cent, mit den Beträgen von
    `FLAG.Familienbeihilfe.grundbetragCent`. -/
def grundbetragImMonat (r : Vollendung) (geb : Datum) (k : Nat) : Nat :=
  grundbetragCent (stufenalter r geb k)

/-- **Befund:** Die Altersstufe wechselt genau im Monat der Vollendung, auf beiden Seiten: im Monat, in dem das
    3., 10. oder 19. Lebensjahr vollendet wird, gilt schon der höhere Betrag, im Monat davor noch der
    niedrigere. Für jedes gültige Geburtsdatum ab dem Jahr 1 und beide Lesarten. Ausgewiesen: Rechnung aus der
    Definition von `grundbetragImMonat` und der Formel `vollendungsmonat_formel`; der Gehalt liegt darin, dass
    der Monat vor dem Vollendungsmonat nie selbst schon eine höhere Stufe erreicht. -/
theorem stufenwechsel (r : Vollendung) (geb : Datum) (hg : geb.gueltig = true) (hj : 1 ≤ geb.jahr) :
    grundbetragImMonat r geb (vollendungsmonat r geb 3) = 14800 ∧
    grundbetragImMonat r geb (vollendungsmonat r geb 3 - 1) = 13840 ∧
    grundbetragImMonat r geb (vollendungsmonat r geb 10) = 17180 ∧
    grundbetragImMonat r geb (vollendungsmonat r geb 10 - 1) = 14800 ∧
    grundbetragImMonat r geb (vollendungsmonat r geb 19) = 20040 ∧
    grundbetragImMonat r geb (vollendungsmonat r geb 19 - 1) = 17180 := by
  have hv : vorverlegung r geb ≤ 1 := by
    cases r
    · simp [vorverlegung]
    · simp only [vorverlegung]; split <;> omega
  simp only [grundbetragImMonat, stufenalter, vollendungsmonat_formel r geb _ hg hj, monatsnummer]
  generalize vorverlegung r geb = v at hv
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (repeat' split) <;> first | rfl | omega

/-- Hilfssatz: Der Monat eines gültigen Tages liegt genau dann nicht nach dem Monat `(j, m)`, wenn der Tag nicht
    nach dem letzten Tag dieses Monats liegt. -/
theorem monatsnummer_le_iff (d : Datum) (hd : d.gueltig = true) (j m : Nat) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) :
    monatVon d ≤ monatsnummer j m ↔ Datum.le d ⟨j, m, tageImMonat j m⟩ = true := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, _⟩, h4⟩ := hd
  simp only [monatVon, monatsnummer, Datum.le, Bool.or_eq_true, decide_eq_true_eq,
    Bool.and_eq_true, beq_iff_eq]
  constructor
  · intro h
    by_cases hj : d.jahr < j
    · exact Or.inl hj
    · have hj' : d.jahr = j := by omega
      by_cases hmm : d.monat < m
      · exact Or.inr ⟨hj', Or.inl hmm⟩
      · have hmm' : d.monat = m := by omega
        refine Or.inr ⟨hj', Or.inr ⟨hmm', ?_⟩⟩
        rw [← hj', ← hmm']
        exact h4
  · intro h
    rcases h with h | ⟨h1', h | ⟨h2', _⟩⟩ <;> omega

/-- Hilfssatz: Nach `amGeburtstag` ist das `n`-te Lebensjahr im Monat `(j, m)` oder früher vollendet genau dann,
    wenn das Lebensalter am letzten Tag dieses Monats mindestens `n` ist. -/
theorem vollendet_bis_monat_iff (geb : Datum) (hg : geb.gueltig = true) (j m n : Nat) (hm1 : 1 ≤ m)
    (hm2 : m ≤ 12) (hgeb : Datum.le geb ⟨j, m, tageImMonat j m⟩ = true) :
    vollendungsmonat .amGeburtstag geb n ≤ monatsnummer j m ↔
      n ≤ lebensalter geb ⟨j, m, tageImMonat j m⟩ := by
  rw [← lebensalter_charakterisierung geb _ n hg hgeb]
  exact monatsnummer_le_iff _ (geburtstag_gueltig geb n hg) j m hm1 hm2

/-- **Befund:** Nach der Lesart `amGeburtstag` ist der Betrag eines Monats genau der Betrag nach ganzen
    Lebensjahren (`grundbetragCent`) für das Lebensalter am letzten Tag dieses Monats; für jedes gültige
    Geburtsdatum und jeden Monat, dessen letzter Tag nicht vor der Geburt liegt. -/
theorem grundbetrag_wie_lebensalter_am_monatsende (geb : Datum) (hg : geb.gueltig = true) (j m : Nat)
    (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (hgeb : Datum.le geb ⟨j, m, tageImMonat j m⟩ = true) :
    grundbetragImMonat .amGeburtstag geb (monatsnummer j m)
      = grundbetragCent (lebensalter geb ⟨j, m, tageImMonat j m⟩) := by
  have h3 := vollendet_bis_monat_iff geb hg j m 3 hm1 hm2 hgeb
  have h10 := vollendet_bis_monat_iff geb hg j m 10 hm1 hm2 hgeb
  have h19 := vollendet_bis_monat_iff geb hg j m 19 hm1 hm2 hgeb
  generalize lebensalter geb ⟨j, m, tageImMonat j m⟩ = a at h3 h10 h19
  have fall : ∀ (n v k : Nat), (v ≤ k ↔ n ≤ a) → (v ≤ k ∧ n ≤ a) ∨ (¬ v ≤ k ∧ a < n) := by
    intro n v k h
    by_cases hn : n ≤ a
    · exact Or.inl ⟨h.mpr hn, hn⟩
    · exact Or.inr ⟨fun hv => hn (h.mp hv), by omega⟩
  simp only [grundbetragImMonat, stufenalter]
  unfold grundbetragCent
  rcases fall _ _ _ h19 with ⟨_, _⟩ | ⟨_, _⟩ <;> rcases fall _ _ _ h10 with ⟨_, _⟩ | ⟨_, _⟩ <;>
    rcases fall _ _ _ h3 with ⟨_, _⟩ | ⟨_, _⟩ <;> (repeat' split) <;> first | rfl | omega

/-- Befund (Gegenbeispiel): Das Lebensalter am Monatsersten reicht nicht. Ein Kind, geboren am 31. Mai 2023, ist
    am 1. Mai 2026 zwei Jahre alt (Betrag nach ganzen Jahren: 138,40 €), bekommt für Mai 2026 aber schon 148 €,
    weil es im Mai das 3. Lebensjahr vollendet; das Lebensalter am 31. Mai 2026 ist 3. -/
theorem erster_des_monats_reicht_nicht :
    grundbetragCent (lebensalter ⟨2023, 5, 31⟩ ⟨2026, 5, 1⟩) = 13840 ∧
    grundbetragImMonat .amGeburtstag ⟨2023, 5, 31⟩ (monatsnummer 2026 5) = 14800 ∧
    grundbetragImMonat .amGeburtstag ⟨2023, 5, 31⟩ (monatsnummer 2026 4) = 13840 ∧
    lebensalter ⟨2023, 5, 31⟩ ⟨2026, 5, 31⟩ = 3 := by
  decide

/-- Beispiel zu `grundbetrag_wie_lebensalter_am_monatsende`: Ein Kind, geboren am 15. Juni 2016, vollendet im
    Juni 2026 das 10. Lebensjahr: für Mai 2026 148 €, für Juni 2026 171,80 €, wie nach dem Lebensalter am
    31. Mai (9) und am 30. Juni (10). -/
example :
    grundbetragImMonat .amGeburtstag ⟨2016, 6, 15⟩ (monatsnummer 2026 5) = 14800 ∧
    grundbetragCent (lebensalter ⟨2016, 6, 15⟩ ⟨2026, 5, 31⟩) = 14800 ∧
    grundbetragImMonat .amGeburtstag ⟨2016, 6, 15⟩ (monatsnummer 2026 6) = 17180 ∧
    grundbetragCent (lebensalter ⟨2016, 6, 15⟩ ⟨2026, 6, 30⟩) = 17180 := by
  decide

/-- Beispiel zu `stufenwechsel`: Ein Kind, geboren am 20. Jänner 2007, vollendet im Jänner 2026 das
    19. Lebensjahr. Für Dezember 2025 gilt noch die Stufe ab 10 (171,80 €, Betrag 2026 eingesetzt), ab Jänner 2026
    200,40 €; über den Jahreswechsel zählt `monatsnummer` lückenlos weiter. -/
example :
    vollendungsmonat .amGeburtstag ⟨2007, 1, 20⟩ 19 = monatsnummer 2026 1 ∧
    monatsnummer 2025 12 + 1 = monatsnummer 2026 1 ∧
    grundbetragImMonat .amGeburtstag ⟨2007, 1, 20⟩ (monatsnummer 2025 12) = 17180 ∧
    grundbetragImMonat .amGeburtstag ⟨2007, 1, 20⟩ (monatsnummer 2026 1) = 20040 := by
  decide

/-- Befund: Für ein am 29. Februar geborenes Kind fallen die Lesarten zusammen; in einem Nicht-Schaltjahr ist
    sein Geburtstag der 28. Februar (§ 902 Abs 2 ABGB). Geboren am 29. Februar 2016: das 10. Lebensjahr vollendet
    es am 28. Februar 2026, also im Februar, nach beiden Lesarten. -/
theorem neunundzwanzigster_februar :
    vollendungstag .amGeburtstag ⟨2016, 2, 29⟩ 10 = ⟨2026, 2, 28⟩ ∧
    vollendungsmonat .amGeburtstag ⟨2016, 2, 29⟩ 10 = monatsnummer 2026 2 ∧
    vollendungsmonat .mitAblaufVortag ⟨2016, 2, 29⟩ 10 = monatsnummer 2026 2 := by
  decide

/-! ## Altersgrenzen (§ 2 Abs 1 lit b und h mit § 10 Abs 2) -/

/-- § 2 Abs 1 lit b („das 24. Lebensjahr noch nicht vollendet“) und lit h (25) mit § 10 Abs 2 FLAG: Lässt die
    Altersgrenze `grenze` den Anspruch im Monat `k` noch zu? Der Anspruch erlischt erst mit Ablauf des Monats, in
    dem die Grenze erreicht wird (VwGH Ra 2023/16/0125). Nur die Altersgrenze; die übrigen Voraussetzungen
    stehen in `FLAG.Familienbeihilfe.anspruch`. -/
def altersgrenzeImMonat (r : Vollendung) (geb : Datum) (grenze k : Nat) : Bool :=
  decide (k ≤ vollendungsmonat r geb grenze)

/-- Befund (beide Seiten, ausgewiesen: folgt aus der Definition): Der Monat, in dem die Altersgrenze erreicht
    wird, zählt noch, der Monat danach nicht mehr. -/
theorem altersgrenze_letzter_monat (r : Vollendung) (geb : Datum) (grenze : Nat) :
    altersgrenzeImMonat r geb grenze (vollendungsmonat r geb grenze) = true ∧
    altersgrenzeImMonat r geb grenze (vollendungsmonat r geb grenze + 1) = false := by
  simp [altersgrenzeImMonat]

/-- **Befund:** Vom Geburtsmonat bis zum letzten Monat, den die Altersgrenze von 24 Jahren zulässt, sind es nach
    `amGeburtstag` für jedes gültige Geburtsdatum genau 24 mal 12 Monate mehr, also 289 Kalendermonate
    einschließlich beider Enden; nach `mitAblaufVortag` bei Geburt am Ersten eines Monats einer weniger. -/
theorem altersgrenze_monate (geb : Datum) (hg : geb.gueltig = true) (hj : 1 ≤ geb.jahr) :
    vollendungsmonat .amGeburtstag geb 24 = monatVon geb + 288 ∧
    (geb.tag = 1 → vollendungsmonat .mitAblaufVortag geb 24 = monatVon geb + 287) := by
  have hm : 1 ≤ geb.monat := by
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; exact hg.1.1.1
  rw [vollendungsmonat_formel _ _ _ hg hj, vollendungsmonat_formel _ _ _ hg hj]
  simp only [vorverlegung, monatVon, monatsnummer]
  constructor
  · omega
  · intro h; simp only [h, ite_true]; omega

/-- Beispiel zu `altersgrenze_monate` und `altersgrenze_letzter_monat`: Eine Studentin, geboren am
    15. Mai 2002, vollendet das 24. Lebensjahr am 15. Mai 2026; die Altersgrenze lässt den Anspruch für Mai 2026
    noch zu, für Juni 2026 nicht mehr (nach beiden Lesarten). -/
example :
    altersgrenzeImMonat .amGeburtstag ⟨2002, 5, 15⟩ 24 (monatsnummer 2026 5) = true ∧
    altersgrenzeImMonat .amGeburtstag ⟨2002, 5, 15⟩ 24 (monatsnummer 2026 6) = false ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 5, 15⟩ 24 (monatsnummer 2026 5) = true ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 5, 15⟩ 24 (monatsnummer 2026 6) = false := by
  decide

/-- Beispiel zu `vollendungsmonat_formel` und `altersgrenze_monate`: Geboren am 15. Mai 2002, Vollendung des
    24. Lebensjahres im Mai 2026, 288 Monate nach dem Geburtsmonat (289 Kalendermonate mit beiden Enden), nach
    beiden Lesarten; geboren am 1. März 2002 nach `mitAblaufVortag` im Februar 2026, 287 Monate danach. -/
example :
    vollendungsmonat .amGeburtstag ⟨2002, 5, 15⟩ 24 = monatsnummer 2026 5 ∧
    vollendungsmonat .amGeburtstag ⟨2002, 5, 15⟩ 24 = monatVon ⟨2002, 5, 15⟩ + 288 ∧
    vollendungsmonat .mitAblaufVortag ⟨2002, 5, 15⟩ 24 = monatsnummer 2026 5 ∧
    vollendungsmonat .mitAblaufVortag ⟨2002, 3, 1⟩ 24 = monatsnummer 2026 2 ∧
    vollendungsmonat .mitAblaufVortag ⟨2002, 3, 1⟩ 24 = monatVon ⟨2002, 3, 1⟩ + 287 := by
  decide

/-- § 2 Abs 1 lit a, b und h mit § 10 Abs 2 FLAG: der Anspruch im Monat `k` (`monatsnummer`) aus dem Geburtsdatum
    statt aus dem Feld `FLAG.Familienbeihilfe.Kind.alter`. Die Altersgrenzen (18, 24, bei erheblicher Behinderung 25)
    wirken bis zum Ablauf des Monats der Vollendung (`altersgrenzeImMonat`); sonst dieselbe Rechnung wie
    `FLAG.Familienbeihilfe.anspruch`. Ein Kind im Monat seines 18. Geburtstags gilt noch als minderjährig (der
    Anspruch nach lit a erlischt erst mit Ablauf des Monats, § 10 Abs 2): `anspruch` mit dem Alter am Ersten des
    Monats meldet für ein an einem Monatsersten 18 gewordenes Kind ohne Berufsausbildung schon `keinGrundImModell`
    (nach `amGeburtstag`; Beispiel nach `anspruchImMonat_erster_maerz`); für Kinder in Berufsausbildung ändert das nichts am Bestand des Anspruchs. -/
def anspruchImMonat (r : Vollendung) (geb : Datum) (behindert : Bool) (k : Nat)
    (ausbildung : Option Ausbildung) : Anspruch :=
  if altersgrenzeImMonat r geb 18 k then .minderjaehrig
  else match ausbildung with
    | none => .keinGrundImModell
    | some a =>
      if behindert then (if altersgrenzeImMonat r geb 25 k then .behinderteBerufsausbildung else .zuAlt)
      else if !altersgrenzeImMonat r geb 24 k then .zuAlt
      else if a.studium && 1 < a.ueberschreitungSemester then .studienzeitUeberschritten
      else if a.studium && !a.erstesStudienjahr && !a.leistungsnachweis then .leistungsnachweisFehlt
      else .berufsausbildung

/-- **Befund (Stichtag):** Nach der Lesart `amGeburtstag` ist `anspruchImMonat` für den Monat nach `(j, m)` genau
    `FLAG.Familienbeihilfe.anspruch` mit dem Lebensalter am letzten Tag des Monats `(j, m)`, also am letzten Tag
    des Vormonats des Anspruchsmonats, als `Kind.alter`; für jedes gültige Geburtsdatum, dessen Vormonat nicht vor
    der Geburt endet. Das Lebensalter am Monatsersten dagegen stimmt bei Geburt am Monatsersten nicht
    (`lesarten_erster_maerz`, `anspruchImMonat_erster_maerz`). Ausgewiesen: Rechnung aus `vollendet_bis_monat_iff`. -/
theorem anspruchImMonat_wie_lebensalter_vormonatsende (geb : Datum) (hg : geb.gueltig = true) (j m : Nat)
    (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (hgeb : Datum.le geb ⟨j, m, tageImMonat j m⟩ = true) (behindert : Bool)
    (ausbildung : Option Ausbildung) :
    anspruchImMonat .amGeburtstag geb behindert (monatsnummer j m + 1) ausbildung
      = anspruch ⟨lebensalter geb ⟨j, m, tageImMonat j m⟩, behindert⟩ ausbildung := by
  have gr : ∀ n, altersgrenzeImMonat .amGeburtstag geb n (monatsnummer j m + 1)
      = decide (lebensalter geb ⟨j, m, tageImMonat j m⟩ < n) := by
    intro n
    have h := vollendet_bis_monat_iff geb hg j m n hm1 hm2 hgeb
    simp only [altersgrenzeImMonat]
    generalize lebensalter geb ⟨j, m, tageImMonat j m⟩ = a at h
    generalize vollendungsmonat .amGeburtstag geb n = v at h
    by_cases hv : monatsnummer j m + 1 ≤ v <;> by_cases ha : a < n <;> simp only [hv, ha, decide_true, decide_false] <;> omega
  simp only [anspruchImMonat, anspruch, gr]
  generalize lebensalter geb ⟨j, m, tageImMonat j m⟩ = a
  rcases ausbildung with _ | ⟨stud, ue, erst, nach⟩ <;> cases behindert <;>
    by_cases h18 : a < 18 <;> by_cases h24 : a < 24 <;> by_cases h25 : a < 25 <;>
    simp [h18, h24, h25] <;> omega

/-- Hilfssatz: Ein Tag liegt genau dann nicht nach dem Ersten des Monats `(j, m)`, wenn sein Monat vor
    `(j, m)` liegt oder er der Erste dieses Monats ist. -/
theorem le_erster_iff (d : Datum) (hd1 : 1 ≤ d.monat) (hd2 : d.monat ≤ 12) (j m : Nat) (hm1 : 1 ≤ m)
    (hm2 : m ≤ 12) :
    Datum.le d ⟨j, m, 1⟩ = true ↔ monatVon d < monatsnummer j m ∨ (monatVon d = monatsnummer j m ∧ d.tag ≤ 1) := by
  simp only [monatVon, monatsnummer, Datum.le, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq]
  omega

/-- **Befund (Stichtag):** Nach der Lesart `mitAblaufVortag` ist `anspruchImMonat` für den Monat `(j, m)` genau
    `FLAG.Familienbeihilfe.anspruch` mit dem Lebensalter am Ersten dieses Monats als `Kind.alter`; für jedes
    gültige Geburtsdatum ab dem Jahr 1, das nicht nach dem Ersten des Monats liegt. Bei Geburt am Monatsersten ist
    das ein anderes Alter als am letzten Tag des Vormonats (`anspruchImMonat_wie_lebensalter_vormonatsende`);
    sonst dasselbe. Ausgewiesen: Rechnung aus `lebensalter_charakterisierung` und `vollendungsmonat_formel`. -/
theorem anspruchImMonat_wie_lebensalter_monatserster (geb : Datum) (hg : geb.gueltig = true) (hj : 1 ≤ geb.jahr)
    (j m : Nat) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (hgeb : Datum.le geb ⟨j, m, 1⟩ = true) (behindert : Bool)
    (ausbildung : Option Ausbildung) :
    anspruchImMonat .mitAblaufVortag geb behindert (monatsnummer j m) ausbildung
      = anspruch ⟨lebensalter geb ⟨j, m, 1⟩, behindert⟩ ausbildung := by
  have gr : ∀ n, altersgrenzeImMonat .mitAblaufVortag geb n (monatsnummer j m)
      = decide (lebensalter geb ⟨j, m, 1⟩ < n) := by
    intro n
    have hgg := geburtstag_gueltig geb n hg
    have h := lebensalter_charakterisierung geb ⟨j, m, 1⟩ n hg hgeb
    simp only [vollendetAmAnfang] at h
    rw [le_erster_iff _ (by simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgg; exact hgg.1.1.1)
      (by simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgg; exact hgg.1.1.2) j m hm1 hm2] at h
    have ht := geburtstag_tag_eins geb n hg
    have hf := vollendungsmonat_formel .mitAblaufVortag geb n hg hj
    have hm : monatVon (geburtstag geb n) = monatsnummer (geb.jahr + n) geb.monat := rfl
    rw [hm] at h
    generalize lebensalter geb ⟨j, m, 1⟩ = a at h
    simp only [altersgrenzeImMonat]
    rw [decide_eq_decide, hf]
    simp only [vorverlegung, monatsnummer] at h ht ⊢
    have hge : 1 ≤ (geburtstag geb n).tag := by
      simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgg; exact hgg.1.2
    by_cases h1 : geb.tag = 1
    · have h2 := ht.mpr h1
      simp only [h1, ite_true]; omega
    · have h2 : ¬ (geburtstag geb n).tag ≤ 1 := fun hh => h1 (ht.mp (by omega))
      simp only [h1, ite_false]; omega
  simp only [anspruchImMonat, anspruch, gr]
  generalize lebensalter geb ⟨j, m, 1⟩ = a
  rcases ausbildung with _ | ⟨stud, ue, erst, nach⟩ <;> cases behindert <;>
    by_cases h18 : a < 18 <;> by_cases h24 : a < 24 <;> by_cases h25 : a < 25 <;>
    simp [h18, h24, h25] <;> omega

/-- Beispiel zu `anspruchImMonat`: Eine Studentin, geboren am 15. Mai 2002 (Berufsausbildung, nicht erheblich
    behindert), hat für Mai 2026 Anspruch, für Juni 2026 nicht mehr (nach beiden Lesarten). Geboren am 1. März 2002
    hat sie für März 2026 nach `amGeburtstag` noch Anspruch, nach `mitAblaufVortag` nicht mehr (`zuAlt`);
    `FLAG.Familienbeihilfe.anspruch` mit dem Lebensalter am Monatsersten (24) meldet für sie `zuAlt`, obwohl die
    Altersgrenze nach `amGeburtstag` den März noch zulässt; mit dem Lebensalter am letzten Tag des Februars (23)
    stimmt es. -/
theorem anspruchImMonat_erster_maerz :
    anspruchImMonat .amGeburtstag ⟨2002, 5, 15⟩ false (monatsnummer 2026 5) (some ⟨true, 0, false, true⟩) = .berufsausbildung ∧
    anspruchImMonat .amGeburtstag ⟨2002, 5, 15⟩ false (monatsnummer 2026 6) (some ⟨true, 0, false, true⟩) = .zuAlt ∧
    anspruchImMonat .mitAblaufVortag ⟨2002, 5, 15⟩ false (monatsnummer 2026 5) (some ⟨true, 0, false, true⟩) = .berufsausbildung ∧
    anspruchImMonat .mitAblaufVortag ⟨2002, 5, 15⟩ false (monatsnummer 2026 6) (some ⟨true, 0, false, true⟩) = .zuAlt ∧
    anspruchImMonat .amGeburtstag ⟨2002, 3, 1⟩ false (monatsnummer 2026 3) (some ⟨true, 0, false, true⟩) = .berufsausbildung ∧
    anspruchImMonat .mitAblaufVortag ⟨2002, 3, 1⟩ false (monatsnummer 2026 3) (some ⟨true, 0, false, true⟩) = .zuAlt ∧
    anspruch ⟨lebensalter ⟨2002, 3, 1⟩ ⟨2026, 3, 1⟩, false⟩ (some ⟨true, 0, false, true⟩) = .zuAlt ∧
    anspruch ⟨lebensalter ⟨2002, 3, 1⟩ ⟨2026, 2, 28⟩, false⟩ (some ⟨true, 0, false, true⟩) = .berufsausbildung := by
  decide

/-- Beispiel zu `anspruchImMonat`, die übrigen Zweige (nach `amGeburtstag`): Ein am 1. März 2008 geborenes Kind ohne
    Berufsausbildung gilt für März 2026, den Monat des 18. Geburtstags, noch als minderjährig, für April 2026 nicht
    mehr; `FLAG.Familienbeihilfe.anspruch` mit dem Lebensalter am Monatsersten (18) meldet schon für März
    `keinGrundImModell`, ebenso `mitAblaufVortag`. Ein erheblich behindertes Kind in Berufsausbildung (geboren am
    15. Mai 2001, 25 im Mai 2026) hat für Mai 2026 noch Anspruch (lit h), für Juni 2026 nicht mehr, auch bei
    überschrittener Studienzeit (lit h schließt lit b Satz 2 bis letzten aus). Ein nicht behindertes Kind (geboren
    am 15. Mai 2004, 22) im Studium: Überschreitung um zwei Semester `studienzeitUeberschritten`, um eines
    `berufsausbildung`, ohne Leistungsnachweis im zweiten Studienjahr `leistungsnachweisFehlt`, im ersten Studienjahr
    `berufsausbildung`; ohne Studium zählt die Überschreitung nicht. -/
example :
    anspruchImMonat .amGeburtstag ⟨2008, 3, 1⟩ false (monatsnummer 2026 3) none = .minderjaehrig ∧
    anspruchImMonat .amGeburtstag ⟨2008, 3, 1⟩ false (monatsnummer 2026 4) none = .keinGrundImModell ∧
    anspruchImMonat .mitAblaufVortag ⟨2008, 3, 1⟩ false (monatsnummer 2026 3) none = .keinGrundImModell ∧
    anspruch ⟨lebensalter ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩, false⟩ none = .keinGrundImModell ∧
    anspruchImMonat .amGeburtstag ⟨2001, 5, 15⟩ true (monatsnummer 2026 5) (some ⟨false, 0, false, false⟩)
      = .behinderteBerufsausbildung ∧
    anspruchImMonat .amGeburtstag ⟨2001, 5, 15⟩ true (monatsnummer 2026 6) (some ⟨false, 0, false, false⟩) = .zuAlt ∧
    anspruchImMonat .amGeburtstag ⟨2001, 5, 15⟩ true (monatsnummer 2026 5) (some ⟨true, 2, false, false⟩)
      = .behinderteBerufsausbildung ∧
    anspruchImMonat .amGeburtstag ⟨2004, 5, 15⟩ false (monatsnummer 2026 5) (some ⟨true, 2, false, true⟩)
      = .studienzeitUeberschritten ∧
    anspruchImMonat .amGeburtstag ⟨2004, 5, 15⟩ false (monatsnummer 2026 5) (some ⟨true, 1, false, true⟩)
      = .berufsausbildung ∧
    anspruchImMonat .amGeburtstag ⟨2004, 5, 15⟩ false (monatsnummer 2026 5) (some ⟨true, 0, false, false⟩)
      = .leistungsnachweisFehlt ∧
    anspruchImMonat .amGeburtstag ⟨2004, 5, 15⟩ false (monatsnummer 2026 5) (some ⟨true, 0, true, false⟩)
      = .berufsausbildung ∧
    anspruchImMonat .amGeburtstag ⟨2004, 5, 15⟩ false (monatsnummer 2026 5) (some ⟨false, 5, false, false⟩)
      = .berufsausbildung ∧
    anspruchImMonat .amGeburtstag ⟨2004, 5, 15⟩ false (monatsnummer 2026 5) none = .keinGrundImModell := by
  decide

/-- Hinweis zum Bezugszeitpunkt von `FLAG.Familienbeihilfe.Kind.alter` (Review PR #883, berichtigt nach Issue #886): Das Feld
    nennt keinen Stichtag, und `monatsbetrag` und `anspruch` brauchen verschiedene. Für den Betrag zählt das Lebensalter am
    letzten Tag des Monats (`grundbetrag_wie_lebensalter_am_monatsende`), für die Altersgrenze des § 2 Abs 1 lit b dagegen
    nach der Lesart `amGeburtstag` das Lebensalter am letzten Tag des Vormonats, nach `mitAblaufVortag` das am Monatsersten
    (`anspruchImMonat_wie_lebensalter_vormonatsende`, `anspruchImMonat_wie_lebensalter_monatserster`); für Geburtstage am 2. bis 31. eines Monats sind beide Tage dasselbe
    Alter, bei Geburt am Monatsersten nicht (`lesarten_erster_maerz`). Eine Studentin, geboren am 15. Mai 2002, ist am
    1. Mai 2026 23, am 31. Mai 2026 24 Jahre alt. Mit dem Alter am Monatsende meldet `anspruch` für Mai 2026 `zuAlt`,
    obwohl die Altersgrenze den Anspruch für Mai 2026 noch zulässt (`altersgrenzeImMonat`); mit dem Alter am Monatsersten
    (und am 30. April) stimmt es, der Betrag 200,40 € ist in beiden Fällen derselbe (ab 19). Wer das Geburtsdatum kennt,
    nimmt `anspruchImMonat`. -/
example :
    lebensalter ⟨2002, 5, 15⟩ ⟨2026, 5, 1⟩ = 23 ∧ lebensalter ⟨2002, 5, 15⟩ ⟨2026, 5, 31⟩ = 24 ∧
    anspruch ⟨23, false⟩ (some ⟨true, 0, false, true⟩) = .berufsausbildung ∧
    anspruch ⟨24, false⟩ (some ⟨true, 0, false, true⟩) = .zuAlt ∧
    altersgrenzeImMonat .amGeburtstag ⟨2002, 5, 15⟩ 24 (monatsnummer 2026 5) = true ∧
    grundbetragImMonat .amGeburtstag ⟨2002, 5, 15⟩ (monatsnummer 2026 5) = 20040 := by
  decide

/-- **Die Lesarten am Beispiel:** Geboren am 1. März 2023: die Stufe ab 3 (148 €) gilt nach `amGeburtstag` ab
    März 2026, nach `mitAblaufVortag` schon ab Februar 2026. Geboren am 1. März 2002 (in Berufsausbildung, nicht
    erheblich behindert): Die Altersgrenze von 24 Jahren lässt den Anspruch für März 2026 nach `amGeburtstag`
    noch zu, nach `mitAblaufVortag` nicht mehr (letzter Monat Februar 2026). Bei erheblicher Behinderung
    (lit h, Grenze 25) dasselbe ein Jahr später. -/
theorem lesarten_erster_maerz :
    grundbetragImMonat .amGeburtstag ⟨2023, 3, 1⟩ (monatsnummer 2026 2) = 13840 ∧
    grundbetragImMonat .amGeburtstag ⟨2023, 3, 1⟩ (monatsnummer 2026 3) = 14800 ∧
    grundbetragImMonat .mitAblaufVortag ⟨2023, 3, 1⟩ (monatsnummer 2026 2) = 14800 ∧
    altersgrenzeImMonat .amGeburtstag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 3) = true ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 3) = false ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 2) = true ∧
    altersgrenzeImMonat .amGeburtstag ⟨2002, 3, 1⟩ 25 (monatsnummer 2027 3) = true ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 3, 1⟩ 25 (monatsnummer 2027 3) = false := by
  decide

/-- Beispiel über den Jahreswechsel: Geboren am 1. Jänner 2004 vollendet das Kind das 24. Lebensjahr nach
    `mitAblaufVortag` mit Ablauf des 31. Dezember 2027, also im Dezember 2027; nach `amGeburtstag` im Jänner 2028. -/
example :
    vollendungstag .mitAblaufVortag ⟨2004, 1, 1⟩ 24 = ⟨2027, 12, 31⟩ ∧
    vollendungsmonat .mitAblaufVortag ⟨2004, 1, 1⟩ 24 = monatsnummer 2027 12 ∧
    vollendungsmonat .amGeburtstag ⟨2004, 1, 1⟩ 24 = monatsnummer 2028 1 := by
  decide

/-! ## Das Kalenderjahr der Vollendung (§ 5 Abs 1) -/

/-- Um wie viele Jahre die Lesart `r` das Kalenderjahr der Vollendung gegenüber dem Jahr des Geburtstags
    vorverlegt: nur nach `mitAblaufVortag` und nur bei Geburt am 1. Jänner um eines. -/
def jahresverlegung (r : Vollendung) (geb : Datum) : Nat :=
  match r with
  | .amGeburtstag => 0
  | .mitAblaufVortag => if geb.tag = 1 ∧ geb.monat = 1 then 1 else 0

/-- Hilfssatz: Der Vortag liegt nur beim 1. Jänner im Vorjahr. -/
theorem jahr_vortag (d : Datum) (h1 : 1 ≤ d.monat) (ht : 1 ≤ d.tag) :
    (vortag d).jahr = d.jahr - (if d.tag = 1 ∧ d.monat = 1 then 1 else 0) := by
  obtain ⟨j, m, t⟩ := d
  simp only at h1 ht ⊢
  unfold vortag
  by_cases ht1 : t = 1
  · subst ht1
    by_cases hm : 1 < m
    · have : m ≠ 1 := by omega
      simp [hm, this]
    · have : m = 1 := by omega
      subst this
      simp
  · have : 1 < t := by omega
    simp [this, ht1]

/-- **Geschlossene Formel** für das Kalenderjahr, in dem das `n`-te Lebensjahr vollendet wird: Geburtsjahr plus
    `n`, nach `mitAblaufVortag` bei Geburt am 1. Jänner eines weniger. Für jedes gültige Geburtsdatum. -/
theorem vollendungsjahr_formel (r : Vollendung) (geb : Datum) (n : Nat) (hg : geb.gueltig = true) :
    (vollendungstag r geb n).jahr = geb.jahr + n - jahresverlegung r geb := by
  have ht := geburtstag_tag_eins geb n hg
  have hgv := geburtstag_gueltig geb n hg
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgv
  cases r with
  | amGeburtstag => simp [vollendungstag, jahresverlegung, geburtstag]
  | mitAblaufVortag =>
    simp only [vollendungstag, jahresverlegung]
    rw [jahr_vortag _ hgv.1.1.1 hgv.1.2]
    have hm : (geburtstag geb n).monat = geb.monat := rfl
    have hj : (geburtstag geb n).jahr = geb.jahr + n := rfl
    rw [hm, hj]
    by_cases h1 : geb.tag = 1
    · simp [h1, ht.mpr h1]
    · have : ¬ (geburtstag geb n).tag = 1 := fun h => h1 (ht.mp h)
      simp [h1, this]

/-- § 5 Abs 1 Satz 2 FLAG (`NOR40269644`): Ist `jahr` ein Kalenderjahr, „das nach dem Kalenderjahr liegt, in dem
    das Kind das 19. Lebensjahr vollendet hat“ (allgemein: das `n`-te)? Das ist der Parameter `jahrNachNeunzehntem` von
    `FLAG.Familienbeihilfe.kuerzungEuro`, aus dem Geburtsdatum gerechnet. -/
def nachJahrDerVollendung (r : Vollendung) (geb : Datum) (n jahr : Nat) : Bool :=
  decide ((vollendungstag r geb n).jahr < jahr)

/-- Beispiel zu `vollendungsjahr_formel`: Geboren am 1. Jänner 2007, das 19. Lebensjahr nach `amGeburtstag` 2026,
    nach `mitAblaufVortag` 2025; geboren am 2. Jänner 2007 nach beiden Lesarten 2026. -/
example :
    (vollendungstag .amGeburtstag ⟨2007, 1, 1⟩ 19).jahr = 2026 ∧
    (vollendungstag .mitAblaufVortag ⟨2007, 1, 1⟩ 19).jahr = 2025 ∧
    (vollendungstag .mitAblaufVortag ⟨2007, 1, 2⟩ 19).jahr = 2026 := by
  decide

/-- **Die Lesarten am Beispiel der Kürzung:** Ein Kind, geboren am 1. Jänner 2007, mit 18 000 € zu versteuerndem
    Einkommen 2026: Nach `amGeburtstag` vollendet es das 19. Lebensjahr 2026, also wird 2026 nicht gekürzt (erst ab
    2027); nach `mitAblaufVortag` mit Ablauf des 31. Dezember 2025, also wird 2026 schon um 788 € gekürzt. Ein am
    2. Jänner 2007 geborenes Kind wird 2026 nach beiden Lesarten nicht gekürzt. -/
theorem kuerzungsjahr_erster_jaenner :
    kuerzungEuro 18000 (nachJahrDerVollendung .amGeburtstag ⟨2007, 1, 1⟩ 19 2026) = 0 ∧
    kuerzungEuro 18000 (nachJahrDerVollendung .amGeburtstag ⟨2007, 1, 1⟩ 19 2027) = 788 ∧
    kuerzungEuro 18000 (nachJahrDerVollendung .mitAblaufVortag ⟨2007, 1, 1⟩ 19 2026) = 788 ∧
    kuerzungEuro 18000 (nachJahrDerVollendung .mitAblaufVortag ⟨2007, 1, 2⟩ 19 2026) = 0 := by
  decide

end AustrianLawLean.FLAG.Kalender
