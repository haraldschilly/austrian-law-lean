import AustrianLawLean.PStG.Zustaendigkeit

/-!
# Personenstandsgesetz 2013: Beweiskraft, Änderung, Ergänzung und Berichtigung von Eintragungen, Geschlechtseintrag (§§ 39 bis 42 PStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. PStG 2013 § 39 (`NOR40147110`), § 40 (`NOR40147111`), § 41 (`NOR40202690`, seit 25. 5. 2018), § 42 (`NOR40211761`, seit 1. 3. 2019); zum Geschlechtseintrag auch § 2
(`NOR40189607`), § 35 (`NOR40257146`) und § 36 (`NOR40257937`). Eine Abfrage mit `--datum 2028-01-01` liefert für alle 81 Bestimmungen des Gesetzes dieselben Dokumentnummern; eine kundgemachte Fassung ab dem 1. 1. 2027
gibt es nicht.

Zitate:
* **§ 39 PStG:** „Verfahrenshinweise bilden das zu einem Personenstandsfall geführte Verfahren ab und begründen keinen Beweis im Sinne des § 292 Abs. 1 der Zivilprozessordnung – ZPO, RGBl. Nr. 113/1895.“
* **§ 40 Abs 3 PStG:** „Die Eintragung zu den allgemeinen und besonderen Personenstandsdaten begründet vollen Beweis im Sinne des § 292 Abs. 1 ZPO, soweit es sich nicht um die Staatsangehörigkeit handelt.“
* **§ 41 Abs 1 und 2 PStG:** „(1) Die Personenstandsbehörde hat eine Eintragung zu ändern, wenn sie nach der Eintragung unrichtig geworden ist. (2) Die Personenstandsbehörde hat eine unvollständige Eintragung zu ergänzen,
  sobald der vollständige Sachverhalt ermittelt worden ist.“
* **§ 42 PStG:** „(1) Eine Eintragung ist zu berichtigen, wenn sie bereits zur Zeit der Eintragung unrichtig gewesen ist. (2) Die Berichtigung erfolgt durch jene Personenstandsbehörde, die die unrichtige Eintragung vorgenommen hat. (3) Die Berichtigung
  kann unter Wahrung des rechtlichen Gehörs auf Antrag oder von Amts wegen vorgenommen werden. (4) Offenkundige Schreibfehler kann jede Personenstandsbehörde auch ohne Einbindung des Betroffenen berichtigen. (5) Jedwede Berichtigung ist dem Betroffenen mitzuteilen.“
* **§ 2 Abs 2 Z 3 PStG:** „Allgemeine Personenstandsdaten sind: […] 3. Geschlecht;“
* **§ 35 Abs 1 PStG:** „Jeder im Inland eingetretene Personenstandsfall sowie Änderungen, Ergänzungen und Berichtigungen des Personenstandes sind einzutragen.“
* **§ 36 Abs 2 PStG:** „Vor der Eintragung ist der maßgebliche Sachverhalt von Amts wegen zu ermitteln.“
* **§ 36 Abs 5 PStG:** „Personen, die Beweismittel besitzen oder Auskünfte erteilen können, die zur Eintragung benötigt werden, sind verpflichtet, nach Aufforderung diese Beweismittel vorzulegen oder die verlangten Auskünfte zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu „PStG 2013 §41“ (21 Treffer), „§42“ (23), „§36“ (4), „§35“ (20) und „§52“ (1) beim VwGH; beim OGH (Justiz) zu allen diesen Normen 0 Treffer. Die Rechtssätze im Wortlaut:
* **VwGH Ra 2022/01/0044, 9. 5. 2022** (`ECLI:AT:VWGH:2022:RA2022010044.L01`): „[…] dass ein Antrag auf Berichtigung nach § 42 Abs. 3 PStG 2013 nur vom Betroffenen gestellt werden kann. Unter Betroffener iSd § 42 Abs. 3 PStG 2013 ist die Person, auf
  die sich die Eintragung bezieht, zu verstehen“ (siehe Spannungen).
