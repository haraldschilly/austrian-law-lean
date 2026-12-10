import AustrianLawLean.PKG.Gemeinschaft

/-!
# Pensionskasse: Mindestertrag, Sicherheits-VRG und Schwankungsrückstellung (§§ 2, 12a, 24 PKG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares
Bundesgesetz) § 2 (`NOR40080973`, ab 3. August 2006), § 12a (`NOR40243409`, ab 9. April 2022) und § 24 (`NOR40139488`, ab 1. Jänner 2013). Alle drei
lauten in den Fassungen vom 2. Jänner 2027 und vom 2. Jänner 2028 gleich (mit `--datum` geprüft; die Fassung von § 12 ab 2028 siehe `PKG.Gemeinschaft`).
Der Prozentsatz von 0,75 Prozentpunkten und die Hälfte der Sekundärmarktrendite stehen im Gesetz selbst; Zahlen der Rendite selbst sind Parameter.

Zitate:
* **§ 2 Abs 1 Satz 2 bis 4 PKG:** „Die Pensionskasse hat für jede Veranlagungs- und Risikogemeinschaft einen Mindestertrag gemäß Abs. 2 bis 4 zu garantieren (Pensionskassenzusage mit Mindestertragsgarantie). Im Pensionskassenvertrag kann die Garantie des Mindestertrages durch die Pensionskasse ausgeschlossen werden (Pensionskassenzusage ohne Mindestertragsgarantie). Der Ausschluss des Mindestertrages muss im Kollektivvertrag, in der Betriebsvereinbarung oder in der Vereinbarung gemäß Vertragsmuster nach dem Betriebspensionsgesetz sowie in der Erklärung gemäß § 3 Abs. 2 PKVG oder einer gleichartigen landesgesetzlichen Vorschrift vereinbart werden.“
* **§ 2 Abs 1 Satz 5 PKG:** „Bei leistungsorientierten Pensionskassenzusagen mit unbeschränkter Nachschusspflicht des Arbeitgebers kann die Vereinbarung des Ausschlusses des Mindestertrages im Kollektivvertrag, in der Betriebsvereinbarung oder in der Vereinbarung gemäß Vertragsmuster nach dem Betriebspensionsgesetz unterbleiben; kommt ein Arbeitgeber seiner Nachschussverpflichtung nicht nach, hat die Pensionskasse den Mindestertrag ab diesem Zeitpunkt wieder zu garantieren.“
* **§ 2 Abs 2 Satz 1 PKG:** „Wenn die jährlichen Veranlagungserträge abzüglich der Zinsenerträge gemäß § 48 (in der Ertragsrechnung einer Veranlagungs- und Risikogemeinschaft ausgewiesener Veranlagungsüberschuss abzüglich der Zinsenerträge gemäß § 48) bezogen auf das für die Berechnung des Mindestertrages maßgebliche Vermögen einer Veranlagungs- und Risikogemeinschaft (Gesamtsumme des in der Vermögensaufstellung einer Veranlagungs- und Risikogemeinschaft ausgewiesenen veranlagten Vermögens abzüglich der Verbindlichkeiten aus dem Ankauf von Vermögenswerten) im Durchschnitt der letzten 60 Monate nicht mindestens die Hälfte der durchschnittlichen monatlichen Sekundärmarktrendite der Bundesanleihen oder eines an seine Stelle tretenden Indexes der vorangegangenen 60 Monate abzüglich 0,75 Prozentpunkte erreichen, so ist ein Fehlbetrag zu ermitteln.“
* **§ 2 Abs 3 Satz 1 bis 3 PKG:** „Nach der erstmaligen Feststellung eines Fehlbetrages ist in Folgejahren zusätzlich zur Berechnung gemäß Abs. 2 ein Vergleichswert zu ermitteln und jeweils dem Fehlbetrag gegenüber zu stellen, wobei die Berechnung gemäß Abs. 2 zu erfolgen hat. Der Durchrechnungszeitraum für die Ermittlung des Vergleichswertes verlängert sich dabei von 60 Monaten um jeweils zwölf Monate pro Folgejahr. Die Pension, die sich aus der Verrentung des höheren der beiden Werte ergibt, ist dem Leistungsberechtigten im Folgejahr aus den Eigenmitteln der Pensionskasse gutzuschreiben.“
* **§ 12a Abs 1 Z 1 bis 4 PKG:** „Die Pensionskasse hat, sofern nicht Abs. 6 angewendet wird, abweichend von § 12 Abs. 2 und 4 eine auf Veranlagungssicherheit und Pensionsstabilität ausgerichtete VRG zu führen (Sicherheits-VRG), die folgende Bedingungen erfüllen muss: 1. Es dürfen weder Pensionskassenzusagen a) mit Mindestertragsgarantie noch b) mit Nachschusspflicht des Arbeitgebers verwaltet werden. 2. Die Pensionskasse hat zu garantieren, dass die dem Leistungsberechtigten gebührende monatliche Pension zu keinem Zeitpunkt geringer ist, als jene erste Monatspension, die sich zum Zeitpunkt des erstmaligen Abrufes der Pensionskassenleistung aus der Verrentung der für den Leistungsberechtigten gebildeten Deckungsrückstellung ergibt. 3. Der Wert der garantierten ersten Monatspension gemäß Z 2 ist nach jeweils fünf Jahren zum nächstfolgenden Bilanzstichtag mit jenem Zinssatz aufzuzinsen, der sich für das vorangegangene Geschäftsjahr aus der Hälfte der durchschnittlichen monatlichen Sekundärmarktrendite der Bundesanleihen oder eines an seine Stelle tretenden Indexes der vorangegangenen 60 Monate abzüglich 0,75 Prozentpunkte errechnet. Dieser Zinssatz darf nicht negativ sein. 4. Wenn zum Bilanzstichtag das verbleibende Ergebnis einer VRG zu einer Entnahme der Deckungsrückstellung führt und die neu berechnete Pension die gemäß Z 2 und 3 garantierte Monatspension unterschreitet, ist im Folgejahr dem Leistungsberechtigten monatlich die Differenz auf die gemäß Z 2 und 3 garantierte Monatspension aus den Eigenmitteln der Pensionskasse gutzuschreiben.“
* **§ 12a Abs 2 Satz 1 und 2 PKG:** „Der Anwartschaftsberechtigte kann zum Zeitpunkt des Abrufes der Pensionskassenleistung, jedenfalls aber ab dem Jahr, in dem er das 55. Lebensjahr vollendet, bis spätestens zum Zeitpunkt des Abrufes der Pensionskassenleistung nach nachweislicher Information gemäß § 19b gegenüber der Pensionskasse schriftlich den Wechsel in die Sicherheits-VRG erklären. Die Erklärung muss bis 31. Oktober eines Kalenderjahres bei der Pensionskasse eingehen, damit der Wechsel zum 1. Jänner des folgenden Kalenderjahres wirksam wird; abweichend davon kann die Erklärung spätestens mit Abruf der Pensionskassenleistung abgegeben werden, der Wechsel wird dann mit der ersten Pensionsleistung wirksam.“
* **§ 12a Abs 3 PKG:** „Bis zum Abruf der Pensionskassenleistung kann der Anwartschaftsberechtigte einer Sicherheits-VRG nach nachweislicher Information gemäß § 19b gegenüber der Pensionskasse schriftlich den Wechsel in jene VRG erklären, in der die Pensionskassenzusage vor dem Wechsel in die Sicherheits-VRG verwaltet wurde. Für Leistungsberechtigte ist ein Wechsel unzulässig.“
* **§ 24 Abs 4 PKG:** „Der Sollwert der Schwankungsrückstellung ist vom Vorstand festzulegen und im Geschäftsplan anzugeben, wobei er nicht weniger als 10 vH und nicht mehr als 20 vH des Vermögens gemäß Abs. 3 zum jeweiligen Bilanzstichtag betragen darf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §2"` beim OGH (0 Treffer) und beim VwGH (1 Treffer, gelesen); `"PKG §12a"` und `"PKG §24"` beim OGH und VwGH (0 Treffer). Verfassungsgerichtshof: Norm „PensionskassenG“ (5 Treffer, gelesen; `"PKG §2"` findet dort nichts).
* **VfGH B 143/09 ua (1. 7. 2009, ECLI:AT:VFGH:2009:B143.2009):** Der Rechtssatz sagt: „Keine Ermächtigung zur Erlassung von Verordnungen über andere Garantien als der Mindestertragsgarantie im PensionskassenG“ und, zur Verfassungsmäßigkeit: „Wenn daher der Gesetzgeber Mindestertragsgarantien unter Einhaltung besonderer Bedingungen, aber keine Kapitalgarantien zulässt, so handelt er damit im Rahmen seiner rechtspolitischen Gestaltungsmöglichkeit.“ **Grenze:** Rechtslage 2009 (§ 12a gab es noch nicht); der Rechtssatz betrifft die Kapitalgarantie, nicht die Pensionsgarantie der Sicherheits-VRG. Das Modell übernimmt daraus nur, dass eine Kapitalgarantie keine zulässige Zusage ist (`kapitalgarantie_unzulaessig`).
* **VwGH 2009/17/0024 (8. 9. 2009, ECLI:AT:VWGH:2009:2009170024.X01):** „Durch die genannte Novelle wurde die Möglichkeit geschaffen, auf diese Mindestertragsgarantie zu verzichten.“ (gemeint die Novelle BGBl. I Nr. 8/2005) und: „Weder aus dem Gesetzestext des PKG noch aus den Materialien gibt es Anhaltspunkte dafür, dass der Gesetzgeber vor oder nach der genannten Novelle auch andere Garantiezusagen für zulässig hätte erklären wollen.“ Das Modell kennt deshalb als Garantie des Pensionskassenvertrags nur die Mindestertragsgarantie oder keine; eine Kapitalgarantie ist keine zulässige Zusage (`Zusage`, `kapitalgarantie_unzulaessig`; zur Folge für den Vertrag siehe `PKG.Vertrag`). **Grenze des Rechtssatzes:** Er stammt von 2009 und betrifft Garantien, die das PKG nicht regelt; § 12a gab es am 8. 9. 2009 noch nicht (`ris.py … § 12a --datum 2009-09-08`: kein Treffer, `--datum 2013-06-01`: Treffer), und die dort später aufgenommene Pensionsgarantie der Sicherheits-VRG (§ 12a Abs 1 Z 2, siehe unten) ist eine gesetzlich vorgesehene Garantie und fällt nicht unter `andereGarantie`.

