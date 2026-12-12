import AustrianLawLean.TEG.Verschollenheit

/-!
# Todeserklärung: Zeitpunkt des Todes, Lebensvermutung, gleichzeitiger Tod (§§ 9 bis 11 TEG, § 536 ABGB)

Quelle: Todeserklärungsgesetz 1950, BGBl. Nr. 23/1951, Gesetzesnummer 10001905; Allgemeines bürgerliches Gesetzbuch,
Gesetzesnummer 10001622; RIS, Fassung vom 12. Dezember 2026, CC BY 4.0.

* **§ 9 TEG** (`NOR12025198`): „(1) Die Todeserklärung begründet die Vermutung, daß der Verschollene in dem im Beschluß
  festgestellten Zeitpunkt gestorben ist. (2) Als Zeitpunkt des Todes ist der Zeitpunkt festzustellen, der nach dem
  Ergebnis der Ermittlungen der wahrscheinlichste ist. (3) Läßt sich ein solcher Zeitpunkt nicht angeben, so ist als
  Zeitpunkt des Todes festzustellen: a) in den Fällen des § 3 das Ende des fünften Jahres oder, wenn der Verschollene
  das achtzigste Lebensjahr vollendet hätte, des dritten Jahres nach dem letzten Jahre, in dem der Verschollene den
  vorhandenen Nachrichten zufolge noch gelebt hat; b) in den Fällen des § 4 der Zeitpunkt, in dem der Verschollene
  vermißt worden ist; c) in den Fällen der §§ 5 und 6 der Zeitpunkt, in dem das Schiff untergegangen, das Luftfahrzeug
  zerstört oder das sonstige die Verschollenheit begründende Ereignis eingetreten oder – falls dies nicht feststellbar
  ist – der Verschollene zuerst vermißt worden ist; d) in den Fällen des § 7 der Beginn der Lebensgefahr. (4) Ist die
  Todeszeit nur dem Tage nach festgestellt, so gilt das Ende des Tages als Zeitpunkt des Todes.“
* **§ 10 TEG** (`NOR12025199`): „Solange ein Verschollener nicht für tot erklärt ist, wird vermutet, daß er bis zu dem
  im § 9 Abs. 3, 4 genannten Zeitpunkt weiter lebt oder gelebt hat.“
* **§ 11 TEG** (`NOR12025200`): „Kann nicht bewiesen werden, daß von mehreren gestorbenen oder für tot erklärten
  Menschen der eine den anderen überlebt hat, so wird vermutet, daß sie gleichzeitig gestorben sind.“
* **§ 536 ABGB** (`NOR40172820`): „(1) Der Erbe erwirbt das Erbrecht (Erbanfall) mit dem Tod des Verstorbenen
  (Erbfall) oder mit dem Eintritt einer aufschiebenden Bedingung (§§ 696 und 703). (2) Wenn ein möglicher Erbe vor dem
  Erbanfall verstirbt, erwirbt er kein Erbrecht; es kann daher auch nicht auf seine Erben übergehen.“

* **§ 538 ABGB** (`NOR40172823`): „Erbfähig ist, wer rechtsfähig und erbwürdig ist.“

## Rechtsprechung

Abgefragt (RIS, Justiz, 12. 12. 2026): `TEG §9`, `TEG §10`, `TEG §11`, `TEG §21` (Rechtssätze mit Text).

* **OGH RS0075748** (2Ob493/54; `ECLI:AT:OGH0002:1954:RS0075748`): »Die Vermutung nach § 9 Abs 1 erbringt den vollen
  Beweis für den Todeszeitpunkt. Daher ist § 11 wegen Fehlens seiner Voraussetzung nicht anwendbar, wenn die in
  Betracht kommenden Todeszeitpunkte auf Grund dieser Vermutung als bewiesen gelten.« Im Modell: `reihenfolge` nimmt
  zuerst verschiedene festgestellte Todestage, § 11 nur, wenn sie nichts ergeben (`rs0075748_todestage_gehen_vor`).
* **OGH RS0132994** (2Ob62/19k; `ECLI:AT:OGH0002:2019:RS0132994`): »Ist strittig, ob eine Person die andere überlebt
  hat, so machen die Sterbeurkunden nach § 292 Abs 1 ZPO vollen Beweis für die darin bezeugten Todeszeitpunkte. Die
  Kommorientenvermutung des § 11 TEG ist daher nur dann anwendbar, wenn bewiesen wird, dass zumindest einer der in den
  Sterbeurkunden genannten Todeszeitpunkte unrichtig ist.« Im Modell ebenso, aber nur tagesgenau: Todestage an
  verschiedenen Tagen beweisen die Reihenfolge; am selben Tag entscheidet ein anderer Beweis (etwa die Uhrzeit), sonst
  § 11.
* **OGH RS0075752** (Rkv7/54; 1Ob182/55; `ECLI:AT:OGH0002:1954:RS0075752`): »Die Vermutung des Todes oder des Todestages
  kann durch Gegenbeweis im Einzelrechtsstreit mit Wirkung für die Parteien im Rahmen dieses Rechtsstreites widerlegt
  werden.« Alle Sätze dieses Moduls über den Todestag gelten für die Vermutung des § 9 Abs 1, solange sie nicht
  widerlegt ist.
* **OGH RS0037876** (1Ob32/67; `ECLI:AT:OGH0002:1967:RS0037876`, Normen `ABGB §536; TEG §11`): »Ehegatten, von denen
  vermutet wird, daß sie gleichzeitig gestorben sind, können einander nicht beerbt haben.« Im Modell:
  `rs0037876_gleichzeitig_kein_erbe`.
