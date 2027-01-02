import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Petitionsgesetz: Voraussetzungen, Unterstützung und Behandlung einer Petition (Art. I §§ 1, 3 und Art. II)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der Fassung vom 2. Jänner 2027 (Gesetzesnummer `20000324`, „Petitionen in Wien“). Dokumentnummern: Art. I § 1
`LWI40015597` (seit 1. 1. 2023; davor `LWI40010009` vom 16. 7. 2014 bis 31. 12. 2022 und `LWI40006173` vom 22. 1. 2013 bis 15. 7. 2014),
Art. I § 3 `LWI40015599` (seit 1. 1. 2023; davor `LWI40010011` bis 31. 12. 2022 und `LWI40006175` bis 15. 7. 2014), Art. II `LWI40006177`
(seit 22. 1. 2013), Art. III `LWI40010013` (seit 16. 7. 2014). Zitate (wörtlich, RIS):

* **Art. I § 1 Abs 1:** „Petitionen, die 1. von mindestens 500 Personen unterfertigt sind, die zum Zeitpunkt des Einlangens der Unterfertigung
  beim Magistrat das 16. Lebensjahr vollendet und im Gebiet der Stadt Wien ihren Hauptwohnsitz haben, und 2. eine Angelegenheit der Verwaltung
  der Gemeinde einschließlich der Bezirke betreffen, sind von dem für Petitionen zuständigen Gemeinderatsausschuss (Petitionsausschuss) zu
  behandeln.“ (Der Satz hat einen Schlussteil, der für beide Punkte gilt.)
* **Art. I § 1 Abs 5:** „Die Abgabe von Unterstützungserklärungen ist bis zum Ablauf eines Jahres ab der Veröffentlichung einer eingebrachten
  Petition im Internet möglich.“
* **Art. I § 3 Abs 1:** „Der Petitionsausschuss kann, auch wenn noch keine 500 Personen die Petition unterstützt haben, darüber entscheiden, ob
  die Petition die Voraussetzung nach § 1 Abs. 1 Z 2 erfüllt.“
* **Art. I § 3 Abs 3:** „… Kommt die einbringende Person oder eine von ihr benannte Vertretung einer entsprechenden Einladung nicht nach, ist der
  Petitionsausschuss nicht verpflichtet, die Petition weiter zu behandeln; auf diese Rechtsfolge ist in der Einladung hinzuweisen.“
* **Art. II:** „Für Petitionen, die die Voraussetzungen nach Art. I § 1 Abs. 1 Z 1 erfüllen und eine Angelegenheit der Gesetzgebung oder Verwaltung
  des Landes Wien zum Inhalt haben, gilt Art. I mit der Maßgabe sinngemäß, dass … die Landesregierung … und … dem Landtag zu berichten ist.“
* **Art. III Abs 2:** „Art. I Z 2 gilt nur für Petitionen, die nach dem Inkrafttreten dieses Gesetzes eingebracht werden.“

Rechtsprechung: „Petitionsausschuss“ hat beim Lvwg 2 Treffer, die nicht dieses Gesetz betreffen, beim Vfgh keinen; „Petition UND Wien“ beim
Vfgh 3 Treffer aus den Jahren 1961 bis 1970, beim Vwgh keinen, beim Lvwg 23, von denen keiner das Wiener Petitionsgesetz anwendet.

## Geltungsbeginn

Das Modul rechnet mit der Fassung seit dem 1. Jänner 2023 (Art. I §§ 1 und 3). Für Unterschriften, die davor beim Magistrat einlangen, und für
die Unterstützungsfrist von Petitionen, die davor veröffentlicht wurden, ist das Ergebnis `offen`, weil die Fassungen von 2013 und 2014 nicht
geprüft sind. Art. III Abs 2 verweist auf „Art. I Z 2“ des Ursprungsgesetzes. Welche Bestimmung der heutigen Fassung das ist, sagt der Text
nicht; das Modell rechnet es deshalb nicht (siehe `Nicht modelliert`).

## Befunde

