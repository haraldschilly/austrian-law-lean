import AustrianLawLean.FreiwG.Dienste

/-!
# Familienbeihilfe während eines Freiwilligendienstes (§ 2 Abs 1 lit a und l FLAG)

Familienlastenausgleichsgesetz 1967 (FLAG 1967), BGBl. Nr. 376/1967. Fassung: RIS, geltende Fassung am 11. Dezember
2026, CC BY 4.0. § 2 (`NOR40280887`).

Zitat:
* **§ 2 Abs 1 FLAG** (Einleitung, lit a und lit l): „Anspruch auf Familienbeihilfe haben Personen, die im
  Bundesgebiet einen Wohnsitz oder ihren gewöhnlichen Aufenthalt haben, a) für minderjährige Kinder, […] l) für
  volljährige Kinder, die das 24. Lebensjahr noch nicht vollendet haben und die teilnehmen am aa) Freiwilligen
  Sozialjahr nach Abschnitt 2 des Freiwilligengesetzes, BGBl. I Nr. 17/2012, bb) Freiwilligen Umweltschutzjahr nach
  Abschnitt 3 des Freiwilligengesetzes, BGBl. I Nr. 17/2012, cc) Gedenkdienst, Friedens- und Sozialdienst im Ausland
  nach Abschnitt 4 des Freiwilligengesetzes, BGBl. I Nr. 17/2012, dd) Europäischen Solidaritätskorps nach der
  Verordnung (EU) 2021/888 des Europäischen Parlaments und des Rates vom 20. Mai 2021 zur Aufstellung des Programms
  für das Europäische Solidaritätskorps und zur Aufhebung der Verordnungen (EU) 2018/1475 und (EU) Nr. 375/2014.“

## Lesarten

* **Alter** in vollendeten Lebensjahren im Anspruchsmonat, volljährig ab 18 (wie `FLAG.Familienbeihilfe`); in welchem
  Monat der Anspruch mit dem 24. Geburtstag endet (§ 10 Abs 2 FLAG), ist hier nicht modelliert.
* **Gedenkdienst im Inland (Lesart des Modells, keine Entscheidung):** lit l sublit cc nennt „Gedenkdienst, Friedens- und
  Sozialdienst im Ausland nach Abschnitt 4 des Freiwilligengesetzes“. Das Modell liest „im Ausland“ nicht als
  Einschränkung des Gedenkdienstes und lässt jeden Dienst des Abschnitts 4 genügen (`taetigkeitLitL`), auch einen
  Gedenkdienst an einer inländischen Einsatzstelle (§ 27 Z 1 FreiwG). Der Wortlaut ist doppeldeutig (ob „im Ausland“
  auch den Gedenkdienst erfasst); eine Entscheidung dazu wurde nicht gefunden (Rechtsprechung siehe unten; BFG nicht
  abfragbar). Drei Gründe stützen die weite Lesart, zwingend sind sie nicht:
  1. *Name des Abschnitts:* Die Wendung ist wörtlich die Überschrift des Abschnitts 4 FreiwG („Abschnitt 4 Gedenkdienst,
     Friedens- und Sozialdienst im Ausland“, `NOR40176578`), und lit l verweist „nach Abschnitt 4“ darauf. Derselbe
     Abschnitt regelt nach § 27 Z 1 FreiwG (`NOR40254799`) ausdrücklich den Gedenkdienst im Inland: „Der Gedenkdienst
     findet an Einsatzstellen im Aus- und Inland statt, der Friedens- und Sozialdienst an Einsatzstellen im Ausland.“
     Die Überschrift ist also ein Name, keine Ortsangabe.
  2. *§ 25 FreiwG* (`NOR40176578`): „Dieser Abschnitt regelt zivilrechtliche Aspekte des Gedenkdienstes sowie des
     Friedens- und Sozialdienstes im Ausland […], insbesondere für die Zwecke der Sozialversicherung und der
     Familienbeihilfe.“ Das „sowie“ trennt den Gedenkdienst von „Friedens- und Sozialdienstes im Ausland“, und die
     Familienbeihilfe ist als Zweck des Abschnitts genannt.
  3. *Gleichzeitigkeit:* lit l und Abschnitt 4 stammen aus demselben Bundesgesetz (BGBl. I Nr. 17/2012; Regierungsvorlage
     1634 BlgNR XXIV. GP, Art 1 und Art 2). Schon in der Fassung vom 31. 12. 2012 hatte lit l den heutigen Wortlaut der sublit cc
     (`NOR40136851`; die Fassung vom 1. 4. 2012 kennt weder Gedenkdienst noch Freiwilligengesetz) und § 27 Z 1 FreiwG sagte
     „der Gedenkdienst findet an Einsatzstellen im In- und Ausland statt“ (`NOR40137458`).
     Die Erläuterungen zu Art 2 sagen: »Da es sich bei der Absolvierung des Freiwilligen Sozialjahres, des Freiwilligen
     Umweltschutzjahres, sowie des Gedenkdienstes und des Friedens- und Sozialdienstes im Ausland aber um keine
     Berufsausbildung im Sinne des Familienlastenausgleichsgesetz 1967 handelt, wird eine Sonderregelung geschaffen,
     um die Gewährung der Familienbeihilfe sicherzustellen.« Der Gedenkdienst hat dort ein eigenes „des“, „im Ausland“
     hängt also eher nur am zweiten Glied; eine Absicht, den Inlands-Gedenkdienst auszunehmen, ist nirgends erkennbar.
     Dagegen spricht schwach, dass die Erläuterungen zu Abschnitt 4 von Abweichungen wegen des »Auslandsbezuges« sprechen.

  Friedens- und Sozialdienst finden nach § 27 Z 1 FreiwG ohnehin nur an Einsatzstellen im Ausland statt (im Inland nur als
  Fortsetzung nach einem Notstand, § 27 Z 2); `taetigkeitLitL` nimmt deshalb jeden Dienst des Abschnitts 4 ohne
  Einsatzort. Die enge Lesart (kein Grund nach lit l für den Gedenkdienst im Inland) bleibt eine mögliche andere
  Auslegung, die das Modell nicht abbildet.

