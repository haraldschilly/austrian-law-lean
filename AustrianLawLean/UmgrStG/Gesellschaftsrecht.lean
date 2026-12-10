import AustrianLawLean.Grundlagen.Datum

/-!
# Gesellschaftsrechtliche Voraussetzungen der Verschmelzung (Frist der Schlussbilanz, Beschluss, Mehrheit)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Das UmgrStG knüpft an Verschmelzungen „auf Grund gesellschaftsrechtlicher Vorschriften“ an
(§ 1 Abs 1 Z 1 UmgrStG, `NOR40254337`); die Frist von neun Monaten und die Mehrheiten stehen dort, nicht im UmgrStG:
Aktiengesetz (AktG) § 220 (`NOR40070163`) und § 221 (`NOR40109366`); GmbH-Gesetz (GmbHG) § 96 (`NOR12038612`), § 97 (`NOR12038613`)
und § 98 (`NOR12038614`); Umwandlungsgesetz (UmwG) § 2 (`NOR40254320`). Für alle sechs Gesetzesstellen gilt die Fassung vom 1. Jänner 2030
unverändert; kundgemachte künftige Fassungen gibt es nicht.

Zitate:
* **§ 220 Abs 3 Satz 1 und 3 AktG:** „Jede übertragende Gesellschaft hat auf den Verschmelzungsstichtag eine Schlußbilanz aufzustellen.
  […] Die Schlußbilanzen müssen auf einen höchstens neun Monate vor der Anmeldung der Verschmelzung liegenden Stichtag aufgestellt werden.“
* **§ 221 Abs 1 und 2 AktG:** „Der Verschmelzungsvertrag wird nur wirksam, wenn die Hauptversammlung jeder Gesellschaft ihm zustimmt. (2) Der
  Beschluß der Hauptversammlung bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals
  umfaßt. Die Satzung kann eine größere Kapitalmehrheit und weitere Erfordernisse bestimmen.“
* **§ 221 Abs 3 AktG:** „Sind mehrere Gattungen von stimmberechtigten Aktien vorhanden, so bedarf der Beschluss der Hauptversammlung zu seiner
  Wirksamkeit eines in gesonderter Abstimmung gefassten Beschlusses der Aktionäre jeder Gattung; für diesen gilt Abs. 2.“
* **§ 96 Abs 2 GmbHG:** „Soweit im folgenden nichts Abweichendes bestimmt wird, sind die §§ 220 bis 233 AktG sinngemäß anzuwenden.“
* **§ 97 Abs 1 Satz 2 GmbHG:** „Zwischen dem Tag der Aufgabe der Sendung zur Post und der Beschlußfassung muß mindestens ein Zeitraum von
  14 Tagen liegen.“
* **§ 98 GmbHG:** „Der Beschluß der Gesellschafter über die Verschmelzung bedarf einer Mehrheit von drei Vierteln der abgegebenen Stimmen. Er
  kann im Gesellschaftsvertrag an weitere Erfordernisse geknüpft sein. Der Beschluß bedarf der notariellen Beurkundung.“
* **§ 2 Abs 3 UmwG (Einleitung):** „Im Übrigen sind auf die übertragende Kapitalgesellschaft, soweit in diesem Bundesgesetz nichts anderes bestimmt
  wird, die Vorschriften über die Verschmelzung durch Aufnahme (§§ 220 bis 221a, § 225a Abs. 2, §§ 225b bis 225m AktG – ausgenommen § 225c Abs. 3 und 4,
  § 225e Abs. 3 zweiter Satz und § 225j –, §§ 226 bis 232 AktG, §§ 97, 98 und 100 GmbHG) nach Maßgabe der folgenden Bestimmungen sinngemäß anzuwenden“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AktG §220" --gericht Justiz --text` (4 Treffer) und `"GmbHG §98"` (7 Treffer, die Rechtssätze zu § 98 betreffen
