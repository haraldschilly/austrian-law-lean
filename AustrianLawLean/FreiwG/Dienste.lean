import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Freiwilligendienste: Begriff, Arten, Einsatzort, Taschengeld und Freifahrt (§§ 1, 2, 8, 13a, 26, 27 FreiwG)

Bundesgesetz zur Förderung von freiwilligem Engagement (Freiwilligengesetz – FreiwG), BGBl. I Nr. 17/2012,
Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. § 1 (`NOR40254757`),
§ 2 (`NOR40254758`), § 8 (`NOR40254764`), § 13a (`NOR40254798`), § 24 (`NOR40254777`), § 26
(`NOR40254778`), § 27 (`NOR40254799`), alle ab 1. 9. 2023, nur § 13a ab 1. 10. 2023 (§ 46 Abs 16 und 17); § 46 (`NOR40280200`, in der Fassung BGBl. I Nr. 62/2026,
ab 30. 7. 2026). Historisch: § 8 in der
Fassung vom 31. August 2023 (`NOR40137439`).

Zitate:
* **§ 1 Abs 2 Z 2 FreiwG:** „die Einrichtung eines Freiwilligen Sozialjahres, eines Freiwilligen
  Umweltschutzjahres, eines Gedenkdienstes, eines Friedens- und Sozialdienstes im Ausland sowie die rechtliche
  Absicherung der Teilnehmenden (Abschnitte 2, 3 und 4)“
* **§ 2 Abs 2 FreiwG:** „Freiwilliges Engagement liegt vor, wenn natürliche Personen 1. freiwillig Leistungen für
  andere, 2. in einem organisatorischen Rahmen, 3. unentgeltlich, 4. mit dem Zweck der Förderung der Allgemeinheit
  oder aus vorwiegend sozialen Motiven und 5. ohne dass dies in Erwerbsabsicht, aufgrund eines Arbeitsverhältnisses
  oder im Rahmen einer Berufsausbildung, erfolgt, erbringen. […] Weiters gilt als freiwilliges Engagement auch die
  Teilnahme am Europäischen Solidaritätskorps […]“
* **§ 8 Abs 4 Z 6 FreiwG** (Pflicht des Trägers): „die Leistung eines Taschengeldes in Höhe von mindestens 75 % und
  maximal 100 % des monatlichen Betrages nach § 5 Abs. 2 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr.
  189/1955, an die Teilnehmenden.“
* **§ 8 Abs 4 Z 6 FreiwG in der Fassung vom 31. August 2023** (historisch, `NOR40137439`): „die Auszahlung eines
  Taschengeldes in Höhe von mindestens 50 % und maximal 100 % des monatlichen Betrages nach § 5 Abs. 2 Z 2 des
  Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, an die Teilnehmer/innen,“
* **§ 13a Abs 1 FreiwG:** „Anspruchsberechtigten Teilnehmenden, die einen Freiwilligendienst gemäß der Abschnitte 2
  und 3 oder einen Gedenkdienst im Inland absolvieren, sind für die Dauer des Einsatzes vom Bund die notwendigen
  Fahrtkosten zu ersetzen. Dies gilt für die Benützung des öffentlichen Personenverkehrs im Inland für Fahrten
  zwischen dem Hauptwohnsitz und dem Einsatzort, außerdem für Fahrten im Auftrag der Einsatzstelle gemäß § 9 oder
  des gemäß § 8 anerkannten Trägers. Auf die Benützung von Flugzeugen besteht kein Anspruch.“
* **§ 13a Abs 3 FreiwG:** „Der Ersatz der Fahrtkosten gem. Abs. 1 gilt mit der Zurverfügungstellung einer
  bundesweit gültigen Netzkarte des öffentlichen Personenverkehrs (wie insbesondere dem KlimaTicket Ö FSJ/FUJ) als
  abgegolten.“
* **§ 24 FreiwG:** „Die Regelungen des Abschnittes 2 gelten für das Freiwillige Umweltschutzjahr sinngemäß mit
  folgenden Abweichungen: […]“
* **§ 26 Satz 1 FreiwG:** „Der Gedenkdienst, sowie der Friedens- und Sozialdienst gehören zu den besonderen Formen
  des freiwilligen Engagements, sind im Interesse des Gemeinwohls und können nicht im Rahmen eines
  Arbeitsverhältnisses absolviert werden.“
* **§ 27 Z 1 FreiwG:** „Der Gedenkdienst findet an Einsatzstellen im Aus- und Inland statt, der Friedens- und
  Sozialdienst an Einsatzstellen im Ausland.“
* **§ 27 Z 2 FreiwG:** „bei Elementarereignissen, Unglücksfällen außergewöhnlichen Umfanges und außerordentlichen
  Notständen sind Teilnehmende, die den Dienst im Inland fortsetzen, bei Einsatzstellen gemäß § 9 oder bei
  Einsatzstellen gemäß § 4 des Zivildienstgesetzes 1986, BGBl. Nr. 679/1986, einzusetzen. Sobald der Einsatz im
  Inland fortgeführt wird, ist § 13a sinngemäß anzuwenden;“ (Z 2 gilt nach § 46 Abs 15 in der Fassung BGBl. I
  Nr. 105/2023 rückwirkend ab 1. 1. 2023 wieder.)