* **OGH RS0075755** (1Ob904/51 und weitere; `ECLI:AT:OGH0002:1952:RS0075755`): »Die Lebensvermutung streitet bis zu dem
  im Beschluß über die Todeserklärung bezeichneten Tag (Todestag oder Tag, den der Abwesende nicht überlebt hat).« Im
  Modell: `lebtVermutet` bis zum Ende des Todestags (`lebensvermutung_grenze`).
* **OGH RS0008116** (1Ob70/51; `ECLI:AT:OGH0002:1951:RS0008116`): »Auch einem verschollenen Erben, der möglicherweise vor
  dem Erblasser gestorben ist, ist der Nachlaß einzuantworten, solange der Verschollene nicht für tot erklärt oder die
  Beweisführung des Todes erfolgt ist.« (Quelle zur Lebensvermutung vor der Todeserklärung; nicht modelliert.)
* **OGH RS0075723** (6Ob54/60 und weitere; `ECLI:AT:OGH0002:1960:RS0075723`): »Läßt sich der vermutliche
  Todeszeitpunkt nicht feststellen, dann ist er auf den Beginn der Lebensgefahr festzusetzen […].« Bestätigt den
  Wortlaut des § 9 Abs 3 lit d (Quelle, kein eigener Satz).
* **OGH RS0075686** (1Ob546/57; `ECLI:AT:OGH0002:1957:RS0075686`): Bei § 4 kommt der Zeitpunkt des § 9 Abs 3 »nur dann
  in Betracht, wenn sich nicht gemäß § 9 Abs 2 TEG ein anderer Zeitpunkt als der wahrscheinlichste feststellen läßt«.
  Bestätigt den Vorrang des Abs 2 (Quelle; im Modell `todestag`).
* **OGH RS0087603** (6Ob434/60 und weitere; `ECLI:AT:OGH0002:1961:RS0087603`): Ob bei Konkurrenz zwischen allgemeiner und
  besonderer Verschollenheit die Wahl der Bestimmung, »demnach auch der Feststellung des Todestages (§ 9 leg cit)«, dem
  Gericht oder den Parteien zusteht, dazu besteht »weder eine ausdrückliche gesetzliche Vorschrift« noch eine „derart
  klare Lösung“. RS0075700 (`ECLI:AT:OGH0002:1961:RS0075700`): »Kein Wahlrecht des Antragstellers«. Im Modell: Ist am Tag
  der Todeserklärung mehr als ein Tatbestand erfüllt, ist der Todestag offen (`todestag`, `konkurrenz_offen`).
* **OGH RS0068459** (3Ob204/58; 1Ob94/66; `ECLI:AT:OGH0002:1958:RS0068459`): »Im Falle der Todeserklärung des Mieters
  ist der gemäß § 9 TodeserklärungsG 1950 festgesetzte Tag maßgebend.« (Zum Mietengesetz; Quelle dafür, dass der
  festgestellte Tag als Todestag in andere Rechtsverhältnisse eingeht.)

## Spannungen

### Gleichzeitig Verstorbene beerben einander nicht, obwohl § 536 Abs 2 ABGB nur das Vorversterben nennt
**Art:** Ergänzung

**Wortlaut:** § 536 Abs 2 ABGB: „Wenn ein möglicher Erbe vor dem Erbanfall verstirbt, erwirbt er kein Erbrecht“
(`NOR40172820`); § 11 TEG: Kann das Überleben nicht bewiesen werden, „so wird vermutet, daß sie gleichzeitig gestorben
sind“ (`NOR12025200`). Zum Wortlaut gehören auch § 536 Abs 1 ABGB (Erwerb „mit dem Tod des Verstorbenen“) und § 538
ABGB: „Erbfähig ist, wer rechtsfähig und erbwürdig ist.“ (`NOR40172823`); aus ihnen lässt sich dasselbe Ergebnis
begründen. Die Gegenüberstellung unten betrifft nur den Wortlaut des § 536 Abs 2.

**Rechtsprechung:** OGH 1Ob32/67, 13. 4. 1967, RS0037876 (`ECLI:AT:OGH0002:1967:RS0037876`): »Ehegatten, von denen
vermutet wird, daß sie gleichzeitig gestorben sind, können einander nicht beerbt haben.« Der Rechtssatz erging zur
Fassung des § 536 ABGB vor dem Erbrechts-Änderungsgesetz 2015; eine Entscheidung zur geltenden Fassung wurde nicht
gesucht.

**Modell:** Das Modell folgt dem Rechtssatz: Erben setzt Überleben voraus (`ueberlebt`). Nach dem Wortlaut des Abs 2
allein (`wortlautKeinErbrecht`) schlösse nur das Vorversterben aus; beim gleichzeitigen Tod gingen beide
Formulierungen auseinander (`wortlaut_ne_rechtsprechung_gleichzeitig`).

## Befunde

Alle Befunde gelten für die Vermutung des § 9 Abs 1, solange sie nicht widerlegt ist (RS0075752).

* **Bei allgemeiner Verschollenheit ohne Ermittlungsergebnis liegt der vermutete Todestag vor jedem Tag, an dem die
  Todeserklärung zulässig ist (`litA_vor_todeserklaerung`):** Nach § 9 Abs 3 lit a ist der Todeszeitpunkt das Ende des
  fünften (ab 80: des dritten) Jahres nach dem letzten Lebensjahr (Lesart des Modells zu den 80 Jahren, siehe unten);
  die Frist des § 3 beträgt zehn (ab 80: fünf) Jahre. Für jeden Tag, an dem die Frist des § 3 abgelaufen ist, liegt der
  Todeszeitpunkt davor. Bei 80 Jahren sind es drei von fünf Jahren, nicht die Hälfte. Für einen wahrscheinlichsten
  Zeitpunkt nach § 9 Abs 2 gilt der Satz nicht.
