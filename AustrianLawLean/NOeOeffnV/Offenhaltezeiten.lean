import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.OeZG.Landesverbund

/-!
# Niederösterreich: NÖ Öffnungszeitenverordnung 2003 (§§ 1 bis 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). NÖ Öffnungszeitenverordnung 2003, LGBl. 7010/1-2,
zuletzt geändert durch LGBl. Nr. 56/2026 (Verordnung vom 24. November 2026, RIS-Kundmachung 26. 11. 2026),
Gesetzesnummer 20000919. Dokumentnummern: § 1 (`LNO40009149`), § 2 (`LNO40009150`), § 3 (`LNO40070488`),
§ 4 (`LNO40009152`), § 5 (`LNO40009153`), § 6 (`LNO40009154`), § 7 (`LNO40053732`), Anlage 1 `LNO40088348` (PDF).

## Geltungsbeginn

Jede Regel ist mit dem Fassungsbeginn ihres Paragraphen im RIS datiert: §§ 2 und 5 ab 1. Jänner 2015 (RIS-
Erfassungsstichtag für ältere Fassungen), § 3 ab 30. Dezember 2023 (LGBl. Nr. 79/2023), die Anlage 1 ab
26. November 2026 (LGBl. Nr. 56/2026). Vor diesen Tagen ist die frühere Fassung nicht gelesen; das Modell gibt `offen`.
§ 3 Abs 4 (Samstag-Ausnahme) ist nach § 7 Abs 2 am 19. Dezember 2020 außer Kraft getreten und nicht modelliert.

## Zitate

* **§ 1 Abs 1 NÖ:** „Die Bestimmungen dieser Verordnung regeln die über die durch das Öffnungszeitengesetz 2003 …
  festgelegten allgemeinen Offenhaltezeiten hinausgehenden besonderen Offenhaltezeiten an Werktagen und treffen
  Sonderregelungen für das Wochenende und für Feiertage sowie für Verkaufsstellen bestimmter Art.“
* **§ 2 Abs 1 NÖ:** „An Montagen bis Freitagen dürfen alle Verkaufsstellen ab 5.00 Uhr offen gehalten werden.“
* **§ 2 Abs 2 NÖ** (Auszug): „An Montagen bis Freitagen dürfen nach 21.00 Uhr offen gehalten werden:“ Es folgt eine Tabelle: ‚Badeplätze (Betriebszeit), Praterveranstaltungen (Veranstaltung)‘.
* **§ 2 Abs 3 NÖ:** „An Montagen bis Freitagen dürfen aus Anlass von Orts- und Straßenfesten in historischen Orts- und
  Stadtkernen alle Verkaufsstellen in diesem Gebiet an maximal vier Werktagen im Kalenderjahr bis 23.00 Uhr offen
  gehalten werden.“
* **§ 2 Abs 4 NÖ:** „An Samstagen dürfen nach 18.00 Uhr offen gehalten werden: 1. Verkaufsstellen für Naturblumen und
  Verkaufsstellen für Obst, die im Gelände oder beim Eingang von Krankenanstalten gelegen sind, bis 19.30 Uhr 2.
  Verkaufsstellen für Süßwaren bis 20.30 Uhr.“
* **§ 3 Abs 1 NÖ** (Auszug): „An Samstagen nach 18.00 Uhr dürfen offen gehalten werden:“ Es folgt eine Tabelle: ‚Badeplätze (Betriebszeit), Praterveranstaltungen (Veranstaltung), Campingplätze bis 19.30 Uhr, Wallfahrtsorte bis 19.00 Uhr‘.
* **§ 3 Abs 2 NÖ** (Auszug): „An Sonn- und Feiertagen dürfen alle Verkaufsstellen offen gehalten werden:“ Es folgt eine Tabelle: ‚Alle Gemeinden laut Anlage 1 von 8.00 Uhr bis 20.00 Uhr; … am 8. Dezember von 8.00 Uhr bis 20.00 Uhr‘ (weitere Zeilen nicht modelliert).
* **§ 3 Abs 3 NÖ** (Auszug): „An Sonn- und Feiertagen dürfen die folgenden Verkaufsstellen offen gehalten werden:“ Es folgt eine Tabelle: ‚Naturblumen, alle Gemeinden, 8.00 bis 12.00 Uhr; gebratene Kartoffel, alle Gemeinden, 1. Oktober bis 30. April, 8.00 bis 20.00 Uhr‘.
* **§ 1 Abs 2 NÖ:** „Die Sonderregelungen für den 24. und 31. Dezember und für Verkaufsstellen bestimmter Art gemäß
  §§ 6 und 7 Öffnungszeitengesetz 2003 bleiben – unbeschadet der Bestimmungen des § 5 dieser Verordnung – unberührt.“
* **§ 3 Abs 2 Z 5 NÖ** (Auszug): Märkte im Sinne des § 286 der Gewerbeordnung 1994 ‚in der Zeit des Marktes oder
  Gelegenheitsmarktes‘; Z 6 Messen und messeähnliche Veranstaltungen nach § 17 ARG ‚in der Zeit der Messen‘.
* **§ 5 NÖ:** „Die zulässige Fläche von im § 7 Z 1 Öffnungszeitengesetz 2003 […] genannten Verkaufsstellen am Flughafen
  Wien-Schwechat darf pro Verkaufsstelle 800 m² nicht übersteigen.“

