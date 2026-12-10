import AustrianLawLean.Grundlagen.Datum

/-!
# Pensionskassenvertrag: Kündigung, Beendigung, Übertragung und Unverfallbarkeitsbetrag (§ 17 PKG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares
Bundesgesetz) § 17 (`NOR40209132`, ab 1. Jänner 2019; in den Fassungen vom 2. Jänner 2027 und 2. Jänner 2028 gleich, mit `--datum` geprüft) und
§ 12a Abs 5 (`NOR40243409`, Verbleib der Leistungsberechtigten der Sicherheits-VRG).

Zitate:
* **§ 17 Abs 1 PKG:** „Eine Kündigung des Pensionskassenvertrages durch den Arbeitgeber oder durch die Pensionskasse oder eine einvernehmliche Beendigung des Pensionskassenvertrages ist nur zulässig und rechtswirksam, wenn eine Übertragung der gemäß Abs. 4 zu übertragenden Vermögensteile auf eine andere Pensionskasse, eine Einrichtung (§ 5 Z 4), eine betriebliche Kollektivversicherung (§ 93 VAG 2016) eines zum Betrieb der Lebensversicherung im Inland berechtigten Versicherungsunternehmens oder eine Einrichtung der zusätzlichen Pensionsversicherung nach § 479 ASVG sichergestellt ist. Die Kündigung oder einvernehmliche Beendigung des Pensionskassenvertrages kann rechtswirksam nur für alle von diesem Pensionskassenvertrag erfassten Anwartschafts- und Leistungsberechtigten gemeinsam erfolgen, sofern nicht in Kollektivvertrag, Betriebsvereinbarung oder Vereinbarung laut Vertragsmuster festgelegt ist, dass bei Kündigung des Pensionskassenvertrages alle Leistungsberechtigten oder alle beitragsfrei gestellten Anwartschaftsberechtigten und Leistungsberechtigten bei der Pensionskasse verbleiben.“
* **§ 17 Abs 1a Satz 1 und 5 PKG:** „Abweichend von Abs. 1 letzter Satz bedarf im Falle einer beabsichtigten Übertragung auf eine Einrichtung gemäß § 5 Z 4 die Kündigung oder einvernehmliche Beendigung des Pensionskassenvertrages der vorherigen Zustimmung der Mehrheit der betroffenen Anwartschaftsberechtigten und der Mehrheit der betroffenen Leistungsberechtigten. […] Soferne nichts anderes vereinbart wird, sind sämtliche Kosten der Pensionskasse, die im Zusammenhang mit dem Abstimmungsverfahren anfallen, vom Arbeitgeber zu tragen.“
* **§ 17 Abs 1b PKG:** „Die Zustimmung zur Kündigung oder einvernehmlichen Beendigung gilt als erteilt, wenn jeweils mehr als die Hälfte der von der beabsichtigten Kündigung oder einvernehmliche Beendigung umfassten Anwartschaftsberechtigten und Leistungsberechtigten an der Abstimmung teilnehmen und jeweils mehr als die Hälfte dieser Anwartschaftsberechtigten und Leistungsberechtigten der Kündigung oder einvernehmlichen Beendigung zustimmen.“
* **§ 17 Abs 1c PKG:** „Im Falle einer Kündigung des Pensionskassenvertrages durch die Pensionskasse und einer beabsichtigten Übertragung auf eine Einrichtung gemäß § 5 Z 4 bedarf die Kündigung auch der Zustimmung des Arbeitgebers. Abweichend von Abs. 1a letzter Satz sind, soferne nichts anderes vereinbart wird, sämtliche Kosten der Pensionskasse, die im Zusammenhang mit dem Abstimmungsverfahren anfallen, von der Pensionskasse zu tragen.“
* **§ 17 Abs 2 PKG:** „Die Kündigungsfrist für den Pensionskassenvertrag durch den Arbeitgeber oder die Pensionskasse beträgt ein Jahr; die Kündigung darf nur mit Wirksamkeit zum Bilanzstichtag der Pensionskasse ausgesprochen werden. Die einvernehmliche Beendigung des Pensionskassenvertrages wird frühestens zu dem Bilanzstichtag der Pensionskasse wirksam, der zumindest sechs Monate nach der Vereinbarung der einvernehmlichen Beendigung des Pensionskassenvertrages liegt.“
* **§ 17 Abs 4 PKG:** „Der Wert der im Falle der Kündigung zu übertragenden Vermögensteile ist im Pensionskassenvertrag festzulegen und darf 100 vH der geschäftsplanmäßig zu bildenden Deckungsrückstellung zuzüglich 100 vH der Schwankungsrückstellung der betroffenen Anwartschafts- und Leistungsberechtigten nicht unterschreiten.“
* **§ 17 Abs 5 Satz 1 PKG:** „Die Übertragung des Unverfallbarkeitsbetrages (§ 5 Abs. 1 und 1a BPG) eines Anwartschaftsberechtigten nach Beendigung seines Arbeitsverhältnisses oder nach Widerruf durch den Arbeitgeber hat zuzüglich angemessener Verzinsung binnen sechs Monaten nach Verlangen des Anwartschaftsberechtigten zu erfolgen.“
* **§ 12a Abs 5 Satz 1 PKG:** „Abweichend von § 17 Abs. 1 verbleiben bei Kündigung des Pensionskassenvertrages die Leistungsberechtigten der Sicherheits-VRG bei der Pensionskasse.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §17" --gericht Justiz` (1 Treffer, gelesen), beim VwGH nicht abgefragt; `"PKG §15"` beim OGH (3 Treffer, gelesen).
* **OGH RS0127722 (9 ObA 147/11z, 29. 3. 2012, ECLI:AT:OGH0002:2012:RS0127722):** „Die Wirkung der Kündigung eines Pensionskassenvertrages iSd § 17 Abs 1 PKG erfasst auch jene Anwartschaftsberechtigten, deren Dienstverhältnis zum Arbeitgeber bereits beendet ist.“ Das Modell lässt die Kündigung deshalb auch auf beitragsfrei gestellte Anwartschaftsberechtigte wirken (`ausgeschiedene_erfasst`).
* **OGH RS0128271 (8 ObA 64/11m, 21. 2. 2013, ECLI:AT:OGH0002:2012:RS0128271):** „Eine Kündigung oder vorzeitige Auflösung des Pensionskassenvertrags aus wichtigem Grund steht den einzelnen Leistungsberechtigten nicht zu.“ Der Rechtssatz betrifft nur die Leistungsberechtigten und nur die Kündigung oder vorzeitige Auflösung aus wichtigem Grund; dass die (ordentliche) Kündigung nur dem Arbeitgeber und der Pensionskasse zusteht, folgt für beide Gruppen aus dem Wortlaut („durch den Arbeitgeber oder durch die Pensionskasse“), das ist keine Aussage des Rechtssatzes (`kuendigungsberechtigt`).
* **OGH RS0121810 (9 ObA 18/06x u. a., 25. 11. 2014):** „Pensionskassenverträge sind wie ein Gesetz objektiv auszulegen.“ (Sachverhalt: zwei Kassen als Konsortium; hier nur als Hinweis, das Modell trifft keine Auslegung.)

