import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.PStG.Zustaendigkeit

/-!
# Personenstandsgesetz 2013: Vornamen und Familienname im Personenstandsverfahren (§ 13, § 38 PStG; § 2 PStG-DV 2013)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. PStG 2013 § 13 (`NOR40258628`, seit 1. 1. 2024), § 38 (`NOR40258629`, seit 1. 1. 2024); Personenstandsgesetz-Durchführungsverordnung 2013
(PStG-DV 2013, Gesetzesnummer 20008627) § 2 (`NOR40258479`). Eine Abfrage mit `--datum 2028-01-01` liefert für alle 81 Bestimmungen des PStG dieselben Dokumentnummern; eine kundgemachte Fassung ab dem 1. 1. 2027 gibt es nicht.
Welcher Familienname einem Kind oder Ehegatten zusteht, regelt das ABGB (`ABGB/Name.lean`, §§ 93 bis 93c, 155 bis 157); dieses Modul betrifft das Verfahren vor der Personenstandsbehörde und die Namen im Personenstandsregister.

Zitate:
* **§ 13 Abs 1 PStG:** „Vor der Eintragung der Vornamen des Kindes haben die dazu berechtigten Personen schriftlich zu erklären, welche Vornamen sie dem Kind gegeben haben. Sind die Vornamen von den Eltern einvernehmlich zu
  geben, genügt die Erklärung eines Elternteiles, wenn darin versichert wird, dass der andere Elternteil damit einverstanden ist.“
* **§ 13 Abs 2 PStG:** „Bei Kindern des im § 35 Abs. 2 genannten Personenkreises darf zumindest der erste Vorname dem Geschlecht des Kindes nicht widersprechen; Bezeichnungen, die nicht als Vornamen gebräuchlich oder dem Wohl des Kindes abträglich sind, dürfen
  nicht eingetragen werden.“
* **§ 13 Abs 3 PStG:** „Stimmen die Erklärungen mehrerer zur Vornamensgebung berechtigter Personen nicht überein oder wurde innerhalb von 40 Tagen ab dem Zeitpunkt der Geburt bei der Personenstandsbehörde, die die Eintragung vornimmt, keine Erklärung abgegeben, hat die
  Personenstandsbehörde vor der Eintragung der Vornamen das Pflegschaftsgericht zu verständigen. Das gleiche gilt, wenn keine Vornamen oder solche gegeben werden, die nach Ansicht der Personenstandsbehörde als dem Abs. 2 widersprechend nicht eingetragen werden können.“
* **§ 13 Abs 4 PStG:** „Die Mutter ist berechtigt, den Vornamen ihres Kindes unter Verwendung der Funktion E-ID (§§ 4 ff E-GovG) zu bestimmen. Dasselbe gilt für den Vater oder anderen Elternteil, sofern auch diesem gemäß § 177 Abs. 1 ABGB die Obsorge zukommt.“
* **§ 38 Abs 2a PStG:** „Auf Verlangen einer Person im Sinne des § 35 Abs. 2 Z 1 bis 3 sind Namen, die aufgrund ausländischer Rechtsvorschriften nicht in Vor- und Familiennamen trennbar sind, vor dem Standesbeamten in öffentlicher Urkunde abweichend von Abs. 2 in der von der Person bestimmten
  Weise einzutragen. Beim Familiennamen dürfen aber höchstens zwei Teile verwendet werden.“
* **§ 38 Abs 4 und 5 PStG:** „(4) Ist für den Familiennamen einer Person oder der Person, von der der Familienname abgeleitet wird, oder für den Vornamen einer Person eine vom rechtmäßigen Familiennamen abweichende Schreibweise gebräuchlich geworden, ist auf ihren Antrag der Familienname oder Vorname in der
  gebräuchlich gewordenen Schreibweise einzutragen. Der Antrag bedarf der Zustimmung des Ehegatten, wenn dieser den gleichen Familiennamen führt. (5) Die Eintragung des Namens nach Abs. 4 ist für alle weiteren dieselbe Person betreffenden Eintragungen maßgebend. Das gleiche gilt für die Schreibweise des
  Familiennamens des Ehegatten, der dem Antrag nach Abs. 4 zugestimmt hat, und des zur Zeit der Eintragung minderjährigen Kindes, wenn es seinen Familiennamen vom Antragsteller ableitet.“