* **Die 80 Jahre in § 9 Abs 3 lit a: zwei Lesarten (`litA_lesarten_verschieden`):** § 3 Abs 1 sagt „zur Zeit der
  Todeserklärung“ (`NOR12025192`), § 9 Abs 3 lit a sagt nur „das achtzigste Lebensjahr vollendet hätte“. Bezogen auf den
  Tag der Todeserklärung (`litAErklaerung`, Lesart des Modells, wie in § 3) und bezogen auf das Ende des dritten Jahres
  (`litATodestag`) gehen die Lesarten auseinander: Geburt 1. 6. 1945, letztes Lebenszeichen 2020, Todeserklärung am
  1. 7. 2026 ergibt Ende 2023 oder Ende 2025. Gegen die Lesart des Modells spricht § 10: Er verweist für Verschollene,
  die noch nicht für tot erklärt sind, auf den Zeitpunkt des § 9 Abs 3, und für sie gibt es keinen Tag der
  Todeserklärung; das Modell lässt § 10 dort ohne Bezugstag (`lebtVermutet` nimmt den Todestag als Eingabe). Nach der Lesart des
  Modells springt der Todestag zwei Jahre zurück, wenn das Gericht einen Tag später, am 80. Geburtstag, entscheidet
  (`litA_sprung_am_achtzigsten`). Die
  Vergleichslesart prüft am Ende des dritten Jahres; geprüft am Ende des fünften Jahres käme bei einem 80. Geburtstag
  zwischen beiden Jahresenden das jeweils andere Ergebnis heraus (sie ist insofern nicht eindeutig).
* **Der Todestag hängt am Tatbestand, und bei Konkurrenz ist er offen (`todestag_beispiele`, `konkurrenz_offen`):** Die
  Bergsteigerin (`Verschollenheit.bergsteigerin`): Mit bejahter Lebensgefahr ist am 27. 4. 2027 nur § 7 erfüllt, der
  Todestag ist der Beginn der Lebensgefahr (14. 2. 2026); mit verneinter Lebensgefahr ist am 1. 1. 2037 nur § 3 erfüllt,
  Todestag Ende 2031; mit offener Lebensgefahr ist er offen. Am 1. 1. 2037 mit bejahter Lebensgefahr sind § 3 und § 7
  erfüllt: Das Modell gibt `offen` aus (RS0087603). Ein nach § 8 ausgeschlossener Tatbestand liefert keinen Todestag.
* **Lebensvermutung bis zum Ende des Todestags (`lebensvermutung_grenze`):** Am festgestellten Todestag wird noch
  vermutet, dass der Verschollene lebt (§ 9 Abs 4: Ende des Tages), am Tag danach nicht mehr.
* **Wer vor dem Erblasser gestorben ist, erwirbt kein Erbrecht (`erbe_stirbt_vorher_kein_erbrecht`):** Liegt der
  Todestag des möglichen Erben vor dem des Erblassers, erwirbt er nach § 536 Abs 2 ABGB kein Erbrecht; liegt er danach,
  ist die Voraussetzung des Überlebens erfüllt (ob er erbt, hängt am Berufungsgrund und an der Erbfähigkeit, nicht
  modelliert).
* **Nie beide (`nie_beide_erben`):** Von zwei Menschen hat höchstens einer den anderen überlebt, also kann höchstens
  einer den anderen beerben; bei unbewiesener Reihenfolge (§ 11) keiner.

## Nicht modelliert

* Die Ermittlung des wahrscheinlichsten Zeitpunkts (§ 9 Abs 2): Eingabe (`Option Datum`). Welcher Tatbestand den
  Todestag bestimmt, wenn am Tag der Todeserklärung mehrere erfüllt sind: offen (RS0087603).
* Uhrzeiten: Das Modell rechnet in Tagen; nach § 9 Abs 4 gilt bei einer Todeserklärung das Ende des Tages. Zwei
  Todesfälle am selben Tag beweisen im Modell keine Reihenfolge; ein anderer Beweis (etwa Uhrzeiten aus Sterbeurkunden,
  RS0132994) ist Eingabe. Bei zwei Todeserklärungen mit Todestag am selben Tag ergibt § 9 Abs 4 dasselbe Tagesende;
  dann ist kein anderer Beweis einzugeben.
* Die Widerlegung der Vermutung des § 9 Abs 1 (RS0075752) und die Aufhebung oder Berichtigung (§§ 23 bis 25, siehe
  `TEG/Verfahren.lean`); Berufungsgrund, Erbfähigkeit (§ 538 ABGB), Erbverzicht, Anwachsung und Ersatzerbschaft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TEG.Todeszeitpunkt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.TEG.Verschollenheit

/-! ## § 9: Zeitpunkt des Todes -/

/-- § 9 Abs 3 lit a TEG (Lesart des Modells): Ende des fünften Jahres nach dem letzten Lebensjahr `y`, oder des
    dritten, wenn der Verschollene am Tag der Todeserklärung `erklaerung` das 80. Lebensjahr vollendet hätte (Bezug
    wie in § 3 Abs 1). Das Jahresende ist der 31. Dezember; nach § 9 Abs 4 gilt dessen Ende. -/
def litAErklaerung (geburt erklaerung : Datum) (y : Nat) : Datum :=
  ⟨y + (if achtzigVollendet geburt erklaerung then 3 else 5), 12, 31⟩

