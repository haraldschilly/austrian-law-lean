import AustrianLawLean.FMGwG.Meldung
import AustrianLawLean.FMGwG.Sorgfaltspflichten
import AustrianLawLean.Grundlagen.Fristende

/-!
# Sparbuch: Sparurkunde, Losungswort, Legitimation, Verlust, Zinsen, Bindung und Verjährung (§§ 31, 32 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 31 (`NOR40189823`), § 32 (`NOR40189824`).

Das FM-GwG (`FMGwG.Sorgfaltspflichten`, `FMGwG.Meldung`) steuert die Identifizierung und die Meldung bei.

Zitate:
* **§ 31 BWG:**
  * § 31 Abs 1 Satz 1: „Spareinlagen sind Geldeinlagen bei Kreditinstituten, die nicht dem Zahlungsverkehr, sondern der Anlage dienen und als solche nur gegen die Ausfolgung von besonderen Urkunden (Sparurkunden) entgegengenommen werden dürfen.“
  * § 31 Abs 1 Satz 2: „Sparurkunden können auf eine bestimmte Bezeichnung, insbesondere auf den Namen des gemäß den Bestimmungen des Finanzmarkt-Geldwäschegesetzes (FM-GwG), BGBl. I Nr. 118/2016, identifzierten Kunden lauten, die Verwendung anderer Namen als des gemäß den Bestimmungen des FM-GwG identifizierten Kunden ist jedenfalls unzulässig.“
  * § 31 Abs 2 Satz 1: „Sparurkunden dürfen ausschließlich von den zum Spareinlagengeschäft berechtigten Kreditinstituten ausgegeben werden.“
  * § 31 Abs 2 Satz 2: „Nur für diese Urkunden ist es erlaubt, die Bezeichnung … Sparbuch … , … Sparbrief … oder eine Wortverbindung, die den Bestandteil … spar … enthält, zu führen.“
  * § 31 Abs 2 Satz 3: „Die Bezeichnung … Sparkassenbuch … bleibt ausschließlich den von den dem Fachverband der Sparkassen als ordentliche Mitglieder angehörenden Kreditinstituten ausgegebenen Sparurkunden vorbehalten.“
  * § 31 Abs 2 Satz 4: „Die Ausgabe von Sparurkunden unter einer Bezeichnung, welche die Bestandteile … spar … oder … Sparkasse … in Verbindung mit dem Wort … Post … enthält, bleibt ausschließlich der Österreichischen Postsparkasse vorbehalten.“
  * § 31 Abs 3 Satz 1: „Bei Spareinlagen, deren Guthabenstand weniger als 15 000 Euro oder Euro-Gegenwert beträgt, und die nicht auf den Namen des gemäß den Bestimmungen des FM-GwG identifizierten Kunden lauten, muss der Vorbehalt gemacht werden, dass Verfügungen über die Spareinlage nur gegen Angabe eines von ihm bestimmten Losungswortes vorgenommen werden dürfen.“
  * § 31 Abs 3 Satz 2: „Dieser Vorbehalt ist in der Sparurkunde und in den Aufzeichnungen des Kreditinstitutes zu vermerken.“
  * § 31 Abs 3 Satz 3: „Wurde der Vorbehalt durch Angabe eines Losungswortes gemacht, so hat der Vorleger der Sparurkunde bei Verfügungen das Losungswort anzugeben oder, wenn er hiezu nicht imstande ist, sein Verfügungsrecht über die Spareinlage nachzuweisen.“
  * § 31 Abs 3 Satz 4: „§ 5 Z 3 FM-GwG bleibt unberührt.“
  * § 31 Abs 3 Satz 5: „Über eine Spareinlage, die von Todes wegen erworben worden ist, kann ohne Angabe des Losungswortes verfügt werden; dasselbe gilt für den Fall der Vorlage der Sparurkunde im Zuge einer gerichtlichen oder verwaltungsbehördlichen Zwangsvollstreckung.“
  * § 31 Abs 4: „Ein Kreditinstitut, dem der Verlust einer Sparurkunde unter Angabe des Namens, der Anschrift und des Geburtsdatums des Verlustträgers gemeldet worden ist, hat den behaupteten Verlust in den Aufzeichnungen zu der betreffenden Spareinlage zu vermerken und darf innerhalb von vier Wochen nach einer solchen Meldung keine Auszahlung aus der Spareinlage leisten.“
  * § 31 Abs 5: „Nach dem 30. Juni 2002 dürfen Sparurkunden, für die noch keine Identitätsfeststellung gemäß den Bestimmungen des FM-GwG erfolgt ist, nicht rechtsgeschäftlich übertragen oder erworben werden.“
