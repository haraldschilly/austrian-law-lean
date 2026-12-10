import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Gegendarstellung und nachträgliche Mitteilung (§§ 9, 10, 11, 13 MedienG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. MedienG § 9 (`NOR40229346`), § 10
(`NOR40229347`), § 11 (`NOR40229348`), § 13 (`NOR40258273`); ABGB § 902 (`NOR12018626`, siehe
`Grundlagen/Lebensalter.lean`), § 903 (`NOR12018627`, Fassung vom 9. Dezember 2026).

Zitate:
* **§ 9 Abs 1 MedienG:** „Jede durch eine Tatsachenmitteilung, die in einem periodischen Medium
  verbreitet worden ist, nicht bloß allgemein betroffene natürliche oder juristische Person (Behörde)
  hat Anspruch auf unentgeltliche Veröffentlichung einer Gegendarstellung in diesem Medium, es sei
  denn, daß die Gegendarstellung unwahr oder ihre Veröffentlichung aus anderen Gründen ausgeschlossen
  ist.“
* **§ 9 Abs 2 MedienG:** „Einer Gegendarstellung zugängliche Tatsachenmitteilungen sind Angaben, die
  ihrer Art nach einer Prüfung auf ihre Richtigkeit und Vollständigkeit zugänglich sind und deren
  wesentliche Aussage nicht bloß in einer persönlichen Meinungsäußerung, einer Wertung oder einer
  Warnung vor dem zukünftigen Verhalten eines anderen besteht.“
* **§ 10 Abs 1 MedienG:** „Auf Verlangen einer Person, über die in einem periodischen Medium berichtet
  worden ist, sie sei einer gerichtlich strafbaren Handlung verdächtig oder gegen sie werde bei der
  Staatsanwaltschaft oder bei Gericht ein Strafverfahren geführt, ist, wenn 1. die Staatsanwaltschaft
  von der Verfolgung der Straftat abgesehen und das Ermittlungsverfahren eingestellt hat, 2. die
  Staatsanwaltschaft von der Verfolgung der Straftat zurückgetreten ist, 3. das Gericht das
  Strafverfahren eingestellt hat oder 4. der Angeklagte freigesprochen worden ist, eine Mitteilung
  darüber in dem periodischen Medium unentgeltlich zu veröffentlichen.“
* **§ 11 Abs 1 MedienG (Auszug):** „Die Pflicht zur Veröffentlichung einer Gegendarstellung oder
  nachträglichen Mitteilung besteht nicht, 1. wenn die Gegendarstellung oder nachträgliche Mitteilung
  einen wahrheitsgetreuen Bericht über eine Verhandlung in einer öffentlichen Sitzung des
  Nationalrates, des Bundesrates, der Bundesversammlung, eines Landtages oder eines Ausschusses eines
  dieser allgemeinen Vertretungskörper betrifft; 2. wenn die Gegendarstellung eine als solche gehörig
  gekennzeichnete Anzeige, die dem geschäftlichen Verkehr dient, betrifft; 3. wenn die
  Gegendarstellung oder nachträgliche Mitteilung eine Tatsachenmitteilung betrifft, zu deren
  Veröffentlichung eine gesetzliche Pflicht bestanden hat; 4. wenn die begehrte Gegendarstellung, sei
  es auch nur in einzelnen Teilen, ihrem Inhalt nach unwahr ist; 5. wenn die Tatsachenmitteilung für
  den Betroffenen unerheblich ist; 6. wenn die Veröffentlichung, auf die sich die Gegendarstellung
  bezieht, auch die Behauptung des Betroffenen wiedergibt und diese Wiedergabe einer Gegendarstellung
  gleichwertig ist; 7. wenn dem Betroffenen zu einer Stellungnahme in derselben oder einer anderen
  gleichwertigen Veröffentlichung angemessen Gelegenheit geboten worden ist, er davon aber keinen
  Gebrauch gemacht hat; 8. wenn vor Einlangen der Gegendarstellung bereits eine gleichwertige
  redaktionelle Richtigstellung oder Ergänzung veröffentlicht worden ist; 9. wenn, auf wessen
  Verlangen immer, bereits die gleichwertige Veröffentlichung einer im wesentlichen inhaltsgleichen
  gesetzesgemäßen Gegendarstellung erwirkt worden ist, mag die Veröffentlichung auch verspätet
  geschehen sein; oder 10. wenn die Gegendarstellung nicht binnen zwei Monaten nach Ablauf des Tages,
  an dem die Tatsachenmitteilung veröffentlicht oder abrufbar gemacht worden ist, die nachträgliche
  Mitteilung nicht binnen zwei Monaten nach Ablauf des Tages, an dem der Betroffene vom Absehen von
  der Verfolgung oder der Beendigung des Verfahrens Kenntnis erhalten hat, beim Medieninhaber oder in
  der Redaktion des Medienunternehmens eingelangt ist.“
* **§ 11 Abs 2 MedienG:** „Die Veröffentlichung der Gegendarstellung ist zu verweigern, wenn ihre
  Verbreitung den objektiven Tatbestand einer mit gerichtlicher Strafe bedrohten Handlung herstellen
  oder eine Verletzung des höchstpersönlichen Lebensbereiches darstellen würde.“
* **§ 13 Abs 1 Z 1 bis 3 MedienG:** „Die Gegendarstellung oder nachträgliche Mitteilung ist, 1. wenn
  das periodische Medium täglich oder mindestens fünfmal in der Woche erscheint, ausgestrahlt oder
  verbreitet wird oder ständig abrufbar ist (Website), spätestens am fünften Werktag, 2. wenn das
  periodische Medium monatlich oder in längeren Zeitabschnitten erscheint, ausgestrahlt oder
  verbreitet wird und die Gegendarstellung oder nachträgliche Mitteilung mindestens vierzehn Tage vor
  dem Erscheinen, der Ausstrahlung oder der Verbreitung einlangt, in der ersten Nummer oder
  Programmausstrahlung, 3. in allen anderen Fällen spätestens in der zweiten Nummer oder
  Programmausstrahlung nach dem Tag des Einlangens zu veröffentlichen.“
* **§ 902 Abs 2 ABGB:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf
  denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl
  dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in
  dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“
* **§ 903 Satz 3 ABGB:** „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte
  letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich
  gegenteiliger Vereinbarung, der nächstfolgende Werktag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "MedienG §9" --gericht Justiz` (23 Treffer, fünf gesichtet): Die
Rechtssätze betreffen vor allem Verfahrens- und Menschenrechtsfragen (RS0124740 und RS0124838 zu
§§ 6 bis 10 MedienG und Art 6 MRK, RS0119079 und RS0127376 zu § 9 Abs 3); keine davon ändert das
einfache Prüfschema des Modells.

Zur Berechnung der Fristen (Issue #18; Abfragen `ris.py judikatur "MedienG §11"` und `"MedienG §8a"`,
Volltextsuche in den Entscheidungstexten der Justiz, 9. Dezember 2026):

* **OGH 20. 9. 1995, 13 Os 127/95 (13 Os 128/95)** (Entscheidungstext
  JJT_19950920_OGH0002_0130OS00127_9500000_000, ECLI:AT:OGH0002:1995:0130OS00127.95.0920.000; daraus die
  Rechtssätze RS0091901 und RS0074823) zur Sechsmonatsfrist für den selbständigen Entschädigungsantrag
  (§ 8a Abs 2 MedienG, damals „binnen sechs Monaten nach Beginn der dem Anspruch zugrunde liegenden
  Verbreitung“), nicht zu § 11: „Das Mediengesetz enthält jedoch keine Regelung, wie diese Frist zu
  berechnen ist. Der Beginn einer Frist fällt (sowohl nach den materiellen und formellen Vorschriften des
  Straf- bzw Zivilrechts, vgl § 68 StGB, § 6 Abs 1 StPO; § 902 Abs 1 und 2 ABGB, § 125 Abs 1 ZPO) auf den
  dem fristauslösenden Ereignis nachfolgenden Tag.“ Und: „Fristen des materiellen Rechts enden nach dem
  inhaltlich mit § 902 Abs 1 und 2 ABGB übereinstimmenden § 68 StGB grundsätzlich mit dem Ablauf ihres
  letzten Tages, der Postenlauf wird dabei miteinbezogen“. Der Artikel war am 31. August 1993 erschienen,
  der Antrag am 28. Februar 1994 zur Post gegeben und am 1. März 1994 eingelangt. Er hätte „innerhalb der
  (spätestens, siehe das Vorbringen über den Verbreitungsbeginn S 18 und ON 7, am 1. September 1993 in
  Gang gesetzten und mit Ablauf des 28.Februar 1994, des Postaufgabetages, verstrichenen) Ausschlußfrist
  bereits beim zuständigen Landesgericht für Strafsachen Wien einlangen müssen, um rechtzeitig zu sein.“
  Das Fristende 28. Februar 1994 war in keiner Instanz strittig; schon das Erstgericht meinte, die Frist
  sei „durch die Postaufgabe des Entschädigungsantrages am letzten Tag der Frist gewahrt“. Gestritten
  wurde nur über den Postenlauf. Die Regel für den fehlenden Tag nennt der OGH nicht. Dass der Beginn
  am Folgetag das Ende nicht auf den Ersten des Folgemonats schiebt, ist ein Schluss des Modells aus dem
  Ergebnis (nachgerechnet in `ogh_13_os_127_95`).
  Der OGH unterscheidet: „Eine analoge Anwendung ist allerdings nur für die Berechnung des Ablaufes
  verfahrensrechtlicher Fristen zulässig, nicht aber für solche des materiellen Rechtes“. Die
  Sechswochenfristen des Gegendarstellungsverfahrens nennt er prozessual: „anders als bei der jeweils mit
  sechs Wochen befristeten Ausübung der prozessualen Parteienrechte nach § 46 Abs 1 StPO und nach §§ 14,
  16, 20 und 33 Abs 2 ff MedienG“.
  **Anwendung** auf § 11 Abs 1 Z 10: Die Rechnung nach § 902 ABGB setzt voraus, dass die Zweimonatsfrist
  wie § 8a Abs 2 eine materiellrechtliche Frist ist (Annahme 1). Eine Entscheidung, die das sagt oder das
  Ende gerade dieser Frist bei fehlendem Tag nennt, wurde nicht gefunden (Volltextsuche „§ 11 Abs 1 Z 10
  MedienG“: 12 Entscheidungstexte, keiner nennt ein Fristende bei fehlendem Tag; in den Erläuterungen zur
  Regierungsvorlage des Mediengesetzes, 2 BlgNR XV. GP, „Zu den §§ 16 und 17“, fand sich zur Berechnung
  nichts).

Zum Fristende an einem Sonntag oder Feiertag (§ 903 Satz 3 ABGB):

* **OGH RS0017537** (4 Ob 546/92 bis 9 ObA 149/15z, ECLI:AT:OGH0002:1992:RS0017537), Beisatz T1 (9 ObA
  44/08y, 9 ObA 149/15z): „Nach einhelliger Rechtsprechung gilt § 903 dritter Satz ABGB, soferne
  gesetzlich nicht anderes bestimmt ist, für alle materiellrechtlichen Fristen, somit auch für einseitige
  Rechtsgeschäfte und Erklärungen, wie Setzung einer Rücktrittsfrist.“ Der Rechtssatz selbst verbindet
  § 903 Satz 3 mit dem Fristenablauf-Hemmungsgesetz BGBl 1961/37 (Samstag, Karfreitag).
* **OGH RS0017541** (1 Ob 783/33 bis 9 ObA 44/08y, ECLI:AT:OGH0002:1933:RS0017541): „Fällt der für die
  Abgabe einer Erklärung bestimmte letzte Tag auf einen Sonntag oder Feiertag, so tritt an dessen Stelle
  der nächstfolgende Werktag.“
* **OLG Wien 13. 2. 1998, 19 Bs 472/97** (ECLI:AT:OLG0009:1998:0190BS00472.97.0213.000), beiläufig in
  einer Aufsichtsbeschwerde über die Briefüberwachung eines Untersuchungshäftlings: „das darin enthaltene
  Gegendarstellungsbegehren gemäß § 11 Abs 1 Z 10 MedienG spätestens am 7. September 1997 bei der
  Zeitschrift […] einlangen hätte sollen, um einen Ausschluß der Veröffentlichungspflicht hintanzuhalten“,
  und: „bis zum 7. September 1997 (einem Sonntag)“. Das OLG behandelt den Sonntag als letzten Tag, ohne
  § 903 ABGB zu erörtern; den Tag der Veröffentlichung nennt es nicht.
* Eine Entscheidung, die § 903 Satz 3 ABGB auf § 11 Abs 1 Z 10 anwendet oder ablehnt, wurde nicht gefunden
  (Volltextsuche „Gegendarstellung 903 ABGB“ und „MedienG 903 ABGB“, 9. Dezember 2026).

## Spannungen

### Fristende am Sonntag: Der OGH wendet § 903 Satz 3 ABGB auf alle materiellrechtlichen Fristen an, das OLG Wien nennt für § 11 Abs 1 Z 10 MedienG einen Sonntag als letzten Tag
**Art:** Gerichte

**Wortlaut:** § 11 Abs 1 Z 10 MedienG: „binnen zwei Monaten nach Ablauf des Tages, an dem die
Tatsachenmitteilung veröffentlicht oder abrufbar gemacht worden ist“ (`NOR40229348`). § 903 Satz 3 ABGB:
„Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag
oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der
nächstfolgende Werktag.“ (`NOR12018627`)

**Rechtsprechung:** OGH RS0017537, Beisatz T1 (ECLI:AT:OGH0002:1992:RS0017537): „Nach einhelliger
Rechtsprechung gilt § 903 dritter Satz ABGB, soferne gesetzlich nicht anderes bestimmt ist, für alle
materiellrechtlichen Fristen, somit auch für einseitige Rechtsgeschäfte und Erklärungen, wie Setzung einer
Rücktrittsfrist.“ OLG Wien 13. 2. 1998, 19 Bs 472/97 (ECLI:AT:OLG0009:1998:0190BS00472.97.0213.000),
beiläufig: Das Begehren hätte „gemäß § 11 Abs 1 Z 10 MedienG spätestens am 7. September 1997“ einlangen
sollen, „bis zum 7. September 1997 (einem Sonntag)“. Das OLG erörtert § 903 ABGB nicht; ob § 11 Abs 1 Z 10
eine materiellrechtliche Frist ist, hat keine der Entscheidungen entschieden.

**Modell:** Das Modell verschiebt nicht (Annahme 2, ausgewiesen), im Ergebnis wie 19 Bs 472/97. Der
Unterschied am Beispiel: Nach einer Veröffentlichung am 31. Dezember 2026 endet die Frist am Sonntag,
28. Februar 2027; ein Begehren, das am Montag, 1. März 2027 einlangt, ist im Modell verspätet, mit § 903
Satz 3 ABGB rechtzeitig (`sonntag_annahme_entscheidet`).

## Annahmen (Lesart)

1. **Materiellrechtliche Frist (Anwendung):** Das Modell rechnet die Zweimonatsfrist wie eine
   materiellrechtliche Frist: Beginn mit Ablauf des Tages der Veröffentlichung, Ende nach § 902 Abs 2 ABGB,
   maßgeblich ist das Einlangen (`fristEnde`, `rechtzeitig`). So rechnet 13 Os 127/95 für § 8a Abs 2;
   eine Entscheidung, die § 11 Abs 1 Z 10 so einordnet, wurde nicht gefunden.
2. **Keine Verschiebung am Sonntag oder Feiertag (ausgewiesen):** `fristEnde` verschiebt ein Fristende an
   einem Sonntag oder Feiertag nie auf den nächsten Werktag (ebenso wenig an einem Samstag oder Karfreitag
   nach dem Fristenablauf-Hemmungsgesetz). Nach RS0017537 T1 gilt § 903 Satz 3 ABGB für alle
   materiellrechtlichen Fristen; folgt man Annahme 1, rückte das Ende auf den nächsten Werktag. OLG Wien
   19 Bs 472/97 rechnet beiläufig ohne Verschiebung (siehe Spannungen). Jedes Ergebnis „verspätet“
   für ein Begehren, das am ersten Werktag nach einem solchen Fristende einlangt, gilt nur unter dieser
   Annahme.

## Befunde

* **Zwei Monate ab dem Tag nach der Veröffentlichung (`frist_ende_beispiele`, `frist_monatsende_grenze`):**
  Eine am 4. Dezember 2026 veröffentlichte Tatsachenmitteilung kann bis 4. Februar 2027 beanstandet werden;
  bei einer Veröffentlichung am 31. Dezember 2026 endet die Frist am 28. Februar 2027 (§ 902 Abs 2 ABGB:
  fehlt der Tag im letzten Monat, gilt der letzte Tag des Monats). So rechnet der OGH für die
  Sechsmonatsfrist des § 8a Abs 2 MedienG (13 Os 127/95, siehe oben; `ogh_13_os_127_95`); für § 11 Abs 1
  Z 10 ist das Anwendung (Annahme 1). Die Lesart, nach der die Frist am 1. Jänner beginnt und am Tag
  derselben Zahl endet, ergäbe den 1. März 2027; ihr folgt das Modell nicht.
* **Sonntag entscheidet das Beispiel (`sonntag_annahme_entscheidet`):** Der 28. Februar 2027 ist ein
  Sonntag. Ein Begehren, das am 28. Februar 2027 einlangt, ist rechtzeitig; eines vom 1. März 2027 ist im
  Modell verspätet, aber nur unter Annahme 2. Mit § 903 Satz 3 ABGB rückte das Ende auf Montag,
  1. März 2027, und das Begehren wäre rechtzeitig.
* **Monatsrechnung (`fristEnde_eq_plusMonate`):** Für Monate 1 bis 12 ist `fristEnde` die allgemeine
  Monatsrechnung `Grundlagen.Datum.plusMonate` für zwei Monate (für ungültige Monate gilt das nicht).
* **Fristende nie vor der Veröffentlichung (`fristEnde_nicht_vorher`):** Das berechnete Fristende liegt
  für jedes Datum am oder nach dem Tag der Veröffentlichung.
* **Meinung ist nicht gegendarstellungsfähig (`meinung_kein_anspruch`):** Wertungen und persönliche
  Meinungsäußerungen sind keine Tatsachenmitteilungen im Sinn des § 9 Abs 2.
* **Jeder Ausschlussgrund schlägt durch (`ausschluss_nie_anspruch`):** Liegt einer der Gründe des
  § 11 Abs 1 oder 2 vor, besteht der Anspruch nie. Dass die Gründe tatsächlich vorliegen (Wahrheit,
  Erheblichkeit, Gleichwertigkeit), sind Parameter.
* **Fristen der Veröffentlichung (`termin_*`):** Eine Website oder tägliche Zeitung muss spätestens am
  fünften Werktag veröffentlichen; ein Monatsmagazin nur dann in der ersten Nummer, wenn das Begehren
  mindestens 14 Tage vor dem Erscheinen einlangt, sonst in der zweiten Nummer.

## Nicht modelliert

* Der Inhalt und die Form der Gegendarstellung (§ 9 Abs 3, § 13 Abs 2 bis 8: Länge, Sprache, gleicher
  Veröffentlichungswert, Einschaltungen und Weglassungen, einen Monat abrufbar), das schriftliche
  Veröffentlichungsbegehren (§ 12), das gerichtliche Verfahren bei Verweigerung (§§ 14 ff),
  Wertung, was „Tatsachenmitteilung“ im Einzelfall ist (Parameter) und was „bloß allgemein betroffen“
  heißt, der Werktag (Feiertage, Samstage) und die Ausdehnung auf den nächsten Werktag, die Fristhemmung
  und das Verhältnis zu § 11 Abs 1 Satz 2 (Tag des Erscheinens auf der Nummer).
* Die Verschiebung eines Fristendes an einem Sonntag, Feiertag, Samstag oder Karfreitag (Annahme 2) und
  damit auch ein Kalender der Feiertage.
* Welche Veröffentlichung bei „ständig abrufbar“ maßgebend ist (Datum der Abrufbarkeit), und
  die Einstellung des Verfahrens im Sinn des § 10 Abs 1 Z 1 bis 3 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MedienG.Gegendarstellung

open AustrianLawLean.Grundlagen

/-- Angaben zur Tatsachenmitteilung und zur Person, die sich dagegen wehrt. -/
structure Mitteilung where
  /-- In einem periodischen Medium verbreitet. -/
  periodischesMedium : Bool
  /-- Angabe, die ihrer Art nach auf Richtigkeit und Vollständigkeit prüfbar ist (§ 9 Abs 2
      Halbsatz 1; Parameter). -/
  pruefbar : Bool
  /-- Die wesentliche Aussage besteht nicht bloß in einer persönlichen Meinungsäußerung, einer
      Wertung oder einer Warnung (§ 9 Abs 2 Halbsatz 2; Parameter). -/
  nichtBlossMeinung : Bool
  /-- Die Person ist „nicht bloß allgemein betroffen“ (§ 9 Abs 1; Parameter). -/
  nichtBlossAllgemeinBetroffen : Bool
  deriving DecidableEq, Repr

/-- Tatsachenmitteilung im Sinn des § 9 Abs 2: prüfbar und nicht bloß Meinung. -/
def istTatsachenmitteilung (m : Mitteilung) : Bool := m.pruefbar && m.nichtBlossMeinung

/-- Die Ausschlussgründe des § 11 MedienG. -/
inductive Ausschluss where
  /-- Abs 1 Z 1: wahrheitsgetreuer Bericht über eine öffentliche Sitzung eines Vertretungskörpers. -/
  | parlamentsbericht
  /-- Abs 1 Z 2: gehörig gekennzeichnete Anzeige des geschäftlichen Verkehrs. -/
  | anzeige
  /-- Abs 1 Z 3: gesetzliche Pflicht zur Veröffentlichung der Tatsachenmitteilung. -/
  | gesetzlichePflicht
  /-- Abs 1 Z 4: Gegendarstellung, auch nur teilweise, ihrem Inhalt nach unwahr. -/
  | unwahr
  /-- Abs 1 Z 5: Tatsachenmitteilung für den Betroffenen unerheblich. -/
  | unerheblich
  /-- Abs 1 Z 6: Veröffentlichung gibt die Behauptung des Betroffenen gleichwertig wieder. -/
  | behauptungWiedergegeben
  /-- Abs 1 Z 7: angemessene Gelegenheit zur Stellungnahme nicht genutzt. -/
  | stellungnahmeNichtGenutzt
  /-- Abs 1 Z 8: bereits gleichwertige redaktionelle Richtigstellung. -/
  | richtigstellungVorher
  /-- Abs 1 Z 9: bereits gleichwertige Gegendarstellung erwirkt. -/
  | bereitsGegendarstellung
  /-- Abs 1 Z 10: nicht binnen zwei Monaten eingelangt. -/
  | verspaetet
  /-- Abs 2: strafbare Handlung oder Verletzung des höchstpersönlichen Lebensbereichs. -/
  | strafbarOderHoechstpersoenlich
  deriving DecidableEq, Repr

/-- Ergebnis zu § 9. -/
inductive Anspruch where
  /-- Anspruch auf unentgeltliche Veröffentlichung einer Gegendarstellung. -/
  | anspruch
  /-- Keine Tatsachenmitteilung in einem periodischen Medium (§ 9 Abs 1 und 2). -/
  | keineTatsachenmitteilung
  /-- Nur allgemein betroffen (§ 9 Abs 1). -/
  | nurAllgemeinBetroffen
  /-- Ausgeschlossen durch den genannten Grund (§ 11). -/
  | ausgeschlossen (grund : Ausschluss)
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 10 MedienG mit § 902 Abs 2 ABGB: Ende der Zweimonatsfrist. Die Frist beginnt mit
    Ablauf des Tages der Veröffentlichung (Tag der Veröffentlichung zählt nicht); sie endet an dem
    Tag im übernächsten Monat, der der Zahl nach dem Tag der Veröffentlichung entspricht, fehlt er,
    am letzten Tag dieses Monats. So rechnet OGH 13 Os 127/95 die Frist des § 8a Abs 2 MedienG
    (Anwendung auf Z 10, Annahme 1). Ein Ende an einem Sonntag oder Feiertag wird nicht verschoben
    (Annahme 2, ausgewiesen; mit § 903 Satz 3 ABGB rückte es auf den nächsten Werktag). -/
def fristEnde (veroeffentlicht : Datum) : Datum :=
  let m := veroeffentlicht.monat + 2
  let j := if m > 12 then veroeffentlicht.jahr + 1 else veroeffentlicht.jahr
  let mm := if m > 12 then m - 12 else m
  ⟨j, mm, min veroeffentlicht.tag (Datum.tageImMonat j mm)⟩

/-- Das Fristende liegt nie vor dem Tag der Veröffentlichung. -/
theorem fristEnde_nicht_vorher (d : Datum) :
    Datum.le d (fristEnde d) = true := by
  unfold fristEnde Datum.le
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  split
  · left; omega
  · right; exact ⟨rfl, Or.inl (by omega)⟩

/-- Beispiele zum Fristende: normaler Tag, Jahreswechsel, kurzer Monat, Schaltjahr. -/
theorem frist_ende_beispiele :
    fristEnde ⟨2026, 12, 4⟩ = ⟨2027, 2, 4⟩ ∧ fristEnde ⟨2026, 12, 31⟩ = ⟨2027, 2, 28⟩ ∧
    fristEnde ⟨2026, 10, 31⟩ = ⟨2026, 12, 31⟩ ∧ fristEnde ⟨2027, 12, 30⟩ = ⟨2028, 2, 29⟩ ∧
    fristEnde ⟨2026, 3, 31⟩ = ⟨2026, 5, 31⟩ := by
  decide

/-- Für Monate 1 bis 12 ist `fristEnde` die allgemeine Monatsrechnung mit Klemmregel
    (`Grundlagen.Datum.plusMonate`, § 902 Abs 2 ABGB) für zwei Monate; mit derselben Rechnung ist
    `ogh_13_os_127_95` nachgerechnet. -/
theorem fristEnde_eq_plusMonate (d : Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) :
    fristEnde d = Datum.plusMonate d 2 := by
  obtain ⟨j, m, t⟩ := d
  simp only at h1 h2
  simp only [fristEnde, Datum.plusMonate]
  by_cases h : m + 2 > 12
  · have e1 : (m - 1 + 2) / 12 = 1 := by omega
    have e2 : (m - 1 + 2) % 12 + 1 = m + 2 - 12 := by omega
    simp [h, e1, e2]
  · have e1 : (m - 1 + 2) / 12 = 0 := by omega
    have e2 : (m - 1 + 2) % 12 + 1 = m + 2 := by omega
    simp [h, e1, e2]

/-- OGH 13 Os 127/95 nachgerechnet (Sechsmonatsfrist des § 8a Abs 2 MedienG): Der Artikel erschien am
    31. August 1993, die Frist endete mit Ablauf des 28. Februar 1994 (der 31. fehlt im Februar), der
    am 1. März 1994 eingelangte Antrag war verspätet. Die Gegenlesart (Beginn am Folgetag, 1. September
    1993, Ende am Tag derselben Zahl) ergäbe den 1. März 1994, und der Antrag wäre rechtzeitig gewesen;
    so hat der OGH nicht gerechnet. -/
theorem ogh_13_os_127_95 :
    Datum.plusMonate ⟨1993, 8, 31⟩ 6 = ⟨1994, 2, 28⟩ ∧
    Datum.le ⟨1994, 3, 1⟩ (Datum.plusMonate ⟨1993, 8, 31⟩ 6) = false ∧
    Datum.plusMonate (Datum.folgetag ⟨1993, 8, 31⟩) 6 = ⟨1994, 3, 1⟩ := by
  decide

/-- Frist gewahrt: Das Begehren ist spätestens am Fristende beim Medieninhaber eingelangt. -/
def rechtzeitig (veroeffentlicht eingelangt : Datum) : Bool :=
  Datum.le eingelangt (fristEnde veroeffentlicht)

/-- Fristende bei fehlendem Tag, beidseitig an der Grenze (§ 11 Abs 1 Z 10 MedienG, § 902 Abs 2 ABGB):
    Veröffentlichung am 31. Dezember 2026, ein Begehren vom 28. Februar 2027 ist rechtzeitig, eines vom
    1. März 2027 verspätet (nur unter Annahme 2: der 28. Februar 2027 ist ein Sonntag, siehe
    `sonntag_annahme_entscheidet`). Die Gegenlesart (Beginn am 1. Jänner, Ende am Tag derselben Zahl) ergäbe den
    1. März 2027; das Modell folgt ihr nicht (`ogh_13_os_127_95`). -/
theorem frist_monatsende_grenze :
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = false ∧
    Datum.plusMonate (Datum.folgetag ⟨2026, 12, 31⟩) 2 = ⟨2027, 3, 1⟩ := by
  decide

/-- Annahme 2 entscheidet das Beispiel (Spannung im Dateikopf): Nach einer Veröffentlichung am
    31. Dezember 2026 fällt das Fristende auf einen Sonntag (`Grundlagen.Datum.wochentag` 6), der
    nächste Tag ist Montag, 1. März 2027 (Wochentag 0). Im Modell (ohne Verschiebung) ist ein Begehren,
    das am 1. März einlangt, verspätet; verschöbe § 903 Satz 3 ABGB das Ende auf diesen Werktag, läge es
    noch innerhalb der Frist. -/
theorem sonntag_annahme_entscheidet :
    Datum.wochentag (fristEnde ⟨2026, 12, 31⟩) = 6 ∧
    Datum.folgetag (fristEnde ⟨2026, 12, 31⟩) = ⟨2027, 3, 1⟩ ∧
    Datum.wochentag ⟨2027, 3, 1⟩ = 0 ∧
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = false ∧
    Datum.le ⟨2027, 3, 1⟩ (Datum.folgetag (fristEnde ⟨2026, 12, 31⟩)) = true := by
  decide

/-- Prüfung des Anspruchs nach § 9 und § 11. `gruende` sind die vorliegenden Ausschlussgründe
    (Parameter; Z 10 wird aus den Daten berechnet). -/
def pruefe (m : Mitteilung) (veroeffentlicht eingelangt : Datum) (gruende : List Ausschluss) :
    Anspruch :=
  if !(m.periodischesMedium && istTatsachenmitteilung m) then .keineTatsachenmitteilung
  else if !m.nichtBlossAllgemeinBetroffen then .nurAllgemeinBetroffen
  else
    match gruende.head? with
    | some g => .ausgeschlossen g
    | none =>
        if rechtzeitig veroeffentlicht eingelangt then .anspruch else .ausgeschlossen .verspaetet

/-- Meinung (nicht prüfbar oder bloße Wertung) ergibt nie einen Anspruch. -/
theorem meinung_kein_anspruch (m : Mitteilung) (v e : Datum) (g : List Ausschluss)
    (h : istTatsachenmitteilung m = false) : pruefe m v e g = .keineTatsachenmitteilung := by
  simp [pruefe, h]

/-- Ist ein Ausschlussgrund aus § 11 gegeben, besteht nie ein Anspruch. -/
theorem ausschluss_nie_anspruch (m : Mitteilung) (v e : Datum) (a : Ausschluss) (rest : List Ausschluss) :
    pruefe m v e (a :: rest) ≠ .anspruch := by
  unfold pruefe
  split <;> simp
  split <;> simp

/-- Ein Anspruch besteht nur, wenn alle Voraussetzungen vorliegen: periodisches Medium,
    Tatsachenmitteilung, nicht bloß allgemeine Betroffenheit, kein Ausschlussgrund, rechtzeitig. -/
theorem anspruch_gdw (m : Mitteilung) (v e : Datum) (g : List Ausschluss) :
    pruefe m v e g = .anspruch ↔
      (m.periodischesMedium = true ∧ istTatsachenmitteilung m = true ∧
        m.nichtBlossAllgemeinBetroffen = true ∧ g = [] ∧ rechtzeitig v e = true) := by
  cases hp : m.periodischesMedium <;> cases ht : istTatsachenmitteilung m <;>
    cases hn : m.nichtBlossAllgemeinBetroffen <;> cases g <;> cases hr : rechtzeitig v e <;>
    simp [pruefe, hp, ht, hn, hr]

/-- Beispielmitteilung: Zeitung behauptet, ein Gastwirt habe sein Lokal ohne Konzession geführt (prüfbar,
    keine Meinung, nicht bloß allgemein betroffen). -/
def zeitungsbericht : Mitteilung :=
  { periodischesMedium := true, pruefbar := true, nichtBlossMeinung := true,
    nichtBlossAllgemeinBetroffen := true }

/-- Nicht-Leerheit: alle Ausgänge kommen vor. -/
example :
    pruefe zeitungsbericht ⟨2026, 12, 4⟩ ⟨2027, 2, 4⟩ [] = .anspruch ∧
    pruefe zeitungsbericht ⟨2026, 12, 4⟩ ⟨2027, 2, 5⟩ [] = .ausgeschlossen .verspaetet ∧
    pruefe zeitungsbericht ⟨2026, 12, 4⟩ ⟨2026, 12, 10⟩ [.unwahr] = .ausgeschlossen .unwahr ∧
    pruefe { zeitungsbericht with nichtBlossMeinung := false } ⟨2026, 12, 4⟩ ⟨2026, 12, 10⟩ []
      = .keineTatsachenmitteilung ∧
    pruefe { zeitungsbericht with nichtBlossAllgemeinBetroffen := false } ⟨2026, 12, 4⟩ ⟨2026, 12, 10⟩ []
      = .nurAllgemeinBetroffen := by
  decide

/-- Gründe für die Nachträgliche Mitteilung nach § 10 Abs 1: Ausgang des Verfahrens. -/
inductive Ausgang where
  /-- Z 1: Staatsanwaltschaft hat von der Verfolgung abgesehen und das Ermittlungsverfahren
      eingestellt. -/
  | einstellungStaatsanwaltschaft
  /-- Z 2: Staatsanwaltschaft ist von der Verfolgung zurückgetreten. -/
  | ruecktrittStaatsanwaltschaft
  /-- Z 3: Gericht hat das Strafverfahren eingestellt. -/
  | einstellungGericht
  /-- Z 4: Angeklagter freigesprochen. -/
  | freispruch
  /-- Anderer Ausgang (zum Beispiel Verurteilung, Diversion, noch laufend). -/
  | anderer
  deriving DecidableEq, Repr

/-- § 10 Abs 1 MedienG: Anspruch auf nachträgliche Mitteilung, wenn über die Person berichtet wurde, sie
    sei verdächtig oder es werde gegen sie ein Strafverfahren geführt, und das Verfahren auf eine der
    vier Arten geendet hat. Eine Frist von zwei Monaten ab Kenntnis (§ 11 Abs 1 Z 10) bleibt außer
    Betracht. -/
def nachtraeglicheMitteilung (berichtetVerdachtOderVerfahren : Bool) (a : Ausgang) : Bool :=
  berichtetVerdachtOderVerfahren && a != .anderer

/-- Nicht-Leerheit: Freispruch ja, anderer Ausgang oder fehlender Bericht nein. -/
example :
    nachtraeglicheMitteilung true .freispruch = true ∧
    nachtraeglicheMitteilung true .einstellungStaatsanwaltschaft = true ∧
    nachtraeglicheMitteilung true .anderer = false ∧
    nachtraeglicheMitteilung false .freispruch = false := by
  decide

/-- Wie oft das Medium erscheint (für § 13 Abs 1). -/
inductive Erscheinen where
  /-- Täglich, mindestens fünfmal in der Woche, oder ständig abrufbar (Website). -/
  | taeglichOderStaendig
  /-- Monatlich oder in längeren Zeitabschnitten. -/
  | monatlichOderLaenger
  /-- Alle anderen Fälle (zum Beispiel wöchentlich). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Zeitpunkt der Veröffentlichung nach § 13 Abs 1. -/
inductive Termin where
  /-- Spätestens am fünften Werktag (Z 1). -/
  | spaetestensFuenfterWerktag
  /-- In der ersten Nummer oder Programmausstrahlung (Z 2). -/
  | ersteNummer
  /-- Spätestens in der zweiten Nummer nach dem Tag des Einlangens (Z 3). -/
  | zweiteNummer
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Z 1 bis 3 MedienG. `tageVorErscheinen` sind die Tage zwischen Einlangen und dem
    Erscheinen der nächsten Nummer. -/
def termin (e : Erscheinen) (tageVorErscheinen : Nat) : Termin :=
  match e with
  | .taeglichOderStaendig => .spaetestensFuenfterWerktag
  | .monatlichOderLaenger => if 14 ≤ tageVorErscheinen then .ersteNummer else .zweiteNummer
  | .sonstige => .zweiteNummer

/-- Beispiele zu § 13 Abs 1: eine Website, ein Monatsmagazin mit 14 Tagen Vorlauf, mit 13 Tagen
    Vorlauf und eine Wochenzeitung. -/
theorem termin_beispiele :
    termin .taeglichOderStaendig 0 = .spaetestensFuenfterWerktag ∧
    termin .monatlichOderLaenger 14 = .ersteNummer ∧
    termin .monatlichOderLaenger 13 = .zweiteNummer ∧
    termin .sonstige 30 = .zweiteNummer := by
  decide

/-- Ein früheres Einlangen macht den Termin nie später: Bei Monatsmedien rückt die Veröffentlichung
    von der zweiten in die erste Nummer, sobald das Begehren 14 Tage vor dem Erscheinen eingelangt ist. -/
theorem termin_mit_vorlauf_nie_spaeter (t1 t2 : Nat) (h : t1 ≤ t2) :
    termin .monatlichOderLaenger t1 = .ersteNummer →
      termin .monatlichOderLaenger t2 = .ersteNummer := by
  simp only [termin]
  by_cases h1 : 14 ≤ t1 <;> by_cases h2 : 14 ≤ t2 <;> simp [h1, h2] <;> omega

end AustrianLawLean.MedienG.Gegendarstellung
