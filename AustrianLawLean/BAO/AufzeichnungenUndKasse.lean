import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.BuchfuehrungInventar
import AustrianLawLean.UStG.Aufzeichnung

/-! # Aufbewahrung, Kassen und Aufzeichnungspflichten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, BAO § 131 (NOR40274681), § 131b (NOR40186000), § 132 (NOR12057374), § 132a (NOR40274682), UGB § 212 (NOR40167603), BarUV 2015 § 1 (NOR40174692), § 2 (NOR40274671), § 3 (NOR40185801), § 4 (NOR40174695), § 5 (NOR40174696), § 6 (NOR40174697), § 9 (NOR40274672), RKSV § 7 (NOR40185855), FinStrG § 49d (NOR40218700), § 51a (NOR40273561).

§ 6 BarUV (Auszug): „Betriebe sind hinsichtlich ihrer Umsätze,“ … „von der Registrierkassenpflicht nach § 131b BAO ausgenommen.“ Dazwischen stehen die Voraussetzungen: keine Gegenleistung durch Bezahlung mit Bargeld unmittelbar an den Leistungserbringer und im Wege einer Online-Plattform abgeschlossene Vereinbarungen.

Weitere Rechtsgrundlagen (nur die genannten Absätze, keine Vollabdeckung dieser Paragraphen):
* BAO § 323 (NOR40279883): Abs 45 Satz 3 (nur im Text zitiert, ohne Stellenschlüssel: die Übergangsparagraphen § 323 BAO und § 28 UStG haben je mehrere hundert Sätze)
* UGB § 190 (NOR40279622): Abs 4 (Veränderungen, siehe `UGB.BuchfuehrungInventar`)
* UStG 1994 § 18 (NOR40263529): Abs 10 bis 12, § 28 (NOR40279898): Abs 47 Z 1 (ebenfalls nur im Text zitiert)

## Was das Modul rechnet

* **Aufbewahrung (`status`):** Wie lange Bücher, Belege und Unterlagen nach § 132 BAO, § 212 UGB und § 18 Abs 10 UStG noch aufzubewahren sind. Ob ein anhängiges Verfahren die Frist verlängert, ist je Rechtsgrundlage eine eigene Eingabe (`Verfahren`): § 132 Abs 1 BAO verlangt ein Abgabenverfahren, in dem der zur Führung Verpflichtete Parteistellung hat, § 212 Abs 1 UGB jedes gerichtliche oder behördliche Verfahren, in dem der Unternehmer Partei ist.
* **Eintragungsfrist (`eintragungsende`):** Das Ende der Frist „einen Monat und 15 Tage nach Ablauf des Kalendermonats“ (§ 131 Abs 1 Z 2 lit a BAO), kalendergenau (Monatsfrist mit Klemmregel, dann 15 Tage).
* **Beginn der Kassenpflicht (`erstmalig`):** Beginn der Registrierkassen- und Belegerteilungspflicht nach § 131b Abs 1 Z 2 und Abs 3 BAO und § 2 Abs 2 BarUV, mit den Sonderfällen der BarUV und der Übergangsfrist für Altautomaten.
* **Erleichterungen und Ausnahmen (`erleichterung`, `onlineKassenausnahme`):** Beide Vorschriften nennen nur hinreichende Voraussetzungen; das Ergebnis `Hinreichend.nichtGeregelt` heißt nicht ‚keine Erleichterung‘.
* **Weiteres:** Soll-Vorschriften zur Unveränderbarkeit (`aenderungSollErfuellt`), die Prüfliste des Datenerfassungsprotokolls (`protokoll`), Mindestangaben des Belegs (`barbeleg`) und seine Aufbewahrung (`aufbewahrung`), die Fristen für Plattformen (`plattformFristen`, `mitPlattform`) und die Obergrenzen der Geldstrafen nach §§ 49d und 51a FinStrG.

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Spannungen

* **Fristbeginn bei Grundstücken und WGG-Übertragungen:** § 18 Abs 10 UStG nennt 22 bzw. 12 Jahre, aber keinen Fristbeginn (siehe `UStG.Aufzeichnung`). Das Modul rechnet die Frist ab einem Jahr, das der Aufrufer als Fristbeginn wählt (`Bezug.grundstueck`, `Bezug.wggSonderfall`), und führt keinen eigenen Beginn ein; ist keiner gewählt, bleibt das Ergebnis offen.
* **Ein Monat und 15 Tage: Monat zuerst oder Tage zuerst:** Das Modul rechnet zuerst die Monatsfrist (Ende des Kalendermonats plus ein Monat, mit Klemmregel) und danach 15 Tage. Rechnete man zuerst die 15 Tage und danach den Monat, ergäbe sich für April der 15. Juni statt des 14. Juni. Der Wortlaut entscheidet das nicht; es ist eine Lesart.

## Befunde

* **Die Eintragungsfrist ist keine feste Tageszahl (`eintragungsende_grenzfaelle`, `eintragungsfrist_laenge`):** Sie endet für April am 14. Juni, für Februar am 12. April (2026), für das erste Quartal am 15. Mai, nicht jeweils am 15. des übernächsten Monats. Sie ist zwischen 43 und 46 Tagen nach dem Monats- bzw. Quartalsende lang.
* **BAO- und UGB-Verfahren sind getrennt (`ugbVerfahren_haelt_keinenBaoBezug`):** Ein anhängiges Verfahren nach § 212 UGB verlängert die Aufbewahrung nach § 132 BAO nicht und umgekehrt; das Modul fragt beide Voraussetzungen einzeln.
* **Altautomaten (`altautomat_nicht_vor_2027`):** Für vor dem 1. Jänner 2016 in Betrieb genommene Automaten, die den Anforderungen der §§ 131b und 132a BAO nicht entsprechen, beginnen Kassen- und Belegpflicht frühestens am 1. Jänner 2027 (§ 323 Abs 45 Satz 3 BAO); das Modul schiebt den Beginn auf diesen Tag, wenn die allgemeine Rechnung früher läge.
* **Erleichterung und Online-Ausnahme sind hinreichende Gründe (`erleichterung_nur_bis_45000`, `onlineAusnahme_nur_ohne_direktbargeld`):** Fehlen die Voraussetzungen, sagen §§ 1 bis 6 BarUV nichts; das Ergebnis ist `nichtGeregelt`, nicht ‚nicht ausgenommen‘.
* **Strafen (`plattformStrafe_nur_bei_vorsatz_oder_grobFahrl`, `verfaelschung_nur_bei_vorsatz`):** Eine Obergrenze gibt es nur bei Vorsatz (§ 51a) bzw. bei Vorsatz oder grober Fahrlässigkeit (§ 49d); einfache Fahrlässigkeit ist kein Tatbestand.

## Annahmen

* **Annahme (BAO-Verfahren bei Grundstücken und Plattformen):** Die Unterlagen nach § 18 Abs 10 bis 12 UStG sind Aufzeichnungen aufgrund von Abgabenvorschriften; für die Verlängerung bei anhängigem Verfahren gilt § 132 Abs 1 BAO (Eingabe `Verfahren.bao`).
* **Annahme (Fristende bei freien Tagen):** `eintragungsendeEffektiv` rückt das Ende nach § 108 Abs 3 BAO auf den nächsten Werktag. Dass diese Regel für die Frist des § 131 Abs 1 Z 2 lit a BAO gilt, nennt der Text nicht ausdrücklich; `eintragungsende` gibt das rechnerische Ende ohne Verschiebung.
* **Annahme (Erstes Überschreiten):** Die Eingaben von `erstmalig` sind die Jahreswerte bis zum Ablauf des Voranmeldungszeitraums, in dem die Grenze erstmals überschritten wurde; wer ihn bestimmt, ist der Aufrufer. Bei § 2 Abs 2 BarUV muss der Zeitraum die Überschreitung der besonderen Grenze von 45 000 Euro betreffen. Barumsätze sind Umsätze mit Bargeld, Karte oder gleichgestellten Zahlungsmitteln (§ 131b Abs 1 Z 3 BAO).
* **Annahme (Belegpflicht):** § 132a Abs 1 BAO kennt keine Umsatzgrenze; die Belegpflicht beginnt in `erstmalig` ohne Schwellenprüfung mit dem Beginn der Kassenpflicht, bei der Sonderregel des § 2 Abs 2 BarUV am selben Tag.
* **Annahme (Berechtigungsausweise):** Nach § 132a Abs 7 BAO „können“ Angaben und Durchschrift bei vollständig erfassten Berechtigungsausweisen unterbleiben; `barbeleg` und `aufbewahrung` nehmen dann die Z 2 und 3 des Abs 3 bzw. die Durchschrift aus der Prüfung. Ohne diese Eingabe gilt die Regel des Abs 3 und des Abs 6.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 250 Mutanten, 234 gültig, 233 getötet, 1 überlebt, 16 ungültig (Fehler in einer Definition).
* Der Überlebende ist gleichwertig: In `aufbewahrung` ersetzt `.baoAbweichend` den Bezug `.baoBeleg` für die Zweitschrift; beide Bezüge haben dieselbe Frist (sieben Jahre) und dasselbe Verfahren (BAO).
* Sätze ohne brechenden Mutanten: nur das private Hilfslemma `foldl_ja` (kein Schlüsselsatz).
* Definitionen ohne gültigen Mutanten: `Status.ofWertung`, `verfahrenFuer`, `monatsletzter` (jede Änderung ist ein Fehler im Typ oder eine äquivalente Umformung).

