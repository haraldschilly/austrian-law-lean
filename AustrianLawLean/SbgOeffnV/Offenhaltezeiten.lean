import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.OeZG.Landesverbund

/-!
# Salzburg: Öffnungszeitenverordnung 2008 (§§ 2 bis 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). Öffnungszeitenverordnung 2008 (Salzburg), LGBl. Nr. 109/2007,
zuletzt geändert durch LGBl. Nr. 42/2023 (RIS-Kopf: 26. 6. 2023), Gesetzesnummer 20000537. Dokumentnummern: § 1 (`LSB40008998`),
§ 2 (`LSB40008999`), § 3 (`LSB40011949`), § 4 (`LSB40013703`), § 5 (`LSB40009002`), § 6 (`LSB40009003`), § 7 (`LSB40024702`),
§ 8 (`LSB40027245`), § 9 (`LSB40015998`), § 14 (`LSB40027246`) (In- und Außerkrafttreten). Die Verordnung stützt sich auf
§§ 4a und 5 Abs 2 und 3 des Öffnungszeitengesetzes 2003 (ÖZG).

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2008 (§ 14 Abs 1). Für frühere Stichtage sagt das Modell nichts (`offen`).
§ 3 Abs 1 bis 4 gelten seit diesem Tag (Fassung `LSB40009000` bis 3. November 2010, mit zwölf Werktagen und
23.00 Uhr); § 3 Abs 5 (Events) kam mit LGBl. Nr. 77/2010 und gilt seit 4. November 2010 (§ 14 Abs 3). § 4 Abs 1 seit
1. Juni 2012 (§ 14 Abs 5); davor ist nicht gelesen. §§ 7 Abs 1, 8 Abs 1 und 9 seit 22. Februar 2014 (§ 14 Abs 6);
davor ist nicht gelesen. § 7 Abs 3 und § 8 Abs 3 (Ortslisten) wurden mehrfach geändert, zuletzt mit LGBl. Nr.
42/2023; die Listen sind Eingaben. § 7 Abs 4 (LGBl. Nr. 8/2021, Fassung `LSB40024700`) galt vom 30. Jänner bis zum
30. April 2021 (§ 14 Abs 10).

## Zitate

* **§ 2 Abs 1 Sbg:** „Verkaufsstellen (§ 1) dürfen, soweit im Folgenden nicht anderes bestimmt ist, offen gehalten werden:
  1. an Montagen bis Freitagen von 6:00 bis 21:00 Uhr, 2. an Samstagen von 6:00 bis 18:00 Uhr.“
* **§ 2 Abs 2 Sbg:** „Bäckereibetriebe dürfen ab 5:30 Uhr offen gehalten werden.“
* **§ 2 Abs 3 Sbg** (Auszug): „Folgende Verkaufsstellen dürfen an Samstagen, die Werktage sind, bis 20:00 Uhr offen
  gehalten werden: 1. Verkaufsstellen für Süßwaren, Naturblumen, Obst […] im Gelände oder beim Eingang von Krankenanstalten;
  2. […] auf Camping- und Badeplätzen in der Zeit, während der diese Einrichtungen besucht werden; 3. […] im Gelände von
  pratermäßigen Veranstaltungen in der Zeit, während der solche Veranstaltungen besucht werden.“
* **§ 3 Abs 1 Sbg** (Auszug): „Aus Anlass von Orts(teil)- oder Straßenfesten […] in historischen Orts- oder Stadtkernen …
  dürfen die im Gebiet der Veranstaltung gelegenen Verkaufsstellen an höchstens 12 Werktagen im Kalenderjahr, ausgenommen
  Samstage, und innerhalb einer Kalenderwoche an höchstens zwei aufeinander folgenden Werktagen bis 23:00 Uhr offen
  gehalten werden.“
* **§ 3 Abs 3 Sbg** (Auszug): In der Stadt Salzburg gelten die Zeiten des Abs 1 nur aus Anlass von Festen in den
  Schutzzonen I und II oder an sechs genannten Straßenzügen, ‚von der Stadt Salzburg, vom Tourismusverband Salzburger
  Altstadt oder einer Vereinigung von Gewerbetreibenden‘ durchgeführt.
* **§ 3 Abs 5 Sbg:** „In anderen als den im Abs 2 und 3 angeführten Gebieten dürfen aus Anlass von Veranstaltungen,
  die ein erhebliches Besucherinteresse erwarten lassen („Events“), die im Gebiet der Veranstaltung gelegenen
  Verkaufsstellen an einem Veranstaltungstag und höchstens an zwei Werktagen im Kalenderjahr, ausgenommen Samstage,
  bis 23:00 Uhr offen gehalten werden.“
* **§ 4 Abs 1 Z 1 und 1a Sbg** (Auszug): Verkaufsstellen in Bahnhöfen, Autobusbahnhöfen, auf Flughäfen und an
  Schiffslandeplätzen für bestimmte Waren ‚nach Maßgabe der Verkehrszeiten‘, wenn die Fläche ‚80 m²‘ nicht
  übersteigt (ausgenommen am 1. August 2003 schon größere) und sie nur durch die Verkehrseinrichtung zugänglich sind;
  im Salzburger Hauptbahnhof ‚an Werktagen bis 23:00 Uhr sowie an Sonn- und Feiertagen von 8:00 bis 23:00 Uhr‘ bis
  385 m², außerhalb dieser Zeiten nach den Verkehrszeiten bis 80 m².
* **§ 4 Abs 1 Z 2 und 3 Sbg:** Theater, Museen, Kinos und dergleichen ‚während der für die Bedienung der Besucher
  erforderlichen Zeit‘; Zollfreiläden ‚nach Maßgabe der Verkehrszeiten‘.
* **§ 7 Abs 4 Sbg** (Fassung 30. Jänner bis 30. April 2021, Auszug): ‚Für die Dauer eines Verbots des Betretens von
  Beherbergungsbetrieben‘ gilt Abs 1 nicht für Verkaufsstellen für Lebensmittel, Reiseandenken, Reisebedarf, Hygiene-
  und Trafikartikel in den betroffenen Wintersportorten; die Sportartikel des Abs 1 Z 1 nennt er nicht.
* **§ 4 Abs 1 Z 4 und 5 Sbg:** Verkaufsstellen im Rahmen von Publikumsmessen an Samstagen während der Sommerzeit bis 19:00
  Uhr; Antiquitätenmessen an Samstagen bis 22:00 Uhr.
* **§ 5 Abs 1 Sbg:** „Fällt der 24. Dezember auf einen Werktag, dürfen offen gehalten werden: 1. Verkaufsstellen, soweit sie
  nicht unter Z 2 oder 3 fallen, von 6:00 bis 14:00 Uhr, 2. Verkaufsstellen für Süßwaren und Naturblumen von 6:00 bis
  18:00 Uhr, 3. Verkaufsstellen für Christbäume von 6:00 bis 20:00 Uhr.“
* **§ 5 Abs 2 Sbg:** „Fällt der 31. Dezember auf einen Werktag, dürfen offen gehalten werden: 1. Verkaufsstellen, soweit sie
  nicht unter Z 2 oder 3 fallen, von 6:00 bis 17:00 Uhr, 2. Verkaufsstellen für Lebensmittel von 6:00 bis 18:00 Uhr,
  3. Verkaufsstellen für Süßwaren, Naturblumen und Silversterartikel von 6:00 bis 20:00 Uhr.“
