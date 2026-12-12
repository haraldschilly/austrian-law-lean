import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Todeserklärung: Verschollenheit und Fristen (§§ 1 bis 8 TEG)

Quelle: Todeserklärungsgesetz 1950, BGBl. Nr. 23/1951 (Wiederverlautbarung), Gesetzesnummer 10001905, RIS, Fassung
vom 12. Dezember 2026, CC BY 4.0. Die §§ 1 bis 8 gelten unverändert seit 27. Jänner 1951.

* **§ 1 TEG** (`NOR12025190`): „(1) Verschollen ist, wessen Aufenthalt während längerer Zeit unbekannt ist, ohne daß
  Nachrichten darüber vorliegen, ob er in dieser Zeit noch gelebt hat oder gestorben ist, sofern nach den Umständen
  hiedurch ernstliche Zweifel an seinem Fortleben begründet werden. (2) Verschollen ist nicht, wessen Tod nach den
  Umständen nicht zweifelhaft ist.“
* **§ 2 TEG** (`NOR12025191`): „Ein Verschollener kann unter den Voraussetzungen der §§ 3 bis 7 im Aufgebotsverfahren
  für tot erklärt werden.“
* **§ 3 TEG** (`NOR12025192`): „(1) Die Todeserklärung ist zulässig, wenn seit dem Ende des Jahres, in dem der
  Verschollene nach den vorhandenen Nachrichten noch gelebt hat, zehn Jahre oder, wenn der Verschollene zur Zeit der
  Todeserklärung das achtzigste Lebensjahr vollendet hätte, fünf Jahre verstrichen sind. (2) Vor dem Ende des Jahres,
  in dem der Verschollene das fünfundzwanzigste Lebensjahr vollendet hätte, darf er nach Abs. 1 nicht für tot erklärt
  werden.“
* **§ 4 TEG** (`NOR12025193`): „(1) Wer als Angehöriger einer bewaffneten Macht an einem Kriege, einem kriegsähnlichen
  Unternehmen oder einem besonderen Einsatz teilgenommen hat, während dieser Zeit im Gefahrgebiet vermißt worden und
  seitdem verschollen ist, kann für tot erklärt werden, wenn seit dem Ende des Jahres, in dem der Friede geschlossen,
  der besondere Einsatz für beendigt erklärt oder der Krieg oder das kriegsähnliche Unternehmen ohne Friedensschluß
  tatsächlich beendigt ist, ein Jahr verstrichen ist. (2) Ist der Verschollene unter Umständen vermißt, die eine hohe
  Wahrscheinlichkeit seines Todes begründen, so wird die im Abs. 1 bestimmte Jahresfrist von dem Zeitpunkt ab
  berechnet, in dem er vermißt worden ist. (3) Den Angehörigen einer bewaffneten Macht steht gleich, wer sich bei ihr
  aufgehalten hat. […]“
* **§ 5 TEG** (`NOR12025194`): „(1) Wer bei einer Fahrt auf See, insbesondere infolge Untergangs des Schiffes,
  verschollen ist, kann für tot erklärt werden, wenn seit dem Untergang des Schiffes oder dem sonstigen die
  Verschollenheit begründenden Ereignis sechs Monate verstrichen sind. (2) Ist der Untergang des Schiffes, der die
  Verschollenheit begründet haben soll, nicht feststellbar, so beginnt die Frist von sechs Monaten (Abs. 1) erst ein
  Jahr nach dem letzten Zeitpunkt, zu dem das Schiff nach den vorhandenen Nachrichten noch nicht untergegangen war;
  das Gericht kann diesen Zeitraum von einem Jahr bis auf drei Monate verkürzen, wenn nach anerkannter seemännischer
  Erfahrung […] anzunehmen ist, daß das Schiff schon früher untergegangen ist.“
* **§ 6 TEG** (`NOR12025195`): „Wer bei einem Fluge, insbesondere infolge Zerstörung des Luftfahrzeugs, verschollen ist,
  kann für tot erklärt werden, wenn seit der Zerstörung des Luftfahrzeugs oder dem sonstigen die Verschollenheit
  begründenden Ereignis oder, wenn diese Ereignisse nicht feststellbar sind, seit dem letzten Zeitpunkt, zu dem der
  Verschollene nach den vorhandenen Nachrichten noch gelebt hat, drei Monate verstrichen sind.“
* **§ 7 TEG** (`NOR12025196`): „Wer unter anderen als den in den §§ 4 bis 6 bezeichneten Umständen in eine
  Lebensgefahr gekommen und seitdem verschollen ist, kann für tot erklärt werden, wenn seit dem Zeitpunkt, in dem die
  Lebensgefahr beendigt ist oder ihr Ende nach den Umständen erwartet werden konnte, ein Jahr verstrichen ist.“
* **§ 8 TEG** (`NOR12025197`): „Liegen bei einem Verschollenen die Voraussetzungen sowohl des § 4 als auch der §§ 5
  oder 6 vor, so ist nur der § 4 anzuwenden.“

## Rechtsprechung

Abgefragt (RIS, Justiz, 12. 12. 2026): `TEG §1`, `TEG §3`, `TEG §4`, `TEG §7` (Rechtssätze mit Text). Im vollen Wortlaut
gelesen (Entscheidungstexte, RIS, 12. 12. 2026): OGH 2Ob81/08p (`ECLI:AT:OGH0002:2008:0020OB00081.08P.0626.000`),
7Ob24/15b (`ECLI:AT:OGH0002:2016:0070OB00024.15B.0316.000`), 3Ob209/03m
(`ECLI:AT:OGH0002:2003:0030OB00209.03M.1126.000`) und 4Ob214/21f (`ECLI:AT:OGH0002:2022:0040OB00214.21F.0125.000`). 7Ob24/15b bestätigt den Fristbeginn nach RS0123934 und sagt
dazu, die Frist beginne »grundsätzlich mit dem Zeitpunkt zu laufen, zu dem die Lebensgefahr tatsächlich beendet worden
ist oder zu dem ihr Ende nach den Umständen erwartet werden konnte«; solange Kampfhandlungen andauern, hat sie nicht zu
laufen begonnen. Nach 2Ob81/08p bedarf es für die Lebensgefahr bei einem Verschwinden nach geäußerten Selbstmordabsichten
»weiterer konkreter Tatumstände«, die die Selbsttötung als wahrscheinlich nahelegen; im Modell entscheidet darüber die
Wertung `Wertungen.lebensgefahr`.

* **OGH RS0075682** (8Ob599/90; 3Ob209/03m; 4Ob214/21f; `ECLI:AT:OGH0002:1991:RS0075682`): »Für die Einleitung eines
  Todeserklärungsverfahrens ist nicht nur der Ablauf der für die Todeserklärung aufgrund allgemeiner Verschollenheit
  gemäß § 3 TEG vorgesehenen Fristen […], sondern auch nach dem Umständen des Falles überdies das Vorliegen
  ausreichender Gründe für die Annahme ernstlicher Zweifel an seinem Fortleben (also eine hohe Wahrscheinlichkeit für
  sein Ableben) verlangt.« Im Modell: Frist und Verschollenheit sind getrennte Voraussetzungen
  (`rs0075682_frist_allein_genuegt_nicht`).
* **OGH RS0075678** (7Ob252/57; `ECLI:AT:OGH0002:1957:RS0075678`): »Todeserklärung - keine Ermessensentscheidung; bei
  Vorliegen der gesetzlichen Voraussetzungen muß sie ausgesprochen werden.« Im Modell hat `pruefe` deshalb keinen
  Ermessensparameter (Quelle der Modellierung, kein eigener Satz).
* **OGH RS0075700** (1Ob91/61 und weitere; `ECLI:AT:OGH0002:1961:RS0075700`): »Kein Wahlrecht des Antragstellers
  hinsichtlich der anzuwendenden Vorschrift bei Konkurrenz der Verschollenheitstatbestände nach § 3 TEG und nach §§ 4
  ff TEG.« Das Modell prüft alle anwendbaren Tatbestände (`anwendbar`) und kennt keine Wahl des Antragstellers; wie
  die Konkurrenz zwischen § 3 und §§ 4 ff aufzulösen ist, sagt der Rechtssatz nicht. Nach RS0087603
  (`ECLI:AT:OGH0002:1961:RS0087603`) besteht dazu »weder eine ausdrückliche gesetzliche Vorschrift«, noch lässt das
  Gesetz »eine derart klare Lösung zu, daß kein Zweifel über die Ansicht des Gesetzgebers aufkommen könnte«. Das
  Modell folgt dem Wortlaut des § 2 („unter den Voraussetzungen der §§ 3 bis 7“): Es genügt, dass die Frist eines
  anwendbaren Tatbestands abgelaufen ist (Lesart).
