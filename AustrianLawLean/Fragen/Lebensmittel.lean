import AustrianLawLean.LMSVG.Verbote
import AustrianLawLean.LMSVG.Strafrahmen
import AustrianLawLean.LMSVG.Verfolgung
import AustrianLawLean.LMSVG.Probenahme

/-!
# Fragen: Lebensmittelrecht (Verbote, Strafen, Verfolgung, Probenahme)

Beispielfragen an die Module von AP 166 (Lebensmittelsicherheits- und Verbraucherschutzgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Lebensmittel

open AustrianLawLean.Grundlagen

/-! ## Werbung -/

open AustrianLawLean.LMSVG.Verbote in
/-- **Frage:** Ich bewerbe mein Mineralwasser mit „ohne Konservierungsstoffe“. Das stimmt, aber kein Mineralwasser enthält welche. Ist das eine verbotene Irreführung? **Antwort:** Ja, nach der Rechtsprechung des VwGH ist die
    Angabe zur Irreführung geeignet, wenn sie zu verstehen gibt, dass sich das Lebensmittel durch ein besonderes Merkmal auszeichnet, obwohl alle vergleichbaren Lebensmittel es haben, und das auch, wenn die Angabe wahr ist
    (§ 5 Abs 2 Z 3 LMSVG, VwGH Ra 2019/10/0144). Das Modell sagt nichts über das Wettbewerbsrecht. -/
theorem frage_ohne_konservierungsstoffe :
    beurteilung ⟨2026, 12, 9⟩ einwandfrei
      { neutral .bewerben with angabe := some ⟨.besonderesMerkmal, false, true, .information⟩ } = .verboten [.irrefuehrung .information] := by
  decide

/-! ## Strafen -/

open AustrianLawLean.LMSVG.Strafrahmen in
/-- **Frage:** Ich habe am 15. Juni 2021 vorsätzlich ein für den Verzehr ungeeignetes Lebensmittel in Verkehr gebracht, in Kenntnis der Rechtswidrigkeit, mit nicht unbedeutenden Folgen; es ist mein erster Verstoß. Am 9. Dezember 2026
    entscheidet die Behörde. Muss sie mindestens 700 Euro Geldstrafe verhängen? **Antwort:** Nein. Zur Tatzeit galt noch eine Mindeststrafe von 700 Euro (§ 90 Abs 1 LMSVG bis 31. 12. 2021), und der Höchstbetrag war 50 000 Euro. Seit
    1. 1. 2022 gibt es keine Mindeststrafe mehr, der Höchstbetrag ist 35 000 Euro; da das neue Recht in der Gesamtauswirkung günstiger ist, gilt es (§ 1 Abs 2 VStG), im Modell als Dominanz von Höchst- und Mindestbetrag gelesen. Die Geldstrafe
    liegt also zwischen null und 35 000 Euro. -/
theorem frage_mindeststrafe_alttat :
    anwendbar ⟨2021, 6, 15⟩ ⟨2026, 12, 9⟩ .abs1Lebensmittel true true false = some (.rechtDerEntscheidung ⟨0, 3_500_000⟩) := by
  decide

open AustrianLawLean.LMSVG.Verfolgung in
open AustrianLawLean.VStG.Verjaehrung (pruefe Ausgang) in
open AustrianLawLean.AVG.Fristen (tagNr) in
/-- **Frage:** Mein Betrieb hat am Mittwoch, 9. Dezember 2026, Ware mit einer unzulässigen nährwertbezogenen Angabe auf der Verpackung ausgeliefert (§ 90 Abs 3 Z 1 LMSVG). Darf die Behörde mir am Freitag, 10. Dezember 2027, noch eine
    Strafverfügung ausstellen? **Antwort:** Nein. Die Tat ist mit der Auslieferung abgeschlossen (VwGH Ra 2017/10/0147), die Jahresfrist des § 90 Abs 7 LMSVG endet, wenn sie wie die des § 31 Abs 1 VStG beginnt und berechnet wird (Lesart des Modells: Abs 7 nennt keinen Beginn), am Donnerstag, 9. Dezember 2027; am 10. Dezember 2027
    ist die Verfolgung dann verjährt. Eine Strafverfügung am 9. Dezember 2027 wäre noch rechtzeitig. Weil der letzte Tag ein Werktag ist, kommt es auf die Verschiebung nach § 33 Abs 2 AVG nicht an. -/
theorem frage_strafverfuegung_nach_einem_jahr :
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 12 10] (tagNr 2028 2 1) = Ausgang.verfolgungsverjaehrt ∧
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 12 9] (tagNr 2028 2 1) = Ausgang.nichtVerjaehrt := by
  decide

/-! ## Probenahme -/

open AustrianLawLean.LMSVG.Probenahme in
/-- **Frage:** Bei der Kontrolle in meinem Geschäft wurde eine teilbare Probe von meinem Joghurt genommen, aber keine Gegenprobe bei mir zurückgelassen. Hat das Folgen für mich? **Antwort:** Ja, die Probe war zu teilen (drei Teile: ein
    amtlicher, zwei Gegenproben, § 36 Abs 2 LMSVG); wird keine Gegenprobe zurückgelassen, ist das Recht des Unternehmens auf ein Gegengutachten verletzt (VwGH Ra 2019/10/0001). Ob das amtliche Gutachten dadurch unverwertbar wird, sagt das Modell nicht. -/
theorem frage_gegenprobe_fehlt :
    teilung ⟨false, true, true, false⟩ = .dreiTeile ∧ rechtAufGegengutachtenVerletzt (teilung ⟨false, true, true, false⟩) 0 = some true := by
  decide

open AustrianLawLean.LMSVG.Probenahme in
/-- **Frage:** Die Kontrolleurin hat eine Probe im Einstandswert von genau 150,00 Euro entnommen. Bekomme ich eine Entschädigung? **Antwort:** Nein, die Entschädigung steht nur zu, wenn der Wert der Probe 150 Euro, bezogen auf den Einstandspreis, **übersteigt**
    (§ 36 Abs 10 LMSVG); bei 150,01 Euro ginge es, auf Verlangen und solange auf Grund der Probe niemand bestraft, verurteilt oder der Verfall erkannt wurde, wobei die Höhe das Gesetz nicht nennt. -/
theorem frage_entschaedigung_150_euro :
    entschaedigung ⟨15_000, true, false, false⟩ = .keinAnspruchWertZuGering ∧
    entschaedigung ⟨15_001, true, false, false⟩ = .anspruch := by
  decide

end AustrianLawLean.Fragen.Lebensmittel
