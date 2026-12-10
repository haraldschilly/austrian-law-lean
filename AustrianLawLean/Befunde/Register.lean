import AustrianLawLean.Grundlagen.Befund
import AustrianLawLean.Grundlagen.Stufenbau
import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.KSchG.Ruecktritt
import AustrianLawLean.ZustG.Zustellung
import AustrianLawLean.ZustG.Uebersendung
import AustrianLawLean.EPG.Begruendung
import AustrianLawLean.WerbeAbgG.Abgabe
import AustrianLawLean.WTBG.Disziplinar
import AustrianLawLean.PStG.Anzeige
import AustrianLawLean.BezugeG.Ruhebezug

/-!
# Register der Befunde: bestehende Befunde der Bibliothek als Aussagen einer Befundart

Dieses Modul ist wie die Dateien unter `Fragen/` eine Anwendung: Es importiert Module, ändert keines und definiert keine Rechtsregel. Zu jedem Eintrag steht ein Satz in der Form der
jeweiligen Art aus `Grundlagen.Befund`, **bewiesen aus den Sätzen des Moduls, das den Befund trägt** (nicht neu gerechnet, wo das Modul schon einen Satz hat), und ein `Befund.Eintrag`
(Art, Titel, Normen mit Dokumentnummer, Modul, Name des belegenden Satzes, Meldung von Offenes Recht). Die Liste `register` hat elf Einträge. Dass ein Eintrag „formal belegt“ ist, heißt wörtlich:
`belegte` enthält ihn zusammen mit dem Beweis seiner Aussage (`Grundlagen.Befund.BelegterEintrag`, `register_belegt`).

Dieses Modul zitiert keine Norm im Wortlaut; die Wortlaute stehen in den Köpfen der genannten Module (jeweils mit Dokumentnummer, hier in den Einträgen). Rechtsprechung: siehe dort.

## Was der Satz je Eintrag leistet und was nicht

Ein Satz, der nur einen vorhandenen Modulsatz umformt, ist im Docstring als *ausgewiesen* gekennzeichnet: Der Befund steckt im zitierten Modulsatz, der Satz hier ordnet ihn einer Art zu. Ein Befund über das Modell ist
kein Fehler des Gesetzes; wo ein Satz nur unter Annahmen des Moduls gilt (ein Werktagsbegriff, ein Kalender, eine Lesart der Übergangsregel), steht das beim Satz.

| Art | Titel (kurz) | Satz hier | gestützt auf | Offenes Recht |
|---|---|---|---|---|
| Mehrdeutigkeit | Vignette: „ab dem 1. Dezember 2026 berechtigen“ | `befund_vignette` | `BStMG.Vignette.lesarten_weichen_ab_gdw` | nein |
| Mehrdeutigkeit | KSchG § 3 Abs 1: „zwölf Monaten und 14 Tagen“ | `befund_kschg3` | `KSchG.Ruecktritt.reihenfolge_weicht_ab` | Befund 1 |
| Mehrdeutigkeit | ZustG § 26 Abs 2: Werktag mit oder ohne Samstag | `befund_zustg26` | `ZustG.Zustellung.zustellungOhneNachweis` | Befund 2 |
| Mehrdeutigkeit | ZustG § 10 Abs 1: Zustellfiktion bei Sonntag, Samstag, Feiertag | `befund_zustg10` | `ZustG.Uebersendung.ohne_avg33_gdw` | Befund 3 |
| Mehrdeutigkeit | PStG § 28: „folgender Werktag“ der Todesanzeige | `befund_pstg28` | `PStG.Anzeige.todesanzeige_freitag` | nein |
| Mehrdeutigkeit | BezG § 26: Untergrenze vor oder nach der Kürzung | `befund_bezg_lesart` | `BezugeG.Ruhebezug.lesarten_gehen_auseinander` | nein |
| Widerspruch (zwischen Kollisionsregeln, je für sich angewandt) | Kollisionsregeln (lex posterior, lex specialis, lex superior) | `befund_kollisionsregeln` | `Grundlagen.Stufenbau.regelkonflikt_posterior_specialis` | nein |
| Toter Verweis (teilweise) | EPG § 19 Abs 2 Z 4 verweist auf § 5 Abs 1 Z 3 | `befund_epg_verweis` | `EPG.Begruendung.fassung_nach_begruendung` | nein |
| Schwellenfehler | WerbeAbgG: Freigrenze 10 000 Euro, Sprung bei der Abgabe | `befund_werbeabgabe` | `WerbeAbgG.Abgabe.sprung_an_der_grenze` | nein |
| Lücke | WTBG § 127 Abs 3: genau 25 000 Euro | `befund_wtbg_luecke` | `WTBG.Disziplinar.ersatz_luecke_25000` | nein |
| Leerlauf | BezG § 26 Abs 3 Z 2: Untergrenze 48 %, ohne Kürzung nie wirksam | `befund_bezg_untergrenze` | `BezugeG.Ruhebezug.untergrenze_ohne_wirkung` | nein |

