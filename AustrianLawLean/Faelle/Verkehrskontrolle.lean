import AustrianLawLean.StVO.Alkohol
import AustrianLawLean.StVO.Geschwindigkeit
import AustrianLawLean.FSG.Vormerksystem
import AustrianLawLean.KFG.Begutachtung

/-!
# Fall 6.3: Die Verkehrskontrolle nach der Weihnachtsfeier

## Sachverhalt

Mara hat seit zwei Jahren den Führerschein der Klasse B; es ist ihre erste Lenkberechtigung, die
dreijährige Probezeit (§ 4 Abs 1 FSG) läuft also noch. Im Oktober 2025 wurde sie mit einem zu
geringen Sicherheitsabstand gemessen (0,3 Sekunden; vorgemerkt nach § 30a Abs 2 Z 5 FSG, rechtskräftig
bestraft). Am 4. Dezember 2026 fährt sie nach der Weihnachtsfeier mit ihrem Pkw durchs Ortsgebiet.
Das Radar misst (nach Abzug der Messtoleranz) 73 km/h statt der erlaubten 50 km/h. Bei der
anschließenden Kontrolle ergibt der Alkomat 0,30 mg/l Atemluftalkohol (das entspricht 0,6 ‰). Auf der
Begutachtungsplakette ihres Pkw (Erstzulassung im September 2020, begutachtet 2023 und 2025) ist der
September 2026 gelocht; eine Begutachtung hat sie seither nicht machen lassen.

Was droht ihr wegen des Alkohols, wegen der Geschwindigkeit, im Vormerksystem? Ist sie mit dem
Pickerl noch in der Frist, und wäre sie es nach der Rechtslage ab 19. Mai 2027? Und wie wäre es mit
0,45 mg/l und 45 km/h zu viel?

## Was der Fall zeigt

Ein einziger Abend berührt fünf Module: Alkohol (StVO §§ 5, 99; FSG §§ 4, 14, 26, 37a),
Geschwindigkeit (StVO §§ 20, 99; FSG §§ 4, 7, 26), Vormerksystem (FSG §§ 30a, 30b, 7 Abs 3 Z 14
und 15), Entziehung (FSG § 26 samt VwGH Ra 2025/11/0054) und Begutachtung (KFG § 57a, § 132 Abs 37).

* **Zwei Nachschulungsgründe, eine Nachschulung:** Sowohl 0,6 ‰ in der Probezeit (§ 4 Abs 7) als
  auch 23 km/h zu viel im Ortsgebiet (§ 4 Abs 6 Z 2 lit a) führen zur Nachschulung nach § 4 Abs 3
  FSG; dazu kommt die Geldstrafe nach § 37a FSG (300 bis 3700 Euro) und nach § 99 Abs 3 lit a StVO
  (bis 726 Euro). Entzogen wird die Lenkberechtigung nicht (`mara_alkohol_und_geschwindigkeit`).
* **Die Nachschulung verdrängt die besondere Maßnahme:** Die Alkoholübertretung ist Maras zweites
  Vormerkdelikt binnen zwei Jahren; die besondere Maßnahme nach § 30b Abs 1 Z 2 entfällt aber, weil
  eine Nachschulung angeordnet wird (§ 30b Abs 2 Z 2). Ein weiteres Vormerkdelikt bis drei Jahre nach
  dem ersten ist eine bestimmte Tatsache nach § 7 Abs 3 Z 14 FSG (dort ist zugleich Z 15 erfüllt, das
  Modell nennt Z 14); danach, solange das Delikt vom Dezember 2026 noch zu berücksichtigen ist, nach
  Z 15, weil schon von einer Maßnahme Abstand genommen wurde (`mara_vormerksystem`).
* **Pickerl:** Heute (drei Monate nach dem gelochten Monat) ist Mara noch in der Nachfrist; nach der
  Fassung ab 19. Mai 2027 gäbe es diese Nachfrist nicht mehr (`mara_pickerl`).
