import AustrianLawLean.PartG.Valorisierung

/-!
# Parteispenden: Annahmeverbote, Höchstgrenzen und Rückabwicklung (§ 2 Z 5 und 5b, § 6 Abs 1a, 5, 6 und 7 PartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Parteiengesetz 2012 (PartG), BGBl. I Nr. 56/2012, § 2 (`NOR40279744`), § 6
(`NOR40269640`). Eine Abfrage mit `--datum 2030-01-01` liefert für beide Bestimmungen dieselben Dokumentnummern; eine kundgemachte künftige Fassung
gibt es nicht. Die Euro-Beträge der Schwellen nimmt das Modul aus `PartG.Valorisierung` (Verlautbarung von Statistik Austria, § 14 Abs 2 PartG),
nicht aus dem Gesetzestext, der nur die Ausgangswerte nennt.

Zitate:
* **§ 2 Z 5 PartG:** „Spende“: jede Zahlung, Sachleistung oder lebende Subvention (zur Verfügung gestelltes Personal), die natürliche oder juristische Personen a. einer politischen Partei, […] zur Unterstützung in ihrer Tätigkeit für ihre politische oder wahlwerbende Partei, ohne entsprechende Gegenleistung gewähren.
* **§ 2 Z 5b lit h PartG:** „Nicht als Spende anzusehen sind […] h. Einzelzuwendungen und Sachleistungen im Einzelfall im Wert von bis zu € 150,-“.
* **§ 6 Abs 1a Satz 1 PartG:** „Jede politische Partei im Sinne des § 2 Z 1 darf pro Kalenderjahr höchstens Spenden im Gesamtwert von € 750.000 annehmen.“
  **Satz 2:** „Diese Bestimmung gilt auch für neue, bisher nicht unter den sachlichen Geltungsbereich dieses Gesetzes gefallen seiende wahlwerbende Parteien, welche Statuten vor ihrem ersten Antreten zur Wahl eines allgemeinen Vertretungskörpers oder des Europäischen Parlaments hinterlegt haben, wobei jedoch für das erste Antreten bei einer Wahl im betreffenden Kalenderjahr das Doppelte dieses Betrages als Höchstgrenze gilt.“
  **Satz 3:** „Für bestehende politische Parteien im Sinne dieses Bundesgesetzes bzw. deren territoriale und nicht territoriale Teilorganisationen, die bei Wahlen zu einem Landtag antreten, in dem sie noch nicht vertreten sind, erhöht sich in diesem Kalenderjahr der Betrag gemäß erstem Satz um weitere € 200.000 je Landtagswahl, sofern die Spenden von Seiten des Spenders für Zwecke der Wahlwerbung im Rahmen des jeweiligen Landtags-Wahlkampfes zweckgewidmet und entsprechend verwendet werden.“
