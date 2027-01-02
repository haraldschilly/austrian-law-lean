import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner landwirtschaftliches Schulgesetz 1993 (K-LSchG): Berufsschulpflicht, Schulweg, Befreiung und Fernbleiben

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner landwirtschaftliches Schulgesetz 1993 - K-LSchG, Gesetzesnummer `20000034`: § 20
(`LKT40009955`, seit 1. September 2014), § 21 (`LKT40009956`, seit 1. September 2014), § 22 (`LKT40010799`, seit 1. Juli 2016),
§ 23 (`LKT40010800`, seit 1. Juli 2016), § 24 (`LKT40002252`, seit 25. Februar 1993), § 25 (`LKT40002253`, seit 25. Februar 1993),
§ 26 (`LKT40002254`, seit 25. Februar 1993), § 110 (`LKT40010852`, seit 1. Juli 2016); abgerufen am 1. Jänner 2027.

**Änderung seit 23. Dezember 2026.** LGBl. Nr. 94/2026 (kundgemacht am 22. Dezember 2026, Art II: in Kraft am Tag nach der
Kundmachung) ersetzt § 20 Abs 2 und § 21 Abs 1 und 2. Die Änderung war am 2. Jänner 2027 im RIS noch nicht konsolidiert
(gelesen im Landesgesetzblatt, `LGBLA_KA_20261222_94`); ihr Wortlaut steht hier *kursiv*:

* § 20 Abs 2: *Für Personen, die im Rahmen einer integrativen Ausbildung gemäß den §§ 18 und 19 LFBAG 2024 ausgebildet werden,
  besteht nach Maßgabe des § 18 Abs. 4 in Verbindung mit § 30 LFBAG 2024 die Pflicht bzw. das Recht zum Besuch der Berufsschule.*
* § 21 (anstelle der Abs 1 und 2): *Die Berufsschulpflicht besteht während der Lehrzeit bzw. der Dauer des Ausbildungsvertrages,
  soweit die Berufsschulpflicht nicht bereits in einem vorangegangenen Lehrverhältnis oder durch den Besuch einer land- und
  forstwirtschaftlichen Fachschule gemäß § 35 Abs. 1 Z 1 LFBAG 2024 erfüllt worden ist.*

Damit ist die Altersgrenze von 18 Jahren seit 23. Dezember 2026 entfallen.

Zitate:
* **§ 20 Abs 1**: „Zum Besuch der Berufsschule sind land- und forstwirtschaftliche Lehrlinge während des Lehrverhältnisses verpflichtet.“
* **§ 21 Abs 1** (bis 22. Dezember 2026): „Die Berufsschulpflicht beginnt unmittelbar nach Erfüllung der allgemeinen Schulpflicht und endet
  - unbeschadet der Bestimmungen des § 22 - spätestens mit der Vollendung des 18. Lebensjahres.“
* **§ 22 Abs 3 lit b**: „durch den Abschluss einer Fachschule.“
* **§ 23 Abs 4 Satz 3**: „Der Schulweg ist zumutbar, wenn die Berufsschule vom Schüler zu Fuß oder bei Benützung von
  Massenverkehrsmitteln in höchstens zwei Stunden erreicht werden kann.“
* **§ 24 Abs 3**: „Ein Fernbleiben von der Schule ist während der Schulzeit nur im Falle gerechtfertigter Verhinderung des Schülers zulässig.“
* **§ 24 Abs 5**: „Die Verwendung von Schülern zu häuslichen, landwirtschaftlichen oder sonstigen Arbeiten ist, soweit nicht Abs 4 lit d in
  Betracht kommt, nicht als Rechtfertigung für eine Verhinderung anzusehen.“
* **§ 24 Abs 6**: „Auf Ansuchen des Schülers kann für einzelne Stunden bis zu einem Tag der Klassenvorstand, darüber hinaus der
  Schulleiter die Erlaubnis zum Fernbleiben aus wichtigen Gründen erteilen.“
* **§ 24 Abs 7 Satz 2**: „Bei einer länger als eine Woche dauernden Erkrankung oder Erholungsbedürftigkeit kann der Schulleiter die
  Vorlage eines ärztlichen Zeugnisses verlangen.“
* **§ 25 Abs 2**: „Berufsschulpflichtige sind von der Schulbehörde von Amts wegen oder über Ansuchen vom Besuch der Berufsschule
  jeweils für ein Schuljahr oder die Dauer eines Lehrganges zu befreien, wenn die Dauer des Schulweges unzumutbar ist und ihre
  Aufnahme in ein Schülerheim wegen Überfüllung nicht möglich ist, oder wenn die Erfüllung der Berufsschulpflicht aus Gründen, die
  in der Person des Schulpflichtigen liegen, nicht zugemutet werden kann.“
* **§ 110 Abs 1**: „Wer den Bestimmungen des § 26 zuwiderhandelt, begeht eine Verwaltungsübertretung und ist von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 1000,- Euro zu bestrafen.“

## Geltungsbeginn

Vor dem 1. Juli 2016 (Fassung von § 22, § 23 und § 110) geben die Funktionen mit Stichtag kein Ergebnis (`none`). Bis 22. Dezember 2026
gilt § 21 mit der Altersgrenze, ab 23. Dezember 2026 die Fassung nach LGBl. Nr. 94/2026. Die Fassungen vor 2016 sind nicht gelesen.

