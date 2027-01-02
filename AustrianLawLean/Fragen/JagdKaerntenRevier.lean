import AustrianLawLean.KtnJG.Gehege
import AustrianLawLean.KtnJG.Sperren
import AustrianLawLean.KtnJG.Greifvoegel
import AustrianLawLean.KtnJG.Jagdschutz

/-!
# Fragen: Gehege, Fütterung, Sperren, Greifvögel und Jagdschutz in Kärnten

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdKaerntenRevier

open AustrianLawLean
open AustrianLawLean.Grundlagen.Wertung.Wertung

open KtnJG.Gehege in
/-- **Frage:** Ich habe in Kärnten ein Wildgehege vollständig angezeigt und acht Wochen nichts gehört. Darf ich bauen, wenn mein
    Eigenjagdgebiet groß genug bleibt?
    **Antwort:** Ja. Hat die Landesregierung binnen acht Wochen nach Einlangen der vollständigen Anzeige nicht untersagt, dürfen Sie nach
    dem Jagdgesetz beginnen (§ 8 Abs. 6 Kärntner Jagdgesetz 2000). Bewilligungen, die andere Gesetze verlangen, brauchen Sie weiterhin. -/
theorem ktn_gehege_schweigen : baubeginn musterVerfahren ⟨2027, 3, 2⟩ = some .ja := by decide +kernel

open KtnJG.Gehege in
/-- **Frage:** Darf ich in Kärnten ein Gehege in einer verpachteten Gemeindejagd sofort bauen, auch ohne Zustimmung des Pächters?
    **Antwort:** Nein. Vor Ablauf der Pachtzeit braucht es die Zustimmung des Pächters und eine ausreichende Restfläche
    (§ 8 Abs. 6 Kärntner Jagdgesetz 2000). -/
theorem ktn_gehege_paechter :
    baubeginn { musterVerfahren with lage := .gemeindejagd ⟨2030, 12, 31⟩ false true } ⟨2027, 6, 1⟩ = some .nein := by decide +kernel

open KtnJG.Sperren in
/-- **Frage:** Ich pachte in Kärnten eine Jagd und will wegen eines Abschusses ein Gebiet für zwei Wochen sperren. Darf ich das
    selbst?
    **Antwort:** Nein. Eine Sperre von mehr als einer Woche darf nur die Bezirksverwaltungsbehörde verfügen
    (§ 70 Abs. 1 Kärntner Jagdgesetz 2000). -/
theorem ktn_sperre_zwei_wochen :
    jagdberechtigterDarfSperren ⟨2027, 1, 10⟩ { musterSperre with tage := 14 } (.abschuss ja) = some nein := by decide +kernel

open KtnJG.Sperren in
/-- **Frage:** Darf ich beim Wandern in Kärnten an einer beschickten Rotwildfütterung abseits der Wege vorbeigehen, 300 Meter
    entfernt?
    **Antwort:** Nein, wenn Sie dazu nicht befugt sind. Im Umkreis von 400 Metern um eine beschickte Rotwildfütterung dürfen Unbefugte nur auf
    den allgemein benützten Wegen, Pisten, Routen und Loipen gehen (§ 63 Abs. 7 Kärntner Jagdgesetz 2000). -/
theorem ktn_fuetterung_wandern : betretenUntersagt ⟨2027, 1, 10⟩ 300 true true true false = some true := by decide +kernel

open KtnJG.Greifvoegel in
/-- **Frage:** Darf ich in Kärnten ein aus meiner Zucht stammendes Greifvogeljunges ein Jahr lang ohne weitere Bewilligung
    behalten?
    **Antwort:** Nein. Auch mit einer Zuchtbewilligung dürfen Sie nachgezüchtete Tiere ohne zusätzliche Bewilligung höchstens sechs Monate
    halten (§ 54a Abs. 7 Kärntner Jagdgesetz 2000). -/
theorem ktn_greifvogel_nachzucht : nachzuchtOhneZusatzbewilligung ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = some false := by decide +kernel

open KtnJG.Greifvoegel in
/-- **Frage:** Ich habe in Kärnten früher eine Bewilligung zum Halten einer Eule verloren. Bekomme ich wieder eine?
    **Antwort:** Nein. Wurde eine Ausnahmebewilligung schon einmal widerrufen oder entzogen, fehlt die nötige Verlässlichkeit
    (§ 54a Abs. 4 Kärntner Jagdgesetz 2000). -/
theorem ktn_eule_nach_entzug :
    bewilligungMoeglich ⟨2027, 1, 10⟩ { musterAntrag with schonEntzogen := true } = some nein := by decide +kernel

open KtnJG.Jagdschutz in
/-- **Frage:** Ich bin Jagdschutzorgan in Kärnten und 2027 auf fünf Jahre bestellt. Verlängert sich meine Bestellung von selbst,
    wenn niemand einen anderen vorschlägt?
    **Antwort:** Ja. Sie gilt dann als um fünf Jahre verlängert, solange sie nicht vorher endet, etwa durch Verzicht oder Widerruf
    (§ 45 Abs. 2 Kärntner Jagdgesetz 2000). -/
theorem ktn_jagdschutz_verlaengert : verlaengert ⟨2027, 1, 15⟩ none = some ja := by decide +kernel

open KtnJG.Jagdschutz in
/-- **Frage:** Kann die Kärntner Jägerschaft mein Standesvergehen noch verfolgen, wenn die erste Ladung erst sechs Jahre nach der
    Tat kommt und ich immer Mitglied war?
    **Antwort:** Nein. Die erste Verfolgungshandlung muss binnen fünf Jahren gesetzt werden (§ 90 Abs. 1 Kärntner Jagdgesetz 2000). -/
theorem ktn_disziplin_sechs_jahre : verfolgbar ⟨2027, 3, 10⟩ ⟨2033, 3, 10⟩ 0 = some nein := by decide +kernel

end AustrianLawLean.Fragen.JagdKaerntenRevier
