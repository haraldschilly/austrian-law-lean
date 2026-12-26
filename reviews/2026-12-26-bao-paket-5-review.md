# Review BAO Paket 5 (§§ 161 bis 203a), Zweig bao-5 (26. Dezember 2026)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, nur gelesen. Nichts gebaut.

**Ergebnis: 3 × K1, 11 × K2, 5 × K3, 5 × K4.** Vor dem Push beheben: K1-1 bis K1-3.

## Falsche Ergebnisse (K1)

### K1-1 Schätzung trotz ermittelbarer Grundlagen
`AustrianLawLean/BAO/Schaetzung184.lean:113` (`pruefe`), `:49` (Befund), `AustrianLawLean/Fragen/SchaetzungUndZeugenImSteuerverfahren.lean:19-25`.

Das Modell gibt `zuSchaetzen`, sobald ein Fall der Abs 2 oder 3 vorliegt, auch bei `nichtErmittelbar := .nein`. Die Frage sagt ausdrücklich „obwohl sich Ihre Einkünfte auch anders ermitteln ließen“ und antwortet „Ja“. Im selben Modul steht: Geschätzt wird nur der nicht ermittelbare Teil (`bao_nur_der_fehlende_teil`); bei voll ermittelbaren Grundlagen ist das null. Beides passt nicht zusammen.

§ 184 Abs 1: „Soweit die Abgabenbehörde die Grundlagen für die Abgabenerhebung nicht ermitteln oder berechnen kann, hat sie diese zu schätzen.“

VwGH (vom Autor nicht gefunden):
- Ra 2021/13/0014 (17. 1. 2023), RA2021130014.L01: »Die Befugnis (Verpflichtung) zur Schätzung beruht allein auf der objektiven Voraussetzung der Unmöglichkeit die Besteuerungsgrundlagen zu ermitteln«.
- 2013/16/0085 (2014) und 2008/15/0027 (2010): Aus „soweit“ folgt ein »Subsidiaritätsprinzip«.
- 2001/13/0022 (2004): Formelle Mängel berechtigen nur, wenn das Ergebnis der Bücher nicht mehr glaubwürdig erscheint (ebenso 92/17/0265).

Gegenläufig wirkt 90/13/0245 (1993): Die Weigerung, geführte Bücher vorzulegen, löst die Befugnis aus, und die Behörde muss nicht aus anderen Unterlagen rekonstruieren.

**Vorschlag:** Die Frage streichen oder ohne den Nebensatz stellen. In `pruefe` bei `nichtErmittelbar = .nein` kein sicheres `zuSchaetzen` geben. Die Fälle der Abs 2 und 3 als Anzeichen der Unmöglichkeit führen oder `offen`, mit Spannung (beide Linien zitieren). Befund und `bao_keine_buecher` anpassen.

### K1-2 § 198a: Bestreiten ohne Frist
`AustrianLawLean/BAO/Festsetzung198.lean:102` (`bescheidNachAufforderung`), Fragendatei `:47-52`.

`antragBinnenDreiMonaten || bestritten → .muss`. Wer voll und pünktlich gezahlt hat und nach einem Jahr bestreitet, bekommt im Modell einen Bescheid.

§ 198a Schlussteil Satz 2: „Die Bestreitung der Zahlungsaufforderung gilt als Antrag auf Erlassung eines Bescheides gemäß Z 2.“ Z 2: „der Abgabepflichtige die Erlassung eines Bescheides innerhalb von drei Monaten ab Bekanntgabe der Zahlungsaufforderung beantragt.“

Die Antwort „Ja. Das Bestreiten gilt als Antrag“ nennt die drei Monate nicht: falsche Entwarnung.

**Vorschlag:** `bestrittenBinnenDreiMonaten` (bzw. ein Eingang, über `antragRechtzeitig` gerechnet). Antwort: „Ja, wenn Sie binnen drei Monaten ab Bekanntgabe bestreiten.“ Beispiel für das verspätete Bestreiten. § 203a ebenso.

### K1-3 § 188 Abs 4 lit d vor 2015: Auftragswert über 700 000 Euro
`AustrianLawLean/BAO/Feststellungen185.lean:134` (`ausgenommenWerkvertrag`).

