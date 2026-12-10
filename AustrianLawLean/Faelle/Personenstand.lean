import AustrianLawLean.PStG.Anzeige
import AustrianLawLean.PStG.Zustaendigkeit
import AustrianLawLean.PStG.Eheschliessung
import AustrianLawLean.PStG.Vornamen
import AustrianLawLean.PStG.Berichtigung
import AustrianLawLean.PStG.Urkunden

/-!
# Fall: Familie Reiter, von der Todesanzeige bis zur Berichtigung

**Fiktiver Fall.** Alle Personen, Orte und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.
Die Fristen sind nach den Regeln der Module gerechnet. Wo das Gesetz keine Fristenberechnung anordnet, steht
die Lesart dabei (siehe die Dateiköpfe der Module).

## Sachverhalt

Karl Reiter stirbt am Freitag, 11. Dezember 2026, zu Hause; der Arzt hat die Totenbeschau gemacht, die Familie zeigt den
Tod am Montag, 14. Dezember 2026, an. Seine Enkelin Julia Reiter, österreichische Staatsbürgerin, und Tobias Wagner
wollen in Spanien heiraten. Julia erhält am 10. Februar 2027 ein Ehefähigkeitszeugnis; die Trauung findet am
10. August 2027 statt. Dazwischen, am 15. März 2027, kommt in einer Krankenanstalt in Graz Julias Neffe Emil zur
Welt, der Sohn ihrer Schwester Hanna. Die Krankenanstalt zeigt die Geburt am 22. März 2027 an. Emils Vater erklärt
am 20. April 2027 allein die Vornamen und versichert das Einverständnis der Mutter; hätten die Eltern bis zum
25. April nichts erklärt, wäre der 41. Tag nach der Geburt erreicht. Beim Eintrag von Hannas Familiennamen ist dem
Standesamt Graz ein Schreibfehler unterlaufen („Reitter“ statt „Reiter“); er fällt dem Standesamt Wien auf. Der
Nachbar Herr Bauer verlangt Auskunft über die Eintragung der Geburt von Emil, ohne ein rechtliches Interesse
darzutun. Fragen:

1. Gilt das Ehefähigkeitszeugnis bei der Trauung am 10. August 2027 noch? (Nach beiden Lesarten?)
2. Wer hat die Geburt anzuzeigen, wann ist die Anzeige rechtzeitig, und wo wird die Geburt eingetragen?
3. Wie ist es mit den Vornamen bei einer Erklärung am Tag 36 und ohne Erklärung am Tag 41?
4. Ist die Todesanzeige am Montag, 14. Dezember 2026, rechtzeitig?
5. Darf das Standesamt Wien den Schreibfehler selbst berichtigen? Und wer darf den Antrag auf Berichtigung stellen?
6. Hat Herr Bauer ein Recht auf Auskunft, und was enthält die Geburtsurkunde auf Antrag in der Kurzfassung?
7. Welche Strafe droht bei verspäteter Anzeige höchstens?

## Was der Fall zeigt

* **Zeugnis (Frage 1, `zeugnis`):** Die sechs Monate ab dem 10. Februar 2027 enden nach der Lesart `ausstellungstagNichtMitgezaehlt`
  am 10. August, nach der Lesart `ausstellungstagMitgezaehlt` am 9. August: Die Trauung am 10. August ist nur
  nach der ersten Lesart noch gedeckt. Das Gesetz (§ 17 Abs 3) entscheidet das nicht; Rechtsprechung dazu: keine
  gefunden. Die Lesart ist ein Parameter, kein Befund.
* **Anzeige und Ort (Frage 2, `geburt`):** In einer Krankenanstalt geboren: Die Anzeige obliegt deren Leiter
  (§ 9 Abs 2). Sie ist nach sieben Tagen (22. März) noch rechtzeitig, nach acht (23. März) nicht mehr (§ 9 Abs 1,
  Lesart). Eingetragen wird bei der Behörde am Geburtsort Graz (§ 10 Abs 1).
