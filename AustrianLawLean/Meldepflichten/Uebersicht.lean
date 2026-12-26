import AustrianLawLean.MeldeG.Meldepflicht
import AustrianLawLean.MeldeG.Amtswege
import AustrianLawLean.KFG.Meldungen
import AustrianLawLean.FSG.Meldungen
import AustrianLawLean.ORFBeitrG.Meldung
import AustrianLawLean.AlVG.KontrollmeldungAuszahlung
import AustrianLawLean.AlVG.Ruhen
import AustrianLawLean.ASVG.Meldungen
import AustrianLawLean.PStG.Anzeige
import AustrianLawLean.PStG.Vornamen
import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.FLAG.Rueckforderung
import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto
import AustrianLawLean.KBGG.MitteilungBerichtigungRueckforderung
import AustrianLawLean.FamZeitbG.Anspruch
import AustrianLawLean.VKG.Meldungen
import AustrianLawLean.MSchG.Meldungen
import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.EFZG.Meldung
import AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung
import AustrianLawLean.StudFG.Meldung
import AustrianLawLean.PassG.Versagung
import AustrianLawLean.PassG.Meldung
import AustrianLawLean.WaffG.Meldungen
import AustrianLawLean.NAG.Meldungen
import AustrianLawLean.ABGB.Fund
import AustrianLawLean.BAO.Schenkungsmeldung
import AustrianLawLean.BAO.Anzeigen
import AustrianLawLean.GSVG.Meldung
import AustrianLawLean.VersVG.Anzeige
import AustrianLawLean.VersVG.Doppelversicherung
import AustrianLawLean.VersVG.Feuer
import AustrianLawLean.VersVG.Geschaedigter
import AustrianLawLean.VersVG.Hagel
import AustrianLawLean.VersVG.HaftpflichtMeldung
import AustrianLawLean.VersVG.Schiff
import AustrianLawLean.VersVG.Tier
import AustrianLawLean.VersVG.Transport
import AustrianLawLean.VersVG.Veraeusserung
import AustrianLawLean.MRG.Eintritt

/-!
# Meldepflichten im Überblick: die Zeilen der Übersichtsseite

Die Seite `meldepflichten.html` ordnet nach dem Ereignis (Umzug, Geburt, Heirat, Arbeit, Leistungen, Todesfall, Fund und
Verlust), wem was bis wann zu melden ist. Dieses Modul rechnet nichts neu: Jeder Satz wertet die Funktion des Gesetzesmoduls
an den Grenzen aus, auf die sich die Zelle „Bis wann“ stützt. Quellen mit Wortlaut und RIS-Nummer stehen in den
Gesetzesmodulen. Ohne Satz bleiben nur Zeilen, deren Inhalt ein RIS-Verweis ist (Abmeldung nach einem Tod).

## Befunde

* **Befund:** Die Zeile „Nebenwohnsitz wird Hauptwohnsitz“ rechnet mit dem Monatsende samt offener Verschiebung
  (`umzug_ummelden`); die Zeile zur Mietwohnung im Todesfall sagt, dass Schweigen zum Eintritt führt (`tod_miete`).

## Fristende am Wochenende oder Feiertag

Welche Regel gilt, hängt am Gesetz und ist hier nicht für jede Zeile entschieden: Für Erklärungen nach Privatrecht (etwa
an Arbeitgeber, Vermieter oder Versicherer) § 903 Satz 3 ABGB (Sonntag und Feiertag, nicht Samstag) und nach
Rechtsprechung Art 5 EuFrÜb (auch Samstag); für Fristen gegenüber Behörden in einem Verwaltungsverfahren § 33 Abs 2 AVG;
für Abgaben § 108 Abs 3 BAO. Ob eine Meldefrist darunter fällt, ist im Zweifel offen. Die Seite rät, am letzten Werktag
davor zu melden. Fristenden rechnen nur `umzug_ummelden`, `umzug_ams`, `arbeit_aenderung`, `arbeit_ausland`,
`familienbeihilfe_meldefrist`, `leistungen_pflegegeld`, `leistungen_kbg`, `fund_schenkung` und `tod_anzeige` mit dem Kalender
ihres Gesetzesmoduls.

## Nicht modelliert