* **§ 27 Z 7 FreiwG:** „sofern die Einsatzstelle im Ausland liegt, beträgt die Höhe des Taschengeldes an die
  Teilnehmenden abweichend von § 8 Abs. 4 Z 6 mindestens 10% und maximal 100% des monatlichen Betrages nach § 5
  Abs. 2 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955;“
* **§ 46 Abs 16 FreiwG:** „§§ 1, 2, 3, 4, 4a, 4b, 5, 6, 7, 8, […] in der Fassung des Bundesgesetzes BGBl. I Nr.
  105/2023 treten mit 1. September 2023 in Kraft.“

Der monatliche Betrag nach § 5 Abs 2 ASVG (die Geringfügigkeitsgrenze) ist für 2026 551,10 Euro; das Modell nimmt
ihn aus `ASVG.Pflichtversicherung.grenze2026` (dort die Fundstellen und die Lesart zu § 810 Abs 3 ASVG).

## Lesarten

* **Einsatzort des Freiwilligen Umweltschutzjahres:** § 24 erklärt Abschnitt 2 „sinngemäß“ für anwendbar, und § 7
  verlangt eine Einsatzstelle „im Inland“. Das Modell lässt das Umweltschutzjahr daher nur im Inland zu (**Lesart**;
  § 24 nennt keine Abweichung beim Einsatzort).
* **Taschengeld in Prozent:** „mindestens 75 %“ ist im Modell `75 · Grenze ≤ 100 · Betrag`, also ohne Rundung: der
  kleinste zulässige ganze Centbetrag ist der aufgerundete Anteil (`taschengeld_grenzen_2026`). Ob ein Träger auf
  den Cent abrunden darf, sagt das Gesetz nicht; das Modell erlaubt es nicht.
* **Inland für den Gedenkdienst:** Für einen Gedenkdienst an einer inländischen Einsatzstelle gilt die
  Untergrenze von 75 % (§ 27 Z 7 weicht nur für Einsatzstellen im Ausland ab).
* **Notstandsfortsetzung im Inland (§ 27 Z 2, **Lesart**):** Für einen Friedens- oder Sozialdienst, der nach einem
  Elementarereignis, Unglücksfall oder Notstand im Inland fortgesetzt wird, gilt für das Taschengeld des Trägers wie
  im Inland sonst die Spanne von mindestens 75 % bis höchstens 100 % (§ 27 Einleitungssatz: Abschnitt 2 gilt
  sinngemäß, also § 8 Abs 4 Z 6; die Einsatzstelle liegt nicht mehr im Ausland, Z 7 greift nicht; Z 2 selbst sagt zum
  Taschengeld nichts). Das Modell kennt den Fall als Parameter `notstandFortsetzung`; dass er vorliegt, ist eine
  Tatsache, die der Aufrufer feststellt (er gilt nur für eine Einsatzstelle im Inland, das Modell prüft die Kombination
  mit `Ort.ausland` nicht).

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG"` bei Justiz und VwGH (je 0 Treffer), Volltextsuche „Freiwilliges Sozialjahr“
bei Justiz (1 Treffer, ein Rechtssatz zu § 140 ABGB alt, nicht einschlägig), VwGH (0) und BVwG (23 Treffer);
`ris.py judikatur "FreiwG §6"`, `"FreiwG §7"` und `"FreiwG §12"` beim BVwG (2, 1 und 1 Treffer, Volltexte gelesen).
Höchstgerichtliche Rechtsprechung zum FreiwG wurde nicht gefunden. Gelesen und verwendet:

* **BVwG W227 2259454-1, 19. 4. 2024** (`ECLI:AT:BVWG:2024:W227.2259454.1.00`, Verwaltungsgericht, nicht
  höchstgerichtlich): Ehrenamtliche Tätigkeit als Vorsitzender einer Hochschülervertretung ist keine Tätigkeit nach
  § 1 Abs 2 Z 2 FreiwG, auf die § 52b Abs 3 Z 4 StudFG verweist: „Die Wortinterpretation ergibt, dass nur
  diejenigen freiwilligen Tätigkeiten als Beschäftigung i.S.d. § 52b Abs. 3 Z 4 StudFG anerkannt werden, die in § 1
  Abs. 2 Z 2 FreiwG taxativ aufgezählt werden.“ → `besondereForm`, `ehrenamt_keine_besondere_form`.

## Befunde

* **Allgemeines Engagement ist kein Freiwilligendienst (`ehrenamt_keine_besondere_form`, ausgewiesen).** Auch wer
  alle fünf Merkmale des § 2 Abs 2 erfüllt (`Engagement.liegtVor`), leistet damit keinen der Dienste des § 1 Abs 2
  Z 2; § 52b Abs 3 Z 4 StudFG, der an diese Dienste anknüpft, erfasst ihn nicht (BVwG W227 2259454-1). Dass das für
  jedes Gesetz gilt, das auf § 1 Abs 2 Z 2 verweist, ist eine **Analogie** zu dieser Entscheidung. Im Modell folgt das aus der
  Aufzählung `Taetigkeit`: Wer eine Tätigkeit als `Taetigkeit.sonstigesEngagement` einordnet, hat die Frage schon
  entschieden; der Satz entfaltet nur die Definition.