## Befunde

* **Ein Jahr Kündigungsfrist, Wirksamkeit nur zum Bilanzstichtag (`kuendigung_grenze`, `kuendigung_wirksam_ab_fristende`):** Bei einem Bilanzstichtag am 31. Dezember ist eine Kündigung, die am 31. Dezember 2026 zugeht, zum 31. Dezember 2027 wirksam, eine am 1. Jänner 2027 zugehende erst zum 31. Dezember 2028. Die Wirksamkeit liegt nie vor dem Ende der Jahresfrist (`kuendigung_wirksam_ab_fristende`).
* **Einvernehmliche Beendigung (`einvernehmlich_grenze`):** Der Bilanzstichtag muss zumindest sechs Monate nach der Vereinbarung liegen: Bei Bilanzstichtag 31. Dezember: Vereinbarung am 30. Juni 2027 genügt für den 31. Dezember 2027, am 1. Juli 2027 nicht mehr.
* **Übertragung muss gesichert sein (`ohne_sicherung_unwirksam`):** Ohne sichergestellte Übertragung der Vermögensteile ist die Kündigung weder zulässig noch rechtswirksam.
* **Wert der Übertragung (`uebertragung_grenze`):** Der vertraglich festgelegte Wert darf die Deckungsrückstellung plus die Schwankungsrückstellung der Betroffenen nicht unterschreiten: Gleichheit ist zulässig, ein Cent weniger nicht.
* **Unverfallbarkeitsbetrag binnen sechs Monaten (`uebertragung_binnen_sechs_monaten`):** Nach Verlangen am 15. Jänner 2027 ist die Übertragung am 15. Juli 2027 noch rechtzeitig, am 16. Juli 2027 nicht (Annahme: Tag gleicher Benennung, § 902 Abs 2 ABGB).
* **Auslandseinrichtung braucht Mehrheiten (`mehrheit_grenze`, `kuendigung_auslandseinrichtung`):** Bei Übertragung auf eine Einrichtung nach § 5 Z 4 braucht die Kündigung die Zustimmung von jeweils mehr als der Hälfte der Teilnehmenden (Lesart, siehe unten) in beiden Gruppen, bei Kündigung durch die Pensionskasse zusätzlich die des Arbeitgebers; die Kosten der Abstimmung trägt, wenn nichts anderes vereinbart ist, der Arbeitgeber, bei Kündigung durch die Pensionskasse diese.
* **Wer verbleibt (`ausgeschiedene_erfasst`, `leistungsberechtigte_verbleiben`, `sicherheits_vrg_verbleibt`):** Die Kündigung wirkt für alle von dem Vertrag erfassten Berechtigten, auch für beitragsfrei gestellte Anwartschaftsberechtigte, die nicht mehr beim Arbeitgeber beschäftigt sind (OGH RS0127722); nur wenn im Kollektivvertrag, in der Betriebsvereinbarung oder in der Vereinbarung nach Vertragsmuster festgelegt ist, dass bestimmte Gruppen bleiben, bleiben sie; die Leistungsberechtigten der Sicherheits-VRG bleiben immer.

