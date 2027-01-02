import AustrianLawLean.BWG.SorgfaltGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verbraucher: Hypothekar- und Verbraucherkredite, Girokonto, Preisaushang (§§ 33, 33a, 34, 35 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 33 (`NOR40268764`), § 33a (`NOR40278039`), § 34 (`NOR40200732`), § 35 (`NOR40214180`).

Zitate:
* **§ 33 BWG:**
  * § 33 Abs 1 Satz 1: „Die Kreditinstitute haben dafür Sorge zu tragen, dass die mit dem Anbieten und Abschließen von Hypothekar- und Immobilienkreditverträgen, die in den Anwendungsbereich des 2. und 3.“
  * § 33 Abs 1 Satz 2: „Abschnittes des Hypothekar- und Immobilienkreditgesetzes – HIKrG, BGBl. I Nr. 135/2015, fallen, befassten Mitarbeiter über angemessene Kenntnisse und Fähigkeiten in folgenden Bereichen verfügen und diese regelmäßig auf den aktuellen Stand bringen:“
  * § 33 Abs 1 Z 1: „angemessene Kenntnis der Kreditprodukte im Sinne des § 5 Abs. 1 HIKrG und der üblicherweise mit ihnen angebotenen Nebenleistungen;“
  * § 33 Abs 1 Z 2: „angemessene Kenntnis der Rechtsvorschriften betreffend Hypothekar- und Immobilienkreditverträge, insbesondere der Bestimmungen zum Verbraucherschutz;“
  * § 33 Abs 1 Z 3: „angemessene Kenntnis und Verständnis des Verfahrens des Immobilienerwerbs;“
  * § 33 Abs 1 Z 4: „angemessene Kenntnis der Bewertung von Sicherheiten;“
  * § 33 Abs 1 Z 5: „angemessene Kenntnis der Organisation und Funktionsweise von Grundbüchern;“
  * § 33 Abs 1 Z 6: „angemessene Kenntnis des Marktes in jenen Mitgliedstaaten, in denen das Kreditinstitut Kreditprodukte im Sinne des Art. 3 Abs. 1 der Richtlinie 2014/17/EU über Wohnimmobilienkreditverträge für Verbraucher und zur Änderung der Richtlinien 2008/48/EG und 2013/36/EU und der Verordnung (EU) Nr. 1093/2010, ABl. Nr. L 60 vom 28.02.2014 S. 34, zuletzt berichtigt durch ABl. Nr. L 246 vom 23.09.2015 S. 11, anbietet;“
  * § 33 Abs 1 Z 7: „angemessene Kenntnis der ethischen Standards im Geschäftsleben;“
  * § 33 Abs 1 Z 8: „angemessene Kenntnis des Verfahrens zur Prüfung der Kreditwürdigkeit des Verbrauchers oder gegebenenfalls angemessene Fähigkeiten bei der Prüfung der Kreditwürdigkeit von Verbrauchern;“
  * § 33 Abs 1 Z 9: „angemessene Finanz- und Wirtschaftskompetenz.“
  * § 33 Abs 2 Satz 1: „Die FMA hat“
  * § 33 Abs 2 Z 1: „hinsichtlich der Mindestanforderungen an Kenntnissen und Fähigkeiten gemäß Abs. 1 Differenzierungen zwischen bestimmten Kategorien von Mitarbeitern sowie“
  * § 33 Abs 2 Z 2: „Art, Umfang und Periodizität des Nachweises dieser Kenntnisse und Fähigkeiten“
  * § 33 Abs 2 Schlussteil Satz 1: „durch Verordnung festzulegen.“
  * § 33 Abs 2 Schlussteil Satz 2: „Sie hat dabei die Anforderungen von Z 2 und 3 des Anhanges III zur Richtlinie 2014/17/EU zu beachten.“
  * § 33 Abs 3 Satz 1: „Hinsichtlich der in Abs. 1 genannten Kreditprodukte haben die Kreditinstitute bei der Festlegung der Vergütungspolitik und -praktiken zusätzlich zu den Anforderungen gemäß § 39b dafür Sorge zu tragen, dass“
  * § 33 Abs 3 Z 1: „für die für die Prüfung der Kreditwürdigkeit zuständigen Mitarbeiter die Vergütungspolitik an der Geschäftsstrategie, den Zielen, Werten und langfristigen Interessen des Kreditinstitutes ausgerichtet ist und Maßnahmen zur Vermeidung von Interessenkonflikten beinhaltet, wobei insbesondere vorzusehen ist, dass die Vergütung nicht von der Zahl oder dem Anteil der genehmigten Anträge abhängt und“
  * § 33 Abs 3 Z 2: „für Mitarbeiter, die Beratungsdienstleistungen gemäß § 14 HIKrG erbringen, die Struktur der Vergütung deren Fähigkeit nicht darin beeinträchtigt, im besten Interesse der Verbraucher zu handeln und sie insbesondere nicht an Absatzziele gekoppelt ist.“
  * § 33 Abs 4 Satz 1: „Bei in Abs. 1 genannten Kreditprodukten hat die Bewertung von Wohnimmobilien nach den allgemein anerkannten Bewertungsgrundsätzen zu erfolgen.“
  * § 33 Abs 4 Satz 2: „Das Kreditinstitut hat die Bewertung durch interne oder externe Gutachter vorzunehmen, wobei diese über eine ausreichende fachliche Kompetenz auf dem Gebiet der Immobilienschätzung und -bewertung und eine ausreichende Unabhängigkeit vom Kreditvergabeprozess verfügen müssen, um eine unparteiische und objektive Bewertung sicherzustellen.“
  * § 33 Abs 4 Satz 3: „Das Kreditinstitut hat die Unterlagen für die Bewertung auf einem dauerhaften Datenträger zu dokumentieren und eine Aufzeichnung aufzubewahren.“
  * § 33 Abs 5: „Das Kreditinstitut hat für die Vergabe von in Abs. 1 genannten Kreditprodukten Grundsätze festzulegen und diese zu dokumentieren, dabei sind insbesondere auch die Arten der als Sicherheit akzeptierten Vermögenswerte festzulegen.“
  * § 33 Abs 6 Satz 1: „Die Kreditinstitute haben entsprechend den europäischen Gepflogenheiten angemessene Strategien und Verfahren bezüglich Zahlungsrückständen bei Verbraucherkrediten gemäß § 2 Abs. 3 HIKrG und gemäß § 2 Abs. 3 des Verbraucherkreditgesetzes – VKrG, BGBl. I Nr. 28/2010 … , festzulegen und anzuwenden, bevor Zwangsvollstreckungen eingeleitet werden.“
  * § 33 Abs 6 Satz 2: „Die Strategien und Verfahren müssen den Umständen der Verbraucher Rechnung tragen und können insbesondere Folgendes umfassen:“
  * § 33 Abs 6 Z 1: „eine vollständige oder anteilige Umschuldung eines Kreditvertrags;“
  * § 33 Abs 6 Z 2 Satz 1: „eine Änderung der geltenden Bedingungen eines Kreditvertrags, die unter anderem Folgendes umfassen kann:“
  * § 33 Abs 6 Z 2 lit a: „eine Verlängerung der Laufzeit des Kreditvertrags;“
  * § 33 Abs 6 Z 2 lit b: „eine Änderung der Art des Kreditvertrags;“
  * § 33 Abs 6 Z 2 lit c: „einen Zahlungsaufschub für alle oder einen Teil der Rückzahlungsraten in einem bestimmten Zeitraum;“
  * § 33 Abs 6 Z 2 lit d: „eine Änderung des Zinssatzes;“
  * § 33 Abs 6 Z 2 lit e: „ein Angebot einer Zahlungsunterbrechung;“
  * § 33 Abs 6 Z 2 lit f: „anteilige Rückzahlungen;“
  * § 33 Abs 6 Z 2 lit g: „Währungsumrechnungen;“
  * § 33 Abs 6 Z 2 lit h: „einen Teilerlass und eine Schuldenkonsolidierung.“
  * § 33 Abs 7 Satz 1: „Die FMA wird für die Zwecke des Art. 36 der Richtlinie 2014/17/EU als Kontaktstelle benannt.“
  * § 33 Abs 7 Satz 2: „Sie ist zur Zusammenarbeit und zum Informationsaustausch mit Kontaktstellen in anderen Mitgliedstaaten gemäß den Bestimmungen des § 77 Abs. 5 berechtigt.“
  * § 33 Abs 7 Satz 3: „(__________ Anm. 1: Art. 6 Z 3 des Verbraucherkreditrechts-Änderungsgesetzes 2026 – VerKRÄG 2026, BGBl. I Nr. 36/2026 lautet: … In § 33 Abs. 6 wird der Verweis … § 2 Abs. 3 des Verbraucherkreditgesetzes – VKrG, BGB.“
  * § 33 Abs 7 Satz 4: „I Nr. 28/2010 … durch den Verweis … § 2 Abs. 3 des Verbraucherkreditgesetzes 2026 – VKrG 2026, BGBl. I Nr. 36/2026 … ersetzt. … .“
  * § 33 Abs 7 Satz 5: „Diese Anordnung konnte nicht durchgeführt werden.)“
* **§ 33a BWG:**
  * § 33a Abs 1 Satz 1: „Die Kreditinstitute“
  * § 33a Abs 1 Z 1: „haben angemessene und wirksame Vorkehrungen zu treffen und dauernd einzuhalten, um erhebliche, dauerhafte oder wiederholte Verstöße gegen die Bestimmungen des Verbraucherkreditgesetzes 2026 – VKrG 2026, BGBl. I Nr. 36/2026, hintanzuhalten, die nach ihrer Art oder ihrem Umfang die Interessen nicht nur einzelner Verbraucher gefährden können oder beeinträchtigen;“
  * § 33a Abs 1 Z 2: „haben dafür Sorge zu tragen, dass die mit dem Anbieten und Abschließen von Verbraucherkrediten, die in den Anwendungsbereich des VKrG 2026 fallen, befassten Mitarbeiter über angemessene Kenntnisse und Fähigkeiten in Bezug auf die Gestaltung, das Anbieten und das Abschließen von Kreditverträgen, die Kreditvermittlungstätigkeit und das Erbringen von Beratungsdienstleistungen sowie in Bezug auf die Verbraucherrechte in ihrem Geschäftsbereich verfügen und diese regelmäßig auf den aktuellen Stand bringen; beinhaltet der Abschluss eines Kreditvertrags damit verbundene Nebenleistungen, so sind angemessene Kenntnisse und Fähigkeiten für die Erbringung dieser Nebenleistungen erforderlich;“
  * § 33a Abs 1 Z 3: „haben sicherzustellen, dass ihre Vergütungspolitik für die in Z 2 genannten Mitarbeiter so ausgestaltet ist, dass sie der Einhaltung der Wohlverhaltensregeln bei der Vergabe von Verbraucherkrediten gemäß § 21 VKrG 2026 nicht entgegensteht;“
  * § 33a Abs 1 Z 4 Satz 1: „haben hinsichtlich der in Z 2 genannten Verbraucherkredite bei der Festlegung der Vergütungspolitik und -praktiken zusätzlich zu den Anforderungen gemäß § 39b und entsprechend ihrer Größe, ihrer internen Organisation und der Art, dem Umfang und der Komplexität ihrer Tätigkeiten dafür Sorge zu tragen, dass“
  * § 33a Abs 1 Z 4 lit a: „für die für die Prüfung der Kreditwürdigkeit zuständigen Mitarbeiter die Vergütungspolitik an der Geschäftsstrategie, den Zielen, Werten und langfristigen Interessen des Kreditinstitutes ausgerichtet ist und Maßnahmen zur Vermeidung von Interessenkonflikten beinhaltet, wobei insbesondere vorzusehen ist, dass die Vergütung nicht von der Zahl oder dem Anteil der genehmigten Kreditanträge abhängt;“
  * § 33a Abs 1 Z 4 lit b: „für Mitarbeiter, die Beratungsdienstleistungen gemäß § 16 VKrG 2026 erbringen, die Struktur der Vergütung deren Fähigkeit nicht darin beeinträchtigt, im besten Interesse des Verbrauchers zu handeln und dass sie insbesondere nicht an Absatzziele gekoppelt ist;“
  * § 33a Abs 1 Z 4 lit c: „die Vergütungspolitik mit einem soliden und wirksamen Risikomanagement vereinbar und diesem förderlich ist und nicht zur Übernahme von Risiken, die über das vom Kreditinstitut tolerierte Maß hinausgehen, ermutigt;“
  * § 33a Abs 1 Z 5: „haben dafür Sorge zu tragen, dass Verbrauchern Verbraucherkredite nicht ohne deren vorherige Anforderung und ausdrückliche Zustimmung gewährt werden;“
  * § 33a Abs 1 Z 6: „haben über Verfahren und Strategien zur frühzeitigen Erkennung von Verbrauchern, die in finanzielle Schwierigkeiten geraten sind, zu verfügen;“
  * § 33a Abs 1 Z 7 Satz 1: „haben entsprechend den europäischen Gepflogenheiten angemessene Strategien und Verfahren bezüglich Zahlungsrückstände festzulegen und anzuwenden, bevor Zwangsvollstreckungsverfahren eingeleitet werden.“
  * § 33a Abs 1 Z 7 Satz 2: „Die Strategien und Verfahren haben den individuellen Umständen des Verbrauchers Rechnung zu tragen.“
  * § 33a Abs 1 Z 7 Satz 3: „Kreditinstitute sind, außer in begründeten Fällen, nicht verpflichtet, den Verbrauchern entsprechende Maßnahmen wiederholt anzubieten.“
  * § 33a Abs 1 Z 7 Satz 4: „Die Strategien und Verfahren können insbesondere Folgendes umfassen:“
  * § 33a Abs 1 Z 7 lit a: „eine vollständige oder anteilige Umschuldung eines Kreditvertrags;“
  * § 33a Abs 1 Z 7 lit b Satz 1: „eine Änderung der geltenden Bedingungen eines Kreditvertrags, die unter anderem Folgendes umfassen kann:“
  * § 33a Abs 1 Z 7 lit b lit aa: „eine Verlängerung der Laufzeit des Kreditvertrags;“
  * § 33a Abs 1 Z 7 lit b lit bb: „eine Änderung der Art des Kreditvertrags;“
  * § 33a Abs 1 Z 7 lit b lit cc: „einen Zahlungsaufschub für alle oder einen Teil der Rückzahlungsraten in einem bestimmten Zeitraum;“
  * § 33a Abs 1 Z 7 lit b lit dd: „eine Herabsetzung des Sollzinssatzes;“
  * § 33a Abs 1 Z 7 lit b lit ee: „ein Angebot einer Zahlungsunterbrechung;“
  * § 33a Abs 1 Z 7 lit b lit ff: „anteilige Rückzahlungen;“
  * § 33a Abs 1 Z 7 lit b lit gg: „Währungsumrechnungen;“
  * § 33a Abs 1 Z 7 lit b lit hh: „einen Teilerlass und eine Schuldenkonsolidierung;“
  * § 33a Abs 1 Z 7 lit b Schlussteil: „Kreditinstitute sind nicht verpflichtet, bei einer Änderung der Bedingungen des Kreditvertrags eine Kreditwürdigkeitsprüfung gemäß § 17 VKrG 2026 durchzuführen, sofern der vom Verbraucher zu zahlende Gesamtbetrag durch die Änderung des Kreditvertrags nicht deutlich erhöht wird.“
  * § 33a Abs 2 Satz 1: „Die FMA“
  * § 33a Abs 2 Z 1: „hat die Mindestanforderungen an Kenntnisse und Fähigkeiten der Mitarbeiter gemäß Abs. 1 durch Verordnung festzulegen;“
  * § 33a Abs 2 Z 2: „hat die Erfüllung der in Abs. 1 festgelegten Anforderungen zu überwachen;“
  * § 33a Abs 2 Z 3: „ist befugt, von den Kreditinstituten die Vorlage aller für die Einhaltung der in Abs. 1 festgelegten Anforderungen erforderlichen Nachweise zu verlangen.“
  * § 33a Abs 3 Satz 1: „Vertrauliche Informationen, die die FMA bei der Wahrnehmung ihrer Aufgaben nach diesem Paragrafen erhält, dürfen nur in zusammengefasster oder allgemeiner Form weitergegeben werden; davon unberührt bleiben Fälle, die unter das Strafrecht fallen oder in anderen bundesgesetzlichen Bestimmungen vorgesehen sind.“
  * § 33a Abs 3 Satz 2: „Der Austausch oder die Weitergabe dieser vertraulichen Informationen zwischen der FMA und den anderen gemäß der Richtlinie (EU) 2023/2225 zuständigen Behörden ist jedenfalls gestattet.“
  * § 33a Abs 3 Satz 3: „Die Verschwiegenheitspflicht gilt auch für Personen, die für die FMA tätig sind oder waren, sowie für von ihr beauftragte Prüfer und Sachverständige.“
* **§ 34 BWG:**
  * § 34 Abs 1: „Verbrauchergirokonten sind Konten von Verbrauchern im Sinne des § 1 Abs. 1 Z 2 KSchG.“
  * § 34 Abs 2: „Der Verbrauchergirokontovertrag hat zusätzlich zu den Informationen gemäß ZaDiG 2018 zumindest den Jahreszinssatz für Guthaben, sofern diese Information nicht bereits im Rahmen der gemäß § 48 ZaDiG 2018 erteilten Informationen gegeben wird, zu enthalten.“
  * § 34 Abs 3: „Das Kreditinstitut hat mittels Kontoauszug dem Verbraucher zumindest einmal vierteljährlich den Kontostand bekanntzugeben.“
* **§ 35 BWG:**
  * § 35 Abs 1 Satz 1: „Kreditinstitute haben in den für Verbraucher zugänglichen Geschäftsräumen oder in elektronischer Form auf der Website zugänglich zu machen:“
  * § 35 Abs 1 Z 1 Satz 1: „Angaben über“
  * § 35 Abs 1 Z 1 lit a: „die Verzinsung von Spareinlagen,“
  * § 35 Abs 1 Z 1 lit b: „die Entgelte, die allenfalls für Dienstleistungen im Zusammenhang mit Spareinlagen und für sonstige Dienstleistungen im Privatkundenbereich verlangt werden,“
  * § 35 Abs 1 Z 2: „die Allgemeinen Geschäftsbedingungen;“
  * § 35 Abs 1 Z 3: „die Angaben über die Einlagensicherung gemäß § 38 Abs. 2 ESAEG und die Anlegerentschädigung gemäß § 52 ESAEG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze; Justiz, VwGH, VfGH): „BWG §33“, „§33a“, „§34“, „§35“ und „BWG 1993 §…“. Die Volltextsuche ist nicht gemacht.
