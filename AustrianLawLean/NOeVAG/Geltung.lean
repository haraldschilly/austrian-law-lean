import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# NÖ Veranstaltungsgesetz: Öffentlichkeit, Ausnahmen, Verbote, Altersgrenzen bei Filmen (§§ 1, 2, 13)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 25. Dezember 2026, Gesetzesnummer 20000630. Dokumentnummern:
§ 1 `LNO40086037` (ab 14. April 2026), § 2 `LNO40005244` (ab 1. Jänner 2015), § 13 `LNO40082645` (ab 1. Jänner 2026).
CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 1 Abs 2: „Eine Veranstaltung, die von einer Vereinigung für ihre Mitglieder durchgeführt wird, gilt jedenfalls auch dann als
öffentlich, wenn die Mitgliedschaft nur zum Zweck der Teilnahme an der Veranstaltung, allenfalls verbunden mit der Leistung
eines Beitrages, erworben wird.“

§ 1 Abs 4 Z 5a: „Veranstaltungen von vorübergehender, sechs Wochen nicht überschreitender Dauer, die keine Gefährdung des
Lebens oder der Gesundheit von Personen bewirken“, aus Anlass überregional interessierender Ereignisse, mit Übertragung über
Bildschirme, Leinwände oder Projektionsflächen „in gewerbebehördlich genehmigten Gastgewerbebetriebsanlagen“.

§ 2 Abs 1 Z 3: verboten, wenn „sie am Karfreitag oder am 24. Dezember durchgeführt werden sollen und geeignet sind, den
Charakter dieses Tages zu stören oder religiöse Gefühle der Bevölkerung zu verletzen“.

§ 13 Abs 3: „Kindern und Jugendlichen ist der Besuch von Filmvorführungen ab jenem Alter zu gestatten, für das der Film
entsprechend der Filmdatenbank der Jugendmedienkommission beim Bundesministerium für Bildung freigegeben ist. Liegt keine
Altersfreigabe vor, ist nur Personen der Besuch der Filmvorführung zu gestatten, die das 16. Lebensjahr vollendet haben.“
§ 13 Abs 4: „Kinder dürfen in Begleitung eines Erziehungsberechtigten auch Filmvorführungen besuchen, für die eine um höchstens
drei Jahre höhere Altersstufe festgelegt worden ist. Dies gilt jedoch nur für Filmvorführungen mit einer Altersfreigabe bis
einschließlich zum vollendeten 14. Lebensjahr.“

## Geltungsbeginn

§ 1 gilt in der geltenden Fassung seit 14. April 2026 (LGBl. Nr. 25/2026); neu ist Abs 4 Z 5a. Die Vorfassung `LNO40005243`
hat die übrigen Ziffern gleichlautend; `ausnahme` sagt für sie ab 1. Jänner 2015 etwas, für Z 5a erst ab 14. April 2026.
§ 13 gilt seit 1. Jänner 2026 (LGBl. Nr. 104/2025, § 18 Abs 2). Davor (`LNO40005255`) galt ein Zulassungsverfahren der
Landesregierung mit eigenen Stufen; `filmbesuch` sagt für frühere Tage `none`. § 2 gilt in dieser Fassung seit 1. Jänner 2015.
Die Übergangsbestimmungen des § 19 sind gelesen (alte Genehmigungen gelten bis zum Ablauf ihrer Frist weiter); das Modell
beurteilt nur neue Sachverhalte.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (`ris.py judikatur "VeranstaltungsG NÖ"`, Vwgh und Lvwg). Zu § 1 und § 2 fanden sich Rechtssätze
des LVwG NÖ; VwGH 23. 4. 2010, 2008/02/0416 betrifft Feuerwehraufgaben und § 1 Abs 4 Z 1.

* **LVwG NÖ 16. 5. 2023, LVwG-AV-1260/001-2022** (`ECLI:AT:LVWGNI:2023:LVwG.AV.1260.001.2022`): »Die Öffentlichkeit einer
  Veranstaltung iSd § 1 Abs 2 NÖ VeranstaltungsG kann dadurch ausgeschlossen werden, dass die Einladung der Gäste mittels
  persönlicher namentlicher Einladungen ausgesprochen wird und keine weiteren (nicht eingeladenen) Personen eingelassen
  werden. Maßgeblich ist sohin, dass ein individueller bestimmbarer Personenkreis geladen wird und somit ein persönliches Band,
  welches zwischen den persönlich geladenen Gästen untereinander und zum Veranstalter geknüpft ist, besteht.«
