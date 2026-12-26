import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Schischulgesetz: Wer Schi- und Snowboardunterricht geben darf (§§ 2, 3, 3a, 6 Abs 2, 8 Abs 4, 15a Abs 1)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 2
`LSB40015416` (ab 31. 12. 2013), § 3 `LSB40021497` (ab 1. 12. 2018), § 3a `LSB40009577` (ab 1. 7. 2008), § 6
`LSB40021500` (ab 1. 12. 2018), § 8 `LSB40017780` (ab 19. 11. 2015), § 15a `LSB40021505` (ab 1. 12. 2018).

* **§ 2 Abs 3 SSchG:** „Die Erteilung von Schiunterricht und die Tätigkeit als Schibegleiter erfolgen erwerbsmäßig, wenn sie gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils, gleichgültig für welche Zwecke dieser bestimmt ist, ausgeübt werden.“
* **§ 3 Abs 1 SSchG:** „Schiunterricht darf erwerbsmäßig nur auf Grund einer Schischulbewilligung gemäß § 6 erteilt werden.“
* **§ 3 Abs 2 lit d SSchG:** „durch österreichische Jugendorganisationen oder Jugendorganisationen aus EU- bzw EWR-Staaten oder aus der Schweiz für deren Mitglieder bis zum vollendeten 19. Lebensjahr;“
* **§ 3 Abs 3 SSchG:** „Der beabsichtigte Schiunterricht gemäß Abs 2 lit f ist jährlich vor seiner Vornahme der Schischulbehörde schriftlich anzuzeigen.“ Die erste Anzeige hat „spätestens vier Wochen vor Beginn des Schiunterrichts zu erfolgen“.
* **§ 3 Abs 5 SSchG:** „Die Befugnisse der Bergführer nach dem Salzburger Bergsportführergesetz bleiben von Abs 1 unberührt.“
* **§ 6 Abs 2 SSchG:** „Die Schischulbewilligung schließt daneben, wenn der Inhaber der Schischulbewilligung oder eine in der Schischule beschäftigte Lehrkraft befugt ist, Snowboardunterricht zu erteilen (§ 12 Abs. 1 Z 2), die Befugnis zur Erteilung von Snowboardunterricht und weiter die Befugnis zur Tätigkeit als Schibegleiter ein.“
* **§ 8 Abs 4 SSchG:** Die Bewilligung kann „unbeschränkt“ oder „beschränkt für die Erteilung des Schiunterrichtes im Rennschilauf oder in den besonderen Schilaufarten (§ 2 Abs. 1) oder für die Erteilung des Schiunterrichtes für Kinder oder für Personen mit Behinderung erteilt werden.“
* **§ 3a Abs 4 SSchG:** „Snowboardunterricht darf erwerbsmäßig nur aufgrund einer Schischulbewilligung (§ 6) oder aufgrund einer Snowboardschulbewilligung erteilt werden.“

## Geltungsbeginn

`befugnis` gibt für einen Tag vor dem 1. Dezember 2018 (Fassung des § 3; § 37 Abs 9) `none` aus: Die früheren Fassungen
sind nicht gelesen. Die Ausnahmen gelten nach § 3a Abs 4 auch für den Snowboardunterricht.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Slbg‘ bei Vwgh, Lvwg und Justiz): keine Entscheidung zu den §§ 3 und
3a des geltenden Gesetzes. Rechtssätze des VwGH zu den Ausnahmen betreffen das Schischulgesetz 1955 (etwa 1579/72) und sind
nicht übertragen.

## Befunde

* **Die Altersgrenze der Jugendorganisation liegt am 19. Geburtstag (`sbg_jugend_grenze`):** Am Tag davor ist das Mitglied noch
  erfasst, am Geburtstag nicht mehr. **Lesart:** ‚bis zum vollendeten 19. Lebensjahr‘ wird mit dem Beginn des Geburtstags
  gerechnet (§ 903 ABGB). Die Grenze ist eng: Mitglieder, die älter sind, brauchen eine andere Grundlage.
