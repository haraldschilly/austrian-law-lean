import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EisbG.Genehmigung

/-!
# Eisenbahnrechtliche Baugenehmigung: Antrag, Verfahren, Parteien, Voraussetzungen, Ausführungsfrist, Aufhebung (§§ 31a bis 31h EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 31a (`NOR40158454`), § 31b (`NOR40078958`), § 31c (`NOR40078959`), § 31d (`NOR40078960`), § 31e (`NOR40078961`), § 31f (`NOR40241082`), § 31g (`NOR40078963`), § 31h (`NOR40134625`).

* **Wann eine Baugenehmigung nötig ist,** rechnet `EisbG/Genehmigung.lean` (§§ 31, 36).
* **Der Bauentwurf** liegt vor der Verhandlung zwei bis sechs Wochen in den betroffenen Gemeinden auf; bei dringenden öffentlichen Interessen kann die Behörde auf fünf Tage abkürzen.
* **Partei** sind der Bauwerber, die Eigentümer und dinglich Berechtigten der betroffenen Liegenschaften, Wasser- und Bergwerksberechtigte. Betroffen ist eine Liegenschaft, die gebraucht wird oder im Bauverbots-, Feuer- oder Gefährdungsbereich liegt.
* **Genehmigt wird,** wenn das Vorhaben dem Stand der Technik beim Antrag entspricht und öffentliche Interessen und eingewendete Rechte nicht verletzt werden oder der Vorteil für die Öffentlichkeit größer ist als der Nachteil.
* **Wird die Baugenehmigung vom Höchstgericht aufgehoben,** darf höchstens ein Jahr weitergebaut werden.

## Rechtsprechung

Abfrage am 2. Jänner 2027, RIS-Rechtssätze zu den Normen `EisenbahnG 1957 §31`, `§31a` bis `§31h` (VwGH, VfGH) und `EisbG §…` (OGH). Ältere Entscheidungen zu den früheren §§ 32 bis 36 sind vergleichbar, wo der Wortlaut entspricht.

* **Partei** (VwGH Ra 2022/03/0044, `ECLI:AT:VWGH:2022:RA2022030044.L06`): Eigentümer betroffener Liegenschaften sind die in Anspruch genommenen, die im Bauverbots- oder Feuerbereich und die im Gefährdungsbereich beschränkten. Der Bauverbotsbereich verlangt eine Lage höchstens 12 m vom konkreten Vorhaben (VwGH 2009/03/0090, `ECLI:AT:VWGH:2011:2009030090.X02`). Befürchtete Schäden am eigenen Grundstück, etwa Setzungsrisse, »können Parteistellung« begründen (VwGH Ra 2018/03/0073, `ECLI:AT:VWGH:2018:RA2018030073.L06`; `parteiNach31e` gibt dann `offen`). Die Stellungnahme einer Gemeinde nach § 31d begründet keine Parteistellung (VwGH Ro 2014/03/0034, `ECLI:AT:VWGH:2014:RO2014030034.J03`).
* **Was eine Partei einwenden kann** (VwGH 2010/03/0018, `ECLI:AT:VWGH:2012:2010030018.X01`): nur unmittelbare Beeinträchtigungen eigener subjektiv öffentlicher Rechte; eine schlechtere Straßenanbindung oder eine befürchtete Wertminderung zählen nicht (X02; VwGH 2012/03/0003, `ECLI:AT:VWGH:2014:2012030003.X07`). Sie kann eine für sie weniger nachteilige Ausführung einwenden (VwGH 2011/03/0160, `ECLI:AT:VWGH:2013:2011030160.X56`), nicht aber eine andere Trasse (VwGH 2012/03/0003 RS 8). Das Überwiegen der öffentlichen Interessen verlangt eine sachverhaltsbezogene Auseinandersetzung mit dem konkreten Vorbringen (VfGH B1965/06, `ECLI:AT:VFGH:2007:B1965.2006`, zum früheren § 35 Abs 3; nicht gerechnet). Leben und Gesundheit schützt die Behörde von Amts wegen durch Auflagen (VwGH Ro 2024/03/0005, `ECLI:AT:VWGH:2026:RO2024030005.J15`).
* **Grundzustimmung** (VwGH Ro 2014/03/0034, `ECLI:AT:VWGH:2014:RO2014030034.J01`): Die Zustimmung des Grundeigentümers zum Eigentumsübergang ist keine Voraussetzung der Genehmigung.
* **Gutachten** (VwGH 2011/03/0160, `ECLI:AT:VWGH:2013:2011030160.X01`): Der Kreis der Gutachter ist abschließend; sie dürfen sich keiner anderen bedienen. Das Gutachten ist ein Privatgutachten und von der Behörde zu prüfen; die frühere Richtigkeitsvermutung hat der VfGH aufgehoben (VfGH G118/2012, `ECLI:AT:VFGH:2013:G118.2012`).
* **Sicherungstechnik nach § 36 Abs 3** (VwGH Ra 2023/03/0140, `ECLI:AT:VWGH:2024:RA2023030140.L04`): Auch als Teil eines Gesamtvorhabens werden die Voraussetzungen des § 31f für sie nicht geprüft.
* **Fristverlängerung** (VwGH 2013/03/0022, `ECLI:AT:VWGH:2014:2013030022.X02`): nur aus Gründen, die mit der Ausführung notwendig zusammenhängen (`verlaengerungMoeglich`).