* **§ 6 Abs 5 PartG:** „Pro Spender, gleichgültig ob es sich dabei um eine juristische oder eine natürliche Person handelt, sind pro Kalenderjahr Spenden an eine politische Partei im Sinne des § 2 Z 1 nur in der Höhe von insgesamt € 7.500 zulässig. Für juristische Personen, die Tochtergesellschaften oder ähnliche Strukturen haben, gilt diese Höchstsumme pro Kalenderjahr insgesamt. Für neu antretende wahlwerbende Parteien iSd Abs. 1a dritter Satz gilt, dass die Höchstsumme das Fünffache beträgt. Für nicht im Landtag vertretene politische Parteien iSd Abs. 1a letzter Satz gilt, dass die Höchstsumme das Doppelte beträgt, sofern die Spenden vonseiten des Spenders für Zwecke der Wahlwerbung im Rahmen des jeweiligen Landtags-Wahlkampfes zweckgewidmet und entsprechend verwendet werden.“
* **§ 6 Abs 6 PartG:** „Politische Parteien, nahestehende Organisationen, Personenkomitees sowie Abgeordnete und Wahlwerber, die auf einem von einer politischen Partei eingebrachten Wahlvorschlag kandidiert haben, dürfen keine Spenden annehmen von: 1. parlamentarischen Klubs im Sinne des Klubfinanzierungsgesetzes 1985, BGBl. Nr. 156, und Landtagsklubs, […] 2. Rechtsträgern im Sinne des § 1 Abs. 2 Publizistikförderungsgesetzes 1984, BGBl. Nr. 369, und von Ländern geförderten Bildungseinrichtungen der Parteien, 3. öffentlich-rechtlichen Körperschaften, 4. gemeinnützigen Einrichtungen im Sinne des § 4a Abs. 2 Z 1 bis 3 Einkommensteuergesetz 1988, BGBl. Nr. 400, 5. Unternehmungen und Einrichtungen, an denen die öffentliche Hand direkt oder mit mindestens 10 vH indirekt beteiligt ist, 6. ausländischen natürlichen oder juristischen Personen, sowie juristischen Personen mit ausländischem wirtschaftlichem Eigentümer, sofern die Spende im Einzelfall € 500,- übersteigt, ausgenommen von dieser Beschränkung sind EU-Bürger mit Wohnsitz in Österreich, 7. natürlichen oder juristischen Personen, sofern es sich um eine Spende in bar handelt, die im Einzelfall den Betrag von € 500,- übersteigt, 8. anonymen Spendern, sofern die Spende im Einzelfall mehr als € 150,- beträgt, 9. natürlichen oder juristischen Personen, die erkennbar eine Spende eines nicht genannten Dritten weiterleiten wollen, sofern die Spende im Einzelfall mehr als € 150,- beträgt, 10. natürlichen oder juristischen Personen, die der Partei erkennbar in Erwartung oder als Gegenleistung eines bestimmten wirtschaftlichen oder rechtlichen Vorteils eine Spende gewähren wollen und 11. Dritten, die Spenden gegen ein von der Partei zu zahlendes Entgelt für diese Partei einwerben wollen.“
* **§ 6 Abs 7 PartG:** „Nach Abs. 1a und 5 unzulässige Spenden sind spätestens vier Monate nach Erhalt dem Spender rückzuerstatten. Wenn das nicht möglich ist, sind diese Spenden ebenso wie nach Abs. 6 unzulässige Spenden unverzüglich, mit sanktionsbefreiender Wirkung spätestens mit Einreichung des Rechenschaftsberichts für das betreffende Jahr, an den Rechnungshof weiterzuleiten.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PartG 2012 §6" --gericht Vwgh --text` (18 Treffer, die ersten zehn gelesen; alle zu § 6 in der Fassung vor BGBl. I Nr. 125/2022,
dort mit anderen Absatzzahlen: „§ 6 Abs 6“ heißt damals § 6 Abs 4 bis 6) und `--gericht Vfgh` (kein Treffer).
* **VwGH Ro 2021/03/0002** (ECLI:AT:VWGH:2022:RO2021030002.J02): „Nicht als Spende im Sinne des § 2 Z 5 PartG 2012 anzusehen ist jedenfalls die Parteienförderung im Sinne der Verfassungsbestimmung des § 3 PartG 2012“. Das Modell hat dafür keinen Schalter, weil die Parteienförderung nach § 3 keine Spende ist und gar nicht erst in `Spende` eingegeben wird.
* **VwGH Ro 2021/03/0002** (ECLI:AT:VWGH:2022:RO2021030002.J06): „§ 6 Abs. 6 Z 3 PartG 2012 statuiert kein an die öffentlich-rechtliche Körperschaft gerichtetes Verbot, Spenden zu gewähren. Diese Bestimmung richtet sich vielmehr an die politische Partei bzw. deren Gliederung, der damit untersagt wird, solche Spenden anzunehmen.“ Das Modell prüft deshalb die Annahme (`pruefe`), nicht das Geben.
* **VwGH Ro 2021/03/0002** (ECLI:AT:VWGH:2022:RO2021030002.J05): „Das die politische Partei (bzw. deren Gliederung) treffende Verbot der Annahme bestimmter Spenden gilt seit dem Inkrafttreten des PartG 2012 im Jahr 2012, wobei das Gesetz keine Beschränkung dahingehend enthält, dass es auf solche Vorteilsgewährungen nicht anzuwenden wäre, die durch die laufende Erfüllung bestehender Dauerschuldverhältnisse verwirklicht werden.“ Die Entscheidung betrifft § 6 Abs 6 Z 3 in der Fassung vor 2023; dass dieselbe Auslegung für Abs 6 heute gilt, ist Anwendung, nicht Rechtssatz.