## Nicht modelliert

* Automatische Löschfreigabe, vollständige RKSV-Konformität, Schuldbeweis und konkrete Strafbemessung.
* Das Ende der Pflicht im Folgejahr (Wegfall bei Nichtüberschreiten und „absehbar“, § 131b Abs 3 Satz 2 BAO, § 2 Abs 3 BarUV): ein unbestimmter Rechtsbegriff, kein Rechenschritt.
* Abgabenverfahren: die Frage, ob ein Verfahren „anhängig“ ist und ob die Unterlagen dort „von Bedeutung“ sind, ist Eingabe (`Verfahren`).

@nicht-modelliert 10003940/p131/abs1/satz1-7: Führung der Bücher im Ausland, Überblick und Verfolgbarkeit der Geschäftsvorfälle: Ordnungsvorschriften für die Buchführung, nicht der Aufbewahrung und Kasse.
@nicht-modelliert 10003940/p131/abs1/z1/satz1-3: Sprache der Bücher und Übersetzung: Ordnungsvorschrift ohne Rechenschritt.
@nicht-modelliert 10003940/p131/abs1/z2/lita/satz1: Eintragungen sollen geordnet, vollständig, richtig und zeitgerecht erfolgen: Soll-Vorschrift ohne Rechenschritt; die Zeitgerechtheit rechnet eintragungsende.
@nicht-modelliert 10003940/p131/abs1/z3/satz1-2: Bezeichnung der Konten und Bücher: Ordnungsvorschrift ohne Rechenschritt.
@nicht-modelliert 10003940/p131/abs1/z4/satz1-2: Fortlaufende Seitenzahlen und Kontenregister bei gebundenen Büchern: Ordnungsvorschrift ohne Rechenschritt.
@nicht-modelliert 10003940/p131/abs1/z5: Geordnete Aufbewahrung der Belege, damit die Überprüfung jederzeit möglich ist: Ordnungsvorschrift ohne Rechenschritt.
@nicht-modelliert 10003940/p131/abs1/z6/lita/satz1-2: Schreibmittel und leere Zwischenräume: Soll-Vorschrift zur Form der Eintragung, nicht modelliert.
@nicht-modelliert 10003940/p131/abs2: Sinngemäße Geltung für maschinell festgehaltene Geschäftsvorfälle samt Nachweis der Zusammenhänge: Ordnungsvorschrift ohne Rechenschritt.
@nicht-modelliert 10003940/p131/abs3/satz1-3: Führung von Büchern auf Datenträgern, Hilfsmittel und Wiedergaben: Ordnungs- und Mitwirkungsvorschrift ohne Rechenschritt.
@nicht-modelliert 10003940/p131/abs4/satz2: Rückwirkende Inkraftsetzung der Verordnung über Erleichterungen: Verordnungsverfahren.
@nicht-modelliert 10003940/p131/abs4/z2-4: Weitere Fälle zulässiger Erleichterungen (begünstigte Körperschaften, Automaten, Betriebe ohne Barzahlung): die Voraussetzungen sind nicht modelliert; Zugang.erleichtert setzt die Prüfung voraus.
@nicht-modelliert 10003940/p132/abs2/satz1-2: Aufbewahrung auf Datenträgern (Wiedergabe vollständig, geordnet, inhaltsgleich, urschriftgetreu): Formvorschrift für die Art der Aufbewahrung, keine Frist.
@nicht-modelliert 10003940/p132/abs3/satz1-2: Hilfsmittel und Wiedergaben bei Aufbewahrung auf Datenträgern: Mitwirkungspflicht gegenüber der Behörde, keine Frist.
@nicht-modelliert 10003940/p131b/abs2/satz1-2: Technische Sicherheitseinrichtung, kryptographische Signatur und Siegel: technische Anforderungen, keine Rechenregel (siehe RKSV).
@nicht-modelliert 10003940/p131b/abs3/satz2: Wegfall der Pflicht im Folgejahr, wenn die Grenzen nicht überschritten werden und dies „absehbar“ ist: unbestimmter Rechtsbegriff, Eingabe des Aufrufers.
@nicht-modelliert 10003940/p131b/abs4/satz1-5: Feststellungsbescheid über die Manipulationssicherheit geschlossener Gesamtsysteme: Verfahrensvorschrift, kein Rechenschritt.
@nicht-modelliert 10003940/p131b/abs5/satz1: Verordnungsermächtigung für Sicherheitseinrichtung, Erleichterungen und Meldungen.
@nicht-modelliert 10003940/p131b/abs5/z1-4: Gegenstände der Verordnungsermächtigung (siehe Abs 5 Satz 1).
@nicht-modelliert 10003940/p132a/abs1/satz2-4: Form des Belegs (elektronischer Beleg, Auslesen vor Ort, Ausdruck auf Verlangen): Formvorschrift ohne Rechenschritt.
@nicht-modelliert 10003940/p132a/abs1/satz5-6: Begriff der Barzahlung (Karte, Barscheck, Gutschein): das Modell nimmt die Barzahlung als Eingabe (Barumsatz), die Begriffsbestimmung steht in § 131b Abs 1 Z 3 BAO.
@nicht-modelliert 10003940/p132a/abs2: Erfüllung der Belegerteilung durch die Organgesellschaft oder eine Personengesellschaft der Unternehmereinheit: Zurechnung ohne Rechenschritt.
@nicht-modelliert 10003940/p132a/abs4/satz1-2: Angaben durch Symbole, Schlüsselzahlen oder Hinweis auf andere Unterlagen: Zulässigkeit der Ausdrucksform, nicht modelliert.
@nicht-modelliert 10003940/p132a/abs5: Pflicht des Leistungsempfängers zur Entgegennahme und Mitnahme des Belegs: keine Pflicht des Unternehmers.
@nicht-modelliert 10003940/p132a/abs6/z1/satz2: Speicherung auf Datenträgern gilt als Zweitschrift: Formvorschrift.
@nicht-modelliert 10003940/p132a/abs8/satz1-2: Weitere Angaben des Belegs bei elektronischen Aufzeichnungssystemen und Verordnungsermächtigung (RKSV): technische Angaben, keine Rechenregel.
@nicht-modelliert 20009267/p1/abs2: Rückrechnung der Tageslosung aus Anfangs- und Endbestand: Rechenweg der Losungsermittlung, nicht der Pflichten.
@nicht-modelliert 20009267/p1/abs3/satz1-2: Dokumentation und Zeitpunkt der Rückrechnung: Verfahrensvorschrift zur Losungsermittlung.
@nicht-modelliert 20009267/p2/abs1/satz2: Verweis auf § 1 Abs 3 für die Ermittlung der Jahresumsatzgrenze; der Jahresumsatz ist Eingabe.
@nicht-modelliert 20009267/p2/abs3: Wegfall der Pflichten im Folgejahr bei Nichtüberschreiten und absehbarer Nichtüberschreitung: unbestimmter Rechtsbegriff, Eingabe des Aufrufers.
@nicht-modelliert 20009267/p3/abs1-2: Vereinfachte Losungsermittlung für wirtschaftliche Geschäftsbetriebe gemeinnütziger Körperschaften (§ 45 Abs 1a und 2 BAO): die Voraussetzungen sind nicht modelliert; Zugang.erleichtert setzt die Prüfung voraus.
@nicht-modelliert 20009267/p4/abs1: Warenausgabe- und Dienstleistungsautomaten ab 2016 mit Einzelumsätzen bis 20 Euro: die Voraussetzungen sind nicht modelliert; Zugang.erleichtert setzt die Prüfung voraus.
@nicht-modelliert 20009267/p4/abs2/satz1-2: Durchführung der vereinfachten Losungsermittlung bei Automaten (Zählwerke, Kassenentleerung): Verfahren, keine Pflichtenfrage.
@nicht-modelliert 20009267/p9/abs1/satz1-2: Inkrafttreten der Verordnung und Außerkrafttreten der Barbewegungs-VO: Fassung vor 2016 nicht modelliert.
@nicht-modelliert 20009267/p9/abs3-5: Inkrafttreten späterer Fassungen: keine Rechenregel.
-/
-- Modultabelle: Aufbewahrung, Kassen und Aufzeichnungspflichten | `verfahren_haelt_baoBezug`, `ugbVerfahren_haelt_keinenBaoBezug`, `grundstueck_ohneFristbeginn_offen`, `datentraeger_verschaerft`, `eintragungsende_grenzfaelle`, `eintragungsfrist_laenge`, `altautomat_nicht_vor_2027`, `erleichterung_nur_bis_45000`, `onlineAusnahme_nur_ohne_direktbargeld`, `protokoll_braucht_export_ab_2017`, `verfahren_haelt_plattform`, `plattformStrafe_nur_bei_vorsatz_oder_grobFahrl`, `verfaelschung_nur_bei_vorsatz`

namespace AustrianLawLean.BAO.AufzeichnungenUndKasse
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Kalender)
open AustrianLawLean.UGB.BuchfuehrungInventar (Veraenderung verstoesstGegenAbs4)

/-! ## Aufbewahrung von Büchern, Belegen und Unterlagen (§ 132 BAO, § 212 UGB, § 18 Abs 10 UStG) -/

/-- Eine Aufbewahrungspflicht samt dem Jahr, von dessen Ende an die Frist läuft. Bei den Bezügen zu Grundstücken und WGG-Übertragungen ist das Jahr
    die Wahl des Aufrufers (§ 18 Abs 10 UStG nennt keinen Fristbeginn); none heißt dort: Fristbeginn nicht gewählt. -/