* **OGH RS0123934** (2Ob81/08p; 7Ob24/15b; `ECLI:AT:OGH0002:2008:RS0123934`): »Die einjährige Verschollenheitsfrist
  setzte mit Ablauf jenes Tages ein, an dem nach den Umständen mit der Rückkehr des Verschollenen zu rechnen war, also
  an dem auf dessen Abgängigkeit folgenden Tag.« Im Modell: `endeLebensgefahrNachAbgaengigkeit`,
  `rs0123934_frist_beispiel` (Anwendung auf einen ausgedachten Tag).
* **OGH RS0075717** (1Ob691/50; 7Ob35/90; 2Ob81/08p; 7Ob24/15b; `ECLI:AT:OGH0002:1950:RS0075717`): »[…] Die
  Möglichkeit oder Wahrscheinlichkeit, dass der Verschollene sich in einer Lebensgefahr befunden hat, kann den
  Nachweis der Lebensgefahr nicht ersetzen.« RS0123932 (`ECLI:AT:OGH0002:2008:RS0123932`): »Die Beurteilung, ob sich
  der Verschollene in Lebensgefahr befand, richtet sich stets nach den Umständen des Einzelfalls.« Darum ist die
  Lebensgefahr des § 7 im Modell eine Wertung (`Wertungen.lebensgefahr`), keine Tatsache.
* **OGH RS0075681** (1Ob546/57; 2Ob238/61; `ECLI:AT:OGH0002:1957:RS0075681`): »Die Annahme des Vermißtseins beinhaltet
  zum Teil eine Tatsachenfeststellung, zum Teil eine rechtliche Beurteilung.« Das Modell nimmt das Vermisstwerden im
  Gefahrgebiet (§ 4 Abs 1) als Eingabe des Aufrufers (`Lage.krieg`).
* **OGH RS0130756** (7Ob24/15b; `ECLI:AT:OGH0002:2016:RS0130756`): Die besonderen Vorschriften über die
  Kriegsverschollenheit »können nur auf solche Personen angewendet werden, die einem besonderen Kontrollsystem
  unterstehen«. Quelle für die Grenze des § 4, im Modell Teil der Eingabe `Lage.krieg`.

## Spannungen

### Kriegsverschollenheit ohne „ernstliche Zweifel an seinem Fortleben“
**Art:** Einschränkung

**Wortlaut:** § 2 TEG: „Ein Verschollener kann unter den Voraussetzungen der §§ 3 bis 7 im Aufgebotsverfahren für tot
erklärt werden.“ (`NOR12025191`); § 1 Abs 1 TEG: verschollen ist nur, wessen Aufenthalt unbekannt ist, „sofern nach
den Umständen hiedurch ernstliche Zweifel an seinem Fortleben begründet werden“ (`NOR12025190`).

**Rechtsprechung:** OGH 2Ob274/49, 31. 8. 1949, RS0075691 (`ECLI:AT:OGH0002:1949:RS0075691`): »Die Voraussetzungen der
Kriegsverschollenheit sind im § 4 des VerschollenheitsG erschöpfend geregelt. Verschollenheit im Sinne dieser
Gesetzesstelle wird schon durch die nachrichtenlose Abwesenheit begründet; die Einschränkung des § 1
VerschollenheitsG, das überdies ernstliche Zweifel an dem Fortleben des Vermißten bestehen müssen, gilt nicht für
Kriegsvermißte.« (Zur gleichlautenden Vorgängerbestimmung, dem Gesetz vom 4. Juli 1939, das das TEG 1950
wiederverlautbart.) In dieselbe Richtung geht OGH 1Ob421/49, RS0075687 (`ECLI:AT:OGH0002:1949:RS0075687`): »Im Fall
der Kriegsverschollenheit darf bei Auslegung des Verschollenheitsbegriffes kein strengerer Maßstab angelegt werden,
als in dem der Zeitverschollenheit.« und »Vermißte, von denen nicht feststeht, daß sie in Kriegsgefangenschaft
geraten sind, und über die die Suchabteilung des BMI nichts in Erfahrung bringen konnte, sind als verschollen
anzusehen.«

**Modell:** Das Modell folgt dem Wortlaut und verlangt die Wertung `Wertungen.verschollen` (§ 1 Abs 1) für jeden
Tatbestand, auch für § 4. Eine Entscheidung, die bei § 4 ernstliche Zweifel am Fortleben verlangt, wurde nicht
gefunden; beide Rechtssätze stammen aus der Zeit nach dem Zweiten Weltkrieg. Nach dem Rechtssatz genügte bei § 4 die nachrichtenlose Abwesenheit:
`wortlaut_kriegsvermisster_ohne_zweifel` zeigt einen Kriegsvermissten mit abgelaufener Frist, bei dem `pruefe` ohne
ernstliche Zweifel `Ergebnis.unzulaessig` liefert.

## Befunde

* **Erst Frist, dann Wertung; feststehend schlägt offen (`frist_fehlt_unzulaessig`):** Ist keine Frist eines
  anwendbaren Tatbestands abgelaufen, ist die Todeserklärung unzulässig, gleich wie die drei Wertungen (§ 1
  Verschollenheit, § 4 Abs 2 hohe Wahrscheinlichkeit, § 7 Lebensgefahr) ausfallen. Offen ist das Ergebnis nur, wenn eine
  Wertung den Ausschlag gibt (`pruefe_monoton_exakt`: monoton und exakt im Sinn von `Grundlagen.WertungSchnittstelle`).
* **Einmal zulässig, bleibt zulässig (`pruefe_spaeter_zulaessig`):** Für jede Lage und jede Belegung der Wertungen gilt:
  Ist die Todeserklärung an einem Tag zulässig, so an jedem späteren Tag auch. Das gilt trotz der Altersgrenze von 80
  Jahren, weil die kürzere Frist mit dem Alter nur hinzukommt (`frist3_spaeter`).
* **Zehn oder fünf Jahre, auf den Tag genau beim 80. Geburtstag (`frist3_grenzen_zehn`, `frist3_grenzen_fuenf`,
  `frist3_grenze_achtzigster_geburtstag`):** Letztes Lebenszeichen 2014, Geburt 1980: am 31. 12. 2024 noch nicht, am 1. 1.
  2025 zulässig. Wer am Tag der Todeserklärung 80 wäre, braucht fünf Jahre: Geburt 15. 6. 1946, letztes Lebenszeichen
  2019, am 14. 6. 2026 noch nicht, am 15. 6. 2026 (80. Geburtstag) zulässig, obwohl die fünf Jahre schon mit Ende 2024
  verstrichen sind.
* **Die Altersgrenze von 25 Jahren wirkt nur bei einem letzten Lebenszeichen vor dem Jahr des 15. Geburtstags
  (`sperre25_wirkt_nur_bei_jungen`, `sperre25_grenze`):** Liegt das letzte Lebenszeichen im Jahr des 15. Geburtstags oder später, ist § 3 Abs 2 mit dem
  Ablauf der zehn Jahre stets erfüllt, ebenso immer bei der Fünf-Jahres-Frist. Ein Jahr früher (Geburt 2000, letztes
  Lebenszeichen 2014) sind die zehn Jahre am 1. 1. 2025 verstrichen, § 3 Abs 2 sperrt aber bis Ende 2025.
* **§ 8 kann die Todeserklärung verzögern (`vorrang_krieg_verzoegert`):** Wer im Krieg auf See verschollen ist, wird nur
  nach § 4 beurteilt. Die sechs Monate des § 5 helfen nicht; solange der Krieg nicht beendet ist und die hohe
  Wahrscheinlichkeit des Todes nach § 4 Abs 2 verneint wird, bleibt nur § 3 (im Beispiel ab 1. 1. 2036).
* **Zweistufige Frist des § 5 Abs 2 (`see_zweistufig_ne_direkt`):** Die Rechnung erst Vorlauf, dann sechs Monate, endet
  wegen der Klemmregel am Monatsende nicht immer am selben Tag wie „Vorlauf plus sechs Monate“ in einem Schritt
  (30. 11. 2025, drei Monate Vorlauf: 28. 8. 2026 gegen 30. 8. 2026). Das Modell rechnet zweistufig, wie der Wortlaut
  die Frist „erst“ nach dem Vorlauf beginnen lässt (Lesart).

