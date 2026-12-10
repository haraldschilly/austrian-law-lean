import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrlG.Anspruch

/-!
# Landarbeitsgesetz 2021: Urlaub, Ausmaß, Verbrauch, Verjährung und Kostvergütung (§§ 98 bis 103 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG), CC BY 4.0. § 98 (`NOR40232717`), § 99 (`NOR40232718`),
§ 100 (`NOR40232719`), § 101 (`NOR40232720`), § 102 (`NOR40232721`), § 103 (`NOR40232722`). Alle sechs lauten in der Fassung vom
1. Jänner 2027 gleich; eine kundgemachte künftige Fassung gibt es nicht. Das LAG ist kein Grundsatzgesetz, es gibt keine
Landes-Ausführungsgesetze zu modellieren (Begründung im Dateikopf von `LAG.Arbeitszeit`). Die Ersatzleistung bei Beendigung (§ 105) steht in
`LAG.Urlaubsersatz`.

Zitate:
* **§ 98 Abs 1 LAG:** „Der Arbeitnehmerin bzw. dem Arbeitnehmer gebührt für jedes Arbeitsjahr ein ununterbrochener bezahlter Urlaub. Das
  Urlaubsausmaß beträgt bei einer Dienstzeit von weniger als 25 Jahren 30 Werktage und erhöht sich nach Vollendung des 25. Jahres auf 36
  Werktage.“
* **§ 98 Abs 2 LAG:** „Der Anspruch auf Urlaub entsteht in den ersten sechs Monaten des ersten Arbeitsjahres im Verhältnis zu der im
  Arbeitsjahr zurückgelegten Dienstzeit, nach sechs Monaten in voller Höhe. Ab dem zweiten Arbeitsjahr entsteht der gesamte Urlaubsanspruch
  mit Beginn des Arbeitsjahres. Der Urlaubsanspruch wird durch Zeiten, in denen kein Anspruch auf Entgelt besteht, nicht verkürzt, sofern
  nicht gesetzlich ausdrücklich anderes bestimmt wird.“
* **§ 99 Abs 1 LAG:** „Für die Bemessung des Urlaubsausmaßes sind Dienstzeiten bei derselben Arbeitgeberin bzw. beim selben Arbeitgeber,
  die keine längeren Unterbrechungen als jeweils drei Monate aufweisen, zusammenzurechnen. Diese Zusammenrechnung unterbleibt jedoch, wenn
  die Unterbrechung durch eine Arbeitnehmerkündigung, durch einen vorzeitigen Austritt ohne wichtigen Grund oder eine von der
  Arbeitnehmerin bzw. vom Arbeitnehmer verschuldete Entlassung eingetreten ist.“
* **§ 99 Abs 3 LAG:** „Zeiten nach Abs. 2 Z 1, 5 und 6 sind insgesamt nur bis zum Höchstausmaß von fünf Jahren anzurechnen. Zeiten nach Z 2
  sind darüber hinaus bis zu einem Höchstausmaß von weiteren zwei Jahren anzurechnen.“
* **§ 100 Abs 2 LAG:** „Die Arbeitnehmerin bzw. der Arbeitnehmer kann den Zeitpunkt des Antritts eines Tages des zustehenden Urlaubs einmal
  pro Urlaubsjahr einseitig bestimmen. Die Arbeitnehmerin bzw. der Arbeitnehmer hat den Zeitpunkt spätestens drei Monate im Vorhinein
  schriftlich bekannt zu geben.“
* **§ 100 Abs 3 LAG:** „Es steht der Arbeitnehmerin bzw. dem Arbeitnehmer frei, auf Ersuchen der Arbeitgeberin bzw. des Arbeitgebers den
  bekannt gegebenen Urlaubstag nicht anzutreten. In diesem Fall hat die Arbeitnehmerin bzw. der Arbeitnehmer weiterhin Anspruch auf diesen
  Urlaubstag. Weiters hat sie bzw. er für den bekannt gegebenen Tag außer dem Urlaubsentgelt Anspruch auf das für die geleistete Arbeit
  gebührende Entgelt, insgesamt daher das doppelte Entgelt, womit das Recht gemäß Abs. 2 erster Satz konsumiert ist.“
