import AustrianLawLean.VersVG.Regress

/-!
# Die versicherte Sache wird verkauft (§§ 69 bis 73 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 69 (`NOR12026489`), § 70 (`NOR12037688`), § 71 (`NOR12037689`), § 72 (`NOR40138462`), § 73 (`NOR12026493`). Frühere Fassungen: § 70 (`NOR12026490`), § 71 (`NOR12026491`), § 72 (`NOR12026492`).

Wer ein Haus oder ein Auto kauft, bekommt die Versicherung mit.

* **Der Vertrag geht über,** sobald man Eigentümer ist. Bei einem Haus ist das die Eintragung im Grundbuch, wirksam ab dem Tag des Antrags.
* **Der Käufer kann kündigen,** mit einem Monat Zeit ab dem Erwerb, sofort oder zum Ende der Versicherungsperiode. Bei einem Haus läuft der Monat ab der Zustellung des Grundbuchsbeschlusses. Wusste er nichts von der Versicherung, läuft er ab dem Tag, an dem er davon erfährt.
* **Auch der Versicherer kann kündigen,** binnen eines Monats ab Kenntnis vom Verkauf und mit einem Monat Frist.
* **Prämie:** Für die laufende Periode haften beide. Wird gekündigt, zahlt nur der Verkäufer.
* **Melden:** Der Verkauf ist dem Versicherer unverzüglich zu melden. Sonst kann der Schutz nach einem Monat verloren gehen.
* **Ausnahmen:** Ist Ware für den Transport versichert, muss niemand den Verkauf melden (§ 142, `VersVG.Transport.mussMelden`). Bei einem einzeln verkauften Tier endet der Vertrag (§ 128, `VersVG.Tier.vertragEndet`).
* **Erben ist kein Kauf:** Erben übernehmen den Vertrag, können ihn aber nicht aus diesem Grund kündigen.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 69 bis 73 (Justiz), dazu Suche in den Entscheidungstexten.

*Was ein Verkauf ist*

* **OGH RS0080616** (`ECLI:AT:OGH0002:1979:RS0080616`): »jede Eigentumsübertragung durch rechtsgeschäftliche Einzelrechtsnachfolge«. **OGH RS0018882** (`ECLI:AT:OGH0002:1974:RS0018882`): Auch eine Schenkung. **OGH RS0062073** (`ECLI:AT:OGH0002:1979:RS0062073`): Auch die Einbringung durch einen Kommanditisten in eine neue Kommanditgesellschaft.
* **OGH RS0114787** (`ECLI:AT:OGH0002:2001:RS0114787`): Eine Verschmelzung von Kapitalgesellschaften nicht. **OGH RS0060089** (`ECLI:AT:OGH0002:1978:RS0060089`): Auch nicht, wenn nur die Gesellschafter einer GmbH wechseln.
* **OGH 7 Ob 5/25y** (`ECLI:AT:OGH0002:2025:0070OB00005.25Y.0319.000`), **OGH RS0135349** (`ECLI:AT:OGH0002:2025:RS0135349`): Wer erbt, kann nicht nach § 70 kündigen, auch nicht nach einem Übereinkommen unter den Erben.

*Kündigung durch den Käufer*

