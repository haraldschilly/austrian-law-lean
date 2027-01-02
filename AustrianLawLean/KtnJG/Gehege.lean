import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Jagdgesetz 2000: Gehege (§ 8)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026, abgerufen am 31. Dezember 2026. Kärntner Jagdgesetz 2000,
Gesetzesnummer 20000013. Dokumentnummer: § 8 (`LKT40015326`, seit 23. Jänner 2021). Frühere Fassung (`LKT40004179`, 8. Juni 2010 bis
22. Jänner 2021): In Abs 4 war statt der Kärntner Jägerschaft der Landesjagdbeirat zu hören; die übrigen hier abgebildeten Sätze stimmen
überein. Vor dem 8. Juni 2010 gibt das Modell keine Antwort.

## Geltungsbeginn

Die Funktion zum Baubeginn nimmt den Tag des Einlangens der Anzeige und liefert vor dem 8. Juni 2010 `none`. Übergangsrecht (Anlage 1):
Anhängige Verfahren nach § 8 bei Inkrafttreten der Novelle LGBl. Nr. 7/2004 waren nach altem Recht abzuschließen; bestimmte
Fleischproduktionsgatter gelten als Gehege. Beides betrifft Anzeigen vor 2010 und ist nicht modelliert.

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 8 Abs 2:** „Gehege müssen gegen benachbarte Grundstücke so abgeschlossen sein, dass das Wild – mit Ausnahme des Federwildes –
  weder ein- noch auswechseln kann.“
* **§ 8 Abs 4 Satz 2:** „Vor Ablauf dieser Frist darf weder eine Untersagung des Geheges noch eine Feststellung, dass der Errichtung keine
  Untersagungsgründe entgegenstehen, erfolgen.“
* **§ 8 Abs 5:** „Die Landesregierung hat die Anlage eines Geheges zu untersagen, wenn die Einfriedung nicht so beschaffen ist, dass sie dem
  Abs. 2 entspricht oder wenn die Jagdausübung in den umliegenden Jagdgebieten dadurch wesentlich beeinträchtigt wäre.“
* **§ 8 Abs 6:** „Erfolgt eine Untersagung binnen acht Wochen nach Einlangen der vollständigen Anzeige nicht oder stellt die Landesregierung vor
  Ablauf dieser Frist fest, dass der Anlage des Geheges keine Untersagungsgründe entgegenstehen, darf mit der Errichtung begonnen werden,
  und zwar“
* **§ 8 Abs 7 Satz 2:** „Der Verkauf von Abschüssen ist verboten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. 1. 2027 (Norm „JagdG Krnt 2000 §8“): 11 Rechtssätze des VwGH, kein Treffer beim LVwG.
* **VwGH 2011/03/0126** (26. 6. 2013, ECLI:AT:VWGH:2013:2011030126.X01): Aus § 8 Abs 6 lit a ergibt sich, dass die Gehegefläche bei der
  Mindestgröße eines Eigenjagdgebietes nicht einzurechnen ist. Das Modell führt deshalb die verbleibende Fläche als Eingabe.
* **VwGH 2012/03/0088** (21. 12. 2012, ECLI:AT:VWGH:2012:2012030088.X01 zum Abschlussgebot, .X03 zur Auflassung): Lücken, durch die Haarwild ein- oder auswechseln kann,
  widersprechen dem Abschlussgebot des Abs 2, und eine solche Einfriedung trägt als nachträglicher Untersagungsgrund die Auflassung.
* **VwGH 2007/03/0242** (21. 10. 2010, ECLI:AT:VWGH:2010:2007030242.X01) erging zu § 8 Abs 5 in der Fassung LGBl. Nr. 53/2006 (Fleischgehege:
  nur die Einfriedung). Die seit 2010 geltende Fassung enthält diese Einschränkung nicht; das Modell folgt dem Wortlaut.

## Befunde

* **Schweigen gilt nur bei vollständiger Anzeige (`unvollstaendig_nie_ja`):** Die acht Wochen laufen ab dem Einlangen der vollständigen
  Anzeige; ist sie unvollständig, entsteht kein Recht zum Baubeginn (liegt trotzdem eine Feststellung vor, sagt das Modell
  `offen`).
* **Verpachtetes Revier (`gemeindejagd_vor_pachtende`):** Im Gemeindejagdgebiet braucht der Bau vor Ablauf der Pachtzeit die Zustimmung des
  Pächters und eine ausreichende Restfläche.

## Nicht modelliert

