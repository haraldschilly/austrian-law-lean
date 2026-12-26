import AustrianLawLean.SbgSSchG.Betrieb
import AustrianLawLean.SbgSSchG.Erloeschen

/-!
# Salzburger Schischulgesetz: Schi- und Snowboardbegleiter (§§ 4, 4a, 22 bis 26b)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 4
(`LSB40021498`), § 4a (`LSB40021499`), § 23 (`LSB40021507`), § 25 (`LSB40021508`), § 26 (`LSB40021509`), § 26a (`LSB40021510`) (alle
ab 1. 12. 2018), § 22 (`LSB40015426`), § 24 (`LSB40015428`) (ab 31. 12. 2013), § 26b (`LSB40009590`) (ab 1. 7. 2008).

* **§ 4 Abs 1 SSchG:** „Die erwerbsmäßige Tätigkeit als Schibegleiter bedarf der Bewilligung der Schischulbehörde gemäß § 22.“
* **§ 4 Abs 2 SSchG:** „Die Ausnahmebestimmungen des § 3 Abs 2 bis 4 gelten sinngemäß, wobei eine Führung oder Begleitung außerhalb des Nahbereiches einer markierten Piste im Sinn des § 24 Abs 1 nur durch Personen, die über eine der Ausbildung zum Schiführer vergleichbare Befähigung aufweisen, erfolgen darf.“
* **§ 22 Abs 2 lit c SSchG:** „eine mindestens zehnwöchige Tätigkeit als Lehrkraft an einer Schischule oder Sportanstalt nach Ablegung der staatlichen Schilehrerprüfung oder der Prüfung zum Landesschilehrer aufweist, wobei mindestens zwei Drittel dieser Berufspraxis in einem Gebiet mit alpinem Charakter zurückgelegt worden sein müssen“
* **§ 24 Abs 3 SSchG:** „Die Mitnahme von mehr als zwölf Personen ist auf Schiabfahrten innerhalb des Bereiches markierter Pisten grundsätzlich unzulässig. Nur ausnahmsweise und kurzfristig darf bei Vorliegen besonderer Gründe die Anzahl der Personen bis zu 15 betragen.“
* **§ 25 Abs 1 SSchG:** „Die Schibegleiter haben mindestens alle drei Jahre einen vom Salzburger Berufs-Schi- und Snowboardlehrerverband durchzuführenden Fortbildungskurs zu besuchen.“

## Geltungsbeginn

Die Funktionen mit Stichtag geben für einen Tag vor dem 1. Dezember 2018 `none` aus; `keinVerbotWegenGast`,
`untersagungOffenSteht` und `praxisGenug` kennen kein Datum und gelten für die geltende Fassung. Frühere Fassungen nennen die Landesregierung statt
der Schischulbehörde (§§ 4, 25, 26); § 22 verlangte vor 2014 die Praxis an einer österreichischen Schischule oder an einer
Sportanstalt des Bundes oder eines Landes, ohne den Anteil im alpinen Gebiet, und statt der Schiführerprüfung den
Schiführerlehrgang. Bewilligungen, die bis zum 1. Dezember 2018 erlangt wurden, gelten weiter (§ 37 Abs 9): Sie sind die
Eingabe `bewilligung`. Verfahren, die an diesem Tag anhängig waren, sind nach früherem Recht zu Ende zu führen.

## Rechtsprechung

Abfrage im RIS am 26. Dezember 2026: Normsuche ‚SchischulG Slbg‘ (VwGH 29 Rechtssätze, Justiz und VfGH keine) und Suchwort
‚Schibegleiter‘ (VwGH keine, LVwG vier Entscheidungen zu anderen Bestimmungen oder Gesetzen; VfGH B 762/90 und G 134/90). Zur
geltenden Fassung wurde keine Entscheidung gefunden. Zum Vorgängergesetz von 1989:
* **VfGH 10. Oktober 1991, B 762/90** (`ECLI:AT:VFGH:1991:B762.1990`), Volltext gelesen: Die Abweisung einer Schibegleiter-Bewilligung wegen
  fehlenden Alpinlehrgangs verletzte den Gleichheitssatz, weil die Behörde nicht prüfte, ob die Ausbildung zum Landesschilehrer gleichwertig
  ist, und der Lehrgang noch nicht angeboten worden war (Gesetz von 1989, §§ 22, 23, 35).
* **VfGH 26. Juni 1991, G 134/90** (`ECLI:AT:VFGH:1991:G134.1990`): Ein Individualantrag gegen § 2 Abs 1 und § 4 Abs 1 des Gesetzes von 1989
  wurde zurückgewiesen.

