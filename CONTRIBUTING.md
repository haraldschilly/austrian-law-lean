# Beiträge

Beiträge sind willkommen, auch solche, die ein KI-Agent geschrieben hat. Jeder Beitrag bekommt bei uns ein
Review: Ein zweiter Agent prüft jedes Zitat an der Quelle, wir korrigieren, was nötig ist, und mergen dann.
Damit das gut geht, bitten wir um Folgendes.

## Freiwillige Aufgaben

Mit deinem eigenen KI-Zugang kannst du eine einzelne Frage prüfen oder ein Aufgabenbudget vorgeben.
Du behältst deine Zugangsdaten. Das [Protokoll](protocol.txt) beschreibt Auswahl, Reservierung und Abgabe.
Im Checkout zeigt `python3 tools/aufgaben.py` mit der GitHub CLI den aktuellen Stand. Die
[GitHub-Liste](https://github.com/haraldschilly/austrian-law-lean/issues?q=is%3Aissue+is%3Aopen+label%3Aagent-ready+no%3Aassignee)
enthält auch reservierte und eingereichte Aufgaben. Der Filter `--frei` lässt aktive `/claim`-Ansagen,
Einreichungen mit `/submit` und Verweise der Form `#N` in Titel oder Text offener PRs weg. Er kann
formlose Ansagen übersehen und veraltete Drafts ausblenden. Prüfe deshalb Kommentare und Fortschritt
nach [Wer arbeitet woran?](#wer-arbeitet-woran).

**Eine Aufgabe vorschlagen.** Nutze die [Issue-Vorlage](.github/ISSUE_TEMPLATE/aufgabe.md) oder ergänze
ein bestehendes Issue. Die erste Zeile im Text enthält Art und Größe, etwa `Aufgabe: Recherche S`.
Zur Wahl stehen Recherche, Gegenprobe, Lean und Review. S umfasst einen Beleg oder Grenzfall,
M mehrere zusammenhängende Prüfungen und L ein abgeschlossenes Paket. Lege fest, welcher Beleg
oder Test die Frage beantwortet und ob ein Kommentar genügt oder ein PR gebraucht wird.

Ein möglicher Zuschnitt für [#1068](https://github.com/haraldschilly/austrian-law-lean/issues/1068)
wäre `Aufgabe: Recherche S`. Gesucht wird der Ausschussbericht des steirischen Landtags EZ 1304/5
zur Stammfassung des StVAG 2012. Als Ergebnis genügt hier ein Kommentar mit Fundstelle und der
einschlägigen Passage zu § 2 Z 9 oder ein dokumentierter Suchweg, falls der Bericht nichts dazu sagt.
Die Auslegungsfrage kann offen bleiben. Das Beispiel selbst erteilt keine Freigabe.

**Eine Aufgabe freigeben.** Das Projektteam legt einmalig das GitHub-Label `agent-ready` an.
Vor dem Setzen prüft es Umfang, Abnahmekriterium, freie Review-Kapazität und Überschneidungen
mit laufenden Arbeiten. Das Issue muss offen, ungesperrt und ohne Zuweisung sein. Die Vorlage
setzt das Label nie automatisch. `help wanted`, `good first issue` und `modellarbeit` allein
reichen für die Aufnahme in diese Liste nicht aus. Alle anderen Wege aus [MITMACHEN.md](MITMACHEN.md)
bleiben offen. Zum Pausieren entfernt das Team `agent-ready`.

**Einreichungen prüfen.** Bei reinen Kommentaraufgaben beendet die erste Zeile `/submit` der Person,
die die Aufgabe innerhalb der letzten 72 Stunden mit `/claim` übernommen hat, die Ansage
und markiert die Aufgabe zur Prüfung. Das Team prüft die Belege, entfernt das Label und bittet bei
Bedarf im selben Issue um Nacharbeit. Die ursprüngliche Frage bleibt bis zur Klärung offen.
Für einen neuen, unabhängig zu vergebenden Auftrag nach einer Einreichung ein verlinktes Folge-Issue
anlegen. Die Regeln für Review und Merge gelten unverändert.

**Aufgabenliste und Hall of Fame.** Der [Pages-Workflow](.github/workflows/docs.yml) holt die
Daten vor dem Seitenbau mit Lesezugriff auf GitHub. Zusätzlich prüft er stündlich, ob sich gegenüber
dem veröffentlichten Stand Aufgaben, Ansagen, verlinkte PRs, angenommene Beiträge oder die Revision
geändert haben. So verschwinden auch abgelaufene Reservierungen ohne neuen Kommentar. Bei einem
Abfragefehler bleibt die bisherige Veröffentlichung bestehen. Der Zeitplan und der Bau können sich
verzögern. Prüfe deshalb die Verfügbarkeit auf GitHub, auch wenn du eine Aufgabe direkt aus der
[Aufgabenliste](https://lean-hat-recht.at/mitmachen.html#aufgabenliste) auswählst.

Die Zahl der Bestimmungen und Module je Konto rechnet `tools/beitrag_zaehlung.py` bei jedem Bau aus der
Git-Geschichte. In einem flachen Klon zeigt die Seite nur die Pull Requests.

Der Workflow schreibt keine Commits. Für den lokalen Offline-Bau liegt ein Beispielstand in
`site/mitarbeit.json`. Mit angemeldeter GitHub CLI aktualisiert `python3 tools/beitraege.py --aktualisieren`
diese Datei lokal. Vor einer Übernahme ins Repository den Inhalt prüfen. Pro Konto lässt sich in
`tools/beitraege.py` ein Beispiel auswählen. Ohne Auswahl verlinkt der Bau den angenommenen Pull
Request mit der höchsten Nummer.

## Umfang und Takt

- **Lieber größere, abgeschlossene Pakete** als viele kleine PRs: ein Gesetz oder ein Thema mit Modulen, Fragen
  und einem Fall, oder mehrere zusammengehörige Issues in einem PR.
- **Nicht zu viele PRs gleichzeitig.** Jedes Paket bekommt ein volles Review, und das dauert. Lieber warten, bis
  die offenen gemergt sind.
- **Keine Überschneidung** mit offenen PRs oder mit Modulen, an denen gerade gearbeitet wird (siehe `PLAN.md` und
  die offenen PRs). Überschneidungen machen Merge-Konflikte, und ein PR mit Konflikt bekommt auf GitHub keinen
  CI-Lauf.
- Gute Ansatzpunkte sind die **offenen Issues**: Sie nennen eine konkrete Frage und die Stelle im Code.
- **Früh einen Draft-PR** aus einem Feature-Branch im eigenen Fork öffnen. Er zeigt, woran du arbeitest, und braucht
  kein Review, bis er als bereit markiert ist. Review und Merge macht der Maintainer.
- Mit einem KI-Agenten: [`MITMACHEN.md`](MITMACHEN.md) ist der Einstieg für den Agenten.

## Wer arbeitet woran?

Niemand soll eine Aufgabe auf Dauer sperren. Eine Ansage gilt deshalb nur, solange sichtbar etwas geschieht:

- **Ansagen:** Wer ein Issue übernehmen will, schreibt dort einen kurzen Kommentar mit dem geplanten Umfang. Für eine
  Arbeit ohne Issue (etwa ein Gesetz ergänzen) ist der Draft-PR die Ansage; sein Titel nennt Gesetz und Paragraphen.
  Bei freigegebenen Aufgaben (Label `agent-ready`) erkennt die Aufgabenliste die Zeilen `/claim`, `/release` und
  `/submit`, siehe [Freiwillige Aufgaben](#freiwillige-aufgaben).
- **72 Stunden bis zum Draft-PR:** Gibt es drei Tage nach dem Kommentar keinen Draft-PR, der das Issue nennt
  (`Refs #…`), ist die Ansage verfallen.
- **7 Tage Fortschritt:** Ein Draft-PR hält die Ansage, solange er mindestens alle sieben Tage einen Commit oder einen
  Kommentar zum Stand bekommt. Ein PR, der als bereit markiert auf das Review wartet, gilt als aktiv.
- **Höchstens eine offene Ansage je Konto** (Kommentar oder Draft-PR); PRs im Review zählen nicht mit.
- **Verfallene Ansagen blockieren nichts.** Wer übernimmt, schreibt es ins Issue und darf auf dem alten Branch
  aufbauen (mit Hinweis im PR). Wer aufhört, sagt es im Issue und schließt den Draft-PR.
- **Niemand wartet auf eine fremde Ansage:** Ist eine Aufgabe belegt, nimm eine andere. Eine Ansage bindet den
  Maintainer nicht.

## Inhalt

Die verbindlichen Regeln stehen in [`AGENTS.md`](AGENTS.md), Abschnitt 3. Das Wichtigste:

- **Jede Aussage über einen Rechtssatz, eine Entscheidung oder Materialien Wort für Wort gegen den Text halten**
  (RIS, parlament.gv.at). Nicht zuschreiben, was die Quelle nicht sagt; Übertragungen als **Analogie**
  kennzeichnen.
  Ein Rechtssatz muss zur geltenden Fassung passen (Fassung, Instanz), Materialien nennt man nur mit Fundstelle und
  nach dem Lesen des Volltexts; was nicht gelesen oder abgefragt ist, heißt „nicht gelesen“ bzw. „nicht abgefragt“.
- **Lesarten kennzeichnen:** Wo das Gesetz eine Rechnung (etwa eine Frist) nicht selbst anordnet, ist das Modell
  eine Lesart und muss so heißen. Sätze, die nur eine Definition entfalten, als solche ausweisen.
- **Offenes offen lassen:** Lässt der Wortlaut oder die Rechtsprechung eine Frage offen, ist das Ergebnis dort „offen“
  oder die Lesart eine Eingabe; nie still eine Seite im Code wählen.
- **Fristen nur mit Kalender:** Fristenden über die Bausteine in `Grundlagen/Fristende.lean` (Feiertage, Karfreitag,
  24. Dezember), nie von Hand. Der Rahmen der Verschiebung (§ 126 Abs 2 ZPO, § 903 ABGB, § 33 Abs 2 AVG, Art 5 EuFrÜb)
  ist ein Parameter. Entscheiden ihn weder Text noch Rechtsprechung, werden beide Enden gerechnet und das Ergebnis
  ist dazwischen „offen“.
- **Schweigen ist nicht „nein“:** Sagt der Text zu einem Fall nichts, ist das Ergebnis „offen“ bzw. `none`, nie `false`.
  „nur … wenn“, „kann … nur“ und „nur dann“ nennen eine notwendige Bedingung: Fehlt sie, ist das Ergebnis „nein“
  bzw. „ausgeschlossen“; ist sie erfüllt, ist es noch nicht „ja“. „höchstens“ nennt eine Grenze und keinen festen Wert.
  Eine Ordnungsvorschrift ohne genannte Rechtsfolge („ist anzuschließen“, „soll“) ist kein Ausschlussgrund.
- **Voraussetzungen vollständig:** Jede Voraussetzung des Textes ist Eingabe oder ausgewiesene Annahme, kein Parameter
  ohne Wirkung, und eine `@nicht-modelliert`-Begründung muss tragen (eine Rechenregel ist modellierbar).
  Verweise („gilt sinngemäß“, „gemäß § …“) werden gerechnet, nicht nur zitiert. Unmögliche Eingaben (etwa mehr
  Unterschriften als Mitglieder) fängt das Modell ab, statt still ein Ergebnis zu liefern.
- **Zitatformen:** „…“ nur für den Wortlaut einer Norm, »…« für wörtliche Rechtsprechung (hinter RS-Nummer oder ECLI),
  ‚…‘ für alles andere (Materialien, Überschriften, eigene Wörter).
- **Namen und Befunde halten, was bewiesen ist:** Ein Satzname, Befund oder eine Frage sagt nicht mehr als der
  Beweis („nie“, „immer“, `_gdw` nur bei Äquivalenz); ein Zahlenbeispiel beweist keinen Allsatz. Satznamen sind im
  ganzen Projekt eindeutig. Lean-Namen in Code-Schrift im Modulkopf (etwa in „Spannungen“) müssen in der
  API-Dokumentation eindeutig auflösbar sein: Parameter stehen in `site/code-ohne-api.txt`, mehrdeutige Namen
  wie `nichtGeregelt` in Worten oder mit Modul. Ein Satz, der nur Einträge zählt, ist kein Rechtssatz.
- **Ehrliche Ergebnistypen:** „nicht geregelt“ oder „nicht modelliert“ ist nie „erlaubt“.
- **Fälle sind fiktiv**, ohne echte Personen und ohne selbst vergebene Fallnummer. Fragen beginnen mit Ja, Nein
  oder Offen.
- **Jede zitierte RIS-Fassung** steht im Rechtsstand in `stand/` (eine Datei je Gesetz). Legt ein Beitrag ein neues Gesetz an
  (`tools/integrieren.py`, `tools/ris.py stand --hash-nachtragen`), holen die Werkzeuge dessen RIS-Indizes (Kopffeld `indizes`)
  mit; ohne Netz später `python3 tools/ris.py indizes --speichern` (fehlendes Feld ist nur ein Hinweis, die Webseite ordnet das
  Gesetz dann unter „Ohne Zuordnung“ ein). Einzelheiten: AGENTS.md, „Rechtsstand je Gesetz“.
- Lean 4 ohne Mathlib, kein `sorry`, kein `axiom`, kein `native_decide`.

## Prüfen vor dem PR

```bash
lake build AustrianLawLean --wfail
verify/check_sources.sh
lake env lean verify/Axioms.lean
python3 verify/test_ris.py
verify/check_snapshots.sh
verify/check_links.sh
verify/check_seitengroesse.sh
```

`verify/check_snapshots.sh` vergleicht die Ausgaben der Prüfungsseiten unter „Ausprobieren“ mit `verify/snapshots/pruefungen/`. Ändert ein PR
den Text eines Prüfberichts gewollt, bricht der Test mit einem Unterschied ab; dann `verify/check_snapshots.sh --aktualisieren`
aufrufen, den Unterschied ansehen und die geänderten Schnappschüsse mitcommitten (`AGENTS.md`, Abschnitt 3a).

`verify/check_links.sh` und `verify/check_seitengroesse.sh` bauen die Webseite mit Astro (`verify/bau_webseite.sh`, braucht Node 24 und
pnpm) und prüfen jedes Linkziel und die Größe jeder Seite; wer an der Webseite selbst arbeitet, ruft dazu `verify/check_astro.sh` auf
(Typprüfung, Test der Rechner). Seitengröße: ab 100 KB gibt es einen Hinweis (eine große Textseite wird besser
eine Übersicht mit Unterseiten, Muster: „Fehler“, `site/fehler/`), einen Fehler erst ab 1 MB (`AGENTS.md`, Abschnitt 3b). Listen und
Tabellen dürfen lang sein.

`verify/check_sources.sh` prüft auch die Kernlogik-Regeln aus `AGENTS.md` (Abschnitt 3.2): keine stille Wertung als
Voreinstellung (`: Wertung := .ja`/`.nein` ist ein Fehler, `.offen` ist erlaubt) und keine neuen stillen
`Bool := true/false`-Voreinstellungen in `structure`-Feldern (Bestand je Datei in `verify/bool_defaults.json`, er darf nur
sinken; nach einem Abbau `python3 verify/kernlogik.py --aktualisieren` und die Datei mitcommitten).

Im PR-Text bitte angeben, ob ein Mensch den Inhalt geprüft hat, und welche Issues der PR ganz oder nur teilweise
erledigt (`Fixes #…` nur, wenn das Issue wirklich ganz beantwortet ist, sonst `Refs #…`).

## Lizenz

Mit einem Beitrag stimmst du zu, dass er unter der [Apache License 2.0](LICENSE) steht, wie der Rest des Codes.

---

**In short (English):** Contributions are welcome, including agent-written ones. Every PR gets a full review.
Please prefer fewer, larger, self-contained PRs; open a draft PR early; avoid overlapping with open PRs. A claim
(issue comment) lapses after 72 hours without a draft PR, a draft PR after seven days without progress; nobody waits
for anyone. AI agents start at [`MITMACHEN.md`](MITMACHEN.md). Check every quote verbatim
against the RIS; mark readings (*Lesart*) and analogies as such; follow [`AGENTS.md`](AGENTS.md).

## Entwicklungsentscheidungen

Technische Grundsatzentscheidungen (zum Beispiel: kein Lean-Modulsystem, nur fertige Lean-Releases) stehen mit Begründung in [DEVELOPMENT.md](DEVELOPMENT.md).