`nach2014 := false`, Werkvertrag, 700 000,01 Euro: `ausgenommenWerkvertrag = .nein`, `feststellung = .ja`. Die frühere lit d kannte keine Wertgrenze (Fassung 2014, NOR40149204): „sich der alleinige Zweck bei einer nach bürgerlichem Recht nicht rechtsfähigen Personenvereinigung (Personengemeinschaft) ohne eigene Rechtspersönlichkeit auf die Erfüllung eines einzigen Werkvertrages oder Werklieferungsvertrages beschränkt.“ Ebenso 2000 (NOR12052923) und 2008 (NOR40025138). Richtig wäre: ausgenommen, also keine Feststellung. Aus demselben Grund ist `offen` bis 700 000 Euro unnötig.

**Vorschlag:** `if !einzigerWerkvertrag then .nein else if !nach2014 then .ja else if Wert > 700 000 then .nein else .ja`. Satz für beide Seiten der Grenze. Kopf und Bericht („für frühere bleibt die Ausnahme offen“) ändern.

## Unehrlicher Typ, Umkehrschluss, Widerspruch (K2)

**K2-1** `BAO/Erklaerungspruefung161.lean:221` (`vorlageSoll`), `:244` (`andereSoll`): `ja` aus bloß notwendiger Bedingung. § 164 Abs 1: „soll … erst verlangen, wenn“; § 165: „sollen erst dann … wenn“. Fehlt die Voraussetzung, ist es `nein`; liegt sie vor, folgt daraus kein Soll. Vorschlag: eigener Ergebnistyp („noch nicht“ / „nicht mehr gehindert“) oder `offen`. (`wertsachenPflicht` ist richtig: dort „hat … vorzulegen“.)

**K2-2** `BAO/Erklaerungspruefung161.lean:167` (`nichtAnzuerkennen`): Die Rechtmäßigkeit des Verlangens fehlt. VwGH 91/13/0154 (1995): Die Nichtanerkennung »gilt … nur dann, wenn sich das Verlangen nach § 162 Abs 1 BAO als rechtmäßig erweist«, nicht bei unverschuldeter tatsächlicher Unmöglichkeit der Benennung. Das Modell kürzt auch dann. Vorschlag: Eingabe `verlangenRechtmaessig : Wertung`. Dazu als Rechtssatz: Die Angabe eines anderen als des tatsächlichen Empfängers gilt als Verweigerung (2004/13/0076).

**K2-3** `BAO/Schaetzung184.lean:30-40, 53-55`: Zur Verschwiegenheit ist nur VfGH B689/70 (1972) genannt, und seine Lesart ist fest eingebaut. VwGH 83/14/0173 (1984, also danach) und 1673/65: Die Schätzungsbestimmungen »erfahren durch die etwaige berufliche Verschwiegenheitspflicht eines Steuerpflichtigen keinerlei Einschränkung«. Vereinbar ist beides über die Unmöglichkeit (der VfGH schließt nur die Ableitung »lediglich« aus der Weigerung aus). Das ist auszuführen: Spannung mit beiden Gerichten, Art „Gerichte“ oder Einschränkung. B689/70 selbst trägt seinen zitierten Satz.

**K2-4** `site/befunde.md:822`: „Der Oberste Gerichtshof sieht das für die Strafbarkeit anders“ steht direkt nach „der Aufwand zählt nicht, auch wenn Sie die Zahlung beweisen“. Das sieht der OGH nicht anders. RS0120682 sagt: Bei tatsächlicher Zahlung begründet die Nichtbenennung allein keine Abgabenhinterziehung, weil der höhere Anspruch erst durch sie entsteht. Vorschlag: „Allein deshalb haben Sie aber noch keine Steuer hinterzogen, sagt der Oberste Gerichtshof.“

**K2-5** `site/befunde.md:823` und `BAO/Zeugen169.lean:40-45`: „Gerichte uneins … einmal verneint und später bejaht“ ist überzogen.
- Beide Entscheidungen sind vom VwGH.
- 88/13/0195 (Volltext gelesen): Es gab keine Entschlagung. Der VwGH gibt dem Vorbringen des Beschwerdeführers recht, die Behörde hätte den Sohn als Zeugen vernehmen „bzw. eine allfällige Entschlagung“ würdigen können. Das ist eine Nebenbemerkung zu einem gedachten Fall.
- 85/13/0041 (nur Rechtssatz gelesen): tatsächliche Verweigerung durch die Ehegattin (nach § 171 Abs 1 lit a ohnehin berechtigt), Berufung auf die Verschwiegenheit ihres Mannes.

