import AustrianLawLean.GOGNR.Minderheitsrechte
import AustrianLawLean.Grundlagen.Datum

/-!
# Fristen im Nationalrat: Ausschüsse, Berichte, Tagungen, Verhandlung (§§ 24, 26, 33, 44, 46, 107 GOG-NR)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Geschäftsordnungsgesetz 1975 (GOG-NR, Gesetzesnummer 10000576): § 24
(`NOR12017123`), § 26 (`NOR40166714`), § 33 (`NOR40166723`), § 44 (`NOR12015923`), § 46 (`NOR12015924`), § 107 (`NOR40223641`).
Für alle sechs Bestimmungen liefert die Abfrage mit dem Fassungsdatum 1. Jänner 2028 dieselbe Dokumentnummer: **Eine Fassung ab
2027 ist im RIS nicht kundgemacht.**

Zitate:
* **§ 24 Abs 2 GOG-NR:** „Die Vorberatung eines Volksbegehrens hat innerhalb eines Monates nach Zuweisung an den Ausschuß zu beginnen. Nach weiteren vier Monaten ist dem Nationalrat jedenfalls ein Bericht zu erstatten.“
* **§ 26 Abs 7 GOG-NR:** „Hat ein Ausschuß die Vorberatung eines Selbständigen Antrages von Abgeordneten nicht binnen sechs Monaten nach Zuweisung der Vorlage begonnen, so kann vom Antragsteller bzw. von den Antragstellern verlangt werden, daß die Vorberatung innerhalb von acht Wochen nach der Übergabe des Verlangens aufgenommen wird.“
* **§ 26 Abs 8 GOG-NR:** „Darüber hinaus können der Antragsteller bzw. die Antragsteller eines Selbständigen Antrages verlangen, daß der Ausschuß, dem der Antrag zugewiesen worden ist, ein Jahr nach Zuweisung der Vorlage dem Nationalrat Bericht zu erstatten hat. Ein solches Verlangen muß innerhalb von sechs Monaten nach Zuweisung überreicht und insgesamt von fünf Abgeordneten – den Antragsteller bzw. die Antragsteller eingerechnet – unterstützt werden, wobei kein Abgeordneter mehr als zwei solcher Verlangen pro Jahr unterstützen darf.“
* **§ 33 Abs 6 GOG-NR:** „Der Geschäftsordnungsausschuss hat binnen vier Wochen nach Zuweisung eines Antrags bzw. eines Verlangens auf Einsetzung eines Untersuchungsausschusses die Beratung darüber aufzunehmen und innerhalb weiterer vier Wochen dem Nationalrat Bericht zu erstatten.“
* **§ 44 Abs 1 und 2 GOG-NR:** „Die Verhandlung eines von einem Ausschuß vorzuberatenden Gegenstandes im Nationalrat darf in der Regel nicht vor Ablauf von 24 Stunden nach erfolgter Verteilung des Ausschußberichtes stattfinden. (2) Nur auf Grund eines Vorschlages des Präsidenten und des darüber mit Zweidrittelmehrheit gefaßten Beschlusses des Nationalrates kann von der Vervielfältigung des Ausschußberichtes oder von der 24stündigen Frist abgesehen werden.“
* **§ 46 Abs 2 Satz 2 GOG-NR:** „Wenn es die Bundesregierung oder mindestens ein Drittel der Abgeordneten oder der Bundesrat verlangt, ist der Bundespräsident verpflichtet, den Nationalrat zu einer außerordentlichen Tagung einzuberufen, und zwar so, daß der Nationalrat spätestens binnen zwei Wochen nach Eintreffen des Verlangens beim Bundespräsidenten zusammentritt.“
* **§ 46 Abs 6 Satz 1 und Abs 7 GOG-NR:** „Der Präsident ist innerhalb einer Tagung verpflichtet, eine Sitzung einzuberufen, und zwar so, daß der Nationalrat innerhalb von acht Tagen – Samstage, Sonn- und Feiertage nicht eingerechnet – zusammentritt, wenn dies unter Angabe eines Themas 20 Abgeordnete verlangen, wobei jeder Abgeordnete ein solches Verlangen nur einmal im Jahr unterstützen darf. […] (7) Der Präsident ist innerhalb einer Tagung verpflichtet, eine Sitzung innerhalb derselben Frist wie in Abs. 6 einzuberufen, wenn dies von einem Drittel der Abgeordneten oder der Bundesregierung verlangt wird.“
* **§ 107 GOG-NR:** „In den Fällen der §§ 2 Abs. 1 Z 2, 10 Abs. 4, 24 Abs. 2, 26 Abs. 7, 28b Abs. 1, 32e Abs. 4, 69 Abs. 4, 79 Abs. 3 und 92 Abs. 2 wird der Lauf der jeweiligen Frist durch die tagungsfreie Zeit gehemmt. Dasselbe gilt für den Fall des § 7 Abs. 1 des Unvereinbarkeits- und Transparenz-Gesetzes.“

