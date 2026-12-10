import AustrianLawLean.BDG.Ernennung

/-!
# Landeslehrer: Aufnahme, Kündigung, Definitivstellung und Entlassung (§§ 1, 4, 9, 10, 18 LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 1 (`NOR40229808`), § 4 (`NOR40197121`), § 9 (`NOR40249583`), § 10 (`NOR40267051`), § 18 (`NOR12111853`). Alle fünf lauten in den
Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich (mit `--datum` geprüft); eine kundgemachte künftige Fassung gibt es nicht.

**Wo das LDG steht:** Art 14 Abs 2 B-VG: „Bundessache ist die Gesetzgebung, Landessache die Vollziehung in den Angelegenheiten des Dienstrechtes und des
Personalvertretungsrechtes der Lehrer für öffentliche Pflichtschulen, soweit im Abs. 4 lit. a nicht anderes bestimmt ist.“ (`NOR40197291`). Das LDG ist
also im Kern ein **unmittelbar anwendbares Bundesgesetz**; einzelne Bestimmungen sind aber ausdrücklich als „(Grundsatzbestimmung)“ gekennzeichnet und binden nur
die Landesgesetzgebung: § 39 Abs 2 (Naturalwohnungen), § 109 Abs 2 und 3 (Krankenfürsorgeeinrichtungen) und § 110 Abs 2 und 3 (Unfallfürsorgeeinrichtungen); abgefragt mit
`ris.py "LDG 1984" § 39`, `§ 109`, `§ 110` (Fassung 9. 12. 2026). Alle in den Modulen modellierten Bestimmungen (§§ 1, 4, 9, 10, 12, 13c, 14, 17, 18, 43 bis 46, 50 bis 53, 57 bis 59, 70, 72)
tragen diese Kennzeichnung nicht; ob sie sonst Grundsatzcharakter haben, wurde nicht geprüft. Den Ländern bleibt die Behördenzuständigkeit (Art 14 Abs 4 lit a B-VG; § 2 LDG verweist darauf) und,
wo das Bundesgesetz ermächtigt, die Ausführung einzelner Bestimmungen. Landes-Ausführungsgesetze werden nicht modelliert.

Zitate:
* **§ 1 Abs 2 LDG:** „Die Aufnahme in ein öffentlich-rechtliches Dienstverhältnis im Sinne des Abs. 1 ist nicht zulässig, wenn die oder der zu Ernennende
  dem Entlohnungsschema Pädagogischer Dienst angehört oder angehört hat.“
* **§ 4 Abs 1 LDG:** „Allgemeine Ernennungserfordernisse sind 1. die österreichische Staatsbürgerschaft oder unbeschränkter Zugang zum österreichischen
  Arbeitsmarkt, 2. die volle Handlungsfähigkeit, 3. die persönliche und fachliche Eignung für die Erfüllung der Aufgaben, die mit der vorgesehenen
  Verwendung verbunden sind, und 4. ein Lebensalter von mindestens 18 Jahren beim Eintritt in den Landesdienst.“
* **§ 4 Abs 2 Satz 1 LDG:** „Das Erfordernis der fachlichen Eignung gemäß Abs. 1 Z 3 umfaßt auch die Beherrschung der deutschen Sprache in Wort und Schrift.“
* **§ 4 Abs 4 und 5 LDG:** „Die besonderen Ernennungserfordernisse werden durch die Anlage zu diesem Bundesgesetz geregelt. (5) Voraussetzung für die
  Ernennung zum Landeslehrer ist eine Bewerbung.“
* **§ 9 Abs 1 und 2 LDG:** „Das Dienstverhältnis ist zunächst provisorisch. (2) Das provisorische Dienstverhältnis kann mit Bescheid gekündigt werden. Die
  Kündigungsfrist beträgt während der ersten sechs Monate des Dienstverhältnisses (Probezeit) […] einen Kalendermonat, nach Ablauf der Probezeit […] zwei
  Kalendermonate und nach Vollendung des zweiten Dienstjahres […] drei Kalendermonate. Die Kündigungsfrist hat mit Ablauf eines Kalendermonates zu enden.“
* **§ 9 Abs 3 LDG:** „Während der Probezeit ist die Kündigung ohne Angabe von Gründen, später nur mit Angabe des Grundes möglich. Auf den Landeslehrer, der
  unmittelbar vor Beginn des Dienstverhältnisses mindestens ein Jahr in einem vertraglichen Dienstverhältnis zum Land im Lehrer- beziehungsweise
  Erzieherdienst zugebracht hat, sind die Bestimmungen über die Probezeit nicht anzuwenden.“
* **§ 9 Abs 4 LDG:** „Kündigungsgründe sind insbesondere: 1. Mangel der für die Erfüllung der dienstlichen Aufgaben erforderlichen gesundheitlichen Eignung,
  2. unbefriedigender Arbeitserfolg, 3. pflichtwidriges Verhalten, 4. Bedarfsmangel.“
* **§ 9 Abs 6 LDG:** „Die Landesehrperson im provisorischen Dienstverhältnis darf nicht aufgrund der Beantragung, Inanspruchnahme oder Ausübung 1. einer
  Herabsetzung der Jahresnorm bzw. Lehrverpflichtung zur Betreuung eines Kindes nach § 46, 2. einer Pflegeteilzeit nach § 46a, 3. einer zulässigen
  Nebenbeschäftigung nach § 40, 4. eines Frühkarenzurlaubes nach § 58e oder 5. einer Pflegefreistellung nach § 59 gekündigt werden. Gleiches gilt für das
  Verlangen nach Zurverfügungstellung von Informationen zum Dienstverhältnis gemäß § 5a.“
* **§ 9 Abs 8 LDG:** „Ist die Landeslehrperson der Ansicht, aufgrund eines in Abs. 6 Z 3 bis 5 genannten Umstandes oder des Verlangens nach
  Zurverfügungstellung von Informationen zum Dienstverhältnis gemäß § 5a gekündigt worden zu sein, trägt der Dienstgeber die Beweislast dafür, dass die
  Kündigung aus anderen Gründen erfolgt ist.“