* **Das Alter zählt zum Zeitpunkt des Einlangens beim Magistrat, nicht zum Tag der Unterschrift (`unterzeichnerGueltig`).** Maßgeblich ist das
  Einlangen (Abs 1 Z 1). Eine Person, die am 15. 6. 2026 sechzehn wird, zählt an einem Einlangen am 14. 6. 2026 nicht.
* **Der Hauptwohnsitz in Wien ist eine Tatsache; eine Unterschrift mit Nebenwohnsitz zählt nicht (Z 1).** Die Eingabe ist eine Pflichtangabe.
* **Auch eine Angelegenheit des Landes Wien verpflichtet (`petitionAusschussPflicht`).** Nach Art. I § 1 Abs 1 Z 2 zählt eine Angelegenheit der
  Verwaltung der Gemeinde, nach Art. II ebenso eine der Gesetzgebung oder Verwaltung des Landes Wien. In beiden Fällen braucht es 500 gültige
  Unterschriften (`unter_500_keine_pflicht`).
* **Vor 500 Unterschriften darf der Ausschuss über Z 2 entscheiden (§ 3 Abs 1),** ob also die Petition eine Angelegenheit der Gemeindeverwaltung
  betrifft. Diese Vorabentscheidung ist nicht modelliert; eine Behandlungspflicht entsteht durch sie nicht.
* **Wer der Einladung nicht nachkommt, verliert den Anspruch auf weitere Behandlung (`weiterbehandlungPflicht`).** Nachkommen kann man
  schriftlich oder mündlich, nach freier Wahl, selbst oder durch eine Vertretung. Die Einladung muss den Hinweis auf die Rechtsfolge enthalten;
  fehlt er, ist die Pflicht nicht beendet (`offen`), denn der Text sagt nur, dass der Hinweis gegeben werden muss.
* **Die Unterstützung endet ein Jahr nach der Veröffentlichung (`unterstuetzungFrist`).** Zählweise als Lesart: der Jahrestag ist der letzte
  Tag, wie bei § 32 Abs 2 AVG; der Text sagt dazu nichts. Davor `ja`. Vom Jahrestag bis zum nächsten Werktag nach § 33 Abs 2 AVG (auch nach
  Karfreitag und 24. Dezember) ist das Ergebnis `offen`, danach `nein`. Für den 29. Februar gilt die Klemmregel (`Datum.plusJahre`), auch das
  ist eine Lesart.
* **Art. II: Landesangelegenheit, Landesregierung (`zustaendigeStelle`).** Erfüllt die Petition Z 1 (500 Unterschriften) und betrifft sie eine
  Angelegenheit des Landes, treten die Organe des Landes an die Stelle derer der Gemeinde, und der Bericht geht an den Landtag. Betrifft sie
  weder Gemeindeverwaltung noch Land, oder fehlt Z 1, ist die Stelle hier nicht bestimmt; betrifft sie beides, ist es `offen`.

**Annahmen (Lesarten):**
(1) Ein Lebensjahr ist vollendet am Jahrestag der Geburt (`Datum.plusJahre … 16 ≤ Einlangen`).
(2) Die Unterstützungsfrist „ein Jahr“ endet am Jahrestag der Veröffentlichung (Lesart, Analogie zu § 32 Abs 2 AVG). Nach der Gegenlesart
endet sie am Tag davor; deshalb gibt das Modell auch an einem Jahrestag, der ein Werktag ist, `offen` aus.

## Nicht modelliert

