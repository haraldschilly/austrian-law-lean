import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# NÖ Aufzugsordnung 2016: außerordentliche Überprüfung, Gebrechen, Sperre, Betreuung und Strafen (§§ 7, 8, 11, 16)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Niederösterreichisches Landesrecht, Fassung vom 25. Dezember 2026, CC BY 4.0. NÖ Aufzugsordnung 2016
(Gesetzesnummer 20001147): § 7 (`LNO40022146`), § 8 (`LNO40022147`), § 11 (`LNO40022150`), § 16 (`LNO40022155`), gültig ab
1. März 2017. NÖ Aufzugstechnikverordnung 2017 (Gesetzesnummer 20001156): § 16 (`LNO40023224`), § 17 (`LNO40023225`), § 18
(`LNO40023226`), § 19 (`LNO40023227`), ab 1. März 2017.

Zitate (wörtlich):
* **§ 8 Abs 1:** „Die Baubehörde hat auf Kosten des Eigentümers eine außerordentliche Überprüfung der überwachungsbedürftigen
  Hebeanlage durch eine Inspektionsstelle anzuordnen, wenn dies aus Gründen der Sicherheit von Personen erforderlich ist.“
* **§ 7 Abs 5:** „Im Falle des fruchtlosen Ablaufs der gesetzten Frist hat die Inspektionsstelle dies der Baubehörde
  schriftlich mitzuteilen.“
* **§ 11 Abs 1:** „Wird ein die Betriebssicherheit gefährdendes Gebrechen an einer überwachungsbedürftigen Hebeanlage erkannt,
  ist der Eigentümer verpflichtet, die Anlage so lange außer Betrieb zu setzen, bis das Gebrechen behoben ist.“
* **§ 11 Abs 2:** „Die Sperre ist wieder aufzuheben, wenn der Baubehörde ein positiver Überprüfungsbefund vorgelegt und im Fall
  der Z 4 die ausreichende Vorsorge nach § 10 nachgewiesen wird.“
* **§ 17 Abs 2 ATV:** „Der Zeitraum zwischen der Notrufabgabe und dem Eintreffen des Hebeanlagenwärters oder der befugten
  Person des Betreuungsunternehmens beim Personenaufzug oder bei der Hebeeinrichtung für Personen darf 30 Minuten nicht
  überschreiten.“
* **§ 18 Abs 1 ATV:** „Der Hebeanlagenwärter muss mindestens 18 Jahre alt, geistig und körperlich geeignet und verlässlich
  sein.“
* **§ 19 Abs 2 ATV:** „sowie jedenfalls längstens nach fünf Jahren ist eine neuerliche Überprüfung samt Bescheinigung vornehmen
  zu lassen“.
* **§ 16 Abs 1:** „Eine Verwaltungsübertretung begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden Handlung bildet“.

## Annahmen und Lesarten

1. **Fristen.** Ob die Frist nach § 7 Abs 5 und die Fünfjahresfrist des § 19 Abs 2 ATV an einem freien Tag weiterlaufen, ordnet
   der Text nicht an: dazwischen `offen`.
2. **Stichtag.** Gesetz und Verordnung gelten ab dem 1. März 2017 (§ 21 Abs 1). Für frühere Vorfälle geben die Funktionen
   `offen` oder `none`.
3. **Strafrahmen** gilt nur, wenn die Tat nicht gerichtlich strafbar ist (Eingabe `gerichtlichStrafbar`).
4. **Versuch.** § 16 erwähnt ihn nicht; nach § 8 Abs 1 VStG ist der Versuch nur strafbar, wenn die Verwaltungsvorschrift das
   ausdrücklich anordnet (nicht modelliert).

5. **Anwendungsbereich** ist vorausgesetzt: überwachungsbedürftige Hebeanlage nach §§ 1 und 2. § 1 nennt keine Ausnahme für gewerbliche
   Betriebsanlagen, § 15 in der Fassung bis 31. Dezember 2025 aber schon: Für sie galten die §§ 7 bis 11 nicht; Stichtage vor 2026
   setzen daher voraus, dass die Anlage nicht zu einer solchen Betriebsanlage gehört (`NOeAufzO.Verfahren.betriebsregelnGelten`).
   Vorrang von Bundesrecht nicht geprüft; die Ausnahmen des § 1 Abs 2 sind
   nicht geprüft. Die Befreiungsfrist betrifft Personenaufzüge und Hebeeinrichtungen für Personen.

## Geltungsbeginn

