import AustrianLawLean.BAO.Fristen

/-!
# Abgabenexekutionsordnung: Sicherung und Zusammentreffen mit anderen Vollstreckungen (§§ 78, 79, 85 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO) § 78 (`NOR40218097`), § 79 (`NOR40218098`), § 85
(`NOR40246269`), dazu § 41a (`NOR40145167`, in § 78 Abs 2 Satz 5 vorbehalten). Eine Abfrage mit `--datum 2027-06-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Das Modul rechnet zwei Fragen nach. Erstens: Was darf die Abgabenbehörde schon auf Grund eines Sicherstellungsauftrags tun, bevor die Abgabe vollstreckbar ist (§ 78)?
Zweitens: Wenn dieselben Sachen auch von einem Gericht (§ 79) oder einer anderen nichtgerichtlichen Vollstreckungsbehörde (§ 85) gepfändet sind, wer führt dann die Verwertung durch?

Zitate:
* **§ 78 Abs 1 AbgEO:** „Auf Grund eines Sicherstellungsauftrages (§ 232 der Bundesabgabenordnung) kann zur Sicherung von Abgaben und Abgabenstrafen schon vor Eintritt der Rechtskraft
  oder vor Ablauf der für die Leistung bestimmten Frist die Vornahme von Vollstreckungshandlungen angeordnet werden.“
* **§ 78 Abs 2 AbgEO** (Sätze 1, 2, 4 und 5): „Zur Sicherung kann nur die Pfändung und Verwahrung beweglicher körperlicher Sachen und die Pfändung grundbücherlich nicht sichergestellter
  Geldforderungen und von Ansprüchen auf Herausgabe und Leistung beweglicher körperlicher Sachen vorgenommen werden. Wäre mit der Verzögerung der Geltendmachung der gepfändeten Forderung
  oder des gepfändeten Anspruches eine Gefährdung der Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden, so kann die Überweisung zur Einziehung
  ausgesprochen werden.“ Und (Satz 4 und 5): „Eine Verrechnung auf die Abgabenschulden und eine Verwertung der Sachen ist erst nach Eintritt der Vollstreckbarkeit und Wegfall von
  Einbringungshemmnissen (§ 230 BAO) zulässig. § 41a bleibt unberührt.“
* **§ 41a AbgEO:** „Verlören die gepfändeten Sachen durch den Aufschub des Verkaufes erheblich an Wert, so können sie mit Zustimmung des Abgabenschuldners ungeachtet einer Einbringungshemmung
  (§ 230 BAO) und auch vor Eintritt der Vollstreckbarkeit der Abgabenforderung verkauft werden.“
* **§ 79 Abs 1 AbgEO:** „Die Pfändung erfolgt durch die Abgabenbehörde oder das Gericht getrennt nach den hiefür geltenden Vorschriften.“
* **§ 79 Abs 2 AbgEO:** „Sobald die Abgabenbehörde von einem bei Gericht anhängigen Verwertungsverfahren auf bewegliche körperliche Sachen verständigt ist, hat sie ihr Verwertungsverfahren,
  soweit es die gleichen Sachen betrifft, abzubrechen und dessen weitere Durchführung dem Gericht zu überlassen. Der Abgabenschuldner ist hiervon zu verständigen. Im Fall der
  Ergebnislosigkeit des gerichtlichen Verwertungsverfahrens kann die Abgabenbehörde ihr Verfahren fortsetzen.“
* **§ 85 Abs 1 AbgEO:** „Die Pfändung erfolgt durch die Abgabenbehörde oder die andere nichtgerichtliche Vollstreckungsbehörde getrennt nach den hiefür geltenden Vorschriften.“
* **§ 85 Abs 2 AbgEO:** „Soweit die Abgabenbehörde und die andere Vollstreckungsbehörde (Abs. 1) nicht eine andere Vereinbarung treffen, führt jene Vollstreckungsbehörde die Verwertung durch,
  die das Verwertungsverfahren als erste angeordnet hat.“
* **§ 85 Abs 7 AbgEO:** „Im Fall der Ergebnislosigkeit des von einer Behörde eingeleiteten Verwertungsverfahrens kann die jeweils andere Behörde ihr Verwertungsverfahren fortsetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §78" --gericht Vwgh --text` (neun Rechtssätze); zu § 79 und § 85 wurde keine Rechtsprechung gefunden (null Treffer).
* **VwGH 2009/16/0102** (ECLI:AT:VWGH:2010:2009160102.X02), im Wortlaut: „Die Vornahme von Vollstreckungshandlungen nach § 78 Abs. 1 AbgEO erfordert nur das Bestehen eines Sicherstellungsauftrages
  nach § 232 BAO.“ Und: „Auf die Rechtskraft des Sicherstellungsauftrages kommt es nach dem Wortlaut des § 78 Abs. 1 AbgEO nicht an.“
