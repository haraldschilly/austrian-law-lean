import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger land- und forstwirtschaftliches Landeslehrerdiensthoheitsgesetz 1981 (10000391): Kommission für Schutz und Gesundheit

Keine Rechtsauskunft. Siehe README.

Gesetz: Salzburger land- und forstwirtschaftliches Landeslehrerdiensthoheitsgesetz 1981 (Gesetzesnummer 10000391). Text aus dem RIS,
`state/topics/lehrer-diensthoheit-2/Slbg-10000391.txt`, Fassung in Kraft am 2. 1. 2027. Modelliert sind die Kommission für den Schutz
der land- und forstwirtschaftlichen Landeslehrer (§ 7) und ihre Geschäftsführung (§ 8). Die Leistungsfeststellung (§ 2) und das
Disziplinarverfahren (§ 4) sind nur mit Verweis auf das Bundesrecht geregelt und hier nicht gerechnet.

Fassung: § 7 (`LSB40012972`), § 8 (`LSB40008233`), § 12 (`LSB40022848`, Übergang), Gesetzesnummer `10000391`.

## Fassungen und Geltungsbeginn

Geltungsbeginn der gerechneten Fassung: 5. 8. 2011 (§ 7). Vor diesem Tag gibt `amStichtag` `offen` aus.

* § 7 (LSB40012972, seit 5. 8. 2011) und § 8 (LSB40008233, seit 1. 1. 2007). § 12 Abs 4 setzt §§ 7 bis 10 in der Fassung LGBl. Nr. 124/2006
  mit 1. 1. 2007 in Kraft; § 12 Abs 5 nennt als Änderung 2011 nur § 7 Abs 8 und 9 sowie § 9 Abs 1 und 1a. Die hier gerechneten Absätze
  sind davon nicht betroffen. Die Vorfassung (bis 4. 8. 2011) ist nicht gelesen, das ist ein offener Punkt.
* § 7 Abs 1 bis 9 gelten für die Landeslehrer an land- und forstwirtschaftlichen Berufs- und Fachschulen.
* § 12 Abs 2 (Außerkrafttreten des Landeslehrerdiensthoheitsgesetzes 1953) und § 12 Abs 6 (Leistungsfeststellung ab 2014) sind
  nicht Teil der Rechnung.

## Lesarten

* **„nur bei Anwesenheit von mindestens drei Mitgliedern (Ersatzmitgliedern)“ (§ 8 Abs 2):** Gelesen als notwendige Bedingung: Bei weniger als drei Mitgliedern ist die
  Kommission nicht beschlussfähig (`nein`). Bei drei oder mehr bleibt es `offen`, denn der Satz nennt keine weitere Voraussetzung.
  Das unterscheidet sich vom Steiermärkischen Gesetz, das „beschlußfähig, wenn …“ sagt.
* **Stimmenmehrheit (§ 8 Abs 3):** Mehr Ja- als Nein-Stimmen beschließen; Gleichstand ist keine Mehrheit. Stimmenthaltung ist nicht
  zulässig: Ja- und Nein-Stimmen ergeben die Anwesenden, sonst `offen`.
* **Urlaub von mehr als drei Monaten (§ 7 Abs 4):** Kalendermonate (`Datum.plusMonate`). Drei Monate genau sind nicht mehr als drei Monate.
* **Abberufung (§ 7 Abs 5):** „sind … abzuberufen, wenn“ wird als Pflicht gelesen, wenn einer der vier Fälle vorliegt. Der Text nennt
  diese vier Fälle; weitere Gründe (§ 7 Abs 9, grobe Pflichtverletzung) sind nicht gerechnet, daher bleibt es ohne Fall bei `offen`.

## Befunde

* **Die Besetzung ist fest.** Vorsitz und drei weitere Mitglieder, davon eine rechtskundige Person, eine mit Technikstudium und eine mit
  Medizinstudium (`besetzungSbg`). Mehr oder weniger als vier Mitglieder ist nie richtig.
* **Abberufung nur mit Grund aus Abs 5.** Die vier Fälle des Abs 5 schreiben die Abberufung vor; Abs 9 (grobe Pflichtverletzung, gesundheitliche Gründe) ist nicht gerechnet (`abberufung_nur_mit_grund`).
* **Ruhen ist keine Abberufung.** Ein ruhendes Mitglied bleibt Mitglied; der Ersatz tritt nur an seine Stelle (§ 7 Abs 3 vierter Satz),
  `ruhtFestgestellt` sagt nur, dass das Ruhen vorliegt.

## Rechtsprechung

Abfrage zu § 7 und § 8 (Kommission für den Schutz, Beschluss, Abberufung, Ruhen) steht aus; siehe `RIS-WANT.md`. Nichts davon ist hier zitiert.

## Nicht modelliert

