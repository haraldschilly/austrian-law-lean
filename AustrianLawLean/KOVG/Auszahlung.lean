import AustrianLawLean.KOVG.Frist
import AustrianLawLean.KOVG.Witwenrente
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Mitwirkung, Zusammentreffen, Auszahlung und Sonderzahlung (§§ 62 bis 65, 67, 89, 98, 100, 109 KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 62 (`NOR12094356`), § 64 (`NOR40249294`), § 64a (`NOR40067159`), § 65
(`NOR12094360`), § 67 (`NOR40019716`), § 89 (`NOR40210401`), § 98 (`NOR40035595`), § 100 (`NOR40019723`), § 109
(`NOR12106022`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 62 laut RIS seit 1. 7. 1967, § 64a seit 1. 7. 2005, § 67 seit 1. 1. 2002 (§ 115 Abs 6),
§ 89 Abs 1 erster Satz seit 1. 1. 2003 (§ 115 Abs 7), sein zweiter Satz seit 1. 1. 2020 (Abs 18), § 98 seit 1. 1. 2003, § 100
seit 1. 1. 2002, § 109 seit 1. 1. 1992. Für frühere Tage geben die Funktionen mit Stichtag `none`; die früheren Fassungen sind nicht
verglichen. Keinen Stichtag prüfen `nachzahlungAusgeschlossen`, `mitOfg`, `bemessungsMde`, `elternEinkommenZusatz`,
`nachAnrechnungCent` und `innehaltenLebensbestaetigung`. Der Kalender von § 65 (keine Datumsangabe
im Wortlaut, Fassung seit 1957) wird ohne Stichtag gerechnet.

Zitate:
* **§ 62 KOVG:** „Er muß aber auf die Folgen seines Verhaltens nachweislich aufmerksam gemacht worden sein. Eine Nachzahlung
  für die Zeit der Ablehnung oder Einstellung der Versorgung unterbleibt.“
* **§ 65 KOVG:** „Die Ansprüche auf Unterhaltsrente nach dem Opferfürsorgegesetze bleiben unberührt.“
* **§ 109 KOVG:** „Alle Rentenempfänger haben Anspruch auf eine alljährlich am 1. Mai und am 1. Oktober fällig werdende
  Sonderzahlung in der Höhe der ihnen am Fälligkeitstage zustehenden Rentengebührnisse (§ 6 Abs. 1 Z 1 und Abs. 2 Z 1) mit
  Ausnahme des Kleider- und Wäschepauschales.“

## Rechtsprechung

* **VwGH 2000/09/0067** (ECLI:AT:VWGH:2001:2000090067.X01): »die Verweigerung der Durchführung von ärztlichen Untersuchungen
  nur dann zur (vorläufigen; vgl. dazu das E 18.6.1958, 2266/56, VwSlg 4708 A/1958) Einstellung der Versorgungsleistung
  führen darf, wenn diese Untersuchungen nach dem Stand der ärztlichen Wissenschaft nicht mit möglichen weiteren
  Gesundheitsschädigungen oder mit - je nach dem Gesamtleidenszustand - unzumutbaren Schmerzen verbunden sind«.
* **VwGH 87/09/0225** (ECLI:AT:VWGH:1989:1987090225.X03): auch »einen allenfalls notwendigen mehrtägigen stationären
  Aufenthalt in einer Krankenanstalt als eine solche ärztl. Untersuchung zu werten«.
* **VwGH 81/09/0015** (ECLI:AT:VWGH:1982:1981090015.X01): Die Behörde muss darlegen, »dass und warum die in Aussicht
  genommene stationäre Untersuchung des Bfrs für ihre Entscheidung im Grunde des § 18 KOVG 1957 wesentlich und deshalb
  unerlässlich ist«.

Abfragen beim VwGH am 26. 12. 2026: `KOVG §62` (25 Treffer, 10 gelesen), `KOVG §64a` (0), `KOVG §65` (2, beide zur
Beweiswürdigung).

## Befunde

* **Ohne nachweisliche Belehrung darf nicht eingestellt werden (`belehrung_noetig`).**
* **Bei verschiedenen Ereignissen sagt § 65 nur etwas über die Beschädigtenrente; die Hinterbliebenenrente bleibt ungeregelt
  (`verschiedene_ereignisse`).**
* **Die Sonderzahlung umfasst das Kleider- und Wäschepauschale nicht (`pauschale_ausgenommen`).**

**Annahmen:** (0) `auslandsueberweisung` und `innehaltenStaatsbuergerschaft` setzen voraus, dass der Empfänger im Ausland wohnt
(§ 100); der Tag des Einlangens der Erklärung zählt als Einlangen (Lesart, nicht die Postlauf-Regel des § 33 Abs 3 AVG).
(1) § 62 verlangt auch die Zumutbarkeit nach VwGH 2000/09/0067 und für stationäre Untersuchungen die
Unerlässlichkeit nach VwGH 81/09/0015 (dort eine Untersuchung zu § 18; die Übertragung auf alle stationären Untersuchungen ist
eine Analogie). (2) § 64a Abs 1 Satz 2 („wenn dies für den Versorgungsberechtigten günstiger ist“):
das Modell vergleicht die beiden Gesamtbeträge; bei Gleichstand bleibt die Regel des Satzes 1.

## Nicht modelliert

* § 64 Abs 2 und 3 (Gebührenfreiheit, Zustellgebühren); § 64 Abs 1 (Einkommensteuerfreiheit); § 98 Abs 1 Satz 1 (Barzahlung
  über die Postsparkasse).
* § 100 Abs 1 (inländischer Zahlungsempfänger, Beglaubigung), Abs 3 Satz 1 und 2 (Aufforderung und Frist): nur die Folge.
* Ob die Sonderzahlung wie die laufende Rente auf den vorhergehenden Werktag vorgezogen wird (§ 66 Abs 2 nennt nur den
  „Fälligkeitstag“ der Renten): offen, nicht gerechnet.

@nicht-modelliert 10008166/p64/abs2: Gebührenfreiheit für Amtshandlungen und Eingaben.
@nicht-modelliert 10008166/p64/abs3: Zustellgebühren trägt der Bund.
@nicht-modelliert 10008166/p64/abs1: Befreiung von der Einkommensteuer, ohne eigene Rechnung.
@nicht-modelliert 10008166/p100/abs1: Inländischer Zahlungsempfänger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62, 64a, 65, 67, 89, 98, 100, 109 KOVG, Mitwirkung, Zusammentreffen und Auszahlung | `kovg_mitwirkung_faelle`, `staatsbuergerschaft_frist`, `pauschale_ausgenommen`
namespace AustrianLawLean.KOVG.Auszahlung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-! ## Mitwirkung (§ 62) -/

/-- Was verweigert wird: Untersuchung ohne Aufenthalt, stationäre Untersuchung oder Angaben. -/
inductive Auftrag where
  | ambulant
  | stationaer
  | angaben
  deriving DecidableEq, Repr

/-- Die Lage nach § 62. -/
structure Mitwirkung where
  auftrag : Auftrag
  /-- Nicht erschienen nach schriftlicher Aufforderung zur ärztlichen Untersuchung oder unerlässliche Angaben verweigert. -/
  verweigert : Bool
  /-- Für das Nichterscheinen oder die Weigerung besteht ein triftiger Grund. -/
  triftigerGrund : Wertung
  /-- Auf die Folgen nachweislich aufmerksam gemacht. -/
  belehrt : Bool
  /-- Die Untersuchung ist ohne weitere Gefahr und unzumutbare Schmerzen (VwGH 2000/09/0067); bei Angaben ohne
  Bedeutung. -/
  zumutbar : Wertung
  /-- Die Angabe (Wortlaut) oder die stationäre Untersuchung (VwGH 81/09/0015) ist unerlässlich; bei einer
  Untersuchung ohne Aufenthalt ohne Bedeutung. -/
  unerlaesslich : Wertung

/-- § 62 Satz 1 und 2 KOVG: Darf die Versorgung abgelehnt oder eingestellt werden? (Ein „kann“, kein Muss.) `none` vor dem
1. 7. 1967.
@key 10008166/p62/t1 -/
def darfEingestellt (stichtag : Datum) (m : Mitwirkung) : Option Wertung :=
  if Datum.lt stichtag ⟨1967, 7, 1⟩ then none
  else if !m.verweigert || !m.belehrt then some .nein
  else
    let bedingung := match m.auftrag with
      | .ambulant => m.zumutbar
      | .stationaer => Wertung.und m.zumutbar m.unerlaesslich
      | .angaben => m.unerlaesslich
    some (Wertung.und (Wertung.nicht m.triftigerGrund) bedingung)

/-- § 62 Satz 2: ohne Belehrung nie. -/
theorem belehrung_noetig (s : Datum) (m : Mitwirkung) (hs : Datum.lt s ⟨1967, 7, 1⟩ = false) (h : m.belehrt = false) :
    darfEingestellt s m = some .nein := by
  simp [darfEingestellt, hs, h]

/-- § 62: die Fälle: triftiger Grund, Belehrung, Unzumutbarkeit, Unerlässlichkeit je nach Art des Auftrags. -/
theorem kovg_mitwirkung_faelle :
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .nein, true, .ja, .ja⟩ = some .ja ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .ja, true, .ja, .ja⟩ = some .nein ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .nein, false, .ja, .ja⟩ = some .nein ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .nein, true, .nein, .ja⟩ = some .nein ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .nein, true, .ja, .nein⟩ = some .nein ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.ambulant, true, .nein, true, .ja, .nein⟩ = some .ja ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.angaben, true, .nein, true, .nein, .ja⟩ = some .ja ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.angaben, true, .nein, true, .ja, .nein⟩ = some .nein ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .offen, true, .ja, .ja⟩ = some .offen ∧
    darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, false, .nein, true, .ja, .ja⟩ = some .nein ∧
    darfEingestellt ⟨1967, 6, 30⟩ ⟨.ambulant, true, .nein, true, .ja, .ja⟩ = none := by decide

/-- § 62 Satz 3 KOVG: Für die Zeit der Ablehnung oder Einstellung wird nicht nachgezahlt. Erfasst ist `tag` von
`ab` (eingeschlossen) bis vor `befolgt`, dem Tag, an dem dem Auftrag entsprochen wird.
@key 10008166/p62/t1 -/
def nachzahlungAusgeschlossen (ab befolgt tag : Datum) : Bool := Datum.le ab tag && Datum.lt tag befolgt

/-- § 62 Satz 3: der erste Tag der Einstellung ist erfasst, der Tag der Befolgung nicht mehr. -/
theorem nachzahlung_grenzen :
    nachzahlungAusgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    nachzahlungAusgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 4, 30⟩ = true ∧
    nachzahlungAusgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ = false ∧
    nachzahlungAusgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 2, 28⟩ = false := by decide

/-! ## Rundung (§ 67) -/

/-- § 67 KOVG: Geldleistungen werden auf volle 10 Cent gerundet (unter 5 Cent ab, von 5 Cent an auf). Ein Betrag in Cent.
`none` vor dem 1. 1. 2002, sonst `Witwenrente.runden10`.
@key 10008166/p67/t1 -/
def rundeCent (stichtag : Datum) (cent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none else some (Witwenrente.runden10 cent)

/-- § 67: die Grenze bei fünf Cent. -/
theorem kovg_rundung_grenze :
    rundeCent ⟨2026, 1, 1⟩ 12344 = some 12340 ∧ rundeCent ⟨2026, 1, 1⟩ 12345 = some 12350 ∧
    rundeCent ⟨2026, 1, 1⟩ 12340 = some 12340 ∧ rundeCent ⟨2001, 12, 31⟩ 12345 = none := by decide

/-! ## Zusammentreffen mit Ansprüchen (§§ 64a, 65) -/

/-- Welche Zusatzrente bei der Berechnung welcher Rente als Einkommen zählt (§ 64a Abs 1). -/
inductive Anrechnung where
  /-- Die Beschädigtenzusatzrente zählt bei der Hinterbliebenenrente als Einkommen. -/
  | beschaedigtenBeiHinterbliebenen
  /-- Die Witwen(Witwer)zusatzrente samt Zulage nach § 35a zählt bei der Beschädigtenzusatzrente als Einkommen. -/
  | witwenBeiBeschaedigten
  deriving DecidableEq, Repr

/-- § 64a Abs 1 KOVG: Beschädigtenrente trifft mit Hinterbliebenenrente zusammen: die Beschädigtenzusatzrente zählt bei
der Hinterbliebenenrente. Trifft sie mit einer Witwen(Witwer)rente zusammen, gilt die umgekehrte Anrechnung, wenn sie
günstiger ist. `gesamtA`: der Gesamtbetrag in Cent nach der
Regel des Satzes 1, `gesamtB`: bei der umgekehrten Anrechnung. `none` vor dem 1. 7. 2005.
@key 10008166/p64a/abs1 -/
def anrechnung (stichtag : Datum) (witwenrente : Bool) (gesamtA gesamtB : Nat) : Option Anrechnung :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ then none
  else some (if witwenrente && decide (gesamtA < gesamtB) then .witwenBeiBeschaedigten else .beschaedigtenBeiHinterbliebenen)

/-- § 64a Abs 1: günstiger heißt echt höher; bei Waisen- oder Elternrente gibt es die Umkehr nicht. -/
theorem guenstiger_grenze :
    anrechnung ⟨2026, 1, 1⟩ true 100000 100001 = some .witwenBeiBeschaedigten ∧
    anrechnung ⟨2026, 1, 1⟩ true 100000 100000 = some .beschaedigtenBeiHinterbliebenen ∧
    anrechnung ⟨2026, 1, 1⟩ true 100000 90000 = some .beschaedigtenBeiHinterbliebenen ∧
    anrechnung ⟨2026, 1, 1⟩ false 100000 200000 = some .beschaedigtenBeiHinterbliebenen ∧
    anrechnung ⟨2005, 6, 30⟩ true 1 2 = none := by decide

/-- § 64a Abs 2 KOVG: Bei Zusammentreffen von Witwen(Witwer)rente mit Elternrente zählen Witwen(Witwer)zusatzrente und
Zulage nach § 35a bei der Elternrente als Einkommen: deren Betrag in Cent.
@key 10008166/p64a/abs2 -/
def elternEinkommenZusatz (witwenZusatz zulage35a : Nat) : Nat := witwenZusatz + zulage35a

/-- § 64a Abs 2: beide Beträge zählen. -/
theorem eltern_summe : elternEinkommenZusatz 30000 5000 = 35000 := by decide

/-- Die Rente nach dem KOVG, um die es beim Zusammentreffen mit dem Opferfürsorgegesetz geht. -/
inductive Rentenart where
  | beschaedigten
  | hinterbliebenen
  deriving DecidableEq, Repr

/-- Die Folge des § 65 für diese Rente. -/
inductive Zusammen where
  /-- Gleiches Ereignis: Es gebührt nur die Rente nach dem KOVG. -/
  | nurKovg
  /-- Verschiedene Ereignisse: Beschädigtenrente gebührt nur nach dem KOVG; über andere Renten sagt der Satz nichts. -/
  | beschaedigtenrenteNurKovg
  /-- Das Gesetz sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 65 Satz 1 und 2 KOVG: Trifft Beschädigten- oder Hinterbliebenenrente mit Opferrente oder Hinterbliebenenrente nach
dem OFG zusammen. Unterhaltsrenten nach dem OFG bleiben unberührt (Satz 3) und sind hier nicht erfasst.
@key 10008166/p65/t1 -/
def mitOfg (art : Rentenart) (gleichesEreignis : Bool) : Zusammen :=
  match art, gleichesEreignis with
  | _, true => .nurKovg
  | .beschaedigten, false => .beschaedigtenrenteNurKovg
  | .hinterbliebenen, false => .nichtGeregelt

/-- § 65 Satz 2: bei verschiedenen Ereignissen nur die Beschädigtenrente geregelt. -/
theorem verschiedene_ereignisse :
    mitOfg .beschaedigten false = .beschaedigtenrenteNurKovg ∧ mitOfg .hinterbliebenen false = .nichtGeregelt ∧
    mitOfg .beschaedigten true = .nurKovg ∧ mitOfg .hinterbliebenen true = .nurKovg := by decide

/-- § 65 Satz 2 zweiter Halbsatz KOVG: die Minderung der Erwerbsfähigkeit, nach der die Beschädigtenrente zu bemessen ist.
Bei verschiedenen Ereignissen die durch alle insgesamt bedingte (`insgesamt`, eine Feststellung, keine Addition), sonst die
durch das eine Ereignis bedingte (`ausEinem`).
@key 10008166/p65/t1 -/
def bemessungsMde (gleichesEreignis : Bool) (ausEinem insgesamt : Nat) : Nat :=
  if gleichesEreignis then ausEinem else insgesamt

/-- § 65 Satz 2: Die Gesamtminderung zählt nur bei verschiedenen Ereignissen. -/
theorem gesamt_mde : bemessungsMde false 30 50 = 50 ∧ bemessungsMde true 30 50 = 30 := by decide

/-! ## Vorschüsse (§ 89) -/

/-- § 89 Abs 1 Satz 1 KOVG: Vorschuss möglich bei nachgewiesenem dringendem Bedarf und wahrscheinlich begründetem Anspruch
vor Abschluss des Ermittlungsverfahrens („kann“). `none` vor dem 1. 1. 2003.
@key 10008166/p89/abs1/satz1 -/
def vorschussMoeglich (stichtag : Datum) (bedarfNachgewiesen verfahrenLaeuft : Bool) (wahrscheinlich : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2003, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (bedarfNachgewiesen && verfahrenLaeuft)) wahrscheinlich)

/-- § 89 Abs 1 Satz 2 KOVG: Unter gleichen Voraussetzungen können Beschädigte, die nicht als Versicherte einem Träger der
Krankenversicherung angehören, vorläufig der ÖGK zugewiesen werden („können“). `none` vor dem 1. 1. 2020.
@key 10008166/p89/abs1/satz2 -/
def zuweisungOegkMoeglich (stichtag : Datum) (beschaedigter krankenversichert bedarfNachgewiesen verfahrenLaeuft : Bool)
    (wahrscheinlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (beschaedigter && !krankenversichert && bedarfNachgewiesen && verfahrenLaeuft)) wahrscheinlich)

/-- § 89 Abs 2 KOVG: Bei Anerkennung ist der Vorschuss auf die gebührenden Leistungen anzurechnen: der Restbetrag, nie
negativ.
@key 10008166/p89/abs2 -/
def nachAnrechnungCent (gebuehrt vorschuss : Nat) : Nat := gebuehrt - vorschuss

/-- § 89: Fälle. -/
theorem vorschuss_faelle :
    vorschussMoeglich ⟨2026, 1, 1⟩ true true .ja = some .ja ∧ vorschussMoeglich ⟨2026, 1, 1⟩ true false .ja = some .nein ∧
    vorschussMoeglich ⟨2026, 1, 1⟩ false true .ja = some .nein ∧ vorschussMoeglich ⟨2026, 1, 1⟩ true true .offen = some .offen ∧
    vorschussMoeglich ⟨2019, 12, 31⟩ true true .ja = some .ja ∧ vorschussMoeglich ⟨2002, 12, 31⟩ true true .ja = none ∧
    zuweisungOegkMoeglich ⟨2026, 1, 1⟩ true false true true .ja = some .ja ∧
    zuweisungOegkMoeglich ⟨2026, 1, 1⟩ true true true true .ja = some .nein ∧
    zuweisungOegkMoeglich ⟨2026, 1, 1⟩ false false true true .ja = some .nein ∧
    zuweisungOegkMoeglich ⟨2019, 12, 31⟩ true false true true .ja = none ∧
    nachAnrechnungCent 50000 20000 = 30000 ∧ nachAnrechnungCent 20000 50000 = 0 := by decide

/-! ## Auszahlung (§§ 98, 100) -/

/-- § 98 Abs 1 Satz 2 und Abs 2 KOVG: Überweisung statt Barzahlung nur auf Antrag, auf ein Konto bei einem inländischen
Institut, über das der Berechtigte allein verfügt, wenn er und das Institut der Rücküberweisung nach seinem Tod
ausdrücklich zustimmen. `true` heißt: die genannten Voraussetzungen liegen vor. `none` vor dem 1. 1. 2003.
@key 10008166/p98/abs1
@key 10008166/p98/abs2 -/
def ueberweisungZulaessig (stichtag : Datum) (antrag inlaendischesKonto alleinVerfuegung zustimmungBerechtigter
    zustimmungInstitut : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2003, 1, 1⟩ then none
  else some (antrag && inlaendischesKonto && alleinVerfuegung && zustimmungBerechtigter && zustimmungInstitut)

/-- § 98 Abs 3 KOVG: Ohne verlangte Lebensbestätigung ist mit der Auszahlung innezuhalten.
@key 10008166/p98/abs3 -/
def innehaltenLebensbestaetigung (verlangt vorgelegt : Bool) : Bool := verlangt && !vorgelegt

/-- § 100 Abs 2 KOVG: Zahlung ins Ausland nur auf begründetes Verlangen („kann“); sonst an einen inländischen Empfänger
(Abs 1). `none` vor dem 1. 1. 2002.
@key 10008166/p100/abs2 -/
def auslandsueberweisung (stichtag : Datum) (verlangt : Bool) (begruendet : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool verlangt) begruendet)

/-- § 100 Abs 3 KOVG: Liegt die Erklärung zur Staatsbürgerschaft bei Ablauf der sechs Monate nicht vor, ist mit der Rente
innezuhalten. `erklaerung`: Tag des Einlangens, `none`: noch keine. Bis zum Fristende `nein`. `ja`, solange nach Ablauf
keine vorliegt. `offen`, wenn das Ende auf einem freien Tag strittig ist, und ab einem verspäteten Einlangen (ob das
Innehalten dann endet, sagt der Satz nicht). `none` vor dem 1. 1. 2002.
@key 10008166/p100/abs3 -/
def innehaltenStaatsbuergerschaft (aufforderung tag : Datum) (erklaerung : Option Datum) : Option Wertung :=
  if Datum.lt aufforderung ⟨2002, 1, 1⟩ || Frist.beruehrt2020 aufforderung (Datum.plusMonate aufforderung 6) then none
  else
    let ende := Datum.plusMonate aufforderung 6
    let abgelaufen := Wertung.nicht (rechtzeitigMitOderOhneVerschiebung ende tag)
    match erklaerung with
    | none => some abgelaufen
    | some e =>
      if Datum.lt tag e then some abgelaufen
      else match rechtzeitigMitOderOhneVerschiebung ende e with
        | .ja => some .nein
        | _ => some (Wertung.und abgelaufen .offen)

/-- §§ 98 Abs 2 und 3, 100: die Fälle. -/
theorem auszahlung_faelle :
    ueberweisungZulaessig ⟨2026, 1, 1⟩ true true true true true = some true ∧
    ueberweisungZulaessig ⟨2026, 1, 1⟩ false true true true true = some false ∧
    ueberweisungZulaessig ⟨2026, 1, 1⟩ true false true true true = some false ∧
    ueberweisungZulaessig ⟨2026, 1, 1⟩ true true true true false = some false ∧
    ueberweisungZulaessig ⟨2002, 12, 31⟩ true true true true true = none ∧ innehaltenLebensbestaetigung true false = true ∧
    innehaltenLebensbestaetigung false false = false ∧ auslandsueberweisung ⟨2026, 1, 1⟩ true .offen = some .offen ∧
    auslandsueberweisung ⟨2026, 1, 1⟩ false .ja = some .nein := by decide

/-- § 100 Abs 3: Aufforderung am 2. März 2026, Ende am 2. September (Mittwoch). -/
theorem staatsbuergerschaft_frist :
    innehaltenStaatsbuergerschaft ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ none = some .nein ∧
    innehaltenStaatsbuergerschaft ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ none = some .ja ∧
    innehaltenStaatsbuergerschaft ⟨2026, 3, 2⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 9, 2⟩) = some .nein ∧
    innehaltenStaatsbuergerschaft ⟨2026, 3, 2⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 9, 3⟩) = some .offen ∧
    innehaltenStaatsbuergerschaft ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 9, 3⟩) = some .nein ∧
    innehaltenStaatsbuergerschaft ⟨2026, 3, 2⟩ ⟨2026, 9, 10⟩ (some ⟨2026, 10, 1⟩) = some .ja ∧
    innehaltenStaatsbuergerschaft ⟨2026, 3, 5⟩ ⟨2026, 9, 7⟩ none = some .offen := by decide +kernel

