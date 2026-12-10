import AustrianLawLean.BFAVG.Privatleben
import AustrianLawLean.FPG.Aufenthalt
import AustrianLawLean.AVG.Fristen

/-!
# Rückkehrentscheidung gegen Drittstaatsangehörige (§ 52, § 59 Abs 3, § 60 Abs 3 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 52 (`NOR40278242`), § 59 (`NOR40278248`), § 60 (`NOR40278249`). Eine Abfrage mit
`--datum 2030-01-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltenden Fassungen stammen aus dem Asyl- und Migrationspakt-Anpassungsgesetz
(BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate (gekürzt):
* **§ 52 Abs 1 FPG:** „Gegen einen Drittstaatsangehörigen hat das Bundesamt mit Bescheid eine Rückkehrentscheidung zu erlassen, wenn er sich 1. nicht rechtmäßig im Bundesgebiet aufhält oder 2. nicht rechtmäßig im Bundesgebiet
  aufgehalten hat und das Rückkehrentscheidungsverfahren binnen sechs Wochen ab Ausreise eingeleitet wurde.“
* **§ 52 Abs 2 FPG:** „Gegen einen Drittstaatsangehörigen hat das Bundesamt – über die in Art. 37 der Verfahrensverordnung genannten Fälle hinaus und unbeschadet des § 59 Abs. 3 – mit Bescheid eine Rückkehrentscheidung zu erlassen, wenn
  1. ihm die Flüchtlingseigenschaft entzogen wird, ohne dass es zur Zuerkennung des Status subsidiären Schutzes kommt oder 2. ihm der Status subsidiären Schutzes entzogen wird und ihm kein Aufenthaltsrecht nach anderen Bundesgesetzen zukommt. Dies gilt nicht für begünstigte Drittstaatsangehörige.“
* **§ 52 Abs 3 FPG:** „Gegen einen Drittstaatsangehörigen hat das Bundesamt mit Bescheid eine Rückkehrentscheidung zu erlassen, wenn dessen Antrag auf Erteilung oder Verlängerung eines Aufenthaltstitels gemäß dem 7. Hauptstück des AsylG 2005 zurück- oder abgewiesen wird.“
* **§ 52 Abs 4 FPG** (Einleitung, Z 1, 1a, 4 und 5 gekürzt): „Gegen einen Drittstaatsangehörigen, der zum rechtmäßigen Aufenthalt im Bundesgebiet berechtigt ist, hat das Bundesamt mit Bescheid eine Rückkehrentscheidung zu erlassen, wenn 1. nachträglich ein Versagungsgrund
  gemäß § 60 AsylG 2005, ausgenommen Abs. 2 Z 3, oder § 11 Abs. 1 und 2 NAG, ausgenommen Abs. 2 Z 4, oder Art. 17 der Statusverordnung eintritt oder bekannt wird, der der Erteilung des zuletzt erteilten Aufenthaltstitels entgegengestanden wäre, 1a. […] 4. der Erteilung eines weiteren Aufenthaltstitels
  ein Versagungsgrund (§ 11 Abs. 1 und 2 NAG) entgegensteht oder 5. das Modul 1 der Integrationsvereinbarung gemäß § 9 Integrationsgesetz (IntG), BGBl. I Nr. 68/2017, aus Gründen, die ausschließlich vom Drittstaatsangehörigen zu vertreten sind, nicht rechtzeitig erfüllt wurde.“ Z 2 und 3 sind nach der Anmerkung des RIS durch BGBl. I Nr. 39/2026 aufgehoben.
* **§ 52 Abs 5 FPG:** „Gegen einen Drittstaatsangehörigen, der vor Verwirklichung des maßgeblichen Sachverhaltes auf Dauer rechtmäßig niedergelassen war und über einen Aufenthaltstitel „Daueraufenthalt – EU“ verfügt, hat das Bundesamt eine Rückkehrentscheidung zu erlassen,
  wenn die Voraussetzungen gemäß § 53 Abs. 3 die Annahme rechtfertigen, dass dessen weiterer Aufenthalt eine gegenwärtige, hinreichend schwere Gefahr für die öffentliche Ordnung oder Sicherheit darstellen würde.“
* **§ 52 Abs 6 FPG:** „Ist ein nicht rechtmäßig im Bundesgebiet aufhältiger Drittstaatsangehöriger im Besitz eines Aufenthaltstitels oder einer sonstigen Aufenthaltsberechtigung eines anderen Mitgliedstaates, hat er sich unverzüglich in das Hoheitsgebiet dieses Staates zu begeben. […] Kommt er seiner Ausreiseverpflichtung nicht nach oder ist seine
  sofortige Ausreise aus dem Bundesgebiet aus Gründen der öffentlichen Ordnung oder Sicherheit erforderlich, etwa weil er einen die Erlassung eines Einreiseverbotes rechtfertigenden Sachverhalt verwirklicht, so ist eine Rückkehrentscheidung gemäß Abs. 1 zu erlassen.“
* **§ 52 Abs 7 FPG:** „Von der Erlassung einer Rückkehrentscheidung gemäß Abs. 1 ist abzusehen, wenn ein Fall des § 45 Abs. 1 vorliegt und ein Rückübernahmeabkommen mit jenem Mitgliedstaat besteht, in den der Drittstaatsangehörige zurückgeschoben werden soll.“
* **§ 59 Abs 3 FPG:** „Verwirklicht ein Drittstaatsangehöriger, gegen den bereits eine aufrechte rechtskräftige Rückkehrentscheidung besteht, erneut einen Sachverhalt gemäß § 52, so ist eine neuerliche Rückkehrentscheidung nicht zu erlassen. Dies gilt unabhängig davon, ob die bestehende Rückkehrentscheidung mit einem Einreiseverbot verbunden ist oder nicht.“
* **§ 60 Abs 3 FPG:** „Die Rückkehrentscheidung wird gegenstandslos, wenn einem Drittstaatsangehörigen 1. internationaler Schutz zuerkannt wird; 2. ein Aufenthaltstitel gemäß dem 7. Hauptstück des AsylG 2005 erteilt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §52" --gericht Vwgh --text` und `ris.py judikatur "FPG 2005 §31" --gericht Vwgh --text` (je die ersten zehn Rechtssätze).
* **VwGH Ra 2025/17/0070 (ECLI:AT:VWGH:2026:RA2025170070.L01, Stammrechtssatz):** „Die Rechtmäßigkeit ihres Aufenthalts (vgl. auch § 31 Abs. 1 Z 4 FrPolG 2005) bewirkte aber - über die Fälle des § 60 Abs. 3 FrPolG 2005 hinaus - die Gegenstandslosigkeit der bekämpften Rückkehrentscheidung sowie der damit im
  Zusammenhang stehenden Aussprüche.“ Der Rechtssatz betrifft die Rechtslage vor dem 12. Juni 2026 (Zulassung zum Asylverfahren nach § 13 AsylG 2005, den es im geltenden AsylG nicht mehr gibt); das Modell übernimmt ihn nicht (siehe Spannungen).
