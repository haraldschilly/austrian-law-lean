import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Gebäudenummerierung: Nummern, Wohnungsbezeichnung, Beitrag, Strafen

Keine Rechtsauskunft. Siehe README.

Gesetz: Tiroler Gesetz über die Bezeichnung von Verkehrsflächen und die Nummerierung von Gebäuden (Gesetzesnummer 20000171,
RIS, Landesrecht Tirol), Fassung in Kraft am 1. Jänner 2027. Dokumentnummern der hier modellierten Stellen:
Fassung: § 4 (`LTI40049604`), § 5 (`LTI40049605`), § 9 (`LTI40049606`), seit 17. November 2023. Früher: § 4 `LTI40046980` (31. Dezember 2021 bis
16. November 2023) und `LTI40043285` (1. Jänner 2020 bis 30. Dezember 2021, ohne Abs 7 und 8); § 9 `LTI40046984` (31. Dezember 2021 bis
16. November 2023) und `LTI40039733` (1. Mai 2017 bis 30. Dezember 2021, ohne lit b und c). In der Fassung 2021 bis 2023 (`LTI40046980`) erfassten § 4 Abs 7 und 8 nur
Wohnungen, und Abs 8 hatte keinen zweiten Satz; ‚sonstige Nutzungseinheiten‘ und die Aufforderung der Gemeinde (§ 9 Abs 1 lit c, zweiter
Teil) gibt es erst seit 17. November 2023.

Zitate (wörtlich, gekürzt):
* **§ 4 Abs 1:** „Nebengebäude, wie Garagen, Gartenhäuser und dergleichen, sowie sonstige Gebäude, deren Bezeichnung auf Grund ihres
  Verwendungszweckes nicht erforderlich ist, sind nicht zu bezeichnen.“
* **§ 4 Abs 3 Satz 2:** „fortlaufend ungerade Nummern“ (auf der einen Seite), „fortlaufend gerade Nummern“ (auf der anderen Seite),
  beginnend mit der Nummer eins bzw. zwei.
* **§ 4 Abs 8 Satz 1:** „binnen einem Monat ab Kenntlichmachung der Gemeinde mitzuteilen“.
* **§ 5 Abs 5:** „höchstens kostendeckenden Beitrag“.
* **§ 9 Abs 1:** „mit einer Geldstrafe bis zu 720,- Euro zu bestrafen“.

Annahmen (Lesarten, im Modell ausdrücklich):
* **§ 4 Abs 1 (Pflicht):** Die Gemeinde „hat“ zu bezeichnen. Ob ein Gebäude unter die Ausnahme für Verwendungszweck fällt, ist eine
  Wertung des Aufrufers (`bezeichnungErforderlich`). Die Ausnahme für Nebengebäude ist eine Tatsache (`nebengebaeude`).
* **§ 4 Abs 3 (Seiten):** Das Modell zählt die Gebäude einer Seite in der Reihenfolge, die die Eingabe `k` angibt (von 1 an).
  Das Zählen nach der Lage und die Plätze (eigene Reihe nach Lage) sind nicht modelliert.
* **§ 4 Abs 8 (Mitteilungsfrist):** Die Pflicht besteht nur, wenn die Gemeinde die Bezeichnung durch Verordnung nach Abs 7 vorgeschrieben
  hat; die Kenntlichmachung nimmt der Eigentümer vor (Abs 7). Der Tag der Kenntlichmachung zählt nicht mit; das rechnerische Ende ist der Tag
  des Folgemonats mit derselben Zahl (Klemmregel aus `Datum.plusMonate`). Das Landesgesetz sagt nichts zu freien Tagen. Art 5 EuFrÜb
  verlängert gesetzliche Fristen des Verwaltungsrechts, vor deren Ablauf eine Handlung vorzunehmen ist, auf den nächsten Werktag
  (Art 1 Abs 1); ob daneben oder statt dessen § 33 Abs 2 AVG gilt, ist offen. Beide Regeln verschieben; wo sie auseinandergehen
  (24. Dezember, Karfreitag), ist das Ergebnis `offen` (`Grundlagen.Fristende.rechtzeitigAvgOderArt5`).
