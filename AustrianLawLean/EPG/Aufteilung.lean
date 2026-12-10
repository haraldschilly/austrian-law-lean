import AustrianLawLean.EheG.Aufteilung
import AustrianLawLean.Grundlagen.Datum

/-!
# Aufteilung des Gebrauchsvermögens und der Ersparnisse (§§ 24, 25, 34, 37, 38 EPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026. EPG § 24 (`NOR40112725`), § 25 (`NOR40112726`), § 34
(`NOR40112735`), § 37 (`NOR40112738`), § 38 (`NOR40112739`). Das Modul schließt an `EheG.Aufteilung` an (§§ 81 ff
EheG) und modelliert nur, was im EPG anders oder eigens geregelt ist. Eine zum 1. Jänner 2027 oder später
kundgemachte Fassung gibt es im RIS nicht.

Zitate:
* **§ 24 Abs 1 EPG:** „Wird die eingetragene Partnerschaft, außer im Fall des Todes oder der Todeserklärung,
  aufgelöst oder für nichtig erklärt, so sind das partnerschaftliche Gebrauchsvermögen und die partnerschaftlichen
  Ersparnisse zwischen beiden eingetragenen Partnern aufzuteilen.“
* **§ 24 Abs 2 EPG:** „Partnerschaftliches Gebrauchsvermögen sind die beweglichen oder unbeweglichen
  körperlichen Sachen, die während aufrechter Lebensgemeinschaft dem Gebrauch beider Teile gedient haben; hierzu
  gehören auch der Hausrat und die gemeinsame Wohnung.“
* **§ 24 Abs 3 EPG:** „Partnerschaftliche Ersparnisse sind Wertanlagen, gleich welcher Art, die beide Teile
  während aufrechter Lebensgemeinschaft angesammelt haben und die ihrer Art nach üblicherweise für eine
  Verwertung bestimmt sind.“
* **§ 25 Abs 1 EPG:** „Der Aufteilung unterliegen nicht Sachen (§ 24), die 1. ein Teil in die eingetragene
  Partnerschaft eingebracht, von Todes wegen erworben oder ihm ein Dritter geschenkt hat, 2. dem persönlichen
  Gebrauch eines Teils allein oder der Ausübung seines Berufes dienen, 3. zu einem Unternehmen gehören oder
  4. Anteile an einem Unternehmen sind, außer es handelt sich um bloße Wertanlagen.“
* **§ 25 Abs 2 EPG:** „Die partnerschaftliche Wohnung, die ein Teil in die eingetragene Partnerschaft eingebracht
  oder von Todes wegen erworben oder die ihm ein Dritter geschenkt hat, ist in die Aufteilung dann einzubeziehen,
  wenn dies vereinbart wurde oder wenn der andere Teil auf ihre Weiterbenützung zur Sicherung seiner
  Lebensbedürfnisse angewiesen ist. Gleiches gilt für den Hausrat, wenn der andere Teil auf seine Weiterbenützung
  zur Sicherung seiner Lebensbedürfnisse angewiesen ist.“
* **§ 34 Abs 1 EPG:** „Hat ein eingetragener Partner ohne ausdrückliche oder stillschweigende Zustimmung des
  anderen frühestens zwei Jahre vor Einbringung der Klage oder des Antrags auf Auflösung der eingetragenen
  Partnerschaft oder, wenn die Lebensgemeinschaft vor Einbringung der Klage oder des Antrags aufgehoben worden
  ist, frühestens zwei Jahre vor dieser Aufhebung Gebrauchsvermögen oder Ersparnisse in einer Weise verringert,
  die der Gestaltung der Lebensverhältnisse beider Teile während der Lebensgemeinschaft widerspricht, so ist der
  Wert des Fehlenden in die Aufteilung einzubeziehen.“
* **§ 37 Abs 1 EPG:** „Soweit eine Aufteilung nach den vorstehenden Bestimmungen nicht erzielt werden kann, hat
  das Gericht einem eingetragenen Partner eine billige Ausgleichszahlung an den anderen aufzuerlegen.“
* **§ 38 EPG:** „Der Anspruch auf Aufteilung des Gebrauchsvermögens und der Ersparnisse erlischt, wenn er nicht
  binnen einem Jahr nach Eintritt der Rechtskraft der Auflösung der eingetragenen Partnerschaft durch Vertrag
  oder Vergleich anerkannt oder gerichtlich geltend gemacht wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EPG §24"`, `"EPG §25"`, `"EPG §38"` (beim Gericht `Justiz`): keine Treffer. Auch eine Volltextsuche (Justiz, Verfassungsgerichtshof)
