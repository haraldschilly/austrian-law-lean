import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Veranstaltungsgesetz: Zuständigkeit für die Anmeldung, Fristen und Strafrahmen (§§ 4, 12, 14)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 14. Dezember 2026, Gesetzesnummer 20000630
(„StF: LGBl. 7070-0“, zuletzt geändert durch LGBl. Nr. 25/2026). Dokumentnummern der geltenden Fassung (Einzelansicht,
RIS, 14. Dezember 2026): § 4 LNO40082633 (gültig ab 1. Jänner 2026), § 12 LNO40005254 (ab 1. Jänner 2015), § 14
LNO40082646 (ab 1. Jänner 2026). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 4 Abs 1: „Veranstaltungen sind vom Veranstalter […] bei der Gemeinde des Veranstaltungsortes, wenn die
Veranstaltung nur in einer Gemeinde stattfindet oder […] bei der Bezirksverwaltungsbehörde, wenn […] die
Höchstzahl der Besucher, die gleichzeitig die Veranstaltung besuchen können, 3000 Personen übersteigt […]
bei der Landesregierung, wenn […] sich die Veranstaltung über mehrere Bezirke erstreckt […] Musikfestivals
veranstaltet werden, bei denen die Höchstzahl der Besucher, die gleichzeitig die Veranstaltung besuchen können,
die Zahl von 50.000 Personen übersteigt […] schriftlich […] anzumelden.“

§ 4 Abs 2: „Veranstaltungen, sind bei der Gemeinde spätestens vier Wochen, sonst spätestens acht Wochen vor
Veranstaltungsbeginn anzumelden.“

§ 12 Abs 1 Z 1: „keine Anmeldung vorliegt oder die in der Anmeldung enthaltenen Angaben unrichtig oder
unvollständig sind und bei der Gemeinde nicht spätestens zwei Wochen, bei allen anderen Veranstaltungsbehörden
nicht spätestens vier Wochen vor der Veranstaltung vollständig nachgereicht werden“ (Untersagung und Abbruch).

§ 14 (Strafbestimmungen): Verwaltungsübertretung, „mit einer Geldstrafe bis zu € 7000,-, im Fall der
Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 6 Wochen“.

Das Gesetz gilt nur für **öffentliche** Veranstaltungen (§ 1 Abs 1), also für allgemein zugängliche (§ 1 Abs 2), und nimmt
viele Arten ganz aus (§ 1 Abs 4). Beides setzt das Modell voraus und prüft es nicht.

Rechtsprechung: abgefragt im RIS am 14. Dezember 2026 (OGD-API) nach dem Normkürzel des RIS, `VeranstaltungsG NÖ 2007`
(unter dem Gesetzestitel findet die Suche nichts): VwGH 12, LVwG Niederösterreich 37 Dokumente. Gelesen und einschlägig:

* VwGH 27. 5. 2009, 2007/05/0180 (ECLI:AT:VWGH:2009:2007050180.X00), zu § 4 Abs 2 und § 12 Abs 1 Z 1: Unterlagen, die erst
  innerhalb der letzten vier Wochen vor der Veranstaltung einlangen, sind verspätet. Die Fristen sollen der Behörde genug
  Zeit zur Prüfung geben; wer sie versäumt, trägt die Folgen. Einen Anspruch auf Bewilligung unter Auflagen trotz
  unvollständiger Anmeldung gibt es nicht.
* VwGH 23. 4. 2010, 2008/02/0416 (ECLI:AT:VWGH:2010:2008020416.X02): Veranstaltungen Freiwilliger Feuerwehren sind nicht
  nach § 1 Abs 4 Z 1 ausgenommen.
* LVwG Niederösterreich 18. 9. 2023, LVwG-S-2024/001-2022: Strafe nach § 14 Abs 1 für ein Fest in einem Weinkeller, das über
  soziale Netzwerke für jedermann beworben und nicht angemeldet war. LVwG Niederösterreich 16. 5. 2023,
  LVwG-AV-1260/001-2022: Persönliche, namentliche Einladungen ohne Einlass für andere schließen die Öffentlichkeit aus.
* LVwG Niederösterreich 4. 2. 2025, LVwG-S-2478/001-2023: Für eine Krampus- und Nikolausveranstaltung gilt keine Pflicht zur
  Anmeldung (Volksbrauchtum, § 1 Abs 4 Z 12).

