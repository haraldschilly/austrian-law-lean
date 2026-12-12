import AustrianLawLean.FreiwG.Dienste

/-!
# Träger der Freiwilligendienste: Anerkennung, Widerruf und Zuwendung zum Taschengeld (§§ 8, 9, 24, 27 FreiwG)

Freiwilligengesetz (FreiwG), BGBl. I Nr. 17/2012, Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am
11. Dezember 2026, CC BY 4.0. § 8 (`NOR40254764`), § 9 (`NOR40254765`), § 21 (`NOR40254775`), § 24
(`NOR40254777`), § 27 (`NOR40254799`), alle ab 1. 9. 2023.

Zitate:
* **§ 8 Abs 1 FreiwG:** „Gemeinnützige Träger der freien Wohlfahrtspflege oder andere gemeinnützige, nicht auf Gewinn
  orientierte juristische Personen privaten Rechts mit Sitz im Inland sind auf Antrag mit Bescheid des
  Bundesministers bzw. der Bundesministerin für Soziales, Gesundheit, Pflege und Konsumentenschutz als Träger des
  Freiwilligen Sozialjahres anzuerkennen; die Anerkennung kann befristet oder unbefristet erfolgen. Voraussetzungen
  für die Anerkennung als Träger sind: 1. die fachlichen und wirtschaftlichen Voraussetzungen zur Organisation des
  Freiwilligen Sozialjahres, insbesondere a) ausreichende Finanzmittel zur Durchführung des Freiwilligen
  Sozialjahres, b) das Vorliegen eines Programms zur pädagogischen Betreuung und Begleitung für die Teilnehmenden im
  Ausmaß von mindestens 150 Stunden nach § 8 Abs. 4 Z 2, c) das Vorliegen eines Qualitätssicherungskonzeptes, d)
  zahlenmäßig ausreichendes, entsprechend qualifiziertes Personal für die Betreuung der Teilnehmenden (insbesondere
  eine konkrete Ansprechperson) sowie für die Information und Auswahl der Interessenten bzw. Interessentinnen, e)
  Erfahrungen im Freiwilligenmanagement. 2. das Vorhandensein von mindestens 15 im Hinblick auf die Ziele des
  Freiwilligen Sozialjahres geeigneten, sowie vom Träger unabhängigen Einsatzstellen mit überregionaler Streuung in
  zumindest drei verschiedenen Einsatzbereichen nach § 9 Abs. 1, die insbesondere auch die Voraussetzung des § 9
  Abs. 2 (Arbeitsmarktneutralität) erfüllen.“
* **§ 8 Abs 4 Z 6 Satz 2 FreiwG:** „Der Bund kann gem. § 21 die zur Durchführung des Freiwilligen Sozialjahres
  anerkannten Träger bei der Leistung des Taschengeldes durch Zuwendungen unterstützen, sofern ein Anteil von
  zumindest 50 % aus den Eigenmitteln des Trägers aufgebracht wird und 100 % des monatlichen Betrags nach § 5 Abs. 2
  des Allgemeinen Sozialversicherungsgesetzes, BGBI. Nr. 189/1955, geleistet werden,“
* **§ 8 Abs 5 FreiwG:** „Die Anerkennung als geeigneter Träger nach Abs. 1 ist vom Bundesminister bzw. von der
  Bundesministerin für Soziales, Gesundheit, Pflege und Konsumentenschutz zu widerrufen, wenn 1. dies der Träger des
  Freiwilligen Sozialjahres beantragt, 2. der Träger nicht mehr den in Abs. 1 festgelegten Voraussetzungen
  entspricht, 3. der Träger die ihm nach Abs. 4 obliegenden Pflichten trotz Mahnung nicht mehr erfüllt oder 4. für
  ein Einsatzjahr bei mindestens zwei verschiedenen Einsatzstellen die Beschäftigung von zumindest drei der durch den
  jeweiligen Träger vermittelten Teilnehmenden als Arbeitnehmer bzw. Arbeitnehmerinnen durch rechtskräftiges Urteil
  oder rechtskräftigen Vergleich festgestellt wurde.“
