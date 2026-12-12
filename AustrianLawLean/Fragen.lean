import AustrianLawLean.Altersgrenzen
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.VerG.Statuten
import AustrianLawLean.ABGB.Eigentum
import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.ABGB.Erbunwuerdigkeit
import AustrianLawLean.ABGB.Schenkungsanrechnung
import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.BVG.Kompetenz
import AustrianLawLean.BVG.Verfassungsgesetz
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.FAGG.Verbraucherkauf
import AustrianLawLean.NRWO.Mandatsverteilung
import AustrianLawLean.NRWO.Wahlrecht
import AustrianLawLean.StGB.Delikte
import AustrianLawLean.Faelle.Prothese
import AustrianLawLean.Jugendschutz
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.StVO.Alkohol
import AustrianLawLean.StVO.Geschwindigkeit
import AustrianLawLean.StVO.Vorrang
import AustrianLawLean.KFG.Begutachtung

/-!
# Fragen an das Gesetz

Eine Frage an das Gesetz wird zu einer Aussage in Lean. Ist die Antwort „ja“, steht hier ein Beweis
der Aussage, ist sie „nein“, ein Beweis ihrer Verneinung. Lean prüft jeden Beweis; eine falsche
Antwort würde den Build scheitern lassen.

Konkrete Fragen („meine Tochter ist am Wahltag 16“) rechnet Lean mit `decide` einfach aus.
Allgemeine Fragen („kann *irgendjemand* …“) brauchen einen echten Beweis, meist mit einem Satz aus
dem jeweiligen Modul.

Die Antworten gelten **im Modell**, nicht unbedingt im echten Recht: Was ein Modul nicht modelliert,
steht in dessen Dateikopf. Keine Rechtsauskunft. Siehe README.

Diese Datei ist die Quelle der Beispiele auf der Webseite.
-/

namespace AustrianLawLean.Fragen

/-! ## Wahlrecht -/

open NRWO.Wahlrecht in
/-- **Frage:** Meine Tochter ist österreichische Staatsbürgerin und am Tag der Nationalratswahl
    16 Jahre alt. Ein Gericht hat sie nicht vom Wahlrecht ausgeschlossen. Darf sie wählen?
    **Antwort:** Ja. -/
theorem tochter_16_darf_waehlen :
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 16, ausgeschlossen := false }
      = true := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Darf sie bei dieser Wahl auch für den Nationalrat kandidieren?
    **Antwort:** Nein, wählbar ist man erst mit 18 (Art 26 Abs 4 B-VG). -/
theorem tochter_16_darf_nicht_kandidieren :
    waehlbar { staatsbuergerAmStichtag := true, alterAmWahltag := 16, ausgeschlossen := false }
      = false := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Mein Sohn wird am Tag *nach* der Wahl 16. Darf er wählen?
    **Antwort:** Nein. Es zählt das Alter am Wahltag, und da ist er noch 15. -/
theorem sohn_wird_erst_danach_16 :
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 15, ausgeschlossen := false }
      = false := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Ich bin 40 und Österreicher. Darf ich wählen?
    **Antwort:** Das hängt von etwas ab, das das Modell nicht weiß: ob ein Gericht mich vom
    Wahlrecht ausgeschlossen hat (§ 22 NRWO, eine Ermessensentscheidung). Beide Fälle sind möglich,
    und genau dieser Umstand entscheidet. -/
theorem vierzig_haengt_vom_ausschluss_ab :
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 40, ausgeschlossen := false }
      = true ∧
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 40, ausgeschlossen := true }
      = false := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Kann jemand in den Nationalrat gewählt werden, der selbst nicht wählen darf?
    **Antwort:** Nein, für keine Person. Das ist keine Rechnung mehr, sondern ein Beweis über alle
    denkbaren Personen. -/
theorem niemand_waehlbar_ohne_wahlrecht :
    ¬ ∃ p : Person, waehlbar p = true ∧ wahlberechtigt p = false := by
  rintro ⟨p, hw, hb⟩
  have := waehlbar_dann_wahlberechtigt p hw
  simp_all

/-! ## Eigentum -/

/-- Die Beteiligten im Beispiel. -/
inductive Beteiligte
  | ich
  | dieb
  | haendler
  | eigentuemerin
  deriving DecidableEq, Repr

/-- Die Sache im Beispiel. -/
inductive Ding
  | fahrrad
  deriving DecidableEq, Repr

/-- Vorher gehört das Fahrrad der Eigentümerin. -/
def vorher : ABGB.Eigentum.Zustand Beteiligte Ding := fun _ => .eigentuemerin

/-- Ich kaufe das Fahrrad redlich und gegen Geld, mit Kaufvertrag und Übergabe, von `von` in der
    Situation `umstand`. -/
def kauf (von : Beteiligte) (umstand : ABGB.Eigentum.Umstand) : ABGB.Eigentum.Erwerb Beteiligte Ding :=
  { von, an := .ich, sache := .fahrrad, titel := true, modus := true, redlich := true,
    entgelt := true, umstand }

/-- **Frage:** Ich habe einem Dieb ein gestohlenes Fahrrad abgekauft. Ich wusste nichts davon und
    habe dafür bezahlt. Gehört es jetzt mir?
    **Antwort:** Nein, es gehört weiter der Eigentümerin. Der Kauf vom Dieb fällt unter keinen Fall
    des § 367 ABGB. -/
theorem vom_dieb_gekauft :
    ABGB.Eigentum.anwenden vorher (kauf .dieb .sonstig) .fahrrad = .eigentuemerin := by
  decide

/-- **Frage:** Und wenn ich es redlich und gegen Geld bei einem Händler im gewöhnlichen
    Geschäftsbetrieb gekauft habe, dem es auch nicht gehörte?
    **Antwort:** Ja, dann gehört es mir (§ 367 Abs 1 ABGB). -/
theorem beim_haendler_gekauft :
    ABGB.Eigentum.anwenden vorher (kauf .haendler .unternehmer) .fahrrad = .ich := by
  decide

/-! ## Verfassungsgesetze -/

/-- **Frage:** Alle 183 Abgeordneten sind anwesend, 120 stimmen mit Ja, 63 mit Nein. Ist das
    Verfassungsgesetz beschlossen?
    **Antwort:** Nein. Zwei Drittel von 183 abgegebenen Stimmen sind 122. -/
theorem verfassungsgesetz_120_zu_63 : ¬ BVG.Verfassungsgesetz.beschlossen 183 120 63 := by
  decide

/-- **Frage:** Und mit 122 zu 61?
    **Antwort:** Ja. -/
theorem verfassungsgesetz_122_zu_61 : BVG.Verfassungsgesetz.beschlossen 183 122 61 := by
  decide

/-! ## Jugendschutz -/

open Grundlagen WrJSchG Jugendschutz in
/-- **Frage:** Mein Sohn ist 16 und wir wohnen in Wien. Darf er im Supermarkt Bier kaufen?
    **Antwort:** Ja. Bier und Wein sind in Wien ab 16 erlaubt (§ 11a WrJSchG 2002). -/
theorem wien_16_bier : darf .wien 16 .bierWein .erwerben Ort.strasse = some true := by
  decide

open Grundlagen WrJSchG Jugendschutz in
/-- **Frage:** Und eine Flasche Wodka?
    **Antwort:** Nein. Getränke mit gebranntem Alkohol erst ab 18, und auch verkaufen darf man sie
    ihm nicht. -/
theorem wien_16_wodka :
    darf .wien 16 .spirituose .erwerben Ort.strasse = some false ∧
      darfAbgeben .wien 16 .spirituose Ort.strasse = some false := by
  decide

open Grundlagen WrJSchG Jugendschutz in
/-- **Frage:** Darf ich meiner 15-jährigen Tochter zu Hause ein Glas Wein geben?
    **Antwort:** Ja, das Wiener Jugendschutzgesetz verbietet Alkohol nur an allgemein zugänglichen
    Orten, in öffentlichen Einrichtungen, bei öffentlichen Veranstaltungen und (das Trinken) in
    Schulen. Offen bleibt nur die Generalklausel des § 7 (Gefahr der Verwahrlosung), eine Wertung. -/
theorem wien_15_wein_zu_hause :
    darfAbgeben .wien 15 .bierWein Ort.privat = some true ∧
      darf .wien 15 .bierWein .konsumieren Ort.privat = some true := by
  decide

open Grundlagen WrJSchG Jugendschutz in
/-- **Frage:** Mein Sohn ist 13. Darf er um 23:30 allein und ohne besonderen Grund auf der Straße
    sein?
    **Antwort:** Nein. Bis 14 nur von 5 bis 23 Uhr, sonst nur mit Begleitperson oder mit einem
    rechtfertigenden Grund wie dem Heimweg (§ 8 WrJSchG 2002). -/
