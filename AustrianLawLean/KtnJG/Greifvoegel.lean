import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Jagdgesetz 2000: Taggreifvögel und Eulen, Umweltorganisationen (§§ 54a bis 54c)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026, abgerufen am 31. Dezember 2026. Kärntner Jagdgesetz 2000,
Gesetzesnummer 20000013. Dokumentnummern: § 54a (`LKT40004230`, seit 6. Mai 2000), § 54b (`LKT40004231`), § 54c (`LKT40019761`,
seit 1. Juli 2024).

## Geltungsbeginn

§§ 54a und 54b werden erst ab dem 6. Mai 2000 beantwortet. § 54c wird nur für Bescheide beantwortet, die ab dem 1. Juli 2024
bereitgestellt wurden (`none` davor); die früheren Fassungen (ab 19. Dezember 2019) sind nicht modelliert. Übergangsrecht (Anlage 1): Für
Bescheide aus der Zeit vor Einführung des Beschwerderechts galten eigene Zustellregeln; Inhaber alter Haltebewilligungen hatten ihre Vögel
bis 1. Februar 1992 zu melden und kennzeichnen zu lassen.

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 54a Abs 1:** „Das Halten von Taggreifvögeln und Eulen ist verboten.“
* **§ 54a Abs 7 Satz 2:** „Der Inhaber einer Zuchtbewilligung darf die nachgezüchteten Tiere ohne zusätzliche Bewilligung längstens sechs
  Monate halten.“
* **§ 54c Abs 2 Satz 2:** „Mit Ablauf von zwei Wochen ab dem Tag der Bereitstellung gilt der Bescheid den Umweltorganisationen gemäß Abs. 1 als
  zugestellt.“
* **§ 54c Abs 3 Satz 1:** „Beschwerden von Umweltorganisationen gemäß Abs. 1 sind binnen vier Wochen ab der Zustellung (Abs. 2) schriftlich bei
  der Behörde einzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Diese Stichtage gelten für die Funktionen, die ein Datum nehmen; die übrigen prüfen keinen Stichtag.

## Rechtsprechung

Abgefragt am 2. 1. 2027: „JagdG Krnt 2000 §54a“ kein Rechtssatz des VwGH, eine Entscheidung des LVwG; „§54c“ sechs Entscheidungen des LVwG.
* **LVwG Kärnten KLVwG-1924/4/2021** (19. 11. 2021, zur damaligen Fassung): Ein am 24. August 2021 (Dienstag) bereitgestellter Bescheid
  galt am 7. September 2021 als zugestellt. Das Modell rechnet die zwei Wochen ebenso.

## Befunde

* **Wer schon einmal eine Bewilligung verloren hat, gilt nie als verlässlich (`widerruf_schliesst_aus`).**
* **Fällt die Zustellfiktion auf einen Feiertag, sind zwei Enden möglich (`beschwerde_feiertag`):** Ob der Ablauf der zwei Wochen auf den
  nächsten Werktag rückt, sagt § 54c nicht; dazwischen ist die Antwort `offen`.

## Nicht modelliert

* § 54a Abs 5 (Art und Zahl der Vögel im Bescheid), Abs 6 (Mitteilung von Veränderungen), Abs 9 (Vordrucke); die Mitteilungen nach dem
  Schlüpfen im Einzelnen.
* § 54c Abs 2 Satz 3 (Akteneinsicht) und Abs 3 Satz 3 (§ 22 Abs 1 VwGVG). Straftatbestände (§ 98) und Verfall (§ 99) zu diesen Paragraphen sind nicht modelliert.
* Die COVID-19-Fristenregeln von 2020 betreffen die Anzeigefrist der Züchter nach Abs 7 nicht sicher (materiellrechtliche Meldepflicht) und
  sind nicht eingerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54a bis 54c Kärntner Jagdgesetz 2000: Haltung von Taggreifvögeln und Eulen, Zuchtfristen, Beschwerde der Umweltorganisationen | `widerruf_schliesst_aus`, `beschwerde_feiertag`

namespace AustrianLawLean.KtnJG.Greifvoegel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der geltenden Fassung der §§ 54a und 54b. -/
def geltungsbeginnHaltung : Datum := ⟨2000, 5, 6⟩

/-- Beginn der geltenden Fassung des § 54c. -/
def geltungsbeginnBeschwerde : Datum := ⟨2024, 7, 1⟩

