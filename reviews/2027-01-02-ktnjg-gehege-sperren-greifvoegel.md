# Review: Kärntner Jagdgesetz 2000, §§ 8, 45, 46, 54a bis 54c, 63, 70, 90

**K1: 0 · K2: 4 · K3: 9**

Keine Antwort in `AustrianLawLean/Fragen/JagdKaerntenRevier.lean` ist falsch. Die Fristen der Beispiele (drei und acht Wochen, vier Wochen, fünf Jahre, sechs Monate) stimmen mit der eigenen Rechnung am Gesetzestext überein. Die vier Befunde der Klasse 2 sind Aussagen in Modulköpfen und Docstrings, die nicht zutreffen. Inoffiziell, keine Rechtsauskunft.

## K2 (zu weit gehende oder falsche Aussage)

**K2-1 `KtnJG/Jagdschutz.lean:45`, Befund „Freie Tage ändern beim Vorschlagsfenster nichts“: falsch.**
Die äußeren Ränder der drei Zählweisen in `imFenster` können aus dem `offen`-Bereich hinausrücken. Ablauf 15. Jänner 2034: Der 31. Dezember 2033 ist ein Samstag, verschoben Montag, 2. Jänner 2034, und `imFenster` sagt dort `nein`. Der 1. Oktober 2033 ist ein Samstag, vorverlegt Freitag, 30. September, und `imFenster` sagt dort `nein` (beides mit `#eval` nachgerechnet).
Vorschlag: den Befund streichen und die Verschiebung als nicht modelliert nennen, oder sie an den Rändern als `offen` rechnen.

**K2-2 `KtnJG/Greifvoegel.lean:242`, Docstring `beschwerde_feiertag`, Satz „Fällt die Zustellfiktion auf ein Wochenende, ergeben beide Rechnungen dasselbe Ende“: falsch.**
Bereitgestellt Samstag, 13. März 2027: Die zwei Wochen enden am Samstag, 27. März, der 29. ist Ostermontag. `beschwerdeRechtzeitig` gibt am 26. April `ja` und am 27. April `offen`.
Vorschlag: den Satz streichen oder auf den Fall ohne anschließenden Feiertag einschränken.

**K2-3 `KtnJG/Greifvoegel.lean:162`, Docstring `eiablage_grenze`: anderer Fall als der Satz.**
Der Docstring spricht vom 3. Mai 2027 (6. Mai `ja`, 7. Mai `offen`, 8. Mai `nein`), der Satz rechnet den 12. und 14. April. Der genannte Grenzfall ist nicht bewiesen.
Vorschlag: den Satz um die Maifälle ergänzen oder den Docstring an den Satz anpassen.

**K2-4 Verweis auf die Strafen ins Leere: `KtnJG/Gehege.lean:53`, `KtnJG/Greifvoegel.lean:45`, `KtnJG/Sperren.lean:49`.**
Alle drei verweisen für Strafen auf § 98 in `KtnJG.Abschuss`. Dessen `Pflicht` kennt nur §§ 51, 57, 57a, 58, 59 und 68. § 98 Abs 1 Z 1 (§§ 8 Abs 7, 63 Abs 7, 70), Z 5 und 6 (Gehege), Z 17 (Greifvögel), Z 20 und 21 (§ 63) und Z 24 (Tafeln) sind nirgends abgebildet, ebenso wenig § 99.
Vorschlag: „Strafen (§ 98) und Verfall (§ 99) dieser Bestimmungen sind nicht modelliert.“

## K3 (Kleinigkeiten)

