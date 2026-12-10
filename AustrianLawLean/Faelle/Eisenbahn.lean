import AustrianLawLean.EisbG.Genehmigung
import AustrianLawLean.EisbG.Kreuzung
import AustrianLawLean.EisbG.Verhalten
import AustrianLawLean.EisbG.Betrieb
import AustrianLawLean.EisbG.Strafen
import AustrianLawLean.EKHG.Haftung

/-!
# Fall: Die neue Schranke an der Gemeindestraße

**Fiktiver Fall zur Veranschaulichung, keine Entscheidung und kein Ausschnitt aus einer Akte.** Alle Rollen, Daten und Zahlen
sind erfunden; Personen werden nur durch ihre Rolle bezeichnet.

## Sachverhalt

Eine private Lokalbahn (öffentliche Nebenbahn, mit Konzession) kreuzt in einer Gemeinde schienengleich die Gemeindestraße. Die Bahn fährt dort höchstens 60 km/h, der Sichtpunkt liegt
100 m vom Kreuzungspunkt, die Straße hat einen Fahrstreifen je Richtung und ist 6 m breit, im Durchschnitt fahren 2 000 Kraftfahrzeuge am Tag über die Kreuzung, und
das Lichtzeichen schaltet 45 Sekunden vor dem Zug ein; es gibt täglich 10 Fahrten. Nichts steht der Sicherung entgegen. Die Behörde ordnet die Sicherung
durch Lichtzeichen an und ändert die Kreuzung: Die Umgestaltung der benachbarten Straße kostet 100 000 Euro, die Absperrungen beiderseits der Bahn 20 000 Euro, die Lichtzeichen
selbst 60 000 Euro. Gemeinde und Bahn haben keine Vereinbarung getroffen. Der Bescheid wird am 10. November 2026 rechtskräftig.

Ein Lenker fährt im Dezember 2026 trotz rot blinkenden Lichts über die Kreuzung, obwohl er noch hätte anhalten können; er ist schon einmal wegen einer solchen Zuwiderhandlung bestraft worden. Ein zweiter Lenker
fährt gegen den Schrankenbaum und beschädigt ihn; er verständigt eine Polizeidienststelle ohne unnötigen Aufschub unter Bekanntgabe seiner Identität. Ein
Zug stößt mit dem Pkw eines dritten Lenkers zusammen, der trotz Rotlicht eingefahren ist; der Lenker wird verletzt. Die Bahn hat jede gebotene Sorgfalt beachtet, kein Fehler am Zug, keine außergewöhnliche Betriebsgefahr.
Ein Grundeigentümer errichtet 10 m von der Mitte des äußersten Gleises ohne Ausnahme und ohne Einigung ein Lagerhaus.

Wie sind die Kosten verteilt, wie lange läuft die Frist für den Antrag, was gilt für die Lenker und für den Grundeigentümer, und haftet die Bahn?

## Was der Fall zeigt

* **Die Sicherung (§§ 35, 37, 38 EisbKrV):** Die Kreuzung darf mit Lichtzeichen gesichert werden, Schranken sind nicht Pflicht; würde „etwas entgegenstehen“, wäre
  die Schranke Pflicht (`sicherung_im_fall`).
* **Die Kosten (§ 48 Abs 2 EisbG):** Die Umgestaltung (100 000 Euro) teilen Bahn und Gemeinde je zur Hälfte, die Absperrungen (20 000 Euro) trägt die Bahn zur Gänze: Bahn 70 000 Euro,
  Gemeinde 50 000 Euro; die Lichtzeichen (60 000 Euro) tragen, weil die Behörde eine neue Sicherung festlegt (§ 49 Abs 2 EisbG sinngemäß mit § 48 Abs 2, VwGH Ra 2024/03/0085) und nichts vereinbart ist,
  beide je zur Hälfte, 30 000 Euro (`kosten_im_fall`); hätte die Behörde nur die Beibehaltung der bisherigen Sicherung festgestellt, gäbe es keine Kostenteilung (Ra 2021/03/0091).