theorem wien_13_um_2330 :
    aufenthaltErlaubt .wien
      { alter := 13, ort := Ort.strasse, zeit := Uhrzeit.um 23 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false := by
  decide

open Grundlagen WrJSchG Jugendschutz in
/-- **Frage:** Und wenn er auf dem Heimweg ist?
    **Antwort:** Ja, der Heimweg ist ein rechtfertigender Grund. -/
theorem wien_13_heimweg :
    aufenthaltErlaubt .wien
      { alter := 13, ort := Ort.strasse, zeit := Uhrzeit.um 23 30, begleitung := none,
        rechtfertigenderGrund := true, behoerdlichBeschraenkt := false } = some true := by
  decide

open Grundlagen WrJSchG Jugendschutz in
/-- **Frage:** Meine Tochter ist 15. Darf sie um 0:30 allein unterwegs sein?
    **Antwort:** Ja. Von 14 bis 16 gilt die Zeit von 5 bis 1 Uhr. -/
theorem wien_15_um_0030 :
    aufenthaltErlaubt .wien
      { alter := 15, ort := Ort.strasse, zeit := Uhrzeit.um 0 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some true := by
  decide

open Grundlagen WrJSchG Jugendschutz in
/-- **Frage:** Ein 13-Jähriger kauft in Wien Zigaretten. Kann er dafür bestraft werden?
    **Antwort:** Nein. Verboten ist es ihm, aber strafbar ist erst, wer 14 ist (§ 4 Abs 1 VStG). -/
theorem wien_13_zigaretten_keine_strafe :
    darf .wien 13 .nikotin .erwerben Ort.strasse = some false ∧
      strafen .wien
        { alter := 13, gewinnabsicht := false, erziehungsberechtigtOderBegleitperson := false }
        = some [] := by
  decide

open WrJSchG in
/-- **Frage:** Darf ein Geschäft einem 15-Jährigen ein Computerspiel mit PEGI 16 verkaufen?
    **Antwort:** Nein (§ 10 Abs 3 WrJSchG 2002), auch wenn das Spiel nicht jugendgefährdend ist. -/
theorem wien_15_pegi_16 :
    Medium.abgabeErlaubt
      { gefaehrdend := false, computerspiel := true, pegi := some 16, lehrprogramm := false }
      15 true = false := by
  decide

open Grundlagen Jugendschutz in
/-- **Frage:** Mein Sohn ist 16. Darf er in Tirol Bier kaufen — und gilt das in ganz Österreich?
    **Antwort:** Ja, in Tirol (§ 18 Abs 2 und 3 TJG) und bei den Grund-Altersgrenzen im öffentlichen
    Raum in allen neun Bundesländern gleich: Bier und Wein ab 16, Spirituosen und Tabak ab 18.
    (Einzelne Länder kennen daneben Sonderregeln wie Kärntens 0,5-Promille-Grenze oder
    Rauschverbote in Salzburg und der Steiermark.) -/
theorem tirol_und_ganz_oesterreich_16_bier :
    darf .tirol 16 .bierWein .erwerben Ort.strasse = some true ∧
    ∀ l : Bundesland, darf l 16 .bierWein .erwerben Ort.strasse = some true :=
  ⟨by decide, fun l => by cases l <;> decide⟩

open Grundlagen Jugendschutz in
/-- **Frage:** Macht das Bundesland einen Unterschied, wenn ich meiner 15-jährigen Tochter zu Hause
    ein Glas Wein gebe?
    **Antwort:** Ja. In Wien, Niederösterreich und dem Burgenland beschränkt das Jugendschutzgesetz
    das Alkoholverbot ausdrücklich auf öffentliche Orte und Veranstaltungen — zu Hause greift es
    nicht. In den übrigen sechs Bundesländern enthält das Gesetz keine solche Ortsbeschränkung; nach
    dem Wortlaut ist es dort auch privat verboten. -/
theorem wein_zu_hause_bundesland_unterschied (land : Bundesland) :
    darfAbgeben land 15 .bierWein Ort.privat = some (istOstregion land) :=
  (privat_ostregion_vs_rest land).2.1

open Grundlagen Jugendschutz in
/-- **Frage:** Mein Kind ist 11 Jahre alt und um 21:30 allein auf der Straße. In welchem Bundesland
    ist das verboten?
    **Antwort:** Nur in Salzburg (§ 24 Abs 1 lit a S.JG): Dort gelten unter 12-Jährige als eigene
    Altersgruppe mit Ausgehzeit nur bis 21 Uhr. In allen anderen acht Ländern ist 21:30 noch erlaubt. -/
theorem elf_um_2130_nur_salzburg (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 11, ort := Ort.strasse, zeit := Uhrzeit.um 21 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false ↔
      land = .salzburg :=
  salzburg_einziges_land_ab_21_uhr land

open Grundlagen Jugendschutz in
/-- **Frage:** Meine Tochter ist 15 und um 0:30 allein auf der Straße. In welchem Bundesland ist
    das verboten?
    **Antwort:** Nur in Oberösterreich (§ 5 Abs 1 Z 1 lit b Oö. JSchG 2001): Dort endet die
    Ausgehzeit für 14- bis 15-Jährige um 24 Uhr, in den anderen acht Bundesländern erst um 1 Uhr. -/
theorem fuenfzehn_um_0030_nur_ooe (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 15, ort := Ort.strasse, zeit := Uhrzeit.um 0 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false ↔
      land = .oberoesterreich :=
  oberoesterreich_einziges_land_15_um_0030 land

open WrJSchG Jugendschutz in
/-- **Frage:** Weiß das Modell auch schon die Strafrahmen für Jugendschutzverstöße in Tirol?
    **Antwort:** Nein. Für die acht Länder außerhalb Wiens sind bisher Ausgehzeiten, Alkohol und Tabak
    im Querschnitt erfasst; bei den Strafen antwortet das Modell dort weiter mit `none`. -/
theorem strafen_tirol_noch_offen :
    strafen .tirol
      { alter := 16, gewinnabsicht := false, erziehungsberechtigtOderBegleitperson := false }
      = none := by
  decide

/-! ## Wohnungseigentum -/

/-- **Frage:** In unserem Haus gibt es 10 gleich große Wohnungen. Bei einer Abstimmung stimmen 4
    Eigentümer mit Ja, einer mit Nein, die übrigen 5 stimmen nicht ab. Ist der Beschluss gefasst?
    **Antwort:** Ja, über den zweiten Weg des § 24 Abs 4 WEG 2002: 4 von 5 abgegebenen Stimmen sind
    mehr als zwei Drittel, und 4 von 10 Anteilen sind mehr als ein Drittel aller Anteile. -/
theorem weg_vier_von_zehn : WEG.Beschluss.beschlossen 10 4 1 = true := by
  decide

/-- **Frage:** Ich bin gegen den Antrag. Reicht es, nicht abzustimmen?
    **Antwort:** Nein. Hätten die 5, die nicht abgestimmt haben, mit Nein gestimmt, wäre der Antrag
    abgelehnt: 4 von 10 Anteilen sind weder die Mehrheit aller Anteile noch zwei Drittel der
    abgegebenen Stimmen. -/
theorem weg_nicht_abstimmen_reicht_nicht :
    WEG.Beschluss.beschlossen 10 4 1 = true ∧ WEG.Beschluss.beschlossen 10 4 6 = false := by
  decide

/-- **Frage:** Kann der Nationalrat ein Verfassungsgesetz mit einer einzigen Ja-Stimme beschließen,
    wenn 92 Abgeordnete anwesend sind und alle anderen Anwesenden nicht abstimmen?
    **Antwort:** Ja, im Modell des Art 44 Abs 1 B-VG: Es verlangt die Anwesenheit der Hälfte und zwei
    Drittel der *abgegebenen* Stimmen, aber keine Mindestzahl an Ja-Stimmen. Ob sich Anwesende der
    Stimme enthalten können, regelt nicht das B-VG; die Geschäftsordnung des Nationalrates ist nicht
    modelliert. Das WEG schließt den entsprechenden Fall ausdrücklich aus (ein Drittel aller Anteile). -/
theorem verfassungsgesetz_eine_stimme :
    BVG.Verfassungsgesetz.beschlossen 92 1 0 ∧ WEG.Beschluss.beschlossen 183 1 0 = false := by
  decide

/-! ## Einkommensteuer -/

/-- **Frage:** Beträgt die Tarifsteuer nach § 33 Abs 1 EStG für ein Einkommen von 30 000 Euro im
    Jahr 2026 mehr als 4 000 Euro?
    **Antwort:** Ja, sie beträgt 4 093 Euro. (Nur der Tarif: Absetzbeträge sind nicht abgezogen,
    und das Einkommen ist nicht dasselbe wie das Bruttogehalt.) -/
theorem tarifsteuer_30000 : EStG.Tarif.festgesetzt EStG.Tarif.tarif2026 3000000 > 4000 := by
  decide

/-- **Frage:** Kann mehr Einkommen weniger netto bedeuten?
    **Antwort:** Ja, aber nur wegen der Rundung auf volle Euro (§ 39 Abs 3 EStG): ein Cent mehr
    Einkommen kann 99 Cent weniger netto bedeuten. -/
theorem mehr_einkommen_weniger_netto :
    ∃ x y, x < y ∧ EStG.Tarif.netto EStG.Tarif.tarif2026 y < EStG.Tarif.netto EStG.Tarif.tarif2026 x :=
  ⟨1354149, 1354150, by decide, by have := EStG.Tarif.ein_cent_mehr; omega⟩

/-- **Frage:** Kann mehr Einkommen einen Euro oder mehr netto kosten, in irgendeinem Jahr, bei
    irgendeinem Einkommen?
    **Antwort:** Nein, für jeden Tarif dieser Form. -/
theorem nie_ein_euro_weniger :
    ¬ ∃ (t : EStG.Tarif.Tarif) (x y : Nat), x ≤ y ∧ EStG.Tarif.netto t y + 100 ≤ EStG.Tarif.netto t x := by
  rintro ⟨t, x, y, h, hn⟩
  have := EStG.Tarif.rundung_kostet_weniger_als_einen_euro t h
  omega

/-- **Frage:** Macht die gesetzliche Reihenfolge der Absetzbeträge in § 33 Abs 2 EStG (erst
    Familienbonus Plus, dann Alleinverdiener- oder Verkehrsabsetzbetrag) tatsächlich einen
    Unterschied?
    **Antwort:** Ja, und sie ist immer mindestens so günstig wie die umgekehrte Reihenfolge. Weil
    der Familienbonus Plus nicht negativ werden kann, die übrigen Absetzbeträge aber schon, rettet
    die Reihenfolge bei 1 500 € Tarifsteuer, 2 000,16 € Familienbonus Plus und 612 €
    Alleinverdienerabsetzbetrag volle 612 € Negativsteuer. -/
theorem estg_reihenfolge_absetzbetraege (t f u : Nat) :
    EStG.Absetzbetraege.steuerNachAbsetzbetraegen t f u ≤
      EStG.Absetzbetraege.steuerUmgekehrteReihenfolge t f u ∧
    EStG.Absetzbetraege.steuerNachAbsetzbetraegen 150000
      (EStG.Absetzbetraege.fbpJahrAnteilCent false .ganz)
      (100 * EStG.Absetzbetraege.betraege2026.avab1) = -61200 :=
  ⟨EStG.Absetzbetraege.gesetzliche_reihenfolge_nie_schlechter t f u,
   EStG.Absetzbetraege.reihenfolge_spart_volles_avab.1⟩

/-- **Frage:** Ein Ehepaar hat ein 6-jähriges Kind; ein Partner hat 0 € Tarifsteuer (ohne
    Kindermehrbetrags-Ausgleich nach Abs 7), der andere 4 000 € Tarifsteuer. Kann der
    Alleinverdiener ab 2027 weiterhin 100 % des Familienbonus Plus (2 000,16 €) beanspruchen?
    **Antwort:** Nein. Ab 1. Jänner 2027 (§ 33 Abs 3a Z 2 lit b EStG, NOR40279911) ist 100 % / 0 %
    bei zwei Anspruchsberechtigten nur noch möglich, solange ein Kind unter 4 Jahren oder mit
    erhöhter Familienbeihilfe vorhanden ist. Sonst sind höchstens 75 % (1 500,12 €) möglich —
    die gemeinsame FBP-Entlastung sinkt um 500,04 €. -/
theorem fbp_2027_einverdiener_verlust :
    EStG.Absetzbetraege.aufteilungZulaessig2026 false .ganz .null = true ∧
    EStG.Absetzbetraege.aufteilungZulaessig2027 false false .ganz .null = false ∧
    (min 400000 (EStG.Absetzbetraege.fbpJahrAnteilCent false .ganz) +
     min 0 (EStG.Absetzbetraege.fbpJahrAnteilCent false .null)) -
    (min 400000 (EStG.Absetzbetraege.fbpJahrAnteilCent false .dreiViertel) +
     min 0 (EStG.Absetzbetraege.fbpJahrAnteilCent false .einViertel)) = 50004 :=
  ⟨EStG.Absetzbetraege.ab2027_verlust_einverdiener_paar.1,
   EStG.Absetzbetraege.ab2027_verlust_einverdiener_paar.2.1,
   EStG.Absetzbetraege.ab2027_verlust_einverdiener_paar.2.2.2⟩

/-- **Frage:** Ich habe im Kalenderjahr genau sechs Monate mit meinem Partner zusammengelebt und
    genau sechs Monate allein mit unserem Kind. Steht mir der Alleinverdiener- oder der
    Alleinerzieherabsetzbetrag zu?
    **Antwort:** Keiner von beiden. § 33 Abs 4 Z 1 und Z 2 EStG verlangen jeweils *mehr als* sechs
    Monate (in bzw. außerhalb einer Partnerschaft). -/
theorem genau_sechs_monate_kein_avab_oder_aeab (kinder partnerEink : Nat) :
    EStG.Absetzbetraege.avabAnspruch EStG.Absetzbetraege.betraege2026 kinder 6 partnerEink = false ∧
    EStG.Absetzbetraege.aeabAnspruch kinder 6 = false :=
  EStG.Absetzbetraege.sechs_monate_weder_avab_noch_aeab EStG.Absetzbetraege.betraege2026 kinder partnerEink

/-- **Frage:** Kann die effektive Grenzbelastung bei normalem Einkommen wegen des Einschleifens
    eines Absetzbetrages höher sein als der 55-%-Spitzensatz für Millionäre?
    **Antwort:** Ja. Bei Pendlern schmilzt 2026 zwischen 15 069 € und 16 056 € Einkommen (+987 €)
    der erhöhte Verkehrsabsetzbetrag um 357 € ab; zusammen mit 20 % Tarifsteuer (197,40 €) ergibt
    das 554,40 € Mehrbelastung auf 987 € Mehreinkommen (~56,2 % > 55 %). -/
theorem pendler_einschleifen_ueber_55_prozent :
    let x1 := 100 * EStG.Absetzbetraege.betraege2026.vabErhoehtUnter
    let x2 := 100 * EStG.Absetzbetraege.betraege2026.vabErhoehtOber
    let deltaEink := x2 - x1
    let deltaSteuer :=
      (EStG.Tarif.steuerGenau EStG.Tarif.tarif2026 x2 - EStG.Tarif.steuerGenau EStG.Tarif.tarif2026 x1) / 100 +
      (EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2026 true true x1 -
       EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2026 true true x2)
    55 * deltaEink < 100 * deltaSteuer :=
  EStG.Absetzbetraege.erhoehter_vab_grenzbelastung_ueber_55.2.2.1

/-! ## Altersgrenzen im Bundesrecht -/

open Grundlagen in
/-- **Frage:** Ich bin am 29. Februar 2008 geboren. Wann werde ich im Nicht-Schaltjahr 2026
    volljährig — am 28. Februar oder erst am 1. März?
    **Antwort:** Am 28. Februar 2026. Fehlt der entsprechende Tag im letzten Monat, fällt das
    Fristende nach § 902 Abs 2 ABGB auf den letzten Tag dieses Monats. Am 27. Februar ist man noch 17,
    am 28. Februar schon 18. -/
theorem schaltjahr_volljaehrig_28_februar :
    Datum.lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 27⟩ = 17 ∧
    Datum.lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ = 18 := by
  decide

open Grundlagen in
/-- **Frage:** Ein Jugendlicher begeht genau an seinem 14. Geburtstag eine gerichtlich strafbare
    Handlung. Ist er nach dem JGG schon strafmündig?
    **Antwort:** Nein. Nach ständiger Rechtsprechung des OGH (RS0103987) beginnt die Strafmündigkeit
    erst mit Ablauf des 14. Geburtstages — also am Tag danach. -/
theorem strafmuendig_erst_tag_nach_14_geburtstag :
    JGG.Strafmuendigkeit.strafmuendigAmTag ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = false ∧
    JGG.Strafmuendigkeit.strafmuendigAmTag ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ = true := by
  decide

open Grundlagen in
/-- **Frage:** Ein Jugendlicher begeht genau an seinem 14. Geburtstag eine Verwaltungsübertretung.
    Ist er nach § 4 Abs 1 VStG schon strafbar?
    **Antwort:** Nein. Nach VwGH 84/03/0354 (Rechtssatz) tritt die Strafmündigkeit erst am Tag nach
    dem 14. Geburtstag ein. -/
theorem verwaltungsstrafmuendig_erst_tag_nach_14_geburtstag :
    WrJSchG.strafmuendigAmTag ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = false ∧
    WrJSchG.strafmuendigAmTag ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ = true := by
  decide

/-- **Frage:** Kann eine 16-Jährige in Österreich heiraten, wenn ihre Eltern und ein Gericht
    zustimmen?
    **Antwort:** Nein. Seit 1. August 2025 verlangt § 1 EheG ausnahmslos Volljährigkeit (ab 18) und
    Entscheidungsfähigkeit. -/
theorem sechzehn_keine_ehe : EheG.Ehefaehigkeit.ehefaehig 16 true = false := by
  decide

/-- **Frage:** Darf ein 16-Jähriger ein eigenhändiges Testament schreiben?
    **Antwort:** Nein. Mündige Minderjährige (14 bis 17) können außerhalb eines Notfalls (§ 584) nur
    mündlich vor einem Notar testieren (§ 569 ABGB). -/
theorem sechzehn_kein_eigenhaendiges_testament :
    ABGB.Testierfaehigkeit.Testament.wirksam ⟨16, true, .eigenhaendig, false, false⟩ = false ∧
    ABGB.Testierfaehigkeit.Testament.wirksam ⟨16, true, .muendlichNotar, true, false⟩ = true := by
  decide

/-- **Frage:** Mein Sohn ist 15, hat aber die neunjährige Schulpflicht noch nicht beendet. Darf er
    regulär als Jugendlicher arbeiten?
    **Antwort:** Nein. Nach § 2 Abs 1 Z 2 KJBG gilt er bis zur Beendigung der Schulpflicht weiter als
    Kind, selbst wenn er das 15. Lebensjahr schon vollendet hat. -/
theorem fuenfzehn_in_schulpflicht_noch_kind :
    KJBG.Altersgrenzen.status 15 false = .kind := by
  decide

/-- **Frage:** Ist mit der Volljährigkeit (18 Jahre) jede Altersgrenze im modellierten Bundesrecht
    erreicht?
    **Antwort:** Nein. Auch nach dem 18. Geburtstag gelten noch Grenzen mit 20 (Klasse A mit Vorbesitz
    A2), 21 (Ende des Status „junger Erwachsener“ im JGG, C/CE, D1, dreirädrige Klasse A über 15 kW)
    und 24 (Klasse A direkt, D/DE). Erst ab 24 sind alle modellierten Bundesgrenzen erreicht. -/
theorem mit_18_nicht_alles_aber_mit_24 :
    Altersgrenzen.erreicht .fuehrerscheinC 18 = false ∧
    Altersgrenzen.erreicht .fuehrerscheinD 21 = false ∧
    ∀ s : Altersgrenzen.Stellung, Altersgrenzen.erreicht s 24 = true :=
  ⟨by decide, by decide, fun s => Altersgrenzen.mit_24_alles_erreicht s 24 (Nat.le_refl 24)⟩

/-! ## Vereinsrecht und Statutenprüfung -/

/-- **Frage:** Kann ein österreichischer Verein nach dem Vereinsgesetz 2002 nur einen einzigen
    Vorstand (Obmann) haben?
    **Antwort:** Nein. Das Leitungsorgan muss aus mindestens zwei natürlichen Personen bestehen
    (§ 5 Abs 3 VerG 2002). -/
theorem verein_kein_ein_personen_vorstand (s : VerG.Statuten.Statuten)
    (o : VerG.Statuten.Organregelung) (ho : s.organe = some o) (h : o.leitungsorganPersonen = 1) :
    VerG.Statuten.zulaessig s = false :=
  (VerG.Statuten.ein_personen_vorstand_nie_zulaessig s o ho (by omega)).2

/-- **Frage:** Darf eine Vereinsstatute vorsehen, dass die Generalversammlung zugleich als
    vereinsinterne Schlichtungseinrichtung fungiert?
    **Antwort:** Nein. Nach ständiger Rechtsprechung des OGH (RS0134379) kann die
    Mitgliederversammlung nicht als Schlichtungseinrichtung nach § 8 VerG vorgesehen werden. -/
theorem verein_mv_nicht_schlichtung (s : VerG.Statuten.Statuten)
    (sc : VerG.Statuten.Schlichtungsregelung) (hs : s.schlichtung = some sc)
    (ha : sc.art = .mitgliederversammlung) :
    VerG.Statuten.zulaessig s = false :=
  (VerG.Statuten.mv_als_schlichtung_nie_zulaessig s sc hs ha).2

/-- **Frage:** Ein Vereinsmitglied ruft wegen eines Ausschlusses die vereinsinterne
    Schlichtungseinrichtung an. Nach vier Monaten ist noch nichts entschieden — darf es schon vor
    das ordentliche Gericht ziehen? Und nach sechs Monaten?
    **Antwort:** Nach vier Monaten noch nicht (Unzulässigkeit des Rechtswegs, OGH RS0122426); nach
    sechs Monaten ab Anrufung steht der ordentliche Rechtsweg nach § 8 Abs 1 VerG jedenfalls offen. -/
theorem verein_rechtsweg_vier_vs_sechs_monate :
    VerG.Statuten.rechtswegOffen 4 false = false ∧
    VerG.Statuten.rechtswegOffen 6 false = true := by
  decide

/-! ## Mietrecht -/

/-- **Frage:** Eine gewerbliche Vermieterin befristet eine Altbauwohnung im Jahr 2026 auf vier Jahre
    (48 Monate). Ist diese Befristung wirksam?
    **Antwort:** Nein. Seit 1. Jänner 2026 verlangt § 29 Abs 1 Z 3 lit b MRG bei einem
    Unternehmer-Vermieter mindestens fünf Jahre (60 Monate); die Befristung ist zu kurz, und der
    Vertrag gilt als unbefristet (§ 29 Abs 3 lit a). Bei einem privaten Vermieter reichen weiterhin
    drei Jahre (36 Monate). -/
theorem miete_vier_jahre_unternehmer_vs_privat :
    MRG.Mietvertrag.mindestbefristungMonate true = 60 ∧
    MRG.Mietvertrag.mindestbefristungMonate false = 36 := by
  decide

/-- **Frage:** Kann ein Vermieter im Mietvertrag wirksam vereinbaren, dass der Mieter bei Mängeln
    der Wohnung im Voraus auf eine Mietzinsminderung verzichtet — wenigstens im Einfamilienhaus
    außerhalb des MRG?
    **Antwort:** Nein, in keinem Anwendungsbereich. § 1096 Abs 1 Satz 3 ABGB verbietet den
    Vorausverzicht auf die Zinsminderung bei der Miete unbeweglicher Sachen zwingend. -/
theorem miete_kein_zinsminderungsverzicht (v : MRG.Mietvertrag.Wohnungsmietvertrag)
    (h : v.verzichtAufZinsminderung = true) : MRG.Mietvertrag.zulaessig v = false :=
  (MRG.Mietvertrag.zinsminderungsverzicht_immer_unwirksam v h).2

/-- **Frage:** Darf ein Unternehmer-Vermieter im Verbrauchermietvertrag eine Wertsicherungsklausel
    vereinbaren, die den Mietzins bei steigender Inflation erhöht, bei sinkender Inflation aber nie
    senkt?
    **Antwort:** Nein. Eine einseitige Entgeltänderungsklausel ohne Senkungspflicht ist nach
    § 6 Abs 1 Z 5 KSchG (OGH RS0115215) im Verbrauchergeschäft unwirksam. -/
theorem miete_keine_einseitige_wertsicherung (v : MRG.Mietvertrag.Wohnungsmietvertrag)
    (hu : v.vermieterUnternehmer = true) (hv : v.mieterVerbraucher = true)
    (hw : v.wertsicherung = .nurNachOben) : MRG.Mietvertrag.zulaessig v = false :=
  (MRG.Mietvertrag.einseitige_wertsicherung_im_verbrauchergeschaeft_unwirksam v hu hv hw).2

/-! ## Nationalratswahl: Mandatsverteilung -/

/-- **Frage:** Eine Partei bekommt bei der Nationalratswahl bundesweit 3,5 % der Stimmen, holt aber
    in einem Regionalwahlkreis ein Grundmandat. Zieht sie in den Nationalrat ein? Und was bei
    3,9 % ohne Grundmandat?
    **Antwort:** Mit einem Grundmandat ja, mit 3,9 % ohne Grundmandat nein (§ 100 Abs 1, § 107 Abs 2
    NRWO 1992; vom VfGH in VfSlg 18.036/2006 als verfassungskonform bestätigt). -/
theorem nrwo_sperrklausel_grundmandat :
    NRWO.Mandatsverteilung.ueberSperrklausel 35000 1000000 1 = true ∧
    NRWO.Mandatsverteilung.ueberSperrklausel 39000 1000000 0 = false := by
  decide

/-- **Frage:** Können im ersten und zweiten Ermittlungsverfahren jemals alle Mandate eines
    Landeswahlkreises vollständig vergeben werden, sodass nichts für das dritte Verfahren bleibt?
    **Antwort:** Nein. Weil die Wahlzahl nach § 96 Abs 7 NRWO immer auf die nächstfolgende ganze Zahl
    erhöht wird (`Stimmen / Mandate + 1`), ist die Summe der vergebenen Mandate in jedem
    Landeswahlkreis stets echt kleiner als die dort zu vergebende Zahl. -/
theorem nrwo_immer_restmandate (stimmen : List Nat) (M : Nat) (hM : 0 < M) :
    (stimmen.map (· / NRWO.Mandatsverteilung.wahlzahl stimmen.sum M)).sum < M :=
  NRWO.Mandatsverteilung.wahlzahl_immer_restmandate stimmen M hM

/-- **Frage:** Kann eine Partei durch eine zusätzliche Stimme ein Mandat verlieren?
    **Antwort:** Mandate *in einem einzelnen Landeswahlkreis* (1. und 2. Verfahren) ja — weil die
    Wahlzahl `S / M + 1` springen kann (bei 10 Mandaten sinken 18 von 19 Stimmen = 9 Mandate bei
    19 von 20 Stimmen auf 6). Die **Gesamtzahl** der Mandate einer Partei bestimmt aber im
    Normalfall das 3. Ermittlungsverfahren nach D'Hondt (§ 107 Abs 4–6 und Abs 8 NRWO, außer im
    Überhangfall des Abs 7) — und dort bringen mehr Stimmen **niemals** weniger Mandate. -/
theorem nrwo_monotonie_unterschied (n k p : Nat) (hn : 0 < n) (hp : p < n)
    (s s' : Nat → Nat) (hsp : s p ≤ s' p) (hoth : ∀ i, i ≠ p → s' i = s i) :
    (NRWO.Mandatsverteilung.regionalMandate 18 (NRWO.Mandatsverteilung.wahlzahl 19 10) = 9 ∧
     NRWO.Mandatsverteilung.regionalMandate 19 (NRWO.Mandatsverteilung.wahlzahl 20 10) = 6) ∧
    NRWO.Mandatsverteilung.dhondt n k s p ≤ NRWO.Mandatsverteilung.dhondt n k s' p :=
  ⟨NRWO.Mandatsverteilung.wahlzahl_nicht_monoton,
   NRWO.Mandatsverteilung.dhondt_monoton n k p hn hp s s' hsp hoth⟩

/-- **Frage:** Summieren sich die nach der Wahlzahlformel des § 107 Abs 4–6 NRWO auf Bundesebene
    verteilten Mandate (ohne Gleichstand auf der 183.-größten Teilzahl) immer auf exakt 183 Sitze?
    **Antwort:** Ja. Die wörtliche Wahlzahl-Division `⌊Stimmen / Wahlzahl⌋` des § 107 Abs 6 ist
    ohne Gleichstand exakt gleichwertig zum schrittweisen D'Hondt-Verfahren und summiert sich für
    jede Parteienzahl `n > 0` immer auf genau 183. -/
theorem nrwo_immer_183_mandate (n : Nat) (hn : 0 < n) (stimmen : Nat → Nat)
    (hwZ : 0 < (NRWO.Mandatsverteilung.wahlzahlDhondt n 182 stimmen).1)
    (hKeinGleichstand : ∀ i, i < n →
      i ≠ NRWO.Mandatsverteilung.besterIndex n stimmen (NRWO.Mandatsverteilung.dhondt n 182 stimmen) →
      stimmen i * (NRWO.Mandatsverteilung.wahlzahlDhondt n 182 stimmen).2 ≠
        (NRWO.Mandatsverteilung.wahlzahlDhondt n 182 stimmen).1 *
          (NRWO.Mandatsverteilung.dhondt n 183 stimmen i + 1)) :
    NRWO.Mandatsverteilung.summe n
      (NRWO.Mandatsverteilung.mandateNachWahlzahl stimmen
        (NRWO.Mandatsverteilung.wahlzahlDhondt n 182 stimmen).1
        (NRWO.Mandatsverteilung.wahlzahlDhondt n 182 stimmen).2) = 183 :=
  NRWO.Mandatsverteilung.wahlzahl_gesetz_summe_183 n hn stimmen hwZ hKeinGleichstand

/-! ## Strafrecht (StGB) -/

/-- **Frage:** Darf ich mich gegen eine bloße Beleidigung (Angriff auf die Ehre) mit Notwehr
    (§ 3 StGB) verteidigen?
    **Antwort:** Nein, § 3 StGB greift nicht. § 3 Abs 1 StGB zählt die notwehrfähigen Rechtsgüter
    abschließend auf (Leben, Gesundheit, körperliche Unversehrtheit, sexuelle Integrität, Freiheit,
    Vermögen); die Ehre gehört nicht dazu. -/
theorem stgb_ehre_keine_notwehr (l : StGB.AllgemeinerTeil.NotwehrLage) (f : Bool)
    (h : l.rechtsgut = .sonstiges) :
    StGB.AllgemeinerTeil.pruefeNotwehr l f = .notwehrGreiftNicht :=
  StGB.AllgemeinerTeil.ehre_nicht_notwehrfaehig l f h

/-- **Frage:** Jemand wird angegriffen und zerbricht in panischer Furcht (asthenischer Affekt)
    über das notwendige Maß hinaus das Handy des Angreifers (§ 125 StGB). Macht er sich wegen
    Sachbeschädigung strafbar?
    **Antwort:** Nein. Bei einem asthenischen Notwehrexzess ist man nur wegen eines
    Fahrlässigkeitsdelikts strafbar (§ 3 Abs 2 StGB, OGH RS0089266) — und fahrlässige
    Sachbeschädigung ist nach § 7 Abs 1 StGB nicht mit Strafe bedroht. -/
theorem stgb_notwehrexzess_sachbeschaedigung_straflos (l : StGB.AllgemeinerTeil.NotwehrLage)
    (hlage : StGB.AllgemeinerTeil.istNotwehrfaehig l.rechtsgut = true ∧
             l.angriffGegenwaertigOderUnmittelbar = true ∧
             l.angriffRechtswidrig = true)
    (hexzess : !(l.verteidigungNotwendig && !l.offensichtlichUnangemessen) = true)
    (haff : l.affekt = .asthenisch) :
    StGB.AllgemeinerTeil.pruefeNotwehr l false = .straflosExzess :=
  StGB.AllgemeinerTeil.asthenischer_exzess_ohne_fahrlaessigkeitsdelikt_straflos l hlage hexzess haff

/-- **Frage:** Ist ein Einbruch in ein Kellerabteil ein Verbrechen — und wie ist es bei einem
    Einbruch in eine Wohnung?
    **Antwort:** Ein Kellereinbruch (§ 129 Abs 1 StGB: bis 3 Jahre) ist ein **Vergehen** (§ 17 Abs 2);
    ein Einbruch in eine **Wohnstätte** (§ 129 Abs 2 Z 1: 6 Monate bis 5 Jahre) ist hingegen bereits
    ein **Verbrechen** (§ 17 Abs 1). -/
theorem stgb_keller_vs_wohnungseinbruch :
    let basis : StGB.Delikte.DiebstahlSachverhalt :=
      { gewahrsamsbruch := true, bereicherungsvorsatz := true,
        sachenWerteCent := [250000], sonstigeQualifikation128 := false,
        einbruch := .einfach, entwendungMotivUndGeringerWert := false,
        naherAngehoeriger := false, andererAngehoerigerInHausgemeinschaft := false,
        bodenerzeugnisGeringerWert := false }
    StGB.Delikte.pruefeDiebstahl basis = .strafbar (.freiheitsstrafeMonate 0 36) ∧
    StGB.AllgemeinerTeil.deliktsart true (.freiheitsstrafeMonate 0 36) = .vergehen ∧
    StGB.Delikte.pruefeDiebstahl { basis with einbruch := .wohnstaette } =
      .strafbar (.freiheitsstrafeMonate 6 60) ∧
    StGB.AllgemeinerTeil.deliktsart true (.freiheitsstrafeMonate 6 60) = .verbrechen :=
  StGB.Delikte.kellereinbruch_vergehen_wohnungseinbruch_verbrechen

/-- **Frage:** Ich verursache durch leichte Fahrlässigkeit eine Verletzung eines Fremden. Wann ist
    das nach § 88 StGB noch straflos, wann strafbar?
    **Antwort:** Bis einschließlich 14 Tage Gesundheitsschädigung oder Berufsunfähigkeit ist leichte
    Fahrlässigkeit straflos (§ 88 Abs 2 Z 2 StGB); ab 15 Tagen drohen bis zu 3 Monate oder
    180 Tagessätze (§ 88 Abs 1). Bei grober Fahrlässigkeit schützt die 14-Tage-Grenze nicht. -/
theorem stgb_fahrlaessige_kv_14_tage :
    let basis : StGB.Delikte.Koerperverletzung :=
      { schuld := .leichteFahrlaessigkeit, gesundheitsschaedigungTage := 14, anSichSchwer := false,
        geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
        qualifikation84Abs5 := false, opferAngehoeriger := false,
        taeterGesundheitsberuf := false, groessereZahlMenschen := false }
    StGB.Delikte.strafrahmenKv basis = .straflos ∧
    StGB.Delikte.strafrahmenKv { basis with gesundheitsschaedigungTage := 15 } = .freiheitsstrafeMonate 0 3 ∧
    StGB.Delikte.strafrahmenKv { basis with schuld := .grobeFahrlaessigkeit } = .freiheitsstrafeMonate 0 6 :=
  StGB.Delikte.fahrlaessige_kv_14_vs_15_tage

/-- **Frage:** Jemand zerstört vorsätzlich das künstliche Bein einer anderen Person (ohne weitere
    Begleitverletzung). Ist das Körperverletzung oder Sachbeschädigung?
    **Antwort:** Das hängt davon ab, ob die Prothese fest implantiert oder abnehmbar ist (OGH
    RS0092466 für einen implantierten Knochenspan; nach Analogie bzw. hL auf Implantate und im
    Umkehrschluss auf abnehmbare Exoprothesen übertragen): Eine *fest implantierte* Prothese zählt
    als Teil des Körpers — niemals Sachbeschädigung, sondern Körperverletzung (§§ 83 ff StGB). Eine
    *abnehmbare* Prothese ist hingegen eine fremde Sache — bei 20 000 € Wert liegt schwere
    Sachbeschädigung (§ 126 Abs 1 Z 7 StGB: bis 2 Jahre, doppelt so streng wie eine einfache
    Körperverletzung nach § 83 Abs 1) vor. -/
theorem stgb_prothese_implantat_vs_abnehmbar :
    let impl : Faelle.Prothese.ProtheseFall :=
      { Faelle.Prothese.basisAbnehmbar with
        art := .festImplantiert, koerperverletzungEingetreten := true,
        gesundheitsschaedigungTage := 10, begleitverletzungVorsatz := true }
    (Faelle.Prothese.pruefeStrafrecht impl).sachbeschaedigung = .keinTatbestandKeinSachobjekt ∧
    (Faelle.Prothese.pruefeStrafrecht impl).koerperverletzung =
      .vollendetVorsatz83 (.freiheitsstrafeMonate 0 12) ∧
    (Faelle.Prothese.pruefeStrafrecht Faelle.Prothese.basisAbnehmbar).sachbeschaedigung =
      .strafbar126 (.freiheitsstrafeMonate 0 24) ∧
    (Faelle.Prothese.pruefeStrafrecht Faelle.Prothese.basisAbnehmbar).koerperverletzung =
      .keinTatbestand := by
  decide

/-- **Frage:** Ein Angreifer schlägt jemandem gezielt aufs Bein, weiß aber *nicht*, dass es eine
    abnehmbare 20 000-€-Prothese ist, und verletzt das Opfer körperlich nicht. Ist das
    Sachbeschädigung oder Körperverletzung — und muss er die Prothese trotzdem bezahlen?
    **Antwort:** Keine Sachbeschädigung (kein Vorsatz auf eine Sache, und fahrlässige
    Sachbeschädigung ist nach § 7 Abs 1 StGB straflos). Ein strafbarer **Versuch der
    Körperverletzung** (§§ 15, 83 Abs 1 StGB: bis 1 Jahr) liegt vor, sofern der Angriff im Einzelfall
    nach dem Maßstab von OGH RS0115363 und RS0098852 (ex ante in Kenntnis der Prothese) bloß relativ
    untauglich war (etwa wegen Stumpf- oder Sturzrisikos); bei absoluter Untauglichkeit (§ 15 Abs 3)
    entfällt auch der Versuch. Zivilrechtlich schuldet er in jedem Fall die vollen 20 000 €
    (§§ 1295, 1323 ABGB), aber kein Schmerzengeld (§ 1325 ABGB). -/
theorem stgb_prothese_unwissenheits_paradoxon :
    let fall := { Faelle.Prothese.basisAbnehmbar with
      schuld := .gezieltAufBeinOhneKenntnis, versuchAbsolutUntauglich := false }
    (Faelle.Prothese.pruefeStrafrecht fall).sachbeschaedigung = .keinTatbestandKeinVorsatz ∧
    (Faelle.Prothese.pruefeStrafrecht fall).koerperverletzung =
      .versuch83 (.freiheitsstrafeMonate 0 12) ∧
    (Faelle.Prothese.pruefeStrafrecht { fall with versuchAbsolutUntauglich := true }).koerperverletzung =
      .straflosAbsolutUntauglicherVersuch ∧
    (Faelle.Prothese.pruefeZivilrecht fall).gesamtErsatzCent = 2000000 ∧
    (Faelle.Prothese.pruefeZivilrecht fall).schmerzengeldZulaessig = false := by
  decide

/-! ## Verbraucherkauf, Fernabsatz und Gewährleistung -/

/-- **Frage:** Ein Online-Shop hat mich bei der Bestellung nicht über mein Rücktrittsrecht
    (§ 4 Abs 1 Z 8 FAGG) belehrt, wohl aber über die Rücksendekosten (§ 4 Abs 1 Z 9). Wie lange
    kann ich zurücktreten — und muss ich Rücksendekosten oder Wertersatz zahlen?
    **Antwort:** Die Frist verlängert sich um zwölf Monate auf 12 Monate + 14 Tage (§ 12 Abs 1 FAGG)
    und es entfällt jede Haftung für Wertverlust (§ 15 Abs 4 Satz 2). Die Rücksendekosten
    (§ 15 Abs 2) entfallen hingegen erst, wenn auch die eigene Kosteninformation (§ 4 Abs 1 Z 9)
    unterblieben ist. -/
theorem fagg_ohne_belehrung_folgen :
    let k : FAGG.Verbraucherkauf.FernabsatzKauf :=
      { verbraucher := true, ort := .fernabsatz, erstabschluss := true,
        unerbetenerBesuchUnterDruck := false, ausnahme := .keine,
        ueberRuecktrittsrechtBelehrt := false, ueberRuecksendekostenBelehrt := true }
    FAGG.Verbraucherkauf.ruecktrittsfristTage k = 379 ∧
    FAGG.Verbraucherkauf.wertersatzMoeglich k true = false ∧
    FAGG.Verbraucherkauf.verbraucherTraegtRuecksendekosten k false = true ∧
    FAGG.Verbraucherkauf.verbraucherTraegtRuecksendekosten
      { k with ueberRuecksendekostenBelehrt := false } false = false := by
  decide

/-- **Frage:** Mein neuer Laptop wird nach 10 Monaten defekt. Macht es für die Beweislast einen
    Unterschied, ob ich ihn im Online-Shop oder von privat gekauft habe?
    **Antwort:** Ja. Im Verbraucherkauf gilt die gesetzliche Mangelvermutung ein ganzes Jahr
    (12 Monate, § 11 Abs 1 VGG), im Privat- oder B2B-Kauf nur 6 Monate (§ 924 ABGB). -/
theorem gewaehrleistung_vermutung_12_vs_6_monate :
    FAGG.Verbraucherkauf.vermutungsfristMonate true .beweglicheNeuware = 12 ∧
    FAGG.Verbraucherkauf.vermutungsfristMonate false .beweglicheNeuware = 6 :=
  FAGG.Verbraucherkauf.vermutungsfrist_vgg_vs_abgb

/-- **Frage:** Ich lasse ein defektes Gerät im Rahmen der Gewährleistung reparieren statt
    austauschen. Verlängert sich dadurch meine Gewährleistungsfrist?
    **Antwort:** Ja, im Verbraucherkauf beweglicher Waren einmalig um ein ganzes Jahr — von 24 auf
    36 Monate (§ 10 Abs 2a VGG, „Recht auf Reparatur“ 2026). -/
theorem vgg_verbesserung_36_monate :
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware true = 36 :=
  ⟨FAGG.Verbraucherkauf.verbesserung_verlaengert_einmal_auf_36.1,
   FAGG.Verbraucherkauf.verbesserung_verlaengert_einmal_auf_36.2.1⟩

/-- **Frage:** Darf ein Gebrauchtwagenhändler die Gewährleistung in seinen AGB pauschal auf ein
    Jahr verkürzen?
    **Antwort:** Nein. Nach § 10 Abs 4 VGG muss die Verkürzung bei Gebrauchtwaren im Einzelnen
    ausgehandelt werden (nie in AGB) — und bei Kraftfahrzeugen darf sie zudem erst greifen, wenn
    seit der Erstzulassung mehr als ein Jahr vergangen ist. -/
theorem gebrauchtwagen_verkuerzung_nicht_in_agb :
    FAGG.Verbraucherkauf.verkuerzungAuf1JahrZulaessig (.gebrauchtesKfz 24) false = false ∧
    FAGG.Verbraucherkauf.verkuerzungAuf1JahrZulaessig (.gebrauchtesKfz 12) true = false ∧
    FAGG.Verbraucherkauf.verkuerzungAuf1JahrZulaessig (.gebrauchtesKfz 13) true = true := by
  decide

/-! ## Erbrecht und Pflichtteil -/

/-- **Frage:** Mein kinderloser Bruder stirbt ohne Testament und hinterlässt seine Ehefrau, unsere
    Mutter (unser Vater ist bereits vorverstorben) und mich als Schwester. Erbe ich über den Anteil
    unseres Vaters mit?
    **Antwort:** Nein, du erbst **nichts** (`0`). Nach § 744 Abs 1 Satz 2 ABGB fällt der Anteil eines
    vorverstorbenen Elternteils (`1/6`) dem überlebenden Ehegatten zu — die Ehefrau erhält `5/6`,
    die Mutter `1/6`, die Geschwister gehen leer aus. -/
theorem erbrecht_geschwister_neben_ehegatte_und_elternteil :
    let f : ABGB.Erbrecht.Erbfall :=
      { ehegatte := some ⟨true, false, false, false⟩,
        ersteLinie := [],
        zweiteLinie := ⟨.lebend 1, .vorverstorben [.lebend 2]⟩,
        dritteLinie := ABGB.Erbrecht.leereDritteLinie,
        vierteLinie := ABGB.Erbrecht.leereVierteLinie,
        lebensgefaehrte := none }
    let v := ABGB.Erbrecht.gesetzlicheErbfolge f
    (ABGB.Erbrecht.erbquoteVon .ehegatte v).gleich ABGB.Erbrecht.Quote.fuenfSechstel ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 1) v).gleich ABGB.Erbrecht.Quote.sechstel ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 2) v).gleich ABGB.Erbrecht.Quote.null := by
  decide

