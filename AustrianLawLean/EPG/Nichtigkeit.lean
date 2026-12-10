import AustrianLawLean.EPG.Begruendung

/-!
# Nichtigkeit der eingetragenen Partnerschaft und ihre Folgen (§§ 19, 42 EPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026. EPG § 19 (`NOR40270620`, in Kraft seit 1. August 2025),
§ 42 (`NOR40112743`). Eine zum 1. Jänner 2027 oder später kundgemachte Fassung gibt es im RIS nicht.

Zitate:
* **§ 19 Abs 1 EPG (Auszug):** „Eine eingetragene Partnerschaft ist nur in den Fällen nichtig, in denen dies in
  den folgenden Absätzen bestimmt ist. Niemand kann sich auf die Nichtigkeit einer eingetragenen Partnerschaft
  berufen, solange diese nicht durch gerichtliches Urteil für nichtig erklärt worden ist.“
* **§ 19 Abs 2 Z 1 EPG:** „Eine eingetragene Partnerschaft ist nichtig, wenn 1. ihre Begründung nicht in der
  durch § 6 Abs. 2 und 3 vorgeschriebenen Form stattgefunden hat; sie ist jedoch als von Anfang an gültig
  anzusehen, wenn beide eingetragenen Partner nach ihrer Begründung fünf Jahre oder, falls einer von ihnen
  vorher verstorben ist, bis zu dessen Tod, jedoch mindestens drei Jahre, als eingetragene Partner miteinander
  gelebt haben, es sei denn, dass bei Ablauf der fünf Jahre oder zur Zeit des Todes des einen Teils die
  Nichtigkeitsklage erhoben ist;“
* **§ 19 Abs 2 Z 2 EPG:** „ein eingetragener Partner bei Begründung der eingetragenen Partnerschaft nicht
  partnerschaftsfähig war; die eingetragene Partnerschaft ist jedoch als von Anfang an gültig anzusehen, wenn er
  nach Erlangen dieser Fähigkeit zu erkennen gibt, die eingetragene Partnerschaft fortsetzen zu wollen;“
* **§ 19 Abs 2 Z 3 und 4 EPG:** „3. ein eingetragener Partner zur Zeit ihrer Begründung mit einer dritten Person
  in gültiger Ehe oder in gültiger eingetragener Partnerschaft lebte; 4. sie den Verboten des § 5 Abs. 1 Z 3
  zuwider zwischen Verwandten begründet worden ist, oder“
* **§ 19 Abs 2 Z 5 EPG:** „sie ausschließlich oder vorwiegend zu dem Zweck begründet worden ist, dem einen
  eingetragenen Partner die Führung des Namens des anderen oder den Erwerb der Staatsangehörigkeit des anderen
  zu ermöglichen, ohne dass die partnerschaftliche Lebensgemeinschaft begründet werden soll; sie ist jedoch als
  von Anfang an gültig anzusehen, wenn beide eingetragenen Partner nach ihrer Begründung fünf Jahre oder, falls
  einer von ihnen vorher verstorben ist, bis zu dessen Tod, jedoch mindestens drei Jahre, als eingetragene
  Partner miteinander gelebt haben, es sei denn, dass bei Ablauf der fünf Jahre oder zur Zeit des Todes des
  einen Teils die Nichtigkeitsklage erhoben ist.“
* **§ 19 Abs 3 EPG:** „Die Nichtigkeit kann jeder eingetragene Partner oder die Staatsanwaltschaft, im Fall des
  Abs. 2 Z 3 auch der frühere Ehegatte oder eingetragene Partner, durch Klage geltend machen. Ist die
  eingetragene Partnerschaft aufgelöst, so kann nur die Staatsanwaltschaft die Nichtigkeitsklage erheben. Sind
  beide eingetragenen Partner verstorben, so kann eine Nichtigkeitsklage nicht mehr erhoben werden.“