* **Vornamen (Frage 3, `vornamen`):** Eine Erklärung am Tag 36 mit versichertem Einverständnis genügt (§ 13 Abs 1);
  die Vornamen sind einzutragen. Die Vorlagefrist von einer Woche nach § 2 Abs 2 Z 1 PStG-DV 2013 war am Tag 36 allerdings
  schon überschritten; das Gesetz knüpft daran nichts (siehe `PStG.Vornamen`, `zwischen_woche_und_40_tagen`). Ohne Erklärung ist am
  Tag 40 noch abzuwarten, am Tag 41 das Pflegschaftsgericht zu verständigen (§ 13 Abs 3; nach der Zählung des Modells, Lesart,
  `PStG.Vornamen`, Annahme 1).
* **Todesanzeige (Frage 4, `todesanzeige`):** Der Arzt hat die Totenbeschau gemacht; ihm obliegt die Anzeige
  (§ 28 Abs 1). Der Tod trat an einem Freitag ein: Nach der Lesart „Montag bis Freitag“ ist der Montag der letzte Tag,
  nach der Lesart „Samstag ist Werktag“ der Samstag, 12. Dezember; die Anzeige am Montag ist nur nach der ersten
  Lesart rechtzeitig.
* **Berichtigung (Frage 5, `berichtigung`):** Eine von Anfang an unrichtige Eintragung ist zu berichtigen
  (§ 42 Abs 1). Einen offenkundigen Schreibfehler kann jede Behörde berichtigen, auch Wien (§ 42 Abs 4). Einen
  Antrag auf Berichtigung kann nach dem VwGH (Ra 2022/01/0044) nur der Betroffene stellen, nicht etwa Julia für
  ihre Schwester (siehe die Spannung im Dateikopf von `PStG.Berichtigung`).
* **Auskunft und Urkunde (Frage 6, `auskunft_urkunde`):** Herr Bauer hat kein rechtliches Interesse glaubhaft
  gemacht: kein Auskunftsrecht (§ 52 Abs 1 Z 2); das heißt nicht, dass ihm die Auskunft verboten wäre, nur dass das
  Recht nicht dargetan ist. Die Kurzfassung der Geburtsurkunde enthält Namen, Geschlecht, Zeitpunkt und Ort der
  Geburt, nach dem Wortlaut weder die Namen der Eltern noch das Datum der Ausstellung (§ 54 Abs 2).
* **Strafe (Frage 7, `strafe`):** Bis zu 218 Euro (§ 71 Abs 2), wenn die Tat nicht gerichtlich strafbar ist.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: PStG §§ 9
(`NOR40258626`), 10 (`NOR40147081`), 13 (`NOR40258628`), 17 (`NOR40147088`), 28 (`NOR40257133`), 42
(`NOR40211761`), 52 (`NOR40202701`), 54 (`NOR40147125`), 71 (`NOR40154734`); PStG-DV 2013 § 2 (`NOR40258479`); VwGH Ra 2022/01/0044.

## Nicht modelliert

* Ob die Anzeige tatsächlich bei der zuständigen Behörde einlangt, die Eintragung selbst, die Ermittlung der
  Ehefähigkeit nach ausländischem Recht, die Anerkennung der Trauung in Spanien, die Namensführung und die
  Obsorge der Eltern von Emil.
* Ob die Familie die Strafe tatsächlich trifft (Verschulden, Ermessen der Behörde); das Modell nennt nur den Rahmen.
* Ein Praxisfall mit gefestigter Rechtsprechung und Zahlen wurde nicht gefunden; zur Fristenberechnung im PStG gibt es
  keine Rechtsprechung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Personenstand

open AustrianLawLean.PStG
open AustrianLawLean.AVG.Fristen (tagNr kalender2026 werktagMoFr werktagMoSa)

/-- Frage 1: Zeugnis ausgestellt am 10. Februar 2027, Trauung am 10. August 2027: nur nach der ersten Lesart gedeckt; am 11. August nach beiden nicht. -/
theorem zeugnis :
    Eheschliessung.zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2027, 2, 10⟩ ⟨2027, 8, 10⟩ = true ∧
    Eheschliessung.zeugnisGueltig .ausstellungstagMitgezaehlt ⟨2027, 2, 10⟩ ⟨2027, 8, 10⟩ = false ∧
    Eheschliessung.zeugnisGueltig .ausstellungstagNichtMitgezaehlt ⟨2027, 2, 10⟩ ⟨2027, 8, 11⟩ = false := by
  decide