* **VwGH 93/15/0243** (ECLI:AT:VWGH:1994:1993150243.X01), im Wortlaut: „Das Sicherungsverfahren durch Forderungsexekution findet mit der Pfändung der Geldforderung sein Ende; eine Verwertung
  durch Überweisung zur Einziehung iSd §§ 71 ff AbgEO hat im Sicherungsverfahren nicht stattzufinden.“ Der Rechtssatz steht in Spannung zum heutigen § 78 Abs 2 Sätze 2 bis 5, der die Überweisung
  bei Gefährdung der Einbringlichkeit zulässt; er ist im Modell nicht verwendet. Dass er insoweit überholt ist, ist eine Lesart (er stammt von 1994; welche Fassung des Abs 2 damals galt, wurde nicht geprüft).
* **VwGH 94/15/0228** (ECLI:AT:VWGH:1995:1994150228.X01), im Wortlaut: „Die materielle Richtigkeit des der Vollstreckungshandlung zugrundeliegenden Titels ist im Verfahren betreffend den
  Sicherstellungsauftrag zu prüfen.“

## Befunde

* **Sicherung braucht den Sicherstellungsauftrag, nicht die Rechtskraft (`sicherung_beispiele`):** Pfändung und Verwahrung beweglicher Sachen und die Pfändung von Geldforderungen und Herausgabeansprüchen sind
  schon vor der Vollstreckbarkeit zulässig, wenn ein Sicherstellungsauftrag besteht (§ 78 Abs 1 und 2; VwGH 2009/16/0102 X02).
* **Überweisung, Verrechnung, Verwertung (`ueberweisung_nur_bei_gefaehrdung`, `verwertung_erst_nach_vollstreckbarkeit`):** Die Überweisung zur Einziehung kann nach Satz 2 bei Gefährdung der Einbringlichkeit oder Verlust von Regressrechten
  ausgesprochen werden; dass sie sonst nicht möglich ist, ist der Umkehrschluss aus Satz 1 („kann nur die Pfändung und Verwahrung“) und Satz 2 (Lesart, keine Rechtsprechung gefunden). Verrechnung und Verwertung sind nach Satz 4 erst nach Vollstreckbarkeit und Wegfall der Einbringungshemmnisse zulässig;
  davon nimmt § 78 Abs 2 Satz 5 den § 41a aus (Verkauf mit Zustimmung des Schuldners bei erheblichem Wertverlust, auch vor Vollstreckbarkeit und trotz Hemmung; `sicherungMitParagraf41a`, `verkauf_nach_41a`).
* **Wer verwertet (`verwertung_beispiele`):** Bei gerichtlichem Zusammentreffen überlässt die Abgabenbehörde die Verwertung dem Gericht, sobald sie vom gerichtlichen Verfahren verständigt ist, und kann fortsetzen, wenn es
  ergebnislos bleibt (§ 79 Abs 2). Bei einer anderen Vollstreckungsbehörde verwertet, sofern nichts vereinbart ist, jene, die das Verwertungsverfahren als erste angeordnet hat (§ 85 Abs 2). Das Gesetz sagt nicht,
  wer verwertet, wenn beide am selben Tag anordnen; das Modell vergleicht nur Tage und lässt das Ergebnis dort offen (`gleicher_tag_offen`); nach der Uhrzeit könnte es bestimmbar sein.

## Annahmen und Lesarten

* **Maßgeblicher Zeitpunkt (§ 79 Abs 2):** Die Pflicht zum Abbruch entsteht mit der Verständigung der Abgabenbehörde, nicht mit der Anhängigkeit des gerichtlichen Verfahrens (Wortlaut „sobald … verständigt ist“); Lesart.
* **Vorrang der Sicherung gegenüber § 79 und § 85:** Das Modell rechnet §§ 78 und 79/85 getrennt; wie die Sicherung mit einem gerichtlichen oder anderen Verwertungsverfahren zusammentrifft, ist nicht modelliert.
* **Gleicher Tag (§ 85 Abs 2):** „Als erste angeordnet“ vergleicht das Modell nach dem Tag. Ordnen beide am selben Tag an, bleibt das Ergebnis offen (`Fuehrer.nichtBestimmbar`); die Uhrzeit bleibt unberücksichtigt (Lesart).
* **Gleiche Sachen:** Der Abbruch nach § 79 Abs 2 gilt nur, soweit das Verfahren dieselben Sachen betrifft; das Modell rechnet nur den Fall, dass es dieselben Sachen sind.