* Die Zeilen ohne Satz (siehe oben) und die Seitentexte selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Meldepflichten quer über Gesetze (Übersichtsseite) | `umzug_anmelden`, `kind_anzeige`, `umzug_ummelden`, `tod_miete`

namespace AustrianLawLean.Meldepflichten.Uebersicht

open AustrianLawLean.Grundlagen (Meldefrist Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (tagNr kalender2026)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-! ## Umzug -/

/-- Anmelden: drei Tage ab Einzug (MeldeG § 3 Abs 1). -/
theorem umzug_anmelden :
    MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧
    MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet := by decide

/-- Abmelden: drei Tage davor oder danach (MeldeG § 4 Abs 1). -/
theorem umzug_abmelden :
    MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 - 3) = true ∧
    MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 3) = true ∧
    MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 4) = false := by decide

/-- Nebenwohnsitz wird Hauptwohnsitz oder umgekehrt: binnen eines Monats ummelden (MeldeG § 11 Abs 4). -/
theorem umzug_ummelden :
    MeldeG.Meldepflicht.ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ = .ja ∧
    MeldeG.Meldepflicht.ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein := by decide +kernel

/-- Unterkunftgeber: 14 Tage (MeldeG § 8 Abs 2). -/
theorem umzug_unterkunftgeber :
    MeldeG.Amtswege.unterkunftgeberFrist true false = some (.tage 14) := by decide

/-- Auto: eine Woche bei derselben Behörde mit anderer Behördenbezeichnung; andere Behörde: abmelden (KFG §§ 42, 43). -/
theorem umzug_auto :
    KFG.Meldungen.aenderungsFolge false false = .anzeigen (.wochen 1) ∧
    KFG.Meldungen.aenderungsFolge false true = .keine ∧
    KFG.Meldungen.aenderungsFolge true false = .abmelden := by decide

/-- ORF-Beitrag: unverzüglich, außer jemand anderer an der Adresse hat gemeldet (ORF-Beitrags-Gesetz § 9). -/
theorem umzug_orf :
    ORFBeitrG.Meldung.meldeFrist false = some .unverzueglich ∧ ORFBeitrG.Meldung.meldeFrist true = none := by decide

/-- AMS: Wohnungsänderung spätestens eine Woche nach dem Ereignis (AlVG § 50 Abs 1), Montag 7. 12. 2026 bis Montag 14. 12. -/
theorem umzug_ams :
    AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14 := by
  decide +kernel

/-- Versicherungsträger: neuer Wohnsitz binnen zwei Wochen (ASVG § 40 Abs 1). -/
theorem umzug_versicherung : ASVG.Meldungen.meldeFrist .sonstige .wohnsitz = .wochen 2 := by decide

/-! ## Kind -/

/-- Geburtsanzeige: eine Woche (PStG § 9 Abs 1). -/
theorem kind_anzeige : PStG.Anzeige.geburtsanzeigeEnde 100 = 100 + 7 := by decide

/-- Vornamen: 40 Tage, dann verständigt die Behörde das Pflegschaftsgericht (PStG § 13 Abs 3). -/
theorem kind_vornamen : PStG.Vornamen.vornamenFristTage = 40 := by decide

/-- Meldezettel des Kindes: drei Tage wie bei jeder Anmeldung (MeldeG § 3 Abs 1). -/
theorem kind_meldezettel :
    MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧
    MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet := by decide

/-- Familienbeihilfe: rückwirkend höchstens fünf Jahre, als 60 Monate (FLAG § 10 Abs 3). -/
theorem kind_familienbeihilfe : FLAG.Familienbeihilfe.ersterBezugsmonat 100 0 = 100 - 60 := by decide

/-- Kinderbetreuungsgeld: rückwirkend höchstens 182 Tage, frühestens ab Geburt oder Pflegeaufnahme (KBGG § 4 Abs 1, 2). -/
theorem kind_kbg :
    KBGG.PauschalesKinderbetreuungsgeldKonto.fruehesterBeginn (182 + 1) = 1 ∧
    KBGG.PauschalesKinderbetreuungsgeldKonto.fruehesterBeginn 182 = 0 := by decide

/-- Familienzeitbonus: 121 Tage ab der Geburt (FamZeitbG § 3 Abs 3). -/
theorem kind_familienzeit :
    FamZeitbG.Anspruch.antragRechtzeitig 121 = true ∧ FamZeitbG.Anspruch.antragRechtzeitig 122 = false := by decide

