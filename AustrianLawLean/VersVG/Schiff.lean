import AustrianLawLean.UGB.SeeversicherungHavereiLast
import AustrianLawLean.VersVG.Praemienverzug
import AustrianLawLean.VersVG.Transport

/-!
# Versicherung eines Schiffes auf Flüssen und Seen (§ 129 Abs 2, § 130 Satz 2, §§ 132, 133, 138, 139, 141, 143, 146 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 129 (`NOR12026552`), § 130 (`NOR12026553`), § 132 (`NOR12026555`), § 133 (`NOR12026556`), § 138 (`NOR12026561`), § 139 (`NOR12026562`), § 141 (`NOR12026564`), § 143 (`NOR12026566`), § 146 (`NOR12026569`).

* **Gedeckt** ist jeder Schaden am Schiff und, was man nach einem Zusammenstoß anderen zahlen muss.
* **Fahrfehler:** Sie schaden erst bei grober Fahrlässigkeit, andere eigene Fehler schon bei leichter.
* **Nicht gedeckt:** Schäden, weil das Schiff nicht fahrtüchtig, schlecht ausgerüstet oder zu schwach besetzt losfuhr, und bloße Abnützung.
* **Dauer:** Bei einer Reise vom Beginn des Ladens bis zum Ende des Entladens.
* **Kündigung unterwegs:** Kündigt der Versicherer, weil die Gefahr ohne Willen des Kunden größer oder das Schiff verkauft wurde, wirkt das erst nach der Reise. Bei anderen Gründen, etwa einer unbezahlten Prämie, gilt das nicht.
* **Große Haverei:** Beiträge zahlt der Versicherer nur, soweit er auch für den Unfall dahinter haftet.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 129 bis 148 (Justiz), dazu Suche in den Entscheidungstexten. Zur Versicherung von Binnenschiffen fand sich keine eigene Entscheidung.

* **OGH 7 Ob 168/01h** (`ECLI:AT:OGH0002:2001:0070OB00168.01H.0711.000`): § 132 betrifft »ausschließlich die Schiffsversicherung«, nicht die Güter.

## Befunde

* **Leichter Fahrfehler zahlt der Versicherer, andere leichte Fehler nicht** (`versvg_schiff_verschulden`).
* **Auch der Schaden der anderen** (`versvg_schiff_gedeckt`): Nach einem Zusammenstoß ersetzt die Versicherung des Schiffes auch, was der Kunde dem anderen schuldet.
* **Vertrag abgelaufen, Schiff unterwegs** (`versvg_schiff_auf_zeit`): Der Schutz dauert bis zur Ankunft, außer der Kunde hat das vor der Abfahrt ausgeschlossen.
* **Nicht gemeldet und doch gedeckt** (`versvg_schiff_schweigen`): Wird unterwegs die Gefahr ohne Willen des Kunden größer oder das Schiff verkauft, schadet es bis zum Ende der Reise nicht, dass niemand es gemeldet hat. Wer die Gefahr selbst erhöht, hat diesen Schutz nicht.

## Auslegung

* **Beginn- und Endtag:** Das Gesetz stellt auf Zeitpunkte ab, das Modell rechnet mit Tagen. An diesen Tagen: `offen`.
* **Reise aufgegeben:** Dann zählen Ankunft und Entladen dort, wo sie aufhört.
* **Nicht mehr zu reparieren:** § 141 Abs 2 sagt nichts dazu: kein Ergebnis.
* **Geopferte eigene Güter nach einem Unfall, für den der Versicherer nicht haftet:** § 836 UGB nennt nur die Beiträge. Das Modell behandelt das Opfer gleich, weil § 133 Abs 1 Satz 2 es ihnen gleichstellt (Folgerung).
* **Große Haverei und Summe:** Ob die Summe und eine zu niedrige Versicherung die Beiträge begrenzen, ist nicht geklärt (`UGB.SeeversicherungHavereiLast.haftung835Cent`). `haverei` nennt den Betrag davor.
* **Auch für Ware auf dem Schiff:** §§ 133 und 146 sprechen allgemein von der Versicherung gegen die Gefahren der Binnenschifffahrt. Sie gelten darum auch für Güter, die auf Flüssen und Seen versichert sind (Folgerung).
* **Zusammenstoß und Summe:** Eigener und fremder Schaden werden im Modell zusammen durch die Summe begrenzt (Folgerung aus § 50).
* **Reparatur bei zu niedriger Summe:** Auch hier wird nach § 56 gekürzt (Folgerung; das Kapitel nimmt das Schiff davon nicht aus).
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

