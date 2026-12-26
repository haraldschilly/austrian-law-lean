import AustrianLawLean.BPraesWG.Wahlvorschlag

/-!
# Bundespräsidentenwahl: absolute Mehrheit, engere Wahl und Anfechtung (§§ 11, 17 bis 21 BPräsWG)

Fassung: RIS, geltende Fassungen am 11. Dezember 2026 (Bundespräsidentenwahlgesetz 1971, Gesetzesnummer
10000494). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Art 60 Abs 2 B-VG (`NOR40235171`): „Gewählt ist, wer mehr als die Hälfte aller gültigen Stimmen für sich
hat. Ergibt sich keine solche Mehrheit, so findet ein zweiter Wahlgang statt. Bei diesem können
gültigerweise nur für einen der beiden Wahlwerber, die im ersten Wahlgang die meisten Stimmen erhalten
haben, Stimmen abgegeben werden.“

§ 11 Abs 4 BPräsWG (`NOR40250963`): „Stellt die Bundeswahlbehörde am einunddreißigsten Tag vor dem Wahltag
fest, daß sich nur ein Wahlwerber um das Amt des Bundespräsidenten bewirbt, so hat der amtliche
Stimmzettel die Fragen „Soll NN das Amt des Bundespräsidenten bekleiden?“ […] und darunter die Worte „ja“
und „nein“ […] zu enthalten.“

§ 17 BPräsWG (`NOR12017072`): „Die Bundeswahlbehörde hat jenen Wahlwerber als gewählt zu erklären, der mehr
als die Hälfte aller gültigen Stimmen auf sich vereinigt hat. Bei Verwendung von Stimmzetteln nach § 11
Abs. 4 ist der Wahlwerber als gewählt zu erklären, wenn die Summe der abgegebenen gültigen auf „ja“
lautenden Stimmen, die Summe der abgegebenen gültigen auf „nein“ lautenden Stimmen übersteigt.“

§ 1 Abs 1 BPräsWG (`NOR40137005`): „Die Verordnung hat den Wahltag zu enthalten, der von der
Bundesregierung im Einvernehmen mit dem Hauptausschuß des Nationalrates auf einen Sonntag oder einen
gesetzlichen Feiertag festzusetzen ist.“

§ 14 BPräsWG (`NOR40250966`): „(1) Bei der Verwendung von Stimmzetteln nach § 11 Abs. 2 oder 3 ist bei der
Stimmenzählung […] c) die Summe der abgegebenen gültigen Stimmen und d) die Summe der auf die verschiedenen
Wahlwerber der behördlich veröffentlichten Wahlvorschläge (§ 9) entfallenen abgegebenen gültigen Stimmen
(Wahlwerbersummen) festzustellen. (2) Bei der Verwendung von Stimmzetteln nach § 11 Abs. 4 ist bei der
Stimmenzählung […] c) die Summe der abgegebenen gültigen Stimmen, d) die Summe der abgegebenen gültigen auf
„ja“ lautenden Stimmen und e) die Summe der abgegebenen gültigen auf „nein“ lautenden Stimmen festzustellen.“

§ 18 BPräsWG (`NOR40129389`): „Hat kein Wahlwerber eine Mehrheit im Sinn des § 17 erster Satz für sich, so
findet am vierten Sonntag nach dem ersten Wahlgang, für den Fall, dass der erste Wahlgang nicht an einem
Sonntag durchgeführt wurde, am fünften Sonntag nach dem ersten Wahlgang, ein zweiter Wahlgang zwischen
jenen beiden Wahlwerbern statt, die im ersten Wahlgang die meisten gültigen Stimmen erhalten haben (engere
Wahl). Bei gleicher Stimmenanzahl entscheidet das vom Bundeswahlleiter zu ziehende Los, wer in die engere
Wahl einzubeziehen ist.“

§ 19 Abs 1 BPräsWG (`NOR40250968`): „Die Bundeswahlbehörde hat die Vornahme einer engeren Wahl spätestens
am achten Tag nach dem Wahltag durch Kundmachung auf der Amtstafel des Bundesministeriums für Inneres sowie
im Internet anzuordnen.“

§ 10 Abs 4 BPräsWG (`NOR40250961`): „Die Stimmabgabe mittels Briefwahl kann unmittelbar nach Erhalt der
Wahlkarte, im Fall eines zweiten Wahlgangs aber frühestens am neunten Tag nach dem Wahltag des ersten
Wahlgangs, erfolgen.“

§ 20 BPräsWG (`NOR40116322`): „(2) Im Übrigen gelten für den zweiten Wahlgang die Bestimmungen der §§ 2 bis
6 und 10 bis 17 sinngemäß; doch sind auch Stimmen, die für einen nicht in die engere Wahl gezogenen
Wahlwerber abgegeben wurden, ungültig. (3) Haben in der engeren Wahl beide Wahlwerber die gleiche
Stimmenanzahl erlangt, so ist die engere Wahl unter sinngemäßer Anwendung der Bestimmungen der §§ 18, 19 und
20 Abs. 1 und 2 so lange zu wiederholen, bis sich eine Mehrheit gemäß § 17 erster Satz ergibt.“

§ 21 BPräsWG (`NOR40116323`): „(2) Innerhalb einer Woche vom Tag der Verlautbarung kann die
Wahlentscheidung der Bundeswahlbehörde (Abs. 1) beim Verfassungsgerichtshof wegen jeder behaupteten
Rechtswidrigkeit des Wahlverfahrens vom zustellungsbevollmächtigten Vertreter eines dem Gesetz
entsprechenden Wahlvorschlages (§ 9) angefochten werden. Die Anfechtung hat den begründeten Antrag auf
Nichtigerklärung des Wahlverfahrens oder eines bestimmten Teiles desselben zu enthalten. Der
Verfassungsgerichtshof hat über die Anfechtung längstens innerhalb von vier Wochen nach ihrer Einbringung
zu entscheiden. Auf das Verfahren über solche Anfechtungen sind die Bestimmungen der §§ 68 Abs. 2, 69, 70 Abs. 1
und 4 des Verfassungsgerichtshofgesetzes 1953 sinngemäß anzuwenden.“

§ 24 Abs 1 BPräsWG (`NOR40042613`): „Die Bestimmungen der §§ 122, 123, 125 und 126 NRWO sind auf die Wahl
des Bundespräsidenten anzuwenden.“ § 123 NRWO (`NOR40137000`): „(1) Der Beginn und Lauf einer in diesem
Bundesgesetz vorgesehenen Frist wird durch Sonntage oder gesetzliche Feiertage nicht behindert. […] (2) Die
Tage des Postlaufes werden in die Frist eingerechnet.“

§ 35 VfGG (`NOR40166292`): „(1) Soweit in diesem Gesetz nicht anderes bestimmt ist, ist auf das Verfahren
vor dem Verfassungsgerichtshof die Zivilprozessordnung – ZPO, RGBl. Nr. 113/1895, sinngemäß anzuwenden. (2)
Insbesondere finden die Bestimmungen dieses Gesetzes auch auf die Berechnung von Fristen Anwendung; die Tage
des Postlaufs werden in die Fristen nicht eingerechnet.“

