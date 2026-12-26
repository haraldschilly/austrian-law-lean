import AustrianLawLean.VersVG.Rettung

/-!
# Die Versicherung holt sich das Geld vom Schuldigen (§ 67 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 67 (`NOR12026486`).

Hat jemand anderer den Schaden verschuldet, bekommt man sein Geld oft zuerst von der eigenen Versicherung. Die Forderung gegen den Schuldigen geht dann von selbst auf die Versicherung über.

* **Nur so viel, wie sie gezahlt hat.** Was die Versicherung nicht ersetzt, etwa den Selbstbehalt, kann man weiter selbst verlangen, und zwar zuerst: Reicht das Geld des Schuldigen nicht für beide, geht der Kunde vor.
* **Familie im selben Haushalt ist geschützt.** Von ihr holt sich die Versicherung nichts, außer bei Absicht. Auch Lebensgefährten gehören dazu.
* **Nicht verzichten:** Wer dem Schuldigen nachträglich den Schaden erlässt, verliert insoweit das Geld der Versicherung.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu § 67 (Justiz), dazu Suche in den Entscheidungstexten.

*Was übergeht*

* **OGH RS0080594** (`ECLI:AT:OGH0002:1970:RS0080594`): »Schadenersatzanspruch« ist weit zu verstehen; auch Rückgriff, Ausgleich und Bereicherung zählen dazu.
* **OGH RS0081344** (`ECLI:AT:OGH0002:1976:RS0081344`): Zahlt der Versicherer nur einen Teil, geht auch nur ein Teil über. **OGH RS0081196** (`ECLI:AT:OGH0002:1977:RS0081196`): Der Kunde hat den Vorrang; die Lücke soll der Versicherer spüren, nicht er.
* **OGH RS0081396** (`ECLI:AT:OGH0002:1985:RS0081396`): Es genügt, dass der Versicherer wirklich gezahlt hat, »ohne Rücksicht darauf […], ob eine Leistungspflicht bestand«.
* **OGH RS0081358** (`ECLI:AT:OGH0002:1957:RS0081358`): Für feste Beträge wie das Krankengeld einer privaten Versicherung gilt § 67 nicht.
* **OGH RS0109249** (`ECLI:AT:OGH0002:1998:RS0109249`): Der Versicherer erwirbt die Forderung »mit allen ihren Nachteilen«. **OGH RS0054674** (`ECLI:AT:OGH0002:1975:RS0054674`): Von einem Arbeitnehmer kann er daher nur verlangen, was der Arbeitgeber verlangen könnte.
* **OGH RS0081364** (`ECLI:AT:OGH0002:1957:RS0081364`): Leichtes Verschulden genügt.

*Gegen wen nicht*

* **OGH RS0081404** (`ECLI:AT:OGH0002:1988:RS0081404`): Der Lebensgefährte gehört zur Familie. Es kommt auf den Zeitpunkt des Schadens an (**OGH 7 Ob 289/03f** (`ECLI:AT:OGH0002:2004:0070OB00289.03F.0114.000`)).
* **OGH RS0020140** (`ECLI:AT:OGH0002:1962:RS0020140`): Ist der Übergang wegen der Familie ausgeschlossen, hilft dem Versicherer auch § 1042 ABGB nicht.
* **OGH RS0102985** (`ECLI:AT:OGH0002:1996:RS0102985`): Kein Rückgriff gegen eine GmbH, deren Geschäftsführer und Mitgesellschafter zugleich der Kunde ist. **OGH RS0122430** (`ECLI:AT:OGH0002:2007:RS0122430`): Umgekehrt schützt es nicht, wenn eine GmbH versichert ist und die Ehefrau des Schuldigen alle Anteile hat.
* **OGH RS0081376** (`ECLI:AT:OGH0002:1957:RS0081376`): Wer mitversichert ist, ist kein Dritter. **OGH RS0080562** (`ECLI:AT:OGH0002:1973:RS0080562`): Der Lenker ist in der Kasko nicht mitversichert.
* **OGH RS0134515** (`ECLI:AT:OGH0002:2023:RS0134515`): In der Gebäudeversicherung »kann« der Vertrag so zu verstehen sein, dass der Versicherer auf den Rückgriff verzichtet, wenn ein Mieter leicht fahrlässig war.

*Verzicht und Zahlung an den Falschen*

* **OGH RS0016571** (`ECLI:AT:OGH0002:1961:RS0016571`): Ein Autovermieter darf die Haftung des Mieters für leichte Fahrlässigkeit im Voraus ausschließen; das muss der Versicherer hinnehmen.
* **OGH RS0032911** (`ECLI:AT:OGH0002:1963:RS0032911`): Zahlt der Schuldige an den Geschädigten, ohne zu wissen, dass schon der Versicherer gezahlt hat, muss er nicht noch einmal zahlen. Dass er es hätte wissen müssen, genügt nicht.