**Annahmen und Lesarten:** „Ein Jahr“ und „sechs Monate“ rechnet das Modell mit der Monatsklemmregel (`Grundlagen.Datum.plusMonate`; § 902 Abs 2 ABGB; das PKG ordnet keine Fristrechnung an); der Bilanzstichtag ist ein Parameter (Monat und Tag, in jedem Jahr gültig, nicht der 29. Februar). Der Tag des Zugangs ist der Tag, von dem die Frist gerechnet wird. In **§ 17 Abs 1b** („jeweils mehr als die Hälfte dieser Anwartschaftsberechtigten und Leistungsberechtigten … zustimmen“) lässt der Wortlaut offen, ob die Hälfte der an der Abstimmung Teilnehmenden oder aller betroffenen Berechtigten gemeint ist; das Modell kennt beide Zählweisen (`Zaehlweise`) und ordnet in den Beispielen `vonTeilnehmenden` an (Lesart, keine Rechtsprechung gefunden, **Issue-Kandidat**). Eine leere Gruppe (keine Leistungsberechtigten) ergibt im Modell nie eine Mehrheit: ob die Zustimmung dann entfällt, sagt der Wortlaut nicht (Lesart).

## Nicht modelliert

* Die Zustimmung zu den Modalitäten (Information nach Abs 1a Satz 2 bis 4, geheime Abstimmung, angemessene Frist), das Ausscheiden aus einem Konzern (Abs 3), die „angemessene Verzinsung“ des Unverfallbarkeitsbetrags (Abs 5), die Höhe des Unverfallbarkeitsbetrags (BPG, siehe unten) und der Verbleib im Betriebspensionsgesetz (§ 5 Abs 2 BPG).
* Das Betriebspensionsgesetz (BPG) ist im Repository nicht modelliert; der Unverfallbarkeitsbetrag (§ 5 Abs 1 und 1a BPG) ist ein Parameter, ebenso der Fall des § 5 Abs 4 BPG.
* Die Kündigung aus wichtigem Grund und die Auflösung durch Dritte (nur die Rechtsprechung RS0128271, siehe oben); die Folgen einer Kündigung für die Betriebsvereinbarung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Kuendigung

open Grundlagen