„Offenes Recht: Befund 1 bis 3“ sind die drei Befunde, die die Plattform am ersten Tag (10. 12. 2026) unabhängig gemeldet hat (https://offenesrecht.at/#/code/befund/1, `…/2`, `…/3`); alle drei sind Mehrdeutigkeiten der
Kalenderrechnung: eine zu einer Frist (§ 3 KSchG), zwei zum Zeitpunkt einer Zustellung (§ 26 Abs 2 und § 10 Abs 1 ZustG; Offenes Recht schreibt zu Befund 3 selbst: „eine Zustellfiktion, keine Frist“).
Die Zuordnung ist nachgesehen (öffentliche API, `finding?id=1` bis `3`, 10. 12. 2026). Bei Befund 3 nimmt Offenes Recht als zweite Lesart § 903 ABGB, nicht § 33 AVG; im Ergebnis ist das hier die Lesart `sonntagFeiertag`
(siehe `ZustG.Uebersendung`), deshalb belegt `befund_zustg10` beide Abweichungen.
Unser Befund zu § 26 ZustG steht seit 5. 12. 2026 im Modul (Issue 5), der zu § 3 KSchG seit 10. 12. 2026, der zu § 10 ZustG ist neu (`ZustG.Uebersendung`).

## Befunde

* **Sechs von elf Einträgen sind Mehrdeutigkeiten** (`register_arten`): fünf betreffen Fristen, Stichtage und Werktage, eine die Reihenfolge zweier Rechenschritte (BezG). Bei Offenes Recht betreffen alle drei bisherigen Mehrdeutigkeiten
  die Kalenderrechnung (eine Frist, zwei Zustellzeitpunkte).
* **Die Sätze der Register stützen sich auf Sätze der Module** (`register_belegt`): Es gibt keinen Eintrag ohne Beweis, weil `BelegterEintrag` den Beweis als Feld trägt.
* **Drei Einträge hat Offenes Recht unabhängig gemeldet** (`register_offenes_recht`).
* **Zu Redundanz und Zirkelverweis gibt es keinen Eintrag:** Im Lesestand fand sich kein Modulsatz in dieser Form (`VoBG.Eintragung.laender_alternative_ueberfluessig` ist eine Redundanz nur unter Annahmen über die Zahlen, kein Satz
  über das geltende Recht). Das heißt nicht, dass es keinen Befund dieser Art gibt.

## Nicht modelliert

* Die Prosa-Befunde der Dateiköpfe und von `site/befunde.md` sind nicht vollständig erfasst; das Register nimmt solche, bei denen ein vorhandener Modulsatz die Form der Art trägt.
* Die Namen der belegenden Sätze stehen als Text in `Eintrag.satz`; dass sie Deklarationen sind, prüft kein Satz hier, sondern ein Werkzeug außerhalb von Lean.
* Der EPG-Verweis: Die Ziffern der beiden Fassungen von § 5 Abs 1 EPG stehen nicht im Modul als Zahlen, sondern als Hindernisse; `ziffernVon` führt sie aus dem RIS-Text der beiden Fassungen
  (Fassung bis 31. Juli 2025 `NOR40199482`: „Z 1 aufgehoben“, Z 2 und Z 3; seit 1. August 2025 `NOR40270619`: Z 1 und Z 2) als Parameter ein.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Befunde.Register

open AustrianLawLean.Grundlagen.Befund

/-! ## Mehrdeutigkeiten -/

/-- Befund (Mehrdeutigkeit, § 11 Abs 2 Satz 2 BStMG, § 12 Abs 5 letzter Satz BStMG): Die Lesarten `wortlaut` und `beginn` der Formel „ab dem 1. Dezember 2026 zur Benützung der Mautstrecken berechtigen“ gehen
    für die Frage „ist eine Klebevignette zulässig?“ verschieden aus, etwa für die Jahresvignette 2026. *Ausgewiesen:* Der Satz folgt aus `BStMG.Vignette.lesarten_weichen_ab_gdw`; der Befund steckt dort. -/
theorem befund_vignette :
    Mehrdeutigkeit (fun v : BStMG.Vignette.Vignette => v.klebevignetteZulaessig .wortlaut)
      (fun v => v.klebevignetteZulaessig .beginn) :=
  ⟨BStMG.Vignette.jahresvignette 2026, fun h =>
    (BStMG.Vignette.lesarten_weichen_ab_gdw (BStMG.Vignette.jahresvignette 2026) (by decide) (by decide)).2
      (by decide) h.symm⟩

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 3 Abs 1 Satz 4 KSchG; Offenes Recht Befund 1): Die Reihenfolge der Teile von „zwölf Monaten und 14 Tagen“ (erst die Monate oder erst die Tage) ergibt beim Fristbeginn 17. Februar 2023 verschiedene
    Enden (2. und 3. März 2024). *Ausgewiesen:* Der Satz folgt aus `KSchG.Ruecktritt.reihenfolge_weicht_ab`. -/
