import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Verordnung über die Zurverfügungstellung von Fahrrädern (Bedienstete des Landes): Zulassung, Betragsgrenzen, Aufwandsbeitrag

**Landesrecht (Oberösterreich).** Verordnung, mit der Durchführungsvorschriften zum Oö. Gehaltsgesetz 2001 und zum Oö.
Landes-Gehaltsgesetz erlassen werden (Zurverfügungstellung von Fahrrädern), Gesetzesnummer 20001339. Fassung: RIS, Landesrecht
Oberösterreich, abgerufen am 1. Jänner 2027 (zuletzt geändert durch LGBl. Nr. 27/2026, in Kraft seit 19. März 2026).

Fassung: 20001339 § 1 (`LOO40026736`), § 2 (`LOO40026737`), § 3 (`LOO40026738`), § 4 (`LOO40026739`), § 5 (`LOO40026740`), § 6 (`LOO40025788`).

Zitate (wörtlich, Fassung ab 19. März 2026):
* **§ 3 Abs 1 Eingangssatz:** „dies insbesondere unter folgenden Voraussetzungen“
* **§ 3 Abs 1 Z 3:** „Das Dienstverhältnis weist eine ununterbrochene Dauer von zumindest zwei Jahren auf“
* **§ 3 Abs 1 Z 7:** „längstens bis zu einem Zeitpunkt möglich, der mehr als vier Jahre vor dem gesetzlichen Pensionsantrittsalter liegt“
* **§ 3 Abs 1 Z 8:** „Das Existenzminimum wird durch die Leistung des Aufwandsbeitrags nicht gefährdet und der Abzug vom Bruttomonatsbezug beträgt nicht mehr als 10 %.“
* **§ 3 Abs 2 Satz 1:** „nach Maßgabe der verfügbaren budgetären Mittel und sofern keine dienstlichen Interessen entgegenstehen“
* **§ 3 Abs 2 Satz 2:** „Die Zurverfügungstellung erfolgt für die Dauer von bis zu fünf Jahren.“
* **§ 3 Abs 3:** „Der bzw. dem Bediensteten ist jeweils nur ein Fahrrad zur Verfügung zu stellen.“
* **§ 3 Abs 4 Satz 1:** „Der Bruttokaufpreis des Fahrrads darf den Betrag von 8.000 Euro nicht übersteigen und den Betrag von 776 Euro nicht unterschreiten.“
* **§ 3 Abs 4 Satz 2:** „Die Betragsgrenzen erhöhen sich ab 1. Jänner 2027 im selben Ausmaß wie der Wert im § 32 Abs. 3 Z 2 Oö. GG 2001.“
* **§ 4 Abs 1 Satz 3:** „Der Aufwandsbeitrag ist gleichmäßig auf die Monate der Zurverfügungstellungsdauer, dies ausgehend von zwölf Monatsbezügen, zu verteilen.“
* **§ 4 Abs 2:** „Für die Berechnung von Sonderzahlungen, die Abfertigung nach § 56 Oö. LVBG, die Jubiläumszuwendung sowie die Treueabgeltung ist die ungekürzte Bemessungsgrundlage heranzuziehen.“
* **§ 2 Z 2:** „abzüglich eines allfälligen Beitrags des Dienstgebers“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Modelliert ist die Fassung ab 19. März 2026 (LGBl. Nr. 27/2026). Die Vorfassung vom 24. Dezember 2024 bis 18. März 2026
(Dokumentnummern `LOO40025785` für § 3 und `LOO40025786` für § 4; § 6 ist unverändert `LOO40025788`) unterscheidet sich in folgenden Punkten, die Ergebnisse
ändern: die Dauer nach § 3 Abs 1 Z 3 betrug vier Jahre (heute zwei) und zählte die Überlassung nicht an (heute ja); § 3 Abs 1 Z 2 verlangte
ein unbefristetes Dienstverhältnis (heute „Entfallen“); § 3 Abs 3 sah nach Ablauf einer Zurverfügungstellung eine Wartezeit von zwei Jahren
vor (heute nicht mehr); die Betragsgrenzen waren 750 und 7.000 Euro und erhöhten sich ab 1. Jänner 2025 (heute 776 und 8.000 Euro).
Für Stichtage vor dem 19. März 2026 gibt `zulassung` deshalb `offen` zurück. § 4 in der früheren Fassung ist nicht modelliert.

Ab 1. Jänner 2027 erhöhen sich die Betragsgrenzen im Ausmaß des Betrags in § 32 Abs 3 Z 2 Oö. GG 2001 (Gesetzesnummer 20000113). Dieser Betrag
war 3.402,9 Euro beim Inkrafttreten der Fassung (`LOO40025717`), ist seit 1. Juli 2026 3.515,2 Euro (`LOO40026732`) und ab 1. August 2027 3.555,6 Euro
(`LOO40027303`, LGBl. Nr. 115/2026 vom 22. Dezember 2026, Artikel II und III). Ab 2028 ist kein Betrag
kundgemacht (Stand 2. Jänner 2027); dort bleibt der Preis `offen`, außer er liegt unter 776 Euro.

## Rechtsprechung

Am 2. Jänner 2027 im RIS nach dem Titel der Verordnung gesucht (Vwgh, Lvwg, Vfgh): kein Rechtssatz gefunden. Die Justiz
(Arbeitsgerichte, zuständig für Vertragsbedienstete) ist nicht abgefragt.

