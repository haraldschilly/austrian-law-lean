import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.OeZG.Landesverbund

/-!
# Vorarlberg: Werktag-Öffnungszeitenverordnung (§§ 2 bis 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). Werktag-Öffnungszeitenverordnung
(Vorarlberg), LGBl. Nr. 34/2003, geändert durch LGBl. Nr. 50/2005, Gesetzesnummer 20000647. Dokumentnummern:
§ 0 (`LVB40008991`), § 1 (`LVB40008986`), § 2 (`LVB40008987`), § 3 (`LVB40008988`), § 4 (`LVB40008989`), § 5 (`LVB40008992`).
Die Verordnung stützt sich auf §§ 4 Abs 2 und 4, 5 Abs 2 des Öffnungszeitengesetzes 2003 (ÖZG).

## Wechsel der Grundlage 2008

§ 4 ÖZG in der Fassung, auf die sich die Verordnung stützt (`NOR40042361`, abgefragt zum 1. Juni 2005): Abs 2 „Im Rahmen
der durch Abs. 1 vorgegebenen Offenhaltezeit kann der Landeshauptmann […] mit Verordnung […] die Offenhaltezeiten
festlegen.“ Ohne Festlegung erlaubte Abs 3 an Montagen bis Freitagen 5 bis 21 Uhr. Die Verordnung ist also eine
einschränkende Festlegung. Seit 1. Jänner 2008 (§ 12 Abs 4 ÖZG, BGBl. I Nr. 62/2007) erlaubt § 4 Abs 1 selbst
Montag bis Freitag 6 bis 21 Uhr und Samstag 6 bis 18 Uhr; § 4a gibt nur noch Erweiterungen. Ob die alten Grenzen
(19.30 Uhr, Samstag 17 Uhr) noch binden, ist eine Frage des Übergangsrechts. § 12 ÖZG regelt sie nicht; eine
Entscheidung dazu ist in den abgefragten Treffern nicht gefunden.

## Sonn- und Feiertage

Für Sonn- und Feiertage gilt eine zweite Verordnung: Sonn- und Feiertags-Öffnungszeitenverordnung, LGBl. Nr. 32/2026
(Gesetzesnummer 20001854, § 1 `LVB40045776`, seit 4. Juli 2026), die die Verordnung LGBl. Nr. 56/2024 ablöst. Sie ist
hier nicht gerechnet: § 1 Abs 1 erlaubt „für den Verkauf von Waren des täglichen Bedarfs zwischen 7 Uhr und 12 Uhr im
Ausmaß von höchstens zwei Stunden“, § 1 Abs 2 in den Gemeinden der Anlage Lebensmittelgeschäften bis 400 m² „von 7
Uhr bis 18 Uhr“. Die verbundene Funktion gibt an Sonn- und Feiertagen deshalb zwischen 7 und 18 Uhr `offen`, außerhalb
`nein`; vor dem 4. Juli 2026 ist die frühere Verordnung nicht gelesen (`offen`).

## Geltungsbeginn

Modelliert ist die Fassung ab der Stammfassung (RIS-Kopf: 2. August 2003). Für Tage davor sagt das Modell
nichts (`offen`). Nach dem RIS-Vermerk betrifft die Änderung LGBl. Nr. 50/2005 nur § 5; §§ 2 bis 4 gelten
nach dem RIS-Vermerk in der Stammfassung. Die Kopfdaten des RIS (15. 12. 2015, 4. 12. 2025) sind nicht als
Fassungsdaten gelesen und werden nicht verwendet. Eine ältere Fassung von § 3 Abs 4 oder § 4 Abs 1 ist nicht
geprüft.

## Zitate

* **§ 2 Abs 1 Vbg:** „Die Verkaufsstellen dürfen, soweit sich nicht nach den folgenden Bestimmungen anderes ergibt,
  an Werktagen, ausgenommen Samstag, von 6.00 Uhr bis 19.30 Uhr offen gehalten werden.“
* **§ 2 Abs 2 Vbg:** „Bäckereibetriebe dürfen ab 5.30 Uhr offen gehalten werden.“
* **§ 2 Abs 3 Vbg:** „Verkaufsstellen für Süßwaren dürfen am Abend höchstens eine Stunde über die im Abs. 1
  festgelegte Öffnungszeit hinaus offen gehalten werden.“