* **§ 100 Abs 5 LAG:** „Der Urlaub kann in zwei Teilen verbraucht werden, doch muss ein Teil mindestens sechs Werktage betragen.“
* **§ 100 Abs 7 LAG:** „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist.
  Diese Frist verlängert sich bei Inanspruchnahme einer Karenz gemäß den §§ 35 bis 39 um den Zeitraum der Karenz.“
* **§ 101 Abs 1 LAG:** „Erkrankt oder verunglückt eine Arbeitnehmerin bzw. ein Arbeitnehmer während des Urlaubes, ohne dies vorsätzlich oder
  grob fahrlässig herbeigeführt zu haben, so werden auf Werktage fallende Tage der Erkrankung, an denen die Arbeitnehmerin bzw. der
  Arbeitnehmer durch die Erkrankung arbeitsunfähig war, auf das Urlaubsausmaß nicht angerechnet, wenn die Erkrankung länger als drei
  Kalendertage gedauert hat.“
* **§ 102 Abs 3 LAG:** „In allen anderen Fällen ist für die Urlaubsdauer das regelmäßige Entgelt zu zahlen. Regelmäßiges Entgelt ist jenes
  Entgelt, das der Arbeitnehmerin bzw. dem Arbeitnehmer gebührt hätte, wenn der Urlaub nicht angetreten worden wäre.“
* **§ 102 Abs 5 LAG:** „Ist Kost vereinbart und nimmt sie die Arbeitnehmerin bzw. der Arbeitnehmer während des Urlaubes nicht in Anspruch, so
  gebührt ihr bzw. ihm an ihrer Stelle für jeden Urlaubstag einschließlich der in den Urlaub fallenden Sonn- und Feiertage eine Vergütung in
  der Höhe des Eineinhalbfachen der für Zwecke der Sozialversicherung festgesetzten Bewertungssätze.“
* **§ 102 Abs 7 LAG:** „Das Urlaubsentgelt ist bei Antritt des Urlaubes für die ganze Urlaubsdauer im Voraus zu zahlen.“
* **§ 103 LAG:** „Vereinbarungen zwischen Arbeitgeberin bzw. Arbeitgeber und Arbeitnehmerin bzw. Arbeitnehmer, die für den Nichtverbrauch des
  Urlaubes Geld oder sonstige vermögenswerte Leistungen der Arbeitgeberin bzw. des Arbeitgebers vorsehen, sind rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG" --gericht Justiz --text` (20 Treffer) und `"LAG 2021 §98"`, `"LAG 2021 §105"` (je 0 Treffer). Keine Entscheidung zu den §§ 98 ff LAG 2021. Der OGH