nach eingetragener Partnerschaft, Aufteilung, Wohnung und Kind ergab keine Entscheidung zu § 25 Abs 2 EPG oder zur
Reichweite von § 43 Abs 1 Z 27 EPG. Materialien zu Z 27: siehe Befunde (Issue #165). Die
umfangreiche Rechtsprechung zu §§ 81 ff EheG wurde nicht abgefragt und nicht auf das EPG übertragen (Analogie nur
nach Rechtsprechung zu klären).

## Befunde

* **Keine Ausnahme für das Kind bei der Wohnung (`ohne_kindesbedarf`, `epg_nicht_weiter_als_eheg`,
  `kindesbedarf_nur_im_eheg`):** § 82 Abs 2 Satz 1 EheG zieht die eingebrachte, geerbte oder geschenkte Ehewohnung in
  die Aufteilung ein, wenn dies vereinbart wurde, der andere Ehegatte angewiesen ist **oder ein gemeinsames Kind
  einen berücksichtigungswürdigen Bedarf hat**. § 25 Abs 2 EPG nennt nur die ersten beiden Fälle. Im Modell
  entscheidet der Kindesbedarf bei der Partnerschaft nichts; alles, was nach dem EPG-Modell aufteilbar ist, ist es
  auch nach dem EheG-Modell, nicht umgekehrt. Ob § 43 Abs 1 Z 27 (sinngemäße Anwendung der die gemeinsamen
  Kinder betreffenden kindschaftsrechtlichen Bestimmungen) die Lücke schließt, ist eine offene Auslegungsfrage und
  nicht modelliert. Issue #165, teilweise: Z 27 (`NOR40233249`; angefügt durch AdRÄG 2013, in Kraft seit
  1. August 2013, Fassung ab diesem Tag `NOR40154956`, gleicher Wortlaut) lautet „27. die jeweiligen, die gemeinsamen Kinder betreffenden ehe- und
  kindschaftsrechtlichen Bestimmungen, die die Gestaltung der ehelichen Lebensgemeinschaft sowie die Voraussetzungen
  und Folgen der Auflösung oder Scheidung der Ehe regeln.“ Die Erläuterungen dazu (**Materialien**, nicht bindend:
  ErläutRV 2403 BlgNR XXIV. GP, Zu § 43 EPG) sagen: „Insbesondere sollen daher für diese Fälle die §§ 91, 92, 179, 180
  und 231 ABGB, aber auch die §§ 55a, 68a, 82, 83 und 97 EheG relevant sein.“ Das nennt § 82 EheG ausdrücklich, sagt
  aber nicht, dass dessen Kindesbedarf-Tatbestand (Abs 2) neben § 25 Abs 2 EPG gilt. Entscheidungen dazu fehlen im RIS
  (Justiz und Verfassungsgerichtshof, Volltextsuchen zu eingetragenen Partnern, Aufteilung und Wohnung ohne Treffer);
  das Modell bleibt beim Wortlaut des § 25 Abs 2 (Lesart).
* **Kein Aufteilungsanspruch beim Tod (`tod_keine_aufteilung`):** § 24 Abs 1 nimmt den Tod und die
  Todeserklärung aus; bei Auflösung durch Urteil oder gemeinsamen Antrag und bei Nichtigerklärung besteht der
  Anspruch.
* **Das Jahr (`nach_einem_jahr_erloschen`):** Wird der Aufteilungsanspruch nicht binnen einem Jahr nach Rechtskraft
  anerkannt oder geltend gemacht, erlischt er, gleich welcher Wert (Lesart für das Fristende, siehe Annahmen).
* **Zwei Jahre zurück (`verringerung_nach_zwei_jahren_nicht`):** Eine Verringerung des Vermögens wird nur
  einbezogen, wenn sie höchstens zwei Jahre vor der Klage (oder der Aufhebung der Lebensgemeinschaft) liegt, ohne
  Zustimmung geschah und der bisherigen Gestaltung widerspricht. Das Modell rechnet hier mit Kalenderdaten; das
  Modell des § 91 Abs 1 EheG (`EheG.Aufteilung.verringerungEinzubeziehen`) rechnet mit verstrichenen Monaten ohne den
  Tag gleicher Benennung und stimmt damit mit den Kalenderdaten überein (`monatsmodell_wie_kalenderdaten`; früher
  rechnete es mit `≤ 24` und ließ 24 Monate und 26 Tage noch zu, behoben im Review AP 162).
