import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Pflichtwandelschuldverschreibungen, stimmrechtslose Instrumente, Einziehung, Genossenschaftshaftung (§§ 26 bis 27 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 26 (`NOR40282035`), § 26a (`NOR40163716`), § 26b (`NOR40156199`), § 27 (`NOR40163717`).

Zitate:
* **§ 26 BWG:**
  * § 26 Abs 1 Satz 1: „Kreditinstitute in der Rechtsform einer Aktiengesellschaft dürfen Schuldverschreibungen ausgeben, die in ihren vertraglichen Bedingungen die Wandlung in harte Kernkapitalinstrumente bei einem im Vorhinein bestimmten Auslöseereignis vorsehen und deren Wandlungsverhältnis bei Begebung bestimmt oder bestimmbar ist (bedingte Pflichtwandelschuldverschreibungen).“
  * § 26 Abs 1 Satz 2: „Im Übrigen sind auf diese bedingten Pflichtwandelschuldverschreibungen die Bestimmungen der §§ 159 und 174 AktG anzuwenden.“
  * § 26 Abs 2 Satz 1: „Kreditinstitute in der Rechtsform einer Genossenschaft dürfen Schuldverschreibungen ausgeben, die in ihren vertraglichen Bedingungen die Wandlung in harte Kernkapitalinstrumente bei einem im Vorhinein bestimmten Auslöseereignis vorsehen und deren Wandlungsverhältnis bei Begebung bestimmt oder bestimmbar ist (bedingte Pflichtwandelschuldverschreibungen).“
  * § 26 Abs 2 Satz 2: „Die Genossenschaft hat hierfür von den Zeichnern zugleich eine unbefristete und unwiderrufliche Beitrittserklärung für den Wandlungsfall einzuholen.“
* **§ 26a BWG:**
  * § 26a Abs 1 Satz 1: „Kreditinstitute können Instrumente über Kapitalanteile ohne Stimmrecht begeben.“
  * § 26a Abs 1 Satz 2: „Kreditinstitute in der Rechtsform einer Aktiengesellschaft können Instrumente dieser Art auch als stimmrechtslose Aktien begeben.“
  * § 26a Abs 1 Satz 3: „Mit Ausnahme des Stimmrechts gewähren solche stimmrechtslosen Aktien die jedem Aktionär aus der Aktie zustehenden Rechte.“
  * § 26a Abs 2 Satz 1: „Auf Instrumente gemäß Abs. 1 entfällt bei einer Verteilung des Gewinns ein im Vorhinein festgelegtes Vielfaches der Dividende einer mit einem Stimmrecht ausgestatteten Aktie oder des Gewinnanteils eines mit einem Stimmrecht ausgestatteten Genossenschaftsanteils.“
  * § 26a Abs 2 Satz 2: „Ein nachzuzahlender Vorzugsbetrag ist in keinem Fall zulässig.“
  * § 26a Abs 3: „Kapital aus Instrumenten gemäß Abs. 1 kann nur unter analoger Anwendung der aktienrechtlichen Kapitalherabsetzungsvorschriften herabgesetzt oder gemäß den Bestimmungen des § 26b eingezogen werden.“
  * § 26a Abs 4: „Wird durch eine Maßnahme das bestehende Verhältnis zwischen den Vermögensrechten der Berechtigten aus Instrumenten gemäß Abs. 1 und den mit hartem Kernkapital (Art. 25 der Verordnung (EU) Nr. 575/2013) verbundenen Vermögensrechten geändert, so ist dies angemessen auszugleichen, wobei der Ausgleich aus Gesellschaftsvermögen ausgeschlossen ist.“
  * § 26a Abs 5 Satz 1: „Berechtigte aus stimmrechtslosen Instrumenten können an der Gesellschafterversammlung teilnehmen und Auskünfte gemäß § 118 AktG begehren.“
  * § 26a Abs 5 Satz 2: „Auch bei Sparkassen, Landes-Hypothekenbanken und der Pfandbriefstelle der österreichischen Landes-Hypothekenbanken ist den Berechtigten aus Instrumenten gemäß Abs. 1 einmal jährlich Gelegenheit zu geben, von den Geschäftsleitern des Kreditinstitutes in einer Versammlung, in der über den Jahresabschluss zu berichten ist, Auskunft zu begehren.“
  * § 26a Abs 5 Satz 3: „Für die Einberufung einer solchen Versammlung sind die Bestimmungen des Aktiengesetzes über die Einberufung der Hauptversammlung anzuwenden.“
  * § 26a Abs 6 Satz 1: „Die Summe der Instrumente gemäß Abs. 1 im eigenen Kreditinstitut, in einem abhängigen Unternehmen und einer herrschenden Gesellschaft dürfen 10 vH der ausgegebenen Instrumente gemäß Abs. 1 nicht übersteigen.“
  * § 26a Abs 6 Satz 2: „Die §§ 65 bis 66a AktG über den Erwerb, die Veräußerung, die Einziehung, die Inpfandnahme eigener Aktien, den Erwerb eigener Aktien durch Dritte und die Finanzierung des Erwerbs von Aktien der Gesellschaft sind anzuwenden.“
  * § 26a Abs 7 Satz 1: „Instrumente gemäß Abs. 1 dürfen nur bis zu einem Drittel des Grundkapitals ausgegeben werden.“
  * § 26a Abs 7 Satz 2: „Überdies darf die Summe des Kapitals aus Instrumenten gemäß Abs. 1 und aus Vorzugsaktien gemäß § 12a AktG die Hälfte des Grundkapitals nicht übersteigen.“
* **§ 26b BWG:**
  * § 26b Abs 1 Satz 1: „Kapital gemäß § 26a kann durch das Kreditinstitut nach Maßgabe der folgenden Absätze nach Vorliegen einer Bewilligung der FMA gemäß Art. 77 der Verordnung (EU) Nr. 575/2013 eingezogen werden.“
  * § 26b Abs 1 Satz 2: „Die Einziehung hat das gesamte Kapital oder einzelner bereits bei der Emission unterschiedener Tranchen zu umfassen.“
  * § 26b Abs 1 Satz 3: „Eine teilweise Einziehung von Kapital aus einzelnen Emissionen oder eine teilweise Einziehung von Kapital aus einzelnen Tranchen ist zulässig, wenn die Gleichbehandlung der Berechtigten aus diesen Kapitalemissionen oder Tranchen gewährleistet ist.“
  * § 26b Abs 1 Satz 4: „Eine Einziehung nur einzelner Tranchen von Kapital, das auf Grundlage der Bestimmungen des Finanzmarktstabilitätsgesetzes (FinStaG), BGBl. I Nr. 136/2008, gezeichnet wurde, bedarf der vorherigen Zustimmung des Berechtigten aus den jeweiligen Instrumenten.“
  * § 26b Abs 1 Satz 5: „Die Zustimmung des Bundes erfolgt durch den Bundesminister für Finanzen im Einvernehmen mit dem Bundeskanzler.“
  * § 26b Abs 2 Satz 1: „Der Beschluss über die Einziehung ist beim Kreditinstitut von für die Hereinnahme von Kapital gemäß Abs. 1 zuständigen Organen mit den Mehrheiten, die für die Hereinnahme von Kapital gemäß Abs. 1 erforderlich sind, zu fassen.“
  * § 26b Abs 2 Satz 2: „Die Satzung kann den Vorstand für höchstens fünf Jahre zur Einziehung von Kapital gemäß Abs. 1 ermächtigen.“
  * § 26b Abs 3 Satz 1: „Handelt es sich bei dem Kreditinstitut um eine Aktiengesellschaft mit börsennotierten Aktien und Kapital gemäß § 26a, hat der Einziehung ein Angebot auf Umtausch in Aktien innerhalb von sechs Monaten vor der Bekanntmachung der Einziehung voranzugehen.“
  * § 26b Abs 3 Satz 2: „Die Bekanntmachung über das Umtauschangebot hat einen Hinweis auf die beabsichtigte Einziehung zu enthalten.“
  * § 26b Abs 3 Satz 3: „Bei diesem Umtauschangebot darf eine allfällige Zuzahlung nicht höher festgesetzt werden als die Differenz zwischen dem durchschnittlichen Börsenkurs der betreffenden Aktie zum durchschnittlichen Börsenkurs der Instrumente gemäß Abs. 1 an den der Beschlussfassung über das Umtauschangebot vorausgehenden zwanzig Börsentagen.“
  * § 26b Abs 4 Satz 1: „Das Kreditinstitut hat bei der Einziehung das Kapital gemäß Abs. 1 bar abzufinden.“
  * § 26b Abs 4 Satz 2: „Ist die Abfindung von Berechtigten unter Berücksichtigung von Abs. 5 aus Kapital gemäß Abs. 1 zulässig, ist eine angemessene Barabfindung zu gewähren.“
  * § 26b Abs 4 Satz 3: „In diesem Fall ist § 2 Abs. 3 UmwG hinsichtlich der zu erstellenden Berichte, der Prüfungen und der Rechtsbehelfe der Abfindungsberechtigten sinngemäß anzuwenden, wobei anstelle des Umwandlungsplanes der Einziehungsplan tritt.“
  * § 26b Abs 5: „Die Einziehung von Eigenmitteln ist in Zeiten einer angespannten Finanz- und Liquidationssituation oder wenn es zu einer unangemessenen Verwässerung des sonstigen begebenen Kapitals anderer Instrumente kommt, nicht zulässig.“
  * § 26b Abs 6 Satz 1: „Mit der Bekanntmachung des Beschlusses gemäß Abs. 2 gilt das Kapital gemäß Abs. 1 als eingezogen.“
  * § 26b Abs 6 Satz 2: „Damit steht dem Berechtigten aus Kapital gemäß Abs. 1 unter Berücksichtigung von Abs. 5 ausschließlich das Recht auf Barabfindung gemäß Abs. 4 zu.“
  * § 26b Abs 6 Satz 3: „In der Bekanntmachung sind die Berechtigten aus Kapital gemäß Abs. 1 auf ihre mit der Abfindung verbundenen Rechte hinzuweisen.“
  * § 26b Abs 6 Satz 4: „Über Kapital gemäß Abs.1 ausgestellte Urkunden sind vom Kreditinstitut einzubehalten.“
  * § 26b Abs 7 Satz 1: „Kann der Abfindungsbetrag für das Kapital gemäß Abs. 1 nicht einem Konto gutgebracht werden oder disponiert der Berechtigte aus Kapital gemäß Abs. 1 nicht über den Abfindungsbetrag, ist dieser einem Treuhänder zu überantworten, der im Beschluss über die Einziehung zu bestellen ist.“
  * § 26b Abs 7 Satz 2: „Dem Treuhänder obliegt die weitere Abwicklung.“
  * § 26b Abs 7 Satz 3: „Er kann sich dabei der Unterstützung des Kreditinstitutes bedienen.“
  * § 26b Abs 8 Satz 1: „Das Kapital gemäß Abs. 1 ist zu Lasten des aus der Jahresbilanz sich ergebenden Bilanzgewinnes oder einer freien Rücklage einzuziehen.“
  * § 26b Abs 8 Satz 2: „Kapital gemäß Abs. 1 kann auch eingezogen werden, wenn Kapital gleicher oder besserer Qualität ersatzweise beschafft wird.“
* **§ 27 BWG:**
  * § 27 Satz 1: „Kreditgenossenschaften oder Verwaltungsgenossenschaften als ehemalige Kreditgenossenschaften (§ 92 Abs. 8) können im Genossenschaftsvertrag festlegen, dass die Haftung ihrer Mitglieder auf den Geschäftsanteil beschränkt ist (§ 86a GenG).“
  * § 27 Satz 2: „Die dafür erforderliche Änderung des Genossenschaftsvertrags kann bei Entfall von gemäß Art. 484 Abs. 5 und Art. 486 Abs. 4 lit. g der Verordnung (EU) Nr. 575/2013 anrechenbaren Haftsummenzuschlägen nur beschlossen werden, wenn ein nach den Rechtsvorschriften über die Genossenschaftsrevision zu bestellender Revisor in einem schriftlichen Gutachten bestätigt, dass die Einhaltung der Ordnungsnormen gemäß Teil 2 bis 8 der Verordnung (EU) Nr. 575/2013 weiterhin auch ohne Anrechnung eines Haftsummenzuschlags gewährleistet ist.“
  * § 27 Satz 3: „Im Übrigen gilt für die Beschränkung der Haftung auf den Geschäftsanteil § 33a GenG mit der Maßgabe, dass die unmittelbare Verständigung bekannter Gläubiger nach § 33a Abs. 1 letzter Satz GenG unterbleiben kann, wenn der Revisor in seinem Gutachten ausspricht, dass die Beschränkung der Haftung auf den Geschäftsanteil mit den Belangen der Gläubiger der Genossenschaft vereinbar ist.“
  * § 27 Satz 4: „Die Haftung des Revisors für den Inhalt seines Gutachtens richtet sich nach § 10 GenRevG 1997 in Verbindung mit § 62a.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. §§ 26 bis 26b: keine Treffer. § 27: Justiz 3, VwGH 31; die VwGH-Rechtssätze betreffen die frühere Großveranlagungsregel
des § 27, ebenso OGH RS0098335 (6 Ob 287/00z). Zur geltenden Fassung des § 27 Satz 2:

* **OLG Wien 28 R 29/14m** (RW0000769, 9. April 2014): »Die Eintragung einer Satzungsänderung, womit die Haftung von
  Genossenschaftern auf die ab dem 1. Jänner 2014 gezeichneten Geschätsanteile beschränkt wurde, setzt zwar kein Gutachten eines
  Revisors iSd § 27 zweiter Satz BWG IdF BGBI I 2013/184, wohl aber ein Aufgebotsverfahren nach § 33a GenG voraus.« (Schreibung
  wie im Rechtssatz.)

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Beträge in Cent. Gelten die §§ 26 bis 27 nach § 3 für ein Institut nicht, ist das Ergebnis `offen`: Dann entscheidet anderes
Recht. Das Vielfache, die Börsenkurse und ob die Lage angespannt oder die Verwässerung unangemessen ist, sind Eingaben. Bei der Zuzahlung ist eine negative Kursdifferenz als 0 gerechnet. „Innerhalb von sechs Monaten vor der
Bekanntmachung“ zählt den Tag sechs Monate davor mit und den Tag der Bekanntmachung nicht. Die Zustimmung nach § 26b Abs 1 Satz 4
verlangt das Modell auch, wenn aus FinStaG-Kapital nur ein Teil einer Emission oder Tranche eingezogen wird; der Satz nennt
ausdrücklich nur „einzelner Tranchen“, man kann ihn also enger lesen.

## Nicht modelliert

* @nicht-modelliert p26a/abs1/satz1, p26a/abs1/satz2: Befugnis zur Begebung, ohne eigene Bedingung.
* @nicht-modelliert p26a/abs1/satz3: Umfang der Aktionärsrechte ohne Stimmrecht.
* @nicht-modelliert p26a/abs2/satz1: Vielfaches der Dividende nach der Vereinbarung.
* @nicht-modelliert p26a/abs3, p26a/abs4: Verweis auf Kapitalherabsetzung und Ausgleich bei Änderung der Vermögensrechte.
* @nicht-modelliert p26a/abs5/satz1, p26a/abs5/satz2, p26a/abs5/satz3: Teilnahme- und Auskunftsrechte ohne Bedingung.
* @nicht-modelliert p26a/abs6/satz2: Verweis auf §§ 65 bis 66a AktG (`AktG/ErwerbEigenerAktien65`).
* @nicht-modelliert p26b/abs1/satz5: Zuständigkeit für die Zustimmung des Bundes.
* @nicht-modelliert p26b/abs2/satz1: Organe und Mehrheiten wie bei der Hereinnahme, nach Satzung und Gesellschaftsrecht.
* @nicht-modelliert p26b/abs3/satz2, p26b/abs4/satz2, p26b/abs4/satz3: Inhalt der Bekanntmachung, angemessene Barabfindung und Verweis auf das UmwG.
* @nicht-modelliert p26b/abs6/satz1, p26b/abs6/satz2, p26b/abs6/satz3, p26b/abs6/satz4: Wirkungen der Bekanntmachung.
* @nicht-modelliert p26b/abs7/satz1, p26b/abs7/satz2, p26b/abs7/satz3: Treuhänder.
* @nicht-modelliert p27/t1/satz1: Befugnis zur Haftungsbeschränkung im Genossenschaftsvertrag (§ 86a GenG).
* @nicht-modelliert p27/t1/satz3: Verweis auf § 33a GenG samt Entfall der Verständigung nach Ausspruch des Revisors.
* @nicht-modelliert p27/t1/satz4: Haftung des Revisors.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26 bis 27 BWG: Pflichtwandelanleihen, stimmrechtslose Anteile und ihre Höchstmaße, Einziehung, Haftung bei Kreditgenossenschaften | `bwg_pflichtwandel`, `bwg_stimmrechtslos`, `bwg_einziehung`, `bwg_einziehung_angebot`, `bwg_genossenschaft`

namespace AustrianLawLean.BWG.Kapitalinstrumente

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-! ## § 26 Pflichtwandelschuldverschreibungen -/

/-- Rechtsform des Instituts. -/
inductive Rechtsform where
  | aktiengesellschaft | genossenschaft | sonstige
  deriving DecidableEq, Repr

/-- § 26: Passt die Ausgabe zu § 26? Fehlt die Wandlung in hartes Kernkapital bei vorab bestimmtem Auslöseereignis, das
    bestimmte oder bestimmbare Wandlungsverhältnis oder bei der Genossenschaft die unbefristete, unwiderrufliche
    Beitrittserklärung, `nein`; sonst `offen` (bei Aktiengesellschaften gelten auch §§ 159 und 174 AktG). Andere Rechtsformen
    nennt § 26 nicht (`offen`).
    * @key p26/abs1/satz1
    * @key p26/abs1/satz2
    * @key p26/abs2/satz1
    * @key p26/abs2/satz2 -/
def pflichtwandelAusgabe (investment : Bool) (u : Umfang) (r : Rechtsform) (wandlungBeiEreignis verhaeltnisBestimmbar
    beitrittserklaerung : Bool) : Wertung :=
  nurWennGilt investment u .gesellschaft (match r with
    | .aktiengesellschaft => if wandlungBeiEreignis && verhaeltnisBestimmbar then .offen else .nein
    | .genossenschaft => if wandlungBeiEreignis && verhaeltnisBestimmbar && beitrittserklaerung then .offen else .nein
    | .sonstige => .offen)

/-! ## § 26a Instrumente ohne Stimmrecht -/

/-- § 26a Abs 2 Satz 2 und Abs 7: Ausgabe von Instrumenten ohne Stimmrecht. `nein`, wenn ein nachzuzahlender Vorzugsbetrag
    vorgesehen ist, die Instrumente ein Drittel des Grundkapitals übersteigen oder Instrumente und Vorzugsaktien zusammen die Hälfte;
    sonst `offen`.
    * @key p26a/abs2/satz2
    * @key p26a/abs7/satz1
    * @key p26a/abs7/satz2 -/
def stimmrechtslosZulaessig (investment : Bool) (u : Umfang) (nachzuzahlenderVorzug : Bool) (instrumente vorzugsaktien grundkapital : Nat) :
    Wertung :=
  nurWennGilt investment u .gesellschaft
    (if nachzuzahlenderVorzug || decide (grundkapital < 3 * instrumente) || decide (grundkapital < 2 * (instrumente + vorzugsaktien))
     then .nein else .offen)

/-- § 26a Abs 6 Satz 1: Die eigenen Instrumente im Institut, in abhängigen Unternehmen und bei der herrschenden Gesellschaft
    dürfen zusammen 10 vH der ausgegebenen nicht übersteigen. * @key p26a/abs6/satz1 -/
def eigeneInstrumenteZulaessig (institut abhaengige herrschende ausgegeben : Nat) : Bool :=
  decide (10 * (institut + abhaengige + herrschende) ≤ ausgegeben)

/-! ## § 26b Einziehung -/

/-- § 26b Abs 1: Was eingezogen wird. `finstag`: Kapital auf Grundlage des FinStaG. -/
inductive Einziehungsumfang where
  /-- Das gesamte Kapital. -/
  | gesamt
  /-- Einzelne, schon bei der Emission unterschiedene Tranchen zur Gänze. -/
  | tranchen (finstag zustimmungBerechtigte : Bool)
  /-- Teilweise aus Emissionen oder Tranchen. -/
  | teilweise (gleichbehandlung finstag zustimmungBerechtigte : Bool)
  deriving DecidableEq, Repr

/-- Abs 1: Ist der Umfang zulässig? -/
def umfangZulaessig : Einziehungsumfang → Bool
  | .gesamt => true
  | .tranchen finstag z => !finstag || z
  | .teilweise gb finstag z => gb && (!finstag || z)

/-- Die Voraussetzungen der Einziehung außer dem Umfang. -/
structure Einziehung where
  /-- Bewilligung der FMA nach Art 77 CRR. -/
  bewilligung : Bool
  /-- Beschluss der zuständigen Organe mit den Mehrheiten der Hereinnahme. -/
  beschluss : Bool
  /-- Angespannte Finanz- und Liquidationssituation. -/
  angespannt : Bool
  /-- Unangemessene Verwässerung des sonstigen Kapitals. -/
  verwaesserung : Bool
  /-- Bilanzgewinn oder freie Rücklage zur Deckung, oder Ersatzbeschaffung von gleicher oder besserer Qualität. -/
  deckungOderErsatz : Bool

/-- § 26b: Darf das Kapital ohne Stimmrecht eingezogen werden? Bei börsennotierten Aktien geht ein Umtauschangebot voraus
    (`angebot`, siehe `angebotRechtzeitig`). Fehlt eine geprüfte Voraussetzung, `nein`; sonst `offen`, weil etwa die
    Barabfindung (Abs 4) und die Bekanntmachung (Abs 6) dazukommen.
    * @key p26b/abs1/satz1
    * @key p26b/abs1/satz2
    * @key p26b/abs1/satz3
    * @key p26b/abs1/satz4
    * @key p26b/abs4/satz1
    * @key p26b/abs5
    * @key p26b/abs8/satz1
    * @key p26b/abs8/satz2 -/
def einziehungZulaessig (investment : Bool) (u : Umfang) (umfang : Einziehungsumfang) (boersennotiert angebot : Bool)
    (e : Einziehung) : Wertung :=
  nurWennGilt investment u .gesellschaft
    (if umfangZulaessig umfang && e.bewilligung && e.beschluss && (!boersennotiert || angebot) && !e.angespannt &&
      !e.verwaesserung && e.deckungOderErsatz then .offen else .nein)

/-- § 26b Abs 2 Satz 2: Die Satzung kann den Vorstand für höchstens fünf Jahre ermächtigen. * @key p26b/abs2/satz2 -/
def ermaechtigungZulaessig (jahre : Nat) : Bool := decide (jahre ≤ 5)

/-- § 26b Abs 3 Satz 1: Lag das Umtauschangebot innerhalb von sechs Monaten vor der Bekanntmachung der Einziehung?
    * @key p26b/abs3/satz1 -/
def angebotRechtzeitig (angebot bekanntmachung : Datum) : Bool :=
  Datum.lt angebot bekanntmachung && Datum.le bekanntmachung (Datum.plusMonate angebot 6)

/-- § 26b Abs 3 Satz 3: Höchstens die Differenz der Durchschnittskurse (zwanzig Börsentage) darf zugezahlt werden.
    * @key p26b/abs3/satz3 -/
def zuzahlungZulaessig (zuzahlung aktienkurs instrumentkurs : Nat) : Bool := decide (zuzahlung ≤ aktienkurs - instrumentkurs)

/-! ## § 27 Haftung bei Kreditgenossenschaften -/

/-- § 27 Satz 2: Darf die Änderung des Genossenschaftsvertrags zur Beschränkung der Haftung beschlossen werden? Entfallen dabei
    anrechenbare Haftsummenzuschläge, braucht es das Gutachten des Revisors (sonst `nein`). Im Übrigen gilt § 33a GenG (`offen`).
    * @key p27/t1/satz2 -/
def haftungsbeschraenkungBeschliessbar (investment : Bool) (u : Umfang) (entfaelltZuschlag revisorBestaetigt : Bool) : Wertung :=
  nurWennGilt investment u .gesellschaft (if entfaelltZuschlag && !revisorBestaetigt then .nein else .offen)

private def einziehungMuster : Einziehung := ⟨true, true, false, false, true⟩

/-- **Pflichtwandelanleihen:** AG und Genossenschaft brauchen Auslöser und bestimmbares Verhältnis, die Genossenschaft zusätzlich
    die Beitrittserklärung; sonst bleibt es offen. -/
theorem bwg_pflichtwandel :
    pflichtwandelAusgabe false .keine .aktiengesellschaft true true false = .offen ∧
    pflichtwandelAusgabe false .keine .aktiengesellschaft false true true = .nein ∧
    pflichtwandelAusgabe false .keine .aktiengesellschaft true false true = .nein ∧
    pflichtwandelAusgabe false .keine .genossenschaft true true false = .nein ∧
    pflichtwandelAusgabe false .keine .genossenschaft true true true = .offen ∧
    pflichtwandelAusgabe false .keine .sonstige false false false = .offen ∧
    pflichtwandelAusgabe false .ganz .aktiengesellschaft false false false = .offen := by
  decide

/-- **Höchstmaße:** Genau ein Drittel ist zulässig, ein Cent mehr nicht; mit Vorzugsaktien die Hälfte; eigene Instrumente 10 vH. -/
theorem bwg_stimmrechtslos :
    stimmrechtslosZulaessig false .keine false 100 0 300 = .offen ∧ stimmrechtslosZulaessig false .keine false 101 0 300 = .nein ∧
    stimmrechtslosZulaessig false .keine false 100 50 300 = .offen ∧ stimmrechtslosZulaessig false .keine false 100 51 300 = .nein ∧
    stimmrechtslosZulaessig false .keine true 1 0 300 = .nein ∧
    eigeneInstrumenteZulaessig 5 3 2 100 = true ∧ eigeneInstrumenteZulaessig 5 3 3 100 = false ∧
    stimmrechtslosZulaessig false .ganz true 100 0 100 = .offen := by
  decide

/-- **Einziehung:** Bewilligung, Beschluss und Deckung sind nötig; in angespannter Lage oder bei Verwässerung ist sie unzulässig;
    einzelne FinStaG-Tranchen brauchen die Zustimmung, Teile die Gleichbehandlung. -/
theorem bwg_einziehung :
    einziehungZulaessig false .keine .gesamt false false einziehungMuster = .offen ∧
    einziehungZulaessig false .keine .gesamt true false einziehungMuster = .nein ∧
    einziehungZulaessig false .keine .gesamt true true einziehungMuster = .offen ∧
    einziehungZulaessig false .keine .gesamt false false { einziehungMuster with bewilligung := false } = .nein ∧
    einziehungZulaessig false .keine .gesamt false false { einziehungMuster with angespannt := true } = .nein ∧
    einziehungZulaessig false .keine .gesamt false false { einziehungMuster with verwaesserung := true } = .nein ∧
    einziehungZulaessig false .keine .gesamt false false { einziehungMuster with deckungOderErsatz := false } = .nein ∧
    einziehungZulaessig false .keine .gesamt false false { einziehungMuster with beschluss := false } = .nein ∧
    einziehungZulaessig false .keine (.tranchen true false) false false einziehungMuster = .nein ∧
    einziehungZulaessig false .keine (.tranchen true true) false false einziehungMuster = .offen ∧
    einziehungZulaessig false .keine (.tranchen false false) false false einziehungMuster = .offen ∧
    einziehungZulaessig false .keine (.teilweise false false false) false false einziehungMuster = .nein ∧
    einziehungZulaessig false .keine (.teilweise true false false) false false einziehungMuster = .offen ∧
    einziehungZulaessig false .keine (.teilweise true true false) false false einziehungMuster = .nein ∧
    ermaechtigungZulaessig 5 = true ∧ ermaechtigungZulaessig 6 = false := by
  decide

/-- **Umtauschangebot:** Sechs Monate vor der Bekanntmachung am 15. September 2027 beginnen mit dem 15. März; Zuzahlung bis zur
    Kursdifferenz. -/
theorem bwg_einziehung_angebot :
    angebotRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = true ∧ angebotRechtzeitig ⟨2027, 3, 14⟩ ⟨2027, 9, 15⟩ = false ∧
    angebotRechtzeitig ⟨2027, 9, 14⟩ ⟨2027, 9, 15⟩ = true ∧ angebotRechtzeitig ⟨2027, 9, 15⟩ ⟨2027, 9, 15⟩ = false ∧
    zuzahlungZulaessig 30 130 100 = true ∧ zuzahlungZulaessig 31 130 100 = false ∧ zuzahlungZulaessig 0 90 100 = true ∧
    zuzahlungZulaessig 1 90 100 = false ∧
    einziehungZulaessig false .ganz .gesamt true false einziehungMuster = .offen := by
  decide +kernel

/-- **Genossenschaftshaftung:** Fallen Haftsummenzuschläge weg, braucht es das Revisorgutachten. -/
theorem bwg_genossenschaft :
    haftungsbeschraenkungBeschliessbar false .keine true false = .nein ∧
    haftungsbeschraenkungBeschliessbar false .keine true true = .offen ∧
    haftungsbeschraenkungBeschliessbar false .keine false false = .offen ∧
    haftungsbeschraenkungBeschliessbar false .ganz true false = .offen := by
  decide

end AustrianLawLean.BWG.Kapitalinstrumente