inductive Bezug where
  /-- Bücher und Aufzeichnungen nach der BAO: das Jahr, für das die Eintragungen vorgenommen wurden. -/
  | baoBuch (jahrFuerDasEingetragenWurde : Nat)
  /-- Belege, Geschäftspapiere und sonstige Unterlagen nach der BAO: das Jahr, auf das sie sich beziehen. -/
  | baoBeleg (bezugsjahr : Nat)
  /-- Bücher oder Belege bei vom Kalenderjahr abweichendem Wirtschaftsjahr: das Jahr, in dem das Wirtschaftsjahr endet. -/
  | baoAbweichend (wirtschaftsjahrEnde : Nat)
  /-- Bücher nach dem UGB: das Jahr, für das die letzte Eintragung vorgenommen wurde. -/
  | ugbBuch (letzteEintragungFuerJahr : Nat)
  /-- Empfangene oder abgesendete Geschäftsbriefe nach dem UGB: das Jahr des Empfangs oder der Absendung. -/
  | ugbBrief (empfangOderVersandJahr : Nat)
  /-- Inventar, Eröffnungsbilanz, Jahres- und Konzernabschluss, Lagebericht und Buchungsbeleg. Bei ungeklärtem Bezugs- bzw. Feststellungsjahr none. -/
  | ugbSonstige (geklaertesBezugsjahr : Option Nat)
  /-- Unterlagen zu Grundstücken (§ 18 Abs 10 Satz 1 UStG): das vom Aufrufer gewählte Fristbeginnjahr (none: nicht gewählt). -/
  | grundstueck (fristbeginnJahr : Option Nat)
  /-- Ausschließlich Übertragung nach § 15c WGG, keine Geschäftsräume: das vom Aufrufer gewählte Fristbeginnjahr (none: nicht gewählt). -/
  | wggSonderfall (fristbeginnJahr : Option Nat)
  deriving DecidableEq, Repr

/-- Das Jahr, bis zu dessen Ende die Aufbewahrungsfrist läuft: sieben Jahre bei den Bezügen der BAO und des UGB, 22 bei Grundstücken und 12 bei
    WGG-Übertragungen; none, wenn das Bezugs- oder Fristbeginnjahr ungeklärt ist.
    @key 10003940/p132/abs1/satz1, 10003940/p132/abs1/satz2, 10003940/p132/abs1/satz3, 10001702/p212/abs1, 10001702/p212/abs2, 10004873/p18/abs10/satz1, 10004873/p18/abs10/satz2 -/
def fristjahr : Bezug → Option Nat
  | .baoBuch j | .baoBeleg j | .baoAbweichend j | .ugbBuch j
  | .ugbBrief j => some (j + 7)
  | .ugbSonstige j => j.map (· + 7)
  | .grundstueck j => j.map (· + 22)
  | .wggSonderfall j => j.map (· + 12)

/-- Ob ein Verfahren anhängig ist, für das die Unterlagen von Bedeutung sind; je Rechtsgrundlage eine Wertung: Die BAO verlangt ein Abgabenverfahren, in
    dem der zur Führung Verpflichtete Parteistellung hat; das UGB jedes gerichtliche oder behördliche Verfahren, in dem der Unternehmer Partei ist. -/
structure Verfahren where
  /-- Anhängiges Abgabenverfahren mit Parteistellung (§ 132 Abs 1 Satz 1 BAO). -/
  bao : Wertung
  /-- Anhängiges gerichtliches oder behördliches Verfahren mit Parteistellung des Unternehmers (§ 212 Abs 1 UGB). -/
  ugb : Wertung
  deriving DecidableEq, Repr

/-- Das Ergebnis der Aufbewahrungsprüfung. -/
inductive Status where
  | aufbewahren | offen | gepruefteFristenAbgelaufen
  deriving DecidableEq, Repr

/-- Aus einer Wertung ‚muss noch aufbewahrt werden‘ das Ergebnis. -/
def Status.ofWertung : Wertung → Status
  | .ja => .aufbewahren
  | .nein => .gepruefteFristenAbgelaufen
  | .offen => .offen

/-- Das Verfahren, das für den Bezug maßgeblich ist: das BAO-Verfahren für die Bezüge der BAO, Grundstücke und WGG, das UGB-Verfahren für die UGB-Bezüge. -/
def verfahrenFuer (v : Verfahren) : Bezug → Wertung
  | .baoBuch _ | .baoBeleg _ | .baoAbweichend _ | .grundstueck _ | .wggSonderfall _ => v.bao
  | .ugbBuch _ | .ugbBrief _ | .ugbSonstige _ => v.ugb

/-- Ob der Bezug im Jahr noch aufzubewahren ist: bis zum Fristende des Jahres oder solange das maßgebliche Verfahren anhängig ist; ein ungeklärtes
    Fristjahr oder ein offenes Verfahren lässt das Ergebnis offen, es sei denn, der andere Grund entscheidet. -/
def laeuft (jahr : Nat) (v : Verfahren) (b : Bezug) : Wertung :=
  Wertung.oder
    (match fristjahr b with
      | some f => Wertung.ofBool (decide (jahr ≤ f))
      | none => Wertung.offen)
    (verfahrenFuer v b)

/-- Ob mindestens eine der Pflichten noch läuft (Kleene-‚oder‘ über alle Bezüge; ohne Bezug nein). -/
def wertungAlle (jahr : Nat) (v : Verfahren) (bs : List Bezug) : Wertung :=
  bs.foldl (fun acc b => Wertung.oder acc (laeuft jahr v b)) Wertung.nein

/-- Der Status aller einschlägigen Pflichten im Jahr: aufzubewahren, offen oder alle Fristen abgelaufen. Ohne Bezug gibt es keine Aussage (offen). -/
def status (pflichten : List Bezug) (jahr : Nat) (v : Verfahren) : Status :=
  if pflichten.isEmpty then .offen else Status.ofWertung (wertungAlle jahr v pflichten)

private theorem foldl_ja (f : Bezug → Wertung) (bs : List Bezug) :
    bs.foldl (fun acc b => Wertung.oder acc (f b)) Wertung.ja = Wertung.ja := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simpa [List.foldl, Wertung.oder] using ih

/-- **Satz:** Ein anhängiges Abgabenverfahren mit Parteistellung hält jeden Bezug der BAO, auch wenn seine Frist abgelaufen ist, aufbewahrungspflichtig. -/
theorem verfahren_haelt_baoBezug (j jahr : Nat) (bs : List Bezug) (v : Verfahren) (h : v.bao = .ja) :
    status (.baoBeleg j :: bs) jahr v = .aufbewahren := by
  have hx : ∀ x, Wertung.oder x Wertung.ja = Wertung.ja := by
    intro x; cases x <;> rfl
  have hl : laeuft jahr v (.baoBeleg j) = Wertung.ja := by simp [laeuft, verfahrenFuer, h, hx]
  have h1 : Wertung.oder Wertung.nein Wertung.ja = Wertung.ja := rfl
  simp only [status, wertungAlle, List.foldl, hl, h1, List.isEmpty_cons]
  rw [foldl_ja]
  rfl

/-- **Satz (Grenzfall):** Ein anhängiges Verfahren nach dem UGB hält einen Bezug der BAO nicht: Ist kein Abgabenverfahren anhängig und die Frist von
    sieben Jahren abgelaufen, gilt die Frist als abgelaufen, was immer im UGB-Verfahren gilt. -/
theorem ugbVerfahren_haelt_keinenBaoBezug (j jahr : Nat) (v : Verfahren) (hv : v.bao = .nein) (hj : j + 7 < jahr) :
    status [.baoBuch j] jahr v = .gepruefteFristenAbgelaufen := by
  have h : ¬ jahr ≤ j + 7 := by omega
  simp [status, wertungAlle, laeuft, verfahrenFuer, fristjahr, hv, h, Wertung.oder, Wertung.ofBool, Status.ofWertung]

/-- **Satz:** Ist bei Grundstücksunterlagen kein Fristbeginn gewählt und kein Verfahren anhängig, bleibt das Ergebnis offen, in jedem Jahr. -/
theorem grundstueck_ohneFristbeginn_offen (jahr : Nat) :
    status [.grundstueck none] jahr ⟨.nein, .nein⟩ = .offen := by
  simp [status, wertungAlle, laeuft, verfahrenFuer, fristjahr, Wertung.oder, Status.ofWertung]

example : status [.baoBeleg 2026, .grundstueck (some 2026)] 2048 ⟨.nein, .nein⟩ = .aufbewahren ∧
    status [.baoBeleg 2026, .grundstueck (some 2026)] 2049 ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    status [.wggSonderfall (some 2026)] 2038 ⟨.nein, .nein⟩ = .aufbewahren ∧
    status [.wggSonderfall (some 2026)] 2039 ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    status [.ugbSonstige none] 2034 ⟨.nein, .nein⟩ = .offen ∧
    status [.ugbBuch 2020] 2028 ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    status [.ugbBuch 2020] 2027 ⟨.nein, .nein⟩ = .aufbewahren ∧
    status [.ugbBuch 2020] 2028 ⟨.nein, .ja⟩ = .aufbewahren ∧
    status [.ugbBuch 2020] 2028 ⟨.ja, .offen⟩ = .offen ∧
    status [.baoBuch 2020] 2028 ⟨.ja, .nein⟩ = .aufbewahren ∧
    status [] 2028 ⟨.nein, .nein⟩ = .offen := by decide

