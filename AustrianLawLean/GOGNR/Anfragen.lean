import AustrianLawLean.GOGNR.Fristen

/-!
# Anfragen, Dringliche Anfragen und Aktuelle Stunde (§§ 91, 92, 93, 97a GOG-NR)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Geschäftsordnungsgesetz 1975 (GOG-NR, Gesetzesnummer 10000576): § 91
(`NOR40166736`), § 92 (`NOR12015940`), § 93 (`NOR12015941`), § 97a (`NOR12014663`). Eine Fassung ab 2027 ist im RIS für keine dieser
Bestimmungen kundgemacht (Abfrage mit dem Fassungsdatum 1. Jänner 2028 liefert dieselben Dokumentnummern).

Zitate:
* **§ 91 Abs 1 Satz 2 GOG-NR:** „Sie müssen mit den eigenhändig beigesetzten Unterschriften von wenigstens fünf Abgeordneten, den Fragesteller eingeschlossen, versehen sein und sind dem Befragten durch die Parlamentsdirektion mitzuteilen.“
* **§ 91 Abs 4 Satz 1 GOG-NR:** „Der Befragte hat innerhalb von zwei Monaten nach Übergabe der Anfrage an den Präsidenten mündlich oder schriftlich zu antworten.“
* **§ 92 Abs 1 und 2 GOG-NR:** „Fünf Abgeordnete können vor Eingang in die Tagesordnung verlangen, daß über die schriftliche Beantwortung einer Anfrage gemäß § 91 Abs. 1 eine Debatte nach den §§ 57a und 57b stattfindet. Abgeordnete, die demselben Klub angehören, können eine solche Debatte nur einmal pro Sitzungswoche verlangen. […] (2) Verlangen gemäß Abs. 1 können nur hinsichtlich solcher schriftlicher Beantwortungen einer Anfrage eingebracht werden, die innerhalb der letzten zwei Monate im Nationalrat eingelangt sind.“
* **§ 93 Abs 1 GOG-NR:** „Fünf Abgeordnete können vor Eingang in die Tagesordnung verlangen, daß eine zum selben Zeitpunkt einzubringende schriftliche Anfrage an ein Mitglied der Bundesregierung vom Fragesteller nach Erledigung der Tagesordnung, spätestens jedoch 15 Uhr, frühestens aber drei Stunden nach Eingang in die Tagesordnung, mündlich begründet werde und hierauf eine Debatte über den Gegenstand stattfinde. Kein Abgeordneter darf jedoch innerhalb eines Jahres mehr als ein solches Verlangen unterzeichnen.“
* **§ 93 Abs 2 GOG-NR:** „Darüber hinaus kann jeder Klub pro Jahr weitere vier Verlangen im Sinne des Abs. 1 einbringen, wobei diese einen Verweis auf die gegenständliche Gesetzesbestimmung beinhalten müssen und von fünf Abgeordneten dieses Klubs zu unterzeichnen sind. Solche Unterstützungsunterschriften sind nicht in Abs. 1 einzurechnen.“
* **§ 93 Abs 5 GOG-NR:** „Dem Begründer steht eine Redezeit von 20 Minuten zu. Jedem Redner kommt in der darauffolgenden Debatte eine Redezeit von zehn Minuten und jedem Klub eine Gesamtredezeit von insgesamt 25 Minuten zu.“
* **§ 97a Abs 1 Satz 1 GOG-NR:** „Die Plenarberatungen einer Sitzungswoche werden mit einer Aktuellen Stunde eingeleitet, wenn dies von fünf Abgeordneten schriftlich spätestens 48 Stunden vorher — Samstage, Sonntage und gesetzliche Feiertage nicht eingerechnet — unter gleichzeitiger Bekanntgabe des Themas verlangt wird.“