* **§ 6 Abs 1 Sbg:** „In der Stadt Salzburg dürfen Verkaufsstellen, 1. die innerhalb des Gebietes der Schutzzonen I und II …
  gelegen sind …, an einem Werktag in der Kalenderwoche, ausgenommen an Samstagen, bis 22:00 Uhr offen gehalten werden.“
* **§ 7 Abs 1 Sbg** (Auszug): „An Sonn- und Feiertagen dürfen während der Wintersaison in den im Abs 3 genannten
  Wintersportorten offen gehalten werden: 1. Verkaufsstellen für Sportartikel oder Sportbekleidung […] in der Zeit zwischen
  8:00 bis 18:00 Uhr; 2. Verkaufsstellen für Lebensmittel, Reiseandenken […] in der Zeit zwischen 8:00 bis 18:00 Uhr bis zu
  vier Stunden.“
* **§ 7 Abs 2 Sbg:** „Die Wintersaison dauert vom 1. Dezember bis (einschließlich) 30. April.“
* **§ 8 Abs 1 und 2 Sbg:** Sommersaisonorte an Sonn- und Feiertagen; Sportartikel 9:00 bis 19:00 Uhr; Lebensmittel,
  Reiseandenken u. a. 9:00 bis 19:00 Uhr bis zu vier Stunden; die Sommersaison dauert vom 15. Juni bis 15. September.
* **§ 9 Abs 1 und 2 Sbg:** In der Stadt Salzburg Innenstadtverkaufsstellen an Sonn- und Feiertagen von 8:00 bis 18:00 Uhr bis
  zu vier Stunden (Abs 1, Lebensmittel u. a.) bzw. ohne Stundenbegrenzung (Abs 2, nur Reiseandenken, Ansichtskarten,
  Kunstgegenstände).

## Lesarten

* **Erweiterung und Grundregel:** § 2 Abs 1 setzt die allgemeinen Zeiten (Montag bis Freitag 6 bis 21 Uhr, Samstag 6
  bis 18 Uhr). Sie stimmen mit dem Bundesrecht überein (§ 4 Abs 1 ÖZG). Die Verordnung allein gibt `ja` oder `offen`;
  ob eine Zeit sonst zulässig ist, sagt das ÖZG (`darfOffenSein`).
* **Werktag und Feiertag:** Ein Feiertag ist kein Werktag (§ 7 Abs 2 ARG, aus dem Datum gerechnet).
* **‚Bis zu vier Stunden‘ (§ 7, § 8, § 9 Abs 1):** Die Dauer des Tages ist eine Eingabe (`dauerMinuten`). Das Modell
  prüft nur, dass sie höchstens 240 Minuten beträgt.
* **Waren:** Die Ausnahmen gelten nur für die genannten Waren (`warenImKatalog`; zu § 7 Abs 1 Z 2 siehe
  Rechtsprechung).
* **Stadt Salzburg bei Festen (§ 3 Abs 3):** Ob neben den Gebieten des Abs 3 auch ein historischer Kern nach Abs 2
  nötig ist, ist offen. Liegt das Gebiet in Abs 3, aber nicht in einem historischen Kern, gibt die verbundene
  Funktion zwischen 21.00 und 23.00 Uhr `offen`.
* **§ 3 Abs 1, zwei Tage in der Woche:** ‚an höchstens zwei aufeinander folgenden Werktagen‘ wird als höchstens zwei
  Tage je Kalenderwoche, die aufeinander folgen, gelesen.
* **§ 4 Abs 1 Z 1a, Werktage:** Die Zeit ‚bis 23:00 Uhr‘ hat keinen Beginn; das Modell nimmt jede Zeit bis 23.00 Uhr.
* **§ 4 am 24. und 31. Dezember:** § 4 Abs 1 wird neben § 5 angewandt (§ 7 ÖZG erlaubt die Verkaufsstellen
  abweichend von den §§ 4 bis 6).
* **Wintersport- und Sommersaisonorte, Innenstadt:** Die Gemeinden der Listen und die Schutzzonen sind Tatsachen der
  Eingabe (`winterListe`, `sommerListe`, `schutzzone`).
* **§ 6 Abs 1 Woche:** Die Kalenderwoche ist Tatsache der Eingabe (`wocheGenutzt`).

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Vwgh, Vfgh, Justiz in Rechtssätzen und Entscheidungstexten, Lvwg; Suchworte
‚Salzburger Öffnungszeitenverordnung‘ und ‚Öffnungszeitenverordnung 2008‘):

* OGH 13. 7. 2010, 4Ob123/10g (`ECLI:AT:OGH0002:2010:0040OB00123.10G.0713.000`, Beschluss, kein Rechtssatz; im
  Wettbewerbsprozess den außerordentlichen Revisionsrekurs zurückgewiesen): »Aus diesem Grund muss § 7 Abs 1 Z 2
  sbg ÖZ-VO 2008 dahin verstanden werden, dass die darin genannten Verkaufsstellen nur die von der Ausnahme
  erfassten Waren verkaufen dürfen«. Umgesetzt in `warenImKatalog`.
* VwGH 18. 12. 2025, Ro 2025/11/0019: Beschluss über die aufschiebende Wirkung (nicht stattgegeben); in der Sache
  nichts entschieden. Im Sachverhalt bestraft das Landesverwaltungsgericht Salzburg eine Sonntagsöffnung nach §§ 3, 5
  ÖZG und § 9 Abs 2 der Verordnung.

## Nicht modelliert

* **§ 1 Abs 4 (Automaten, Gastgewerbe, Konditorgewerbe, Tankstellen, Kasernen, Marktverkehr):** von der Verordnung
  ausgenommen; das Modell setzt eine erfasste Verkaufsstelle voraus.
* **§ 2 Abs 4 (72 Stunden), § 4 Abs 2 bis 4 (Publikumsmesse), §§ 10 und 12:** in `SbgOeffnV.Ergaenzung`; die
  Funktionen dieses Moduls prüfen die Wochengrenze nicht, und `ort` setzt die Messe voraus.
* **§ 11 (Straßenhandel):** folgt den Zeiten der Verkaufsstellen.

## Befunde

* Am Sonntag gibt die Verordnung nur Ausnahmen an bestimmten Orten und Saisonen.
* Die Verordnung allein gibt nie `nein` aus (`sbg_verordnung_nie_nein`); verboten ist eine Zeit erst nach dem ÖZG
  (`darfOffenSein`).
-/

-- Modultabelle: §§ 2 bis 9 Salzburger Öffnungszeitenverordnung 2008 (Zeiten je Ort und Tag) | `sbg_verordnung_nie_nein`