## Befunde

* **Mindestertrag: Fehlbetrag erst unter der Schwelle (`fehlbetrag_grenze`):** Bei einer durchschnittlichen Rendite der Bundesanleihen von 3,00 % liegt die Schwelle bei 0,75 % (die Hälfte, 1,50 %, abzüglich 0,75 Prozentpunkte): Wer 0,75 % erreicht, hat keinen Fehlbetrag; bei 0,74 % ist einer zu ermitteln.
* **Schwelle kann negativ sein, der Zinssatz der Sicherheits-VRG nicht (`aufzinsung_nie_negativ`, `aufzinsung_gleich_schwelle`):** Ist die Hälfte der Rendite unter 0,75 Prozentpunkten, ist die Schwelle für den Fehlbetrag negativ, der Aufzinsungssatz der Sicherheits-VRG aber null (Z 3 Satz 2).
* **Garantie nur mit Vereinbarung ausgeschlossen (`garantie_ausschluss_braucht_vereinbarung`, `garantie_wieder_bei_nachschusssaeumnis`):** Der Ausschluss im Pensionskassenvertrag allein genügt nicht; er muss im Kollektivvertrag, in der Betriebsvereinbarung oder in der Vereinbarung gemäß Vertragsmuster vereinbart sein (Lesart: sonst bleibt die Garantie), außer bei leistungsorientierten Zusagen mit unbeschränkter Nachschusspflicht; bleibt der Arbeitgeber den Nachschuss schuldig, gilt die Garantie wieder.
* **Sicherheits-VRG (`wechsel_sicherheits_grenze_55`, `sicherheits_ohne_garantie_und_nachschuss`):** Der Wechsel ist ab dem Kalenderjahr möglich, in dem das 55. Lebensjahr vollendet wird, oder mit dem Abruf; eine Zusage mit Mindestertragsgarantie oder Nachschusspflicht wird in ihr nicht verwaltet.
* **Differenz gutschreiben (`zuschuss_grenze`):** Unterschreitet die neu berechnete Pension die garantierte erste Monatspension und führt das Ergebnis zu einer Entnahme, wird die Differenz gutgeschrieben; liegt sie gleich oder darüber, nichts.
* **Sollwert 10 bis 20 vH (`sollwert_grenzen`):** Der Sollwert der Schwankungsrückstellung darf höchstens 20 vH und nicht weniger als 10 vH des Vermögens betragen; beide Grenzen sind eingeschlossen.

