import AustrianLawLean.ZustG.Zustellung

/-!
# Zustellung durch Übersendung ins Ausland: wann sie zulässig ist und wann das Dokument als zugestellt gilt (§ 10 ZustG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982): § 1 (`NOR40096019`), § 10 (`NOR40192229`), § 26 (`NOR40096041`), § 35
(`NOR40211388`); AVG § 32 (`NOR12063019`), § 33 (`NOR40254631`); ABGB § 903 (`NOR12018627`). Den heutigen Wortlaut des § 10 (Übersendung, Zustellfiktion „zwei Wochen nach Übergabe“) hat
BGBl. I Nr. 33/2013 eingeführt (§ 40 Abs 8 ZustG: in Kraft mit Ablauf des Monats der Kundmachung); die Fassungen davor (abgefragt mit `--datum 2007-06-01`, `2008-03-01`, `2010-06-01`,
`2011-06-01`) ordneten „die Zustellung ohne Zustellversuch durch Hinterlegung bei der Behörde“ an, seit BGBl. I Nr. 5/2008 mit den Worten „so ist … vorzunehmen“.

Zitate:
* **§ 10 Abs 1 ZustG:** „Parteien und Beteiligten, die über keine inländische Abgabestelle verfügen, kann von der Behörde aufgetragen werden, innerhalb einer Frist von mindestens zwei Wochen für
  bestimmte oder für alle bei dieser Behörde anhängigen oder anhängig zu machenden Verfahren einen Zustellungsbevollmächtigten namhaft zu machen. Kommt die Partei bzw. der Beteiligte diesem
  Auftrag nicht fristgerecht nach, kann die Zustellung ohne Zustellnachweis durch Übersendung der Dokumente an eine der Behörde bekannte Zustelladresse erfolgen. Ein übersandtes Dokument gilt
  zwei Wochen nach Übergabe an den Zustelldienst als zugestellt. Auf diese Rechtsfolge ist im Auftrag hinzuweisen.“
* **§ 10 Abs 2 ZustG:** „Eine Zustellung gemäß Abs. 1 ist nicht mehr zulässig, sobald die Partei bzw. der Beteiligte 1. einen Zustellungsbevollmächtigten namhaft gemacht hat oder 2. über eine inländische
  Abgabestelle verfügt und diese der Behörde bekannt gegeben hat.“
* **§ 26 Abs 2 Satz 1 ZustG:** „Die Zustellung gilt als am dritten Werktag nach der Übergabe an das Zustellorgan bewirkt.“
* **§ 1 ZustG:** „Dieses Bundesgesetz regelt die Zustellung der von Gerichten und Verwaltungsbehörden in Vollziehung der Gesetze zu übermittelnden Dokumente sowie die durch sie
  vorzunehmende Zustellung von Dokumenten ausländischer Behörden.“
* **§ 35 Abs 6 Satz 1 ZustG:** „Die Zustellung gilt als am ersten Werktag nach der Versendung der ersten elektronischen Verständigung bewirkt, wobei Samstage nicht als Werktage gelten.“
* **§ 33 Abs 2 AVG:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als
  letzter Tag der Frist anzusehen.“
* **§ 903 Satz 3 ABGB:** „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle,
  vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 10. 12. 2026: `ris.py judikatur "ZustG §10" --gericht Vwgh` (16 Treffer, 10 gelesen, dazu die übrigen mit `--anzahl 20`), `ris.py judikatur "ZustG §10" --gericht Justiz` (10 Treffer) und
`ris.py judikatur --suchworte "zwei Wochen nach Übergabe an den Zustelldienst" --gericht Vwgh` (kein Treffer). Früher ergaben die Suchworte Sonntag, Feiertag, § 33 und 903 beim VwGH nichts. Im Review vom
10. 12. 2026 zusätzlich: dieselben Suchworte beim OGH (`--gericht Justiz`, kein Treffer) und „Zustellung durch Übersendung“ beim VwGH (zwei Treffer zu anderen Fragen).
**Zum Tag, an dem das übersandte Dokument als zugestellt gilt, fand sich keine Entscheidung, und zu einer Verschiebung bei Sonntag, Samstag oder Feiertag auch nicht.** Die Rechtssätze betreffen den
Auftrag, einen Zustellungsbevollmächtigten namhaft zu machen:
* **VwGH 2006/15/0207** (22. 4. 2009, `ECLI:AT:VWGH:2009:2006150207.X03`): Die Aufforderung nach § 10 ZustG stellt „einen verfahrensrechtlichen Bescheid dar“, der „tatsächlich bekämpft werden muss, wenn die
  zwingende Rechtsfolge des zweiten Satzes leg.cit. nicht eintreten soll“ (ebenso VwGH 2013/16/0045 vom 20. 11. 2014). Die „zwingende Rechtsfolge“ ist die Hinterlegung bei der Behörde der alten Fassung („so ist …
  vorzunehmen“); der heutige Satz 2 sagt „kann … erfolgen“. Das Modell nimmt den Auftrag als gegeben (`Uebersendung.Auftrag`); die Bekämpfung ist nicht modelliert. Dort auch
  `ECLI:AT:VWGH:2009:2006150207.X05`: „Ab dem Zeitpunkt, an dem eine Partei einen tauglichen Zustellungsbevollmächtigten benennt, ist diesem mit Wirkung für die Partei zuzustellen.“ Das gleicht dem Wortlaut
  des Abs 2 Z 1; der Rest dieses Rechtssatzes betrifft „Hinterlegungen ohne Zustellversuch“ der alten Fassung.
