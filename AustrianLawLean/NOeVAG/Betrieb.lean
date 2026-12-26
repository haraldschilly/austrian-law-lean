import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Veranstaltungsgesetz: Anwesenheit, Ankündigung, Stättenbehörde, Räumung, Strafen, Übergang (§§ 3, 5, 9, 10, 11, 14, 15, 19)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 26. Dezember 2026, Gesetzesnummer 20000630. Dokumentnummern:
§ 3 `LNO40070617` (ab 30. Jänner 2024), § 5 `LNO40070619` (ab 30. Jänner 2024), § 9 `LNO40082641`, § 10 `LNO40082642`,
§ 14 `LNO40082646`, § 15 `LNO40082647` (je ab 1. Jänner 2026), § 11 `LNO40005253` (ab 1. Jänner 2015), § 19 `LNO40020161`.
Historisch: § 9 `LNO40005251` und § 14 `LNO40020168` (Fassung am 31. Dezember 2025; § 14 galt so ab 1. Jänner 2018, davor
`LNO40005256` mit demselben Strafrahmen und derselben Z 9). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 3 Abs 3 Satz 2: „Der Veranstalter oder eine namhaft zu machende volljährige, entscheidungsfähige und verlässliche
Ansprechperson muss während der gesamten Dauer der Veranstaltung anwesend sein.“

§ 5 Z 3: Die Ansprechperson kann „vom Veranstalter durch Mitteilung an die Behörde bis zu einem Tag vor Beginn der
Veranstaltung ausgetauscht werden“.

§ 10 Abs 3 Z 2 lit b: Bezirksverwaltungsbehörde, wenn „die Höchstzahl der Besucher, die gleichzeitig die
Veranstaltungsbetriebsstätte besuchen können, 3000 Personen übersteigt“; Z 3 lit e: Landesregierung bei Musikfestivals über
„50.000 Personen“.

§ 14 Abs 1: „mit einer Geldstrafe bis zu € 7000,-, im Fall der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu
6 Wochen zu bestrafen.“ 
§ 19 Abs 1: Die beim Inkrafttreten aufrechten Genehmigungen und Anmeldungen „gelten bis zum Ablauf der darin festgesetzten
Frist weiter, sofern nicht andere gesetzliche Bestimmungen gegenteiliges anordnen.“

## Geltungsbeginn