* **§ 42 Abs 1 EPG:** „Wird die eingetragene Partnerschaft für nichtig erklärt, so fallen alle ihre Wirkungen auf
  die persönlichen Verhältnisse der eingetragenen Partner zum Zeitpunkt der Begründung der eingetragenen
  Partnerschaft weg.“
* **§ 42 Abs 2 EPG:** „Hat auch nur einer der eingetragenen Partner die Nichtigkeit der eingetragenen
  Partnerschaft bei deren Begründung nicht gekannt, so finden auf ihr Verhältnis in vermögensrechtlicher
  Beziehung die im Fall der gerichtlichen Auflösung geltenden Vorschriften entsprechende Anwendung. Dabei ist
  ein eingetragener Partner, dem die Nichtigkeit der eingetragenen Partnerschaft bei der Begründung bekannt war,
  wie ein für schuldig erklärter Teil zu behandeln.“
* **§ 42 Abs 3 EPG:** „Ein eingetragener Partner, dem die Nichtigkeit der eingetragenen Partnerschaft bei der
  Begründung nicht bekannt war, kann binnen sechs Monaten, nachdem die eingetragene Partnerschaft rechtskräftig
  für nichtig erklärt wurde, dem anderen Teil erklären, dass es für ihr Verhältnis in vermögensrechtlicher
  Beziehung bei den Folgen der Nichtigkeit bleiben solle. Gibt er eine solche Erklärung ab, so findet Abs. 2 keine
  Anwendung.“
* **§ 42 Abs 4 EPG:** „Im Fall des Abs. 2 ist für den Unterhaltsanspruch nach § 21 Abs. 1 nicht ausschlaggebend,
  welcher eingetragene Partner die Nichtigkeitsklage erhoben hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EPG §19"` und `"EPG §5"` (beim Gericht `Justiz`): keine Treffer. Zu § 42 wurde nicht eigens
abgefragt (Folge des § 19, dort ohne Treffer).

## Befunde

* **Fünf Jahre heilen den Formmangel und die Scheinpartnerschaft, die Doppelbindung nie
  (`heilung_nur_bei_drei_gruenden`):** Nach dem Wortlaut gibt es eine Heilung nur bei Formmangel (§ 19 Abs 2 Z 1),
  fehlender Partnerschaftsfähigkeit (Z 2, durch die Erklärung, fortsetzen zu wollen) und Scheinpartnerschaft
  (Z 5). Bei Doppelbindung (Z 3) und Verwandtenverbot (Z 4) steht keine Heilung im Gesetz.
* **Ohne Urteil keine Nichtigkeit (`ohne_urteil_wirksam`):** Eine nichtige Partnerschaft wirkt bis zum Urteil
  weiter, auch wenn der Grund vorliegt; nach Heilung ist sie von Anfang an gültig (`geheilt_nie_nichtig`).
* **Nach der Auflösung nur die Staatsanwaltschaft (`nach_aufloesung_nur_staatsanwaltschaft`):** Ist die
  Partnerschaft aufgelöst (auch durch Tod eines Partners, § 13 Abs 1), kann nur die Staatsanwaltschaft klagen;
  der frühere Ehegatte nur bei Doppelbindung und nur, solange die Partnerschaft nicht aufgelöst ist
  (`frueherer_nur_bei_doppelbindung`).
* **Vermögensrechtlich wie bei der Auflösung (`vermoegensfolge_*`):** Wusste auch nur einer nichts von der
  Nichtigkeit, gelten die Auflösungsvorschriften, und wer es wusste, gilt als schuldig; wussten es beide, bleibt
  es bei den Folgen der Nichtigkeit. Der Unkundige kann binnen sechs Monaten nach Rechtskraft erklären, dass es
  bei den Folgen der Nichtigkeit bleibt (`erklaerung_beendet_auflosungsregeln`).

