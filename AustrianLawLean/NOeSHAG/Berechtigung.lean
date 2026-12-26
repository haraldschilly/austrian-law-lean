import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreich: Wer hat Anspruch auf Sozialhilfe (§§ 4 und 5 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`, LGBl. Nr. 70/2019,
zuletzt geändert durch LGBl. Nr. 3/2026). Dokumentnummern: § 4 (`LNO40083671`, ab 6. Jänner 2026), § 5 (`LNO40077584`, ab 1. April 2026).

Zitate (wörtlich, Auszüge):
* **§ 4 Abs 1 Z 5** (`LNO40083671`): „sind Alleinerziehende jene Personen, die nur mit ihnen gegenüber unterhaltsberechtigten Kindern in einer
  Haushaltsgemeinschaft leben.“
* **§ 5 Abs 1** (`LNO40077584`): „ihren Hauptwohnsitz und ihren tatsächlichen dauernden Aufenthalt in Niederösterreich haben“
* **§ 5 Abs 4 Z 1** (`LNO40077584`): „Personen nach Abs. 2 Z 2 während der ersten drei Monate ihres Aufenthaltes im Inland und auch danach, wenn ihnen in
  den genannten Fällen keine Arbeitnehmer- oder Selbständigeneigenschaft zukommt“
* **§ 5 Abs 4 Z 5** (`LNO40077584`): „zu einer unbedingten Freiheitsstrafe von zumindest sechs Monaten verurteilt wurden, für den Zeitraum der
  Verbüßung ihrer Straftat in einer Anstalt“

## Geltungsbeginn

§ 5 gilt in der hier modellierten Fassung ab 1. April 2026, § 4 ab 6. Jänner 2026; für frühere Tage geben die Funktionen mit Stichtag `none`; `personenkreis` ist ein Baustein von `anspruch`. Davor
schloss § 5 Abs 4 Z 6 (`LNO40063154`) auch ‚Personen, welche nicht vom Personenkreis nach Abs. 2 erfasst sind‘ aus; der VfGH hat die Z 6 (in
der Fassung LGBl. Nr. 69/2022) mit Ablauf des 31. März 2026 als verfassungswidrig aufgehoben, frühere Bestimmungen treten nicht wieder in Kraft
(G 63/2024, kundgemacht mit LGBl. Nr. 43/2025). Für den Anlassfall vor dem VwGH gilt die Aufhebung schon für den Zeitraum ab Dezember 2022, für
andere Sachverhalte vor dem 1. April 2026 ist die Z 6 weiter anzuwenden; diese Tage rechnet das Modell nicht (zur früheren Fassung auch
VwGH Ra 2023/10/0314). Die Übergangsbestimmungen (§ 50) regeln nur den Wechsel vom
NÖ Mindestsicherungsgesetz mit 1. Jänner 2020; §§ 50 und 51 enthalten keine Übergangsregel zu den Novellen 2025 und 2026. Die
Kundmachungen selbst (LGBl. Nr. 43/2025: Aufhebung mit Ablauf des 31. März 2026; Nr. 3/2026: kein Übergangsartikel) sind am 26. Dezember
2026 gelesen.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §5" --gericht Vwgh` (7 Rechtssätze). Beim VfGH heißt die Norm
‚Nö Sozialhilfe-AusführungsG‘ (2 Rechtssätze: G 63/2024 zu § 5 Abs 4 Z 6 und G 172/2021 zum NÖ Grundversorgungsgesetz). Die Rechtssätze ergingen
zu früheren Fassungen; § 5 Abs 1 bis 3 lauten unverändert.
* **VfGH 11. März 2025, G 63/2024** (`ECLI:AT:VFGH:2025:G63.2024`), Volltext gelesen: Ein Ausführungsgesetz darf vom Grundsatzgesetz nicht
  abweichen; nach § 4 Abs 1 SH-GG haben dauerhaft niedergelassene Fremde, die sich seit mindestens fünf Jahren dauerhaft, tatsächlich und
  rechtmäßig im Bundesgebiet aufhalten, Zugang zur Sozialhilfe, auch mit befristetem Titel. Die Z 6 widersprach dem, weil sie die Aufzählung in
  § 5 Abs 2 abschließend machte; ohne sie ist die Aufzählung wieder nur beispielhaft.
* **VwGH 28. April 2022, Ra 2021/10/0042** (`ECLI:AT:VWGH:2022:RA2021100042.L02`): Der Wortlaut lässt offen, ob die Aufzählung in § 5 Abs 2
  abschließend ist; im Sinn des Grundsatzgesetzes ist sie es nicht. Daher gibt `personenkreis` für einen nicht genannten Titel nach fünf Jahren
  `offen`, nicht `nein`. Nach demselben Verfahren (`ECLI:AT:VWGH:2022:RA2021100042.L01`) zählt die Zeit der bloß vorläufigen Aufenthaltsberechtigung
  im Asylverfahren nicht zu den fünf Jahren; `rechtmaessigSeit` meint den Beginn ohne diese Zeit.
* **VwGH 14. Juni 2022, Ra 2021/10/0131** (`ECLI:AT:VWGH:2022:RA2021100131.L02`): zur früheren Rechtslage ohne Legaldefinition: alleinerziehend
  ist, wer nur mit minderjährigen und unterhaltsberechtigten Personen lebt.
* **VwGH 20. April 2023, Ro 2022/10/0012** (`ECLI:AT:VWGH:2023:RO2022100012.J02`): zum Oö. SHAG; befristete Titel, die zusammen die fünf Jahre
  abdecken, können genügen. Die Übertragung auf § 5 Abs 5 NÖ SAG ist eine **Analogie**; `privatrechtlichMoeglich` entscheidet sie nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 5 Abs 4 Z 1 nennt die ersten drei Monate und ‚auch danach‘ die Personen ohne Arbeitnehmer- oder Selbständigeneigenschaft ‚in den genannten
  Fällen‘. Ob Erwerbstätige in den ersten drei Monaten ausgeschlossen sind, lässt sich so oder so lesen; `personenkreis` gibt `offen`.

### Alleinerziehend: die neue Definition nennt Kinder, die frühere Rechtsprechung verlangte minderjährige Personen
**Art:** Novelle

**Wortlaut:** § 4 Abs 1 Z 5 „sind Alleinerziehende jene Personen, die nur mit ihnen gegenüber unterhaltsberechtigten Kindern in einer
Haushaltsgemeinschaft leben.“ (`LNO40083671`)

**Rechtsprechung:** VwGH Ra 2021/10/0131, 14. Juni 2022 (zur Rechtslage vor der Definition): die Person lebt »NUR mit minderjährigen UND ihr gegenüber
unterhaltsberechtigten Personen in einer Haushaltsgemeinschaft« (Materialienzitat im Rechtssatz).

**Modell:** Lebt jemand auch mit einem volljährigen unterhaltsberechtigten Kind, gibt `alleinerziehend` `offen` (`erwachsenes_kind_offen`).

### Daueraufenthalt eines anderen Staates: Das Land nennt keine Wartezeit, das Grundsatzgesetz verlangt fünf Jahre
**Art:** Höchstgericht

**Wortlaut:** § 5 Abs 2 Z 4 lit b „‚Daueraufenthalt-EU‘ eines anderen Mitgliedstaates und einem Aufenthaltstitel gemäß § 49 NAG.“ (`LNO40077584`)

**Rechtsprechung:** VfGH 11. März 2025, G 63/2024 (`ECLI:AT:VFGH:2025:G63.2024`): Die Ausführungsgesetze dürfen dem Grundsatzgesetz nicht
widersprechen; dieses lässt Fremde außerhalb einer zwingenden Gleichstellung erst nach fünf Jahren zu (§ 4 Abs 1 SH-GG, vgl.
`SHGG.Bezugsberechtigung.pruefen`). Die Entscheidung betraf den Ausschluss, nicht diesen Titel.

**Modell:** Mit diesem Titel `ja` erst nach fünf Jahren rechtmäßigen Aufenthalts, davor `offen` (`NOeSHAG.Berechtigung.anderer_staat_vor_fuenf_jahren_offen`).

## Befunde

* Nach der Novelle schließt das Gesetz nicht mehr jede nicht aufgezählte Person aus; wer weder aufgezählt noch ausgeschlossen ist und seit fünf
  Jahren rechtmäßig im Land ist, hat nach der Rechtsprechung nicht von vornherein keinen Anspruch (`sonstiger_titel_nach_fuenf_jahren_offen`);
  ist die Niederlassung dauerhaft, gehört die Person dazu (`sonstiger_titel_niedergelassen_ja`).
* Strafhaft und fehlender Hauptwohnsitz schließen auch bei offenen Fragen aus (`noesag_ausschluss_vor_offen`); Asylverfahren und subsidiärer Schutz
  führen auch bei sicherer Notlage zu keinem Anspruch (`grundversorgung_statt_sozialhilfe`).

## Nicht modelliert

* Die Anhörung der Fremdenbehörde bei Unionsbürgern (§ 5 Abs 3), das Aufenthaltsrecht selbst nach NAG und AsylG.
* @nicht-modelliert 20001239/p4/abs1/satz1: Einleitungssatz der Begriffsbestimmungen.
* @nicht-modelliert 20001239/p4/abs1/z1: Die soziale Notlage selbst (Bedarf nach §§ 14 bis 18 nicht gedeckt) ist Eingabe `notlage`.
* @nicht-modelliert 20001239/p4/abs1/z2: Begriff des Drittstaatsangehörigen, in `Status` vorausgesetzt.
* @nicht-modelliert 20001239/p4/abs1/z3: Begriff der alleinstehenden Person, Eingabe in `Leistungen`.
* @nicht-modelliert 20001239/p4/abs1/z4: Haushaltsgemeinschaft ist eine Tatsachenfrage (Wirtschaftsführung).
* @nicht-modelliert 20001239/p4/abs2: Verweisungen auf Bundesgesetze in bestimmter Fassung.
* @nicht-modelliert 20001239/p5/abs3: Verfahrensschritt ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5 NÖ SAG (Anspruchsberechtigte, Ausschlüsse, Alleinerziehende) | `noesag_ausschluss_vor_offen`, `sonstiger_titel_nach_fuenf_jahren_offen`

namespace AustrianLawLean.NOeSHAG.Berechtigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gilt § 5 in der modellierten Fassung. -/
def seit5 : Datum := ⟨2026, 4, 1⟩

/-- Ab diesem Tag gilt § 4 in der modellierten Fassung. -/
def seit4 : Datum := ⟨2026, 1, 6⟩

/-- Der Aufenthaltsstatus, soweit § 5 Abs 2 und 4 ihn unterscheiden. -/
inductive Status where
  | oesterreich
  /-- Familienangehörige von Österreicherinnen und Österreichern (§ 5 Abs 2 Z 1): mit Aufenthaltstitel „Familienangehöriger“ und
      rechtmäßig im Bundesgebiet seit `rechtmaessigSeit`. -/
  | angehoeriger (titelFamilienangehoeriger : Bool) (rechtmaessigSeit : Datum) (unionsOderVoelkerrecht : Wertung)
  /-- EWR oder Schweiz samt Familienangehörigen (§ 5 Abs 2 Z 2, Abs 4 Z 1). `arbeitnehmerOderSelbstaendig`: ob die Eigenschaft zukommt; `offen`
      etwa für Familienangehörige, die sie nur von einer erwerbstätigen Person ableiten (Unionsrecht, nicht geprüft). -/
  | ewr (arbeitnehmerOderSelbstaendig : Wertung) (einreise : Datum)
      (aufenthaltsrechtBleibt nichtZumBezugEingereist : Wertung)
  | asylberechtigt
  | daueraufenthaltEU
  /-- Daueraufenthalt eines anderen Mitgliedstaats mit Titel nach § 49 NAG; rechtmäßig und tatsächlich im Bundesgebiet seit
      `rechtmaessigSeit`. -/
  | daueraufenthaltAndererStaat (rechtmaessigSeit : Datum)
  | asylwerber
  | subsidiaerSchutzberechtigt
  /-- Sichtvermerksfreier oder sichtvermerkspflichtiger Aufenthalt. -/
  | besuchsaufenthalt
  /-- Ein anderer, in § 5 Abs 2 nicht genannter Aufenthaltstitel; rechtmäßig und tatsächlich im Bundesgebiet seit `seit`.
      `unionsOderVoelkerrecht`: zwingende Verpflichtung zur Gleichstellung (§ 4 Abs 1 SH-GG); `dauerhaftNiedergelassen`: die Niederlassung
      ist dauerhaft (§ 4 Abs 1 SH-GG, VfGH G 63/2024). -/
  | sonstigerTitel (seit : Datum) (unionsOderVoelkerrecht dauerhaftNiedergelassen : Wertung)

/-- § 5 Abs 4 Z 5: Stand einer Strafhaft. -/
structure Haft where
  vorsatz : Bool
  unbedingteMonate : Nat
  inAnstalt : Bool

/-- § 5 Abs 4 Z 5: ausgeschlossen für die Zeit der Verbüßung in einer Anstalt, wenn wegen Vorsatztaten zu zumindest sechs Monaten unbedingt
    verurteilt. @key p5/abs4/z5 -/
def haftAusschluss (h : Haft) : Bool := h.vorsatz && decide (6 ≤ h.unbedingteMonate) && h.inAnstalt

/-- Ist der Tag `t` noch in den ersten drei Monaten des Aufenthalts? Lesart: Die Frist endet mit dem Tag, der dem Einreisetag der Zahl nach
    entspricht (§ 902 Abs 2 ABGB). -/
def inErstenDreiMonaten (einreise t : Datum) : Bool := Datum.le t (einreise.plusMonate 3)

/-- Ist eine Person seit `seit` am Tag `t` fünf Jahre im Land? -/
def fuenfJahre (seit t : Datum) : Bool := Datum.le (seit.plusJahre 5) t

/-- § 5 Abs 1 Z 3 mit Abs 2 und 4 Z 1 bis 4: Gehört die Person am Tag `t` zum anspruchsberechtigten Personenkreis? `offen`, wo der Text
    oder die Rechtsprechung es offenlassen.
    @key p5/abs2 @key p5/abs4/z1 @key p5/abs4/z2 @key p5/abs4/z3 @key p5/abs4/z4 @key p5/abs1/z3 -/
def personenkreis (t : Datum) : Status → Wertung
  | .oesterreich => .ja
  | .angehoeriger titel seit recht =>
    if recht = .ja then .ja else if fuenfJahre seit t then (if titel then .ja else .offen) else recht
  | .ewr erwerb einreise bleibt nichtZweck =>
    -- Z 2: beide Voraussetzungen zusammen (Lesart zum Wort „oder“: erfüllt nur eine, bleibt es offen).
    let weiteres : Wertung :=
      if bleibt = .ja && nichtZweck = .ja then .ja
      else if bleibt = .nein && nichtZweck = .nein then .nein else .offen
    if inErstenDreiMonaten einreise t then
      match erwerb with
      | .nein => .nein
      | _ => Wertung.und .offen weiteres
    else
      let w : Wertung :=
        match erwerb with
        | .ja => weiteres
        | .offen => Wertung.und .offen weiteres
        | .nein => .nein
      -- nach fünf Jahren kann Unionsrecht (Daueraufenthalt, Art 16 RL 2004/38) entgegenstehen
      if fuenfJahre einreise t && w = .nein then .offen else w
  | .asylberechtigt => .ja
  | .daueraufenthaltEU => .ja
  | .daueraufenthaltAndererStaat seit => if fuenfJahre seit t then .ja else .offen
  | .asylwerber => .nein
  | .subsidiaerSchutzberechtigt => .nein
  | .besuchsaufenthalt => .nein
  | .sonstigerTitel seit recht niedergelassen =>
    if fuenfJahre seit t then Wertung.oder recht (Wertung.oder niedergelassen .offen) else recht

/-- Die Tatsachen für den Anspruch nach § 5. -/
structure Person where
  notlage : Wertung
  hauptwohnsitzNOe : Bool
  dauernderAufenthaltNOe : Wertung
  status : Status
  haft : Haft

/-- § 5 Abs 1 und 4: Anspruch am Tag `stichtag`, nur nach den Voraussetzungen des § 5; Einsatz von Einkommen, Vermögen und Arbeitskraft (§§ 6 bis 11)
    sind gesondert zu prüfen. `none` vor dem 1. April 2026.
    @key p5/abs1 @key p5/abs4 -/
def anspruch (stichtag : Datum) (p : Person) : Option Wertung :=
  if Datum.lt stichtag seit5 then none
  else if haftAusschluss p.haft || !p.hauptwohnsitzNOe then some .nein
  else some (Wertung.und p.notlage (Wertung.und p.dauernderAufenthaltNOe (personenkreis stichtag p.status)))

/-- § 5 Abs 5: Befugnis (kein Anspruch), Sozialhilfe auf Grundlage des Privatrechts an Personen mit befristetem Titel zu gewähren.
    @key p5/abs5 -/
def privatrechtlichMoeglich (stichtag : Datum) (befristeterNagTitel rechtmaessigInNOe : Bool) (soziale_haerte keineAndereGrundlage : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag seit5 then none
  else if !befristeterNagTitel || !rechtmaessigInNOe then some .nein
  else some (Wertung.und soziale_haerte keineAndereGrundlage)

/-- Ein weiteres Mitglied der Haushaltsgemeinschaft. -/
structure Mitbewohner where
  kind : Bool
  unterhaltsberechtigt : Bool
  minderjaehrig : Bool

/-- § 4 Abs 1 Z 5: alleinerziehend ist, wer nur mit unterhaltsberechtigten Kindern lebt. Ohne Kind ist niemand alleinerziehend. Sind alle
    minderjährig, `ja`; ist eines volljährig, `offen` (Abschnitt Spannungen).
    @key p4/abs1/z5 -/
def alleinerziehend (stichtag : Datum) (mitbewohner : List Mitbewohner) : Option Wertung :=
  if Datum.lt stichtag seit4 then none
  else if mitbewohner.isEmpty || !mitbewohner.all (fun m => m.kind && m.unterhaltsberechtigt) then some .nein
  else if mitbewohner.all (·.minderjaehrig) then some .ja else some .offen

/-! ## Beispiele und Sätze -/

private def keineHaft : Haft := ⟨false, 0, false⟩

private def muster (s : Status) : Person := ⟨.ja, true, .ja, s, keineHaft⟩

/-- Die Grenzen der Haft: fünf Monate, Fahrlässigkeit und Entlassung schließen nicht aus. -/
example : haftAusschluss ⟨true, 6, true⟩ = true ∧ haftAusschluss ⟨true, 5, true⟩ = false ∧
    haftAusschluss ⟨false, 24, true⟩ = false ∧ haftAusschluss ⟨true, 24, false⟩ = false := by decide

/-- Der Stichtag: Am 31. März 2026 rechnet das Modell nicht. -/
example : anspruch ⟨2026, 3, 31⟩ (muster .oesterreich) = none ∧ anspruch ⟨2026, 4, 1⟩ (muster .oesterreich) = some .ja := by decide +kernel

/-- Familienangehörige: am Tag vor dem fünften Jahrestag `nein`, am Jahrestag `ja`, ohne Titel `offen`. -/
example : personenkreis ⟨2026, 6, 30⟩ (.angehoeriger true ⟨2021, 7, 1⟩ .nein) = .nein ∧
    personenkreis ⟨2026, 7, 1⟩ (.angehoeriger true ⟨2021, 7, 1⟩ .nein) = .ja ∧
    personenkreis ⟨2026, 7, 1⟩ (.angehoeriger false ⟨2021, 7, 1⟩ .nein) = .offen ∧
    personenkreis ⟨2026, 6, 30⟩ (.angehoeriger true ⟨2021, 7, 1⟩ .ja) = .ja ∧
    personenkreis ⟨2026, 6, 30⟩ (.angehoeriger false ⟨2021, 7, 1⟩ .offen) = .offen := by decide +kernel

/-- Unionsbürger ohne Arbeit: in den ersten drei Monaten und danach kein Anspruch, mit Arbeit nach den drei Monaten ja. -/
example : personenkreis ⟨2026, 7, 1⟩ (.ewr .nein ⟨2026, 4, 1⟩ .ja .ja) = .nein ∧
    personenkreis ⟨2026, 7, 2⟩ (.ewr .nein ⟨2026, 4, 1⟩ .ja .ja) = .nein ∧
    personenkreis ⟨2026, 7, 1⟩ (.ewr .ja ⟨2026, 4, 1⟩ .ja .ja) = .offen ∧
    personenkreis ⟨2026, 7, 2⟩ (.ewr .ja ⟨2026, 4, 1⟩ .ja .ja) = .ja ∧
    personenkreis ⟨2026, 7, 2⟩ (.ewr .ja ⟨2026, 4, 1⟩ .ja .nein) = .offen ∧
    personenkreis ⟨2026, 7, 2⟩ (.ewr .ja ⟨2026, 4, 1⟩ .nein .nein) = .nein ∧
    personenkreis ⟨2031, 4, 1⟩ (.ewr .nein ⟨2026, 4, 1⟩ .ja .ja) = .offen ∧
    personenkreis ⟨2026, 7, 1⟩ (.ewr .offen ⟨2026, 4, 1⟩ .ja .ja) = .offen ∧
    personenkreis ⟨2026, 7, 2⟩ (.ewr .offen ⟨2026, 4, 1⟩ .ja .ja) = .offen ∧
    personenkreis ⟨2026, 7, 2⟩ (.ewr .offen ⟨2026, 4, 1⟩ .nein .nein) = .nein ∧
    personenkreis ⟨2031, 4, 2⟩ (.ewr .ja ⟨2026, 4, 1⟩ .nein .nein) = .offen := by decide +kernel

/-- Alle übrigen Status: Asylberechtigte und Daueraufenthalt ja; Asylverfahren, subsidiärer Schutz und Besuch nein. -/
example : personenkreis ⟨2026, 7, 1⟩ .asylberechtigt = .ja ∧ personenkreis ⟨2026, 7, 1⟩ .daueraufenthaltEU = .ja ∧
    personenkreis ⟨2026, 7, 1⟩ .asylwerber = .nein ∧
    personenkreis ⟨2026, 7, 1⟩ .subsidiaerSchutzberechtigt = .nein ∧ personenkreis ⟨2026, 7, 1⟩ .besuchsaufenthalt = .nein := by
  decide +kernel

/-- **Befund (Ra 2021/10/0042):** Ein nicht genannter Titel ist nach fünf Jahren nicht ausgeschlossen, sondern `offen`; davor entscheidet
    eine zwingende Verpflichtung. -/
theorem sonstiger_titel_nach_fuenf_jahren_offen (t seit : Datum) (recht n : Wertung) (h : fuenfJahre seit t = true) (hr : recht ≠ .ja)
    (hn : n ≠ .ja) : personenkreis t (.sonstigerTitel seit recht n) = .offen := by
  cases recht <;> cases n <;> simp_all [personenkreis, Wertung.oder]

example : personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2020, 1, 1⟩ .offen .nein) = .offen :=
  sonstiger_titel_nach_fuenf_jahren_offen _ _ _ _ (by decide +kernel) (by decide) (by decide)

/-- **Befund (VfGH G 63/2024):** Ist die Niederlassung dauerhaft und dauert der Aufenthalt fünf Jahre, gehört die Person dazu; vor den
    fünf Jahren genügt die Niederlassung nicht. -/
theorem sonstiger_titel_niedergelassen_ja (t seit : Datum) (recht : Wertung) (h : fuenfJahre seit t = true) :
    personenkreis t (.sonstigerTitel seit recht .ja) = .ja := by
  cases recht <;> simp [personenkreis, h, Wertung.oder]

example : personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2021, 7, 1⟩ .nein .ja) = .ja ∧
    personenkreis ⟨2026, 6, 30⟩ (.sonstigerTitel ⟨2021, 7, 1⟩ .nein .ja) = .nein ∧
    personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2021, 7, 1⟩ .nein .nein) = .offen := by decide +kernel

