import AustrianLawLean.Grundlagen.Datum

/-!
# Strafrahmen der Verwaltungsstrafen im Lebensmittelrecht (§ 90 LMSVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Lebensmittelsicherheits- und Verbraucherschutzgesetz (LMSVG,
Gesetzesnummer 20004546): § 90 (`NOR40279514`, ab 1. September 2026, BGBl. I Nr. 75/2026). Alle Fassungen von § 90 im RIS (gelesen, Beträge und Mindeststrafe verglichen):
`NOR40279514` (ab 1. 9. 2026), `NOR40259021` (1. 1. 2024 bis 31. 8. 2026), `NOR40240893` (1. 1. 2022 bis 31. 12. 2023, BGBl. I Nr. 256/2021), alle drei mit dem Strafrahmen von heute
(zwischen ihnen ändern sich nur Verweise in Abs 3 Z 2, Abs 4 Z 1 und Abs 4 Z 5); `NOR40192363` (25. 4. 2017 bis 31. 12. 2021, BGBl. I Nr. 51/2017), `NOR40175754` (1. 1. 2016 bis 24. 4. 2017), `NOR40163943`
(12. 8. 2014 bis 31. 12. 2015) und `NOR40153561` (7. 8. 2013 bis 11. 8. 2014, BGBl. I Nr. 171/2013), alle vier mit demselben Rahmen (50 000 und 100 000 Euro, Mindeststrafe 700 und 4000 Euro, Abs 5 und 6 wie heute). Vor dem 7. 8. 2013 galt
eine andere Fassung (`NOR40122351`, Höchstbeträge 20 000 und 40 000 Euro); sie ist **nicht** modelliert. § 95 Abs 20 LMSVG (`NOR40279515`): „Auf strafbare Handlungen, die vor dem Inkrafttreten der § 81 Abs. 3 und § 90 Abs. 1 bis 4 in der Fassung
des Bundesgesetzes BGBl. I Nr. 171/2013 begangen worden sind, sind die gerichtlichen Strafbestimmungen und die Verwaltungsstrafbestimmungen in der Fassung des Bundesgesetzes BGBl. I Nr. 80/2013 anzuwenden“ (das ist die Fassung vor dem 7. 8. 2013; sie
ist hier nicht modelliert). Zur Änderung am 1. 1. 2022 steht in § 95 keine Übergangsbestimmung (Volltextsuche nach „§ 90“ in § 95: nur Abs 20, 36 und 40).
Eine kundgemachte Fassung ab 1. Jänner 2027 gibt es nicht (Abfrage mit `--datum 2027-01-02`: dieselbe Dokumentnummer).
Zu VStG § 1 Abs 2 (`NOR40147705`) siehe `Befunde`; zur Verjährung und Zuständigkeit `LMSVG/Verfolgung.lean`.

Zitate:
* **§ 90 Abs 1 LMSVG (Schluss, geltende Fassung):** „[…] in Verkehr bringt, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit
  der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Vorschriften einer strengeren Strafe unterliegt, eine Verwaltungsübertretung
  und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 35 000 Euro, im Wiederholungsfall bis zu 70 000 Euro, im Fall der
  Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen.“ Wortgleich in den Abs 2, 3 und 4 (dort mit anderen Tatbeständen).
* **§ 90 Abs 5 LMSVG:** „Wer der Bestimmung des § 8 Abs. 1 zuwiderhandelt, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden strafbaren Handlung bildet oder nach anderen Vorschriften einer strengeren Strafe unterliegt, eine Verwaltungsübertretung und ist
  von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 10 000 Euro, im Wiederholungsfall bis zu 20 000 Euro, im Fall der Uneinbringlichkeit mit
  Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen.“
* **§ 90 Abs 6 LMSVG (Schluss):** „[…] begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren
  Handlung bildet oder nach anderen Vorschriften einer strengeren Strafe unterliegt, eine Verwaltungsübertretung und ist von der
  Bezirksverwaltungsbehörde mit Geldstrafe bis zu 20 000 Euro, im Wiederholungsfall mit Geldstrafe bis zu 40 000 Euro zu bestrafen.“
* **§ 90 Abs 1 LMSVG in der Fassung bis 31. 12. 2021 (Schluss, Abs 1 mit Mindeststrafe):** „[…] mit Geldstrafe bis zu 50 000 Euro, im Wiederholungsfall bis zu
  100 000 Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen. Bei vorsätzlichen Verstößen gegen Z 1
  und 2, die in Kenntnis der Rechtwidrigkeit des Handelns begangen werden, ist, sofern die Folgen der Übertretung nicht unbedeutend sind, eine
  Geldstrafe in der Höhe von zumindest 700 Euro, bei Wiederholung von 4000 Euro festzusetzen. Im Fall der Uneinbringlichkeit ist eine
  Ersatzfreiheitsstrafe bis zu sechs Wochen festzusetzen.“ (In Abs 2 gleichlautend, aber nur „gegen Z 1“.)
