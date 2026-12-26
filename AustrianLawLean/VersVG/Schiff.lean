import AustrianLawLean.VersVG.Praemienverzug
import AustrianLawLean.VersVG.Transport

/-!
# Versicherung eines Schiffes auf Flüssen und Seen (§ 129 Abs 2, § 130 Satz 2, §§ 132, 133, 138, 139, 141, 143, 146 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 129 (`NOR12026552`), § 130 (`NOR12026553`), § 132 (`NOR12026555`), § 133 (`NOR12026556`), § 138 (`NOR12026561`), § 139 (`NOR12026562`), § 141 (`NOR12026564`), § 143 (`NOR12026566`), § 146 (`NOR12026569`).

* **Gedeckt** ist jeder Schaden am Schiff und, was man nach einem Zusammenstoß anderen zahlen muss.
* **Fahrfehler:** Sie schaden erst bei grober Fahrlässigkeit, andere eigene Fehler schon bei leichter.
* **Nicht gedeckt:** Schäden, weil das Schiff nicht fahrtüchtig, schlecht ausgerüstet oder zu schwach besetzt losfuhr, und bloße Abnützung.
* **Dauer:** Bei einer Reise vom Beginn des Ladens bis zum Ende des Entladens.
* **Kündigung unterwegs:** Sie wirkt erst nach der Reise.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 129 bis 148 (Justiz), dazu Suche in den Entscheidungstexten. Zur Versicherung von Binnenschiffen fand sich keine eigene Entscheidung.

* **OGH 7 Ob 168/01h** (`ECLI:AT:OGH0002:2001:0070OB00168.01H.0711.000`): § 132 betrifft »ausschließlich die Schiffsversicherung«, nicht die Güter.

## Befunde

* **Leichter Fahrfehler zahlt der Versicherer, andere leichte Fehler nicht** (`versvg_schiff_verschulden`).
* **Auch der Schaden der anderen** (`versvg_schiff_gedeckt`): Nach einem Zusammenstoß ersetzt die Versicherung des Schiffes auch, was der Kunde dem anderen schuldet.
* **Vertrag abgelaufen, Schiff unterwegs** (`versvg_schiff_auf_zeit`): Der Schutz dauert bis zur Ankunft, außer der Kunde hat das vor der Abfahrt ausgeschlossen.
* **Nicht gemeldet und doch gedeckt** (`versvg_schiff_schweigen`): Wird unterwegs die Gefahr größer oder das Schiff verkauft, schadet es bis zum Ende der Reise nicht, dass niemand es gemeldet hat.

## Auslegung

* **Beginn- und Endtag:** Das Gesetz stellt auf Zeitpunkte ab, das Modell rechnet mit Tagen. An diesen Tagen: `offen`.
* **Reise aufgegeben:** Dann zählen Ankunft und Entladen dort, wo sie aufhört.
* **Nicht mehr zu reparieren:** § 141 Abs 2 sagt nichts dazu: kein Ergebnis.
* **Abrechnung der großen Haverei (Dispache), die nicht der Schiffer aufgestellt hat:** § 133 Abs 2 regelt nur die des Schiffers; `offen`.
* **Zusammenstoß und Summe:** Eigener und fremder Schaden werden im Modell zusammen durch die Summe begrenzt (Folgerung aus § 50).
* **Reparatur bei zu niedriger Summe:** Auch hier wird nach § 56 gekürzt (Folgerung; das Kapitel nimmt das Schiff davon nicht aus).
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

Seit 6. April 1959 unverändert.

## Nicht modelliert