**Lesarten:** `pruefe` prüft an dem Tag, den der Aufrufer angibt. Nach RS0075682 muss die Frist schon »für die
Einleitung eines Todeserklärungsverfahrens« abgelaufen sein (§ 18; ebenso 2Ob81/08p: »bei Antragstellung bereits
verstrichen«); wer das prüfen will, gibt den Tag der Einleitung an. Die 80 Jahre des § 3 Abs 1 beziehen sich dagegen
nach dem Wortlaut auf die „Zeit der Todeserklärung“. Weil eine abgelaufene Frist abgelaufen bleibt
(`pruefe_spaeter_zulaessig`), ist eine am Tag der Einleitung zulässige Todeserklärung es auch am Tag der Entscheidung.
Das TEG sagt nicht, wie die Fristen kalendermäßig zu rechnen sind. Das Modell rechnet Jahre „seit dem Ende
des Jahres“ als verstrichen mit Ablauf des 31. Dezember (`jahreSeitJahresende`) und Monatsfristen ab einem Ereignistag
nach § 902 Abs 2 ABGB (analog): Die Frist endet am entsprechenden Tag, verstrichen ist sie ab dem Folgetag
(`monateSeit`). Ein Jahr sind zwölf Monate. Das 80. und das 25. Lebensjahr sind mit dem Anfang des Geburtstags vollendet
(`Grundlagen.Datum.vollendetAmAnfang`, Konvention des Repositories). Das Jahr, in dem das 25. Lebensjahr vollendet
ist (§ 3 Abs 2), ist danach das Jahr des 25. Geburtstags; bei Geburt am 1. Jänner läge es nach der Rechnung „mit
Ablauf des Vortags“ (VwGH 95/08/0240, siehe `Grundlagen/Lebensalter.lean`) ein Jahr früher, die Sperre endete dann ein
Jahr früher (`sperre25_erster_jaenner`).

## Nicht modelliert

* § 1 Abs 2 (nicht verschollen, „wessen Tod nach den Umständen nicht zweifelhaft ist“; dann Beweisführung des Todes nach
  § 21): Teil der Wertung `Wertungen.verschollen`. Den Maßstab der „ernstlichen Zweifel“ (RS0075682: »hohe
  Wahrscheinlichkeit für sein Ableben«; 4Ob214/21f: nicht, wenn andere Gründe der Unerreichbarkeit „genau so
  wahrscheinlich“ sind) entscheidet der Aufrufer.
* Ob die Umstände der §§ 4 bis 6 vorliegen (Teilnahme an einem Krieg oder Einsatz, Gefahrgebiet, Fahrt auf See, Flug)
  und welche Tage maßgeblich sind: Eingaben (`Lage`); ebenso das Kontrollsystem nach RS0130756.
* § 4 Abs 3 und 4 (Gleichstellung, Bestimmung des besonderen Einsatzes durch die Ministerien); ob § 4 Abs 2 die Frist
  des Abs 1 ersetzt oder neben sie tritt: Das Modell lässt die frühere der beiden genügen (Lesart; bei Vermissen
  während des Krieges ist die Frist des Abs 2 ohnehin die frühere).
* Das Ermessen des Gerichts beim Vorlauf des § 5 Abs 2 (drei bis zwölf Monate): Eingabe in ganzen Monaten
  (Vereinfachung), geprüft wird nur der Rahmen (`vorlaufZulaessig`); außerhalb des Rahmens rechnet das Modell mit dem
  gesetzlichen Jahr (`vorlauf`).
