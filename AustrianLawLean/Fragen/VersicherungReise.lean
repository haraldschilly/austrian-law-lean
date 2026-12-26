import AustrianLawLean.VersVG.Obliegenheit
import AustrianLawLean.VersVG.Praemienverzug
import AustrianLawLean.VersVG.Beendigung
import AustrianLawLean.PRG.Begriff
import AustrianLawLean.PRG.Preis
import AustrianLawLean.PRG.Ruecktritt
import AustrianLawLean.PRG.Gewaehrleistung

/-!
# Fragen: Versicherung und Pauschalreise

Beispielfragen an die Module von AP 32 (VersVG, PRG). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungReise

/-! ## Versicherung: Obliegenheit und Prämie -/

open VersVG.Obliegenheit in
/-- **Frage:** Meine Haushaltsversicherung verlangt in den Bedingungen ein Sicherheitsschloss. Ich habe es
    aus Schlamperei nicht angebracht, der Einbrecher kam aber durchs Fenster. Zahlt die Versicherung
    trotzdem? **Antwort:** Ja, bei einer Obliegenheit zur Gefahrminderung kann sich der Versicherer nicht auf
    die vereinbarte Leistungsfreiheit berufen, wenn die Verletzung keinen Einfluss auf den Eintritt des
    Versicherungsfalls hatte (§ 6 Abs 2 VersVG). Hatte sie Einfluss, ist der Versicherer nur „soweit“ frei,
    und nur wenn er binnen eines Monats nach Kenntnis gekündigt hat (§ 6 Abs 1). -/
theorem frage_sicherheitsschloss :
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .leichteFahrlaessigkeit,
            zweck := { gefahrminderung := true }, einfluss := false,
            kuendigung := some ⟨2027, 3, 22⟩, kenntnis := ⟨2027, 3, 1⟩ } = .keineLeistungsfreiheit := by
  decide

open VersVG.Praemienverzug in
/-- **Frage:** Die Versicherung hat Ihnen schriftlich zehn Tage Zeit gegeben, die offene Folgeprämie zu zahlen, und auf die Folgen
    hingewiesen. Zwei Tage nach Ablauf gibt es einen Schaden. Muss sie zahlen? **Antwort:** Ja, die Frist war zu kurz: Sie muss
    mindestens zwei Wochen betragen (in der Feuerversicherung für ein Gebäude einen Monat), sonst bleibt der Schutz bestehen. Mit 14 Tagen müsste die Versicherung nicht zahlen, außer Sie
    waren ohne Ihre Schuld an der Zahlung verhindert oder es fehlt nur ein kleiner Rest von höchstens zehn Prozent der Jahresprämie
    und höchstens 60 Euro. Endet die Frist an einem Samstag, Sonntag oder Feiertag, haben Sie bis zum nächsten Werktag Zeit. -/
theorem frage_zahlungsfrist_zehn_tage :
    let m (tage : Nat) (zugang : AustrianLawLean.Grundlagen.Datum) : Fristbestimmung := ⟨⟨2026, 9, 1⟩, true, tage, true, .richtig, zugang, none, false⟩
    leistungsfreiFolge (m 10 ⟨2026, 10, 6⟩) ⟨2026, 10, 18⟩ ⟨false, false⟩ = some .nein ∧
    leistungsfreiFolge (m 14 ⟨2026, 10, 6⟩) ⟨2026, 10, 22⟩ ⟨false, false⟩ = some .ja ∧
    leistungsfreiFolge (m 14 ⟨2026, 10, 6⟩) ⟨2026, 10, 22⟩ ⟨true, false⟩ = some .nein ∧
    leistungsfreiFolge (m 14 ⟨2026, 10, 6⟩) ⟨2026, 10, 22⟩ ⟨false, klein ⟨2026, 10, 22⟩ 6000 60000⟩ = some .nein ∧
    leistungsfreiFolge (m 14 ⟨2026, 10, 10⟩) ⟨2026, 10, 27⟩ ⟨false, false⟩ = some .nein := by
  decide +kernel

open VersVG.Beendigung in
/-- **Frage:** Ich habe am 5. Jänner eine Lebensversicherung abgeschlossen und alle Unterlagen samt
    Rücktrittsbelehrung am 10. Jänner bekommen. Kann ich am 5. Februar noch zurücktreten? **Antwort:**
    Ja, bei Lebensversicherungen beträgt die Rücktrittsfrist 30 Tage ab dem Tag, an dem der Vertrag
    zustande gekommen ist und ich die Informationen erhalten habe (§ 5c Abs 1 und 2 VersVG), hier ab dem
    10. Jänner, also bis 9. Februar. Bei anderen Versicherungen wären es nur 14 Tage, hier bis Montag, 25. Jänner, weil der 14. Tag (24. Jänner)
    ein Sonntag ist (§ 903 ABGB, Art 5 EuFrÜb). Angenommen ist: kein Großrisiko und kein Vertrag im
    Fernabsatz (dann gälte das FAGG, § 5c Abs 7). Das
    Recht erlischt aber spätestens einen Monat nach Zugang des Versicherungsscheins samt Belehrung
    (Abs 5); ist der Schein am 10. Jänner zugegangen, wäre der 10. Februar die Grenze. -/