**Annahmen:** (1) Jahre des Zusammenlebens sind vollendete Jahre; „fünf Jahre“ heißt `5 ≤ Jahre` (das ist
genau: mindestens fünf Jahre sind mindestens fünf vollendete Jahre). (2) Die Sechsmonatsfrist des § 42 Abs 3
endet nach **Lesart** mit dem Tag des sechsten Monats, der dem Tag der Rechtskraft entspricht (wie § 902 Abs 2
ABGB); das EPG ordnet das nicht an, eine Rechtsprechung dazu wurde nicht gefunden (Grundlage:
`Grundlagen.Datum.plusMonate`, mit Klemmung am Monatsende). (3) Die Wertungen (war der Partner
partnerschaftsunfähig, wurde die Partnerschaft nur zum Zweck des Namens oder der Staatsangehörigkeit
begründet) sind Parameter.

## Spannungen

### Der Verweis in § 19 Abs 2 Z 4 geht ins Leere
**Art:** Novelle

**Wortlaut:** § 19 Abs 2 Z 4 EPG „sie den Verboten des § 5 Abs. 1 Z 3 zuwider zwischen Verwandten begründet
worden ist“ (`NOR40270620`). § 5 Abs 1 hat seit 1. August 2025 nur noch die Ziffern 1 und 2 (`NOR40270619`);
die Verwandtenverbote stehen in Z 2, Z 3 gibt es nicht. Für Partnerschaften, die vor dem 1. August 2025 begründet
wurden, bleibt die Fassung vor dem EPaRÄG 2025 mit ihrer Z 3 anzuwenden (§ 45 Abs 5 Z 2, `NOR40270621`); der Verweis
geht daher nur bei Partnerschaften ins Leere, die seit 1. August 2025 begründet wurden.

**Materialien:** ErläutRV 97 BlgNR 28. GP (Parlament, Regierungsvorlage zum EPaRÄG 2025), Besonderer Teil, zu
§ 5 Abs. 1 EPG: „Die vorgeschlagene Z 1 entspricht unverändert der geltenden Z 2. Z 2 des Entwurfs entspricht der
geltenden Z 3, ergänzt um das Verbot der Begründung der eingetragenen Partnerschaft zwischen Verwandten bis zum
vierten Grad der Seitenlinie sowie zwischen Verwandten des Adoptivkinds bis zum vierten Grad der Seitenlinie und
dem Adoptivelternteil“. Zu § 19 steht dort nur „Zu § 19 Abs. 3 EPG“ (Klagebefugnis der Staatsanwaltschaft bei
fehlender Partnerschaftsfähigkeit); zu § 19 Abs. 2 Z 4 sagen die Erläuterungen nichts. Auch Art 2 des
EPaRÄG 2025 (BGBl. I Nr. 46/2025) ändert § 19 nur in Abs. 3, und § 45 Abs 5 Z 1 nennt nur § 5 Abs 1 und
§ 19 Abs 3. Der Ausschussbericht (AB 147 BlgNR 28. GP) wiederholt diese Erläuterungen unverändert. Der Verweis in § 19 Abs 2 Z 4 auf die alte Z 3 wurde nicht angepasst.
Ein Berichtigungshinweis im BGBl. liegt nicht vor (Kundmachung BGBl. I Nr. 46/2025 vom 24. Juli 2025
enthält nur die zwei Artikel). Parallele im Ehegesetz: § 25 EheG „Eine Ehe ist nichtig, wenn sie dem Verbot des § 6
zuwider zwischen Blutsverwandten geschlossen ist“ (`NOR12024743`) verweist auf § 6 (Verwandtenverbot), nicht auf das
Adoptionsverbot des § 10, dessen Verletzung dort nicht zur Nichtigkeit führt (§ 20 EheG, `NOR12024733`: „Eine Ehe ist nur in den Fällen nichtig, in denen dies in den §§ 21 bis 25 dieses Gesetzes bestimmt ist.“); das EPG kennt für beide Verbote nur
den einen § 5 Abs 1 Z 2. Ob § 19 Abs 2 Z 4 EPG über Verwandte hinaus auch das Adoptionsverbot erfasst, ist damit
weiter offen (Issue #166, teilweise geklärt: die Materialien zeigen, dass die Verweisziffer auf die frühere Z 3
zurückgeht, die damals schon Verwandte in gerader Linie, Geschwister und Adoption in einer Ziffer zusammenfasste;
eine ausdrückliche Aussage des Gesetzgebers oder eine Rechtsprechung zur Nichtigkeit fehlt). Ob
ein Redaktionsversehen vorliegt, sagen die Materialien nicht („Redaktionsversehen“ nennen sie nur für § 45 Abs. 3 und 4).

