/-!
# Pensionskasse: Verwaltungskosten und Höchstbeträge (§ 16a PKG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares
Bundesgesetz) § 16a (`NOR40209131`, ab 1. Jänner 2019; in den Fassungen vom 2. Jänner 2027 und 2. Jänner 2028 gleich, mit `--datum` geprüft).

Zitate:
* **§ 16a Abs 2 PKG:** „Die Pensionskasse ist berechtigt, bei Berechnung oder Übertragung eines Unverfallbarkeitsbetrages (§ 5 Abs. 1 und 1a BPG) jeweils einen einmaligen Kostenbeitrag in Höhe von höchstens 1,0 vH des Unverfallbarkeitsbetrages einzubehalten, wobei der Kostenbeitrag den Betrag von 300 Euro je Unverfallbarkeitsbetrag nicht übersteigen darf.“
* **§ 16a Abs 3 PKG:** „Die Pensionskasse ist berechtigt, für die Verwaltung beitragsfreier Anwartschaften jährlich einen Kostenbeitrag in Höhe von höchstens 0,5 vH der jeweiligen Deckungsrückstellung zu verrechnen, wobei der Kostenbeitrag den Betrag von 100 Euro je beitragsfreier Anwartschaft nicht übersteigen darf.“
* **§ 16a Abs 4a Satz 1 und 2 PKG:** „Für die Veranlagung des Vermögens der Sicherheits-VRG ist die Pensionskasse berechtigt, vom Veranlagungsergebnis eine Vergütung einzubehalten, die pro Geschäftsjahr 0,55 vH des der Sicherheits-VRG zugeordneten Vermögens (§ 20 Abs. 2 Z 5) nicht übersteigen darf. Der Prozentsatz muss für alle Leistungsberechtigten der Sicherheits-VRG gleich sein.“
* **§ 16a Abs 5 PKG:** „Die Absolutbeträge gemäß Abs. 2 und 3 werden entsprechend dem von der Statistik Österreich verlautbarten Verbraucherpreisindex 1996 – Sondergliederung „Dienstleistungen“ mit dem Wert valorisiert, der sich aus der Veränderung des Wertes für den Monat Juli eines Kalenderjahres gegenüber dem für Jänner 2006 verlautbarten Wert ergibt. Der neue Betrag ist von der FMA kundzumachen und gilt ab 1. Jänner des Folgejahres.“
* **§ 16a Abs 6 PKG:** „Sämtliche Verwaltungskosten gemäß Abs. 1 bis 4 sind im Pensionskassenvertrag zu vereinbaren (§ 15 Abs. 3 Z 14). Das Vermögen der Veranlagungs- und Risikogemeinschaft darf mit Kosten, die nicht in den Abs. 2 bis 4a angeführt sind, nicht belastet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §16a"` beim OGH (Justiz) und beim VwGH: 0 Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

* **Grundbetrag, nicht der geltende Wert (`ohne_kundmachung_kein_hoechstbetrag`):** Die Absolutbeträge von 300 und 100 Euro sind Grundbeträge des Gesetzes; seit 2006 werden sie mit dem Verbraucherpreisindex (Sondergliederung „Dienstleistungen“) valorisiert und von der FMA kundgemacht. Die Kundmachung steht nicht im RIS und wurde nicht gelesen: Das Modell nimmt den geltenden Betrag als Parameter und liefert ohne ihn `none` (`hoechstKostenbeitragUnverfallbarkeit`, `hoechstKostenbeitragBeitragsfrei`).
* **Ein Prozent, höchstens der Betrag (`kostenbeitrag_ub_grenze`, `kostenbeitrag_abgerundet`):** Der Kostenbeitrag bei Berechnung oder Übertragung eines Unverfallbarkeitsbetrags beträgt höchstens 1,0 vH, in ganzen Cent höchstens der abgerundete Prozentsatz (bei 1 234,56 Euro höchstens 12,34 Euro), und nie mehr als der Höchstbetrag. Beim Grundbetrag von 300 Euro begrenzt der Höchstbetrag den Prozentsatz bei einem Unverfallbarkeitsbetrag über 30 000,00 Euro.
* **Beitragsfreie Anwartschaft: 0,5 vH, höchstens 100 Euro im Jahr (`kostenbeitrag_beitragsfrei_grenze`):** Beim Grundbetrag von 100 Euro begrenzt der Höchstbetrag den Prozentsatz bei einer Deckungsrückstellung über 20 000,00 Euro.
* **Sicherheits-VRG: 0,55 vH (`verguetung_sicherheits_vrg`):** Die Vergütung für die Veranlagung des Vermögens der Sicherheits-VRG beträgt höchstens 0,55 vH des zugeordneten Vermögens je Geschäftsjahr.
* **Keine anderen Kosten aus dem VRG-Vermögen (`sonstige_kosten_nicht_belastbar`):** Das Vermögen der VRG darf nur mit den Kosten nach Abs 2 bis 4a belastet werden.

