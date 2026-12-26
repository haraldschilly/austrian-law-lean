# Review (Gegenprüfung vor dem PR): SbgWFG 2025, §§ 6, 10, 13, 14, 20, 21, 33, 34, 39

Unabhängige Gegenprüfung: zuerst eigene Antworten aus Gesetzestext (RIS, Fassung 25./26. 12. 2026), Fragen und Signaturen, dann Vergleich
mit dem Modell. Gegenbeispiele sind am Code von Hand nachvollzogen, ohne `lake`-Lauf. Keine Rechtsauskunft.

## Funde

### Klasse 1: verdrehte Ungleichung oder Rundung

Keine gefunden.

### Klasse 2: Widerspruch zu Text oder Prosa

**P1. `SbgWFG/Einkommen.lean`, `unterhaltEhegatte`: Zahlungen ohne Anspruch werden angesetzt.** § 13 Abs 1 Z 6 lit a zählt nur Leistungen,
die laufend bezogen werden „und auf einem vertraglichen, gerichtlichen oder gesetzlichen Anspruch basieren“. Bei `anspruch := false` gibt
die Funktion aber `some u.bezogen` zurück: `unterhaltEhegatte ⟨false, false, false, false, false, 10000⟩ = some 10000`. Die Frage
`frage_unterhalt_nicht_verfolgt` sagt „Ohne Anspruch wird nichts angesetzt“; der Satz `unterhalt_ehegatten` prüft diesen Fall nur mit
`bezogen = 0` und merkt den Unterschied nicht.
Vorschlag: `if !u.anspruch then some 0` vor den übrigen Zweigen (oder `none`, falls die Zahlung unter eine andere Ziffer fallen könnte,
dann als Lesart nennen und die Frage anpassen); Satz mit `anspruch := false, bezogen := 10000`.

**P2. `SbgWFG/Wohnbedarf.lean`, `voraussetzungen6` und `baubeginnZulaessig`: die Fenster des § 50 Abs 1 Z 3 bis 5 fehlen.** Beide
Funktionen geben nur vor dem 1. Jänner 2025 `none`. Objektförderungen, die bis 31. Jänner 2025 beantragt wurden und bis 31. Mai 2025
begonnen wurden, und Sanierungsansuchen in den Fenstern der Z 4 und 5 stehen aber unter dem S.WFG 2015.
Gegenbeispiel: `baubeginnZulaessig ⟨2025,1,15⟩ true false ⟨2025,3,1⟩ ⟨2025,6,1⟩ = some .nein`, während
`Vertrag.objektfoerderungNachAltemRecht ⟨2025,1,15⟩ ⟨2025,3,1⟩ = .ja`. Ebenso `voraussetzungen6` ohne Genehmigungen: sicheres `nein`.
Der Abschnitt „Geltungsbeginn“ nennt nur die Ansuchen vor 2025; `Mietwohnung` verweist für § 6 auf diese Funktion, obwohl ihre eigenen
Prüfungen in den Fenstern `none` geben.
Vorschlag: die Förderart (`Vertrag.Foerderart`) als Eingabe und `none`, wenn `Vertrag.gilt2025 .foerderungsvoraussetzungen` nicht `.ja`
ist; ein Satz für das Fenster.

### Klasse 3: überzogene Behauptung

**P3. `Einkommen.personal_zaehlt_nie` und der Befund „Haushaltspersonal in der Wohnung zählt nicht zum Haushaltseinkommen“.** Die
Ausnahme steht nur in § 14 Abs 1 Z 2 (nach dem Zugang) und gilt im Modell nicht für Eigentümer oder Mieter. Der dritte Teil des Satzes
selbst zählt die Pflegerin beim Zugang mit, wenn sie als nahestehende Person genannt ist (3 500 000).
Vorschlag: Name ohne „nie“ (etwa `personal_zaehlt_nach_zugang_nicht`), Befund und `Modultabelle` entsprechend, „nach dem Zugang“ ergänzen.

### Klasse 4: kleinere Unschärfen

