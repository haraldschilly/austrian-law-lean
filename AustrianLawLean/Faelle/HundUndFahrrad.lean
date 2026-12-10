import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.ABGB.HaftungDritte
import AustrianLawLean.EKHG.Haftung

/-!
# Fall 4.3: Der Hund und das Fahrrad

## Sachverhalt

Berta hält den Hund Rex. An einem Sommerabend läuft Rex durchs offene Gartentor auf den Radweg. Leon
fährt dort mit Kopfhörern und ziemlich schnell, weicht aus, stürzt und bricht sich den Arm: 8 000
Euro Heilungskosten (4 200 Euro Spital und 3 800 Euro Reha), 1 800 Euro
Verdienstentgang, 3 000 Euro Schmerzengeld, das er verlangt; erwerbsunfähig wird er nicht. Berta
kann nicht beweisen, dass das Gartentor geschlossen war. Das Gericht sieht bei Leon ein Mitverschulden
von einem Viertel. Der Unfall geschah im Monat 0; Leon kannte Schaden und Halterin sofort.

Variante A: Rex läuft stattdessen auf die Fahrbahn. Karl verreißt seinen Pkw jäh zur Seite, um Rex
auszuweichen, prallt gegen eine Mauer, und seine Beifahrerin Mia wird verletzt (9 000 Euro
Heilungskosten). Karl hat alle gebotene Sorgfalt beachtet, das Fahrzeug war in Ordnung.

Variante B: Statt vom Hund stürzt Leon in ein Schlagloch auf dem öffentlichen Radweg; die Gemeinde
hat das leicht fahrlässig übersehen.

Haftet Berta, wie viel muss sie zahlen, bis wann muss Leon klagen, wer haftet Mia, und was gilt bei
einem Schlagloch?

## Was der Fall zeigt

* **Tierhalterin muss sich entlasten:** Berta haftet nach § 1320 Abs 1 Satz 2 ABGB, auch ohne
  nachgewiesenes Verschulden, weil sie die erforderliche Verwahrung nicht beweisen kann
  (`berta_haftet`; OGH RS0105089).
* **Schmerzengeld und Mitverschulden:** Heilungskosten, Verdienst und auf Verlangen Schmerzengeld
  ergeben 12 800 Euro (`leon_ersatz`); bei einem Viertel Mitverschulden zahlt Berta 9 600 Euro.
  Ohne Verlangen nach Schmerzengeld wären es 9 800 Euro Summe und 7 350 Euro Ersatz.
* **Verjährung:** Leon kann bis zum Monat 36 klagen; im Monat 37 ist verjährt
  (`leon_verjaehrung`).
* **Gefährdungshaftung und Tierverhalten:** Variante A: Karl hat alle Sorgfalt beachtet und die
  Technik war in Ordnung, trotzdem haftet er Mia gegenüber als Halter nach dem EKHG
  (`variante_a_ekhg`, allgemein `EKHG.Haftung.verreissen_haftet_trotz_sorgfalt`): Das jähe Verreißen
  aus der gewöhnlichen Bahn, das Mia unmittelbar verletzt hat, ist die außergewöhnliche
  Betriebsgefahr, und deshalb greift der Ausschluss nach § 9 Abs 2 EKHG nicht. Materialien und OGH
  sprechen dafür; das Ergebnis ist ihre **Anwendung** auf den Sachverhalt, denn der OGH entscheidet
  auch das Verreißen nach dem Einzelfall (RS0058840 [T6]). Die Materialien zur Stammfassung
  (ErläutRV 470 BlgNR VIII. GP, S. 11) nennen einen Kraftfahrer, der einem gestürzten Fußgänger
  ausweicht, „sein Fahrzeug jäh zur Seite verreißt“ und einen anderen Menschen überfährt: „Hier ist
  das, erst durch die Eigentümlichkeit des gefährlichen Betriebes ermöglichte jähe Verreißen aus der
  gewöhnlichen Bahn, die außergewöhnliche Betriebsgefahr, die unmittelbar den Schaden zugefügt hat.“
  Beim Tier ließ der OGH den Ausschluss in 2 Ob 224/65 nicht gelten (eine Reflexhandlung nach einem
  Insektenstich ins Auge des Lenkers, „Verreißen des Fahrzeuges nach rechts und […] Anprall des Wagens
  an den neben der Straße befindlichen Fahrleitungsmast“, ein Insasse getötet) und bejahte die
  außergewöhnliche Betriebsgefahr in 2 Ob 25/78 (Hase, scharfes Gegenlenken) und 2 Ob 252/03b
  (Mitfahrerin auf dem Motorrad, Wildschwein, Ausweichen versucht, Sturz). Gegenprobe im selben Satz:
  Ohne außergewöhnliche Betriebsgefahr wäre die Haftung bei beachteter Sorgfalt ausgeschlossen, ohne
  Sorgfalt haftete Karl ebenso. Hätte Karl Rex dabei gestreift und verlangte Berta als Eigentümerin
  Ersatz für den Hund, wäre die Haftung ihr gegenüber bei beachteter Sorgfalt ausgeschlossen
  (2 Ob 252/03b). Mia kann sich daneben an Berta halten (§ 1320 ABGB). Hätte Karl nur gebremst und
  angehalten, entschiede der Einzelfall; das Modell gibt dann keine Antwort. In 2 Ob 112/11a (ein Pkw
  kam nach dem Kontakt mit einem Reh ohne Verreißen, Ausbrechen oder Schleudern zum Stillstand, das Reh
  prallte gegen den Gegenverkehr) war die Verneinung durch die Vorinstanzen „keine
  korrekturbedürftige Fehlbeurteilung dieses ungewöhnlichen Einzelfalls“ (RS0058467 [T17]).
