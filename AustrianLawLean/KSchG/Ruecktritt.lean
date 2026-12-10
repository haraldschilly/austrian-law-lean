import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.AVG.Fristen

/-!
# Rücktritt bei Haustürgeschäften und bei Nichteintritt von Umständen (§§ 3, 3a KSchG)

Fassung: RIS, geltende Fassung vom 4. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz
(Gesetzesnummer `10002462`): § 3 (`NOR40204682`, seit 1. Jänner 2019), § 3a (`NOR40204683`, seit
1. Jänner 2019). Künftige Fassungen (Abfrage mit `--datum 2028-01-01`): keine.

Zitate (gekürzt):
* **§ 3 Abs 1 KSchG:** „Hat der Verbraucher seine Vertragserklärung weder in den vom Unternehmer für seine
  geschäftlichen Zwecke dauernd benützten Räumen noch bei einem von diesem dafür auf einer Messe oder einem
  Markt benützten Stand abgegeben, so kann er von seinem Vertragsantrag oder vom Vertrag zurücktreten.
  Dieser Rücktritt kann bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen erklärt werden.
  Der Lauf dieser Frist beginnt mit der Ausfolgung einer Urkunde, die zumindest den Namen und die
  Anschrift des Unternehmers, die zur Identifizierung des Vertrags notwendigen Angaben sowie eine
  Belehrung über das Rücktrittsrecht, die Rücktrittsfrist und die Vorgangsweise für die Ausübung des
  Rücktrittsrechts enthält, an den Verbraucher, frühestens jedoch mit dem Zustandekommen des Vertrags,
  bei Kaufverträgen über Waren mit dem Tag, an dem der Verbraucher den Besitz an der Ware erlangt. Ist
  die Ausfolgung einer solchen Urkunde unterblieben, so steht dem Verbraucher das Rücktrittsrecht für eine
  Frist von zwölf Monaten und 14 Tagen ab Vertragsabschluss beziehungsweise Warenlieferung zu; wenn der
  Unternehmer die Urkundenausfolgung innerhalb von zwölf Monaten ab dem Fristbeginn nachholt, so endet die
  verlängerte Rücktrittsfrist 14 Tage nach dem Zeitpunkt, zu dem der Verbraucher die Urkunde erhält.“
* **§ 3 Abs 2 KSchG:** „Das Rücktrittsrecht besteht auch dann, wenn der Unternehmer oder ein mit ihm
  zusammenwirkender Dritter den Verbraucher im Rahmen einer Werbefahrt, einer Ausflugsfahrt oder einer
  ähnlichen Veranstaltung oder durch persönliches, individuelles Ansprechen auf der Straße in die vom
  Unternehmer für seine geschäftlichen Zwecke benützten Räume gebracht hat.“
* **§ 3 Abs 3 KSchG:** „Das Rücktrittsrecht steht dem Verbraucher nicht zu, 1. wenn er selbst die
  geschäftliche Verbindung mit dem Unternehmer oder dessen Beauftragten zwecks Schließung dieses Vertrages
  angebahnt hat, 2. wenn dem Zustandekommen des Vertrages keine Besprechungen zwischen den Beteiligten oder
  ihren Beauftragten vorangegangen sind, 3. bei Verträgen, bei denen die beiderseitigen Leistungen sofort
  zu erbringen sind, wenn sie üblicherweise von Unternehmern außerhalb ihrer Geschäftsräume geschlossen
  werden und das vereinbarte Entgelt 25 Euro, oder wenn das Unternehmen nach seiner Natur nicht in
  ständigen Geschäftsräumen betrieben wird und das Entgelt 50 Euro nicht übersteigt, 4. bei Verträgen, die
  dem Fern- und Auswärtsgeschäfte-Gesetz oder dem Versicherungsvertragsgesetz unterliegen, oder 5. bei
  Vertragserklärungen, die der Verbraucher in körperlicher Abwesenheit des Unternehmers abgegeben hat, es
  sei denn, dass er dazu vom Unternehmer gedrängt worden ist.“
* **§ 3 Abs 4 KSchG:** „Die Erklärung des Rücktritts ist an keine bestimmte Form gebunden. Die
  Rücktrittsfrist ist gewahrt, wenn die Rücktrittserklärung innerhalb der Frist abgesendet wird.“
* **§ 3 Abs 5 KSchG:** „Der Verbraucher kann ferner von seinem Vertragsantrag oder vom Vertrag
  zurücktreten, wenn der Unternehmer gegen die gewerberechtlichen Regelungen über das Sammeln und die
  Entgegennahme von Bestellungen auf Dienstleistungen (§ 54 GewO 1994), über das Aufsuchen von
  Privatpersonen und Werbeveranstaltungen (§ 57 GewO 1994) oder über die Entgegennahme von Bestellungen
  auf Waren von Privatpersonen (§ 59 GewO 1994) verstoßen hat. Die Bestimmungen des Abs. 1, Abs. 3 Z 4 und
  5 und Abs. 4 sind auch auf dieses Rücktrittsrecht anzuwenden. Dieses steht dem Verbraucher auch in den
  Fällen des Abs. 3 Z 1 bis 3 zu.“
* **§ 3a Abs 1 KSchG:** „Der Verbraucher kann von seinem Vertragsantrag oder vom Vertrag weiters
  zurücktreten, wenn ohne seine Veranlassung für seine Einwilligung maßgebliche Umstände, die der
  Unternehmer im Zuge der Vertragsverhandlungen als wahrscheinlich dargestellt hat, nicht oder nur in
  erheblich geringerem Ausmaß eintreten.“
* **§ 3a Abs 2 KSchG:** „Maßgebliche Umstände im Sinn des Abs. 1 sind 1. die Erwartung der Mitwirkung oder
  Zustimmung eines Dritten, die erforderlich ist, damit die Leistung des Unternehmers erbracht oder vom
  Verbraucher verwendet werden kann, 2. die Aussicht auf steuerrechtliche Vorteile, 3. die Aussicht auf
  eine öffentliche Förderung und 4. die Aussicht auf einen Kredit.“
