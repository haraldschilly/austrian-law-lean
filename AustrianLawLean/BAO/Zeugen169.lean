import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Schenkungsmeldung
import AustrianLawLean.BAO.Fristen

/-!
# Zeugen (§§ 169 bis 176 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 169 (`NOR12043943`), § 170 (`NOR40271084`), § 171
(`NOR40205346`), § 172 (`NOR12043946`), § 173 (`NOR12043947`), § 174 (`NOR12043948`), § 175 (`NOR12043702`), § 176 (`NOR12043950`),
Gesetzesnummer `10003940`.

Zitate:
* **§ 169:** „Soweit sich aus diesem Bundesgesetz nicht anderes ergibt, ist jedermann verpflichtet, vor den Abgabenbehörden als Zeuge über
  alle ihm bekannten, für ein Abgabenverfahren maßgebenden Tatsachen auszusagen.“
* **§ 170 Z 2:** „Geistliche darüber, was ihnen in der Beichte oder sonst unter dem Siegel geistlicher Amtsverschwiegenheit zur Kenntnis
  gelangt ist;“
* **§ 171 Abs 1 lit a:** „wenn er ein Angehöriger (§ 25) des Abgabepflichtigen ist;“
* **§ 171 Abs 2:** „Die zur berufsmäßigen Parteienvertretung befugten Personen und ihre Angestellten können die Zeugenaussage auch darüber
  verweigern, was ihnen in ihrer Eigenschaft als Vertreter der Partei über diese zur Kenntnis gelangt ist.“
* **§ 171 Abs 3:** „Will ein Zeuge die Aussage verweigern, so hat er die Gründe seiner Weigerung glaubhaft zu machen.“
* **§ 176 Abs 2:** „Der Anspruch gemäß Abs. 1 ist bei sonstigem Verlust binnen zwei Wochen nach der Vernehmung oder dem Termin, zu welchem
  der Zeuge vorgeladen war, an welchem er aber ohne sein Verschulden nicht vernommen worden ist, mündlich oder schriftlich bei der
  Abgabenbehörde geltend zu machen, welche die Vernehmung durchgeführt oder den Zeugen vorgeladen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §171"` abgefragt (neun Treffer), alle gelesen; zu den §§ 169, 170 und 172 bis 176 nicht abgefragt.
Zur Würdigung der Entschlagung: 85/13/0041 betraf die tatsächliche Weigerung einer Ehegattin, die sich auf die berufliche
Verschwiegenheit ihres Mannes berief; die Behörde darf daraus keine Schlüsse ziehen. 88/13/0195 sagt nur nebenbei zu einem gedachten
Fall, die Behörde hätte den Sohn vernehmen oder eine allfällige Entschlagung würdigen können. Ausgewählt:

* **VwGH 85/14/0007** (`ECLI:AT:VWGH:1986:1985140007.X04`): »Das ärztliche Berufsgeheimnis ist auch zu beachten, wenn es um die eigene Abgabenpflicht des Arztes geht«.
* **VwGH 88/13/0195** (`ECLI:AT:VWGH:1991:1988130195.X01`): »Es steht der Abgabenbehörde frei, den Sohn eines Steuerpflichtigen als Zeugen einzuvernehmen bzw eine allfällige Entschlagung gemäß § 171 BAO der freien Beweiswürdigung zu unterziehen.«
* **VwGH 85/13/0041** (`ECLI:AT:VWGH:1989:1985130041.X06`): »Die AbgBeh darf aber aus dieser Auskunftsverweigerung keine Schlüsse im Rahmen ihrer Beweiswürdigung ziehen.«


* **VfGH B689/70** (`ECLI:AT:VFGH:1972:B689.1972`): »die zur berufsmäßigen Parteienvertretung befugten Personen hinsichtlich von Tatsachen, die ihnen in ihrer Eigenschaft als Vertreter der Partei über diese zur Kenntnis gelangt sind, nicht verpflichtet sind, Schriftstücke, Urkunden und die einschlägigen Stellen ihrer Geschäftsbücher der Abgabenbehörde zur Einsicht vorzulegen.«

VfGH zu § 171 abgefragt (drei Treffer), zu den übrigen Paragraphen nicht. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

Keine belegte Spannung in diesem Modul.

## Befunde

* **Befund:** Die BAO kennt kein Vernehmungsverbot für Beschuldigte oder Nebenbeteiligte; das Finanzstrafverfahren regelt das anders
  (`FinStrG.Zeugen`).