/-- Wer den Pensionskassenvertrag kündigen oder einvernehmlich beenden kann (§ 17 Abs 1: Arbeitgeber oder
    Pensionskasse); die Anwartschafts- und Leistungsberechtigten nicht (Wortlaut; zur Kündigung oder Auflösung aus
    wichtigem Grund durch Leistungsberechtigte auch OGH RS0128271). -/
inductive Partei where
  | arbeitgeber
  | pensionskasse
  | anwartschaftsberechtigter
  | leistungsberechtigter
  deriving DecidableEq, Repr

/-- § 17 Abs 1: Den Pensionskassenvertrag kündigen können der Arbeitgeber und die Pensionskasse. -/
def kuendigungsberechtigt : Partei → Bool
  | .arbeitgeber => true
  | .pensionskasse => true
  | .anwartschaftsberechtigter => false
  | .leistungsberechtigter => false

/-- Nicht leer: beide Ausgänge kommen vor; Leistungsberechtigte können nicht kündigen. -/
theorem kuendigungsberechtigte :
    kuendigungsberechtigt .arbeitgeber = true ∧ kuendigungsberechtigt .pensionskasse = true ∧
    kuendigungsberechtigt .anwartschaftsberechtigter = false ∧ kuendigungsberechtigt .leistungsberechtigter = false := by
  decide

/-! ## Wirksamkeit zum Bilanzstichtag (§ 17 Abs 2) -/

/-- Der erste Bilanzstichtag (Monat `bMonat`, Tag `bTag`, in jedem Jahr gültig) am oder nach dem Tag `ab`. -/
def ersterBilanzstichtagAb (ab : Datum) (bMonat bTag : Nat) : Datum :=
  if Datum.le ab ⟨ab.jahr, bMonat, bTag⟩ then ⟨ab.jahr, bMonat, bTag⟩ else ⟨ab.jahr + 1, bMonat, bTag⟩

/-- § 17 Abs 2 Satz 1: Eine Kündigung, die an `zugang` zugeht, hat eine Frist von einem Jahr (Fristende:
    `plusMonate 12`, Klemmregel) und wirkt nur zu einem Bilanzstichtag: dem ersten am oder nach dem Fristende. -/
def kuendigungWirksam (zugang : Datum) (bMonat bTag : Nat) : Datum :=
  ersterBilanzstichtagAb (Datum.plusMonate zugang 12) bMonat bTag

/-- § 17 Abs 2 Satz 2: Eine einvernehmliche Beendigung wird frühestens zu dem Bilanzstichtag wirksam, der
    zumindest sechs Monate nach der Vereinbarung liegt (ab `plusMonate 6`). -/
def einvernehmlichWirksam (vereinbarung : Datum) (bMonat bTag : Nat) : Datum :=
  ersterBilanzstichtagAb (Datum.plusMonate vereinbarung 6) bMonat bTag

/-- Der gewählte Bilanzstichtag liegt nicht vor dem Tag, ab dem gerechnet wird (kein Rückwirken). -/
theorem erster_bilanzstichtag_ab_le (ab : Datum) (m t : Nat) :
    Datum.le ab (ersterBilanzstichtagAb ab m t) = true := by
  unfold ersterBilanzstichtagAb
  split <;> simp_all [Datum.le]

/-- Die Kündigung wirkt nie vor dem Ende der Jahresfrist (§ 17 Abs 2 Satz 1). -/
theorem kuendigung_wirksam_ab_fristende (zugang : Datum) (m t : Nat) :
    Datum.le (Datum.plusMonate zugang 12) (kuendigungWirksam zugang m t) = true :=
  erster_bilanzstichtag_ab_le _ _ _

/-- Der gewählte Stichtag ist der erste: jeder Stichtag desselben Jahres oder eines Folgejahres, der am oder nach `ab`
    liegt, liegt nicht vor ihm (ohne Bedingung an den Monat). -/
theorem erster_bilanzstichtag_minimal (ab : Datum) (m t j : Nat) (h : Datum.le ab ⟨j, m, t⟩ = true) :
    Datum.le (ersterBilanzstichtagAb ab m t) ⟨j, m, t⟩ = true := by
  unfold ersterBilanzstichtagAb
  split <;> simp_all [Datum.le] <;> omega

