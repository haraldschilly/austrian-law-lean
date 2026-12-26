import AustrianLawLean.VersVG.Anzeige
import AustrianLawLean.VersVG.Feuer
import AustrianLawLean.VersVG.Veraeusserung

/-!
# Tierversicherung (§§ 116 bis 128 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 116 (`NOR12026539`), § 117 (`NOR12026540`), § 118 (`NOR12026541`), § 119 (`NOR12026542`), § 120 (`NOR12026543`), § 121 (`NOR12026544`), § 122 (`NOR12026545`), § 123 (`NOR12026546`), § 124 (`NOR12026547`), § 125 (`NOR12026548`), § 126 (`NOR12026549`), § 127 (`NOR12026550`), § 128 (`NOR12026551`).

* **Was gedeckt ist:** Nach dem Gesetz der Tod des Tieres, auch durch Nottötung. Krankheit und Unfall ohne Tod nur, wenn der Vertrag sie einschließt.
* **Wie viel:** Der Wert vor der Krankheit oder dem Unfall, nicht der Wert des kranken Tieres.
* **Tierarzt:** Bei einer erheblichen Krankheit oder einem erheblichen Unfall muss man ihn unverzüglich holen und den Versicherer verständigen.
* **Nottötung:** Nur mit Einwilligung des Versicherers, außer man kann nicht auf ihn warten.
* **Tier verkauft:** Der Vertrag endet für dieses Tier, außer es gehört zu einem Hof und geht mit ihm über. Bei der Versicherung eines Hauses oder Autos geht er dagegen auf den Käufer über.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 116 bis 128 (Justiz) und Suche nach den Wörtern Tierversicherung, Viehversicherung und Nottötung, auch in den Entscheidungstexten. Zu diesen Paragraphen selbst fand sich nichts.

* **OGH 7 Ob 234/13g** (`ECLI:AT:OGH0002:2014:0070OB00234.13G.0226.000`): In der Transportversicherung gibt es kein gesetzliches Recht, wegen eines Schadens zu kündigen, weil sie »- wie auch die Tierversicherung -« eigens geregelt ist und dieses Recht dort fehlt. Über eine Tierversicherung wurde nicht entschieden.
* **OGH RS0080407** (`ECLI:AT:OGH0002:1961:RS0080407`): Das Verhalten von Helfern, die nur auf die Sache aufpassen, wird dem Kunden nicht zugerechnet. Ergangen zu § 61.

## Befunde

* **Verkauft ist nicht mehr versichert** (`versvg_tier_verkauf`): Der Käufer bekommt den Vertrag nicht, außer er übernimmt das Tier mit dem Hof. Der Verkäufer zahlt trotzdem die Prämie für die laufende Periode.
* **Der Verkäufer bleibt aber geschützt** (`versvg_tier_verkauf_mangel`): Stirbt das Tier bald nach dem Verkauf an einem Mangel, für den er nach dem Gesetz haftet, zahlt der Versicherer noch.
* **Den ersten Tierarztbesuch teilt man sich** (`versvg_tier_kosten`): Bei einer Krankheit zahlen Kunde und Versicherer je die Hälfte, die weitere Behandlung zahlt der Kunde.
* **Nicht gemeldet, nicht bezahlt?** (`versvg_tier_melden`): Schon die Krankheit muss gemeldet werden, auch wenn nur der Tod versichert ist.

## Auslegung