* **§ 32 BWG:**
  * § 32 Abs 1: „Jede Einzahlung auf eine Spareinlage und jede aus einer Spareinlage geleistete Auszahlung sind auf der Sparurkunde zu vermerken.“
  * § 32 Abs 2 Satz 1: „Auszahlungen aus einer Spareinlage dürfen nur gegen Vorlage der Sparurkunde geleistet werden.“
  * § 32 Abs 2 Satz 2: „Einzahlungen auf eine Spareinlage dürfen auch dann entgegengenommen werden, wenn die Sparurkunde nicht gleichzeitig vorgelegt wird.“
  * § 32 Abs 2 Satz 3: „Die Einzahlung ist bei der nächsten Vorlage der Sparurkunde in dieser zu vermerken.“
  * § 32 Abs 3 Satz 1: „Über Spareinlagen darf durch Überweisung - ausgenommen in Fällen, in denen der aus der Spareinlage Berechtigte verstorben, minderjährig oder sonst pflegebefohlen ist und das Abhandlungs-, Vormundschafts- oder Pflegschaftsgericht dies anordnet - oder durch Scheck nicht verfügt werden.“
  * § 32 Abs 3 Satz 2: „Dagegen ist eine Überweisung auf eine Spareinlage zulässig.“
  * § 32 Abs 4 Satz 1: „Unbeschadet eines Verfügungsvorbehalts gemäß § 31 Abs. 3 und unbeschadet § 5 Z 3 FM-GwG ist das Kreditinstitut zur Auszahlung gegen Vorlage der Sparurkunde und nach Maßgabe der folgenden Z 1 bis 3 berechtigt:“
  * § 32 Abs 4 Z 1: „Bei Spareinlagen, deren Guthabenstand weniger als 15 000 Euro oder Euro-Gegenwert beträgt, und die nicht auf den Namen des gemäß den Bestimmungen des FM-GwG identifizierten Kunden lauten, darf gegen Nennung des Losungswortes an den gemäß § 6 Abs. 1 Z 1 FM-GwG identifizierten Vorleger der Sparurkunde ausbezahlt werden;“
  * § 32 Abs 4 Z 2: „bei Spareinlagen, deren Guthabenstand mindestens 15 000 Euro oder Euro-Gegenwert beträgt, oder die auf den Namen des gemäß den Bestimmungen des FM-GwG identifizierten Kunden lauten, darf nur an den gemäß den Bestimmungen des FM-GwG identifizierten Kunden ausbezahlt werden;“
  * § 32 Abs 4 Z 3: „bei Spareinlagen, die nicht auf den Namen des gemäß den Bestimmungen des FM-GwG identifizierten Kunden lauten, und deren Guthabenstand seit der letzten Vorlage der Sparurkunde 15 000 Euro oder Euro-Gegenwert ausschließlich auf Grund von Zinsgutschriften erreicht oder überschritten hat, darf bei der ersten auf die Erreichung oder Überschreitung folgenden Vorlage der Sparurkunde gegen Nennung des Losungswortes an den gemäß § 6 Abs. 1 Z 1 FM-GwG identifizierten Vorleger der Sparurkunde ausbezahlt werden; ein Erreichen oder Überschreiten der Grenze ausschließlich auf Grund von Zinsgutschriften liegt in diesem Sinne dann vor, wenn seit der letzten Vorlage der Sparurkunde keine Überweisungsgutschriften erfolgt sind, die insgesamt ein Erreichen oder Überschreiten der genannten Grenze bewirken.“
  * § 32 Abs 4 Schlussteil: „Die Auszahlung nach vorstehenden Bestimmungen ist nur zulässig, wenn nicht eine Meldung über den Verlust der Sparurkunde, ein behördliches Verbot oder eine behördliche Sperre die Auszahlung hemmt.“
  * § 32 Abs 5 Satz 1: „Spareinlagen sind - sofern nicht innerhalb eines Kalenderjahres eine volle Auszahlung der Spareinlage stattfindet - mit dem Ende des Kalenderjahres abzuschließen (Abschlußtermin).“
  * § 32 Abs 5 Satz 2: „Auf Sparbriefe ist dies nicht anzuwenden.“
  * § 32 Abs 6 Satz 1: „Der für eine Spareinlage geltende Jahreszinssatz und die Entgelte, die allenfalls für Dienstleistungen im Zusammenhang mit Spareinlagen verlangt werden, sind in der Sparurkunde an auffallender Stelle ersichtlich zu machen.“
  * § 32 Abs 6 Satz 2: „Jede Änderung des Jahreszinssatzes ist unter Angabe des Tages, von dem an sie in Kraft tritt, bei der nächsten Vorlage der Sparurkunde in dieser zu vermerken.“
  * § 32 Abs 6 Satz 3: „Der geänderte Jahreszinssatz gilt vom Tage des Inkrafttretens an, ohne daß es einer Kündigung durch das Kreditinstitut bedarf.“
  * § 32 Abs 7 Satz 1: „Die Verzinsung der Einzahlungen auf Spareinlagen beginnt mit dem Wertstellungstag (§ 37), wobei der Monat zu 30 und das Jahr zu 360 Tagen zu rechnen ist.“
  * § 32 Abs 7 Satz 2: „Beträge, die innerhalb von 14 Tagen nach Einzahlung wieder abgehoben werden, sind nicht zu verzinsen, wobei Auszahlungen aus Spareinlagen stets zu Lasten der zuletzt einbezahlten Beträge zu erfolgen haben.“
  * § 32 Abs 7 Satz 3: „Bei Auszahlungen aus Spareinlagen sind die Zinsen für den ausbezahlten Betrag bis einschließlich dem der Auszahlung vorangegangenen Kalendertag zu berechnen.“
  * § 32 Abs 8 Satz 1: „Spareinlagen können auf eine bestimmte Laufzeit gebunden werden.“
  * § 32 Abs 8 Satz 2: „Vor Fälligkeit geleistete Zahlungen sind als Vorschüsse zu behandeln und zu verzinsen.“
  * § 32 Abs 8 Satz 3: „Für diese Vorschüsse ist 1 vT pro vollem Monat für die nicht eingehaltene Bindungsdauer zu berechnen.“
  * § 32 Abs 8 Satz 4: „Es ist jedoch an Vorschußzinsen nicht mehr zu berechnen, als insgesamt an Habenzinsen auf den hereingekommenen Betrag vergütet wird, wobei auch bereits ausbezahlte Habenzinsen des Vorjahres im erforderlichen Ausmaß rückzuverrechnen sind, wenn die Habenzinsen des laufenden Jahres nicht ausreichen.“
  * § 32 Abs 8 Satz 5: „Laufzeitbindungen können nach dem 30. Juni 2002 nur dann vereinbart werden, wenn zuvor die Identitätsfeststellung gemäß den Bestimmungen des FM-GwG erfolgt ist.“
  * § 32 Abs 9 Satz 1: „Für die Verjährung von Forderungen aus Spareinlagen gelten die allgemeinen Verjährungsvorschriften.“
  * § 32 Abs 9 Satz 2: „Zinsen für Spareinlagen verjähren wie Einlagen.“
  * § 32 Abs 9 Satz 3: „Die Verjährung wird durch jede Zinsenzuschreibung in der Sparurkunde sowie durch jede Einzahlung oder Auszahlung unterbrochen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze, erste 100 Treffer): Justiz „BWG §31“ (20 Treffer, alle gelesen), „BWG §32“ (0 Treffer bei dieser Abfrage; frühere Abfrage fand RS zu § 32 Abs 4, siehe unten); VwGH „BWG §31“ (2 Rechtssätze zu 2013/17/0242).
* **OGH RS0010936 (zum KWG, Fassung vor dem BWG):** »Daraus ergibt sich, daß der Aussteller eines Sparbuches mit Losungswort das Guthaben auch dann auszahlen muß, wenn der Präsentant zwar das vereinbarte Losungswort nicht angeben kann, weil er es z.B. vergessen hat oder seine darüber geführten schriftlichen Aufzeichnungen verloren gegangen sind, er aber auf andere Weise seine materielle Berechtigung, über das Guthaben zu verfügen, nachweist«. Heute § 31 Abs 3 Satz 3 BWG.
* **OGH RS0127716 (4 Ob 170/11w):** »Nennt der sich identifizierende Vorleger eines nicht auf Namen lautenden Kleinbetragssparbuchs iSv § 31 Abs 3 BWG das Losungswort, so obliegt dem Kreditinstitut der Beweis, dass der Vorleger mangels Rechtsnachfolge oder Vollmacht nicht zur Geltendmachung des Rückzahlungsanspruchs berechtigt ist.« (Die Beweislast ist nicht modelliert.)
* **OGH RS0133006 (4 Ob 209/19t):** »Sowohl der materiell Berechtigte als auch die Personen, die das Sparbuch unter Nennung des Losungswortes vorlegen, haben gegen die Bank - nach Identifizierung ihrer Identität - einen direkten vertraglichen Anspruch auf Auszahlung.«
* **OGH RS0127717:** »Ein Kreditinstitut kann gegen den fälligen Rückzahlungsanspruch aus einem Sparbuch aufrechnen, wenn dies vertraglich vereinbart war oder der Kunde bei Abschluss des Spareinlagenvertrags mit dem Bestehen von Gegenforderungen rechnen musste.« (Nicht modelliert.)
* **OGH RS0102511:** »Bei Inhabersparurkunden kann sich als Gläubiger nur deren Präsentant ausweisen. Daher ist auch eine Auskunftserteilung an die Vorlage der Urkunde gebunden.« (Siehe `BWG/Bankgeheimnis`.)
* **OGH RS0125503 (5 Ob 138/09v):** Eine Zinsanpassungsklausel in AGB, die bei Spareinlagen eine Nullverzinsung ermöglicht, ist gröblich benachteiligend (AGB-Kontrolle, nicht modelliert).
* **VwGH 2013/17/0242:** »Für die Begründung einer Spareinlage ist jedoch die Ausfolgung einer Sparurkunde konstitutiv.«
* **OGH RS0122157 (10 Ob 61/07d, ECLI:AT:OGH0002:2007:RS0122157):** »Beim Verbot der Auszahlung an einen anderen als den erstidentifizierten Sparbuchinhaber gemäß § 32 Abs 4 Z 2 BWG handelt es sich jedenfalls um eine gesetzliche Bestimmung, welche die Berechtigung der Bank zur (schuldbefreienden) Zahlung regelt.« Und: »Auszahlungen an den (wirklichen) Vertreter des identifizierten Kunden sind daher in Übereinstimmung mit den allgemeinen Grundsätzen des Privatrechtes und § 1424 ABGB wirksam.« (siehe Spannungen).
* **OGH RS0122474 (9 Ob 108/06g, ECLI:AT:OGH0002:2007:RS0122474):** »Der Schutzzweck des § 32 Abs 4 Z 2 BWG bzw § 40 Abs 1 BWG ist in der Verhinderung von Geldwäsche und Terrorismusfinanzierung zu sehen, nicht aber darin, zivilrechtliche Schranken zu Gunsten des einen oder anderen Anspruchswerbers auf ein Sparkonto aufzustellen. Die Regelung versteht sich daher nicht als Übertragungsverbot.«
* **OGH RS0127419 (2 Ob 204/10d, ECLI:AT:OGH0002:2011:RS0127419):** »Haben die Vertragspartner keine Bindung der Spareinlage für eine bestimmt Frist vereinbart, so kann der Kunde seinen Rückzahlungsanspruch jederzeit geltend machen. Der Anspruch wird mit der Vorlage der Sparurkunde zur sofortigen Auszahlung fällig gestellt.« Das Modell fragt deshalb nicht nach einer Kündigung, sondern nach der Vorlage.

