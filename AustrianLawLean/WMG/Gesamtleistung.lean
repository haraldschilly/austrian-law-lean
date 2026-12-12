import AustrianLawLean.WMG.Anrechnung
import AustrianLawLean.WMG.Mietbeihilfe
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiener Mindestsicherung: Fünf-Euro-Schwelle, Mietbeihilfe und Gesamtleistung (§§ 4, 9, 10 WMG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Wiener Mindestsicherungsgesetz (WMG, Gesetzesnummer
20000246) § 4 (`LWI40012397`), § 9 (`LWI40017912`); § 10 (`LWI40017624`) ist in `WMG.Anrechnung` zitiert. Für den Fall, dass das Einkommen den Mindeststandard genau
erreicht, kommt das Wiener Wohnbeihilfegesetz (Gesetzesnummer 20000697, im Modell `WWBG`, in den Materialien „WrWbG“) § 4 (`LWI40017898`)
hinzu. Frühere Fassungen
des § 9 zum Vergleich: `LWI40004561` (Stichtag 1. Oktober 2015) und `LWI40012416` (Stichtage 1. Jänner 2019, 1. Jänner 2022,
1. Juni 2023 und 1. Jänner 2024, jedes Mal dieses Dokument). Die Mindeststandards, die Anrechnung des Einkommens und die Höhe
der Mietbeihilfe stehen in `WMG.Mindeststandards`, `WMG.Anrechnung` und `WMG.Mietbeihilfe`; dieses Modul setzt sie zusammen.

Zitate:
* **§ 4 Abs 2 WMG** (`LWI40012397`): „Ein Anspruch auf Mindestsicherung des Lebensunterhalts und Wohnbedarfs einschließlich Mietbeihilfe
  besteht ab einem errechneten Mindestbetrag von fünf Euro monatlich.“
* **§ 9 Abs 1 und 2 WMG** (`LWI40017912`): „(1) Ein über den Grundbetrag zur Deckung des Wohnbedarfs nach § 8 Abs. 1 hinausgehender Bedarf
  wird an die anspruchsberechtigten Personen als Bedarfsgemeinschaft in Form einer monatlichen Geldleistung (Mietbeihilfe)
  zuerkannt, wenn dieser nachweislich weder durch eigene Mittel noch durch Leistungen Dritter gedeckt werden kann. (2)
  Anspruchsberechtigt sind Bedarfsgemeinschaften, die eine Leistung nach § 8 Abs. 1 erhalten.“
* **§ 4 Abs 1 und Abs 2 Z 1 WWBG** (`LWI40017898`), als Gegenstück: „Wohnbeihilfe darf nur gewährt werden, wenn das Einkommen der
  Haushaltsgemeinschaft den Betrag gemäß Abs. 2 und 3 (Mindesthaushaltseinkommen) erreicht oder übersteigt“; „(2) Das erforderliche
  Mindesthaushaltseinkommen beträgt 1. 100 vH des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz festgelegten Mindeststandards,
  wenn die Haushaltsgemeinschaft aus einer volljährigen Person besteht“. Bei einer alleinstehenden Person scheitert die Wohnbeihilfe
  bei einem Einkommen in Höhe des Mindeststandards also nicht am Mindesthaushaltseinkommen (`einkommenZuNiedrig` in
  `WWBG.Wohnbeihilfe`).
* **Erläuterungen zu § 4 WrWbG** (Wiener Landtag, Beilage Nr. 20/2023, LG-739114-2023; Entwurfsfassung, im RIS-Text des geltenden
  Gesetzes ist der Wortlaut des Abs 1 leicht anders gefasst, nicht gelesen ist, ob die Erläuterungen zur beschlossenen Fassung
  geändert wurden): »Um sicherzustellen, dass künftig Mieterinnen und Mieter entweder nur Leistungen nach dem Wiener
  Mindestsicherungsgesetz oder nur Wohnbeihilfe nach dem Wiener Wohnbeihilfegesetz – WrWbG beziehen, ist die Festlegung eines
  Mindesthaushaltseinkommens, welches sich an den in § 8 Abs. 2 des Wiener Mindestsicherungsgesetzes festgelegten Mindeststandards
  orientiert und diese sogenannten WMS-Richtsätze erreichen bzw. übersteigen muss, erforderlich. Dadurch werden zukünftig
  Ausgleichszulagenbezieherinnen oder Ausgleichszulagenbezieher, die ein Einkommen genau in Höhe des Mindeststandards beziehen,
  statt einer Mietbeihilfe nach dem Wiener Mindestsicherungsgesetz eine Wohnbeihilfe beziehen.« Das ist ein Beleg für die Lesart bei
  Gleichheit; zu § 9 Abs 2 WMG selbst haben die Materialien keine Aussage (die Erläuterungen zur WMG-Novelle sind nicht gefunden).
  Vorsicht: „angerechnetes Einkommen“ (§ 10 WMG) und „Haushaltseinkommen“ (§ 7 WWBG) sind verschieden definiert; die Gleichheit
  `e = ms` ist nur für dieselbe Zahl dasselbe.
* **§ 9 Abs 2 WMG in den früheren Fassungen (`LWI40004561`, `LWI40012416`), Anfang:** „(2) Die Mietbeihilfe ist, bei durch
  unbedenkliche Urkunden nachgewiesenen tatsächlich höheren Kosten der Abdeckung des Wohnbedarfs, bis zur Höhe der Bruttomiete
  zuzuerkennen und wird wie folgt berechnet:“. Einen Satz über die Anspruchsberechtigung enthalten diese Fassungen nicht; mit
  dem Stichtag 1. Juni 2024 liefert das RIS schon den heutigen Abs 2 (`LWI40016851`). Die Novelle ist hier nur aus dieser
  Eingrenzung und aus einer Angabe des Landesverwaltungsgerichts Wien bekannt, das die Fassung „idF. LGBl. Nr. 16/2024“ nennt
  (VGW-141/081/13582/2024, 19. Dezember 2024, `ECLI:AT:LVWGWI:2024:VGW.141.081.13582.2024`); das Landesgesetzblatt selbst ist
  nicht gelesen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt beim VwGH: Norm „WMG §9“ (0 Treffer), „MSG Wr 2010 §9“ (2 Rechtssätze, beide gelesen: Ra 2021/10/0039 zur
Anrechnung von Ersparnissen aus Renten nach dem HOG 2017 als Vermögen, Ra 2018/10/0059 zur Teilung des Ausgangswerts nach
§ 9 Abs 2 Z 2 der früheren Fassung), „MSG Wr 2010 §4 Abs2“ (1 Rechtssatz: Ro 2017/10/0033, Minderjährige in der
Bedarfsgemeinschaft), Suchwort „Mietbeihilfe“ (28 Treffer; die ersten zehn nennen das Wiener Sozialhilfegesetz 1973, die
Wohnbauförderung oder das VwGG). Eine Entscheidung des VwGH zu § 9 Abs 2 in der heutigen Fassung oder zur Fünf-Euro-Schwelle
mit Mietbeihilfe ist nicht gefunden. Abgefragt beim Landesverwaltungsgericht: Norm „WMG §9“ (82 Treffer, 50 Titel gesichtet),
„WMG §9 Abs2“ (8 Treffer aus 2015 bis 2018, alle zu früheren Fassungen, Volltexte nach Stichworten durchsucht), Suchworte
mit dem Satz des § 9 Abs 2 (9 Treffer, Volltexte nach Stichworten durchsucht) und „Mindestbetrag von fünf Euro“ (122 Treffer, zehn Titel gesichtet, ohne Bezug); zum Fenster unter fünf
Euro mit Mietbeihilfe (`offen_gdw`) ist keine Entscheidung gefunden. Die Entscheidung von 2026 ist im RIS unter „MSG Wr 2010
§21“ verschlagwortet und nur über die Suchworte gefunden. Das Landesverwaltungsgericht Wien ist kein Höchstgericht:

* **LVwG Wien VGW-141/086/2746/2026, 3. April 2026** (`ECLI:AT:LVWGWI:2026:VGW.141.086.2746.2026`), zu einem Monat
  (Juli 2025), in dem das Einkommen den Mindeststandard deutlich überstieg: „Da das Einkommen den Richtsatz übersteigt, steht
  dem BF für Juli 2025 keine Leistung zur Deckung des Lebensunterhalts und Wohnbedarfs zu. Dementsprechend besteht auch kein
  Anspruch auf Mietbeihilfe (§ 9 Abs. 2 WMG).“ Das Modell folgt dem Wortlaut des § 9 Abs 2 so, wie ihn diese Entscheidung für
  ein Einkommen über dem Mindeststandard anwendet (`ueber_mindeststandard_nichts`); dass dasselbe gilt, wenn das Einkommen den
  Mindeststandard genau erreicht, ist keine Aussage des Gerichts. Es folgt aus dem Wortlaut (die Leistung nach § 8 Abs 1 ist dann
  null) und wird von § 4 Abs 1 WWBG („erreicht oder übersteigt“) mit den Erläuterungen (Beilage Nr. 20/2023: Bezieher eines Einkommens
  »genau in Höhe des Mindeststandards« sollen »statt einer Mietbeihilfe« Wohnbeihilfe beziehen) gestützt; eine Entscheidung
  dazu ist nicht gefunden.
* **LVwG Wien VGW-141/002/11919/2015, 27. Jänner 2016** (`ECLI:AT:LVWGWI:2016:VGW.141.002.11919.2015`), zur Fassung
  `LWI40004561`: Mit dem angefochtenen Bescheid wurde „die zuletzt mit Bescheid vom 10.3.2014 [richtig: 6.3.2014], Zahl MA 40 –
  SH/2014/181851-001, zuerkannte Leistung mit 30.9.2015 eingestellt und II.) dem BF für den über den Grundbetrag zur Deckung
  des Wohnbedarfs hinausgehenden Bedarf eine Mietbeihilfe für den Zeitraum von 1.10.2015 bis 30.11.2017 in Höhe von monatlich
  € 42,94 zuerkannt“; der Beschwerdeführer bezog „eine Invaliditätspension samt Ausgleichszulage in Höhe des
  Ausgleichszulagenrichtsatzes (= Mindeststandard)“. Das Gericht änderte den Bescheid so ab, „dass die für 1.10.2015 bis
  30.11.2017 zuerkannte Mietbeihilfe monatlich (statt EUR 42,94) EUR 197,63 beträgt“. Streitig war nur die Teilung der
  Obergrenze wegen einer 24-Stunden-Pflegekraft, nicht die Mietbeihilfe ohne Leistung für den Lebensunterhalt.

