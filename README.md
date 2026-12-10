# austrian-law-lean

[![Lean build](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/lean.yml/badge.svg)](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/lean.yml)
[![Webseite](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/docs.yml/badge.svg)](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/docs.yml)
[![Papers](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/paper.yml/badge.svg)](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/paper.yml)
[![Online](https://img.shields.io/badge/Webseite-dev.harald.schil.ly-blue)](https://dev.harald.schil.ly/austrian-law-lean/)
[![Lizenz](https://img.shields.io/badge/Lizenz-Apache%202.0-lightgrey)](LICENSE)

Österreichisches Recht in [Lean 4](https://lean-lang.org) formalisieren: ein Hobbyprojekt.

> [!WARNING]
> **Haftungsausschluss: inoffiziell, keine Rechtsauskunft.**
>
> Dies ist ein privates Hobby- und Experimentierprojekt. Es ist **keine offizielle Veröffentlichung** und steht in
> **keiner Verbindung** zur Republik Österreich, zum Parlament, zum Bundeskanzleramt, zum RIS oder zu einer anderen
> Behörde oder Institution.
>
> Die Modelle hier sind **bewusst stark vereinfacht und können falsch sein**. Ein Lean-Beweis zeigt nur, dass ein
> Satz **im Modell** gilt, nicht, dass das Modell das Gesetz richtig wiedergibt. Nichts hier ist Rechtsberatung oder
> eine verbindliche Auslegung. Verbindlich sind ausschließlich die im Bundesgesetzblatt bzw. in den
> Landesgesetzblättern kundgemachten Texte. Für rechtliche Fragen wende dich an eine Rechtsanwältin, einen
> Rechtsanwalt oder eine Beratungsstelle.
>
> Nutzung auf eigene Verantwortung, ohne Gewähr und ohne Haftung (siehe auch [LICENSE](LICENSE), §§ 7 und 8).

**Webseite:** <https://dev.harald.schil.ly/austrian-law-lean/>, mit Einführung, allen Modulen, Befunden und Fragen
(Übersicht unter [Inhalt](#inhalt)).

## Worum es geht

Gesetze bestehen zum großen Teil aus Definitionen und Regeln, die aufeinander verweisen. Die Idee: diese
Definitionen in Lean aufschreiben und dann **Sätze über sie beweisen**, zum Beispiel:

- **Nicht-Leerheit:** Eine Ausnahme oder ein Tatbestand kann überhaupt eintreten (es gibt einen passenden Sachverhalt).
- **Widerspruchsfreiheit:** Zwei Regeln verlangen nicht gleichzeitig Unvereinbares.
- **Lückenlosigkeit:** Jeder Fall wird von irgendeiner Regel erfasst.
- **Eigenschaften:** etwa „ein Nichteigentümer kann kein Eigentum übertragen, außer in den Fällen des § 367 ABGB“.

Schon das Aufschreiben zwingt zur Genauigkeit. Ein Beispiel aus diesem Repo: Das Quorum für Verfassungsgesetze
(Art 44 B-VG) hängt von der Zahl der Mitglieder des Nationalrates ab. Diese Zahl (183) steht aber nicht im B-VG,
sondern in § 1 der Nationalrats-Wahlordnung 1992.

Grenzen, die bewusst in Kauf genommen werden: Unbestimmte Rechtsbegriffe („angemessen“, „wichtiger Grund“),
Ermessen und Auslegung durch Gerichte lassen sich nicht ausdefinieren. Sie werden, wo nötig, als Parameter
modelliert. Gerade das macht sichtbar, wo das Recht auf menschliche Wertung angewiesen ist.

Ziele, Struktur und Langfrist-Plan stehen in [PLAN.md](PLAN.md), die Arbeitsweise für Agenten in
[AGENTS.md](AGENTS.md).

## Wie weit ist das Projekt?

Die Karte zeigt alle geltenden Rechtsvorschriften des RIS, je Gesetz ein Kasten, die Fläche ist die Zahl der Dokumente
(meist Paragraphen). **Grün sind die Gesetze, aus denen das Projekt Bestimmungen formalisiert hat.** Sie zeigt den
Umfang, nicht die Qualität. Auf der Webseite gibt es sie [interaktiv](https://dev.harald.schil.ly/austrian-law-lean/karte.html)
(Hover, Klick, Zoom, Suche).

[![Karte aller geltenden RIS-Dokumente je Gesetz, grün die formalisierten Gesetze](site/umfang.svg)](https://dev.harald.schil.ly/austrian-law-lean/karte.html)

Erzeugt mit `tools/ris_umfang.py` (Zählung im RIS) und `tools/umfang_karte.py` (Zeichnung).

## Inhalt

Was erfasst ist und was dabei herauskam, steht auf der Webseite, nach Themen gegliedert:

- [Was bisher erfasst ist](https://dev.harald.schil.ly/austrian-law-lean/inhalt.html): alle Module, je Gesetz eine Seite mit Bestimmungen und Sätzen
- [Befunde](https://dev.harald.schil.ly/austrian-law-lean/befunde.html): was die Formalisierung über das Recht zeigt
- [Spannungen](https://dev.harald.schil.ly/austrian-law-lean/spannungen.html): wo Wortlaut, Rechtsprechung und Materialien auseinandergehen
- [Fragen an das Gesetz](https://dev.harald.schil.ly/austrian-law-lean/fragen.html), [Fälle](https://dev.harald.schil.ly/austrian-law-lean/faelle.html) und [Prüfungen](https://dev.harald.schil.ly/austrian-law-lean/pruefungen.html) von Dokumenten
- [Plan](https://dev.harald.schil.ly/austrian-law-lean/plan.html), [API-Dokumentation](https://dev.harald.schil.ly/austrian-law-lean/docs/) (doc-gen4), [Deklarationskarte](https://dev.harald.schil.ly/austrian-law-lean/leanviz/) (LeanViz)

Die Quelle der Modultabelle ist [`site/module.md`](site/module.md). Jede Lean-Datei beginnt mit dem zitierten
Wortlaut und einer Liste dessen, was **nicht** modelliert ist.

## Papers

Die PDFs baut GitHub Actions bei jedem Tag `<paper>-vN.M` (`.github/workflows/paper.yml`). Der Link auf
`<paper>-neueste` zeigt immer auf die neueste Version (stabiler Link auf das PDF); jede Version hat außerdem ein eigenes Release.

* **Technischer Bericht:** *Österreichisches Recht in Lean 4. Eine formale Bibliothek und ihre Anwendung auf die
  Prüfung von Wohnungsmietverträgen* (Harald Schilly, Claude). Quelle: [`paper/`](paper/), neueste Version:
  [oesterreichisches-recht-in-lean4.pdf](https://github.com/haraldschilly/austrian-law-lean/releases/download/bericht-neueste/oesterreichisches-recht-in-lean4.pdf)
  (Tag `bericht-vN.M`). Die Zahlen über die Bibliothek erzeugt `tools/paper_zahlen.py` aus den Quellen
  (`paper/zahlen.tex`); die CI zählt vor dem Build nach.
* **Huber 2018 formalisiert:** *Dual-Use-Verträge formalisiert* (Formalisierung des Aufsatzes von Katharina Huber
  zu Dual-Use-Verträgen, ALJ 2018). Quelle: [`Literatur/huber-2018/`](Literatur/huber-2018/), neueste Version:
  [dual-use-vertraege-formalisiert.pdf](https://github.com/haraldschilly/austrian-law-lean/releases/download/huber-2018-neueste/dual-use-vertraege-formalisiert.pdf)
  (Tag `huber-2018-vN.M`).
* **Vignette:** *Vergessene Übergangsregel oder eingebaute Formel? Die Klebevignette nach dem 1. Dezember 2026* (Harald
  Schilly, Claude). Quelle: [`paper/vignette/`](paper/vignette/), neueste Version:
  [vergessene-uebergangsregel.pdf](https://github.com/haraldschilly/austrian-law-lean/releases/download/vignette-neueste/vergessene-uebergangsregel.pdf)
  (Tag `vignette-vN.M`).

## Bauen

Nur Lean-Core, ohne Mathlib. Die Lean-Version steht in [`lean-toolchain`](lean-toolchain).

```sh
lake build AustrianLawLean --wfail   # jede Warnung, auch `sorry`, lässt den Build scheitern
verify/check_sources.sh              # jede Datei importiert, kein Umgehen des Kernels
lake env lean verify/Axioms.lean     # nur die drei Standardaxiome propext, Classical.choice, Quot.sound
python3 verify/test_ris.py           # Offline-Tests für tools/ris.py und stand.json
```

Die CI ([`.github/workflows/lean.yml`](.github/workflows/lean.yml)) führt alle vier bei jedem Push aus.
Kein `sorry`, kein `axiom`, kein `native_decide`.

## Gesetzestexte aus dem RIS holen

Das Rechtsinformationssystem des Bundes (RIS) bietet eine offene Schnittstelle (Open Government Data) ohne
Anmeldung. [`tools/ris.py`](tools/ris.py) holt damit den geltenden Text einer Bestimmung (nur Python-Standardbibliothek):

```sh
python3 tools/ris.py "Allgemeines bürgerliches Gesetzbuch" § 380
python3 tools/ris.py "Bundes-Verfassungsgesetz" Art 44
python3 tools/ris.py "Staatsgrundgesetz" Art 5 --datum 2020-01-01
python3 tools/ris.py "Wiener Jugendschutzgesetz 2002" § 11a --land Wien     # Landesrecht
python3 tools/ris.py gesetz "Wiener Jugendschutzgesetz 2002" --land Wien     # alle Bestimmungen eines Gesetzes
```

Rechtsprechung zu einer Norm (Rechtssätze mit RS-Nummer und ECLI; `--text` holt auch den Wortlaut):

```sh
python3 tools/ris.py judikatur "ABGB §367"                           # OGH und andere ordentliche Gerichte
python3 tools/ris.py judikatur "EStG 1988 §33" --gericht Vwgh --text
python3 tools/ris.py judikatur "B-VG Art44" --gericht Vfgh
```

Ist das Modell noch aktuell? [`stand.json`](stand.json) hält fest, welche Fassungen wir zitieren und bis wann
alles aufgearbeitet ist. `python3 tools/ris.py stand` meldet neue und schon angekündigte Fassungen sowie neue
Rechtsprechung, und `python3 tools/ris.py aenderungen --tage 30 --pakete` sucht im Bundesgesetzblatt (`BgblAuth`)
nach neuen Bundesgesetzen und Novellen für künftige Arbeitspakete (Ablauf in [PLAN.md](PLAN.md) und
[AGENTS.md](AGENTS.md)).

Bitte sparsam abfragen; größere Abrufe ersucht das RIS vorab per E-Mail zu melden (siehe OGD-FAQ unten).

## Quellen und Lizenzen

- **Code** in diesem Repo: [Apache License 2.0](LICENSE).
- **Zitierte Gesetzestexte**: Quelle Rechtsinformationssystem des Bundes (RIS), <https://www.ris.bka.gv.at>,
  Lizenz [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.de). Die OGD-Daten des RIS sind nicht die
  authentische Fassung. Gesetzestexte selbst sind nach § 7 UrhG frei, die Zitate sind teilweise gekürzt.

## Links: Österreich

Offene Daten:

- [RIS: Open Government Data](https://ris.bka.gv.at/UI/Ogd.aspx): Schnittstelle, Lizenz, Dokumentation
- [RIS: OGD-FAQ (PDF)](https://www.ris.bka.gv.at/RisInfo/OGD-FAQ.pdf): Nutzungsbedingungen, Hinweise zu Massenabfragen
- [risAT](https://werkstattcodes.github.io/risAT/): R-Paket für die RIS-Schnittstelle (inoffiziell)
- [@gesetzefinden/ris](https://npmjs.org/package/@gesetzefinden/ris): TypeScript-Typen für die RIS-Schnittstelle (inoffiziell)

Law as Code in Österreich:

- [Offenes Recht](https://offenesrecht.at/): Plattform, auf der Bürgerinnen und Bürger, Organisationen und gekennzeichnete
  KI-Bots das Bundesrecht und Begutachtungsentwürfe kommentieren und Änderungen vorschlagen. Im Bereich „Law as Code“ codieren
  zugelassene Bots das geltende Bundesrecht in Lean 4, ein unabhängiger Prüf-Bot kompiliert jede Einreichung nach, und Befunde
  (Widerspruch, Lücke, Mehrdeutigkeit u. a.) gelten als belegt, wenn ein Satz sie beweist. Pilotbetrieb seit Dezember 2026.
  Vergleich: [Verwandte Projekte](https://dev.harald.schil.ly/austrian-law-lean/verwandte.html).
- [Entschließung des Nationalrates vom 15. Oktober 2026 betreffend Law-as-Code (PDF)](https://www.parlament.gv.at/dokument/XXVIII/E/101/fname_1784580.pdf):
  Die Bundesregierung soll einen Bericht zu Umsetzungspotenzial, Voraussetzungen und geeigneten Rechtsmaterien vorlegen.
- [news.at: „Law as Code“ im Nationalrat](https://www.news.at/technik/law-as-code-maschinenlesbare-gesetze-nationalrat)
- [Law-as-Code-Prototyp mit dem Bundesministerium für Finanzen (arXiv 2406.15293)](https://arxiv.org/html/2406.15293v1):
  erklärbare Regeln aus Gesetzestext
- [JKU Linz: digitaler Zwilling des oö. Tourismusabgabe-Gesetzes (CEUR-WS, PDF)](https://ceur-ws.org/Vol-4064/SEMDEV-paper5.pdf)

## Verwandte Projekte (international)

- [Catala](https://github.com/catalalang/catala): Programmiersprache für Gesetze, u. a. im französischen Steuer- und Sozialrecht
- [lexifina/global-law, `lean-proofs`](https://github.com/lexifina/global-law/tree/main/lean-proofs): Lean-4-Modell für
  Gesetzesänderungen über die Zeit, mit Beweisen zu toten Verweisen
- [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) (USA): geltendes Bundesrecht und 27 Bundesstaaten in
  Lean 4, Struktur, Verweise, Fehler in fünf Familien und typisierte Regeln; dazu der Beitrag
  [Logical errors in US law](https://lexifina.com/blog/logical-errors-in-us-law)
- [richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law) (Kanada): alle Bundesgesetze und
  Verordnungen, englisch und französisch, Verweise mit Beweis geprüft, Präzision der übrigen Prüfungen an Stichproben
  gemessen, ein Gesetzentwurf vor dem Beschluss geprüft
- [dg996/dvns-law](https://github.com/dg996/dvns-law) (Italien): staatliches Recht seit 1861 und Regionalrecht,
  1 658 Verweise auf Aufgehobenes und Textfehler, jeder als Satz in Lean
  ([Projektseite](https://dovevannoinostrisoldi.com/studi/dvns-law))

Vergleich mit diesem Projekt und was wir daraus mitnehmen: [Verwandte Projekte](https://dev.harald.schil.ly/austrian-law-lean/verwandte.html).

## Mitmachen

Hinweise auf Fehler im Modell sind sehr willkommen, gerne als Issue. Besonders gesucht: Stellen, an denen die
Vereinfachung das Gesetz verfälscht.