* **Die erste Anzeige nach lit f liegt vier Wochen vor dem Beginn (`sbg_anzeige_grenze`):** Am 28. Tag davor ist sie
  rechtzeitig, am Tag danach nicht. Fällt dieser Tag auf einen freien Tag, ist eine Anzeige zwischen dem vorangehenden Werktag
  und dem Tag selbst `offen` (**Lesart**: Rückwärtsfrist, die der Text nicht verschiebt).
* **Ob die Beschränkung einer Schischulbewilligung auch den Snowboardunterricht trifft, ist offen (`sbg_beschraenkt_snowboard`):**
  § 6 Abs 2 schließt den Snowboardunterricht ein, § 8 Abs 4 nennt die Beschränkungen nur beim Schiunterricht.
* **Bergführer sind hier nicht geregelt (`sbg_bergfuehrer_offen`):** § 3 Abs 5 lässt ihre Befugnisse nach dem Salzburger
  Bergsportführergesetz unberührt; was sie dürfen, rechnet das Modul nicht.

## Nicht modelliert

* Behördliche Untersagungen (§ 21 Abs 4, § 33 Abs 2) in `befugnis`.
* Schi- und Snowboardbegleiter (§§ 4, 4a, 22 bis 26b) stehen in `SbgSSchG.Begleiter`; der zweite Teil des § 6 Abs 2 ist nicht
  modelliert.
* § 3 Abs 3: weitere jährliche Anzeigen (nur relevante Änderungen) und die Beilagen; `anzeigeRechtzeitig` betrifft die erstmalige.
* § 3 Abs 4 (§§ 13 Abs 3 und 4, 14 gelten sinngemäß, siehe `SbgSSchG.Betrieb`), die Nachweise zur Anzeige
  (Abs 3 lit a bis d), die Vereinbarkeit mit Unionsrecht.
* Die Befugnisse der Bergführer selbst (Salzburger Bergsportführergesetz) sowie Auflagen und Befristungen einer Bewilligung
  nach § 9 Abs 2.