/-- Grenze beidseitig (Bilanzstichtag 31. Dezember): Geht die Kündigung am 31. Dezember 2026 zu, endet die Frist
    am 31. Dezember 2027 und die Kündigung wirkt zu diesem Bilanzstichtag; geht sie einen Tag später zu, endet die
    Frist am 1. Jänner 2028 und sie wirkt erst zum 31. Dezember 2028. -/
theorem kuendigung_grenze :
    kuendigungWirksam ⟨2026, 12, 31⟩ 12 31 = ⟨2027, 12, 31⟩ ∧
    kuendigungWirksam ⟨2027, 1, 1⟩ 12 31 = ⟨2028, 12, 31⟩ := by decide

/-- Ein anderer Bilanzstichtag (30. Juni): am 30. Juni 2026 zugegangen, wirkt zum 30. Juni 2027, am 1. Juli 2026
    zugegangen erst zum 30. Juni 2028. -/
theorem kuendigung_grenze_juni :
    kuendigungWirksam ⟨2026, 6, 30⟩ 6 30 = ⟨2027, 6, 30⟩ ∧
    kuendigungWirksam ⟨2026, 7, 1⟩ 6 30 = ⟨2028, 6, 30⟩ := by decide

/-- Grenze beidseitig bei der einvernehmlichen Beendigung (Bilanzstichtag 31. Dezember): Eine Vereinbarung am
    30. Juni 2027 wirkt zum 31. Dezember 2027, am 1. Juli 2027 erst zum 31. Dezember 2028. -/
theorem einvernehmlich_grenze :
    einvernehmlichWirksam ⟨2027, 6, 30⟩ 12 31 = ⟨2027, 12, 31⟩ ∧
    einvernehmlichWirksam ⟨2027, 7, 1⟩ 12 31 = ⟨2028, 12, 31⟩ := by decide

/-! ## Übertragung (§ 17 Abs 1, 4, 5) -/

/-- Auf wen die Vermögensteile übertragen werden (§ 17 Abs 1). -/
inductive Ziel where
  | andereInlandsPensionskasse
  /-- Eine Einrichtung nach § 5 Z 4 (ausländisch). -/
  | einrichtung
  | betrieblicheKollektivversicherung
  | zusaetzlichePensionsversicherung
  deriving DecidableEq, Repr

/-- § 17 Abs 4: Der im Pensionskassenvertrag festgelegte Wert (Cent) darf die Summe aus 100 vH der
    geschäftsplanmäßigen Deckungsrückstellung und 100 vH der Schwankungsrückstellung der betroffenen Berechtigten
    nicht unterschreiten. -/
def uebertragungswertZulaessig (festgelegtCent deckungsrueckstellungCent schwankungsrueckstellungCent : Nat) : Bool :=
  decide (deckungsrueckstellungCent + schwankungsrueckstellungCent ≤ festgelegtCent)

/-- § 17 Abs 5 Satz 1: Die Übertragung des Unverfallbarkeitsbetrags muss binnen sechs Monaten nach dem Verlangen
    erfolgen: spätestens am Tag gleicher Benennung sechs Monate später (`plusMonate 6`; Annahme, § 902 Abs 2
    ABGB). -/
def uebertragungRechtzeitig (verlangen uebertragung : Datum) : Bool :=
  Datum.le uebertragung (Datum.plusMonate verlangen 6)

/-- Grenze beidseitig (§ 17 Abs 4): Der Wert muss Deckungs- plus Schwankungsrückstellung erreichen; ein Cent
    darunter ist unzulässig. -/
theorem uebertragung_grenze :
    uebertragungswertZulaessig 1050000 1000000 50000 = true ∧
    uebertragungswertZulaessig 1049999 1000000 50000 = false ∧
    uebertragungswertZulaessig 1050001 1000000 50000 = true := by decide

/-- Grenze beidseitig (§ 17 Abs 5): Verlangen am 15. Jänner 2027: Übertragung am 15. Juli 2027 noch rechtzeitig,
    am 16. Juli 2027 nicht. -/
theorem uebertragung_binnen_sechs_monaten :
    uebertragungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = true ∧
    uebertragungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = false := by decide

