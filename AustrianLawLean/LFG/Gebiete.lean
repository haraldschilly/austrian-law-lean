import AustrianLawLean.Grundlagen.Datum

/-!
# Luftfahrtgesetz: Zuständigkeit, UAS-Gebiete, Sicherheitszonen und Flugverbot (§ 24j Abs 1, 2, 2a, 10, § 24m, § 171 LFG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Luftfahrtgesetz (LFG, Gesetzesnummer 10011306): § 24j (`NOR40280183`, gilt bis 30. März 2027; die kundgemachte Fassung ab
31. März 2027 `NOR40280187` ändert nur Abs 8), § 24m (`NOR40280184`), § 171 (`NOR40280179`), § 173 (`NOR40280181`). Eine Abfrage mit `--datum 2030-01-01` liefert für § 24m und § 171 dieselben
Dokumentnummern.

**Rahmen.** Was umgangssprachlich „Flugverbotszone“ für Drohnen heißt, regelt das Unionsrecht über „geografische UAS-Gebiete“ (Art 15 der Durchführungsverordnung (EU) 2019/947; nicht
im RIS-Bundesrecht, nicht modelliert). Das LFG sagt nur, **wer** solche Gebiete durch Verordnung festlegen darf (§ 24j Abs 2 und 2a), nennt die Sicherheitszonen bei Militärflugplätzen
(§ 24m) und gibt den Behörden das Recht, Flüge zu verbieten (§ 171). Die Zonen selbst stehen in der Luftverkehrsregeln 2014 (siehe `LFG.Luftverkehrsregeln`). Zuständige Behörde für die Union
ist die Austro Control GmbH (§ 24j Abs 1); für den U-Space nach der Durchführungsverordnung (EU) 2021/664 der Bundesminister (Abs 10).

Zitate:
* **§ 24j Abs 1 Satz 2 LFG:** „Zuständige nationale Behörde sowie die notifizierende Behörde und die Marktüberwachungsbehörde im Sinne dieser Bestimmungen ist die Austro Control GmbH oder
  eine auf Grund einer Übertragung gemäß § 140b zuständige Behörde.“
* **§ 24j Abs 2 Satz 1 und 3 LFG:** „Geographische UAS-Gebiete gemäß Art. 15 der Durchführungsverordnung (EU) 2019/947 können vom Bundesminister bzw. von der Bundesministerin für
  Innovation, Mobilität und Infrastruktur, soweit dies im Interesse der Sicherheit der Luftfahrt erforderlich ist, oder von der örtlich zuständigen Landespolizeidirektion, soweit dies zu
  Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit erforderlich ist, oder von jedem anderen Bundesminister bzw. jeder anderen Bundesministerin in seinem bzw. ihrem jeweiligen
  Wirkungsbereich, mit Verordnung festgelegt werden. […] Es dürfen nur solche Flächen als Modellflugplätze gemäß Art. 15 Abs. 2 der Durchführungsverordnung (EU) 2019/947 ausgewiesen werden,
  die aufgrund ortspolizeilicher Genehmigungen oder entsprechender Ausweisungen in Flächenwidmungsplänen für den Flugmodell-Betrieb benützt werden dürfen.“
* **§ 24j Abs 2a Satz 1 LFG:** „Geographische UAS-Gebiete gemäß Art. 15 der Durchführungsverordnung (EU) 2019/947, welche im Interesse der Landesverteidigung erforderlich sind, können vom
  Bundesminister bzw. von der Bundesministerin für Landesverteidigung mit Verordnung festgelegt werden.“
* **§ 24j Abs 10 Satz 1 und 3 LFG:** „Zuständige Behörde im Sinne der Durchführungsverordnung (EU) 2021/664 über einen Rechtsrahmen für den U-Space, ABl. Nr. L 139 vom 23.4.2021 S. 161, sowie
  für die etwaige Ausweisung von U-Space-Lufträumen gemäß dieser Durchführungsverordnung ist der Bundesminister bzw. die Bundesministerin für Innovation, Mobilität und Infrastruktur. […] Im Fall
  der Ausweisung von U-Space-Lufträumen wird für die Bereitstellung der gemeinsamen Informationsdienste für die Gesamtheit der U-Space-Lufträume die Austro Control GmbH als exklusiver einziger
  Anbieter benannt.“