* **VwGH Ra 2026/20/0426 (ECLI:AT:VWGH:2026:RA2026200426.L01):** Zur Interessenabwägung siehe `BFAVG.Privatleben`: „[…] hat eine Rückkehrentscheidung zu unterbleiben; zugleich ist in einem solchen Fall auszusprechen, ob die Erlassung einer Rückkehrentscheidung nur vorübergehend oder auf Dauer unzulässig ist.“

## Modellannahmen (Lesart)

* **Die Grundtatbestände sind Parameter, das Zusammenwirken ist Funktion.** `Sachverhalt` fasst die Voraussetzungen der Abs 1 bis 5 als Wahrheitswerte; was „nachträglich ein Versagungsgrund … eintritt“ (Abs 4 Z 1) ist, entscheidet das Aufrufende. Das Modell rechnet nur, ob „hat … zu erlassen“ im Zusammenspiel mit den Hindernissen (Abs 6, Abs 7, § 59 Abs 3, § 9 BFA-VG) zu einem
  Bescheid führt (`ergebnis`).
* **Reihenfolge der Hindernisse.** Jedes Hindernis für sich lässt die Erlassung unterbleiben; welches das Modell nennt, wenn mehrere vorliegen, ist die Reihenfolge in `ergebnis` (§ 59 Abs 3, Abs 7, Abs 6, § 9 Abs 5 und 6 BFA-VG, § 9 Abs 1 und 3 BFA-VG). `erlassen_gdw` zeigt, dass die Reihenfolge am Ausgang „erlassen oder nicht“ nichts ändert.
* **Abs 6 und Abs 7 beziehen sich auf Abs 1.** Beide Bestimmungen sprechen von der Rückkehrentscheidung „gemäß Abs. 1“; das Modell wendet sie deshalb nur an, wenn Abs 1 der einzige erfüllte Tatbestand ist (`nurAbs1`).
* **§ 9 Abs 5 und 6 BFA-VG beziehen sich auf § 52 Abs 4.** Das Modell wendet sie an, wenn Abs 4 der einzige erfüllte Tatbestand ist (`nurAbs4`); bei anderen Tatbeständen schützt nur die Abwägung nach § 9 Abs 1 und 3 BFA-VG.
* **Sechs Wochen (Abs 1 Z 2).** „Binnen sechs Wochen ab Ausreise“ rechnet das Modell als höchstens 42 Tage nach dem Ausreisetag (`sechsWochenEnde`, Tag der Ausreise nicht mitgezählt); eine Verschiebung nach § 33 Abs 2 AVG nimmt es nicht vor, weil es sich um eine Frist für das Handeln der Behörde, nicht für eine Partei handelt (Lesart).
* **Gegenstandslosigkeit** (§ 60 Abs 3): Zuerkennung internationalen Schutzes oder Erteilung eines Titels nach dem 7. Hauptstück des AsylG, nur diese zwei Fälle. Ein Aufenthaltsrecht als Antragsteller macht die Rückkehrentscheidung nach dem geltenden Wortlaut nicht gegenstandslos, sondern schiebt ihre Durchsetzbarkeit auf (§ 59 Abs 4 FPG; § 12 Abs 1 AsylG geht von einer „aufrechten und rechtskräftigen aufenthaltsbeendenden Maßnahme“ aus, die neben dem Recht auf Verbleib besteht und deren Bestand dessen Aufhebung ermöglicht), siehe `FPG.Ausreisefrist.beginn`.

