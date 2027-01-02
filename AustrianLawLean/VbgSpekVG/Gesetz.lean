import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Spekulationsverbotsgesetz (§§ 3 bis 14, Vorarlberg, Gesetzesnummer 20000360)

Fassung: RIS, Landesrecht Vorarlberg, geltende Fassung am 31. Dezember 2026, Spekulationsverbotsgesetz (Gesetzesnummer `20000360`), Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Fassung: § 4 (`LVB40004955`), § 5 (`LVB40004956`), § 6 (`LVB40004957`), § 8 (`LVB40004959`), § 13 (`LVB40004964`), § 14 (`LVB40004965`). Seit dem Inkrafttreten (Monatsersten nach Kundmachung, 2014) unverändert: alle Paragraphen haben die Fassung vom 11. Juni 2014 (RIS). 
Zitate (Wortlaut, gekürzt):
* **§ 4 Abs 2 Satz 2 Vorarlberg:** „Sie dürfen nicht zum Zwecke der Veranlagung (§ 2 Abs. 1 lit. c) aufgenommen werden.“ Kein Ausnahmesatz.
* **§ 6 Abs 1 Vorarlberg:** „Folgende Veranlagungen sind zulässig: a) Spareinlagen, Sichteinlagen und Termineinlagen in Euro; b) Anleihen und Pfandbriefe, jeweils in Euro und von Emittenten mit mindestens einem guten Rating …“
* **§ 8 Abs 2 Vorarlberg:** „Rechtsträger – mit Ausnahme des Landes – sind von der Verpflichtung nach Abs. 1 ausgenommen, wenn …“
* **§ 13 Abs 1 Vorarlberg:** „… bis zum 31. Mai 2015 eine geeignete Strategie … übermittelt und … bis zum Ablauf des 31. Dezember 2017 …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. 12. 2026 im RIS (Judikatur, Rechtssätze und Entscheidungstexte; Justiz, Vwgh, Lvwg, Vfgh): keine Treffer für ‚Spekulationsverbot‘ und ‚Finanzgebarung‘. Die Nachtabfrage zum Gesetzestitel ergab ebenfalls keinen Rechtssatz. Eine Rechtsprechung zu den Landesnormen ist damit nicht bekannt; Befunde zu den Lesarten sind Modelle, keine Auslegung durch ein Gericht.

## Geltungsbeginn

Das Gesetz gilt seit dem Monatsersten nach der Kundmachung (§ 14 Abs 1, 2014). Die Übergangsbestimmung des § 13 ist mit dem 31. Dezember 2017
verstrichen. Die Fassung unterscheidet sich seit 2014 nicht; ein Stichtag ist deshalb nur für die Übergangsfristen nötig.

## Befunde

* **§ 4 Abs 1 und 3 (Fremdfinanzierung in Euro):** Ein Darlehen, ein Kredit, eine Anleihe oder ein Leasinggeschäft, das nicht auf Euro lautet, steht entgegen (`waehrungSteht`).
* **§ 4 Abs 2 zweiter Satz (kein Veranlagungszweck):** Eine Aufnahme zum Zweck der Veranlagung steht entgegen, ohne Ausnahme für Zwischenveranlagungen (`darlehenZweckSteht`). Anders als in Kärnten gibt es hier keine Ausnahme für eine Zwischenveranlagung.
* **§ 5 (Derivate):** Wie in Kärnten ohne Anzeigepflicht: Absicherung, Verbundenheit, Nominale je Zeitpunkt und Laufzeitende (`derivatSteht`).
* **§ 6 Abs 1 (Veranlagungen):** Euro bei allen Formen; gemischter Euro-Fonds nur mit mindestens 70 % Anleihen, die selbst lit b erfüllen, und dem Rest in Aktien (`veranlagungSteht`).
* **§ 8 Abs 1 und 2 (Vier-Augen):** Das Land ist nie ausgenommen; andere Rechtsträger nur, wenn sie zu wenig Personen haben, die Anstellung unverhältnismäßig wäre und alle ihre Geschäfte in lit a oder b fallen oder durch Gutachten gedeckt sind (`vierAugenAusnahme`, `vierAugenSteht`).
* **§ 13 (Übergang):** Nach dem 31. Dezember 2017 gilt eine Ausnahme für Rollierungen nur mit einem späteren, begründeten Endtermin mit Zustimmung (`uebergangRollierung`).

## Annahmen