* **§ 2 Abs 4 Vbg:** „Zusätzlich zu den im Abs. 1 festgesetzten Öffnungszeiten dürfen Verkaufsstellen einmal in der
  Kalenderwoche an Werktagen, ausgenommen Samstag, bis 21.00 Uhr offen gehalten werden. Dies gilt auch für die im
  § 4 Abs. 1 und 2 genannten Verkaufsstellen. Diese Regelung gilt nicht für den 24. und 31. Dezember.“
* **§ 3 Abs 1 Vbg:** „Verkaufsstellen dürfen, sofern durch diese Verordnung nichts anderes bestimmt ist, an Samstagen
  von 6.00 Uhr bis 17.00 Uhr offen gehalten werden.“
* **§ 3 Abs 3 Vbg:** „Die Bestimmungen des Abs. 1 gelten nicht für die Verkaufsstellen für Naturblumen und für
  Süßwaren, ferner nicht für Verkaufsstellen für Obst, die im Gelände oder beim Eingang von Krankenanstalten gelegen
  sind.“
* **§ 3 Abs 4 Vbg** (Auszug): „Alle Verkaufsstellen in den Gemeinden Au, Bartholomäberg, Bezau, […] Warth dürfen an
  allen Samstagen in der Zeit vom 15. Mai bis 30. September oder vom 27. Dezember bis zum ersten Samstag nach Ostern bis
  18.00 Uhr offen gehalten werden.“
* **§ 3 Abs 5 Vbg:** „An den letzten vier Samstagen vor dem 24. Dezember dürfen die Verkaufsstellen bis 18.00 Uhr offen
  gehalten werden.“
* **§ 4 Abs 1 Vbg:** „In den im § 3 Abs. 4 genannten Gemeinden dürfen die Verkaufsstellen während der Sommerzeit gemäß
  dem Zeitzählungsgesetz, BGBl. Nr. 78/1976, an Werktagen, ausgenommen an Samstagen, bis 20.00 Uhr offen gehalten
  werden.“
* **§ 4 Abs 2 Vbg** (Auszug): Verkaufsstellen für Lebensmittel, Camping- und Badeartikel u. dgl. auf den in Betrieb
  befindlichen Camping- und Badeplätzen dürfen an Werktagen bis spätestens 20.00 Uhr offen gehalten werden.
* **§ 5 Vbg:** „Für den 24. und 31. Dezember gilt § 6 des Öffnungszeitengesetzes.“

## Lesarten

* **Binden die alten Grenzen noch? (offen):** Nach der einen Lesart gilt die Einschränkung seit 2008 fort: Außerhalb
  der Zeiten der Verordnung ist geschlossen zu halten. Nach der anderen ist sie mit der neuen Fassung des ÖZG
  überholt: Es gelten die Zeiten des ÖZG. Die verbundene Funktion `darfOffenSein` nimmt die Lesart als Eingabe
  (`alteGrenzenGelten`); ist sie offen, ist das Ergebnis nur in den Stunden `offen`, in denen die Lesarten sich
  trennen (etwa Montag bis Freitag 19.30 bis 21.00 Uhr, Samstag 17.00 bis 18.00 Uhr). Die Lesart betrifft nur die
  Grenzen, nicht die Erlaubnisse der Verordnung.
* **Feiertag:** Die Verordnung nennt Werktage; Sonn- und Feiertage (§ 7 Abs 2 ARG, aus dem Datum gerechnet) sind
  keine Werktage.
* **Samstag am 24. und 31. Dezember:** Nach § 5 gilt für diese Tage § 6 ÖZG; die verbundene Funktion rechnet dort nur
  das ÖZG.
* **Camping am Samstag (§ 4 Abs 2):** Die Vorschrift nennt „Werktage“ ohne Ausnahme für Samstag; das Modell liest sie
  so (Lesart).
* **Waren (§ 4 Abs 2):** Die längere Zeit gilt nur für die genannten Waren (`warenImKatalog`).
* **Ostern (§ 3 Abs 4):** „bis zum ersten Samstag nach Ostern“ ist der Samstag sechs Tage nach dem Ostersonntag;
  Ostern rechnet `ARG.Feiertage.osterTag`.
* **Letzte vier Samstage vor dem 24. Dezember (§ 3 Abs 5):** aus dem Datum gerechnet; es sind die Samstage vom
  26. November bis 23. Dezember.