* **§ 10 Abs 1 LDG:** „Das Dienstverhältnis wird auf Antrag des Landeslehrers definitiv, wenn er die Ernennungserfordernisse erfüllt und eine Dienstzeit von
  sechs Jahren im provisorischen Dienstverhältnis vollendet hat. Der Eintritt der Definitivstellung ist mit Bescheid festzustellen.“
* **§ 10 Abs 2 LDG:** „Die Definitivstellung wird durch eine Beeinträchtigung der persönlichen Eignung des Landeslehrers nicht gehindert, wenn diese
  Beeinträchtigung auf Grund eines Dienstunfalles eingetreten ist, den der Landeslehrer nach einer Dauer des provisorischen Dienstverhältnisses von vier
  Jahren erlitten hat.“
* **§ 10 Abs 3 LDG (Einleitung):** „In die Zeit des provisorischen Dienstverhältnisses können Zeiten 1. eines Dienstverhältnisses nach § 12 Abs. 2 Z 1 oder 2
  GehG, 2. einer gleichwertigen Berufstätigkeit oder eines gleichwertigen Verwaltungspraktikums nach § 12 Abs. 2 Z 1a GehG, oder 3. einer nützlichen
  Berufstätigkeit oder eines nützlichen Verwaltungspraktikums nach § 12 Abs. 3 GehG ganz oder zum Teil, im Fall der Z 2 und 3 bis zum Höchstausmaß von zwei
  Jahren, eingerechnet werden, soweit sie zur Gänze als Vordienstzeiten auf das Besoldungsdienstalter angerechnet worden sind. Diese Einrechnung wird auch für
  die in Abs. 2 angeführte Frist von vier Jahren wirksam.“
* **§ 10 Abs 5 LDG:** „Die Wirkung des Abs. 1 tritt während eines Disziplinarverfahrens und bis zu drei Monate nach dessen rechtskräftigem Abschluß nicht ein.
  Wird jedoch das Disziplinarverfahren eingestellt oder der Landeslehrer freigesprochen, tritt die Wirkung des Abs. 1 rückwirkend ein. Im Falle eines
  Schuldspruches ohne Strafe kann mit Bescheid festgestellt werden, daß die Wirkung des Abs. 1 rückwirkend eintritt, wenn 1. die Schuld des Landeslehrers
  gering ist, 2. die Tat keine oder nur unbedeutende Folgen nach sich gezogen hat und 3. keine dienstlichen Interessen entgegenstehen.“
* **§ 10 Abs 6 LDG:** „Endet das Disziplinarverfahren anders als durch Einstellung, Freispruch oder Schuldspruch ohne Strafe und sind außerdem die
  Voraussetzungen des Abs. 1 erfüllt, kann die landesgesetzlich dazu berufene Behörde aus berücksichtigungswürdigen Gründen schon während des dreimonatigen
  Zeitraumes eine Definitivstellung vornehmen.“
* **§ 18 LDG:** „Der Landeslehrer, über den zweimal aufeinanderfolgend die Feststellung getroffen worden ist, daß er den von ihm zu erwartenden Arbeitserfolg
  nicht aufgewiesen hat, ist mit Rechtskraft der zweiten Feststellung entlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §9" --gericht Vwgh --text` (18 Treffer, die ersten zehn gelesen) und `"LDG 1984 §10"` (26 Treffer, die ersten zehn gelesen).
* **VwGH 2013/12/0208 (ECLI:AT:VWGH:2016:2013120208.X03, Rechtssatz):** „Für den Fall, dass sowohl der Kündigungsgrund der mangelnden gesundheitlichen Eignung
  als auch das eine Ruhestandsversetzung bewirkende Kriterium der Dienstunfähigkeit erfüllt sind, besteht eine Normenkollision. Diese ist nicht von der
  Rechtsfolgen-, sondern von der Tatbestandsseite her zu lösen […]. § 9 LDG 1984 enthält gegenüber § 12 LDG 1984 als weiteres Tatbestandsmerkmal den Umstand,
  dass der Mangel der gesundheitlichen Eignung während des provisorischen Dienstverhältnisses eingetreten oder hervorgekommen ist, weshalb die Vorschrift des
  § 9 LDG 1984 eine Norm darstellt, der nach dem Grundsatz der Spezialität gegenüber der Ruhestandsversetzung nach § 12 LDG 1984 der Vorrang zukommt.“
  Das Modell bildet das als `LDG.Ernennung.vorrang` ab.
* **VwGH Ra 2021/12/0037 (ECLI:AT:VWGH:2023:RA2021120037.L04, Stammrechtssatz):** „Der Eintritt der Definitivstellung setzt nach dem klaren Wortlaut des § 10 Abs. 1
  LDG 1984 einen darauf gerichteten Antrag des Lehrers voraus, welcher für die gesetzliche Folge des Eintrittes der Definitivstellung konstitutiv ist. Ein
  solcher Antrag wirkt nicht auf den Zeitpunkt des (kumulativen) Vorliegens der Definitivstellungserfordernisse zurück, weshalb die Frage, ob dieselben
  (kumulativ) vorlagen, erst ab dem Zeitpunkt der Antragstellung auf Definitivstellung zu prüfen sind“. Der Stichtag von `LDG.Ernennung.definitivstellung` ist deshalb der Tag des Antrags.
* **VwGH Ra 2021/12/0037 (ECLI:AT:VWGH:2023:RA2021120037.L05, Stammrechtssatz):** „Das provisorische Dienstverhältnis bleibt bis zur Erlassung eines die
  eingetretene Definitivstellung des Beamten aussprechenden Bescheides der Dienstbehörde auch nach Ablauf der in § 10 Abs. 1 LDG 1984 genannten Frist
  vorerst noch ein provisorisches“. Das Modell rechnet die Wirkung zum Stichtag des Antrags; der Feststellungsbescheid ist nicht modelliert.
* **VwGH Ra 2021/12/0037 (ECLI:AT:VWGH:2023:RA2021120037.L06):** „Ein pflichtwidriges Verhalten als Kündigungsgrund kann auch durch eine einmalige Handlung des
  Beamten verwirklicht werden.“ Ob ein Kündigungsgrund vorliegt, ist Wertung; das Modell nimmt ihn als Parameter (`LDG.Ernennung.Kuendigungsgrund`).