* **Ausgleichszahlung (`ausgleich_erhaelt_masse`):** Die Zahlung nach § 37 ändert die Summe der Werte nicht; bei
  gleichen Zuteilungen und halber Quote ist nichts zu zahlen. Das Modell übernimmt `EheG.Aufteilung.ausgleichszahlungAnB`.

**Annahmen:** (1) Geld in Cent. (2) Die Quote in Prozent ist ein Parameter (Billigkeit, § 26 Abs 1 EPG, nicht
modelliert). (3) Die Fristen der §§ 34 und 38 enden nach **Lesart** mit dem Tag gleicher Benennung ein Jahr
(zwei Jahre) später (wie § 902 Abs 2 ABGB, `Grundlagen.Datum.plusJahre`, Klemmung am 29. Februar); das EPG
ordnet das nicht an, Rechtsprechung dazu wurde nicht gefunden. (4) Der Tag der Anerkennung oder gerichtlichen
Geltendmachung in § 38 kann auch vor der Rechtskraft liegen (der Wortlaut nennt nur eine Obergrenze).

## Nicht modelliert

* Die Billigkeitsabwägung (§ 26), das Vermeidungsgebot für Berührung (§ 27), die gerichtlichen Anordnungen
  (§§ 28 bis 33, 36), Dienstwohnungen (§ 31), Unternehmen (§ 34 Abs 2 und 3), Schulden (§ 35), die Stundung und
  Teilbeträge der Ausgleichszahlung (§ 37 Abs 2), Übergang des Anspruchs (§ 39), Verträge im Voraus (§ 40), Haftung
  für Kredite (§ 41), Bewertung.
* Die Aufteilung im Todesfall (Erbrecht: `ABGB.Erbrecht`, §§ 744 ff ABGB).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EPG.Aufteilung

open Grundlagen

/-! ## Gegenstand der Aufteilung (§§ 24, 25) -/

/-- Der Anlass, aus dem die Partnerschaft endet. -/
inductive Anlass where
  /-- Auflösung durch gerichtliche Entscheidung (§ 13 Abs 1, §§ 14, 15). -/
  | aufloesungUrteil
  /-- Gemeinsame Auflösung nach § 15 Abs 5. -/
  | aufloesungEinvernehmlich
  /-- Nichtigerklärung (§ 19). -/
  | nichtigerklaerung
  /-- Tod eines Partners. -/
  | tod
  /-- Todeserklärung eines Partners. -/
  | todeserklaerung
  deriving DecidableEq, Repr

/-- § 24 Abs 1 EPG: Besteht ein Aufteilungsanspruch? Nicht beim Tod und bei der Todeserklärung. -/
def aufteilungsanspruch : Anlass → Bool
  | .tod => false
  | .todeserklaerung => false
  | _ => true

/-- Befund: Beim Tod und bei der Todeserklärung besteht kein Aufteilungsanspruch nach § 24, sonst immer
    (ausgewiesen: entfaltet `aufteilungsanspruch`). -/
theorem tod_keine_aufteilung :
    aufteilungsanspruch .tod = false ∧ aufteilungsanspruch .todeserklaerung = false ∧
    aufteilungsanspruch .aufloesungUrteil = true ∧ aufteilungsanspruch .aufloesungEinvernehmlich = true ∧
    aufteilungsanspruch .nichtigerklaerung = true := by
  decide

/-- §§ 24, 25 EPG: Unterliegt die Sache der Aufteilung? Dieselben Merkmale wie bei § 81 und § 82 EheG
    (`EheG.Aufteilung.Sache`), aber ohne die Ausnahme des gemeinsamen Kindes bei der Wohnung: § 25 Abs 2 EPG
    kennt nur die Vereinbarung und das Angewiesensein des anderen Teils; das Feld `kindBedarf` bleibt
    unberücksichtigt. -/
def aufteilbar (s : EheG.Aufteilung.Sache) : Bool :=
  EheG.Aufteilung.aufteilbar { s with kindBedarf := false }

/-- Befund: Der Bedarf eines gemeinsamen Kindes ändert bei eingetragenen Partnern nichts an der
    Aufteilbarkeit. -/
