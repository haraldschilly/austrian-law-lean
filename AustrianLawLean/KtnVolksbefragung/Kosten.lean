import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Volksbefragung: Bauschbetrag für die Gemeinden (§ 18 K-VbefrG und Verordnung 20000964)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der Fassung vom 2. Jänner 2027.
* Gesetz Nr. 10000058, § 18 (Dokumentnummer `LKT12000470`, seit 19. 3. 1975 unverändert). Abs 2: „Die übrigen Kosten werden von den
  Gemeinden getragen. Die den Gemeinden erwachsenden Kosten werden nach Maßgabe des Abs. 3 zu einem Drittel vom Land ersetzt.“
  Abs 3: „Der Kostenersatz nach Abs. 2 hat binnen acht Wochen nach der Durchführung einer Volksbefragung in Bauschbeträgen zu erfolgen.
  Diese sind durch Verordnung der Landesregierung festzusetzen. Für die Berechnung des Kostenersatzes ist die Anzahl der im abgeschlossenen
  Wählerverzeichnis verzeichneten Personen maßgebend.“
* Gesetz Nr. 20000964, Verordnung ‚Volksbefragungsgesetz; Bauschbeträge bei der Durchführung einer Landesvolksbefragung‘ (Dokumentnummern
  `LKT40020095` für § 1, `LKT40020096` für § 2, in Kraft seit 16. 1. 2025). § 1: „Für die übrigen den Gemeinden erwachsenden Kosten wird ein
  Betrag von € 1,50 je verzeichneter Person im Wählerverzeichnis (Stimmverzeichnis), als Kostenersatz festgesetzt.“ § 2: „Für die Berechnung
  ist das für die Volksbefragung abgeschlossene Wählerverzeichnis (Stimmverzeichnis) maßgebend.“

Rechtsprechung: die Abfrage ‚Volksbefragung UND Bauschbetrag‘ hat im RIS (Justiz) keinen Treffer; die VfGH-Rechtssätze zur Volksbefragung
erwähnen den Bauschbetrag nicht. Die Abfrage ‚Volksbefragung UND Bauschbetrag‘ beim Vfgh (Rechtssätze, Nachprüfung vom 2. Jänner 2027) hat
0 Treffer. Die Lvwg-Abfrage ist nicht gelaufen.

## Geltungsbeginn

Die Verordnung gilt seit dem 16. Jänner 2025. Als Lesart richtet sich die Anwendung nach dem Tag der Abstimmung, nicht nach dem Tag der
Zahlung (bis acht Wochen später). Für Volksbefragungen davor gibt `bauschbetragFuer` `none` aus: Die frühere Verordnung ist hier
nicht geprüft. § 18 Abs 2 und 3 gelten in der Fassung seit 1975.

## Befunde

* **Der Betrag ist 1,50 Euro je Person im abgeschlossenen Wählerverzeichnis (`bauschbetragCent`).**
  Die Verordnung nennt Wählerverzeichnis und Stimmverzeichnis in einem Atemzug (§ 1, § 2); § 18 Abs 3 nennt das abgeschlossene Wählerverzeichnis; das Modell versteht beides als dieselbe
  Zahl (Lesart).
* **Der Bauschbetrag ist der ganze Kostenersatz, den die Gemeinde bekommt.** § 18 Abs 2 sagt, die Gemeindekosten würden „nach Maßgabe des
  Abs. 3 zu einem Drittel vom Land ersetzt“, Abs 3, dass dieser Kostenersatz in Bauschbeträgen erfolgt, und die Verordnung setzt ihn mit
  1,50 Euro je Person fest. Ein weiterer Teil der tatsächlichen Kosten wird nicht gerechnet.
* **Der Betrag hängt an der Zahl, nicht an den Kosten (`bauschbetragCent`).** Die Gemeinden bekommen dieselbe Summe, gleich wie viel sie
  tatsächlich ausgegeben haben; das Gesetz nennt keine Obergrenze und keine Abrechnung.
* **Acht Wochen Zahlungsfrist sind nicht modelliert.** Es ist eine Frist nach der Durchführung, deren Ende auf einen Sonntag oder Feiertag
  fallen kann; Zählweise nicht modelliert (siehe `Nicht modelliert`).

## Nicht modelliert

@nicht-modelliert 10000058/p18/abs1: die Kosten für Papier und Drucksorten trägt das Land; keine Rechnung
@nicht-modelliert 10000058/p18/abs2: das Drittel wird nicht aus den tatsächlichen Kosten gerechnet, sondern durch den Bauschbetrag nach Abs 3 ersetzt
@nicht-modelliert 10000058/p18/abs3/satz2: Zahlungsfrist von acht Wochen nach der Durchführung; Zählweise nicht modelliert (keine Verschiebung durch Sonntage nach § 18b, § 87 K-LTWO)
-/

-- Modultabelle: § 18 K-VbefrG und Bauschbetrag-Verordnung 20000964 (1,50 Euro je Person) | `bauschbetragCent`, `bauschbetragFuer`

namespace AustrianLawLean.KtnVolksbefragung.Kosten

open AustrianLawLean.Grundlagen

/-- Der Bauschbetrag in Cent: 150 Cent je verzeichneter Person im Wählerverzeichnis (Verordnung § 1), der Kostenersatz des Landes nach
    § 18 Abs 2 und 3.
    @key 20000964/p1@LKT40020095 -/
def bauschbetragCent (personen : Nat) : Nat :=
  personen * 150

/-- Der Bauschbetrag für eine Volksbefragung, die am Tag `durchfuehrung` stattfindet. Stichtag 16. 1. 2025 (Geltungsbeginn der
    Verordnung): davor gibt es keine geprüfte Verordnung, also `none`.
    Der Anspruch nach § 18 Abs 3 (Bauschbeträge, Kostenersatz nach der Durchführung) ist die Regel dahinter.
    @key 10000058/p18/abs3/satz1
    @key 10000058/p18/abs3/satz3
    @key 20000964/p2@LKT40020096 -/
def bauschbetragFuer (durchfuehrung : Datum) (personen : Nat) : Option Nat :=
  let stichtag : Datum := ⟨2025, 1, 16⟩
  if Datum.lt durchfuehrung stichtag then none
  else some (bauschbetragCent personen)

/-! ## Beispiele und Sätze -/

/-- Beispiel: 120 000 Personen im abgeschlossenen Wählerverzeichnis ergeben 18 000 000 Cent, also 180 000 Euro. -/
example : bauschbetragCent 120000 = 18000000 := by decide

/-- Beispiel: keine verzeichnete Person ergibt 0 Cent; das ist die Zahl, nicht das Fehlen einer Angabe. -/
example : bauschbetragCent 0 = 0 := by decide

/-- Beispiel (Grenze der Geltung): am 15. 1. 2025 gibt es keine geprüfte Verordnung, am 16. 1. 2025 schon. -/
example : bauschbetragFuer ⟨2025, 1, 15⟩ 1000 = none := by decide
example : bauschbetragFuer ⟨2025, 1, 16⟩ 1000 = some 150000 := by decide

/-- Die Summe ist additiv über die Personen: zwei Wählerverzeichnisse, die zusammen abgerechnet werden, ergeben dieselbe Summe wie
    getrennt (ausgewiesen, nur die Definition entfaltet). -/
theorem bauschbetrag_additiv (a b : Nat) : bauschbetragCent (a + b) = bauschbetragCent a + bauschbetragCent b := by
  unfold bauschbetragCent
  omega

end AustrianLawLean.KtnVolksbefragung.Kosten