theorem frage_lebensversicherung_ruecktritt :
    status { lebensversicherung := true, grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2027, 1, 5⟩,
             informationenVollstaendig := some ⟨2027, 1, 10⟩, abgesendet := ⟨2027, 2, 5⟩ } = .rechtzeitig ∧
    status { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2027, 1, 5⟩, informationenVollstaendig := some ⟨2027, 1, 10⟩,
             abgesendet := ⟨2027, 2, 5⟩ } = .verfristet ∧
    status { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2027, 1, 5⟩, informationenVollstaendig := some ⟨2027, 1, 10⟩,
             abgesendet := ⟨2027, 1, 25⟩ } = .rechtzeitig ∧
    status { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2027, 1, 5⟩, informationenVollstaendig := some ⟨2027, 1, 10⟩,
             abgesendet := ⟨2027, 1, 26⟩ } = .verfristet := by
  decide +kernel

/-! ## Pauschalreise -/

open PRG.Preis in
/-- **Frage:** Zwei Wochen vor Abreise teilt mir der Veranstalter eine Preiserhöhung um 5 Prozent
    wegen der Treibstoffkosten mit, im Vertrag steht der Vorbehalt samt Berechnung. Muss ich zahlen?
    **Antwort:** Nein, eine Preiserhöhung ist nur zulässig, wenn der Veranstalter sie spätestens 20 Tage vor
    Beginn der Pauschalreise mitteilt (§ 8 Abs 2 Z 1 PRG); 14 Tage sind zu spät. Mit 25 Tagen wäre sie bei
    5 Prozent zulässig. -/
theorem frage_preiserhoehung_zu_spaet :
    pruefe { preis := 200000, erhoehung := 10000, imVertragVorgesehen := true,
             hinweisAufPreissenkung := true, berechnungImVertrag := true, tageVorBeginn := 14,
             mitteilungFormgerecht := true, grund := .treibstoff, unmittelbar := true } = .unzulaessig ∧
    pruefe { preis := 200000, erhoehung := 10000, imVertragVorgesehen := true,
             hinweisAufPreissenkung := true, berechnungImVertrag := true, tageVorBeginn := 25,
             mitteilungFormgerecht := true, grund := .treibstoff, unmittelbar := true } = .zulaessig := by
  decide

open PRG.Ruecktritt in
/-- **Frage:** Ich habe eine Pauschalreise um 2 000 Euro gebucht, im Vertrag steht eine
    Stornopauschale von 25 Prozent. Ich will aus privaten Gründen zurücktreten. Bekomme ich alles
    zurück? **Antwort:** Nein, nicht alles: Der Reisende kann vor Beginn der Pauschalreise jederzeit ohne Gründe
    zurücktreten, der Veranstalter kann aber eine angemessene Entschädigung verlangen, hier die Pauschale
    von 500 Euro, wenn sie angemessen ist (§ 10 Abs 1 PRG). Erstattet werden 1 500 Euro, binnen 14 Tagen
    ab Zugang der Rücktrittserklärung (Abs 4). -/
theorem frage_ruecktritt_pauschalreise :
    entschaedigung 200000 (some 50000) true 0 0 = some 50000 ∧
    rueckerstattung .reisenderOhneGrund 200000 50000 = 150000 := by
  decide

open PRG.Gewaehrleistung in
/-- **Frage:** Bei meiner Pauschalreise (8 Tage, 2 400 Euro) hatten wir an 4 Tagen keinen Strom im Hotel
    und haben es dem Reiseleiter nicht gemeldet. Bekomme ich Geld zurück? **Antwort:** Ja, es gibt eine
    angemessene Preisminderung für jeden von der Vertragswidrigkeit betroffenen Zeitraum (§ 12 Abs 1 PRG);
    bei einer als angemessen angenommenen Minderung von 30 Prozent je betroffenem Tag hier 360 Euro.
    Dass ich nichts gemeldet habe, kann mir beim **Schadenersatz** als Mitverschulden angerechnet werden
    (§ 11 Abs 2, § 12 Abs 2 Satz 3 PRG; so die Materialien, ErläutRV 1513 BlgNR XXV. GP). Auch die
    Preisminderung kann deshalb gekürzt werden, aber nur, wenn eine Meldung die Dauer begrenzt hätte (EuGH
    C-396/21, Rn 40); wie hoch die Kürzung ausfällt, sagt der EuGH nicht, das Modell zieht als Lesart die Tage ab, die die Meldung erspart hätte: Hätte der Reiseleiter den Strom nach einem Tag wieder eingeschaltet (drei Tage
    vermeidbar), blieben 90 Euro; hätte eine Meldung nichts geändert, bleiben die 360 Euro. Bei erheblichem
    Mangel kommt beim Schadenersatz der Ersatz der entgangenen Urlaubsfreude dazu. Angenommen: Der Mangel war nicht auf einen
    unbeteiligten Dritten zurückzuführen, den man weder vorhersehen noch vermeiden konnte, und nicht auf unvermeidbare,
    außergewöhnliche Umstände (§ 12 Abs 3 Z 2 und 3 PRG; beides Wertungen). Bleiben sie offen, ist auch der Schadenersatz dem
    Grunde nach offen. -/
theorem frage_preisminderung_pauschalreise :
    preisminderung 240000 8 4 30 false = 36000 ∧
    preisminderungMitMitteilung 240000 8 4 30 false true 3 = 9000 ∧
    preisminderungMitMitteilung 240000 8 4 30 false true 0 = 36000 ∧
    mitverschuldenAnrechenbar true = true ∧
    ersatz { erheblich := true, wederVorhersehbarNochVermeidbar := .nein, unvermeidbarAussergewoehnlich := .nein }
      = .mitUrlaubsfreude := by
  decide

end AustrianLawLean.Fragen.VersicherungReise