## Rechtsprechung

Abgefragt (11. 12. 2026): `ris.py judikatur "BundespräsidentenwahlG 1971 §21" --gericht Vfgh` (21 Treffer;
das RIS führt das Gesetz unter dieser Bezeichnung, die Abfrage mit „BPräsWG 1971 §21“ ergibt 0 Treffer) und
die Volltextsuche ‚Bundespräsidentenwahl‘ beim VfGH (16 Rechtssätze). Zur Mehrheit (§ 17) und zur engeren
Wahl (§§ 18, 20) fand sich kein Rechtssatz. Dazu die Normsuche der VfGH-Judikatur auf der Webseite des RIS
(11. 12. 2026, Rechtssätze und Entscheidungstexte): zu § 17 nur WI12/2016 (Anfechtungsfrist, unten), zu §§ 18
und 20 keine Treffer; zu § 21 23 Entscheidungen, nach Datum absteigend, die jüngsten vom 14. 11. 2022 (WI11/2022,
WI6/2022, WI9/2022).

* **VfGH WI11/2022, 14. 11. 2022** (`ECLI:AT:VFGH:2022:WI11.2022`): »Die Berechnung der Frist für die
  Einbringung einer Anfechtung der Wahl des Bundespräsidenten wird nicht im BPräsWG geregelt; das BPräsWG
  verweist in §24 Abs1 auf §123 NRWO. Nach dieser Bestimmung haben Samstage, Sonntage, gesetzliche Feiertage
  und der Karfreitag keinen Einfluss auf den Lauf sowie den Ablauf von Fristen (Abs1), zudem sind die Tage
  des Postlaufes gemäß §123 Abs2 NRWO in die Frist einzurechnen. […] Im vorliegenden Fall ist die einwöchige
  Anfechtungsfrist gem §21 Abs2 BPräsWG am Montag, 24.10.2022, abgelaufen (die Verlautbarung der
  Bundeswahlbehörde betreffend das Ergebnis der Wahl gemäß §21 Abs1 iVm §17 BPräsWG erfolgte am 17.10.2022).
  Obwohl das als Wahlanfechtung bezeichnete Anbringen bereits an diesem Tag zur Post gegeben wurde, ist die
  Frist damit nicht gewahrt, weil das Anbringen erst am Freitag, 28.10.2022, und damit verspätet beim VfGH
  einlangte.« Die Entscheidung wendet § 123 NRWO an; § 35 VfGG nennt sie weder im Rechtssatz noch im Volltext
  (Beschluss W I 11/2022 auf vfgh.gv.at, Rz 2 bis 6) (Rechtsprechungssatz `vfgh_wi11_2022`, Spannung unten).

* **VfGH WI12/2016, 27. 7. 2016** (`ECLI:AT:VFGH:2016:WI12.2016`): »Mit Kundmachung der Bundeswahlbehörde vom 01.06.2016 wurde das Ergebnis der Bundespräsidentenwahl gemäß §21 Abs1 BundespräsidentenwahlG 1971 - BPräsWG verlautbart. Damit begann die einwöchige Anfechtungsfrist gemäß §21 Abs2 BPräsWG zu laufen […]; das Ende der Anfechtungsfrist fiel somit […] für den ersten Wahlgang auf den 08.06.2016. Die vorliegende Wahlanfechtung ist am 02.07.2016 - also verspätet - zur Post gegeben worden.« Die Rechnung (Ende am gleichen Wochentag der folgenden Woche) ist hier eine Anwendung (`vfgh_wi12_2016`); was die Entscheidung über den Wortlaut hinaus sagt, steht in den ausgelassenen Stellen: »(§17 iVm §21 BPräsWG)« und »auch unter
  Bedachtnahme auf den Spruch des E v 01.07.2016, WI6/2016«; dass die Frist für den ersten Wahlgang mit der
  Verlautbarung nach dem ersten Wahlgang lief, ist nicht modelliert.
* **VfGH WI-15/92, 10. 6. 1992** (`ECLI:AT:VFGH:1992:WI15.1992`), zur damaligen Fassung, die nur den Vertreter eines „behördlich veröffentlichten Wahlvorschlags“ nannte (`JFR_10079390_92W0I015_01`): »§21 Abs2 BundespräsidentenwahlG 1971
  ist dahin zu verstehen, daß der tatsächlichen Veröffentlichung die rechtlich gebotene Publizierung
  gleichgehalten werden muß.« Ebenso **VfGH WI-6/04, 8. 6. 2004** (`ECLI:AT:VFGH:2004:WI6.2004`): »§21
  Abs2 BundespräsidentenwahlG 1971 ist dahin zu verstehen, dass den dem Gesetz entsprechenden
  Wahlvorschlägen jene gleichzuhalten sind, die bei rechtskonformer Durchführung des Wahlverfahrens dem
  Gesetz entsprochen hätten.« Und **VfGH WI5/2016, 28. 6. 2016** (`ECLI:AT:VFGH:2016:WI5.2016`) (`JFR_20160628_16W_I00005_01`): »Keine
  Legitimation der Zweit- und Drittanfechtungswerber, die die Wahl im eigenen Namen bzw als politische
  Partei des Wahlwerbers anfechten, aber keine zustellungsbevollmächtigten Vertreter eines Wahlvorschlags
  sind«. Ebenso **VfGH WI14/2016, 9. 1. 2017** (`ECLI:AT:VFGH:2017:WI14.2016`), Rechtssatz: »Ausdrückliche
  und abschließende Regelung über die Anfechtungslegitimation in §21 Abs2 BPräsWG«, und **VfGH WI6/2022,
  14. 11. 2022** (`ECLI:AT:VFGH:2022:WI6.2022`), Volltext Punkt 3.1: »Die Legitimation zur Anfechtung der
  Wahl des Bundespräsidenten ist allein auf Grund dieser – gegenüber §67 Abs2 VfGG speziellen – Regelung (lex
  specialis) des §21 Abs2 BPräsWG zu beurteilen«; der Anfechtungswerber focht „im eigenen Namen“ an (Punkt
  3.2). Eingeschränkt durch **VfGH WI9/2022, 14. 11. 2022**
  (`ECLI:AT:VFGH:2022:WI9.2022`): »Die Anfechtungslegitimation des zustellungsbevollmächtigten Vertreters eines
  nicht veröffentlichten Wahlvorschlages betrifft lediglich die Überprüfung der Entscheidung, den
  Wahlvorschlag nicht zuzulassen und zu veröffentlichen.« (Rechtsprechungssatz `anfechtung_legitimation`).