**Annahmen:** Die Renditen und Erträge sind Parameter in Hundertstel Prozentpunkten (Basispunkten); der Mindestertrag des Gesetzes wird als die Hälfte der Rendite abzüglich 0,75 Prozentpunkte nachgerechnet (Lesart des Modells: erst halbieren, dann 0,75 Prozentpunkte abziehen, nicht die Hälfte von „Rendite abzüglich 0,75“; der Wortlaut „die Hälfte der … Sekundärmarktrendite … abzüglich 0,75 Prozentpunkte“ ist an dieser Stelle nicht eindeutig gegliedert; keine Rechtsprechung gefunden), ohne die Rundung der FMA-Verordnung (§ 2 Abs 4). Die Aufzinsung der garantierten Monatspension (Z 3: ob der Satz des vorangegangenen Jahres fünfmal, einmal oder wie sonst zu verwenden ist) ist **nicht modelliert**; nur der Satz selbst (**Issue-Kandidat**, keine Rechtsprechung gefunden). Dass ein Ausschluss ohne die verlangte Vereinbarung unwirksam ist und die Garantie dann bleibt, ist Lesart des Modells (`Satz 4`: „muss … vereinbart werden“; keine Rechtsprechung).

## Nicht modelliert

* Die Höhe des Fehlbetrags und der Vergleichswert (§ 2 Abs 2 Satz 2, Abs 3, Abs 4 mit Verordnungsermächtigung der FMA), die Verrentung des Fehlbetrags und die Eigenmittel; die Berechnung der Veranlagungserträge; was die „Sekundärmarktrendite der Bundesanleihen“ im Monat ist (Parameter).
* Die Aufzinsung der garantierten Pension (siehe oben), die Höchstgrenzen des § 12a Abs 1 Z 6 (§ 23 Abs 1 Z 3a lit c: 40 vH, insgesamt 80 vH, deren Inhalt hier nicht gelesen wurde), die Liquiditätsnachweise, das negative Ergebnis der Schwankungsrückstellung (Z 7), die Übertragung der Deckungs- und Schwankungsrückstellung bei Wechsel (Abs 4), der Kooperationsvertrag nach Abs 6, der Verbleib bei Kündigung (Abs 5, siehe `PKG.Kuendigung`) und der Wechsel mit Mindestertragsgarantie (Abs 7).
* Die Gliederung der Schwankungsrückstellung (§ 24 Abs 2) und die Dotierung (§ 24a).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Ertrag

