import AustrianLawLean.UbG.Fristen
import AustrianLawLean.UbG.Voraussetzungen
import AustrianLawLean.UbG.Kontrolle
import AustrianLawLean.UbG.Fortdauer
import AustrianLawLean.HeimAufG.Freiheitsbeschraenkung
import AustrianLawLean.HeimAufG.Gericht

/-!
# Fall: Zwei Wege zum Gericht, in der psychiatrischen Abteilung und im Pflegeheim

**Fiktiver Fall.** Alle Personen, Einrichtungen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Die Fristen sind nach den Regeln der Module gerechnet (siehe die Dateiköpfe von `UbG.Fristen` und `HeimAufG.Gericht`; die Höchstdauern und der Beginn der Jahresfrist sind Lesarten).

## Sachverhalt

**Teil A.** Person A wird am Montag, 11. Jänner 2027, in eine psychiatrische Abteilung aufgenommen: Sie leidet an einer psychischen Krankheit, gefährdet im Zusammenhang damit ihr Leben ernstlich und erheblich und kann nicht
anderswo ausreichend betreut werden. Die Abteilung verständigt noch am selben Tag das Gericht; die Verständigung langt nach Ende der Amtsstunden ein. Fragen:

1. Liegen die Voraussetzungen der Unterbringung vor, und was wäre ohne die psychische Krankheit, etwa bei bloß geistiger Behinderung?
2. Bis wann muss sich das Gericht einen persönlichen Eindruck verschaffen, wenn es die Anhörung am Donnerstag, 14. Jänner, vornimmt, und bis wann muss die mündliche Verhandlung stattfinden?
3. Wie lange darf das Gericht die Unterbringung höchstens genehmigen, wenn es am 28. Jänner entscheidet? Reicht eine Frist bis Freitag, 9. April 2027? Bis Montag, 12. April?
4. Der Beschluss wird am Montag, 1. Februar, zugestellt: Bis wann kann Person A Rekurs erheben, und kann der Abteilungsleiter das ebenfalls?
5. Die Abteilung will die Unterbringung über den 9. April hinaus fortsetzen: Bis wann muss der Abteilungsleiter dem Gericht die Gründe mitteilen, und wie lang darf die weitere Frist sein?

**Teil B.** Person B lebt seit Jahren in einem Pflegeheim, ist psychisch krank (Demenz), gefährdet sich im Zusammenhang damit ernstlich und erheblich und kann nicht allein aufstehen. Ein Angehöriger des gehobenen Dienstes für
Gesundheits- und Krankenpflege, den die Einrichtung dazu betraut hat, ordnet an, nachts das Bettgitter hochzuziehen; Person B hat nicht zugestimmt. Fragen:

6. Gilt das HeimAufG für das Pflegeheim, ist das eine Freiheitsbeschränkung, wer durfte sie anordnen, und wäre sie zulässig, wenn die Gefahr durch andere Maßnahmen abgewendet werden könnte?
7. Das Bettgitter bleibt länger als 48 Stunden hochgezogen: Braucht der Leiter ein ärztliches Dokument?
8. Der Vertreter von Person B beantragt am Dienstag, 12. Jänner 2027, die gerichtliche Überprüfung. Bis wann muss das Gericht sie anhören, bis wann muss die mündliche Verhandlung stattfinden, wenn die Anhörung am Dienstag, 19. Jänner, stattfindet?
9. Der Beschluss wird am Dienstag, 2. Februar 2027, verkündet. Wie lange darf die Freiheitsbeschränkung höchstens für zulässig erklärt werden, und wie viel kürzer wäre die Höchstdauer nach dem UbG, wenn die Unterbringung am selben Tag begonnen hätte (im UbG zählt der Beginn der Unterbringung, nicht die Verkündung)?
10. Wann muss der Leiter Vertreter und Vertrauensperson verständigen, wenn die Frist am Montag, 2. August 2027, abläuft und die Freiheitsbeschränkung länger dauern soll?

## Was der Fall zeigt