theorem befund_kschg3 :
    Mehrdeutigkeit (KSchG.Ruecktritt.langesEnde .monateZuerst) (KSchG.Ruecktritt.langesEnde .tageZuerst) := by
  refine ⟨(⟨2023, 2, 17⟩ : Grundlagen.Datum), fun h => ?_⟩
  have h' := KSchG.Ruecktritt.reihenfolge_weicht_ab
  rw [h'.1, h'.2] at h
  revert h
  decide

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 26 Abs 2 ZustG; Offenes Recht Befund 2): Zählt der Samstag als Werktag (`AVG.Fristen.werktagMoSa`) oder nicht (`AVG.Fristen.werktagMoFr`)? Bei Übergabe am Freitag, 11. Dezember 2026
    (Kalender `AVG.Fristen.kalender2026`) gilt die Zustellung ohne Nachweis am Dienstag, 15. Dezember, oder am Mittwoch, 16. Dezember. Die Parameterwahl ist eine Lesart (siehe `ZustG.Zustellung`, Annahme 1:
    Gegenschluss aus § 35 Abs 6 ZustG, BVwG W218 2289675-1, keine Entscheidung des VwGH); der Satz rechnet mit `ZustG.Zustellung.zustellungOhneNachweis`. -/
theorem befund_zustg26 :
    Mehrdeutigkeit
      (fun u : AVG.Fristen.Tag => ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoSa AVG.Fristen.kalender2026) u)
      (fun u : AVG.Fristen.Tag => ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoFr AVG.Fristen.kalender2026) u) :=
  ⟨AVG.Fristen.tagNr 2026 12 11, by decide⟩

set_option maxRecDepth 20000 in
/-- Das konkrete Beispiel zu `befund_zustg26`: Übergabe am Freitag, 11. Dezember 2026, ohne Nachweis. Mit Samstag als Werktag am 15. Dezember, ohne am 16. Dezember. -/
theorem befund_zustg26_beispiel :
    ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoSa AVG.Fristen.kalender2026) (AVG.Fristen.tagNr 2026 12 11)
      = .zugestellt (AVG.Fristen.tagNr 2026 12 15) ∧
    ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoFr AVG.Fristen.kalender2026) (AVG.Fristen.tagNr 2026 12 11)
      = .zugestellt (AVG.Fristen.tagNr 2026 12 16) := by
  decide

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 10 Abs 1 Satz 3 ZustG; Offenes Recht Befund 3): Ohne Verschiebung gilt ein am Sonntag, 29. November 2026, übergebenes Dokument am Sonntag, 13. Dezember 2026, als zugestellt, bei
    Verschiebung nach § 33 Abs 2 AVG (Analogie) und ebenso bei Verschiebung auf den nächsten Werktag (`sonntagFeiertag`, im Ergebnis § 903 Satz 3 ABGB sinngemäß, die Lesart von Offenes Recht) am Montag,
    14. Dezember 2026. *Ausgewiesen:* Der Satz folgt aus `ZustG.Uebersendung.ohne_avg33_gdw` und `ZustG.Uebersendung.ohne_sonntagFeiertag_gdw` (Zieltag frei) und dem Kalender `AVG.Fristen.kalender2026`. -/
theorem befund_zustg10 :
    Mehrdeutigkeit (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .ohne AVG.Fristen.kalender2026 u)
      (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .avg33 AVG.Fristen.kalender2026 u) ∧
    Mehrdeutigkeit (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .ohne AVG.Fristen.kalender2026 u)
      (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .sonntagFeiertag AVG.Fristen.kalender2026 u) :=
  ⟨⟨AVG.Fristen.tagNr 2026 11 29,
    (ZustG.Uebersendung.ohne_avg33_gdw AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 11 29)).2 (by decide)⟩,
   ⟨AVG.Fristen.tagNr 2026 11 29,
    (ZustG.Uebersendung.ohne_sonntagFeiertag_gdw AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 11 29)).2 (by decide)⟩⟩

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 28 Abs 1 PStG): „am folgenden Werktag“ ist bei Samstag als Werktag (`AVG.Fristen.werktagMoSa`) der Samstag, sonst der Montag. Tod am Freitag, 4. Dezember 2026: Die Frist endet am Samstag, 5. Dezember,
    oder am Montag, 7. Dezember. *Ausgewiesen:* folgt aus `PStG.Anzeige.todesanzeige_freitag`. -/
