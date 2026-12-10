import AustrianLawLean.EPG.Begruendung
import AustrianLawLean.EPG.Aufloesung
import AustrianLawLean.EPG.Unterhalt
import AustrianLawLean.EPG.Aufteilung

/-!
# Fragen: Eingetragene Partnerschaft

Beispielfragen an die Module von AP 162 (Eingetragene Partnerschaft-Gesetz). Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EingetragenePartnerschaft

/-! ## Begründung -/

open EPG.Begruendung in
/-- **Frage:** Meine Cousine und ich wollen im Jahr 2027 eine eingetragene Partnerschaft begründen. Wir sind
    Kinder von Geschwistern, also im vierten Grad der Seitenlinie verwandt. Ist das ein Hindernis?
    **Antwort:** Ja, im Modell: Seit 1. August 2025 darf eine eingetragene Partnerschaft nicht zwischen Verwandten
    bis zum vierten Grad der Seitenlinie begründet werden (§ 5 Abs 1 Z 2 EPG). Nach der Fassung bis 31. Juli 2025
    war das noch erlaubt; sie bleibt nur für Partnerschaften anwendbar, die vor dem 1. August 2025 begründet wurden
    (§ 45 Abs 5 Z 2 EPG). -/
theorem frage_cousine :
    hindernis (fassungNachBegruendung ⟨2027, 5, 14⟩) false (.seitenlinie 4) .keine = .verwandtschaft ∧
    hindernis .bisJuli2025 false (.seitenlinie 4) .keine = .keines := by
  decide

/-! ## Auflösung -/

open EPG.Aufloesung in
/-- **Frage:** Mein Partner und ich leben seit drei Jahren getrennt, er will die eingetragene Partnerschaft nicht
    auflösen. Kann ich die Auflösung durchsetzen, ohne ihm ein Verschulden nachzuweisen?
    **Antwort:** Ja, im Modell: Ist die häusliche Gemeinschaft seit drei Jahren aufgehoben, ist dem Begehren
    „jedenfalls“ stattzugeben (§ 15 Abs 3 EPG). Bei der Ehe gilt das erst nach sechs Jahren; dazwischen gibt es dort
    die Abweisung bei erwarteter Wiederherstellung (§ 55 EheG). Vor Ablauf von drei Jahren gibt Abs 3 kein
    Klagerecht (andere Gründe bleiben unberührt). -/
theorem frage_drei_jahre :
    abs3 36 = .stattgeben ∧ abs3 35 = .zuFrueh ∧
    EheG.Scheidung.zerruettung 40 true false false false = .abweisen ∧ abs3 40 = .stattgeben := by
  decide

/-! ## Unterhalt nach der Auflösung -/

open EPG.Unterhalt in
/-- **Frage:** Unsere eingetragene Partnerschaft wird aufgelöst, das Urteil enthält keinen Schuldausspruch. Ich war
    es, die die Auflösung verlangt hat. Bin ich deshalb dem Grunde nach unterhaltspflichtig?
    **Antwort:** Ja, im Modell: Enthält das Urteil keinen Schuldausspruch, hat der Partner, der die Auflösung
    verlangt hat, dem anderen Unterhalt zu gewähren, aber nur wenn und soweit es der Billigkeit entspricht
    (§ 21 Abs 1 EPG); ob und wie viel, entscheidet das Gericht nach den Verhältnissen beider Teile. -/
theorem frage_ohne_schuldausspruch :
    zahler .keinSchuldausspruch = .antragstellerDerAufloesung ∧
    anspruchsarten .keinSchuldausspruch false = [.billigkeitsunterhalt] := by
  decide

/-! ## Aufteilung -/

open EPG.Aufteilung in
/-- **Frage:** Meine Partnerin hat die Wohnung, in der wir wohnen, von ihrer Tante geerbt. Bei der Auflösung wird
    sie nur aufgeteilt, wenn eine von zwei Ausnahmen vorliegt. Zählt dazu, dass ein gemeinsames Kind die Wohnung
    dringend braucht?
    **Antwort:** Nein, im Modell: § 25 Abs 2 EPG nennt nur die Vereinbarung und das Angewiesensein des anderen
    Teils; die dritte Ausnahme des § 82 Abs 2 EheG (berücksichtigungswürdiger Bedarf eines gemeinsamen Kindes) steht im
    EPG nicht. Ob § 43 Abs 1 Z 27 EPG die Lücke schließt, ist offen und nicht modelliert (die Erläuterungen nennen § 82 EheG als „relevant“, eine Entscheidung gibt es nicht). Ist der andere Teil auf
    die Wohnung angewiesen, wird sie dagegen aufgeteilt. -/
theorem frage_kind_wohnung :
    let w : EheG.Aufteilung.Sache :=
      { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, kindBedarf := true }
    aufteilbar w = false ∧ EheG.Aufteilung.aufteilbar w = true ∧
    aufteilbar { w with anderer_angewiesen := true } = true := by
  decide

open EPG.Aufteilung in
/-- **Frage:** Unsere eingetragene Partnerschaft ist seit dem 15. März 2027 rechtskräftig aufgelöst. Ich beantrage
    am 20. April 2028 die Aufteilung unseres Gebrauchsvermögens und der Ersparnisse. Ist mein Anspruch dann
    erloschen?
    **Antwort:** Ja, im Modell: Der Anspruch erlischt, wenn er nicht binnen einem Jahr nach Eintritt der Rechtskraft
    durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht wird (§ 38 EPG); das Jahr endet im
    Modell am 15. März 2028 (Lesart für das Fristende). Am 15. März 2028 wäre der Antrag noch rechtzeitig gewesen. -/
theorem frage_aufteilung_frist :
    anspruchBleibt ⟨2027, 3, 15⟩ ⟨2028, 4, 20⟩ true = false ∧
    anspruchBleibt ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ true = true := by
  decide

end AustrianLawLean.Fragen.EingetragenePartnerschaft