/-! ## Haltebewilligung (§ 54a Abs 1 bis 4, 8) -/

/-- § 54a Abs 3: Zweck der Haltung. -/
inductive Zweck where
  | forschungOderLehre
  | falknerei (berechtigtNachParagraf36 : Bool)
  /-- Zucht für die Zwecke der lit a, b oder d oder zur Auswilderung gefährdeter Arten. -/
  | zucht
  | schau (fachlicheInformation : Bool) (oeffentlichesInteresse : Wertung)
  | pflegestation
  | anderer

/-- § 54a Abs 3: Ist der Zweck einer der gesetzlichen Fälle?
    @key 20000013/p54a/abs3 -/
def zweckZulaessig (z : Zweck) : Wertung :=
  match z with
  | .forschungOderLehre | .zucht | .pflegestation => ja
  | .falknerei b => ofBool b
  | .schau info interesse => und (ofBool info) interesse
  | .anderer => nein

/-- § 54a Abs 4: Steht fest, dass die Verlässlichkeit fehlt? Gründe des § 37 Abs 4 und 5 oder eine schon einmal widerrufene oder entzogene
    Ausnahmebewilligung.
    @key 20000013/p54a/abs4 -/
def unverlaesslich (gruendeNachParagraf37 : Wertung) (schonEntzogen : Bool) : Wertung :=
  oder gruendeNachParagraf37 (ofBool schonEntzogen)

theorem widerruf_schliesst_aus (w : Wertung) : unverlaesslich w true = ja := by cases w <;> rfl

example : unverlaesslich nein true = ja := widerruf_schliesst_aus nein

/-- Ein Antrag auf Ausnahmebewilligung. -/
structure Antrag where
  zweck : Zweck
  keineAndereZufriedenstellendeLoesung : Wertung
  verlaesslichkeitNachgewiesen : Wertung
  gruendeNachParagraf37 : Wertung
  schonEntzogen : Bool
  wildstandNichtAbtraeglich : Wertung

/-- § 54a Abs 2 bis 4: Darf die Landesregierung bewilligen? `ja` heißt nur, dass die Voraussetzungen erfüllt sind; ein Anspruch folgt
    daraus nicht („darf“). `none` vor dem 6. Mai 2000.
    @key 20000013/p54a/abs2 -/
def bewilligungMoeglich (tag : Datum) (a : Antrag) : Option Wertung :=
  if Datum.lt tag geltungsbeginnHaltung then none
  else some (und a.keineAndereZufriedenstellendeLoesung
    (und a.verlaesslichkeitNachgewiesen
      (und (nicht (unverlaesslich a.gruendeNachParagraf37 a.schonEntzogen))
        (und a.wildstandNichtAbtraeglich (zweckZulaessig a.zweck)))))

/-- Muster: eine Pflegestation, bei der alles erfüllt ist. -/
def musterAntrag : Antrag :=
  { zweck := .pflegestation, keineAndereZufriedenstellendeLoesung := .ja, verlaesslichkeitNachgewiesen := .ja,
    gruendeNachParagraf37 := .nein, schonEntzogen := false, wildstandNichtAbtraeglich := .ja }

theorem ktnjg_bewilligung_beispiele :
    bewilligungMoeglich ⟨2027, 1, 10⟩ musterAntrag = some ja ∧
      bewilligungMoeglich ⟨2027, 1, 10⟩ { musterAntrag with schonEntzogen := true } = some nein ∧
      bewilligungMoeglich ⟨2027, 1, 10⟩ { musterAntrag with zweck := .anderer } = some nein ∧
      bewilligungMoeglich ⟨2027, 1, 10⟩ { musterAntrag with zweck := .falknerei false } = some nein ∧
      bewilligungMoeglich ⟨2027, 1, 10⟩ { musterAntrag with zweck := .falknerei true } = some ja ∧
      bewilligungMoeglich ⟨2027, 1, 10⟩ { musterAntrag with zweck := .schau true offen } = some offen ∧
      bewilligungMoeglich ⟨2027, 1, 10⟩ { musterAntrag with zweck := .schau false ja } = some nein ∧
      bewilligungMoeglich ⟨2000, 5, 5⟩ musterAntrag = none := by decide +kernel

/-- § 54a Abs 1: Ist das Halten verboten? Ohne Bewilligung ja; mit Bewilligung trägt § 54a Abs 1 das Verbot nicht (die Bewilligung gilt nur für
    die festgelegten Arten und Zahlen). `none` vor dem 6. Mai 2000.
    @key 20000013/p54a/abs1 -/
def haltenVerboten (tag : Datum) (vonBewilligungGedeckt : Bool) : Option Bool :=
  if Datum.lt tag geltungsbeginnHaltung then none else some (!vonBewilligungGedeckt)

theorem ktnjg_halten_beispiele :
    haltenVerboten ⟨2027, 1, 10⟩ false = some true ∧ haltenVerboten ⟨2027, 1, 10⟩ true = some false := by decide +kernel

/-- § 54a Abs 8: Muss die Bewilligung entzogen werden, weil eine Voraussetzung nachträglich wegfällt? Die Landesregierung „hat“ zu
    entziehen. Die Voraussetzungen sind dieselben wie bei der Erteilung (`bewilligungMoeglich`); `jetzt` beschreibt den heutigen Stand.
    @key 20000013/p54a/abs8 -/
def entziehungPflicht (tag : Datum) (jetzt : Antrag) : Option Wertung :=
  (bewilligungMoeglich tag jetzt).map nicht

theorem ktnjg_entziehung_beispiele :
    entziehungPflicht ⟨2027, 1, 10⟩ musterAntrag = some nein ∧
      entziehungPflicht ⟨2027, 1, 10⟩ { musterAntrag with wildstandNichtAbtraeglich := nein } = some ja ∧
      entziehungPflicht ⟨2027, 1, 10⟩ { musterAntrag with verlaesslichkeitNachgewiesen := offen } = some offen := by decide +kernel

/-! ## Zucht (§ 54a Abs 7, § 54b) -/

/-- § 54a Abs 7 Satz 1: Ist die erste Eiablage binnen drei Tagen angezeigt? Ob ein Ende an einem freien Tag rückt, ist offen.
    `none` vor dem 6. Mai 2000.
    @key 20000013/p54a/abs7/satz1 -/
def eiablageRechtzeitig (gelegt angezeigt : Datum) : Option Wertung :=
  if Datum.lt gelegt geltungsbeginnHaltung then none
  else if Datum.lt angezeigt gelegt then some offen
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage gelegt 3) angezeigt)

/-- Gelegt Montag, 12. April 2027: am 15. April ja, am 16. April nein. Gelegt Mittwoch, 14. April: die drei Tage enden am Samstag, am Montag,
    19. April, ist die Antwort `offen`. Eine Anzeige vor der Eiablage ist `offen`. -/
theorem eiablage_grenze :
    eiablageRechtzeitig ⟨2027, 4, 12⟩ ⟨2027, 4, 15⟩ = some ja ∧ eiablageRechtzeitig ⟨2027, 4, 12⟩ ⟨2027, 4, 16⟩ = some nein ∧
      eiablageRechtzeitig ⟨2027, 4, 14⟩ ⟨2027, 4, 19⟩ = some offen ∧ eiablageRechtzeitig ⟨2027, 4, 12⟩ ⟨2027, 4, 11⟩ = some offen := by
  decide +kernel

/-- § 54a Abs 7 Satz 2: Deckt die Zuchtbewilligung das Halten eines nachgezüchteten Tieres noch? Höchstens sechs Monate, gerechnet ab dem
    Schlüpfen (Lesart: der Satz nennt den Beginn nicht). Danach braucht es eine zusätzliche Bewilligung.
    @key 20000013/p54a/abs7/satz2 -/
def nachzuchtOhneZusatzbewilligung (geschluepft tag : Datum) : Option Bool :=
  if Datum.lt geschluepft geltungsbeginnHaltung || Datum.lt tag geschluepft then none
  else some (Datum.le tag (Datum.plusMonate geschluepft 6))

theorem nachzucht_grenze :
    nachzuchtOhneZusatzbewilligung ⟨2027, 5, 10⟩ ⟨2027, 11, 10⟩ = some true ∧
      nachzuchtOhneZusatzbewilligung ⟨2027, 5, 10⟩ ⟨2027, 11, 11⟩ = some false ∧
      nachzuchtOhneZusatzbewilligung ⟨2027, 5, 10⟩ ⟨2027, 5, 9⟩ = none := by decide +kernel

/-- § 54b: Tag, an dem nachgezüchtete Tiere zu beringen sind (sechs Wochen nach dem Schlüpfen, Zuchtbewilligung); sonst bei Erteilung.
    @key 20000013/p54b -/
def beringung (zucht : Bool) (erteilt geschluepft : Datum) : Datum :=
  if zucht then Datum.plusTage geschluepft 42 else erteilt

theorem beringung_beispiele :
    beringung true ⟨2027, 1, 4⟩ ⟨2027, 5, 10⟩ = ⟨2027, 6, 21⟩ ∧ beringung false ⟨2027, 1, 4⟩ ⟨2027, 5, 10⟩ = ⟨2027, 1, 4⟩ := by
  decide +kernel

/-! ## Beschwerde der Umweltorganisationen (§ 54c) -/

/-- § 54c Abs 1: Gegenstand des Bescheids. -/
inductive Gegenstand where
  /-- Ausnahme nach § 52 Abs 1 oder 2 erster Satz; `geschuetzteArt`: Anhang IV lit a FFH-RL, Anhang I oder Art 1 bis 5 VS-RL. -/
  | ausnahmeSchonzeit (geschuetzteArt : Bool)
  /-- § 52 Abs 2 letzter Satz, Abs 2a, Abs 3 oder § 54a Abs 2. -/
  | weitereAusnahmeOderHaltung
  /-- § 68 Abs 2 und 3; `anhangIV`: Fang- und Tötungsmittel nach Anhang IV der Richtlinien. -/
  | jagdmethode (anhangIV : Bool)
  | anderer

/-- § 54c Abs 1: Hat eine Umweltorganisation das Beschwerderecht? Anerkannt nach § 19 Abs 7 UVP-G 2000 mit Kärnten in der örtlichen
    Anerkennung. `none` vor dem 1. Juli 2024.
    @key 20000013/p54c/abs1 -/
def beschwerdeRecht (bereitgestellt : Datum) (anerkanntMitKaernten : Bool) (g : Gegenstand) : Option Bool :=
  if Datum.lt bereitgestellt geltungsbeginnBeschwerde then none
  else some (anerkanntMitKaernten && (match g with
    | .ausnahmeSchonzeit a => a
    | .weitereAusnahmeOderHaltung => true
    | .jagdmethode a => a
    | .anderer => false))

theorem ktnjg_recht_beispiele :
    beschwerdeRecht ⟨2027, 1, 4⟩ true (.ausnahmeSchonzeit true) = some true ∧
      beschwerdeRecht ⟨2027, 1, 4⟩ true (.ausnahmeSchonzeit false) = some false ∧
      beschwerdeRecht ⟨2027, 1, 4⟩ true .weitereAusnahmeOderHaltung = some true ∧
      beschwerdeRecht ⟨2027, 1, 4⟩ true (.jagdmethode false) = some false ∧
      beschwerdeRecht ⟨2027, 1, 4⟩ false .weitereAusnahmeOderHaltung = some false ∧
      beschwerdeRecht ⟨2024, 6, 30⟩ true .weitereAusnahmeOderHaltung = none := by decide +kernel

/-- § 54c Abs 2 Satz 2: Tag der Zustellfiktion (zwei Wochen ab der Bereitstellung), rechnerisch.
    @key 20000013/p54c/abs2/satz2 -/
def zugestellt (bereitgestellt : Datum) : Datum := Datum.plusTage bereitgestellt 14

/-- § 54c Abs 3 Satz 1: Ist die Beschwerde rechtzeitig (vier Wochen ab der Zustellung, mit § 33 Abs 2 AVG)? Ob auch der Ablauf der zwei
    Wochen an einem freien Tag rückt, ist offen: `ja` nach der rechnerischen Zustellung, `offen` bis zum Ende nach der verschobenen.
    `none` vor dem 1. Juli 2024.
    @key 20000013/p54c/abs3/satz1 -/
def beschwerdeRechtzeitig (bereitgestellt eingebracht : Datum) : Option Wertung :=
  if Datum.lt bereitgestellt geltungsbeginnBeschwerde then none
  else if Datum.lt eingebracht bereitgestellt then some offen
  else
    let frueh := fristendeAvg33 (Datum.plusTage (zugestellt bereitgestellt) 28)
    let spaet := fristendeAvg33 (Datum.plusTage (fristendeAvg33 (zugestellt bereitgestellt)) 28)
    some (if Datum.le eingebracht frueh then ja else if Datum.le eingebracht spaet then offen else nein)