**Modell:** `Grund.verwandtschaft` meint das Verwandten- und Adoptionsverbot des geltenden § 5 Abs 1 Z 2 bzw.
bei vor dem 1. August 2025 begründeten Partnerschaften des damaligen Z 3. Das ist eine Lesart, der Wortlaut
verweist auf eine nicht mehr vorhandene Ziffer. Ob dem Gesetz nach auch das Adoptionsverbot gemeint ist
(„zwischen Verwandten“), entscheidet der Wortlaut nicht.

## Nicht modelliert

* Die Berufung Dritter auf die Nichtigkeit (§ 19 Abs 1 Satz 3), die Klageparteien (Abs 4), die ausländische
  Entscheidung (Abs 5), das Nichtigkeitsverfahren.
* Der Wegfall der persönlichen Wirkungen zum Zeitpunkt der Begründung (§ 42 Abs 1) als Rechtsfolge im Einzelnen.
* Die Ausgestaltung des Auflösungsrechts im Einzelnen (Unterhalt: `EPG.Unterhalt`; Aufteilung:
  `EPG.Aufteilung`) und § 42 Abs 4 (der Unterhaltsanspruch nach § 21 Abs 1 hängt nicht davon ab, wer die
  Nichtigkeitsklage erhoben hat).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EPG.Nichtigkeit

open Grundlagen

/-! ## Nichtigkeitsgründe und Heilung (§ 19 Abs 1 und 2) -/

/-- Die Nichtigkeitsgründe des § 19 Abs 2 EPG. -/
inductive Grund where
  /-- Z 1: Form nach § 6 Abs 2 und 3 nicht eingehalten. -/
  | formmangel
  /-- Z 2: Ein Partner war bei der Begründung nicht partnerschaftsfähig. -/
  | nichtPartnerschaftsfaehig
  /-- Z 3: Ein Partner lebte mit einer dritten Person in gültiger Ehe oder eingetragener Partnerschaft. -/
  | doppelbindung
  /-- Z 4: Verwandtenverbot verletzt (Lesart: der geltende § 5 Abs 1 Z 2, siehe Spannungen). -/
  | verwandtschaft
  /-- Z 5: Zweck des Namens oder der Staatsangehörigkeit, ohne dass die Lebensgemeinschaft begründet werden
      soll. -/
  | scheinpartnerschaft
  deriving DecidableEq, Repr

/-- Die Umstände, die eine Heilung nach § 19 Abs 2 Z 1, 2 und 5 bewirken. -/
structure Lage where
  /-- Vollendete Jahre, die beide nach der Begründung als eingetragene Partner miteinander gelebt haben
      (ist einer vorher verstorben: bis zu dessen Tod). -/
  jahreGelebt : Nat
  /-- Einer der Partner ist verstorben. -/
  einerVerstorben : Bool
  /-- Bei Ablauf der fünf Jahre oder zur Zeit des Todes ist die Nichtigkeitsklage schon erhoben. -/
  klageErhoben : Bool
  /-- Der früher Partnerschaftsunfähige hat nach Erlangen der Fähigkeit zu erkennen gegeben, die
      Partnerschaft fortsetzen zu wollen (Z 2). -/
  fortsetzungErklaert : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Z 1, 2 und 5: Ist die Partnerschaft als von Anfang an gültig anzusehen? Z 1 und Z 5:
    mindestens fünf Jahre (bei Tod eines Partners bis zu dessen Tod mindestens drei Jahre) und keine Klage
    bei Ablauf der fünf Jahre oder zur Zeit des Todes; Z 2: Erklärung, fortsetzen zu wollen; Z 3 und Z 4:
    das Gesetz sieht keine Heilung vor. -/