## Befunde

* **Die Bewilligung allein sagt für weiter abliegende Abfahrten nichts (`sbg_begleiter_kein_widerspruch`):** `befugt` gibt dort `offen`,
  weil sich Schitouren nach dem Bergsportführergesetz richten (§ 24 Abs 1 Satz 2).
* **Beim Begleiter eröffnet, nach erfolgloser Ermahnung, schon die nur mangelhafte Teilnahme die Untersagung (`sbg_begleiter_mangelhaft`):** § 25 Abs 3
  nennt sie ausdrücklich. § 21 Abs 4 nennt für Lehrkräfte nur das Nichtbesuchen.
* **Auf der Piste liegt die Grenze bei zwölf Gästen, pistennah bei acht (`sbg_begleiter_gruppe_grenze`):** 13 bis 15 nur
  ausnahmsweise und kurzfristig bei besonderen Gründen.

## Nicht modelliert

* § 23 Abs 1 Satz 1 (Schriftform), Abs 2 (Stellungnahmen, Standort, Ausfertigungen), Abs 2a Satz 3 und 4 (Zustellung ins
  Ausland), Abs 3 (Verzeichnis). Die Fiktion nach Abs 2a ist `SbgSSchG.Erloeschen.giltAlsErteilt`.
* § 22 Abs 2 letzter Satz und § 26b (Anerkennung von Ausbildungen und Berufspraxis nach § 21a): Eine anerkannte Ausbildung
  oder Praxis gehört zu den Eingaben von `Bewerber`.
* § 4 Abs 2 Satz 2 (§§ 13 Abs 3 und 14 gelten für die Ausgenommenen sinngemäß). Ob die Anzeige nach § 3 Abs 3 erstattet
  ist, gehört zur Wertung `ausnahme`.
* § 24 Abs 2 (persönliche Ausübung), Abs 4 (Rücksicht), Abs 5 (Hilfeleistung).
* § 25 Abs 2 (Inhalt des Kurses). Das ärztliche Zeugnis ab 65 (§ 26 Abs 3) ist `SbgSSchG.Erloeschen.zeugnisPflicht`.

@nicht-modelliert 10001085/p4/abs2/satz2: sinngemäße Pflichten der §§ 13 Abs 3 und 14 für die Ausgenommenen.
@nicht-modelliert 10001085/p22/abs2/s1: Anerkennung nach § 21a; sie geht in die Eingaben von `Bewerber` ein.
@nicht-modelliert 10001085/p23/abs1/satz1: Schriftform des Antrags.
@nicht-modelliert 10001085/p25/abs1/satz3: Nachweis der Verhinderung durch ärztliche Bescheinigung.
@nicht-modelliert 10001085/p25/abs1/satz4: Anerkennung von Fortbildungskursen nach § 21a.
@nicht-modelliert 10001085/p26/abs3: steht in `SbgSSchG.Erloeschen.zeugnisPflicht`.
@nicht-modelliert 10001085/p26/abs4: Gelegenheit zur Stellungnahme; keine Rechtsfolge genannt.
* Die Befugnisse nach dem Salzburger Bergsportführergesetz (§ 4 Abs 3, § 24 Abs 1 Satz 2).

@nicht-modelliert 10001085/p23/abs2: Bescheidform, Stellungnahmen, Standort, Ausfertigungen.
@nicht-modelliert 10001085/p23/abs2a: die Genehmigungsfiktion steht in `SbgSSchG.Erloeschen.giltAlsErteilt`.
@nicht-modelliert 10001085/p23/abs3: Verzeichnis und Einsicht.
@nicht-modelliert 10001085/p24/abs2: persönliche Ausübung; keine Rechenregel.
@nicht-modelliert 10001085/p24/abs4: Rücksicht auf Schischulen und andere Begleiter.
@nicht-modelliert 10001085/p24/abs5: Hilfeleistungspflicht nach § 14.
@nicht-modelliert 10001085/p25/abs2: Inhalt des Fortbildungskurses.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 4a, 22, 23 Abs 1, 24 bis 26b Salzburger Schischulgesetz (Schi- und Snowboardbegleiter: Bewilligung, Gelände, Gruppengröße, Fortbildung, Entziehung) | `sbg_begleiter_gruppe_grenze`, `sbg_begleiter_praxis_grenze`, `sbg_begleiter_mangelhaft`

namespace AustrianLawLean.SbgSSchG.Begleiter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgSSchG.Betrieb (inkraft2018 bisEndeOffen)

