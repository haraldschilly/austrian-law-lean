import AustrianLawLean.PRG.Begriff
import AustrianLawLean.PRG.Preis
import AustrianLawLean.PRG.Ruecktritt
import AustrianLawLean.PRG.Gewaehrleistung
import AustrianLawLean.VersVG.Obliegenheit
import AustrianLawLean.VersVG.Praemienverzug
import AustrianLawLean.VersVG.Beendigung

/-!
# Fall 4.4: Der Urlaub auf Kreta und der Einbruch zu Hause

## Sachverhalt

Anna Berger bucht bei einem Reiseveranstalter für ihre Familie acht Tage Kreta: Flug und Hotel zu einem
Gesamtpreis von 2 400 Euro, den sie schon voll gezahlt hat. Der Vertrag erlaubt eine Preiserhöhung
wegen der Treibstoffkosten, nennt die
Berechnung und weist auf den Anspruch auf Preissenkung hin; als Entschädigungspauschale für einen
Rücktritt nennt er 25 Prozent des Preises. Achtzehn Tage vor Reisebeginn schreibt der Veranstalter, der
Preis steige wegen des Kerosins um 6 Prozent (144 Euro). Anna ist verärgert; außerdem streicht ihr
Arbeitgeber den Urlaub. Sie tritt zwölf Tage vor Reisebeginn zurück.

Annas Schwester hat dasselbe Paket gebucht und reist. Ihr Hotel ist an vier der acht Tage wegen einer
Baustelle neben dem Haus sehr laut. Sie teilt das dem Veranstalter nicht mit. Eine Minderung von
30 Prozent je betroffenem Tag hält sie für angemessen.

Zu Hause in Wien wird bei Anna im Februar 2027 eingebrochen. Ihre Haushaltsversicherung verlangt in den
Bedingungen, die ihr bei Vertragsabschluss zugegangen sind, ein zusätzliches Sicherheitsschloss
(Gefahrminderung). Anna hat es aus Nachlässigkeit nicht angebracht (leichte Fahrlässigkeit). Der
Einbrecher kam durch das Fenster, das Schloss hätte nichts geändert. Der Versicherer erfährt von der
Obliegenheitsverletzung am 1. März 2027 und kündigt am 22. März. Die Verhandlungen über die
Entschädigung sind am 10. März 2027 abgeschlossen; Anna will die Versicherung am 5. April 2027 kündigen
(für den Fall, dass der Vertrag dann noch besteht: Hat der Versicherer am 22. März nach § 6 Abs 1 VersVG
„ohne Einhaltung einer Kündigungsfrist“ gekündigt, ist er schon beendet; Teil 7 prüft nur Annas Frist.)
Außerdem hatte Anna die Folgeprämie nicht gezahlt; der Versicherer setzte ihr schriftlich eine
Zahlungsfrist von zehn Tagen mit Angabe der Rechtsfolgen. Der Einbruch geschah nach Ablauf dieser Frist.

Welche Rechte hat Anna aus der Reise, und zahlt die Versicherung?

## Was der Fall zeigt

Der Fall führt durch das Pauschalreisegesetz (PRG) und das Versicherungsvertragsgesetz (VersVG).

* **Pauschalreise:** Flug und Hotel zu einem Gesamtpreis sind eine Pauschalreise (§ 2 Abs 2 PRG); getrennt
  und ohne Zusammenstellung gebucht wären sie es nicht (`reise_ist_pauschalreise`).
* **Preiserhöhung:** Die Mitteilung achtzehn Tage vor Beginn kam zu spät (§ 8 Abs 2 Z 1 PRG: spätestens
  20 Tage); mit 25 Tagen wäre sie zulässig gewesen, mit 12 Prozent kämen die Rechte des § 9 PRG dazu
  (`preiserhoehung_zu_spaet`).
* **Rücktritt:** Anna kann jederzeit zurücktreten, schuldet aber die vereinbarte Pauschale; erstattet
  werden 1 800 Euro binnen 14 Tagen (§ 10 Abs 1 und 4 PRG, `ruecktritt_mit_pauschale`). Ohne die Umstände
  nach § 10 Abs 2 (eine Wertung des Einzelfalls) gäbe es kein kostenloses Rücktrittsrecht.
