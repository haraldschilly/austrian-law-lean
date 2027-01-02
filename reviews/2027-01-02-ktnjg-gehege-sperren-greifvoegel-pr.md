# Review: Kärntner Jagdgesetz 2000, §§ 8, 45, 46, 54a bis 54c, 63, 70, 90 (unabhängige Zweitprüfung)

**K1: 0 · K2: 1 · K3: 5 · K4: 3.** Keine Antwort in `Fragen/JagdKaerntenRevier.lean` ist falsch; die Fristen der Beispiele stimmen mit der eigenen Rechnung am Text überein. Nur gelesen, nichts gebaut (Fälle aus dem Code abgeleitet, nicht ausgeführt). Keine Rechtsauskunft.

## K2

**K2-1 `KtnJG/Gehege.lean`, `baubeginn` (Zweig `.nein`): `offen`, obwohl das Nein feststeht.**
`if v.anzeigeVollstaendig = .nein ∧ v.freigestellt.isSome then .offen` fragt weder den Tag der Feststellung noch `freigabe` ab.
Fälle: `{musterVerfahren with anzeigeVollstaendig := .nein, freigestellt := some ⟨2027,6,1⟩}` am 5. 1. 2027 gibt `offen` (am Tag besteht keine Feststellung: `nein`). Ebenso mit rechtzeitiger Untersagung (`untersagt := some ⟨2027,2,1⟩`) und im Gemeindejagdgebiet vor Pachtende ohne Zustimmung.
Das widerspricht „Feststehend schlägt offen“; entstanden durch die Erledigung des K3-Punkts der ersten Prüfung.
Vorschlag: `offen` nur, wenn allein die Feststellung trägt: `freigestellt = some f` mit `f ≤ tag`, `f` in der Frist, keine wirksame Untersagung, und `lageErlaubt` nicht `.nein`; sonst `.nein`. Dazu ein Beispiel „vor dem Tag der Feststellung `nein`“.

## K3

**K3-1 `Gehege.freigabe` und `Sperren.beginn`: Untersagung nach ergangener Feststellung gibt hart `nein`.**
`freigestellt := some ⟨2027,2,1⟩, untersagt := some ⟨2027,2,15⟩`, Tag 20. 2.: `nein`. § 8 Abs 6 und § 63 Abs 5 nennen die Feststellung als eigenen Weg („oder“); ob eine spätere Untersagung sie beseitigt, sagt der Text nicht. Vorschlag: `offen`, Lesart nennen.

**K3-2 `Gehege.baubeginn` gegen `Sperren.beginn`: gleiche Lage, verschiedene Antwort.**
Unvollständige Anzeige mit Feststellung: § 8 gibt `offen`, § 63 Abs 5 (gleicher Wortlaut „nach Einlangen der vollständigen Anzeige … oder stellt … fest“) gibt `nein`. Vorschlag: nach K2-1 in beiden gleich behandeln.

**K3-3 `site/beitraege/meldepflichten/KtnJGGehege.md`: Bedingung der Eigenjagd fehlt.**
„Gebaut werden darf erst, wenn … nicht binnen acht Wochen … untersagt …; im Gemeindejagdgebiet außerdem …“ liest sich so, dass im Eigenjagdgebiet die acht Wochen genügen. § 8 Abs 6 lit a verlangt, dass der Rest Eigenjagd bleibt (`eigenjagd_ohne_rest`: `nichtGeregelt`). Es fehlt auch die Rodungsbewilligung als Beilage (Schalenwild auf Wald, Abs 3 Satz 3). Vorschlag: „im Eigenjagdgebiet nur, wenn der Rest eine Eigenjagd bleibt“ und „gegebenenfalls Rodungsbewilligung“ ergänzen (Prüfsumme in `verify/beitraege/meldepflichten/KtnJGGehege.json` nachziehen).

**K3-4 `Jagdschutz.verfolgbar`: Taten vor 2000 immer `offen`.**
`verfolgbar ⟨1999,1,1⟩ ⟨2027,1,1⟩ 0 = some offen`, obwohl selbst mit der höchsten Nichteinrechnung (zehn Jahre) nach 15 Jahren samt Fristverschiebung Schluss ist: `nein`. Vorschlag: bei `verfolgungBis = none` und `verfolgung` deutlich nach `tat + 15 Jahre` `nein`.