* **§ 24m LFG:** „Der Betrieb unbemannter Luftfahrzeuge in Sicherheitszonen bei Militärflugplätzen ist nur mit Zustimmung der örtlich zuständigen Militärflugleitung zulässig.“
* **§ 171 Abs 1 LFG:** „Bei Gefährdung der Sicherheit der Luftfahrt oder anderer öffentlicher Interessen obliegt es den von der Austro Control GmbH ermächtigten Organen, den von einer auf Grund
  einer Übertragung gemäß § 140b zuständigen Behörde im Rahmen ihrer Zuständigkeiten gemäß § 141 Abs. 4 ermächtigten Organen, den mit der Wahrnehmung des Flugverkehrsdienstes betrauten
  Organen, in für die militärische Nutzung reservierten Lufträumen (§ 121) den in Betracht kommenden militärischen Dienststellen und den Organen des öffentlichen Sicherheitsdienstes, die Durchführung
  von Flügen zu verbieten. Eine Gefährdung der Sicherheit der Luftfahrt oder anderer öffentlicher Interessen ist insbesondere anzunehmen, wenn 1. die für den Flug notwendigen
  Zivilluftfahrerberechtigungen oder die Voraussetzungen für eine Verwendung des Luftfahrzeuges im Fluge weder nachgewiesen noch glaubhaft gemacht werden können, 2. der verantwortliche Pilot sich
  offensichtlich in einem durch Alkohol, Drogen oder Suchtgift beeinträchtigten Zustand befindet, […] 5. der Flug gegen im Interesse der Verminderung des Fluglärms erlassene Gesetze, Verordnungen
  oder Bescheide verstoßen würde […]“
* **§ 171 Abs 3 Satz 1 LFG:** „Erweist sich ein Eingriff (Abs. 2) als erforderlich, darf er dennoch nur geschehen, soweit er die Verhältnismäßigkeit zum Anlaß und zum angestrebten Erfolg wahrt.“
* **§ 173 Abs 49 LFG (Auszug):** „§ 24j Abs. 2 und 2a und § 24m samt Überschrift in der Fassung des BGBl. I Nr. 80/2026 treten mit 1. Oktober 2026 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LFG §171" --gericht Vwgh` und `"LFG §24j"` (Vwgh, Justiz): 0 Treffer. Keine Rechtsprechung zu UAS-Gebieten, zur Sicherheitszone oder zum Flugverbot nach § 171 bei Drohnen gefunden. Zur Frage des Issue #147 (Reichweite von „in für die militärische Nutzung reservierten
Lufträumen“ in § 171 Abs 1) ebenfalls nichts: Volltextsuche in Vwgh, Vfgh, Justiz, Lvwg ohne Treffer; BVwG 2. 3. 2020, W271 2200910-1 (`BVWGT_20200302_W271_2200910_1_00`) gibt § 171 Abs 1 nur im Wortlaut wieder und
prüft Weisungen eines Fluglotsen, nicht die Organe des öffentlichen Sicherheitsdienstes. Materialien siehe Annahmen.

## Annahmen (Lesart)

* **Stichtag.** Abs 2, Abs 2a und § 24m gelten seit 1. Oktober 2026 (§ 173 Abs 49). Für Tage davor gibt das Modell kein Ergebnis (`none` bzw. `nichtInKraft`): die frühere Fassung wurde nicht gelesen und ist nicht
  modelliert.
* **Wer darf festlegen.** Die drei Behörden des Abs 2 stehen im Gesetz nebeneinander, jede „soweit“ ihr Zweck es erfordert; das Modell ordnet je Zweck genau eine Behörde zu und lässt offen, ob zwei Behörden denselben Raum
  festlegen dürfen.