Seit 6. April 1959 unverändert.

## Nicht modelliert

* Von §§ 835 bis 839 UGB, die sagen, was der Versicherer bei der großen Haverei schuldet, rechnet dieses Modul nur § 836 und die gehörige Abrechnung. Anfechtung, Ausfall und fehlendes Verfahren stehen in `UGB.SeeversicherungHavereiLast`.
* Wie die Kosten der Reparatur berechnet werden (§§ 709, 710 UGB, `UGB.HavereiVerguetung.verguetung710`); hier sind sie eine Eingabe, nach dem Abzug.
* Kürzung bei zu niedriger Summe in `haftung`; für die Reparatur rechnet sie `reparaturersatz`.
* Kündigung und Meldung außerhalb einer Reise (`VersVG.Gefahrerhoehung`, `VersVG.Veraeusserung`).
* Seeschiffe (§ 186).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 129 Abs 2, § 130 Satz 2, §§ 132, 133, 138, 139, 141, 143, 146 VersVG (Versicherung von Binnenschiffen: Gefahren, Zusammenstoß, Haverei, Dauer, Wert, Kündigung unterwegs, Meldung), OGH 7 Ob 168/01h | `versvg_schiff_gedeckt`, `versvg_schiff_verschulden`, `versvg_schiff_untauglich`, `versvg_schiff_haverei`, `versvg_schiff_reise`, `versvg_schiff_entladen`, `versvg_schiff_auf_zeit`, `versvg_schiff_wert`, `versvg_schiff_kuendigung`, `versvg_schiff_schweigen`, `versvg_schiff_melden`

namespace AustrianLawLean.VersVG.Schiff

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Obliegenheit (Verschulden)
open AustrianLawLean.VersVG.Praemienverzug (spaeter)
open AustrianLawLean.VersVG.Versicherungswert (anteilig)

/-! ## Was gedeckt ist -/

/-- Ein Schaden während der versicherten Zeit. Beträge in Cent. -/
structure Fall where
  /-- Der Kunde hat ihn beim Führen des Schiffes verursacht. -/
  fahrfehler : Bool
  /-- Verschulden des Kunden; `unverschuldet`, wenn ihn keines trifft. -/
  verschulden : Verschulden
  /-- Er kommt daher, dass das Schiff nicht fahrtüchtig, nicht gehörig ausgerüstet oder nicht gehörig bemannt losfuhr. -/
  untauglichLosgefahren : Bool
  /-- Er ist nur eine Folge von Abnützung, Alter, Fäulnis oder Wurmfraß. -/
  nurAbnuetzung : Bool
  /-- Schaden am eigenen Schiff. -/
  eigener : Nat
  /-- Was der Kunde anderen wegen eines Zusammenstoßes von Schiffen ersetzen muss. -/
  fremder : Nat
  deriving DecidableEq, Repr

/-- **§ 130:** Entfällt die Haftung wegen des Verschuldens?

* @key p130/t1/satz1
* @key p130/t1/satz2 -/
def verschuldenSchadet (fahrfehler : Bool) (v : Verschulden) : Bool :=
  Transport.verschuldenSchadet false fahrfehler .kunde v