Vorschlag: keine „Spannung Gerichte“, sondern Rechtsprechung mit dieser Einordnung; den Punkt auf der Befunde-Seite streichen.

**K2-6** `BAO/Selbstberechnet201.lean:43`: „§ 201 in der Fassung für Abgabenansprüche, die nach dem 31. Dezember 2002 entstehen“ ist falsch. Gerechnet ist die heutige Fassung. Die Fassung 2008 (NOR40072306) hatte in Abs 3 Z 2 ein Muss bei Wiederaufnahmegründen auf Antrag, kein Z 3 (§ 295) und in Abs 2 eine Z 4. Ein Fall von 2008 wird falsch beantwortet. Vorschlag: die Geltung der heutigen Fassung richtig angeben, Früheres als nicht modelliert.

**K2-7** `BAO/Zeugen169.lean:56`: „für frühere Zeiten bleibt die geänderte Frage offen“ gilt für § 171 Abs 1 lit b nicht: `Lage` hat kein Datumsfeld. Vorschlag: Feld ergänzen oder den Satz auf § 170 Z 3 beschränken.

**K2-8** Übergang: `offen`, wo der alte Text es entscheidet, und fehlende Stichtage.
- `Beweise166.lean:201`, `:60`: vor September 2022 `offen`. Die frühere Fassung des § 183 Abs 3 (NOR12043957) kannte den Grund der Verfahrensförderung nicht, also `nein`.
- `haftungsbescheidMoeglich` (§ 202 Abs 2 erst für Anträge ab 2023), § 198a und § 203a (seit 2024), § 188 Abs 4 lit c (erst ab Feststellungsjahr 2008, § 323 Abs 23; die ältere Fassung regelte Wohnungseigentum und Inlandsbezug anders): kein Datum als Eingabe, frühere Fälle bekommen die heutige Antwort.

**K2-9** `Beweise166.lean:213` (`gehoerNoetig`): `false`, wenn keine Beweise durchgeführt wurden oder kein Sachbescheid ergeht. § 183 Abs 4 schweigt dazu; Gehör gibt es auch nach § 115 Abs 2. Ebenso `Festsetzung198.lean:133` (`ersatzVorlaeufig false = false`): § 200 Abs 1 Satz 3 nennt nur, wann die Ersetzung zulässig ist. Vorschlag: `nichtGeregelt` bzw. den Namen auf die Bestimmung beschränken.

**K2-10** `Zeugen169.lean:155` (`wertsachenVorlage`): § 172 Abs 2 verlangt mehr: Wertsachen, „die er für den Abgabepflichtigen verwahrt“, Behältnisse, „die er dem Abgabepflichtigen zur Benützung überlassen hat“, und einen Zeugen, der aussagen muss. Alles fehlt; das Ergebnis `ja` hängt nur an Erforderlichkeit oder Gefahr.

**K2-11** `Zeugen169.lean:102` (`aussagePflicht`): Ein Verweigerungsrecht zu einzelnen Fragen (lit b, c, Abs 2; auch § 170 Z 2 „darüber“) macht die ganze Aussagepflicht `nein`. Das widerspricht dem Befund am Kopf (`:52`). Vorschlag: Bezug „zu dieser Frage“ im Namen und Doc-Text, oder `ganzeAussage` und Frage trennen.

## Fehlende Prüfung (K3)

**K3-1** `@key` ohne Rechnung:
- `Selbstberechnet201.lean:157` trägt `p203a/z1`, `z2`, `s1/satz1`, `s1/satz2`, rechnet aber nur, ob formlos aufgefordert werden darf; `bescheidNachAufforderung` wird nicht aufgerufen.
- `Feststellungen185.lean:219` trägt `p193/abs2/satz3` (Erklärung gilt als Antrag); nichts rechnet das.
- `Beweise166.lean:119`: `bao_sachverstaendige_befangen` prüft nur `Befangenheit76` mit zwei Werten. Er würde gleich aussehen, gäbe es § 179 Abs 1 nicht; kein brechender Mutant. Vorschlag: Definition für Sachverständige, die `befangen` aufruft.