## Rechtsprechung

Abgefragt: Volltextsuche „Freiwilliges Sozialjahr“ beim VwGH (0 Treffer) und bei der Justiz (1 Treffer, nicht
einschlägig); `ris.py judikatur "FamLAG 1967 §2 Abs1 litl"` beim VwGH (1 Treffer). Entscheidungen des
Bundesfinanzgerichts sind über `ris.py` nicht abfragbar.

* **VwGH 2013/16/0153, 2. 7. 2015** (Rechtssatz, `ECLI:AT:VWGH:2015:2013160153.X01`, zu lit d in der Fassung BGBl. I
  Nr. 111/2010 und lit l in der Stammfassung): „Wenn der Gesetzgeber mit dem Bundesgesetz BGBl. I Nr. 17/2012 einen
  Familienbeihilfenanspruch für den Zeitraum eines freiwilligen Sozialjahres eingeführt hat, ohne einen Anspruch auf
  Familienbeihilfe für den Zeitraum zwischen dem Abschluss einer Schulausbildung und dem Beginn des freiwilligen
  Sozialjahres festzulegen, so hat der Gesetzgeber gerade damit den Zeitraum zwischen dem Abschluss der
  Schulausbildung und dem Beginn eines Präsenz-, Ausbildungs- oder Zivildienstes einerseits oder dem Beginn eines
  freiwilligen Sozialjahres andererseits in gleicher Weise behandelt, nämlich dass für diesen Zeitraum kein Anspruch
  auf Familienbeihilfe besteht.“ Die geltende lit d gibt den Anspruch aber „für vier Monate nach Abschluss der
  Schulausbildung“ (`NOR40280887`), und lit e erfasst die Zeit nach dem Ende „eines Freiwilligen Dienstes nach § 2
  Abs. 1 lit. l sublit. aa bis dd“ bis zur Berufsausbildung. Der Rechtssatz betrifft also eine frühere Fassung; ob er für
  eine Lücke von mehr als vier Monaten vor dem Sozialjahr weiter gilt, ist eine Frage der geltenden lit d, die hier
  nicht modelliert ist (Übertragung wäre eine **Analogie**). Das Modell betrifft nur die Zeit während des Dienstes.

## Befunde

* **Lit l ist weiter als die Dienste des FreiwG und als § 12c Abs 1 Z 1 ZDG (`litL_weiter_als_besondere_form`).** Jeder Dienst
  des FreiwG gibt zwischen 18 und 23 Jahren einen Grund für Familienbeihilfe, dazu das Europäische Solidaritätskorps,
  das weder zu den Diensten nach § 1 Abs 2 Z 2 FreiwG noch zu § 12c Abs 1 Z 1 ZDG gehört. Ein sonstiges Ehrenamt gibt
  keinen.
* **Kein Loch im Alter zwischen lit a und lit l (`kein_loch_bis_24`).** Für ein Kind, das sich gerade in einem
  Freiwilligendienst befindet, besteht von
  der Geburt bis zum Tag vor dem 24. Geburtstag (im Modell: bis 23 vollendete Jahre) ein Grund nach lit a oder
  lit l, mit 24 keiner mehr. Das gilt für den Grund nach dem Wortlaut der lit l; der Anspruch selbst erlischt erst
  mit Ablauf des Monats, in dem die Voraussetzung wegfällt (§ 10 Abs 2 FLAG), das Kind kann also noch
  im Monat des 24. Geburtstags Familienbeihilfe beziehen (siehe `FLAG.Kalender.altersgrenzeImMonat`).

## Nicht modelliert

* Die Zeiten vor und nach dem Dienst: lit d (vier Monate nach Abschluss der Schulausbildung, danach bis zum Beginn
  einer Berufsausbildung), lit e (nach dem Ende eines Freiwilligen Dienstes bis zur Berufsausbildung) und lit k
  (Verlängerung bis 25 nach einer freiwilligen praktischen Hilfstätigkeit); siehe VwGH 2013/16/0153 oben.