* **Die Antragsfrist (§ 48 Abs 3 EisbG):** Drei Jahre ab Rechtskraft, also (Lesart: Tag gleicher Zahl) bis 10. November 2029; am letzten Tag rechtzeitig, am Tag danach nicht
  (`antragsfrist_im_fall`). Der 10. November 2029 ist ein Samstag; ob die Frist nach § 33 Abs 2 AVG erst am Montag, dem 12. November 2029, endet, ist nicht entschieden, das Modell
  verschiebt nicht (Lesart, siehe `EisbG.Kreuzung`, Annahme 4).
* **Der erste Lenker (§ 99 EisbKrV, § 225 Abs 3 EisbG):** Bei rot blinkendem Licht ist anzuhalten, wenn es noch möglich ist (nach dem Wortlaut immer, nach Ra 2022/03/0229 nur dann; im Fall ist es
  möglich, `lenker_im_fall`); bis zu 726 Euro, nach der Vorstrafe kann an Stelle der Geldstrafe
  eine Freiheitsstrafe bis zu zwei Wochen verhängt werden, wenn es ihrer bedarf (`lenker_im_fall`).
* **Der zweite Lenker (§ 225 Abs 5 Z 1 EisbG):** Der Sachschaden am Schrankenbaum mit rechtzeitiger Verständigung ist keine Verwaltungsübertretung; ohne Verständigung bliebe sie
  strafbar (`sachschaden_im_fall`). Ob schon die Zuwiderhandlung selbst durch die Verständigung straflos bleibt, ist eine Auslegungsfrage (Lesart).
* **Der dritte Lenker (§ 1, § 9 EKHG):** Der Betriebsunternehmer der Bahn haftet für den Unfall beim Betrieb nicht, wenn er auf das Verhalten des Geschädigten zurückzuführen
  ist, die Bahn jede gebotene Sorgfalt beachtet hat, kein Fehler vorliegt und keine außergewöhnliche Betriebsgefahr unmittelbar den Unfall ausgelöst hat; hätte die Bahn die Sorgfalt nicht
  beachtet, haftete sie (`haftung_im_fall`).
* **Das Lagerhaus (§ 42 EisbG, § 225 Abs 1 EisbG):** Die bahnfremde Anlage 10 m vom Gleis ist im Bauverbotsbereich verboten; die Geldstrafe beträgt höchstens 726 Euro
  (`bauverbot_im_fall`).

## Verwendete Normen

RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: EisbG § 14 (`NOR40176407`), § 42 (`NOR40078999`), § 46 (`NOR40079004`), § 48 (`NOR40263679`),
§ 225 (`NOR40228572`); EisbKrV §§ 35, 37, 38 (`NOR40140479`, `NOR40140481`, `NOR40140482`), § 99 (`NOR40140543`); EKHG §§ 1, 9 (`NOR12026251`, `NOR12026259`).

## Nicht modelliert

* Das Verwaltungsstrafverfahren (Strafbemessung, Verjährung, Anonymverfügung), die Verteilung der Strafgelder (siehe `EisbG.Strafen.verteilung`), die Höhe des Schadenersatzes
  (Mitverschulden, Höchstbeträge nach § 16 EKHG, siehe `EKHG.Haftung`) und die Beweisfragen.