/-- **Frage:** Ein unverheirateter, kinderloser Mann stirbt nach dem Tod beider Eltern und
    hinterlässt eine Vollschwester (gleiche Eltern) und einen Halbbruder (nur gleicher Vater).
    Erben beide gleich viel?
    **Antwort:** Nein. Nach § 736 ABGB wird die Verlassenschaft nach Elternhälften geteilt: Die
    Vollschwester erbt aus beiden Hälften (`1/2 + 1/4 = 3/4`), der Halbbruder nur aus der Hälfte des
    gemeinsamen Vaters (`1/4`). -/
theorem erbrecht_halbgeschwister_drei_viertel_zu_ein_viertel :
    let f : ABGB.Erbrecht.Erbfall :=
      { ehegatte := none,
        ersteLinie := [],
        zweiteLinie := ⟨.vorverstorben [.lebend 10, .lebend 11], .vorverstorben [.lebend 10]⟩,
        dritteLinie := ABGB.Erbrecht.leereDritteLinie,
        vierteLinie := ABGB.Erbrecht.leereVierteLinie,
        lebensgefaehrte := none }
    let v := ABGB.Erbrecht.gesetzlicheErbfolge f
    (ABGB.Erbrecht.erbquoteVon (.verwandter 10) v).gleich ABGB.Erbrecht.Quote.dreiViertel ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 11) v).gleich ABGB.Erbrecht.Quote.viertel :=
  ABGB.Erbrecht.halbgeschwister_beispiel