* **VwGH Ro 2023/01/0005, 12. 3. 2026** (Rechtssätze J05, J06, J10, J11, J12, J15, J17; ECLI `ECLI:AT:VWGH:2026:RO2023010005.J05` und folgende). J05: „Transidente Menschen sind durch die Regelungen des PStG 2013 nicht gezwungen, ihr Geschlecht (durch Zuordnung zu den binären Kategorien männlich oder weiblich) anzugeben. Die Bestimmungen
  der §§ 35 sowie 40 bis 42 PStG 2013 sind verfassungskonform dahin auszulegen, dass sie transidenten Personen nicht nur einen Anspruch einräumen, ihr Geschlecht nicht angeben zu müssen, sondern auch, einen bestehenden binären Geschlechtseintrag diesbezüglich zu ändern oder zu berichtigen.“ J06: „[…] sieht sich der
  VwGH veranlasst, von seiner jüngeren Rechtsprechung abzugehen, wonach das Geschlecht eines Menschen verpflichtend im ZPR einzutragen ist“. J11: „[…] sind bloße Willenserklärungen der betreffenden Person oder entsprechende Angaben dritter Personen ("Zeugen") nicht geeignet, für sich genommen den Nachweis für das Vorliegen von Geschlechtsinkongruenz zu erbringen.“ J12:
  „[…] dass die Beweislast für das Vorliegen einer Geschlechtsinkongruenz als Voraussetzung für die begehrte Streichung bzw. Änderung des Geschlechtseintrags nicht bei der betreffenden Person liegt“; J15: „Aus § 36 Abs. 5 PStG 2013 ergibt sich die Verpflichtung der eine Streichung bzw. Änderung des Geschlechtseintrags begehrenden Person, an der Feststellung der behaupteten Geschlechtsinkongruenz mitzuwirken.“ J17: Wirkt die antragstellende Partei
  an der Befundaufnahme nicht mit oder widersetzt sie sich einer fachärztlichen Untersuchung prinzipiell, „stellt dies keine Verletzung von Art. 8 EMRK dar“.
* **VwGH Ro 2024/01/0006, 17. 3. 2026** (Rechtssatz J01, `ECLI:AT:VWGH:2026:RO2024010006.J01`; gleichlautend Ro 2023/01/0004, Rechtssatz J01, und Ro 2023/01/0003, Rechtssatz J01): „Die Streichung, Änderung oder Berichtigung eines (binären) Geschlechtseintrags im ZPR auf Antrag der betreffenden Person hat unter der Voraussetzung zu erfolgen,
  dass das Vorliegen von Transidentität/Geschlechtsinkongruenz […] infolge einer fachmedizinischen Diagnose, dh. auf einer Grundlage eines geeigneten Sachverständigengutachtens, festgestellt wird. Eine bloße Willenserklärung zur Änderung des Geschlechtseintrags reicht für eine Streichung, Änderung oder Berichtigung eines (binären)
  Geschlechtseintrags im ZPR für sich genommen nicht aus.“ Rechtssatz J02 (Ro 2023/01/0004, `ECLI:AT:VWGH:2026:RO2023010004.J02`): „[…] Davon ausgehend ist der Eintrag "nicht-binär" im ZPR zulässig.“ Rechtssatz J03: Der Eintrag „divers“ im ZPR ist „zulässig, sofern das Vorliegen von Transidentität/Geschlechtsinkongruenz bei der antragstellenden Person auf der
  Grundlage geeigneter (medizinischer) Sachverständigengutachten nachgewiesen wird.“
* **VwGH Ra 2026/01/0095, 29. 7. 2026** (Rechtssatz L01, `ECLI:AT:VWGH:2026:RA2026010095.L01`): Die Frage, ob Transidentität/Geschlechtsinkongruenz vorliegt, ist „eine von der Personenstandsbehörde bzw. dem VwG zu klärende medizinisch-wissenschaftliche Fachfrage, die auf der Grundlage geeigneter (medizinischer) Sachverständigengutachten zu beurteilen ist“.
  Der Rechtssatz verweist auf VwGH 12. 3. 2026, Ro 2023/01/0005; auf VfGH 18. 12. 2025, E 1297/2025 verweisen die Rechtssätze von Ro 2023/01/0005 (J05, J06, J10, J11, J12, J17). Dieses Erkenntnis des VfGH und der Entscheidungstext von Ra 2026/01/0095 wurden nicht selbst gelesen (das RIS-Werkzeug liefert hier nur Rechtssätze).