## Befunde

* **Eine Rückkehrentscheidung ergeht nur, wenn ein Tatbestand vorliegt und kein Hindernis (`erlassen_gdw`)**, und dann ist sie nach § 9 BFA-VG zulässig (`erlassen_ist_zulaessig`).
* **Auch bei neuem Sachverhalt keine zweite Rückkehrentscheidung (`bestehende_verhindert_neue`):** Besteht eine aufrechte rechtskräftige Rückkehrentscheidung, unterbleibt die neuerliche, mit oder ohne Einreiseverbot (§ 59 Abs 3).
* **Unzulässigkeit nach § 9 BFA-VG ist immer ein Hindernis (`unzulaessig_verhindert`),** vorübergehend oder auf Dauer; sie unterscheiden sich in der Folge (Duldung oder Titel), nicht im Ergebnis `unterbleibt`.
* **Wer einen Titel eines anderen Mitgliedstaats hat, wird nicht sofort ausgewiesen (`titel_anderer_ms_zuerst_ausreise`):** Erst wenn die Ausreiseverpflichtung verletzt ist oder die sofortige Ausreise erforderlich ist, ergeht die Rückkehrentscheidung (§ 52 Abs 6).
* **Gegenstandslos wird sie mit Schutz oder Titel (`gegenstandslos_bei_schutz`), nicht schon mit einem Aufenthaltsrecht als Antragsteller (`antragsteller_nicht_gegenstandslos`);** dort ruht nur die Durchsetzbarkeit (§ 59 Abs 4 FPG).

## Spannungen

### Rechtssatz zur Gegenstandslosigkeit bei Zulassung zum Asylverfahren stammt aus der Fassung vor dem 12. Juni 2026
**Art:** Novelle

**Wortlaut:** § 59 Abs 4 FPG: „Die Durchsetzbarkeit einer gegen einen Antragsteller (Art. 3 Z 13 der Verfahrensverordnung) bestehenden, aufrechten und rechtskräftigen Rückkehrentscheidung ist aufgeschoben, solange diesem das Recht auf Verbleib (Art. 10 und 68 der Verfahrensverordnung sowie § 12 AsylG 2005) zukommt.“ (`NOR40278248`); § 60 Abs 3 FPG nennt nur Schutz und Titel nach dem 7. Hauptstück (`NOR40278249`).

**Rechtsprechung:** VwGH Ra 2025/17/0070, 10. März 2026 (ECLI:AT:VWGH:2026:RA2025170070.L01, Stammrechtssatz): „Die Rechtmäßigkeit ihres Aufenthalts (vgl. auch § 31 Abs. 1 Z 4 FrPolG 2005) bewirkte aber - über die Fälle des § 60 Abs. 3 FrPolG 2005 hinaus - die Gegenstandslosigkeit der bekämpften Rückkehrentscheidung sowie der damit im Zusammenhang stehenden Aussprüche.“ Der Rechtssatz knüpft an die Zulassung zum Asylverfahren nach § 13 Abs 1 AsylG 2005 an; diese Bestimmung kennt das geltende AsylG nicht mehr (`ris.py "Asylgesetz 2005" § 13`: nichts gefunden).

**Wortlaut (Gegenstück):** § 31 Abs 1 Z 4 FPG idF ab 12. Juni 2026: Fremde halten sich rechtmäßig im Bundesgebiet auf, „4. solange ihnen ein Aufenthaltsrecht nach dem AsylG 2005, der Status- oder der Verfahrensverordnung zukommt“ (`NOR40278231`). Die Vorfassung sagte nur „nach dem AsylG 2005“. Der Anknüpfungspunkt des VwGH-Gedankens („Rechtmäßigkeit des Aufenthalts“) besteht also fort.