**Annahmen:** Prozentsätze rechnet das Modell in ganzen Cent und rundet für die Höchstgrenze ab (wer 1,0 vH nicht übersteigen darf, darf den abgerundeten Cent-Betrag verlangen). Die Höchstbeträge sind Parameter (Grundbetrag oder kundgemachter Wert). Dass die Vergütung nach Abs 1 und 4 „angemessen und marktüblich“ sein muss, ist ein unbestimmter Begriff und nicht modelliert.

## Nicht modelliert

* Die Vergütung von den Beiträgen und vom Deckungserfordernis (Abs 1) und vom Veranlagungsergebnis (Abs 4; „angemessen und marktüblich“), die Begrenzung bei zu geringen Veranlagungserträgen von Leistungsberechtigten (Abs 4b, 50 vH der Vergütung, Zuschuss, Verbindlichkeit der VRG gegenüber der Pensionskasse), die Vereinbarung im Pensionskassenvertrag (Abs 6 Satz 1, § 15 Abs 3 Z 14) und die Valorisierung selbst (Abs 5).
* Der Unverfallbarkeitsbetrag selbst (§ 5 Abs 1 und 1a BPG; das Betriebspensionsgesetz ist im Repository nicht modelliert) und die Deckungsrückstellung sind Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Kosten

/-- § 16a Abs 2: Grundbetrag des Höchstbetrags des Kostenbeitrags je Unverfallbarkeitsbetrag, 300 Euro in Cent. Das ist
    der Betrag des Gesetzes, nicht der von der FMA kundgemachte geltende Wert (Abs 5). -/
def grundbetragUnverfallbarkeitCent : Nat := 30000

/-- § 16a Abs 3: Grundbetrag des Höchstbetrags des jährlichen Kostenbeitrags je beitragsfreier Anwartschaft, 100 Euro
    in Cent (Grundbetrag, nicht der geltende Wert). -/
def grundbetragBeitragsfreiCent : Nat := 10000

/-- Den von der FMA nach § 16a Abs 5 kundgemachten geltenden Höchstbetrag kennt das Modell nicht (nicht im RIS
    gefunden). -/
def geltenderHoechstbetragUnverfallbarkeitCent : Option Nat := none

/-- Der Höchstbetrag des Kostenbeitrags bei Berechnung oder Übertragung eines Unverfallbarkeitsbetrags
    (§ 16a Abs 2): das Kleinere aus 1,0 vH des Unverfallbarkeitsbetrags (in ganzen Cent abgerundet) und dem
    Höchstbetrag in Cent (`none`: Höchstbetrag nicht bekannt, dann kein Urteil). -/
def hoechstKostenbeitragUnverfallbarkeit (hoechstbetragCent : Option Nat) (unverfallbarkeitsbetragCent : Nat) : Option Nat :=
  hoechstbetragCent.map fun h => min (unverfallbarkeitsbetragCent / 100) h

/-- Der Höchstbetrag des jährlichen Kostenbeitrags für die Verwaltung einer beitragsfreien Anwartschaft
    (§ 16a Abs 3): das Kleinere aus 0,5 vH der Deckungsrückstellung (in ganzen Cent abgerundet) und dem Höchstbetrag. -/
def hoechstKostenbeitragBeitragsfrei (hoechstbetragCent : Option Nat) (deckungsrueckstellungCent : Nat) : Option Nat :=
  hoechstbetragCent.map fun h => min (deckungsrueckstellungCent / 200) h

/-- § 16a Abs 4a: Die Vergütung für die Veranlagung des Vermögens der Sicherheits-VRG darf pro Geschäftsjahr 0,55 vH
    des zugeordneten Vermögens nicht übersteigen (in ganzen Cent abgerundet). -/
def hoechstVerguetungSicherheitsVRGCent (vermoegenCent : Nat) : Nat := vermoegenCent * 55 / 10000

/-- Eine Kostenart, die der Pensionskasse nach § 16a zusteht oder nicht. -/
inductive Kostenart where
  /-- Kostenbeitrag bei Berechnung oder Übertragung eines Unverfallbarkeitsbetrags (Abs 2). -/
  | kostenbeitragUnverfallbarkeit
  /-- Jährlicher Kostenbeitrag für beitragsfreie Anwartschaften (Abs 3). -/
  | verwaltungBeitragsfrei
  /-- Vergütung vom Veranlagungsergebnis (Abs 4). -/
  | veranlagungsVerguetung
  /-- Vergütung vom Veranlagungsergebnis der Sicherheits-VRG (Abs 4a). -/
  | veranlagungsVerguetungSicherheitsVRG
  /-- Jede andere Kostenart (etwa eine Kontoführungsgebühr). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 16a Abs 6 Satz 2: Das Vermögen der VRG darf nur mit den in Abs 2 bis 4a angeführten Kosten belastet werden. -/