* **Camping- und Badeplätze (§ 4 Abs 2):** Die Verlängerung gilt nur, solange der Platz in Betrieb ist (`inBetrieb`);
  sonst gelten die allgemeinen Zeiten.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Vwgh, Vfgh, Justiz in Rechtssätzen und Entscheidungstexten, Lvwg; Suchworte
‚Werktag-Öffnungszeitenverordnung‘): keine Treffer. Die Lesarten sind daher Lesarten.

## Nicht modelliert

* Die Sonn- und Feiertags-Öffnungszeitenverordnung (siehe oben) und die Verordnungen davor.
* **§ 4 Abs 3 (Gesamtoffenhaltezeit 72 Stunden) und § 6 (Strafe):** in `VbgOeffnV.Ergaenzung`.
* **Sommerzeit:** Die Eingabe `sommerzeit` wird nicht aus dem Datum berechnet, sondern als Tatsache übergeben.

## Befunde

* Die Verordnung allein gibt nie `nein` aus (Satz `vbg_verordnung_nie_nein`). Verboten ist eine Zeit erst nach dem ÖZG
  oder nach den alten Grenzen; das entscheidet `darfOffenSein`.
-/

-- Modultabelle: §§ 2 bis 5 Vorarlberger Werktag-Öffnungszeitenverordnung (Zeiten an Werktagen) | `vbg_verordnung_nie_nein`

namespace AustrianLawLean.VbgOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Arten von Verkaufsstellen, die die Verordnung unterscheidet. -/
inductive Art where
  /-- Sonstige Verkaufsstelle (§ 2 Abs 1, § 3 Abs 1). -/
  | allgemein
  /-- Bäckereibetrieb (§ 2 Abs 2, § 3 Abs 2). -/
  | baeckerei
  /-- Verkaufsstelle für Süßwaren (§ 2 Abs 3; am Samstag gilt § 3 Abs 3). -/
  | suesswaren
  /-- Naturblumen (überall) oder Obst im Gelände oder am Eingang von Krankenanstalten (§ 3 Abs 3). -/
  | naturblumenObst
  /-- Verkaufsstelle auf Camping- oder Badeplätzen (§ 4 Abs 2); Waren siehe `warenImKatalog`. -/
  | campingBadeplatz
  deriving DecidableEq, Repr

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle. -/
  art : Art
  /-- Gemeinde in der Liste des § 3 Abs 4. -/
  gemeindeListe : Bool
  /-- Sommerzeit nach dem Zeitzählungsgesetz (§ 4 Abs 1). -/
  sommerzeit : Bool
  /-- Der Camping- oder Badeplatz ist in Betrieb (§ 4 Abs 2). -/
  inBetrieb : Bool
  /-- In dieser Kalenderwoche schon einmal die Ausnahme des § 2 Abs 4 genutzt. -/
  wocheSchonGenutzt : Bool
  /-- Die angebotene Ware gehört zu den in § 4 Abs 2 genannten (Lebensmittel, Camping- und Badeartikel,
      Schreibwaren, Raucherutensilien, Ansichtskarten, Reiseführer, Reiseandenken und dergleichen). -/
  warenImKatalog : Bool

/-- Tage, für die § 5 das Bundesrecht (§ 6 ÖZG) gelten lässt: 24. und 31. Dezember. -/
def bundesTag (d : Datum) : Bool :=
  d.monat == 12 && (d.tag == 24 || d.tag == 31)

/-- Die Sommersaison des § 3 Abs 4 (15. Mai bis 30. September), ohne den Zeitraum ab 27. Dezember. -/
def saisonSommer (d : Datum) : Bool :=
  decide ((d.monat = 5 ∧ 15 ≤ d.tag) ∨ (6 ≤ d.monat ∧ d.monat ≤ 8) ∨ (d.monat = 9 ∧ d.tag ≤ 30))

/-- Die Verordnung gilt seit dem Kopfdatum der Stammfassung (2. August 2003); davor sagt das Modell nichts. -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2003, 8, 2⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn das Fenster den Zeitpunkt umfasst, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- Werktag Montag bis Freitag: § 2 Abs 1 bis 4. Beginn 6.00 Uhr, Bäckerei 5.30 Uhr (Abs 2); Ende 19.30 Uhr,
    Süßwaren 20.30 Uhr (Abs 3), Camping in Betrieb 20.00 Uhr (§ 4 Abs 2), in den Gemeinden des § 3 Abs 4 in der Sommerzeit
    20.00 Uhr (§ 4 Abs 1). Einmal in der Kalenderwoche bis 21.00 Uhr (Abs 4), nicht am 24. und 31. Dezember. -/