* **§ 9 Abs 1 letzter Satz FreiwG:** „Ein Träger darf nicht zugleich Einsatzstelle sein.“
* **§ 21 Satz 3 FreiwG:** „Diese Zuwendungen können auf Antrag eines nach § 8 anerkannten Trägers gewährt werden,
  ein Anspruch darauf besteht nicht.“
* **§ 24 Z 1 FreiwG** (Umweltschutzjahr): „Die Anerkennung als Träger des Freiwilligen Umweltschutzjahres sowie
  erforderlichenfalls der Widerruf der Anerkennung erfolgt durch Bescheid des Bundesministers bzw. der
  Bundesministerin für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie.“
* **§ 27 Z 8 FreiwG** (Abschnitt 4): „für die Anerkennung als Träger nach diesem Abschnitt ist abweichend von § 8
  Abs. 1 Z 2 das Vorhandensein von mindestens acht im Hinblick auf die Ziele des Gedenkdienstes, Friedens- und
  Sozialdienstes im Ausland geeigneten Einsatzstellen Voraussetzung;“

## Lesarten

* **Abschnitt 4 ohne drei Einsatzbereiche:** § 27 Z 8 tritt „abweichend von § 8 Abs. 1 Z 2“ an die Stelle der ganzen
  Z 2. Das Modell verlangt für Träger nach Abschnitt 4 daher nur acht geeignete Einsatzstellen, ohne drei
  Einsatzbereiche, ohne überregionale Streuung und ohne das Wort „unabhängig“ (**Lesart**; ob die Unabhängigkeit über
  § 9 Abs 1 letzter Satz „sinngemäß“ doch gilt, lässt das Modell beiseite: es zählt nur Einsatzstellen, die der
  Antragsteller als geeignet angibt).
* **„Anteil von zumindest 50 %“** bezieht das Modell auf das Taschengeld (`2 · Eigenmittel ≥ Taschengeld`); und weil
  höchstens 100 % zulässig sind (§ 8 Abs 4 Z 6 Satz 1), heißt „100 % … geleistet“ hier: genau der Monatsbetrag.
* **Widerruf nach § 8 Abs 5 Z 4:** „bei mindestens zwei verschiedenen Einsatzstellen die Beschäftigung von zumindest
  drei der … Teilnehmenden“ liest das Modell als insgesamt mindestens drei Feststellungen, verteilt auf mindestens zwei
  Einsatzstellen (**Lesart**; möglich wäre auch: bei jeder von zwei Stellen mindestens drei, die strengere Lesart).
* **Gemeinnützigkeit als Wertung:** Dass der Träger gemeinnützig und nicht auf Gewinn orientiert ist (§ 8 Abs 1 Satz 1),
  ist ein Rechtsbegriff (naheliegender Maßstab: §§ 34 ff BAO; das FreiwG verweist nicht ausdrücklich darauf) und wird
  deshalb als `Wertung` (`Antrag.gemeinnuetzig`) geführt, getrennt von der Tatsache, dass es eine juristische Person
  privaten Rechts mit Sitz im Inland ist (`Antrag.juristischePersonInland`, als festgestellt eingegeben). Ist die
  Gemeinnützigkeit offen und sind alle Tatsachen und Wertungen sonst erfüllt, ist die Anerkennung `offen`, nie `ja`;
  fehlt eine Tatsache, ist sie `nein`.