* **Wegehalter:** Variante B: Bei leichter Fahrlässigkeit haftet die Gemeinde als Wegehalter nach
  § 1319a ABGB nicht; erst bei grober Fahrlässigkeit (`variante_b_wegehalter`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: ABGB § 1293 (`NOR12019035`), § 1294 (`NOR12019036`), § 1295 (`NOR12019037`), § 1296
(`NOR12019038`), § 1297 (`NOR12019039`), § 1298 (`NOR12039264`), § 1304 (`NOR12019045`), § 1325
(`NOR12019069`), § 1489 (`NOR12019236`), § 1313a (`NOR12019056`), § 1315 (`NOR12019058`), § 1319
(`NOR12019062`), § 1319a (`NOR12019063`), § 1320 (`NOR40216683`); EKHG § 1 (`NOR12026251`), § 2
(`NOR40055770`), § 5 (`NOR12026255`), § 7 (`NOR12026257`), § 9 (`NOR12026259`), § 15
(`NOR40241345`), § 16 (`NOR40241346`), § 8 (`NOR12026258`).

## Nicht modelliert

* Die Verschuldensteilung (ein Viertel ist ein Parameter), die Höhe des Schmerzengelds (Ermessen,
  hier vorgegeben), die Frage, ob Rex „durch das Gartentor“ eine Vernachlässigung der Verwahrung
  war (Beweislast liegt bei Berta; ob Beweis gelingt, ist hier Annahme).
* Ob Leon mit Kopfhörern und Tempo ein Mitverschulden trifft, Kausalität, Regress zwischen Berta
  und Karl, die Haftung der Gemeinde bei Mauer, Betriebsgefahr des Fahrrads (kein Kraftfahrzeug, kein
  EKHG), Sozialversicherungsregress.
* § 3 EKHG (beförderte Personen): Annahme in Variante A, dass Mia mit Karls Willen mitfährt und nicht
  beim Betrieb tätig ist; sonst gälte das EKHG ihr gegenüber nicht.
* Ob Karl ausweichen durfte, ist eine Frage der Sorgfalt; der Sachverhalt nimmt an, dass er alle
  gebotene Sorgfalt beachtet hat. Für kleine Tiere kann ein Ausweichmanöver unverhältnismäßig sein;
  „Ein Hund wurde dagegen in 2 Ob 212/78 nicht als ein Kleintier, sondern als erheblich größeres, nicht
  unbeträchtliches Hindernis gesehen“ (OGH 2 Ob 229/11g). Wie Karl und Berta Mias Schaden im
  Innenverhältnis teilen, ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.HundUndFahrrad

open ABGB ABGB.Schadenersatz ABGB.HaftungDritte

/-- Leons Schaden: Heilungskosten 8 000 Euro, Verdienstentgang 1 800 Euro, Schmerzengeld 3 000 Euro
    auf Verlangen (in Cent), nicht erwerbsunfähig. -/
def leon : Koerperverletzung := ⟨800000, 180000, 0, false, 300000, true⟩

/-- Berta als Halterin: Tierschaden, kein Antreiben oder Reizen, sie hält den Hund, der Beweis der
    erforderlichen Verwahrung gelingt nicht. -/
def berta : Tierschaden := ⟨true, false, true, false⟩

/-- Teil 1: Berta haftet nach § 1320 Abs 1 Satz 2 ABGB; hätte sie die Verwahrung bewiesen, nicht. -/
theorem berta_haftet :
    haftungTier berta = .haftet ∧
    haftungTier { berta with verwahrungBewiesen := true } = .entfaellt := by
  decide

/-- Teil 2: Die Summe nach § 1325 beträgt 8 000 + 1 800 + 3 000 = 12 800 Euro. Bei einem Viertel
    Mitverschulden (§ 1304) zahlt Berta 9 600 Euro; ohne Verlangen nach Schmerzengeld wären es 9 800
    Euro Summe, 7 350 Euro Ersatz. -/
theorem leon_ersatz :
    leon.summe = 1280000 ∧ ersatzMitMitverschulden leon (some (1, 4)) = 960000 ∧
    ({ leon with schmerzengeldVerlangt := false } : Koerperverletzung).summe = 980000 ∧
    ersatzMitMitverschulden { leon with schmerzengeldVerlangt := false } (some (1, 4)) = 735000 ∧
    ersatzMitMitverschulden leon none = 640000 := by
  decide

/-- Teil 3: Unfall und Kenntnis im Monat 0: Die Klage im Monat 36 ist rechtzeitig, im Monat 37 ist
    der Anspruch verjährt (§ 1489 Satz 1). -/
theorem leon_verjaehrung :
    verjaehrt ⟨0, some 0, false⟩ 36 = false ∧ verjaehrt ⟨0, some 0, false⟩ 37 = true := by
  decide

/-- Variante A: Karl verreißt seinen Pkw jäh zur Seite, um Rex auszuweichen, und prallt gegen die
    Mauer. -/
def karlsAbwehr : EKHG.Haftung.Abwehrverlauf := .jaehVerrissen

/-- Variante A: Karls Pkw (Bauart 160 km/h) verunglückt beim Betrieb, Mia wird verletzt; sie ist weder
    Eigentümerin des Hundes noch hat sie die Gefahr ausgelöst. Das jähe Verreißen ist die
    außergewöhnliche Betriebsgefahr (§ 9 Abs 2 EKHG; Anwendung von ErläutRV 470 BlgNR VIII. GP, S. 11,
    OGH 2 Ob 224/65 und 2 Ob 25/78): Karl haftet als Halter, obwohl er alle Sorgfalt beachtet hat, das
    Verhalten des Tieres den Unfall verursacht hat und die Technik funktionierte. Gegenprobe: Ohne
    außergewöhnliche Betriebsgefahr wäre die Haftung ausgeschlossen; fehlte die Sorgfalt, haftete Karl
    ebenso; Berta als Eigentümerin gegenüber, für einen verletzten Rex, wäre sie bei Sorgfalt
    ausgeschlossen (OGH 2 Ob 252/03b). Mias Heilungskosten von 9 000 Euro bleiben weit unter der Grenze
    von § 15 EKHG: Ersatz voll bei Anteil 0, die Hälfte bei unbestimmbarem Mitverschulden (nur als
    Rechenbeispiel). Daneben haftet Berta (§ 1320 ABGB). -/
theorem variante_a_ekhg :
    let unfall : EKHG.Haftung.Unfall := ⟨.kraftfahrzeug, true, .verletzung, 160⟩
    EKHG.Haftung.ausserordentlicheBetriebsgefahrBei karlsAbwehr = some true ∧
    EKHG.Haftung.pruefeAbwehr unfall true karlsAbwehr .anderer = some .haftet ∧
    EKHG.Haftung.pruefeAbwehr { unfall with schaden := .sache } true karlsAbwehr
      .eigentuemerDesTieres = some .ausgeschlossen ∧
    EKHG.Haftung.pruefe unfall ⟨false, true, true, true, false⟩ = .haftet ∧
    EKHG.Haftung.pruefe unfall ⟨false, true, true, false, false⟩ = .ausgeschlossen ∧
    EKHG.Haftung.pruefe unfall ⟨false, true, false, false, false⟩ = .haftet ∧
    EKHG.Haftung.haftender .kraftfahrzeug = .halter ∧
    EKHG.Haftung.ersatzKapital 900000 none = 450000 ∧
    EKHG.Haftung.ersatzKapital 900000 (some (0, 1)) = 900000 ∧
    haftungTier berta = .haftet := by
  decide

/-- Variante B: Bei leichter Fahrlässigkeit haftet die Gemeinde als Wegehalter nicht (§ 1319a Abs 1);
    bei grober Fahrlässigkeit schon; kannte Leon die Unerlaubtheit der Benützung, kann er sich auf den
    Mangel nicht berufen. -/
theorem variante_b_wegehalter :
    haftungWegehalter true .leicht false = .entfaellt ∧
    haftungWegehalter true .grob false = .haftet ∧
    haftungWegehalter true .grob true = .entfaellt := by
  decide

end AustrianLawLean.Faelle.HundUndFahrrad