* **VfGH WI6/2016, 1. 7. 2016** (`ECLI:AT:VFGH:2016:WI6.2016`, VfSlg 20071): Aufhebung des zweiten Wahlgangs 2016 „zur Gänze“; »Wahlen zu einem Staatsoberhaupt fallen von vornherein nicht unter Art3 des 1. ZPEMRK«. Die Prüfung, ob eine Rechtswidrigkeit auf das Ergebnis »von Einfluss sein konnte«, ist nicht modelliert. Zur
  Frist: „Daraus, dass es sich bei den in §21 Abs2 letzter Satz BPräsWG ausdrücklich für sinngemäß anwendbar
  erklärten §§68 Abs2, 69, 70 Abs1 und 4 VfGG um spezifische, die Anfechtung von Wahlen betreffende
  Verfahrensbestimmungen handelt, kann nicht geschlossen werden, dass die allgemeinen Bestimmungen betreffend
  das Verfahren vor dem VfGH nicht anwendbar wären. §21 Abs2 BPräsWG ist somit hinsichtlich des Zeitpunktes, in
  dem die einwöchige Anfechtungsfrist endet, hinreichend determiniert.“ Im Volltext (Erkenntnis W I 6/2016 auf
  vfgh.gv.at, Rz 128): „Gemäß § 35 Abs. 1 VfGG ist – soweit im VfGG nicht anderes bestimmt ist – auf das
  Verfahren vor dem Verfassungsgerichtshof die ZPO sinngemäß anzuwenden. In § 125 Abs. 2 ZPO ist ausdrücklich
  geregelt, dass eine nach Wochen bestimmte Frist mit Ablauf desjenigen Tages der letzten Woche endet, welcher
  durch seine Benennung dem Tag entspricht, an welchem die Frist begonnen hat“. Das trägt `anfechtungsfristEnde`;
  zum Postlauf und zu § 123 NRWO sagt die Entscheidung nichts (Spannung unten).

## Befunde

* Höchstens ein Wahlwerber kann die absolute Mehrheit haben, bei jeder Zahl von Wahlwerbern und jeder
  Stimmenverteilung, wenn jede gültige Stimme einem Wahlwerber gilt (Annahme: gültige Stimmen = Summe der
  Wahlwerbersummen, § 14 Abs 1 lit c und d) (`hoechstens_einer_gewaehlt`).
* Bei genau zwei Wahlwerbern, deren Stimmen zusammen alle gültigen Stimmen sind, gibt es einen zweiten Wahlgang
  nur bei Stimmengleichheit (`zwei_wahlwerber_mehrheit`); in der engeren Wahl ist Gleichstand der einzige Fall, in dem nach § 20 Abs 3
  wiederholt wird (`wiederholen_genau_bei_gleichstand`). Genau die Hälfte der Stimmen reicht nie
  (`haelfte_reicht_nie`).
* Der zweite Satz des § 17 („ja“ übersteigt „nein“) ist dieselbe Regel wie der erste Satz („mehr als die
  Hälfte“), wenn die gültigen Stimmen genau die Ja- und Nein-Stimmen sind (`abstimmung_wie_mehrheit`).
* Der zweite Wahlgang liegt immer auf einem Sonntag, 28 bis 34 Tage nach dem ersten
  (`zweiter_wahlgang_sonntag`, für jede Tageszahl); die Briefwahl dafür ist frühestens am neunten Tag
  möglich, also nach jeder rechtzeitigen Anordnung (spätestens am achten Tag), und es bleiben mindestens 19 Tage
  (`briefwahl_grenzen`, `briefwahl_nach_anordnung`); nach oben (Lesart) endet sie mit dem Tag des zweiten Wahlgangs
  (`briefwahl_obergrenze`).
* Die Anfechtungsfrist endet am gleichen Wochentag der folgenden Woche (§ 125 Abs 2 ZPO über § 35 Abs 1 VfGG,
  VfGH WI6/2016 Rz 128; WI11/2022 und WI12/2016 rechnen ebenso), und nach VfGH WI11/2022 zählt das Einlangen beim VfGH: Wer am letzten Tag zur Post gibt, ist zu spät,
  wenn die Anfechtung erst danach einlangt (`vfgh_wi11_2022`). Nach dem Wortlaut des § 35 Abs 2 VfGG, für sich
  gelesen, wäre dieselbe Anfechtung rechtzeitig (`vfgg_wortlaut_anders`, Spannung unten).
* Der Vertreter eines zu Unrecht nicht veröffentlichten Wahlvorschlags kann anfechten, aber nur die
  Nichtzulassung (`anfechtung_legitimation`, VfGH WI9/2022).

## Nicht modelliert

* Was folgt, wenn bei nur einem Wahlwerber die Nein-Stimmen überwiegen oder gleich viele sind; das Modell
  sagt nur „nicht gewählt“ (`Abstimmung.nichtGewaehlt`).
* Die Stimmenzählung und die Ungültigkeit einzelner Stimmzettel (§§ 13, 14) stehen in `BPraesWG/Stimmzettel.lean`,
  die Einsprüche (§ 16) und die Kundmachung (§ 22) in `BPraesWG/Verfahren.lean`; die Briefwahl im Einzelnen
  (§ 10 Abs 3, 5 bis 8; Einlangen, Weiterleitung aus dem Ausland und die zeitliche Nichtigkeit nach Abs 5 Z 5
  und 6 stehen in `BPraesWG/Briefwahl.lean`).
* Der Losentscheid selbst (§ 18 Satz 2): Das Modell sagt nur, für wen das Los entscheidet.
* Ob eine Rechtswidrigkeit auf das Ergebnis von Einfluss sein konnte (VfGH WI6/2016), ist eine Wertung und
  nicht modelliert; ebenso, ob eine Anfechtung hinreichend begründet ist (§ 21 Abs 2 Satz 2).
* Die Fristen getrennt nach Wahlgängen (WI12/2016: Frist für den ersten Wahlgang ab dessen Verlautbarung).
* Die Stimmabgabe (§ 10a) und die Wahlkuverts (§ 10b) stehen in `BPraesWG/Stimmabgabe.lean`. Der Ausschluss des Widerspruchs- und des Einschränkungsrechts nach der DSGVO (§ 25a), das
  Verbot, mit der Wahl eine andere Wahl oder eine Volksabstimmung zu verbinden (§ 26), § 26b (Überschrift:
  Sonderbestimmungen für die Verschiebung der Wiederholung des zweiten Wahlganges 2016; Abs 7 und 8 regeln die
  gleichzeitige Durchführung mit anderen Wahlen) und die Vollziehung (§ 27). § 23 ist mit Ablauf des 30. Juni
  2007 außer Kraft getreten (§ 28 Abs 4: „§ 23 tritt mit Ablauf des 30. Juni 2007 außer Kraft.“). § 28 regelt
  das Inkrafttreten der Novellen; nach Abs 16 traten die Änderungen durch BGBl. I Nr. 7/2023, unter anderem in
  §§ 7, 9, 10, 11, 14 und 19, mit 1. Jänner 2024 in Kraft. Eine Übergangsregel, nach der für eine künftige Wahl
  eine ältere Fassung gilt, enthält § 28 nicht.