* **Preisminderung:** Vier von acht Tagen mit 30 Prozent gemindert vom Pauschalpreis: 360 Euro; die
  entgangene Urlaubsfreude kommt beim Schadenersatz bei erheblicher Vertragswidrigkeit dazu. Die
  unterlassene Mitteilung kann beim **Schadenersatz** als Mitverschulden angerechnet werden (§ 12 Abs 2
  Satz 3 PRG; so auch ErläutRV 1513 BlgNR XXV. GP zu § 11). Bei der **Preisminderung** nennt das Gesetz
  keine Kürzung, der EuGH aber schon: Sie kann berücksichtigt werden, soweit eine Meldung die Dauer der
  Vertragswidrigkeit hätte begrenzen können (EuGH 12. 1. 2023, C-396/21, Rn 40, zu Art 14 Abs 1 der Richtlinie
  (EU) 2015/2302; siehe Spannungen in `PRG.Gewaehrleistung`). Hätte Anna den Lärm gleich gemeldet und wäre er
  dann nach einem Tag abgestellt worden (drei vermeidbare Tage), blieben nach der tageweisen Rechnung des Modells (Lesart) 90 Euro; hätte die Meldung nichts
  geändert, bleiben 360 Euro (`laerm_preisminderung`).
* **Obliegenheit:** Die leicht fahrlässige Verletzung der Sicherungsobliegenheit (Gefahrminderung) hatte
  keinen Einfluss auf den Einbruch: keine Leistungsfreiheit (§ 6 Abs 2 VersVG). Hätte das Schloss den
  Einbruch erschwert, wäre die Leistungsfreiheit nur „soweit“ eingetreten (§ 6 Abs 1 Satz 3,
  `einbruch_obliegenheit`). Weil der Versicherer erst nach dem Einbruch von der Verletzung erfährt, gilt
  der Kündigungszwang nicht (OGH RS0080523, 7 Ob 33/09t): auch eine Kündigung erst am 12. April ändert
  daran nichts (`kenntnisErstNachFall`).
* **Folgeprämie:** Eine Zahlungsfrist von nur zehn Tagen ist keine wirksame Fristbestimmung (§ 39 Abs 1
  VersVG); die Leistungsfreiheit nach Abs 2 tritt nicht ein; mit 14 Tagen wäre sie eingetreten
  (`folgepraemie_zehn_tage`).
