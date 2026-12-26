import AustrianLawLean.NOeOeffnV.Ergaenzung
import AustrianLawLean.SbgOeffnV.Ergaenzung
import AustrianLawLean.StmkOeffnV.Ergaenzung
import AustrianLawLean.VbgOeffnV.Ergaenzung

/-!
# Fragen: Wie viele Stunden in der Woche darf mein Geschäft offen sein? Wer darf am Sonntag arbeiten?

Beispielfragen zu den Ergänzungsmodulen der Öffnungszeitenverordnungen von Niederösterreich, Salzburg, Steiermark und
Vorarlberg. Die Fragen zur Wochenzeit prüfen nur die Höchstzahl an Stunden, nicht, ob jede Uhrzeit erlaubt ist.
Angenommen ist ein gewöhnliches Geschäft (kein Bahnhof, Flughafen, Theater oder Messestand). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesOeffnungszeitenWoche

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Wochengrenze

/-! ## Niederösterreich -/

open AustrianLawLean.NOeOeffnV.Ergaenzung in
/-- **Frage:** Sie führen in Niederösterreich ein Modegeschäft. Dürfen Sie in der Woche vom 14. bis 19. Dezember 2026 Montag bis Freitag von
    5 bis 19 Uhr und am Samstag von 6 bis 10 Uhr offen halten? **Antwort:** Nein. In Niederösterreich zählt die Stunde vor 6 Uhr mit.
    Das sind 74 Stunden, erlaubt sind 72 in der Woche. -/
theorem frage_noe_ab_fuenf_uhr :
    wochengrenze .allgemein (musterwoche (5 * 60) (19 * 60) (6 * 60) (10 * 60)) = Wertung.nein := by
  decide +kernel

open AustrianLawLean.NOeOeffnV.Ergaenzung in
/-- **Frage:** Sie verkaufen in Niederösterreich Süßwaren. Sie öffnen in der Woche vom 14. bis 19. Dezember 2026 Montag bis Freitag von 6 bis
    18 Uhr und am Samstag von 6 bis 20 Uhr. Halten Sie damit die Wochengrenze ein? **Antwort:** Ja. In Niederösterreich dürfen
    Süßwarengeschäfte 75 Stunden in der Woche offen halten. Sie kommen auf 74. -/
theorem frage_noe_suesswaren_74 :
    wochengrenze .suesswaren (musterwoche (6 * 60) (18 * 60) (6 * 60) (20 * 60)) = Wertung.ja := by
  decide +kernel

/-! ## Salzburg -/

open AustrianLawLean.SbgOeffnV.Ergaenzung in
/-- **Frage:** Sie führen in Salzburg ein gewöhnliches Geschäft. Dürfen Sie in der Woche vom 14. bis 19. Dezember 2026 Montag bis Freitag von
    6 bis 21 Uhr und am Samstag von 6 bis 18 Uhr offen halten? **Antwort:** Nein. Das wären 87 Stunden. In Salzburg sind höchstens 72 in
    der Woche erlaubt. -/
theorem frage_sbg_ganze_zeit :
    wochengrenze .allgemein (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = Wertung.nein := by
  decide +kernel

open AustrianLawLean.SbgOeffnV.Ergaenzung in
/-- **Frage:** Sie führen in Salzburg ein Sportgeschäft in einem Wintersportort, den die Verordnung nennt, etwa Kaprun. Dürfen Sie am Sonntag,
    dem 20. Dezember 2026, um 12 Uhr erwachsene Angestellte beschäftigen, wenn das Arbeitsruhegesetz eingehalten ist?
    **Antwort:** Ja. Die Salzburger Verordnung lässt das während der erlaubten Öffnungszeit zu. -/
theorem frage_sbg_sonntag_personal :
    beschaeftigungSonntag { SbgOeffnV.beispielLaden with ort := .wintersportSport, winterListe := true }
      ⟨2026, 12, 20⟩ (Uhrzeit.um 12 0) .ja = Wertung.ja := by
  decide +kernel

/-! ## Steiermark -/

open AustrianLawLean.StmkOeffnV.Ergaenzung in
/-- **Frage:** Sie führen in der Steiermark eine Bäckerei. Dürfen Sie in der Woche vom 14. bis 19. Dezember 2026 Montag bis Freitag von
    5.30 bis 21 Uhr und am Samstag von 5.30 bis 18 Uhr offen halten? **Antwort:** Nein. Das sind 90 Stunden. In der Steiermark sind für
    Bäckereien 87,5 Stunden in der Woche erlaubt. -/
theorem frage_stmk_baeckerei_90 :
    wochengrenze .baeckerei (musterwoche (5 * 60 + 30) (21 * 60) (5 * 60 + 30) (18 * 60)) = Wertung.nein := by
  decide +kernel

open AustrianLawLean.StmkOeffnV.Ergaenzung in
/-- **Frage:** Sie verkaufen in der Steiermark Naturblumen, aber nicht beim Krankenhaus. Dürfen Sie in der Woche vom 14. bis 19. Dezember 2026
    Montag bis Freitag von 6 bis 21 Uhr und am Samstag von 6 bis 18 Uhr offen halten? **Antwort:** Offen. Die steirische Verordnung sagt
    nicht eindeutig, ob die höhere Grenze von 87,5 Stunden für alle Blumengeschäfte gilt oder nur beim Krankenhaus. -/
theorem frage_stmk_blumen_offen :
    wochengrenze .naturblumen (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = Wertung.offen := by
  decide +kernel

open AustrianLawLean.StmkOeffnV.Ergaenzung in
/-- **Frage:** Ihr Geschäft in der Steiermark darf am Sonntag bis 18 Uhr offen sein. Dürfen Ihre Angestellten dann noch bis 19 Uhr
    abschließen? **Antwort:** Ja. In der Steiermark ist dafür eine weitere Stunde erlaubt. Voraussetzung: Es arbeiten nicht mehr Personen
    als unbedingt nötig, und niemand davon ist jugendlich. -/
theorem frage_stmk_abschluss :
    nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with arbeit := .abschluss, zeit := 19 * 60 } = Wertung.ja := by
  decide +kernel

/-! ## Vorarlberg -/

open AustrianLawLean.VbgOeffnV.Ergaenzung in
/-- **Frage:** Ihr Geschäft in Vorarlberg liegt nicht in einem als Kerngebiet gewidmeten Gebiet. Gilt für Sie trotzdem eine Grenze von
    72 Stunden in der Woche? **Antwort:** Ja. Auch in Vorarlberg außerhalb des Kerngebiets gilt sie. Sie folgt dort aus dem
    Öffnungszeitengesetz des Bundes. -/
theorem frage_vbg_ausserhalb :
    grundlage false .allgemein = .nurGesetz
      ∧ wochengrenze .allgemein (musterwoche (6 * 60) (18 * 60 + 1) (6 * 60) (18 * 60)) = Wertung.nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandesOeffnungszeitenWoche
