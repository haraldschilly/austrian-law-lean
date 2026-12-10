import AustrianLawLean.UWG.Geschaeftspraktik
import AustrianLawLean.UWG.Ansprueche
import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.MarkSchG.Verletzung
import AustrianLawLean.BVergG.Schwellenwerte
import AustrianLawLean.BVergG.Direktvergabe
import AustrianLawLean.BVergG.Zuschlag

/-!
# Fall 5.6: „Sonnenbrot“ und „Sonnenbrod“

## Sachverhalt

Eva betreibt in Linz die Bäckerei „Sonnenbrot“. Ihre Wortmarke „Sonnenbrot“ für Backwaren ist
eingetragen und wird laufend benutzt; eine zweite Marke „Sonnenkorn“, ebenfalls seit Jänner 2019
(Monat 0) eingetragen, hat sie nie benutzt. Im Oktober 2026 eröffnet Leo nebenan die Bäckerei
„Sonnenbrod“ und verkauft dort Brot und Gebäck. Er wirbt mit „Gratis-Kaffee zum Frühstück“, den es
aber nur zu einem Frühstücksmenü um 12 Euro gibt, und erzählt einem Großkunden, in Evas Backstube
gebe es Hygieneprobleme (er glaubt einem Gerücht, kann es aber nicht beweisen). Ein Verwechslungsfall
liegt aus Evas Sicht vor; Leo hatte die Marke bei einer Recherche gesehen und trotzdem den Namen
gewählt (grob fahrlässig).
Das angemessene Entgelt für die Benutzung der Marke setzt Eva mit 3 000 Euro an.

Außerdem sucht die Stadt Linz einen Lieferanten für das Schulfrühstücksgebäck: Grundauftrag 90 000
Euro (ohne Umsatzsteuer) und eine Option auf ein weiteres Jahr um 45 000 Euro. Eva möchte den Auftrag.
Für den Umbau der Schulküche (Bauauftrag) rechnet die Stadt mit 180 000 Euro. Was können Eva und die
Kunden gegen Leo unternehmen, kann Leo Evas zweite Marke angreifen, und wie darf Linz die Aufträge
vergeben?

## Was der Fall zeigt

Drei Gesetze an einem Straßenzug: Markenschutzgesetz (MSchG), UWG und BVergG 2018.

* **Marke:** Ähnliches Zeichen für gleiche Waren und Verwechslungsgefahr geben Eva ein Verbotsrecht nach
  § 10 Abs 1 Z 2 MSchG; weil Leo grob fahrlässig handelte, kann sie ohne Schadensnachweis das Doppelte
  des angemessenen Entgelts verlangen (6 000 Euro, § 53 Abs 3 MSchG). Die Marke „Sonnenkorn“ ist dagegen
  löschbar, weil sie in fünf Jahren nie benutzt wurde, „Sonnenbrot“ nicht (`eva_marke`).
* **Gratis-Kaffee:** „Gratis“ bei weitergehenden Kosten ist Z 20 des Anhangs zum UWG und gilt jedenfalls
  als irreführend; Eva klagt als Mitbewerberin auf Unterlassung, der VKI und die Wirtschaftskammer
  könnten es auch (§ 14 UWG); ein Kunde, der deshalb gekauft hat, hat Schadenersatz nach § 16 Abs 1;
  Eva als Unternehmerin nach § 16 Abs 2 (`leo_gratis_kaffee`).
* **Hygienebehauptung:** Weil Leo die Tatsachen nicht beweisen kann, stehen Eva nach dem Wortlaut des
  § 7 Abs 1 UWG Unterlassung, Widerruf und Schadenersatz zu. Nach OGH RS0078856 ist das beim
  Schadenersatz „eine Verschuldenshaftung mit umgekehrter Beweislast, also gegebenenfalls auch eine
  Haftung bei gutem Glauben“. Der Fall nimmt an, dass Leo nur seinen guten Glauben an das Gerücht
  zeigt, nicht, dass ihn kein Verschulden trifft: Dann haftet er auch nach der Rechtsprechung
  (`schadenersatzRechtsprechung`). Ob ein
  Gerücht für den Beweis fehlenden Verschuldens genügen könnte, ist offen (zu § 1330 Abs 2 ABGB
  verlangt der OGH Anhaltspunkte für die Wahrheit, RS0031822). Unterlassung und Widerruf hängen
  ohnehin nicht an seinem guten Glauben (OGH 4 Ob 163/89, 6 Ob 2334/96w). Wäre es eine vertrauliche
  Mitteilung mit berechtigtem Interesse, bräuchte es die erwiesene Unwahrheit (`leo_hygiene`).
