import AustrianLawLean.LMSVG.Strafrahmen

/-!
# Eintragung und Zulassung von Lebensmittelbetrieben (§ 10 LMSVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Lebensmittelsicherheits- und Verbraucherschutzgesetz (LMSVG, Gesetzesnummer 20004546): § 10 (`NOR40259006`, ab 1. Jänner 2024), § 90 (`NOR40279514`, ab 1. September 2026). Eine
kundgemachte Fassung ab 1. Jänner 2027 gibt es nicht (Abfrage mit `--datum 2027-01-02`: dieselbe Dokumentnummer).

Zitate:
* **§ 10 Abs 1 LMSVG:** „Lebensmittelunternehmer haben ihre Betriebe beim Landeshauptmann entweder gemäß Art. 6 der Verordnung (EG) Nr. 852/2004 zwecks Eintragung zu melden oder für ihre Betriebe beim
  Landeshauptmann die Zulassung zu beantragen, wenn eine solche nach 1. einem Rechtsakt der Europäischen Union, oder 2. einer gemäß § 6 erlassenen Verordnung, oder 3. einem gemäß dem Verfahren nach
  Art. 14 Abs. 3 der Verordnung (EG) Nr. 852/2004 gefassten Beschluss vorgeschrieben ist.“
* **§ 10 Abs 2 LMSVG:** „Die Pflicht zur Beantragung der Zulassung gemäß Abs. 1 entfällt für Betriebe, denen vor dem In-Kraft-Treten dieses Bundesgesetzes gemäß der Fischhygieneverordnung, BGBl. II Nr.
  260/1997 oder der Eiprodukteverordnung, BGBl. Nr. 527/1996, oder der Milchhygieneverordnung, BGBl. Nr. 897/1993, eine Kontrollnummer oder gemäß dem Fleischuntersuchungsgesetz, BGBl. Nr. 522/1982, eine
  Veterinärkontrollnummer zugeteilt wurde. Diese Betriebe gelten als zugelassen im Sinne des Art. 4 der Verordnung (EG) Nr. 853/2004.“
* **§ 10 Abs 8 LMSVG:** „Der Bundesminister für Gesundheit kann nach Anhören der Codexkommission mit Verordnung für Betriebe, die gemäß Art. 6 der Verordnung (EG) Nr. 852/2004 einer Eintragung bedürfen, 1. eine
  Zulassung vorschreiben und 2. nach Anhören der Landeshauptmänner nähere Bestimmungen betreffend die Voraussetzungen und Bedingungen hierfür erlassen.“
* **§ 90 Abs 4 Z 1 LMSVG (Auszug):** „Wer 1. den Bestimmungen der §§ 5 Abs. 1 Z 4, 9 Abs. 1, 10 Abs. 1 oder 17 Abs. 1 zuwiderhandelt, […] begeht, […] eine Verwaltungsübertretung und ist von der
  Bezirksverwaltungsbehörde mit Geldstrafe bis zu 35 000 Euro, im Wiederholungsfall bis zu 70 000 Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: `ris.py judikatur "LMSVG §10"` (`--gericht Vwgh` und `--gericht Justiz`: jeweils 0 Treffer). **Es gibt keinen Rechtssatz** zu § 10 im RIS; die Sätze folgen allein dem Wortlaut.

## Befunde

* **Die Pflicht ist zweistufig (`pflicht_stufen`):** Jeder Lebensmittelunternehmer muss seinen Betrieb entweder zur Eintragung melden oder die Zulassung beantragen; die Zulassung ist nur zu beantragen, wenn ein Rechtsakt der
  Union, eine Verordnung nach § 6 oder ein Beschluss nach Art 14 Abs 3 VO (EG) Nr. 852/2004 sie vorschreibt. Gilt der Betrieb schon als zugelassen (Abs 2), entfällt die Pflicht zur Beantragung; ob er dann noch zur Eintragung zu melden ist, sagt Abs 2 nicht (Annahme 3), das Modell gibt dafür
  `giltAlsZugelassen` aus und entscheidet es nicht.
* **Eine Verletzung ist eine Verwaltungsübertretung (`verstoss_rahmen`):** § 90 Abs 4 Z 1 droht bis 35 000 Euro an (70 000 im Wiederholungsfall; bis 2021 50 000 und 100 000 Euro).

## Annahmen

(1) Ob eine Zulassung „vorgeschrieben“ ist, ist Parameter; das Modell kennt die Rechtsakte nicht. (2) „Altbetriebe“ (Abs 2) sind Betriebe mit Kontrollnummer vor dem Inkrafttreten des LMSVG am 21. 1. 2006; ob die Nummer
tatsächlich zugeteilt wurde, ist Parameter. (3) Abs 2 ordnet an, dass die Pflicht zur Beantragung „entfällt“; ob auch die Eintragungspflicht entfällt, sagt Abs 2 nicht. Das Modell trifft dafür keine Aussage: `giltAlsZugelassen`
lässt die Frage nach der Eintragung offen (Lesart nach dem Wortlaut). (4) Das Register nach Abs 4 (KoDiG) wird nicht modelliert.