* **Befund:** Angehörige des Abgabepflichtigen dürfen die ganze Aussage verweigern, die Gefahr der Verfolgung berechtigt nur zum
  Schweigen auf einzelne Fragen (`bao_angehoerige_ganz`).

**Annahmen:** ‚glaubhaft‘, ‚unbedingt erforderlich‘, ‚Gefahr im Verzug‘, ‚entschuldbar‘ und ‚geringfügig‘ sind Wertungen. Angehörige
nach § 25 über `BAO.Schenkungsmeldung.angehoerig`; eine beendete Lebensgemeinschaft ist nicht darstellbar. § 170 Z 3 gilt in der
heutigen Fassung seit 1. September 2025, für frühere Zeiten bleibt die geänderte Frage offen. § 171 ist nur in der Fassung seit
1. Juli 2018 gerechnet. § 323c unterbrach nur Fristen im
Rechtsmittelverfahren.

## Nicht modelliert

* Die Vorladung (§ 91), Zwangsstrafen, der Umfang der Zeugengebühren (Gebührenanspruchsgesetz), die Eidesablegung nach dem Gesetz vom
  3. Mai 1868.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 169–176 BAO (Zeugen) | `bao_angehoerige_ganz`, `bao_zeugen_beispiele`, `bao_vorlage_zeuge`, `bao_zeugengebuehr_frist`, `bao_zeugengebuehr_freie_tage`

namespace AustrianLawLean.BAO.Zeugen169

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.BAO.Schenkungsmeldung (Beziehung angehoerig)

/-! ## Zeugnispflicht und Vernehmungsverbote -/

/-- Umstände zu den Vernehmungsverboten des § 170. -/
structure Person where
  /-- Zur Mitteilung der Wahrnehmungen unfähig oder zur Zeit, auf die sich die Aussage beziehen soll, zur Wahrnehmung unfähig. -/
  unfaehig : Wertung
  /-- Geistliche Person und die Frage betrifft das Beichtgeheimnis oder das Siegel geistlicher Amtsverschwiegenheit. -/
  geistlichesGeheimnis : Bool
  /-- Organ einer Gebietskörperschaft, das durch die Aussage Geheimhaltungspflichten verletzen würde. -/
  geheimhaltungVerletzt : Bool
  /-- Von der Geheimhaltungspflicht entbunden. -/
  entbunden : Bool
  /-- Die Aussage liegt vor dem 1. September 2025 (frühere Fassung der Z 3: Amtsgeheimnis). -/
  vorSeptember2025 : Bool
  deriving DecidableEq, Repr

/-- § 170: Darf die Person nicht vernommen werden? Unfähigkeit, Beichtgeheimnis oder verletzte Geheimhaltungspflicht eines Organs ohne
    Entbindung.
    @key p170/t1/satz1, p170/z1, p170/z2, p170/z3 -/
def vernehmungsverbot (p : Person) : Wertung :=
  Wertung.oder p.unfaehig
    (Wertung.oder (Wertung.ofBool p.geistlichesGeheimnis)
      (if p.geheimhaltungVerletzt && !p.entbunden then (if p.vorSeptember2025 then .offen else .ja) else .nein))

/-- § 169: Muss die Person zu einer bestimmten Frage aussagen? Jedermann, soweit zu ihr kein Verbot (§ 170) und kein genutztes
    Verweigerungsrecht (§ 171) besteht.
    @key p169/t1 -/
def aussagePflichtZurFrage (verbot verweigerungsrecht : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht verbot) (Wertung.nicht verweigerungsrecht)

/-! ## Verweigerungsrechte -/

/-- Die Lage zu einem Verweigerungsrecht. -/
structure Lage where
  /-- Verhältnis des Zeugen zum Abgabepflichtigen (§ 25). -/
  beziehungZumPflichtigen : Beziehung
  /-- Die Frage brächte dem Zeugen, Angehörigen, seiner Obsorgeperson, seinem gesetzlichen Vertreter oder einer vertretenen Person die
      Gefahr einer gerichtlichen oder abgaben- oder finanzstrafbehördlichen Verfolgung. -/
  verfolgungsgefahr : Wertung
  /-- Die Antwort verletzte eine gesetzlich anerkannte Verschwiegenheitspflicht. -/
  verschwiegenheitspflicht : Bool
  /-- Gültig entbunden. -/
  entbunden : Bool
  /-- Die Antwort offenbarte ein Kunst-, Betriebs- oder Geschäftsgeheimnis. -/
  berufsGeheimnis : Wertung
  /-- Zur berufsmäßigen Parteienvertretung befugte Person oder ihre angestellte Person. -/
  parteienvertreter : Bool
  /-- Das Wissen stammt aus der Vertretung der Partei. -/
  ausVertretung : Bool
  /-- Die Gründe der Weigerung sind glaubhaft gemacht. -/
  glaubhaft : Wertung
  deriving DecidableEq, Repr

