import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Schischulgesetz: Bewilligung und persönliche und sachliche Anforderungen (§§ 1, 3, 4)

Fassung: RIS, Landesrecht Kärnten, Gesamtfassung am 24. Dezember 2026 (Abruf), Gesetzesnummer 10000216 (K-SSchG),
Stammfassung LGBl Nr 53/1997 (WV), zuletzt geändert durch LGBl Nr 51/2024 (Art XXI: § 21 „Umsetzung von Unionsrecht“).
Dokumentnummern: § 1 `LKT40016786`, § 3 `LKT40016788`, § 3a `LKT40016789`, § 4 `LKT40016790` (jeweils gültig ab 9. August 2022,
LGBl Nr 69/2022), § 21 `LKT40019673`; für Gleichstellung, Anerkennung und Übergangsrecht § 1a `LKT40009553`, § 9 `LKT40016794` und Anlage 1 `LKT12004195` (ab 11. 6. 2010).

## Geltungsbeginn

Modelliert ist die Fassung von §§ 3 und 4 ab 9. August 2022 (LGBl Nr 69/2022, Art IV: in Kraft am Tag nach der Kundmachung vom 8. 8. 2022; gelesen in der Kundmachung, nicht in der Gesamtfassung). Die Novelle LGBl Nr 51/2024 fügt nur § 21 an (Art XXI); ihr Inkrafttretenssatz steht
im PDF der Kundmachung nicht, das RIS-Feld „Inkrafttretensdatum“ des § 21 nennt 5. 7. 2024 (ein RIS-Feld, kein Gesetzestext).
Frühere Fassungen (§ 3 bis 8. 8. 2022 `LKT40009554`, § 4 bis 8. 8. 2022 `LKT12004183`) sind nicht modelliert; `erteilungGeltend` gibt
für einen Stichtag davor `offen` aus. Der Stichtag ist der Tag der Entscheidung (Erteilung), nicht der Antragstag.

* **§ 1 Abs 1 und 2 K-SSchG:** Der selbständige erwerbsmäßige Unterricht im Schilaufen (Betrieb einer Schischule) bedarf der Bewilligung der Landesregierung. „Die Bewilligung ist zu erteilen, wenn ein Bewerber die persönlichen Voraussetzungen (§ 3) und die sachlichen Anforderungen (§ 4) erfüllt.“
* **§ 3 Abs 1 Z 1 bis 9 K-SSchG:** Die persönlichen Voraussetzungen sind: die österreichische Staatsbürgerschaft oder die eines Mitgliedstaates der Europäischen Union; die Volljährigkeit und Entscheidungsfähigkeit; die Verläßlichkeit; ein Alter von mindestens 24 Jahren; die körperliche und gesundheitliche Eignung; die Diplomschilehrerprüfung; die Schiführerprüfung; die Verwendung als Diplomschilehrer an einer inländischen Schischule durch mindestens zwei Saisonen nach der Diplomschilehrerprüfung; der Nachweis von unternehmerischem Wissen und Können nach Maßgabe einer Verordnung (Z 8a); die zur Erteilung des Unterrichts unumgänglich notwendigen Kenntnisse der deutschen Sprache.
* **§ 3 Abs 2 K-SSchG:** „Die zur Führung einer Schischule erforderliche Verläßlichkeit ist dann gegeben, wenn die Persönlichkeit des Antragstellers erwarten läßt, daß er bei der Ausübung seiner Tätigkeit mit dem erforderlichen Verantwortungsbewußtsein und der entsprechenden Sorgfalt tätig sein wird und die ihm durch dieses Gesetz auferlegten Pflichten erfüllen wird.“
* **§ 3 Abs 3 K-SSchG:** „Die erforderliche Verlässlichkeit ist jedenfalls dann nicht gegeben, wenn der Antragsteller a) wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung oder b) wegen einer aus Gewinnsucht begangenen oder gegen die öffentliche Sittlichkeit verstoßenden sonstigen strafbaren Handlung von einem ordentlichen Gericht rechtskräftig verurteilt wurde und die Verurteilung in Strafregisterbescheinigungen aufzunehmen ist.“
* **§ 4 Abs 1 lit a bis d K-SSchG:** Nachzuweisen sind das Verfügungsrecht über für ein Schischulbüro geeignete Räumlichkeiten mit sanitären Anlagen, das Verfügungsrecht über einen geeigneten Schischulsammelplatz, das Verfügungsrecht über ein geeignetes Anfängerübungsgelände (ein Mitbenützungsrecht genügt) und eine ausreichende Haftpflichtversicherung. Nach § 4 Abs 4 kann die Anforderung lit a bis c zur Antragstellung auch durch eine bindende Zusage nachgewiesen werden, und „Die im Abs. 1 lit. a bis c genannten Grundflächen müssen in einem Schigebiet liegen.“