## Spannungen

### Berichtigung nach § 42 Abs 3 PStG nur auf Antrag des Betroffenen, obwohl der Wortlaut keinen Antragsteller nennt
**Art:** Ergänzung

**Wortlaut:** § 42 Abs 3 PStG: „Die Berichtigung kann unter Wahrung des rechtlichen Gehörs auf Antrag oder von Amts wegen vorgenommen werden.“ (`NOR40211761`)

**Rechtsprechung:** VwGH Ra 2022/01/0044, 9. 5. 2022 (Rechtssatz L01, `ECLI:AT:VWGH:2022:RA2022010044.L01`): „Aus dem Wortlaut dieser Bestimmung (arg.: "dem Betroffenen") ergibt sich in Zusammenhalt mit den Materialien […], dass ein Antrag auf Berichtigung nach § 42 Abs. 3 PStG 2013 nur vom Betroffenen gestellt werden kann.“

**Modell:** Das Modell folgt dem VwGH: Ein Antrag auf Berichtigung ist nur zulässig, wenn ihn der Betroffene stellt (`antragZulaessig`); von Amts wegen bleibt die Berichtigung möglich (Wortlaut „oder von Amts wegen“); dass ein Dritter sie anregen kann, ist unsere Annahme, kein Teil des Rechtssatzes. `antrag_dritter_unzulaessig` zeigt den Unterschied zum bloßen Wortlaut („auf Antrag“, ohne Antragsteller).

### Das Geschlecht ist bei Transidentität nicht mehr zwingend einzutragen, und der Eintrag ist mit Gutachten änderbar
**Art:** Höchstgericht

**Wortlaut:** § 2 Abs 2 Z 3 PStG: „Allgemeine Personenstandsdaten sind: […] 3. Geschlecht;“ (`NOR40189607`); § 35 Abs 1 PStG: „Jeder im Inland eingetretene Personenstandsfall sowie Änderungen, Ergänzungen und Berichtigungen des Personenstandes sind einzutragen.“ (`NOR40257146`)

**Rechtsprechung:** VwGH Ro 2023/01/0005, 12. 3. 2026 (Rechtssätze J05 und J06, `ECLI:AT:VWGH:2026:RO2023010005.J05`): „Transidente Menschen sind durch die Regelungen des PStG 2013 nicht gezwungen, ihr Geschlecht […] anzugeben.“ und „[…] sieht sich der VwGH veranlasst, von seiner jüngeren Rechtsprechung abzugehen, wonach das Geschlecht eines Menschen verpflichtend im ZPR einzutragen ist“. Als Grund nennt der VwGH die Rechtsauffassung des VfGH im Erkenntnis vom 18. 12. 2025, E 1297/2025 (nicht selbst gelesen).

**Rechtsprechung (zuvor):** VwGH Ro 2023/01/0008, 5. 12. 2024 (Rechtssatz J05, `ECLI:AT:VWGH:2024:RO2023010008.J05`): „Eine (ersatzlose) Streichung des Eintrags des Geschlechts ist nach Maßgabe des PStG 2013 unzulässig“; und Ro 2023/01/0007, 19. 12. 2024 (Rechtssatz J01, `ECLI:AT:VWGH:2024:RO2023010007.J01`): „Diese Verpflichtung schließt eine (ersatzlose) Streichung des Geschlechts bzw. das Unterlassen einer diesbezüglichen Eintragung aus“.

**Modell:** Das Modell unterscheidet den Stand der Rechtsprechung (`Rechtsprechungsstand`): Bis zum 11. 3. 2026 war nach der im Rechtssatz J06 so bezeichneten jüngeren Rechtsprechung (Ro 2023/01/0008, Ro 2023/01/0007) das Geschlecht verpflichtend einzutragen und eine Streichung unzulässig; seit 12. 3. 2026 ist die Streichung (oder Änderung) bei festgestellter Geschlechtsinkongruenz möglich (die Rechtssätze J05 und J06 betreffen transidente Menschen; für intersexuelle Personen gilt anderes, Annahme 1) (`streichungMoeglich`, `streichung_frueher_nie_spaeter_immer_bei_inkongruenz`).

