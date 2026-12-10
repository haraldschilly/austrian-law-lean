import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.BDG.Ruhestand
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Pensionsgesetz 1965: Ruhegenuss der Bundesbeamten (Berechnungsgrundlage, Bemessungsgrundlage, Ausmaß, Pensionssicherungsbeitrag; §§ 1 Abs 14, 4, 5, 6, 7, 13a PG 1965)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Pensionsgesetz 1965 (PG 1965, Gesetzesnummer 10008210)
§ 1 (`NOR40229519`), § 4 (`NOR40265370`), § 5 (`NOR40215185`), § 6 (`NOR40031246`), § 7 (`NOR40043307`), § 13a (`NOR40163046`), § 91 Abs 3 (`NOR40058590`, Tabelle der Zahl der Beitragsmonate statt 480; Abs 5 und 6 nur genannt) und § 90 (`NOR40168603`, nur genannt).
**Änderung ab 1. Jänner 2027, schon kundgemacht:** § 13a Abs 2c lautet in der Fassung ab 1. Jänner 2027 (`NOR40279740`) anders: Der erste Teil der Beitragsstaffel beginnt bei 100 % statt bei 150 %
der Höchstbeitragsgrundlage. Beide Fassungen sind in `Beitragsfassung` und `sicherungsbeitrag` modelliert. Alle anderen hier genannten Paragraphen lauten für das Fassungsdatum
1. Juni 2027 gleich (gleiche Dokumentnummern). Ein Gehaltsabschluss 2027 ist nicht kundgemacht und nicht modelliert.

Zitate:
* **§ 1 Abs 14 Satz 1 PG:** „Auf Beamtinnen und Beamte, die 1. nach dem 31. Dezember 2004 in das öffentlich-rechtliche Dienstverhältnis zum Bund aufgenommen worden sind oder 2. die nach dem 31. Dezember 1975 geboren sind,
  sind anstelle der für die vor dem 1. Jänner 2005 aufgenommenen oder vor dem 1. Jänner 1976 geborenen Beamtinnen und Beamten geltenden pensionsrechtlichen Vorschriften über das Beitrags- und Leistungsrecht die
  entsprechenden sozialversicherungsrechtlichen Vorschriften, insbesondere des ASVG und des Allgemeinen Pensionsgesetzes (APG), BGBl. I Nr. 142/2004, anzuwenden.“
* **§ 4 Abs 1 Z 3 Satz 1 und 2 PG:** „Ein Vierhundertachtzigstel der Summe der 480 höchsten Beitragsgrundlagen nach Z 1 und 2 bildet die Ruhegenussberechnungsgrundlage. Sind gemäß § 91 Abs. 3 oder gemäß Z 4 oder Z 5 weniger
  als 480 Beitragsgrundlagen heranzuziehen, so entspricht der Divisor immer der Anzahl der heranzuziehenden Beitragsmonate.“
* **§ 4 Abs 1 Z 4 Satz 1 und 3 PG:** „Zeiten der Kindererziehung gemäß § 25a Abs. 3 und 7 verringern die Anzahl der zur Ermittlung der Ruhegenussberechnungsgrundlage heranzuziehenden Beitragsmonate um höchstens 36 pro Kind, […]
  Die Anzahl von 180 Beitragsmonaten darf dadurch nicht unterschritten werden.“
* **§ 4 Abs 1 Z 5 PG:** „Zeiten einer Dienstfreistellung auf Grund einer Familienhospizkarenz verringern die zur Ermittlung der Ruhegenussberechnungsgrundlage heranzuziehenden Beitragsmonate um die Anzahl der vollen Monate der
  Dienstfreistellung. Die Anzahl von 180 Beitragsmonaten darf dadurch nicht unterschritten werden.“
* **§ 91 Abs 3 PG (Auszug):** „Gebührt ein Ruhebezug oder ein Versorgungsbezug nach einem im Dienststand verstorbenen Beamten erstmals in einem in der folgenden Tabelle angeführten Jahr, so sind die Zahlen „480“ in § 4 Abs. 1 Z 3 jeweils durch folgende Zahlen zu ersetzen: Jahr Zahl 2004 24 2005 36 2006 48 2007 60 2008 72 2009 84 2010 96 2011 110 2012 126 2013 144 2014 164 2015 186 2016 208 2017 230 2018 252 2019 274 2020 296 2021 319 2022 342 2023 365 2024 388 2025 411 2026 434 2027 457“
* **§ 5 Abs 1 bis 3 PG:** „80% der Ruhegenußberechnungsgrundlage bilden die volle Ruhegenußbemessungsgrundlage. (2) Für jeden Monat, der zwischen dem Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand und dem Ablauf des
  Monats liegt, in dem die Beamtin oder der Beamte das 65. Lebensjahr vollendet, ist das Prozentausmaß der Ruhegenussbemessungsgrundlage um 0,28 Prozentpunkte zu kürzen. (2a) Bei einer Ruhestandsversetzung nach § 15b BDG 1979
  beträgt das Ausmaß der Kürzung abweichend von Abs. 2 0,12 Prozentpunkte pro Monat. […] (3) Bleibt der Beamte nach Vollendung seines 65. Lebensjahres im Dienststand, so ist die Ruhegenussbemessungsgrundlage für jeden vollen Monat, der zwischen
  dem auf die Vollendung des 65. Lebensjahres folgenden Monatsersten und dem Monatsersten nach dem Übertritt (der Versetzung) in den Ruhestand liegt, um 0,28 Prozentpunkte zu erhöhen.“
* **§ 5 Abs 4 Z 1 PG:** „Eine Kürzung nach Abs. 2 findet nicht statt, wenn 1. der Beamte im Dienststand verstorben ist oder 2. wenn die Ruhestandsversetzung wegen Dienstunfähigkeit überwiegend auf einen Dienstunfall oder mehrere
  Dienstunfälle […] oder eine Berufskrankheit zurückzuführen ist […]“