NÖ AO 2016 und ATV 2017 gelten ab dem 1. März 2017 (§ 21 Abs 1, § 22 Abs 1). §§ 7, 8, 11 und 16 sind seit dem Stammgesetz
unverändert. Anhängige Verfahren sind nach § 20 Abs 1 nach der bisherigen Rechtslage (NÖ Aufzugsordnung 1995) zu Ende zu führen;
das Modell setzt für Behördenmaßnahmen ein danach eingeleitetes Verfahren voraus. Die Novelle LGBl. Nr. 104/2025 (ab 1. Jänner
2026) änderte §§ 4, 12 bis 15, nicht die hier modellierten.

Jede Entscheidungsfunktion kennt den Tag des beurteilten Vorgangs (`stichtag`, sonst ihre eigene Tagesangabe) und gibt vor dem
ersten Tag der gelesenen Fassung `offen` oder `none`.

## Rechtsprechung

Abfragen im RIS (Lvwg, Entscheidungstexte, ‚Hebeanlage UND NÖ Aufzugsordnung 2016‘): 3 Treffer, sie betreffen die
Bewilligung nach § 4 (LVwG-AV-1032/001-2024, LVwG-AV-259/004-2018, LVwG-AV-369/002-2017); zu §§ 7, 8, 11 und 16 wurde nichts
gefunden. VwGH-Rechtssätze zu ‚Aufzugsordnung‘ betreffen Nachbarrechte (2008/05/0130).

## Befunde

* Die außerordentliche Überprüfung ist in Niederösterreich Pflicht (`ausserordentlich`), nicht wie in Kärnten ein Ermessen (`ausserordentlich`).
* § 11 Abs 2 ordnet die Aufhebung der Sperre an, wenn ein positiver Befund vorliegt und bei fehlender Betreuung (Z 4) auch die
  Vorsorge nachgewiesen ist (`sperreAufzuheben`). Ohne Befund ergibt das Modell keine Aufhebungspflicht.

## Nicht modelliert

* §§ 1 bis 6 (Geltungsbereich, Begriffe, Bewilligung, Vorprüfung, Abnahmeprüfung), § 7 Abs 2 bis 4, 6, 7 (Mitteilungen,
  Anlagenbuch, Zutritt), § 8 Abs 2 und 3, § 10 (Anlagenbetreuung im Einzelnen).
* §§ 12 bis 15 (Inspektionsstellen, Zuständigkeiten), § 17 bis § 19.
* ATV §§ 1 bis 11, 15, 16 Abs 1 (Meldung nicht sofort behebbarer Mängel), § 17 Abs 3 und 4, § 18 Abs 3, § 19 Abs 1 und 3.
* § 31 VStG (Verfolgungsverjährung) und die Ersatzfreiheitsstrafen als Höhe im Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 7, 8, 11, 16 NÖ Aufzugsordnung 2016, §§ 16 bis 19 NÖ ATV 2017 (Sperre, Befreiung, Strafen) | `ausserordentlich`, `sperrgrund`, `strafrahmen`

namespace AustrianLawLean.NOeAufzO.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Datum

/-- Inkrafttreten von Gesetz und Verordnung. -/
def fassungAb : Datum := ⟨2017, 3, 1⟩

/-! ## Außerordentliche Überprüfung (§ 8 Abs 1) -/

/-- Ergebnis des § 8 Abs 1. -/
inductive Anordnung where
  /-- „hat … anzuordnen“, auf Kosten des Eigentümers. -/
  | mussAufKostenEigentuemer
  | keineAnordnung
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 1: außerordentliche Überprüfung, wenn aus Gründen der Sicherheit von Personen erforderlich. -/
def ausserordentlich (stichtag : Datum) (erforderlich : Wertung) : Anordnung :=
  if stichtag.lt fassungAb then .offen
  else (match erforderlich with
  | .ja => .mussAufKostenEigentuemer
  | .nein => .keineAnordnung
  | .offen => .offen)

/-- Ist die Überprüfung erforderlich, muss die Baubehörde sie anordnen: keine Entscheidung dagegen ist möglich (ausgewiesen:
    entfaltet die Definition). -/
theorem noe_pflicht (s : Datum) (hs : s.lt fassungAb = false)
    (e : Wertung) (h : e = .ja) : ausserordentlich s e = .mussAufKostenEigentuemer := by
  subst h; simp [ausserordentlich, hs]

example : ausserordentlich ⟨2027, 1, 1⟩ .ja = .mussAufKostenEigentuemer := noe_pflicht ⟨2027, 1, 1⟩ (by decide) .ja rfl
example : ausserordentlich ⟨2027, 1, 1⟩ .nein = .keineAnordnung := by decide
example : ausserordentlich ⟨2027, 1, 1⟩ .offen = .offen := by decide