## Befunde

* **Im Modell sind Spenden zwischen 150 und 180 Euro Spenden, aber nicht meldepflichtig; ob lit h mitwächst, ist offen (`bagatell_luecke_zur_meldeschwelle`):** § 2 Z 5b lit h nimmt Einzelzuwendungen „bis zu € 150,-“ aus dem Spendenbegriff, § 14 Abs 2 nennt „§ 2 Z 5“ unter den
  valorisierten Beträgen, doch die Verlautbarung führt dafür keine Zeile; die Meldeschwelle des § 6 Abs 2 steigt dagegen auf 180 Euro (2026). Das Modell rechnet lit h mit 150 Euro (Wortlaut); offen ist, ob lit h mitwächst.
  **Issue #153, teilweise (Normgeschichte und Materialien, entscheiden die Frage nicht):** (1) Der Verweis „§ 2 Z 5“ in § 14 Abs 2 stammt aus BGBl. I Nr. 55/2019 (die Fassung vom 8. 7. 2019, RIS `NOR40213794`, nennt ihn noch nicht): In der Fassung ab 9. 7. 2019 (RIS `NOR40215550`, `NOR40215557`) nahm § 2 Z 5 „Zuwendungen im Rahmen lokalpolitisch üblicher Veranstaltungen im Wert von bis zu 100 Euro pro Person und Veranstaltung“ aus dem Spendenbegriff aus, und § 14 Abs 2 lautete damals „Die Beträge in § 2 Z 5, § 4, § 6 Abs. 1a und 4 bis 6 sowie § 7 Abs. 1 und 2 vermindern oder erhöhen sich jährlich“. (2) Mit BGBl. I Nr. 125/2022 (Fassung ab 1. 1. 2023, RIS `NOR40245730`) steht der Betrag nicht mehr in Z 5, sondern als „150“ in Z 5b lit h; Z 5 enthält keinen Betrag mehr. Der Initiativantrag 2487/A (XXVII. GP), Z 37, ändert in § 14 Abs 2 die Wortfolge „und 4 bis 6“ in „, 2, 5 und 6“ (daneben fügt er die Aufrundung auf 5 Euro und die Verlautbarung ein); „§ 2 Z 5“ bleibt stehen. Die Erläuterungen nennen die Ausnahme als „§ 2 Z 5a lit. h“, das Gesetz führt sie als Z 5b lit h. Die Erläuterungen zu § 14 Abs 2 (1637 BlgNR XXVII. GP, Ausschussbericht) sagen nur, die Bestimmung werde „an die Änderungen des ParteienG angepasst“ und „sämtliche Beträge“ seien nach der Valorisierung auf 5 Euro aufzurunden; zu lit h steht dort nichts über eine Valorisierung. (3) Zu § 6 Abs 6 Z 8 und 9 sagen dieselben Erläuterungen, die Betragsgrenzen würden auf 150 Euro abgesenkt, „Damit entspricht die Höhe dem Grenzwert für Spenden“; die Grenzen der Z 8 und 9 und § 6 Abs 2 sind valorisiert (§ 14 Abs 2 nennt § 6 Abs 2 und 6). Das spricht dafür, dass der Gesetzgeber eine einheitliche Grenze meinte, ist aber Materialienlage und kein Gerichtsentscheid. Eine Entscheidung von VwGH, VfGH oder BVwG zu § 14 oder zu lit h findet sich im RIS nicht (Abfragen 9. 12. 2026; Entscheidungen des Unabhängigen Parteien-Transparenz-Senats stehen nicht im RIS). Ob die Verweisung „§ 2 Z 5“ lit h erfasst, ist damit Auslegung (Wortlaut: eher nein, weil Z 5 keinen Betrag mehr enthält und lit h in Z 5b steht; Zweck und Materialien: eher ja); das Modell bleibt beim Wortlaut.
