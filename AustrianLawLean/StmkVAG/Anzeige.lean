import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Steiermärkisches Veranstaltungsgesetz 2012: Verfahrensart und Fristen (§§ 2, 7, 8, 9, 29)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 14. Dezember 2026, Gesetzesnummer 20000296
(Stammfassung LGBl. Nr. 88/2012, zuletzt geändert durch LGBl. Nr. 19/2026). Dokumentnummern der geltenden Fassung (Einzelansicht,
RIS, 14. Dezember 2026): § 2 LST40013095 (ab 13. Dezember 2013), § 7 LST40004493 (ab 1. November 2012), § 8
LST40013085 und § 9 LST40013086 (ab 1. Jänner 2014), § 29 LST40013093 (ab 1. Jänner 2014). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 2 Z 8: „Großveranstaltungen: Veranstaltungen, zu denen während der Veranstaltungsdauer mehr als 20.000
Personen erwartet werden oder Veranstaltungen, die an einem Veranstaltungstag gleichzeitig von mehr als
20.000 Personen besucht werden können“.

§ 2 Z 9: „Kleinveranstaltungen: Veranstaltungen, zu denen während der Veranstaltungsdauer nicht mehr als 300
Personen erwartet werden oder die an einem Veranstaltungstag gleichzeitig von nicht mehr als 300 Personen
besucht werden können und bei denen“ lit a „keine Gefährdung im Sinn des § 4 Abs. 2 Z 1 zu erwarten ist,“ lit b „die
Veranstaltungszeit zwischen 8 und 23 Uhr oder in Gastgewerbebetrieben innerhalb der gewerberechtlich zulässigen
Betriebszeiten liegt und“ lit c „die Veranstaltungsdauer nicht mehr als drei Veranstaltungstage beträgt“.

§ 7 Abs 2: „Die Veranstalterin/Der Veranstalter hat die Durchführung meldepflichtiger Veranstaltungen spätestens
zwei Wochen vor ihrem Beginn der Behörde schriftlich zu melden.“ (§ 7 Abs 1 Z 4: Kleinveranstaltungen sind
meldepflichtig.)

§ 8 Abs 1: „Anzeigepflichtig sind alle Veranstaltungen, die nicht melde- oder bewilligungspflichtig sind.“
§ 8 Abs 2: „Die Veranstalterin/Der Veranstalter hat die Durchführung anzeigepflichtiger Veranstaltungen
spätestens sechs Wochen vor ihrem Beginn der Behörde schriftlich anzuzeigen.“

§ 9 Abs 1: Großveranstaltungen sind „bewilligungspflichtig“, sofern sie nicht von einer
Veranstaltungsstättenbewilligung umfasst sind. § 9 Abs 2: „spätestens drei Monate vor ihrem Beginn bei der
Behörde schriftlich zu beantragen“.

§ 29 Abs 2: „Verwaltungsübertretungen nach Abs. 1 sind […] mit Geldstrafen bis zu 15.000 Euro zu bestrafen.“

Das Gesetz gilt nur für **öffentliche** Veranstaltungen (§ 1 Abs 1), also für allgemein zugängliche oder allgemein beworbene
(§ 2 Z 5). Das setzt das Modell voraus und prüft es nicht.

Rechtsprechung: abgefragt im RIS am 14. Dezember 2026 (OGD-API) nach dem Normkürzel des RIS, `VeranstaltungsG Stmk 2012`
(unter dem Gesetzestitel findet die Suche nichts): VwGH 12, LVwG Steiermark 12 Dokumente. Zum „oder“ in § 2 Z 9 (Annahme 1)
wurde keine Entscheidung gefunden. Gelesen und einschlägig:

* VwGH 13. 8. 2024, Ra 2022/02/0217 (ECLI:AT:VWGH:2024:RA2022020217.L00), Zurückweisung einer Amtsrevision, zu § 8 Abs 2 und
  Abs 7 und § 29 Abs 1 Z 5: Auch eine verspätete oder mangelhafte Anzeige hat die Behörde zu behandeln. Erst wenn sie die
  Anzeige zurückweist, gilt die Veranstaltung als ohne vorherige Anzeige durchgeführt; ohne Zurückweisung ist eine
  Bestrafung nach § 29 Abs 1 Z 5 nicht zulässig. Eine versäumte Frist (`frist`) heißt also noch nicht „ohne Anzeige“.