* **§ 3a Abs 3 KSchG:** „Der Rücktritt kann binnen einer Woche erklärt werden. Die Frist beginnt zu laufen,
  sobald für den Verbraucher erkennbar ist, daß die in Abs. 1 genannten Umstände nicht oder nur in
  erheblich geringerem Ausmaß eintreten und er eine schriftliche Belehrung über dieses Rücktrittsrecht
  erhalten hat. Das Rücktrittsrecht erlischt jedoch spätestens einen Monat nach der vollständigen Erfüllung
  des Vertrags durch beide Vertragspartner, bei Bankverträgen mit einer ein Jahr übersteigenden
  Vertragsdauer spätestens einen Monat nach dem Zustandekommen des Vertrags.“
* **§ 3a Abs 4 KSchG:** „Das Rücktrittsrecht steht dem Verbraucher nicht zu, wenn 1. er bereits bei den
  Vertragsverhandlungen wußte oder wissen mußte, daß die maßgeblichen Umstände nicht oder nur in
  erheblich geringerem Ausmaß eintreten werden, 2. der Ausschluß des Rücktrittsrechts im einzelnen
  ausgehandelt worden ist, 3. der Unternehmer sich zu einer angemessenen Anpassung des Vertrags bereit
  erklärt oder 4. der Vertrag dem Versicherungsvertragsgesetz unterliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KSchG §3" --gericht Justiz` (42 Treffer, 10 gesichtet, Rechtssätze mit
Text gelesen).
* **OGH RS0119797** (`ECLI:AT:OGH0002:2005:RS0119797`, zu § 3 Abs 3 Z 1): „Eine kongruente Anbahnung iSd
  § 3 Abs 3 Z 1 KSchG liegt nur dann vor, wenn der Verbraucher gegenüber dem späteren Vertragspartner zum
  Ausdruck bringt, in Verhandlungen zum Abschluss eines konkret bestimmten Rechtsgeschäfts treten zu
  wollen.“ Im Modell ist `verbraucherAnbahnung` deshalb nur dann `true`, wenn die Anbahnung auf das
  konkrete Geschäft ging; die Frage bleibt Parameter.
* **OGH RS0079254** (`ECLI:AT:OGH0002:1982:RS0079254`, zu § 3 Abs 3): Eine Anbahnung durch den Verbraucher
  liegt vor, wenn er die Antwortkarte einer Postwurfsendung übermittelt, um die Vorführung des
  annoncierten Gerätes zu erreichen. Das ist ein Beispiel für den Parameter `verbraucherAnbahnung`.

## Befunde

* **Die Fristen des § 3 sind nie länger als zwölf Monate und 14 Tage (`fristende_hoechstens_379`):** Mit
  oder ohne Urkunde, mit oder ohne Nachholung endet die Rücktrittsfrist spätestens 365 + 14 Tage nach
  Vertragsabschluss beziehungsweise Warenlieferung, und nie vor Ablauf von 14 Tagen
  (`fristende_mindestens_14`). Kalendermonate sind dabei vereinfacht als 365 Tage gerechnet. Im Kalender
  (Monatsende nach der Regel des § 32 Abs 2 AVG, `AVG.Fristen.plusMonate`) ist die Frist bei einem
  dazwischenliegenden 29. Februar einen Tag länger: 380 statt 379 Tage (`fristendeAbDatum`,
  `schaltjahr_380_tage`). Die Zahl 379 gilt also nur im Tagesmodell.