* Uhrzeiten (das Modell rechnet in Tagen), der Zeitpunkt des Todes (`TEG/Todeszeitpunkt.lean`), das Verfahren
  (`TEG/Verfahren.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TEG.Verschollenheit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Kalenderrechnung (Lesarten) -/

/-- Lesart zu § 3 Abs 1 und § 4 Abs 1 TEG: `n` Jahre „seit dem Ende des Jahres“ `jahr` sind mit Ablauf des
    31. Dezember des Jahres `jahr + n` verstrichen; am Tag `tag` ist das so, wenn `tag` in einem späteren Jahr liegt. -/
def jahreSeitJahresende (jahr n : Nat) (tag : Datum) : Bool := decide (jahr + n < tag.jahr)

/-- Lesart zu § 4 Abs 2, §§ 5, 6 und 7 TEG (Rechnung nach § 902 Abs 2 ABGB, analog): Eine Frist von `monate` Monaten ab
    dem Ereignistag `e` endet am entsprechenden Tag (`plusMonate`, mit Klemmregel); verstrichen ist sie am Tag `tag`,
    wenn `tag` nach diesem Endtag liegt. -/
def monateSeit (e : Datum) (monate : Nat) (tag : Datum) : Bool := lt (plusMonate e monate) tag

/-! ## § 3: allgemeine Verschollenheit -/

/-- § 3 Abs 1 TEG: Hätte der Verschollene „zur Zeit der Todeserklärung“ (am Tag `tag`) das achtzigste Lebensjahr
    vollendet? Vollendet mit dem Anfang des Geburtstags (`vollendetAmAnfang`). -/
def achtzigVollendet (geburt tag : Datum) : Bool := vollendetAmAnfang geburt tag 80

/-- § 3 Abs 1 TEG: zehn Jahre, oder fünf Jahre, wenn der Verschollene am Tag der Todeserklärung 80 wäre. -/
def fristJahre3 (geburt tag : Datum) : Nat := if achtzigVollendet geburt tag then 5 else 10

/-- § 3 Abs 2 TEG: Die Sperre dauert bis zum Ende des Jahres, in dem der Verschollene das 25. Lebensjahr vollendet
    hätte (das Jahr des 25. Geburtstags, `geburtstag geburt 25`); am Tag `tag` ist sie vorbei, wenn `tag` in einem
    späteren Jahr liegt. -/
def sperre25Vorbei (geburt tag : Datum) : Bool := decide ((geburtstag geburt 25).jahr < tag.jahr)

/-- § 3 Abs 1 und 2 TEG: Ist am Tag `tag` die Frist der allgemeinen Verschollenheit abgelaufen? `letztesJahr` ist das
    Jahr, „in dem der Verschollene nach den vorhandenen Nachrichten noch gelebt hat“. -/
def frist3 (geburt : Datum) (letztesJahr : Nat) (tag : Datum) : Bool :=
  jahreSeitJahresende letztesJahr (fristJahre3 geburt tag) tag && sperre25Vorbei geburt tag

/-! ## §§ 4 bis 7: besondere Verschollenheit -/

/-- § 4 TEG: Tatsachen der Kriegsverschollenheit. Dass der Verschollene als Angehöriger einer bewaffneten Macht (oder
    nach Abs 3 gleichgestellt) teilgenommen hat und im Gefahrgebiet vermisst worden ist, entscheidet der Aufrufer: Er gibt
    dann `some` an (`Lage.krieg`). -/
structure Krieg where
  /-- § 4 Abs 1: Jahr, in dem der Friede geschlossen, der besondere Einsatz für beendigt erklärt oder der Krieg ohne
      Friedensschluss tatsächlich beendigt ist; `none`, solange nichts davon eingetreten ist. -/
  endeJahr : Option Nat
  /-- § 4 Abs 2 und § 9 Abs 3 lit b: der Tag, an dem der Verschollene vermisst worden ist. -/
  vermisstAm : Datum
  deriving DecidableEq, Repr

/-- § 4 Abs 1 TEG: ein Jahr seit dem Ende des Jahres, in dem der Krieg (Einsatz) beendet ist. -/
def frist4Abs1 (k : Krieg) (tag : Datum) : Bool :=
  match k.endeJahr with
  | some e => jahreSeitJahresende e 1 tag
  | none => false

/-- § 4 Abs 2 TEG: die Jahresfrist ab dem Tag des Vermisstwerdens (nur mit der Wertung „hohe Wahrscheinlichkeit seines
    Todes“, siehe `Wertungen.hoheWahrscheinlichkeit`). -/
def frist4Abs2 (k : Krieg) (tag : Datum) : Bool := monateSeit k.vermisstAm 12 tag

/-- § 5 TEG: Tatsachen der Seeverschollenheit. -/
structure See where
  /-- § 5 Abs 1: Tag des Untergangs des Schiffes oder des sonstigen die Verschollenheit begründenden Ereignisses;
      `none`, wenn der Untergang nicht feststellbar ist (Abs 2). -/
  untergang : Option Datum
  /-- § 5 Abs 2: letzter Tag, an dem das Schiff nach den vorhandenen Nachrichten noch nicht untergegangen war. -/
  letzterTagIntakt : Datum
  /-- § 5 Abs 2 Halbsatz 2: Vorlauf vor dem Beginn der sechs Monate, in Monaten. Das Gesetz sagt ein Jahr (12); das
      Gericht kann ihn bis auf drei Monate verkürzen (Ermessen, Eingabe; Rahmen: `vorlaufZulaessig`; ein Wert außerhalb
      des Rahmens wird als das gesetzliche Jahr gerechnet). -/
  vorlaufMonate : Nat
  /-- § 9 Abs 3 lit c: Tag, an dem der Verschollene zuerst vermisst worden ist (wenn der Untergang nicht feststellbar
      ist). -/
  zuerstVermisst : Datum
  deriving DecidableEq, Repr

/-- § 5 Abs 2 TEG: Der Vorlauf ist ein Jahr, das Gericht kann ihn „bis auf drei Monate verkürzen“: drei bis zwölf
    Monate. -/
def vorlaufZulaessig (m : Nat) : Bool := decide (3 ≤ m ∧ m ≤ 12)

/-- § 5 Abs 2 TEG: der Vorlauf, mit dem gerechnet wird: die Eingabe, wenn sie im Rahmen von drei bis zwölf Monaten
    liegt, sonst das gesetzliche Jahr. -/
def vorlauf (m : Nat) : Nat := if vorlaufZulaessig m then m else 12

/-- § 5 TEG: sechs Monate seit dem Untergang (Abs 1); ist er nicht feststellbar, beginnen die sechs Monate erst nach dem
    Vorlauf ab dem letzten Tag, an dem das Schiff noch nicht untergegangen war (Abs 2; zweistufig gerechnet, Lesart). -/
def frist5 (s : See) (tag : Datum) : Bool :=
  match s.untergang with
  | some u => monateSeit u 6 tag
  | none => monateSeit (plusMonate s.letzterTagIntakt (vorlauf s.vorlaufMonate)) 6 tag

/-- § 6 TEG: Tatsachen der Luftverschollenheit. -/
structure Luft where
  /-- Tag der Zerstörung des Luftfahrzeugs oder des sonstigen Ereignisses; `none`, wenn nicht feststellbar. -/
  ereignis : Option Datum
  /-- Letzter Tag, an dem der Verschollene nach den vorhandenen Nachrichten noch gelebt hat. -/
  zuletztLebend : Datum
  /-- § 9 Abs 3 lit c: Tag, an dem der Verschollene zuerst vermisst worden ist. -/
  zuerstVermisst : Datum
  deriving DecidableEq, Repr

/-- § 6 TEG: drei Monate seit dem Ereignis oder, wenn es nicht feststellbar ist, seit dem letzten Lebenszeichen. -/
def frist6 (f : Luft) (tag : Datum) : Bool := monateSeit (f.ereignis.getD f.zuletztLebend) 3 tag

/-- § 7 TEG: Tage der Lebensgefahr. Ob eine Lebensgefahr bestand, ist die Wertung `Wertungen.lebensgefahr`. -/
structure Gefahr where
  /-- § 9 Abs 3 lit d: Beginn der Lebensgefahr. -/
  beginn : Datum
  /-- § 7: Tag, an dem die Lebensgefahr beendigt ist oder ihr Ende nach den Umständen erwartet werden konnte. -/
  ende : Datum
  deriving DecidableEq, Repr

/-- § 7 TEG: ein Jahr seit dem Ende der Lebensgefahr. -/
def frist7 (g : Gefahr) (tag : Datum) : Bool := monateSeit g.ende 12 tag

/-- OGH RS0123934 (Anwendung): Ist jemand an einem Tag abgängig und war nach den Umständen am nächsten Tag mit seiner
    Rückkehr zu rechnen, beginnt die Jahresfrist mit dem Ablauf des auf die Abgängigkeit folgenden Tages; das ist der
    Ereignistag für `frist7`. -/
def endeLebensgefahrNachAbgaengigkeit (abgaengig : Datum) : Datum := folgetag abgaengig

/-! ## Lage, Tatbestände, Wertungen -/

/-- Die Tatsachen eines Falls. `some` bei `krieg`, `see`, `luft`, `gefahr` heißt: Die Umstände des jeweiligen
    Tatbestands liegen vor (Entscheidung des Aufrufers). -/
structure Lage where
  /-- Geburtstag des Verschollenen (§ 3: 80. und 25. Lebensjahr). -/
  geburt : Datum
  /-- § 3 Abs 1: das Jahr, in dem der Verschollene nach den vorhandenen Nachrichten noch gelebt hat. -/
  letztesJahr : Nat
  /-- § 4. -/
  krieg : Option Krieg
  /-- § 5. -/
  see : Option See
  /-- § 6. -/
  luft : Option Luft
  /-- § 7. -/
  gefahr : Option Gefahr
  deriving DecidableEq, Repr

/-- Die Tatbestände der §§ 3 bis 7 TEG. -/
inductive Tatbestand where
  /-- § 3: allgemeine Verschollenheit. -/
  | allgemein
  /-- § 4: Kriegsverschollenheit. -/
  | krieg
  /-- § 5: Seeverschollenheit. -/
  | see
  /-- § 6: Luftverschollenheit. -/
  | luft
  /-- § 7: Gefahrverschollenheit. -/
  | gefahr
  deriving DecidableEq, Repr

/-- Welche Tatbestände sind anwendbar? § 3 immer (Lesart nach § 2; RS0075700 verneint nur ein Wahlrecht des
    Antragstellers, sagt aber nicht, wie die Konkurrenz aufzulösen ist); § 8: Liegen § 4 und §§ 5 oder 6 vor, ist nur
    § 4 anzuwenden; § 7 nur „unter anderen als den in den §§ 4 bis 6 bezeichneten Umständen“. -/
def anwendbar (l : Lage) : Tatbestand → Bool
  | .allgemein => true
  | .krieg => l.krieg.isSome
  | .see => l.see.isSome && l.krieg.isNone
  | .luft => l.luft.isSome && l.krieg.isNone
  | .gefahr => l.gefahr.isSome && l.krieg.isNone && l.see.isNone && l.luft.isNone

/-- Die Frist des Tatbestands, soweit sie an Tatsachen hängt (bei § 4 die Frist des Abs 1). -/
def fristNach (l : Lage) : Tatbestand → Datum → Bool
  | .allgemein, tag => frist3 l.geburt l.letztesJahr tag
  | .krieg, tag => match l.krieg with | some k => frist4Abs1 k tag | none => false
  | .see, tag => match l.see with | some s => frist5 s tag | none => false
  | .luft, tag => match l.luft with | some f => frist6 f tag | none => false
  | .gefahr, _ => false

/-- Ist am Tag `tag` die Frist eines anwendbaren Tatbestands abgelaufen, ohne dass eine Wertung nötig ist (§§ 3, 4
    Abs 1, 5, 6)? -/
def fristFest (l : Lage) (tag : Datum) : Bool :=
  [Tatbestand.allgemein, .krieg, .see, .luft].any (fun t => anwendbar l t && fristNach l t tag)

/-- § 4 Abs 2: Ist die Jahresfrist ab dem Vermisstwerden abgelaufen (und § 4 anwendbar)? -/
def fristKriegAbs2 (l : Lage) (tag : Datum) : Bool :=
  match l.krieg with | some k => frist4Abs2 k tag | none => false

/-- § 7: Ist die Jahresfrist ab dem Ende der Lebensgefahr abgelaufen (und § 7 anwendbar)? -/
def fristGefahr (l : Lage) (tag : Datum) : Bool :=
  anwendbar l .gefahr && match l.gefahr with | some g => frist7 g tag | none => false

/-- Die Wertungen des Modells, für die Schnittstelle `Grundlagen.WertungSchnittstelle` als Paar
    `((hoheWahrscheinlichkeit, lebensgefahr), verschollen)`; Zugriff über `Wertungen.hoheWahrscheinlichkeit`,
    `Wertungen.lebensgefahr`, `Wertungen.verschollen`. -/
abbrev Wertungen : Type := (Wertung × Wertung) × Wertung

/-- § 4 Abs 2: Umstände, „die eine hohe Wahrscheinlichkeit seines Todes begründen“. -/
abbrev Wertungen.hoheWahrscheinlichkeit (w : Wertungen) : Wertung := w.1.1
/-- § 7: Ist der Verschollene „in eine Lebensgefahr gekommen“ (RS0075717, RS0123932)? -/
abbrev Wertungen.lebensgefahr (w : Wertungen) : Wertung := w.1.2
/-- § 1 Abs 1: verschollen, das heißt „ernstliche Zweifel an seinem Fortleben“ (RS0075682). -/
abbrev Wertungen.verschollen (w : Wertungen) : Wertung := w.2

/-- Ist eine Frist abgelaufen (dreiwertig)? Feste Fristen (`fristFest`) oder § 4 Abs 2 mit der Wertung „hohe
    Wahrscheinlichkeit“ oder § 7 mit der Wertung „Lebensgefahr“. -/
def fristWertung (l : Lage) (tag : Datum) (p : Wertung × Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (fristFest l tag))
    (Wertung.oder (Wertung.und (Wertung.ofBool (fristKriegAbs2 l tag)) p.1)
      (Wertung.und (Wertung.ofBool (fristGefahr l tag)) p.2))

/-- §§ 1 bis 8 TEG dreiwertig: eine Frist ist abgelaufen und der Mensch ist verschollen (§ 2). -/
def gesamt (l : Lage) (tag : Datum) (w : Wertungen) : Wertung :=
  Wertung.und (fristWertung l tag w.1) w.verschollen

/-- Ergebnis der Prüfung, ob eine Todeserklärung am Tag `tag` zulässig ist. -/
inductive Ergebnis where
  /-- Die Voraussetzungen der §§ 1 bis 8 liegen vor. -/
  | zulaessig
  /-- Eine Voraussetzung fehlt fest (keine Frist abgelaufen, keine Wertung trägt, nicht verschollen). -/
  | unzulaessig
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Zulässigkeit der Todeserklärung am Tag `tag` nach §§ 1 bis 8 TEG (ohne Verfahren). Keine Ermessensentscheidung
    (RS0075678). -/
def pruefe (l : Lage) (tag : Datum) (w : Wertungen) : Ergebnis :=
  match gesamt l tag w with
  | .ja => .zulaessig
  | .nein => .unzulaessig
  | .offen => .offen

/-! ## Schnittstelle: monoton und exakt -/

/-- `Ergebnis` als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen` (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- **Satz (Monotonie und Exaktheit, `Grundlagen.WertungSchnittstelle`):** Für jede Lage und jeden Tag ist `pruefe` in
    den drei Wertungen monoton (eine entschiedene Wertung ändert ein entschiedenes Ergebnis nicht) und exakt (ist das
    Ergebnis offen, gibt es zwei Entscheidungen der Wertungen mit verschiedenen Ergebnissen). Jede Wertung kommt im
    Ausdruck `gesamt` genau einmal vor. -/
theorem pruefe_monoton_exakt (l : Lage) (tag : Datum) :
    Monoton (pruefe l tag) ∧ Exakt (pruefe l tag) := by
  have hrefl : ∀ a : Wertung, Verfeinerbar.Verfeinert a a := Wertung.verfeinert_refl
  have hrefl2 : ∀ a : Wertung × Wertung, Verfeinerbar.Verfeinert a a := fun a => ⟨hrefl a.1, hrefl a.2⟩
  have hInnen : Exakt (fun p : Wertung × Wertung =>
      Wertung.oder (Wertung.und (Wertung.ofBool (fristKriegAbs2 l tag)) p.1)
        (Wertung.und (Wertung.ofBool (fristGefahr l tag)) p.2)) :=
    Exakt.prod_oder (f := fun a => Wertung.und (Wertung.ofBool (fristKriegAbs2 l tag)) a)
      (g := fun a => Wertung.und (Wertung.ofBool (fristGefahr l tag)) a) hrefl hrefl
      (Exakt.ofBool_und _ exakt_wertung) (Exakt.ofBool_und _ exakt_wertung)
  have hFrist : Exakt (fristWertung l tag) := Exakt.ofBool_oder (fristFest l tag) hInnen
  have hWe : Exakt (gesamt l tag) :=
    Exakt.prod_und (f := fristWertung l tag) (g := fun v => v) hrefl2 hrefl hFrist exakt_wertung
  have hWm : Monoton (gesamt l tag) := by
    intro a a' h
    exact Wertung.und_mono
      (Wertung.oder_mono (Wertung.verfeinert_refl _)
        (Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _) h.1.1)
          (Wertung.und_mono (Wertung.verfeinert_refl _) h.1.2))) h.2
  exact flach_monoton_exakt Ergebnis.offen (gesamt l tag) (fun _ => .zulaessig) (fun _ => .unzulaessig)
    (fun _ => rfl) hWm hWe (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide)
    (fun _ _ => by decide)

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (feststehend schlägt offen):** Ist am Tag `tag` keine Frist eines anwendbaren Tatbestands abgelaufen, ist die
    Todeserklärung unzulässig, gleich wie die drei Wertungen ausfallen. -/