/-- Der Daueraufenthalt eines anderen Staates: am Tag vor dem fünften Jahrestag offen, ab dem Jahrestag `ja`. -/
theorem anderer_staat_vor_fuenf_jahren_offen :
    personenkreis ⟨2026, 6, 30⟩ (.daueraufenthaltAndererStaat ⟨2021, 7, 1⟩) = .offen ∧
    personenkreis ⟨2026, 7, 1⟩ (.daueraufenthaltAndererStaat ⟨2021, 7, 1⟩) = .ja := by decide +kernel

/-- Eine feststehende zwingende Gleichstellung gilt ohne Wartefrist, vor wie nach fünf Jahren. -/
example : personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2025, 1, 1⟩ .ja .offen) = .ja ∧
    personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2020, 1, 1⟩ .ja .offen) = .ja ∧
    personenkreis ⟨2026, 7, 1⟩ (.angehoeriger false ⟨2020, 1, 1⟩ .ja) = .ja := by decide +kernel

/-- **Befund:** Wer in Strafhaft nach § 5 Abs 4 Z 5 ist oder keinen Hauptwohnsitz in Niederösterreich hat, hat keinen Anspruch, gleich
    wie die offenen Fragen (Notlage, Aufenthalt, Status) ausgehen. -/
theorem noesag_ausschluss_vor_offen (t : Datum) (p : Person) (ht : Datum.lt t seit5 = false)
    (h : haftAusschluss p.haft = true ∨ p.hauptwohnsitzNOe = false) : anspruch t p = some .nein := by
  rcases h with h | h <;> simp [anspruch, ht, h]