## Rechtsprechung

Abgefragt am 2. Jänner 2027, nur Rechtssätze: `K-LSchG` beim Verfassungsgerichtshof, Obersten Gerichtshof, Verwaltungsgerichtshof und bei
den Landesverwaltungsgerichten, die Wörter ‚landwirtschaftlichen Berufsschule Befreiung‘ bei den letzten beiden. Kein Rechtssatz gefunden.
Das Modell folgt deshalb dem Wortlaut.

## Lesarten

* **Übergang am 23. Dezember 2026**: LGBl. Nr. 94/2026 hat keine Übergangsregel. Hat das Lehrverhältnis vor dem 23. Dezember 2026
  begonnen und war das 18. Lebensjahr bis 22. Dezember 2026 vollendet, so gab es nach der alten Fassung keine Pflicht mehr. Ob sie mit
  der neuen Fassung wieder auflebt, sagt der Text nicht: `offen`. Bei einem Lehrbeginn ab dem 23. Dezember 2026 stellt sich die Frage
  nicht: Die Pflicht besteht.
* **Frühere Erfüllung vor dem 23. Dezember 2026**: § 21 K-LSchG alt nennt sie nicht. § 30 Abs 1 LFBAG 2024 (`NOR40261402`, seit
  19. April 2024) nimmt die in einem früheren Lehrverhältnis oder durch eine Fachschule erfüllte Schulpflicht aus: ab diesem Tag
  `erfuellt`. Davor ist das Ergebnis `offen`, nach dem vollendeten 18. Lebensjahr aber `endetMit18`: Dann besteht so oder so keine
  Pflicht.
* **§ 30 Abs 1 LFBAG 2024 und die Altersgrenze**: Derselbe Satz beginnt: „Während der Lehrzeit ist die Absolvierung der land- und
  forstwirtschaftlichen Berufsschule im Rahmen der bestehenden Schulvorschriften Pflicht“. Lesart: Er verlängert die Pflicht nicht über
  die Altersgrenze des § 21 K-LSchG alt hinaus; bis 22. Dezember 2026 gilt auch nach dem 19. April 2024 `endetMit18`.
* **Widersprüchliche Eingabe**: Ein am Stichtag bestehendes Lehrverhältnis, das erst später beginnt, ergibt `none`.
* **Vollendung des 18. Lebensjahres (§ 21 Abs 1 alt)**: Das Ende fällt auf den Tag, an dem das 18. Lebensjahr vollendet ist
  (`plusJahre`). Bei einem Geburtstag am 29. Februar klemmt die Rechnung auf den 28. Februar; dieser Tag ist `offen`.
* **Der Schulweg (§ 23 Abs 4 Satz 3)**: Eingabe ist die kürzere der beiden Zeiten (zu Fuß oder mit Massenverkehrsmitteln). Bis 120 Minuten
  ist der Weg zumutbar. Über 120 Minuten sagt der Satz nichts: `offen`, nie „unzumutbar“. Die Übertragung auf die Befreiung
  (§ 25 Abs 2) ist eine Analogie.
* **„Für einzelne Stunden bis zu einem Tag“ (§ 24 Abs 6)**: „ein Tag“ sind die Unterrichtsstunden eines Schultages (Eingabe).
* **Die Rechtfertigungsgründe (§ 24 Abs 4)** stehen unter „insbesondere“. Ist bei einem genannten Grund die Bedingung nicht erfüllt,
  folgt daraus kein „nein“, sondern `offen`.

## Nicht modelliert

* **Besuch nach dem Ende der Lehre:** Nach § 60 Abs 1 darf die Berufsschule noch bis zum Ende dieses Unterrichtsjahres besucht werden
  (§ 61 Abs 2 lit b). `keinLehrverhaeltnis` heißt nur, dass § 20 Abs 1 keine Pflicht begründet.
* Ausschluss (§ 68), schulfreie Tage (§ 13) und Befreiung von einzelnen Gegenständen (§ 46).
* § 22 Abs 1, 2, 3 lit a, 4 bis 7 (Fachrichtung, erste Schulstufe einer Fachschule, Ausschluss, Anordnung, Schulzeit in anderen Ländern,
  nicht öffentliche Berufsschulen).
* § 23 Abs 1 bis 3, 5 bis 7 und Abs 4 Satz 1 und 2 (Zuweisung, Heimplatz, Ermessen).
* § 24 Abs 1 (Besuchspflicht), Abs 7 Satz 1 (Benachrichtigung ohne Aufschub); die Dauer der Befreiung (§ 25 Abs 2: Schuljahr oder
  Lehrgang).
* § 26 Abs 3 (Lern- und Arbeitsmittel); § 110 Abs 2 (Privatschulen).
* Die integrative Ausbildung nach dem LFBAG 2024 (bis 22. Dezember 2026: K-LFBAO): `offen`.
* § 1 bis § 19, § 27 bis § 109 (Schulorganisation, Prüfungen, Schülerheime); zur Aufnahme in die Fachschule siehe `KrntLSchG.Fachschule`.
* Verordnungen unter dem Gesetz: für die Berufsschulpflicht nicht gelesen; aus der Schulverordnung (`20000290`) führt
  `KrntLSchG.Fachschule` nur § 7 Abs 4.