Zur Reihenfolge der drei Stellen (Annahme 1) wurde keine Entscheidung gefunden. Die Entscheidungen der
Landesverwaltungsgerichte binden andere Gerichte nicht.
Schlussbestimmungen gelesen: § 18 Abs 2 setzt § 4 Abs 1 und § 14 Abs 1 in der Fassung LGBl. Nr. 104/2025 mit
1. Jänner 2026 in Kraft; die Übergangsbestimmungen des § 19 betreffen den Übergang zur Stammfassung (2007) und das
Inkrafttreten von § 8 Abs 2 und 3 und § 14 Abs 1 Z 8a (2018), nicht die modellierten Fristen und Schwellen.

## Befunde

* **Die Zuständigkeit steigt mit der Größe, aber nicht überall gleich.** Eine Veranstaltung mit mehr als 3 000
  gleichzeitigen Besuchern ist nie mehr bei der Gemeinde anzumelden (`ueber_3000_nicht_gemeinde`). Die
  Landesregierung ist zuständig, sobald sich die Veranstaltung über mehrere Bezirke erstreckt, ein Motorsport
  außerhalb der StVO, ein Freizeitpark oder gefährliche Tiere hinzukommen (`landesregierung_bedingungen`) oder ein Musikfestival
  über 50 000 Besucher hat (`musikfestival_landesregierung`, `musikfestival_grenze`); die Grenze zur Bezirksverwaltungsbehörde ist `besucher_grenze`.
* **Die Nachreichung liegt näher am Beginn als die Anmeldung.** Für jede Stelle endet die Nachreichungsfrist
  später als die Anmeldefrist, also näher am Veranstaltungsbeginn (`nachreichung_spaeter_als_anmeldung`).
* **Grenzen beidseitig:** 28 Tage bei der Gemeinde, 56 Tage bei den übrigen Stellen (`gemeinde_tageszahl_grenze`,
  `bezirk_tageszahl_grenze`, `landesregierung_tageszahl_grenze`; diese drei zählen nur Tage, mit Kalenderdaten siehe unten).
* **Ist der rechnerische letzte Tag frei, so ist eine Anmeldung nach dem vorangehenden nicht freien Tag und bis zum rechnerischen Tag offen** (Beispiel `anmeldung_am_samstag`). Ein Nein gibt es erst nach dem rechnerischen
  Tag (`anmeldung_am_nein_iff`), ein Ja nie nach ihm (`anmeldung_am_ja`); Grenzfall: `anmeldung_am_samstag`.

## Annahmen und Lesarten

1. **Lesart Zuständigkeit:** Die Gemeinde ist zuständig, wenn keine höhere Stelle zuständig ist. Die Bedingungen
   einer Stelle sind Alternativen („wenn …“). Die Landesregierung geht vor, dann die Bezirksverwaltungsbehörde.
   Das Gesetz sagt das nicht ausdrücklich. Für die Lesart spricht: Z 1 trifft auf jede Veranstaltung in nur einer Gemeinde
   zu; ginge die Gemeinde vor, hätten Z 2 lit b und c und Z 3 lit b bis d bei solchen Veranstaltungen keinen Anwendungsfall.
2. **Lesart Wochen:** Eine Woche ist sieben Kalendertage; gezählt werden ganze Tage vor Veranstaltungsbeginn.
   Ob § 33 Abs 2 AVG (Ende der Frist an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember) auf diese vom
   Beginn zurückgerechneten Fristen spiegelbildlich wirkt, sagt der Text nicht. `anmeldungRechtzeitig` zählt nur die Tage.
   Mit Kalenderdaten rechnen `anmeldungRechtzeitigAm` und `nachreichungRechtzeitigAm`: Sie antworten dort `offen`
   (`Grundlagen.Fristende`, `Fristfunktion.rueckwaertsBehoerde`, Annahme 11). Verglichen wird der Tag des Einlangens;
   § 33 Abs 3 AVG (Postlauf) und § 13 AVG (Einbringen außerhalb der Amtsstunden) sind nicht modelliert.
3. **Tatsachen als Eingabe:** Die Eingabe-Felder (Gemeinden, Bezirke, Besucherzahl, Tanz mit Schaumstoffen,
   Motorsport, Freizeitpark, Musikfestival) sind Pflichtfelder ohne Voreinstellung.

## Nicht modelliert

* §§ 1, 2 und 13 (Öffentlichkeit, Ausnahmen, Verbote, Filmalter) stehen in `NOeVAG.Geltung`; §§ 3, 7, 8, 8a, 10 und 12
  (Veranstalter, Verlässlichkeit, Tanzschulen, Betriebsstätte, Untersagung) in `NOeVAG.Verfahren`. Trifft eine Ausnahme nach § 1
  Abs 4 zu, ist nicht anzumelden, auch wenn dieses Modul eine Stelle nennt.
