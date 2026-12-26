import AustrianLawLean.KtnSSchG.Betrieb

/-!
# Kärntner Schischulgesetz: Aufsichtsorgane für den Schiunterricht (§§ 16, 17, 19 Abs 2)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10000216. Dokumentnummern: § 16
(`LKT40016799`) (ab 9. 8. 2022), § 17 (`LKT40005012`) (ab 13. 6. 1997), § 19 (`LKT40005355`) (ab 1. 3. 2009).

* **§ 16 Abs 2 K-SSchG:** „a) die österreichische Staatsbürgerschaft; b) die Volljährigkeit und Entscheidungsfähigkeit; c) die Verlässlichkeit; d) die körperliche und geistige Eignung; e) die zur Ausübung des Amtes erforderlichen Fertigkeiten und Kenntnisse.“
* **§ 16 Abs 3 K-SSchG:** Die Verlässlichkeit fehlt jedenfalls bei Verurteilung „zu einer mindestens sechsmonatigen Freiheitsstrafe“ und bei den in lit a und b genannten Taten, „solange die Verurteilungen nicht getilgt sind“ und die Begehung einer gleichen oder ähnlichen Straftat zu befürchten ist.
* **§ 17 Abs 2 K-SSchG:** „Die Bestellung zum Aufsichtsorgan erlischt mit a) dem Tod, b) dem Widerruf der Bestellung, c) dem Verzicht auf das Amt.“
* **§ 19 Abs 2 K-SSchG:** Der Aufforderung der Landesregierung ist „binnen zwei Wochen zu entsprechen“.

## Geltungsbeginn

Die Funktionen mit Stichtag geben für einen Tag vor dem 9. August 2022 `none` aus (`verzichtWirksam` ist ein Rechenbaustein ohne
Stichtag). § 16 Abs 2 lit b verlangte davor die
‚Eigenberechtigung‘ statt der Volljährigkeit und Entscheidungsfähigkeit; die §§ 17 und 19 sind älter, ihre früheren
Fassungen sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 26. Dezember 2026 (Normsuche ‚SchischulG Krnt‘: VwGH sieben Rechtssätze, Justiz keine; VfGH ein Rechtssatz,
G 184/88 vom 30. November 1988 zur Bedarfsprüfung in § 1 des Gesetzes von 1966): zu den §§ 16 bis 19 keine Entscheidung.

## Befunde

* **Aufsichtsorgan kann nur sein, wer die österreichische Staatsbürgerschaft hat (`ktn_organ_staatsbuergerschaft`):** Die
  Gleichstellung des § 1a gilt, wo das Gesetz auf Staatsangehörige von EU-Staaten abstellt; § 16 Abs 2 lit a nennt die
  österreichische. Ob Unionsrecht hier etwas anderes verlangt, ist nicht geprüft.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ob die zwei Wochen des § 19 Abs 2 eine Verfahrensfrist (§ 33 AVG) oder eine materiellrechtliche Frist sind, sagt das Gesetz nicht, und eine
  Entscheidung dazu wurde nicht gefunden. Ein Ende am freien Tag rückt nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb auf den nächsten Werktag, die
  beiden gehen nur am 24. Dezember und Karfreitag auseinander (`auskunftRechtzeitig` rechnet beide). Den Postlauf rechnet nur § 33 Abs 3 AVG
  nicht ein: Ist die Auskunft rechtzeitig zur Post gegeben und langt später ein, ist es `offen`.

## Nicht modelliert

* § 19 Abs 2 Satz 1 (Identitätsfeststellung durch das Aufsichtsorgan und Anzeige an die Landesregierung).
@nicht-modelliert 10000216/p19/abs2/satz1: Pflicht des Organs zur Identitätsaufforderung und Anzeige; keine Rechenregel.
* § 16 Abs 1 (Bestellung, Vorschläge des Interessenverbandes), Abs 4 und 5 (Nachweise, Befragung).
* § 17 Abs 1 (Bescheid und Gelöbnis), § 18 (Dienstabzeichen und Ausweis), § 19 Abs 1 und 3 (Befugnisse bei der Kontrolle),
  § 20 (Stellung).