* **§ 5 Abs 5 PG:** „Die Ruhegenussbemessungsgrundlage darf 62% der Ruhegenussberechnungsgrundlage (des ruhegenussfähigen Monatsbezuges) nicht unterschreiten und 90,08% der Ruhegenussberechnungsgrundlage (des ruhegenussfähigen
  Monatsbezuges) nicht überschreiten.“
* **§ 6 Abs 3 PG:** „Die ruhegenußfähige Gesamtdienstzeit ist in vollen Jahren und Monaten auszudrücken; Bruchteile eines Monates bleiben unberücksichtigt.“
* **§ 7 PG:** „Der Ruhegenuss beträgt für jedes ruhegenussfähige Dienstjahr 2,2222% und für jeden restlichen ruhegenussfähigen Dienstmonat 0,1852% der Ruhegenussbemessungsgrundlage. Das sich daraus ergebende Prozentausmaß ist auf zwei
  Kommastellen zu runden. (2) Der Ruhegenuß darf 40% der Ruhegenußberechnungsgrundlage nicht unterschreiten.“
* **§ 13a Abs 1 und 2 PG:** „Empfänger von monatlich wiederkehrenden Geldleistungen nach diesem Bundesgesetz haben von diesen einen Beitrag zu entrichten. (2) Der Beitrag beträgt 1. 2,1% der Bemessungsgrundlage, wenn die wiederkehrende
  Leistung nach diesem Bundesgesetz erstmals vor dem 1. Jänner 1999 gebührt hat, 2. 2,3% der Bemessungsgrundlage, wenn die wiederkehrende Leistung nach diesem Bundesgesetz erstmals nach dem 31. Dezember 1998 gebührt.“
* **§ 13a Abs 2a Satz 1 PG:** „Ab 1. Jänner 2004 ist zusätzlich zum Beitrag nach Abs. 2, allenfalls in Verbindung mit § 91 Abs. 5, ein Beitrag von 1% der Bemessungsgrundlage zu entrichten.“
* **§ 13a Abs 2c PG (Fassung bis 31. Dezember 2026):** „Ab 1. Jänner 2015 ist für jene Teile der Geldleistungen nach Abs. 1, die in dem in der linken Spalte der folgenden Tabelle genannten Prozentbereich der jeweils geltenden
  monatlichen Höchstbeitragsgrundlage (HBGL) nach § 45 ASVG liegen, anstelle des Beitrags nach den Abs. 2 und 2a in Verbindung mit § 91 Abs. 5 ein Beitrag in Höhe des in der rechten Spalte genannten Prozentsatzes zu entrichten:
  über 150% bis 200% der HBGL 10% über 200% bis 300% der HBGL 20% über 300% der HBGL 25% Für den von der Sonderzahlung zu entrichtenden Beitrag gilt die Tabelle mit der Maßgabe, dass an die Stelle der Prozentsätze der
  Höchstbeitragsgrundlage in der linken Spalte jeweils der halbierte Prozentsatz zur Anwendung kommt.“
* **§ 13a Abs 2c PG (Fassung ab 1. Jänner 2027, `NOR40279740`):** „Ab 1. Jänner 2027 ist für jene Teile der Geldleistungen nach Abs. 1, die in dem in der linken Spalte der folgenden Tabelle genannten Prozentbereich der jeweils
  geltenden monatlichen Höchstbeitragsgrundlage (HBGL) nach § 45 ASVG liegen, anstelle des Beitrags nach den Abs. 2 und 2a in Verbindung mit § 91 Abs. 5 ein Beitrag in Höhe des in der rechten Spalte genannten Prozentsatzes zu
  entrichten: über 100% bis 200% der HBGL 10% über 200% bis 300% der HBGL 20% über 300% der HBGL 25% Für den von der Sonderzahlung zu entrichtenden Beitrag gilt die Tabelle mit der Maßgabe, dass an die Stelle der Prozentsätze der
  Höchstbeitragsgrundlage in der linken Spalte jeweils der halbierte Prozentsatz zur Anwendung kommt.“
* **§ 13a Abs 3 und 6 PG:** „Der Kinderzuschuss und die Zulage gemäß § 25 Abs. 3 bleiben für die Bemessung des Beitrages außer Betracht.“ und „Der Beitrag ist nur soweit zu entrichten, als damit die Mindestsätze nach § 26 Abs. 5 nicht unterschritten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PG 1965 §5" --gericht Vwgh` (157 Treffer, die ersten zehn mit Text gelesen), `"PG 1965 §13a"` (VwGH 12, VfGH 4 Treffer, mit Text gelesen), `"PG 1965 §7"` und `"PG 1965 §4"` (nur die Trefferliste; die zehn ersten Rechtssätze zu § 7 betreffen
die Disziplinarkürzung und Art 6 MRK, nicht die Berechnung; Ra 2018/12/0019: „Der Anspruch auf Gesamtpension ist jedenfalls von Art. 6 MRK erfasst“). Siehe auch `paket/AP133.json`, Feld `judikatur`.
* **VwGH Ra 2014/12/0021 (ECLI:AT:VWGH:2015:RA2014120021.L03), zu § 5 Abs 4 Z 2:** Es sei „auf die tatsächlich vorgelegenen Ursachen der Dienstunfähigkeit und nicht auf die im Ruhestandsversetzungsverfahren als relevant erachteten abzustellen“ (VwGH 20. 3. 2014, 2013/12/0202 wiedergegeben).
  Die Frage, ob die Dienstunfähigkeit überwiegend auf einen Dienstunfall beruht, ist also Tatsachenfrage; im Modell setzt der Aufrufer `kuerz = 0`.
* **VwGH Ra 2019/12/0015 (ECLI:AT:VWGH:2020:RA2019120015.L01), zu § 5 Abs 2b:** Die Abstandnahme von der Kürzung erfordert „nicht nur, dass die Voraussetzungen für die Versetzung in den Ruhestand nach §§ 15, 15a iVm § 236b BDG 1979 am 1. Jänner 2014 vorliegen, sondern - lege non distinguente - dass, darüber hinaus
  eine ‚Versetzung in den Ruhestand nach §§ 15, 15a iVm § 236b BDG 1979‘ erfolgte“. Abs 2b ist nicht modelliert.