* **Plötzlicher Tod ohne Krankheit oder Unfall:** Dann zählt der Wert unmittelbar vor dem Tod (Folgerung aus § 55).
* **Erste Untersuchung nach einem Unfall:** Der Kunde zahlt sie ganz. § 123 Abs 1 nimmt alle Tierarztkosten aus, Abs 2 macht nur für die Erkrankung eine Ausnahme, und §§ 121, 122 trennen Erkrankung und Unfall (Folgerung).
* **Tierarzt zu spät geholt:** Ob das schon eine schwere Vernachlässigung ist, sagt § 125 nicht; er nennt nur das Unterlassen. `offen`.
* **§ 125 verlangt immer Absicht oder grobe Fahrlässigkeit,** auch wenn kein Tierarzt geholt wurde (Folgerung aus Satz 1). Dass Helfer nicht zählen, ist von § 61 übertragen.
* **Unerlaubte Nottötung:** § 126 Abs 2 fragt nicht nach dem Verschulden. Das Modell auch nicht.
* **Gewährleistung vor dem Kauf ausgeschlossen:** Ob das den Versicherer befreit, sagt § 118 nicht: kein Ergebnis.
* **Zwei Wochen in §§ 127, 128** werden nach dem Kalender gezählt. Sie betreffen den Tod des Tieres und keine Erklärung, darum verschiebt sie kein Feiertag (Folgerung).
* **Zwangsversteigerung eines Tieres:** § 73 verweist nur auf §§ 69 bis 72. Ob § 128 gilt: `offen`.
* **Abweichende Klauseln:** Eine Vorschrift wie § 115a, die Klauseln zum Nachteil des Kunden verbietet, fehlt in diesem Kapitel.
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

Seit 6. April 1959 unverändert.

## Nicht modelliert

* Kürzung bei zu niedriger Summe (`VersVG.Versicherungswert`) und Abzug eines Erlöses, etwa für das Fleisch; dazu sagt das Kapitel nichts.
* Wann eine Krankheit erheblich, eine Misshandlung schwer oder eine Tötung notwendig ist; die Funktionen fragen danach.
* Welche Mängel ein Verkäufer nach dem Gesetz vertreten muss (`ABGB.Viehmangel`, `ABGB.Gewaehrleistung`), und Entschädigungen nach dem Tierseuchenrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 116 bis 128 VersVG (Tierversicherung: Schaden, Seuche und Krieg, Gewährleistung, Tierarzt, Kosten, Misshandlung, Nottötung, Verkauf), OGH 7 Ob 234/13g | `versvg_tier_gedeckt`, `versvg_tier_wert`, `versvg_tier_seuche`, `versvg_tier_gewaehrleistung`, `versvg_tier_rest`, `versvg_tier_kosten`, `versvg_tier_melden`, `versvg_tier_tierarzt`, `versvg_tier_misshandelt`, `versvg_tier_nottoetung`, `versvg_tier_nach_ende`, `versvg_tier_verkauf`, `versvg_tier_verkauf_mangel`

namespace AustrianLawLean.VersVG.Tier

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Obliegenheit (Verschulden herbeifuehrung)
open AustrianLawLean.VersVG.Praemienverzug (tageNach spaeter)
open AustrianLawLean.VersVG.Rettung (Wer zugerechnet)
open AustrianLawLean.VersVG.Veraeusserung (Weg istVeraeusserung)

/-! ## Schaden -/

/-- Was dem Tier passiert ist. -/
inductive Ereignis where
  /-- Es ist verendet. -/
  | verendet
  /-- Es musste getötet werden. -/
  | notgetoetet
  /-- Es ist krank oder verletzt, lebt aber. -/
  | krankOderVerletzt
  deriving DecidableEq, Repr

/-- **§ 116:** Ist das gedeckt? `auchKrankheit`: Der Vertrag umfasst auch Krankheit und Unfall ohne Tod.

* @key p116/abs1/satz1
* @key p116/abs2/satz1 -/
def gedeckt (auchKrankheit : Bool) (e : Ereignis) : Bool := e ≠ .krankOderVerletzt || auchKrankheit

/-- **§ 116 Abs 1 Satz 2:** Schaden beim Tod des Tieres. `vorher`: Wert unmittelbar vor der Krankheit oder dem Unfall, falls der Tod darauf zurückgeht; `beimTod`: Wert unmittelbar vor dem Tod.

* @key p116/abs1/satz2 -/
def todesschaden (vorher : Option Nat) (beimTod : Nat) : Nat := vorher.getD beimTod

/-- **§ 117:** Teil des Schadens, für den der Versicherer haftet. `seuche`: Der Schaden kommt von einer Seuche oder Krankheit; `ausOeffentlichenMitteln`: Entschädigung, die dem Kunden dafür zusteht oder ohne seinen Verstoß gegen die Seuchenvorschriften zustünde; `militaer`: Ein militärischer Befehlshaber hat die Maßnahme im Krieg angeordnet.

