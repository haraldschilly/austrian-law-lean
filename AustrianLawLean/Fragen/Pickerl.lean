import AustrianLawLean.KFG.Begutachtung

/-!
# Fragen: Pickerl im Übergangsjahr 2027

Beispielfragen an `KFG/Begutachtung.lean` (wiederkehrende Begutachtung nach § 57a Abs 3 KFG, Übergang
nach § 132 Abs 37 KFG). Die Antworten gelten im Modell (siehe Dateikopf des Moduls, Annahmen 1 bis 7).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pickerl

open AustrianLawLean.KFG.Begutachtung AustrianLawLean.Grundlagen.Wertung

/-! ## Pickerl: Fristen im Jahr 2027 -/

/-- **Frage:** Auf dem Pickerl meines Pkw ist der Jänner 2027 gelocht. Ich komme erst am 25. Mai 2027 zur
    Begutachtung. Ist das noch rechtzeitig?
    **Antwort:** Nein, im Modell nicht. Nach der alten Fassung des § 57a Abs 3 KFG ginge es bis Ende Mai,
    aber ab 19. Mai 2027 gilt die neue Fassung ohne Nachfrist, und die Übergangsregel des § 132 Abs 37 Z 3
    nennt nur die Stichtage Februar bis Juli und August bis Oktober, nicht den Jänner. Am 18. Mai 2027 wäre
    es noch rechtzeitig; es fehlen 13 Tage (19. bis 31. Mai) auf das Ende des Fensters nach der alten Fassung. Dass die alte
    Nachfrist hier nicht weiterläuft, folgt dem Wortlaut der Z 3 (Jänner nicht genannt). Z 2 lässt bis zur Austauschplakette die
    „Begutachtungsfrist“ der Lochung weitergelten und nennt die Nachfrist nicht; ob sie mitgemeint ist, sagen auch die Materialien nicht,
    und eine Entscheidung gibt es nicht (Dateikopf, **Lesart**). Annahme: Maßgeblich ist die Fassung am Tag der Begutachtung (so setzen es die
    Materialien voraus, siehe Dateikopf); eine Entscheidung dazu wurde nicht gefunden. -/
theorem frage_jaenner_2027 :
    fristgerecht2027 .z3PkwMotorrad ⟨2027, 1⟩ ⟨2027, 5, 25⟩ = .nein ∧
    fristgerecht2027 .z3PkwMotorrad ⟨2027, 1⟩ ⟨2027, 5, 18⟩ = .ja := by
  decide

/-- **Frage:** Mein Pickerl ist für September 2027 gelocht. Reicht es, wenn ich am 30. November 2027 zur
    Begutachtung fahre? Und am 1. Dezember?
    **Antwort:** Ja am 30. November, nein am 1. Dezember: Für Stichtage von August bis Oktober 2027 gilt
    nach § 132 Abs 37 Z 3 KFG zusätzlich eine Fristverlängerung „bis inklusive November 2027“. Nach der
    alten Fassung wäre es bis Ende Jänner 2028 gegangen, nach der neuen ohne Übergang nur bis Ende
    September. -/
theorem frage_september_2027 :
    fristgerecht2027 .z3PkwMotorrad ⟨2027, 9⟩ ⟨2027, 11, 30⟩ = .ja ∧
    fristgerecht2027 .z3PkwMotorrad ⟨2027, 9⟩ ⟨2027, 12, 1⟩ = .nein ∧
    fristgerechtOhneUebergang .z3PkwMotorrad ⟨2027, 9⟩ ⟨2027, 9, 30⟩ = true ∧
    fristgerechtOhneUebergang .z3PkwMotorrad ⟨2027, 9⟩ ⟨2027, 10, 1⟩ = false ∧
    fristgerecht .bis18Mai2027 .z3PkwMotorrad 4 = true ∧
    fristgerecht .bis18Mai2027 .z3PkwMotorrad 5 = false := by
  decide

/-- **Frage:** Mein Pickerl ist für Juli 2027 gelocht. Darf ich schon am 20. Mai 2027 zur Begutachtung?
    **Antwort:** Offen. Für Stichtage von Februar bis Juli gelten nach § 132 Abs 37 Z 3 KFG die Fristen der
    alten Fassung „auch nach dem 18. Mai 2027 weiter“, und die erlauben bei Pkw frühestens den
    vorausgehenden Monat (Juni). Ob die neue Möglichkeit, vier Monate vorher zu gehen, daneben gilt, sagt
    der Wortlaut nicht; die Materialien sprechen nur von der Nachfrist. Ab 1. Juni 2027 ist es in beiden
    Lesarten rechtzeitig, am 18. Mai (noch alte Fassung) in keiner. Nur an den Tagen vom 19. bis 31. Mai bei
    diesem Stichtag hängt das Ergebnis an der Lesart (`lesarten_nur_juli`). -/