## Spannungen

### Seit der Novelle setzt die Mietbeihilfe eine Leistung nach § 8 Abs 1 voraus; vorher wurde sie auch ohne sie zuerkannt
**Art:** Novelle

**Wortlaut:** § 9 Abs 2 WMG (`LWI40017912`): „Anspruchsberechtigt sind Bedarfsgemeinschaften, die eine Leistung nach § 8 Abs. 1
erhalten.“ Die früheren Fassungen (`LWI40004561`, `LWI40012416`) hatten keinen solchen Satz.

**Rechtsprechung:** LVwG Wien VGW-141/002/11919/2015, 27. Jänner 2016 (Fassung `LWI40004561`): Die Leistung wurde „mit
30.9.2015 eingestellt“, die Mietbeihilfe „für den Zeitraum von 1.10.2015 bis 30.11.2017“ zuerkannt, vom Gericht auf
„EUR 197,63“ erhöht. LVwG Wien VGW-141/086/2746/2026, 3. April 2026 (heutige Fassung, Einkommen über dem Mindeststandard): „Da
das Einkommen den Richtsatz übersteigt, […] Dementsprechend besteht auch kein Anspruch auf Mietbeihilfe (§ 9 Abs. 2 WMG).“

**Materialien:** Wiener Landtag, Beilage Nr. 20/2023, Erläuterungen zu § 4 WrWbG (Entwurf): Ausgleichszulagenbezieher, »die ein
Einkommen genau in Höhe des Mindeststandards beziehen«, sollen »statt einer Mietbeihilfe nach dem Wiener Mindestsicherungsgesetz eine
Wohnbeihilfe beziehen«; dazu § 4 Abs 1 WWBG (`LWI40017898`): Wohnbeihilfe nur, wenn das Einkommen das Mindesthaushaltseinkommen
„erreicht oder übersteigt“, Abs 2 Z 1: 100 vH des Mindeststandards bei einer volljährigen Person.