**K3-5 `Jagdschutz.verlaengert`: nur die erste Verlängerung, nicht gesagt.**
`verlaengert ⟨2027,1,15⟩ (some ⟨2036,11,10⟩) = some ja`, obwohl der November 2036 im Fenster vor Ablauf des zweiten Zeitraums (15. 1. 2037) liegt („auf jeweils fünf Jahre“). Vorschlag: im Docstring sagen, dass `bestellt` der Beginn des laufenden Fünfjahreszeitraums ist (samt Beispiel), und `andererVorschlag` auf diesen Zeitraum bezogen ist.

## K4

* `Sperren.lean` und `Greifvoegel.lean`, Abschnitt „Geltungsbeginn“: „wird erst ab … beantwortet“ gilt nur für die Funktionen mit Datum. `grundEigentuemerPasst`, `nachbarnPassen`, `beseitigungPflicht`, `nurBehoerde`, `behoerdeNichtGehindert`, `zweckZulaessig`, `beringung` haben keinen Stichtag. Vorschlag: Satz einschränken („Die Funktionen mit Stichtag …“).
* `Gehege.lean`, Befund „ist sie unvollständig, entsteht kein Recht zum Baubeginn“: mit Feststellung sagt das Modell `offen`. Nach K2-1 den Vorbehalt nennen.
* `Meldepflichten.ktnjg_zeile_gehege` belegt nur die acht Wochen; die Aussage der Zeile zum Gemeindejagdgebiet steht in `gemeindejagd_vor_pachtende`, ist aber nicht angebunden (Vorschlag: Satz um diesen Fall ergänzen).

## Geprüft ohne Befund

* Texte §§ 8, 45, 46, 54a bis 54c, 63, 70, 90: Schwellen (7/8 Tage, 20 ha, 400 m, 2,8 km, 10 v. H.), 3 und 8 Wochen, 2 plus 4 Wochen, 6 Monate, 5 plus bis zu 10 Jahre, Vorschlagsfenster.
* DVO-Novelle LGBl 73/2026 ändert §§ 6 und 11 der DVO (Schonzeiten, Fallen): keine Folge. `verwandt.py`: Verordnungen daneben nach Titel ohne Ausnahme; Texte nicht gelesen. § 68 Abs 1 Z 24/25 (Bauverbote für Hochstände, Fütterungen) liegt außerhalb der Anzeigefunktion, die nur „was das Anzeigeverfahren betrifft“ antwortet.
* Erneut gelesen, „no effect“ bestätigt: § 44 (Abs 10: Bestellung ohne Vorschlag, ändert die Funktionen nicht), § 99 (Verfall), Strafen § 98 (als nicht modelliert genannt).
* Anlage 1: LGBl 13/2018 (Bestandsanlagen), LGBl 7/2004 Abs 2, 3, 5, 13, LGBl 104/1991 (Greifvögel), § 54c Altbescheide, LGBl 21/2025 (nur § 58): keine Abweichung.
* Rechtsprechung § 63 VwGH wiederholt: 1 Rechtssatz (2005/03/0139), wie im Modulkopf.
* Erledigung der ersten Prüfung: alle Punkte stehen im Code (`imFenster` an freien Rändern, Docstrings `beschwerde_feiertag` und `eiablage_grenze`, Strafen, Stichtag `endetVorzeitig`, `none`/`offen` bei unmöglichen Eingaben, Texte). Nur der Punkt „Feststellung bei unvollständiger Anzeige“ ist zu weit geraten (K2-1).

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 | `baubeginn`: `offen` bei unvollständiger Anzeige nur ab dem Tag einer Feststellung ohne wirksame Untersagung; sonst `nein` (`feststellung_und_mangel`). |
| K3-1 | Untersagung nach ergangener Feststellung: `offen`, in `Gehege.freigabe` und `Sperren.beginn` (Lesart im Docstring). |
| K3-2 | Nicht geändert: Bei unvollständiger Anzeige mit Feststellung sagt § 8 im engen Fall `offen`, § 63 `nein`; beide sagen nie `ja`. |
| K3-3 | Übersichtszeile um Eigenjagd-Bedingung und Rodungsbewilligung ergänzt. |
| K3-4 | Nicht geändert: `offen` behauptet nichts. |
| K3-5, K4 | Docstring zu `verlaengert` und Satz zum Geltungsbeginn ergänzt. |
