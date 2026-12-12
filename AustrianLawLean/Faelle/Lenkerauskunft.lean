import AustrianLawLean.KFG.Zulassungsbesitzer
import AustrianLawLean.KFG.Lenkerauskunft
import AustrianLawLean.KFG.Zulassung
import AustrianLawLean.KFG.Strafen
import AustrianLawLean.StVO.Geschwindigkeit
import AustrianLawLean.VStG.Strafverfahren

/-!
# Fall 6.15: Das Radarfoto, die Mutter und die Lenkerauskunft

## Sachverhalt

Am Montag, 12. Oktober 2026, wird im Ortsgebiet ein Pkw mit 66 km/h (nach Abzug der Messtoleranz)
statt der erlaubten 50 km/h fotografiert. Zulassungsbesitzerin ist Frau Huber, gefahren ist ihr Sohn
Lukas, der eine Lenkberechtigung hat. Die Behörde fertigt am Freitag, 4. Dezember 2026, eine
Anonymverfügung aus; Frau Huber zahlt nicht, weil sie selbst nicht gefahren ist. Die Anonymverfügung
wird gegenstandslos (vier Wochen enden wegen des Feiertags am 1. Jänner erst am Montag, 4. Jänner
2027). Nun fragt die Behörde schriftlich nach dem Lenker; die Aufforderung wird Frau Huber am Montag,
11. Jänner 2027, zugestellt. Frau Huber schreibt, dass ihr Sohn Lukas gefahren ist (mit seiner
Anschrift), und gibt den Brief am Dienstag, 26. Jänner 2027, zur Post; er langt am Donnerstag, 28. Jänner,
bei der Behörde ein.

War das rechtzeitig? Was droht Frau Huber, und was ihrem Sohn? Was wäre, wenn die Behörde die Frage
wiederholt, wenn Frau Huber die Wiedereinsetzung bewilligt bekommt, wenn Lukas keine Lenkberechtigung
gehabt hätte, und was gilt, wenn Frau Huber das Auto verkauft?

## Was der Fall zeigt

* **Die Frist endet am 25. Jänner; maßgebend ist die Postaufgabe, aber erst einen Tag zu spät:** Zwei
  Wochen ab Zustellung am 11. Jänner 2027 sind der 25. Jänner 2027. Frau Huber hat den Brief am 26. Jänner
  aufgegeben, einen Tag nach dem Fristende; nach dem Verstärkten Senat des VwGH (93/03/0156) wird der
  Postlauf nicht eingerechnet, es zählt die Postaufgabe: Die Auskunft ist zu spät, auch wenn der Brief
  am 28. Jänner einlangt. Hätte sie ihn am 25. Jänner aufgegeben, wäre die Auskunft rechtzeitig gewesen
  (`huber_lenkerauskunft`, `KFG/Lenkerauskunft`). Der Tatbestand des § 103 Abs 2 in
  Verbindung mit § 134 Abs 1 KFG ist objektiv erfüllt; Frau Huber hat die erste Anfrage versäumt und
  kann dafür bis zu 10 000 Euro Geldstrafe bekommen, bei erster Bestrafung nur Geldstrafe
  (`huber_strafe`). Das Verschulden (§ 5 VStG, Ungehorsamsdelikt) ist nicht modelliert.
* **Die Wiederholung der Anfrage ändert nichts:** Fragt die Behörde nochmals zum selben Sachverhalt,
  muss Frau Huber nicht mehr antworten, bleibt aber für das Versäumnis der ersten Anfrage strafbar
  (`huber_wiederholung`). Mit bewilligter Wiedereinsetzung in den vorigen Stand wäre die Auskunft
  rechtzeitig (`huber_wiedereinsetzung`).
* **Der Sohn bleibt strafbar, die Behörde ist nicht an die Auskunft gebunden:** Für Lukas gelten die
  Überschreitung von 16 km/h im Ortsgebiet und der Strafrahmen von 0 bis 726 Euro des § 99 Abs 3 lit a
  StVO; die Behörde würdigt die Lenkereigenschaft frei (VwGH Ra 2017/02/0091, siehe
  `KFG/Lenkerauskunft`; dort nicht modelliert) (`lukas_strafe`).
* **Die Mutter hat auch selbst Pflichten (Variante):** Hätte Lukas keine Lenkberechtigung gehabt, wäre
  das Überlassen des Autos ein Verstoß der Zulassungsbesitzerin gegen § 103 Abs 1 Z 3 lit a KFG
  (`variante_ohne_lenkberechtigung`).
* **Verkauf des Autos:** Verkauft Frau Huber den Pkw, muss sie ihn abmelden (§ 43 Abs 4 lit c KFG);
  kommt sie dem nicht nach, kann die Behörde die Zulassung aufheben (Ermessen, § 44 Abs 2 lit g KFG),
  muss aber nicht (`huber_verkauf`).

## Verwendete Normen

RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
KFG § 103 (`NOR40253991`), § 134 (`NOR40279612`), § 43 (`NOR40277026`), § 44 (`NOR40273762`); StVO
§ 99 (`NOR40280099`, siehe `StVO/Geschwindigkeit`); VStG § 49a (`NOR40280810`, siehe
`VStG/Strafverfahren`).

## Nicht modelliert

* Verschulden (§ 5 VStG), Strafbemessung, Verjährung (§ 31 VStG), die Voraussetzungen der
  Wiedereinsetzung (§ 71 AVG: unvorhergesehenes oder unabwendbares Ereignis, Antragsfrist), die
  Zustellung, die Höhe der Anonymverfügung.
* Die Verfassungsbestimmung und das Aussageverweigerungsrecht von Familienangehörigen (hier nicht
  geprüft); die Frage, ob der Pkw nach dem Verkauf bis zur Abmeldung noch ihr zugerechnet wird.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Lenkerauskunft