theorem befund_pstg28 :
    Mehrdeutigkeit
      (fun t : AVG.Fristen.Tag => PStG.Anzeige.todesanzeigeEnde (AVG.Fristen.werktagMoSa AVG.Fristen.kalender2026) t)
      (fun t : AVG.Fristen.Tag => PStG.Anzeige.todesanzeigeEnde (AVG.Fristen.werktagMoFr AVG.Fristen.kalender2026) t) := by
  refine ⟨AVG.Fristen.tagNr 2026 12 4, fun h => ?_⟩
  have h' := PStG.Anzeige.todesanzeige_freitag
  dsimp only at h
  rw [h'.1, h'.2.1] at h
  revert h
  decide

/-- Befund (Mehrdeutigkeit, § 26 Abs 3 Z 2 und Abs 4 BezG): Die Untergrenze von 48 % des Bezuges wirkt vor oder nach der Kürzung bei vorzeitigem Ruhebezug. Bei zehn Jahren Dienstzeit (120 Monate), Bezug 10 000 Euro und Kürzung um 12,6 %
    (1 260 Hundertstel Prozent) ergibt sich 4 800 Euro oder 4 195,20 Euro. *Ausgewiesen:* folgt aus `BezugeG.Ruhebezug.lesarten_gehen_auseinander`. -/
theorem befund_bezg_lesart :
    Mehrdeutigkeit (fun k : Nat => BezugeG.Ruhebezug.ruhebezugMitKuerzung .untergrenzeNachKuerzung 1000000 120 k)
      (fun k : Nat => BezugeG.Ruhebezug.ruhebezugMitKuerzung .untergrenzeVorKuerzung 1000000 120 k) := by
  refine ⟨1260, fun h => ?_⟩
  have h' := BezugeG.Ruhebezug.lesarten_gehen_auseinander
  dsimp only at h
  rw [h'.1, h'.2] at h
  revert h
  decide

/-! ## Widerspruch: zwei Kollisionsregeln -/

/-- Die Entscheidung einer Kollisionsregel über zwei Normen als Regel im Sinn von `Grundlagen.Befund.Rechtsregel`: Sachverhalt ist das Paar der Normen, Rechtsfolge, welche Norm vorgeht; `none`, wenn die Regel nichts entscheidet
    (`Grundlagen.Stufenbau.Ausgang.offen`). Die Spezialität ist der Parameter `Grundlagen.Stufenbau.spezBsp`. -/
def kollisionsregel (r : Grundlagen.Stufenbau.Regel) :
    Rechtsregel (Grundlagen.Stufenbau.Norm × Grundlagen.Stufenbau.Norm) Grundlagen.Stufenbau.Ausgang :=
  fun p =>
    match Grundlagen.Stufenbau.urteil Grundlagen.Stufenbau.spezBsp r p.1 p.2 with
    | .offen => none
    | .erstes => some .erstes
    | .zweites => some .zweites

/-- Unvereinbar sind die Entscheidungen „die erste Norm geht vor“ und „die zweite Norm geht vor“. -/
def gegensatz (a b : Grundlagen.Stufenbau.Ausgang) : Prop :=
  (a = .erstes ∧ b = .zweites) ∨ (a = .zweites ∧ b = .erstes)

/-- Befund (Widerspruch, Metaregeln): Lex posterior gegen lex specialis entscheidet beim späteren allgemeinen und früheren besonderen Bundesgesetz gegensätzlich (§ 9 ABGB sagt nur „abgeändert oder
    ausdrücklich aufgehoben“; welche der beiden vorgeht, ist im Modell die Vorrangfrage); ebenso lex superior gegen lex posterior beim älteren Verfassungsgesetz und späteren einfachen Gesetz.
    **Was der Satz zeigt und was nicht:** Die beiden „Regeln“ sind Kollisionsregeln, je für sich angewandt; ihre „Rechtsfolge“ ist, welche Norm vorgeht. Es ist kein Widerspruch zweier Rechtsnormen, die
    einem Sachverhalt unvereinbare Rechtsfolgen anordnen, und kein Befund, dass das Recht hier keine Antwort gibt: Für das Verfassungsgesetz gegen das einfache Gesetz steht die Rangordnung (Art 44 Abs 1 B-VG)
    im Modul `Grundlagen.Stufenbau` neben den Regeln, dort ist nur die Reihenfolge der Regeln Parameter (`Grundlagen.Stufenbau.metaregel_aendert_antwort`). Der Satz sagt: Wer eine Kollisionsregel allein anwendet,
    kann ein anderes Ergebnis bekommen als mit einer anderen; ein Widerspruch der Logik ist er nicht. *Ausgewiesen:* folgt aus `Grundlagen.Stufenbau.regelkonflikt_posterior_specialis` und
    `Grundlagen.Stufenbau.regelkonflikt_superior_posterior`. -/