* @nicht-modelliert p133/abs2/satz1: Für die Aufteilung der großen Haverei gelten §§ 835 bis 839 UGB sinngemäß; die Beiträge sind hier Eingaben.
* Wie die Kosten der Reparatur berechnet werden (§§ 709, 710 UGB); auch sie sind eine Eingabe.
* Kürzung bei zu niedriger Summe in `haftung`; für die Reparatur rechnet sie `reparaturersatz`.
* Kündigung und Meldung außerhalb einer Reise (`VersVG.Gefahrerhoehung`, `VersVG.Veraeusserung`).
* Seeschiffe (§ 186).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 129 Abs 2, § 130 Satz 2, §§ 132, 133, 138, 139, 141, 143, 146 VersVG (Versicherung von Binnenschiffen: Gefahren, Zusammenstoß, Haverei, Dauer, Wert, Kündigung unterwegs, Meldung), OGH 7 Ob 168/01h | `versvg_schiff_gedeckt`, `versvg_schiff_verschulden`, `versvg_schiff_untauglich`, `versvg_schiff_haverei`, `versvg_schiff_reise`, `versvg_schiff_entladen`, `versvg_schiff_auf_zeit`, `versvg_schiff_wert`, `versvg_schiff_kuendigung`, `versvg_schiff_schweigen`, `versvg_schiff_melden`

namespace AustrianLawLean.VersVG.Schiff

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Obliegenheit (Verschulden herbeifuehrung)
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
  if fahrfehler then herbeifuehrung v else Transport.verschuldenSchadet false .kunde v

/-- **§ 129 Abs 2, § 132:** Was der Versicherer zahlt, höchstens die Summe.

* @key p129/abs2/satz1
* @key p129/abs2/satz2
* @key p132/abs1/satz1
* @key p132/abs2/satz1 -/
def haftung (summe : Nat) (f : Fall) : Nat :=
  if verschuldenSchadet f.fahrfehler f.verschulden || f.untauglichLosgefahren || f.nurAbnuetzung then 0 else min summe (f.eigener + f.fremder)

/-- **§ 133 Abs 1:** Ersatz bei großer Haverei, wenn also Schiff oder Ladung geopfert wurden, um beide zu retten. `beitrag`: was der Kunde dazu beitragen muss; `aufopferung`: was er opferte. Sie zählt nur eigens, wenn ausschließlich eigene Güter an Bord waren und darum niemand beiträgt.

* @key p133/abs1/satz1
* @key p133/abs1/satz2 -/
def haverei (nurEigeneGueter : Bool) (beitrag aufopferung : Nat) : Nat := if nurEigeneGueter then beitrag + aufopferung else beitrag

/-- **§ 133 Abs 2 Satz 2:** Bindet die Abrechnung der großen Haverei den Versicherer? `zugestimmt`: Er war einverstanden, dass der Schiffer sie aufstellt.

* @key p133/abs2/satz2 -/
def abrechnungBindet (vomSchiffer zugestimmt : Bool) : Wertung := if vomSchiffer then Wertung.ofBool zugestimmt else .offen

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

/-- **§ 138:** Ende der Versicherung für eine Reise.

* @key p138/abs1/satz2
* @key p138/abs1/satz3
* @key p138/abs2/satz1
* @key p138/abs3/satz1 -/
def ende (r : Reise) : Datum :=
  match r.entladen with
  | none => r.ankunft
  | some e => frueher (frueher e r.ohneVerzoegerung) r.neueLadung

/-- **§ 138:** Ist das Schiff an diesem Tag versichert? Am ersten und letzten Tag: `offen`. -/
def versichert (r : Reise) (tag : Datum) : Wertung :=
  if Datum.lt tag (beginn r) || Datum.lt (ende r) tag then .nein else if tag = beginn r || tag = ende r then .offen else .ja

/-- **§ 139:** Ende einer Versicherung auf Zeit. `unterwegs`: Das Schiff war beim Ablauf unterwegs; `r`: die Fahrt bis zum nächsten Bestimmungsort; `ausgeschlossen`: Der Kunde hat die Verlängerung ausgeschlossen, bevor es losfuhr.

* @key p139/t1/satz1
* @key p139/t1/satz2 -/
def endeAufZeit (ablauf : Datum) (unterwegs ausgeschlossen : Bool) (r : Reise) : Datum :=
  if unterwegs && !ausgeschlossen then ende r else ablauf