* **Anlage 1, Art II Abs 3 der Novelle LGBl Nr 34/2010** (im RIS als Übergangsrecht in der Gesamtfassung): Wer die Diplomschilehrerausbildung (§ 3 Abs 1 Z 6) vor dem 31. 12. 1996 abgeschlossen hat, muss zusätzlich eine dem Landes-Snowboardlehrer entsprechende Ausbildung nachweisen, wenn der Antrag nach dem Inkrafttreten dieser Novelle gestellt wird. Das gilt ohne Endtermin auch für heutige Anträge. Inhaltlich wiedergegeben nach der Gesamtfassung vom 24. Dezember 2026 (`LKT12004195`).

## Rechtsprechung

Abfrage im RIS am 24. Dezember 2026: Die Normsuche zu §§ 3 und 4 des Kärntner Schischulgesetzes 1997 liefert bei Vwgh, Vfgh und Lvwg nichts. Zu § 1 liefert sie zwei Rechtssätze zu VwGH 2004/09/0135 (`JWR_2004090135_20060424X01`, ECLI `AT:VWGH:2006:2004090135.X01`, und `…X02`, gelesen). Sie betreffen Skilehrer als arbeitnehmerähnliche Personen nach dem Ausländerbeschäftigungsgesetz, nicht die Voraussetzungen der Bewilligung. Dieses Modul zieht daher keine Rechtsprechung heran.

## Befunde

* **Eine fehlende Anforderung entscheidet, auch wenn eine Wertung offen ist (`ktn_schischul_mangel_schlaegt_offen`):** Die Bewilligung ist nur zu erteilen, wenn alle Anforderungen des § 3 Abs 1 und des § 4 erfüllt sind. Fehlt eine Tatsache oder liegt eine Verurteilung nach § 3 Abs 3 mit Aufnahme ins Strafregister vor, ist das Ergebnis `nein`; sonst entscheidet für die Verläßlichkeit die Wertung nach Abs 2.
* **Das Alter von 24 Jahren ist eine Grenze auf den Tag (`ktn_schischul_alter_grenze`):** Am Tag vor dem 24. Geburtstag ist die Person 23, am 24. Geburtstag ist die Grenze erreicht. Gerechnet werden vollendete Lebensjahre (Lesart, siehe `Grundlagen/Lebensalter.lean`).
* **Alte Ausbildung verlangt einen Zusatznachweis (`alte_ausbildung_snowboard`):** Bei einem Abschluss der Diplomschilehrerausbildung vor dem 31. 12. 1996 ist die Bewilligung ohne Nachweis der Snowboardausbildung nicht zu erteilen; bei einem Abschluss an diesem Tag oder später verlangt die Übergangsbestimmung ihn nicht. Annahme: Der Antrag wurde nach dem Inkrafttreten der Novelle LGBl Nr 34/2010 gestellt.

## Nicht modelliert

* § 5 Abs 1: Die Nachweise zu Verläßlichkeit und Eignung und der Firmenbuchauszug dürfen bei Antragstellung nicht älter als
  drei Monate sein.