* **OGH RS0124260:** „Der Auftrag nach § 10 ZustG ist ein abgesondert anfechtbarer Beschluss.“ (Justiz; 10 Ob 59/08m und 2 Ob 101/14p vom 27. 11. 2014, nach dem Fassungswechsel; welche Fassung diese anwendet, ist nicht geprüft.)
* **OGH RS0115089:** Eine Aufforderung nach § 10 ist unzulässig, wenn die Partei im Ausland einen Verfahrenshelfer nach § 64 Abs 1 Z 3 ZPO hat und die Zustellung an diesen möglich ist (nicht modelliert).
**Vorsicht:** Die Rechtssätze stammen aus Entscheidungen von 1986 bis 2014 (VwGH 16, OGH und OLG 10); keiner betrifft die Übersendung oder die Zustellfiktion von zwei Wochen. Die älteren nennen ausdrücklich die
Hinterlegung bei der Behörde (etwa OGH RS0110393 und RS0119476, VwGH 2006/15/0207 X05 und 2008/17/0100 zur Fassung BGBl. I Nr. 5/2008), und VwGH 2013/16/0045 (20. 11. 2014) wiederholt die „zwingende Rechtsfolge“
der alten Fassung. Die Rechtssätze zum Auftrag werden nur dort genannt, wo sie dem heutigen
Wortlaut entsprechen; ob sie für die heutige Fassung fortgelten, sagt keiner von ihnen (Review vom 10. 12. 2026).

## Lesarten: wann gilt das Dokument als zugestellt?

Der Wortlaut sagt „zwei Wochen nach Übergabe an den Zustelldienst“ und nennt keinen Wochentag und keine Verschiebung. Zwei Wochen nach dem Übergabetag ist immer derselbe Wochentag (`zwei_wochen_gleicher_wochentag`).
Fällt er auf einen Sonntag, Samstag oder Feiertag, gibt es drei Möglichkeiten (`Verschiebung`):
* **`ohne`: keine Verschiebung.** Der Tag ist der Übergabetag plus 14 Tage (Wortlaut; Ausweisung in `ohne_ist_wortlaut`). Dafür spricht, dass § 33 Abs 2 AVG vom „Ende einer Frist“ spricht, Satz 3 aber einen Zeitpunkt
  der Rechtswirkung bestimmt und keine Frist.
* **`avg33`: Verschiebung wie bei einer Frist.** Fällt der Tag auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, gilt der nächste andere Tag (§ 33 Abs 2 AVG, **Analogie**: § 32 Abs 2 AVG
  nennt Fristen nach Wochen, und „zwei Wochen“ ist nach Wochen bestimmt; das Gesetz sagt nicht, dass die Zustellfiktion eine Frist ist).
* **`sonntagFeiertag`: Verschiebung auf den nächsten Werktag, wobei der Samstag Werktag ist.** Der Tag wird auf den nächsten Tag verschoben, der kein Sonntag und kein gesetzlicher Feiertag ist (der Werktagsbegriff
  `AVG.Fristen.werktagMoSa`, Lesart des § 26 Abs 2 ZustG; Gegenschluss: § 35 Abs 6 nimmt die Samstage ausdrücklich aus; Karfreitag und 24. Dezember zählen wie dort als Werktage). **Anwendung:**
  § 26 Abs 2 zählt Werktage, § 10 Abs 1 Satz 3 nennt keine; der Werktagsbegriff wird nur zur Verschiebung herangezogen.