open Grundlagen

/-! ## Mindestertragsgarantie (§ 2) -/

/-- Welche Garantie einer Zusage der Pensionskasse zugrunde liegt. -/
inductive Zusage where
  /-- Pensionskassenzusage mit Mindestertragsgarantie (§ 2 Abs 1 Satz 2). -/
  | mitMindestertragsgarantie
  /-- Pensionskassenzusage ohne Mindestertragsgarantie (§ 2 Abs 1 Satz 3). -/
  | ohneMindestertragsgarantie
  /-- Eine Kapitalgarantie oder andere Garantiezusage, die das PKG nicht regelt (VwGH 2009/17/0024); nicht gemeint ist
      die gesetzlich geregelte Pensionsgarantie der Sicherheits-VRG (§ 12a Abs 1 Z 2). -/
  | andereGarantie
  deriving DecidableEq, Repr

/-- VwGH 2009/17/0024 (Rechtssatz): Anhaltspunkte für andere Garantiezusagen als die Mindestertragsgarantie
    gibt es nicht; eine andere Garantiezusage ist im Modell nicht zulässig (ausgenommen die gesetzlich geregelte Garantie
    der Sicherheits-VRG nach § 12a, die der Rechtssatz von 2009 nicht erfasst). -/
def zusageZulaessig : Zusage → Bool
  | .mitMindestertragsgarantie => true
  | .ohneMindestertragsgarantie => true
  | .andereGarantie => false

/-- Ob die Pensionskasse den Mindestertrag garantiert. -/
inductive Garantie where
  | garantiert
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Die Lage für die Frage, ob die Mindestertragsgarantie ausgeschlossen ist. -/
structure Ausschluss where
  /-- Der Pensionskassenvertrag schließt die Garantie aus (Satz 3). -/
  imPensionskassenvertrag : Bool
  /-- Der Ausschluss ist im Kollektivvertrag, in der Betriebsvereinbarung oder in der Vereinbarung gemäß
      Vertragsmuster vereinbart (Satz 4). -/
  vereinbart : Bool
  /-- Leistungsorientierte Zusage mit unbeschränkter Nachschusspflicht des Arbeitgebers (Satz 5). -/
  leistungsorientiertUnbeschraenkt : Bool
  /-- Der Arbeitgeber kommt seiner Nachschussverpflichtung nicht nach (Satz 5 zweiter Halbsatz). -/
  nachschussSaeumig : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Garantiert die Pensionskasse den Mindestertrag? Ohne Ausschluss im Pensionskassenvertrag immer.
    Sonst ist die Garantie ausgeschlossen, wenn der Ausschluss vereinbart ist (Satz 4); bei leistungsorientierten
    Zusagen mit unbeschränkter Nachschusspflicht darf die Vereinbarung unterbleiben (Satz 5), die Garantie lebt
    aber wieder auf, wenn der Arbeitgeber den Nachschuss schuldig bleibt. Fehlt die verlangte Vereinbarung,
    bleibt die Garantie (Lesart des Modells, keine Rechtsprechung). -/
def garantie (a : Ausschluss) : Garantie :=
  if !a.imPensionskassenvertrag then .garantiert
  else if a.leistungsorientiertUnbeschraenkt then (if a.nachschussSaeumig then .garantiert else .ausgeschlossen)
  else if a.vereinbart then .ausgeschlossen
  else .garantiert

/-- Ein Ausschluss im Vertrag, aber nicht vereinbart: die Garantie bleibt (Lesart). -/
theorem garantie_ausschluss_braucht_vereinbarung :
    garantie ⟨true, false, false, false⟩ = .garantiert ∧ garantie ⟨true, true, false, false⟩ = .ausgeschlossen ∧
    garantie ⟨false, true, false, false⟩ = .garantiert := by decide

/-- Bei leistungsorientierter Zusage mit unbeschränkter Nachschusspflicht reicht der Ausschluss im Vertrag; kommt
    der Arbeitgeber der Nachschussverpflichtung nicht nach, gilt die Garantie wieder. -/
theorem garantie_wieder_bei_nachschusssaeumnis :
    garantie ⟨true, false, true, false⟩ = .ausgeschlossen ∧ garantie ⟨true, false, true, true⟩ = .garantiert := by decide

/-- VwGH 2009/17/0024: Nur die Mindestertragsgarantie oder keine Garantie ist zulässig, eine Kapitalgarantie nicht. -/
theorem kapitalgarantie_unzulaessig :
    zusageZulaessig .andereGarantie = false ∧ zusageZulaessig .mitMindestertragsgarantie = true ∧
    zusageZulaessig .ohneMindestertragsgarantie = true := by decide

/-- § 2 Abs 2: Ist ein Fehlbetrag zu ermitteln? `ertragBp` ist der durchschnittliche Veranlagungsertrag (nach
    Abzug der Zinsenerträge gemäß § 48) der letzten 60 Monate bezogen auf das maßgebliche Vermögen und
    `renditeBp` die durchschnittliche monatliche Sekundärmarktrendite der Bundesanleihen der vorangegangenen
    60 Monate, beide in Hundertstel Prozentpunkten (Basispunkten). Fehlbetrag, wenn der Ertrag nicht mindestens die
    Hälfte der Rendite abzüglich 0,75 Prozentpunkte (75 Basispunkte) erreicht: `ertrag < rendite / 2 − 75`, ohne
    Bruch als `2 · ertrag < rendite − 150`. -/