theorem befund_kollisionsregeln :
    Widerspruch (kollisionsregel .posterior) (kollisionsregel .specialis) gegensatz ∧
    Widerspruch (kollisionsregel .superior) (kollisionsregel .posterior) gegensatz := by
  have h1 := Grundlagen.Stufenbau.regelkonflikt_posterior_specialis
  have h2 := Grundlagen.Stufenbau.regelkonflikt_superior_posterior
  refine ⟨⟨(Grundlagen.Stufenbau.allgemeinSpaet, Grundlagen.Stufenbau.speziellFrueh), .erstes, .zweites, ?_, ?_, Or.inl ⟨rfl, rfl⟩⟩,
    ⟨(Grundlagen.Stufenbau.verfassungAlt, Grundlagen.Stufenbau.allgemeinSpaet), .erstes, .zweites, ?_, ?_, Or.inl ⟨rfl, rfl⟩⟩⟩
  · simp [kollisionsregel, h1.1]
  · simp [kollisionsregel, h1.2.1]
  · simp [kollisionsregel, h2.1]
  · simp [kollisionsregel, h2.2]

/-- Der Widerspruch gilt auch mit vertauschten Regeln (`Grundlagen.Befund.widerspruch_symm`, `gegensatz` ist symmetrisch). -/
theorem befund_kollisionsregeln_vertauscht :
    Widerspruch (kollisionsregel .specialis) (kollisionsregel .posterior) gegensatz :=
  widerspruch_symm (fun a b h => by
    rcases h with ⟨ha, hb⟩ | ⟨ha, hb⟩
    · exact Or.inr ⟨hb, ha⟩
    · exact Or.inl ⟨hb, ha⟩) befund_kollisionsregeln.1

/-! ## Toter Verweis: § 19 Abs 2 Z 4 EPG verweist auf § 5 Abs 1 Z 3 -/

/-- Die Ziffern von § 5 Abs 1 EPG je Fassung (Parameter, aus dem RIS-Text der Fassungen): bis 31. Juli 2025 `NOR40199482` Z 2 und Z 3 (Z 1 aufgehoben), seit 1. August 2025 `NOR40270619` Z 1 und Z 2. -/
def ziffernVon : EPG.Begruendung.Fassung → List Nat
  | .bisJuli2025 => [2, 3]
  | .seitAugust2025 => [1, 2]

/-- Die Ziffer `z` des § 5 Abs 1 EPG besteht für eine Partnerschaft, die am Tag `begruendet` begründet wurde: Stichtag ist der Begründungstag, weil § 45 Abs 5 Z 2 EPG für Partnerschaften vor dem 1. August 2025 die alte Fassung
    des § 5 Abs 1 weiter anwendet (`EPG.Begruendung.fassungNachBegruendung`). -/
def zifferBesteht (begruendet : Grundlagen.Datum) (z : Nat) : Prop :=
  z ∈ ziffernVon (EPG.Begruendung.fassungNachBegruendung begruendet)

/-- Für eine am 1. August 2025 begründete Partnerschaft besteht Z 3 des § 5 Abs 1 nicht. -/
theorem ziffer3_neu : ¬ zifferBesteht ⟨2025, 8, 1⟩ 3 := by
  unfold zifferBesteht
  decide

/-- Für eine am 31. Juli 2025 begründete Partnerschaft besteht Z 3 des § 5 Abs 1. -/
theorem ziffer3_alt : zifferBesteht ⟨2025, 7, 31⟩ 3 := by
  unfold zifferBesteht
  decide

/-- Befund (Verweis ins Leere, teilweise; Spannung in `EPG.Nichtigkeit`): § 19 Abs 2 Z 4 EPG verweist auf „§ 5 Abs. 1 Z 3“. Für Partnerschaften, die vor dem 1. August 2025 begründet wurden, besteht diese Ziffer (alte Fassung, § 45 Abs 5 Z 2),
    für solche ab dem 1. August 2025 nicht: Der Verweis ist nicht tot, sondern teilweise leer (Grenzen beidseitig: Begründung am 31. Juli 2025 besteht, am 1. August 2025 nicht). Der Satz sagt, dass das Modell (die Ziffern der beiden Fassungen
    nach `ziffernVon`) den Verweis ins Leere führt; ob das Gesetz den Verweis auf Z 2 meint, entscheidet er nicht (`EPG.Nichtigkeit`, Lesart). *Ausgewiesen:* Die Fassungswahl folgt aus `EPG.Begruendung.fassung_nach_begruendung`. -/