## Lesarten

* **Ergänzen, nicht ersetzen:** § 1 Abs 1 nennt die Verordnung eine Regelung der Zeiten, die über die allgemeinen
  des ÖZG hinausgehen. Das Modell liest sie deshalb als Erweiterung: Die Verordnung allein gibt `ja` oder `offen`;
  ob eine Zeit sonst zulässig ist, sagt das ÖZG (`darfOffenSein`).
* **‚Ab 5.00 Uhr‘ (§ 2 Abs 1):** Die Verordnung sagt nicht, bis wann. Das Modell nimmt den Zeitraum 5.00 bis 5.59 Uhr
  (Montag bis Freitag) als Erweiterung; ab 6.00 Uhr gilt das Bundesrecht (§ 4 Abs 1 ÖZG). Die Grenze 5.59 Uhr ist
  eine Modellentscheidung (Minuten).
* **24. und 31. Dezember:** Nach § 1 Abs 2 bleiben die Sonderregeln des ÖZG unberührt. Fällt der Tag auf einen
  Werktag, rechnet die verbundene Funktion nur das ÖZG; die Verordnung gibt `offen`. Fällt er auf einen Sonn- oder
  Feiertag, gelten die Regeln des § 3 (§ 6 ÖZG erfasst nur Werktage).
* **Feiertag und Sonntag:** § 3 erfasst Sonn- und Feiertage zusammen. An einem Feiertag, der auf einen Samstag fällt,
  gilt auch § 3 Abs 1 (Lesart: ‚An Samstagen‘). Ob § 2 Abs 4 dort gilt, ist offen (§ 2 regelt nach seiner
  Überschrift Werktage); die verbundene Funktion gibt für diese Stunden `offen`.
* **Naturblumen am Samstag (§ 2 Abs 4 Z 1):** Ob der Zusatz ‚die im Gelände oder beim Eingang von Krankenanstalten
  gelegen sind‘ auch die Naturblumen erfasst, ist offen. Das Modell liest ihn so und gibt für Naturblumen anderswo
  nach 18 Uhr in der verbundenen Funktion `offen`.
* **Waren:** § 2 Abs 2, § 3 Abs 1 und Abs 3 nennen je Ort eine Warengruppe (`warenImKatalog`): Badeplatz
  ‚Genussfertige Lebensmittel, Erfrischungen sowie Bedarfsartikel‘, Praterveranstaltung dieselben Lebensmittel und
  Artikel, ‚die bei diesen Veranstaltungen üblicherweise angeboten werden‘, Campingplatz ‚Lebensmittel,
  Erfrischungen sowie Bedarfsartikel für Camping‘, Wallfahrtsort ‚Ansichtskarten, Reiseandenken, Devotionalien,
  etc.‘, Zillingdorf-Bergwerk ‚Lebensmittel und Fleischereiprodukte‘, Münchendorf ‚Lebensmittel‘.
* **Anlage 1 (Gemeindeliste):** Die Liste ist eine PDF-Anlage ohne RIS-Text. Ob eine Gemeinde darin steht, ist eine
  Tatsache der Eingabe `anlage1`.
* **Betriebs- und Veranstaltungszeit:** Ob Betriebszeit, Veranstaltung, Ausstellung, Markt oder Messe gerade läuft,
  ist eine Tatsache der Eingabe `inBetriebszeit`.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Vwgh, Vfgh, Justiz in Rechtssätzen und Entscheidungstexten, Lvwg; Suchworte
‚NÖ Öffnungszeitenverordnung‘): ein Treffer, LVwG Niederösterreich, LVwG-AV-632/001-2014, 1. Juni 2017 (Text,
`ECLI:AT:LVWGNI:2017:LVwG.AV.632.001.2014`). Er betrifft die Genehmigung einer Betriebsanlage, die Verordnung kommt
im Vorbringen der Nachbarn vor; eine hier gerechnete Regel legt er nicht aus.

## Nicht modelliert

* **§ 2 Abs 5 und 6 (Gesamtoffenhaltezeit), §§ 4 und 6 (Beschäftigung, Strafen):** in `NOeOeffnV.Ergaenzung`; die
  Funktionen dieses Moduls prüfen die Wochengrenze nicht.
* **§ 2 Abs 3 (Orts- und Straßenfeste):** Die Höchstzahl von vier Werktagen ist eine Eingabe (`festRahmen`); das
  Modell zählt nicht.

## Befunde

* Die Verordnung allein gibt nie `nein` aus (`noe_verordnung_nie_nein`). Verboten ist eine Zeit erst nach dem ÖZG; das
  entscheidet `darfOffenSein`.
* Ob an einem gewöhnlichen Sonntag alle Verkaufsstellen von 8.00 bis 20.00 Uhr offen sein dürfen, hängt an der
  Gemeindeliste der Anlage 1; sie ist nur als PDF kundgemacht.
-/

-- Modultabelle: §§ 2, 3 und 5 NÖ Öffnungszeitenverordnung 2003 (Zeiten je Ort und Tag, Fläche am Flughafen) | `noe_verordnung_nie_nein`