* **Wer in § 171 Abs 1 nur im militärisch reservierten Luftraum verbieten darf.** Der Satz lautet: „…, in für die militärische Nutzung reservierten Lufträumen (§ 121) den in Betracht
  kommenden militärischen Dienststellen und den Organen des öffentlichen Sicherheitsdienstes, die Durchführung von Flügen zu verbieten.“ Die Wendung „in für die militärische Nutzung
  reservierten Lufträumen“ kann sich nach der Wortstellung nur auf die Dienststellen oder auf beide Gruppen beziehen (kein Komma vor „und“). Das Modell bezieht sie nur auf die militärischen
  Dienststellen; die Organe des öffentlichen Sicherheitsdienstes dürfen danach überall verbieten (**Lesart**, keine Rechtsprechung gefunden).
  **Issue #147, teilweise (Materialien, keine Rechtsprechung):** Die Fassung bis 30. Juni 2008 (Fassung vom 1. 6. 2007, `NOR40074827`; die ältere Fassung 1. 9. 1997 bis 23. 2. 2006, `NOR12157754`, hat denselben Wortlaut dieser Stelle mit Komma) lautete: „…, in Ausnahmebereichen (§ 121) den in Betracht kommenden
  militärischen Dienststellen, und den Organen des öffentlichen Sicherheitsdienstes, die Durchführung von Flügen zu verbieten.“ Dort stand ein Komma vor „und“, der Sicherheitsdienst war also nicht
  auf Ausnahmebereiche beschränkt. BGBl. I Nr. 83/2008 (Inkrafttreten 1. Juli 2008) ersetzte nur die Wortfolge bis einschließlich „militärischen Dienststellen,“ (Regierungsvorlage 537 der
  Beilagen XXIII. GP, Gesetzestext Z 75); das Komma entfiel dabei. Die Erläuterungen zu Z 70, 72, 75 und 76 (§ 171 Abs 1 und 4) sagen nur: „Diese Bestimmungen (insbesondere die Zitierungen)
  sollen an die geänderten §§ 119 ff angepasst werden.“ Von einer Einschränkung der Organe des öffentlichen Sicherheitsdienstes ist dort nicht die Rede. Das stützt die Lesart (Materialien binden
  nicht; die Wortstellung der geltenden Fassung entscheidet das nicht). Offen bleibt, wie ein Gericht die geltende Wortstellung ohne Komma auslegt.
* **„insbesondere“ in § 171 Abs 1.** Die Aufzählung ist beispielhaft. Das Modell kennt deshalb nur die Fälle Regelbeispiel erfüllt oder kein gelesenes Regelbeispiel erfüllt; Letzteres heißt **nicht**, dass keine Gefährdung
  vorliegt.

## Befunde

