import AustrianLawLean.VersVG.Versicherungswert

/-!
# Wie hoch ist der Schaden? Sachverständige und Kosten (§§ 64 bis 66 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 64 (`NOR12037685`), § 65 (`NOR12026484`), § 66 (`NOR12026485`). Frühere Fassung: § 64 (`NOR12026483`).

Viele Verträge sehen vor, dass bei Streit Sachverständige den Schaden feststellen, nicht ein Gericht.

* **Faire Auswahl:** Seit 1995 gilt so eine Klausel nur, wenn ein unbeteiligter Dritter die Sachverständigen aussucht oder jede Seite gleich viele.
* **Das Ergebnis bindet beide,** außer es ist offensichtlich und erheblich falsch. Dann entscheidet das Gericht, ebenso wenn die Sachverständigen nicht können, nicht wollen oder trödeln.
* **Nur Tatsachen:** Über Rechtsfragen, etwa ob der Vertrag gilt, entscheiden sie nicht.
* **Vertreter:** Der Kunde darf sich bei den Verhandlungen vertreten lassen, auch wenn der Vertrag es verbietet.
* **Kosten:** Was nötig war, um den Schaden festzustellen, zahlt der Versicherer. Den eigenen Sachverständigen oder Anwalt zahlt man selbst, außer der Vertrag verlangt ihn.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 64 bis 66 (Justiz), dazu Suche in den Entscheidungstexten. Zu § 65 fand sich nichts.

*Wann das Ergebnis nicht gilt*

* **OGH RS0080431** (`ECLI:AT:OGH0002:1981:RS0080431`): Offenbar falsch ist es nur, »wenn sich deren Unrichtigkeit dem Sachkundigen aufdrängt.« Schnell erkennbar muss der Fehler nicht sein.
* **OGH RS0080501** (`ECLI:AT:OGH0002:1974:RS0080501`): Es kommt »auf das Gesamtergebnis des Gutachtens an«, nicht auf einzelne Posten.
* **OGH RS0121095** (`ECLI:AT:OGH0002:2006:RS0121095`): Richtige Teile, die sich trennen lassen, können gültig bleiben.
* **OGH RS0082506** (`ECLI:AT:OGH0002:1981:RS0082506`): Wurden die vereinbarten Regeln des Verfahrens missachtet, »kann« das Ergebnis unverbindlich sein. **OGH RS0129822** (`ECLI:AT:OGH0002:2014:RS0129822`): Überschreitet der Obmann die Grenzen, die ihm der Vertrag setzt, ist es das jedenfalls (zur Unfallversicherung).

*Wenn es dauert*

* **OGH RS0119159** (`ECLI:AT:OGH0002:2004:RS0119159`): Eine Verzögerung liegt vor, wenn die übliche Zeit »deutlich überschritten wird« und jemand gemahnt hat. Schuld braucht es nicht.
* **OGH RS0119160** (`ECLI:AT:OGH0002:2004:RS0119160`): Wer selbst nicht mitgewirkt hat, kann sich darauf nicht berufen.

*Klage*

* **OGH RS0080471** (`ECLI:AT:OGH0002:1990:RS0080471`): Verlangt eine Seite das Verfahren, kann man vorher nicht auf Zahlung klagen, nur auf Feststellung, dass der Schaden gedeckt ist.
* **OGH RS0080481** (`ECLI:AT:OGH0002:1988:RS0080481`): Lehnt der Versicherer schon dem Grunde nach ab, kann er sich darauf nicht mehr berufen.
* **OGH RS0080464** (`ECLI:AT:OGH0002:1993:RS0080464`): Die Sachverständigen »dürfen Rechtsfragen nicht lösen«.

*Kosten*

* **OGH RS0114217** (`ECLI:AT:OGH0002:2000:RS0114217`): § 66 erfasst auch Kosten, um zu klären, ob überhaupt ein gedeckter Schaden vorliegt. **OGH RS0114219** (`ECLI:AT:OGH0002:2000:RS0114219`): Zerstört die Polizei bei den Ermittlungen das Schloss, zahlt der Versicherer das neue.
* **OGH 7 Ob 157/03v** (`ECLI:AT:OGH0002:2003:0070OB00157.03V.0805.000`): Umgekehrt muss der Kunde dem Versicherer dessen Gutachten nicht ersetzen.
* **LG Salzburg 54 R 368/96y** (RSA0000002, 20. November 1996): Den Anwalt zahlt der Versicherer, wenn er schuldhaft zu wenig angeboten hat. Das ist eine Entscheidung zweiter Instanz und Schadenersatzrecht; das Modell rechnet sie nicht.