namespace AustrianLawLean.SbgOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verkaufsstellen und Orte, auf die die Verordnung Zeiten knüpft. -/
inductive Ort where
  /-- Sonstige Verkaufsstelle. -/
  | allgemein
  /-- Bäckereibetrieb (§ 2 Abs 2). -/
  | baeckerei
  /-- Süßwaren, Naturblumen oder Obst am Gelände oder Eingang von Krankenanstalten (§ 2 Abs 3 Z 1). -/
  | krankenhausGelaende
  /-- Camping- oder Badeplatz (§ 2 Abs 3 Z 2). -/
  | campingBadeplatz
  /-- Prater- oder ähnliche Veranstaltung (§ 2 Abs 3 Z 3). -/
  | praterVeranstaltung
  /-- Verkaufsstelle für Süßwaren und Naturblumen am 24. und 31. Dezember (§ 5). -/
  | suessNaturFeiertag
  /-- Silvesterartikel am 31. Dezember (§ 5 Abs 2 Z 3). -/
  | silvesterartikel
  /-- Christbäume am 24. Dezember (§ 5 Abs 1 Z 3). -/
  | christbaum
  /-- Lebensmittel am 31. Dezember (§ 5 Abs 2 Z 2). -/
  | lebensmittel
  /-- Publikumsmesse am Samstag in der Sommerzeit (§ 4 Abs 1 Z 4). -/
  | publikumsmesse
  /-- Antiquitätenmesse am Samstag (§ 4 Abs 1 Z 5). -/
  | antiquitaetenmesse
  /-- Sportartikel im Wintersportort (§ 7 Abs 1 Z 1). -/
  | wintersportSport
  /-- Lebensmittel und Reiseandenken im Wintersportort (§ 7 Abs 1 Z 2). -/
  | wintersportLebensmittel
  /-- Sportartikel im Sommersaisonort (§ 8 Abs 1 Z 1). -/
  | sommersaisonSport
  /-- Lebensmittel und Reiseandenken im Sommersaisonort (§ 8 Abs 1 Z 2). -/
  | sommersaisonLebensmittel
  /-- Innenstadt der Stadt Salzburg, Lebensmittel u. a. (§ 9 Abs 1). -/
  | innenstadtLebensmittel
  /-- Innenstadt der Stadt Salzburg, nur Reiseandenken und Kunst (§ 9 Abs 2). -/
  | innenstadtReiseandenken
  /-- Bahnhof, Autobusbahnhof, Flughafen, Schiffslandeplatz (§ 4 Abs 1 Z 1). -/
  | bahnhof
  /-- Salzburger Hauptbahnhof (§ 4 Abs 1 Z 1a). -/
  | hauptbahnhof
  /-- Theater, Museum, Kino, Konzerthaus, Kongressgebäude, Zirkus, Sporthalle, Sportplatz (§ 4 Abs 1 Z 2). -/
  | theaterMuseum
  /-- Zollfreiladen oder Grenzstation einer Kraftfahrorganisation (§ 4 Abs 1 Z 3). -/
  | zollfrei
  deriving DecidableEq, Repr

/-- Tatsachen zu einer Veranstaltung (§ 3). Keine Eingabe ist voreingestellt. -/
structure Fest where
  /-- Orts(teil)- oder Straßenfest oder Orts(teil)- oder Stadtteilmarketingveranstaltung (Abs 1). -/
  anlass : Bool
  /-- Sie findet in einem historischen Orts- oder Stadtkern statt (Abs 2). -/
  historischerKern : Bool
  /-- Veranstalter nach Abs 1 (Gemeinde, Tourismusverband, Vereinigung mit maßgebender Bedeutung), in der Stadt
      Salzburg nach Abs 3 (Stadt, Tourismusverband Salzburger Altstadt, Vereinigung). -/
  veranstalter : Bool
  /-- Die Verkaufsstelle liegt im Gebiet der Veranstaltung (in der Stadt Salzburg auch nach Abs 3 Satz 2). -/
  imGebiet : Bool
  /-- Die Verkaufsstelle ist in der Stadt Salzburg. -/
  stadtSalzburg : Bool
  /-- In der Stadt Salzburg: in den Schutzzonen I und II oder an einem der genannten Straßenzüge (Abs 3). -/
  stadtGebiet : Bool
  /-- Der wievielte Werktag des Kalenderjahres mit dieser Ausnahme (Abs 1, Abs 4). -/
  tagImJahr : Nat
  /-- Die Zahl der Werktage dieser Kalenderwoche mit dieser Ausnahme, diesen eingerechnet. -/
  tageDieseWoche : Nat
  /-- Die Tage der Woche folgen aufeinander. -/
  aufeinanderfolgend : Bool
  /-- Die Veranstaltung lässt ein erhebliches Besucherinteresse erwarten (Abs 5). -/
  besucherinteresse : Bool
  /-- Nur an diesem einen Veranstaltungstag wird offen gehalten (Abs 5). -/
  einVeranstaltungstag : Bool
  /-- Der wievielte Werktag des Kalenderjahres mit der Ausnahme nach Abs 5. -/
  eventTagImJahr : Nat

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle oder des Ortes. -/
  ort : Ort
  /-- Der Ort steht in der Liste der Wintersportorte (§ 7 Abs 3). -/
  winterListe : Bool
  /-- Der Ort steht in der Liste der Sommersaisonorte (§ 8 Abs 3). -/
  sommerListe : Bool
  /-- Die Verkaufsstelle liegt in den Schutzzonen I oder II der Stadt Salzburg oder an deren Grenze (§ 6 Abs 1). -/
  schutzzone : Bool
  /-- In dieser Kalenderwoche wurde schon nach § 3 offen gehalten oder die Ausnahme des § 6 genutzt. -/
  wocheGenutzt : Bool
  /-- Die Veranstaltung nach § 3. -/
  fest : Fest
  /-- Die Betriebs-, Veranstaltungs-, Verkehrs- oder Bedienungszeit läuft gerade. -/
  zeitlaufend : Bool
  /-- Die Sommerzeit nach dem Zeitzählungsgesetz (Messen am Samstag bis 19.00 Uhr). -/
  sommerzeit : Bool
  /-- Öffnungsdauer des Tages in Minuten (für „bis zu vier Stunden“). -/
  dauerMinuten : Nat
  /-- Die angebotene Ware gehört zu der Warengruppe, die die Vorschrift für den Ort nennt. -/
  warenImKatalog : Bool
  /-- Verkaufsfläche für die genannten Waren in Quadratmetern (§ 4 Abs 1 Z 1, 1a). -/
  flaecheM2 : Nat
  /-- Nur durch die Verkehrseinrichtung zugänglich (§ 4 Abs 1 Z 1 lit b). -/
  nurUeberVerkehr : Bool
  /-- Schon am 1. August 2003 mit einer größeren Fläche (§ 4 Abs 1 Z 1). -/
  bestand2003 : Bool
  /-- Verbot des Betretens von Beherbergungsbetrieben im Wintersportort (§ 7 Abs 4). -/
  betretungsverbot : Bool

/-- Monat und Tag als Zahl `MMTT` (1. Mai ist 501), damit Zeiträume über den Jahreswechsel einfach sind. -/
def mmtt (d : Datum) : Nat := d.monat * 100 + d.tag

/-- Liegt der Tag im Zeitraum von `von` bis `bis` (beide eingeschlossen, MMTT)? -/
def imZeitraum (d : Datum) (von bis : Nat) : Bool :=
  decide (von ≤ mmtt d ∧ mmtt d ≤ bis)

/-- Die Verordnung gilt seit 1. Jänner 2008 (§ 14 Abs 1). -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2008, 1, 1⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn sie gilt, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- § 2 Abs 1 und 2: Montag bis Freitag von 6.00 bis 21.00 Uhr, Samstag von 6.00 bis 18.00 Uhr; Bäckerei ab 5.30 Uhr. -/
def allgemeinWerktag (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  let beginn := if l.ort == .baeckerei then Uhrzeit.um 5 30 else Uhrzeit.um 6 0
  if stichtag.wochentag == 5 then Uhrzeit.zwischen beginn (Uhrzeit.um 18 0) t
  else Uhrzeit.zwischen beginn (Uhrzeit.um 21 0) t

/-- Der 24. und der 31. Dezember: § 5 regelt diese Tage abschließend (Lesart: Spezialregel vor § 2). -/
def sonderTag (stichtag : Datum) : Bool :=
  stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31)