* `gebiet_je_zweck`: Je Zweck genau eine Behörde: Luftsicherheit der Bundesminister für Mobilität, öffentliche Ordnung die Landespolizeidirektion, Landesverteidigung der Bundesminister für Landesverteidigung, anderes Wirkungsgebiet das jeweilige Bundesministerium.
* `keine_gebiete_vor_oktober_2026`: Vor dem 1. Oktober 2026 gibt das Modell weder eine Behörde für UAS-Gebiete noch eine Zustimmungspflicht in Sicherheitszonen (Fassung nicht modelliert).
* `modellflugplatz_nur_mit_genehmigung`: Als Modellflugplatz darf eine Fläche nur ausgewiesen werden, wenn eine ortspolizeiliche Genehmigung oder eine Ausweisung im Flächenwidmungsplan besteht.
* `militaer_nur_im_reservierten_luftraum`: Militärische Dienststellen dürfen Flüge nur in für die militärische Nutzung reservierten Lufträumen verbieten; die anderen genannten Organe überall (nach der **Lesart** der Annahmen auch die Organe des öffentlichen Sicherheitsdienstes, damit die Polizei bei Drohnen; ob die Einschränkung auch für sie gilt, ist offen; Issue #147, teilweise: die Materialien 2008 nennen keine Änderung, siehe Annahmen).
* `uspace_informationsdienst`: Bei der Ausweisung eines U-Space-Luftraums ist die Austro Control GmbH exklusiver Anbieter der Informationsdienste, es sei denn, die Verordnung bestimmt Abweichendes.

## Nicht modelliert

* Die Zonen selbst (Anhänge der LVR 2014), das Verfahren der Verordnungen, Auflagen, Zwangsmaßnahmen nach § 171 Abs 2 und die Verhältnismäßigkeit im Einzelnen (Abs 3), Hilfe der Sicherheitsorgane (Abs 4), die weiteren Regelbeispiele
  (Z 3, 4, 6), Zuständigkeiten für Vollziehung (§ 175), Übertragung von Zuständigkeiten (§ 140b), Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LFG.Gebiete

open AustrianLawLean.Grundlagen (Datum)

/-- § 173 Abs 49 LFG: Abs 2, Abs 2a und § 24m treten am 1. Oktober 2026 in Kraft. -/
def inkrafttreten : Datum := ⟨2026, 10, 1⟩

/-- Gilt die Fassung der Abs 2 und 2a und des § 24m an diesem Tag? -/
def inKraft (tag : Datum) : Bool := Datum.le inkrafttreten tag

/-! ## § 24j Abs 1, 2, 2a, 10: Zuständigkeit -/

/-- Behörden und Organe, die in diesem Modul vorkommen. -/
inductive Behoerde where
  /-- Austro Control GmbH oder die nach § 140b zuständige Behörde (Abs 1). -/
  | austroControl
  /-- Bundesminister bzw. Bundesministerin für Innovation, Mobilität und Infrastruktur. -/
  | bundesministerMobilitaet
  /-- Örtlich zuständige Landespolizeidirektion. -/
  | landespolizeidirektion
  /-- Jeder andere Bundesminister bzw. jede andere Bundesministerin im jeweiligen Wirkungsbereich. -/
  | anderesBundesministerium
  /-- Bundesminister bzw. Bundesministerin für Landesverteidigung. -/
  | bundesministerLandesverteidigung
  deriving DecidableEq, Repr

/-- Der Zweck einer Verordnung über geografische UAS-Gebiete. -/
inductive Zweck where
  /-- Im Interesse der Sicherheit der Luftfahrt (Abs 2). -/
  | sicherheitDerLuftfahrt
  /-- Zur Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit (Abs 2). -/
  | oeffentlicheRuheOrdnungSicherheit
  /-- Im Wirkungsbereich eines anderen Bundesministers (Abs 2). -/
  | wirkungsbereichAndererMinister
  /-- Im Interesse der Landesverteidigung (Abs 2a). -/
  | landesverteidigung
  deriving DecidableEq, Repr

/-- § 24j Abs 2 und 2a LFG: Wer darf geografische UAS-Gebiete mit Verordnung festlegen? `none` vor dem 1. Oktober 2026: Fassung nicht modelliert. -/
def uasGebietFestlegen (tag : Datum) (z : Zweck) : Option Behoerde :=
  if !inKraft tag then none
  else
    some (match z with
      | .sicherheitDerLuftfahrt => .bundesministerMobilitaet
      | .oeffentlicheRuheOrdnungSicherheit => .landespolizeidirektion
      | .wirkungsbereichAndererMinister => .anderesBundesministerium
      | .landesverteidigung => .bundesministerLandesverteidigung)

/-- § 24j Abs 1 Satz 2 LFG: Zuständige nationale Behörde für die unionsrechtlichen Bestimmungen über Drohnen ist die Austro Control GmbH (oder die nach § 140b zuständige Behörde). -/
def zustaendigeBehoerde : Behoerde := .austroControl

/-- Befund: Je Zweck genau eine Behörde, ab 1. Oktober 2026 (Beispiele für alle vier Zwecke). -/
theorem gebiet_je_zweck :
    uasGebietFestlegen ⟨2026, 12, 9⟩ .sicherheitDerLuftfahrt = some .bundesministerMobilitaet ∧
    uasGebietFestlegen ⟨2026, 12, 9⟩ .oeffentlicheRuheOrdnungSicherheit = some .landespolizeidirektion ∧
    uasGebietFestlegen ⟨2026, 12, 9⟩ .wirkungsbereichAndererMinister = some .anderesBundesministerium ∧
    uasGebietFestlegen ⟨2026, 12, 9⟩ .landesverteidigung = some .bundesministerLandesverteidigung ∧
    zustaendigeBehoerde = .austroControl := by
  decide

/-- Befund: Vor dem 1. Oktober 2026 gibt das Modell keine Behörde (Fassung vor dem BGBl. I Nr. 80/2026 nicht modelliert). -/
theorem keine_gebiete_vor_oktober_2026 (z : Zweck) : uasGebietFestlegen ⟨2026, 9, 30⟩ z = none := by
  cases z <;> decide

/-- § 24j Abs 2 Satz 3 LFG: Eine Fläche darf nur dann als Modellflugplatz ausgewiesen werden, wenn sie aufgrund ortspolizeilicher Genehmigung oder entsprechender Ausweisung im Flächenwidmungsplan für den Flugmodell-Betrieb benützt werden darf. -/
def modellflugplatzAusweisbar (ortspolizeilicheGenehmigung ausweisungImFlaechenwidmungsplan : Bool) : Bool :=
  ortspolizeilicheGenehmigung || ausweisungImFlaechenwidmungsplan

/-- Befund: Ohne Genehmigung und ohne Ausweisung im Flächenwidmungsplan keine Ausweisung als Modellflugplatz. -/
theorem modellflugplatz_nur_mit_genehmigung (a b : Bool) :
    modellflugplatzAusweisbar a b = false ↔ a = false ∧ b = false := by
  cases a <;> cases b <;> decide

/-- § 24j Abs 10 Satz 3 LFG: Anbieter der gemeinsamen Informationsdienste im U-Space. -/
inductive Informationsdienst where
  /-- Die Austro Control GmbH als exklusiver einziger Anbieter. -/
  | austroControlExklusiv
  /-- Nicht exklusiv, weil die Verordnung über die Ausweisung es so bestimmt (Satz 4: Zweckmäßigkeit, Sparsamkeit, Wirtschaftlichkeit, Sicherheit der Luftfahrt steht nicht entgegen). -/
  | nichtExklusiv
  deriving DecidableEq, Repr

/-- § 24j Abs 10 LFG: Anbieter der Informationsdienste: die Austro Control GmbH exklusiv, es sei denn, die Verordnung bestimmt Abweichendes. -/
def informationsdienst (verordnungBestimmtAbweichendes : Bool) : Informationsdienst :=
  if verordnungBestimmtAbweichendes then .nichtExklusiv else .austroControlExklusiv

/-- Befund: Ohne abweichende Bestimmung in der Verordnung ist die Austro Control GmbH exklusiver Anbieter der Informationsdienste. -/
theorem uspace_informationsdienst :
    informationsdienst false = .austroControlExklusiv ∧ informationsdienst true = .nichtExklusiv := by
  decide

/-! ## § 24m: Sicherheitszonen bei Militärflugplätzen -/

/-- Ergebnis zu § 24m. -/
inductive Sicherheitszone where
  /-- Mit Zustimmung der örtlich zuständigen Militärflugleitung zulässig (nach § 24m; andere Vorschriften bleiben). -/
  | zulaessigMitZustimmung
  /-- Ohne Zustimmung der Militärflugleitung nicht zulässig. -/
  | unzulaessigOhneZustimmung
  /-- § 24m war an diesem Tag noch nicht in Kraft (Fassung nicht modelliert). -/
  | nichtInKraft
  deriving DecidableEq, Repr

/-- § 24m LFG: Der Betrieb von Drohnen in Sicherheitszonen bei Militärflugplätzen ist nur mit Zustimmung der örtlich zuständigen Militärflugleitung zulässig. -/
def sicherheitszone (tag : Datum) (zustimmung : Bool) : Sicherheitszone :=
  if !inKraft tag then .nichtInKraft
  else if zustimmung then .zulaessigMitZustimmung else .unzulaessigOhneZustimmung

/-- Beispiele: Ab 1. Oktober 2026 ohne Zustimmung unzulässig, mit Zustimmung zulässig; am 30. September 2026 gab es die Regel nicht. -/
theorem sicherheitszone_beispiele :
    sicherheitszone ⟨2026, 12, 9⟩ false = .unzulaessigOhneZustimmung ∧
    sicherheitszone ⟨2026, 12, 9⟩ true = .zulaessigMitZustimmung ∧
    sicherheitszone ⟨2026, 9, 30⟩ true = .nichtInKraft ∧ sicherheitszone ⟨2026, 10, 1⟩ false = .unzulaessigOhneZustimmung := by
  decide

/-! ## § 171: Flugverbot -/

/-- Wer darf nach § 171 Abs 1 LFG Flüge verbieten? -/
inductive Organ where
  /-- Von der Austro Control GmbH ermächtigte Organe. -/
  | austroControlOrgan
  /-- Von der nach § 140b zuständigen Behörde ermächtigte Organe. -/
  | uebertragenBehoerdeOrgan
  /-- Mit dem Flugverkehrsdienst betraute Organe. -/
  | flugverkehrsdienst
  /-- Die in Betracht kommende militärische Dienststelle. -/
  | militaerischeDienststelle
  /-- Organe des öffentlichen Sicherheitsdienstes. -/
  | sicherheitsdienst
  deriving DecidableEq, Repr

/-- § 171 Abs 1 LFG: Darf das Organ den Flug verbieten? Militärische Dienststellen nur in für die militärische Nutzung reservierten Lufträumen (§ 121); die übrigen Organe bei Gefährdung der Sicherheit der Luftfahrt
    oder anderer öffentlicher Interessen. -/
def darfVerbieten (o : Organ) (imMilitaerischReserviertenLuftraum : Bool) : Bool :=
  match o with
  | .militaerischeDienststelle => imMilitaerischReserviertenLuftraum
  | _ => true

/-- Befund (Lesart, siehe Annahmen): Die Organe des öffentlichen Sicherheitsdienstes dürfen überall verbieten, die militärische Dienststelle nur im reservierten Luftraum. -/
theorem militaer_nur_im_reservierten_luftraum :
    darfVerbieten .militaerischeDienststelle false = false ∧ darfVerbieten .militaerischeDienststelle true = true ∧
    darfVerbieten .sicherheitsdienst false = true ∧ darfVerbieten .austroControlOrgan false = true := by
  decide

/-- Die gelesenen Regelbeispiele des § 171 Abs 1 Satz 2 (die Aufzählung ist „insbesondere“, also nicht abschließend). -/
inductive Regelbeispiel where
  /-- Z 1: Berechtigungen oder Voraussetzungen für die Verwendung im Fluge weder nachgewiesen noch glaubhaft gemacht. -/
  | berechtigungNichtNachgewiesen
  /-- Z 2: Der verantwortliche Pilot ist offensichtlich durch Alkohol, Drogen oder Suchtgift beeinträchtigt. -/
  | pilotBeeintraechtigt
  /-- Z 5: Der Flug würde gegen Fluglärmvorschriften verstoßen. -/
  | fluglaermVerstoss
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Regelbeispiele. -/
inductive Gefaehrdung where
  /-- Die Gefährdung ist nach einem Regelbeispiel „insbesondere anzunehmen“. -/
  | anzunehmen
  /-- Keines der gelesenen Regelbeispiele liegt vor; das heißt nicht, dass keine Gefährdung besteht. -/
  | keinGelesenesRegelbeispiel
  deriving DecidableEq, Repr

/-- § 171 Abs 1 Satz 2 LFG: Eine Gefährdung ist insbesondere anzunehmen, wenn ein Regelbeispiel vorliegt. -/
def gefaehrdung (vorliegend : List Regelbeispiel) : Gefaehrdung :=
  match vorliegend with
  | [] => .keinGelesenesRegelbeispiel
  | _ => .anzunehmen

/-- Befund: Ein einziges Regelbeispiel genügt; ohne Regelbeispiel ist die Antwort offen, nicht „keine Gefährdung“. -/
theorem ein_regelbeispiel_genuegt (r : Regelbeispiel) (rs : List Regelbeispiel) :
    gefaehrdung (r :: rs) = .anzunehmen := by
  simp [gefaehrdung]

/-- Beispiele: jeder Ausgang kommt vor. -/
theorem gefaehrdung_beispiele :
    gefaehrdung [] = .keinGelesenesRegelbeispiel ∧ gefaehrdung [.berechtigungNichtNachgewiesen] = .anzunehmen ∧
    gefaehrdung [.pilotBeeintraechtigt, .fluglaermVerstoss] = .anzunehmen := by
  decide

end AustrianLawLean.LFG.Gebiete