/-- § 171 Abs 1 lit a: Angehörige des Abgabepflichtigen dürfen die Aussage überhaupt verweigern.
    @key p171/abs1/lita -/
def ganzeAussage (l : Lage) : Bool := angehoerig l.beziehungZumPflichtigen

/-- § 171 Abs 1 lit c: Verschwiegenheitspflicht ohne Entbindung oder Geschäftsgeheimnis.
    @key p171/abs1/litc -/
def litC (l : Lage) : Wertung := Wertung.oder (Wertung.ofBool (l.verschwiegenheitspflicht && !l.entbunden)) l.berufsGeheimnis

/-- § 171 Abs 1 und 2: Besteht ein Verweigerungsrecht zu dieser Frage? Verlangt die Glaubhaftmachung der Gründe (Abs 3).
    @key p171/abs1/satz1, p171/abs1/litb, p171/abs2, p171/abs3 -/
def verweigerung (l : Lage) : Wertung :=
  Wertung.und
    (Wertung.oder (Wertung.ofBool (ganzeAussage l))
      (Wertung.oder l.verfolgungsgefahr
        (Wertung.oder (litC l) (Wertung.ofBool (l.parteienvertreter && l.ausVertretung)))))
    l.glaubhaft

/-! ## Vorlagepflichten, schriftliche Aussage, Versäumnis -/

/-- § 172 Abs 1: Muss ein aussagepflichtiger Zeuge Schriftstücke, Urkunden und Buchstellen vorlegen? Auf Verlangen und bei bestimmt
    bezeichneten Tatsachen.
    @key p172/abs1 -/
def vorlagePflicht (aussagepflichtig verlangt tatsachenBestimmtBezeichnet : Bool) : Bool :=
  aussagepflichtig && verlangt && tatsachenBestimmtBezeichnet

/-- § 172 Abs 2 Satz 1: Muss ein Zeuge Wertsachen vorlegen, die er für den Abgabepflichtigen verwahrt? Nur bei unbedingter
    Erforderlichkeit oder Gefahr im Verzug.
    @key p172/abs2/satz1 -/
def wertsachenVorlage (aussagepflichtig verwahrtFuerPflichtigen : Bool) (unbedingtErforderlich gefahrImVerzug : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (aussagepflichtig && verwahrtFuerPflichtigen)) (Wertung.oder unbedingtErforderlich gefahrImVerzug)

/-- § 172 Abs 2 Satz 1: Muss ein Zeuge Einsicht in verschlossene Behältnisse geben, die er dem Abgabepflichtigen zur Benützung
    überlassen hat? Unter denselben Voraussetzungen.
    @key p172/abs2/satz1 -/
def behaeltnisEinsicht (aussagepflichtig zurBenuetzungUeberlassen : Bool) (unbedingtErforderlich gefahrImVerzug : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (aussagepflichtig && zurBenuetzungUeberlassen)) (Wertung.oder unbedingtErforderlich gefahrImVerzug)

-- @nicht-modelliert p172/abs2/satz2: Befugnis der Behörde, den Zutritt zum Behältnis kurz an ein Organ zu binden

/-- § 173 Abs 1: Darf die Aussage schriftlich eingeholt werden? Wenn die Behörde das persönliche Erscheinen nicht für erforderlich hält.
    @key p173/abs1 -/
def schriftlicheAussage (erscheinenErforderlich : Wertung) : Wertung := Wertung.nicht erscheinenErforderlich

/-- § 173 Abs 2 Satz 1: Können dem Zeugen die verursachten Kosten auferlegt werden? Bei Nichtbefolgung der Vorladung ohne genügende
    Entschuldigung oder Nichterfüllung der Pflichten nach § 172 ohne Rechtfertigung. Ob sie auferlegt werden, steht im Ermessen.
    @key p173/abs2/satz1 -/