* **Taschengeld 2026 zwischen 413,33 und 551,10 Euro im Inland, ab 55,11 Euro im Ausland
  (`taschengeld_grenzen_2026`).** Die Untergrenze im Inland und im Ausland und die Obergrenze sind beidseitig auf den
  Cent gesichert; 10 % gelten nur für Dienste nach Abschnitt 4 an Einsatzstellen im Ausland.
* **Taschengeld beim im Inland fortgesetzten Friedens- oder Sozialdienst (§ 27 Z 2; `taschengeld_notstand_inland`).**
  Das Modell sagte früher für diesen im Gesetz geregelten Fall „unzulässig“ (es konnte ihn nicht ausdrücken); mit dem
  Parameter `notstandFortsetzung` gelten 75 bis 100 %, wie im Inland sonst (berichtigt, #889).
* **Die Novelle 2023 hat die Untergrenze von 50 % auf 75 % gehoben (`neu_strenger_als_alt`,
  `fuenfzig_prozent_nicht_mehr_genug`).** Jedes heute im Inland zulässige Taschengeld war es schon vorher; 275,55 Euro (50 %
  von 551,10 Euro) genügten nach der alten Fassung und genügen nach der neuen nicht mehr. Die alte Fassung nahm den
  Betrag aus „§ 5 Abs. 2 Z 2“ ASVG; das Modell vergleicht beide Fassungen am selben Monatsbetrag.
* **Freifahrt genau für zulässige Einsätze im Inland (`freifahrt_gdw`; nur die Frage des Dienstes und des
  Einsatzortes, die Anspruchsberechtigung im Einzelnen ist nicht modelliert; `freifahrt_nur_zulaessig_inland`).** § 13a Abs 1 (FSJ, Umweltschutzjahr,
  Gedenkdienst im Inland) und § 27 Z 2 (Fortsetzung eines Auslandsdienstes im Inland nach einem Notstand) ergeben
  zusammen: Freifahrt hat, wer an einem nach § 27 Z 1 und 2 zulässigen Ort im Inland Dienst leistet; ein Friedens-
  oder Sozialdienst hat sie nur im Notstandsfall (`friedensdienst_freifahrt_nur_im_notstand`).

## Nicht modelliert

* Die Förderungen nach §§ 2 bis 4b, 21, 24 Z 6 und 27a (Mittel des Bundes, kein Rechtsanspruch), der Freiwilligenpass
  (§ 3 Abs 3 Z 2 ist eine Bedingung der Förderung einer Freiwilligenorganisation, keine Pflicht gegenüber jedem
  Freiwilligen), der Freiwilligenbericht und das Freiwilligenweb (§ 4), der Österreichische Freiwilligenrat (§§ 28
  bis 35) und der Anerkennungsfonds (§§ 36 bis 44).
* Der Ersatz der Fahrtkosten im Einzelnen: wer „anspruchsberechtigt“ ist, welche Fahrten ersetzt werden (Hauptwohnsitz
  und Einsatzort, Fahrten im Auftrag), dass auf Flugzeuge kein Anspruch besteht (§ 13a Abs 1), und § 13a Abs 2 bis 5
  (Begriff des öffentlichen Personenverkehrs, Netzkarte, Rückersatz, Krankheit). `freifahrt` beantwortet nur, ob der
  Dienst an seinem Ort unter § 13a fällt (an einem unzulässigen Ort `false`), die Einsatzbereiche der §§ 9 Abs 1, 24 Z 3 und 27 Z 3 bis 5 als Liste und die
  zusätzlichen Pflichten des Trägers bei Einsatzstellen im Ausland (§ 27 Z 6, 9 und 10).
* Das Europäische Solidaritätskorps über den Begriff hinaus (§ 2 Abs 2 letzter Satz) und die Aus- und Fortbildung, die
  ebenfalls als freiwilliges Engagement gilt (§ 2 Abs 2 Satz 2).
* Welcher Monatsbetrag nach § 5 Abs 2 ASVG in anderen Jahren als 2026 gilt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FreiwG.Dienste

open Grundlagen.Wertung

/-! ## Arten der Dienste (§ 1 Abs 2 Z 2, Abschnitte 2 bis 4) -/

/-- Die besonderen Formen des freiwilligen Engagements nach § 1 Abs 2 Z 2: Freiwilliges Sozialjahr (Abschnitt 2),
    Freiwilliges Umweltschutzjahr (Abschnitt 3), Gedenkdienst und Friedens- und Sozialdienst im Ausland
    (Abschnitt 4; § 27 Z 5 trennt Friedensdienst und Sozialdienst). -/
inductive Dienst where
  /-- Freiwilliges Sozialjahr (§§ 5 bis 21). -/
  | sozialjahr
  /-- Freiwilliges Umweltschutzjahr (§§ 22 bis 24). -/
  | umweltschutzjahr
  /-- Gedenkdienst (§§ 25 bis 27). -/
  | gedenkdienst
  /-- Friedensdienst im Ausland (§ 27 Z 5). -/
  | friedensdienst
  /-- Sozialdienst im Ausland (§ 27 Z 5). -/
  | sozialdienst
  deriving DecidableEq, Repr

/-- Gehört der Dienst zu Abschnitt 4 (Gedenkdienst, Friedens- und Sozialdienst)? -/
def Dienst.abschnitt4 : Dienst → Bool
  | .gedenkdienst | .friedensdienst | .sozialdienst => true
  | .sozialjahr | .umweltschutzjahr => false

/-- Eine Tätigkeit, an die andere Gesetze anknüpfen: einer der Dienste nach § 1 Abs 2 Z 2, die Teilnahme am
    Europäischen Solidaritätskorps (§ 2 Abs 2 letzter Satz) oder sonstiges freiwilliges Engagement (etwa ein
    Ehrenamt in einem Verein oder einer Hochschülervertretung). -/
inductive Taetigkeit where
  /-- Einer der Dienste der Abschnitte 2 bis 4. -/
  | dienst (d : Dienst)
  /-- Teilnahme am Europäischen Solidaritätskorps (Verordnung (EU) 2021/888). -/
  | solidaritaetskorps
  /-- Sonstiges freiwilliges Engagement. -/
  | sonstigesEngagement
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Z 2: Ist die Tätigkeit eine der besonderen Formen (die Dienste der Abschnitte 2 bis 4)? Die
    Aufzählung ist nach BVwG W227 2259454-1 (zu § 52b Abs 3 Z 4 StudFG) taxativ. -/
def besondereForm : Taetigkeit → Bool
  | .dienst _ => true
  | .solidaritaetskorps | .sonstigesEngagement => false

/-! ## Freiwilliges Engagement (§ 2 Abs 2) -/

/-- Die fünf Merkmale des § 2 Abs 2. Z 1 bis 3 sind Tatsachen. Der Zweck (Z 4) und die Erwerbsabsicht (Z 5, eine innere
    Tatsache, die eine Würdigung der Umstände braucht) sind Wertungen; `erwerbsabsicht` ist Pflichtfeld, damit ein
    Beispiel sie ausdrücklich setzt. „Aufgrund eines Arbeitsverhältnisses oder im Rahmen einer Berufsausbildung“
    (Z 5) bleibt eine festgestellte Tatsache: Streng genommen ist auch „Arbeitsverhältnis“ ein Rechtsbegriff
    (Abgrenzung zum freien Dienstvertrag), das Modell nimmt die Einordnung als festgestellt entgegen, sonst würde jedes
    `Bool` zur Wertung. -/
structure Engagement where
  /-- Z 1: freiwillige Leistungen für andere. -/
  freiwilligFuerAndere : Bool
  /-- Z 2: in einem organisatorischen Rahmen. -/
  organisatorischerRahmen : Bool
  /-- Z 3: unentgeltlich. -/
  unentgeltlich : Bool
  /-- Z 4: Zweck der Förderung der Allgemeinheit oder vorwiegend soziale Motive (Wertung). -/
  zweckAllgemeinheit : Wertung := .offen
  /-- Z 5: in Erwerbsabsicht (Wertung, Pflichtfeld). -/
  erwerbsabsicht : Wertung
  /-- Z 5: aufgrund eines Arbeitsverhältnisses oder im Rahmen einer Berufsausbildung (festgestellt). -/
  arbeitsverhaeltnisOderBerufsausbildung : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Satz 1: Liegt freiwilliges Engagement vor? Fehlt eine der Tatsachen (Z 1 bis 3, Arbeitsverhältnis oder
    Berufsausbildung nach Z 5), ist das Ergebnis `nein`, auch wenn Zweck oder Erwerbsabsicht offen sind (Kleene-`und`).
    Sind alle Tatsachen erfüllt, bleibt das Ergebnis `offen`, solange der Zweck oder die Erwerbsabsicht offen ist: nie
    `ja` aus einer offenen Wertung. -/
def Engagement.liegtVor (e : Engagement) : Wertung :=
  Wertung.und (Wertung.ofBool (e.freiwilligFuerAndere && e.organisatorischerRahmen && e.unentgeltlich &&
    !e.arbeitsverhaeltnisOderBerufsausbildung))
    (Wertung.und (Wertung.nicht e.erwerbsabsicht) e.zweckAllgemeinheit)

/-- Ein Ehrenamt in einer Hochschülervertretung, wie es BVwG W227 2259454-1 zugrunde lag: alle Tatsachen erfüllt,
    den Zweck nimmt das Beispiel als gegeben an und verneint die Erwerbsabsicht (Annahmen des Beispiels, nicht der
    Entscheidung). -/
def ehrenamtBeispiel : Engagement :=
  { freiwilligFuerAndere := true, organisatorischerRahmen := true, unentgeltlich := true,
    zweckAllgemeinheit := .ja, erwerbsabsicht := .nein, arbeitsverhaeltnisOderBerufsausbildung := false }

/-- Beispiele zu § 2 Abs 2: Das Ehrenamt ist Engagement; mit Entgelt nicht, auch bei offenem Zweck; bei offenem
    Zweck und erfüllten Tatsachen bleibt es offen; ebenso bei offener Erwerbsabsicht (nie `ja`); steht ein
    Arbeitsverhältnis fest, ist es `nein`, auch bei offener Erwerbsabsicht; wird die Erwerbsabsicht bejaht, ist es
    `nein`. -/
example :
    ehrenamtBeispiel.liegtVor = .ja ∧
    { ehrenamtBeispiel with unentgeltlich := false, zweckAllgemeinheit := .offen }.liegtVor = .nein ∧
    { ehrenamtBeispiel with zweckAllgemeinheit := .offen }.liegtVor = .offen ∧
    { ehrenamtBeispiel with erwerbsabsicht := .offen }.liegtVor = .offen ∧
    { ehrenamtBeispiel with erwerbsabsicht := .offen, zweckAllgemeinheit := .offen }.liegtVor = .offen ∧
    { ehrenamtBeispiel with erwerbsabsicht := .offen, arbeitsverhaeltnisOderBerufsausbildung := true }.liegtVor = .nein ∧
    { ehrenamtBeispiel with erwerbsabsicht := .ja }.liegtVor = .nein := by decide

/-- **Satz (feststehend schlägt offen, § 2 Abs 2; ausgewiesen, folgt aus dem Kleene-`und` der Definition):** Ist ein
    Entgelt vereinbart, liegt kein freiwilliges Engagement
    vor, gleich wie Zweck und Erwerbsabsicht gewertet werden. -/
theorem entgelt_schliesst_aus (e : Engagement) (h : e.unentgeltlich = false) : e.liegtVor = .nein := by
  unfold Engagement.liegtVor
  rw [h]; simp [Wertung.ofBool, Wertung.und]

/-- **Satz (Monotonie):** Wird der offene Zweck entschieden, ändert sich ein schon bestimmtes Ergebnis nicht
    (die Wertung des Zwecks geht monoton ein). -/
theorem liegtVor_monoton (e : Engagement) (w : Wertung) (h : Wertung.Verfeinert e.zweckAllgemeinheit w) :
    Wertung.Verfeinert e.liegtVor { e with zweckAllgemeinheit := w }.liegtVor :=
  Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) h)

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Monotonie, Schnittstelle):** Als Funktion der beiden Wertungen (Erwerbsabsicht, Zweck) ist
    `Engagement.liegtVor` monoton im Sinn von `Grundlagen.WertungSchnittstelle.Monoton`: Wird eine der Wertungen
    entschieden, ändert sich ein schon bestimmtes Ergebnis nicht. Die Erwerbsabsicht geht über `nicht` ein
    (`nicht_monoton`), die Verknüpfungen sind `und_monoton`. -/