* Das Zusammenspiel mit § 12c ZDG: Nach lit g letzter Satz gilt die Verlängerung bis 25 für Präsenz-, Ausbildungs- und
  Zivildiener „keine Anwendung“ für Kinder, „für die vor Vollendung des 24. Lebensjahres Familienbeihilfe nach lit. l
  gewährt wurde und die nach § 12c des Zivildienstgesetzes nicht zum Antritt des ordentlichen Zivildienstes
  herangezogen werden“. Wer mit einem Freiwilligendienst den Zivildienst ersetzt (`ZDG.Freiwilligendienst`), bekommt
  also über lit g keine Verlängerung bis 25; das Modell verbindet die beiden Module nicht.
* Wohnsitz oder gewöhnlicher Aufenthalt, Haushaltszugehörigkeit (§ 2 Abs 2), Einkommen des Kindes (§ 5), Beginn und
  Ende des Anspruchs (§ 10) und Höhe (§ 8, siehe `FLAG.Familienbeihilfe`); die anderen Tatbestände des § 2 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FLAG.Freiwilligendienst

open FreiwG.Dienste

/-- § 2 Abs 1 lit l sub aa bis dd: Ist die Tätigkeit eine der genannten? Alle Dienste des FreiwG (Abschnitte 2 bis
    4, auch ein Gedenkdienst im Inland: **Lesart**, siehe Dateikopf) und das Europäische Solidaritätskorps. -/
def taetigkeitLitL : Taetigkeit → Bool
  | .dienst _ => true
  | .solidaritaetskorps => true
  | .sonstigesEngagement => false

/-- § 2 Abs 1 lit l: volljährig (ab 18), das 24. Lebensjahr nicht vollendet, und Teilnahme an einer genannten
    Tätigkeit. -/
def litL (alter : Nat) (t : Taetigkeit) : Bool := 18 ≤ alter && alter < 24 && taetigkeitLitL t

/-- § 2 Abs 1 lit a oder lit l: Grund für Familienbeihilfe (nur Alter und Tätigkeit). -/
def grund (alter : Nat) (t : Taetigkeit) : Bool := alter < 18 || litL alter t

/-- **Grenzen (beidseitig):** Mit 18 gilt lit l, mit 17 (noch minderjährig) nicht; mit 23 gilt lit l, mit 24 nicht
    mehr. Ein Ehrenamt gibt mit 20 keinen Grund. -/
theorem litL_grenzen :
    litL 18 (.dienst .sozialjahr) = true ∧ litL 17 (.dienst .sozialjahr) = false ∧
    litL 23 (.dienst .gedenkdienst) = true ∧ litL 24 (.dienst .gedenkdienst) = false ∧
    litL 20 .solidaritaetskorps = true ∧ litL 20 .sonstigesEngagement = false := by decide

/-- **Satz (lit l weiter):** Jede besondere Form nach § 1 Abs 2 Z 2 FreiwG fällt unter lit l; das Europäische
    Solidaritätskorps fällt unter lit l, ist aber keine besondere Form. -/
theorem litL_weiter_als_besondere_form :
    (∀ t, besondereForm t = true → taetigkeitLitL t = true) ∧
    taetigkeitLitL .solidaritaetskorps = true ∧ besondereForm .solidaritaetskorps = false := by
  refine ⟨fun t h => ?_, rfl, rfl⟩
  cases t <;> simp_all [besondereForm, taetigkeitLitL]

/-- **Satz (kein Loch):** Für ein Kind in einem Dienst des FreiwG besteht ein Grund nach lit a oder lit l genau dann,
    wenn es das 24. Lebensjahr noch nicht vollendet hat. -/
theorem kein_loch_bis_24 (alter : Nat) (d : Dienst) : grund alter (.dienst d) = true ↔ alter < 24 := by
  unfold grund litL taetigkeitLitL
  by_cases h : alter < 18 <;> simp [h] <;> omega

/-- Anwendung von `kein_loch_bis_24`: Mit 20 Jahren im Gedenkdienst besteht ein Grund, mit 24 keiner. -/
example : grund 20 (.dienst .gedenkdienst) = true ∧ grund 24 (.dienst .gedenkdienst) = false :=
  ⟨(kein_loch_bis_24 20 .gedenkdienst).mpr (by decide),
   by cases h : grund 24 (.dienst .gedenkdienst)
      · rfl
      · exact absurd ((kein_loch_bis_24 24 .gedenkdienst).mp h) (by decide)⟩

/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Für Minderjährige (lit a) hängt der Grund nicht von der
    Tätigkeit ab, ab 18 nur von lit l: Ein sonstiges Ehrenamt gibt mit 17 einen Grund (lit a), mit 18 keinen. -/
example :
    grund 17 .sonstigesEngagement = true ∧ grund 18 .sonstigesEngagement = false ∧
    grund 18 .solidaritaetskorps = true ∧ grund 24 .solidaritaetskorps = false := by
  decide

end AustrianLawLean.FLAG.Freiwilligendienst