/-- Bereitgestellt Dienstag, 5. Jänner 2027: zugestellt 19. Jänner, letzter Tag 16. Februar. -/
theorem ktnjg_beschwerde_grenze :
    zugestellt ⟨2027, 1, 5⟩ = ⟨2027, 1, 19⟩ ∧ beschwerdeRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 2, 16⟩ = some ja ∧
      beschwerdeRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 2, 17⟩ = some nein ∧ beschwerdeRechtzeitig ⟨2024, 6, 30⟩ ⟨2024, 7, 1⟩ = none := by
  decide +kernel

/-- Bereitgestellt Dienstag, 12. Oktober 2027: die zwei Wochen enden am Nationalfeiertag (26. Oktober). Ohne Verschiebung ist der letzte Tag
    der 23. November, mit Verschiebung der 24. November; dazwischen `offen`. Auch ein Wochenende kann zwei Enden ergeben, wenn danach
    ein Feiertag folgt: Bereitstellung 13. März 2027, letzter sicherer Tag 26. April. -/
theorem beschwerde_feiertag :
    beschwerdeRechtzeitig ⟨2027, 10, 12⟩ ⟨2027, 11, 23⟩ = some ja ∧ beschwerdeRechtzeitig ⟨2027, 10, 12⟩ ⟨2027, 11, 24⟩ = some offen ∧
      beschwerdeRechtzeitig ⟨2027, 10, 12⟩ ⟨2027, 11, 25⟩ = some nein ∧
      beschwerdeRechtzeitig ⟨2027, 3, 13⟩ ⟨2027, 4, 26⟩ = some ja ∧ beschwerdeRechtzeitig ⟨2027, 3, 13⟩ ⟨2027, 4, 27⟩ = some offen := by decide +kernel

/-- § 54c Abs 2 Satz 4: Darf der Bescheid am Tag `tag` von der Plattform entfernt werden (frühestens sechs Wochen nach der Bereitstellung; Lesart: ab dem 42. Tag danach)?
    @key 20000013/p54c/abs2/satz4 -/
def entfernenErlaubt (bereitgestellt tag : Datum) : Option Bool :=
  if Datum.lt bereitgestellt geltungsbeginnBeschwerde then none
  else some (Datum.le (Datum.plusTage bereitgestellt 42) tag)

theorem entfernen_grenze :
    entfernenErlaubt ⟨2027, 1, 5⟩ ⟨2027, 2, 15⟩ = some false ∧ entfernenErlaubt ⟨2027, 1, 5⟩ ⟨2027, 2, 16⟩ = some true := by
  decide +kernel

/-- § 54c Abs 3 Satz 2: Ist die aufschiebende Wirkung schon nach dem Gesetz ausgeschlossen? Nur bei Bescheiden aus den Gründen des Art 16
    Abs 1 lit b FFH-RL oder Art 9 Abs 1 lit a dritter Spiegelstrich VS-RL; sonst regelt der Satz nichts (`none`).
    @key 20000013/p54c/abs3/satz2 -/
def aufschiebendeWirkungAusgeschlossen (grundFfhArt16bOderVsArt9 : Bool) : Option Bool :=
  if grundFfhArt16bOderVsArt9 then some true else none

theorem ktnjg_aufschiebung_beispiele :
    aufschiebendeWirkungAusgeschlossen true = some true ∧ aufschiebendeWirkungAusgeschlossen false = none := by decide

/-! ## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p54a/abs5: Art und Zahl im Bescheid.
* @nicht-modelliert 20000013/p54a/abs6: Mitteilung von Veränderungen (unverzüglich).
* @nicht-modelliert 20000013/p54a/abs9: Vordrucke.
* @nicht-modelliert 20000013/p54c/abs2/satz1: Bereitstellung auf der Plattform.
* @nicht-modelliert 20000013/p54c/abs2/satz3: Akteneinsicht.
* @nicht-modelliert 20000013/p54c/abs3/satz3: Verweis auf § 22 Abs 1 VwGVG.
-/

end AustrianLawLean.KtnJG.Greifvoegel