@nicht-modelliert 20000034/p22@LKT40010799/abs1: welche Fachrichtung zu besuchen ist; das Modell fragt nur, ob die Pflicht besteht
@nicht-modelliert 20000034/p22@LKT40010799/abs2: Ersatz-Fachrichtung Landwirtschaft, wie Abs 1
@nicht-modelliert 20000034/p22@LKT40010799/abs3/lita: Erfüllung nur der ersten Schulstufe durch eine Fachschule; das Modell führt keine Schulstufen
@nicht-modelliert 20000034/p22@LKT40010799/abs4: wer die Fachschule ohne Abschluss verlässt, hat im Modell keinen Abschluss und bleibt pflichtig; der Besuch bis zum Ende ist nicht eigens gerechnet
@nicht-modelliert 20000034/p22@LKT40010799/abs5: Anordnung der Schulbehörde, eine Fachschule zu besuchen (durch LGBl. Nr. 94/2026 geändert)
@nicht-modelliert 20000034/p22@LKT40010799/abs6: Anrechnung von Schulzeit aus einem anderen Bundesland, je Schulstufe zu prüfen
@nicht-modelliert 20000034/p22@LKT40010799/abs7: private Berufsschule ohne Öffentlichkeitsrecht mit jährlicher Prüfung
@nicht-modelliert 20000034/p24@LKT40002252/t1: Überschrift
@nicht-modelliert 20000034/p24@LKT40002252/abs1: allgemeine Besuchspflicht; ihre Folgen stehen in den Abs 3 bis 7
@nicht-modelliert 20000034/p24@LKT40002252/abs2: religiöse Übungen und Veranstaltungen
@nicht-modelliert 20000034/p25@LKT40002253/t1: Überschrift
@nicht-modelliert 20000034/p26@LKT40002254/t1: Überschrift
@nicht-modelliert 20000034/p26@LKT40002254/abs2: entfallen
@nicht-modelliert 20000034/p26@LKT40002254/abs3: Ausstattung mit Lern- und Arbeitsmitteln
@nicht-modelliert 20000034/p110@LKT40010852/abs2: Übertretungen beim Führen von Privatschulen und Schülerheimen
@nicht-modelliert 20000034/p23@LKT40010800/abs1: Zuweisung als Aufnahmevoraussetzung; kein Anspruch und keine Pflicht eines Lehrlings hängt im Modell davon ab
@nicht-modelliert 20000034/p23@LKT40010800/abs2: Zuweisung durch die Schulbehörde und Besuch der bestimmten Schule
@nicht-modelliert 20000034/p23@LKT40010800/abs3: Zuweisung während des Unterrichtsjahres
@nicht-modelliert 20000034/p23@LKT40010800/abs5: Pflicht, die zugewiesene Schule zu besuchen
@nicht-modelliert 20000034/p23@LKT40010800/abs6: Aufnahme über Landesgrenzen nach Vereinbarung
@nicht-modelliert 20000034/p23@LKT40010800/abs7: nicht für Privatschulen

## Befunde

* **Keine Altersgrenze seit 23. Dezember 2026** (`neu_ohne_altersgrenze`): Wer in einem Lehrverhältnis steht und die Berufsschulpflicht
  noch nicht erfüllt hat, ist auch nach dem 18. Geburtstag pflichtig, wenn die Lehre ab dem 23. Dezember 2026 begonnen hat oder er oder
  sie am 22. Dezember 2026 noch nicht 18 war.
* **Befreiung wegen des Schulweges braucht beides** (`weg_ohne_heim_ueberfuellt`): Der unzumutbare Schulweg genügt nicht; die Aufnahme
  in ein Schülerheim muss außerdem wegen Überfüllung nicht möglich sein.
* **Arbeit ist keine Rechtfertigung** (`nein_nur_bei_arbeit`): außer sie fällt unter ein außergewöhnliches Ereignis (Abs 4 lit d).
-/

-- Modultabelle: §§ 20 bis 26 und 110 Kärntner landwirtschaftliches Schulgesetz 1993 (Berufsschulpflicht vor und nach LGBl. Nr. 94/2026, Schulweg, Befreiung, Fernbleiben, Strafe) | `neu_ohne_altersgrenze`, `befreiung_person_genuegt`, `schulweg_ueber_120_nie_nein`, `weg_ohne_heim_ueberfuellt`