/-- Frage 2: Krankenanstalt Graz, Geburt am 15. März 2027; Anzeige am 22. März rechtzeitig, am 23. nicht; Eintragung in Graz. -/
theorem geburt :
    Anzeige.geburtsanzeiger
      { inKrankenanstalt := true, arztOderHebammeAnwesend := true, elternteilImstande := true,
        behoerdeErmittelt := false, sonstigeWissen := false } = .krankenanstalt ∧
    Anzeige.geburtsanzeigeRechtzeitig kalender2026 (tagNr 2027 3 15) (tagNr 2027 3 22) = true ∧
    Anzeige.geburtsanzeigeRechtzeitig kalender2026 (tagNr 2027 3 15) (tagNr 2027 3 23) = false ∧
    Zustaendigkeit.geburtseintragung (.ermittelt "Graz") = "Graz" := by
  decide

/-- Frage 3: Erklärung am Tag 36 genügt mit Versicherung des Einverständnisses (die Wochenfrist der Verordnung ist überschritten); ohne Erklärung Tag 40 abwarten, Tag 41 Pflegschaftsgericht. -/
theorem vornamen :
    tagNr 2027 4 20 - tagNr 2027 3 15 = 36 ∧
    tagNr 2027 4 25 - tagNr 2027 3 15 = 41 ∧
    Vornamen.vornamenErklaerungGenuegt false true = true ∧
    Vornamen.dvVorlagefristVersaeumt 36 = true ∧
    Vornamen.vornamen { erklaerungen := 1, uebereinstimmend := true, vornamenGegeben := true, abs2Widerspruch := false, tageSeitGeburt := 36 } = .eintragen ∧
    Vornamen.vornamen { erklaerungen := 0, uebereinstimmend := true, vornamenGegeben := false, abs2Widerspruch := false, tageSeitGeburt := 40 } = .abwarten ∧
    Vornamen.vornamen { erklaerungen := 0, uebereinstimmend := true, vornamenGegeben := false, abs2Widerspruch := false, tageSeitGeburt := 41 } = .pflegschaftsgerichtVerstaendigen := by
  decide

/-- Frage 4: Tod am Freitag, 11. Dezember 2026, Anzeige am Montag, 14. Dezember: nur nach der Lesart „Montag bis Freitag“ rechtzeitig. -/
theorem todesanzeige :
    Anzeige.todesanzeiger
      { inKrankenanstalt := false, arztTotenbeschau := true, behoerdeErmittelt := false, angehoerigerOderPartner := true,
        unterkunftgeber := false, sonstigeWissen := false } = .arztTotenbeschau ∧
    Anzeige.todesanzeigeRechtzeitig (werktagMoFr kalender2026) (tagNr 2026 12 11) (tagNr 2026 12 14) = true ∧
    Anzeige.todesanzeigeRechtzeitig (werktagMoSa kalender2026) (tagNr 2026 12 11) (tagNr 2026 12 14) = false := by
  decide

/-- Frage 5: Das Standesamt Wien darf den offenkundigen Schreibfehler berichtigen; den Antrag darf nur die Betroffene stellen. -/
theorem berichtigung :
    Berichtigung.korrektur true false false false = .berichtigen ∧
    Berichtigung.darfBerichtigen "Wien" "Graz" true = true ∧
    Berichtigung.darfBerichtigen "Wien" "Graz" false = false ∧
    Berichtigung.antragZulaessig .betroffener = true ∧
    Berichtigung.antragZulaessig .dritter = false := by
  decide

/-- Frage 6: Herr Bauer ohne glaubhaftes rechtliches Interesse: kein Recht dargetan; die Kurzfassung der Geburtsurkunde hat drei Angaben ohne Eltern. -/
theorem auskunft_urkunde :
    Urkunden.auskunft (.sonstige false) false = .keinRechtOhneInteresse ∧
    Urkunden.kurzfassungFelder.length = 3 ∧
    Urkunden.Urkundenfeld.namenEltern ∉ Urkunden.kurzfassungFelder := by
  decide

/-- Frage 7: Die Strafe beträgt bis zu 218 Euro (21 800 Cent). -/
theorem strafe :
    Anzeige.sanktion false .anzeigeVerletzt = .geldstrafeBis 21800 ∧
    Anzeige.geldstrafeZulaessig 21800 = true ∧ Anzeige.geldstrafeZulaessig 21801 = false := by
  decide

end AustrianLawLean.Faelle.Personenstand