/-! ## Gebrechen und Meldung (§ 7 Abs 5) -/

/-- § 7 Abs 5: muss die Inspektionsstelle der Baubehörde schreiben? `fristEnde` ist die im Gutachten genannte Frist, `behoben`
    der Tag des Nachweises der Behebung. Nach fruchtlosem Ablauf bleibt die Pflicht (Lesart). -/
def mitteilungspflicht (fristEnde heute : Datum) (behoben : Option Datum) : Wertung :=
  if fristEnde.lt fassungAb then .offen
  else match behoben with
    | some d => (rechtzeitigMitOderOhneVerschiebung fristEnde d).nicht
    | none => (rechtzeitigMitOderOhneVerschiebung fristEnde heute).nicht

example : mitteilungspflicht ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ none = .nein := by decide +kernel
example : mitteilungspflicht ⟨2027, 3, 15⟩ ⟨2027, 3, 16⟩ none = .ja := by decide +kernel
example : mitteilungspflicht ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 3, 15⟩) = .nein := by decide +kernel
example : mitteilungspflicht ⟨2027, 3, 13⟩ ⟨2027, 3, 15⟩ none = .offen := by decide +kernel
example : mitteilungspflicht ⟨2016, 3, 13⟩ ⟨2016, 3, 15⟩ none = .offen := by decide +kernel

/-! ## Außerbetriebnahme und Sperre (§ 11) -/

/-- § 11 Abs 1: der Eigentümer muss die Anlage außer Betrieb setzen, solange ein die Betriebssicherheit gefährdendes Gebrechen
    erkannt und nicht behoben ist. -/
def ausserBetriebZuSetzen (stichtag : Datum) (gebrechenGefaehrdet : Wertung) (behoben : Bool) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (gebrechenGefaehrdet.und (Wertung.ofBool (!behoben)))

example : ausserBetriebZuSetzen ⟨2027, 1, 1⟩ .ja false = .ja := by decide
example : ausserBetriebZuSetzen ⟨2027, 1, 1⟩ .ja true = .nein := by decide
example : ausserBetriebZuSetzen ⟨2027, 1, 1⟩ .offen false = .offen := by decide

/-- § 11 Abs 2 Z 1 bis 4: Anlässe, die Anlage mit Bescheid zu sperren. -/
inductive Sperranlass where
  /-- Z 1: Meldung der Inspektionsstelle nach § 7 Abs 5. -/
  | meldungFruchtloserFrist
  /-- Z 2: festgestellte Gefährdung bei der außerordentlichen Überprüfung nach § 8 Abs 2. -/
  | gefaehrdungAusserordentlich
  /-- Z 3: vorgeschriebene Maßnahmen nach § 9 Abs 4. -/
  | massnahmenSicherheitspruefung
  /-- Z 4: fehlende Vorsorge für Kontrolle und Befreiung. -/
  | keineBetreuung
  deriving DecidableEq, Repr

/-- § 11 Abs 2: die Baubehörde „hat“ zu sperren, sobald einer der Anlässe vorliegt. -/
def sperrgrund (stichtag : Datum) (anlaesse : List Sperranlass) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (!anlaesse.isEmpty)

/-- Jeder der vier Anlässe allein zwingt zur Sperre (ausgewiesen: entfaltet die Definition). -/
theorem jeder_anlass_sperrt (s : Datum) (hs : s.lt fassungAb = false)
    (a : Sperranlass) (rest : List Sperranlass) : sperrgrund s (a :: rest) = some true := by
  simp [sperrgrund, hs]

example : sperrgrund ⟨2027, 1, 1⟩ [.keineBetreuung] = some true := jeder_anlass_sperrt ⟨2027, 1, 1⟩ (by decide) .keineBetreuung []
example : sperrgrund ⟨2027, 1, 1⟩ [] = some false := by decide

/-- § 11 Abs 2 letzter Satz: die Sperre ist aufzuheben, wenn ein positiver Befund vorliegt und, falls die Betreuung fehlte
    (Z 4), die Vorsorge nachgewiesen ist. -/
def sperreAufzuheben (stichtag : Datum) (keineBetreuungWarAnlass positiverBefund vorsorgeNachgewiesen : Bool) :
    Option Bool :=
  if stichtag.lt fassungAb then none
  else some (positiverBefund && (!keineBetreuungWarAnlass || vorsorgeNachgewiesen))

/-- Ohne positiven Befund besteht im Modell keine Pflicht zur Aufhebung. -/
theorem ohne_befund_keine_aufhebung (s : Datum) (hs : s.lt fassungAb = false)
    (a v : Bool) : sperreAufzuheben s a false v = some false := by
  simp [sperreAufzuheben, hs]

