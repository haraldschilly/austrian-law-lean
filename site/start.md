# Österreichisches Recht in Lean 4

<div class="warnung" id="haftungsausschluss">
<b>Inoffiziell, keine Rechtsauskunft.</b> Ein privates Hobbyprojekt, ohne Verbindung zur Republik
Österreich, zum Parlament, zum Bundeskanzleramt, zum RIS oder einer anderen Behörde. Die Modelle sind bewusst
stark vereinfacht und können falsch sein. Ein Beweis zeigt nur, dass eine Aussage <i>im Modell</i> gilt, nicht,
dass das Modell das Gesetz richtig wiedergibt. Verbindlich sind ausschließlich die im Bundesgesetzblatt
kundgemachten Texte. Für rechtliche Fragen: eine Rechtsanwältin, ein Rechtsanwalt oder eine Beratungsstelle.
</div>

<!-- EINSTIEG -->

## Worum es geht

Gesetze bestehen zum großen Teil aus Definitionen und Regeln, die aufeinander verweisen. Dieses Projekt schreibt
solche Regeln in [Lean 4](https://lean-lang.org) auf, einer Programmiersprache, in der man auch mathematische
Beweise führen kann. Dann werden **Sätze über die Regeln bewiesen**, und Lean prüft jeden Beweis Schritt für
Schritt. Ein falscher Beweis wird nicht angenommen.

Ein kleines Beispiel. Art 44 Abs 1 B-VG verlangt für ein Verfassungsgesetz „eine Mehrheit von zwei Dritteln der
abgegebenen Stimmen“. In Lean:

```lean
def beschlossen (anwesend ja nein : Nat) : Prop :=
  2 * anwesend ≥ mitglieder ∧ 0 < ja ∧ 3 * ja ≥ 2 * (ja + nein) ∧ ja + nein ≤ anwesend

/-- Wenn mehr als ein Drittel der abgegebenen Stimmen Nein ist, scheitert der Beschluss. -/
theorem sperrminoritaet (a j n : Nat) (h : 3 * n > j + n) : ¬ beschlossen a j n := by
  unfold beschlossen; omega
```

Der Satz gilt für *alle* denkbaren Abstimmungen, nicht nur für ein paar ausprobierte. Und schon das Aufschreiben
zwingt zur Genauigkeit: Die Zahl der Mitglieder des Nationalrates, 183, steht nicht im B-VG, sondern in § 1 der
Nationalrats-Wahlordnung.

## Was dabei herauskommt

Formalisieren macht Dinge sichtbar, die beim Lesen leicht untergehen. Drei Beispiele:

- **Zwei Stichtage beim Wahlrecht.** Das Alter zählt am Wahltag, die Staatsbürgerschaft am Stichtag (§ 21 Abs 2
  NRWO). „Mein Kind ist 16, darf es wählen?“ ist erst beantwortbar, wenn klar ist, *wann* es 16 ist.
- **Die Rundung schlägt den Tarif.** Ohne Rundung bedeutet mehr Einkommen nie weniger netto, das ist bewiesen.
  Weil die festgesetzte Einkommensteuer auf volle Euro gerundet wird (§ 39 Abs 3 EStG), kann im Modell ein Cent
  mehr Einkommen 99 Cent weniger netto bedeuten. Mehr als einen Euro kostet die Rundung nie, auch das ist bewiesen.
- **Zwei Wege zum Ja.** Wohnungseigentümer beschließen mit der Mehrheit aller Anteile oder mit zwei Dritteln der
  abgegebenen Stimmen, die zugleich ein Drittel aller Anteile sind (§ 24 Abs 4 WEG). Bewiesen ist: Keiner der
  Wege umfasst den anderen, ein Antrag und sein Gegenteil können nie beide durchgehen, und wer dagegen ist, muss
  Nein stimmen, denn Wegbleiben kann den Beschluss durchgehen lassen.

Alle 97 Befunde, nach Themen geordnet, stehen auf der Seite [Befunde](befunde.html).

## Fragen an das Gesetz

Mit den erfassten Regeln kann man Fragen stellen, etwa: „Meine Tochter ist am Wahltag 16. Darf sie wählen?“ Die
Frage wird zu einer Aussage, die Antwort zu einem Beweis, den Lean prüft. Wie das geht und was dabei zu beachten
ist, steht auf der Seite [Fragen](fragen.html).

## Fälle

Ein Fall ist ein Sachverhalt wie in einer Prüfung im Jusstudium, gelöst quer über mehrere Gesetze; jeder Schritt der
Lösung ist ein Satz, den Lean beweist. Beispiele aus den sieben Themen:

- **Familie und Erbe:** [Patchwork-Nachlass](faelle/erbfall-patchwork.html), [Schenkung vor dem Tod](faelle/schenkung-vor-dem-tod.html), [Namensrecht](faelle/namensrecht.html)
- **Ausbildung, Arbeit und Soziales:** [Lehre mit 16](faelle/lehrling.html), [Krankenstand und Kündigung](faelle/krankenstand-kuendigung.html), [Pflegegeld](faelle/pflegegeld.html)
- **Wohnen und Bauen:** [Erste Wohnung](faelle/erste-wohnung.html), [Altbauwohnung](faelle/altbauwohnung.html), [Wallbox in der Tiefgarage](faelle/wallbox.html)
- **Kauf, Eigentum und Schulden:** [E-Bike der Großmutter](faelle/e-bike.html), [Lohnpfändung](faelle/lohnpfaendung.html), [Phishing](faelle/phishing.html)
- **Unternehmen und Steuern:** [FlexCo gründen](faelle/flex-co.html), [Bitcoin und der Stichtag 1. März 2021](faelle/kryptowaehrungen.html), [Wegzugsbesteuerung](faelle/wegzugsbesteuerung.html)
- **Strafe und Verwaltung:** [Notwehr und der 15-jährige Komplize](faelle/einbruch-und-notwehr.html), [Verkehrskontrolle](faelle/verkehrskontrolle.html), [Neues Auto in Wien](faelle/autokauf.html)
- **Staat und Bürger:** [Weg zur Staatsbürgerschaft](faelle/einbuergerung.html), [Untersagte Versammlung](faelle/versammlung.html), [Zivildienst](faelle/zivildienst.html)

Alle Fälle stehen auf der Seite [Fälle](faelle.html).

## Praxisfälle

Lean prüft, dass das Modell in sich stimmt; ob es der Wirklichkeit entspricht, zeigen Tests aus der echten Welt. Ein
**Praxisfall** nimmt eine Entscheidung von OGH, VwGH oder VfGH mit bekanntem Ergebnis, setzt den Sachverhalt und die
Wertungen des Gerichts in das Modell ein und vergleicht das Ergebnis mit dem Spruch. Gewählt werden nur Entscheidungen
auf gefestigter Rechtsprechung (ein Rechtssatz mit mehreren Entscheidungen) und nur, wenn alles Nötige modelliert ist;
geht ein Fall nicht auf, wird er nicht passend gemacht, sondern das Modell korrigiert oder die Abweichung als Spannung
festgehalten. Mehr auf der Seite [Praxisfälle](praxisfaelle.html).

## Steuern und Abgaben

Wie viele Steuern, Abgaben und Gebühren gibt es in Österreich, und auf welchem Gesetz beruhen sie? Die Übersicht
[Steuern und Abgaben](steuern.html) listet sie nach Gruppen auf, jede mit Gesetz, Paragraph und Link in den Text im RIS,
mit Satz oder Betrag nur dort, wo er im Gesetz gelesen wurde, und mit dem Hinweis, ob das Projekt sie im Modell
nachrechnet. Für die oft genannte Zahl „über 100 Steuern“ gibt es keine Quelle; die Seite sagt, was sie zählt.

## Dokumentenprüfungen

Neben einzelnen Fragen und Prüfungsfällen lassen sich auch konkrete Dokumente als Datenstruktur erfassen und
zweistufig prüfen — zuerst auf Vollständigkeit der gesetzlichen Pflichtinhalte, dann auf Rechtskonformität gegen
zwingendes Recht und OGH-Rechtsprechung. Umgesetzt sind bisher Vereinsstatuten (VerG 2002 samt vier
OGH-Rechtssätzen), Wohnungsmietverträge (MRG, ABGB, KSchG inkl. der 5-Jahres-Mindestbefristung für Unternehmer
seit 1. Jänner 2026 samt sieben OGH-Rechtssätzen), Online-Shop-AGB (FAGG, VGG inkl. „Recht auf Reparatur“
2026 mit 36 Monaten Gewährleistung bei Verbesserung, KSchG samt sechs OGH-Rechtssätzen) und Arbeitsverträge /
Dienstzettel (AngG, ABGB § 1159 inkl. freie Dienstnehmer 2026, UrlG, AZG, AVRAG § 2 i. d. F. 2024 samt acht
OGH-Rechtssätzen). Mehr auf der Seite
[Prüfungen](pruefungen.html). Wie man den Mietvertrags-Check selbst laufen lässt, mit Eingabe, Befehl und
vollständiger Ausgabe, zeigt die Seite [Ausprobieren](ausprobieren.html).

## Papers

Drei Papers beschreiben das Projekt und zwei Anwendungen (jeweils das PDF der neuesten Version):

- [Technischer Bericht: Österreichisches Recht in Lean 4](https://github.com/haraldschilly/austrian-law-lean/releases/download/bericht-neueste/oesterreichisches-recht-in-lean4.pdf)
- [Vergessene Übergangsregel oder eingebaute Formel? Die Klebevignette nach dem 1. Dezember 2026](https://github.com/haraldschilly/austrian-law-lean/releases/download/vignette-neueste/vergessene-uebergangsregel.pdf)
- [Dual-Use-Verträge, formalisiert (zu Huber, ALJ 2018)](https://github.com/haraldschilly/austrian-law-lean/releases/download/huber-2018-neueste/dual-use-vertraege-formalisiert.pdf)

## Wie weit ist das Projekt?

Auf der [Karte](karte.html) ist jedes geltende Gesetz des Bundes und der Länder ein Kasten (Fläche = Zahl der Dokumente im
RIS). Grün sind die Gesetze, aus denen das Projekt Bestimmungen formalisiert hat. Die Karte ist interaktiv und zeigt
den Umfang, nicht die Qualität.

[![Karte aller geltenden RIS-Dokumente je Gesetz](umfang.svg)](karte.html)

## Was bisher erfasst ist

Aktuell umfasst das Projekt <!-- KENNZAHLEN --> (Rechtsstand <!-- STAND -->). Die vollständige, laufend
wachsende Tabelle aller formalisierten Gesetze, Paragraphen und wichtigsten Sätze steht auf der eigenen
Übersichtsseite [Was bisher erfasst ist](inhalt.html).

Jede Datei beginnt mit dem zitierten Wortlaut aus dem [RIS](https://www.ris.bka.gv.at) und einer Liste dessen, was
**nicht** modelliert ist. Ziele und nächste Schritte stehen im [Plan](plan.html).

## Wie geprüft wird

- Lean prüft jeden Beweis mit seinem Kernel. Es gibt kein `sorry` (unbewiesene Lücke), kein zusätzliches Axiom und
  kein `native_decide` (Rechnen am Kernel vorbei). Das prüft die CI bei jeder Änderung.
- Jeder zitierte Gesetzestext kommt aus dem RIS, nicht aus dem Gedächtnis.
- **Aktualität:** Die Datei [`stand.json`](stand.json) hält fest, welche Fassung jeder Bestimmung zitiert wird.
  Ein Abgleich mit dem RIS meldet neue und schon angekündigte Fassungen sowie neue Rechtsprechung.
  Rechtsstand: <!-- STAND -->.

## Quellen und Lizenz

Code: Apache License 2.0. Gesetzestexte und Rechtsprechung: Rechtsinformationssystem des Bundes (RIS),
<https://www.ris.bka.gv.at>, Lizenz CC BY 4.0; die OGD-Daten des RIS sind nicht die authentische Fassung.
Hinweise auf Fehler im Modell sind sehr willkommen, gerne als
[Issue auf GitHub](https://github.com/haraldschilly/austrian-law-lean/issues).