Das sind Lesarten des Modells, keine Entscheidung: Keine nennt eine Norm als Rechtsfolge der Zustellfiktion. **Welche Fristregel als Vorbild dient, hängt am Verfahren:** Das ZustG gilt für Gerichte und
Verwaltungsbehörden (§ 1). `avg33` nimmt § 33 Abs 2 AVG zum Vorbild und passt so nur zum Verfahren nach dem AVG; für andere Verfahren wäre das Vorbild deren eigene Fristregel (nicht geprüft). Im Ergebnis
gleich wie `sonntagFeiertag` rechnet § 903 Satz 3 ABGB sinngemäß („Sonntag oder anerkannten Feiertag“, „der nächstfolgende Werktag“; der Samstag ist dort Werktag). Diese Lesart nimmt die Plattform Offenes Recht
(Befund 3, https://offenesrecht.at/#/code/befund/3, 10. 12. 2026), die die Frage unabhängig als Mehrdeutigkeit gemeldet hat; der Satz 3 des § 903 ABGB spricht aber von der Abgabe einer Erklärung oder einer
Leistung, nicht von einer Zustellung (Analogie).

## Befunde

* **Mehrdeutigkeit (`lesarten_weichen_ab_sonntag`):** Wird ein Dokument am Sonntag, 29. November 2026, dem Zustelldienst übergeben, wäre der Sonntag, 13. Dezember 2026, der Tag der Zustellfiktion ohne Verschiebung; mit
  jeder Verschiebung ist es Montag, 14. Dezember 2026. Beide Verschiebungslesarten stimmen hier überein, weichen aber bei Samstag und bei Karfreitag und 24. Dezember voneinander ab (`lesarten_weichen_ab_samstag`,
  `lesarten_weichen_ab_karfreitag`).
* **Wann die Lesarten abweichen (`ohne_avg33_gdw`, `ohne_sonntagFeiertag_gdw`):** `ohne` und `avg33` weichen genau dann ab, wenn der Zieltag ein freier Tag im Sinn des § 33 Abs 2 AVG ist; `ohne` und `sonntagFeiertag`
  genau dann, wenn er kein Werktag nach `werktagMoSa` ist. Sonst stimmen alle drei überein (`lesarten_gleich_werktag`). Grenzen beidseitig: Übergabe am Freitag, 27. November 2026: gleich; am Samstag, 28. November: verschieden;
  am Sonntag, 29. November: verschieden; am Montag, 30. November: gleich; bei Feiertag am Dienstag, 8. Dezember 2026 als Zieltag (Übergabe am 24. November): verschieden, einen Tag davor und danach gleich
  (`lesarten_grenzen`).
* **Keine Lesart verkürzt die Zwei Wochen (`nie_frueher`):** Die Zustellfiktion gilt in jeder Lesart frühestens am Übergabetag plus 14 Tage.
* **Abs 1 und 2 (`zulaessig_gdw`, `bevollmaechtigter_schliesst_aus`, `abgabestelle_schliesst_aus`, `auftragsfrist_grenze`):** Übersendung ist im Modell zulässig, wenn die Partei beim Auftrag keine inländische Abgabestelle hatte, der
  Auftrag mindestens 14 Tage Frist hatte und auf die Rechtsfolge hinwies, die Partei dem Auftrag nicht fristgerecht nachkam, eine Zustelladresse bekannt ist und sie weder einen Zustellungsbevollmächtigten namhaft gemacht noch eine
  inländische Abgabestelle bekannt gegeben hat. Ist sie nicht zulässig, gilt das Dokument nach Abs 1 nicht als zugestellt (`unzulaessig_nie_zugestellt`).

**Annahmen und Modellentscheidungen:** (1) Der Hinweis im Auftrag (Satz 4: „Auf diese Rechtsfolge ist im Auftrag hinzuweisen.“) ist im Modell Voraussetzung (`ohne_hinweis_nie`); der Wortlaut sagt nicht, was ohne Hinweis folgt, und eine
Entscheidung dazu fand sich nicht (Lesart). (2) „Zwei Wochen nach Übergabe“ sind 14 Tage ab dem Übergabetag, der Übergabetag zählt nicht mit (wie bei Fristen nach Wochen, § 32 Abs 2 AVG; Anwendung). (3) Die Übergabe an den Zustelldienst ist
ein Tag; der Zeitpunkt (Uhrzeit) und der Nachweis der Übergabe sind nicht modelliert.

## Nicht modelliert

* Der Auftrag selbst (Bescheid, Ermessen, Bekämpfung, Fristberechnung der mindestens zwei Wochen ab Zustellung des Auftrags), ob das Verfahren vom Auftrag erfasst ist („für bestimmte oder für alle …
  Verfahren“), das Ermessen bei der Übersendung selbst (Satz 2: „kann“), der Fall des Verfahrenshelfers (OGH RS0115089), die Zustellung ins Ausland nach § 11 ZustG und
  Zustellung nach zwischenstaatlichen Abkommen, die Folgen der Zustellfiktion für Rechtsmittelfristen. Selbst wenn die Zustellfiktion nicht verschoben wird (`ohne`), verschiebt § 33 Abs 2 AVG ein Fristende, das auf einen freien Tag
  fällt; dies ist die Frage der folgenden Frist und hier nicht gerechnet.
* Dass ein Zustellmangel nach § 7 ZustG geheilt sein kann, und der Gegenbeweis der Nichtzustellung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZustG.Uebersendung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZustG.Zustellung (Zustellung)

/-! ## Wann die Übersendung zulässig ist (§ 10 Abs 1 Satz 1, 2, 4 und Abs 2) -/

/-- Der Auftrag der Behörde (§ 10 Abs 1 Satz 1 und 4): Frist von mindestens zwei Wochen, Hinweis auf die Rechtsfolge. `ohneInlandsAbgabestelle`: Die Partei verfügt beim Auftrag über keine
    inländische Abgabestelle (Voraussetzung des Auftrags). Keine Voreinstellungen. -/
structure Auftrag where
  /-- Gesetzte Frist zur Namhaftmachung in Tagen (mindestens 14, Satz 1). -/
  fristTage : Nat
  /-- Der Auftrag weist auf die Rechtsfolge der Zustellung durch Übersendung hin (Satz 4). -/
  hinweisAufRechtsfolge : Bool
  /-- Die Partei verfügt über keine inländische Abgabestelle (Satz 1). -/
  ohneInlandsAbgabestelle : Bool
  deriving DecidableEq, Repr

/-- Die Lage der Behörde: der Auftrag und was danach geschah. Keine Voreinstellungen. -/
structure Lage where
  /-- Der Auftrag. -/
  auftrag : Auftrag
  /-- Die Partei kam dem Auftrag nicht fristgerecht nach (Satz 2). -/
  nichtFristgerecht : Bool
  /-- Der Behörde ist eine Zustelladresse bekannt (Satz 2). -/
  zustelladresseBekannt : Bool
  /-- Die Partei hat einen Zustellungsbevollmächtigten namhaft gemacht (Abs 2 Z 1). -/
  bevollmaechtigterNamhaft : Bool
  /-- Die Partei verfügt über eine inländische Abgabestelle und hat sie der Behörde bekannt gegeben (Abs 2 Z 2). -/
  inlandsAbgabestelleBekannt : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 1, 2 und 4: Voraussetzungen der Zustellung durch Übersendung. Der Auftrag setzt eine Frist von mindestens 14 Tagen (zwei Wochen) und erging an eine Partei ohne inländische Abgabestelle;
    er wies auf die Rechtsfolge hin (Modellentscheidung, siehe Dateikopf); die Partei kam nicht fristgerecht nach; eine Zustelladresse ist bekannt. -/
def abs1Voraussetzungen (l : Lage) : Bool :=
  l.auftrag.ohneInlandsAbgabestelle && decide (14 ≤ l.auftrag.fristTage) && l.auftrag.hinweisAufRechtsfolge &&
    l.nichtFristgerecht && l.zustelladresseBekannt

/-- § 10 Abs 2: Die Zustellung nach Abs 1 ist nicht mehr zulässig, sobald die Partei einen Zustellungsbevollmächtigten namhaft gemacht hat (Z 1) oder über eine inländische Abgabestelle verfügt und
    diese bekannt gegeben hat (Z 2). -/
def abs2Ausschluss (l : Lage) : Bool := l.bevollmaechtigterNamhaft || l.inlandsAbgabestelleBekannt

/-- § 10 Abs 1 und 2: Die Zustellung durch Übersendung ist zulässig. -/
def uebersendungZulaessig (l : Lage) : Bool := abs1Voraussetzungen l && !abs2Ausschluss l

/-- *Ausgewiesen:* Zulässig ist die Übersendung genau dann, wenn alle Voraussetzungen vorliegen (Entfaltung der Definitionen). -/
theorem zulaessig_gdw (l : Lage) :
    uebersendungZulaessig l = true ↔
      (l.auftrag.ohneInlandsAbgabestelle = true ∧ 14 ≤ l.auftrag.fristTage ∧ l.auftrag.hinweisAufRechtsfolge = true ∧
        l.nichtFristgerecht = true ∧ l.zustelladresseBekannt = true ∧
        l.bevollmaechtigterNamhaft = false ∧ l.inlandsAbgabestelleBekannt = false) := by
  simp only [uebersendungZulaessig, abs1Voraussetzungen, abs2Ausschluss, Bool.and_eq_true, decide_eq_true_eq,
    Bool.not_eq_true', Bool.or_eq_false_iff]
  constructor
  · rintro ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6, h7⟩
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    exact ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6, h7⟩

/-- **Befund (Abs 2 Z 1):** Hat die Partei einen Zustellungsbevollmächtigten namhaft gemacht, ist die Übersendung nie zulässig, was sonst gilt. -/
theorem bevollmaechtigter_schliesst_aus (l : Lage) (h : l.bevollmaechtigterNamhaft = true) :
    uebersendungZulaessig l = false := by
  simp [uebersendungZulaessig, abs2Ausschluss, h]

/-- **Befund (Abs 2 Z 2):** Hat die Partei eine inländische Abgabestelle bekannt gegeben, ist die Übersendung nie zulässig. -/
theorem abgabestelle_schliesst_aus (l : Lage) (h : l.inlandsAbgabestelleBekannt = true) :
    uebersendungZulaessig l = false := by
  simp [uebersendungZulaessig, abs2Ausschluss, h]

/-- **Befund (Modellentscheidung, Satz 4):** Ohne Hinweis auf die Rechtsfolge ist die Übersendung im Modell nie zulässig. Der Wortlaut sagt nur „ist … hinzuweisen“; was ohne Hinweis folgt, ist Lesart
    (siehe Dateikopf, Annahme 1). -/
theorem ohne_hinweis_nie (l : Lage) (h : l.auftrag.hinweisAufRechtsfolge = false) :
    uebersendungZulaessig l = false := by
  simp [uebersendungZulaessig, abs1Voraussetzungen, h]

/-- Beispiel: Auftrag mit 14 Tagen Frist an eine Partei ohne inländische Abgabestelle, mit Hinweis; die Partei hat nicht reagiert, die Adresse ist bekannt. -/
def beispielLage : Lage :=
  { auftrag := { fristTage := 14, hinweisAufRechtsfolge := true, ohneInlandsAbgabestelle := true },
    nichtFristgerecht := true, zustelladresseBekannt := true,
    bevollmaechtigterNamhaft := false, inlandsAbgabestelleBekannt := false }

/-- **Grenze beidseitig (Satz 1):** Mit zwei Wochen (14 Tage) Frist ist die Übersendung zulässig, mit 13 Tagen nicht. -/
theorem auftragsfrist_grenze :
    uebersendungZulaessig beispielLage = true ∧
    uebersendungZulaessig { beispielLage with auftrag := { beispielLage.auftrag with fristTage := 13 } } = false := by
  decide

/-- **Nicht-Leerheit:** Jede Voraussetzung wirkt: Fehlt je eine einzelne, ist die Übersendung unzulässig; mit dem Zustellungsbevollmächtigten und mit der bekannten inländischen Abgabestelle (Abs 2) ebenso. -/
theorem jede_voraussetzung_wirkt :
    uebersendungZulaessig { beispielLage with auftrag := { beispielLage.auftrag with ohneInlandsAbgabestelle := false } } = false ∧
    uebersendungZulaessig { beispielLage with auftrag := { beispielLage.auftrag with hinweisAufRechtsfolge := false } } = false ∧
    uebersendungZulaessig { beispielLage with nichtFristgerecht := false } = false ∧
    uebersendungZulaessig { beispielLage with zustelladresseBekannt := false } = false ∧
    uebersendungZulaessig { beispielLage with bevollmaechtigterNamhaft := true } = false ∧
    uebersendungZulaessig { beispielLage with inlandsAbgabestelleBekannt := true } = false := by
  decide

/-! ## Wann das Dokument als zugestellt gilt (§ 10 Abs 1 Satz 3): drei Lesarten -/

/-- Die Lesarten der Zustellfiktion „zwei Wochen nach Übergabe an den Zustelldienst“ bei Samstag, Sonntag oder Feiertag (siehe Dateikopf). -/
inductive Verschiebung where
  /-- Keine Verschiebung: Übergabetag plus 14 Tage (Wortlaut). -/
  | ohne
  /-- Verschiebung wie bei einer Frist nach § 33 Abs 2 AVG (Analogie): auf den nächsten Tag, der kein Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember ist. -/
  | avg33
  /-- Verschiebung auf den nächsten Werktag, wobei der Samstag Werktag ist (`werktagMoSa`): auf den nächsten Tag, der kein Sonntag und kein gesetzlicher Feiertag ist. -/
  | sonntagFeiertag
  deriving DecidableEq, Repr

/-- Der erste Tag ab `t` (einschließlich), für den `w` gilt; höchstens `n` Tage werden geprüft (Termination, wie `AVG.Fristen.verschiebe`). -/
def weiterBis (w : Tag → Bool) : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if w t then t else weiterBis w n (t + 1)

/-- § 10 Abs 1 Satz 3 ZustG: Der Tag, an dem das übersandte Dokument als zugestellt gilt, zwei Wochen (14 Tage) nach der Übergabe an den Zustelldienst am Tag `uebergabe`, je nach Lesart der Verschiebung
    mit dem Kalender `k` (Feiertage). -/
def zugestelltAm (v : Verschiebung) (k : Kalender) (uebergabe : Tag) : Tag :=
  match v with
  | .ohne => uebergabe + 14
  | .avg33 => verschiebe k maxVerschiebung (uebergabe + 14)
  | .sonntagFeiertag => weiterBis (werktagMoSa k) maxVerschiebung (uebergabe + 14)

/-- § 10 Abs 1 und 2: Ist die Übersendung zulässig, gilt das Dokument am Tag `zugestelltAm`; sonst gilt es nach Abs 1 nicht als zugestellt („nicht zugestellt“ heißt: diese Zustellung greift nicht, nicht: nie zustellbar). -/
def uebersendung (v : Verschiebung) (k : Kalender) (l : Lage) (uebergabe : Tag) : Zustellung :=
  if uebersendungZulaessig l then .zugestellt (zugestelltAm v k uebergabe) else .nichtZugestellt

/-- *Ausgewiesen:* Die Lesart `ohne` ist der Wortlaut: Übergabetag plus 14 Tage (Entfaltung der Definition). -/
theorem ohne_ist_wortlaut (k : Kalender) (u : Tag) : zugestelltAm .ohne k u = u + 14 := rfl

/-- Zwei Wochen nach dem Übergabetag ist derselbe Wochentag. -/
theorem zwei_wochen_gleicher_wochentag (u : Tag) : wtNr (u + 14) = wtNr u := by
  unfold wtNr
  omega

/-- Hilfssatz: `weiterBis` geht nie zurück. -/
theorem weiterBis_ge (w : Tag → Bool) : ∀ (n t : Nat), t ≤ weiterBis w n t := by
  intro n
  induction n with
  | zero => intro t; simp [weiterBis]
  | succ n ih =>
    intro t
    unfold weiterBis
    by_cases h : w t = true
    · simp [h]
    · have h' : w t = false := by simpa using h
      have := ih (t + 1)
      simp [h']
      omega

/-- Hilfssatz: Gilt `w t`, bleibt `weiterBis` bei `t`. -/
theorem weiterBis_bleibt (w : Tag → Bool) (n t : Nat) (h : w t = true) : weiterBis w n t = t := by
  cases n with
  | zero => rfl
  | succ n => simp [weiterBis, h]

/-- Hilfssatz: Gilt `w t` nicht und bleibt Spielraum (`n + 1`), geht `weiterBis` über `t` hinaus. -/
theorem weiterBis_weiter (w : Tag → Bool) (n t : Nat) (h : w t = false) : t < weiterBis w (n + 1) t := by
  have := weiterBis_ge w n (t + 1)
  simp [weiterBis, h]
  omega

/-- **Befund:** Keine Lesart verkürzt die zwei Wochen: Die Zustellfiktion gilt in jeder Lesart frühestens am Übergabetag plus 14 Tage. -/
theorem nie_frueher (v : Verschiebung) (k : Kalender) (u : Tag) : u + 14 ≤ zugestelltAm v k u := by
  cases v with
  | ohne => exact Nat.le_refl _
  | avg33 => exact verschiebe_nie_frueher k maxVerschiebung (u + 14)
  | sonntagFeiertag => exact weiterBis_ge _ _ _

/-- Hilfssatz: Ist `t` ein freier Tag und bleibt Spielraum (`n + 1`), geht `verschiebe` über `t` hinaus. -/
theorem verschiebe_frei (k : Kalender) (n t : Nat) (h : frei k t = true) : t < verschiebe k (n + 1) t := by
  have := verschiebe_nie_frueher k n (t + 1)
  simp [verschiebe, h]
  omega

/-- **Befund (Wann `ohne` und `avg33` abweichen):** Genau dann, wenn der Zieltag (Übergabe plus 14 Tage) ein freier Tag im Sinn des § 33 Abs 2 AVG ist (Samstag, Sonntag oder Eintrag des Kalenders). -/
theorem ohne_avg33_gdw (k : Kalender) (u : Tag) :
    zugestelltAm .ohne k u ≠ zugestelltAm .avg33 k u ↔ frei k (u + 14) = true := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hf
    have hf' : frei k (u + 14) = false := by simpa using hf
    apply h
    have := werktag_bleibt k 13 (u + 14) hf'
    simpa [zugestelltAm, maxVerschiebung] using this.symm
  · intro h he
    have h0 : zugestelltAm .ohne k u = u + 14 := rfl
    have h3 : u + 14 < zugestelltAm .avg33 k u := verschiebe_frei k 13 (u + 14) h
    rw [h0] at he
    rw [← he] at h3
    exact Nat.lt_irrefl _ h3

/-- **Befund (Wann `ohne` und `sonntagFeiertag` abweichen):** Genau dann, wenn der Zieltag kein Werktag nach `werktagMoSa` ist (Sonntag oder gesetzlicher Feiertag). -/
theorem ohne_sonntagFeiertag_gdw (k : Kalender) (u : Tag) :
    zugestelltAm .ohne k u ≠ zugestelltAm .sonntagFeiertag k u ↔ werktagMoSa k (u + 14) = false := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hf
    apply h
    have hw : werktagMoSa k (u + 14) = true := by simpa using hf
    simp only [zugestelltAm]
    rw [weiterBis_bleibt _ _ _ hw]
  · intro h he
    have h0 : zugestelltAm .ohne k u = u + 14 := rfl
    have h3 : u + 14 < zugestelltAm .sonntagFeiertag k u := weiterBis_weiter (werktagMoSa k) 13 (u + 14) h
    rw [h0] at he
    rw [← he] at h3
    exact Nat.lt_irrefl _ h3

/-- **Befund (gleich an Werktagen):** Ist der Zieltag ein Werktag Montag bis Freitag ohne Feiertag, stimmen alle drei Lesarten überein. -/
theorem lesarten_gleich_werktag (k : Kalender) (u : Tag) (h : frei k (u + 14) = false) :
    zugestelltAm .ohne k u = zugestelltAm .avg33 k u ∧ zugestelltAm .ohne k u = zugestelltAm .sonntagFeiertag k u := by
  constructor
  · apply Classical.byContradiction
    intro hne
    have := (ohne_avg33_gdw k u).1 hne
    rw [h] at this
    simp at this
  · apply Classical.byContradiction
    intro hne
    have h2 := (ohne_sonntagFeiertag_gdw k u).1 hne
    have h3 : werktagMoSa k (u + 14) = true := by
      have hd : decide (5 ≤ wtNr (u + 14)) = false := (Bool.or_eq_false_iff.mp h).1
      have hc : k.freieTage.contains (u + 14) = false := (Bool.or_eq_false_iff.mp h).2
      have hw : wtNr (u + 14) ≠ 6 := by
        simp at hd
        omega
      unfold werktagMoSa
      rw [hc]
      simp [hw]
    rw [h3] at h2
    simp at h2

set_option maxRecDepth 20000 in
/-- **Befund (Mehrdeutigkeit, Übergabe am Sonntag, 29. November 2026):** Ohne Verschiebung gilt das Dokument am Sonntag, 13. Dezember 2026, als zugestellt, mit jeder Verschiebung am Montag, 14. Dezember 2026. -/
theorem lesarten_weichen_ab_sonntag :
    wtNr (tagNr 2026 11 29) = 6 ∧
    zugestelltAm .ohne kalender2026 (tagNr 2026 11 29) = tagNr 2026 12 13 ∧
    zugestelltAm .avg33 kalender2026 (tagNr 2026 11 29) = tagNr 2026 12 14 ∧
    zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 11 29) = tagNr 2026 12 14 := by
  decide

set_option maxRecDepth 20000 in
/-- **Befund (Samstag):** Übergabe am Samstag, 28. November 2026: Zieltag Samstag, 12. Dezember 2026. `ohne` und `sonntagFeiertag` lassen es beim Samstag, `avg33` verschiebt auf den Montag, 14. Dezember. -/
theorem lesarten_weichen_ab_samstag :
    zugestelltAm .ohne kalender2026 (tagNr 2026 11 28) = tagNr 2026 12 12 ∧
    zugestelltAm .avg33 kalender2026 (tagNr 2026 11 28) = tagNr 2026 12 14 ∧
    zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 11 28) = tagNr 2026 12 12 := by
  decide

set_option maxRecDepth 20000 in
/-- **Befund (Karfreitag und 24. Dezember):** Übergabe am Freitag, 20. März 2026: Zieltag Karfreitag, 3. April 2026; `avg33` geht über den Ostermontag auf Dienstag, 7. April, die anderen beiden bleiben beim Karfreitag
    (er ist wie in `werktagMoSa` ein Werktag). Übergabe am Donnerstag, 10. Dezember 2026: Zieltag 24. Dezember; `avg33` geht über Christtag, Stephanstag und Sonntag auf Montag, 28. Dezember. -/
theorem lesarten_weichen_ab_karfreitag :
    zugestelltAm .ohne kalender2026 (tagNr 2026 3 20) = tagNr 2026 4 3 ∧
    zugestelltAm .avg33 kalender2026 (tagNr 2026 3 20) = tagNr 2026 4 7 ∧
    zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 3 20) = tagNr 2026 4 3 ∧
    zugestelltAm .ohne kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    zugestelltAm .avg33 kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 28 ∧
    zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 24 := by
  decide