* **LVwG NÖ 27. 3. 2026, LVwG-AV-431/002-2026** (`ECLI:AT:LVWGNI:2026:LVwG.AV.431.002.2026`), zu Abs 4 Z 1: »Aus der
  einschränkenden Formulierung in § 1 Abs 4 Z 1 NÖ Veranstaltungsgesetz („im Rahmen ihres gesetzlichen Wirkungsbereiches“)
  lässt sich ableiten, dass der Gesetzgeber nicht jede Tätigkeit einer politischen Partei vom NÖ Veranstaltungsgesetz
  ausgenommen haben wollte«.
* **LVwG NÖ 9. 8. 2017, LVwG-S-2545/001-2016** (`ECLI:AT:LVWGNI:2017:LVwG.S.2545.001.2016`), zu Abs 4 Z 5: »Steht die Abhaltung
  von Veranstaltungen im Vordergrund, so handelt es sich auch dann nicht um eine Gastgewerbebetriebsanlage […], wenn auch Speisen
  jeder Art verabreicht und Getränke ausgeschenkt werden können«.

Alle drei sind Entscheidungen eines Verwaltungsgerichts, keine eines Höchstgerichts; das Modell führt ihre Merkmale als Eingaben.

## Befunde

* **Persönlich Geladene mit persönlichem Band, sonst niemand: nicht öffentlich** (`oeffentlich_nur_geladene`, Rechtsprechung LVwG
  NÖ). Ohne festgestelltes Band ist das Ergebnis offen.
* **Die Kinder-Regel reicht nur bis zur Altersfreigabe 14:** Bei einem Film ab 16 hilft die Begleitung nicht
  (`begleitung_grenze_14`).
* **Ohne Altersfreigabe gilt 16** (`ohne_freigabe_ab_16`), ohne Ausnahme für Begleitung.
* **Die Bereichsausnahmen hängen an Merkmalen:** etwa die Jugendorganisation gilt nicht für Tanzveranstaltungen
  (`jugendorganisation_tanz`).

## Annahmen und Lesarten

1. **Öffentlich:** Der Mitgliedschafts-Satz geht vor. Wer allgemein zugänglich veranstaltet und nicht nur namentlich Geladene
   einlässt, veranstaltet öffentlich. Werden nur namentlich Geladene eingelassen und besteht zwischen ihnen und zum Veranstalter
   ein persönliches Band, ist die Veranstaltung nicht öffentlich; ohne festgestelltes Band bleibt es offen, weil die Einladung die
   Öffentlichkeit nur ausschließen ‚kann‘ (LVwG NÖ).
2. **„Kinder“** definiert das Gesetz nicht; ob die Person ein Kind im Sinne des § 13 Abs 4 ist, ist Eingabe (Wertung). Die
   Altersfreigabe ist die wirksame Zahl (auch eine abweichende nach Verordnung, § 13 Abs 3 letzter Satz).
3. **Alter:** Das 16. Lebensjahr ist mit Beginn des 16. Geburtstags vollendet (§ 903 ABGB). „Um höchstens drei Jahre höher“
   heißt Freigabe minus vollendete Lebensjahre höchstens drei (Lesart: die Stufe wird mit dem vollendeten Alter verglichen).
4. **Sechs Wochen** sind 42 Tage.

## Nicht modelliert

* § 1 Abs 3 (Begriff Filmvorführung), § 2 Abs 2 (Verbot bei Staats- oder Landestrauer durch Verordnung).
* § 13 Abs 1, 2, 5 und 6 (Prädikate, Aushang an der Kasse, Vorschauen).
* § 19 Abs 1 steht in `NOeVAG.Betrieb`; Abs 2 bis 6 nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 13 NÖ Veranstaltungsgesetz | `ausnahme`, `verboten`, `filmbesuch`, `begleitung_grenze_14`

namespace AustrianLawLean.NOeVAG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (istKarfreitag)
open AustrianLawLean.Grundlagen.Datum (lebensalter)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

/-- §§ 1 (ohne Z 5a) und 2. -/
def inKraft2015 : Datum := ⟨2015, 1, 1⟩
/-- § 1 Abs 4 Z 5a. -/
def inKraft5a : Datum := ⟨2026, 4, 14⟩
/-- § 13 in der geltenden Fassung. -/
def inKraft13 : Datum := ⟨2026, 1, 1⟩