* **Ein Verweis in § 6 Abs 5 passt nicht zum Wortlaut von Abs 1a (`PartG.Spenden.spenderGrenze`):** Abs 5 Satz 3 nennt für „neu antretende wahlwerbende Parteien“ den „Abs. 1a dritter Satz“; die neuen Parteien stehen aber im zweiten Satz, der dritte Satz betrifft den Landtagszuschlag. Das Modell folgt dem Sinn (neu antretend: Fünffaches).
* **Über der Gesamtgrenze und über dem Verbot: dieselbe Spende kann zweimal unzulässig sein (`abwicklung_verbot_vor_grenze`):** Abs 7 sieht für Grenzüberschreitung die Rückerstattung binnen vier Monaten vor, für Verbotsfälle die unverzügliche Weiterleitung an den Rechnungshof. Trifft beides zu, ordnet das Gesetz nicht an, was gilt; das Modell wählt die strengere Rechtsfolge (Rechnungshof). Das ist eine Lesart ohne Rechtsprechung.
* **Die Grenzen sind Jahressummen, die Verbote Einzelfallgrenzen (`verbot_einzelfall_nicht_summe`):** Für Barspenden, ausländische, anonyme und weitergeleitete Spenden zählt der Betrag der einzelnen Spende, nicht die Jahressumme des Spenders.

## Nicht modelliert

* Die Zurechnung zu der Summe der Spenden an die Partei, ihre nahestehenden Organisationen, Personenkomitees, Abgeordnete und Wahlwerber (Abs 1): `parteiSumme` ist eine Eingabe. Ebenso die Tochtergesellschaften des Spenders (Abs 5 Satz 2: die Summe) und die Bewertung von Sachleistungen (§ 2 Z 5a).
* Ob eine Zuwendung Mitgliedsbeitrag, Sponsoring oder Inserat und damit keine Spende ist (§ 2 Z 5b lit a bis g, i bis l, Z 6, 7); Eingabe ist eine echte Spende.
* Die Ausnahme der zulässigen Öffentlichkeitsarbeit von Klubs (Abs 6 Z 1 letzter Halbsatz) und die Landesgesetzgebung (Abs 10).
* Fristberechnung der vier Monate in Abs 7: das PartG regelt die Berechnung nicht; `rueckerstattungBis` rechnet als Monatsfrist ohne Verschiebung (Lesart, wie § 902 Abs 2 ABGB).
* Abs 8 (Weiterleitung an mildtätige Zwecke im Folgejahr), Abs 9 (Parteien ohne Rechenschaftspflicht); Abs 7 Satz 3 (für Parteien ohne Rechenschaftspflicht gilt die sanktionsbefreiende Wirkung der unaufgeforderten Weiterleitung bis 30. September des Folgejahres).
* § 2 Z 5b lit j: Der Verfassungsgerichtshof hat sie mit Erkenntnis vom 6. Oktober 2026 (G 136/2025-26) aufgehoben (Kundmachung BGBl. I Nr. 103/2026 vom 10. 11. 2026; Spruch Z 3: die aufgehobenen Bestimmungen sind nicht mehr anzuwenden); der RIS-Text vom 7. 12. 2026
  enthält lit j noch. Das Modell nimmt Mitgliedsbeiträge, Sponsoring usw. als Eingabe (`Spende` ist eine echte Spende), lit j berührt es nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.Spenden

open AustrianLawLean.Grundlagen
open AustrianLawLean.PartG.Valorisierung

