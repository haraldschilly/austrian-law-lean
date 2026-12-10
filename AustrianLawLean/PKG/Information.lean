import AustrianLawLean.Grundlagen.Datum

/-!
# Pensionskasse: Information der Berechtigten, Kürzung der Pension, Aufzeichnungen (§§ 19, 19b PKG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares
Bundesgesetz) § 19 (`NOR40243410`, ab 9. April 2022) und § 19b (`NOR40195292`, ab 3. Jänner 2018). Beide lauten in den Fassungen vom
2. Jänner 2027 und 2. Jänner 2028 gleich (mit `--datum` geprüft; ab 1. 1. 2028 kommt § 19c dazu, siehe `PKG.Standardprodukt`).

Zitate:
* **§ 19 Abs 4 Satz 1, 4 und 5 PKG:** „Die Pensionskasse hat die Leistungsberechtigten jährlich zum Stand 31. Dezember des vorangegangenen Geschäftsjahres über die Kapitalentwicklung und die einbehaltenen Verwaltungskosten zu informieren. […] Zusätzlich sind die Leistungsberechtigten bei jeder Änderung der Pensionsleistungen zu informieren. Die Pensionsleistung darf erst mit Ende des dritten Monats, nach dem die Information über eine Kürzung der Pensionsleistung dem Leistungsberechtigten zur Verfügung gestellt wurde, gekürzt werden.“
* **§ 19 Abs 5a PKG:** „Die Pensionskasse hat den Anwartschafts- und Leistungsberechtigten auf deren Verlangen für jene VRG, Sub-VG oder Sicherheits-VRG, in der die Pensionskassenzusage verwaltet wird, binnen angemessener Frist für höchstens die letzten drei Geschäftsjahre 1. eine Kennzahl für die Gesamtkostenquote in der Form, dass alle Kosten, die durch die Pensionskasse oder Dritte dem der VRG zugeordneten Vermögen angelastet werden, als Prozentsatz bezogen auf das der VRG zugeordnete Vermögen zu berechnen sind, und 2. einen repräsentativen Performancevergleich anzugeben.“
* **§ 19b Abs 1 PKG:** „Die Pensionskasse hat einem Anwartschaftsberechtigten, Hinterbliebenen oder Versicherten (§ 93 VAG 2016) auf Anfrage vor einer Entscheidung gemäß § 12 Abs. 7 oder § 12a Abs. 2 dieses Bundesgesetzes oder § 5 Abs. 5, § 5a Abs. 1, § 6c Abs. 5 oder § 6e Abs. 1 BPG auf einem dauerhaften Datenträger gemäß Art. 3 Abs. 1 der delegierten Verordnung (EU) 2017/565 zu informieren. Die Pensionskasse hat über die Information und Entscheidung des Anwartschaftsberechtigten Aufzeichnungen zu führen und diese mindestens sieben Jahre aufzubewahren.“
* **§ 19b Abs 2 Z 7 PKG:** „auf Basis der bisher erworbenen Anwartschaft oder des Unverfallbarkeitsbetrages gemäß § 6c Abs. 1 BPG unter Annahme des Gleichbleibens der zuletzt geleisteten Beiträge oder Prämienleistungen des Arbeitgebers und Arbeitnehmers Prognosen der jeweils künftigen Entwicklung der Anwartschaft und der Pensionsleistung, wobei den Berechnungen neben dem geschäftsplanmäßigen Rechnungszins auch mindestens drei unterschiedliche Annahmen über die Ertragsentwicklung zu Grunde zu legen sind“ (in der Aufzählung dessen, was die Information „abhängig von der Art der beabsichtigten Entscheidung“ zu enthalten hat).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §19" --gericht Justiz` (2 Treffer, gelesen); `"PKG §19b"` beim OGH und VwGH: 0 Treffer.
* **OGH RS0120781 (8 ObA 76/05t u. a., ECLI:AT:OGH0002:2006:RS0120781):** „Die Informationspflichten des Arbeitgebers umfassen nicht die Rechnungslegung über die Berechnung eines vorzunehmenden Nachschusses. Vielmehr ist es Sache der Pensionskasse im Sinne des § 19 Abs 4 PKG, die Leistungsberechtigten jährlich zum Stand 31. Dezember des vorangegangenen Geschäftsjahres schriftlich in angemessener Form über die Kapitalentwicklung und die einbehaltenen Verwaltungskosten zu informieren.“ Auch dies sagt der Rechtssatz: „Zusätzlich sind die Leistungsberechtigten bei jeder Änderung der Pensionsleistungen zu informieren.“ (Das Modell kennt die Frist der Kürzung, nicht die Form der Information.)
* **OGH RS0128818 (4 Ob 163/12t, 12. 2. 2013, ECLI:AT:OGH0002:2013:RS0128818):** Die Regelungen über Informationsrechte im PKG „schließt weitere Informationspflichten der Pensionskasse, die sich aus allgemeinen Grundsätzen ergeben, nicht aus.“ (nur als Hinweis: das Modell bildet daher die Informationspflichten nicht abschließend ab).