/-- **Frage:** Haben Eltern oder langjährige Lebensgefährten einen Pflichtteil — und kann die Summe
    aller Pflichtteile zusammen jemals mehr als die Hälfte der Verlassenschaft ausmachen?
    **Antwort:** Nein zu beidem. Nach § 757 ABGB sind nur Nachkommen sowie Ehegatte oder
    eingetragener Partner pflichtteilsberechtigt: Ein Lebensgefährte erhält in keinem Erbfall einen
    Pflichtteil, und gibt es keine Nachkommen, erhält kein Verwandter (also auch kein Elternteil) einen
    (gibt es Nachkommen, erben die Eltern nach §§ 730, 732 ABGB schon gesetzlich nicht). Weil jeder
    Pflichtteil die Hälfte der gesetzlichen Erbquote beträgt (§ 759 ABGB), bleibt in jedem Erbfall
    mindestens die Hälfte der Verlassenschaft testierfrei. -/
theorem erbrecht_pflichtteil_grenze_und_eltern (f : ABGB.Erbrecht.Erbfall) :
    (ABGB.Erbrecht.Quote.summe ((ABGB.Erbrecht.basisPflichtteile f).map Prod.snd)).le
      ABGB.Erbrecht.Quote.halb ∧
    (∀ q, (ABGB.Erbrecht.Erbe.lebensgefaehrte, q) ∉ ABGB.Erbrecht.basisPflichtteile f) ∧
    (ABGB.Erbrecht.Stamm.hatErbenListe f.ersteLinie = false →
      ∀ id q, (ABGB.Erbrecht.Erbe.verwandter id, q) ∉ ABGB.Erbrecht.basisPflichtteile f) := by
  refine ⟨ABGB.Erbrecht.pflichtteile_summe_hoechstens_halb f, ?_, ?_⟩
  · intro q
    simp only [ABGB.Erbrecht.basisPflichtteile, List.mem_map, List.mem_filter, not_exists, not_and]
    intro x hx he
    simp only [Prod.mk.injEq] at he
    have hb := hx.2
    rw [he.1] at hb
    simp [ABGB.Erbrecht.istAbstraktPflichtteilsberechtigt] at hb
  · intro h id q
    simp only [ABGB.Erbrecht.basisPflichtteile, List.mem_map, List.mem_filter, not_exists, not_and]
    intro x hx he
    simp only [Prod.mk.injEq] at he
    have hb := hx.2
    rw [he.1, h] at hb
    simp [ABGB.Erbrecht.istAbstraktPflichtteilsberechtigt] at hb

