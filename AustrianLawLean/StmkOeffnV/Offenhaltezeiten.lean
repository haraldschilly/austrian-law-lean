import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.OeZG.Landesverbund

/-!
# Steiermark: Steiermärkische Öffnungszeitenverordnung 2008 (§§ 1 bis 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). Steiermärkische Öffnungszeitenverordnung 2008,
LGBl. Nr. 101/2007, Änderungen LGBl. Nr. 105/2011, 98/2012, 97/2017, Gesetzesnummer 20000709. Dokumentnummern:
§ 1 (`LST40010247`), § 2 (`LST40010248`), § 3 (`LST40010249`), § 4 (`LST40021782`), § 5 (`LST40010251`), § 6 (`LST40010252`),
§ 7 (`LST40010253`), § 9 (`LST40010255`), § 11 (`LST40010257`) (Inkrafttreten), § 11a (`LST40021783`), § 12 (`LST40010259`).
Die Verordnung stützt sich auf §§ 4, 4a und 5 des Öffnungszeitengesetzes 2003 (ÖZG).

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2008 (§ 11). Für frühere Stichtage sagt das Modell nichts (`offen`). § 11a nennt
die Inkrafttretenstage der Änderungen: § 7 Z 2 seit 1. Jänner 2012, § 3 Abs 1 seit 31. Oktober 2012, § 4 Z 2 seit
29. November 2017. Vor diesen Tagen gilt die frühere Fassung, die nicht gelesen ist; das Modell gibt dort für die
geänderte Regel (§ 3 Abs 1 Wallfahrtsorte, § 7 Veranstaltungen) `offen`. Die Vorgängerverordnung 2003 (LGBl. Nr. 65/2003) ist mit § 12 außer Kraft.

## Zitate

* **§ 1 Abs 1 Stmk:** „Bäckereibetriebe dürfen für den Verkauf von Backwaren werktags ab 5.30 Uhr offen gehalten werden;
  ihre wöchentliche Gesamtoffenhaltezeit darf 87,5 Stunden betragen.“
* **§ 1 Abs 3 Stmk:** „Verkaufsstellen für Naturblumen und Verkaufsstellen für Obst im Gelände oder am Eingang von
  Krankenhäusern dürfen an Samstagen (werktags) bis 19.30 Uhr offen gehalten werden …“
* **§ 1 Abs 4 Stmk:** „Der Verkauf […] im Handel mit Kerzen, Grablichtern und Naturblumen am Muttertag, am 30. Oktober, 23.
  und 24. Dezember, sofern diese Tage auf einen Sonntag fallen, und am 1. November eines jeden Jahres innerhalb eines
  Zeitraumes von 8 bis 18 Uhr, begrenzt mit acht Stunden, gestattet.“
* **§ 2 Stmk:** „Die Verkaufsstellen im Gelände von Camping- und Badeplätzen dürfen […] vom 1. Juni bis 30. September an
  Samstagen (werktags) bis 21.00 Uhr offen gehalten werden.“
* **§ 3 Abs 1 Stmk** (Auszug): „In den Wallfahrtsorten […] dürfen vom 1. Mai bis 30. September die Verkaufsstellen für
  Ansichtskarten, Reiseandenken, Devotionalien und dergleichen an Samstagen (werktags) bis 19.00 Uhr offen gehalten
  werden.“
* **§ 3 Abs 2 Stmk** (Auszug): In den dort genannten Wallfahrtsorten ‚während der Wallfahrtszeit‘ der Handel mit
  Reiseproviant, Erfrischungen, Spielzeug, Kerzen, religiösem Schmuck, Naturblumen, Ansichtskarten, Fotoartikeln und
  Reiseandenken an Sonn- und Feiertagen innerhalb von 8 bis 18 Uhr, ‚begrenzt mit acht Stunden‘.
* **§ 3 Abs 3 Stmk** (Auszug): „… 1. der Benediktinerabtei Seckau: […] an Sonn- und Feiertagen in der Zeit vom 1. November
  bis einschließlich Ostermontag von 9.30 bis 11 Uhr und in der übrigen Jahreszeit von 9.30 bis 11 Uhr und von 13 bis 16
  Uhr, 2. dem Stift Admont und dem Stift Vorau: […] an Sonn- und Feiertagen in der Zeit vom 1. April bis 30. September von
  9 bis 12 Uhr gestattet.“
* **§ 4 Stmk** (Auszug): Sonn- und Feiertage 8 bis 18 Uhr, begrenzt mit acht Stunden, in Orten mit Sport- und
  Freizeiteinrichtungen: Z 1 Sommersaison (lit a: 1. Mai bis 30. September; lit b: 15. Mai bis 15. November; lit c: 1. Juni
  bis 30. September), Z 2 Wintersaison vom 1. Dezember bis einschließlich dem ersten Sonntag nach Ostern, Z 3 ganzjährig in
  Piber am Gelände des Bundesgestütes.
* **§ 5 Stmk:** Kirchenfeste an Sonn- und Feiertagen innerhalb eines Zeitraumes von 8 bis 18 Uhr, begrenzt mit acht Stunden.
* **§ 6 Stmk** (Auszug): Eisenerz an Sonn- und Feiertagen von 1. Mai bis 31. Oktober von 9 bis 17 Uhr; Bärnbach an
  Sonn- und Feiertagen von 9 bis 18 Uhr; Riegersburg in der Sommerzeit von 8 bis 18 Uhr, begrenzt mit acht Stunden;
  Spielfeld an Sonn- und Feiertagen von 5 bis 24 Uhr.
* **§ 7 Stmk** (Auszug): Veranstaltungen (Fronleichnam in Bad Aussee, Altaussee, Grundlsee; sportliche und motorsportliche
  Veranstaltungen) an Sonn- und Feiertagen innerhalb eines Zeitraumes von 8 bis 18 Uhr, begrenzt mit acht Stunden.
* **§ 9 Stmk:** „Das Rösten und der Verkauf von Kastanien sind vom 1. Oktober bis einschließlich 31. März eines jeden Jahres
  auch an Sonn- und Feiertagen von 8 bis 22 Uhr gestattet.“

## Lesarten