/-! ## Unveränderbarkeit von Eintragungen (§ 131 Abs 1 Z 6 BAO) -/

/-- Ob die Soll-Vorschriften über Veränderungen erfüllt sind: Eintragungen sollen nicht so verändert werden, dass der ursprüngliche Inhalt unleserlich wird oder
    der Zeitpunkt ungewiss bleibt (Z 6 lit a Satz 3 und 4); bei Datenträgern soll der ursprüngliche Inhalt ersichtlich bleiben und die vollständige, richtige
    und lückenlose Erfassung überprüfbar sein (lit b). false heißt nur ‚Soll nicht erfüllt‘: eine eigene Rechtsfolge folgt daraus nicht (Folgen für die
    Ordnungsmäßigkeit sind nicht modelliert).
    @key 10003940/p131/abs1/z6/lita/satz3, 10003940/p131/abs1/z6/lita/satz4, 10003940/p131/abs1/z6/litb/satz1, 10003940/p131/abs1/z6/litb/satz2, 10001702/p190/abs4/satz1, 10001702/p190/abs4/satz2 -/
def aenderungSollErfuellt (v : Veraenderung) (datentraeger ursprungGesichert erfassungPruefbar : Bool) : Bool :=
  !verstoesstGegenAbs4 v && (!datentraeger || (ursprungGesichert && erfassungPruefbar))