## Spannungen

### Auszahlung an den Vertreter des identifizierten Kunden trotz „nur an den … identifizierten Kunden“
**Art:** Ergänzung

**Wortlaut:** § 32 Abs 4 Z 2 BWG „darf nur an den gemäß den Bestimmungen des FM-GwG identifizierten Kunden ausbezahlt werden“ (`NOR40189824`)

**Rechtsprechung:** OGH 10 Ob 61/07d, RS0122157: „Der Wortlaut des Auszahlungsverbotes des § 32 Abs 4 Z 2 BWG steht einer Auszahlung an einen - mit einer banküblichen Vollmacht oder einem sonstigen Nachweis einer Vertretungsmacht ausgestatteten - Bevollmächtigten des Kunden nicht entgegen.“

**Modell:** Das Modell folgt der Rechtsprechung: `auszahlung` lässt die Auszahlung auch an den bevollmächtigten Vertreter zu (Feld `vorlegerVertreter`), `auszahlungWortlaut` rechnet nach dem bloßen Wortlaut (nur an den Kunden); `vertreter_unterschied` zeigt den Unterschied an einem Beispiel. Die Anscheinsvollmacht und die Pflicht des Vertreters, sich zu identifizieren, sind nicht modelliert.

## Befunde

* **Losungswort vergessen (`bwg_sparbuch_ohne_losungswort`):** Bei einem kleinen Sparbuch ohne Namen ist das Losungswort nicht das letzte Wort: Wer sich ausweist und sein Verfügungsrecht anders nachweist, bekommt ausbezahlt; Erben und Zwangsvollstreckung brauchen es nicht (§ 31 Abs 3 Satz 3 und 5). Das Modell hatte diese Wege früher als nicht berechtigt gerechnet.
* **Losungswort nur bei kleinen, nicht namentlichen Sparbüchern (`losungswort_nur_unter_15000_oder_zinsen`):** Gegen Nennung des Losungswortes wird nur ausbezahlt, wenn das Sparbuch nicht auf den Namen des identifizierten Kunden lautet und das Guthaben unter 15 000 Euro liegt (Z 1) oder die Schwelle seit der letzten Vorlage nur durch Zinsgutschriften erreicht wurde (Z 3). Ab 15 000 Euro (ohne Zinsfall) nur an den identifizierten Kunden.
* **Hemmung geht vor (`hemmung_geht_vor`):** Eine Verlustmeldung, ein behördliches Verbot oder eine behördliche Sperre hemmt die Auszahlung; nach einer Verlustmeldung ist vier Wochen keine Auszahlung zulässig (`verlustmeldung_vier_wochen`).
* **Zinsen: Monat 30, Jahr 360 (`bwg_zinsen_beispiel`, `innerhalb_14_tage_keine_zinsen`):** Auf 10 000 Euro zu 2 vH Jahreszins sind für 90 Tage 50 Euro Zinsen; was innerhalb von 14 Tagen wieder abgehoben wird, wird nicht verzinst.
* **Ausgewiesen:** `ohne_urkunde_keine_auszahlung` und `hemmung_geht_vor` entfalten die Reihenfolge der Prüfung in `auszahlungMit`; `bwg_zinsen_beispiel` und `vorschusszinsen_beispiel` sind Rechenbeispiele.
* **Vorschusszinsen (`vorschusszinsen_le_habenzinsen`, `vorschusszinsen_beispiel`):** 1 vT je vollem Monat der nicht eingehaltenen Bindung, nie mehr als die Habenzinsen.

**Annahmen:** Die COVID-Fristenunterbrechung 2020 ist nicht eingerechnet. Beträge in Cent, Zinssätze in Basispunkten (1 vH gleich 100). Die Zinsen werden auf ganze Cent abgerundet (Lesart). Die Tage der Zinsrechnung zählt der Aufrufer nach der 30/360-Regel (`tage30360`: Tag 31 gilt wie 30, keine Sonderregel für das Februarende; Lesart). „Innerhalb von 14 Tagen nach Einzahlung“ schließt den vierzehnten Tag ein. Die Vier-Wochen-Sperre zählt 28 Tage vom Tag der Meldung (Lesart). „Volle Monate“ sind Monate vom Auszahlungstag bis höchstens zur Fälligkeit, am Monatsende mit dem letzten Tag (Lesart). Bei der Verjährung wird die allgemeine Frist von 30 Jahren (§ 1478 ABGB) angenommen; fällt ihr letzter Tag auf ein Wochenende, bleiben beide Lesarten offen. Ohne Losungswort wird wie mit ihm nur an den identifizierten Vorleger ausbezahlt (§ 32 Abs 4 Z 1 in Verbindung mit § 31 Abs 3; Lesart).

## Nicht modelliert

* @nicht-modelliert 10004827/p32/abs1: Vermerk jeder Ein- und Auszahlung in der Sparurkunde; eine Pflicht ohne weitere Voraussetzung.
* @nicht-modelliert 10004827/p32/abs2/satz2: Einzahlungen dürfen auch ohne gleichzeitige Vorlage der Sparurkunde angenommen werden; keine Voraussetzung zu prüfen.
* @nicht-modelliert 10004827/p32/abs2/satz3: Nachtrag bei der nächsten Vorlage.
* @nicht-modelliert 10004827/p31/abs3/satz4: Vorbehalt zugunsten des § 5 Z 3 FM-GwG; dort gerechnet (`FMGwG.Sorgfaltspflichten`).
* Die Einlagensicherung für das Sparbuch (siehe `ESAEG.Deckung`), die Anscheinsvollmacht (RS0122157), die Beweislast (RS0127716, RS0102509), die Aufrechnung (RS0127717) und die Rechtsfolgen einer Zahlung an den falschen Vorleger.
* Der zweite Halbsatz des § 32 Abs 7 Satz 2 (Auszahlungen stets zu Lasten der zuletzt einbezahlten Beträge): Die Zinsrechnung bekommt `tageBisAbhebung` und den Betrag vom Aufrufer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 32 BWG, OGH RS0122157, RS0127716, RS0010936 | `bwg_sparbuch_ohne_losungswort`, `ab_15000_nur_identifizierter_kunde`, `hemmung_geht_vor`, `bwg_sparurkunde`, `bwg_spar_verfuegung`, `bwg_spar_verjaehrung`