/-- § 9 Abs 3 lit a TEG (andere Lesart, zum Vergleich): Das 80. Lebensjahr wird am Ende des dritten Jahres geprüft. -/
def litATodestag (geburt : Datum) (y : Nat) : Datum :=
  ⟨y + (if achtzigVollendet geburt ⟨y + 3, 12, 31⟩ then 3 else 5), 12, 31⟩

/-- § 9 Abs 3 TEG: der Ersatzzeitpunkt nach dem Tatbestand der Todeserklärung (lit a bis d); `none`, wenn der
    Tatbestand nicht anwendbar ist (`anwendbar`, etwa nach § 8) oder die Lage seine Tatsachen nicht enthält. -/
def ersatzzeitpunkt (l : Lage) (erklaerung : Datum) (tb : Tatbestand) : Option Datum :=
  if anwendbar l tb then
    match tb with
    | .allgemein => some (litAErklaerung l.geburt erklaerung l.letztesJahr)
    | .krieg => l.krieg.map (·.vermisstAm)
    | .see => l.see.map (fun s => s.untergang.getD s.zuerstVermisst)
    | .luft => l.luft.map (fun f => f.ereignis.getD f.zuerstVermisst)
    | .gefahr => l.gefahr.map (·.beginn)
  else none

/-- Ist der Tatbestand `tb` am Tag `tag` erfüllt (anwendbar und Frist abgelaufen, mit den Wertungen des § 4 Abs 2 und
    § 7)? Dreiwertig; die Wertung der Verschollenheit (§ 1) gehört zu jedem Tatbestand und ist hier nicht eingerechnet. -/
def erfuellt (l : Lage) (tag : Datum) (w : Wertungen) : Tatbestand → Wertung
  | .krieg => Wertung.oder (Wertung.ofBool (anwendbar l .krieg && fristNach l .krieg tag))
      (Wertung.und (Wertung.ofBool (fristKriegAbs2 l tag)) w.hoheWahrscheinlichkeit)
  | .gefahr => Wertung.und (Wertung.ofBool (fristGefahr l tag)) w.lebensgefahr
  | tb => Wertung.ofBool (anwendbar l tb && fristNach l tb tag)

/-- Der festzustellende Todestag. -/
inductive Todestag where
  /-- Ein bestimmter Tag (§ 9 Abs 2 oder Abs 3). -/
  | fest (d : Datum)
  /-- Offen: eine Wertung entscheidet, welcher Tatbestand erfüllt ist, oder mehrere sind erfüllt (RS0087603). -/
  | offen
  /-- Kein Tatbestand ist erfüllt (keine Todeserklärung). -/
  | keiner
  deriving DecidableEq, Repr

/-- Alle Tatbestände in der Reihenfolge der §§ 3 bis 7. -/
def alleTatbestaende : List Tatbestand := [.allgemein, .krieg, .see, .luft, .gefahr]

/-- § 9 Abs 2 und 3 TEG: der Todestag einer Todeserklärung am Tag `erklaerung`. Zuerst die Zulässigkeit nach §§ 1 bis 8
    (`pruefe`, feststehend schlägt offen): Ist die Todeserklärung fest unzulässig (keine Frist abgelaufen oder nicht
    verschollen), gibt es keinen Todestag, auch nicht mit einem wahrscheinlichsten Zeitpunkt; ist sie offen, ist es auch
    der Todestag. Ist sie zulässig und lässt sich ein wahrscheinlichster Zeitpunkt angeben (`wahrscheinlichster`), ist er
    es (Abs 2, RS0075686). Sonst der Ersatzzeitpunkt (Abs 3) des einzigen erfüllten Tatbestands; ist ein Tatbestand offen
    oder sind mehrere erfüllt, ist der Todestag offen (RS0087603). -/
def todestag (l : Lage) (erklaerung : Datum) (w : Wertungen) (wahrscheinlichster : Option Datum) : Todestag :=
  match pruefe l erklaerung w with
  | .unzulaessig => .keiner
  | .offen => .offen
  | .zulaessig =>
    match wahrscheinlichster with
    | some d => .fest d
    | none =>
      let ja := alleTatbestaende.filter (fun t => erfuellt l erklaerung w t == .ja)
      let off := alleTatbestaende.filter (fun t => erfuellt l erklaerung w t == .offen)
      if !off.isEmpty then .offen
      else match ja with
        | [] => .keiner
        | [t] => match ersatzzeitpunkt l erklaerung t with
          | some d => .fest d
          | none => .keiner
        | _ => .offen

/-- `Todestag` als flacher Ergebnistyp mit dem Offen-Ausgang `Todestag.offen` (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Todestag := Verfeinerbar.flach Todestag.offen

/-- Hilfssatz: Für jeden Tatbestand ist `erfuellt` in den Wertungen monoton. -/
theorem erfuellt_monoton (l : Lage) (e : Datum) (t : Tatbestand) :
    Monoton (fun w : Wertungen => erfuellt l e w t) := by
  intro w w' h
  cases t <;> simp only [erfuellt]
  · exact Wertung.verfeinert_refl _
  · exact Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) h.1.1)
  · exact Wertung.verfeinert_refl _
  · exact Wertung.verfeinert_refl _
  · exact Wertung.und_mono (Wertung.verfeinert_refl _) h.1.2

/-- **Satz (Monotonie, `Grundlagen.WertungSchnittstelle`):** Für jede Lage, jeden Tag und jeden wahrscheinlichsten
    Zeitpunkt ist `todestag` in den drei Wertungen monoton: Ein festgestellter Todestag (oder „keiner“) ändert sich nicht,
    wenn offene Wertungen entschieden werden. Exakt ist `todestag` nicht: `Todestag.offen` steht auch für die
    ungeklärte Konkurrenz mehrerer erfüllter Tatbestände (RS0087603), die keine Wertung auflöst (`konkurrenz_offen`). -/