theorem befund_epg_verweis :
    TeilweiseLeer zifferBesteht 3 ∧ VerweisInsLeere zifferBesteht ⟨2025, 8, 1⟩ 3 ∧ ¬ VerweisInsLeere zifferBesteht ⟨2025, 7, 31⟩ 3 :=
  ⟨⟨⟨⟨2025, 8, 1⟩, ziffer3_neu⟩, ⟨⟨2025, 7, 31⟩, ziffer3_alt⟩⟩, ziffer3_neu, fun h => h ziffer3_alt⟩

/-! ## Schwellenfehler: Freigrenze der Werbeabgabe -/

/-- Das Netto eines abgabepflichtigen Jahresentgelts in Cent: Entgelt minus Werbeabgabe (`WerbeAbgG.Abgabe.abgabeJahr`), ohne Überwälzung der Abgabe (Annahme). -/
def nettoWerbung (entgelt : Nat) : Int := (entgelt : Int) - (WerbeAbgG.Abgabe.abgabeJahr entgelt : Int)

/-- Befund (Schwellenfehler, § 4 Abs 4 WerbeAbgG in der Lesart der Freigrenze): Bei 9 999,99 Euro abgabepflichtigem Entgelt im Jahr fällt keine Abgabe an, bei 10 000,00 Euro 500,00 Euro. Ein Cent mehr Entgelt senkt das Netto um 499,99 Euro
    (49 999 Cent). Der Satz gilt nur in der Lesart der Freigrenze; die andere Lesart (nur die Leistungen ab Erreichen der Grenze belastet) ist nicht modelliert, und es gibt keinen Rechtsprechungsbeleg (siehe `WerbeAbgG.Abgabe`).
    *Ausgewiesen:* folgt aus `WerbeAbgG.Abgabe.sprung_an_der_grenze`. -/
theorem befund_werbeabgabe : Schwellensprung nettoWerbung 49999 := by
  refine ⟨WerbeAbgG.Abgabe.freigrenze - 1, ?_⟩
  have h := WerbeAbgG.Abgabe.sprung_an_der_grenze
  have e : WerbeAbgG.Abgabe.freigrenze - 1 + 1 = WerbeAbgG.Abgabe.freigrenze := by decide
  unfold nettoWerbung
  rw [e, h.1, h.2]
  unfold WerbeAbgG.Abgabe.freigrenze
  decide

/-! ## Lücke: § 127 Abs 3 WTBG 2017 bei genau 25 000 Euro -/

/-- Die Dauer der ersatzweisen Untersagung als Regel: Sachverhalt ist die Geldbuße in Cent, Rechtsfolge die Dauer in Monaten; `none`, wo das Gesetz keine Dauer regelt
    (`WTBG.Disziplinar.Ersatz.nichtGeregelt`). -/
def ersatzdauer : Rechtsregel Nat Nat := fun cent =>
  match WTBG.Disziplinar.ersatzuntersagung cent with
  | .monate n => some n
  | .nichtGeregelt => none

/-- Befund (Lücke, § 127 Abs 3 Satz 4 WTBG 2017): Erfasst sind Geldbußen im erhöhten Rahmen bei schwerem Schaden (§ 127 Abs 2: 2 000 bis 30 000 Euro, `WTBG.Disziplinar.geldbusseImRahmen`); für genau 25 000 Euro nennt das Gesetz
    keine Dauer. Die Staffel „unter 20 000“, „ab 20 000 jedoch unter 25 000“, „über 25 000 Euro“ lässt diesen einen Betrag aus. *Ausgewiesen:* folgt aus `WTBG.Disziplinar.ersatz_luecke_25000`. -/
theorem befund_wtbg_luecke :
    Luecke [ersatzdauer] (fun cent => WTBG.Disziplinar.geldbusseImRahmen .sonstiges true cent = true) := by
  refine ⟨2500000, by decide, ?_⟩
  intro r hr
  have hr' : r = ersatzdauer := List.mem_singleton.mp hr
  subst hr'
  have h := (WTBG.Disziplinar.ersatz_luecke_25000).1
  simp [ersatzdauer, h]

/-! ## Leerlauf: die Untergrenze des Ruhebezugs ohne Kürzung -/

/-- Die Untergrenze des Ruhebezugs (§ 26 Abs 3 Z 2 BezG) als Regel: Sachverhalt ist der Bezug in Cent mit der ruhebezugsfähigen Gesamtzeit in Monaten (ohne Kürzung), Rechtsfolge die Anhebung auf 48 % des Bezuges; `none`, wo der Ruhebezug die
    Untergrenze ohne sie schon erreicht. -/