* **§ 9 Abs 1 lit b und c (Stichtag):** Beide Tatbestände gibt es erst seit 31. Dezember 2021 (Fassung `LTI40046984`). Die Pflicht
  nach lit c beruht auf der Kenntlichmachung und der Frist des § 4 Abs 8; ob die Frist versäumt ist, ist eine Eingabe (`versaeumt`).
* **Strafbarkeit:** Neben dem Tatbestand braucht es Strafmündigkeit (§ 4 Abs 1 VStG: erst ab dem Tag nach dem 14. Geburtstag) und
  ein Verschulden (§ 5 VStG, Eingabe). Rechtfertigung, Zurechnungsfähigkeit und Verjährung sind nicht geprüft.
* **§ 9 (Fassungen vor 1. Mai 2017):** Nicht gelesen; das Ergebnis ist dort `offen`, nicht `nein`.

## Nicht modelliert

* § 4 Abs 1 Satz 3 (jeder Gebäudeteil mit selbständigem Eingang erhält eine Nummer).
* § 9 Abs 1 lit b: ob der in der Verordnung bestimmte Zeitpunkt der Kenntlichmachung verstrichen ist (`strafbar` setzt das voraus).
* § 4 Abs 2 (Reihenfolge nach der Errichtung) und Abs 4 (anderes System durch Verordnung): Verwaltungsermessen, keine Rechnung.
* § 4 Abs 5 (Buchstabenzusatz), Abs 6 (Umnummerierung), Abs 7 (Verordnung über die Bezeichnung von Wohnungen): Ermessen oder Verordnungsinhalt.
* § 5 Abs 1 bis 4 (Anbringung der Nummernschilder, Mitteilung, Duldung): ohne Frist; § 2 Abs 3 gilt sinngemäß.
* § 6 (Erneuerung, Austausch, Entfernung): Abs 3 gibt dem Eigentümer ein Entfernungsrecht mit unverzüglicher Anzeigepflicht, nicht modelliert. § 7 (Verständigung der Behörden, Vermessungsamt, Finanzamt): Pflichten ohne Frist.
* § 9 Abs 1 lit c, zweiter Teil (Aufforderung der Gemeinde nach § 4 Abs 8 Satz 2), und die Verordnung nach § 4 Abs 7 als Voraussetzung der Kenntlichmachung (lit b, lit c): nicht modelliert; `versaeumt` und `verordnung` sind die Eingaben dafür. Die Kenntlichmachung selbst und ihr Zeitpunkt sind keine Eingabe des Modells (die Frist beginnt mit der Eingabe `kenntlich`).
* Vorbehaltene Nummern (§ 4 Abs 3 letzter Satz), die Reihe für Plätze nach Lage und die Voraussetzung einer benannten Verkehrsfläche (§ 4 Abs 3 Satz 1): nicht modelliert; `seitenNummer` setzt eine benannte Verkehrsfläche mit fortlaufender Reihe voraus.
* § 9 Abs 2 (Zufluss der Geldstrafe an die Gemeinde) und die Verwaltungsstrafverfahren nach dem VStG (Verjährung, Strafbemessung):
  nicht in diesem Modul; die Obergrenze gilt „bis zu“.

## Rechtsprechung

Keine Treffer in den RIS-Suchen vom 1. Jänner 2027 (Lvwg, Vwgh; Stichworte Hausnummer, Straßentafel, Gebäudenummerierung). Es ist kein Rechtssatz zugeschrieben.

## Geltungsbeginn