/-- **§ 129 Abs 2, § 132:** Wofür der Versicherer haftet, höchstens die Summe. Bei zu niedriger Versicherung wird davor noch gekürzt (§ 56); das ist hier nicht gerechnet.

* @key p129/abs2/satz1
* @key p129/abs2/satz2
* @key p132/abs1/satz1
* @key p132/abs2/satz1 -/
def haftung (summe : Nat) (f : Fall) : Nat :=
  if verschuldenSchadet f.fahrfehler f.verschulden || f.untauglichLosgefahren || f.nurAbnuetzung then 0 else min summe (f.eigener + f.fremder)

/-- **§ 133 mit § 836 UGB:** Ersatz bei großer Haverei, wenn also Schiff oder Ladung geopfert wurden, um beide zu retten. `beitrag`: was der Kunde dazu beitragen muss; `aufopferung`: was er opferte. Sie zählt nur eigens, wenn ausschließlich eigene Güter an Bord waren und darum niemand beiträgt. `nichtGetragen`: Teil davon aus einem Unfall, für den der Versicherer nicht haftet, etwa weil das Schiff nicht fahrtüchtig losfuhr. Betrag vor einer Grenze durch die Summe.

* @key p133/abs1/satz1
* @key p133/abs1/satz2
* @key p133/abs2/satz1 -/
def haverei (nurEigeneGueter : Bool) (beitrag aufopferung nichtGetragen : Nat) : Nat :=
  UGB.SeeversicherungHavereiLast.beitragNach836Cent (if nurEigeneGueter then beitrag + aufopferung else beitrag) nichtGetragen

/-- **§ 133 Abs 2 mit §§ 835, 837 UGB:** Bestimmt die Abrechnung der großen Haverei (Dispache), was der Versicherer schuldet? `gehoerig`: am richtigen Ort und nach dem Recht dieses Ortes aufgestellt, oder der Versicherer kann eine Abweichung nach § 837 Abs 1 UGB nicht anfechten. `zugestimmt`: Er war einverstanden, dass der Schiffer sie aufstellt. Einen eigenen Schaden des Kunden, der zu Unrecht als große Haverei zählt, kann er immer anfechten (§ 837 Abs 3 UGB).

* @key p133/abs2/satz2 -/
def abrechnungBindet (gehoerig vomSchiffer zugestimmt : Bool) : Bool := gehoerig && (!vomSchiffer || zugestimmt)

/-! ## Dauer -/

/-- Eine Reise des Schiffes. Wird sie aufgegeben, zählt der Ort, wo sie aufhört. -/
structure Reise where
  /-- Beginn des Ladens; `none`: keine Ladung. -/
  ladebeginn : Option Datum
  /-- Abfahrt. -/
  abfahrt : Datum
  /-- Ankunft am Bestimmungsort. -/
  ankunft : Datum
  /-- Ende des Entladens; `none`: nichts zu entladen. -/
  entladen : Option Datum
  /-- Tag, an dem ohne ungebührliche Verzögerung durch den Kunden fertig entladen gewesen wäre. -/
  ohneVerzoegerung : Option Datum
  /-- Beginn des Ladens für eine neue Reise, falls vor dem Ende des Entladens. -/
  neueLadung : Option Datum
  deriving DecidableEq, Repr

/-- Der frühere Tag, falls der zweite angegeben ist. -/
def frueher (a : Datum) (b : Option Datum) : Datum :=
  match b with
  | none => a
  | some b => if Datum.lt b a then b else a

/-- **§ 138 Abs 1 Satz 1:** Beginn der Versicherung für eine Reise.

* @key p138/abs1/satz1 -/
def beginn (r : Reise) : Datum := r.ladebeginn.getD r.abfahrt

/-- Passen die Tage zusammen? Laden vor der Abfahrt, Ankunft danach, alles Weitere erst nach der Ankunft. -/
def stimmig (r : Reise) : Bool :=
  r.ladebeginn.all (fun l => Datum.le l r.abfahrt) && Datum.le r.abfahrt r.ankunft &&
  [r.entladen, r.ohneVerzoegerung, r.neueLadung].all fun t => t.all fun t => Datum.le r.ankunft t