## Befunde

* **Kündigungsfrist (`kuendigungsfrist_grenzen`):** Der letzte Tag der Probezeit ist der Tag vor dem Tag gleicher Benennung sechs Monate nach Dienstbeginn: Bei Dienstbeginn
  am 1. 9. 2026 ist am 28. 2. 2027 die Frist noch ein Monat, am 1. 3. 2027 zwei, am 31. 8. 2028 noch zwei und am 1. 9. 2028 drei Monate. Das Dienstverhältnis endet mit Ablauf
  eines Kalendermonats (`LDG.Ernennung.kuendigungsende`).
* **Probezeit entfällt erst ab zwölf Monaten (`probezeit_entfaellt_grenze`):** Wer unmittelbar davor elf Monate im vertraglichen Landesdienst war, hat die Probezeit; mit zwölf
  Monaten nicht.
* **Verbotene Anlässe gehen vor (`anlass_geht_vor`):** Eine Kündigung wegen einer der Anlässe des Abs 6 ist auch in der Probezeit unzulässig; die Beweislast liegt beim Dienstgeber nur bei
  Nebenbeschäftigung, Frühkarenz, Pflegefreistellung und dem Verlangen nach Informationen (`beweislast_nur_ab_nebenbeschaeftigung`), nicht bei Kinderteilzeit und Pflegeteilzeit.
* **Spezialität der Kündigung (`vorrang_kuendigung`):** Ist die gesundheitliche Eignung im provisorischen Dienstverhältnis weggefallen und zugleich dauernde Dienstunfähigkeit gegeben,
  hat die Kündigung nach § 9 Vorrang vor der Ruhestandsversetzung nach § 12 (VwGH 2013/12/0208).
* **Definitivstellung (`dienstzeit_grenze`, `hemmung_grenze`):** Es genügen 72 Monate einschließlich der eingerechneten Zeiten; ein Disziplinarverfahren hemmt die Wirkung bis einschließlich
  des Tages, der drei Monate nach der Rechtskraft dieselbe Zahl trägt, außer bei Einstellung, Freispruch oder Schuldspruch ohne Strafe mit Bescheid nach Abs 5 Satz 3.
* **Entlassung wegen mangelnden Arbeitserfolges (`entlassung_zweimal_hintereinander`):** Nur zwei aufeinanderfolgende negative Feststellungen genügen; zwei durch eine positive getrennte nicht.

**Annahmen und Lesarten:**
* Die Frist des Abs 2 beginnt mit dem **Tag der Zustellung** des Kündigungsbescheides (wie im Modul `BDG.Ernennung`); zum Zeitpunkt, in dem die Kündigung „erfolgt“, wurde keine Entscheidung gelesen. **Issue-Kandidat.**
* „Während der ersten sechs Monate“ endet am Tag vor dem Tag gleicher Benennung sechs Monate nach Dienstbeginn (Klemmregel nach § 902 Abs 2 ABGB, `Grundlagen.Datum.plusMonate`); beginnt das Dienstverhältnis
  an einem 31., kann das Ende der Probezeit mit der Klemmregel um einen Tag früher fallen (Randfall, nicht entschieden). Die Dienstjahre rechnen ebenso.
* **Höchstausmaß der Einrechnung (Abs 3):** „im Fall der Z 2 und 3 bis zum Höchstausmaß von zwei Jahren“ lässt zwei Lesarten zu: zwei Jahre je Ziffer (`LDG.Ernennung.eingerechneteMonate`) oder zwei Jahre für Z 2 und Z 3 zusammen
  (`LDG.Ernennung.eingerechneteMonateGemeinsam`). Das Modell entscheidet nicht; `einrechnung_lesarten` zeigt den Unterschied. **Issue-Kandidat.**
* „Bis zu drei Monate nach dessen rechtskräftigem Abschluß“ (Abs 5) rechnet das Modell einschließlich des Tages, der drei Monate nach der Rechtskraft dieselbe Zahl trägt (`Grundlagen.Datum.plusMonate`); eine Verschiebung nach § 33 Abs 2 AVG (Samstag, Sonntag, Feiertag) wird nicht angewendet; ob § 33 AVG für diese Frist gilt, ist offen (Lesart, keine Entscheidung gefunden). **Issue-Kandidat.**
* Kündigungsgründe sind „insbesondere“ vier; `LDG.Ernennung.Kuendigungsgrund.sonstiger` steht für jeden anderen Grund. Ob er trägt, ist Wertung.
* Die besonderen Ernennungserfordernisse der Anlage 1 sind ein Parameter (`besondereErfordernisse`).

## Nicht modelliert

* Die Anlage 1 (besondere Ernennungserfordernisse je Lehramt), Ausschreibung und Auswahl (§§ 4a, 4b), der Ernennungsbescheid (§ 5), Informationen zum Dienstverhältnis (§ 5a), Angelobung (§ 7).
* Die Begründung der Kündigung in der Probezeit auf Verlangen (Abs 7), der Bericht des Leiters (Abs 5), die Einrechnung im Einzelnen (GehG § 12; Wertung nach Abs 4) und die Wahrung der Definitivstellung beim Länderwechsel (Abs 7).
* Landes-Ausführungsgesetze, die Behördenzuständigkeit (§ 2) und das Verfahren vor dem Landesverwaltungsgericht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Ernennung

open Grundlagen
open Grundlagen.Datum

/-! ## Anwendungsbereich (§ 1 Abs 2 LDG) -/

/-- § 1 Abs 2: Eine Aufnahme in ein öffentlich-rechtliches Dienstverhältnis ist nicht zulässig, wenn die zu ernennende Person dem
    Entlohnungsschema Pädagogischer Dienst angehört oder angehört hat. `paedagogischerDienst` sagt, ob das zutrifft. -/
def oeffentlichRechtlichZulaessig (paedagogischerDienst : Bool) : Bool := !paedagogischerDienst