## Befunde

* **Kürzung erst nach dem dritten Monat (`kuerzung_grenze`):** Wurde die Information über eine Kürzung der Pensionsleistung am 15. Jänner 2027 zur Verfügung gestellt, darf die Kürzung frühestens mit Ende des 30. April 2027 wirken: in der Lesart des Modells gilt eine Kürzung ab 1. Mai 2027 als zulässig, ab 30. April 2027 nicht. Das gilt bis zum Monatsletzten des dritten Monats danach, nicht Tag für Tag drei Monate (`kuerzungsende_spaeter_alle_monate`).
* **Auskunft über höchstens drei Geschäftsjahre (`auskunftsjahre_grenze`):** Wer die Gesamtkostenquote und den Performancevergleich für die letzten fünf Jahre verlangt, hat Anspruch auf die letzten drei, wer zwei verlangt, auf zwei.
* **Aufzeichnungen sieben Jahre (`aufbewahrung_grenze`):** Die Pensionskasse hat die Information und Entscheidung des Anwartschaftsberechtigten mindestens sieben Jahre aufzubewahren.
* **Prognose mit drei Ertragsannahmen (`prognose_grenze`):** Die Information vor dem Wechsel nach § 12 Abs 7 oder § 12a Abs 2 muss (soweit Z 7 gilt) neben dem Rechnungszins mindestens drei verschiedene Ertragsannahmen enthalten; zwei reichen nicht.

**Annahmen und Lesarten:** „Mit Ende des dritten Monats, nach dem die Information … zur Verfügung gestellt wurde“ liest das Modell als das Ende des dritten Kalendermonats nach dem Monat der Zurverfügungstellung; eine Kürzung wirkt zulässig erst für Zeiträume nach diesem Ende (Lesart, keine Rechtsprechung gefunden; **Issue-Kandidat**). Dass die sieben Jahre am Tag der Entscheidung beginnen und mit dem Tag gleicher Benennung enden (`plusJahre 7`, § 902 Abs 2 ABGB), ist eine Annahme: Das Gesetz sagt nicht, wann die Aufbewahrungsfrist beginnt (Lesart). Wann die Information „zur Verfügung gestellt“ ist (Zugang), ist Parameter.

## Nicht modelliert