## Nicht modelliert

* Die Verordnungen nach Abs 7 und 8 und die Voraussetzungen der Zulassung im Einzelnen (VO (EG) Nr. 852/2004, 853/2004), das Verfahren beim Landeshauptmann, Entzug und Aussetzung der Zulassung (§ 39 Abs 1 Z 4: `LMSVG/Massnahmen.lean`).
* Das elektronische Register (Abs 4), Datennutzung (Abs 3), Veröffentlichung der Zulassungsnummern (Abs 6).
* Die Bestimmungen der §§ 9 und 17, die § 90 Abs 4 Z 1 neben § 10 Abs 1 nennt (nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.Registrierung

/-- Die Lage eines Betriebs. Keine Voreinstellung. -/
structure Betrieb where
  /-- Eine Zulassung ist durch Rechtsakt der Union, Verordnung nach § 6 oder Beschluss nach Art 14 Abs 3 VO (EG) Nr. 852/2004 vorgeschrieben (Abs 1 Z 1 bis 3). -/
  zulassungVorgeschrieben : Bool
  /-- Dem Betrieb wurde vor dem 21. 1. 2006 eine Kontroll- oder Veterinärkontrollnummer nach den in Abs 2 genannten Vorschriften zugeteilt. -/
  altbetriebMitKontrollnummer : Bool
  /-- Der Bundesminister hat nach Abs 8 durch Verordnung für eintragungsbedürftige Betriebe die Zulassung vorgeschrieben. -/
  zulassungDurchVerordnungNachAbs8 : Bool
  deriving DecidableEq, Repr

/-- Was der Unternehmer tun muss. -/
inductive Pflicht where
  /-- Zulassung beim Landeshauptmann beantragen (Abs 1 und 8). -/
  | zulassungBeantragen
  /-- Betrieb beim Landeshauptmann zur Eintragung melden (Abs 1 erste Alternative). -/
  | zurEintragungMelden
  /-- Der Betrieb gilt als zugelassen; die Pflicht zur Beantragung entfällt (Abs 2). Ob eine Eintragung nötig ist, sagt Abs 2 nicht. -/
  | giltAlsZugelassen
  deriving DecidableEq, Repr

/-- § 10 Abs 1, 2 und 8: Welche Pflicht trifft den Unternehmer? -/
def pflicht (b : Betrieb) : Pflicht :=
  if (b.zulassungVorgeschrieben || b.zulassungDurchVerordnungNachAbs8) && b.altbetriebMitKontrollnummer then .giltAlsZugelassen
  else if b.zulassungVorgeschrieben || b.zulassungDurchVerordnungNachAbs8 then .zulassungBeantragen
  else .zurEintragungMelden

/-- Befund: Jede der drei Pflichten kommt vor; ein Altbetrieb mit Kontrollnummer, für den eine Zulassung vorgeschrieben ist, gilt als zugelassen (die Pflicht zur Beantragung entfällt; zur Eintragung sagt Abs 2 nichts); ohne Zulassungsvorschrift bleibt es bei der Eintragung. -/
theorem pflicht_stufen :
    pflicht ⟨true, false, false⟩ = .zulassungBeantragen ∧ pflicht ⟨false, false, true⟩ = .zulassungBeantragen ∧
    pflicht ⟨false, false, false⟩ = .zurEintragungMelden ∧ pflicht ⟨true, true, false⟩ = .giltAlsZugelassen ∧
    pflicht ⟨false, true, false⟩ = .zurEintragungMelden := by
  decide

/-- Befund: Ein Verstoß gegen § 10 Abs 1 wird nach § 90 Abs 4 Z 1 bestraft; der Höchstbetrag in Cent ab 2022 ist 35 000 Euro (70 000 im Wiederholungsfall), bis 2021 50 000 und 100 000 Euro. -/
theorem verstoss_rahmen :
    AustrianLawLean.LMSVG.Strafrahmen.hoechststrafeCent .ab2022 .abs4 false = 3_500_000 ∧
    AustrianLawLean.LMSVG.Strafrahmen.hoechststrafeCent .ab2022 .abs4 true = 7_000_000 ∧
    AustrianLawLean.LMSVG.Strafrahmen.hoechststrafeCent .bis2021 .abs4 false = 5_000_000 ∧
    AustrianLawLean.LMSVG.Strafrahmen.hoechststrafeCent .bis2021 .abs4 true = 10_000_000 := by
  decide

end AustrianLawLean.LMSVG.Registrierung