Nicht übernommen: Entscheidungen zum Enteignungsverfahren und zur Rückübereignung, zur Bindungswirkung, zur dinglichen Wirkung, zu UVP, Trassenverordnung und Lärmgrenzwerten, zur Änderungsgenehmigung vor Bauausführung (VwGH Ra 2020/03/0054 L13), zu Ladung und Zustellung und zu Landesrecht; sie betreffen keine hier gerechnete Frage.

## Annahmen

* § 31g Satz 2: „rechtzeitig“ heißt der Antrag bis zum Ende der Frist; ein freier letzter Tag bleibt offen.
* § 31h Abs 1: Das Jahr läuft ab dem Tag, an dem die Aufhebung wirksam wird. Das Gesetz nennt den Beginn nicht ausdrücklich.

## Nicht modelliert

* @nicht-modelliert 10011302/p31b/abs2: Verordnungsermächtigung zu den erforderlichen Unterlagen.
* @nicht-modelliert 10011302/p31a/abs3: Ermessen der Behörde über die Zahl der Bauentwurfsausfertigungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31a bis 31h EisbG: Antrag, Auflage, Parteien, Genehmigungsvoraussetzungen, Ausführungsfrist, Weiterbau nach Aufhebung | `eisbg_partei_nur_mit_betroffener_liegenschaft`, `eisbg_genehmigung_interessenabwaegung`, `eisbg_weiterbau_hoechstens_ein_jahr`

namespace AustrianLawLean.EisbG.Baugenehmigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Antrag und Gutachten (§ 31a) -/