theorem liegtVor_monoton_schnittstelle (e : Engagement) :
    Monoton (fun p : Wertung × Wertung =>
      ({ e with erwerbsabsicht := p.1, zweckAllgemeinheit := p.2 } : Engagement).liegtVor) :=
  fun _ _ h =>
    und_monoton (_, _) (_, _)
      ⟨Wertung.verfeinert_refl _, und_monoton (_, _) (_, _) ⟨nicht_monoton _ _ h.1, h.2⟩⟩

/-- **Satz (ausgewiesen, entfaltet `besondereForm`; Quelle BVwG W227 2259454-1):** Sonstiges Engagement ist keine
    besondere Form nach § 1 Abs 2 Z 2, auch wenn es alle Merkmale des § 2 Abs 2 erfüllt. Die Annahme wird im Beweis
    nicht gebraucht; das Beispiel `ehrenamtBeispiel` zeigt, dass sie erfüllbar ist. -/
theorem ehrenamt_keine_besondere_form (e : Engagement) (_h : e.liegtVor = .ja) :
    besondereForm .sonstigesEngagement = false := rfl

/-- Nicht-Leerheit zu `ehrenamt_keine_besondere_form`, und jeder Dienst ist eine besondere Form, das
    Solidaritätskorps nicht. -/
example : ehrenamtBeispiel.liegtVor = .ja ∧ besondereForm .sonstigesEngagement = false ∧
    besondereForm (.dienst .gedenkdienst) = true ∧ besondereForm .solidaritaetskorps = false := by decide