* LVwG Steiermark 5. 2. 2024, LVwG 30.15-3633/2023: Eine Veranstaltung mit rund 600 Personen ist nach ihrer Größe keine
  Kleinveranstaltung (ohne Aussage zum Fall, dass nur eine der beiden Zahlen über 300 liegt).

Verordnung: Steiermärkische Veranstaltungsverordnung 2026, LGBl. Nr. 72/2026 (in Kraft seit 30. Juli 2026), mit Formularen für
Meldung und Anzeige; für die Verfahrensart hier nur wegen Annahme 1 herangezogen.

Schlussbestimmungen gelesen: § 29 Abs 2 und
§ 2 Z 9 haben Novellenregeln (LGBl. Nr. 22/2013, 156/2013), die Übergangsbestimmungen betreffen anhängige Verfahren und
Altbewilligungen von 2012.

## Befunde

* **Drei Verfahren, nach der Größe und nicht nach dem Inhalt:** Melden (§ 7), Anzeigen (§ 8) und Bewilligen (§ 9).
  Eine Kleinveranstaltung ist nie zugleich Großveranstaltung (`klein_nicht_gross`); die Einordnung der Beispiele
  steht in den `example`-Zeilen der Datei. Eine Gefährdung im Sinn des § 4 Abs 2 Z 1 schließt die Kleinveranstaltung
  aus (`klein_gefaehrdung`). Ob eine Gefährdung zu erwarten ist, ist eine Wertung; solange sie offen ist und die Zahlen
  und Zeiten eine Kleinveranstaltung zulassen, ist die Verfahrensart offen (`Verfahren.offen`). Steht aus den Zahlen
  fest, dass es eine Großveranstaltung oder keine Kleinveranstaltung ist, entscheidet die Wertung nichts
  (`feststehend_schlaegt_offen`); die Verfahrensart verfeinert sich mit der Wertung, und offen ist sie genau dann,
  wenn die beiden Antworten auf die Wertung verschieden ausgehen (`verfahren_monoton_exakt`).
* **Fristen sind verschieden lang:** Meldung zwei Wochen, Anzeige sechs Wochen, Großveranstaltung drei Monate
  (in Tagen nicht gerechnet, siehe `frist`). Die Anzeige ist also früher zu erstatten als die Meldung
  (`fristen_stufen`, ausgewiesen).
* **Grenzen beidseitig:** 300 Personen und 20 000 Personen (`klein_grenze_300`, `gross_grenze_20000`), bei 300 in der
  Lesart des Modells, dass beide Zahlen passen müssen (Annahme 1, offen).
* **Ein „oder“, zwei Verfahren:** Die beiden Lesarten des § 2 Z 9 unterscheiden sich genau dann, wenn nur eine der beiden
  Zahlen über 300 liegt und Zeit und Dauer passen (`lesarten_klein_verschieden_gdw`). Dann heißt das Ergebnis `.anzeigen`
  nur: nach der strengeren Lesart.
* Die Kleinveranstaltung verlangt die Zeit zwischen 8 und 23 Uhr und höchstens drei Veranstaltungstage.

## Annahmen und Lesarten

1. **Lesart „oder“ in § 2 Z 8 und Z 9:** Großveranstaltung, wenn die Gesamtzahl ODER die gleichzeitige Zahl über
   20 000 liegt (Alternative). Kleinveranstaltung nur, wenn BEIDE Zahlen nicht über 300 liegen (`kleinTatsachen`). Das ist
   die strengere Lesart und **offen**. Die Gegenlesart, eine der beiden Zahlen genügt (`kleinTatsachenEineZahl`), steht
   näher am Wortlaut („oder“, in Z 8 ebenso gelesen). Für sie spricht die Verwaltung: Das Formular für die Meldung der
   Kleinveranstaltung (Anlage 3 der Verordnung LGBl. Nr. 72/2026) nennt (mit dem Wort „insbesondere“) nur, dass „nicht mehr als 300 Personen erwartet
   werden“, nicht die gleichzeitige Zahl; der Veranstaltungsleitfaden für Vereine auf der Website der Stadt Graz
   (Stand 11. Juni 2014) lässt die Gesamtzahl genügen, bei eintägigen Veranstaltungen auch die gleichzeitige Zahl. Für die strengere
   Lesart spricht, dass sonst eine Veranstaltung zugleich klein und groß sein kann
   (`klein_eine_zahl_und_gross`). Materialien und Rechtsprechung dazu wurden nicht gefunden.