namespace AustrianLawLean.KrntLSchG.Berufsschulpflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen über eine Person (Eingaben, alle Pflichtfelder). -/
structure Lage where
  /-- § 20 Abs 1: land- und forstwirtschaftliches Lehrverhältnis besteht am Prüfungstag. -/
  lehrverhaeltnis : Bool
  /-- § 20 Abs 2: integrative Ausbildung. -/
  integrativ : Bool
  /-- § 21 Abs 1 (alt): die allgemeine Schulpflicht ist erfüllt. -/
  allgemeineSchulpflichtErfuellt : Bool
  /-- § 22 Abs 3 lit b: eine Fachschule der gleichen Fachrichtung ist abgeschlossen. -/
  fachschuleAbgeschlossen : Bool
  /-- § 21 (neu): die Pflicht wurde in einem früheren Lehrverhältnis oder durch eine Fachschule gemäß § 35 Abs 1 Z 1 LFBAG 2024 erfüllt. -/
  vorherErfuellt : Bool
  /-- Geburtstag der Person (für § 21 Abs 1 alt und den Übergang). -/
  geburt : Datum
  /-- Erster Tag des Lehrverhältnisses (für den Übergang am 23. Dezember 2026; ohne Lehrverhältnis ohne Bedeutung). -/
  lehrbeginn : Datum

/-- Ergebnis der Berufsschulpflicht. -/
inductive Pflicht where
  /-- Die Pflicht besteht. -/
  | besteht
  /-- Kein Lehrverhältnis: keine Pflicht nach § 20 Abs 1. -/
  | keinLehrverhaeltnis
  /-- Die Pflicht beginnt erst nach Erfüllung der allgemeinen Schulpflicht (§ 21 Abs 1 alt). -/
  | nochNichtBegonnen
  /-- Die Pflicht ist schon erfüllt (§ 22 Abs 3 lit b, § 21 neu). -/
  | erfuellt
  /-- Die Pflicht endet spätestens mit der Vollendung des 18. Lebensjahres (§ 21 Abs 1 alt). -/
  | endetMit18
  /-- Offen: integrative Ausbildung, der Tag der Klemmung des 29. Februars oder der Übergang am 23. Dezember 2026. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Tag, an dem das 18. Lebensjahr vollendet ist (`plusJahre` klemmt den 29. Februar auf den 28. Februar). -/
def achtzehnter (geburt : Datum) : Datum := geburt.plusJahre 18

/-- Geburt am 29. Februar und der 28. Februar eines Jahres ohne Schalttag als Vollendungstag (Lesart, offen). -/
def klemmeOffen (geburt tag : Datum) : Bool :=
  geburt.monat == 2 && geburt.tag == 29 && tag == achtzehnter geburt && tag.tag == 28

/-- Erster Tag der Fassung nach LGBl. Nr. 94/2026. -/
def neuAb : Datum := ⟨2026, 12, 23⟩

/-- Seit diesem Tag gilt § 30 LFBAG 2024 (`NOR40261402`). -/
def lfbagAb : Datum := ⟨2024, 4, 19⟩

/-- Der erste Tag, für den das Modell rechnet. -/
def fassungsbeginn : Datum := ⟨2016, 7, 1⟩

/-- Berufsschulpflicht in der Fassung bis 22. Dezember 2026 (§ 20, § 21 Abs 1 und 2, § 22 Abs 3 lit b).

@key 20000034/p20@LKT40009955/abs1
@key 20000034/p20@LKT40009955/abs2
@key 20000034/p21@LKT40009956/abs1
@key 20000034/p21@LKT40009956/abs2
@key 20000034/p22@LKT40010799/abs3/satz1
@key 20000034/p22@LKT40010799/abs3/litb -/
def pflichtAlt (l : Lage) (tag : Datum) : Pflicht :=
  if l.integrativ then .offen
  else if l.lehrverhaeltnis = false then .keinLehrverhaeltnis
  else if l.fachschuleAbgeschlossen then .erfuellt
  else if l.vorherErfuellt then
    if tag.lt lfbagAb then (if !klemmeOffen l.geburt tag && (achtzehnter l.geburt).le tag then .endetMit18 else .offen) else .erfuellt
  else if l.allgemeineSchulpflichtErfuellt = false then .nochNichtBegonnen
  else if klemmeOffen l.geburt tag then .offen
  else if (achtzehnter l.geburt).le tag then .endetMit18
  else .besteht

/-- Berufsschulpflicht seit 23. Dezember 2026 (§ 21 nach LGBl. Nr. 94/2026): während der Lehrzeit, soweit nicht schon erfüllt. Läuft die
    Lehre schon vor diesem Tag und war die Person nach der alten Fassung wegen des Alters frei, ist das Ergebnis `offen` (keine
    Übergangsregel). -/
def pflichtNeu (l : Lage) : Pflicht :=
  if l.integrativ then .offen
  else if l.lehrverhaeltnis = false then .keinLehrverhaeltnis
  else if l.vorherErfuellt || l.fachschuleAbgeschlossen then .erfuellt
  else if l.lehrbeginn.lt neuAb && (achtzehnter l.geburt).lt neuAb then .offen
  else .besteht

/-- Die Berufsschulpflicht am `stichtag` in der damals geltenden Fassung; vor dem 1. Juli 2016 und bei einem Lehrverhältnis, das erst nach
    dem `stichtag` beginnt, `none`. -/
def pflichtAm (stichtag : Datum) (l : Lage) : Option Pflicht :=
  if stichtag.lt fassungsbeginn || (l.lehrverhaeltnis && stichtag.lt l.lehrbeginn) then none
  else if stichtag.lt neuAb then some (pflichtAlt l stichtag)
  else some (pflichtNeu l)

/-! ## Schulweg (§ 23 Abs 4 Satz 3) -/