* § 1 (Zuständigkeit der Landesregierung, Schulfestigkeit durch Verordnung nach Anhörung, Verwendung der Geldstrafen), § 2 (Leistungsfeststellung
  durch das Amt der Landesregierung, Religionslehrer: Anhörung der Kirche), § 4 (Disziplinarverfahren vor der Dienstbehörde, Disziplinaranwalt,
  Untersuchungskommissäre), § 5 (Koordination der Sozialversicherung: Dachverband, Zugangsstelle), § 3, § 5 und § 6 (aufgehoben seit 2014, § 12 Abs 6).
* § 7 Abs 1 (Überprüfung der Einhaltung der Schutzpflichten), Abs 3 (Bestellung für die Dauer der Personalvertretung, Ersatzmitglieder
  und das Zentralausschuss-Mitglied: Verfahren), Abs 6 (Erlöschen: rechtskräftige Disziplinarstrafe, Ausscheiden aus dem Dienststand), Abs 7
  (Nachbesetzung), Abs 8 (Weisungsfreiheit), Abs 9 erster Satz (Unterrichtungsrecht der Landesregierung).
* § 8 Abs 1 (Einberufung auf Verlangen, Sitzungsturnus), Abs 4 und 5 (Geschäftsstelle, Verordnung über die Geschäftsführung).
* § 9 (Kontrollorgane, Berichte, Schulungen, Mitteilung von Grenzwertüberschreitungen), § 10 (Sicherheitsvertrauenspersonen), § 11
  (Verweisungen auf das LLDG 1985 und das SV-EG, Richtlinie 89/391/EWG), § 12 Abs 3 bis 8 (Übergangsrecht).
* Schulfestigkeits-Verordnung für landwirtschaftliche Fachschulen (10001098), erlassen nach § 1 Abs 2: nicht gerechnet; sie bestimmt die Schulfestigkeit, nicht die Kommission.

-/

namespace AustrianLawLean.SbgLFDHG.Kommission

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Besetzung der Kommission (§ 7 Abs 2; `landesbedienstet`: alle Mitglieder sind Landesbedienstete): Vorsitz und drei weitere Mitglieder, davon eine rechtskundige Person, eine mit abgeschlossenem
    Technikstudium und eine mit abgeschlossenem Medizinstudium. Fehlt eine Eigenschaft oder stimmt die Zahl nicht, ist die Besetzung
    nicht richtig (`nein`). Sonst sagt der Satz allein nichts zu einem Ja (`offen`). -/
def besetzungSbg (mitglieder : Nat) (landesbedienstet rechtskundig technik medizin : Bool) : Wertung :=
  if mitglieder != 4 || !(landesbedienstet && rechtskundig && technik && medizin) then .nein else .offen

/-- Ausgewiesen: Vier Mitglieder mit allen drei Eigenschaften sind richtig besetzt. -/
example : besetzungSbg 4 true true true true = .offen := by decide

/-- Ausgewiesen: Ohne Technikstudium ist die Besetzung nicht richtig. -/
example : besetzungSbg 4 true true false true = .nein := by decide

/-- Urlaub von mehr als drei Monaten (§ 7 Abs 4): Beginn und Ende zählen mit. Der Urlaub ist mehr als drei Monate, wenn das Ende den Tag
    erreicht, der drei Kalendermonate nach Beginn liegt (`plusMonate`). -/
def urlaubLaenger (beginn ende : Datum) : Bool :=
  Datum.le (Datum.plusMonate beginn 3) ende

/-- Ausgewiesen: Ein Urlaub vom 1. Jänner bis 31. März ist genau drei Monate lang, also nicht mehr. -/
example : urlaubLaenger ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false := by decide

/-- Ausgewiesen: Bis 1. April ist er einen Tag länger als drei Monate. -/
example : urlaubLaenger ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = true := by decide

/-- Ruhen der Kommissionsmitgliedschaft (§ 7 Abs 4): bei einem laufenden Disziplinarverfahren bis zum rechtskräftigen Abschluss,
    bei Suspendierung, bei Außerdienststellung, bei einem Urlaub von mehr als drei Monaten und während Ausbildungs-, Präsenz- oder
    Zivildienst. Die Eingaben sind Tatsachen; das Ergebnis sagt nur, dass ein Fall vorliegt. -/
def ruhtFestgestellt (disziplinarVerfahrenLaeuft suspendiert ausserDienst urlaubLaenger dienst : Bool) : Bool :=
  disziplinarVerfahrenLaeuft || suspendiert || ausserDienst || urlaubLaenger || dienst

/-- Ausgewiesen: Ein Urlaub von mehr als drei Monaten lässt die Mitgliedschaft ruhen. -/
example : ruhtFestgestellt false false false true false = true := by decide

/-- Ausgewiesen: Ohne einen der Fälle ruht nichts. -/
example : ruhtFestgestellt false false false false false = false := by decide

