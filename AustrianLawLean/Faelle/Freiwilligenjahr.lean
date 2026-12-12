import AustrianLawLean.FreiwG.Dienste
import AustrianLawLean.FreiwG.Sozialjahr
import AustrianLawLean.FreiwG.Traeger
import AustrianLawLean.ZDG.Freiwilligendienst
import AustrianLawLean.FLAG.Freiwilligendienst

/-!
# Fall: Das Sozialjahr nach der Matura statt des Zivildienstes (fiktiv)

## Sachverhalt

Ein Maturant ist am 12. März 2008 geboren, hat im Juni 2026 maturiert und ist zivildienstpflichtig; einen Zuweisungsbescheid hat
er noch nicht. Er schließt am 15. Juli 2026 mit einem anerkannten Träger des Freiwilligen Sozialjahres (15 unabhängige
Einsatzstellen in drei Bereichen, 150 Stunden Begleitprogramm) eine schriftliche Vereinbarung über ein Sozialjahr im
Rettungswesen vom 1. September 2026 bis 30. Juni 2027 (zehn Monate) und legt sie am 20. Juli 2026 der
Zivildienstserviceagentur vor. Er war bei der Einsatzstelle nie erwerbstätig. Der Träger zahlt ihm 551,10 Euro Taschengeld
im Monat, die Hälfte davon aus Eigenmitteln; er ist 34 Stunden in der Woche im Dienst und fährt mit dem Zug zur
Rettungsstelle. Seine Eltern beziehen Familienbeihilfe für ihn.

Variante: Er bricht das Sozialjahr nach sieben Monaten wegen einer schweren Erkrankung ab.

## Was der Fall zeigt

* **Teilnahme (§ 7 FreiwG):** Er ist bei Beginn 18, hat keine Berufsausbildung abgeschlossen und leistet zehn Monate im
  Inland: zulässig (`fall_teilnahme`). 34 Wochenstunden sind gerade noch erlaubt.
* **Taschengeld und Zuwendung (§ 8 Abs 4 Z 6 FreiwG):** 551,10 Euro sind das Höchstmaß; weil der Träger 100 % zahlt und die
  Hälfte selbst trägt, kann der Bund ihn unterstützen, einen Anspruch hat der Träger nicht (`fall_taschengeld`).
* **Freistellung (§ 13 Abs 1 FreiwG):** 21 Tage (Lesart: anteilig aufgerundet), und Freifahrt nach § 13a
  (`fall_freistellung_freifahrt`).
* **Zivildienst (§ 12c ZDG):** Die Vereinbarung lag vor dem Zuweisungsbescheid vor: Bis zum Tag vor dem
  28. Geburtstag (11. März 2036) wird er nicht herangezogen, am Geburtstag selbst ist das 28. Lebensjahr vollendet
  (Lesart wie in `ZDG.Dauer`, siehe `ZDG.Freiwilligendienst`). Legt er nach dem Sozialjahr das Zertifikat vor (etwa am 15. Juli 2027,
  lange vor dem 30. Geburtstag), ist er nicht mehr heranzuziehen (`fall_zivildienst`).
* **Familienbeihilfe (§ 2 Abs 1 lit l FLAG):** Er ist volljährig und unter 24 und nimmt an einem Sozialjahr teil: Grund
  für Familienbeihilfe (`fall_familienbeihilfe`); als 17-Jähriger hätte lit a gegolten.
* **Variante (Spannung):** Nach sieben Monaten Abbruch wegen Krankheit bleibt der Restdienst offen. Nach BVwG W208
  2251847-1 (nicht tragende Passage, die Sache wurde aus einem anderen Grund zurückverwiesen) ist eine plötzliche
  schwere Erkrankung nicht zu vertreten (vier Monate Zivildienst), nach BVwG W213 2232298-1
  zu vertreten (neun Monate) (`fall_variante_abbruch`, siehe `ZDG.Freiwilligendienst`). Die vier Monate setzen die Lesart
  voraus, dass nur die Zeit über zwei Monate angerechnet wird; als Schwelle gelesen wären es zwei
  (`ZDG.Freiwilligendienst.anrechnung_lesarten`).

## Verwendete Normen

RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: FreiwG § 7
(`NOR40254763`), § 8 (`NOR40254764`), § 13 (`NOR40254769`), § 13a (`NOR40254798`); ZDG § 12c (`NOR40176866`); FLAG § 2
(`NOR40280887`); ASVG § 5 (`NOR40264322`, Monatsbetrag 2026 aus `ASVG.Pflichtversicherung`).