* **OGH RS0113297** (`ECLI:AT:OGH0002:2000:RS0113297`): Wer »mehr als 50 % der Anteile an der Liegenschaft« erwirbt, kann kündigen. **OGH RS0080745** (`ECLI:AT:OGH0002:1935:RS0080745`): Wer eine Hälfte kauft und die andere erbt, nicht.
* **OGH RS0013443** (`ECLI:AT:OGH0002:1955:RS0013443`): Mehrere Käufer müssen gemeinsam kündigen. Weist der Versicherer die Kündigung eines Einzelnen nicht zurück, gilt sie für alle.
* **OGH RS0080769** (`ECLI:AT:OGH0002:1959:RS0080769`): Eigentümer eines Hauses ist man ab dem Tag, an dem das Grundbuchsgesuch eingelangt ist, wenn es bewilligt wird. **OGH RS0080782** (`ECLI:AT:OGH0002:1980:RS0080782`): Das Kündigungsrecht »erlischt erst einen Monat nach Zustellung des Verbücherungsbeschlusses«.
* **OGH RS0080785** (`ECLI:AT:OGH0002:1976:RS0080785`): Eine Kündigung, bevor man Eigentümer ist, gilt nicht und wird auch später nicht gültig. **OGH RS0014563** (`ECLI:AT:OGH0002:1976:RS0014563`): Man muss sie wiederholen.
* **OGH RS0080749** (`ECLI:AT:OGH0002:1989:RS0080749`): Dass er von der Versicherung nichts wusste, muss der Käufer beweisen.
* **OGH RS0080729** (`ECLI:AT:OGH0002:1935:RS0080729`): Nennt die Kündigung einen späteren Tag innerhalb des Monats, gilt sie, wenn der Versicherer nicht rechtzeitig widerspricht.

*Prämie, Schaden, Meldung*

* **OGH RS0112254** (`ECLI:AT:OGH0002:1999:RS0112254`): Nach einer Kündigung trifft auch eine Nachzahlung den Verkäufer.
* **OGH RS0080670** (`ECLI:AT:OGH0002:1963:RS0080670`): Ein Schaden vor dem Verkauf steht dem Verkäufer zu, auch wenn das Geld erst später fällig wird.
* **OGH RS0080610** (`ECLI:AT:OGH0002:1953:RS0080610`): Der Käufer übernimmt den Vertrag, wie er ist, auch mit unbezahlter erster Prämie.
* **OGH RS0080790** (`ECLI:AT:OGH0002:1978:RS0080790`): Ohne Verschulden des Käufers an der fehlenden Meldung bleibt der Schutz. **OGH RS0080786** (`ECLI:AT:OGH0002:1978:RS0080786`): Das muss er beweisen.
* **OGH RS0115855** (`ECLI:AT:OGH0002:2001:RS0115855`): Es zählt nur, ob der Verkauf den Schaden beeinflusst hat, nicht, was der Versicherer bei einer Meldung getan hätte.
* **OGH RS0080718** (`ECLI:AT:OGH0002:1936:RS0080718`) (aus 1936, zu einem Haus): Bei einer Versteigerung genügt der Zuschlag nicht; dazu muss die Übernahme des Besitzes oder die Eintragung kommen.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 70 und 71.

## Befunde

* **Ein Haus gekauft und die Meldung vergessen:** Meist schadet es seit 1995 nicht, weil der Verkauf auf Brand oder Rohrbruch keinen Einfluss hat (`versvg_verkauf_nicht_gemeldet`). Wer absichtlich schweigt, verliert den Schutz trotzdem.
* **Zu früh gekündigt ist nicht gekündigt** (`versvg_verkauf_kuendigung`): Wer schon beim Kaufvertrag kündigt, muss es nach der Eintragung noch einmal tun.
* **Wer kündigt, zahlt die Prämie nicht** (`versvg_verkauf_praemie`): auch nicht die Zeit, in der er schon Eigentümer und versichert war. Kündigt der Versicherer, gilt dasselbe.

## Auslegung

* **Monat:** Es zählt der Tag, an dem die Kündigung ankommt. Endet er an einem Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 ABGB). Der Monat nach der versäumten Meldung verschiebt sich nicht.
* **Schaden am Tag des Übergangs:** `offen`, wem das Geld zusteht; die Funktion kennt keine Uhrzeit. Zahlt der Versicherer dann ahnungslos an den Verkäufer, ist er in jedem Fall frei.
* **Einbringung und Verschmelzung:** Entschieden sind die Einbringung in eine Kommanditgesellschaft und die Verschmelzung von Kapitalgesellschaften. Das Modell wendet beides auf andere Personengesellschaften und Gesellschaften an, weil es auf Einzel- oder Gesamtrechtsnachfolge ankommt (Folgerung).
* **Andere Termine:** Kündigt der Käufer zu einem anderen Tag als sofort oder zum Ende der Periode, gibt es kein Ergebnis.
* **Zwangsversteigerung:** Als Erwerb zählt im Modell der Tag, an dem Zuschlag und Übernahme oder Eintragung vorliegen.