/-- Wo geführt oder begleitet wird (§ 24 Abs 1). -/
inductive Gelaende where
  /-- Innerhalb des Bereiches markierter Pisten. -/
  | piste
  /-- Außerhalb, von der Bergstation einer Aufstiegshilfe ausgehend und im Nahebereich einer markierten Piste. -/
  | pistennah
  /-- Darüber hinaus (Schitouren). -/
  | darueberHinaus
  deriving DecidableEq, Repr

/-- Was eine Person mitbringt, die als Schi- oder Snowboardbegleiter arbeiten will. -/
structure Taetigkeit where
  erwerbsmaessig : Bool
  /-- Bewilligung nach § 22 (Schi) oder § 26a (Snowboard) für die ausgeübte Sparte, auch eine vor 2018 erlangte. -/
  bewilligung : Bool
  /-- Inhaber einer Bergführerbewilligung (§ 4 Abs 3). -/
  bergfuehrer : Bool
  /-- Eine Ausnahme des § 3 Abs 2 bis 4 gilt sinngemäß. -/
  ausnahme : Wertung
  /-- Der Schiführerausbildung vergleichbare Befähigung (§ 4 Abs 2). -/
  wieSchifuehrer : Wertung

/-- §§ 4 und 4a: Darf die Person diese Tätigkeit im Gelände ausüben, was die Bewilligungspflicht angeht? Ohne Erwerb oder als
    Bergführer `ja`. Auf der Piste und pistennah genügt die Bewilligung oder eine Ausnahme. Darüber hinaus richten sich Schitouren nach dem
    Bergsportführergesetz (§ 24 Abs 1 Satz 2): Eine Bewilligung oder eine Ausnahme mit der vergleichbaren Befähigung (§ 4 Abs 2, notwendig)
    gibt nur `offen`, ohne sie `nein`. § 4a Abs 2 übernimmt das für Snowboardbegleiter. `none` vor dem 1. 12. 2018.

    @key 10001085/p4/abs1
    @key 10001085/p4/abs2/satz1
    @key 10001085/p4/abs3
    @key 10001085/p4a -/
def befugt (tag : Datum) (t : Taetigkeit) (g : Gelaende) : Option Wertung :=
  if Datum.lt tag inkraft2018 then none
  else some (if !t.erwerbsmaessig || t.bergfuehrer then ja
    else if g = .darueberHinaus then und (oder (ofBool t.bewilligung) (und t.ausnahme t.wieSchifuehrer)) offen
    else oder (ofBool t.bewilligung) t.ausnahme)

/-- Die Voraussetzungen der Bewilligung nach § 22 Abs 2 (Schi) und § 26a Abs 2 (Snowboard). -/
structure Bewerber where
  natuerlichePerson : Bool
  /-- § 7 Abs 1 lit a: Staatsbürgerschaft. -/
  staatsbuergerschaft : Bool
  /-- § 7 Abs 1 lit b: Hauptwohnsitz in einem solchen Staat. -/
  hauptwohnsitz : Bool
  /-- § 7 Abs 1 lit c: Verlässlichkeit und gesundheitliche Eignung. -/
  verlaesslichGeeignet : Wertung
  /-- § 7 Abs 1 lit d: fachliche Befähigung und ausreichende Berufspraxis. **Offene Lesart:** Ob damit auch für Begleiter
      die Anforderungen an Schischulleiter (§ 7 Abs 4 und 5) gemeint sind oder die besonderen der lit b und c genügen, sagt
      der Text nicht. -/
  litD : Wertung := .offen
  /-- Schi: Staatlich geprüfter Schilehrer oder Landesschilehrer; Snowboard: Diplom-Snowboardlehrer oder Snowboardlehrer. -/
  lehrerpruefung : Bool
  fortbildungen : Bool
  schifuehrerpruefung : Bool
  alpinlehrgang : Bool
  /-- Kalendertage der Tätigkeit als Lehrkraft nach der Lehrerprüfung (nicht Unterrichtstage). -/
  praxisTage : Nat
  /-- Davon Kalendertage in einem Gebiet mit alpinem Charakter. -/
  alpinTage : Nat
  unternehmerpruefung : Bool

/-- § 22 Abs 2 lit c, § 26a Abs 2 lit c: mindestens zehn Wochen (70 Tage) Praxis, davon mindestens zwei Drittel im alpinen
    Gebiet. **Lesart:** Die zehn Wochen sind ein Zeitraum von 70 Kalendertagen der Tätigkeit. Gegenlesart: zehn Arbeitswochen mit weniger
    Arbeitstagen; danach könnte schon weniger genügen, was `praxisGenug` mit `nein` beantwortet (Beispiel unten). ‚Dieser
    Berufspraxis‘ kann die gesamte Praxis oder die verlangten zehn Wochen meinen: Reichen die alpinen Tage nur für die zehn
    Wochen (mindestens 47), ist es offen. -/