def moFr (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if !(gilt stichtag) || bundesTag stichtag then Wertung.offen
  else
    let beginn := if l.art == .baeckerei then Uhrzeit.um 5 30 else Uhrzeit.um 6 0
    let ende :=
      if l.art == .suesswaren then Uhrzeit.um 20 30
      else if (l.art == .campingBadeplatz && l.inBetrieb && l.warenImKatalog) || (l.gemeindeListe && l.sommerzeit) then Uhrzeit.um 20 0
      else Uhrzeit.um 19 30
    ausgabe (Uhrzeit.zwischen beginn ende t || (!l.wocheSchonGenutzt && Uhrzeit.zwischen (Uhrzeit.um 19 30) (Uhrzeit.um 21 0) t))

/-- Liegt der Tag im Zeitraum von `von` bis `bis` (MMTT, beide eingeschlossen; 1. Mai ist 501)? -/
def imZeitraum (d : Datum) (von bis : Nat) : Bool :=
  decide (von ≤ d.monat * 100 + d.tag ∧ d.monat * 100 + d.tag ≤ bis)

/-- § 3 Abs 4: der Teil des Jahres bis zum ersten Samstag nach Ostern (Ostersonntag plus sechs Tage). -/
def bisErstenSamstagNachOstern (d : Datum) : Bool :=
  decide (d.toTag ≤ ARG.Feiertage.osterTag d.jahr + 6)

/-- Samstag: § 3 Abs 1 bis 5 und § 4 Abs 2. Beginn 6.00 Uhr, Bäckerei 5.30 Uhr (Abs 2). Ende 17.00 Uhr; 18.00 Uhr in den
    Gemeinden des Abs 4 (Sommersaison 15. Mai bis 30. September, 27. Dezember bis zum ersten Samstag nach Ostern) und in den letzten vier Samstagen
    vor dem 24. Dezember (Abs 5, aus dem Datum: 26. November bis 23. Dezember). Naturblumen, Süßwaren, Obst am Krankenhaus: Abs 1 gilt nicht (Abs 3), es gelten nur die
    Abs 4 und 5 bis 18.00 Uhr. Camping in Betrieb: § 4 Abs 2 erlaubt bis
    20.00 Uhr an Werktagen (Lesart: auch am Samstag). -/
def samstag (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if !(gilt stichtag) || bundesTag stichtag then Wertung.offen
  else
    let inListe := l.gemeindeListe
      && (saisonSommer stichtag || imZeitraum stichtag 1227 1231 || bisErstenSamstagNachOstern stichtag)
    let achtzehn := inListe || imZeitraum stichtag 1126 1223
    if l.art == .campingBadeplatz && l.inBetrieb && l.warenImKatalog then ausgabe (Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) t)
    else match l.art with
    | .naturblumenObst | .suesswaren =>
        if achtzehn then ausgabe (Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) t) else Wertung.offen
    | _ =>
      let beginn := if l.art == .baeckerei then Uhrzeit.um 5 30 else Uhrzeit.um 6 0
      let ende := if achtzehn then Uhrzeit.um 18 0 else Uhrzeit.um 17 0
      ausgabe (Uhrzeit.zwischen beginn ende t)

/-- Offenhalten nach dieser Verordnung. Sonn- und Feiertage regelt sie nicht (Ergebnis `offen`); die Eingabe
    `Lage` trägt die Tatsachen, das Datum ist der Stichtag, die Uhrzeit ist der Zeitpunkt. -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6 then Wertung.offen
  else if stichtag.wochentag == 5 then samstag l stichtag t
  else moFr l stichtag t

/-! ## Verordnung und Bundesrecht -/

/-- Darf zu dieser Zeit offen sein? Verbindet die Verordnung mit dem ÖZG (`OeZG.Landesverbund`). `ware` ist die Ware
    im Sinn des ÖZG (§ 6), `alteGrenzenGelten` die Lesart, ob die Grenzen der Verordnung seit 2008 fortbinden. -/