/-- Eine einzelne Spende (§ 2 Z 5 PartG), beschrieben durch die Merkmale, an die § 6 Abs 6 anknüpft. Betrag in Cent im Einzelfall. -/
structure Spende where
  /-- Wert der Einzelspende in Cent (Sachleistungen nach § 2 Z 5a mit dem ersparten Wert). -/
  betrag : Nat
  /-- § 6 Abs 6 Z 1: Spender ist ein parlamentarischer Klub oder Landtagsklub (und es liegt keine zulässige Öffentlichkeitsarbeit vor). -/
  klub : Bool := false
  /-- § 6 Abs 6 Z 2: Rechtsträger nach § 1 Abs 2 Publizistikförderungsgesetz 1984 oder vom Land geförderte Bildungseinrichtung der Partei. -/
  publizistikRechtstraeger : Bool := false
  /-- § 6 Abs 6 Z 3: öffentlich-rechtliche Körperschaft. -/
  oeffentlichRechtlich : Bool := false
  /-- § 6 Abs 6 Z 4: gemeinnützige Einrichtung im Sinne des § 4a Abs 2 Z 1 bis 3 EStG 1988. -/
  gemeinnuetzig : Bool := false
  /-- § 6 Abs 6 Z 5: Unternehmung oder Einrichtung, an der die öffentliche Hand direkt oder mit mindestens 10 vH indirekt beteiligt ist. -/
  oeffentlicheHand : Bool := false
  /-- § 6 Abs 6 Z 6: ausländische natürliche oder juristische Person oder juristische Person mit ausländischem wirtschaftlichem Eigentümer. -/
  auslaendisch : Bool := false
  /-- § 6 Abs 6 Z 6 letzter Halbsatz: der ausländische Spender ist EU-Bürger mit Wohnsitz in Österreich. -/
  euBuergerMitWohnsitzInAT : Bool := false
  /-- § 6 Abs 6 Z 7: Spende in bar. -/
  bar : Bool := false
  /-- § 6 Abs 6 Z 8: anonymer Spender. -/
  anonym : Bool := false
  /-- § 6 Abs 6 Z 9: Spender will erkennbar eine Spende eines nicht genannten Dritten weiterleiten. -/
  weiterleitungNichtGenannterDritter : Bool := false
  /-- § 6 Abs 6 Z 10: Spende erkennbar in Erwartung oder als Gegenleistung eines wirtschaftlichen oder rechtlichen Vorteils. -/
  vorteilErwartet : Bool := false
  /-- § 6 Abs 6 Z 11: Dritter, der gegen ein von der Partei zu zahlendes Entgelt Spenden einwirbt. -/
  einwerbungGegenEntgelt : Bool := false
  deriving DecidableEq, Repr

/-- Die elf Verbotsgründe des § 6 Abs 6 PartG, nach den Ziffern. -/
inductive Verbotsgrund where
  | z1Klub | z2PublizistikRechtstraeger | z3OeffentlichRechtlich | z4Gemeinnuetzig | z5OeffentlicheHand
  | z6Ausland | z7Bar | z8Anonym | z9Weiterleitung | z10Vorteil | z11Einwerbung
  deriving DecidableEq, Repr

/-- § 6 Abs 6 PartG: alle Verbotsgründe, die auf die Spende zutreffen, mit den Schwellen `b` des Jahres (Z 6 bis 9: nur wenn die Spende im Einzelfall die Schwelle übersteigt;
    Z 6 nicht für EU-Bürger mit Wohnsitz in Österreich; Z 1 bis 5, 10 und 11 ohne Betragsgrenze). Eine leere Liste heißt: kein Verbotsgrund des Abs 6. -/
def verbotsgruende (b : Betraege) (s : Spende) : List Verbotsgrund :=
  [(s.klub, Verbotsgrund.z1Klub), (s.publizistikRechtstraeger, .z2PublizistikRechtstraeger),
   (s.oeffentlichRechtlich, .z3OeffentlichRechtlich), (s.gemeinnuetzig, .z4Gemeinnuetzig),
   (s.oeffentlicheHand, .z5OeffentlicheHand),
   (s.auslaendisch && !s.euBuergerMitWohnsitzInAT && decide (b.auslandSchwelle < s.betrag), .z6Ausland),
   (s.bar && decide (b.barSchwelle < s.betrag), .z7Bar),
   (s.anonym && decide (b.anonymSchwelle < s.betrag), .z8Anonym),
   (s.weiterleitungNichtGenannterDritter && decide (b.weiterleitungSchwelle < s.betrag), .z9Weiterleitung),
   (s.vorteilErwartet, .z10Vorteil), (s.einwerbungGegenEntgelt, .z11Einwerbung)].filterMap
    fun p => if p.1 then some p.2 else none

/-- Die Lage der Partei für die Höchstgrenzen des § 6 Abs 1a und Abs 5 PartG. -/
structure Lage where
  /-- § 6 Abs 1a Satz 2: neue wahlwerbende Partei im Kalenderjahr ihres ersten Antretens bei einer Wahl. -/
  erstesAntreten : Bool := false
  /-- § 6 Abs 1a Satz 3: Zahl der Landtagswahlen des Kalenderjahres, bei denen die Partei antritt, ohne im Landtag vertreten zu sein, und für die die Spenden zweckgewidmet und entsprechend verwendet werden. -/
  landtagZuschlaege : Nat := 0
  deriving DecidableEq, Repr

