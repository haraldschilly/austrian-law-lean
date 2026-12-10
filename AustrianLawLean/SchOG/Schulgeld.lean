/-!
# Schulgeldfreiheit und zulässige Beiträge (§ 5 SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer 10009265):
§ 5 (`NOR40163181`); eine kundgemachte künftige Fassung gibt es nicht (Abfrage mit `--datum 2030-01-01` liefert dieselbe
Dokumentnummer).

Zitate:
* **§ 5 Abs 1 SchOG:** „Außer der durch andere gesetzliche Vorschriften vorgesehenen Schulgeldfreiheit an öffentlichen Pflichtschulen ist
  auch der Besuch der sonstigen unter dieses Bundesgesetz fallenden öffentlichen Schulen unentgeltlich.“
* **§ 5 Abs 2 SchOG:** „Von der Schulgeldfreiheit gemäß Abs. 1 sind ausgenommen: 1. Lern- und Arbeitsmittelbeiträge und 2. Beiträge für
  die Unterbringung, Verpflegung und Betreuung in öffentlichen Schülerheimen sowie im Betreuungsteil (ausgenommen die Lernzeiten
  gemäß § 8 lit. j sublit. aa und bb) öffentlicher ganztägiger Schulformen. Sonstige Schulgebühren dürfen nicht eingehoben werden.“
