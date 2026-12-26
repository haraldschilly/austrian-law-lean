import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Veranstaltungsgesetz: Veranstalter, Verlässlichkeit, Betriebsstätte, Untersagung (§§ 3, 7, 8, 8a, 10, 12)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 25. Dezember 2026, Gesetzesnummer 20000630. Dokumentnummern:
§ 3 `LNO40070617` (ab 30. Jänner 2024), § 7 `LNO40052137` und § 8 `LNO40052138` (ab 18. November 2020), § 8a `LNO40020162`
(ab 8. Juni 2016), § 10 `LNO40082642` (ab 1. Jänner 2026), § 12 `LNO40005254` (ab 1. Jänner 2015). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 3 Abs 2: „Der Veranstalter muss volljährig, entscheidungsfähig und verlässlich sein.“
§ 3 Abs 4: Die Veranstaltung ist sofort zu unterbrechen, abzubrechen oder abzusagen, wenn er erkennt, dass „das Leben oder die
Gesundheit von Menschen oder die Sicherheit von Sachen gefährdet wird“; Abs 5 schließt Z 2 (unzumutbare Belästigung) aus, wenn
bei Veranstaltungen „auf öffentlichem Gut oder bei Veranstaltungen, bei denen die Höchstzahl der Besucher […] 10.000 Personen
übersteigt“, „in der Anmeldung das überwiegende Vorliegen der nachfolgenden Kriterien nachgewiesen“ ist.

§ 7 Abs 4: Die Verlässlichkeit fehlt jedenfalls bei Verurteilung „zu einer drei Monate übersteigenden Freiheitsstrafe oder zu
einer Geldstrafe von mehr als 180 Tagsätzen“, noch nicht getilgt, oder wenn „innerhalb der letzten fünf Jahre mindestens drei
Mal“ rechtskräftig bestraft „und jeweils nach der Art der strafbaren Handlung ein Missbrauch bei der Durchführung von
Veranstaltungen zu befürchten ist“.
§ 7 Abs 5: Mit aufrechter Bewilligung eines anderen Bundeslandes „hat die Verlässlichkeitsprüfung zu entfallen“.
§ 8 Abs 5: Bewilligung zur Tanzschulleitung, wenn „volljährig, entscheidungsfähig, verlässlich und Tanzlehrer“ sowie „eine
mindestens dreijährige berufsmäßige Verwendung in einer Tanzschule“.
§ 10 Abs 2: keine Bewilligung der Betriebsstätte u. a., wenn sie „bereits innerhalb der letzten fünf Jahre von der zuständigen
Behörde für gleichartige Veranstaltungen bewilligt wurden“.
§ 12 Abs 1: „Die Behörde kann Veranstaltungen untersagen oder abbrechen, wenn“ (Z 1 bis 6).

## Geltungsbeginn

§ 3 in dieser Fassung seit 30. Jänner 2024, §§ 7 und 8 seit 18. November 2020, § 10 seit 1. Jänner 2026 (LGBl. Nr. 104/2025),
§ 12 seit 1. Jänner 2015. Die Funktionen liefern für frühere Tage `none`. Die frühere Fassung von § 10 (`LNO40070627`) enthielt
in Abs 3 noch Filmvorführungen auf Projektionsflächen über 9 m²; dieses Merkmal ist heute nicht mehr modelliert.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (`ris.py judikatur "VeranstaltungsG NÖ"`, Vwgh und Lvwg).

* **VwGH 27. 5. 2009, 2007/05/0180** (`ECLI:AT:VWGH:2009:2007050180.X01`), zu § 12 Abs 1 Z 1 und § 6 (damalige Fassung):
  »Keinesfalls ist es aber möglich, die Vorlage von Unterlagen, die bereits im Zeitpunkt der Anmeldung vorliegen oder
  rechtzeitig nachgebracht werden müssten, als Auflage vorzuschreiben.«