**Materialien:** 1553 BlgNR XVIII. GP zu § 64.

## Befunde

* **Ein vom Versicherer allein ausgesuchter Gutachter bindet nicht** (`versvg_feststellung_auswahl`): Die Klausel ist nichtig, auch wenn der Kunde unterschrieben hat.
* **Ein bisschen falsch bleibt gültig** (`versvg_feststellung_bindet`): Der Fehler muss offensichtlich und erheblich sein.
* **Bei zu niedriger Versicherungssumme werden auch die Kosten gekürzt** (`versvg_feststellung_kosten`).

## Auslegung

* **Nichtige Klausel:** Dann gibt es kein bindendes Ergebnis, und es entscheidet das Gericht (Folgerung aus § 64 Abs 4).
* **Klage:** Ohne Klausel oder ohne Verlangen nach dem Verfahren steht es einer Klage nicht im Weg (Folgerung aus RS0080471).
* **Kosten über die Versicherungssumme hinaus:** § 66 sagt nicht, ob sie zu ersetzen sind. § 50 begrenzt die Haftung mit der Summe; eine Ausnahme steht nur in § 63 für Rettungskosten auf Weisung. Übersteigen Kosten und Entschädigung zusammen die Summe, gibt es kein Ergebnis.
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

Die Regel zur Auswahl gilt für Verträge ab 1995 (§ 191b Abs 2 Z 1). Für ältere sagte das Gesetz dazu nichts: bei einseitiger Auswahl `offen`. Die übrigen Regeln gelten seit 6. April 1959.

## Nicht modelliert

* @nicht-modelliert p65/t1/satz1: Der Kunde darf sich bei den Verhandlungen über den Schaden immer vertreten lassen; eine Klausel, die das verbietet, hilft dem Versicherer nie. Daran gibt es nichts zu rechnen.
* @nicht-modelliert p64/abs3/satz3: Der Beschluss, mit dem das Gericht Sachverständige bestellt, kann nicht angefochten werden.
* Was „offenbar“ und „erheblich“ heißt; die Funktionen fragen danach.
* Die Ärztekommission der Unfallversicherung (§ 184) und die Rechtsschutzversicherung (§ 158l).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64, 66 VersVG (Sachverständigenverfahren, Kosten der Schadensfeststellung), OGH RS0080431, RS0119159, RS0080471, RS0114217 | `versvg_feststellung_auswahl`, `versvg_feststellung_bindet`, `versvg_feststellung_klage`, `versvg_feststellung_gericht`, `versvg_feststellung_kosten`

namespace AustrianLawLean.VersVG.Schadensfeststellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Versicherungswert (anteilig)

/-! ## Die Klausel -/

/-- Wer die Sachverständigen nach dem Vertrag aussucht. -/
inductive Auswahl where
  /-- Ein unbeteiligter Dritter, etwa das Gericht oder eine Kammer. -/
  | dritter
  /-- Jede Seite gleich viele. -/
  | gleichViele
  /-- Anders, etwa der Versicherer allein. -/
  | anders
  deriving DecidableEq, Repr

/-- Wer nach dem Vertrag den Vorsitzenden bestimmt. -/
inductive Vorsitz where
  /-- Es gibt keinen. -/
  | keiner
  /-- Die Sachverständigen selbst. -/
  | sachverstaendige
  /-- Ein unbeteiligter Dritter. -/
  | dritter
  /-- Eine der Parteien. -/
  | partei
  deriving DecidableEq, Repr

/-- **§ 64 Abs 1, 4:** Gilt die Klausel über das Sachverständigenverfahren?

* @key p64/abs1/satz1
* @key p64/abs4/satz1 -/
def klauselGilt (vertrag : Datum) (a : Auswahl) (v : Vorsitz) : Wertung :=
  if a ≠ .anders && v ≠ .partei then .ja
  else if Datum.lt vertrag ⟨1995, 1, 1⟩ then .offen else .nein

/-! ## Das Ergebnis -/

/-- Ob das vereinbarte Verfahren eingehalten wurde. -/
inductive Verfahren where
  /-- Ja. -/
  | ordentlich
  /-- Nein, ein Fehler. -/
  | fehler
  /-- Nein, die Sachverständigen oder der Obmann haben ihre vertraglichen Grenzen überschritten. -/
  | grenzenUeberschritten
  deriving DecidableEq, Repr