/-- **§ 138:** Ende der Versicherung für eine Reise. `none`: Die Tage passen nicht zusammen.

* @key p138/abs1/satz2
* @key p138/abs1/satz3
* @key p138/abs2/satz1
* @key p138/abs3/satz1 -/
def ende (r : Reise) : Option Datum :=
  if !stimmig r then none else match r.entladen with
  | none => some r.ankunft
  | some e => some (frueher (frueher e r.ohneVerzoegerung) r.neueLadung)

/-- **§ 138:** Ist das Schiff an diesem Tag versichert? Am ersten und letzten Tag: `offen`. `none`: Die Tage der Reise passen nicht zusammen. -/
def versichert (r : Reise) (tag : Datum) : Option Wertung :=
  (ende r).map fun e => if Datum.lt tag (beginn r) || Datum.lt e tag then .nein else if tag = beginn r || tag = e then .offen else .ja

/-- **§ 139:** Ende einer Versicherung auf Zeit. `unterwegs`: Das Schiff war beim Ablauf unterwegs; `r`: die Fahrt bis zum nächsten Bestimmungsort; `ausgeschlossen`: Der Kunde hat die Verlängerung ausgeschlossen, bevor es losfuhr. `none`: Die Tage passen nicht zusammen.

* @key p139/t1/satz1
* @key p139/t1/satz2 -/
def endeAufZeit (ablauf : Datum) (unterwegs ausgeschlossen : Bool) (r : Reise) : Option Datum :=
  if !unterwegs || ausgeschlossen then some ablauf else if Datum.lt ablauf r.abfahrt || Datum.lt r.ankunft ablauf then none else ende r

/-! ## Wert -/

/-- **§ 141 mit §§ 50, 56:** Entschädigung für das beschädigte Schiff: die Kosten der Reparatur, höchstens die Summe. `kosten`: berechnet nach §§ 709, 710 UGB. War das Schiff oder das ersetzte Teil schon ein Jahr in Gebrauch, ist also meist ein Drittel als Unterschied zwischen alt und neu abgezogen, dazu der Wert der alten Stücke (`UGB.HavereiVerguetung.verguetung710`). Ist die Summe kleiner als der Wert, wird im selben Verhältnis gekürzt. `wertZuBeginn`: Wert beim Beginn der Versicherung; er gilt auch beim Schaden, spätere Änderungen zählen nicht. `none`: Das Schiff ist nicht zu reparieren, dazu sagt der Absatz nichts.

* @key p141/abs1/satz1
* @key p141/abs1/satz2
* @key p141/abs2/satz1 -/
def reparaturersatz (summe wertZuBeginn : Nat) (reparierbar : Bool) (kosten : Nat) : Option Nat :=
  if reparierbar then some (min summe (anteilig kosten summe wertZuBeginn)) else none

/-! ## Unterwegs -/

/-- Weshalb der Versicherer kündigt oder was nicht gemeldet wurde. -/
inductive Grund where
  /-- Die Gefahr wurde ohne Willen des Kunden größer. -/
  | gefahrOhneWillen
  /-- Das Schiff wurde verkauft. -/
  | verkauf
  /-- Es wurde zwangsweise versteigert. -/
  | zwangsversteigerung
  /-- Etwas anderes, etwa eine unbezahlte Prämie, oder der Kunde hat die Gefahr selbst erhöht. -/
  | anderer
  deriving DecidableEq, Repr

/-- Lage bei der Kündigung oder beim Schaden. -/
structure Lage where
  /-- Weshalb gekündigt wurde oder was nicht gemeldet wurde. -/
  grund : Grund
  /-- Das Schiff war unterwegs, bei der Kündigung oder beim Schaden. -/
  unterwegs : Bool
  /-- Die Meldung war schon vor Beginn der Reise versäumt. -/
  vorherVersaeumt : Bool
  /-- Der Versicherer wusste es trotzdem schon vor Beginn der Reise. -/
  vorherBekannt : Bool
  deriving DecidableEq, Repr