def praxisGenug (praxisTage alpinTage : Nat) : Wertung :=
  if praxisTage < 70 then nein
  else if 2 * praxisTage ≤ 3 * alpinTage then ja
  else if 47 ≤ alpinTage then offen else nein

/-- § 22 Abs 1 und 2, § 26a: Ist die Bewilligung zu erteilen? Unmögliche Angaben (mehr alpine Tage als Praxistage) und
    ein Antrag, über den nach früherem Recht zu entscheiden ist, ergeben `none`. **Lesart:** ‚entweder die Schiführerprüfung
    oder einen Alpinlehrgang‘ schließt nicht aus, dass jemand beides hat.

    @key 10001085/p22/abs1
    @key 10001085/p22/abs2/satz1
    @key 10001085/p22/abs2/lita
    @key 10001085/p22/abs2/litb
    @key 10001085/p22/abs2/litc
    @key 10001085/p22/abs2/litd
    @key 10001085/p26a/abs1
    @key 10001085/p26a/abs2 -/
def erteilung (antrag : Datum) (b : Bewerber) : Option Wertung :=
  if Datum.lt antrag inkraft2018 || b.praxisTage < b.alpinTage then none
  else some (und (ofBool (b.natuerlichePerson && b.staatsbuergerschaft && b.hauptwohnsitz && b.lehrerpruefung &&
      b.fortbildungen && (b.schifuehrerpruefung || b.alpinlehrgang) &&
      b.unternehmerpruefung))
    (und (praxisGenug b.praxisTage b.alpinTage) (und b.verlaesslichGeeignet b.litD)))

/-- § 23 Abs 1 Satz 2: Ist eine Unterlage zu § 7 Abs 1 lit b oder c, ausgestellt am `ausgestellt`, beim Einbringen noch
    nicht älter als drei Monate? Endet die Spanne an einem freien Tag, ist der Zeitraum bis zum nächsten Werktag `offen`
    (**Lesart**: Ob ein Höchstalter verschoben wird, sagt der Text nicht). `none` vor dem 1. 12. 2018.

    @key 10001085/p23/abs1/satz2 -/
def unterlageAktuell (ausgestellt eingebracht : Datum) : Option Wertung :=
  if Datum.lt eingebracht inkraft2018 || Datum.lt eingebracht ausgestellt then none
  else some (bisEndeOffen (ausgestellt.plusMonate 3) eingebracht)

/-- § 24 Abs 1: Darf ein Schibegleiter (nach § 26b sinngemäß ein Snowboardbegleiter) in diesem Gelände auf Schiabfahrten
    führen? Wer nur den Alpinlehrgang hat, auf der Piste und pistennah, darüber hinaus nicht. Wer die Schiführerprüfung hat,
    auf der Piste und pistennah; Touren darüber hinaus richten sich nach dem Bergsportführergesetz (`none`).

    @key 10001085/p24/abs1 -/
def gelaendeZulaessig (tag : Datum) (nurAlpinlehrgang : Bool) (g : Gelaende) : Option Wertung :=
  if Datum.lt tag inkraft2018 then none
  else match g with
    | .piste | .pistennah => some ja
    | .darueberHinaus => if nurAlpinlehrgang then some nein else none

/-- § 24 Abs 3 Satz 1: Steht kein Übernahmeverbot wegen eines Gastes entgegen? Verboten ist die Führung, wenn ein Gast augenscheinlich
    körperlich ungeeignet oder unzureichend ausgerüstet ist oder fehlende Kenntnisse erkennen lässt. `ja` heißt nur, dass Satz 1 nicht
    entgegensteht; Bewilligung, Gelände und Gruppengröße sind nicht geprüft.

    @key 10001085/p24/abs3/satz1 -/
def keinVerbotWegenGast (ungeeignet schlechtAusgeruestet ohneKenntnisse : Wertung) : Wertung :=
  nicht (oder ungeeignet (oder schlechtAusgeruestet ohneKenntnisse))

/-- § 24 Abs 3 Satz 2 bis 4: Ist eine Gruppe von `gaeste` Personen zulässig? Auf der Piste bis 12, ausnahmsweise bis 15;
    pistennah höchstens 8 und nur, soweit die Sicherheit es erlaubt (`sicherheit`). Für Touren sagt der Absatz nichts.

    @key 10001085/p24/abs3/satz2
    @key 10001085/p24/abs3/satz3
    @key 10001085/p24/abs3/satz4 -/