## Zeitlicher Bereich

§ 71: Es zählt der Tag des Versicherungsfalls. Seit 1995 hilft es, wenn der Verkauf keinen Einfluss hatte; diese Regel steht nicht in der Liste des § 191b Abs 2 und gilt darum auch für ältere Verträge. Versicherungsfälle vor dem 6. April 1959: kein Ergebnis. § 70 Abs 3: In Verträgen vor 1995 zahlte der Verkäufer nach einer Kündigung bis zum Ende der Periode, in neueren nur bis zum Ende des Vertrags (§ 40).

## Nicht modelliert

* @nicht-modelliert p72/t1/satz2: Welche Form der Vertrag für die Kündigung des Käufers und die Meldung verlangen darf: geschriebene Form immer, Schriftform nur nach `VersVG.Form.schriftformKlausel`; in Vereinbarungen vor Juli 2012 Schriftform immer.
* Kfz-Haftpflicht: Dort gelten eigene Regeln (§§ 158c, 158f und KHVG).
* Kosten, die dem Versicherer durch die fehlende Meldung entstehen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69 bis 73 VersVG (Veräußerung der versicherten Sache: Übergang, Kündigung, Prämie, Anzeige), OGH RS0080616, RS0113297, RS0080782, 7 Ob 5/25y | `versvg_verkauf_was_zaehlt`, `versvg_verkauf_schaden`, `versvg_verkauf_kuendigung`, `versvg_verkauf_ende`, `versvg_verkauf_versicherer`, `versvg_verkauf_mehrere`, `versvg_verkauf_praemie`, `versvg_verkauf_nicht_gemeldet`, `versvg_verkauf_altes_recht`, `versvg_verkauf_klausel`

namespace AustrianLawLean.VersVG.Veraeusserung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Anzeigepflicht (Einfluss Leistung gemeinsam trotzVerletzung)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)

/-! ## Was als Verkauf zählt -/

/-- Wie jemand zu der versicherten Sache kommt. -/
inductive Weg where
  /-- Kauf, Tausch. -/
  | kauf
  /-- Schenkung. -/
  | schenkung
  /-- Einbringung in eine neu gegründete Personengesellschaft, entschieden für eine Kommanditgesellschaft. -/
  | einbringung
  /-- Zwangsversteigerung. -/
  | versteigerung
  /-- Erbschaft, auch nach einem Übereinkommen unter den Erben. -/
  | erbschaft
  /-- Verschmelzung von Gesellschaften, entschieden für Kapitalgesellschaften. -/
  | verschmelzung
  /-- Nur die Anteile an der GmbH, der die Sache gehört, wechseln. -/
  | gmbhAnteile
  deriving DecidableEq, Repr

/-- **§ 69 Abs 1, § 73 mit der Rechtsprechung:** Gelten §§ 69 bis 72, also Übergang des Vertrags und besonderes Kündigungsrecht?

* @key p69/abs1/satz1
* @key p73/t1/satz1 -/
def istVeraeusserung : Weg → Bool
  | .kauf | .schenkung | .einbringung | .versteigerung => true
  | .erbschaft | .verschmelzung | .gmbhAnteile => false

/-- Verkäufer oder Käufer. -/
inductive Partei where
  /-- Wer die Sache hergibt. -/
  | veraeusserer
  /-- Wer sie bekommt. -/
  | erwerber
  deriving DecidableEq, Repr

/-- **§ 69 Abs 1 mit OGH RS0080670:** Wem steht das Geld für einen Schaden am Tag `schaden` zu? `none`: Schaden am Tag des Übergangs, nicht zu entscheiden. -/
def bekommt (uebergang schaden : Datum) : Option Partei :=
  if Datum.lt schaden uebergang then some .veraeusserer else if schaden = uebergang then none else some .erwerber

/-- **§ 69 Abs 1, 3:** Ist der Versicherer frei, wenn er an den Verkäufer zahlt? Immer, wenn der Schaden vor dem Übergang eintrat; dann gehört das Geld dem Verkäufer. Sonst nur, solange er vom Verkauf nichts wusste.