/-- **Frage:** Ein Vater hinterlässt Ehefrau und zwei Kinder. Macht es für den Pflichtteil von Kind B
    einen Unterschied, ob Kind A auf seinen Pflichtteil verzichtet oder ob Kind A kinderlos enterbt
    wird?
    **Antwort:** Ja. Bei einem **Verzicht** von Kind A (§ 760 Abs 1 ABGB) bleibt Kind B bei `1/6`
    (die Testierfreiheit wächst); wird Kind A hingegen kinderlos **enterbt** (§ 760 Abs 2 ABGB),
    steigt der Pflichtteil von Kind B nach der im Modell gewählten Auslegung (Wegfall innerhalb der
    1. Linie gemäß dem Verweis auf §§ 733, 734 ABGB) auf `1/3` (bei verhältnismäßiger Erhöhung auch
    des Ehegatten erhielten beide `1/4`). -/
theorem erbrecht_verzicht_vs_enterbung :
    let verzicht := [ABGB.Erbrecht.KindPflichtteilsStatus.verzichtOderAusschlagung760Abs1, .berechtigt]
    let enterbt := [ABGB.Erbrecht.KindPflichtteilsStatus.enterbtOhneNachkommen760Abs2, .berechtigt]
    (ABGB.Erbrecht.pflichtteilStamm true verzicht .berechtigt).gleich ABGB.Erbrecht.Quote.sechstel ∧
    (ABGB.Erbrecht.pflichtteilStamm true enterbt .berechtigt).gleich ABGB.Erbrecht.Quote.drittel :=
  ⟨ABGB.Erbrecht.verzicht_vs_enterbung_760.2.1, ABGB.Erbrecht.verzicht_vs_enterbung_760.2.2⟩