(`bao_zahlung_hilft_nicht` ist dagegen in Ordnung: das verlangte Muster für „unerheblich“.)

**K3-2** Drei Funktionen geben nur ihre Eingabe zurück, obwohl der Bericht solche als gestrichen nennt: `einheitswertFeststellen` (`Feststellungen185.lean:77`, „und soweit“ fehlt), `einheitswertNachfolgerWirksam` (`:198`), `ersatzVorlaeufig`.

**K3-3** `@nicht-modelliert`-Gründe, die nicht tragen (eine Rechtsfolge oder ein Verweis mit Rechtsfolge ist modellierbar): p178/abs1 (Enthebung aus den Gründen des § 171), p180/abs2 (§ 175 sinngemäß), p192 und p195 (Bindung schon vor Rechtskraft), p193/abs1/satz2 (Außerkrafttreten „insoweit“), p194/abs3, p200/abs4 (Abs 1 und 2 sinngemäß), p198a und p203a Schlussteil Satz 3 (Fälligkeitstag).

**K3-4** Rechtsprechung, die das Ergebnis berührt, fehlt:
- § 184: die Subsidiarität (K1-1) und der Gegenbeweis bei formellen Mängeln (97/13/0033: Der Abgabepflichtige kann die sachliche Richtigkeit beweisen »und damit der ansonsten bestehenden Schätzungsbefugnis entgegenzuwirken«).
- § 183 Abs 3: Ungeeignete Beweismittel und Erkundungsbeweise stehen als Spannung im Kopf, `ablehnen` sagt dort aber hart `nein` (= aufnehmen). Nach AGENTS.md gehört eine Eingabe oder `offen` hin.

**K3-5** `Selbstberechnet201.lean:43` verweist auf `BAO.Aenderung`; dieses Modul gibt es nicht (vermutlich `BAO.Wiederaufnahme`). Der Seitenbau löst solche Namen auf und wird daran voraussichtlich scheitern. Außerdem hat keines der Fristbeispiele ein Ende auf einem freien Tag (AGENTS.md, Fristenregel). Von Hand: Vernehmung 10. 12. 2026 + 2 Wochen = 24. 12., also Ende 28. 12.; ebenso § 181.

## Text (K4)

**K4-1** Fragendatei `:62-68`: „Kann die Behörde … deshalb noch berichtigen? Nein.“ „Deshalb“ ist unklar, und das „Nein“ vorne beruhigt falsch: Bei neuen Tatsachen (§ 303) oder Änderung (§ 295) kann oder muss sie weiterhin festsetzen; „Abänderungsgrund“ ist Fachsprache. Vorschlag: „Muss oder darf die Behörde allein wegen Ihres Antrags noch festsetzen? Nein. Aus anderen Gründen, etwa wegen neuer Tatsachen, kann sie es trotzdem.“

**K4-2** Fragendatei `:33-38`: Gefragt ist die „ganze“ Aussage, bewiesen wird `verweigerung` (je Frage). Vorschlag: `ganzeAussage … = true` mitbeweisen.

**K4-3** `site/befunde.md:824`: „einen Zuschlag erlaubt nur die Rechtsprechung“ ist schief: Er ist eine Methode der Schätzung nach § 184. Kein Befund für die Seite; streichen oder so sagen.

**K4-4** Verstümmelte Zitate: `Schaetzung184.lean:31` (B370/95, Halbsatz ohne Aussage); `Festsetzung198.lean:31` (RS0052445 ohne die Bedingung: Bescheid ohne Fälligkeitstag und gleichzeitige Lastschriftanzeige, die ihn nennt).

**K4-5** `Zeugen169.lean:194`: § 176 Abs 2 knüpft beim versäumten Termin an „ohne sein Verschulden nicht vernommen“; die Bedingung steht weder als Eingabe noch als Annahme.

## Antworten auf die Fragen