* `erteilung` setzt die Bewilligungspflicht voraus (§§ 1, 2: `KtnSSchG.Befugnis`); § 2a (Dienstleistungsfreiheit), § 3a (juristische Personen und Gesellschaften: `KtnSSchG.Gesellschaft`; die Untersagungsfrist des Abs 4 wie `KtnSSchG.Betrieb.untersagung`), die weiteren Standorte nach § 1 Abs 3 bis 3b.
* Die Verordnung zu § 3 Abs 1 Z 6 bis 8a und zu § 4 Abs 4 (Prüfungen und Anforderungen im Einzelnen): die Nachweise sind Eingaben.
* Die übrigen Übergangsbestimmungen der Anlage 1 (Novellen LGBl Nr 3/1990, 29/1992, 4/2007 und 34/2010 außer Art II Abs 3): Sie betreffen bestehende Bewilligungen, Verwaltungsstrafen und die Anerkennung früherer Prüfungen (LGBl Nr 29/1992). Ob eine frühere Prüfung als Diplomschilehrer- oder Schiführerprüfung gilt, ist Teil der Eingaben `diplomschilehrer` und `schifuehrer`.
* **Lücke (nur LGBl 51/2024):** Der Inkrafttretenssatz dieser Novelle steht im PDF der Kundmachung nicht (Reader); das RIS-Feld nennt 5. 7. 2024. Das Modell beruht auf LGBl 69/2022, Art IV, nicht auf 51/2024.
* Der Nachweis der Verläßlichkeit durch Strafregister (Tilgung, Auskunftsbeschränkung) und die Wertung der Persönlichkeit (Abs 2) sind Eingaben.
* § 1a Abs 1 (Gleichstellung von Personen aus anderen Staaten) wird nicht geprüft, sie ist Teil der Eingabe `staatsbuergerschaftEU`.
* § 9 Abs 4 und 5 (Gleichwertigkeit und Anerkennung von Ausbildungen) werden nicht geprüft; anerkannte Qualifikationen gehören zu den Eingaben `diplomschilehrer` und `schifuehrer`. Die Vereinbarkeit mit dem Unionsrecht ist nicht geprüft.
* § 4 Abs 4 Satz 1 nennt die bindende Zusage ‚zur Antragstellung‘; dass sie auch für die Erteilung genügt, ist eine Lesart.
* § 4 Abs 4 (Satz 4: Flächen außerhalb Kärntens zählen, wenn sie zum Schigebiet des Standortes gehören würden): ob die Flächen in einem Schigebiet (§ 1 Abs 4) liegen, ist die Eingabe `imSchigebiet`; die Verordnung zu den sachlichen Anforderungen ist nicht modelliert.
* § 3 Abs 1 Z 1 bis 9 ohne Prüfung der Zeiträume (Saisonen, Ausbildung) und die Verordnung zu Z 8a: die Nachweise sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4 und Anlage 1 Kärntner Schischulgesetz (Schischulbewilligung) | `ktn_schischul_alter_grenze`, `alte_ausbildung_snowboard`, `ktn_schischul_geltung_grenze`