def fehlbetragFestgestellt (ertragBp renditeBp : Int) : Bool :=
  decide (2 * ertragBp < renditeBp - 150)

/-- § 2 Abs 3 Satz 2: Der Durchrechnungszeitraum für den Vergleichswert beträgt 60 Monate und verlängert sich
    um zwölf Monate pro Folgejahr nach der erstmaligen Feststellung des Fehlbetrags. -/
def durchrechnungVergleichswertMonate (folgejahre : Nat) : Nat := 60 + 12 * folgejahre

/-- § 2 Abs 3 Satz 3: Maßgeblich für die Gutschrift ist der höhere der beiden Werte (Fehlbetrag und
    Vergleichswert), in Cent. -/
def gutschriftsbasisCent (fehlbetragCent vergleichswertCent : Nat) : Nat := max fehlbetragCent vergleichswertCent

/-- Grenze beidseitig: Bei 3,00 % Rendite (300 Basispunkte) liegt die Schwelle bei 0,75 % (75 Basispunkte): 75
    erreicht die Schwelle, 74 nicht mehr. -/
theorem fehlbetrag_grenze :
    fehlbetragFestgestellt 75 300 = false ∧ fehlbetragFestgestellt 74 300 = true := by decide

/-- Bei einer Rendite von 1,50 % (150 Basispunkte) ist die Schwelle null: ein Ertrag von null ist genug, ein
    negativer Ertrag (Verlust) nicht. -/
theorem fehlbetrag_schwelle_null :
    fehlbetragFestgestellt 0 150 = false ∧ fehlbetragFestgestellt (-1) 150 = true := by decide

/-- Bei einer Rendite unter 1,50 % ist die Schwelle negativ: ein kleiner Verlust von 0,10 % bei einer Rendite
    von 1,00 % ergibt keinen Fehlbetrag (Schwelle −0,25 %), ein Verlust von 0,26 % schon. -/
theorem fehlbetrag_negative_schwelle :
    fehlbetragFestgestellt (-10) 100 = false ∧ fehlbetragFestgestellt (-26) 100 = true := by decide

/-- Der Durchrechnungszeitraum des Vergleichswerts wächst um zwölf Monate je Folgejahr. -/
theorem durchrechnung_vergleichswert :
    durchrechnungVergleichswertMonate 0 = 60 ∧ durchrechnungVergleichswertMonate 1 = 72 ∧
    durchrechnungVergleichswertMonate 3 = 96 := by decide

/-- Der höhere der beiden Werte gilt (ausgewiesen: folgt aus der Definition). -/
theorem gutschrift_hoeherer_wert :
    gutschriftsbasisCent 100000 120000 = 120000 ∧ gutschriftsbasisCent 130000 120000 = 130000 := by decide

/-! ## Sicherheits-VRG (§ 12a) -/

/-- § 12a Abs 1 Z 3: Der Aufzinsungssatz ist die Hälfte der Rendite abzüglich 0,75 Prozentpunkte und nicht
    negativ. Das Modell gibt ihn als Zweifaches in Basispunkten an (`2 · Satz = max 0 (rendite − 150)`), um den
    Bruch zu vermeiden. -/
def aufzinsungZweifachBp (renditeBp : Int) : Nat := (renditeBp - 150).toNat

/-- Der Aufzinsungssatz der Sicherheits-VRG ist nie negativ (ausgewiesen: der Typ ist `Nat`) und gleich der
    Schwelle des Mindestertrags, wenn diese nicht negativ ist (zweifach in Basispunkten). -/
theorem aufzinsung_gleich_schwelle (r : Int) (h : 150 ≤ r) : (aufzinsungZweifachBp r : Int) = r - 150 := by
  unfold aufzinsungZweifachBp; omega