* @key p117/t1/satz1
* @key p117/z1
* @key p117/z2 -/
def haftung (seuche militaer : Bool) (schaden ausOeffentlichenMitteln : Nat) : Nat :=
  if militaer then 0 else if seuche then schaden - ausOeffentlichenMitteln else schaden

/-- **§ 119 Satz 1:** Summe, die für einen weiteren Schaden bleibt.

* @key p119/t1/satz1 -/
def restsumme (summe gezahlt : Nat) : Nat := summe - gezahlt

/-- **§ 119 Satz 2:** Prämie in den folgenden Perioden, im Verhältnis der Restsumme.

* @key p119/t1/satz2 -/
def praemieDanach (praemie summe gezahlt : Nat) : Nat := praemie * restsumme summe gezahlt / summe

/-- **§ 124:** Zinssatz auf die Entschädigung an einem Tag, wie in der Feuerversicherung (`Feuer.zinssatz`).

* @key p124/t1/satz1 -/
def zinssatz (gemeldet : Datum) (verzoegert : Option Feuer.Verzoegerung) (faellig : Option Datum) (anderer : Nat) (tag : Datum) : Nat :=
  Feuer.zinssatz gemeldet verzoegert faellig anderer tag

/-! ## Gewährleistung des Verkäufers -/

/-- **§ 118 Satz 1, 2:** Teil des Anspruchs gegen den früheren Verkäufer des Tieres, der auf den Versicherer übergeht. Zuerst wird der Kunde voll, wie bei `Regress.uebergang`.

* @key p118/t1/satz1
* @key p118/t1/satz2 -/
def uebergang (schaden gezahlt anspruch : Nat) : Nat := Regress.uebergang schaden gezahlt anspruch

/-- Was aus dem Anspruch auf Gewährleistung wurde. -/
inductive Anspruch where
  /-- Er besteht noch, oder er ging ohne Verschulden des Kunden verloren. -/
  | keinVorwurf
  /-- Der Kunde hat ihn aufgegeben oder durch sein Verschulden verloren, etwa die Frist versäumt. -/
  | verspielt
  /-- Er wurde schon im Kaufvertrag ausgeschlossen. -/
  | nieEntstanden
  deriving DecidableEq, Repr

/-- **§ 118 Satz 3:** Was der Versicherer dann noch zahlen muss. `holbar`: was er aus dem Anspruch bekommen hätte. `none`: nicht geklärt.

* @key p118/t1/satz3 -/
def nachVerlust (leistung holbar : Nat) : Anspruch → Option Nat
  | .keinVorwurf => some leistung
  | .verspielt => some (leistung - holbar)
  | .nieEntstanden => none

/-! ## Kosten, Meldung, Tierarzt -/

/-- Kosten rund um das Tier. -/
inductive Kosten where
  /-- Der Versicherer lässt das Tier besichtigen oder untersuchen; das darf er jederzeit. -/
  | besichtigung
  /-- Erste Untersuchung durch den Tierarzt bei einer Krankheit. -/
  | ersteBeiKrankheit
  /-- Erste Untersuchung durch den Tierarzt nach einem Unfall. -/
  | ersteBeiUnfall
  /-- Weitere Untersuchung und Behandlung. -/
  | behandlung
  /-- Füttern und Pflegen. -/
  | pflege
  deriving DecidableEq, Repr

/-- **§§ 120, 123:** Teil dieser Kosten, den der Versicherer nach dem Gesetz trägt. Der Vertrag kann mehr versprechen.

* @key p120/t1/satz1
* @key p123/abs1/satz1
* @key p123/abs2/satz1 -/
def anteilVersicherer (betrag : Nat) : Kosten → Nat
  | .besichtigung => betrag
  | .ersteBeiKrankheit => betrag / 2
  | .ersteBeiUnfall | .behandlung | .pflege => 0

/-- **§ 121 Satz 1:** Muss der Kunde den Versicherer unverzüglich verständigen? `weiss`: Er weiß davon; `tot`: Das Tier ist tot; `erheblich`: Krankheit oder Unfall sind erheblich.