def darfOffenSein (l : Lage) (ware : OeZG.Offenhaltezeiten.Ware) (alteGrenzenGelten : Wertung) (stichtag : Datum)
    (t : Uhrzeit) : Wertung :=
  let v := offenhalten l stichtag t
  let feierSo := ARG.Feiertage.istFeiertag stichtag || stichtag.wochentag == 6
  let sonntagsVerordnung :=
    feierSo && (!(Datum.le ⟨2026, 7, 4⟩ stichtag) || Uhrzeit.zwischen (Uhrzeit.um 7 0) (Uhrzeit.um 18 0) t)
  let weg := OeZG.Landesverbund.verbinde v sonntagsVerordnung (OeZG.Landesverbund.bundesAntwort ware stichtag t)
  let ausgenommen := stichtag.wochentag == 5 && (l.art == .suesswaren || l.art == .naturblumenObst)
  let grenze := !feierSo && !bundesTag stichtag && !ausgenommen && Datum.le ⟨2008, 1, 1⟩ stichtag
  let fort := if v != .ja && grenze then Wertung.nein else weg
  match alteGrenzenGelten with
  | .ja => fort
  | .nein => weg
  | .offen => if fort = weg then fort else Wertung.offen

/-! ## Beispiele und Sätze -/

/-- Ein allgemeiner Laden, am Montag, dem 21. Dezember 2026, nicht Feiertag, nicht in der Liste. -/
def beispielLaden : Lage :=
  { art := .allgemein, gemeindeListe := false, sommerzeit := false,
    inBetrieb := false, wocheSchonGenutzt := true, warenImKatalog := true }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 20. Juni 2026. -/
def samstagJuni : Datum := ⟨2026, 6, 20⟩

/-- Donnerstag, 24. Dezember 2026. -/
def heiligabend : Datum := ⟨2026, 12, 24⟩

/-- **Beispiel (Obergrenze unter der Woche):** Montag 19.30 Uhr ist erlaubt; bei genutzter Woche ist 19.31 Uhr `offen`. -/
theorem werktag_1930 : offenhalten beispielLaden montag (Uhrzeit.um 19 30) = Wertung.ja := by decide

theorem werktag_1931_offen : offenhalten beispielLaden montag (Uhrzeit.um 19 31) = Wertung.offen := by decide

/-- **Satz (Schweigen ist nicht nein):** Die Verordnung gibt nie `nein` aus; was sie nicht erlaubt, bleibt `offen`. -/
theorem vbg_verordnung_nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten samstag moFr
  dsimp only
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split)
    <;> first | decide | (unfold ausgabe; split <;> decide)

/-- **Beispiel (Bäckerei am frühen Morgen):** Mo bis Fr ab 5.30 Uhr; 5.29 Uhr ist `offen`. -/
example : offenhalten { beispielLaden with art := .baeckerei } montag (Uhrzeit.um 5 30) = Wertung.ja := by decide

example : offenhalten { beispielLaden with art := .baeckerei } montag (Uhrzeit.um 5 29) = Wertung.offen := by decide

example : offenhalten beispielLaden montag (Uhrzeit.um 5 59) = Wertung.offen := by decide

/-- **Beispiel (Campingplatz):** 20.00 Uhr nur, wenn der Platz in Betrieb ist. -/
example : offenhalten { beispielLaden with art := .campingBadeplatz, inBetrieb := true } montag (Uhrzeit.um 20 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with art := .campingBadeplatz } montag (Uhrzeit.um 20 0) = Wertung.offen := by
  decide

/-- **Beispiel (letzte vier Samstage):** Samstag, 28. November 2026, bis 18.00 Uhr; am 21. November nicht. -/
example : offenhalten beispielLaden ⟨2026, 11, 28⟩ (Uhrzeit.um 18 0) = Wertung.ja := by decide

example : offenhalten beispielLaden ⟨2026, 11, 21⟩ (Uhrzeit.um 18 0) = Wertung.offen := by decide

/-- **Beispiel (Wochenausnahme):** Ist die Woche noch frei, ist 20.00 Uhr am Montag erlaubt, sonst `offen`. -/
example : offenhalten { beispielLaden with wocheSchonGenutzt := false } montag (Uhrzeit.um 20 0) = Wertung.ja := by decide

example : offenhalten beispielLaden montag (Uhrzeit.um 20 0) = Wertung.offen := by decide