## Annahmen (Lesart)

1. **Rechtsprechungsstand:** Die Zeitgrenze 12. 3. 2026 ist das Datum der Entscheidung Ro 2023/01/0005; ob und ab wann die Änderung für Anträge gilt, die vorher gestellt wurden, wird nicht modelliert. Die Rechtssätze betreffen Personen mit Transidentität/Geschlechtsinkongruenz;
   für intersexuelle Personen (Variante der Geschlechtsentwicklung) gilt nach den Rechtssätzen früherer Entscheidungen (VwGH Ro 2018/01/0015, VfGH E 2918/2016, im Rechtssatz J03 nur erwähnt) anderes; sie sind nicht modelliert.
2. **Das Gutachten (`Option Bool`):** `none`: noch kein Gutachten; `some true`: das Gutachten bejaht die Geschlechtsinkongruenz; `some false`: es verneint sie. Die Gutachtenfrage ist eine Fachfrage (Ra 2026/01/0095); wie die Behörde das Gutachten würdigt, bleibt außerhalb des Modells.
3. **„Unrichtig“ (§§ 41, 42):** Ob eine Eintragung unrichtig ist, ist Parameter; die Abgrenzung der Berichtigung (unrichtig von Anfang an) von der Änderung (unrichtig geworden) ist die Wortfolge des Gesetzes.

## Befunde

* **Berichtigung oder Änderung (`korrektur_beispiele`):** Eine von Anfang an unrichtige Eintragung ist zu berichtigen (§ 42 Abs 1), eine später unrichtig gewordene zu ändern (§ 41 Abs 1), eine unvollständige zu ergänzen, sobald der Sachverhalt ermittelt ist (§ 41 Abs 2). Die Berichtigung ist dem Betroffenen mitzuteilen (Abs 5).
* **Wer berichtigt (`berichtigung_zustaendig_beispiele`):** Die Behörde, die die unrichtige Eintragung vorgenommen hat; offenkundige Schreibfehler kann jede Behörde berichtigen, auch ohne Einbindung des Betroffenen.
* **Beweiskraft (`beweiskraft_beispiele`):** Die Eintragung zu den allgemeinen und besonderen Personenstandsdaten begründet vollen Beweis im Sinne des § 292 Abs 1 ZPO, nicht aber zur Staatsangehörigkeit; Verfahrenshinweise begründen keinen Beweis in diesem Sinn. Das heißt nicht, dass der Gegenbeweis ausgeschlossen ist (§ 292 Abs 2 ZPO ist nicht modelliert).
* **Geschlechtseintrag (`erledigung_beispiele`, `willenserklaerung_genuegt_nicht`):** Ohne Gutachten ist die Änderung nie durchzuführen, auch wenn die Person es erklärt (nach VwGH Ro 2023/01/0005, J11): Die Behörde hat das Gutachten einzuholen (amtswegige Ermittlung, J12), die Beweislast liegt nach J12 nicht bei der antragstellenden Person, diese muss aber mitwirken (J15). Verweigert sie die Mitwirkung und liegt kein Gutachten vor, kann
  die Änderung nicht durchgeführt werden (J17); das ist nach dem VwGH kein Verstoß gegen Art 8 EMRK.

## Nicht modelliert