Die Regeln gelten für die Fassung in Kraft am 1. Jänner 2027. Die Nummernreihen nach § 4 Abs 3 sind in den Fassungen 2020 und 2023 gleich,
die Wohnungsregeln nach § 4 Abs 7 und 8 seit 31. Dezember 2021, die Strafobergrenze von 720 Euro seit 1. Mai 2017.

Keine Rechtsauskunft. Siehe README.

## Stellen

* @key 20000171/p4@LTI40049604/abs1/satz1
* @key 20000171/p4@LTI40049604/abs1/satz2
* @nicht-modelliert 20000171/p4@LTI40049604/abs1/satz3: Nummer je Gebäudeteil mit eigenem Eingang: nicht gerechnet.
* @key 20000171/p4@LTI40049604/abs1/satz4
* @nicht-modelliert 20000171/p4@LTI40049604/abs2/satz1: Reihenfolge nach der Errichtung: keine Rechnung.
* @nicht-modelliert 20000171/p4@LTI40049604/abs2/satz2: Reihenfolge nach der Errichtung: keine Rechnung.
* @nicht-modelliert 20000171/p4@LTI40049604/abs3/satz1: Ausgangspunkt benannte Verkehrsfläche: wird von `seitenNummer` vorausgesetzt.
* @key 20000171/p4@LTI40049604/abs3/satz2
* @nicht-modelliert 20000171/p4@LTI40049604/abs3/satz3: Plätze und vorbehaltene Nummern: nicht gerechnet; Folge: dort passt `seitenNummer` nicht.
* @nicht-modelliert 20000171/p4@LTI40049604/abs3/satz4: Plätze und vorbehaltene Nummern: nicht gerechnet; Folge: dort passt `seitenNummer` nicht.
* @nicht-modelliert 20000171/p4@LTI40049604/abs4: Anderes System durch Verordnung: Ermessen der Gemeinde.
* @nicht-modelliert 20000171/p4@LTI40049604/abs5/satz1: Ziffern und Buchstabenzusatz: keine Rechnung.
* @nicht-modelliert 20000171/p4@LTI40049604/abs5/satz2: Ziffern und Buchstabenzusatz: keine Rechnung.
* @nicht-modelliert 20000171/p4@LTI40049604/abs6/satz1: Umnummerierung: Ermessen und Erforderlichkeit, nicht gerechnet.
* @nicht-modelliert 20000171/p4@LTI40049604/abs6/satz2: Umnummerierung: Ermessen und Erforderlichkeit, nicht gerechnet.
* @nicht-modelliert 20000171/p4@LTI40049604/abs6/satz3: Umnummerierung: Ermessen und Erforderlichkeit, nicht gerechnet.
* @nicht-modelliert 20000171/p4@LTI40049604/abs7/satz1: Verordnung der Gemeinde: Eingabe `verordnung`; ihr Inhalt (Art, Zeitpunkt) ist nicht gelesen.
* @nicht-modelliert 20000171/p4@LTI40049604/abs7/satz2: Verordnung der Gemeinde: Eingabe `verordnung`; ihr Inhalt (Art, Zeitpunkt) ist nicht gelesen.
* @key 20000171/p4@LTI40049604/abs8/satz1
* @nicht-modelliert 20000171/p4@LTI40049604/abs8/satz2: Planliche Darstellung unverzüglich auf Aufforderung: nicht gerechnet; Folge: dazu gibt es kein Ergebnis.
* @nicht-modelliert 20000171/p5/abs1: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @nicht-modelliert 20000171/p5/abs2/satz1: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @nicht-modelliert 20000171/p5/abs2/satz2: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @nicht-modelliert 20000171/p5/abs3: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @nicht-modelliert 20000171/p5/abs4/satz1: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @nicht-modelliert 20000171/p5/abs4/satz2: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @nicht-modelliert 20000171/p5/abs4/satz3: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @nicht-modelliert 20000171/p5/abs4/satz4: Anbringung, Inhalt und Duldung der Nummernschilder: ohne Frist und Zahl gerechnet.
* @key 20000171/p5/abs5/satz1
* @nicht-modelliert 20000171/p5/abs5/satz2: Vorschreibung mit Bescheid: Verfahren, nicht gerechnet.
* @nicht-modelliert 20000171/p5/abs6: Verordnung über die Gestaltung: Inhalt nicht gelesen.
* @key 20000171/p9/abs1/satz1
* @key 20000171/p9/abs1/lita
* @key 20000171/p9/abs1/litb
* @key 20000171/p9/abs1/litc
* @key 20000171/p9/abs1/s1
* @nicht-modelliert 20000171/p9/abs2: Zufluss der Geldstrafe an die Gemeinde: ändert kein Ergebnis.
-/

