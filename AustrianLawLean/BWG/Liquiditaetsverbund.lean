import AustrianLawLean.BWG.PufferGeltung

/-!
# Liquiditätsverbund (§ 27a BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 27a (`NOR40189821`).

Zitate:
* **§ 27a BWG:**
  * § 27a Satz 1: „Kreditinstitute, die einem Zentralinstitut angeschlossen sind, haben zur Sicherung der Finanzmarktstabilität an einem System des gemeinsamen Liquiditätsausgleichs teilzunehmen.“
  * § 27a Satz 2: „Dazu haben sie bei ihrem Zentralinstitut oder bei einem anderen vertraglich oder statutarisch festgelegten Kreditinstitut mit Sitz in einem Mitgliedstaat eine Liquiditätsreserve im Ausmaß von 10 vH der Spareinlagen und 20 vH der sonstigen Euro-Einlagen, höchstens jedoch 14 vH der gesamten Euro-Einlagen zu halten.“
  * § 27a Satz 3: „Das Kreditinstitut muss zur Entgegennahme von Einlagen berechtigt und auf Grund seiner Geschäftsstruktur geeignet sein, die sich aus Gewährleistung eines Liquiditätsverbundes ergebenden Anforderungen zu erfüllen.“
  * § 27a Satz 4: „Insbesondere hat es eine ausreichende Bonität aufzuweisen und liquide Mittel wie auch Refinanzierungsmöglichkeiten haben dauerhaft zur Verfügung zu stehen, um im Bedarfsfall rasch Liquiditätsunterstützung gewähren zu können.“
  * § 27a Satz 5: „Die Modalitäten der konkreten Leistungsbeziehung zwischen dem Zentralinstitut oder dem sonstigen Kreditinstitut, bei dem die Liquiditätsreserve gehalten wird, und den übrigen am Liquiditätsverbund teilnehmenden Kreditinstituten sind unter Bedachtnahme auf § 39 Abs. 1 vertraglich oder statutarisch zu regeln.“
  * § 27a Satz 6: „Die vertraglichen oder statutarischen Regelungen haben insbesondere zu enthalten:“
  * § 27a Z 1: „Die Voraussetzungen für die Versorgung der angeschlossenen Kreditinstitute mit Liquidität, im Bedarfsfall;“
  * § 27a Z 2: „die nähere Ausgestaltung der Leistungsverpflichtung des Zentralinstitutes oder sonstigen Kreditinstitutes, bei dem die liquiden Mittel gehalten werden, im Bedarfsfall;“
  * § 27a Z 3: „die Willensbildung, insbesondere die Beschlusserfordernisse, bei den entsprechenden Entscheidungen;“
  * § 27a Z 4: „eine Kündigungsfrist, die mindestens ein Jahr betragen muss.“
  * § 27a Schlussteil Satz 1: „Das Ausmaß der Liquiditätsreserve ist jeweils zum Ende der Monate März, Juni, September und Dezember nach dem Stand der Einlagen zu ermitteln und für das jeweils folgende Vierteljahr anzupassen.“
  * § 27a Schlussteil Satz 2: „Sinken die Einlagen um mehr als 20 vH unter den Stand der letzten maßgeblichen Berechnungsgrundlage, so kann das Kreditinstitut eine Anpassung zum nächstfolgenden Monatsletzten verlangen.“
  * § 27a Schlussteil Satz 3: „Sonstige Einlagen sind täglich fällige Gelder des Zahlungsverkehrs (Sichteinlagen), alle Kündigungs- und Festgelder sowie die Einlagen gegen Ausgabe von Kassenscheinen.“
  * § 27a Schlussteil Satz 4: „Einlagen gemäß Art. 27 Abs. 3 der Delegierten Verordnung (EU) 2015/61 zur Ergänzung der Verordnung (EU) Nr. 575/2013 in Bezug auf die Liquiditätsdeckungsanforderung an Kreditinstitute, ABl. Nr. L 11 vom 17.01.2015 S. 1, zählen nicht zur Bemessungsgrundlage der Liquiditätsreserve.“
  * § 27a Schlussteil Satz 5: „Dies gilt sinngemäß auch für Zentralinstitute, die gemäß § 30c von der Einhaltung der Liquiditätsanforderungen auf Einzelbasis freigestellt wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. § 27a: VwGH 13 Treffer (alle zu früheren Fassungen des § 27a mit demselben Reservesystem); Justiz und VfGH keine.

* **VwGH Ro 2015/02/0011** (24. April 2015, Serie auch Ro 2015/02/0012): Wer an ein Zentralinstitut „angeschlossen“ ist, richtet
  sich nach der Intensität der gesellschafts- und genossenschaftsrechtlichen Beziehungen, in einer Gesamtschau; das Gesetz knüpft
  an einen vorgefundenen Zustand an.
* **VwGH Ra 2015/02/0140** (20. November 2015): Der Liquiditätsausgleich nach § 27a ist mit der Kapitalverkehrsfreiheit (Art 63
  AEUV) vereinbar; die Reserve zählt zu den liquiden Aktiva der CRR.
* **VwGH Ro 2024/13/0019** (20. November 2024): zur Stabilitätsabgabe; nicht übernommen.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Beträge in Cent; die Spareinlagen sind Euro-Einlagen. Einlagen nach Art 27 Abs 3 der Delegierten Verordnung
(EU) 2015/61 sind in den eingegebenen Beträgen schon abgezogen.