* § 5 (Inhalt der Anmeldung), § 6 (Verfahren, Stellungnahmen, Auflagen), § 8b, § 8c, § 16 bis § 17a; §§ 9, 11, 14 und 15 Abs 4 in `NOeVAG.Betrieb`. § 14 Abs 2
  (Verfall) nur dem Namen nach. § 17 Abs 2: Die Zuständigkeit für Veranstaltungen über 500 Besucher kann
  auf Antrag der Gemeinde durch Verordnung auf eine staatliche Behörde übertragen werden; das Modell kennt solche Verordnungen nicht.
* Die Strafhöhe wird nur als Zahl festgehalten (`hoechstStrafeEuro`), nicht nach Tatbestand bemessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 12, 14 NÖ Veranstaltungsgesetz | `zustaendigkeit`, `gemeinde_tageszahl_grenze`, `anmeldung_am_samstag`, `ueber_3000_nicht_gemeinde`

namespace AustrianLawLean.NOeVAG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender)

/-- Zuständige Stelle für die Anmeldung (§ 4 Abs 1). -/
inductive Stelle where
  | gemeinde
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- Tatsachen einer Veranstaltung, soweit § 4 Abs 1 sie nennt. Alle Felder sind Pflicht,
ohne Voreinstellung. -/
structure Veranstaltung where
  /-- § 4 Abs 1 Z 2 lit a: Erstreckt sich die Veranstaltung über mehrere Gemeinden? (Die Gemeinde gilt nur, wenn
  „nur in einer Gemeinde“ stattfindet, Z 1.) -/
  mehrereGemeinden : Bool
  /-- § 4 Abs 1 Z 3 lit a: Erstreckt sie sich über mehrere Bezirke? -/
  mehrereBezirke : Bool
  /-- § 4 Abs 1 Z 2 lit b: Höchstzahl der gleichzeitigen Besucher. -/
  besucherGleichzeitig : Nat
  /-- § 4 Abs 1 Z 2 lit c: Tanzveranstaltung mit Stoffen (Schaum, Styropor). -/
  tanzMitSchaumStoffen : Bool
  /-- § 4 Abs 1 Z 3 lit b: Motorsport außerhalb des Geltungsbereiches der StVO. -/
  motorsportAusserhalbStvo : Bool
  /-- § 4 Abs 1 Z 3 lit c: Betrieb eines Freizeit- oder Themenparks oder gefährliche Tiere. -/
  freizeitparkOderGefaehrlicheTiere : Bool
  /-- § 4 Abs 1 Z 3 lit d: Musikfestival (wirkt nur mit mehr als 50 000 Besuchern). -/
  musikfestival : Bool

/-- § 4 Abs 1 Z 3: Landesregierung. Lesart: jede der Bedingungen genügt. -/
def landesregierungZustaendig (v : Veranstaltung) : Prop :=
  v.mehrereBezirke = true ∨ v.motorsportAusserhalbStvo = true ∨ v.freizeitparkOderGefaehrlicheTiere = true
    ∨ (v.musikfestival = true ∧ 50000 < v.besucherGleichzeitig)

/-- § 4 Abs 1 Z 2: Bezirksverwaltungsbehörde. Lesart: jede der Bedingungen genügt. -/
def bezirkZustaendig (v : Veranstaltung) : Prop :=
  v.mehrereGemeinden = true ∨ 3000 < v.besucherGleichzeitig ∨ v.tanzMitSchaumStoffen = true

instance (v : Veranstaltung) : Decidable (landesregierungZustaendig v) := by
  unfold landesregierungZustaendig; infer_instance

instance (v : Veranstaltung) : Decidable (bezirkZustaendig v) := by
  unfold bezirkZustaendig; infer_instance

/-- § 4 Abs 1: die Landesregierung geht vor, dann die Bezirksverwaltungsbehörde, sonst die Gemeinde
(Lesart, siehe Dateikopf). -/
def zustaendigkeit (v : Veranstaltung) : Stelle :=
  if landesregierungZustaendig v then .landesregierung
  else if bezirkZustaendig v then .bezirksverwaltungsbehoerde
  else .gemeinde