* § 8 Abs 1 (Begriff) und der Lageplan im Einzelnen; Abs 8 Satz 2 (Aussetzen in fremden Gebieten nach § 73) und Satz 4 und 6
  (Prognose und Anhörung bei der Genehmigung).
* Die Zustellung der Untersagung als Rechtsfrage: Der Aufrufer nennt den Tag, an dem sie erfolgt ist. Die Straftatbestände zu § 8 (§ 98) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Kärntner Jagdgesetz 2000: Gehege – Anzeige, drei Wochen Anhörung, acht Wochen Untersagungsfrist, Baubeginn, Tötung, Auflassung | `unvollstaendig_nie_ja`, `gemeindejagd_vor_pachtende`

namespace AustrianLawLean.KtnJG.Gehege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist)

/-- Beginn der ältesten abgebildeten Fassung des § 8. -/
def geltungsbeginn : Datum := ⟨2010, 6, 8⟩

/-! ## Anzeige (Abs 3) -/

/-- Angaben und Beilagen der Anzeige nach § 8 Abs 3. -/
structure Unterlagen where
  wildarten : Bool
  grundstuecke : Bool
  einfriedungBeschrieben : Bool
  lageplan : Bool
  eigentumOderZustimmung : Bool
  /-- Soll Schalenwild gehalten werden und liegt das Gehege auf Wald? -/
  schalenwildAufWald : Bool
  rodungsbewilligung : Bool

/-- § 8 Abs 3: Sind alle Angaben und Beilagen da? Die Rodungsbewilligung nur, wenn Schalenwild auf Wald gehalten werden soll.
    @key 20000013/p8/abs3 -/
def vollstaendig (u : Unterlagen) : Bool :=
  u.wildarten && u.grundstuecke && u.einfriedungBeschrieben && u.lageplan && u.eigentumOderZustimmung &&
    (!u.schalenwildAufWald || u.rodungsbewilligung)

/-- Muster einer vollständigen Anzeige ohne Wald. -/
def musterUnterlagen : Unterlagen :=
  { wildarten := true, grundstuecke := true, einfriedungBeschrieben := true, lageplan := true, eigentumOderZustimmung := true,
    schalenwildAufWald := false, rodungsbewilligung := false }

theorem wald_braucht_rodung :
    vollstaendig musterUnterlagen = true ∧ vollstaendig { musterUnterlagen with schalenwildAufWald := true } = false ∧
      vollstaendig { musterUnterlagen with schalenwildAufWald := true, rodungsbewilligung := true } = true := by decide

/-! ## Anhörung (Abs 4) und Untersagungsgründe (Abs 5) -/

/-- § 8 Abs 4 Satz 2: Darf die Landesregierung am Tag `tag` schon entscheiden, wenn sie die Anzeige am Tag `uebermittelt` zur Stellungnahme
    weitergegeben hat (drei Wochen)? Ob ein Fristende an einem freien Tag rückt, ist eine offene Lesart.
    @key 20000013/p8/abs4/satz2 -/
def entscheidungErlaubt (uebermittelt tag : Datum) : Wertung :=
  nicht (behoerdenfrist uebermittelt (Datum.plusTage uebermittelt 21) tag)

/-- Beispiel: Weitergabe Montag, 4. Jänner 2027; bis 25. Jänner 2027 (Montag) nicht, am 26. Jänner schon. -/
theorem ktnjg_anhoerung_grenze :
    entscheidungErlaubt ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = nein ∧ entscheidungErlaubt ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = ja := by decide +kernel

/-- § 8 Abs 5 mit Abs 2: Muss die Anlage untersagt werden? `haarwildKannWechseln` ist die Tatsache, dass Wild außer Federwild ein- oder
    auswechseln kann; die wesentliche Beeinträchtigung der Nachbarreviere ist eine Wertung.
    @key 20000013/p8/abs2
    @key 20000013/p8/abs5 -/
def untersagungPflicht (haarwildKannWechseln : Bool) (nachbarjagdWesentlichBeeintraechtigt : Wertung) : Wertung :=
  oder (ofBool haarwildKannWechseln) nachbarjagdWesentlichBeeintraechtigt

theorem luecke_untersagt (w : Wertung) : untersagungPflicht true w = ja := by cases w <;> rfl

example : untersagungPflicht true nein = ja := luecke_untersagt nein

theorem dicht_dann_wertung (w : Wertung) : untersagungPflicht false w = w := by cases w <;> rfl

example : untersagungPflicht false offen = offen := dicht_dann_wertung offen

