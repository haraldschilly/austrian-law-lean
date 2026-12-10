# Ausprobieren: der Mietvertrags-Check

Diese Seite zeigt an einem Beispiel, wie man mit der Bibliothek arbeitet: ein erfundener Wohnungsmietvertrag, der
Befehl, der ihn prüft, und die vollständige Ausgabe. Alles hier ist echt erzeugt. Beim Bau der Webseite führt Lean
die Datei aus, und die Ausgabe unten ist genau das, was dabei herauskommt. Ändert sich das Modell, ändert sich auch
diese Seite.

Der Prüfer ist die [Prüfung 10](pruefungen.html) der Bibliothek
([`Pruefungen/Mietvertragscheck.lean`](AustrianLawLean/Pruefungen/Mietvertragscheck.lean)). Er nimmt einen Vertrag,
wie er vorliegt, rechnet nach der Fassung des Abschlusstags und liefert je Mangel einen Befund mit Klausel, Norm samt
RIS-Dokumentnummer, Rechtssätzen des OGH, Rechtsfolge und Frist. Der technische Bericht beschreibt ihn in Abschnitt 5.

Der Vertrag ist frei erfunden. Die Prüfung gilt **im Modell**, keine Rechtsauskunft.

## 1. Installieren

Man braucht Lean 4 ([Anleitung](https://lean-lang.org/install/)) und das Repository. Für dieses Beispiel genügt es,
das Modul des Prüfers samt seinen Abhängigkeiten zu bauen; das geht schneller als die ganze Bibliothek.

```sh
git clone https://github.com/haraldschilly/austrian-law-lean
cd austrian-law-lean
lake build AustrianLawLean.Pruefungen.Mietvertragscheck
```

## 2. Die Eingabe

### Der Vertrag, wie die Parteien ihn lesen

Eine Hausverwaltung GmbH vermietet am 1. März 2026 einer Verbraucherin eine Wohnung in einem Wiener Gründerzeithaus.
Das Formular hat fünfzehn Klauseln:

<!-- AUSPROBIEREN_FORMULAR -->

### Derselbe Vertrag als Lean-Wert

Geprüft wird nicht der Text, sondern dieser Wert. Die Übersetzung vom Formular in den Wert ist von Hand gemacht und
gehört zum Modell: Jedes Feld entspricht einer Klausel oder einer Tatsache zum Mietgegenstand. Die Klauseln 13 und 15
haben kein eigenes Feld, weil der Prüfer an ihnen nichts beanstandet. Ob Klausel 14 intransparent ist, ist eine Wertung;
sie steht ausdrücklich im Feld `wertungen`. Der zulässige Mustervertrag zum Vergleich steht darunter.

<!-- AUSPROBIEREN_LEAN -->

Am Ende der Datei stehen die Befehle, die die Berichte ausgeben:

<!-- AUSPROBIEREN_EVAL -->

## 3. Der Befehl

```sh
lake env lean AustrianLawLean/Pruefungen/Mietvertragscheck.lean
```

Lean prüft dabei die ganze Datei, also auch alle Sätze über den Prüfer, und gibt die vier Texte oben aus: zuerst das
Formular (siehe Abschnitt 2), dann drei Prüfberichte.

## 4. Die Ausgabe

### Der Beispielvertrag

<!-- AUSPROBIEREN_BERICHT_1 -->

### Der Mustervertrag

<!-- AUSPROBIEREN_BERICHT_2 -->

### Derselbe Vertrag, geschlossen am 31. Dezember 2025

Ein Tag früher abgeschlossen, gilt § 29 MRG in der alten Fassung: Eine Befristung von vier Jahren ist dann wirksam, der
Befund zur Befristung entfällt, und weil die Befristung wirkt, gilt der Befristungsabschlag: Der zulässige Hauptmietzins
sinkt, der unwirksame Mehrbetrag steigt.

<!-- AUSPROBIEREN_BERICHT_3 -->

## 5. Selbst ändern

Am einfachsten legt man eine eigene Datei an, die den Prüfer importiert und den Beispielvertrag abwandelt. Die Datei
[`site/beispiele/MeinVertrag.lean`](site/beispiele/MeinVertrag.lean) im Repository macht das:

<!-- AUSPROBIEREN_MEIN_QUELLE -->

```sh
lake env lean site/beispiele/MeinVertrag.lean
```

<!-- AUSPROBIEREN_MEIN_AUSGABE -->

Die letzte Zeile der Datei behauptet, dass der Bericht genau 13 Befunde hat, und `decide` beweist das, indem es
nachrechnet. Schreibt man stattdessen 12, bricht Lean mit einem Fehler ab („Tactic `decide` proved that the
proposition … is false“). So lässt sich jede Erwartung an den Prüfer als Behauptung hinschreiben und von Lean
entscheiden.

Weitere Felder zum Ausprobieren, alle in `Vertrag` beschrieben:

* `abschluss := ⟨2025, 12, 31⟩`: der Abschlusstag; er bestimmt die Fassung des § 29 MRG.
* `zins := zinsAltbauWien 63420`: der Hauptmietzins in Cent; 634,20 Euro ist im Beispiel der zulässige Höchstbetrag.
* `kaution := some ⟨204000, .fruchtbringendMitZinsen⟩`: die Kaution in Cent und wie sie veranlagt wird.
* `vermieterUnternehmer := false`: eine private Vermieterin; dann gelten andere Mindestfristen, und das KSchG ist
  nicht anwendbar.

Ein Beispiel rechnet einen Vertrag durch. Die Sätze am Ende von `Pruefungen/Mietvertragscheck.lean` gelten dagegen für
**jeden** Vertrag, etwa dass eine Ersatzklausel nie einen neuen Mangel bringt (`ersetze_monoton`) oder dass die
Mindestdauer der Befristung genau am 1. Jänner 2026 wechselt (`stichtag_befristung`). Sie sind der eigentliche Grund,
das in einem Beweisassistenten zu machen.