/-- Was die Sachverständigen geliefert haben. -/
inductive Ergebnis where
  /-- Eine Feststellung über Tatsachen. `offenbar`: Der Fehler drängt sich Fachleuten auf; `erheblich`: Das Gesamtergebnis weicht erheblich ab. -/
  | feststellung (v : Verfahren) (offenbar erheblich : Bool)
  /-- Eine Antwort auf eine Rechtsfrage. -/
  | rechtsfrage
  /-- Nichts: Sie können oder wollen nicht. -/
  | keines
  /-- Noch nichts. `langeUeberfaellig`: Die übliche Zeit ist deutlich überschritten; `gemahnt`: Sie wurden gemahnt; `mitgewirkt`: Wer sich darauf beruft, hat selbst alles beigetragen. -/
  | dauert (langeUeberfaellig gemahnt mitgewirkt : Bool)
  deriving DecidableEq, Repr

/-- Wer den Schaden am Ende feststellt. -/
inductive Entscheidet where
  /-- Das Ergebnis der Sachverständigen bindet beide Seiten. -/
  | sachverstaendige
  /-- Das Gericht. -/
  | gericht
  /-- Man muss noch auf die Sachverständigen warten. -/
  | warten
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 64 Abs 2:** Bindet das Ergebnis, oder entscheidet das Gericht?

* @key p64/abs2/satz1
* @key p64/abs2/satz2
* @key p64/abs2/satz3 -/
def entscheidet (klausel : Wertung) (e : Ergebnis) : Entscheidet :=
  let r : Entscheidet := match e with
    | .rechtsfrage => .gericht
    | .keines => .gericht
    | .dauert l g m => if l && g && m then .gericht else .warten
    | .feststellung v o h =>
      if (o && h) || v = .grenzenUeberschritten then .gericht
      else if v = .fehler then .offen else .sachverstaendige
  match klausel with
  | .ja => r
  | .nein => .gericht
  | .offen => if r = .gericht then .gericht else .offen

/-- **OGH RS0080471, RS0080481:** Steht das Verfahren der Sachverständigen einer Klage auf Zahlung noch entgegen? `verlangt`: Eine Seite verlangt das Verfahren; `abgelehnt`: Der Versicherer will dem Grunde nach nicht zahlen. Ob die Forderung sonst fällig oder verjährt ist, prüft die Funktion nicht. -/
def verfahrenSperrtKlage (verlangt abgelehnt : Bool) (e : Entscheidet) : Wertung :=
  if !verlangt || abgelehnt then .nein
  else match e with
    | .warten => .ja
    | .offen => .offen
    | _ => .nein

/-- **§ 64 Abs 3:** Soll das Gericht die Sachverständigen bestellen: Welches Bezirksgericht? Das am Ort des Schadens, außer beide haben ausdrücklich ein anderes vereinbart. Gerichte als Nummern.

* @key p64/abs3/satz1
* @key p64/abs3/satz2 -/
def bezirksgericht (amSchadensort : Nat) (vereinbart : Option Nat) (ausdruecklich : Bool) : Nat :=
  if ausdruecklich then vereinbart.getD amSchadensort else amSchadensort

/-! ## Kosten -/

/-- Kosten des Kunden bei der Feststellung des Schadens. -/
inductive Kosten where
  /-- Ermittlung und Feststellung, etwa Fotos, Kostenvoranschlag, Öffnen der Wand. War es den Umständen nach geboten? -/
  | ermittlung (geboten : Bool)
  /-- Eigener Sachverständiger oder Beistand, etwa ein Anwalt. War er nach dem Vertrag beizuziehen? -/
  | beistand (vertraglichNoetig : Bool)
  deriving DecidableEq, Repr

/-- **§ 66:** Was der Versicherer davon ersetzt. `gedeckt`: Er muss für den Schaden an sich zahlen. Bei zu niedriger Summe anteilig. `entschaedigung`: was er sonst für den Schaden zahlt. `none`: Beides zusammen übersteigt die Summe; nicht geklärt.

* @key p66/abs1/satz1
* @key p66/abs2/satz1
* @key p66/abs3/satz1 -/
def ersatz (k : Kosten) (gedeckt : Bool) (betrag summe wert entschaedigung : Nat) : Option Nat :=
  let noetig := match k with
    | .ermittlung g => g
    | .beistand v => v
  if !(gedeckt && noetig) then some 0
  else
    let kosten := anteilig betrag summe wert
    if kosten + entschaedigung ≤ summe then some kosten else none

/-! ## Sätze -/