/-- **Frage:** Ein Sohn stiehlt seiner Mutter 10 000 Euro (ohne Waffe). Wird er dadurch automatisch
    erbunwürdig (§ 539 ABGB) — und kann die Mutter ihm eine früher geschenkte Wohnung wegen „groben
    Undanks“ (§ 948 ABGB) wegnehmen?
    **Antwort:** Überraschend: **Nein** zur Erbunwürdigkeit nach § 539 ABGB, **Ja** zum
    Schenkungswiderruf wegen groben Undanks (§§ 948, 949 ABGB)! Weil § 166 Abs 1 StGB Diebstahl
    zum Nachteil der Mutter auf höchstens 6 Monate Freiheitsstrafe herabsetzt, wird die
    > 1-Jahres-Schwelle des § 539 ABGB nach OGH RS0134679 nicht erreicht. Für den Schenkungswiderruf
    nach § 948 ABGB gilt diese 1-Jahres-Grenze hingegen nicht. -/
theorem erbrecht_familiendiebstahl_vs_grober_undank :
    let rahmen10k := ABGB.Erbunwuerdigkeit.strafrahmenImFamilienkreis166
      (.freiheitsstrafeMonate 0 36) true .naherAngehoeriger false
    let eu : ABGB.Erbunwuerdigkeit.ErbunwuerdigkeitSachverhalt :=
      { tatGegenVerstorbenenOderNachlass := true, tatGegenNahenAngehoerigen541 := false,
        deliktNurVorsaetzlich := true, versuch := .strafbarVollendet,
        effektiveStrafdrohung := rahmen10k, vereitelungLetzterWille540 := false,
        schweresSeelischesLeid541 := false, groeblichePflichtverletzungElternKind541 := false,
        verstorbenerKonnteNichtEnterben541 := false, verziehen := false }
    let undank : ABGB.Erbunwuerdigkeit.UndankSachverhalt :=
      { strafrechtlichVerfolgbareVerletzung948 := true, schwerGenugFuerEntziehung := true,
        bewusstseinKraenkung := true, verziehen := false,
        schenkerLebtNoch := true, nochInNaturOderWertVorhanden949 := true }
    ABGB.Erbunwuerdigkeit.pruefeErbunwuerdigkeit eu = .nichtErbunwuerdig ∧
    ABGB.Erbunwuerdigkeit.pruefeSchenkungswiderrufUndank undank = .widerrufbarDurchSchenker948 := by
  decide

/-- **Frage:** Ein Vater hat seinen Sohn wirksam testamentarisch enterbt (§ 770 Z 4 ABGB). Später
    versöhnen sie sich mündlich, das Testament wird aber nie geändert. Ist die Enterbung durch die
    Verzeihung aufgehoben?
    **Antwort:** Nur, wenn der Vater das Testament wegen **fehlender Testierfähigkeit** nicht mehr
    widerrufen konnte (§ 773 Abs 2 ABGB). War er bis zum Tod testierfähig und hat nicht nach § 773
    Abs 1 widerrufen, bleibt die Enterbung trotz mündlicher Verzeihung wirksam! (Anders bei
    gesetzlicher Erbunwürdigkeit nach §§ 539–541 ABGB: dort heilt Verzeihung immer.) -/
theorem erbrecht_verzeihung_enterbung_vs_erbunwuerdigkeit :
    let e : ABGB.Erbunwuerdigkeit.EnterbungsSachverhalt :=
      { grund := .schweresSeelischesLeid770Z4, letztwilligeVerfuegungFormgueltig := true,
        grundUrsaechlich772Abs2 := true, widerrufen773Abs1 := false, verziehen := true,
        widerrufUnmoeglichWegenTestierunfaehigkeit := false }
    (ABGB.Erbunwuerdigkeit.pruefeEnterbung e = .wirksamEnterbt770 ∧
    ABGB.Erbunwuerdigkeit.pruefeEnterbung
      { e with widerrufUnmoeglichWegenTestierunfaehigkeit := true } =
      .unwirksamVerzeihungBeiTestierunfaehigkeit773Abs2) ∧
    ∀ s : ABGB.Erbunwuerdigkeit.ErbunwuerdigkeitSachverhalt, s.verziehen = true →
      ABGB.Erbunwuerdigkeit.istErbunwuerdig (ABGB.Erbunwuerdigkeit.pruefeErbunwuerdigkeit s) = false :=
  ⟨ABGB.Erbunwuerdigkeit.verzeihung_enterbung_testierfaehig_vs_unfaehig,
   ABGB.Erbunwuerdigkeit.verzeihung_heilt_erbunwuerdigkeit_immer⟩

/-- **Frage:** Ein Sohn wird wegen einer schweren Straftat gegen seinen Vater erbunwürdig
    (§ 539 ABGB), lebt aber beim Tod des Vaters noch. Gehen seine eigenen Kinder (die Enkel) leer aus?
    **Antwort:** Nein. Nach § 542 ABGB treten die Nachkommen der erbunwürdigen Person bei der
    gesetzlichen Erbfolge an deren Stelle, auch wenn sie den Verstorbenen überlebt hat (ebenso beim
    Pflichtteil nach § 758 Abs 2 ABGB): Über `stammNachErbunwuerdigkeit` fällt der lebende
    erbunwürdige Sohn auf `0`, und seine beiden Kinder erhalten je `1/4` (bei einfacher
    Körperverletzung ohne Erbunwürdigkeit erbt hingegen er selbst `1/2`). -/
theorem erbrecht_enkel_bei_erbunwuerdigkeit :
    let euBasis : ABGB.Erbunwuerdigkeit.ErbunwuerdigkeitSachverhalt :=
      { tatGegenVerstorbenenOderNachlass := true, tatGegenNahenAngehoerigen541 := false,
        deliktNurVorsaetzlich := true, versuch := .strafbarVollendet,
        effektiveStrafdrohung := .freiheitsstrafeMonate 0 12,
        vereitelungLetzterWille540 := false, schweresSeelischesLeid541 := false,
        groeblichePflichtverletzungElternKind541 := false,
        verstorbenerKonnteNichtEnterben541 := false, verziehen := false }
    let euSchwer := { euBasis with effektiveStrafdrohung := .freiheitsstrafeMonate 6 60 }
    let fall (s : ABGB.Erbunwuerdigkeit.ErbunwuerdigkeitSachverhalt) : ABGB.Erbrecht.Erbfall :=
      { ehegatte := none,
        ersteLinie := [.lebend 1, ABGB.Erbunwuerdigkeit.stammNachErbunwuerdigkeit 2 [.lebend 20, .lebend 21] s],
        zweiteLinie := ABGB.Erbrecht.leereZweiteLinie,
        dritteLinie := ABGB.Erbrecht.leereDritteLinie,
        vierteLinie := ABGB.Erbrecht.leereVierteLinie,
        lebensgefaehrte := none }
    let vSchwer := ABGB.Erbrecht.gesetzlicheErbfolge (fall euSchwer)
    let vLeicht := ABGB.Erbrecht.gesetzlicheErbfolge (fall euBasis)
    (ABGB.Erbrecht.erbquoteVon (.verwandter 1) vSchwer).gleich ABGB.Erbrecht.Quote.halb ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 2) vSchwer).gleich ABGB.Erbrecht.Quote.null ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 20) vSchwer).gleich ABGB.Erbrecht.Quote.viertel ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 21) vSchwer).gleich ABGB.Erbrecht.Quote.viertel ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 2) vLeicht).gleich ABGB.Erbrecht.Quote.halb ∧
    (ABGB.Erbrecht.erbquoteVon (.verwandter 20) vLeicht).gleich ABGB.Erbrecht.Quote.null :=
  ABGB.Erbunwuerdigkeit.enkel_treten_bei_erbunwuerdigkeit_ein

