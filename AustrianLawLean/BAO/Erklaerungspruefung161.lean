import AustrianLawLean.Grundlagen.Wertung

/-!
# Prüfung der Abgabenerklärung, Vorhalt, Empfänger und Bücher (§§ 161 bis 165 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 161 (`NOR12043935`), § 162 (`NOR12043936`), § 163
(`NOR40173932`), § 164 (`NOR12043938`), § 165 (`NOR12043939`), Gesetzesnummer `10003940`. § 163 gilt in dieser Fassung seit
1. Jänner 2016 (§ 323 Abs 45 BAO).

Zitate:
* **§ 161 Abs 1:** „Die Abgabenbehörde hat die Abgabenerklärungen zu prüfen (§ 115). Soweit nötig, hat sie, tunlichst durch schriftliche
  Aufforderung, zu veranlassen, daß die Abgabepflichtigen unvollständige Angaben ergänzen und Zweifel beseitigen (Ergänzungsauftrag).“
* **§ 161 Abs 2:** „Wenn die Abgabenbehörde Bedenken gegen die Richtigkeit der Abgabenerklärung hegt, hat sie die Ermittlungen
  vorzunehmen, die sie zur Erforschung des Sachverhaltes für nötig hält.“ „Sie kann den Abgabepflichtigen unter Bekanntgabe der Bedenken
  zur Aufklärung bestimmter Angaben auffordern (Bedenkenvorhalt).“ „Erforderliche Beweise sind aufzunehmen.“
* **§ 161 Abs 3:** „Wenn von der Abgabenerklärung abgewichen werden soll, sind dem Abgabepflichtigen die Punkte, in denen eine
  wesentliche Abweichung zu seinen Ungunsten in Frage kommt, zur vorherigen Äußerung mitzuteilen.“
* **§ 162 Abs 1:** „Wenn der Abgabepflichtige beantragt, daß Schulden, andere Lasten oder Aufwendungen abgesetzt werden, so kann die
  Abgabenbehörde verlangen, daß der Abgabepflichtige die Gläubiger oder die Empfänger der abgesetzten Beträge genau bezeichnet.“
* **§ 162 Abs 2:** „Soweit der Abgabepflichtige die von der Abgabenbehörde gemäß Abs. 1 verlangten Angaben verweigert, sind die
  beantragten Absetzungen nicht anzuerkennen.“
* **§ 163 Abs 1:** „Bücher und Aufzeichnungen, die den Vorschriften der §§ 131 und 131b entsprechen, haben die Vermutung
  ordnungsmäßiger Führung für sich und sind der Erhebung der Abgaben zugrunde zu legen, wenn nicht ein begründeter Anlass gegeben ist,
  ihre sachliche Richtigkeit in Zweifel zu ziehen.“
* **§ 163 Abs 2:** „Gründe, die nach dem Gesamtbild der Verhältnisse Anlass geben, die sachliche Richtigkeit in Zweifel zu ziehen, liegen
  insbesondere dann vor, wenn die Bemessungsgrundlagen nicht ermittelt und berechnet werden können oder eine Überprüfung der Richtigkeit
  und Vollständigkeit wegen Verletzung der Mitwirkungspflicht nicht möglich ist.“
* **§ 164 Abs 1:** „Die Abgabenbehörde soll die Vorlage von Büchern, Aufzeichnungen und Geschäftspapieren vom Abgabepflichtigen erst
  verlangen, wenn dessen Auskunft nicht genügt oder Bedenken gegen ihre Richtigkeit bestehen.“ „Unter den gleichen Voraussetzungen oder
  bei Gefahr im Verzug hat der Abgabepflichtige auf Verlangen Wertsachen vorzulegen und Einsicht in verschlossene Behältnisse zu gewähren
  oder zu verschaffen.“
* **§ 164 Abs 2:** „Bücher, Aufzeichnungen und Geschäftspapiere sind auf Verlangen des Abgabepflichtigen tunlichst in seinen
  Geschäftsräumen oder in seiner Wohnung einzusehen.“