* Die Funktionen zu Veranlagungen und zum Veranlagungszweck gelten nur für Veranlagungen im Sinn des Gesetzes: Strategische Unternehmensbeteiligungen aus wirtschafts-, struktur- oder realwirtschaftlichen Gründen sind keine (§ 2 Abs 1 lit c Z 3 und 6).
* Die Tatsachen (Währung, Nominale, Rating-Stufe, Anteile, Gutachten, Prüferzahl, Zweck) sind Eingaben. Wertungen (gutes Rating, Bonität, Verhältnismäßigkeit, Gewähr, Zustimmung, Verordnung) sind `Wertung`, Voreinstellung nur `offen`.
* Lesart zu § 6 Abs 1: Die Liste ist nicht ausdrücklich ausschließlich. Das Modell liest Abs 2 („weitere Veranlagungsformen … für zulässig erklären“) so, dass eine Form außerhalb der Liste eine Verordnung braucht (`andere` hängt allein an `verordnung`).
* Lesart zu § 5 Abs 3: Nur das Ende der Laufzeit wird verglichen (wie in Kärnten).
* Die Funktionen ohne Datum gelten für Geschäfte ab Inkrafttreten.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 6 Abs 1: „Folgende Veranlagungen sind zulässig“ ist anders gefasst als die ausschließliche Liste in Kärnten („ausschließlich“). Ob die Liste abschließt, sagt der Wortlaut nicht ausdrücklich (siehe Annahmen).
* § 8 Abs 2 lit c: „sonstige Finanzgeschäfte“ schließt Derivate ein, weil lit a nur Fremdfinanzierungen ohne Derivate nennt (Lesart des Modells).

## Nicht modelliert

* § 1 (Gegenstand: Land, Gemeinden, sonstige Rechtsträger nach ESVG, Zuständigkeit des Landesgesetzgebers) und § 12 (ausgegliederte Rechtsträger, „sinngemäß einhalten“): Pflichten im Rahmen rechtlicher Möglichkeiten, Wertung ohne Rechtsfolge im Modell.
* § 2 (Begriffe; Veranlagungen nach lit c Z 1 bis 6, Verordnung nach Abs 2): Die Form der Veranlagung ist Eingabe; die Begriffe selbst sind nicht gerechnet.
* § 3 (Spekulationsverbot, Grundsatz: Minimierung der Risiken vor Ertrag): Grundsatz ohne Rechenregel.
* § 7 (Qualifikation: Kenntnisse und Erfahrung, abhängig von der Verantwortung): Wertung, kein Katalog.
* § 8 Abs 3 (Anforderungen an das Gutachten: befugte Einrichtung, keine gesellschaftsrechtliche Verbindung): Das Gutachten selbst ist Eingabe; die Anforderungen gehen in die Wertung `gutachten` ein.
* § 8 Abs 3 zweiter Satz (Gemeindeverband als Gutachter): Befugnis.
* § 9 (Strategische Planung), § 10 (Verordnungsermächtigung), § 11 (eigener Wirkungsbereich, Bürgermeister), § 14 Abs 2 und 3 (erste Jahresplanung für 2015, Verordnungen ab Kundmachung): Pflichten ohne Fristen des Modells.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6, 8, 13 Vorarlberger Spekulationsverbotsgesetz (20000360) | `waehrungSteht`, `derivatSteht`, `veranlagungSteht`, `vierAugenAusnahme`, `uebergangRollierung`

namespace AustrianLawLean.VbgSpekVG.Gesetz

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 14 Abs 1: Monatserster nach der Kundmachung. Das RIS führt die Paragraphen ab 11. Juni 2014; das Modell nimmt den 1. Juli 2014 und antwortet davor `offen`. -/
def inkraft : Datum := { jahr := 2014, monat := 7, tag := 1 }

/-! ## § 4: Fremdfinanzierung -/

/-- § 4 Abs 1 und Abs 3 Vorarlberg: Darlehen, Kredite, Anleihen und Leasinggeschäfte nur in Euro. Das `ja` sagt nur, dass diese Vorschrift nicht entgegensteht.
@key 20000360/p4/abs1
@key 20000360/p4/abs3 -/
def waehrungSteht (euro : Bool) : Wertung := ofBool euro

/-- § 4 Abs 2 zweiter Satz Vorarlberg: Keine Aufnahme zum Zweck der Veranlagung, ohne Ausnahme.
@key 20000360/p4/abs2 -/
def darlehenZweckSteht (zumZweckVeranlagung : Bool) : Wertung := ofBool (!zumZweckVeranlagung)