namespace AustrianLawLean.TirolStrassenNum.Nummerierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 4 Abs 1 (Satz 1 und Satz 4): Gebäude sind zu bezeichnen. Nebengebäude und sonstige Gebäude, deren Bezeichnung nach dem Verwendungszweck nicht
    erforderlich ist, sind nicht zu bezeichnen: dann `nein`. Sonst gilt die Wertung des Aufrufers. -/
def nummerPflicht (nebengebaeude : Bool) (bezeichnungErforderlich : Wertung) : Wertung :=
  if nebengebaeude then .nein else bezeichnungErforderlich

/-- Die Seite einer Verkehrsfläche, für die § 4 Abs 3 Satz 2 eine eigene Nummernreihe vorsieht. -/
inductive Seite where
  /-- Die eine Seite: ungerade Nummern. -/
  | ungerade
  /-- Die andere Seite: gerade Nummern. -/
  | gerade

/-- § 4 Abs 3 Satz 2: Auf der einen Seite fortlaufend ungerade, auf der anderen fortlaufend gerade Nummern, beginnend mit 1 bzw. 2.
    Vorbehaltene Nummern (letzter Satz des Absatzes) und die Reihe nach Lage für Plätze sind nicht erfasst.
    `k` ist der Platz des Gebäudes auf seiner Seite, von 1 an gezählt. -/
def seitenNummer : Seite → Nat → Nat
  | .ungerade, k => 2 * k - 1
  | .gerade, k => 2 * k

/-- Bloße Entfaltung der Definition (ausgewiesen). -/
theorem seitenNummer_ungerade (k : Nat) : seitenNummer .ungerade k = 2 * k - 1 := rfl

/-- Bloße Entfaltung der Definition (ausgewiesen). -/
theorem seitenNummer_gerade (k : Nat) : seitenNummer .gerade k = 2 * k := rfl

/-- Eine ungerade Nummer ist ungerade (für jeden Platz von 1 an). -/
theorem seitenNummer_ungerade_odd (k : Nat) (hk : 1 ≤ k) : seitenNummer .ungerade k % 2 = 1 := by
  rw [seitenNummer_ungerade]
  omega

/-- Eine gerade Nummer ist gerade. -/
theorem seitenNummer_gerade_even (k : Nat) : seitenNummer .gerade k % 2 = 0 := by
  rw [seitenNummer_gerade]
  omega

/-- Gebäude auf verschiedenen Seiten bekommen nie dieselbe Nummer. -/
theorem seiten_nummern_verschieden (a b : Nat) (ha : 1 ≤ a) :
    seitenNummer .ungerade a ≠ seitenNummer .gerade b := by
  rw [seitenNummer_ungerade, seitenNummer_gerade]
  omega

/-- Auf der ungeraden Seite ist die Zuordnung Platz zu Nummer umkehrbar: keine ungerade Nummer wird zweimal vergeben. (Für die gerade Seite
    gilt dasselbe mit `2 * k`; der Satz ist hier nicht eigens bewiesen.) -/
theorem seitenNummer_ungerade_injektiv (a b : Nat)
    (h : seitenNummer .ungerade a = seitenNummer .ungerade b) : a = b := by
  rw [seitenNummer_ungerade, seitenNummer_ungerade] at h
  omega