/-- § 4 Abs 2: „bei der Gemeinde spätestens vier Wochen, sonst spätestens acht Wochen vor
Veranstaltungsbeginn“. Lesart: eine Woche sind sieben Tage. -/
def anmeldefristTage : Stelle → Nat
  | .gemeinde => 28
  | _ => 56

/-- § 12 Abs 1 Z 1: Nachreichung „bei der Gemeinde … zwei Wochen, bei allen anderen … vier Wochen vor
der Veranstaltung“. Lesart wie oben. -/
def nachreichungsfristTage : Stelle → Nat
  | .gemeinde => 14
  | _ => 28

/-- § 4 Abs 2, nur die Zählung der Tage: Kommt die Anmeldung `tage` Tage vor Beginn bei der Stelle an, reicht die Zahl. Ob der
rechnerische letzte Tag ein freier Tag ist, sieht diese Funktion nicht; mit Kalenderdaten: `anmeldungRechtzeitigAm`. -/
def anmeldungRechtzeitig (s : Stelle) (tage : Nat) : Bool :=
  decide (anmeldefristTage s ≤ tage)

/-- § 4 Abs 2, Gemeinde, nur die Zahl der Tage (freie Tage bleiben außer Betracht): am 28. Tag vor Beginn reicht sie, am 27. nicht. -/
theorem gemeinde_tageszahl_grenze :
    anmeldungRechtzeitig .gemeinde 28 = true ∧ anmeldungRechtzeitig .gemeinde 27 = false := by
  decide

/-- § 4 Abs 2, Landesregierung (wie die übrigen Stellen, „sonst spätestens acht Wochen“), nur die Zahl der Tage: am 56. Tag
reicht sie, am 55. nicht. -/
theorem landesregierung_tageszahl_grenze :
    anmeldungRechtzeitig .landesregierung 56 = true ∧ anmeldungRechtzeitig .landesregierung 55 = false := by
  decide

/-- § 4 Abs 2, Bezirksverwaltungsbehörde, nur die Zahl der Tage: am 56. Tag vor Beginn reicht sie, am 55. nicht. -/
theorem bezirk_tageszahl_grenze :
    anmeldungRechtzeitig .bezirksverwaltungsbehoerde 56 = true ∧
      anmeldungRechtzeitig .bezirksverwaltungsbehoerde 55 = false := by
  decide

/-- Gemeinsame Rechnung der vom Veranstaltungsbeginn zurückgerechneten Fristen: `tage` Tage vor `beginn`, mit der offenen
Verschiebung eines freien Tages gegenüber einer Behörde (Annahme 2). -/
def rechtzeitigVorBeginn (tage : Nat) (beginn eingelangt : Datum) : Wertung :=
  (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - tage)).rechtzeitig eingelangt.toTag

/-- § 4 Abs 2 mit Kalenderdaten: rechtzeitig angemeldet bei der Stelle `s`, wenn die Veranstaltung am `beginn` anfängt und die
Anmeldung am `eingelangt` einlangt. -/
def anmeldungRechtzeitigAm (s : Stelle) (beginn eingelangt : Datum) : Wertung :=
  rechtzeitigVorBeginn (anmeldefristTage s) beginn eingelangt

/-- § 12 Abs 1 Z 1 mit Kalenderdaten: die fehlenden Angaben rechtzeitig vollständig nachgereicht. -/
def nachreichungRechtzeitigAm (s : Stelle) (beginn eingelangt : Datum) : Wertung :=
  rechtzeitigVorBeginn (nachreichungsfristTage s) beginn eingelangt

/-- § 4 Abs 2: `nein` genau dann, wenn die Anmeldung nach dem rechnerischen letzten Tag einlangt; der freie Tag macht aus
keiner rechnerisch rechtzeitigen Anmeldung ein Nein. -/
theorem anmeldung_am_nein_iff (s : Stelle) (beginn eingelangt : Datum) :
    anmeldungRechtzeitigAm s beginn eingelangt = .nein ↔ beginn.toTag - anmeldefristTage s < eingelangt.toTag := by
  unfold anmeldungRechtzeitigAm rechtzeitigVorBeginn
  have hs := Grundlagen.Fristende.rueckwaertsBehoerde_spaet (argKalender .offen) (beginn.toTag - anmeldefristTage s)
  refine ⟨fun h => ?_, fun h => Grundlagen.Fristende.rechtzeitig_nein_wenn_spaet_lt _ _ ?_ (by rwa [hs])⟩
  · have := Grundlagen.Fristende.spaet_lt_of_rechtzeitig_nein _ _ h
    rwa [hs] at this
  · rw [hs]
    show (Ende.aus _ _).frueh ≤ _
    rw [Grundlagen.Fristende.aus_frueh]
    exact Grundlagen.Fristende.vorangehenderTagAvg_le _ _