/-- **Frage:** Eine Mutter hat zwei Söhne und schenkt Sohn 1 bereits `N` Jahre vor ihrem Tod
    100 000 Euro (Haus im Nachlass: 400 000 Euro). Zählt dieses Geschenk nach mehr als zwei Jahren
    beim Erbe bzw. Pflichtteil noch mit?
    **Antwort:** Ja, **unbefristet** — egal wie viele Jahre `N` dazwischen liegen! Die 2-Jahres-Frist
    (§ 782 ABGB) gilt nur für Nicht-Pflichtteilsberechtigte; Schenkungen an Kinder werden nach
    § 783 ABGB (und auf Verlangen des Bruders bei gesetzlicher Erbfolge nach § 753 ABGB) zeitlich
    unbegrenzt (VPI-aufgewertet nach § 788) berücksichtigt. Bei einem 400 000-€-Haus steigt der
    Pflichtteil von Sohn 2 von 100 000 € auf 125 000 € (bei gesetzlicher Erbfolge erhält Sohn 2
    250 000 €, Sohn 1 150 000 €). -/
theorem erbrecht_schenkung_an_sohn_unbefristet (nJahre : Nat) :
    let s : ABGB.Schenkungsanrechnung.SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine, trotzAusnahmeVereinbart := false,
        opfer := ⟨12 * nJahre, false⟩, anrechnungErlassen785 := false }
    ABGB.Schenkungsanrechnung.pruefeHinzurechnungPflichtteil s false =
      .hinzuzurechnenUnbefristet783 ∧
    (ABGB.Schenkungsanrechnung.rechnePflichtteilMitSchenkung 40000000 0 10000000 0
      ABGB.Erbrecht.Quote.viertel).geldpflichtteilCent = 12500000 ∧
    (ABGB.Schenkungsanrechnung.rechneGesetzlichZweiKinder 40000000 10000000 true).auszahlungKind2Cent
      = 25000000 :=
  ⟨ABGB.Schenkungsanrechnung.kind_schenkung_immer_unbefristet (12 * nJahre) false false,
   by decide, by decide⟩

/-- **Frage:** Wann gilt die 2-Jahres-Frist bei Schenkungen vor dem Tod — und verhindert ein
    vorbehaltenes Fruchtgenussrecht heute noch, dass die zwei Jahre zu laufen beginnen?
    **Antwort:** Die 2-Jahres-Frist (§ 782 Abs 1 ABGB) gilt für Schenkungen an **nicht
    pflichtteilsberechtigte Personen** (z. B. Freunde, Vereine oder als Anwendungsbeispiel von OGH
    RS0133335 auch einen erst später geheirateten Ehepartner). Ein vorbehaltenes
    **Fruchtgenussrecht** verhindert seit dem ErbRÄG 2015 den Fristbeginn **nicht mehr** (OGH
    RS0133711) — anders ein alle Punkte umfassender Änderungsvorbehalt des Stifters (OGH RS0135236). -/
theorem erbrecht_schenkung_dritte_zwei_jahre_fruchtgenuss :
    let basis : ABGB.Schenkungsanrechnung.SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := false,
        empfaengerBeiTodPflichtteilsberechtigt := false,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine, trotzAusnahmeVereinbart := false,
        opfer := ⟨36, false⟩, anrechnungErlassen785 := false }
    ABGB.Schenkungsanrechnung.pruefeHinzurechnungPflichtteil basis false =
      .verfristetUeberZweiJahre782 ∧
    ABGB.Schenkungsanrechnung.pruefeHinzurechnungPflichtteil { basis with opfer := ⟨24, false⟩ } false =
      .hinzuzurechnenFristgerecht782 ∧
    ABGB.Schenkungsanrechnung.pruefeHinzurechnungPflichtteil { basis with opfer := ⟨120, true⟩ } false =
      .hinzuzurechnenFristgerecht782 :=
  ABGB.Schenkungsanrechnung.fruchtgenuss_vs_aenderungsvorbehalt_782

/-- **Frage:** Eine Mutter überlässt Sohn 1 unentgeltlich den vollen Fruchtgenuss (§ 509 ABGB) an
    ihrem Haus, sodass Sohn 1 jahrelang vermietet und die Mieten kassiert (Sohn 2 bekommt nichts).
    Zählt das beim Tod der Mutter als Schenkung?
    **Antwort:** Für die **Mieteinnahmen zu Lebzeiten der Mutter: Nein!** In Anwendung von
    **OGH RS0143694** (`2Ob162/25z`, 20. Jänner 2026 — der Rechtssatz spricht wörtlich von einem
    Nutzungsrecht „eines Dritten“) findet eine Hinzurechnung eines eingeräumten Nutzungsrechts an
    einer Liegenschaft des Erblassers für den der Lebenszeit des Erblassers entsprechenden Zeitraum
    **nicht** statt. Anders, wenn das Fruchtgenussrecht **über den Tod der Mutter hinaus** weiterläuft
    (z. B. lebenslang für Sohn 1): Dann mindert der kapitalisierte Wert der Restnutzungsdauer ab dem
    Tod zwar den Nachlasswert des Hauses (Anwendung von OGH RS0133516), wird aber als Folgerung aus
    dem weiten Schenkungsbegriff (§ 781 Abs 2 Z 6 ABGB, OGH RS0133551) iVm § 783 hinzugerechnet —
    sodass Sohn 2 seinen Pflichtteil wieder vom vollen unbelasteten Hauswert erhält. -/
theorem erbrecht_fruchtgenuss_an_sohn1_lebenszeit_vs_tod
    (hausWert mieten1 mieten2 restWert : Nat) (bestehtFort : Bool) :
    let r1 := ABGB.Schenkungsanrechnung.bewerteFruchtgenussFuerPflichtteil
      ⟨hausWert, mieten1, bestehtFort, restWert⟩
    let r2 := ABGB.Schenkungsanrechnung.bewerteFruchtgenussFuerPflichtteil
      ⟨hausWert, mieten2, bestehtFort, restWert⟩
    r1.hinzurechnungLebenszeitMietenCent = 0 ∧
    r1 = r2 ∧
    r1.bemessungsgrundlageCent = hausWert :=
  ABGB.Schenkungsanrechnung.fruchtgenuss_lebenszeit_nicht_hinzuzurechnen_rs0143694
    hausWert mieten1 mieten2 restWert bestehtFort

/-! ## Arbeitsrecht -/

/-- **Frage:** Welche gesetzlichen Arbeitgeber-Kündigungsfristen gelten für Angestellte, Arbeiter und
    (neu seit 1. Jänner 2026) freie Dienstnehmer — und darf der Vertrag dem Arbeitnehmer eine
    längere Kündigungsfrist auferlegen als dem Arbeitgeber?
    **Antwort:** Für Angestellte (§ 20 Abs 2 AngG) und Arbeiter (§ 1159 Abs 2 ABGB) sind die
    gesetzlichen Arbeitgeberfristen identisch (6 Wochen, nach dem 2./5./15./25. Dienstjahr 2/3/4/5
    Monate; Stichtag ist nach OGH RS0134935 der letztmögliche Kündigungstag, nicht der
    Erklärungstag). Für **freie Dienstnehmer** (§ 1159 Abs 6 ABGB, seit 1. 1. 2026) gelten zwingend
    4 Wochen, nach dem 2. Dienstjahr 6 Wochen zum 15. oder Monatsletzten. Eine kürzere Arbeitgeber-
    als Arbeitnehmerfrist ist immer unzulässig (§ 20 Abs 4 AngG, OGH RS0028854, RS0028265; vorbehaltlich
    günstigerer Kollektivverträge). -/
theorem arbeitsrecht_kuendigungsfristen_und_symmetrie (art : AngG.Arbeitsvertrag.DienstverhaeltnisArt)
    (dj : Nat) (agF anF : AngG.Arbeitsvertrag.FristDauer) (t : AngG.Arbeitsvertrag.Kuendigungstermin)
    (hlt : agF.inTagen < anF.inTagen) :
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .angestellter dj =
      AngG.Arbeitsvertrag.gesetzlicheAgFrist .arbeiter dj ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .freierDienstnehmer 0 = .wochen 4 ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .freierDienstnehmer 2 = .wochen 6 ∧
    AngG.Arbeitsvertrag.kuendigungsvereinbarungZulaessig art dj agF anF t false = false :=
  ⟨AngG.Arbeitsvertrag.angg_und_abgb_kuendigungsfrist_identisch dj,
   by decide, by decide,
   (AngG.Arbeitsvertrag.kuendigungsfrist_symmetrie_und_erschwerungsverbot art dj agF anF t).1 hlt⟩

/-- **Frage:** Verjährt mein alter Urlaubsanspruch nach zwei Jahren automatisch, auch wenn mich mein
    Arbeitgeber nie aufgefordert oder auf den drohenden Verfall hingewiesen hat — und ist eine
    Vertragsklausel „Resturlaub verfällt am 30. April“ wirksam?
    **Antwort:** Nein zu beidem. Nach OGH RS0134421 (`8ObA23/23z`) kann der unionsrechtlich
    gesicherte Urlaubsanspruch (4 Wochen nach RL 2003/88/EG) **nicht verjähren**, solange der
    Arbeitgeber seiner Aufforderungs- und Hinweispflicht nicht nachgekommen ist. Eine
    Arbeitsvertragsklausel über vorzeitigen Urlaubsverfall ist nach §§ 4 Abs 5, 12 UrlG und OGH
    RS0077517 zwingend rechtsunwirksam. -/
theorem arbeitsrecht_urlaub_keine_verjaehrung_ohne_hinweis (monate karenz dj wt : Nat) (ab : Bool) :
    AngG.Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt monate karenz false = false ∧
    AngG.Arbeitsvertrag.urlaubsklauselZulaessig dj wt true ab = false :=
  ⟨AngG.Arbeitsvertrag.urlaub_verjaehrt_nicht_ohne_hinweispflicht monate karenz,
   AngG.Arbeitsvertrag.urlaubsverfall_klausel_unwirksam dj wt ab⟩

/-- **Frage:** Ich werde im Urlaub krank: Ab wie vielen Tagen werden die Krankheitstage nicht auf
    meinen Urlaub angerechnet — und verlängert sich dadurch mein vereinbarter Urlaubszeitraum?
    **Antwort:** Erst ab **mehr als drei Kalendertagen** (also ab dem 4. Kalendertag, § 5 Abs 1 UrlG,
    ohne grobes Verschulden und bei ordnungsgemäßer Meldung und ärztlichem Nachweis nach Abs 3).
    3 Kalendertage unterbrechen den Urlaub nicht. Auch bei Unterbrechung **verlängert** sich der
    vereinbarte Urlaubszeitraum aber nicht (OGH RS0077534): die nicht verbrauchten Tage bleiben nur
    als Resturlaub erhalten. -/
theorem arbeitsrecht_krankheit_im_urlaub :
    AngG.Arbeitsvertrag.pruefeKrankheitImUrlaub 3 false false true = .keineUnterbrechung ∧
    AngG.Arbeitsvertrag.pruefeKrankheitImUrlaub 4 false false true = .unterbrochenKeineVerlaengerung ∧
    AngG.Arbeitsvertrag.pruefeKrankheitImUrlaub 5 false false false = .keineUnterbrechung :=
  AngG.Arbeitsvertrag.urlaub_krankheit_3_vs_4_tage