def gruppeZulaessig (tag : Datum) (g : Gelaende) (gaeste : Nat) (besondereGruende kurzfristig sicherheit : Wertung) :
    Option Wertung :=
  if Datum.lt tag inkraft2018 then none
  else match g with
    | .piste => some (if gaeste ≤ 12 then ja else if gaeste ≤ 15 then und besondereGruende kurzfristig else nein)
    | .pistennah => some (if 8 < gaeste then nein else sicherheit)
    | .darueberHinaus => none

/-- Der Stand der Fortbildungspflicht eines Begleiters. -/
inductive Fortbildung where
  /-- Keine Pflicht: Der Begleiter hat auch eine Schischulbewilligung (§ 25 Abs 1 letzter Satz). -/
  | befreit
  | erfuellt (w : Wertung)
  deriving DecidableEq, Repr

/-- § 25 Abs 1: Ist die Pflicht am `tag` erfüllt, wenn der letzte Kurs am `letzter` war? Alle drei Jahre, mit Aufschub ein
    Jahr länger. Bis zum Jahrestag `ja`, bis zum Ende jenes Kalenderjahres `offen` (**Lesart** wie
    `SbgSSchG.Betrieb.fortbildungErfuellt`), danach `nein`. **Lesart:** `schischulbewilligung` ist die Bewilligung einer
    Schischule, beim Snowboardbegleiter (§ 26b, sinngemäß) die der Snowboardschule.

    @key 10001085/p25/abs1/satz1
    @key 10001085/p25/abs1/satz2
    @key 10001085/p25/abs1/satz5 -/
def fortbildung (letzter tag : Datum) (aufschub schischulbewilligung : Bool) : Option Fortbildung :=
  if Datum.lt tag inkraft2018 then none
  else if schischulbewilligung then some .befreit
  else
    let jahrestag := letzter.plusJahre (if aufschub then 4 else 3)
    some (.erfuellt (if Datum.le tag jahrestag then ja
      else if Datum.le tag ⟨jahrestag.jahr, 12, 31⟩ then offen else nein))

/-- § 25 Abs 3: Kann die Behörde die Tätigkeit bis zur nachgeholten Fortbildung untersagen? Wenn der Kurs ungerechtfertigt
    oder nach einjährigem Aufschub trotz Aufforderung nicht besucht oder nur mangelhaft besucht wurde, und erst nach
    erfolgloser Ermahnung. `ja` heißt nur, dass das Ermessen (‚kann‘) eröffnet ist.

    @key 10001085/p25/abs3 -/
def untersagungOffenSteht (ungerechtfertigtVersaeumt : Wertung) (nachAufschubTrotzAufforderung : Bool)
    (mangelhaft : Wertung) (ermahnungErfolglos : Bool) : Wertung :=
  und (oder ungerechtfertigtVersaeumt (oder (ofBool nachAufschubTrotzAufforderung) mangelhaft)) (ofBool ermahnungErfolglos)

/-- Die Umstände des § 26 Abs 2. -/
structure Verhalten where
  /-- lit a: Eine persönliche Voraussetzung (§ 22 Abs 2 bzw. § 26a Abs 2) ist weggefallen. -/
  voraussetzungWeg : Wertung
  /-- lit b: Die Bewilligung wurde während einer Wintersaison nicht ausgeübt. -/
  saisonNichtAusgeuebt : Bool
  /-- lit c: Interessen des Tourismus, der Sicherheit oder schisportliche Belange werden grob geschädigt. -/
  grobGeschaedigt : Wertung
  /-- lit d: wiederholter Verstoß gegen das Gesetz. -/
  wiederholtVerstoss : Wertung

/-- § 26 Abs 2 (nach § 26b auch für Snowboardbegleiter): Ist die Bewilligung von Amts wegen zu entziehen? `none` vor dem
    1. 12. 2018.

    @key 10001085/p26/abs2
    @key 10001085/p26b -/
def entziehen (tag : Datum) (v : Verhalten) : Option Wertung :=
  if Datum.lt tag inkraft2018 then none
  else some (oder v.voraussetzungWeg (oder (ofBool v.saisonNichtAusgeuebt) (oder v.grobGeschaedigt v.wiederholtVerstoss)))

/-- § 26 Abs 1: Erlischt die Begleiter-Bewilligung? Durch Verzicht, Tod oder Entziehung. Anders als bei der Schischule
    (§ 15 Abs 2) gibt es keinen Fortbetrieb.

    @key 10001085/p26/abs1 -/