/-- Befund: Wer dem Entlohnungsschema Pädagogischer Dienst angehört oder angehört hat, kann nicht öffentlich-rechtlich aufgenommen werden; alle anderen schon (soweit § 4 erfüllt ist). -/
theorem pd_schema_keine_aufnahme :
    oeffentlichRechtlichZulaessig true = false ∧ oeffentlichRechtlichZulaessig false = true := by
  decide

/-! ## Ernennungserfordernisse (§ 4 LDG) -/

/-- Die allgemeinen und formalen Ernennungserfordernisse, die fehlen können (§ 4 Abs 1, 4 und 5). -/
inductive Mangel where
  /-- Abs 1 Z 1: weder österreichische Staatsbürgerschaft noch unbeschränkter Arbeitsmarktzugang. -/
  | staatsbuergerschaftOderArbeitsmarkt
  /-- Abs 1 Z 2: keine volle Handlungsfähigkeit. -/
  | handlungsfaehigkeit
  /-- Abs 1 Z 3 und Abs 2: persönliche oder fachliche Eignung (einschließlich Deutsch). -/
  | eignung
  /-- Abs 1 Z 4: jünger als 18 Jahre beim Eintritt in den Landesdienst. -/
  | mindestalter
  /-- Abs 5: keine Bewerbung. -/
  | keineBewerbung
  /-- Abs 4 mit Anlage 1: besondere Ernennungserfordernisse nicht erfüllt. -/
  | besondereErfordernisse
  deriving DecidableEq, Repr

/-- Sachverhalt einer Bewerbung für § 4 LDG. Alle Felder sind Angaben des Aufrufers. -/
structure Bewerbung where
  /-- Besitzt die österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- Hat unbeschränkten Zugang zum österreichischen Arbeitsmarkt. -/
  unbeschraenkterArbeitsmarktzugang : Bool
  /-- Ist voll handlungsfähig. -/
  vollHandlungsfaehig : Bool
  /-- Persönliche und fachliche Eignung einschließlich Deutschkenntnissen (Wertung, Parameter). -/
  eignung : Bool
  /-- Lebensalter beim Eintritt in den Landesdienst in vollendeten Jahren. -/
  alterBeiEintritt : Nat
  /-- Eine Bewerbung liegt vor (Abs 5). -/
  bewerbung : Bool
  /-- Die besonderen Erfordernisse der Anlage 1 sind erfüllt (Parameter). -/
  besondereErfordernisse : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 1, 4 und 5: Welche Erfordernisse fehlen? Leere Liste: alle erfüllt. -/
def fehlendeErfordernisse (b : Bewerbung) : List Mangel :=
  (if b.staatsbuerger || b.unbeschraenkterArbeitsmarktzugang then [] else [Mangel.staatsbuergerschaftOderArbeitsmarkt])
  ++ (if b.vollHandlungsfaehig then [] else [Mangel.handlungsfaehigkeit])
  ++ (if b.eignung then [] else [Mangel.eignung])
  ++ (if 18 ≤ b.alterBeiEintritt then [] else [Mangel.mindestalter])
  ++ (if b.bewerbung then [] else [Mangel.keineBewerbung])
  ++ (if b.besondereErfordernisse then [] else [Mangel.besondereErfordernisse])

/-- Ergebnis der Prüfung der Ernennungserfordernisse: alle erfüllt oder die Liste der fehlenden. -/
inductive Ernennbarkeit where
  /-- Alle Erfordernisse des § 4 sind erfüllt (die Ernennung selbst ist noch Entscheidung der Behörde). -/
  | erfuellt
  /-- Diese Erfordernisse fehlen. -/
  | fehlt (m : List Mangel)
  deriving DecidableEq, Repr

/-- Prüfung des § 4 als Ergebnistyp. -/
def ernennbarkeit (b : Bewerbung) : Ernennbarkeit :=
  match fehlendeErfordernisse b with
  | [] => .erfuellt
  | m => .fehlt m

/-- Befund: Wer beim Eintritt jünger als 18 ist, erfüllt die Ernennungserfordernisse nie (§ 4 Abs 1 Z 4), gleich wie alles andere liegt. -/
theorem unter_18_nie_ernennbar (b : Bewerbung) (h : b.alterBeiEintritt < 18) : ernennbarkeit b ≠ .erfuellt := by
  unfold ernennbarkeit
  have hm : Mangel.mindestalter ∈ fehlendeErfordernisse b := by
    unfold fehlendeErfordernisse
    have h18 : ¬ 18 ≤ b.alterBeiEintritt := by omega
    simp [h18]
  match hf : fehlendeErfordernisse b with
  | [] => rw [hf] at hm; simp at hm
  | e :: es => simp

/-- Befund: Ohne Bewerbung keine Ernennung (§ 4 Abs 5), gleich wie alles andere liegt. -/
theorem ohne_bewerbung_nie_ernennbar (b : Bewerbung) (h : b.bewerbung = false) : ernennbarkeit b ≠ .erfuellt := by
  unfold ernennbarkeit
  have hm : Mangel.keineBewerbung ∈ fehlendeErfordernisse b := by
    unfold fehlendeErfordernisse
    simp [h]
  match hf : fehlendeErfordernisse b with
  | [] => rw [hf] at hm; simp at hm
  | e :: es => simp

/-- Grenze des Mindestalters: Mit 18 Jahren beim Eintritt erfüllt, mit 17 fehlt das Alter. -/
theorem mindestalter_grenze :
    ernennbarkeit ⟨true, false, true, true, 18, true, true⟩ = .erfuellt ∧
    ernennbarkeit ⟨true, false, true, true, 17, true, true⟩ = .fehlt [.mindestalter] := by
  decide

/-- Beispiele (alle Ausgänge): Arbeitsmarktzugang ohne Staatsbürgerschaft genügt (Z 1); ohne beides, ohne Handlungsfähigkeit, ohne Eignung, ohne Bewerbung und ohne
    die besonderen Erfordernisse fehlt jeweils genau das Erfordernis. -/