## Spannungen

Keine.

## Lesarten und Annahmen

* **Lesart, § 3 Abs 1 („kann“ und „insbesondere“):** Der Text sagt „kann“, also keine Pflicht des Dienstgebers. Die Liste der Z 1 bis 9 sind
  Voraussetzungen, die erfüllt sein müssen, wenn die Zurverfügungstellung gewährt wird; ob sie gewährt wird, bleibt Ermessen. Das Ergebnis
  `genannteVoraussetzungenErfuellt` besagt nur, dass die genannten Voraussetzungen erfüllt sind. „Insbesondere“ lässt ungenannte Voraussetzungen
  offen; das Modell sagt deshalb nie „Anspruch“, und das Ergebnis ist keine Zusage.
* **Lesart, § 3 Abs 1 Z 7 („mehr als vier Jahre“):** Die Grenze gilt für Vertragsbedienstete (`Dienstart.vertragsbedienstet`) und für
  Dienstnehmer; Beamte (`Dienstart.beamter`) fallen nicht darunter. Der Relativsatz „mit einem Dienstverhältnis, welches den Regelungen des
  Allgemeinen Bürgerlichen Gesetzbuches unterliegt“ wird nicht als Einschränkung auf das ABGB-Dienstverhältnis gelesen, weil der Text die
  Vertragsbediensteten ausdrücklich nennt. Das ist die engere Lesart: sie schließt mehr aus, nie weniger. Die Eingabe
  `monateEndeBisPensionsalter` ist der Abstand zwischen dem Ende der Zurverfügungstellung und dem gesetzlichen Pensionsantrittsalter.
  Ein Abstand von genau 48 Monaten ist nicht „mehr als vier Jahre“.
* **Lesart, § 4 Abs 1 Satz 3 („ausgehend von zwölf Monatsbezügen“):** Das Modell rechnet nur den Verteilungsweg: der Aufwandsbeitrag wird
  auf die `laufzeitMonate` verteilt, und der monatliche Abzug wird gegen ein Zehntel des Bruttomonatsbezugs geprüft (`abzugInGrenze`).
  Den Zusatz „ausgehend von zwölf Monatsbezügen“ liest das Modell so, dass je Jahr auf zwölf Bezüge (ohne Sonderzahlungen) verteilt
  wird; eine andere Lesart des Zusatzes ist nicht ausgeschlossen.
* **Lesart, Betragsgrenzen (§ 3 Abs 4 Satz 1):** Beide Grenzen sind eingeschlossen („nicht übersteigen“, „nicht unterschreiten“).
* **Lesarten, Erhöhung ab 2027 (§ 3 Abs 4 Satz 2):** Der Text nennt keinen Ausgangswert. Zählen nur Erhöhungen ab 1. Jänner 2027, bleiben die
  Grenzen bis Ende Juli 2027 bei 776 und 8.000 Euro; zählt auch die Erhöhung von 2026 nach dem Inkrafttreten der Fassung, sind es schon ab
  Jänner rund 802 und 8.264 Euro. Wo beide verschieden ausgehen, antwortet `kaufpreisInGrenzen` mit `offen`. Eine Rundung ordnet der Text nicht an.
* **Annahme, Tatsachen:** Die Eingaben `fahrradImSinn` (§ 2 Z 1), `exekutionOderInsolvenz`, `dienstzeitMonate`, `altersteilzeitOderSabbatical`,
  `karenzOderFreistellung`, `schlechteBeurteilung` und `bereitsFahrrad` sind vom Antragsteller bzw. vom Dienstgeber festzustellen und werden
  nicht aus dem Text abgeleitet. `dienstzeitMonate` enthält die angerechnete Lehrzeit (§ 3 Abs 1 Z 3 Satz 2) und die Überlassung (Satz 3).
* **Annahme, Bruttomonatsbezug:** `bruttomonatCent` ist der Bruttomonatsbezug im Sinn des § 2 Z 4 Satz 1 einschließlich der Nebengebühren
  und geldwerten Leistungen. Das Modell prüft diese Definition nicht; die Eingabe muss sie erfüllen.
* **Annahme, Zeiträume:** Die Monatszahlen (`dienstzeitMonate`, `laufzeitMonate`, `monateEndeBisPensionsalter`) sind volle Monate, genau
  gerechnet. Überschießende Tage enthält die Eingabe nicht; bei Grenzfällen (48 oder 60 Monate plus Tage) muss der Aufrufer die Tage in
  die Monatszahl einrechnen. Das Modell rechnet damit nicht selbst. Dienstzeit: nur vollendete Monate. Laufzeit und Abstand zum
  Pensionsalter: angebrochene Monate aufrunden (60 Monate und ein Tag sind mehr als fünf Jahre, 48 Monate und ein Tag mehr als vier).
* **Annahme, Wertungen:** `existenzminimum`, `steuerbegunstigung` (§ 3 Abs 1 Z 9), `budgetMittel` und `keineDienstlichenInteressen` (§ 3 Abs 2)
  sind `Wertung`-Eingaben ohne Voreinstellung. `offen` heißt: nicht entschieden, nicht „ja“.
* **Annahme, Stichtag:** `stichtag` ist der Tag, an dem die Voraussetzungen geprüft werden (Annahme: Tag der Antragstellung).

## Befunde