/-- § 6 Abs 1a PartG: die Gesamtgrenze der Spenden je Partei und Kalenderjahr in Cent: der Betrag des Jahres (Satz 1), beim ersten Antreten das Doppelte (Satz 2),
    dazu je Landtagswahl der Zuschlag (Satz 3). -/
def gesamtgrenze (b : Betraege) (l : Lage) : Nat :=
  (if l.erstesAntreten then 2 else 1) * b.spendenGesamt + l.landtagZuschlaege * b.landtagZuschlag

/-- § 6 Abs 5 PartG: die Höchstsumme je Spender und Kalenderjahr in Cent: der Betrag des Jahres (Satz 1); für neu antretende wahlwerbende Parteien das Fünffache (Satz 3,
    dessen Verweis auf Abs 1a „dritter Satz“ dem Sinn nach den zweiten Satz meint); für nicht im Landtag vertretene Parteien das Doppelte, wenn die Spenden zweckgewidmet sind und
    so verwendet werden (Satz 4; `zweckgewidmet`). -/
def spenderGrenze (b : Betraege) (l : Lage) (zweckgewidmet : Bool) : Nat :=
  b.spenderJahr * (if l.erstesAntreten then 5 else if 0 < l.landtagZuschlaege && zweckgewidmet then 2 else 1)

/-- Das Ergebnis der Prüfung einer Spende: die zutreffenden Verbotsgründe des Abs 6 und ob die Grenzen des Abs 5 und des Abs 1a überschritten sind. -/
structure Pruefung where
  verbote : List Verbotsgrund
  ueberSpendergrenze : Bool
  ueberGesamtgrenze : Bool
  deriving DecidableEq, Repr

/-- Prüfung einer Spende nach § 6 Abs 1a, 5 und 6 PartG mit den Beträgen `b` des Jahres. `spenderSumme` ist die Summe aller Spenden dieses Spenders im Kalenderjahr
    (Abs 5, einschließlich dieser Spende), `parteiSumme` die Summe aller Spenden an die Partei samt Zurechnung im Kalenderjahr (Abs 1a, Abs 1; einschließlich dieser Spende). -/
def pruefe (b : Betraege) (l : Lage) (zweckgewidmet : Bool) (s : Spende) (spenderSumme parteiSumme : Nat) : Pruefung where
  verbote := verbotsgruende b s
  ueberSpendergrenze := decide (spenderGrenze b l zweckgewidmet < spenderSumme)
  ueberGesamtgrenze := decide (gesamtgrenze b l < parteiSumme)

/-- Was mit einer Spende zu geschehen hat (§ 6 Abs 7 PartG). -/
inductive Abwicklung where
  /-- Zulässig: nichts zu tun. -/
  | keine
  /-- Nach Abs 1a oder Abs 5 unzulässig: binnen vier Monaten nach Erhalt dem Spender rückzuerstatten; wenn das nicht möglich ist, an den Rechnungshof weiterzuleiten. -/
  | rueckerstattenSonstRechnungshof
  /-- Nach Abs 6 unzulässig: unverzüglich, mit sanktionsbefreiender Wirkung spätestens mit Einreichung des Rechenschaftsberichts, an den Rechnungshof weiterzuleiten. -/
  | anRechnungshof
  deriving DecidableEq, Repr

/-- § 6 Abs 7 PartG: die Rechtsfolge einer Prüfung. Ein Verbotsgrund des Abs 6 führt zur Weiterleitung an den Rechnungshof, auch wenn zugleich eine Grenze überschritten ist (Lesart: das Gesetz
    sagt für das Zusammentreffen nichts). Nur eine Grenzüberschreitung führt zur Rückerstattung, sonst `keine`. -/
def abwicklung (p : Pruefung) : Abwicklung :=
  if p.verbote ≠ [] then .anRechnungshof
  else if p.ueberSpendergrenze || p.ueberGesamtgrenze then .rueckerstattenSonstRechnungshof
  else .keine