example :
    ernennbarkeit ⟨false, true, true, true, 25, true, true⟩ = .erfuellt ∧
    ernennbarkeit ⟨false, false, true, true, 25, true, true⟩ = .fehlt [.staatsbuergerschaftOderArbeitsmarkt] ∧
    ernennbarkeit ⟨true, false, false, true, 25, true, true⟩ = .fehlt [.handlungsfaehigkeit] ∧
    ernennbarkeit ⟨true, false, true, false, 25, true, true⟩ = .fehlt [.eignung] ∧
    ernennbarkeit ⟨true, false, true, true, 25, false, true⟩ = .fehlt [.keineBewerbung] ∧
    ernennbarkeit ⟨true, false, true, true, 25, true, false⟩ = .fehlt [.besondereErfordernisse] := by
  decide

/-! ## Kündigung des provisorischen Dienstverhältnisses (§ 9 LDG) -/

/-- § 9 Abs 3 Satz 2: Die Probezeit entfällt, wenn der Landeslehrer unmittelbar vor Beginn des Dienstverhältnisses mindestens ein Jahr in einem vertraglichen
    Dienstverhältnis zum Land im Lehrer- oder Erzieherdienst zugebracht hat. `monate` sind die vollendeten Monate dieses Dienstverhältnisses unmittelbar davor. -/
def probezeitEntfaellt (monate : Nat) : Bool := decide (12 ≤ monate)

/-- Grenze: Mit elf Monaten gilt die Probezeit, mit zwölf nicht mehr. -/
theorem probezeit_entfaellt_grenze : probezeitEntfaellt 11 = false ∧ probezeitEntfaellt 12 = true := by decide

/-- § 9 Abs 2: Kündigungsfrist in Kalendermonaten: 1 in der Probezeit (den ersten sechs Monaten), 2 danach, 3 nach Vollendung des zweiten Dienstjahres.
    `kuendigung` ist der Tag der Zustellung (Annahme), `monate` die Monate im vertraglichen Landesdienst unmittelbar vor Dienstbeginn (Abs 3 Satz 2). Der Wortlaut
    ist der des § 10 Abs 2 BDG; die Rechnung ist die von `BDG.Ernennung.kuendigungsfristMonate`. -/
def kuendigungsfristMonate (beginn kuendigung : Datum) (monate : Nat) : Nat :=
  BDG.Ernennung.kuendigungsfristMonate beginn kuendigung (probezeitEntfaellt monate)

/-- § 9 Abs 2 letzter Satz: Das Dienstverhältnis endet mit Ablauf des Kalendermonats, der nicht vor dem Ablauf der Frist von `n` Kalendermonaten liegt
    (`BDG.Ernennung.kuendigungsende`). -/
def kuendigungsende (kuendigung : Datum) (n : Nat) : Datum := BDG.Ernennung.kuendigungsende kuendigung n

/-- Befund: Die Staffel der Kündigungsfrist an den Grenzen (Dienstbeginn 1. 9. 2026, ohne Vordienstzeit): bis 28. 2. 2027 ein Monat, ab 1. 3. 2027 zwei,
    bis 31. 8. 2028 zwei, ab 1. 9. 2028 drei; mit zwölf Monaten Vordienst entfällt die Probezeit (zwei statt eins). -/
theorem kuendigungsfrist_grenzen :
    kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2027, 2, 28⟩ 0 = 1 ∧ kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ 0 = 2 ∧
    kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2028, 8, 31⟩ 0 = 2 ∧ kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2028, 9, 1⟩ 0 = 3 ∧
    kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ 11 = 1 ∧ kuendigungsfristMonate ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ 12 = 2 := by
  decide

/-- Beispiele: Zustellung am 15. 1. 2027: bei einem Monat endet das Dienstverhältnis mit Ablauf des 28. 2. 2027, bei zwei Monaten mit Ablauf des 31. 3. 2027,
    bei drei Monaten mit Ablauf des 30. 4. 2027. -/
example :
    kuendigungsende ⟨2027, 1, 15⟩ 1 = ⟨2027, 2, 28⟩ ∧ kuendigungsende ⟨2027, 1, 15⟩ 2 = ⟨2027, 3, 31⟩ ∧
    kuendigungsende ⟨2027, 1, 15⟩ 3 = ⟨2027, 4, 30⟩ := by
  decide

/-- Befund: Die Kündigungsfrist wird nie kürzer, je später gekündigt wird (Dienstbeginn und Vordienstzeit unverändert). -/
theorem kuendigungsfrist_monoton (b k1 k2 : Datum) (m : Nat) (h : le k1 k2 = true) :
    kuendigungsfristMonate b k1 m ≤ kuendigungsfristMonate b k2 m :=
  BDG.Ernennung.kuendigungsfrist_monoton b k1 k2 (probezeitEntfaellt m) h

/-- Kündigungsgründe nach § 9 Abs 4 (die Liste ist nicht abschließend: „insbesondere“). -/
inductive Kuendigungsgrund where
  /-- Z 1: Mangel der gesundheitlichen Eignung. -/
  | gesundheit
  /-- Z 2: unbefriedigender Arbeitserfolg. -/
  | arbeitserfolg
  /-- Z 3: pflichtwidriges Verhalten (auch eine einmalige Handlung, VwGH Ra 2021/12/0037). -/
  | pflichtwidrig
  /-- Z 4: Bedarfsmangel. -/
  | bedarfsmangel
  /-- Jeder andere Grund (der Katalog ist nicht abschließend; ob er trägt, ist Wertung). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Umstände des § 9 Abs 6, derentwegen nicht gekündigt werden darf (und des Informationsverlangens nach § 5a). -/
inductive Anlass where
  /-- Z 1: Herabsetzung zur Betreuung eines Kindes (§ 46). -/
  | kinderHerabsetzung
  /-- Z 2: Pflegeteilzeit (§ 46a). -/
  | pflegeteilzeit
  /-- Z 3: zulässige Nebenbeschäftigung (§ 40). -/
  | nebenbeschaeftigung
  /-- Z 4: Frühkarenzurlaub (§ 58e). -/
  | fruehkarenz
  /-- Z 5: Pflegefreistellung (§ 59). -/
  | pflegefreistellung
  /-- Satz 2: Verlangen nach Informationen zum Dienstverhältnis (§ 5a). -/
  | informationsverlangen
  deriving DecidableEq, Repr