namespace AustrianLawLean.NOeOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verkaufsstellen, auf die die Verordnung Zeiten knüpft. -/
inductive Ort where
  /-- Sonstige Verkaufsstelle ohne besondere Regel. -/
  | allgemein
  /-- Gekennzeichneter Badeplatz (§ 2 Abs 2 Z 1, § 3 Abs 1 Z 1). -/
  | badeplatz
  /-- Praterveranstaltung (§ 2 Abs 2 Z 2, § 3 Abs 1 Z 2). -/
  | prater
  /-- Campingplatz (§ 3 Abs 1 Z 3). -/
  | campingplatz
  /-- Wallfahrtsort (§ 3 Abs 1 Z 4). -/
  | wallfahrtsort
  /-- Naturblumen oder Obst am Gelände oder am Eingang von Krankenanstalten (§ 2 Abs 4 Z 1). Für Naturblumen an
      Sonn- und Feiertagen (§ 3 Abs 3 Z 1, überall) ist `naturblumen` einzugeben. -/
  | naturblumenKrankenhaus
  /-- Verkaufsstelle für Süßwaren (§ 2 Abs 4 Z 2). -/
  | suesswaren
  /-- Naturblumen, überall (§ 3 Abs 3 Z 1). -/
  | naturblumen
  /-- Gebratene Kartoffel und gebratene Früchte auf der Straße (§ 3 Abs 3 Z 2). -/
  | gebratenes
  /-- Kino- und Fachmarktzentrum ‚Multiplex‘ in Wiener Neudorf (§ 3 Abs 2 Z 2). -/
  | multiplexWienerNeudorf
  /-- Gemeinde mit einer NÖ Landesausstellung (§ 3 Abs 2 Z 3). -/
  | landesausstellung
  /-- Gemeinde Schollach bei Ausstellungen auf der Schallaburg (§ 3 Abs 2 Z 4). -/
  | schollach
  /-- Katastralgemeinde mit einem Markt im Sinn des § 286 GewO (§ 3 Abs 2 Z 5). -/
  | markt
  /-- Gemeinde mit einer Messe oder messeähnlichen Veranstaltung nach § 17 ARG (§ 3 Abs 2 Z 6). -/
  | messe
  /-- Katastralgemeinde Zillingdorf-Bergwerk (§ 3 Abs 3 Z 3). -/
  | zillingdorfBergwerk
  /-- Gemeinde Münchendorf (§ 3 Abs 3 Z 4). -/
  | muenchendorf
  deriving DecidableEq, Repr

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle. -/
  ort : Ort
  /-- Die Gemeinde steht in der Anlage 1 (PDF, nicht im RIS-Text). -/
  anlage1 : Bool
  /-- Betriebszeit des Badeplatzes, Veranstaltung, Ausstellung, Markt oder Messe läuft gerade. -/
  inBetriebszeit : Bool
  /-- Orts- oder Straßenfest in einem historischen Orts- oder Stadtkern, innerhalb der vier Werktage (§ 2 Abs 3). -/
  festRahmen : Bool
  /-- Verkaufsstelle am Flughafen Wien-Schwechat im Sinn des § 7 Z 1 ÖZG (§ 5). -/
  flughafenWienSchwechat : Bool
  /-- Die angebotene Ware gehört zu der Warengruppe, die die Vorschrift für den Ort nennt. -/
  warenImKatalog : Bool

/-- Fassungsbeginn der §§ 2 und 5 laut RIS (Erfassungsstichtag). -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2015, 1, 1⟩ stichtag

/-- Fassungsbeginn des § 3 (LGBl. Nr. 79/2023). -/
def giltP3 (stichtag : Datum) : Bool :=
  Datum.le ⟨2023, 12, 30⟩ stichtag

/-- Fassungsbeginn der Anlage 1 (LGBl. Nr. 56/2026). -/
def giltAnlage1 (stichtag : Datum) : Bool :=
  Datum.le ⟨2026, 11, 26⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn sie gilt, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- § 2 Abs 1: Montag bis Freitag ab 5.00 Uhr (als Erweiterung bis 5.59 Uhr modelliert). -/
def fruehMoFr (t : Uhrzeit) : Bool :=
  Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 5 59) t

/-- § 2 Abs 2 und § 3 Abs 1 Z 1 und 2: nach 21.00 Uhr Montag bis Freitag an Badeplätzen und Praterveranstaltungen,
    während der Betriebszeit; am Samstag nach 18.00 Uhr dort ebenso. -/
def ausnahmeNachZeit (l : Lage) (t : Uhrzeit) : Bool :=
  match l.ort with
  | .badeplatz | .prater => l.warenImKatalog && l.inBetriebszeit && Uhrzeit.zwischen (Uhrzeit.um 21 1) (Uhrzeit.um 23 59) t
  | _ => false

/-- § 2 Abs 3: Montag bis Freitag bis 23.00 Uhr in historischen Orts- und Stadtkernen, wenn der Rahmen gilt. -/
def festMoFr (l : Lage) (t : Uhrzeit) : Bool :=
  l.festRahmen && Uhrzeit.zwischen (Uhrzeit.um 21 0) (Uhrzeit.um 23 0) t

/-- Montag bis Freitag: § 2 Abs 1 bis 3. -/
def moFrErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && (fruehMoFr t || ausnahmeNachZeit l t || festMoFr l t)

/-- Samstag: § 2 Abs 4 (Naturblumen und Obst am Krankenhaus bis 19.30 Uhr, Süßwaren bis 20.30 Uhr) und § 3 Abs 1
    (Badeplatz und Prater während der Betriebszeit, Camping bis 19.30 Uhr, Wallfahrtsort bis 19.00 Uhr). -/
def samstagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  match l.ort with
  | .naturblumenKrankenhaus => gilt stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) t
  | .suesswaren => gilt stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 30) t
  | .campingplatz => l.warenImKatalog && giltP3 stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) t
  | .wallfahrtsort => l.warenImKatalog && giltP3 stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) t
  | .badeplatz | .prater =>
      l.warenImKatalog && giltP3 stichtag && l.inBetriebszeit && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 23 59) t
  | _ => false

/-- Die Samstagsregeln des § 3 Abs 1 allein (ohne § 2 Abs 4): sie gelten auch, wenn der Samstag ein Feiertag ist. -/
def samstagP3Erlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  l.ort != .naturblumenKrankenhaus && l.ort != .suesswaren && samstagErlaubt l stichtag t

/-- § 3 Abs 2 Z 2 bis 6 und Abs 3 Z 3 und 4: die Orte mit eigener Regel an Sonn- und Feiertagen. -/
def sonnFeiertagOrt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  let sommer (von bis : Nat) := decide (von ≤ stichtag.monat ∧ stichtag.monat ≤ bis)
  match l.ort with
  | .multiplexWienerNeudorf => Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) t
  | .landesausstellung | .schollach => l.inBetriebszeit && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 17 0) t
  | .markt | .messe => l.inBetriebszeit
  | .zillingdorfBergwerk =>
      l.warenImKatalog && sommer 5 9 && Uhrzeit.zwischen (Uhrzeit.um 7 0) (Uhrzeit.um 9 0) t
  | .muenchendorf => l.warenImKatalog && sommer 4 9 && Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 12 0) t
  | _ => false

/-- Sonn- und Feiertag: § 3 Abs 2 (Anlage 1 von 8.00 bis 20.00 Uhr, am 8. Dezember überall), Abs 3 (Naturblumen
    von 8.00 bis 12.00 Uhr überall; gebratene Kartoffel vom 1. Oktober bis 30. April von 8.00 bis 20.00 Uhr). -/
def sonnFeiertagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  giltP3 stichtag &&
    ((((l.anlage1 && giltAnlage1 stichtag) || (stichtag.monat == 12 && stichtag.tag == 8))
        && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) t)
      || (l.ort == .naturblumen && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 12 0) t)
      || (l.ort == .gebratenes && (decide (10 ≤ stichtag.monat) || decide (stichtag.monat ≤ 4))
            && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) t)
      || sonnFeiertagOrt l stichtag t)

/-- Offenhalten nach dieser Verordnung: `ja`, wenn eine Regel der Verordnung die Zeit erlaubt, sonst `offen`. -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6 then
    ausgabe (sonnFeiertagErlaubt l stichtag t || (stichtag.wochentag == 5 && samstagP3Erlaubt l stichtag t))
  else if stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31) then Wertung.offen
  else if stichtag.wochentag == 5 then ausgabe (samstagErlaubt l stichtag t)
  else ausgabe (moFrErlaubt l stichtag t)

/-- Flächengrenze des § 5 für Verkaufsstellen am Flughafen Wien-Schwechat: bis 800 m² `ja`, darüber `nein`,
    für andere Verkaufsstellen nicht geregelt (`offen`). -/
def flaeche (l : Lage) (stichtag : Datum) (m2 : Nat) : Wertung :=
  if !(gilt stichtag) || !l.flughafenWienSchwechat then Wertung.offen
  else if m2 ≤ 800 then Wertung.ja else Wertung.nein

/-! ## Verordnung und Bundesrecht -/

/-- Zeiten, die eine andere Lesart oder ein nicht gelesener früherer Stand erlauben kann: Flughafen (§ 7 Z 1 ÖZG),
    früherer Stand der Verordnung, Naturblumen am Samstag anderswo als am Krankenhaus, § 2 Abs 4 an einem Feiertag, der
    auf einen Samstag fällt. -/
def vielleichtErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  let feierSo := ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6
  let samstagTag := stichtag.wochentag == 5
  let spaet (bis : Uhrzeit) := Uhrzeit.zwischen (Uhrzeit.um 18 1) bis t
  l.flughafenWienSchwechat
    || (!feierSo && !(gilt stichtag))
    || (!feierSo && samstagTag && !(giltP3 stichtag))
    || (!feierSo && samstagTag && l.ort == .naturblumen && spaet (Uhrzeit.um 19 30))
    || (feierSo && !(giltP3 stichtag))
    || (feierSo && !(giltAnlage1 stichtag) && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) t)
    || (feierSo && samstagTag && ((l.ort == .suesswaren && spaet (Uhrzeit.um 20 30))
          || ((l.ort == .naturblumenKrankenhaus || l.ort == .naturblumen) && spaet (Uhrzeit.um 19 30))))

/-- Darf zu dieser Zeit offen sein? Verbindet die Verordnung mit dem ÖZG (`OeZG.Landesverbund`); `ware` ist die Ware
    im Sinn des ÖZG (§ 6). -/
def darfOffenSein (l : Lage) (ware : OeZG.Offenhaltezeiten.Ware) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  OeZG.Landesverbund.verbinde (offenhalten l stichtag t) (vielleichtErlaubt l stichtag t)
    (OeZG.Landesverbund.bundesAntwort ware stichtag t)

/-! ## Beispiele und Sätze -/