/-- **Beispiel (Samstag):** 17.30 Uhr ist in der Sommersaison in einer Gemeinde der Liste erlaubt, 17.30 Uhr sonst `offen`. -/
example : offenhalten { beispielLaden with gemeindeListe := true } samstagJuni (Uhrzeit.um 17 30) = Wertung.ja := by decide

example : offenhalten beispielLaden samstagJuni (Uhrzeit.um 17 30) = Wertung.offen := by decide

/-- **Beispiel (Sonntag):** Die Verordnung regelt den Sonntag nicht. -/
example : offenhalten beispielLaden ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (24. Dezember):** Ein Werktag, aber § 5 überlässt den Tag dem Bundesrecht. -/
example : offenhalten beispielLaden heiligabend (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (vor der Stammfassung):** Am 1. Juli 2003 sagt das Modell nichts. -/
example : offenhalten beispielLaden ⟨2003, 7, 1⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (Waren):** Ein anderes Geschäft auf dem Badeplatz bleibt bei 19.30 Uhr. -/
example : offenhalten { beispielLaden with art := .campingBadeplatz, inBetrieb := true, warenImKatalog := false }
    montag (Uhrzeit.um 20 0) = Wertung.offen := by decide

/-- **Beispiel (Ostern):** Samstag, 11. April 2026 (erster Samstag nach Ostern) in einer Gemeinde der Liste bis 18.00
    Uhr, am 18. April nicht. -/
example : offenhalten { beispielLaden with gemeindeListe := true } ⟨2026, 4, 11⟩ (Uhrzeit.um 18 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with gemeindeListe := true } ⟨2026, 4, 18⟩ (Uhrzeit.um 18 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiele (Saisongrenzen der Liste, § 3 Abs 4):** 14. Mai 2022 und 1. Oktober 2022 nicht, 15. Mai 2021 und
    30. September 2023 ja. -/
example : offenhalten { beispielLaden with gemeindeListe := true } ⟨2022, 5, 14⟩ (Uhrzeit.um 18 0)
    = Wertung.offen := by decide +kernel

example : offenhalten { beispielLaden with gemeindeListe := true } ⟨2021, 5, 15⟩ (Uhrzeit.um 18 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with gemeindeListe := true } ⟨2023, 9, 30⟩ (Uhrzeit.um 18 0) = Wertung.ja := by
  decide +kernel

example : offenhalten { beispielLaden with gemeindeListe := true } ⟨2022, 10, 1⟩ (Uhrzeit.um 18 0)
    = Wertung.offen := by decide +kernel

/-- **Beispiele (letzte vier Samstage):** 25. November 2023 nicht, 26. November 2022 ja. -/
example : offenhalten beispielLaden ⟨2023, 11, 25⟩ (Uhrzeit.um 18 0) = Wertung.offen := by decide +kernel

example : offenhalten beispielLaden ⟨2022, 11, 26⟩ (Uhrzeit.um 18 0) = Wertung.ja := by decide +kernel

/-- **Beispiele (verbunden):** Montag 22.00 Uhr ist nein, 20.00 Uhr bei genutzter Woche je nach Lesart. -/
example : darfOffenSein beispielLaden .allgemein .offen montag (Uhrzeit.um 22 0) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein .offen montag (Uhrzeit.um 20 15) = Wertung.offen := by decide +kernel

example : darfOffenSein beispielLaden .allgemein .ja montag (Uhrzeit.um 20 15) = Wertung.nein := by decide +kernel

example : darfOffenSein beispielLaden .allgemein .nein montag (Uhrzeit.um 20 15) = Wertung.ja := by decide +kernel

example : darfOffenSein beispielLaden .allgemein .offen montag (Uhrzeit.um 19 30) = Wertung.ja := by decide +kernel

/-- **Beispiele (Samstag):** 17.30 Uhr offen, 19.00 Uhr nein; Süßwaren sind von der 17-Uhr-Grenze ausgenommen. -/
example : darfOffenSein beispielLaden .allgemein .offen samstagJuni (Uhrzeit.um 17 30) = Wertung.offen := by
  decide +kernel

example : darfOffenSein beispielLaden .allgemein .offen samstagJuni (Uhrzeit.um 19 0) = Wertung.nein := by
  decide +kernel

example : darfOffenSein { beispielLaden with art := .suesswaren } .suesswaren .ja samstagJuni (Uhrzeit.um 17 30)
    = Wertung.ja := by decide +kernel

/-- **Beispiele (Sonntag):** 10.00 Uhr offen (Sonntagsverordnung), 20.00 Uhr nein. -/
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide +kernel

example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 12, 20⟩ (Uhrzeit.um 20 0) = Wertung.nein := by
  decide +kernel

/-- **Beispiele (24. Dezember, § 5):** 14.00 Uhr ja, 14.01 Uhr nein. -/
example : darfOffenSein beispielLaden .allgemein .offen heiligabend (Uhrzeit.um 14 0) = Wertung.ja := by
  decide +kernel

example : darfOffenSein beispielLaden .allgemein .offen heiligabend (Uhrzeit.um 14 1) = Wertung.nein := by
  decide +kernel

/-- **Beispiel (vor 2008):** Montag 20.00 Uhr bleibt ohne Antwort. -/
example : darfOffenSein beispielLaden .allgemein .ja ⟨2007, 6, 4⟩ (Uhrzeit.um 20 0) = Wertung.offen := by
  decide +kernel

/-! ## Grenztabellen

Je Zeitfenster aus dem Wortlaut: erste und letzte Minute erlaubt, die Minute davor und danach nicht. Je Saison der
erste und letzte Tag und der Tag daneben; je Voraussetzung ein Fall, in dem sie fehlt. -/

/-- Grenzprobe eines Zeitfensters: `von` und `bis` sind erlaubt, `davor` und `danach` nicht. -/
def musterFensterFestgestellt (l : Lage) (d : Datum) (davor von bis danach : Uhrzeit) : Bool :=
  offenhalten l d von == Wertung.ja && offenhalten l d bis == Wertung.ja && offenhalten l d davor != Wertung.ja
    && offenhalten l d danach != Wertung.ja

example : musterFensterFestgestellt beispielLaden ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 19 30)
    (Uhrzeit.um 19 31) = true := by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2003, 8, 4⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 19 30) (Uhrzeit.um
    19 31) = true := by decide +kernel