/-! ## Baubeginn (Abs 6) -/

/-- Wo das Gehege liegt. -/
inductive Lage where
  /-- Eigenjagdgebiet; `bleibtEigenjagd`: die verbleibende Fläche reicht für die festgestellte Eigenschaft. -/
  | eigenjagd (bleibtEigenjagd : Bool)
  /-- Gemeindejagdgebiet. -/
  | gemeindejagd (pachtEnde : Datum) (paechterStimmtZu bleibtGemeindejagd : Bool)

/-- Ein Anzeigeverfahren. -/
structure Verfahren where
  eingelangt : Datum
  /-- Tag der Weitergabe zur Stellungnahme (Abs 4). -/
  uebermittelt : Datum
  /-- Ist die Anzeige vollständig? (`vollstaendig` oder eine offene Frage.) -/
  anzeigeVollstaendig : Wertung
  /-- Tag, an dem eine Untersagung erfolgt ist. -/
  untersagt : Option Datum
  /-- Tag der Feststellung, dass keine Untersagungsgründe entgegenstehen. -/
  freigestellt : Option Datum
  lage : Lage

/-- Ergebnis zum Baubeginn. -/
inductive Baubeginn where
  | ja | nein | offen
  /-- Das Gesetz nennt für diesen Fall keine Erlaubnis (Eigenjagd, deren Rest nicht mehr reicht). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 8 Abs 6 lit a und b: darf nach der Lage schon am Tag `tag` gebaut werden (die Freigabe vorausgesetzt)?
    @key 20000013/p8/abs6/lita
    @key 20000013/p8/abs6/litb -/
def lageErlaubt (l : Lage) (tag : Datum) : Baubeginn :=
  match l with
  | .eigenjagd true => .ja
  | .eigenjagd false => .nichtGeregelt
  | .gemeindejagd ende zu bleibt => if Datum.lt ende tag || (zu && bleibt) then .ja else .nein

/-- Die Freigabe: durch rechtzeitige Feststellung oder durch Ablauf der acht Wochen ohne Untersagung (`ja`). Eine Untersagung in der Frist
    schließt sie aus (nach schon ergangener Feststellung: `offen`, Lesart); eine spätere Untersagung oder eine Feststellung vor Ende der Anhörung lässt sie `offen` (Lesarten). -/
def freigabe (v : Verfahren) (tag : Datum) : Wertung :=
  let frist (d : Datum) := behoerdenfrist v.eingelangt (Datum.plusTage v.eingelangt 56) d
  let abgelaufen := nicht (frist tag)
  let durchBescheid : Wertung :=
    match v.freigestellt with
    | none => nein
    | some f => if Datum.lt tag f then nein
                else und (frist f) (if entscheidungErlaubt v.uebermittelt f = ja then ja else offen)
  let erteilt := oder durchBescheid abgelaufen
  match v.untersagt with
  | none => erteilt
  | some u => if Datum.lt tag u then erteilt
              else if (v.freigestellt.map (Datum.lt · u)).getD false && durchBescheid = ja then offen
              else if frist u = ja then nein else und erteilt offen

/-- § 8 Abs 6: Darf am Tag `tag` mit der Errichtung begonnen werden? `none` für Anzeigen vor dem 8. Juni 2010.
    @key 20000013/p8/abs6/satz1 -/
def baubeginn (v : Verfahren) (tag : Datum) : Option Baubeginn :=
  if Datum.lt v.eingelangt geltungsbeginn then none
  else some (match und v.anzeigeVollstaendig (freigabe v tag) with
    | .nein => if v.anzeigeVollstaendig = .nein ∧ (v.freigestellt.map (Datum.le · tag)).getD false
        ∧ (v.untersagt.map (Datum.lt tag)).getD true ∧ lageErlaubt v.lage tag ≠ .nein then .offen else .nein
    | .offen => (match lageErlaubt v.lage tag with
      | .ja => .offen
      | x => x)
    | .ja => lageErlaubt v.lage tag)

/-- Ohne vollständige Anzeige läuft keine Frist: nie ein „ja“. -/
theorem unvollstaendig_nie_ja (v : Verfahren) (tag : Datum) (h : v.anzeigeVollstaendig = nein) :
    baubeginn v tag ≠ some .ja := by
  unfold baubeginn
  rw [h]
  split
  · simp
  · simp only [und]
    split <;> simp