Gesellschafterbeschlüsse, nicht die Mehrheit).
* **OGH RS0117286 (6 Ob 111/02w; ECLI:AT:OGH0002:2003:RS0117286):** „Für die Fristwahrung ist nicht unbedingt die vollständige Anmeldung
  notwendig, wenn fehlende Unterlagen nachgereicht werden können. Nur bei schwerwiegenden Mängeln (wie beim Fehlen des Verschmelzungsvertrages
  oder des Umwandlungsplanes überhaupt), die einen Verbesserungsauftrag des Firmenbuchgerichtes im Sinn des § 17 FBG ausschließen, kann die
  neunmonatige Frist des § 220 Abs 3 AktG nicht gewahrt werden.“ Das Modell folgt ihr: Eine Anmeldung mit nachreichbaren Mängeln wahrt die Frist
  (Anmeldung.schwerwiegenderMangel).
* **OGH RS0117285 (6 Ob 111/02w; ECLI:AT:OGH0002:2003:RS0117285):** „Die verschmelzende Umwandlung (Umwandlung durch Übertragung des Unternehmens
  auf den Hauptgesellschafter gemäß § 2 UmwG) unterscheidet sich im Wesentlichen nur dadurch von der Verschmelzung durch Aufnahme (§ 220 AktG),
  dass die aufnehmende Gesellschaft keine Kapitalgesellschaft sein muss […].“ (Gekürzt; der Rechtssatz stützt, dass § 220 AktG auch für die
  Umwandlung nach § 2 UmwG gilt, wie § 2 Abs 3 UmwG es anordnet.)
* **OGH RS0116194 (5 Ob 137/01k, 18. 12. 2001; ECLI:AT:OGH0002:2001:RS0116194; Entscheidungstext `JJT_20011218_OGH0002_0050OB00137_01K0000_000`):**
  „Das bedeutet, dass für rückzurechnende materiellrechtliche Fristen des Privatrechts die Zivilkomputationsregeln der §§ 902 bis 904 ABGB gelten.“
  Zu § 221a Abs 2 Z 3 AktG (Sechs-Monats-Frist, vom Vertragsabschluss zurückgerechnet) wendet der Entscheidungstext § 902 Abs 2 ABGB „spiegelbildlich“
  an: Der Stichtag 28. 2. war „nicht älter als sechs Monate“ gegenüber dem 31. 8.; fehlt der entsprechende Tag, gilt der letzte Tag des Monats. Das
  stützt die Monatsrechnung von `spaetesteAnmeldung` (Lesart bleibt, denn die Entscheidung betrifft § 221a, nicht § 220 Abs 3 AktG).
* **OGH 1 Ob 9/03k, 25. 3. 2003 (RS0117587, RS0117588; ECLI:AT:OGH0002:2003:RS0117588; Entscheidungstext `JJT_20030325_OGH0002_0010OB00009_03K0000_000`):**
  Zur Rückrechnung einer Frist, deren letzter Tag auf einen Samstag, Sonn- oder Feiertag fällt, sagt der OGH, es bedürfe „keiner Auseinandersetzung mit der im
  bürgerlichen Recht strittigen Frage, was bei der Fristrückrechnung zu gelten habe, wenn der letzte Tag der Frist auf einen Samstag, Sonn- oder gesetzlichen
  Feiertag […] fällt“ (verwiesen wird auf Binder in Schwimann, ABGB² § 903 Rz 12, und Reischauer in Rummel, ABGB³ § 902 Rz 8). Das war im Verwaltungsrecht
  (§ 6 Abs 3 AufG) nach der VwGH-Rechtsprechung zu lösen; für das Privatrecht ist die Frage damit als strittig bezeugt, nicht entschieden. (Die Aussage „strittig“ steht im Entscheidungstext, nicht in den Rechtssätzen RS0117587 und RS0117588; diese beiden sind nur die Fundstelle der Entscheidung im RIS.)
* **Issue #146 (teilweise):** Eine Entscheidung zur Verschiebung des Fristendes der Neun-Monats-Frist des § 220 Abs 3 AktG auf den nächsten Werktag (§ 903 Satz 3 ABGB:
  „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle,
  vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“, `NOR12018627`) fand sich nicht (Abfragen: `ris.py judikatur "ABGB §903"`, `"AktG §220"`, Volltextsuchen
  zu Neunmonatsfrist, Stichtag, Sonntag, Feiertag, Rückrechnung; Durchsicht von 6 Ob 111/02w, 6 Ob 124/97x, 6 Ob 21/14b: kein Wort zu Wochenende oder Feiertag).

## Befunde