set_option maxRecDepth 20000 in
/-- **Grenzen beidseitig:** Übergabe am Freitag, 27. November 2026 (Zieltag Freitag, 11. Dezember): alle drei gleich; am Samstag, 28. November: `ohne` gegen `avg33` verschieden; am Sonntag, 29. November: verschieden; am Montag,
    30. November (Zieltag Montag, 14. Dezember): gleich. Feiertag: Übergabe am Montag, 23. November (Zieltag Montag, 7. Dezember) gleich; am Dienstag, 24. November (Zieltag Dienstag, 8. Dezember, Mariä Empfängnis) verschieden;
    am Mittwoch, 25. November (Zieltag Mittwoch, 9. Dezember) gleich. -/
theorem lesarten_grenzen :
    (zugestelltAm .ohne kalender2026 (tagNr 2026 11 27) = zugestelltAm .avg33 kalender2026 (tagNr 2026 11 27) ∧
      zugestelltAm .ohne kalender2026 (tagNr 2026 11 27) = zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 11 27)) ∧
    zugestelltAm .ohne kalender2026 (tagNr 2026 11 28) ≠ zugestelltAm .avg33 kalender2026 (tagNr 2026 11 28) ∧
    zugestelltAm .ohne kalender2026 (tagNr 2026 11 29) ≠ zugestelltAm .avg33 kalender2026 (tagNr 2026 11 29) ∧
    (zugestelltAm .ohne kalender2026 (tagNr 2026 11 30) = zugestelltAm .avg33 kalender2026 (tagNr 2026 11 30) ∧
      zugestelltAm .ohne kalender2026 (tagNr 2026 11 30) = zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 11 30)) ∧
    (zugestelltAm .ohne kalender2026 (tagNr 2026 11 23) = zugestelltAm .avg33 kalender2026 (tagNr 2026 11 23) ∧
      zugestelltAm .ohne kalender2026 (tagNr 2026 11 23) = zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 11 23)) ∧
    zugestelltAm .ohne kalender2026 (tagNr 2026 11 24) ≠ zugestelltAm .avg33 kalender2026 (tagNr 2026 11 24) ∧
    zugestelltAm .ohne kalender2026 (tagNr 2026 11 24) ≠ zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 11 24) ∧
    (zugestelltAm .ohne kalender2026 (tagNr 2026 11 25) = zugestelltAm .avg33 kalender2026 (tagNr 2026 11 25) ∧
      zugestelltAm .ohne kalender2026 (tagNr 2026 11 25) = zugestelltAm .sonntagFeiertag kalender2026 (tagNr 2026 11 25)) := by
  decide