/-- Papamonat: drei Monate vorher ankündigen, Geburt unverzüglich, Antritt binnen einer Woche; bei Frühgeburt ohne
    Vorankündigung bleiben die beiden letzten (VKG § 1a Abs 3). -/
theorem kind_papamonat :
    VKG.Meldungen.frist .vorankuendigungPapamonat = .monate 3 ∧ VKG.Meldungen.frist .geburt = .unverzueglich ∧
    VKG.Meldungen.frist .antrittPapamonat = .wochen 1 ∧
    VKG.Meldungen.papamonatMitteilungen true = [.geburt, .antrittPapamonat] := by decide

/-- Karenz zum frühesten Zeitpunkt: Mutter bis zum Ende der Schutzfrist (8, bei Kaiserschnitt 12 Wochen), Vater acht Wochen
    (MSchG § 15 Abs 3, VKG § 2 Abs 5). -/
theorem kind_karenz :
    MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 5⟩ = true ∧
    MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 6⟩ = false ∧
    MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 2⟩ = true ∧
    MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 3⟩ = false ∧
    VKG.Meldungen.frist .karenz = .wochen 8 := by decide +kernel

/-- Karenz teilen oder verlängern: drei Monate vor dem Ende, bei kurzer Karenz nach der Schutzfrist bis zu deren Ende;
    Verlängerung drei, bei weniger als drei Monaten zwei Monate vor dem Ende; späterer Antritt drei Monate vorher
    (MSchG §§ 15 Abs 3, 15a Abs 3; VKG §§ 2 Abs 5, 3 Abs 3). -/
theorem kind_karenz_teilen :
    MSchG.Meldungen.teilungsFrist false 6 = .monateVorEnde 3 ∧ MSchG.Meldungen.teilungsFrist true 2 = .bisEndeSchutzfrist ∧
    VKG.Meldungen.teilungsFrist false 6 = .monateVorEnde 3 ∧ VKG.Meldungen.teilungsFrist true 2 = .bisEndeSchutzfrist ∧
    MSchG.Meldungen.verlaengerungVorlaufMonate 6 = 3 ∧ MSchG.Meldungen.verlaengerungVorlaufMonate 2 = 2 ∧
    VKG.Meldungen.verlaengerungVorlaufMonate 6 = 3 ∧ VKG.Meldungen.verlaengerungVorlaufMonate 2 = 2 ∧
    MSchG.Meldungen.spaeterAntrittVorlaufMonate false = some 3 ∧
    VKG.Meldungen.spaeterAntrittVorlaufMonate false = some 3 := by decide

/-! ## Heirat, Scheidung, Name -/

/-- In Österreich geändert: keine Frist für Sie; im Ausland: ein Monat (MeldeG § 11 Abs 1a, 2). -/
theorem heirat_melderegister :
    MeldeG.Amtswege.aenderungsFrist false = none ∧ MeldeG.Amtswege.aenderungsFrist true = some (.monate 1) := by decide

/-- Reiner Namenswechsel (dieselbe Behörde und Behördenbezeichnung): keine Anzeige (KFG § 42 Abs 1a). -/
theorem heirat_auto : KFG.Meldungen.aenderungsFolge false true = .keine := by decide

/-- Unrichtig gewordene Eintragung: Grund zur Entziehung des Passes (PassG § 15 Abs 2 Z 2). -/
theorem heirat_reisepass :
    PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ { eintragungUnrichtig := true }
      ⟨2027, 1, 1⟩ = true ∧
    PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ {} ⟨2027, 1, 1⟩ = false := by
  decide

/-- Familienbeihilfe: ein Monat ab Bekanntwerden (FLAG § 25); hier 4. 11. bis 4. 12. 2026. -/
theorem familienbeihilfe_meldefrist :
    FLAG.Rueckforderung.meldefristEnde kalender2026 ⟨2026, 11, 4⟩ = some (tagNr 2026 12 4) := by decide +kernel

/-- Witwen- oder Witwerpension und neue Ehe: zwei Wochen (ASVG § 40 Abs 1). -/
theorem heirat_pension : ASVG.Meldungen.meldeFrist .pension .bezug = .wochen 2 := by decide