theorem frist_fehlt_unzulaessig (l : Lage) (tag : Datum) (w : Wertungen)
    (h1 : fristFest l tag = false) (h2 : fristKriegAbs2 l tag = false) (h3 : fristGefahr l tag = false) :
    pruefe l tag w = .unzulaessig := by
  obtain ⟨⟨a, b⟩, c⟩ := w
  simp only [pruefe, gesamt, fristWertung, h1, h2, h3, Wertungen.verschollen]
  cases a <;> cases b <;> cases c <;> rfl

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (Frist allein genügt nicht):** Auch wenn eine feste Frist abgelaufen ist, ist die Todeserklärung ohne
    ernstliche Zweifel am Fortleben (`verschollen = nein`) unzulässig, und offen, solange diese Wertung offen ist. Für
    die Fristen des § 3 sagt das RS0075682; für die festen Fristen der §§ 4 bis 6 folgt es im Modell aus dem Wortlaut des
    § 2 mit § 1 Abs 1 (für § 4 siehe die Spannung zu RS0075691). -/
theorem rs0075682_frist_allein_genuegt_nicht (l : Lage) (tag : Datum) (p : Wertung × Wertung)
    (h : fristFest l tag = true) :
    pruefe l tag (p, .nein) = .unzulaessig ∧ pruefe l tag (p, .offen) = .offen ∧
      pruefe l tag (p, .ja) = .zulaessig := by
  simp only [pruefe, gesamt, fristWertung, h, Wertungen.verschollen]
  obtain ⟨a, b⟩ := p
  cases a <;> cases b <;> exact ⟨rfl, rfl, rfl⟩

/-- Die kalendarische Ordnung ist transitiv (`lt` dann `le`); Hilfssatz, gilt ohne Gültigkeit der Daten. -/
theorem lt_le_trans' {a b c : Datum} (h1 : lt a b = true) (h2 : le b c = true) : lt a c = true := by
  simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- Hilfssatz: `le` dann `le`. -/
theorem le_le_trans' {a b c : Datum} (h1 : le a b = true) (h2 : le b c = true) : le a c = true := by
  simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- Hilfssatz: Liegt `a` nicht nach `b`, ist das Jahr von `a` nicht größer. -/
theorem jahr_le_of_le {a b : Datum} (h : le a b = true) : a.jahr ≤ b.jahr := by
  simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  omega

/-- **Satz (Monatsfristen bleiben verstrichen):** Ist eine Monatsfrist an einem Tag verstrichen, so an jedem späteren. -/
theorem monateSeit_spaeter {e t1 t2 : Datum} {n : Nat} (h : monateSeit e n t1 = true) (h12 : le t1 t2 = true) :
    monateSeit e n t2 = true :=
  lt_le_trans' h h12

/-- **Satz (§ 3 bleibt erfüllt):** Ist die Frist des § 3 an einem Tag abgelaufen, so an jedem späteren. Wer am früheren
    Tag schon 80 wäre, ist es am späteren auch; die Frist wird mit der Zeit nie länger. -/
