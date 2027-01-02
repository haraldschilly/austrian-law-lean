import AustrianLawLean.EisbG.Bahnarten
import AustrianLawLean.EisbG.Konzession

/-!
# Nicht-öffentliche Bahnen: Genehmigung, Werksverkehr, beschränkt-öffentlicher Verkehr (§§ 17a bis 17c EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 17a (`NOR40078932`), § 17b (`NOR40134551`), § 17c (`NOR40263668`).

Dass die Genehmigung nötig ist (§ 17), rechnet `EisbG/Genehmigung.lean`. Sie hat dingliche Wirkung: Sie geht mit der Bahn auf den Rechtsnachfolger über.

* **Genehmigung:** nur bei Gemeinnützigkeit (§ 17a Abs 2, wie § 14a Abs 3).
* **Werksverkehr:** unentgeltlich, für Beschäftigte und Sicherheitspersonal; erweitert für weitere Personen durch Bescheid.
* **Beschränkt-öffentlicher Verkehr:** auch gegen Entgelt, ohne Beförderungspflicht.
* **Verzeichnis:** Die Anschlussbahnen stehen in einem öffentlichen Verzeichnis (§ 17c).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "EisenbahnG 1957 §…" --gericht Vwgh` und `--gericht Vfgh` sowie `ris.py judikatur "EisbG §…" --gericht Justiz` (der OGH führt das Gesetz als „EisbG“; unter „EisenbahnG 1957“ gibt es dort keine Treffer). Gelesen sind die Rechtssätze, nicht die Entscheidungstexte.
Treffer VwGH/VfGH/OGH: § 17 42/3/0, § 17a 6/0/0, § 17b 8/0/0, § 17c 0/0/0. Viele Rechtssätze zu § 17 betreffen den früheren § 17 (Konzession).

* **VwGH Ro 2021/03/0031** (ECLI:AT:VWGH:2022:RO2021030031.J02): »Eine "Museumsbahn", die nicht als Anschlussbahn oder Materialbahn zu qualifizieren ist, wäre nach § 17 EisenbahnG 1957 also nicht genehmigungsfähig.« Ebenso Ra 2024/03/0012. Das ist `genehmigungsfaehigNachParagraph17`.
* **VwGH Ra 2024/03/0012** (ECLI:AT:VWGH:2025:RA2024030012.L03): Bau, Betrieb und Verkehrsdienste auf nicht-öffentlichen Bahnen sind trennbare Genehmigungsgegenstände.
* **VwGH Ra 2022/03/0249** (ECLI:AT:VWGH:2023:RA2022030249.L04): Für die Zulassung eines (erweiterten) Werksverkehrs sind die Voraussetzungen und Unterlagen des § 17a Abs 1 und 2 nicht anzuwenden; maßgeblich ist § 17b Abs 1 und 2. `fehlendeBeilagen` betrifft nur die Genehmigung nach § 17.
* **VwGH Ra 2025/03/0034** (ECLI:AT:VWGH:2026:RA2025030034.L02): Mit der Genehmigung nach § 17 wird man Eisenbahnunternehmen.

## Annahmen

* Zeitlich: Gerechnet wird die geltende Fassung. § 9b, § 12 Abs 1a, § 14c, § 15c, § 15j Abs 2, § 17 und § 17c gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar.
* Vor der Novelle BGBl I 125/2006 erteilte Genehmigungen zum Bau und Betrieb berechtigen weiterhin zu Verkehrsdiensten (§ 240 Abs 1).
* § 17b Abs 4: „Noch bis ein Jahr vor Antragstellung“ heißt, dass die Bahn höchstens ein Jahr vor dem Antrag aufgehört hat, öffentlich zu sein.

## Nicht modelliert

* @nicht-modelliert 10011302/p17a/abs4: Die Genehmigung kann mit der Baugenehmigung verbunden werden; Ermessen der Behörde.
* @nicht-modelliert 10011302/p17c/abs1/satz1: Führung eines öffentlichen Verzeichnisses durch die Schieneninfrastruktur-Dienstleistungsgesellschaft, Behördenaufgabe.
* @nicht-modelliert 10011302/p17c/abs1/satz2: offene und nichtdiskriminierende Zugänglichkeit des Verzeichnisses.
* @nicht-modelliert 10011302/p17c/abs2: Verordnungsermächtigung zu Angaben, Form und Umfang der Meldungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17a bis 17c EisbG: Unterlagen, Gemeinnützigkeit, Werksverkehr und beschränkt-öffentlicher Verkehr, Meldung der Anschlussbahnen | `eisbg_werksverkehr_gaeste_ausgenommen`, `eisbg_pruefung_entfaellt_nur_ein_jahr`

namespace AustrianLawLean.EisbG.NichtOeffentlich

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Genehmigung (§§ 17, 17a) -/

/-- § 17 und § 8 Abs 2: Ist für diese nicht-öffentliche Bahn überhaupt die Genehmigung nötig? Für ausgenommene Bahnen gilt das Gesetz nicht.
    * @key 10011302/p17/t1/satz1 -/
def genehmigungNoetig (art : Genehmigung.Bahnart) (beschraenktOeffentlich bestandteilBetrieb feldbahn : Bool) : Bool :=
  Bahnarten.gesetzAnwendbar art beschraenktOeffentlich bestandteilBetrieb feldbahn && !Genehmigung.oeffentlich art

/-- VwGH Ro 2021/03/0031, Ra 2024/03/0012: § 17 erfasst nur Anschluss- und Materialbahnen. Eine Personenbahn (etwa eine Museumsbahn), die weder das eine noch das andere ist, ist danach nicht genehmigungsfähig. `ja` gibt es nie, weil die übrigen Voraussetzungen (§§ 17a, 17b) fehlen.
    * @key 10011302/p17/t1/satz1 -/
def genehmigungsfaehigNachParagraph17 (anschlussbahn materialbahn : Wertung) : Wertung :=
  if oder anschlussbahn materialbahn = .nein then .nein else .offen

/-- **Keine Museumsbahn nach § 17:** Nur Anschluss- und Materialbahnen kommen in Betracht. -/
theorem eisbg_museumsbahn_nicht_nach_17 :
    genehmigungsfaehigNachParagraph17 .nein .nein = .nein ∧ genehmigungsfaehigNachParagraph17 .ja .nein = .offen ∧
    genehmigungsfaehigNachParagraph17 .nein .ja = .offen ∧ genehmigungsfaehigNachParagraph17 .offen .nein = .offen := by decide

/-- § 17 Satz 1 zweiter Halbsatz: Dem Genehmigungsbescheid kommt dingliche Wirkung zu; er bindet auch den Rechtsnachfolger in der Bahn. -/
def genehmigungGehtUeber (bahnUebertragen genehmigungVorhanden : Bool) : Bool := bahnUebertragen && genehmigungVorhanden

example :
    genehmigungNoetig .anschlussbahn false true false = true ∧ genehmigungNoetig .materialbahn false true false = false ∧
    genehmigungNoetig .materialbahn true true false = true ∧ genehmigungNoetig .hauptbahn false false false = false ∧
    genehmigungNoetig .anschlussbahn false false true = false ∧ genehmigungGehtUeber true true = true ∧ genehmigungGehtUeber true false = false ∧
    genehmigungGehtUeber false true = false := by decide

/-- § 17a Abs 1: Beizulegen sind Darstellung des Bauvorhabens, Bauentwurf und Bau- und Betriebsprogramm.
    * @key 10011302/p17a/abs1/satz1
    * @key 10011302/p17a/abs1/satz2 -/
def beilagen : List Konzession.Beilage := [.darstellungBauvorhaben, .bauentwurf, .bauUndBetriebsprogramm]

/-- § 17a Abs 1: Welche Beilagen fehlen? -/
def fehlendeBeilagen (vorhanden : List Konzession.Beilage) : List Konzession.Beilage := beilagen.filter (fun b => !vorhanden.contains b)

example : fehlendeBeilagen [] = beilagen ∧ fehlendeBeilagen [.bauentwurf] = [.darstellungBauvorhaben, .bauUndBetriebsprogramm] ∧ fehlendeBeilagen beilagen = [] := by decide

/-- § 17a Abs 2: Die Genehmigung darf nur bei Gemeinnützigkeit erteilt werden (dieselbe Abwägung wie § 14a Abs 3).
    * @key 10011302/p17a/abs2 -/
def erteilungNachInteressen (interessenStehenEntgegen interesseUeberwiegt : Wertung) : Wertung :=
  Konzession.verleihungNachInteressen (Konzession.gemeinnuetzig interessenStehenEntgegen interesseUeberwiegt)

example : erteilungNachInteressen .ja .nein = .nein ∧ erteilungNachInteressen .nein .nein = .offen ∧ erteilungNachInteressen .ja .ja = .offen := by decide

/-- Was über einen Werks- oder beschränkt-öffentlichen Verkehr im Genehmigungsbescheid zu entscheiden ist. -/
inductive Bescheidpunkt where
  | obZugelassen
  | bedingungen
  | dauer
  | erleichterungen
  deriving DecidableEq, Repr

/-- § 17a Abs 3: Nur auf Antrag ist in der Genehmigung über Zulassung, Bedingungen, Dauer und Erleichterungen zu entscheiden.
    * @key 10011302/p17a/abs3 -/
def zuEntscheiden (antrag : Bool) : List Bescheidpunkt := if antrag then [.obZugelassen, .bedingungen, .dauer, .erleichterungen] else []

example : zuEntscheiden false = [] ∧ zuEntscheiden true = [.obZugelassen, .bedingungen, .dauer, .erleichterungen] := by decide

/-! ## Werksverkehr und beschränkt-öffentlicher Verkehr (§ 17b) -/

/-- Der Verkehr, der zugelassen ist. -/
inductive Zulassung where
  | werksverkehr
  /-- Erweiterter Werksverkehr: Zulassung durch Bescheid der Behörde. -/
  | erweiterterWerksverkehr
  | beschraenktOeffentlich
  deriving DecidableEq, Repr

/-- § 17b Abs 1: Werks- oder beschränkt-öffentlicher Verkehr kann nur zugelassen werden, wenn die technische Ausstattung hinreichende Sicherheit bietet.
    * @key 10011302/p17b/abs1 -/
def zulassungMoeglich (ausreichendSicher : Wertung) : Wertung := if ausreichendSicher = .nein then .nein else .offen

/-- Wer befördert werden soll. -/
inductive Fahrgast where
  /-- Beschäftigte für die Sicherheit des Betriebes und Verkehrs, oder Angehörige des Unternehmens. -/
  | arbeitskraftFuerBahnOderUnternehmen
  /-- Person, deren Beförderung im öffentlichen Interesse geboten erscheint. -/
  | oeffentlichesInteresse
  /-- Person, die das Unternehmen oder dessen Arbeitskräfte zu sich kommen lassen. -/
  | besucher (gastEinesGastOderSchankgewerbes : Bool)
  | sonstigePerson
  | gueter
  deriving DecidableEq, Repr

/-- § 17b Abs 2 und 3: Deckt die Zulassung die Beförderung? `entgelt`: Es wird ein Entgelt eingehoben. `vomBescheidErfasst`: Die Person oder das Gut gehört zu dem Umfang, den der Bescheid zulässt (beim erweiterten Werksverkehr die zugelassenen Personen, beim beschränkt-öffentlichen Verkehr der abgegrenzte Kreis). Werksverkehr ist unentgeltlich; der beschränkt-öffentliche geht über ihn hinaus und darf etwas kosten. **Lesart:** Er schließt den unentgeltlichen Werksverkehr der eigenen Arbeitskräfte ein; gegen Entgelt sind auch sie nur gedeckt, wenn sie zum abgegrenzten Kreis gehören. `false` heißt: von dieser Zulassung nicht gedeckt.
    * @key 10011302/p17b/abs2/satz1
    * @key 10011302/p17b/abs2/satz2
    * @key 10011302/p17b/abs3/satz1
    * @key 10011302/p17b/abs3/satz2 -/
def gedeckt (z : Zulassung) (f : Fahrgast) (entgelt vomBescheidErfasst : Bool) : Bool :=
  match z, f with
  | .werksverkehr, .arbeitskraftFuerBahnOderUnternehmen => !entgelt
  | .werksverkehr, _ => false
  | .erweiterterWerksverkehr, .arbeitskraftFuerBahnOderUnternehmen => !entgelt
  | .erweiterterWerksverkehr, .oeffentlichesInteresse => !entgelt && vomBescheidErfasst
  | .erweiterterWerksverkehr, .besucher gast => !entgelt && !gast && vomBescheidErfasst
  | .erweiterterWerksverkehr, _ => false
  | .beschraenktOeffentlich, .arbeitskraftFuerBahnOderUnternehmen => !entgelt || vomBescheidErfasst
  | .beschraenktOeffentlich, _ => vomBescheidErfasst

/-- **Gäste eines Gasthauses** fallen auch nicht unter den erweiterten Werksverkehr, zugelassene Besucher des Unternehmens schon; Werksverkehr ist immer unentgeltlich. -/
theorem eisbg_werksverkehr_gaeste_ausgenommen :
    gedeckt .erweiterterWerksverkehr (.besucher false) false true = true ∧ gedeckt .erweiterterWerksverkehr (.besucher true) false true = false ∧
    gedeckt .erweiterterWerksverkehr (.besucher false) true true = false ∧ gedeckt .erweiterterWerksverkehr (.besucher false) false false = false ∧
    gedeckt .werksverkehr (.besucher false) false true = false ∧ gedeckt .werksverkehr .arbeitskraftFuerBahnOderUnternehmen false false = true ∧
    gedeckt .werksverkehr .arbeitskraftFuerBahnOderUnternehmen true true = false ∧ gedeckt .erweiterterWerksverkehr .arbeitskraftFuerBahnOderUnternehmen false false = true ∧
    gedeckt .erweiterterWerksverkehr .arbeitskraftFuerBahnOderUnternehmen true true = false ∧
    gedeckt .erweiterterWerksverkehr .oeffentlichesInteresse false true = true ∧ gedeckt .erweiterterWerksverkehr .oeffentlichesInteresse true true = false ∧
    gedeckt .erweiterterWerksverkehr .oeffentlichesInteresse false false = false ∧ gedeckt .erweiterterWerksverkehr .gueter false true = false := by decide

/-- **Beschränkt-öffentlicher Verkehr** ist auch gegen Entgelt möglich, aber nur im abgegrenzten Umfang; die eigenen Arbeitskräfte sind unentgeltlich immer erfasst. -/
theorem eisbg_beschraenkt_oeffentlich_nur_abgegrenzt :
    gedeckt .beschraenktOeffentlich .gueter true true = true ∧ gedeckt .beschraenktOeffentlich .sonstigePerson true true = true ∧
    gedeckt .beschraenktOeffentlich .sonstigePerson false false = false ∧ gedeckt .beschraenktOeffentlich .arbeitskraftFuerBahnOderUnternehmen false false = true ∧
    gedeckt .beschraenktOeffentlich .arbeitskraftFuerBahnOderUnternehmen true false = false ∧ gedeckt .beschraenktOeffentlich .arbeitskraftFuerBahnOderUnternehmen true true = true := by decide

/-- § 17b Abs 3 Satz 1: Beschränkt-öffentlicher Verkehr setzt einen abgrenzbaren Kreis und eine Ausstattung wie eine öffentliche Bahn voraus.
    Fehlt eines, ist die Zulassung ausgeschlossen. Entfällt die Ermittlung zur Ausstattung nach Abs 4 (`ermittlungEntfaellt`), ist `ausstattungWieOeffentlich` mit `ja` einzugeben. -/
def beschraenktZulassungMoeglich (abgrenzbar ausstattungWieOeffentlich : Wertung) : Wertung :=
  if und abgrenzbar ausstattungWieOeffentlich = .nein then .nein else .offen

/-- § 17b Abs 4: Ob die Ausstattung der einer öffentlichen Bahn entspricht, muss nicht ermittelt werden, wenn die Bahn noch bis ein Jahr vor Antragstellung eine öffentliche war. `endeOeffentlich` ist der letzte Tag als öffentliche Bahn (`none`: nie öffentlich).
    * @key 10011302/p17b/abs4 -/
def ermittlungEntfaellt (endeOeffentlich : Option Datum) (antrag : Datum) : Bool :=
  match endeOeffentlich with
  | none => false
  | some e => Datum.le e antrag && Datum.le antrag (e.plusJahre 1)

/-- **Ein Jahr:** Die Ermittlung entfällt am Jahrestag noch, am Tag danach nicht mehr. -/
theorem eisbg_pruefung_entfaellt_nur_ein_jahr :
    ermittlungEntfaellt (some ⟨2026, 5, 31⟩) ⟨2027, 5, 31⟩ = true ∧ ermittlungEntfaellt (some ⟨2026, 5, 31⟩) ⟨2027, 6, 1⟩ = false ∧
    ermittlungEntfaellt (some ⟨2026, 5, 31⟩) ⟨2026, 5, 31⟩ = true ∧ ermittlungEntfaellt (some ⟨2026, 5, 31⟩) ⟨2026, 5, 30⟩ = false ∧
    ermittlungEntfaellt none ⟨2027, 1, 2⟩ = false := by decide +kernel

/-- § 17b Abs 5: Die Zulassung ist zu entziehen, wenn die maßgebenden Voraussetzungen nicht mehr erfüllt werden.
    * @key 10011302/p17b/abs5 -/
def zulassungZuEntziehen (voraussetzungenNochErfuellt : Wertung) : Wertung := voraussetzungenNochErfuellt.nicht

/-! ## Anschlussbahnverzeichnis (§ 17c Abs 3) -/

/-- § 17c Abs 3: Sind Daten einer von einer Gebietskörperschaft betriebenen Anschlussbahn zu melden? Nur soweit Interessen der umfassenden Landesverteidigung nicht entgegenstehen. Ergebnis: dieser Teil der Daten ist zu melden.
    * @key 10011302/p17c/abs3 -/
def datenZuMelden (gebietskoerperschaft landesverteidigungStehtEntgegen : Bool) : Bool :=
  !(gebietskoerperschaft && landesverteidigungStehtEntgegen)

example :
    zulassungMoeglich .nein = .nein ∧ zulassungMoeglich .ja = .offen ∧ beschraenktZulassungMoeglich .nein .ja = .nein ∧ beschraenktZulassungMoeglich .ja .nein = .nein ∧
    beschraenktZulassungMoeglich .ja .ja = .offen ∧ beschraenktZulassungMoeglich .offen .ja = .offen ∧
    zulassungZuEntziehen .nein = .ja ∧ zulassungZuEntziehen .ja = .nein ∧ zulassungZuEntziehen .offen = .offen ∧
    datenZuMelden true true = false ∧ datenZuMelden true false = true ∧ datenZuMelden false true = true := by decide

end AustrianLawLean.EisbG.NichtOeffentlich