/-! ## Arbeit und Krankheit -/

/-- Krankmeldung ohne Verzug; Säumnis kostet Entgelt für ihre Dauer (EFZG § 4 Abs 1, 4). -/
theorem arbeit_krankmeldung :
    EFZG.Meldung.meldeFrist = .unverzueglich ∧ EFZG.Krankenstand.entgeltTageNachSaeumnis 10 3 = 7 := by decide

/-- Schwangerschaft: sobald bekannt (MSchG § 3 Abs 4). -/
theorem arbeit_schwanger : MSchG.Meldungen.schwangerschaftsFrist = .unverzueglich := by decide

/-- Beginn der Achtwochenfrist: in der vierten Woche davor (MSchG § 3 Abs 4 Satz 2); Termin 10. 3. 2027, also 16. bis
    22. 12. 2026. -/
theorem arbeit_achtwochen :
    MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 16⟩ = true ∧
    MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 22⟩ = true ∧
    MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 15⟩ = false ∧
    MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 23⟩ = false := by
  decide +kernel

/-- Tätigkeit beim AMS-Bezug: unverzüglich; ohne Anzeige ist es nicht erfüllt (AlVG § 50 Abs 1 Satz 1). -/
theorem arbeit_zuverdienst :
    AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt false .ja = .nein ∧
    AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt true .ja = .ja := by decide

/-- Andere Änderungen beim AMS-Bezug: spätestens eine Woche (AlVG § 50 Abs 1 Satz 2). -/
theorem arbeit_aenderung :
    AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14 := by
  decide +kernel

/-- Auslandsaufenthalt: melden binnen einer Woche (AlVG § 50 Abs 1); das Ruhen wird nur auf Antrag und nur bis drei
    Monate nachgesehen (§ 16 Abs 3, für die Notstandshilfe § 38). -/
theorem arbeit_ausland :
    AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14 ∧
    AlVG.Ruhen.auslandNachsicht false .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .nein ∧
    AlVG.Ruhen.auslandNachsicht true .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja := by decide +kernel

/-- Selbständig werden: SVS (bei Pflichtversicherung) und Finanzamt, je binnen einem Monat (GSVG § 18 Abs 1,
    BAO §§ 120 Abs 2, 121). -/
theorem arbeit_selbstaendig :
    GSVG.Meldung.meldeFrist true false = some (.monate 1) ∧ BAO.Anzeigen.anzeigeFrist true false = some (.monate 1) := by
  decide

/-! ## Änderungen bei Leistungen -/

/-- Kinderbetreuungsgeld: zwei Wochen nach dem Ereignis (KBGG § 29). -/
theorem leistungen_kbg :
    KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 14) .ja = .ja ∧
    KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 15) .ja = .nein := by decide +kernel

/-- Pflegegeld: vier Wochen ab Kenntnis (BPGG § 10); Mittwoch 2. 12. 2026 bis Mittwoch 30. 12. -/
theorem leistungen_pflegegeld :
    BPGG.AnrechnungRuhenRueckforderung.anzeigeEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 30) := by
  decide +kernel

/-- Erwerbseinkommen bei Pension, Kranken- oder Wochengeld: sieben Tage; Waisen- und Knappschaftspension: zwei Wochen
    (ASVG § 40 Abs 1). -/
theorem leistungen_pension :
    ASVG.Meldungen.meldeFrist .pension .erwerb = .tage 7 ∧
    ASVG.Meldungen.meldeFrist .krankenWochenRehaWiedereingliederung .erwerb = .tage 7 ∧
    ASVG.Meldungen.meldeFrist .knappschaftOderWaisenpension .erwerb = .wochen 2 := by decide

/-- Ausgleichszulage: zwei Wochen, Erwerbseinkommen sieben Tage (ASVG § 298 Abs 1 mit § 40). -/
theorem leistungen_ausgleichszulage :
    ASVG.Meldungen.ausgleichszulageFrist .pension .bezug = .wochen 2 ∧
    ASVG.Meldungen.ausgleichszulageFrist .pension .erwerb = .tage 7 := by decide

/-- Studienbeihilfe: zwei Wochen ab Kenntnis (StudFG § 48 Abs 4). -/
theorem leistungen_studienbeihilfe : StudFG.Meldung.meldeFrist false false true = some (.wochen 2) := by decide