@nicht-modelliert 10000216/p16/abs1: Bestellung nach Ermessen der Landesregierung und Vorschläge des Verbandes.
@nicht-modelliert 10000216/p16/abs4: Form des Nachweises der Eignung (ärztliches Zeugnis).
@nicht-modelliert 10000216/p16/abs5: Form der Nachweise und Inhalt der Befragung.
@nicht-modelliert 10000216/p17/abs1: Bescheid und Gelöbnis, Formvorschrift.
@nicht-modelliert 10000216/p19/abs1: Befugnisse bei der Kontrolle; keine Rechenregel.
@nicht-modelliert 10000216/p19/abs3: Schonung der Interessen und Befragung der Gäste bei der Kontrolle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 19 Abs 2 Kärntner Schischulgesetz (Aufsichtsorgane: Voraussetzungen, Verlässlichkeit, Widerruf, Auskunftsfrist) | `ktn_organ_strafe_grenze`, `ktn_organ_staatsbuergerschaft`, `ktn_auskunft_grenze`

namespace AustrianLawLean.KtnSSchG.Aufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSSchG.Betrieb (inkraft)

/-- Eine Verurteilung durch ein ordentliches Gericht (§ 16 Abs 3). -/
structure Verurteilung where
  /-- Verbrechen gegen Leib und Leben (lit a). -/
  verbrechenLeibLeben : Bool
  /-- Verbrechen oder sonstiges Vergehen gegen fremdes Vermögen (lit a und b). -/
  gegenVermoegen : Bool
  /-- Volle Monate der Freiheitsstrafe (lit c). -/
  strafeMonate : Nat
  getilgt : Bool
  /-- Nach Eigenart der Tat und Persönlichkeit ist eine gleiche oder ähnliche Straftat zu befürchten. -/
  wiederholungsgefahr : Wertung

/-- § 16 Abs 3: Schließt die Verurteilung die Verlässlichkeit jedenfalls aus? **Lesart:** Der Nachsatz ‚solange …‘ gilt für
    alle drei Buchstaben.

    @key 10000216/p16/abs3 -/
def schliesstAus (v : Verurteilung) : Wertung :=
  und (ofBool ((v.verbrechenLeibLeben || v.gegenVermoegen || 6 ≤ v.strafeMonate) && !v.getilgt)) v.wiederholungsgefahr

structure Bewerber where
  oesterreicher : Bool
  volljaehrig : Bool
  entscheidungsfaehig : Wertung
  /-- Verlässlichkeit, soweit Abs 3 sie nicht ausschließt. -/
  verlaesslichSonst : Wertung
  eignung : Wertung
  fertigkeiten : Wertung
  verurteilungen : List Verurteilung

/-- § 16 Abs 2 lit c und Abs 3. -/
def verlaesslich (b : Bewerber) : Wertung :=
  und (nicht (b.verurteilungen.foldr (fun v w => oder (schliesstAus v) w) nein)) b.verlaesslichSonst

/-- § 16 Abs 2: Erfüllt der Bewerber die persönlichen Voraussetzungen für die Bestellung? Ob er dann bestellt wird,
    ist Sache der Landesregierung (Abs 1 ‚kann‘). `none` vor dem 9. 8. 2022.

    @key 10000216/p16/abs2 -/
def voraussetzungen (tag : Datum) (b : Bewerber) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (und (ofBool (b.oesterreicher && b.volljaehrig))
    (und b.entscheidungsfaehig (und (verlaesslich b) (und b.eignung b.fertigkeiten))))

/-- § 17 Abs 3: Muss die Landesregierung die Bestellung widerrufen? Bei weggefallenem Bedarf, nachträglich weggefallener
    Voraussetzung, schwerer und wiederholter Pflichtverletzung oder unvereinbarem Verhalten.

    @key 10000216/p17/abs3 -/
