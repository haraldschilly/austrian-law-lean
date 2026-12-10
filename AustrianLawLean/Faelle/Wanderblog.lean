import AustrianLawLean.UrhG.Werk
import AustrianLawLean.UrhG.Schutzdauer
import AustrianLawLean.UrhG.Nutzung
import AustrianLawLean.UrhG.Bildnis
import AustrianLawLean.MedienG.Impressum
import AustrianLawLean.MedienG.Gegendarstellung
import AustrianLawLean.ECG.Informationspflichten

/-!
# Fall 7.3: Der Wanderblog

## Sachverhalt

Lena betreibt seit November 2026 den Blog „Wandern im Almtal“, auf dem sie Tourenberichte, Fotos und
Kommentare zur Gemeindepolitik veröffentlicht; über Werbebanner verdient sie ein wenig. Für den
Blog nutzt sie (a) ein einfaches Foto ihres Großvaters von einer Hütte, 1972 aufgenommen und nie
veröffentlicht, (b) in einer Rezension drei Sätze aus einem veröffentlichten Wanderführer, mit
denen sie sich auseinandersetzt, (c) ein unvorteilhaftes Foto ihres Vereinskollegen Paul vom
Vereinsfest, das sie ohne seine Zustimmung öffentlich stellt, wodurch seine berechtigten Interessen
verletzt werden. Sie hat eine UID-Nummer. Als Impressum hat sie nur ihren Namen und eine E-Mail-Adresse angegeben. Am
31. Dezember 2026 schreibt sie im Blog, der Wirt Karl führe sein Lokal ohne Gewerbeberechtigung
(eine prüfbare Tatsachenbehauptung, die nicht stimmt). Karl, der als Wirt unmittelbar betroffen ist,
verlangt schriftlich eine Gegendarstellung; sein Schreiben langt am Montag, 1. März 2027 bei Lena ein.

Darf sie das Foto des Großvaters verwenden? Wie ist es mit dem Zitat und dem Foto von Paul? Was fehlt
im Impressum und in der Offenlegung? Und kommt Karls Begehren noch rechtzeitig?

## Was der Fall zeigt

Ein einziger Blog berührt drei Gesetze und sieben Module: Schutzdauer (UrhG §§ 60, 64, 74 Abs 6),
Zitat (§ 42f), Bildnisschutz (§ 78), Offenlegung (MedienG §§ 24, 25), Informationspflichten
(ECG § 5) und Gegendarstellung (MedienG §§ 9, 11).

* **Das Foto von 1972 ist frei (`grossvater_foto`):** Als einfaches Lichtbild war es bis Ende 2022 geschützt
  (50 Jahre nach der Aufnahme, § 74 Abs 6, Berechnung nach § 64). Wäre es ein Lichtbildwerk
  (eigentümliche geistige Schöpfung) des 1990 verstorbenen Großvaters gewesen, wäre es bis Ende 2060
  geschützt (§ 60). Ob die Eigentümlichkeit vorliegt, ist ein Parameter: ohne sie bleibt nur
  das Lichtbild nach § 74.
* **Das Zitat ist zulässig (`rezension_zitat_wanderfuehrer`):** Der Wanderführer ist veröffentlicht,
  Lena setzt sich mit ihm auseinander und der Umfang ist durch den Zweck gerechtfertigt (§ 42f Abs 1).
  Der Satz zeigt zusätzlich als Gegenprobe, dass ein Zitat ohne Auseinandersetzung (etwa ein bloß
  illustrierendes Foto, im Sachverhalt nicht vorkommend) keinen Zitatzweck hätte.
* **Pauls Foto ist verboten (`pauls_foto`):** Es wird öffentlich gemacht, Paul lebt, hat nicht
  zugestimmt, und seine berechtigten Interessen würden verletzt (§ 78 Abs 1). Wer zugestimmt hat
  (und die Zustimmung deckt den Zweck), kann sich nicht berufen.
* **Impressum und Offenlegung (`impressum_und_offenlegung`):** Ein Blog ist eine Website
  (§ 1 Abs 1 Z 5a lit b MedienG); weil Lena zur Gemeindepolitik Stellung nimmt, ist der Informationsgehalt
  im Modell meinungsbildend, sie muss also die volle Offenlegung samt Blattlinie veröffentlichen (§ 25
  Abs 2 bis 4). Wegen der Werbeeinnahmen ist sie auch Diensteanbieterin nach § 3 Z 2 ECG
  (Annahme: Dienst der Informationsgesellschaft, § 3 Z 1 ECG) und schuldet nach § 5 Abs 1 Name, Anschrift
  und zwei Kommunikationswege, hier fehlen Anschrift und ein weiterer Kommunikationsweg; weil Lena eine
  UID-Nummer hat, fehlt außerdem diese (Z 3), zusammen drei fehlende Angaben.