* **Voraussetzungen der Unterbringung (Teil A, Frage 1):** Psychische Krankheit, ernstliche und erhebliche Gefährdung im Zusammenhang damit und fehlende andere Behandlung ergeben „erfüllt“ (`voraussetzungen_erfuellt`); eine
  bloße geistige Behinderung ohne psychische Krankheit genügt im UbG nicht, im Heim nach § 4 HeimAufG dagegen (`behinderung_nur_im_heim`).
* **Anhörung und Verhandlung (Frage 2):** Die Verständigung nach Ende der Amtsstunden gilt erst am nächsten Werktag als bekannt (Dienstag, 12. Jänner, OGH RS0131695); vier Tage ab Kenntnis führen auf Samstag, 16. Jänner, und damit
  (§ 126 Abs 2 ZPO) auf Montag, 18. Jänner; am 14. Jänner ist die Anhörung rechtzeitig, die Verhandlung spätestens am Donnerstag, 28. Jänner (`anhoerung_und_verhandlung`).
* **Höchstdauer der Genehmigung (Frage 3):** Drei Monate ab Beginn der Unterbringung ergeben Sonntag, 11. April 2027; die Frist bis Freitag, 9. April ist zulässig, bis Montag, 12. April zu lang (`hoechstdauer_ubg`).
* **Rekurs (Frage 4):** Person A kann bis Montag, 15. Februar 2027, Rekurs erheben; der Abteilungsleiter hat gegen „zulässig“ kein Rekursrecht (`rekurs_person_a`).
* **Fortdauer (Frage 5):** Die Mitteilung ist spätestens am 5. April 2027 fällig (vier Tage vor dem 9. April); die weitere Frist darf bei einer Gesamtdauer innerhalb eines Jahres höchstens sechs Monate betragen (`fortdauer_ubg`).
* **Freiheitsbeschränkung im Heim (Teil B, Frage 6):** Das Gesetz gilt für das Pflegeheim, das Bettgitter ohne Zustimmung ist eine Freiheitsbeschränkung (OGH RS0121221), anordnen durfte sie nur der betraute Angehörige des gehobenen
  Dienstes für Gesundheits- und Krankenpflege; die Gesamtbeurteilung lautet „zulässig“, könnte die Gefahr aber anders abgewendet werden, „unzulässig, anderweitig abwendbar“ (`heim_beurteilung`).
* **Ärztliches Dokument (Frage 7):** Nach mehr als 48 Stunden braucht der Leiter unverzüglich ein ärztliches Dokument, bei genau 48 Stunden noch nicht (`heim_dokument`).
* **Gericht im Heim (Fragen 8 und 9):** Anhörung binnen sieben Tagen ab Einlangen (spätestens Dienstag, 19. Jänner), Verhandlung innerhalb von 14 Tagen nach der Anhörung (spätestens Dienstag, 2. Februar), Höchstdauer sechs Monate ab Verkündung
  (Montag, 2. August 2027; RS0132278); im UbG wären es nur drei Monate ab dem Beginn der Unterbringung, bei einem Beginn am 2. Februar also der 2. Mai 2027 (`heim_gericht`).