def kostenAuferlegbar (vorladungNichtBefolgt genuegendEntschuldigt vorlageVerweigert gerechtfertigt : Bool) : Bool :=
  (vorladungNichtBefolgt && !genuegendEntschuldigt) || (vorlageVerweigert && !gerechtfertigt)

/-- § 173 Abs 2 Satz 2: Geht der Anspruch auf Zeugengebühren verloren? Bei Verletzung einer Zeugenpflicht, außer sie ist entschuldbar
    oder geringfügig.
    @key p173/abs2/satz2 -/
def gebuehrenVerlust (pflichtVerletzt : Bool) (entschuldbar geringfuegig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool pflichtVerletzt) (Wertung.nicht (Wertung.oder entschuldbar geringfuegig))

/-! ## Vernehmung, Eid, Gebühren -/

-- @nicht-modelliert p174/t1/satz1: Befragung, Belehrung und Ermahnung zu Beginn der Vernehmung
-- @nicht-modelliert p174/t1/satz2: dasselbe für die schriftliche Zeugenaussage

/-- § 175 Satz 1: Darf eidlich vernommen werden? Die Behörde hält es wegen der besonderen Tragweite für unbedingt erforderlich, und es
    vernimmt die Leitung oder eine rechtskundige Person mit Schriftführung.
    @key p175/t1/satz1 -/
def eidlich (unbedingtErforderlich : Wertung) (leiterOderRechtskundig schriftfuehrer : Bool) : Wertung :=
  Wertung.und unbedingtErforderlich (Wertung.ofBool (leiterOderRechtskundig && schriftfuehrer))

-- @nicht-modelliert p175/t1/satz2: Verfahren der Eidesablegung nach dem Gesetz vom 3. Mai 1868
-- @nicht-modelliert p176/abs1: Umfang der Zeugengebühren richtet sich nach den Regeln für das gerichtliche Verfahren (GebAG)
-- @nicht-modelliert p176/abs2/satz2: die Behörde, die vernommen oder vorgeladen hat, entscheidet

/-- Wie der Zeuge am Termin beteiligt war. -/
inductive Anlass where
  /-- Vernommen. -/
  | vernommen
  /-- Vorgeladen, ohne eigenes Verschulden nicht vernommen. -/
  | ohneVerschuldenNichtVernommen
  /-- Vorgeladen, durch eigenes Verschulden nicht vernommen. -/
  | eigenVerschuldetNichtVernommen
  deriving DecidableEq, Repr

/-- § 176 Abs 2: Ist die Gebühr rechtzeitig geltend gemacht? Zwei Wochen nach der Vernehmung oder dem Termin; Postlauf wird nicht
    eingerechnet (§ 108 Abs 4). `none`: durch eigenes Verschulden nicht vernommen, dafür nennt § 176 Abs 2 keine Frist.
    @key p176/abs2/satz1 -/
def gebuehrRechtzeitig (k : Kalender) (anlass : Anlass) (termin : Datum) (e : Einbringung) : Option Rechtzeitig :=
  match anlass with
  | .eigenVerschuldetNichtVernommen => none
  | _ => some (rechtzeitig (fristEnde k (.wochen 2) termin) e false)

/-! ## Beispiele -/

/-- Ein Zeuge ohne jeden Grund (Beispiel). -/
def musterLage : Lage := ⟨.sonstige, .nein, false, false, .nein, false, false, .ja⟩

/-- Eine vernehmbare Person (Beispiel). -/
def musterPerson : Person := ⟨.nein, false, false, false, false⟩

theorem bao_angehoerige_ganz :
    ganzeAussage { musterLage with beziehungZumPflichtigen := .ehegatte true } = true ∧
    verweigerung { musterLage with beziehungZumPflichtigen := .lebensgemeinschaft } = .ja ∧
    ganzeAussage { musterLage with verfolgungsgefahr := .ja } = false ∧
    verweigerung { musterLage with verfolgungsgefahr := .ja } = .ja := by
  decide

