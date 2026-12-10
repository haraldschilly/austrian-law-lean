import AustrianLawLean.LMSVG.Verbote
import AustrianLawLean.LMSVG.Strafrahmen
import AustrianLawLean.LMSVG.Verfolgung
import AustrianLawLean.LMSVG.Probenahme
import AustrianLawLean.LMSVG.Massnahmen

/-!
# Fall: Kontrolle bei einem Feinkostbetrieb, von der Probenahme bis zur Strafe

**Fiktiver Fall.** Alle Personen, Betriebe und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Die Fristen sind nach den Regeln der Module gerechnet (siehe die Dateiköpfe von `LMSVG.Massnahmen` und `LMSVG.Verfolgung`; die
Fristzählungen sind Lesarten).

## Sachverhalt

Die Feinkost Mustermann GmbH (fiktiv) stellt einen Brotaufstrich her und verkauft ihn in ihrem Hauptbetrieb. Der Geschäftsführer hat einen Prokuristen zum „Qualitätsverantwortlichen“ ernannt, der Prokurist hat der Ernennung aber nie zugestimmt
und hat keine Anordnungsbefugnis. Am Montag, 7. Dezember 2026, kontrolliert ein Aufsichtsorgan den Betrieb:

1. Auf dem Etikett steht „ohne Konservierungsstoffe“; kein vergleichbarer Aufstrich enthält welche. Der Aufstrich wird am selben Tag in Verkehr gebracht.
2. Das Aufsichtsorgan nimmt beim Hersteller eine teilbare Probe. Es lässt keine Gegenprobe zurück.
3. Die Untersuchung ergibt: Der Aufstrich ist für den Verzehr ungeeignet (verdorben). Das Aufsichtsorgan ordnet bei Gefahr im Verzug an Ort und Stelle das Verbot des Inverkehrbringens an.
4. Der Unternehmer verkauft trotzdem weiter. Am Montag, 21. Dezember 2026, beschlagnahmt das Aufsichtsorgan die Ware vorläufig.
5. Die Behörde entscheidet über die Strafe am 1. Mai 2027; es ist der erste Verstoß (gerechnet wird auch der Wiederholungsfall zum Vergleich).

Fragen zum Fall:

1. Ist das Etikett verboten, und warum ist der Aufstrich selbst verboten?
2. War die Probe richtig gezogen, und was folgt aus der fehlenden Gegenprobe?
3. Konnte das Aufsichtsorgan vor dem Bescheid zur Abstellung auffordern?
4. Bis wann muss der Bescheid zur Anordnung an Ort und Stelle ergehen, bis wann der Beschlagnahmebescheid?
5. Wer ist verantwortlich?
6. Welcher Strafrahmen gilt, und ist die Fahrlässigkeit zu vermuten?
7. Bis wann muss die erste Verfolgungshandlung gesetzt werden?
8. Hat die GmbH Anspruch auf Entschädigung für die Probe im Einstandswert von 120 Euro?

## Was der Fall zeigt

* **Etikett (Frage 1):** „Ohne Konservierungsstoffe“ ist nach § 5 Abs 2 Z 3 zur Irreführung geeignet, auch wenn es stimmt (VwGH Ra 2019/10/0144); der verdorbene Aufstrich ist außerdem ein Verbot nach Abs 1 Z 1 (ungeeignet). Das Modell liefert beide Gründe
  (`etikett_und_verdorben`).
* **Probe (Frage 2):** Beim Hersteller wird die teilbare Probe in zwei Teile geteilt (eine amtliche Probe, eine Gegenprobe, § 36 Abs 4); wurde keine zurückgelassen, ist das Recht auf Gegengutachten verletzt (`probe_ohne_gegenprobe`).
* **Aufforderung (Frage 3):** Vor dem Bescheid über das Verbot des Inverkehrbringens (§ 39 Abs 1 Z 1) darf nicht zur Abstellung aufgefordert werden (`keine_aufforderung_vor_verbot`).
* **Fristen (Frage 4):** Die Anordnung an Ort und Stelle gilt als aufgehoben, wenn nicht binnen zwei Wochen ein Bescheid ergeht; nach der Zählung des Modells (Lesart, Annahme 1 in `LMSVG.Massnahmen`) ist das der Montag, 21. Dezember 2026; der Beschlagnahmebescheid muss
  binnen vier Wochen ergehen, also bis Montag, 18. Jänner 2027 (`fristen_massnahme_und_beschlagnahme`). Beide Fristen enden an einem Werktag, die offene Frage der Verschiebung nach § 33 Abs 2 AVG spielt hier keine Rolle.