* **Ergänzen, nicht ersetzen:** Die Verordnung nennt Ausnahmen (§§ 1 bis 9). Die Verordnung allein gibt `ja` oder
  `offen`; ob eine Zeit sonst zulässig ist, sagt das ÖZG (`darfOffenSein`).
* **Werktag:** ‚werktags‘ und ‚Samstag (werktags)‘ meinen Montag bis Samstag ohne Feiertag (§ 7 Abs 2 ARG, aus dem
  Datum gerechnet).
* **Bäckerei am Morgen:** § 1 Abs 1 erlaubt ab 5.30 Uhr; das Bundesrecht (§ 4 Abs 2 ÖZG) gibt dasselbe. Das Modell
  nimmt den Zeitraum 5.30 bis 5.59 Uhr. Am 24. und 31. Dezember sagt § 6 ÖZG ‚von 6 Uhr‘; dort gibt die verbundene
  Funktion für diese halbe Stunde `offen`.
* **Naturblumen am Samstag (§ 1 Abs 3):** Ob der Zusatz ‚im Gelände oder am Eingang von Krankenhäusern‘ auch die
  Naturblumen erfasst, ist offen. Das Modell liest ihn so; für Naturblumen anderswo gibt die verbundene Funktion
  zwischen 18.00 und 19.30 Uhr `offen`.
* **Ortslisten:** Die Gemeinden und Orte der §§ 3, 4, 6, 7 sind Tatsachen der Eingabe (`ort` und `gebietsListe`),
  nicht aus dem Gesetz gelesen. `gebietsListe` wird für Wallfahrtsorte, Sportorte, Piber, Fronleichnam und
  Veranstaltungen gelesen; Stifte, Ausflugsziele und Kirchenfeste sind durch `ort` bestimmt.
* **Waren:** §§ 2 bis 7 erlauben nur den Verkauf der dort genannten Waren (`warenImKatalog`); die Warenlisten selbst
  sind nicht modelliert.
* **Ostern (§ 3 Abs 3 Z 1, § 4 Z 2):** aus dem Datum gerechnet (`ARG.Feiertage.osterTag`); Ostermontag ist der Tag
  nach dem Ostersonntag, der erste Sonntag nach Ostern sieben Tage nach ihm.
* **Wallfahrtszeit (§ 3 Abs 2):** eine Tatsache der Eingabe (`wallfahrtszeit`); der Text bestimmt sie nicht näher.
* **24. und 31. Dezember:** Die Verordnung nennt diese Tage nur für die Sonntage des § 1 Abs 4; an Werktagen
  rechnet die verbundene Funktion das ÖZG (§ 6).
* **Samstag, 24. oder 31. Dezember, Naturblumen:** § 1 Abs 3 nennt nur das Ende (19.30 Uhr). Liest man ihn auch für
  diese Tage, erlaubt er jede frühere Zeit ab dem Öffnen; die verbundene Funktion gibt dort deshalb von 6 bis 19.30 Uhr
  `offen`, soweit das ÖZG nicht ohnehin erlaubt.
* **‚Begrenzt mit acht Stunden‘:** Das Zeitfenster 8 bis 18 Uhr lässt jeden Zeitpunkt zu, aber die Öffnung ist auf
  acht Stunden begrenzt. Das Modell prüft die Dauer des Tages (`dauerMinuten ≤ 480`); es prüft nicht, welche acht
  Stunden.
* **§ 1 Abs 4 (Kerzen, Grablichter):** Der Zusatz ‚sofern diese Tage auf einen Sonntag fallen‘ erfasst nach dem
  Satzbau den 30. Oktober sowie den 23. und 24. Dezember; der 1. November steht für sich (‚eines jeden Jahres‘).
* **§ 9 (Kastanien):** ‚auch an Sonn- und Feiertagen‘ trägt sicher nur die Sonntage und Feiertage; ob das Fenster 8
  bis 22 Uhr auch an Werktagen gilt, ist offen. Die verbundene Funktion gibt dort in den Stunden, die das ÖZG
  nicht erlaubt, `offen`.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Vwgh, Vfgh, Justiz in Rechtssätzen und Entscheidungstexten, Lvwg; Suchworte
‚Steiermärkische Öffnungszeitenverordnung‘): keine Treffer. Die Lesarten sind daher Lesarten.

## Nicht modelliert

* **§ 1 Abs 1 bis 3 (Wochen-Gesamtzeit 87,5 Stunden) und § 10 (Beschäftigung):** in `StmkOeffnV.Ergaenzung`.
* **§ 8 (Erzeugerverkauf):** Die sinngemäße Geltung der §§ 2 bis 6 betrifft Erzeuger, die das ÖZG nicht als
  Verkaufsstelle erfasst; kein eigenes Zeitfenster.

## Befunde

* Die Verordnung allein gibt nie `nein` aus (`stmk_verordnung_nie_nein`). Verboten ist eine Zeit erst nach dem ÖZG; das
  entscheidet `darfOffenSein`.
-/

-- Modultabelle: §§ 1 bis 7 und 9 Steiermärkische Öffnungszeitenverordnung 2008 (Zeiten je Ort und Tag) | `stmk_verordnung_nie_nein`