example : sperreAufzuheben ⟨2027, 1, 1⟩ true false true = some false := ohne_befund_keine_aufhebung ⟨2027, 1, 1⟩ (by decide) true true
example : sperreAufzuheben ⟨2027, 1, 1⟩ true true false = some false := by decide
example : sperreAufzuheben ⟨2027, 1, 1⟩ true true true = some true := by decide
example : sperreAufzuheben ⟨2027, 1, 1⟩ false true false = some true := by decide

/-- § 16 Abs 2 ATV: sind nicht sofort behebbare Mängel geeignet, die Sicherheit von Personen zu gefährden, ist die Anlage
    unverzüglich außer Betrieb zu setzen und die weitere Benutzung zu verhindern. -/
def maengelZwingenAusserBetrieb (stichtag : Datum) (nichtSofortBehebbar : Bool) (gefaehrdetPersonen : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if nichtSofortBehebbar then gefaehrdetPersonen else .offen)

example : maengelZwingenAusserBetrieb ⟨2027, 1, 1⟩ true .ja = .ja := by decide
example : maengelZwingenAusserBetrieb ⟨2027, 1, 1⟩ true .nein = .nein := by decide
example : maengelZwingenAusserBetrieb ⟨2027, 1, 1⟩ false .ja = .offen := by decide

/-! ## Betreuung: Befreiung, Wärter, Fernüberwachung (ATV §§ 17 bis 19) -/

/-- § 17 Abs 1 und 2 ATV: unverzüglich befreien (Wertung), höchstens 30 Minuten bis zum Eintreffen. -/
def befreiungRechtzeitig (stichtag : Datum) (minutenBisEintreffen : Nat) (unverzueglich : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if 30 < minutenBisEintreffen then .nein else unverzueglich)

example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 30 .ja = .ja := by decide
example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 31 .ja = .nein := by decide
example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 5 .offen = .offen := by decide

/-- § 18 Abs 1 ATV: Mindestalter 18 Jahre und Eignung und Verlässlichkeit (Wertung). -/
def waerterBestellbar (geburt tag : Datum) (geeignetUndVerlaesslich : Wertung) : Wertung :=
  if tag.lt fassungAb then .offen
  else ((Wertung.ofBool (vollendetAmAnfang geburt tag 18)).und geeignetUndVerlaesslich)

example : waerterBestellbar ⟨2009, 7, 1⟩ ⟨2027, 7, 1⟩ .ja = .ja := by decide +kernel
example : waerterBestellbar ⟨2009, 7, 1⟩ ⟨2027, 6, 30⟩ .ja = .nein := by decide +kernel
example : waerterBestellbar ⟨2009, 7, 1⟩ ⟨2027, 7, 1⟩ .offen = .offen := by decide +kernel

/-- § 19 Abs 2 Satz 2 ATV: nach jeder Änderung und längstens nach fünf Jahren ist die Fernüberwachung neu zu prüfen. Bei einer
    Änderung nennt der Text keine Frist (`offen`, solange die fünf Jahre laufen). Liegt die letzte Prüfung vor dem 1. März 2017,
    ist das Ergebnis `nein` erst, wenn auch fünf Jahre seit diesem Tag vergangen sind, sonst `offen`. -/
def fernueberwachungRechtzeitig (letzte tag : Datum) (geaendertSeither : Bool) : Wertung :=
  if tag.lt fassungAb then .offen
  else match rechtzeitigMitOderOhneVerschiebung (letzte.plusMonate 60) tag with
    | .nein =>
      if letzte.lt fassungAb && !(fassungAb.plusMonate 60).lt tag then .offen else .nein
    | w => if letzte.lt fassungAb || geaendertSeither then .offen else w

example : fernueberwachungRechtzeitig ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ false = .ja := by decide +kernel
example : fernueberwachungRechtzeitig ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ false = .nein := by decide +kernel
example : fernueberwachungRechtzeitig ⟨2022, 3, 1⟩ ⟨2025, 3, 1⟩ true = .offen := by decide +kernel
/-- Fünf Jahre nach dem 14. März 2022 endet die Frist an einem Sonntag, 14. März 2027: am Montag offen. -/
example : fernueberwachungRechtzeitig ⟨2022, 3, 14⟩ ⟨2027, 3, 15⟩ false = .offen := by decide +kernel

/-- Letzte Prüfung vor dem 1. März 2017: nach Ablauf von fünf Jahren auch seit diesem Tag nicht mehr rechtzeitig. -/
example : fernueberwachungRechtzeitig ⟨2017, 2, 1⟩ ⟨2027, 1, 1⟩ false = .nein := by decide +kernel
example : fernueberwachungRechtzeitig ⟨2015, 1, 1⟩ ⟨2021, 1, 1⟩ false = .offen := by decide +kernel

