import AustrianLawLean.Grundlagen.Datum

/-!
# Forstgesetz 1975: Betreten des Waldes und Sperren (§§ 33, 34)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 33 (`NOR12132163`), § 34 (`NOR40029325`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom 1. Jänner 2030
(`--datum 2030-01-01`) trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 33 Abs 1 ForstG:** „Jedermann darf, unbeschadet der Bestimmungen der Abs. 2 und 3 und des § 34, Wald zu Erholungszwecken betreten und sich dort aufhalten.“
* **§ 33 Abs 2 ForstG:** „Zu Erholungszwecken gemäß Abs. 1 dürfen nicht benützt werden: a) Waldflächen, für die die Behörde ein Betretungsverbot aus den Gründen des § 28 Abs. 3 lit. d, § 41 Abs. 2 oder § 44 Abs. 7 verfügt hat, b) Waldflächen
  mit forstbetrieblichen Einrichtungen, wie Forstgärten und Saatkämpe, Holzlager- und Holzausformungsplätze, Material- und Gerätelagerplätze, Gebäude, Betriebsstätten von Bringungsanlagen, ausgenommen Forststraßen, einschließlich ihres
  Gefährdungsbereiches, c) Wiederbewaldungsflächen sowie Neubewaldungsflächen, diese unbeschadet des § 4 Abs. 1, solange deren Bewuchs eine Höhe von drei Metern noch nicht erreicht hat.“
* **§ 33 Abs 3 Satz 1 ForstG:** „Eine über Abs. 1 hinausgehende Benutzung, wie Lagern bei Dunkelheit, Zelten, Befahren oder Reiten, ist nur mit Zustimmung des Waldeigentümers, hinsichtlich der Forststraßen mit Zustimmung jener Person, der die Erhaltung
  der Forststraße obliegt, zulässig.“
* **§ 34 Abs 5 Satz 2 ForstG:** „Flächen gemäß § 33 Abs. 2 lit. c sowie Flächen, hinsichtlich derer eine Kundmachung nach § 41 Abs. 3 erlassen worden ist, bedürfen keiner Kennzeichnung.“
* **§ 33 Abs 5 ForstG:** „Durch die Benutzung des Waldes zu Erholungszwecken tritt eine Ersitzung (§§ 1452 ff. ABGB) nicht ein.“
* **§ 34 Abs 1 ForstG:** „Unbeschadet der Bestimmungen des § 33 Abs. 2 darf Wald von der Benutzung zu Erholungszwecken vom Waldeigentümer befristet (Abs. 2) oder dauernd (Abs. 3) ausgenommen werden (Sperre).“
* **§ 34 Abs 2 ForstG:** „Befristete Sperren sind nur zulässig für folgende Flächen: a) Baustellen von Bringungsanlagen und anderen forstbetrieblichen Hoch- und Tiefbauten; b) Gefährdungsbereiche der Holzfällung und -bringung bis zur Abfuhrstelle auf die Dauer der
  Holzerntearbeiten; c) Waldflächen, in denen durch atmosphärische Einwirkungen Stämme in größerer Anzahl geworfen oder gebrochen wurden und noch nicht aufgearbeitet sind, bis zur Beendigung der Aufarbeitung; d) Waldflächen, in denen Forstschädlinge
  bekämpft werden, solange es der Bekämpfungszweck erfordert; e) Waldflächen, wenn und solange sie wissenschaftlichen Zwecken dienen und diese ohne Sperre nicht erreicht werden können.“
* **§ 34 Abs 3 ForstG:** „Dauernde Sperren sind nur zulässig für Waldflächen, die a) aus forstlichen Nebennutzungen entwickelten Sonderkulturen, wie der Christbaumzucht, gewidmet sind; b) der Besichtigung von Tieren oder Pflanzen, wie Tiergärten oder
  Alpengärten, oder besonderen Erholungseinrichtungen, ohne Rücksicht auf eine Eintrittsgebühr gewidmet sind; c) der Waldeigentümer sich oder seinen Beschäftigten im engeren örtlichen Zusammenhang mit ihren Wohnhäusern vorbehält und die insgesamt 5% von
  dessen Gesamtwaldfläche, höchstens aber 15 ha, nicht übersteigen; bei einer Gesamtwaldfläche unter 10 ha dürfen bis zu 0,5 ha gesperrt werden.“