namespace AustrianLawLean.BWG.Sparbuch

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung

/-- Das Sparbuch, um das es geht. Alle Felder sind Angaben des Aufrufers. -/
structure Sparurkunde where
  /-- Guthabenstand in Cent. -/
  guthabenCent : Nat
  /-- Das Sparbuch lautet auf den Namen des gemäß FM-GwG identifizierten Kunden. -/
  namentlich : Bool
  deriving DecidableEq, Repr

/-- Die Vorlage der Sparurkunde bei der Auszahlung. Alle Felder sind Angaben des Aufrufers. -/
structure Vorlage where
  /-- Die Sparurkunde wird vorgelegt (§ 32 Abs 2 Satz 1). -/
  urkundeVorgelegt : Bool
  /-- Der Vorleger ist gemäß § 6 Abs 1 Z 1 FM-GwG identifiziert. -/
  vorlegerIdentifiziert : Bool
  /-- Der Vorleger ist der gemäß FM-GwG identifizierte Kunde selbst. -/
  vorlegerIstKunde : Bool
  /-- Der Vorleger ist ein bevollmächtigter Vertreter des identifizierten Kunden (mit bankblicher Vollmacht oder sonstigem Nachweis der Vertretungsmacht). -/
  vorlegerVertreter : Bool
  /-- Das Losungswort wird genannt. -/
  losungswortGenannt : Bool
  /-- Eine Verlustmeldung, ein behördliches Verbot oder eine behördliche Sperre hemmt die Auszahlung (§ 32 Abs 4 letzter Satz);
      eine Verlustmeldung nur innerhalb der vier Wochen des § 31 Abs 4 (siehe `verlustmeldungSperreBis`), danach setzt der Aufrufer `false`. -/
  hemmung : Bool
  /-- § 32 Abs 4 Z 3: Das Guthaben hat seit der letzten Vorlage 15 000 Euro ausschließlich durch Zinsgutschriften erreicht; es ist die erste Vorlage danach. -/
  schwelleNurDurchZinsen : Bool
  /-- Der Vorleger, der das Losungswort nicht nennen kann, weist sein Verfügungsrecht über die Spareinlage nach (§ 31 Abs 3 Satz 3). -/
  verfuegungsrechtNachgewiesen : Bool
  /-- Die Spareinlage wurde von Todes wegen erworben (§ 31 Abs 3 Satz 5). -/
  vonTodesWegen : Bool
  /-- Die Sparurkunde wird im Zuge einer gerichtlichen oder verwaltungsbehördlichen Zwangsvollstreckung vorgelegt (§ 31 Abs 3 Satz 5). -/
  zwangsvollstreckung : Bool
  deriving DecidableEq, Repr

/-- Wie wird ausbezahlt? Ehrlicher Ergebnistyp: „nicht berechtigt“ ist nicht „berechtigt“. -/
inductive Auszahlung where
  /-- § 32 Abs 4 Z 1 oder Z 3: Auszahlung gegen Nennung des Losungswortes an den identifizierten Vorleger. -/
  | gegenLosungswort
  /-- § 32 Abs 4 Z 2: Auszahlung nur an den identifizierten Kunden (nach der Rechtsprechung auch an seinen bevollmächtigten Vertreter). -/
  | anIdentifiziertenKunden
  /-- § 31 Abs 3 Satz 3 und 5: Auszahlung ohne Losungswort, weil das Verfügungsrecht nachgewiesen ist, die Einlage von Todes wegen
      erworben wurde oder eine Zwangsvollstreckung läuft. -/
  | ohneLosungswort
  /-- Die Voraussetzungen der Z 1 bis 3 sind nicht erfüllt (Vorleger nicht identifiziert, Losungswort fehlt oder falscher Vorleger). -/
  | nichtBerechtigt
  /-- § 32 Abs 4 letzter Satz: Verlustmeldung, behördliches Verbot oder Sperre hemmt die Auszahlung. -/
  | gehemmt
  /-- § 32 Abs 2 Satz 1: Ohne Vorlage der Sparurkunde keine Auszahlung. -/
  | keineSparurkunde
  deriving DecidableEq, Repr

/-- Schwelle des § 31 Abs 3 und § 32 Abs 4 BWG: 15 000 Euro, in Cent. -/
def schwelleCent : Nat := 1500000

/-- Berechtigung zur Auszahlung nach § 32 Abs 2 und 4 BWG und § 31 Abs 3.
    * @key 10004827/p32/abs2/satz1
    * @key 10004827/p32/abs4/satz1
    * @key 10004827/p32/abs4/z1
    * @key 10004827/p32/abs4/z2
    * @key 10004827/p32/abs4/z3
    * @key 10004827/p32/abs4/s1
    * @key 10004827/p31/abs3/satz3
    * @key 10004827/p31/abs3/satz5 `vertreterZulaessig` wählt, ob der bevollmächtigte Vertreter wie der Kunde behandelt wird (Rechtsprechung,
    OGH RS0122157; `true`) oder nur der Kunde selbst (bloßer Wortlaut; `false`). -/
def auszahlungMit (vertreterZulaessig : Bool) (s : Sparurkunde) (v : Vorlage) : Auszahlung :=
  if !v.urkundeVorgelegt then .keineSparurkunde
  else if v.hemmung then .gehemmt
  else if !s.namentlich && (decide (s.guthabenCent < schwelleCent) || v.schwelleNurDurchZinsen) then
    -- Z 1 (unter 15 000 Euro, nicht namentlich) oder Z 3 (Schwelle nur durch Zinsen erreicht)
    if v.vorlegerIdentifiziert && v.losungswortGenannt then .gegenLosungswort
    else if v.vorlegerIdentifiziert && (v.verfuegungsrechtNachgewiesen || v.vonTodesWegen || v.zwangsvollstreckung) then
      .ohneLosungswort
    else .nichtBerechtigt
  else
    -- Z 2: ab 15 000 Euro oder namentlich
    if v.vorlegerIstKunde || (vertreterZulaessig && v.vorlegerVertreter) then .anIdentifiziertenKunden else .nichtBerechtigt

/-- Berechtigung zur Auszahlung nach der Rechtsprechung (Vertreter zulässig). -/
def auszahlung (s : Sparurkunde) (v : Vorlage) : Auszahlung := auszahlungMit true s v

/-- Berechtigung zur Auszahlung nach dem bloßen Wortlaut des § 32 Abs 4 Z 2 (nur der Kunde selbst). -/
def auszahlungWortlaut (s : Sparurkunde) (v : Vorlage) : Auszahlung := auszahlungMit false s v