example : offenhalten beispielLaden ⟨2003, 7, 28⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .baeckerei } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 29) (Uhrzeit.um 5 30)
    (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .suesswaren } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 20 30) (Uhrzeit.um 20 31) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .campingBadeplatz, inBetrieb := true } ⟨2026, 12, 21⟩
    (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .campingBadeplatz } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59) (Uhrzeit.um
    6 0) (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .campingBadeplatz, inBetrieb := true, warenImKatalog := false }
    ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true, sommerzeit := true } ⟨2026, 12, 21⟩ (Uhrzeit.um
    5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with sommerzeit := true } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 19 30) (Uhrzeit.um 19 31) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with wocheSchonGenutzt := false } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 59)
    (Uhrzeit.um 6 0) (Uhrzeit.um 21 0) (Uhrzeit.um 21 1) = true := by decide +kernel
example : offenhalten { beispielLaden with wocheSchonGenutzt := false } ⟨2026, 12, 24⟩ (Uhrzeit.um 10 0) ≠
    Wertung.ja := by decide +kernel
example : offenhalten beispielLaden ⟨2026, 12, 31⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2026, 10, 10⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 17 0)
    (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .baeckerei } ⟨2026, 10, 10⟩ (Uhrzeit.um 5 29) (Uhrzeit.um 5 30)
    (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2022, 11, 26⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 18 0)
    (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2023, 12, 23⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 18 0)
    (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt beispielLaden ⟨2023, 11, 25⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 17 0)
    (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2021, 5, 15⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2026, 6, 20⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2026, 8, 29⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2023, 9, 30⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2025, 12, 27⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2026, 1, 10⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2026, 4, 11⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2022, 5, 14⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2022, 10, 1⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with gemeindeListe := true } ⟨2026, 4, 18⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6
    0) (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .suesswaren } ⟨2026, 12, 19⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0)
    (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with art := .suesswaren } ⟨2026, 10, 10⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja :=
    by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .naturblumenObst } ⟨2026, 12, 19⟩ (Uhrzeit.um 5 59) (Uhrzeit.um
    6 0) (Uhrzeit.um 18 0) (Uhrzeit.um 18 1) = true := by decide +kernel