/-! ## Zustimmung zur Übertragung auf eine Einrichtung (§ 17 Abs 1a bis 1c) -/

/-- Wie „mehr als die Hälfte dieser Anwartschaftsberechtigten und Leistungsberechtigten“ in Abs 1b zu zählen ist
    (Lesart, offen). -/
inductive Zaehlweise where
  /-- Mehr als die Hälfte der an der Abstimmung Teilnehmenden stimmt zu. -/
  | vonTeilnehmenden
  /-- Mehr als die Hälfte aller von der Kündigung umfassten Berechtigten der Gruppe stimmt zu. -/
  | vonAllenUmfassten
  deriving DecidableEq, Repr

/-- Eine Gruppe von Berechtigten (Anwartschaftsberechtigte oder Leistungsberechtigte) bei der Abstimmung. -/
structure Gruppe where
  /-- Alle von der beabsichtigten Kündigung umfassten Berechtigten der Gruppe. -/
  umfasst : Nat
  /-- Davon nehmen an der Abstimmung teil. -/
  teilnehmend : Nat
  /-- Davon stimmen zu. -/
  zustimmend : Nat
  deriving DecidableEq, Repr

/-- § 17 Abs 1b: Die Zustimmung der Gruppe gilt als erteilt, wenn mehr als die Hälfte der Umfassten an der
    Abstimmung teilnimmt und mehr als die Hälfte (je nach Zählweise der Teilnehmenden oder aller Umfassten) zustimmt. -/
def gruppeZustimmt (z : Zaehlweise) (g : Gruppe) : Bool :=
  decide (g.umfasst < 2 * g.teilnehmend) &&
    (match z with
     | .vonTeilnehmenden => decide (g.teilnehmend < 2 * g.zustimmend)
     | .vonAllenUmfassten => decide (g.umfasst < 2 * g.zustimmend))

/-- Ergebnis der Prüfung, ob die Kündigung zulässig und rechtswirksam ist. -/
inductive Pruefung where
  | zulaessig
  /-- Die Übertragung der Vermögensteile ist nicht sichergestellt (Abs 1 Satz 1). -/
  | unwirksamUebertragungNichtGesichert
  /-- Bei Übertragung auf eine Einrichtung fehlt die Mehrheit einer Gruppe (Abs 1a, 1b). -/
  | unwirksamKeineMehrheit
  /-- Bei Kündigung durch die Pensionskasse fehlt die Zustimmung des Arbeitgebers (Abs 1c). -/
  | unwirksamArbeitgeberStimmtNichtZu
  deriving DecidableEq, Repr

/-- § 17 Abs 1 bis 1c: Ist die Kündigung (oder einvernehmliche Beendigung) zulässig und rechtswirksam? Die
    Übertragung muss gesichert sein; bei Übertragung auf eine Einrichtung nach § 5 Z 4 braucht es die Zustimmung
    der Mehrheit der Anwartschaftsberechtigten und der Leistungsberechtigten (Abs 1a, 1b), bei Kündigung durch die
    Pensionskasse auch die des Arbeitgebers (Abs 1c). -/
def pruefung (z : Zaehlweise) (ziel : Ziel) (uebertragungGesichert kuendigungDurchPensionskasse arbeitgeberStimmtZu : Bool)
    (anwartschaft leistung : Gruppe) : Pruefung :=
  if !uebertragungGesichert then .unwirksamUebertragungNichtGesichert
  else if ziel == .einrichtung then
    (if !(gruppeZustimmt z anwartschaft && gruppeZustimmt z leistung) then .unwirksamKeineMehrheit
     else if kuendigungDurchPensionskasse && !arbeitgeberStimmtZu then .unwirksamArbeitgeberStimmtNichtZu
     else .zulaessig)
  else .zulaessig

/-- Wer die Kosten des Abstimmungsverfahrens trägt, wenn nichts anderes vereinbart wird. -/
inductive Kostentraeger where
  | arbeitgeber
  | pensionskasse
  deriving DecidableEq, Repr