/-- Der letzte Tag der Auszahlungssperre nach einer Verlustmeldung (§ 31 Abs 4): vier Wochen (28 Tage) nach der Meldung. -/
def verlustmeldungSperreBis (meldung : Datum) : Datum := Datum.plusTage meldung 28

/-- Der erste Tag, an dem nach einer Verlustmeldung wieder ausgezahlt werden darf. -/
def verlustmeldungFruehestens (meldung : Datum) : Datum := Datum.folgetag (verlustmeldungSperreBis meldung)

/-- Die Tage der Zinsrechnung nach der 30/360-Regel des § 32 Abs 7 BWG (Monat 30 Tage, Jahr 360 Tage; Tag 31 gilt wie 30) vom Wertstellungstag `von` bis
    zum Tag der Auszahlung `bis` (die Zinsen laufen bis einschließlich dem Vortag der Auszahlung). Für `von ≤ bis`. -/
def tage30360 (von bis : Datum) : Nat :=
  360 * (bis.jahr - von.jahr) + 30 * bis.monat - 30 * von.monat + min bis.tag 30 - min von.tag 30

/-- Zinsen in Cent auf `betragCent` zum Jahreszinssatz `satzBp` (Basispunkte, 1 vH gleich 100) für `tage` Tage mit Jahr zu 360 Tagen (§ 32 Abs 7), abgerundet.
    * @key 10004827/p32/abs7/satz1
    * @key 10004827/p32/abs7/satz3 -/
def zinsenCent (betragCent satzBp tage : Nat) : Nat := betragCent * satzBp * tage / (10000 * 360)

/-- Beträge, die innerhalb von 14 Tagen nach Einzahlung wieder abgehoben werden, sind nicht zu verzinsen (§ 32 Abs 7 Satz 2): Die Zinsen sind dann 0.
    * @key 10004827/p32/abs7/satz2 -/
def zinsenMitFrist (betragCent satzBp tage tageBisAbhebung : Nat) : Nat :=
  if tageBisAbhebung ≤ 14 then 0 else zinsenCent betragCent satzBp tage

/-- Vorschusszinsen bei vorzeitiger Auszahlung einer gebundenen Spareinlage (§ 32 Abs 8): 1 vT (ein Promille) des Vorschusses je vollem Monat der nicht eingehaltenen
    Bindungsdauer, höchstens die insgesamt vergüteten Habenzinsen. Abgerundet.
    * @key 10004827/p32/abs8/satz3
    * @key 10004827/p32/abs8/satz4 -/
def vorschusszinsenCent (vorschussCent monateNichtEingehalten habenzinsenCent : Nat) : Nat :=
  min (vorschussCent * monateNichtEingehalten / 1000) habenzinsenCent

/-! ## Sätze zur Auszahlung -/

/-- Ohne Vorlage der Sparurkunde wird nie ausbezahlt (§ 32 Abs 2 Satz 1); ausgewiesen: Der Satz entfaltet die erste Zeile von `auszahlungMit`. -/
theorem ohne_urkunde_keine_auszahlung (b : Bool) (s : Sparurkunde) (v : Vorlage) (h : v.urkundeVorgelegt = false) :
    auszahlungMit b s v = .keineSparurkunde := by
  simp [auszahlungMit, h]

/-- Eine Verlustmeldung, ein Verbot oder eine Sperre hemmt die Auszahlung in jedem Fall (wenn die Urkunde vorliegt); ausgewiesen: Der Satz entfaltet die zweite Zeile von `auszahlungMit`. -/
theorem hemmung_geht_vor (b : Bool) (s : Sparurkunde) (v : Vorlage) (hu : v.urkundeVorgelegt = true) (hh : v.hemmung = true) :
    auszahlungMit b s v = .gehemmt := by
  simp [auszahlungMit, hu, hh]

/-- Bei einem namentlichen Sparbuch genügt das Losungswort nie (§ 32 Abs 4 Z 2). -/
theorem namentlich_nie_losungswort (b : Bool) (g : Nat) (v : Vorlage) :
    auszahlungMit b ⟨g, true⟩ v ≠ .gegenLosungswort := by
  unfold auszahlungMit
  cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases b <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;> simp

/-- Ab 15 000 Euro (ohne den Zinsfall der Z 3) wird nie gegen Losungswort ausbezahlt, und an den identifizierten Kunden
    (`anIdentifiziertenKunden`) nur, wenn der Vorleger der Kunde selbst ist oder (nach der Rechtsprechung, `b = true`) sein
    bevollmächtigter Vertreter. -/