* **VwGH Ra 2022/12/0036 (ECLI:AT:VWGH:2023:RA2022120036.L02), zu § 40 Abs 1:** „Die dreijährige Verjährungsfrist des § 40 Abs. 1 PG 1965 gilt gleichermaßen für jeden Beamten unabhängig davon, ob er seinen Anspruch auf nationale Bestimmungen oder auf Unionsrecht stützt.“ Die Verjährung von Leistungen ist nicht modelliert.
* **VwGH 2004/12/0160 (ECLI:AT:VWGH:2005:2004120160.X01), zu § 13a Abs 2 und 2a:** „Die Regelungen des Abs. 2 und 2a, nach denen in die Bemessungsgrundlage nicht nur monatlich wiederkehrende Leistungen nach diesem Bundesgesetz, sondern auch Sonderzahlungen und eine Einmalzahlung einzubeziehen sind,
  stehen damit nicht im Widerspruch“ zu Abs 1: Sonderzahlungen sind nur beitragspflichtig, wenn die Person auch monatlich wiederkehrende Geldleistungen nach dem PG bezieht (`sicherungsbeitrag` rechnet die Sonderzahlung als eigene Leistung mit halbierten Schwellen).
* **VwGH 2010/12/0034 (ECLI:AT:VWGH:2011:2010120034.X06), zu § 13a:** „Die Feststellung einzelner Berechnungselemente für den Beitrag gemäß § 13a PG 1965 ist unzulässig.“ Über die Höhe entscheidet ein Bemessungsbescheid; das Modell rechnet nur diese Höhe.
* **VfGH G 139/99 u. a. (ECLI:AT:VFGH:1999:G139.1999):** § 13a Abs 3 PG 1965 in der Fassung des Pensionsreformgesetzes 1993 war verfassungswidrig (unsachliche Doppelbelastung der Beamtenpensionisten); mit dem hier modellierten § 13a Abs 3 (Kinderzuschuss, Zulage nach § 25 Abs 3) hat das nichts zu tun, die Bestimmung hat ihren Inhalt seither geändert.
Zur Rundung der Berechnungsgrundlage oder des Ruhegenusses auf den Cent und zur Monatszählung in § 5 Abs 2 wurde keine Entscheidung gefunden; das Gesetz schreibt eine Rundung nur für das Prozentausmaß (zwei Kommastellen) vor (Lesarten 1 und 2).

## Befunde

* **Auf Hundertstelprozent genau (`ausmass_beispiele`):** 40 Dienstjahre ergeben nicht 88,88 %, sondern auf zwei Kommastellen gerundet 88,89 % (40 · 2,2222 = 88,888); jeder Dienstmonat 0,19 % (0,1852 gerundet). Mehr Zeit bringt nie ein
  kleineres Ausmaß (`ausmass_mono_jahre`, `ausmass_mono_monate`).
* **Die 62 %-Untergrenze ist nach 65 Monaten Vorverlegung erreicht (`bemessungsprozent_beispiele`, `bemessungsprozent_in_grenzen`):** 80 − 65 · 0,28 = 61,8 %. Wer nach 65 im Dienst bleibt, erreicht die Obergrenze 90,08 % nach genau 36 Monaten
  (80 + 36 · 0,28 = 90,08). Je mehr Kürzungsmonate, desto weniger (`bemessungsprozent_mono_kuerzung`); der Prozentsatz liegt immer zwischen 62 % und 90,08 %.
* **Der Ruhegenuss hat eine Untergrenze (`ruhegenuss_mindestens_40_prozent`):** nie weniger als 40 % der Berechnungsgrundlage, auch wenn Kürzung und kurze Dienstzeit weniger ergäben.
* **Die Neufassung 2027 trifft den Teil zwischen 100 % und 150 % der Höchstbeitragsgrundlage (`fassung2027_nie_weniger`, `bis_hbgl_kein_unterschied`):** Beim Monatsbezug ändert sich bis zur Höchstbeitragsgrundlage nichts; darüber zahlt man ab 2027 nie weniger. Bei einer
  Leistung von 9 000 Euro (HBGL 6 930 Euro) steigt der Beitrag von 297,00 auf 435,69 Euro (`sicherungsbeitrag_beispiele`). **Bei der Sonderzahlung wirkt die Neufassung schon früher:** Die Schwellen sind halbiert (75 % statt 50 % bis 2026, ab 2027 50 %), eine
  Sonderzahlung von 5 000 Euro (unter der Höchstbeitragsgrundlage) zahlt ab 2027 267,85 statt 165,00 Euro (`sonderzahlung_neufassung_frueher`). Die Höchstbeitragsgrundlage für 2027 steht noch nicht fest (§ 108 Abs 3 ASVG: Aufwertungszahl 2027 nicht kundgemacht); die Beispiele rechnen mit dem Wert 2026.
* **Wer nach 2004 aufgenommen oder nach 1975 geboren ist, fällt nicht unter das PG (`altersvorsorge_beispiele`):** Für diese gelten ASVG und APG (Pensionskonto); das Modul `APG.Pensionskonto` ist der Anschluss.

**Lesarten und Rundung:**
1. Die Berechnungsgrundlage (Abs 4 Z 3: 1/480 der Summe) wird auf den Cent **kaufmännisch gerundet**; das Gesetz sagt dazu nichts. Der Ruhegenuss wird einmal am Ende kaufmännisch auf den Cent gerundet (Berechnungsgrundlage × Bemessungsprozent × Ausmaß),
   nicht in Zwischenschritten; auch dazu steht nichts im Gesetz. Der Pensionssicherungsbeitrag wird einmal am Ende kaufmännisch auf den Cent gerundet.
2. Ein Monat „zwischen“ Wirksamkeit und Ablauf des Vollendungsmonats (Abs 2) zählt nur, wenn er ganz zwischen den beiden liegt: Fällt die Wirksamkeit nicht auf einen Monatsersten, zählt der Monat der Wirksamkeit nicht. Das 65. Lebensjahr ist mit Ablauf des Vortags des 65. Geburtstags
   vollendet (VwGH 95/08/0240, siehe `Grundlagen.Lebensalter`); wer am Ersten eines Monats Geburtstag hat, vollendet es also im Vormonat.
