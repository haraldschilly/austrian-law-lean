import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Personenstandsgesetz 2013: Auskunft und Geburtsurkunde (§§ 52, 54 PStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. PStG 2013 § 52 (`NOR40202701`), § 54 (`NOR40147125`). Eine Abfrage mit `--datum 2028-01-01` liefert für alle 81 Bestimmungen des Gesetzes dieselben Dokumentnummern; eine kundgemachte Fassung ab dem 1. 1. 2027
gibt es nicht.

Zitate:
* **§ 52 Abs 1 PStG:** „Soweit kein überwiegendes schutzwürdiges Interesse der Personen, auf die sich die Eintragung bezieht, entgegensteht, steht das Recht auf Auskunft über Personenstandsdaten und aus Schriftstücken, die die Grundlage der Eintragung und späterer Veränderungen sowie der Ermittlung der Ehefähigkeit und der
  Fähigkeit, eine eingetragene Partnerschaft zu begründen, sowie auf Ausstellung von Personenstandsurkunden zu: 1. Personen, auf die sich die Eintragung bezieht, sowie sonstigen Personen, deren Personenstand durch die Eintragung berührt wird; 2. Personen, die ein rechtliches Interesse daran glaubhaft machen.“
* **§ 52 Abs 2 PStG:** „Die sich aus Abs. 1 Z 1 und 2 ergebenden Rechte sind im Fall des § 88 des Außerstreitgesetzes (AußStrG), BGBl. I Nr. 111/2003, oder einer sonstigen Inkognitoadoption auf die Wahleltern und das Wahlkind, das das 14. Lebensjahr vollendet hat, beschränkt.“
* **§ 52 Abs 5 PStG:** „Einschränkungen des Rechts auf Einsicht, die sich aus Abs. 1 ergeben, gelten nach Ablauf der folgenden Fristen als aufgehoben: 1. 100 Jahre seit der Eintragung der Geburt oder 2. 75 Jahre seit Eintragung der Eheschließung oder Eintragung der Begründung der eingetragenen Partnerschaft, sofern die Eintragung nicht eine lebende Person betrifft,
  oder 3. 30 Jahre seit Eintragung des Todes.“
* **§ 54 Abs 1 PStG:** „Die Geburtsurkunde hat zu enthalten: 1. die Namen des Kindes; 2. das Geschlecht des Kindes; 3. den Zeitpunkt und Ort der Geburt des Kindes; 4. die Namen der Eltern; 5. das Datum der Ausstellung; 6. die Namen des Standesbeamten.“
* **§ 54 Abs 2 PStG:** „Auf Antrag ist eine Geburtsurkunde auszustellen, die nur die Angaben nach § 54 Abs. 1 Z 1 bis 3 enthält.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu „PStG 2013 §52“ und „§54“ beim VwGH und bei der Justiz (OGH und andere ordentliche Gerichte). Zu § 52: beim VwGH ein Rechtssatz (Ra 2022/01/0044, siehe die Spannung in `PStG.Berichtigung`; er zieht § 52 Abs 1 nur zur Bestimmung des Begriffs „Betroffener“ heran); bei der Justiz 0 Treffer.
Zu § 54: beim VwGH drei Rechtssätze:
* **VwGH Ro 2015/01/0011, 15. 12. 2015** (Rechtssatz J01, `ECLI:AT:VWGH:2015:RO2015010011.J01`): „Die gesetzliche Verpflichtung der Personenstandsbehörde zur Ausstellung einer Geburtsurkunde erfährt ihre nähere Konkretisierung durch § 28 Abs. 1 iVm Anlagen 4, 5, und 5a der PStG-DV 2013 dahingehend, dass dadurch die Ausgestaltung der Urkunde festgeschrieben wird.“
  Rechtssatz J02: Die Namen der Eltern sind „in die vorgesehenen Rubriken "Mutter/Elternteil" bzw. "Vater/Elternteil" gemäß dem Muster der Anlage 5 bzw. 5a der PStG-DV 2013 einzutragen“ (zwei Frauen als Eltern; nicht modelliert).
* **VwGH Ro 2023/01/0008, 5. 12. 2024** (Rechtssatz zu § 54, `ECLI:AT:VWGH:2024:RO2023010008.J09`; das Suffix .J09 steht im ECLI, die Dokumentnummer im RIS-Link endet auf J08; zitiert wird nach dem ECLI): „Nach dem PStG 2013 besteht eine (verfassungsrechtlich grundsätzlich unbedenkliche) Verpflichtung zum Eintrag des Geschlechts im ZPR (sowie auf der Geburtsurkunde).“ Zum Eintrag im ZPR hat der VwGH diese Rechtsprechung am 12. 3. 2026 verlassen (Ro 2023/01/0005, Rechtssätze J05 und J06, die von transidenten Menschen sprechen; siehe `PStG.Berichtigung`); zur Geburtsurkunde sagen die gelesenen Rechtssätze nichts.
OGH: kein Treffer zu § 52 und § 54.

## Annahmen (Lesart)

1. **Fristende in § 52 Abs 5 (`Lesart`):** Die Einschränkungen „gelten nach Ablauf der folgenden Fristen als aufgehoben“. Das Gesetz ordnet keine Fristenberechnung an. Nach der Lesart `ablaufDesLetztenTages` (§ 902 Abs 2 ABGB, Ende mit Ablauf des Tages, der durch seine Benennung dem Tag der Eintragung entspricht) sind sie erst
   ab dem folgenden Tag aufgehoben; nach der Lesart `ab dem Jahrestag` schon am Jahrestag der Eintragung. Beides ist vertretbar; Rechtsprechung dazu: keine gefunden.
2. **Zeitpunkt der Eintragung:** Die Fristen laufen „seit der Eintragung“, nicht seit dem Ereignis (Geburt, Eheschließung, Tod). Das Modell nimmt das Datum der Eintragung als Eingabe; wie es zu bestimmen ist (§ 35 und die Eintragung im ZPR), wird nicht modelliert.
3. **Lebende Person:** Der Zusatz „sofern die Eintragung nicht eine lebende Person betrifft“ steht in Z 2 (Ehe, eingetragene Partnerschaft). Das Modell liest ihn nur dort; für Geburt (Z 1) und Tod (Z 3) gibt es nach dem Wortlaut keinen solchen Zusatz.
4. **Vollendung des 14. Lebensjahres (§ 52 Abs 2):** nach § 903 Satz 1 ABGB mit Beginn des 14. Geburtstags (`Lebensalter.vollendetAmAnfang`); nach der Gegenlesart (Vollendung mit Ablauf des Geburtstags, `Lebensalter.vollendetNachAblauf`) wäre das Wahlkind erst am Tag danach berechtigt; Rechtsprechung dazu: keine gefunden.
5. **Rechtliches Interesse und überwiegendes schutzwürdiges Interesse:** werden als Eingaben (Bool) genommen, die Behörde beurteilt sie; wie, ist nicht modelliert.

## Befunde

* **Wer Auskunft bekommt (`auskunft_beispiele`):** Betroffene und Personen, deren Personenstand durch die Eintragung berührt wird, haben das Recht; sonstige Personen nur, wenn sie ein rechtliches Interesse glaubhaft machen. Ein überwiegendes schutzwürdiges Interesse der Personen, auf die sich die Eintragung bezieht, schließt das Recht aus.
  Das Modell unterscheidet die Gründe (`Auskunft.keinRechtSchutzinteresse` und `Auskunft.keinRechtOhneInteresse`), damit nichts als „besteht nicht“ gilt, was nur „nicht dargetan“ heißt.
* **Inkognitoadoption (`inkognito_beispiele`, `inkognito_wahlkind_grenze`):** Das Auskunftsrecht ist auf die Wahleltern und das Wahlkind ab vollendetem 14. Lebensjahr beschränkt; alle anderen sind ausgeschlossen, auch Betroffene im Sinne des Abs 1 Z 1 (die leiblichen Eltern etwa), und auch ein Wahlkind von 13 Jahren und 364 Tagen.
* **Aufhebung der Einschränkung (`aufhebung_grenze_*`, `aufhebung_lesarten_unterscheiden_sich`):** Geburt 100 Jahre, Ehe oder eingetragene Partnerschaft 75 Jahre (nicht bei lebender Person), Tod 30 Jahre; am Grenztag selbst unterscheiden sich die beiden Lesarten.
  Dass der Wortlaut für die Geburt keine Ausnahme für lebende Personen vorsieht (Z 1), zeigt `aufhebung_geburt_auch_lebende`.
* **Geburtsurkunde (`geburtsurkunde_felder`, `kurzfassung_ohne_eltern`):** Die Geburtsurkunde enthält sechs Angaben; die Kurzfassung auf Antrag nur die Namen, das Geschlecht, Zeitpunkt und Ort der Geburt, nach dem Wortlaut also weder die Namen der Eltern noch das Datum der Ausstellung noch den Standesbeamten.
  Das Geschlecht steht auch in der Kurzfassung (Z 2). Die Muster stehen in der PStG-DV 2013 (Rechtssatz J01); das Modell prüft nur die gesetzlichen Angaben.

## Nicht modelliert

* Die weiteren Urkunden (§§ 53, 55 bis 58), Beauskunftung an Behörden und Forschung (§ 52 Abs 3 bis 4a), Verzeichnisse, Gebühren, die Muster der PStG-DV 2013 (Anlagen 4, 5, 5a), Urkunden bei zwei Frauen oder zwei Männern als Eltern (Ro 2015/01/0011, J02), die Rechtsfolgen des Geschlechtseintrags in der Urkunde seit dem Wandel der Rechtsprechung (siehe `PStG.Berichtigung`).
* Wie die Behörde „überwiegendes schutzwürdiges Interesse“ und „rechtliches Interesse“ beurteilt, und die Form der Glaubhaftmachung.
* Wer „sonstige Personen“ sind, „deren Personenstand durch die Eintragung berührt wird“; das Modell nimmt es als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PStG.Urkunden

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Auskunft (§ 52 Abs 1 PStG) -/

/-- Wer eine Auskunft aus dem Personenstandsregister begehrt. -/
inductive Anfragender where
  /-- Eine Person, auf die sich die Eintragung bezieht, oder deren Personenstand durch sie berührt wird (Z 1). -/
  | betroffen
  /-- Eine sonstige Person (Z 2): `glaubhaft` heißt, sie hat ein rechtliches Interesse glaubhaft gemacht. -/
  | sonstige (glaubhaft : Bool)
  deriving DecidableEq, Repr

/-- Ergebnis über das Recht auf Auskunft und Ausstellung von Personenstandsurkunden. -/
inductive Auskunft where
  /-- Das Recht besteht. -/
  | recht
  /-- Das Recht besteht nicht, weil ein überwiegendes schutzwürdiges Interesse der Personen, auf die sich die Eintragung bezieht, entgegensteht. -/
  | keinRechtSchutzinteresse
  /-- Das Recht ist nicht dargetan: Die sonstige Person hat ein rechtliches Interesse nicht glaubhaft gemacht. -/
  | keinRechtOhneInteresse
  deriving DecidableEq, Repr

/-- § 52 Abs 1 PStG: Auskunftsrecht. Ein überwiegendes schutzwürdiges Interesse schließt es aus; sonst haben es Betroffene und glaubhaft Interessierte. -/
def auskunft (a : Anfragender) (ueberwiegendesSchutzinteresse : Bool) : Auskunft :=
  if ueberwiegendesSchutzinteresse then .keinRechtSchutzinteresse
  else match a with
    | .betroffen => .recht
    | .sonstige true => .recht
    | .sonstige false => .keinRechtOhneInteresse

/-! ## Inkognitoadoption (§ 52 Abs 2 PStG) -/

/-- Wer bei einer Inkognitoadoption Auskunft begehrt. -/
inductive InkognitoAnfragender where
  /-- Wahleltern. -/
  | wahleltern
  /-- Das Wahlkind, mit Geburtsdatum. -/
  | wahlkind (geboren : Datum)
  /-- Jede andere Person, auch die leiblichen Eltern. -/
  | andere
  deriving DecidableEq, Repr

/-- § 52 Abs 2 PStG: Bei einer Inkognitoadoption sind die Rechte nach Abs 1 auf die Wahleltern und das Wahlkind, das das 14. Lebensjahr vollendet hat, beschränkt. `heute` ist der Tag der Anfrage. -/
def inkognitoBerechtigt (a : InkognitoAnfragender) (heute : Datum) : Bool :=
  match a with
  | .wahleltern => true
  | .wahlkind geb => vollendetAmAnfang geb heute 14
  | .andere => false

/-! ## Aufhebung der Einschränkungen (§ 52 Abs 5 PStG) -/

/-- Art der Eintragung, nach der sich die Frist richtet. -/
inductive Eintragung where
  /-- Eintragung der Geburt (100 Jahre). -/
  | geburt
  /-- Eintragung der Eheschließung oder der Begründung einer eingetragenen Partnerschaft (75 Jahre). -/
  | ehe
  /-- Eintragung des Todes (30 Jahre). -/
  | tod
  deriving DecidableEq, Repr

/-- Länge der Frist in Jahren (Z 1 bis 3). -/
def fristJahre : Eintragung → Nat
  | .geburt => 100
  | .ehe => 75
  | .tod => 30

/-- Lesarten für das Ende der Frist (siehe Annahme 1). -/
inductive Lesart where
  /-- § 902 Abs 2 ABGB: Die Frist endet mit Ablauf des Jahrestags; ab dem folgenden Tag sind die Einschränkungen aufgehoben. -/
  | ablaufDesLetztenTages
  /-- Schon am Jahrestag der Eintragung sind die Einschränkungen aufgehoben. -/
  | abDemJahrestag
  deriving DecidableEq, Repr

/-- § 52 Abs 5 PStG: Sind die Einschränkungen des Auskunftsrechts am Tag `heute` aufgehoben? `lebend`: die Eintragung betrifft eine lebende Person (nach dem Wortlaut nur bei Ehe von Bedeutung). -/
def eingeschraenkungAufgehoben (l : Lesart) (art : Eintragung) (eingetragen heute : Datum) (lebend : Bool) : Bool :=
  let ende := plusJahre eingetragen (fristJahre art)
  let abgelaufen :=
    match l with
    | .ablaufDesLetztenTages => lt ende heute
    | .abDemJahrestag => le ende heute
  match art with
  | .ehe => abgelaufen && !lebend
  | _ => abgelaufen

/-! ## Geburtsurkunde (§ 54 PStG) -/

/-- Angaben der Geburtsurkunde nach § 54 Abs 1 Z 1 bis 6. -/
inductive Urkundenfeld where
  /-- Z 1: die Namen des Kindes. -/
  | namenKind
  /-- Z 2: das Geschlecht des Kindes. -/
  | geschlechtKind
  /-- Z 3: Zeitpunkt und Ort der Geburt. -/
  | zeitpunktOrtGeburt
  /-- Z 4: die Namen der Eltern. -/
  | namenEltern
  /-- Z 5: das Datum der Ausstellung. -/
  | ausstellungsdatum
  /-- Z 6: die Namen des Standesbeamten. -/
  | namenStandesbeamter
  deriving DecidableEq, Repr

/-- § 54 Abs 1 PStG: Angaben der Geburtsurkunde. -/
def geburtsurkundeFelder : List Urkundenfeld :=
  [.namenKind, .geschlechtKind, .zeitpunktOrtGeburt, .namenEltern, .ausstellungsdatum, .namenStandesbeamter]

/-- § 54 Abs 2 PStG: Angaben der Geburtsurkunde auf Antrag („nur die Angaben nach § 54 Abs. 1 Z 1 bis 3“). -/
def kurzfassungFelder : List Urkundenfeld :=
  [.namenKind, .geschlechtKind, .zeitpunktOrtGeburt]

/-! ## Sätze -/

/-- § 52 Abs 1: Alle Ausgänge von `auskunft`. -/
theorem auskunft_beispiele :
    auskunft .betroffen false = .recht ∧
    auskunft (.sonstige true) false = .recht ∧
    auskunft (.sonstige false) false = .keinRechtOhneInteresse ∧
    auskunft .betroffen true = .keinRechtSchutzinteresse ∧
    auskunft (.sonstige true) true = .keinRechtSchutzinteresse := by
  decide

/-- § 52 Abs 1: Ein überwiegendes schutzwürdiges Interesse schließt das Recht immer aus (nicht-trivialer Satz über alle Anfragenden). -/
theorem schutzinteresse_schliesst_aus (a : Anfragender) :
    auskunft a true ≠ .recht := by
  cases a with
  | betroffen => simp [auskunft]
  | sonstige g => cases g <;> simp [auskunft]

/-- § 52 Abs 1: Ohne überwiegendes Schutzinteresse besteht das Recht genau dann nicht, wenn eine sonstige Person das rechtliche Interesse nicht glaubhaft gemacht hat. -/
theorem kein_recht_ohne_schutzinteresse_iff (a : Anfragender) :
    auskunft a false = .keinRechtOhneInteresse ↔ a = .sonstige false := by
  cases a with
  | betroffen => simp [auskunft]
  | sonstige g => cases g <;> simp [auskunft]

/-- § 52 Abs 2: Inkognitoadoption; Wahleltern immer, das Wahlkind erst ab dem 14. Geburtstag, andere nie. -/
theorem inkognito_beispiele :
    inkognitoBerechtigt .wahleltern ⟨2026, 12, 9⟩ = true ∧
    inkognitoBerechtigt .andere ⟨2026, 12, 9⟩ = false ∧
    inkognitoBerechtigt (.wahlkind ⟨2000, 1, 1⟩) ⟨2026, 12, 9⟩ = true ∧
    inkognitoBerechtigt (.wahlkind ⟨2015, 6, 15⟩) ⟨2026, 12, 9⟩ = false := by
  decide

/-- § 52 Abs 2: Grenze: Am Tag vor dem 14. Geburtstag ist das Wahlkind nicht berechtigt, am 14. Geburtstag selbst schon (§ 903 Satz 1 ABGB). -/
theorem inkognito_wahlkind_grenze :
    inkognitoBerechtigt (.wahlkind ⟨2012, 3, 10⟩) ⟨2026, 3, 9⟩ = false ∧
    inkognitoBerechtigt (.wahlkind ⟨2012, 3, 10⟩) ⟨2026, 3, 10⟩ = true := by
  decide

/-- § 52 Abs 5, Geburt: Eintragung am 15. 3. 1926; nach der ersten Lesart ab 16. 3. 2026 aufgehoben, am 15. 3. 2026 nicht; nach der zweiten Lesart schon am 15. 3. 2026. -/
theorem aufhebung_grenze_geburt :
    eingeschraenkungAufgehoben .ablaufDesLetztenTages .geburt ⟨1926, 3, 15⟩ ⟨2026, 3, 15⟩ false = false ∧
    eingeschraenkungAufgehoben .ablaufDesLetztenTages .geburt ⟨1926, 3, 15⟩ ⟨2026, 3, 16⟩ false = true ∧
    eingeschraenkungAufgehoben .abDemJahrestag .geburt ⟨1926, 3, 15⟩ ⟨2026, 3, 15⟩ false = true ∧
    eingeschraenkungAufgehoben .abDemJahrestag .geburt ⟨1926, 3, 15⟩ ⟨2026, 3, 14⟩ false = false := by
  decide

/-- § 52 Abs 5, Tod (30 Jahre) und Ehe (75 Jahre): Grenze nach der ersten Lesart. -/
theorem aufhebung_grenze_tod_ehe :
    eingeschraenkungAufgehoben .ablaufDesLetztenTages .tod ⟨1996, 12, 9⟩ ⟨2026, 12, 9⟩ false = false ∧
    eingeschraenkungAufgehoben .ablaufDesLetztenTages .tod ⟨1996, 12, 9⟩ ⟨2026, 12, 10⟩ false = true ∧
    eingeschraenkungAufgehoben .ablaufDesLetztenTages .ehe ⟨1950, 6, 1⟩ ⟨2025, 6, 2⟩ false = true ∧
    eingeschraenkungAufgehoben .ablaufDesLetztenTages .ehe ⟨1950, 6, 1⟩ ⟨2025, 6, 1⟩ false = false := by
  decide

/-- § 52 Abs 5 Z 2: Bei einer Eheeintragung, die eine lebende Person betrifft, bleibt die Einschränkung auch nach 75 Jahren bestehen. -/
theorem aufhebung_ehe_lebend_bleibt (l : Lesart) (e h : Datum) :
    eingeschraenkungAufgehoben l .ehe e h true = false := by
  cases l <;> simp [eingeschraenkungAufgehoben]

/-- § 52 Abs 5 Z 1: Für die Geburt sieht der Wortlaut den Zusatz „lebende Person“ nicht vor: Die 100 Jahre genügen auch bei einer lebenden Person (nach dem Wortlaut; Rechtsprechung dazu: keine gefunden). -/
theorem aufhebung_geburt_auch_lebende (l : Lesart) (e h : Datum) (b : Bool) :
    eingeschraenkungAufgehoben l .geburt e h b = eingeschraenkungAufgehoben l .geburt e h false := by
  cases l <;> simp [eingeschraenkungAufgehoben]

/-- Die beiden Lesarten unterscheiden sich am Jahrestag der Eintragung (Spannung zwischen Wortlaut und § 902 Abs 2 ABGB). -/
theorem aufhebung_lesarten_unterscheiden_sich :
    eingeschraenkungAufgehoben .ablaufDesLetztenTages .geburt ⟨1926, 3, 15⟩ ⟨2026, 3, 15⟩ false ≠
    eingeschraenkungAufgehoben .abDemJahrestag .geburt ⟨1926, 3, 15⟩ ⟨2026, 3, 15⟩ false := by
  decide

/-- Wer nach der ersten Lesart aufgehoben hat, hat es auch nach der zweiten (nicht-trivial; für alle Eintragungen, Tage und Lebendstatus). -/
theorem erste_lesart_in_zweiter (art : Eintragung) (e h : Datum) (lebend : Bool)
    (hl : eingeschraenkungAufgehoben .ablaufDesLetztenTages art e h lebend = true) :
    eingeschraenkungAufgehoben .abDemJahrestag art e h lebend = true := by
  have key : ∀ a b : Datum, lt a b = true → le a b = true := by
    intro a b hab
    simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hab ⊢
    omega
  cases art <;> simp only [eingeschraenkungAufgehoben, Bool.and_eq_true, Bool.not_eq_true'] at hl ⊢
  · exact key _ _ hl
  · exact ⟨key _ _ hl.1, hl.2⟩
  · exact key _ _ hl

/-- § 54: Die Geburtsurkunde hat sechs Angaben; die Kurzfassung auf Antrag drei davon. -/
theorem geburtsurkunde_felder :
    geburtsurkundeFelder.length = 6 ∧ kurzfassungFelder.length = 3 := by
  decide

/-- § 54 Abs 2: Alle Angaben der Kurzfassung stehen in der Geburtsurkunde. -/
theorem kurzfassung_in_geburtsurkunde (f : Urkundenfeld) (h : f ∈ kurzfassungFelder) :
    f ∈ geburtsurkundeFelder := by
  cases f <;> simp_all [kurzfassungFelder, geburtsurkundeFelder]

/-- § 54 Abs 2 nach dem Wortlaut: Die Kurzfassung enthält weder die Namen der Eltern noch das Datum der Ausstellung noch den Standesbeamten, wohl aber das Geschlecht. -/
theorem kurzfassung_ohne_eltern :
    Urkundenfeld.namenEltern ∉ kurzfassungFelder ∧
    Urkundenfeld.ausstellungsdatum ∉ kurzfassungFelder ∧
    Urkundenfeld.namenStandesbeamter ∉ kurzfassungFelder ∧
    Urkundenfeld.geschlechtKind ∈ kurzfassungFelder := by
  decide

end AustrianLawLean.PStG.Urkunden