**Modell:** Das Modell folgt dem heutigen Wortlaut: Wer keine Leistung nach § 8 Abs 1 bekommt, bekommt keine Mietbeihilfe
(`ueber_mindeststandard_nichts`; für ein Einkommen genau in Höhe des Mindeststandards gestützt auf § 4 Abs 1 WWBG und die
Erläuterungen, nicht auf eine Entscheidung zu § 9 Abs 2 WMG). Der Sprung, den das
erzeugt, steht in `sprung_mietbeihilfe` (fünf Euro mehr Einkommen kosten die ganze Mietbeihilfe).

## Befunde

* **Fünf-Euro-Schwelle genau (`leistung_gdw`, `gesamt_sinkt_gdw`):** Ohne Mietbeihilfe gibt es Leistung genau dann, wenn das
  angerechnete Einkommen den Mindeststandard um mindestens fünf Euro unterschreitet. Dann sind Einkommen und Leistung zusammen
  genau der Mindeststandard (`gesamt_eq`). Mehr Einkommen senkt das Gesamteinkommen nur im Fenster der letzten fünf Euro, und
  nie um mehr als 4,99 Euro (`gesamt_sinkt_hoechstens`); die 4,99 Euro werden erreicht (`gesamt_sinkt_scharf`).
* **Bisherige Module bestätigt (`ohne_mietbeihilfe_wie_monatsleistung`, `wie_bisher`):** Ohne Mietbeihilfe stimmt die
  Zusammenrechnung mit `Mindeststandards.monatsleistung` überein; liegt das Einkommen mindestens fünf Euro unter dem
  Mindeststandard, ist die Leistung die Summe aus `monatsleistung` und der Mietbeihilfe, gleich welche Lesart.
* **Fünf Euro mehr Einkommen können die ganze Mietbeihilfe kosten (`sprung_mietbeihilfe`):** Bei einem Einkommen fünf Euro unter
  dem Mindeststandard gibt es fünf Euro und die volle Mietbeihilfe, beim Einkommen in Höhe des Mindeststandards nichts (nach dem
  Wortlaut des § 9 Abs 2; das LVwG Wien hat das am 3. April 2026 für ein Einkommen deutlich über dem Mindeststandard so
  entschieden, für ein Einkommen genau in Höhe des Mindeststandards gestützt auf § 4 Abs 1 WWBG und die Erläuterungen dazu, siehe Kopf). Für eine alleinstehende Person 2026
  mit einer Restmiete über der Obergrenze (Mietbeihilfe 360,31 Euro) sind das 365,31 Euro gegen null (`sprung_alleinstehend_2026`); bei entschiedener Wertung `summeZaehlt` und gleicher
  Mietbeihilfe (Annahme 2) sinkt das Gesamteinkommen nie um mehr als die Mietbeihilfe und 4,99 Euro
  (`gesamt_mit_mietbeihilfe_sinkt_hoechstens`).