theorem todestag_monoton (l : Lage) (e : Datum) (ws : Option Datum) :
    Monoton (fun w : Wertungen => todestag l e w ws) := by
  intro w w' h
  have hp := (pruefe_monoton_exakt l e).1 w w' h
  change pruefe l e w = Ergebnis.offen ∨ pruefe l e w = pruefe l e w' at hp
  change todestag l e w ws = Todestag.offen ∨ todestag l e w ws = todestag l e w' ws
  unfold todestag
  cases hw : pruefe l e w with
  | offen => exact Or.inl rfl
  | unzulaessig =>
    rcases hp with hp | hp
    · rw [hw] at hp; cases hp
    · rw [hw] at hp; rw [← hp]; exact Or.inr rfl
  | zulaessig =>
    rcases hp with hp | hp
    · rw [hw] at hp; cases hp
    · rw [hw] at hp
      rw [← hp]
      cases ws with
      | some d => exact Or.inr rfl
      | none =>
        simp only
        by_cases hoff : (alleTatbestaende.filter (fun t => erfuellt l e w t == .offen)).isEmpty
        · have hgleich : ∀ t, erfuellt l e w' t = erfuellt l e w t := by
            intro t
            have hm := erfuellt_monoton l e t w w' h
            rcases hm with hm | hm
            · exfalso
              have : t ∈ alleTatbestaende := by cases t <;> decide
              have hmem : t ∈ alleTatbestaende.filter (fun t => erfuellt l e w t == .offen) :=
                List.mem_filter.mpr ⟨this, by simp [hm]⟩
              rw [List.isEmpty_iff] at hoff
              rw [hoff] at hmem
              cases hmem
            · exact hm.symm
          simp only [hgleich, or_true]
        · simp [hoff]

/-- **Satz (vermuteter Todestag vor der Todeserklärung):** Für jeden Verschollenen und jeden Tag `t`, an dem die Frist
    des § 3 abgelaufen ist, liegt der Todeszeitpunkt nach § 9 Abs 3 lit a (Lesart des Modells) vor `t`. -/
theorem litA_vor_todeserklaerung (geburt t : Datum) (y : Nat) (h : frist3 geburt y t = true) :
    lt (litAErklaerung geburt t y) t = true := by
  simp only [frist3, Bool.and_eq_true] at h
  have h1 : y + fristJahre3 geburt t < t.jahr := of_decide_eq_true h.1
  unfold litAErklaerung
  unfold fristJahre3 at h1
  by_cases ha : achtzigVollendet geburt t = true
  · simp only [ha, ite_true] at h1 ⊢
    simp only [lt, Bool.or_eq_true, decide_eq_true_eq]
    exact Or.inl (by omega)
  · simp only [ha, Bool.false_eq_true, ite_false] at h1 ⊢
    simp only [lt, Bool.or_eq_true, decide_eq_true_eq]
    exact Or.inl (by omega)

/-- **Beispiel (§ 9 Abs 3 lit a, beide Längen):** letztes Lebenszeichen 2014, Geburt 1980: Todeszeitpunkt Ende 2019,
    Todeserklärung frühestens 1. 1. 2025. Geburt 1. 3. 1940, letztes Lebenszeichen 2018, Todeserklärung am 1. 1. 2024:
    Todeszeitpunkt Ende 2021. -/
theorem litA_beispiele :
    litAErklaerung ⟨1980, 5, 10⟩ ⟨2025, 1, 1⟩ 2014 = ⟨2019, 12, 31⟩ ∧
    litAErklaerung ⟨1940, 3, 1⟩ ⟨2024, 1, 1⟩ 2018 = ⟨2021, 12, 31⟩ := by
  decide

/-- **Satz (zwei Lesarten der 80 Jahre in § 9 Abs 3 lit a):** Geburt 1. 6. 1945, letztes Lebenszeichen 2020,
    Todeserklärung am 1. 7. 2026 (dann 81, Frist des § 3: fünf Jahre, abgelaufen). Auf den Tag der Todeserklärung
    bezogen: Ende 2023; auf das Ende des dritten Jahres bezogen (dann wäre er 78): Ende 2025. -/
theorem litA_lesarten_verschieden :
    frist3 ⟨1945, 6, 1⟩ 2020 ⟨2026, 7, 1⟩ = true ∧
    litAErklaerung ⟨1945, 6, 1⟩ ⟨2026, 7, 1⟩ 2020 = ⟨2023, 12, 31⟩ ∧
    litATodestag ⟨1945, 6, 1⟩ 2020 = ⟨2025, 12, 31⟩ := by
  decide

/-- **Satz (Sprung am 80. Geburtstag, Lesart des Modells):** Geburt 15. 6. 1946, letztes Lebenszeichen 2010. Entscheidet
    das Gericht am 14. 6. 2026, ist der Todeszeitpunkt nach § 9 Abs 3 lit a das Ende des Jahres 2015 (fünftes Jahr);
    entscheidet es einen Tag später, am 80. Geburtstag, das Ende des Jahres 2013 (drittes Jahr). Die Frist des § 3 ist an
    beiden Tagen abgelaufen. Nach der Vergleichslesart (`litATodestag`) ist es an beiden Tagen das Ende des Jahres 2015. -/