/-- Ein allgemeiner Laden, nicht am Flughafen, ohne besondere Lage. -/
def beispielLaden : Lage :=
  { ort := .allgemein, anlage1 := false, inBetriebszeit := false,
    festRahmen := false, flughafenWienSchwechat := false, warenImKatalog := true }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 19. Dezember 2026. -/
def samstag : Datum := ⟨2026, 12, 19⟩

/-- Sonntag, 20. Dezember 2026. -/
def sonntag : Datum := ⟨2026, 12, 20⟩

/-- **Satz (Erweiterung vor 6 Uhr):** Montag 5.30 Uhr ist erlaubt, 6.00 Uhr nicht von dieser Verordnung. -/
example : offenhalten beispielLaden montag (Uhrzeit.um 5 30) = Wertung.ja := by decide +kernel

example : offenhalten beispielLaden montag (Uhrzeit.um 6 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Badeplatz nach 21 Uhr):** Während der Betriebszeit ist 21.30 Uhr am Montag erlaubt, sonst nicht. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } montag (Uhrzeit.um 21 30)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := false } montag (Uhrzeit.um 21 30)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Samstag, Süßwaren):** Bis 20.30 Uhr erlaubt, 20.31 Uhr nicht. -/
example : offenhalten { beispielLaden with ort := .suesswaren } samstag (Uhrzeit.um 20 30) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .suesswaren } samstag (Uhrzeit.um 20 31) = Wertung.offen := by decide +kernel

/-- **Beispiel (8. Dezember):** Am Feiertag Mariä Empfängnis dürfen alle Verkaufsstellen von 8.00 bis 20.00 Uhr offen
    sein, auch ohne Eintrag in der Anlage 1. -/
example : offenhalten beispielLaden ⟨2026, 12, 8⟩ (Uhrzeit.um 20 0) = Wertung.ja := by decide +kernel

/-- **Beispiel (Anlage 1):** Ohne Eintrag in der Anlage 1 am Sonntag ist 10.00 Uhr nicht geregelt. -/
example : offenhalten beispielLaden sonntag (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with anlage1 := true } sonntag (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

/-- **Beispiel (Gebratene Kartoffel, Jahreszeit):** Am Sonntag, dem 20. Juni 2027, gilt die Regel nicht (Zeitraum 1. Oktober bis 30. April); am Sonntag, dem 20. Dezember 2026, gilt sie. -/
example : offenhalten { beispielLaden with ort := .gebratenes } sonntag (Uhrzeit.um 10 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .gebratenes } ⟨2027, 6, 20⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide +kernel

/-- **Beispiel (Flughafen, § 5):** 800 m² sind erlaubt, 801 m² nicht. -/
example : flaeche { beispielLaden with flughafenWienSchwechat := true } montag 800 = Wertung.ja := by decide +kernel

example : flaeche { beispielLaden with flughafenWienSchwechat := true } montag 801 = Wertung.nein := by decide +kernel

/-- **Beispiel (Badeplatz am Samstag nach 18 Uhr):** Während der Betriebszeit ist 19.00 Uhr erlaubt, sonst nicht. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } samstag (Uhrzeit.um 19 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := false } samstag (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Fassungsbeginn):** Badeplatz am Mittwoch, dem 1. Juli 2026, nach § 2 Abs 2 erlaubt; 2014 sagt das Modell
    nichts. Die Anlage 1 zählt erst ab dem 26. November 2026. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2026, 7, 1⟩
    (Uhrzeit.um 21 30) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2014, 7, 1⟩
    (Uhrzeit.um 21 30) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with anlage1 := true } ⟨2026, 11, 22⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide +kernel

/-- **Beispiel (Feiertag am Samstag, 15. August 2037):** Süßwaren (§ 2 Abs 4, nur Werktage) sind `offen`. -/
example : offenhalten { beispielLaden with ort := .suesswaren } ⟨2037, 8, 15⟩
    (Uhrzeit.um 19 0) = Wertung.offen := by decide +kernel

/-- **Beispiel (Feiertag am Samstag, 15. August 2037):** Die Samstagsregel des Badeplatzes (§ 3 Abs 1) gilt weiter. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2037, 8, 15⟩
    (Uhrzeit.um 19 0) = Wertung.ja := by decide +kernel

/-- **Beispiel (Campingplatz und Wallfahrtsort am Samstag):** bis 19.30 bzw. 19.00 Uhr. -/
example : offenhalten { beispielLaden with ort := .campingplatz } samstag (Uhrzeit.um 19 30) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .campingplatz } samstag (Uhrzeit.um 19 31) = Wertung.offen := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .wallfahrtsort } samstag (Uhrzeit.um 19 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .wallfahrtsort } samstag (Uhrzeit.um 19 1) = Wertung.offen := by
  decide +kernel

/-- **Beispiel (Krankenhaus, Prater, Fest):** -/
example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } samstag (Uhrzeit.um 19 30) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .prater, inBetriebszeit := true } montag (Uhrzeit.um 22 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with festRahmen := true } montag (Uhrzeit.um 23 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with festRahmen := true } montag (Uhrzeit.um 23 1) = Wertung.offen := by decide +kernel

/-- **Beispiel (Naturblumen am Sonntag):** bis 12.00 Uhr. -/
example : offenhalten { beispielLaden with ort := .naturblumen } sonntag (Uhrzeit.um 12 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .naturblumen } sonntag (Uhrzeit.um 12 1) = Wertung.offen := by decide +kernel