/-! ## Einsatzort (§ 7, § 24, § 27 Z 1 und 2) -/

/-- Lage der Einsatzstelle. -/
inductive Ort where
  /-- Einsatzstelle im Inland. -/
  | inland
  /-- Einsatzstelle im Ausland. -/
  | ausland
  deriving DecidableEq, Repr

/-- Zulässiger Einsatzort: Sozialjahr nur im Inland (§ 7), Umweltschutzjahr ebenso (§ 24 „sinngemäß“, **Lesart**),
    Gedenkdienst im In- und Ausland (§ 27 Z 1), Friedens- und Sozialdienst im Ausland (§ 27 Z 1), im Inland nur bei
    Fortsetzung nach einem Elementarereignis, Unglücksfall oder Notstand (§ 27 Z 2). -/
def ortZulaessig (d : Dienst) (o : Ort) (notstandFortsetzung : Bool) : Bool :=
  match d, o with
  | .sozialjahr, o | .umweltschutzjahr, o => o == .inland
  | .gedenkdienst, _ => true
  | .friedensdienst, .ausland | .sozialdienst, .ausland => true
  | .friedensdienst, .inland | .sozialdienst, .inland => notstandFortsetzung

/-- § 13a Abs 1 mit § 27 Z 2 Satz 2: Hat der Teilnehmende Anspruch auf Ersatz der Fahrtkosten (Freifahrt)?
    Abschnitte 2 und 3, Gedenkdienst im Inland, und ein im Inland fortgesetzter Dienst nach § 27 Z 2; an einem nach
    `ortZulaessig` unzulässigen Ort nie. -/