/-- § 4 Abs 2: Ein `ja` gibt es höchstens bis zum rechnerischen letzten Tag. -/
theorem anmeldung_am_ja (s : Stelle) (beginn eingelangt : Datum) (h : anmeldungRechtzeitigAm s beginn eingelangt = .ja) :
    eingelangt.toTag ≤ beginn.toTag - anmeldefristTage s := by
  apply Nat.le_of_not_lt
  intro hc
  rw [(anmeldung_am_nein_iff s beginn eingelangt).2 hc] at h
  cases h

/-- **Freier Tag am Ende der Rückrechnung:** Die Veranstaltung beginnt am Samstag, 12. 6. 2027; 28 Tage davor ist Samstag, der
15. 5. 2027. Anmeldung bei der Gemeinde am Freitag, 14. 5.: `ja`; am 15. 5.: `offen`; am 16. 5.: `nein`. Ebenso die
Nachreichung zwei Wochen vor Samstag, 29. 5. 2027 (14. 5. `ja`, 15. 5. `offen`, 16. 5. `nein`). -/
theorem anmeldung_am_samstag :
    anmeldungRechtzeitigAm .gemeinde ⟨2027, 6, 12⟩ ⟨2027, 5, 14⟩ = .ja ∧
      anmeldungRechtzeitigAm .gemeinde ⟨2027, 6, 12⟩ ⟨2027, 5, 15⟩ = .offen ∧
      anmeldungRechtzeitigAm .gemeinde ⟨2027, 6, 12⟩ ⟨2027, 5, 16⟩ = .nein ∧
      nachreichungRechtzeitigAm .gemeinde ⟨2027, 5, 29⟩ ⟨2027, 5, 14⟩ = .ja ∧
      nachreichungRechtzeitigAm .gemeinde ⟨2027, 5, 29⟩ ⟨2027, 5, 15⟩ = .offen ∧
      nachreichungRechtzeitigAm .gemeinde ⟨2027, 5, 29⟩ ⟨2027, 5, 16⟩ = .nein := by
  decide +kernel

example : (⟨2027, 5, 16⟩ : Datum).toTag > (⟨2027, 6, 12⟩ : Datum).toTag - anmeldefristTage .gemeinde :=
  (anmeldung_am_nein_iff _ _ _).1 anmeldung_am_samstag.2.2.1

example : (⟨2027, 5, 14⟩ : Datum).toTag ≤ (⟨2027, 6, 12⟩ : Datum).toTag - anmeldefristTage .gemeinde :=
  anmeldung_am_ja _ _ _ anmeldung_am_samstag.1

/-- § 12 Abs 1 Z 1: Die Nachreichungsfrist liegt für jede Stelle näher am Veranstaltungsbeginn als die
Anmeldefrist (kleinere Zahl Tage vor Beginn). -/
theorem nachreichung_spaeter_als_anmeldung (s : Stelle) :
    nachreichungsfristTage s < anmeldefristTage s := by
  cases s <;> decide

/-- § 12 Abs 1 Z 1: die Werte der Nachreichungsfrist je Stelle, zwei Wochen und vier Wochen (Definitionsentfaltung,
ausgewiesen). -/
theorem nachreichungsfrist_werte :
    nachreichungsfristTage .gemeinde = 14 ∧ nachreichungsfristTage .bezirksverwaltungsbehoerde = 28 ∧
      nachreichungsfristTage .landesregierung = 28 := by
  decide

/-- Anwendung auf die Gemeinde: Nachreichung bis 14 Tage, Anmeldung bis 28 Tage vor Beginn. -/
example : 14 < 28 := nachreichung_spaeter_als_anmeldung .gemeinde

/-- § 4 Abs 1 Z 2 lit b: Ab 3 001 gleichzeitigen Besuchern ist die Gemeinde nicht mehr zuständig. -/
theorem ueber_3000_nicht_gemeinde (v : Veranstaltung) (h : 3000 < v.besucherGleichzeitig) :
    zustaendigkeit v ≠ .gemeinde := by
  unfold zustaendigkeit
  by_cases hl : landesregierungZustaendig v
  · simp [hl]
  · simp [hl, bezirkZustaendig, h]

/-- Beispiel ohne Besonderheiten: Gemeinde. -/
def beispielBasis : Veranstaltung :=
  ⟨false, false, 0, false, false, false, false⟩