* **Feststehende Ausschlüsse gehen vor dem Offenen, ab 19. März 2026** (`ausgeschlossen_vor_offen`): Steht aus einer Tatsache oder
  einer genannten Grenze fest, dass ein Ausschluss gilt, ist das Ergebnis `ausgeschlossen`, auch wenn eine Wertung `offen` ist.
* **Das Modell gibt nie „Anspruch“:** Der Typ `Zulassung` hat kein Ergebnis „Anspruch“; `genannteVoraussetzungenErfuellt` ist nur die Feststellung,
  dass die genannten Voraussetzungen erfüllt sind (`beispiel_genannt`). Die Bewilligung bleibt Ermessen.
* **Vor der Fassung bleibt das Ergebnis offen** (`ooefahrradv_ausserhalb_offen`): Vor dem 19. März 2026 entscheidet das Modell nichts.
* **Die Preisgrenzen steigen 2027 kaum** (`kaufpreis_obergrenze_2027`, `kaufpreis_untergrenze_2027`, `ooefahrradv_2027_zu_teuer`): Die Obergrenze liegt
  bis Juli 2027 je nach Lesart bei 8.000 oder rund 8.264 Euro, ab August bei rund 8.092 oder 8.359 Euro.
* **Die Grenzen sind scharf** (`kaufpreis_grenzen`, `ooefahrradv_dienstzeit_grenze`, `ooefahrradv_pension_grenze`, `ooefahrradv_laufzeit_grenze`):
  Bis 31. Dezember 2026 sind 776 Euro und 8.000 Euro erlaubt, 775,99 Euro und 8.000,01 Euro nicht; 24 Monate Dienstzeit genügen, 23 nicht; 49 Monate bis zum
  Pensionsalter genügen, 48 nicht; 60 Monate Laufzeit sind erlaubt, 61 nicht.
* **Abzug nach Zehntel, ohne Rundung** (`abzug_monoton`, `abzug_grenze`): Wird der Aufwandsbeitrag kleiner, bleibt der Abzug in der Grenze.
  Grenzfall: bei einer Laufzeit von 12 Monaten und einem Bruttomonatsbezug von 2.000 Euro sind 2.400 Euro erlaubt, 2.400,01 Euro nicht.
* **Ungekürzte Basis für Sonderzahlungen** (`nur_sonstige_gekuerzt`): Nur der sonstige Anspruch wird vom verminderten Bruttomonatsbezug
  errechnet; Sonderzahlungen, die Abfertigung nach § 56 Oö. LVBG, die Jubiläumszuwendung und die Treueabgeltung bleiben ungekürzt.

## Nicht modelliert

* **§ 1 (Geltungsbereich):** Welche Dienstverhältnisse unter diese Verordnung fallen (Oö. GG 2001, LGG, LVBG, LBG, L-PG). Die Zuordnung
  wird nicht geprüft; `dienstart` steuert nur § 3 Abs 1 Z 7. Die anderen Gesetze sind nicht gelesen.
* **§ 2 Z 1 (Begriff „Fahrrad“):** Die Fahrzeugart (antriebslos oder Pedelec, CO2-Wert 0; ausgenommen E-Scooter, E-Motorrad, S-Pedelec) ist
  eine Tatsache der Eingabe (`fahrradImSinn`). Die Fahrradverordnung ist nicht gelesen.
* **§ 2 Z 3 (Anschaffungs- und Leasingkosten):** Der Betrag wird als Eingabe übernommen, also als Kaufpreis oder Leasingentgelt zuzüglich Ausstattung.
* **§ 3 Abs 1 Z 4 Satz 2 (Sperre während der Laufzeit):** Altersteilzeit, Sabbatical und Alters-Sabbatical sind während einer Vereinbarung
  ausgeschlossen. Das betrifft Vereinbarungen nach dem Antrag, nicht die Zulassung; Z 4 Satz 1 ist modelliert.
* **§ 3 Abs 2 Satz 3 (vorzeitiger Widerruf):** Eine Entscheidung im Einzelfall, kein Rechnungsschritt.
* **§ 3 Abs 5 (Abzug vom Nettomonatsbezug):** Gilt erst, wenn eine steuerliche Begünstigung wegfällt; „sofern nichts anderes vereinbart wird“.
* **§ 4 Abs 1 Satz 4 und 5 (Abzugsverfahren, Umwandlung):** Die Form des Abzugs von Amts wegen ist keine Zahl und wird nicht gerechnet.
* **§ 5 (Ausstattung, Schloss, Nutzung, Haftung, Instandhaltung, Versicherung):** Pflichten des Bediensteten; keine Rechnung.
* **§ 6 (Inkrafttreten):** Der Tag der Kundmachung wird nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2–4 Oö. Fahrrad-Verordnung (LGBl. Nr. 27/2026) | `zulassung`, `abzugInGrenze`, `aufwandsbeitrag`, `bemessung`

namespace AustrianLawLean.OoeFahrradV

open AustrianLawLean.Grundlagen

/-- Datum der Fassung, die das Modell trägt: § 3 in Kraft seit 19. März 2026 (LGBl. Nr. 27/2026).
@nicht-modelliert 20001339/p6: Inkrafttreten mit der Kundmachung, der Tag wird nicht gerechnet -/
def fassungsbeginn : Datum := ⟨2026, 3, 19⟩

/-- Letzter Tag, an dem die Betragsgrenzen des § 3 Abs 4 Satz 1 unverändert gelten; ab 1. Jänner 2027 erhöhen sie sich nach Satz 2. -/
def letzterTag : Datum := ⟨2026, 12, 31⟩