Das GOG-NR ordnet keine allgemeine Fristenrechnung an (kein Verweis auf § 32 AVG oder die ZPO). Das Modell rechnet Monate und Jahre nach der Klemmregel (`Grundlagen.Datum.plusMonate`, § 902 Abs 2 ABGB sinngemäß), Wochen als sieben Tage und zählt den Tag der Zuweisung oder Übergabe nicht mit. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "GOG-NR §26" --gericht Vfgh`, `"GOG-NR §44"`, `"GOG-NR §46"` (alle beim VfGH, je 0 Treffer; zu § 33 GOG-NR siehe `GOGNR/Minderheitsrechte.lean`). Keine Rechtsprechung zu den Fristen.

## Befunde

* **Ein Verlangen nach § 26 Abs 7 ist erst am Tag nach Ablauf von sechs Monaten möglich (`vorberatung_verlangen_grenze`):** Wurde der Antrag am 10. Jänner 2027 zugewiesen und hat der Ausschuss bis zum 10. Juli 2027 nicht begonnen, kann ab 11. Juli verlangt werden; die acht Wochen laufen ab der Übergabe und werden in der Lesart des Modells ebenfalls durch die tagungsfreie Zeit gehemmt (`vorberatung_frist_acht_wochen`: Übergabe am 20. Juli 2027, Ende am 14. September 2027 ohne und am 9. November 2027 mit Sommerpause). Dazwischen steht die tagungsfreie Zeit (§ 107), die die sechs Monate hemmt (`hemmung_verlaengert`): Im Beispielfall mit Zuweisung am 12. Juni 2027 und der Sommerpause als tagungsfreier Zeit endet die Frist nicht am 12. Dezember 2027, sondern am 11. Februar 2028.
* **Das Verlangen nach § 26 Abs 8 muss innerhalb von sechs Monaten nach Zuweisung überreicht sein (`berichtsverlangen_grenze`):** Überreichung am 10. Juli 2027 nach Zuweisung am 10. Jänner 2027 noch rechtzeitig, am 11. Juli nicht mehr; der Bericht ist ein Jahr nach der Zuweisung fällig (`bericht_ein_jahr`). Kein Abgeordneter darf mehr als zwei solcher Verlangen im Jahr unterstützen: mit zwei Unterstützungen im Jahr zulässig, mit der dritten nicht (`berichtsverlangen_zaehlung`).
* **Volksbegehren (`volksbegehren_fristen`):** Die Vorberatung beginnt spätestens einen Monat nach Zuweisung, ein Bericht ist „nach weiteren vier Monaten“ fällig. Die vier Monate werden ebenfalls durch die tagungsfreie Zeit gehemmt (Lesart, `volksbegehren_bericht_hemmung`). Die Lesart des Modells zählt die vier Monate ab dem Ende der ersten Frist (nicht ab dem tatsächlichen Beginn der Beratung); gerechnet in zwei Schritten kann das Ende vom Ende einer Gesamtfrist von fünf Monaten abweichen (`zweistufig_gegen_fuenf_monate`: Zuweisung am 31. Jänner).
* **Untersuchungsausschuss (`untersuchungsausschuss_fristen`):** Der Geschäftsordnungsausschuss nimmt die Beratung binnen vier Wochen auf und berichtet innerhalb weiterer vier Wochen (Lesart: gerechnet ab dem Ende der ersten Frist, insgesamt 56 Tage ab Zuweisung).
* **Die 24 Stunden vor der Verhandlung (`vierundzwanzig_stunden_grenze`):** Ein Ausschussbericht, der am 1. Dezember 2027 um 10:00 Uhr verteilt wurde, darf am 2. Dezember um 10:00 Uhr verhandelt werden, um 09:59 Uhr nicht; mit dem Beschluss mit Zweidrittelmehrheit auf Vorschlag des Präsidenten gilt die Frist nicht.
* **Zwei Wochen, acht Tage (`ausserordentliche_tagung_zwei_wochen`, `sitzung_acht_werktage`):** Der Nationalrat tritt auf Verlangen zu einer außerordentlichen Tagung spätestens am 14. Tag nach Eintreffen beim Bundespräsidenten zusammen; die Sitzung nach § 46 Abs 6 oder 7 spätestens am achten Tag, wobei Samstage, Sonn- und Feiertage nicht eingerechnet werden (Parameter `feiertag`).

**Annahmen und Lesarten:** (1) Der Tag der Zuweisung, der Übergabe oder des Eintreffens zählt nicht mit; ein Fristende ist der Tag gleicher Benennung, der noch zur Frist gehört (Lesart; das GOG-NR sagt es nicht). (2) **§ 107:** Die „tagungsfreie Zeit“ ist ein Parameter (`tagungsfrei : Datum → Bool`); die Tagung dauert nach § 46 Abs 1 vom 15. September bis „nicht länger als bis zum 15. Juli“, ihr Ende wird aber vom Nationalrat beschlossen (§ 46 Abs 3), das Modell kennt daher keine feste Sommerpause. Gehemmt heißt: Die Tage der tagungsfreien Zeit zählen nicht mit (Lesart); `endeMitHemmung` zählt dazu nur die Tage außerhalb der tagungsfreien Zeit (der n-te Tag, der nicht tagungsfrei ist; bei beliebig vielen getrennten tagungsfreien Zeiten richtig, bis zu 800 Schritte). Eine Hemmung gilt nur für die in § 107 genannten Fristen: von diesem Modul die Fristen nach § 24 Abs 2 und § 26 Abs 7, nicht die nach § 26 Abs 8, § 33 Abs 6, § 44 Abs 1 und § 46. § 107 nennt die Absätze („In den Fällen der §§ … 24 Abs. 2, 26 Abs. 7 …“, „der jeweiligen Frist“); **Lesart:** Das erfasst jede Frist dieser Absätze, in § 26 Abs 7 also die sechs Monate bis zum Verlangen (`endeMitHemmung`) und die acht Wochen bis zur Aufnahme der Vorberatung (`vorberatungSpaetestensGehemmt`), in § 24 Abs 2 den Monat bis zum Beginn der Vorberatung und die weiteren vier Monate bis zum Bericht (`volksbegehrenBerichtGehemmt`). Die Fristen ohne Hemmung (`vorberatungSpaetestens`, `volksbegehrenBerichtSpaetestens`) sind die Rechnung ohne § 107; eine Rechtsprechung dazu gibt es nicht. (3) **§ 24 Abs 2:** „nach weiteren vier Monaten“ ab dem Ende der ersten Frist (siehe oben). (4) **§ 44 Abs 1:** 24 Stunden sind 24 Stunden; die Uhrzeit der Verteilung steht in Minuten seit Mitternacht. (5) Feiertage sind ein Parameter (die gesetzlichen Feiertage regelt das Arbeitsruhegesetz, siehe `ARG`); das Modell bringt für das Beispiel zwei Feiertage mit.

## Nicht modelliert

* Die weiteren Fristen des GOG-NR (§ 28b, § 32e Abs 4, § 69 Abs 4, § 79 Abs 3, § 92 Abs 2: siehe `GOGNR/Anfragen.lean` für die Frist des § 92 Abs 2 und `GOGNR/Gesetzgebungsverfahren.lean` für § 69), die Fristen der VO-UA (Untersuchungsausschüsse selbst) und § 107 zweiter Satz (§ 7 Abs 1 Unvereinbarkeits- und Transparenz-Gesetz).
* Die Fristsetzung nach § 43 selbst (der Nationalrat legt die Frist durch Beschluss fest; die Länge ist ein Parameter der Beschlussfassung, nicht des Gesetzes) und die Fristen für die Verteilung von Vorlagen.
* Was geschieht, wenn der Ausschuss die Frist versäumt (§ 44 Abs 3: Verhandlung in der dem Fristablauf nachfolgenden Sitzung): hier nur als Hinweis; die Sitzungstermine sind nicht modelliert.
* Die Zählung der Sitzungswoche und Samstage vor der Jahreszahl 2000 (die Tageszählung des Moduls `Grundlagen.Datum` beginnt im Jahr 2000).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.Fristen

open Grundlagen

/-! ## Rechnen mit Tagen -/

/-- Der Tag, an dem von `d` aus (ohne `d`) `rest` Tage gezählt sind, die nicht in `frei` (der tagungsfreien Zeit,
    § 107) liegen; `fuel` begrenzt die Zahl der Schritte (800 reichen für Fristen bis zu einem Jahr samt einer langen
    tagungsfreien Zeit). Bei `rest = 0` ist das Ende `d` selbst. -/
def zaehleBis (frei : Datum → Bool) (d : Datum) (rest : Nat) : Nat → Datum
  | 0 => d
  | f + 1 =>
    if rest = 0 then d
    else
      let d' := Datum.folgetag d
      if frei d' then zaehleBis frei d' rest f else zaehleBis frei d' (rest - 1) f

/-- Ende einer Frist nach Monaten ab `start` mit der Hemmung des § 107: Die Frist ohne Hemmung hat `Datum.toTag e - Datum.toTag start`
    Tage (`e` ist `plusMonate start monate`); gezählt werden nur Tage außerhalb der tagungsfreien Zeit (`frei`). -/
def endeMitHemmung (frei : Datum → Bool) (start : Datum) (monate : Nat) : Datum :=
  zaehleBis frei start (Datum.toTag (Datum.plusMonate start monate) - Datum.toTag start) 800

/-- Ende einer Frist von `tage` Tagen ab `start` mit der Hemmung des § 107 (nur Tage außerhalb der tagungsfreien Zeit `frei` zählen). -/
def endeTageMitHemmung (frei : Datum → Bool) (start : Datum) (tage : Nat) : Datum := zaehleBis frei start tage 800

/-- Beispiel einer tagungsfreien Zeit: vom 16. Juli bis 14. September (Parameter, keine Gesetzesregel). -/
def sommerpause (d : Datum) : Bool :=
  (d.monat == 7 && 16 ≤ d.tag) || d.monat == 8 || (d.monat == 9 && d.tag < 15)

/-- Ohne tagungsfreie Zeit ist das Ende die Monatsfrist (Beispiele mit Klemmregel am Monatsende). -/
theorem ohne_tagungsfreie_zeit :
    endeMitHemmung (fun _ => false) ⟨2027, 1, 10⟩ 6 = ⟨2027, 7, 10⟩ ∧
    endeMitHemmung (fun _ => false) ⟨2027, 8, 31⟩ 6 = ⟨2028, 2, 29⟩ ∧
    endeMitHemmung (fun _ => false) ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 28⟩ := by
  decide +kernel

/-- Mit der Sommerpause als tagungsfreier Zeit wird die Sechsmonatsfrist einer Zuweisung am 12. Juni 2027 um die Tage vom
    16. Juli bis 14. September (61 Tage) hinausgeschoben: das Ende liegt am 11. Februar 2028 statt am 12. Dezember 2027
    (ausgewiesen: Rechenbeispiel). -/
theorem hemmung_verlaengert :
    endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 6 = ⟨2028, 2, 11⟩ ∧
    Datum.plusMonate ⟨2027, 6, 12⟩ 6 = ⟨2027, 12, 12⟩ := by
  decide +kernel

/-- Beginnt die Frist erst in der tagungsfreien Zeit, läuft sie bis zum Ende der Pause nicht: Eine Monatsfrist ab
    20. Juli 2027 (31 Tage) endet nicht am 20. August, sondern am 15. Oktober 2027: Gezählt wird erst ab dem 15. September. -/
theorem hemmung_in_der_pause :
    endeMitHemmung sommerpause ⟨2027, 7, 20⟩ 1 = ⟨2027, 10, 15⟩ := by
  decide +kernel

/-! ## Vorberatung und Bericht (§ 26 Abs 7 und 8) -/

/-- § 26 Abs 7: Der Antragsteller kann verlangen, dass die Vorberatung innerhalb von acht Wochen aufgenommen wird, wenn der
    Ausschuss sie nicht binnen sechs Monaten nach Zuweisung begonnen hat. Das Verlangen ist möglich, wenn die
    Vorberatung bis zum Ende der Sechsmonatsfrist (`plusMonate zuweisung 6`, mit Hemmung nach § 107 über `frei`, `endeMitHemmung`) nicht
    begonnen hat (`beginn = none` oder nach dem Ende) und `heute` nach dem Ende liegt. -/
def vorberatungVerlangbar (frei : Datum → Bool) (zuweisung heute : Datum) (beginn : Option Datum) : Bool :=
  let ende := endeMitHemmung frei zuweisung 6
  Datum.lt ende heute &&
    match beginn with
    | none => true
    | some b => Datum.lt ende b

/-- § 26 Abs 7: Ende der Frist von acht Wochen nach der Übergabe des Verlangens (56 Tage; der Tag der Übergabe zählt
    nicht, das Ende fällt auf denselben Wochentag). -/
def vorberatungSpaetestens (uebergabe : Datum) : Datum := Datum.plusTage uebergabe 56

/-- Zuweisung am 10. Jänner 2027 (ohne tagungsfreie Zeit, der Parameter `frei` ist überall `false`): Am 10. Juli 2027
    kann noch nicht verlangt werden (das Ende der Sechsmonatsfrist), am 11. Juli 2027 schon; hat der Ausschuss am
    10. Juli begonnen, nicht mehr. -/
theorem vorberatung_verlangen_grenze :
    vorberatungVerlangbar (fun _ => false) ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ none = false ∧
    vorberatungVerlangbar (fun _ => false) ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ none = true ∧
    vorberatungVerlangbar (fun _ => false) ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ (some ⟨2027, 7, 10⟩) = false ∧
    vorberatungVerlangbar (fun _ => false) ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ (some ⟨2027, 7, 11⟩) = true := by
  decide +kernel

/-- § 26 Abs 7 mit § 107 (Lesart, siehe Kopf): Die acht Wochen (56 Tage) nach der Übergabe laufen nicht in der tagungsfreien Zeit. -/
def vorberatungSpaetestensGehemmt (frei : Datum → Bool) (uebergabe : Datum) : Datum := endeTageMitHemmung frei uebergabe 56

/-- Übergabe am 20. Juli 2027: Ohne Hemmung muss die Vorberatung spätestens am 14. September 2027 aufgenommen werden (acht Wochen,
    ein Dienstag wie der Tag der Übergabe). Mit der Sommerpause als tagungsfreier Zeit (16. Juli bis 14. September, Parameter) zählen die
    56 Tage erst ab dem 15. September: das Ende ist der 9. November 2027. -/
theorem vorberatung_frist_acht_wochen :
    vorberatungSpaetestens ⟨2027, 7, 20⟩ = ⟨2027, 9, 14⟩ ∧
    vorberatungSpaetestensGehemmt sommerpause ⟨2027, 7, 20⟩ = ⟨2027, 11, 9⟩ ∧
    vorberatungSpaetestensGehemmt (fun _ => false) ⟨2027, 7, 20⟩ = ⟨2027, 9, 14⟩ := by
  decide +kernel

/-- § 26 Abs 8: Ein Verlangen auf Bericht nach einem Jahr muss innerhalb von sechs Monaten nach Zuweisung überreicht
    sein (Tag gleicher Benennung noch rechtzeitig), von fünf Abgeordneten einschließlich der Antragsteller unterstützt
    werden (`Minderheitsrechte.Recht.selbstaendigerAntrag` hat dieselbe Zahl) und kein Unterstützer darf im Jahr mehr
    als zwei solcher Verlangen unterstützen (`hoechstBisher`: die größte Zahl solcher Verlangen, die einer der Unterstützer im Jahr
    schon unterstützt hat; mit dem neuen Verlangen darf keiner über zwei kommen, also `hoechstBisher < 2`). -/
def berichtsverlangenZulaessig (zuweisung ueberreicht : Datum) (unterstuetzer : Nat) (hoechstBisher : Nat) : Bool :=
  Datum.le ueberreicht (Datum.plusMonate zuweisung 6) && decide (5 ≤ unterstuetzer) && decide (hoechstBisher < 2)

/-- Grenzen: Überreichung am 10. Juli 2027 (Zuweisung am 10. Jänner 2027) rechtzeitig, am 11. Juli nicht. -/
theorem berichtsverlangen_grenze :
    berichtsverlangenZulaessig ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ 5 0 = true ∧
    berichtsverlangenZulaessig ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ 5 0 = false := by
  decide

/-- Fünf Unterstützer genügen, vier nicht; wer schon zwei Verlangen im Jahr unterstützt hat, darf kein drittes
    unterstützen, mit einem bisherigen Verlangen ist das zweite zulässig. -/
theorem berichtsverlangen_zaehlung :
    berichtsverlangenZulaessig ⟨2027, 1, 10⟩ ⟨2027, 3, 1⟩ 5 1 = true ∧
    berichtsverlangenZulaessig ⟨2027, 1, 10⟩ ⟨2027, 3, 1⟩ 4 0 = false ∧
    berichtsverlangenZulaessig ⟨2027, 1, 10⟩ ⟨2027, 3, 1⟩ 5 2 = false := by
  decide

/-- § 26 Abs 8: Der Bericht ist ein Jahr nach der Zuweisung fällig (Tag gleicher Benennung, Klemmregel). -/
def berichtFaellig (zuweisung : Datum) : Datum := Datum.plusJahre zuweisung 1

/-- Zuweisung am 10. Jänner 2027: Bericht am 10. Jänner 2028; Zuweisung am 29. Februar 2028: Bericht am 28. Februar 2029. -/
theorem bericht_ein_jahr :
    berichtFaellig ⟨2027, 1, 10⟩ = ⟨2028, 1, 10⟩ ∧ berichtFaellig ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ := by
  decide

/-! ## Volksbegehren (§ 24 Abs 2) -/

/-- § 24 Abs 2 Satz 1: Spätester Beginn der Vorberatung eines Volksbegehrens: ein Monat nach Zuweisung. -/
def volksbegehrenBeginnSpaetestens (zuweisung : Datum) : Datum := Datum.plusMonate zuweisung 1

/-- § 24 Abs 2 Satz 2: Bericht „nach weiteren vier Monaten“: Lesart des Modells: vier Monate ab dem Ende der ersten
    Frist (zweistufig). -/
def volksbegehrenBerichtSpaetestens (zuweisung : Datum) : Datum :=
  Datum.plusMonate (volksbegehrenBeginnSpaetestens zuweisung) 4

/-- Zuweisung am 15. März 2027: Beginn bis 15. April 2027, Bericht bis 15. August 2027. -/
theorem volksbegehren_fristen :
    volksbegehrenBeginnSpaetestens ⟨2027, 3, 15⟩ = ⟨2027, 4, 15⟩ ∧
    volksbegehrenBerichtSpaetestens ⟨2027, 3, 15⟩ = ⟨2027, 8, 15⟩ := by
  decide

/-- Zuweisung am 31. Jänner 2027: Beginn bis 28. Februar, Bericht bis 28. Juni 2027 (zweistufig, Klemmregel); eine
    Gesamtfrist von fünf Monaten ab Zuweisung ergäbe den 30. Juni 2027. Der Wortlaut „nach weiteren vier Monaten“ lässt
    beides zu, die Abweichung beträgt höchstens zwei Tage (Lesart). -/
theorem zweistufig_gegen_fuenf_monate :
    volksbegehrenBerichtSpaetestens ⟨2027, 1, 31⟩ = ⟨2027, 6, 28⟩ ∧ Datum.plusMonate ⟨2027, 1, 31⟩ 5 = ⟨2027, 6, 30⟩ := by
  decide

/-- § 24 Abs 2 mit § 107: Der Beginn der Vorberatung spätestens einen Monat nach Zuweisung, wobei die tagungsfreie Zeit
    die Frist hemmt. -/
def volksbegehrenBeginnGehemmt (frei : Datum → Bool) (zuweisung : Datum) : Datum := endeMitHemmung frei zuweisung 1

/-- § 24 Abs 2 Satz 2 mit § 107 (Lesart, siehe Kopf): Bericht „nach weiteren vier Monaten“, gerechnet ab dem (gehemmten) Ende der ersten
    Frist; auch diese vier Monate laufen nicht in der tagungsfreien Zeit. -/
def volksbegehrenBerichtGehemmt (frei : Datum → Bool) (zuweisung : Datum) : Datum :=
  endeMitHemmung frei (volksbegehrenBeginnGehemmt frei zuweisung) 4

/-- Zuweisung am 10. Juli 2027 (Sommerpause als tagungsfreie Zeit): Die Frist endet nicht am 10. August, sondern am
    10. Oktober 2027: Fünf Tage zählen vor der Pause (11. bis 15. Juli), die übrigen 26 ab dem 15. September; ohne
    tagungsfreie Zeit endet sie am 10. August 2027. -/
theorem volksbegehren_hemmung :
    volksbegehrenBeginnGehemmt sommerpause ⟨2027, 7, 10⟩ = ⟨2027, 10, 10⟩ ∧
    volksbegehrenBeginnGehemmt (fun _ => false) ⟨2027, 7, 10⟩ = ⟨2027, 8, 10⟩ := by
  decide +kernel

/-- Zuweisung am 10. Juni 2027: Beginn bis 10. Juli (keine Pause), der Bericht ohne Hemmung bis 10. November 2027; mit der Sommerpause
    als tagungsfreier Zeit zählen die 123 Tage der vier Monate erst ab 15. September (fünf Tage vor der Pause): das Ende ist der
    10. Jänner 2028. -/
theorem volksbegehren_bericht_hemmung :
    volksbegehrenBerichtSpaetestens ⟨2027, 6, 10⟩ = ⟨2027, 11, 10⟩ ∧
    volksbegehrenBerichtGehemmt sommerpause ⟨2027, 6, 10⟩ = ⟨2028, 1, 10⟩ ∧
    volksbegehrenBerichtGehemmt (fun _ => false) ⟨2027, 6, 10⟩ = ⟨2027, 11, 10⟩ := by
  decide +kernel

/-! ## Untersuchungsausschuss (§ 33 Abs 6) -/

/-- § 33 Abs 6: Ende der vier Wochen für die Aufnahme der Beratung durch den Geschäftsordnungsausschuss (28 Tage). -/
def beratungBeginnSpaetestens (zuweisung : Datum) : Datum := Datum.plusTage zuweisung 28

/-- § 33 Abs 6: Ende der „weiteren vier Wochen“ für den Bericht an den Nationalrat (Lesart: ab dem Ende der ersten
    Frist, also 56 Tage ab Zuweisung). -/
def berichtUASpaetestens (zuweisung : Datum) : Datum := Datum.plusTage (beratungBeginnSpaetestens zuweisung) 28

/-- Zuweisung am Donnerstag, dem 7. Oktober 2027: Beratung bis 4. November, Bericht bis 2. Dezember 2027. -/
theorem untersuchungsausschuss_fristen :
    beratungBeginnSpaetestens ⟨2027, 10, 7⟩ = ⟨2027, 11, 4⟩ ∧ berichtUASpaetestens ⟨2027, 10, 7⟩ = ⟨2027, 12, 2⟩ := by
  decide +kernel

/-! ## 24 Stunden vor der Verhandlung (§ 44 Abs 1 und 2) -/

/-- Zeitpunkt als Minuten seit dem 1. Jänner 2000: Tageszahl mal 1 440 plus Minuten seit Mitternacht. -/
def zeitpunkt (d : Datum) (minute : Nat) : Nat := Datum.toTag d * 1440 + minute

/-- § 44 Abs 1 und 2: Die Verhandlung im Nationalrat darf in der Regel nicht vor Ablauf von 24 Stunden nach der
    Verteilung des Ausschussberichts stattfinden; mit dem Beschluss mit Zweidrittelmehrheit auf Vorschlag des
    Präsidenten (`ausnahmeBeschlossen`) entfällt die Frist. -/
def verhandlungZulaessig (verteilt : Datum × Nat) (verhandlung : Datum × Nat) (ausnahmeBeschlossen : Bool) : Bool :=
  ausnahmeBeschlossen || decide (zeitpunkt verteilt.1 verteilt.2 + 24 * 60 ≤ zeitpunkt verhandlung.1 verhandlung.2)

/-- Verteilt am 1. Dezember 2027 um 10:00 Uhr (600 Minuten): Verhandlung am 2. Dezember um 10:00 Uhr zulässig, um 09:59 Uhr
    nicht; mit Ausnahmebeschluss auch dann. -/
theorem vierundzwanzig_stunden_grenze :
    verhandlungZulaessig (⟨2027, 12, 1⟩, 600) (⟨2027, 12, 2⟩, 600) false = true ∧
    verhandlungZulaessig (⟨2027, 12, 1⟩, 600) (⟨2027, 12, 2⟩, 599) false = false ∧
    verhandlungZulaessig (⟨2027, 12, 1⟩, 600) (⟨2027, 12, 2⟩, 599) true = true := by
  decide

/-- Der Ausnahmebeschluss braucht die Zweidrittelmehrheit (`Beschluesse.zweiDrittel`, § 82 Abs 2 Z 8): 62 von 92 Stimmen
    genügen, 61 nicht. -/
theorem ausnahme_zweidrittel :
    Beschluesse.zweiDrittel 62 30 = true ∧ Beschluesse.zweiDrittel 61 31 = false := by
  decide

/-! ## Tagungen und Sitzungen (§ 46 Abs 2, 6 und 7) -/

/-- Samstag oder Sonntag (`Datum.wochentag`: 0 Montag bis 6 Sonntag). -/
def wochenende (d : Datum) : Bool := decide (5 ≤ Datum.wochentag d)

/-- Der n-te Tag nach `ab`, der weder Samstag noch Sonntag noch Feiertag ist (`ab` zählt nicht mit); `n = 0`: `ab`. -/
def naechsterArbeitstag (feiertag : Datum → Bool) (ab : Datum) : Nat → Datum
  | 0 => ab
  | n + 1 =>
    let vorher := naechsterArbeitstag feiertag ab n
    let kandidat := fun (k : Nat) => Datum.plusTage vorher k
    -- der nächste Tag nach `vorher`, der kein Wochenende und kein Feiertag ist (höchstens zehn Tage Abstand)
    let k := ((List.range 10).find? fun i => !(wochenende (kandidat (i + 1)) || feiertag (kandidat (i + 1)))).getD 0
    kandidat (k + 1)

/-- § 46 Abs 6 und 7: Spätester Termin der Sitzung: der achte Tag nach dem Verlangen, Samstage, Sonn- und Feiertage nicht
    eingerechnet. -/
def sitzungSpaetestens (feiertag : Datum → Bool) (verlangen : Datum) : Datum := naechsterArbeitstag feiertag verlangen 8

/-- § 46 Abs 2: Der Nationalrat tritt spätestens binnen zwei Wochen nach Eintreffen des Verlangens beim Bundespräsidenten
    zusammen (14 Tage). -/
def ausserordentlicheTagungSpaetestens (eintreffen : Datum) : Datum := Datum.plusTage eintreffen 14

/-- Zwei Feiertage im Beispiel: 26. Oktober und 1. November. -/
def feiertageBeispiel (d : Datum) : Bool := d.monat == 10 && d.tag == 26 || d.monat == 11 && d.tag == 1

/-- Verlangen am Freitag, dem 22. Oktober 2027: Die acht Tage ohne Wochenenden und die beiden Feiertage (26. Oktober,
    1. November) laufen bis Freitag, den 5. November 2027. -/
theorem sitzung_acht_werktage :
    sitzungSpaetestens feiertageBeispiel ⟨2027, 10, 22⟩ = ⟨2027, 11, 5⟩ ∧
    sitzungSpaetestens (fun _ => false) ⟨2027, 10, 22⟩ = ⟨2027, 11, 3⟩ := by
  decide +kernel

/-- Verlangen beim Bundespräsidenten am 30. Juni 2027: spätestens am 14. Juli 2027. -/
theorem ausserordentliche_tagung_zwei_wochen :
    ausserordentlicheTagungSpaetestens ⟨2027, 6, 30⟩ = ⟨2027, 7, 14⟩ ∧
    ausserordentlicheTagungSpaetestens ⟨2027, 12, 25⟩ = ⟨2028, 1, 8⟩ := by
  decide +kernel

end AustrianLawLean.GOGNR.Fristen