/-- Wer ein Gutachten erstatten darf (§ 31a Abs 2, § 32a Abs 6, § 33a Abs 2). Das Merkmal ist je Gruppe „im Rahmen“ der Befugnis. -/
inductive Gutachter where
  | anstaltBundLand
  | konformitaetsstelle (imUmfang : Bool)
  | ziviltechniker (imUmfang : Bool)
  | technischesBuero (imUmfang : Bool)
  | beeideterGutachter (fuerDieseArtBeeidet : Bool)
  /-- § 32a Abs 6 Z 6: Person aus einem anderen EU-, EWR-Staat oder der Schweiz, dort für Zulassungsgutachten bestellbar. -/
  | auslaendischerFahrzeugGutachter (dortBestellbar : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- Gehört die Person zum Kreis der § 31a Abs 2 Z 1 bis 5? Die ausländischen Fahrzeuggutachter gehören nicht dazu. -/
def imKreis31a : Gutachter → Bool
  | .anstaltBundLand => true
  | .konformitaetsstelle r | .ziviltechniker r | .technischesBuero r | .beeideterGutachter r => r
  | .auslaendischerFahrzeugGutachter _ | .sonstige => false

/-- § 31a Abs 2: Darf die Person das Gutachten erstatten? Sie darf nicht mit der Planung betraut gewesen sein und keine Umstände dürfen Unbefangenheit oder Fachkunde in Zweifel ziehen.
    * @key 10011302/p31a/abs2/satz1
    * @key 10011302/p31a/abs2/z1
    * @key 10011302/p31a/abs2/z2
    * @key 10011302/p31a/abs2/z3
    * @key 10011302/p31a/abs2/z4
    * @key 10011302/p31a/abs2/z5 -/
def sachverstaendiger (g : Gutachter) (mitPlanungBetraut : Bool) (zweifelAnBefangenheitOderFachkunde : Wertung) : Wertung :=
  und (.ofBool (imKreis31a g && !mitPlanungBetraut)) (nicht zweifelAnBefangenheitOderFachkunde)

example : sachverstaendiger .anstaltBundLand false .nein = .ja ∧ sachverstaendiger (.ziviltechniker true) false .nein = .ja ∧
    sachverstaendiger (.konformitaetsstelle false) false .nein = .nein ∧ sachverstaendiger (.technischesBuero true) true .nein = .nein ∧
    sachverstaendiger (.beeideterGutachter true) false .ja = .nein ∧ sachverstaendiger .sonstige false .nein = .nein ∧
    sachverstaendiger .anstaltBundLand false .offen = .offen ∧ sachverstaendiger (.auslaendischerFahrzeugGutachter true) false .nein = .nein := by decide

/-- Was dem Antrag beizugeben ist. -/
inductive Antragsbeilage where
  /-- Bauentwurf in dreifacher Ausfertigung. -/
  | bauentwurf
  /-- Gutachten zum Stand der Technik und Arbeitnehmerschutz, zusammen über alle projektrelevanten Fachgebiete. -/
  | gutachten
  /-- Nur ein Gutachten über alle Fachgebiete (Hauptbahn, allein oder mit vernetzter Nebenbahn). -/
  | nurEinGesamtgutachten
  /-- Allgemein verständliche Zusammenfassung (mehrere Sachverständige am Gesamtgutachten). -/
  | zusammenfassung
  /-- Vorkehrungen zu beantragten Abweichungen vom Stand der Technik. -/
  | vorkehrungenAbweichung
  deriving DecidableEq, Repr

/-- § 31a Abs 1: Was gehört zum Antrag? `hauptbahnBetroffen`: Das Vorhaben betrifft eine Hauptbahn allein oder über sie hinaus auch eine vernetzte Nebenbahn.
    * @key 10011302/p31a/abs1/satz1
    * @key 10011302/p31a/abs1/satz2
    * @key 10011302/p31a/abs1/satz3
    * @key 10011302/p31a/abs1/satz4 -/
def beilagen (abweichungBeantragt hauptbahnBetroffen mehrereSachverstaendige : Bool) : List Antragsbeilage :=
  [.bauentwurf] ++ (if abweichungBeantragt then [.vorkehrungenAbweichung] else []) ++
  (if hauptbahnBetroffen then [.nurEinGesamtgutachten] ++ (if mehrereSachverstaendige then [.zusammenfassung] else []) else [.gutachten])

example : beilagen false false true = [.bauentwurf, .gutachten] ∧ beilagen true true true =
      [.bauentwurf, .vorkehrungenAbweichung, .nurEinGesamtgutachten, .zusammenfassung] ∧
    beilagen false true false = [.bauentwurf, .nurEinGesamtgutachten] := by decide

/-! ## Bauentwurf, Auflage, Stellungnahmen (§§ 31b bis 31d) -/

/-- Was aus dem Bauentwurf mindestens ersichtlich sein muss (§ 31b Abs 1, „insbesondere“). -/
inductive Bauentwurfsinhalt where
  /-- Z 1: Lage der Anlagen und der nahen Bauten, Verkehrsanlagen, Wasserläufe und Leitungen. -/
  | lage
  /-- Z 2: Bau- und Betriebsprogramm. -/
  | bauUndBetriebsprogramm
  /-- Z 3: erhebliche Auswirkungen auf die Umgebung. -/
  | auswirkungen
  /-- Z 4: betroffene Liegenschaften, Eigentümer, dinglich, Wasser- und Bergwerksberechtigte. -/
  | betroffene
  deriving DecidableEq, Repr

/-- § 31b Abs 1: Welche Angaben fehlen? Weitere können verlangt sein.
    * @key 10011302/p31b/abs1/satz1
    * @key 10011302/p31b/abs1/z1
    * @key 10011302/p31b/abs1/z2
    * @key 10011302/p31b/abs1/z3
    * @key 10011302/p31b/abs1/z4 -/
def fehlenderInhalt (vorhanden : List Bauentwurfsinhalt) : List Bauentwurfsinhalt :=
  [.lage, .bauUndBetriebsprogramm, .auswirkungen, .betroffene].filter (fun i => !vorhanden.contains i)

example : fehlenderInhalt [] = [.lage, .bauUndBetriebsprogramm, .auswirkungen, .betroffene] ∧
    fehlenderInhalt [.lage, .auswirkungen] = [.bauUndBetriebsprogramm, .betroffene] ∧
    fehlenderInhalt [.lage, .bauUndBetriebsprogramm, .auswirkungen, .betroffene] = [] := by decide

/-- § 31c: Ist die Dauer der Auflage (in Tagen) zulässig? Mindestens zwei und höchstens sechs Wochen; aus dringenden öffentlichen Interessen bis auf fünf Tage abkürzbar.
    * @key 10011302/p31c/t1/satz1
    * @key 10011302/p31c/t1/satz2 -/
def auflagedauerZulaessig (tage : Nat) (dringendesOeffentlichesInteresse : Wertung) : Wertung :=
  if 42 < tage then .nein else if 14 ≤ tage then .ja else if 5 ≤ tage then dringendesOeffentlichesInteresse else .nein

/-- Grenzen: 14 und 42 Tage gehen, 43 nicht; 13 oder 5 nur bei Dringlichkeit, 4 nie. -/
example : auflagedauerZulaessig 14 .nein = .ja ∧ auflagedauerZulaessig 42 .nein = .ja ∧ auflagedauerZulaessig 43 .ja = .nein ∧
    auflagedauerZulaessig 13 .nein = .nein ∧ auflagedauerZulaessig 13 .ja = .ja ∧ auflagedauerZulaessig 5 .ja = .ja ∧
    auflagedauerZulaessig 4 .ja = .nein ∧ auflagedauerZulaessig 5 .offen = .offen := by decide

/-- Wem Gelegenheit zur Stellungnahme zu geben ist. -/
inductive Dienststelle where
  | bund
  | land
  /-- Die Gemeinde nimmt im eigenen Wirkungsbereich Stellung. -/
  | gemeinde
  deriving DecidableEq, Repr

/-- § 31d: Gelegenheit zur Stellungnahme erhalten die zuständigen Dienststellen, deren Interessen berührt sind.
    * @key 10011302/p31d/t1/satz1
    * @key 10011302/p31d/t1/satz2 -/
def stellungnahmeGelegenheit (bundBeruehrt landBeruehrt gemeindeBeruehrt : Bool) : List Dienststelle :=
  (if bundBeruehrt then [.bund] else []) ++ (if landBeruehrt then [.land] else []) ++ (if gemeindeBeruehrt then [.gemeinde] else [])

example : stellungnahmeGelegenheit true true true = [.bund, .land, .gemeinde] ∧ stellungnahmeGelegenheit false false true = [.gemeinde] ∧
    stellungnahmeGelegenheit false false false = [] := by decide

/-! ## Parteien (§ 31e) -/

/-- Wie eine Liegenschaft vom Vorhaben betroffen ist. -/
structure Liegenschaft where
  /-- Durch den Bau selbst in Anspruch genommen. -/
  durchBauInAnspruchGenommen : Bool
  /-- Kommt in den Bauverbotsbereich zu liegen. -/
  imBauverbotsbereich : Bool
  /-- Kommt in den Feuerbereich zu liegen. -/
  imFeuerbereich : Bool
  /-- Muss wegen ihrer Lage im Gefährdungsbereich verändert oder beschränkt werden. -/
  aenderungOderBeschraenkungImGefaehrdungsbereich : Bool
  deriving DecidableEq, Repr

/-- § 31e Satz 2: Ist die Liegenschaft „betroffen“?
    * @key 10011302/p31e/t1/satz2 -/
def betroffen (l : Liegenschaft) : Bool :=
  l.durchBauInAnspruchGenommen || l.imBauverbotsbereich || l.imFeuerbereich || l.aenderungOderBeschraenkungImGefaehrdungsbereich

/-- Die Rolle der Person. -/
inductive Rolle where
  | bauwerber
  | eigentuemer
  | dinglichBerechtigter
  /-- Träger einer rechtmäßig geübten Wassernutzung, deren Berührung durch das Vorhaben nicht von vornherein ausgeschlossen ist (VwGH 95/03/0338, zum früheren § 34 Abs 4). -/
  | wasserberechtigter
  | bergwerksberechtigter
  /-- Nur Nachbar oder Anrainer ohne eine dieser Rollen. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 31e: Ist die Person Partei? Eigentümer und dinglich Berechtigte jeder betroffenen Liegenschaft, Wasser- und Bergwerksberechtigte. Bei nicht betroffener Liegenschaft ist es `offen`, wenn Schäden am eigenen Grundstück zu befürchten sind: Solche Schäden können Parteistellung begründen (VwGH Ra 2018/03/0073). `nein` heißt: § 31e gibt die Parteistellung nicht; andere Rechtsgrundlagen sind nicht geprüft.
    * @key 10011302/p31e/t1/satz1 -/
def parteiNach31e (r : Rolle) (l : Liegenschaft) (schaedenAmGrundstueckZuBefuerchten : Bool) : Wertung :=
  match r with
  | .bauwerber | .wasserberechtigter | .bergwerksberechtigter => .ja
  | .eigentuemer | .dinglichBerechtigter => if betroffen l then .ja else if schaedenAmGrundstueckZuBefuerchten then .offen else .nein
  | .sonstiger => .nein

/-- **Nachbar ist nicht schon Partei:** Ohne betroffene Liegenschaft und ohne befürchtete Schäden keine Parteistellung als Eigentümer, und wer nur Nachbar ist, ist es nach § 31e nicht. -/
theorem eisbg_partei_nur_mit_betroffener_liegenschaft :
    parteiNach31e .eigentuemer ⟨false, false, false, false⟩ false = .nein ∧ parteiNach31e .eigentuemer ⟨true, false, false, false⟩ false = .ja ∧
    parteiNach31e .eigentuemer ⟨false, true, false, false⟩ false = .ja ∧ parteiNach31e .dinglichBerechtigter ⟨false, false, true, false⟩ false = .ja ∧
    parteiNach31e .eigentuemer ⟨false, false, false, true⟩ false = .ja ∧ parteiNach31e .sonstiger ⟨true, true, true, true⟩ true = .nein ∧
    parteiNach31e .dinglichBerechtigter ⟨false, false, false, false⟩ false = .nein ∧ parteiNach31e .bauwerber ⟨false, false, false, false⟩ false = .ja ∧
    parteiNach31e .wasserberechtigter ⟨false, false, false, false⟩ false = .ja ∧ parteiNach31e .bergwerksberechtigter ⟨false, false, false, false⟩ false = .ja ∧
    parteiNach31e .eigentuemer ⟨false, false, false, false⟩ true = .offen := by
  decide

/-! ## Genehmigungsvoraussetzungen (§ 31f) -/

/-- Abs 1 Z 1 „zum Zeitpunkt der Einbringung des verfahrenseinleitenden Antrages“: Zählt eine Änderung des Standes der Technik an diesem Tag? Spätere nicht, frühere ja, am selben Tag `offen`. -/
def standAenderungZaehlt (antragEingebracht aenderung : Datum) : Wertung :=
  if Datum.lt aenderung antragEingebracht then .ja else if aenderung = antragEingebracht then .offen else .nein

example : standAenderungZaehlt ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .ja ∧ standAenderungZaehlt ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    standAenderungZaehlt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- Die Tatsachen der Genehmigung. Z 3 ist für jede Partei, die Rechte einwendet, gesondert zu prüfen; die Felder betreffen eine Partei. -/
structure Vorhabenspruefung where
  /-- Z 1: Das Vorhaben entspricht dem Stand der Technik beim Antrag. -/
  standDerTechnik : Wertung
  /-- Abs 3: Abweichung vom Stand der Technik beantragt und ein Ausnahmefall. -/
  beantragteAbweichungImAusnahmefall : Bool
  /-- Abs 3: Sicherheit und Ordnung sind durch Vorkehrungen auf andere Weise gewährleistet. -/
  andersGewaehrleistet : Wertung
  /-- Z 2: Interessen von Bund, Ländern oder Gemeinden werden verletzt. -/
  oeffentlicheInteressenVerletzt : Wertung
  /-- Z 2: Der Vorteil für die Öffentlichkeit ist größer als der Nachteil aus dieser Verletzung. -/
  vorteilGroesserAlsNachteilOeffentlich : Wertung
  /-- Z 3: Die Partei hat subjektiv öffentliche Rechte eingewendet. -/
  rechtEingewendet : Bool
  /-- Z 3: Das eingewendete Recht wird verletzt. -/
  rechtVerletzt : Wertung
  /-- Z 3: Der Vorteil für die Öffentlichkeit ist größer als der Nachteil für die Partei. -/
  vorteilGroesserAlsNachteilPartei : Wertung
  deriving DecidableEq, Repr

/-- § 31f Abs 1 mit Abs 3: Sind die Voraussetzungen der Baugenehmigung erfüllt? `ja` heißt: sie ist (vorbehaltlich Abs 2) zu erteilen. Erteilt ist damit noch nichts.
    * @key 10011302/p31f/abs1/satz1
    * @key 10011302/p31f/abs1/z1
    * @key 10011302/p31f/abs1/z2
    * @key 10011302/p31f/abs1/z3
    * @key 10011302/p31f/abs3 -/
def voraussetzungen (v : Vorhabenspruefung) : Wertung :=
  und (oder v.standDerTechnik (und (.ofBool v.beantragteAbweichungImAusnahmefall) v.andersGewaehrleistet))
    (und (oder (nicht v.oeffentlicheInteressenVerletzt) v.vorteilGroesserAlsNachteilOeffentlich)
      (oder (.ofBool (!v.rechtEingewendet)) (oder (nicht v.rechtVerletzt) v.vorteilGroesserAlsNachteilPartei)))

/-- Ein Vorhaben ohne jede Beanstandung. -/
def muster : Vorhabenspruefung := ⟨.ja, false, .nein, .nein, .nein, false, .nein, .nein⟩

/-- **Interessen dürfen verletzt werden,** wenn der Vorteil für die Öffentlichkeit überwiegt; ein nicht eingewendetes Recht hindert nicht. -/
theorem eisbg_genehmigung_interessenabwaegung :
    voraussetzungen muster = .ja ∧ voraussetzungen { muster with standDerTechnik := .nein } = .nein ∧
    voraussetzungen { muster with standDerTechnik := .nein, beantragteAbweichungImAusnahmefall := true, andersGewaehrleistet := .ja } = .ja ∧
    voraussetzungen { muster with standDerTechnik := .nein, beantragteAbweichungImAusnahmefall := true } = .nein ∧
    voraussetzungen { muster with standDerTechnik := .nein, andersGewaehrleistet := .ja } = .nein ∧
    voraussetzungen { muster with oeffentlicheInteressenVerletzt := .ja } = .nein ∧
    voraussetzungen { muster with oeffentlicheInteressenVerletzt := .ja, vorteilGroesserAlsNachteilOeffentlich := .ja } = .ja ∧
    voraussetzungen { muster with rechtEingewendet := true, rechtVerletzt := .ja } = .nein ∧
    voraussetzungen { muster with rechtEingewendet := true, rechtVerletzt := .ja, vorteilGroesserAlsNachteilPartei := .ja } = .ja ∧
    voraussetzungen { muster with rechtVerletzt := .ja } = .ja ∧ voraussetzungen { muster with standDerTechnik := .offen } = .offen := by
  decide

/-- § 31f Abs 2: Für ein Vorhaben im Gefährdungsbereich eines Seveso-Betriebes nur, wenn der Bereich im Bauentwurf ausgewiesen ist und Vorkehrungen bewirken, dass weder schwere Unfälle ausgelöst noch ihre Folgen vergrößert werden. `imSevesoBereich` unbekannt ist `offen`.
    * @key 10011302/p31f/abs2 -/
def sevesoVoraussetzung (imSevesoBereich : Wertung) (bereichImBauentwurfAusgewiesen : Bool) (vorkehrungenWirksam : Wertung) : Wertung :=
  oder (nicht imSevesoBereich) (und (.ofBool bereichImBauentwurfAusgewiesen) vorkehrungenWirksam)

example : sevesoVoraussetzung .nein false .nein = .ja ∧ sevesoVoraussetzung .ja true .ja = .ja ∧ sevesoVoraussetzung .ja false .ja = .nein ∧
    sevesoVoraussetzung .ja true .nein = .nein ∧ sevesoVoraussetzung .offen false .nein = .offen ∧ sevesoVoraussetzung .offen true .ja = .ja := by decide

/-! ## Bauausführungsfrist (§ 31g) -/

/-- Der Stand der Genehmigung nach § 31g. -/
inductive Ausfuehrungsstand where
  /-- Die Genehmigung besteht; § 31g verlangt keine Erklärung. -/
  | aufrecht
  /-- Die Behörde hat sie für erloschen zu erklären; erloschen ist sie damit noch nicht. -/
  | fuerErloschenZuErklaeren
  /-- Für erloschen erklärt. -/
  | fuerErloschenErklaert
  | offen
  deriving DecidableEq, Repr

/-- § 31g Satz 1 und 3: Wird die Ausführungsfrist ohne zwingende Gründe nicht eingehalten, ist die Genehmigung für erloschen zu erklären; das Erlöschen tritt erst mit der Erklärung ein. `fristEingehalten` ist auch wahr, solange die Frist noch läuft (VwGH 2013/03/0022, `ECLI:AT:VWGH:2014:2013030022.X01`).
    * @key 10011302/p31g/t1/satz1
    * @key 10011302/p31g/t1/satz3 -/
def ausfuehrungsstand (fristEingehalten : Bool) (zwingendeGruende : Wertung) (fuerErloschenErklaert : Bool) : Ausfuehrungsstand :=
  if fuerErloschenErklaert then .fuerErloschenErklaert else if fristEingehalten then .aufrecht else
  match zwingendeGruende with
  | .ja => .aufrecht
  | .nein => .fuerErloschenZuErklaeren
  | .offen => .offen

example : ausfuehrungsstand true .nein false = .aufrecht ∧ ausfuehrungsstand false .ja false = .aufrecht ∧
    ausfuehrungsstand false .nein false = .fuerErloschenZuErklaeren ∧ ausfuehrungsstand false .offen false = .offen ∧
    ausfuehrungsstand false .nein true = .fuerErloschenErklaert := by decide

/-- § 31g Satz 2: Kann die Behörde die Frist auf diesen Antrag verlängern? Nur auf rechtzeitig gestellten Antrag und nur aus Gründen, die mit der Ausführung notwendig zusammenhängen (VwGH 2013/03/0022: der Wunsch, aus wirtschaftlichen Erwägungen zuzuwarten, genügt nicht); dann nach Ermessen (`offen`). `nein` heißt: Satz 2 gibt die Befugnis nicht.
    * @key 10011302/p31g/t1/satz2 -/
def verlaengerungMoeglich (antrag fristEnde : Datum) (grundAusDerAusfuehrung : Wertung) : Wertung :=
  if rechtzeitigMitOderOhneVerschiebung fristEnde antrag = .nein then .nein else
  match grundAusDerAusfuehrung with
  | .nein => .nein
  | _ => .offen

example : verlaengerungMoeglich ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ .ja = .offen ∧ verlaengerungMoeglich ⟨2027, 3, 12⟩ ⟨2027, 3, 11⟩ .ja = .nein ∧
    verlaengerungMoeglich ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ .nein = .nein ∧ verlaengerungMoeglich ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ .offen = .offen := by decide +kernel

/-! ## Weiterbau nach höchstgerichtlicher Aufhebung (§ 31h) -/

/-- Die Lage nach der Aufhebung. -/
structure Aufhebung where
  /-- Der Tag, an dem die Aufhebung des Baugenehmigungsbescheids wirksam wird. -/
  aufgehobenAm : Datum
  /-- Der Tag, an dem der Ersatzbescheid rechtskräftig wurde; `none`: noch nicht. -/
  ersatzbescheidRechtskraeftigAm : Option Datum
  /-- Abs 2: Der Beschwerde, die zur Aufhebung führte, war aufschiebende Wirkung zuerkannt. -/
  aufschiebendeWirkungZuerkannt : Bool
  deriving DecidableEq, Repr

/-- Was weitergehen soll. -/
inductive Weiterfuehrung where
  | bauOderVeraenderung
  /-- Betrieb; dafür muss die Betriebsbewilligung schon erteilt sein. -/
  | betrieb (betriebsbewilligungErteilt : Bool)
  deriving DecidableEq, Repr

/-- § 31h: Darf am Tag `heute` im Rahmen des aufgehobenen Bescheids weitergebaut, verändert oder betrieben werden? Bis zur Rechtskraft des Ersatzbescheids, längstens ein Jahr; nicht bei zuerkannter aufschiebender Wirkung. Vor der Aufhebung und am Tag der Rechtskraft `offen`. `nein` heißt: § 31h erlaubt es nicht (mehr); was ein Ersatzbescheid erlaubt, ist nicht geprüft.
    * @key 10011302/p31h/abs1
    * @key 10011302/p31h/abs2 -/
def weiterErlaubt (a : Aufhebung) (w : Weiterfuehrung) (heute : Datum) : Wertung :=
  if Datum.lt heute a.aufgehobenAm then .offen else
  if a.aufschiebendeWirkungZuerkannt || (match w with | .betrieb b => !b | .bauOderVeraenderung => false) then .nein else
  if Datum.lt (Datum.plusJahre a.aufgehobenAm 1) heute then .nein else
  match a.ersatzbescheidRechtskraeftigAm with
  | none => .ja
  | some e => if Datum.lt heute e then .ja else if heute = e then .offen else .nein

/-- Aufgehoben am 11. März 2027, ohne Ersatzbescheid. -/
def musterAufhebung : Aufhebung := ⟨⟨2027, 3, 11⟩, none, false⟩

/-- **Höchstens ein Jahr:** Am Jahrestag noch, am Tag danach nicht mehr; Betrieb nur mit Betriebsbewilligung; mit aufschiebender Wirkung gar nicht. -/
theorem eisbg_weiterbau_hoechstens_ein_jahr :
    weiterErlaubt musterAufhebung .bauOderVeraenderung ⟨2028, 3, 11⟩ = .ja ∧ weiterErlaubt musterAufhebung .bauOderVeraenderung ⟨2028, 3, 12⟩ = .nein ∧
    weiterErlaubt musterAufhebung .bauOderVeraenderung ⟨2027, 3, 10⟩ = .offen ∧ weiterErlaubt musterAufhebung .bauOderVeraenderung ⟨2027, 3, 11⟩ = .ja ∧
    weiterErlaubt musterAufhebung (.betrieb true) ⟨2027, 6, 1⟩ = .ja ∧
    weiterErlaubt musterAufhebung (.betrieb false) ⟨2027, 6, 1⟩ = .nein ∧
    weiterErlaubt { musterAufhebung with aufschiebendeWirkungZuerkannt := true } .bauOderVeraenderung ⟨2027, 6, 1⟩ = .nein ∧
    weiterErlaubt { musterAufhebung with ersatzbescheidRechtskraeftigAm := some ⟨2027, 9, 1⟩ } .bauOderVeraenderung ⟨2027, 8, 31⟩ = .ja ∧
    weiterErlaubt { musterAufhebung with ersatzbescheidRechtskraeftigAm := some ⟨2027, 9, 1⟩ } .bauOderVeraenderung ⟨2027, 9, 1⟩ = .offen ∧
    weiterErlaubt { musterAufhebung with ersatzbescheidRechtskraeftigAm := some ⟨2027, 9, 1⟩ } .bauOderVeraenderung ⟨2027, 9, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.EisbG.Baugenehmigung