/-- Anwendung: offene Notlage, kein Hauptwohnsitz. -/
example : anspruch ⟨2026, 7, 1⟩ ⟨.offen, false, .offen, .oesterreich, keineHaft⟩ = some .nein :=
  noesag_ausschluss_vor_offen _ _ (by decide +kernel) (Or.inr rfl)

/-- **Befund:** Subsidiär Schutzberechtigte und Asylwerber haben nie einen Anspruch, auch bei sicherer Notlage. -/
theorem grundversorgung_statt_sozialhilfe (t : Datum) (p : Person) (ht : Datum.lt t seit5 = false)
    (h : p.status = .asylwerber ∨ p.status = .subsidiaerSchutzberechtigt) :
    anspruch t p = some .nein := by
  unfold anspruch
  rcases h with h | h <;> cases p.notlage <;> cases p.dauernderAufenthaltNOe <;> simp [ht, h, personenkreis, Wertung.und]

example : anspruch ⟨2026, 7, 1⟩ (muster .subsidiaerSchutzberechtigt) = some .nein :=
  grundversorgung_statt_sozialhilfe _ _ (by decide +kernel) (Or.inr rfl)

/-- Die Privatrechtsschiene des Abs 5 mit allen Ausgängen. -/
example : privatrechtlichMoeglich ⟨2026, 3, 31⟩ true true .ja .ja = none ∧
    privatrechtlichMoeglich ⟨2026, 7, 1⟩ false true .ja .ja = some .nein ∧
    privatrechtlichMoeglich ⟨2026, 7, 1⟩ true false .ja .ja = some .nein ∧
    privatrechtlichMoeglich ⟨2026, 7, 1⟩ true true .ja .ja = some .ja ∧
    privatrechtlichMoeglich ⟨2026, 7, 1⟩ true true .offen .ja = some .offen ∧
    privatrechtlichMoeglich ⟨2026, 7, 1⟩ true true .offen .nein = some .nein := by decide +kernel

private def kleinkind : Mitbewohner := ⟨true, true, true⟩
private def erwachsenesKind : Mitbewohner := ⟨true, true, false⟩
private def partner : Mitbewohner := ⟨false, false, false⟩

/-- **Befund (Spannung):** Lebt ein volljähriges unterhaltsberechtigtes Kind im Haushalt, ist die Antwort offen. -/
theorem erwachsenes_kind_offen (t : Datum) (ht : Datum.lt t seit4 = false) :
    alleinerziehend t [kleinkind, erwachsenesKind] = some .offen := by
  simp [alleinerziehend, ht, kleinkind, erwachsenesKind]

example : alleinerziehend ⟨2026, 7, 1⟩ [kleinkind, erwachsenesKind] = some .offen ∧
    alleinerziehend ⟨2026, 7, 1⟩ [kleinkind] = some .ja ∧
    alleinerziehend ⟨2026, 7, 1⟩ [kleinkind, partner] = some .nein ∧
    alleinerziehend ⟨2026, 7, 1⟩ [] = some .nein ∧
    alleinerziehend ⟨2026, 1, 5⟩ [kleinkind] = none := by decide +kernel

end AustrianLawLean.NOeSHAG.Berechtigung