def geheilt (g : Grund) (l : Lage) : Bool :=
  match g with
  | .formmangel | .scheinpartnerschaft =>
    !l.klageErhoben && (decide (5 ≤ l.jahreGelebt) || (l.einerVerstorben && decide (3 ≤ l.jahreGelebt)))
  | .nichtPartnerschaftsfaehig => l.fortsetzungErklaert
  | .doppelbindung | .verwandtschaft => false

/-- Wie die Partnerschaft bei einem Nichtigkeitsgrund dasteht. -/
inductive Status where
  /-- Als von Anfang an gültig anzusehen (geheilt). -/
  | gueltigGeheilt
  /-- Der Grund liegt vor, es gibt aber kein Urteil: niemand kann sich auf die Nichtigkeit berufen
      (§ 19 Abs 1 Satz 2). -/
  | nichtigAberWirksam
  /-- Durch gerichtliches Urteil für nichtig erklärt. -/
  | nichtigErklaert
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Satz 2 mit Abs 2: Status bei vorliegendem Grund `g`; `urteil`: die Partnerschaft ist durch
    gerichtliches Urteil für nichtig erklärt. -/
def status (g : Grund) (l : Lage) (urteil : Bool) : Status :=
  if geheilt g l then .gueltigGeheilt
  else if urteil then .nichtigErklaert
  else .nichtigAberWirksam

/-- Befund: Eine Heilung gibt es nur bei Formmangel, fehlender Partnerschaftsfähigkeit und
    Scheinpartnerschaft; bei Doppelbindung und Verwandtenverbot nie, in welcher Lage auch immer. -/
theorem heilung_nur_bei_drei_gruenden (g : Grund) (l : Lage) (h : geheilt g l = true) :
    g = .formmangel ∨ g = .nichtPartnerschaftsfaehig ∨ g = .scheinpartnerschaft := by
  cases g <;> simp_all [geheilt]

/-- Befund: Ohne Urteil und ohne Heilung wirkt die Partnerschaft weiter (§ 19 Abs 1 Satz 2). -/
theorem ohne_urteil_wirksam (g : Grund) (l : Lage) (h : geheilt g l = false) :
    status g l false = .nichtigAberWirksam := by
  simp [status, h]

/-- Befund: Eine geheilte Partnerschaft ist nie nichtig, auch wenn ein Urteil beantragt wird
    (ausgewiesen: entfaltet `status`). -/
theorem geheilt_nie_nichtig (g : Grund) (l : Lage) (u : Bool) (h : geheilt g l = true) :
    status g l u = .gueltigGeheilt := by
  simp [status, h]

/-- Beispiele: Fünf Jahre heilen den Formmangel, vier nicht; stirbt einer nach drei Jahren, genügt das;
    erhobene Klage verhindert die Heilung; Doppelbindung ist auch nach 30 Jahren nicht geheilt. -/
example :
    geheilt .formmangel ⟨5, false, false, false⟩ = true ∧
    geheilt .formmangel ⟨4, false, false, false⟩ = false ∧
    geheilt .formmangel ⟨3, true, false, false⟩ = true ∧
    geheilt .formmangel ⟨2, true, false, false⟩ = false ∧
    geheilt .scheinpartnerschaft ⟨6, false, true, false⟩ = false ∧
    geheilt .nichtPartnerschaftsfaehig ⟨0, false, false, true⟩ = true ∧
    geheilt .doppelbindung ⟨30, false, false, true⟩ = false ∧
    status .verwandtschaft ⟨30, false, false, true⟩ true = .nichtigErklaert := by
  decide