* **§ 5 Abs 3 SchOG:** „Die Beiträge für Schülerheime und den Betreuungsteil ganztägiger Schulformen gemäß Abs. 2 Z 2 sind durch Verordnung
  festzulegen, wobei diese höchstens kostendeckend sein dürfen, auf die finanzielle Leistungsfähigkeit der Schüler und der
  Unterhaltspflichtigen Bedacht zu nehmen ist und eine Durchschnittsberechnung für alle in Betracht kommenden Schularten zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "SchOG §5" --gericht Vwgh` (acht Treffer) und `--gericht Vfgh` (null Treffer).
* **VwGH 95/10/0080 (29. 6. 1998), Rechtssatz** (`ECLI:AT:VWGH:1998:1995100080.X03`), zu § 5 Abs 2 SchOG in der Fassung BGBl. Nr. 323/1975
  (Internatsbeitrag im öffentlichen Schülerheim): „Ebensowenig erscheint die Festsetzung von Beiträgen unmittelbar auf Grund des § 5
  Abs 2 SchOG 1962 zulässig.“ Das stützt, dass die Beiträge nach Abs 2 Z 2 eine Rechtsgrundlage brauchen; die geltende Fassung
  verlangt sie ausdrücklich in Abs 3 („durch Verordnung festzulegen“). Das Modell rechnet nur die Zulässigkeit der Art des Entgelts
  und die Höchstgrenze, nicht die Verordnung (Nicht modelliert).
* Die Rechtssätze VwGH 88/14/0218 (30. 1. 1990) und 87/13/0081 (24. 10. 1990) betreffen die außergewöhnliche Belastung durch Schulgeld
  für Privatschulen (EStG) und nennen § 5 Abs 1 SchOG; sie sagen nichts zu Abs 2.

## Befunde

* **Lernzeit ist gratis, Freizeit kostet (`betreuungsteil_unterschied`):** Im Betreuungsteil ganztägiger Schulformen darf nach Abs 2 Z 2
  ein Beitrag für die Freizeit (einschließlich Verpflegung) eingehoben werden, nicht aber für die gegenstandsbezogene und die
  individuelle Lernzeit.
* **Sonst nichts (`sonstige_gebuehr_nie`):** Jede andere Schulgebühr an öffentlichen Schulen ist unzulässig, auch das „Schulgeld“ selbst.
* **Kostendeckend ist die Obergrenze (`beitrag_hoehe_grenze`):** Ein Schülerheim- oder Betreuungsbeitrag darf die Kosten decken, aber nicht
  übersteigen (in Cent: bei 50 000 Cent Kosten 50 000 noch zulässig, 50 001 nicht).

**Annahmen:** (1) Das Modell gilt für öffentliche Schulen; für Privatschulen sagt § 5 nichts, das Modell gibt dort `nichtGeregelt`. (2) Der
Höchstbetrag ist je Beitrag mit den Kosten verglichen; Abs 3 erlaubt eine Durchschnittsberechnung für alle in Betracht kommenden Schularten,
die das Modell nicht nachbildet (die Kosten sind eine Eingabe).

## Nicht modelliert

* Die Verordnung über die Beiträge (Abs 3, Höhe der Beiträge), die Schulgeldfreiheit an Pflichtschulen „durch andere gesetzliche
  Vorschriften“ (Landesrecht, Pflichtschulerhaltung), die Rücksicht auf die Leistungsfähigkeit, Privatschulen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Schulgeld

/-- Arten von Entgelt, die von Schülern verlangt werden könnten. -/
inductive Entgelt where
  | schulgeld
  | lernUndArbeitsmittel
  | schuelerheimUnterbringung
  | schuelerheimVerpflegung
  | betreuungsteilFreizeit
  | betreuungsteilGegenstandsbezogeneLernzeit
  | betreuungsteilIndividuelleLernzeit
  | sonstigeSchulgebuehr
  deriving DecidableEq, Repr

/-- Ob ein Entgelt eingehoben werden darf. `nichtGeregelt` heißt nicht „erlaubt“. -/
inductive Zulaessigkeit where
  /-- Ein Beitrag darf eingehoben werden (Ausnahme von der Schulgeldfreiheit). -/
  | beitragZulaessig
  /-- Es darf nichts eingehoben werden. -/
  | unzulaessig
  /-- § 5 regelt das nicht (Privatschule). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 2: An öffentlichen Schulen sind zulässig nur Lern- und Arbeitsmittelbeiträge sowie Beiträge für Unterbringung,
    Verpflegung und Betreuung im Schülerheim und für die Freizeit im Betreuungsteil; die Lernzeiten (§ 8 lit j sublit aa und bb),
    das Schulgeld und sonstige Gebühren nicht. Für Privatschulen `nichtGeregelt`. -/
def zulaessig (oeffentlich : Bool) (e : Entgelt) : Zulaessigkeit :=
  if !oeffentlich then .nichtGeregelt
  else
    match e with
    | .lernUndArbeitsmittel | .schuelerheimUnterbringung | .schuelerheimVerpflegung | .betreuungsteilFreizeit =>
        .beitragZulaessig
    | .schulgeld | .betreuungsteilGegenstandsbezogeneLernzeit | .betreuungsteilIndividuelleLernzeit
    | .sonstigeSchulgebuehr => .unzulaessig

/-- Befund: Freizeit im Betreuungsteil darf Beitrag kosten, die beiden Lernzeiten nicht. -/
theorem betreuungsteil_unterschied :
    zulaessig true .betreuungsteilFreizeit = .beitragZulaessig ∧
    zulaessig true .betreuungsteilGegenstandsbezogeneLernzeit = .unzulaessig ∧
    zulaessig true .betreuungsteilIndividuelleLernzeit = .unzulaessig := by decide

/-- Befund: Schulgeld und sonstige Schulgebühren sind an öffentlichen Schulen nie zulässig; an Privatschulen sagt § 5 dazu nichts. -/
theorem sonstige_gebuehr_nie :
    zulaessig true .schulgeld = .unzulaessig ∧ zulaessig true .sonstigeSchulgebuehr = .unzulaessig ∧
    zulaessig false .schulgeld = .nichtGeregelt := by decide

/-- Beispiele für die übrigen Beiträge: Lern- und Arbeitsmittel und Schülerheim. -/
theorem beitraege_beispiele :
    zulaessig true .lernUndArbeitsmittel = .beitragZulaessig ∧
    zulaessig true .schuelerheimUnterbringung = .beitragZulaessig ∧
    zulaessig true .schuelerheimVerpflegung = .beitragZulaessig := by decide

/-- § 5 Abs 3: Ein Beitrag in Cent darf höchstens kostendeckend sein. -/
def beitragHoeheZulaessig (beitragCent kostenCent : Nat) : Bool := decide (beitragCent ≤ kostenCent)

/-- Befund (beidseitig, in Cent): Bei 50 000 Cent Kosten ist ein Beitrag von 50 000 noch zulässig, von 50 001 nicht. -/
theorem beitrag_hoehe_grenze :
    beitragHoeheZulaessig 50000 50000 = true ∧ beitragHoeheZulaessig 50001 50000 = false := by decide

end AustrianLawLean.SchOG.Schulgeld