theorem frist3_spaeter {geburt t1 t2 : Datum} {y : Nat} (h : frist3 geburt y t1 = true)
    (h12 : le t1 t2 = true) : frist3 geburt y t2 = true := by
  have hj := jahr_le_of_le h12
  have hn : fristJahre3 geburt t2 ≤ fristJahre3 geburt t1 := by
    unfold fristJahre3
    by_cases ha : achtzigVollendet geburt t1 = true
    · have ha2 : achtzigVollendet geburt t2 = true := le_le_trans' ha h12
      simp [ha, ha2]
    · cases achtzigVollendet geburt t2 <;> simp [ha]
  simp only [frist3, jahreSeitJahresende, sperre25Vorbei, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- **Satz (feste Fristen bleiben abgelaufen):** `fristFest` an einem Tag heißt `fristFest` an jedem späteren. -/
theorem fristFest_spaeter {l : Lage} {t1 t2 : Datum} (h : fristFest l t1 = true) (h12 : le t1 t2 = true) :
    fristFest l t2 = true := by
  simp only [fristFest, List.any_cons, List.any_nil, Bool.or_false, Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with ⟨ha, hf⟩ | ⟨ha, hf⟩ | ⟨ha, hf⟩ | ⟨ha, hf⟩
  · exact Or.inl ⟨ha, frist3_spaeter hf h12⟩
  · refine Or.inr (Or.inl ⟨ha, ?_⟩)
    simp only [fristNach] at hf ⊢
    split at hf
    · rename_i k _
      simp only [frist4Abs1] at hf ⊢
      split at hf
      · simp only [jahreSeitJahresende, decide_eq_true_eq] at hf ⊢
        have := jahr_le_of_le h12
        omega
      · exact absurd hf (by simp)
    · exact absurd hf (by simp)
  · refine Or.inr (Or.inr (Or.inl ⟨ha, ?_⟩))
    simp only [fristNach] at hf ⊢
    split at hf
    · simp only [frist5] at hf ⊢
      split at hf
      · exact monateSeit_spaeter hf h12
      · exact monateSeit_spaeter hf h12
    · exact absurd hf (by simp)
  · refine Or.inr (Or.inr (Or.inr ⟨ha, ?_⟩))
    simp only [fristNach] at hf ⊢
    split at hf
    · exact monateSeit_spaeter hf h12
    · exact absurd hf (by simp)

/-- **Satz (§ 4 Abs 2 bleibt abgelaufen).** -/
theorem fristKriegAbs2_spaeter {l : Lage} {t1 t2 : Datum} (h : fristKriegAbs2 l t1 = true)
    (h12 : le t1 t2 = true) : fristKriegAbs2 l t2 = true := by
  simp only [fristKriegAbs2] at h ⊢
  split at h
  · exact monateSeit_spaeter h h12
  · exact absurd h (by simp)

/-- **Satz (§ 7 bleibt abgelaufen).** -/
theorem fristGefahr_spaeter {l : Lage} {t1 t2 : Datum} (h : fristGefahr l t1 = true)
    (h12 : le t1 t2 = true) : fristGefahr l t2 = true := by
  unfold fristGefahr at *
  cases hg : l.gefahr with
  | none => simp [hg] at h
  | some g =>
    simp only [hg, Bool.and_eq_true] at h ⊢
    exact ⟨h.1, monateSeit_spaeter h.2 h12⟩

/-- **Satz (einmal zulässig, bleibt zulässig):** Für jede Lage und jede Belegung der Wertungen: Ist die Todeserklärung
    am Tag `t1` zulässig, so an jedem späteren Tag `t2`. -/
theorem pruefe_spaeter_zulaessig {l : Lage} {t1 t2 : Datum} {w : Wertungen}
    (h : pruefe l t1 w = .zulaessig) (h12 : le t1 t2 = true) : pruefe l t2 w = .zulaessig := by
  obtain ⟨⟨a, b⟩, c⟩ := w
  have e1 := @fristFest_spaeter l t1 t2
  have e2 := @fristKriegAbs2_spaeter l t1 t2
  have e3 := @fristGefahr_spaeter l t1 t2
  simp only [pruefe, gesamt, fristWertung, Wertungen.verschollen] at h ⊢
  cases hf1 : fristFest l t1 <;> cases hf2 : fristKriegAbs2 l t1 <;> cases hf3 : fristGefahr l t1 <;>
    cases hg1 : fristFest l t2 <;> cases hg2 : fristKriegAbs2 l t2 <;> cases hg3 : fristGefahr l t2 <;>
    simp_all <;> cases a <;> cases b <;> cases c <;> simp_all [Wertung.oder, Wertung.und, Wertung.ofBool]

/-! ## § 3: Grenzen beidseitig -/

/-- **Satz (§ 3 Abs 1, zehn Jahre, Grenze):** Geburt 10. 5. 1980, letztes Lebenszeichen 2014: Am 31. 12. 2024 sind die
    zehn Jahre noch nicht verstrichen, am 1. 1. 2025 schon. -/
theorem frist3_grenzen_zehn :
    frist3 ⟨1980, 5, 10⟩ 2014 ⟨2024, 12, 31⟩ = false ∧ frist3 ⟨1980, 5, 10⟩ 2014 ⟨2025, 1, 1⟩ = true := by
  decide

/-- **Satz (§ 3 Abs 1, fünf Jahre ab 80, Grenze):** Geburt 1. 3. 1940, letztes Lebenszeichen 2018 (am Tag der
    Todeserklärung über 80): am 31. 12. 2023 nicht, am 1. 1. 2024 zulässig. -/
theorem frist3_grenzen_fuenf :
    frist3 ⟨1940, 3, 1⟩ 2018 ⟨2023, 12, 31⟩ = false ∧ frist3 ⟨1940, 3, 1⟩ 2018 ⟨2024, 1, 1⟩ = true := by
  decide

/-- **Satz (§ 3 Abs 1, Grenze am 80. Geburtstag):** Geburt 15. 6. 1946, letztes Lebenszeichen 2019. Die fünf Jahre sind
    mit Ende 2024 verstrichen, die zehn erst mit Ende 2029; die kürzere Frist gilt erst ab dem 80. Geburtstag: am
    14. 6. 2026 nicht, am 15. 6. 2026 zulässig. -/
theorem frist3_grenze_achtzigster_geburtstag :
    frist3 ⟨1946, 6, 15⟩ 2019 ⟨2026, 6, 14⟩ = false ∧ frist3 ⟨1946, 6, 15⟩ 2019 ⟨2026, 6, 15⟩ = true := by
  decide

/-- **Satz (§ 3 Abs 2 wirkt nur bei einem letzten Lebenszeichen vor dem Jahr des 15. Geburtstags):** Liegt das letzte Lebenszeichen im Jahr des
    15. Geburtstags oder später, ist die Sperre des § 3 Abs 2 stets vorbei, sobald die Frist des Abs 1 verstrichen ist.
    Bei der Fünf-Jahres-Frist (80 Jahre) gilt das für jedes letzte Lebenszeichen. -/
theorem sperre25_wirkt_nur_bei_jungen (geburt tag : Datum) (y : Nat) :
    (geburt.jahr + 15 ≤ y → jahreSeitJahresende y (fristJahre3 geburt tag) tag = true →
      frist3 geburt y tag = true) ∧
    (achtzigVollendet geburt tag = true → jahreSeitJahresende y 5 tag = true → frist3 geburt y tag = true) := by
  refine ⟨fun hy h => ?_, fun ha h => ?_⟩
  · have h' : y + fristJahre3 geburt tag < tag.jahr := of_decide_eq_true h
    simp only [frist3, h, Bool.true_and, sperre25Vorbei, geburtstag]
    apply decide_eq_true
    unfold fristJahre3 at h'
    by_cases ha : achtzigVollendet geburt tag = true
    · have hj := jahr_le_of_le ha
      simp only [geburtstag] at hj
      omega
    · have hf : fristJahre3 geburt tag = 10 := by simp [fristJahre3, ha]
      have h'' : y + 10 < tag.jahr := hf ▸ (of_decide_eq_true h)
      omega
  · have hj := jahr_le_of_le ha
    simp only [geburtstag] at hj
    have h' : y + 5 < tag.jahr := of_decide_eq_true h
    have hf : fristJahre3 geburt tag = 5 := by simp [fristJahre3, ha]
    simp only [frist3, hf, h, Bool.true_and, sperre25Vorbei, geburtstag]
    exact decide_eq_true (by omega)

/-- **Satz (§ 3 Abs 2, Grenze):** Geburt 10. 5. 2000. Letztes Lebenszeichen 2014 (Jahr des 14. Geburtstags): am
    1. 1. 2025 sind die zehn Jahre verstrichen, § 3 Abs 2 sperrt aber bis Ende 2025 (31. 12. 2025 nicht, 1. 1. 2026
    zulässig). Letztes Lebenszeichen 2015 (15. Geburtstag): § 3 Abs 2 wirkt nicht mehr. -/
theorem sperre25_grenze :
    jahreSeitJahresende 2014 10 ⟨2025, 1, 1⟩ = true ∧ frist3 ⟨2000, 5, 10⟩ 2014 ⟨2025, 1, 1⟩ = false ∧
    frist3 ⟨2000, 5, 10⟩ 2014 ⟨2025, 12, 31⟩ = false ∧ frist3 ⟨2000, 5, 10⟩ 2014 ⟨2026, 1, 1⟩ = true ∧
    frist3 ⟨2000, 5, 10⟩ 2015 ⟨2025, 12, 31⟩ = false ∧ frist3 ⟨2000, 5, 10⟩ 2015 ⟨2026, 1, 1⟩ = true := by
  decide

/-- **Satz (§ 3 Abs 2, verschwundenes Kind):** Geburt 1. 9. 2010, letztes Lebenszeichen 2012: Die zehn Jahre sind mit
    Ende 2022 verstrichen, die Todeserklärung ist nach § 3 aber erst ab 1. 1. 2036 zulässig (Ende des Jahres des 25.
    Geburtstags). -/
theorem sperre25_kind :
    jahreSeitJahresende 2012 10 ⟨2023, 1, 1⟩ = true ∧
    frist3 ⟨2010, 9, 1⟩ 2012 ⟨2035, 12, 31⟩ = false ∧ frist3 ⟨2010, 9, 1⟩ 2012 ⟨2036, 1, 1⟩ = true := by
  decide

/-- **Satz (§ 3 Abs 2 bei Geburt am 1. Jänner, Lesart):** Geburt 1. 1. 2000, letztes Lebenszeichen 2010: Das
    25. Lebensjahr gilt mit dem Anfang des 1. 1. 2025 als vollendet, die Sperre dauert bis Ende 2025 (am 1. 1. 2025 nicht,
    am 1. 1. 2026 zulässig). -/
theorem sperre25_erster_jaenner :
    frist3 ⟨2000, 1, 1⟩ 2010 ⟨2025, 1, 1⟩ = false ∧ frist3 ⟨2000, 1, 1⟩ 2010 ⟨2026, 1, 1⟩ = true := by
  decide

/-! ## §§ 4 bis 7: Grenzen beidseitig -/

/-- **Satz (§ 4 Abs 1, Grenze):** Krieg beendet 2025: ein Jahr nach Ende 2025, also am 31. 12. 2026 nicht, am 1. 1.
    2027 abgelaufen. **§ 4 Abs 2:** vermisst am 20. 3. 2024: am 20. 3. 2025 nicht, am 21. 3. 2025 abgelaufen. -/
theorem frist4_grenzen :
    frist4Abs1 ⟨some 2025, ⟨2024, 3, 20⟩⟩ ⟨2026, 12, 31⟩ = false ∧
    frist4Abs1 ⟨some 2025, ⟨2024, 3, 20⟩⟩ ⟨2027, 1, 1⟩ = true ∧
    frist4Abs1 ⟨none, ⟨2024, 3, 20⟩⟩ ⟨2040, 1, 1⟩ = false ∧
    frist4Abs2 ⟨none, ⟨2024, 3, 20⟩⟩ ⟨2025, 3, 20⟩ = false ∧
    frist4Abs2 ⟨none, ⟨2024, 3, 20⟩⟩ ⟨2025, 3, 21⟩ = true := by
  decide

/-- **Satz (§ 5 Abs 1, Grenze):** Untergang am 31. 8. 2025: sechs Monate enden am 28. 2. 2026 (Klemmregel); am 28. 2.
    nicht, am 1. 3. 2026 abgelaufen. -/
theorem frist5_grenzen :
    frist5 ⟨some ⟨2025, 8, 31⟩, ⟨2025, 8, 30⟩, 12, ⟨2025, 9, 1⟩⟩ ⟨2026, 2, 28⟩ = false ∧
    frist5 ⟨some ⟨2025, 8, 31⟩, ⟨2025, 8, 30⟩, 12, ⟨2025, 9, 1⟩⟩ ⟨2026, 3, 1⟩ = true := by
  decide

/-- **Satz (§ 5 Abs 2, Rahmen des Vorlaufs):** zwei Monate nicht, drei Monate und zwölf Monate zulässig, dreizehn nicht.
    -/
theorem vorlauf_grenzen :
    vorlaufZulaessig 2 = false ∧ vorlaufZulaessig 3 = true ∧ vorlaufZulaessig 12 = true ∧
    vorlaufZulaessig 13 = false := by
  decide

/-- **Satz (§ 5 Abs 2, ein Jahr Vorlauf, Grenze):** letzte Nachricht vom intakten Schiff am 10. 1. 2025, Untergang
    nicht feststellbar: Die sechs Monate beginnen am 10. 1. 2026 und enden am 10. 7. 2026; am 10. 7. nicht, am 11. 7.
    2026 abgelaufen. Mit einem vom Gericht auf drei Monate verkürzten Vorlauf schon am 11. 10. 2025. Ein Vorlauf von zwei
    Monaten liegt außerhalb des Rahmens; dann gilt das gesetzliche Jahr. -/
theorem frist5_abs2_grenzen :
    frist5 ⟨none, ⟨2025, 1, 10⟩, 12, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 10⟩ = false ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 12, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 3, ⟨2025, 1, 20⟩⟩ ⟨2025, 10, 10⟩ = false ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 3, ⟨2025, 1, 20⟩⟩ ⟨2025, 10, 11⟩ = true ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 2, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 10⟩ = false ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 2, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true := by
  decide

/-- **Satz (§ 5 Abs 2 zweistufig, Lesart):** Vorlauf drei Monate ab 30. 11. 2025 endet am 28. 2. 2026, die sechs
    Monate danach am 28. 8. 2026. Neun Monate in einem Schritt endeten am 30. 8. 2026: Am 29. 8. 2026 ist die Frist nach
    der zweistufigen Rechnung abgelaufen, nach der einstufigen nicht. -/
theorem see_zweistufig_ne_direkt :
    plusMonate (plusMonate ⟨2025, 11, 30⟩ 3) 6 = ⟨2026, 8, 28⟩ ∧ plusMonate ⟨2025, 11, 30⟩ 9 = ⟨2026, 8, 30⟩ ∧
    frist5 ⟨none, ⟨2025, 11, 30⟩, 3, ⟨2025, 12, 1⟩⟩ ⟨2026, 8, 29⟩ = true ∧
    monateSeit ⟨2025, 11, 30⟩ 9 ⟨2026, 8, 29⟩ = false := by
  decide

/-- **Satz (§ 6, Grenze):** Absturz am 5. 4. 2026: am 5. 7. 2026 nicht, am 6. 7. 2026 abgelaufen; ist das Ereignis nicht
    feststellbar, zählt das letzte Lebenszeichen (hier 4. 4. 2026: am 5. 7. abgelaufen). -/
theorem frist6_grenzen :
    frist6 ⟨some ⟨2026, 4, 5⟩, ⟨2026, 4, 4⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 5⟩ = false ∧
    frist6 ⟨some ⟨2026, 4, 5⟩, ⟨2026, 4, 4⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 6⟩ = true ∧
    frist6 ⟨none, ⟨2026, 4, 4⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 4⟩ = false ∧
    frist6 ⟨none, ⟨2026, 4, 4⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 5⟩ = true := by
  decide

/-- **Beispiel (RS0123934, Anwendung):** abgängig am Sonntag, 10. 3. 2024, Rückkehr am 11. 3. 2024 erwartet: Die
    Jahresfrist des § 7 beginnt mit Ablauf des 11. 3. 2024 und endet am 11. 3. 2025; am 11. 3. 2025 ist sie nicht, am
    12. 3. 2025 ist sie abgelaufen. -/
theorem rs0123934_frist_beispiel :
    endeLebensgefahrNachAbgaengigkeit ⟨2024, 3, 10⟩ = ⟨2024, 3, 11⟩ ∧
    frist7 ⟨⟨2024, 3, 10⟩, endeLebensgefahrNachAbgaengigkeit ⟨2024, 3, 10⟩⟩ ⟨2025, 3, 11⟩ = false ∧
    frist7 ⟨⟨2024, 3, 10⟩, endeLebensgefahrNachAbgaengigkeit ⟨2024, 3, 10⟩⟩ ⟨2025, 3, 12⟩ = true := by
  decide

/-! ## Beispiele für `pruefe`: jeder Ausgang, § 8 und die Spannung -/

/-- Beispiellage: Bergsteigerin, geboren 12. 4. 1971, am 14. 2. 2026 abgängig, Rückkehr am 15. 2. 2026 erwartet
    (§ 7 mit RS0123934). -/
def bergsteigerin : Lage :=
  { geburt := ⟨1971, 4, 12⟩, letztesJahr := 2026, krieg := none, see := none, luft := none,
    gefahr := some ⟨⟨2026, 2, 14⟩, endeLebensgefahrNachAbgaengigkeit ⟨2026, 2, 14⟩⟩ }

/-- **Beispiel (jeder Ausgang von `pruefe`):** Am 16. 2. 2027 (Jahresfrist des § 7 abgelaufen) ist die Todeserklärung
    zulässig, wenn Lebensgefahr und Verschollenheit bejaht sind, offen, solange die Lebensgefahr offen ist, und
    unzulässig, wenn die Lebensgefahr verneint wird (dann gilt nur § 3, Frist bis Ende 2036). Am 15. 2. 2027 ist sie
    unzulässig (hier mit bejahten Wertungen gezeigt; für jede Belegung folgt es aus `frist_fehlt_unzulaessig`). -/
theorem bergsteigerin_ausgaenge :
    pruefe bergsteigerin ⟨2027, 2, 16⟩ ((.offen, .ja), .ja) = .zulaessig ∧
    pruefe bergsteigerin ⟨2027, 2, 16⟩ ((.offen, .offen), .ja) = .offen ∧
    pruefe bergsteigerin ⟨2027, 2, 16⟩ ((.offen, .nein), .ja) = .unzulaessig ∧
    pruefe bergsteigerin ⟨2027, 2, 15⟩ ((.offen, .ja), .ja) = .unzulaessig ∧
    pruefe bergsteigerin ⟨2036, 12, 31⟩ ((.offen, .nein), .ja) = .unzulaessig ∧
    pruefe bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .nein), .ja) = .zulaessig := by
  decide