example : seitenNummer .ungerade 1 = 1 := rfl
example : seitenNummer .ungerade 3 = 5 := rfl
example : seitenNummer .gerade 1 = 2 := rfl
example : seitenNummer .gerade 3 = 6 := rfl

/-- Die Fassung der Tatbestände seit 1. Mai 2017 (`LTI40039733`); davor ist sie nicht gelesen. -/
def fassungAb2017 : Datum := ⟨2017, 5, 1⟩

/-- Lit b und c gibt es seit 31. Dezember 2021 (`LTI40046984`); die Fassung 2017 bis 2021 hat sie nicht. Die Mitteilungspflicht nach
    § 4 Abs 8 gibt es seit diesem Tag ebenfalls; vorher wird ihre Frist nicht berechnet. -/
def wohnungsStichtag : Datum := ⟨2021, 12, 31⟩

/-- Das Ende der Mitteilungsfrist des § 4 Abs 8: ein Monat nach der Kenntlichmachung (Tag nicht mitgezählt, Klemmregel aus
    `Datum.plusMonate`), auf den nächsten Werktag verschoben nach Art 5 EuFrÜb bzw. § 33 Abs 2 AVG. Wo beide auseinandergehen, ist es ein
    Ende zwischen zwei Tagen. -/
def mitteilungsEnde (kenntlich : Datum) : Ende :=
  endeAvgOderArt5 (kenntlich.plusMonate 1)

/-- § 4 Abs 8 Satz 1: Die Mitteilung ist rechtzeitig (`ja`), wenn sie bis zum Ende nach beiden Verschiebungsregeln kommt, verspätet
    (`nein`) danach nach beiden, sonst `offen`. Vor 31. Dezember 2021 (keine Pflicht) ist das Ergebnis `offen`. `kenntlich` ist der Tag, an dem der Eigentümer die Bezeichnung angebracht hat. -/
def mitteilungRechtzeitig (kenntlich mitteilung : Datum) : Wertung :=
  if Datum.lt kenntlich wohnungsStichtag then .offen
  else rechtzeitigAvgOderArt5 (kenntlich.plusMonate 1) mitteilung

/-- Kenntlichmachung am 15. April 2027: der rechnerische Tag ist Samstag, 15. Mai 2027; über Sonntag und Pfingstmontag verschiebt sich das
    Ende auf Dienstag, 18. Mai. -/
example : mitteilungRechtzeitig ⟨2027, 4, 15⟩ ⟨2027, 5, 18⟩ = .ja := by decide +kernel
example : mitteilungRechtzeitig ⟨2027, 4, 15⟩ ⟨2027, 5, 19⟩ = .nein := by decide +kernel

/-- Ende am 24. Dezember 2027: § 33 Abs 2 AVG verschiebt auf den 27., Art 5 EuFrÜb nicht. Dazwischen ist es offen. -/
example : mitteilungRechtzeitig ⟨2027, 11, 24⟩ ⟨2027, 12, 24⟩ = .ja := by decide +kernel
example : mitteilungRechtzeitig ⟨2027, 11, 24⟩ ⟨2027, 12, 27⟩ = .offen := by decide +kernel
example : mitteilungRechtzeitig ⟨2027, 11, 24⟩ ⟨2027, 12, 28⟩ = .nein := by decide +kernel

/-- § 5 Abs 5: Der Beitrag für Herstellung und Anbringung eines Nummernschildes ist höchstens kostendeckend (Beträge in Cent). Ein
    Beitrag setzt eine Verordnung der Gemeinde voraus (nicht geprüft). -/
def beitragHoechstens (kostenCent beitragCent : Nat) : Bool :=
  decide (beitragCent ≤ kostenCent)

example : beitragHoechstens 12000 12000 = true := by decide
example : beitragHoechstens 12000 12001 = false := by decide

