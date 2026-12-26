import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Befangenheit76
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Zeugen169

/-!
# Beweise, Urkunden, Sachverständige, Augenschein, Beweisaufnahme (§§ 166 bis 168, 177 bis 183 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 166 (`NOR12043940`), § 167 (`NOR12043941`), § 168
(`NOR12043942`), § 177 (`NOR12043951`), § 178 (`NOR40062322`), § 179 (`NOR12043953`), § 180 (`NOR12043954`), § 181 (`NOR12043955`),
§ 182 (`NOR40145063`), § 183 (`NOR40246300`), Gesetzesnummer `10003940`.

Zitate:
* **§ 166:** „Als Beweismittel im Abgabenverfahren kommt alles in Betracht, was zur Feststellung des maßgebenden Sachverhaltes geeignet
  und nach Lage des einzelnen Falles zweckdienlich ist.“
* **§ 167 Abs 1:** „Tatsachen, die bei der Abgabenbehörde offenkundig sind, und solche, für deren Vorhandensein das Gesetz eine
  Vermutung aufstellt, bedürfen keines Beweises.“
* **§ 177 Abs 1 und 2:** „so sind die für Gutachten der erforderlichen Art öffentlich bestellten Sachverständigen beizuziehen.“ „kann aber
  ausnahmsweise auch andere geeignete Personen als Sachverständige heranziehen, wenn es mit Rücksicht auf die Besonderheit des Falles
  geboten erscheint.“
* **§ 179 Abs 2:** „Sachverständige können von den Parteien abgelehnt werden, wenn diese Umstände glaubhaft machen, die die
  Unbefangenheit oder Fachkunde des Sachverständigen in Zweifel stellen.“
* **§ 181 Abs 2:** „Der Anspruch (Abs. 1) ist bei sonstigem Verlust binnen zwei Wochen ab Erstattung des Gutachtens oder, wenn dieses
  entfällt, nach Entlassung des Sachverständigen mündlich oder schriftlich bei der Behörde geltend zu machen“.
* **§ 183 Abs 3:** „Von den Parteien beantragte Beweise sind aufzunehmen, soweit nicht eine Beweiserhebung gemäß § 167 Abs. 1 zu
  entfallen hat.“
* **§ 183 Abs 4:** „Den Parteien ist vor Erlassung des abschließenden Sachbescheides Gelegenheit zu geben, von den durchgeführten
  Beweisen und vom Ergebnis der Beweisaufnahme Kenntnis zu nehmen und sich dazu zu äußern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §166"` bis `"BAO §168"` und `"BAO §177"`, `"BAO §179"`, `"BAO §182"`, `"BAO §183"` abgefragt, je die ersten zehn (§§ 168, 177, 179, 182: die ersten fünf) gelesen. Ausgewählt:

* **VwGH Ra 2025/13/0047** (`ECLI:AT:VWGH:2026:RA2025130047.L02`): »Beweisanträge dürfen nur dann abgelehnt werden, wenn die Beweistatsachen als wahr unterstellt werden, es auf sie nicht ankommt oder das Beweismittel an sich ungeeignet ist, über den Gegenstand der Beweisaufnahme einen Beweis zu liefern und damit zur Ermittlung des maßgebenden Sachverhalts beizutragen«.
* **VwGH Ra 2025/13/0047** (`ECLI:AT:VWGH:2026:RA2025130047.L01`): »Die Abgabenbehörde ist zur Aufnahme eines bloßen Erkundungsbeweises nicht verpflichtet«.
* **VwGH Ra 2024/13/0124** (`ECLI:AT:VWGH:2026:RA2024130124.L02`): »Die Ablehnung von Beweisanträgen durch das VwG kann entweder durch verfahrensleitenden Beschluss oder in der abschließenden Entscheidung des VwG erfolgen, wobei die Erwägungen darzulegen sind«.
* **VwGH 2013/17/0801** (`ECLI:AT:VWGH:2016:2013170801.X01`): »lässt sich nicht entnehmen, dass ein solcher Augenschein vorher den Beteiligten gegenüber anzukündigen wäre.«
* **VwGH 98/13/0043** (`ECLI:AT:VWGH:2001:1998130043.X04`): »Die Ablehnung eines Sachverständigen nach § 179 Abs 2 BAO ist nur im Verwaltungsverfahren möglich.«
* **VwGH 2000/15/0027** (`ECLI:AT:VWGH:2000:2000150027.X01`): »Der Zustellschein ist eine öffentliche Urkunde, die den Beweis dafür erbringt, dass die Zustellung den Angaben auf dem Zustellschein entsprechend erfolgt ist«.