def erlischt (tag : Datum) (verzicht tod entzogen : Bool) : Option Bool :=
  if Datum.lt tag inkraft2018 then none else some (verzicht || tod || entzogen)

/-! ## Sätze und Beispiele -/

/-- Eine Person ohne Bewilligung, die unter eine Ausnahme fällt. -/
def beispielAusnahme : Taetigkeit := ⟨true, false, false, ja, nein⟩

/-- Ein Bewerber, der alle Voraussetzungen erfüllt. -/
def beispielBewerber : Bewerber :=
  { natuerlichePerson := true, staatsbuergerschaft := true, hauptwohnsitz := true, verlaesslichGeeignet := ja, litD := ja,
    lehrerpruefung := true, fortbildungen := true, schifuehrerpruefung := false, alpinlehrgang := true,
    praxisTage := 70, alpinTage := 47, unternehmerpruefung := true }

/-- Unter einer Ausnahme darf auf und nahe der Piste begleitet werden, darüber hinaus ohne vergleichbare Befähigung nicht. -/
theorem sbg_begleiter_ausnahme :
    befugt ⟨2026, 1, 10⟩ beispielAusnahme .piste = some ja ∧
    befugt ⟨2026, 1, 10⟩ beispielAusnahme .pistennah = some ja ∧
    befugt ⟨2026, 1, 10⟩ beispielAusnahme .darueberHinaus = some nein ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with wieSchifuehrer := ja } .darueberHinaus = some offen ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with ausnahme := nein, wieSchifuehrer := ja } .darueberHinaus = some nein ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with ausnahme := nein, bewilligung := true } .darueberHinaus = some offen ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with ausnahme := nein, bergfuehrer := true } .darueberHinaus = some ja ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with ausnahme := nein } .piste = some nein ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with ausnahme := nein, bergfuehrer := true } .piste = some ja ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with ausnahme := nein, bewilligung := true } .piste = some ja ∧
    befugt ⟨2026, 1, 10⟩ { beispielAusnahme with ausnahme := nein, erwerbsmaessig := false } .piste = some ja ∧
    befugt ⟨2018, 11, 30⟩ beispielAusnahme .piste = none ∧
    befugt ⟨2018, 12, 1⟩ beispielAusnahme .piste = some ja := by
  decide

/-- Wer weder Bewilligung noch Ausnahme hat und erwerbsmäßig ohne Bergführerbewilligung begleitet, darf es nirgends. -/
theorem sbg_begleiter_ohne_grundlage (tag : Datum) (t : Taetigkeit) (g : Gelaende) (w : Wertung)
    (he : t.erwerbsmaessig = true) (hb : t.bewilligung = false) (hf : t.bergfuehrer = false) (ha : t.ausnahme = nein)
    (h : befugt tag t g = some w) : w = nein := by
  unfold befugt at h
  split at h
  · exact absurd h (by simp)
  · rw [Option.some.injEq] at h
    subst h
    cases g <;> simp [he, hb, hf, ha, oder, und, ofBool]

/-- **Befund:** Bewilligung und Gelände widersprechen sich nie: Wer erwerbsmäßig ohne Bergführerbewilligung begleitet, bekommt nie zugleich
    `ja` zur Befugnis und `nein` zum Gelände. -/
theorem sbg_begleiter_kein_widerspruch (tag : Datum) (t : Taetigkeit) (nur : Bool) (g : Gelaende) (he : t.erwerbsmaessig = true)
    (hf : t.bergfuehrer = false) : ¬ (befugt tag t g = some ja ∧ gelaendeZulaessig tag nur g = some nein) := by
  rintro ⟨hb, hg⟩
  unfold befugt at hb
  unfold gelaendeZulaessig at hg
  split at hb
  · exact absurd hb (by simp)
  · rename_i h
    rw [ite_eq_right h] at hg
    cases g <;> simp_all
    exact absurd hb (by cases t.bewilligung <;> cases t.ausnahme <;> cases t.wieSchifuehrer <;> simp [oder, und, ofBool])

example : ¬ (befugt ⟨2026, 1, 1⟩ { beispielAusnahme with bewilligung := true } .darueberHinaus = some ja ∧
    gelaendeZulaessig ⟨2026, 1, 1⟩ true .darueberHinaus = some nein) :=
  sbg_begleiter_kein_widerspruch _ _ _ _ rfl rfl

example : befugt ⟨2026, 1, 1⟩ { beispielAusnahme with ausnahme := nein } .piste = some nein := by decide