theorem litA_sprung_am_achtzigsten :
    frist3 ⟨1946, 6, 15⟩ 2010 ⟨2026, 6, 14⟩ = true ∧ frist3 ⟨1946, 6, 15⟩ 2010 ⟨2026, 6, 15⟩ = true ∧
    litAErklaerung ⟨1946, 6, 15⟩ ⟨2026, 6, 14⟩ 2010 = ⟨2015, 12, 31⟩ ∧
    litAErklaerung ⟨1946, 6, 15⟩ ⟨2026, 6, 15⟩ 2010 = ⟨2013, 12, 31⟩ ∧
    litATodestag ⟨1946, 6, 15⟩ 2010 = ⟨2015, 12, 31⟩ := by
  decide

/-- **Satz (Vergleichslesart `litATodestag`, beide Zweige, Grenze; Ergänzung des Reviews zu PR #906):** Wer am 31. 12. des
    dritten Jahres nach dem letzten Lebensjahr (2018, also Ende 2021) das 80. Lebensjahr vollendet hat, bekommt das Ende des
    dritten Jahres (Geburt 31. 12. 1941 am Tag selbst, Geburt 1. 3. 1940); einen Tag später (Geburt 1. 1. 1942) das Ende des
    fünften Jahres, ebenso ein Jüngerer (Geburt 1980). -/
theorem litATodestag_beide_zweige :
    litATodestag ⟨1941, 12, 31⟩ 2018 = ⟨2021, 12, 31⟩ ∧ litATodestag ⟨1940, 3, 1⟩ 2018 = ⟨2021, 12, 31⟩ ∧
    litATodestag ⟨1942, 1, 1⟩ 2018 = ⟨2023, 12, 31⟩ ∧ litATodestag ⟨1980, 1, 1⟩ 2018 = ⟨2023, 12, 31⟩ := by
  decide

/-- Beispiellage: Kriegsvermisster, vermisst am 1. 6. 2010 (letztes Lebenszeichen 2010), der Krieg dauert an. -/
def kriegDauertAn : Lage :=
  { geburt := ⟨1990, 1, 1⟩, letztesJahr := 2010, krieg := some ⟨none, ⟨2010, 6, 1⟩⟩, see := none, luft := none,
    gefahr := none }

/-- **Satz (Todestag bei Krieg; Ergänzung des Reviews zu PR #906):** Dauert der Krieg an, gibt es die Frist des § 4 Abs 1
    nicht; ohne hohe Wahrscheinlichkeit (§ 4 Abs 2) ist am 1. 1. 2022 nur § 3 erfüllt, Todestag Ende 2015 (lit a), nicht
    „offen“. Mit bejahter hoher Wahrscheinlichkeit sind am 1. 1. 2022 § 3 und § 4 erfüllt: offen (RS0087603). Am 2. 6. 2011
    (ein Jahr nach dem Vermisstwerden) ist nur § 4 Abs 2 erfüllt: Todestag der Tag des Vermisstwerdens (lit b); am
    1. 6. 2011 noch kein Todestag. -/
theorem todestag_krieg_dauert_an :
    todestag kriegDauertAn ⟨2022, 1, 1⟩ ((.nein, .offen), .ja) none = .fest ⟨2015, 12, 31⟩ ∧
    todestag kriegDauertAn ⟨2022, 1, 1⟩ ((.ja, .offen), .ja) none = .offen ∧
    todestag kriegDauertAn ⟨2011, 6, 2⟩ ((.ja, .offen), .ja) none = .fest ⟨2010, 6, 1⟩ ∧
    todestag kriegDauertAn ⟨2011, 6, 1⟩ ((.ja, .offen), .ja) none = .keiner := by
  decide

/-- **Satz (Todestag nach Tatbestand, jeder Ausgang):** Bergsteigerin (`Verschollenheit.bergsteigerin`): Mit bejahter
    Lebensgefahr am 27. 4. 2027 der 14. 2. 2026 (§ 9 Abs 3 lit d); mit offener Lebensgefahr offen; mit verneinter
    Lebensgefahr am 27. 4. 2027 kein erfüllter Tatbestand, am 1. 1. 2037 Ende 2031 (lit a); mit einem wahrscheinlichsten
    Zeitpunkt dieser (§ 9 Abs 2). -/
theorem todestag_beispiele :
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .ja), .ja) none = .fest ⟨2026, 2, 14⟩ ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .offen), .ja) none = .offen ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .nein), .ja) none = .keiner ∧
    todestag bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .nein), .ja) none = .fest ⟨2031, 12, 31⟩ ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .ja), .ja) (some ⟨2026, 2, 15⟩) = .fest ⟨2026, 2, 15⟩ := by
  decide

/-- **Satz (feststehend schlägt offen):** Am 1. 2. 2027 ist die Jahresfrist des § 7 für die Bergsteigerin nicht
    abgelaufen: kein Todestag, auch nicht mit einem wahrscheinlichsten Zeitpunkt. Am 27. 4. 2027 ohne ernstliche Zweifel am
    Fortleben (§ 1 Abs 1 verneint): kein Todestag; ist diese Wertung offen, ist es auch der Todestag. -/
theorem todestag_ohne_todeserklaerung :
    todestag bergsteigerin ⟨2027, 2, 1⟩ ((.offen, .ja), .ja) (some ⟨2026, 2, 15⟩) = .keiner ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .ja), .nein) none = .keiner ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .ja), .offen) (some ⟨2026, 2, 15⟩) = .offen := by
  decide

/-- **Satz (Konkurrenz offen, RS0087603):** Am 1. 1. 2037 sind bei bejahter Lebensgefahr § 3 und § 7 erfüllt; der Todestag
    ist offen (Ende 2031 oder 14. 2. 2026). -/
