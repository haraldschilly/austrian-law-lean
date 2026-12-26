import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Stmk. Veranstaltungsgesetz 2012: Erlöschen, Untersagung, Lärm, Änderung, Überprüfung, Strafen, Übergang (§§ 12, 14, 16 bis 22, 29, 31)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 26. Dezember 2026, Gesetzesnummer 20000296. Dokumentnummern:
§ 12 `LST40013087`, § 14 `LST40013088`, § 19 `LST40013089`, § 20 `LST40013090`, § 22 `LST40013091`, § 29 `LST40013093`
(je ab 1. Jänner 2014), § 16 `LST40004502`, § 18 `LST40004504`, § 21 `LST40004507`, § 31 `LST40004518` (je ab
1. November 2012), § 17 `LST40019464` (ab 10. Dezember 2015). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 12 Abs 3: „Die Berechtigung ist zu entziehen, wenn sich nachträglich ein Untersagungsgrund herausstellt oder ein solcher
eintritt oder die Voraussetzungen für die Erteilung einer Bewilligung nicht mehr vorliegen.“

§ 14 Abs 4: „Die Überwachungsbehörde hat Veranstaltungen mit Bescheid zu untersagen, wenn“ (Z 1 bis 5).

§ 16 Abs 2: Eine unzumutbare Belästigung ist jedenfalls gegeben bei Überschreitung von 65 dB (Jahresmittel 6 bis 22 Uhr),
„ein Maximalpegel (LAmax) von 115 dB“, 80 dB (24 Stunden) oder „ein Maximalpegel (LAmax) von 99 dB zur Tageszeit
(06.00–22.00), häufiger als 19-mal“.

§ 18 Abs 3: „Eine Änderung ist jedenfalls dann nicht wesentlich, wenn Anlagen oder Ausstattungen durch gleichartige Anlagen
oder Ausstattungen ersetzt werden.“

§ 20 Abs 1 Satz 2: „Die Frist für die wiederkehrende Überprüfung von Veranstaltungsstätten beträgt längstens zehn Jahre.“

§ 29 Abs 2: „mit Geldstrafen bis zu 15.000 Euro zu bestrafen.“

§ 31 Abs 3 Z 2: „Die Genehmigung erlischt, wenn nicht innerhalb von fünf Jahren ab Inkrafttreten der Verordnung eine
Prüfbescheinigung gemäß § 20 … vorgelegt wird.“ (hier ausgelassen: der Zusatz über den Inhalt der Bescheinigung)

## Geltungsbeginn