/-! ## § 1 Abs 2: öffentlich -/

/-- Tatsachen zur Öffentlichkeit. -/
structure Zugang where
  /-- § 1 Abs 2 Satz 1: allgemein zugänglich. -/
  allgemeinZugaenglich : Bool
  /-- LVwG NÖ: nur persönlich und namentlich geladene Gäste, niemand sonst eingelassen. -/
  nurNamentlichGeladene : Bool
  /-- LVwG NÖ: ein persönliches Band zwischen den Geladenen untereinander und zum Veranstalter (Wertung). -/
  persoenlichesBand : Wertung
  /-- § 1 Abs 2 Satz 2: Mitgliedschaft nur zum Zweck der Teilnahme erworben. -/
  mitgliedschaftNurZurTeilnahme : Bool

/-- § 1 Abs 2: öffentlich? `none` vor dem 1. Jänner 2015. -/
def oeffentlich (z : Zugang) (tag : Datum) : Option Wertung :=
  if gilt inKraft2015 tag then
    some (if z.mitgliedschaftNurZurTeilnahme then .ja
      else if z.nurNamentlichGeladene then (if z.persoenlichesBand = .ja then .nein else .offen)
      else Wertung.ofBool z.allgemeinZugaenglich)
  else none

/-- § 1 Abs 2 in der Lesart des LVwG NÖ: nur namentlich Geladene mit persönlichem Band, ohne Mitgliedschaft zur Teilnahme: nicht
    öffentlich. -/
theorem oeffentlich_nur_geladene (z : Zugang) (tag : Datum) (h : gilt inKraft2015 tag = true)
    (hg : z.nurNamentlichGeladene = true) (hb : z.persoenlichesBand = .ja) (hv : z.mitgliedschaftNurZurTeilnahme = false) :
    oeffentlich z tag = some .nein := by
  simp [oeffentlich, h, hg, hb, hv]

/-- § 1 Abs 2 Satz 2: Der Verein zum Zweck der Teilnahme veranstaltet öffentlich. -/
theorem noe_oeffentlich_scheinverein (z : Zugang) (tag : Datum) (h : gilt inKraft2015 tag = true)
    (hv : z.mitgliedschaftNurZurTeilnahme = true) : oeffentlich z tag = some .ja := by
  simp [oeffentlich, h, hv]

example : oeffentlich ⟨false, true, .ja, false⟩ ⟨2026, 6, 1⟩ = some .nein := oeffentlich_nur_geladene _ _ (by decide) rfl rfl rfl
example : oeffentlich ⟨false, true, .ja, true⟩ ⟨2026, 6, 1⟩ = some .ja := noe_oeffentlich_scheinverein _ _ (by decide) rfl
example : oeffentlich ⟨false, true, .nein, false⟩ ⟨2026, 6, 1⟩ = some .offen := by decide
example : oeffentlich ⟨false, true, .offen, false⟩ ⟨2026, 6, 1⟩ = some .offen := by decide
example : oeffentlich ⟨true, false, .nein, false⟩ ⟨2026, 6, 1⟩ = some .ja := by decide
example : oeffentlich ⟨false, false, .ja, false⟩ ⟨2026, 6, 1⟩ = some .nein := by decide
example : oeffentlich ⟨true, false, .nein, false⟩ ⟨2014, 12, 31⟩ = none := by decide

/-! ## § 1 Abs 4: Ausnahmen -/

