import AustrianLawLean.OoeFahrradV.Zurverfuegung

/-!
# Fragen: Fahrrad vom Land für Bedienstete in Oberösterreich (Fassung ab 19. März 2026)

Beispielfragen an `OoeFahrradV.Zurverfuegung` (`zulassung`). Die Antworten gelten für die Fassung ab 19. März 2026; die
Betragsgrenzen sind bis Ende 2027 gerechnet, und die Antworten stehen unter den genannten Annahmen (Wertungen, Tatsachen, Monate als volle Monate).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeFahrrad

open AustrianLawLean.OoeFahrradV

/-- **Frage:** Sie arbeiten seit drei Jahren ununterbrochen beim Land Oberösterreich. Am 1. September 2026 möchten Sie ein Fahrrad über
den Dienstgeber beziehen: Bruttokaufpreis 2.400 Euro, Laufzeit zwölf Monate, Bruttomonatsbezug 2.000 Euro, und Ihr gesamter
Aufwandsbeitrag samt Versicherung und Service ist 2.400 Euro. Haben Sie darauf einen Anspruch?
    **Antwort:** Nein, einen Anspruch haben Sie nicht. Die Voraussetzungen des § 3 Abs 1 können erfüllt sein, wenn keine der Tatsachen
    dagegen spricht, Ihr Existenzminimum nicht gefährdet ist, die steuerliche Begünstigung besteht, Geld im Budget ist und kein
    dienstliches Interesse entgegensteht. Mit 200 Euro im Monat sind die erlaubten 10 % des Bezugs genau erreicht. Ob er das Fahrrad
    gewährt, bleibt seine Entscheidung („kann“, § 3 Abs 1 Oö. Fahrrad-Verordnung). -/
theorem frage_ooe_fahrrad_genannt :
    zulassung beispielAntrag = .genannteVoraussetzungenErfuellt := by
  decide

/-- **Frage:** Sie arbeiten beim Land Oberösterreich. Am 1. September 2026 soll Ihr Fahrrad einen Bruttokaufpreis von 8.000,01 Euro haben.
Ist das möglich?
    **Antwort:** Nein. Der Bruttokaufpreis darf 8.000 Euro nicht übersteigen (§ 3 Abs 4 Oö. Fahrrad-Verordnung, Fassung ab 19. März 2026).
    -/
theorem frage_ooe_fahrrad_teuer :
    zulassung { beispielAntrag with kaufpreisCent := 800001 } = .ausgeschlossen := by
  decide

/-- **Frage:** Sie stehen in einem Vertragsdienstverhältnis beim Land Oberösterreich. Das Ende der Laufzeit läge 48 Monate vor dem
gesetzlichen Pensionsantrittsalter. Können Sie ein Fahrrad bekommen?
    **Antwort:** Nein. Die Zurverfügungstellung ist nur bis zu einem Zeitpunkt möglich, der mehr als vier Jahre vor dem gesetzlichen
    Pensionsantrittsalter liegt (§ 3 Abs 1 Z 7 Oö. Fahrrad-Verordnung). Bei 49 Monaten wäre diese Bedingung erfüllt. -/
theorem frage_ooe_fahrrad_pension :
    zulassung { beispielAntrag with dienstart := .vertragsbedienstet, monateEndeBisPensionsalter := some 48 } = .ausgeschlossen := by
  decide

/-- **Frage:** Sie arbeiten beim Land Oberösterreich und möchten am 2. Jänner 2027 ein Fahrrad um 8.500 Euro beziehen. Ist das möglich?
    **Antwort:** Nein. Die Obergrenze von 8.000 Euro steigt ab 2027 nur so stark wie ein Betrag im Oö. Gehaltsgesetz 2001. Selbst wenn man
    dessen Erhöhung von 2026 mitzählt, sind es bis Juli 2027 höchstens rund 8.264 Euro und ab August höchstens rund 8.359 Euro (§ 3 Abs 4
    Oö. Fahrrad-Verordnung, § 32 Abs 3 Z 2 Oö. Gehaltsgesetz 2001). -/
theorem frage_ooe_fahrrad_2027 :
    zulassung { beispielAntrag with stichtag := ⟨2027, 1, 2⟩, kaufpreisCent := 850000 } = .ausgeschlossen ∧
      kaufpreisInGrenzen ⟨2027, 7, 31⟩ 826402 = .nein ∧ kaufpreisInGrenzen ⟨2027, 8, 1⟩ 835899 = .nein := by
  decide

end AustrianLawLean.Fragen.OoeFahrrad