* **Vergabe:** Der geschätzte Wert zählt die Option mit (§ 13 Abs 1 BVergG): 135 000 Euro, unter der
  Grenze von 140 000 Euro; das Frühstücksgebäck darf direkt vergeben werden, ab mehr als 50 000 Euro mit
  dem Bemühen um drei Angebote. Würde die Stadt den Auftrag auf 150 000 Euro schätzen, wäre keine
  Direktvergabe mehr möglich. Teilte sie ihn in zwei gleichartige Lose zu je 75 000 Euro, zählt für den
  Bereich der kumulierte Wert (§ 15 Abs 3). Ist Linz kein Auftraggeber des Anhangs III (Schwelle
  216 000 Euro), liegen beide Lose im Unterschwellenbereich, und für die Wahl des Verfahrens zählt der
  Wert des einzelnen Loses, 75 000 Euro: Direktvergabe zulässig (§ 15 Abs 5). Wäre Linz in Anhang III
  genannt (Schwelle 140 000 Euro), erreichten die 150 000 Euro die Schwelle, der Oberschwellenbereich
  gälte für alle Lose (die Kleinlosregel greift bei 75 000 Euro nur bis 20 % des Gesamtwerts), und
  Direktvergabe wäre nicht möglich (§ 15 Abs 4). Der Bauauftrag (180 000 Euro) darf direkt vergeben
  werden, weil die Baugrenze bei 200 000 Euro liegt (`linz_vergabe`). Nach den ErläutRV 69 BlgNR
  XXVI. GP zu § 13 gilt das Splittingverbot des Abs 5 Satz 2 „für jede Form von Aufteilung, die nicht
  durch objektive Gründe gerechtfertigt werden kann“; ob Linz für die Teilung in zwei Lose einen solchen
  Grund hat, ist nicht modelliert, das Ergebnis gilt nur bei sachlich gerechtfertigter Teilung.