/-- § 5 (24. und 31. Dezember, Werktag): Z 2 und Z 3 (Süßwaren, Naturblumen, Christbäume, am 31. Lebensmittel und
    Silvesterartikel) vor Z 1
    (alle übrigen Verkaufsstellen). -/
def sonderZeit (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  if stichtag.tag == 24 then
    (if l.ort == .suessNaturFeiertag then Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) t
     else if l.ort == .christbaum then Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) t
     else Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 14 0) t)
  else
    (if l.ort == .suessNaturFeiertag || l.ort == .silvesterartikel then
       Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) t
     else if l.ort == .lebensmittel then Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) t
     else Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 17 0) t)

/-- § 3 Abs 1 bis 4 (mit Abs 3 in der Stadt Salzburg): die Voraussetzungen ohne das Gebiet des Abs 2. -/
def festVoraussetzungen (l : Lage) : Bool :=
  let f := l.fest
  f.anlass && f.veranstalter && f.imGebiet && (!f.stadtSalzburg || f.stadtGebiet)
    && decide (1 ≤ f.tagImJahr ∧ f.tagImJahr ≤ (if l.winterListe || l.sommerListe then 18 else 12))
    && (decide (f.tageDieseWoche ≤ 1) || (f.tageDieseWoche == 2 && f.aufeinanderfolgend))

/-- § 3 Abs 5: Events außerhalb der Gebiete der Abs 2 und 3. -/
def eventErlaubt (l : Lage) (stichtag : Datum) : Bool :=
  let f := l.fest
  Datum.le ⟨2010, 11, 4⟩ stichtag && f.anlass && f.imGebiet && f.besucherinteresse && f.einVeranstaltungstag
    && !f.historischerKern && !(f.stadtSalzburg && f.stadtGebiet) && decide (1 ≤ f.eventTagImJahr ∧ f.eventTagImJahr ≤ 2)

/-- § 3: Darf an diesem Werktag (nicht Samstag) wegen der Veranstaltung bis 23.00 Uhr offen sein? -/
def festErlaubt (l : Lage) (stichtag : Datum) : Bool :=
  (festVoraussetzungen l && l.fest.historischerKern) || eventErlaubt l stichtag

/-- § 4 Abs 1 Z 1 bis 3, seit 1. Juni 2012; unabhängig vom Wochentag. -/
def bestimmteStelle (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  Datum.le ⟨2012, 6, 1⟩ stichtag &&
    (match l.ort with
     | .bahnhof => l.warenImKatalog && l.zeitlaufend && l.nurUeberVerkehr && (decide (l.flaecheM2 ≤ 80) || l.bestand2003)
     | .hauptbahnhof =>
         let feierSo := ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6
         let litA := if feierSo then Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 23 0) t
                     else Uhrzeit.zwischen (Uhrzeit.um 0 0) (Uhrzeit.um 23 0) t
         l.warenImKatalog && (if litA then decide (l.flaecheM2 ≤ 385) else l.zeitlaufend && decide (l.flaecheM2 ≤ 80))
     | .theaterMuseum => l.warenImKatalog && l.zeitlaufend
     | .zollfrei => l.zeitlaufend
     | _ => false)

/-- Werktag Montag bis Samstag, nicht am 24. und 31. Dezember: § 2 Abs 1 und 2, § 2 Abs 3 (Samstag bis 20.00 Uhr),
    § 3 Abs 1 (Fest bis 23.00 Uhr, nicht am Samstag), § 4 Abs 1 Z 4 und 5 (Messen am Samstag), § 6 (Schutzzone bis
    22.00 Uhr einmal in der Woche, nicht am Samstag). -/
def allgemeinErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  allgemeinWerktag l stichtag t
    || (stichtag.wochentag == 5 && l.ort == .krankenhausGelaende && l.warenImKatalog && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 0) t)
    || (stichtag.wochentag == 5 && l.ort == .campingBadeplatz && l.warenImKatalog && l.zeitlaufend
          && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 0) t)
    || (stichtag.wochentag == 5 && l.ort == .praterVeranstaltung && l.warenImKatalog && l.zeitlaufend
          && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 0) t)
    || (stichtag.wochentag == 5 && l.ort == .publikumsmesse && l.sommerzeit && Datum.le ⟨2012, 6, 1⟩ stichtag
          && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) t)
    || (stichtag.wochentag == 5 && l.ort == .antiquitaetenmesse && Datum.le ⟨2012, 6, 1⟩ stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 22 0) t)
    || (stichtag.wochentag != 5 && festErlaubt l stichtag
          && Uhrzeit.zwischen (Uhrzeit.um 21 1) (Uhrzeit.um 23 0) t)
    || (stichtag.wochentag != 5 && l.schutzzone && !l.wocheGenutzt
          && Uhrzeit.zwischen (Uhrzeit.um 21 1) (Uhrzeit.um 22 0) t)

/-- Werktag (Montag bis Samstag, kein Feiertag): je nach Tag die Regeln von § 5 oder die allgemeinen Regeln. -/
def werktagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && !(ARG.Feiertage.istFeiertag stichtag) && decide (stichtag.wochentag ≤ 5)
    && ((if sonderTag stichtag then sonderZeit l stichtag t else allgemeinErlaubt l stichtag t)
          || bestimmteStelle l stichtag t)

/-- § 7 Abs 1 in der modellierten Fassung: ab 22. Februar 2014 (§ 14 Abs 6). -/
def giltWinter (stichtag : Datum) : Bool :=
  Datum.le ⟨2014, 2, 22⟩ stichtag

/-- § 7 Abs 4 (30. Jänner bis 30. April 2021): während eines Betretungsverbots gilt Abs 1 nicht für Lebensmittel,
    Reiseandenken und die übrigen Waren des Abs 1 Z 2. -/
def absVier (l : Lage) (stichtag : Datum) : Bool :=
  l.betretungsverbot && Datum.le ⟨2021, 1, 30⟩ stichtag && Datum.le stichtag ⟨2021, 4, 30⟩

/-- Sonn- und Feiertag: § 7 (Wintersport), § 8 (Sommersaison), § 9 (Innenstadt). Die Begrenzung „bis zu vier Stunden“
    prüft die Eingabe `dauerMinuten`. -/
def sonnFeiertagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && (ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6) &&
    (bestimmteStelle l stichtag t || match l.ort with
     | .wintersportSport =>
         giltWinter stichtag && l.winterListe && l.warenImKatalog
           && (imZeitraum stichtag 1201 1231 || imZeitraum stichtag 101 430)
           && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .wintersportLebensmittel =>
         giltWinter stichtag && l.winterListe && l.warenImKatalog && !(absVier l stichtag)
           && (imZeitraum stichtag 1201 1231 || imZeitraum stichtag 101 430)
           && l.dauerMinuten ≤ 240 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sommersaisonSport =>
         Datum.le ⟨2014, 2, 22⟩ stichtag && l.sommerListe && l.warenImKatalog && imZeitraum stichtag 615 915
           && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) t
     | .sommersaisonLebensmittel =>
         Datum.le ⟨2014, 2, 22⟩ stichtag && l.sommerListe && l.warenImKatalog && imZeitraum stichtag 615 915
           && l.dauerMinuten ≤ 240
           && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) t
     | .innenstadtLebensmittel =>
         Datum.le ⟨2014, 2, 22⟩ stichtag && l.schutzzone && l.warenImKatalog && l.dauerMinuten ≤ 240 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .innenstadtReiseandenken => Datum.le ⟨2014, 2, 22⟩ stichtag && l.schutzzone && l.warenImKatalog && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | _ => false)

