import AustrianLawLean.KtnDRG.Jubilaeum

/-!
# Fragen: Ruhestand, Austritt und Ansprüche beim Ausscheiden der Kärntner Landesbeamten

Beispielfragen an die Module `KtnDRG.Ruhestand`, `KtnDRG.Beendigung`, `KtnDRG.Abfertigung` und `KtnDRG.Jubilaeum` (Kärntner
Dienstrechtsgesetz 1994, Fassung am 2. Jänner 2027). Für Vertragsbedienstete des Landes gilt ein anderes Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnDienstrechtEnde

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnDRG

/-- **Frage:** Sie sind Landesbeamtin in Kärnten, am 20. März 1969 geboren, und wollen mit der Korridorpension gehen. Reicht eine
    Erklärung ohne späteren Termin, die Sie im September 2031 schriftlich abgeben, für Ende März 2032? **Antwort:** Ja, weil Sie im März 2032
    63 werden und die Erklärung frühestens mit Ende des sechsten Monats nach der Abgabe wirkt; im August 2031 ohne Termin
    abgegeben würde sie schon mit Ende Februar 2032 wirken, also vor Ihrem 63. Geburtstag, und darum nicht. Fallen Sie unter das Kärntner Pensionsgesetz 2010, brauchen Sie außerdem die nötige
    Dienstzeit, und eine laufende Maßnahme nach § 114 schiebt den Termin hinaus (§ 15b Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_korridor :
    Ruhestand.korridorWirksam Ruhestand.musterErklaerung = .ja
      ∧ Ruhestand.korridorWirksam { Ruhestand.musterErklaerung with abgabe := ⟨2031, 8, 10⟩ } = .nein := by decide +kernel

/-- **Frage:** Sie sind Kärntner Landesbeamter, am 30. Juni 1965 geboren. Welches Alter gilt für Ihre Korridorpension?
    **Antwort:** Das ist offen. Die Übergangstabelle beginnt mit ‚Vor dem 30. Juni 1965‘ und setzt mit dem 1. Juli 1965 fort; Ihr
    Geburtstag steht in keiner Zeile (Anlage, Übergangsbestimmung zu § 15b Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_30_juni :
    Ruhestand.korridorAlterMonate ⟨1965, 6, 30⟩ = none := Ruhestand.korridor_luecke_30_juni_1965.2.1

/-- **Frage:** Sie sind Kärntner Landesbeamter im Ruhestand und wurden von einem österreichischen Strafgericht wegen eines
    vorsätzlichen Delikts zu vierzehn Monaten bedingter Freiheitsstrafe verurteilt. Verlieren Sie Ihren Beamtenstatus? **Antwort:** Ja, bei mehr als einem Jahr zählt auch die bedingt
    nachgesehene Strafe. Nein bleibt es nur, wenn das Gericht auch diese Rechtsfolge selbst bedingt nachgesehen hat und die
    Nachsicht nicht widerrufen wird (§ 20 Abs 2 Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_bedingte_strafe :
    Beendigung.ruhestandAufgeloest Beendigung.musterBedingt = .ja
      ∧ Beendigung.ruhestandAufgeloest
          { Beendigung.musterBedingt with rechtsfolgeBedingtNachgesehen := true } = .nein := by decide

/-- **Frage:** Sie sind Landesbeamtin in Kärnten und wollen nach der Geburt Ihres Kindes aus dem Dienst austreten. Bekommen Sie
    eine Abfertigung? **Antwort:** Ja, wenn Erklärung und Austritt innerhalb von sechs Jahren nach der Geburt Ihres
    lebenden Kindes liegen, Sie nicht in der Probezeit sind, keinen Anspruch auf Ruhegenuss haben und diese Abfertigung für das Kind nicht schon bezahlt wurde
    oder vorrangig dem anderen Elternteil zusteht. Ohne so
    einen Anlass gibt es beim freiwilligen Austritt keine (§ 171 Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_abfertigung_kind :
    Abfertigung.gebuehrt ⟨2031, 3, 31⟩ false false .freiwilligerAustritt (some Abfertigung.musterAnlass) = .ja
      ∧ Abfertigung.gebuehrt ⟨2031, 3, 31⟩ false false .freiwilligerAustritt none = .nein := by decide +kernel

/-- **Frage:** Sie treten als Kärntner Landesbeamtin nach der Geburt Ihres Kindes aus und haben zwölf Jahre ruhegenussfähige Gesamtdienstzeit.
    Wie hoch ist Ihre Abfertigung, wenn sie gebührt? **Antwort:** Das Vierfache des Monatsbezugs, ab 15 Jahren wäre es das Sechsfache (§ 172 Abs 2 Kärntner
    Dienstrechtsgesetz). -/
theorem frage_ktn_abfertigung_hoehe :
    Abfertigung.faktorAnlass 144 = some 4 ∧ Abfertigung.faktorAnlass 180 = some 6 := by decide

/-- **Frage:** Sie sind Kärntner Landesbeamter und hatten am Tag des Ruhestands 38 Dienstjahre und schon Ihren 60. Geburtstag.
    Können Sie die große Jubiläumszuwendung bekommen? **Antwort:** Ja, sie kann gewährt werden, und zwar mit vier Monatsbezügen,
    statt erst nach 43 Jahren. Ein Anspruch darauf ist das aber nicht, sie kann nur gewährt werden (§ 165 Abs 3 Kärntner
    Dienstrechtsgesetz). -/
theorem frage_ktn_jubilaeum_38 :
    Jubilaeum.beimAusscheidenVoraussetzungen 456 ⟨1970, 6, 10⟩ ⟨2030, 6, 10⟩ = .ja
      ∧ Jubilaeum.beimAusscheidenVoraussetzungen 455 ⟨1970, 6, 10⟩ ⟨2030, 6, 10⟩ = .nein := by decide +kernel

/-- **Frage:** Sie treten 2027 als Kärntner Landesbeamtin freiwillig aus. Wird Ihr nicht verbrauchter und nicht verfallener Urlaub ausbezahlt?
    **Antwort:** Ja, auch beim freiwilligen Austritt,
    außer Sie wechseln direkt in ein anderes Dienstverhältnis zum Land. Nicht ausbezahlt wird, was Sie trotz rechtzeitiger, unmissverständlicher und nachweisbarer
    Aufforderung nicht genommen haben, außer Krankheit, Unfall oder Gebrechen haben das verhindert; bei Entlassung oder Amtsverlust
    gibt es nach dem Gesetzestext nichts, ob das Unionsrecht dem widerspricht, ist offen (§ 170a Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_urlaubsersatz :
    Jubilaeum.demGrundeNach ⟨2027, 5, 31⟩ .austritt false false .offen = .ja
      ∧ Jubilaeum.demGrundeNach ⟨2027, 5, 31⟩ .entlassung false false .offen = .offen
      ∧ Jubilaeum.nachHinwirken 40 24 false = 16 := by decide

/-- **Frage:** Sie haben als Kärntner Landesbeamter vor mehr als drei Jahren eine Leistung erbracht, für die Ihnen Geld
    zusteht, und fordern es erst jetzt. Ist der Anspruch verjährt? **Antwort:** Ja, wenn nichts die Frist gehemmt oder unterbrochen hat und das Fristende nicht erst vor wenigen, freien Tagen
    oder im Frühjahr 2020 lag; sonst ist es offen (§ 149 Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_verjaehrung :
    Jubilaeum.verjaehrt ⟨2027, 2, 10⟩ ⟨2030, 2, 12⟩ .nein = .ja
      ∧ Jubilaeum.verjaehrt ⟨2027, 2, 10⟩ ⟨2030, 2, 12⟩ .offen = .offen := by decide +kernel

end AustrianLawLean.Fragen.KtnDienstrechtEnde