## Spannungen

### Postlauf bei der Anfechtung der Bundespräsidentenwahl: WI11/2022 rechnet ihn nach § 123 Abs 2 NRWO ein, § 35 Abs 2 VfGG rechnet ihn nicht ein
**Art:** Höchstgericht

**Wortlaut:** § 35 Abs 2 VfGG: „die Tage des Postlaufs werden in die Fristen nicht eingerechnet.“
(`NOR40166292`). § 123 Abs 2 NRWO: „Die Tage des Postlaufes werden in die Frist eingerechnet.“
(`NOR40137000`), anzuwenden nach § 24 Abs 1 BPräsWG (`NOR40042613`). § 21 Abs 2 letzter Satz BPräsWG
(`NOR40116323`) erklärt für das Verfahren „die Bestimmungen der §§ 68 Abs. 2, 69, 70 Abs. 1 und 4 des
Verfassungsgerichtshofgesetzes 1953“ für sinngemäß anwendbar, § 35 VfGG nennt er nicht.

**Rechtsprechung:** VfGH WI11/2022, 14. 11. 2022 (`ECLI:AT:VFGH:2022:WI11.2022`): „das BPräsWG verweist in
§24 Abs1 auf §123 NRWO. […] zudem sind die Tage des Postlaufes gemäß §123 Abs2 NRWO in die Frist
einzurechnen.“ Die am letzten Tag zur Post gegebene, am Freitag, 28.10.2022 eingelangte Anfechtung war
verspätet; § 35 VfGG erwähnt die Entscheidung auch im Volltext nicht (vfgh.gv.at, Rz 2 bis 6). Zum Verhältnis
zu den allgemeinen Bestimmungen des VfGG, nicht zum Postlauf, VfGH WI6/2016, 1. 7. 2016
(`ECLI:AT:VFGH:2016:WI6.2016`): Aus der Aufzählung in § 21 Abs 2 letzter Satz „kann nicht
geschlossen werden, dass die allgemeinen Bestimmungen betreffend das Verfahren vor dem VfGH nicht anwendbar
wären. §21 Abs2 BPräsWG ist somit hinsichtlich des Zeitpunktes, in dem die einwöchige Anfechtungsfrist endet,
hinreichend determiniert.“ Im Volltext (Rz 128) wendet WI6/2016 über § 35 Abs 1 VfGG § 125 Abs 2 ZPO auf das
Ende der Wochenfrist an; zum Postlauf, zu § 35 Abs 2 VfGG und zu § 123 NRWO sagt die Entscheidung nichts.

**Modell:** Das Modell folgt WI11/2022 (`anfechtungRechtzeitig` mit dem Tag des Einlangens). Der Unterschied
am Beispiel: `vfgg_wortlaut_anders` (Postaufgabe am 24. 10. 2022, Einlangen am 28. 10. 2022: nach der
Rechtsprechung verspätet, nach dem Wortlaut des § 35 Abs 2 VfGG rechtzeitig). Dass § 24 Abs 1 BPräsWG als
besondere Regel § 35 Abs 2 VfGG vorgeht, ist eine Lesart des Modells; WI11/2022 nennt § 35 VfGG nicht, und nach
WI6/2016 bleiben die allgemeinen Verfahrensbestimmungen des VfGG anwendbar.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 60 Abs 2 B-VG, §§ 1, 10, 11, 14, 17 bis 21, 24 BPräsWG, § 123 NRWO, § 35 VfGG, VfGH WI11/2022, WI9/2022, WI6/2016, WI12/2016, WI-6/04, WI5/2016, WI10/2022 | `hoechstens_einer_gewaehlt`, `wiederholen_genau_bei_gleichstand`, `abstimmung_wie_mehrheit`, `zweiter_wahlgang_sonntag`, `vfgh_wi11_2022`, `anfechtung_legitimation`

namespace AustrianLawLean.BPraesWG.Ergebnis

open Grundlagen

/-! ## Absolute Mehrheit (§ 17 Satz 1, Art 60 Abs 2 B-VG) -/

/-- § 17 Satz 1: „mehr als die Hälfte aller gültigen Stimmen“, ganzzahlig: `2 · stimmen > gültige`. -/
def mehrheit (stimmen gueltige : Nat) : Bool := gueltige < 2 * stimmen

/-- Grenze der absoluten Mehrheit: Bei 100 gültigen Stimmen reichen 50 nicht, 51 reichen; bei 101 gültigen
    Stimmen reichen 50 nicht, 51 reichen. -/
theorem mehrheit_grenze :
    mehrheit 50 100 = false ∧ mehrheit 51 100 = true ∧
    mehrheit 50 101 = false ∧ mehrheit 51 101 = true := by
  decide

/-- Genau die Hälfte reicht nie: Wer höchstens die Hälfte der gültigen Stimmen hat, hat keine Mehrheit (für
    alle Zahlen). -/
theorem haelfte_reicht_nie (stimmen gueltige : Nat) (h : 2 * stimmen ≤ gueltige) :
    mehrheit stimmen gueltige = false := by
  simp only [mehrheit, decide_eq_false_iff_not]
  omega

/-- Eine Zahl einer Liste ist höchstens die Summe der Liste. -/
theorem get_le_sum : ∀ (l : List Nat) (i : Nat) (hi : i < l.length), l[i] ≤ l.sum
  | [], _, hi => absurd hi (by simp)
  | a :: l, 0, _ => by simp [List.sum_cons]
  | a :: l, i + 1, hi => by
    have := get_le_sum l i (by simpa using hi)
    simp [List.sum_cons]
    omega

/-- Zwei verschiedene Einträge einer Liste zusammen sind höchstens die Summe der Liste. -/
theorem zwei_le_sum : ∀ (l : List Nat) (i j : Nat) (hi : i < l.length) (hj : j < l.length),
    i ≠ j → l[i] + l[j] ≤ l.sum
  | [], _, _, hi, _, _ => absurd hi (by simp)
  | a :: l, 0, 0, _, _, h => absurd rfl h
  | a :: l, 0, j + 1, _, hj, _ => by
    have := get_le_sum l j (by simpa using hj)
    simp [List.sum_cons]
    omega
  | a :: l, i + 1, 0, hi, _, _ => by
    have := get_le_sum l i (by simpa using hi)
    simp [List.sum_cons]
    omega
  | a :: l, i + 1, j + 1, hi, hj, h => by
    have := zwei_le_sum l i j (by simpa using hi) (by simpa using hj) (by omega)
    simp [List.sum_cons]
    omega

/-- Für jede Liste von Wahlwerbersummen (Annahme: jede gültige Stimme gilt einem Wahlwerber, die gültigen
    Stimmen sind also ihre Summe, § 14 Abs 1 lit c und d) hat
    höchstens ein Wahlwerber die absolute Mehrheit: Zwei verschiedene können sie nicht beide haben. -/