namespace AustrianLawLean.KtnSSchG.Schischulbewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eingaben für § 3 und § 4. Tatsachen sind Pflichtfelder ohne Voreinstellung; die Persönlichkeit ist eine Wertung (Abs 2). -/
structure Bewerber where
  /-- § 3 Abs 1 Z 1: Staatsbürgerschaft Österreichs oder eines Mitgliedstaates der EU oder nach § 1a Abs 1 gleichgestellt (die Gleichstellung selbst wird nicht geprüft). -/
  staatsbuergerschaftEU : Bool
  /-- § 3 Abs 1 Z 2: Volljährigkeit (Tatsache). -/
  volljaehrig : Bool
  /-- § 3 Abs 1 Z 2: Entscheidungsfähigkeit (Wertung). -/
  entscheidungsfaehig : Wertung
  /-- § 3 Abs 1 Z 4: Geburtsdatum (Eingabe in Tagen, nicht in Jahren). -/
  geburt : Datum
  /-- Stichtag der Entscheidung (Erteilung). -/
  stichtag : Datum
  /-- § 3 Abs 3 lit a: rechtskräftig verurteilt wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung. -/
  verurteiltVorsatz : Bool
  /-- § 3 Abs 3 lit b: Gewinnsucht oder Sittlichkeit, rechtskräftig verurteilt. -/
  verurteiltGewinnsucht : Bool
  /-- § 3 Abs 3: die Verurteilung ist in die Strafregisterbescheinigung aufzunehmen. -/
  strafregisterAufnahme : Bool
  /-- § 3 Abs 2: Persönlichkeit läßt verantwortungsbewußtes Tätigsein erwarten (Wertung des Aufrufers). -/
  persoenlichkeit : Wertung
  /-- § 3 Abs 1 Z 5: körperliche und gesundheitliche Eignung (Zeugnis, Abs 4). -/
  gesund : Bool
  /-- § 3 Abs 1 Z 6: Diplomschilehrerprüfung, auch anerkannt (§ 9 Abs 4, 5). -/
  diplomschilehrer : Bool
  /-- Anlage 1, Art II Abs 3 der Novelle LGBl Nr 34/2010: Tag, an dem die Diplomschilehrerausbildung abgeschlossen wurde. -/
  ausbildungAbschluss : Datum
  /-- Ebenda: eine dem Landes-Snowboardlehrer entsprechende Ausbildung ist nachgewiesen. -/
  snowboardAusbildung : Bool
  /-- § 3 Abs 1 Z 7: Schiführerprüfung, auch anerkannt (§ 9 Abs 4, 5). -/
  schifuehrer : Bool
  /-- § 3 Abs 1 Z 8: Verwendung als Diplomschilehrer an einer inländischen Schischule durch mindestens zwei Saisonen nach der Prüfung. -/
  zweiSaisonen : Bool
  /-- § 3 Abs 1 Z 8a: unternehmerisches Wissen und Können nach Verordnung. -/
  unternehmerWissen : Bool
  /-- § 3 Abs 1 Z 9: Kenntnisse der deutschen Sprache. -/
  deutsch : Bool
  /-- § 4 Abs 1 lit a: Räumlichkeiten für das Schischulbüro samt sanitären Anlagen (oder bindende Zusage, Abs 4 Satz 1; dass sie auch für die Erteilung genügt, ist eine Lesart). -/
  raeume : Bool
  /-- § 4 Abs 1 lit b: Schischulsammelplatz. -/
  sammelplatz : Bool
  /-- § 4 Abs 1 lit c: Anfängerübungsgelände (Mitbenützungsrecht genügt). -/
  anfaengerGelaende : Bool
  /-- § 4 Abs 1 lit d: ausreichende Haftpflichtversicherung. -/
  haftpflicht : Bool
  /-- § 4 Abs 4 Sätze 3 und 4: die Grundflächen liegen in einem Schigebiet (außerhalb Kärntens: sie gehörten zu dem des Standortes). -/
  imSchigebiet : Bool

/-- § 3 Abs 1 Z 4: vollendete Lebensjahre mindestens 24 (Lesart: vollendete Jahre am Stichtag). -/
def alterGenug (b : Bewerber) : Bool :=
  decide (24 ≤ AustrianLawLean.Grundlagen.Datum.lebensalter b.geburt b.stichtag)

/-- § 3 Abs 2 und 3: feststehende Verurteilung (lit a oder b, mit Aufnahme ins Strafregister) ergibt `nein`;
    sonst entscheidet die Persönlichkeit (Wertung). -/
def verlaesslich (verurteilt : Bool) (persoenlichkeit : Wertung) : Wertung :=
  if verurteilt then nein else persoenlichkeit

/-- Anlage 1, Art II Abs 3 der Novelle LGBl Nr 34/2010: Bei einem Abschluss der Ausbildung vor dem 31. 12. 1996 ist
    zusätzlich die Snowboardausbildung nachzuweisen (Annahme: Antrag nach dem Inkrafttreten dieser Novelle). -/
def snowboardNachweisErfuellt (abschluss : Datum) (nachgewiesen : Bool) : Bool :=
  !Datum.lt abschluss ⟨1996, 12, 31⟩ || nachgewiesen