/-- Die Ausnahmen des § 1 Abs 4 mit ihren Merkmalen. -/
inductive Ausnahme where
  /-- Z 1: juristische Personen des öffentlichen Rechts und Parteien „im Rahmen ihres gesetzlichen Wirkungsbereiches“. -/
  | koerperschaft (imWirkungsbereich : Wertung)
  /-- Z 2: Religionsausübung gesetzlich anerkannter Kirchen und Religionsgemeinschaften. -/
  | religion
  /-- Z 3: Veranstaltungen nach Vereinsgesetz, Versammlungsgesetz oder dem Glücksspielmonopol. -/
  | vereinVersammlungGluecksspiel
  /-- Z 4: Bundestheater. -/
  | bundestheater
  /-- Z 5: genehmigte Gastgewerbebetriebsanlagen „in dem dafür vorgesehenen und genehmigten Umfang“. -/
  | gastgewerbe (vordergruendigGastgewerbe : Wertung) (imGenehmigtenUmfang : Bool)
  /-- Z 5a: Übertragung überregionaler Ereignisse in genehmigten Gastgewerbebetriebsanlagen. -/
  | uebertragung (dauerTage : Nat) (ohneGefaehrdung : Wertung) (ueberregionalesEreignis : Wertung)
      (inGastgewerbeanlage : Bool)
  /-- Z 6: Ausstellungen in baubehördlich bewilligten Gebäuden, „wenn der bewilligte Verwendungszweck die Durchführung der
  geplanten Veranstaltung umfasst“. -/
  | ausstellung (zweckUmfasst : Bool)
  /-- Z 7: Sportveranstaltungen ohne zu erwartende Gefährdung der Zuschauer. -/
  | sport (keineGefaehrdungZuErwarten : Wertung)
  /-- Z 8: Vorträge, Kurse, Ausstellungen, Filme „überwiegend“ zu Wissenschaft, Unterricht oder Volksbildung. -/
  | bildung (ueberwiegend : Wertung)
  /-- Z 9: Schulen, Musikschulen, Heime, Kindergärten, Horte. -/
  | schule
  /-- Z 10: Jugendorganisationen: „Kulturelle und sportliche Veranstaltungen sowie Veranstaltungen zum Zweck der
  Jugendbildung“, „ausgenommen Tanzveranstaltungen“. -/
  | jugendorganisation (kulturellSportlichOderJugendbildung : Wertung) (tanzveranstaltung : Bool)
  /-- Z 11 bis 15: Gewerbeausstellungen, Volksbrauchtum, Haushaltsgeräte, Erwerbsausübung, Spielautomaten. -/
  | gewerbeausstellung
  | volksbrauchtum (imBrauchtumBegruendet : Wertung)
  | haushaltsgeraete
  | erwerbsausuebung
  | spielautomat

/-- § 1 Abs 4: greift die Ausnahme (dann gilt das Gesetz nicht)? `none` vor dem 1. Jänner 2015, für Z 5a vor dem 14. April 2026. -/
def ausnahme (a : Ausnahme) (tag : Datum) : Option Wertung :=
  if gilt inKraft2015 tag then
    match a with
    | .koerperschaft w => some w
    | .religion => some .ja
    | .vereinVersammlungGluecksspiel => some .ja
    | .bundestheater => some .ja
    | .gastgewerbe g u => some (Wertung.und g (Wertung.ofBool u))
    | .uebertragung d o ue g =>
        if gilt inKraft5a tag then
          some (Wertung.und (Wertung.ofBool (decide (d ≤ 42) && g)) (Wertung.und o ue))
        else none
    | .ausstellung z => some (Wertung.ofBool z)
    | .sport w => some w
    | .bildung w => some w
    | .schule => some .ja
    | .jugendorganisation z t => some (Wertung.und z (Wertung.ofBool (!t)))
    | .gewerbeausstellung => some .ja
    | .volksbrauchtum w => some w
    | .haushaltsgeraete => some .ja
    | .erwerbsausuebung => some .ja
    | .spielautomat => some .ja
  else none

/-- § 1 Abs 4 Z 5a: 42 Tage liegen innerhalb der sechs Wochen, 43 nicht mehr; vor dem 14. April 2026 gab es die Ausnahme nicht,
das Modell sagt dann `none`. -/
theorem noe_uebertragung_grenze :
    ausnahme (.uebertragung 42 .ja .ja true) ⟨2026, 6, 1⟩ = some .ja ∧
      ausnahme (.uebertragung 43 .ja .ja true) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.uebertragung 10 .nein .ja true) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.uebertragung 10 .ja .ja false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.uebertragung 10 .ja .ja true) ⟨2026, 4, 13⟩ = none ∧
      ausnahme (.uebertragung 10 .ja .ja true) ⟨2026, 4, 14⟩ = some .ja := by
  decide

/-- § 1 Abs 4 Z 10: Die Jugendorganisation ist nur für kulturelle, sportliche und jugendbildende Veranstaltungen ausgenommen,
nie für Tanzveranstaltungen. -/
theorem jugendorganisation_tanz :
    ausnahme (.jugendorganisation .ja true) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.jugendorganisation .ja false) ⟨2026, 6, 1⟩ = some .ja ∧
      ausnahme (.jugendorganisation .nein false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.jugendorganisation .offen false) ⟨2026, 6, 1⟩ = some .offen := by
  decide