/-- Gilt die Fassung am Stichtag? Die Fassung ist ab 19. März 2026 bekannt; spätere Änderungen sind nicht bekannt. -/
def fassungGilt (d : Datum) : Bool :=
  Datum.le fassungsbeginn d


/-- **§ 3 Abs 4 Satz 1** (Fassung ab 19. März 2026): Bruttokaufpreis höchstens 8.000 Euro, in Cent.
@key 20001339/p3/abs4/satz1 -/
def kaufpreisObergrenzeCent : Nat := 800000

/-- **§ 3 Abs 4 Satz 1** (Fassung ab 19. März 2026): Bruttokaufpreis mindestens 776 Euro, in Cent.
@key 20001339/p3/abs4/satz1 -/
def kaufpreisUntergrenzeCent : Nat := 77600

/-- Betrag des § 32 Abs 3 Z 2 Oö. GG 2001 im Jahr 2027, in Zehntel-Euro: 3.515,2 Euro, ab 1. August 2027 3.555,6 Euro (LGBl. Nr. 115/2026).
`none` vor 2027 (dort gilt § 3 Abs 4 Satz 1) und ab 2028 (kein Betrag kundgemacht, Stand 2. Jänner 2027). -/
def bezugswert2027 (d : Datum) : Option Nat :=
  if d.lt ⟨2027, 1, 1⟩ || Datum.le ⟨2028, 1, 1⟩ d then none
  else if d.lt ⟨2027, 8, 1⟩ then some 35152 else some 35556

/-- Liegt der Preis `p` (Cent) in den Grenzen, wenn beide im Verhältnis `wert / basis` erhöht sind? Ohne Rundung:
`776 · wert / basis ≤ p ≤ 8000 · wert / basis`, mit `basis` ausmultipliziert. -/
def inErhoehtenGrenzen (p basis wert : Nat) : Bool :=
  decide (kaufpreisUntergrenzeCent * wert ≤ p * basis) && decide (p * basis ≤ kaufpreisObergrenzeCent * wert)