* Die Rechtsfolgen der Änderung für Namen und Familienstand, die Mitteilung an andere Behörden (§ 48), die Zuständigkeit für Berichtigungen bei Eintragungen, die eine andere Behörde vorgenommen hat, das rechtliche Gehör, Bescheid und Beschwerde (§ 4: Landesverwaltungsgericht), die Gegenbeweisregel des § 292 Abs 2 ZPO.
* Intersexuelle Personen (Variante der Geschlechtsentwicklung) und die älteren Entscheidungen VfGH E 2918/2016 und VwGH Ro 2018/01/0015 (im RS J03 erwähnt, nicht gelesen), Namensänderung nach Geschlechtsänderung (§ 93a Abs 3 ABGB), Abstammung (Mutter, Vater).
* Der Vorbehalt in J10 („soweit das entscheidende Organ über das erforderliche besondere Fachwissen nicht selbst verfügt“): Das Modell verlangt für die Änderung stets ein Gutachten (J01, J11); ob das entscheidende Organ ausnahmsweise selbst über das Fachwissen verfügen kann, ist nicht modelliert und nicht entschieden. Welche Fachrichtungen Gutachten erstellen und wie viele Gutachten nötig sind (J10: „psychiatrische, klinisch-psychologische, urologisch-gynäkologische und/oder endokrinologische Fachexpertisen in Betracht“): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PStG.Berichtigung

open AustrianLawLean.PStG.Zustaendigkeit (Gemeinde)

/-! ## Beweiskraft (§ 39, § 40 Abs 3 PStG) -/

/-- Teile einer Eintragung im Personenstandsregister. -/
inductive Eintragungsteil where
  /-- Allgemeine Personenstandsdaten ohne die Staatsangehörigkeit (§ 2 Abs 2). -/
  | allgemeineOhneStaatsangehoerigkeit
  /-- Die Staatsangehörigkeit (§ 2 Abs 2 Z 8). -/
  | staatsangehoerigkeit
  /-- Besondere Personenstandsdaten (§ 2 Abs 3 bis 6). -/
  | besondere
  /-- Sonstige Personenstandsdaten (§ 2 Abs 7). -/
  | sonstige
  /-- Verfahrenshinweise (§ 39). -/
  | verfahrenshinweis
  deriving DecidableEq, Repr

/-- Beweiskraft im Sinne des § 292 Abs 1 ZPO. -/
inductive Beweiskraft where
  /-- Die Eintragung begründet vollen Beweis (§ 40 Abs 3). -/
  | vollerBeweis
  /-- Kein voller Beweis im Sinne des § 292 Abs 1 ZPO (Staatsangehörigkeit, § 40 Abs 3; Verfahrenshinweise, § 39). -/
  | keinVollerBeweis
  /-- §§ 39, 40 Abs 3 sagen dazu nichts (sonstige Personenstandsdaten). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 39, § 40 Abs 3 PStG: Beweiskraft des Teils einer Eintragung. -/
def beweiskraft : Eintragungsteil → Beweiskraft
  | .allgemeineOhneStaatsangehoerigkeit => .vollerBeweis
  | .besondere => .vollerBeweis
  | .staatsangehoerigkeit => .keinVollerBeweis
  | .verfahrenshinweis => .keinVollerBeweis
  | .sonstige => .nichtGeregelt

/-! ## Änderung, Ergänzung, Berichtigung (§§ 41, 42 PStG) -/

/-- Was die Personenstandsbehörde mit der Eintragung zu tun hat. -/
inductive Korrektur where
  /-- Berichtigen (§ 42 Abs 1): bereits zur Zeit der Eintragung unrichtig. -/
  | berichtigen
  /-- Ändern (§ 41 Abs 1): nach der Eintragung unrichtig geworden. -/
  | aendern
  /-- Ergänzen (§ 41 Abs 2): unvollständig, der vollständige Sachverhalt ist ermittelt. -/
  | ergaenzen
  /-- Nach §§ 41 und 42 nichts zu tun. -/
  | keine
  deriving DecidableEq, Repr

/-- §§ 41, 42 PStG: Was ist zu tun? `unrichtigSeitEintragung`: schon bei der Eintragung unrichtig; `unrichtigGeworden`: nach der Eintragung unrichtig geworden; `unvollstaendig` und `sachverhaltErmittelt`: für die Ergänzung. -/
def korrektur (unrichtigSeitEintragung unrichtigGeworden unvollstaendig sachverhaltErmittelt : Bool) : Korrektur :=
  if unrichtigSeitEintragung then .berichtigen
  else if unrichtigGeworden then .aendern
  else if unvollstaendig && sachverhaltErmittelt then .ergaenzen
  else .keine