/-- Muster: Anzeige am Montag, 4. Jänner 2027 eingelangt und am selben Tag weitergegeben, Eigenjagd mit ausreichendem Rest. -/
def musterVerfahren : Verfahren :=
  { eingelangt := ⟨2027, 1, 4⟩, uebermittelt := ⟨2027, 1, 4⟩, anzeigeVollstaendig := .ja, untersagt := none, freigestellt := none,
    lage := .eigenjagd true }

example : baubeginn { musterVerfahren with anzeigeVollstaendig := .nein } ⟨2027, 6, 1⟩ ≠ some .ja :=
  unvollstaendig_nie_ja _ _ rfl

/-- Acht Wochen ab 4. Jänner 2027 enden am Montag, 1. März 2027: an diesem Tag noch nicht, am 2. März schon. -/
theorem schweigen_grenze :
    baubeginn musterVerfahren ⟨2027, 3, 1⟩ = some .nein ∧ baubeginn musterVerfahren ⟨2027, 3, 2⟩ = some .ja := by decide +kernel

theorem untersagung_wirkt :
    baubeginn { musterVerfahren with untersagt := some ⟨2027, 3, 1⟩ } ⟨2027, 6, 1⟩ = some .nein ∧
      baubeginn { musterVerfahren with untersagt := some ⟨2027, 3, 2⟩ } ⟨2027, 6, 1⟩ = some .offen := by decide +kernel

theorem feststellung_kuerzt_ab :
    baubeginn { musterVerfahren with freigestellt := some ⟨2027, 2, 1⟩ } ⟨2027, 2, 1⟩ = some .ja ∧
      baubeginn { musterVerfahren with freigestellt := some ⟨2027, 2, 1⟩ } ⟨2027, 1, 31⟩ = some .nein ∧
      baubeginn { musterVerfahren with freigestellt := some ⟨2027, 1, 20⟩ } ⟨2027, 2, 1⟩ = some .offen := by decide +kernel

/-- Unvollständige Anzeige: vor dem Tag einer Feststellung `nein`, ab ihm `offen`; eine Untersagung nach ergangener Feststellung
    lässt die Frage `offen`. -/
theorem feststellung_und_mangel :
    baubeginn { musterVerfahren with anzeigeVollstaendig := .nein, freigestellt := some ⟨2027, 6, 1⟩ } ⟨2027, 1, 5⟩ = some .nein ∧
      baubeginn { musterVerfahren with anzeigeVollstaendig := .nein, freigestellt := some ⟨2027, 2, 1⟩ } ⟨2027, 2, 1⟩ = some .offen ∧
      baubeginn { musterVerfahren with freigestellt := some ⟨2027, 2, 1⟩, untersagt := some ⟨2027, 2, 15⟩ } ⟨2027, 2, 20⟩
        = some .offen := by decide +kernel

theorem gemeindejagd_vor_pachtende :
    baubeginn { musterVerfahren with lage := .gemeindejagd ⟨2030, 12, 31⟩ false true } ⟨2027, 6, 1⟩ = some .nein ∧
      baubeginn { musterVerfahren with lage := .gemeindejagd ⟨2030, 12, 31⟩ true false } ⟨2027, 6, 1⟩ = some .nein ∧
      baubeginn { musterVerfahren with lage := .gemeindejagd ⟨2030, 12, 31⟩ true true } ⟨2027, 6, 1⟩ = some .ja ∧
      baubeginn { musterVerfahren with lage := .gemeindejagd ⟨2030, 12, 31⟩ false true } ⟨2030, 12, 31⟩ = some .nein ∧
      baubeginn { musterVerfahren with lage := .gemeindejagd ⟨2030, 12, 31⟩ false false } ⟨2031, 1, 1⟩ = some .ja := by decide +kernel

theorem eigenjagd_ohne_rest :
    baubeginn { musterVerfahren with lage := .eigenjagd false } ⟨2027, 6, 1⟩ = some .nichtGeregelt ∧
      baubeginn { musterVerfahren with eingelangt := ⟨2010, 6, 7⟩ } ⟨2027, 6, 1⟩ = none := by decide +kernel

/-! ## Betrieb (Abs 7 bis 9) -/

/-- Wer im Gehege töten will. -/
inductive Toeter where
  | anleger | betreiber | beauftragt | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 7 Satz 1: Wer darf in einem Fleischgehege Wild töten? Für andere Gehege regelt der Absatz nichts (`none`); Tierschutzrecht
    bleibt unberührt.
    @key 20000013/p8/abs7/satz1 -/