/-- Zumutbarkeit des Schulweges nach § 23 Abs 4 Satz 3. Eingabe: die kürzere Zeit in Minuten, zu Fuß oder mit Massenverkehrsmitteln
    (`none`: nicht angegeben). Bis 120 Minuten `ja`; darüber schweigt der Text, also `offen`.

@key 20000034/p23@LKT40010800/abs4 -/
def schulwegZumutbar : Option Nat → Wertung
  | none => .offen
  | some m => if m ≤ 120 then .ja else .offen

/-! ## Befreiung (§ 25) -/

/-- Tatsachen und Wertungen zur Befreiung. -/
structure Befreiungsfall where
  /-- Die Person ist berufsschulpflichtig (§ 25 Abs 2: „Berufsschulpflichtige“). -/
  berufsschulpflichtig : Bool
  /-- § 25 Abs 1: Die Person ist Jugendlicher (das Gesetz nennt an der Stelle keine Altersgrenze). -/
  jugendlich : Bool
  /-- § 25 Abs 1: physisch oder psychisch behindert und der Schulbesuch nicht zumutbar. -/
  behindertUnzumutbar : Wertung
  /-- § 25 Abs 2: die Dauer des Schulweges ist unzumutbar. -/
  wegUnzumutbar : Wertung
  /-- § 25 Abs 2: Aufnahme in ein Schülerheim wegen Überfüllung nicht möglich. -/
  heimUeberfuellt : Bool
  /-- § 25 Abs 2: Gründe in der Person machen die Berufsschulpflicht unzumutbar. -/
  personUnzumutbar : Wertung

/-- Ergebnis der Befreiung. -/
inductive Befreiung where
  /-- Die Schulbehörde hat zu befreien (Abs 1 ganz oder teilweise, Abs 2 für ein Schuljahr oder einen Lehrgang). -/
  | geboten
  /-- Die Voraussetzungen von § 25 Abs 1 und 2 sind nicht erfüllt. -/
  | nichtErfuellt
  /-- Die Person ist nicht berufsschulpflichtig; § 25 betrifft sie nicht. -/
  | nichtPflichtig
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 1 und 2.

@key 20000034/p25@LKT40002253/abs1
@key 20000034/p25@LKT40002253/abs2 -/
def befreiung (f : Befreiungsfall) : Befreiung :=
  if f.berufsschulpflichtig = false then .nichtPflichtig
  else
    let weg := Wertung.und f.wegUnzumutbar (Wertung.ofBool f.heimUeberfuellt)
    let behindert := Wertung.und (Wertung.ofBool f.jugendlich) f.behindertUnzumutbar
    match Wertung.oder behindert (Wertung.oder weg f.personUnzumutbar) with
    | .ja => .geboten
    | .nein => .nichtErfuellt
    | .offen => .offen

/-- § 25 Abs 3: Eine Befreiung ist zu widerrufen, wenn die Voraussetzungen nicht mehr gegeben sind.

@key 20000034/p25@LKT40002253/abs3 -/
def zuWiderrufen (voraussetzungenNochGegeben : Wertung) : Wertung := Wertung.nicht voraussetzungenNochGegeben

/-! ## Fernbleiben (§ 24) -/

/-- Grund für das Fernbleiben nach § 24 Abs 4 und 5. -/
inductive Grund where
  /-- Abs 4 lit a: Krankheit des Schülers. -/
  | krankheit
  /-- Abs 4 lit b: mit der Gefahr der Übertragung verbundene Krankheit von Hausangehörigen. -/
  | angehoerigeAnsteckend
  /-- Abs 4 lit c: Krankheit der Eltern oder Angehörigen, die vorübergehend die Hilfe des Schülers brauchen. -/
  | angehoerigeHilfe
  /-- Abs 4 lit d: außergewöhnliches Ereignis (Wertung). -/
  | ausserordentlich (w : Wertung)
  /-- Abs 4 lit e: Ungangbarkeit des Schulweges oder schlechte Witterung mit Gefährdung der Gesundheit (Wertung). -/
  | wegOderWetter (gefaehrdet : Wertung)
  /-- Abs 5: häusliche, landwirtschaftliche oder sonstige Arbeit, die nicht unter lit d fällt. -/
  | arbeit
  /-- Ein Grund, den die Liste nicht nennt. -/
  | sonstiger

/-- Rechtfertigung der Verhinderung (§ 24 Abs 4 und 5). Die Liste ist nicht abschließend: Was bei lit d oder e nicht feststeht, ist `offen`.

@key 20000034/p24@LKT40002252/abs3
@key 20000034/p24@LKT40002252/abs4
@key 20000034/p24@LKT40002252/abs5 -/
def rechtfertigt : Grund → Wertung
  | .krankheit => .ja
  | .angehoerigeAnsteckend => .ja
  | .angehoerigeHilfe => .ja
  | .ausserordentlich w => if w = .ja then .ja else .offen
  | .wegOderWetter g => if g = .ja then .ja else .offen
  | .arbeit => .nein
  | .sonstiger => .offen

/-- Wer die Erlaubnis zum Fernbleiben erteilt. -/
inductive Zustaendig where
  /-- Der Klassenvorstand. -/
  | klassenvorstand
  /-- Der Schulleiter. -/
  | schulleiter
  deriving DecidableEq, Repr