3. Die Beitragsstaffel nach Abs 2c gilt für die Teile oberhalb der Schwelle; für die Teile unterhalb gelten weiter Abs 2 und 2a (2,1 oder 2,3 % plus 1 %). Das folgt aus „für jene Teile […] anstelle des Beitrags nach den Abs. 2 und 2a“.
4. Beim Sonderzahlungsbeitrag zählen die halbierten Schwellen von der Höchstbeitragsgrundlage; die Beitragssätze bleiben. Die Höchstbeitragsgrundlage selbst ist der Monatswert nach § 45 ASVG und wird als Parameter übergeben (für 2026: 6 930 Euro, siehe `ASVG.Beitragsgrundlage`).

## Nicht modelliert

* Die Übergangs- und Sonderregeln für Beamte mit Ruhestandsversetzung vor dem Jahr 2025 oder in der Parallelrechnung (§§ 90, 90a, 92 bis 94 PG), die Verlustbegrenzung, § 5 Abs 2b (Schwerarbeit vor 2014),
  die Verringerung nach § 5 Abs 2a Satz 2 (Korridorpension, § 15c BDG), die Zurechnung (§ 9), die Ruhegenussvordienstzeiten (§§ 53 bis 63) und der Teil des Ruhegenusses nach dem APG. **Das Modell rechnet nur die Grundregel der §§ 4, 5 und 7 und passt nicht auf jeden Ruhestandsfall.**
  Besonders: **§ 90 Abs 1 PG** ersetzt § 7 („Abweichend von § 7“) für Beamte, die am 31. Dezember 2003 mindestens 15 Jahre ruhegenussfähige Gesamtdienstzeit hatten oder, bei Aufnahme vor dem 1. Mai 1995 und ununterbrochenem Dienstverhältnis, mindestens zehn
  (alle bis etwa 1995 Aufgenommenen); **§ 91 Abs 5 und 6 PG** senken den Beitragssatz nach § 13a Abs 2 für Ruhegenüsse, die ab 2003 erstmals gebühren, und lassen den Beitrag für ab 1. Jänner 2020 gebührende Ruhegenüsse, auf die §§ 92 bis 94 nicht anzuwenden sind, entfallen: Die 3,1 oder 3,3 %
  der Funktion `sicherungsbeitrag` sind daher die Grundregel des § 13a, nicht der Beitrag jedes Ruhegenusses.
  **Issue #124, teilweise:** Der Wortlaut des § 91 Abs 6 PG nennt für „ab dem 1. Jänner 2020 gebührenden Ruhegenüssen“ keine Obergrenze (er ist seit der Fassung vom 1. 1. 2004 unverändert, geprüft für 2004, 2005, 2012, 2015 und heute) und
  schließt mit „kein Beitrag nach § 13a“ den ganzen § 13a ein, also auch die Staffel nach Abs 2c. Ein erstmals nach 2020 gebührender Ruhegenuss ist danach beitragsfrei, soweit auf ihn die §§ 92 bis 94 nicht anzuwenden sind. Unentschieden bleibt, wann die §§ 92 bis 94
  „nicht anzuwenden sind“. Normgeschichte: In der Fassung vom 1. 12. 2003 lautete Abs 6 noch ohne diesen Zusatz („die erstmals ab dem 1. Jänner 2020 gebühren, ist kein Beitrag nach § 13a zu entrichten“); den Zusatz bringt die Fassung vom 1. 1. 2004 (RIS `NOR40048559`: „zuletzt geändert durch BGBl. I Nr. 130/2003“). Die Novelle ist BGBl. I Nr. 130/2003 (2. Dienstrechts-Novelle 2003, Art 7 Z 34a); die Regierungsvorlage (283 BlgNR XXII. GP) enthielt diese Ziffer noch nicht, der
  Bericht des Verfassungsausschusses (320 BlgNR XXII. GP) erläutert sie (Materialien, keine bindende Quelle): „Zu Art. 7 Z 34a, § 91 Abs. 6 PG: Diese Änderung stellt klar, dass nur von solchen Pensionen kein Beitrag nach § 13a PG („Pensionssicherungsbeitrag“) zu leisten ist, auf die die „7%-Deckelung“ (§§ 92 bis 94 PG) aufgrund ihres Auslaufens nicht mehr anzuwenden ist, sehr wohl aber von denjenigen, die aufgrund einer Übergangsregelung (§ 96 Abs. 4 PG oder § 113c GehG) von Vornherein nicht durchgerechnet werden und nur aus diesem Grund nicht unter die „7%-Deckelung“ fallen.“ Das stützt die Lesart „nicht anzuwenden sind“ als Auslaufen der Deckelung, entscheidet aber nicht, wann das der Fall ist (Modell unverändert).
  Der Budgetausschussbericht zum Budgetbegleitgesetz 2003 (111 BlgNR XXII. GP) erwähnt § 91 Abs 6 nicht. § 92 verlangt die Vergleichsberechnung „Anlässlich der Bemessung des Ruhegenusses“ ohne zeitliche Grenze, und § 94 Abs 1 und 2 lassen sie bei fehlendem Erhöhungsbetrag folgenlos. Eine Entscheidung dazu fand sich im RIS nicht (VwGH und VfGH zu PG 1965 §§ 13a, 91 bis 94 durchsucht); das Modell
  rechnet den Beitrag weiter ohne Abs 6 und gilt für solche Ruhegenüsse nicht.
* Die Aufwertung der Beitragsgrundlagen (§ 4 Abs 1 Z 2, Aufwertungsfaktoren nach §§ 108 Abs 4, 108c ASVG): Die Beitragsgrundlagen werden bereits aufgewertet übergeben. Die Ermittlung der Beitragsgrundlage nach § 22 GehG und die Beträge von 1 350 Euro (Abs 2, 2a, 2b) für Karenz und Dienstfreistellung.
* Die Verminderung des Zusatzbeitrags nach § 13a Abs 2b um ein Drittel je Dienstjahr, der Entfall bei Ergänzungszulage (Abs 5), die Mindestsatzgrenze (Abs 6), der Kinderzuschuss und die Zulage nach § 25 Abs 3 (Abs 3: Sie bleiben außer Betracht; das Modell
  erhält die Bemessungsgrundlage ohne sie).