* **Fortdauer im Heim (Frage 10):** Die Verständigung von Vertreter und Vertrauensperson ist spätestens 14 Tage vor Ablauf fällig, also am 19. Juli 2027 (`heim_fortdauer`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: UbG §§ 3, 4, 7, 19, 20, 26, 28, 30 (`NOR40245842` und folgende); HeimAufG §§ 2 bis 7, 11, 12, 13, 15, 16, 19 (`NOR40192834` und folgende);
ZPO §§ 125 und 126 (Fristenrechnung; sinngemäß nach § 23 Abs 1 AußStrG, den § 12 Abs 2 UbG und § 11 Abs 3 HeimAufG für anwendbar erklären); die NOR-Nummern stehen in den Dateiköpfen von `UbG.Voraussetzungen`, `UbG.Kontrolle`, `UbG.Fortdauer`, `HeimAufG.Freiheitsbeschraenkung` und `HeimAufG.Gericht`.

## Nicht modelliert

* Ob die Krankheit, die Gefährdung, die Unerlässlichkeit und die Angemessenheit im Einzelfall vorliegen (Wertungen, im Fall als gegeben angenommen), die ärztlichen Zeugnisse bei der Aufnahme (§ 8 UbG), die Vertretung durch den
  Patientenanwalt oder den Bewohnervertreter, die Anhörung im Einzelnen, die mündliche Verhandlung, die Beschränkungen während der Unterbringung (§ 33 UbG).
* Die Aufklärung und die Verständigungen nach § 7 HeimAufG im Einzelnen, die Dokumentation (§ 6), die Zuständigkeit des Gerichts, Rechtsmittelverfahren vor dem Rekursgericht, das Fristende bei einer Fortdauer nach § 19 Abs 3 HeimAufG.
* Rechtsprechung zur Praxis: Ein gefestigter Rechtssatz mit Zahlen, der als Praxisfall taugt, wurde nicht gefunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Unterbringung

open AustrianLawLean.AVG.Fristen (tagNr)

/-- Der Sachverhalt der Person A nach § 3 UbG: psychische Krankheit, Gefährdung im Zusammenhang, keine andere ausreichende Behandlung. -/
def personA : UbG.Voraussetzungen.Sachverhalt := ⟨true, true, false⟩

/-- Teil A, Frage 1: Die Voraussetzungen liegen vor; bei bloß geistiger Behinderung (ohne psychische Krankheit) fehlt im UbG die psychische Krankheit, im Heim genügt sie nach § 4 HeimAufG. -/
theorem voraussetzungen_erfuellt :
    UbG.Voraussetzungen.pruefe personA = .erfuellt ∧
    UbG.Voraussetzungen.pruefe ⟨false, true, false⟩ = .keinePsychischeKrankheit := by
  decide

/-- Dieselbe Gegenüberstellung wie in `HeimAufG.Freiheitsbeschraenkung`: Eine geistige Behinderung ohne psychische Krankheit genügt nur im Heim. -/
theorem behinderung_nur_im_heim :
    HeimAufG.Freiheitsbeschraenkung.zulaessigkeit ⟨false, true, true, true, true, false⟩ = .zulaessig ∧
    UbG.Voraussetzungen.pruefe ⟨false, true, false⟩ ≠ .erfuellt := by
  decide

/-- Frage 2: Verständigung am Montag, 11. Jänner 2027, nach Amtsende: Kenntnis Dienstag, 12. Jänner; Anhörung spätestens Montag, 18. Jänner (Samstag, 16. Jänner, verschoben); Anhörung am Donnerstag, 14. Jänner:
    Verhandlung spätestens Donnerstag, 28. Jänner. -/
theorem anhoerung_und_verhandlung :
    UbG.Kontrolle.kenntnisTag (tagNr 2027 1 11) true = tagNr 2027 1 12 ∧
    UbG.Kontrolle.anhoerungSpaetestens (tagNr 2027 1 12) = tagNr 2027 1 18 ∧
    UbG.Kontrolle.verhandlungSpaetestens (tagNr 2027 1 14) = tagNr 2027 1 28 := by
  decide

/-- Frage 3: Höchstdauer der ersten Genehmigung drei Monate ab Beginn (Sonntag, 11. April 2027); Frist bis Freitag, 9. April: zulässig; bis Montag, 12. April: zu lang. -/
theorem hoechstdauer_ubg :
    UbG.Kontrolle.hoechstesEnde ⟨2027, 1, 11⟩ = tagNr 2027 4 11 ∧
    UbG.Kontrolle.beschluss personA ⟨2027, 1, 11⟩ (tagNr 2027 4 9) false false = .zulaessigBis (tagNr 2027 4 9) ∧
    UbG.Kontrolle.beschluss personA ⟨2027, 1, 11⟩ (tagNr 2027 4 12) false false = .fristZuLang := by
  decide

/-- Frage 4: Zustellung Montag, 1. Februar 2027: Person A bis Montag, 15. Februar; der Abteilungsleiter hat gegen „zulässig“ kein Rekursrecht. -/
theorem rekurs_person_a :
    UbG.Kontrolle.rekurs .patient .zulaessig (tagNr 2027 2 1) = .bis (tagNr 2027 2 15) ∧
    UbG.Kontrolle.rekurs .abteilungsleiter .zulaessig (tagNr 2027 2 1) = .keinRecht := by
  decide

/-- Frage 5: Mitteilung spätestens vier Tage vor dem 9. April 2027 (5. April); weitere Frist nach drei Monaten bisheriger Dauer: sechs Monate zulässig, sieben Monate zu lang (Gesamtdauer innerhalb eines Jahres). -/
theorem fortdauer_ubg :
    UbG.Fortdauer.mitteilungSpaetestens (tagNr 2027 4 9) = tagNr 2027 4 5 ∧
    UbG.Fortdauer.pruefe ⟨3, 6, 0, false, false, false⟩ = .zulaessig ∧
    UbG.Fortdauer.pruefe ⟨3, 7, 0, false, false, false⟩ = .ueberschreitetSechsMonate := by
  decide

/-- Teil B, Frage 6: Pflegeheim (Gesetz gilt), Bettgitter ohne Zustimmung (Freiheitsbeschränkung), Anordnung durch den betrauten Angehörigen des gehobenen Dienstes (befugt), Voraussetzungen des § 4 erfüllt: zulässig;
    mit Möglichkeit anderer Maßnahmen: unzulässig, anderweitig abwendbar. -/
theorem heim_beurteilung :
    HeimAufG.Freiheitsbeschraenkung.geltung .altenPflegeheim = .gilt ∧
    HeimAufG.Freiheitsbeschraenkung.begriff ⟨.mechanisch, true, false, false⟩ = .freiheitsbeschraenkung ∧
    HeimAufG.Freiheitsbeschraenkung.anordnungsbefugt .pflege .gehobenerDienstMitBetrauung = true ∧
    HeimAufG.Freiheitsbeschraenkung.beurteile .altenPflegeheim ⟨.mechanisch, true, false, false⟩ ⟨true, false, true, true, true, false⟩ = .zulaessig ∧
    HeimAufG.Freiheitsbeschraenkung.beurteile .altenPflegeheim ⟨.mechanisch, true, false, false⟩ ⟨true, false, true, true, true, true⟩ =
      .unzulaessig .anderweitigAbwendbar := by
  decide

/-- Frage 7: Mehr als 48 Stunden: ärztliches Dokument nötig; bei genau 48 Stunden noch nicht. -/
theorem heim_dokument :
    HeimAufG.Freiheitsbeschraenkung.aerztlichesDokumentNoetig 49 true = true ∧
    HeimAufG.Freiheitsbeschraenkung.aerztlichesDokumentNoetig 48 true = false := by
  decide

/-- Fragen 8 und 9: Antrag eingelangt Dienstag, 12. Jänner 2027: Anhörung spätestens Dienstag, 19. Jänner; Verhandlung spätestens Dienstag, 2. Februar; Verkündung am 2. Februar: Höchstende Montag, 2. August 2027 (sechs Monate ab Verkündung), im UbG
    bei einem Beginn der Unterbringung am 2. Februar nur der 2. Mai 2027 (drei Monate ab Beginn). -/
theorem heim_gericht :
    HeimAufG.Gericht.anhoerungSpaetestens (tagNr 2027 1 12) = tagNr 2027 1 19 ∧
    HeimAufG.Gericht.verhandlungSpaetestens (tagNr 2027 1 19) = tagNr 2027 2 2 ∧
    HeimAufG.Gericht.hoechstesEnde ⟨2027, 2, 2⟩ = tagNr 2027 8 2 ∧
    UbG.Kontrolle.hoechstesEnde ⟨2027, 2, 2⟩ = tagNr 2027 5 2 := by
  decide

/-- Frage 10: Ablauf am Montag, 2. August 2027: Verständigung spätestens am 19. Juli 2027; Höchstende der Fortdauer ein Jahr später (Lesart, siehe die Annahmen in `HeimAufG.Gericht`). -/
theorem heim_fortdauer :
    HeimAufG.Gericht.mitteilungSpaetestens (tagNr 2027 8 2) = tagNr 2027 7 19 ∧
    HeimAufG.Gericht.hoechstesEndeFortdauer ⟨2027, 8, 2⟩ = tagNr 2028 8 2 := by
  decide

end AustrianLawLean.Faelle.Unterbringung