theorem hoechstens_einer_gewaehlt (l : List Nat) (i j : Nat) (hi : i < l.length) (hj : j < l.length)
    (hij : i ≠ j) (h1 : mehrheit l[i] l.sum = true) (h2 : mehrheit l[j] l.sum = true) : False := by
  have := zwei_le_sum l i j hi hj hij
  simp only [mehrheit, decide_eq_true_eq] at h1 h2
  omega

/-- § 17 Satz 1 und § 18 Satz 1: Der Gewählte im ersten Wahlgang, falls einer die Mehrheit hat (Stelle in der
    Liste der Wahlwerbersummen); `none` heißt: kein Wahlwerber hat sie, es folgt die engere Wahl. -/
def gewaehlt (l : List Nat) : Option Nat := l.findIdx? (fun s => mehrheit s l.sum)

/-- Beispiele: 51 von 100 Stimmen genügen, 50 von 100 nicht (zweiter Wahlgang). -/
theorem gewaehlt_beispiele :
    gewaehlt [51, 30, 19] = some 0 ∧ gewaehlt [50, 30, 20] = none ∧ gewaehlt [20, 30, 50] = none ∧
    gewaehlt [20, 59, 21] = some 1 := by
  decide

/-- § 17 Satz 1 BPräsWG (Schwelle bei ungerader und gerader Summe): Bei 101 gültigen Stimmen genügen 51
    (mehr als die Hälfte), 50 nicht; bei Gleichstand 50 zu 50 ist niemand gewählt. Die Schwelle selbst steht schon in
    `mehrheit_grenze`; dieser Satz zeigt sie an `gewaehlt` samt der Stelle in der Liste (der Gewählte steht an Stelle 0
    oder 1) und mit drei Wahlwerbern. -/
theorem gewaehlt_ungerade_grenze :
    gewaehlt [51, 50] = some 0 ∧ gewaehlt [50, 51] = some 1 ∧ gewaehlt [50, 50] = none ∧
    gewaehlt [51, 30, 20] = some 0 ∧ gewaehlt [50, 31, 20] = none := by
  decide

/-- Bei genau zwei Wahlwerbern mit verschieden vielen Stimmen hat immer einer die Mehrheit; bei Gleichstand
    keiner (für alle Stimmenzahlen). -/
theorem zwei_wahlwerber_mehrheit (a b : Nat) :
    (a ≠ b → mehrheit a (a + b) = true ∨ mehrheit b (a + b) = true) ∧
    (a = b → mehrheit a (a + b) = false ∧ mehrheit b (a + b) = false) := by
  constructor
  · intro h
    simp only [mehrheit, decide_eq_true_eq]
    omega
  · intro h
    subst h
    simp only [mehrheit, decide_eq_false_iff_not]
    omega

/-! ## Wer kommt in die engere Wahl? (§ 18) -/

/-- Platz eines Wahlwerbers nach dem ersten Wahlgang ohne absolute Mehrheit. -/
inductive Platz where
  /-- Der Wahlwerber ist sicher in der engeren Wahl. -/
  | sicher
  /-- Das Los entscheidet, ob er in die engere Wahl kommt (§ 18 Satz 2). -/
  | los
  /-- Er kommt nicht in die engere Wahl. -/
  | ausgeschieden
  deriving DecidableEq, Repr

/-- § 18: In die engere Wahl kommen die beiden mit den meisten Stimmen; bei gleicher Stimmenanzahl
    entscheidet das Los. Gezählt werden die anderen Wahlwerber mit mehr Stimmen (`mehr`) und die anderen mit
    gleich vielen (`gleich`): sicher, wenn beide zusammen höchstens einer sind; ausgeschieden, wenn mindestens
    zwei mehr haben; sonst entscheidet das Los. Lesart: Das Gesetz zählt nicht so, das Modell übersetzt die beiden Wahlwerber
    mit den meisten Stimmen (Art 60 Abs 2 B-VG, § 18 Satz 1) in diese Zählung. -/
def platz (l : List Nat) (i : Nat) (hi : i < l.length) : Platz :=
  let s := l[i]
  let mehr := l.countP (fun x => s < x)
  let gleich := l.countP (fun x => x == s) - 1
  if mehr + gleich ≤ 1 then .sicher
  else if 2 ≤ mehr then .ausgeschieden
  else .los

/-- Jeder Ausgang kommt vor: Bei 40, 30, 30 Prozent ist der Erste sicher und zwischen den beiden anderen
    entscheidet das Los; bei 40, 40, 20 sind die beiden Ersten sicher und der Dritte scheidet aus. -/
theorem platz_beispiele :
    platz [40, 30, 30] 0 (by decide) = .sicher ∧ platz [40, 30, 30] 1 (by decide) = .los ∧
    platz [40, 30, 30] 2 (by decide) = .los ∧
    platz [40, 40, 20] 0 (by decide) = .sicher ∧ platz [40, 40, 20] 1 (by decide) = .sicher ∧
    platz [40, 40, 20] 2 (by decide) = .ausgeschieden := by
  decide

/-- Grenze um eine Stimme: Bei 40, 31, 29 kommt der Zweite sicher in die engere Wahl, der Dritte nicht;
    bei 40, 30, 30 entscheidet das Los. -/
theorem platz_grenze :
    platz [40, 31, 29] 1 (by decide) = .sicher ∧ platz [40, 31, 29] 2 (by decide) = .ausgeschieden ∧
    platz [40, 30, 30] 1 (by decide) = .los ∧ platz [40, 30, 30] 2 (by decide) = .los := by
  decide

/-! ## Engere Wahl (§ 20) -/

/-- Ausgang der engeren Wahl zwischen dem ersten und dem zweiten Wahlwerber. -/
inductive Engere where
  /-- Der erste Wahlwerber ist gewählt. -/
  | ersterGewaehlt
  /-- Der zweite Wahlwerber ist gewählt. -/
  | zweiterGewaehlt
  /-- § 20 Abs 3: gleiche Stimmenanzahl, die engere Wahl ist zu wiederholen. -/
  | wiederholen
  deriving DecidableEq, Repr

/-- § 20 Abs 2 und 3 mit § 17 Satz 1: Gültig sind nur Stimmen für die beiden, gewählt ist, wer mehr als die
    Hälfte hat; sonst wird wiederholt. -/
def engereWahl (a b : Nat) : Engere :=
  if mehrheit a (a + b) then .ersterGewaehlt
  else if mehrheit b (a + b) then .zweiterGewaehlt
  else .wiederholen

/-- § 20 Abs 3 sagt „gleiche Stimmenanzahl“, § 17 verlangt „mehr als die Hälfte“: Beides fällt in der engeren
    Wahl zusammen. Wiederholt wird genau dann, wenn beide gleich viele Stimmen haben (für alle Zahlen). -/
theorem wiederholen_genau_bei_gleichstand (a b : Nat) : engereWahl a b = .wiederholen ↔ a = b := by
  unfold engereWahl mehrheit
  by_cases h1 : a + b < 2 * a
  · simp [h1]; omega
  · by_cases h2 : a + b < 2 * b
    · simp [h1, h2]; omega
    · simp [h1, h2]; omega