/-- **§ 3 Abs 4:** Liegt der Bruttokaufpreis am Tag `d` in den Grenzen? Bis 31. Dezember 2026 gelten 776 und 8.000 Euro (Satz 1). 2027 rechnet
das Modell Satz 2 in zwei Lesarten (siehe Kopf): Erhöhung gegenüber dem Betrag am Jahresende 2026 (3.515,2 Euro) oder gegenüber dem Betrag beim
Inkrafttreten der Fassung (3.402,9 Euro); gehen sie auseinander, `offen`. Ab 2028 steht nur fest, dass ein Preis unter 776 Euro zu niedrig ist.
@key 20001339/p3/abs4/satz1
@key 20001339/p3/abs4/satz2
@key 20001339/p3/abs4/satz3 -/
def kaufpreisInGrenzen (d : Datum) (p : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.le d letzterTag then .ofBool (inErhoehtenGrenzen p 1 1)
  else match bezugswert2027 d with
    | none => if p < kaufpreisUntergrenzeCent then .nein else .offen
    | some w =>
      let abJahresende := inErhoehtenGrenzen p 35152 w
      let abFassung := inErhoehtenGrenzen p 34029 w
      if abJahresende = abFassung then .ofBool abJahresende else .offen

/-- **§ 2 Z 2 und Z 3** (Aufwandsbeitrag, Gesamtbetrag in Cent): die Anschaffungs- oder Leasingkosten abzüglich des Beitrags des
Dienstgebers, dazu die Versicherungskosten und die Servicegebühren. Ein Dienstgeberbeitrag, der die Kosten übersteigt, ist eine
unmögliche Eingabe und ergibt `none`.
@key 20001339/p2/z2
@key 20001339/p4/abs1/satz1
@key 20001339/p4/abs1/satz2 -/
def aufwandsbeitrag (kostenCent dienstgeberCent versicherungCent serviceCent : Nat) : Option Nat :=
  if dienstgeberCent ≤ kostenCent then
    some (kostenCent - dienstgeberCent + versicherungCent + serviceCent)
  else
    none

/-- **§ 4 Abs 1 Satz 3** mit der Lesart aus dem Kopf: der Aufwandsbeitrag wird gleichmäßig auf die `monate` verteilt, und der monatliche
Abzug bleibt höchstens ein Zehntel des Bruttomonatsbezugs (**§ 3 Abs 1 Z 8**, zweiter Teil). Ohne Rundung: `beitrag / monate ≤ brutto / 10`
ist `10 · beitrag ≤ monate · brutto`. `none`, wenn die Laufzeit null Monate beträgt. Der Zusatz „ausgehend von zwölf Monatsbezügen“ ist
nicht gerechnet (Lesart, siehe Kopf).
@key 20001339/p4/abs1/satz3
@nicht-modelliert 20001339/p4/abs1/satz4: Abzugsverfahren von Amts wegen, keine Zahl
@nicht-modelliert 20001339/p4/abs1/satz5: Umwandlung überkollektivvertraglicher Bezüge, keine Zahl
@nicht-modelliert 20001339/p4/abs1/satz6: Anmerkung zur Fassung, kein Normtext
@nicht-modelliert 20001339/p4/abs1/satz7: Anmerkung zur Fassung, kein Normtext
@nicht-modelliert 20001339/p3/abs4/satz4: Anmerkung zur Fassung, kein Normtext -/
def abzugInGrenze (beitragCent monate bruttoCent : Nat) : Option Bool :=
  if monate = 0 then none else some (decide (10 * beitragCent ≤ monate * bruttoCent))

/-- Leistungen, deren Berechnung die Bemessungsgrundlage ungekürzt oder verringert heranzieht. -/
inductive Leistung where
  | sonderzahlung
  | abfertigung
  | jubilaeumszuwendung
  | treueabgeltung
  | sonstigerAnspruch
  deriving DecidableEq, Repr

/-- Welche Bemessungsgrundlage gilt. -/
inductive Bemessung where
  | ungekuerzt
  | verminderterBruttomonatsbezug
  deriving DecidableEq, Repr

/-- **§ 4 Abs 2** (ungekürzt für Sonderzahlungen, die Abfertigung nach § 56 Oö. LVBG, die Jubiläumszuwendung und die Treueabgeltung)
und **§ 2 Z 4 letzter Satz** (alle übrigen Ansprüche werden vom verminderten Bruttomonatsbezug errechnet). Ausgewiesen: die Liste
steht im Text, das Modell übernimmt sie.
@key 20001339/p4/abs2
@key 20001339/p2/z4 -/
def bemessung : Leistung → Bemessung
  | .sonderzahlung => .ungekuerzt
  | .abfertigung => .ungekuerzt
  | .jubilaeumszuwendung => .ungekuerzt
  | .treueabgeltung => .ungekuerzt
  | .sonstigerAnspruch => .verminderterBruttomonatsbezug

/-- Nur der sonstige Anspruch wird verringert (ausgewiesen: entfaltet `bemessung`). -/
theorem nur_sonstige_gekuerzt (l : Leistung) :
    bemessung l = .verminderterBruttomonatsbezug ↔ l = .sonstigerAnspruch := by
  cases l <;> decide

/-- Art des Dienstverhältnisses für § 3 Abs 1 Z 7: Vertragsbedienstete und Dienstnehmer haben die Grenze des Pensionsalters, Beamte nicht.
@nicht-modelliert 20001339/p1: Geltungsbereich (welches Dienstverhältnis unter die Verordnung fällt), die Dienstart ist eine Eingabe -/
inductive Dienstart where
  | beamter
  | vertragsbedienstet
  deriving DecidableEq, Repr

/-- Ergebnis der Zulassung nach § 3 Abs 1 bis 4. `genannteVoraussetzungenErfuellt` heißt nicht „ja“: die Zurverfügungstellung steht im
Ermessen („kann“), und ungenannte Voraussetzungen sind nicht geprüft. -/
inductive Zulassung where
  | ausgeschlossen
  | offen
  | genannteVoraussetzungenErfuellt
  deriving DecidableEq, Repr

/-- Eingaben für einen Antrag. Tatsachen sind Pflichtfelder, Wertungen haben keine Voreinstellung.
@key 20001339/p3/abs1/z1
@key 20001339/p3/abs1/z3
@key 20001339/p3/abs1/z4
@key 20001339/p3/abs1/z5
@key 20001339/p3/abs1/z6
@key 20001339/p3/abs1/z7
@key 20001339/p3/abs1/z8
@key 20001339/p3/abs1/z9
@key 20001339/p3/abs2/satz1
@key 20001339/p3/abs2/satz2
@key 20001339/p3/abs3
@nicht-modelliert 20001339/p2/z1: Begriff Fahrrad, als Tatsache eingegeben (`fahrradImSinn`)
@nicht-modelliert 20001339/p2/z3: Anschaffungs- und Leasingkosten, als Betrag eingegeben
@nicht-modelliert 20001339/p2/t1: Einleitung der Begriffsbestimmungen, ohne eigene Rechtsfolge
@nicht-modelliert 20001339/p2/s1: Schlussteil zu den Ziffern 1 bis 4, ohne eigene Rechtsfolge
@nicht-modelliert 20001339/p3/abs2/satz3: vorzeitiger Widerruf, Entscheidung im Einzelfall ohne Rechnung
@nicht-modelliert 20001339/p3/abs5: Abzug vom Nettomonatsbezug bei Wegfall der steuerlichen Begünstigung, „sofern nichts anderes vereinbart wird“
@nicht-modelliert 20001339/p5: Ausstattung, Schloss, Nutzung, Haftung, Instandhaltung und Versicherung sind Pflichten ohne Rechnung -/
structure Antrag where
  /-- Tag, an dem die Voraussetzungen geprüft werden (Annahme: Tag der Antragstellung). -/
  stichtag : Datum
  /-- **§ 2 Z 1:** Gegenstand ist ein Fahrrad im Sinn der Verordnung (antriebslos oder Pedelec, CO2-Wert 0); `false` schließt aus. -/
  fahrradImSinn : Bool
  /-- **§ 3 Abs 1 Z 1:** Exekutions- oder Insolvenzverfahren gegen die bzw. den Bediensteten anhängig. -/
  exekutionOderInsolvenz : Bool
  /-- **§ 3 Abs 1 Z 3:** ununterbrochene Dauer des Dienstverhältnisses in Monaten, einschließlich der angerechneten Lehrzeit und Überlassung. -/
  dienstzeitMonate : Nat
  /-- **§ 3 Abs 1 Z 4:** Altersteilzeit, Sabbatical oder Alters-Sabbatical vereinbart. -/
  altersteilzeitOderSabbatical : Bool
  /-- **§ 3 Abs 1 Z 5:** Karenz, Dienstfreistellung gegen Entfall der Bezüge oder gänzliche Außerdienststellung. -/
  karenzOderFreistellung : Bool
  /-- **§ 3 Abs 1 Z 6:** in den letzten zwei Jahren eine Dienstbeurteilung „nicht entsprechend“, „nicht zufriedenstellend“ oder „wenig zufriedenstellend“. -/
  schlechteBeurteilung : Bool
  /-- **§ 3 Abs 3:** der bzw. dem Bediensteten ist bereits ein Fahrrad zur Verfügung gestellt. -/
  bereitsFahrrad : Bool
  /-- Dienstart, für **§ 3 Abs 1 Z 7**. -/
  dienstart : Dienstart
  /-- **§ 3 Abs 1 Z 7:** Monate zwischen dem Ende der Zurverfügungstellung und dem gesetzlichen Pensionsantrittsalter; nur für `vertragsbedienstet` nötig. -/
  monateEndeBisPensionsalter : Option Nat
  /-- **§ 3 Abs 1 Z 8 erster Teil:** das Existenzminimum wird nicht gefährdet (Wertung). -/
  existenzminimum : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- **§ 3 Abs 1 Z 9:** die steuerliche Begünstigung (Sachbezugswert Null) besteht (Tatsache aus dem Steuerrecht, als Wertung eingegeben). -/
  steuerbegunstigung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- **§ 3 Abs 2 Satz 1:** verfügbare budgetäre Mittel (Wertung). -/
  budgetMittel : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- **§ 3 Abs 2 Satz 1:** keine dienstlichen Interessen entgegenstehen (Wertung). -/
  keineDienstlichenInteressen : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- **§ 3 Abs 2 Satz 2:** Dauer der Zurverfügungstellung in vollen Monaten. -/
  laufzeitMonate : Nat
  /-- **§ 3 Abs 4:** Bruttokaufpreis in Cent. -/
  kaufpreisCent : Nat
  /-- **§ 3 Abs 1 Z 8 zweiter Teil:** Bruttomonatsbezug in Cent (§ 2 Z 4 Satz 1 einschließlich Nebengebühren). -/
  bruttomonatCent : Nat
  /-- **§ 4 Abs 1:** Aufwandsbeitrag insgesamt in Cent, etwa aus `aufwandsbeitrag`. -/
  aufwandsbeitragCent : Nat

/-- Wertung ist `nein`. -/
def feststehendNein : AustrianLawLean.Grundlagen.Wertung.Wertung → Bool
  | .nein => true
  | _ => false

/-- Wertung ist `offen`. -/
def wertungUnentschieden : AustrianLawLean.Grundlagen.Wertung.Wertung → Bool
  | .offen => true
  | _ => false

/-- **§ 3 Abs 1 Z 7:** Der Abstand ist feststehend zu kurz, wenn ein Vertragsbediensteter höchstens 48 Monate bis zum Pensionsalter hat.
Fehlt der Abstand, ist es nicht feststehend (`false`); das regelt `offenBleibt`. -/
def pensionsabstandZuKurz (a : Antrag) : Bool :=
  match a.dienstart with
  | .beamter => false
  | .vertragsbedienstet =>
    match a.monateEndeBisPensionsalter with
    | some m => decide (m ≤ 48)
    | none => false

/-- Der Kaufpreis liegt feststehend außerhalb der Grenzen (`kaufpreisInGrenzen`). -/
def kaufpreisAusserhalb (a : Antrag) : Bool :=
  feststehendNein (kaufpreisInGrenzen a.stichtag a.kaufpreisCent)

/-- Der Abzug ist feststehend über einem Zehntel des Bruttomonatsbezugs. -/
def abzugZuHoch (a : Antrag) : Bool :=
  match abzugInGrenze a.aufwandsbeitragCent a.laufzeitMonate a.bruttomonatCent with
  | some false => true
  | _ => false

/-- **Feststehender Ausschluss:** Eine genannte Grenze oder Tatsache ist verfehlt, oder eine Wertung ist `nein`. Wird vor dem Offenen
ausgewertet.
@key 20001339/p3/abs1
@key 20001339/p3/abs2/satz1
@key 20001339/p3/abs2/satz2
@key 20001339/p3/abs3 -/
def feststehendAusgeschlossen (a : Antrag) : Bool :=
  a.exekutionOderInsolvenz || decide (a.dienstzeitMonate < 24) || a.altersteilzeitOderSabbatical
    || a.karenzOderFreistellung || a.schlechteBeurteilung || a.bereitsFahrrad || !a.fahrradImSinn
    || decide (60 < a.laufzeitMonate) || pensionsabstandZuKurz a
    || feststehendNein a.existenzminimum || feststehendNein a.steuerbegunstigung
    || feststehendNein a.budgetMittel || feststehendNein a.keineDienstlichenInteressen
    || kaufpreisAusserhalb a || abzugZuHoch a

/-- Etwas ist nicht berechenbar oder nicht entschieden: fehlende Grenze, nicht gegebener Pensionsabstand, Laufzeit null, ein Preis
zwischen den Lesarten der Erhöhung ab 2027, oder eine Wertung ist `offen`. -/
def offenBleibt (a : Antrag) : Bool :=
  (match a.dienstart with
    | .beamter => false
    | .vertragsbedienstet => a.monateEndeBisPensionsalter.isNone)
    || wertungUnentschieden (kaufpreisInGrenzen a.stichtag a.kaufpreisCent)
    || (abzugInGrenze a.aufwandsbeitragCent a.laufzeitMonate a.bruttomonatCent).isNone
    || wertungUnentschieden a.existenzminimum || wertungUnentschieden a.steuerbegunstigung
    || wertungUnentschieden a.budgetMittel || wertungUnentschieden a.keineDienstlichenInteressen

/-- **Zulassung nach § 3 Abs 1 bis 4** (Fassung ab 19. März 2026): Vor der Fassung `offen`. Sonst zuerst der feststehende Ausschluss, dann
das Offene, sonst `genannteVoraussetzungenErfuellt` (kein Anspruch, siehe Kopf). -/
def zulassung (a : Antrag) : Zulassung :=
  if !fassungGilt a.stichtag then .offen
  else if feststehendAusgeschlossen a then .ausgeschlossen
  else if offenBleibt a then .offen
  else .genannteVoraussetzungenErfuellt

/-- Vor der Fassung entscheidet das Modell nie (ausgewiesen: entfaltet `zulassung`). -/
theorem ooefahrradv_ausserhalb_offen (a : Antrag) (h : fassungGilt a.stichtag = false) :
    zulassung a = .offen := by
  unfold zulassung
  simp [h]

/-- Ein Ausschluss kommt nur aus einem feststehenden Grund (ausgewiesen: entfaltet `zulassung`). -/
theorem ausgeschlossen_nur_feststehend (a : Antrag) (h : zulassung a = .ausgeschlossen) :
    feststehendAusgeschlossen a = true := by
  unfold zulassung at h
  split at h
  · cases h
  · split at h
    · assumption
    · split at h
      · cases h
      · cases h

/-- Ein feststehender Ausschluss schlägt ein offenes Feld, ab der Fassung (ausgewiesen: entfaltet `zulassung`). -/
theorem ausgeschlossen_vor_offen (a : Antrag) (hz : fassungGilt a.stichtag = true)
    (hf : feststehendAusgeschlossen a = true) : zulassung a = .ausgeschlossen := by
  unfold zulassung
  simp [hz, hf]

/-- Abzug bleibt in der Grenze, wenn der Aufwandsbeitrag kleiner wird. -/
theorem abzug_monoton (b b' m x : Nat) (h : b' ≤ b) (hb : abzugInGrenze b m x = some true) :
    abzugInGrenze b' m x = some true := by
  unfold abzugInGrenze at *
  by_cases hm : m = 0
  · simp [hm] at hb
  · simp only [hm, ↓reduceIte] at hb ⊢
    have h2 : 10 * b ≤ m * x := by simpa using hb
    have h3 : 10 * b' ≤ m * x := Nat.le_trans (Nat.mul_le_mul_left 10 h) h2
    simpa using h3

/-- Beispielantrag: Tatsachen ohne Hindernis, alle Wertungen `ja`, Dienstzeit 36 Monate, Laufzeit 12 Monate, Bruttokaufpreis 2.400 Euro,
Bruttomonatsbezug 2.000 Euro, Aufwandsbeitrag 2.400 Euro. Annahme: Stichtag 1. September 2026. -/
def beispielAntrag : Antrag where
  stichtag := ⟨2026, 9, 1⟩
  fahrradImSinn := true
  exekutionOderInsolvenz := false
  dienstzeitMonate := 36
  altersteilzeitOderSabbatical := false
  karenzOderFreistellung := false
  schlechteBeurteilung := false
  bereitsFahrrad := false
  dienstart := .beamter
  monateEndeBisPensionsalter := none
  existenzminimum := .ja
  steuerbegunstigung := .ja
  budgetMittel := .ja
  keineDienstlichenInteressen := .ja
  laufzeitMonate := 12
  kaufpreisCent := 240000
  bruttomonatCent := 200000
  aufwandsbeitragCent := 240000

theorem beispiel_genannt : zulassung beispielAntrag = .genannteVoraussetzungenErfuellt := by
  decide

theorem ooefahrradv_beispiel_ausgeschlossen : zulassung { beispielAntrag with dienstzeitMonate := 23 } = .ausgeschlossen := by
  decide

theorem ooefahrradv_beispiel_offen : zulassung { beispielAntrag with budgetMittel := .offen } = .offen := by
  decide

/-- Grenzen des Kaufpreises, beide eingeschlossen. -/
theorem kaufpreis_grenzen :
    zulassung { beispielAntrag with kaufpreisCent := 77600 } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with kaufpreisCent := 77599 } = .ausgeschlossen ∧
    zulassung { beispielAntrag with kaufpreisCent := 800000 } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with kaufpreisCent := 800001 } = .ausgeschlossen := by
  decide

