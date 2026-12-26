import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Aufzugsordnung 2016: Bewilligung, Abnahme, Betriebsanlagen, Inspektionsstellen, Übergang (§§ 4, 6, 12, 15, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Niederösterreichisches Landesrecht, Fassung vom 26. Dezember 2026 (Gesetzesnummer 20001147), CC BY 4.0. § 4
(`LNO40083298`), § 12 (`LNO40083306`), § 15 (`LNO40083309`), ab 1. Jänner 2026 (LGBl. Nr. 104/2025); § 6 (`LNO40022145`)
und § 20 (`LNO40022159`), ab 1. März 2017. NÖ Aufzugstechnikverordnung 2017 (Gesetzesnummer 20001156), § 6 (`LNO40023214`) und
§ 7 (`LNO40023215`), ab 1. März 2017.

Zitate (wörtlich):
* **§ 4 Abs 1:** „Der Einbau sowie jede wesentliche Änderung einer überwachungsbedürftigen Hebeanlage bedürfen der Bewilligung
  der Baubehörde.“
* **§ 6 Abs 1 Aufzugstechnikverordnung** (ebenso § 7 Abs 1 für Fahrtreppen und Fahrsteige): „Folgende Änderungen von Aufzügen sind
  wesentlich“ (es folgen 15 Ziffern).
* **§ 6 Abs 1:** „ist die Abnahmeprüfung zu unterbrechen und erst nach der Behebung dieses Mangels fortzusetzen“.
* **§ 15 Abs 1:** „ist eine Bewilligung nach § 4 Abs. 1 nicht erforderlich“.
* **§ 15 Abs 2:** „gelten nach diesem Gesetz als bewilligt , wenn auf diese die Anwendbarkeit der gewerberechtlichen
  Bestimmungen endet oder erloschen ist.“
* **§ 15 in der Fassung bis 31. Dezember 2025** (`LNO40022154`): „§ 3 Abs. 5 und die §§ 7 bis 11 gelten nicht für
  überwachungsbedürfte“ (sic) Hebeanlagen, die Teil gewerblicher Betriebsanlagen sind.
* **§ 12 Abs 8:** „Die Landesregierung hat ihre Bestellung zur Inspektionsstelle zu widerrufen , wenn diese Inspektionsstelle
  wiederholt gegen Pflichten verstoßen oder sich als nicht genügend sachkundig erwiesen hat.“

## Annahmen und Lesarten

1. **Betriebsanlage.** ‚Teil von gewerblichen Betriebsanlagen, die gewerberechtlichen Bestimmungen unterliegen‘ ist eine Eingabe.
2. **§ 6 Abs 2.** Ein Gutachten über die Abnahmeprüfung setzt die bewilligungsgemäße und mängelfreie Ausführung voraus.
3. **§ 12 Abs 8 Z 2 und 4.** ‚Länger als zwei Jahre nicht ausgeübt‘: am Jahrestag zwei Jahre später noch nicht, am Tag danach
   schon.

4. **Anwendungsbereich** nach § 1 ist vorausgesetzt; für Treppenschrägaufzüge innerhalb von Wohnungen gilt nach § 1 Abs 2 nur
   § 3, also keine der hier modellierten Regeln.
5. **§ 4 Abs 3.** Die Aufzugstechnikverordnung 2017 nennt in § 6 Abs 1 (Aufzüge) und § 7 Abs 1 (Fahrtreppen, Fahrsteige) wesentliche
   Änderungen; ob eine Ziffer zutrifft, ist Eingabe (`verordnung`). Das Modell verbindet sie mit § 4 Abs 2 durch ‚oder‘ (Lesart:
   die Verordnung nimmt dem Gesetz nichts weg).

## Geltungsbeginn

Das Gesetz gilt seit 1. März 2017 (§ 21 Abs 1). §§ 12 und 15 wurden zum 1. Jänner 2026 neu gefasst (LGBl. Nr. 104/2025).
**§ 15 hat damit das Ergebnis geändert:** Bis 31. Dezember 2025 brauchten Hebeanlagen in gewerblichen Betriebsanlagen die
Bewilligung nach § 4, aber § 3 Abs 5 und §§ 7 bis 11 (regelmäßige und außerordentliche Überprüfung, sicherheitstechnische
Prüfung, Betreuung, Sperre) galten nicht; seit 2026 braucht es keine Bewilligung, und der Ausschluss der §§ 7 bis 11 steht nicht
mehr im Text. `betriebsregelnGelten` gibt dafür ab 2026 `offen`: Ob Bundesrecht (Gewerberecht) vorgeht, ist nicht geprüft. Die Module `NOeAufzO.Betrieb`, `NOeAufzO.Pruefung` und
`NOeAufzO.Sicherheitspruefung` setzen voraus, dass eine Anlage nicht unter den früheren Ausschluss fällt. § 4 Abs 1 bis 3 lautete
in der Fassung bis 2025 (`LNO40022143`) gleich; § 6 ist unverändert. § 12 sah bis 2025 die Bestellung durch die Landesregierung
und andere Streichungsgründe vor (`LNO40022151`): `inspektionsstelle…` rechnet erst ab 2026.

## Rechtsprechung

Abfrage ‚AufzugsO NÖ 2016‘ (Vwgh: 0, Lvwg: 2 Treffer zu LVwG-AV-259/004-2018, ECLI:AT:LVWGNI:2019:LVwG.AV.259.004.2018):
die Parteistellung der Miteigentümer im Bewilligungsverfahren nach der NÖ Bauordnung. ‚AufzugsO NÖ 1995‘ (Vwgh: 2 Treffer,
VwGH 13. November 2001, 2001/05/0633, ECLI:AT:VWGH:2001:2001050633.X01 und ECLI:AT:VWGH:2001:2001050633.X02): Adressat eines
Auftrags ist der Eigentümer; die Entscheidungen ergingen zur früheren Aufzugsordnung.

## Spannungen

Keine bekannt.

## Befunde

* Seit 1. Jänner 2026 brauchen Aufzüge in gewerblichen Betriebsanlagen keine Bewilligung mehr, und der ausdrückliche Ausschluss der
  Überprüfungs- und Sperrregeln ist aus § 15 entfallen; ob sie nun gelten, lässt das Modell offen (`betriebsanlage_vorher_nachher`).

## Nicht modelliert

* § 4 Abs 4 (Verfahren nach der NÖ BO 2014), § 5 (Beilagen, Vorprüfung), § 6 Abs 3 und 4 (Anlagenbuch, nachgereichte
  Unterlagen).
* § 20 Abs 2 und die übrigen Absätze des § 20 außer Abs 1.
* § 12 Abs 1, 4, 5 und 6 (Zuständigkeit, Verzeichnis, Entgelt, Gleichhaltung), § 17 bis § 19.
* Ob § 1 oder Bundesrecht den Vollzug für Betriebsanlagen sonst ausschließt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6, 12, 15, 20 NÖ Aufzugsordnung 2016 (Bewilligung, Abnahme, Betriebsanlagen, Inspektionsstellen) | `bewilligungspflichtig`, `betriebsregelnGelten`, `betriebsanlage_vorher_nachher`

namespace AustrianLawLean.NOeAufzO.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Inkrafttreten (§ 21 Abs 1). -/
def inKraft : Datum := ⟨2017, 3, 1⟩

/-- Inkrafttreten der §§ 4 Abs 4, 12 und 15 in der Fassung LGBl. Nr. 104/2025 (§ 21 Abs 4). -/
def novelle2026 : Datum := ⟨2026, 1, 1⟩

/-! ## Bewilligung (§§ 4 Abs 1 und 2, 15) -/

/-- Was mit der Anlage geschieht. -/
inductive Vorhaben where
  | einbau
  /-- § 4 Abs 2: Änderung mit ihren Merkmalen: Anzahl oder Lage der Halte- oder Ladestellen eines Aufzugs, Eignung zur
      Beeinflussung der Stand- oder Betriebssicherheit oder des Brandschutzes, Verwendungszweck; `verordnung`: eine Ziffer der
      Aufzugstechnikverordnung 2017 (§ 6 Abs 1 oder § 7 Abs 1) trifft zu. -/
  | aenderung (haltestellen : Bool) (sicherheit : Wertung) (verwendungszweck verordnung : Bool)
  deriving DecidableEq, Repr

/-- § 4 Abs 1 bis 3: ob das Vorhaben an sich bewilligungspflichtig ist. -/
def nachP4 : Vorhaben → Wertung
  | .einbau => .ja
  | .aenderung h s v vo => Wertung.oder (Wertung.ofBool (h || v || vo)) s

/-- § 4 Abs 1 und 2 mit § 15 Abs 1: Seit 2026 brauchen Anlagen in gewerblichen Betriebsanlagen keine Bewilligung. `none` vor dem
    1. März 2017. -/
def bewilligungspflichtig (tag : Datum) (betriebsanlage : Bool) (v : Vorhaben) : Option Wertung :=
  if tag.lt inKraft then none
  else some (if betriebsanlage && !tag.lt novelle2026 then .nein else nachP4 v)

/-- § 15 (bis 2025: Ausschluss von § 3 Abs 5 und §§ 7 bis 11; seit 2026 nicht mehr): Gelten die Regeln über Überprüfung, sicherheitstechnische
    Prüfung, Betreuung und Sperre? Für Betriebsanlagen seit 2026 `offen`: Der Ausschluss steht nicht mehr im Text, ob Gewerberecht
    vorgeht, ist nicht geprüft. `none` vor dem 1. März 2017. -/
def betriebsregelnGelten (tag : Datum) (betriebsanlage : Bool) : Option Wertung :=
  if tag.lt inKraft then none
  else some (if !betriebsanlage then .ja else if tag.lt novelle2026 then .nein else .offen)

/-- § 15 Abs 2: Eine nach Gewerberecht betriebene Anlage gilt als bewilligt, wenn die Anwendbarkeit der gewerberechtlichen
    Bestimmungen endet oder erloschen ist. `none`: die Fassung enthält den Satz noch nicht (vor 2026). -/
def giltAlsBewilligt (tag : Datum) (entsprechendBetrieben gewerberechtBeendet : Bool) : Option Bool :=
  if tag.lt novelle2026 then none else some (entsprechendBetrieben && gewerberechtBeendet)

/-! ## Abnahmeprüfung (§ 6 Abs 1 und 2) -/

/-- Verlauf der Abnahmeprüfung. -/
inductive Abnahme where
  /-- Abs 1: ein betriebsgefährdender Mangel: unterbrechen, bis er behoben ist. -/
  | unterbrochen
  /-- Abs 2: Gutachten über die Abnahmeprüfung. -/
  | gutachten
  /-- Abs 2: nicht bewilligungsgemäß oder nicht mängelfrei, kein Gutachten. -/
  | keinGutachten
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 2. `gefaehrdenderMangel`: ein festgestellter, noch nicht behobener Mangel, der die Betriebssicherheit
    gefährdet. Geringfügige Abweichungen mit nachgereichten, geprüften Unterlagen (§ 6 Abs 4) zählen bei der Eingabe als
    bewilligungsgemäß (Lesart). -/
def abnahme (tag : Datum) (gefaehrdenderMangel bewilligungsgemaess maengelfrei : Bool) : Option Abnahme :=
  if tag.lt inKraft then none
  else some (if gefaehrdenderMangel then .unterbrochen
    else if bewilligungsgemaess && maengelfrei then .gutachten else .keinGutachten)

/-! ## Inspektionsstellen (§ 12 Abs 7 und 8) -/

/-- § 12 Abs 7: von Bau-, Instandhaltungs- und Betreuungsunternehmen verschieden und nicht wirtschaftlich abhängig,
    insbesondere in keinem Dienst- oder Organschaftsverhältnis. -/
def inspektionsstelleUnabhaengig (dieselbeUnternehmung abhaengig dienstOderOrgan : Bool) : Bool :=
  !dieselbeUnternehmung && !abhaengig && !dienstOderOrgan

/-- § 12 Abs 8 Satz 1: Widerruf bei wiederholtem Pflichtverstoß oder mangelnder Sachkunde. -/
def inspektionsstelleWiderruf (tag : Datum) (wiederholtVerstossen nichtSachkundig : Bool) : Option Bool :=
  if tag.lt novelle2026 then none else some (wiederholtVerstossen || nichtSachkundig)

/-- § 12 Abs 8 Z 1 bis 4: die Bestellung endet. -/
structure Stelle where
  /-- Z 1: Berechtigung zurückgelegt oder verloren. -/
  berechtigungWeg : Bool
  /-- Z 3: Akkreditierung abgelaufen oder aufgehoben. -/
  akkreditierungWeg : Bool
  /-- Z 4: Akkreditierung zurückgelegt. -/
  akkreditierungZurueckgelegt : Bool
  /-- Z 2 und 4: Tag, an dem die Funktion zuletzt ausgeübt wurde. -/
  zuletztAusgeuebt : Datum

/-- § 12 Abs 8 Satz 2: das Ende der Bestellung durch die Landesregierung. Für Z 2 und Z 4 wird ein gemeinsamer Tag der
    letzten Ausübung angenommen. -/
def bestellungEndet (tag : Datum) (s : Stelle) : Option Bool :=
  if tag.lt novelle2026 then none
  else some (s.berechtigungWeg || s.akkreditierungWeg || s.akkreditierungZurueckgelegt
    || (s.zuletztAusgeuebt.plusJahre 2).lt tag)

/-! ## Übergang (§ 20) -/

/-- § 20 Abs 1: Am 1. März 2017 anhängige Verfahren sind nach der bisherigen Rechtslage zu Ende zu führen. -/
def altesRecht (antrag : Datum) (anhaengigAm2017 : Bool) : Bool := antrag.lt inKraft && anhaengigAm2017

/-! ## Sätze -/

/-- § 15: Bis Ende 2025 brauchte eine Anlage in einer Betriebsanlage die Bewilligung, ohne den Prüf- und Sperrregeln zu
    unterliegen; seit 2026 braucht sie keine, und ob die Regeln gelten, bleibt `offen`. -/
theorem betriebsanlage_vorher_nachher (t u : Datum) (ht : t.lt inKraft = false) (htn : t.lt novelle2026 = true)
    (hu : u.lt inKraft = false) (hun : u.lt novelle2026 = false) :
    bewilligungspflichtig t true .einbau = some .ja ∧ betriebsregelnGelten t true = some .nein ∧
    bewilligungspflichtig u true .einbau = some .nein ∧ betriebsregelnGelten u true = some .offen := by
  simp [bewilligungspflichtig, betriebsregelnGelten, ht, htn, hu, hun, nachP4]

/-- § 15: Außerhalb von Betriebsanlagen ändert die Novelle nichts. -/
theorem ohne_betriebsanlage_unveraendert (t : Datum) (v : Vorhaben) (ht : t.lt inKraft = false) :
    bewilligungspflichtig t false v = some (nachP4 v) ∧ betriebsregelnGelten t false = some .ja := by
  simp [bewilligungspflichtig, betriebsregelnGelten, ht]

/-- § 6 Abs 1 und 2: Ein gefährdender Mangel schließt das Gutachten aus. -/
theorem mangel_kein_gutachten (t : Datum) (b m : Bool) : abnahme t true b m ≠ some .gutachten := by
  unfold abnahme
  split <;> simp

/-! ## Beispiele -/

example : bewilligungspflichtig ⟨2027, 1, 1⟩ false .einbau = some .ja := by decide
example : bewilligungspflichtig ⟨2025, 12, 31⟩ true .einbau = some .ja := by decide
example : bewilligungspflichtig ⟨2026, 1, 1⟩ true .einbau = some .nein := by decide
example : bewilligungspflichtig ⟨2027, 1, 1⟩ false (.aenderung false .offen false false) = some .offen := by decide
example : bewilligungspflichtig ⟨2027, 1, 1⟩ false (.aenderung true .nein false false) = some .ja := by decide
example : bewilligungspflichtig ⟨2027, 1, 1⟩ false (.aenderung false .nein false false) = some .nein := by decide
example : bewilligungspflichtig ⟨2027, 1, 1⟩ false (.aenderung false .nein true false) = some .ja := by decide
example : bewilligungspflichtig ⟨2027, 1, 1⟩ false (.aenderung false .nein false true) = some .ja := by decide
example : bewilligungspflichtig ⟨2017, 2, 28⟩ false .einbau = none := by decide
example : betriebsregelnGelten ⟨2025, 12, 31⟩ true = some .nein := by decide
example : betriebsregelnGelten ⟨2026, 1, 1⟩ true = some .offen := by decide
example : betriebsregelnGelten ⟨2025, 12, 31⟩ false = some .ja := by decide
example : giltAlsBewilligt ⟨2027, 1, 1⟩ true true = some true := by decide
example : giltAlsBewilligt ⟨2027, 1, 1⟩ true false = some false := by decide
example : giltAlsBewilligt ⟨2027, 1, 1⟩ false true = some false := by decide
example : giltAlsBewilligt ⟨2025, 1, 1⟩ true true = none := by decide
example : abnahme ⟨2027, 1, 1⟩ false true true = some .gutachten := by decide
example : abnahme ⟨2027, 1, 1⟩ false false true = some .keinGutachten := by decide
example : abnahme ⟨2027, 1, 1⟩ false true false = some .keinGutachten := by decide
example : abnahme ⟨2027, 1, 1⟩ true true true = some .unterbrochen := by decide
example : inspektionsstelleUnabhaengig false false false = true := by decide
example : inspektionsstelleUnabhaengig true false false = false := by decide
example : inspektionsstelleUnabhaengig false true false = false := by decide
example : inspektionsstelleUnabhaengig false false true = false := by decide
example : inspektionsstelleWiderruf ⟨2027, 1, 1⟩ false true = some true := by decide
example : inspektionsstelleWiderruf ⟨2027, 1, 1⟩ false false = some false := by decide
example : bestellungEndet ⟨2028, 5, 1⟩ ⟨false, false, false, ⟨2026, 5, 1⟩⟩ = some false := by decide +kernel
example : bestellungEndet ⟨2028, 5, 2⟩ ⟨false, false, false, ⟨2026, 5, 1⟩⟩ = some true := by decide +kernel
example : bestellungEndet ⟨2027, 1, 1⟩ ⟨true, false, false, ⟨2026, 5, 1⟩⟩ = some true := by decide +kernel
example : bestellungEndet ⟨2027, 1, 1⟩ ⟨false, true, false, ⟨2026, 5, 1⟩⟩ = some true := by decide +kernel
example : bestellungEndet ⟨2027, 1, 1⟩ ⟨false, false, true, ⟨2026, 5, 1⟩⟩ = some true := by decide +kernel
example : altesRecht ⟨2017, 2, 1⟩ true = true := by decide
example : altesRecht ⟨2017, 3, 1⟩ true = false := by decide

end AustrianLawLean.NOeAufzO.Verfahren