/-- § 42 Abs 2 und 4 PStG: Darf die Behörde `behoerde` die Eintragung berichtigen? Die Behörde, die sie vorgenommen hat (`eintragende`); bei einem offenkundigen Schreibfehler jede Behörde. -/
def darfBerichtigen (behoerde eintragende : Gemeinde) (offenkundigerSchreibfehler : Bool) : Bool :=
  behoerde == eintragende || offenkundigerSchreibfehler

/-- Wer einen Antrag auf Berichtigung stellt. -/
inductive Antragsteller where
  /-- Die Person, auf die sich die Eintragung bezieht (§ 52 Abs 1). -/
  | betroffener
  /-- Eine andere Person (etwa ein Angehöriger). -/
  | dritter
  deriving DecidableEq, Repr

/-- § 42 Abs 3 PStG nach VwGH Ra 2022/01/0044 (Rechtssatz L01): Ein Antrag auf Berichtigung kann nur vom Betroffenen gestellt werden (siehe Spannungen). Die Berichtigung von Amts wegen bleibt unberührt. -/
def antragZulaessig : Antragsteller → Bool
  | .betroffener => true
  | .dritter => false

/-! ## Geschlechtseintrag (§§ 2, 35, 36, 40 bis 42 PStG nach der Rechtsprechung 2026) -/

/-- Die Erledigung eines Antrags auf Streichung, Änderung oder Berichtigung des (binären) Geschlechtseintrags im ZPR. -/
inductive Erledigung where
  /-- Die Streichung, Änderung oder Berichtigung ist durchzuführen: Das Gutachten bejaht die Geschlechtsinkongruenz. -/
  | aenderungDurchfuehren
  /-- Es liegt kein Gutachten vor: Die Behörde hat es einzuholen (die Beweislast liegt nach J12 nicht bei der antragstellenden Person; sie muss mitwirken, J15). -/
  | gutachtenEinholen
  /-- Das Gutachten verneint die Geschlechtsinkongruenz: Die Voraussetzung ist nicht erfüllt. -/
  | voraussetzungNichtErfuellt
  /-- Es liegt kein Gutachten vor, und die antragstellende Person verweigert die Mitwirkung: Die Änderung kann nicht durchgeführt werden (kein Verstoß gegen Art 8 EMRK). -/
  | nichtDurchfuehrbarMitwirkungVerweigert
  deriving DecidableEq, Repr

/-- Rechtsprechung des VwGH zum Geschlechtseintrag: Stand vor und nach dem 12. 3. 2026 (siehe Spannungen). -/
inductive Rechtsprechungsstand where
  /-- Bis 11. 3. 2026: Das Geschlecht ist nach der Rechtsprechung (VwGH Ro 2023/01/0008) verpflichtend einzutragen. -/
  | bis_11_3_2026
  /-- Seit 12. 3. 2026: VwGH Ro 2023/01/0005 und folgende. -/
  | seit_12_3_2026
  deriving DecidableEq, Repr

/-- Rechtssätze zu VwGH Ro 2023/01/0005, 0004, 0003 und Ro 2024/01/0006: Erledigung des Antrags. `gutachten`: `none` noch keines; `some true` bejaht; `some false` verneint. Eine bloße Willenserklärung kommt nicht vor: sie ändert das Ergebnis nicht. -/
def erledigung (gutachten : Option Bool) (mitwirkungVerweigert : Bool) : Erledigung :=
  match gutachten with
  | some true => .aenderungDurchfuehren
  | some false => .voraussetzungNichtErfuellt
  | none => if mitwirkungVerweigert then .nichtDurchfuehrbarMitwirkungVerweigert else .gutachtenEinholen

/-- Ist die Streichung des Geschlechtseintrags (kein Geschlecht im ZPR) möglich? Bis 11. 3. 2026 nach der damaligen Rechtsprechung nicht (Schluss aus der Pflicht zur Eintragung); seit 12. 3. 2026 bei festgestellter Geschlechtsinkongruenz. -/
def streichungMoeglich (r : Rechtsprechungsstand) (inkongruenzFestgestellt : Bool) : Bool :=
  match r with
  | .bis_11_3_2026 => false
  | .seit_12_3_2026 => inkongruenzFestgestellt