theorem konkurrenz_offen :
    erfuellt bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .ja), .ja) .allgemein = .ja ∧
    erfuellt bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .ja), .ja) .gefahr = .ja ∧
    todestag bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .ja), .ja) none = .offen := by
  decide

/-- Beispiellage (§ 5 ohne Krieg): Untergang am Tag `u` oder nicht feststellbar (`none`); zuerst vermisst am 4. 5. 2025. -/
def seefahrer (u : Option Datum) : Lage :=
  { geburt := ⟨1995, 1, 1⟩, letztesJahr := 2025, krieg := none,
    see := some ⟨u, ⟨2025, 5, 2⟩, 12, ⟨2025, 5, 4⟩⟩, luft := none, gefahr := none }

/-- Beispiellage (§ 6): Zerstörung des Luftfahrzeugs am Tag `z` oder nicht feststellbar (`none`); zuerst vermisst am
    6. 4. 2026. -/
def fluggast (z : Option Datum) : Lage :=
  { geburt := ⟨1980, 1, 1⟩, letztesJahr := 2026, krieg := none, see := none,
    luft := some ⟨z, ⟨2026, 4, 4⟩, ⟨2026, 4, 6⟩⟩, gefahr := none }

/-- **Beispiel (§ 9 Abs 3 lit c):** Seeverschollenheit ohne Krieg: Schiff am 3. 5. 2025 untergegangen, Ersatzzeitpunkt
    der Untergang; ist er nicht feststellbar, der Tag, an dem der Verschollene zuerst vermisst worden ist (4. 5. 2025).
    Luftverschollenheit: Absturz am 5. 4. 2026, sonst der Tag des ersten Vermissens (6. 4. 2026). -/
theorem litC_beispiele :
    ersatzzeitpunkt (seefahrer (some ⟨2025, 5, 3⟩)) ⟨2026, 6, 1⟩ .see = some ⟨2025, 5, 3⟩ ∧
    ersatzzeitpunkt (seefahrer none) ⟨2026, 6, 1⟩ .see = some ⟨2025, 5, 4⟩ ∧
    ersatzzeitpunkt (fluggast (some ⟨2026, 4, 5⟩)) ⟨2026, 8, 1⟩ .luft = some ⟨2026, 4, 5⟩ ∧
    ersatzzeitpunkt (fluggast none) ⟨2026, 8, 1⟩ .luft = some ⟨2026, 4, 6⟩ := by
  decide

/-- **Satz (§ 8: kein Todestag aus einem ausgeschlossenen Tatbestand):** Beim Matrosen im Krieg ist § 5 nicht anwendbar,
    der Ersatzzeitpunkt nach § 5 ist `none`; nach § 4 ist es der Tag des Vermisstwerdens. -/
theorem ausgeschlossen_kein_todestag :
    ersatzzeitpunkt matroseImKrieg ⟨2026, 6, 1⟩ .see = none ∧
    ersatzzeitpunkt matroseImKrieg ⟨2026, 6, 1⟩ .krieg = some ⟨2025, 5, 3⟩ ∧
    todestag matroseImKrieg ⟨2026, 6, 1⟩ ((.ja, .offen), .ja) none = .fest ⟨2025, 5, 3⟩ := by
  decide

/-! ## § 10: Lebensvermutung -/

/-- Lebensvermutung bis zum Ende des Todestags `todestag`: an einem Tag `tag`, der nicht nach dem Todestag liegt. Vor der
    Todeserklärung ist `todestag` der Zeitpunkt des § 9 Abs 3 und 4 (§ 10 TEG); nach der Todeserklärung der im Beschluss
    bezeichnete Tag (RS0075755, § 9 Abs 1 und 4). -/
def lebtVermutet (todestag tag : Datum) : Bool := le tag todestag

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (Lebensvermutung, Grenze):** Todestag 14. 2. 2026: an diesem Tag wird noch vermutet, dass der Verschollene
    lebt, am 15. 2. 2026 nicht mehr. -/
theorem lebensvermutung_grenze :
    lebtVermutet ⟨2026, 2, 14⟩ ⟨2026, 2, 14⟩ = true ∧ lebtVermutet ⟨2026, 2, 14⟩ ⟨2026, 2, 15⟩ = false := by
  decide

/-! ## § 11: gleichzeitiger Tod; § 536 ABGB -/

/-- Wer hat wen überlebt? -/
inductive Folge where
  /-- A hat B überlebt. -/
  | aUeberlebtB
  /-- B hat A überlebt. -/
  | bUeberlebtA
  /-- Gleichzeitig gestorben (bewiesen oder nach § 11 vermutet). -/
  | gleichzeitig
  deriving DecidableEq, Repr

/-- § 11 TEG: Reihenfolge nach einem anderen Beweis (`bewiesen`, etwa Uhrzeiten oder Zeugen); ohne Beweis wird
    gleichzeitiger Tod vermutet. -/
def nachParagraph11 (bewiesen : Option Folge) : Folge := bewiesen.getD .gleichzeitig

/-- Reihenfolge: Sind beide Todestage festgestellt (Todeserklärung, § 9 Abs 1, RS0075748; Sterbeurkunde, RS0132994) und
    liegen sie an verschiedenen Tagen, entscheiden sie. Am selben Tag oder ohne zwei festgestellte Todestage entscheidet
    ein anderer Beweis, sonst die Vermutung des § 11. Ist ein Todestag widerlegt (RS0075752; bei der Sterbeurkunde
    § 292 Abs 2 ZPO, OGH 2Ob62/19k), gibt der Aufrufer statt seiner `none` ein; die Widerlegung selbst ist nicht
    modelliert. -/