- **0:** `stand/` verliert nichts; alle in den Köpfen genannten Dokumentnummern sind vorhanden. `@key`: K3-1.
- **§§ 161 bis 165:** Vorhalt stimmt. § 162: Verlangen Ermessen, Folge zwingend (VwGH bestätigt), Lücke K2-2. § 163 stimmt.
- **§§ 169 bis 182:** Angehörige nach § 25 samt geschiedener Ehe und aufgelöster Partnerschaft richtig; eine beendete Lebensgemeinschaft ist nicht darstellbar (dann keine Angehörigen; als Annahme nennen). Ganze Aussage nur bei lit a: richtig. Zwei Wochen und Postlauf stimmen (2. 3. → 16. 3.). § 183 Abs 3: K2-8, K3-4.
- **§ 184:** K1-1, K2-3.
- **§§ 185 bis 197:** § 188 K1-3, sonst stimmen Einkunftsarten und Ausnahmen für heute. § 191 Abs 4 und § 194 Abs 5 stimmen. § 193 Abs 2 „oder“: „das spätere genügt“ ist die natürliche Lesart des Wortlauts, kein Befund (Rechtsprechung dazu nicht gesucht).
- **§§ 198 bis 200:** K1-2. § 199 und § 200 Abs 1, 2, 5 stimmen. § 208 Abs 1 lit d ist in `BAO/Verjaehrung` offen ausgewiesen.
- **§§ 201 bis 203a:** „kann“ (Abs 2 Z 1, 2, 3, 5) und „muss“ (Abs 3 Z 1, 3) stimmen für die heutige Fassung. Geltung: K2-6. Kein Widerspruch mit `BAO/SelbstberechneteAbgaben` oder `GrEStG/Selbstberechnung`; die geänderte Verweiszeile dort ist richtig.
- **Doppelung:** § 143 Abs 3 (Paket 3/4, nur gesucht) verweist auf §§ 170 bis 174; kein Widerspruch gesehen. `site/build.py`: eine Gruppe dazu, keine verloren. `site/fristen.md`, `site/betraege.md`: keine Widersprüche gefunden (Stichwortsuche).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `pruefung`, `ermittlung`, `bedenkenVorhaltBefugnis`, `vorhaltBedenken`, `beweisaufnahme`, `vorhaltPflicht` | § 161 | stimmt |
| `verlangenBefugnis` | § 162 Abs 1 | stimmt |
| `nichtAnzuerkennen` | § 162 Abs 2 | Abweichung (K2-2) |
| `anlass`, `vermutung` | § 163 | stimmt |
| `vorlageSoll` | § 164 Abs 1 S 1 | Abweichung (K2-1) |
| `wertsachenPflicht`, `einsichtsort` | § 164 | stimmt |
| `andereSoll` | § 165 | Abweichung (K2-1) |
| `beweismittel`, `beweisNoetig`, `wiedergabeBeweiskraft` | §§ 166 bis 168 | stimmt |
| `heranziehbar`, `bestellungsPflicht`, `oeffentlichBediensteteEntheben` | §§ 177, 178 | stimmt |
| `ablehnbar`, `eid` | §§ 179, 180 | stimmt |
| `Beweise166.gebuehrRechtzeitig` | § 181 Abs 2 | stimmt |
| `ablehnen` | § 183 Abs 3 | heute stimmt der Wortlaut; K2-8, K3-4 |
| `gehoerNoetig` | § 183 Abs 4 | Abweichung (K2-9) |
| `vernehmungsverbot` | § 170 | stimmt |
| `aussagePflicht` | § 169 | Abweichung (K2-11) |
| `ganzeAussage`, `litC`, `verweigerung` | § 171 | stimmt (Übergang K2-7) |
| `vorlagePflicht` | § 172 Abs 1 | stimmt |
| `wertsachenVorlage` | § 172 Abs 2 | Abweichung (K2-10) |
| `schriftlicheAussage`, `kostenAuferlegbar`, `gebuehrenVerlust`, `eidlich` | §§ 173, 175 | stimmt |
| `Zeugen169.gebuehrRechtzeitig` | § 176 Abs 2 | K4-5 |
| `pruefe` | § 184 | Abweichung (K1-1) |
| `zuSchaetzenderTeil`, `alleUmstaende` | § 184 Abs 1 | stimmt |
| `einheitswertFeststellen`, `einheitlichUndVerteilt` | § 186 | Identität bzw. stimmt |
| `ausgenommenNachLage`, `feststellung`, `einkuenfteBescheidWirkt` | § 188, § 191 Abs 5 | stimmt für heute |
| `ausgenommenWerkvertrag` | § 188 Abs 4 lit d | Abweichung (K1-3) |
| `adressat`, `einheitswertWirktGegen` | § 191 | stimmt |
| `einheitswertNachfolgerWirksam` | § 191 Abs 6 | Identität (K3-2) |
| `amtswegigerStichtag`, `antragsfristEnde`, `antragRechtzeitig` | § 193 | stimmt (Satz 3: K3-1) |
| `messbescheidWirktGegenNachfolger`, `zerlegungsbescheidVollstaendig`, `zuteilungNachAbs1`, `zuteilungNachAbs2` | §§ 194, 196, 197 | stimmt |
| `faelligkeitAnzugeben`, `spruchVollstaendig` | § 198 | stimmt |
| `formlosZulaessig`, `Festsetzung198.antragRechtzeitig` | § 198a | stimmt |
| `bescheidNachAufforderung` | § 198a | Abweichung (K1-2) |
| `einheitlicherBescheidZulaessig`, `vorlaeufigZulaessig`, `nachVorlaeufigem`, `endgueltigZustaendig` | §§ 199, 200 | stimmt |
| `ersatzVorlaeufig` | § 200 Abs 1 S 3 | Identität (K2-9) |
| `anlass`, `muss`, `kann`, `festsetzung`, `absehen` | §§ 201, 201a | stimmt für heute (K2-6) |
| `haftungsbescheidMoeglich`, `wertzeichenBescheidNoetig` | §§ 202, 203 | stimmt (Übergang K2-8) |
| `wertzeichenFormlos` | § 203a | `@key` zu weit (K3-1) |