/-- **Frage:** Wann darf ich bei Überstunden einseitig zwischen Geld (samt 50 % Zuschlag) und
    Zeitausgleich wählen — und genügt im Dienstzettel beim Grundgehalt ein bloßer Verweis auf den
    Kollektivvertrag?
    **Antwort:** Ab der **11. Tagesstunde** (> 10 h/Tag) oder **51. Wochenstunde** (> 50 h/Woche)
    entscheidet nach § 10 Abs 4 AZG zwingend der Arbeitnehmer (bis 10 h / 50 h gilt ggf. der
    Kollektivvertrag). Und beim Grundgehalt genügt ein bloßer Verweis im Dienstzettel **niemals**:
    § 2 Abs 5 AVRAG (`NOR40260833`) schließt die Verweisung für das Grundgehalt oder den Grundlohn
    ausdrücklich aus. -/
theorem arbeitsrecht_ueberstunden_wahlrecht_und_dienstzettel
    (d : AngG.Arbeitsvertrag.DienstzettelInhalt)
    (h : d.z9GrundgehaltBetragsmaessig = false) :
    AngG.Arbeitsvertrag.hatUeberstundenWahlrecht10Abs4 10 50 = false ∧
    AngG.Arbeitsvertrag.hatUeberstundenWahlrecht10Abs4 11 45 = true ∧
    AngG.Arbeitsvertrag.hatUeberstundenWahlrecht10Abs4 9 51 = true ∧
    AngG.Arbeitsvertrag.DienstzettelMangel.z9GrundgehaltNichtBetragsmaessig ∈
      AngG.Arbeitsvertrag.dienstzettelMaengel d :=
  ⟨AngG.Arbeitsvertrag.ueberstunden_wahlrecht_ab_10_und_50.1,
   AngG.Arbeitsvertrag.ueberstunden_wahlrecht_ab_10_und_50.2.1,
   AngG.Arbeitsvertrag.ueberstunden_wahlrecht_ab_10_und_50.2.2,
   AngG.Arbeitsvertrag.grundgehalt_nie_nur_verweis d h⟩

/-! ## Straßenverkehr -/

/-- **Frage:** Ich habe den Führerschein seit einem Jahr (Probezeit) und nach einem Glas Wein
    0,2 Promille. Darf ich noch Auto fahren? Und meine Mutter mit demselben Wert?
    **Antwort:** In der Probezeit nein: Über 0,1 ‰ ist das ein Verstoß gegen § 4 Abs 7 FSG; geahndet
    wird das nur mit einer Nachschulung. Die Mutter verletzt mit 0,2 ‰ keinen der Grenzwerte (erst
    ab 0,5 ‰ § 14 Abs 8 FSG), sofern sie nicht trotzdem beeinträchtigt ist (§ 5 Abs 1 Satz 1 StVO,
    im Modell ein Parameter). -/
theorem verkehr_probezeit_0_2_promille :
    StVO.Alkohol.stufe { probezeit := true } (.blut 20) = .nullKommaEinsUeberschritten ∧
    StVO.Alkohol.sanktion { probezeit := true } (.blut 20) = .nurNachschulung ∧
    StVO.Alkohol.stufe {} (.blut 20) = .keinVerstoss ∧
    StVO.Alkohol.stufe { sonstBeeintraechtigt := true } (.blut 20) = .stvo99Abs1b := by
  decide

/-- **Frage:** Ich wurde im Ortsgebiet mit 91 km/h gemessen, zum ersten Mal. Ist der Führerschein
    weg? Und mit 171 km/h auf der Autobahn?
    **Antwort:** Im Ortsgebiet ja, für einen Monat (41 km/h zu viel: § 7 Abs 3 Z 4 und § 26 Abs 3 Z 1
    FSG), dazu eine Geldstrafe von 400 bis 6000 Euro (§ 99 Abs 2e StVO). Auf der Autobahn sind 41 km/h
    zu viel „nur“ § 99 Abs 2d StVO (200 bis 5000 Euro); entzogen wird erst ab mehr als 50 km/h. -/
theorem verkehr_91_im_ortsgebiet :
    StVO.Geschwindigkeit.entziehung .ortsgebiet 41 StVO.Geschwindigkeit.gemessenErstmals = .dauer (.fix 1) ∧
    StVO.Geschwindigkeit.strafrahmen (StVO.Geschwindigkeit.strafstufe .ortsgebiet 41)
      = (400, 6000) ∧
    StVO.Geschwindigkeit.entziehung .autobahn 41 StVO.Geschwindigkeit.gemessenErstmals = .keineBestimmteTatsache ∧
    StVO.Geschwindigkeit.strafrahmen (StVO.Geschwindigkeit.strafstufe .autobahn 41)
      = (200, 5000) :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- **Frage:** Vier Autos kommen gleichzeitig aus allen vier Richtungen an eine Kreuzung ohne
    Verkehrszeichen, alle wollen geradeaus. Wer darf zuerst fahren?
    **Antwort:** Nach der Rechtsregel (§ 19 Abs 1 StVO) niemand: Jedes Auto hat eines von rechts.
    Hat ein Fahrzeug gegenüber einem anderen Vorrang, hat das andere nie zugleich Vorrang (die Regeln
    sind widerspruchsfrei); den Zirkel löst erst der Verzicht nach § 19 Abs 8 (Stillstand gilt als
    Verzicht, OGH RS0074916). -/
theorem verkehr_vier_autos_kreuzung :
    StVO.Vorrang.vorrang StVO.Vorrang.auto StVO.Vorrang.auto .vonRechts = .zweites ∧
    (∀ a b l, StVO.Vorrang.vorrang a b l = .erstes →
      StVO.Vorrang.vorrang b a l.umgekehrt = .zweites) :=
  ⟨by decide, StVO.Vorrang.nie_beide⟩

/-- **Frage:** Ich habe gehört, beim Pickerl gibt es eine Novelle und die Prüfintervalle haben sich
    geändert. Wie oft muss mein Pkw jetzt zur Begutachtung, und gilt das auch für mein Auto, das seit
    Herbst 2020 zugelassen ist und zuletzt 2026 (im sechsten Jahr) begutachtet wurde?
    **Antwort:** Ja. Die Novelle BGBl. I Nr. 79/2026 ändert § 57a Abs 3 Z 3 KFG mit
    **19. Mai 2027**. Z 3 erfasst vor allem Pkw (Klasse M1 ohne Taxis, Rettungs- und
    Krankentransportfahrzeuge), Motorräder (Klasse L) und leichte Anhänger bis 3,5 t.
    **Bisher gilt „3-2-1“:** erstmals drei Jahre nach der ersten Zulassung, dann nach zwei Jahren,
    danach jährlich; in den ersten zehn Jahren sind das sieben Begutachtungen (Jahr 3, 5, 6, 7, 8, 9,
    10). **Ab 19. Mai 2027 gilt „4-2-2-2-1“:** erstmals nach vier Jahren, dann dreimal im Abstand
    von zwei Jahren, ab der vierten Begutachtung (Jahr 10) jährlich; in den ersten zehn Jahren sind
    das vier (Jahr 4, 6, 8, 10). Lkw, Busse, Taxis und die anderen Kraftfahrzeuge nach Z 1 bleiben
    jährlich, historische Fahrzeuge alle zwei Jahre.
    **Auch schon zugelassene Autos** fallen unter die neuen Fristen (§ 132 Abs 37 KFG). Auf Verlangen
    gibt es eine Austauschplakette ohne Begutachtung (Kostenersatz höchstens 10 Euro, nicht bei einem
    schweren Mangel im letzten Gutachten). Wer noch nie begutachtet wurde, muss im vierten Jahr nach
    der Erstzulassung hin; sonst zwei Jahre nach der letzten Begutachtung, spätestens im zehnten Jahr
    und danach jährlich. Ohne Austauschplakette gilt die alte Lochung weiter. **Für dieses Auto**
    heißt das: nach der alten Regel wieder im Jahr 7 (2027), mit Austauschplakette erst im Jahr 8
    (2028), dann im Jahr 10 (2030) und danach jährlich.
    **Achtung:** Gleichzeitig entfällt die Nachfrist von vier Monaten nach dem gelochten Monat (siehe
    die nächste Frage). -/
theorem verkehr_pickerl_novelle_2027 :
    KFG.Begutachtung.begutachtungsjahre .bis18Mai2027 .z3PkwMotorrad 10 = [3, 5, 6, 7, 8, 9, 10] ∧
    KFG.Begutachtung.begutachtungsjahre .ab19Mai2027 .z3PkwMotorrad 10 = [4, 6, 8, 10] ∧
    KFG.Begutachtung.begutachtungsjahre .ab19Mai2027 .z1Kraftfahrzeug 10
      = KFG.Begutachtung.begutachtungsjahre .bis18Mai2027 .z1Kraftfahrzeug 10 ∧
    KFG.Begutachtung.naechsteMitAustauschplakette none = 4 ∧
    KFG.Begutachtung.faelligImJahr .bis18Mai2027 .z3PkwMotorrad 4 = 7 ∧
    KFG.Begutachtung.naechsteMitAustauschplakette (some 6) = 8 ∧
    KFG.Begutachtung.naechsteMitAustauschplakette (some 8) = 10 ∧
    KFG.Begutachtung.naechsteMitAustauschplakette (some 10) = 11 := by
  decide

/-- **Frage:** Auf dem Pickerl meines Pkw ist ein Monat gelocht, der zwei Monate vorbei ist. Bin ich
    zu spät?
    **Antwort:** Bis 18. Mai 2027 nein: Für Pkw darf die Begutachtung bis zum Ablauf des vierten Monats
    nach dem gelochten Monat erfolgen (§ 57a Abs 3 KFG). Nach der Fassung ab 19. Mai 2027 ja: Dann
    gibt es nur noch ein Fenster von vier Monaten **vor** dem Begutachtungsmonat (für 2027 gelten
    Übergangsregeln, § 132 Abs 37 KFG). Dafür muss ein neuer Pkw erst nach vier Jahren zum ersten
    Mal hin. -/
theorem verkehr_pickerl_zwei_monate_ueber :
    KFG.Begutachtung.fristgerecht .bis18Mai2027 .z3PkwMotorrad 2 = true ∧
    KFG.Begutachtung.fristgerecht .ab19Mai2027 .z3PkwMotorrad 2 = false ∧
    KFG.Begutachtung.faelligImJahr .ab19Mai2027 .z3PkwMotorrad 1 = 4 := by
  decide

/-! ## Zuständigkeit von Bund und Ländern -/

/-- **Frage:** Kann es eine Angelegenheit geben, für die weder der Bund noch die Länder zuständig
    sind?
    **Antwort:** Nein, gleich wie die Kompetenzkataloge der Art 10 bis 14 B-VG aussehen
    (Generalklausel des Art 15 Abs 1 B-VG). -/
theorem keine_kompetenzluecke {A : Type} (bundesKompetenz : A → Bool) :
    ¬ ∃ a, BVG.Kompetenz.zustaendig bundesKompetenz a ≠ .bund ∧
      BVG.Kompetenz.zustaendig bundesKompetenz a ≠ .land := by
  rintro ⟨a, h1, h2⟩
  rcases BVG.Kompetenz.lueckenlos bundesKompetenz a with h | h <;> contradiction

end AustrianLawLean.Fragen
