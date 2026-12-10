import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.Grundlagen.Datum

/-!
# Praxisfall 7: Handelsangestellte tritt am 2. 6. 2022 aus, die Kündigungsfrist richtet sich nach dem letztmöglichen Kündigungstag

Der OGH rechnet die Dienstjahre nicht am Tag der Erklärung, sondern am letztmöglichen Kündigungstag und kommt so auf vier statt drei Monate Frist; das
Modell kommt mit derselben Stichtagsregel zum selben Ergebnis.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** OGH 8 ObS 5/23b, 26. 6. 2024 (Urteil, der Revision der Angestellten wurde Folge gegeben)
* **ECLI:** ECLI:AT:OGH0002:2024:008OBS00005.23B.0626.000
* **RIS-Dokumentnummer:** JJT_20240626_OGH0002_008OBS00005_23B0000_000
* **Angewandte Rechtssätze:** RS0028823 (`JJR_19530421_OGH0002_0040OB00081_5300000_001`; 4 Ob 81/53 bis 8 ObS 4/24g, neun Entscheidungen): „Die Dauer der
  Kündigungsfrist richtet sich nach den Verhältnissen im Zeitpunkt der Kündigung.“ Und RS0134935 (`JJR_20240626_OGH0002_008OBS00005_23B0000_000`,
  bisher nur diese Entscheidung, die sich auf 4 Ob 81/53, den Stammrechtssatz RS0028823 und Literatur stützt; eine gegenteilige Entscheidung ist im RIS
  nicht zu finden; der Rechtssatz selbst nennt nur diese Entscheidung, die Regel wird aber von weiteren Senatsentscheidungen angewandt, siehe unten, Issue #116 gelöst): „Relevanter Stichtag ist also der Tag, an dem für den anvisierten Endtermin unter Wahrung der kürzeren Frist letztmöglich die
  Kündigung ausgesprochen werden kann. Hat der Arbeitnehmer an diesem Tag bereits das entsprechende Dienstjahr vollendet, dann muss die längere Frist
  eingehalten werden.“
* **Tragende Stelle (RIS-Volltext, Rz 15 bis 17):** „Im hier vorliegenden Fall wäre bei einem anvisierten Kündigungstermin 30. 9. 2022 der letzte die
  kürzere, also dreimonatige Kündigungsfrist wahrende Stichtag des Ausspruchs der 30. 6. 2022 gewesen. An diesem Tag hätte die Klägerin, die am
  19. 6. 2007 ihr Dienstverhältnis begonnen hatte, aber das 15. Dienstjahr bereits vollendet gehabt.“ Und: „Da keine zusätzlichen Kündigungstermine iSd
  § 20 Abs 3 AngG vereinbart waren, hätte am 2. 6. 2022 der Dienstgeber die Klägerin erst zum 31. 12. 2022 kündigen können.“

* **Stütze und Gegenprobe in der Rechtsprechung (selbst im RIS gelesen):** RS0028823 T3 (4 Ob 69/76, 9. 11. 1976): Maßgebend ist der
  „Zeitpunkt, in welchem der Dienstgeber spätestens kündigen konnte“. OGH 9 ObA 60/24z, 21. 11. 2024, Rz 7, übernimmt das für einen weiteren Fall:
  „Das Recht auf eine längere Kündigungsfrist muss bereits in dem Zeitpunkt vorhanden sein, in dem spätestens gekündigt werden konnte (RS0028823,
  zuletzt 8 ObS 5/23b).“ Gegenstück im selben Rechtssatz: T4 (4 Ob 99/82, 21. 9. 1982): Dass der Kündigungstermin „bereits in jene Zeit fiel, in der
  eine sechsmonatige Kündigungsfrist gegolten hätte, ist unerheblich“. Beides ist mit dem Fall vereinbar (es entscheidet der letzte Kündigungstag, nicht der
  Endtermin); das ist eine Lesart, ein Gericht sagt es nicht ausdrücklich. Eine gegenteilige Entscheidung zum Stichtag ist nicht bekannt.
* **Zweite Entscheidung, die die Regel anwendet (Issue #116 gelöst; selbst im RIS gelesen):** OGH 8 ObS 5/24d, 14. 1. 2025
  (`JJT_20250114_OGH0002_008OBS00005_24D0000_000`, ECLI:AT:OGH0002:2025:008OBS00005.24D.0114.000; Arbeiter nach dem KV für Bedienstete der österreichischen
  Seilbahnen, Austritt nach § 25 IO; strittig war, ob es bei der zweiwöchigen Frist nach § 14 Z 2 KV bleibt; die Revision kam auf den Stichtag nicht
  mehr zurück, der OGH verweist in Rz 30 auf 8 ObS 5/23b, „welche das Berufungsgericht zutreffend auf den vorliegenden Fall angewandt hat“), Rz 15: „Dieses Recht muss bereits in dem Zeitpunkt vorhanden sein, in dem spätestens
  gekündigt werden konnte (8 ObS 5/23b Rz 12).“ Und Rz 31: „Relevanter Stichtag ist der Tag, an dem für den anvisierten Endtermin unter Wahrung der
  kürzeren Frist die Kündigung durch den Arbeitgeber letztmöglich ausgesprochen werden könnte. Der letzte Tag zur Wahrung der zweiwöchigen Frist zur
  Kündigung zum 13. 8. 2023 wäre hier der 30. 7. 2023 gewesen, an dem der Kläger aber das zweite Dienstjahr noch nicht vollendet hatte.“ Das ist zugleich die
  Gegenprobe zur Grenze: Dort bleibt es bei der kürzeren Frist, weil das Dienstjahr am Stichtag noch nicht vollendet war. Das Modell rechnet die Stufen des
  § 20 Abs 2 AngG, nicht die des KV; die Stichtagsregel ist aber dieselbe. Der OGH wendet sie damit (8 ObS 5/23b, 8 ObS 5/24d, 9 ObA 60/24z) in drei
  Senatsentscheidungen an. Das OLG Graz, 12. 3. 2026, 7 Ra 1/26k (`JJT_20260312_OLG0639_0070RA00001_26K0000_000`, kein Höchstgericht, nur Hinweis), übernimmt
  sie für eine vertragliche Frist nach vollendetem ersten Dienstjahr. 8 ObS 4/24g (27. 2. 2025), das RS0028823 ebenfalls führt, nennt nur den Grundsatz „nach den
  Verhältnissen im Zeitpunkt der Kündigung“ (Rz 14) und wendet den Stichtag nicht an.

## Sachverhalt

Eine Handelsangestellte (die Klägerin) war von 19. 6. 2007 bis 2. 6. 2022 beschäftigt. Nach der Eröffnung des Insolvenzverfahrens über das Vermögen der
Dienstgeberin am 29. 4. 2022 erklärte sie am 2. 6. 2022 den vorzeitigen Austritt nach § 25 IO. Zusätzliche Kündigungstermine waren nicht vereinbart. Sie
verlangte Kündigungsentschädigung und Urlaubsersatzleistung für 1. 10. bis 31. 12. 2022 als Insolvenz-Entgelt; die Vorinstanzen wiesen das ab, weil sie von
einer Frist von nur drei Monaten ausgingen.

## Wertungen des Gerichts

* Das Maß der Kündigungsentschädigung richtet sich nach der hypothetischen Arbeitgeberkündigung (RS0120259, Rz 9 f); die Angestellte ist so zu stellen,
  als hätte der Dienstgeber ordnungsgemäß gekündigt.
* Stichtag ist der letztmögliche Kündigungstag für den anvisierten Endtermin unter Wahrung der kürzeren Frist: hier der 30. 6. 2022 (Rz 14 und 15). Das
  Modell erhält diesen Stichtag als Eingabe; die Berechnung des Stichtags aus dem Endtermin ist nicht modelliert (`stichtag_zum_endtermin` prüft nur,
  dass der 30. 6. 2022 der letzte Tag ist, von dem aus drei Monate noch den 30. 9. 2022 erreichen).

## Ergebnis

Spruch: Das Insolvenz-Entgelt von 2.553 Euro wird zugesprochen, weil die Frist vier Monate beträgt und der Dienstgeber erst zum 31. 12. 2022 hätte kündigen
können. Modell: Am 30. 6. 2022 sind 15 Dienstjahre vollendet, die Frist ist `monate 4`; hätte man den Erklärungstag (2. 6. 2022, 14 vollendete Jahre)
genommen, ergäben sich nur drei Monate, die Ansicht der Vorinstanzen. Modell und Gericht stimmen in der Frist überein; der Endtermin ist nicht nachgerechnet.

## Verwendete Module

* `AustrianLawLean.AngG.Arbeitsvertrag`: `gesetzlicheAgFrist`, `agFristNachStichtag`, `FristDauer`.
* `AustrianLawLean.Grundlagen.Datum`: `Datum.plusJahre`, `Datum.toTag`.

## Nicht nachgerechnet

Der Quartalstermin 31. 12. 2022 (die Kündigungstermine nach § 20 Abs 2 AngG sind im Modul nur als Auswahl `Kuendigungstermin`, nicht als Rechnung
vorhanden), die Höhe der Kündigungsentschädigung, die Urlaubsersatzleistung, das Insolvenz-Entgelt nach dem IESG und die Kosten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.KuendigungsfristStichtag1

open AustrianLawLean.AngG.Arbeitsvertrag
open AustrianLawLean.Grundlagen

/-- Hilfsrechnung dieses Praxisfalls: Zahl der am `stichtag` vollendeten Dienstjahre (ein Dienstjahr ist vollendet, wenn der gleiche Kalendertag
    des Folgejahres erreicht ist). -/
def vollendeteDienstjahre (beginn stichtag : Datum) : Nat :=
  ((List.range 60).filter (fun n => 1 ≤ n && decide (Datum.toTag (Datum.plusJahre beginn n) ≤ Datum.toTag stichtag))).length

/-- Beginn des Dienstverhältnisses: 19. 6. 2007. -/
def beginn : Datum := ⟨2007, 6, 19⟩

/-- Tag der Austrittserklärung: 2. 6. 2022. -/
def erklaerungstag : Datum := ⟨2022, 6, 2⟩

/-- Letztmöglicher Kündigungstag für den Endtermin 30. 9. 2022 unter Wahrung der dreimonatigen Frist (Rz 15). -/
def stichtag : Datum := ⟨2022, 6, 30⟩

/-- **Frage:** Beträgt die Kündigungsfrist der Dienstgeberin gegenüber einer Handelsangestellten, die am 19. 6. 2007 eingetreten ist und am 2. 6. 2022 austritt, vier Monate, wenn der anvisierte Endtermin der 30. 9. 2022 ist? **Antwort:** Ja, es sind vier Monate, weil am letztmöglichen Kündigungstag (30. 6. 2022) das 15. Dienstjahr vollendet war; so hat es der OGH entschieden (8 ObS 5/23b). -/
theorem frist_wie_entschieden :
    vollendeteDienstjahre beginn stichtag = 15 ∧
    agFristNachStichtag (vollendeteDienstjahre beginn erklaerungstag) (vollendeteDienstjahre beginn stichtag) = .monate 4 ∧
    gesetzlicheAgFrist .angestellter (vollendeteDienstjahre beginn stichtag) = .monate 4 := by
  decide

/-- **Frage:** Ist der 30. 6. 2022 der letzte Tag, an dem die Dienstgeberin mit der dreimonatigen Frist noch zum 30. 9. 2022 kündigen konnte? **Antwort:** Ja, drei Monate nach dem 30. 6. 2022 ist der 30. 9. 2022, drei Monate nach dem 1. 7. 2022 erst der 1. 10. 2022 (eine Rechnung des Modells mit `plusMonate`; die Quartalstermine des § 20 Abs 2 AngG sind nicht modelliert und der Endtermin ist vorgegeben). -/
theorem stichtag_zum_endtermin :
    Datum.plusMonate stichtag 3 = ⟨2022, 9, 30⟩ ∧ Datum.plusMonate ⟨2022, 7, 1⟩ 3 = ⟨2022, 10, 1⟩ := by
  decide

/-- **Frage:** Wären es nur drei Monate, wenn man die am Tag der Austrittserklärung vollendeten Dienstjahre nähme? **Antwort:** Ja, am 2. 6. 2022 waren erst 14 Dienstjahre vollendet, das wäre die Ansicht der Vorinstanzen gewesen, der der OGH nicht gefolgt ist. -/
theorem frist_gegenstueck :
    vollendeteDienstjahre beginn erklaerungstag = 14 ∧
    gesetzlicheAgFrist .angestellter (vollendeteDienstjahre beginn erklaerungstag) = .monate 3 := by
  decide

end AustrianLawLean.Praxisfaelle.KuendigungsfristStichtag1