/-- Ist die Schwelle des Mindestertrags negativ, ist der Aufzinsungssatz null. -/
theorem aufzinsung_nie_negativ (r : Int) (h : r < 150) : aufzinsungZweifachBp r = 0 := by
  unfold aufzinsungZweifachBp; omega

/-- Beispiel: Bei 4,00 % Rendite (400 Basispunkte) ist der Satz 1,25 % (zweifach 250 Basispunkte); bei 1,00 %
    null. -/
theorem aufzinsung_beispiele : aufzinsungZweifachBp 400 = 250 ∧ aufzinsungZweifachBp 100 = 0 ∧
    aufzinsungZweifachBp 150 = 0 ∧ aufzinsungZweifachBp 151 = 1 := by decide

/-- § 12a Abs 1 Z 1: In der Sicherheits-VRG werden weder Zusagen mit Mindestertragsgarantie noch Zusagen mit
    Nachschusspflicht des Arbeitgebers verwaltet. -/
def inSicherheitsVRGVerwaltbar (mitMindestertragsgarantie mitNachschusspflicht : Bool) : Bool :=
  !mitMindestertragsgarantie && !mitNachschusspflicht

/-- Nur eine Zusage ohne beides ist in der Sicherheits-VRG zu verwalten. -/
theorem sicherheits_ohne_garantie_und_nachschuss :
    inSicherheitsVRGVerwaltbar false false = true ∧ inSicherheitsVRGVerwaltbar true false = false ∧
    inSicherheitsVRGVerwaltbar false true = false ∧ inSicherheitsVRGVerwaltbar true true = false := by decide

/-- § 12a Abs 1 Z 4: Die Differenz, die dem Leistungsberechtigten monatlich gutzuschreiben ist (Cent): führt das
    Ergebnis der VRG zu einer Entnahme der Deckungsrückstellung und unterschreitet die neu berechnete Pension die
    garantierte Monatspension, die Differenz, sonst nichts. -/
def zuschussCent (entnahmeDerDeckungsrueckstellung : Bool) (garantiertCent neuCent : Nat) : Nat :=
  if entnahmeDerDeckungsrueckstellung && neuCent < garantiertCent then garantiertCent - neuCent else 0

/-- Grenze beidseitig: Bei 1 000,00 Euro garantiert und 999,99 Euro neu berechnet wird ein Cent gutgeschrieben, bei
    genau 1 000,00 Euro nichts; ohne Entnahme nichts. -/
theorem zuschuss_grenze :
    zuschussCent true 100000 99999 = 1 ∧ zuschussCent true 100000 100000 = 0 ∧
    zuschussCent false 100000 99999 = 0 := by decide

/-- Das Ergebnis eines Wechsels in die Sicherheits-VRG (§ 12a Abs 2). -/
inductive SicherheitsWechsel where
  | zulaessig
  /-- Die Pensionskassenleistung ist schon abgerufen: nach dem Abruf ist die Erklärung nicht mehr möglich. -/
  | unzulaessigNachAbruf
  /-- Es fehlt die nachweisliche Information nach § 19b. -/
  | unzulaessigOhneInformation
  /-- Weder Abruf noch Jahr des 55. Lebensjahres. -/
  | zuFrueh
  deriving DecidableEq, Repr

/-- § 12a Abs 2 Satz 1: Der Anwartschaftsberechtigte kann bis spätestens zum Abruf nach nachweislicher
    Information den Wechsel erklären, jedenfalls ab dem Kalenderjahr, in dem er das 55. Lebensjahr vollendet (also
    ab `geburtsjahr + 55`), und zum Zeitpunkt des Abrufes. `abgerufen`: die Leistung ist schon abgerufen worden;
    `mitAbruf`: die Erklärung wird mit dem Abruf abgegeben. -/
def wechselInSicherheitsVRG (geburtsjahr erklaerungsjahr : Nat) (abgerufen mitAbruf nachweislichInformiert : Bool) :
    SicherheitsWechsel :=
  if abgerufen then .unzulaessigNachAbruf
  else if !nachweislichInformiert then .unzulaessigOhneInformation
  else if mitAbruf || decide (geburtsjahr + 55 ≤ erklaerungsjahr) then .zulaessig
  else .zuFrueh