/-- § 17 Abs 1a Satz 5 und Abs 1c Satz 2: Die Kosten der Pensionskasse für das Abstimmungsverfahren trägt, wenn
    nichts anderes vereinbart wird, der Arbeitgeber; bei Kündigung durch die Pensionskasse diese. -/
def abstimmungskosten (kuendigungDurchPensionskasse : Bool) : Kostentraeger :=
  if kuendigungDurchPensionskasse then .pensionskasse else .arbeitgeber

/-- Die Gruppe der Anwartschaftsberechtigten bei 100 Umfassten: 51 Teilnehmende genügen, 50 nicht; mit 51
    Teilnehmenden genügen 26 Zustimmende (mehr als die Hälfte der Teilnehmenden), 25 nicht. -/
theorem mehrheit_grenze :
    gruppeZustimmt .vonTeilnehmenden ⟨100, 51, 26⟩ = true ∧ gruppeZustimmt .vonTeilnehmenden ⟨100, 50, 26⟩ = false ∧
    gruppeZustimmt .vonTeilnehmenden ⟨100, 51, 25⟩ = false := by decide

/-- Die beiden Zählweisen gehen auseinander: 100 Umfassten, 80 Teilnehmende, 41 Zustimmende sind mehr als die Hälfte
    der Teilnehmenden, aber nicht mehr als die Hälfte aller Umfassten (50 wären nötig, 51). -/
theorem zaehlweisen_gehen_auseinander :
    gruppeZustimmt .vonTeilnehmenden ⟨100, 80, 41⟩ = true ∧ gruppeZustimmt .vonAllenUmfassten ⟨100, 80, 41⟩ = false ∧
    gruppeZustimmt .vonAllenUmfassten ⟨100, 80, 51⟩ = true ∧ gruppeZustimmt .vonAllenUmfassten ⟨100, 80, 50⟩ = false := by
  decide

/-- Eine Gruppe ohne Berechtigte ergibt nie eine Mehrheit (Lesart des Modells, siehe Kopf). -/
theorem leere_gruppe_keine_mehrheit (z : Zaehlweise) (t s : Nat) (h : t ≤ 0) :
    gruppeZustimmt z ⟨0, t, s⟩ = false := by
  have : t = 0 := by omega
  subst this
  cases z <;> simp [gruppeZustimmt]

/-- Eine Gruppe ohne Zustimmende hat nie die Mehrheit (ausgewiesen). -/
theorem ohne_zustimmung_keine_mehrheit (z : Zaehlweise) (u t : Nat) : gruppeZustimmt z ⟨u, t, 0⟩ = false := by
  cases z <;> simp [gruppeZustimmt]

/-- Zwei Gruppen mit Mehrheit (Anwartschaft 100/60/40, Leistung 20/15/10) für die Beispiele. -/
def mehrheitA : Gruppe := ⟨100, 60, 40⟩
def mehrheitL : Gruppe := ⟨20, 15, 10⟩
/-- Eine Leistungsgruppe ohne Mehrheit (20/15/7). -/
def keineMehrheitL : Gruppe := ⟨20, 15, 7⟩

/-- § 17 Abs 1 bis 1c: Alle Ausgänge der Prüfung. -/
theorem kuendigung_auslandseinrichtung :
    pruefung .vonTeilnehmenden .einrichtung true false true mehrheitA mehrheitL = .zulaessig ∧
    pruefung .vonTeilnehmenden .einrichtung false false true mehrheitA mehrheitL = .unwirksamUebertragungNichtGesichert ∧
    pruefung .vonTeilnehmenden .einrichtung true false true mehrheitA keineMehrheitL = .unwirksamKeineMehrheit ∧
    pruefung .vonTeilnehmenden .einrichtung true true false mehrheitA mehrheitL = .unwirksamArbeitgeberStimmtNichtZu ∧
    pruefung .vonTeilnehmenden .einrichtung true true true mehrheitA mehrheitL = .zulaessig := by decide

/-- Ohne Auslandseinrichtung braucht die Kündigung keine Abstimmung, nur die gesicherte Übertragung (ohne diese
    ist sie nie zulässig). -/
theorem ohne_sicherung_unwirksam (z : Zaehlweise) (ziel : Ziel) (d a : Bool) (g1 g2 : Gruppe) :
    pruefung z ziel false d a g1 g2 = .unwirksamUebertragungNichtGesichert := by
  simp [pruefung]