hat 1982 zu „LAG §65b“ und „§68“ des damals geltenden (früheren) Landarbeitsgesetzes entschieden (RS0063938, `ECLI:AT:OGH0002:1982:RS0063938`): „Auch das neue UrlG bindet die Übertragung von
Ansprüchen auf Urlaub oder Resturlaub an keine besonderen Voraussetzungen, also auch nicht an eine Geltendmachung des Urlaubsanspruches durch den
Arbeitnehmer.“ Das betrifft das UrlG und Vorgängerbestimmungen vor dem LAG 1984 (die Paragrafen sind weder die §§ 98 ff LAG 2021 noch die Bestimmungen des LAG 1984 gleicher Nummer); eine Übertragung auf § 100 Abs 7 LAG 2021 wäre
eine Analogie und ist nicht modelliert. Das Modul `AngG.Arbeitsvertrag` führt die Spannung des unionsrechtlich gesicherten Urlaubs (OGH RS0134421) für
§ 4 Abs 5 UrlG; ob sie für § 100 Abs 7 LAG gilt, ist offen (Issue #178, teilweise): Eine Entscheidung zu § 100 Abs 7 LAG oder zu einer anderen
Landarbeits-Urlaubsverjährung gibt es im RIS nicht (am 9. 12. 2026 gesucht: Norm „LAG“ 20 Treffer, nur alte Paragraphen; „LAG 2021“ 0 Treffer; Volltext
zu Landarbeitsgesetz, Urlaub, Hinweispflicht, Verjährung ohne Entscheidung zum LAG). Die Begründung der Entscheidung OGH 8 ObA 23/23z, 27. 6. 2023
(`JJT_20230627_OGH0002_008OBA00023_23Z0000_000`) stützt sich aber nicht auf das UrlG, sondern auf das Unionsrecht: „Nach Art 31 Abs 2 GRC hat jeder
Arbeitnehmer das Recht auf bezahlten Jahresurlaub. Nach Art 7 Abs 1 der Arbeitszeit-Richtlinie 2003/88/EG gebührt dem Arbeitnehmer ein bezahlter
Mindestjahresurlaub von vier Wochen.“ (Rz 10) und: „Aufgrund dieser Entscheidung des EuGH steht nunmehr fest, dass der unionsrechtlich gesicherte
Urlaubsanspruch nicht verjähren kann, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht gegenüber dem Arbeitnehmer nicht nachgekommen ist.“
(Rz 13, nach EuGH C-120/21). Beide Vorgaben unterscheiden nach ihrem Wortlaut nicht nach Branchen; eine Übertragung auf die vier Wochen
Mindesturlaub im LAG liegt daher nahe, ist aber eine **Analogie** (eigene Überlegung, keine Entscheidung zum LAG) und nicht modelliert; das Modell rechnet die
Frist nach dem Wortlaut (`verjaehrt`) und gibt nicht an, ob die Verjährung bei fehlendem Hinweis eintritt. Wie § 4 Abs 5 UrlG kennt der
Wortlaut von § 100 Abs 7 LAG keine Hinweis-Ausnahme (Satz 1 ist wortgleich; Satz 2 verweist auf die Karenz nach den §§ 35 bis 39 LAG).

## Befunde

* **Wie im UrlG: 30 Werktage, 36 ab 25 Jahren (`ausmass_grenzen`):** Das Ausmaß springt bei 300 Monaten Dienstzeit; Vordienstzeiten zählen mit, mit
  denselben Höchstgrenzen (`anrechnung_hoechstens_84`, Lesart des Moduls `UrlG.Anspruch`; das LAG nennt zusätzlich die „Beschäftigung als Arbeitskraft
  nach § 2 Abs 3“ in Z 1, sie ist im Modell ein Eintrag der Zeiten nach Z 1).
* **Ein einziger Urlaubstag darf einseitig bestimmt werden (`einseitiger_tag_grenzen`):** nur einmal pro Urlaubsjahr, schriftlich, und die Bekanntgabe muss
  drei Monate vorher erfolgen. Wer am 1. 3. für den 1. 6. bekannt gibt, ist rechtzeitig, am 2. 3. nicht mehr (Lesart zu „spätestens drei Monate im
  Vorhinein“, siehe Annahmen). Verzichtet die Arbeitnehmerin auf Ersuchen der Arbeitgeberin, ist der Tag doppelt zu bezahlen (`verzicht_doppelt`).
* **Verjährung nach zwei Jahren (`verjaehrung_grenzen`):** Für ein Urlaubsjahr, das am 31. 12. 2026 endet, läuft die Frist bis 31. 12. 2028 einschließlich; am
  1. 1. 2029 ist der Anspruch verjährt; eine Karenz verlängert die Frist um ihre Dauer (Lesart: Tag gleicher Benennung, Annahme 3).
* **Der Ablöseverbot-Satz sagt nur „unwirksam“ (`abloese_unwirksam`):** § 103 macht Vereinbarungen unwirksam, die Geld für den Nichtverbrauch vorsehen; für
  andere Vereinbarungen sagt er nichts.
* **Krankheit im Urlaub (`krankheit_grenze`):** drei Kalendertage unschädlich, ab dem vierten werden die Werktage der Erkrankung nicht angerechnet (Wortlaut
  gleich § 5 Abs 1 UrlG; Modell von `UrlG.Anspruch` verwendet).

## Annahmen und Lesarten

1. Zeiten sind ganze Monate (Dienstzeit) bzw. Kalendertage (Fristen); das Ausmaß richtet sich nach den Dienstmonaten zu Beginn des Arbeitsjahres.
2. **„Spätestens drei Monate im Vorhinein“ (§ 100 Abs 2 Satz 2):** gelesen als mindestens drei Monate vor dem Urlaubstag, mit der Monatsrechnung des
   Tages gleicher Benennung (Bekanntgabe am 1. 3. für den 1. 6. genügt). Wörtlich „spätestens“ könnte auch „frühestens“ gemeint sein; Rechtsprechung dazu gibt es im
   RIS nicht (Issue-Kandidat).
3. **Verjährung:** „Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres“: die Frist endet mit Ablauf des Tages, der durch seine Benennung dem Ende des
   Urlaubsjahres zwei Jahre später entspricht (Klemmregel am Monatsende, `Datum.plusMonate`); eine Karenz verlängert sie um ihre Dauer in ganzen Monaten
   (Lesart; das LAG ordnet keine Fristberechnung an, die Lesart folgt dem Grundsatz des § 902 Abs 2 ABGB).
4. Die Kostvergütung (§ 102 Abs 5) rechnet mit dem Bewertungssatz je Tag als Parameter; die Sätze der Sozialversicherung sind nicht gelesen. Das
   Eineinhalbfache wird in Cent abgerundet (höchstens ein halber Cent).
5. Die Durchschnittsbildung der 13 Wochen (§ 102 Abs 4) und die abweichenden Regelungen durch Kollektivvertrag (Abs 6) sind nicht modelliert.

## Nicht modelliert

* Umstellung auf das Kalenderjahr durch Kollektivvertrag oder Betriebsvereinbarung (§ 98 Abs 4), zusätzlicher Urlaub für begünstigte Behinderte (§ 98 Abs 5 Satz 1) und die Aufrechterhaltung von Ansprüchen, die „nach den Ausführungsgesetzen zum Landarbeitsgesetz 1984 […] bis zum Ablauf des 31. Dezember 2019 gegolten haben“ (Satz 2: `ausmass` ist nur das gesetzliche Ausmaß, ein höherer Anspruch nach altem Landesrecht kann daneben bestehen), der
  Antritt nach Vereinbarung und Rücksichtnahme (§ 100 Abs 1), der Selbstantritt mit Betriebsrat (§ 100 Abs 6, im Modul `UrlG.Anspruch` für § 4 Abs 4 UrlG), das
  Verbot der Urlaubsvereinbarung bei bekannter Verhinderung (§ 100 Abs 4), Teilzeit, der Mindesturlaub nach der Richtlinie 2003/88/EG, Aufzeichnungen (§ 104).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LAG.Urlaub

open AustrianLawLean.Grundlagen

/-- § 98 Abs 1 LAG: Urlaubsausmaß in Werktagen bei `monate` Dienstmonaten: 30 Werktage bei weniger als 25 Jahren (300 Monaten), nach
    Vollendung des 25. Jahres 36. -/
def ausmass (monate : Nat) : Nat := if 300 ≤ monate then 36 else 30

/-- Befund (§ 98 Abs 1, beidseitig): 299 Monate (24 Jahre und 11 Monate) 30 Werktage, 300 Monate 36 Werktage. -/
theorem ausmass_grenzen : ausmass 299 = 30 ∧ ausmass 300 = 36 ∧ ausmass 0 = 30 := by decide

/-- Befund (§ 98 Abs 1): Das Ausmaß ist immer 30 oder 36 Werktage. -/
theorem ausmass_nur_30_oder_36 (m : Nat) : ausmass m = 30 ∨ ausmass m = 36 := by
  unfold ausmass; split <;> simp

/-- Befund (§ 98 Abs 1): Mehr Dienstzeit gibt nie weniger Urlaub. -/
theorem ausmass_monoton (a b : Nat) (h : a ≤ b) : ausmass a ≤ ausmass b := by
  unfold ausmass; split <;> split <;> omega

/-- Befund (Vergleich mit § 2 Abs 1 UrlG): Das Ausmaß ist dasselbe wie im UrlG-Modell (`UrlG.Anspruch.ausmass`) für jede Dienstzeit. -/
theorem ausmass_wie_urlg (m : Nat) : ausmass m = UrlG.Anspruch.ausmass m := by
  unfold ausmass UrlG.Anspruch.ausmass AngG.Arbeitsvertrag.jahresurlaubWerktage
  have : 25 ≤ m / 12 ↔ 300 ≤ m := by omega
  by_cases h : 300 ≤ m <;> simp [h, this]

/-- § 99 Abs 1 LAG: Dienstzeiten bei derselben Arbeitgeberin bzw. demselben Arbeitgeber werden für das Urlaubsausmaß zusammengerechnet, wenn
    die Unterbrechung höchstens drei Monate dauerte und nicht von der Arbeitnehmerin bzw. dem Arbeitnehmer verursacht wurde (Kündigung,
    Austritt ohne wichtigen Grund, verschuldete Entlassung). -/
def zusammenrechnung (unterbrechungMonate : Nat) (vomArbeitnehmerVerursacht : Bool) : Bool :=
  decide (unterbrechungMonate ≤ 3) && !vomArbeitnehmerVerursacht

/-- Befund (§ 99 Abs 1, beidseitig): Drei Monate Unterbrechung werden noch zusammengerechnet, vier nicht mehr, und auch drei nicht, wenn die
    Arbeitnehmerin bzw. der Arbeitnehmer gekündigt hat. -/
theorem zusammenrechnung_grenze :
    zusammenrechnung 3 false = true ∧ zusammenrechnung 4 false = false ∧ zusammenrechnung 3 true = false := by decide

/-- Dienstzeit für das Ausmaß in Monaten: Dienstzeit bei der Arbeitgeberin bzw. dem Arbeitgeber (schon zusammengerechnet) plus angerechnete
    Zeiten nach § 99 Abs 2 und 3 (Lesart von `UrlG.Anspruch.Anrechnung.monate`, wortgleiche Regel). -/
def dienstzeitMonate (beimArbeitgeber : Nat) (a : UrlG.Anspruch.Anrechnung) : Nat := beimArbeitgeber + a.monate

/-- Befund (§ 99 Abs 3, Lesart): Ohne Hochschulstudium und Haftzeit werden höchstens 84 Monate (sieben Jahre) angerechnet; Anwendung des Satzes
    von `UrlG.Anspruch.anrechnung_hoechstens_84_ohne_hochschule`. Beispiel: 18 Jahre im Betrieb, 5 Jahre Selbständigkeit, 4 Jahre Oberstufe
    ergeben 300 Monate, also 36 Werktage; mit 17 Jahren im Betrieb 30. -/
theorem anrechnung_hoechstens_84 (a : UrlG.Anspruch.Anrechnung) (h3 : a.hochschule = 0) (h4 : a.haft = 0) : a.monate ≤ 84 :=
  UrlG.Anspruch.anrechnung_hoechstens_84_ohne_hochschule a h3 h4

/-- Beispiel zu § 99: Vordienstzeiten ziehen die Schwelle von 25 Jahren vor (216 Monate im Betrieb, 60 Monate selbständig, 48 Monate Oberstufe:
    60 + 24 angerechnet, zusammen 300 Monate). -/
theorem vordienstzeiten_vorziehen_die_schwelle :
    ausmass (dienstzeitMonate 216 { selbstaendig := [60], schule := 48 }) = 36 ∧
    ausmass (dienstzeitMonate 216 {}) = 30 ∧ ausmass (dienstzeitMonate 204 { selbstaendig := [60], schule := 48 }) = 30 := by
  decide

/-- § 98 Abs 2 LAG: Anspruch im ersten Arbeitsjahr als Bruch (Zähler, Nenner) in Werktagen: in den ersten sechs Monaten im Verhältnis der
    zurückgelegten Dienstzeit (`tage` von `jahrestage`), nach sechs Monaten in voller Höhe (`sechsMonateErreicht`). -/
def anspruchErstesJahr (ausmassWerktage tage jahrestage : Nat) (sechsMonateErreicht : Bool) : Nat × Nat :=
  if sechsMonateErreicht then (ausmassWerktage * jahrestage, jahrestage) else (ausmassWerktage * tage, jahrestage)

/-- Beispiel (§ 98 Abs 2): Nach drei Monaten (91 von 365 Tagen) ein Viertel von 30 Werktagen (Bruch 2730/365), nach sechs Monaten voll
    (30 · 365/365). -/
example : anspruchErstesJahr 30 91 365 false = (30 * 91, 365) ∧ anspruchErstesJahr 30 200 365 true = (30 * 365, 365) := by decide

/-- § 100 Abs 5 LAG: Der Urlaub kann in zwei Teilen verbraucht werden, ein Teil mindestens sechs Werktage; `teile` sind die Teile in Werktagen. -/
def teilungZulaessig (teile : List Nat) : Bool :=
  decide (teile.length ≤ 2) && (decide (teile.length < 2) || teile.any (fun t => decide (6 ≤ t)))

/-- Befund (§ 100 Abs 5, beidseitig): 6 + 24 zulässig, 5 + 5 und 5 + 25 nicht (ein Teil muss mindestens sechs Werktage haben; 5 + 25 hat 25), drei Teile nie. -/
theorem teilung_grenzen :
    teilungZulaessig [30] = true ∧ teilungZulaessig [6, 24] = true ∧ teilungZulaessig [3, 27] = true ∧
    teilungZulaessig [5, 5] = false ∧ teilungZulaessig [10, 10, 10] = false := by decide

/-- Befund (§ 100 Abs 5): Drei oder mehr Teile sind nie zulässig; die Teilung ist wie im UrlG-Modell (`UrlG.Anspruch.teilungZulaessig`). -/
theorem teilung_wie_urlg (teile : List Nat) : teilungZulaessig teile = UrlG.Anspruch.teilungZulaessig teile := rfl

/-- § 100 Abs 2 LAG: Kann die Arbeitnehmerin bzw. der Arbeitnehmer einen Urlaubstag einseitig bestimmen? Nur einmal pro Urlaubsjahr
    (`schonGenutzt`), schriftlich, und die Bekanntgabe am `bekanntgabe` muss mindestens drei Monate vor dem Urlaubstag `tag` liegen (Lesart,
    Annahme 2: `plusMonate bekanntgabe 3 ≤ tag`). -/
def einseitigerTagMoeglich (schonGenutzt schriftlich : Bool) (bekanntgabe tag : Datum) : Bool :=
  !schonGenutzt && schriftlich && Datum.le (bekanntgabe.plusMonate 3) tag

/-- Befund (§ 100 Abs 2, beidseitig): Bekanntgabe am 1. 3. 2027 für den 1. 6. 2027 genügt (genau drei Monate), am 2. 3. 2027 nicht mehr; nicht
    schriftlich oder schon genutzt geht nicht. -/
theorem einseitiger_tag_grenzen :
    einseitigerTagMoeglich false true ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = true ∧
    einseitigerTagMoeglich false true ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ = false ∧
    einseitigerTagMoeglich false false ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = false ∧
    einseitigerTagMoeglich true true ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = false := by decide

/-- § 100 Abs 3 LAG: Entgelt in Cent für einen bekannt gegebenen Urlaubstag, den die Arbeitnehmerin bzw. der Arbeitnehmer auf Ersuchen der
    Arbeitgeberin bzw. des Arbeitgebers nicht antritt: Urlaubsentgelt plus das für die geleistete Arbeit gebührende Entgelt („insgesamt daher das
    doppelte Entgelt“). Der Anspruch auf den Urlaubstag selbst bleibt. -/
def entgeltBeiVerzichtCent (urlaubsentgeltCent arbeitsentgeltCent : Nat) : Nat := urlaubsentgeltCent + arbeitsentgeltCent

/-- Befund (§ 100 Abs 3): Bei gleichem Tagesentgelt (9 600 Cent) ergibt der Verzicht das Doppelte. -/
theorem verzicht_doppelt : entgeltBeiVerzichtCent 9600 9600 = 19200 ∧ entgeltBeiVerzichtCent 9600 9600 = 2 * 9600 := by decide

/-- § 100 Abs 7 LAG: Ist der Urlaubsanspruch am `stichtag` verjährt? Die Frist läuft zwei Jahre ab dem Ende des Urlaubsjahres `ende`, verlängert um die
    Monate einer Karenz nach den §§ 35 bis 39 (`karenzMonate`); sie endet mit Ablauf des Tages gleicher Benennung (Lesart, Annahme 3). Verjährt ist er
    am Tag nach dem Ende der Frist. -/
def verjaehrt (ende stichtag : Datum) (karenzMonate : Nat) : Bool := Datum.lt (ende.plusMonate (24 + karenzMonate)) stichtag

/-- Befund (§ 100 Abs 7, beidseitig): Ende des Urlaubsjahres 31. 12. 2026: Am 31. 12. 2028 noch nicht verjährt, am 1. 1. 2029 verjährt; mit zwölf Monaten
    Karenz am 31. 12. 2029 noch nicht, am 1. 1. 2030 verjährt; im Schaltjahr: Ende 29. 2. 2024, Frist bis 28. 2. 2026 (Klemmregel). -/
theorem verjaehrung_grenzen :
    verjaehrt ⟨2026, 12, 31⟩ ⟨2028, 12, 31⟩ 0 = false ∧ verjaehrt ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 0 = true ∧
    verjaehrt ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ 12 = false ∧ verjaehrt ⟨2026, 12, 31⟩ ⟨2030, 1, 1⟩ 12 = true ∧
    verjaehrt ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ 0 = false ∧ verjaehrt ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ 0 = true := by decide

/-- Befund (§ 100 Abs 7): Eine Karenz verlängert die Frist, kürzt sie nie: am Tag nach Ablauf der Zweijahresfrist ist der Anspruch ohne Karenz verjährt,
    mit sechs Monaten Karenz nicht (Beispiel 31. 12. 2026; die allgemeine Monotonie von `Datum.plusMonate` ist nicht bewiesen). -/
theorem karenz_verlaengert :
    verjaehrt ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 0 = true ∧ verjaehrt ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 6 = false := by decide

/-- § 101 Abs 1 LAG: Von `urlaubWerktage` Urlaub gelten nach einer Erkrankung während des Urlaubs so viele als verbraucht; die Krankheitswerktage
    werden nicht angerechnet, wenn die Erkrankung länger als drei Kalendertage dauerte und die Voraussetzungen der Absätze 1 bis 3 vorliegen. Der Wortlaut
    ist gleich § 5 UrlG; verwendet wird `UrlG.Anspruch.urlaubstageAngerechnet`. -/
def urlaubstageAngerechnet (urlaubWerktage krankheitWerktage krankheitsKalendertage : Nat)
    (vorsatzOderGrobeFahrlaessigkeit erwerbstaetigkeit meldeUndNachweisErfuellt : Bool) : Nat :=
  UrlG.Anspruch.urlaubstageAngerechnet urlaubWerktage krankheitWerktage krankheitsKalendertage
    vorsatzOderGrobeFahrlaessigkeit erwerbstaetigkeit meldeUndNachweisErfuellt

/-- Befund (§ 101 Abs 1, beidseitig): Bei drei Kalendertagen Krankheit bleiben alle zwölf Urlaubstage verbraucht, bei vier (mit vier Werktagen) werden
    vier nicht angerechnet; ohne Meldung und Nachweis bleibt es bei zwölf (Delegation an `UrlG.Anspruch`, kein eigener Beweis der Regel). -/
theorem krankheit_grenze :
    urlaubstageAngerechnet 12 3 3 false false true = 12 ∧ urlaubstageAngerechnet 12 4 4 false false true = 8 ∧
    urlaubstageAngerechnet 12 4 4 false false false = 12 := by decide

/-- § 102 Abs 5 LAG: Vergütung in Cent für nicht in Anspruch genommene Kost: für jeden Urlaubstag einschließlich der Sonn- und Feiertage im Urlaub
    (`kalendertage`) das Eineinhalbfache des Bewertungssatzes der Sozialversicherung je Tag (`bewertungssatzCent`, Parameter), abgerundet. -/
def kostVerguetungCent (bewertungssatzCent kalendertage : Nat) : Nat := bewertungssatzCent * kalendertage * 3 / 2

/-- Befund (§ 102 Abs 5, Rechenbeispiel mit exaktem Ergebnis): Bei einem angenommenen Bewertungssatz von 400 Cent und 14 Kalendertagen im Urlaub
    (zwei Wochen einschließlich Sonntage) sind es 8 400 Cent; ein einzelner Tag zu 401 Cent ergibt 601 (abgerundet von 601,5). -/
theorem kost_beispiele : kostVerguetungCent 400 14 = 8400 ∧ kostVerguetungCent 401 1 = 601 := by decide

/-- Befund (§ 102 Abs 5): Die Kostvergütung ist immer mindestens der einfache Bewertungssatz je Tag (nie weniger als das Einfache). -/
theorem kost_mindestens_einfach (satz tage : Nat) : satz * tage ≤ kostVerguetungCent satz tage := by
  unfold kostVerguetungCent
  omega

/-- § 103 LAG: Wirkung einer Vereinbarung über den Nichtverbrauch des Urlaubs. -/
inductive Wirkung where
  /-- Die Vereinbarung sieht für den Nichtverbrauch Geld oder sonstige vermögenswerte Leistungen vor: rechtsunwirksam. -/
  | rechtsunwirksam
  /-- Die Vereinbarung sieht das nicht vor; § 103 sagt über sie nichts (andere Bestimmungen können sie unwirksam machen). -/
  | nichtVonParagraph103Erfasst
  deriving DecidableEq, Repr

/-- § 103 LAG: Ablöseverbot. -/
def abloeseWirkung (sieht_leistung_fuer_nichtverbrauch_vor : Bool) : Wirkung :=
  if sieht_leistung_fuer_nichtverbrauch_vor then .rechtsunwirksam else .nichtVonParagraph103Erfasst

/-- Befund (§ 103, beide Ausgänge): Eine Ablöse ist unwirksam, eine Vereinbarung ohne Ablöse nicht von § 103 erfasst (und nicht „wirksam“). -/
theorem abloese_unwirksam :
    abloeseWirkung true = Wirkung.rechtsunwirksam ∧ abloeseWirkung false = Wirkung.nichtVonParagraph103Erfasst := by decide

end AustrianLawLean.LAG.Urlaub