/-- Grenze in der engeren Wahl um eine Stimme: 1 000 000 zu 1 000 000 wird wiederholt, 1 000 001 zu
    1 000 000 ist entschieden, ebenso umgekehrt. -/
theorem engere_grenze :
    engereWahl 1000000 1000000 = .wiederholen ∧ engereWahl 1000001 1000000 = .ersterGewaehlt ∧
    engereWahl 1000000 1000001 = .zweiterGewaehlt := by
  decide

/-! ## Abstimmung bei nur einem Wahlwerber (§ 11 Abs 4, § 17 Satz 2) -/

/-- Ausgang der Abstimmung über einen einzigen Wahlwerber. -/
inductive Abstimmung where
  /-- Der Wahlwerber ist gewählt (§ 17 Satz 2). -/
  | gewaehlt
  /-- Der Wahlwerber ist nicht gewählt; was dann folgt, bildet das Modell nicht ab. -/
  | nichtGewaehlt
  deriving DecidableEq, Repr

/-- § 17 Satz 2: gewählt, wenn die gültigen Ja-Stimmen die gültigen Nein-Stimmen übersteigen. -/
def abstimmung (ja nein : Nat) : Abstimmung :=
  if nein < ja then .gewaehlt else .nichtGewaehlt

/-- Grenze: Gleichstand reicht nicht, eine Ja-Stimme mehr reicht. -/
theorem abstimmung_grenze :
    abstimmung 500 500 = .nichtGewaehlt ∧ abstimmung 501 500 = .gewaehlt := by
  decide

/-- Äquivalenz: § 17 Satz 2 („ja“ übersteigt „nein“) ist dieselbe Regel wie § 17 Satz 1 und Art 60 Abs 2
    B-VG („mehr als die Hälfte aller gültigen Stimmen“), wenn die gültigen Stimmen die Ja- und Nein-Stimmen
    sind (§ 14 Abs 2). -/
theorem abstimmung_wie_mehrheit (ja nein : Nat) :
    abstimmung ja nein = .gewaehlt ↔ mehrheit ja (ja + nein) = true := by
  unfold abstimmung mehrheit
  by_cases h : nein < ja
  · simp [h]; omega
  · simp [h]; omega

/-! ## Termine des zweiten Wahlgangs (§ 18, § 19 Abs 1, § 10 Abs 4) -/

/-- § 18 Satz 1: Tag des zweiten Wahlgangs als Tageszahl (`AVG.Fristen.tagNr`, Wochentag `(t + 5) % 7`,
    6 ist Sonntag). Erster Wahlgang an einem Sonntag: der vierte Sonntag danach (28 Tage). Sonst der fünfte
    Sonntag danach: bis zum nächsten Sonntag `6 - w` Tage, dann vier Wochen. -/
def zweiterWahlgang (erster : Nat) : Nat :=
  let w := AVG.Fristen.wtNr erster
  if w = 6 then erster + 28 else erster + (6 - w) + 28

/-- Für jeden Tag des ersten Wahlgangs liegt der zweite auf einem Sonntag, 28 bis 34 Tage später. -/
theorem zweiter_wahlgang_sonntag (t : Nat) :
    AVG.Fristen.wtNr (zweiterWahlgang t) = 6 ∧
    t + 28 ≤ zweiterWahlgang t ∧ zweiterWahlgang t ≤ t + 34 := by
  unfold zweiterWahlgang AVG.Fristen.wtNr
  dsimp only
  split
  · rename_i h
    refine ⟨?_, ?_, ?_⟩ <;> omega
  · rename_i h
    refine ⟨?_, ?_, ?_⟩ <;> omega

/-- Beispiele: Erster Wahlgang am Sonntag, 25. April 2027: zweiter am Sonntag, 23. Mai 2027 (vierter
    Sonntag). Erster Wahlgang am Montag, 26. Oktober 2026 (Nationalfeiertag, ein gesetzlicher Feiertag, § 1
    Abs 1): zweiter am Sonntag, 29. November 2026 (fünfter Sonntag, 34 Tage). -/
theorem zweiter_wahlgang_beispiele :
    zweiterWahlgang (AVG.Fristen.tagNr 2027 4 25) = AVG.Fristen.tagNr 2027 5 23 ∧
    zweiterWahlgang (AVG.Fristen.tagNr 2026 10 26) = AVG.Fristen.tagNr 2026 11 29 := by
  decide

/-- § 19 Abs 1: Die Anordnung der engeren Wahl ist rechtzeitig, wenn sie spätestens am achten Tag nach dem
    Wahltag des ersten Wahlgangs kundgemacht wird (Tageszahlen). -/
def anordnungRechtzeitig (erster anordnung : Nat) : Bool := anordnung ≤ erster + 8

/-- § 10 Abs 4: Die Briefwahl für den zweiten Wahlgang ist frühestens am neunten Tag nach dem Wahltag des
    ersten Wahlgangs möglich (und, Lesart, längstens bis zum Tag des zweiten Wahlgangs). `true` heißt nur: zeitlich
    nicht ausgeschlossen. § 10 Abs 4 nennt nur die Untergrenze (vgl. § 10 Abs 3 und Abs 5 Z 5 für das Einlangen
    spätestens am Wahltag); den Erhalt der Wahlkarte und die übrigen Voraussetzungen bildet das Modell nicht ab,
    die Obergrenze (Lesart) hält `briefwahl_obergrenze` fest. -/
def briefwahlZweiterWahlgangMoeglich (erster tag : Nat) : Bool :=
  erster + 9 ≤ tag && tag ≤ zweiterWahlgang erster

/-- Grenzen beidseitig: Anordnung am achten Tag rechtzeitig, am neunten nicht; Briefwahl am achten Tag noch
    nicht, am neunten schon (für jeden Tag des ersten Wahlgangs). -/
theorem briefwahl_grenzen (t : Nat) :
    anordnungRechtzeitig t (t + 8) = true ∧ anordnungRechtzeitig t (t + 9) = false ∧
    briefwahlZweiterWahlgangMoeglich t (t + 8) = false ∧
    briefwahlZweiterWahlgangMoeglich t (t + 9) = true := by
  have h := (zweiter_wahlgang_sonntag t).2.1
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [anordnungRechtzeitig, briefwahlZweiterWahlgangMoeglich] <;> omega

/-- Obergrenze der Briefwahl für den zweiten Wahlgang (Lesart; vgl. § 10 Abs 3 und Abs 5 Z 5 BPräsWG:
    Einlangen spätestens am Wahltag): am Tag des zweiten Wahlgangs zeitlich nicht ausgeschlossen, einen Tag
    danach nicht mehr (für jeden Tag des ersten Wahlgangs). Ausgewiesen: Der Satz entfaltet die Definition
    `briefwahlZweiterWahlgangMoeglich`, die die Obergrenze selbst setzt (Lesart), mit `zweiter_wahlgang_sonntag` (der Tag
    des zweiten Wahlgangs liegt nicht vor dem neunten Tag). Die Grundlage, das Einlangen der Wahlkarte spätestens am
    Wahltag um 17.00 Uhr (§ 10 Abs 3 und Abs 5 Z 5), bildet er nicht ab. -/