/-- `ausgabe` gibt nur `ja` oder `offen` (ausgewiesen). -/
theorem noe_ausgabe_ne_nein (b : Bool) : ausgabe b ≠ Wertung.nein := by cases b <;> decide

/-- **Satz (Schweigen ist nicht nein):** Beim Offenhalten gibt das Modell nie `nein` aus. -/
theorem noe_verordnung_nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten
  repeat' split
  all_goals first | exact noe_ausgabe_ne_nein _ | decide

/-- **Beispiel (Waren):** Ein anderes Geschäft auf dem Badeplatz ist am Montag um 21.30 Uhr nicht erfasst. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true, warenImKatalog := false } montag
    (Uhrzeit.um 21 30) = Wertung.offen := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .badeplatz, inBetriebszeit := true, warenImKatalog := false }
    .allgemein montag (Uhrzeit.um 21 30) = Wertung.nein := by decide +kernel

/-- **Beispiele (§ 3 Abs 2 Z 2 bis 6 und Abs 3 Z 3 und 4):** Sonntag, 20. Juni 2027. -/
example : offenhalten { beispielLaden with ort := .multiplexWienerNeudorf } ⟨2027, 6, 20⟩ (Uhrzeit.um 20 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .landesausstellung, inBetriebszeit := true } ⟨2027, 6, 20⟩
    (Uhrzeit.um 17 0) = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .schollach, inBetriebszeit := true } ⟨2027, 6, 20⟩
    (Uhrzeit.um 8 59) = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .markt, inBetriebszeit := true } ⟨2027, 6, 20⟩ (Uhrzeit.um 21 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .messe } ⟨2027, 6, 20⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .zillingdorfBergwerk } ⟨2027, 9, 26⟩ (Uhrzeit.um 9 0)
    = Wertung.ja := by decide +kernel

example : offenhalten { beispielLaden with ort := .zillingdorfBergwerk } ⟨2027, 10, 3⟩ (Uhrzeit.um 9 0)
    = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with ort := .muenchendorf } ⟨2027, 4, 4⟩ (Uhrzeit.um 6 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .muenchendorf } ⟨2027, 3, 14⟩ (Uhrzeit.um 6 0) = Wertung.offen := by
  decide +kernel

/-- **Beispiele (Gebratene Kartoffel, Saisongrenzen):** Sonntag, 30. September 2029 nicht, Sonntag, 1. Oktober 2028 ja. -/
example : offenhalten { beispielLaden with ort := .gebratenes } ⟨2029, 9, 30⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide +kernel

example : offenhalten { beispielLaden with ort := .gebratenes } ⟨2028, 10, 1⟩ (Uhrzeit.um 10 0) = Wertung.ja := by
  decide +kernel

/-- **Beispiele (verbunden):** Montag 22.00 Uhr nein; Sonntag ohne Anlage 1 nein; 25. Dezember (Feiertag) ohne
    Anlage 1 nein; Heiligabend 14.00 Uhr ja, 14.01 Uhr nein. -/
example : darfOffenSein beispielLaden .allgemein montag (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein sonntag (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 25⟩ (Uhrzeit.um 10 0) = Wertung.nein := by
  decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 14 0) = Wertung.ja := by decide +kernel

example : darfOffenSein beispielLaden .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 14 1) = Wertung.nein := by
  decide +kernel

/-- **Beispiel (offen):** Vor dem 26. November 2026 ist die Gemeindeliste nicht gelesen. -/
example : darfOffenSein beispielLaden .allgemein ⟨2026, 11, 22⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide +kernel