/-- **§ 143 Abs 1 bis 3:** Schützt die laufende Reise den Kunden?

* @key p143/abs2/satz1
* @key p143/abs3/satz1 -/
def reiseSchuetzt (l : Lage) : Bool := l.grund ≠ .anderer && l.unterwegs && (!l.vorherVersaeumt || l.vorherBekannt)

/-- **§ 143 Abs 1 Satz 1:** Tag, ab dem die Kündigung des Versicherers wirkt. `sonst`: Tag nach den allgemeinen Regeln.

* @key p143/abs1/satz1 -/
def kuendigungWirkt (l : Lage) (sonst reiseende : Datum) : Datum := if reiseSchuetzt l then spaeter sonst reiseende else sonst

/-- **§ 143 Abs 1 Satz 2:** Schadet es dem Kunden, dass er nicht gemeldet hat? `none`: Es gelten die allgemeinen Regeln.

* @key p143/abs1/satz2 -/
def schweigenSchadet (l : Lage) : Option Bool := if reiseSchuetzt l then some false else none

/-- **§ 146:** Muss der Kunde einen Unfall von Schiff oder Ladung unverzüglich melden? `erheblich`: Er ist für die versicherte Gefahr erheblich. Dann ist egal, ob der Kunde selbst etwas bekommt. `anspruch`: Er bekommt etwas; dann muss er den Unfall schon als Versicherungsfall melden (§ 33 Abs 1).

* @key p146/t1/satz1 -/
def mussMelden (weiss erheblich anspruch : Bool) : Bool := weiss && (erheblich || anspruch)

/-! ## Sätze -/

/-- Zusammenstoß: 20.000 Euro eigener Schaden, 30.000 Euro beim anderen Schiff, durch leichte Fahrlässigkeit am Steuer. -/
def zusammenstoss : Fall := ⟨true, .leichteFahrlaessigkeit, false, false, 2000000, 3000000⟩

/-- **Gedeckt** sind eigener und fremder Schaden, zusammen bis zur Summe. -/
theorem versvg_schiff_gedeckt : haftung 10000000 zusammenstoss = 5000000 ∧ haftung 4000000 zusammenstoss = 4000000 := by decide

/-- **Verschulden:** Ein leichter Fahrfehler schadet nicht, ein grober schon. Bei anderen Fehlern schadet auch leichte Fahrlässigkeit. -/
theorem versvg_schiff_verschulden :
    haftung 10000000 { zusammenstoss with verschulden := .groberFahrlaessigkeit } = 0 ∧ haftung 10000000 { zusammenstoss with fahrfehler := false } = 0 ∧
    haftung 10000000 { zusammenstoss with fahrfehler := false, verschulden := .unverschuldet } = 5000000 := by decide

/-- **Untauglich losgefahren oder nur abgenützt:** nicht gedeckt. -/
theorem versvg_schiff_untauglich :
    haftung 10000000 { zusammenstoss with untauglichLosgefahren := true } = 0 ∧ haftung 10000000 { zusammenstoss with nurAbnuetzung := true } = 0 := by decide

/-- **Große Haverei:** Beiträge sind gedeckt, das eigene Opfer eigens nur, wenn sonst niemand Ladung an Bord hat. Haftet der Versicherer für den Unfall nicht, zahlt er auch hier nichts. Die Abrechnung muss gehörig aufgestellt sein; stammt sie vom Schiffer, muss er außerdem zugestimmt haben. -/
theorem versvg_schiff_haverei :
    haverei false 100000 400000 0 = 100000 ∧ haverei true 0 400000 0 = 400000 ∧ haverei true 100000 400000 0 = 500000 ∧
    haverei false 1000000 0 1000000 = 0 ∧ haverei false 1000000 0 400000 = 600000 ∧ haverei true 0 400000 400000 = 0 ∧
    abrechnungBindet true true true = true ∧ abrechnungBindet true true false = false ∧ abrechnungBindet true false false = true ∧
    abrechnungBindet false true true = false ∧ abrechnungBindet false false false = false := by decide