* Der Ruhebezug (Ruhegenuss plus Zulagen), die Ergänzungszulage (§ 26), die Pensionsanpassung (§ 41), das Ruhen und die Kürzung bei Erwerbseinkommen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PG1965.Ruhegenuss

open Grundlagen
open Grundlagen.Datum
open GehG.Bezuege
open BDG.Ruhestand (monatsindex vollendungstag)

/-! ## Anwendungsbereich (§ 1 Abs 14) -/

/-- Welches Pensionssystem gilt? -/
inductive Altersvorsorge where
  /-- Pensionsgesetz 1965 (Beamtenpension). -/
  | pg1965
  /-- Sozialversicherungsrecht, ASVG und APG (Pensionskonto), siehe `APG.Pensionskonto`. -/
  | apg
  deriving DecidableEq, Repr

/-- § 1 Abs 14 PG: Wer nach dem 31. Dezember 2004 aufgenommen wurde oder nach dem 31. Dezember 1975 geboren ist, fällt unter ASVG und APG; sonst unter das Pensionsgesetz 1965. -/
def altersvorsorge (aufnahme geburt : Datum) : Altersvorsorge :=
  if le ⟨2005, 1, 1⟩ aufnahme || le ⟨1976, 1, 1⟩ geburt then .apg else .pg1965

/-- Beispiele (beide Ausgänge und beide Auslöser): Aufnahme 1992, geboren 1968: PG. Aufnahme 1992, geboren 1. 1. 1976: APG. Aufnahme 1. 1. 2005, geboren 1970: APG. Aufnahme 31. 12. 2004, geboren 31. 12. 1975: PG. -/
theorem altersvorsorge_beispiele :
    altersvorsorge ⟨1992, 3, 1⟩ ⟨1968, 5, 20⟩ = .pg1965 ∧ altersvorsorge ⟨1992, 3, 1⟩ ⟨1976, 1, 1⟩ = .apg ∧
    altersvorsorge ⟨2005, 1, 1⟩ ⟨1970, 1, 1⟩ = .apg ∧ altersvorsorge ⟨2004, 12, 31⟩ ⟨1975, 12, 31⟩ = .pg1965 := by
  decide

/-! ## Ruhegenussberechnungsgrundlage (§ 4) -/

/-- Einfügen in eine absteigend sortierte Liste. -/
def einfuegen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if y ≤ x then x :: y :: ys else y :: einfuegen x ys

/-- Absteigend sortieren (Einfügesortierung; strukturell rekursiv, damit `decide` rechnen kann). -/
def sortiereAbsteigend : List Nat → List Nat
  | [] => []
  | x :: xs => einfuegen x (sortiereAbsteigend xs)

/-- Die Summe der `k` höchsten Werte der Liste. -/
def hoechsteSumme (l : List Nat) (k : Nat) : Nat := ((sortiereAbsteigend l).take k).sum

/-- § 91 Abs 3 PG: Die Zahl, die für einen Ruhebezug, der erstmals im Jahr `anfallsjahr` gebührt, an die Stelle von 480 tritt (Tabelle für 2004 bis 2027; ab 2028 gilt 480). Für Jahre vor 2004 gilt § 4 in der
    Fassung vom 31. Dezember 2002 (§ 91 Abs 1), das ist nicht modelliert: Das Modell gibt 0 (keine Berechnung). -/
def beitragsmonateGrenze (anfallsjahr : Nat) : Nat :=
  if anfallsjahr < 2004 then 0
  else (([24, 36, 48, 60, 72, 84, 96, 110, 126, 144, 164, 186, 208, 230, 252, 274, 296, 319, 342, 365, 388, 411, 434, 457] : List Nat)[anfallsjahr - 2004]?).getD 480

/-- Beispiele (Tabelle und beide Seiten ihrer Grenzen): 2003 keine Berechnung, 2004 24 Monate, 2026 434, 2027 457, ab 2028 wieder 480. -/
theorem beitragsmonateGrenze_beispiele :
    beitragsmonateGrenze 2003 = 0 ∧ beitragsmonateGrenze 2004 = 24 ∧ beitragsmonateGrenze 2011 = 110 ∧ beitragsmonateGrenze 2026 = 434 ∧
    beitragsmonateGrenze 2027 = 457 ∧ beitragsmonateGrenze 2028 = 480 ∧ beitragsmonateGrenze 2050 = 480 := by
  decide

/-- § 4 Abs 1 Z 3 bis 5 PG: Die Zahl der heranzuziehenden Beitragsmonate (Divisor): die `grenze` (480, nach § 91 Abs 3 in den Jahren 2004 bis 2027 weniger: `beitragsmonateGrenze`), verringert um die Kindererziehungszeiten
    (je Kind höchstens 36 Monate, Z 4) und die vollen Monate einer Familienhospizkarenz (Z 5), durch diese Verringerung nie unter 180 (liegt die `grenze` selbst unter 180, bleibt sie). -/
def heranzuziehendeMonate (grenze : Nat) (kindererziehungMonate : List Nat) (hospizMonate : Nat) : Nat :=
  if grenze ≤ 180 then grenze
  else max 180 (grenze - (kindererziehungMonate.map (fun m => min m 36)).sum - hospizMonate)

/-- Befund: Der Divisor ist nie größer als die Grenze und nie kleiner als 180 oder die Grenze selbst, wenn diese kleiner ist. -/
theorem heranzuziehende_zwischen (g : Nat) (k : List Nat) (h : Nat) :
    min g 180 ≤ heranzuziehendeMonate g k h ∧ heranzuziehendeMonate g k h ≤ g := by
  unfold heranzuziehendeMonate
  split <;> omega