* `KtnJG/Gehege.lean:44`, Befund und `unvollstaendig_nie_ja`: Bei unvollständiger Anzeige gibt `baubeginn` auch dann `nein`, wenn `freigestellt` gesetzt ist. Ob eine dennoch ergangene Feststellung der Landesregierung trägt, sagt § 8 Abs 6 nicht eindeutig; `offen` oder eine genannte Lesart wäre vorsichtiger.
* `KtnJG/Sperren.lean:241`, `Anlass.abschuss`: `jagdberechtigterDarfSperren` gibt `ja`, sobald die Umstände die Sperre bedingen. Die weiteren Voraussetzungen aus § 70 Abs 1 Satz 1 (Abschüsse aus außerordentlichen Gründen notwendig, örtlich und zeitlich unbedingt erforderliches Ausmaß) sollten im Docstring als Annahme stehen.
* `KtnJG/Jagdschutz.lean:155` und `:166`: `endetVorzeitig` und `widerrufPflicht` haben keinen Stichtag. Satz 4 lautete 2018 bis 2025 anders (kein Wechsel, kein Verzicht, kein Widerruf als Endegrund), vor 2018 gab es ihn nicht. Das sollte im Docstring stehen („geltende Fassung“).
* `KtnJG/Jagdschutz.lean:43`, „gewinnt keine Zeit“: Über zehn Jahre hinaus zählen Zeiten ohne Mitgliedschaft doch in die Frist.
* `KtnJG/Jagdschutz.lean:36`: „Maßgeblich ist daher nur die Frist des Abs 1“ steht nicht im Rechtssatz 2003/03/0212; als eigener Schluss kennzeichnen.
* `KtnJG/Gehege.lean:37`: Der Halbsatz zur Auflassung stammt aus 2012/03/0088 Rechtssatz X03, angegeben ist nur X01.
* `KtnJG/Sperren.lean:50`: Die Aussage, die Hundehaltungs- und Wildschutzverordnung betreffe diese Sperren nicht, steht neben „nicht gelesen“. Entweder lesen oder nur „nicht gelesen“ sagen.
* Eingaben ohne Abfang: `entlassungNichtGehindert false true false false = true` (Rotwild ist Schalenwild); `beschwerdeRechtzeitig` gibt `ja` für eine Einbringung vor der Bereitstellung.
* `KtnJG/Greifvoegel.lean:250`, `entfernenErlaubt`: Am Tag 42 `true`; das ist zugleich der rechnerisch letzte Beschwerdetag. Als Lesart nennen.

## Geprüft ohne Befund

* `verwandt.py KtnJG`: Die genannten Verordnungen (Hundehaltung, Schonzeiten, Jagdverwaltungsbeirat, Forstbezirke) zeigen keine Ausnahme zu den abgebildeten Bestimmungen nach ihrem Titel; ihre Texte wurden nicht gelesen.
* Rechtssätze zu § 8 (2011/03/0126, 2012/03/0088, 2007/03/0242), § 45 (Ra 2015/03/0041, Abfrage wiederholt, gleiches Ergebnis), § 70 (Ra 2016/03/0074 L02, Ro 2019/03/0025 J02 und J07) und KLVwG-1924/4/2021 tragen die Aussagen der Modulköpfe, mit den oben genannten Ausnahmen.
* Prüfblatt: Die Einträge „no effect“ zu §§ 1 bis 7 und 47 bis 50a ergaben keine Abweichung; § 99 ist nicht abgebildet (siehe K2-4).
* Frühere Fassungen von § 8 und § 70 stimmen in den abgebildeten Sätzen mit der Beschreibung überein.

## Erledigung

| Befund | Was geschah |
|---|---|
| K2-1 Vorschlagsfenster an freien Tagen | behoben in der Logik: `imFenster` antwortet neben einem freien Rand `offen` (`ktnjg_fenster_freie_raender`); der Befund im Modulkopf ist ersetzt |
| K2-2 Zustellfiktion am Wochenende | Docstring berichtigt, der Fall 13. März 2027 steht im Satz `beschwerde_feiertag` |
| K2-3 Docstring `eiablage_grenze` | an die Daten des Satzes angepasst |
| K2-4 Verweis auf Strafen | Straftatbestände und Verfall als nicht modelliert bezeichnet |
| K3 Feststellung bei unvollständiger Anzeige | `offen` statt `nein` |
| K3 Annahmen zu `Anlass` | im Docstring genannt |
| K3 `endetVorzeitig` ohne Stichtag | Stichtag 18. März 2025; `widerrufPflicht` unverändert, der Satz lautet in allen Fassungen gleich |
| K3 Wortlaut des Befunds zum Austritt, eigene Folgerung, Rechtssatznummer X03, Verordnung | Texte berichtigt |
| K3 unmögliche Eingabe, Beschwerde vor Bereitstellung, Tag 42 | `none`, `offen`, Lesart genannt |