/-- Dienstzeit: 24 Monate genügen, 23 nicht. -/
theorem ooefahrradv_dienstzeit_grenze :
    zulassung { beispielAntrag with dienstzeitMonate := 24 } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with dienstzeitMonate := 23 } = .ausgeschlossen := by
  decide

/-- Pensionsabstand bei der Vertragsbediensteten: 49 Monate genügen, 48 nicht. -/
theorem ooefahrradv_pension_grenze :
    zulassung { beispielAntrag with dienstart := .vertragsbedienstet, monateEndeBisPensionsalter := some 49 } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with dienstart := .vertragsbedienstet, monateEndeBisPensionsalter := some 48 } = .ausgeschlossen := by
  decide

/-- Der Pensionsabstand gilt nicht für Beamte. -/
theorem pension_nur_vertragsbedienstete :
    zulassung { beispielAntrag with dienstart := .beamter, monateEndeBisPensionsalter := some 12 } = .genannteVoraussetzungenErfuellt := by
  decide

/-- Laufzeit: 60 Monate genügen, 61 nicht. -/
theorem ooefahrradv_laufzeit_grenze :
    zulassung { beispielAntrag with laufzeitMonate := 60, aufwandsbeitragCent := 240000 } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with laufzeitMonate := 61, aufwandsbeitragCent := 240000 } = .ausgeschlossen := by
  decide