* @key p69/abs3/satz1 -/
def zahlungAnVeraeusserer (uebergang schaden : Datum) (kenntnis : Option Datum) (zahlung : Datum) : Wertung :=
  match bekommt uebergang schaden with
  | some .veraeusserer => .ja
  | some .erwerber => Regress.befreit kenntnis zahlung
  | none => (Regress.befreit kenntnis zahlung).oder .offen

/-! ## Kündigung -/

/-- Ab wann der Monat für die Kündigung nach Art der Sache läuft. -/
inductive Zustellung where
  /-- Bewegliche Sache: kein Grundbuch, es zählt der Tag des Eigentums. -/
  | beweglich
  /-- Haus oder Grundstück, der Grundbuchsbeschluss ist noch nicht zugestellt. Der Monat läuft noch nicht. -/
  | ausstaendig
  /-- Haus oder Grundstück, der Grundbuchsbeschluss wurde an diesem Tag zugestellt. -/
  | zugestellt (d : Datum)
  deriving DecidableEq, Repr

/-- Der Erwerb. -/
structure Erwerb where
  /-- Tag, an dem das Eigentum übergeht; im Grundbuch der Tag, an dem das bewilligte Gesuch einlangte. -/
  eigentum : Datum
  /-- Bewegliche Sache oder Stand der Zustellung des Grundbuchsbeschlusses. -/
  beschluss : Zustellung
  /-- Tag, an dem der Käufer von der Versicherung erfuhr. `none`: noch gar nicht. -/
  kenntnis : Option Datum
  deriving DecidableEq, Repr