namespace AustrianLawLean.StmkOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verkaufsstellen und Orte, auf die die Verordnung Zeiten knüpft. -/
inductive Ort where
  /-- Sonstige Verkaufsstelle ohne besondere Regel. -/
  | allgemein
  /-- Bäckereibetrieb (§ 1 Abs 1). -/
  | baeckerei
  /-- Naturblumen oder Obst am Krankenhaus (§ 1 Abs 3). -/
  | naturblumenKrankenhaus
  /-- Camping- oder Badeplatz (§ 2). -/
  | campingBadeplatz
  /-- Wallfahrtsort, Ansichtskarten und Reiseandenken am Samstag (§ 3 Abs 1). -/
  | wallfahrtsort
  /-- Benediktinerabtei Seckau (§ 3 Abs 3 Z 1). -/
  | stiftSeckau
  /-- Stift Admont oder Stift Vorau (§ 3 Abs 3 Z 2). -/
  | stiftAdmontVorau
  /-- Sportort, Sommersaison lit a (§ 4 Z 1 lit a). -/
  | sportSommerA
  /-- Sportort, Sommersaison lit b (§ 4 Z 1 lit b). -/
  | sportSommerB
  /-- Sportort, Sommersaison lit c (§ 4 Z 1 lit c). -/
  | sportSommerC
  /-- Sportort, Wintersaison (§ 4 Z 2). -/
  | sportWinter
  /-- Bundesgestüt Piber (§ 4 Z 3). -/
  | piber
  /-- Verkaufsstelle anlässlich eines Kirchenfestes (§ 5). -/
  | kirchenfest
  /-- Ausflugsziel Eisenerz (§ 6 Z 1). -/
  | eisenerz
  /-- Ausflugsziel Bärnbach (§ 6 Z 2). -/
  | baernbach
  /-- Ausflugsziel Riegersburg (§ 6 Z 3). -/
  | riegersburg
  /-- Ausflugsziel Spielfeld (§ 6 Z 4). -/
  | spielfeld
  /-- Verkaufsstelle anlässlich einer Veranstaltung (§ 7). -/
  | veranstaltung
  /-- Kastanien (§ 9). -/
  | kastanien
  /-- Handel mit Kerzen, Grablichtern oder Naturblumen (§ 1 Abs 4). -/
  | kerzen
  /-- Naturblumen, die nicht am Krankenhaus verkauft werden (§ 1 Abs 3, Lesart). -/
  | naturblumen
  /-- Verkaufsstelle in Bad Aussee, Altaussee oder Grundlsee (§ 7 Z 1, Fronleichnam und folgender Sonntag). -/
  | fronleichnamAusseerland
  deriving DecidableEq, Repr

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle oder des Ortes. -/
  ort : Ort
  /-- Der Ort steht in der Liste der jeweiligen Vorschrift (Wallfahrtsorte, Stifte, Sportorte, Ausflugsziele, Gebiete). -/
  gebietsListe : Bool
  /-- Sommerzeit nach dem Zeitzählungsgesetz (§ 6 Z 3). -/
  sommerzeit : Bool
  /-- Eine sportliche oder motorsportliche Veranstaltung nach § 7 Z 2 läuft am Tag. -/
  veranstaltung : Bool
  /-- Öffnungsdauer des Tages in Minuten (für „begrenzt mit acht Stunden“). -/
  dauerMinuten : Nat
  /-- Die angebotene Ware gehört zu den Waren, für die die jeweilige Vorschrift (§§ 2 bis 7) den Verkauf erlaubt. -/
  warenImKatalog : Bool
  /-- Die Wallfahrtszeit nach § 3 Abs 2 läuft. -/
  wallfahrtszeit : Bool

/-- Die Verordnung gilt seit 1. Jänner 2008 (§ 11). -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2008, 1, 1⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn sie gilt, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- § 1 Abs 1: Bäckerei werktags ab 5.30 Uhr (als Erweiterung bis 5.59 Uhr modelliert). -/
def baeckereiFrueh (l : Lage) (t : Uhrzeit) : Bool :=
  l.ort == .baeckerei && Uhrzeit.zwischen (Uhrzeit.um 5 30) (Uhrzeit.um 5 59) t

/-- § 1 Abs 4: Kerzen, Grablichter und Naturblumen am Muttertag (zweiter Sonntag im Mai), am 30. Oktober, 23. und
    24. Dezember, wenn diese auf einen Sonntag fallen, und am 1. November jedes Jahres. -/
def kerzenTag (d : Datum) : Bool :=
  (d.monat == 10 && d.tag == 30 && d.wochentag == 6) || (d.monat == 11 && d.tag == 1)
    || (d.monat == 5 && decide (8 ≤ d.tag) && decide (d.tag ≤ 14) && d.wochentag == 6)
    || (d.monat == 12 && (d.tag == 23 || d.tag == 24) && d.wochentag == 6)

/-- Werktag Montag bis Samstag, kein Feiertag: nur die Bäckerei (§ 1 Abs 1) ist hier geregelt. -/
def werktagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && !(ARG.Feiertage.istFeiertag stichtag) && decide (stichtag.wochentag ≤ 5) && baeckereiFrueh l t

/-- Monat und Tag als Zahl `MMTT` (1. Mai ist 501), damit Zeiträume über den Jahreswechsel einfach sind. -/
def mmtt (d : Datum) : Nat := d.monat * 100 + d.tag

/-- Liegt der Tag im Zeitraum von `von` bis `bis` (beide eingeschlossen, MMTT)? -/
def imZeitraum (d : Datum) (von bis : Nat) : Bool :=
  decide (von ≤ mmtt d ∧ mmtt d ≤ bis)

/-- Samstag (werktags): § 1 Abs 3 (Naturblumen und Obst am Krankenhaus bis 19.30 Uhr), § 2 (Camping bis 21.00 Uhr,
    1. Juni bis 30. September), § 3 Abs 1 (Wallfahrtsorte bis 19.00 Uhr, 1. Mai bis 30. September), sowie die
    Bäckerei. Die Zeit nach 18.00 Uhr ist die Erweiterung zum Bundesrecht. -/
def samstagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && !(ARG.Feiertage.istFeiertag stichtag) &&
    ((baeckereiFrueh l t) ||
     (match l.ort with
      | .naturblumenKrankenhaus => Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) t
      | .campingBadeplatz =>
          l.warenImKatalog && imZeitraum stichtag 601 930 && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 21 0) t
      | .wallfahrtsort =>
          l.warenImKatalog && l.gebietsListe && Datum.le ⟨2012, 10, 31⟩ stichtag && imZeitraum stichtag 501 930
            && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) t
      | _ => false))

/-- Ostersonntag des Jahres als Tageszahl, plus `n` Tage. -/
def osterPlus (d : Datum) (n : Nat) : Nat := ARG.Feiertage.osterTag d.jahr + n

/-- § 4 Z 2: Wintersaison vom 1. Dezember bis einschließlich dem ersten Sonntag nach Ostern. -/
def winterSaison (d : Datum) : Bool :=
  imZeitraum d 1201 1231 || decide (d.toTag ≤ osterPlus d 7)

/-- § 3 Abs 3 Z 1: die Zeit vom 1. November bis einschließlich Ostermontag (Seckau: nur vormittags). -/
def seckauWinter (d : Datum) : Bool :=
  imZeitraum d 1101 1231 || decide (d.toTag ≤ osterPlus d 1)