/-- § 6 Abs 7 Satz 1 PartG: spätestens vier Monate nach Erhalt ist rückzuerstatten. Monatsfrist mit Klemmregel (`Datum.plusMonate`); das PartG ordnet keine Fristberechnung an, das Modell rechnet
    ohne Verschiebung auf einen Werktag (Lesart). -/
def rueckerstattungBis (erhalten : Datum) : Datum := erhalten.plusMonate 4

/-- § 2 Z 5b lit h PartG: Einzelzuwendungen und Sachleistungen im Einzelfall im Wert von bis zu 150 Euro sind keine Spende (Wortlaut; ob der Betrag nach § 14 Abs 2 mitwächst, ist offen). -/
def keineSpendeBagatell (betrag : Nat) : Bool := decide (betrag ≤ 15000)

/-- Zulässig heißt genau: kein Verbotsgrund und keine Grenze überschritten. (ausgewiesen: entfaltet die Definition) -/
theorem abwicklung_keine_iff (p : Pruefung) :
    abwicklung p = .keine ↔ p.verbote = [] ∧ p.ueberSpendergrenze = false ∧ p.ueberGesamtgrenze = false := by
  unfold abwicklung
  by_cases h : p.verbote = []
  · simp [h]
  · simp [h]

/-- Ein Verbotsgrund des Abs 6 geht vor: Ist ein Verbotsgrund erfüllt, lautet die Rechtsfolge Weiterleitung an den Rechnungshof, gleichgültig, ob eine Grenze überschritten ist (Lesart). (ausgewiesen: entfaltet die Definition) -/
theorem abwicklung_verbot_vor_grenze (p : Pruefung) (h : p.verbote ≠ []) : abwicklung p = .anRechnungshof := by
  simp [abwicklung, h]

/-- Die Verbote nach Abs 6 Z 6 bis 9 knüpfen an die einzelne Spende an, nicht an die Jahressumme: Eine anonyme Barspende von 100 Euro ist nach Abs 6 nicht verboten, auch wenn der Spender im Jahr schon
    mehr gegeben hat (die Spendergrenze des Abs 5 ist davon getrennt zu prüfen). Die Verbotsliste hängt von Summen nicht ab (`pruefe` setzt die Summen nur in die Grenzen ein). (ausgewiesen: entfaltet die Definition) -/
theorem verbot_einzelfall_nicht_summe (b : Betraege) (l : Lage) (z : Bool) (s : Spende) (a a' c c' : Nat) :
    (pruefe b l z s a c).verbote = (pruefe b l z s a' c').verbote := rfl