/-- § 1 Abs 4 Z 5: Steht das Veranstalten im Vordergrund (`nein`, LVwG NÖ), greift die Gastgewerbe-Ausnahme nicht; außerhalb
des genehmigten Umfangs auch nicht. -/
theorem gastgewerbe_beispiele :
    ausnahme (.gastgewerbe .nein true) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.gastgewerbe .ja false) ⟨2026, 6, 1⟩ = some .nein ∧
      ausnahme (.gastgewerbe .ja true) ⟨2026, 6, 1⟩ = some .ja ∧
      ausnahme (.gastgewerbe .offen true) ⟨2026, 6, 1⟩ = some .offen := by
  decide

example : ausnahme .religion ⟨2026, 6, 1⟩ = some .ja ∧ ausnahme .schule ⟨2026, 6, 1⟩ = some .ja ∧
    ausnahme .bundestheater ⟨2026, 6, 1⟩ = some .ja ∧ ausnahme (.ausstellung false) ⟨2026, 6, 1⟩ = some .nein ∧
    ausnahme (.sport .offen) ⟨2026, 6, 1⟩ = some .offen ∧ ausnahme (.bildung .ja) ⟨2026, 6, 1⟩ = some .ja ∧
    ausnahme (.volksbrauchtum .nein) ⟨2026, 6, 1⟩ = some .nein ∧ ausnahme (.koerperschaft .offen) ⟨2026, 6, 1⟩ = some .offen := by
  decide

/-! ## § 2 Abs 1: verbotene Veranstaltungen -/

/-- Tatsachen und Wertungen zum Verbot. -/
structure Vorhaben where
  tag : Datum
  /-- Z 1: gefährdet oder setzt herab (öffentliche Ruhe, Ansehen der Republik, Kirchen). -/
  gefaehrdet : Wertung
  /-- Z 2: verrohend oder sittenwidrig. -/
  verrohend : Wertung
  /-- Z 3: geeignet, den Charakter des Tages zu stören oder religiöse Gefühle zu verletzen. -/
  stoertDenTag : Wertung

/-- Ist `d` der Karfreitag oder der 24. Dezember? -/
def besondererTag (d : Datum) : Bool :=
  istKarfreitag d.toTag || (decide (d.monat = 12) && decide (d.tag = 24))

/-- § 2 Abs 1: verboten (`ja`), nicht nach § 2 Abs 1 verboten (`nein`) oder offen; `none` vor dem 1. Jänner 2015. -/
def verboten (v : Vorhaben) : Option Wertung :=
  if gilt inKraft2015 v.tag then
    some (Wertung.oder v.gefaehrdet (Wertung.oder v.verrohend
      (Wertung.und (Wertung.ofBool (besondererTag v.tag)) v.stoertDenTag)))
  else none

/-- § 2 Abs 1 Z 3: Außerhalb des Karfreitags und des 24. Dezember zählt die Eignung zur Störung nicht; gefährdet oder verrohend
sind immer verboten. -/
theorem stoerung_nur_an_besonderen_tagen (v : Vorhaben) (h : gilt inKraft2015 v.tag = true)
    (hn : besondererTag v.tag = false) (hg : v.gefaehrdet = .nein) (hr : v.verrohend = .nein) : verboten v = some .nein := by
  simp [verboten, h, hn, hg, hr, Wertung.oder, Wertung.und, Wertung.ofBool]

example : verboten ⟨⟨2027, 3, 29⟩, .nein, .nein, .ja⟩ = some .nein :=
  stoerung_nur_an_besonderen_tagen _ (by decide) (by decide +kernel) rfl rfl

/-- § 2 Abs 1 Z 3: am Karfreitag 2027 (26. März) und am 24. Dezember 2027 verboten, wenn sie den Charakter stören. -/
theorem karfreitag_heiligabend :
    verboten ⟨⟨2027, 3, 26⟩, .nein, .nein, .ja⟩ = some .ja ∧
      verboten ⟨⟨2027, 12, 24⟩, .nein, .nein, .ja⟩ = some .ja ∧
      verboten ⟨⟨2027, 3, 26⟩, .nein, .nein, .nein⟩ = some .nein ∧
      verboten ⟨⟨2027, 3, 26⟩, .nein, .nein, .offen⟩ = some .offen ∧
      verboten ⟨⟨2027, 6, 1⟩, .nein, .ja, .nein⟩ = some .ja ∧
      verboten ⟨⟨2027, 6, 1⟩, .ja, .nein, .nein⟩ = some .ja := by
  decide +kernel