theorem ab_15000_nur_identifizierter_kunde (b : Bool) (g : Nat) (n : Bool) (v : Vorlage) (hg : 1500000 ≤ g)
    (hz : v.schwelleNurDurchZinsen = false) :
    auszahlungMit b ⟨g, n⟩ v ≠ .gegenLosungswort ∧
      (auszahlungMit b ⟨g, n⟩ v = .anIdentifiziertenKunden →
        v.vorlegerIstKunde = true ∨ (b = true ∧ v.vorlegerVertreter = true)) := by
  have hg' : ¬ g < schwelleCent := by unfold schwelleCent; omega
  unfold auszahlungMit
  cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases b <;> cases n <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;>
    cases hi : v.vorlegerIdentifiziert <;> cases hl : v.losungswortGenannt <;> simp [hg', hz]

/-- In jedem Fall (auch bei kleinen oder namentlichen Sparbüchern und im Zinsfall) wird an den identifizierten Kunden
    (`anIdentifiziertenKunden`) nur ausbezahlt, wenn der Vorleger der Kunde selbst ist oder (nach der Rechtsprechung,
    `b = true`) sein bevollmächtigter Vertreter. -/
theorem an_kunden_nur_kunde_oder_vertreter (b : Bool) (s : Sparurkunde) (v : Vorlage)
    (h : auszahlungMit b s v = .anIdentifiziertenKunden) :
    v.vorlegerIstKunde = true ∨ (b = true ∧ v.vorlegerVertreter = true) := by
  obtain ⟨g, n⟩ := s
  unfold auszahlungMit schwelleCent at h
  simp only at h
  cases b <;> cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases hn : n <;>
    cases hz : v.schwelleNurDurchZinsen <;> cases hi : v.vorlegerIdentifiziert <;> cases hl : v.losungswortGenannt <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;>
    cases he : v.verfuegungsrechtNachgewiesen <;> cases ht : v.vonTodesWegen <;> cases hx : v.zwangsvollstreckung <;>
    by_cases hg : g < 1500000 <;> simp_all

/-- Gegen Losungswort wird nur ausbezahlt, wenn das Sparbuch nicht namentlich ist und das Guthaben unter 15 000 Euro liegt oder die Schwelle nur durch Zinsen
    erreicht wurde, und wenn der Vorleger identifiziert ist und das Losungswort nennt. -/
theorem losungswort_nur_unter_15000_oder_zinsen (b : Bool) (s : Sparurkunde) (v : Vorlage)
    (h : auszahlungMit b s v = .gegenLosungswort) :
    s.namentlich = false ∧ (s.guthabenCent < 1500000 ∨ v.schwelleNurDurchZinsen = true) ∧
      v.vorlegerIdentifiziert = true ∧ v.losungswortGenannt = true := by
  obtain ⟨g, n⟩ := s
  unfold auszahlungMit schwelleCent at h
  simp only at h ⊢
  cases b <;> cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases hn : n <;>
    cases hz : v.schwelleNurDurchZinsen <;> cases hi : v.vorlegerIdentifiziert <;> cases hl : v.losungswortGenannt <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;>
    cases he : v.verfuegungsrechtNachgewiesen <;> cases ht : v.vonTodesWegen <;> cases hx : v.zwangsvollstreckung <;>
    by_cases hg : g < 1500000 <;> simp_all

/-- Der Vertreter macht einen Unterschied: Ein bevollmächtigter Vertreter, der ein Sparbuch ab 15 000 Euro vorlegt, bekommt nach dem bloßen Wortlaut nichts (nur der
    Kunde selbst), nach der Rechtsprechung (OGH RS0122157) die Auszahlung. -/
theorem vertreter_unterschied :
    auszahlungWortlaut ⟨2000000, false⟩ ⟨true, true, false, true, false, false, false, false, false, false⟩ = .nichtBerechtigt ∧
    auszahlung ⟨2000000, false⟩ ⟨true, true, false, true, false, false, false, false, false, false⟩ = .anIdentifiziertenKunden := by
  decide

/-- Jeder Ausgang der Auszahlungsprüfung kommt vor. -/
theorem beispiel_auszahlung :
    -- 9 999 Euro, nicht namentlich, identifizierter Vorleger mit Losungswort
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, true, false, false, false, false, false⟩ = .gegenLosungswort ∧
    -- 20 000 Euro, identifizierter Kunde
    auszahlung ⟨2000000, false⟩ ⟨true, true, true, false, false, false, false, false, false, false⟩ = .anIdentifiziertenKunden ∧
    -- 20 000 Euro, Vorleger nicht der Kunde
    auszahlung ⟨2000000, false⟩ ⟨true, true, false, false, true, false, false, false, false, false⟩ = .nichtBerechtigt ∧
    -- Verlustmeldung
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, true, true, false, false, false, false⟩ = .gehemmt ∧
    -- keine Sparurkunde
    auszahlung ⟨999900, false⟩ ⟨false, true, false, false, true, false, false, false, false, false⟩ = .keineSparurkunde ∧
    -- Z 3: Schwelle nur durch Zinsen erreicht, Losungswort genügt noch einmal
    auszahlung ⟨1500100, false⟩ ⟨true, true, false, false, true, false, true, false, false, false⟩ = .gegenLosungswort := by
  decide

set_option maxRecDepth 8192 in
/-- Nach einer Verlustmeldung am 1. Dezember 2026 ist bis 29. Dezember 2026 keine Auszahlung zulässig, frühestens am 30. Dezember 2026. -/
theorem verlustmeldung_vier_wochen :
    verlustmeldungSperreBis ⟨2026, 12, 1⟩ = ⟨2026, 12, 29⟩ ∧ verlustmeldungFruehestens ⟨2026, 12, 1⟩ = ⟨2026, 12, 30⟩ := by
  decide

set_option maxRecDepth 8192 in
/-- Ein nicht identifiziertes Sparbuch mit 20 000 Euro: Antrag am 9. Dezember 2026: Meldung an die Geldwäschemeldestelle und Auszahlung frühestens am
    17. Dezember 2026 (`FMGwG.Meldung.sparauszahlung`); die Berechtigung nach § 32 Abs 4 hängt davon unabhängig am identifizierten Kunden. -/
theorem beispiel_meldung_und_auszahlung :
    FMGwG.Meldung.sparauszahlung false 2000000 ⟨2026, 12, 9⟩ none = .meldenAuszahlungFruehestens ⟨2026, 12, 17⟩ ∧
    auszahlung ⟨2000000, false⟩ ⟨true, true, true, false, false, false, false, false, false, false⟩ = .anIdentifiziertenKunden := by
  decide

/-! ## Sätze zu den Zinsen -/

/-- Zinsen: 10 000 Euro zu 2 vH für 90 Tage (drei Monate zu je 30 Tagen) bringen 50 Euro. Vom 1. Jänner bis zum 1. April 2027: 90 Tage nach der 30/360-Regel. -/
theorem bwg_zinsen_beispiel :
    tage30360 ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = 90 ∧
    zinsenCent 1000000 200 90 = 5000 ∧
    zinsenCent 1000000 200 (tage30360 ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩) = 5000 := by
  decide

/-- Die 30/360-Zählung über den Jahreswechsel und mit Tag 31: 1. November 2026 bis 1. Februar 2027 sind 90 Tage, 31. Jänner bis 31. März 2027 sind 60 Tage. -/
theorem tage30360_beispiele :
    tage30360 ⟨2026, 11, 1⟩ ⟨2027, 2, 1⟩ = 90 ∧ tage30360 ⟨2027, 1, 31⟩ ⟨2027, 3, 31⟩ = 60 := by
  decide

/-- Mehr Zinssatz, mehr Tage oder mehr Betrag bringen nie weniger Zinsen. -/
theorem zinsen_mono (b1 b2 s1 s2 t1 t2 : Nat) (hb : b1 ≤ b2) (hs : s1 ≤ s2) (ht : t1 ≤ t2) :
    zinsenCent b1 s1 t1 ≤ zinsenCent b2 s2 t2 := by
  unfold zinsenCent
  apply Nat.div_le_div_right
  calc b1 * s1 * t1 ≤ b2 * s1 * t1 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hb)
    _ ≤ b2 * s2 * t1 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs)
    _ ≤ b2 * s2 * t2 := Nat.mul_le_mul_left _ ht

/-- Was innerhalb von 14 Tagen nach Einzahlung wieder abgehoben wird, wird nicht verzinst; am 15. Tag schon. -/
theorem innerhalb_14_tage_keine_zinsen :
    zinsenMitFrist 1000000 200 14 14 = 0 ∧ zinsenMitFrist 1000000 200 15 15 = zinsenCent 1000000 200 15 ∧
    0 < zinsenCent 1000000 200 15 := by
  decide

/-- Die Vorschusszinsen sind nie höher als die Habenzinsen (§ 32 Abs 8). -/
theorem vorschusszinsen_le_habenzinsen (v m h : Nat) : vorschusszinsenCent v m h ≤ h := by
  unfold vorschusszinsenCent
  exact Nat.min_le_right _ _

/-- 10 000 Euro, fünf Monate zu kurz gebunden, Habenzinsen 120 Euro: 50 Euro; bei nur 30 Euro Habenzinsen nur 30 Euro. -/
theorem vorschusszinsen_beispiel :
    vorschusszinsenCent 1000000 5 12000 = 5000 ∧ vorschusszinsenCent 1000000 5 3000 = 3000 := by
  decide

/-! ## Sparurkunde: Wer darf sie ausgeben und wie darf sie heißen (§ 31 Abs 1, 2, 5) -/

/-- Darf die Sparurkunde auf diesen Namen lauten? Ein anderer Name als der des identifizierten Kunden ist unzulässig; ohne ihn
    ist nur dieser Verbotsgrund verneint.
    * @key 10004827/p31/abs1/satz2 -/
def bezeichnungZulaessig (andererNameAlsKunde : Bool) : Wertung := if andererNameAlsKunde then .nein else .offen