def freifahrt (d : Dienst) (o : Ort) (notstandFortsetzung : Bool) : Bool :=
  ortZulaessig d o notstandFortsetzung &&
  match d, o with
  | .sozialjahr, _ | .umweltschutzjahr, _ => true
  | .gedenkdienst, .inland => true
  | .gedenkdienst, .ausland => false
  | .friedensdienst, .inland | .sozialdienst, .inland => notstandFortsetzung
  | .friedensdienst, .ausland | .sozialdienst, .ausland => false

/-- **Satz (Freifahrt genau im Inland):** Für einen nach §§ 7, 24 und 27 Z 1 und 2 zulässigen Einsatz besteht
    Freifahrt genau dann, wenn die Einsatzstelle im Inland liegt. -/
theorem freifahrt_gdw (d : Dienst) (o : Ort) (n : Bool) (h : ortZulaessig d o n = true) :
    freifahrt d o n = true ↔ o = .inland := by
  cases d <;> cases o <;> cases n <;> simp_all [ortZulaessig, freifahrt]

/-- **Satz (Freifahrt nur an zulässigem Ort):** Wer Freifahrt hat, leistet den Dienst an einem zulässigen Ort im
    Inland. Zusammen mit `freifahrt_gdw`: Freifahrt genau für zulässige Einsätze im Inland. -/
theorem freifahrt_nur_zulaessig_inland (d : Dienst) (o : Ort) (n : Bool) (h : freifahrt d o n = true) :
    ortZulaessig d o n = true ∧ o = .inland := by
  cases d <;> cases o <;> cases n <;> simp_all [ortZulaessig, freifahrt]

/-- **Satz:** Ein Friedens- oder Sozialdienst gibt Freifahrt nur bei Fortsetzung im Inland nach § 27 Z 2. -/
theorem friedensdienst_freifahrt_nur_im_notstand (d : Dienst) (o : Ort) (n : Bool)
    (hd : d = .friedensdienst ∨ d = .sozialdienst) (h : freifahrt d o n = true) :
    n = true ∧ o = .inland := by
  rcases hd with rfl | rfl <;> cases o <;> cases n <;> simp_all [ortZulaessig, freifahrt]

/-- Beispiele: Sozialjahr mit Freifahrt; Gedenkdienst in Israel ohne, in Mauthausen mit; Sozialdienst im Ausland
    ohne, nach einem Notstand im Inland fortgesetzt mit; ein Sozialjahr im Ausland ist unzulässig. -/
example :
    freifahrt .sozialjahr .inland false = true ∧
    freifahrt .gedenkdienst .ausland false = false ∧ freifahrt .gedenkdienst .inland false = true ∧
    freifahrt .sozialdienst .ausland false = false ∧ freifahrt .sozialdienst .inland true = true ∧
    ortZulaessig .sozialdienst .inland false = false ∧ ortZulaessig .sozialjahr .ausland false = false ∧
    freifahrt .sozialjahr .ausland false = false := by
  decide

/-- Anwendung von `freifahrt_gdw` und `friedensdienst_freifahrt_nur_im_notstand` auf konkrete Einsätze: Gedenkdienst
    in Mauthausen (zulässig, im Inland) mit Freifahrt; Gedenkdienst in Israel (zulässig, im Ausland) ohne; ein
    Sozialdienst im Ausland ohne, auch wenn anderswo ein Notstand eingetreten ist. -/
example : freifahrt .gedenkdienst .inland false = true ∧ freifahrt .gedenkdienst .ausland false = false ∧
    freifahrt .sozialdienst .ausland true = false := by
  refine ⟨(freifahrt_gdw .gedenkdienst .inland false rfl).mpr rfl, ?_, ?_⟩
  · cases h : freifahrt .gedenkdienst .ausland false
    · rfl
    · exact absurd ((freifahrt_gdw .gedenkdienst .ausland false rfl).mp h) (by decide)
  · cases h : freifahrt .sozialdienst .ausland true
    · rfl
    · exact absurd (friedensdienst_freifahrt_nur_im_notstand _ _ _ (Or.inr rfl) h).2 (by decide)

/-! ## Taschengeld (§ 8 Abs 4 Z 6, § 27 Z 7) -/

/-- Untergrenze des Taschengelds in Prozent des Monatsbetrags nach § 5 Abs 2 ASVG: 75 % (§ 8 Abs 4 Z 6), 10 % bei
    einem Dienst nach Abschnitt 4 an einer Einsatzstelle im Ausland (§ 27 Z 7). -/
def untergrenzeProzent (d : Dienst) (o : Ort) : Nat :=
  if d.abschnitt4 && o == .ausland then 10 else 75

