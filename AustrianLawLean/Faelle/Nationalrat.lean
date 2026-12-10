import AustrianLawLean.GOGNR.Fristen
import AustrianLawLean.GOGNR.Anfragen
import AustrianLawLean.BezugeG.Anfall
import AustrianLawLean.BezugeG.Fortzahlung
import AustrianLawLean.BezugeG.Pensionsbeitrag
import AustrianLawLean.BezugeG.Ruhebezug

/-!
# Fall: Untersuchungsausschuss, Anfrage und Ausscheiden einer Abgeordneten

**Fiktiver Fall zur Veranschaulichung, keine Entscheidung und kein Ausschnitt aus einer Akte.** Alle Rollen, Daten und Zahlen
sind erfunden; Personen werden nur durch ihre Rolle bezeichnet.

## Sachverhalt

Im Nationalrat (183 Abgeordnete) verlangen 52 Abgeordnete der Klubs 1 und 2 am Mittwoch, dem 13. Jänner 2027, in der Sitzung die Einsetzung eines
Untersuchungsausschusses; die Erstunterzeichnerin gehört dem Klub 1 an. Das Verlangen wird am Schluss derselben Sitzung dem
Geschäftsordnungsausschuss zugewiesen (§ 33 Abs 6 GOG-NR). Am 20. Jänner 2027 übergeben fünf Abgeordnete des Klubs 3 dem Präsidenten eine
schriftliche Anfrage an die Bundesministerin; die Antwort geht am 15. März 2027 im Nationalrat ein. Der Klub 3 hat in der
Sitzungswoche bisher kein Verlangen einer Debatte über die Beantwortung eingebracht und will am Mittwoch, dem 12. Mai 2027, ein solches
Verlangen stellen. Die Erstunterzeichnerin des Verlangens, Mitglied des Nationalrates seit 23. Oktober 2015, geboren 1984,
scheidet mit Ablauf des 31. Mai 2027 aus der Funktion aus, steht in keinem pensionsversicherungsfreien Dienstverhältnis, übt
danach eine selbständige Tätigkeit mit Jahreseinkünften von 24 000 Euro aus und beantragt die Bezugsfortzahlung. Ihr
monatlicher Bezug beträgt im Fall 7 418,60 Euro (der Grundbetrag des Gesetzes gerundet; der geltende Betrag steht in einer
Kundmachung, die das Modell nicht kennt).

## Was der Fall zeigt

* **Das Verlangen ist gültig (§ 33 Abs 1 GOG-NR):** 52 Abgeordnete erreichen das Viertel (46), 45 hätten nicht genügt; angerechnet wird
  das Verlangen dem Klub der Erstunterzeichnerin, Klub 1 (`verlangen_im_fall`).
* **Die Fristen des Geschäftsordnungsausschusses (§ 33 Abs 6 GOG-NR):** Beratung binnen vier Wochen ab Zuweisung, spätestens
  am 10. Februar 2027; Bericht binnen weiterer vier Wochen, spätestens am 10. März 2027 (`ausschuss_fristen_im_fall`).
* **Die Anfrage (§ 91 GOG-NR):** Fünf Unterschriften genügen; die Antwort ist spätestens am 20. März 2027 fällig und mit Eingang am
  15. März rechtzeitig. Die Debatte über die Beantwortung kann am 12. Mai 2027 verlangt werden; die Grenze (zwei Monate ab Einlangen, Lesart: Tag gleicher
  Benennung) liegt am 15. Mai 2027, am 16. Mai nicht mehr (die Grenzfälle sind reine Rechnung, ein Verlangen setzt eine Sitzung voraus), und nicht, wenn der Klub in der Sitzungswoche schon ein Verlangen eingebracht hat (`anfrage_im_fall`).
* **Der Bezug im Mai 2027 (§ 4 BBezG):** Die Funktion wird den ganzen Mai ausgeübt, der Bezug gebührt voll (`bezug_im_fall`).
* **Bezugsfortzahlung (§ 6 BBezG):** Kein Berufsverbot nach dem UTG, daher höchstens drei Monate; 75% mal 14/12 des Bezuges
  (6 491,30 Euro) abzüglich eines Zwölftels der Jahreseinkünfte (2 000 Euro): 4 491,30 Euro im Monat, in drei Monaten 13 473,90 Euro
  (`fortzahlung_im_fall`). **Lesart:** Die selbständigen Einkünfte mindern die Fortzahlung nach Abs 1a, beenden sie aber nicht nach Abs 2 Z 2 (siehe
  `BezugeG/Fortzahlung.lean`, Annahme 2a; das Gesetz sagt das nicht ausdrücklich). Der Pensionsversicherungsbeitrag des Jahrgangs 1984 beträgt 10,40% der Beitragsgrundlage
  (8 655,03 Euro: 900,12 Euro; § 12 Abs 1a BBezG), der Anrechnungsbetrag des Bundes 22,8% (1 973,35 Euro, § 13 Abs 3)
  (`beitrag_im_fall`).
* **Kein Ruhebezug nach dem Bezügegesetz 1972 (§ 49e Abs 1):** Wer erst nach dem 31. Juli 1997 eintrat (hier 2015), kann keinen
  Anspruch mehr erwerben (`kein_ruhebezug_im_fall`).

## Verwendete Normen

RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GOG-NR § 33 (`NOR40166723`), § 91
(`NOR40166736`), § 92 (`NOR12015940`); BBezG § 4 (`NOR12016211`), § 6 (`NOR40166616`), § 12 (`NOR40060209`), § 13 (`NOR40143383`);
Bezügegesetz 1972 § 49e (`NOR40106520`).

## Nicht modelliert

* Die Prüfung des Verlangens durch den Geschäftsordnungsausschuss nach § 33 Abs 2 und 3 GOG-NR, die Einsetzung im Nationalrat und
  das Verfahren vor dem Untersuchungsausschuss (VO-UA, nicht Teil des Pakets).
* Die Folgen einer verspäteten Beantwortung, die Abstimmung über die Debatte und die Redezeiten nach §§ 57a und 57b GOG-NR.
* Steuer und Abzüge der Bezugsfortzahlung, die Höchstbeitragsgrundlage (hier als sehr hoher Parameter), Sonderzahlungen im Monat des
  Ausscheidens und die Anrechnung früherer Leistungen (§ 6 Abs 5 BBezG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Nationalrat

open Grundlagen

/-- Teil 1: 52 Unterstützer erreichen das Viertel (46), 45 nicht; das Verlangen wird dem Klub 1 angerechnet (Erstunterzeichnerin,
    Klub 1; zweite und dritte Unterschrift Klub 2, eine Unterschrift ohne Klub). -/
theorem verlangen_im_fall :
    GOGNR.Minderheitsrechte.ausgeuebt .untersuchungsausschussVerlangen 52 = true ∧
    GOGNR.Minderheitsrechte.ausgeuebt .untersuchungsausschussVerlangen 45 = false ∧
    GOGNR.Minderheitsrechte.angerechnetAnKlub [some 1, some 2, some 2, none] = some 1 := by
  decide

/-- Teil 2: Zuweisung am 13. Jänner 2027: Beratung spätestens am 10. Februar, Bericht spätestens am 10. März 2027. -/
theorem ausschuss_fristen_im_fall :
    GOGNR.Fristen.beratungBeginnSpaetestens ⟨2027, 1, 13⟩ = ⟨2027, 2, 10⟩ ∧
    GOGNR.Fristen.berichtUASpaetestens ⟨2027, 1, 13⟩ = ⟨2027, 3, 10⟩ := by
  decide +kernel

/-- Teil 3: Fünf Unterschriften; Antwort bis 20. März 2027, mit Eingang am 15. März rechtzeitig; Verlangen der Debatte am
    12. Mai möglich (Grenze 15. Mai, am 16. Mai nicht mehr); mit einem früheren Verlangen des Klubs in der Woche nicht. -/
theorem anfrage_im_fall :
    GOGNR.Anfragen.anfrageGueltig 5 = true ∧
    GOGNR.Anfragen.beantwortungSpaetestens ⟨2027, 1, 20⟩ = ⟨2027, 3, 20⟩ ∧
    GOGNR.Anfragen.rechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 3, 15⟩ = true ∧
    GOGNR.Anfragen.debatteUeberBeantwortung 5 0 ⟨2027, 3, 15⟩ ⟨2027, 5, 15⟩ = true ∧
    GOGNR.Anfragen.debatteUeberBeantwortung 5 0 ⟨2027, 3, 15⟩ ⟨2027, 5, 16⟩ = false ∧
    GOGNR.Anfragen.debatteUeberBeantwortung 5 1 ⟨2027, 3, 15⟩ ⟨2027, 5, 10⟩ = false := by
  decide

/-- Teil 4: Funktion vom 23. Oktober 2015 bis 31. Mai 2027, der Monat Mai ist voll: Bezug 7 418,60 Euro. -/
theorem bezug_im_fall :
    BezugeG.Anfall.funktionstage ⟨2015, 10, 23⟩ ⟨2027, 5, 31⟩ 2027 5 = 31 ∧
    BezugeG.Anfall.monatsbezug 741860 ⟨2015, 10, 23⟩ ⟨2027, 5, 31⟩ 2027 5 = 741860 := by
  decide +kernel

/-- Teil 5: Fortzahlung drei Monate (kein Berufsverbot): 4 491,30 Euro im Monat, 13 473,90 Euro insgesamt. -/
theorem fortzahlung_im_fall :
    BezugeG.Fortzahlung.fortzahlungMonat 741860 2400000 = 449130 ∧
    BezugeG.Fortzahlung.fortzahlungsMonate false none = 3 ∧
    BezugeG.Fortzahlung.gesamtFortzahlung true true false false none 741860 2400000 = 1347390 := by
  decide

/-- Teil 6: Beitragsgrundlage 8 655,03 Euro; Jahrgang 1984: Beitrag 900,12 Euro, Anrechnungsbetrag des Bundes 1 973,35 Euro. -/
theorem beitrag_im_fall :
    BezugeG.Pensionsbeitrag.beitragsgrundlage 741860 100000000 = 865503 ∧
    BezugeG.Pensionsbeitrag.beitrag 865503 1984 false = 90012 ∧
    BezugeG.Pensionsbeitrag.anrechnungsbetrag 865503 1984 false = 197335 := by
  decide

/-- Teil 7: Mitglied seit 2015: Zum 31. Juli 1997 keine Gesamtzeit, kein Anspruch auf einen Ruhebezug nach dem
    Bezügegesetz 1972. -/
theorem kein_ruhebezug_im_fall : BezugeG.Ruhebezug.ruhebezugErwerbbar 0 0 = false := by
  decide

end AustrianLawLean.Faelle.Nationalrat