**Materialien:** ErläutRV 444 BlgNR XXVIII. GP, S 93 f (`https://www.parlament.gv.at/dokument/XXVIII/I/444/fname_1746969.pdf`), zu § 59 Abs 4 FPG (Abs 6 des Entwurfs): „Der vorgeschlagene Abs. 4 (neu) ist die Parallelbestimmung zu § 52 Abs. 8 und regelt, wie sich die nachträgliche Stellung, eines Antrags auf internationalen Schutz auf die Durchsetzbarkeit einer gegen den Antragsteller bereits bestehenden (aufrechten und rechtskräftigen) Rückkehrentscheidung auswirkt. In solchen Fällen braucht im Asylverfahren über die Rückkehrentscheidung – wie sich aus Art. 37 zweiter Satz der Verfahrensverordnung und dem vorgeschlagenen Abs. 5 ergibt – grundsätzlich nicht erneut abgesprochen zu werden.“ Zu § 60 Abs 3 nennen die Materialien nur die Erweiterung der Z 1 auf subsidiär Schutzberechtigte und den Verweis in Z 2 auf das 7. Hauptstück; zum Antragsteller sagen sie dort nichts. Zu § 59 Abs 3 vermerken sie, der VwGH gehe über den Wortlaut des § 60 Abs 3 Z 2 hinaus (Ra 2022/21/0093; Ra 2023/21/0148); wird eine Rückkehrentscheidung wegen geänderter Verhältnisse unwirksam, sei sie „auch nicht mehr aufrecht“ im Sinne des § 59 Abs 3.

**Modell:** Das Modell folgt dem geltenden Wortlaut und den Materialien: `gegenstandslos` kennt nur Schutz und Titel; für den Antragsteller mit Recht auf Verbleib ruht die Durchsetzbarkeit (`antragsteller_nicht_gegenstandslos`, `FPG.Ausreisefrist.beginn`). Issue #132, teilweise: Gesetzgeber (§ 59 Abs 4 mit „bestehenden, aufrechten“ Rückkehrentscheidung, Materialien) spricht für das Ruhen; eine bindende Entscheidung dazu fehlt. Ob der VwGH den Rechtssatz auf die neue Rechtslage überträgt (etwa gestützt auf § 31 Abs 1 Z 4 FPG), ist offen; gesucht wurde im RIS (VwGH, bis 9. Dezember 2026) nach den Normen FPG § 59, § 60, AsylG § 12 und nach Schlagworten wie „Recht auf Verbleib“, „Gegenstandslosigkeit Rückkehrentscheidung“; eine Entscheidung zur Fassung ab 12. Juni 2026 über den Antragsteller wurde nicht gefunden. Die neueren Rechtssätze Ra 2024/17/0070 (19. 6. 2026) und Ra 2025/17/0075 (1. 10. 2026) betreffen den Erwerb eines unionsrechtlichen Aufenthaltsrechts (begünstigter Drittstaatsangehöriger), nicht das Recht auf Verbleib.

## Nicht modelliert