Der Tag der Übergabe zählt nicht mit; die Frist von zwei Monaten rechnet das Modell nach der Klemmregel (`Grundlagen.Datum.plusMonate`),
das GOG-NR enthält keine eigene Fristenregel (vgl. `GOGNR/Fristen.lean`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "GOG-NR §91"`, `"GOG-NR §93"` und `"GOG-NR §97a"` beim VfGH und beim VwGH, je 0 Treffer. Keine
Rechtsprechung zu diesen Bestimmungen im RIS gefunden.

## Befunde

* **Fünf Unterschriften, die Frage eingeschlossen (`anfrageGueltig`, `anfrage_grenze`):** Vier Unterschriften genügen nicht, fünf genügen.
* **Zwei Monate (`beantwortungSpaetestens`, `beantwortung_zwei_monate`):** Eine am 31. Dezember 2026 übergebene Anfrage ist spätestens am 28. Februar 2027 zu beantworten (Klemmregel); wer nach dem 28. Februar antwortet, antwortet verspätet. Das Gesetz sagt nichts über die Folge einer Verspätung (nur die Debatte nach § 92 Abs 1 über eine eingelangte Beantwortung).
* **Debatte über die Beantwortung (`debatteUeberBeantwortung`, `debatte_zwei_monate_grenze`):** Das Verlangen ist nur für Beantwortungen zulässig, die innerhalb der letzten zwei Monate im Nationalrat eingelangt sind; ein Einlangen am 10. Oktober 2027 genügt noch am 10. Dezember 2027, nicht mehr am 11. Dezember (Lesart: „innerhalb der letzten zwei Monate“ endet mit dem Tag gleicher Benennung, vgl. `Fristen.lean`). Die Hemmung durch die tagungsfreie Zeit (§ 107, der § 92 Abs 2 nennt) ist in `GOGNR/Fristen.lean` modelliert (`Fristen.endeMitHemmung`) und hier nicht angewandt (`debatte_gehemmt`).
* **Dringliche Anfrage (`dringlicheWeg`, `dringliche_wege`):** Ein Abgeordneter darf pro Jahr nur ein Verlangen nach Abs 1 unterzeichnen; zusätzlich kann jeder Klub vier Verlangen mit fünf Unterschriften seiner Abgeordneten einbringen (Abs 2), und ein Antrag nach Abs 3 geht über einen Beschluss. Mit Verlangen im Jahr: das erste Verlangen eines Abgeordneten über Abs 1, danach nur noch über Abs 2 (bis vier je Klub), dann nur noch über den Beschluss nach Abs 3 (`dringliche_kontingent_erschoepft`).
* **Zeitfenster der Begründung (`begruendungMoeglich`, `begruendung_fenster`):** „spätestens jedoch 15 Uhr, frühestens aber drei Stunden nach Eingang in die Tagesordnung“. Beide Grenzen zugleich bedeuten: Ist der Eingang in die Tagesordnung später als 12:00 Uhr, ist das Fenster leer (`fenster_leer_nach_mittag`). Das Gesetz sagt nicht, was dann gilt; hier eine **Lesart** (beide Grenzen gelten; keine Entscheidung darüber, ob die 15-Uhr-Grenze zurücktritt).
* **Redezeit (`redezeitZulaessig`, `klub_redezeit_grenze`):** Der Begründer hat 20 Minuten (nicht modelliert), in der Debatte jeder Redner zehn und jeder Klub insgesamt 25: drei Redner mit je zehn Minuten überschreiten die 25 Minuten eines Klubs (zwei Redner mit zehn und einer mit fünf Minuten nicht).
* **Aktuelle Stunde, 48 Stunden (`gezaehlteMinuten`, `aktuelle_stunde_48_stunden`):** Samstage, Sonntage und Feiertage zählen für die 48 Stunden nicht mit. Beginn der Sitzung am Donnerstag, dem 9. Dezember 2027, 10:00 Uhr; der 8. Dezember (Mariä Empfängnis) ist Feiertag. Ein Verlangen am Montag, dem 6. Dezember 2027, 10:00 Uhr, wahrt die Frist gerade noch (14 + 24 + 10 Stunden), eines um 10:01 Uhr nicht mehr. Ohne den Feiertag am Mittwoch wäre das Verlangen noch am Dienstag, dem 7. Dezember 2027, 10:00 Uhr möglich.

**Annahmen und Lesarten:** (1) Zeitpunkte stehen in Minuten seit Mitternacht; „48 Stunden vorher“ ist die Summe der Minuten der Tage, die nicht Samstag, Sonntag oder Feiertag sind, zwischen Verlangen und Beginn der Plenarberatungen. Wer um Mitternacht verlangt, rechnet mit dem vollen Tag; ob ein Verlangen an einem Samstag, Sonntag oder Feiertag selbst möglich ist, regelt das Gesetz nicht (im Modell zählt dieser Tag mit 0 Stunden und das Verlangen ist möglich, wenn die übrigen Tage reichen). (2) Feiertage sind ein Parameter (Arbeitsruhegesetz, siehe `ARG`). (3) **§ 93 Abs 1:** „innerhalb eines Jahres“ ist eine Zählung im Modell (`bisherImJahr`), nicht eine Fristenrechnung (Kalenderjahr oder Jahr ab dem ersten Verlangen: **nicht entschieden**). (4) Ein Klub darf nach Abs 2 pro Jahr vier Verlangen mit den Unterschriften von fünf seiner Abgeordneten einbringen; Abs 2 Satz 2 stellt klar, dass diese Unterschriften nicht in Abs 1 eingerechnet werden. (5) Wer eine Anfrage „an ein Mitglied der Bundesregierung“ richten kann, folgt aus Art 52 B-VG (siehe `BVG`).

## Nicht modelliert

* Fragestunde (§§ 94 bis 96), Anfragebeantwortung durch Staatssekretäre (§ 19 Abs 1), die Redezeitbeschränkungen nach §§ 57a, 57b und die Rechtsfolge einer verspäteten oder nicht begründeten Beantwortung (§ 91 Abs 4 Satz 2).
* Der Rückzug der Anfrage (§ 91 Abs 2), die Verlesung (Abs 3), die Abstimmung über Entschließungsanträge nach § 93 Abs 6, der Ablauf der Aktuellen Stunde im Einzelnen (§ 97a Abs 2 bis 6: Dauer, Redezeit, Auswahl nach § 60 Abs 3).
* Die Zählung der Sitzungswoche (§ 92 Abs 1: ein Verlangen pro Klub und Sitzungswoche): hier nur als Zähler `bisherDesKlubs` (wie in `Minderheitsrechte.debatteVerlangenZulaessig`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.Anfragen

open Grundlagen

/-! ## Anfrage und Beantwortung (§ 91) -/

/-- Zahl der Unterschriften, die eine Anfrage und die meisten Verlangen dieses Moduls brauchen. -/
def unterschriften : Nat := 5

/-- § 91 Abs 1: Die Anfrage trägt die Unterschriften von wenigstens fünf Abgeordneten, den Fragesteller eingeschlossen. -/
def anfrageGueltig (n : Nat) : Bool := decide (unterschriften ≤ n)

/-- Vier Unterschriften genügen nicht, fünf und mehr genügen. -/
theorem anfrage_grenze : anfrageGueltig 4 = false ∧ anfrageGueltig 5 = true ∧ anfrageGueltig 40 = true := by
  decide

/-- § 91 Abs 4: Spätester Tag der Beantwortung: zwei Monate nach der Übergabe an den Präsidenten. -/
def beantwortungSpaetestens (uebergabe : Datum) : Datum := Datum.plusMonate uebergabe 2

/-- Rechtzeitig beantwortet: die Beantwortung geht spätestens am Fristende ein. -/
def rechtzeitig (uebergabe antwort : Datum) : Bool := Datum.le antwort (beantwortungSpaetestens uebergabe)

/-- Übergabe am 31. Dezember 2026: Fristende 28. Februar 2027 (Klemmregel); eine Antwort am 28. Februar ist rechtzeitig,
    am 1. März verspätet. -/
theorem beantwortung_zwei_monate :
    beantwortungSpaetestens ⟨2026, 12, 31⟩ = ⟨2027, 2, 28⟩ ∧
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧ rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-! ## Debatte über die schriftliche Beantwortung (§ 92) -/

/-- § 92 Abs 1 und 2: Ein Verlangen auf Debatte ist zulässig, wenn fünf Abgeordnete es stellen, der Klub in der Sitzungswoche
    noch kein solches Verlangen eingebracht hat (`bisherDesKlubs`) und die Beantwortung innerhalb der letzten zwei Monate eingelangt
    ist (Einlangen höchstens zwei Monate vor `heute`). -/
def debatteUeberBeantwortung (verlangende bisherDesKlubs : Nat) (eingelangt heute : Datum) : Bool :=
  anfrageGueltig verlangende && decide (bisherDesKlubs = 0) && Datum.le heute (Datum.plusMonate eingelangt 2)

/-- Einlangen am 10. Oktober 2027: Verlangen am 10. Dezember 2027 noch zulässig, am 11. Dezember nicht mehr; mit vier
    Verlangenden oder bei verbrauchtem Kontingent des Klubs nie. -/
theorem debatte_zwei_monate_grenze :
    debatteUeberBeantwortung 5 0 ⟨2027, 10, 10⟩ ⟨2027, 12, 10⟩ = true ∧
    debatteUeberBeantwortung 5 0 ⟨2027, 10, 10⟩ ⟨2027, 12, 11⟩ = false ∧
    debatteUeberBeantwortung 4 0 ⟨2027, 10, 10⟩ ⟨2027, 12, 10⟩ = false ∧
    debatteUeberBeantwortung 5 1 ⟨2027, 10, 10⟩ ⟨2027, 12, 10⟩ = false := by
  decide

/-- § 107 nennt § 92 Abs 2: Mit der tagungsfreien Zeit als Hemmung (`Fristen.sommerpause`, im Beispiel) endet die Frist für
    eine am 10. Juli 2027 eingelangte Beantwortung nicht schon am 10. September 2027 (zwei Kalendermonate), sondern später. -/
theorem debatte_gehemmt :
    Fristen.endeMitHemmung Fristen.sommerpause ⟨2027, 7, 10⟩ 2 ≠ Datum.plusMonate ⟨2027, 7, 10⟩ 2 := by
  decide +kernel

/-! ## Dringliche Anfrage (§ 93) -/

/-- Wege zu einer Dringlichen Anfrage. -/
inductive Weg where
  /-- Abs 1: Verlangen von fünf Abgeordneten, von denen keiner im Jahr schon ein solches Verlangen unterzeichnet hat. -/
  | verlangen
  /-- Abs 2: eines der vier weiteren Verlangen des Klubs im Jahr (fünf Abgeordnete des Klubs, Verweis auf Abs 2). -/
  | klubKontingent
  /-- Abs 3: Beschluss ohne Debatte auf Antrag von fünf Abgeordneten. -/
  | beschluss
  deriving DecidableEq, Repr

/-- Verlangen je Klub und Jahr nach Abs 2. -/
def klubKontingent : Nat := 4

/-- Der Weg, den ein Verlangen von `unterzeichner` Abgeordneten nehmen kann: `alleErstmalig` heißt, dass keiner der
    Unterzeichner im Jahr schon ein Verlangen nach Abs 1 unterzeichnet hat; `klubBisher` ist die Zahl der Verlangen des Klubs
    nach Abs 2 im Jahr; `nurEinKlub` heißt, dass alle Unterzeichner demselben Klub angehören. Der Beschluss nach Abs 3 geht
    ohne Kontingent (Lesart: ein Antrag von fünf Abgeordneten ist stets möglich). -/
def dringlicheWeg (unterzeichner : Nat) (alleErstmalig nurEinKlub : Bool) (klubBisher : Nat) : List Weg :=
  if unterzeichner < unterschriften then []
  else
    (if alleErstmalig then [Weg.verlangen] else []) ++
    (if nurEinKlub && klubBisher < klubKontingent then [Weg.klubKontingent] else []) ++
    [Weg.beschluss]

/-- Erstmaliges Verlangen: alle drei Wege (bei einem Klub); mit vier Unterzeichnern kein Weg; ist das Klubkontingent
    erschöpft (vier Verlangen), bleiben nur Abs 1 und der Beschluss. -/
theorem dringliche_wege :
    dringlicheWeg 5 true true 0 = [Weg.verlangen, Weg.klubKontingent, Weg.beschluss] ∧
    dringlicheWeg 4 true true 0 = [] ∧
    dringlicheWeg 5 true true 4 = [Weg.verlangen, Weg.beschluss] := by
  decide

/-- Hat ein Unterzeichner im Jahr schon unterzeichnet und ist das Klubkontingent erschöpft, bleibt nur der Beschluss
    nach Abs 3. -/
theorem dringliche_kontingent_erschoepft :
    dringlicheWeg 5 false true 4 = [Weg.beschluss] := by
  decide

/-- Ab fünf Unterzeichnern gibt es immer wenigstens einen Weg: den Antrag nach Abs 3. Das ist nur die Möglichkeit, den Antrag zu stellen;
    der Beschluss braucht eine Mehrheit im Nationalrat (§ 82 Abs 1), die das Modell hier nicht prüft. -/
theorem dringliche_immer_ein_weg (u : Nat) (e k : Bool) (b : Nat) (h : unterschriften ≤ u) :
    dringlicheWeg u e k b ≠ [] := by
  unfold dringlicheWeg
  have : ¬ u < unterschriften := by omega
  simp [this]

/-- Zeitfenster der mündlichen Begründung in Minuten seit Mitternacht (Abs 1): frühestens drei Stunden nach Eingang in die
    Tagesordnung, spätestens 15 Uhr (beide Grenzen zugleich; Lesart, siehe Kopf). -/
def begruendungMoeglich (eingang beginn : Nat) : Bool := decide (eingang + 180 ≤ beginn) && decide (beginn ≤ 15 * 60)

/-- Eingang um 10:00 Uhr: Begründung frühestens um 13:00 Uhr, spätestens um 15:00 Uhr (12:59 und 15:01 nicht). -/
theorem begruendung_fenster :
    begruendungMoeglich 600 780 = true ∧ begruendungMoeglich 600 900 = true ∧
    begruendungMoeglich 600 779 = false ∧ begruendungMoeglich 600 901 = false := by
  decide

/-- Gehen die Verhandlungen erst nach 12:00 Uhr in die Tagesordnung ein, ist das Fenster leer: für jeden Beginn gilt `false`. -/
theorem fenster_leer_nach_mittag (eingang beginn : Nat) (h : 12 * 60 < eingang) :
    begruendungMoeglich eingang beginn = false := by
  unfold begruendungMoeglich
  by_cases h1 : eingang + 180 ≤ beginn
  · have : ¬ beginn ≤ 15 * 60 := by omega
    simp [this]
  · simp [h1]

/-- Redezeit nach Abs 5 in der Debatte: jeder Redner höchstens zehn Minuten, die Redner eines Klubs zusammen höchstens
    25 Minuten. -/
def redezeitZulaessig (redner : List Nat) : Bool :=
  redner.all (· ≤ 10) && decide (redner.foldl (· + ·) 0 ≤ 25)

/-- Zwei Redner mit zehn und einer mit fünf Minuten: genau 25, zulässig; drei mit zehn Minuten: 30, unzulässig; ein Redner
    mit elf Minuten: unzulässig. -/
theorem klub_redezeit_grenze :
    redezeitZulaessig [10, 10, 5] = true ∧ redezeitZulaessig [10, 10, 10] = false ∧ redezeitZulaessig [11] = false := by
  decide

/-! ## Aktuelle Stunde (§ 97a) -/

/-- Gezählte Minuten zwischen zwei Zeitpunkten (`(Tag, Minute seit Mitternacht)`), wobei Tage, die nicht zählen (`zaehlt d = false`:
    Samstag, Sonntag, Feiertag), mit 0 Minuten eingehen; `fuel` begrenzt die Tage (400 reichen für über ein Jahr). -/
def gezaehlteMinuten (zaehlt : Datum → Bool) : Nat → Datum → Nat → Datum → Nat → Nat
  | 0, _, _, _, _ => 0
  | f + 1, d, m, bd, bm =>
    if d = bd then (if zaehlt d then bm - m else 0)
    else (if zaehlt d then 1440 - m else 0) + gezaehlteMinuten zaehlt f (Datum.folgetag d) 0 bd bm

/-- Ein Tag, der für die 48 Stunden zählt: weder Samstag noch Sonntag noch Feiertag. -/
def zaehlTag (feiertag : Datum → Bool) (d : Datum) : Bool := !(Fristen.wochenende d || feiertag d)

/-- § 97a Abs 1: Das Verlangen von fünf Abgeordneten wahrt die Frist, wenn zwischen dem Verlangen (`verlangen`, Tag und
    Minute) und dem Beginn der Plenarberatungen (`beginn`) mindestens 48 Stunden (2880 Minuten) gezählter Zeit liegen. -/
def aktuelleStundeVerlangt (feiertag : Datum → Bool) (unterzeichner : Nat) (verlangen beginn : Datum × Nat) : Bool :=
  anfrageGueltig unterzeichner &&
  decide (2880 ≤ gezaehlteMinuten (zaehlTag feiertag) 400 verlangen.1 verlangen.2 beginn.1 beginn.2)

/-- Mariä Empfängnis (8. Dezember) als Feiertag im Beispiel. -/
def achterDezember (d : Datum) : Bool := d.monat == 12 && d.tag == 8

/-- Sitzungsbeginn am Donnerstag, dem 9. Dezember 2027, 10:00 Uhr, der 8. Dezember zählt nicht: ein Verlangen am Montag,
    dem 6. Dezember, 10:00 Uhr, genügt (gezählt: 14 + 24 + 10 Stunden), um 10:01 Uhr nicht mehr; ohne den Feiertag genügt noch
    das Verlangen am Dienstag, dem 7. Dezember, 10:00 Uhr; mit vier Unterzeichnern nie. -/
theorem aktuelle_stunde_48_stunden :
    aktuelleStundeVerlangt achterDezember 5 (⟨2027, 12, 6⟩, 600) (⟨2027, 12, 9⟩, 600) = true ∧
    aktuelleStundeVerlangt achterDezember 5 (⟨2027, 12, 6⟩, 601) (⟨2027, 12, 9⟩, 600) = false ∧
    aktuelleStundeVerlangt (fun _ => false) 5 (⟨2027, 12, 7⟩, 600) (⟨2027, 12, 9⟩, 600) = true ∧
    aktuelleStundeVerlangt (fun _ => false) 5 (⟨2027, 12, 7⟩, 601) (⟨2027, 12, 9⟩, 600) = false ∧
    aktuelleStundeVerlangt achterDezember 4 (⟨2027, 12, 6⟩, 600) (⟨2027, 12, 9⟩, 600) = false := by
  decide +kernel

/-- Wochenende zählt nicht: Sitzungsbeginn am Dienstag, dem 7. Dezember 2027 (ohne Feiertag), 10:00 Uhr; ein Verlangen am
    Freitag, dem 3. Dezember, 10:00 Uhr, zählt 14 + 24 + 10 Stunden: genau 48, am Freitag um 10:01 Uhr nicht mehr. -/
theorem aktuelle_stunde_wochenende :
    aktuelleStundeVerlangt (fun _ => false) 5 (⟨2027, 12, 3⟩, 600) (⟨2027, 12, 7⟩, 600) = true ∧
    aktuelleStundeVerlangt (fun _ => false) 5 (⟨2027, 12, 3⟩, 601) (⟨2027, 12, 7⟩, 600) = false := by
  decide +kernel

end AustrianLawLean.GOGNR.Anfragen