/-- Beispiellage: Matrose einer bewaffneten Macht, im Krieg auf See vermisst am 3. 5. 2025, Schiff am selben Tag
    untergegangen, der Krieg dauert an. -/
def matroseImKrieg : Lage :=
  { geburt := ⟨1995, 1, 1⟩, letztesJahr := 2025, krieg := some ⟨none, ⟨2025, 5, 3⟩⟩,
    see := some ⟨some ⟨2025, 5, 3⟩, ⟨2025, 5, 2⟩, 12, ⟨2025, 5, 3⟩⟩, luft := none, gefahr := none }

/-- **Satz (§ 8 kann verzögern):** Beim Matrosen im Krieg sind die sechs Monate des § 5 am 4. 11. 2025 abgelaufen, § 5
    ist wegen § 8 aber nicht anwendbar; solange der Krieg andauert und die hohe Wahrscheinlichkeit des Todes (§ 4 Abs 2)
    verneint ist, bleibt die Todeserklärung unzulässig, bis die Frist des § 3 abgelaufen ist (am 1. 1. 2030 und am
    31. 12. 2035 unzulässig, ab 1. 1. 2036 zulässig). Mit bejahter hoher Wahrscheinlichkeit ist sie ab dem 4. 5. 2026
    zulässig. -/