* Die Verfahrensverordnung (Art 37), der Inhalt der Versagungsgründe (§ 60 AsylG, § 11 NAG), die Gefahrenprognose nach § 53 Abs 3 (Parameter `daueraufenthaltGefahr`), die Begriffe „begünstigter Drittstaatsangehöriger“ und „Rückübernahmeabkommen“, Abs 8 (Durchsetzbarkeit, siehe `FPG.Ausreisefrist`), Abs 9 und 10 (Zulässigkeit der Abschiebung, siehe `FPG.Abschiebung`), § 52 Abs 11, § 59 Abs 1 und 4,
  der Mitteilungsweg der NAG-Behörde (Abs 4 Satz 2) und die Beschränkung des Prüfungsumfangs im Verlängerungsverfahren (Abs 4 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.Rueckkehr

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BFAVG.Privatleben

/-- Alle Voraussetzungen, die das Modell für die Rückkehrentscheidung kennt. -/
structure Sachverhalt where
  /-- Abs 1 Z 1: nicht rechtmäßiger Aufenthalt jetzt (siehe `FPG.Aufenthalt.nichtRechtmaessig`). -/
  nichtRechtmaessigJetzt : Bool
  /-- Abs 1 Z 2: Der Fremde hat sich nicht rechtmäßig aufgehalten und ist ausgereist. -/
  frueherNichtRechtmaessig : Bool
  /-- Abs 1 Z 2: der Ausreisetag. -/
  ausreise : Datum
  /-- Abs 1 Z 2: der Tag der Einleitung des Rückkehrentscheidungsverfahrens. -/
  einleitung : Datum
  /-- Abs 2 letzter Satz: begünstigter Drittstaatsangehöriger. -/
  beguenstigt : Bool
  /-- Abs 2 Z 1: Flüchtlingseigenschaft entzogen, ohne dass es zum subsidiären Schutz kommt. -/
  asylEntzogenOhneSubsidiaeren : Bool
  /-- Abs 2 Z 2: Status subsidiären Schutzes entzogen, und kein Aufenthaltsrecht nach anderen Bundesgesetzen. -/
  subsidiaerEntzogenOhneAnderesRecht : Bool
  /-- Abs 3: Antrag auf Erteilung oder Verlängerung eines Titels nach dem 7. Hauptstück des AsylG zurück- oder abgewiesen. -/
  asylGTitelAntragAbgewiesen : Bool
  /-- Abs 4: zum rechtmäßigen Aufenthalt berechtigt. -/
  rechtmaessigBerechtigt : Bool
  /-- Abs 4 Z 1: nachträglicher Versagungsgrund (§ 60 AsylG, § 11 NAG, Art 17 Statusverordnung). -/
  abs4Z1 : Bool
  /-- Abs 4 Z 1a: nachträglicher Versagungsgrund für den Einreisetitel oder Wegfall einer Voraussetzung nach § 31 Abs 1. -/
  abs4Z1a : Bool
  /-- Abs 4 Z 4: einem weiteren Aufenthaltstitel steht ein Versagungsgrund entgegen. -/
  abs4Z4 : Bool
  /-- Abs 4 Z 5: Modul 1 der Integrationsvereinbarung aus allein zu vertretenden Gründen nicht rechtzeitig erfüllt. -/
  abs4Z5 : Bool
  /-- Abs 5: Daueraufenthalt – EU und die Voraussetzungen des § 53 Abs 3 rechtfertigen die Annahme einer gegenwärtigen, hinreichend schweren Gefahr. -/
  daueraufenthaltGefahr : Bool
  /-- Abs 6: Der Fremde hat einen Aufenthaltstitel oder eine sonstige Aufenthaltsberechtigung eines anderen Mitgliedstaates. -/
  titelAndererMS : Bool
  /-- Abs 6 Satz 3: Der Fremde kommt der Ausreiseverpflichtung nicht nach. -/
  ausreiseverpflichtungVerletzt : Bool
  /-- Abs 6 Satz 3: Die sofortige Ausreise ist aus Gründen der öffentlichen Ordnung oder Sicherheit erforderlich. -/
  sofortigeAusreiseErforderlich : Bool
  /-- Abs 7: ein Fall des § 45 Abs 1 und ein Rückübernahmeabkommen mit dem Staat, in den zurückgeschoben werden soll. -/
  rueckschiebungMoeglich : Bool
  /-- § 59 Abs 3: Gegen den Fremden besteht bereits eine aufrechte rechtskräftige Rückkehrentscheidung. -/
  bestehendeRKE : Bool
  /-- § 9 Abs 5 und 6 BFA-VG: Dauer der Niederlassung und Rest. -/
  niedergelassen : Niedergelassen
  /-- § 9 Abs 5 BFA-VG: Auf welchen Grund wird die Rückkehrentscheidung nach Abs 4 gestützt? -/
  grundAbs4 : Grund
  /-- § 9 Abs 1 bis 3 BFA-VG: die Abwägung. -/
  abwaegung : Abwaegung

/-- Ein Sachverhalt, in dem nichts zutrifft. -/
def Sachverhalt.leer : Sachverhalt where
  nichtRechtmaessigJetzt := false
  frueherNichtRechtmaessig := false
  ausreise := ⟨2026, 1, 1⟩
  einleitung := ⟨2026, 1, 1⟩
  beguenstigt := false
  asylEntzogenOhneSubsidiaeren := false
  subsidiaerEntzogenOhneAnderesRecht := false
  asylGTitelAntragAbgewiesen := false
  rechtmaessigBerechtigt := false
  abs4Z1 := false
  abs4Z1a := false
  abs4Z4 := false
  abs4Z5 := false
  daueraufenthaltGefahr := false
  titelAndererMS := false
  ausreiseverpflichtungVerletzt := false
  sofortigeAusreiseErforderlich := false
  rueckschiebungMoeglich := false
  bestehendeRKE := false
  niedergelassen := ⟨0, false, false⟩
  grundAbs4 := .andererGrund
  abwaegung := ⟨false, false, false, false⟩

/-- Der letzte Tag der Sechswochenfrist des Abs 1 Z 2 (Lesart: 42 Tage nach dem Ausreisetag). -/
def sechsWochenEnde (ausreise : Datum) : Tag := ausreise.toTag + 42

/-- Abs 1: nicht rechtmäßiger Aufenthalt, oder früher und das Verfahren ist binnen sechs Wochen ab Ausreise eingeleitet. -/
def abs1 (s : Sachverhalt) : Bool :=
  s.nichtRechtmaessigJetzt || (s.frueherNichtRechtmaessig && decide (s.einleitung.toTag ≤ sechsWochenEnde s.ausreise))

/-- Abs 2: Entzug der Flüchtlingseigenschaft oder des Status subsidiären Schutzes; nicht für begünstigte Drittstaatsangehörige. -/
def abs2 (s : Sachverhalt) : Bool := !s.beguenstigt && (s.asylEntzogenOhneSubsidiaeren || s.subsidiaerEntzogenOhneAnderesRecht)

/-- Abs 3. -/
def abs3 (s : Sachverhalt) : Bool := s.asylGTitelAntragAbgewiesen

/-- Abs 4: zum rechtmäßigen Aufenthalt berechtigt und einer der Fälle Z 1, 1a, 4, 5. -/
def abs4 (s : Sachverhalt) : Bool := s.rechtmaessigBerechtigt && (s.abs4Z1 || s.abs4Z1a || s.abs4Z4 || s.abs4Z5)

/-- Abs 5. -/
def abs5 (s : Sachverhalt) : Bool := s.daueraufenthaltGefahr

/-- Irgendein Tatbestand der Abs 1 bis 5. -/
def grundVorhanden (s : Sachverhalt) : Bool := abs1 s || abs2 s || abs3 s || abs4 s || abs5 s

/-- Abs 1 ist der einzige erfüllte Tatbestand. -/
def nurAbs1 (s : Sachverhalt) : Bool := abs1 s && !abs2 s && !abs3 s && !abs4 s && !abs5 s

/-- Abs 4 ist der einzige erfüllte Tatbestand. -/
def nurAbs4 (s : Sachverhalt) : Bool := abs4 s && !abs1 s && !abs2 s && !abs3 s && !abs5 s

/-- Warum eine Rückkehrentscheidung unterbleibt. -/
inductive Unterbleiben where
  /-- Kein Tatbestand der Abs 1 bis 5. -/
  | keinGrund
  /-- § 59 Abs 3: besteht schon. -/
  | bestehendeRKE
  /-- Abs 7: Zurückschiebung in einen Mitgliedstaat. -/
  | rueckschiebung
  /-- Abs 6: Aufenthaltstitel eines anderen Mitgliedstaates; zuerst Ausreise dorthin. -/
  | ausreiseInAndererMS
  /-- § 9 Abs 5 BFA-VG: fünf bis acht Jahre niedergelassen, nur Mangel an Mitteln, Versicherung oder Unterkunft. -/
  | sperreNachNeun5
  /-- § 9 Abs 6 BFA-VG: acht Jahre niedergelassen, ohne Voraussetzungen des § 53 Abs 3. -/
  | sperreNachNeun6
  /-- § 9 Abs 1 und 3 BFA-VG: vorübergehend unzulässig. -/
  | unzulaessigVorUebergehend
  /-- § 9 Abs 1 und 3 BFA-VG: auf Dauer unzulässig. -/
  | unzulaessigAufDauer
  deriving DecidableEq, Repr

/-- Der Ausgang: ein Bescheid oder ein Unterbleiben mit Grund (Rechtsfolge als Typ, nicht als Bool). -/
inductive Ergebnis where
  | erlassen
  | unterbleibt (grund : Unterbleiben)
  deriving DecidableEq, Repr

/-- Abs 1 bis 7, § 59 Abs 3 und § 9 BFA-VG zusammen. -/
def ergebnis (s : Sachverhalt) : Ergebnis :=
  if grundVorhanden s = false then .unterbleibt .keinGrund
  else if s.bestehendeRKE then .unterbleibt .bestehendeRKE
  else if nurAbs1 s && s.rueckschiebungMoeglich then .unterbleibt .rueckschiebung
  else if nurAbs1 s && s.titelAndererMS && !s.ausreiseverpflichtungVerletzt && !s.sofortigeAusreiseErforderlich then
    .unterbleibt .ausreiseInAndererMS
  else if nurAbs4 s && sperre s.niedergelassen s.grundAbs4 = .durchAbs5 then .unterbleibt .sperreNachNeun5
  else if nurAbs4 s && sperre s.niedergelassen s.grundAbs4 = .durchAbs6 then .unterbleibt .sperreNachNeun6
  else match ausspruch s.abwaegung with
    | .unzulaessigVorUebergehend => .unterbleibt .unzulaessigVorUebergehend
    | .unzulaessigAufDauer => .unterbleibt .unzulaessigAufDauer
    | .zulaessig => .erlassen
    | .keinEingriff => .erlassen

/-- Das Gesamtergebnis: ein Tatbestand und kein Hindernis. -/
def hindernis (s : Sachverhalt) : Bool :=
  s.bestehendeRKE
    || (nurAbs1 s && s.rueckschiebungMoeglich)
    || (nurAbs1 s && s.titelAndererMS && !s.ausreiseverpflichtungVerletzt && !s.sofortigeAusreiseErforderlich)
    || (nurAbs4 s && sperre s.niedergelassen s.grundAbs4 ≠ .keine)
    || decide (ausspruch s.abwaegung = .unzulaessigVorUebergehend ∨ ausspruch s.abwaegung = .unzulaessigAufDauer)

/-- Die Rückkehrentscheidung ist zu erlassen genau dann, wenn ein Tatbestand vorliegt und kein Hindernis. -/
theorem erlassen_gdw (s : Sachverhalt) : ergebnis s = .erlassen ↔ (grundVorhanden s = true ∧ hindernis s = false) := by
  unfold ergebnis hindernis
  cases grundVorhanden s <;> cases s.bestehendeRKE <;> cases nurAbs1 s <;> cases nurAbs4 s <;>
    cases s.rueckschiebungMoeglich <;> cases s.titelAndererMS <;> cases s.ausreiseverpflichtungVerletzt <;>
    cases s.sofortigeAusreiseErforderlich <;> cases sperre s.niedergelassen s.grundAbs4 <;>
    cases ausspruch s.abwaegung <;> simp

/-- § 59 Abs 3: Gegen einen Fremden mit aufrechter rechtskräftiger Rückkehrentscheidung ergeht keine neue, ob mit oder ohne Einreiseverbot. -/
theorem bestehende_verhindert_neue (s : Sachverhalt) (h : s.bestehendeRKE = true) : ergebnis s ≠ .erlassen := by
  unfold ergebnis
  cases hg : grundVorhanden s <;> simp [h]

/-- § 9 Abs 1 und 3 BFA-VG: Ist die Maßnahme unzulässig (vorübergehend oder auf Dauer), unterbleibt sie. -/
theorem unzulaessig_verhindert (s : Sachverhalt) (h : ausspruch s.abwaegung = .unzulaessigVorUebergehend ∨ ausspruch s.abwaegung = .unzulaessigAufDauer) :
    ergebnis s ≠ .erlassen := by
  intro he
  have := (erlassen_gdw s).1 he
  have h2 := this.2
  unfold hindernis at h2
  simp [h] at h2

/-- Eine erlassene Rückkehrentscheidung ist nach § 9 BFA-VG zulässig (oder greift nicht in das Privat- und Familienleben ein). -/
theorem erlassen_ist_zulaessig (s : Sachverhalt) (h : ergebnis s = .erlassen) :
    ausspruch s.abwaegung = .zulaessig ∨ ausspruch s.abwaegung = .keinEingriff := by
  have h2 := ((erlassen_gdw s).1 h).2
  unfold hindernis at h2
  cases hu : ausspruch s.abwaegung <;> simp [hu] at h2 ⊢

/-- Ohne Tatbestand ergeht keine Rückkehrentscheidung. -/
theorem ohne_grund_keine (s : Sachverhalt) (h : grundVorhanden s = false) : ergebnis s = .unterbleibt .keinGrund := by
  simp [ergebnis, h]

/-- Abs 6: Wer nur nach Abs 1 unrechtmäßig hier ist, einen Titel eines anderen Mitgliedstaats hat, der Ausreiseverpflichtung nachkommt und dessen sofortige Ausreise nicht erforderlich ist, wird nicht ausgewiesen, sofern kein Rückschiebungsfall und keine Rückkehrentscheidung besteht. -/
theorem titel_anderer_ms_zuerst_ausreise (s : Sachverhalt) (h1 : nurAbs1 s = true) (ht : s.titelAndererMS = true)
    (hv : s.ausreiseverpflichtungVerletzt = false) (hx : s.sofortigeAusreiseErforderlich = false)
    (hb : s.bestehendeRKE = false) (hr : s.rueckschiebungMoeglich = false) : ergebnis s = .unterbleibt .ausreiseInAndererMS := by
  have hg : grundVorhanden s = true := by
    unfold nurAbs1 at h1
    unfold grundVorhanden
    simp at h1
    simp [h1]
  simp [ergebnis, hg, hb, h1, hr, ht, hv, hx]

/-- Abs 6 Satz 3: Verletzt der Fremde die Ausreiseverpflichtung, gilt das Hindernis nicht mehr. -/
theorem verletzte_ausreise_hebt_auf (s : Sachverhalt) (hv : s.ausreiseverpflichtungVerletzt = true) :
    ergebnis s ≠ .unterbleibt .ausreiseInAndererMS := by
  unfold ergebnis
  cases hg : grundVorhanden s <;> cases s.bestehendeRKE <;> cases nurAbs1 s <;> cases s.rueckschiebungMoeglich <;>
    cases nurAbs4 s <;> cases sperre s.niedergelassen s.grundAbs4 <;> cases ausspruch s.abwaegung <;> simp [hv]

/-! ## Gegenstandslosigkeit (§ 60 Abs 3) -/

/-- § 60 Abs 3: Die Rückkehrentscheidung wird gegenstandslos mit der Zuerkennung internationalen Schutzes oder der Erteilung eines Titels nach dem 7. Hauptstück des AsylG; mehr Fälle kennt der Wortlaut nicht
    (zum Antragsteller siehe Spannungen). -/
def gegenstandslos (schutzZuerkannt titelAsylG7 : Bool) : Bool :=
  schutzZuerkannt || titelAsylG7

/-- (ausgewiesen: entfaltet die Definition.) Mit der Zuerkennung internationalen Schutzes wird die Rückkehrentscheidung gegenstandslos. -/
theorem gegenstandslos_bei_schutz (t : Bool) : gegenstandslos true t = true := by
  simp [gegenstandslos]

/-- (ausgewiesen: entfaltet die Definition.) Ohne Schutz und ohne Titel nach dem 7. Hauptstück wird die Rückkehrentscheidung nicht gegenstandslos, auch nicht durch ein Aufenthaltsrecht als Antragsteller;
    dort ruht nur die Durchsetzbarkeit (§ 59 Abs 4 FPG). -/
theorem antragsteller_nicht_gegenstandslos : gegenstandslos false false = false := rfl

/-- Anschluss `FPG.Aufenthalt` (Z 4): Das Aufenthaltsrecht nach dem AsylG begründet nach § 31 Abs 1 Z 4 einen rechtmäßigen Aufenthalt; die Rückkehrentscheidung bleibt nach dem Wortlaut bestehen (§ 59 Abs 4 FPG, siehe Spannungen). -/
theorem asylwerber_rechtmaessig (l : FPG.Aufenthalt.Lage) (h : l.asylAufenthaltsrecht = true) : FPG.Aufenthalt.rechtmaessig l = true := by
  simp [FPG.Aufenthalt.rechtmaessig, h]

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang kommt vor) -/