/-- Die Tatbestände des § 9 Abs 1. Lit a: Straßentafeln und Nummernschilder beschädigen, unbefugt entfernen oder verstellen;
    lit b: Kenntlichmachung der Wohnung trotz Verordnung nach § 4 Abs 7 unterlassen; lit c: Mitteilung nach § 4 Abs 8 nicht
    rechtzeitig. -/
inductive Tat where
  /-- § 9 Abs 1 lit a: beschädigt, unbefugt entfernt oder verstellt (dass das Entfernen unbefugt war, setzt der Aufrufer voraus; § 3
      Abs 2 und § 6 Abs 3 geben Befugnisse). -/
  | straßentafelOderNummernschild
  /-- § 9 Abs 1 lit b. -/
  | wohnungNichtKenntlich
  /-- § 9 Abs 1 lit c. -/
  | mitteilungNicht

/-- § 9 Abs 1: Ist die Person strafbar? Tatbestand zum Tatzeitpunkt, Strafmündigkeit (`geboren`, § 4 Abs 1 VStG) und Verschulden
    (`verschulden`, § 5 VStG). `verordnung`: die Verordnung nach § 4 Abs 7 ist erlassen (Tatsache;
    ohne sie gibt es weder die Pflicht zur Kenntlichmachung noch die zur Mitteilung).
    `versaeumt`: die Mitteilungsfrist des § 4 Abs 8 ist versäumt (Wertung des Aufrufers). Vor 1. Mai 2017 ist das `offen`. -/
def strafbar (verordnung : Bool) (versaeumt : Wertung) (tatzeit : Datum) (tat : Tat) (geboren : Datum) (verschulden : Wertung) :
    Wertung :=
  if !Datum.le fassungAb2017 tatzeit then .offen
  else if !Datum.vollendetNachAblauf geboren tatzeit 14 then .nein
  else Wertung.und verschulden (match tat with
    | .straßentafelOderNummernschild => .ja
    | .wohnungNichtKenntlich =>
        if verordnung && Datum.le wohnungsStichtag tatzeit then .ja else .nein
    | .mitteilungNicht =>
        if Datum.lt tatzeit wohnungsStichtag || !verordnung then .nein else versaeumt)

/-- Kinder unter 14 Jahren sind nicht strafbar (am 14. Geburtstag noch nicht), und ohne Verschulden auch Erwachsene nicht. -/
example : strafbar false .nein ⟨2026, 5, 15⟩ .straßentafelOderNummernschild ⟨2012, 5, 15⟩ .ja = .nein ∧
    strafbar false .nein ⟨2026, 5, 16⟩ .straßentafelOderNummernschild ⟨2012, 5, 15⟩ .ja = .ja ∧
    strafbar false .nein ⟨2026, 5, 16⟩ .straßentafelOderNummernschild ⟨1980, 1, 1⟩ .nein = .nein ∧
    strafbar false .nein ⟨2026, 5, 16⟩ .straßentafelOderNummernschild ⟨1980, 1, 1⟩ .offen = .offen := by decide

/-- § 9 Abs 1: „mit einer Geldstrafe bis zu 720,- Euro“, Obergrenze in Cent (seit 1. Mai 2017 unverändert). -/
def strafObergrenzeCent : Nat := 72000

def strafeZulaessig (betragCent : Nat) : Bool :=
  decide (betragCent ≤ strafObergrenzeCent)

example : strafeZulaessig 72000 = true := by decide
example : strafeZulaessig 72001 = false := by decide

/-- Lit a gilt auch vor dem Stichtag der Wohnungsregeln (Lesart: Fassung ab 2017). -/
example : strafbar false .nein ⟨2018, 6, 1⟩ .straßentafelOderNummernschild ⟨1980, 1, 1⟩ .ja = .ja := by decide