/-- Offenhalten nach dieser Verordnung: `ja`, wenn eine Regel der Verordnung die Zeit erlaubt, sonst `offen`. -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6 then ausgabe (sonnFeiertagErlaubt l stichtag t)
  else ausgabe (werktagErlaubt l stichtag t)

/-! ## Verordnung und Bundesrecht -/

/-- Zeiten, die eine andere Lesart oder ein nicht gelesener früherer Stand erlauben kann. -/
def vielleichtErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  let feierSo := ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6
  let para4Ort := l.ort == .bahnhof || l.ort == .hauptbahnhof || l.ort == .theaterMuseum || l.ort == .zollfrei
    || l.ort == .publikumsmesse || l.ort == .antiquitaetenmesse
  let saisonOrt := l.ort == .wintersportSport || l.ort == .wintersportLebensmittel || l.ort == .sommersaisonSport
    || l.ort == .sommersaisonLebensmittel || l.ort == .innenstadtLebensmittel || l.ort == .innenstadtReiseandenken
  !(gilt stichtag)
    || (para4Ort && !(Datum.le ⟨2012, 6, 1⟩ stichtag))
    || (feierSo && saisonOrt && !(Datum.le ⟨2014, 2, 22⟩ stichtag) && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 19 0) t)
    || (!feierSo && stichtag.wochentag != 5 && !(sonderTag stichtag) && l.fest.stadtSalzburg && !l.fest.historischerKern
          && festVoraussetzungen l && Uhrzeit.zwischen (Uhrzeit.um 21 1) (Uhrzeit.um 23 0) t)

/-- Darf zu dieser Zeit offen sein? Verbindet die Verordnung mit dem ÖZG (`OeZG.Landesverbund`); `ware` ist die Ware
    im Sinn des ÖZG (§ 6). -/
def darfOffenSein (l : Lage) (ware : OeZG.Offenhaltezeiten.Ware) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  OeZG.Landesverbund.verbinde (offenhalten l stichtag t) (vielleichtErlaubt l stichtag t)
    (OeZG.Landesverbund.bundesAntwort ware stichtag t)

/-! ## Beispiele und Sätze -/

/-- Keine Veranstaltung. -/
def keinFest : Fest :=
  { anlass := false, historischerKern := false, veranstalter := false, imGebiet := false, stadtSalzburg := false,
    stadtGebiet := false, tagImJahr := 0, tageDieseWoche := 0, aufeinanderfolgend := false, besucherinteresse := false,
    einVeranstaltungstag := false, eventTagImJahr := 0 }

/-- Ein Ortsfest in einem historischen Kern außerhalb der Stadt Salzburg, erster Tag. -/
def beispielFest : Fest :=
  { keinFest with anlass := true, historischerKern := true, veranstalter := true, imGebiet := true, tagImJahr := 1,
                  tageDieseWoche := 1 }

/-- Ein allgemeiner Laden in der Stadt außerhalb der Schutzzonen. -/
def beispielLaden : Lage :=
  { ort := .allgemein, winterListe := false, sommerListe := false, schutzzone := false, wocheGenutzt := false,
    fest := keinFest, zeitlaufend := false, sommerzeit := false, dauerMinuten := 0, warenImKatalog := true,
    flaecheM2 := 0, nurUeberVerkehr := false, bestand2003 := false, betretungsverbot := false }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 19. Dezember 2026. -/
def samstag : Datum := ⟨2026, 12, 19⟩

/-- Sonntag, 20. Dezember 2026. -/
def sonntag : Datum := ⟨2026, 12, 20⟩

/-- Samstag, 20. Juni 2026. -/
def samstagSommer : Datum := ⟨2026, 6, 20⟩

/-- **Satz (Allgemeine Zeit):** Montag bis 21.00 Uhr erlaubt, 21.01 Uhr nicht (ohne Ausnahme). -/
example : offenhalten beispielLaden montag (Uhrzeit.um 21 0) = Wertung.ja := by decide +kernel

example : offenhalten beispielLaden montag (Uhrzeit.um 21 1) = Wertung.offen := by decide +kernel

/-- **Beispiel (Samstag):** 18.00 Uhr erlaubt, 18.01 Uhr nicht. -/
example : offenhalten beispielLaden samstag (Uhrzeit.um 18 0) = Wertung.ja := by decide +kernel

example : offenhalten beispielLaden samstag (Uhrzeit.um 18 1) = Wertung.offen := by decide +kernel

/-- **Beispiel (Bäckerei):** Ab 5.30 Uhr am Werktag. -/
example : offenhalten { beispielLaden with ort := .baeckerei } montag (Uhrzeit.um 5 30) = Wertung.ja := by decide +kernel

/-- **Beispiel (Schutzzone, einmal in der Woche):** Montag 21.30 Uhr erlaubt, wenn die Woche frei ist. -/
example : offenhalten { beispielLaden with schutzzone := true } montag (Uhrzeit.um 21 30) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with schutzzone := true, wocheGenutzt := true } montag (Uhrzeit.um 21 30)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Wintersport, vier Stunden):** Sonntag im Dezember bis 18.00 Uhr erlaubt, bei mehr als vier Stunden
    Öffnung nicht. -/
example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, dauerMinuten := 240 } sonntag (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, dauerMinuten := 241 } sonntag (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Ende der Wintersaison):** Am Sonntag, dem 26. April, ist die Saison noch offen (§ 7 Abs 2); am Sonntag, dem 3. Mai, gilt die Regel nicht mehr. -/
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true }
    ⟨2026, 4, 26⟩ (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true }
    ⟨2026, 5, 3⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

/-- **Beispiele (Winter 2021, § 7 Abs 4):** Am Sonntag, dem 7. Februar 2021, bleiben Sportartikel erlaubt; Lebensmittel
    während eines Betretungsverbots nicht. -/
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true, betretungsverbot := true }
    ⟨2021, 2, 7⟩ (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, betretungsverbot := true }
    ⟨2021, 2, 7⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2021, 2, 7⟩
    (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true }
    ⟨2022, 2, 6⟩ (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

/-- **Beispiel (24. Dezember, § 5):** Ein Werktag: Allgemeine Läden bis 14.00 Uhr, danach nichts (nicht 21.00 Uhr). -/
example : offenhalten beispielLaden ⟨2026, 12, 24⟩ (Uhrzeit.um 14 0) = Wertung.ja := by decide +kernel

example : offenhalten beispielLaden ⟨2026, 12, 24⟩ (Uhrzeit.um 19 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Sommersaison):** Am Sonntag im Juli 9.00 bis 19.00 Uhr in einem Ort der Liste. -/
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true }
    ⟨2026, 7, 5⟩ (Uhrzeit.um 9 0) = Wertung.ja := by decide +kernel