theorem briefwahl_obergrenze (t : Nat) :
    briefwahlZweiterWahlgangMoeglich t (zweiterWahlgang t) = true ∧
    briefwahlZweiterWahlgangMoeglich t (zweiterWahlgang t + 1) = false := by
  have h := (zweiter_wahlgang_sonntag t).2.1
  refine ⟨?_, ?_⟩ <;> simp [briefwahlZweiterWahlgangMoeglich] <;> omega

/-- Beispiel zu `briefwahl_obergrenze`: Erster Wahlgang am 25. April 2027, zweiter am 23. Mai 2027; am 23. Mai
    zeitlich nicht ausgeschlossen, am 24. Mai nicht mehr. -/
example :
    briefwahlZweiterWahlgangMoeglich (AVG.Fristen.tagNr 2027 4 25) (AVG.Fristen.tagNr 2027 5 23) = true ∧
    briefwahlZweiterWahlgangMoeglich (AVG.Fristen.tagNr 2027 4 25) (AVG.Fristen.tagNr 2027 5 24) = false := by
  decide

/-- § 19 Abs 1 und § 10 Abs 4 zusammen: Jede rechtzeitige Anordnung liegt vor jedem Tag, an dem die Briefwahl
    für den zweiten Wahlgang möglich ist; an keinem solchen Tag könnte die Anordnung noch rechtzeitig ergehen; bis
    zum zweiten Wahlgang bleiben ab dem ersten Tag der Briefwahl mindestens 19 Tage (für jeden Tag des ersten
    Wahlgangs). Folgt aus den Tageszahlen 8 und 9 und `zweiter_wahlgang_sonntag`. -/
theorem briefwahl_nach_anordnung (t tag : Nat) (h : briefwahlZweiterWahlgangMoeglich t tag = true) :
    (∀ anordnung, anordnungRechtzeitig t anordnung = true → anordnung < tag) ∧
    anordnungRechtzeitig t tag = false ∧ t + 9 + 19 ≤ zweiterWahlgang t := by
  have h2 := (zweiter_wahlgang_sonntag t).2.1
  simp only [briefwahlZweiterWahlgangMoeglich, Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨?_, ?_, by omega⟩
  · intro a ha
    simp only [anordnungRechtzeitig, decide_eq_true_eq] at ha
    omega
  · simp only [anordnungRechtzeitig, decide_eq_false_iff_not]
    omega

/-! ## Anfechtung (§ 21 Abs 2) -/

/-- § 21 Abs 2: Ende der Anfechtungsfrist „innerhalb einer Woche vom Tag der Verlautbarung“: der gleiche
    Wochentag der folgenden Woche (Tageszahl), nach § 125 Abs 2 ZPO über § 35 Abs 1 VfGG (VfGH WI6/2016, Rz 128);
    § 123 Abs 1 NRWO (über § 24 Abs 1 BPräsWG): keine Verschiebung durch Wochenende oder Feiertag (VfGH
    WI11/2022: „keinen Einfluss auf den Lauf sowie den Ablauf von Fristen“). WI11/2022 und WI12/2016 rechnen
    ebenso. -/
def anfechtungsfristEnde (verlautbarung : Nat) : Nat := verlautbarung + 7

/-- § 123 Abs 2 NRWO mit § 24 Abs 1 BPräsWG und VfGH WI11/2022: Die Tage des Postlaufs zählen mit, rechtzeitig
    ist eine Anfechtung, die spätestens am letzten Tag der Frist beim VfGH einlangt. -/
def anfechtungRechtzeitig (verlautbarung einlangen : Nat) : Bool :=
  einlangen ≤ anfechtungsfristEnde verlautbarung

/-- Der Wortlaut des § 35 Abs 2 VfGG für sich genommen („die Tage des Postlaufs werden in die Fristen nicht
    eingerechnet“), Lesart des Modells: Es zählt die Übergabe an die Post. Nur zum Vergleich (Spannung im Kopf);
    das Modell folgt `anfechtungRechtzeitig`. -/
def rechtzeitigNachVfGGWortlaut (verlautbarung postaufgabe : Nat) : Bool :=
  postaufgabe ≤ anfechtungsfristEnde verlautbarung

/-- **Rechtsprechungssatz** (VfGH WI11/2022, `ECLI:AT:VFGH:2022:WI11.2022`): Verlautbarung am Montag,
    17. Oktober 2022, Ende der Frist am Montag, 24. Oktober 2022; die am 24. Oktober zur Post gegebene, am
    28. Oktober 2022 eingelangte Anfechtung ist verspätet. Die Regel der Entscheidung (Postlauf eingerechnet,
    es zählt das Einlangen) steckt in `anfechtungRechtzeitig`; der Satz rechnet den entschiedenen Fall nach.
    Anwendung (nicht in der Entscheidung): die Grenze, Einlangen am 24. Oktober rechtzeitig, am 25. Oktober
    nicht. -/
theorem vfgh_wi11_2022 :
    anfechtungsfristEnde (AVG.Fristen.tagNr 2022 10 17) = AVG.Fristen.tagNr 2022 10 24 ∧
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2022 10 17) (AVG.Fristen.tagNr 2022 10 28) = false ∧
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2022 10 17) (AVG.Fristen.tagNr 2022 10 24) = true ∧
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2022 10 17) (AVG.Fristen.tagNr 2022 10 25) = false := by
  decide

/-- Spannung: Im Fall WI11/2022 (Postaufgabe am 24. Oktober, Einlangen am 28. Oktober 2022) wäre die
    Anfechtung nach dem Wortlaut des § 35 Abs 2 VfGG rechtzeitig, nach der Rechtsprechung ist sie verspätet. -/
theorem vfgg_wortlaut_anders :
    rechtzeitigNachVfGGWortlaut (AVG.Fristen.tagNr 2022 10 17) (AVG.Fristen.tagNr 2022 10 24) = true ∧
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2022 10 17) (AVG.Fristen.tagNr 2022 10 28) = false := by
  decide

/-- Anwendung auf VfGH WI12/2016 (`ECLI:AT:VFGH:2016:WI12.2016`): Verlautbarung am 1. Juni 2016, Ende der
    Frist am 8. Juni 2016, wie im Rechtssatz; die am 2. Juli 2016 zur Post gegebene Anfechtung langte
    frühestens an diesem Tag ein und ist verspätet, an welchem Tag ab dem 2. Juli sie auch einlangte. -/