def widerrufen (tag : Datum) (bedarfWeg voraussetzungWeg schwerUndWiederholt unvereinbar : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (oder bedarfWeg (oder voraussetzungWeg (oder schwerUndWiederholt unvereinbar)))

/-- § 17 Abs 4: Ist ein schriftlicher Verzicht am `tag` wirksam? Mit dem Einlangen bei der Behörde, oder erst zu dem in der
    Erklärung angegebenen späteren Zeitpunkt (`spaeter`; ein früherer Zeitpunkt wirkt nicht zurück).

    @key 10000216/p17/abs4 -/
def verzichtWirksam (einlangen : Datum) (spaeter : Option Datum) (tag : Datum) : Bool :=
  Datum.le einlangen tag && (match spaeter with | some d => Datum.le d tag | none => true)

/-- § 17 Abs 2: Erlischt die Bestellung? Mit Tod, Widerruf oder wirksamem Verzicht (`verzichtWirksam`).

    @key 10000216/p17/abs2 -/
def erlischt (tag : Datum) (tod widerrufen verzichtet : Bool) : Option Bool :=
  if Datum.lt tag inkraft then none else some (tod || widerrufen || verzichtet)

/-- § 19 Abs 2 Satz 2: Ist die Auskunft, die am `tag` einlangt, noch binnen zwei Wochen ab der schriftlichen Aufforderung (`zugang`)
    erteilt? Ein Ende an einem freien Tag rückt auf den nächsten Werktag (§ 33 Abs 2 AVG wie Art 5 EuFrÜb; am Karfreitag und 24. Dezember gehen
    beide auseinander: `offen`). War die Auskunft rechtzeitig zur Post gegeben und langt sie erst danach ein, ist es `offen` (Abschnitt
    Spannungen). **Lesart:** Die Frist läuft ab dem Zugang. Wer nicht entspricht, begeht eine Übertretung (§ 15 Abs 1 lit c).

    @key 10000216/p19/abs2/satz2 -/
def auskunftRechtzeitig (zugang tag : Datum) (rechtzeitigAufgegeben : Bool) : Option Wertung :=
  if Datum.lt zugang inkraft then none
  else
    let w := (AustrianLawLean.Grundlagen.Fristende.endeAvgOderArt5 (zugang.plusTage 14)).rechtzeitig tag.toTag
    some (if w = nein && rechtzeitigAufgegeben then offen else w)

/-! ## Sätze und Beispiele -/

def beispielBewerber : Bewerber := ⟨true, true, ja, ja, ja, ja, []⟩

/-- Sechs Monate Freiheitsstrafe schließen bei Wiederholungsgefahr aus, fünf nicht; getilgt nie. -/
theorem ktn_organ_strafe_grenze :
    schliesstAus ⟨false, false, 6, false, ja⟩ = ja ∧ schliesstAus ⟨false, false, 5, false, ja⟩ = nein ∧
    schliesstAus ⟨true, false, 0, false, ja⟩ = ja ∧ schliesstAus ⟨false, true, 0, false, ja⟩ = ja ∧
    schliesstAus ⟨true, true, 12, true, ja⟩ = nein ∧ schliesstAus ⟨true, false, 0, false, nein⟩ = nein ∧
    schliesstAus ⟨true, false, 0, false, offen⟩ = offen ∧
    voraussetzungen ⟨2026, 1, 1⟩ beispielBewerber = some ja ∧
    voraussetzungen ⟨2026, 1, 1⟩ { beispielBewerber with verurteilungen := [⟨false, false, 5, false, ja⟩] } = some ja ∧
    voraussetzungen ⟨2026, 1, 1⟩ { beispielBewerber with
      verurteilungen := [⟨false, false, 5, false, ja⟩, ⟨false, true, 0, false, ja⟩] } = some nein ∧
    voraussetzungen ⟨2022, 8, 8⟩ beispielBewerber = none := by
  decide

/-- Ohne österreichische Staatsbürgerschaft kein Aufsichtsorgan, gleich was sonst gilt. -/
theorem ktn_organ_staatsbuergerschaft (tag : Datum) (b : Bewerber) (w : Wertung) (h : b.oesterreicher = false)
    (hw : voraussetzungen tag b = some w) : w = nein := by
  unfold voraussetzungen at hw
  split at hw
  · exact absurd hw (by simp)
  · simp [h, und, ofBool] at hw
    exact hw.symm

example : voraussetzungen ⟨2026, 1, 1⟩ { beispielBewerber with oesterreicher := false } = some nein := by decide

/-- Widerruf: jeder der vier Gründe genügt; danach ist die Bestellung erloschen. -/
theorem ktn_organ_widerruf :
    widerrufen ⟨2026, 1, 1⟩ ja nein nein nein = some ja ∧ widerrufen ⟨2026, 1, 1⟩ nein ja nein nein = some ja ∧
    widerrufen ⟨2026, 1, 1⟩ nein nein ja nein = some ja ∧ widerrufen ⟨2026, 1, 1⟩ nein nein nein ja = some ja ∧
    widerrufen ⟨2026, 1, 1⟩ nein nein nein nein = some nein ∧
    widerrufen ⟨2026, 1, 1⟩ nein offen nein nein = some offen ∧
    widerrufen ⟨2022, 8, 8⟩ ja nein nein nein = none ∧
    erlischt ⟨2026, 1, 1⟩ true false false = some true ∧ erlischt ⟨2026, 1, 1⟩ false true false = some true ∧
    erlischt ⟨2026, 1, 1⟩ false false true = some true ∧ erlischt ⟨2026, 1, 1⟩ false false false = some false ∧
    erlischt ⟨2022, 8, 8⟩ true false false = none := by
  decide

/-- Verzicht am 1. März mit Wirkung 30. Juni: am 1. April besteht die Bestellung noch. Ohne späteren Zeitpunkt wirkt er
    mit dem Einlangen; ein früher angegebener Zeitpunkt wirkt nicht zurück. -/
theorem ktn_organ_verzicht_grenze :
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 4, 1⟩ = false ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 6, 29⟩ = false ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 6, 30⟩ = true ∧
    verzichtWirksam ⟨2026, 3, 1⟩ none ⟨2026, 3, 1⟩ = true ∧ verzichtWirksam ⟨2026, 3, 1⟩ none ⟨2026, 2, 28⟩ = false ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 1, 1⟩) ⟨2026, 2, 1⟩ = false ∧
    erlischt ⟨2026, 4, 1⟩ false false (verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 4, 1⟩) = some false := by
  decide