/-- § 4 Abs 1 Z 3 PG: Die Ruhegenussberechnungsgrundlage in Cent aus den (bereits aufgewerteten) monatlichen Beitragsgrundlagen `bg`: ein Vierhundertachtzigstel der Summe der 480 höchsten (`grenze`: nach § 91 Abs 3 für Ruhebezüge, die 2004 bis 2027 erstmals gebühren, weniger,
    siehe `beitragsmonateGrenze`; bei Kindererziehung oder Familienhospiz weniger Monate, nie unter 180); gibt es weniger Beitragsmonate als nötig, die Summe aller geteilt durch deren Zahl. Kaufmännisch gerundet (**Lesart 1**); `none` ohne Beitragsmonate. -/
def berechnungsgrundlage (grenze : Nat) (bg : List Nat) (kindererziehungMonate : List Nat) (hospizMonate : Nat) : Option Nat :=
  let n := min (heranzuziehendeMonate grenze kindererziehungMonate hospizMonate) bg.length
  if n = 0 then none else some (rundeKaufm (hoechsteSumme bg n) n)

/-! ## Ruhegenussbemessungsgrundlage (§ 5) -/

/-- Die Monate, um die die Ruhestandsversetzung (Wirksamkeit am `wirksam`) vor dem Ablauf des Monats liegt, in dem das 65. Lebensjahr vollendet wird (§ 5 Abs 2; **Lesart 2**): ganze Monate zwischen Wirksamkeit und Ablauf des Vollendungsmonats. -/
def kuerzungsmonate (geb wirksam : Datum) : Nat :=
  (monatsindex (vollendungstag geb 65) + 1) - (monatsindex wirksam + (if wirksam.tag = 1 then 0 else 1))

/-- Die vollen Monate zwischen dem auf die Vollendung des 65. Lebensjahres folgenden Monatsersten und dem Monatsersten `ruhestand` des Übertritts (§ 5 Abs 3). -/
def erhoehungsmonate (geb ruhestand : Datum) : Nat :=
  monatsindex ruhestand - (monatsindex (vollendungstag geb 65) + 1)

/-- § 5 Abs 1 bis 3 und 5 PG: Das Prozentausmaß der Ruhegenussbemessungsgrundlage in Hundertstelprozent (8 000 = 80 %): 80 % minus `kuerzungProMonat` (28 nach Abs 2, 12 nach Abs 2a bei Schwerarbeit) je Kürzungsmonat, plus 28 je Erhöhungsmonat (Abs 3),
    mindestens 62 % und höchstens 90,08 % (Abs 5). Die Kürzung nach Abs 4 (Tod im Dienststand, Dienstunfall) setzt der Aufrufer, indem er `kuerz = 0` übergibt. -/
def bemessungsprozent (kuerzungProMonat kuerz erhoeh : Nat) : Nat :=
  min 9008 (max 6200 (8000 + 28 * erhoeh - kuerzungProMonat * kuerz))

/-- Befund: Das Prozentausmaß liegt immer zwischen 62 % und 90,08 %. -/
theorem bemessungsprozent_in_grenzen (k m e : Nat) : 6200 ≤ bemessungsprozent k m e ∧ bemessungsprozent k m e ≤ 9008 := by
  unfold bemessungsprozent
  omega

/-- Befund: Mehr Kürzungsmonate ergeben nie ein höheres Prozentausmaß. -/
theorem bemessungsprozent_mono_kuerzung (k m m' e : Nat) (h : m ≤ m') : bemessungsprozent k m' e ≤ bemessungsprozent k m e := by
  unfold bemessungsprozent
  have : k * m ≤ k * m' := Nat.mul_le_mul_left k h
  omega

/-- Beispiele (Grenzen und beide Richtungen): 43 Monate vor 65 ergeben 67,96 %; 64 Monate noch 62,08 %, 65 Monate wegen der Untergrenze 62,00 % und 100 Monate ebenfalls; 36 Monate nach 65 genau 90,08 % und 50 Monate wegen der Obergrenze ebenfalls; Schwerarbeit
    (0,12 je Monat) mit 43 Monaten 74,84 %. -/
theorem bemessungsprozent_beispiele :
    bemessungsprozent 28 43 0 = 6796 ∧ bemessungsprozent 28 64 0 = 6208 ∧ bemessungsprozent 28 65 0 = 6200 ∧ bemessungsprozent 28 100 0 = 6200 ∧
    bemessungsprozent 28 0 36 = 9008 ∧ bemessungsprozent 28 0 35 = 8980 ∧ bemessungsprozent 28 0 50 = 9008 ∧ bemessungsprozent 12 43 0 = 7484 := by
  decide

/-- Beispiele zur Monatszählung: Geboren 15. 7. 1965, 65. Lebensjahr vollendet mit Ablauf des 14. 7. 2030; Wirksamkeit am 1. 1. 2027: 43 Kürzungsmonate (Jänner 2027 bis Juli 2030); am 2. 1. 2027 nur 42 (Lesart 2). Mit Ruhestand am 1. 1. 2031 sind es
    5 Monate Erhöhung (August bis Dezember 2030), keine Kürzung. -/
theorem kuerzungsmonate_beispiele :
    kuerzungsmonate ⟨1965, 7, 15⟩ ⟨2027, 1, 1⟩ = 43 ∧ kuerzungsmonate ⟨1965, 7, 15⟩ ⟨2027, 1, 2⟩ = 42 ∧
    kuerzungsmonate ⟨1965, 7, 15⟩ ⟨2031, 1, 1⟩ = 0 ∧ erhoehungsmonate ⟨1965, 7, 15⟩ ⟨2031, 1, 1⟩ = 5 := by
  decide

/-! ## Ausmaß des Ruhegenusses (§§ 6, 7) -/

/-- § 6 Abs 3 PG: Die ruhegenussfähige Gesamtdienstzeit in vollen Jahren und Monaten; Bruchteile eines Monats bleiben unberücksichtigt (Eingabe: ganze Monate). -/
def jahreMonate (monate : Nat) : Nat × Nat := (monate / 12, monate % 12)