/-- Mehr Spenden desselben Spenders im Jahr machen die Überschreitung der Spendergrenze nie rückgängig: Ist sie bei einer Summe überschritten, so auch bei jeder größeren. -/
theorem spendergrenze_mono (b : Betraege) (l : Lage) (z : Bool) (s : Spende) {a a' : Nat} (c : Nat) (h : a ≤ a')
    (hu : (pruefe b l z s a c).ueberSpendergrenze = true) : (pruefe b l z s a' c).ueberSpendergrenze = true := by
  simp only [pruefe, decide_eq_true_eq] at hu ⊢
  omega

/-- Beim ersten Antreten verdoppelt sich die Gesamtgrenze (Satz 2) und verfünffacht sich die Spendergrenze (Abs 5 Satz 3, ohne Zweckwidmung für Landtagswahlen). (ausgewiesen: entfaltet die Definition) -/
theorem erstes_antreten (b : Betraege) :
    gesamtgrenze b { erstesAntreten := true } = 2 * b.spendenGesamt ∧
    spenderGrenze b { erstesAntreten := true } false = 5 * b.spenderJahr := by
  simp [gesamtgrenze, spenderGrenze, Nat.mul_comm]

/-- Der Landtagszuschlag erhöht die Gesamtgrenze je Wahl um den Zuschlag und lässt die Grenze nie sinken. -/
theorem gesamtgrenze_zuschlag_mono (b : Betraege) (e : Bool) {n m : Nat} (h : n ≤ m) :
    gesamtgrenze b { erstesAntreten := e, landtagZuschlaege := n } ≤ gesamtgrenze b { erstesAntreten := e, landtagZuschlaege := m } := by
  simp only [gesamtgrenze]
  have := Nat.mul_le_mul_right b.landtagZuschlag h
  omega

/-! ## Beispiele (Beträge des Jahres 2026 aus `PartG.Valorisierung.betraege2026`, 580 Euro Barschwelle, 180 Euro anonym, 9 900 Euro je Spender, 989 435 Euro je Partei) -/

/-- Eine Barspende von 600 Euro ist über der Schwelle von 580 Euro verboten (Z 7), eine von 500 Euro nicht; die gleiche Spende unbar ist zulässig. -/
theorem bar_beispiel :
    verbotsgruende betraege2026 { betrag := 60000, bar := true } = [.z7Bar] ∧
    verbotsgruende betraege2026 { betrag := 50000, bar := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 60000 } = [] := by
  decide

/-- Eine anonyme Spende von 200 Euro ist verboten (Z 8: über 180 Euro), eine von 170 Euro nicht. Eine ausländische Spende von 1 000 Euro ist verboten (Z 6),
    außer der Spender ist EU-Bürger mit Wohnsitz in Österreich. Ein Klub oder eine öffentlich-rechtliche Körperschaft darf auch mit 10 Euro nicht spenden (Z 1, Z 3). -/
theorem verbote_beispiele :
    verbotsgruende betraege2026 { betrag := 20000, anonym := true } = [.z8Anonym] ∧
    verbotsgruende betraege2026 { betrag := 17000, anonym := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 100000, auslaendisch := true } = [.z6Ausland] ∧
    verbotsgruende betraege2026 { betrag := 100000, auslaendisch := true, euBuergerMitWohnsitzInAT := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 1000, klub := true, oeffentlichRechtlich := true } = [.z1Klub, .z3OeffentlichRechtlich] := by
  decide

/-- Zulässig: 5 000 Euro eines Spenders in einem Jahr, Summe der Partei 100 000 Euro. Rückerstattung: Der Spender hat im Jahr 12 000 Euro gegeben (über 9 900 Euro). Weiterleitung:
    eine Spende eines Klubs. Alle drei Rechtsfolgen kommen vor. -/
theorem abwicklung_beispiele :
    abwicklung (pruefe betraege2026 {} false { betrag := 500000 } 500000 10000000) = .keine ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 500000 } 1200000 10000000) = .rueckerstattenSonstRechnungshof ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 1000, klub := true } 1000 10000000) = .anRechnungshof := by
  decide

/-- Die Gesamtgrenze 2026: 989 435 Euro. Überschreitung durch die Summe 1 000 000 Euro ist über der Grenze (`ueberGesamtgrenze`); die Grenze beim ersten Antreten ist das Doppelte (1 978 870 Euro) und lässt 1 000 000 Euro zu. -/
theorem gesamtgrenze_beispiele :
    gesamtgrenze betraege2026 {} = 98943500 ∧
    (pruefe betraege2026 {} false { betrag := 1000 } 1000 100000000).ueberGesamtgrenze = true ∧
    (pruefe betraege2026 { erstesAntreten := true } false { betrag := 1000 } 1000 100000000).ueberGesamtgrenze = false ∧
    gesamtgrenze betraege2026 { erstesAntreten := true } = 197887000 := by
  decide

/-- Zwischen 150 und 180 Euro: Eine Einzelspende von 160 Euro ist eine Spende (nicht mehr unter lit h) und noch unter der Meldeschwelle 2026 (180 Euro). -/
theorem bagatell_luecke_zur_meldeschwelle :
    keineSpendeBagatell 15000 = true ∧ keineSpendeBagatell 16000 = false ∧ betraege2026.meldeschwelle = 18000 ∧
    16000 ≤ betraege2026.meldeschwelle := by
  decide

/-- Rückerstattung: Eine am 31. Oktober 2026 erhaltene Spende ist bis 28. Februar 2027 (Klemmregel) rückzuerstatten. -/
theorem rueckerstattung_beispiel :
    rueckerstattungBis ⟨2026, 10, 31⟩ = ⟨2027, 2, 28⟩ := by
  decide

end AustrianLawLean.PartG.Spenden