* **Gebundene Anerkennung:** „sind … anzuerkennen“ und „ist … zu widerrufen“ lassen der Behörde kein Ermessen, wenn die
  Voraussetzungen vorliegen; das Modell gibt deshalb `ja`, `nein` oder `offen` (offen, solange eine Wertung des Abs 1
  (Gemeinnützigkeit, Z 1, Streuung) nicht entschieden ist).

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG"` bei Justiz und VwGH (je 0 Treffer), Volltextsuche „Freiwilliges Sozialjahr“
beim VwGH (0) und BVwG (23 Treffer, keiner zu §§ 8, 9 oder 27 Z 8 als Rechtsfrage). Zur Bedeutung der Anerkennung
für die Folgen in anderen Gesetzen: BVwG W213 2194699-1 (siehe `ZDG.Freiwilligendienst`).

## Befunde

* **Anerkennung an Zahlen gebunden (`anerkennung_grenzen`).** 15 unabhängige Einsatzstellen (gezählt, wie der
  Antragsteller sie als geeignet und unabhängig angibt; das prüft das Modell nicht) in drei Bereichen und 150
  Stunden Betreuung für Sozial- und Umweltschutzjahr, acht Einsatzstellen für Gedenk-, Friedens- und Sozialdienst;
  jede Zahl ist beidseitig gesichert. Fehlt eine Zahl, ist die Anerkennung ausgeschlossen, gleich wie die Wertungen
  des Abs 1 ausfallen (`zahl_fehlt_dann_nein`).
* **Widerruf bei drei Feststellungen an zwei Stellen (`widerruf_z4_grenzen`).** Zwei festgestellte Arbeitsverhältnisse
  genügen nie, drei an derselben Einsatzstelle auch nicht (`widerruf_z4_allgemein`). Sinkt die Zahl der Einsatzstellen unter die Mindestzahl,
  ist der Widerruf nach Z 2 zwingend (`widerruf_wenn_einsatzstellen_fehlen`).
* **Zuwendung nur bei vollem Taschengeld (`zuwendung_nur_bei_vollem_taschengeld`).** Ein Träger, der weniger als
  100 % zahlt, kann keine Zuwendung zum Taschengeld bekommen; 2026 muss er mindestens 275,55 Euro je Monat und
  Teilnehmendem selbst tragen (`zuwendung_grenze_2026`; nach der Lesart, dass der Anteil am Taschengeld gemessen wird), und einen Anspruch hat er auch dann nicht (§ 21 Satz 3).

## Nicht modelliert

* Die Unterlagen zum Antrag (§ 8 Abs 2), die Meldepflicht (§ 8 Abs 3), die Pflichten nach § 8 Abs 4 außer Z 6, die
  Zuständigkeit (§ 8 Abs 6, § 24 Z 1), das Verzeichnis (§ 8 Abs 7), die Einsatzbereiche als Liste (§ 9 Abs 1, § 24
  Z 3, § 27 Z 3 bis 5), die Arbeitsmarktneutralität (§ 9 Abs 2) außer als Teil von „geeignet“, die Vereinbarung
  zwischen Träger und Einsatzstelle (§ 9 Abs 3) und die Höhe der Zuwendungen (§§ 21, 24 Z 6, 27a).