theorem bao_zeugen_beispiele :
    verweigerung musterLage = .nein ∧ verweigerung { musterLage with verschwiegenheitspflicht := true } = .ja ∧
    verweigerung { musterLage with verschwiegenheitspflicht := true, entbunden := true } = .nein ∧
    verweigerung { musterLage with berufsGeheimnis := .ja } = .ja ∧
    verweigerung { musterLage with parteienvertreter := true, ausVertretung := true } = .ja ∧
    verweigerung { musterLage with parteienvertreter := true } = .nein ∧
    verweigerung { musterLage with verfolgungsgefahr := .ja, glaubhaft := .nein } = .nein ∧
    vernehmungsverbot musterPerson = .nein ∧ vernehmungsverbot { musterPerson with unfaehig := .ja } = .ja ∧
    vernehmungsverbot { musterPerson with geistlichesGeheimnis := true } = .ja ∧
    vernehmungsverbot { musterPerson with geheimhaltungVerletzt := true } = .ja ∧
    vernehmungsverbot { musterPerson with geheimhaltungVerletzt := true, entbunden := true } = .nein ∧
    vernehmungsverbot { musterPerson with geheimhaltungVerletzt := true, vorSeptember2025 := true } = .offen ∧
    aussagePflichtZurFrage .nein .nein = .ja ∧ aussagePflichtZurFrage .ja .nein = .nein ∧ aussagePflichtZurFrage .nein .ja = .nein := by
  decide

theorem bao_vorlage_zeuge :
    vorlagePflicht true true true = true ∧ vorlagePflicht false true true = false ∧ vorlagePflicht true false true = false ∧
    vorlagePflicht true true false = false ∧ wertsachenVorlage true true .nein .nein = .nein ∧
    wertsachenVorlage true true .ja .nein = .ja ∧ wertsachenVorlage true true .nein .ja = .ja ∧
    wertsachenVorlage true false .ja .ja = .nein ∧ wertsachenVorlage false true .ja .ja = .nein ∧
    behaeltnisEinsicht true true .ja .nein = .ja ∧ behaeltnisEinsicht true true .nein .nein = .nein ∧
    behaeltnisEinsicht true false .ja .ja = .nein ∧ behaeltnisEinsicht false true .ja .ja = .nein ∧ schriftlicheAussage .nein = .ja ∧ schriftlicheAussage .ja = .nein ∧
    kostenAuferlegbar true false false false = true ∧ kostenAuferlegbar true true false false = false ∧
    kostenAuferlegbar false false true false = true ∧ kostenAuferlegbar false false true true = false ∧
    gebuehrenVerlust true .nein .nein = .ja ∧ gebuehrenVerlust true .ja .nein = .nein ∧ gebuehrenVerlust true .nein .ja = .nein ∧
    gebuehrenVerlust false .nein .nein = .nein ∧ eidlich .ja true true = .ja ∧ eidlich .ja false true = .nein ∧
    eidlich .ja true false = .nein ∧ eidlich .nein true true = .nein := by
  decide

/-- § 176 Abs 2: Vernehmung am 2. März 2026, Fristende 16. März 2026. -/
theorem bao_zeugengebuehr_frist :
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 3, 2⟩ ⟨tagNr 2026 3 16, some (tagNr 2026 3 18)⟩ = some .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 3, 2⟩ ⟨tagNr 2026 3 17, some (tagNr 2026 3 18)⟩ = some .verspaetet ∧
    gebuehrRechtzeitig kalender2026 .ohneVerschuldenNichtVernommen ⟨2026, 3, 2⟩ ⟨tagNr 2026 3 16, some (tagNr 2026 3 18)⟩ =
      some .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 .eigenVerschuldetNichtVernommen ⟨2026, 3, 2⟩ ⟨tagNr 2026 3 16, some (tagNr 2026 3 18)⟩ =
      none := by
  decide

/-- Fristende am Samstag (7. März), am Sonntag (8. März) und am 24. Dezember: letzter Tag ist der nächste Werktag. -/
theorem bao_zeugengebuehr_freie_tage :
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 2, 21⟩ ⟨tagNr 2026 3 9, some (tagNr 2026 3 12)⟩ = some .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 2, 21⟩ ⟨tagNr 2026 3 10, some (tagNr 2026 3 12)⟩ = some .verspaetet ∧
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 2, 22⟩ ⟨tagNr 2026 3 9, some (tagNr 2026 3 12)⟩ = some .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 2, 22⟩ ⟨tagNr 2026 3 10, some (tagNr 2026 3 12)⟩ = some .verspaetet ∧
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 12, 10⟩ ⟨tagNr 2026 12 28, some (tagNr 2026 12 30)⟩ = some .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 .vernommen ⟨2026, 12, 10⟩ ⟨tagNr 2026 12 29, some (tagNr 2026 12 30)⟩ = some .verspaetet := by
  decide

end AustrianLawLean.BAO.Zeugen169