* **Offen: unter fünf Euro für den Lebensunterhalt, aber mit Mietbeihilfe darüber (`offen_gdw`):** Liegt das Einkommen weniger
  als fünf Euro unter dem Mindeststandard, ergibt § 8 Abs 1 allein weniger als fünf Euro. § 4 Abs 2 nennt den Mindestbetrag
  „einschließlich Mietbeihilfe“; ob damit die Summe zählt (dann gibt es beides) oder ob die Mietbeihilfe nach § 9 Abs 2 eine
  Leistung nach § 8 Abs 1 von mindestens fünf Euro voraussetzt, entscheidet keine gefundene Entscheidung. Das Modell gibt dort
  `offen` aus, genau in diesem Fenster und nur, wenn die Summe fünf Euro erreicht. `Anrechnung.anspruch` rechnet ohne
  Mietbeihilfe und meldet in diesem Fenster `keineLeistung` (`anspruch_ohne_mietbeihilfe`); das ist eine Grenze jenes
  Moduls, kein Widerspruch.
* **Ehrlicher Offen-Ausgang (`ergebnis_monoton`, `ergebnis_exakt`):** Das Ergebnis ist monoton und exakt im Sinn von
  `Grundlagen.WertungSchnittstelle`: Entscheidet man die Wertung, ändert sich nichts Entschiedenes; ist das Ergebnis offen,
  gehen `ja` und `nein` verschieden aus.

**Annahmen:** (1) Alle Beträge in Cent je Monat; `ms` ist die Summe der Mindeststandards, `e` die Summe der angerechneten
Einkommen der Bedarfsgemeinschaft (§ 10 Abs 1), `mb` die nach § 9 Abs 3 ermittelte Mietbeihilfe (der Differenzbetrag, etwa
`Mietbeihilfe.mietbeihilfe true …`). (2) Das Einkommen wird zuerst auf die Mindeststandards angerechnet (§ 10 Abs 1); die
Mietbeihilfe hängt nicht vom Einkommen ab, solange eine Leistung nach § 8 Abs 1 fließt. Das ist eine **Lesart**: § 9 Abs 1
gibt die Mietbeihilfe nur, wenn der Mehrbedarf nicht „durch eigene Mittel“ gedeckt werden kann; das Modell nimmt an, dass ein
Einkommen unter dem Mindeststandard nach § 10 Abs 1 schon auf den Mindeststandard angerechnet ist und für den Mehrbedarf nicht
mehr zur Verfügung steht (ebenso Vermögen unter dem Freibetrag), und § 9 Abs 3 nennt das Einkommen nicht. (3) Die Voraussetzungen des § 4 Abs 1
und das Vermögen (§ 12) sind erfüllt; sie stehen in `WMG.Anrechnung`. (4) Das Einkommen erreicht den Mindeststandard, wenn
`ms ≤ e`; dann ist die Leistung nach § 8 Abs 1 null.

## Nicht modelliert

* Ob die Fünf-Euro-Schwelle zusätzlich für die Mietbeihilfe allein gilt (eine Mietbeihilfe unter fünf Euro neben einer Leistung
  nach § 8 Abs 1 von mindestens fünf Euro); das Modell zahlt sie aus.
* Erhöhte Mietbeihilfenobergrenzen (§ 9 Abs 5), Sonderzahlungen (§ 8 Abs 3 und 4), Zuschläge (§ 8 Abs 5, § 11b), Kürzungen
  (§§ 14, 15), der Zeitpunkt des Anspruchs und das Zuflussprinzip; Monate mit wechselndem Einkommen.
* Die früheren Fassungen des § 9 (vor der Novelle, nach Angabe des LVwG Wien LGBl. Nr. 16/2024) und ihre Wirkung auf
  frühere Zeiträume.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WMG.Gesamtleistung

open Mindeststandards Anrechnung
open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)

/-! ## Einkommen und Leistung ohne Mietbeihilfe (§ 4 Abs 2, § 10 Abs 1 WMG) -/

/-- Gesamtes Monatseinkommen der Bedarfsgemeinschaft in Cent ohne Mietbeihilfe: das angerechnete Einkommen `e` plus die
    Leistung `monatsleistung ms e` (§ 4 Abs 2, § 10 Abs 1 WMG). Nicht angerechnete Einkommen (etwa die Familienbeihilfe,
    § 10 Abs 6 Z 1) kommen dazu und sind hier weggelassen. -/
def gesamt (ms e : Nat) : Nat := e + monatsleistung ms e

/-- Befund: Leistung nach `monatsleistung` gibt es genau dann, wenn das Einkommen den Mindeststandard um mindestens fünf Euro
    unterschreitet (§ 4 Abs 2 WMG); das letzte Einkommen mit Leistung ist `ms - 500` Cent. -/
theorem leistung_gdw (ms e : Nat) : monatsleistung ms e ≠ 0 ↔ e + 500 ≤ ms := by
  unfold monatsleistung; split <;> omega

/-- Beispiel an der Grenze (2026, alleinstehend, Mindeststandard 1 229,89 Euro): Bei 1 224,89 Euro Einkommen gibt es 5,00 Euro,
    bei 1 224,90 Euro nichts. -/
