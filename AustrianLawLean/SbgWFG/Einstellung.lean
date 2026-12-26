import AustrianLawLean.SbgWFG.Wohnbeihilfe

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Höhe der erweiterten Wohnbeihilfe, Empfänger, Einstellung, Rückzahlung und Zinsen (§§ 33, 34 und 39 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 26. Dezember 2026. § 33 (`LSB40028974`), § 34
(`LSB40028975`), § 39 (`LSB40028980`), alle in Kraft seit 1. Jänner 2025. Beträge in ganzen Cent. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 33 Abs 2 (`LSB40028974`):** „Für die Höhe der erweiterten Wohnbeihilfe ist § 32 mit der Maßgabe anzuwenden, dass statt dem maßgeblichen Wohnungsaufwand gemäß § 32 Abs 2 Z 1 bis 3 der zu leistende Hauptmietzins heranzuziehen ist.“
* **§ 33 Abs 3 (`LSB40028974`, Auszug):** „einen Höchstbetrag, einen Mindestbetrag, bei dessen Nichterreichen keine Auszahlung erfolgt“.
* **§ 34 Abs 2 (`LSB40028975`, Auszug):** „die Wohnbeihilfe für geförderte Mietwohnungen: auf das der Förderungswerberin bzw dem Förderwerber lautende Verrechnungskonto des Vermieters bzw der Vermieterin;“ „in allen anderen Fällen: an den Förderungswerber bzw die Förderungswerberin.“ „auch ohne Vorliegen einer Vereinbarung an vorgenannte Dritte ausbezahlt werden.“
* **§ 34 Abs 3 (`LSB40028975`, Auszug):** „Die (erweiterte) Wohnbeihilfe ist einzustellen:“ 1. „bei Tod des Antragstellers,“ 2. „bei Wegfall der gesetzlichen Voraussetzungen,“ 3. „bei Auflösung des Mietvertrages oder Abmeldung des Hauptwohnsitzes,“ 4. „bei Benützung der Wohnung im Widerspruch zu wohnbauförderungsrechtlichen Bestimmungen oder zu Bestimmungen des Förderungsvertrages.“
* **§ 34 Abs 4 (`LSB40028975`):** „Die Wohnbeihilfe für geförderte Mietwohnungen ist mit Ende der Förderdauer auf eine erweiterte Wohnbeihilfe umzustellen.“
* **§ 34 Abs 6 (`LSB40028975`, Auszug):** „diese entgegen den wohnbauförderungsrechtlichen Vorschriften empfangen worden ist,“ „diese auf Basis eines Haushaltseinkommens berechnet wurde, welches rückwirkend neu festgelegt wird, ausgenommen die rückwirkende Zuerkennung einer Pension oder eines Ruhegenusses.“
* **§ 34 Abs 7 und 8 (`LSB40028975`, Auszug):** „Von einer Klage auf Rückzahlung kann abgesehen werden, wenn auf Grund entsprechender Unterlagen“ … „absehbar ist, dass diese keinen Erfolg haben wird.“ „können als uneinbringlich abgeschrieben werden, wenn die Voraussetzungen gemäß Abs 7 vorliegen, diese nicht einbringlich oder nur mit einem unverhältnismäßig hohen Aufwand einbringlich sind.“
* **§ 39 Abs 4 (`LSB40028980`, Auszug):** „ab dem Tag der Förderungskündigung für den zurückzufordernden Betrag (§ 19 Abs 1) Zinsen in Höhe von 5 % jährlich zu bezahlen sind. Dies gilt nicht für Kündigungen gemäß Abs 5.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025; §§ 33, 34 und 39 sind seither unverändert. Nach § 50 Abs 1 Z 1 ersetzen die §§ 34 und 39 auch
für Altfälle die §§ 38 und 43 S.WFG 2015; für die Höhe (§ 33 Abs 2) gilt bei Gewährungszeiträumen, die vor 2025 begonnen haben,
das S.WFG 2015 (§ 50 Abs 1 Z 2), deshalb nimmt `erweiterteHoehe` den Beginn als `stichtag`.

## Rechtsprechung

Abgefragt (26. 12. 2026) mit den Suchworten ‚Wohnbeihilfe Einstellung Salzburg‘ und ‚Wohnbeihilfe Rückzahlung Haushaltseinkommen
Salzburg‘ (VwGH, LVwG, Justiz, Entscheidungstexte): Treffer (VwGH 2, LVwG 7) betreffen die Mindestsicherung und Sozialhilfe, keine
das S.WFG; sonst keine.

## Befunde

* **Die erweiterte Wohnbeihilfe rechnet mit dem Hauptmietzins** statt der drei Bestandteile des maßgeblichen Wohnungsaufwandes
  (`erweiterte_vom_hauptmietzins`).
* **Eine rückwirkend zuerkannte Pension löst allein keine Rückzahlung aus, eine zu Unrecht bezogene Beihilfe schon**
  (`pension_ist_ausgenommen`).

## Nicht modelliert

* Die Verordnungen (Höchstbetrag, Mindestbetrag, Änderungsschwelle, weitere Bedingungen, § 33 Abs 3) als Zahlen: Eingaben.
* § 34 Abs 5 und die Fristen der Abs 1 und 6 (`SbgWFG.Wohnbeihilfe`), die Aufrechnung nach § 1438 ABGB (Vorfrage der Rückzahlung).
* § 39 Abs 4 Satz 1 als Vertragsklausel: modelliert ist die Höhe für volle Jahre bei Verträgen ab 2025. Bei älteren Verträgen
  folgen die Zinsen aus dem Vertrag (§ 50 Abs 1 Z 1 wendet § 39 statt § 43 S.WFG 2015 an; § 50 Abs 4 nicht gelesen).

## Lesarten

* **Lesart: Für § 34 geht § 50 Abs 1 Z 1 der Z 2 vor** (auch für früher beantragte Beihilfen); `einstellungAm` gibt für
  Änderungen vor 2025 `none`.
* **Lesart zu Abs 6: Z 2 nimmt die rückwirkende Pension oder den Ruhegenuss aus, nicht die Z 1.**
* **Lesart zu Abs 8:** Ob ‚die Voraussetzungen gemäß Abs 7‘ zusätzlich zur Uneinbringlichkeit oder zum hohen Aufwand nötig sind oder
  für sich genügen, lässt die Aufzählung offen; das Modell gibt `offen`, wo die Lesarten auseinandergehen.
* **Lesart zu § 39 Abs 4: Zinsen ohne Zinseszins je volles Jahr**; eine Zählung von Tagen nennt der Text nicht.
-/

-- Modultabelle: §§ 33, 34, 39 SWFG 2025 | `erweiterte_vom_hauptmietzins`, `einstellung_je_grund`, `pension_ist_ausgenommen`

namespace AustrianLawLean.SbgWFG.Einstellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgWFG.Personen (gilt)
open AustrianLawLean.SbgWFG.Wohnbeihilfe (hoehe einstellungAb)

/-! ## Höhe der erweiterten Wohnbeihilfe (§ 33 Abs 2 und 3) -/

/-- § 33 Abs 2 mit § 32 Abs 1, 2 und 4: die erweiterte Wohnbeihilfe aus dem Hauptmietzins `hmz`. `voraussetzungen` ist
    `SbgWFG.Wohnbeihilfe.erweiterteVoraussetzungen`; sie müssen feststehen (`offen`: `none`, `nein`: nichts). `hoechstbetrag` und
    `mindestbetrag` aus der Verordnung (`none`: nicht festgesetzt). Vor 2025 oder bei einem Satz über 25 keine Aussage. -/
def erweiterteHoehe (stichtag : Datum) (voraussetzungen : Wertung) (hmz flaecheM2 foerderbarM2 zuschuesse einkommen satz : Nat)
    (hoechstbetrag mindestbetrag : Option Nat) : Option Nat :=
  if !gilt stichtag then none
  else match voraussetzungen with
    | .nein => some 0
    | .offen => none
    | .ja =>
        (hoehe stichtag ⟨hmz, 0, 0⟩ flaecheM2 foerderbarM2 zuschuesse einkommen satz mindestbetrag).map fun h =>
          match hoechstbetrag with
          | some m => min h m
          | none => h

/-! ## Empfänger der Auszahlung (§ 34 Abs 2) -/

/-- § 34 Abs 2: die beiden Beihilfearten. -/
inductive Art where
  /-- Wohnbeihilfe für geförderte Mietwohnungen. -/
  | wohnbeihilfe
  /-- Erweiterte Wohnbeihilfe. -/
  | erweiterte
  deriving DecidableEq, Repr

inductive Empfaenger where
  | verrechnungskontoVermieter
  | antragsteller
  deriving DecidableEq, Repr

/-- § 34 Abs 2 Z 1 bis 3: der Empfänger ohne besondere Vereinbarung. -/
def empfaenger (art : Art) (wgg foerderdauerAbgelaufen : Bool) : Empfaenger :=
  if art = .wohnbeihilfe then .verrechnungskontoVermieter
  else if wgg && foerderdauerAbgelaufen then .verrechnungskontoVermieter
  else .antragsteller

/-- § 34 Abs 2 letzte Sätze: Darf an Dritte ausgezahlt werden? Mit Vereinbarung ja, sonst bei nachgewiesenen Mietzinsrückständen
    (‚kann‘). -/
def anDritteZulaessig (vereinbarung mietzinsrueckstand : Bool) : Bool := vereinbarung || mietzinsrueckstand

/-- § 34 Abs 4: Mit Ende der Förderdauer wird die Wohnbeihilfe für geförderte Mietwohnungen zur erweiterten Wohnbeihilfe. -/
def artAm (foerderdauerEnde stichtag : Datum) : Art :=
  if Datum.lt foerderdauerEnde stichtag then .erweiterte else .wohnbeihilfe

/-! ## Einstellung (§ 34 Abs 3) -/

structure Lage where
  antragstellerGestorben : Bool
  /-- Z 2: die gesetzlichen Voraussetzungen bestehen noch. -/
  voraussetzungenBestehen : Wertung
  mietvertragAufrecht : Bool
  hauptwohnsitzGemeldet : Bool
  /-- Z 4: Benützung im Widerspruch zu wohnbauförderungsrechtlichen oder vertraglichen Bestimmungen. -/
  widrigeBenuetzung : Wertung
  deriving Repr

/-- § 34 Abs 3 Z 1 bis 4: Ist die Beihilfe einzustellen? Feststehende Gründe gehen offenen Wertungen vor. -/
def einzustellen (l : Lage) : Wertung :=
  Wertung.oder (.ofBool (l.antragstellerGestorben || !l.mietvertragAufrecht || !l.hauptwohnsitzGemeldet))
    (Wertung.oder (Wertung.nicht l.voraussetzungenBestehen) l.widrigeBenuetzung)

/-- § 34 Abs 3 letzter Satz: Die Einstellung wirkt mit Beginn des auf die Änderung folgenden Monats; steht die Einstellung nicht
    fest oder liegt die Änderung vor 2025, `none`. -/
def einstellungAm (aenderung : Datum) (l : Lage) : Option Datum :=
  if Personen.gilt aenderung && einzustellen l = .ja then some (einstellungAb aenderung) else none

/-! ## Rückzahlung und Absehen (§ 34 Abs 6 bis 8) -/

/-- § 34 Abs 6 Z 1 und 2: Ist zurückzuzahlen? `neuFestgelegt`: das Haushaltseinkommen wurde rückwirkend neu festgelegt;
    `durchPension`: wegen rückwirkender Zuerkennung einer Pension oder eines Ruhegenusses. -/
def zurueckzuzahlen (entgegenVorschriften : Wertung) (neuFestgelegt durchPension : Bool) : Wertung :=
  Wertung.oder entgegenVorschriften (.ofBool (neuFestgelegt && !durchPension))

/-- § 34 Abs 7: Darf von der Klage abgesehen werden (‚kann‘)? Wenn absehbar ist, dass sie keinen Erfolg haben wird, jedenfalls
    bei einem der Exekution entzogenen Einkommen oder sonstigen Gründen, die die Einbringung unwahrscheinlich erscheinen lassen. -/
def absehenZulaessig (absehbarOhneErfolg : Wertung) (einkommenUnpfaendbar : Bool) (sonstigeGruende : Wertung) : Wertung :=
  Wertung.oder absehbarOhneErfolg (Wertung.oder (.ofBool einkommenUnpfaendbar) sonstigeGruende)

/-- § 34 Abs 8: Darf abgeschrieben werden? Beide Lesarten (Abs 7 zusätzlich oder für sich genügend); wo sie auseinandergehen,
    `offen`. -/
def abschreibungZulaessig (absatz7 nichtEinbringlich unverhaeltnismaessig : Wertung) : Wertung :=
  let und7 := Wertung.und absatz7 (Wertung.oder nichtEinbringlich unverhaeltnismaessig)
  let oder7 := Wertung.oder absatz7 (Wertung.oder nichtEinbringlich unverhaeltnismaessig)
  if und7 = oder7 then und7 else .offen

/-! ## Zinsen nach Kündigung (§ 39 Abs 4) -/

/-- Ergebnis der Zinsrechnung nach § 39 Abs 4. -/
inductive Zinsen where
  /-- Fristlose Kündigung nach Abs 5: Die Zinsregel gilt nicht (das heißt nicht „keine Zinsen“). -/
  | keineRegel
  /-- Weniger als ein volles Jahr: Zinsen laufen ab dem Tag der Kündigung, die Zählung der Tage regelt das Gesetz nicht. -/
  | unterEinemJahr
  | cent (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 39 Abs 4: 5 % jährlich auf den zurückzufordernden Betrag, für `jahre` volle Jahre ab dem Tag der Kündigung. Der Satz
    schreibt den Inhalt des Förderungsvertrags vor, deshalb ist der Tag des Vertragsabschlusses Eingabe; `none` bei Verträgen
    vor 2025. -/
def kuendigungszinsen (vertragAm : Datum) (betrag jahre : Nat) (fristlosNachAbs5 : Bool) : Option Zinsen :=
  if !gilt vertragAm then none
  else some <|
    if fristlosNachAbs5 then .keineRegel
    else if jahre = 0 then .unterEinemJahr
    else .cent (betrag * 5 * jahre / 100)

/-! ## Sätze -/

/-- § 33 Abs 2: Hauptmietzins 600 €, 65 von 80 m² förderbar, 1.500 € Einkommen, Satz 20 %: 187,50 €; mit Höchstbetrag 100 € sind es
    100 €. -/
theorem erweiterte_vom_hauptmietzins :
    erweiterteHoehe ⟨2026, 3, 1⟩ .ja 60000 80 65 0 150000 20 none none = some 18750 ∧
    erweiterteHoehe ⟨2026, 3, 1⟩ .ja 60000 80 65 0 150000 20 (some 10000) none = some 10000 ∧
    erweiterteHoehe ⟨2026, 3, 1⟩ .ja 60000 80 65 0 150000 20 none (some 20000) = some 0 ∧
    erweiterteHoehe ⟨2026, 3, 1⟩ .nein 60000 80 65 0 150000 20 none none = some 0 ∧
    erweiterteHoehe ⟨2026, 3, 1⟩ .offen 60000 80 65 0 150000 20 none none = none ∧
    erweiterteHoehe ⟨2024, 12, 31⟩ .ja 60000 80 65 0 150000 20 none none = none ∧
    erweiterteHoehe ⟨2026, 3, 1⟩ .ja 60000 80 65 0 150000 26 none none = none := by decide

/-- § 34 Abs 2: die drei Fälle des Empfängers. -/
theorem empfaenger_drei_faelle :
    empfaenger .wohnbeihilfe false false = .verrechnungskontoVermieter ∧
    empfaenger .erweiterte true true = .verrechnungskontoVermieter ∧
    empfaenger .erweiterte true false = .antragsteller ∧ empfaenger .erweiterte false true = .antragsteller ∧
    anDritteZulaessig false true = true ∧ anDritteZulaessig true false = true ∧ anDritteZulaessig false false = false := by decide

/-- § 34 Abs 4: am letzten Tag der Förderdauer noch Wohnbeihilfe, am Tag danach die erweiterte. -/
theorem umstellung_grenze :
    artAm ⟨2030, 6, 30⟩ ⟨2030, 6, 30⟩ = .wohnbeihilfe ∧ artAm ⟨2030, 6, 30⟩ ⟨2030, 7, 1⟩ = .erweiterte := by decide

/-- Alles aufrecht. -/
def beispielLage : Lage := ⟨false, .ja, true, true, .nein⟩

/-- § 34 Abs 3 Z 1 bis 4: Jeder Grund führt zur Einstellung; ohne Grund nicht, bei offener Voraussetzung offen. -/
theorem einstellung_je_grund :
    einzustellen beispielLage = .nein ∧ einzustellen { beispielLage with antragstellerGestorben := true } = .ja ∧
    einzustellen { beispielLage with voraussetzungenBestehen := .nein } = .ja ∧
    einzustellen { beispielLage with mietvertragAufrecht := false } = .ja ∧
    einzustellen { beispielLage with hauptwohnsitzGemeldet := false } = .ja ∧
    einzustellen { beispielLage with widrigeBenuetzung := .ja } = .ja ∧
    einzustellen { beispielLage with voraussetzungenBestehen := .offen } = .offen ∧
    einzustellen { beispielLage with voraussetzungenBestehen := .offen, mietvertragAufrecht := false } = .ja := by decide

/-- § 34 Abs 3: Auszug am 1. und am 31. März wirkt beide ab dem 1. April. -/
theorem einstellung_wirkt_folgemonat :
    einstellungAm ⟨2026, 3, 1⟩ { beispielLage with mietvertragAufrecht := false } = some ⟨2026, 4, 1⟩ ∧
    einstellungAm ⟨2026, 3, 31⟩ { beispielLage with mietvertragAufrecht := false } = some ⟨2026, 4, 1⟩ ∧
    einstellungAm ⟨2026, 3, 31⟩ beispielLage = none ∧
    einstellungAm ⟨2024, 3, 10⟩ { beispielLage with mietvertragAufrecht := false } = none := by decide

/-- § 34 Abs 6 Z 2: Nur die rückwirkende Pension ist ausgenommen; Z 1 bleibt. -/
theorem pension_ist_ausgenommen :
    zurueckzuzahlen .nein true true = .nein ∧ zurueckzuzahlen .nein true false = .ja ∧
    zurueckzuzahlen .ja true true = .ja ∧ zurueckzuzahlen .nein false false = .nein ∧
    zurueckzuzahlen .offen false false = .offen := by decide

/-- § 34 Abs 7 und 8: Das unpfändbare Einkommen genügt zum Absehen; bei der Abschreibung bleiben die Lesarten offen, wo sie
    auseinandergehen. -/
theorem absehen_und_abschreiben :
    absehenZulaessig .nein true .nein = .ja ∧ absehenZulaessig .nein false .nein = .nein ∧
    absehenZulaessig .nein false .offen = .offen ∧
    abschreibungZulaessig .ja .ja .nein = .ja ∧ abschreibungZulaessig .nein .nein .nein = .nein ∧
    abschreibungZulaessig .ja .nein .nein = .offen ∧ abschreibungZulaessig .nein .ja .nein = .offen := by decide

/-- § 39 Abs 4: Auf 10.000 € sind es je volles Jahr 500 €; bei Zwangsversteigerung keine Regel. -/
theorem zinsen_fuenf_prozent :
    kuendigungszinsen ⟨2025, 1, 1⟩ 1000000 1 false = some (.cent 50000) ∧
    kuendigungszinsen ⟨2026, 3, 1⟩ 1000000 3 false = some (.cent 150000) ∧
    kuendigungszinsen ⟨2025, 1, 1⟩ 1000000 0 false = some .unterEinemJahr ∧
    kuendigungszinsen ⟨2025, 1, 1⟩ 1000000 1 true = some .keineRegel ∧
    kuendigungszinsen ⟨2024, 12, 31⟩ 1000000 1 false = none := by decide

end AustrianLawLean.SbgWFG.Einstellung