* @key p121/t1/satz1 -/
def mussMelden (weiss tot erheblich : Bool) : Bool := weiss && (tot || erheblich)

/-- **§ 121 Satz 2:** Kommt Leistungsfreiheit in Betracht, weil Krankheit oder Unfall nicht gemeldet wurden? Es gelten die Regeln für die Meldung des Schadens (`Anzeige.leistungsfreiheitMoeglich`), auch wenn nur der Tod versichert ist.

* @key p121/t1/satz2 -/
def leistungsfreiheitMoeglich (vereinbart andersRechtzeitigBekannt : Bool) : Bool :=
  Anzeige.leistungsfreiheitMoeglich vereinbart andersRechtzeitigBekannt

/-- Wen der Kunde zum kranken oder verletzten Tier geholt hat. -/
inductive Hilfe where
  /-- Unverzüglich einen Tierarzt. -/
  | tierarzt
  /-- Unverzüglich einen anderen Sachkundigen. `untunlich`: Ein Tierarzt war nicht zu bekommen oder nicht sinnvoll. -/
  | sachkundiger (untunlich : Bool)
  /-- Jemanden, aber zu spät. -/
  | zuSpaet
  /-- Niemanden. -/
  | niemand
  deriving DecidableEq, Repr

/-- **§ 122:** Hat der Kunde seine Pflicht erfüllt, Hilfe zu holen?

* @key p122/t1/satz1 -/
def hilfeGeholt (erheblich : Bool) (h : Hilfe) : Bool :=
  !erheblich || match h with
    | .tierarzt => true
    | .sachkundiger untunlich => untunlich
    | .zuSpaet | .niemand => false

/-! ## Misshandlung und Nottötung -/

/-- **§ 125 Satz 2 mit § 122:** Gilt das als schwere Vernachlässigung? Ja, wenn der gebotene Tierarzt oder Sachkundige nicht geholt wurde.

* @key p125/t1/satz2 -/
def schwerVernachlaessigt (sonstSchwer erheblich : Bool) (h : Hilfe) : Wertung :=
  if sonstSchwer then .ja else if hilfeGeholt erheblich h then .nein else if h = .zuSpaet then .offen else .ja

/-- **§ 125 Satz 1 mit OGH RS0080407:** Ist der Versicherer frei? `schwer`: schwer misshandelt oder vernachlässigt; `nichtUrsache`: Es steht fest, dass der Schaden nicht davon kommt. Das muss der Kunde beweisen.

* @key p125/t1/satz1 -/
def freiNach125 (schwer : Wertung) (w : Wer) (v : Verschulden) (nichtUrsache : Bool) : Wertung :=
  schwer.und (Wertung.ofBool (zugerechnet w && herbeifuehrung v && !nichtUrsache))

/-- Gutachten, das vor der Tötung feststellt, dass sie notwendig ist und nicht warten kann. -/
inductive Gutachten where
  /-- Es gibt keines, oder es kam erst danach. -/
  | keines
  /-- Vom Tierarzt. -/
  | tierarzt
  /-- Von so vielen Sachkundigen. `untunlich`: Ein Tierarzt war nicht zu bekommen oder nicht sinnvoll. -/
  | sachkundige (anzahl : Nat) (untunlich : Bool)
  deriving DecidableEq, Repr

/-- **§ 126 Abs 1 Satz 2:** Muss der Versicherer das Gutachten gegen sich gelten lassen?

* @key p126/abs1/satz2 -/
def bindet : Gutachten → Bool
  | .keines => false
  | .tierarzt => true
  | .sachkundige anzahl untunlich => decide (2 ≤ anzahl) && untunlich

/-- **§ 126:** Bleibt der Schutz nach der Nottötung? `konnteWarten`: Man hätte die Antwort des Versicherers abwarten können. War die Tötung gar nicht notwendig, ist es keine Nottötung, und nur Einwilligung oder Gutachten helfen.

* @key p126/abs1/satz1
* @key p126/abs2/satz1 -/
def nottoetungGedeckt (einwilligung notwendig konnteWarten : Bool) (g : Gutachten) : Bool :=
  einwilligung || bindet g || (notwendig && !konnteWarten)