VfGH zu § 183 abgefragt (kein Treffer), zu den übrigen Paragraphen nicht abgefragt. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

### Ungeeignete Beweismittel und Erkundungsbeweise
**Art:** Ergänzung
**Wortlaut:** § 183 Abs 3 BAO nennt die Gründe, von beantragten Beweisen abzusehen; ein ungeeignetes Beweismittel und der Erkundungsbeweis stehen nicht darunter.
**Rechtsprechung:** VwGH Ra 2025/13/0047 (2026), `ECLI:AT:VWGH:2026:RA2025130047.L02`: »oder das Beweismittel an sich ungeeignet ist«. Ebenso `ECLI:AT:VWGH:2026:RA2025130047.L01`: »Die Abgabenbehörde ist zur Aufnahme eines bloßen Erkundungsbeweises nicht verpflichtet«. `BAO.Beweise166.ablehnen` rechnet beide als zusätzliche Gründe der Rechtsprechung.

## Befunde

* **Befund:** Auch ungeeignete Beweismittel und Erkundungsbeweise dürfen unterbleiben (Rechtsprechung, `bao_beweisantrag_beispiele`).
* **Befund:** Die Verfahrensförderungspflicht rechtfertigt nur vor dem Verwaltungsgericht die Ablehnung eines Beweises und nie bei einem
  Beweisantrag im Vorlageantrag (`bao_beweisantrag_beispiele`).
* **Befund:** Unverhältnismäßige Kosten sind kein Ablehnungsgrund, wenn die Partei sie zu tragen bereit ist und dafür Sicherheit leistet
  (`bao_kosten_uebernommen`).

**Annahmen:** ‚geeignet‘, ‚zweckdienlich‘, ‚unerheblich‘, ‚unverhältnismäßig‘, die Verschleppungsabsicht und die Glaubhaftmachung sind
Wertungen. Die Verfahrensförderungspflicht gilt hier für Beschwerden, deren Vorlage oder Eingang nach dem 31. August 2022 liegt
(§ 323 Abs 73); davor kannte das Gesetz den Grund nicht (`NOR12043957`). Ungeeignete Beweismittel und Erkundungsbeweise sind Gründe
der Rechtsprechung, nicht des Wortlauts. Fristende und Postlauf nach `BAO.Fristen`; § 323c unterbrach nur Fristen im
Rechtsmittelverfahren.

## Nicht modelliert

* Die freie Beweiswürdigung (§ 167 Abs 2), die Regeln der ZPO über die Beweiskraft von Urkunden (`ZPO.Urkundenbeweis292`,
  `ZPO.UrkundenEchtheit311`), die Höhe der Gebühren (Gebührenanspruchsgesetz), die Amtshilfe bei der Beweisaufnahme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 166–168, 177–183 BAO (Beweise, Urkunden, Sachverständige) | `bao_beweisantrag_beispiele`, `bao_kosten_uebernommen`, `bao_sachverstaendige_beispiele`, `bao_sachverstaendigengebuehr_frist`, `bao_sachverstaendigengebuehr_freie_tage`

namespace AustrianLawLean.BAO.Beweise166

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-! ## Beweismittel und Urkunden -/

/-- § 166: Ist etwas ein zulässiges Beweismittel? Geeignet zur Feststellung des Sachverhalts und nach Lage des Falls zweckdienlich.
    @key p166/t1 -/
def beweismittel (geeignet zweckdienlich : Wertung) : Wertung := Wertung.und geeignet zweckdienlich

/-- § 167 Abs 1: Muss eine Tatsache bewiesen werden? Offenkundiges und gesetzlich Vermutetes nicht.
    @key p167/abs1 -/