/-- § 3 Abs 1 Z 1, 2, 4 bis 9 und Abs 2, 3, dazu Anlage 1, Art II Abs 3 der Novelle LGBl Nr 34/2010. -/
def persoenlich (b : Bewerber) : Wertung :=
  und (ofBool b.staatsbuergerschaftEU)
    (und (und (ofBool b.volljaehrig) b.entscheidungsfaehig)
      (und (verlaesslich ((b.verurteiltVorsatz || b.verurteiltGewinnsucht) && b.strafregisterAufnahme) b.persoenlichkeit)
        (und (ofBool (alterGenug b))
          (und (ofBool b.gesund)
            (und (ofBool (b.diplomschilehrer && snowboardNachweisErfuellt b.ausbildungAbschluss b.snowboardAusbildung))
              (und (ofBool b.schifuehrer)
                (und (ofBool b.zweiSaisonen)
                  (und (ofBool b.unternehmerWissen) (ofBool b.deutsch)))))))))

/-- § 4 Abs 1 lit a bis d und Abs 4 (Lage im Schigebiet). -/
def sachlich (b : Bewerber) : Wertung :=
  und (ofBool b.raeume) (und (ofBool b.sammelplatz) (und (ofBool b.anfaengerGelaende)
    (und (ofBool b.haftpflicht) (ofBool b.imSchigebiet))))

/-- § 1 Abs 2: die Bewilligung ist zu erteilen, wenn die persönlichen und die sachlichen Anforderungen erfüllt sind. -/
def erteilung (b : Bewerber) : Wertung :=
  und (persoenlich b) (sachlich b)

/-- Geltungsbeginn der Fassung von §§ 3 und 4 (LGBl Nr 69/2022, Art IV): 9. August 2022. -/
def fassungSeit : Datum := ⟨2022, 8, 9⟩

/-- Erteilung zum Stichtag: vor dem Geltungsbeginn der heutigen Fassung ist das Ergebnis `offen`, nicht die heutige Regel. -/
def erteilungGeltend (b : Bewerber) : Wertung :=
  if Datum.lt b.stichtag fassungSeit then offen else erteilung b

/-- Beispiel: ein Bewerber, der alle Anforderungen erfüllt, geboren am 24. Dezember 2000. -/
def beispielBewerber : Bewerber :=
  { staatsbuergerschaftEU := true, volljaehrig := true, entscheidungsfaehig := ja,
    geburt := ⟨2000, 12, 24⟩, stichtag := ⟨2025, 6, 1⟩,
    verurteiltVorsatz := false, verurteiltGewinnsucht := false, strafregisterAufnahme := false,
    persoenlichkeit := ja, gesund := true, diplomschilehrer := true,
    ausbildungAbschluss := ⟨2020, 4, 15⟩, snowboardAusbildung := false, schifuehrer := true,
    zweiSaisonen := true, unternehmerWissen := true, deutsch := true,
    raeume := true, sammelplatz := true, anfaengerGelaende := true, haftpflicht := true, imSchigebiet := true }

/-- Beispiel: die Persönlichkeit ist offen, sonst alles erfüllt. -/
def beispielOffen : Bewerber := { beispielBewerber with persoenlichkeit := offen }

/-- Beispiel: eine rechtskräftige Verurteilung wegen Vorsatz, ins Strafregister aufzunehmen. -/
def beispielVerurteilt : Bewerber :=
  { beispielBewerber with verurteiltVorsatz := true, strafregisterAufnahme := true }

/-- Grenze des Alters (§ 3 Abs 1 Z 4): am Tag vor dem 24. Geburtstag `nein`, am 24. Geburtstag `ja`. -/
theorem ktn_schischul_alter_grenze :
    erteilung { beispielBewerber with geburt := ⟨2000, 12, 24⟩, stichtag := ⟨2024, 12, 23⟩ } = nein ∧
    erteilung { beispielBewerber with geburt := ⟨2000, 12, 24⟩, stichtag := ⟨2024, 12, 24⟩ } = ja := by
  decide

/-- Eine fehlende Tatsache ergibt `nein`, auch wenn die Persönlichkeit offen ist. -/
theorem ktn_schischul_mangel_schlaegt_offen : erteilung { beispielOffen with haftpflicht := false } = nein := by
  decide