/-! ## Wert -/

/-- **§ 141 mit §§ 50, 56:** Entschädigung für das beschädigte Schiff: die Kosten der Reparatur nach §§ 709, 710 UGB, höchstens die Summe. Ist die Summe kleiner als der Wert, wird im selben Verhältnis gekürzt. `wertZuBeginn`: Wert beim Beginn der Versicherung; er gilt auch beim Schaden, spätere Änderungen zählen nicht. `none`: Das Schiff ist nicht zu reparieren, dazu sagt der Absatz nichts.

* @key p141/abs1/satz1
* @key p141/abs1/satz2
* @key p141/abs2/satz1 -/
def reparaturersatz (summe wertZuBeginn : Nat) (reparierbar : Bool) (kosten : Nat) : Option Nat :=
  if reparierbar then some (min summe (anteilig kosten summe wertZuBeginn)) else none

/-! ## Unterwegs -/

/-- Ob § 143 Abs 1 für eine Gefahrerhöhung ohne Willen des Kunden oder einen Verkauf gilt, auch durch Zwangsversteigerung. -/
structure Lage where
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
def reiseSchuetzt (l : Lage) : Bool := l.unterwegs && (!l.vorherVersaeumt || l.vorherBekannt)

/-- **§ 143 Abs 1 Satz 1:** Tag, ab dem die Kündigung des Versicherers wirkt. `sonst`: Tag nach den allgemeinen Regeln.

* @key p143/abs1/satz1 -/
def kuendigungWirkt (l : Lage) (sonst reiseende : Datum) : Datum := if reiseSchuetzt l then spaeter sonst reiseende else sonst

/-- **§ 143 Abs 1 Satz 2:** Schadet es dem Kunden, dass er nicht gemeldet hat? `none`: Es gelten die allgemeinen Regeln.

* @key p143/abs1/satz2 -/
def schweigenSchadet (l : Lage) : Option Bool := if reiseSchuetzt l then some false else none

/-- **§ 146:** Muss der Kunde einen Unfall von Schiff oder Ladung unverzüglich melden? `erheblich`: Er ist für die versicherte Gefahr erheblich. Ob der Kunde selbst etwas bekommt, ist egal.

* @key p146/t1/satz1 -/
def mussMelden (weiss erheblich _anspruch : Bool) : Bool := weiss && erheblich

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

/-- **Große Haverei:** Beiträge sind gedeckt, das eigene Opfer eigens nur, wenn sonst niemand Ladung an Bord hat. Eine Abrechnung des Schiffers bindet den Versicherer nur, wenn er zugestimmt hat. -/
theorem versvg_schiff_haverei :
    haverei false 100000 400000 = 100000 ∧ haverei true 0 400000 = 400000 ∧ haverei true 100000 400000 = 500000 ∧
    abrechnungBindet true true = .ja ∧ abrechnungBindet true false = .nein ∧ abrechnungBindet false false = .offen := by decide

/-- Laden am 1. Juni, Abfahrt am 3., Ankunft am 10., entladen bis 14. Juni. -/
def fahrt : Reise := ⟨some ⟨2026, 6, 1⟩, ⟨2026, 6, 3⟩, ⟨2026, 6, 10⟩, some ⟨2026, 6, 14⟩, none, none⟩

/-- **Reise:** versichert vom Beginn des Ladens bis zum Ende des Entladens, ohne Ladung von der Abfahrt bis zur Ankunft. -/
theorem versvg_schiff_reise :
    versichert fahrt ⟨2026, 5, 31⟩ = .nein ∧ versichert fahrt ⟨2026, 6, 1⟩ = .offen ∧ versichert fahrt ⟨2026, 6, 2⟩ = .ja ∧ versichert fahrt ⟨2026, 6, 13⟩ = .ja ∧
    versichert fahrt ⟨2026, 6, 14⟩ = .offen ∧ versichert fahrt ⟨2026, 6, 15⟩ = .nein ∧
    versichert { fahrt with ladebeginn := none } ⟨2026, 6, 2⟩ = .nein ∧ versichert { fahrt with ladebeginn := none } ⟨2026, 6, 3⟩ = .offen ∧
    versichert { fahrt with ladebeginn := none } ⟨2026, 6, 4⟩ = .ja ∧ versichert { fahrt with entladen := none } ⟨2026, 6, 11⟩ = .nein := by decide