/-- § 7 Z 1: Fronleichnam (60 Tage nach Ostern) und der darauf folgende Sonntag (63 Tage). -/
def fronleichnamOderSonntag (d : Datum) : Bool :=
  d.toTag == osterPlus d 60 || d.toTag == osterPlus d 63

/-- Sonn- und Feiertag: §§ 3, 4, 5, 6, 7, 9 (Orte, Saisonzeiten, Kirchenfeste, Ausflugsziele, Veranstaltungen,
    Kastanien). Außer bei Kastanien muss die Ware zum Katalog der Vorschrift gehören. Spielfeld „bis 24 Uhr“ ist als 23.59 Uhr modelliert. -/
def sonnFeiertagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && (ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6)
    && (l.ort == .kastanien || l.warenImKatalog) &&
    (match l.ort with
     | .stiftSeckau =>
         Uhrzeit.zwischen (Uhrzeit.um 9 30) (Uhrzeit.um 11 0) t
           || (!(seckauWinter stichtag) && Uhrzeit.zwischen (Uhrzeit.um 13 0) (Uhrzeit.um 16 0) t)
     | .wallfahrtsort =>
         l.gebietsListe && l.wallfahrtszeit && l.dauerMinuten ≤ 480
           && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .fronleichnamAusseerland =>
         l.gebietsListe && fronleichnamOderSonntag stichtag && l.dauerMinuten ≤ 480
           && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .stiftAdmontVorau => imZeitraum stichtag 401 930 && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 12 0) t
     | .sportSommerA =>
         l.gebietsListe && imZeitraum stichtag 501 930 && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sportSommerB =>
         l.gebietsListe && imZeitraum stichtag 515 1115 && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sportSommerC =>
         l.gebietsListe && imZeitraum stichtag 601 930 && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sportWinter =>
         l.gebietsListe && Datum.le ⟨2017, 11, 29⟩ stichtag
           && winterSaison stichtag
           && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .piber => l.gebietsListe && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .kirchenfest => l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .eisenerz => imZeitraum stichtag 501 1031 && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 17 0) t
     | .baernbach => Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 18 0) t
     | .riegersburg => l.sommerzeit && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .spielfeld => Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 59) t
     | .veranstaltung =>
         l.veranstaltung && l.gebietsListe && Datum.le ⟨2012, 1, 1⟩ stichtag && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .kastanien =>
         (imZeitraum stichtag 1001 1231 || imZeitraum stichtag 101 331) && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 22 0) t
     | _ => false)

/-- Offenhalten nach dieser Verordnung: `ja`, wenn eine Regel der Verordnung die Zeit erlaubt, sonst `offen`.
    Der 1. November zählt an jedem Wochentag (§ 1 Abs 4). Am 24. und 31. Dezember gilt an Werktagen `offen`
    (§ 6 ÖZG, nicht gerechnet). -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if l.ort == .kerzen then
    ausgabe (gilt stichtag && kerzenTag stichtag && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t)
  else if ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6 then ausgabe (sonnFeiertagErlaubt l stichtag t)
  else if stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31) then Wertung.offen
  else if stichtag.wochentag == 5 then ausgabe (samstagErlaubt l stichtag t)
  else ausgabe (werktagErlaubt l stichtag t)

/-! ## Verordnung und Bundesrecht -/

/-- Zeiten, die eine andere Lesart oder ein nicht gelesener früherer Stand erlauben kann. -/
def vielleichtErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  let feierSo := ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6
  let werktagSamstag := !feierSo && stichtag.wochentag == 5
  let zwischen (a b : Uhrzeit) := Uhrzeit.zwischen a b t
  !(gilt stichtag)
    || (werktagSamstag && l.ort == .naturblumen && zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 19 30))
    || (werktagSamstag && stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31)
          && l.ort == .naturblumenKrankenhaus && zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 19 30))
    || (!feierSo && stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31)
          && l.ort == .baeckerei && zwischen (Uhrzeit.um 5 30) (Uhrzeit.um 5 59))
    || (!feierSo && l.ort == .kastanien && (imZeitraum stichtag 1001 1231 || imZeitraum stichtag 101 331)
          && zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 22 0))
    || (werktagSamstag && l.ort == .wallfahrtsort && !(Datum.le ⟨2012, 10, 31⟩ stichtag) && l.gebietsListe
          && l.warenImKatalog && imZeitraum stichtag 501 930 && zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 0))
    || (feierSo && l.ort == .sportWinter && !(Datum.le ⟨2017, 11, 29⟩ stichtag) && l.gebietsListe && l.warenImKatalog
          && winterSaison stichtag && zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0))
    || (feierSo && l.ort == .veranstaltung && !(Datum.le ⟨2012, 1, 1⟩ stichtag) && l.gebietsListe && l.warenImKatalog
          && zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0))

/-- Darf zu dieser Zeit offen sein? Verbindet die Verordnung mit dem ÖZG (`OeZG.Landesverbund`); `ware` ist die Ware
    im Sinn des ÖZG (§ 6). -/
def darfOffenSein (l : Lage) (ware : OeZG.Offenhaltezeiten.Ware) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  OeZG.Landesverbund.verbinde (offenhalten l stichtag t) (vielleichtErlaubt l stichtag t)
    (OeZG.Landesverbund.bundesAntwort ware stichtag t)

/-! ## Beispiele und Sätze -/

/-- Ein allgemeiner Laden ohne besondere Lage. -/
def beispielLaden : Lage :=
  { ort := .allgemein, gebietsListe := false, sommerzeit := false, veranstaltung := false, dauerMinuten := 0,
    warenImKatalog := true, wallfahrtszeit := false }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 20. Juni 2026. -/
def samstagJuni : Datum := ⟨2026, 6, 20⟩

/-- Sonntag, 20. Dezember 2026. -/
def sonntag : Datum := ⟨2026, 12, 20⟩

/-- **Satz (Bäckerei am Morgen):** Montag um 5.30 Uhr ist erlaubt, 5.29 Uhr nicht. -/
example : offenhalten { beispielLaden with ort := .baeckerei } montag (Uhrzeit.um 5 30) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .baeckerei } montag (Uhrzeit.um 5 29) = Wertung.offen := by decide +kernel