**P4. `Eigentum.zwoelfMonate`: späteres Ereignis.** Der Abschnitt „Lesarten“ sagt „Ist das Ereignis noch nicht eingetreten, `offen`“. Das
gilt nur für `none`; `zwoelfMonate ⟨2026,3,10⟩ (some ⟨2026,5,1⟩) = .ja`. Vorschlag: den Satz auf „ohne Datum“ einschränken oder in
`ergebnis` ein Ereignis nach dem Ansuchen auf `offen` setzen (nicht in `zwoelfMonate` selbst, die Hofübergabe darf vor der Anzeige liegen).

**P5. `Einkommen.unterhaltKind`, Eltern nicht dauernd getrennt.** lit b Satz 1 zählt nur gerichtlich oder unter Mitwirkung der Kinder- und
Jugendhilfe festgesetzte Ansprüche; bei `elternGetrennt := false, ohneMitwirkung := true` wird `bezogen` trotzdem angesetzt.
Vorschlag: dort `none`, oder die Annahme „festgesetzt“ im Docstring nennen.

**P6. `Einstellung.einstellungAm` ohne Stichtag.** `einstellungAm ⟨2024,3,10⟩ …` gibt `some ⟨2024,4,1⟩`, obwohl § 34 erst seit 2025 gilt.
Die Lesart, dass § 50 Abs 1 Z 1 für § 34 der Z 2 Satz 2 vorgeht, steht nur an `Vertrag.gilt2025`. Vorschlag: vor 2025 `none` und die
Lesart im Kopf von `Einstellung` nennen.

**P7. `frage_vorzeitiger_baubeginn`:** „Ihr Vorhaben hat eine Objektförderung beantragt“ ist schief; „Für Ihr Vorhaben haben Sie eine
Objektförderung beantragt“.

## Zu § 10 Abs 1 Z 4 („gemäß der Z 3“)

Die Zahlen stehen in Abs 2, Z 3 nennt nur „Größe“ als Beispiel. Der Verweis lässt sich noch als „ausreichend im Sinn der Z 3“ lesen; ein
sicherer Redaktionsfehler ist es nicht. Die ausgewiesene Lesart genügt, eine Seite unter `site/fehler/` halte ich nicht für nötig.

## Geprüft ohne Fund

* § 10 Abs 2 Tabelle, 9 m² (8/9 in beide Richtungen), § 6 Abs 3 Grenztage, § 20 am Vertragstag.
* § 13 Abs 1 Z 1 bis 3 und Abs 2; die frühere Fassung (`LSB40028954`) weicht im Text nur um § 68 EStG ab. § 14 Abs 2.
* § 21 Abs 2 Z 1 bis 4, Abs 4, § 50 Abs 3; § 33 Abs 2 und 3; § 34 Abs 2 bis 4 und 6 bis 8; § 39 Abs 4.
* Prüfblatt: §§ 7, 30 und 38 („no effect“) nachgelesen, kein Widerspruch (§ 38: Absehen nach Ermessen in Katastrophen und Epidemien).
* Judikatur: ‚Wohnbeihilfe Rückzahlung Haushaltseinkommen Salzburg‘ (LVwG, Entscheidungstexte) wiederholt: 0 Treffer wie angegeben.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| P1 | Behoben: `unterhaltEhegatte` gibt ohne Anspruch `some 0`; Beispiel mit Zahlung ohne Anspruch in `unterhalt_ehegatten`. |
| P2 | Behoben: `voraussetzungen6` und `baubeginnZulaessig` nehmen die Förderart (`Vertrag.Foerderart`) und geben `none`, wo nach § 50 Abs 1 nicht feststeht, dass die Förderungsvoraussetzungen des Gesetzes gelten; Satz `altrecht_fenster`, Kopf und Frage angepasst. |
| P3 | Behoben: Satz heißt `personal_zaehlt_nach_zugang_nicht`; Befund und Modultabelle mit ‚nach dem Zugang‘. |
| P4 | Behoben: in `Eigentum` ist ein Ereignis nach dem Ansuchen `offen`; Lesart angepasst. |
| P5 | Behoben: `unterhaltKind` gibt bei nicht getrennten Eltern ohne Mitwirkung `none`. |
| P6 | Behoben: `einstellungAm` gibt für Änderungen vor 2025 `none`; Lesart im Kopf. |
| P7 | Behoben: Frage umformuliert. |