example : monatsleistung (vo2026 .alleinstehend) 122489 = 500 ∧
    monatsleistung (vo2026 .alleinstehend) 122490 = 0 := by decide

/-- Befund: Fließt Leistung, sind Einkommen und Leistung zusammen genau der Mindeststandard; sonst bleibt nur das Einkommen.
    Jeder Euro angerechnetes Einkommen kürzt die Leistung also um einen Euro. -/
theorem gesamt_eq (ms e : Nat) : gesamt ms e = if e + 500 ≤ ms then ms else e := by
  unfold gesamt monatsleistung
  by_cases h : e + 500 ≤ ms
  · have h' : 500 ≤ ms - e := by omega
    simp only [h, h', ite_true]; omega
  · have h' : ¬ 500 ≤ ms - e := by omega
    simp only [h, h', ite_false]; omega

/-- Befund: Mehr Einkommen kann das Gesamteinkommen senken, aber nie um mehr als 4,99 Euro. -/
theorem gesamt_sinkt_hoechstens (ms e e' : Nat) (h : e ≤ e') : gesamt ms e ≤ gesamt ms e' + 499 := by
  rw [gesamt_eq, gesamt_eq]; split <;> split <;> omega

/-- Befund: Die 4,99 Euro werden erreicht: Ein Cent mehr Einkommen an der Grenze kostet 4,99 Euro. -/
theorem gesamt_sinkt_scharf (ms : Nat) (h : 500 ≤ ms) :
    gesamt ms (ms - 500) = ms ∧ gesamt ms (ms - 499) + 499 = ms := by
  rw [gesamt_eq, gesamt_eq]; constructor <;> split <;> omega

/-- Befund: Mehr Einkommen senkt das Gesamteinkommen genau dann, wenn vorher Leistung floss, nachher keine mehr fließt und das
    neue Einkommen noch unter dem Mindeststandard liegt (das Fenster der letzten fünf Euro). -/
theorem gesamt_sinkt_gdw (ms e e' : Nat) (h : e ≤ e') :
    gesamt ms e' < gesamt ms e ↔ (e + 500 ≤ ms ∧ ms < e' + 500 ∧ e' < ms) := by
  rw [gesamt_eq, gesamt_eq]; split <;> split <;> omega

/-- Beispiel 2026, alleinstehend (`gesamt_sinkt_scharf`, `gesamt_sinkt_gdw`): 1 224,89 Euro Einkommen ergeben zusammen
    1 229,89 Euro, 1 224,90 Euro nur 1 224,90 Euro, 1 229,89 Euro wieder 1 229,89 Euro. -/
example : gesamt (vo2026 .alleinstehend) 122489 = 122989 ∧ gesamt (vo2026 .alleinstehend) 122490 = 122490 ∧
    gesamt (vo2026 .alleinstehend) 122989 = 122989 ∧
    gesamt (vo2026 .alleinstehend) 122490 < gesamt (vo2026 .alleinstehend) 122489 := by decide

/-! ## Mit Mietbeihilfe (§ 4 Abs 2, § 9 Abs 1 bis 3 WMG) -/

/-- Ergebnis für eine Bedarfsgemeinschaft mit Mietbeihilfe. -/
inductive Ergebnis where
  /-- Leistung nach § 8 Abs 1 (`lebensunterhalt`, Mindeststandard minus Einkommen) und Mietbeihilfe nach § 9, je in Cent. -/
  | leistung (lebensunterhalt mietbeihilfe : Nat)
  /-- Kein Anspruch: der errechnete Betrag liegt unter fünf Euro (§ 4 Abs 2), oder das Einkommen erreicht den Mindeststandard
      und es gibt keine Leistung nach § 8 Abs 1 und damit keine Mietbeihilfe (§ 9 Abs 2), oder die Leistung nach § 8 Abs 1
      bleibt allein unter fünf Euro und die Wertung `summeZaehlt` ist mit `nein` entschieden (`ergebnis`, Punkt 4). -/
  | keineLeistung
  /-- Hängt an der offenen Lesart des § 4 Abs 2 mit § 9 Abs 2 (siehe `ergebnis`). -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ergebnistyp ist flach: `offen` ist der einzige Offen-Ausgang. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach .offen

/-- §§ 4 Abs 2, 9 Abs 2, 10 Abs 1 WMG: Ergebnis bei der Summe der Mindeststandards `ms`, dem angerechneten Einkommen `e` und
    der nach § 9 Abs 3 ermittelten Mietbeihilfe `mb`, alles in Cent je Monat. In dieser Reihenfolge:

    1. `ms ≤ e`: keine Leistung nach § 8 Abs 1, also nach dem Wortlaut des § 9 Abs 2 keine Mietbeihilfe (so das LVwG Wien 2026
       für ein Einkommen über dem Mindeststandard; bei `ms = e` gestützt auf § 4 Abs 1 WWBG und die Erläuterungen, siehe Kopf).
    2. `e + 500 ≤ ms`: die Leistung nach § 8 Abs 1 erreicht allein fünf Euro; dazu die Mietbeihilfe.
    3. Die Summe `ms - e + mb` liegt unter fünf Euro: nichts (§ 4 Abs 2, nach jeder Lesart).
    4. Sonst (Leistung nach § 8 Abs 1 unter fünf Euro, mit Mietbeihilfe mindestens fünf) entscheidet die Wertung
       `summeZaehlt`: `ja`, wenn mit dem „errechneten Mindestbetrag“ des § 4 Abs 2 („einschließlich Mietbeihilfe“) die
       Summe gemeint ist; `nein`, wenn die Leistung nach § 8 Abs 1 für sich fünf Euro erreichen muss; `offen` gibt `offen`. -/
def ergebnis (ms e mb : Nat) (summeZaehlt : Wertung) : Ergebnis :=
  if ms ≤ e then .keineLeistung
  else if e + 500 ≤ ms then .leistung (ms - e) mb
  else if ms - e + mb < 500 then .keineLeistung
  else match summeZaehlt with
    | .ja => .leistung (ms - e) mb
    | .nein => .keineLeistung
    | .offen => .offen

/-- Ausgezahlter Betrag in Cent (Leistung nach § 8 Abs 1 plus Mietbeihilfe); `none` bei offenem Ergebnis. -/
def Ergebnis.betrag : Ergebnis → Option Nat
  | .leistung a b => some (a + b)
  | .keineLeistung => some 0
  | .offen => none

/-- Erreicht das Einkommen den Mindeststandard, gibt es nichts, auch keine Mietbeihilfe, gleich wie hoch Miete und
    Mietbeihilfe sind (Wortlaut des § 9 Abs 2; so das LVwG Wien 2026 für ein Einkommen über dem Mindeststandard, bei Gleichheit
    gestützt auf § 4 Abs 1 WWBG „erreicht oder übersteigt“ und die Erläuterungen dazu, siehe Kopf). Ausgewiesen: folgt aus dem ersten Zweig von `ergebnis`; die Aussage ist die Lesart des § 9 Abs 2 im
    Modell, kein Befund über das Recht. -/
theorem ueber_mindeststandard_nichts (ms e mb : Nat) (w : Wertung) (h : ms ≤ e) : ergebnis ms e mb w = .keineLeistung := by
  simp [ergebnis, h]

/-- Liegt das Einkommen mindestens fünf Euro unter dem Mindeststandard, ist das Ergebnis für jeden Wert der Wertung
    `summeZaehlt` die Leistung aus `monatsleistung` plus die Mietbeihilfe. Ausgewiesen: Konsistenzprüfung der Zusammensetzung
    mit `WMG.Mindeststandards`, folgt aus dem zweiten Zweig von `ergebnis`. -/
theorem wie_bisher (ms e mb : Nat) (w : Wertung) (h : e + 500 ≤ ms) :
    ergebnis ms e mb w = .leistung (monatsleistung ms e) mb := by
  have h1 : ¬ ms ≤ e := by omega
  have h2 : 500 ≤ ms - e := by omega
  simp [ergebnis, monatsleistung, h1, h, h2]

/-- Ohne Mietbeihilfe ist das Ergebnis nie offen und stimmt mit `monatsleistung` überein. Ausgewiesen: Konsistenzprüfung
    der Zusammensetzung mit `WMG.Mindeststandards`, folgt aus den Definitionen. -/
theorem ohne_mietbeihilfe_wie_monatsleistung (ms e : Nat) (w : Wertung) :
    ergebnis ms e 0 w = if monatsleistung ms e = 0 then .keineLeistung else .leistung (monatsleistung ms e) 0 := by
  unfold ergebnis monatsleistung
  by_cases h1 : ms ≤ e
  · simp [h1]
  · by_cases h2 : e + 500 ≤ ms
    · have h3 : 500 ≤ ms - e := by omega
      have h4 : ms - e ≠ 0 := by omega
      simp [h1, h2, h3, h4]
    · have h3 : ¬ 500 ≤ ms - e := by omega
      simp [h1, h2, h3]

/-- Befund: Das Ergebnis ist genau dann offen, wenn die Wertung offen ist, das Einkommen weniger als fünf Euro unter dem
    Mindeststandard liegt (aber darunter) und die Summe mit der Mietbeihilfe fünf Euro erreicht. -/
theorem offen_gdw (ms e mb : Nat) (w : Wertung) :
    ergebnis ms e mb w = .offen ↔ (w = .offen ∧ e < ms ∧ ms < e + 500 ∧ 500 ≤ ms - e + mb) := by
  unfold ergebnis
  by_cases h1 : ms ≤ e
  · simp [h1] <;> omega
  · by_cases h2 : e + 500 ≤ ms
    · simp [h1, h2] <;> omega
    · by_cases h3 : ms - e + mb < 500
      · simp [h1, h2, h3] <;> omega
      · simp only [h1, h2, h3, ite_false]
        cases w <;> simp <;> omega

/-- Befund (Sprung): Fünf Euro mehr Einkommen können die ganze Mietbeihilfe kosten. Bei einem Einkommen von `ms - 500` gibt
    es fünf Euro und die volle Mietbeihilfe, beim Einkommen `ms` nichts, für jeden Wert der Wertung `summeZaehlt`. Zusammen mit
    dem Einkommen sind das `ms + mb` gegen `ms`. Die Null beim Einkommen `ms` ist die Lesart des Modells zu § 9 Abs 2 (erster
    Zweig von `ergebnis`, ausgewiesen): Sie folgt dem Wortlaut; das LVwG Wien hat am 3. April 2026 so für ein Einkommen über dem
    Mindeststandard entschieden, für ein Einkommen genau in Höhe des Mindeststandards stützt sie § 4 Abs 1 WWBG mit den Erläuterungen (siehe Kopf). Nach den früheren
    Fassungen des § 9 gab es dort Mietbeihilfe (siehe `## Spannungen`). -/
theorem sprung_mietbeihilfe (ms mb : Nat) (w : Wertung) (h : 500 ≤ ms) :
    (ergebnis ms (ms - 500) mb w).betrag = some (500 + mb) ∧ (ergebnis ms ms mb w).betrag = some 0 := by
  have h1 : ¬ ms ≤ ms - 500 := by omega
  have h2 : ms - 500 + 500 ≤ ms := by omega
  have h3 : ms - (ms - 500) = 500 := by omega
  simp [ergebnis, Ergebnis.betrag, h1, h2, h3]

/-- Beispiel 2026 (`sprung_mietbeihilfe`): alleinstehend, Mindeststandard 1 229,89 Euro, Restmiete 700 Euro über der
    Obergrenze 667,78 Euro, Mietbeihilfe 667,78 minus 307,47 gleich 360,31 Euro. Bei 1 224,89 Euro Einkommen gibt es 5,00 plus
    360,31 gleich 365,31 Euro, zusammen 1 590,20 Euro; bei 1 229,89 Euro Einkommen nichts, zusammen 1 229,89 Euro. -/
theorem sprung_alleinstehend_2026 :
    Mietbeihilfe.mietbeihilfe true 70000 1 1 (grundbetrag2026 .alleinstehend)
      (Mietbeihilfe.obergrenze .alleinstehend) = 36031 ∧
    ergebnis (vo2026 .alleinstehend) 122489 36031 .offen = .leistung 500 36031 ∧
    ergebnis (vo2026 .alleinstehend) 122989 36031 .offen = .keineLeistung ∧
    122489 + 500 + 36031 = 159020 := by
  decide

/-- Befund: Mit entschiedener Wertung sinkt das Gesamteinkommen (Einkommen plus Auszahlung) bei steigendem Einkommen nie um
    mehr als die Mietbeihilfe und 4,99 Euro. -/
theorem gesamt_mit_mietbeihilfe_sinkt_hoechstens (ms e e' mb : Nat) (w : Wertung) (hw : w ≠ .offen) (h : e ≤ e')
    (x x' : Nat) (hx : (ergebnis ms e mb w).betrag = some x) (hx' : (ergebnis ms e' mb w).betrag = some x') :
    e + x ≤ e' + x' + mb + 499 := by
  cases w with
  | offen => exact absurd rfl hw
  | ja | nein =>
    simp only [ergebnis] at hx hx'
    by_cases a1 : ms ≤ e <;> by_cases a2 : e + 500 ≤ ms <;> by_cases a3 : ms - e + mb < 500 <;>
    by_cases b1 : ms ≤ e' <;> by_cases b2 : e' + 500 ≤ ms <;> by_cases b3 : ms - e' + mb < 500 <;>
    simp [a1, a2, a3, b1, b2, b3, Ergebnis.betrag] at hx hx' <;> omega

/-- Beispiel an der Schranke von `gesamt_mit_mietbeihilfe_sinkt_hoechstens` (Lesart `nein`): Mindeststandard 1 229,89 Euro,
    Mietbeihilfe 360,31 Euro. Bei 1 224,89 Euro Einkommen zusammen 1 590,20 Euro, bei 1 224,90 Euro nur 1 224,90 Euro: Ein Cent
    mehr kostet 360,31 plus 4,99 Euro. -/
example :
    ergebnis 122989 122489 36031 .nein = .leistung 500 36031 ∧
    ergebnis 122989 122490 36031 .nein = .keineLeistung ∧
    122489 + (500 + 36031) = 122490 + 0 + 36031 + 499 := by
  decide

/-- Beispiel für jeden Ausgang (`offen_gdw`): alleinstehend 2026, Einkommen 1 226,00 Euro, also 3,89 Euro unter dem
    Mindeststandard; Restmiete 600 Euro, Mietbeihilfe 600 minus 307,47 gleich 292,53 Euro. Die Summe 296,42 Euro erreicht fünf
    Euro: offen; mit `ja` gibt es 3,89 und 292,53 Euro, mit `nein` nichts. Ohne Mietbeihilfe (Restmiete unter dem Grundbetrag)
    gibt es nach jeder Lesart nichts. -/
theorem fenster_beispiel :
    Mietbeihilfe.mietbeihilfe true 60000 1 1 (grundbetrag2026 .alleinstehend)
      (Mietbeihilfe.obergrenze .alleinstehend) = 29253 ∧
    ergebnis (vo2026 .alleinstehend) 122600 29253 .offen = .offen ∧
    ergebnis (vo2026 .alleinstehend) 122600 29253 .ja = .leistung 389 29253 ∧
    ergebnis (vo2026 .alleinstehend) 122600 29253 .nein = .keineLeistung ∧
    ergebnis (vo2026 .alleinstehend) 122600 0 .offen = .keineLeistung := by
  decide

/-- Beispiele an den Rändern des Fensters (`offen_gdw`), alleinstehend 2026 (Mindeststandard 1 229,89 Euro): Bei 1 229,88 Euro
    Einkommen (0,01 Euro für den Lebensunterhalt) ergibt eine Mietbeihilfe von 4,98 Euro zusammen 4,99 Euro, also nach jeder
    Lesart nichts, eine von 4,99 Euro zusammen 5,00 Euro, also offen. Bei 1 224,90 Euro (4,99 Euro, der untere Rand des Fensters)
    ist es mit 0,10 Euro Mietbeihilfe offen, bei 1 224,89 Euro (5,00 Euro) gibt es die Leistung nach jeder Lesart. -/
example :
    ergebnis 122989 122988 498 .offen = .keineLeistung ∧ ergebnis 122989 122988 499 .offen = .offen ∧
    ergebnis 122989 122490 10 .offen = .offen ∧ ergebnis 122989 122489 10 .offen = .leistung 500 10 := by
  decide

/-- Beispiel zu `Ergebnis.betrag` (Review PR #883, geschlossene Lücke): Ein offenes Ergebnis hat keinen Betrag (`none`), nicht
    null; keine Leistung hat den Betrag null. -/
example :
    (ergebnis (vo2026 .alleinstehend) 122600 29253 .offen).betrag = none ∧
    (ergebnis (vo2026 .alleinstehend) 122600 29253 .nein).betrag = some 0 ∧
    Ergebnis.offen.betrag = none ∧ Ergebnis.keineLeistung.betrag = some 0 := by
  decide

/-- Muster für Beispiele: alle vier Voraussetzungen des § 4 Abs 1 WMG ausdrücklich erfüllt (keine stille Voreinstellung). -/
def musterVoraussetzungen : Voraussetzungen :=
  { personenkreis := true, lebensmittelpunktWien := true, bedarfUngedeckt := true, antragUndMitwirkung := true }

/-- Befund (Grenze von `Anrechnung.anspruch`): Im Fenster von `fenster_beispiel` meldet `Anrechnung.anspruch`, das ohne
    Mietbeihilfe rechnet, `keineLeistung`, während die Zusammenrechnung mit Mietbeihilfe offen ist und mit der Lesart `ja`
    296,42 Euro ergibt. -/
theorem anspruch_ohne_mietbeihilfe :
    anspruch musterVoraussetzungen (vo2026 .alleinstehend) 122600 1 0 = .keineLeistung ∧
    (ergebnis (vo2026 .alleinstehend) 122600 29253 .ja).betrag = some 29642 := by
  decide

/-! ## Offen-Ausgang (Schnittstelle `Grundlagen.WertungSchnittstelle`) -/

/-- Satz (Monotonie): Entscheidet man die Wertung `summeZaehlt`, verfeinert sich das Ergebnis; nichts Entschiedenes ändert
    sich. -/
theorem ergebnis_monoton (ms e mb : Nat) : Monoton (fun w : Wertung => ergebnis ms e mb w) := by
  intro w w' h
  rcases h with rfl | rfl
  · show ergebnis ms e mb .offen = .offen ∨ ergebnis ms e mb .offen = ergebnis ms e mb w'
    unfold ergebnis
    split
    · exact Or.inr rfl
    · split
      · exact Or.inr rfl
      · split
        · exact Or.inr rfl
        · exact Or.inl rfl
  · exact Or.inr rfl

/-- Satz (Exaktheit): Ist das Ergebnis offen, gehen die beiden Verfeinerungen `ja` und `nein` verschieden und entschieden aus. -/
theorem ergebnis_exakt (ms e mb : Nat) : Exakt (fun w : Wertung => ergebnis ms e mb w) := by
  intro w hw
  have ho : ergebnis ms e mb w = .offen := Classical.byContradiction hw
  obtain ⟨rfl, h1, h2, h3⟩ := (offen_gdw ms e mb w).1 ho
  have hj : ergebnis ms e mb .ja = .leistung (ms - e) mb := by
    have a : ¬ ms ≤ e := by omega
    have b : ¬ e + 500 ≤ ms := by omega
    have c : ¬ ms - e + mb < 500 := by omega
    simp [ergebnis, a, b, c]
  have hn : ergebnis ms e mb .nein = .keineLeistung := by
    have a : ¬ ms ≤ e := by omega
    have b : ¬ e + 500 ≤ ms := by omega
    have c : ¬ ms - e + mb < 500 := by omega
    simp [ergebnis, a, b, c]
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
  · show ergebnis ms e mb .ja ≠ .offen
    rw [hj]; exact Ergebnis.noConfusion
  · show ergebnis ms e mb .nein ≠ .offen
    rw [hn]; exact Ergebnis.noConfusion
  · show ¬ (ergebnis ms e mb .ja = .offen ∨ ergebnis ms e mb .ja = ergebnis ms e mb .nein)
    rw [hj, hn]
    rintro (h | h) <;> exact Ergebnis.noConfusion h

end AustrianLawLean.WMG.Gesamtleistung