theorem frage_juli_2027_frueh :
    fristgerecht2027 .z3PkwMotorrad ⟨2027, 7⟩ ⟨2027, 5, 20⟩ = .offen ∧
    fristgerecht2027 .z3PkwMotorrad ⟨2027, 7⟩ ⟨2027, 6, 1⟩ = .ja ∧
    fristgerecht2027 .z3PkwMotorrad ⟨2027, 7⟩ ⟨2027, 5, 18⟩ = .nein := by
  decide

/-! ## Pickerl: Austauschplakette und neuer Takt -/

/-- **Frage:** Mein Pkw wurde im März 2020 erstmals zugelassen und war 2023, 2025, 2026 und im März 2027
    beim Pickerl (Jahr 3, 5, 6 und 7). Gelocht ist jetzt das Jahr 8 (2028). Lohnt sich eine
    Austauschplakette?
    **Antwort:** Ja. Wurde schon begutachtet, ist nach § 132 Abs 37 Z 1 KFG die nächste Begutachtung zwei
    Jahre nach der letzten fällig, spätestens im zehnten Jahr: hier im Jahr 9 (2029) statt 2028. Das ist
    sogar ein Jahr später, als wenn man den neuen Takt nach der Zahl der Begutachtungen weiterzählte
    (Jahr 8). Nicht, wenn das letzte Gutachten einen schweren Mangel oder einen Mangel mit Gefahr im Verzug
    ausweist (Z 4). Wäre der Pkw erst einmal (im Jahr 3) begutachtet worden, brächte der Austausch nichts:
    Die Lochung zeigt dann schon das Jahr 5. Wer im Jahr 8 trotzdem zum Pickerl geht, ist erst im Jahr 10
    (2030) wieder dran (§ 132 Abs 37 Z 1 Satz 5). Annahme: alle Begutachtungen zum vorgesehenen Zeitpunkt. -/
theorem frage_austauschplakette :
    lochung 4 = 8 ∧ nachAustausch 4 = 9 ∧ nachZaehlung 4 = 8 ∧ nachTrotzdemBegutachtet 4 = 10 ∧
    austauschplaketteMoeglich 4 false = true ∧ austauschplaketteMoeglich 4 true = false ∧
    austauschplaketteMoeglich 1 false = false := by
  decide

/-- **Frage:** Wie viele Begutachtungen erspart der neue Takt „4-2-2-2-1“ einem Pkw in den ersten 15 Jahren
    gegenüber „3-2-1“?
    **Antwort:** Drei: neun statt zwölf. Für jeden Zeitraum ab neun Jahren sind es genau drei weniger,
    und in keinem Zeitraum mehr (`drei_weniger`, `nie_mehr`). Ab dem zehnten Jahr ist in beiden Fassungen
    jedes Jahr dran. Der Vergleich nimmt an, dass ein Pkw sein ganzes Leben nach derselben Fassung
    begutachtet wird. -/
theorem frage_fuenfzehn_jahre :
    anzahl .bis18Mai2027 .z3PkwMotorrad 15 = 12 ∧ anzahl .ab19Mai2027 .z3PkwMotorrad 15 = 9 ∧
    anzahl .bis18Mai2027 .z3PkwMotorrad 15 = anzahl .ab19Mai2027 .z3PkwMotorrad 15 + 3 ∧
    (∀ j, 10 ≤ j → Begutachtungsjahr .ab19Mai2027 .z3PkwMotorrad j) ∧
    (∀ j, 10 ≤ j → Begutachtungsjahr .bis18Mai2027 .z3PkwMotorrad j) :=
  ⟨by decide, by decide, drei_weniger 15 (by decide),
    fun j hj => (begutachtungsjahr_neu_pkw j).2 (Or.inr (Or.inr (Or.inr hj))),
    fun j hj => (begutachtungsjahr_alt_pkw j).2 (Or.inr (by omega))⟩

/-- **Frage:** Darf ich mit meinem Pkw noch fahren, wenn der gelochte Monat vorbei ist und ich noch nicht
    beim Pickerl war?
    **Antwort:** Nach der Fassung bis 18. Mai 2027 ja, bis zum Ende des vierten Monats danach: Solange die
    Begutachtungsfrist „(samt Nachfrist)“ nicht abgelaufen ist, ist die Plakette gültig (§ 36 lit e KFG,
    VwGH Ra 2016/02/0045). Nach der Fassung ab 19. Mai 2027 nein: Ohne Nachfrist endet die Frist mit dem
    gelochten Monat (Anwendung des Rechtssatzes auf die neue Fassung; im Übergangsjahr 2027 gelten die
    Sonderregeln der Fragen oben). Für Lkw (Z 1) gab es die Nachfrist nie. -/
theorem frage_fahren_nach_lochung :
    plaketteGueltig .bis18Mai2027 .z3PkwMotorrad 4 = true ∧
    plaketteGueltig .bis18Mai2027 .z3PkwMotorrad 5 = false ∧
    plaketteGueltig .ab19Mai2027 .z3PkwMotorrad 1 = false ∧
    plaketteGueltig .bis18Mai2027 .z1Kraftfahrzeug 1 = false := by
  decide

end AustrianLawLean.Fragen.Pickerl