theorem vbgspekvg_darlehen_zweck_nein : darlehenZweckSteht true = nein := rfl

/-- § 4 Abs 2 erster Satz Vorarlberg („unbeschadet des § 5“): keine derivative Komponente im Darlehen, außer nach § 5 (Lesart wie in Kärnten). -/
def darlehenDerivatSteht (derivativ : Bool) (nachPara5 : Wertung) : Wertung :=
  if derivativ then nachPara5 else ja

theorem vbgspekvg_darlehen_derivat_beispiel :
    darlehenDerivatSteht true nein = nein ∧ darlehenDerivatSteht true ja = ja ∧ darlehenDerivatSteht false nein = ja := by
  decide

/-! ## § 5: Derivative Finanzgeschäfte -/

/-- Tatsachen eines derivativen Finanzgeschäfts (§ 5 Abs 1 bis 3 Vorarlberg). Jedes Feld ist Pflicht. -/
structure Derivat where
  /-- Absicherungsgeschäft im Rahmen der Fremdfinanzierung (Abs 1). -/
  imRahmenFremdfinanzierung : Bool
  /-- Begrenzung von Zinsänderungs- oder anderen Marktrisiken eines Grundgeschäfts (Abs 1; Wertung). -/
  begrenztRisiko : Wertung
  /-- Verbunden mit dem Grundgeschäft (Abs 2 Satz 1). -/
  mitGrundgeschaeftVerbunden : Bool
  /-- Paare (Derivat, Grundgeschäft) in Cent je Zeitpunkt der Laufzeit (Abs 2 Satz 2). -/
  nominale : List (Nat × Nat)
  /-- Ende der Laufzeit des Derivats (Abs 3). -/
  derivatEnde : Datum
  /-- Ende der Laufzeit des Grundgeschäfts (Abs 3). -/
  grundgeschaeftEnde : Datum

/-- § 5 Abs 2 Satz 2 Vorarlberg: zu keinem Zeitpunkt ein höherer Nominalbetrag. -/
def nominalNichtHoeher (paare : List (Nat × Nat)) : Bool :=
  paare.all (fun p => decide (p.1 ≤ p.2))

/-- § 5 Abs 2 Satz 2 als Ergebnis: Eine leere Liste von Zeitpunkten belegt nichts (`offen`). -/
def nominalSteht (paare : List (Nat × Nat)) : Wertung :=
  if paare.isEmpty then offen else ofBool (nominalNichtHoeher paare)

/-- § 5 Abs 1 bis 3 Vorarlberg: steht nicht entgegen, wenn alle Voraussetzungen erfüllt sind. Lesart: Nur das Laufzeitende wird verglichen.
@key 20000360/p5/abs1
@key 20000360/p5/abs2
@key 20000360/p5/abs3 -/
def derivatSteht (d : Derivat) : Wertung :=
  und (ofBool d.imRahmenFremdfinanzierung)
    (und d.begrenztRisiko
      (und (ofBool d.mitGrundgeschaeftVerbunden)
        (und (nominalSteht d.nominale)
          (ofBool (Datum.le d.derivatEnde d.grundgeschaeftEnde)))))

/-- **Befund (§ 5 Abs 1):** Ohne Absicherung im Rahmen der Fremdfinanzierung steht das Derivat entgegen. -/
theorem vbgspekvg_derivat_ohne_fremdfinanzierung_steht_entgegen (d : Derivat) (h : d.imRahmenFremdfinanzierung = false) :
    derivatSteht d = nein := by
  unfold derivatSteht
  rw [h]
  rfl

/-- Nicht-Leerheit: Ein Zinsswap, gleiche Nominale zu jedem Zeitpunkt, gleiches Ende am 30. Juni 2030, steht nicht entgegen. Mit Nominale 101 gegen 100 steht er entgegen. -/
def beispielSwap : Derivat :=
  { imRahmenFremdfinanzierung := true, begrenztRisiko := ja, mitGrundgeschaeftVerbunden := true,
    nominale := [(100, 100), (80, 100)], derivatEnde := { jahr := 2030, monat := 6, tag := 30 },
    grundgeschaeftEnde := { jahr := 2030, monat := 6, tag := 30 } }

theorem vbgspekvg_beispiel_swap_steht_nicht_entgegen : derivatSteht beispielSwap = ja := by decide