/-! ## Sonderzahlung (§ 109) -/

/-- § 109 KOVG: Am 1. Mai und am 1. Oktober eine Sonderzahlung. Rentenempfänger: in Höhe der an diesem Tag zustehenden
Rentengebührnisse ohne das Kleider- und Wäschepauschale (`gebuehrnisseCent` sind die Rentengebührnisse samt Pauschale,
`pauschaleCent` das darin enthaltene Pauschale). Wer nur ein Taschengeld nach § 56 Abs 4 als Schwerbeschädigter bekommt, hat Anspruch, die Höhe nennt Satz 2
nicht (`none`). Ohne beides 0. `none` auch an anderen Tagen, vor dem 1. 1. 1992 und bei einem Pauschale über den Gebührnissen.
@key 10008166/p109/t1 -/
def sonderzahlungCent (faellig : Datum) (rentenbezug schwerbeschaedigtMitTaschengeld : Bool)
    (gebuehrnisseCent pauschaleCent : Nat) : Option Nat :=
  if Datum.lt faellig ⟨1992, 1, 1⟩ || decide (gebuehrnisseCent < pauschaleCent) then none
  else if faellig.tag == 1 && (faellig.monat == 5 || faellig.monat == 10) then
    if rentenbezug then some (gebuehrnisseCent - pauschaleCent)
    else if schwerbeschaedigtMitTaschengeld then none
    else some 0
  else none