/-- Ohne Einrichtung als Ziel ist die Kündigung bei gesicherter Übertragung zulässig, auch ohne Mehrheit. -/
theorem inlandsziel_ohne_abstimmung (z : Zaehlweise) (d a : Bool) (g1 g2 : Gruppe) :
    pruefung z .andereInlandsPensionskasse true d a g1 g2 = .zulaessig := by
  simp [pruefung]

/-- Die Kosten der Abstimmung: der Arbeitgeber, bei Kündigung durch die Pensionskasse diese. -/
theorem abstimmungskosten_beispiele :
    abstimmungskosten false = .arbeitgeber ∧ abstimmungskosten true = .pensionskasse := by decide

/-! ## Wer bei der Pensionskasse verbleibt (§ 17 Abs 1 letzter Satz, § 12a Abs 5) -/

/-- Wer bei Kündigung des Pensionskassenvertrages bei der Pensionskasse verbleibt, nach Festlegung im
    Kollektivvertrag, in der Betriebsvereinbarung oder in der Vereinbarung laut Vertragsmuster (Abs 1 letzter Satz). -/
inductive Verbleib where
  /-- Nichts festgelegt: Die Kündigung wirkt für alle gemeinsam. -/
  | keiner
  | alleLeistungsberechtigte
  | beitragsfreieUndLeistungsberechtigte
  deriving DecidableEq, Repr

/-- Die Gruppen der Berechtigten. -/
inductive Berechtigter where
  /-- Anwartschaftsberechtigter, für den noch Beiträge gezahlt werden. -/
  | beitragleistend
  /-- Beitragsfrei gestellter Anwartschaftsberechtigter (etwa nach dem Ausscheiden aus dem Dienstverhältnis). -/
  | beitragsfrei
  | leistungsberechtigter
  deriving DecidableEq, Repr

/-- § 17 Abs 1 letzter Satz und § 12a Abs 5: Verbleibt der Berechtigte bei der Pensionskasse? Ist nichts festgelegt,
    wirkt die Kündigung für alle gemeinsam (auch für beitragsfrei gestellte Anwartschaftsberechtigte, OGH RS0127722);
    die Leistungsberechtigten der Sicherheits-VRG verbleiben immer. -/
def verbleibt (v : Verbleib) (inSicherheitsVRG : Bool) : Berechtigter → Bool
  | .beitragleistend => false
  | .beitragsfrei => decide (v = .beitragsfreieUndLeistungsberechtigte)
  | .leistungsberechtigter => decide (v ≠ .keiner) || inSicherheitsVRG

/-- OGH RS0127722: Ist nichts festgelegt, erfasst die Kündigung auch beitragsfrei gestellte Anwartschaftsberechtigte,
    die nicht mehr beim Arbeitgeber beschäftigt sind (sie verbleiben nicht). -/
theorem ausgeschiedene_erfasst : verbleibt .keiner false .beitragsfrei = false := by decide

/-- Haben die Parteien den Verbleib der Leistungsberechtigten festgelegt, verbleiben die Leistungsberechtigten, nicht
    aber die beitragsfreien Anwartschaftsberechtigten; bei der weiteren Variante verbleiben auch diese. -/
theorem leistungsberechtigte_verbleiben :
    verbleibt .alleLeistungsberechtigte false .leistungsberechtigter = true ∧
    verbleibt .alleLeistungsberechtigte false .beitragsfrei = false ∧
    verbleibt .beitragsfreieUndLeistungsberechtigte false .beitragsfrei = true ∧
    verbleibt .keiner false .leistungsberechtigter = false := by decide

/-- § 12a Abs 5: Die Leistungsberechtigten der Sicherheits-VRG verbleiben auch bei fehlender Festlegung; die
    beitragleistenden Anwartschaftsberechtigten verbleiben nie. -/
theorem sicherheits_vrg_verbleibt :
    verbleibt .keiner true .leistungsberechtigter = true ∧
    verbleibt .beitragsfreieUndLeistungsberechtigte true .beitragleistend = false := by decide

end AustrianLawLean.PKG.Kuendigung