## Nicht modelliert

* Wann genau der Zuweisungsbescheid erginge; der Fall nimmt an, dass es vor dem 20. Juli 2026 keinen gab.
* Die Höhe der Zuwendung des Bundes, die Sozialversicherung im Sozialjahr, die Einzelheiten der Freifahrt (Klimaticket).
* Die Wertung, ob die Erkrankung in der Variante zu vertreten ist (bleibt offen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Freiwilligenjahr

open Grundlagen Grundlagen.Wertung

/-- Geburtstag des Maturanten. -/
def geburt : Datum := ⟨2008, 3, 12⟩

/-- Die Bewerbung um das Sozialjahr (alle Tatsachen ausgeschrieben). -/
def bewerbung : FreiwG.Sozialjahr.Bewerbung :=
  { alter := 18, berufsausbildungAbgeschlossen := false, schonTeilgenommen := false, monate := 10,
    einsatzstelleImInland := true, erwerbstaetigBeiStelle := false, frueheresErwerbsende := none,
    abschluss := ⟨2026, 7, 15⟩ }

/-- Die Vereinbarung, wie sie der Zivildienstserviceagentur vorliegt. -/
def vereinbarung : ZDG.Freiwilligendienst.Vereinbarung :=
  { dienst := .sozialjahr, traegerAnerkannt := true, durchgehendMonate := 10, vorlage := .vorZuweisungsbescheid,
    formmangel := false, mangelBehoben := false }

/-- **Teilnahme:** zulässig; 34 Wochenstunden (2040 Minuten) sind erlaubt. -/
theorem fall_teilnahme :
    bewerbung.teilnahme = .ja ∧ FreiwG.Sozialjahr.wochenzeitZulaessig 2040 = true := by decide

open ASVG.Pflichtversicherung in
/-- **Taschengeld:** 551,10 Euro sind zulässig, mit 275,55 Euro Eigenmitteln ist eine Zuwendung möglich. -/
theorem fall_taschengeld :
    FreiwG.Dienste.taschengeldZulaessig .sozialjahr .inland false grenze2026 55110 = true ∧
    FreiwG.Traeger.zuwendungMoeglich grenze2026 55110 27555 = true := by decide

/-- **Freistellung und Freifahrt:** 21 Tage; Freifahrt im Sozialjahr. -/
theorem fall_freistellung_freifahrt :
    FreiwG.Sozialjahr.freistellungstage 10 = 21 ∧ FreiwG.Dienste.freifahrt .sozialjahr .inland false = true := by
  decide

/-- **Zivildienst:** Bis zum Tag vor dem 28. Geburtstag nicht heranzuziehen, am 28. Geburtstag wieder (Lesart, siehe
    `ZDG.Freiwilligendienst`); mit dem Zertifikat am 15. Juli 2027 nicht mehr heranzuziehen. -/
theorem fall_zivildienst :
    ZDG.Freiwilligendienst.nichtHeranzuziehenAbs1 geburt ⟨2036, 3, 11⟩ vereinbarung = .ja ∧
    ZDG.Freiwilligendienst.nichtHeranzuziehenAbs1 geburt ⟨2036, 3, 12⟩ vereinbarung = .nein ∧
    ZDG.Freiwilligendienst.befreit geburt ⟨.sozialjahr, true, 10, true, ⟨2027, 7, 15⟩⟩ = true := by decide

/-- **Familienbeihilfe:** Grund nach lit l mit 18 Jahren im Sozialjahr; mit 17 Jahren Grund nach lit a. -/
theorem fall_familienbeihilfe :
    FLAG.Freiwilligendienst.litL 18 (.dienst .sozialjahr) = true ∧
    FLAG.Freiwilligendienst.grund 17 (.dienst .sozialjahr) = true := by decide

/-- **Variante:** Abbruch nach sieben Monaten wegen Krankheit, Zivildienst mit Antritt 2027 (neun Monate): offen; vier
    Monate, wenn nicht zu vertreten; neun, wenn zu vertreten. -/
theorem fall_variante_abbruch :
    ZDG.Freiwilligendienst.restdienst ZDG.Freiwilligendienst.zd2027 ⟨7, .offen⟩ = none ∧
    ZDG.Freiwilligendienst.restdienst ZDG.Freiwilligendienst.zd2027 ⟨7, .ja⟩ = some 4 ∧
    ZDG.Freiwilligendienst.restdienst ZDG.Freiwilligendienst.zd2027 ⟨7, .nein⟩ = some 9 := by decide

end AustrianLawLean.Faelle.Freiwilligenjahr