/-- **Satz:** Datenträger verschärfen das Soll: Ist es mit Datenträger erfüllt, ist es auch ohne ihn erfüllt, aber nicht umgekehrt. -/
theorem datentraeger_verschaerft (v : Veraenderung) (u e : Bool) :
    (aenderungSollErfuellt v true u e = true → aenderungSollErfuellt v false u e = true) ∧
    (∃ v' u' e', aenderungSollErfuellt v' false u' e' = true ∧ aenderungSollErfuellt v' true u' e' = false) := by
  refine ⟨?_, ⟨.keine, false, false, by decide⟩⟩
  cases v <;> cases u <;> cases e <;> simp [aenderungSollErfuellt, verstoesstGegenAbs4]

example : aenderungSollErfuellt .zeitpunktUngewiss false true true = false ∧
    aenderungSollErfuellt .keine true false true = false ∧
    aenderungSollErfuellt .keine true true false = false ∧
    aenderungSollErfuellt .keine true true true = true ∧
    aenderungSollErfuellt .ursprungUndZeitpunktErkennbar false false false = true := by decide

/-! ## Beginn der Registrierkassen- und Belegerteilungspflicht (§ 131b, § 132a BAO, BarUV) -/

/-- Wie die Pflichten zu den Umsätzen einzuordnen sind (vorab geprüft; die Voraussetzungen der Einordnung selbst sind nicht modelliert). -/
inductive Zugang where
  /-- Keine Erleichterung: die allgemeinen Regeln der §§ 131b und 132a BAO. -/
  | normal
  /-- Die vereinfachte Losungsermittlung nach §§ 2 bis 4 BarUV ist zulässig und die Umsatzgrenze von 45 000 Euro nicht überschritten: keine Kassen- und keine Belegpflicht
      (§ 1 Abs 4 BarUV). -/
  | erleichtert
  /-- Nur die Registrierkassenpflicht entfällt (§ 5 BarUV Fahrausweisautomaten, § 6 BarUV Online-Plattform); die Belegerteilung bleibt. -/
  | nurKasseBefreit
  /-- Vor dem 1. Jänner 2016 in Betrieb genommene Warenausgabe- und Dienstleistungsautomaten, die §§ 131b und 132a BAO nicht entsprechen: die Pflichten gelten frühestens ab
      1. Jänner 2027 (§ 323 Abs 45 Satz 3 BAO). -/
  | altautomatVor2016
  /-- Umsätze nach § 2 BarUV: Die Pflichten beginnen erst, wenn die Jahresumsatzgrenze von 45 000 Euro überschritten ist (§ 2 Abs 2 BarUV). -/
  | aufschub
  /-- Teilbefreiung einzelner Umsatzteile (§ 131 Abs 4 Z 1 Schlussteil BAO): nicht modelliert. -/
  | teilbefreiung
  deriving DecidableEq, Repr

/-- Der Beginn einer Pflicht. -/
inductive Start where
  /-- Die Pflicht entsteht nicht. -/
  | keine
  /-- Die Pflicht besteht schon (gilt ohne Aufschub). -/
  | unmittelbar
  /-- Die Pflicht besteht ab dem Ersten des Monats (Jahr und Monat). -/
  | abMonat (jahr monat : Nat)
  deriving DecidableEq, Repr

/-- Der Beginn der Registrierkassenpflicht und der Belegerteilungspflicht. -/
structure Pflichten where
  kasse : Start
  belegBeiBarzahlung : Start
  deriving DecidableEq, Repr

/-- Der Voranmeldungszeitraum, in dem die Grenze erstmals überschritten wurde: ein Kalendermonat (1 bis 12) oder ein Kalendervierteljahr (1 bis 4). -/
inductive Zeitraum where
  | monat (m : Nat)
  | quartal (q : Nat)
  deriving DecidableEq, Repr

/-- Der letzte Monat des Zeitraums; none bei einer Zahl außerhalb des Kalenders. -/
def Zeitraum.endeMonat : Zeitraum → Option Nat
  | .monat m => if 1 ≤ m ∧ m ≤ 12 then some m else none
  | .quartal q => if 1 ≤ q ∧ q ≤ 4 then some (3 * q) else none

/-- Das Ergebnis von erstmalig: die Pflichten, oder warum es keine Antwort gibt. -/
inductive Ausgang where
  /-- Die Pflichten und ihr Beginn. -/
  | pflichten (p : Pflichten)
  /-- Unmögliche Eingabe: Zeitraum außerhalb des Kalenders oder Barumsatz größer als der Umsatz. -/
  | eingabeUnmoeglich
  /-- Die Regeln gelten erst ab dem Jahr 2016 (§ 323 Abs 45 BAO); davor wird nichts gerechnet. -/
  | vorInkrafttreten
  /-- Der Zugang (Teilbefreiung) ist nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Der Beginn der Pflicht, aber nicht vor dem 1. Jänner 2027 (Altautomaten, § 323 Abs 45 Satz 3 BAO). -/
def Start.fruehestens2027 : Start → Start
  | .keine => .keine
  | .unmittelbar => .abMonat 2027 1
  | .abMonat j m => if j * 12 + m < 2027 * 12 + 1 then .abMonat 2027 1 else .abMonat j m

/-- Beginn der Pflichten, wenn die Grenzen im Voranmeldungszeitraum des Jahres erstmals überschritten wurden (Eingaben: Jahresumsatz und Barumsatz in Cent
    bis zum Ablauf dieses Zeitraums). Die Kassenpflicht besteht ab einem Jahresumsatz von 15 000 Euro, sofern die Barumsätze 7 500 Euro überschreiten (§ 131b Abs 1 Z 2),
    und beginnt mit dem viertfolgenden Monat nach dem Zeitraum (Abs 3 Satz 1); die Belegpflicht (§ 132a Abs 1) hat keine Schwelle. Bei § 2 BarUV beginnen beide Pflichten erst,
    wenn der Jahresumsatz 45 000 Euro überschreitet (§ 131 Abs 4 Z 1 BAO), ebenfalls am Beginn des viertfolgenden Monats. Bei § 5 und § 6 BarUV entfällt nur die Kassenpflicht.
    @key 10003940/p131b/abs1/z1, 10003940/p131b/abs1/z2, 10003940/p131b/abs1/z3/satz1, 10003940/p131b/abs1/z3/satz2, 10003940/p131b/abs3/satz1, 10003940/p132a/abs1/satz1, 10003940/p131/abs4/z1/satz1, 20009267/p1/abs4, 20009267/p2/abs2, 20009267/p5/t1, 20009267/p6/t1, 20009267/p9/abs2 -/
def erstmalig (jahr : Nat) (z : Zeitraum) (umsatz bar : Nat) (art : Zugang) : Ausgang :=
  match z.endeMonat with
  | none => .eingabeUnmoeglich
  | some e =>
    if bar > umsatz then .eingabeUnmoeglich
    else if jahr < 2016 then .vorInkrafttreten
    else
      let ab := Start.abMonat (jahr + (e + 3) / 12) ((e + 3) % 12 + 1)
      let kasseErreicht := 1500000 ≤ umsatz && 750000 < bar
      match art with
      | .teilbefreiung => .nichtModelliert
      | .erleichtert => .pflichten ⟨.keine, .keine⟩
      | .nurKasseBefreit => .pflichten ⟨.keine, .unmittelbar⟩
      | .altautomatVor2016 =>
        .pflichten ⟨(if kasseErreicht then ab else Start.keine).fruehestens2027, Start.unmittelbar.fruehestens2027⟩
      | .aufschub =>
        if 4500000 < umsatz then .pflichten ⟨(if 750000 < bar then ab else Start.keine), ab⟩
        else .pflichten ⟨.keine, .keine⟩
      | .normal => .pflichten ⟨if kasseErreicht then ab else Start.keine, .unmittelbar⟩

private theorem fruehestens2027_spaet (s : Start) :
    s.fruehestens2027 = .keine ∨ ∃ j m, s.fruehestens2027 = .abMonat j m ∧ 2027 * 12 + 1 ≤ j * 12 + m := by
  cases s with
  | keine => exact Or.inl rfl
  | unmittelbar => exact Or.inr ⟨2027, 1, rfl, by omega⟩
  | abMonat j m =>
    right
    unfold Start.fruehestens2027
    by_cases hc : j * 12 + m < 2027 * 12 + 1
    · exact ⟨2027, 1, by simp [hc], by omega⟩
    · exact ⟨j, m, by simp [hc], by omega⟩

/-- **Satz (Grenzfall):** Altautomaten haben nie vor dem 1. Jänner 2027 eine Pflicht: Die Belegpflicht beginnt am 1. Jänner 2027, die Kassenpflicht entfällt oder beginnt am 1. Jänner 2027 oder später. -/
theorem altautomat_nicht_vor_2027 (jahr : Nat) (z : Zeitraum) (umsatz bar : Nat) (p : Pflichten)
    (h : erstmalig jahr z umsatz bar .altautomatVor2016 = .pflichten p) :
    p.belegBeiBarzahlung = .abMonat 2027 1 ∧
    (p.kasse = .keine ∨ ∃ j m, p.kasse = .abMonat j m ∧ 2027 * 12 + 1 ≤ j * 12 + m) := by
  unfold erstmalig at h
  cases hz : z.endeMonat with
  | none => simp [hz] at h
  | some e =>
    simp only [hz] at h
    by_cases h1 : bar > umsatz
    · simp [h1] at h
    · by_cases h2 : jahr < 2016
      · simp [h1, h2] at h
      · simp only [h1, h2, ite_false] at h
        simp only [Ausgang.pflichten.injEq] at h
        subst h
        exact ⟨rfl, fruehestens2027_spaet _⟩

example : erstmalig 2026 (.quartal 3) 1500000 750000 .normal = .pflichten ⟨.keine, .unmittelbar⟩ ∧
    erstmalig 2026 (.quartal 3) 1500000 750001 .normal = .pflichten ⟨.abMonat 2027 1, .unmittelbar⟩ ∧
    erstmalig 2026 (.quartal 3) 1499999 750001 .normal = .pflichten ⟨.keine, .unmittelbar⟩ ∧
    erstmalig 2026 (.quartal 1) 1500000 750001 .normal = .pflichten ⟨.abMonat 2026 7, .unmittelbar⟩ ∧
    erstmalig 2026 (.monat 6) 1500000 750001 .normal = .pflichten ⟨.abMonat 2026 10, .unmittelbar⟩ ∧
    erstmalig 2026 (.monat 12) 1500000 750001 .normal = .pflichten ⟨.abMonat 2027 4, .unmittelbar⟩ ∧
    erstmalig 2027 (.quartal 4) 4500001 750001 .aufschub = .pflichten ⟨.abMonat 2028 4, .abMonat 2028 4⟩ ∧
    erstmalig 2026 (.quartal 4) 4500001 750001 .aufschub = .pflichten ⟨.abMonat 2027 4, .abMonat 2027 4⟩ ∧
    erstmalig 2026 (.quartal 4) 4500001 750000 .aufschub = .pflichten ⟨.keine, .abMonat 2027 4⟩ ∧
    erstmalig 2026 (.quartal 4) 4500000 750001 .aufschub = .pflichten ⟨.keine, .keine⟩ ∧
    erstmalig 2026 (.quartal 3) 1500000 750001 .nurKasseBefreit = .pflichten ⟨.keine, .unmittelbar⟩ ∧
    erstmalig 2026 (.quartal 3) 1500000 750001 .erleichtert = .pflichten ⟨.keine, .keine⟩ ∧
    erstmalig 2026 (.quartal 3) 1500000 750001 .teilbefreiung = .nichtModelliert ∧
    erstmalig 2026 (.quartal 5) 1500000 750001 .normal = .eingabeUnmoeglich ∧
    erstmalig 2026 (.monat 0) 1500000 750001 .normal = .eingabeUnmoeglich ∧
    erstmalig 2026 (.monat 3) 100 101 .normal = .eingabeUnmoeglich ∧
    erstmalig 2015 (.monat 3) 1500000 750001 .normal = .vorInkrafttreten ∧
    erstmalig 2016 (.monat 3) 1500000 750001 .normal = .pflichten ⟨.abMonat 2016 7, .unmittelbar⟩ := by decide

/-- Altautomaten: Die allgemeine Rechnung gäbe für das zweite Quartal 2026 den 1. Oktober 2026, die Übergangsfrist schiebt auf den 1. Jänner 2027; ab 2027 gilt die
    allgemeine Rechnung. Die Belegpflicht beginnt am 1. Jänner 2027. -/
example : erstmalig 2026 (.quartal 2) 1500000 750001 .altautomatVor2016 = .pflichten ⟨.abMonat 2027 1, .abMonat 2027 1⟩ ∧
    erstmalig 2026 (.quartal 4) 1500000 750001 .altautomatVor2016 = .pflichten ⟨.abMonat 2027 4, .abMonat 2027 1⟩ ∧
    erstmalig 2026 (.quartal 2) 1500000 750000 .altautomatVor2016 = .pflichten ⟨.keine, .abMonat 2027 1⟩ ∧
    erstmalig 2027 (.quartal 2) 1500000 750001 .altautomatVor2016 = .pflichten ⟨.abMonat 2027 10, .abMonat 2027 1⟩ := by decide

/-! ## Erleichterungen und Ausnahmen (§ 131 Abs 4 BAO, BarUV) -/

/-- Das Ergebnis einer Vorschrift, die nur eine hinreichende Voraussetzung nennt. -/
inductive Hinreichend where
  /-- Die Voraussetzungen der Vorschrift liegen vor: die Rechtsfolge tritt ein bzw. darf in Anspruch genommen werden. -/
  | erfuellt
  /-- Die Voraussetzungen liegen nicht vor: diese Vorschrift sagt nichts; die Rechtsfolge kann sich aus einer anderen Vorschrift ergeben. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Umsatzbereiche des § 131 Abs 4 Z 1 BAO. -/
inductive Bereich where
  /-- Lit a: Umsätze von Haus zu Haus oder an öffentlichen Orten ohne fest umschlossene Räume. -/
  | imFreienOhneRaumbezug
  /-- Lit b: Umsätze in unmittelbarem Zusammenhang mit Hütten. -/
  | huette
  /-- Lit c: Buschenschank, geöffnet an den angegebenen Tagen im Kalenderjahr. -/
  | buschenschank (tage : Nat)
  /-- Lit d: kleine Kantine eines gemeinnützigen Vereins, betrieben an den angegebenen Tagen im Kalenderjahr. -/
  | vereinskantine (tage : Nat)
  deriving DecidableEq, Repr

/-- Die vereinfachte Losungsermittlung (Erleichterung) für Umsätze nach § 131 Abs 4 Z 1 BAO: Die Verordnung nennt sie als Möglichkeit (§ 2 Abs 1 Satz 1 BarUV: „kann … in Anspruch
    genommen werden“); die Grenze von 45 000 Euro je Kalenderjahr und Abgabepflichtigem ist die Obergrenze der Ermächtigung („nur zulässig“). Sie gilt nur, soweit über die Bareingänge
    keine Einzelaufzeichnungen geführt werden, die eine Losungsermittlung ermöglichen (§ 1 Abs 1 BarUV). Teilumsätze sind nur bei lit a und b begünstigt (Schlussteil). Das Ergebnis
    nichtGeregelt heißt nicht ‚keine Erleichterung‘: §§ 3 und 4 BarUV sind nicht geprüft.
    @key 10003940/p131/abs4/satz1, 10003940/p131/abs4/satz3, 10003940/p131/abs4/z1/satz1, 10003940/p131/abs4/z1/lita, 10003940/p131/abs4/z1/litb, 10003940/p131/abs4/z1/litc, 10003940/p131/abs4/z1/litd, 10003940/p131/abs4/z1/s1, 20009267/p1/abs1, 20009267/p2/abs1/satz1 -/
def erleichterung (b : Bereich) (jahresCent : Nat) (einzelaufzeichnungenVorhanden : Bool) (teilumsatz : Bool) : Hinreichend :=
  let teilZulaessig := match b with
    | .imFreienOhneRaumbezug | .huette => true
    | _ => false
  if (!teilumsatz || teilZulaessig) && !einzelaufzeichnungenVorhanden && jahresCent ≤ 4500000 &&
    (match b with
      | .imFreienOhneRaumbezug | .huette => true
      | .buschenschank tage => decide (tage ≤ 14)
      | .vereinskantine tage => decide (tage ≤ 52))
  then .erfuellt else .nichtGeregelt

/-- **Satz (Grenze):** Die Erleichterung gibt es nur bis 45 000 Euro (4 500 000 Cent) im Kalenderjahr: Genau 45 000 Euro sind begünstigt, ein Cent mehr nicht. -/
theorem erleichterung_nur_bis_45000 (b : Bereich) (c : Nat) (e t : Bool) (h : erleichterung b c e t = .erfuellt) :
    c ≤ 4500000 := by
  unfold erleichterung at h
  cases b <;> cases t <;> cases e <;> simp at h <;> omega

/-- Die Online-Ausnahme: Umsätze, bei denen keine Gegenleistung durch Bargeld unmittelbar an den Leistungserbringer erfolgt und denen im Wege einer Online-Plattform abgeschlossene
    Vereinbarungen zugrunde liegen, sind von der Registrierkassenpflicht ausgenommen (§ 6 BarUV); die Belegerteilung bleibt. Fehlt eine Voraussetzung, sagt § 6 nichts
    (nichtGeregelt), nicht ‚nicht ausgenommen‘.
    @key 20009267/p6/t1 -/
def onlineKassenausnahme (plattformvertrag direktBargeld : Bool) : Hinreichend :=
  if plattformvertrag && !direktBargeld then .erfuellt else .nichtGeregelt

/-- **Satz (Grenzfall):** Die Ausnahme gibt es nur ohne unmittelbare Barzahlung an den Leistungserbringer und nur bei einem Plattformvertrag. -/
theorem onlineAusnahme_nur_ohne_direktbargeld (p d : Bool) (h : onlineKassenausnahme p d = .erfuellt) :
    p = true ∧ d = false := by
  cases p <;> cases d <;> simp_all [onlineKassenausnahme]

example : erleichterung (.buschenschank 14) 4500000 false false = .erfuellt ∧
    erleichterung (.buschenschank 15) 4500000 false false = .nichtGeregelt ∧
    erleichterung (.buschenschank 14) 4500001 false false = .nichtGeregelt ∧
    erleichterung (.vereinskantine 52) 4500000 false false = .erfuellt ∧
    erleichterung (.vereinskantine 53) 4500000 false false = .nichtGeregelt ∧
    erleichterung (.vereinskantine 52) 4500001 false false = .nichtGeregelt ∧
    erleichterung (.buschenschank 14) 100 false true = .nichtGeregelt ∧
    erleichterung (.vereinskantine 52) 100 false true = .nichtGeregelt ∧
    erleichterung .huette 100 false true = .erfuellt ∧
    erleichterung .imFreienOhneRaumbezug 4500000 false true = .erfuellt ∧
    erleichterung .imFreienOhneRaumbezug 100 true false = .nichtGeregelt ∧
    onlineKassenausnahme true true = .nichtGeregelt ∧
    onlineKassenausnahme true false = .erfuellt ∧
    onlineKassenausnahme false false = .nichtGeregelt ∧
    onlineKassenausnahme false true = .nichtGeregelt := by decide

/-! ## Registrierkasse: Datenerfassungsprotokoll (§ 7 RKSV) -/

/-- Die Merkmale des Datenerfassungsprotokolls einer Registrierkasse in einem Quartal (Prüfliste nach § 7 RKSV). -/
structure Protokoll where
  /-- Jeder Barumsatz samt Belegdaten (§ 132a Abs 3 BAO) und den Inhalten des maschinenlesbaren Codes im Protokoll erfasst (Abs 1, Abs 4). -/
  barMitDatenUndCode : Bool
  /-- Trainingsbuchungen wie Barumsätze erfasst (Abs 2). -/
  training : Bool
  /-- Stornobuchungen wie Barumsätze erfasst (Abs 2). -/
  storno : Bool
  /-- Die Sicherung erfolgt auf einem elektronischen externen Medium (Abs 3 Satz 1). -/
  elektronischExtern : Bool
  /-- Die Sicherung ist unveränderbar (Abs 3 Satz 1). -/
  unveraenderbar : Bool
  /-- Das Protokoll kann jederzeit im Exportformat laut Z 3 der Anlage auf einen externen Datenträger exportiert werden (Abs 5). -/
  exportJederzeitExternAnlageZ3 : Bool
  /-- Anzahl der Sicherungen im Quartal (Abs 3 Satz 1 verlangt zumindest eine je Quartal). -/
  sicherungen : Nat

/-- Ob alle Anforderungen des § 7 RKSV für das Quartal erfüllt sind; den Export verlangt Abs 5 erst ab dem 1. April 2017.
    @key 20009390/p7/abs1/satz1, 20009390/p7/abs1/satz2, 20009390/p7/abs2, 20009390/p7/abs3/satz1, 20009390/p7/abs4, 20009390/p7/abs5 -/
def protokoll (p : Protokoll) (stichtag : Datum) : Bool :=
  p.barMitDatenUndCode && p.training && p.storno && p.elektronischExtern && p.unveraenderbar &&
  (decide (stichtag.schluessel < (Datum.mk 2017 4 1).schluessel) || p.exportJederzeitExternAnlageZ3) && 0 < p.sicherungen

/-- **Satz (Grenzfall):** Ab dem 1. April 2017 ist ohne Exportmöglichkeit nichts erfüllt, am 31. März 2017 noch nicht erforderlich. -/
theorem protokoll_braucht_export_ab_2017 (p : Protokoll) (h : p.exportJederzeitExternAnlageZ3 = false) :
    protokoll p ⟨2017, 4, 1⟩ = false ∧
    (protokoll p ⟨2017, 3, 31⟩ = true → protokoll p ⟨2017, 4, 1⟩ = false) := by
  refine ⟨?_, fun _ => ?_⟩ <;> simp [protokoll, h, Datum.schluessel]

example : protokoll ⟨true, true, true, true, true, false, 1⟩ ⟨2017, 3, 31⟩ = true ∧
    protokoll ⟨true, true, true, true, true, false, 1⟩ ⟨2017, 4, 1⟩ = false ∧
    protokoll ⟨true, true, true, true, true, true, 1⟩ ⟨2017, 4, 1⟩ = true ∧
    protokoll ⟨true, true, true, true, true, true, 0⟩ ⟨2026, 1, 1⟩ = false ∧
    protokoll ⟨true, false, true, true, true, true, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    protokoll ⟨true, true, false, true, true, true, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    protokoll ⟨false, true, true, true, true, true, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    protokoll ⟨true, true, true, false, true, true, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    protokoll ⟨true, true, true, true, false, true, 1⟩ ⟨2026, 1, 1⟩ = false := by decide

/-! ## Belege und ihre Aufbewahrung (§ 132a BAO) -/

/-- Ob der Beleg die Mindestangaben des § 132a Abs 3 BAO hat: Unternehmer, fortlaufende eindeutige Nummer, Tag, Leistung und Betrag. Bei Berechtigungsausweisen mit vollständiger Erfassung
    „können“ Nummer und Tag unterbleiben (Abs 7); das Merkmal ist eine ausdrückliche Eingabe, ohne sie gilt Abs 3.
    @key 10003940/p132a/abs3/satz1, 10003940/p132a/abs3/z1, 10003940/p132a/abs3/z2, 10003940/p132a/abs3/z3, 10003940/p132a/abs3/z4, 10003940/p132a/abs3/z5, 10003940/p132a/abs7 -/
def barbeleg (unternehmen laufendeEindeutigeNummer datum leistung betragErmittelbar : Bool)
    (vollstaendigErfassterBerechtigungsausweis : Bool) : Bool :=
  unternehmen && (vollstaendigErfassterBerechtigungsausweis || (laufendeEindeutigeNummer && datum)) && leistung && betragErmittelbar

/-- Der Status der Zweitschrift eines Belegs: sieben Jahre ab Schluss des Kalenderjahres der Ausstellung (§ 132a Abs 6 Z 1 Satz 3, Z 2), neben der Sicherung nach § 132 BAO (deren Bezug die
    Eingabe ist). Bei vollständig erfasstem Berechtigungsausweis „kann“ die Durchschrift unterbleiben (Abs 7): Dann ist nur die Sicherung zu prüfen. Vor der Ausstellung gibt es keine Aussage.
    @key 10003940/p132a/abs6/z1/satz1, 10003940/p132a/abs6/z1/satz3, 10003940/p132a/abs6/z2, 10003940/p132a/abs7, 20009390/p7/abs3/satz2 -/
def aufbewahrung (vollstaendigErfassterBerechtigungsausweis : Bool) (ausstellung jahr : Nat) (sicherung : Bezug) (v : Verfahren) : Status :=
  if jahr < ausstellung then .offen
  else if vollstaendigErfassterBerechtigungsausweis then status [sicherung] jahr v
  else status [.baoBeleg ausstellung, sicherung] jahr v

example : barbeleg true false false true true true = true ∧
    barbeleg true false false true true false = false ∧
    barbeleg true false true true true false = false ∧
    barbeleg true true true true true false = true ∧
    barbeleg false true true true true false = false ∧
    barbeleg true true true false true false = false ∧
    barbeleg true true true true false false = false := by decide

example : aufbewahrung true 2026 2025 (.baoBeleg 2017) ⟨.nein, .nein⟩ = .offen ∧
    aufbewahrung true 2026 2030 (.baoBeleg 2020) ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    aufbewahrung false 2026 2030 (.baoBeleg 2020) ⟨.nein, .nein⟩ = .aufbewahren ∧
    aufbewahrung false 2026 2033 (.baoBuch 2025) ⟨.nein, .nein⟩ = .aufbewahren ∧
    aufbewahrung false 2026 2034 (.baoBuch 2025) ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen := by decide

/-! ## Aufzeichnungen der Plattformen (§ 18 Abs 11 und 12 UStG) -/

/-- Die Fristen für die Aufzeichnungen einer Plattform. -/
structure PlattformFristen where
  /-- Bis zum Ende dieses Tages sind die Aufzeichnungen aufzubewahren. -/
  aufbewahrungBis : Datum
  /-- Übermittlung ohne Aufforderung bis zu diesem Tag, wenn die Wertgrenze überschritten ist. -/
  uebermittlungBis : Option Datum
  deriving DecidableEq, Repr

/-- Das Ergebnis von plattformFristen. -/
inductive PlattformAusgang where
  | fristen (f : PlattformFristen)
  /-- Für Umsätze vor 2020 gilt § 18 Abs 11 und 12 UStG in dieser Fassung nicht (§ 28 Abs 47 Z 1). -/
  | vorInkrafttreten
  deriving DecidableEq, Repr

/-- Fristen der Plattformaufzeichnungen für Umsätze eines Jahres: zehn Jahre Aufbewahrung, Übermittlung ohne Aufforderung bis 31. Jänner des Folgejahres bei mehr als 1 000 000 Euro. Die Berechnung
    liefert `UStG.Aufzeichnung`.
    @key 10004873/p18/abs11/satz1, 10004873/p18/abs12/satz1, 10004873/p18/abs12/satz2, 10004873/p18/abs12/satz3 -/
def plattformFristen (jahr umsatzCent : Nat) : PlattformAusgang :=
  if jahr < 2020 then .vorInkrafttreten
  else .fristen ⟨UStG.Aufzeichnung.aufbewahrungBisPlattform jahr,
    if UStG.Aufzeichnung.vorlageOhneAufforderung umsatzCent then some (UStG.Aufzeichnung.uebermittlungBis jahr) else none⟩

/-- Ob die Plattformaufzeichnungen eines Umsatzjahres im Prüfjahr noch aufzubewahren sind: nur ab 2020 (offen davor), nicht vor dem Umsatzjahr, bis zum Ende des Fristjahres oder solange
    ein Abgabenverfahren anhängig ist (Annahme: BAO-Verfahren). -/
def plattformLaeuft (jahr ursprung : Nat) (v : Verfahren) : Wertung :=
  Wertung.oder
    (if ursprung < 2020 ∨ jahr < ursprung then Wertung.offen
     else Wertung.ofBool (decide (jahr ≤ (UStG.Aufzeichnung.aufbewahrungBisPlattform ursprung).jahr)))
    v.bao

/-- Der Status aller Pflichten für Unterlagen, die auch Plattformaufzeichnungen sind. Die Modellabweichung zu `UStG.Aufzeichnung`: Für Umsätze vor 2020 ist die Plattformfrist offen,
    auch wenn die Bestandsfunktion dort ein Fristjahr berechnet; andere laufende Pflichten haben Vorrang. -/
def mitPlattform (jahr ursprung : Nat) (weitere : List Bezug) (v : Verfahren) : Status :=
  Status.ofWertung (Wertung.oder (plattformLaeuft jahr ursprung v) (wertungAlle jahr v weitere))

/-- **Satz:** Ein anhängiges Abgabenverfahren hält auch Plattformaufzeichnungen aufbewahrungspflichtig, in jedem Jahr. -/
theorem verfahren_haelt_plattform (j u : Nat) (bs : List Bezug) (v : Verfahren) (h : v.bao = .ja) :
    mitPlattform j u bs v = .aufbewahren := by
  have hx : ∀ x, Wertung.oder x Wertung.ja = Wertung.ja := by
    intro x; cases x <;> rfl
  have h1 : plattformLaeuft j u v = Wertung.ja := by
    simp only [plattformLaeuft, h]
    exact hx _
  simp only [mitPlattform, h1]
  rfl

example : plattformFristen 2019 100000001 = .vorInkrafttreten ∧
    plattformFristen 2020 100000000 = .fristen ⟨⟨2030, 12, 31⟩, none⟩ ∧
    plattformFristen 2026 100000001 = .fristen ⟨⟨2036, 12, 31⟩, some ⟨2027, 1, 31⟩⟩ ∧
    mitPlattform 2037 2026 [] ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    mitPlattform 2036 2026 [] ⟨.nein, .nein⟩ = .aufbewahren ∧
    mitPlattform 2037 2026 [] ⟨.offen, .offen⟩ = .offen ∧
    mitPlattform 2025 2026 [.baoBeleg 2024] ⟨.ja, .ja⟩ = .aufbewahren ∧
    mitPlattform 2025 2026 [.baoBeleg 2024] ⟨.nein, .nein⟩ = .aufbewahren ∧
    mitPlattform 2036 2026 [.baoBeleg 2026] ⟨.nein, .nein⟩ = .aufbewahren ∧
    mitPlattform 2037 2026 [.grundstueck (some 2026)] ⟨.nein, .nein⟩ = .aufbewahren ∧
    mitPlattform 2030 2019 [] ⟨.nein, .nein⟩ = .offen := by decide

/-! ## Strafrahmen (§§ 49d und 51a FinStrG) -/

/-- Die Schuldform. -/
inductive Schuld where | vorsatz | grob | sonst | offen deriving DecidableEq, Repr

/-- Die Prüfung eines Tatbestands. -/
inductive Pruefung where
  | andererTatbestandVorrangig | nichtErfuellt | offen | obergrenzeCent (betrag : Nat)
  deriving DecidableEq, Repr

/-- Die Obergrenze der Geldstrafe bei Verletzung der Aufzeichnungspflichten einer Plattform: 50 000 Euro bei Vorsatz (§ 49d Abs 1), 25 000 Euro bei grober Fahrlässigkeit (Abs 2); sonst ist der
    Tatbestand nicht erfüllt. Ob die Pflicht verletzt wurde und welche Schuld vorliegt, sind Tatsachen- und Wertungsfragen des Aufrufers; die Strafbemessung ist nicht modelliert.
    @key 10003898/p49d/abs1/satz1, 10003898/p49d/abs1/satz2, 10003898/p49d/abs2 -/
def strafrahmenPlattform (pflichtverletzungUStG18Abs11Oder12 : Bool) (schuld : Schuld) : Pruefung :=
  if !pflichtverletzungUStG18Abs11Oder12 then .nichtErfuellt else
    match schuld with
    | .vorsatz => .obergrenzeCent 5000000
    | .grob => .obergrenzeCent 2500000
    | .sonst => .nichtErfuellt
    | .offen => .offen

/-- **Satz:** Eine Obergrenze gibt es nur bei Vorsatz (50 000 Euro) oder grober Fahrlässigkeit (25 000 Euro). -/
theorem plattformStrafe_nur_bei_vorsatz_oder_grobFahrl (p : Bool) (s : Schuld) (n : Nat)
    (h : strafrahmenPlattform p s = .obergrenzeCent n) :
    (s = .vorsatz ∧ n = 5000000) ∨ (s = .grob ∧ n = 2500000) := by
  cases p <;> cases s <;> simp_all [strafrahmenPlattform]

/-- Die Prüfung der Verfälschung elektronischer Bücher, Aufzeichnungen oder Systeme (§ 51a FinStrG): abgaben- oder monopolrechtlich zu führende, automatisationsunterstützt geführte Bücher, Aufzeichnungen
    oder Systeme einschließlich Registrierkassen; Verfälschung durch Gestaltung oder Einsatz eines geeigneten Programms; nur vorsätzlich, nachrangig gegenüber anderen Finanzvergehen außer § 51.
    @key 10003898/p51a/abs1, 10003898/p51a/abs2 -/
def verfaelschung (pflichtSystem durchProgrammVerfaelscht anderesDeliktAusser51 : Bool) (schuld : Schuld) : Pruefung :=
  if anderesDeliktAusser51 then .andererTatbestandVorrangig
  else if !pflichtSystem || !durchProgrammVerfaelscht then .nichtErfuellt
  else match schuld with
    | .offen => .offen
    | .vorsatz => .obergrenzeCent 2500000
    | _ => .nichtErfuellt

/-- **Satz:** Eine Obergrenze (25 000 Euro) gibt es nur bei Vorsatz; grobe Fahrlässigkeit genügt nicht. -/
theorem verfaelschung_nur_bei_vorsatz (a b c : Bool) (s : Schuld) (n : Nat)
    (h : verfaelschung a b c s = .obergrenzeCent n) : s = .vorsatz ∧ n = 2500000 := by
  cases a <;> cases b <;> cases c <;> cases s <;> simp_all [verfaelschung]

example : strafrahmenPlattform true .offen = .offen ∧ strafrahmenPlattform true .grob = .obergrenzeCent 2500000 ∧
    strafrahmenPlattform true .vorsatz = .obergrenzeCent 5000000 ∧ strafrahmenPlattform true .sonst = .nichtErfuellt ∧
    strafrahmenPlattform false .vorsatz = .nichtErfuellt ∧
    verfaelschung true true false .grob = .nichtErfuellt ∧
    verfaelschung true true false .vorsatz = .obergrenzeCent 2500000 ∧
    verfaelschung true true false .offen = .offen ∧
    verfaelschung true true true .vorsatz = .andererTatbestandVorrangig ∧
    verfaelschung false true false .vorsatz = .nichtErfuellt ∧
    verfaelschung true false false .vorsatz = .nichtErfuellt := by decide

/-! ## Eintragungsfrist (§ 131 Abs 1 Z 2 lit a BAO) -/

/-- Das Ende der Eintragungsfrist, oder warum es keine Antwort gibt. -/
inductive Eintragungsende where
  | ende (d : Datum)
  /-- Der Monat liegt nicht zwischen 1 und 12. -/
  | monatUngueltig
  /-- Fassungen vor 2012 sind nicht geprüft (der Wortlaut ist für 2012 und 2016 geprüft). -/
  | fassungNichtGeprueft
  deriving DecidableEq, Repr

/-- Der Monat, nach dessen Ablauf die Frist läuft: der Monat selbst oder, wenn das Kalendervierteljahr der Voranmeldungszeitraum ist, das Quartalsende. -/
def letzterMonat (monat : Nat) (quartal : Bool) : Nat := if quartal then (monat + 2) / 3 * 3 else monat

/-- Der letzte Tag des Kalendermonats. -/
def monatsletzter (jahr monat : Nat) : Datum := ⟨jahr, monat, Datum.tageImMonat jahr monat⟩

/-- Das rechnerische Ende der Frist, binnen der Eintragungen für den Kalendermonat in die Bücher und Aufzeichnungen für Umsatz, Einkommen und Ertrag (ohne Abzugssteuern) zeitgerecht sind:
    „einen Monat und 15 Tage nach Ablauf des Kalendermonats“, wenn das Kalendervierteljahr Voranmeldungszeitraum ist, des Quartals. Gerechnet wird der letzte Tag des Zeitraums plus ein Monat
    (Klemmregel) plus 15 Tage; eine Verschiebung bei freien Tagen enthält eintragungsendeEffektiv.
    @key 10003940/p131/abs1/z2/lita/satz2, 10003940/p131/abs1/z2/lita/satz3 -/
def eintragungsende (jahr monat : Nat) (quartal : Bool) : Eintragungsende :=
  if monat = 0 ∨ 12 < monat then .monatUngueltig
  else if jahr < 2012 then .fassungNichtGeprueft
  else .ende (Datum.plusTage (Datum.plusMonate (monatsletzter jahr (letzterMonat monat quartal)) 1) 15)

/-- Wie eintragungsende, aber mit der Verschiebung des Fristendes auf den nächsten Werktag nach § 108 Abs 3 BAO (Annahme, siehe Kopf). -/
def eintragungsendeEffektiv (k : Kalender) (jahr monat : Nat) (quartal : Bool) : Eintragungsende :=
  if monat = 0 ∨ 12 < monat then .monatUngueltig
  else if jahr < 2012 then .fassungNichtGeprueft
  else .ende (Datum.ofTag (BAO.Fristen.fristEnde k (.tage 15)
    (Datum.plusMonate (monatsletzter jahr (letzterMonat monat quartal)) 1)))

/-- **Satz (Grenzfälle):** Die Frist endet nicht am 15. des übernächsten Monats: für April am 14. Juni (30. April plus ein Monat ist der 30. Mai), für Februar 2026 am 12. April, für Februar 2028
    (Schaltjahr) am 13. April, für das erste Quartal am 15. Mai, für Oktober am 15. Dezember (der 31. Oktober plus ein Monat ist der 30. November), für das vierte Quartal am 15. Februar des Folgejahres. -/
theorem eintragungsende_grenzfaelle :
    eintragungsende 2026 4 false = .ende ⟨2026, 6, 14⟩ ∧
    eintragungsende 2026 2 false = .ende ⟨2026, 4, 12⟩ ∧
    eintragungsende 2028 2 false = .ende ⟨2028, 4, 13⟩ ∧
    eintragungsende 2026 1 true = .ende ⟨2026, 5, 15⟩ ∧
    eintragungsende 2026 2 true = .ende ⟨2026, 5, 15⟩ ∧
    eintragungsende 2026 3 true = .ende ⟨2026, 5, 15⟩ ∧
    eintragungsende 2026 4 true = .ende ⟨2026, 8, 14⟩ ∧
    eintragungsende 2026 10 false = .ende ⟨2026, 12, 15⟩ ∧
    eintragungsende 2026 10 true = .ende ⟨2027, 2, 15⟩ ∧
    eintragungsende 2026 12 false = .ende ⟨2027, 2, 15⟩ ∧
    eintragungsende 2026 0 false = .monatUngueltig ∧ eintragungsende 2026 13 false = .monatUngueltig ∧
    eintragungsende 2011 4 false = .fassungNichtGeprueft := by decide +kernel

/-- **Satz:** Die Frist ist zwischen 43 und 46 Tagen nach dem Ende des Monats bzw. des Quartals lang (28 bis 31 Tage Monatsfrist plus 15 Tage). -/
theorem eintragungsfrist_laenge (jahr monat : Nat) (quartal : Bool) (hm : 1 ≤ monat ∧ monat ≤ 12) (hj : 2012 ≤ jahr) (d : Datum)
    (h : eintragungsende jahr monat quartal = .ende d) :
    (monatsletzter jahr (letzterMonat monat quartal)).toTag + 43 ≤ d.toTag ∧
    d.toTag ≤ (monatsletzter jahr (letzterMonat monat quartal)).toTag + 46 := by
  have hm' : 1 ≤ letzterMonat monat quartal ∧ letzterMonat monat quartal ≤ 12 := by
    unfold letzterMonat; split <;> omega
  have hg : (monatsletzter jahr (letzterMonat monat quartal)).gueltig = true := by
    unfold monatsletzter Datum.gueltig
    have := Datum.tageImMonat_28_31 jahr (letzterMonat monat quartal) hm'.1 hm'.2
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    omega
  have hl := Datum.monatsfrist_laenge _ hg (by simp [monatsletzter]; omega)
  unfold eintragungsende at h
  have h1 : ¬ (monat = 0 ∨ 12 < monat) := by omega
  have h2 : ¬ jahr < 2012 := by omega
  simp only [h1, h2, ite_false, Eintragungsende.ende.injEq] at h
  subst h
  rw [Datum.toTag_plusTage]
  omega

example : eintragungsendeEffektiv AVG.Fristen.kalender2026 2026 4 false = .ende ⟨2026, 6, 15⟩ ∧
    eintragungsendeEffektiv AVG.Fristen.kalender2026 2026 2 false = .ende ⟨2026, 4, 13⟩ ∧
    eintragungsendeEffektiv AVG.Fristen.kalender2026 2026 5 false = .ende ⟨2026, 7, 15⟩ ∧
    eintragungsendeEffektiv AVG.Fristen.kalender2026 2026 13 false = .monatUngueltig ∧
    eintragungsendeEffektiv AVG.Fristen.kalender2026 2011 4 false = .fassungNichtGeprueft := by decide +kernel

/-- Randfälle der Rechnung: das Bezugsjahr bei sonstigen UGB-Unterlagen (sieben Jahre), die Zeiträume am Rand des Kalenders (Monat 1 und 12, Quartal 1 und 4; 0, 13 und 5 sind
    unmöglich), der Beginn bei einem Zeitraum im August und September (der Beginn rutscht in den Dezember bzw. ins nächste Jahr), die Zweitschrift im Jahr der Ausstellung und mit längerer
    Sicherungsfrist, die Plattformfrist im Jahr 2020 und die Eintragungsfrist an den Rändern (Monat 1 und 12, das Jahr 2012). -/
example :
    fristjahr (.ugbSonstige (some 2020)) = some 2027 ∧ fristjahr (.ugbSonstige none) = none ∧
    (Zeitraum.monat 1).endeMonat = some 1 ∧ (Zeitraum.monat 12).endeMonat = some 12 ∧
    (Zeitraum.monat 0).endeMonat = none ∧ (Zeitraum.monat 13).endeMonat = none ∧
    (Zeitraum.quartal 0).endeMonat = none ∧ (Zeitraum.quartal 1).endeMonat = some 3 ∧
    (Zeitraum.quartal 4).endeMonat = some 12 ∧ (Zeitraum.quartal 5).endeMonat = none ∧
    erstmalig 2026 (.monat 1) 1500000 750001 .normal = .pflichten ⟨.abMonat 2026 5, .unmittelbar⟩ ∧
    erstmalig 2026 (.monat 8) 1500000 750001 .normal = .pflichten ⟨.abMonat 2026 12, .unmittelbar⟩ ∧
    erstmalig 2026 (.monat 9) 1500000 750001 .normal = .pflichten ⟨.abMonat 2027 1, .unmittelbar⟩ ∧
    erstmalig 2026 (.monat 13) 1500000 750001 .normal = .eingabeUnmoeglich ∧
    erstmalig 2026 (.quartal 0) 1500000 750001 .normal = .eingabeUnmoeglich ∧
    aufbewahrung true 2026 2026 (.baoBeleg 2017) ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    aufbewahrung false 2026 2034 (.baoBuch 2030) ⟨.nein, .nein⟩ = .aufbewahren ∧
    plattformLaeuft 2021 2020 ⟨.nein, .nein⟩ = .ja ∧ plattformLaeuft 2020 2020 ⟨.nein, .nein⟩ = .ja ∧
    plattformLaeuft 2019 2019 ⟨.nein, .nein⟩ = .offen ∧
    eintragungsendeEffektiv ({} : Kalender) 2012 1 false = .ende ⟨2012, 3, 15⟩ ∧
    eintragungsendeEffektiv ({} : Kalender) 2011 1 false = .fassungNichtGeprueft ∧
    eintragungsendeEffektiv ({} : Kalender) 2026 1 false = .ende ⟨2026, 3, 16⟩ ∧
    eintragungsendeEffektiv ({} : Kalender) 2026 12 false = .ende ⟨2027, 2, 15⟩ ∧
    eintragungsendeEffektiv ({} : Kalender) 2026 0 false = .monatUngueltig ∧
    eintragungsendeEffektiv ({} : Kalender) 2026 13 false = .monatUngueltig := by
  decide +kernel

end AustrianLawLean.BAO.AufzeichnungenUndKasse