/-! ## Wer klagen kann (§ 19 Abs 3) -/

/-- Wer eine Nichtigkeitsklage erheben will. -/
inductive Klaeger where
  /-- Einer der eingetragenen Partner. -/
  | partner
  /-- Die Staatsanwaltschaft. -/
  | staatsanwaltschaft
  /-- Der frühere Ehegatte oder eingetragene Partner eines der beiden. -/
  | fruehererEhegatteOderPartner
  deriving DecidableEq, Repr

/-- § 19 Abs 3: Klageberechtigung. `aufgeloest`: die Partnerschaft ist aufgelöst; `beideVerstorben`: beide
    Partner sind verstorben. -/
def klageberechtigt (g : Grund) (aufgeloest beideVerstorben : Bool) (k : Klaeger) : Bool :=
  if beideVerstorben then false
  else if aufgeloest then k == .staatsanwaltschaft
  else match k with
    | .partner => true
    | .staatsanwaltschaft => true
    | .fruehererEhegatteOderPartner => g == .doppelbindung

/-- Befund (§ 19 Abs 3 Satz 2): Ist die Partnerschaft aufgelöst, kann nur die Staatsanwaltschaft klagen,
    wenn nicht beide Partner verstorben sind. -/
theorem nach_aufloesung_nur_staatsanwaltschaft (g : Grund) (k : Klaeger) (h : klageberechtigt g true false k = true) :
    k = .staatsanwaltschaft := by
  cases k <;> simp_all [klageberechtigt]

/-- Befund (§ 19 Abs 3 Satz 1): Der frühere Ehegatte oder Partner kann nur bei Doppelbindung (Z 3) klagen. -/
theorem frueherer_nur_bei_doppelbindung (g : Grund) (a b : Bool)
    (h : klageberechtigt g a b .fruehererEhegatteOderPartner = true) : g = .doppelbindung := by
  cases g <;> simp_all [klageberechtigt]

/-- Befund (§ 19 Abs 3 Satz 3): Sind beide Partner verstorben, kann niemand mehr klagen. -/
theorem beide_verstorben_niemand (g : Grund) (a : Bool) (k : Klaeger) :
    klageberechtigt g a true k = false := by
  simp [klageberechtigt]

/-- Beispiele: jeder Klägertyp, aufgelöst und nicht aufgelöst. -/
example :
    klageberechtigt .doppelbindung false false .fruehererEhegatteOderPartner = true ∧
    klageberechtigt .formmangel false false .fruehererEhegatteOderPartner = false ∧
    klageberechtigt .formmangel false false .partner = true ∧
    klageberechtigt .formmangel true false .partner = false ∧
    klageberechtigt .formmangel true false .staatsanwaltschaft = true ∧
    klageberechtigt .doppelbindung true false .fruehererEhegatteOderPartner = false ∧
    klageberechtigt .formmangel true true .staatsanwaltschaft = false := by
  decide

/-! ## Vermögensrechtliche Folgen (§ 42 Abs 2 und 3) -/

/-- Einer der beiden Partner. -/
inductive Partner where
  | a
  | b
  deriving DecidableEq, Repr

/-- Die vermögensrechtliche Folge der Nichtigerklärung. -/
inductive Vermoegensfolge where
  /-- Es bleibt bei den Folgen der Nichtigkeit; § 42 Abs 2 ist nicht anzuwenden. -/
  | nurNichtigkeitsfolgen
  /-- Die Vorschriften über die gerichtliche Auflösung gelten entsprechend; der angegebene Partner, dem die
      Nichtigkeit bei der Begründung bekannt war, wird wie ein für schuldig erklärter Teil behandelt
      (`none`: keiner kannte sie). -/
  | wieAufloesung (schuldig : Option Partner)
  deriving DecidableEq, Repr