/-- § 8 Abs 4 Z 6, § 27 Z 2 und Z 7: Liegt ein monatliches Taschengeld (Cent) zwischen der Untergrenze und 100 % des
    Monatsbetrags `grenze` (Cent)? Ganzzahlig: `prozent · grenze ≤ 100 · betrag` und `betrag ≤ grenze`. An einem nach
    `ortZulaessig` unzulässigen Ort (etwa ein Sozialjahr im Ausland) nie. `notstandFortsetzung` ist wie bei `freifahrt`
    der Fall des § 27 Z 2: Ein Friedens- oder Sozialdienst, der nach einem Elementarereignis, Unglücksfall oder
    Notstand im Inland fortgesetzt wird, ist an einem zulässigen Ort (Z 2: die Teilnehmenden „sind … einzusetzen“);
    seine Einsatzstelle liegt im Inland, daher gilt die Untergrenze von 75 % (§ 8 Abs 4 Z 6 sinngemäß nach dem
    Einleitungssatz des § 27; Z 7 weicht nur für Einsatzstellen im Ausland ab). Ohne Notstandsfortsetzung (`false`) gelten
    §§ 7, 24 und 27 Z 1 allein. -/
def taschengeldZulaessig (d : Dienst) (o : Ort) (notstandFortsetzung : Bool) (grenze betrag : Nat) : Bool :=
  ortZulaessig d o notstandFortsetzung && untergrenzeProzent d o * grenze ≤ 100 * betrag && betrag ≤ grenze

/-- § 8 Abs 4 Z 6 in der Fassung vom 31. August 2023 (historisch): mindestens 50 % und höchstens 100 %. Für
    Einsatzstellen im Ausland galt damals ebenfalls § 27 (hier nicht verglichen). -/
def taschengeldZulaessigBis2023 (grenze betrag : Nat) : Bool :=
  50 * grenze ≤ 100 * betrag && betrag ≤ grenze

open ASVG.Pflichtversicherung in
/-- **Grenzen 2026 (beidseitig, auf den Cent):** Im Sozialjahr (Inland) sind 413,33 Euro das kleinste zulässige
    Taschengeld (75 % von 551,10 Euro sind 413,325 Euro), 413,32 Euro zu wenig; 551,10 Euro das größte, 551,11 Euro zu
    viel. Im Gedenkdienst im Ausland genügen 55,11 Euro, 55,10 Euro nicht; im Inland gelten auch für ihn 75 %. Ein
    Sozialjahr im Ausland ist unzulässig, jedes Taschengeld dafür auch. -/
theorem taschengeld_grenzen_2026 :
    taschengeldZulaessig .sozialjahr .inland false grenze2026 41333 = true ∧
    taschengeldZulaessig .sozialjahr .inland false grenze2026 41332 = false ∧
    taschengeldZulaessig .sozialjahr .inland false grenze2026 55110 = true ∧
    taschengeldZulaessig .sozialjahr .inland false grenze2026 55111 = false ∧
    taschengeldZulaessig .gedenkdienst .ausland false grenze2026 5511 = true ∧
    taschengeldZulaessig .gedenkdienst .ausland false grenze2026 5510 = false ∧
    taschengeldZulaessig .gedenkdienst .inland false grenze2026 5511 = false ∧
    taschengeldZulaessig .sozialjahr .ausland false grenze2026 55110 = false := by
  decide

/-- **Satz (Novelle 2023 strenger, im Inland):** Jedes Taschengeld, das nach der geltenden Fassung im Inland zulässig
    ist, war es auch nach der Fassung bis 31. August 2023 (am selben Monatsbetrag). Einsatzstellen im Ausland sind nicht
    verglichen. -/
theorem neu_strenger_als_alt (d : Dienst) (grenze betrag : Nat)
    (h : taschengeldZulaessig d .inland false grenze betrag = true) :
    taschengeldZulaessigBis2023 grenze betrag = true := by
  cases d <;>
  simp only [taschengeldZulaessig, ortZulaessig, untergrenzeProzent, Dienst.abschnitt4, taschengeldZulaessigBis2023,
    Bool.and_eq_true, decide_eq_true_eq] at h ⊢ <;> simp at h <;> omega

open ASVG.Pflichtversicherung in
/-- Anwendung von `neu_strenger_als_alt`: 413,33 Euro im Sozialjahr 2026 hätten auch nach der alten Fassung genügt. -/
example : taschengeldZulaessigBis2023 grenze2026 41333 = true :=
  neu_strenger_als_alt .sozialjahr grenze2026 41333 (by decide)

open ASVG.Pflichtversicherung in
/-- **Satz (Vorher/Nachher):** 275,55 Euro (50 % von 551,10 Euro) genügten bis 31. August 2023, heute nicht mehr. -/
theorem fuenfzig_prozent_nicht_mehr_genug :
    taschengeldZulaessigBis2023 grenze2026 27555 = true ∧
    taschengeldZulaessig .sozialjahr .inland false grenze2026 27555 = false := by
  decide

/-- **Satz (Ausland weiter):** Was für einen Dienst nach Abschnitt 4 im Inland zulässig ist, ist es auch im Ausland;
    die Obergrenze ist gleich. -/