/-! ## Todesfall -/

/-- Todesanzeige: am folgenden Werktag (PStG § 28 Abs 1); ob der Samstag zählt, sagt das Gesetz nicht. -/
theorem tod_anzeige :
    PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoFr kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = true ∧
    PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoSa kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7)
      = false := by decide

/-- Waffen im Nachlass: unverzüglich (WaffG § 43 Abs 1). -/
theorem tod_waffen : WaffG.Meldungen.erbfallFrist true false false = some .unverzueglich := by decide

/-- Kind stirbt: Meldung binnen 31 Tagen, dann keine Rückforderung des Kinderbetreuungsgeldes (KBGG § 31 Abs 3a). -/
theorem tod_kind :
    KBGG.MitteilungBerichtigungRueckforderung.absehenTod .art5 (Grundlagen.Fristende.argKalender .nein)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 31) false = .abzusehen := by decide +kernel

/-- Auto eines Verstorbenen: die Vertretung des Nachlasses verständigt die Behörde; eine Frist nennt KFG § 43 Abs 6 nicht. -/
theorem tod_auto : KFG.Meldungen.todFrist = none := by decide

/-- Mietwohnung: Wer binnen 14 Tagen sagt, nicht fortzusetzen, tritt nicht ein; sonst tritt die berechtigte Person ein
    (MRG § 14 Abs 2). -/
theorem tod_miete :
    MRG.Eintritt.trittEin {} { verhaeltnis := .ehegatte, dringendesWohnbeduerfnis := .ja, verzichtetBinnen14Tagen := true }
      = .nein ∧
    MRG.Eintritt.trittEin {} { verhaeltnis := .ehegatte, dringendesWohnbeduerfnis := .ja } = .ja := by decide

/-! ## Fund, Schenkung, Verlust -/

/-- Fund: über zehn Euro (ABGB §§ 390, 391). -/
theorem fund_anzeige :
    ABGB.Fund.anzeigepflicht 1001 false false = true ∧ ABGB.Fund.anzeigepflicht 1000 false false = false := by decide

/-- Schenkung: drei Monate ab Erwerb, bei Zusammenrechnung ab dem Erwerb, der die Grenze erstmals übersteigt; Grenzen
    50 000 Euro (Angehörige) und 15 000 Euro (sonst) (BAO § 121a). -/
theorem fund_schenkung :
    BAO.Schenkungsmeldung.grenzeCent (.ehegatte false) = 5000000 ∧ BAO.Schenkungsmeldung.grenzeCent .sonstige = 1500000 ∧
    BAO.Schenkungsmeldung.fristEndeTag kalender2026 ⟨2026, 1, 15⟩ = tagNr 2026 4 15 ∧
    BAO.Schenkungsmeldung.fristBeginn BAO.Schenkungsmeldung.tochter2 = some ⟨2026, 10, 20⟩ := by decide +kernel

/-- Schadensfall: unverzüglich anzeigen (VersVG § 33 Abs 1). -/
theorem fund_schaden : VersVG.Anzeige.anzeigeFrist = .unverzueglich := by decide

/-- Zweite Versicherung für dasselbe: unverzüglich melden, mit Namen und Versicherungssumme des anderen (VersVG § 58). -/
theorem fund_doppelversicherung :
    VersVG.Doppelversicherung.richtigGemeldet true true true = true ∧
    VersVG.Doppelversicherung.richtigGemeldet false true true = false ∧
    VersVG.Doppelversicherung.richtigGemeldet true false true = false ∧
    VersVG.Doppelversicherung.richtigGemeldet true true false = false := by decide

/-- Verkauf einer versicherten Sache: unverzüglich melden. War die Meldung am 14. September fällig, ist der Schutz bei einem
    Schaden bis 14. Oktober sicher, danach kann er verloren gehen (VersVG § 71 Abs 1). Ware mit Transportversicherung muss niemand melden (§ 142), beim Tier endet der Vertrag (§ 128). -/
theorem fund_verkauf :
    VersVG.Veraeusserung.leistung { VersVG.Veraeusserung.vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 14⟩ } = some .voll ∧
    VersVG.Veraeusserung.leistung { VersVG.Veraeusserung.vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 15⟩ }
      = some .nichts ∧
    VersVG.Transport.mussMelden .verkauf = some false ∧ VersVG.Tier.vertragEndet .kauf false = .ja := by decide +kernel