/-- Aufforderung zugegangen am 9. Jänner 2026 (Freitag): bis 23. Jänner. Zugang am 10.: Der 24. ist ein Samstag, bis
    Montag rechtzeitig, am Dienstag zu spät (rechtzeitig aufgegeben: offen). Zugang am 20. März: Die zwei Wochen enden am Karfreitag, dort
    gehen die beiden Regeln auseinander. -/
theorem ktn_auskunft_grenze :
    auskunftRechtzeitig ⟨2026, 1, 9⟩ ⟨2026, 1, 23⟩ false = some ja ∧ auskunftRechtzeitig ⟨2026, 1, 9⟩ ⟨2026, 1, 24⟩ false = some nein ∧
    auskunftRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 1, 26⟩ false = some ja ∧
    auskunftRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 1, 27⟩ false = some nein ∧
    auskunftRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 1, 27⟩ true = some offen ∧
    auskunftRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 3⟩ false = some ja ∧
    auskunftRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ false = some offen ∧
    auskunftRechtzeitig ⟨2022, 8, 8⟩ ⟨2022, 8, 9⟩ false = none := by
  decide +kernel

/-- Eine Aufforderung, die am 9. August 2022 zugeht, fällt schon unter die modellierte Fassung. -/
example : auskunftRechtzeitig ⟨2022, 8, 9⟩ ⟨2022, 8, 10⟩ false = some ja := by decide +kernel

end AustrianLawLean.KtnSSchG.Aufsicht