/-- 70 Praxistage mit 47 alpinen reichen; 69 Tage oder 46 alpine nicht. 75 Tage mit 49 alpinen sind offen. -/
theorem sbg_begleiter_praxis_grenze :
    praxisGenug 70 47 = ja ∧ praxisGenug 70 46 = nein ∧ praxisGenug 69 46 = nein ∧ praxisGenug 75 50 = ja ∧
    praxisGenug 75 49 = offen ∧
    erteilung ⟨2026, 9, 1⟩ beispielBewerber = some ja ∧
    erteilung ⟨2026, 9, 1⟩ { beispielBewerber with alpinTage := 46 } = some nein ∧
    erteilung ⟨2026, 9, 1⟩ { beispielBewerber with alpinTage := 71 } = none ∧
    erteilung ⟨2026, 9, 1⟩ { beispielBewerber with alpinTage := 70 } = some ja ∧
    erteilung ⟨2018, 11, 30⟩ beispielBewerber = none ∧
    erteilung ⟨2026, 9, 1⟩ { beispielBewerber with litD := offen } = some offen ∧
    erteilung ⟨2026, 9, 1⟩ { beispielBewerber with alpinlehrgang := false } = some nein ∧
    erteilung ⟨2026, 9, 1⟩ { beispielBewerber with alpinlehrgang := false, schifuehrerpruefung := true } = some ja ∧
    erteilung ⟨2026, 9, 1⟩ { beispielBewerber with verlaesslichGeeignet := nein, litD := offen } = some nein := by
  decide

/-- Fehlt die Unternehmerprüfung, ist die Antwort `nein`, auch wenn lit d offen ist. -/
theorem sbg_begleiter_mangel (a : Datum) (b : Bewerber) (w : Wertung) (hu : b.unternehmerpruefung = false)
    (h : erteilung a b = some w) : w = nein := by
  unfold erteilung at h
  split at h
  · exact absurd h (by simp)
  · simp [hu, und, ofBool] at h
    exact h.symm

example : erteilung ⟨2026, 9, 1⟩ { beispielBewerber with unternehmerpruefung := false, litD := offen } = some nein := by
  decide

/-- Eine am 8. Jänner 2026 ausgestellte Unterlage gilt bis 8. April; danach nicht mehr. -/
theorem sbg_unterlage_grenze :
    unterlageAktuell ⟨2026, 1, 8⟩ ⟨2026, 4, 8⟩ = some ja ∧ unterlageAktuell ⟨2026, 1, 8⟩ ⟨2026, 4, 9⟩ = some nein ∧
    -- Der 8. August 2026 ist ein Samstag: am Sonntag und Montag offen.
    unterlageAktuell ⟨2026, 5, 8⟩ ⟨2026, 8, 10⟩ = some offen ∧ unterlageAktuell ⟨2026, 5, 8⟩ ⟨2026, 8, 11⟩ = some nein ∧
    unterlageAktuell ⟨2018, 9, 1⟩ ⟨2018, 11, 30⟩ = none ∧ unterlageAktuell ⟨2026, 5, 8⟩ ⟨2026, 5, 7⟩ = none := by
  decide

/-- Touren über den Pistenbereich hinaus: mit nur dem Alpinlehrgang `nein`, sonst hier nicht geregelt. -/
theorem sbg_begleiter_gelaende :
    gelaendeZulaessig ⟨2026, 1, 1⟩ true .piste = some ja ∧ gelaendeZulaessig ⟨2026, 1, 1⟩ true .pistennah = some ja ∧
    gelaendeZulaessig ⟨2026, 1, 1⟩ true .darueberHinaus = some nein ∧
    gelaendeZulaessig ⟨2026, 1, 1⟩ false .darueberHinaus = none ∧
    gelaendeZulaessig ⟨2026, 1, 1⟩ false .piste = some ja ∧ gelaendeZulaessig ⟨2018, 11, 30⟩ true .piste = none := by
  decide

/-- Zehn Arbeitswochen zu je fünf Tagen (50 Tage) genügen in dieser Lesart nicht. -/
example : praxisGenug 50 40 = nein := by decide

/-- Ein augenscheinlich ungeeigneter Gast genügt für das Verbot; ist nichts davon gegeben, steht Satz 1 nicht entgegen. -/
theorem sbg_begleiter_uebernahme :
    keinVerbotWegenGast nein nein nein = ja ∧ keinVerbotWegenGast ja nein nein = nein ∧ keinVerbotWegenGast nein ja nein = nein ∧
    keinVerbotWegenGast nein nein ja = nein ∧ keinVerbotWegenGast offen nein nein = offen := by
  decide

