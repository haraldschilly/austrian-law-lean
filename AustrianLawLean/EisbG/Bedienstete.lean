import AustrianLawLean.Grundlagen.Wertung

/-!
# Eisenbahnbedienstete: allgemeine Anordnungen, qualifizierte Tätigkeiten, Prüfer und Schulung (§§ 21a, 21c EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 21a (`NOR40228449`), § 21c (`NOR40228451`).

* **Allgemeine Anordnungen:** Das Unternehmen regelt das Verhalten und die Ausbildung seiner sicherheitsrelevanten Bediensteten. Die Anordnungen braucht die Behörde zu genehmigen, außer für bestimmte Anschlussbahnen; was schon durch Gesetz, Verordnung oder Unionsrecht geregelt ist, braucht keine Anordnung.
* **Register:** Auskunft auf begründete schriftliche Anfrage bekommen nur die im Gesetz Genannten.
* **Sachverständige Prüfer** werden für höchstens fünf Jahre bestellt.

## Rechtsprechung

Abfrage am 2. Jänner 2027, RIS-Rechtssätze zu den Normen `EisenbahnG 1957 §21a`, `§21c` (VwGH, VfGH) und `EisbG §…` (OGH).

* **Nur Anordnungen im Sinn des Abs 1 sind genehmigungsfähig** (VwGH 2010/03/0069, `ECLI:AT:VWGH:2011:2010030069.X01`): Sie müssen »sich im Rahmen bestehender Rechtsvorschriften halten«; daneben sind öffentliche Verkehrsinteressen zu prüfen (`anordnungGenehmigen`).
* **Dienstvorschrift, keine Arbeitnehmerschutzvorschrift** (OGH 10ObS2338/96p, `ECLI:AT:OGH0002:1996:RS0106716`, zum früheren § 21 Abs 3): Genehmigte allgemeine Anordnungen sind Dienstvorschriften ohne Verwaltungsstrafe. Nicht gerechnet.

Nicht übernommen: VwGH 2010/03/0097 (Zuständigkeit nach § 12, Begriff Eisenbahnverkehrsunternehmen) betrifft keine hier gerechnete Frage.

## Annahmen

* § 21c Abs 2: „begründet“ und „schriftlich“ sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10011302/p21c/abs1/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10011302/p21c/abs1/z1: Verordnungsermächtigung zu den Tätigkeitskategorien.
* @nicht-modelliert 10011302/p21c/abs1/z2: Verordnungsermächtigung zur Eignung.
* @nicht-modelliert 10011302/p21c/abs1/z3: Verordnungsermächtigung zu Schulungseinrichtungen.
* @nicht-modelliert 10011302/p21c/abs1/z4: Verordnungsermächtigung zur Dokumentation.
* @nicht-modelliert 10011302/p21c/abs1/z5: Verordnungsermächtigung zum Zeugnis.
* @nicht-modelliert 10011302/p21c/abs1/z6: Verordnungsermächtigung zur Bescheinigung.
* @nicht-modelliert 10011302/p21c/abs1/z7: Verordnungsermächtigung zu Zeitabständen der Überprüfung.
* @nicht-modelliert 10011302/p21c/abs1/z8: Verordnungsermächtigung zum Register.
* @nicht-modelliert 10011302/p21c/abs3/satz3: Führung und Veröffentlichung des Verzeichnisses der Prüfer, Behördenaufgabe.
* @nicht-modelliert 10011302/p21c/abs4/satz2: Führung und Veröffentlichung des Verzeichnisses der Schulungseinrichtungen, Behördenaufgabe.
* @nicht-modelliert 10011302/p21c/abs5: sinngemäße Anwendung des § 155a (Regeln für Schulungseinrichtungen), gehört zum 9. Teil.
* @nicht-modelliert 10011302/p21c/abs6: sinngemäße Anwendung des § 150a (Regeln für Prüfer), gehört zum 9. Teil.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21a, 21c EisbG: allgemeine Anordnungen, Registerauskunft, Prüferbestellung, Schulungseinrichtungen | `eisbg_anordnung_genehmigung_grenze`, `eisbg_pruefer_hoechstens_fuenf_jahre`

namespace AustrianLawLean.EisbG.Bedienstete

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Allgemeine Anordnungen (§ 21a) -/

/-- Die Art des Eisenbahnunternehmens, soweit § 21a danach unterscheidet. -/
inductive Anschlussart where
  /-- Ausschließlich Anschlussbahnen ohne Eigenbetrieb (Abs 2). -/
  | nurAnschlussbahnenOhneEigenbetrieb
  /-- Ausschließlich Anschlussbahnen mit Eigenbetrieb im Sinne des § 7 Z 2 (Abs 4). -/
  | nurAnschlussbahnenEigenbetriebParagraph7Z2
  /-- Jedes andere Eisenbahnunternehmen. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Was § 21a für das Verhalten und die Ausbildung verlangt. -/