/-- Gewinnsucht, Verurteilung ohne Aufnahme ins Strafregister und der Ausgang `nein` zum Stichtag. -/
example :
    erteilung { beispielBewerber with verurteiltGewinnsucht := true, strafregisterAufnahme := true } = nein ∧
    erteilung { beispielBewerber with verurteiltVorsatz := true } = ja ∧
    erteilungGeltend { beispielBewerber with haftpflicht := false } = nein := by
  decide

/-- Jede Voraussetzung einzeln verneint ergibt `nein`, eine offene Entscheidungsfähigkeit lässt die Erteilung offen. -/
example :
    erteilung { beispielBewerber with staatsbuergerschaftEU := false } = nein ∧
    erteilung { beispielBewerber with volljaehrig := false } = nein ∧
    erteilung { beispielBewerber with entscheidungsfaehig := nein } = nein ∧
    erteilung { beispielBewerber with entscheidungsfaehig := offen } = offen ∧
    erteilung { beispielBewerber with gesund := false } = nein ∧
    erteilung { beispielBewerber with diplomschilehrer := false } = nein ∧
    erteilung { beispielBewerber with schifuehrer := false } = nein ∧
    erteilung { beispielBewerber with zweiSaisonen := false } = nein ∧
    erteilung { beispielBewerber with unternehmerWissen := false } = nein ∧
    erteilung { beispielBewerber with deutsch := false } = nein ∧
    erteilung { beispielBewerber with raeume := false } = nein ∧
    erteilung { beispielBewerber with sammelplatz := false } = nein ∧
    erteilung { beispielBewerber with anfaengerGelaende := false } = nein := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Ein feststehender Mangel schlägt eine offene Wertung: eine rechtskräftige Verurteilung macht die Verläßlichkeit `nein`, auch wenn die Persönlichkeit offen ist. -/
theorem verlaesslich_feststehend (w : Wertung) : verlaesslich true w = nein := by
  rfl

/-- Anlage 1, Art II Abs 3 der Novelle LGBl Nr 34/2010, Grenztag: Abschluss am 30. 12. 1996 ohne Snowboardausbildung `nein`,
    mit ihr `ja`; Abschluss am 31. 12. 1996 `ja` auch ohne sie. -/
theorem alte_ausbildung_snowboard :
    erteilung { beispielBewerber with geburt := ⟨1970, 5, 1⟩, ausbildungAbschluss := ⟨1996, 12, 30⟩ } = nein ∧
    erteilung { beispielBewerber with geburt := ⟨1970, 5, 1⟩, ausbildungAbschluss := ⟨1996, 12, 30⟩,
                                      snowboardAusbildung := true } = ja ∧
    erteilung { beispielBewerber with geburt := ⟨1970, 5, 1⟩, ausbildungAbschluss := ⟨1996, 12, 31⟩ } = ja := by
  decide

/-- § 4 Abs 4: außerhalb eines Schigebiets ist die Bewilligung nicht zu erteilen. -/
example : erteilung { beispielBewerber with imSchigebiet := false } = nein := by decide

/-- Beispiel für ein Ergebnis `ja`. -/
example : erteilung beispielBewerber = ja := by decide

/-- Eine Verurteilung mit Strafregisteraufnahme verhindert die Erteilung, auch bei offener Persönlichkeit. -/
example : erteilung beispielVerurteilt = nein := by decide

/-- Eine offene Persönlichkeit lässt die Erteilung offen. -/
example : erteilung beispielOffen = offen := by decide

/-- Geltungsbeginn (LGBl Nr 69/2022): am 8. August 2022 `offen`, am 9. August 2022 die heutige Regel. -/
theorem ktn_schischul_geltung_grenze :
    erteilungGeltend { beispielBewerber with geburt := ⟨1990, 1, 1⟩, stichtag := ⟨2022, 8, 8⟩ } = offen ∧
    erteilungGeltend { beispielBewerber with geburt := ⟨1990, 1, 1⟩, stichtag := ⟨2022, 8, 9⟩ } = ja := by
  decide

end AustrianLawLean.KtnSSchG.Schischulbewilligung