/-- Kein Tatbestand. -/
example : ergebnis Sachverhalt.leer = .unterbleibt .keinGrund := by decide

/-- Nicht rechtmäßiger Aufenthalt, zulässig: erlassen. -/
example : ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, abwaegung := ⟨true, true, false, false⟩ } = .erlassen := by decide

/-- Wie zuvor, aber bereits rechtskräftige Rückkehrentscheidung (§ 59 Abs 3). -/
example : ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, bestehendeRKE := true } = .unterbleibt .bestehendeRKE := by decide

/-- Rückschiebung (Abs 7). -/
example : ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, rueckschiebungMoeglich := true } = .unterbleibt .rueckschiebung := by decide

/-- Titel eines anderen Mitgliedstaats (Abs 6). -/
example : ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, titelAndererMS := true } = .unterbleibt .ausreiseInAndererMS := by decide

/-- Ausreiseverpflichtung verletzt: Abs 6 steht nicht mehr entgegen, es wird erlassen. -/
example : ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, titelAndererMS := true, ausreiseverpflichtungVerletzt := true } = .erlassen := by decide

/-- Abs 4 bei acht Jahren Niederlassung ohne § 53 Abs 3: gesperrt (§ 9 Abs 6 BFA-VG). -/
example : ergebnis { Sachverhalt.leer with rechtmaessigBerechtigt := true, abs4Z1 := true, niedergelassen := ⟨100, false, false⟩ }
    = .unterbleibt .sperreNachNeun6 := by decide