theorem ohne_kindesbedarf (s : EheG.Aufteilung.Sache) (b : Bool) :
    aufteilbar { s with kindBedarf := b } = aufteilbar s := rfl

/-- Befund: Was nach dem EPG-Modell aufteilbar ist, ist es auch nach dem EheG-Modell (nicht umgekehrt, siehe
    `kindesbedarf_nur_im_eheg`). -/
theorem epg_nicht_weiter_als_eheg (s : EheG.Aufteilung.Sache) (h : aufteilbar s = true) :
    EheG.Aufteilung.aufteilbar s = true := by
  unfold aufteilbar at h
  rcases s with ⟨art, b1, b2, b3, b4, b5, b6, b7⟩
  cases art <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> cases b5 <;> cases b6 <;> cases b7 <;>
    simp_all [EheG.Aufteilung.aufteilbar, EheG.Aufteilung.ausnahmeWohnung]

/-- Befund (Unterschied zum EheG): Die geerbte Wohnung, auf die ein gemeinsames Kind angewiesen ist, wird nach
    § 82 Abs 2 EheG aufgeteilt, nach § 25 Abs 2 EPG nicht; ist der andere Teil auf sie angewiesen, wird sie nach
    beiden aufgeteilt. -/
theorem kindesbedarf_nur_im_eheg :
    let w : EheG.Aufteilung.Sache :=
      { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, kindBedarf := true }
    EheG.Aufteilung.aufteilbar w = true ∧ aufteilbar w = false ∧
    aufteilbar { w with kindBedarf := false, anderer_angewiesen := true } = true := by
  decide

/-- Beispiele: gemeinsames Konto und gemeinsames Auto aufteilbar, Geschenk und persönlicher Gebrauch nicht. -/
example :
    aufteilbar { art := .ersparnis } = true ∧ aufteilbar { art := .gebrauchsvermoegen } = true ∧
    aufteilbar { art := .gebrauchsvermoegen, eingebrachtOderGeerbtOderGeschenkt := true } = false ∧
    aufteilbar { art := .gebrauchsvermoegen, persoenlichOderBeruf := true } = false ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, einbeziehungVereinbart := true }
      = true := by
  decide

/-! ## Verringerung, Ausgleich und Frist (§§ 34 Abs 1, 37, 38) -/

/-- § 34 Abs 1 EPG (Lesart für die Zweijahresgrenze, siehe Annahmen): Wird die Verringerung in die
    Aufteilung einbezogen? `verringerung`: Tag der Verringerung; `bezug`: Tag der Einbringung der Klage oder
    des Antrags auf Auflösung, oder (wenn die Lebensgemeinschaft vorher aufgehoben wurde) Tag der Aufhebung;
    `zugestimmt`: ausdrückliche oder stillschweigende Zustimmung des anderen; `widerspricht`: die Verringerung
    widerspricht der Gestaltung der Lebensverhältnisse während der Lebensgemeinschaft (Wertung). -/
def verringerungEinzubeziehen (verringerung bezug : Datum) (zugestimmt widerspricht : Bool) : Bool :=
  Datum.le bezug (verringerung.plusJahre 2) && !zugestimmt && widerspricht

/-- Befund: Liegt die Verringerung mehr als zwei Jahre vor dem Bezugstag, wird sie nie einbezogen. -/
theorem verringerung_nach_zwei_jahren_nicht (v b : Datum) (z w : Bool)
    (h : Datum.lt (v.plusJahre 2) b = true) : verringerungEinzubeziehen v b z w = false := by
  simp [verringerungEinzubeziehen, Datum.le_eq_false_of_lt _ _ h]

/-- Beispiele: Klage am 5. April 2026; eine Verringerung am 10. März 2024 liegt mehr als zwei Jahre davor (nicht
    einbezogen), am 5. April 2024 genau zwei Jahre davor (einbezogen); mit Zustimmung oder ohne Widerspruch
    zur bisherigen Gestaltung nie. -/
theorem verringerung_beispiele :
    verringerungEinzubeziehen ⟨2024, 3, 10⟩ ⟨2026, 4, 5⟩ false true = false ∧
    verringerungEinzubeziehen ⟨2024, 4, 5⟩ ⟨2026, 4, 5⟩ false true = true ∧
    verringerungEinzubeziehen ⟨2025, 1, 1⟩ ⟨2026, 4, 5⟩ true true = false ∧
    verringerungEinzubeziehen ⟨2025, 1, 1⟩ ⟨2026, 4, 5⟩ false false = false := by
  decide