/-- § 9 Abs 8: Trägt der Dienstgeber die Beweislast dafür, dass die Kündigung aus anderen Gründen erfolgt ist? Nur bei Z 3 bis 5 und dem Informationsverlangen. -/
def dienstgeberTraegtBeweislast : Anlass → Bool
  | .kinderHerabsetzung => false
  | .pflegeteilzeit => false
  | .nebenbeschaeftigung => true
  | .fruehkarenz => true
  | .pflegefreistellung => true
  | .informationsverlangen => true

/-- Befund: Die Beweislastumkehr trifft nur Nebenbeschäftigung, Frühkarenz, Pflegefreistellung und das Informationsverlangen, nicht die Kinderteilzeit und die Pflegeteilzeit. -/
theorem beweislast_nur_ab_nebenbeschaeftigung :
    dienstgeberTraegtBeweislast .kinderHerabsetzung = false ∧ dienstgeberTraegtBeweislast .pflegeteilzeit = false ∧
    dienstgeberTraegtBeweislast .nebenbeschaeftigung = true ∧ dienstgeberTraegtBeweislast .fruehkarenz = true ∧
    dienstgeberTraegtBeweislast .pflegefreistellung = true ∧ dienstgeberTraegtBeweislast .informationsverlangen = true := by
  decide

/-- Ergebnis der Prüfung einer Kündigung des provisorischen Dienstverhältnisses. -/
inductive Kuendigungspruefung where
  /-- Kündigung in der Probezeit: ohne Angabe von Gründen möglich (Abs 3 Satz 1). -/
  | zulaessigInProbezeit
  /-- Kündigung nach der Probezeit mit angegebenem Grund (Abs 3 Satz 1, Abs 4). -/
  | zulaessigMitGrund (g : Kuendigungsgrund)
  /-- Nach der Probezeit ohne Angabe eines Grundes: nicht möglich. -/
  | unzulaessigGrundFehlt
  /-- Die Kündigung beruht auf einem Anlass nach Abs 6: nicht zulässig. -/
  | unzulaessigAnlass (a : Anlass)
  deriving DecidableEq, Repr

/-- § 9 Abs 3, 4 und 6: Prüfung einer Kündigung. `tragenderAnlass` ist ein Anlass nach Abs 6, auf dem die Kündigung beruht (Feststellung, bei Abs 8 mit Beweislast des
    Dienstgebers). Zuerst entscheidet Abs 6, dann die Probezeit, dann der Grund. -/
def pruefeKuendigung (inProbe : Bool) (grund : Option Kuendigungsgrund) (tragenderAnlass : Option Anlass) : Kuendigungspruefung :=
  match tragenderAnlass with
  | some a => .unzulaessigAnlass a
  | none =>
    if inProbe then .zulaessigInProbezeit
    else match grund with
      | some g => .zulaessigMitGrund g
      | none => .unzulaessigGrundFehlt

/-- Befund: Beruht die Kündigung auf einem Anlass des Abs 6, ist sie unzulässig, in der Probezeit wie danach, mit und ohne Grund. -/
theorem anlass_geht_vor (inProbe : Bool) (g : Option Kuendigungsgrund) (a : Anlass) :
    pruefeKuendigung inProbe g (some a) = .unzulaessigAnlass a := by
  simp [pruefeKuendigung]

/-- Befund: Ohne Grund ist eine Kündigung nur in der Probezeit zulässig (solange kein Anlass des Abs 6 vorliegt). -/
theorem ohne_grund_nur_in_probezeit (inProbe : Bool) :
    (pruefeKuendigung inProbe none none = .zulaessigInProbezeit ↔ inProbe = true) := by
  cases inProbe <;> simp [pruefeKuendigung]

/-- Beispiele (alle Ausgänge): In der Probezeit ohne Grund zulässig; danach nur mit Grund; Anlass geht vor. -/
example :
    pruefeKuendigung true none none = .zulaessigInProbezeit ∧
    pruefeKuendigung false (some .bedarfsmangel) none = .zulaessigMitGrund .bedarfsmangel ∧
    pruefeKuendigung false none none = .unzulaessigGrundFehlt ∧
    pruefeKuendigung true none (some .pflegefreistellung) = .unzulaessigAnlass .pflegefreistellung := by
  decide

/-- Der Weg, der bei zusammentreffenden Voraussetzungen nach VwGH 2013/12/0208 Vorrang hat. -/
inductive Weg where
  /-- Kündigung des provisorischen Dienstverhältnisses nach § 9 Abs 4 Z 1. -/
  | kuendigung
  /-- Versetzung in den Ruhestand wegen Dienstunfähigkeit nach § 12. -/
  | ruhestandsversetzung
  deriving DecidableEq, Repr

/-- Der Vorrang bei gesundheitlichen Mängeln (VwGH 2013/12/0208, Rechtssatz X03): `maengelImProvisorium` heißt, der Mangel der gesundheitlichen Eignung ist während des
    provisorischen Dienstverhältnisses eingetreten oder hervorgekommen; `dauerndDienstunfaehig` heißt, dauernde Dienstunfähigkeit nach § 12 Abs 3 liegt vor. Ist der Mangel im
    provisorischen Dienstverhältnis eingetreten oder hervorgekommen, geht § 9 vor (die Kündigung ist dann der Weg); sonst gibt es nur bei dauernder Dienstunfähigkeit die
    Ruhestandsversetzung; sonst keinen der beiden Wege (`none`). -/
def vorrang (provisorisch maengelImProvisorium dauerndDienstunfaehig : Bool) : Option Weg :=
  if provisorisch && maengelImProvisorium then some .kuendigung
  else if dauerndDienstunfaehig then some .ruhestandsversetzung
  else none

/-- Befund (VwGH 2013/12/0208): Sind beide Voraussetzungen erfüllt, hat die Kündigung nach § 9 Vorrang; fehlt das Merkmal „während des provisorischen Dienstverhältnisses eingetreten oder
    hervorgekommen“, bleibt die Ruhestandsversetzung. -/
theorem vorrang_kuendigung :
    vorrang true true true = some .kuendigung ∧ vorrang true false true = some .ruhestandsversetzung ∧
    vorrang false true true = some .ruhestandsversetzung ∧ vorrang true false false = none := by
  decide