* **Die Neun-Monats-Frist der Verschmelzung steht im Gesellschaftsrecht (`neun_monate_ab_stichtag`):** Der Verschmelzungsstichtag ist der Stichtag
  der Schlussbilanz (§ 2 Abs 5 UmgrStG); dieser darf höchstens neun Monate vor der Anmeldung liegen. Stichtag 31. Dezember 2025: spätestens am
  30. September 2026 anmelden (`beispiel_frist`).
* **Eine Anmeldung mit behebbaren Mängeln wahrt die Frist (`behebbarer_mangel_wahrt_frist`):** nach OGH RS0117286; fehlt der Verschmelzungsvertrag
  ganz, nicht.
* **Die Mehrheit der Aktiengesellschaft ist eine Kapitalmehrheit, die der GmbH eine Stimmenmehrheit (`ag_gegen_gmbh_mehrheit`):** AG: drei Viertel
  des bei der Beschlussfassung vertretenen Grundkapitals; GmbH: drei Viertel der abgegebenen Stimmen, dazu notarielle Beurkundung. Das Modell zählt
  beide getrennt; fallen Stimm- und Kapitalanteile auseinander, können dieselben Gesellschafter im einen Fall genügen und im anderen nicht.

**Annahmen:** Zeiten sind ganze Tage. Der Stichtag „höchstens neun Monate vor der Anmeldung“ wird so gerechnet, dass die späteste Anmeldung auf den
Tag fällt, der dem Stichtag im neunten folgenden Monat entspricht (fehlt der Tag, auf den letzten Tag des Monats; Lesart ohne Rechtsprechungsfund, in
Anlehnung an § 902 Abs 2 ABGB; ohne Verschiebung, wenn das Fristende auf einen Samstag, Sonntag oder Feiertag fällt: ob § 903 ABGB hier greift, ist offen (Issue #146, teilweise: nach OGH RS0116194 gelten für rückzurechnende materiellrechtliche Fristen §§ 902 bis 904 ABGB, und nach OGH 1 Ob 9/03k ist die Verschiebung bei Rückrechnung im bürgerlichen Recht strittig; eine Entscheidung zu § 220 Abs 3 AktG fehlt), anders als bei der steuerlichen Frist des § 13 UmgrStG nach § 108 BAO). „Abgegebene Stimmen“ sind die Stimmen für und gegen den Beschluss (Enthaltungen zählen nicht; Lesart). Die Beträge der
Mehrheit sind Anzahl der Stimmen oder Nennbeträge, nicht Geld.

## Nicht modelliert

* Der Inhalt von Verschmelzungsvertrag und -bericht (§ 220 Abs 2 AktG), Prüfung (§ 220b), die Vorbereitung der Hauptversammlung (§ 221a), die weiteren
  Erfordernisse der Satzung außer der größeren Kapitalmehrheit, die Stimmenmehrheit nach dem allgemeinen Aktienrecht, Sonderbeschlüsse außer der
  Gattung (§ 221 Abs 3 nur als Zählung je Gattung), Anfechtungs- und Nichtigkeitsklagen, die Eintragung ins Firmenbuch und ihre Wirkungen (§ 225a AktG),
  der Gläubigerschutz.
* Die steuerliche Neun-Monats-Frist der Einbringung (§ 13 UmgrStG) ist nach § 108 BAO gerechnet und steht in `AustrianLawLean.UmgrStG.Einbringung`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmgrStG.Gesellschaftsrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Frist der Schlussbilanz (§ 220 Abs 3 AktG) -/

/-- § 220 Abs 3 Satz 3 AktG (Lesart): Der späteste Tag der Anmeldung für einen Verschmelzungsstichtag: der Tag im neunten folgenden Monat, der dem
    Stichtag entspricht (am Monatsende geklemmt). -/
def spaetesteAnmeldung (stichtag : Datum) : Datum := plusMonate stichtag 9

/-- Eine Anmeldung der Verschmelzung zum Firmenbuch: der Tag, an dem sie einlangt, und ob sie einen schwerwiegenden Mangel hat (der einen
    Verbesserungsauftrag ausschließt, etwa das Fehlen des Verschmelzungsvertrages überhaupt). -/
structure Anmeldung where
  /-- Der Tag des Einlangens beim Firmenbuchgericht. -/
  eingelangt : Datum
  /-- Ein schwerwiegender Mangel im Sinn von OGH RS0117286. -/
  schwerwiegenderMangel : Bool

/-- § 220 Abs 3 AktG (mit OGH RS0117286): Der Stichtag der Schlussbilanz liegt höchstens neun Monate vor der Anmeldung, und die Anmeldung hat keinen
    schwerwiegenden Mangel (nachreichbare Mängel schaden nicht). -/
def fristGewahrt (stichtag : Datum) (a : Anmeldung) : Bool :=
  le a.eingelangt (spaetesteAnmeldung stichtag) && !a.schwerwiegenderMangel

/-- Befund: Mit der Neun-Monats-Frist: Anmeldung am spätesten Tag wahrt sie, einen Tag später nicht (Stichtag 31. Dezember 2025). -/
theorem beispiel_frist :
    spaetesteAnmeldung ⟨2025, 12, 31⟩ = ⟨2026, 9, 30⟩ ∧
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 9, 30⟩, false⟩ = true ∧
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 10, 1⟩, false⟩ = false := by
  decide

/-- Befund (§ 220 Abs 3 AktG, § 2 Abs 5 UmgrStG): Je später der Stichtag im Beispiel, desto später die späteste Anmeldung; der späteste Tag liegt
    im neunten Folgemonat und wird am Monatsende geklemmt (Stichtag 31. Mai 2026: 28. Februar 2027, kein 31.). -/
theorem neun_monate_ab_stichtag :
    le (spaetesteAnmeldung ⟨2026, 5, 1⟩) (spaetesteAnmeldung ⟨2026, 5, 31⟩) = true ∧
    spaetesteAnmeldung ⟨2026, 5, 1⟩ = ⟨2027, 2, 1⟩ ∧ spaetesteAnmeldung ⟨2026, 5, 31⟩ = ⟨2027, 2, 28⟩ := by
  decide

/-- Befund (OGH RS0117286): Eine Anmeldung am letzten Tag mit behebbarem Mangel wahrt die Frist; mit schwerwiegendem Mangel nicht. -/
theorem behebbarer_mangel_wahrt_frist :
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 9, 30⟩, false⟩ = true ∧
    fristGewahrt ⟨2025, 12, 31⟩ ⟨⟨2026, 9, 30⟩, true⟩ = false := by
  decide

/-- Ein schwerwiegender Mangel verhindert die Fristwahrung immer (ausgewiesen: entfaltet `fristGewahrt`). -/
theorem schwerer_mangel_nie_gewahrt (s : Datum) (e : Datum) : fristGewahrt s ⟨e, true⟩ = false := by
  simp [fristGewahrt]

/-! ## Beschluss der Aktiengesellschaft (§ 221 AktG) -/

/-- Ergebnis der Abstimmung über die Verschmelzung. -/
inductive Beschluss where
  /-- Der Beschluss ist mit der erforderlichen Mehrheit zustande gekommen (weitere Erfordernisse nicht geprüft). -/
  | zustande
  /-- Die Mehrheit verfehlt die gesetzlichen drei Viertel. -/
  | gesetzlicheMehrheitVerfehlt
  /-- Die gesetzliche Mehrheit ist erreicht, aber nicht die größere der Satzung (§ 221 Abs 2 Satz 2 AktG). -/
  | satzungsmehrheitVerfehlt
  /-- Die Beurkundung fehlt (nur bei der GmbH, § 98 Satz 3 GmbHG). -/
  | beurkundungFehlt
  deriving DecidableEq, Repr

/-- § 221 Abs 2 AktG: Zustimmendes Kapital und bei der Beschlussfassung vertretenes Kapital (gleiche Einheit), `satzungProzent` die von der Satzung
    geforderte Kapitalmehrheit in Prozent (mindestens 75: das gesetzliche Minimum; ein kleinerer Wert wirkt wie 75). -/
def beschlussAG (zustimmend vertreten satzungProzent : Nat) : Beschluss :=
  if zustimmend * 4 < vertreten * 3 then .gesetzlicheMehrheitVerfehlt
  else if zustimmend * 100 < vertreten * satzungProzent then .satzungsmehrheitVerfehlt
  else .zustande

/-- § 98 GmbHG: Stimmen für und gegen den Beschluss (die abgegebenen Stimmen; Lesart), ob notariell beurkundet wurde. -/
def beschlussGmbH (dafuer dagegen : Nat) (beurkundet : Bool) : Beschluss :=
  if (dafuer + dagegen) * 3 > dafuer * 4 then .gesetzlicheMehrheitVerfehlt
  else if beurkundet then .zustande else .beurkundungFehlt

/-- Befund (§ 221 Abs 2 AktG): Mit mindestens drei Vierteln des vertretenen Grundkapitals kommt der Beschluss ohne strengere Satzung zustande,
    mit weniger nicht. -/
theorem ag_drei_viertel (z v : Nat) :
    beschlussAG z v 75 = .zustande ↔ z * 4 ≥ v * 3 := by
  unfold beschlussAG
  by_cases h : z * 4 < v * 3
  · simp [h] <;> omega
  · by_cases h2 : z * 100 < v * 75
    · simp [h, h2] <;> omega
    · simp [h, h2] <;> omega

/-- Befund (§ 221 Abs 2 Satz 2 AktG): Eine strengere Satzung kann einen Beschluss scheitern lassen, der die drei Viertel erreicht: 75 von 100
    vertretenen Anteilen genügen bei Satzungsmehrheit 75 Prozent, bei 80 Prozent nicht. -/
theorem satzung_verschaerft :
    beschlussAG 75 100 75 = .zustande ∧ beschlussAG 75 100 80 = .satzungsmehrheitVerfehlt ∧
    beschlussAG 74 100 75 = .gesetzlicheMehrheitVerfehlt := by
  decide

/-- Befund (§ 221 Abs 3 AktG): Bei mehreren Gattungen muss jede Gattung für sich die Mehrheit erreichen: Zustimmendes und vertretenes Kapital je
    Gattung als Liste. -/
def gattungenBeschluss (je : List (Nat × Nat)) (satzungProzent : Nat) : Bool :=
  je.all fun p => beschlussAG p.1 p.2 satzungProzent == .zustande

/-- Beispiel: Zwei Gattungen: Stammaktien 80 von 100, Vorzugsaktien 20 von 40: Die Vorzugsaktionäre verfehlen die drei Viertel (50 Prozent), der
    Beschluss scheitert, obwohl die Stammaktionäre zustimmen; mit 30 von 40 Vorzugsaktien (75 Prozent) gelingt er. -/
theorem beispiel_gattungen :
    gattungenBeschluss [(80, 100), (20, 40)] 75 = false ∧
    gattungenBeschluss [(80, 100), (30, 40)] 75 = true := by
  decide

/-! ## Beschluss der GmbH (§ 98 GmbHG), Übersendungsfrist (§ 97 Abs 1 GmbHG) -/

/-- Befund (§ 221 Abs 2 AktG, § 98 GmbHG): 700 000 von 1 000 000 vertretenen Kapitalanteilen (70 Prozent) verfehlen die drei Viertel der AG; in der
    GmbH genügen 75 von 100 abgegebenen Stimmen, wenn beurkundet wird, 74 von 100 nicht; ohne Beurkundung kommt der GmbH-Beschluss nicht zustande.
    Alle Ausgänge treten auf. -/
theorem ag_gegen_gmbh_mehrheit :
    beschlussAG 700000 1000000 75 = .gesetzlicheMehrheitVerfehlt ∧
    beschlussGmbH 75 25 true = .zustande ∧
    beschlussGmbH 74 26 true = .gesetzlicheMehrheitVerfehlt ∧
    beschlussGmbH 75 25 false = .beurkundungFehlt := by
  decide

/-- § 97 Abs 1 Satz 2 GmbHG (Lesart): Zwischen dem Tag der Aufgabe zur Post und der Beschlussfassung liegen mindestens 14 Tage (Differenz der
    Tageszahlen). -/
def uebersendungRechtzeitig (postaufgabe beschluss : Datum) : Bool :=
  decide (postaufgabe.toTag + 14 ≤ beschluss.toTag)

/-- Beispiel: Aufgabe zur Post am 1. Dezember 2026: Beschluss am 15. Dezember 2026 ist rechtzeitig, am 14. Dezember nicht. -/
theorem beispiel_uebersendung :
    uebersendungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = true ∧
    uebersendungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 14⟩ = false := by
  decide

end AustrianLawLean.UmgrStG.Gesellschaftsrecht