§§ 3 und 5 in dieser Fassung seit 30. Jänner 2024, §§ 9, 10, 14 und 15 seit 1. Jänner 2026 (LGBl. Nr. 104/2025). Die
Funktionen liefern für frühere Tage `none`, ausgenommen `praesenzErfuellt` (ab 2015; § 3 Abs 3 Satz 2 lautete in
`LNO40052133` gleich), `ankuendigungAm` und `strafnorm` (§ 9 und § 14 Abs 1 Z 9), die
auch die frühere Fassung (§ 14: `LNO40005256`, `LNO40020168`) vom 1. Jänner 2015 bis 31. Dezember 2025 kennen: Dort mussten auch Wohnsitz oder Aufenthaltsort
der Vertretungsberechtigten auf der Ankündigung stehen. Ältere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "VeranstaltungsG NÖ"`, Vwgh und Lvwg, mit Text). Zu §§ 5, 9, 11, 14, 15
und 19 fand sich kein Rechtssatz, der die hier modellierten Regeln auslegt; LVwG-S-646/001-2026 und LVwG-AV-431/002-2026
(beide zu § 3) betreffen die Unterbrechungspflicht und die Parteien (`NOeVAG.Verfahren`, `NOeVAG.Geltung`).

## Befunde

* **Seit 2026 genügt der Name der Vertretungsberechtigten** auf der Ankündigung, ihr Wohnsitz nicht mehr
  (`ankuendigung_wohnsitz_vertreter`).
* **Der Versuch ist nicht strafbar:** Das Gesetz ordnet ihn nicht an (§ 8 Abs 1 VStG), anders als § 30 Abs 3 in Kärnten.
* **Ein Tag vor Beginn darf die Ansprechperson noch gewechselt werden, am Veranstaltungstag nicht mehr**
  (`wechsel_grenze`).

## Annahmen und Lesarten

1. **§ 5 Z 3:** ‚Bis zu einem Tag vor Beginn‘ heißt bis einschließlich des Vortags.
2. **§ 10 Abs 3:** Treffen mehrere Ziffern zu, gilt die höhere Instanz (Landesregierung vor Bezirksverwaltungsbehörde vor
   Gemeinde); die Z 3 (Landesregierung) nennt Fälle, die Z 2 (Bezirk) mit erfassen könnte.
   Angenommen ist, dass keine Übertragungsverordnung nach § 17 Abs 2 (Betriebsstätten über 500 Besucher, auf Antrag der
   Gemeinde an eine staatliche Behörde) besteht.
3. **§ 14 Abs 1:** Gerichtlich strafbare Taten sind nach dem Einleitungssatz am Ende der Aufzählung ausgenommen; ein bloßer
   Versuch ist mangels Anordnung nicht strafbar.
4. **§ 19 Abs 1:** Ohne festgesetzte Frist gelten alte Genehmigungen weiter (kein Ablauf festgesetzt); ‚andere gesetzliche
   Bestimmungen‘ sind eine Eingabe.

## Nicht modelliert

* § 14 Abs 2 (Verfall, Befugnis).
* § 15 Abs 6 (Überwachungskosten), § 19 Abs 3 (Befristungen alter Bewilligungen).
* § 3 Abs 4 bis 6 (in `NOeVAG.Verfahren`), § 5 Z 1, 2 und 4 bis 9 im Einzelnen (Inhalt der Anmeldung).
* § 6 (Verfahren, Auflagen), § 8b, § 8c, § 10 Abs 4 bis 6, § 12 Abs 3 bis 5, § 13 (Filme), § 15 Abs 1 bis 3, 5,
  § 16 bis § 18.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 9, 10, 11, 14, 15, 19 NÖ Veranstaltungsgesetz | `ankuendigungAm`, `staetteBehoerde`, `raeumungErlaubt`, `strafnorm`

namespace AustrianLawLean.NOeVAG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

def inKraft2015 : Datum := ⟨2015, 1, 1⟩
def inKraft2024 : Datum := ⟨2024, 1, 30⟩
def inKraft2026 : Datum := ⟨2026, 1, 1⟩

/-! ## §§ 3, 5 und 11: Anwesenheit, Wechsel der Ansprechperson -/

/-- § 3 Abs 3 und § 11 Abs 2: die anwesende Person während der Veranstaltung. -/
structure Praesenz where
  /-- Veranstalter oder namhaft gemachte Ansprechperson während der gesamten Dauer anwesend. -/
  durchgehendAnwesend : Bool
  /-- für behördliche Anfragen auffindbar. -/
  auffindbar : Bool
  /-- durch Alkohol oder Suchtmittel beeinträchtigt. -/
  beeintraechtigt : Bool

/-- § 3 Abs 3 Satz 2 und § 11 Abs 2: Anwesenheitspflicht erfüllt? `none` vor dem 1. Jänner 2015. -/
def praesenzErfuellt (p : Praesenz) (tag : Datum) : Option Bool :=
  if gilt inKraft2015 tag then some (p.durchgehendAnwesend && p.auffindbar && !p.beeintraechtigt) else none

theorem praesenz_beispiele :
    praesenzErfuellt ⟨true, true, false⟩ ⟨2026, 6, 1⟩ = some true ∧ praesenzErfuellt ⟨true, true, true⟩ ⟨2026, 6, 1⟩ = some false ∧
      praesenzErfuellt ⟨false, true, false⟩ ⟨2026, 6, 1⟩ = some false ∧
      praesenzErfuellt ⟨true, false, false⟩ ⟨2026, 6, 1⟩ = some false ∧ praesenzErfuellt ⟨true, true, false⟩ ⟨2014, 12, 31⟩ = none := by
  decide

/-- § 5 Z 3: Darf die Ansprechperson durch Mitteilung am Tag `mitteilung` noch getauscht werden (bis zum Vortag)? `none`
für Mitteilungen vor dem 30. Jänner 2024. -/
def wechselRechtzeitig (beginn mitteilung : Datum) : Option Bool :=
  if gilt inKraft2024 mitteilung then some (Datum.lt mitteilung beginn) else none

theorem wechsel_grenze :
    wechselRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = some true ∧ wechselRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some false ∧
      wechselRechtzeitig ⟨2028, 3, 1⟩ ⟨2028, 2, 29⟩ = some true ∧ wechselRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 1, 29⟩ = none := by
  decide

/-! ## § 9: Ankündigungen -/

/-- Die Angaben auf der schriftlichen Ankündigung. -/
structure Ankuendigung where
  name : Bool
  wohnsitzVeranstalter : Bool
  /-- juristische Person oder eingetragene Personengesellschaft. -/
  gesellschaft : Bool
  bezeichnungUndSitz : Bool
  namenVertreter : Bool
  wohnsitzVertreter : Bool

/-- § 9 Satz 1: Sind die Angaben vollständig? Seit 2026 genügen bei Gesellschaften Bezeichnung, Sitz und Namen der
Vertreter; 2015 bis 2025 war auch deren Wohnsitz nötig. `none` vor dem 1. Jänner 2015. -/
def ankuendigungAm (a : Ankuendigung) (tag : Datum) : Option Bool :=
  if gilt inKraft2015 tag then
    some (if a.gesellschaft then
        a.bezeichnungUndSitz && a.namenVertreter && (gilt inKraft2026 tag || a.wohnsitzVertreter)
      else a.name && a.wohnsitzVeranstalter)
  else none

/-- § 9 Satz 2 und § 12 Abs 2: Unvollständige Ankündigungen dürfen ohne weiteres Verfahren entfernt und vernichtet werden;
ebenso, sinngemäß, die Ankündigung einer untersagten Veranstaltung. -/
def entfernenErlaubt (a : Ankuendigung) (untersagt : Bool) (tag : Datum) : Option Bool :=
  (ankuendigungAm a tag).map (fun vollstaendig => !vollstaendig || untersagt)

theorem ankuendigung_wohnsitz_vertreter :
    ankuendigungAm ⟨false, false, true, true, true, false⟩ ⟨2025, 12, 31⟩ = some false ∧
      ankuendigungAm ⟨false, false, true, true, true, false⟩ ⟨2026, 1, 1⟩ = some true ∧
      ankuendigungAm ⟨true, true, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some true ∧
      ankuendigungAm ⟨true, false, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some false ∧
      entfernenErlaubt ⟨false, true, false, false, false, false⟩ false ⟨2026, 6, 1⟩ = some true ∧
      entfernenErlaubt ⟨true, true, false, false, false, false⟩ true ⟨2026, 6, 1⟩ = some true ∧
      entfernenErlaubt ⟨true, true, false, false, false, false⟩ false ⟨2026, 6, 1⟩ = some false ∧
      ankuendigungAm ⟨true, true, false, false, false, false⟩ ⟨2014, 12, 31⟩ = none := by
  decide

/-! ## § 10 Abs 3: Zuständigkeit für die Bewilligung der Betriebsstätte -/

/-- Die Behörde. -/
inductive Behoerde where
  | gemeinde
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- Die Merkmale der Betriebsstätte. -/
structure Betriebsstaette where
  mehrereGemeinden : Bool
  mehrereBezirke : Bool
  besucherGleichzeitig : Nat
  /-- Tanzveranstaltung mit eingebrachten Stoffen (Schaum, Styropor). -/
  schaumStyroporParty : Bool
  imUmherziehen : Bool
  motorsportAusserhalbStVO : Bool
  themenparkOderGefaehrlicheTiere : Bool
  musikfestival : Bool

/-- § 10 Abs 3: wer bewilligt die Betriebsstätte? Ohne Übertragungsverordnung nach § 17 Abs 2. `none` vor dem 1. Jänner 2026. -/
def staetteBehoerde (s : Betriebsstaette) (tag : Datum) : Option Behoerde :=
  if gilt inKraft2026 tag then
    some (
      if s.mehrereBezirke || s.imUmherziehen || s.motorsportAusserhalbStVO || s.themenparkOderGefaehrlicheTiere
          || (s.musikfestival && decide (50000 < s.besucherGleichzeitig)) then .landesregierung
      else if s.mehrereGemeinden || decide (3000 < s.besucherGleichzeitig) || s.schaumStyroporParty then
        .bezirksverwaltungsbehoerde
      else .gemeinde)
  else none

/-- § 10 Abs 3: 3 000 Besucher sind noch Sache der Gemeinde, 3 001 der Bezirksverwaltungsbehörde; ein Musikfestival mit genau
50 000 bleibt beim Bezirk. -/
theorem staette_grenzen :
    staetteBehoerde ⟨false, false, 3000, false, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some .gemeinde ∧
      staetteBehoerde ⟨false, false, 3001, false, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some .bezirksverwaltungsbehoerde ∧
      staetteBehoerde ⟨false, false, 50000, false, false, false, false, true⟩ ⟨2026, 6, 1⟩ = some .bezirksverwaltungsbehoerde ∧
      staetteBehoerde ⟨false, false, 50001, false, false, false, false, true⟩ ⟨2026, 6, 1⟩ = some .landesregierung ∧
      staetteBehoerde ⟨false, false, 100, false, true, false, false, false⟩ ⟨2026, 6, 1⟩ = some .landesregierung ∧
      staetteBehoerde ⟨false, false, 100, true, false, false, false, false⟩ ⟨2026, 6, 1⟩ = some .bezirksverwaltungsbehoerde ∧
      staetteBehoerde ⟨true, false, 100, false, false, false, false, false⟩ ⟨2025, 12, 31⟩ = none := by
  decide

/-- § 10 Abs 3a: Für besondere technische Betriebseinrichtungen oder -mittel (Bühnenmaschinerie, Drehbühnen, Personenbeförderung,
pyrotechnische Einrichtungen …; eine nach dem Pyrotechnikgesetz 2010 bewilligungspflichtige pyrotechnische
Einrichtung zählt nicht und ist bei der Eingabe nicht mitzuzählen) ist die Landesregierung zuständig; die Zuständigkeit für die Stätte selbst bleibt die des
Abs 3. `none` vor dem 1. Jänner 2026 oder wenn keine solche Einrichtung vorgesehen ist. -/
def technikBehoerde (besondereTechnik : Bool) (tag : Datum) : Option Behoerde :=
  if gilt inKraft2026 tag && besondereTechnik then some .landesregierung else none

theorem noe_vag_technik_beispiele :
    technikBehoerde true ⟨2026, 6, 1⟩ = some .landesregierung ∧ technikBehoerde false ⟨2026, 6, 1⟩ = none ∧
      technikBehoerde true ⟨2025, 12, 31⟩ = none := by
  decide

/-! ## § 15 Abs 4: Räumung -/

/-- Die Gründe der Z 1 bis 5. -/
structure Raeumungsgruende where
  untersagungsgrund : Bool
  unzumutbareBelaestigung : Wertung
  unmittelbareGefahr : Wertung
  /-- Z 3 zweite Alternative: öffentliche Ruhe, Ordnung und Sicherheit gefährdet. -/
  ordnungGefaehrdet : Wertung
  hoechstzahlUeberschritten : Bool
  jugendschutzVerletzt : Bool

/-- § 15 Abs 4: Die Behörde ‚kann‘ die Räumung verfügen, wenn ein Grund vorliegt (Befugnis); `none` vor dem 1. Jänner 2026. -/
def raeumungErlaubt (g : Raeumungsgruende) (tag : Datum) : Option Wertung :=
  if gilt inKraft2026 tag then
    some (Wertung.oder (.ofBool g.untersagungsgrund)
      (Wertung.oder g.unzumutbareBelaestigung (Wertung.oder g.unmittelbareGefahr (Wertung.oder g.ordnungGefaehrdet
        (Wertung.oder (.ofBool g.hoechstzahlUeberschritten) (.ofBool g.jugendschutzVerletzt))))))
  else none

theorem noe_vag_raeumung_beispiele :
    raeumungErlaubt ⟨false, .nein, .nein, .nein, false, false⟩ ⟨2026, 6, 1⟩ = some .nein ∧
      raeumungErlaubt ⟨false, .nein, .nein, .ja, false, false⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      raeumungErlaubt ⟨false, .nein, .nein, .nein, true, false⟩ ⟨2026, 6, 1⟩ = some .ja ∧
      raeumungErlaubt ⟨false, .offen, .nein, .nein, false, false⟩ ⟨2026, 6, 1⟩ = some .offen ∧
      raeumungErlaubt ⟨false, .offen, .nein, .nein, false, true⟩ ⟨2026, 6, 1⟩ = some .ja := by
  decide

/-! ## § 14: Strafen -/

/-- Die Tatbestände des § 14 Abs 1, die das Modell unterscheidet. -/
structure Tat where
  vollendet : Bool
  versucht : Bool
  gerichtlichStrafbar : Bool

/-- Die Sanktion. -/
inductive Sanktion where
  /-- eine gerichtlich strafbare Handlung. -/
  | gericht
  | keine
  /-- Geldstrafe bis zum Höchstbetrag in Cent; Ersatzfreiheitsstrafe bis zu so vielen Wochen. -/
  | strafe (hoechstCent ersatzWochen : Nat)
  deriving DecidableEq, Repr

/-- § 14 Abs 1: 7 000 Euro, Ersatzfreiheitsstrafe sechs Wochen; ein bloßer Versuch ist mangels Anordnung nicht strafbar
(§ 8 Abs 1 VStG). `none` vor dem 1. Jänner 2015 (die Höhe war 2015 bis 2025 gleich). -/
def strafnorm (t : Tat) (tag : Datum) : Option Sanktion :=
  if gilt inKraft2015 tag then
    some (if t.gerichtlichStrafbar then .gericht
      else if t.vollendet then .strafe 700000 6 else .keine)
  else none

/-- § 14: Der Versuch allein bleibt straflos. -/
theorem versuch_straflos (t : Tat) (tag : Datum) (h : gilt inKraft2015 tag = true) (hv : t.vollendet = false)
    (hg : t.gerichtlichStrafbar = false) : strafnorm t tag = some .keine := by
  simp [strafnorm, h, hv, hg]

theorem noe_vag_strafe_beispiele :
    strafnorm ⟨true, false, false⟩ ⟨2025, 6, 1⟩ = some (.strafe 700000 6) ∧
      strafnorm ⟨false, true, false⟩ ⟨2026, 6, 1⟩ = some .keine ∧ strafnorm ⟨true, false, true⟩ ⟨2026, 6, 1⟩ = some .gericht := by
  decide

/-- § 14 Abs 1 Z 9 mit § 9: Wer eine unvollständige Ankündigung veröffentlicht, begeht eine Übertretung; ob die Angaben
reichten, richtet sich nach dem Tag der Ankündigung. -/
def ankuendigungsUebertretung (a : Ankuendigung) (tag : Datum) : Option Sanktion :=
  (ankuendigungAm a tag).bind (fun vollstaendig => strafnorm ⟨!vollstaendig, false, false⟩ tag)

theorem ankuendigung_strafe :
    ankuendigungsUebertretung ⟨false, false, true, true, true, false⟩ ⟨2025, 12, 31⟩ = some (.strafe 700000 6) ∧
      ankuendigungsUebertretung ⟨false, false, true, true, true, false⟩ ⟨2026, 1, 1⟩ = some .keine := by
  decide

/-! ## § 19 Abs 1: Übergang -/

/-- § 19 Abs 1: Alte Genehmigungen gelten bis zum Ablauf ihrer Frist weiter, ohne Frist unbefristet, soweit nichts anderes
angeordnet ist. -/
def altGenehmigungGilt (fristEnde : Option Datum) (anderesAngeordnet : Bool) (tag : Datum) : Bool :=
  !anderesAngeordnet && (match fristEnde with
    | some f => Datum.le tag f
    | none => true)

theorem noe_vag_uebergang_grenze :
    altGenehmigungGilt (some ⟨2030, 6, 30⟩) false ⟨2030, 6, 30⟩ = true ∧
      altGenehmigungGilt (some ⟨2030, 6, 30⟩) false ⟨2030, 7, 1⟩ = false ∧
      altGenehmigungGilt none false ⟨2030, 7, 1⟩ = true ∧ altGenehmigungGilt none true ⟨2026, 1, 1⟩ = false := by
  decide

end AustrianLawLean.NOeVAG.Betrieb