def untergrenzeRegel : Rechtsregel (Nat × Nat) Nat := fun p =>
  if BezugeG.Ruhebezug.ruhebezugOhneUntergrenze p.1 p.2 < BezugeG.Ruhebezug.untergrenze p.1 then
    some (BezugeG.Ruhebezug.untergrenze p.1) else none

/-- Befund (Leerlauf, § 26 Abs 3 Z 2 BezG): Ohne Kürzung hebt die Untergrenze von 48 % des Bezuges den Ruhebezug bei keiner Dienstzeit an (60 % von 80 % sind 48 %; der Anspruch besteht ab zehn Jahren,
    das Modell rechnet auch darunter mit mindestens 60 %, `BezugeG.Ruhebezug.prozent_grenzen`). Das gilt nur für den Fall ohne Kürzung nach § 26 Abs 4; bei vorzeitigem Ruhebezug
    wirkt sie (siehe `befund_bezg_lesart`). Der Satz sagt, dass die Regel im Modell hier nichts anordnet, nicht, dass das Gesetz sie umsonst enthält. *Ausgewiesen:* folgt aus `BezugeG.Ruhebezug.untergrenze_ohne_wirkung`. -/
theorem befund_bezg_untergrenze : Leerlauf untergrenzeRegel := by
  rintro ⟨bezug, monate⟩
  have h := BezugeG.Ruhebezug.untergrenze_ohne_wirkung bezug monate
  have h' : ¬ BezugeG.Ruhebezug.ruhebezugOhneUntergrenze bezug monate < BezugeG.Ruhebezug.untergrenze bezug :=
    Nat.not_lt.mpr h
  simp [untergrenzeRegel, h']

/-! ## Das Register -/

/-- Die belegten Einträge: Eintrag, Aussage und Beweis. -/
def belegte : List BelegterEintrag :=
  [ ⟨{ art := .mehrdeutigkeit, titel := "Vignette: „ab dem 1. Dezember 2026 zur Benützung berechtigen“ wörtlich oder als Beginn der Gültigkeit",
       normen := ["BStMG § 11 (NOR40272738)", "BStMG § 12 (NOR40272739)"], modul := "BStMG.Vignette",
       satz := "AustrianLawLean.Befunde.Register.befund_vignette", offenesRecht := none }, _, befund_vignette⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "KSchG § 3 Abs 1: „zwölf Monaten und 14 Tagen“, erst die Monate oder erst die Tage",
       normen := ["KSchG § 3 (NOR40204682)"], modul := "KSchG.Ruecktritt",
       satz := "AustrianLawLean.Befunde.Register.befund_kschg3", offenesRecht := some "https://offenesrecht.at/#/code/befund/1" }, _, befund_kschg3⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ZustG § 26 Abs 2: „dritter Werktag“ mit oder ohne Samstag",
       normen := ["ZustG § 26 (NOR40096041)", "ZustG § 35 (NOR40211388)"], modul := "ZustG.Zustellung",
       satz := "AustrianLawLean.Befunde.Register.befund_zustg26", offenesRecht := some "https://offenesrecht.at/#/code/befund/2" }, _, befund_zustg26⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ZustG § 10 Abs 1: Zustellfiktion „zwei Wochen nach Übergabe“ bei Sonntag, Samstag oder Feiertag",
       normen := ["ZustG § 10 (NOR40192229)", "AVG § 33 (NOR40254631)"], modul := "ZustG.Uebersendung",
       satz := "AustrianLawLean.Befunde.Register.befund_zustg10", offenesRecht := some "https://offenesrecht.at/#/code/befund/3" }, _, befund_zustg10⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "PStG § 28 Abs 1: Todesanzeige „am folgenden Werktag“, Samstag mit oder ohne",
       normen := ["PStG 2013 § 28 (NOR40257133)"], modul := "PStG.Anzeige",
       satz := "AustrianLawLean.Befunde.Register.befund_pstg28", offenesRecht := none }, _, befund_pstg28⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "BezG § 26 Abs 3 und 4: Untergrenze des Ruhebezugs vor oder nach der Kürzung",
       normen := ["BezG § 26 (NOR40058631)"], modul := "BezugeG.Ruhebezug",
       satz := "AustrianLawLean.Befunde.Register.befund_bezg_lesart", offenesRecht := none }, _, befund_bezg_lesart⟩,
    ⟨{ art := .widerspruch, titel := "Kollisionsregeln, je für sich angewandt: lex posterior gegen lex specialis, lex superior gegen lex posterior (Widerspruch zwischen Metaregeln, nicht zwischen Normen)",
       normen := ["ABGB § 9 (NOR12017699)", "B-VG Art 44 (NOR40045767)"], modul := "Grundlagen.Stufenbau",
       satz := "AustrianLawLean.Befunde.Register.befund_kollisionsregeln", offenesRecht := none }, _, befund_kollisionsregeln⟩,
    ⟨{ art := .toterVerweis, titel := "EPG § 19 Abs 2 Z 4 verweist auf § 5 Abs 1 Z 3, die seit 1. August 2025 nicht mehr besteht (nur für Partnerschaften ab diesem Tag leer)",
       normen := ["EPG § 19 (NOR40270620)", "EPG § 5 (NOR40270619)", "EPG § 5 alte Fassung (NOR40199482)", "EPG § 45 (NOR40270621)"], modul := "EPG.Nichtigkeit",
       satz := "AustrianLawLean.Befunde.Register.befund_epg_verweis", offenesRecht := none }, _, befund_epg_verweis⟩,
    ⟨{ art := .schwellenfehler, titel := "Werbeabgabe: Freigrenze von 10 000 Euro, ein Cent mehr Entgelt senkt das Netto um 499,99 Euro (Lesart der Freigrenze)",
       normen := ["WerbeAbgG 2000 § 4 (NOR40218376)"], modul := "WerbeAbgG.Abgabe",
       satz := "AustrianLawLean.Befunde.Register.befund_werbeabgabe", offenesRecht := none }, _, befund_werbeabgabe⟩,
    ⟨{ art := .luecke, titel := "WTBG § 127 Abs 3: ersatzweise Untersagung hat für genau 25 000 Euro Geldbuße keine Dauer",
       normen := ["WTBG 2017 § 127 (NOR40252060)"], modul := "WTBG.Disziplinar",
       satz := "AustrianLawLean.Befunde.Register.befund_wtbg_luecke", offenesRecht := none }, _, befund_wtbg_luecke⟩,
    ⟨{ art := .leerlauf, titel := "BezG § 26 Abs 3 Z 2: Untergrenze von 48 % hebt den Ruhebezug ohne Kürzung nie an",
       normen := ["BezG § 26 (NOR40058631)"], modul := "BezugeG.Ruhebezug",
       satz := "AustrianLawLean.Befunde.Register.befund_bezg_untergrenze", offenesRecht := none }, _, befund_bezg_untergrenze⟩ ]