def darfToeten (fleischgehege : Bool) (t : Toeter) : Option Bool :=
  if fleischgehege then some (decide (t ≠ .andere)) else none

theorem toeten_beispiele :
    darfToeten true .beauftragt = some true ∧ darfToeten true .andere = some false ∧ darfToeten false .andere = none := by decide

/-- § 8 Abs 7 Satz 2: Dürfen Abschüsse verkauft werden? Gelesen als Satz über Fleischgehege (Lesart nach der Stellung im Absatz).
    @key 20000013/p8/abs7/satz2 -/
def abschussVerkaufVerboten (fleischgehege : Bool) : Option Bool :=
  if fleischgehege then some true else none

theorem abschussverkauf_beispiel : abschussVerkaufVerboten true = some true ∧ abschussVerkaufVerboten false = none := by decide

/-- § 8 Abs 9 Satz 1: Hat die Landesregierung die Auflassung zu verfügen?
    @key 20000013/p8/abs9/satz1 -/
def auflassungPflicht (ohneWirksameAnzeige abweichend : Bool) (nachtraeglichUntersagungsgrund : Wertung) : Wertung :=
  oder (ofBool (ohneWirksameAnzeige || abweichend)) nachtraeglichUntersagungsgrund

theorem ktnjg_auflassung_beispiele :
    auflassungPflicht true false nein = ja ∧ auflassungPflicht false true nein = ja ∧ auflassungPflicht false false nein = nein ∧
      auflassungPflicht false false offen = offen := by decide

/-- Adressat des Auflassungsauftrags. -/
inductive Adressat where
  | anzeigerOderNachfolger | veranlasser | grundeigentuemer
  deriving DecidableEq, Repr

/-- § 8 Abs 9 Satz 2: Wem ist die Auflassung aufzutragen? Bei konsenslos errichteten Gehegen dem Veranlasser, sonst dem Anzeiger oder
    Rechtsnachfolger; ist er nicht heranziehbar, dem Grundeigentümer oder Verfügungsberechtigten.
    @key 20000013/p8/abs9/satz2 -/
def adressat (konsenslos heranziehbar : Bool) : Adressat :=
  if heranziehbar then (if konsenslos then .veranlasser else .anzeigerOderNachfolger) else .grundeigentuemer

theorem ktnjg_adressat_beispiele :
    adressat false true = .anzeigerOderNachfolger ∧ adressat true true = .veranlasser ∧ adressat true false = .grundeigentuemer := by decide

/-- § 8 Abs 8 Satz 3 und 5: Steht der Entlassung von Schalenwild aus dem Gehege die Genehmigungspflicht entgegen? Ohne Genehmigung ja; bei
    Rotwild darf sie nur für Kern- oder Randzonen erteilt werden. `true` heißt nur: diese beiden Sätze hindern nicht. Rotwild ist
    Schalenwild; die Eingabe „Rotwild, kein Schalenwild“ ist unmöglich (`none`).
    @key 20000013/p8/abs8/satz3
    @key 20000013/p8/abs8/satz5 -/
def entlassungNichtGehindert (schalenwild rotwild genehmigt rotwildzone : Bool) : Option Bool :=
  if rotwild && !schalenwild then none else some (!schalenwild || (genehmigt && (!rotwild || rotwildzone)))

theorem ktnjg_entlassung_beispiele :
    entlassungNichtGehindert true false false false = some false ∧ entlassungNichtGehindert true false true false = some true ∧
      entlassungNichtGehindert true true true false = some false ∧ entlassungNichtGehindert true true true true = some true ∧
      entlassungNichtGehindert false false false false = some true ∧ entlassungNichtGehindert false true false false = none := by decide

/-! ## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p8/abs1: Begriff des Geheges.
* @nicht-modelliert 20000013/p8/abs4/satz1: Weitergabe zur Stellungnahme; nur der Tag geht ein.
* @nicht-modelliert 20000013/p8/abs4/satz3: keine Parteistellung.
* @nicht-modelliert 20000013/p8/abs8/satz1: Verständigung bei Ausbruch (unverzüglich).
* @nicht-modelliert 20000013/p8/abs8/satz2: Verweis auf § 73 Abs 3.
* @nicht-modelliert 20000013/p8/abs8/satz4: Prognose bei der Genehmigung.
* @nicht-modelliert 20000013/p8/abs8/satz6: Anhörung.
* @nicht-modelliert 20000013/p8/abs9/satz3: Anhörung.
-/

end AustrianLawLean.KtnJG.Gehege