* **Gegendarstellung (`karl_gegendarstellung`):** Die Frist von zwei Monaten nach Ablauf des
  Veröffentlichungstages endet für die Veröffentlichung vom 31. Dezember 2026 am 28. Februar 2027 (der
  31. fehlt im Februar; § 902 Abs 2 ABGB). So rechnet der OGH die Sechsmonatsfrist des § 8a Abs 2
  MedienG (13 Os 127/95: Artikel vom 31. August 1993, Fristende 28. Februar 1994, der am 1. März 1994
  eingelangte Antrag war verspätet); für § 11 Abs 1 Z 10 ist das Anwendung (Annahme 1 im Dateikopf von
  `MedienG/Gegendarstellung.lean`). Die Lesart, nach der die Frist am 1. Jänner beginnt und am 1. März
  2027 endet, hat dort keine Stütze. **Aber:** Der 28. Februar 2027 ist ein Sonntag. Dass Karls
  Begehren, das am Montag, 1. März 2027 einlangt, verspätet ist, gilt nur unter der ausgewiesenen
  Annahme des Moduls, dass ein Fristende am Sonntag nicht verschoben wird (Annahme 2). Mit § 903 Satz 3
  ABGB, den der OGH auf alle materiellrechtlichen Fristen anwendet (RS0017537), rückte das Ende auf
  Montag, 1. März 2027, und Karls Begehren wäre rechtzeitig; das OLG Wien hat für § 11 Abs 1 Z 10
  beiläufig einen Sonntag als letzten Tag behandelt (19 Bs 472/97, Spannung im Modul). Ein Begehren,
  das am 28. Februar 2027 einlangt, ist in jedem Fall rechtzeitig. Für die Website gilt der Termin des
  § 13 Abs 1 Z 1: spätestens am fünften Werktag. Der Fall zeigt außerdem, dass ein Ausschlussgrund des
  § 11 den Anspruch stets ausschließt (`ausschluss_nie_anspruch`; hier: Verspätung).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
UrhG § 1 (`NOR12024402`), § 3 (`NOR12038391`), § 10 (`NOR12024411`), § 12 (`NOR40041607`), § 42
(`NOR40241392`), § 42f (`NOR40241393`), § 60 (`NOR40173325`), § 61 (`NOR40173326`), § 64
(`NOR12024470`), § 74 (`NOR40241416`), § 78 (`NOR12024485`); MedienG § 1 (`NOR40104327`), § 6
(`NOR40229339`), § 8 (`NOR40229344`), § 9 (`NOR40229346`), § 10 (`NOR40229347`), § 11
(`NOR40229348`), § 13 (`NOR40258273`), § 24 (`NOR40064969`), § 25 (`NOR40134353`), § 27
(`NOR40277087`); ECG § 3 (`NOR40258259`), § 5 (`NOR40025801`); ABGB § 902 (`NOR12018626`), § 903
(`NOR12018627`).

## Nicht modelliert

* Ob der Blog ein „Medium“ ist (§ 1 Abs 1 Z 1 MedienG: „größerer Personenkreis“), wer Medieninhaber
  ist, ob die Aussage über Karl eine üble Nachrede (§ 6 MedienG, Entschädigung) darstellt, Ersatz
  nach UrhG (§§ 81 ff) bei Rechtsverletzung, Vergütungsansprüche und Datenschutz (DSGVO) bei Pauls
  Foto.
* Form und Inhalt der Gegendarstellung (§ 13 Abs 2 bis 8), das Verfahren bei Verweigerung (§ 14), Werktage
  (Feiertage), und ob Lena sofort eine gleichwertige Richtigstellung veröffentlichen könnte (§ 12
  Abs 2), was das Begehren erledigen würde.