## Werkzeuge

`stellen.py --streng` 0 Fehler, 0 Warnungen. `hinweise.py` 0 Fehler (7 Zitate nicht prüfbar). `zitate.py --offline` OK (4 Dokumente ohne Text). `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests`, `module_erzeugen.py --pruefen`, doppelte Satznamen: ohne Fehler. Die Modultabellen nennen nur vorhandene Sätze.

## Nicht geprüft

- Lake-Build, Mutation (auch die 17 Überlebenden), Gate, Webseitenbau, Negativkontrollen.
- Volltext 85/13/0041 (nicht gefunden) und der übrigen genannten Entscheidungen außer 88/13/0195; sonst Rechtssätze. Die zitierten Entscheidungen wurden nur teilweise einzeln nachgelesen; den Wortlaut der übrigen deckt nur `hinweise.py`.
- Eigene Suche zu §§ 172 bis 176, 185, 186, 195, 197, 203; BFG; Materialien.
- § 198a: eigene Suche (VwGH, OGH) ohne Treffer, wie im Bericht.
- Frühjahr 2020 über die Aussage zu § 323c hinaus; Überschneidungen mit Paket 3 und 4 nur per Stichwortsuche.

## Erledigung

Alle 24 Befunde am Normtext geprüft (26. Dezember 2026). Selbst gelesen: die Rechtssätze 2021/13/0014, 2013/16/0085, 2001/13/0022,
97/13/0033, 90/13/0245, 1673/65, 83/14/0173, 91/13/0154, 2004/13/0076, 88/13/0195, 85/13/0041, B689/70, B370/95 und RS0052445, dazu die
früheren Fassungen der §§ 170, 171, 183, 188, 201 und 202.