/-- Abzug: genau ein Zehntel des Bruttomonatsbezugs ist erlaubt, ein Cent darüber nicht. -/
theorem abzug_grenze :
    abzugInGrenze 240000 12 200000 = some true ∧
    abzugInGrenze 240001 12 200000 = some false ∧
    abzugInGrenze 1 0 200000 = none := by
  decide

/-- Die Fassung vor dem 19. März 2026 ist nicht modelliert: dort bleibt jede Zulassung offen, auch bei einer verfehlten Dienstzeit. -/
theorem ooefahrradv_vor_fassung_offen :
    zulassung { beispielAntrag with stichtag := ⟨2026, 3, 18⟩, dienstzeitMonate := 23 } = .offen := by
  decide

/-- 2027 schließen 8.500 Euro in beiden Lesarten aus, auch nach der Erhöhung im August. -/
theorem ooefahrradv_2027_zu_teuer :
    zulassung { beispielAntrag with stichtag := ⟨2027, 1, 2⟩, kaufpreisCent := 850000 } = .ausgeschlossen ∧
    zulassung { beispielAntrag with stichtag := ⟨2027, 8, 1⟩, kaufpreisCent := 850000 } = .ausgeschlossen := by
  decide

/-- Obergrenze 2027: bis Juli 8.000 Euro oder rund 8.264 Euro, ab August rund 8.092 oder 8.359 Euro, je nach Lesart; dazwischen `offen`. -/
theorem kaufpreis_obergrenze_2027 :
    kaufpreisInGrenzen ⟨2027, 7, 31⟩ 800000 = .ja ∧ kaufpreisInGrenzen ⟨2027, 7, 31⟩ 800001 = .offen ∧
    kaufpreisInGrenzen ⟨2027, 7, 31⟩ 826401 = .offen ∧ kaufpreisInGrenzen ⟨2027, 7, 31⟩ 826402 = .nein ∧
    kaufpreisInGrenzen ⟨2027, 8, 1⟩ 809194 = .ja ∧ kaufpreisInGrenzen ⟨2027, 8, 1⟩ 809195 = .offen ∧
    kaufpreisInGrenzen ⟨2027, 8, 1⟩ 835898 = .offen ∧ kaufpreisInGrenzen ⟨2027, 8, 1⟩ 835899 = .nein := by
  decide