def vrgVermoegenBelastbar : Kostenart → Bool
  | .kostenbeitragUnverfallbarkeit => true
  | .verwaltungBeitragsfrei => true
  | .veranlagungsVerguetung => true
  | .veranlagungsVerguetungSicherheitsVRG => true
  | .sonstige => false

/-- Ohne den kundgemachten Wert gibt es kein Urteil über den Höchstbetrag (`none`), nie einen hochgerechneten
    Wert. -/
theorem ohne_kundmachung_kein_hoechstbetrag (ub : Nat) :
    hoechstKostenbeitragUnverfallbarkeit geltenderHoechstbetragUnverfallbarkeitCent ub = none := by
  simp [hoechstKostenbeitragUnverfallbarkeit, geltenderHoechstbetragUnverfallbarkeitCent]

/-- Der Kostenbeitrag ist nie mehr als 1,0 vH und nie mehr als der Höchstbetrag (ausgewiesen: folgt aus der
    Definition). -/
theorem kostenbeitrag_ub_beschraenkt (h ub k : Nat) (hk : hoechstKostenbeitragUnverfallbarkeit (some h) ub = some k) :
    k ≤ ub / 100 ∧ k ≤ h := by
  simp [hoechstKostenbeitragUnverfallbarkeit] at hk
  omega

/-- Grenze beidseitig (Grundbetrag 300 Euro): Bei einem Unverfallbarkeitsbetrag von 30 000,00 Euro ist 1,0 vH genau
    300,00 Euro (der Höchstbetrag ist erreicht); bei 29 999,99 Euro sind es 299,99 Euro, bei 30 001,00 Euro bleibt es
    beim Höchstbetrag. -/
theorem kostenbeitrag_ub_grenze :
    hoechstKostenbeitragUnverfallbarkeit (some grundbetragUnverfallbarkeitCent) 3000000 = some 30000 ∧
    hoechstKostenbeitragUnverfallbarkeit (some grundbetragUnverfallbarkeitCent) 2999999 = some 29999 ∧
    hoechstKostenbeitragUnverfallbarkeit (some grundbetragUnverfallbarkeitCent) 3000100 = some 30000 := by decide

/-- Rundung: 1,0 vH von 1 234,56 Euro sind 12,3456 Euro; der abgerundete Höchstbetrag ist 12,34 Euro (nicht 12,35). -/
theorem kostenbeitrag_abgerundet :
    hoechstKostenbeitragUnverfallbarkeit (some grundbetragUnverfallbarkeitCent) 123456 = some 1234 := by decide

/-- Grenze beidseitig (Grundbetrag 100 Euro): Bei einer Deckungsrückstellung von 20 000,00 Euro sind 0,5 vH genau
    100,00 Euro; bei 19 999,99 Euro sind es 99,99 Euro; bei 20 100,00 Euro bleibt es bei 100,00 Euro. -/
theorem kostenbeitrag_beitragsfrei_grenze :
    hoechstKostenbeitragBeitragsfrei (some grundbetragBeitragsfreiCent) 2000000 = some 10000 ∧
    hoechstKostenbeitragBeitragsfrei (some grundbetragBeitragsfreiCent) 1999999 = some 9999 ∧
    hoechstKostenbeitragBeitragsfrei (some grundbetragBeitragsfreiCent) 2010000 = some 10000 := by decide

/-- Grenze beidseitig (0,55 vH): Bei einem Vermögen von 100,00 Euro (10 000 Cent) sind 0,55 vH 0,55 Euro (55 Cent);
    bei 99,99 Euro nur 54 Cent (abgerundet); bei 1 000 000,00 Euro sind es 5 500,00 Euro. -/
theorem verguetung_sicherheits_vrg :
    hoechstVerguetungSicherheitsVRGCent 10000 = 55 ∧ hoechstVerguetungSicherheitsVRGCent 9999 = 54 ∧
    hoechstVerguetungSicherheitsVRGCent 100000000 = 550000 := by decide

/-- Nicht leer: Die vier Kostenarten des Gesetzes sind belastbar, jede andere Kostenart nicht. -/
theorem sonstige_kosten_nicht_belastbar :
    vrgVermoegenBelastbar .kostenbeitragUnverfallbarkeit = true ∧ vrgVermoegenBelastbar .verwaltungBeitragsfrei = true ∧
    vrgVermoegenBelastbar .veranlagungsVerguetung = true ∧ vrgVermoegenBelastbar .veranlagungsVerguetungSicherheitsVRG = true ∧
    vrgVermoegenBelastbar .sonstige = false := by decide

end AustrianLawLean.PKG.Kosten