/-- Brand am Montag, 5. Oktober: Absenden bis Donnerstag genügt, danach nur, wenn man früher nichts wusste (VersVG § 92 Abs 1). -/
theorem fund_brand :
    VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 8⟩ false = .ja ∧
    VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ false = .nein ∧
    VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ true = .ja := by decide +kernel

/-- Hagel am Montag, 6. Juli: Absenden bis Freitag genügt, danach nur, wenn man früher nichts wusste (VersVG § 110). -/
theorem fund_hagel :
    VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 10⟩ false = .ja ∧
    VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 13⟩ false = .nein ∧
    VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 13⟩ true = .ja := by decide +kernel

/-- Versichertes Tier: Tod und jede erhebliche Krankheit oder Verletzung melden, sobald man davon weiß (VersVG § 121). -/
theorem fund_tier :
    VersVG.Tier.mussMelden true true false = true ∧ VersVG.Tier.mussMelden true false true = true ∧
    VersVG.Tier.mussMelden true false false = false ∧ VersVG.Tier.mussMelden false true true = false := by decide

/-- Binnenschiff: einen erheblichen Unfall von Schiff oder Ladung melden, auch ohne eigenen Anspruch (VersVG § 146). -/
theorem fund_schiff :
    VersVG.Schiff.mussMelden true true false = true ∧ VersVG.Schiff.mussMelden true false false = false ∧
    VersVG.Schiff.mussMelden false true true = false := by decide

/-- Haftpflicht: Vorfall und Forderung je binnen einer Woche absenden, ein Verfahren unverzüglich (VersVG § 153). -/
theorem fund_haftpflicht :
    VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .vorfall ⟨2026, 10, 6⟩ ⟨2026, 10, 13⟩ false = .ja ∧
    VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .forderung ⟨2026, 10, 6⟩ ⟨2026, 10, 14⟩ false = .nein ∧
    VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .verfahren ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ false = .nein ∧
    VersVG.HaftpflichtMeldung.mussMelden .forderung [.vorfall] = .ja := by decide +kernel

/-- Geschädigt durch jemanden mit Pflichtversicherung: Die Forderung kommt binnen zwei Wochen an, eine Klage unverzüglich (VersVG § 158d). -/
theorem fund_geschaedigt :
    VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ ⟨2026, 10, 20⟩ false (.text true) = .ja ∧
    VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ ⟨2026, 10, 21⟩ false (.text true) = .offen ∧
    VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 21⟩ ⟨2026, 10, 21⟩ false (.text true) = .nein ∧
    VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ true ⟨2026, 10, 5⟩ ⟨2026, 10, 19⟩ ⟨2026, 10, 19⟩ false (.text true) = .nein ∧
    VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2010, 1, 1⟩ false ⟨2026, 10, 5⟩ ⟨2026, 10, 6⟩ ⟨2026, 10, 6⟩ true (.text true) = .nein := by decide +kernel

/-- Reisepass oder Personalausweis verloren oder gestohlen (PassG-DV § 3 Abs 2, § 15). -/
theorem fund_passverlust :
    PassG.Meldung.verlustSchritt false = .verlustBekanntgeben ∧
    PassG.Meldung.verlustSchritt true = .anzeigebestaetigungVorlegen := by decide

/-- Führerschein, Kennzeichen, wieder gefundener Reisepass (mit Entwertung des alten, wenn es schon einen neuen gibt),
    Aufenthaltstitel, Schusswaffe: jeweils unverzüglich. -/
theorem verlust_unverzueglich :
    FSG.Meldungen.verlustFrist = .unverzueglich ∧ KFG.Meldungen.verlustFrist = .unverzueglich ∧
    PassG.Meldung.wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ ⟨2027, 1, 1⟩ = some .unverzueglich ∧
    PassG.Meldung.vorlageZurEntwertung true = true ∧
    NAG.Meldungen.verlustFrist = .unverzueglich ∧ WaffG.Meldungen.verlustFrist = .unverzueglich := by decide

end AustrianLawLean.Meldepflichten.Uebersicht