* **OGH RS0115214 (4 Ob 28/01y):** »§ 6 Abs 1 Z 5 KSchG ist auf Bestimmungen in allgemeinen Geschäftsbedingungen anzuwenden, durch die der Bank das Recht eingeräumt wird, die Entgelte für die Kontoführung und die Dienstleistungen im Zusammenhang mit Verbrauchergirokonten zu ändern.« (KSchG, nicht modelliert.)
* Zu § 33 liegen Rechtssätze zu früheren Fassungen vor (RS0120824, RS0130539, RS0130540, RS0107970 zu den damaligen Abs 2, 7 bis 9); sie betreffen Regeln, die nicht mehr in § 33 stehen, und sind nicht modelliert.

## Spannungen

### § 33 Abs 6 verweist noch auf das Verbraucherkreditgesetz 2010
**Art:** Wortlaut

**Wortlaut:** § 33 Abs 6 BWG „gemäß § 2 Abs. 3 des Verbraucherkreditgesetzes – VKrG, BGBl. I Nr. 28/2010 (Anm. 1)“. Die Anmerkung im RIS sagt, dass die Änderungsanordnung des Art. 6 Z 3 VerKRÄG 2026 (Ersatz durch das VKrG 2026) nicht durchgeführt werden konnte: Die Anordnung zitiert „BGB. I Nr. 28/2010“. Das VKrG 2010 trat mit Ablauf des 19. November 2026 außer Kraft, ist aber auf vorher geschlossene Kreditverträge weiter anzuwenden (Art. 1 BGBl. I Nr. 36/2026): Der Verweis geht nicht leer, erfasst aber neue Kredite nicht.