/-- Zuständigkeit nach § 24 Abs 6: für einzelne Stunden bis zu einem Schultag der Klassenvorstand, darüber der Schulleiter.

@key 20000034/p24@LKT40002252/abs6 -/
def zustaendig (stundenBegehrt schultagStunden : Nat) : Zustaendig :=
  if stundenBegehrt ≤ schultagStunden then .klassenvorstand else .schulleiter

/-- Liegt ein wichtiger Grund vor (§ 24 Abs 6 Satz 2)? Tätigkeiten der Schülervertretung sind es jedenfalls; sonst eine Wertung. -/
def wichtigerGrund (schuelervertretung : Bool) (sonst : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool schuelervertretung) sonst

/-- Darf der Schulleiter ein ärztliches Zeugnis verlangen (§ 24 Abs 7 Satz 2)? `tage` ist die Dauer der Erkrankung oder
    Erholungsbedürftigkeit. Bis zu einer Woche sagt der Satz nichts: `offen`.

@key 20000034/p24@LKT40002252/abs7 -/
def zeugnisVerlangbar (tage : Nat) : Wertung := if 7 < tage then .ja else .offen

/-! ## Verantwortung und Strafe (§ 26, § 110) -/

/-- Wer nach § 26 Abs 1 für die Erfüllung der Schulpflicht sorgt. -/
inductive Verantwortlich where
  /-- Eigenberechtigt: die Person selbst. -/
  | selbst
  /-- Minderjährig: die Eltern oder Erziehungsberechtigten, die Person neben ihnen. -/
  | eltern
  /-- Minderjährig im Haushalt des Lehrherrn: der Lehrherr anstelle der Eltern, die Person neben ihm. -/
  | lehrherr
  /-- Volljährig, nicht eigenberechtigt: der Satz über die Minderjährigen und Eigenberechtigten trifft nicht zu. -/
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1.

@key 20000034/p26@LKT40002254/abs1 -/
def verantwortlich (minderjaehrig eigenberechtigt wohntBeimLehrherrn : Bool) : Verantwortlich :=
  if minderjaehrig then (if wohntBeimLehrherrn then .lehrherr else .eltern)
  else if eigenberechtigt then .selbst
  else .offen

/-- Strafdrohung. -/
inductive Strafdrohung where
  /-- Geldstrafe bis zum Betrag in Cent; Ersatzfreiheitsstrafen werden nicht verhängt (§ 110 Abs 3). -/
  | geldBis (cent : Nat)
  /-- § 110 Abs 1 trifft nicht zu. -/
  | nichtNachAbs1
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 110 Abs 1: Wer § 26 zuwiderhandelt, ist mit bis zu 1000 Euro zu bestrafen. Vor dem 1. Juli 2016 `none`.

@key 20000034/p110@LKT40010852/abs1
@key 20000034/p110@LKT40010852/abs3 -/
def strafeAm (tag : Datum) (verstossGegen26 : Wertung) : Option Strafdrohung :=
  if tag.lt fassungsbeginn then none
  else some (match verstossGegen26 with
    | .ja => .geldBis 100000
    | .nein => .nichtNachAbs1
    | .offen => .offen)

/-! ## Beweise -/

/-- Ausgewiesen (entfaltet die Definition). Bis 22. Dezember 2026: Am oder nach der Vollendung des 18. Lebensjahres ist die Pflicht beendet
    (§ 21 Abs 1 alt). -/
theorem achtzehnter_endet (l : Lage) (tag : Datum) (h1 : l.integrativ = false) (h2 : l.lehrverhaeltnis = true)
    (h3 : l.fachschuleAbgeschlossen = false) (h4 : l.allgemeineSchulpflichtErfuellt = true)
    (h5 : klemmeOffen l.geburt tag = false) (h6 : (achtzehnter l.geburt).le tag = true) (h7 : l.vorherErfuellt = false) :
    pflichtAlt l tag = .endetMit18 := by
  simp [pflichtAlt, h1, h2, h3, h4, h5, h6, h7]

/-- Seit 23. Dezember 2026 gibt es keine Altersgrenze: Wer in der Lehre steht, die Pflicht noch nicht erfüllt hat und entweder die Lehre
    ab dem 23. Dezember 2026 begonnen hat oder an diesem Tag noch nicht 18 war, ist pflichtig, an jedem Tag der Lehre ab dem
    23. Dezember 2026. -/
theorem neu_ohne_altersgrenze (l : Lage) (t : Datum) (ht : t.lt neuAb = false) (hf : t.lt fassungsbeginn = false)
    (hl : t.lt l.lehrbeginn = false) (h1 : l.integrativ = false) (h2 : l.lehrverhaeltnis = true)
    (h3 : l.vorherErfuellt = false) (h4 : l.fachschuleAbgeschlossen = false)
    (h5 : l.lehrbeginn.lt neuAb = false ∨ (achtzehnter l.geburt).lt neuAb = false) : pflichtAm t l = some .besteht := by
  have h : pflichtNeu l = .besteht := by
    rcases h5 with h5 | h5 <;> simp [pflichtNeu, h1, h2, h3, h4, h5]
  simp [pflichtAm, ht, hf, hl, h]