/-- Abs 4 bei sechs Jahren, Mangel an Mitteln, glaubhaft: gesperrt (§ 9 Abs 5 BFA-VG). -/
example : ergebnis { Sachverhalt.leer with rechtmaessigBerechtigt := true, abs4Z4 := true, niedergelassen := ⟨72, true, false⟩, grundAbs4 := .mangelMittelVersicherungUnterkunft }
    = .unterbleibt .sperreNachNeun5 := by decide

/-- Unzulässig vorübergehend und auf Dauer. -/
example : ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, abwaegung := ⟨true, false, false, false⟩ } = .unterbleibt .unzulaessigVorUebergehend := by decide
example : ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, abwaegung := ⟨true, false, true, false⟩ } = .unterbleibt .unzulaessigAufDauer := by decide

/-- Abs 1 Z 2: Einleitung fünf Wochen nach Ausreise ist rechtzeitig, acht Wochen nicht. -/
example : abs1 { Sachverhalt.leer with frueherNichtRechtmaessig := true, ausreise := ⟨2026, 11, 1⟩, einleitung := ⟨2026, 12, 6⟩ } = true := by decide
example : abs1 { Sachverhalt.leer with frueherNichtRechtmaessig := true, ausreise := ⟨2026, 11, 1⟩, einleitung := ⟨2026, 12, 29⟩ } = false := by decide

end AustrianLawLean.FPG.Rueckkehr