2. **Lesart Monate:** Drei Monate werden nicht in Tagen umgerechnet; `frist` liefert für die Bewilligung `none`.
3. **Tatsachen als Eingabe:** Gesamtzahl, gleichzeitige Zahl, Beginn- und Endstunde und Dauer in Tagen sind
   Pflichtfelder.
4. **Wertung Gefährdung:** Ob eine Gefährdung im Sinn des § 4 Abs 2 Z 1 „zu erwarten ist“ (§ 2 Z 9 lit a), ist eine
   Prognose der Behörde und wird als `Wertung` eingegeben (`ja`, `nein`, `offen`), nicht als Tatsache.

## Nicht modelliert

* §§ 1, 2 Z 5 und 6, 3 Abs 2, 6 und 13 (Öffentlichkeit, Ausnahmen, Veranstalter, Verbote) stehen in `StmkVAG.Geltung`. Trifft
  eine Ausnahme des § 1 Abs 2 zu (etwa Z 15 und Z 16, Laternenfeste und Maibaum-Aufstellen), ist nichts zu melden, auch wenn
  dieses Modul `.melden` ausgibt.
* § 7 Abs 1 Z 1 bis Z 3 (Gastgewerbebetrieb, mobile Veranstaltungen, Veranstaltung in einer Veranstaltungsstätte mit Bewilligung): hier
  nicht eingeordnet; die Einordnung nach Größe gilt nur für die Fälle ohne diese Zusatzmerkmale.
* § 8 Abs 7 bis 9, § 9 Abs 8, §§ 10, 11, 15, 16, 18, 20 und 23 (Entscheidungsfristen, Fiktion, Stätten, Behörden) stehen in
  `StmkVAG.Verfahren`. Nicht modelliert sind § 8 Abs 3 bis 6, § 9 Abs 3 bis 7; § 29 Abs 1 außer Z 5 und Z 15 nur als
  Übertretung in `StmkVAG.Betrieb`.
* § 2 Z 9 lit b, zweite Alternative: In Gastgewerbebetrieben genügen die gewerberechtlich zulässigen Betriebszeiten
  statt der Zeit zwischen 8 und 23 Uhr. Das Modell kennt nur die Zeit zwischen 8 und 23 Uhr (`kleinveranstaltung`);
  eine Veranstaltung in einem Gastgewerbebetrieb außerhalb dieser Zeit wird daher als nicht klein gewertet, obwohl
  das Gesetz sie als klein zuließe (`StmkVAG.Geltung.klein` führt beide Alternativen). Das Ergebnis `.anzeigen` ist dort nicht belastbar.