/-! ## Definitivstellung (§ 10 LDG) und Entlassung (§ 18 LDG) -/

/-- § 10 Abs 3: Die eingerechneten Monate (Parameter: Entscheidung der Behörde, soweit sie zur Gänze als Vordienstzeiten angerechnet wurden): Z 1 ohne Höchstausmaß,
    Z 2 und Z 3 **je** bis zu 24 Monate (Lesart 1). -/
def eingerechneteMonate (z1 z2 z3 : Nat) : Nat := z1 + min z2 24 + min z3 24

/-- Lesart 2 des § 10 Abs 3: Z 2 und Z 3 **zusammen** bis zu 24 Monate. -/
def eingerechneteMonateGemeinsam (z1 z2 z3 : Nat) : Nat := z1 + min (z2 + z3) 24

/-- Befund (offene Auslegung): Die beiden Lesarten des Höchstausmaßes unterscheiden sich, wenn Z 2 und Z 3 zusammen über 24 Monate liegen: 24 plus 24 Monate zählen nach der ersten Lesart 48,
    nach der zweiten 24; bei Z 2 und Z 3 zusammen höchstens 24 Monaten stimmen beide überein. -/
theorem einrechnung_lesarten :
    eingerechneteMonate 0 24 24 = 48 ∧ eingerechneteMonateGemeinsam 0 24 24 = 24 ∧
    eingerechneteMonate 0 12 12 = eingerechneteMonateGemeinsam 0 12 12 := by
  decide

/-- Ausgang eines Disziplinarverfahrens für § 10 Abs 5 und 6. -/
inductive Ausgang where
  /-- Das Verfahren wurde eingestellt (Satz 2: die Wirkung tritt rückwirkend ein). -/
  | einstellung
  /-- Der Landeslehrer wurde freigesprochen (Satz 2: die Wirkung tritt rückwirkend ein). -/
  | freispruch
  /-- Schuldspruch ohne Strafe; `bescheid` sagt, ob mit Bescheid festgestellt wurde, dass die Wirkung rückwirkend eintritt (Satz 3, drei Voraussetzungen). -/
  | schuldspruchOhneStrafe (bescheid : Bool)
  /-- Anderer Ausgang (Strafe oder Entlassung); `vorzeitig` sagt, ob die Behörde nach Abs 6 schon während der drei Monate definitiv gestellt hat. -/
  | andere (vorzeitig : Bool)
  deriving DecidableEq, Repr

/-- Stand eines Disziplinarverfahrens am Stichtag. -/
inductive Disziplinarstand where
  /-- Kein Disziplinarverfahren. -/
  | keines
  /-- Ein Disziplinarverfahren ist anhängig. -/
  | anhaengig
  /-- Rechtskräftig abgeschlossen am angegebenen Tag mit diesem Ausgang. -/
  | abgeschlossen (am : Datum) (a : Ausgang)
  deriving DecidableEq, Repr

/-- Hemmt das Disziplinarverfahren am `stichtag` die Wirkung des § 10 Abs 1 (Abs 5 und 6)? Anhängig: ja. Abgeschlossen: bis einschließlich des Tages, der drei Monate nach der
    Rechtskraft dieselbe Zahl trägt, außer bei Einstellung, Freispruch, Schuldspruch ohne Strafe mit Bescheid und vorzeitiger Definitivstellung nach Abs 6. -/
def gehemmt (stichtag : Datum) : Disziplinarstand → Bool
  | .keines => false
  | .anhaengig => true
  | .abgeschlossen _ .einstellung => false
  | .abgeschlossen _ .freispruch => false
  | .abgeschlossen _ (.schuldspruchOhneStrafe true) => false
  | .abgeschlossen am (.schuldspruchOhneStrafe false) => le stichtag (plusMonate am 3)
  | .abgeschlossen _ (.andere true) => false
  | .abgeschlossen am (.andere false) => le stichtag (plusMonate am 3)

/-- Ergebnis der Prüfung, ob das Dienstverhältnis auf Antrag definitiv wird (§ 10 Abs 1 und 5). -/
inductive Definitivstellung where
  /-- Das Dienstverhältnis wird definitiv (der Eintritt ist mit Bescheid festzustellen). -/
  | trittEin
  /-- Es fehlt der Antrag des Landeslehrers. -/
  | keinAntrag
  /-- Die Ernennungserfordernisse sind nicht erfüllt. -/
  | erfordernisseFehlen
  /-- Es fehlen noch so viele Monate Dienstzeit im provisorischen Dienstverhältnis. -/
  | dienstzeitFehlt (monate : Nat)
  /-- Die Wirkung tritt wegen eines Disziplinarverfahrens (und der drei Monate danach) nicht ein. -/
  | gehemmtDurchDisziplinarverfahren
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 5: Wird das Dienstverhältnis am `antragstag` definitiv? Der Stichtag ist der Tag des Antrags (VwGH Ra 2021/12/0037: der Antrag wirkt nicht zurück).
    `dienstMonate` sind die vollendeten Monate im provisorischen Dienstverhältnis, `eingerechnete` die nach Abs 3 eingerechneten Monate (`LDG.Ernennung.eingerechneteMonate`). Verlangt sind 72 Monate. -/
def definitivstellung (antrag erfordernisseErfuellt : Bool) (dienstMonate eingerechnete : Nat) (antragstag : Datum) (d : Disziplinarstand) : Definitivstellung :=
  if !antrag then .keinAntrag
  else if !erfordernisseErfuellt then .erfordernisseFehlen
  else if dienstMonate + eingerechnete < 72 then .dienstzeitFehlt (72 - (dienstMonate + eingerechnete))
  else if gehemmt antragstag d then .gehemmtDurchDisziplinarverfahren
  else .trittEin

/-- § 10 Abs 2 (mit Abs 3 Satz 2): Die Definitivstellung wird durch eine Beeinträchtigung der persönlichen Eignung nicht gehindert, wenn sie auf einem Dienstunfall beruht, den der Landeslehrer
    nach einer Dauer des provisorischen Dienstverhältnisses von vier Jahren (48 Monaten, einschließlich der eingerechneten Zeiten) erlitten hat. Liefert den Wert für das Erfordernis der Eignung. -/