/-- **Beispiel (Allgemeiner Laden am Werktag):** Die Verordnung sagt nichts; `offen`. -/
example : offenhalten beispielLaden montag (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Camping am Samstag):** Im Juni bis 21.00 Uhr, im Dezember nicht. -/
example : offenhalten { beispielLaden with ort := .campingBadeplatz } samstagJuni (Uhrzeit.um 21 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .campingBadeplatz } samstagJuni (Uhrzeit.um 21 1) = Wertung.offen := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2026, 12, 19⟩ (Uhrzeit.um 19 0) = Wertung.offen := by
  decide +kernel

/-- **Beispiel (Kerzen am 30. Oktober):** Am Freitag, dem 30. Oktober 2026, nicht erfasst (`offen`); am Sonntag, dem
    30. Oktober 2022, bis 18.00 Uhr erlaubt. -/
example : offenhalten { beispielLaden with ort := .kerzen } ⟨2026, 10, 30⟩ (Uhrzeit.um 17 59) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .kerzen } ⟨2022, 10, 30⟩ (Uhrzeit.um 17 59) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .kerzen } ⟨2022, 10, 30⟩ (Uhrzeit.um 18 1) = Wertung.offen := by decide +kernel

/-- **Beispiel (Muttertag, 10. Mai 2026):** 8.00 Uhr erlaubt, 7.59 Uhr nicht. -/
example : offenhalten { beispielLaden with ort := .kerzen } ⟨2026, 5, 10⟩ (Uhrzeit.um 8 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .kerzen } ⟨2026, 5, 10⟩ (Uhrzeit.um 7 59) = Wertung.offen := by decide +kernel

/-- **Beispiel (Ware):** Ein Campingplatzgeschäft mit anderer Ware ist nicht erfasst. -/
example : offenhalten { beispielLaden with ort := .campingBadeplatz, warenImKatalog := false } samstagJuni
    (Uhrzeit.um 21 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Krankenhaus am Samstag):** 19.30 Uhr erlaubt, 19.31 Uhr nicht; am Samstag, dem 24. Dezember 2022, `offen`. -/
example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } samstagJuni (Uhrzeit.um 19 30)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } samstagJuni (Uhrzeit.um 19 31)
    = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } ⟨2022, 12, 24⟩ (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Sportort im Winter):** Ab 29. November 2017, höchstens acht Stunden. -/
example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 } sonntag
    (Uhrzeit.um 8 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 481 } sonntag
    (Uhrzeit.um 8 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Ausflugsziele, Kirchenfest, Piber, Veranstaltung):** je ein erlaubter Zeitpunkt. -/
example : offenhalten { beispielLaden with ort := .eisenerz } ⟨2026, 6, 14⟩ (Uhrzeit.um 17 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .baernbach } sonntag (Uhrzeit.um 18 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .riegersburg, sommerzeit := true } ⟨2026, 6, 14⟩ (Uhrzeit.um 8 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .spielfeld } sonntag (Uhrzeit.um 5 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .kirchenfest } sonntag (Uhrzeit.um 8 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .piber, gebietsListe := true } sonntag (Uhrzeit.um 8 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .veranstaltung, veranstaltung := true, gebietsListe := true } sonntag
    (Uhrzeit.um 8 0) = Wertung.ja := by decide +kernel

/-- **Beispiel (Stift Vorau, Sonntag):** Im Juni bis 12.00 Uhr erlaubt, im Dezember nicht. -/
example : offenhalten { beispielLaden with ort := .stiftAdmontVorau } samstagJuni (Uhrzeit.um 10 0)
    = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .stiftAdmontVorau } ⟨2026, 6, 21⟩ (Uhrzeit.um 11 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .stiftAdmontVorau } sonntag (Uhrzeit.um 11 0) = Wertung.offen := by
  decide +kernel

/-- **Beispiel (Seckau, nach Ostern 2026, Ostermontag 6. April):** Sonntag, 12. April, nachmittags erlaubt; am
    Ostersonntag, 5. April, nur vormittags. -/
example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 4, 12⟩ (Uhrzeit.um 14 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 4, 5⟩ (Uhrzeit.um 14 0) = Wertung.offen := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 6, 14⟩ (Uhrzeit.um 14 0) = Wertung.ja := by
  decide +kernel

/-- **Beispiel (Kastanien, Stichtag):** Am 1. Dezember bis 22.00 Uhr erlaubt; vor dem 1. Jänner 2008 sagt das Modell nichts. -/
example : offenhalten { beispielLaden with ort := .kastanien } ⟨2026, 12, 6⟩ (Uhrzeit.um 21 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .kastanien } ⟨2007, 12, 6⟩ (Uhrzeit.um 21 0)
    = Wertung.offen := by decide +kernel

/-- `ausgabe` gibt nur `ja` oder `offen` (ausgewiesen). -/
theorem stmk_ausgabe_ne_nein (b : Bool) : ausgabe b ≠ Wertung.nein := by cases b <;> decide

/-- **Satz (Schweigen ist nicht nein):** Beim Offenhalten gibt das Modell nie `nein` aus. -/
theorem stmk_verordnung_nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten
  repeat' split
  all_goals first | exact stmk_ausgabe_ne_nein _ | decide

/-- **Beispiele (§ 3 Abs 2, Wallfahrtszeit):** Sonntag, 20. Juni 2027. -/
example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true, wallfahrtszeit := true, dauerMinuten := 480 }
    ⟨2027, 6, 20⟩ (Uhrzeit.um 18 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true, dauerMinuten := 480 }
    ⟨2027, 6, 20⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