## Befunde

* **Der Kunde bekommt seinen Schaden ganz, bevor die Versicherung etwas bekommt** (`versvg_regress_kunde_zuerst`): Das gilt für alle Zahlen, solange beide Quellen zusammen reichen.
* **Wer mitwohnt, zählt, nicht wer verwandt ist** (`versvg_regress_gegen_wen`): Der Bruder in der eigenen Wohnung muss zahlen, der Lebensgefährte im Haushalt nicht.

## Auslegung

* **Ansprüche und Schaden** betreffen nur Schäden der Art, die versichert ist; anderes geht nie über (RS0081226).
* **Verzicht:** Gab der Kunde die Forderung nach dem Schaden auf, zieht das Modell ab, was der Versicherer dafür bekommen hätte. Bei einem Ausschluss vor dem Schaden, der über das Übliche hinausgeht, gibt es kein Ergebnis.
* **Mitversicherte:** Das Modell schließt den Rückgriff gegen sie immer aus. RS0081376 sagt nur, dass sie keine Dritten sind; ob das auch gilt, wenn der Schaden gar nicht ihr eigenes versichertes Interesse betrifft, ist dort nicht entschieden.
* **Kenntnis und Zahlung am selben Tag:** `offen`.
* **Beträge** in Cent.

## Zeitlicher Bereich

Seit 6. April 1959 unverändert.

## Nicht modelliert