def beweisNoetig (offenkundig gesetzlicheVermutung : Bool) : Bool := !(offenkundig || gesetzlicheVermutung)

-- @nicht-modelliert p167/abs2: freie Beweiswürdigung ist eine Bewertung der Behörde im Einzelfall
-- @nicht-modelliert p168/t1/satz1: verweist auf §§ 292 bis 294, 296, 310 und 311 ZPO (`ZPO.Urkundenbeweis292`, `ZPO.UrkundenEchtheit311`)

/-- § 168 Satz 2: Hat eine fotomechanische Wiedergabe die Beweiskraft einer öffentlichen Urkunde? Das Original ist öffentlich, und der
    Aussteller bezeugt die Übereinstimmung.
    @key p168/t1/satz2 -/
def wiedergabeBeweiskraft (originalOeffentlich ausstellerBezeugt : Bool) : Bool := originalOeffentlich && ausstellerBezeugt

/-! ## Sachverständige -/

/-- § 177 Abs 1 und 2: Darf eine Person als Sachverständige herangezogen werden? Öffentlich Bestellte ja; andere nur ausnahmsweise, wenn
    geeignet und wegen der Besonderheit des Falls geboten.
    @key p177/abs1, p177/abs2 -/
def heranziehbar (oeffentlichBestellt geeignet : Bool) (geboten : Wertung) : Wertung :=
  if oeffentlichBestellt then .ja else Wertung.und (Wertung.ofBool geeignet) geboten

/-- § 177 Abs 3: Muss die Person der Bestellung folgen?
    @key p177/abs3 -/
def bestellungsPflicht (oeffentlichBestellt oeffentlichAlsErwerb angestelltOderErmaechtigt : Bool) : Bool :=
  oeffentlichBestellt || oeffentlichAlsErwerb || angestelltOderErmaechtigt

/-- § 178 Abs 1: Kann die Enthebung von der Bestellung begehrt werden? Aus den Gründen, die einen Zeugen zur Verweigerung der Aussage
    berechtigen (§ 171).
    @key p178/abs1 -/
def enthebungBegehrbar (l : Zeugen169.Lage) : Wertung := Zeugen169.verweigerung l

/-- § 178 Abs 2: Ist eine öffentlich bedienstete Person zu entheben oder nicht beizuziehen?
    @key p178/abs2 -/
def oeffentlichBediensteteEntheben (oeffentlichBedienstet dienstlichUntersagt durchAnordnungEnthoben : Bool) : Bool :=
  oeffentlichBedienstet && (dienstlichUntersagt || durchAnordnungEnthoben)

/-- § 179 Abs 1: Ist die sachverständige Person befangen? Die Gründe des § 76 gelten sinngemäß.
    @key p179/abs1 -/
def sachverstaendigerBefangen (l : Befangenheit76.Lage) : Wertung := Befangenheit76.befangen l

theorem bao_sachverstaendige_befangen :
    sachverstaendigerBefangen { Befangenheit76.musterLage with eigene := true } = .ja ∧
    sachverstaendigerBefangen Befangenheit76.musterLage = .nein := by
  decide

/-- § 179 Abs 2: Kann eine Partei die sachverständige Person ablehnen? Zweifel an Unbefangenheit oder Fachkunde glaubhaft gemacht; nach
    der Vernehmung nur, wenn der Grund glaubhaft vorher unbekannt war oder wegen eines unüberwindlichen Hindernisses nicht geltend
    gemacht werden konnte.
    @key p179/abs2/satz1, p179/abs2/satz2 -/
def ablehnbar (zweifelGlaubhaft : Wertung) (vorVernehmung : Bool) (vorherNichtMoeglichGlaubhaft : Wertung) : Wertung :=
  Wertung.und zweifelGlaubhaft (Wertung.oder (Wertung.ofBool vorVernehmung) vorherNichtMoeglichGlaubhaft)

-- @nicht-modelliert p179/abs2/satz3: kein abgesondertes Rechtsmittel gegen den Ablehnungsbescheid