* **§ 38 Abs 6 PStG:** „Die Mutter ist berechtigt, den Familiennamen ihres Kindes bis zum vollendeten ersten Lebensjahr unter Verwendung der Funktion E ID (§§ 4 ff E-GovG) zu bestimmen. Dasselbe gilt für den Vater oder anderen Elternteil, sofern auch diesem gemäß § 177 Abs. 1 ABGB die Obsorge zukommt.“
* **§ 2 Abs 2 PStG-DV 2013:** „Die mit der Pflege und Erziehung betraute Person hat spätestens eine Woche nach der Geburt vorzulegen: 1. die Erklärung über die Vornamensgebung;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu „PStG 2013 §13“, „§38“ und „§38 Abs6“ beim VwGH und beim OGH (Justiz): jeweils 0 Treffer; zu § 38 zusätzlich keine Treffer beim VfGH. Rechtsprechung zur Vornamensgebung, zur Schreibweise und zur
Namensbestimmung mit E-ID wurde nicht gefunden; das Modell setzt den Wortlaut um.

## Annahmen (Lesart)

1. **Die 40 Tage (§ 13 Abs 3):** „Innerhalb von 40 Tagen ab dem Zeitpunkt der Geburt“ wird nach ganzen Tagen gerechnet: Am 40. Tag nach dem Geburtstag ist noch „innerhalb“, am 41. nicht mehr (`tage > 40`). Das PStG ordnet keine Fristberechnung an
   (vgl. `PStG/Anzeige.lean`, Annahme 1). Fällt das Ende der 40 Tage auf einen Samstag, Sonntag oder Feiertag, verlängert sich die Frist auf den nächstfolgenden Werktag (Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983; Quelle, VwGH 95/18/0786 und Vorbehalte in `PStG/Anzeige.lean`, Annahme 1; Issue #181, gelöst). `vornamen` zählt nur Tage seit der Geburt; die Verlängerung bildet `vornamenAmTag` mit Kalender ab (`vornamenFristLetzterTag`). Ob die Wochenfrist der PStG-DV (§ 2 Abs 2, ohne Rechtsfolge, `dvVorlagefristVersaeumt`) ebenso verlängert wird, ist nicht untersucht. Die Zählung „40 Tage ab dem Zeitpunkt der Geburt“ ist eine Lesart: Zählt der Geburtstag als erster Tag mit, wäre schon der 40. Tag nach der Geburt der 41. Tag, und das Gericht wäre einen Tag früher zu verständigen.
2. **„Bis zum vollendeten ersten Lebensjahr“ (§ 38 Abs 6):** Das Gesetz sagt nicht, ob die Bestimmung noch am ersten Geburtstag zulässig ist. Das Modell führt beide Lesarten als Parameter (`Lesart`): Nach der ersten ist das Lebensjahr vollendet, sobald der
   erste Geburtstag beginnt (`Lebensalter.vollendetAmAnfang`, § 902 Abs 2 und § 903 Satz 1 ABGB), die Bestimmung also bis zum Vortag des Geburtstags zulässig; nach der zweiten ist sie noch am ersten Geburtstag zulässig (Vollendung mit Ablauf des Geburtstags,
   `Lebensalter.vollendetNachAblauf`). Rechtsprechung dazu: keine.
3. **Mehrere Erklärende (§ 13 Abs 1):** „Einvernehmlich zu geben“ gilt für die Fälle, in denen mehrere Personen berechtigt sind. Es genügt die Erklärung beider (`beideErklaeren`) oder die eines Elternteils mit der Versicherung des Einverständnisses des anderen. Anders als § 156 Abs 1 ABGB für den
   Familiennamen nennt § 13 Abs 1 PStG nicht den Fall, dass das Einvernehmen nicht mit zumutbarem Aufwand zu erreichen ist (Wortlautunterschied; Rechtsprechung dazu: keine, offen).
4. **Verwendung des Geschlechts (§ 13 Abs 2):** Ob ein Vorname dem Geschlecht des Kindes widerspricht oder dem Kindeswohl abträglich ist, ist ein Werturteil der Behörde (`abs2Widerspruch`, Parameter).

## Befunde

* **Vornamen: erst nach 40 Tagen Gericht (`vornamen_40_tage_grenze`):** Gibt niemand eine Erklärung ab, wartet die Behörde 40 Tage ab der Geburt; am 41. Tag verständigt sie das Pflegschaftsgericht (Lesart der Zählung, Annahme 1). Die Durchführungsverordnung verlangt die Vorlage der Erklärung aber
  schon „spätestens eine Woche nach der Geburt“ (§ 2 Abs 2 Z 1 PStG-DV); zwischen dem 8. und dem 40. Tag ist die Frist der Verordnung versäumt, ohne dass das Gesetz das Gericht einschaltet (`zwischen_woche_und_40_tagen`). Die Verordnung knüpft an das Versäumnis keine Rechtsfolge. Das ist eine Abweichung der beiden Fristen, kein logischer Widerspruch: Die Verordnung regelt die Vorlage durch die mit Pflege und Erziehung betraute Person, das Gesetz den Zeitpunkt, ab dem die Behörde das Gericht verständigt; ob die kürzere Frist der Verordnung durch das Gesetz gedeckt ist, wurde nicht geprüft (nicht entschieden, kein Beleg in der Rechtsprechung).
* **Uneinigkeit geht an das Gericht (`vornamen_beispiele`):** Stimmen mehrere Erklärungen nicht überein, oder gibt es keine Vornamen oder solche, die die Behörde für unzulässig hält, wird das Pflegschaftsgericht verständigt, unabhängig von der Zeit.
* **Familienname mit E-ID bis zum ersten Lebensjahr (`eid_familienname_grenze`, `lesarten_eid_unterscheiden_sich`):** Die Mutter kann den Familiennamen des Kindes mit E-ID bestimmen, der Vater oder andere Elternteil nur mit Obsorge nach § 177 Abs 1 ABGB. Bei Geburt am 4. 12. 2026 ist das nach
  der ersten Lesart bis 3. 12. 2027 möglich, nach der zweiten auch noch am 4. 12. 2027.
* **Höchstens zwei Teile (`familienname_teile_grenze`):** Bei einem Namen, der nach ausländischem Recht nicht in Vor- und Familiennamen trennbar ist, dürfen beim Familiennamen höchstens zwei Teile verwendet werden (zwei ja, drei nein), und nur Personen des § 35 Abs 2 Z 1 bis 3 haben das Verlangen.
* **Schreibweise (`schreibweise_beispiele`, `schreibweise_wirkt_beispiele`):** Der Antrag, die gebräuchlich gewordene Schreibweise einzutragen, braucht die Zustimmung des Ehegatten, wenn er den gleichen Familiennamen führt; die Schreibweise gilt dann auch für ihn und für das zur Zeit der Eintragung minderjährige
  Kind, das seinen Familiennamen vom Antragsteller ableitet.

## Nicht modelliert

* Welche Vornamen zulässig sind (Abs 2: „gebräuchlich“, „dem Wohl des Kindes abträglich“), die Verständigung selbst und der Ablauf vor dem Pflegschaftsgericht (`ABGB/Obsorge.lean`), die Transliteration (Abs 1 bis 3 des § 38), die Namenserklärungen der Verlobten und der Ehegatten
  (`ABGB/Name.lean`, § 67 PStG), Namensänderungen nach dem Namensänderungsgesetz.
* Die Prüfung, ob die erklärende Person im ZPR als Elternteil eingetragen ist (§ 13 Abs 4 und § 38 Abs 6 letzter Satz), die E-ID selbst, Erklärungen vor dem Standesbeamten, die Belehrung der Eltern über die Namensführung (§ 3 PStG-DV).
* Die Abstammung und die Obsorge (wer „Elternteil“ ist und wem die Obsorge nach § 177 Abs 1 ABGB zukommt): Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PStG.Vornamen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.AVG.Fristen (Tag tagNr Kalender verschiebe maxVerschiebung kalender2026)
open AustrianLawLean.PStG.Zustaendigkeit (Person imPersonenkreis)

/-! ## Vornamensgebung (§ 13 PStG) -/

/-- § 13 Abs 3 PStG: Frist in Tagen ab dem Zeitpunkt der Geburt. -/
def vornamenFristTage : Nat := 40

/-- Der Sachverhalt der Vornamensgebung am Tag der Entscheidung der Behörde. -/
structure Vornamensfall where
  /-- Zahl der bei der Behörde abgegebenen Erklärungen (0: keine). -/
  erklaerungen : Nat
  /-- Bei mehreren Erklärungen: Sie stimmen überein. -/
  uebereinstimmend : Bool
  /-- Es wurden Vornamen gegeben (die Erklärung nennt Vornamen). -/
  vornamenGegeben : Bool
  /-- Die Behörde ist der Ansicht, dass die Vornamen dem Abs 2 widersprechen (nicht eingetragen werden können). -/
  abs2Widerspruch : Bool
  /-- Vergangene Tage seit dem Tag der Geburt (der Geburtstag ist Tag 0). -/
  tageSeitGeburt : Nat
  deriving DecidableEq, Repr

/-- Wie die Personenstandsbehörde vorgeht (§ 13 Abs 3 PStG). -/
inductive Vornamensgebung where
  /-- Die Vornamen sind einzutragen. -/
  | eintragen
  /-- Es liegt noch keine Erklärung vor, die 40 Tage sind nicht abgelaufen: die Behörde wartet. -/
  | abwarten
  /-- Die Behörde hat vor der Eintragung das Pflegschaftsgericht zu verständigen. -/
  | pflegschaftsgerichtVerstaendigen
  deriving DecidableEq, Repr

/-- § 13 Abs 3 PStG: Das Pflegschaftsgericht ist zu verständigen, wenn mehrere Erklärungen nicht übereinstimmen, oder wenn innerhalb von 40 Tagen ab der Geburt keine Erklärung abgegeben wurde,
    oder wenn keine Vornamen oder solche gegeben werden, die nach Ansicht der Behörde dem Abs 2 widersprechen (Annahme 1). -/
def vornamen (f : Vornamensfall) : Vornamensgebung :=
  if 2 ≤ f.erklaerungen && !f.uebereinstimmend then .pflegschaftsgerichtVerstaendigen
  else if f.erklaerungen == 0 then
    if vornamenFristTage < f.tageSeitGeburt then .pflegschaftsgerichtVerstaendigen else .abwarten
  else if !f.vornamenGegeben || f.abs2Widerspruch then .pflegschaftsgerichtVerstaendigen
  else .eintragen

/-- § 13 Abs 3 PStG: Letzter Tag der 40 Tage: Geburtstag plus 40 Tage, bei einem Samstag, Sonntag oder Feiertag des Kalenders `k` der nächstfolgende Tag, der keiner dieser Tage ist
    (Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen; Annahme 1, Issue #181). -/
def vornamenFristLetzterTag (k : Kalender) (geburt : Tag) : Tag :=
  verschiebe k maxVerschiebung (geburt + vornamenFristTage)

/-- § 13 Abs 3 PStG mit Verlängerung des Fristendes: `vornamen` für den Tag `heute` bei Geburt am Tag `geburt`. Die Zahl `tageSeitGeburt` des Sachverhalts wird ersetzt: Liegt `heute` nicht nach dem
    letzten Tag der Frist (`vornamenFristLetzterTag`), zählt die Frist als nicht abgelaufen. -/
def vornamenAmTag (k : Kalender) (geburt heute : Tag) (f : Vornamensfall) : Vornamensgebung :=
  vornamen { f with tageSeitGeburt := if heute ≤ vornamenFristLetzterTag k geburt then 0 else vornamenFristTage + 1 }

/-- § 13 Abs 1 Satz 2 PStG: Genügt die Erklärung bei Vornamen, die von den Eltern einvernehmlich zu geben sind? Beide Eltern erklären, oder ein Elternteil versichert das Einverständnis des anderen (Annahme 3). -/
def vornamenErklaerungGenuegt (beideErklaeren versichertEinverstanden : Bool) : Bool :=
  beideErklaeren || versichertEinverstanden

/-- § 2 Abs 2 Z 1 PStG-DV 2013: Die Erklärung über die Vornamensgebung ist spätestens eine Woche nach der Geburt vorzulegen: Die Frist der Verordnung ist überschritten, wenn mehr als sieben Tage verstrichen sind.
    Die Verordnung knüpft daran keine Rechtsfolge. -/
def dvVorlagefristVersaeumt (tageSeitGeburt : Nat) : Bool := decide (7 < tageSeitGeburt)

/-! ## Namensbestimmung mit E-ID (§ 13 Abs 4, § 38 Abs 6 PStG) -/

/-- Wer den Namen mit E-ID bestimmen will. -/
inductive Elternteil where
  /-- Die Mutter: immer berechtigt. -/
  | mutter
  /-- Der Vater oder andere Elternteil: berechtigt nur, wenn ihm gemäß § 177 Abs 1 ABGB auch die Obsorge zukommt (`obsorge`). -/
  | vaterOderAnderer (obsorge : Bool)
  deriving DecidableEq, Repr

/-- § 13 Abs 4, § 38 Abs 6 PStG: Wer ist zur Bestimmung mit E-ID berechtigt (ohne die Frist des § 38 Abs 6)? -/
def eidBerechtigt : Elternteil → Bool
  | .mutter => true
  | .vaterOderAnderer o => o

/-- Die zwei Lesarten von „bis zum vollendeten ersten Lebensjahr“ (Annahme 2). -/
inductive Lesart where
  /-- Zulässig bis zum Vortag des ersten Geburtstags (das Lebensjahr ist mit Beginn des Geburtstags vollendet). -/
  | bisVortagDesGeburtstags
  /-- Zulässig noch am ersten Geburtstag (das Lebensjahr ist erst mit dessen Ablauf vollendet). -/
  | einschliesslichGeburtstag
  deriving DecidableEq, Repr

/-- § 38 Abs 6 PStG: Ist die Frist bis zum vollendeten ersten Lebensjahr am Tag `heute` noch offen? -/
def eidFristOffen (l : Lesart) (geburt heute : Datum) : Bool :=
  match l with
  | .bisVortagDesGeburtstags => !vollendetAmAnfang geburt heute 1
  | .einschliesslichGeburtstag => !vollendetNachAblauf geburt heute 1

/-- § 38 Abs 6 PStG: Kann der Elternteil den Familiennamen des Kindes am Tag `heute` mit E-ID bestimmen? -/
def eidFamiliennameMoeglich (l : Lesart) (e : Elternteil) (geburt heute : Datum) : Bool :=
  eidBerechtigt e && eidFristOffen l geburt heute

/-! ## Namen nicht trennbar, Schreibweise (§ 38 Abs 2a, 4, 5 PStG) -/

/-- Ergebnis eines Verlangens nach § 38 Abs 2a PStG. -/
inductive Namensbestimmung where
  /-- Der Name ist in der von der Person bestimmten Weise einzutragen. -/
  | einzutragen
  /-- Beim Familiennamen sind höchstens zwei Teile zulässig: das Verlangen geht darüber hinaus. -/
  | zuVieleTeile
  /-- Die Person gehört nicht zu den Personen des § 35 Abs 2 Z 1 bis 3: Abs 2a gibt kein Verlangen (nicht: verboten). -/
  | nichtImPersonenkreis
  deriving DecidableEq, Repr

/-- § 38 Abs 2a PStG: Verlangen nach Eintragung eines nicht trennbaren Namens in bestimmter Weise; der Familienname hat höchstens zwei Teile. -/
def namensbestimmung (p : Person) (familiennameTeile : Nat) : Namensbestimmung :=
  if !imPersonenkreis p then .nichtImPersonenkreis
  else if 2 < familiennameTeile then .zuVieleTeile
  else .einzutragen

/-- Ergebnis eines Antrags auf Eintragung der gebräuchlich gewordenen Schreibweise (§ 38 Abs 4 PStG). -/
inductive Schreibweise where
  /-- Die gebräuchlich gewordene Schreibweise ist einzutragen. -/
  | einzutragen
  /-- Der Ehegatte führt den gleichen Familiennamen und hat nicht zugestimmt: der Antrag bedarf seiner Zustimmung. -/
  | zustimmungFehlt
  /-- Keine gebräuchlich gewordene abweichende Schreibweise: Abs 4 gibt keinen Anspruch. -/
  | nichtGebraeuchlich
  deriving DecidableEq, Repr

/-- § 38 Abs 4 PStG: Der Antrag auf die gebräuchlich gewordene Schreibweise; bei gleichem Familiennamen des Ehegatten braucht er dessen Zustimmung. -/
def schreibweise (gebraeuchlich ehegatteGleicherName zugestimmt : Bool) : Schreibweise :=
  if !gebraeuchlich then .nichtGebraeuchlich
  else if ehegatteGleicherName && !zugestimmt then .zustimmungFehlt
  else .einzutragen

/-- Für wen die Schreibweise nach § 38 Abs 5 PStG maßgebend ist. -/
inductive Betroffener where
  /-- Der Antragsteller selbst: für alle weiteren Eintragungen. -/
  | antragsteller
  /-- Der Ehegatte, der dem Antrag zugestimmt hat. -/
  | ehegatte (zugestimmt : Bool)
  /-- Das Kind: nur wenn es zur Zeit der Eintragung minderjährig ist und seinen Familiennamen vom Antragsteller ableitet. -/
  | kind (minderjaehrig leitetNamenAb : Bool)
  deriving DecidableEq, Repr

/-- § 38 Abs 5 PStG: Gilt die Schreibweise auch für den Betroffenen? -/
def schreibweiseGilt : Betroffener → Bool
  | .antragsteller => true
  | .ehegatte z => z
  | .kind m a => m && a

/-! ## Sätze -/

/-- § 13 Abs 3: Gibt niemand eine Erklärung ab, wartet die Behörde bis zum 40. Tag und verständigt am 41. Tag das Pflegschaftsgericht (Grenze beidseitig). -/
theorem vornamen_40_tage_grenze :
    vornamen ⟨0, true, false, false, 40⟩ = .abwarten ∧
    vornamen ⟨0, true, false, false, 41⟩ = .pflegschaftsgerichtVerstaendigen := by
  decide

/-- § 13 Abs 3 mit Art 5 Fristenübereinkommen (Issue #181): Geburt am Montag, 7. 12. 2026; der 40. Tag ist Samstag, der 16. 1. 2027, letzter Tag Montag, der 18. 1. 2027. Ohne Erklärung wartet die Behörde
    bis einschließlich 18. 1. und verständigt am 19. 1. das Pflegschaftsgericht (am 18. 1. nach `vornamen` allein, also ohne Verlängerung, schon das Gericht: 42 Tage). Bei einem Werktag als 40. Tag
    (Geburt Freitag, 4. 12. 2026, 40. Tag Mittwoch, 13. 1. 2027) ändert sich nichts. -/
theorem vornamen_40_tage_wochenende :
    vornamenFristLetzterTag kalender2026 (tagNr 2026 12 7) = tagNr 2027 1 18 ∧
    vornamenAmTag kalender2026 (tagNr 2026 12 7) (tagNr 2027 1 18) ⟨0, true, false, false, 42⟩ = .abwarten ∧
    vornamenAmTag kalender2026 (tagNr 2026 12 7) (tagNr 2027 1 19) ⟨0, true, false, false, 43⟩ = .pflegschaftsgerichtVerstaendigen ∧
    vornamen ⟨0, true, false, false, tagNr 2027 1 18 - tagNr 2026 12 7⟩ = .pflegschaftsgerichtVerstaendigen ∧
    vornamenFristLetzterTag kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 13 ∧
    vornamenAmTag kalender2026 (tagNr 2026 12 4) (tagNr 2027 1 13) ⟨0, true, false, false, 40⟩ = .abwarten ∧
    vornamenAmTag kalender2026 (tagNr 2026 12 4) (tagNr 2027 1 14) ⟨0, true, false, false, 41⟩ = .pflegschaftsgerichtVerstaendigen := by
  decide

/-- § 13 Abs 3: Alle Ausgänge von `vornamen`. Eine Erklärung mit Vornamen: eintragen; zwei nicht übereinstimmende Erklärungen: Gericht; zwei übereinstimmende: eintragen; eine Erklärung ohne Vornamen: Gericht; Vornamen
    gegen Abs 2: Gericht; keine Erklärung am 10. Tag: abwarten. -/
theorem vornamen_beispiele :
    vornamen ⟨1, true, true, false, 5⟩ = .eintragen ∧
    vornamen ⟨2, false, true, false, 5⟩ = .pflegschaftsgerichtVerstaendigen ∧
    vornamen ⟨2, true, true, false, 5⟩ = .eintragen ∧
    vornamen ⟨1, true, false, false, 5⟩ = .pflegschaftsgerichtVerstaendigen ∧
    vornamen ⟨1, true, true, true, 5⟩ = .pflegschaftsgerichtVerstaendigen ∧
    vornamen ⟨0, true, false, false, 10⟩ = .abwarten := by
  decide

/-- Eine Erklärung ohne Widerspruch und mit Vornamen führt zur Eintragung, wie spät auch immer sie abgegeben wird (die 40 Tage betreffen nur den Fall ohne jede Erklärung). -/
theorem erklaerung_fuehrt_zur_eintragung (tage : Nat) :
    vornamen ⟨1, true, true, false, tage⟩ = .eintragen := by
  simp [vornamen]

/-- Befund: Zwischen dem 8. und dem 40. Tag ist die Frist der Verordnung (eine Woche) versäumt, ohne dass das Gesetz das Pflegschaftsgericht einschaltet: Die Behörde wartet. -/
theorem zwischen_woche_und_40_tagen (t : Nat) (h1 : 7 < t) (h2 : t ≤ 40) :
    dvVorlagefristVersaeumt t = true ∧ vornamen ⟨0, true, false, false, t⟩ = .abwarten := by
  refine ⟨by simp [dvVorlagefristVersaeumt]; omega, ?_⟩
  have : ¬ (vornamenFristTage < t) := by simp [vornamenFristTage]; omega
  simp [vornamen, this]

/-- § 2 Abs 2 Z 1 PStG-DV: Eine Woche beidseitig: Am 7. Tag ist die Vorlage rechtzeitig, am 8. nicht mehr. -/
theorem dv_vorlagefrist_grenze :
    dvVorlagefristVersaeumt 7 = false ∧ dvVorlagefristVersaeumt 8 = true := by
  decide

/-- § 13 Abs 1 Satz 2: Alle Ausgänge. -/
theorem vornamenerklaerung_beispiele :
    vornamenErklaerungGenuegt true false = true ∧ vornamenErklaerungGenuegt false true = true ∧
    vornamenErklaerungGenuegt false false = false := by
  decide

/-- § 38 Abs 6, beidseitig für beide Lesarten. Geburt am 4. 12. 2026. Erste Lesart (bis zum Vortag des Geburtstags): möglich am 3. 12. 2027, nicht mehr am 4. 12. 2027. Zweite Lesart (einschließlich des Geburtstags): möglich am
    4. 12. 2027, nicht mehr am 5. 12. 2027. Der Vater ohne Obsorge ist nie berechtigt. -/
theorem eid_familienname_grenze :
    eidFamiliennameMoeglich .bisVortagDesGeburtstags .mutter ⟨2026, 12, 4⟩ ⟨2027, 12, 3⟩ = true ∧
    eidFamiliennameMoeglich .bisVortagDesGeburtstags .mutter ⟨2026, 12, 4⟩ ⟨2027, 12, 4⟩ = false ∧
    eidFamiliennameMoeglich .einschliesslichGeburtstag .mutter ⟨2026, 12, 4⟩ ⟨2027, 12, 4⟩ = true ∧
    eidFamiliennameMoeglich .einschliesslichGeburtstag .mutter ⟨2026, 12, 4⟩ ⟨2027, 12, 5⟩ = false ∧
    eidFamiliennameMoeglich .bisVortagDesGeburtstags (.vaterOderAnderer true) ⟨2026, 12, 4⟩ ⟨2027, 12, 3⟩ = true ∧
    eidFamiliennameMoeglich .bisVortagDesGeburtstags (.vaterOderAnderer false) ⟨2026, 12, 4⟩ ⟨2027, 12, 3⟩ = false := by
  decide

/-- Befund: Die beiden Lesarten weichen genau am ersten Geburtstag voneinander ab (Geburt am 4. 12. 2026, Bestimmung am 4. 12. 2027); das Gesetz entscheidet das nicht. Bei einer Geburt am 29. 2. 2028 ist der erste Geburtstag der
    28. 2. 2029 (Klemmregel). -/
theorem lesarten_eid_unterscheiden_sich :
    eidFristOffen .bisVortagDesGeburtstags ⟨2026, 12, 4⟩ ⟨2027, 12, 4⟩ = false ∧
    eidFristOffen .einschliesslichGeburtstag ⟨2026, 12, 4⟩ ⟨2027, 12, 4⟩ = true ∧
    eidFristOffen .bisVortagDesGeburtstags ⟨2028, 2, 29⟩ ⟨2029, 2, 27⟩ = true ∧
    eidFristOffen .bisVortagDesGeburtstags ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = false := by
  decide

/-- Die Mutter ist immer berechtigt; der Vater oder andere Elternteil genau dann, wenn er die Obsorge hat (ausgewiesen: folgt aus der Definition). -/
theorem eid_berechtigt_iff (o : Bool) :
    eidBerechtigt .mutter = true ∧ (eidBerechtigt (.vaterOderAnderer o) = true ↔ o = true) := by
  simp [eidBerechtigt]

/-- Die zweite Lesart lässt nie weniger zu als die erste: Was nach der ersten Lesart noch offen ist, ist es auch nach der zweiten (die Lesarten unterscheiden sich nur am Geburtstag selbst). -/
theorem erste_lesart_in_zweiter (geburt heute : Datum)
    (h : eidFristOffen .bisVortagDesGeburtstags geburt heute = true) :
    eidFristOffen .einschliesslichGeburtstag geburt heute = true := by
  simp only [eidFristOffen, vollendetAmAnfang, vollendetNachAblauf, lt, le,
    Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne, Bool.not_eq_eq_eq_not,
    Bool.not_true] at h ⊢
  omega

/-- § 38 Abs 2a: zwei Teile ja, drei nein (beidseitig); nur im Personenkreis des § 35 Abs 2. Alle Ausgänge. -/
theorem familienname_teile_grenze :
    namensbestimmung { Zustaendigkeit.fremde with oesterreicher := true } 2 = .einzutragen ∧
    namensbestimmung { Zustaendigkeit.fremde with oesterreicher := true } 3 = .zuVieleTeile ∧
    namensbestimmung Zustaendigkeit.fremde 1 = .nichtImPersonenkreis := by
  decide

/-- § 38 Abs 4: Alle Ausgänge von `schreibweise`. -/
theorem schreibweise_beispiele :
    schreibweise true false false = .einzutragen ∧
    schreibweise true true true = .einzutragen ∧
    schreibweise true true false = .zustimmungFehlt ∧
    schreibweise false true true = .nichtGebraeuchlich := by
  decide

/-- § 38 Abs 5: Die Schreibweise gilt für den Antragsteller immer, für den Ehegatten nur bei Zustimmung, für das Kind nur bei Minderjährigkeit zur Zeit der Eintragung und Ableitung des Namens vom Antragsteller. -/
theorem schreibweise_wirkt_beispiele :
    schreibweiseGilt .antragsteller = true ∧
    schreibweiseGilt (.ehegatte true) = true ∧ schreibweiseGilt (.ehegatte false) = false ∧
    schreibweiseGilt (.kind true true) = true ∧ schreibweiseGilt (.kind false true) = false ∧
    schreibweiseGilt (.kind true false) = false := by
  decide

end AustrianLawLean.PStG.Vornamen