/-- Ist die Erklärung nach § 42 Abs 3 rechtzeitig? Sie muss nach Eintritt der Rechtskraft und binnen sechs
    Monaten danach abgegeben sein (Lesart für das Fristende: `plusMonate`, siehe Annahmen) und von einem
    Partner stammen, dem die Nichtigkeit bei der Begründung nicht bekannt war. -/
def erklaerungRechtzeitig (kenntnis : Partner → Bool) (rechtskraft : Datum)
    (erklaerung : Option (Partner × Datum)) : Bool :=
  match erklaerung with
  | none => false
  | some (p, d) => !kenntnis p && Datum.le rechtskraft d && Datum.le d (rechtskraft.plusMonate 6)

/-- § 42 Abs 2 und 3: Die vermögensrechtliche Folge. `kenntnis p`: dem Partner `p` war die Nichtigkeit bei
    der Begründung bekannt; `rechtskraft`: Tag der Rechtskraft der Nichtigerklärung; `erklaerung`: Partner
    und Tag einer Erklärung, dass es bei den Folgen der Nichtigkeit bleiben soll. -/
def vermoegensfolge (kenntnis : Partner → Bool) (rechtskraft : Datum)
    (erklaerung : Option (Partner × Datum)) : Vermoegensfolge :=
  if kenntnis .a && kenntnis .b then .nurNichtigkeitsfolgen
  else if erklaerungRechtzeitig kenntnis rechtskraft erklaerung then .nurNichtigkeitsfolgen
  else .wieAufloesung (if kenntnis .a then some .a else if kenntnis .b then some .b else none)

/-- Befund: Eine rechtzeitige Erklärung des Unkundigen beendet die Anwendung der Auflösungsvorschriften
    (§ 42 Abs 3 Satz 2), eine verspätete nicht: Rechtskraft am 1. März 2027, Erklärung am 1. September 2027
    (sechs Monate) wirkt, am 2. September 2027 nicht mehr. -/
theorem erklaerung_beendet_auflosungsregeln :
    let k : Partner → Bool := fun p => p == .a
    vermoegensfolge k ⟨2027, 3, 1⟩ (some (.b, ⟨2027, 9, 1⟩)) = .nurNichtigkeitsfolgen ∧
    vermoegensfolge k ⟨2027, 3, 1⟩ (some (.b, ⟨2027, 9, 2⟩)) = .wieAufloesung (some .a) ∧
    vermoegensfolge k ⟨2027, 3, 1⟩ (some (.b, ⟨2027, 2, 28⟩)) = .wieAufloesung (some .a) ∧
    vermoegensfolge k ⟨2027, 3, 1⟩ none = .wieAufloesung (some .a) := by
  decide

/-- Befund: Wussten beide von der Nichtigkeit, bleibt es bei den Folgen der Nichtigkeit; kannte keiner sie,
    gelten die Auflösungsvorschriften und keiner gilt als schuldig. -/
theorem vermoegensfolge_beide_oder_keiner (r : Datum) (e : Option (Partner × Datum)) :
    vermoegensfolge (fun _ => true) r e = .nurNichtigkeitsfolgen ∧
    vermoegensfolge (fun _ => false) r none = .wieAufloesung none := by
  simp [vermoegensfolge, erklaerungRechtzeitig]

/-- Befund: Wusste genau ein Partner von der Nichtigkeit, gilt er ohne Erklärung als schuldig. -/
theorem vermoegensfolge_einer_schuldig (r : Datum) :
    vermoegensfolge (fun p => p == .b) r none = .wieAufloesung (some .b) := by
  simp [vermoegensfolge, erklaerungRechtzeitig]

end AustrianLawLean.EPG.Nichtigkeit