/-- Anwendung von `ueber_3000_nicht_gemeinde`: ein Fest mit 4 000 gleichzeitigen Besuchern. -/
example : zustaendigkeit { beispielBasis with besucherGleichzeitig := 4000 } ≠ .gemeinde :=
  ueber_3000_nicht_gemeinde _ (by decide)

/-- § 4 Abs 1 Z 3 lit a bis c: jede dieser Bedingungen führt für jede Veranstaltung zur Landesregierung
(Lesart: die Landesregierung geht vor). -/
theorem landesregierung_bedingungen (v : Veranstaltung) :
    (v.mehrereBezirke = true ∨ v.motorsportAusserhalbStvo = true ∨
      v.freizeitparkOderGefaehrlicheTiere = true) → zustaendigkeit v = .landesregierung := by
  intro h
  unfold zustaendigkeit
  have hl : landesregierungZustaendig v := by
    unfold landesregierungZustaendig
    rcases h with h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
  simp [hl]

/-- § 4 Abs 1 Z 3 lit d: Ein Musikfestival mit mehr als 50 000 gleichzeitigen Besuchern führt für jede
Veranstaltung zur Landesregierung. -/
theorem musikfestival_landesregierung (v : Veranstaltung) (h1 : v.musikfestival = true)
    (h2 : 50000 < v.besucherGleichzeitig) : zustaendigkeit v = .landesregierung := by
  unfold zustaendigkeit
  have hl : landesregierungZustaendig v := by
    unfold landesregierungZustaendig
    exact Or.inr (Or.inr (Or.inr ⟨h1, h2⟩))
  simp [hl]

/-- Die Voraussetzungen sind erfüllbar: ein Beispiel je Bedingung. -/
example :
    zustaendigkeit { beispielBasis with mehrereBezirke := true } = .landesregierung ∧
      zustaendigkeit { beispielBasis with motorsportAusserhalbStvo := true } = .landesregierung ∧
      zustaendigkeit { beispielBasis with freizeitparkOderGefaehrlicheTiere := true } = .landesregierung := by
  decide

/-- § 4 Abs 1 Z 2 lit b: die Grenze bei 3 000 (noch Gemeinde) und 3 001 (Bezirk). -/
theorem besucher_grenze :
    zustaendigkeit { beispielBasis with besucherGleichzeitig := 3000 } = .gemeinde ∧
      zustaendigkeit { beispielBasis with besucherGleichzeitig := 3001 } =
        .bezirksverwaltungsbehoerde := by
  decide

/-- § 4 Abs 1 Z 3 lit d: Musikfestival mit 50 000 Besuchern (noch Bezirk) und 50 001 (Landesregierung). -/
theorem musikfestival_grenze :
    zustaendigkeit { beispielBasis with musikfestival := true, besucherGleichzeitig := 50000 } =
        .bezirksverwaltungsbehoerde ∧
      zustaendigkeit { beispielBasis with musikfestival := true, besucherGleichzeitig := 50001 } =
        .landesregierung := by
  decide

example : zustaendigkeit beispielBasis = .gemeinde := by decide

example : zustaendigkeit { beispielBasis with mehrereGemeinden := true } =
    .bezirksverwaltungsbehoerde := by
  decide

example : zustaendigkeit { beispielBasis with mehrereBezirke := true, besucherGleichzeitig := 10 } =
    .landesregierung := by
  decide

/-- § 4 Abs 1 Z 2 lit c: eine Schaumparty in einer Gemeinde gehört zur Bezirksverwaltungsbehörde; ein Musikfestival unter der
Schwelle der Z 3 lit d bleibt bei der Gemeinde. -/
example : zustaendigkeit { beispielBasis with tanzMitSchaumStoffen := true } = .bezirksverwaltungsbehoerde ∧
    zustaendigkeit { beispielBasis with musikfestival := true } = .gemeinde ∧
    zustaendigkeit { beispielBasis with besucherGleichzeitig := 50001 } = .bezirksverwaltungsbehoerde := by
  decide

/-- § 14: Geldstrafe bis zu 7 000 Euro. -/
def hoechstStrafeEuro : Nat := 7000

/-- § 14: Ersatzfreiheitsstrafe bis zu sechs Wochen. -/
def ersatzfreiheitsstrafeWochen : Nat := 6

example : hoechstStrafeEuro = 7000 ∧ ersatzfreiheitsstrafeWochen = 6 := by decide

end AustrianLawLean.NOeVAG.Anzeige