/-- **Beispiel (Innenstadt, Stichtag):** Sonntag 8.00 Uhr erlaubt; 2010 nicht (§ 14 Abs 6 datiert § 9 auf 22. 2. 2014). -/
example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } sonntag (Uhrzeit.um 8 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } ⟨2010, 6, 6⟩ (Uhrzeit.um 10 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Innenstadt):** Sonntag 18.00 Uhr erlaubt, 18.01 Uhr `offen`. -/
example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } sonntag (Uhrzeit.um 18 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } sonntag (Uhrzeit.um 18 1)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Ortslisten):** Die Sommerliste hilft im Winter nicht. -/
example : offenhalten { beispielLaden with ort := .wintersportSport, sommerListe := true } sonntag (Uhrzeit.um 10 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Sommersaison, Ende):** 15. September 2024 (Sonntag) erlaubt, 22. September nicht. -/
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2024, 9, 15⟩
    (Uhrzeit.um 9 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2024, 9, 22⟩
    (Uhrzeit.um 9 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (31. Dezember 2026):** allgemein bis 17.00, Lebensmittel bis 18.00, Silvesterartikel bis 20.00 Uhr. -/
example : offenhalten beispielLaden ⟨2026, 12, 31⟩ (Uhrzeit.um 17 0) = Wertung.ja := by decide +kernel

example : offenhalten beispielLaden ⟨2026, 12, 31⟩ (Uhrzeit.um 17 1) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .lebensmittel } ⟨2026, 12, 31⟩ (Uhrzeit.um 18 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .silvesterartikel } ⟨2026, 12, 31⟩ (Uhrzeit.um 20 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .christbaum } ⟨2026, 12, 24⟩ (Uhrzeit.um 20 0) = Wertung.ja := by
  decide +kernel

/-- **Beispiel (Krankenhaus, Messen, Veranstaltung):** -/
example : offenhalten { beispielLaden with ort := .krankenhausGelaende } samstag (Uhrzeit.um 20 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .antiquitaetenmesse } samstag (Uhrzeit.um 22 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .publikumsmesse, sommerzeit := true } samstagSommer
    (Uhrzeit.um 19 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with fest := beispielFest } ⟨2013, 6, 3⟩ (Uhrzeit.um 23 0)
    = Wertung.ja := by decide +kernel

/-- **Beispiel (Sonntag, allgemeiner Laden):** Die Verordnung erlaubt nichts; `offen`. -/
example : offenhalten beispielLaden sonntag (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

/-- `ausgabe` gibt nur `ja` oder `offen` (ausgewiesen). -/
theorem sbg_ausgabe_ne_nein (b : Bool) : ausgabe b ≠ Wertung.nein := by cases b <;> decide

/-- **Satz (Schweigen ist nicht nein):** Beim Offenhalten gibt das Modell nie `nein` aus. -/
theorem sbg_verordnung_nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten
  repeat' split
  all_goals first | exact sbg_ausgabe_ne_nein _ | decide

/-- **Beispiele (§ 3, jede Voraussetzung):** -/
example : offenhalten { beispielLaden with fest := { beispielFest with anlass := false } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with historischerKern := false } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with veranstalter := false } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with imGebiet := false } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with tagImJahr := 12 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with tagImJahr := 13 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with winterListe := true, fest := { beispielFest with tagImJahr := 18 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with winterListe := true, fest := { beispielFest with tagImJahr := 19 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with tageDieseWoche := 2, aufeinanderfolgend := true } } ⟨2026, 6, 2⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with tageDieseWoche := 2 } } ⟨2026, 6, 3⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with tageDieseWoche := 3, aufeinanderfolgend := true } } ⟨2026, 6, 3⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with stadtSalzburg := true } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with stadtSalzburg := true, stadtGebiet := true } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

/-- **Beispiele (§ 3 Abs 5, Events ab 4. November 2010):** -/
example : offenhalten { beispielLaden with fest := { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 2 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 3 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1 } } ⟨2010, 11, 4⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with fest := { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1 } } ⟨2010, 11, 3⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (§ 3 am Samstag nicht):** -/
example : offenhalten { beispielLaden with fest := beispielFest } ⟨2026, 6, 6⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Waren):** -/
example : offenhalten { beispielLaden with ort := .campingBadeplatz, zeitlaufend := true, warenImKatalog := false } ⟨2026, 6, 20⟩
    (Uhrzeit.um 19 0) = Wertung.offen := by decide +kernel

/-- **Beispiele (§ 4 Abs 1 Z 1 und 1a):** -/
example : offenhalten { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 23 30) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 81 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 23 30) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 81, bestand2003 := true } ⟨2026, 6, 7⟩
    (Uhrzeit.um 23 30) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 385 } ⟨2026, 6, 8⟩
    (Uhrzeit.um 23 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 385 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 8 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 385 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 7 59) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 386 } ⟨2026, 6, 8⟩
    (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (§ 4 Abs 1 Z 2 und 3):** -/
example : offenhalten { beispielLaden with ort := .theaterMuseum, zeitlaufend := true } ⟨2026, 6, 7⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .zollfrei, zeitlaufend := true } ⟨2026, 6, 7⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel

/-- **Beispiele (Saisongrenzen § 8):** -/
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2025, 6, 15⟩
    (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2026, 6, 14⟩
    (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2024, 9, 15⟩
    (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

/-- **Beispiele (Saisongrenzen § 7):** -/
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2025, 11, 30⟩
    (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2024, 12, 1⟩
    (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

/-- **Beispiele (verbunden):** Montag 22.00 Uhr nein; Sonntag allgemeiner Laden nein; 25. Dezember (Feiertag) nein;
    Heiligabend 14.00 Uhr ja. -/
example : darfOffenSein beispielLaden .allgemein montag (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein sonntag (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 25⟩ (Uhrzeit.um 10 0) = Wertung.nein := by
  decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 14 0) = Wertung.ja := by decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 14 1) = Wertung.nein := by
  decide +kernel

/-- **Beispiele (offen):** Stadt Salzburg im Gebiet des Abs 3 ohne historischen Kern; Innenstadt vor 2014. -/
example : darfOffenSein { beispielLaden with fest := { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false }
    } .allgemein ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.offen := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } .allgemein
    ⟨2010, 6, 6⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

/-! ## Grenztabellen

Je Zeitfenster aus dem Wortlaut: erste und letzte Minute erlaubt, die Minute davor und danach nicht. Je Saison der
erste und letzte Tag und der Tag daneben; je Voraussetzung ein Fall, in dem sie fehlt. -/

/-- Grenzprobe eines Zeitfensters: `von` und `bis` sind erlaubt, `davor` und `danach` nicht. -/
def musterFensterFestgestellt (l : Lage) (d : Datum) (davor von bis danach : Uhrzeit) : Bool :=
  offenhalten l d von == Wertung.ja && offenhalten l d bis == Wertung.ja && offenhalten l d davor != Wertung.ja
    && offenhalten l d danach != Wertung.ja

example : musterFensterFestgestellt beispielLaden ⟨2026, 6, 1⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 21 0) (Uhrzeit.um
    21 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .baeckerei } ⟨2026, 6, 1⟩ (Uhrzeit.um 5 29) (Uhrzeit.um 5 30)
    (Uhrzeit.um 21 0) (Uhrzeit.um 21 1) = true := by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2026, 6, 20⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) (Uhrzeit.um
    18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .baeckerei } ⟨2026, 6, 20⟩ (Uhrzeit.um 5 29) (Uhrzeit.um 5 30)
    (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten beispielLaden ⟨2007, 12, 31⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .allgemein } ⟨2026, 12, 24⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 14 0) (Uhrzeit.um 14 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .suessNaturFeiertag } ⟨2026, 12, 24⟩ (Uhrzeit.um 5 59)
    (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .christbaum } ⟨2026, 12, 24⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .allgemein } ⟨2026, 12, 31⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .suessNaturFeiertag } ⟨2026, 12, 31⟩ (Uhrzeit.um 5 59)
    (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .silvesterartikel } ⟨2026, 12, 31⟩ (Uhrzeit.um 5 59) (Uhrzeit.um
    6 0) (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .lebensmittel } ⟨2026, 12, 31⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .krankenhausGelaende } ⟨2026, 6, 20⟩ (Uhrzeit.um 18 1) =
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .krankenhausGelaende } ⟨2026, 6, 20⟩ (Uhrzeit.um 20 0) =
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .krankenhausGelaende } ⟨2026, 6, 20⟩ (Uhrzeit.um 20 1) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .krankenhausGelaende, warenImKatalog := false } ⟨2026, 6, 20⟩
    (Uhrzeit.um 19 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz, zeitlaufend := true } ⟨2026, 6, 20⟩ (Uhrzeit.um
    18 1) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz, zeitlaufend := true } ⟨2026, 6, 20⟩ (Uhrzeit.um
    20 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz, zeitlaufend := true } ⟨2026, 6, 20⟩ (Uhrzeit.um
    20 1) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2026, 6, 20⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingBadeplatz, zeitlaufend := true, warenImKatalog := false }
    ⟨2026, 6, 20⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .praterVeranstaltung, zeitlaufend := true } ⟨2026, 6, 20⟩
    (Uhrzeit.um 18 1) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .praterVeranstaltung, zeitlaufend := true } ⟨2026, 6, 20⟩
    (Uhrzeit.um 20 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .praterVeranstaltung, zeitlaufend := true } ⟨2026, 6, 20⟩
    (Uhrzeit.um 20 1) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .praterVeranstaltung } ⟨2026, 6, 20⟩ (Uhrzeit.um 19 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .praterVeranstaltung, zeitlaufend := true, warenImKatalog := false } ⟨2026, 6, 20⟩
    (Uhrzeit.um 19 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .publikumsmesse, sommerzeit := true } ⟨2012, 6, 2⟩ (Uhrzeit.um 18
    1) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .publikumsmesse, sommerzeit := true } ⟨2012, 6, 2⟩ (Uhrzeit.um 19
    0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .publikumsmesse, sommerzeit := true } ⟨2012, 6, 2⟩ (Uhrzeit.um 19
    1) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .publikumsmesse, sommerzeit := true } ⟨2012, 5, 26⟩ (Uhrzeit.um 18
    30) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .publikumsmesse } ⟨2026, 6, 20⟩ (Uhrzeit.um 18 30) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .antiquitaetenmesse } ⟨2012, 6, 2⟩ (Uhrzeit.um 18 1) = Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .antiquitaetenmesse } ⟨2012, 6, 2⟩ (Uhrzeit.um 22 0) = Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .antiquitaetenmesse } ⟨2012, 6, 2⟩ (Uhrzeit.um 22 1) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .antiquitaetenmesse } ⟨2012, 5, 26⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with schutzzone := true } ⟨2026, 6, 1⟩ (Uhrzeit.um 21 1) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with schutzzone := true } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with schutzzone := true } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 1) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with schutzzone := true, wocheGenutzt := true } ⟨2026, 6, 1⟩ (Uhrzeit.um 21
    30) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with schutzzone := true } ⟨2026, 6, 20⟩ (Uhrzeit.um 21 30) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with fest := beispielFest } ⟨2026, 6, 1⟩ (Uhrzeit.um 21 1) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with fest := beispielFest } ⟨2026, 6, 1⟩ (Uhrzeit.um 23 0) = Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with fest := beispielFest } ⟨2026, 6, 1⟩ (Uhrzeit.um 23 1) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with fest := beispielFest } ⟨2026, 6, 20⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with sommerListe := true, fest := { beispielFest with tagImJahr := 18 } }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with tageDieseWoche := 2, aufeinanderfolgend := true } } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) =
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with tageDieseWoche := 0 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with stadtSalzburg := true, stadtGebiet := true }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with tagImJahr := 0 } } ⟨2026, 6, 1⟩ (Uhrzeit.um
    22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with sommerListe := true, fest := { beispielFest with tagImJahr := 19 } }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with winterListe := true, fest := { beispielFest with tagImJahr := 19 } }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with tageDieseWoche := 2 } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with tageDieseWoche := 3, aufeinanderfolgend := true } } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with stadtSalzburg := true } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with anlass := false } } ⟨2026, 6, 1⟩ (Uhrzeit.um
    22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with veranstalter := false } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest := { beispielFest with imGebiet := false } } ⟨2026, 6, 1⟩
    (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1 }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 2 }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1, stadtSalzburg := true }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1, stadtGebiet := true }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1, tagImJahr := 0 }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1 }
    } ⟨2010, 11, 4⟩ (Uhrzeit.um 22 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1 }
    } ⟨2010, 11, 3⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 0 }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 3 }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1, anlass := false }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1, imGebiet := false }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := false, einVeranstaltungstag := true, eventTagImJahr := 1 }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := false, eventTagImJahr := 1 }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with fest :=
    { beispielFest with historischerKern := false, besucherinteresse := true, einVeranstaltungstag := true, eventTagImJahr := 1, stadtSalzburg := true, stadtGebiet := true }
    } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80 }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 0 0) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80 }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 23 59) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80 }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 0 0) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80 }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 23 59) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 81, bestand2003 := true }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 0 0) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 81, bestand2003 := true }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 23 59) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 81, bestand2003 := true }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 0 0) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 81, bestand2003 := true }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 23 59) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .bahnhof, nurUeberVerkehr := true, flaecheM2 := 80 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .bahnhof, zeitlaufend := true, flaecheM2 := 80 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 81 }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80, warenImKatalog := false }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80 }
    ⟨2012, 6, 1⟩ (Uhrzeit.um 22 30) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .bahnhof, zeitlaufend := true, nurUeberVerkehr := true, flaecheM2 := 80 }
    ⟨2012, 5, 31⟩ (Uhrzeit.um 22 30) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 385 } ⟨2026, 6, 1⟩ (Uhrzeit.um 0 0) =
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 385 } ⟨2026, 6, 1⟩ (Uhrzeit.um 23 0) =
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 385 } ⟨2026, 6, 1⟩ (Uhrzeit.um 23 1) ≠
    Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 385 } ⟨2026, 6, 7⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 23 0) (Uhrzeit.um 23 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 386 } ⟨2026, 6, 1⟩ (Uhrzeit.um 22 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, zeitlaufend := true, flaecheM2 := 80 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 7 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, zeitlaufend := true, flaecheM2 := 80 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 23 30) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, zeitlaufend := true, flaecheM2 := 81 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 7 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, zeitlaufend := true, flaecheM2 := 81 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 23 30) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 80 } ⟨2026, 6, 7⟩ (Uhrzeit.um 7 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .hauptbahnhof, flaecheM2 := 80, warenImKatalog := false }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .theaterMuseum, zeitlaufend := true } ⟨2026, 6, 1⟩ (Uhrzeit.um 0
    0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .theaterMuseum, zeitlaufend := true } ⟨2026, 6, 1⟩ (Uhrzeit.um 23
    59) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .theaterMuseum, zeitlaufend := true } ⟨2026, 6, 7⟩ (Uhrzeit.um 0
    0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .theaterMuseum, zeitlaufend := true } ⟨2026, 6, 7⟩ (Uhrzeit.um 23
    59) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .zollfrei, zeitlaufend := true, warenImKatalog := false }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 0 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .zollfrei, zeitlaufend := true, warenImKatalog := false }
    ⟨2026, 6, 1⟩ (Uhrzeit.um 23 59) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .zollfrei, zeitlaufend := true, warenImKatalog := false }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 0 0) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .zollfrei, zeitlaufend := true, warenImKatalog := false }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 23 59) = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .theaterMuseum } ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .theaterMuseum, zeitlaufend := true, warenImKatalog := false }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .zollfrei } ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2024, 12, 1⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2023, 12, 31⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2026, 1, 1⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2023, 4, 30⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2014, 2, 23⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2025, 11, 30⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2026, 5, 1⟩ (Uhrzeit.um
    10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true } ⟨2014, 2, 16⟩ (Uhrzeit.um
    10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportSport } ⟨2024, 12, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true, warenImKatalog := false }
    ⟨2024, 12, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2024, 12, 1⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2023, 12, 31⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2026, 1, 1⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2023, 4, 30⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2014, 2, 23⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2025, 11, 30⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2026, 5, 1⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true } ⟨2014, 2, 16⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .wintersportLebensmittel } ⟨2024, 12, 1⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, warenImKatalog := false }
    ⟨2024, 12, 1⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt
    { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, dauerMinuten := 240 } ⟨2024, 12, 1⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, dauerMinuten := 241 } ⟨2024, 12, 1⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, betretungsverbot := true }
    ⟨2021, 1, 31⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, betretungsverbot := true }
    ⟨2021, 4, 25⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, betretungsverbot := true }
    ⟨2021, 1, 24⟩ (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, betretungsverbot := true }
    ⟨2022, 1, 30⟩ (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2025, 6, 15⟩
    (Uhrzeit.um 8 59) (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2024, 9, 15⟩
    (Uhrzeit.um 8 59) (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2026, 6, 14⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2018, 9, 16⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2013, 7, 7⟩ (Uhrzeit.um
    10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonSport } ⟨2025, 6, 15⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true, warenImKatalog := false }
    ⟨2025, 6, 15⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true } ⟨2025, 6, 15⟩
    (Uhrzeit.um 8 59) (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true } ⟨2024, 9, 15⟩
    (Uhrzeit.um 8 59) (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true } ⟨2026, 6, 14⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true } ⟨2018, 9, 16⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true } ⟨2013, 7, 7⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .sommersaisonLebensmittel } ⟨2025, 6, 15⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true, warenImKatalog := false }
    ⟨2025, 6, 15⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt
    { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true, dauerMinuten := 240 } ⟨2025, 6, 15⟩
    (Uhrzeit.um 8 59) (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true, dauerMinuten := 241 } ⟨2025, 6, 15⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .innenstadtLebensmittel, schutzzone := true } ⟨2026, 6, 7⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .innenstadtLebensmittel, schutzzone := true } ⟨2014, 2, 23⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .innenstadtLebensmittel, schutzzone := true } ⟨2014, 2, 16⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .innenstadtLebensmittel } ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .innenstadtLebensmittel, schutzzone := true, warenImKatalog := false } ⟨2026, 6, 7⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt
    { beispielLaden with ort := .innenstadtLebensmittel, schutzzone := true, dauerMinuten := 240 } ⟨2026, 6, 7⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .innenstadtLebensmittel, schutzzone := true, dauerMinuten := 241 }
    ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } ⟨2026, 6, 7⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } ⟨2014, 2, 23⟩
    (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } ⟨2014, 2, 16⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken } ⟨2026, 6, 7⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten
    { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true, warenImKatalog := false } ⟨2026, 6, 7⟩
    (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .bahnhof, warenImKatalog := false } .allgemein ⟨2012, 5, 31⟩
    (Uhrzeit.um 22 30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .bahnhof, warenImKatalog := false } .allgemein ⟨2012, 6, 1⟩
    (Uhrzeit.um 22 30) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .hauptbahnhof, warenImKatalog := false } .allgemein
    ⟨2012, 5, 31⟩ (Uhrzeit.um 22 30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .hauptbahnhof, warenImKatalog := false } .allgemein ⟨2012, 6, 1⟩
    (Uhrzeit.um 22 30) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .theaterMuseum, warenImKatalog := false } .allgemein
    ⟨2012, 5, 31⟩ (Uhrzeit.um 22 30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .theaterMuseum, warenImKatalog := false } .allgemein
    ⟨2012, 6, 1⟩ (Uhrzeit.um 22 30) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .zollfrei, warenImKatalog := false } .allgemein ⟨2012, 5, 31⟩
    (Uhrzeit.um 22 30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .zollfrei, warenImKatalog := false } .allgemein ⟨2012, 6, 1⟩
    (Uhrzeit.um 22 30) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .publikumsmesse, warenImKatalog := false } .allgemein
    ⟨2012, 5, 31⟩ (Uhrzeit.um 22 30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .publikumsmesse, warenImKatalog := false } .allgemein
    ⟨2012, 6, 1⟩ (Uhrzeit.um 22 30) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .antiquitaetenmesse, warenImKatalog := false } .allgemein
    ⟨2012, 5, 31⟩ (Uhrzeit.um 22 30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .antiquitaetenmesse, warenImKatalog := false } .allgemein
    ⟨2012, 6, 1⟩ (Uhrzeit.um 22 30) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 8 0) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 19 0) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 7 59) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 19 1) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportSport } .allgemein ⟨2014, 2, 23⟩ (Uhrzeit.um 10 0) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    8 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    7 59) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .wintersportLebensmittel } .allgemein ⟨2014, 2, 23⟩ (Uhrzeit.um
    10 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 8 0) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 7 59)
    = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonSport } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 19 1)
    = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonSport } .allgemein ⟨2014, 2, 23⟩ (Uhrzeit.um 10 0)
    = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    8 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    7 59) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .sommersaisonLebensmittel } .allgemein ⟨2014, 2, 23⟩ (Uhrzeit.um
    10 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 8
    0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 7
    59) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtLebensmittel } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtLebensmittel } .allgemein ⟨2014, 2, 23⟩ (Uhrzeit.um
    10 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtReiseandenken } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    8 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtReiseandenken } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtReiseandenken } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    7 59) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtReiseandenken } .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um
    19 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .innenstadtReiseandenken } .allgemein ⟨2014, 2, 23⟩ (Uhrzeit.um
    10 0) = Wertung.nein := by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2014, 2, 16⟩ (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with fest :=
    { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false } } .allgemein
    ⟨2026, 6, 1⟩ (Uhrzeit.um 21 1) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with fest :=
    { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false } } .allgemein
    ⟨2026, 6, 1⟩ (Uhrzeit.um 23 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with fest :=
    { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false } } .allgemein
    ⟨2026, 6, 1⟩ (Uhrzeit.um 23 1) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with fest :=
    { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false } } .allgemein
    ⟨2026, 12, 24⟩ (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with fest :=
    { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false } } .allgemein
    ⟨2026, 12, 31⟩ (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with fest :=
    { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false } } .allgemein
    ⟨2026, 6, 20⟩ (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with fest :=
    { beispielFest with stadtSalzburg := true, stadtGebiet := true, historischerKern := false } } .allgemein
    ⟨2026, 6, 7⟩ (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel

/-- Beispiele: Die Sommersaisonzeiten gelten schon im Sommer 2014 (Sonntag, 15. Juni). -/
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2014, 6, 15⟩
    (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .sommersaisonLebensmittel, sommerListe := true } ⟨2014, 6, 15⟩
    (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

end AustrianLawLean.SbgOeffnV