* **Verantwortlichkeit (Frage 5):** Ohne nachweisliche Zustimmung und Anordnungsbefugnis ist der Prokurist kein gültiger Beauftragter; verantwortlich ist das Vertretungsorgan (§ 93 LMSVG, § 9 VStG; `verantwortlich_geschaeftsfuehrer`).
* **Strafrahmen und Verschulden (Frage 6):** Rahmen null bis 35 000 Euro im Erstfall, bis 70 000 Euro im Wiederholungsfall; die Fahrlässigkeit ist im Erstfall zu vermuten, im Wiederholungsfall muss die Behörde sie nach der Lesart „konkreter Fall“ nachweisen, nach der Lesart
  „höchste Androhung“ schon im Erstfall nicht (VStG § 5 Abs 1a; `LMSVG.Verfolgung`, Spannung 2; `rahmen_und_vermutung`).
* **Verfolgung (Frage 7):** Erste Verfolgungshandlung bis Dienstag, 7. Dezember 2027, wenn § 90 Abs 7 wie VStG § 31 Abs 1 beginnt (Lesart; `verfolgung_jahresfrist`).
* **Entschädigung (Frage 8):** Der Einstandswert von 120 Euro übersteigt 150 Euro nicht; keine Entschädigung (`keine_entschaedigung`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. LMSVG §§ 5, 36, 38, 39, 41, 90, 93 (NOR-Nummern in den Dateiköpfen von `LMSVG.Verbote`, `LMSVG.Probenahme`, `LMSVG.Massnahmen`, `LMSVG.Strafrahmen`, `LMSVG.Verfolgung`); VStG §§ 1, 5, 9, 31
(`VStG.Verjaehrung` und Dateikopf von `LMSVG.Verfolgung`).

## Nicht modelliert

* Ob das Lebensmittel tatsächlich verdorben ist, ob Gefahr im Verzug vorliegt, die Zustellung der Bescheide, Rechtsmittel, die Strafbemessung im Einzelnen (VStG § 19), die Kosten der Maßnahmen (§ 39 Abs 1 Schluss), Wettbewerbsrecht (UWG, KSchG),
  Kennzeichnung nach der Lebensmittelinformations-Verordnung (VO (EU) Nr. 1169/2011).
* Rechtsprechung zur Praxis: Ein gefestigter Rechtssatz mit Zahlen, der als Praxisfall taugt, wurde nicht gefunden (die Strafbemessung im Einzelfall ist Wertung; zum LMSVG gibt es im RIS Rechtssätze zu Tatbestand und Verfahren, aber keine mit Strafhöhen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Lebensmittel

open AustrianLawLean.Grundlagen AustrianLawLean.LMSVG

/-- Der verdorbene Aufstrich: ungeeignet für den Verzehr, sonst einwandfrei. -/
def aufstrich : Verbote.Lebensmittel := { Verbote.einwandfrei with ungeeignet := true }

/-- Das Inverkehrbringen am 7. 12. 2026 mit dem Etikett „ohne Konservierungsstoffe“ (wahr, aber alle vergleichbaren Aufstriche sind ohne). -/
def auftritt : Verbote.Auftritt :=
  { Verbote.neutral .inVerkehrBringen with angabe := some ⟨.besonderesMerkmal, false, true, .aufmachung⟩ }

/-- Frage 1: Zwei Verbotsgründe: ungeeignet (Abs 1 Z 1) und irreführend durch die Aufmachung (Abs 2 Z 3 mit Abs 4). -/
theorem etikett_und_verdorben :
    Verbote.beurteilung ⟨2026, 12, 7⟩ aufstrich auftritt = .verboten [.ungeeignet, .irrefuehrung .aufmachung] := by
  decide

/-- Frage 2: Beim Hersteller wird in zwei Teile geteilt; ohne zurückgelassene Gegenprobe ist das Recht auf Gegengutachten verletzt. -/
theorem probe_ohne_gegenprobe :
    Probenahme.teilung ⟨true, true, true, false⟩ = .zweiTeile ∧
    Probenahme.rechtAufGegengutachtenVerletzt (Probenahme.teilung ⟨true, true, true, false⟩) 0 = some true ∧
    Probenahme.rechtAufGegengutachtenVerletzt (Probenahme.teilung ⟨true, true, true, false⟩) 1 = some false := by
  decide

/-- Frage 3: Keine Aufforderung vor dem Verbot des Inverkehrbringens (Z 1), wohl aber vor der Anpassung der Kennzeichnung (Z 11). -/
theorem keine_aufforderung_vor_verbot :
    Massnahmen.aufforderungMoeglich 1 = false ∧ Massnahmen.aufforderungMoeglich 11 = true := by
  decide

/-- Frage 4: Anordnung am 7. 12. 2026 (Gefahr im Verzug): Bescheid am 21. 12. rechtzeitig, am 22. 12. nicht; Beschlagnahme am 21. 12. 2026: Bescheid am 18. 1. 2027 rechtzeitig, am 19. 1. nicht. -/
theorem fristen_massnahme_und_beschlagnahme :
    Massnahmen.bestandGefahrImVerzug ⟨2026, 12, 7⟩ (some ⟨2026, 12, 21⟩) ⟨2027, 2, 1⟩ = .durchBescheidErsetzt ∧
    Massnahmen.bestandGefahrImVerzug ⟨2026, 12, 7⟩ (some ⟨2026, 12, 22⟩) ⟨2027, 2, 1⟩ = .giltAlsAufgehoben ∧
    Massnahmen.beschlagnahmeBestand .verwaltungsuebertretung ⟨2026, 12, 21⟩ (some ⟨2027, 1, 18⟩) ⟨2027, 2, 1⟩ = .besteht ∧
    Massnahmen.beschlagnahmeBestand .verwaltungsuebertretung ⟨2026, 12, 21⟩ (some ⟨2027, 1, 19⟩) ⟨2027, 2, 1⟩ = .erloschen := by
  decide

/-- Frage 5: Der Prokurist hat nicht zugestimmt und keine Anordnungsbefugnis: kein gültiger Beauftragter; verantwortlich ist das Vertretungsorgan. -/
theorem verantwortlich_geschaeftsfuehrer :
    Verfolgung.verantwortliche (some ⟨true, true, false, false⟩) false = [.vertretungsorgan] := by
  decide

/-- Frage 6: Rahmen 0 bis 35 000 Euro im Erstfall (Tat 7. 12. 2026, Entscheidung 1. 5. 2027, Recht gleich), 70 000 Euro im Wiederholungsfall; die Fahrlässigkeit ist im Erstfall ohne weiteres anzunehmen (Ungehorsamsdelikt), im Wiederholungsfall muss
    die Behörde sie nach der Lesart „konkreter Fall“ nachweisen; nach der Lesart „höchste Androhung“ gilt die Vermutung schon im Erstfall nicht (Spannung 2, offen). -/
theorem rahmen_und_vermutung :
    Strafrahmen.anwendbar ⟨2026, 12, 7⟩ ⟨2027, 5, 1⟩ .abs1Lebensmittel false false false = some (.rechtDerTatzeit ⟨0, 3_500_000⟩) ∧
    Strafrahmen.anwendbar ⟨2026, 12, 7⟩ ⟨2027, 5, 1⟩ .abs1Lebensmittel false false true = some (.rechtDerTatzeit ⟨0, 7_000_000⟩) ∧
    Verfolgung.fahrlaessigkeit (Verfolgung.vermutungGilt .konkreterFall .ab2022 .abs1Lebensmittel false false) false = .ohneWeiteresAnzunehmen ∧
    Verfolgung.fahrlaessigkeit (Verfolgung.vermutungGilt .konkreterFall .ab2022 .abs1Lebensmittel true false) false = .behoerdeMussNachweisen ∧
    Verfolgung.vermutungGiltAm .konkreterFall ⟨2026, 12, 7⟩ .abs1Lebensmittel false false = some true ∧
    Verfolgung.vermutungGiltAm .hoechsteAndrohung ⟨2026, 12, 7⟩ .abs1Lebensmittel false false = some false := by
  decide

/-- Frage 7: Die Tat ist am 7. 12. 2026 abgeschlossen; die Jahresfrist endet am 7. 12. 2027 (Dienstag): Die Strafverfügung am 7. 12. 2027 ist rechtzeitig, am 8. 12. 2027 nicht. -/
theorem verfolgung_jahresfrist :
    VStG.Verjaehrung.pruefe none (Verfolgung.tatErzeugungsbetrieb ⟨2026, 12, 7⟩) 0 [AVG.Fristen.tagNr 2027 12 7] (AVG.Fristen.tagNr 2028 2 1)
      = .nichtVerjaehrt ∧
    VStG.Verjaehrung.pruefe none (Verfolgung.tatErzeugungsbetrieb ⟨2026, 12, 7⟩) 0 [AVG.Fristen.tagNr 2027 12 8] (AVG.Fristen.tagNr 2028 2 1)
      = .verfolgungsverjaehrt := by
  decide

/-- Frage 8: Einstandswert der Probe 120 Euro: keine Entschädigung (150 Euro müssen übertroffen werden). -/
theorem keine_entschaedigung :
    Probenahme.entschaedigung ⟨12_000, true, false, false⟩ = .keinAnspruchWertZuGering := by
  decide

end AustrianLawLean.Faelle.Lebensmittel