* Form und Inhalt der Informationen nach § 19 (Abs 1a, 2 bis 3, 5 bis 6): die jährliche Leistungsinformation und Renteninformation (Abs 3), die allgemeinen Informationen (Abs 2a), die Mitteilungspflichten des Arbeitgebers und der Berechtigten (Abs 1), die Verordnung der FMA (Abs 6) und die Auskunft an die Interessenvertretung (Abs 5c).
* Die übrigen Inhalte von § 19b Abs 2 (Unverfallbarkeitsbetrag, Parameter der VRG, Sicherheits-VRG, Unterschiede zur Kollektivversicherung), die Verordnung der FMA (Abs 3) und das Betriebspensionsgesetz (BPG, nicht modelliert).
* Die Rechtsfolge einer unterbliebenen Information (nur der Wechsel nach § 12 Abs 7 und § 12a Abs 2 verlangt die „nachweisliche Information“; siehe `PKG.Gemeinschaft.wechsel` und `PKG.Ertrag.wechselInSicherheitsVRG`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Information

open Grundlagen

/-- Der letzte Tag des Monats, der `n` Monate nach dem Monat von `d` liegt. -/
def monatsletzterNach (d : Datum) (n : Nat) : Datum :=
  let gm := d.monat - 1 + n
  let j := d.jahr + gm / 12
  let m := gm % 12 + 1
  ⟨j, m, Datum.tageImMonat j m⟩

/-- § 19 Abs 4 Satz 5: Das Ende des dritten Monats, nach dem die Information über die Kürzung dem
    Leistungsberechtigten zur Verfügung gestellt wurde: der Monatsletzte des dritten Kalendermonats nach dem
    Monat der Information (Lesart). -/
def kuerzungsende (information : Datum) : Datum := monatsletzterNach information 3

/-- § 19 Abs 4 Satz 5: Darf die Pensionsleistung ab `wirksamAb` gekürzt werden? Erst für Zeiträume nach dem
    Ende des dritten Monats nach der Information (Lesart). -/
def kuerzungZulaessig (information wirksamAb : Datum) : Bool := Datum.lt (kuerzungsende information) wirksamAb

/-- Das Ende liegt für jeden Monat 2027 (jeweils der Erste und der Letzte des Monats als Tag der Information)
    nach dem Tag der Information (Prüfung an allen zwölf Monaten, kein allgemeiner Beweis). -/
theorem kuerzungsende_spaeter_alle_monate :
    (List.range 12).all (fun i =>
      Datum.lt ⟨2027, i + 1, 1⟩ (kuerzungsende ⟨2027, i + 1, 1⟩) &&
      Datum.lt ⟨2027, i + 1, Datum.tageImMonat 2027 (i + 1)⟩
        (kuerzungsende ⟨2027, i + 1, Datum.tageImMonat 2027 (i + 1)⟩)) = true := by decide

/-- Grenze beidseitig: Information am 15. Jänner 2027: Das Ende des dritten Monats ist der 30. April 2027; eine Kürzung
    mit Wirkung ab 1. Mai 2027 ist zulässig, ab 30. April 2027 nicht. -/
theorem kuerzung_grenze :
    kuerzungsende ⟨2027, 1, 15⟩ = ⟨2027, 4, 30⟩ ∧
    kuerzungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 5, 1⟩ = true ∧ kuerzungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 4, 30⟩ = false := by decide

/-- Über den Jahreswechsel und mit Schaltjahr: Information am 30. November 2027: Ende des dritten Monats ist der
    29. Februar 2028 (Schaltjahr); Information am 31. Dezember 2026: der 31. März 2027. -/
theorem kuerzungsende_jahreswechsel :
    kuerzungsende ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ ∧ kuerzungsende ⟨2026, 12, 31⟩ = ⟨2027, 3, 31⟩ := by decide

/-- § 19 Abs 5a: Der Anspruch auf Gesamtkostenquote und Performancevergleich erstreckt sich auf höchstens die letzten
    drei Geschäftsjahre. -/
def auskunftsjahre (verlangt : Nat) : Nat := min verlangt 3

/-- Grenze beidseitig: drei Geschäftsjahre sind der Anspruch, vier verlangte ergeben auch drei, zwei verlangte zwei. -/
theorem auskunftsjahre_grenze : auskunftsjahre 3 = 3 ∧ auskunftsjahre 4 = 3 ∧ auskunftsjahre 2 = 2 ∧ auskunftsjahre 5 = 3 := by
  decide

/-- Nie mehr als drei Geschäftsjahre und nie mehr als verlangt (ausgewiesen: folgt aus der Definition). -/
theorem auskunftsjahre_beschraenkt (v : Nat) : auskunftsjahre v ≤ 3 ∧ auskunftsjahre v ≤ v := by
  unfold auskunftsjahre; omega

/-- § 19b Abs 1 Satz 2: Die Aufzeichnungen über Information und Entscheidung sind mindestens sieben Jahre
    aufzubewahren: Die Pflicht besteht bis einschließlich dem Tag gleicher Benennung sieben Jahre nach der
    Entscheidung (Annahme: `plusJahre 7`, Beginn am Tag der Entscheidung). -/
def aufbewahrungspflicht (entscheidung heute : Datum) : Bool := Datum.le heute (Datum.plusJahre entscheidung 7)

/-- Grenze beidseitig: Entscheidung am 10. März 2027: Am 10. März 2034 besteht die Pflicht noch, am 11. März 2034 nicht
    mehr. -/
theorem aufbewahrung_grenze :
    aufbewahrungspflicht ⟨2027, 3, 10⟩ ⟨2034, 3, 10⟩ = true ∧ aufbewahrungspflicht ⟨2027, 3, 10⟩ ⟨2034, 3, 11⟩ = false := by
  decide

/-- § 19b Abs 2 Z 7: Die Prognose braucht neben dem geschäftsplanmäßigen Rechnungszins mindestens drei
    unterschiedliche Annahmen über die Ertragsentwicklung. -/
def prognoseVollstaendig (mitRechnungszins : Bool) (ertragsannahmen : Nat) : Bool :=
  mitRechnungszins && decide (3 ≤ ertragsannahmen)

/-- Grenze beidseitig: drei Ertragsannahmen und der Rechnungszins genügen, zwei nicht; ohne Rechnungszins auch nicht. -/
theorem prognose_grenze :
    prognoseVollstaendig true 3 = true ∧ prognoseVollstaendig true 2 = false ∧ prognoseVollstaendig false 3 = false := by
  decide

end AustrianLawLean.PKG.Information