example : offenhalten { beispielLaden with art := .naturblumenObst } ⟨2026, 10, 10⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja
    := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .campingBadeplatz, inBetrieb := true } ⟨2026, 10, 10⟩
    (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) (Uhrzeit.um 20 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .campingBadeplatz } ⟨2026, 10, 10⟩ (Uhrzeit.um 5 59) (Uhrzeit.um
    6 0) (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true := by decide +kernel
example : musterFensterFestgestellt { beispielLaden with art := .campingBadeplatz, inBetrieb := true, warenImKatalog := false }
    ⟨2026, 10, 10⟩ (Uhrzeit.um 5 59) (Uhrzeit.um 6 0) (Uhrzeit.um 17 0) (Uhrzeit.um 17 1) = true :=
    by decide +kernel
example : offenhalten beispielLaden ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) ≠ Wertung.ja := by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2026, 7, 5⟩ (Uhrzeit.um 7 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2026, 7, 5⟩ (Uhrzeit.um 18 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2026, 7, 5⟩ (Uhrzeit.um 6 59) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2026, 7, 5⟩ (Uhrzeit.um 18 1) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2026, 6, 28⟩ (Uhrzeit.um 22 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein { beispielLaden with art := .suesswaren } .allgemein .ja ⟨2026, 10, 10⟩ (Uhrzeit.um 17 30) =
    Wertung.ja := by decide +kernel
example : darfOffenSein { beispielLaden with art := .naturblumenObst } .allgemein .ja ⟨2026, 10, 10⟩ (Uhrzeit.um 17
    30) = Wertung.ja := by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2026, 12, 24⟩ (Uhrzeit.um 13 0) = Wertung.ja :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2026, 7, 5⟩ (Uhrzeit.um 7 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2026, 7, 5⟩ (Uhrzeit.um 18 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2026, 7, 5⟩ (Uhrzeit.um 6 59) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2026, 7, 5⟩ (Uhrzeit.um 18 1) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2026, 6, 28⟩ (Uhrzeit.um 22 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein { beispielLaden with art := .suesswaren } .allgemein .nein ⟨2026, 10, 10⟩ (Uhrzeit.um 17 30)
    = Wertung.ja := by decide +kernel
example : darfOffenSein { beispielLaden with art := .naturblumenObst } .allgemein .nein ⟨2026, 10, 10⟩ (Uhrzeit.um
    17 30) = Wertung.ja := by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2026, 12, 24⟩ (Uhrzeit.um 13 0) = Wertung.ja :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 7, 5⟩ (Uhrzeit.um 7 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 7, 5⟩ (Uhrzeit.um 18 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 7, 5⟩ (Uhrzeit.um 6 59) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 7, 5⟩ (Uhrzeit.um 18 1) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 6, 28⟩ (Uhrzeit.um 22 0) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein { beispielLaden with art := .suesswaren } .allgemein .offen ⟨2026, 10, 10⟩ (Uhrzeit.um 17
    30) = Wertung.ja := by decide +kernel
example : darfOffenSein { beispielLaden with art := .naturblumenObst } .allgemein .offen ⟨2026, 10, 10⟩ (Uhrzeit.um
    17 30) = Wertung.ja := by decide +kernel
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 12, 24⟩ (Uhrzeit.um 13 0) = Wertung.ja :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2026, 10, 10⟩ (Uhrzeit.um 17 30) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2026, 10, 10⟩ (Uhrzeit.um 17 30) = Wertung.ja :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .offen ⟨2026, 10, 10⟩ (Uhrzeit.um 17 30) = Wertung.offen :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2008, 1, 7⟩ (Uhrzeit.um 20 15) = Wertung.nein :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .nein ⟨2008, 1, 7⟩ (Uhrzeit.um 20 15) = Wertung.ja :=
    by decide +kernel
example : darfOffenSein beispielLaden .allgemein .ja ⟨2007, 12, 17⟩ (Uhrzeit.um 20 15) = Wertung.offen :=
    by decide +kernel

/-- Beispiele: vor der Verordnung und an einem Samstag, dem 24. Dezember, sagt sie nichts. -/
example : offenhalten beispielLaden ⟨2003, 7, 26⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

example : offenhalten beispielLaden ⟨2022, 12, 24⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide +kernel

/-- Beispiel: 2. Jänner 2008, die erste Werktagsprobe nach der Neufassung des ÖZG. -/
example : darfOffenSein beispielLaden .allgemein .ja ⟨2008, 1, 2⟩ (Uhrzeit.um 20 15) = Wertung.nein := by
  decide +kernel

end AustrianLawLean.VbgOeffnV