theorem vorrang_krieg_verzoegert :
    (match matroseImKrieg.see with | some s => frist5 s ⟨2025, 11, 4⟩ | none => false) = true ∧
    anwendbar matroseImKrieg .see = false ∧
    pruefe matroseImKrieg ⟨2030, 1, 1⟩ ((.nein, .offen), .ja) = .unzulaessig ∧
    pruefe matroseImKrieg ⟨2035, 12, 31⟩ ((.nein, .offen), .ja) = .unzulaessig ∧
    pruefe matroseImKrieg ⟨2036, 1, 1⟩ ((.nein, .offen), .ja) = .zulaessig ∧
    pruefe matroseImKrieg ⟨2026, 5, 3⟩ ((.ja, .offen), .ja) = .unzulaessig ∧
    pruefe matroseImKrieg ⟨2026, 5, 4⟩ ((.ja, .offen), .ja) = .zulaessig := by
  decide

/-- Beispiellage: Kriegsvermisster, Krieg 2024 beendet, vermisst am 1. 6. 2023. -/
def kriegsvermisster : Lage :=
  { geburt := ⟨1990, 1, 1⟩, letztesJahr := 2023, krieg := some ⟨some 2024, ⟨2023, 6, 1⟩⟩, see := none,
    luft := none, gefahr := none }

/-- **Satz (Spannung zu RS0075691):** Beim Kriegsvermissten ist die Frist des § 4 Abs 1 am 1. 1. 2026 abgelaufen. Nach
    dem Wortlaut (§ 2 mit § 1 Abs 1) ist die Todeserklärung ohne ernstliche Zweifel am Fortleben unzulässig; nach dem
    Rechtssatz von 1949 genügte bei § 4 die nachrichtenlose Abwesenheit (nicht modelliert). -/
theorem wortlaut_kriegsvermisster_ohne_zweifel :
    fristFest kriegsvermisster ⟨2026, 1, 1⟩ = true ∧
    pruefe kriegsvermisster ⟨2026, 1, 1⟩ ((.offen, .offen), .nein) = .unzulaessig ∧
    pruefe kriegsvermisster ⟨2025, 12, 31⟩ ((.nein, .offen), .ja) = .unzulaessig := by
  decide

/-- Beispieltatsachen für die Ausschlüsse (Ergänzung des Reviews zu PR #906): keine Umstände der §§ 4 bis 7. -/
def lageLeer : Lage :=
  { geburt := ⟨1990, 1, 1⟩, letztesJahr := 2020, krieg := none, see := none, luft := none, gefahr := none }

/-- Beispiel für die Umstände des § 4 (Ergänzung des Reviews zu PR #906). -/
def kriegX : Krieg := ⟨none, ⟨2025, 5, 3⟩⟩
/-- Beispiel für die Umstände des § 5. -/
def seeX : See := ⟨some ⟨2025, 5, 3⟩, ⟨2025, 5, 2⟩, 12, ⟨2025, 5, 3⟩⟩
/-- Beispiel für die Umstände des § 6. -/
def luftX : Luft := ⟨some ⟨2025, 5, 3⟩, ⟨2025, 5, 2⟩, ⟨2025, 5, 3⟩⟩
/-- Beispiel für die Umstände des § 7. -/
def gefahrX : Gefahr := ⟨⟨2025, 5, 3⟩, ⟨2025, 5, 4⟩⟩

/-- **Satz (Ausschlüsse: § 8 für § 5 und § 6, § 7 gegen §§ 4 bis 6; jede Kombination):** Ohne besondere Umstände ist nur
    § 3 anwendbar. Mit Krieg sind § 5 und § 6 ausgeschlossen (§ 8), § 4 bleibt anwendbar; See, Luft und Gefahr sind
    allein anwendbar. § 7 gilt nur „unter anderen als den in den §§ 4 bis 6 bezeichneten Umständen“: Mit Krieg, See oder
    Luft ist er nicht anwendbar. Die Beispiele schließen die Mutationen der Verknüpfung in `anwendbar` aus. -/
theorem anwendbar_ausschluesse :
    anwendbar lageLeer .allgemein = true ∧ anwendbar lageLeer .krieg = false ∧ anwendbar lageLeer .see = false ∧
    anwendbar lageLeer .luft = false ∧ anwendbar lageLeer .gefahr = false ∧
    anwendbar { lageLeer with krieg := some kriegX } .krieg = true ∧
    anwendbar { lageLeer with krieg := some kriegX, see := some seeX } .see = false ∧
    anwendbar { lageLeer with krieg := some kriegX, luft := some luftX } .luft = false ∧
    anwendbar { lageLeer with luft := some luftX } .luft = true ∧
    anwendbar { lageLeer with see := some seeX } .see = true ∧
    anwendbar { lageLeer with gefahr := some gefahrX } .gefahr = true ∧
    anwendbar { lageLeer with gefahr := some gefahrX, krieg := some kriegX } .gefahr = false ∧
    anwendbar { lageLeer with gefahr := some gefahrX, see := some seeX } .gefahr = false ∧
    anwendbar { lageLeer with gefahr := some gefahrX, luft := some luftX } .gefahr = false := by
  decide

end AustrianLawLean.TEG.Verschollenheit