/-- Abberufung (§ 7 Abs 5): Die Mitglieder sind abzuberufen, wenn sie es verlangen (`verlangt`), ihre Eignung weggefallen ist
    (`eignungWeg`), sie an zwei aufeinander folgenden Sitzungen trotz ordnungsgemäßer Einladung unentschuldigt fehlten
    (`aufeinanderfolgendUnentschuldigt` zählt diese Sitzungen) oder die Voraussetzungen der Bestellung entfallen sind
    (`voraussetzungWeg`). Ein Fall genügt (`ja`). Ohne Fall bleibt es `offen`, weil weitere Gründe (§ 7 Abs 9) nicht gerechnet sind. -/
def abberufungGeboten (verlangt eignungWeg voraussetzungWeg : Bool) (aufeinanderfolgendUnentschuldigt : Nat) : Wertung :=
  if verlangt || eignungWeg || voraussetzungWeg || 2 ≤ aufeinanderfolgendUnentschuldigt then .ja else .offen

/-- Ausgewiesen: Zwei unentschuldigte Sitzungen nacheinander verpflichten zur Abberufung. -/
example : abberufungGeboten false false false 2 = .ja := by decide

/-- Ausgewiesen: Eine unentschuldigte Sitzung allein reicht nicht. -/
example : abberufungGeboten false false false 1 = .offen := by decide

/-- Ausgewiesen: Die Abberufung ist nur vorgeschrieben, wenn einer der Fälle vorliegt: ohne Fall nie ein Ja. -/
theorem abberufung_nur_mit_grund (a e v : Bool) (n : Nat) (h : a = false) (h2 : e = false) (h3 : v = false) (h4 : n < 2) :
    abberufungGeboten a e v n ≠ .ja := by
  subst h; subst h2; subst h3
  unfold abberufungGeboten
  simp [h4]

/-- Beschlussfähigkeit (§ 8 Abs 2, Lesart notwendige Bedingung): Bei weniger als drei Mitgliedern nicht beschlussfähig (`nein`),
    sonst `offen`. -/
def beschlussfaehigSbg (anwesend : Nat) : Wertung :=
  if anwesend < 3 then .nein else .offen

/-- Ausgewiesen: Zwei Anwesende reichen nicht. -/
example : beschlussfaehigSbg 2 = .nein := by decide

/-- Ausgewiesen: Drei Anwesende sind die Untergrenze, weitere Voraussetzungen bleiben offen. -/
example : beschlussfaehigSbg 3 = .offen := by decide

/-- Beschluss (§ 8 Abs 3; `vertreter` sind Vertreter eines privaten Schulerhalters mit Stimmrecht, sie zählen nicht zur Beschlussfähigkeit): Stimmenmehrheit, das heißt mehr Ja- als Nein-Stimmen; Gleichstand beschließt nicht. Unter drei Anwesenden
    gibt es keinen Beschluss (`nein`). Stimmenthaltung ist unzulässig: Ja- und Nein-Stimmen müssen die Anwesenden ergeben, sonst `offen`. -/
def beschlussSbg (anwesend vertreter ja nein : Nat) : Wertung :=
  if anwesend < 3 then .nein
  else if ja + nein ≠ anwesend + vertreter then .offen
  else if nein < ja then .ja
  else .nein

/-- Ausgewiesen: Drei zu eins beschließen. -/
example : beschlussSbg 4 0 3 1 = .ja := by decide

/-- Ausgewiesen: Zwei zu zwei beschließen nicht. -/
example : beschlussSbg 4 0 2 2 = .nein := by decide

/-- Ausgewiesen: Drei Mitglieder mit Vertreter zählen nur mit drei Mitgliedern; der Vertreter entscheidet das Quorum nicht. -/
example : beschlussSbg 2 1 2 1 = .nein := by decide

/-- Ausgewiesen: Unter drei Anwesenden beschließt die Kommission nicht, auch wenn alle dafür sind. -/
theorem beschluss_unter_drei_nie_ja (a v j n : Nat) (h : a < 3) : beschlussSbg a v j n ≠ .ja := by
  unfold beschlussSbg
  simp [h]

/-- Stichtag: Die Antwort gilt für die Fassung ab `geltungsbeginn`. Für einen früheren Tag sagt das Modell nichts, dort
    steht `offen`. Die übrigen Funktionen prüfen den Stichtag nicht; der Aufrufer legt ihre Antwort damit auf den Tag. -/
def amStichtag (geltungsbeginn stichtag : Datum) (w : Wertung) : Wertung :=
  if Datum.lt stichtag geltungsbeginn then .offen else w

/-- Ausgewiesen: Vor dem Geltungsbeginn 2011-08-05 bleibt es bei `offen`, auch wenn die Antwort `ja` wäre. -/
example : amStichtag ⟨2011,8,5⟩ ⟨2000,1,1⟩ .ja = .offen := by decide

/-- Ausgewiesen: Am Geltungsbeginn selbst gilt die Antwort. -/
example : amStichtag ⟨2011,8,5⟩ ⟨2011,8,5⟩ .nein = .nein := by decide

end AustrianLawLean.SbgLFDHG.Kommission