inductive Anordnungspflicht where
  /-- Das Unternehmen regelt es durch allgemeine Anordnungen, die die Behörde genehmigen muss (Abs 1, 3). -/
  | regelnMitGenehmigung
  /-- Es regelt durch allgemeine Anordnungen, die keiner Genehmigung bedürfen (Abs 4). -/
  | regelnOhneGenehmigung
  /-- § 21a Abs 1 gilt für dieses Unternehmen nicht (Abs 2). -/
  | nichtVerpflichtet
  /-- Schon durch Unionsrecht, Bundesgesetz oder Verordnung geregelt: keine Anordnung nötig (Abs 5). -/
  | bereitsGeregelt
  deriving DecidableEq, Repr

/-- § 21a Abs 1 bis 5. `bereitsGeregelt`: Das Verhalten samt Ausbildung ist schon unmittelbar unionsrechtlich, bundesgesetzlich oder durch Verordnung geregelt.
    * @key 10011302/p21a/abs1
    * @key 10011302/p21a/abs2
    * @key 10011302/p21a/abs3
    * @key 10011302/p21a/abs4
    * @key 10011302/p21a/abs5 -/
def anordnungspflicht (art : Anschlussart) (bereitsGeregelt : Bool) : Anordnungspflicht :=
  if bereitsGeregelt then .bereitsGeregelt else
  match art with
  | .nurAnschlussbahnenOhneEigenbetrieb => .nichtVerpflichtet
  | .nurAnschlussbahnenEigenbetriebParagraph7Z2 => .regelnOhneGenehmigung
  | .sonstiges => .regelnMitGenehmigung

/-- **Genehmigungspflicht und ihre Ausnahmen:** Nur die genannten Anschlussbahnen sind ausgenommen, und Geregeltes braucht nichts Eigenes. -/
theorem eisbg_anordnung_genehmigung_grenze :
    anordnungspflicht .sonstiges false = .regelnMitGenehmigung ∧
    anordnungspflicht .nurAnschlussbahnenEigenbetriebParagraph7Z2 false = .regelnOhneGenehmigung ∧
    anordnungspflicht .nurAnschlussbahnenOhneEigenbetrieb false = .nichtVerpflichtet ∧
    anordnungspflicht .sonstiges true = .bereitsGeregelt := by decide

/-- § 21a Abs 3: Die Genehmigung ist zu erteilen, wenn öffentliche Verkehrsinteressen nicht entgegenstehen; stehen sie entgegen, ordnet der Satz nichts an. Genehmigungsfähig sind nur Anordnungen im Sinn des Abs 1, die sich im Rahmen der Rechtsvorschriften halten (VwGH 2010/03/0069). -/
def anordnungGenehmigen (anordnungImSinnDesAbs1 verkehrsinteressenStehenEntgegen : Wertung) : Wertung :=
  if anordnungImSinnDesAbs1 = .nein then .nein
  else if anordnungImSinnDesAbs1 = .ja && verkehrsinteressenStehenEntgegen = .nein then .ja else .offen

example : anordnungGenehmigen .ja .nein = .ja ∧ anordnungGenehmigen .ja .ja = .offen ∧ anordnungGenehmigen .ja .offen = .offen ∧
    anordnungGenehmigen .nein .nein = .nein ∧ anordnungGenehmigen .offen .nein = .offen := by decide

/-! ## Auskunft aus dem Register (§ 21c Abs 2) -/