/-- Das Register: die Einträge ohne die Beweise. -/
def register : List Eintrag := belegte.map (·.eintrag)

/-- **Satz:** Jeder Eintrag des Registers ist belegt: Seine Aussage ist bewiesen. Das ist wörtlich das, was „formal belegt“ bei Offenes Recht heißt, hier mit dem Beweis als Feld des Eintrags. (*Ausgewiesen:* Entfaltung von `BelegterEintrag`.) -/
theorem register_belegt : ∀ b ∈ belegte, b.aussage := fun b _ => b.beleg

/-- Das Register hat elf Einträge. -/
theorem register_laenge : register.length = 11 := by decide

/-- Die Arten im Register: sechs Mehrdeutigkeiten, je ein Widerspruch, toter Verweis, Schwellenfehler, eine Lücke und ein Leerlauf; Redundanz und Zirkelverweis kommen nicht vor. -/
theorem register_arten :
    (register.filter (·.art == .mehrdeutigkeit)).length = 6 ∧
    (register.filter (·.art == .widerspruch)).length = 1 ∧
    (register.filter (·.art == .toterVerweis)).length = 1 ∧
    (register.filter (·.art == .schwellenfehler)).length = 1 ∧
    (register.filter (·.art == .luecke)).length = 1 ∧
    (register.filter (·.art == .leerlauf)).length = 1 ∧
    (register.filter (·.art == .redundanz)).length = 0 ∧
    (register.filter (·.art == .zirkelverweis)).length = 0 := by
  decide

/-- Drei Einträge hat Offenes Recht unabhängig gemeldet (Befunde 1 bis 3 vom 10. 12. 2026); alle drei sind Mehrdeutigkeiten. -/
theorem register_offenes_recht :
    (register.filter (·.offenesRecht.isSome)).length = 3 ∧
    (register.filter (·.offenesRecht.isSome)).all (·.art == .mehrdeutigkeit) = true := by
  decide

/-- Jeder Eintrag nennt mindestens eine Norm (mit Dokumentnummer) und hat einen Satznamen. -/
theorem register_vollstaendig :
    register.all (fun e => !e.normen.isEmpty && !e.satz.isEmpty && !e.modul.isEmpty) = true := by
  decide

end AustrianLawLean.Befunde.Register