/-- Der spätere von zwei Tagen. -/
def spaeterer (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- **§ 70 Abs 2:** Ist die Kündigung des Käufers rechtzeitig, die am Tag `zugang` ankommt?

* @key p70/abs2/satz2 -/
def erwerberRechtzeitig (e : Erwerb) (zugang : Datum) (k : Fristkalender := argKalender) : Wertung :=
  if Datum.lt zugang e.eigentum then .nein
  else match e.kenntnis, e.beschluss with
    | none, _ | _, .ausstaendig => .ja
    | some t, .beweglich => inFrist k ((spaeterer e.eigentum t).plusMonate 1) zugang
    | some t, .zugestellt d => inFrist k ((spaeterer d t).plusMonate 1) zugang

/-- Zu welchem Tag der Käufer kündigt. -/
inductive Termin where
  /-- Sofort. -/
  | sofort
  /-- Zum Ende der laufenden Versicherungsperiode. -/
  | periodenende
  /-- Zu einem anderen Tag. -/
  | andererTag
  deriving DecidableEq, Repr

/-- **§ 70 Abs 2 Satz 1:** Wann endet der Vertrag durch die Kündigung des Käufers? `none`: Dieser Termin ist im Gesetz nicht vorgesehen; ob die Kündigung trotzdem wirkt, hängt vom Versicherer ab.

* @key p70/abs2/satz1 -/
def endeErwerber (t : Termin) (zugang periodenende : Datum) : Option Datum :=
  match t with
  | .sofort => some zugang
  | .periodenende => some periodenende
  | .andererTag => none

/-- **§ 70 Abs 1:** Letzter Tag des Vertrags bei einer Kündigung durch den Versicherer, und ob sie rechtzeitig ist: binnen eines Monats ab Kenntnis.

* @key p70/abs1/satz1
* @key p70/abs1/satz2 -/
def versichererKuendigt (eigentum kenntnis zugang : Datum) (k : Fristkalender := argKalender) : Wertung × Datum :=
  (if Datum.lt zugang eigentum then .nein else inFrist k ((spaeterer eigentum kenntnis).plusMonate 1) zugang, zugang.plusMonate 1)

/-- **OGH RS0113297, RS0013443:** Können die Käufer kündigen? Sie haben durch Kauf oder Schenkung `anteil` von `ganzes` erworben. `alle`: Alle neuen Eigentümer kündigen gemeinsam oder mit Vollmacht; `zurueckgewiesen`: Der Versicherer hat die Kündigung eines Einzelnen zurückgewiesen. -/
def kaeuferKoennenKuendigen (anteil ganzes : Nat) (alle zurueckgewiesen : Bool) : Bool :=
  decide (ganzes < 2 * anteil) && (alle || !zurueckgewiesen)

/-! ## Prämie -/

/-- Für welche Zeit die Prämie ist. -/
inductive Zeit where
  /-- Für frühere Versicherungsperioden. -/
  | frueher
  /-- Für die Periode, in der das Eigentum überging. -/
  | laufend
  /-- Für spätere Perioden. -/
  | spaeter
  deriving DecidableEq, Repr

/-- **§ 69 Abs 1, 2, § 70 Abs 3:** Muss diese Partei dem Versicherer die Prämie zahlen? `gekuendigt`: Der Vertrag wurde wegen des Verkaufs gekündigt, vom Käufer oder vom Versicherer. Dann zahlt nur der Verkäufer.

* @key p69/abs2/satz1
* @key p70/abs3/satz1 -/
def zahltPraemie (gekuendigt : Bool) (z : Zeit) (p : Partei) : Bool :=
  match p, z with
  | .veraeusserer, .spaeter => gekuendigt
  | .veraeusserer, _ => true
  | .erwerber, .frueher => false
  | .erwerber, _ => !gekuendigt

/-! ## Meldung -/

/-- Warum der Verkauf nicht rechtzeitig gemeldet wurde. -/
inductive Grund where
  /-- Der Käufer beweist, dass ihn keine Schuld trifft. -/
  | ohneSchuld
  /-- Aus Nachlässigkeit. -/
  | nachlaessig
  /-- Mit Absicht. -/
  | absicht
  deriving DecidableEq, Repr

/-- Ein Schaden, nachdem der Verkauf nicht rechtzeitig gemeldet wurde. Bei rechtzeitiger Meldung bleibt der Schutz. -/
structure Fall where
  /-- Tag, an dem das Eigentum überging. -/
  eigentum : Datum
  /-- Tag, an dem die Meldung hätte ankommen müssen. -/
  faellig : Datum
  /-- Tag des Schadens. -/
  tag : Datum
  /-- Tag, an dem der Versicherer vom Verkauf erfuhr, auch durch eine späte Meldung. -/
  kenntnis : Option Datum
  /-- Er hatte wegen des Verkaufs vor dem Schaden gekündigt; der Vertrag lief noch. -/
  gekuendigt : Bool
  /-- Warum nicht gemeldet wurde. -/
  grund : Grund
  /-- Was der Verkauf bewirkt hat. -/
  einfluss : Einfluss
  deriving DecidableEq, Repr

/-- **§ 71 Abs 2 Satz 2:** War beim Schaden die Kündigungsfrist des Versicherers abgelaufen, ohne dass er gekündigt hat?

* @key p71/abs2/satz2 -/
def kuendigungVersaeumt (f : Fall) (k : Fristkalender) : Wertung :=
  match f.kenntnis with
  | none => .nein
  | some t => (inFrist k ((spaeterer f.eigentum t).plusMonate 1) f.tag).nicht.und (Wertung.ofBool (!f.gekuendigt))

/-- **§ 71:** Was zahlt der Versicherer, wenn der Verkauf nicht rechtzeitig gemeldet wurde?

* @key p71/abs1/satz1
* @key p71/abs1/satz2
* @key p71/abs2/satz1 -/
def leistung (f : Fall) (k : Fristkalender := argKalender) : Option Leistung :=
  if Datum.lt f.tag ⟨1959, 4, 6⟩ then none
  else if Datum.le f.tag (f.faellig.plusMonate 1) || f.grund = .ohneSchuld || (f.kenntnis.any fun t => Datum.le t f.faellig) then some .voll
  else
    let sonst : Leistung :=
      if f.grund = .absicht || Datum.lt f.tag ⟨1995, 1, 1⟩ then .nichts else trotzVerletzung f.tag f.einfluss
    some (match kuendigungVersaeumt f k with
      | .ja => .voll
      | .nein => sonst
      | .offen => gemeinsam .voll sonst)

/-- **§ 72:** Kann sich der Versicherer auf eine Klausel berufen, die von §§ 69 bis 71 abweicht? Nicht, wenn sie für den Käufer schlechter ist. `frei` wie bei `Gefahrerhoehung.klauselHaelt`.

* @key p72/t1/satz1 -/
def klausel (fuerDenKaeufer : Vergleich) (frei : Bool) : Bool := klauselHaelt fuerDenKaeufer frei

/-! ## Sätze -/

/-- **Verkauf** ist auch die Schenkung und die Versteigerung, nicht aber das Erbe, die Verschmelzung oder der Wechsel der Gesellschafter. -/
theorem versvg_verkauf_was_zaehlt :
    istVeraeusserung .kauf = true ∧ istVeraeusserung .schenkung = true ∧ istVeraeusserung .einbringung = true ∧ istVeraeusserung .versteigerung = true ∧
    istVeraeusserung .erbschaft = false ∧ istVeraeusserung .verschmelzung = false ∧ istVeraeusserung .gmbhAnteile = false := by decide

/-- **Schaden:** vor dem Übergang für den Verkäufer, danach für den Käufer. Zahlt der Versicherer ahnungslos an den Verkäufer, ist er frei; bei einem Schaden vor dem Übergang auch, wenn er vom Verkauf weiß. -/
theorem versvg_verkauf_schaden :
    bekommt ⟨2026, 9, 7⟩ ⟨2026, 9, 6⟩ = some .veraeusserer ∧ bekommt ⟨2026, 9, 7⟩ ⟨2026, 9, 7⟩ = none ∧ bekommt ⟨2026, 9, 7⟩ ⟨2026, 9, 8⟩ = some .erwerber ∧
    zahlungAnVeraeusserer ⟨2026, 9, 7⟩ ⟨2026, 9, 8⟩ none ⟨2026, 11, 2⟩ = .ja ∧ zahlungAnVeraeusserer ⟨2026, 9, 7⟩ ⟨2026, 9, 8⟩ (some ⟨2026, 10, 1⟩) ⟨2026, 11, 2⟩ = .nein ∧
    zahlungAnVeraeusserer ⟨2026, 9, 7⟩ ⟨2026, 9, 6⟩ (some ⟨2026, 10, 1⟩) ⟨2026, 11, 2⟩ = .ja ∧
    zahlungAnVeraeusserer ⟨2026, 9, 7⟩ ⟨2026, 9, 7⟩ (some ⟨2026, 10, 1⟩) ⟨2026, 11, 2⟩ = .offen ∧ zahlungAnVeraeusserer ⟨2026, 9, 7⟩ ⟨2026, 9, 7⟩ none ⟨2026, 11, 2⟩ = .ja := by decide

/-- Beispiel: Hauskauf. Das Grundbuchsgesuch langt am 7. September 2026 ein, der Beschluss wird am 15. Oktober zugestellt; von der Versicherung wusste der Käufer schon. -/
def hauskauf : Erwerb := ⟨⟨2026, 9, 7⟩, .zugestellt ⟨2026, 10, 15⟩, some ⟨2026, 8, 3⟩⟩

/-- **Kündigung des Käufers:** beim Haus bis einen Monat nach der Zustellung (der 15. November ist ein Sonntag), nicht vor dem Eigentum. Fehlt die Zustellung noch, läuft kein Monat. Beim Auto läuft der Monat ab der Übergabe. Wer nichts von der Versicherung wusste, hat ab Kenntnis einen Monat (hier bis Montag nach Neujahr). -/
theorem versvg_verkauf_kuendigung :
    erwerberRechtzeitig hauskauf ⟨2026, 9, 6⟩ = .nein ∧ erwerberRechtzeitig hauskauf ⟨2026, 9, 7⟩ = .ja ∧ erwerberRechtzeitig hauskauf ⟨2026, 11, 16⟩ = .ja ∧
    erwerberRechtzeitig hauskauf ⟨2026, 11, 17⟩ = .nein ∧ erwerberRechtzeitig { hauskauf with beschluss := .beweglich } ⟨2026, 10, 7⟩ = .ja ∧
    erwerberRechtzeitig { hauskauf with beschluss := .beweglich } ⟨2026, 10, 8⟩ = .nein ∧ erwerberRechtzeitig { hauskauf with beschluss := .ausstaendig } ⟨2026, 12, 1⟩ = .ja ∧
    erwerberRechtzeitig { hauskauf with beschluss := .ausstaendig } ⟨2026, 9, 6⟩ = .nein ∧ erwerberRechtzeitig { hauskauf with kenntnis := none } ⟨2027, 6, 1⟩ = .ja ∧
    erwerberRechtzeitig { hauskauf with kenntnis := some ⟨2026, 12, 1⟩ } ⟨2027, 1, 4⟩ = .ja ∧
    erwerberRechtzeitig { hauskauf with kenntnis := some ⟨2026, 12, 1⟩ } ⟨2027, 1, 5⟩ = .nein := by
  decide +kernel

/-- **Ende:** sofort oder zum Ende der Periode. -/
theorem versvg_verkauf_ende :
    endeErwerber .sofort ⟨2026, 11, 2⟩ ⟨2027, 3, 31⟩ = some ⟨2026, 11, 2⟩ ∧ endeErwerber .periodenende ⟨2026, 11, 2⟩ ⟨2027, 3, 31⟩ = some ⟨2027, 3, 31⟩ ∧
    endeErwerber .andererTag ⟨2026, 11, 2⟩ ⟨2027, 3, 31⟩ = none := by decide

/-- **Kündigung des Versicherers:** binnen eines Monats ab Kenntnis (1. November 2026 ist ein Feiertag), der Vertrag läuft dann noch einen Monat. Vor dem Übergang geht es nicht, am Tag des Übergangs schon. -/
theorem versvg_verkauf_versicherer :
    versichererKuendigt ⟨2026, 9, 7⟩ ⟨2026, 10, 1⟩ ⟨2026, 11, 2⟩ = (.ja, ⟨2026, 12, 2⟩) ∧ versichererKuendigt ⟨2026, 9, 7⟩ ⟨2026, 10, 1⟩ ⟨2026, 11, 3⟩ = (.nein, ⟨2026, 12, 3⟩) ∧
    versichererKuendigt ⟨2026, 9, 7⟩ ⟨2026, 8, 3⟩ ⟨2026, 10, 7⟩ = (.ja, ⟨2026, 11, 7⟩) ∧ versichererKuendigt ⟨2026, 9, 7⟩ ⟨2026, 8, 3⟩ ⟨2026, 10, 8⟩ = (.nein, ⟨2026, 11, 8⟩) ∧
    versichererKuendigt ⟨2026, 9, 7⟩ ⟨2026, 8, 3⟩ ⟨2026, 9, 4⟩ = (.nein, ⟨2026, 10, 4⟩) ∧ versichererKuendigt ⟨2026, 9, 7⟩ ⟨2026, 8, 3⟩ ⟨2026, 9, 7⟩ = (.ja, ⟨2026, 10, 7⟩) := by decide +kernel

/-- **Mehrere Käufer:** Zusammen brauchen sie mehr als die Hälfte und kündigen gemeinsam. Rührt sich der Versicherer nicht, genügt einer. -/
theorem versvg_verkauf_mehrere :
    kaeuferKoennenKuendigen 1 2 true false = false ∧ kaeuferKoennenKuendigen 51 100 true false = true ∧ kaeuferKoennenKuendigen 2 2 false true = false ∧
    kaeuferKoennenKuendigen 2 2 false false = true ∧ kaeuferKoennenKuendigen 2 2 true true = true := by decide

/-- **Prämie:** Für die laufende Periode haften beide, für spätere der Käufer. Nach einer Kündigung zahlt nur der Verkäufer. -/
theorem versvg_verkauf_praemie :
    zahltPraemie false .laufend .veraeusserer = true ∧ zahltPraemie false .laufend .erwerber = true ∧ zahltPraemie false .spaeter .veraeusserer = false ∧
    zahltPraemie false .spaeter .erwerber = true ∧ zahltPraemie false .frueher .erwerber = false ∧ zahltPraemie false .frueher .veraeusserer = true ∧
    ∀ z, zahltPraemie true z .erwerber = false ∧ zahltPraemie true z .veraeusserer = true := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun z => ?_⟩
  cases z <;> decide

/-- Beispiel: Kauf am 7. September 2026, die Meldung hätte am 14. September ankommen müssen, am 20. November brennt es. -/
def vergessen : Fall := ⟨⟨2026, 9, 7⟩, ⟨2026, 9, 14⟩, ⟨2026, 11, 20⟩, none, false, .nachlaessig, .keiner⟩

/-- **Vergessene Meldung:** Hatte der Verkauf mit dem Schaden nichts zu tun, zahlt der Versicherer. Hatte er damit zu tun oder wurde absichtlich geschwiegen, nicht; außer der Schaden passiert im ersten Monat, der Käufer ist schuldlos, oder der Versicherer wusste Bescheid und hat einen Monat lang nicht gekündigt. -/
theorem versvg_verkauf_nicht_gemeldet :
    leistung vergessen = some .voll ∧ leistung { vergessen with einfluss := .eintritt } = some .nichts ∧
    leistung { vergessen with einfluss := .nurUmfang } = some .soweit ∧ leistung { vergessen with grund := .absicht } = some .nichts ∧
    leistung { vergessen with einfluss := .eintritt, grund := .ohneSchuld } = some .voll ∧
    leistung { vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 14⟩ } = some .voll ∧
    leistung { vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 15⟩ } = some .nichts ∧
    leistung { vergessen with einfluss := .eintritt, kenntnis := some ⟨2026, 9, 14⟩, gekuendigt := true } = some .voll ∧
    leistung { vergessen with einfluss := .eintritt, kenntnis := some ⟨2026, 9, 15⟩, gekuendigt := true } = some .nichts ∧
    leistung { vergessen with einfluss := .eintritt, kenntnis := some ⟨2026, 10, 19⟩ } = some .voll ∧
    leistung { vergessen with einfluss := .eintritt, kenntnis := some ⟨2026, 10, 20⟩ } = some .nichts ∧
    leistung { vergessen with grund := .absicht, kenntnis := some ⟨2026, 9, 15⟩ } = some .voll := by
  decide +kernel

/-- **Früher:** Bis Ende 1994 half es nicht, dass der Verkauf nichts mit dem Schaden zu tun hatte. Endet die Kündigungsfrist des Versicherers am Karfreitag, ist es bis zum Dienstag nach Ostern offen. -/
theorem versvg_verkauf_altes_recht :
    let alt : Fall := ⟨⟨1994, 9, 1⟩, ⟨1994, 9, 8⟩, ⟨1994, 12, 31⟩, none, false, .nachlaessig, .keiner⟩
    leistung alt = some .nichts ∧ leistung { alt with tag := ⟨1995, 1, 1⟩ } = some .voll ∧
    leistung { alt with eigentum := ⟨1959, 1, 7⟩, faellig := ⟨1959, 1, 14⟩, tag := ⟨1959, 4, 5⟩ } = none ∧
    leistung { alt with eigentum := ⟨1959, 1, 7⟩, faellig := ⟨1959, 1, 14⟩, tag := ⟨1959, 4, 6⟩ } = some .nichts ∧
    leistung ⟨⟨2026, 12, 1⟩, ⟨2026, 12, 9⟩, ⟨2027, 3, 28⟩, some ⟨2027, 2, 26⟩, false, .nachlaessig, .eintritt⟩ = some .offen := by
  decide +kernel

/-- **Klauseln** zum Nachteil des Käufers helfen dem Versicherer nicht. -/
theorem versvg_verkauf_klausel : klausel .schlechter false = false ∧ klausel .mindestensGleich false = true ∧ klausel .schlechter true = true := by decide

end AustrianLawLean.VersVG.Veraeusserung