* **LVwG NÖ 10. 4. 2026, LVwG-S-646/001-2026** (`ECLI:AT:LVWGNI:2026:LVwG.S.646.001.2026`), zu § 3 Abs 4 Z 2: »Dem
  Gesetzestext (§ 3 Abs 4 Z 2 NÖ Veranstaltungsgesetz) ist ein Automatismus zwischen einer nicht angemeldeten Veranstaltung und
  einer unzumutbaren Lärmbelästigung nicht zu entnehmen«. Das Modell führt die Belästigung als Wertung.

## Befunde

* **Nicht jedes „kann“ ist eine Pflicht:** Ein Untersagungsgrund nach § 12 gibt eine Befugnis; ohne Grund darf nicht untersagt
  werden (`untersagung_ohne_grund`, `untersagung_jeder_grund`).
* **Die Nachreichung rettet nur die Anmeldung:** Sie beseitigt Z 1, keinen anderen Grund (`nachreichung_heilt_nur_z1`).
* **Lärm- und Geruchspflicht entfällt mit Nachweis auf öffentlichem Gut oder über 10 000 Besuchern:** Die Gefährdungspflicht bleibt
  (`ausschluss_nur_z2`).
* **Genau 10 000 Besucher genügen nicht,** auf privatem Grund braucht es mehr (`noe_abs5_grenze`).
* **Drei Monate Haft oder 180 Tagsätze nehmen die Verlässlichkeit noch nicht jedenfalls;** eine höhere Strafe tut es, auch ohne
  befürchteten Missbrauch (`verlaesslich_grenzen`).

## Annahmen und Lesarten

1. Die Verlässlichkeit nach § 3 Abs 2 definiert das Gesetz für die Anmeldung nicht näher; `verlaesslich7` bildet nur § 7 Abs 4
   (Umherziehen) ab.
2. ‚Mindestens drei Mal und Missbrauch zu befürchten‘: beides nötig; die Zahl ist die der rechtskräftigen Bestrafungen
   innerhalb der letzten fünf Jahre. ‚Jeweils nach der Art der strafbaren Handlung ein Missbrauch … zu befürchten ist‘ steht im
   RIS-HTML von `LNO40052137` innerhalb der Z 2 (Auszeichnung `AufzaehlungE1`, kein Schlussteil); es gilt nicht für die Z 1, die
   mit ‚oder‘ abschließt.
3. § 3 Abs 5: „überwiegendes Vorliegen“ der fünf Kriterien ist eine Wertung der Behörde.
4. § 12: „kann“ ist eine Befugnis; das Modell beantwortet nur, ob die Behörde darf, nie, ob sie muss.
5. § 10 Abs 2 Z 2: „innerhalb der letzten fünf Jahre“ zählt ab dem Tag der früheren Bewilligung bis einschließlich des Jahrestags.

## Nicht modelliert

* § 3 Abs 1 und 6 (Veranstalterbegriff, Verantwortlichkeit; die Anwesenheit nach Abs 3 in `NOeVAG.Betrieb`), § 7 Abs 1, 2, 6, 7.
* § 8 Abs 1 bis 4, 6 bis 10 und § 8a im Übrigen; § 8b, § 8c, § 17a.
* § 10 Abs 4 bis 6 (Verfahren, dingliche Wirkung, Verordnung); die Zuständigkeit für die Bewilligung der Stätte (Abs 3 und 3a)
  steht in `NOeVAG.Betrieb.staetteBehoerde` und `technikBehoerde`.