* Bei lit b: ob ein Kurs ein Schikurs einer Schule ist; ob eine ausländische Schule vergleichbar ist.
* § 3 Abs 2 lit f Z 2: ob die Tätigkeit in der Dienstleistungsfreiheit oder in vergleichbarem Rahmen erfolgt (Wertung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 3a, 6 Abs 2, 8 Abs 4, 15a Abs 1 Salzburger Schischulgesetz (Befugnis zum Schi- und Snowboardunterricht, Ausnahmen) | `sbg_jugend_grenze`, `sbg_anzeige_grenze`, `sbg_beschraenkt_snowboard`

namespace AustrianLawLean.SbgSSchG.Befugnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der modellierten Fassung der §§ 3, 4, 4a. -/
def inkraft : Datum := ⟨2018, 12, 1⟩

/-- § 2 Abs 3: erwerbsmäßig ist gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils. -/
def erwerbsmaessig (entgelt vorteil : Bool) : Bool := entgelt || vorteil

/-- § 3 Abs 2 lit d: Ein Mitglied ist „bis zum vollendeten 19. Lebensjahr“ erfasst (Lesart: nicht mehr ab dem 19. Geburtstag). -/
def unterNeunzehn (geburt tag : Datum) : Bool :=
  !AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geburt tag 19

/-- § 3 Abs 3: Die erstmalige Anzeige ist spätestens vier Wochen (28 Tage) vor Beginn zu erstatten. Rückwärtsfrist: Fällt der
    28. Tag davor auf einen freien Tag, ist der Zeitraum ab dem vorangehenden Werktag eine offene Lesart. -/
def anzeigeRechtzeitig (kalender : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (tag beginn : Datum) : Option Wertung :=
  if Datum.lt tag inkraft || Datum.lt beginn ⟨2000, 1, 1⟩ then none else some <|
  let letzter := beginn.toTag - 28
  AustrianLawLean.Grundlagen.Fristende.Ende.rechtzeitig
    (AustrianLawLean.Grundlagen.Fristende.Ende.aus
      (AustrianLawLean.Grundlagen.Fristende.vorangehenderTagAvg kalender letzter) letzter) tag.toTag

/-- Die Fälle des § 3 Abs 2, in denen keine Schischulbewilligung nötig ist, mit ihren Voraussetzungen. -/
inductive Ausnahme where
  /-- lit a: im Auftrag von Bundes- oder Landesbehörden. -/
  | behoerdenauftrag
  /-- lit b: Schikurs einer Schule (oder Ausbildungslehrgang für ihre Lehrkräfte): Lehrkraft ist ständiges Mitglied des
      Lehrkörpers oder, wenn keine solche zur Verfügung steht, nach dem Recht des Staates befähigt. -/
  | schulkurs (staendigesMitglied keineVerfuegbar befaehigt : Bool)
  /-- lit c: Hochschülerschaft (oder vergleichbare Einrichtung) für Studierende. -/
  | hochschuelerschaft (studierende : Bool)
  /-- lit d: österreichische oder aus EU, EWR oder der Schweiz stammende Jugendorganisation (`herkunft`) für ihre Mitglieder bis
      zum vollendeten 19. Lebensjahr; `mitglied` und `geburtSchueler` betreffen die Unterrichteten, nicht die Lehrperson. -/
  | jugendorganisation (herkunft mitglied : Bool) (geburtSchueler : Datum)
  /-- lit e: Sport- oder alpiner Verein ohne Erwerbszweck, im Rahmen des satzungsmäßigen Zwecks, mit Z 1 bis 5. -/
  | verein (ohneErwerbszweck satzungsmaessig nurMitglieder : Bool) (qualifiziert : Wertung)
      (entgeltNurAuslagen mitgliedschaftUnabhaengig : Bool) (umgehung : Wertung)
  /-- lit f mit Abs 3: Dienstleister aus EU/EWR/Schweiz oder anderem Bundesland. -/
  | dienstleister (personenkreis niedergelassen dienstleistungsfreiheit : Bool) (qualifikation angezeigt : Wertung)
  /-- lit g: Trainingskurse von Schinationalmannschaften oder Schikadern. -/
  | trainingskurs
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Sind die Voraussetzungen der gewählten Ausnahme erfüllt? Bei lit f: `personenkreis` (EU/EWR oder begünstigter
    Staat, Schischulen anderer Länder, ausländische Schischulen), `qualifikation` die Ausbildung nach Z 3 (Niveau des staatlich
    geprüften Schilehrers, bei Snowboard sinngemäß nach § 3a, oder Leitung durch einen solchen vor Ort). Die Anzeige nach
    Abs 3 ist keine Voraussetzung der Ausnahme, sondern eine eigene Pflicht (`anzeigeErfuellt`). Gilt für die Fassung ab
    1. Dezember 2018; den Stichtag prüft `befugnis`, nicht diese Funktion. -/
def ausnahmeErfuellt (tag : Datum) : Ausnahme → Wertung
  | .behoerdenauftrag => ja
  | .schulkurs mitglied keine befaehigt => ofBool (mitglied || (keine && befaehigt))
  | .hochschuelerschaft s => ofBool s
  | .jugendorganisation herkunft mitglied geburt => ofBool (herkunft && mitglied && unterNeunzehn geburt tag)
  | .verein ohne satzung nur qual auslagen unabh umgehung =>
      und (ofBool (ohne && satzung && nur && auslagen && unabh)) (und qual (nicht umgehung))
  | .dienstleister kreis nieder freiheit qual _ => und (ofBool (kreis && nieder && freiheit)) qual
  | .trainingskurs => ja

/-- § 3 Abs 3, § 33 Abs 1 Z 3: Wer nach lit f unterrichtet, braucht die vollständige Anzeige; bei den anderen Ausnahmen
    verlangt das Gesetz keine. -/
def anzeigeErfuellt : Ausnahme → Wertung
  | .dienstleister _ _ _ _ angezeigt => angezeigt
  | _ => ja

/-- Umfang der Schischulbewilligung (§ 8 Abs 4). -/
inductive Umfang where
  /-- Unbeschränkt: alle Arten des Schilaufes und alle Interessentengruppen. -/
  | unbeschraenkt
  /-- Beschränkt (Rennschilauf, besondere Schilaufarten, Kinder oder Personen mit Behinderung). `imUmfang`: Der Schiunterricht
      liegt innerhalb der Beschränkung. -/
  | beschraenkt (imUmfang : Bool)
  deriving DecidableEq, Repr

/-- Womit jemand erwerbsmäßig unterrichtet. -/
inductive Grundlage where
  /-- Schischulbewilligung nach § 6. `snowboardBefugt`: Inhaber oder eine beschäftigte Lehrkraft ist zum Snowboardunterricht
      befugt (§ 6 Abs 2); `umfang`: unbeschränkt oder beschränkt (§ 8 Abs 4). -/
  | schischulbewilligung (snowboardBefugt : Bool) (umfang : Umfang)
  /-- Snowboardschulbewilligung nach § 15a. -/
  | snowboardschulbewilligung (schiBefugt : Bool)
  /-- Ausnahme nach § 3 Abs 2 (für Snowboard sinngemäß, § 3a Abs 4). -/
  | ausnahme (a : Ausnahme)
  /-- Befugnis als Bergführer nach dem Salzburger Bergsportführergesetz (§ 3 Abs 5); ihr Umfang ist hier nicht geregelt. -/
  | bergfuehrer
  /-- Keine Grundlage, auch keine Befugnis als Bergführer. -/
  | keine
  deriving DecidableEq, Repr

/-- Die beiden Unterrichtsarten. -/
inductive Sportart where
  | schi
  | snowboard
  deriving DecidableEq, Repr

/-- §§ 2, 3, 3a: Darf der Unterricht erteilt werden? `none`: Tag vor der modellierten Fassung. Nicht erwerbsmäßiger Unterricht
    unterliegt dem Gesetz nicht (§ 1), daher `ja`. Die Snowboardschulbewilligung zählt für Schiunterricht nur, wenn der
    Inhaber als Schilehrer befugt ist (§ 15a Abs 1; Eingabe `schiBefugt`). Bei einer beschränkten Schischulbewilligung ist der
    Snowboardunterricht `offen`: § 8 Abs 4 nennt die Beschränkung nur beim Schiunterricht. Bei Bergführern ist `offen`, weil
    das Modul ihre Befugnisse nicht rechnet (§ 3 Abs 5). Behördliche Untersagungen (§ 21 Abs 4, § 33 Abs 2)
    prüft diese Funktion nicht (`SbgSSchG.Betrieb.lehrkraft`). -/
def befugnis (tag : Datum) (sport : Sportart) (entgelt vorteil : Bool) (g : Grundlage) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else if !erwerbsmaessig entgelt vorteil then some ja
  else some <| match g with
    | .schischulbewilligung sb umfang =>
        match sport, umfang with
        | .schi, .unbeschraenkt => ja
        | .schi, .beschraenkt imUmfang => ofBool imUmfang
        | .snowboard, .unbeschraenkt => ofBool sb
        | .snowboard, .beschraenkt _ => und (ofBool sb) offen
    | .bergfuehrer => offen
    | .snowboardschulbewilligung schi => if sport = .snowboard then ja else ofBool schi
    | .ausnahme a => und (ausnahmeErfuellt tag a) (anzeigeErfuellt a)
    | .keine => nein

/-! ## Sätze und Beispiele -/

/-- § 3 Abs 2 lit d: am Tag vor dem 19. Geburtstag erfasst, am Geburtstag nicht. -/
theorem sbg_jugend_grenze :
    ausnahmeErfuellt ⟨2026, 1, 14⟩ (.jugendorganisation true true ⟨2007, 1, 15⟩) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 15⟩ (.jugendorganisation true true ⟨2007, 1, 15⟩) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 14⟩ (.jugendorganisation true false ⟨2007, 1, 15⟩) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 14⟩ (.jugendorganisation false true ⟨2007, 1, 15⟩) = nein := by
  decide +kernel

/-- § 3 Abs 3: Beginn 19. Jänner 2027 (Dienstag); der 28. Tag davor ist Dienstag, der 22. Dezember 2026: an ihm rechtzeitig,
    am Tag danach nicht. Beginn 23. Jänner 2027: der 28. Tag davor ist Samstag, der 26. Dezember: eine Anzeige nach dem
    Mittwoch, 23. Dezember, ist `offen`. -/
theorem sbg_anzeige_grenze :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender
    anzeigeRechtzeitig k ⟨2026, 12, 22⟩ ⟨2027, 1, 19⟩ = some ja ∧
    anzeigeRechtzeitig k ⟨2026, 12, 23⟩ ⟨2027, 1, 19⟩ = some nein ∧
    anzeigeRechtzeitig k ⟨2026, 12, 23⟩ ⟨2027, 1, 23⟩ = some ja ∧
    anzeigeRechtzeitig k ⟨2026, 12, 26⟩ ⟨2027, 1, 23⟩ = some offen ∧
    anzeigeRechtzeitig k ⟨2026, 12, 27⟩ ⟨2027, 1, 23⟩ = some nein := by
  decide +kernel

/-- Erwerbsmäßigkeit: Entgelt oder sonstiger Vorteil (§ 2 Abs 3); ohne beides unterliegt der Unterricht dem Gesetz nicht. -/
theorem sbg_erwerbsmaessig_beispiele :
    befugnis ⟨2026, 1, 1⟩ .schi false false .keine = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .schi false true .keine = some nein ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false (.schischulbewilligung false .unbeschraenkt) = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false (.schischulbewilligung false (.beschraenkt true)) = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false (.schischulbewilligung false (.beschraenkt false)) = some nein ∧
    befugnis ⟨2026, 1, 1⟩ .snowboard true false (.schischulbewilligung false .unbeschraenkt) = some nein ∧
    befugnis ⟨2026, 1, 1⟩ .snowboard true false (.schischulbewilligung true .unbeschraenkt) = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .snowboard true false (.snowboardschulbewilligung false) = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false (.snowboardschulbewilligung false) = some nein ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false (.snowboardschulbewilligung true) = some ja ∧
    befugnis ⟨2018, 11, 30⟩ .schi true false .keine = none ∧
    befugnis ⟨2018, 12, 1⟩ .schi true false .keine = some nein := by
  decide

/-- § 6 Abs 2, § 8 Abs 4: Bei einer beschränkten Schischulbewilligung ist der Snowboardunterricht offen, wenn jemand dafür
    befugt ist, und sonst ausgeschlossen (für jede Lage innerhalb oder außerhalb der Beschränkung). -/
theorem sbg_beschraenkt_snowboard (i : Bool) :
    befugnis ⟨2026, 1, 1⟩ .snowboard true false (.schischulbewilligung true (.beschraenkt i)) = some offen ∧
    befugnis ⟨2026, 1, 1⟩ .snowboard true false (.schischulbewilligung false (.beschraenkt i)) = some nein := by
  cases i <;> decide

/-- § 3 Abs 5: Für Bergführer antwortet das Modul bei erwerbsmäßigem Unterricht nicht mit `nein`, sondern `offen`. -/
theorem sbg_bergfuehrer_offen :
    befugnis ⟨2026, 1, 1⟩ .schi true false .bergfuehrer = some offen ∧
    befugnis ⟨2026, 1, 1⟩ .snowboard true false .bergfuehrer = some offen := by
  decide

/-- § 3 Abs 2 lit b und e: Ersatzlehrkraft nur, wenn keine ständige zur Verfügung steht; Verein nur ohne Umgehungszweck. -/
theorem sbg_ausnahme_beispiele :
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.schulkurs true false false) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.schulkurs false false true) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.schulkurs false true true) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.verein true true true ja true true nein) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.verein true true true ja false true nein) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.verein true true true ja true true offen) = offen ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.dienstleister true true true ja nein) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.dienstleister false true true ja ja) = nein ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false (.ausnahme (.dienstleister true true true ja nein)) = some nein ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false (.ausnahme (.dienstleister true true true ja ja)) = some ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.hochschuelerschaft false) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ .behoerdenauftrag = ja := by
  decide

end AustrianLawLean.SbgSSchG.Befugnis