* **VStG § 1 Abs 2:** „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn, dass das zur Zeit der Entscheidung geltende Recht in
  seiner Gesamtauswirkung für den Täter günstiger wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §90" --gericht Vwgh` (35 Treffer, mit Text; die Rechtssätze zu Verschulden, Tatort, Spruch gelesen, alle 35 Texte nach „Wiederholung“, „Mindeststrafe“,
„günstiger“ durchsucht: keine Aussage zum Wiederholungsfall, zur Mindeststrafe oder zur Günstigkeit bei § 90 LMSVG) und `ris.py judikatur "VStG §5 Abs1a" --gericht Vwgh`.
* **VwGH Ra 2018/10/0085 (28. 5. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2018100085.L01`): „§ 90 Abs. 1 LMSVG 2006 enthält weder eine Bestimmung über das
  Verschulden, noch gehört zum Tatbestand des Inverkehrbringens von Lebensmitteln, die für den menschlichen Verzehr ungeeignet sind, der Eintritt eines
  Schadens oder einer Gefahr; es handelt sich somit um ein so genanntes Ungehorsamsdelikt. Eine Fahrlässigkeit des Bestraften wäre somit (nur) dann
  nicht anzunehmen, hätte er glaubhaft gemacht, dass ihn an der Verletzung der Verwaltungsvorschrift kein Verschulden trifft“. Das Modell stellt das als
  Typ dar: Ob Verschulden vorliegt, ist nicht berechnet; das Ergebnis `Fahrlaessigkeit.ohneWeiteresAnzunehmen` ist der Ausgangspunkt (siehe `LMSVG/Verfolgung.lean`).
* **Zeit der Entscheidung bei Beschwerde (Issue #247: Modell korrigiert, Gegenlinie als Spannung 2):** Seit BGBl. I Nr. 33/2013 lautet VStG § 1 Abs 2 „zur Zeit der Entscheidung“ (`NOR40147705`);
  davor „zur Zeit der Fällung des Bescheides in erster Instanz“ (NOR12063083, Fassung 1. 6. 2012).
  * **VwGH Ra 2019/11/0017 (21. 5. 2019), Beschluss** (`ECLI:AT:VWGH:2019:RA2019110017.L00`, RIS `JWT_2019110017_20190521L00`, Rn 10): „Die bis zur letztgenannten Novelle erfolgte Einschränkung des Günstigkeitsprinzips auf das zur Zeit der Fällung des Bescheides in erster Instanz geltende Recht ist weggefallen (vgl. die Erläuterungen 2009 Blg. NR XXIV. GP, Seite 18, sowie VwGH 21.11.2014, Ra 2014/02/0051), sodass auch das im Zeitpunkt der Rechtsmittelentscheidung günstigere Recht beachtlich ist.“ Rn 11: Als günstigeres Recht war die im Zeitpunkt der Erlassung des angefochtenen Erkenntnisses geltende Strafnorm maßgebend.
  * **VwGH (verstärkter Senat) Ra 2021/03/0328 (27. 6. 2022), Beschluss** (`JWT_2021030328_20220627L00`, Rn 20): Es komme „einerseits auf die zum Tatzeitpunkt in Kraft befindlichen Verwaltungsvorschriften an, andererseits auf jene Strafsanktionsnormen, die im Entscheidungszeitpunkt der Behörde bzw. - im Fall einer Beschwerde - des Verwaltungsgerichtes in Geltung stehen“.
  * **VwGH Ra 2023/03/0103 (21. 8. 2023), Beschluss** (`JWT_2023030103_20230821L00`, Rn 18 und 21; Rechtssätze `ECLI:AT:VWGH:2023:RA2023030103.L01` bis `.L03`): Rn 18 gibt Ra 2019/11/0017 dahin wieder, dass „auch das im Zeitpunkt der Rechtsmittelentscheidung (konkret: der Entscheidung des Verwaltungsgerichtes) günstigere Recht beachtlich ist“. Im Fall selbst blieb die Strafbarkeit aufrecht und die Strafdrohung wurde verschärft; das VwG hat daher zu Recht die Strafnorm der Tatzeit angewendet: „Weil somit das zum Entscheidungszeitpunkt geltende Recht in seiner Gesamtauswirkung für den Täter nicht günstiger, sondern […] sogar ungünstiger war, hat das VwG seinem Erkenntnis zutreffend die zur Tatzeit geltende Strafnorm […] zu Grunde gelegt.“ (L03). Das ist der Vergleich nach Abs 2, nicht die Wahl des Zeitpunkts.
  * **Gegenlinie** (Spannung 2): VwGH Ra 2019/03/0009 (21. 5. 2019), Rn 25 (`ECLI:AT:VWGH:2019:RA2019030009.L04`, `.L00`), und Ra 2019/06/0280 (14. 7. 2022), Rechtssatz `ECLI:AT:VWGH:2022:RA2019060280.L02`: „Im Zuge des Verfahrens vor den Verwaltungsgerichten eingetretene Änderungen der Rechtslage sind im Bereich des Verwaltungsstrafrechts nicht erheblich“. Ra 2019/03/0009 Rn 25 nennt „die Fällung der verwaltungsbehördlichen Entscheidung iSd § 1 Abs. 2 leg. cit.“ und betrifft eine Änderung des § 5 VStG, die „keine Änderung hinsichtlich der Strafe bewirkt“; zu § 90 LMSVG sagt keine dieser Entscheidungen etwas.
* **VwGH Ra 2022/10/0087 (29. 7. 2022), Rechtssatz** (`ECLI:AT:VWGH:2022:RA2022100087.L01`) zu § 5 Abs 1a VStG: Ein Verschulden soll nach den
  Gesetzesmaterialien nicht anzunehmen sein, wenn der Verantwortliche nachweist, dass er eine qualitätsgesicherte Organisation eingerichtet und geführt
  hat; der VwGH hält dazu fest, dass es „eine authentische Interpretation der maßgeblichen Norm im Wege bloß von Gesetzesmaterialien nicht gibt“. Das
  Modell zieht daraus keine Folge (Lesart offen, siehe Spannung 1).
* **VwGH Ra 2020/10/0076 (3. 11. 2021), Rechtssatz** (`ECLI:AT:VWGH:2021:RA2020100076.L01`): Es bedarf „zufolge § 44a Z 1 VStG bereits im Spruch der Anführung
  aller wesentlichen Tatbestandsmerkmale“; wird ein wesentliches Tatbestandselement im Spruch unterlassen, kann dies nicht durch die Begründung ersetzt
  werden. Das Modell berührt das nicht (kein Spruchmodell); der Satz grenzt ab, was der Strafrahmen *nicht* leistet.

## Befunde

* **Der Rahmen hat sich am 1. 1. 2022 gesenkt und die Mindeststrafe ist entfallen (`rahmen_stichtag_2022`):** Für Abs 1 bis 4 gelten bis 31. 12. 2021
  höchstens 50 000 Euro (100 000 im Wiederholungsfall), ab 1. 1. 2022 höchstens 35 000 (70 000). Die Mindeststrafe von 700 (4000) Euro bei vorsätzlichen
  Verstößen gegen Abs 1 Z 1 und 2 sowie Abs 2 Z 1 gibt es seitdem nicht mehr.
* **Die Mindeststrafe braucht drei Dinge zugleich (`mindeststrafe_dreifach`):** Vorsatz in Kenntnis der Rechtswidrigkeit, nicht unbedeutende Folgen und
  einen Tatbestand des Abs 1 Z 1, 2 oder Abs 2 Z 1; fehlt eines, gilt keine Mindeststrafe.
* **Altes Recht ist nie günstiger (`neuesRecht_immer_guenstiger`):** Für Taten ab dem 7. 8. 2013 vor dem 1. 1. 2022, über die erst ab 2022 entschieden wird,
  ist der Rahmen von 2022 bei Abs 1 bis 4 günstiger (niedrigerer Höchstbetrag, keine Mindeststrafe), bei Abs 5 und 6 gleich (dort hat sich nichts geändert, es gilt das Recht der Tatzeit); nach
  VStG § 1 Abs 2 gilt bei Abs 1 bis 4 der Rahmen von 2022 (ausgewiesen als Lesart der „Gesamtauswirkung“, Annahme 3; „Zeit der Entscheidung“ ist bei einer Beschwerde der Tag der Entscheidung des Verwaltungsgerichts, Annahme 6 und `anwendbarNachBeschwerde`).
* **Abs 6 nennt keine Ersatzfreiheitsstrafe (`ersatzfreiheitsstrafe_abs6`):** Abs 1 bis 5 nennen „bis zu sechs Wochen“; Abs 6 schweigt dazu. VStG § 16 Abs 2 (`NOR12063098`, gelesen): „Die Ersatzfreiheitsstrafe darf das Höchstmaß
  der für die Verwaltungsübertretung angedrohten Freiheitsstrafe und, wenn keine Freiheitsstrafe angedroht und nicht anderes bestimmt ist, zwei Wochen nicht übersteigen. Eine Ersatzfreiheitsstrafe von mehr als sechs Wochen ist nicht zulässig.“ Für Abs 6
  folgt daraus nach dem Wortlaut die Grenze von zwei Wochen (Lesart: Abs 6 „bestimmt nichts anderes“; `ersatzfreiheitsstrafeMaxWochenNachVStG`). `ersatzfreiheitsstrafeMaxWochen` bleibt bei „in § 90 nicht angeordnet“.
* **Eine gerichtliche Strafe verdrängt die Verwaltungsstrafe (`gericht_verdraengt`):** Ist die Tat gerichtlich strafbar oder unterliegt sie einer strengeren
  Strafe nach anderen Vorschriften, ist nach § 90 nicht zu bestrafen.

## Spannungen

### Spannung 1: Wiederholungsfall und Fahrlässigkeitsvermutung

**Art:** Lücke.
**Wortlaut:** „im Wiederholungsfall bis zu 70 000 Euro“ (Abs 1 bis 4); das LMSVG sagt nicht, was ein Wiederholungsfall ist. VStG § 5 Abs 1a („Abs. 1 zweiter Satz gilt nicht, wenn die Verwaltungsübertretung mit einer Geldstrafe von über 50 000 Euro bedroht ist“)
ist in `LMSVG/Verfolgung.lean` gelesen und dort als Spannung 2 behandelt (zwei Lesarten von „bedroht“).
**Rechtsprechung:** Zum Wiederholungsfall in § 90 LMSVG wurde kein Rechtssatz gefunden.
**Modell:** `wiederholung` ist ein Parameter (Annahme 2).

### Spannung 2: Welche Entscheidung zählt bei § 1 Abs 2 VStG, wenn ein Verwaltungsgericht entscheidet (Issue #247)

**Art:** Gerichte

**Wortlaut:** VStG § 1 Abs 2: „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn, dass das zur Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre.“ (`NOR40147705`; bis 2013 stand dort „zur Zeit der Fällung des Bescheides in erster Instanz“, `NOR12063083`)

**Rechtsprechung:** VwGH (verstärkter Senat) Ra 2021/03/0328, 27. 6. 2022, Rn 20: es komme auf die Strafsanktionsnormen an, „die im Entscheidungszeitpunkt der Behörde bzw. - im Fall einer Beschwerde - des Verwaltungsgerichtes in Geltung stehen“; ebenso Ra 2019/11/0017, 21. 5. 2019, Rn 10 („auch das im Zeitpunkt der Rechtsmittelentscheidung günstigere Recht beachtlich“). Dagegen Ra 2019/03/0009, 21. 5. 2019, Rn 25: „bis zur Fällung der verwaltungsbehördlichen Entscheidung“, „Im Zuge des verwaltungsgerichtlichen Verfahrens eingetretene Änderungen der Rechtslage sind im Bereich des Verwaltungsstrafrechts aber nicht erheblich“ (so auch Ra 2019/06/0280, 14. 7. 2022, Rechtssatz `.L02`, ohne Bezug auf die Novelle 2013).

**Modell:** Das Modell folgt dem Wortlaut seit 2013 und den Entscheidungen, die ausdrücklich auf die Entscheidung des Verwaltungsgerichts abstellen: Bei einer Beschwerde zählt der Tag der Entscheidung des Verwaltungsgerichts (`massgebenderTag`, `anwendbarNachBeschwerde`). Der Unterschied am Beispiel: Tat 15. 6. 2021, Straferkenntnis 20. 12. 2021, Beschwerdeentscheidung 9. 12. 2026 (`beispiel_beschwerde`): mit der Entscheidung der Behörde Rahmen 700 bis 50 000 Euro, mit der des Verwaltungsgerichts 0 bis 35 000 Euro. Die Gegenlinie ist nicht als eigene Lesart modelliert; zur Frage, ob die Behörde oder das Verwaltungsgericht den Rahmen bei bereits abgeschlossenem Straferkenntnis neu bestimmt, gibt es keine weitere Entscheidung zu § 90 LMSVG.

## Annahmen

(1) Beträge in Cent als `Nat`. (2) „Im Wiederholungsfall“ ist ein Parameter; das LMSVG definiert ihn nicht. (3) Günstigkeit „in der Gesamtauswirkung“ heißt im
Modell: Der neue Rahmen hat weder höheren Höchst- noch höheren Mindestbetrag (Dominanz); Fälle, in denen ein Rahmen niedrigeren Höchst-, aber höheren
Mindestbetrag hat, bleiben `nichtVergleichbar` (Lesart; keine Rechtsprechung gelesen). (4) Die Geldstrafe in Euro kann beliebig im Rahmen liegen; wie sie
zu bemessen ist (VStG § 19), ist nicht modelliert. (5) Fassungsstichtag für die Entscheidung: 9. 12. 2026; was später in Kraft tritt, ist nicht kundgemacht. (6) „Zur Zeit der Entscheidung“ (VStG § 1 Abs 2) ist bei einer Beschwerde der Tag der Entscheidung des Verwaltungsgerichts, sonst der Tag der Entscheidung der Behörde (VwGH verstärkter Senat Ra 2021/03/0328 Rn 20; Ra 2019/11/0017 Rn 10; Ra 2023/03/0103 Rn 18; Issue #247, Gegenlinie siehe Spannung 2). Ob die Strafbarkeit aufrecht bleibt (Unwerturteil), prüft das Modell nicht; es vergleicht nur die Rahmen von § 90 (Ra 2023/03/0103, Rn 21).

## Nicht modelliert

* Die Tatbestände selbst (Abs 1 bis 6 im Einzelnen; Verweise auf §§ 8, 9, 10, 17, 21, 22, 36 Abs 7, 38, 47, 52, 58, 59, 73, 74 und auf Verordnungen).
* Strafbemessung (VStG § 19), Ersatzfreiheitsstrafe nach VStG § 16, Geldstrafe in Raten, Strafverfügung und Anonymverfügung (`VStG/Strafverfahren.lean`).
* Die Fassung vor dem 7. 8. 2013 (Höchstbeträge 20 000 und 40 000 Euro; § 95 Abs 20 ordnet sie für Taten vor dem 7. 8. 2013 an).
* Das Strafrecht der Gerichte (§§ 81 bis 87: `LMSVG/Gerichtlich.lean`, soweit modelliert).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Strafrahmen

open AustrianLawLean.Grundlagen

/-- Die Fassungen des § 90, die das Modell unterscheidet. -/
inductive Fassung where
  /-- 7. 8. 2013 bis 31. 12. 2021: Höchstbeträge 50 000 und 100 000 Euro, Mindeststrafen in Abs 1 Z 1 und 2 und Abs 2 Z 1. -/
  | bis2021
  /-- Ab 1. 1. 2022: Höchstbeträge 35 000 und 70 000 Euro, keine Mindeststrafe. -/
  | ab2022
  deriving DecidableEq, Repr

/-- Die Fassung, die am Tag `d` galt. Vor dem 7. 8. 2013 ist die Fassung nicht modelliert (`none`), nicht „es gibt keine“. -/
def fassungAm (d : Datum) : Option Fassung :=
  if Datum.lt d ⟨2013, 8, 7⟩ then none
  else if Datum.lt d ⟨2022, 1, 1⟩ then some .bis2021
  else some .ab2022

/-- Die Tatbestandsgruppen des § 90 mit gleichem Strafrahmen. -/
inductive Tatbestand where
  /-- Abs 1 Z 1 und 2: Lebensmittel ungeeignet, irreführend oder krankheitsbezogen, wertgemindert, verfälscht (bis 2021 mit Mindeststrafe). -/
  | abs1Lebensmittel
  /-- Abs 1 Z 3 bis 6: Gebrauchsgegenstände und kosmetische Mittel. -/
  | abs1Sonstige
  /-- Abs 2 Z 1: Bewerben von Lebensmitteln mit irreführenden oder krankheitsbezogenen Angaben (bis 2021 mit Mindeststrafe). -/
  | abs2Lebensmittel
  /-- Abs 2 Z 2 und 3: Bewerben von Gebrauchsgegenständen und kosmetischen Mitteln. -/
  | abs2Sonstige
  /-- Abs 3: Zuwiderhandeln gegen Rechtsakte der Union, Verordnungen, Übergangsrecht. -/
  | abs3
  /-- Abs 4: Pflichten und Anordnungen. -/
  | abs4
  /-- Abs 5: § 8 Abs 1 (Meldung von Lebensmitteln für spezielle Gruppen). -/
  | abs5
  /-- Abs 6: beauftragte amtliche Tierärzte und Fachassistenten. -/
  | abs6
  deriving DecidableEq, Repr

/-- Der Rahmen einer Geldstrafe in Cent. `von = 0` heißt: keine Mindeststrafe. -/
structure Rahmen where
  von : Nat
  bis : Nat
  deriving DecidableEq, Repr

/-- Der Höchstbetrag in Cent (Abs 1 bis 6, beide Fassungen). `wiederholung`: „im Wiederholungsfall“. -/
def hoechststrafeCent (f : Fassung) (t : Tatbestand) (wiederholung : Bool) : Nat :=
  match t with
  | .abs5 => if wiederholung then 2_000_000 else 1_000_000
  | .abs6 => if wiederholung then 4_000_000 else 2_000_000
  | _ =>
    match f with
    | .bis2021 => if wiederholung then 10_000_000 else 5_000_000
    | .ab2022 => if wiederholung then 7_000_000 else 3_500_000

/-- Ob die Mindeststrafe der Fassung bis 2021 für diesen Tatbestand überhaupt vorgesehen ist (Abs 1 Z 1 und 2, Abs 2 Z 1). -/
def hatMindeststrafe : Fassung → Tatbestand → Bool
  | .bis2021, .abs1Lebensmittel => true
  | .bis2021, .abs2Lebensmittel => true
  | _, _ => false

/-- Der Mindestbetrag in Cent. Nur wenn die Fassung eine Mindeststrafe kennt, der Verstoß vorsätzlich und in Kenntnis der Rechtswidrigkeit begangen wurde
    und die Folgen nicht unbedeutend sind, 700 Euro, bei Wiederholung 4000 Euro; sonst 0. -/
def mindeststrafeCent (f : Fassung) (t : Tatbestand) (vorsatzInKenntnis folgenNichtUnbedeutend wiederholung : Bool) : Nat :=
  if hatMindeststrafe f t && vorsatzInKenntnis && folgenNichtUnbedeutend then
    (if wiederholung then 400_000 else 70_000)
  else 0

/-- Der Strafrahmen einer Geldstrafe. -/
def rahmen (f : Fassung) (t : Tatbestand) (vorsatzInKenntnis folgenNichtUnbedeutend wiederholung : Bool) : Rahmen :=
  ⟨mindeststrafeCent f t vorsatzInKenntnis folgenNichtUnbedeutend wiederholung, hoechststrafeCent f t wiederholung⟩

/-- Liegt die Geldstrafe (in Cent) im Rahmen? Beide Grenzen gehören dazu. -/
def Rahmen.enthaelt (r : Rahmen) (cent : Nat) : Bool := decide (r.von ≤ cent) && decide (cent ≤ r.bis)

/-- Höchstmaß der Ersatzfreiheitsstrafe in Wochen, soweit § 90 es nennt (Abs 1 bis 5: sechs Wochen). Abs 6 nennt keines: `none` heißt: in § 90 nicht angeordnet,
    nicht: keine Ersatzfreiheitsstrafe. -/
def ersatzfreiheitsstrafeMaxWochen : Tatbestand → Option Nat
  | .abs6 => none
  | _ => some 6

/-- Höchstmaß der Ersatzfreiheitsstrafe in Wochen mit VStG § 16 Abs 2: Wo § 90 „bis zu sechs Wochen“ nennt, sechs; sonst, weil keine Freiheitsstrafe angedroht und nichts anderes bestimmt ist, zwei Wochen
    (Lesart für Abs 6: Der Absatz „bestimmt nichts anderes“). -/
def ersatzfreiheitsstrafeMaxWochenNachVStG (t : Tatbestand) : Nat :=
  (ersatzfreiheitsstrafeMaxWochen t).getD 2

/-- Ergebnis der Konkurrenzprüfung. -/
inductive Zustaendigkeit where
  /-- Die Bezirksverwaltungsbehörde bestraft nach § 90. -/
  | bezirksverwaltungsbehoerde
  /-- Gerichtlich strafbar oder strengere Strafe nach anderen Vorschriften: Keine Verwaltungsstrafe nach § 90. -/
  | keineStrafeNachParagraph90
  deriving DecidableEq, Repr

/-- § 90 Abs 1 bis 6 („sofern die Tat nicht […]“): Die Verwaltungsstrafe gilt nur, wenn die Tat nicht gerichtlich strafbar ist und nicht nach anderen
    Vorschriften strenger bestraft wird. -/
def zustaendigkeit (gerichtlichStrafbar strengereAndere : Bool) : Zustaendigkeit :=
  if gerichtlichStrafbar || strengereAndere then .keineStrafeNachParagraph90 else .bezirksverwaltungsbehoerde

/-- Ergebnis des Vergleichs zweier Rahmen nach VStG § 1 Abs 2. -/
inductive Vergleich where
  | neuGuenstiger
  | gleich
  | altGuenstiger
  | nichtVergleichbar
  deriving DecidableEq, Repr

/-- VStG § 1 Abs 2 (Lesart, Annahme 3): Der neue Rahmen ist günstiger, wenn Höchst- und Mindestbetrag nicht höher und mindestens einer niedriger ist. -/
def vergleiche (alt neu : Rahmen) : Vergleich :=
  if neu = alt then .gleich
  else if neu.bis ≤ alt.bis && neu.von ≤ alt.von then .neuGuenstiger
  else if alt.bis ≤ neu.bis && alt.von ≤ neu.von then .altGuenstiger
  else .nichtVergleichbar

/-- Welcher Rahmen gilt? Nach VStG § 1 Abs 2 das Recht der Tatzeit, es sei denn, das Recht der Entscheidungszeit ist günstiger; bei `nichtVergleichbar`
    entscheidet das Modell nicht (`offen`). -/
inductive Anwendbar where
  | rechtDerTatzeit (r : Rahmen)
  | rechtDerEntscheidung (r : Rahmen)
  | offen (tatzeit entscheidung : Rahmen)
  deriving DecidableEq, Repr

/-- Der anwendbare Rahmen für eine Tat am Tag `tat`, über die am Tag `entscheidung` entschieden wird. `none`, wenn eine der beiden Fassungen nicht
    modelliert ist (Tat vor dem 7. 8. 2013). -/
def anwendbar (tat entscheidung : Datum) (t : Tatbestand) (vorsatzInKenntnis folgenNichtUnbedeutend wiederholung : Bool) : Option Anwendbar :=
  match fassungAm tat, fassungAm entscheidung with
  | some ft, some fe =>
    let alt := rahmen ft t vorsatzInKenntnis folgenNichtUnbedeutend wiederholung
    let neu := rahmen fe t vorsatzInKenntnis folgenNichtUnbedeutend wiederholung
    match vergleiche alt neu with
    | .neuGuenstiger => some (.rechtDerEntscheidung neu)
    | .gleich => some (.rechtDerTatzeit alt)
    | .altGuenstiger => some (.rechtDerTatzeit alt)
    | .nichtVergleichbar => some (.offen alt neu)
  | _, _ => none

/-- Der für VStG § 1 Abs 2 maßgebende Tag der „Entscheidung“: ohne Beschwerde der Tag der Entscheidung der Behörde, mit Beschwerde der Tag der Entscheidung des
    Verwaltungsgerichts („im Fall einer Beschwerde - des Verwaltungsgerichtes“, VwGH verstärkter Senat Ra 2021/03/0328, Rn 20; Annahme 6). -/
def massgebenderTag (behoerde : Datum) : Option Datum → Datum
  | none => behoerde
  | some verwaltungsgericht => verwaltungsgericht

/-- Wie `anwendbar`, aber mit dem Tag der Entscheidung der Behörde und, falls vorhanden, dem der Entscheidung des Verwaltungsgerichts (Annahme 6). -/
def anwendbarNachBeschwerde (tat behoerde : Datum) (verwaltungsgericht : Option Datum) (t : Tatbestand)
    (vorsatzInKenntnis folgenNichtUnbedeutend wiederholung : Bool) : Option Anwendbar :=
  anwendbar tat (massgebenderTag behoerde verwaltungsgericht) t vorsatzInKenntnis folgenNichtUnbedeutend wiederholung

/-! ## Beispiele und Sätze -/

/-- Nicht-Leerheit und beide Seiten des Stichtags: Der Höchstbetrag für das Inverkehrbringen verdorbener Lebensmittel (Abs 1) am 31. 12. 2021 und am
    1. 1. 2022, ohne und mit Wiederholung. -/
theorem rahmen_stichtag_2022 :
    (fassungAm ⟨2021, 12, 31⟩).map (fun f => hoechststrafeCent f .abs1Lebensmittel false) = some 5_000_000 ∧
    (fassungAm ⟨2022, 1, 1⟩).map (fun f => hoechststrafeCent f .abs1Lebensmittel false) = some 3_500_000 ∧
    (fassungAm ⟨2021, 12, 31⟩).map (fun f => hoechststrafeCent f .abs1Lebensmittel true) = some 10_000_000 ∧
    (fassungAm ⟨2022, 1, 1⟩).map (fun f => hoechststrafeCent f .abs1Lebensmittel true) = some 7_000_000 ∧
    fassungAm ⟨2013, 8, 6⟩ = none ∧ fassungAm ⟨2013, 8, 7⟩ = some .bis2021 := by
  decide

/-- Befund: Die Mindeststrafe der Fassung bis 2021 braucht Tatbestand, Vorsatz in Kenntnis der Rechtswidrigkeit und nicht unbedeutende Folgen; mit allen
    dreien 700 Euro (bei Wiederholung 4000 Euro), mit einer Lücke keine. -/
theorem mindeststrafe_dreifach :
    mindeststrafeCent .bis2021 .abs1Lebensmittel true true false = 70_000 ∧
    mindeststrafeCent .bis2021 .abs1Lebensmittel true true true = 400_000 ∧
    mindeststrafeCent .bis2021 .abs1Lebensmittel false true false = 0 ∧
    mindeststrafeCent .bis2021 .abs1Lebensmittel true false false = 0 ∧
    mindeststrafeCent .bis2021 .abs3 true true false = 0 ∧
    mindeststrafeCent .bis2021 .abs2Sonstige true true false = 0 ∧
    mindeststrafeCent .bis2021 .abs2Lebensmittel true true false = 70_000 ∧
    mindeststrafeCent .ab2022 .abs1Lebensmittel true true true = 0 := by
  decide

/-- Befund (beidseitig an der Grenze): Eine Geldstrafe von 35 000 Euro im Erstfall ist ab 2022 zulässig, 35 000,01 Euro nicht; im Wiederholungsfall 70 000 Euro
    ja, 70 000,01 nein; 699,99 Euro unter der Mindeststrafe bis 2021 nicht, 700 Euro ja. -/
theorem grenzen_beidseitig :
    (rahmen .ab2022 .abs1Lebensmittel false false false).enthaelt 3_500_000 = true ∧
    (rahmen .ab2022 .abs1Lebensmittel false false false).enthaelt 3_500_001 = false ∧
    (rahmen .ab2022 .abs1Lebensmittel false false true).enthaelt 7_000_000 = true ∧
    (rahmen .ab2022 .abs1Lebensmittel false false true).enthaelt 7_000_001 = false ∧
    (rahmen .bis2021 .abs1Lebensmittel true true false).enthaelt 69_999 = false ∧
    (rahmen .bis2021 .abs1Lebensmittel true true false).enthaelt 70_000 = true ∧
    (rahmen .bis2021 .abs1Lebensmittel true true true).enthaelt 399_999 = false ∧
    (rahmen .bis2021 .abs1Lebensmittel true true true).enthaelt 400_000 = true := by
  decide

/-- Befund: Abs 5 und Abs 6 haben in beiden Fassungen denselben Rahmen (10 000 und 20 000, 20 000 und 40 000 Euro). -/
theorem abs5_abs6_unveraendert (w : Bool) :
    hoechststrafeCent .bis2021 .abs5 w = hoechststrafeCent .ab2022 .abs5 w ∧
    hoechststrafeCent .bis2021 .abs6 w = hoechststrafeCent .ab2022 .abs6 w := by
  cases w <;> decide

/-- Befund: Abs 6 nennt keine Ersatzfreiheitsstrafe, die anderen Absätze sechs Wochen; mit VStG § 16 Abs 2 (Lesart) gelten für Abs 6 zwei Wochen. -/
theorem ersatzfreiheitsstrafe_abs6 :
    ersatzfreiheitsstrafeMaxWochen .abs6 = none ∧ ersatzfreiheitsstrafeMaxWochen .abs1Lebensmittel = some 6 ∧
    ersatzfreiheitsstrafeMaxWochen .abs5 = some 6 ∧
    ersatzfreiheitsstrafeMaxWochenNachVStG .abs6 = 2 ∧ ersatzfreiheitsstrafeMaxWochenNachVStG .abs4 = 6 := by
  decide

/-- Befund: Gerichtlich strafbare Taten und Taten mit strengerer Strafe nach anderen Vorschriften werden nicht nach § 90 bestraft. -/
theorem gericht_verdraengt :
    zustaendigkeit false false = .bezirksverwaltungsbehoerde ∧ zustaendigkeit true false = .keineStrafeNachParagraph90 ∧
    zustaendigkeit false true = .keineStrafeNachParagraph90 ∧ zustaendigkeit true true = .keineStrafeNachParagraph90 := by
  decide

/-- Befund (Annahme 3, Lesart): Für jede Tat ab dem 7. 8. 2013 vor 2022, über die ab 2022 entschieden wird, ist das neue Recht in jedem Tatbestand
    günstiger oder gleich; bei „gleich“ gilt das Recht der Tatzeit. Geprüft für alle acht Tatbestandsgruppen und alle Parameter. -/
theorem neuesRecht_immer_guenstiger (t : Tatbestand) (v f w : Bool) :
    vergleiche (rahmen .bis2021 t v f w) (rahmen .ab2022 t v f w) = .neuGuenstiger ∨
    vergleiche (rahmen .bis2021 t v f w) (rahmen .ab2022 t v f w) = .gleich := by
  cases t <;> cases v <;> cases f <;> cases w <;> decide

/-- Beispiel: Tat am 15. 6. 2021 (Inverkehrbringen eines verdorbenen Lebensmittels), vorsätzlich in Kenntnis, schwere Folgen, Erstfall; Entscheidung am
    9. 12. 2026: Es gilt das Recht der Entscheidung, Rahmen 0 bis 35 000 Euro. Wäre über die Tat im Jahr 2021 entschieden worden, 700 bis 50 000 Euro. -/
theorem beispiel_alttat :
    anwendbar ⟨2021, 6, 15⟩ ⟨2026, 12, 9⟩ .abs1Lebensmittel true true false = some (.rechtDerEntscheidung ⟨0, 3_500_000⟩) ∧
    anwendbar ⟨2021, 6, 15⟩ ⟨2021, 11, 1⟩ .abs1Lebensmittel true true false = some (.rechtDerTatzeit ⟨70_000, 5_000_000⟩) ∧
    anwendbar ⟨2013, 8, 6⟩ ⟨2026, 12, 9⟩ .abs1Lebensmittel true true false = none := by
  decide

/-- Beispiel (Issue #247), beidseitig: Tat 15. 6. 2021, Straferkenntnis 20. 12. 2021 (altes Recht), Beschwerdeentscheidung des Verwaltungsgerichts 9. 12. 2026.
    Ohne Beschwerde bliebe es beim Rahmen der Tatzeit (700 bis 50 000 Euro); mit der Entscheidung des Verwaltungsgerichts gilt der günstigere Rahmen von 2022
    (0 bis 35 000 Euro). Eine Tat, deren Straferkenntnis erst 2022 ergeht, ist von der Wahl nicht berührt. -/
theorem beispiel_beschwerde :
    anwendbarNachBeschwerde ⟨2021, 6, 15⟩ ⟨2021, 12, 20⟩ none .abs1Lebensmittel true true false = some (.rechtDerTatzeit ⟨70_000, 5_000_000⟩) ∧
    anwendbarNachBeschwerde ⟨2021, 6, 15⟩ ⟨2021, 12, 20⟩ (some ⟨2026, 12, 9⟩) .abs1Lebensmittel true true false = some (.rechtDerEntscheidung ⟨0, 3_500_000⟩) ∧
    anwendbarNachBeschwerde ⟨2021, 6, 15⟩ ⟨2022, 3, 1⟩ none .abs1Lebensmittel true true false = some (.rechtDerEntscheidung ⟨0, 3_500_000⟩) ∧
    anwendbarNachBeschwerde ⟨2021, 6, 15⟩ ⟨2021, 12, 20⟩ (some ⟨2021, 12, 30⟩) .abs1Lebensmittel true true false = some (.rechtDerTatzeit ⟨70_000, 5_000_000⟩) := by
  decide

end AustrianLawLean.LMSVG.Strafrahmen