/-- Wer nach Abs 2 Auskunft verlangt, mit den Bedingungen seiner Ziffer. -/
inductive Anfragender where
  /-- Z 1: die Behörde; Auskunft zur Wahrnehmung ihrer Aufgaben nach dem Eisenbahngesetz nötig. -/
  | behoerde (fuerAufgabenNoetig : Bool)
  /-- Z 2: ein eingetragener Bediensteter über sich selbst. -/
  | bediensteterSelbst (ueberDieEigenePerson : Bool)
  /-- Z 3: ein Eisenbahnunternehmen über einen Bediensteten, den es für eine durch Verordnung festgelegte Tätigkeit einsetzt oder einsetzen will. -/
  | unternehmen (einsatzInVerordnungstaetigkeit : Bool)
  /-- Z 4: die Sicherheitsuntersuchungsstelle zur Untersuchung eines Vorfalls über beteiligte Bedienstete, die solche Tätigkeiten ausgeübt haben. -/
  | untersuchungsstelle (beteiligtUndTaetigkeitAusgeuebt : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 21c Abs 2: Ist Auskunft zu erteilen? Nur auf begründete schriftliche Anfrage. `false` heißt: § 21c Abs 2 verlangt die Vorkehrung dafür nicht.
    * @key 10011302/p21c/abs2/satz1
    * @key 10011302/p21c/abs2/z1
    * @key 10011302/p21c/abs2/z2
    * @key 10011302/p21c/abs2/z3
    * @key 10011302/p21c/abs2/z4
    * @key 10011302/p21c/abs2/s1 -/
def registerauskunft (begruendetSchriftlich : Bool) (a : Anfragender) : Bool :=
  begruendetSchriftlich && match a with
    | .behoerde n => n
    | .bediensteterSelbst e => e
    | .unternehmen e => e
    | .untersuchungsstelle b => b
    | .sonstige => false

example : registerauskunft true (.behoerde true) = true ∧ registerauskunft true (.behoerde false) = false ∧
    registerauskunft true (.bediensteterSelbst true) = true ∧ registerauskunft true (.bediensteterSelbst false) = false ∧
    registerauskunft true (.unternehmen true) = true ∧ registerauskunft true (.unternehmen false) = false ∧
    registerauskunft true (.untersuchungsstelle true) = true ∧ registerauskunft true (.untersuchungsstelle false) = false ∧
    registerauskunft true .sonstige = false ∧ registerauskunft false (.behoerde true) = false := by decide

/-! ## Prüfer und Schulungseinrichtungen (§ 21c Abs 3 und 4) -/

/-- § 21c Abs 3 Satz 1: Ist die Bestellung als sachverständiger Prüfer so zulässig? Zuverlässige und besonders geeignete Personen, auf höchstens fünf Jahre.
    * @key 10011302/p21c/abs3/satz1 -/
def prueferBestellungZulaessig (zuverlaessig besondersGeeignet : Wertung) (monate : Nat) : Wertung :=
  if 60 < monate then .nein else und zuverlaessig besondersGeeignet

/-- § 21c Abs 3 Satz 2: Wiederbestellung ist ein- oder mehrmals zulässig; jede Bestellung hat wieder die Höchstdauer. `bisherige` zählt frühere Bestellungen und ändert nichts.
    * @key 10011302/p21c/abs3/satz2 -/
def wiederbestellungZulaessig (bisherigeBestellungen : Nat) (zuverlaessig besondersGeeignet : Wertung) (monate : Nat) : Wertung :=
  if bisherigeBestellungen = 0 then .offen else prueferBestellungZulaessig zuverlaessig besondersGeeignet monate

/-- **Höchstens fünf Jahre:** 60 Monate gehen, 61 nicht, auch nicht bei wiederholter Bestellung. -/
theorem eisbg_pruefer_hoechstens_fuenf_jahre :
    prueferBestellungZulaessig .ja .ja 60 = .ja ∧ prueferBestellungZulaessig .ja .ja 61 = .nein ∧
    prueferBestellungZulaessig .nein .ja 12 = .nein ∧ prueferBestellungZulaessig .offen .ja 12 = .offen ∧
    wiederbestellungZulaessig 3 .ja .ja 60 = .ja ∧ wiederbestellungZulaessig 3 .ja .ja 61 = .nein ∧
    wiederbestellungZulaessig 0 .ja .ja 12 = .offen ∧ wiederbestellungZulaessig 1 .ja .nein 12 = .nein := by decide

/-- § 21c Abs 4 Satz 1: Der Betrieb einer Schulungseinrichtung für die verordneten Kategorien braucht die Genehmigung; sie ist zu erteilen, wenn Personal, Methode, Inhalt, Unterlagen und Einrichtungen die Eignung gewährleisten.
    * @key 10011302/p21c/abs4/satz1 -/
def schulungseinrichtungGenehmigungZuErteilen (personal methode inhalt unterlagen einrichtungen : Wertung) : Wertung :=
  if und personal (und methode (und inhalt (und unterlagen einrichtungen))) = .ja then .ja else .offen

example : schulungseinrichtungGenehmigungZuErteilen .ja .ja .ja .ja .ja = .ja ∧
    schulungseinrichtungGenehmigungZuErteilen .nein .ja .ja .ja .ja = .offen ∧ schulungseinrichtungGenehmigungZuErteilen .ja .nein .ja .ja .ja = .offen ∧
    schulungseinrichtungGenehmigungZuErteilen .ja .ja .nein .ja .ja = .offen ∧ schulungseinrichtungGenehmigungZuErteilen .ja .ja .ja .nein .ja = .offen ∧
    schulungseinrichtungGenehmigungZuErteilen .ja .ja .ja .ja .nein = .offen := by decide

end AustrianLawLean.EisbG.Bedienstete