/-- **Beispiele (§ 4 Z 2, Ende der Wintersaison):** 2026 ist der erste Sonntag nach Ostern der 12. April. -/
example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 4, 12⟩ (Uhrzeit.um 9 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 4, 19⟩ (Uhrzeit.um 9 0) = Wertung.offen := by decide +kernel

/-- **Beispiele (§ 7 Z 1):** Fronleichnam, 4. Juni 2026, und Sonntag, 7. Juni 2026; am 14. Juni nicht. -/
example : offenhalten { beispielLaden with ort := .fronleichnamAusseerland, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 6, 4⟩ (Uhrzeit.um 9 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .fronleichnamAusseerland, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 9 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .fronleichnamAusseerland, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 9 0) = Wertung.offen := by decide +kernel

/-- **Beispiele (Saisongrenzen § 2):** Samstag, 31. Mai 2025 nicht, 1. Juni 2019 ja, 30. September 2023 ja,
    1. Oktober 2022 nicht. -/
example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2025, 5, 31⟩ (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2019, 6, 1⟩ (Uhrzeit.um 19 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2023, 9, 30⟩ (Uhrzeit.um 19 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2022, 10, 1⟩ (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiele (§ 3 Abs 1):** Samstag, 30. April 2022 nicht, 7. Mai 2022 ja. -/
example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2022, 4, 30⟩
    (Uhrzeit.um 19 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2022, 5, 7⟩
    (Uhrzeit.um 19 0) = Wertung.ja := by decide +kernel

/-- **Beispiele (§ 6 Z 1 und § 9):** Sonntag, 31. Oktober 2027 in Eisenerz ja, 7. November nicht; Kastanien am
    Sonntag, 31. März 2024 ja, am 7. April nicht. -/
example : offenhalten { beispielLaden with ort := .eisenerz } ⟨2027, 10, 31⟩ (Uhrzeit.um 9 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .eisenerz } ⟨2027, 11, 7⟩ (Uhrzeit.um 9 0) = Wertung.offen := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .kastanien } ⟨2024, 3, 31⟩ (Uhrzeit.um 9 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .kastanien } ⟨2024, 4, 7⟩ (Uhrzeit.um 9 0) = Wertung.offen := by
  decide +kernel

/-- **Beispiele (verbunden):** Montag 22.00 Uhr nein; Sonntag um 10.00 Uhr nein; Heiligabend 14.00 ja, 14.01 nein. -/
example : darfOffenSein beispielLaden .allgemein montag (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein sonntag (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 14 0) = Wertung.ja := by decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 14 1) = Wertung.nein := by
  decide +kernel

/-- **Beispiele (Lesarten):** Naturblumen am Samstag um 19.00 Uhr anderswo offen; Kastanien am Werktag um 21.30 Uhr
    offen. -/
example : darfOffenSein { beispielLaden with ort := .naturblumen } .naturblumen samstagJuni (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein montag (Uhrzeit.um 21 30)
    = Wertung.offen := by decide +kernel

/-! ## Grenztabellen

Je Zeitfenster aus dem Wortlaut: erste und letzte Minute erlaubt, die Minute davor und danach nicht. Je Saison der
erste und letzte Tag und der Tag daneben; je Voraussetzung ein Fall, in dem sie fehlt. -/

/-- Grenzprobe eines Zeitfensters: `von` und `bis` sind erlaubt, `davor` und `danach` nicht. -/
def musterFensterFestgestellt (l : Lage) (d : Datum) (davor von bis danach : Uhrzeit) : Bool :=
  offenhalten l d von == Wertung.ja && offenhalten l d bis == Wertung.ja && offenhalten l d davor != Wertung.ja
    && offenhalten l d danach != Wertung.ja

example : offenhalten { beispielLaden with ort := .baeckerei } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 30) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .baeckerei } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .baeckerei } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 29) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .baeckerei } ⟨2026, 6, 20⟩ (Uhrzeit.um 5 30) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .baeckerei } ⟨2026, 6, 20⟩ (Uhrzeit.um 5 59) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .baeckerei } ⟨2026, 6, 20⟩ (Uhrzeit.um 5 29) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .baeckerei } ⟨2026, 12, 21⟩ (Uhrzeit.um 6 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten beispielLaden ⟨2026, 12, 21⟩ (Uhrzeit.um 5 30) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .naturblumenKrankenhaus } ⟨2026, 6, 20⟩ (Uhrzeit.um 18 0)
    (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .campingBadeplatz } ⟨2024, 6, 1⟩ (Uhrzeit.um 18 0) (Uhrzeit.um
    18 1) (Uhrzeit.um 21 0) (Uhrzeit.um 21 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .campingBadeplatz } ⟨2023, 9, 30⟩ (Uhrzeit.um 18 0) (Uhrzeit.um
    18 1) (Uhrzeit.um 21 0) (Uhrzeit.um 21 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2025, 5, 31⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2022, 10, 1⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz, warenImKatalog := false } ⟨2024, 6, 1⟩
    (Uhrzeit.um 19 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2020, 5, 2⟩ (Uhrzeit.um
    18 0) (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2023, 9, 30⟩ (Uhrzeit.um
    18 0) (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2013, 5, 4⟩ (Uhrzeit.um
    18 0) (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2022, 4, 30⟩ (Uhrzeit.um
    18 30) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2022, 10, 1⟩ (Uhrzeit.um
    18 30) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } ⟨2012, 5, 5⟩ (Uhrzeit.um 18
    30) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort } ⟨2023, 9, 30⟩ (Uhrzeit.um 18 30) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true, warenImKatalog := false }
    ⟨2023, 9, 30⟩ (Uhrzeit.um 18 30) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2022, 10, 30⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2026, 11, 1⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2022, 5, 8⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2023, 5, 14⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2018, 12, 23⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2023, 12, 24⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2023, 10, 30⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2022, 5, 15⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2023, 5, 7⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2023, 12, 23⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2007, 11, 1⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2026, 10, 31⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2026, 11, 2⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 481 } ⟨2026, 11, 1⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .stiftSeckau } ⟨2026, 11, 8⟩ (Uhrzeit.um 9 29) (Uhrzeit.um 9 30)
    (Uhrzeit.um 11 0) (Uhrzeit.um 11 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 11, 8⟩ (Uhrzeit.um 14 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .stiftSeckau } ⟨2026, 4, 12⟩ (Uhrzeit.um 9 29) (Uhrzeit.um 9 30)
    (Uhrzeit.um 11 0) (Uhrzeit.um 11 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .stiftSeckau } ⟨2026, 4, 12⟩ (Uhrzeit.um 12 59) (Uhrzeit.um 13
    0) (Uhrzeit.um 16 0) (Uhrzeit.um 16 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .stiftSeckau } ⟨2027, 10, 31⟩ (Uhrzeit.um 9 29) (Uhrzeit.um 9
    30) (Uhrzeit.um 11 0) (Uhrzeit.um 11 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .stiftSeckau } ⟨2027, 10, 31⟩ (Uhrzeit.um 12 59) (Uhrzeit.um 13
    0) (Uhrzeit.um 16 0) (Uhrzeit.um 16 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 4, 6⟩ (Uhrzeit.um 13 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 11, 1⟩ (Uhrzeit.um 13 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2023, 12, 31⟩ (Uhrzeit.um 13 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .stiftAdmontVorau } ⟨2018, 4, 1⟩ (Uhrzeit.um 8 59) (Uhrzeit.um 9
    0) (Uhrzeit.um 12 0) (Uhrzeit.um 12 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .stiftAdmontVorau } ⟨2018, 9, 30⟩ (Uhrzeit.um 8 59) (Uhrzeit.um
    9 0) (Uhrzeit.um 12 0) (Uhrzeit.um 12 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .stiftAdmontVorau } ⟨2019, 3, 31⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .stiftAdmontVorau } ⟨2017, 10, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja
    := by decide +kernel
example : musterFensterFestgestellt
    { beispielLaden with ort := .wallfahrtsort, gebietsListe := true, wallfahrtszeit := true, dauerMinuten := 480 }
    ⟨2027, 6, 20⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort, gebietsListe := true, dauerMinuten := 480 }
    ⟨2027, 6, 20⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort, wallfahrtszeit := true, dauerMinuten := 480 }
    ⟨2027, 6, 20⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .wallfahrtsort, gebietsListe := true, wallfahrtszeit := true, dauerMinuten := 481 }
    ⟨2027, 6, 20⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportSommerA, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 5, 1⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportSommerA, gebietsListe := true, dauerMinuten := 480 }
    ⟨2018, 9, 30⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerA, gebietsListe := true, dauerMinuten := 480 }
    ⟨2023, 4, 30⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerA, gebietsListe := true, dauerMinuten := 480 }
    ⟨2017, 10, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerA, dauerMinuten := 480 } ⟨2026, 5, 1⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerA, gebietsListe := true, dauerMinuten := 481 }
    ⟨2026, 5, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .sportSommerA, gebietsListe := true, dauerMinuten := 480, warenImKatalog := false }
    ⟨2026, 5, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportSommerB, gebietsListe := true, dauerMinuten := 480 }
    ⟨2022, 5, 15⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportSommerB, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 11, 15⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerB, gebietsListe := true, dauerMinuten := 480 }
    ⟨2023, 5, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerB, gebietsListe := true, dauerMinuten := 480 }
    ⟨2025, 11, 16⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerB, dauerMinuten := 480 } ⟨2022, 5, 15⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerB, gebietsListe := true, dauerMinuten := 481 }
    ⟨2022, 5, 15⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .sportSommerB, gebietsListe := true, dauerMinuten := 480, warenImKatalog := false }
    ⟨2022, 5, 15⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportSommerC, gebietsListe := true, dauerMinuten := 480 }
    ⟨2025, 6, 1⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportSommerC, gebietsListe := true, dauerMinuten := 480 }
    ⟨2018, 9, 30⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerC, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 5, 31⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerC, gebietsListe := true, dauerMinuten := 480 }
    ⟨2017, 10, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerC, dauerMinuten := 480 } ⟨2025, 6, 1⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportSommerC, gebietsListe := true, dauerMinuten := 481 }
    ⟨2025, 6, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .sportSommerC, gebietsListe := true, dauerMinuten := 480, warenImKatalog := false }
    ⟨2025, 6, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2024, 12, 1⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2023, 12, 31⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 4, 12⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2018, 1, 7⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2025, 11, 30⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 4, 19⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportWinter, dauerMinuten := 480 } ⟨2024, 12, 1⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 481 }
    ⟨2024, 12, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480, warenImKatalog := false }
    ⟨2024, 12, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .piber, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .piber, dauerMinuten := 480 } ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .piber, gebietsListe := true, dauerMinuten := 481 } ⟨2026, 6, 14⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .piber, gebietsListe := true, dauerMinuten := 480, warenImKatalog := false }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kirchenfest, dauerMinuten := 480 } ⟨2026, 6, 14⟩ (Uhrzeit.um 7
    59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .kirchenfest, dauerMinuten := 481 } ⟨2026, 6, 14⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kirchenfest, dauerMinuten := 480, warenImKatalog := false }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .eisenerz } ⟨2026, 5, 1⟩ (Uhrzeit.um 8 59) (Uhrzeit.um 9 0)
    (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .eisenerz } ⟨2027, 10, 31⟩ (Uhrzeit.um 8 59) (Uhrzeit.um 9 0)
    (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .eisenerz } ⟨2023, 4, 30⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .eisenerz } ⟨2026, 11, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .baernbach } ⟨2026, 12, 20⟩ (Uhrzeit.um 8 59) (Uhrzeit.um 9 0)
    (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .riegersburg, sommerzeit := true, dauerMinuten := 480 }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .riegersburg, dauerMinuten := 480 } ⟨2026, 6, 14⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .riegersburg, sommerzeit := true, dauerMinuten := 481 }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .spielfeld } ⟨2026, 12, 20⟩ (Uhrzeit.um 4 59) (Uhrzeit.um 5 0)
    (Uhrzeit.um 23 59) (Uhrzeit.um 4 59) = true := by decide +kernel