/-! ## Sätze -/

/-- § 39, § 40 Abs 3: Alle Ausgänge von `beweiskraft`. -/
theorem beweiskraft_beispiele :
    beweiskraft .allgemeineOhneStaatsangehoerigkeit = .vollerBeweis ∧
    beweiskraft .besondere = .vollerBeweis ∧
    beweiskraft .staatsangehoerigkeit = .keinVollerBeweis ∧
    beweiskraft .verfahrenshinweis = .keinVollerBeweis ∧
    beweiskraft .sonstige = .nichtGeregelt := by
  decide

/-- §§ 41, 42: Alle Ausgänge von `korrektur`. Eine von Anfang an unrichtige Eintragung ist zu berichtigen, auch wenn sie später noch unrichtiger wurde. -/
theorem korrektur_beispiele :
    korrektur true false false false = .berichtigen ∧
    korrektur true true false false = .berichtigen ∧
    korrektur false true false false = .aendern ∧
    korrektur false false true true = .ergaenzen ∧
    korrektur false false true false = .keine ∧
    korrektur false false false false = .keine := by
  decide

/-- § 42 Abs 2 und 4: Die eintragende Behörde darf immer berichtigen; eine andere nur bei einem offenkundigen Schreibfehler. -/
theorem berichtigung_zustaendig_beispiele :
    darfBerichtigen "Graz" "Graz" false = true ∧
    darfBerichtigen "Wien" "Graz" false = false ∧
    darfBerichtigen "Wien" "Graz" true = true := by
  decide

/-- Spannung zu § 42 Abs 3: Der Wortlaut nennt keinen Antragsteller; nach dem VwGH kann den Antrag nur der Betroffene stellen. -/
theorem antrag_dritter_unzulaessig :
    antragZulaessig .betroffener = true ∧ antragZulaessig .dritter = false := by
  decide

/-- Eine bloße Willenserklärung der Person ändert das Ergebnis nicht (Ro 2023/01/0005, Rechtssätze J11 und Ro 2024/01/0006 J01): Ohne Gutachten wird nie geändert, mit oder ohne Mitwirkung. -/
theorem willenserklaerung_genuegt_nicht (verweigert : Bool) :
    erledigung none verweigert ≠ .aenderungDurchfuehren := by
  cases verweigert <;> simp [erledigung]

/-- Geschlechtseintrag: Alle Ausgänge von `erledigung`. -/
theorem erledigung_beispiele :
    erledigung (some true) false = .aenderungDurchfuehren ∧
    erledigung (some false) false = .voraussetzungNichtErfuellt ∧
    erledigung none false = .gutachtenEinholen ∧
    erledigung none true = .nichtDurchfuehrbarMitwirkungVerweigert ∧
    erledigung (some true) true = .aenderungDurchfuehren := by
  decide

/-- Im Modell wird die Änderung genau dann durchgeführt, wenn ein bejahendes Gutachten vorliegt. Die Rechtssätze nennen das Gutachten als Voraussetzung („hat unter der Voraussetzung zu erfolgen“, Ro 2024/01/0006 J01; J11: eine bloße Willenserklärung genügt nicht), also als notwendig; dass es auch hinreicht, ist Modellannahme (weitere Voraussetzungen wie die Antragsberechtigung sind nicht modelliert). -/
theorem aenderung_iff_bejahendes_gutachten (g : Option Bool) (v : Bool) :
    erledigung g v = .aenderungDurchfuehren ↔ g = some true := by
  cases g with
  | none => cases v <;> simp [erledigung]
  | some b => cases b <;> simp [erledigung]

/-- Spannung: Vor dem 12. 3. 2026 war die Streichung nach dem Modell nie möglich, seither bei festgestellter Inkongruenz (Unterschied an einem Beispiel). -/
theorem streichung_frueher_nie_spaeter_immer_bei_inkongruenz :
    streichungMoeglich .bis_11_3_2026 true = false ∧
    streichungMoeglich .seit_12_3_2026 true = true ∧
    streichungMoeglich .seit_12_3_2026 false = false := by
  decide

end AustrianLawLean.PStG.Berichtigung