/-- § 109 Satz 1: Ein im Betrag enthaltenes Pauschale erhöht die Sonderzahlung nicht. -/
theorem pauschale_ausgenommen (s : Datum) (r t : Bool) (rente p : Nat) :
    sonderzahlungCent s r t (rente + p) p = sonderzahlungCent s r t rente 0 := by
  simp [sonderzahlungCent, Nat.not_lt.mpr (Nat.le_add_left p rente)]

/-- § 109: die Termine und die drei Fälle des Bezugs. -/
theorem sonderzahlung_termine :
    sonderzahlungCent ⟨2026, 5, 1⟩ true false 80000 2000 = some 78000 ∧
    sonderzahlungCent ⟨2026, 10, 1⟩ true true 80000 0 = some 80000 ∧
    sonderzahlungCent ⟨2026, 4, 1⟩ true false 80000 0 = none ∧ sonderzahlungCent ⟨2026, 5, 2⟩ true false 80000 0 = none ∧
    sonderzahlungCent ⟨2026, 5, 1⟩ false false 80000 0 = some 0 ∧
    sonderzahlungCent ⟨2026, 5, 1⟩ false true 0 0 = none ∧
    sonderzahlungCent ⟨1991, 10, 1⟩ true false 1 0 = none ∧ sonderzahlungCent ⟨2026, 5, 1⟩ true false 1 2 = none := by decide

/-! Grenztage und Randwerte -/
example : vorschussMoeglich ⟨2003, 1, 1⟩ true true .ja = some .ja := by decide +kernel
example : zuweisungOegkMoeglich ⟨2020, 1, 1⟩ true false true true .ja = some .ja := by decide +kernel
example : sonderzahlungCent ⟨1992, 5, 1⟩ true false 100 0 = some 100 ∧ sonderzahlungCent ⟨1992, 1, 1⟩ false false 100 0 = none ∧
    sonderzahlungCent ⟨1991, 5, 1⟩ true false 100 0 = none := by decide +kernel

end AustrianLawLean.KOVG.Auszahlung