* Die Verschiebung des Fristendes vom Sonntag, 28. Februar 2027 auf Montag, 1. März 2027 nach § 903
  Satz 3 ABGB (Annahme 2 des Moduls, siehe oben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Wanderblog

open UrhG MedienG ECG Grundlagen

/-- Teil 1: Das einfache Foto des Großvaters von 1972, nie veröffentlicht, ist bis Ende 2022
    geschützt (§ 74 Abs 6 UrhG), im Jahr 2026 also frei. Wäre es ein Lichtbildwerk des 1990
    gestorbenen Großvaters, wäre es bis Ende 2060 geschützt (§ 60 Abs 1). Dazu muss es nach § 1 Abs 1
    eine eigentümliche geistige Schöpfung auf dem Gebiet der bildenden Künste sein (§ 3 Abs 1). -/
theorem grossvater_foto :
    Schutzdauer.endeLichtbild 1972 none = 2022 ∧
    Schutzdauer.geschuetzt 2026 1972 Schutzdauer.dauerLichtbild = false ∧
    Schutzdauer.endeNachTod 1990 = 2060 ∧
    Schutzdauer.geschuetzt 2026 1990 Schutzdauer.dauerWerk = true ∧
    Werk.pruefe { gebiet := .bildendeKuenste, eigentuemlich := true } = .werk ∧
    Werk.pruefe { gebiet := .bildendeKuenste, eigentuemlich := false } = .keinWerkNichtEigentuemlich := by
  decide

/-- Teil 2: Das Zitat aus dem Wanderführer (veröffentlicht, Auseinandersetzung, Umfang gerechtfertigt)
    ist nach § 42f Abs 1 zulässig; das bloß illustrierende Foto hat keinen Zitatzweck. -/
theorem rezension_zitat_wanderfuehrer :
    Nutzung.pruefeZitat ⟨true, true, true⟩ = .zulaessigAbs1 ∧
    Nutzung.pruefeZitat ⟨true, false, true⟩ = .keinZitatzweck := by
  decide

/-- Teil 3: Pauls Foto: verboten (§ 78 Abs 1), außer er hätte zugestimmt. -/
theorem pauls_foto :
    Bildnis.pruefe { oeffentlich := true, abgebildeterLebt := true, interessenAbgebildeterVerletzt := true } = .verboten ∧
    Bildnis.pruefe { oeffentlich := true, abgebildeterLebt := true, interessenAbgebildeterVerletzt := true, zustimmungDeckt := true } = .zugestimmt := by
  decide

/-- Lenas Angaben im Impressum: Name und E-Mail. -/
def lenasAngaben : List Informationspflichten.Angabe := [.namenOderFirma, .email]

/-- Teil 4: Der Blog ist eine Website. § 24 MedienG kennt für Websites kein Impressum (`none`), aber § 25 die
    Offenlegung: weil der Informationsgehalt meinungsbildend ist, mit Organen, Beteiligungen und
    Blattlinie. ECG § 5: Lena ist nicht im Firmenbuch, ohne Aufsicht und Berufsrecht, hat aber eine
    UID-Nummer (Werbeeinnahmen); es fehlen Anschrift, weiterer Kommunikationsweg und die UID-Nummer. -/
theorem impressum_und_offenlegung :
    Impressum.impressum .website = none ∧
    (Impressum.offenlegung .website true).map (·.contains .blattlinie) = some true ∧
    Informationspflichten.fehlend { hatUid := true } lenasAngaben
      = [.anschrift, .weitererKommunikationsweg, .uid] ∧
    Informationspflichten.erfuellt { hatUid := true } lenasAngaben true = false := by
  decide

/-- Karls Mitteilung: Tatsachenbehauptung auf der Website, prüfbar, nicht Meinung, er ist
    unmittelbar betroffen. -/
def karlsMitteilung : Gegendarstellung.Mitteilung :=
  { periodischesMedium := true, pruefbar := true, nichtBlossMeinung := true,
    nichtBlossAllgemeinBetroffen := true }

/-- Teil 5: Veröffentlichung am 31. Dezember 2026; Fristende 28. Februar 2027 (§ 902 Abs 2 ABGB, wie
    OGH 13 Os 127/95 zu § 8a Abs 2 MedienG). Karls Begehren, das am 1. März 2027 einlangt, ist nur unter
    der ausgewiesenen Annahme verspätet, dass ein Fristende am Sonntag nicht verschoben wird (§ 11 Abs 1
    Z 10; Annahme 2 des Moduls): Der 28. Februar 2027 ist ein Sonntag (`Grundlagen.Datum.wochentag` 6).
    Mit § 903 Satz 3 ABGB rückte das Ende auf Montag, 1. März 2027, und Karl wäre rechtzeitig. Ein
    Begehren, das am 28. Februar 2027 einlangt, ist rechtzeitig. Eine Website hat den Termin nach § 13
    Abs 1 Z 1 (fünfter Werktag). -/
theorem karl_gegendarstellung :
    Gegendarstellung.fristEnde ⟨2026, 12, 31⟩ = ⟨2027, 2, 28⟩ ∧
    Gegendarstellung.pruefe karlsMitteilung ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ []
      = .ausgeschlossen .verspaetet ∧
    Gegendarstellung.pruefe karlsMitteilung ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ [] = .anspruch ∧
    Datum.wochentag ⟨2027, 2, 28⟩ = 6 ∧
    Gegendarstellung.termin .taeglichOderStaendig 0 = .spaetestensFuenfterWerktag := by
  decide

end AustrianLawLean.Faelle.Wanderblog