/-- **Auswahl:** Sucht der Versicherer den Gutachter allein aus, ist die Klausel nichtig, ebenso wenn er den Vorsitzenden bestimmt. In Verträgen vor 1995 ist es offen. -/
theorem versvg_feststellung_auswahl :
    klauselGilt ⟨2026, 1, 1⟩ .anders .keiner = .nein ∧ klauselGilt ⟨2026, 1, 1⟩ .gleichViele .keiner = .ja ∧ klauselGilt ⟨2026, 1, 1⟩ .dritter .dritter = .ja ∧
    klauselGilt ⟨2026, 1, 1⟩ .gleichViele .sachverstaendige = .ja ∧ klauselGilt ⟨2026, 1, 1⟩ .gleichViele .partei = .nein ∧
    klauselGilt ⟨1995, 1, 1⟩ .anders .keiner = .nein ∧ klauselGilt ⟨1994, 12, 31⟩ .anders .keiner = .offen ∧ klauselGilt ⟨1994, 12, 31⟩ .dritter .keiner = .ja := by
  decide

/-- **Bindung:** Das Ergebnis gilt, außer es ist offensichtlich und erheblich falsch, die Grenzen des Vertrags sind überschritten oder die Klausel ist nichtig. -/
theorem versvg_feststellung_bindet :
    entscheidet .ja (.feststellung .ordentlich false false) = .sachverstaendige ∧ entscheidet .ja (.feststellung .ordentlich true false) = .sachverstaendige ∧
    entscheidet .ja (.feststellung .ordentlich false true) = .sachverstaendige ∧ entscheidet .ja (.feststellung .ordentlich true true) = .gericht ∧
    entscheidet .ja (.feststellung .fehler false false) = .offen ∧ entscheidet .ja (.feststellung .grenzenUeberschritten false false) = .gericht ∧
    entscheidet .ja .rechtsfrage = .gericht ∧ entscheidet .ja .keines = .gericht ∧ entscheidet .ja (.dauert true true true) = .gericht ∧
    entscheidet .ja (.dauert false true true) = .warten ∧ entscheidet .ja (.dauert true false true) = .warten ∧ entscheidet .ja (.dauert true true false) = .warten ∧
    entscheidet .nein (.feststellung .ordentlich false false) = .gericht ∧ entscheidet .offen (.feststellung .ordentlich false false) = .offen ∧
    entscheidet .offen .keines = .gericht := by decide

/-- **Klage auf Zahlung:** Verlangt der Versicherer das Verfahren, muss man es abwarten, außer er lehnt überhaupt ab. -/
theorem versvg_feststellung_klage :
    verfahrenSperrtKlage true false .warten = .ja ∧ verfahrenSperrtKlage true true .warten = .nein ∧ verfahrenSperrtKlage false false .warten = .nein ∧
    verfahrenSperrtKlage true false .sachverstaendige = .nein ∧ verfahrenSperrtKlage true false .gericht = .nein ∧
    verfahrenSperrtKlage true false .offen = .offen := by decide

/-- **Gericht für die Bestellung:** am Ort des Schadens, außer ein anderes ist ausdrücklich vereinbart. -/
theorem versvg_feststellung_gericht :
    bezirksgericht 1 none true = 1 ∧ bezirksgericht 1 (some 2) true = 2 ∧ bezirksgericht 1 (some 2) false = 1 := by decide

/-- **Kosten:** 800 Euro für das Öffnen der Wand zahlt der Versicherer, bei halber Deckung 400. Den eigenen Anwalt zahlt man selbst, außer der Vertrag verlangt ihn. Ist die Summe mit dem Schaden schon ausgeschöpft, ist der Ersatz ungeklärt. -/
theorem versvg_feststellung_kosten :
    ersatz (.ermittlung true) true 80000 1000000 1000000 500000 = some 80000 ∧ ersatz (.ermittlung true) true 80000 500000 1000000 0 = some 40000 ∧
    ersatz (.ermittlung false) true 80000 1000000 1000000 0 = some 0 ∧ ersatz (.ermittlung true) false 80000 1000000 1000000 0 = some 0 ∧
    ersatz (.beistand false) true 80000 1000000 1000000 0 = some 0 ∧ ersatz (.beistand true) true 80000 1000000 1000000 0 = some 80000 ∧
    ersatz (.ermittlung true) true 80000 1000000 1000000 920000 = some 80000 ∧ ersatz (.ermittlung true) true 80000 1000000 1000000 920001 = none := by decide

end AustrianLawLean.VersVG.Schadensfeststellung