/-- **Beispiel (Flughafen):** Das ÖZG-Modul rechnet § 7 nicht; am Sonntag bleibt es offen. -/
example : darfOffenSein { beispielLaden with flughafenWienSchwechat := true } .allgemein sonntag (Uhrzeit.um 10 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Naturblumen am Samstag anderswo):** 19.00 Uhr offen. -/
example : darfOffenSein { beispielLaden with ort := .naturblumen } .naturblumen samstag (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiel (Feiertag am Samstag, 15. August 2037):** Süßwaren um 19.00 Uhr offen, um 10.00 Uhr nein. -/
example : darfOffenSein { beispielLaden with ort := .suesswaren } .suesswaren ⟨2037, 8, 15⟩ (Uhrzeit.um 19 0)
    = Wertung.offen := by decide +kernel

example : darfOffenSein { beispielLaden with ort := .suesswaren, anlage1 := false } .suesswaren ⟨2037, 8, 15⟩
    (Uhrzeit.um 10 0) = Wertung.nein := by decide +kernel

/-! ## Grenztabellen

Je Zeitfenster aus dem Wortlaut: erste und letzte Minute erlaubt, die Minute davor und danach nicht. Je Saison der
erste und letzte Tag und der Tag daneben; je Voraussetzung ein Fall, in dem sie fehlt. -/

/-- Grenzprobe eines Zeitfensters: `von` und `bis` sind erlaubt, `davor` und `danach` nicht. -/
def musterFensterFestgestellt (l : Lage) (d : Datum) (davor von bis danach : Uhrzeit) : Bool :=
  offenhalten l d von == Wertung.ja && offenhalten l d bis == Wertung.ja && offenhalten l d davor != Wertung.ja
    && offenhalten l d danach != Wertung.ja

example : musterFensterFestgestellt beispielLaden ⟨2015, 1, 2⟩ (Uhrzeit.um 4 59) (Uhrzeit.um 5 0) (Uhrzeit.um 5 59) (Uhrzeit.um
    6 0) = true := by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2026, 12, 21⟩ (Uhrzeit.um 4 59) (Uhrzeit.um 5 0) (Uhrzeit.um 5 59)
    (Uhrzeit.um 6 0) = true := by decide +kernel
example : offenhalten beispielLaden ⟨2014, 12, 29⟩ (Uhrzeit.um 5 30) ≠ Wertung.ja := by decide +kernel
example : offenhalten beispielLaden ⟨2026, 12, 24⟩ (Uhrzeit.um 5 30) ≠ Wertung.ja := by decide +kernel
example : offenhalten beispielLaden ⟨2026, 12, 31⟩ (Uhrzeit.um 5 30) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2026, 12, 21⟩ (Uhrzeit.um
    21 0) (Uhrzeit.um 21 1) (Uhrzeit.um 23 59) (Uhrzeit.um 21 0) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .badeplatz } ⟨2026, 12, 21⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true, warenImKatalog := false }
    ⟨2026, 12, 21⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2023, 12, 30⟩ (Uhrzeit.um
    18 0) (Uhrzeit.um 18 1) (Uhrzeit.um 23 59) (Uhrzeit.um 18 0) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .badeplatz } ⟨2026, 12, 19⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2023, 12, 23⟩ (Uhrzeit.um 19
    0) ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true, warenImKatalog := false }
    ⟨2026, 12, 19⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .prater, inBetriebszeit := true } ⟨2026, 12, 21⟩ (Uhrzeit.um 21
    0) (Uhrzeit.um 21 1) (Uhrzeit.um 23 59) (Uhrzeit.um 21 0) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .prater } ⟨2026, 12, 21⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .prater, inBetriebszeit := true, warenImKatalog := false }
    ⟨2026, 12, 21⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .prater, inBetriebszeit := true } ⟨2023, 12, 30⟩ (Uhrzeit.um 18
    0) (Uhrzeit.um 18 1) (Uhrzeit.um 23 59) (Uhrzeit.um 18 0) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .prater } ⟨2026, 12, 19⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .prater, inBetriebszeit := true } ⟨2023, 12, 23⟩ (Uhrzeit.um 19 0)
    ≠ Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .prater, inBetriebszeit := true, warenImKatalog := false }
    ⟨2026, 12, 19⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with festRahmen := true } ⟨2026, 12, 21⟩ (Uhrzeit.um 20 59) (Uhrzeit.um 21
    0) (Uhrzeit.um 23 0) (Uhrzeit.um 23 1) = true := by decide +kernel
example : offenhalten { beispielLaden with festRahmen := true } ⟨2014, 12, 29⟩ (Uhrzeit.um 22 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .naturblumenKrankenhaus } ⟨2015, 1, 3⟩ (Uhrzeit.um 18 0)
    (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .suesswaren } ⟨2015, 1, 3⟩ (Uhrzeit.um 18 0) (Uhrzeit.um 18 1)
    (Uhrzeit.um 20 30) (Uhrzeit.um 20 31) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } ⟨2014, 12, 27⟩ (Uhrzeit.um 19 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .suesswaren } ⟨2014, 12, 27⟩ (Uhrzeit.um 19 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .campingplatz } ⟨2023, 12, 30⟩ (Uhrzeit.um 18 0) (Uhrzeit.um 18
    1) (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .campingplatz } ⟨2023, 12, 23⟩ (Uhrzeit.um 18 30) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .campingplatz, warenImKatalog := false } ⟨2026, 12, 19⟩
    (Uhrzeit.um 18 30) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .wallfahrtsort } ⟨2023, 12, 30⟩ (Uhrzeit.um 18 0) (Uhrzeit.um 18
    1) (Uhrzeit.um 19 0) (Uhrzeit.um 19 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort } ⟨2023, 12, 23⟩ (Uhrzeit.um 18 30) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .wallfahrtsort, warenImKatalog := false } ⟨2026, 12, 19⟩
    (Uhrzeit.um 18 30) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with anlage1 := true } ⟨2026, 11, 29⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0)
    (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : offenhalten { beispielLaden with anlage1 := true } ⟨2026, 11, 22⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2024, 12, 8⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) (Uhrzeit.um
    20 1) = true := by decide +kernel