* **Kündigung nach dem Versicherungsfall:** Die Kündigung am 5. April 2027 liegt innerhalb eines Monats
  seit dem Abschluss der Verhandlungen (§ 96 Abs 2 VersVG); weil der Monat an einem Samstag endet, wäre auch
  der Zugang am Montag, 12. April, noch rechtzeitig (`kuendigung_nach_versicherungsfall`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
PRG § 2 (`NOR40192807`), § 8 (`NOR40192813`), § 10 (`NOR40192815`), § 11 (`NOR40192816`), § 12
(`NOR40192817`); VersVG § 6 (`NOR40138451`), § 38 (`NOR12037672`), § 39 (`NOR12037674`), § 96
(`NOR12037690`).

## Nicht modelliert

* Die Wirkung der Kündigung des Versicherers vom 22. März auf Annas
  eigene Kündigung (Teil 7 prüft nur deren Frist nach § 96 Abs 2); ob die Meldung den Lärm tatsächlich
  verkürzt hätte (Annahme: Parameter vermeidbareTage); eine Entscheidung des OGH dazu gibt es im RIS nicht.
* Ob die Umstände am Reiseziel (Ausbuchung) „unvermeidbare und außergewöhnliche Umstände“ nach § 10
  Abs 2 PRG sind; hier angenommen: nein.
* § 9 PRG (Rechte bei Preiserhöhung über 8 Prozent), die Höhe des Ersatzes der entgangenen Urlaubsfreude
  und des Mitverschuldens, die Insolvenzabsicherung.
* Die Höhe der Versicherungsleistung, die Beweislast für Einfluss und Verschulden (OGH RS0079993),
  Rücktritt vom Versicherungsvertrag (§ 5c VersVG, Fernabsatz) und die Kündigung wegen Prämienverzugs
  im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.4: PRG §§ 2, 8, 10, 11, 12; VersVG §§ 6, 39, 96 | `preiserhoehung_zu_spaet`, `einbruch_obliegenheit`, `folgepraemie_zehn_tage`

namespace AustrianLawLean.Faelle.UrlaubKreta

open AVG.Fristen

/-- Annas Reise: Flug und Hotel zu einem Gesamtpreis. -/
def reise : PRG.Begriff.Kombination :=
  { arten := [.befoerderung, .unterbringung], gesamtpreis := true }

/-- Teil 1: Flug und Hotel zu einem Gesamtpreis sind eine Pauschalreise; getrennt und ohne
    Zusammenstellung gebucht keines von beiden. Annahme am Ergebnis: Die Wertungen `erheblicherAnteil` und
    `wesentlichesMerkmal` (offen, Voreinstellung) spielen hier keine Rolle, weil keine touristische Leistung dabei ist und die
    Ausnahme des § 2 Abs 2 Z 2 PRG deshalb sicher nicht vorliegt (`einordnung_offen_beispiele`: Was feststeht, schlägt die
    offene Wertung). -/
theorem reise_ist_pauschalreise :
    PRG.Begriff.einordnung reise = .pauschalreise ∧
    PRG.Begriff.einordnung { arten := [.befoerderung, .unterbringung], separateVertraege := true }
      = .keinesDerBeiden := by
  decide

/-- Die vom Veranstalter angekündigte Preiserhöhung: 6 Prozent von 2 400 Euro. -/
def erhoehung (tage : Nat) (cent : Nat) : PRG.Preis.Preiserhoehung :=
  { preis := 240000, erhoehung := cent, imVertragVorgesehen := true,
    hinweisAufPreissenkung := true, berechnungImVertrag := true, tageVorBeginn := tage,
    mitteilungFormgerecht := true, grund := .treibstoff, unmittelbar := true }

/-- Teil 2: Achtzehn Tage vor Beginn ist zu spät (unzulässig); 25 Tage vorher wären 6 Prozent zulässig,
    12 Prozent (28 800 Cent) zulässig mit den Rechten nach § 9 PRG. -/
theorem preiserhoehung_zu_spaet :
    PRG.Preis.pruefe (erhoehung 18 14400) = .unzulaessig ∧
    PRG.Preis.pruefe (erhoehung 25 14400) = .zulaessig ∧
    PRG.Preis.pruefe (erhoehung 25 28800) = .zulaessigMitP9 := by
  decide

/-- Teil 3: Anna tritt ohne Grund zurück. Die Pauschale von 25 Prozent (60 000 Cent) wird verlangt, die
    Rückerstattung beträgt 180 000 Cent und ist binnen 14 Tagen fällig (Zugang am Tag 1000, Frist bis
    Tag 1014). Nur mit Wertungen nach Abs 2 wäre es kostenlos; hier ohne diese Umstände nicht. -/
theorem ruecktritt_mit_pauschale :
    PRG.Ruecktritt.entschaedigung 240000 (some 60000) true 0 0 = some 60000 ∧
    PRG.Ruecktritt.rueckerstattung .reisenderOhneGrund 240000 60000 = 180000 ∧
    PRG.Ruecktritt.erstattungsfrist 1000 = 1014 ∧
    PRG.Ruecktritt.abs2Erfuellt ⟨false, true⟩ = false := by
  decide

/-- Teil 4: Lärm an vier von acht Tagen, 30 Prozent: 36 000 Cent Preisminderung; Schadenersatz mit
    entgangener Urlaubsfreude (erheblich, kein Ausschlussgrund); die unterlassene Mitteilung kann beim
    Schadenersatz als Mitverschulden angerechnet werden. Bei der Preisminderung kann die unterlassene
    Mitteilung nach EuGH C-396/21 Rn 40 berücksichtigt werden; das Modell kürzt (Lesart) nur um die Tage, die eine Meldung erspart hätte: bei drei
    vermeidbaren Tagen 9 000 Cent, wenn die Meldung nichts begrenzt hätte, bleiben es 36 000 Cent. Angenommen: Der Mangel
    war weder einem unbeteiligten Dritten noch unvermeidbaren, außergewöhnlichen Umständen zuzurechnen (§ 12 Abs 3 Z 2 und 3
    PRG, beides Wertungen); bleiben sie offen, ist auch der Schadenersatz dem Grunde nach offen. -/
theorem laerm_preisminderung :
    PRG.Gewaehrleistung.preisminderung 240000 8 4 30 false = 36000 ∧
    PRG.Gewaehrleistung.preisminderungMitMitteilung 240000 8 4 30 false true 3 = 9000 ∧
    PRG.Gewaehrleistung.preisminderungMitMitteilung 240000 8 4 30 false true 0 = 36000 ∧
    PRG.Gewaehrleistung.ersatz
      { erheblich := true, wederVorhersehbarNochVermeidbar := .nein, unvermeidbarAussergewoehnlich := .nein }
      = .mitUrlaubsfreude ∧
    PRG.Gewaehrleistung.mitverschuldenAnrechenbar true = true := by
  decide

/-- Die Obliegenheitsverletzung: leicht fahrlässig, Gefahrminderung, Bedingungen zugegangen, Kenntnis
    am 1. März 2027, Kündigung am 22. März 2027; der Einbruch ging durch das Fenster. -/
def verletzung (einfluss : Bool) (kuendigung : Option Datum) (erstNachFall : Bool := true) : VersVG.Obliegenheit.Verletzung :=
  { zeitpunkt := .vorVersicherungsfall, verschulden := .leichteFahrlaessigkeit,
    zweck := { gefahrminderung := true }, einfluss := einfluss, kenntnis := ⟨2027, 3, 1⟩,
    kuendigung := kuendigung, kenntnisErstNachFall := erstNachFall }

/-- Teil 5: Ohne Einfluss auf den Einbruch keine Leistungsfreiheit (§ 6 Abs 2 VersVG). Hätte das
    Schloss den Einbruch erschwert (Einfluss), wäre bei Kündigung binnen eines Monats die Leistungsfreiheit
    auf das beschränkt, was darauf beruht; kündigt der Versicherer erst am 12. April (nach 42 Tagen),
    bleibt es dabei, weil er von der Verletzung erst nach dem Einbruch erfuhr (RS0080523); hätte er schon
    vorher davon gewusst, entfiele die Leistungsfreiheit ganz (§ 6 Abs 1 Satz 3). -/
theorem einbruch_obliegenheit :
    VersVG.Obliegenheit.folge (verletzung false (some ⟨2027, 3, 22⟩)) = .keineLeistungsfreiheit ∧
    VersVG.Obliegenheit.folge (verletzung true (some ⟨2027, 3, 22⟩)) = .soweitKausal ∧
    VersVG.Obliegenheit.folge (verletzung true (some ⟨2027, 4, 12⟩)) = .soweitKausal ∧
    VersVG.Obliegenheit.folge (verletzung true (some ⟨2027, 4, 12⟩) false) = .keineLeistungsfreiheit := by
  decide

/-- Teil 6: Zahlungsfrist von zehn Tagen: unwirksam, daher keine Leistungsfreiheit für den Einbruch (angenommen: Mahnung zugegangen am
    18. Jänner 2027, Einbruch am 22. Februar 2027); mit 14 Tagen wäre der Versicherer leistungsfrei gewesen, wenn Anna nicht
    unverschuldet an der Zahlung verhindert war und mehr als ein kleiner Rest offen war (§ 39a VersVG). -/
theorem folgepraemie_zehn_tage :
    let mahnung (tage : Nat) : VersVG.Praemienverzug.Fristbestimmung :=
      ⟨⟨2027, 1, 1⟩, true, tage, true, .richtig, ⟨2027, 1, 18⟩, none, false⟩
    VersVG.Praemienverzug.leistungsfreiFolge (mahnung 10) ⟨2027, 2, 22⟩ ⟨false, false⟩ = some .nein ∧
    VersVG.Praemienverzug.leistungsfreiFolge (mahnung 14) ⟨2027, 2, 22⟩ ⟨false, false⟩ = some .ja ∧
    VersVG.Praemienverzug.leistungsfreiFolge (mahnung 14) ⟨2027, 2, 22⟩ ⟨true, false⟩ = some .nein := by
  decide +kernel

/-- Teil 7 (nur falls der Vertrag noch besteht): Die Kündigung am 5. April 2027 liegt innerhalb eines Monats seit dem Abschluss der
    Verhandlungen am 10. März 2027. Der Monat endet am Samstag, 10. April; es genügt darum noch der Zugang am Montag, 12. April
    (§ 903 ABGB, Art 5 EuFrÜb), am 13. April wäre die Kündigung verspätet. -/
theorem kuendigung_nach_versicherungsfall :
    VersVG.Beendigung.kuendigungNachFallZulaessig ⟨2027, 3, 10⟩ ⟨2027, 4, 5⟩ = .ja ∧
    VersVG.Beendigung.kuendigungNachFallZulaessig ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = .ja ∧
    VersVG.Beendigung.kuendigungNachFallZulaessig ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Faelle.UrlaubKreta