/-- Untergrenze 2027: bis Juli 776 Euro oder rund 802 Euro, ab August rund 785 oder 811 Euro, je nach Lesart; dazwischen `offen`. -/
theorem kaufpreis_untergrenze_2027 :
    kaufpreisInGrenzen ⟨2027, 1, 1⟩ 77599 = .nein ∧ kaufpreisInGrenzen ⟨2027, 1, 1⟩ 77600 = .offen ∧
    kaufpreisInGrenzen ⟨2027, 1, 1⟩ 80160 = .offen ∧ kaufpreisInGrenzen ⟨2027, 1, 1⟩ 80161 = .ja ∧
    kaufpreisInGrenzen ⟨2027, 8, 1⟩ 78491 = .nein ∧ kaufpreisInGrenzen ⟨2027, 8, 1⟩ 78492 = .offen ∧
    kaufpreisInGrenzen ⟨2027, 8, 1⟩ 81082 = .offen ∧ kaufpreisInGrenzen ⟨2027, 8, 1⟩ 81083 = .ja := by
  decide

/-- Die Grenztage: Fassungsbeginn, Jahreswechsel und das Ende der kundgemachten Beträge (ab 2028 `offen`, außer der Preis liegt unter 776 Euro
oder ein anderer Ausschluss steht fest). -/
theorem ooefahrradv_fassung_grenzen :
    zulassung { beispielAntrag with stichtag := ⟨2026, 3, 19⟩ } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with stichtag := ⟨2026, 12, 31⟩ } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with stichtag := ⟨2026, 12, 31⟩, kaufpreisCent := 800001 } = .ausgeschlossen ∧
    zulassung { beispielAntrag with stichtag := ⟨2027, 1, 1⟩ } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with stichtag := ⟨2027, 1, 1⟩, kaufpreisCent := 800001 } = .offen ∧
    zulassung { beispielAntrag with stichtag := ⟨2027, 12, 31⟩ } = .genannteVoraussetzungenErfuellt ∧
    zulassung { beispielAntrag with stichtag := ⟨2028, 1, 1⟩ } = .offen ∧
    zulassung { beispielAntrag with stichtag := ⟨2028, 1, 1⟩, dienstzeitMonate := 23 } = .ausgeschlossen ∧
    zulassung { beispielAntrag with stichtag := ⟨2028, 1, 1⟩, kaufpreisCent := 77599 } = .ausgeschlossen := by
  decide

end AustrianLawLean.OoeFahrradV