/-- Wie der Eid der sachverständigen Person behandelt wird. -/
inductive Eid where
  /-- Allgemein beeidet: Erinnerung an den Eid genügt. -/
  | erinnerung
  /-- Vor der Beweisaufnahme ist der Sachverständigeneid zu leisten. -/
  | leisten
  /-- Kein Eid. -/
  | keiner
  /-- Offen, ob die Behörde ihn für erforderlich hält. -/
  | offen
  deriving DecidableEq, Repr

/-- § 180 Abs 1: Eid der sachverständigen Person.
    @key p180/abs1/satz1, p180/abs1/satz2 -/
def eid (allgemeinBeeidet : Bool) (behoerdeHaeltFuerErforderlich : Wertung) : Eid :=
  if allgemeinBeeidet then .erinnerung else
  match behoerdeHaeltFuerErforderlich with
  | .ja => .leisten
  | .nein => .keiner
  | .offen => .offen

/-- § 180 Abs 2: Darf die sachverständige Person eidlich vernommen werden? § 175 gilt sinngemäß.
    @key p180/abs2 -/
def sachverstaendigeEidlich (unbedingtErforderlich : Wertung) (leiterOderRechtskundig schriftfuehrer : Bool) : Wertung :=
  Zeugen169.eidlich unbedingtErforderlich leiterOderRechtskundig schriftfuehrer
-- @nicht-modelliert p181/abs1: Umfang und Höhe der Gebühren richten sich nach den Regeln für das gerichtliche Verfahren (GebAG)
-- @nicht-modelliert p181/abs2/satz2: Belehrungspflicht
-- @nicht-modelliert p181/abs2/satz3: verweist auf § 176 Abs 2 letzter Satz (Entscheidung durch dieselbe Behörde, `BAO.Zeugen169`)

/-- § 181 Abs 2: Ist die Gebühr rechtzeitig geltend gemacht? Zwei Wochen ab Erstattung des Gutachtens, ohne Gutachten ab der
    Entlassung; Postlauf wird nicht eingerechnet (§ 108 Abs 4).
    @key p181/abs2/satz1 -/
def gebuehrRechtzeitig (k : Kalender) (gutachten : Option Datum) (entlassung : Datum) (e : Einbringung) : Rechtzeitig :=
  rechtzeitig (fristEnde k (.wochen 2) (gutachten.getD entlassung)) e false

/-! ## Augenschein -/

-- @nicht-modelliert p182/abs1: die Behörde kann einen Augenschein vornehmen (Ermessen)
-- @nicht-modelliert p182/abs2: Wachepflicht gegen Missbrauch des Augenscheins, Handlungspflicht ohne eigene Rechtsfolge

/-! ## Beweisaufnahme -/

-- @nicht-modelliert p183/abs1: Grundsatz; wann ein beantragter Beweis unterbleibt, sagt `ablehnen`
-- @nicht-modelliert p183/abs2: Amtshilfe ist eine Befugnis ohne Voraussetzungen

/-- Ein Beweisantrag einer Partei. -/
structure Antrag where
  /-- Die Tatsache ist offenkundig oder gesetzlich vermutet (§ 167 Abs 1). -/
  keinBeweisNoetig : Bool
  /-- Die Tatsache wird als richtig anerkannt. -/
  alsRichtigAnerkannt : Bool
  /-- Die Tatsache ist unerheblich. -/
  unerheblich : Wertung
  /-- Die Beweisaufnahme wäre mit unverhältnismäßigem Kostenaufwand verbunden. -/
  unverhaeltnismaessig : Wertung
  /-- Die Partei trägt die Kosten und leistet Sicherheit. -/
  kostenGesichert : Bool
  /-- Offenbar zur Verschleppung angeboten. -/
  verschleppung : Wertung
  /-- Verfahren vor dem Verwaltungsgericht. -/
  vorVerwaltungsgericht : Bool
  /-- Das Beweisanbot widerspricht der Verfahrensförderungspflicht (§ 270 Abs 2). -/
  widersprichtFoerderung : Wertung
  /-- Der Antrag wurde im Vorlageantrag gestellt. -/
  imVorlageantrag : Bool
  /-- Tag der Beschwerdevorlage oder des Beschwerdeeingangs. -/
  vorlageOderEingang : Datum
  /-- Das Beweismittel ist an sich ungeeignet, über den Gegenstand Beweis zu liefern (VwGH Ra 2025/13/0047). -/
  ungeeignet : Wertung
  /-- Es handelt sich um einen bloßen Erkundungsbeweis (VwGH Ra 2025/13/0047). -/
  erkundungsbeweis : Wertung
  deriving DecidableEq, Repr