/-- Die Gruppengrößen: 12 und 13, 15 und 16 auf der Piste; 8 und 9 pistennah. -/
theorem sbg_begleiter_gruppe_grenze :
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 12 nein nein nein = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 13 ja ja nein = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 13 ja nein ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 13 nein ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 15 ja ja nein = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 16 ja ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .pistennah 8 nein nein ja = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .pistennah 8 ja ja offen = some offen ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .pistennah 9 ja ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .darueberHinaus 2 ja ja ja = none ∧
    gruppeZulaessig ⟨2018, 11, 30⟩ .piste 2 nein nein nein = none := by
  decide

/-- Mehr als fünfzehn Gäste sind auf der Piste nie zulässig. -/
theorem sbg_begleiter_nie_ueber_15 (tag : Datum) (n : Nat) (a b c w : Wertung) (hn : 15 < n)
    (h : gruppeZulaessig tag .piste n a b c = some w) : w = nein := by
  unfold gruppeZulaessig at h
  split at h
  · exact absurd h (by simp)
  · have h1 : ¬ n ≤ 12 := by omega
    have h2 : ¬ n ≤ 15 := by omega
    simp [h1, h2] at h
    exact h.symm

example : gruppeZulaessig ⟨2026, 1, 1⟩ .piste 20 ja ja ja = some nein := by decide

/-- Der Kurs vom 1. März 2023: bis 1. März 2026 erfüllt, bis Jahresende offen, mit Aufschub ein Jahr länger. -/
theorem sbg_begleiter_fortbildung_grenze :
    fortbildung ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ false false = some (.erfuellt ja) ∧
    fortbildung ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ false false = some (.erfuellt offen) ∧
    fortbildung ⟨2023, 3, 1⟩ ⟨2026, 12, 31⟩ false false = some (.erfuellt offen) ∧
    fortbildung ⟨2023, 3, 1⟩ ⟨2027, 1, 1⟩ false false = some (.erfuellt nein) ∧
    fortbildung ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ true false = some (.erfuellt ja) ∧
    fortbildung ⟨2023, 3, 1⟩ ⟨2030, 1, 1⟩ false true = some .befreit ∧
    fortbildung ⟨2014, 1, 1⟩ ⟨2018, 11, 30⟩ false false = none := by
  decide

/-- Bei Lehrkräften und Begleitern verschieden: Schon die mangelhafte Teilnahme eröffnet beim Begleiter die Untersagung,
    aber erst nach erfolgloser Ermahnung. -/
theorem sbg_begleiter_mangelhaft :
    untersagungOffenSteht nein false ja true = ja ∧ untersagungOffenSteht ja false nein true = ja ∧
    untersagungOffenSteht nein true nein true = ja ∧ untersagungOffenSteht nein false nein true = nein ∧
    untersagungOffenSteht ja true ja false = nein ∧ untersagungOffenSteht offen false nein true = offen := by
  decide

/-- Entziehung: jeder der vier Umstände genügt. -/
theorem sbg_begleiter_entziehen :
    entziehen ⟨2026, 1, 1⟩ ⟨ja, false, nein, nein⟩ = some ja ∧
    entziehen ⟨2026, 1, 1⟩ ⟨nein, true, nein, nein⟩ = some ja ∧
    entziehen ⟨2026, 1, 1⟩ ⟨nein, false, ja, nein⟩ = some ja ∧
    entziehen ⟨2026, 1, 1⟩ ⟨nein, false, nein, ja⟩ = some ja ∧
    entziehen ⟨2026, 1, 1⟩ ⟨nein, false, nein, nein⟩ = some nein ∧
    entziehen ⟨2026, 1, 1⟩ ⟨offen, false, nein, nein⟩ = some offen ∧
    entziehen ⟨2018, 11, 30⟩ ⟨ja, false, nein, nein⟩ = none := by
  decide

/-- Der Tod beendet die Begleiter-Bewilligung; die Schischulbewilligung kann dagegen fortbetrieben werden. -/
theorem sbg_begleiter_kein_fortbetrieb :
    erlischt ⟨2026, 1, 1⟩ false true false = some true ∧
    SbgSSchG.Erloeschen.erlischt ⟨2026, 1, 1⟩ false false true ja = some nein ∧
    erlischt ⟨2026, 1, 1⟩ true false false = some true ∧ erlischt ⟨2026, 1, 1⟩ false false true = some true ∧
    erlischt ⟨2026, 1, 1⟩ false false false = some false ∧ erlischt ⟨2018, 11, 30⟩ false true false = none := by
  decide

end AustrianLawLean.SbgSSchG.Begleiter