* **§ 165:** „Andere Personen sollen erst dann befragt oder zur Vorlage von Büchern und Aufzeichnungen herangezogen werden, wenn die
  Verhandlungen mit dem Abgabepflichtigen nicht zum Ziel führen oder keinen Erfolg versprechen.“ „Nur unter diesen Voraussetzungen sollen
  auch die in den §§ 169 bis 182 bezeichneten Beweismittel herangezogen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §161"`, `"BAO §162"` und `"BAO §163"` abgefragt, je die ersten zehn gelesen; zu den §§ 164 und 165 die ersten fünf (§ 165 hat einen Treffer). Ausgewählt:

* **VwGH Ra 2024/13/0106** (`ECLI:AT:VWGH:2024:RA2024130106.L01`): »Es besteht auch außerhalb einer Nachschau oder Außenprüfung die Befugnis der Abgabenbehörden, zur Prüfung von Abgabenerklärungen die Vorlage von Urkunden zu verlangen.«
* **VwGH 2012/15/0023** (`ECLI:AT:VWGH:2015:2012150023.X03`): »Darstellungen eines Steuerpflichtigen dürfen nicht ungeprüft als erwiesener Sachverhalt angenommen werden.«
* **VwGH 91/13/0154** (`ECLI:AT:VWGH:1995:1991130154.X01`): »Allerdings gilt dies nur dann, wenn sich das Verlangen nach § 162 Abs 1 BAO als rechtmäßig erweist«.
* **VwGH 2004/13/0076** (`ECLI:AT:VWGH:2009:2004130076.X01`): Zur Verweigerung zählt »u.a. die Angabe eines anderen als des tatsächlichen Empfängers«.
* **VwGH Ra 2025/15/0017** (`ECLI:AT:VWGH:2026:RA2025150017.L04`): »Hat die namhaft gemachte Person eine Leistung nicht erbracht, kann sie auch nicht als Empfänger im Sinne des § 162 BAO angesehen werden«.
* **VwGH Ra 2023/15/0085** (`ECLI:AT:VWGH:2025:RA2023150085.L03`): »Aufgrund § 269 Abs. 1 BAO sind auch die VwG zur Erlassung von Aufforderungen im Sinne des § 162 BAO befugt.«
* **VwGH Ra 2022/13/0057** (`ECLI:AT:VWGH:2022:RA2022130057.L01`): »Die Begründungslast für das Vorliegen eines solchen begründeten Anlasses im Sinne des § 163 BAO liegt auf der Abgabenbehörde«.
* **VwGH 2009/13/0146** (`ECLI:AT:VWGH:2013:2009130146.X01`): »Argumente dieser Art würden nicht ausreichen, um die Richtigkeitsvermutung einer formell ordnungsmäßigen Buchführung zu widerlegen.«
* **OGH RS0120682** (`ECLI:AT:OGH0002:2006:RS0120682`): »Bei tatsächlicher Leistung der als Absetzbeträge geltend gemachten Zahlungen vermag die Unterlassung oder Verweigerung der Empfängerbenennung (allein) das Finanzvergehen der Abgabenhinterziehung nach § 33 Abs 1 FinStrG nicht zu begründen«.

Nicht abgefragt: VfGH. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

### Empfängerbenennung und Abgabenhinterziehung
**Art:** Gerichte
**Wortlaut:** § 162 Abs 2 BAO: Die beantragten Absetzungen sind nicht anzuerkennen, soweit die verlangte Angabe verweigert wird.
**Rechtsprechung:** VwGH Ra 2023/15/0085 (2025), `ECLI:AT:VWGH:2025:RA2023150085.L05`: »Die Rechtswirkungen des § 162 BAO treten in jenem Jahr ein, in dem die fraglichen Aufwendungen angefallen sind«. Der OGH sieht für § 33 Abs 1 FinStrG den Anspruch erst durch die Nichtbenennung entstehen (RS0120682, `ECLI:AT:OGH0002:2006:RS0120682`); der VwGH hält das für die Steuer ohne Bedeutung.

## Befunde