* Der Bescheid der Behörde über die Kosten nach § 48 Abs 3 und das Einvernehmen der Beteiligten (hier keines angenommen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Eisenbahn

/-- Teil 1: Die Kreuzung (Bahn 60 km/h, ein Fahrstreifen, 2 000 Kraftfahrzeuge, 45 Sekunden) darf mit Lichtzeichen gesichert werden, Schranken sind nicht Pflicht, Halbschranken wären möglich; mit
    „entgegensteht“ wäre die Schranke Pflicht. -/
theorem sicherung_im_fall :
    EisbG.Kreuzung.lichtzeichenZulaessig EisbG.Kreuzung.beispielLage = true ∧
    EisbG.Kreuzung.schrankenPflicht EisbG.Kreuzung.beispielLage = false ∧
    EisbG.Kreuzung.schrankenart EisbG.Kreuzung.beispielLage = .halbschrankenMoeglich ∧
    EisbG.Kreuzung.schrankenPflicht { EisbG.Kreuzung.beispielLage with entgegensteht := true } = true := by
  decide

/-- Teil 2: Umgestaltung 100 000 Euro und Absperrungen 20 000 Euro: Bahn 70 000 Euro, Gemeinde 50 000 Euro; Lichtzeichen 60 000 Euro je zur Hälfte bei neuer Sicherungsentscheidung,
    keine Teilung bei bloßer Beibehaltung. -/
theorem kosten_im_fall :
    EisbG.Kreuzung.kosten ⟨10000000, 2000000⟩ none = ⟨7000000, 5000000⟩ ∧
    EisbG.Kreuzung.sicherungskostenNachEntscheidung .neueSicherungFestgelegt .vernetzteNebenbahn false 6000000 none = some ⟨3000000, 3000000⟩ ∧
    EisbG.Kreuzung.sicherungskostenNachEntscheidung .bisherigeSicherungBeibehalten .vernetzteNebenbahn false 6000000 none = none := by
  decide

/-- Teil 3: Rechtskraft am 10. November 2026: Der Antrag ist bis 10. November 2029 rechtzeitig, am 11. November 2029 nicht mehr. -/
theorem antragsfrist_im_fall :
    EisbG.Kreuzung.antragsfristEnde ⟨2026, 11, 10⟩ = ⟨2029, 11, 10⟩ ∧
    EisbG.Kreuzung.antragRechtzeitig ⟨2026, 11, 10⟩ ⟨2029, 11, 10⟩ = true ∧
    EisbG.Kreuzung.antragRechtzeitig ⟨2026, 11, 10⟩ ⟨2029, 11, 11⟩ = false := by
  decide

/-- Teil 4: Der erste Lenker konnte noch anhalten und musste es bei rot blinkendem Licht (Wortlaut und Rechtssatz stimmen hier überein; hätte er nicht mehr anhalten können, hätte der Rechtssatz
    das Übersetzen verlangt, `EisbG.Verhalten.rot_erstes_zeichen_nicht_anhaltbar`); Geldstrafe bis 726 Euro, nach einer Vorstrafe auch Freiheitsstrafe bis zu 14 Tagen an deren Stelle, wenn es ihrer
    bedarf. -/
theorem lenker_im_fall :
    EisbG.Verhalten.gebot (some .rotBlinkendesLicht) true false = .anhalten ∧
    EisbG.Verhalten.gebotNachRechtsprechung (some .rotBlinkendesLicht) true true false = .anhalten ∧
    EisbG.Strafen.rahmenAbs3 1 true = ⟨72600, .geldstrafeOderFreiheitsstrafe, 14⟩ ∧
    EisbG.Strafen.rahmenAbs3 1 false = ⟨72600, .nurGeldstrafe, 0⟩ := by
  decide

/-- Teil 5: Der Sachschaden am Schrankenbaum: mit Verständigung keine Verwaltungsübertretung, ohne sie strafbar. -/
theorem sachschaden_im_fall :
    EisbG.Strafen.strafbarkeit true true false = .keineUebertretungSachschadenVerstaendigt ∧
    EisbG.Strafen.strafbarkeit true false false = .strafbar := by
  decide

/-- Teil 6: Die Bahn haftet nicht, wenn das Ereignis auf das Verhalten des Geschädigten zurückgeht, die Sorgfalt beachtet wurde und kein Fehler vorliegt; ohne Sorgfalt haftet sie. -/
theorem haftung_im_fall :
    EKHG.Haftung.pruefe ⟨.eisenbahn, true, .verletzung, 0⟩ ⟨false, true, true, false, false⟩ = .ausgeschlossen ∧
    EKHG.Haftung.pruefe ⟨.eisenbahn, true, .verletzung, 0⟩ ⟨false, true, false, false, false⟩ = .haftet := by
  decide

/-- Teil 7: Das Lagerhaus 10 m (1 000 cm) vom Gleis ist im Bauverbotsbereich verboten; ab 12,01 m wäre es erlaubt; die Geldstrafe bis 726 Euro, die Behörde die Bezirksverwaltungsbehörde. -/
theorem bauverbot_im_fall :
    EisbG.Betrieb.bauverbot .vernetzteNebenbahn false true 1000 false = .verboten ∧
    EisbG.Betrieb.bauverbot .vernetzteNebenbahn false true 1201 false = .ausserhalbBereich ∧
    EisbG.Strafen.hoechststrafeCent .anrainerUndAnlagen = 72600 ∧
    EisbG.Strafen.behoerde .anrainerUndAnlagen false false = .bezirksverwaltungsbehoerde := by
  decide

end AustrianLawLean.Faelle.Eisenbahn