/-- Grenze beidseitig: Wer 1972 geboren ist, vollendet 2027 das 55. Lebensjahr: Eine Erklärung im Jahr 2027 ist
    möglich, im Jahr 2026 ohne Abruf nicht; mit Abruf auch 2026. -/
theorem wechsel_sicherheits_grenze_55 :
    wechselInSicherheitsVRG 1972 2027 false false true = .zulaessig ∧
    wechselInSicherheitsVRG 1972 2026 false false true = .zuFrueh ∧
    wechselInSicherheitsVRG 1972 2026 false true true = .zulaessig := by decide

/-- Nach dem Abruf geht der Wechsel nicht mehr; ohne die nachweisliche Information nach § 19b nie. -/
theorem wechsel_sicherheits_sonst :
    wechselInSicherheitsVRG 1972 2030 true false true = .unzulaessigNachAbruf ∧
    wechselInSicherheitsVRG 1972 2030 false false false = .unzulaessigOhneInformation := by decide

/-- § 12a Abs 2 Satz 2: Wirksamkeit des Wechsels in die Sicherheits-VRG: bis 31. Oktober eingegangen, wirkt er am
    1. Jänner des folgenden Jahres; sonst nur bei Abgabe mit dem Abruf mit der ersten Pensionsleistung. -/
def terminSicherheitsVRG (eingang : Datum) (mitAbruf : Bool) : Gemeinschaft.Termin :=
  if Gemeinschaft.bis31Oktober eingang then .zumJaenner ⟨eingang.jahr + 1, 1, 1⟩
  else if mitAbruf then .mitErsterPension
  else .nichtRechtzeitig

/-- Grenze beidseitig: 31. Oktober noch zum 1. Jänner, ab 1. November nicht (nur mit Abruf mit der ersten
    Pension). -/
theorem termin_sicherheits_grenze :
    terminSicherheitsVRG ⟨2027, 10, 31⟩ false = .zumJaenner ⟨2028, 1, 1⟩ ∧
    terminSicherheitsVRG ⟨2027, 11, 1⟩ false = .nichtRechtzeitig ∧
    terminSicherheitsVRG ⟨2027, 11, 1⟩ true = .mitErsterPension := by decide

/-- § 12a Abs 3: Bis zum Abruf kann der Anwartschaftsberechtigte nach nachweislicher Information zurück in die
    bisherige VRG wechseln; für Leistungsberechtigte ist ein Wechsel unzulässig. -/
def rueckwechselMoeglich (leistungsberechtigter nachweislichInformiert : Bool) : Bool :=
  !leistungsberechtigter && nachweislichInformiert

/-- Der Rückwechsel braucht den Anwartschaftsberechtigten und die Information. -/
theorem rueckwechsel_beispiele :
    rueckwechselMoeglich false true = true ∧ rueckwechselMoeglich true true = false ∧
    rueckwechselMoeglich false false = false := by decide

/-! ## Sollwert der Schwankungsrückstellung (§ 24 Abs 4) -/

/-- § 24 Abs 4: Der Sollwert (Cent) darf nicht weniger als 10 vH und nicht mehr als 20 vH des Vermögens (Cent)
    zum Bilanzstichtag betragen. -/
def sollwertZulaessig (sollwertCent vermoegenCent : Nat) : Bool :=
  decide (10 * vermoegenCent ≤ 100 * sollwertCent) && decide (100 * sollwertCent ≤ 20 * vermoegenCent)

/-- Grenzen beidseitig, beim Vermögen von 1 000 000,00 Euro (100 000 000 Cent): 10 vH (10 000 000 Cent) und 20 vH
    (20 000 000 Cent) sind zulässig, ein Cent darunter bzw. darüber nicht. -/
theorem sollwert_grenzen :
    sollwertZulaessig 10000000 100000000 = true ∧ sollwertZulaessig 9999999 100000000 = false ∧
    sollwertZulaessig 20000000 100000000 = true ∧ sollwertZulaessig 20000001 100000000 = false := by decide

end AustrianLawLean.PKG.Ertrag