@nicht-modelliert p1/abs1/s1/satz2: in der Petition sind eine einbringende Person und eine Zustelladresse anzugeben; nicht geprüft
@nicht-modelliert p1/abs2: Form der Einbringung (Papier, elektronisch mit Bürgerkarte oder E-ID, Originalunterschrift) ist nicht geprüft
@nicht-modelliert p1/abs3: Veröffentlichung der Voraussetzungen für Online-Einbringung; keine Rechtsfolge im Modell
@nicht-modelliert p1/abs4: Veröffentlichung der Petition im Internet und personenbezogener Daten; Datenschutz nicht geprüft
@nicht-modelliert p2/abs1: Weiterleitung durch die amtsführende Stadträtin mit begründeter Empfehlung; Zuständigkeit nicht geprüft
@nicht-modelliert p2/abs2: Zusammensetzung des Petitionsausschusses nach § 50 der Wiener Stadtverfassung
@nicht-modelliert p3/abs1: Vorabentscheidung des Ausschusses über die Zulässigkeit ohne Quorum; das Ergebnis des Beschlusses ist nicht bekannt und wird nicht berechnet
@nicht-modelliert p3/abs2: Behandlung ohne Verzug, auch in der sitzungsfreien Zeit; keine Frist im Modell
@nicht-modelliert p3/abs4: Maßnahmen des Ausschusses (Stellungnahmen, Empfehlungen, begründeter Abschluss) sind Entscheidungen, nicht berechnet
@nicht-modelliert p3/abs5: Veröffentlichung der Stellungnahmen; Datenschutz nicht geprüft
@nicht-modelliert p4/abs1: mündliche Erläuterung in öffentlicher Sitzung, Redezeit 10 und 30 Minuten
@nicht-modelliert p4/abs2: Bild- und Tonaufzeichnung nur mit Einwilligung; Datenschutz nicht geprüft
@nicht-modelliert p5/abs1: schriftliche Beantwortung und Veröffentlichung der Protokolle; keine Rechnung
@nicht-modelliert p5/abs2: jährlicher Bericht an den Gemeinderat
@nicht-modelliert art3/abs1: Inkrafttreten am Tag nach der Kundmachung; das Kundmachungsdatum steht nicht im Text, das Modell nimmt kein Datum an
@nicht-modelliert art3/abs2: „Art. I Z 2 gilt nur für Petitionen, die nach dem Inkrafttreten dieses Gesetzes eingebracht werden.“ Welche Bestimmung der heutigen Fassung „Z 2“ meint, sagt der Text nicht; offen, deshalb nicht gerechnet
@nicht-modelliert art3/abs3: Verfassungsbestimmung (Art. II) mit Inkrafttreten am Tag nach der Kundmachung
-/

-- Modultabelle: Art. 1 §§ 1, 3 und Art. 2 Wiener Petitionsgesetz (500 Unterschriften, Hauptwohnsitz, Jahresfrist, Behandlung) | `unter_500_keine_pflicht`, `unterstuetzungFrist`

namespace AustrianLawLean.WrPetitionen.Voraussetzungen

open AustrianLawLean.Grundlagen

/-- Art. I § 1 Abs 1 Z 1 Wiener Petitionsgesetz: Unterschrift einer Person, die beim Einlangen das 16. Lebensjahr vollendet hat und in Wien
    den Hauptwohnsitz hat. Der Hauptwohnsitz ist eine Tatsache (Eingabe). Stichtag 1. 1. 2023 (Geltungsbeginn der Fassung): davor `offen`.
    @key p1/abs1/z1 -/
def unterzeichnerGueltig (geburt einlangen : Datum) (hauptwohnsitzWien : Bool) : Wertung.Wertung :=
  let stichtag : Datum := ⟨2023, 1, 1⟩
  if Datum.lt einlangen stichtag then .offen
  else if !hauptwohnsitzWien then .nein
  else if Datum.le (Datum.plusJahre geburt 16) einlangen then .ja
  else .nein

/-- Art. I § 1 Abs 1 Z 1: die Zahl der gültigen Unterschriften erreicht 500 (`true`) oder nicht. Die Zahl selbst ist eine Eingabe.
    @key p1/abs1/z1 -/
def quorumErreicht (gueltige : Nat) : Bool :=
  500 ≤ gueltige

/-- Art. I § 1 Abs 1 (mit Schlussteil) und Art. II: Behandlungspflicht des Petitionsausschusses, wenn Z 1 (Quorum) erfüllt ist und die Petition
    eine Angelegenheit der Gemeindeverwaltung (Z 2) oder der Gesetzgebung oder Verwaltung des Landes Wien (Art. II) betrifft. Ein festes
    Versagen entscheidet `nein` (Kleene-Verknüpfung).
    @key p1/abs1/satz1
    @key p1/abs1/z2
    @key p1/abs1/s1 -/