example : offenhalten beispielLaden ⟨2023, 12, 8⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten beispielLaden ⟨2026, 12, 6⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : offenhalten beispielLaden ⟨2026, 11, 8⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .naturblumen } ⟨2023, 12, 31⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0)
    (Uhrzeit.um 12 0) (Uhrzeit.um 12 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .naturblumen } ⟨2023, 12, 24⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .gebratenes } ⟨2028, 10, 1⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0)
    (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .gebratenes } ⟨2028, 4, 30⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0)
    (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .gebratenes } ⟨2026, 12, 20⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0)
    (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .gebratenes } ⟨2026, 1, 11⟩ (Uhrzeit.um 7 59) (Uhrzeit.um 8 0)
    (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .gebratenes } ⟨2029, 9, 30⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .gebratenes } ⟨2026, 5, 3⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .multiplexWienerNeudorf } ⟨2026, 6, 14⟩ (Uhrzeit.um 7 59)
    (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .landesausstellung, inBetriebszeit := true } ⟨2026, 6, 14⟩
    (Uhrzeit.um 8 59) (Uhrzeit.um 9 0) (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .landesausstellung } ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja
    := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .schollach, inBetriebszeit := true } ⟨2026, 6, 14⟩ (Uhrzeit.um 8
    59) (Uhrzeit.um 9 0) (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .schollach } ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .markt, inBetriebszeit := true } ⟨2026, 6, 14⟩ (Uhrzeit.um 0 0) =
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .markt, inBetriebszeit := true } ⟨2026, 6, 14⟩ (Uhrzeit.um 23 59)
    = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .markt } ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .messe, inBetriebszeit := true } ⟨2026, 6, 14⟩ (Uhrzeit.um 0 0) =
    Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .messe, inBetriebszeit := true } ⟨2026, 6, 14⟩ (Uhrzeit.um 23 59)
    = Wertung.ja := by decide +kernel
example : offenhalten { beispielLaden with ort := .messe } ⟨2026, 6, 14⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .zillingdorfBergwerk } ⟨2026, 5, 3⟩ (Uhrzeit.um 6 59)
    (Uhrzeit.um 7 0) (Uhrzeit.um 9 0) (Uhrzeit.um 9 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .zillingdorfBergwerk } ⟨2026, 9, 27⟩ (Uhrzeit.um 6 59)
    (Uhrzeit.um 7 0) (Uhrzeit.um 9 0) (Uhrzeit.um 9 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .zillingdorfBergwerk } ⟨2026, 4, 26⟩ (Uhrzeit.um 8 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .zillingdorfBergwerk } ⟨2026, 10, 4⟩ (Uhrzeit.um 8 0) ≠ Wertung.ja
    := by decide +kernel
example : offenhalten { beispielLaden with ort := .zillingdorfBergwerk, warenImKatalog := false } ⟨2026, 5, 3⟩
    (Uhrzeit.um 8 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .muenchendorf } ⟨2026, 4, 12⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 12 0) (Uhrzeit.um 12 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .muenchendorf } ⟨2026, 9, 27⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 12 0) (Uhrzeit.um 12 1) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .muenchendorf } ⟨2026, 3, 29⟩ (Uhrzeit.um 8 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .muenchendorf } ⟨2026, 10, 4⟩ (Uhrzeit.um 8 0) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .muenchendorf, warenImKatalog := false } ⟨2026, 4, 12⟩ (Uhrzeit.um
    8 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with ort := .campingplatz } ⟨2027, 5, 1⟩ (Uhrzeit.um 18 0) (Uhrzeit.um 18 1)
    (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : offenhalten { beispielLaden with ort := .suesswaren } ⟨2027, 5, 1⟩ (Uhrzeit.um 18 30) ≠ Wertung.ja :=
    by decide +kernel
example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } ⟨2027, 5, 1⟩ (Uhrzeit.um 18 30) ≠
    Wertung.ja := by decide +kernel
example : darfOffenSein { beispielLaden with flughafenWienSchwechat := true } .allgemein ⟨2026, 12, 20⟩ (Uhrzeit.um
    3 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with flughafenWienSchwechat := true } .allgemein ⟨2026, 12, 20⟩ (Uhrzeit.um
    22 0) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with flughafenWienSchwechat := true } .allgemein ⟨2026, 12, 21⟩ (Uhrzeit.um
    22 0) = Wertung.offen := by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2014, 12, 29⟩ (Uhrzeit.um 22 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2023, 12, 23⟩ (Uhrzeit.um 22 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2023, 12, 30⟩ (Uhrzeit.um 22 0) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2026, 12, 19⟩ (Uhrzeit.um 18 1) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2026, 12, 19⟩ (Uhrzeit.um 19 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2026, 12, 19⟩ (Uhrzeit.um 19 31) =
    Wertung.nein := by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2023, 12, 24⟩ (Uhrzeit.um 3 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2023, 12, 24⟩ (Uhrzeit.um 22 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2026, 11, 22⟩ (Uhrzeit.um 8 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2026, 11, 22⟩ (Uhrzeit.um 20 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2026, 11, 22⟩ (Uhrzeit.um 7 59) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2026, 11, 22⟩ (Uhrzeit.um 20 1) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2026, 11, 29⟩ (Uhrzeit.um 10 0) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein { beispielLaden with ort := .suesswaren } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 18 1) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .suesswaren } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 20 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .suesswaren } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 20 31) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .suesswaren } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 10 0) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 18 1) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 19 30) =
    Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumen } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 19 31) =
    Wertung.nein := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 18
    1) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 19
    30) = Wertung.offen := by decide +kernel
example : darfOffenSein { beispielLaden with ort := .naturblumenKrankenhaus } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 19
    31) = Wertung.nein := by decide +kernel
example : darfOffenSein beispielLaden .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 19 0) = Wertung.nein := by decide +kernel

/-- Beispiel: Am Feiertags-Samstag beginnt die offene Frage zu § 2 Abs 4 erst nach 18.00 Uhr. -/
example : darfOffenSein { beispielLaden with ort := .suesswaren } .allgemein ⟨2027, 5, 1⟩ (Uhrzeit.um 18 0)
    = Wertung.nein := by decide +kernel

end AustrianLawLean.NOeOeffnV