def eignungFuerDefinitivstellung (eignung : Bool) (beeintraechtigungDurchDienstunfall : Bool) (dienstMonateBeiUnfall eingerechnete : Nat) : Bool :=
  eignung || (beeintraechtigungDurchDienstunfall && decide (48 ≤ dienstMonateBeiUnfall + eingerechnete))

/-- Grenze der vier Jahre: Bei 48 Monaten schadet die Beeinträchtigung durch einen Dienstunfall nicht, bei 47 schon. -/
theorem dienstunfall_grenze :
    eignungFuerDefinitivstellung false true 48 0 = true ∧ eignungFuerDefinitivstellung false true 47 0 = false ∧
    eignungFuerDefinitivstellung false true 24 24 = true ∧ eignungFuerDefinitivstellung false false 60 0 = false := by
  decide

/-- Befund: Ohne Antrag wird das Dienstverhältnis nie definitiv. -/
theorem definitiv_ohne_antrag_nie (e : Bool) (m n : Nat) (s : Datum) (d : Disziplinarstand) :
    definitivstellung false e m n s d = .keinAntrag := by
  simp [definitivstellung]

/-- Grenze der Dienstzeit: 72 Monate einschließlich der eingerechneten genügen, 71 nicht (dann fehlt ein Monat). -/
theorem dienstzeit_grenze :
    definitivstellung true true 48 24 ⟨2027, 1, 1⟩ .keines = .trittEin ∧
    definitivstellung true true 48 23 ⟨2027, 1, 1⟩ .keines = .dienstzeitFehlt 1 ∧
    definitivstellung true true 72 0 ⟨2027, 1, 1⟩ .keines = .trittEin ∧
    definitivstellung true true 71 0 ⟨2027, 1, 1⟩ .keines = .dienstzeitFehlt 1 := by
  decide

/-- Befund: Ein anhängiges Disziplinarverfahren hemmt die Wirkung, auch wenn alles andere vorliegt. -/
theorem anhaengiges_verfahren_hemmt (m n : Nat) (s : Datum) (h : 72 ≤ m + n) :
    definitivstellung true true m n s .anhaengig = .gehemmtDurchDisziplinarverfahren := by
  have h' : ¬ (m + n < 72) := by omega
  simp [definitivstellung, h', gehemmt]

/-- Grenze der drei Monate: Bei Rechtskraft am 1. 1. 2027 (Strafe, keine vorzeitige Definitivstellung) hemmt das Verfahren bis einschließlich 1. 4. 2027, am 2. 4. 2027 tritt die
    Wirkung ein. Bei Einstellung und bei Schuldspruch ohne Strafe mit Bescheid tritt sie ohne Wartefrist ein, bei Schuldspruch ohne Strafe ohne Bescheid nicht. -/
theorem hemmung_grenze :
    definitivstellung true true 80 0 ⟨2027, 4, 1⟩ (.abgeschlossen ⟨2027, 1, 1⟩ (.andere false)) = .gehemmtDurchDisziplinarverfahren ∧
    definitivstellung true true 80 0 ⟨2027, 4, 2⟩ (.abgeschlossen ⟨2027, 1, 1⟩ (.andere false)) = .trittEin ∧
    definitivstellung true true 80 0 ⟨2027, 1, 2⟩ (.abgeschlossen ⟨2027, 1, 1⟩ .einstellung) = .trittEin ∧
    definitivstellung true true 80 0 ⟨2027, 1, 2⟩ (.abgeschlossen ⟨2027, 1, 1⟩ (.schuldspruchOhneStrafe true)) = .trittEin ∧
    definitivstellung true true 80 0 ⟨2027, 1, 2⟩ (.abgeschlossen ⟨2027, 1, 1⟩ (.schuldspruchOhneStrafe false)) = .gehemmtDurchDisziplinarverfahren ∧
    definitivstellung true true 80 0 ⟨2027, 1, 2⟩ (.abgeschlossen ⟨2027, 1, 1⟩ (.andere true)) = .trittEin := by
  decide

/-- Beispiele (alle Ausgänge): kein Antrag, Erfordernisse fehlen, Dienstzeit fehlt, anhängiges Verfahren, Eintritt. -/
example :
    definitivstellung false true 80 0 ⟨2027, 1, 1⟩ .keines = .keinAntrag ∧
    definitivstellung true false 80 0 ⟨2027, 1, 1⟩ .keines = .erfordernisseFehlen ∧
    definitivstellung true true 60 0 ⟨2027, 1, 1⟩ .keines = .dienstzeitFehlt 12 ∧
    definitivstellung true true 80 0 ⟨2027, 1, 1⟩ .anhaengig = .gehemmtDurchDisziplinarverfahren ∧
    definitivstellung true true 80 0 ⟨2027, 1, 1⟩ .keines = .trittEin := by
  decide

/-- § 18: Wird der Landeslehrer wegen mangelnden Arbeitserfolges entlassen? `feststellungen` sind die Feststellungen in zeitlicher Reihenfolge (`true`: den zu erwartenden Arbeitserfolg
    aufgewiesen, `false`: nicht aufgewiesen). Entlassen ist, über wen zweimal aufeinanderfolgend `false` festgestellt wurde. -/
def entlassenWegenArbeitserfolg : List Bool → Bool
  | a :: b :: rest => (!a && !b) || entlassenWegenArbeitserfolg (b :: rest)
  | _ => false

/-- Befund: Eine einzelne negative Feststellung genügt nicht, zwei durch eine positive getrennte ebenso nicht; zwei aufeinanderfolgende negative (an beliebiger Stelle) genügen. -/
theorem entlassung_zweimal_hintereinander :
    entlassenWegenArbeitserfolg [false] = false ∧ entlassenWegenArbeitserfolg [false, true, false] = false ∧
    entlassenWegenArbeitserfolg [false, false] = true ∧ entlassenWegenArbeitserfolg [true, false, false] = true ∧
    entlassenWegenArbeitserfolg [true, true, false, false, true] = true ∧ entlassenWegenArbeitserfolg [] = false := by
  decide

end AustrianLawLean.LDG.Ernennung
