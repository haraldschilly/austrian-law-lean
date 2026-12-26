import AustrianLawLean.VersVG.Hagel
import AustrianLawLean.VersVG.Hypothek

/-!
# Fragen: Brand, Hagel und das Haus auf Kredit

Beispielfragen zu `VersVG.Feuer`, `VersVG.Hypothek` und `VersVG.Hagel` (§§ 81 bis 115a VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungFeuer

open AustrianLawLean.Grundlagen (Datum)

open VersVG.Feuer in
/-- **Frage:** In Ihrer Küche hat es am Montag gebrannt. Bis wann müssen Sie das der Feuerversicherung melden? **Antwort:** Wenn Sie die Meldung bis Donnerstag absenden, sind Sie jedenfalls rechtzeitig. Haben Sie erst später vom Brand erfahren, melden Sie ihn sofort; auch das genügt. Eine kürzere Frist im Vertrag hilft dem Versicherer in der Regel nicht. -/
theorem frage_brand_melden :
    rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 8⟩ false = .ja ∧ rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ false = .nein ∧
    rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 19⟩ true = .ja ∧ meldeklausel .schlechter false = false := by decide +kernel

open VersVG.Feuer in
/-- **Frage:** Die Feuerwehr hat den Brand gelöscht, das Wasser hat Ihre Möbel zerstört. Zahlt die Feuerversicherung auch das? **Antwort:** Ja, Schäden durch das Löschen und Ausräumen gehören dazu, ebenso Sachen, die dabei verschwinden. Nach dem Gesetz bekommen Sie den Zeitwert; den Neuwert nur, wenn er im Vertrag steht. -/
theorem frage_loeschwasser :
    gedeckt (.feuer false) .loeschen = true ∧ gedeckt (.feuer false) .abhanden = true ∧
    wert false 300000 120000 = 180000 ∧ wert true 300000 120000 = 300000 := by decide

open VersVG.Feuer in
/-- **Frage:** Der Feuerversicherer prüft Ihren Brandschaden seit Monaten. Bekommen Sie für die Wartezeit etwas? **Antwort:** Ja, vier Prozent Zinsen im Jahr, sobald seit Ihrer Meldung ein Monat vorbei ist. Das gilt auch, wenn das Geld noch nicht fällig ist. Halten Sie selbst die Prüfung in diesem Monat schuldhaft auf, beginnen die Zinsen um diese Zeit später. -/
theorem frage_brandschaden_zinsen :
    zinssatz ⟨2026, 10, 5⟩ none none 0 ⟨2026, 11, 5⟩ = 0 ∧ zinssatz ⟨2026, 10, 5⟩ none none 0 ⟨2026, 11, 6⟩ = 400 ∧
    zinssatz ⟨2026, 10, 5⟩ (some ⟨⟨2026, 10, 20⟩, 10⟩) none 0 ⟨2026, 11, 15⟩ = 0 ∧
    zinssatz ⟨2026, 10, 5⟩ (some ⟨⟨2026, 10, 20⟩, 10⟩) none 0 ⟨2026, 11, 16⟩ = 400 := by decide

open VersVG.Hypothek in
/-- **Frage:** Ihr Haus ist abgebrannt. Im Vertrag steht, dass Sie das Geld nur für den Wiederaufbau bekommen. Wann muss der Versicherer zahlen? **Antwort:** Sobald der Wiederaufbau gesichert ist, also kein vernünftiger Zweifel mehr daran besteht. Ein bindender Vertrag mit einer Baufirma reicht meistens, ein Kostenvoranschlag nicht. Solange er nicht gesichert ist, können Ihre Gläubiger das Geld pfänden. Ist er gesichert, können sie es bis zum Wiederaufbau nicht mehr, außer etwa die Baufirma, die für das Haus arbeitet. -/
theorem frage_wiederaufbau :
    kannVerlangen true false = false ∧ kannVerlangen true true = true ∧ pfaendbar true false false .anderer = true ∧
    pfaendbar true true false .anderer = false ∧ pfaendbar true true false .handwerker = true := by decide

open VersVG.Hypothek in
/-- **Frage:** Ihr Haus ist mit einem Kredit belastet und abgebrannt. Zahlt die Versicherung an Sie? **Antwort:** Nicht ohne Weiteres. Hat die Bank ihre Hypothek beim Versicherer angemeldet, muss sie schriftlich zustimmen. Sonst wartet der Versicherer nach der Anzeige an die Bank einen Monat, ob sie widerspricht. Gibt es das Geld nach dem Vertrag nur für den Wiederaufbau und ist dieser gesichert, geht es vielleicht auch ohne die Bank; entschieden ist das nicht, verlassen Sie sich nicht darauf. Steht das Haus wieder, braucht es das alles nicht. -/
theorem frage_haus_mit_kredit_abgebrannt :
    zahlungWirkt false false false { bank with angemeldet := true } ⟨2026, 11, 6⟩ = .nein ∧
    zahlungWirkt false false false { bank with angemeldet := true, zugestimmt := true } ⟨2026, 11, 6⟩ = .ja ∧
    zahlungWirkt true true false { bank with angemeldet := true } ⟨2026, 11, 6⟩ = .offen ∧
    zahlungWirkt false false false bank ⟨2026, 11, 5⟩ = .nein ∧ zahlungWirkt false false false bank ⟨2026, 11, 6⟩ = .ja ∧
    zahlungWirkt false false true { bank with angemeldet := true } ⟨2026, 11, 6⟩ = .ja := by decide +kernel

open VersVG.Hypothek in
/-- **Frage:** Sie wollen die Feuerversicherung Ihres Hauses kündigen, auf dem noch ein Kredit liegt. Geht das ohne die Bank? **Antwort:** Nein, wenn sie ihre Hypothek beim Versicherer angemeldet hat. Sie müssen spätestens einen Monat vor dem Ende des Vertrags nachweisen, dass die Bank zustimmt; ohne ausreichenden Grund darf sie das nach dem Gesetz nicht verweigern. Haben Sie den Kredit abbezahlt und war das Pfandrecht gelöscht, bevor Sie spätestens kündigen mussten, weisen Sie stattdessen das nach. Hat die Bank nichts angemeldet, brauchen Sie sie nicht. Kündigen Sie wegen eines Schadens oder weil Sie das Haus gerade gekauft haben, brauchen Sie die Zustimmung nicht. -/
theorem frage_feuerversicherung_kuendigen :
    kundeKannKuendigen true false none ⟨2026, 12, 31⟩ = false ∧ kundeKannKuendigen true false (some ⟨2026, 11, 30⟩) ⟨2026, 12, 31⟩ = true ∧
    kundeKannKuendigen true false (some ⟨2026, 12, 1⟩) ⟨2026, 12, 31⟩ = false ∧ kundeKannKuendigen true true none ⟨2026, 12, 31⟩ = true ∧
    kundeKannKuendigen false false none ⟨2026, 12, 31⟩ = true := by decide

open VersVG.Hagel in
/-- **Frage:** Der Hagel hat Ihren Weingarten getroffen. Dürfen Sie gleich weiterarbeiten? **Antwort:** Nur eingeschränkt. Erlaubt ist, was nicht warten kann oder wem der Versicherer zustimmt. Alles andere muss warten, bis der Schaden festgestellt ist. Melden Sie den Hagel binnen vier Tagen; es zählt der Tag, an dem Sie die Meldung absenden. -/
theorem frage_hagel_weingarten :
    darfAendern false false true = true ∧ darfAendern false false false = false ∧ darfAendern false true false = true ∧ darfAendern true false false = true ∧
    rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 10⟩ false = .ja ∧ rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 11⟩ false = .nein := by decide +kernel

end AustrianLawLean.Fragen.VersicherungFeuer