def petitionAusschussPflicht (gueltige : Nat) (gemeindeangelegenheit landesangelegenheit : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und (Wertung.Wertung.ofBool (quorumErreicht gueltige))
    (Wertung.Wertung.oder gemeindeangelegenheit landesangelegenheit)

/-- Art. I § 3 Abs 3: nach einer Einladung mit Hinweis bleibt die Pflicht nur, wenn die einbringende Person oder eine von ihr benannte Vertretung
    der Einladung nachkommt (`nachgekommen`: schriftliche oder mündliche Erläuterung nach freier Wahl).
    Ohne Hinweis in der Einladung ist die Rechtsfolge nicht geregelt: `offen`.
    @key p3/abs3 -/
def weiterbehandlungPflicht (einladungMitHinweis : Bool) (nachgekommen : Wertung.Wertung) : Wertung.Wertung :=
  match nachgekommen with
  | .ja => .ja
  | _ => if !einladungMitHinweis then .offen
    else match nachgekommen with
      | .nein => .nein
      | _ => .offen

/-- Art. I § 1 Abs 5: die Unterstützung ist möglich bis zum Ablauf eines Jahres ab der Veröffentlichung. Vor dem Jahrestag `ja`; vom Jahrestag
    (Lesart, Kopf) bis zum nächsten Werktag nach § 33 Abs 2 AVG (`fristendeAvg33`) `offen`; danach `nein`. Für Petitionen, die vor dem
    1. 1. 2023 veröffentlicht wurden, `offen` (Fassung nicht geprüft).
    @key p1/abs5 -/
def unterstuetzungFrist (veroeffentlicht am : Datum) : Wertung.Wertung :=
  let ende := Datum.plusJahre veroeffentlicht 1
  if Datum.lt veroeffentlicht ⟨2023, 1, 1⟩ then .offen
  else if Datum.lt am ende then .ja
  else if Datum.le am (Fristende.fristendeAvg33 ende) then .offen
  else .nein

/-- Die Stelle, deren Organe nach Art. I oder Art. II zuständig sind. -/
inductive Zustaendigkeit where
  | gemeinde
  | land
  /-- Weder Gemeinde- noch Landesangelegenheit, oder (bei einer Landesangelegenheit) Z 1 nicht erfüllt: hier nicht geregelt. -/
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- Art. I § 1 Abs 1 Z 2 und Art. II: die Organe der Gemeinde bei einer Angelegenheit der Gemeindeverwaltung; die des Landes, wenn die Petition
    Z 1 erfüllt und eine Angelegenheit des Landes Wien betrifft. Betrifft sie beides, sagt der Text nichts: `offen`.
    @key art2 -/
def zustaendigeStelle (gueltige : Nat) (gemeindeangelegenheit landesangelegenheit : Wertung.Wertung) : Zustaendigkeit :=
  match gemeindeangelegenheit, landesangelegenheit with
  | .ja, .nein => .gemeinde
  | .nein, .ja => if quorumErreicht gueltige then .land else .nichtErfasst
  | .ja, .ja => if quorumErreicht gueltige then .offen else .gemeinde
  | .ja, .offen => if quorumErreicht gueltige then .offen else .gemeinde
  | .nein, .offen => if quorumErreicht gueltige then .offen else .nichtErfasst
  | .nein, .nein => .nichtErfasst
  | _, _ => .offen


/-! ## Beispiele und Sätze -/

/-- Grenze beim Alter (Lesart: Jahrestag der Geburt): geboren am 15. 6. 2010 ist am 15. 6. 2026 sechzehn. Am 14. 6. 2026 noch nicht,
    am 15. 6. 2026 schon (beide Seiten). -/
example : unterzeichnerGueltig ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ true = .nein := by decide
example : unterzeichnerGueltig ⟨2010, 6, 15⟩ ⟨2026, 6, 15⟩ true = .ja := by decide

/-- Hauptwohnsitz ist Pflicht: ein Nebenwohnsitz in Wien zählt nicht, auch wenn die Person alt genug ist. -/
example : unterzeichnerGueltig ⟨2000, 1, 1⟩ ⟨2027, 1, 2⟩ false = .nein := by decide

/-- Vor dem Geltungsbeginn 2023 gibt es keine geprüfte Fassung: `offen`. -/
example : unterzeichnerGueltig ⟨2000, 1, 1⟩ ⟨2022, 12, 31⟩ true = .offen := by decide

/-- Quorum: 499 Unterschriften reichen nicht, 500 reichen (Grenze beider Seiten). -/
example : quorumErreicht 499 = false := by decide
example : quorumErreicht 500 = true := by decide

/-- Unter 500 Unterschriften entsteht keine Behandlungspflicht, gleich welche Angelegenheit (feststehend schlägt offen). -/
theorem unter_500_keine_pflicht (g : Nat) (h : g < 500) (a b : Wertung.Wertung) : petitionAusschussPflicht g a b = .nein := by
  have hq : quorumErreicht g = false := by
    unfold quorumErreicht; exact decide_eq_false (by omega)
  unfold petitionAusschussPflicht; rw [hq]; cases a <;> cases b <;> rfl

/-- 499 Unterschriften mit offener Angelegenheit: `nein`. 500 mit einer Landesangelegenheit: Pflicht (Art. II). -/
example : petitionAusschussPflicht 499 .offen .offen = .nein := unter_500_keine_pflicht 499 (by decide) _ _
example : petitionAusschussPflicht 500 .ja .nein = .ja := by decide
example : petitionAusschussPflicht 500 .nein .ja = .ja := by decide
example : petitionAusschussPflicht 500 .nein .nein = .nein := by decide
example : petitionAusschussPflicht 500 .offen .nein = .offen := by decide

/-- Jahresfrist (Lesart): veröffentlicht am 2. 1. 2027. Am 1. 1. 2028 ja; der Jahrestag ist ein Sonntag, er und der Montag sind offen, ab
    Dienstag nein. -/
example : unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 1⟩ = .ja := by decide
example : unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 2⟩ = .offen := by decide
example : unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 3⟩ = .offen := by decide
example : unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 4⟩ = .nein := by decide
/-- Jahrestag ist ein Dienstag (veröffentlicht Montag 4. 1. 2027): am 5. 1. 2028 ist es nein. -/
example : unterstuetzungFrist ⟨2027, 1, 4⟩ ⟨2028, 1, 5⟩ = .nein := by decide
/-- Jahrestag ist Karfreitag (26. 3. 2027): Ostermontag ist frei, Dienstag 30. 3. ist noch offen. -/
example : unterstuetzungFrist ⟨2026, 3, 26⟩ ⟨2027, 3, 30⟩ = .offen := by decide
example : unterstuetzungFrist ⟨2026, 3, 26⟩ ⟨2027, 3, 31⟩ = .nein := by decide
/-- Jahrestag 24. 12. 2027 (Freitag): der 27. 12. ist noch offen. -/
example : unterstuetzungFrist ⟨2026, 12, 24⟩ ⟨2027, 12, 27⟩ = .offen := by decide
/-- Vor 2023 veröffentlicht: offen. -/
example : unterstuetzungFrist ⟨2021, 5, 3⟩ ⟨2022, 1, 3⟩ = .offen := by decide

/-- Einladung ohne Hinweis: offen, auch wenn die Person nicht nachkommt. Mit Hinweis und ohne Nachkommen endet die Pflicht. -/
example : weiterbehandlungPflicht false .nein = .offen := by decide
example : weiterbehandlungPflicht true .nein = .nein := by decide

/-- Beispiele: Art. II führt bei 500 Unterschriften auf das Land, darunter ist nichts bestimmt; eine reine Gemeindesache bleibt bei der
    Gemeinde; eine Bundessache ist nicht erfasst. -/
example : zustaendigeStelle 500 .nein .ja = .land := by decide
example : zustaendigeStelle 499 .nein .ja = .nichtErfasst := by decide
example : zustaendigeStelle 500 .ja .nein = .gemeinde := by decide
example : zustaendigeStelle 500 .nein .nein = .nichtErfasst := by decide
example : zustaendigeStelle 500 .ja .ja = .offen := by decide
/-- Ohne 500 Unterschriften greift Art. II nicht. -/
example : zustaendigeStelle 499 .ja .ja = .gemeinde := by decide
example : zustaendigeStelle 499 .nein .offen = .nichtErfasst := by decide

end AustrianLawLean.WrPetitionen.Voraussetzungen