theorem inland_zulaessig_dann_ausland (d : Dienst) (hd : d.abschnitt4 = true) (grenze betrag : Nat)
    (h : taschengeldZulaessig d .inland false grenze betrag = true) :
    taschengeldZulaessig d .ausland false grenze betrag = true := by
  cases d <;> simp [Dienst.abschnitt4] at hd <;>
  simp only [taschengeldZulaessig, ortZulaessig, untergrenzeProzent, Dienst.abschnitt4, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢ <;> simp at h ⊢ <;> omega

open ASVG.Pflichtversicherung in
/-- Anwendung von `inland_zulaessig_dann_ausland`: 413,33 Euro im Gedenkdienst sind im In- und im Ausland zulässig. -/
example : taschengeldZulaessig .gedenkdienst .ausland false grenze2026 41333 = true :=
  inland_zulaessig_dann_ausland .gedenkdienst rfl grenze2026 41333 (by decide)

/-- **Satz (Notstandsfortsetzung im Inland, § 27 Z 2):** Ein im Inland fortgesetzter Friedens- oder Sozialdienst hat
    dasselbe zulässige Taschengeld wie ein Dienst im Inland sonst (75 bis 100 %), etwa ein Freiwilliges Sozialjahr; ohne
    Fortsetzung ist ein Taschengeld für diesen Dienst im Inland nie zulässig (der Ort ist unzulässig). -/
theorem taschengeld_notstand_inland (d : Dienst) (hd : d = .friedensdienst ∨ d = .sozialdienst) (grenze betrag : Nat) :
    taschengeldZulaessig d .inland true grenze betrag = taschengeldZulaessig .sozialjahr .inland false grenze betrag ∧
    taschengeldZulaessig d .inland false grenze betrag = false := by
  rcases hd with rfl | rfl <;>
  simp [taschengeldZulaessig, ortZulaessig, untergrenzeProzent, Dienst.abschnitt4]

open ASVG.Pflichtversicherung in
/-- **Beispiel (§ 27 Z 2, #889):** Ein Sozialdienst, der nach einem Notstand im Inland fortgesetzt wird, hat 2026 ein
    zulässiges Taschengeld zwischen 413,33 und 551,10 Euro; 413,32 Euro sind zu wenig. Ohne Notstand ist ein Sozialdienst
    im Inland nicht zulässig, jedes Taschengeld dafür auch (früher sagte das Modell das auch für den Notstandsfall). -/
example :
    taschengeldZulaessig .sozialdienst .inland true grenze2026 55110 = true ∧
    taschengeldZulaessig .sozialdienst .inland true grenze2026 41333 = true ∧
    taschengeldZulaessig .sozialdienst .inland true grenze2026 41332 = false ∧
    taschengeldZulaessig .sozialdienst .inland true grenze2026 55111 = false ∧
    taschengeldZulaessig .friedensdienst .inland true grenze2026 41333 = true ∧
    taschengeldZulaessig .friedensdienst .inland true grenze2026 41332 = false ∧
    taschengeldZulaessig .sozialdienst .inland false grenze2026 55110 = false := by decide

open ASVG.Pflichtversicherung in
/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Friedens- und Sozialdienst an einer Einsatzstelle im Ausland
    haben dieselbe Untergrenze von 10 % wie der Gedenkdienst im Ausland (§ 27 Z 7), beidseitig auf den Cent; die alte
    Fassung bis 31. August 2023 verlangte genau 50 % (275,55 Euro ja, 275,54 Euro nein; 551,10 Euro ja, 551,11 Euro
    nein); `untergrenzeProzent` gibt 75 % für Dienste im Inland und im Sozialjahr auch ausdrücklich im Ausland (dort
    ist es wegen `ortZulaessig` nie erreichbar). -/
example :
    taschengeldZulaessig .friedensdienst .ausland false grenze2026 5511 = true ∧
    taschengeldZulaessig .friedensdienst .ausland false grenze2026 5510 = false ∧
    taschengeldZulaessig .sozialdienst .ausland false grenze2026 5511 = true ∧
    taschengeldZulaessig .sozialdienst .ausland false grenze2026 5510 = false ∧
    ortZulaessig .friedensdienst .ausland false = true ∧ ortZulaessig .sozialdienst .ausland false = true ∧
    taschengeldZulaessigBis2023 grenze2026 27555 = true ∧ taschengeldZulaessigBis2023 grenze2026 27554 = false ∧
    taschengeldZulaessigBis2023 grenze2026 55110 = true ∧ taschengeldZulaessigBis2023 grenze2026 55111 = false ∧
    untergrenzeProzent .sozialjahr .ausland = 75 ∧ untergrenzeProzent .friedensdienst .inland = 75 ∧
    untergrenzeProzent .gedenkdienst .ausland = 10 := by
  decide

/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Jedes der Merkmale Z 1, Z 2, Z 3 und Z 5 des § 2 Abs 2 fehlt
    für sich allein genügt, damit kein freiwilliges Engagement vorliegt, auch bei offenem oder bejahtem Zweck. -/
example :
    { ehrenamtBeispiel with freiwilligFuerAndere := false }.liegtVor = .nein ∧
    { ehrenamtBeispiel with organisatorischerRahmen := false }.liegtVor = .nein ∧
    { ehrenamtBeispiel with unentgeltlich := false }.liegtVor = .nein ∧
    { ehrenamtBeispiel with arbeitsverhaeltnisOderBerufsausbildung := true }.liegtVor = .nein ∧
    { ehrenamtBeispiel with erwerbsabsicht := .ja }.liegtVor = .nein ∧
    { ehrenamtBeispiel with zweckAllgemeinheit := .nein }.liegtVor = .nein := by
  decide

end AustrianLawLean.FreiwG.Dienste