/-- Lit b vor dem 31. Dezember 2021: nicht strafbar, auch bei Verordnung (die Fassung 2017 bis 2021 hat keine lit b). -/
example : strafbar true .nein ⟨2020, 6, 1⟩ .wohnungNichtKenntlich ⟨1980, 1, 1⟩ .ja = .nein := by decide

/-- Lit b nach dem Stichtag ohne Verordnung: nicht strafbar. -/
example : strafbar false .nein ⟨2023, 6, 1⟩ .wohnungNichtKenntlich ⟨1980, 1, 1⟩ .ja = .nein := by decide

/-- Lit b nach dem Stichtag mit Verordnung: strafbar. -/
example : strafbar true .nein ⟨2023, 6, 1⟩ .wohnungNichtKenntlich ⟨1980, 1, 1⟩ .ja = .ja := by decide

/-- Lit c nach dem Stichtag: die Versäumnis der Frist ist die Eingabe; ist sie offen, ist es offen. -/
example : strafbar true .offen ⟨2023, 6, 1⟩ .mitteilungNicht ⟨1980, 1, 1⟩ .ja = .offen := by decide

/-- Lit c ohne Verordnung nach § 4 Abs 7: nicht strafbar. -/
example : strafbar false .ja ⟨2023, 6, 1⟩ .mitteilungNicht ⟨1980, 1, 1⟩ .ja = .nein := by decide

/-- Vor 1. Mai 2017 ist nichts gelesen: `offen`, nicht `nein`. -/
example : strafbar true .nein ⟨2010, 6, 1⟩ .wohnungNichtKenntlich ⟨1980, 1, 1⟩ .ja = .offen := by decide

/-- Grenzfall Stichtag: am 30. Dezember 2021 gibt es lit b noch nicht, am 31. Dezember 2021 schon. -/
example : strafbar true .nein ⟨2021, 12, 30⟩ .wohnungNichtKenntlich ⟨1980, 1, 1⟩ .ja = .nein := by decide

example : strafbar true .nein ⟨2021, 12, 31⟩ .wohnungNichtKenntlich ⟨1980, 1, 1⟩ .ja = .ja := by decide

/-- Grenzfall Fassung: am 30. April 2017 ist nichts gelesen, am 1. Mai 2017 gilt die Fassung `LTI40039733`. -/
example : strafbar false .nein ⟨2017, 4, 30⟩ .straßentafelOderNummernschild ⟨1980, 1, 1⟩ .ja = .offen := by decide

example : strafbar false .nein ⟨2017, 5, 1⟩ .straßentafelOderNummernschild ⟨1980, 1, 1⟩ .ja = .ja := by decide

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: keine bekannt.
-/

/-- Nebengebäude, Monatsfrist und Beginn der Wohnungsregeln. -/
example : nummerPflicht true .ja = .nein ∧
    nummerPflicht false .ja = .ja ∧
    nummerPflicht false .offen = .offen ∧
    (mitteilungsEnde ⟨2027, 3, 1⟩).rechtzeitig (⟨2027, 4, 1⟩ : Datum).toTag = .ja ∧
    (mitteilungsEnde ⟨2027, 3, 1⟩).rechtzeitig (⟨2027, 4, 2⟩ : Datum).toTag = .nein ∧
    mitteilungRechtzeitig ⟨2021, 12, 30⟩ ⟨2022, 1, 3⟩ = .offen ∧
    mitteilungRechtzeitig ⟨2021, 12, 31⟩ ⟨2022, 1, 3⟩ = .ja ∧
    strafbar true .ja ⟨2020, 6, 1⟩ .mitteilungNicht ⟨1980, 1, 1⟩ .ja = .nein ∧
    strafbar true .ja ⟨2021, 12, 31⟩ .mitteilungNicht ⟨1980, 1, 1⟩ .ja = .ja := by
  decide +kernel

end AustrianLawLean.TirolStrassenNum.Nummerierung