* **§ 34 Abs 4 Satz 1 ForstG:** „Beabsichtigt der Waldeigentümer eine befristete Sperre von Waldflächen, deren Dauer vier Monate übersteigt, oder eine dauernde Sperre von Waldflächen, deren Ausmaß 5 ha übersteigt, so hat er hiefür bei der Behörde eine
  Bewilligung zu beantragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: nicht abgefragt (der Wortlaut nennt die Zahlen; die Rechtsprechung zu § 33 und § 34 betrifft vor allem Zufahrten und Einzelfälle, für die das Modell keine Zahlen braucht). Eine Rechtsprechungsabfrage ist als offen vermerkt.

Zu § 33 Abs 3 (Issue #138): OGH 10 Ob 36/18v, 23. 5. 2018 (RS0132089, ECLI:AT:OGH0002:2018:RS0132089): „Jede Nutzung, die nicht von § 33 Abs 1 ForstG gedeckt ist, weil sie entweder nicht der Erholung dient oder nicht auf das Betreten und den Aufenthalt beschränkt ist, ist nach § 33 Abs 3 ForstG nur mit Zustimmung zulässig.“ Der Rechtssatz sagt nichts über Flächen nach Abs 2.

## Modellannahmen

* **Abs 2 geht vor:** Das Modell wendet das Verbot nach § 33 Abs 2 und eine Sperre auf jede Art der Benutzung an, auch auf die des Abs 3. Ob die Zustimmung des Waldeigentümers nach Abs 3 in den Flächen des Abs 2 lit b und c etwas ändert, ist nicht entschieden (Issue #138, teilweise): Abs 2 sagt „Zu Erholungszwecken gemäß Abs. 1 dürfen nicht benützt werden“, Abs 3 regelt die „über Abs. 1 hinausgehende Benutzung“. Für das Modell spricht der Strafatbestand: § 174 Abs 3 lit a (`NOR40256566`) stellt die Benützung „entgegen dem Verbot des § 33 Abs. 2“ und die Benützung „ohne die gemäß Abs. 3 vorgesehene Zustimmung“ als zwei getrennte, durch „oder“ verbundene Alternativen unter Strafe; nur die zweite kennt das Merkmal der Zustimmung. Eine Entscheidung zum Zelten in Flächen des Abs 2 fand sich weder beim VwGH noch beim OGH oder in den LVwG (Stand 9. 12. 2026); LVwG Burgenland E 007/02/2024.004/005 (29. 6. 2026, ECLI:AT:LVWGBU:2026:E.007.02.2024.004.005) nennt Abs 2 und 3 nur als „taxative Aufzählung“ möglicher Sperrgründe und betrifft das Zelten nicht. Die Lesart bleibt, bis eine Fundstelle sie entscheidet.
* **Höhe des Bewuchses:** In Zentimetern (3 m sind 300 cm); „noch nicht erreicht hat“ heißt `< 300`.
* **Sperren:** Die Sperrgründe des Abs 2 und 3 sind eine Aufzählung (`BefristeterGrund`, `DauernderGrund`), „nur zulässig für“ heißt: ein Grund außerhalb der Liste kommt nicht vor, ein Grund in der Liste genügt für die Zulässigkeit der Sperre; ob die Voraussetzungen des Grundes im Einzelnen vorliegen, ist Eingabe.
* **Dauer über vier Monate (Abs 4):** gerechnet vom Beginn der Sperre mit der Klemmregel am Monatsende (Beginn plus vier Monate); eine Sperre, die genau dort endet, übersteigt vier Monate nicht („übersteigt“, also `<`). Ob das Gesetz die Monatsrechnung des AVG meint, ist nicht geprüft.
* **Fläche:** In Quadratmetern (1 ha sind 10 000 m²): 5 ha sind 50 000 m², 15 ha 150 000 m², 10 ha 100 000 m², 0,5 ha 5 000 m². „5 % der Gesamtwaldfläche“ wird als `Sperrfläche * 20 ≤ Gesamtfläche` geprüft (ohne Rundung).

## Befunde

* **Betreten ist frei, Zelten nicht (`zelten_nur_mit_zustimmung`):** Betreten und Aufenthalt im Wald zu Erholungszwecken sind erlaubt; Lagern bei Dunkelheit, Zelten, Befahren und Reiten nur mit Zustimmung des Waldeigentümers (§ 33 Abs 3). Ist der Wald nach Abs 2 oder durch Sperre ausgenommen, geht das vor (Modellannahme).
* **Aufforstungen sind bis 3 Meter tabu (`aufforstung_bis_drei_meter`):** Wiederbewaldungs- und Neubewaldungsflächen dürfen zu Erholungszwecken nicht benützt werden, solange der Bewuchs unter drei Metern ist, auch ohne Kennzeichnung durch den Eigentümer (§ 34 Abs 5 Satz 2: keine Kennzeichnungspflicht für diese Flächen).
* **Sperren: vier Monate und fünf Hektar (`sperre_grenzen`):** Eine befristete Sperre bis vier Monate und eine dauernde bis 5 ha braucht keine Bewilligung der Behörde, darüber ja (`befristet_bewilligung_beispiele`).
* **Eigengebrauch: 5 % und höchstens 15 ha (`eigengebrauch_grenzen`):** Der Waldeigentümer darf für sich und seine Beschäftigten nahe den Wohnhäusern höchstens 5 % der Gesamtwaldfläche, aber nicht mehr als 15 ha sperren; unter 10 ha Gesamtwaldfläche bis zu 0,5 ha.
  Die beiden Regeln schließen an der Grenze von 10 ha lückenlos aneinander: 0,5 ha sind genau 5 % von 10 ha (`eigengebrauch_stetig_bei_10_ha`).

## Nicht modelliert

* Das Betretungsverbot der Behörde (§ 28 Abs 3 lit d, § 41 Abs 2, § 44 Abs 7), Kennzeichnung (§ 34 Abs 5 bis 10), Wege in gesperrten Flächen (§ 34 Abs 7 bis 9), Aufhebung der Sperre (§ 35), Skifahren und Langlaufen (§ 33 Abs 3 Sätze 2 und 3), Rettungs- und Hüttenversorgungsfahrten auf Forststraßen (§ 33 Abs 4),
  die Sicherstellung der Einhaltung durch Sicherheitsorgane (§ 33 Abs 6), Landesrecht zur Wegfreiheit und zum Sammeln von Pilzen und Beeren.
* Strafen: siehe `ForstG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ForstG.Betreten

open AustrianLawLean.Grundlagen

/-- Die Art der Benutzung des Waldes zu Erholungszwecken (§ 33 Abs 1 und 3). -/
inductive Nutzung where
  /-- Betreten und Aufenthalt (§ 33 Abs 1). -/
  | betretenUndAufenthalt
  /-- Lagern bei Dunkelheit (Abs 3). -/
  | lagernBeiDunkelheit
  /-- Zelten (Abs 3). -/
  | zelten
  /-- Befahren (Abs 3). -/
  | befahren
  /-- Reiten (Abs 3). -/
  | reiten
  deriving DecidableEq, Repr

/-- Eine Waldfläche mit den Merkmalen des § 33 Abs 2 und des § 34. -/
structure Waldflaeche where
  /-- Die Behörde hat ein Betretungsverbot verfügt (§ 33 Abs 2 lit a). -/
  betretungsverbotVerfuegt : Bool
  /-- Fläche mit forstbetrieblichen Einrichtungen samt Gefährdungsbereich (§ 33 Abs 2 lit b). -/
  forstbetrieblicheEinrichtung : Bool
  /-- Wiederbewaldungs- oder Neubewaldungsfläche, Bewuchshöhe in Zentimetern; `none`: keine solche Fläche (§ 33 Abs 2 lit c). -/
  aufforstungsHoeheCm : Option Nat
  /-- Der Waldeigentümer hat den Wald nach § 34 gesperrt. -/
  gesperrt : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung der Benutzung des Waldes zu Erholungszwecken. -/
inductive Ergebnis where
  /-- Nach § 33 erlaubt. -/
  | erlaubt
  /-- Verboten nach § 33 Abs 2. -/
  | verbotenNachAbs2
  /-- Wegen einer Sperre nach § 34 ausgenommen. -/
  | gesperrt
  /-- Nur mit Zustimmung des Waldeigentümers zulässig (§ 33 Abs 3); die Zustimmung liegt nicht vor. -/
  | nurMitZustimmung
  deriving DecidableEq, Repr

/-- § 33 Abs 2 ForstG: Ist die Fläche vom Betreten zu Erholungszwecken ausgenommen? Lit c: Aufforstungsfläche mit Bewuchs unter drei Metern. -/
def verbotenNachAbs2 (f : Waldflaeche) : Bool :=
  f.betretungsverbotVerfuegt || f.forstbetrieblicheEinrichtung ||
    (match f.aufforstungsHoeheCm with
     | some h => decide (h < 300)
     | none => false)

/-- § 33 und § 34 ForstG: Die Benutzung des Waldes zu Erholungszwecken. Verbot nach Abs 2 und Sperre gehen vor (Modellannahme); sonst ist Betreten und Aufenthalt erlaubt (Abs 1), jede darüber hinausgehende Benutzung nur mit Zustimmung (Abs 3). -/
def beurteile (n : Nutzung) (f : Waldflaeche) (zustimmung : Bool) : Ergebnis :=
  if verbotenNachAbs2 f then .verbotenNachAbs2
  else if f.gesperrt then .gesperrt
  else
    match n with
    | .betretenUndAufenthalt => .erlaubt
    | _ => if zustimmung then .erlaubt else .nurMitZustimmung

/-- Die Gründe einer befristeten Sperre (§ 34 Abs 2 lit a bis e). -/
inductive BefristeterGrund where
  /-- lit a: Baustellen von Bringungsanlagen und anderen forstbetrieblichen Hoch- und Tiefbauten. -/
  | baustelle
  /-- lit b: Gefährdungsbereiche der Holzfällung und -bringung. -/
  | holzerntearbeiten
  /-- lit c: Windwurf- und Windbruchflächen bis zur Beendigung der Aufarbeitung. -/
  | windwurf
  /-- lit d: Bekämpfung von Forstschädlingen. -/
  | forstschaedlinge
  /-- lit e: wissenschaftliche Zwecke. -/
  | wissenschaft
  deriving DecidableEq, Repr

/-- Die Gründe einer dauernden Sperre (§ 34 Abs 3 lit a bis c). -/
inductive DauernderGrund where
  /-- lit a: Sonderkulturen aus forstlichen Nebennutzungen, wie Christbaumzucht. -/
  | sonderkultur
  /-- lit b: Besichtigung von Tieren oder Pflanzen oder besondere Erholungseinrichtungen. -/
  | besichtigungOderErholungseinrichtung
  /-- lit c: Eigengebrauch des Waldeigentümers und seiner Beschäftigten im engeren örtlichen Zusammenhang mit den Wohnhäusern. -/
  | eigengebrauchNaheWohnhaus
  deriving DecidableEq, Repr

/-- Eine Sperre. -/
inductive Sperre where
  /-- Befristete Sperre mit Grund, Beginn und Ende (§ 34 Abs 2). `ende` ist der Tag, an dem die Sperre aufgehoben wird (erster Tag ohne Sperre); eine Sperre vom 1. 3. bis zum 30. 6. einschließlich hat `ende = 1. 7.` und dauert genau vier Monate. -/
  | befristet (grund : BefristeterGrund) (beginn ende : Datum)
  /-- Dauernde Sperre mit Grund, gesperrter Fläche und Gesamtwaldfläche des Eigentümers, beides in Quadratmetern (§ 34 Abs 3). -/
  | dauernd (grund : DauernderGrund) (flaecheM2 gesamtwaldflaecheM2 : Nat)
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung einer Sperre. -/
inductive Sperrergebnis where
  /-- Zulässig, ohne Bewilligung der Behörde. -/
  | zulaessigOhneBewilligung
  /-- Eine Bewilligung der Behörde ist zu beantragen (§ 34 Abs 4); sie ist zu erteilen, wenn die Sperre zur Erreichung des Zwecks unumgänglich ist (nicht modelliert). -/
  | bewilligungErforderlich
  /-- Unzulässig (Eigengebrauch über der Höchstfläche). -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 34 Abs 3 lit c ForstG: Darf der Waldeigentümer `sperrM2` Quadratmeter für den Eigengebrauch sperren? Bei einer Gesamtwaldfläche unter 10 ha (100 000 m²) bis zu 0,5 ha (5 000 m²); sonst höchstens 5 % der Gesamtwaldfläche (`sperr * 20 ≤ gesamt`)
    und höchstens 15 ha (150 000 m²). -/
def eigengebrauchZulaessig (sperrM2 gesamtM2 : Nat) : Bool :=
  if gesamtM2 < 100000 then decide (sperrM2 ≤ 5000) else decide (sperrM2 * 20 ≤ gesamtM2) && decide (sperrM2 ≤ 150000)

/-- § 34 Abs 4 Satz 1 ForstG: Braucht die befristete Sperre eine Bewilligung, weil ihre Dauer vier Monate übersteigt (Beginn plus vier Monate liegt vor dem Ende)? -/
def befristetBewilligungspflichtig (beginn ende : Datum) : Bool := Datum.lt (Datum.plusMonate beginn 4) ende

/-- § 34 Abs 4 Satz 1 ForstG: Braucht die dauernde Sperre eine Bewilligung, weil ihr Ausmaß 5 ha (50 000 m²) übersteigt? -/
def dauerndBewilligungspflichtig (flaecheM2 : Nat) : Bool := decide (50000 < flaecheM2)

/-- § 34 Abs 2 bis 4 ForstG: Die Prüfung einer Sperre. Befristet: Bewilligung bei Dauer über vier Monate. Dauernd: beim Eigengebrauch unzulässig über der Höchstfläche (Abs 3 lit c); sonst Bewilligung bei Ausmaß über 5 ha. -/
def beurteileSperre (s : Sperre) : Sperrergebnis :=
  match s with
  | .befristet _ beginn ende =>
      if befristetBewilligungspflichtig beginn ende then .bewilligungErforderlich else .zulaessigOhneBewilligung
  | .dauernd grund flaeche gesamt =>
      if grund = .eigengebrauchNaheWohnhaus && !eigengebrauchZulaessig flaeche gesamt then .unzulaessig
      else if dauerndBewilligungspflichtig flaeche then .bewilligungErforderlich
      else .zulaessigOhneBewilligung

/-- Ein Wanderer darf zu Erholungszwecken den Wald betreten (§ 33 Abs 1); wer zelten will, braucht die Zustimmung des Waldeigentümers (Abs 3). Beide Ausgänge kommen vor. -/
theorem zelten_nur_mit_zustimmung :
    beurteile .betretenUndAufenthalt ⟨false, false, none, false⟩ false = .erlaubt ∧
    beurteile .zelten ⟨false, false, none, false⟩ false = .nurMitZustimmung ∧
    beurteile .zelten ⟨false, false, none, false⟩ true = .erlaubt := by decide

/-- Eine Aufforstungsfläche mit Bewuchs unter 3 m ist verboten, mit genau 3 m (300 cm) nicht mehr (§ 33 Abs 2 lit c: „noch nicht erreicht hat“). Alle Ausgänge kommen vor (auch Sperre, Betretungsverbot). -/
theorem aufforstung_bis_drei_meter :
    beurteile .betretenUndAufenthalt ⟨false, false, some 299, false⟩ false = .verbotenNachAbs2 ∧
    beurteile .betretenUndAufenthalt ⟨false, false, some 300, false⟩ false = .erlaubt ∧
    beurteile .betretenUndAufenthalt ⟨false, false, none, true⟩ false = .gesperrt ∧
    beurteile .betretenUndAufenthalt ⟨true, false, none, false⟩ false = .verbotenNachAbs2 := by decide

/-- Eine Fläche, die nach Abs 2 verboten ist, ist es für jede Benutzung (Modellannahme „Abs 2 geht vor“), auch mit Zustimmung (Definitionssatz, ausgewiesen: entfaltet `beurteile`). -/
theorem abs2_geht_vor (n : Nutzung) (f : Waldflaeche) (z : Bool) (h : verbotenNachAbs2 f = true) : beurteile n f z = .verbotenNachAbs2 := by
  unfold beurteile
  simp [h]

/-- Eine befristete Sperre bis zu vier Monaten braucht keine Bewilligung, darüber schon (§ 34 Abs 4): Beginn 1. 3., Ende (erster Tag ohne Sperre) 1. 7., also die Sperre vom 1. 3. bis zum 30. 6. einschließlich, ist genau vier Monate (Beginn plus vier Monate = 1. 7., das Ende
    nicht danach); Ende 2. 7. (Sperre bis 1. 7. einschließlich) ist darüber. Beide Ausgänge kommen vor. -/
theorem sperre_grenzen :
    beurteileSperre (.befristet .windwurf ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩) = .zulaessigOhneBewilligung ∧
    beurteileSperre (.befristet .windwurf ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩) = .bewilligungErforderlich ∧
    beurteileSperre (.dauernd .sonderkultur 50000 1000000) = .zulaessigOhneBewilligung ∧
    beurteileSperre (.dauernd .sonderkultur 50001 1000000) = .bewilligungErforderlich := by decide

/-- Beim Eigengebrauch: 5 % von 20 ha Gesamtwaldfläche sind 10 000 m² (1 ha); 10 001 m² sind unzulässig. Bei sehr großer Gesamtfläche (500 ha) gilt die Höchstgrenze 15 ha (150 000 m²). Ausgänge „zulässig“ und „unzulässig“ kommen vor. -/
theorem eigengebrauch_grenzen :
    eigengebrauchZulaessig 10000 200000 = true ∧ eigengebrauchZulaessig 10001 200000 = false ∧
    eigengebrauchZulaessig 150000 5000000 = true ∧ eigengebrauchZulaessig 150001 5000000 = false ∧
    eigengebrauchZulaessig 5000 99999 = true ∧ eigengebrauchZulaessig 5001 99999 = false := by decide

/-- Die Regel springt bei 10 ha nicht: Bei 99 999 m² Gesamtwaldfläche dürfen 5 000 m² gesperrt werden, bei 100 000 m² (genau 10 ha) ebenfalls 5 000 m² (das sind genau 5 %); bei 100 400 m² sind 5 020 m² zulässig, 5 021 m² nicht. -/
theorem eigengebrauch_stetig_bei_10_ha :
    eigengebrauchZulaessig 5000 99999 = true ∧ eigengebrauchZulaessig 5000 100000 = true ∧ eigengebrauchZulaessig 5020 100400 = true ∧
    eigengebrauchZulaessig 5021 100400 = false := by decide

/-- Die Eigengebrauchsgrenze steigt nie, wenn die Sperrfläche wächst: Was bei einer größeren Fläche zulässig ist, ist es auch bei einer kleineren (§ 34 Abs 3 lit c). -/
theorem eigengebrauch_mono (s1 s2 g : Nat) (h : s1 ≤ s2) (e : eigengebrauchZulaessig s2 g = true) : eigengebrauchZulaessig s1 g = true := by
  unfold eigengebrauchZulaessig at *
  by_cases hg : g < 100000
  · simp only [hg, ite_true, decide_eq_true_eq] at *
    omega
  · simp only [hg, ite_false, Bool.and_eq_true, decide_eq_true_eq] at *
    omega

/-- Beispiele zur Dauer (`ende` ist der erste Tag ohne Sperre): Eine Sperre ab 1. 3. 2027 mit Ende 2. 7. oder 15. 8. 2027 übersteigt vier Monate, mit Ende 1. 6. 2027 nicht. Beide Ausgänge kommen vor. -/
theorem befristet_bewilligung_beispiele :
    befristetBewilligungspflichtig ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = true ∧ befristetBewilligungspflichtig ⟨2027, 3, 1⟩ ⟨2027, 8, 15⟩ = true ∧
    befristetBewilligungspflichtig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = false := by decide

end AustrianLawLean.ForstG.Betreten