| Befund | Erledigung |
|---|---|
| K1-1 | `pruefe` sagt ‚zu schätzen‘ nur bei Unmöglichkeit; ermittelbare Grundlagen mit einem Fall der Abs 2 oder 3 sind offen. Spannung ‚Gerichte‘ mit beiden Linien, Frage umgestellt. |
| K1-2 | Antrag und Bestreitung zählen nur binnen drei Monaten ab Bekanntgabe, aus Daten gerechnet; § 203a ruft dieselbe Rechnung auf. Antwort nennt die Frist. |
| K1-3 | Wertgrenze nur für Wirtschaftsjahre nach 2014 mit Vereinbarung nach 2014, sonst Ausnahme ohne Grenze; Antworten ab 1994. |
| K2-1 | `vorlageSoll` und `andereSoll`: ohne Voraussetzungen nein, sonst offen. |
| K2-2 | Eingabe zur Rechtmäßigkeit des Verlangens (91/13/0154) und zum falsch benannten Empfänger (2004/13/0076, `bao_falscher_empfaenger`). |
| K2-3 | Spannung mit VfGH und VwGH (1673/65, 83/14/0173). Art ‚Einschränkung‘, weil beide über die Unmöglichkeit vereinbar sind. |
| K2-4 | Satz auf der Befunde-Seite berichtigt. |
| K2-5 | Spannung gestrichen, Einordnung unter Rechtsprechung, Punkt auf der Befunde-Seite gestrichen. |
| K2-6 | Geltung seit 1. Jänner 2014; Ansprüche davor ohne Antwort. |
| K2-7 | Der Vorbehalt für frühere Zeiten ist auf § 170 Z 3 beschränkt; § 171 ausdrücklich nur in der Fassung seit Juli 2018. |
| K2-8 | Stichtage als Daten: § 183 Abs 3 (davor gab es den Grund nicht, also nein), § 188 Abs 4, § 202 Abs 2, §§ 198a und 203a. |
| K2-9 | `gehoerNoetig` gibt sonst keine Antwort; die Ersetzung eines vorläufigen Bescheids ist ein Schritt von `nachVorlaeufigem`. |
| K2-10 | `wertsachenVorlage` verlangt Aussagepflicht und Verwahrung; neu `behaeltnisEinsicht`. |
| K2-11 | Umbenannt in `aussagePflichtZurFrage`. |
| K3-1 | Schlüssel nur an rechnenden Funktionen: § 203a ruft die Rechnung des § 198a auf, § 193 Abs 2 Satz 3 rechnet die Erklärung mit, § 179 Abs 1 hat eine Definition. |
| K3-2 | `einheitswertFeststellen` gestrichen (mit Grund), die beiden anderen Durchreicher durch rechnende Funktionen ersetzt. |
| K3-3 | Modelliert: §§ 178 Abs 1, 180 Abs 2, 192, 193 Abs 1 Satz 2, 195, 200 Abs 4, Fälligkeitstag in §§ 198a und 203a; § 194 Abs 3 bleibt mit genauerem Grund. |
| K3-4 | Gegenbeweis bei formellen Mängeln (97/13/0033); ungeeignete Beweismittel und Erkundungsbeweise als Gründe der Rechtsprechung. |
| K3-5 | Verweis auf `BAO.Wiederaufnahme`; Fristbeispiele mit Ende an Samstag, Sonntag, Feiertag und 24. Dezember. |
| K4-1, K4-2 | Fragen umformuliert; die ganze Aussage wird mitbewiesen. |
| K4-3 | Punkt zum Sicherheitszuschlag von der Befunde-Seite gestrichen. |
| K4-4 | Beide Zitate vollständig. |
| K4-5 | Der Anlass (vernommen, ohne oder mit eigenem Verschulden nicht vernommen) ist Eingabe. |

**Mutation** (`mutiere.py -j 1`, nur geänderte und neue Definitionen): keine Definition ohne getöteten Mutanten; `enthebungBegehrbar` und
`sachverstaendigerBefangen` haben als reine Aufrufe keinen gültigen Mutanten. Überlebende: vertauschte Operanden in `Wertung.und`/`oder`
und Parametern mit gleicher Wirkung, sowie Monat 0 statt 1 in Stichtagen (derselbe Tag), alle gleichwertig. Die Überlebenden an der
Grenze 1994 wurden durch zwei Beispiele getötet (Nachlauf: 56 von 56).

**Offen:** § 188 Abs 4 (selbständige Arbeit ohne Inlandsbezug vor 2009, alles vor 1994); §§ 198a, 201, 202 Abs 2 und 203a für die Zeit
vor ihrem Geltungsbeginn; kein Vollbau, Gate oder Webseitenbau.