## Nicht modelliert

* Die Verwendung des Erlöses und die Rangordnung der Pfandrechte (§ 79 Abs 3, § 85 Abs 3 und 6, § 567 Geo.), die Verständigungspflichten (§ 85 Abs 4 und 5), die Zusammentreffen bei Forderungen (§§ 80 bis 84) und bei Liegenschaften (§§ 86 ff).
* Ob § 78 Abs 3 („Im übrigen sind die Bestimmungen des I. Teiles sinngemäß anzuwenden“) auch Liegenschaften erfasst; das Modell kennt die Sicherung nur für bewegliche Sachen und Geldforderungen (Abs 2).
* Der Verkauf nach § 41a AbgEO im Einzelnen (Erheblichkeit des Wertverlusts, Form der Zustimmung); das Modell kennt nur die Parameter `wertverlustUndZustimmung`.
* Der Sicherstellungsauftrag selbst (§ 232 BAO), seine Rechtskraft und die Änderung des Pfändungsbescheids bei Wegfall (§ 295 Abs 3 BAO), Gebühren des Sicherstellungsverfahrens (§ 78 Abs 3 Satz 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AbgEO.Zusammentreffen

open AustrianLawLean.AVG.Fristen

/-! ## Sicherung (§ 78) -/

/-- Die Handlungen, die bei der Sicherung in Betracht kommen. -/
inductive Handlung where
  /-- Pfändung beweglicher körperlicher Sachen. -/
  | pfaendungSachen
  /-- Verwahrung gepfändeter beweglicher körperlicher Sachen. -/
  | verwahrungSachen
  /-- Pfändung einer grundbücherlich nicht sichergestellten Geldforderung. -/
  | pfaendungGeldforderung
  /-- Pfändung eines Anspruchs auf Herausgabe oder Leistung beweglicher körperlicher Sachen. -/
  | pfaendungHerausgabe
  /-- Überweisung der gepfändeten Forderung zur Einziehung. -/
  | ueberweisung
  /-- Verrechnung der eingegangenen Beträge auf die Abgabenschulden. -/
  | verrechnung
  /-- Verwertung der Sachen. -/
  | verwertung
  deriving DecidableEq, Repr

/-- Der Sachverhalt der Sicherung. -/
structure Lage where
  /-- Es besteht ein Sicherstellungsauftrag (§ 232 BAO). -/
  sicherstellungsauftrag : Bool
  /-- Die Verzögerung gefährdet die Einbringlichkeit oder führt zum Verlust von Regressrechten gegen Dritte. -/
  gefaehrdung : Bool
  /-- Die Vollstreckbarkeit ist eingetreten. -/
  vollstreckbar : Bool
  /-- Ein Einbringungshemmnis nach § 230 BAO besteht noch. -/
  hemmnis : Bool
  deriving DecidableEq, Repr

/-- Ob die Handlung zulässig ist. -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 78 Abs 1 und 2 AbgEO. Ausgewiesen: die Definition entfaltet das Zitat. Mit Sicherstellungsauftrag sind Pfändung und Verwahrung der Sachen und Pfändung der Geldforderung und des Herausgabeanspruchs
    zulässig, ohne Rücksicht auf die Rechtskraft; die Überweisung nur bei Gefährdung (Umkehrschluss aus Sätzen 1 und 2); Verrechnung und Verwertung nur nach Vollstreckbarkeit und Wegfall des Hemmnisses (Satz 4);
    der Verkauf nach § 41a (Satz 5) steht in `sicherungMitParagraf41a`. Das Modell rechnet nur das Sicherungsverfahren; nach Eintritt
    der Vollstreckbarkeit gilt das übrige Vollstreckungsrecht (siehe `AbgEO.Vollstreckbarkeit`). -/
def sicherung (l : Lage) : Handlung → Ergebnis
  | .pfaendungSachen | .verwahrungSachen | .pfaendungGeldforderung | .pfaendungHerausgabe =>
    if l.sicherstellungsauftrag then .zulaessig else .unzulaessig
  | .ueberweisung =>
    if l.sicherstellungsauftrag && l.gefaehrdung then .zulaessig else .unzulaessig
  | .verrechnung | .verwertung =>
    if l.vollstreckbar && !l.hemmnis then .zulaessig else .unzulaessig

/-- § 78 Abs 2 Satz 5: § 41a bleibt unberührt. Wie `sicherung`, aber der Verkauf der gepfändeten Sachen (Verwertung) ist auch vor Vollstreckbarkeit und trotz Einbringungshemmung zulässig, wenn die Sachen durch den Aufschub
    erheblich an Wert verlören und der Abgabenschuldner zustimmt (`wertverlustUndZustimmung`; § 41a AbgEO). Ob ein Sicherstellungsauftrag besteht, ist dafür nach dem Wortlaut des § 78 Abs 2 Satz 5 Voraussetzung dieser Regel
    (Lesart: § 41a gilt hier nur im Sicherungsverfahren). -/
def sicherungMitParagraf41a (l : Lage) (wertverlustUndZustimmung : Bool) (x : Handlung) : Ergebnis :=
  if x = .verwertung && l.sicherstellungsauftrag && wertverlustUndZustimmung then .zulaessig else sicherung l x

/-- Beispiel: Ohne Vollstreckbarkeit ist die Verwertung nach `sicherung` unzulässig, bei erheblichem Wertverlust mit Zustimmung nach § 41a zulässig; ohne Zustimmung bleibt es bei der Unzulässigkeit; die Verrechnung
    bleibt in beiden Fällen unzulässig. -/
theorem verkauf_nach_41a :
    sicherungMitParagraf41a ⟨true, false, false, false⟩ true .verwertung = .zulaessig ∧
    sicherungMitParagraf41a ⟨true, false, false, false⟩ false .verwertung = .unzulaessig ∧
    sicherungMitParagraf41a ⟨true, false, false, true⟩ true .verwertung = .zulaessig ∧
    sicherungMitParagraf41a ⟨true, false, false, false⟩ true .verrechnung = .unzulaessig := by
  decide

/-- Beispiele: Mit Sicherstellungsauftrag und ohne Vollstreckbarkeit sind die Pfändung der Geldforderung und die Pfändung der Sachen zulässig, die Verwertung nicht; ohne Sicherstellungsauftrag nichts. -/
theorem sicherung_beispiele :
    sicherung ⟨true, false, false, false⟩ .pfaendungGeldforderung = .zulaessig ∧
    sicherung ⟨true, false, false, false⟩ .pfaendungSachen = .zulaessig ∧
    sicherung ⟨true, false, false, false⟩ .verwertung = .unzulaessig ∧
    sicherung ⟨false, false, false, false⟩ .pfaendungGeldforderung = .unzulaessig := by
  decide

/-- Grenze (§ 78 Abs 2 Sätze 1 und 2; „nur“ ist der Umkehrschluss, Lesart): Die Überweisung im Sicherungsverfahren ist nur bei Gefährdung der Einbringlichkeit oder Verlust von Regressrechten zulässig: mit Gefährdung ja, ohne nein. -/
theorem ueberweisung_nur_bei_gefaehrdung :
    sicherung ⟨true, true, false, false⟩ .ueberweisung = .zulaessig ∧
    sicherung ⟨true, false, false, false⟩ .ueberweisung = .unzulaessig := by
  decide

/-- Grenze (§ 78 Abs 2 Satz 4): Verrechnung und Verwertung erst nach Vollstreckbarkeit und Wegfall des Hemmnisses: vollstreckbar und ohne Hemmnis ja, vollstreckbar mit Hemmnis oder noch nicht vollstreckbar nein. -/
theorem verwertung_erst_nach_vollstreckbarkeit :
    sicherung ⟨true, true, true, false⟩ .verwertung = .zulaessig ∧
    sicherung ⟨true, true, true, true⟩ .verwertung = .unzulaessig ∧
    sicherung ⟨true, true, false, false⟩ .verrechnung = .unzulaessig := by
  decide

/-- Befund: Solange ein Einbringungshemmnis besteht oder die Vollstreckbarkeit fehlt, sind Verrechnung und Verwertung nach `sicherung` nie zulässig, auch nicht bei Gefährdung; ausgenommen ist nur der Verkauf nach
    § 41a (`sicherungMitParagraf41a`, § 78 Abs 2 Satz 5), den `sicherung` nicht erfasst. -/
theorem keine_verwertung_vor_vollstreckbarkeit (l : Lage) (h : l.vollstreckbar = false ∨ l.hemmnis = true) (x : Handlung)
    (hx : x = .verrechnung ∨ x = .verwertung) : sicherung l x = .unzulaessig := by
  rcases hx with rfl | rfl <;> rcases h with h | h <;> simp [sicherung, h]

/-! ## Zusammentreffen bei beweglichen Sachen (§§ 79, 85) -/

/-- Wer die Verwertung der gepfändeten Sachen durchführt. -/
inductive Fuehrer where
  | abgabenbehoerde
  | gericht
  | andereVollstreckungsbehoerde
  /-- Das Gesetz bestimmt es nicht (beide ordnen am selben Tag an, oder keine hat angeordnet). -/
  | nichtBestimmbar
  deriving DecidableEq, Repr

/-- § 79 Abs 2 AbgEO: Ist die Abgabenbehörde von einem anhängigen gerichtlichen Verwertungsverfahren auf dieselben Sachen verständigt, überlässt sie dem Gericht die Durchführung; bleibt das gerichtliche Verfahren
    ergebnislos, kann sie fortsetzen (dann führt sie wieder). -/
def verwertungMitGericht (verstaendigt ergebnislos : Bool) : Fuehrer :=
  if verstaendigt && !ergebnislos then .gericht else .abgabenbehoerde

/-- Beispiele: Verständigt und das Gerichtsverfahren läuft: Gericht; nicht verständigt: Abgabenbehörde; ergebnislos: Abgabenbehörde darf fortsetzen. -/
theorem verwertung_beispiele :
    verwertungMitGericht true false = .gericht ∧ verwertungMitGericht false false = .abgabenbehoerde ∧
    verwertungMitGericht true true = .abgabenbehoerde := by
  decide

/-- § 85 Abs 2 AbgEO: Wer verwertet, wenn auch eine andere nichtgerichtliche Vollstreckungsbehörde das Verwertungsverfahren anordnen kann: eine Vereinbarung geht vor; sonst die Behörde, die als erste angeordnet hat (verglichen nach dem Tag). -/
def verwertungMitAnderer (vereinbarung : Option Fuehrer) (abgabenAngeordnet andereAngeordnet : Option Tag) : Fuehrer :=
  match vereinbarung with
  | some f => f
  | none =>
    match abgabenAngeordnet, andereAngeordnet with
    | some a, some b => if a < b then .abgabenbehoerde else if b < a then .andereVollstreckungsbehoerde else .nichtBestimmbar
    | some _, none => .abgabenbehoerde
    | none, some _ => .andereVollstreckungsbehoerde
    | none, none => .nichtBestimmbar

/-- Grenze (§ 85 Abs 2): Die Abgabenbehörde ordnet am Tag 500 an, die andere Behörde am Tag 501: Abgabenbehörde. Umgekehrt die andere. Am selben Tag bestimmt das Gesetz es nicht. Eine Vereinbarung geht vor. -/
theorem gleicher_tag_offen :
    verwertungMitAnderer none (some 500) (some 501) = .abgabenbehoerde ∧
    verwertungMitAnderer none (some 501) (some 500) = .andereVollstreckungsbehoerde ∧
    verwertungMitAnderer none (some 500) (some 500) = .nichtBestimmbar ∧
    verwertungMitAnderer (some .andereVollstreckungsbehoerde) (some 500) (some 501) = .andereVollstreckungsbehoerde := by
  decide

/-- Befund: Vertauscht man die beiden Behörden, so vertauscht sich auch das Ergebnis (ohne Vereinbarung): Die Regel „wer zuerst anordnet“ bevorzugt keine Behörde von vornherein. -/
theorem erste_ist_symmetrisch (a b : Nat) :
    verwertungMitAnderer none (some a) (some b) = .abgabenbehoerde ↔
    verwertungMitAnderer none (some b) (some a) = .andereVollstreckungsbehoerde := by
  unfold verwertungMitAnderer
  simp only
  by_cases h1 : a < b
  · have h2 : ¬ b < a := by omega
    simp [h1, h2]
  · by_cases h2 : b < a
    · simp [h1, h2]
    · simp [h1, h2]

end AustrianLawLean.AbgEO.Zusammentreffen