* **Lesart: zuerst die Monate oder zuerst die Tage? (`LesartReihenfolge`, `reihenfolge_weicht_ab`, `keine_lesart_immer_laenger`):**
  „zwölf Monaten und 14 Tagen“ sagt nicht, in welcher Reihenfolge gezählt wird. Das Modell rechnete bis 10. 12. 2026 still zuerst
  die Monate (`fristendeAbDatum_monateZuerst`); das ist eine Lesart. Die beiden Reihenfolgen weichen nur bei einem Fristbeginn
  vom 15. bis 28. Februar ab, wenn genau eines der beiden Februare 29 Tage hat, und dann um einen Tag; der Beginn am 29. Februar
  ergibt beide Male dasselbe Ende (`reihenfolge_grenzen`, `reihenfolge_grenzen_schaltjahr`, `reihenfolge_maerz_gleich`). Bewiesen
  ist das nur an diesen Beispielen; die allgemeine Aussage ist für jeden Fristbeginn von 2000 bis 2399 nachgerechnet (`#eval` im
  Review vom 10. 12. 2026, 2 716 abweichende Tage, alle um genau einen Tag), nicht bewiesen. Keine Lesart ergibt immer das spätere
  Ende: Von 2023 nach 2024 endet die Frist mit den Tagen zuerst einen Tag später, von 2028 nach 2029 einen Tag früher. Das
  Monatsende bestimmt für diese privatrechtliche Frist § 902 Abs 2 ABGB (`NOR12018626`: „auf den letzten Tag dieses Monats“); er rechnet wie
  § 32 Abs 2 AVG, deshalb genügt `AVG.Fristen.plusMonate`. Eine Entscheidung zur Reihenfolge fand sich im RIS nicht (Issue #400).
  Offenes Recht hat dieselbe Frage unabhängig gemeldet (https://offenesrecht.at/#/code/befund/1).
* **Ohne Urkunde läuft die lange Frist (`ohne_urkunde_379_tage`)**; wird die Urkunde mit der Belehrung am
  Anfang übergeben, sind es 14 Tage (`urkunde_am_anker_14_tage`); wird sie innerhalb der zwölf Monate
  nachgeholt, endet die Frist 14 Tage danach (`nachholung_14_tage_danach`). Eine spätere Urkunde bringt nie
  ein früheres Fristende (`spaetere_urkunde_nie_frueheres_ende`).
* **Geschäftsraum, Anbahnung und Bagatelle schließen § 3 Abs 1 und 2 aus
  (`geschaeftsraum_kein_ruecktritt_abs1`)**; ein Verstoß gegen die Gewerbeordnung (Abs 5) öffnet das
  Rücktrittsrecht trotz Anbahnung, Bagatelle oder fehlender Besprechung
  (`gewo_verstoss_hebt_anbahnung_auf`), nicht aber bei Verträgen, die dem FAGG oder dem VersVG unterliegen
  (`fagg_vertraege_nie_nach_kschg`), oder bei Abwesenheit des Unternehmers ohne Drängen.
* **Werbefahrt in die Geschäftsräume ist wie ein Haustürgeschäft zu behandeln
  (`werbefahrt_wie_ausserhalb`, § 3 Abs 2).**
* **§ 3a: Ohne schriftliche Belehrung läuft die Wochenfrist nicht, das Recht erlischt aber spätestens einen
  Monat nach beiderseits vollständiger Erfüllung (`ohne_belehrung_bis_erloeschen`,
  `nach_erloeschen_kein_ruecktritt`);** mit Belehrung nie später als eine Woche nach dem späteren von
  Erkennbarkeit und Belehrung (`nach_wochenfrist_kein_ruecktritt`). Ein Monat ist vereinfacht 30 Tage.
* **Kenntnis des Ausbleibens oder ausgehandelter Ausschluss nehmen das Recht aus § 3a**
  (`wissen_schliesst_3a_aus`).

## Nicht modelliert

* Die Auslegung des Abs 5 Satz 2 („die Bestimmungen des Abs. 1 … sind auch auf dieses Rücktrittsrecht
  anzuwenden“): Das Modell liest Abs 5 so, dass das Recht auch bei Abgabe der Vertragserklärung in den
  Geschäftsräumen entsteht (Lesart; ob der Verweis auch den Ort aus Abs 1 Satz 1 umfasst, ist nicht
  entschieden).
* Kalenderrechnung im Übrigen (Fristenhemmung, Ablauf an Sonn- und Feiertagen; Monate nur in
  `fristendeAbDatum`), der Inhalt der Urkunde im
  Einzelnen (Parameter: Urkunde ausgefolgt ja oder nein) und die Zuordnung „Besitz an der Ware“.
* Die Abgrenzung zum FAGG (§ 3 Abs 3 Z 4): ob ein Vertrag dem FAGG unterliegt, ist Parameter
  `unterFaggOderVersVG`; `FAGG/Verbraucherkauf.lean` regelt die Folgen dort.
* Rechtsfolgen des Rücktritts (Rückabwicklung, Entgelt für Benützung und Wertminderung, § 4 KSchG),
  Erlöschen bei vollständiger Erfüllung nach Abs 3, und die Gewerbeordnung selbst (§§ 54, 57, 59 GewO).
* Ob die Umstände nach § 3a „maßgeblich“ und „wahrscheinlich dargestellt“ waren, ob ein Ausbleiben
  „erheblich“ ist und ob die Veranlassung beim Verbraucher lag: Parameter.
* „Vertragsantrag“ und „Zustandekommen des Vertrags“: das Modell rechnet ab Vertragsabschluss.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KSchG.Ruecktritt

/-! ## Rücktritt bei Haustürgeschäften (§ 3 KSchG) -/

/-- Wo hat der Verbraucher seine Vertragserklärung abgegeben? (§ 3 Abs 1 und 2). -/
inductive Ort where
  /-- In den vom Unternehmer dauernd benützten Räumen oder an seinem Messe- oder Marktstand. -/
  | geschaeftsraeume
  /-- Anderswo: Haustür, Wohnung, Straße, Arbeitsplatz. -/
  | ausserhalb
  /-- In den Geschäftsräumen, aber nachdem ihn der Unternehmer oder ein Dritter im Rahmen einer
      Werbefahrt, Ausflugsfahrt oder ähnlichen Veranstaltung oder durch Ansprechen auf der Straße dorthin
      gebracht hat (Abs 2). -/
  | werbefahrt
  deriving DecidableEq, Repr

/-- Sachverhalt eines möglichen Haustürgeschäfts (§ 3 Abs 1, 2, 3 und 5). -/
structure Geschaeft where
  /-- Verbrauchergeschäft im Sinn des § 1 (aus `Geltungsbereich.verbrauchergeschaeft`). -/
  verbrauchergeschaeft : Bool
  ort : Ort
  /-- Abs 3 Z 1: Der Verbraucher hat die Verbindung selbst zwecks Schließung dieses Vertrags angebahnt
      (OGH RS0119797: auf ein konkret bestimmtes Rechtsgeschäft). -/
  verbraucherAnbahnung : Bool := false
  /-- Abs 3 Z 2: Dem Vertrag sind keine Besprechungen vorangegangen. -/
  keineBesprechungen : Bool := false
  /-- Abs 3 Z 3: Beide Leistungen sind sofort zu erbringen. -/
  sofortigeLeistungen : Bool := false
  /-- Abs 3 Z 3: Solche Verträge werden üblicherweise von Unternehmern außerhalb ihrer Geschäftsräume
      geschlossen. -/
  ueblichAusserhalb : Bool := false
  /-- Abs 3 Z 3: Das Unternehmen wird nach seiner Natur nicht in ständigen Geschäftsräumen betrieben. -/
  betriebOhneStaendigeRaeume : Bool := false
  /-- Das vereinbarte Entgelt in Cent. -/
  entgeltCent : Nat := 0
  /-- Abs 3 Z 4: Der Vertrag unterliegt dem Fern- und Auswärtsgeschäfte-Gesetz oder dem
      Versicherungsvertragsgesetz. -/
  unterFaggOderVersVG : Bool := false
  /-- Abs 3 Z 5: Die Erklärung wurde in körperlicher Abwesenheit des Unternehmers abgegeben. -/
  unternehmerAbwesend : Bool := false
  /-- Abs 3 Z 5: Der Verbraucher wurde dazu vom Unternehmer gedrängt. -/
  gedraengt : Bool := false
  /-- Abs 5: Der Unternehmer hat gegen §§ 54, 57 oder 59 GewO 1994 verstoßen. -/
  gewOVerstoss : Bool := false
  deriving DecidableEq, Repr

/-- § 3 Abs 3 Z 3: Bagatellgeschäft, 25 Euro (2500 Cent) bei üblicherweise außerhalb der
    Geschäftsräume geschlossenen Verträgen, 50 Euro (5000 Cent) bei Unternehmen ohne ständige
    Geschäftsräume; die Leistungen sind sofort zu erbringen. -/
def bagatelle (g : Geschaeft) : Bool :=
  g.sofortigeLeistungen &&
    ((g.ueblichAusserhalb && decide (g.entgeltCent ≤ 2500)) ||
     (g.betriebOhneStaendigeRaeume && decide (g.entgeltCent ≤ 5000)))

/-- § 3 Abs 3 Z 5: Erklärung in Abwesenheit des Unternehmers, außer der Verbraucher wurde gedrängt. -/
def abwesenheitOhneDraengen (g : Geschaeft) : Bool := g.unternehmerAbwesend && !g.gedraengt

/-- § 3 Abs 3: Eine der fünf Ausnahmen liegt vor. -/
def ausnahmeAbs3 (g : Geschaeft) : Bool :=
  g.verbraucherAnbahnung || g.keineBesprechungen || bagatelle g || g.unterFaggOderVersVG ||
    abwesenheitOhneDraengen g

/-- § 3 Abs 1, 2, 3 und 5: Hat der Verbraucher ein Rücktrittsrecht? Nach Abs 1 und 2 außerhalb der
    Geschäftsräume (oder nach Werbefahrt in sie) und ohne Ausnahme des Abs 3; nach Abs 5 bei einem
    Gewerbeordnungsverstoß auch in den Fällen von Abs 3 Z 1 bis 3, nicht aber bei Z 4 und 5. -/
def hatRuecktrittsrecht (g : Geschaeft) : Bool :=
  g.verbrauchergeschaeft &&
    ((decide (g.ort ≠ .geschaeftsraeume) && !ausnahmeAbs3 g) ||
     (g.gewOVerstoss && !g.unterFaggOderVersVG && !abwesenheitOhneDraengen g))

/-- Zeitliche Lage eines Rücktritts (§ 3 Abs 1), Tage als fortlaufende Zahlen. -/
structure Fristlage where
  /-- Tag des Vertragsabschlusses. -/
  vertragstag : Nat
  /-- Tag, an dem der Verbraucher den Besitz an der Ware erlangt (nur bei Kaufverträgen über Waren). -/
  lieferTag : Option Nat := none
  /-- Tag, an dem der Verbraucher die Urkunde mit Belehrung erhält (`none`: nicht ausgefolgt). -/
  urkundeTag : Option Nat := none
  deriving DecidableEq, Repr

/-- Anker der Frist: Vertragsabschluss, bei Waren der spätere Tag der Besitzerlangung (§ 3 Abs 1 Satz 3
    und 4: „frühestens jedoch mit dem Zustandekommen des Vertrags“). -/
def anker (f : Fristlage) : Nat :=
  match f.lieferTag with
  | none => f.vertragstag
  | some l => max f.vertragstag l

/-- Ein Jahr in Tagen: Vereinfachung für „zwölf Monate“. -/
def jahrTage : Nat := 365

/-- Letzter Tag, an dem die Rücktrittserklärung abgesendet werden kann (§ 3 Abs 1 Satz 3 und 4, Abs 4).
    Ohne Urkunde: zwölf Monate und 14 Tage ab Anker. Mit Urkunde spätestens zwölf Monate nach dem
    Fristbeginn: 14 Tage ab Urkunde (beziehungsweise Anker); später übergeben: die lange Frist. -/
def fristendeAb (a : Nat) (urkunde : Option Nat) : Nat :=
  match urkunde with
  | none => a + jahrTage + 14
  | some u => if u ≤ a + jahrTage then max u a + 14 else a + jahrTage + 14

/-- Kalendergenaue Fassung von `fristendeAb` (Tageszahlen ab 1. 1. 2000 nach `AVG.Fristen`): zwölf Monate
    enden am gleichen Kalendertag des letzten Monats (`plusMonate`, fehlender Tag: Monatsletzter), dazu 14
    Tage. Das Datum der Urkunde zählt nur, wenn sie innerhalb der zwölf Monate ausgefolgt wird. -/
def fristendeAbDatum (a : AVG.Fristen.Datum) (urkunde : Option AVG.Fristen.Datum) : Nat :=
  let langEnde := (AVG.Fristen.plusMonate a 12).toTag
  match urkunde with
  | none => langEnde + 14
  | some u => if u.toTag ≤ langEnde then max u.toTag a.toTag + 14 else langEnde + 14

/-- § 3 Abs 1 Satz 4 KSchG: „eine Frist von zwölf Monaten und 14 Tagen“. Der Wortlaut sagt nicht, in welcher Reihenfolge
    die beiden Teile im Kalender gezählt werden. `monateZuerst`: erst zwölf Monate, dann 14 Tage (so rechnet
    `fristendeAbDatum`; im Tagesmodell `fristendeAb` mit 365 Tagen spielt die Reihenfolge keine Rolle); `tageZuerst`: erst 14
    Tage, dann zwölf Monate. Eine Entscheidung dazu fand sich
    im RIS nicht (`ris.py judikatur --suchworte "zwölf Monaten und 14 Tagen" --gericht Justiz`, 10. 12. 2026: kein Treffer
    zum KSchG). Die Frage hat die Plattform Offenes Recht unabhängig als Mehrdeutigkeit gemeldet (Befund 1, 10. 12. 2026). -/
inductive LesartReihenfolge where
  /-- Erst zwölf Monate, dann 14 Tage. -/
  | monateZuerst
  /-- Erst 14 Tage, dann zwölf Monate. -/
  | tageZuerst
  deriving DecidableEq, Repr

/-- Ende der langen Frist ohne Urkunde (§ 3 Abs 1 Satz 4) ab dem Fristbeginn `a`, je nach Lesart der Reihenfolge; Monate nach
    `AVG.Fristen.plusMonate` (gleicher Kalendertag, fehlender Tag: Monatsletzter). -/
def langesEnde (l : LesartReihenfolge) (a : AVG.Fristen.Datum) : Nat :=
  match l with
  | .monateZuerst => (AVG.Fristen.plusMonate a 12).toTag + 14
  | .tageZuerst => (AVG.Fristen.plusMonate (AVG.Fristen.Datum.ofTag (a.toTag + 14)) 12).toTag

/-- *Ausgewiesen:* `fristendeAbDatum` ohne Urkunde rechnet nach der Lesart `monateZuerst` (Entfaltung der Definitionen). -/
theorem fristendeAbDatum_monateZuerst (a : AVG.Fristen.Datum) :
    fristendeAbDatum a none = langesEnde .monateZuerst a := rfl

/-- **Befund (Lesarten weichen ab):** Fristbeginn 17. Februar 2023: erst die Monate ergibt den 2. März 2024, erst die Tage den
    3. März 2024. -/
theorem reihenfolge_weicht_ab :
    langesEnde .monateZuerst ⟨2023, 2, 17⟩ = AVG.Fristen.tagNr 2024 3 2 ∧
    langesEnde .tageZuerst ⟨2023, 2, 17⟩ = AVG.Fristen.tagNr 2024 3 3 := by decide

/-- **Befund (keine Lesart ist immer die längere):** Keine der beiden Lesarten ergibt für jeden Fristbeginn das spätere oder
    gleiche Ende. Liegt nach einem Fristbeginn vom 15. bis 28. Februar das Schaltjahr im zweiten Jahr (2023 → 2024), endet die
    Frist nach `tageZuerst` einen Tag später; liegt es im ersten (2028 → 2029), einen Tag früher. -/
theorem keine_lesart_immer_laenger :
    (List.range 14).all (fun i => langesEnde .tageZuerst ⟨2023, 2, 15 + i⟩ = langesEnde .monateZuerst ⟨2023, 2, 15 + i⟩ + 1) = true ∧
    (List.range 14).all (fun i => langesEnde .tageZuerst ⟨2028, 2, 15 + i⟩ + 1 = langesEnde .monateZuerst ⟨2028, 2, 15 + i⟩) = true := by
  decide

/-- **Grenzen beidseitig:** Beginn am 14. Februar 2023: beide Lesarten gleich; am 15. Februar: verschieden. Beginn am 28. Februar
    2023: verschieden; am 1. März 2023: gleich. -/
theorem reihenfolge_grenzen :
    langesEnde .tageZuerst ⟨2023, 2, 14⟩ = langesEnde .monateZuerst ⟨2023, 2, 14⟩ ∧
    langesEnde .tageZuerst ⟨2023, 2, 15⟩ ≠ langesEnde .monateZuerst ⟨2023, 2, 15⟩ ∧
    langesEnde .tageZuerst ⟨2023, 2, 28⟩ ≠ langesEnde .monateZuerst ⟨2023, 2, 28⟩ ∧
    langesEnde .tageZuerst ⟨2023, 3, 1⟩ = langesEnde .monateZuerst ⟨2023, 3, 1⟩ := by decide

/-- **Grenzen beidseitig im Schaltjahr:** Beginn am 14. Februar 2028: beide Lesarten gleich; am 15. Februar: verschieden. Beginn am
    28. Februar 2028: verschieden; am 29. Februar 2028: gleich (zwölf Monate ab dem 29. Februar enden am 28. Februar 2029, 14 Tage
    ab dem 29. Februar am 14. März 2028, zwölf Monate danach am 14. März 2029; beide Male der 14. März 2029). -/
theorem reihenfolge_grenzen_schaltjahr :
    langesEnde .tageZuerst ⟨2028, 2, 14⟩ = langesEnde .monateZuerst ⟨2028, 2, 14⟩ ∧
    langesEnde .tageZuerst ⟨2028, 2, 15⟩ ≠ langesEnde .monateZuerst ⟨2028, 2, 15⟩ ∧
    langesEnde .tageZuerst ⟨2028, 2, 28⟩ ≠ langesEnde .monateZuerst ⟨2028, 2, 28⟩ ∧
    langesEnde .tageZuerst ⟨2028, 2, 29⟩ = langesEnde .monateZuerst ⟨2028, 2, 29⟩ ∧
    langesEnde .monateZuerst ⟨2028, 2, 29⟩ = AVG.Fristen.tagNr 2029 3 14 := by decide

/-- **Befund (meist gleich):** Ohne Februar im Zeitraum stimmen beide Lesarten überein, etwa für jeden Fristbeginn im März 2026. -/
theorem reihenfolge_maerz_gleich :
    (List.range 31).all (fun i => langesEnde .tageZuerst ⟨2026, 3, 1 + i⟩ = langesEnde .monateZuerst ⟨2026, 3, 1 + i⟩) = true := by
  decide

/-- Fristende einer Fristlage (siehe `fristendeAb`). -/
def fristende (f : Fristlage) : Nat := fristendeAb (anker f) f.urkundeTag

/-- § 3 Abs 4: Die Frist ist gewahrt, wenn die Erklärung bis zum Fristende abgesendet wird. -/
def rechtzeitig (f : Fristlage) (absendetag : Nat) : Bool := decide (absendetag ≤ fristende f)

/-! ## Rücktritt bei Nichteintritt von Umständen (§ 3a KSchG) -/

/-- Die maßgeblichen Umstände des § 3a Abs 2. -/
inductive Umstand where
  /-- Z 1: Mitwirkung oder Zustimmung eines Dritten. -/
  | dritter
  /-- Z 2: steuerrechtliche Vorteile. -/
  | steuer
  /-- Z 3: öffentliche Förderung. -/
  | foerderung
  /-- Z 4: Kredit. -/
  | kredit
  /-- Jeder andere Umstand: nicht maßgeblich im Sinn des Abs 2. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist der Umstand einer der vier des § 3a Abs 2? -/
def massgeblich : Umstand → Bool
  | .sonstiger => false
  | _ => true

/-- Sachverhalt für § 3a Abs 1 und 4. -/
structure Lage3a where
  verbrauchergeschaeft : Bool
  umstand : Umstand
  /-- Der Unternehmer hat den Umstand im Zuge der Vertragsverhandlungen als wahrscheinlich dargestellt. -/
  alsWahrscheinlichDargestellt : Bool := false
  /-- Der Umstand ist nicht oder nur in erheblich geringerem Ausmaß eingetreten. -/
  ausgeblieben : Bool := false
  /-- Das Ausbleiben geht nicht auf eine Veranlassung des Verbrauchers zurück. -/
  ohneVeranlassung : Bool := true
  /-- Abs 4 Z 1: Er wusste oder musste bei den Verhandlungen wissen, dass der Umstand ausbleibt. -/
  kannteOderMusste : Bool := false
  /-- Abs 4 Z 2: Der Ausschluss des Rücktrittsrechts wurde im Einzelnen ausgehandelt. -/
  ausgehandelt : Bool := false
  /-- Abs 4 Z 3: Der Unternehmer erklärt sich zu einer angemessenen Anpassung des Vertrags bereit. -/
  anpassungAngeboten : Bool := false
  /-- Abs 4 Z 4: Der Vertrag unterliegt dem Versicherungsvertragsgesetz. -/
  versVG : Bool := false
  deriving DecidableEq, Repr

/-- § 3a Abs 1, 2 und 4: Besteht das Rücktrittsrecht dem Grunde nach? -/
def hatRecht3a (l : Lage3a) : Bool :=
  l.verbrauchergeschaeft && massgeblich l.umstand && l.alsWahrscheinlichDargestellt && l.ausgeblieben &&
    l.ohneVeranlassung && !(l.kannteOderMusste || l.ausgehandelt || l.anpassungAngeboten || l.versVG)

/-- Ein Monat in Tagen: Vereinfachung für „einen Monat“ (§ 3a Abs 3). -/
def monatTage : Nat := 30

/-- Zeitliche Lage des Rücktritts nach § 3a Abs 3. -/
structure Frist3a where
  vertragstag : Nat
  /-- Tag, an dem für den Verbraucher erkennbar ist, dass der Umstand ausbleibt. -/
  erkennbarTag : Nat
  /-- Tag, an dem er die schriftliche Belehrung erhält (`none`: noch nicht). -/
  belehrungTag : Option Nat := none
  /-- Tag der vollständigen Erfüllung des Vertrags durch beide (`none`: noch nicht erfüllt). -/
  erfuellungTag : Option Nat := none
  /-- Bankvertrag mit einer ein Jahr übersteigenden Vertragsdauer. -/
  bankvertragUeberEinJahr : Bool := false
  deriving DecidableEq, Repr

/-- Letzter Tag der Wochenfrist: sie beginnt, sobald der Ausfall erkennbar ist und die schriftliche
    Belehrung erhalten wurde; ohne Belehrung läuft sie nicht (`none`). -/
def wochenfristEnde (f : Frist3a) : Option Nat :=
  f.belehrungTag.map fun b => max f.erkennbarTag b + 7

/-- Letzter Tag, an dem das Rücktrittsrecht noch besteht: einen Monat nach vollständiger Erfüllung, bei
    Bankverträgen über ein Jahr einen Monat nach Zustandekommen (`none`: noch nicht erloschen). -/
def erloeschenTag (f : Frist3a) : Option Nat :=
  if f.bankvertragUeberEinJahr then some (f.vertragstag + monatTage)
  else f.erfuellungTag.map (· + monatTage)

/-- Kann der Rücktritt am `tag` noch erklärt werden? -/
def kannErklaeren (f : Frist3a) (tag : Nat) : Bool :=
  (match wochenfristEnde f with
    | none => true
    | some e => decide (tag ≤ e)) &&
  (match erloeschenTag f with
    | none => true
    | some e => decide (tag ≤ e))

/-! ## Sätze zu § 3 -/

/-- Fristende nie später als zwölf Monate und 14 Tage ab Anker. -/
theorem fristende_hoechstens_379 (f : Fristlage) : fristende f ≤ anker f + 379 := by
  unfold fristende
  generalize anker f = a
  unfold fristendeAb jahrTage
  split <;> (try split) <;> omega

/-- Fristende nie vor Ablauf von 14 Tagen ab Anker. -/
theorem fristende_mindestens_14 (f : Fristlage) : anker f + 14 ≤ fristende f := by
  unfold fristende
  generalize anker f = a
  unfold fristendeAb jahrTage
  split <;> (try split) <;> omega

/-- Ohne Urkunde läuft die lange Frist von zwölf Monaten und 14 Tagen (hier 379 Tage). -/
theorem ohne_urkunde_379_tage (f : Fristlage) (h : f.urkundeTag = none) :
    fristende f = anker f + 379 := by
  simp [fristende, fristendeAb, h, jahrTage]

/-- Wird die Urkunde am Anker ausgefolgt, bleiben 14 Tage. -/
theorem urkunde_am_anker_14_tage (f : Fristlage) (h : f.urkundeTag = some (anker f)) :
    fristende f = anker f + 14 := by
  simp [fristende, fristendeAb, h, jahrTage]

/-- Wird die Urkunde nach dem Anker, aber innerhalb von zwölf Monaten nachgeholt, endet die Frist 14
    Tage nach dem Erhalt. -/
theorem nachholung_14_tage_danach (f : Fristlage) (u : Nat) (h : f.urkundeTag = some u)
    (h1 : anker f ≤ u) (h2 : u ≤ anker f + jahrTage) : fristende f = u + 14 := by
  simp [fristende, fristendeAb, h, h2]
  omega

/-- Eine spätere Urkunde bringt nie ein früheres Fristende. -/
theorem spaetere_urkunde_nie_frueheres_ende (f : Fristlage) (u v : Nat) (huv : u ≤ v) :
    fristende { f with urkundeTag := some u } ≤ fristende { f with urkundeTag := some v } := by
  show fristendeAb (anker f) (some u) ≤ fristendeAb (anker f) (some v)
  generalize anker f = a
  simp only [fristendeAb, jahrTage]
  by_cases h1 : u ≤ a + 365 <;> by_cases h2 : v ≤ a + 365 <;> simp only [h1, h2, ite_true, ite_false] <;> omega

/-- Wer die Erklärung bis zum Fristende absendet, ist rechtzeitig, wer danach absendet, nicht. -/
theorem rechtzeitig_gdw (f : Fristlage) (t : Nat) :
    rechtzeitig f t = true ↔ t ≤ fristende f := by
  simp [rechtzeitig]

/-- Im Kalender ist die lange Frist ohne Urkunde bei Vertrag am 1. 3. 2027 (Schaltjahr 2028 dazwischen)
    380 Tage, bei Vertrag am 1. 3. 2026 nur 379 Tage: das Tagesmodell (`fristendeAb`: 379) ist die
    untere der beiden Zahlen. -/
theorem schaltjahr_380_tage :
    AVG.Fristen.tagNr 2027 3 1 + 380 = fristendeAbDatum ⟨2027, 3, 1⟩ none ∧
    AVG.Fristen.tagNr 2026 3 1 + 379 = fristendeAbDatum ⟨2026, 3, 1⟩ none := by
  decide

/-- Im Geschäftsraum (ohne Gewerbeordnungsverstoß) besteht nach Abs 1 und 2 kein Rücktrittsrecht. -/
theorem geschaeftsraum_kein_ruecktritt_abs1 (g : Geschaeft) (h : g.ort = .geschaeftsraeume)
    (hg : g.gewOVerstoss = false) : hatRuecktrittsrecht g = false := by
  simp [hatRuecktrittsrecht, h, hg]

/-- Verträge, die dem FAGG oder dem VersVG unterliegen, geben nie ein Rücktrittsrecht nach § 3 (auch nicht
    nach Abs 5). -/
theorem fagg_vertraege_nie_nach_kschg (g : Geschaeft) (h : g.unterFaggOderVersVG = true) :
    hatRuecktrittsrecht g = false := by
  simp [hatRuecktrittsrecht, ausnahmeAbs3, h]

/-- Abs 5: Ein Gewerbeordnungsverstoß gibt das Rücktrittsrecht auch dann, wenn der Verbraucher das
    Geschäft selbst angebahnt hat, keine Besprechungen stattfanden oder es ein Bagatellgeschäft war, solange
    der Vertrag nicht unter das FAGG oder das VersVG fällt und der Unternehmer nicht abwesend war, ohne zu
    drängen. -/
theorem gewo_verstoss_hebt_anbahnung_auf (g : Geschaeft) (hv : g.verbrauchergeschaeft = true)
    (hg : g.gewOVerstoss = true) (hf : g.unterFaggOderVersVG = false)
    (ha : abwesenheitOhneDraengen g = false) : hatRuecktrittsrecht g = true := by
  simp [hatRuecktrittsrecht, hv, hg, hf, ha]

/-- Abs 2: Die Werbefahrt in die Geschäftsräume wird behandelt wie die Abgabe außerhalb. -/
theorem werbefahrt_wie_ausserhalb (g : Geschaeft) (h : g.ort = .werbefahrt) :
    hatRuecktrittsrecht g = hatRuecktrittsrecht { g with ort := .ausserhalb } := by
  simp [hatRuecktrittsrecht, ausnahmeAbs3, abwesenheitOhneDraengen, bagatelle, h]

/-! ## Sätze zu § 3a -/

/-- Wer bei den Verhandlungen wusste oder wissen musste, dass der Umstand ausbleibt, oder den Ausschluss
    im Einzelnen ausgehandelt hat, hat kein Rücktrittsrecht nach § 3a. -/
theorem wissen_schliesst_3a_aus (l : Lage3a) (h : l.kannteOderMusste = true ∨ l.ausgehandelt = true) :
    hatRecht3a l = false := by
  rcases h with h | h <;> simp [hatRecht3a, h]

/-- Ohne schriftliche Belehrung und ohne beiderseitige Erfüllung (bei Nicht-Bankverträgen) kann der
    Rücktritt jederzeit erklärt werden: die Wochenfrist läuft nicht. -/
theorem ohne_belehrung_bis_erloeschen (f : Frist3a) (h : f.belehrungTag = none)
    (he : f.erfuellungTag = none) (hb : f.bankvertragUeberEinJahr = false) (t : Nat) :
    kannErklaeren f t = true := by
  simp [kannErklaeren, wochenfristEnde, erloeschenTag, h, he, hb]

/-- Einen Monat nach vollständiger Erfüllung (Bankvertrag über ein Jahr: nach Zustandekommen) erlischt das
    Recht: danach kann der Rücktritt nie mehr wirksam erklärt werden. -/
theorem nach_erloeschen_kein_ruecktritt (f : Frist3a) (e : Nat) (he : erloeschenTag f = some e)
    (t : Nat) (ht : e < t) : kannErklaeren f t = false := by
  simp [kannErklaeren, he]
  intro _; omega

/-- Mit Belehrung kann der Rücktritt nach der Wochenfrist nie mehr erklärt werden. -/
theorem nach_wochenfrist_kein_ruecktritt (f : Frist3a) (b : Nat) (hb : f.belehrungTag = some b)
    (t : Nat) (ht : max f.erkennbarTag b + 7 < t) : kannErklaeren f t = false := by
  simp [kannErklaeren, wochenfristEnde, hb]
  omega

/-! ## Nicht-Leerheit: Beispiele -/

/-- Ein Vertreter am Küchentisch: Haustürgeschäft über 800 Euro. -/
def haustuer : Geschaeft := { verbrauchergeschaeft := true, ort := .ausserhalb, entgeltCent := 80000 }

example : hatRuecktrittsrecht haustuer = true := by decide
example : hatRuecktrittsrecht { haustuer with ort := .geschaeftsraeume } = false := by decide
example : hatRuecktrittsrecht { haustuer with ort := .werbefahrt } = true := by decide
example : hatRuecktrittsrecht { haustuer with verbrauchergeschaeft := false } = false := by decide
example : hatRuecktrittsrecht { haustuer with verbraucherAnbahnung := true } = false := by decide
example : hatRuecktrittsrecht { haustuer with keineBesprechungen := true } = false := by decide
example : hatRuecktrittsrecht { haustuer with unterFaggOderVersVG := true } = false := by decide
/-- Bagatelle: Haustürkauf um 20 Euro mit sofortiger Leistung, üblicherweise außerhalb geschlossen. -/
example : hatRuecktrittsrecht { haustuer with sofortigeLeistungen := true, ueblichAusserhalb := true, entgeltCent := 2000 } = false := by decide
/-- Über der Grenze von 25 Euro ist es keine Bagatelle mehr. -/
example : hatRuecktrittsrecht { haustuer with sofortigeLeistungen := true, ueblichAusserhalb := true, entgeltCent := 2600 } = true := by decide
/-- Abwesenheit des Unternehmers: nein, wenn nicht gedrängt; ja, wenn gedrängt. -/
example : hatRuecktrittsrecht { haustuer with unternehmerAbwesend := true } = false := by decide
example : hatRuecktrittsrecht { haustuer with unternehmerAbwesend := true, gedraengt := true } = true := by
  decide
/-- Abs 5: Gewerbeordnungsverstoß öffnet das Recht trotz Anbahnung. -/
example : hatRuecktrittsrecht { haustuer with verbraucherAnbahnung := true, gewOVerstoss := true } = true := by
  decide
example : hatRuecktrittsrecht { haustuer with verbraucherAnbahnung := true, gewOVerstoss := true, unterFaggOderVersVG := true } = false := by decide

/-- Ohne Urkunde: Vertrag an Tag 100, Frist bis Tag 100 + 379. -/
example : fristende { vertragstag := 100 } = 479 := by decide
/-- Urkunde am Vertragstag: 14 Tage. -/
example : fristende { vertragstag := 100, urkundeTag := some 100 } = 114 := by decide
/-- Ware am Tag 110 geliefert, Urkunde am Vertragstag: Frist ab Lieferung. -/
example : fristende { vertragstag := 100, lieferTag := some 110, urkundeTag := some 100 } = 124 := by decide
/-- Urkunde am Tag 200 nachgeholt: Fristende Tag 214. -/
example : fristende { vertragstag := 100, urkundeTag := some 200 } = 214 := by decide
/-- Urkunde erst nach zwölf Monaten (Tag 500): die lange Frist bleibt. -/
example : fristende { vertragstag := 100, urkundeTag := some 500 } = 479 := by decide
example : rechtzeitig { vertragstag := 100, urkundeTag := some 100 } 114 = true := by decide
example : rechtzeitig { vertragstag := 100, urkundeTag := some 100 } 115 = false := by decide

/-- Die Küche wurde mit Aussicht auf einen Kredit verkauft; der Kredit ist ausgeblieben. -/
def kreditAusgeblieben : Lage3a :=
  { verbrauchergeschaeft := true, umstand := .kredit, alsWahrscheinlichDargestellt := true,
    ausgeblieben := true }

example : hatRecht3a kreditAusgeblieben = true := by decide
example : hatRecht3a { kreditAusgeblieben with umstand := .sonstiger } = false := by decide
example : hatRecht3a { kreditAusgeblieben with kannteOderMusste := true } = false := by decide
example : hatRecht3a { kreditAusgeblieben with anpassungAngeboten := true } = false := by decide
example : hatRecht3a { kreditAusgeblieben with ausgeblieben := false } = false := by decide
example : hatRecht3a { kreditAusgeblieben with versVG := true } = false := by decide

/-- Erkennbar am Tag 10, Belehrung am Tag 12: Woche bis Tag 19. -/
example : kannErklaeren { vertragstag := 0, erkennbarTag := 10, belehrungTag := some 12 } 19 = true := by decide
example : kannErklaeren { vertragstag := 0, erkennbarTag := 10, belehrungTag := some 12 } 20 = false := by decide
/-- Ohne Belehrung, vollständig erfüllt am Tag 60: bis Tag 90. -/
example : kannErklaeren { vertragstag := 0, erkennbarTag := 10, erfuellungTag := some 60 } 90 = true := by decide
example : kannErklaeren { vertragstag := 0, erkennbarTag := 10, erfuellungTag := some 60 } 91 = false := by decide
/-- Bankvertrag über ein Jahr: nach einem Monat erloschen. -/
example : kannErklaeren { vertragstag := 0, erkennbarTag := 10, bankvertragUeberEinJahr := true } 31 = false := by
  decide

end AustrianLawLean.KSchG.Ruecktritt