theorem vbgspekvg_beispiel_swap_ueber_nominal :
    derivatSteht { beispielSwap with nominale := [(100, 100), (101, 100)] } = nein := by decide

theorem vbgspekvg_beispiel_swap_ohne_zeitpunkte : derivatSteht { beispielSwap with nominale := [] } = offen := by decide

/-! ## § 6: Veranlagungen -/

/-- Die Formen des § 6 Abs 1 Vorarlberg (lit a bis c) und die übrigen Formen. -/
inductive Veranlagung where
  /-- Spar-, Sicht- und Termineinlagen in Euro (lit a). -/
  | einlagen
  /-- Anleihen und Pfandbriefe in Euro von Emittenten mit mindestens gutem Rating (lit b). -/
  | anleihePfandbrief
  /-- Euro-Geldmarkt- und Euro-Rentenfonds ohne Währungsrisiko (lit c, erster Teil). -/
  | euroFonds
  /-- Gemischter Euro-Fonds mit mindestens 70 % Anleihenanteil und Rest in Aktien (lit c, zweiter Teil). -/
  | gemischterFonds
  /-- Jede andere Form: nur mit einer Verordnung nach Abs 2. -/
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen zu einer Veranlagung (alle Felder Pflicht). -/
structure VeranlagungsFakten where
  /-- Lautet auf Euro. -/
  euro : Bool
  /-- Gutes Rating des Emittenten (Wertung: Bonität entsprechend). -/
  gutesRating : Wertung
  /-- Ohne Währungsrisiko. -/
  ohneWaehrungsrisiko : Bool
  /-- Anteil der Anleihen, die lit b erfüllen (in Euro, gutes Rating), am Fonds in Prozent (§ 6 Abs 1 lit c: „Anleihenanteil gemäß lit. b“). -/
  anleihenLitBProzent : Nat
  /-- Aktienanteil des Fonds in Prozent (ganze Zahl). -/
  aktienProzent : Nat