* **Zuschlag:** Wählt die Stadt ein Verfahren mit Mitteilung der Zuschlagsentscheidung (etwa weil
  keine Direktvergabe möglich ist), darf sie auf dem Postweg erst nach 15 Tagen, elektronisch nach
  10 Tagen zuschlagen, sonst ist der Zuschlag absolut nichtig (§ 144 Abs 1); bei einem Abruf aus einer
  Rahmenvereinbarung gibt es keine Stillhaltefrist (`linz_stillhalten`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
UWG § 1 (`NOR40279746`), § 1a (`NOR40279747`), § 2 (`NOR40279748`), Anhang (`NOR40279754`), § 7
(`NOR40245450`), § 9 (`NOR40245451`), § 14 (`NOR40245453`), § 16 (`NOR40245455`); MSchG 1970 § 1
(`NOR40209561`), § 4 (`NOR40209563`), § 10 (`NOR40209564`), § 10a (`NOR40209565`), § 10b
(`NOR12041058`), § 19 (`NOR40194825`), § 33a (`NOR40209579`), § 53 (`NOR12041092`); BVergG 2018 § 12
(`NOR40206713`), § 13 (`NOR40206714`), § 15 (`NOR40276039`), § 46 (`NOR40276048`), § 47 (`NOR40276049`), § 144
(`NOR40276077`).

## Nicht modelliert

* Ob „Sonnenbrod“ dem Zeichen „Sonnenbrot“ ähnlich ist und Verwechslungsgefahr besteht, ob Leos
  Aussage „geeignet“ war, Evas Betrieb zu schädigen, und ob der Gratis-Kaffee Verbraucher zu einer
  Entscheidung veranlasste: Parameter, hier bejaht. Der Ort der Klage, das Verfahren, die
  Höhe des Schadenersatzes über das Entgelt hinaus, einstweilige Verfügung.
* **Gratis-Kaffee (teilweise offen):** Ob ein an einen Kauf gekoppeltes „Gratis“-Angebot (Kaffee nur zum
  Menü um 12 Euro) unter Z 20 des Anhangs fällt oder nach § 2 Abs 1 und 4 zu prüfen wäre, ist eine
  Wertung; der Fall setzt Z 20 hier als Tatsache (Parameter `anhangZiffer`). Der OGH hat in 4 Ob 76/24s
  vom 17. Dezember 2024 (Rn 27; Rechtssatz RS0135297 betrifft Rn 28) ausgeführt: „Ergibt sich aus dem Gesamteindruck der
  Ankündigung, dass zwar für (Teil-)Leistungen kein Entgelt verlangt wird, deren Inanspruchnahme aufgrund
  der Begleitumstände aber gerade nicht „gratis, umsonst oder kostenfrei“ für den Umworbenen ist, liegt
  kein Verstoß vor“. Ob ein nur zum Menü abgegebener Kaffee eine „Gratis“-Leistung in diesem Sinn ist
  oder der Gesamteindruck deutlich macht, dass der Kaffee Teil des Menüpreises ist, hat der OGH für
  Kopplungen mit Speisen nicht entschieden (nur für Smartphones und Tarife, 4 Ob 102/21k, 4 Ob 76/24s);
  die Wertung bleibt Parameter. Ein Kaffee, der den Gesamteindruck „kostenlos“ nicht erweckt, wäre kein
  Fall der Z 20.
* Der Zusammenhang mit UWG § 9 (Kennzeichenmissbrauch) neben dem MSchG, die Bekanntmachung nach
  § 47 BVergG und die Eignungsprüfung des Bieters.
* Die Wahl des Verfahrens, wenn keine Direktvergabe zulässig ist (§§ 31 ff. BVergG), und ob Linz zu
  den in Anhang III genannten Auftraggebern gehört (Parameter; für die Direktvergabe des Gesamtauftrags irrelevant, für die Lose entscheidet er über den
  Bereich: beide Fälle sind in `linz_vergabe` gezeigt). Ob § 144 auch bei einer
  Direktvergabe gilt, regelt das Modell nicht (§ 46 Abs 1 und § 47 Abs 1 zählen die anwendbaren
  Vorschriften auf).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Sonnenbrot

open UWG UWG.Geschaeftspraktik UWG.Ansprueche MarkSchG BVergG

/-- Teil 1: Verbotsrecht nach § 10 Abs 1 Z 2 MSchG (ähnliches Zeichen, gleiche Waren, Verwechslungs-
    gefahr); ohne Verwechslungsgefahr gäbe es das Verbot nicht. Leo handelte grob fahrlässig: ohne
    Schadensnachweis das Doppelte des angemessenen Entgelts, 6 000 Euro (§ 53 Abs 3). „Sonnenkorn“
    ist wegen fünf Jahren ohne Benutzung löschbar (Antrag im Monat 95, Dezember 2026; Jänner 2019 ist Monat 0), „Sonnenbrot“
    wird laufend benutzt (zuletzt im Monat 93) und ist nicht löschbar (§ 33a Abs 1 MSchG). -/
theorem eva_marke :
    Verletzung.verbot { zeichen := .aehnlich, waren := .gleich, verwechslungsgefahr := true }
      = .verwechslungsgefahr ∧
    Verletzung.verbot { zeichen := .aehnlich, waren := .gleich }
      = .keinVerbotNachDiesenTatbestaenden ∧
    Verletzung.ansprueche true .grob = ⟨true, true, true⟩ ∧
    Verletzung.hoechstesEntgelt 300000 .grob = 600000 ∧
    Schutz.loeschbarWegenNichtbenutzung 95 [] false = true ∧
    Schutz.loeschbarWegenNichtbenutzung 95 [⟨93, false⟩] false = false := by
  decide

/-- Der Gratis-Kaffee: Z 20 des Anhangs. Dass die Ankündigung unter Z 20 fällt (Gesamteindruck „gratis“
    trotz Kopplung an das Menü), ist hier Tatsache, nicht aus einer Entscheidung abgeleitet (siehe
    Abschnitt „Nicht modelliert“, 4 Ob 76/24s Rn 27). -/
def gratisKaffee : Praktik :=
  { anhangZiffer := some ⟨20, 0⟩, sorgfaltswidrig := true, beeinflusstVerbraucher := true,
    beeintraechtigtWettbewerb := true }

/-- Teil 2: Der Gratis-Kaffee ist jedenfalls irreführend (Z 20); Eva als Mitbewerberin, die
    Wirtschaftskammer und der VKI dürfen auf Unterlassung klagen (§ 14 Abs 1 UWG), ein Kunde, der
    deshalb kaufte, hat Schadenersatz nach § 16 Abs 1, Eva als Unternehmerin nach § 16 Abs 2. -/
theorem leo_gratis_kaffee :
    einordnung gratisKaffee = .schwarzeListeIrrefuehrend ∧
    unterlassungsanspruch gratisKaffee = true ∧
    darfKlagen {} .mitbewerber .p2 = some true ∧
    darfKlagen {} .kammerOderBehoerde .p2 = some true ∧
    darfKlagen {} .vki .p2 = some true ∧
    verbraucherersatz gratisKaffee true = true ∧
    unternehmerersatz .p2 = true := by
  decide

/-- Teil 3: Leo kann die Hygienebehauptung nicht beweisen („unbewiesen“): Unterlassung, Schadenersatz
    und Widerruf (§ 7 Abs 1). Beim Schadenersatz handelt es sich nach OGH RS0078856 um eine
    Verschuldenshaftung mit umgekehrter Beweislast, „also gegebenenfalls auch eine Haftung bei gutem
    Glauben“: Leo zeigt nur seinen guten Glauben an das Gerücht und haftet auch nach der Rechtsprechung;
    nur der Beweis, dass ihn kein Verschulden trifft, nähme ihm den Schadenersatz (was dafür genügt, ist
    offen), nicht aber Unterlassung und Widerruf. Wäre es eine vertrauliche Mitteilung mit berechtigtem
    Interesse, gäbe es für „nicht erweislich“ keine Unterlassung (§ 7 Abs 2). -/
theorem leo_hygiene :
    herabsetzung true .unbewiesen false false = ⟨true, true, true⟩ ∧
    schadenersatzRechtsprechung true .unbewiesen false false .guterGlaube = true ∧
    schadenersatzRechtsprechung true .unbewiesen false false .keinVerschulden = false ∧
    (herabsetzung true .unbewiesen true false).unterlassung = false := by
  decide

/-- Teil 4: Die Vergabe. Frühstücksgebäck: 90 000 Euro Grundauftrag plus 45 000 Euro Option ergeben
    135 000 Euro (§ 13 Abs 1), unter 140 000 Euro: Direktvergabe, mit dem Bemühen um drei Angebote
    (§ 46 Abs 4, mehr als 50 000 Euro). Bei 150 000 Euro keine Direktvergabe (aber unter der EU-
    Schwelle von 216 000 Euro für „übrige“ Lieferungen, falls Linz nicht in Anhang III steht). In zwei
    gleichartige Lose zu je 75 000 Euro geteilt (§ 15 Abs 3 bis 5): Ist Linz nicht in Anhang III, erreichen
    die kumulierten 150 000 Euro die Schwelle von 216 000 Euro nicht, beide Lose liegen im
    Unterschwellenbereich, für die Wahl des Verfahrens zählt der Wert des Loses (75 000 Euro): Direktvergabe.
    Ist Linz in Anhang III genannt, gilt der Oberschwellenbereich für beide Lose. Der
    Bauauftrag mit 180 000 Euro ist direkt vergebbar, mit 1 500 000 Euro nur mit Bekanntmachung. -/
theorem linz_vergabe :
    Schwellenwerte.geschaetzterWert [90000] 45000 0 0 = 135000 ∧
    Direktvergabe.form Schwellenwerte.schwellen2026 .lieferung 135000 = .direktvergabe ∧
    Direktvergabe.dreiAngeboteEinholen 135000 false = true ∧
    Direktvergabe.form Schwellenwerte.schwellen2026 .lieferung 150000 = .keineDirektvergabe ∧
    Schwellenwerte.bereich Schwellenwerte.schwellen2026 .lieferung false 150000 = .unter ∧
    Schwellenwerte.loseBereich Schwellenwerte.schwellen2026 .lieferung false [75000, 75000] 75000
      150000 = some .unter ∧
    Direktvergabe.form Schwellenwerte.schwellen2026 .lieferung
      (Schwellenwerte.verfahrenswertLos 75000) = .direktvergabe ∧
    Schwellenwerte.loseBereich Schwellenwerte.schwellen2026 .lieferung true [75000, 75000] 75000
      150000 = some .ober ∧
    Direktvergabe.form Schwellenwerte.schwellen2026 .bau 180000 = .direktvergabe ∧
    Direktvergabe.form Schwellenwerte.schwellen2026 .bau 1500000 = .mitBekanntmachung := by
  decide

/-- Teil 5: Hat Linz ein Verfahren mit Mitteilung der Zuschlagsentscheidung gewählt (nicht Direktvergabe):
    Nach der Mitteilung auf dem Postweg am Tag 0 darf Linz den
    Zuschlag frühestens am Tag 16 erteilen (§ 144 Abs 1), bei elektronischer Mitteilung ab Tag 11;
    bei einem Abruf aus einer Rahmenvereinbarung gäbe es keine Stillhaltefrist. -/
theorem linz_stillhalten :
    Zuschlag.zuschlag false .postOderAnderer 0 15 = .absolutNichtig ∧
    Zuschlag.zuschlag false .postOderAnderer 0 16 = .zulaessig ∧
    Zuschlag.zuschlag false .elektronisch 0 11 = .zulaessig ∧
    Zuschlag.zuschlag false .rahmenvereinbarungOderDBS 0 0 = .zulaessig := by
  decide

end AustrianLawLean.Faelle.Sonnenbrot