* § 12 Abs 2 bis 5 (Ankündigungsverbot, Zustellung, Sofortmaßnahmen, Befolgungspflicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 7, 8, 8a, 10, 12 NÖ Veranstaltungsgesetz | `unterbrechungspflicht`, `untersagungZulaessig`, `verlaesslich7`, `staetteBewilligungsfrei`

namespace AustrianLawLean.NOeVAG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

/-- § 3 in der geltenden Fassung. -/
def inKraft3 : Datum := ⟨2024, 1, 30⟩
/-- §§ 7 und 8. -/
def inKraft78 : Datum := ⟨2020, 11, 18⟩
/-- § 10 in der geltenden Fassung. -/
def inKraft10 : Datum := ⟨2026, 1, 1⟩
/-- § 12. -/
def inKraft12 : Datum := ⟨2015, 1, 1⟩

/-! ## § 3 Abs 2: Veranstalter -/

/-- Persönliche Voraussetzungen einer natürlichen Person. -/
structure Person where
  volljaehrig : Bool
  entscheidungsfaehig : Wertung
  verlaesslich : Wertung

/-- § 3 Abs 2 Satz 1: die Person erfüllt die Voraussetzungen. -/
def erfuellt (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool p.volljaehrig) (Wertung.und p.entscheidungsfaehig p.verlaesslich)

/-- § 3 Abs 2: Ist der Veranstalter eine juristische Person oder eingetragene Personengesellschaft, müssen alle zur Vertretung
nach außen Berufenen die Voraussetzungen erfüllen. `vertreter = none` heißt natürliche Person. `none` vor dem 30. Jänner 2024. -/
def veranstalterTauglich (selbst : Person) (vertreter : Option (List Person)) (tag : Datum) : Option Wertung :=
  if gilt inKraft3 tag then
    some (match vertreter with
    | none => erfuellt selbst
    | some [] => .offen
    | some l => l.foldr (fun p acc => Wertung.und (erfuellt p) acc) .ja)
  else none

/-- § 3 Abs 2 Satz 2: Ein einziger nicht volljähriger Vertreter schadet. -/
theorem ein_vertreter_schadet :
    veranstalterTauglich ⟨true, .ja, .ja⟩ (some [⟨true, .ja, .ja⟩, ⟨false, .ja, .ja⟩]) ⟨2027, 1, 1⟩ = some .nein ∧
      veranstalterTauglich ⟨false, .nein, .nein⟩ (some [⟨true, .ja, .ja⟩]) ⟨2027, 1, 1⟩ = some .ja ∧
      veranstalterTauglich ⟨true, .ja, .offen⟩ none ⟨2027, 1, 1⟩ = some .offen ∧
      veranstalterTauglich ⟨true, .ja, .ja⟩ (some []) ⟨2027, 1, 1⟩ = some .offen ∧
      veranstalterTauglich ⟨true, .ja, .ja⟩ none ⟨2024, 1, 29⟩ = none := by
  decide

/-! ## § 3 Abs 4 und 5: Pflicht zur Unterbrechung -/

/-- Was der Veranstalter erkennt (§ 3 Abs 4 Z 1 bis 4). -/
structure Wahrnehmung where
  /-- Z 1: Leben, Gesundheit oder Sachen gefährdet. -/
  gefaehrdung : Wertung
  /-- Z 2: unzumutbare Belästigung anderer (Lärm, Geruch, Rauch, Staub, Abgase, Licht). -/
  unzumutbareBelaestigung : Wertung
  /-- Z 3: Gefährdung der öffentlichen Ruhe, Ordnung und Sicherheit zu erwarten. -/
  ruheOrdnung : Wertung
  /-- Z 4: § 18 NÖ Jugendgesetz nicht eingehalten. -/
  jugendschutzVerletzt : Wertung

/-- § 3 Abs 5: Lage der Stätte und Nachweis. -/
structure Grossstaette where
  oeffentlichesGut : Bool
  /-- Höchstzahl der gleichzeitigen Besucher. -/
  hoechstzahl : Nat
  /-- Überwiegendes Vorliegen der Kriterien lit a bis e in der Anmeldung nachgewiesen. -/
  nachgewiesen : Wertung

/-- § 3 Abs 5: Gilt der Ausschluss der Z 2? -/
def ausschlussZ2 (g : Grossstaette) : Wertung :=
  Wertung.und (Wertung.ofBool (g.oeffentlichesGut || decide (10000 < g.hoechstzahl))) g.nachgewiesen

/-- § 3 Abs 4 und 5: Ist sofort zu unterbrechen, abzubrechen oder abzusagen? `none` vor dem 30. Jänner 2024. -/
def unterbrechungspflicht (w : Wahrnehmung) (g : Grossstaette) (tag : Datum) : Option Wertung :=
  if gilt inKraft3 tag then
    some (Wertung.oder w.gefaehrdung
      (Wertung.oder (Wertung.und w.unzumutbareBelaestigung (Wertung.nicht (ausschlussZ2 g)))
        (Wertung.oder w.ruheOrdnung w.jugendschutzVerletzt)))
  else none

/-- § 3 Abs 4 Z 1: Eine erkannte Gefährdung verpflichtet immer, auch auf der nachgewiesenen Großstätte. -/
theorem gefaehrdung_immer (w : Wahrnehmung) (g : Grossstaette) (tag : Datum) (h : gilt inKraft3 tag = true)
    (hg : w.gefaehrdung = .ja) : unterbrechungspflicht w g tag = some .ja := by
  simp [unterbrechungspflicht, h, hg, Wertung.oder]

example : unterbrechungspflicht ⟨.ja, .nein, .nein, .nein⟩ ⟨true, 20000, .ja⟩ ⟨2027, 1, 1⟩ = some .ja :=
  gefaehrdung_immer _ _ _ (by decide) rfl

/-- § 3 Abs 5: Bei nachgewiesener Großstätte verpflichtet eine unzumutbare Belästigung allein nicht; ohne Nachweis schon. -/
theorem ausschluss_nur_z2 :
    unterbrechungspflicht ⟨.nein, .ja, .nein, .nein⟩ ⟨true, 500, .ja⟩ ⟨2027, 1, 1⟩ = some .nein ∧
      unterbrechungspflicht ⟨.nein, .ja, .nein, .nein⟩ ⟨true, 500, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      unterbrechungspflicht ⟨.nein, .ja, .nein, .nein⟩ ⟨true, 500, .offen⟩ ⟨2027, 1, 1⟩ = some .offen ∧
      unterbrechungspflicht ⟨.nein, .nein, .ja, .nein⟩ ⟨true, 500, .ja⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      unterbrechungspflicht ⟨.nein, .nein, .nein, .ja⟩ ⟨true, 500, .ja⟩ ⟨2027, 1, 1⟩ = some .ja := by
  decide

/-- § 3 Abs 5: Auf privatem Grund braucht es mehr als 10 000 Besucher. -/
theorem noe_abs5_grenze :
    ausschlussZ2 ⟨false, 10000, .ja⟩ = .nein ∧ ausschlussZ2 ⟨false, 10001, .ja⟩ = .ja ∧
      ausschlussZ2 ⟨true, 0, .ja⟩ = .ja := by
  decide

/-! ## § 7 Abs 4 und 5: Verlässlichkeit beim Umherziehen -/

/-- Tatsachen zu einer Person. -/
structure Vorstrafen where
  /-- Höchste noch nicht getilgte Freiheitsstrafe in Monaten (0, wenn keine); angebrochene Monate aufgerundet. -/
  freiheitsstrafeMonate : Nat
  /-- Höchste noch nicht getilgte Geldstrafe in Tagsätzen (0, wenn keine). -/
  geldstrafeTagsaetze : Nat
  /-- Zahl der rechtskräftigen einschlägigen Bestrafungen innerhalb der letzten fünf Jahre. -/
  bestrafungenFuenfJahre : Nat
  /-- Missbrauch nach der Art der Handlungen zu befürchten. -/
  missbrauchZuBefuerchten : Wertung
  /-- Verlässlichkeit im Übrigen: § 7 Abs 4 nennt nur, wann sie „jedenfalls“ fehlt. -/
  sonstVerlaesslich : Wertung

/-- § 7 Abs 4 und 5: verlässlich? Die Gründe des Abs 4 schließen die Verlässlichkeit jedenfalls aus; liegt keiner vor,
entscheidet die Wertung im Übrigen. Mit aufrechter Bewilligung eines anderen Bundeslandes entfällt die Prüfung (Ergebnis
`ja`). `none` vor dem 18. November 2020. -/
def verlaesslich7 (v : Vorstrafen) (bewilligungAnderesLand : Bool) (tag : Datum) : Option Wertung :=
  if gilt inKraft78 tag then
    some (if bewilligungAnderesLand then .ja
      else Wertung.und
        (Wertung.ofBool (decide (v.freiheitsstrafeMonate ≤ 3) && decide (v.geldstrafeTagsaetze ≤ 180)))
        (Wertung.und
          (Wertung.nicht (Wertung.und (Wertung.ofBool (decide (3 ≤ v.bestrafungenFuenfJahre))) v.missbrauchZuBefuerchten))
          v.sonstVerlaesslich))
  else none

/-- § 7 Abs 4: drei Monate und 180 Tagsätze sind nicht „übersteigend“; vier Monate, 181 Tagsätze oder drei Bestrafungen mit
Missbrauchsgefahr nehmen die Verlässlichkeit jedenfalls; die Verurteilung tut es auch ohne befürchteten Missbrauch (Annahme 2).
Ohne diese Gründe folgt noch kein Ja. -/
theorem verlaesslich_grenzen :
    verlaesslich7 ⟨3, 180, 2, .ja, .ja⟩ false ⟨2027, 1, 1⟩ = some .ja ∧
      verlaesslich7 ⟨4, 0, 0, .ja, .ja⟩ false ⟨2027, 1, 1⟩ = some .nein ∧
      verlaesslich7 ⟨4, 0, 0, .nein, .ja⟩ false ⟨2027, 1, 1⟩ = some .nein ∧
      verlaesslich7 ⟨0, 181, 0, .ja, .ja⟩ false ⟨2027, 1, 1⟩ = some .nein ∧
      verlaesslich7 ⟨0, 181, 0, .nein, .ja⟩ false ⟨2027, 1, 1⟩ = some .nein ∧
      verlaesslich7 ⟨0, 0, 3, .ja, .ja⟩ false ⟨2027, 1, 1⟩ = some .nein ∧
      verlaesslich7 ⟨0, 0, 3, .nein, .ja⟩ false ⟨2027, 1, 1⟩ = some .ja ∧
      verlaesslich7 ⟨0, 0, 3, .offen, .ja⟩ false ⟨2027, 1, 1⟩ = some .offen ∧
      verlaesslich7 ⟨0, 0, 0, .nein, .offen⟩ false ⟨2027, 1, 1⟩ = some .offen ∧
      verlaesslich7 ⟨0, 0, 0, .nein, .ja⟩ false ⟨2020, 11, 17⟩ = none := by
  decide

/-- § 7 Abs 5: Die Bewilligung eines anderen Landes erspart die Prüfung auch bei Vorstrafen. -/
theorem anderes_bundesland (v : Vorstrafen) (tag : Datum) (h : gilt inKraft78 tag = true) :
    verlaesslich7 v true tag = some .ja := by
  simp [verlaesslich7, h]

example : verlaesslich7 ⟨12, 300, 5, .ja, .nein⟩ true ⟨2027, 1, 1⟩ = some .ja := anderes_bundesland _ _ (by decide)

/-! ## § 8 Abs 5: Tanzschulleitung -/

/-- Bewerber um die Bewilligung zur Tanzschulleitung. -/
structure Tanzschulbewerber where
  person : Person
  tanzlehrer : Bool
  /-- Monate berufsmäßiger Verwendung in einer Tanzschule. -/
  verwendungMonate : Nat

/-- § 8 Abs 5: die Bewilligung ist zu erteilen; `none` vor dem 18. November 2020. -/
def tanzschulleitung (b : Tanzschulbewerber) (tag : Datum) : Option Wertung :=
  if gilt inKraft78 tag then
    some (Wertung.und (erfuellt b.person) (Wertung.ofBool (b.tanzlehrer && decide (36 ≤ b.verwendungMonate))))
  else none

/-- § 8 Abs 5: 36 Monate genügen, 35 nicht; ohne Tanzlehrereigenschaft hilft auch längere Verwendung nicht. -/
theorem tanzschule_grenze :
    tanzschulleitung ⟨⟨true, .ja, .ja⟩, true, 36⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      tanzschulleitung ⟨⟨true, .ja, .ja⟩, true, 35⟩ ⟨2027, 1, 1⟩ = some .nein ∧
      tanzschulleitung ⟨⟨true, .ja, .ja⟩, false, 120⟩ ⟨2027, 1, 1⟩ = some .nein ∧
      tanzschulleitung ⟨⟨true, .offen, .ja⟩, true, 36⟩ ⟨2027, 1, 1⟩ = some .offen := by
  decide

/-! ## § 8a Abs 5, 6, 7 und 11: Fristen der Anerkennung -/

/-- § 8a in der geltenden Fassung. -/
def inKraft8a : Datum := ⟨2016, 6, 8⟩

/-- § 8a Abs 5: Der Empfang ist „binnen eines Monats“ zu bestätigen; rechnerisches Ende. `none` für Tage vor dem 8. Juni 2016. -/
def empfangsbestaetigungBis (eingang : Datum) : Option Datum :=
  if gilt inKraft8a eingang then some (Datum.plusMonate eingang 1) else none

/-- § 8a Abs 6: Entscheidung „spätestens jedoch innerhalb von vier Monaten“; rechnerisches Ende. -/
def entscheidungBis (antrag : Datum) : Option Datum :=
  if gilt inKraft8a antrag then some (Datum.plusMonate antrag 4) else none

/-- § 8a Abs 11: Die Eignungsprüfung muss „spätestens sechs Monate“ nach der Auferlegung ablegbar sein. -/
def pruefungBis (auferlegung : Datum) : Option Datum :=
  if gilt inKraft8a auferlegung then some (Datum.plusMonate auferlegung 6) else none

/-- § 8a Abs 7: Ein Anpassungslehrgang von höchstens sechs Monaten darf vorgeschrieben werden, wenn die Ausbildung wesentlich
abweicht (Z 1) oder die Tätigkeit im Herkunftsstaat wesentliche Teile nicht umfasst (Z 2). Abs 9: Gleichen anerkannte
Berufspraxis oder lebenslanges Lernen den Unterschied ganz aus (`ganzAusgeglichen`), entfällt der Lehrgang; bei teilweisem
Ausgleich bestimmt die Verhältnismäßigkeit den Umfang (nicht modelliert). -/
def anpassungslehrgangZulaessig (unterschiedZ1oderZ2 ganzAusgeglichen : Wertung) (monate : Nat) (tag : Datum) : Option Wertung :=
  if gilt inKraft8a tag then
    some (Wertung.und (Wertung.und unterschiedZ1oderZ2 (Wertung.nicht ganzAusgeglichen)) (Wertung.ofBool (decide (monate ≤ 6))))
  else none

/-- § 8a: die Fristen am Monatsende (31. Jänner 2027): ein Monat endet am 28. Februar, vier am 31. Mai, sechs am 31. Juli;
sieben Monate Lehrgang sind nicht zulässig. -/
theorem anerkennung_fristen :
    empfangsbestaetigungBis ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ ∧ entscheidungBis ⟨2027, 1, 31⟩ = some ⟨2027, 5, 31⟩ ∧
      pruefungBis ⟨2027, 1, 31⟩ = some ⟨2027, 7, 31⟩ ∧ anpassungslehrgangZulaessig .ja .nein 6 ⟨2027, 1, 1⟩ = some .ja ∧
      anpassungslehrgangZulaessig .ja .nein 7 ⟨2027, 1, 1⟩ = some .nein ∧
      anpassungslehrgangZulaessig .nein .nein 6 ⟨2027, 1, 1⟩ = some .nein ∧
      anpassungslehrgangZulaessig .ja .ja 6 ⟨2027, 1, 1⟩ = some .nein ∧
      anpassungslehrgangZulaessig .ja .offen 6 ⟨2027, 1, 1⟩ = some .offen ∧ entscheidungBis ⟨2016, 6, 7⟩ = none := by
  decide +kernel

/-! ## § 10 Abs 2: bewilligungsfreie Betriebsstätten -/

/-- Grund der Bewilligungsfreiheit. -/
structure Staette where
  /-- Z 1: nach der NÖ Bauordnung 2014 bewilligt, der Verwendungszweck umfasst die Veranstaltungen. -/
  baubewilligtMitZweck : Bool
  /-- Z 2: Tag der letzten Bewilligung der zuständigen Behörde für gleichartige Veranstaltungen. -/
  bewilligtAm : Option Datum
  /-- Z 3: Zelt, mobile Einrichtung oder technisches Gerät mit Zertifikat einer akkreditierten Stelle. -/
  zertifiziert : Bool
  /-- Z 3 letzter Satz: aktuelle Bestätigung eines Fachkundigen; sie ersetzt das Zertifikat nur bei Zelten und mobilen
  Einrichtungen, nicht bei technischen Geräten. -/
  bestaetigungFuerZeltOderMobil : Bool
  /-- Z 3: Bewilligung der Behörde eines anderen Bundeslandes für die Veranstaltungsart. -/
  andersLandBewilligt : Bool

/-- § 10 Abs 2: keine Bewilligung nötig? `none` vor dem 1. Jänner 2026. -/
def staetteBewilligungsfrei (s : Staette) (tag : Datum) : Option Bool :=
  if gilt inKraft10 tag then
    let innerhalb : Bool := match s.bewilligtAm with
      | some d => Datum.le d tag && Datum.le tag (Datum.plusJahre d 5)
      | none => false
    some (s.baubewilligtMitZweck || innerhalb || s.zertifiziert || s.bestaetigungFuerZeltOderMobil || s.andersLandBewilligt)
  else none

/-- § 10 Abs 2 Z 2: Die Bewilligung vom 10. Juni 2023 trägt bis zum 10. Juni 2028, nicht mehr am 11. -/
theorem noe_fuenf_jahre_grenze :
    staetteBewilligungsfrei ⟨false, some ⟨2023, 6, 10⟩, false, false, false⟩ ⟨2028, 6, 10⟩ = some true ∧
      staetteBewilligungsfrei ⟨false, some ⟨2023, 6, 10⟩, false, false, false⟩ ⟨2028, 6, 11⟩ = some false ∧
      staetteBewilligungsfrei ⟨false, some ⟨2027, 6, 10⟩, false, false, false⟩ ⟨2027, 1, 1⟩ = some false ∧
      staetteBewilligungsfrei ⟨true, none, false, false, false⟩ ⟨2027, 1, 1⟩ = some true ∧
      staetteBewilligungsfrei ⟨false, none, true, false, false⟩ ⟨2027, 1, 1⟩ = some true ∧
      staetteBewilligungsfrei ⟨false, none, false, false, true⟩ ⟨2027, 1, 1⟩ = some true ∧
      staetteBewilligungsfrei ⟨false, none, false, false, false⟩ ⟨2027, 1, 1⟩ = some false ∧
      staetteBewilligungsfrei ⟨true, none, false, false, false⟩ ⟨2025, 12, 31⟩ = none := by
  decide +kernel

/-! ## § 12 Abs 1: Untersagung und Abbruch -/

/-- Gründe des § 12 Abs 1. -/
structure Gruende where
  /-- Z 1: unrichtige oder unvollständige Angaben (oder gar keine Anmeldung). -/
  anmeldungMangelhaft : Bool
  /-- Z 1: gar keine Anmeldung liegt vor. -/
  keineAnmeldung : Bool
  /-- Z 1: vollständig und rechtzeitig nachgereicht (`NOeVAG.Anzeige.nachreichungRechtzeitigAm`). -/
  rechtzeitigNachgereicht : Wertung
  /-- Z 2: Vorstrafen mit Missbrauchsgefahr (Verurteilung oder drei Bestrafungen). -/
  vorstrafen : Wertung
  /-- Z 3: Betriebsstätte entspricht nicht oder keine Genehmigung. -/
  staetteNichtInOrdnung : Wertung
  /-- Z 4: nach § 2 verboten. `NOeVAG.Geltung.verboten` prüft die Verordnung nach § 2 Abs 2 nicht; sie ist hier mit
  einzurechnen. -/
  verboten : Wertung
  /-- Z 5: Ansprechperson nicht anwesend, auffindbar oder beeinträchtigt. -/
  ansprechpersonAusfall : Wertung
  /-- Z 6: Angaben, Auflagen oder Maßnahmen nicht eingehalten. -/
  angabenNichtEingehalten : Wertung

/-- § 12 Abs 1 Z 1: Der Grund besteht, wenn nicht rechtzeitig nachgereicht. „Vollständig nachgereicht“ bezieht sich auf die
Angaben; ob eine ganz fehlende Anmeldung nachgeholt werden kann, ist offen (Lesart). -/
def z1 (g : Gruende) : Wertung :=
  if g.keineAnmeldung then
    Wertung.oder (Wertung.nicht g.rechtzeitigNachgereicht) .offen
  else Wertung.und (Wertung.ofBool g.anmeldungMangelhaft) (Wertung.nicht g.rechtzeitigNachgereicht)

/-- § 12 Abs 1: **darf** die Behörde untersagen oder abbrechen? `none` vor dem 1. Jänner 2015. -/
def untersagungZulaessig (g : Gruende) (tag : Datum) : Option Wertung :=
  if gilt inKraft12 tag then
    some (Wertung.oder (z1 g) (Wertung.oder g.vorstrafen (Wertung.oder g.staetteNichtInOrdnung
      (Wertung.oder g.verboten (Wertung.oder g.ansprechpersonAusfall g.angabenNichtEingehalten)))))
  else none

/-- § 12 Abs 1: Ohne einen der sechs Gründe darf nicht untersagt werden. -/
theorem untersagung_ohne_grund (g : Gruende) (tag : Datum) (h : gilt inKraft12 tag = true)
    (h1 : g.anmeldungMangelhaft = false) (h0 : g.keineAnmeldung = false) (h2 : g.vorstrafen = .nein) (h3 : g.staetteNichtInOrdnung = .nein)
    (h4 : g.verboten = .nein) (h5 : g.ansprechpersonAusfall = .nein) (h6 : g.angabenNichtEingehalten = .nein) :
    untersagungZulaessig g tag = some .nein := by
  cases hr : g.rechtzeitigNachgereicht <;>
    simp [untersagungZulaessig, z1, h, h0, h1, h2, h3, h4, h5, h6, hr, Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool]

example : untersagungZulaessig ⟨false, false, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .nein :=
  untersagung_ohne_grund _ _ (by decide) rfl rfl rfl rfl rfl rfl rfl

/-- § 12 Abs 1 Z 1: Die rechtzeitige Nachreichung beseitigt den Anmeldungsmangel, nicht aber ein Verbot nach § 2. -/
theorem nachreichung_heilt_nur_z1 :
    untersagungZulaessig ⟨true, false, .ja, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .nein ∧
      untersagungZulaessig ⟨true, false, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      untersagungZulaessig ⟨true, false, .offen, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .offen ∧
      untersagungZulaessig ⟨true, false, .ja, .nein, .nein, .ja, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja := by
  decide

/-- § 12 Abs 1 Z 1: Liegt gar keine Anmeldung vor, ist die Nachholung nicht sicher eine Heilung. -/
theorem fehlende_anmeldung :
    untersagungZulaessig ⟨false, true, .ja, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .offen ∧
      untersagungZulaessig ⟨false, true, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja := by
  decide

/-- § 12 Abs 1: Jeder der übrigen Gründe genügt allein. -/
theorem untersagung_jeder_grund :
    untersagungZulaessig ⟨false, false, .nein, .ja, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      untersagungZulaessig ⟨false, false, .nein, .nein, .ja, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      untersagungZulaessig ⟨false, false, .nein, .nein, .nein, .nein, .ja, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      untersagungZulaessig ⟨false, false, .nein, .nein, .nein, .nein, .nein, .ja⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      untersagungZulaessig ⟨false, false, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2014, 12, 31⟩ = none := by
  decide

end AustrianLawLean.NOeVAG.Verfahren