/-- Bis 120 Minuten ist der Schulweg zumutbar (§ 23 Abs 4 Satz 3). -/
theorem schulweg_bis_120_zumutbar (m : Nat) (h : m ≤ 120) : schulwegZumutbar (some m) = .ja := by
  simp [schulwegZumutbar, h]

/-- Über 120 Minuten schweigt der Text: das Ergebnis ist nie `nein`. -/
theorem schulweg_ueber_120_nie_nein (m : Nat) : schulwegZumutbar (some m) ≠ .nein := by
  simp only [schulwegZumutbar]; split <;> decide

/-- Ohne Überfüllung des Heimes befreit der Schulweg allein nicht (§ 25 Abs 2: „und“). -/
theorem weg_ohne_heim_ueberfuellt (w : Wertung) : befreiung ⟨true, true, .nein, w, false, .nein⟩ = .nichtErfuellt := by
  cases w <;> rfl

/-- Gründe in der Person genügen allein (§ 25 Abs 2: „oder“). -/
theorem befreiung_person_genuegt (j : Bool) (b w : Wertung) (h : Bool) : befreiung ⟨true, j, b, w, h, .ja⟩ = .geboten := by
  cases j <;> cases b <;> cases w <;> cases h <;> rfl

/-- Ausgewiesen (entfaltet die Definition): Arbeit in Haushalt oder Landwirtschaft ist keine Rechtfertigung (§ 24 Abs 5). -/
theorem arbeit_keine_rechtfertigung : rechtfertigt .arbeit = .nein := rfl

/-- Kein anderer Grund ergibt ein sicheres Nein: Die Liste des § 24 Abs 4 ist nicht abschließend. -/
theorem nein_nur_bei_arbeit (g : Grund) (h : rechtfertigt g = .nein) : g = .arbeit := by
  cases g with
  | arbeit => rfl
  | ausserordentlich w => cases w <;> simp [rechtfertigt] at h
  | wegOderWetter w => cases w <;> simp [rechtfertigt] at h
  | _ => simp [rechtfertigt] at h

/-! ## Beispiele -/

/-- Lehrling, geboren am 10. Mai 2009, allgemeine Schulpflicht erfüllt. -/
def musterLehrling : Lage := ⟨true, false, true, false, false, ⟨2009, 5, 10⟩, ⟨2025, 9, 1⟩⟩

/-- Anwendung der allgemeinen Sätze auf Daten. -/
example : pflichtAm ⟨2027, 5, 10⟩ musterLehrling = some .besteht :=
  neu_ohne_altersgrenze musterLehrling _ (by decide) (by decide) (by decide) rfl rfl rfl rfl (Or.inr (by decide))
example : pflichtAlt musterLehrling ⟨2027, 5, 10⟩ = .endetMit18 :=
  achtzehnter_endet musterLehrling _ rfl rfl rfl rfl (by decide) (by decide) rfl
example : befreiung ⟨true, true, .nein, .nein, false, .ja⟩ = .geboten := befreiung_person_genuegt true .nein .nein false
/-- Früher erfüllt, vor dem 19. April 2024, aber schon über 18: keine Pflicht. -/
example : pflichtAm ⟨2024, 1, 10⟩ { musterLehrling with vorherErfuellt := true, geburt := ⟨2000, 1, 1⟩, lehrbeginn := ⟨2023, 9, 1⟩ }
    = some .endetMit18 := by decide

/-- Vor dem 18. Geburtstag pflichtig; der Tag vor LGBl. Nr. 94/2026 kennt noch die Altersgrenze. -/
example : pflichtAm ⟨2026, 9, 1⟩ musterLehrling = some .besteht := by decide
example : pflichtAm ⟨2027, 5, 9⟩ musterLehrling = some .besteht := by decide
/-- Nach dem 18. Geburtstag am 10. Mai 2027 bleibt die Pflicht (neue Fassung). -/
example : pflichtAm ⟨2027, 5, 10⟩ musterLehrling = some .besteht := by decide
/-- Die alte Fassung hätte an diesem Tag das Ende ergeben. -/
example : pflichtAlt musterLehrling ⟨2027, 5, 10⟩ = .endetMit18 := by decide