/-! ## § 13 Abs 3 und 4: Altersgrenzen bei Filmen -/

/-- Person und Film. -/
structure Kinobesuch where
  /-- Geburtsdatum; das vollendete Alter berechnet `lebensalter`. -/
  geburt : Datum
  /-- Altersfreigabe der Filmdatenbank in Jahren; `none`, wenn keine vorliegt. -/
  freigabe : Option Nat
  /-- § 13 Abs 4: Begleitung durch eine erziehungsberechtigte Person. -/
  begleitet : Bool
  /-- § 13 Abs 4: Ist die Person ein Kind (im Gesetz nicht definiert)? -/
  kind : Wertung
  tag : Datum

/-- § 13 Abs 3 und 4: Ist der Besuch zu gestatten? `none` vor dem 1. Jänner 2026. -/
def filmbesuch (b : Kinobesuch) : Option Wertung :=
  if gilt inKraft13 b.tag then
    let alter := lebensalter b.geburt b.tag
    some (match b.freigabe with
    | none => Wertung.ofBool (decide (16 ≤ alter))
    | some f =>
        Wertung.oder (Wertung.ofBool (decide (f ≤ alter)))
          (Wertung.und (Wertung.ofBool (b.begleitet && decide (f ≤ 14) && decide (f ≤ alter + 3))) b.kind))
  else none

/-- § 13 Abs 3 Satz 2: Ohne Freigabe gilt 16; am Vortag des 16. Geburtstags noch nicht, am Geburtstag schon, und die Begleitung
ändert nichts. -/
theorem ohne_freigabe_ab_16 :
    filmbesuch ⟨⟨2011, 5, 10⟩, none, true, .ja, ⟨2027, 5, 9⟩⟩ = some .nein ∧
      filmbesuch ⟨⟨2011, 5, 10⟩, none, false, .nein, ⟨2027, 5, 10⟩⟩ = some .ja := by
  decide +kernel

/-- § 13 Abs 4: Begleitet darf ein Zehnjähriger in einen Film ab 12 oder 13, nicht in einen ab 14 (vier Jahre höher), ein
Elfjähriger auch ab 14. -/
theorem begleitung_drei_jahre :
    filmbesuch ⟨⟨2017, 1, 1⟩, some 13, true, .ja, ⟨2027, 6, 1⟩⟩ = some .ja ∧
      filmbesuch ⟨⟨2017, 1, 1⟩, some 14, true, .ja, ⟨2027, 6, 1⟩⟩ = some .nein ∧
      filmbesuch ⟨⟨2016, 1, 1⟩, some 14, true, .ja, ⟨2027, 6, 1⟩⟩ = some .ja ∧
      filmbesuch ⟨⟨2016, 1, 1⟩, some 14, false, .ja, ⟨2027, 6, 1⟩⟩ = some .nein ∧
      filmbesuch ⟨⟨2016, 1, 1⟩, some 14, true, .offen, ⟨2027, 6, 1⟩⟩ = some .offen := by
  decide +kernel

/-- § 13 Abs 4 Satz 2: Bei Freigabe über 14 hilft die Begleitung nicht, auch wenn nur ein oder zwei Jahre fehlen. -/
theorem begleitung_grenze_14 (b : Kinobesuch) (f : Nat) (hf : b.freigabe = some f) (h14 : 14 < f)
    (hk : lebensalter b.geburt b.tag < f) (h : gilt inKraft13 b.tag = true) : filmbesuch b = some .nein := by
  have h1 : ¬ f ≤ lebensalter b.geburt b.tag := by omega
  have h2 : ¬ f ≤ 14 := by omega
  simp [filmbesuch, h, hf, h1, h2, Wertung.ofBool, Wertung.oder, Wertung.und]

example : filmbesuch ⟨⟨2012, 1, 1⟩, some 16, true, .ja, ⟨2027, 6, 1⟩⟩ = some .nein :=
  begleitung_grenze_14 _ 16 rfl (by decide) (by decide +kernel) (by decide)
example : filmbesuch ⟨⟨2012, 1, 1⟩, some 12, false, .nein, ⟨2027, 6, 1⟩⟩ = some .ja := by decide +kernel
example : filmbesuch ⟨⟨2012, 1, 1⟩, some 6, false, .nein, ⟨2025, 12, 31⟩⟩ = none := by decide +kernel

end AustrianLawLean.NOeVAG.Geltung