open AustrianLawLean.KFG.Lenkerauskunft AustrianLawLean.AVG.Fristen

/-- Die Aufforderung: schriftlich, zugestellt am Montag, 11. Jänner 2027. -/
def anfrage : Anfrage := { schriftlich := true, zugestellt := tagNr 2027 1 11 }

/-- Die Antwort von Frau Huber: Lukas mit Name und Anschrift, am 26. Jänner 2027 zur Post gegeben, am
    28. Jänner 2027 eingelangt. -/
def antwort : Auskunft :=
  { einlangen := tagNr 2027 1 28, postaufgabe := some (tagNr 2027 1 26), inhalt := .lenkerBenannt true true }

/-- Teil 1: Die Anonymverfügung (ausgefertigt am 4. Dezember 2026, nicht gezahlt) ist gegenstandslos. Die
    Frist der Lenkeranfrage endet am Montag, 25. Jänner 2027; die am 26. Jänner zur Post gegebene Antwort
    ist zu spät, die am 25. Jänner zur Post gegebene (auch wenn sie erst am 27. Jänner einlangt) wäre
    rechtzeitig gewesen; mit Wiedereinsetzung ist sie rechtzeitig. -/
theorem huber_lenkerauskunft :
    VStG.Strafverfahren.anonymStatus kalender2026 (tagNr 2026 12 4) none = .gegenstandslos ∧
    fristEnde kalender2026 anfrage = some (tagNr 2027 1 25) ∧
    beurteile kalender2026 anfrage (some antwort) false false = .zuSpaet ∧
    beurteile kalender2026 anfrage
      (some { antwort with einlangen := tagNr 2027 1 27, postaufgabe := some (tagNr 2027 1 25) })
      false false = .erfuellt := by
  decide

/-- Teil 2: Die Nichterteilung binnen der Frist erfüllt den Tatbestand objektiv. Eine Geldstrafe bis
    10 000 Euro ist möglich; ohne frühere Bestrafung wegen der gleichen Zuwiderhandlung (die schärfste
    zulässige Strafe ist die Geldstrafe) keine Freiheitsstrafe; erst mit Vorstrafen und Bedarf
    kämen Freiheitsstrafen in Betracht. -/
theorem huber_strafe :
    tatbestandErfuellt (beurteile kalender2026 anfrage (some antwort) false false) = true ∧
    KFG.Strafen.geldstrafeImRahmen 10000 = true ∧
    KFG.Strafen.schaerfsteZulaessige 0 true = .nurGeldstrafe ∧
    KFG.Strafen.schaerfsteZulaessige 1 true = .geldOderFreiheitsstrafe := by
  decide

/-- Teil 3: Wiederholt die Behörde die Anfrage zum selben Sachverhalt, besteht keine Pflicht zur
    Antwort; das Versäumnis der ersten Anfrage bleibt strafbar. -/
theorem huber_wiederholung :
    antwortpflicht [.gleicherSachverhalt] = false ∧
    antwortpflicht [] = true ∧
    tatbestandErfuellt (beurteile kalender2026 anfrage (some antwort) false false) = true := by
  decide

/-- Teil 3 (Wiedereinsetzung): Mit bewilligter Wiedereinsetzung gilt die Antwort als rechtzeitig. -/
theorem huber_wiedereinsetzung :
    beurteile kalender2026 anfrage (some antwort) false true = .erfuellt ∧
    tatbestandErfuellt (beurteile kalender2026 anfrage (some antwort) false true) = false := by
  decide

/-- Teil 4: Für Lukas: 16 km/h zu viel im Ortsgebiet sind eine Übertretung nach § 99 Abs 3 lit a StVO,
    Strafrahmen 0 bis 726 Euro; die Entziehung der Lenkberechtigung ist nicht Folge (keine bestimmte
    Tatsache). -/
theorem lukas_strafe :
    StVO.Geschwindigkeit.strafstufe .ortsgebiet (66 - StVO.Geschwindigkeit.zulaessig .ortsgebiet)
      = .abs3litA ∧
    StVO.Geschwindigkeit.strafrahmen .abs3litA = (0, 726) ∧
    StVO.Geschwindigkeit.entziehung .ortsgebiet (66 - StVO.Geschwindigkeit.zulaessig .ortsgebiet)
      StVO.Geschwindigkeit.gemessenErstmals
      = .keineBestimmteTatsache := by
  decide

/-- Variante: Hätte Lukas keine Lenkberechtigung gehabt, durfte Frau Huber ihm das Lenken nicht
    überlassen (§ 103 Abs 1 Z 3 lit a); mit Lenkberechtigung durfte sie es. -/
theorem variante_ohne_lenkberechtigung :
    KFG.Zulassungsbesitzer.ueberlassenErlaubt .mitLenkberechtigung { lenkberechtigung := true }
      = true ∧
    KFG.Zulassungsbesitzer.ueberlassenErlaubt .mitLenkberechtigung {} = false := by
  decide

/-- Teil 5: Beim Verkauf muss Frau Huber das Auto abmelden; kommt sie dem nicht nach, kann die Behörde
    aufheben (muss aber nicht); mit dem Verkauf allein ohne Missachtung gibt es keinen Grund. -/
theorem huber_verkauf :
    KFG.Zulassung.abmeldepflichtig { nichtMehrBesitzer := true } = true ∧
    KFG.Zulassung.folge [.abmeldepflichtMissachtet] = .aufhebungMoeglich ∧
    KFG.Zulassung.folge [] = .keineAufhebung := by
  decide

end AustrianLawLean.Faelle.Lenkerauskunft