* **Variante:** Mit 0,45 mg/l (0,9 ‰) und 45 km/h zu viel richtet sich die Entziehung nach der
  Alkoholregel des § 26 Abs 1 FSG (mindestens drei Monate wegen der zusätzlichen Übertretung nach § 7
  Abs 3 Z 4), nicht nach § 26 Abs 3 (`variante_0_9_promille_und_45_zu_schnell`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: StVO § 5 (`NOR40276965`), § 20 (`NOR40276968`), § 99 (`NOR40280099`); FSG § 4
(`NOR40277333`), § 7 (`NOR40236370`), § 14 (`NOR40277402`), § 26 (`NOR40277412`), § 30a
(`NOR40277414`), § 30b (`NOR40277351`), § 37a (`NOR40108946`); KFG § 57a (`NOR40279590`, ab
19. Mai 2027 `NOR40279608`), § 132 Abs 37 (`NOR40279611`).

## Nicht modelliert

* Messtoleranzen (der Sachverhalt nennt den Wert nach Abzug), Ob Mara unter 0,8 ‰ trotzdem
  beeinträchtigt war (§ 5 Abs 1 Satz 1 StVO; hier angenommen: nein), Strafbemessung im Rahmen,
  Kumulation der Strafen (§ 22 VStG), Organmandat und Anonymverfügung.
* Die Verlängerung der Probezeit (§ 4 Abs 3 Satz 4 FSG) wird nur im Text erwähnt; welche besondere
  Maßnahme sonst gewählt würde (§ 30b Abs 3 FSG, Ermessen).
* Die Folgen einer versäumten Begutachtung und die Sonderregeln für 2027 nach § 132 Abs 37 Z 3 KFG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Verkehrskontrolle

open StVO FSG KFG

/-- Mara als Lenkerin: Pkw, Probezeit, nicht sonst beeinträchtigt. -/
def mara : Alkohol.Lenker := { probezeit := true }

/-- Der Alkomat: 0,30 mg/l. -/
def alkomat : Alkohol.Messung := .atemluft 30

/-- Überschreitung im Ortsgebiet: 73 statt 50 km/h. -/
def ueberschreitung : Nat := 73 - Geschwindigkeit.zulaessig .ortsgebiet

/-- Teil 1: 0,30 mg/l sind eine Übertretung nach § 14 Abs 8 FSG (Geldstrafe nach § 37a FSG,
    300 bis 3700 Euro) und in der Probezeit ein Verstoß gegen § 4 Abs 7 FSG (Nachschulung). Die
    23 km/h zu viel sind nach § 99 Abs 3 lit a StVO zu bestrafen (bis 726 Euro) und ein schwerer
    Verstoß nach § 4 Abs 6 Z 2 lit a FSG (Nachschulung). Weder das eine noch das andere ist ein Fall
    des § 26 FSG. -/
theorem mara_alkohol_und_geschwindigkeit :
    Alkohol.stufe mara alkomat = .fsg14Abs8 ∧
    Alkohol.sanktion mara alkomat = .geldstrafe ⟨300, 3700⟩ ∧
    Alkohol.nachschulungWegen4Abs7 mara alkomat = true ∧
    (Alkohol.stufe mara alkomat).delikt? = none ∧
    ueberschreitung = 23 ∧
    Geschwindigkeit.strafstufe .ortsgebiet ueberschreitung = .abs3litA ∧
    Geschwindigkeit.strafrahmen .abs3litA = (0, 726) ∧
    Geschwindigkeit.schwererVerstossProbezeit .ortsgebiet ueberschreitung Geschwindigkeit.gemessenErstmals = true ∧
    Geschwindigkeit.entziehung .ortsgebiet ueberschreitung Geschwindigkeit.gemessenErstmals = .keineBestimmteTatsache := by
  decide

/-- Maras Führerscheinregister: Vormerkung im Oktober 2025 (Monat 0); der 4. Dezember 2026 ist
    Monat 14. -/
def register : Vormerksystem.Register := { fruehere := [0] }

/-- Teil 2: Die Alkoholübertretung ist ein Vormerkdelikt (§ 30a Abs 2 Z 1 FSG), das zweite binnen
    zwei Jahren. Wegen der Nachschulung wird von der besonderen Maßnahme Abstand genommen
    (§ 30b Abs 2 Z 2). Ein weiteres Vormerkdelikt im Fenster von drei Jahren (Monat 20) wäre eine
    bestimmte Tatsache nach § 7 Abs 3 Z 14 FSG (drei Delikte) und zugleich nach Z 15 (Abstand von der
    Maßnahme); das Modell nennt Z 14, die zuerst geprüft wird. Nach dem Fenster (Monat 37, nur noch
    das Delikt aus Monat 14 zu berücksichtigen) bleibt Z 15. Ohne Nachschulung (etwa nach Ende der
    Probezeit) gäbe es die besondere Maßnahme. -/
theorem mara_vormerksystem :
    Vormerksystem.folge register { monat := 14, nachschulungAngeordnet := true }
      = .abstandVonMassnahme ∧
    Vormerksystem.folge register { monat := 14 } = .besondereMassnahme ∧
    Vormerksystem.folge { fruehere := [0, 14], massnahmeBereits := true } { monat := 20 }
      = .bestimmteTatsacheZ14 ∧
    Vormerksystem.folge { fruehere := [14], massnahmeBereits := true } { monat := 37 }
      = .bestimmteTatsacheZ15 := by
  decide

/-- Teil 3: Der Pkw ist ein Fahrzeug nach § 57a Abs 3 Z 3 KFG. Fällig waren die Begutachtungen in den
    Jahren 3, 5 und 6 nach der Erstzulassung (2023, 2025, 2026). Im Dezember 2026, drei Monate nach
    dem gelochten September, ist Mara noch in der Frist (bis Ablauf des vierten Monats). Nach der
    Fassung ab 19. Mai 2027 wäre sie es nicht mehr; mit Austauschplakette wäre die nächste
    Begutachtung nach dieser im Jahr 8 statt 7 fällig. -/
theorem mara_pickerl :
    Begutachtung.begutachtungsjahre .bis18Mai2027 .z3PkwMotorrad 6 = [3, 5, 6] ∧
    Begutachtung.fristgerecht .bis18Mai2027 .z3PkwMotorrad 3 = true ∧
    Begutachtung.fristgerecht .ab19Mai2027 .z3PkwMotorrad 3 = false ∧
    Begutachtung.faelligImJahr .bis18Mai2027 .z3PkwMotorrad 4 = 7 ∧
    Begutachtung.naechsteMitAustauschplakette (some 6) = 8 := by
  decide

/-- Teil 4 (Variante): 0,45 mg/l (0,9 ‰) und 45 km/h zu viel im Ortsgebiet, technisch gemessen.
    Alkohol: § 99 Abs 1b StVO (800 bis 3700 Euro). Geschwindigkeit: § 99 Abs 2e StVO (400 bis
    6000 Euro) und eine bestimmte Tatsache nach § 7 Abs 3 Z 4 FSG; weil zugleich ein Alkoholdelikt
    vorliegt, gilt nicht § 26 Abs 3, sondern § 26 Abs 1 Z 1: mindestens drei statt einem Monat.
    Ohne Prognose einer längeren Verkehrsunzuverlässigkeit bleibt es bei drei Monaten (VwGH Ra
    2025/11/0054). -/
theorem variante_0_9_promille_und_45_zu_schnell :
    Alkohol.stufe mara (.atemluft 45) = .stvo99Abs1b ∧
    Alkohol.sanktion mara (.atemluft 45) = .geldstrafe ⟨800, 3700⟩ ∧
    Geschwindigkeit.strafstufe .ortsgebiet 45 = .abs2e ∧
    Geschwindigkeit.strafrahmen .abs2e = (400, 6000) ∧
    Geschwindigkeit.entziehung .ortsgebiet 45 { Geschwindigkeit.gemessenErstmals with zugleichAlkoholdelikt := true }
      = .nachAlkoholregel ∧
    Alkohol.entziehungsdauer .abs1b {} { auchZ4bisZ6 := true } = .mindestens 3 ∧
    Alkohol.entziehungsdauer .abs1b {} {} = .fix 1 ∧
    Entziehung.ausgesprocheneDauer (.mindestens 3) 0 = some 3 := by
  decide

end AustrianLawLean.Faelle.Verkehrskontrolle