/-- Gilt etwas als Spareinlage? Geldeinlage bei einem Kreditinstitut, die der Anlage und nicht dem Zahlungsverkehr dient und nur gegen
    Ausfolgung einer Sparurkunde entgegengenommen werden darf (VwGH 2013/17/0242: ohne Sparurkunde keine Spareinlage).
    * @key 10004827/p31/abs1/satz1 -/
def istSpareinlage (beiKreditinstitut dientAnlageNichtZahlungsverkehr sparurkundeAusgefolgt : Bool) : Bool :=
  beiKreditinstitut && dientAnlageNichtZahlungsverkehr && sparurkundeAusgefolgt

/-- Welche Bezeichnung geführt werden soll. -/
inductive Sparbezeichnung where
  /-- „Sparbuch“, „Sparbrief“ oder eine Wortverbindung mit „spar“. -/
  | sparWort
  /-- „Sparkassenbuch“. -/
  | sparkassenbuch
  /-- „spar“ oder „Sparkasse“ zusammen mit „Post“. -/
  | postSpar
  deriving DecidableEq, Repr

/-- Darf die Urkunde diese Bezeichnung führen? `sparberechtigt`: zum Spareinlagengeschäft berechtigtes Kreditinstitut;
    `sparkassenVerband`: ordentliches Mitglied des Fachverbands der Sparkassen; `psk`: die Österreichische Postsparkasse.
    Ohne Berechtigung ist die Ausgabe von Sparurkunden nicht erlaubt.
    * @key 10004827/p31/abs2/satz1
    * @key 10004827/p31/abs2/satz2
    * @key 10004827/p31/abs2/satz3
    * @key 10004827/p31/abs2/satz4 -/
def bezeichnungErlaubt (sparberechtigt sparkassenVerband psk : Bool) : Sparbezeichnung → Bool
  | .sparWort => sparberechtigt
  | .sparkassenbuch => sparberechtigt && sparkassenVerband
  | .postSpar => psk

/-- Muss der Losungswort-Vorbehalt gemacht werden? Ja, wenn das Guthaben unter 15 000 Euro liegt und das Sparbuch nicht auf den
    Namen des identifizierten Kunden lautet.
    * @key 10004827/p31/abs3/satz1 -/
def losungswortPflicht (s : Sparurkunde) : Bool := !s.namentlich && decide (s.guthabenCent < schwelleCent)

/-- Ist der Vorbehalt ordentlich vermerkt? In der Sparurkunde **und** in den Aufzeichnungen des Kreditinstituts.
    * @key 10004827/p31/abs3/satz2 -/
def vorbehaltVermerkt (inUrkunde inAufzeichnungen : Bool) : Bool := inUrkunde && inAufzeichnungen

/-- Ist die Verlustmeldung wirksam? Sie muss Name, Anschrift und Geburtsdatum des Verlustträgers angeben.
    * @key 10004827/p31/abs4 -/
def verlustmeldungWirksam (name anschrift geburtsdatum : Bool) : Wertung := if name && anschrift && geburtsdatum then .ja else .offen

/-- Sperrt die Verlustmeldung die Auszahlung am Tag `tag`? Innerhalb von vier Wochen nach einer wirksamen Meldung ja; außerhalb
    dieser Wochen nicht aus diesem Grund (andere Hemmungen bleiben). Fehlt eine Angabe der Meldung, ist es innerhalb der Wochen
    `offen`, weil das Gesetz die Folge nicht nennt.
    * @key 10004827/p31/abs4 -/
def nachVerlustmeldungGesperrt (wirksam : Wertung) (meldung tag : Datum) : Wertung :=
  if Datum.le meldung tag && Datum.le tag (verlustmeldungSperreBis meldung) then wirksam else .nein

/-- Darf die Sparurkunde am Tag `tag` durch Rechtsgeschäft übertragen oder erworben werden? Nach dem 30. Juni 2002 nicht, solange
    keine Identität nach dem FM-GwG festgestellt ist; sonst regelt Abs 5 nichts.
    * @key 10004827/p31/abs5 -/
def uebertragbar (identifiziert : Bool) (tag : Datum) : Wertung :=
  if Datum.lt ⟨2002, 6, 30⟩ tag && !identifiziert then .nein else .offen

/-! ## Einzahlen, Überweisen, Abschluss (§ 32 Abs 1 bis 3, 5, 6) -/

/-- Wie verfügt wird. -/
inductive Verfuegungsweg where
  /-- Überweisung von der Spareinlage. -/
  | ueberweisungVon
  /-- Überweisung auf die Spareinlage. -/
  | ueberweisungAuf
  /-- Scheck. -/
  | scheck
  deriving DecidableEq, Repr

/-- Ist dieser Weg zulässig? Überweisung von der Spareinlage nur, wenn der Berechtigte verstorben, minderjährig oder sonst
    pflegebefohlen ist **und** das Abhandlungs-, Vormundschafts- oder Pflegschaftsgericht es anordnet; Scheck nie; Überweisung
    auf die Spareinlage ja.
    * @key 10004827/p32/abs3/satz1
    * @key 10004827/p32/abs3/satz2 -/
def verfuegungZulaessig (verstorbenMinderjaehrigPflegebefohlen gerichtOrdnetAn : Bool) : Verfuegungsweg → Wertung
  | .ueberweisungVon => if verstorbenMinderjaehrigPflegebefohlen && gerichtOrdnetAn then .ja else .nein
  | .ueberweisungAuf => .ja
  | .scheck => .nein

/-- Wird zum Ende des Kalenderjahres abgeschlossen? Ja, wenn nicht im Jahr die volle Einlage ausgezahlt wurde; Sparbriefe nie.
    * @key 10004827/p32/abs5/satz1
    * @key 10004827/p32/abs5/satz2 -/
def abschlussZumJahresende (sparbrief volleAuszahlungImJahr : Bool) : Bool := !sparbrief && !volleAuszahlungImJahr

/-- Gilt der geänderte Jahreszinssatz am Tag `tag`? Ab dem Tag des Inkrafttretens, ohne Kündigung.
    * @key 10004827/p32/abs6/satz3 -/
def geaenderterZinssatzGilt (inkrafttreten tag : Datum) : Bool := Datum.le inkrafttreten tag

/-- Sind Zinssatz und allfällige Entgelte ordentlich ersichtlich und Änderungen vermerkt? An auffallender Stelle in der Urkunde,
    Änderungen mit dem Tag ab dem sie gelten bei der nächsten Vorlage.
    * @key 10004827/p32/abs6/satz1
    * @key 10004827/p32/abs6/satz2 -/
def zinsangabeGenuegt (zinssatzAuffallend entgelteAuffallend aenderungMitTagVermerkt : Bool) : Bool :=
  zinssatzAuffallend && entgelteAuffallend && aenderungMitTagVermerkt

/-! ## Bindung, Vorschusszinsen, Verjährung (§ 32 Abs 8, 9) -/

/-- Darf eine Laufzeitbindung nach dem 30. Juni 2002 vereinbart werden? Nur mit vorheriger Identitätsfeststellung.
    * @key 10004827/p32/abs8/satz1
    * @key 10004827/p32/abs8/satz5 -/
def bindungZulaessig (identifiziert : Bool) (tag : Datum) : Wertung :=
  if Datum.lt ⟨2002, 6, 30⟩ tag then (if identifiziert then .ja else .nein) else .offen

