import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wie ein Anbringen zur Abgabenbehörde gelangt (§§ 85 und 86a BAO, Telekopie-Verordnung)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026 und Fassung ab 1. Jänner 2027, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 85 (`NOR40104644` bis 31. 12. 2026, `NOR40274628` ab 1. 1. 2027), § 86a (`NOR40254846` bis 31. 12. 2026, `NOR40274630` ab 1. 1. 2027); Telekopie-Verordnung, BGBl. Nr. 494/1991 (Gesetzesnummer `10004690`): § 1 (`NOR40230722`), § 2 (`NOR40036302`); FinanzOnline-Verordnung 2027 (Gesetzesnummer `20013296`, in Kraft 1. 1. 2027).

Zitate:
* **§ 85 Abs 1 BAO** (bis 31. 12. 2026): „Anbringen zur Geltendmachung von Rechten oder zur Erfüllung von Verpflichtungen (insbesondere Erklärungen, Anträge, Beantwortungen von Bedenkenvorhalten, Rechtsmittel) sind vorbehaltlich der Bestimmungen des Abs. 3 schriftlich einzureichen (Eingaben).“
* **§ 86a Abs 1 BAO** (bis 31. 12. 2026): „Anbringen können im Wege automationsunterstützter Datenübertragung oder in jeder anderen technisch möglichen Weise eingereicht werden, soweit es durch Verordnung des Bundesministers für Finanzen zugelassen wird.“
* **§ 85 Abs 1 BAO** (ab 1. 1. 2027): „Anbringen können nur durch eine identifizierte Person eingebracht werden.“
* **§ 85 Abs 2 BAO** (ab 1. 1. 2027): „Schriftliche Anbringen können elektronisch, postalisch oder persönlich eingebracht werden. Werden solche Anbringen elektronisch eingebracht, hat dies ausschließlich in einer durch Gesetz oder Verordnung zugelassenen Weise zu erfolgen.“
* **§ 85 Abs 4 Z 2 BAO** (ab 1. 1. 2027): „bei postalischer oder persönlicher Einbringung durch eine eigenhändige Unterschrift auf dem Anbringen,“
* **§ 1 Telekopie-Verordnung** (Auszug): „wird die Einreichung unter Verwendung eines Telekopierers (Telefaxgerätes) zugelassen.“
* **§ 2 Telekopie-Verordnung:** „§ 1 gilt nicht für Abgabenerklärungen, für Anzeigen gemäß § 31 Gebührengesetz 1957, für Anträge auf Rückzahlung, Umbuchung oder Überrechnung sowie für Zollanmeldungen im Sinne des Zollkodex.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "BAO §86a" --suchworte "E-Mail" --gericht Vwgh` (14 Treffer, die
ersten zehn mit Text gelesen). Nicht abgefragt: die übrigen vier Treffer und andere Gerichte.
* **VwGH Ra 2015/15/0007** (27. 4. 2017): »Da § 85 und § 86a BAO und die auf Grund § 86a BAO ergangenen Verordnungen die Einbringung von Anbringen mittels E-Mail nicht vorsehen, kommt einer E-Mail die Eigenschaft einer Eingabe auch dann nicht zu, wenn das Finanzamt ein derartiges Anbringen (zunächst) in Bearbeitung nimmt«
* **VwGH Ra 2023/16/0016** (17. 4. 2023): Außer der Abgabe persönlich oder durch die Post ist nur, was die FinanzOnline-Verordnung und die Telekopie-Verordnung zulassen; »Einer E-Mail kommt die Eigenschaft eines Anbringens oder einer Eingabe nicht zu«

## Lesart

* Die Unterschrift bei Post und persönlicher Abgabe setzt das Modell ab 2027 als gegeben voraus; was ohne sie
  geschieht (Behebung nach § 86 Abs 1), ist nicht modelliert.
* **Telefax ab 2027: offen.** Die Telekopie-Verordnung ist in der RIS-Fassung ohne Außerkrafttreten. Ihr § 1 knüpft an
  „§ 86a Abs. 1 erster Satz BAO“ an, den es ab 2027 nicht mehr gibt; ein Telefax erfüllt außerdem keine der in § 85
  Abs 4 Z 1 genannten Identifizierungen für die elektronische Übermittlung. Eine Klärung wurde nicht gefunden.
* **E-Mail ab 2027: nein.** Gelesen wurde die FinanzOnline-Verordnung 2027; sie lässt keine E-Mail zu. Andere
  Verordnungen, die für einzelne Anbringen eine E-Mail zulassen könnten, sind nicht geprüft.
* Mündliche Anbringen (§ 85 Abs 3) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85, 86a BAO (Fassung bis 2026 und ab 2027), §§ 1, 2 Telekopie-Verordnung, VwGH Ra 2015/15/0007 | `email_keine_eingabe`, `telefax_nach_art_und_jahr`

/-! @nicht-modelliert 10003940/p85/abs2: Mängelbehebung (bis 2026).
    @nicht-modelliert 10003940/p85/abs3: mündliche Anbringen.
    @nicht-modelliert 10003940/p85/abs4: Vollmacht (bis 2026).
    @nicht-modelliert 10003940/p85/abs5: Übersetzungen.
    @nicht-modelliert 10003940/p86a/abs1/satz2: Übermittlungsstellen.
    @nicht-modelliert 10003940/p86a/abs1/satz3: Unterschrift bei zugelassenen Wegen; gerechnet in `BAO.Anbringen83a.istMangel`.
    @nicht-modelliert 10003940/p86a/abs1/satz4: unterschriebene Bestätigung; gerechnet in `BAO.Anbringen83a.bestaetigungsStand`.
    @nicht-modelliert 10003940/p86a/abs2: Verordnungsermächtigung.
    @nicht-modelliert 10003940/p86a/abs3: Online-Identifikation. -/

namespace AustrianLawLean.BAO.Anbringenweg

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Der Weg, auf dem ein Anbringen an die Abgabenbehörde gelangt. -/
inductive Weg where
  | postOderPersoenlich
  | finanzOnline
  | telefax
  | email
  deriving DecidableEq, Repr

/-- Die Art des Anbringens, soweit § 2 der Telekopie-Verordnung unterscheidet. -/
inductive Anbringenart where
  | abgabenerklaerung
  | anzeigeGebuehrengesetz
  | rueckzahlungUmbuchungUeberrechnung
  | zollanmeldung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 2 Telekopie-Verordnung: Für diese Arten gilt die Zulassung des Telefax nicht.
    @key 10004690/p2/t1 -/
def telefaxAusgeschlossen : Anbringenart → Bool
  | .sonstiges => false
  | _ => true

/-- Ab diesem Tag gelten die neuen §§ 85 und 86a BAO. -/
def neueFassungAb : Datum := ⟨2027, 1, 1⟩

/-- §§ 85, 86a BAO mit den Verordnungen: Ist es eine Eingabe? Post und persönliche Abgabe und FinanzOnline immer (die
    Unterschrift vorausgesetzt), E-Mail nie, Telefax bis 2026 außer bei den Ausnahmen des § 2 Telekopie-Verordnung,
    ab 2027 offen (siehe Lesart).
    @key 10003940/p85/abs1
    @key 10003940/p86a/abs1/satz1
    @key 10004690/p1/t1 -/
def istEingabe (w : Weg) (art : Anbringenart) (tag : Datum) : Wertung :=
  match w with
  | .postOderPersoenlich | .finanzOnline => .ja
  | .email => .nein
  | .telefax =>
    if telefaxAusgeschlossen art then .nein
    else if Datum.lt tag neueFassungAb then .ja else .offen

/-- **Befund:** Die E-Mail ist nie eine Eingabe, FinanzOnline, Post und persönliche Abgabe immer. -/
theorem email_keine_eingabe (art : Anbringenart) (tag : Datum) :
    istEingabe .email art tag = .nein ∧ istEingabe .finanzOnline art tag = .ja ∧
    istEingabe .postOderPersoenlich art tag = .ja := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Befund:** Das Telefax zählt nie für Erklärungen und Rückzahlungsanträge; sonst bis 2026, ab 2027 ist es offen. -/
theorem telefax_nach_art_und_jahr :
    istEingabe .telefax .abgabenerklaerung ⟨2026, 12, 31⟩ = .nein ∧
    istEingabe .telefax .rueckzahlungUmbuchungUeberrechnung ⟨2026, 12, 31⟩ = .nein ∧
    istEingabe .telefax .sonstiges ⟨2026, 12, 31⟩ = .ja ∧
    istEingabe .telefax .sonstiges ⟨2027, 1, 1⟩ = .offen := by decide

end AustrianLawLean.BAO.Anbringenweg