/-- Laden am 1. Juni, Abfahrt am 3., Ankunft am 10., entladen bis 14. Juni. -/
def fahrt : Reise := ⟨some ⟨2026, 6, 1⟩, ⟨2026, 6, 3⟩, ⟨2026, 6, 10⟩, some ⟨2026, 6, 14⟩, none, none⟩

/-- **Reise:** versichert vom Beginn des Ladens bis zum Ende des Entladens, ohne Ladung von der Abfahrt bis zur Ankunft. -/
theorem versvg_schiff_reise :
    versichert fahrt ⟨2026, 5, 31⟩ = some .nein ∧ versichert fahrt ⟨2026, 6, 1⟩ = some .offen ∧ versichert fahrt ⟨2026, 6, 2⟩ = some .ja ∧ versichert fahrt ⟨2026, 6, 13⟩ = some .ja ∧
    versichert fahrt ⟨2026, 6, 14⟩ = some .offen ∧ versichert fahrt ⟨2026, 6, 15⟩ = some .nein ∧
    versichert { fahrt with ladebeginn := none } ⟨2026, 6, 2⟩ = some .nein ∧ versichert { fahrt with ladebeginn := none } ⟨2026, 6, 3⟩ = some .offen ∧
    versichert { fahrt with ladebeginn := none } ⟨2026, 6, 4⟩ = some .ja ∧ versichert { fahrt with entladen := none } ⟨2026, 6, 11⟩ = some .nein := by decide

/-- **Entladen verzögert oder neu geladen:** Dann endet der Schutz früher. Tage, die nicht zusammenpassen, geben kein Ergebnis. -/
theorem versvg_schiff_entladen :
    ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 12⟩ } = some ⟨2026, 6, 12⟩ ∧ ende { fahrt with neueLadung := some ⟨2026, 6, 13⟩ } = some ⟨2026, 6, 13⟩ ∧
    ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 12⟩, neueLadung := some ⟨2026, 6, 13⟩ } = some ⟨2026, 6, 12⟩ ∧
    ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 16⟩ } = some ⟨2026, 6, 14⟩ ∧
    ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 10⟩ } = some ⟨2026, 6, 10⟩ ∧ ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 9⟩ } = none ∧
    ende { fahrt with neueLadung := some ⟨2026, 6, 9⟩ } = none ∧ ende { fahrt with entladen := some ⟨2026, 6, 9⟩ } = none ∧
    ende { fahrt with ankunft := ⟨2026, 6, 2⟩ } = none ∧ ende { fahrt with ladebeginn := some ⟨2026, 6, 4⟩ } = none ∧
    versichert { fahrt with ankunft := ⟨2026, 6, 2⟩ } ⟨2026, 6, 2⟩ = none ∧
    ende { fahrt with ladebeginn := some ⟨2026, 6, 3⟩, ankunft := ⟨2026, 6, 3⟩ } = some ⟨2026, 6, 14⟩ := by decide

