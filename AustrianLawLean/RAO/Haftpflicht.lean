/-!
# Rechtsanwälte: Berufshaftpflichtversicherung, Mindestversicherungssummen und persönliche Haftung (§ 21a RAO)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Rechtsanwaltsordnung (RAO) § 21a (`NOR40280253`, in Kraft seit 1. August 2026).
Eine später kundgemachte Fassung von § 21a gibt es nicht (abgefragt mit `--datum 2029-06-01`: dieselbe Dokumentnummer). Die Summen für Notare und
Wirtschaftstreuhänder stehen in `NO.Haftpflicht` und `WTBG.Berufsberechtigung`.

Zitate:
* **§ 21a Abs 1 RAO:** „Jeder Rechtsanwalt ist verpflichtet, vor Eintragung in die Liste der Rechtsanwälte dem Ausschuß der Rechtsanwaltskammer nachzuweisen, daß zur Deckung der aus seiner Berufstätigkeit gegen ihn entstehenden Schadenersatzansprüche eine Haftpflichtversicherung bei einem zum Geschäftsbetrieb in Österreich berechtigten Versicherer besteht. Er hat die Versicherung während der Dauer seiner Berufstätigkeit aufrechtzuerhalten und dies der Rechtsanwaltskammer auf Verlangen nachzuweisen. Die Verpflichtung zur Aufrechterhaltung der Versicherung entfällt während des Ruhens der Berechtigung zur Ausübung der Rechtsanwaltschaft (§ 34 Abs. 2).“
* **§ 21a Abs 2 RAO:** „Kommt der Rechtsanwalt seiner Verpflichtung zur Aufrechterhaltung der Haftpflichtversicherung trotz Aufforderung durch den Ausschuß der Rechtsanwaltskammer nicht nach, so hat ihm der Ausschuß bis zur Erbringung des Nachweises über die Erfüllung dieser Verpflichtung die Ausübung der Rechtsanwaltschaft zu untersagen.“
* **§ 21a Abs 3 RAO:** „Die Mindestversicherungssumme hat insgesamt 400 000 Euro für jeden Versicherungsfall zu betragen. Bei einer Rechtsanwalts-Partnerschaft muß die Versicherung auch Schadenersatzansprüche decken, die gegen einen Rechtsanwalt auf Grund seiner Gesellschafterstellung bestehen.“
* **§ 21a Abs 4 RAO:** „Bei einer Rechtsanwalts-Gesellschaft in Form einer Gesellschaft mit beschränkter Haftung, einer Flexiblen Kapitalgesellschaft oder einer Rechtsanwalts-Partnerschaft, deren einziger Komplementär eine Gesellschaft mit beschränkter Haftung oder eine Flexible Kapitalgesellschaft ist, muss die Mindestversicherungssumme insgesamt 2 400 000 Euro für jeden Versicherungsfall betragen. Wird die Berufshaftpflichtversicherung nicht oder nicht im vorgeschriebenen Umfang unterhalten, so haften neben der Gesellschaft auch die Rechtsanwalts-Gesellschafter unabhängig davon, ob ihnen ein Verschulden vorzuwerfen ist, persönlich in Höhe des fehlenden Versicherungsschutzes.“
* **§ 21a Abs 5 RAO:** „Der Ausschluß oder eine zeitliche Begrenzung der Nachhaftung des Versicherers ist unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "RAO §21a" --gericht Justiz --text` (5 Rechtssätze gelesen).
* **OGH RS0133397 (1 Ob 137/20h):** Die Vertrauensschadenversicherung der Kammer schließt eine „Lücke“ der Berufshaftpflichtversicherung: „In deren Rahmen besteht nämlich keine Deckung für Schäden, die durch wissentliches Abweichen von Gesetz, Vorschrift, Anweisung oder Bedingungen des Machtgebers oder durch sonstige wissentliche Pflichtverletzung verursacht werden.“ Das Modell rechnet nur die Mindestsumme je Versicherungsfall, nicht den Deckungsumfang.
* **OGH RS0129673 (7 Ob 70/14s):** Ein Dauerverstoß ist nur ein einziger Versicherungsfall. Das ist für die Frage wichtig, wie oft die Mindestsumme zur Verfügung steht (Modell: je Versicherungsfall eine Summe; was ein Versicherungsfall ist, ist nicht modelliert).

## Befunde

* Die Mindestversicherungssumme ist für Gesellschaften in Kapitalform sechsmal so hoch wie für den Einzelanwalt (`mindestsumme_kapitalform_sechsfach`): 2 400 000 Euro gegen 400 000 Euro je Versicherungsfall.
* Die persönliche Haftung der Gesellschafter nach Abs 4 Satz 2 ist im Wortlaut nur „in Höhe des fehlenden Versicherungsschutzes“ geregelt. Als **Lesart** (Issue #161, teilweise: Materialien, siehe unten) rechnet das Modell die Höhe als den Teil des Schadens, der bis zur Mindestsumme gedeckt sein müsste und nicht gedeckt ist (`persoenlicheHaftung`). Dann ist sie nie höher als die Mindestsumme (`haftung_hoechstens_mindestsumme`), fällt mit jeder höheren Versicherungssumme (`haftung_fallend_in_summe`) und ist null, wenn die Mindestsumme versichert ist (`keine_haftung_bei_ausreichender_summe`).
* Sätze, die nur die Definition entfalten (ausgewiesen): `genuegt_iff`, `untersagung_nur_nach_aufforderung`, `ruhen_befreit`.

## Annahmen und Lesarten

* Beträge in Cent (Euro mal 100). Die Fassung ist die vom 1. August 2026; die Zahlen 400 000 und 2 400 000 stehen im Wortlaut.
* **Lesart zur Höhe der persönlichen Haftung** (Abs 4 Satz 2), siehe Befunde: Die Rechtsprechung dazu wurde im RIS nicht gefunden (abgefragt: `RAO §21a`, 5 Rechtssätze, keiner zu Abs 4).
  **Materialien (Issue #161, teilweise):** Die Regierungsvorlage zur Einführung der Rechtsanwalts-GmbH (1638 der Beilagen XX. GP, BGBl. I Nr. 71/1999, Erläuterungen zu § 21a Abs 4, gelesen unter parlament.gv.at/dokument/XX/I/1638/fnameorig_140566.html) sagt: „Wird die Berufshaftpflichtversicherung von der GmbH nicht oder nicht in dem vorgeschriebenen Umfang unterhalten und wird aus diesem Grund der Schaden eines Klienten nicht von der Berufshaftpflichtversicherung abgedeckt, sollen neben der Gesellschaft auch die geschäftsführenden Gesellschafter persönlich in Höhe des fehlenden Versicherungsschutzes haften, und zwar unabhängig davon, ob ihnen ein Verschulden vorzuwerfen ist oder nicht.“ Das stützt den Ansatz beim ungedeckten Schadensteil („aus diesem Grund“ nicht abgedeckt), entscheidet aber nicht, ob die Haftung bei einem Schaden über der Mindestsumme bei dieser gedeckelt ist (das Modell deckelt, Lesart); die Materialien binden nicht. Sie sprechen von den „geschäftsführenden“ Gesellschaftern, der Gesetzeswortlaut von den „Rechtsanwalts-Gesellschaftern“ (nicht modelliert). Eine Entscheidung des OGH oder anderer Höchstgerichte zu Abs 4 Satz 2 fand sich auch im RIS-Volltext nicht (Suche „fehlenden Versicherungsschutzes“: nur ein Rechtssatz von 1982 ohne Bezug).
* Die Untersagung nach Abs 2 verlangt die Aufforderung durch den Ausschuss und das Fehlen des Nachweises; „bis zur Erbringung des Nachweises“ ist nicht als Zeitraum modelliert.

## Nicht modelliert

* Der Deckungsumfang der Versicherung, die Meldepflicht der Versicherer (Abs 6), die Nachhaftung (Abs 5: das Verbot eines Ausschlusses oder einer zeitlichen Begrenzung ist nur Text, keine Rechenregel), der Begriff des Versicherungsfalls, Gesellschafterhaftung außerhalb von Abs 4, die Vertrauensschadenversicherung der Kammer (§ 23 Abs 6 RAO).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.RAO.Haftpflicht

/-- Form der Kanzlei, soweit sie die Mindestversicherungssumme bestimmt (§ 21a Abs 3 und 4 RAO). -/
inductive Kanzleiform where
  /-- Einzelanwalt oder Rechtsanwalts-Partnerschaft ohne Kapitalgesellschaft als einzigen Komplementär (Abs 3). -/
  | einzelanwaltOderPartnerschaft
  /-- Rechtsanwalts-Gesellschaft in Form einer GmbH oder einer Flexiblen Kapitalgesellschaft (Abs 4 Satz 1). -/
  | kapitalgesellschaft
  /-- Rechtsanwalts-Partnerschaft, deren einziger Komplementär eine GmbH oder Flexible Kapitalgesellschaft ist (Abs 4 Satz 1). -/
  | partnerschaftNurKapitalKomplementaer
  deriving DecidableEq, Repr

/-- § 21a Abs 3 und 4 RAO: Mindestversicherungssumme je Versicherungsfall in Cent (400 000 Euro, in den Fällen des Abs 4 2 400 000 Euro). -/
def mindestsummeCent : Kanzleiform → Nat
  | .einzelanwaltOderPartnerschaft => 40000000
  | .kapitalgesellschaft => 240000000
  | .partnerschaftNurKapitalKomplementaer => 240000000

/-- § 21a Abs 3 und 4 RAO: Die Versicherungssumme (in Cent je Versicherungsfall) genügt, wenn sie die Mindestsumme erreicht („hat zu betragen“ gelesen als mindestens). -/
def genuegt (f : Kanzleiform) (summeCent : Nat) : Bool := mindestsummeCent f ≤ summeCent

/-- Folge eines Mangels der Versicherung nach § 21a Abs 2 RAO. -/
inductive Folge where
  /-- Keine Untersagung nach Abs 2: Versicherung besteht, die Pflicht ruht oder es fehlt die Aufforderung. -/
  | keine
  /-- Der Ausschuss hat die Ausübung der Rechtsanwaltschaft zu untersagen, bis der Nachweis erbracht ist. -/
  | ausuebungUntersagen
  deriving DecidableEq, Repr

/-- § 21a Abs 1 Satz 3 und Abs 2 RAO: Untersagung nur, wenn die Pflicht besteht (die Berechtigung ruht nicht), die Versicherung nicht aufrechterhalten ist und der Ausschuss aufgefordert hat. -/
def folge (ruht aufrechterhalten aufgefordert : Bool) : Folge :=
  if !ruht && !aufrechterhalten && aufgefordert then .ausuebungUntersagen else .keine

/-- § 21a Abs 4 Satz 2 RAO (**Lesart**, Issue #161, teilweise: Materialien stützen den ungedeckten Schadensteil, nicht die Obergrenze): Persönliche Haftung der Rechtsanwalts-Gesellschafter in Cent bei einem Schaden `schadenCent`, wenn nur `summeCent` versichert ist: der Teil des Schadens, der bis zur Mindestsumme gedeckt sein müsste und nicht gedeckt ist.
    Für den Einzelanwalt und die Partnerschaft nach Abs 3 gibt es diese Haftung nicht. -/
def persoenlicheHaftung (f : Kanzleiform) (summeCent schadenCent : Nat) : Nat :=
  match f with
  | .einzelanwaltOderPartnerschaft => 0
  | _ => min schadenCent (mindestsummeCent f) - min schadenCent summeCent

/-- Befund: Die Mindestsumme einer Rechtsanwalts-GmbH ist sechsmal so hoch wie die des Einzelanwalts. -/
theorem mindestsumme_kapitalform_sechsfach :
    mindestsummeCent .kapitalgesellschaft = 6 * mindestsummeCent .einzelanwaltOderPartnerschaft := by decide

/-- (ausgewiesen: entfaltet `genuegt`) Die Summe genügt genau dann, wenn sie die Mindestsumme erreicht. -/
theorem genuegt_iff (f : Kanzleiform) (s : Nat) : genuegt f s = true ↔ mindestsummeCent f ≤ s := by
  simp [genuegt]

/-- (ausgewiesen: entfaltet `folge`) Wer nicht aufgefordert wurde, wird nicht untersagt. -/
theorem untersagung_nur_nach_aufforderung (ruht aufrechterhalten : Bool) :
    folge ruht aufrechterhalten false = .keine := by
  cases ruht <;> cases aufrechterhalten <;> decide

/-- (ausgewiesen: entfaltet `folge`) Während des Ruhens der Berechtigung entfällt die Pflicht (Abs 1 Satz 3), also auch die Untersagung. -/
theorem ruhen_befreit (aufrechterhalten aufgefordert : Bool) :
    folge true aufrechterhalten aufgefordert = .keine := by
  cases aufrechterhalten <;> cases aufgefordert <;> decide

/-- Befund: Ist die Mindestsumme versichert, bleibt keine persönliche Haftung nach Abs 4 Satz 2 (Lesart). -/
theorem keine_haftung_bei_ausreichender_summe (f : Kanzleiform) (s schaden : Nat) (h : mindestsummeCent f ≤ s) :
    persoenlicheHaftung f s schaden = 0 := by
  unfold persoenlicheHaftung
  split <;> omega

/-- Befund: Die persönliche Haftung ist nie höher als die Mindestsumme (Lesart). -/
theorem haftung_hoechstens_mindestsumme (f : Kanzleiform) (s schaden : Nat) :
    persoenlicheHaftung f s schaden ≤ mindestsummeCent f := by
  unfold persoenlicheHaftung
  split
  · exact Nat.zero_le _
  · omega

/-- Befund: Mehr Versicherung bedeutet nie mehr persönliche Haftung (Lesart). -/
theorem haftung_fallend_in_summe (f : Kanzleiform) (s1 s2 schaden : Nat) (h : s1 ≤ s2) :
    persoenlicheHaftung f s2 schaden ≤ persoenlicheHaftung f s1 schaden := by
  unfold persoenlicheHaftung
  split <;> omega

/-- Ohne jede Versicherung haften die Gesellschafter einer Rechtsanwalts-GmbH bis zur Mindestsumme, höchstens aber in Höhe des Schadens (Lesart). -/
theorem haftung_ohne_versicherung (schaden : Nat) :
    persoenlicheHaftung .kapitalgesellschaft 0 schaden = min schaden 240000000 := by
  simp [persoenlicheHaftung, mindestsummeCent]

example :
    genuegt .einzelanwaltOderPartnerschaft 40000000 = true ∧ genuegt .einzelanwaltOderPartnerschaft 39999999 = false ∧
    genuegt .kapitalgesellschaft 100000000 = false ∧ genuegt .kapitalgesellschaft 240000000 = true := by
  decide

example :
    folge false false true = .ausuebungUntersagen ∧ folge false true true = .keine ∧ folge true false true = .keine ∧
    folge false false false = .keine := by
  decide

/-- Rechtsanwalts-GmbH mit 1 000 000 Euro Versicherungssumme und 1 800 000 Euro Schaden: Die Gesellschafter haften (Lesart) in Höhe von 800 000 Euro; mit einer Summe von 2 400 000 Euro gar nicht;
    der Einzelanwalt kennt diese Haftung nicht. -/
example :
    persoenlicheHaftung .kapitalgesellschaft 100000000 180000000 = 80000000 ∧
    persoenlicheHaftung .kapitalgesellschaft 240000000 180000000 = 0 ∧
    persoenlicheHaftung .einzelanwaltOderPartnerschaft 0 180000000 = 0 := by
  decide

end AustrianLawLean.RAO.Haftpflicht