**Rechtsprechung:** Keine gefunden.

**Modell:** `vorZwangsvollstreckung` fragt nur, ob Strategien für Zahlungsrückstände angewendet wurden; welches Verbraucherkreditgesetz den Kredit erfasst, bleibt bei der Eingabe des Falls. Für Verbraucherkredite nach dem VKrG 2026 verlangt § 33a Abs 1 Z 7 dasselbe.

## Befunde

Keine.

**Annahmen:** „Vierteljährlich“ ist gerechnet als höchstens drei Monate zwischen zwei Auszügen (dann erfüllt); liegt dagegen ein ganzes Kalenderquartal dazwischen ohne Auszug, ist die Pflicht verletzt; dazwischen `offen`. § 33a ist ab dem 20. November 2026 anzuwenden (§ 107 Abs 121); vorher ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10004827/p33/abs1/satz2, 10004827/p33/abs2/satz1: Fortsetzung der Kenntnispflicht und der Verordnungsermächtigung der FMA.
* @nicht-modelliert 10004827/p33/abs6/z1, 10004827/p33/abs6/z2/satz1, 10004827/p33/abs6/z2/lita, 10004827/p33/abs6/z2/litb, 10004827/p33/abs6/z2/litc, 10004827/p33/abs6/z2/litd, 10004827/p33/abs6/z2/lite, 10004827/p33/abs6/z2/litf, 10004827/p33/abs6/z2/litg, 10004827/p33/abs6/z2/lith: Beispiele möglicher Maßnahmen bei Zahlungsrückstand („können … umfassen“).
* @nicht-modelliert 10004827/p33a/abs1/satz1, 10004827/p33a/abs1/z7/satz4, 10004827/p33a/abs1/z7/lita, 10004827/p33a/abs1/z7/litb/satz1, 10004827/p33a/abs1/z7/litb/litaa, 10004827/p33a/abs1/z7/litb/litbb, 10004827/p33a/abs1/z7/litb/litcc, 10004827/p33a/abs1/z7/litb/litdd, 10004827/p33a/abs1/z7/litb/litee, 10004827/p33a/abs1/z7/litb/litff, 10004827/p33a/abs1/z7/litb/litgg, 10004827/p33a/abs1/z7/litb/lithh, 10004827/p33a/abs2/satz1: Einleitungssätze und Beispiele möglicher Maßnahmen.
* @nicht-modelliert 10004827/p35/abs1/z1/s1: Text zu den aufgehobenen Buchstaben.
* @nicht-modelliert p33/abs1/satz1, p33/abs1/z1, p33/abs1/z2, p33/abs1/z3, p33/abs1/z4, p33/abs1/z5, p33/abs1/z6, p33/abs1/z7, p33/abs1/z8, p33/abs1/z9, p33a/abs1/z1, p33a/abs1/z2, p33a/abs1/z3, p33a/abs1/z4/satz1, p33a/abs1/z4/litc, p33a/abs1/z6: Organisations- und Kenntnispflichten ohne Maßstab, an dem sich ein Einzelfall entscheiden ließe.
* @nicht-modelliert p33/abs2/z1, p33/abs2/z2, p33/abs2/s1, p33/abs2/s1/satz1, p33/abs2/s1/satz2, p33a/abs2/z1, p33a/abs2/z2, p33a/abs2/z3, p33a/abs3: Verordnungen, Aufsicht und Verschwiegenheit der FMA.
* @nicht-modelliert p33/abs5/satz1, p33/abs7/satz1, p33/abs7/satz2, p33/abs7/satz3, p33/abs7/satz4, p33/abs7/satz5: Dokumentierte Grundsätze, Kontaktstelle der FMA und der Text der Anmerkung (siehe Spannungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 bis 35 BWG: Vergütung und Bewertung beim Hypothekarkredit, Verbraucherkredit ab 20. 11. 2026, Kontoauszug, Preisaushang | `bwg_kredit_verbraucher`, `bwg_girokonto_aushang`

namespace AustrianLawLean.BWG.Verbraucher

open Grundlagen.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.SorgfaltGeltung

/-- Welchem Gesetz der Kredit unterliegt. -/
inductive Kreditart where
  /-- Hypothekar- und Immobilienkredit nach dem HIKrG (§ 33). -/
  | hypothekarkredit
  /-- Verbraucherkredit nach dem VKrG 2026 (§ 33a): Vertrag ab dem 20. November 2026. -/
  | verbraucherkredit2026
  /-- Verbraucherkredit nach dem VKrG 2010: Vertrag vor dem 20. November 2026. -/
  | verbraucherkredit2010
  deriving DecidableEq, Repr

/-- Vergütung der Kreditprüfenden: Sie darf nicht von Zahl oder Anteil der genehmigten Anträge abhängen; ohne diese Abhängigkeit
    ist nur dieser Verbotsgrund verneint. Für Kredite nach dem VKrG 2010 enthalten §§ 33 und 33a diese Regel nicht.
    * @key p33/abs3/satz1
    * @key p33/abs3/z1
    * @key p33a/abs1/z4/lita -/
def verguetungKreditpruefung (investment : Bool) (u : Umfang) (art : Kreditart) (haengtAnGenehmigtenAntraegen : Bool) : Wertung :=
  nurWennGilt investment u .verbraucher
    (if art != .verbraucherkredit2010 && haengtAnGenehmigtenAntraegen then .nein else .offen)

/-- Vergütung der Beratenden: nicht an Absatzziele gekoppelt (nicht geregelt für Kredite nach dem VKrG 2010).
    * @key p33/abs3/z2
    * @key p33a/abs1/z4/litb -/
def verguetungBeratung (investment : Bool) (u : Umfang) (art : Kreditart) (anAbsatzzieleGekoppelt : Bool) : Wertung :=
  nurWennGilt investment u .verbraucher
    (if art != .verbraucherkredit2010 && anAbsatzzieleGekoppelt then .nein else .offen)

/-- Die Bewertung einer Wohnimmobilie für einen Kredit nach dem HIKrG. -/
structure Bewertung where
  /-- Nach allgemein anerkannten Bewertungsgrundsätzen. -/
  anerkannteGrundsaetze : Bool
  /-- Die Gutachterin oder der Gutachter hat die fachliche Kompetenz. -/
  kompetent : Bool
  /-- Sie oder er ist vom Kreditvergabeprozess ausreichend unabhängig. -/
  unabhaengig : Bool
  /-- Unterlagen auf einem dauerhaften Datenträger dokumentiert. -/
  dokumentiert : Bool
  /-- Eine Aufzeichnung wird aufbewahrt. -/
  aufbewahrt : Bool
  deriving DecidableEq, Repr

/-- Genügt die Bewertung? Alle fünf Merkmale.
    * @key p33/abs4/satz1
    * @key p33/abs4/satz2
    * @key p33/abs4/satz3 -/
def bewertungGenuegt (investment : Bool) (u : Umfang) (b : Bewertung) : Wertung :=
  nurWennGilt investment u .verbraucher
    (if b.anerkannteGrundsaetze && b.kompetent && b.unabhaengig && b.dokumentiert && b.aufbewahrt then .ja else .nein)

/-- Darf die Zwangsvollstreckung eingeleitet werden? Nein, solange keine Strategien und Verfahren für Zahlungsrückstände
    angewendet wurden; sonst entscheiden andere Regeln. Das gilt für alle drei Kreditarten: § 33 Abs 6 für das HIKrG und das
    VKrG 2010, § 33a Abs 1 Z 7 für das VKrG 2026.
    * @key p33/abs6/satz1
    * @key p33/abs6/satz2
    * @key p33a/abs1/z7/satz1
    * @key p33a/abs1/z7/satz2 -/
def vorZwangsvollstreckung (investment : Bool) (u : Umfang) (strategienAngewendet : Bool) : Wertung :=
  nurWennGilt investment u .verbraucher (if strategienAngewendet then .offen else .nein)

/-- Ab wann § 33a anzuwenden ist (§ 107 Abs 121). -/
def ab33a : Datum := ⟨2026, 11, 20⟩

/-- Darf der Verbraucherkredit gewährt werden, soweit es um Anforderung und Zustimmung geht? Ohne vorherige Anforderung und
    ausdrückliche Zustimmung nein (ab 20. November 2026); sonst ist nur dieser Verbotsgrund verneint.
    * @key p33a/abs1/z5 -/
def kreditOhneAnforderung (investment : Bool) (u : Umfang) (tag : Datum) (angefordert zugestimmt : Bool) : Wertung :=
  if Datum.lt tag ab33a then .offen
  else nurWennGilt investment u .verbraucher (if angefordert && zugestimmt then .offen else .nein)

/-- Muss das Kreditinstitut eine Erleichterung bei Zahlungsrückstand erneut anbieten? Nein, außer in begründeten Fällen. Der
    Satz steht nur für Kredite nach dem VKrG 2026 im Gesetz.
    * @key p33a/abs1/z7/satz3 -/
def erneutAnbietenPflicht (art : Kreditart) (begruendeterFall : Bool) : Wertung :=
  if art == .verbraucherkredit2026 && !begruendeterFall then .nein else .offen

/-- Muss bei einer Änderung der Kreditbedingungen die Kreditwürdigkeit neu geprüft werden? Nein, wenn der Gesamtbetrag nicht
    deutlich erhöht wird; sonst, und bei anderen Krediten als nach dem VKrG 2026, sagt der Satz nichts.
    * @key p33a/abs1/z7/litb/s1 -/
def pruefungBeiAenderung (art : Kreditart) (gesamtbetragDeutlichErhoeht : Wertung) : Wertung :=
  if art == .verbraucherkredit2026 && gesamtbetragDeutlichErhoeht == .nein then .nein else .offen

/-- Ist das Konto ein Verbrauchergirokonto? Ein Girokonto eines Verbrauchers nach § 1 Abs 1 Z 2 KSchG.
    * @key p34/abs1 -/
def istVerbrauchergirokonto (verbraucher girokonto : Bool) : Wertung := if verbraucher && girokonto then .ja else .nein

/-- Muss der Girokontovertrag den Jahreszinssatz für Guthaben enthalten? Ja, außer er steht schon in der Information nach
    § 48 ZaDiG 2018.
    * @key p34/abs2 -/
def zinssatzImVertragNoetig (investment : Bool) (u : Umfang) (inZaDiGInformation : Bool) : Wertung :=
  unter investment u .verbraucher (if inZaDiGInformation then .nein else .ja)

/-- Nummer des Kalenderquartals. -/
def quartal (d : Datum) : Nat := 4 * d.jahr + (d.monat - 1) / 3

/-- Wurde der Kontostand oft genug bekanntgegeben, wenn nach dem Auszug am Tag `letzter` der nächste am Tag `naechster` kommt?
    Innerhalb von drei Monaten ja; fehlt ein ganzes Kalenderquartal dazwischen, nein; sonst hängt es an der Lesart.
    * @key p34/abs3 -/
def kontoauszugGenuegt (investment : Bool) (u : Umfang) (letzter naechster : Datum) : Wertung :=
  nurWennGilt investment u .verbraucher
    (if Datum.le naechster (Datum.plusMonate letzter 3) then .ja
     else if quartal letzter + 1 < quartal naechster then .nein else .offen)

/-- Was im Lokal oder auf der Website zugänglich sein muss. -/
structure Aushang where
  /-- Verzinsung der Spareinlagen. -/
  sparzinsen : Bool
  /-- Entgelte für Dienstleistungen zu Spareinlagen und im Privatkundenbereich. -/
  entgelte : Bool
  /-- Allgemeine Geschäftsbedingungen. -/
  agb : Bool
  /-- Angaben zur Einlagensicherung und Anlegerentschädigung. -/
  einlagensicherung : Bool
  /-- In den für Verbraucher zugänglichen Geschäftsräumen. -/
  imLokal : Bool
  /-- In elektronischer Form auf der Website. -/
  aufWebsite : Bool
  deriving DecidableEq, Repr

/-- Genügt der Aushang? Alle Angaben, und zwar in den Räumen oder auf der Website.
    * @key p35/abs1/satz1
    * @key p35/abs1/z1/satz1
    * @key p35/abs1/z1/lita
    * @key p35/abs1/z1/litb
    * @key p35/abs1/z2
    * @key p35/abs1/z3 -/
def aushangGenuegt (investment : Bool) (u : Umfang) (a : Aushang) : Wertung :=
  nurWennGilt investment u .aushang
    (if a.sparzinsen && a.entgelte && a.agb && a.einlagensicherung && (a.imLokal || a.aufWebsite) then .ja else .nein)

/-- Muster: alle fünf Merkmale erfüllt. -/
def gut : Bewertung := ⟨true, true, true, true, true⟩

/-- **Kredite:** Vergütung, Bewertung, Zwangsvollstreckung, Anforderung, erneutes Angebot, Prüfung bei Änderung. -/
theorem bwg_kredit_verbraucher :
    verguetungKreditpruefung false .keine .hypothekarkredit true = .nein ∧
    verguetungKreditpruefung false .keine .verbraucherkredit2026 true = .nein ∧
    verguetungKreditpruefung false .keine .verbraucherkredit2010 true = .offen ∧
    verguetungKreditpruefung false .keine .hypothekarkredit false = .offen ∧
    verguetungKreditpruefung false .ganz .hypothekarkredit true = .offen ∧
    verguetungBeratung false .keine .hypothekarkredit true = .nein ∧ verguetungBeratung false .keine .verbraucherkredit2026 true = .nein ∧
    verguetungBeratung false .keine .verbraucherkredit2010 true = .offen ∧ verguetungBeratung false .keine .hypothekarkredit false = .offen ∧
    bewertungGenuegt false .keine gut = .ja ∧ bewertungGenuegt false .keine { gut with anerkannteGrundsaetze := false } = .nein ∧
    bewertungGenuegt false .keine { gut with kompetent := false } = .nein ∧
    bewertungGenuegt false .keine { gut with unabhaengig := false } = .nein ∧
    bewertungGenuegt false .keine { gut with dokumentiert := false } = .nein ∧
    bewertungGenuegt false .keine { gut with aufbewahrt := false } = .nein ∧ bewertungGenuegt true .keine gut = .offen ∧
    vorZwangsvollstreckung false .keine false = .nein ∧ vorZwangsvollstreckung false .keine true = .offen ∧
    kreditOhneAnforderung false .keine ⟨2026, 11, 20⟩ false true = .nein ∧
    kreditOhneAnforderung false .keine ⟨2026, 11, 20⟩ true false = .nein ∧
    kreditOhneAnforderung false .keine ⟨2026, 11, 20⟩ true true = .offen ∧
    kreditOhneAnforderung false .keine ⟨2026, 11, 19⟩ false false = .offen ∧
    erneutAnbietenPflicht .verbraucherkredit2026 false = .nein ∧ erneutAnbietenPflicht .verbraucherkredit2026 true = .offen ∧
    erneutAnbietenPflicht .hypothekarkredit false = .offen ∧ erneutAnbietenPflicht .verbraucherkredit2010 false = .offen ∧
    pruefungBeiAenderung .verbraucherkredit2026 .nein = .nein ∧ pruefungBeiAenderung .verbraucherkredit2026 .ja = .offen ∧
    pruefungBeiAenderung .verbraucherkredit2026 .offen = .offen ∧ pruefungBeiAenderung .hypothekarkredit .nein = .offen ∧
    pruefungBeiAenderung .verbraucherkredit2010 .nein = .offen := by
  decide

/-- Muster: vollständiger Aushang im Lokal. -/
def voll : Aushang := ⟨true, true, true, true, true, false⟩

set_option maxRecDepth 8192 in
/-- **Girokonto und Aushang:** Jahreszinssatz, Auszug je Quartal (drei Monate auf den Tag; ein ausgelassenes Quartal), Aushang. -/
theorem bwg_girokonto_aushang :
    istVerbrauchergirokonto true true = .ja ∧ istVerbrauchergirokonto false true = .nein ∧ istVerbrauchergirokonto true false = .nein ∧
    zinssatzImVertragNoetig false .keine false = .ja ∧ zinssatzImVertragNoetig false .keine true = .nein ∧
    zinssatzImVertragNoetig false .ganz false = .nein ∧
    kontoauszugGenuegt false .keine ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .ja ∧
    kontoauszugGenuegt false .keine ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .offen ∧
    kontoauszugGenuegt false .keine ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ = .offen ∧
    kontoauszugGenuegt false .keine ⟨2027, 3, 31⟩ ⟨2027, 7, 1⟩ = .nein ∧
    kontoauszugGenuegt false .keine ⟨2026, 10, 1⟩ ⟨2027, 3, 15⟩ = .offen ∧ kontoauszugGenuegt false .keine ⟨2026, 12, 31⟩ ⟨2027, 4, 15⟩ = .nein ∧
    aushangGenuegt false .keine voll = .ja ∧ aushangGenuegt false .keine { voll with imLokal := false, aufWebsite := true } = .ja ∧
    aushangGenuegt false .keine { voll with imLokal := false } = .nein ∧
    aushangGenuegt false .keine { voll with sparzinsen := false } = .nein ∧
    aushangGenuegt false .keine { voll with entgelte := false } = .nein ∧
    aushangGenuegt false .keine { voll with agb := false } = .nein ∧
    aushangGenuegt false .keine { voll with einlagensicherung := false } = .nein := by
  decide

end AustrianLawLean.BWG.Verbraucher