/-! ## Nach dem Ende und nach dem Verkauf -/

/-- **§ 127:** Zahlt der Versicherer den Tod, wenn der Vertrag am Tag `ende` endete? Das Tier wurde während des Vertrags krank oder verletzt und starb daran, spätestens zwei Wochen danach. Krankheit genau am Tag des Endes: `offen`. `none`: Der Tod liegt vor der Krankheit.

* @key p127/t1/satz1 -/
def todGedeckt (ende erkrankt tod : Datum) : Option Wertung :=
  if Datum.lt tod erkrankt then none
  else if Datum.lt ende erkrankt || Datum.lt (tageNach ende 14) tod then some .nein else if erkrankt = ende then some .offen else some .ja

/-- **§ 128 mit der Rechtsprechung zu § 69:** Endet der Vertrag für ein Tier, das jemand anderer bekommt? `mitGrundstueck`: Es gehört zum Inventar und geht mit dem Eigentum oder Besitz am Grundstück über. Dann geht der Vertrag mit (§§ 69 bis 73).

* @key p128/abs1/satz1
* @key p128/abs2/satz1 -/
def vertragEndet (w : Weg) (mitGrundstueck : Bool) : Wertung :=
  if mitGrundstueck then .nein else if w = .versteigerung then .offen else Wertung.ofBool (istVeraeusserung w)

/-- **§ 128 Abs 1 Satz 1:** Muss der Verkäufer die Prämie für eine Periode zahlen, die an diesem Tag beginnt? Die laufende ganz, spätere nicht mehr. -/
def praemieGeschuldet (verkauf periodenbeginn : Datum) : Bool := Datum.le periodenbeginn verkauf

/-- **§ 128 Abs 1 Satz 2:** Was der Versicherer dem Verkäufer zahlt, wenn das Tier nach dem Verkauf stirbt. `periodenende`: letzter Tag der Periode, in der verkauft wurde; `durchMangel`: Es starb an einem Mangel, für den er kraft Gesetzes einstehen muss; `schuld`: was er dem Käufer deshalb nach dem Gesetz schuldet, ohne vertragliche Garantien; `rest`: verbleibende Summe. `none`: Das Tier starb schon vor dem Verkauf.

* @key p128/abs1/satz2 -/
def nachVerkauf (verkauf periodenende tod : Datum) (durchMangel : Bool) (schuld rest : Nat) : Option Nat :=
  if Datum.lt tod verkauf then none
  else if durchMangel && Datum.le tod (spaeter periodenende (tageNach verkauf 14)) then some (min schuld rest) else some 0

/-! ## Sätze -/

/-- **Gedeckt** ist der Tod, auch die Nottötung. Eine Krankheit, die das Tier überlebt, nur nach dem Vertrag. -/
theorem versvg_tier_gedeckt :
    gedeckt false .verendet = true ∧ gedeckt false .notgetoetet = true ∧ gedeckt false .krankOderVerletzt = false ∧ gedeckt true .krankOderVerletzt = true := by decide

/-- **Wert:** Ein Pferd war 8.000 Euro wert, krank nur mehr 1.000. Stirbt es daran, sind 8.000 Euro der Schaden. -/
theorem versvg_tier_wert : todesschaden (some 800000) 100000 = 800000 ∧ todesschaden none 750000 = 750000 := by decide

/-- **Seuche:** Was der Staat zahlt oder ohne Verstoß gezahlt hätte, zahlt der Versicherer nicht. -/
theorem versvg_tier_seuche :
    haftung true false 300000 200000 = 100000 ∧ haftung false false 300000 200000 = 300000 ∧ haftung false true 300000 0 = 0 ∧ haftung true true 300000 200000 = 0 := by decide

/-- **Gewährleistung:** Der Anspruch gegen den früheren Verkäufer geht über, sobald der Kunde voll ist. Wer ihn verspielt, bekommt entsprechend weniger. -/
theorem versvg_tier_gewaehrleistung :
    uebergang 800000 600000 500000 = 300000 ∧ uebergang 800000 800000 500000 = 500000 ∧ nachVerlust 600000 500000 .verspielt = some 100000 ∧
    nachVerlust 600000 500000 .keinVorwurf = some 600000 ∧ nachVerlust 600000 500000 .nieEntstanden = none := by decide