/-- Befund (Vergleich mit dem Monatsmodell des EheG): Eine Verringerung am 10. März 2024 und eine Klage am
    5. April 2026 liegen 24 Monate (und 26 Tage) auseinander, am 5. April 2024 und am 5. April 2026 genau zwei Jahre
    (23 verstrichene Monate, der Tag gleicher Benennung zählt nicht mit). Das Monatsmodell des § 91 EheG
    (`< 24`) und die Rechnung mit Kalenderdaten kommen in beiden Fällen zum selben Ergebnis. -/
theorem monatsmodell_wie_kalenderdaten :
    EheG.Aufteilung.verringerungEinzubeziehen 24 false true = false ∧
    verringerungEinzubeziehen ⟨2024, 3, 10⟩ ⟨2026, 4, 5⟩ false true = false ∧
    EheG.Aufteilung.verringerungEinzubeziehen 23 false true = true ∧
    verringerungEinzubeziehen ⟨2024, 4, 5⟩ ⟨2026, 4, 5⟩ false true = true := by
  decide

/-- § 37 Abs 1 EPG: Die Ausgleichszahlung in Cent, die A an B zu zahlen hat (negativ: B zahlt an A), wenn A
    Werte `zuA` und B Werte `zuB` zugeteilt bekommen und die Aufteilungsquote von A `quoteA` Prozent beträgt
    (Billigkeit, Parameter). Wie `EheG.Aufteilung.ausgleichszahlungAnB` (§ 83 EheG); der Anteil von A wird
    abgerundet. -/
def ausgleichszahlungAnB (zuA zuB : Int) (quoteA : Nat) : Int :=
  EheG.Aufteilung.ausgleichszahlungAnB zuA zuB quoteA

/-- Befund: Die Ausgleichszahlung ändert die Gesamtsumme nicht. -/
theorem ausgleich_erhaelt_masse (zuA zuB : Int) (q : Nat) :
    (zuA - ausgleichszahlungAnB zuA zuB q) + (zuB + ausgleichszahlungAnB zuA zuB q) = zuA + zuB :=
  EheG.Aufteilung.ausgleich_erhaelt_masse zuA zuB q

/-- Beispiel in Cent: Erhält A Werte von 300.000,00 Euro und B 100.000,00 Euro, zahlt A bei halber Quote
    100.000,00 Euro an B; bei Quote 60 % für A nur 60.000,00 Euro; sind beide Zuteilungen gleich groß,
    ist nichts zu zahlen. -/
example :
    ausgleichszahlungAnB 30000000 10000000 50 = 10000000 ∧
    ausgleichszahlungAnB 30000000 10000000 60 = 6000000 ∧
    ausgleichszahlungAnB 20000000 20000000 50 = 0 := by
  decide

/-- § 38 EPG (Lesart für das Fristende, siehe Annahmen): Letzter Tag der Jahresfrist nach Eintritt der
    Rechtskraft der Auflösung. -/
def fristEnde (rechtskraft : Datum) : Datum := rechtskraft.plusJahre 1

/-- § 38 EPG: Bleibt der Aufteilungsanspruch bestehen? `anerkanntOderGeltendGemacht`: der Anspruch ist durch
    Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht worden; `tag`: Tag dieser Anerkennung oder
    Geltendmachung. -/
def anspruchBleibt (rechtskraft tag : Datum) (anerkanntOderGeltendGemacht : Bool) : Bool :=
  anerkanntOderGeltendGemacht && Datum.le tag (fristEnde rechtskraft)

/-- Befund: Nach Ablauf der Jahresfrist bleibt der Anspruch nie bestehen, wie auch immer er später anerkannt
    oder geltend gemacht wird. -/
theorem nach_einem_jahr_erloschen (r t : Datum) (b : Bool) (h : Datum.lt (fristEnde r) t = true) :
    anspruchBleibt r t b = false := by
  simp [anspruchBleibt, Datum.le_eq_false_of_lt _ _ h]

/-- Beispiele: Rechtskraft am 15. März 2027; geltend gemacht am 15. März 2028 noch rechtzeitig, am
    16. März 2028 erloschen; ohne Anerkennung oder Geltendmachung bleibt nichts. -/
theorem anspruch_beispiele :
    anspruchBleibt ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ true = true ∧
    anspruchBleibt ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ true = false ∧
    anspruchBleibt ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩ false = false := by
  decide

end AustrianLawLean.EPG.Aufteilung