## Nicht modelliert

* @nicht-modelliert p27a/t1/satz5, p27a/t1/satz6: Pflicht, die Leistungsbeziehung vertraglich oder statutarisch zu regeln; Inhalt in Z 1 bis 4.
* @nicht-modelliert p27a/z1, p27a/z2, p27a/z3: Inhalt der Regelungen ohne Maßstab.
* @nicht-modelliert p27a/s1/satz1: Ermittlungstage und Anpassung je Vierteljahr.
* @nicht-modelliert p27a/s1/satz3, p27a/s1/satz4, p27a/s1/satz5: Begriff der sonstigen Einlagen, Ausnahme und Anwendung auf freigestellte Zentralinstitute.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27a BWG: wer an einem Liquiditätsverbund teilnehmen muss und wie hoch die Reserve ist | `bwg_liquiditaet_teilnahme`, `bwg_liquiditaet_reserve`

namespace AustrianLawLean.BWG.Liquiditaetsverbund

open Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-- § 27a Satz 1: Muss das Institut an einem Liquiditätsverbund teilnehmen? Bei angeschlossenen Instituten `ja`, soweit § 3 es
    nicht ausnimmt; für andere sagt § 27a nichts (`offen`). * @key p27a/t1/satz1 -/
def teilnahmepflicht (investment : Bool) (u : Umfang) (angeschlossen : Bool) : Wertung :=
  unter investment u .liquiditaetsverbund (if angeschlossen then .ja else .offen)

/-- § 27a Satz 2: Hundertfaches der Mindestreserve: 10 vH der Spar- und 20 vH der sonstigen Euro-Einlagen, höchstens 14 vH aller.
    * @key p27a/t1/satz2 -/
def reserveHundertfach (spar sonstige : Nat) : Nat := min (10 * spar + 20 * sonstige) (14 * (spar + sonstige))

/-- Reicht die gehaltene Reserve? -/
def reserveReicht (gehalten spar sonstige : Nat) : Bool := decide (reserveHundertfach spar sonstige ≤ 100 * gehalten)

/-- § 27a Satz 3 und 4: Darf dieses Institut die Reserven halten? Fehlt die Einlagenberechtigung, die Eignung, die Bonität
    oder die dauerhafte Verfügbarkeit liquider Mittel, `nein`; sonst `offen` (weitere Anforderungen sind offen formuliert).
    * @key p27a/t1/satz3
    * @key p27a/t1/satz4 -/
def haltestelleGeeignet (einlagenberechtigt strukturGeeignet bonitaet liquideMittel : Bool) : Wertung :=
  if einlagenberechtigt && strukturGeeignet && bonitaet && liquideMittel then .offen else .nein

/-- § 27a Z 4: Kündigungsfrist der Regelung mindestens ein Jahr. * @key p27a/z4 -/
def kuendigungsfristZulaessig (monate : Nat) : Bool := decide (12 ≤ monate)

/-- § 27a Schlussteil: Bei einem Rückgang um mehr als 20 vH unter die letzte Berechnungsgrundlage kann das Institut eine
    Anpassung zum nächsten Monatsletzten verlangen. * @key p27a/s1/satz2 -/
def anpassungVerlangbar (grundlage aktuell : Nat) : Bool := decide (5 * aktuell < 4 * grundlage)

/-- **Teilnahme:** Angeschlossene Institute ja; ausgenommene nein; andere offen. -/
theorem bwg_liquiditaet_teilnahme :
    teilnahmepflicht false .keine true = .ja ∧ teilnahmepflicht false .keine false = .offen ∧
    teilnahmepflicht false (.teilweise .liquiditaet) true = .nein ∧ teilnahmepflicht false (.teilweise .wechselstube) true = .nein ∧
    teilnahmepflicht false .ganz true = .nein ∧ teilnahmepflicht true .keine true = .offen := by
  decide

/-- **Reserve:** Bei 500 Spar- und 500 sonstigen Einlagen ist es der Deckel von 14 vH (nicht 15 vH); bei nur Spareinlagen 10 vH.
    Die Reserve reicht genau beim Soll; mehr als 20 vH Rückgang erlaubt die Anpassung; die Kündigungsfrist ist mindestens ein Jahr. -/
theorem bwg_liquiditaet_reserve :
    reserveHundertfach 500 500 = 14000 ∧ reserveHundertfach 1000 0 = 10000 ∧ reserveHundertfach 0 1000 = 14000 ∧
    reserveHundertfach 900 100 = 11000 ∧
    reserveReicht 140 500 500 = true ∧ reserveReicht 139 500 500 = false ∧
    anpassungVerlangbar 1000 800 = false ∧ anpassungVerlangbar 1000 799 = true ∧
    kuendigungsfristZulaessig 12 = true ∧ kuendigungsfristZulaessig 11 = false ∧
    haltestelleGeeignet true true true true = .offen ∧ haltestelleGeeignet true true false true = .nein ∧
    reserveReicht 110 900 100 = true ∧ reserveReicht 109 900 100 = false := by
  decide

end AustrianLawLean.BWG.Liquiditaetsverbund