/-- Ein Fonds, der lit c nicht erfüllt, ist nur als weitere Form nach Abs 2 (`andere`) mit Verordnung zulässig. § 6 Abs 1 lit a bis c Vorarlberg: Die Form steht nicht entgegen, wenn sie zur Liste gehört und ihre Voraussetzungen erfüllt sind.
Eine andere Form hängt an `verordnung` (Abs 2). Lesart: Die Liste ist nicht ausdrücklich ausschließlich (siehe Annahmen des Moduls).
@key 20000360/p6/abs1
@key 20000360/p6/abs2 -/
def veranlagungSteht (v : Veranlagung) (f : VeranlagungsFakten) (verordnung : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag inkraft then offen else
  match v with
  | .einlagen => ofBool f.euro
  | .anleihePfandbrief => und (ofBool f.euro) f.gutesRating
  | .euroFonds => und (ofBool f.euro) (ofBool f.ohneWaehrungsrisiko)
  | .gemischterFonds =>
      und (ofBool f.euro)
        (und (ofBool f.ohneWaehrungsrisiko)
          (ofBool (decide (70 ≤ f.anleihenLitBProzent) && decide (f.anleihenLitBProzent + f.aktienProzent = 100))))
  | .andere => verordnung

/-- Nicht-Leerheit: Ein gemischter Euro-Fonds mit 70 % Anleihen und 30 % Aktien steht nicht entgegen; mit 69 % Anleihen und 31 % Aktien steht er entgegen. -/
theorem gemischt_grenze_70 :
    veranlagungSteht .gemischterFonds { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, anleihenLitBProzent := 70, aktienProzent := 30 } offen ⟨2026, 1, 1⟩ = ja ∧
    veranlagungSteht .gemischterFonds { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, anleihenLitBProzent := 69, aktienProzent := 31 } offen ⟨2026, 1, 1⟩ = nein ∧
    veranlagungSteht .einlagen { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, anleihenLitBProzent := 0, aktienProzent := 0 } nein ⟨2014, 6, 30⟩ = offen := by decide

/-- **Befund (§ 6 Abs 1 lit a, Eingangssatz „in Euro“):** Eine Einlage, die nicht auf Euro lautet, steht entgegen. -/
theorem vbgspekvg_einlage_fremdwaehrung_nein (f : VeranlagungsFakten) (verordnung : Wertung) (s : Datum) (h : f.euro = false)
    (hs : Datum.lt s inkraft = false) : veranlagungSteht .einlagen f verordnung s = nein := by
  simp [veranlagungSteht, h, hs, ofBool]

/-- Nicht-Leerheit: Ein gutes Rating ist eine Wertung; ohne Entscheidung bleibt die Anleihe offen. -/
theorem anleihe_rating_offen :
    veranlagungSteht .anleihePfandbrief { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, anleihenLitBProzent := 0, aktienProzent := 0 } nein ⟨2026, 1, 1⟩ = offen := by decide

/-! ## § 8: Vier-Augen-Prinzip und Ausnahmen -/

/-- Die Geschäftsarten des § 8 Abs 2 lit a bis c: Fremdfinanzierung ohne Derivat (lit a), Veranlagungen nach § 6 Abs 1 lit a und b (lit b),
alle übrigen Finanzgeschäfte, einschließlich Derivate, nur mit Gutachten (lit c). -/
inductive Geschaeftsart where
  /-- Fremdfinanzierung, ausgenommen derivative Finanzgeschäfte (lit a). -/
  | fremdfinanzierungOhneDerivat
  /-- Veranlagung nach § 6 Abs 1 lit a und b (lit b). -/
  | veranlagungLitAB
  /-- Alle übrigen Finanzgeschäfte (lit c). -/
  | sonstig
  deriving DecidableEq, Repr

/-- Ein Finanzgeschäft des Rechtsträgers mit dem Gutachten zu ihm (nur bei lit c von Bedeutung). -/
structure Posten where
  art : Geschaeftsart
  /-- Schriftliches Gutachten nach Abs 2 lit c und Abs 3, dass das Geschäft den §§ 3 bis 6 entspricht (Wertung). -/
  gutachten : Wertung

/-- Fällt das Geschäft unter § 8 Abs 2 lit a, b oder c? -/
def postenOk (p : Posten) : Wertung :=
  match p.art with
  | .fremdfinanzierungOhneDerivat => ja
  | .veranlagungLitAB => ja
  | .sonstig => p.gutachten

/-- Tatsachen und Wertungen für die Ausnahme vom Vier-Augen-Prinzip (alle Felder Pflicht). -/
structure AusnahmeFakten where
  /-- Ist der Rechtsträger das Land? Dann gibt es keine Ausnahme. -/
  istLand : Bool
  /-- Nicht genügend Personen nach § 7 (Wertung). -/
  zuWenigPersonen : Wertung
  /-- Anstellung weiterer Personen unverhältnismäßig (Wertung). -/
  unverhaeltnismaessig : Wertung
  /-- Alle Finanzgeschäfte, die der Rechtsträger abschließt. -/
  geschaefte : List Posten

/-- § 8 Abs 2 lit a bis c: „und sie nur folgende Finanzgeschäfte abschließen“: Jedes Geschäft muss darunter fallen. Ohne genannte Geschäfte `offen`. -/
def alleOk : List Posten → Wertung
  | [] => offen
  | [p] => postenOk p
  | p :: q :: rest => und (postenOk p) (alleOk (q :: rest))

/-- § 8 Abs 2 Vorarlberg: Die Ausnahme gilt nicht für das Land (`nein`). Sonst gilt sie nur, wenn alle drei Voraussetzungen zutreffen.
@key 20000360/p8/abs2
@nicht-modelliert 20000360/p8/abs3: Anforderungen an das Gutachten (befugte Einrichtung, keine gesellschaftsrechtliche Verbindung); in der Wertung `gutachten` enthalten.
-/
def vierAugenAusnahme (f : AusnahmeFakten) : Wertung :=
  if f.istLand then nein
  else und f.zuWenigPersonen (und f.unverhaeltnismaessig (alleOk f.geschaefte))

/-- § 8 Abs 1 Vorarlberg: Zwei Personen prüfen unabhängig, die Empfehlung ist begründet und dokumentiert; sonst hilft nur die Ausnahme nach Abs 2.
@key 20000360/p8/abs1 -/
def vierAugenSteht (zweiUnabhaengig begruendetUndDokumentiert : Bool) (ausnahme : Wertung) : Wertung :=
  oder (ofBool (zweiUnabhaengig && begruendetUndDokumentiert)) ausnahme

/-- Ein kleiner Rechtsträger ohne genügend Personen mit einer Einlage. -/
def beispielAusnahme : AusnahmeFakten :=
  { istLand := false, zuWenigPersonen := ja, unverhaeltnismaessig := ja, geschaefte := [⟨.veranlagungLitAB, nein⟩] }

/-- **Befund (§ 8 Abs 2, „nur folgende Finanzgeschäfte“):** Ein weiteres Geschäft ohne Gutachten beseitigt die Ausnahme auch für die Einlage. -/
theorem vbgspekvg_vier_augen_ausnahme_beispiele :
    vierAugenAusnahme beispielAusnahme = ja ∧
    vierAugenAusnahme { beispielAusnahme with geschaefte := [⟨.veranlagungLitAB, nein⟩, ⟨.sonstig, nein⟩] } = nein ∧
    vierAugenAusnahme { beispielAusnahme with geschaefte := [⟨.veranlagungLitAB, nein⟩, ⟨.sonstig, ja⟩] } = ja ∧
    vierAugenAusnahme { beispielAusnahme with istLand := true } = nein ∧
    vierAugenAusnahme { beispielAusnahme with geschaefte := [⟨.sonstig, offen⟩] } = offen ∧
    vierAugenAusnahme { beispielAusnahme with geschaefte := [] } = offen ∧
    vierAugenSteht true true nein = ja ∧ vierAugenSteht false true nein = nein := by decide

/-! ## § 13: Übergangsbestimmungen -/

/-- Ende der Anpassungsfrist nach § 13 Abs 1 lit c Vorarlberg. -/
def anpassungsEnde : Datum := { jahr := 2017, monat := 12, tag := 31 }

/-- Ein späterer Endtermin der Abbaustrategie. -/
structure SpaeterEndtermin where
  datum : Datum
  /-- Zustimmung: Landes-Rechnungshof oder Landesregierung. -/
  zustimmung : Wertung
  /-- Entspricht nach Art oder Volumen der Geschäfte der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit, das Risiko ist vertretbar. -/
  begruendet : Wertung

/-- § 13 Abs 1 und 3: Anschlussfinanzierung oder Absicherung entgegen dem Gesetz nur zu einem Geschäft aus der Zeit vor Inkrafttreten und mit rechtzeitig
(bis 31. Mai 2015, ein Sonntag) übermittelter Strategie (`strategie`; ob eine am Montag, 1. Juni 2015 eingelangte Strategie genügt, lässt der
Text offen, dann Eingabe `offen`). Bis 31. Dezember 2017 genügt das mit der Anpassung, danach nur ein späterer Endtermin.
`anschlussZuAltgeschaeft`: Es ist eine Anschlussfinanzierung oder risikoreduzierende Absicherung im direkten Zusammenhang mit einem vor
Inkrafttreten abgeschlossenen Geschäft. `anpassung`: Die widersprechenden Geschäfte werden nach der Strategie bis zum Endtermin angepasst.
@key 20000360/p13@LVB40004964/abs1
@key 20000360/p13@LVB40004964/abs3
@nicht-modelliert 20000360/p13@LVB40004964/abs2: Empfänger der Strategie (Landes-Rechnungshof oder Landesregierung); die Übermittlung ist in `strategie` enthalten. -/
def uebergangRollierung (anschlussZuAltgeschaeft strategie anpassung : Wertung) (heute : Datum) (spaeter : Option SpaeterEndtermin) :
    Wertung :=
  und anschlussZuAltgeschaeft (und strategie (und anpassung
    (if Datum.le heute anpassungsEnde then ja
     else match spaeter with
       | none => nein
       | some e => und e.zustimmung (und e.begruendet (ofBool (Datum.le heute e.datum))))))

theorem vbgspekvg_rollierung_grenzen :
    uebergangRollierung ja ja ja ⟨2017, 12, 31⟩ none = ja ∧
    uebergangRollierung ja ja ja ⟨2018, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja ja ⟨2019, 12, 31⟩ (some ⟨⟨2019, 12, 31⟩, ja, ja⟩) = ja ∧
    uebergangRollierung ja ja ja ⟨2020, 1, 1⟩ (some ⟨⟨2019, 12, 31⟩, ja, ja⟩) = nein ∧
    uebergangRollierung ja ja ja ⟨2018, 1, 1⟩ (some ⟨⟨2019, 12, 31⟩, ja, offen⟩) = offen ∧
    uebergangRollierung ja ja ja ⟨2018, 1, 1⟩ (some ⟨⟨2019, 12, 31⟩, nein, ja⟩) = nein ∧
    uebergangRollierung nein ja ja ⟨2017, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja nein ⟨2017, 1, 1⟩ none = nein := by decide

end AustrianLawLean.VbgSpekVG.Gesetz