Die Funktionen mit `tag` antworten `none` für Tage vor dem 1. Jänner 2014 (§§ 12, 14, 19, 20, 22, 29), 1. November 2012
(§§ 16, 18, 21) und 10. Dezember 2015 (§ 17); § 31 betrifft Altfälle aus dem Gesetz 1969. Ältere Fassungen sind nicht
gelesen. § 32a ist gelesen: Die Änderungen der Novelle LGBl. Nr. 87/2013 traten am 1. Jänner 2014 in Kraft.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "VeranstaltungsG Stmk 2012"`, Vwgh und Lvwg, mit Text).

* **LVwG Steiermark 2. 11. 2023, LVwG 43.19-6636/2022-21** (`ECLI:AT:LVWGST:2023:LVwG.43.19.6636.2022.21`), zu § 18 Abs 2 Z 2:
  »dass das Steiermärkische Veranstaltungsgesetz keinen Untersagungstatbestand für eine bewilligungspflichtige, aber nicht
  bewilligte Änderung einer bewilligten Veranstaltungsstätte vorsieht«. Das Modell folgt dem (`aenderung_nicht_untersagbar`); die Sanktion ist die Strafe nach § 29 Abs 1 Z 15.
* **LVwG Steiermark 10. 5. 2023, LVwG 43.19-6636/2022-12** (zu § 15 Abs 7 Z 1 lit d) betrifft die Bewilligungsvoraussetzungen
  und die Untersagung ohne Rechtsgrundlage; die Voraussetzungen sind hier nicht modelliert.
* **VwGH 12. 9. 2017, Ra 2017/02/0173** (`ECLI:AT:VWGH:2017:RA2017020173.L01`): Die Pflicht des Bewilligungsinhabers, für die
  Einhaltung von Auflagen zu sorgen, ist keine sanktionslose Empfehlung (die Entscheidung zitiert die Strafnorm als § 21
  Abs 1 Z 1; die geltende Strafbestimmung für Auflagen ist § 29 Abs 1 Z 1).
* **VwGH 13. 8. 2024, Ra 2022/02/0217** (zu § 8 Abs 7 und § 29 Abs 1 Z 5): in `StmkVAG.Anzeige` und `StmkVAG.Verfahren`.

## Befunde

* **Eine wesentliche Änderung ohne Bewilligung wird beim Verfügungsberechtigten bestraft, nicht untersagt** (`aenderung_ist_strafbar`;
  `aenderung_nicht_untersagbar` ist ausgewiesen).
* **Eine Bewilligung nach diesem Gesetz erlischt nach § 22 Abs 2 durch Fristablauf oder Verzicht,** nicht durch den Tod des Inhabers
  (für alte Betriebsstätten kommt § 31 Abs 3 Z 2 dazu)
  (`stmk_staette_erloeschen`, ausgewiesen); die Veranstalterberechtigung dagegen auch durch Tod (`stmk_veranstaltung_erloeschen`).
* **Die Lärmwerte für Motorsportanlagen sind nur eine Untergrenze für das Urteil ‚unzumutbar‘:** Darunter ist nichts entschieden
  (`laerm_darunter_offen`).
* **Die Mängelkette ist zweistufig:** Erst nach Fristablauf (oder bei unmittelbarer Gefahr) wird abgebrochen
  (`abbruch_beispiele`).

## Annahmen und Lesarten

1. **§ 16 Abs 2:** gilt nur für Motorsportanlagen (Überschrift des § 16); für andere Stätten gibt das Modell `offen`. Pegel in Zehnteln eines Dezibels; ‚überschritten‘ heißt echt größer. Z 4: häufiger als 19-mal heißt
   mindestens zwanzigmal über 99 dB. Unterhalb aller Werte ist die Zumutbarkeit nach § 15 Abs 7 und § 16 Abs 1 zu prüfen
   (`offen`).
2. **§ 18 Abs 2 und 3:** ‚insbesondere‘ in Abs 2: Trifft weder Z 1 noch Z 2 zu und liegt kein gleichartiger Ersatz vor, ist
   `offen`; Abs 3 (‚jedenfalls‘) betrifft den Ersatz selbst und geht Abs 2 Z 2 vor, nicht aber den nicht umfassten
   Veranstaltungstagen der Z 1 (dann `offen`).
3. **§ 20 Abs 1:** Die Frist der Bewilligung (höchstens zehn Jahre) ist die Eingabe; das Modell begrenzt nur.
4. **§ 16 Abs 4 und § 17 Abs 2:** ‚Innerhalb von‘ vier bzw. zwei Monaten endet am entsprechenden Monatstag (§ 32 Abs 2 AVG; 30. Juni: 30. Oktober); ob ein freier
   letzter Tag nach § 33 Abs 2 AVG verschiebt, ist offen (beide Enden gerechnet).
5. **§ 29:** Nach Abs 3 fließt die Geldstrafe der Gemeinde der Begehung zu, wenn sie für Meldung, Anzeige oder Bewilligung der
   Veranstaltung oder Betriebsstätte im eigenen Wirkungsbereich zuständig ist; Ersatzfreiheitsstrafe höchstens zwei Wochen nach § 16 Abs 2 VStG,
   weil das Gesetz keine Freiheitsstrafe androht (aus dem VStG, nicht aus diesem Gesetz).

## Nicht modelliert

* § 19 (Pflichten des Inhabers).
* § 14 Abs 1 bis 3, 7 bis 9 (Befugnisse, Zwangsgewalt, Kennzeichnung), § 15 (Bewilligung der Stätte, teilweise in
  `StmkVAG.Verfahren`), § 16 Abs 1, 3 und 5.
* § 21 Abs 1 bis 3, 6 (§ 21 Abs 3 nennt seit der Stammfassung die ‚Verständigung nach § 20 Abs. 4‘, die unverzügliche
  Verständigung steht aber in § 20 Abs 3: redaktioneller Verweisfehler, siehe Fehlerseite), § 22 Abs 1 und 4, § 23 bis § 28,
  § 30, § 31 Abs 1, 2, 4 Z 1, 5.
* § 29 Abs 1 Z 2 bis 16 außer Z 15 im Einzelnen (nur als vollendete Übertretung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 14, 16, 17, 18, 20, 21, 22, 29, 31 Stmk. Veranstaltungsgesetz 2012 | `laermUnzumutbar`, `aenderungWesentlich`, `betriebZuUntersagen`

namespace AustrianLawLean.StmkVAG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

def inKraft2012 : Datum := ⟨2012, 11, 1⟩
def inKraft2014 : Datum := ⟨2014, 1, 1⟩
def inKraft2015 : Datum := ⟨2015, 12, 10⟩

/-! ## § 12 und § 22: Erlöschen -/

/-- Ereignisse bei der Veranstalterberechtigung (§ 12 Abs 1). -/
structure Ereignisse where
  veranstaltungBeendetOderFristAbgelaufen : Bool
  /-- Bewilligung nach § 10 mit vorgesehener oder beantragter, abgelaufener Frist. -/
  bewilligungsfristAbgelaufen : Bool
  /-- Tod, Untergang oder Auflösung bzw. Liquidation. -/
  veranstalterEndet : Bool
  verzichtWirksam : Bool
  entzogen : Bool

/-- § 12 Abs 1: erloschen? `none` vor dem 1. Jänner 2014. -/
def veranstaltungErloschen (e : Ereignisse) (tag : Datum) : Option Bool :=
  if gilt inKraft2014 tag then
    some (e.veranstaltungBeendetOderFristAbgelaufen || e.bewilligungsfristAbgelaufen || e.veranstalterEndet
      || e.verzichtWirksam || e.entzogen)
  else none

theorem stmk_veranstaltung_erloeschen :
    veranstaltungErloschen ⟨false, false, true, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      veranstaltungErloschen ⟨true, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      veranstaltungErloschen ⟨false, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some false ∧
      veranstaltungErloschen ⟨false, false, false, true, false⟩ ⟨2013, 12, 31⟩ = none := by
  decide

/-- § 12 Abs 3 Satz 1: Die Behörde hat zu entziehen, wenn sich nachträglich ein Untersagungsgrund zeigt oder eintritt oder die
Bewilligungsvoraussetzungen wegfallen. -/
def entziehungZwingend (untersagungsgrund voraussetzungenWeg : Wertung) (tag : Datum) : Option Wertung :=
  if gilt inKraft2014 tag then some (Wertung.oder untersagungsgrund voraussetzungenWeg) else none

theorem stmk_vag_entziehung_beispiele :
    entziehungZwingend .ja .nein ⟨2026, 6, 1⟩ = some .ja ∧ entziehungZwingend .nein .nein ⟨2026, 6, 1⟩ = some .nein ∧
      entziehungZwingend .offen .nein ⟨2026, 6, 1⟩ = some .offen ∧ entziehungZwingend .ja .ja ⟨2013, 12, 31⟩ = none := by
  decide

/-- Ereignisse bei der Stättenbewilligung (§ 22 Abs 2). -/
structure StaettenEreignisse where
  fristAbgelaufen : Bool
  verzichtWirksam : Bool
  /-- Tod oder Untergang des Inhabers: kein Erlöschensgrund (Abs 1, dingliche Wirkung). -/
  inhaberEndet : Bool

/-- § 22 Abs 2: Die Stättenbewilligung erlischt nur durch Fristablauf oder Verzicht. -/
def staettenberechtigungErloschen (e : StaettenEreignisse) (tag : Datum) : Option Bool :=
  if gilt inKraft2014 tag then some (e.fristAbgelaufen || e.verzichtWirksam) else none

/-- § 22 Abs 1 und 2: Das Ende des Inhabers ändert nichts (ausgewiesen: die Funktion liest das Feld nicht). -/
theorem stmk_staette_erloeschen (e : StaettenEreignisse) (b : Bool) (tag : Datum) :
    staettenberechtigungErloschen { e with inhaberEndet := b } tag = staettenberechtigungErloschen e tag := by
  rfl

theorem stmk_staette_beispiele :
    staettenberechtigungErloschen ⟨false, false, true⟩ ⟨2026, 6, 1⟩ = some false ∧
      staettenberechtigungErloschen ⟨true, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      staettenberechtigungErloschen ⟨false, true, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      staettenberechtigungErloschen ⟨false, true, false⟩ ⟨2013, 12, 31⟩ = none := by
  decide

/-! ## § 14: Überwachung -/

/-- § 14 Abs 4 Z 1 bis 5. -/
structure Untersagung where
  meldepflichtigOhneMeldung : Bool
  anzeigepflichtigOhneAnzeige : Bool
  bewilligungspflichtigOhneBewilligung : Bool
  mobilOhneBewilligung : Bool
  verbotene : Bool
  /-- eine bewilligungspflichtige, nicht bewilligte Änderung einer Stätte: in Abs 4 nicht genannt. -/
  unbewilligteAenderung : Bool

/-- § 14 Abs 4: ‚hat zu untersagen‘ (Pflicht); `none` vor dem 1. Jänner 2014. -/
def untersagungPflicht (u : Untersagung) (tag : Datum) : Option Bool :=
  if gilt inKraft2014 tag then
    some (u.meldepflichtigOhneMeldung || u.anzeigepflichtigOhneAnzeige || u.bewilligungspflichtigOhneBewilligung
      || u.mobilOhneBewilligung || u.verbotene)
  else none

/-- Was die Überwachungsorgane bei einem Verstoß oder einer Gefahr zu tun haben (§ 14 Abs 5 und 6). -/
inductive Massnahme where
  | nichts
  | behebungsauftrag
  | abbruch
  deriving DecidableEq, Repr

/-- § 14 Abs 5 und 6: Bei unmittelbarer Gefahr Unterbrechung oder Abbruch ohne Bescheid; sonst Behebungsauftrag mit Frist, und
erst nach ungenütztem Ablauf der Abbruch. `none` vor dem 1. Jänner 2014. -/
def massnahme (verstoss unmittelbareGefahr fristUngenuetztAbgelaufen : Bool) (tag : Datum) : Option Massnahme :=
  if gilt inKraft2014 tag then
    some (if unmittelbareGefahr then .abbruch
      else if verstoss then (if fristUngenuetztAbgelaufen then .abbruch else .behebungsauftrag)
      else .nichts)
  else none

theorem abbruch_beispiele :
    massnahme true false false ⟨2026, 6, 1⟩ = some .behebungsauftrag ∧ massnahme true false true ⟨2026, 6, 1⟩ = some .abbruch ∧
      massnahme false true false ⟨2026, 6, 1⟩ = some .abbruch ∧ massnahme false false true ⟨2026, 6, 1⟩ = some .nichts ∧
      untersagungPflicht ⟨false, false, false, false, true, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      untersagungPflicht ⟨false, false, false, false, false, true⟩ ⟨2026, 6, 1⟩ = some false := by
  decide

/-! ## § 16 und § 17: Motorsportanlagen, Stätten auf öffentlichem Gut, Lärm -/

/-- Gemessene Immissionen in Zehnteln eines Dezibels. -/
structure Messung where
  /-- LAeq 16h, Jahresmittel 6 bis 22 Uhr. -/
  jahresmittelTag : Nat
  /-- LAmax. -/
  maximal : Nat
  /-- LAeq 24h. -/
  mittel24h : Nat
  /-- Zahl der Überschreitungen von 99 dB zur Tageszeit. -/
  ueber99Tags : Nat

/-- § 16 Abs 2 Z 1 bis 4 (‚Besondere Bestimmungen für Motorsportanlagen‘): Wird bei einer Motorsportanlage ein Wert
überschritten, ist die Belästigung jedenfalls unzumutbar (`ja`); sonst, und für andere Stätten, ist offen (Abs 1 und § 15 Abs 7).
`none` vor dem 1. November 2012. -/
def laermUnzumutbar (motorsportanlage : Bool) (m : Messung) (tag : Datum) : Option Wertung :=
  if gilt inKraft2012 tag then
    some (if motorsportanlage && (650 < m.jahresmittelTag || 1150 < m.maximal || 800 < m.mittel24h || decide (19 < m.ueber99Tags))
      then .ja else .offen)
  else none

theorem stmk_vag_laerm_grenzen :
    laermUnzumutbar true ⟨650, 1150, 800, 19⟩ ⟨2026, 6, 1⟩ = some .offen ∧
      laermUnzumutbar true ⟨651, 0, 0, 0⟩ ⟨2026, 6, 1⟩ = some .ja ∧ laermUnzumutbar true ⟨0, 1151, 0, 0⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      laermUnzumutbar true ⟨0, 0, 801, 0⟩ ⟨2026, 6, 1⟩ = some .ja ∧ laermUnzumutbar true ⟨0, 0, 0, 20⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      laermUnzumutbar false ⟨660, 0, 0, 0⟩ ⟨2026, 6, 1⟩ = some .offen ∧
      laermUnzumutbar true ⟨0, 0, 0, 0⟩ ⟨2012, 10, 31⟩ = none := by
  decide

/-- § 16 Abs 2: Unterhalb der Werte sagt Abs 2 nichts. -/
theorem laerm_darunter_offen (anlage : Bool) (m : Messung) (tag : Datum) (h : gilt inKraft2012 tag = true)
    (h1 : m.jahresmittelTag ≤ 650) (h2 : m.maximal ≤ 1150) (h3 : m.mittel24h ≤ 800) (h4 : m.ueber99Tags ≤ 19) :
    laermUnzumutbar anlage m tag = some .offen := by
  simp [laermUnzumutbar, h, Nat.not_lt.2 h1, Nat.not_lt.2 h2, Nat.not_lt.2 h3, Nat.not_lt.2 h4]

/-- § 16 Abs 4: Der Bericht ist innerhalb von vier Monaten nach Ablauf des Betriebsjahres vorzulegen. Ob ein freier letzter Tag
verschiebt, sagt das Gesetz nicht: bis zum rechnerischen Ende `ja`, nach dem verschobenen `nein`, dazwischen `offen`. -/
def betriebsberichtRechtzeitig (betriebsjahrEnde vorgelegt : Datum) : Option Wertung :=
  if gilt inKraft2012 betriebsjahrEnde then
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate betriebsjahrEnde 4) vorgelegt)
  else none

/-- § 17 Abs 1: Stätten auf öffentlichem Gut oder beim Inkrafttreten genutzte Stätten über 10 000 Personen: Nur die
Voraussetzungen nach § 15 Abs 7 Z 1 lit a bis c und Z 2 bis 4 zählen, wenn die fünf Kriterien überwiegend nachgewiesen
sind. `none` vor dem 10. Dezember 2015. -/
def nurEingeschraenkteVoraussetzungen (oeffentlichesGut beimInkrafttretenGenutzt : Bool) (fassungsvermoegen : Nat)
    (kriterienUeberwiegend : Wertung) (tag : Datum) : Option Wertung :=
  if gilt inKraft2015 tag then
    some (Wertung.und (.ofBool (oeffentlichesGut || (beimInkrafttretenGenutzt && decide (10000 < fassungsvermoegen))))
      kriterienUeberwiegend)
  else none

theorem grossstaette_grenze :
    nurEingeschraenkteVoraussetzungen false true 10000 .ja ⟨2026, 6, 1⟩ = some .nein ∧
      nurEingeschraenkteVoraussetzungen false true 10001 .ja ⟨2026, 6, 1⟩ = some .ja ∧
      nurEingeschraenkteVoraussetzungen true false 100 .ja ⟨2026, 6, 1⟩ = some .ja ∧
      nurEingeschraenkteVoraussetzungen true false 100 .offen ⟨2026, 6, 1⟩ = some .offen ∧
      nurEingeschraenkteVoraussetzungen false false 20000 .ja ⟨2026, 6, 1⟩ = some .nein := by
  decide

/-- § 17 Abs 2: Lärmmessergebnisse jährlich bis zum Ende des zweiten Monats nach Ablauf des Kalenderjahres; die Verschiebung eines
freien letzten Tages ist wie bei § 16 Abs 4 offen. -/
def laermberichtRechtzeitig (messjahr : Nat) (vorgelegt : Datum) : Option Wertung :=
  if gilt inKraft2015 ⟨messjahr, 12, 31⟩ then
    some (rechtzeitigMitOderOhneVerschiebung
      ⟨messjahr + 1, 2, if (messjahr + 1) % 4 == 0 && ((messjahr + 1) % 100 != 0 || (messjahr + 1) % 400 == 0) then 29 else 28⟩
      vorgelegt)
  else none

/-- 28. Februar 2027 ist ein Sonntag: der 1. März ist offen, der 2. März verspätet. -/
theorem berichtstermine :
    laermberichtRechtzeitig 2026 ⟨2027, 2, 28⟩ = some .ja ∧ laermberichtRechtzeitig 2026 ⟨2027, 3, 1⟩ = some .offen ∧
      laermberichtRechtzeitig 2026 ⟨2027, 3, 2⟩ = some .nein ∧ laermberichtRechtzeitig 2027 ⟨2028, 2, 29⟩ = some .ja ∧
      laermberichtRechtzeitig 2014 ⟨2015, 2, 1⟩ = none ∧
      betriebsberichtRechtzeitig ⟨2027, 10, 31⟩ ⟨2028, 2, 29⟩ = some .ja ∧
      betriebsberichtRechtzeitig ⟨2027, 10, 31⟩ ⟨2028, 3, 2⟩ = some .nein := by
  decide +kernel

/-! ## § 18: Wesentliche Änderung -/

/-- Die Änderung einer bewilligten Stätte. -/
structure Aenderung where
  /-- Z 1: Veranstaltungstage im Kalenderjahr mit nicht von der Bewilligung umfassten Veranstaltungen. -/
  fremdeVeranstaltungstage : Nat
  /-- Z 2: nachteilige Auswirkungen auf Leben, Gesundheit, Sicherheit, Eigentum oder dingliche Rechte möglich; nach LVwG Steiermark
  43.19-6636/2022-21 zählt dazu auch eine unzumutbare Belästigung. -/
  nachteiligMoeglich : Bool
  /-- Abs 3: gleichartiger Ersatz von Anlagen oder Ausstattungen. -/
  gleichartigerErsatz : Bool

/-- § 18 Abs 2 und 3: wesentlich? `none` vor dem 1. November 2012. -/
def aenderungWesentlich (a : Aenderung) (tag : Datum) : Option Wertung :=
  if gilt inKraft2012 tag then
    some (if a.gleichartigerErsatz then (if decide (3 < a.fremdeVeranstaltungstage) then .offen else .nein)
      else if decide (3 < a.fremdeVeranstaltungstage) || a.nachteiligMoeglich then .ja else .offen)
  else none

/-- § 18 Abs 2 Z 1: Drei Veranstaltungstage sind noch nicht wesentlich aus diesem Grund, vier schon; der gleichartige Ersatz ist
jedenfalls unwesentlich (Abs 3), erledigt aber nicht die fremden Veranstaltungstage (dann `offen`). -/
theorem stmk_vag_aenderung_grenze :
    aenderungWesentlich ⟨3, false, false⟩ ⟨2026, 6, 1⟩ = some .offen ∧ aenderungWesentlich ⟨4, false, false⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      aenderungWesentlich ⟨3, true, true⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      aenderungWesentlich ⟨10, false, true⟩ ⟨2026, 6, 1⟩ = some .offen ∧ aenderungWesentlich ⟨0, true, false⟩ ⟨2026, 6, 1⟩ = some .ja := by
  decide

/-! ## § 20 und § 21: Betrieb, Überprüfung, Untersagung -/

/-- § 20 Abs 1: Der in der Bewilligung bestimmte Termin der nächsten Überprüfung liegt höchstens zehn Jahre nach der letzten. -/
def fristZulaessig (letzte termin : Datum) : Bool := Datum.le termin (Datum.plusJahre letzte 10)

/-- § 20 Abs 1: der späteste Termin der nächsten Überprüfung nach der letzten; `none` vor dem 1. Jänner 2014. -/
def naechstePruefungSpaetestens (letzte : Datum) (jahreLautBewilligung : Option Nat) : Option Datum :=
  if gilt inKraft2014 letzte then
    some (Datum.plusJahre letzte (min (jahreLautBewilligung.getD 10) 10))
  else none

theorem stmk_vag_pruefung_beispiele :
    fristZulaessig ⟨2027, 6, 1⟩ ⟨2037, 6, 1⟩ = true ∧ fristZulaessig ⟨2027, 6, 1⟩ ⟨2037, 6, 2⟩ = false ∧
      naechstePruefungSpaetestens ⟨2028, 2, 29⟩ none = some ⟨2038, 2, 28⟩ ∧
      naechstePruefungSpaetestens ⟨2027, 6, 1⟩ (some 5) = some ⟨2032, 6, 1⟩ ∧
      naechstePruefungSpaetestens ⟨2027, 6, 1⟩ (some 20) = some ⟨2037, 6, 1⟩ := by
  decide +kernel

/-- § 20 Abs 3 und 4: Was die Prüfstelle mit ihrem Ergebnis tut. -/
structure Pruefergebnis where
  /-- unverzügliche Verständigung der Behörde (Mangel, der Sicherheit oder Gesundheit gefährdet). -/
  sofortVerstaendigen : Bool
  /-- Prüfbescheinigung an die Behörde (keine Mängel oder fristgerecht behoben). -/
  bescheinigung : Bool
  /-- Prüfbericht samt Sachverhaltsdarstellung an die Behörde (nicht fristgerecht behoben). -/
  berichtAnBehoerde : Bool
  deriving DecidableEq, Repr

/-- § 20 Abs 3 und 4: Die drei Pflichten bestehen nebeneinander. -/
def pruefergebnis (maengel gefaehrdend fristAbgelaufen fristgerechtBehoben : Bool) : Pruefergebnis :=
  ⟨maengel && gefaehrdend, !maengel || fristgerechtBehoben, maengel && fristAbgelaufen && !fristgerechtBehoben⟩

theorem pruefergebnis_beispiele :
    pruefergebnis false false false false = ⟨false, true, false⟩ ∧ pruefergebnis true true false false = ⟨true, false, false⟩ ∧
      pruefergebnis true true false true = ⟨true, true, false⟩ ∧ pruefergebnis true false false false = ⟨false, false, false⟩ ∧
      pruefergebnis true false true false = ⟨false, false, true⟩ ∧ pruefergebnis true false true true = ⟨false, true, false⟩ := by
  decide

/-- § 21 Abs 4 Z 1 bis 3: Die Behörde ‚hat‘ den Betrieb zu untersagen. `none` vor dem 1. November 2012. -/
def betriebZuUntersagen (pruefpflichtNichtErfuellt auftragNichtErfuellt gefaehrdung : Bool) (tag : Datum) : Option Bool :=
  if gilt inKraft2012 tag then some (pruefpflichtNichtErfuellt || auftragNichtErfuellt || gefaehrdung) else none

/-- § 21 Abs 5: Der Bescheid ist aufzuheben, wenn die Voraussetzungen nicht mehr vorliegen. -/
def untersagungAufzuheben (pruefpflichtNichtErfuellt auftragNichtErfuellt gefaehrdung : Bool) : Bool :=
  !(pruefpflichtNichtErfuellt || auftragNichtErfuellt || gefaehrdung)

theorem stmk_vag_betrieb_beispiele :
    betriebZuUntersagen true false false ⟨2026, 6, 1⟩ = some true ∧ betriebZuUntersagen false false false ⟨2026, 6, 1⟩ = some false ∧
      untersagungAufzuheben false false false = true ∧ untersagungAufzuheben false true false = false := by
  decide

/-! ## § 29: Strafen -/

/-- Die Sanktion nach § 29. -/
inductive Sanktion where
  | keine
  /-- Geldstrafe bis zum Höchstbetrag in Cent. -/
  | strafe (hoechstCent : Nat)
  deriving DecidableEq, Repr

/-- § 29 Abs 1 und 2: 15 000 Euro; ein bloßer Versuch ist mangels Anordnung nicht strafbar (§ 8 Abs 1 VStG), ebenso eine gerichtlich
strafbare Tat (§ 22 Abs 1 VStG: nicht nach diesem Gesetz). `none` vor dem
1. Jänner 2014. -/
def strafnorm (vollendet gerichtlichStrafbar : Bool) (tag : Datum) : Option Sanktion :=
  if gilt inKraft2014 tag then some (if vollendet && !gerichtlichStrafbar then .strafe 1500000 else .keine) else none

/-- § 29 Abs 1 Z 15: Wer ‚als Verfügungsberechtigte/Verfügungsberechtigter über eine bewilligte Veranstaltungsstätte‘ wesentliche
Änderungen ohne Bewilligung nach § 18 vornimmt, begeht eine Übertretung. Für andere Personen erfasst Z 15 die Tat nicht; eine
Verantwortung nach anderen Regeln prüft das Modell nicht (innerer Wert `none`, offen). -/
def aenderungOhneBewilligungStraf (verfuegungsberechtigt : Bool) (wesentlich : Wertung) (bewilligt gerichtlichStrafbar : Bool)
    (tag : Datum) : Option (Option Sanktion) :=
  if gilt inKraft2014 tag then
    some (if bewilligt || gerichtlichStrafbar then some .keine else match wesentlich with
      | .ja => if verfuegungsberechtigt then strafnorm true gerichtlichStrafbar tag else none
      | .nein => some .keine
      | .offen => none)
  else none

/-- § 14 Abs 4 (LVwG Steiermark 43.19-6636/2022-21): Die unbewilligte Änderung ist kein Untersagungsgrund
(ausgewiesen: die Funktion liest das Feld nicht). -/
theorem aenderung_nicht_untersagbar (u : Untersagung) (b : Bool) (tag : Datum) :
    untersagungPflicht { u with unbewilligteAenderung := b } tag = untersagungPflicht u tag := by
  rfl

/-- § 29 Abs 1 Z 15: Die unbewilligte wesentliche Änderung durch den Verfügungsberechtigten ist eine Übertretung. -/
theorem aenderung_ist_strafbar :
    aenderungOhneBewilligungStraf true .ja false false ⟨2026, 6, 1⟩ = some (some (.strafe 1500000)) ∧
      aenderungOhneBewilligungStraf false .ja false false ⟨2026, 6, 1⟩ = some none ∧
      aenderungOhneBewilligungStraf true .ja true false ⟨2026, 6, 1⟩ = some (some .keine) ∧
      aenderungOhneBewilligungStraf true .ja false true ⟨2026, 6, 1⟩ = some (some .keine) ∧
      aenderungOhneBewilligungStraf true .offen false false ⟨2026, 6, 1⟩ = some none ∧
      aenderungOhneBewilligungStraf true .offen false true ⟨2026, 6, 1⟩ = some (some .keine) ∧
      strafnorm false false ⟨2026, 6, 1⟩ = some .keine := by
  decide

/-! ## § 31 Abs 3 und 4: Übergang -/

/-- § 31 Abs 3 Z 2: Eine alte Betriebsstätte erlischt, wenn die Prüfbescheinigung (`vorgelegtAm`: eine, die auch die Einhaltung oder
Nachrüstung der Mindeststandards bestätigt) nicht innerhalb von fünf Jahren ab
Inkrafttreten der Verordnung über die Mindeststandards vorgelegt wurde. `none`, wenn deren Tag nicht angegeben ist (die
Verordnung ist nicht gelesen) oder vor dem 1. November 2012 liegt. -/
def altstaetteErloschen (verordnungInKraft : Option Datum) (vorgelegtAm : Option Datum) (stichtag : Datum) : Option Bool :=
  verordnungInKraft.bind (fun v =>
    if gilt inKraft2012 v then
      let ende := Datum.plusJahre v 5
      some (Datum.lt ende stichtag && (match vorgelegtAm with
        | some d => Datum.lt ende d
        | none => true))
    else none)

/-- § 31 Abs 4 Z 2: Alte Bewilligungen für Varieté-, Zirkus- und pratermäßige Veranstaltungen endeten mit dem Abschluss des
Verfahrens nach § 10, spätestens drei Jahre nach dem 1. November 2012 (bis einschließlich 1. November 2015, gezählt wie bei Abs 3). -/
def altbewilligungZirkus (verfahrenAbgeschlossen : Bool) (tag : Datum) : Option Bool :=
  if gilt inKraft2012 tag then some (!verfahrenAbgeschlossen && Datum.le tag ⟨2015, 11, 1⟩) else none

theorem stmk_vag_uebergang_grenzen :
    altstaetteErloschen (some ⟨2014, 3, 1⟩) none ⟨2019, 3, 1⟩ = some false ∧
      altstaetteErloschen (some ⟨2014, 3, 1⟩) none ⟨2019, 3, 2⟩ = some true ∧
      altstaetteErloschen (some ⟨2014, 3, 1⟩) (some ⟨2019, 3, 1⟩) ⟨2026, 1, 1⟩ = some false ∧
      altstaetteErloschen none none ⟨2026, 1, 1⟩ = none ∧
      altbewilligungZirkus false ⟨2015, 11, 1⟩ = some true ∧ altbewilligungZirkus false ⟨2015, 11, 2⟩ = some false ∧
      altbewilligungZirkus true ⟨2013, 1, 1⟩ = some false := by
  decide +kernel

end AustrianLawLean.StmkVAG.Betrieb