/-- **Nach dem ersten Schaden** ist weniger versichert und weniger zu zahlen. Zinsen laufen wie bei der Feuerversicherung einen Monat nach der Meldung. -/
theorem versvg_tier_rest :
    restsumme 1000000 400000 = 600000 ∧ praemieDanach 50000 1000000 400000 = 30000 ∧
    zinssatz ⟨2026, 10, 5⟩ none none 0 ⟨2026, 11, 5⟩ = 0 ∧ zinssatz ⟨2026, 10, 5⟩ none none 0 ⟨2026, 11, 6⟩ = 400 ∧
    zinssatz ⟨2026, 10, 5⟩ (some ⟨⟨2026, 10, 20⟩, 3⟩) none 0 ⟨2026, 11, 8⟩ = 0 ∧ zinssatz ⟨2026, 10, 5⟩ none (some ⟨2026, 11, 20⟩) 900 ⟨2026, 11, 21⟩ = 900 := by decide

/-- **Kosten:** Die erste Untersuchung bei Krankheit wird geteilt. Die nach einem Unfall, Behandlung und Pflege zahlt der Kunde, Kontrollen der Versicherer. -/
theorem versvg_tier_kosten :
    anteilVersicherer 12000 .ersteBeiKrankheit = 6000 ∧ anteilVersicherer 12000 .behandlung = 0 ∧ anteilVersicherer 12000 .pflege = 0 ∧
    anteilVersicherer 12000 .besichtigung = 12000 ∧ anteilVersicherer 12000 .ersteBeiUnfall = 0 := by decide

/-- **Melden:** den Tod und jede erhebliche Krankheit, sobald man davon weiß. Folgen hat das Schweigen nur, wenn der Vertrag sie vorsieht und der Versicherer nicht anders davon erfuhr. -/
theorem versvg_tier_melden :
    mussMelden true true false = true ∧ mussMelden true false true = true ∧ mussMelden true false false = false ∧ mussMelden false true true = false ∧
    leistungsfreiheitMoeglich true false = true ∧ leistungsfreiheitMoeglich true true = false ∧ leistungsfreiheitMoeglich false false = false := by decide

/-- **Tierarzt:** Bei erheblicher Krankheit sofort. Ein anderer Sachkundiger genügt nur, wenn kein Tierarzt zu bekommen ist. -/
theorem versvg_tier_tierarzt :
    hilfeGeholt true .tierarzt = true ∧ hilfeGeholt true (.sachkundiger true) = true ∧ hilfeGeholt true (.sachkundiger false) = false ∧
    hilfeGeholt true .zuSpaet = false ∧ hilfeGeholt true .niemand = false ∧ hilfeGeholt false .niemand = true := by decide

/-- **Schwer vernachlässigt:** Wer grob fahrlässig keinen Tierarzt holt, bekommt nichts, außer das Tier wäre ohnehin gestorben. Leichte Fahrlässigkeit und Fehler eines Stallhelfers schaden nicht. -/
theorem versvg_tier_misshandelt :
    let s := schwerVernachlaessigt false true .niemand
    s = .ja ∧ freiNach125 s .kunde .groberFahrlaessigkeit false = .ja ∧ freiNach125 s .kunde .groberFahrlaessigkeit true = .nein ∧
    freiNach125 s .kunde .leichteFahrlaessigkeit false = .nein ∧ freiNach125 s .helfer .vorsatz false = .nein ∧
    schwerVernachlaessigt false true .zuSpaet = .offen ∧ freiNach125 .offen .kunde .vorsatz false = .offen ∧
    schwerVernachlaessigt false false .niemand = .nein ∧ schwerVernachlaessigt false true .tierarzt = .nein ∧ schwerVernachlaessigt true true .tierarzt = .ja ∧
    schwerVernachlaessigt false true (.sachkundiger false) = .ja := by decide