/-- § 183 Abs 3: Darf die Aufnahme unterbleiben? Die Gründe des Wortlauts (‚abzusehen‘) und die zwei der Rechtsprechung. Die
    Verfahrensförderungspflicht zählt nur vor dem Verwaltungsgericht, nicht bei Beweisanträgen im Vorlageantrag und erst für
    Vorlagen und Eingänge nach dem 31. August 2022.
    @key p183/abs3/satz1, p183/abs3/satz2 -/
def ablehnen (a : Antrag) : Wertung :=
  Wertung.oder (Wertung.ofBool (a.keinBeweisNoetig || a.alsRichtigAnerkannt))
    (Wertung.oder a.unerheblich
      (Wertung.oder (Wertung.und a.unverhaeltnismaessig (Wertung.ofBool (!a.kostenGesichert)))
        (Wertung.oder a.verschleppung
          (Wertung.oder (Wertung.oder a.ungeeignet a.erkundungsbeweis)
            (if a.vorVerwaltungsgericht && !a.imVorlageantrag && decide (tagNr 2022 8 31 < a.vorlageOderEingang.toTag) then
              a.widersprichtFoerderung
            else .nein)))))

/-- § 183 Abs 4: Ist den Parteien Gelegenheit zur Äußerung zum Beweisergebnis zu geben? Ja vor dem abschließenden Sachbescheid, wenn
    Beweise durchgeführt wurden; sonst sagt § 183 Abs 4 nichts (`none`, Gehör kann nach § 115 Abs 2 geboten sein).
    @key p183/abs4 -/
def gehoerNoetig (beweiseDurchgefuehrt abschliessenderSachbescheid : Bool) : Option Bool :=
  if beweiseDurchgefuehrt && abschliessenderSachbescheid then some true else none

/-- Ein Antrag ohne Ablehnungsgrund (Beispiel). -/
def musterAntrag : Antrag := ⟨false, false, .nein, .nein, false, .nein, false, .nein, false, ⟨2026, 1, 1⟩, .nein, .nein⟩

theorem bao_beweisantrag_beispiele :
    ablehnen musterAntrag = .nein ∧ ablehnen { musterAntrag with keinBeweisNoetig := true } = .ja ∧
    ablehnen { musterAntrag with alsRichtigAnerkannt := true } = .ja ∧ ablehnen { musterAntrag with unerheblich := .ja } = .ja ∧
    ablehnen { musterAntrag with verschleppung := .ja } = .ja ∧ ablehnen { musterAntrag with unerheblich := .offen } = .offen ∧
    ablehnen { musterAntrag with widersprichtFoerderung := .ja } = .nein ∧
    ablehnen { musterAntrag with vorVerwaltungsgericht := true, widersprichtFoerderung := .ja } = .ja ∧
    ablehnen { musterAntrag with vorVerwaltungsgericht := true, widersprichtFoerderung := .ja, imVorlageantrag := true } = .nein ∧
    ablehnen { musterAntrag with vorVerwaltungsgericht := true, widersprichtFoerderung := .ja, vorlageOderEingang := ⟨2022, 8, 31⟩ } = .nein ∧
    ablehnen { musterAntrag with vorVerwaltungsgericht := true, widersprichtFoerderung := .ja, vorlageOderEingang := ⟨2022, 9, 1⟩ } = .ja ∧
    ablehnen { musterAntrag with ungeeignet := .ja } = .ja ∧ ablehnen { musterAntrag with erkundungsbeweis := .ja } = .ja ∧
    ablehnen { musterAntrag with erkundungsbeweis := .offen } = .offen ∧
    beweisNoetig false false = true ∧ beweisNoetig true false = false ∧ beweisNoetig false true = false ∧
    beweismittel .ja .ja = .ja ∧ beweismittel .ja .nein = .nein ∧ beweismittel .nein .ja = .nein ∧
    wiedergabeBeweiskraft true true = true ∧ wiedergabeBeweiskraft true false = false ∧ wiedergabeBeweiskraft false true = false ∧
    gehoerNoetig true true = some true ∧ gehoerNoetig true false = none ∧ gehoerNoetig false true = none := by
  decide