/-- Die vollen Monate der nicht eingehaltenen Bindung: die größte Zahl `n`, für die `auszahlung` plus `n` Monate noch nicht nach
    der Fälligkeit liegt (höchstens `grenze`).
    * @key 10004827/p32/abs8/satz2 -/
def volleMonateOffen (auszahlung faelligkeit : Datum) (grenze : Nat) : Nat :=
  ((List.range grenze).filter (fun n => Datum.le (Datum.plusMonate auszahlung (n + 1)) faelligkeit)).length

/-- Ist eine Forderung aus der Spareinlage verjährt? Es gelten die allgemeinen Vorschriften (30 Jahre); jede Zinsenzuschreibung
    in der Sparurkunde, jede Einzahlung und jede Auszahlung unterbricht, die Frist beginnt neu mit der letzten davon; Zinsen
    verjähren wie Einlagen. `ja` nur, wenn keine Hemmung in Betracht kommt.
    * @key 10004827/p32/abs9/satz1
    * @key 10004827/p32/abs9/satz2
    * @key 10004827/p32/abs9/satz3 -/
def verjaehrt (letzteUnterbrechung heute : Datum) (hemmungAusgeschlossen : Bool) : Wertung :=
  match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzteUnterbrechung 30) heute with
  | .ja => .nein
  | .nein => if hemmungAusgeschlossen then .ja else .offen
  | .offen => .offen

/-! ## Sätze zu Sparurkunde, Verfügung, Bindung und Verjährung -/

/-- **Losungswort vergessen:** Wer sich ausweist und sein Verfügungsrecht nachweist, bekommt auch ohne Losungswort; ebenso beim
    Erwerb von Todes wegen und bei der Zwangsvollstreckung; ohne Ausweis nie. Das gilt nicht ab 15 000 Euro. -/
theorem bwg_sparbuch_ohne_losungswort :
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, false, false, false, true, false, false⟩ = .ohneLosungswort ∧
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, false, false, false, false, true, false⟩ = .ohneLosungswort ∧
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, false, false, false, false, false, true⟩ = .ohneLosungswort ∧
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, false, false, false, false, false, false⟩ = .nichtBerechtigt ∧
    auszahlung ⟨999900, false⟩ ⟨true, false, false, false, false, false, false, true, true, true⟩ = .nichtBerechtigt ∧
    auszahlung ⟨999900, false⟩ ⟨true, false, false, false, true, false, false, false, false, false⟩ = .nichtBerechtigt ∧
    auszahlung ⟨2000000, false⟩ ⟨true, true, false, false, false, false, false, true, true, true⟩ = .nichtBerechtigt ∧
    auszahlung ⟨999900, true⟩ ⟨true, true, false, false, false, false, false, true, true, true⟩ = .nichtBerechtigt := by
  decide

set_option maxRecDepth 8192 in
/-- **Sparurkunde:** Bezeichnungen, Losungswortpflicht, Verlustmeldung, Übertragung. -/
theorem bwg_sparurkunde :
    bezeichnungZulaessig true = .nein ∧ bezeichnungZulaessig false = .offen ∧ istSpareinlage true true true = true ∧
    istSpareinlage true true false = false ∧ istSpareinlage true false true = false ∧ istSpareinlage false true true = false ∧
    bezeichnungErlaubt true false false .sparWort = true ∧ bezeichnungErlaubt false true true .sparWort = false ∧
    bezeichnungErlaubt true false false .sparkassenbuch = false ∧ bezeichnungErlaubt true true false .sparkassenbuch = true ∧
    bezeichnungErlaubt false true false .sparkassenbuch = false ∧ bezeichnungErlaubt false false true .postSpar = true ∧
    bezeichnungErlaubt true true false .postSpar = false ∧
    losungswortPflicht ⟨1499999, false⟩ = true ∧ losungswortPflicht ⟨1500000, false⟩ = false ∧
    losungswortPflicht ⟨100, true⟩ = false ∧ vorbehaltVermerkt true true = true ∧ vorbehaltVermerkt true false = false ∧
    vorbehaltVermerkt false true = false ∧
    verlustmeldungWirksam true true true = .ja ∧ verlustmeldungWirksam true true false = .offen ∧
    verlustmeldungWirksam true false true = .offen ∧ verlustmeldungWirksam false true true = .offen ∧
    nachVerlustmeldungGesperrt .ja ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ = .ja ∧
    nachVerlustmeldungGesperrt .ja ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = .nein ∧
    nachVerlustmeldungGesperrt .ja ⟨2026, 12, 1⟩ ⟨2026, 11, 30⟩ = .nein ∧
    nachVerlustmeldungGesperrt .offen ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ = .offen ∧
    uebertragbar false ⟨2002, 7, 1⟩ = .nein ∧ uebertragbar false ⟨2002, 6, 30⟩ = .offen ∧
    uebertragbar true ⟨2027, 1, 1⟩ = .offen := by
  decide

set_option maxRecDepth 8192 in
/-- **Verfügungen, Abschluss, Zinssatz, Bindung:** Überweisung vom Sparbuch nur mit Gericht, Scheck nie; volle Monate (am Tag
    des Monatsendes zählt der Monat). -/
theorem bwg_spar_verfuegung :
    verfuegungZulaessig true true .ueberweisungVon = .ja ∧ verfuegungZulaessig true false .ueberweisungVon = .nein ∧
    verfuegungZulaessig false true .ueberweisungVon = .nein ∧ verfuegungZulaessig false false .ueberweisungAuf = .ja ∧
    verfuegungZulaessig true true .scheck = .nein ∧ abschlussZumJahresende false false = true ∧ abschlussZumJahresende true false = false ∧
    abschlussZumJahresende false true = false ∧
    geaenderterZinssatzGilt ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = true ∧ geaenderterZinssatzGilt ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = false ∧
    zinsangabeGenuegt true true true = true ∧ zinsangabeGenuegt false true true = false ∧
    zinsangabeGenuegt true false true = false ∧ zinsangabeGenuegt true true false = false ∧
    bindungZulaessig true ⟨2027, 1, 1⟩ = .ja ∧ bindungZulaessig false ⟨2027, 1, 1⟩ = .nein ∧
    bindungZulaessig false ⟨2002, 6, 30⟩ = .offen ∧
    volleMonateOffen ⟨2027, 1, 15⟩ ⟨2027, 6, 15⟩ 120 = 5 ∧ volleMonateOffen ⟨2027, 1, 16⟩ ⟨2027, 6, 15⟩ 120 = 4 ∧
    volleMonateOffen ⟨2027, 6, 15⟩ ⟨2027, 1, 15⟩ 120 = 0 ∧ volleMonateOffen ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ 120 = 1 := by
  decide

set_option maxRecDepth 8192 in
/-- **Verjährung:** 30 Jahre ab der letzten Unterbrechung; am letzten Tag nicht verjährt, am Tag danach schon, wenn keine
    Hemmung in Betracht kommt. -/
theorem bwg_spar_verjaehrung :
    verjaehrt ⟨2027, 3, 1⟩ ⟨2057, 3, 1⟩ true = .nein ∧ verjaehrt ⟨2027, 3, 1⟩ ⟨2057, 3, 2⟩ true = .ja ∧
    verjaehrt ⟨2027, 3, 1⟩ ⟨2057, 3, 2⟩ false = .offen ∧ verjaehrt ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ false = .nein := by
  decide

end AustrianLawLean.BWG.Sparbuch