* **Befund:** Vor einer wesentlichen Abweichung zu Ungunsten muss die Behörde die Punkte mitteilen; bei einer günstigeren oder
  unwesentlichen Abweichung verlangt § 161 Abs 3 das nicht (`bao_vorhalt_vor_abweichung`).
* **Befund:** Werden rechtmäßig verlangte Empfänger nicht oder falsch genannt, fällt genau der betroffene Teil der Absetzung weg, auch
  wenn die Zahlung erwiesen ist (`bao_zahlung_hilft_nicht`, `bao_falscher_empfaenger`).
* **Befund:** Bücher, die §§ 131 und 131b BAO entsprechen, verlieren die Vermutung, wenn die Grundlagen nicht berechnet werden können oder
  die Überprüfung wegen verletzter Mitwirkung scheitert (`bao_buecher_beispiele`).

**Annahmen:** ‚nötig‘, ‚wesentlich‘, ‚begründeter Anlass‘ und ‚entsprechen‘ sind Wertungen. Ob die §§ 131 und 131b eingehalten sind, rechnet
das Modul nicht (`BAO.AufzeichnungenUndKasse`).

## Nicht modelliert

* Die Folgen eines unterlassenen Vorhalts im Rechtsmittel, die Form des Auftrags (‚tunlichst schriftlich‘), die Verweigerung der Vorlage
  durch den Abgabepflichtigen (Zwangsstrafe, § 111 BAO), die Befragung der Auskunftsperson (§ 143 BAO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 161 bis 165 BAO | `bao_vorhalt_vor_abweichung`, `bao_zahlung_hilft_nicht`, `bao_falscher_empfaenger`, `bao_buecher_beispiele`

namespace AustrianLawLean.BAO.Erklaerungspruefung161

open AustrianLawLean.Grundlagen.Wertung

/-! ## Prüfung der Erklärung (§ 161) -/

/-- Was das Gesetz der Behörde an einer Stelle auferlegt oder erlaubt. -/
inductive Stand where
  /-- Die Behörde muss. -/
  | pflicht
  /-- Die Behörde darf. -/
  | befugnis
  /-- Die Bestimmung sagt für diesen Fall nichts. -/
  | nichtGeregelt
  /-- Offen, weil eine Wertung offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Stufe einer Pflicht aus einer Wertung: ja heißt `p`, nein `nichtGeregelt`. -/
def ausWertung (p : Stand) : Wertung → Stand
  | .ja => p
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- § 161 Abs 1 Satz 1 und 2: Die Prüfung der Erklärung ist immer Pflicht; ein Ergänzungsauftrag ist Pflicht, soweit er nötig ist
    (`noetig`: Angaben sind unvollständig oder Zweifel bestehen).
    @key p161/abs1/satz1, p161/abs1/satz2 -/
def pruefung (noetig : Wertung) : Stand × Stand := (.pflicht, ausWertung .pflicht noetig)

/-- § 161 Abs 2 Satz 1: Bei Bedenken gegen die Richtigkeit muss die Behörde die Ermittlungen vornehmen, die sie für nötig hält.
    @key p161/abs2/satz1 -/
def ermittlung (bedenken : Wertung) : Stand := ausWertung .pflicht bedenken

/-- § 161 Abs 2 Satz 2: Bei Bedenken kann die Behörde einen Bedenkenvorhalt unter Bekanntgabe der Bedenken machen. -/
def bedenkenVorhaltBefugnis (bedenken : Wertung) : Stand := ausWertung .befugnis bedenken

/-- Ein Bedenkenvorhalt.
    @key p161/abs2/satz2 -/
def vorhaltBedenken (bedenken : Wertung) (bedenkenBekanntgegeben bestimmteAngaben : Bool) : Stand :=
  if bedenkenBekanntgegeben && bestimmteAngaben then bedenkenVorhaltBefugnis bedenken else .nichtGeregelt

/-- § 161 Abs 2 Satz 3: Erforderliche Beweise sind aufzunehmen.
    @key p161/abs2/satz3 -/
def beweisaufnahme (erforderlich : Wertung) : Stand := ausWertung .pflicht erforderlich

/-- § 161 Abs 3: Muss ein Punkt vorher zur Äußerung mitgeteilt werden? `abweichen`: Von der Erklärung soll abgewichen werden;
    `zuUngunsten`: die Abweichung belastet den Abgabepflichtigen; `wesentlich`: sie ist wesentlich.
    @key p161/abs3 -/
def vorhaltPflicht (abweichen zuUngunsten : Bool) (wesentlich : Wertung) : Stand :=
  ausWertung .pflicht (Wertung.und (Wertung.ofBool (abweichen && zuUngunsten)) wesentlich)

theorem bao_pruefung_beispiele :
    pruefung .nein = (.pflicht, .nichtGeregelt) ∧ pruefung .ja = (.pflicht, .pflicht) ∧ pruefung .offen = (.pflicht, .offen) ∧
    ermittlung .ja = .pflicht ∧ ermittlung .nein = .nichtGeregelt ∧ beweisaufnahme .ja = .pflicht ∧ beweisaufnahme .nein = .nichtGeregelt ∧
    vorhaltBedenken .ja true true = .befugnis ∧ vorhaltBedenken .ja false true = .nichtGeregelt ∧ vorhaltBedenken .ja true false = .nichtGeregelt ∧
    vorhaltBedenken .nein true true = .nichtGeregelt ∧ vorhaltBedenken .offen true true = .offen := by
  decide

theorem bao_vorhalt_vor_abweichung :
    vorhaltPflicht true true .ja = .pflicht ∧ vorhaltPflicht true false .ja = .nichtGeregelt ∧ vorhaltPflicht false true .ja = .nichtGeregelt ∧
    vorhaltPflicht true true .nein = .nichtGeregelt ∧ vorhaltPflicht true true .offen = .offen := by
  decide

/-! ## Gläubiger und Empfänger (§ 162) -/

/-- Lage einer beantragten Absetzung von Schulden, Lasten oder Aufwendungen (Beträge in Cent). -/
structure Absetzung where
  /-- Beantragter Betrag. -/
  beantragt : Nat
  /-- Die Behörde hat die genaue Bezeichnung der Gläubiger oder Empfänger verlangt. -/
  verlangt : Bool
  /-- Das Verlangen ist rechtmäßig, insbesondere keine unverschuldete tatsächliche Unmöglichkeit, den Empfänger zu nennen
      (VwGH 91/13/0154). -/
  verlangenRechtmaessig : Wertung
  /-- Betrag, für den die verlangten Angaben verweigert werden. -/
  verweigert : Nat
  /-- Betrag, für den ein anderer als der tatsächliche Empfänger angegeben wird (VwGH 2004/13/0076: gilt als Verweigerung). -/
  falschBenannt : Nat
  /-- Die Zahlung ist erwiesen. -/
  zahlungErwiesen : Bool
  deriving DecidableEq, Repr

/-- Ergebnis zu § 162 Abs 2. -/
inductive Kuerzung where
  /-- Ohne Verlangen der Behörde sagt § 162 nichts. -/
  | nichtGeregelt
  /-- So viel Cent sind nicht anzuerkennen (0: nichts nach § 162). -/
  | betrag (cent : Nat)
  /-- Offen, ob das Verlangen rechtmäßig ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 162 Abs 1: Kann die Behörde verlangen, die Gläubiger oder Empfänger zu bezeichnen? Nur bei beantragter Absetzung.
    @key p162/abs1 -/
def verlangenBefugnis (beantragtAbsetzung : Bool) : Stand := if beantragtAbsetzung then .befugnis else .nichtGeregelt

/-- § 162 Abs 2: Betrag, der wegen verweigerter Angaben nicht anzuerkennen ist (höchstens der beantragte). Ein anderer als der
    tatsächliche Empfänger gilt als Verweigerung (Rechtsprechung). Die Folge tritt nur ein, wenn das Verlangen rechtmäßig ist.
    @key p162/abs2 -/
def nichtAnzuerkennen (a : Absetzung) : Kuerzung :=
  if !a.verlangt then .nichtGeregelt
  else
    let betroffen := min (a.verweigert + a.falschBenannt) a.beantragt
    match a.verlangenRechtmaessig with
    | .ja => .betrag betroffen
    | .nein => .betrag 0
    | .offen => if betroffen = 0 then .betrag 0 else .offen

/-- Ob die Zahlung erwiesen ist, ändert an § 162 Abs 2 nichts. -/
theorem bao_zahlung_hilft_nicht (a : Absetzung) :
    nichtAnzuerkennen { a with zahlungErwiesen := true } = nichtAnzuerkennen { a with zahlungErwiesen := false } := rfl

/-- Rechtsprechungssatz (VwGH 2004/13/0076, `ECLI:AT:VWGH:2009:2004130076.X01`): Wer einen anderen als den tatsächlichen Empfänger
    nennt, steht wie jemand, der die Angabe verweigert. -/
theorem bao_falscher_empfaenger :
    nichtAnzuerkennen ⟨100000, true, .ja, 0, 30000, true⟩ = nichtAnzuerkennen ⟨100000, true, .ja, 30000, 0, true⟩ := by
  decide

theorem bao_empfaenger_beispiele :
    verlangenBefugnis true = .befugnis ∧ verlangenBefugnis false = .nichtGeregelt ∧
    nichtAnzuerkennen ⟨100000, true, .ja, 30000, 0, true⟩ = .betrag 30000 ∧
    nichtAnzuerkennen ⟨100000, true, .ja, 100000, 0, false⟩ = .betrag 100000 ∧
    nichtAnzuerkennen ⟨100000, true, .ja, 60000, 50000, false⟩ = .betrag 100000 ∧
    nichtAnzuerkennen ⟨100000, true, .ja, 0, 0, false⟩ = .betrag 0 ∧
    nichtAnzuerkennen ⟨100000, true, .nein, 30000, 0, false⟩ = .betrag 0 ∧
    nichtAnzuerkennen ⟨100000, true, .offen, 30000, 0, false⟩ = .offen ∧
    nichtAnzuerkennen ⟨100000, true, .offen, 0, 0, false⟩ = .betrag 0 ∧
    nichtAnzuerkennen ⟨100000, false, .ja, 30000, 0, false⟩ = .nichtGeregelt := by
  decide

/-! ## Vermutung der Richtigkeit der Bücher (§ 163) -/

/-- Umstände zu Büchern und Aufzeichnungen. -/
structure Buecher where
  /-- Sie entsprechen den §§ 131 und 131b. -/
  entsprechen : Wertung
  /-- Die Bemessungsgrundlagen können nicht ermittelt und berechnet werden. -/
  nichtBerechenbar : Bool
  /-- Eine Überprüfung der Richtigkeit und Vollständigkeit ist wegen Verletzung der Mitwirkungspflicht nicht möglich. -/
  nichtPruefbar : Bool
  /-- Ein sonstiger begründeter Anlass, die sachliche Richtigkeit zu bezweifeln. -/
  sonstigerAnlass : Wertung
  deriving DecidableEq, Repr

/-- § 163 Abs 2: Gibt es einen begründeten Anlass zum Zweifel? Die beiden genannten Fälle genügen (‚insbesondere‘), sonst entscheidet das
    Gesamtbild.
    @key p163/abs2 -/
def anlass (b : Buecher) : Wertung :=
  Wertung.oder (Wertung.ofBool (b.nichtBerechenbar || b.nichtPruefbar)) b.sonstigerAnlass

/-- § 163 Abs 1: Sind die Bücher der Abgabenerhebung zugrunde zu legen (Vermutung ordnungsmäßiger Führung)? `nein` heißt nur: Die
    Vermutung des § 163 gilt nicht, nicht dass die Bücher falsch wären.
    @key p163/abs1 -/
def vermutung (b : Buecher) : Wertung := Wertung.und b.entsprechen (Wertung.nicht (anlass b))

/-- Bücher ohne jeden Mangel (Beispiel). -/
def musterBuecher : Buecher := ⟨.ja, false, false, .nein⟩

theorem bao_buecher_beispiele :
    vermutung musterBuecher = .ja ∧ vermutung { musterBuecher with entsprechen := .nein } = .nein ∧
    vermutung { musterBuecher with nichtBerechenbar := true } = .nein ∧ vermutung { musterBuecher with nichtPruefbar := true } = .nein ∧
    vermutung { musterBuecher with sonstigerAnlass := .ja } = .nein ∧ vermutung { musterBuecher with sonstigerAnlass := .offen } = .offen ∧
    vermutung { musterBuecher with entsprechen := .offen } = .offen := by
  decide

/-! ## Vorlage der Bücher (§ 164) und andere Personen (§ 165) -/

/-- § 164 Abs 1: Die Auskunft genügt nicht oder es bestehen Bedenken gegen ihre Richtigkeit. -/
def vorlageVoraussetzungen (auskunftGenuegtNicht bedenken : Wertung) : Wertung := Wertung.oder auskunftGenuegtNicht bedenken

/-- § 164 Abs 1 Satz 1: Soll die Behörde die Vorlage von Büchern schon verlangen? ‚erst … wenn‘: Ohne die Voraussetzungen nein; liegen
    sie vor, folgt daraus noch kein Soll (offen).
    @key p164/abs1/satz1 -/
def vorlageSoll (auskunftGenuegtNicht bedenken : Wertung) : Wertung :=
  match vorlageVoraussetzungen auskunftGenuegtNicht bedenken with
  | .nein => .nein
  | _ => .offen

/-- § 164 Abs 1 Satz 2: Muss der Abgabepflichtige Wertsachen vorlegen und Einsicht in verschlossene Behältnisse geben?
    @key p164/abs1/satz2 -/
def wertsachenPflicht (verlangt : Bool) (auskunftGenuegtNicht bedenken : Wertung) (gefahrImVerzug : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool verlangt)
    (Wertung.oder (vorlageVoraussetzungen auskunftGenuegtNicht bedenken) (Wertung.ofBool gefahrImVerzug))

/-- Wo die Bücher eingesehen werden. -/
inductive Einsichtsort where
  /-- Tunlichst in den Geschäftsräumen oder in der Wohnung. -/
  | tunlichstBeimPflichtigen
  /-- § 164 Abs 2 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 164 Abs 2: Auf Verlangen des Abgabepflichtigen tunlichst in seinen Geschäftsräumen oder seiner Wohnung.
    @key p164/abs2 -/
def einsichtsort (verlangt : Bool) : Einsichtsort := if verlangt then .tunlichstBeimPflichtigen else .nichtGeregelt

/-- § 165 Satz 1: Sollen schon andere Personen befragt oder zur Vorlage herangezogen werden? ‚erst dann … wenn‘: Ohne die
    Voraussetzungen nein; liegen sie vor, folgt daraus noch kein Soll (offen). `nichtZumZiel`: Die Verhandlungen mit dem
    Abgabepflichtigen führen nicht zum Ziel; `keinErfolg`: sie versprechen keinen Erfolg. Dieselben Voraussetzungen gelten für Zeugen,
    Sachverständige und Augenschein (§§ 169 bis 182, Satz 2).
    @key p165/t1/satz1, p165/t1/satz2 -/
def andereSoll (nichtZumZiel keinErfolg : Wertung) : Wertung :=
  match Wertung.oder nichtZumZiel keinErfolg with
  | .nein => .nein
  | _ => .offen

theorem bao_vorlage_beispiele :
    vorlageSoll .nein .nein = .nein ∧ vorlageSoll .ja .nein = .offen ∧ vorlageSoll .nein .ja = .offen ∧ vorlageSoll .offen .nein = .offen ∧
    wertsachenPflicht true .nein .nein false = .nein ∧ wertsachenPflicht true .nein .nein true = .ja ∧
    wertsachenPflicht false .ja .ja true = .nein ∧ wertsachenPflicht true .ja .nein false = .ja ∧
    einsichtsort true = .tunlichstBeimPflichtigen ∧ einsichtsort false = .nichtGeregelt ∧
    andereSoll .nein .nein = .nein ∧ andereSoll .ja .nein = .offen ∧ andereSoll .nein .ja = .offen := by
  decide

end AustrianLawLean.BAO.Erklaerungspruefung161