example : musterFensterFestgestellt
    { beispielLaden with ort := .veranstaltung, gebietsListe := true, veranstaltung := true, dauerMinuten := 480 }
    ⟨2012, 1, 1⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .veranstaltung, gebietsListe := true, veranstaltung := true, dauerMinuten := 480 }
    ⟨2011, 12, 25⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .veranstaltung, gebietsListe := true, dauerMinuten := 480 }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .veranstaltung, veranstaltung := true, dauerMinuten := 480 }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .veranstaltung, gebietsListe := true, veranstaltung := true, dauerMinuten := 481 }
    ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt
    { beispielLaden with ort := .fronleichnamAusseerland, gebietsListe := true, dauerMinuten := 480 } ⟨2026, 6, 4⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt
    { beispielLaden with ort := .fronleichnamAusseerland, gebietsListe := true, dauerMinuten := 480 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .fronleichnamAusseerland, gebietsListe := true, dauerMinuten := 480 } ⟨2026, 6, 14⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .fronleichnamAusseerland, dauerMinuten := 480 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .fronleichnamAusseerland, gebietsListe := true, dauerMinuten := 481 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kastanien, warenImKatalog := false } ⟨2023, 10, 1⟩ (Uhrzeit.um
    7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 22 0) (Uhrzeit.um 22 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kastanien, warenImKatalog := false } ⟨2023, 12, 31⟩ (Uhrzeit.um
    7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 22 0) (Uhrzeit.um 22 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kastanien, warenImKatalog := false } ⟨2026, 1, 1⟩ (Uhrzeit.um 7
    59) (Uhrzeit.um 8 0) (Uhrzeit.um 22 0) (Uhrzeit.um 22 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .kastanien, warenImKatalog := false } ⟨2024, 3, 31⟩ (Uhrzeit.um
    7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 22 0) (Uhrzeit.um 22 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .kastanien, warenImKatalog := false } ⟨2018, 9, 30⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .kastanien, warenImKatalog := false } ⟨2024, 4, 1⟩ (Uhrzeit.um 10
    0) ≠ Wertung.ja := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2026, 6, 20⟩ (Uhrzeit.um 18 1) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2026, 6, 20⟩ (Uhrzeit.um 19 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2026, 6, 20⟩ (Uhrzeit.um 19 31) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2022, 12, 24⟩ (Uhrzeit.um
    18 1) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2022, 12, 24⟩ (Uhrzeit.um
    19 30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2022, 12, 24⟩ (Uhrzeit.um
    19 31) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .baeckerei } .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 5 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .baeckerei } .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 5 59) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .baeckerei } .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 5 29) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .baeckerei } .allgemein ⟨2026, 12, 31⟩ (Uhrzeit.um 5 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .baeckerei } .allgemein ⟨2026, 12, 31⟩ (Uhrzeit.um 5 59) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .baeckerei } .allgemein ⟨2026, 12, 31⟩ (Uhrzeit.um 5 29) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 12, 21⟩ (Uhrzeit.um 21 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 12, 21⟩ (Uhrzeit.um 22 1) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 3, 31⟩ (Uhrzeit.um 21 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 3, 31⟩ (Uhrzeit.um 22 1) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 10, 1⟩ (Uhrzeit.um 21 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 10, 1⟩ (Uhrzeit.um 22 1) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 9, 30⟩ (Uhrzeit.um 21 30) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .kastanien } .allgemein ⟨2026, 4, 1⟩ (Uhrzeit.um 21 30) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } .allgemein ⟨2012, 5, 5⟩
    (Uhrzeit.um 18 1) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } .allgemein ⟨2012, 5, 5⟩
    (Uhrzeit.um 19 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } .allgemein ⟨2012, 5, 5⟩
    (Uhrzeit.um 19 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wallfahrtsort } .allgemein ⟨2012, 5, 5⟩ (Uhrzeit.um 18 30) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wallfahrtsort, gebietsListe := true, warenImKatalog := false }
    .allgemein ⟨2012, 5, 5⟩ (Uhrzeit.um 18 30) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sportWinter, gebietsListe := true } .allgemein ⟨2017, 1, 8⟩
    (Uhrzeit.um 8 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sportWinter, gebietsListe := true } .allgemein ⟨2017, 1, 8⟩
    (Uhrzeit.um 18 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sportWinter, gebietsListe := true } .allgemein ⟨2017, 1, 8⟩
    (Uhrzeit.um 18 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sportWinter } .allgemein ⟨2017, 1, 8⟩ (Uhrzeit.um 10 0) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sportWinter, gebietsListe := true, warenImKatalog := false }
    .allgemein ⟨2017, 1, 8⟩ (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .veranstaltung, gebietsListe := true } .allgemein ⟨2011, 5, 8⟩
    (Uhrzeit.um 8 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .veranstaltung, gebietsListe := true } .allgemein ⟨2011, 5, 8⟩
    (Uhrzeit.um 18 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .veranstaltung, gebietsListe := true } .allgemein ⟨2011, 5, 8⟩
    (Uhrzeit.um 18 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .veranstaltung } .allgemein ⟨2011, 5, 8⟩ (Uhrzeit.um 10 0) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .veranstaltung, gebietsListe := true, warenImKatalog := false }
    .allgemein ⟨2011, 5, 8⟩ (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel

/-- Beispiele: Samstag, 24. und 31. Dezember 2022, Naturblumen am Krankenhaus und anderswo. -/
example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2022, 12, 24⟩
    (Uhrzeit.um 15 0) = Wertung.offen := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2022, 12, 24⟩ (Uhrzeit.um 6 0)
    ≠ Wertung.nein := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2022, 12, 31⟩
    (Uhrzeit.um 18 30) = Wertung.offen := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 19 0)
    = Wertung.nein := by decide +kernel

/-- Beispiele zu den Rändern der verbundenen Funktion. -/
example : darfOffenSein { beispielLaden with ort := .baeckerei } .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 4 0)
    = Wertung.nein := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .sportWinter, gebietsListe := true } .allgemein ⟨2017, 1, 8⟩
    (Uhrzeit.um 7 59) = Wertung.nein := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .sportWinter, gebietsListe := true } .allgemein ⟨2016, 11, 6⟩
    (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .veranstaltung, gebietsListe := true } .allgemein ⟨2012, 1, 1⟩
    (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .wallfahrtsort, gebietsListe := true } .allgemein ⟨2009, 5, 2⟩
    (Uhrzeit.um 18 30) = Wertung.offen := by decide +kernel

/-- Beispiel: Die Samstagszeiten gelten nicht am Montag. -/
example : offenhalten { beispielLaden with ort := .campingBadeplatz } montag (Uhrzeit.um 19 0) ≠ Wertung.ja := by
  decide +kernel

example : darfOffenSein { beispielLaden with ort := .veranstaltung, gebietsListe := true } .allgemein ⟨2011, 5, 8⟩
    (Uhrzeit.um 7 59) = Wertung.nein := by decide +kernel

end AustrianLawLean.StmkOeffnV