* Die Strafhöhe wird nur als Zahl festgehalten (`hoechstStrafeEuro`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 7, 8, 9, 29 Stmk. Veranstaltungsgesetz 2012 | `verfahren`, `klein_nicht_gross`, `klein_grenze_300`, `lesarten_klein_verschieden_gdw`, `verfahren_monoton_exakt`

namespace AustrianLawLean.StmkVAG.Anzeige

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Verfahrensart: Melden (§ 7), Anzeigen (§ 8), Bewilligen (§ 9). -/
inductive Verfahren where
  | melden
  | anzeigen
  | bewilligen
  /-- Die Verfahrensart hängt an der offenen Wertung Gefährdung (§ 2 Z 9 lit a): mit `nein` melden,
  mit `ja` anzeigen. -/
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen einer Veranstaltung. Alle Felder sind Pflicht, ohne Voreinstellung. -/
structure Veranstaltung where
  /-- § 2 Z 8 und Z 9: erwartete Gesamtzahl der Personen während der Dauer. -/
  gesamtPersonen : Nat
  /-- § 2 Z 8 und Z 9: Zahl der Personen, die an einem Tag gleichzeitig besucht werden können. -/
  gleichzeitig : Nat
  /-- § 2 Z 9: Beginn der Veranstaltungszeit an jedem Tag (volle Stunde, eine angebrochene abgerundet: 7.30 Uhr ist 7). -/
  beginnStunde : Nat
  /-- § 2 Z 9: Ende der Veranstaltungszeit an jedem Tag (volle Stunde, eine angebrochene aufgerundet: 23.30 Uhr ist 24).
  Nach Mitternacht wird weitergezählt: 2 Uhr des nächsten Tages ist 26, nicht 2. -/
  endeStunde : Nat
  /-- § 2 Z 9: Dauer in Veranstaltungstagen. -/
  dauerTage : Nat
  /-- § 2 Z 9 lit a: ist eine Gefährdung im Sinn des § 4 Abs 2 Z 1 zu erwarten? Wertung, Pflichtfeld. -/
  gefaehrdung : Wertung

/-- § 2 Z 8: Großveranstaltung (Lesart: eine der beiden Zahlen über 20 000). -/
def grossveranstaltung (v : Veranstaltung) : Prop :=
  20000 < v.gesamtPersonen ∨ 20000 < v.gleichzeitig

/-- § 2 Z 9 ohne lit a: die Tatsachen der Kleinveranstaltung (Lesart: beide Zahlen höchstens 300; lit b Zeit 8 bis
23 Uhr; lit c höchstens drei Tage). Die Gastgewerbe-Alternative der lit b (Betriebszeiten statt 8 bis 23 Uhr) ist nicht
modelliert (siehe Dateikopf). -/
def kleinTatsachen (v : Veranstaltung) : Prop :=
  v.gesamtPersonen ≤ 300 ∧ v.gleichzeitig ≤ 300 ∧ 8 ≤ v.beginnStunde ∧
    v.beginnStunde ≤ v.endeStunde ∧ v.endeStunde ≤ 23 ∧ v.dauerTage ≤ 3

/-- § 2 Z 9 ohne lit a in der Gegenlesart (Annahme 1): Eine der beiden Zahlen höchstens 300 genügt; Zeit und Dauer wie in
`kleinTatsachen`. Das Modell rechnet nicht damit, es zeigt nur, wo die Lesarten auseinandergehen. -/
def kleinTatsachenEineZahl (v : Veranstaltung) : Prop :=
  (v.gesamtPersonen ≤ 300 ∨ v.gleichzeitig ≤ 300) ∧ 8 ≤ v.beginnStunde ∧
    v.beginnStunde ≤ v.endeStunde ∧ v.endeStunde ≤ 23 ∧ v.dauerTage ≤ 3

/-- § 2 Z 9: feststehende Kleinveranstaltung: die Tatsachen (`kleinTatsachen`) und die Wertung, ob eine
Gefährdung zu erwarten ist (lit a), mit `nein` entschieden. -/
def kleinveranstaltung (v : Veranstaltung) : Prop :=
  kleinTatsachen v ∧ v.gefaehrdung = .nein

instance (v : Veranstaltung) : Decidable (grossveranstaltung v) := by
  unfold grossveranstaltung; infer_instance

instance (v : Veranstaltung) : Decidable (kleinTatsachen v) := by
  unfold kleinTatsachen; infer_instance

instance (v : Veranstaltung) : Decidable (kleinTatsachenEineZahl v) := by
  unfold kleinTatsachenEineZahl; infer_instance

instance (v : Veranstaltung) : Decidable (kleinveranstaltung v) := by
  unfold kleinveranstaltung; infer_instance

/-- Verfahrensart: Großveranstaltung bewilligen (§ 9), Kleinveranstaltung melden (§ 7 Abs 1 Z 4),
sonst anzeigen (§ 8 Abs 1). Feststehendes zuerst: Großveranstaltung und fehlende Tatsachen der Kleinveranstaltung
entscheiden ohne die Wertung; sonst entscheidet die Wertung Gefährdung (lit a), offen bleibt offen.
Lesart: Liegt nur eine der beiden Zahlen über 300, gilt `.anzeigen` nur nach der strengeren Lesart (Annahme 1). -/
def verfahren (v : Veranstaltung) : Verfahren :=
  if grossveranstaltung v then .bewilligen
  else if kleinTatsachen v then
    match v.gefaehrdung with
    | .nein => .melden
    | .ja => .anzeigen
    | .offen => .offen
  else .anzeigen

/-- Frist in Tagen vor Beginn: Meldung zwei Wochen (§ 7 Abs 2), Anzeige sechs Wochen (§ 8 Abs 2).
Die Bewilligung hat drei Monate (§ 9 Abs 2); Monate werden hier nicht in Tage gerechnet, daher `none`. Bei offener
Verfahrensart ist auch die Frist offen (`none`: zwei oder sechs Wochen). -/
def frist : Verfahren → Option Nat
  | .melden => some 14
  | .anzeigen => some 42
  | .bewilligen => none
  | .offen => none

/-- § 2 Z 9 und § 7 Abs 1 Z 4: eine Kleinveranstaltung ist nie zugleich Großveranstaltung. -/
theorem klein_nicht_gross (v : Veranstaltung) (h : kleinveranstaltung v) :
    ¬ grossveranstaltung v := by
  unfold kleinveranstaltung kleinTatsachen at h
  unfold grossveranstaltung
  omega

/-- § 2 Z 9 („oder“, Annahme 1): Die beiden Lesarten unterscheiden sich genau dann, wenn nur eine der beiden Zahlen über
300 liegt und Zeit und Dauer passen. -/
theorem lesarten_klein_verschieden_gdw (v : Veranstaltung) :
    (kleinTatsachenEineZahl v ∧ ¬ kleinTatsachen v) ↔
      ((v.gesamtPersonen ≤ 300 ∧ 300 < v.gleichzeitig ∨ 300 < v.gesamtPersonen ∧ v.gleichzeitig ≤ 300) ∧
        8 ≤ v.beginnStunde ∧ v.beginnStunde ≤ v.endeStunde ∧ v.endeStunde ≤ 23 ∧ v.dauerTage ≤ 3) := by
  unfold kleinTatsachenEineZahl kleinTatsachen
  omega

/-- § 2 Z 9: Was nach der strengeren Lesart klein ist, ist es auch nach der Gegenlesart. -/
theorem klein_beide_dann_eine (v : Veranstaltung) (h : kleinTatsachen v) : kleinTatsachenEineZahl v := by
  unfold kleinTatsachen at h
  unfold kleinTatsachenEineZahl
  omega

/-- § 2 Z 9: Grenze bei 300 Personen. Mit 300 gleichzeitigen Besuchern (und sonst passend) ist es klein,
mit 301 nicht mehr. -/
def beispielKlein : Veranstaltung :=
  ⟨100, 300, 10, 22, 1, .nein⟩

theorem klein_grenze_300 :
    kleinveranstaltung beispielKlein ∧
      ¬ kleinveranstaltung { beispielKlein with gleichzeitig := 301 } := by
  decide

/-- § 2 Z 9: Grenze bei 300 Personen insgesamt, beidseitig. -/
theorem klein_gesamt_grenze_300 :
    kleinveranstaltung { beispielKlein with gesamtPersonen := 300 } ∧
      ¬ kleinveranstaltung { beispielKlein with gesamtPersonen := 301 } := by
  decide

/-- § 2 Z 9: die Zeit bis 23 Uhr, beidseitig. -/
theorem klein_ende_grenze :
    kleinveranstaltung { beispielKlein with endeStunde := 23 } ∧
      ¬ kleinveranstaltung { beispielKlein with endeStunde := 24 } := by
  decide

/-- § 2 Z 9 lit a: eine zu erwartende Gefährdung schließt jede Kleinveranstaltung aus, und die Veranstaltung ist
dann anzuzeigen, wenn sie keine Großveranstaltung ist (§ 8 Abs 1). -/
theorem klein_gefaehrdung (v : Veranstaltung) (h : v.gefaehrdung = .ja) :
    ¬ kleinveranstaltung v ∧ (¬ grossveranstaltung v → verfahren v = .anzeigen) := by
  refine ⟨fun hk => ?_, fun hg => ?_⟩
  · have h2 := hk.2
    rw [h] at h2
    exact Wertung.noConfusion h2
  · unfold verfahren
    by_cases hk : kleinTatsachen v
    · simp [hg, hk, h]
    · simp [hg, hk]

/-- § 2 Z 8 und Z 9: In der Gegenlesart kann eine Veranstaltung zugleich klein und groß sein (etwa über drei Tage 20 001
Personen, nie mehr als 300 gleichzeitig). Das spricht für die strengere Lesart (Annahme 1). -/
theorem klein_eine_zahl_und_gross :
    kleinTatsachenEineZahl { beispielKlein with gesamtPersonen := 20001, dauerTage := 3 } ∧
      grossveranstaltung { beispielKlein with gesamtPersonen := 20001, dauerTage := 3 } := by
  decide

/-- Anwendung von `lesarten_klein_verschieden_gdw` und `klein_beide_dann_eine`: eine eintägige Ausstellung mit 2 000 Personen,
höchstens 300 gleichzeitig, ist nur nach der Gegenlesart klein; das Beispiel ist es nach beiden. -/
example : (kleinTatsachenEineZahl { beispielKlein with gesamtPersonen := 2000 } ∧
      ¬ kleinTatsachen { beispielKlein with gesamtPersonen := 2000 }) ∧ kleinTatsachenEineZahl beispielKlein :=
  ⟨(lesarten_klein_verschieden_gdw _).2 (by decide), klein_beide_dann_eine _ (by decide)⟩

example : kleinveranstaltung beispielKlein := by decide

/-- Anwendung von `klein_gefaehrdung` und `klein_nicht_gross` auf das Beispiel: mit Gefährdung anzeigen, ohne nicht groß. -/
example : verfahren { beispielKlein with gefaehrdung := .ja } = .anzeigen :=
  (klein_gefaehrdung { beispielKlein with gefaehrdung := .ja } rfl).2 (by decide)

example : ¬ grossveranstaltung beispielKlein := klein_nicht_gross beispielKlein (by decide)

/-- Feststehend schlägt offen: Ist die Veranstaltung nach den Zahlen eine Großveranstaltung oder fehlt eine Tatsache
der Kleinveranstaltung (§ 2 Z 8, Z 9), ist die Verfahrensart für jede Antwort auf die Wertung Gefährdung dieselbe und
nie offen. -/
theorem feststehend_schlaegt_offen (v : Veranstaltung) (h : grossveranstaltung v ∨ ¬ kleinTatsachen v) (w : Wertung) :
    verfahren { v with gefaehrdung := w } = verfahren v ∧ verfahren v ≠ .offen := by
  have hg : grossveranstaltung { v with gefaehrdung := w } ↔ grossveranstaltung v := Iff.rfl
  have hk : kleinTatsachen { v with gefaehrdung := w } ↔ kleinTatsachen v := Iff.rfl
  unfold verfahren
  by_cases h1 : grossveranstaltung v
  · simp [hg, h1]
  · have h2 : ¬ kleinTatsachen v := h.resolve_left h1
    simp [hg, hk, h1, h2]

/-- Beispiel zu `feststehend_schlaegt_offen`: 301 gleichzeitige Besucher, Gefährdung offen: trotzdem anzeigen. -/
example : verfahren { beispielKlein with gleichzeitig := 301, gefaehrdung := .offen } = .anzeigen := by decide

/-- Die Verfahrensart als flacher Ergebnistyp mit dem Offen-Ausgang `Verfahren.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Verfahren :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Verfahren.offen

/-- **Satz (Monotonie und Exaktheit, Schnittstelle):** Bei festen Tatsachen verfeinert sich die Verfahrensart, wenn man
die Wertung Gefährdung entscheidet (offen darf sich entscheiden, Entschiedenes bleibt), und sie ist nur dann offen,
wenn die Antworten `ja` und `nein` zu verschiedenen Verfahren führen (anzeigen und melden). -/
theorem verfahren_monoton_exakt (v : Veranstaltung) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => verfahren { v with gefaehrdung := w }) ∧
      Grundlagen.WertungSchnittstelle.Exakt (fun w : Wertung => verfahren { v with gefaehrdung := w }) := by
  have hg : ∀ w : Wertung, grossveranstaltung { v with gefaehrdung := w } ↔ grossveranstaltung v := fun _ => Iff.rfl
  have hk : ∀ w : Wertung, kleinTatsachen { v with gefaehrdung := w } ↔ kleinTatsachen v := fun _ => Iff.rfl
  refine ⟨?_, ?_⟩
  · intro a b hab
    show _ = _ ∨ _ = _
    rcases hab with rfl | rfl
    · unfold verfahren
      by_cases h1 : grossveranstaltung v
      · simp [hg, h1]
      · by_cases h2 : kleinTatsachen v
        · simp [hg, hk, h1, h2]
        · simp [hg, hk, h1, h2]
    · exact Or.inr rfl
  · intro a ha
    have ha' : verfahren { v with gefaehrdung := a } = .offen := by
      have := ha
      simp only [Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden, ne_eq, Classical.not_not] at this
      exact this
    have h1 : ¬ grossveranstaltung v := by
      intro h; unfold verfahren at ha'; simp [hg, h] at ha'
    have h2 : kleinTatsachen v := by
      apply Classical.byContradiction; intro h; unfold verfahren at ha'; simp [hg, hk, h1, h] at ha'
    have h3 : a = .offen := by
      unfold verfahren at ha'; cases a <;> simp [hg, hk, h1, h2] at ha' ⊢
    refine ⟨.ja, .nein, Or.inl h3, Or.inl h3, ?_, ?_, ?_⟩ <;>
      simp only [Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden,
        Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, verfahren, hg, hk, h1, h2, ↓reduceIte] <;> decide

/-- Beispiel zu `verfahren_monoton_exakt`: das Beispiel mit offener Wertung ist offen; entschieden ist es melden oder
anzeigen. -/
example : verfahren { beispielKlein with gefaehrdung := .offen } = .offen ∧
    verfahren { beispielKlein with gefaehrdung := .nein } = .melden ∧
    verfahren { beispielKlein with gefaehrdung := .ja } = .anzeigen := by decide

/-- § 2 Z 9 lit b: Eine Nachtveranstaltung von 22 bis 2 Uhr liegt nicht zwischen 8 und 23 Uhr, gleich ob das Ende als 26
(weitergezählt) oder als 2 eingegeben wird. -/
theorem klein_nacht_nicht :
    ¬ kleinveranstaltung { beispielKlein with beginnStunde := 22, endeStunde := 26 } ∧
      ¬ kleinveranstaltung { beispielKlein with beginnStunde := 22, endeStunde := 2 } := by
  decide

/-- § 2 Z 8: Grenze bei 20 000 Personen, gesamt und gleichzeitig, beidseitig. -/
theorem gross_gleichzeitig_grenze_20000 :
    ¬ grossveranstaltung { beispielKlein with gleichzeitig := 20000 } ∧
      grossveranstaltung { beispielKlein with gleichzeitig := 20001 } := by
  decide

theorem gross_grenze_20000 :
    ¬ grossveranstaltung { beispielKlein with gesamtPersonen := 20000 } ∧
      grossveranstaltung { beispielKlein with gesamtPersonen := 20001 } := by
  decide

/-- § 2 Z 9: die Zeit zwischen 8 und 23 Uhr. Beginn um 7 Uhr: nicht klein. -/
theorem klein_zeit_grenze :
    kleinveranstaltung { beispielKlein with beginnStunde := 8 } ∧
      ¬ kleinveranstaltung { beispielKlein with beginnStunde := 7 } := by
  decide

/-- § 2 Z 9: höchstens drei Veranstaltungstage. Am vierten Tag nicht mehr klein. -/
theorem klein_dauer_grenze :
    kleinveranstaltung { beispielKlein with dauerTage := 3 } ∧
      ¬ kleinveranstaltung { beispielKlein with dauerTage := 4 } := by
  decide

/-- § 7 Abs 2 (zwei Wochen, 14 Tage) und § 8 Abs 2 (sechs Wochen, 42 Tage) als Werte; die Meldung ist die
kürzere Frist, Bewilligung und offene Verfahrensart haben hier keine Zahl. Definitionsentfaltung (ausgewiesen). -/
theorem fristen_stufen :
    frist .melden = some 14 ∧ frist .anzeigen = some 42 ∧ frist .bewilligen = none ∧ frist .offen = none := by
  decide

/-- Drei Verfahrensarten, je ein Beispiel, damit keine leer ist. -/
example : verfahren beispielKlein = .melden := by decide

example : verfahren { beispielKlein with gleichzeitig := 301, gesamtPersonen := 301 } = .anzeigen := by
  decide

example : verfahren { beispielKlein with gleichzeitig := 20001, gesamtPersonen := 20001 } =
    .bewilligen := by
  decide

/-- § 29 Abs 2: Geldstrafe bis zu 15 000 Euro. -/
def hoechstStrafeEuro : Nat := 15000

example : hoechstStrafeEuro = 15000 := by decide

end AustrianLawLean.StmkVAG.Anzeige