def reihenfolge (todestagA todestagB : Option Datum) (bewiesen : Option Folge) : Folge :=
  match todestagA, todestagB with
  | some a, some b =>
    if lt a b then .bUeberlebtA else if lt b a then .aUeberlebtB else nachParagraph11 bewiesen
  | _, _ => nachParagraph11 bewiesen

/-- § 536 Abs 2 ABGB mit RS0037876: Hat A den B überlebt? Nur dann kann A den B beerben; ob A erbt, hängt zusätzlich am
    Berufungsgrund und an der Erbfähigkeit (§ 538 ABGB, nicht modelliert). -/
def ueberlebt (f : Folge) : Bool := f == .aUeberlebtB

/-- § 536 Abs 2 ABGB, nur der Wortlaut des Abs 2: A erwirbt kein Erbrecht, wenn A vor B (dem Erbanfall) verstirbt. -/
def wortlautKeinErbrecht (f : Folge) : Bool := f == .bUeberlebtA

/-- Die Reihenfolge aus der Sicht von B. -/
def tausche : Folge → Folge
  | .aUeberlebtB => .bUeberlebtA
  | .bUeberlebtA => .aUeberlebtB
  | .gleichzeitig => .gleichzeitig

/-- **Satz (RS0075748, Todestage gehen § 11 vor):** Sind beide Todestage festgestellt und verschieden, entscheiden sie;
    ein eingegebener anderer Beweis ändert daran im Modell nichts. Die Widerlegung der Vermutung durch Gegenbeweis
    (RS0075752) und der Beweis, dass ein in der Sterbeurkunde bezeugter Zeitpunkt unrichtig ist (§ 292 Abs 2 ZPO, OGH
    2Ob62/19k), sind nicht modelliert: Wer sie geführt hat, gibt statt des widerlegten Todestags `none` ein. Am selben
    Tag entscheidet der andere Beweis, ohne ihn § 11. -/
theorem rs0075748_todestage_gehen_vor (b : Option Folge) :
    reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 3, 1⟩) b = .bUeberlebtA ∧
    reihenfolge none (some ⟨2026, 3, 1⟩) none = .gleichzeitig ∧
    reihenfolge none (some ⟨2026, 3, 1⟩) (some .aUeberlebtB) = .aUeberlebtB ∧
    reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) (some .aUeberlebtB) = .aUeberlebtB ∧
    reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none = .gleichzeitig := by
  rcases b with _ | f
  · decide
  · cases f <;> decide

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (RS0037876):** Wird gleichzeitiger Tod vermutet, hat keiner den anderen überlebt; keiner kann den anderen
    beerben. -/
theorem rs0037876_gleichzeitig_kein_erbe :
    ueberlebt (nachParagraph11 none) = false ∧ ueberlebt (tausche (nachParagraph11 none)) = false := by
  decide

/-- **Satz (Spannung, Wortlaut des § 536 Abs 2 gegen Rechtsprechung):** Beim gleichzeitigen Tod schließt der Wortlaut
    des Abs 2 den Erwerb nicht aus (kein Vorversterben), nach RS0037876 kann aber keiner erben. Bei den anderen
    Reihenfolgen stimmen beide überein. -/
theorem wortlaut_ne_rechtsprechung_gleichzeitig :
    wortlautKeinErbrecht .gleichzeitig = false ∧ ueberlebt .gleichzeitig = false ∧
    (∀ f : Folge, f ≠ .gleichzeitig → (wortlautKeinErbrecht f = !ueberlebt f)) := by
  refine ⟨rfl, rfl, ?_⟩
  intro f hf
  cases f <;> simp_all [wortlautKeinErbrecht, ueberlebt]

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (nie beide):** Für jede Reihenfolge hat höchstens einer den anderen überlebt, also kann höchstens einer den
    anderen beerben. -/
theorem nie_beide_erben (f : Folge) : ¬ (ueberlebt f = true ∧ ueberlebt (tausche f) = true) := by
  cases f <;> decide

/-- **Satz (wer vorher stirbt, erwirbt kein Erbrecht):** Für alle Todestage `a` (möglicher Erbe) und `b` (Erblasser):
    Liegt `a` vor `b`, hat der mögliche Erbe nicht überlebt und erwirbt nach § 536 Abs 2 ABGB kein Erbrecht; liegt `a`
    nach `b`, ist die Voraussetzung des Überlebens erfüllt. -/
theorem erbe_stirbt_vorher_kein_erbrecht (a b : Datum) :
    (lt a b = true → ueberlebt (reihenfolge (some a) (some b) none) = false) ∧
    (lt b a = true → lt a b = false → ueberlebt (reihenfolge (some a) (some b) none) = true) := by
  refine ⟨fun h => ?_, fun h h' => ?_⟩
  · simp [reihenfolge, h, ueberlebt]
  · simp [reihenfolge, h, h', ueberlebt]

/-- **Beispiel:** Vermuteter Todestag der Bergsteigerin 14. 2. 2026, ihre Mutter stirbt am 1. 3. 2026: Die
    Bergsteigerin hat die Mutter nach der Vermutung nicht überlebt; stirbt die Mutter am 13. 2. 2026, hat sie sie
    überlebt. Gleicher Tag ohne anderen Beweis: keine hat die andere überlebt. -/
theorem erbe_beispiele :
    ueberlebt (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 3, 1⟩) none) = false ∧
    ueberlebt (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 13⟩) none) = true ∧
    ueberlebt (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none) = false ∧
    ueberlebt (tausche (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none)) = false := by
  decide

end AustrianLawLean.TEG.Todeszeitpunkt