theorem vfgh_wi12_2016 :
    anfechtungsfristEnde (AVG.Fristen.tagNr 2016 6 1) = AVG.Fristen.tagNr 2016 6 8 ∧
    ∀ einlangen, AVG.Fristen.tagNr 2016 7 2 ≤ einlangen →
      anfechtungRechtzeitig (AVG.Fristen.tagNr 2016 6 1) einlangen = false := by
  refine ⟨by decide, ?_⟩
  intro e h
  have h1 : AVG.Fristen.tagNr 2016 6 1 + 7 < AVG.Fristen.tagNr 2016 7 2 := by decide
  unfold anfechtungRechtzeitig anfechtungsfristEnde
  exact decide_eq_false (Nat.not_le.mpr (Nat.lt_of_lt_of_le h1 h))

/-- Wer die Wahl anfechten will (§ 21 Abs 2). -/
inductive Anfechtender where
  /-- Zustellungsbevollmächtigter Vertreter eines veröffentlichten Wahlvorschlags. -/
  | vertreterVeroeffentlicht
  /-- Vertreter eines Vorschlags, der dem Gesetz entsprach, aber nicht veröffentlicht wurde. -/
  | vertreterZuUnrechtNichtVeroeffentlicht
  /-- Vertreter eines Vorschlags, der zu Recht nicht veröffentlicht wurde (etwa ohne Kostenbeitrag). -/
  | vertreterZuRechtNichtVeroeffentlicht
  /-- Der Wahlwerber im eigenen Namen. -/
  | wahlwerberSelbst
  /-- Die politische Partei des Wahlwerbers. -/
  | partei
  /-- Jemand anderer, etwa ein Wähler. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Umfang der Anfechtungsbefugnis. -/
inductive Legitimation where
  /-- Anfechtung wegen jeder behaupteten Rechtswidrigkeit des Wahlverfahrens (§ 21 Abs 2 Satz 1). -/
  | voll
  /-- Nur die Überprüfung der Entscheidung, den Wahlvorschlag nicht zuzulassen und zu veröffentlichen
      (VfGH WI9/2022). -/
  | nurNichtzulassung
  /-- Keine Befugnis zur Anfechtung. -/
  | keine
  deriving DecidableEq, Repr

/-- § 21 Abs 2 Satz 1 in der Auslegung des VfGH: Anfechten kann nur der Vertreter eines Vorschlags, der
    veröffentlicht wurde oder bei rechtmäßigem Vorgehen dem Gesetz entsprochen hätte (WI-15/92, WI-6/04,
    WI9/2022); dieser nur wegen der Nichtzulassung (WI9/2022). Wahlwerber, Partei und andere nicht (WI5/2016:
    Wahlwerber und Partei; WI6/2022: Anfechtung im eigenen Namen; WI14/2016: „abschließende Regelung“).
    Lesart: Ein tatsächlich veröffentlichter Vorschlag zählt als dem Gesetz entsprechend (volle Legitimation), auch wenn
    die Veröffentlichung selbst gesetzwidrig gewesen wäre. WI-15/92 sagt das zur früheren Fassung („behördlich
    veröffentlicht“); zur geltenden Fassung („dem Gesetz entsprechenden Wahlvorschlages“) fand sich keine
    Entscheidung. -/
def legitimation : Anfechtender → Legitimation
  | .vertreterVeroeffentlicht => .voll
  | .vertreterZuUnrechtNichtVeroeffentlicht => .nurNichtzulassung
  | _ => .keine

/-- Die Rolle des Vertreters eines Vorschlags `v` (`Wahlvorschlag.entsprichtNachPruefung`; `behoben`:
    Verbesserung binnen drei Tagen; `veroeffentlicht`: was die Bundeswahlbehörde getan hat). -/
def rolleDesVertreters (v : Wahlvorschlag.Vorschlag) (behoben veroeffentlicht : Bool) : Anfechtender :=
  if veroeffentlicht then .vertreterVeroeffentlicht
  else if Wahlvorschlag.entsprichtNachPruefung v behoben then .vertreterZuUnrechtNichtVeroeffentlicht
  else .vertreterZuRechtNichtVeroeffentlicht

/-- **Rechtsprechungssatz** (VfGH WI-6/04, `ECLI:AT:VFGH:2004:WI6.2004`; WI5/2016,
    `ECLI:AT:VFGH:2016:WI5.2016`; WI9/2022, `ECLI:AT:VFGH:2022:WI9.2022`): Der Wahlwerber selbst und seine
    Partei können nicht anfechten; der Vertreter eines Vorschlags, der dem Gesetz entsprochen hätte, auch ohne
    Veröffentlichung, aber nur die Nichtzulassung, für jeden Vorschlag nie voll. Ohne Kostenbeitrag und ohne
    Veröffentlichung fehlt die Legitimation für jeden Vorschlag. So entschieden: Leitsatz WI-15/92
    („Zurückweisung einer Anfechtung der Bundespräsidentenwahl 1992 mangels Legitimation; Wahlvorschlag mangels
    Barerlag eines Beitrags zu den Kosten des Wahlverfahrens von der Wahlbehörde zu Recht nicht veröffentlicht“),
    Leitsatz WI-9/98 („Zurückweisung einer Anfechtung der Bundespräsidentenwahl mangels Legitimation; Wertung
    des Wahlvorschlags als nicht eingebracht mangels Erlegung des Wahlkostenbeitrags“), WI5/2016 (Zurückweisung
    der Vertreterin „mangels Legitimation“) und WI10/2022 (Volltext Rz 13 und 14: Nichtveröffentlichung ohne
    Kostenbeitrag rechtmäßig, Zurückweisung „mangels Legitimation“). Weiter ausgewertet: die anderen
    Anfechtenden und der veröffentlichte Vorschlag. -/
theorem anfechtung_legitimation :
    legitimation .wahlwerberSelbst = .keine ∧ legitimation .partei = .keine ∧
    legitimation .sonstige = .keine ∧ legitimation .vertreterVeroeffentlicht = .voll ∧
    (∀ (v : Wahlvorschlag.Vorschlag) (behoben : Bool),
      legitimation (rolleDesVertreters v behoben true) = .voll) ∧
    legitimation (rolleDesVertreters Wahlvorschlag.musterVorschlag false false) = .nurNichtzulassung ∧
    (∀ (v : Wahlvorschlag.Vorschlag) (behoben : Bool),
      legitimation (rolleDesVertreters v behoben false) ≠ .voll) ∧
    (∀ (v : Wahlvorschlag.Vorschlag) (behoben : Bool), v.kostenbeitragErlegt = false →
      legitimation (rolleDesVertreters v behoben false) = .keine) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, by decide, ?_, ?_⟩
  · intro v behoben
    simp [rolleDesVertreters, legitimation]
  · intro v behoben
    unfold rolleDesVertreters
    cases Wahlvorschlag.entsprichtNachPruefung v behoben <;> simp [legitimation]
  · intro v behoben h
    have := (Wahlvorschlag.kostenbeitrag_nicht_verbesserungsfaehig v behoben h).2
    simp [rolleDesVertreters, this, legitimation]

end AustrianLawLean.BPraesWG.Ergebnis