/-! ## Strafen (§ 16) -/

/-- § 16 Abs 1 Z 1 bis 8. -/
inductive Uebertretung where
  | ohneBewilligung
  | fertigstellungNichtAngezeigt
  | mitteilungUnterlassen
  | ueberpruefungUnterlassen
  | zutrittVerweigert
  | unrichtigesGutachten
  | betreuungUnterlassen
  | trotzGebrechenBetrieben
  deriving DecidableEq, Repr

/-- Geldstrafenrahmen in Euro und höchste Ersatzfreiheitsstrafe in Wochen. -/
structure Rahmen where
  /-- `none`: § 16 nennt keine Mindeststrafe (allgemeine Regeln des VStG nicht modelliert). -/
  mindestEuro : Option Nat
  hoechstEuro : Nat
  ersatzHoechstWochen : Nat
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Z 1 (Z 1, 6 und 7 des Abs 1) 365 bis 7 300 Euro, bis zwei Wochen; Z 2 (übrige) bis 3 650 Euro, bis eine Woche.
    `none`, wenn die Tat gerichtlich strafbar ist oder vor `fassungAb` liegt. -/
def strafrahmen (tattag : Datum) (u : Uebertretung) (gerichtlichStrafbar : Bool) : Option Rahmen :=
  if tattag.lt fassungAb || gerichtlichStrafbar then none
  else some (match u with
    | .ohneBewilligung | .unrichtigesGutachten | .betreuungUnterlassen => ⟨some 365, 7300, 2⟩
    | _ => ⟨none, 3650, 1⟩)

/-- Eine Mindeststrafe (365 Euro) gibt es genau für Z 1, 6 und 7. -/
theorem mindeststrafe_gdw (t : Datum) (u : Uebertretung) (r : Rahmen) (h : strafrahmen t u false = some r) :
    r.mindestEuro = some 365 ↔ (u = .ohneBewilligung ∨ u = .unrichtigesGutachten ∨ u = .betreuungUnterlassen) := by
  unfold strafrahmen at h
  split at h
  · cases h
  · cases u <;> cases h <;> decide

example : strafrahmen ⟨2027, 1, 1⟩ .ohneBewilligung false = some ⟨some 365, 7300, 2⟩ := by decide
example : strafrahmen ⟨2027, 1, 1⟩ .unrichtigesGutachten false = some ⟨some 365, 7300, 2⟩ := by decide
example : strafrahmen ⟨2027, 1, 1⟩ .betreuungUnterlassen false = some ⟨some 365, 7300, 2⟩ := by decide
example : strafrahmen ⟨2027, 1, 1⟩ .zutrittVerweigert false = some ⟨none, 3650, 1⟩ := by decide
example : strafrahmen ⟨2027, 1, 1⟩ .trotzGebrechenBetrieben false = some ⟨none, 3650, 1⟩ := by decide
example : strafrahmen ⟨2027, 1, 1⟩ .zutrittVerweigert true = none := by decide
example : strafrahmen ⟨2017, 2, 28⟩ .zutrittVerweigert false = none := by decide
example : (⟨some 365, 7300, 2⟩ : Rahmen).mindestEuro = some 365 ↔
    (Uebertretung.ohneBewilligung = .ohneBewilligung ∨ Uebertretung.ohneBewilligung = .unrichtigesGutachten
      ∨ Uebertretung.ohneBewilligung = .betreuungUnterlassen) :=
  mindeststrafe_gdw ⟨2027, 1, 1⟩ .ohneBewilligung _ (by decide)

/-! ## Vor der gelesenen Fassung: kein Ergebnis -/

example : ausserordentlich ⟨2017, 2, 28⟩ .ja = .offen := by decide
example : ausserBetriebZuSetzen ⟨2017, 2, 28⟩ .ja false = .offen := by decide
example : sperrgrund ⟨2017, 2, 28⟩ [.keineBetreuung] = none := by decide
example : sperreAufzuheben ⟨2017, 2, 28⟩ false true false = none := by decide
example : maengelZwingenAusserBetrieb ⟨2017, 2, 28⟩ true .ja = .offen := by decide
example : befreiungRechtzeitig ⟨2017, 2, 28⟩ 31 .ja = .offen := by decide
example : waerterBestellbar ⟨1990, 1, 1⟩ ⟨2017, 2, 28⟩ .ja = .offen := by decide

end AustrianLawLean.NOeAufzO.Betrieb