/-- Befund: Jahre und Monate ergeben wieder die Gesamtmonate, und der Rest ist kleiner als 12. -/
theorem jahreMonate_ok (m : Nat) : 12 * (jahreMonate m).1 + (jahreMonate m).2 = m ∧ (jahreMonate m).2 < 12 := by
  unfold jahreMonate
  omega

/-- § 7 Abs 1 PG: Das Prozentausmaß in Hundertstelprozent (8 889 = 88,89 %): 2,2222 % je Dienstjahr plus 0,1852 % je restlichen Dienstmonat, auf zwei Kommastellen kaufmännisch gerundet. (22 222 und 1 852 sind Zehntausendstelprozent.) -/
def ausmass (jahre monate : Nat) : Nat := rundeKaufm (jahre * 22222 + monate * 1852) 100

/-- Hilfssatz: Die kaufmännische Rundung ist monoton. -/
theorem rundeKaufm_mono (z z' n : Nat) (h : z ≤ z') : rundeKaufm z n ≤ rundeKaufm z' n := by
  unfold rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-- Befund: Ein Dienstjahr mehr ergibt nie ein kleineres Prozentausmaß. -/
theorem ausmass_mono_jahre (j m : Nat) : ausmass j m ≤ ausmass (j + 1) m := by
  unfold ausmass
  exact rundeKaufm_mono _ _ _ (by omega)

/-- Befund: Ein Dienstmonat mehr ergibt nie ein kleineres Prozentausmaß. -/
theorem ausmass_mono_monate (j m : Nat) : ausmass j m ≤ ausmass j (m + 1) := by
  unfold ausmass
  exact rundeKaufm_mono _ _ _ (by omega)

/-- Beispiele: 40 Jahre 88,89 % (88,888 aufgerundet), 1 Monat 0,19 % (0,1852 aufgerundet), 35 Jahre 6 Monate 78,89 % (78,8882 abgerundet), 45 Jahre 100,00 % (99,999 aufgerundet). -/
theorem ausmass_beispiele :
    ausmass 40 0 = 8889 ∧ ausmass 0 1 = 19 ∧ ausmass 35 6 = 7889 ∧ ausmass 45 0 = 10000 := by
  decide

/-- § 5 und § 7 PG: Der monatliche Ruhegenuss in Cent aus Berechnungsgrundlage `bg`, Prozentausmaß der Bemessungsgrundlage `bmp` (Hundertstelprozent, `bemessungsprozent`) und Dienstzeit; einmal kaufmännisch auf den Cent gerundet (**Lesart 1**), mindestens 40 % der Berechnungsgrundlage
    (§ 7 Abs 2). -/
def ruhegenuss (bg bmp jahre monate : Nat) : Nat :=
  max (rundeKaufm (bg * bmp * ausmass jahre monate) 100000000) (rundeKaufm (bg * 4000) 10000)

/-- Befund (§ 7 Abs 2): Der Ruhegenuss beträgt nie weniger als 40 % der Berechnungsgrundlage. -/
theorem ruhegenuss_mindestens_40_prozent (bg bmp j m : Nat) : rundeKaufm (bg * 4000) 10000 ≤ ruhegenuss bg bmp j m := by
  unfold ruhegenuss
  exact Nat.le_max_right _ _

/-! ## Pensionssicherungsbeitrag (§ 13a) -/

/-- Die beiden Fassungen von § 13a Abs 2c: die geltende bis 31. Dezember 2026 (`NOR40163046`, Staffel ab 150 % der Höchstbeitragsgrundlage) und die ab 1. Jänner 2027 (`NOR40279740`, ab 100 %). -/
inductive Beitragsfassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-- Die untere Schwelle der Staffel in Prozent der Höchstbeitragsgrundlage. -/
def untereSchwelle : Beitragsfassung → Nat
  | .bis2026 => 150
  | .ab2027 => 100

/-- § 13a Abs 2 und 2a PG: Der Beitragssatz in Hundertstelprozent (Basispunkten) unterhalb der Staffel: 2,1 % wenn die Leistung erstmals vor dem 1. Jänner 1999 gebührte, sonst 2,3 %, jeweils zuzüglich 1 % (Abs 2a, ohne die Verminderung nach Abs 2b). -/
def beitragssatzBp (erstmalsGebuehrt : Datum) : Nat :=
  (if lt erstmalsGebuehrt ⟨1999, 1, 1⟩ then 210 else 230) + 100

/-- § 13a Abs 2 bis 2c PG: Der Pensionssicherungsbeitrag in Cent von einer monatlich wiederkehrenden Geldleistung `leistung` (Cent) bei der Höchstbeitragsgrundlage `hbgl` (Cent je Monat): Teile bis zur unteren Schwelle zahlen den Satz nach `beitragssatzBp`,
    Teile darüber bis 200 % der Höchstbeitragsgrundlage 10 %, bis 300 % 20 %, darüber 25 %; für die Sonderzahlung (`sonderzahlung = true`) mit halbierten Schwellen (**Lesart 4**). Einmal kaufmännisch auf den Cent gerundet (**Lesart 1**), Mindestsatzgrenze (Abs 6) nicht berücksichtigt. -/
def sicherungsbeitrag (f : Beitragsfassung) (hbgl leistung : Nat) (sonderzahlung : Bool) (erstmalsGebuehrt : Datum) : Nat :=
  let s := if sonderzahlung then 50 else 100
  let x := leistung * 10000
  let t1 := hbgl * untereSchwelle f * s
  let t2 := hbgl * 200 * s
  let t3 := hbgl * 300 * s
  rundeKaufm (min x t1 * beitragssatzBp erstmalsGebuehrt + (min x t2 - min x t1) * 1000 + (min x t3 - min x t2) * 2000 + (x - min x t3) * 2500) 100000000

/-- Hilfssatz: Der Satz unterhalb der Staffel ist 3,1 % oder 3,3 %. -/
theorem beitragssatzBp_werte (e : Datum) : beitragssatzBp e = 310 ∨ beitragssatzBp e = 330 := by
  unfold beitragssatzBp
  split <;> simp