/-- **Entladen verzögert oder neu geladen:** Dann endet der Schutz früher. -/
theorem versvg_schiff_entladen :
    ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 12⟩ } = ⟨2026, 6, 12⟩ ∧ ende { fahrt with neueLadung := some ⟨2026, 6, 13⟩ } = ⟨2026, 6, 13⟩ ∧
    ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 12⟩, neueLadung := some ⟨2026, 6, 13⟩ } = ⟨2026, 6, 12⟩ ∧
    ende { fahrt with ohneVerzoegerung := some ⟨2026, 6, 16⟩ } = ⟨2026, 6, 14⟩ := by decide

/-- **Auf Zeit versichert:** Läuft der Vertrag am 5. Juni ab, während das Schiff fährt, gilt er bis zum Ende des Entladens. -/
theorem versvg_schiff_auf_zeit :
    endeAufZeit ⟨2026, 6, 5⟩ true false fahrt = ⟨2026, 6, 14⟩ ∧ endeAufZeit ⟨2026, 6, 5⟩ true true fahrt = ⟨2026, 6, 5⟩ ∧
    endeAufZeit ⟨2026, 6, 5⟩ false false fahrt = ⟨2026, 6, 5⟩ ∧ endeAufZeit ⟨2026, 6, 5⟩ true false { fahrt with entladen := none } = ⟨2026, 6, 10⟩ := by decide

/-- **Wert:** der zu Beginn. War das Schiff damals 500.000 Euro wert, werden 12.000 Euro Reparatur bei voller Summe ganz ersetzt, bei halber zur Hälfte. Mehr als die Summe gibt es nie. -/
theorem versvg_schiff_wert :
    reparaturersatz 50000000 50000000 true 1200000 = some 1200000 ∧ reparaturersatz 25000000 50000000 true 1200000 = some 600000 ∧
    reparaturersatz 50000000 50000000 true 60000000 = some 50000000 ∧ reparaturersatz 50000000 50000000 false 1200000 = none := by decide

/-- **Gekündigt, während das Schiff fährt:** Der Schutz bleibt bis zum Ende der Reise. War die Meldung schon vor der Abfahrt versäumt, nur wenn der Versicherer es schon wusste. -/
theorem versvg_schiff_kuendigung :
    kuendigungWirkt ⟨true, false, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 14⟩ ∧ kuendigungWirkt ⟨true, false, false⟩ ⟨2026, 7, 1⟩ ⟨2026, 6, 14⟩ = ⟨2026, 7, 1⟩ ∧
    kuendigungWirkt ⟨true, true, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 5⟩ ∧ kuendigungWirkt ⟨true, true, true⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 14⟩ ∧
    kuendigungWirkt ⟨false, false, false⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = ⟨2026, 6, 5⟩ := by decide

/-- **Nicht gemeldet:** Das schadet nicht, solange das Schiff unterwegs ist und die Meldung nicht schon vorher fällig war. -/
theorem versvg_schiff_schweigen :
    schweigenSchadet ⟨true, false, false⟩ = some false ∧ schweigenSchadet ⟨true, true, false⟩ = none ∧ schweigenSchadet ⟨true, true, true⟩ = some false ∧
    schweigenSchadet ⟨false, false, false⟩ = none := by decide

/-- **Unfall melden:** jeden, der für die Versicherung wichtig ist, auch wenn man selbst nichts bekommt. -/
theorem versvg_schiff_melden :
    mussMelden true true false = true ∧ mussMelden true true true = true ∧ mussMelden true false true = false ∧ mussMelden false true true = false := by decide

end AustrianLawLean.VersVG.Schiff