/-- **Befund:** Ist die Übersendung unzulässig, gilt das Dokument nach Abs 1 in keiner Lesart als zugestellt. -/
theorem unzulaessig_nie_zugestellt (v : Verschiebung) (k : Kalender) (l : Lage) (u : Tag)
    (h : uebersendungZulaessig l = false) : uebersendung v k l u = .nichtZugestellt := by
  simp [uebersendung, h]

/-- **Befund:** Ist die Übersendung zulässig, gilt das Dokument am Tag `zugestelltAm`, nie vor dem Übergabetag plus 14 Tage. -/
theorem zugestellt_nie_vor_ablauf (v : Verschiebung) (k : Kalender) (l : Lage) (u t : Tag)
    (h : uebersendung v k l u = .zugestellt t) : u + 14 ≤ t := by
  unfold uebersendung at h
  split at h
  · simp only [Zustellung.zugestellt.injEq] at h
    subst h
    exact nie_frueher v k u
  · cases h

set_option maxRecDepth 20000 in
/-- Nicht-Leerheit der Sätze über die Zustellung: Mit zulässiger Übersendung (Beispiellage) und Übergabe am Sonntag, 29. November 2026, gilt das Dokument ohne Verschiebung am 13. Dezember, mit Verschiebung am
    14. Dezember als zugestellt; bei Zustellungsbevollmächtigtem ist keine Zustellung nach Abs 1 anzunehmen. Alle Ausgänge von `uebersendung` kommen vor (`Zustellung.zugestellt`, `Zustellung.nichtZugestellt`). -/
theorem beispiel_uebersendung :
    uebersendung .ohne kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 13) ∧
    uebersendung .avg33 kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 14) ∧
    uebersendung .sonntagFeiertag kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 14) ∧
    uebersendung .ohne kalender2026 { beispielLage with bevollmaechtigterNamhaft := true } (tagNr 2026 11 29) = .nichtZugestellt := by
  decide

end AustrianLawLean.ZustG.Uebersendung