/-- Befund: Beim Monatsbezug (nicht bei der Sonderzahlung, deren Schwellen halbiert sind) ändert die Neufassung 2027 bis zur Höchstbeitragsgrundlage nichts: Die Leistung liegt unter beiden Schwellen (100 % und 150 %). -/
theorem bis_hbgl_kein_unterschied (hbgl leistung : Nat) (h : leistung ≤ hbgl) (e : Datum) :
    sicherungsbeitrag .bis2026 hbgl leistung false e = sicherungsbeitrag .ab2027 hbgl leistung false e := by
  have a1 : min (leistung * 10000) (hbgl * 150 * 100) = leistung * 10000 := by omega
  have a2 : min (leistung * 10000) (hbgl * 100 * 100) = leistung * 10000 := by omega
  have a3 : min (leistung * 10000) (hbgl * 200 * 100) = leistung * 10000 := by omega
  have a4 : min (leistung * 10000) (hbgl * 300 * 100) = leistung * 10000 := by omega
  simp only [sicherungsbeitrag, untereSchwelle, Bool.false_eq_true, ite_false, a1, a2, a3, a4]

/-- Befund: Die Neufassung 2027 verlangt nie weniger Beitrag als die Fassung bis 2026 (die Schwelle sinkt von 150 % auf 100 %; darüber zahlt man 10 % statt etwa 3,3 %). -/
theorem fassung2027_nie_weniger (hbgl leistung : Nat) (sz : Bool) (e : Datum) :
    sicherungsbeitrag .bis2026 hbgl leistung sz e ≤ sicherungsbeitrag .ab2027 hbgl leistung sz e := by
  cases sz <;> simp only [sicherungsbeitrag, untereSchwelle, Bool.false_eq_true, ite_true, ite_false] <;>
    apply rundeKaufm_mono <;> rcases beitragssatzBp_werte e with hB | hB <;> rw [hB] <;> omega

/-- Beispiele: HBGL 2026 monatlich 6 930 Euro (693 000 Cent). Leistung 5 000 Euro: beide Fassungen 3,3 % = 165,00 Euro. Leistung 9 000 Euro: bis 2026 noch alles unter 150 % (10 395 Euro), also 3,3 % = 297,00 Euro; ab 2027 3,3 % von 6 930 Euro = 228,69 Euro plus
    10 % von 2 070 Euro = 207,00 Euro, zusammen 435,69 Euro. Leistung 25 000 Euro ab 2027: 228,69 + 10 % von 6 930 Euro (693,00) + 20 % von 6 930 Euro (1 386,00) + 25 % von 4 210 Euro (1 052,50) = 3 360,19 Euro. Sonderzahlung 5 000 Euro (Schwelle halb, 3 465 Euro)
    ab 2027: 3,3 % von 3 465 Euro = 114,35 Euro (114,345 aufgerundet) plus 10 % von 1 535 Euro = 153,50 Euro, zusammen 267,85 Euro. Leistung erstmals 1998 gebührt: 2,1 % + 1 % = 3,1 %, bei 5 000 Euro 155,00 Euro. -/
theorem sicherungsbeitrag_beispiele :
    sicherungsbeitrag .bis2026 693000 500000 false ⟨2005, 1, 1⟩ = 16500 ∧ sicherungsbeitrag .ab2027 693000 500000 false ⟨2005, 1, 1⟩ = 16500 ∧
    sicherungsbeitrag .bis2026 693000 900000 false ⟨2005, 1, 1⟩ = 29700 ∧ sicherungsbeitrag .ab2027 693000 900000 false ⟨2005, 1, 1⟩ = 43569 ∧
    sicherungsbeitrag .ab2027 693000 2500000 false ⟨2005, 1, 1⟩ = 336019 ∧
    sicherungsbeitrag .ab2027 693000 500000 true ⟨2005, 1, 1⟩ = 26785 ∧
    sicherungsbeitrag .bis2026 693000 500000 false ⟨1998, 6, 1⟩ = 15500 := by
  decide

/-- Befund: Bei der Sonderzahlung wirkt die Neufassung 2027 schon unter der Höchstbeitragsgrundlage, weil die Schwellen halbiert sind: Eine Sonderzahlung von 5 000 Euro (HBGL 6 930 Euro) zahlt bis 2026 3,3 % = 165,00 Euro,
    ab 2027 267,85 Euro; beim Monatsbezug von 5 000 Euro ändert sich nichts. -/
theorem sonderzahlung_neufassung_frueher :
    sicherungsbeitrag .bis2026 693000 500000 true ⟨2005, 1, 1⟩ = 16500 ∧ sicherungsbeitrag .ab2027 693000 500000 true ⟨2005, 1, 1⟩ = 26785 ∧
    sicherungsbeitrag .bis2026 693000 500000 false ⟨2005, 1, 1⟩ = sicherungsbeitrag .ab2027 693000 500000 false ⟨2005, 1, 1⟩ := by
  decide

/-- Beispiele für die Ruhegenussberechnungsgrundlage: Aus fünf Monaten 4 000, 4 400, 4 200, 4 600 und 4 800 Euro: Gibt es weniger Beitragsmonate als nötig, zählt die Summe aller geteilt durch deren Zahl (22 000 : 5 = 4 400 Euro);
    mit der Grenze 3 zählen nur die drei höchsten (4 800, 4 600, 4 400: 4 600 Euro); ohne Beitragsmonate und für Jahre vor 2004 (Grenze 0) keine Berechnung. -/
theorem berechnungsgrundlage_beispiel :
    berechnungsgrundlage 480 [400000, 440000, 420000, 460000, 480000] [] 0 = some 440000 ∧ berechnungsgrundlage 480 [] [] 0 = none ∧
    berechnungsgrundlage 3 [400000, 440000, 420000, 460000, 480000] [] 0 = some 460000 ∧
    berechnungsgrundlage (beitragsmonateGrenze 2003) [400000] [] 0 = none := by
  decide

end AustrianLawLean.PG1965.Ruhegenuss