/-- Der Wechsel: geboren am 23. Dezember 2008, 18 erst am 23. Dezember 2026. -/
example : pflichtAm ⟨2026, 12, 22⟩ { musterLehrling with geburt := ⟨2008, 12, 23⟩ } = some .besteht := by decide
example : pflichtAm ⟨2026, 12, 23⟩ { musterLehrling with geburt := ⟨2008, 12, 23⟩ } = some .besteht := by decide
/-- Geboren am 22. Dezember 2008: die alte Fassung hat am 22. Dezember 2026 geendet, danach offen. -/
example : pflichtAm ⟨2026, 12, 22⟩ { musterLehrling with geburt := ⟨2008, 12, 22⟩ } = some .endetMit18 := by decide
example : pflichtAm ⟨2026, 12, 23⟩ { musterLehrling with geburt := ⟨2008, 12, 22⟩ } = some .offen := by decide
/-- Lehrbeginn am 22. Dezember 2026 bleibt offen, ab 23. Dezember 2026 besteht die Pflicht auch für Erwachsene. -/
example : pflichtAm ⟨2027, 2, 1⟩ { musterLehrling with geburt := ⟨2000, 1, 1⟩, lehrbeginn := ⟨2026, 12, 22⟩ } = some .offen := by decide
example : pflichtAm ⟨2027, 2, 1⟩ { musterLehrling with geburt := ⟨2000, 1, 1⟩, lehrbeginn := ⟨2026, 12, 23⟩ } = some .besteht := by decide
example : pflichtAm ⟨2027, 2, 1⟩ { musterLehrling with lehrbeginn := ⟨2027, 2, 2⟩ } = none := by decide
/-- Frühere Erfüllung vor dem 23. Dezember 2026: seit § 30 LFBAG 2024 erfüllt, davor offen. -/
example : pflichtAm ⟨2024, 4, 18⟩ { musterLehrling with vorherErfuellt := true, lehrbeginn := ⟨2023, 9, 1⟩ } = some .offen := by decide
example : pflichtAm ⟨2024, 4, 19⟩ { musterLehrling with vorherErfuellt := true, lehrbeginn := ⟨2023, 9, 1⟩ } = some .erfuellt := by decide

/-- Abschluss der Fachschule, ohne Lehrverhältnis, allgemeine Schulpflicht offen, integrativ. -/
example : pflichtAm ⟨2027, 1, 2⟩ { musterLehrling with fachschuleAbgeschlossen := true } = some .erfuellt := by decide
example : pflichtAm ⟨2027, 1, 2⟩ { musterLehrling with vorherErfuellt := true } = some .erfuellt := by decide
example : pflichtAm ⟨2027, 1, 2⟩ { musterLehrling with lehrverhaeltnis := false } = some .keinLehrverhaeltnis := by decide
example : pflichtAm ⟨2026, 1, 2⟩ { musterLehrling with allgemeineSchulpflichtErfuellt := false } = some .nochNichtBegonnen := by decide
example : pflichtAm ⟨2027, 1, 2⟩ { musterLehrling with integrativ := true } = some .offen := by decide

/-- Geburt am 29. Februar 2008: am 28. Februar 2026 offen, am 1. März 2026 beendet. -/
example : pflichtAlt { musterLehrling with geburt := ⟨2008, 2, 29⟩ } ⟨2026, 2, 28⟩ = .offen := by decide
example : pflichtAlt { musterLehrling with geburt := ⟨2008, 2, 29⟩ } ⟨2026, 3, 1⟩ = .endetMit18 := by decide

/-- Erster Tag des Modells. -/
example : pflichtAm ⟨2016, 6, 30⟩ musterLehrling = none := by decide
example : (pflichtAm ⟨2016, 7, 1⟩ { musterLehrling with lehrbeginn := ⟨2015, 9, 1⟩ }).isSome = true := by decide

/-- 120 Minuten sind zumutbar, 121 offen, keine Angabe offen. -/
example : schulwegZumutbar (some 120) = .ja := rfl
example : schulwegZumutbar (some 121) = .offen := rfl
example : schulwegZumutbar none = .offen := rfl

/-- Befreiung: Behinderung, Weg mit überfülltem Heim, offene Wertung, nicht pflichtig. -/
example : befreiung ⟨true, true, .ja, .nein, false, .nein⟩ = .geboten := rfl
example : befreiung ⟨true, false, .ja, .nein, false, .nein⟩ = .nichtErfuellt := rfl
example : befreiung ⟨true, true, .nein, .ja, true, .nein⟩ = .geboten := rfl
example : befreiung ⟨true, true, .nein, .offen, true, .nein⟩ = .offen := rfl
example : befreiung ⟨false, true, .ja, .ja, true, .ja⟩ = .nichtPflichtig := rfl
example : zuWiderrufen .nein = .ja := rfl
example : zuWiderrufen .ja = .nein := rfl

/-- Fernbleiben. -/
example : rechtfertigt (.ausserordentlich .ja) = .ja := rfl
example : rechtfertigt (.wegOderWetter .nein) = .offen := rfl
example : zustaendig 6 6 = .klassenvorstand := rfl
example : zustaendig 7 6 = .schulleiter := rfl
example : wichtigerGrund true .nein = .ja := rfl
example : wichtigerGrund false .nein = .nein := rfl

/-- Zeugnis: sieben Tage offen, acht Tage darf der Schulleiter es verlangen. -/
example : zeugnisVerlangbar 7 = .offen := rfl
example : zeugnisVerlangbar 8 = .ja := rfl

/-- Verantwortung und Strafe. -/
example : verantwortlich true false true = .lehrherr := rfl
example : verantwortlich true false false = .eltern := rfl
example : verantwortlich false true true = .selbst := rfl
example : verantwortlich false false false = .offen := rfl
example : strafeAm ⟨2027, 1, 2⟩ .ja = some (.geldBis 100000) := by decide
example : strafeAm ⟨2027, 1, 2⟩ .nein = some .nichtNachAbs1 := by decide
example : strafeAm ⟨2016, 6, 30⟩ .ja = none := by decide

end AustrianLawLean.KrntLSchG.Berufsschulpflicht