* Verjährung: Die Forderung behält durch den Übergang ihre eigene Frist (RS0080594).
* Mehrere Schuldige, die füreinander haften.
* Rückgriff des Haftpflichtversicherers gegen den eigenen Kunden und Sozialversicherung (§ 332 ASVG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67 VersVG (Übergang der Ersatzansprüche, Vorrang des Kunden, Familie, Verzicht), OGH RS0081196, RS0081404, RS0134515, RS0032911 | `versvg_regress_kunde_zuerst`, `versvg_regress_hoechstens`, `versvg_regress_betrag`, `versvg_regress_gegen_wen`, `versvg_regress_verzicht`, `versvg_regress_falscher_empfaenger`

namespace AustrianLawLean.VersVG.Regress

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **§ 67 Abs 1 Satz 1, 2:** Teil der Forderung gegen den Schuldigen, der auf den Versicherer übergeht. `gezahlt`: was er dem Kunden ersetzt hat; `forderung`: was der Schuldige schuldet. Zuerst wird der Kunde voll.

* @key p67/abs1/satz1
* @key p67/abs1/satz2 -/
def uebergang (schaden gezahlt forderung : Nat) : Nat := min gezahlt (forderung - (schaden - gezahlt))

/-- Um welche Art Versicherung es geht. -/
inductive Art where
  /-- Sie ersetzt den Schaden. -/
  | schaden
  /-- Sie zahlt einen festen Betrag, etwa Taggeld. -/
  | festerBetrag
  deriving DecidableEq, Repr

/-- Von wem der Versicherer Geld will. -/
inductive Schuldiger where
  /-- Ein Fremder oder ein Verwandter, der nicht im selben Haushalt lebt. -/
  | fremder
  /-- Ein Familienangehöriger oder Lebensgefährte, der beim Schaden im selben Haushalt lebte. -/
  | familieImHaushalt (absicht : Bool)
  /-- Jemand, der in diesem Vertrag mitversichert ist, und zwar mit dem Interesse, das der Schaden betrifft. -/
  | mitversichert
  /-- Eine GmbH, deren Geschäftsführer und Mitgesellschafter der Kunde ist. -/
  | eigeneGmbH
  /-- In der Gebäudeversicherung: ein Mieter, der leicht fahrlässig war, ohne dass der Vertrag etwas dazu sagt. -/
  | mieterLeichtFahrlaessig
  deriving DecidableEq, Repr

/-- **§ 67 Abs 2 mit der Rechtsprechung:** Kann der Versicherer von dieser Person etwas verlangen? `verzichtet`: Er hat im Vertrag auf den Rückgriff verzichtet.

* @key p67/abs2/satz1 -/
def rueckgriff (a : Art) (verzichtet : Bool) (s : Schuldiger) : Wertung :=
  if a = .festerBetrag || verzichtet then .nein
  else match s with
    | .fremder => .ja
    | .familieImHaushalt absicht => Wertung.ofBool absicht
    | .mitversichert | .eigeneGmbH => .nein
    | .mieterLeichtFahrlaessig => .offen

/-- Wie der Kunde auf die Forderung gegen den Schuldigen verzichtet hat. -/
inductive Verzicht where
  /-- Gar nicht. -/
  | keiner
  /-- Vor dem Schaden, im üblichen Rahmen, etwa für leichte Fahrlässigkeit eines Mieters. -/
  | vorherUeblich
  /-- Vor dem Schaden, weiter als üblich. -/
  | vorherWeiter
  /-- Nach dem Schaden, oder er hat eine Sicherheit aufgegeben. -/
  | nachher
  deriving DecidableEq, Repr

/-- **§ 67 Abs 1 Satz 3:** Was der Versicherer dann noch zahlen muss. `holbar`: was er vom Schuldigen bekommen hätte. `none`: nicht geklärt.

* @key p67/abs1/satz3 -/
def nachVerzicht (leistung holbar : Nat) : Verzicht → Option Nat
  | .keiner | .vorherUeblich => some leistung
  | .vorherWeiter => none
  | .nachher => some (leistung - holbar)

/-- **OGH RS0032911, § 1395 ABGB:** Ist der Schuldner frei, der an den bisherigen Gläubiger zahlt? Ja, solange er vom Übergang nichts wusste. -/
def befreit (kenntnis : Option Datum) (zahlung : Datum) : Wertung :=
  match kenntnis with
  | none => .ja
  | some k => if Datum.lt zahlung k then .ja else if zahlung = k then .offen else .nein

/-! ## Sätze -/

/-- **Der Kunde zuerst:** Reichen Versicherung und Schuldiger zusammen für den Schaden, bekommt der Kunde genau seinen Schaden, nicht mehr und nicht weniger, für alle Beträge. -/
theorem versvg_regress_kunde_zuerst (schaden gezahlt forderung : Nat) (h1 : gezahlt ≤ schaden) (h2 : forderung ≤ schaden) (h3 : schaden ≤ gezahlt + forderung) :
    gezahlt + (forderung - uebergang schaden gezahlt forderung) = schaden := by
  unfold uebergang; omega

/-- **Höchstens das Gezahlte** und höchstens die Forderung gehen über. -/
theorem versvg_regress_hoechstens (schaden gezahlt forderung : Nat) :
    uebergang schaden gezahlt forderung ≤ gezahlt ∧ uebergang schaden gezahlt forderung ≤ forderung := by
  unfold uebergang; omega

/-- **Beispiel:** 10.000 Euro Schaden, die Kasko zahlt 9.000 (Selbstbehalt 1.000). Haftet der andere ganz, holt sich die Kasko 9.000. Haftet er nur für die Hälfte, bekommt zuerst der Kunde seine 1.000, die Kasko 4.000. -/
theorem versvg_regress_betrag :
    uebergang 1000000 900000 1000000 = 900000 ∧ uebergang 1000000 900000 500000 = 400000 ∧ uebergang 1000000 900000 80000 = 0 ∧
    uebergang 1000000 1000000 500000 = 500000 := by decide

/-- **Gegen wen:** gegen Fremde ja, gegen die Familie im Haushalt nur bei Absicht. Beim leicht fahrlässigen Mieter kommt es auf den Vertrag an. -/
theorem versvg_regress_gegen_wen :
    rueckgriff .schaden false .fremder = .ja ∧ rueckgriff .schaden false (.familieImHaushalt false) = .nein ∧
    rueckgriff .schaden false (.familieImHaushalt true) = .ja ∧ rueckgriff .schaden false .mitversichert = .nein ∧
    rueckgriff .schaden false .eigeneGmbH = .nein ∧ rueckgriff .schaden false .mieterLeichtFahrlaessig = .offen ∧
    rueckgriff .schaden true .mieterLeichtFahrlaessig = .nein ∧ rueckgriff .festerBetrag false .fremder = .nein := by decide

/-- **Verzicht:** Wer dem Schuldigen nachträglich alles erlässt, verliert, was dort zu holen war. -/
theorem versvg_regress_verzicht :
    nachVerzicht 900000 900000 .nachher = some 0 ∧ nachVerzicht 900000 200000 .nachher = some 700000 ∧ nachVerzicht 900000 900000 .keiner = some 900000 ∧
    nachVerzicht 900000 900000 .vorherUeblich = some 900000 ∧ nachVerzicht 900000 900000 .vorherWeiter = none := by decide

/-- **Zahlung an den Falschen:** Wer nichts vom Übergang weiß, ist durch die Zahlung an den Geschädigten frei. -/
theorem versvg_regress_falscher_empfaenger :
    befreit none ⟨2026, 11, 2⟩ = .ja ∧ befreit (some ⟨2026, 11, 3⟩) ⟨2026, 11, 2⟩ = .ja ∧ befreit (some ⟨2026, 11, 2⟩) ⟨2026, 11, 2⟩ = .offen ∧
    befreit (some ⟨2026, 11, 1⟩) ⟨2026, 11, 2⟩ = .nein := by decide

end AustrianLawLean.VersVG.Regress