/-- **Auf Zeit versichert:** Läuft der Vertrag am 5. Juni ab, während das Schiff fährt, gilt er bis zum Ende des Entladens. -/
theorem versvg_schiff_auf_zeit :
    endeAufZeit ⟨2026, 6, 5⟩ true false fahrt = some ⟨2026, 6, 14⟩ ∧ endeAufZeit ⟨2026, 6, 5⟩ true true fahrt = some ⟨2026, 6, 5⟩ ∧
    endeAufZeit ⟨2026, 6, 5⟩ false false fahrt = some ⟨2026, 6, 5⟩ ∧ endeAufZeit ⟨2026, 6, 5⟩ true false { fahrt with entladen := none } = some ⟨2026, 6, 10⟩ ∧
    endeAufZeit ⟨2026, 6, 3⟩ true false fahrt = some ⟨2026, 6, 14⟩ ∧ endeAufZeit ⟨2026, 6, 10⟩ true false fahrt = some ⟨2026, 6, 14⟩ ∧
    endeAufZeit ⟨2026, 6, 2⟩ true false fahrt = none ∧ endeAufZeit ⟨2026, 6, 11⟩ true false fahrt = none := by decide

/-- **Wert:** der zu Beginn. War das Schiff damals 500.000 Euro wert, werden 12.000 Euro, die nach dem Abzug alt gegen neu bleiben, bei voller Summe ganz ersetzt, bei halber zur Hälfte. Mehr als die Summe gibt es nie. -/
theorem versvg_schiff_wert :
    reparaturersatz 50000000 50000000 true 1200000 = some 1200000 ∧ reparaturersatz 25000000 50000000 true 1200000 = some 600000 ∧
    reparaturersatz 50000000 50000000 true 60000000 = some 50000000 ∧ reparaturersatz 50000000 50000000 false 1200000 = none := by decide

/-- **Gekündigt, während das Schiff fährt,** weil die Gefahr ohne Willen des Kunden größer oder das Schiff verkauft oder versteigert wurde: Der Schutz bleibt bis zum Ende der Reise. War die Meldung schon vor der Abfahrt versäumt, nur wenn der Versicherer es schon wusste. Bei anderen Gründen wirkt die Kündigung nach den allgemeinen Regeln. -/
theorem versvg_schiff_kuendigung :
    kuendigungWirkt ⟨.gefahrOhneWillen, true, false, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 14⟩ ∧ kuendigungWirkt ⟨.gefahrOhneWillen, true, false, false⟩ ⟨2026, 7, 1⟩ ⟨2026, 6, 14⟩ = ⟨2026, 7, 1⟩ ∧
    kuendigungWirkt ⟨.gefahrOhneWillen, true, true, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 5⟩ ∧ kuendigungWirkt ⟨.gefahrOhneWillen, true, true, true⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 14⟩ ∧
    kuendigungWirkt ⟨.gefahrOhneWillen, false, false, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 5⟩ ∧
    kuendigungWirkt ⟨.verkauf, true, false, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 14⟩ ∧
    kuendigungWirkt ⟨.zwangsversteigerung, true, false, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 14⟩ ∧
    kuendigungWirkt ⟨.anderer, true, false, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 5⟩ := by decide

/-- **Nicht gemeldet,** dass die Gefahr ohne Willen des Kunden größer oder das Schiff verkauft wurde: Das schadet nicht, solange das Schiff unterwegs ist und die Meldung nicht schon vorher fällig war. Hat der Kunde die Gefahr selbst erhöht, gelten die allgemeinen Regeln. -/
theorem versvg_schiff_schweigen :
    schweigenSchadet ⟨.gefahrOhneWillen, true, false, false⟩ = some false ∧ schweigenSchadet ⟨.gefahrOhneWillen, true, true, false⟩ = none ∧ schweigenSchadet ⟨.gefahrOhneWillen, true, true, true⟩ = some false ∧
    schweigenSchadet ⟨.gefahrOhneWillen, false, false, false⟩ = none ∧ schweigenSchadet ⟨.anderer, true, false, false⟩ = none := by decide

/-- **Unfall melden:** jeden, der für die Versicherung wichtig ist, auch wenn man selbst nichts bekommt. -/
theorem versvg_schiff_melden :
    mussMelden true true false = true ∧ mussMelden true true true = true ∧ mussMelden true false true = true ∧ mussMelden true false false = false ∧
    mussMelden false true true = false := by decide

end AustrianLawLean.VersVG.Schiff