theorem bao_kosten_uebernommen :
    ablehnen { musterAntrag with unverhaeltnismaessig := .ja } = .ja ∧
    ablehnen { musterAntrag with unverhaeltnismaessig := .ja, kostenGesichert := true } = .nein := by
  decide

theorem bao_sachverstaendige_beispiele :
    heranziehbar true false .nein = .ja ∧ heranziehbar false true .ja = .ja ∧ heranziehbar false true .nein = .nein ∧
    heranziehbar false false .ja = .nein ∧ bestellungsPflicht false false false = false ∧ bestellungsPflicht true false false = true ∧
    bestellungsPflicht false true false = true ∧ bestellungsPflicht false false true = true ∧
    oeffentlichBediensteteEntheben true true false = true ∧ oeffentlichBediensteteEntheben true false true = true ∧
    oeffentlichBediensteteEntheben true false false = false ∧ oeffentlichBediensteteEntheben false true true = false ∧
    ablehnbar .ja true .nein = .ja ∧ ablehnbar .ja false .nein = .nein ∧ ablehnbar .ja false .ja = .ja ∧
    ablehnbar .nein true .ja = .nein ∧ eid true .nein = .erinnerung ∧ eid false .ja = .leisten ∧ eid false .nein = .keiner ∧
    eid false .offen = .offen ∧ sachverstaendigeEidlich .ja true true = .ja ∧ sachverstaendigeEidlich .ja false true = .nein ∧
    enthebungBegehrbar Zeugen169.musterLage = .nein ∧
    enthebungBegehrbar { Zeugen169.musterLage with beziehungZumPflichtigen := .lebensgemeinschaft } = .ja := by
  decide

/-- § 181 Abs 2: Gutachten am 2. März 2026, Fristende 16. März 2026. -/
theorem bao_sachverstaendigengebuehr_frist :
    gebuehrRechtzeitig kalender2026 (some ⟨2026, 3, 2⟩) ⟨2026, 1, 1⟩ ⟨tagNr 2026 3 16, some (tagNr 2026 3 18)⟩ = .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 (some ⟨2026, 3, 2⟩) ⟨2026, 1, 1⟩ ⟨tagNr 2026 3 17, some (tagNr 2026 3 18)⟩ = .verspaetet ∧
    gebuehrRechtzeitig kalender2026 none ⟨2026, 3, 2⟩ ⟨tagNr 2026 3 16, some (tagNr 2026 3 16)⟩ = .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 none ⟨2026, 3, 2⟩ ⟨tagNr 2026 3 17, some (tagNr 2026 3 18)⟩ = .verspaetet := by
  decide

/-- Fristende am Samstag (7. März), am Sonntag (8. März) und am 24. Dezember: letzter Tag ist der nächste Werktag. -/
theorem bao_sachverstaendigengebuehr_freie_tage :
    gebuehrRechtzeitig kalender2026 (some ⟨2026, 2, 21⟩) ⟨2026, 1, 1⟩ ⟨tagNr 2026 3 9, some (tagNr 2026 3 12)⟩ = .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 (some ⟨2026, 2, 22⟩) ⟨2026, 1, 1⟩ ⟨tagNr 2026 3 10, some (tagNr 2026 3 12)⟩ = .verspaetet ∧
    gebuehrRechtzeitig kalender2026 none ⟨2026, 12, 10⟩ ⟨tagNr 2026 12 28, some (tagNr 2026 12 30)⟩ = .rechtzeitig ∧
    gebuehrRechtzeitig kalender2026 none ⟨2026, 12, 10⟩ ⟨tagNr 2026 12 29, some (tagNr 2026 12 30)⟩ = .verspaetet := by
  decide

end AustrianLawLean.BAO.Beweise166