* Befristung der Anerkennung; Übergangsrecht für frühere Träger nach dem ZDG (§ 46 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FreiwG.Traeger

open Grundlagen.Wertung FreiwG.Dienste

/-! ## Anerkennung (§ 8 Abs 1, § 24, § 27 Z 8) -/

/-- Was über die Anerkennung als Träger entscheidet. Tatsachen sind Pflichtfelder, Wertungen haben die Voreinstellung
    `offen`. -/
structure Antrag where
  /-- Für welchen Dienst die Anerkennung beantragt wird. -/
  dienst : Dienst
  /-- Abs 1 Satz 1: juristische Person privaten Rechts mit Sitz im Inland (Tatsache). -/
  juristischePersonInland : Bool
  /-- Abs 1 Satz 1: »gemeinnützig, nicht auf Gewinn orientiert« (Wertung, Pflichtfeld; ein Rechtsbegriff, als
      Maßstab liegen die §§ 34 ff BAO nahe, das FreiwG verweist aber nicht ausdrücklich darauf). -/
  gemeinnuetzig : Wertung
  /-- Z 1 lit a: ausreichende Finanzmittel (Wertung). -/
  finanzmittel : Wertung := .offen
  /-- Z 1 lit b: Stunden des Programms zur pädagogischen Betreuung und Begleitung. -/
  betreuungsstunden : Nat
  /-- Z 1 lit c: Qualitätssicherungskonzept liegt vor. -/
  qualitaetssicherungskonzept : Bool
  /-- Z 1 lit d: zahlenmäßig ausreichendes, qualifiziertes Personal (Wertung). -/
  personal : Wertung := .offen
  /-- Z 1 lit e: Erfahrungen im Freiwilligenmanagement (Wertung). -/
  erfahrung : Wertung := .offen
  /-- Z 2 (bzw. § 27 Z 8): Zahl der geeigneten Einsatzstellen (für Abschnitte 2 und 3: vom Träger unabhängig). -/
  einsatzstellen : Nat
  /-- Z 2: Zahl der verschiedenen Einsatzbereiche, auf die sich diese Einsatzstellen verteilen. -/
  einsatzbereiche : Nat
  /-- Z 2: überregionale Streuung (Wertung; für Abschnitt 4 ohne Bedeutung, Lesart). -/
  streuung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Mindestzahl der Einsatzstellen: 15 (§ 8 Abs 1 Z 2), acht für Abschnitt 4 (§ 27 Z 8). -/
def mindestEinsatzstellen (d : Dienst) : Nat := if d.abschnitt4 then 8 else 15

/-- Die Zahlen des § 8 Abs 1 Z 2 bzw. § 27 Z 8: Einsatzstellen und (nicht für Abschnitt 4, Lesart) drei Bereiche. -/
def zahlenErfuellt (d : Dienst) (einsatzstellen bereiche : Nat) : Bool :=
  mindestEinsatzstellen d ≤ einsatzstellen && (d.abschnitt4 || 3 ≤ bereiche)

/-- Die Tatsachen des § 8 Abs 1: juristische Person mit Sitz im Inland, 150 Stunden, Qualitätssicherungskonzept und die Zahlen. -/
def Antrag.tatsachen (a : Antrag) : Bool :=
  a.juristischePersonInland && 150 ≤ a.betreuungsstunden && a.qualitaetssicherungskonzept &&
    zahlenErfuellt a.dienst a.einsatzstellen a.einsatzbereiche

/-- Die Wertung der Streuung zählt nur für die Abschnitte 2 und 3. -/
def Antrag.streuungW (a : Antrag) : Wertung := if a.dienst.abschnitt4 then .ja else a.streuung

/-- § 8 Abs 1 (mit § 24 und § 27 Z 8): Ist der Antragsteller als Träger anzuerkennen? Kleene-`und` aus Tatsachen und
    Wertungen (auch die Gemeinnützigkeit ist eine). Fehlt eine Tatsache, ist das Ergebnis `nein`, auch bei offener
    Gemeinnützigkeit; sind alle Tatsachen erfüllt und eine Wertung offen, bleibt es `offen`, nie „anerkannt“. -/
def Antrag.anerkennung (a : Antrag) : Wertung :=
  Wertung.und (Wertung.ofBool a.tatsachen)
    (Wertung.und a.gemeinnuetzig
      (Wertung.und a.finanzmittel (Wertung.und a.personal (Wertung.und a.erfahrung a.streuungW))))

/-- Musterantrag für ein Freiwilliges Sozialjahr mit genau den Mindestzahlen und entschiedenen Wertungen (Annahme
    des Beispiels). -/
def musterFSJ : Antrag :=
  { dienst := .sozialjahr, juristischePersonInland := true, gemeinnuetzig := .ja, finanzmittel := .ja, betreuungsstunden := 150,
    qualitaetssicherungskonzept := true, personal := .ja, erfahrung := .ja, einsatzstellen := 15,
    einsatzbereiche := 3, streuung := .ja }

/-- **Grenzen (beidseitig):** 15 Einsatzstellen genügen, 14 nicht; drei Bereiche genügen, zwei nicht; 150 Stunden
    genügen, 149 nicht; für einen Gedenkdienst genügen acht Einsatzstellen in einem Bereich, sieben nicht. -/
theorem anerkennung_grenzen :
    musterFSJ.anerkennung = .ja ∧ { musterFSJ with einsatzstellen := 14 }.anerkennung = .nein ∧
    { musterFSJ with einsatzbereiche := 2 }.anerkennung = .nein ∧
    { musterFSJ with betreuungsstunden := 149 }.anerkennung = .nein ∧
    { musterFSJ with
      dienst := .gedenkdienst, einsatzstellen := 8, einsatzbereiche := 1, streuung := .offen }.anerkennung = .ja ∧
    { musterFSJ with dienst := .gedenkdienst, einsatzstellen := 7, einsatzbereiche := 1 }.anerkennung = .nein ∧
    { musterFSJ with dienst := .umweltschutzjahr, einsatzstellen := 14 }.anerkennung = .nein := by
  decide

/-- Nicht-Leerheit des Offen-Ausgangs: Mit allen Zahlen, aber nicht entschiedenen Finanzmitteln bleibt die
    Anerkennung offen; ebenso bei offener Gemeinnützigkeit, sonst alles erfüllt (nie „anerkannt“). Eine
    verneinte Gemeinnützigkeit gibt `nein`; fehlt eine Tatsache (etwa der Sitz im Inland), ist es `nein`, auch bei
    offener Gemeinnützigkeit. -/
example :
    { musterFSJ with finanzmittel := .offen }.anerkennung = .offen ∧
    { musterFSJ with gemeinnuetzig := .offen }.anerkennung = .offen ∧
    { musterFSJ with gemeinnuetzig := .nein }.anerkennung = .nein ∧
    { musterFSJ with gemeinnuetzig := .offen, juristischePersonInland := false }.anerkennung = .nein ∧
    { musterFSJ with gemeinnuetzig := .offen, einsatzstellen := 14 }.anerkennung = .nein := by decide

/-- **Satz (feststehend schlägt offen; ausgewiesen, folgt aus dem Kleene-`und` der Definition):** Fehlt eine
    Tatsache des § 8 Abs 1 (etwa eine Einsatzstelle unter der
    Mindestzahl), ist die Anerkennung ausgeschlossen, wie immer die Wertungen ausfallen. -/
theorem zahl_fehlt_dann_nein (a : Antrag) (h : a.tatsachen = false) : a.anerkennung = .nein := by
  unfold Antrag.anerkennung; rw [h]; rfl

/-- **Satz (Abschnitt 4 milder):** Wer die Zahlen für ein Sozial- oder Umweltschutzjahr erfüllt, erfüllt sie auch für
    jeden Dienst nach Abschnitt 4. -/
theorem abschnitt4_milder (n b : Nat) (d d' : Dienst) (hd : d.abschnitt4 = false) (hd' : d'.abschnitt4 = true)
    (h : zahlenErfuellt d n b = true) : zahlenErfuellt d' n b = true := by
  simp only [zahlenErfuellt, mindestEinsatzstellen, hd, hd', Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  refine ⟨decide_eq_true ?_, Or.inl (by simp)⟩
  have := of_decide_eq_true h.1
  simp at this ⊢
  omega

/-- **Satz (Monotonie):** Entscheidet man offene Wertungen des Antrags (Gemeinnützigkeit, Finanzmittel, Personal,
    Erfahrung, Streuung), bleibt ein bestimmtes Ergebnis gleich. -/
theorem anerkennung_monoton (a : Antrag) (g f p e s : Wertung) (hg : Wertung.Verfeinert a.gemeinnuetzig g)
    (hf : Wertung.Verfeinert a.finanzmittel f)
    (hp : Wertung.Verfeinert a.personal p) (he : Wertung.Verfeinert a.erfahrung e)
    (hs : Wertung.Verfeinert a.streuung s) :
    Wertung.Verfeinert a.anerkennung
      { a with gemeinnuetzig := g, finanzmittel := f, personal := p, erfahrung := e, streuung := s }.anerkennung := by
  have hs' : Wertung.Verfeinert a.streuungW { a with streuung := s }.streuungW := by
    unfold Antrag.streuungW; split
    · exact Wertung.verfeinert_refl _
    · exact hs
  exact Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono hg (Wertung.und_mono hf (Wertung.und_mono hp (Wertung.und_mono he hs'))))

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Monotonie, Schnittstelle):** Als Funktion der Gemeinnützigkeit (Rechtsbegriff, Wertung) ist
    `Antrag.anerkennung` monoton im Sinn von `Grundlagen.WertungSchnittstelle.Monoton`: Wird sie entschieden, ändert
    sich ein schon bestimmtes Ergebnis nicht (Verknüpfung über `und_monoton`). -/
theorem anerkennung_gemeinnuetzig_monoton (a : Antrag) :
    Monoton (fun g : Wertung => ({ a with gemeinnuetzig := g } : Antrag).anerkennung) :=
  fun _ _ h =>
    und_monoton (_, _) (_, _)
      ⟨Wertung.verfeinert_refl _, und_monoton (_, _) (_, _) ⟨h, Wertung.verfeinert_refl _⟩⟩

/-! ## Widerruf (§ 8 Abs 5) -/

/-- § 8 Abs 5 Z 4: In einem Einsatzjahr wurden mindestens drei vermittelte Teilnehmende als Arbeitnehmer festgestellt,
    verteilt auf mindestens zwei verschiedene Einsatzstellen. -/
def widerrufZ4 (festgestellt stellen : Nat) : Bool := 3 ≤ festgestellt && 2 ≤ stellen

/-- Was über den Widerruf entscheidet. Die Lage des Trägers heute steckt in `heute` (für Z 2). -/
structure Widerrufslage where
  /-- Z 1: Der Träger beantragt den Widerruf. -/
  antrag : Bool
  /-- Z 2: Die Voraussetzungen des Abs 1, wie sie heute sind. -/
  heute : Antrag
  /-- Z 3: Pflichten nach Abs 4 trotz Mahnung nicht erfüllt (Wertung). -/
  pflichtverletzungTrotzMahnung : Wertung := .offen
  /-- Z 4: Zahl der durch rechtskräftiges Urteil oder rechtskräftigen Vergleich als Arbeitnehmer festgestellten
      Teilnehmenden in einem Einsatzjahr. -/
  festgestellt : Nat
  /-- Z 4: Zahl der verschiedenen Einsatzstellen, bei denen diese Feststellungen getroffen wurden. -/
  stellen : Nat
  deriving DecidableEq, Repr

/-- § 8 Abs 5: Ist die Anerkennung zu widerrufen? Kleene-`oder` aus Z 1, Z 4, Z 2 (die Anerkennung wäre heute zu
    verneinen) und Z 3. -/
def Widerrufslage.widerruf (w : Widerrufslage) : Wertung :=
  Wertung.oder (Wertung.ofBool (w.antrag || widerrufZ4 w.festgestellt w.stellen))
    (Wertung.oder (Wertung.nicht w.heute.anerkennung) w.pflichtverletzungTrotzMahnung)

/-- **Grenzen Z 4 (beidseitig):** drei Feststellungen an zwei Stellen genügen; zwei Feststellungen nicht, drei an
    einer Stelle nicht. -/
theorem widerruf_z4_grenzen :
    widerrufZ4 3 2 = true ∧ widerrufZ4 2 2 = false ∧ widerrufZ4 3 1 = false := by decide

/-- **Satz (Z 2):** Sinkt die Zahl der Einsatzstellen unter die Mindestzahl, ist die Anerkennung zu widerrufen,
    gleich wie Z 3 gewertet wird. -/
theorem widerruf_wenn_einsatzstellen_fehlen (w : Widerrufslage)
    (h : w.heute.einsatzstellen < mindestEinsatzstellen w.heute.dienst) : w.widerruf = .ja := by
  have ht : w.heute.tatsachen = false := by
    simp only [Antrag.tatsachen, zahlenErfuellt, Bool.and_eq_false_iff]
    right; left
    simp; omega
  have : w.heute.anerkennung = .nein := zahl_fehlt_dann_nein _ ht
  unfold Widerrufslage.widerruf
  rw [this]
  cases (w.antrag || widerrufZ4 w.festgestellt w.stellen) <;> cases w.pflichtverletzungTrotzMahnung <;> rfl

/-- Beispiele: Ohne Grund und mit offener Z 3 bleibt der Widerruf offen; mit verneinter Z 3 ist er `nein`; Z 4 macht
    ihn `ja`. -/
example :
    ({ antrag := false, heute := musterFSJ, festgestellt := 2, stellen := 2 } : Widerrufslage).widerruf = .offen ∧
    ({ antrag := false, heute := musterFSJ, pflichtverletzungTrotzMahnung := .nein, festgestellt := 2,
       stellen := 2 } : Widerrufslage).widerruf = .nein ∧
    ({ antrag := false, heute := musterFSJ, festgestellt := 3, stellen := 2 } : Widerrufslage).widerruf = .ja := by
  decide

/-- **Satz (Monotonie):** Wird die Wertung nach Z 3 entschieden, bleibt ein bestimmtes Ergebnis gleich. -/
theorem widerruf_monoton (w : Widerrufslage) (v : Wertung) (h : Wertung.Verfeinert w.pflichtverletzungTrotzMahnung v) :
    Wertung.Verfeinert w.widerruf { w with pflichtverletzungTrotzMahnung := v }.widerruf :=
  Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono (Wertung.verfeinert_refl _) h)

/-! ## Zuwendung zum Taschengeld (§ 8 Abs 4 Z 6 Satz 2, § 21) -/

/-- § 8 Abs 4 Z 6 Satz 2: Kann der Bund den Träger beim Taschengeld unterstützen? Nur wenn genau 100 % des
    Monatsbetrags gezahlt werden und mindestens die Hälfte aus Eigenmitteln stammt (Lesart). Ein Anspruch besteht
    auch dann nicht (§ 21 Satz 3): `true` heißt „möglich“, nicht „gebührt“. -/
def zuwendungMoeglich (grenze betrag eigenmittel : Nat) : Bool :=
  betrag == grenze && betrag ≤ 2 * eigenmittel

/-- **Satz:** Eine Zuwendung ist nur bei einem zulässigen Taschengeld von genau 100 % möglich. -/
theorem zuwendung_nur_bei_vollem_taschengeld (grenze betrag eigen : Nat)
    (h : zuwendungMoeglich grenze betrag eigen = true) :
    betrag = grenze ∧ taschengeldZulaessig .sozialjahr .inland false grenze betrag = true := by
  simp only [zuwendungMoeglich, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨rfl, -⟩ := h
  refine ⟨rfl, ?_⟩
  simp [taschengeldZulaessig, ortZulaessig, untergrenzeProzent, Dienst.abschnitt4]
  omega

open ASVG.Pflichtversicherung in
/-- **Grenze 2026 (beidseitig):** Bei 551,10 Euro Taschengeld muss der Träger mindestens 275,55 Euro aus Eigenmitteln
    tragen; 275,54 Euro genügen nicht. Bei 551,09 Euro Taschengeld ist keine Zuwendung möglich. -/
theorem zuwendung_grenze_2026 :
    zuwendungMoeglich grenze2026 55110 27555 = true ∧ zuwendungMoeglich grenze2026 55110 27554 = false ∧
    zuwendungMoeglich grenze2026 55109 55109 = false := by decide

/-- **Satz (Z 4 allgemein):** Weniger als drei Feststellungen genügen nie, Feststellungen an nur einer Einsatzstelle
    auch nicht. -/
theorem widerruf_z4_allgemein :
    (∀ f s, f < 3 → widerrufZ4 f s = false) ∧ (∀ f s, s < 2 → widerrufZ4 f s = false) := by
  refine ⟨fun f s h => ?_, fun f s h => ?_⟩ <;> simp [widerrufZ4] <;> omega

/-- Anwendungen der allgemeinen Sätze auf konkrete Anträge: 15 Einsatzstellen in drei Bereichen genügen auch für
    einen Gedenkdienst (`abschnitt4_milder`); werden die offenen Finanzmittel bejaht, wird die Anerkennung `ja`
    (`anerkennung_monoton`); hat ein Träger nur noch 14 Einsatzstellen, ist zu widerrufen
    (`widerruf_wenn_einsatzstellen_fehlen`); wird Z 3 verneint, wird der offene Widerruf `nein` (`widerruf_monoton`);
    zwei Feststellungen an fünf Stellen genügen nicht (`widerruf_z4_allgemein`). -/
example :
    zahlenErfuellt .gedenkdienst 15 3 = true ∧
    Wertung.Verfeinert { musterFSJ with finanzmittel := .offen }.anerkennung musterFSJ.anerkennung ∧
    ({ antrag := false, heute := { musterFSJ with einsatzstellen := 14 }, festgestellt := 0,
       stellen := 0 } : Widerrufslage).widerruf = .ja ∧
    Wertung.Verfeinert ({ antrag := false, heute := musterFSJ, festgestellt := 2, stellen := 2 } : Widerrufslage).widerruf
      ({ antrag := false, heute := musterFSJ, pflichtverletzungTrotzMahnung := .nein, festgestellt := 2,
         stellen := 2 } : Widerrufslage).widerruf ∧
    widerrufZ4 2 5 = false :=
  ⟨abschnitt4_milder 15 3 .sozialjahr .gedenkdienst rfl rfl (by decide),
   anerkennung_monoton { musterFSJ with finanzmittel := .offen } .ja .ja .ja .ja .ja (by decide) (by decide)
     (by decide) (by decide) (by decide),
   widerruf_wenn_einsatzstellen_fehlen _ (by decide),
   widerruf_monoton { antrag := false, heute := musterFSJ, festgestellt := 2, stellen := 2 } .nein (by decide),
   widerruf_z4_allgemein.1 2 5 (by decide)⟩

/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Fehlt die juristische Person mit Sitz im Inland oder das Qualitätssicherungskonzept, ist die Anerkennung ausgeschlossen, auch wenn alles andere
    erfüllt ist; ebenso für einen Dienst nach Abschnitt 4. -/
example :
    { musterFSJ with juristischePersonInland := false }.anerkennung = .nein ∧
    { musterFSJ with qualitaetssicherungskonzept := false }.anerkennung = .nein ∧
    { musterFSJ with
      dienst := .sozialdienst, einsatzstellen := 8, einsatzbereiche := 0, juristischePersonInland := false }.anerkennung = .nein ∧
    { musterFSJ with
      dienst := .friedensdienst, einsatzstellen := 8, einsatzbereiche := 0, betreuungsstunden := 149 }.anerkennung =
        .nein ∧
    { musterFSJ with dienst := .friedensdienst, einsatzstellen := 8, einsatzbereiche := 0 }.anerkennung = .ja := by
  decide

/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Bei ungeradem Betrag ist die Hälfte aus Eigenmitteln auf den
    Cent genau (101 Cent: 50 Cent Eigenmittel zu wenig, 51 genug). -/
example : zuwendungMoeglich 101 101 50 = false ∧ zuwendungMoeglich 101 101 51 = true := by decide

end AustrianLawLean.FreiwG.Traeger