/-- **Nottötung:** mit Einwilligung, mit dem Gutachten eines Tierarztes oder wenn es wirklich nicht warten konnte. Zwei Sachkundige ersetzen den Tierarzt nur, wenn keiner zu bekommen war. -/
theorem versvg_tier_nottoetung :
    nottoetungGedeckt true false true .keines = true ∧ nottoetungGedeckt false true false .keines = true ∧ nottoetungGedeckt false true true .keines = false ∧
    nottoetungGedeckt false false false .keines = false ∧ nottoetungGedeckt false false true .tierarzt = true ∧
    nottoetungGedeckt false true true (.sachkundige 2 true) = true ∧ nottoetungGedeckt false true true (.sachkundige 1 true) = false ∧
    nottoetungGedeckt false true true (.sachkundige 2 false) = false := by decide

/-- **Vertrag zu Ende, Tier krank:** Stirbt es binnen zwei Wochen daran, zahlt der Versicherer noch. -/
theorem versvg_tier_nach_ende :
    let e : Datum := ⟨2026, 6, 30⟩
    todGedeckt e ⟨2026, 6, 29⟩ ⟨2026, 7, 14⟩ = some .ja ∧ todGedeckt e ⟨2026, 6, 29⟩ ⟨2026, 7, 15⟩ = some .nein ∧ todGedeckt e e ⟨2026, 7, 3⟩ = some .offen ∧
    todGedeckt e ⟨2026, 7, 1⟩ ⟨2026, 7, 3⟩ = some .nein ∧ todGedeckt e ⟨2026, 6, 1⟩ ⟨2026, 6, 20⟩ = some .ja ∧
    todGedeckt e ⟨2026, 6, 20⟩ ⟨2026, 6, 20⟩ = some .ja ∧ todGedeckt e ⟨2026, 6, 20⟩ ⟨2026, 6, 19⟩ = none := by decide

/-- **Verkauft:** Der Vertrag endet für das Tier, außer es geht mit dem Hof über. Beim Erben läuft er weiter. Die Prämie der laufenden Periode bleibt geschuldet. -/
theorem versvg_tier_verkauf :
    vertragEndet .kauf false = .ja ∧ vertragEndet .schenkung false = .ja ∧ vertragEndet .kauf true = .nein ∧ vertragEndet .erbschaft false = .nein ∧
    vertragEndet .versteigerung false = .offen ∧ vertragEndet .versteigerung true = .nein ∧
    praemieGeschuldet ⟨2026, 5, 4⟩ ⟨2026, 1, 1⟩ = true ∧ praemieGeschuldet ⟨2026, 5, 4⟩ ⟨2027, 1, 1⟩ = false ∧ praemieGeschuldet ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = true := by decide

/-- **Verkauft und bald gestorben:** Haftet der Verkäufer nach dem Gesetz für den Mangel, zahlt der Versicherer bis zum Ende der Periode, mindestens zwei Wochen lang. -/
theorem versvg_tier_verkauf_mangel :
    let p : Datum := ⟨2026, 12, 31⟩
    nachVerkauf ⟨2026, 5, 4⟩ p p true 500000 800000 = some 500000 ∧ nachVerkauf ⟨2026, 5, 4⟩ p ⟨2027, 1, 1⟩ true 500000 800000 = some 0 ∧
    nachVerkauf ⟨2026, 12, 28⟩ p ⟨2027, 1, 11⟩ true 500000 800000 = some 500000 ∧ nachVerkauf ⟨2026, 12, 28⟩ p ⟨2027, 1, 12⟩ true 500000 800000 = some 0 ∧
    nachVerkauf ⟨2026, 5, 4⟩ p p false 500000 800000 = some 0 ∧ nachVerkauf ⟨2026, 5, 4⟩ p p true 500000 300000 = some 300000 ∧
    nachVerkauf ⟨2026, 5, 4⟩ p ⟨2026, 5, 4⟩ true 500000 800000 = some 500000 ∧ nachVerkauf ⟨2026, 5, 4⟩ p ⟨2026, 5, 3⟩ true 500000 800000 = none := by decide

end AustrianLawLean.VersVG.Tier
